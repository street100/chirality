---
row: crypto-primitives/K71
arc: crypto-primitives
title: the `Bits n` family's lowering. **The problem it solves**: `E245` types a lane as `Bits 64` and gives it a rotate, an unsigned compare and a complement, and the closed `Op` sum holds none of the three (`lib/prelude/prelude.chiral:36-39`), so every run row of `E245`'s gate waits on a lowering no row holds, and `E205` steps 2 to 5 with them (`docs/arcs/parts/crypto-primitives-K66.md:304`). **The obligation**, from the design's needed-and-unrostered table: the width carried to erase, where it selects the instruction (`K66.md:189-190`), `op-parse` mapping each name to its `Op` (`lib/lowering/tal/erase.chiral:90-107`); `Op` constructors and their encoders for `rotl`, `rotr`, `ltu` and `leu`; `bnot` as `xor` with imm32 −1 (`lib/lowering/x64/mach.chiral:855`); the shift fixup at a non-literal count, so a closed count at or above the width gives the result `K66.md` §5 decision 5 fixes, beside the built `cl` and guarded imm8 forms (`mach.chiral:325`, `:335`, `:1025-1027`); and the masking arms below 64, which a second width reaches (`K66.md:383`). **The code** lives in `lib/lowering/`, which `lowering-and-emit` builds; this arc holds the row because `K66` is its only consumer. **Owed beside it**: the `emitted-speed/X8` revisit against `records/author-calls.md:668`, since X8 designs `rotl` and `rotr` as `I64` operations (`docs/arcs/parts/emitted-speed-X8.md:274`) and would be a second surface for one instruction (queue addendum row 11, `.planning/DISPATCH-QUEUE.md:834`); and an x86 pin for the `rol` and `ror` ModRM digits, which the tree lacks (`emitted-speed-X8.md:101-104`), or a gate row that convicts the swap (`K66.md:307`). **Security condition**: the lowering adds no branch and no secret-indexed access to a branch-free source, and a count stays the public constant `K66`'s decision 3 admits; which emitter transformations break that is `KL1` (c). **Waits on** `E245`'s type former. `E245`'s SPEC waits on this row, and the width carrier at erase is constrained by both (`K66.md` §5, §7)
kind: primitive
origin: new
req: 2, 5
status: audited
updated: 2026-10-14
---

# crypto-primitives/K71: the `Bits n` family's lowering. **The problem it solves**: `E245` types a lane as `Bits 64` and gives it a rotate, an unsigned compare and a complement, and the closed `Op` sum holds none of the three (`lib/prelude/prelude.chiral:36-39`), so every run row of `E245`'s gate waits on a lowering no row holds, and `E205` steps 2 to 5 with them (`docs/arcs/parts/crypto-primitives-K66.md:304`). **The obligation**, from the design's needed-and-unrostered table: the width carried to erase, where it selects the instruction (`K66.md:189-190`), `op-parse` mapping each name to its `Op` (`lib/lowering/tal/erase.chiral:90-107`); `Op` constructors and their encoders for `rotl`, `rotr`, `ltu` and `leu`; `bnot` as `xor` with imm32 −1 (`lib/lowering/x64/mach.chiral:855`); the shift fixup at a non-literal count, so a closed count at or above the width gives the result `K66.md` §5 decision 5 fixes, beside the built `cl` and guarded imm8 forms (`mach.chiral:325`, `:335`, `:1025-1027`); and the masking arms below 64, which a second width reaches (`K66.md:383`). **The code** lives in `lib/lowering/`, which `lowering-and-emit` builds; this arc holds the row because `K66` is its only consumer. **Owed beside it**: the `emitted-speed/X8` revisit against `records/author-calls.md:668`, since X8 designs `rotl` and `rotr` as `I64` operations (`docs/arcs/parts/emitted-speed-X8.md:274`) and would be a second surface for one instruction (queue addendum row 11, `.planning/DISPATCH-QUEUE.md:834`); and an x86 pin for the `rol` and `ror` ModRM digits, which the tree lacks (`emitted-speed-X8.md:101-104`), or a gate row that convicts the swap (`K66.md:307`). **Security condition**: the lowering adds no branch and no secret-indexed access to a branch-free source, and a count stays the public constant `K66`'s decision 3 admits; which emitter transformations break that is `KL1` (c). **Waits on** `E245`'s type former. `E245`'s SPEC waits on this row, and the width carrier at erase is constrained by both (`K66.md` §5, §7)

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** every operation `E245` types at `(Bits 64)` and `(Bits 32)`
  lowers to an x86-64 sequence its width selects. Each carries `K66` decision
  5's result at every count decision 3 admits, each is straight-line, and no
  `I64` operation emits a different byte. The operations are `K66` decision 6's
  (`docs/arcs/parts/crypto-primitives-K66.md:239`): `bxor`, `band`, `bor`,
  `bnot`, `shl`, `shr`, `sar`, `rotl`, `rotr`, `add`, `sub`, `eq`, `ltu`,
  `leu`, `lts`, `les`, the views `bits->i64` and `i64->bits` at 64, and `zext`,
  `sext` and `trunc` between 32 and 64. Width 32's entry in `E245`'s admitted
  set lands here with its arms (§5 decision 5).
- **The consumers.** `E205` steps 2 to 5 at 64. K24's SHA-256 at 32, on
  `bxor`, `band`, `bnot`, `rotr`, `shr` and wrapping `add`, each count a
  literal below 32 (`docs/arcs/parts/crypto-primitives-K24.md:334-338`): ROTR
  by 2, 13, 22, 6, 11 and 25, and σ's rotates by 7, 18, 17 and 19 with SHR by
  3 and 10 (`:243`). K24's revisit (CP-46, `records/crypto-primitives.md:427`)
  plans its loads as a word built on `I64` from four `bget` bytes, then
  `i64->bits` and `trunc`, and its stores as `zext` then `bits->i64`
  (`docs/arcs/parts/crypto-primitives-K24.md:243`), and its derived constants
  enter the same way (`:218`). So K24 reaches the imm8 arms at 32, the
  32-bit `add`, `bnot` at 32, and the `trunc` and `zext` arms, and no register
  count.
- **Serves:** requirement 2 of [[arcs/crypto-primitives-arc]], *"The
  permutation is a family parameterized only where the mathematics is"*, which
  the arc gives this row because it *"carries the lane width to erase"*
  (`docs/arcs/crypto-primitives-arc.md:1409`); and requirement 5, *"A primitive
  runs at the floor its target declared"*, which the arc gives it for the
  rotate's cost (`:1409-1412`).
- **Goal:** [[goals/own-web]], condition 4.

## 2. What the tree holds

Measured 2026-10-14 at `40a0f02`.

- **Bank:** none. `grep -rln 'rotl\|op-rot\|(Bits' docs/banks/` matches no
  file. `K66` and `emitted-speed/X8` record the same absence
  (`docs/arcs/parts/crypto-primitives-K66.md:40-44`,
  `docs/arcs/parts/emitted-speed-X8.md:40-45`), and K66 leaves the bank owed
  (`docs/arcs/parts/crypto-primitives-K66.md:245`). This run builds none, since its write surface is this file; the bank is
  residue (§6).

### The rulings and settled designs this row executes

| what | what it fixes here | where |
|---|---|---|
| `records/author-calls.md:626`, ruled | the family, its lowering placed with `lowering-and-emit`, a width added without a restructure | `:626` |
| `records/author-calls.md:668`, ruled 2026-10-14 | the family owns the 64-bit rotate | `:668` |
| `K66` decision 3 | a count is a closed pure `I64` term; a literal count outside `[0, n)` is refused at load | `docs/arcs/parts/crypto-primitives-K66.md:236` |
| `K66` decision 5 | a rotate takes its count mod `n`; `shl` and `shr` at a count at or past `n`, or below zero, give zero, and `sar` gives the sign; the fixup is the lowering's, at a non-literal count | `:238` |
| `K66` decision 6 | the operation set; `zext`, `sext` and `trunc` get lowering arms with the second width | `:239` |
| `docs/decisions/decision-instrument-word-width.md`, `settled`, its check held 2026-10-14 | `records/author-calls.md:734` dissolved to (b): K24's SHA-256 runs on `Bits 32`, so width 32 has a consumer and waits on this row's arms below 64 | `:11-13`, `:38-42`, `:279-282` |
| `emitted-speed/X8` decisions 1, 3 and 6 | two rotate names; rotation by `n` and by `n mod w` are one permutation, so the machine's count masking needs no fixup; the ModRM digit owed a pin or an observing gate | `docs/arcs/parts/emitted-speed-X8.md:305`, `:307`, `:310` |

### The path an operation takes today

| what exists | where | rung | reached by |
|---|---|---|---|
| a kernel prim reaches the seam as its bare name | `lib/lowering/compile-front.chiral:149` | IMPLEMENTED | every prim |
| a kernel type maps to a seam word type: `I64`, and the six handle porttypes erase to `nt-i64` as one machine word; a refinement lowers as its base | `lib/lowering/compile-front.chiral:91-97` | IMPLEMENTED | every lowered def |
| the seam's type has five constructors and no width | `lib/lowering/lowspec.chiral:30-33`, mapped at `lib/lowering/compile-back.chiral:28` | IMPLEMENTED | compile-back |
| the lowered type carries one integer, `tt-i64`; `tal-ty=?` compares by constructor, `tt-word` matching any | `lib/lowering/tal/ssa.chiral:21-22`, `lib/lowering/tal/check.chiral:68-77` | IMPLEMENTED | TAL check |
| `i-prim` carries its operation as a `Str` | `lib/lowering/tal/ssa.chiral:28` | IMPLEMENTED | lower, check, erase |
| a prim's TAL signature is looked up by name in the `CEnv`; the built-in table holds `+ - * / %`, and extern signatures are appended | `lib/lowering/tal/check.chiral:206-209`, `lib/lowering/compile-back.chiral:61-64`, `:330` | IMPLEMENTED | TAL check, lower |
| `op-parse` maps sixteen names to `Op` by a `str-eq` chain; `erase-prim` refuses a native op without exactly two operands | `lib/lowering/tal/erase.chiral:90-107`, `:158-162` | IMPLEMENTED | erase |
| the closed `Op` sum, sixteen 64-bit binary operations; `op-name` inverts `op-parse` for clobber keys; `op-cmp?` answers `false` by default | `lib/prelude/prelude.chiral:36-39`, `:44-51`, `:54-55` | IMPLEMENTED | erase, emit |
| the emitter's constant env: a `ti-prim` whose second operand holds a known constant takes the `bini` form, else `bin`; the key is `bin:` or `bini:` and `op-name` | `lib/lowering/mach/emit-core.chiral:18-23`, `:152-161` | IMPLEMENTED | every prim |
| `op-bytes`, exhaustive, every arm `rax op= rcx` | `lib/lowering/x64/mach.chiral:355-391` | IMPLEMENTED | `bin`, `binr` |
| `bini-body`, exhaustive; the shifts' imm8 arm guarded `0..63`, falling back to `mov rcx, imm` and the `cl` form, which masks | `lib/lowering/x64/mach.chiral:967-1033`, the `shl` arm at `:1025-1027` | IMPLEMENTED | `bini`, `binir` |
| the shift group, opcode `211` for `cl` and `193` for imm8, ModRM `192 + 8 x digit` | `lib/lowering/x64/mach.chiral:325-343` | IMPLEMENTED | `op-bytes`, `bini-body` |
| `xor rax, imm32`, sign-extended; `imm32?`; `x-setcc` and the negated condition a comparison emits, since `Bool` is tag 0 for true | `lib/lowering/x64/mach.chiral:855`, `:865`, `:153-154`, `:347` | IMPLEMENTED | `bini-body`, `op-bytes` |
| `x64-clobbers`: a `bin:`/`bini:` key outside `clb-clean?` takes `clb-rcx`; `mulhi` and `mulhu` are keyed to `clb-rdx-rcx` | `lib/lowering/x64/mach.chiral:1443-1465`, `:1458` | IMPLEMENTED | register discipline |
| the resident-argument forms call the same `op-bytes` and `bini-body` | `lib/lowering/x64/mach.chiral:1532-1545` | IMPLEMENTED | `binr`, `binir` |
| `fold-prim` and `fold-cmp` fold by name over `+ - * / %` and `=i <i <=i`; `opt-tfns` runs `fold` alone, so nothing inlines | `lib/lowering/upper/optimize.chiral:61-73`, `lib/lowering/compile-back.chiral:243-247` | IMPLEMENTED | every TFn |
| the reference interpreter computes five operations and answers 0 for the rest; `E218` designs the full table | `lib/lowering/tal/eval.chiral:86-95`, `docs/elements/catalog.md:667` | IMPLEMENTED, `E218` DESIGNED | tal-eval |
| the reader's symbol delimiters: trivia, the parentheses, the double quote and the semicolon | `lib/surface/sexp.chiral:74-78` | IMPLEMENTED | every source symbol |
| `E245`, the family, minted with no SPEC | `docs/elements/ledger.md:498`; no `E245` file under `docs/elements/specs/` | DESIGNED | |

Below the kernel the tree holds nothing that can carry a width, neither a
type nor a prim name. It holds neither a rotate nor an unsigned compare, emits
no 32-bit operand form, and fixes up no count.

### Prior art

**x86 encoding.** No x86 encoding source was pinned before this run
(`docs/arcs/parts/emitted-speed-X8.md:101-104`). This run pinned the RCL, RCR,
ROL and ROR entry as `X86ROL`, origin `raw`, from felixcloutier.com, which
renders the Intel SDM of December 2023, beside the `X86BSF`, `X86IDIV` and
`X86TZCNT` pins of the same site. The digits: ROL is `/0` and ROR `/1`,
X86ROL:322 "REX.W + D3 /0" for X86ROL:323 "ROL r/m64, CL", and
X86ROL:427 "REX.W + D3 /1" for X86ROL:428 "ROR r/m64, CL";
the imm8 forms are X86ROL:336 "REX.W + C1 /0 ib" and X86ROL:441 "REX.W + C1 /1 ib".
The 32-bit forms drop REX.W,
X86ROL:320 "Rotate 32 bits r/m32 left CL times." and
X86ROL:425 "Rotate 32 bits r/m32 right CL times." The count:
X86ROL:481 "The count is masked to 5 bits (or 6 bits if in 64-bit mode and REX.W = 1)."
and REX.W widens the counter by one bit,
X86ROL:485 "causes the count operand to become a 6-bit counter." So a rotate by a register count is
right at every `I64` count at both widths with no fixup, which is X8's
identity (`docs/arcs/parts/emitted-speed-X8.md:307`) read at 32 as well.
The `records/findings.md` row for this pin is owed (§6 residue): this run's
write surface excludes `records/`. ⚑ *FD-129 records it (`records/findings.md:4285`), 2026-10-14.*

**What is unpinned.** That a 32-bit operation's result is zero-extended into
the 64-bit register is stated in the Intel SDM's Volume 1. The tree pins
Volume 3 alone (`NISDM3`, transcribed), and `grep` finds the fact in no pin.
It is observed below and owed a pin. ⚑ *FD-129 pins it from Vol. 1 §3.4.1.1 at X86SDMV1:4338, with the 32-bit instruction pages beside it, 2026-10-14; Vol. 2's ModRM table stays unpinned (`records/findings.md:4285`, its §4).* Queries over `records/findings.md`:
`legaliz` 0 hits, `REX.W` 0, `ModRM` 0, `zero-extend` 1 (an unrelated Keyak
line), `rotate` 4, none on an encoding. FD-57 §3 records the binary-only prim
form as the bar to a unary operation (`records/findings.md:1601`).

**Typed words.** Jasmin types by size alone, JASMINCCS:1320 "terpretation: types only distinguish between sizes, whereas signed",
over a closed list of sizes (`K66` §2, `docs/arcs/parts/crypto-primitives-K66.md:100-104`).
How Jasmin's compiler selects an instruction per size is outside the pinned
span and this run did not read it. HACL\* types SHA-256's words as `uint_t U32`
(`docs/decisions/decision-instrument-word-width.md:209-218`); its path to x86
runs through C, which this tree does not have.

### Measured here: the rotate and the 32-bit forms

Probes under `.scratch/k71-design/probes/`, which `.gitignore` excludes, so
each is stated below by its step; each is a 200,000,000-iteration
tail-recursive loop whose step is the only difference, timed three times with
bash `time`, on 2026-10-14. Every probe exits 111, the expected
`0x0123456789ABCDEF & 127` (a rotate by 13, 200M times, is the identity at 64
and at 32). Two probe compilers were built once each by `bin/chirality-bin`
from a scratch copy of `lib/` whose shift encoders had their ModRM byte
changed: `gen1-rot`, with `shl` emitting `rol` (digit 0) and `shr` emitting
`ror` (digit 1), four bytes from the stock binary by `cmp -l`; and
`gen1-rot32`, with `shl` emitting the 32-bit `rol` with REX.W dropped. Each
is a probe instrument and no fixpoint build. `od` finds `48 c1 c0 0d` and
`48 d3 c0` in the rotate binaries and `48 c1 e0 0d`, `48 c1 e8 33` in the
stock two-shift one.

```
step                                                    compiler    s
xor   (bxor x K)                                        stock       0.208 0.234 0.218
xorn  (bxor x (cnt n)), one call per step               stock       0.330 0.330 0.305
rotc  (bor (shl x 13) (shr x 51))                       stock       0.284 0.285 0.347
rotn1 (let (c (cnt n)) (bor (shl x c) (shr x (- 64 c)))) stock      0.472 0.425 0.434
rotn  (bor (shl x (cnt n)) (shr x (- 64 (cnt n))))      stock       0.678 0.584 0.566
rolc  rol rax, 13                                       gen1-rot    0.208 0.244 0.213
roln  rol rax, cl at (cnt n), one call                  gen1-rot    0.326 0.333 0.334
m32   (band (bor (shl x 13) (shr x 19)) 4294967295)     stock       0.330 0.373 0.373
r32   rol eax, 13                                       gen1-rot32  0.213 0.239 0.211
```

`rotn` is `E245`'s computed form, which calls `cnt` twice; `rotn1` calls it
once. Read against the same machine's `xor`:

- **Literal count.** A native `rol` runs at the `xor` loop's time, so it
  closes the whole two-shift excess.
- **Computed count.** `rol rax, cl` with one call runs at `xorn`'s time,
  one call and one bitwise operation, against 0.43 to 0.47 s for the one-call
  two-shift form and 0.57 to 0.68 s for `E245`'s. What remains above `xor` is
  the call that produces the count, which §5 decision 8 gives to
  `enforcement/N32`.
- **Width 32.** A 32-bit `rol` runs at the `xor` loop's time against 0.33 to
  0.37 s for the masked four-operation form ChaCha20 spells
  (`lib/crypto/chacha.chiral:28-29`).

These absolute figures sit below `E245`'s (`xor` 0.33 to 0.38 s at
`docs/arcs/parts/crypto-primitives-K66.md:117`, `:131-132`); its runs were on
another load, so only the ratios carry across.

**Two observations that stand in for unconfirmed bytes.** *The digit.*
`p-digit` returns `(shl (top 0) 1)` plus twice whether `(shr 1 1)` equals
`(top 0)`, where `top` is `2^63`. Under `gen1-rot` it exits 3: the top bit
came back at bit 0 under digit 0, and bit 0 went to the top under digit 1.
Stock exits 0. This agrees with X86ROL:322 and X86ROL:427.
*Zero-extension.* `p-z32` rotates `2^40 + 2^31 + 1` left by 1 and returns the
low byte plus 100 if any bit above 31 is set. Under `gen1-rot32` it exits 3,
the 32-bit rotate of the low word with the upper half zero; the stock 64-bit
`shl` exits 102.

## 3. The delta

Subtracting §2 leaves six things.

1. **A width below the kernel.** Neither the seam's type nor TAL's can hold
   one (`lib/lowering/lowspec.chiral:30-33`, `lib/lowering/tal/ssa.chiral:21-22`).
2. **A carrier from the kernel's application to erase.** A prim reaches erase
   as a bare name (`lib/lowering/compile-front.chiral:149`,
   `lib/lowering/tal/ssa.chiral:28`), and `op-parse` reads the name alone
   (`lib/lowering/tal/erase.chiral:90-107`).
3. **The operations whose code the width selects or that the sum lacks.** At
   64: `rotl`, `rotr`, `ltu`, `leu`, `bnot`, and the three shifts under
   decision 5, which the `I64` shifts do not carry (`I64`'s count masking stays
   `C34`'s, `docs/arcs/parts/emitted-speed-X8.md:308`). At 32, in addition:
   `add`, `sub`, `lts`, `les`, the shifts and rotates at the 32-bit operand
   size, `bnot`, `sext` and `trunc`.
4. **The encoders.** `rol` and `ror` in the `cl` and imm8 forms at both
   widths; the 32-bit `add`, `sub`, `cmp`, shifts and `xor eax, imm32`;
   `movsxd`; `mov eax, eax`; `setae` and `seta` for the unsigned compares;
   and the count fixups.
5. **A unary path.** `bnot`, the views and the conversions take one operand,
   and `erase-prim` refuses a native op without two (`:158-162`).
6. **A representation contract below 64**, stating what the upper half of a
   register holding a `Bits 32` word is.

Built and reused: the shift opcode group and its imm8 guard, `x-setcc`,
`x-imm-xor`, `imm32?`, the `bin`/`bini` dispatch, the resident-argument forms
and the clobber registry. Outside the delta: the count rule and the typing
(`E245`), compile-time evaluation of a count (`enforcement/N32`), byte order at
a load or store (`K67`), the secrecy label (`K68`), and the reference
interpreter's arms (`E218`).

**Verdict:** a real delta.

## 4. The shapes

The tree does not settle the carrier. It has a precedent for a distinct
kernel type erased to one machine word (the porttypes,
`lib/lowering/compile-front.chiral:91-95`) and a TAL checker that re-verifies
every value's type independently of the kernel (`lib/lowering/tal/ssa.chiral:24-25`),
and the two point different ways. Three carriers, then the representation
below 64, then the shape of the `Op` constructors.

### Shape A: the width in the resolved name, the word untyped below the kernel

- **Form:** `E245`'s typing rule, having read the operand width, hands the
  application to the seam as a prim whose name carries the width. A `Bits` type
  erases to `nt-i64` at `compile-front`, as a porttype does, so TAL sees
  `tt-i64`. A generated table gives each resolved name its TAL signature over
  `tt-i64`, and `op-parse` reads the operation and the width out of the name.
- **Costs:** the least: no new type constructor below the kernel; the
  generated signature table; the `op-parse` arm.
- **Forbids:** nothing below the kernel. A `Bits 32` word and an `I64` are one
  type in TAL, so a lowering fault that hands an `I64` to a 32-bit operation,
  or a 64-bit result to a `Bits 32` slot, passes the TAL check. Under the
  representation §5 decision 4 takes, the upper half of a `Bits 32` register is
  zero and `eq`, `ltu` and `leu` at 32 rely on it, so such a fault gives a
  wrong answer the second checker cannot see.

### Shape B: the width in the resolved name and in the lowered type

- **Form:** Shape A's resolved name, and a `Bits` type erases to `nt-bits w`
  at the seam and `tt-bits w` in TAL. Each resolved name's generated signature
  is typed at its width, `(tt-bits w) (tt-bits w) -> (tt-bits w)` for the
  bitwise and wrapping operations, `(tt-bits w) tt-i64 -> (tt-bits w)` for a
  shift or rotate, `(tt-bits w) (tt-bits w) -> Bool` for a compare, and a view
  or conversion typed from one to the other. `tal-ty=?` keeps `tt-bits 32`,
  `tt-bits 64` and `tt-i64` apart, each matching `tt-word`.
- **Costs:** Shape A's, plus one constructor in each of `NTalTy` and `TalTy`
  and their arms: `compile-front` (`:91-97`), `compile-back` (`:28`), `ttype`
  (`lib/lowering/upper/lower.chiral:37-50`) and `tal-ty=?`
  (`lib/lowering/tal/check.chiral:68-77`); a grep counts 43 lines naming `tt-i64` or
  `tt-word` across seven files, most of them constructions that stay. A
  view becomes a real TAL instruction where Shape A drops it, so a view on a
  non-literal costs a load, a store and nothing between.
- **Forbids:** a width confusion between the kernel and erase passing the TAL
  check, which is the fault Shape A admits. Two limits. A value that crosses a
  `tt-word` position, an erased type variable or an arrow, matches any
  `tt-bits` there (`lib/lowering/tal/check.chiral:69-70`), so a confusion
  carried through one passes. And the TAL check sits outside the compiler's
  closure by the author's ruling of 2026-09-08 (PRB-70,
  `lib/lowering/compile-back.chiral:232-242`): no compile runs it, and it
  convicts only where a gate runs `ck-fn` over the lowered functions, as
  `tools/test/opt-census.sh` does for the compiler's own blob.

### Shape C: one name per operation, the width read at erase from the instruction

- **Form:** the kernel hands `rotl` unresolved, and `i-prim` gains a width
  field that `lower` fills from the operand types and erase reads.
- **Costs:** `i-prim` is built or matched in eight files under `lib/lowering/`
  (`grep -rl "(i-prim" lib`), and the field would sit on every prim, `I64`'s included,
  to serve one family. The kernel half saves E245's judgment retype: the kernel reads the width to type the application but returns no term (`lib/typing/kernel.chiral:411-412`), so Shapes A and B need E245's step 1, about 120 lines over 72 sites (`docs/elements/specs/E245-spelled-width-family-bits-n-SPEC.md:223-264`, the 63 kernel lines and 9 outside it its audit counts at `:546-547`), and Shape C needs none of it.
  Shape C still loses: `lower` derives the width a second time from register types, which the single-derivation principle `records/author-calls.md:85` applied refuses, and its field sits on every prim. That row's subject was E184's three lowering producers and its words do not reach this fork; its reasons do, the regularity test read as two functions over one `Term` with no way to tell whether they agree, and FD-25's published walks that disagree. Under B the second reading of the width is the TAL check, which convicts a disagreement; under C it is `lower`, which selects the instruction from it and is compared with nothing. ⚑ *This said the kernel half "saves nothing, since the kernel already reads the width to type the application"; E245's SPEC audit (`b12e54a1`) found the judgment returns no term, 2026-10-14.*
- **Forbids:** what B forbids, if `lower` fills the field from types; nothing
  if it fills it from the name. It moves the width onto the instruction where
  B keeps it on the type, and every consumer of `Instr` pays.

### The representation below 64

- **R1, zero-extended.** A `Bits 32` word sits in a 64-bit slot with its upper
  half zero. `bxor`, `band`, `bor`, `eq`, `ltu` and `leu` then run as the 64-bit
  instructions unchanged; `add`, `sub`, `lts`, `les`, the shifts, the rotates
  and `bnot` use the 32-bit operand size, whose write zero-extends; `zext` to
  64 is the identity, `trunc` is `mov eax, eax`, `sext` is `movsxd`. Measured
  in §2: a 32-bit `rol` at the `xor` loop's time, and the upper half zero by
  observation. It rests on X86SDMV1:4338 "32-bit operands generate a 32-bit result, zero-extended to a 64-bit result in the destination general-purpose" register (FD-129, `records/findings.md:4285`), and on that rule's four limits. A memory destination takes four bytes and nothing beside them, and every slot move here carries REX.W. The 32-bit `cmovae` writes the upper half on both paths, X86CMOV:676 "ELSE IF (OperandSize = 32 and IA-32e mode active)" X86CMOV:677 "THEN DEST[63:32] := 0;". `xchg eax, eax` is byte `90`, X86XCHG:170 "is an alias for NOP regardless of data size prefixes, including REX.W.", so it leaves the upper half and the emitter never produces it as a 32-bit move. A shift or rotate by a masked count of zero rests on Vol. 1's letter alone, and R1's zero upper half makes either reading leave the word as it was. ⚑ *This said R1 rested on one unpinned ISA fact, owed a pin; FD-129 pinned it, 2026-10-14.*
- **R2, 64-bit operations and a mask.** Every operation runs at 64 and each one
  that can set an upper bit masks after it: `add`, `sub`, `shl` and `bnot` end
  in an `and` with `2^32 − 1`, which falls outside imm32 and so costs a `mov rcx,
  imm64` as well (`lib/lowering/x64/mach.chiral:865`); `lts`, `les` and `sar`
  sign-extend first; and a rotate is the two-shift form, since a 64-bit rotate
  does not rotate a 32-bit word (`docs/arcs/parts/emitted-speed-X8.md:221-226`).
  Measured in §2: the masked rotate at 1.4x to 1.8x the 32-bit `rol`. It needs
  no new ISA fact.

### The `Op` constructors

- **O1, one constructor over two closed sums.** `(op-bits (o BitsOp) (w BitsW))`,
  `BitsOp` the operations and `BitsW` the admitted widths, `(bw32) (bw64)`. A conversion's constructor carries its target width and `w` is its source, `(bo-zext (t BitsW))`, `(bo-sext (t BitsW))` and `(bo-trunc (t BitsW))`, so `"zext 32 64"` reads as `(op-bits (bo-zext (bw64)) (bw32))`.
  `op-bytes`, `bini-body` and `op-name` each gain one arm that dispatches into a
  `bits-bytes` and a `bits-bini` over `(o, w)`. A width is one `BitsW`
  constructor, and the exhaustive matches name every arm it owes.
- **O2, a constructor per operation per width**, `op-rotl64`, `op-rotl32` and
  so on: about twenty-six constructors now, each width another block, and
  every exhaustive match grows by the block. It is `K66`'s rejected Shape A
  moved into the sum (`docs/arcs/parts/crypto-primitives-K66.md:169-180`).
- **O3, a constructor per operation over an `I64` width**, `(op-rotl (w I64))`:
  an unadmitted width is then representable in the sum, and every arm owes a
  default for it.

## 5. The call

- **Chosen: Shape B, with R1 and O1.** B is the only carrier under which the
  second checker sees the fact R1 makes load-bearing, and R1 is the form that
  runs a 32-bit rotate in one instruction, measured at a third less than the
  masked form. O1 keeps the admitted set a closed sum, so a width enters as one
  constructor and its arms, which `K66` reads as `:626` expansion 1, *"built so a width is added
  without a restructure"*
  (`docs/arcs/parts/crypto-primitives-K66.md:4`). Shape A's saving is
  four small arms, and its cost is a wrong answer the TAL check passes. Shape C
  charges every `Instr` consumer for one family, and its one saving, E245's judgment retype, buys a width that `lower` derives a second time and acts on unchecked (Shape C's costs). The TAL check runs from
  outside the compiler's closure (Shape B's limits), so B's advantage is
  realized by the gate row that runs `ck-fn` over every function the gate's
  fixtures lower (§6), and by no compile.

**What the call costs, stated.** About 340 lines over ten `lib/` files inside
the compiler's blob, so one BUILD RULE cycle (§6). One ISA fact under R1 that
no pin holds today, carried by a gate row until it is pinned. ⚑ *Pinned since, FD-129 at X86SDMV1:4338, 2026-10-14; the gate rows stay the check on the ModRM bytes, which no pin holds.* E245's step 1, about 120 lines, is E245's to build and both carriers that resolve in the kernel need it. A unary
operation reads its operand twice (decision 10), one redundant load each,
unmeasured.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | The carrier | RESOLVED, Shape B | The paragraph above. `K66` §5 says the carrier is constrained by both rows (`docs/arcs/parts/crypto-primitives-K66.md:228-230`); the contract `E245`'s SPEC implements on its side is decisions 2 and 3 here, and its carrier rows C1 to C12 (`docs/elements/specs/E245-spelled-width-family-bits-n-SPEC.md:154-165`) are the points this element's SPEC meets. Shape C's saving of E245's step 1 does not move the call (Shape C's costs) |
| 2 | How a resolved name is spelled | RESOLVED: the operation's name, one space, the decimal width, such as `"rotl 64"`; a conversion names its source width and then its target, `"zext 32 64"` and `"trunc 64 32"`, so its parse reads two widths (O1) | A space is a reader delimiter (`lib/surface/sexp.chiral:74-78`), so no source symbol is a resolved name and no `extern` can bind one. Every route a name takes passes that reader: `def`, `declare`, `extern` and `porttype` refuse any name but a symbol (`lib/surface/parse.chiral:563`, `:624`, `:679`, `:709`); elaboration turns only a symbol into a prim (`lib/surface/surface.chiral:130-131`); the module bundler joins sources as text and reads them once (`lib/module/resolve.chiral:352-361`); the reader has no quoted-symbol form, and a string literal reads as `s-str`, a value (`lib/surface/sexp.chiral:12-16`). Only hand-built TAL, a datum that never passes the kernel, can spell one, which is what the gate's TAL-check row does. The names are distinct from every `I64` prim, so `fold-prim` and `fold-cmp`, which fold by name (`lib/lowering/upper/optimize.chiral:61-73`), leave every one unfolded: a missed fold, which cannot fold a 32-bit add at 64. `fold` also records a constant only at `tt-i64` (`:98`), so a `tt-bits` constant from decision 12 is never an operand it folds. The resolved-name parse is `op-parse`'s final arm, where `(none)` stands today, so `lowerable-prim?`, which calls `op-parse` (`lib/lowering/compile-back.chiral:276-284`), reads it as erase does. E245's C3 fixes the names (`docs/elements/specs/E245-spelled-width-family-bits-n-SPEC.md:156`): one generator, `bits-resolved`, over `bits-widths`, and a conversion carrying both widths, which `K66` prices as a width added with no new operation names (`docs/arcs/parts/crypto-primitives-K66.md:195-196`). ⚑ *This spelled every resolved name with one width; E245's SPEC (C3, F4) names a conversion by two, 2026-10-14.* |
| 3 | Where the resolved names get their TAL signatures | RESOLVED: a table generated in `compile-back` from the `BitsOp` and `BitsW` lists, appended beside `prim-table` (`lib/lowering/compile-back.chiral:61-64`, `:330`), into the one list `lower-defs` receives | No source declares them, by decision 2. That list becomes the `CEnv`'s prims, where `lower` looks each prim up and skips the def on a miss (`lib/lowering/upper/lower.chiral:277-278`), so a table held anywhere else would skip every def that uses a resolved name. One generator over two closed lists repeats nothing per width, which `K66` decision 1 refused in Shape A's per-width extern blocks (`docs/arcs/parts/crypto-primitives-K66.md:175-178`) |
| 4 | The representation below 64 | RESOLVED, R1: a `Bits 32` word is held zero-extended in a 64-bit slot | §2's `r32` against `m32`, and the observed zero upper half. Each producer of a `Bits 32` value keeps it. *The arms:* every arm at 32 in decision 6's table ends with the upper half zero: the bitwise forms combine two zero halves, the 32-bit `add`, `sub`, shifts, rotates, `bnot`, `sar`'s clamp and `trunc` write a 32-bit register, the shift fixup's `and` takes a 64-bit mask over a zero half, and `xor eax, eax` writes zero. *Entry from `I64`:* `i64->bits` is admitted at 64 alone, so a word reaches 32 only through `trunc`, which is `mov eax, eax`. *A literal:* a value in `[0, 2^32)`. *Moves:* a slot store, a load, an argument, a return and a constructor field each move 64 bits, the slot forms carrying REX.W (`x-load-rax`, `x-store-rax`, `x-load-rcx`, `lib/lowering/x64/mach.chiral:87-108`), so none touches the upper half. *A load from bytes:* `K67`'s load of a 32-bit word must deliver the same form (§6 residue); K24 builds its words on `I64` and enters by `trunc`. *An extern:* a crossing's return is a word the arms did not produce, so an extern whose type names `Bits 32` is refused with a named reason where its signature is lowered (`nprims->table`, `lib/lowering/compile-back.chiral:140-141`); no consumer needs one. At `Bits 64` no invariant holds, so no refusal applies. The compares produce `Bool`, and no other form produces a `Bits 32` |
| 5 | Whether width 32 is in this element | RESOLVED: both widths | `docs/decisions/decision-instrument-word-width.md:38-42` puts K24's hash on `Bits 32`, and `:279-282` names this row's arms below 64 as what K24 waits on. The note is `settled`; its check held (`:11-13`), and the author keeps a veto in the next batch. Were the veto to restore (a), width 32 would have no consumer and the mint would drop the `bw32` constructor and its arms, about a third of §6's size, with nothing else moving. **Width 32's entry in `E245`'s admitted set is this element's.** `K66` prices a new width as *"one entry in the admitted set plus that width's lowering arms"* (`docs/arcs/parts/crypto-primitives-K66.md:195-196`); `E245` builds 64 alone and its audit handed 32's entry to K24's revisit (`:441-442`), which places it here, CP-46, since the entry is a kernel line inside the compiler's blob and landing it with the arms keeps both in one BUILD RULE cycle. Under `K66` decision 2 a width enters with its consumer row (`:235`), and K24 is that consumer, so the entry is built here for K24. It edits `E245`'s admitted set once `E245` has built it, so this element's build follows `E245`'s |
| 6 | Each operation's sequence | RESOLVED, the table below | Pinned bytes for the rotates (§2); the shift group's bytes on disk (`lib/lowering/x64/mach.chiral:325-343`); the remaining 32-bit forms are each 64-bit form with REX.W dropped, pinned by opcode cell in FD-129 (`records/findings.md:4285`, §2) and listed under the table; each ModRM byte stays the gate's to convict (decision 14). ⚑ *This left the 32-bit forms for the SPEC to confirm against a pin or a gate row; FD-129 pinned them, 2026-10-14.* |
| 7 | A count held in a register | RESOLVED. A rotate needs no fixup at either width. `shl` and `shr` end in `cmp rcx, w`, `sbb rcx, rcx`, `and rax, rcx`. `sar` begins `mov edx, w−1`, `cmp rcx, w`, `cmovae ecx, edx` | The rotate: X86ROL:481 masks the count to five bits at 32 and six at 64, and the low five or six bits of a two's-complement count are its least non-negative residue (`docs/arcs/parts/emitted-speed-X8.md:307`). The shifts: one unsigned compare of the full 64-bit count against `w` reads a negative count as past the width, which is decision 5 as the `K66` audit gave it (`docs/arcs/parts/crypto-primitives-K66.md:238`). `sbb` leaves `rcx` all ones below `w` and zero at or past it, so the `and` zeroes the result with `rcx` alone; `sar` needs the count clamped before the shift, so it takes `rdx`, keyed in `x64-clobbers` beside `mulhu` (`lib/lowering/x64/mach.chiral:1458`). Every sequence is straight-line. Read at the counts decision 5 fixes, for `shl` and `shr`: `w` and `w + 1` are at or past `w` unsigned and give zero; −1 reads as `2^64 − 1` and 2^63 as itself, both past `w`, and give zero; for `sar` each of the four clamps to `w − 1` and gives the sign. Below `w` the count is unchanged, and the 32-bit `cmovae` that zeroes `rcx`'s upper half when it does not move (X86CMOV:677 "THEN DEST[63:32] := 0;", FD-129 §3) leaves such a count as it was. The compare is the 64-bit `cmp` at both widths: at 32 bits it would read 2^32 and 2^63 as 0, below `w`, and pass the unshifted word. The clobber keys are `bin:` and the resolved name, such as `"bin:sar 32"`, so no `I64` key gains a register |
| 8 | Whether a closed count lowers to an immediate without `enforcement/N32` | RESOLVED: only a literal, or a count `fold` already reduces; `(rho-off x y)` stays a register count | The emitter's constant env holds `ti-const` facts within one function (`lib/lowering/mach/emit-core.chiral:18-23`), `fold` reduces arithmetic on literals (`lib/lowering/upper/optimize.chiral:61-67`), and nothing inlines (`lib/lowering/compile-back.chiral:243-247`), so a call stays a call. Evaluating a closed count here would be a second compile-time evaluator beside the one `enforcement/N32` puts under the totality verdict (`docs/arcs/enforcement-arc.md:586`), so this row builds none. With a native rotate the register path costs one call and one instruction, measured at `xorn`'s time (§2); ρ's 25 counts take it until `N32` lands, as `K66`'s audit recorded (`docs/arcs/parts/crypto-primitives-K66.md:436-440`) |
| 9 | A count known at compile time | RESOLVED. Inside `[0, w)`, the imm8 form. A rotate outside it takes the count's least non-negative residue mod `w` as its imm8. `shl` and `shr` outside it emit `xor eax, eax`, and `sar` emits its imm8 form at `w − 1` | A literal outside `[0, n)` is refused at load (`K66` decision 3), so this arm is reached by a folded count, such as `(+ 32 32)` or `(- 0 1)`, and gives decision 5's result with no run-time cost. At `(- 0 1)` a rotate's imm8 is `w − 1` and a shift's result is zero. The `I64` arms' fallback to the masked `cl` form (`lib/lowering/x64/mach.chiral:1025-1027`) is the behaviour this replaces for `Bits` |
| 10 | The unary operations | RESOLVED: the TAL instruction stays unary and its signature has one argument; erase builds the binary node with the operand repeated, and the arm reads `rax` alone | `erase-prim` builds a native node only from two operands (`lib/lowering/tal/erase.chiral:158-162`), and erase allocates no register, so a constant operand cannot be introduced there. The repeated operand is correct at every value and costs one `mov rcx` per unary operation. Where the operand is a known constant, the emitter takes the `bini` form, since the second operand is that constant too (`lib/lowering/mach/emit-core.chiral:152-161`), so each unary operation's `bits-bini` arm emits its `bits-bytes` arm and ignores the immediate; `rax` holds the operand in both forms. A unary prim form is `B6` in `docs/benchmarks/OPT-CANDIDATES-2026-09.md:275`, which no roster row holds; when one lands these arms move onto it and TAL does not change |
| 11 | `bnot` | RESOLVED: a unary `op-bits` arm, `xor rax, imm32 −1` at 64 and `xor eax, imm32 −1` at 32 | `x-imm-xor` at `lib/lowering/x64/mach.chiral:855`, the form the `K66` table named. At 32 the 64-bit form would set the upper half, which R1 forbids, so the 32-bit form drops REX.W |
| 12 | The views and `zext` | RESOLVED: an identity arm, nothing emitted between the load and the store; a view applied to a literal lowers in `lower.chiral` to an `i-const` at the target type | Under B the view is a TAL instruction, so it is typed and costs its load and store. Lowering the literal case to a typed constant keeps the value in the emitter's constant env, so E205's constants, which enter through `i64->bits` (`docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:67`), still reach the `bini` forms |
| 13 | A `Bits` compare feeding a branch | RESOLVED: `op-cmp?` stays `false` for `op-bits`, so no fused compare-branch | `op-cmp?` defaults to `false` (`lib/prelude/prelude.chiral:54-55`) and `fjc-cc` is reached only through it (`docs/arcs/parts/emitted-speed-X8.md:73-76`). A branch on a lane compare is the route `K68`'s label exists to refuse for a secret; a compare result reaches a branch through `setcc` and a `case`, correct and unfused |
| 14 | The ISA facts | RESOLVED: the rotate digits and the count reduction pinned (`X86ROL`); the zero-extension of a 32-bit write pinned (`X86SDMV1`), with R1's four limits; the REX.W-less forms of `add`, `sub`, `cmp`, the shifts, `xor eax, imm32`, `mov` and `cmovae`, and `movsxd`'s REX.W form, pinned by opcode cell (`X86ADD`, `X86SUB`, `X86CMP`, `X86SHIFT`, `X86XOR`, `X86MOV`, `X86MOVSXD`, `X86CMOV`); the ModRM bytes carried by gate rows | FD-129 (`records/findings.md:4285`) holds the pins. Vol. 2's ModRM table stays unpinned (its §4), so the bytes `C0`, `C8`, `E0`, `E8`, `F8` and `F9` are the design's arithmetic, and the gate's zero-extension row and per-operation rows at 32 convict a wrong one by observation, the route X8 decision 6 allows (`docs/arcs/parts/emitted-speed-X8.md:310`). `sbb`, `and` and `setcc` run at 64 and no page of theirs is pinned. ⚑ *This carried the zero-extension and the 32-bit forms by gate rows and left their research row owed; FD-129 pinned both, 2026-10-14.* |
| 15 | The `I64` shifts | RESOLVED: untouched | `C34` keeps `I64`'s masked count open (`docs/arcs/parts/emitted-speed-X8.md:308`). The `Bits` shifts are `op-bits` arms, so no `I64` byte changes |
| 16 | The reference interpreter's arms for the resolved names | DEFERRED to `E218` | `E218` designs `eval-prim` over the 40 lowerable names it lists (`docs/elements/catalog.md:667`), and the resolved names are outside that list; its revisit is owed (§6 residue). The native gate is this element's |
| 17 | The security condition | RESOLVED for the arms, DEFERRED to `crypto-primitives/KL1` for transformations | Every sequence in decision 6's table is straight-line and indexes no memory by an operand; a count is public under `K66` decision 3. Whether a later emitter transformation breaks that is `KL1` (c), rostered at `docs/arcs/crypto-primitives-arc.md:1362` |
| 18 | How the work divides with `emitted-speed/X8` | RESOLVED for this row; X8's own surface DEFERRED to X8's revisit | This row builds the rotate's constructors and encoders as `Bits` operations at 64 and 32, and adds no `I64` rotate extern. It takes X8 decisions 1, 3 and 6 at `Bits` (`docs/arcs/parts/emitted-speed-X8.md:305`, `:307`, `:310`) and pins the digit X8 left owed (`:101-104`). X8 decision 2 kept the width at 64 because `TalTy` had nowhere to hold one (`:306`); `tt-bits` is that place. What stays X8's is whether `I64` keeps a rotate extern beside the family and how its arc's requirement 6 reads `C1`, `C2` and `C35` once the family names the rotate, which is X8's revisit against `records/author-calls.md:668` (§6, needed and unrostered). ChaCha20's rotate is reached by moving it onto `Bits 32`, owed by `K56` and `K57`'s revisit (`docs/decisions/decision-instrument-word-width.md:265-269`) |
| 19 | The bank | RESOLVED for this run; owed | §2 measures none, on `K66` decision 12's precedent (`docs/arcs/parts/crypto-primitives-K66.md:245`) |
| 20 | The fixpoint | RESOLVED: expected at `C1 == C2` | The compiler's own blob uses no `Bits` operation and no `I64` arm changes (decision 15), so the change leaves the emission of every compiler site alone, which is the case `docs/definitions/working-discipline.md:35-41` converges at `C1 == C2`. The family's own code enters the blob, the admitted-set line included, so `C1` differs from the tracked binary as after any source change; the expectation is about `C1` against `C2`, the same blob emitted by the old and the new code generator, which agree on a blob holding no `Bits` site. A differing `C2` is a finding against this row. ⚑ *2026-10-14, E247 SPEC F1: `op-bits` carries two fields, so `Op` becomes a boxed sum and `C1` differs from the tracked binary at every `Op` site, not only at the family's own code; `C1 == C2` still holds, both generators reading the new declaration (priced under 1%, E247 SPEC §6)* |

### Decision 6: each operation's sequence

`rax` holds the first operand and `rcx` the second, as every `op-bytes` arm has
it (`lib/lowering/x64/mach.chiral:355-391`). Bytes in hex. `imm` is the
emitter's known constant, `c` a count in `rcx`.

| operation | at 64 | at 32 |
|---|---|---|
| `bxor`, `band`, `bor` | the `I64` arms, `48 31 C8`, `48 21 C8`, `48 09 C8`, and their imm32 forms | the same 64-bit arms: both upper halves are zero. An imm32 is used only when `imm32?` holds, so a constant at or above `2^31` takes `mov rcx, imm64` |
| `bnot` | `48 35 FF FF FF FF` | `35 FF FF FF FF` |
| `add`, `sub` | the `I64` arms | `01 C8`, `29 C8`; imm32 `05 id`, `2D id` |
| `eq` | `48 39 C8` then `setne` | the 64-bit form |
| `ltu`, `leu` | `48 39 C8` then `setae`, `seta` | the 64-bit form: zero-extended words compare unsigned as their low halves do |
| `lts`, `les` | the `I64` `<i` and `<=i` arms | `39 C8` then `setge`, `setg` |
| `rotl`, `rotr`, count `c` | `48 D3 C0`, `48 D3 C8` | `D3 C0`, `D3 C8` |
| `rotl`, `rotr`, count `imm` | `48 C1 C0 ib`, `48 C1 C8 ib`, `ib = imm mod 64` | `C1 C0 ib`, `C1 C8 ib`, `ib = imm mod 32` |
| `shl`, `shr`, count `c` | `48 D3 E0` or `48 D3 E8`, then `48 83 F9 40`, `48 19 C9`, `48 21 C8` | `D3 E0` or `D3 E8`, then `48 83 F9 20`, `48 19 C9`, `48 21 C8` |
| `sar`, count `c` | `BA 3F 00 00 00`, `48 83 F9 40`, `0F 43 CA`, `48 D3 F8` | `BA 1F 00 00 00`, `48 83 F9 20`, `0F 43 CA`, `D3 F8` |
| a shift, count `imm` | in range the `I64` imm8 arm; outside it `31 C0`, or `sar` at 63 | in range `C1 E0 ib`, `C1 E8 ib`, `C1 F8 ib`; outside it `31 C0`, or `sar` at 31 |
| `bits->i64`, `i64->bits` | nothing | admitted at 64 only (`K66` decision 6) |
| `zext` 32 to 64 | | nothing |
| `sext` 32 to 64 | | `48 63 C0` |
| `trunc` 64 to 32 | | `89 C0` |

The compares emit the negated condition, since `Bool` is tag 0 for true
(`lib/lowering/x64/mach.chiral:347`); the SPEC writes each `setcc` byte against
`x-setcc` (`:153-154`). The rotate bytes are the pin's; every other byte here
is the design's reading of the shift group on disk and the ModRM rule X8 states
(`docs/arcs/parts/emitted-speed-X8.md:98-100`), checked by the gate's rows at
both widths. FD-129 pins each opcode at 32 bits (`records/findings.md:4285`, §2): X86ADD:121 "ADD r/m32, r32" and X86ADD:30 "ADD EAX, imm32"; X86SUB:121 "SUB r/m32, r32" and X86SUB:30 "SUB EAX, imm32"; X86CMP:121 "CMP r/m32, r32", and the fixup's X86CMP:93 "CMP r/m64, imm8"; X86SHIFT:316 "SHL r/m32, CL", X86SHIFT:330 "SHL r/m32, imm8", X86SHIFT:421 "SHR r/m32, CL", X86SHIFT:435 "SHR r/m32, imm8", X86SHIFT:202 "SAR r/m32, CL" and X86SHIFT:216 "SAR r/m32, imm8"; X86XOR:121 "XOR r/m32, r32" and X86XOR:30 "XOR EAX, imm32"; X86MOV:37 "MOV r/m32, r32" for `trunc`, and X86MOV:211 "B8+ rd id" with X86MOV:212 "MOV r32, imm32" for `sar`'s clamp constant; X86MOVSXD:65 "REX.W + 63 /r" with X86MOVSXD:66 "MOVSXD r64, r/m32" for `sext`; X86CMOV:44 "CMOVAE r32, r/m32" for the clamp. The rotates at 32 are X86ROL:316 "ROL r/m32, CL" and X86ROL:421 "ROR r/m32, CL". The opcode cell sits one line above each mnemonic, cited by line alone since the 16-bit row repeats its text (FD-129 §2). The ModRM bytes stay this design's arithmetic for the gate to convict, since Vol. 2's ModRM table is unpinned (FD-129 §4).

No question here is NEEDS-AUTHOR. Decisions 1 and 4 are the ones a reviewer
should test hardest: the carrier is shared with `E245`'s SPEC, and R1 makes
`eq`, `ltu` and `leu` at 32 rest on every producer keeping the upper half zero.

## 6. The mint packet

- **Elements: one.** The carrier, the `Op` constructor, the arms at both widths
  and the fixups constrain each other: the generated signatures read `BitsOp`
  and `BitsW`, `op-parse` produces the constructor the encoders match, and R1
  holds only if every arm at 32 keeps it. Width 32 shares every site with 64,
  so splitting it buys a second BUILD RULE cycle over the same sums. Width 32's admitted-set entry joins them for the same reason: it is a kernel line in the same blob, and a width admitted with no arms, or arms with no admitted width, is half a width (§5 decision 5).
- **Band:** `UNASSIGNED`. The arc holds no reserved block (the bundle's arc
  header), so the mint takes the next free number tree-wide.
- **Catalog row:**
  `| E<NN> | **The Bits n family's lowering: the width carried from the kernel to the instruction, at 64 and 32, and width 32's entry in E245's admitted set.** E245 hands each Bits operation to the seam as a resolved name, the operation and its width ("rotl 64"), which no source symbol can spell; a Bits type lowers to nt-bits w and tt-bits w, so the TAL check, which runs outside the compiler's closure and which the gate runs over the lowered fixtures, types each operation at its width from a generated signature table. op-parse reads the name into one Op constructor, (op-bits BitsOp BitsW), over two closed sums, a conversion's BitsOp carrying its second width ("zext 32 64" is a zext to 64 at source width 32), so a width is one constructor and its arms. A Bits 32 word is held zero-extended in a 64-bit slot: the bitwise ops, eq, ltu and leu run as 64-bit instructions, add, sub, lts, les, the shifts, the rotates and bnot at the 32-bit operand size, zext is the identity, trunc is mov eax,eax and sext movsxd; an extern whose type names Bits 32 is refused at lowering, since its return is a word no arm produced. rotl and rotr are rol and ror at both widths, digits /0 and /1 (X86ROL), with no count fixup since the machine reduces the count mod the width; shl and shr at a register count end in cmp, sbb and and, sar clamps its count with cmovae, and a known count outside [0, w) emits the result K66 decision 5 fixes. Every arm is straight-line. No I64 operation changes. A closed count that is not a literal stays a register count until enforcement/N32. Consumers: E245's run rows, E205 steps 2 to 5, and K24's SHA-256 at Bits 32 | primitive | Intel SDM ROL/ROR via felixcloutier (X86ROL:322, :427, :481, :485); emitted-speed/X8 decisions 1, 3, 6; records/author-calls.md:626, :668 | OURS | records/author-calls.md:626 gives the family's lowering to lowering-and-emit and :668 the rotate to the family; E245's gate and E205 steps 2 to 5 wait on it, and K24 at width 32 under records/author-calls.md:734 | SH |`
- **Ledger row:**
  `| E<NN> | bits-lower | design | the Bits n lowering and width 32's admitted-set entry: resolved names, nt-bits and tt-bits, (op-bits BitsOp BitsW), the arms at 64 and 32 under the zero-extended form, rol and ror, the shift fixups | E245, records/author-calls.md:626, :668, :734, crypto-primitives/K71 | SH |`
- **Size:** about 340 lines over ten `lib/` files, estimated, plus the gate. `lib/typing/kernel.chiral` gains width 32's entry in `E245`'s admitted set, a line or a few, once `E245` has built the set.
  `lib/prelude/prelude.chiral` gains `BitsW`, `BitsOp` (about eighteen
  constructors), `op-bits` and its `op-name` arm with the two name functions,
  about 35 lines. `lib/lowering/lowspec.chiral` and `lib/lowering/tal/ssa.chiral`
  one constructor each. `lib/lowering/compile-front.chiral` the `Bits` arm in
  `term->ntalty`, about 3, reading `E245`'s term constructor.
  `lib/lowering/compile-back.chiral` the `nt-bits` arm, the generated
  signature table and the extern refusal at 32, about 40. `lib/lowering/upper/lower.chiral` the `ttype` arm (⚑ *2026-10-14, E247 SPEC F3: the arm goes in `ntalty->talty`, `lib/lowering/compile-back.chiral:26-30`; `ttype` reads `UT`, which nothing outside `lower.chiral` builds*)
  and the view-on-literal rule, about 12. `lib/lowering/tal/check.chiral` the
  `tal-ty=?` arm, about 3. `lib/lowering/tal/erase.chiral` the resolved-name
  parse as `op-parse`'s final arm and the unary arms in `erase-prim`, about 45.
  `lib/lowering/x64/mach.chiral` about 190: some twenty encoder definitions,
  `bits-bytes` and `bits-bini` over decision 6's table, one arm each in
  `op-bytes` and `bini-body`, and the `sar` clobber keys. The basis is X8's
  measurement of one constructor's edit set, six sites in three files for
  `op-mulhu` (`docs/arcs/parts/emitted-speed-X8.md:57-72`), and X8's estimate
  of twelve lines in `mach.chiral` for two 64-bit rotates (`:372-375`), scaled
  to decision 6's table of eighteen operations at two widths through one
  constructor. Inside the blob, so one BUILD RULE cycle: build-new, test,
  promote, and the fixpoint at `C1 == C2` per decision 20.
- **The gate, for the SPEC to fix.** Run rows, each at both widths, waiting on
  `E245`'s typing: every operation against the same computation on masked
  `I64` over fixed samples; `rotl` and `rotr` at every literal offset, 0 to 63
  and 0 to 31; each shift and rotate at a register count of `w`, `w + 1` and
  `−1`, and 2^63, the count produced by a closed call; each shift at a folded
  count of `w` and of −1; `trunc` of a constant word whose upper half is set,
  which takes the `bini` form (decision 10); `ck-fn` over every function the
  gate's fixtures lower, each answering `chk-ok` or refused only in the one
  class `tools/test/opt-census.sh` pins, a call to the function's own outlined
  `$0` block; an extern whose type names
  `Bits 32`, refused at lowering by name (decision 4); `rotl x 1` against `rotr x 1` on a word with one bit set, which
  convicts the digit; `ltu` and `leu` where the top bit separates them from
  `lts` and `les`, at bit 63 and at bit 31; a zero-extension row that takes
  every 32-bit operation's result through `zext` and `bits->i64` and finds the
  upper half zero; `sext` and `trunc` at a negative low word; the view round
  trip; at `Bits 32`, `bits->i64` applied to a `Bits 32` word, refused `jg-bits-conv` at load, the 64-only view clause reachable only with a second width (E245's C8 and C11, `docs/elements/specs/E245-spelled-width-family-bits-n-SPEC.md:161`, `:164`); a row that fails when `BitsW`'s constructors and E245's `bits-widths` disagree, or when the generated TAL table's names differ from `bits-resolved`'s list (C2 to C4, `:155-157`); `K66`'s run rows at 64 (`docs/arcs/parts/crypto-primitives-K66.md:286-292`, C11); and E245's R15 (`:185`), which this lowering makes compile, so this build retires R15 and its row reads the program's result. Mutants: the rotate digits swapped, red at the offset-1 row; REX.W
  dropped from the 64-bit rotate, red at the offsets from 32; the shift fixup
  dropped, red at the count-`w` row; the fixup's `cmp` at the 32-bit operand
  size, red at the count-2^63 row, which the −1 row does not convict; the
  `sar` clamp at 0 in place of `w − 1`, red at `sar`'s count-`w` row; a
  unary `bits-bini` arm that drops its bytes, red at the constant `trunc` row;
  `ttype` lowering every width to `tt-bits 64` (⚑ *moved to `ntalty->talty` as M-NTW, E247 SPEC F3*), red at the `ck-fn` row; the
  extern refusal dropped, red at its row; the 32-bit `add` emitted at 64, red at the zero-extension row on a
  carry; `lts` at 32 compiled as the 64-bit compare, red at bit 31; `ltu`
  emitted signed, red at the top bit; `op-parse` reading every width as 64,
  red at the 32-bit rotate rows; `bnot` at 32 with REX.W, red at the
  zero-extension row; `tal-ty=?` equating `tt-bits` with `tt-i64`, red at a
  TAL-check row that hands an `I64` to a `Bits 32` operation in hand-written
  TAL; the views admitted at any width, red at the `Bits 32` view row; a `BitsW` list without `bw32`, red at the agreement row; E245's mutant ME, the elaboration dropped (`docs/elements/specs/E245-spelled-width-family-bits-n-SPEC.md:437`), red at every run row once R15 retires; `trunc` emitted as byte `90`, which leaves the upper half (R1), red at the `trunc` row at a negative low word; and the two of `K66`'s mutants C11 names beside the rotate swap, conv ignoring the width, red at a mixed-width row at 32, and `i64->bits` read as sign extension below 64, which C8 makes unreachable since the view stays at 64; its counterpart is `zext 32 64` emitted as `movsxd`, red at the zero-extension row on a word with bit 31 set.
- **Related:** [[arcs/crypto-primitives-arc]], `crypto-primitives/K66`,
  `K24`, `K67`, `K68`, `KL1`, `emitted-speed/X8`, `enforcement/N32`,
  [[decisions/decision-instrument-word-width]], [[records/author-calls]].

### Needed and unrostered

| need | why this design needs it | where it would sit |
|---|---|---|
| the `records/findings.md` row for the `X86ROL` pin | §2 quotes the pin; the research skill writes a row per pin, and this run's write surface excludes `records/` | `records/findings.md`, an `FD` row, by the orchestrator or a `research` run. ⚑ *Discharged by FD-129 (`records/findings.md:4285`), 2026-10-14.* |
| a pin of the Intel SDM Volume 1 statement that a 32-bit operation zero-extends its result in 64-bit mode, and of the REX.W-less `add`, `sub`, `cmp`, shift, `xor`, `movsxd` and `mov` entries | R1 rests on the first, and decision 6's bytes at 32 on the rest; the gate convicts a wrong byte meanwhile (decision 14) | `research`, owed by this row before its SPEC closes. The mint does not wait on it: R1 is chosen on the fact observed in §2, re-run by the DESIGN audit, and X8 decision 6 lets an observing gate carry an ISA fact (`docs/arcs/parts/emitted-speed-X8.md:310`). ⚑ *Discharged by FD-129 (`records/findings.md:4285`), 2026-10-14, all but Vol. 2's ModRM table, which stays unpinned and the gate's.* |
| `E218` re-read against the resolved names | `eval-prim`'s table lists 40 names and none of this row's (decision 16) | `enforcement`, a `revisit` of `E218`'s design |
| `K67`'s load of a 32-bit word producing the zero-extended form | R1 holds only if every producer keeps it (decision 4) | `crypto-primitives/K67`'s design, which is `open` |
| `emitted-speed/X8` re-read against `records/author-calls.md:668` and this design | decision 18 divides the work; X8's `I64` surface is X8's | `emitted-speed`, a `revisit` of X8 |
| a bank for words and the machine operation set | no bank holds the concept (§2) | `docs/banks/`, a bank-building run |
| a unary prim form | decision 10 repeats the operand; `B6` holds the form and no roster row holds `B6` | `emitted-speed`, a roster row, if the redundant load is measured to matter |

Every `E#` named here is minted: E205, E218, E245. Every roster row named
exists: `crypto-primitives/K24`, `K56`, `K57`, `K66`, `K67`, `K68`, `KL1`,
`emitted-speed/X8`, `enforcement/N32`.

## 7. Design audit, 2026-10-14

`pipeline-audit` at DESIGN level, read at `31f82cd` and checked again at
`5108a7c`. The commits between append to `records/author-calls.md`,
`records/findings.md` and `records/crypto-primitives.md` and move no line this
design cites. **Verdict: PASS.** This run mints nothing: the orchestrator runs
`pack.py crypto-primitives/K71 --mint`. The status moves from `draft` to
`audited`.

**The charter.**

1. *Citation truth.* Every `file:line` in §1 to §6 was opened. One claim had
   no source: §1 gave K24's load and store path *"as relayed to this run"*. It
   is at `docs/arcs/parts/crypto-primitives-K24.md:243`, and the counts are
   there too; both are now cited. Two citations sat in the agent tier, the bank
   and X8's revisit at `.planning/DISPATCH-QUEUE.md:836` and `:834`; they now
   cite K66's decision 12 and this file's own needed-and-unrostered row. The
   probe directory is gitignored, and §2 now says so. The roster row's title,
   copied into this file's frontmatter, still cites the queue; that text is the
   arc's.
2. *Phantom feature.* No bank holds the concept. Nothing in §3 is built: no
   rotate, unsigned compare or 32-bit operand form is in `mach.chiral`, and the
   one `movsxd` there is a memory form inside the jump-table encoder
   (`lib/lowering/x64/mach.chiral:1133-1141`). `x-setcc` takes a condition
   code, so `setae` and `seta` are two codes for a built encoder.
3. *Shape honesty.* Three carriers, distinct in where the width lives; two
   representations; three constructor shapes. Shape B's forbids overstated what
   it buys, and two limits are now stated below.
4. *Decision discipline.* Decision 16 defers to `E218`, minted. Decision 17
   defers to `KL1` and decision 18 to X8, both roster rows, which the deferral
   rule allows (`docs/definitions/working-discipline.md:74-84`). No decision is
   NEEDS-AUTHOR, and none answers an open call.
5. *Mint packet.* `UNASSIGNED` matches the bundle. The catalog row has seven
   cells and the ledger row six, as E245's do (`docs/elements/catalog.md:676`,
   `docs/elements/ledger.md:498`). One element, for the reason §6 gives. Every
   `E#` named is minted.

**Decision 1 tested hardest: is a name with a space unspellable?** Yes, from
source. The reader ends an atom at a space (`lib/surface/sexp.chiral:74-78`)
and has no quoted-symbol form. `def`, `declare`, `extern` and `porttype` each
refuse a non-symbol name, elaboration builds a prim only from a symbol, and
the module bundler hands every module to the same reader as text. A string
literal stays a value. Hand-built TAL can spell one, and is meant to, since the
gate's TAL row builds its instruction by hand. *Can a pass see or fold it?*
`fold-prim` and `fold-cmp` match by name and miss; `fold` records a constant at
`tt-i64` alone. Two passes must see it, and decisions 2 and 3 now say so:
`lowerable-prim?` reads names through `op-parse`, so the parse sits in its
final arm; and `lower` skips a def whose prim has no signature, so the
generated table goes into the one list `lower-defs` receives. `prune-fix`
reads calls alone, so it never sees a prim. *What the carrier buys.* The TAL
check that Shape B feeds is outside the compiler's closure by PRB-70, and only
`opt-census.sh` runs it, over the compiler's own blob, which holds no `Bits`
site. Under B as drafted no instrument would ever have type-checked a `Bits`
function. The gate now runs `ck-fn` over every function its fixtures lower,
with a mutant at `ttype` it must convict. A value carried through `tt-word`
still escapes the check, and Shape B says so. The call stands: B is still the
only shape a second checker can convict a width confusion in, and the gate is
now where it does.

**Decision 4 tested hardest: does every producer of a `Bits 32` keep the
upper half zero?** Each arm at 32 in the table was read byte by byte. The
32-bit `add`, `sub`, `bnot`, shifts, rotates, `sar`'s `cmovae` and `trunc`
write a 32-bit register, which zero-extends; the bitwise arms run at 64 over
two zero halves, and their imm32 form is taken only under `imm32?`, so no
sign-extended immediate sets the upper half; `xor eax, eax` writes zero.
`i64->bits` is admitted at 64 alone, so `trunc` is the one entry from `I64`.
Slots, arguments, returns and fields move 64 bits under REX.W. Two producers
were missing. *A constant operand to a unary operation:* decision 10's repeated
operand makes the second operand a known constant whenever the first is, and
the emitter then takes the `bini` form
(`lib/lowering/mach/emit-core.chiral:152-161`), which the design never gave a
unary arm; a `trunc` of decision 12's constant would have reached it. Decision
10 now gives every unary `bits-bini` arm its `bits-bytes` bytes, with a gate row
and mutant. *An extern:* a crossing's return is a word no arm produced, and an
ABI leaves its upper bits to the callee's convention,
LLVMLANGREF:1333 "kind of extension used is target-specific."
and LLVMLANGREF:1340 "value should be zero-extended to the extent required by the target's" (the pin FD-19 reads).
Decision 4 now refuses an extern whose type names `Bits 32` where its
signature lowers, with a row and a mutant; no consumer declares one. `K67`'s
load stays residue, and K24 enters by `trunc`.

**The count fixups, at w, w + 1, −1 and 2^63.** The rotate's pin quote
resolves at X86ROL:481, and the masked count is the count's low five or six
bits read as an unsigned register value, which is its least non-negative
residue: 0, 1, `w − 1` and 0 at the four counts, each `K66` decision 5's mod
`n`. `cmp rcx, w`, `sbb rcx, rcx`, `and rax, rcx` gives zero at all four, since
the 64-bit compare reads −1 and 2^63 as past `w`; `sar`'s clamp gives `w − 1`,
the sign. Every byte in decision 6's table was decoded against its ModRM: the
`cmp` is `83 /7`, `sbb` is `19 /r`, `cmovae` is `0F 43 /r` with `ecx` as the
destination, and the shift digits are `/4`, `/5` and `/7`. One mutant the gate
did not convict: the fixup's `cmp` at the 32-bit operand size, the natural
slip under decision 6's rule that a 32-bit form is the 64-bit one less REX.W,
passes at −1 and fails at 2^63. The gate gains the 2^63 count and that mutant,
and decision 7 states the compare's width. Decision 9's out-of-range literal
arm is reached at −1 by `(- 0 1)`, now named.

**The fixpoint.** `C1 == C2` compares the same new blob emitted by the old and
the new code generator, and `C1` differs from the tracked binary as after any
source change, the family's own code and the admitted-set line included. The
blob holds no `Bits` site, no `I64` arm moves, and each new clobber key carries
a resolved name, so no `I64` key gains a register. Decision 20 now says this.

**Width 32's admitted-set entry.** K24's revisit hands it here,
`docs/arcs/parts/crypto-primitives-K24.md:396` and CP-46's owed line
(`records/crypto-primitives.md:434`), on `K66`'s pricing at
`docs/arcs/parts/crypto-primitives-K66.md:195-196` and the handoff at
`:441-442`. E245's catalog row reads *"64 built"*
(`docs/elements/catalog.md:676`), and this packet's row adds 32's entry after
it, so the two agree. E245's row still says no row holds its lowering, which
this row now does (owed below).

**The pin.** `X86ROL` matches its recorded `sha256`. ROL `/0` and ROR `/1`
resolve at X86ROL:322 and X86ROL:427, beside X86ROL:323 and X86ROL:428; the
imm8 forms at X86ROL:336 and X86ROL:441; the count at X86ROL:481 and
X86ROL:485. `tools/xlat/xlat.sh check` resolves all eleven quotes in this file
(11 resolved, 0 moved).

**The zero-extension pin: the SPEC needs it, the mint does not.** R1 was chosen
on the fact as observed, and this run re-ran the observation from the design's
binaries: `p-z32` exits 3 under the 32-bit rotate and the stock `shl` 102, and
`p-digit` exits 3 under `gen1-rot` and 0 stock. X8 decision 6 lets an observing
gate carry an ISA fact (`docs/arcs/parts/emitted-speed-X8.md:310`), and §6's
zero-extension row is that gate. The needed-and-unrostered row now says the
mint does not wait on it.

**Measurements.** R1 leans on `r32` against `m32`, so both were re-run from the
design's binaries in `.scratch/k71-audit/`, three times each: `r32` 0.210,
0.234, 0.209 s and `m32` 0.330, 0.332, 0.327 s, each exiting 111. That is
36% to 37% less, inside the design's "a third". `od` finds `c1 c0 0d` preceded
by `ff`, so no REX.W. The 64-bit rotate figures carry no decision and stand as
measured.

**Prior art.** Jasmin's sized words and HACL\*'s `uint_t U32` are pinned as §2
cites them. Queries over `records/findings.md`: `zext` 0, `movsxd` 0,
`32-bit operand` 0, `upper half` 1 (an unrelated `I64` line). The ABI's rule
for a narrow return is in `LLVMLANGREF`, which FD-19 pins, quoted above. How a
compiler holds a 32-bit value in a 64-bit register, LLVM's or Go's x86-64
backend, is unpinned; the SPEC owes it only if it cites one.

**FIXes made here.** §1's K24 citation and the relayed claim; the two agent-tier
citations; the probe directory's status; Shape B's two limits and the call's
paragraph on where B's check runs; decision 2's routes and the two passes that
read a name; decision 3's list; decision 4's producers, the extern refusal and
its prior art; decision 7's four counts, the compare's width and the clobber
keys; decision 9's −1 case; decision 10's `bini` arm; decision 20's reading of
`C1`; the catalog row's TAL clause and extern refusal; the size at about 340
lines; the gate's 2^63 count, folded −1, constant `trunc`, `ck-fn` and extern
rows, and five mutants; the zero-extension pin's row. Frontmatter:
`status: audited`.

**FLAGs.** None.

**Owed outside this file.**

- The arc's K71 roster row (`docs/arcs/crypto-primitives-arc.md`): its text
  says *"K66 is its only consumer"*, and K24 consumes width 32; it cites
  `.planning/DISPATCH-QUEUE.md:834`, an agent-tier line, for X8's revisit.
- E245's catalog row (`docs/elements/catalog.md:676`): *"Lowering is
  lowering-and-emit's under :626, and no row there holds it yet"* now has a
  holder, `crypto-primitives/K71`, on the crypto arc.
- E245's SPEC: it implements decisions 2 and 3's side of the carrier, the
  resolved name on the kernel's application, and it receives the extern refusal
  at `Bits 32` as a lowering rule beside its own refusals at load.
- `records/findings.md`: the `FD` row for the `X86ROL` pin, and the research
  row for the zero-extension pin before the SPEC closes (§6). ⚑ *FD-129 is both (`records/findings.md:4285`), 2026-10-14.*
- `docs/benchmarks/OPT-CANDIDATES-2026-09.md:275` cites `erase-prim` at
  `lib/lowering/tal/erase.chiral:153-157`; it sits at `:158-162`.

**Next step.** Mint: `pack.py crypto-primitives/K71 --mint`. Its SPEC and
E245's read each other at the carrier (`docs/arcs/parts/crypto-primitives-K66.md:228-230`).
