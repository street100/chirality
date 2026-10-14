---
row: crypto-primitives/K66
arc: crypto-primitives
title: the `Bits n` spelled-width family: the type and its operations. **The problem it solves**: a Keccak lane is a 64-bit pattern, and the tree has only `I64`, a signed value whose prelude carries sixteen operations and no rotate (`lib/prelude/prelude.chiral:36-39`), so a lane's width is a fact about the code and never about its type. `records/author-calls.md:626` rules the family: a hex or binary literal's width is its digit count, leading zeros counted (`0x0000000000008082` is `Bits 64`), and decimal stays `I64`; bits carry no sign, and signedness lives in the operations (signed and unsigned compare, arithmetic and logical shift); no conversion is implicit, so zero-extend, sign-extend, truncate and the `I64` views are named operations and a width mismatch is a type error; arithmetic wraps at the width. `:668` adds the rotate, a primitive at the width. **The operations `E205` reads**: XOR, AND, complement, a shift at the width to place a constant's bits, and the rotate, with the fixture's samples as `Bits 64` constants (CP-39). **Widths**: the ones the canonical profile needs, 64 first, built so a width is added without a restructure (`:626` expansion 1). **Placement**: the type is the kernel's, raw layer and phase 1, before crypto in the author's order, and its lowering is `lowering-and-emit`'s (`:626`). The radix and the spelled digit count in the datum are `surface-syntax/SY6`'s, and until this row builds a hex literal is refused at type-check with a named reason. **Security condition**: a shift or rotate count is read from a public constant. UNS-54 lists a count among the routes to an observable that no document enumerates, and `KL1` pins whether it is one. **Waits on** `SY6` for a hex constant; the type, its operations and the `I64` views wait on nothing. `E205` steps 2 to 5 wait on it
kind: primitive
origin: new
req: 2, 9
status: draft
updated: 2026-10-14
---

# crypto-primitives/K66: the `Bits n` spelled-width family: the type and its operations. **The problem it solves**: a Keccak lane is a 64-bit pattern, and the tree has only `I64`, a signed value whose prelude carries sixteen operations and no rotate (`lib/prelude/prelude.chiral:36-39`), so a lane's width is a fact about the code and never about its type. `records/author-calls.md:626` rules the family: a hex or binary literal's width is its digit count, leading zeros counted (`0x0000000000008082` is `Bits 64`), and decimal stays `I64`; bits carry no sign, and signedness lives in the operations (signed and unsigned compare, arithmetic and logical shift); no conversion is implicit, so zero-extend, sign-extend, truncate and the `I64` views are named operations and a width mismatch is a type error; arithmetic wraps at the width. `:668` adds the rotate, a primitive at the width. **The operations `E205` reads**: XOR, AND, complement, a shift at the width to place a constant's bits, and the rotate, with the fixture's samples as `Bits 64` constants (CP-39). **Widths**: the ones the canonical profile needs, 64 first, built so a width is added without a restructure (`:626` expansion 1). **Placement**: the type is the kernel's, raw layer and phase 1, before crypto in the author's order, and its lowering is `lowering-and-emit`'s (`:626`). The radix and the spelled digit count in the datum are `surface-syntax/SY6`'s, and until this row builds a hex literal is refused at type-check with a named reason. **Security condition**: a shift or rotate count is read from a public constant. UNS-54 lists a count among the routes to an observable that no document enumerates, and `KL1` pins whether it is one. **Waits on** `SY6` for a hex constant; the type, its operations and the `I64` views wait on nothing. `E205` steps 2 to 5 wait on it

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** a lane is typed by its width. `(Bits 64)` exists as a type beside
  `I64`; XOR, AND, OR, complement, the three shifts, the two rotates, wrapping
  add and subtract, equality and the signed and unsigned compares are operations
  at the width; the `I64` views and the width conversions are named operations;
  and a program that mixes widths, or mixes `Bits` with `I64`, fails at load.
  E205 steps 2 to 5 then write `St` as 25 named `Bits 64` fields and call the
  rotate at that width (`docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:164-189`).
- **Serves:** requirement 2 of [[arcs/crypto-primitives-arc]], whose observable
  reads that the module *"carries the lane width as an erased index"*, amended
  at `records/author-calls.md:661` to a module with no width index and a 64-bit
  lane; the lane's type is where that 64 is now stated. Requirement 9
  (`docs/arcs/crypto-primitives-arc.md:1159`), *"Every guarantee a primitive
  gives is stated in its signature"*, which asks this design for four
  placements, stated in §5 decision 9. The arc assigns both at
  `docs/arcs/crypto-primitives-arc.md:1368-1369`.
- **Goal:** [[goals/own-web]], condition 4.

## 2. What the tree holds

Measured 2026-10-14.

- **Bank:** no bank holds a word type or a machine operation set. The bundle's
  bank matches are incidental, and `emitted-speed/X8` recorded the same absence
  for the operation set and left the bank owed
  (`docs/arcs/parts/emitted-speed-X8.md:311`). This run builds no bank, since
  its write surface is this file; the bank is carried out as residue.

### The rulings this row executes

| ruling | what it fixes here | where |
|---|---|---|
| `records/author-calls.md:626`, ruled 2026-10-03 | spelled width from the digit count, decimal stays `I64`, bits carry no sign and signedness lives in the operations, no implicit conversion, arithmetic wraps at the width, rotate a primitive at it; expansion 1, the widths canonical needs, built so a width is added straightforwardly | the row's cell, `docs/arcs/crypto-primitives-arc.md:1344` |
| `records/author-calls.md:668`, ruled 2026-10-14, option (a) | the family owns the 64-bit rotate; the correction inside it records that a two-shift rotate on `I64` is right at every offset, and the family exists to type the lane as to width, secrecy and byte order | `:668` |
| `records/author-calls.md:734`, `unreviewed` | whether the family reaches `lib/evidence/`; the K24 design reads it as no and says either answer leaves the shape unchanged | `:734` |
| UNS-55, the author's direction of 2026-10-14 | what a value may be is fixed where it is declared, and a type rule makes the wrong program inexpressible | `records/lenses/unspoken.md:759-771` |

### The live tree

| what exists | where | rung | reached by |
|---|---|---|---|
| a primitive type is a name: `v-primty (n Str)`, equal by `str-eq` | `lib/typing/kernel.chiral:29`, `:731` | IMPLEMENTED | every `I64`, `Str` and `Bytes` |
| the surface's base types are three names | `lib/surface/parse.chiral:452` | IMPLEMENTED | the surface |
| an integer literal is `I64` and nothing else | `lib/typing/kernel.chiral:841` | IMPLEMENTED | every literal |
| a global is stuck under the kernel's evaluation, so a call such as `(rho-off 1 2)` never normalizes to a literal at check time | `lib/typing/kernel.chiral:691` | IMPLEMENTED | conv, refinement checking |
| the closed `Op` sum, sixteen 64-bit operations, holding neither a rotate nor an unsigned compare nor a complement | `lib/prelude/prelude.chiral:36-39` | IMPLEMENTED | the erase boundary and the emitter |
| the bitwise externs on `I64`: `band`, `bor`, `bxor`, `shl`, `shr`, `sar` | `lib/prelude/prelude.chiral:67-72` | IMPLEMENTED | `lib/crypto/chacha.chiral`, `lib/crypto/keccak-p.chiral` |
| `op-parse` maps an extern's name to its `Op` | `lib/lowering/tal/erase.chiral:101-107` | IMPLEMENTED | erase |
| the lowered type carries one integer, `tt-i64` | `lib/lowering/tal/ssa.chiral:21-22` | IMPLEMENTED | TAL |
| the shift encoders, `cl` form and imm8 form with a `0..63` guard | `lib/lowering/x64/mach.chiral:325`, `:335`, `:1025-1027` | IMPLEMENTED | `op-bytes`, `bini-body` |
| `xor rax, imm32`, sign-extended, so a complement at 64 is one instruction with no new `Op` | `lib/lowering/x64/mach.chiral:855`, `:1021` | IMPLEMENTED | `bini-body` |
| the 32-bit lane idiom inside `I64`: `rotl32` at four operations over `M32` | `lib/crypto/chacha.chiral:28-29` | IMPLEMENTED | ChaCha20 |
| ρ's offset generator returns a plain `I64` from two refined coordinates; ι's bit generator takes a refined round index | `lib/crypto/keccak-p.chiral:31`, `:60` | IMPLEMENTED, gated by phase 38 | E205 step 1 |
| a shift count is masked to six bits in emitted code, so a shift by 64 is the identity | `docs/arcs/parts/crypto-primitives-K2.md:177-190` | measured | the K2 design |
| `emitted-speed/X8` chose `rotl` and `rotr` as two 64-bit `Op` constructors on `I64`, rotate by `n` equal to rotate by `n mod 64` | `docs/arcs/parts/emitted-speed-X8.md:274`, `:307` | DESIGNED, unminted | `docs/arcs/emitted-speed-arc.md:333` |
| a concrete type index lowers, minted as E243 | `docs/elements/catalog.md:674`, `docs/elements/ledger.md:496` | DESIGNED | `lowering-and-emit/LE34`, GAP-29 at `records/lenses/gaps.md:397` |
| `grep -rn Bits lib` returns nothing | measured by the E205 SPEC, `docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:57` | absent | |
| the K4 design names the family as owed a roster row | `docs/arcs/parts/crypto-primitives-K4.md:355` | lapsed by `884de97`, which rostered it | |

### What the first consumer reads

E205 step 2 needs `Bits 64` with XOR, AND and complement, a shift at the width
to place a constant's bits, and a literal or a view for the fixture
(`docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:176-178`). Step 3 needs
the rotate at `Bits 64` (`:188-189`). The fixture's samples are `Bits 64`
constants written once in source (`:136`), and until `surface-syntax/SY6` admits
`0x` they are built through an `I64` view (`:67`). Every rotate count E205 writes
is a literal (θ's one) or a call on literal coordinates (`rho-off` at
`lib/crypto/keccak-p.chiral:31`), and every shift count is a literal bit position.

### Prior art, from pins already in the tree

`records/findings.md` FD-76 (`:3045`) answers the literal half and names the one
spelled-width precedent. Cryptol types a hex or binary literal as a bit vector
whose length the digits set, HXCRYPTOL:337 "bit sequences of a fixed length (i.e., they have type ``[n]`` for",
with the worked line HXCRYPTOL:347 "0x1234              // : [16],  4 * number of digits",
and rotates are operators on `[n]`, HXCRYPTOL:268 "|  ``>>`` ``<<`` ``>>>`` ``<<<`` ``>>$``  | left            |".
Jasmin fixes the sign rule `:626` took, JASMINCCS:1320 "terpretation: types only distinguish between sizes, whereas signed",
and closes the sizes, JASMINCCS:3858 "vectors of some predetermined sizes, or arrays of such bit-vectors.",
the list running `T_U8` to `T_U256` at `JASMINCCS:3869-3879`. Queries run:
`Cryptol`, `Jasmin`, `FaCT`, `rotate_left`, `modular type`, `bitvector`,
`bit-vector`, `Bits n` over `records/findings.md`. `rotate_left` and `modular
type` match nothing, and FD-76 records Ada's modular types as not fetched. No
source was fetched by this run.

### Measured here: what a rotate and a wrapper cost

Four probes, each a 200,000,000-iteration tail-recursive loop whose step is the
only difference, compiled by `bin/chirality compile` and timed three times with
bash `time`; each exits 111, the expected `0x0123456789ABCDEF & 127`.

```
xor   (bxor x 81985529216486895)                     0.332  0.348  0.378 s
rotc  (bor (shl x 13) (shr x 51))                    0.471  0.427  0.479 s
rotr  (bor (shl x (cnt k)) (shr x (- 64 (cnt k))))   0.903  0.983  0.905 s
wrap  (case (unw (bxor x K)) ((w v) v)),
      (data W () (w (v I64)))                        2.105  1.676  1.638 s
```

The disassembled step of `rotc` is 21 instructions holding `shl $0xd`, `shr
$0x33` and `or`, each operand stored to and reloaded from the frame; the `xor`
step is about 12. No `rol` appears in either binary. A rotate as two shifts and
an OR therefore costs about 0.5 ns over one bitwise operation in this loop, and
one with a computed count costs about 2.8 ns over it. `wrap`'s constructor calls
a bump allocator that writes a tag word and the field, 16 bytes per value, and
the loop runs 4.4x to 6.3x the `xor` loop. A one-field data type is boxed on this
backend.

## 3. The delta

Subtracting §2 leaves four things, and none is built anywhere.

1. **A type whose identity includes a width.** The kernel's primitive types are
   names compared as strings (`lib/typing/kernel.chiral:731`), and no form takes
   a number.
2. **Operations typed at the width**, refusing `I64` operands and mixed widths,
   with the rotates, the complement and the unsigned compares that the `Op` sum
   lacks (`lib/prelude/prelude.chiral:36-39`).
3. **A rule for what a shift or rotate count may be.** The row's security
   condition reads the count from a public constant, and nothing in the tree
   can state it: a count is any `I64`, and a global does not normalize at check
   time (`lib/typing/kernel.chiral:691`).
4. **The views, the conversions and the literal rule**: `I64` to `Bits 64` and
   back, zero-extend, sign-extend and truncate between widths, and the typing of
   a hex or binary literal once `SY6` carries its radix and digit count.

The lowering of each operation is a fifth part, and `:626` gives it to
`lowering-and-emit`, which holds no row for it (§6 residue).

**Verdict:** a real delta.

## 4. The shapes

The tree does not settle the shape. It holds a name-keyed primitive type, a
data-term index the checker accepts and the lowering is only now gaining
(E243), and a boxed one-field data type, and each is a candidate.

### Shape A: one primitive type per width, Jasmin's closed list

- **Form:** `Bits64` joins `I64` as a primitive name at
  `lib/surface/parse.chiral:452`, and each width carries its own extern block:
  `b64-xor`, `b64-rotl` and the rest. A second width is a second name and a
  second block.
- **Costs:** the least kernel change: a name, a literal rule, and externs that
  `op-parse` maps to the existing `Op` constructors at 64. Each width repeats
  the whole operation block, and each pair of widths needs its own named
  conversion, so the conversion count grows with the square of the width count.
- **Forbids:** any operation written once over widths. The `(Bits n)` spelling
  `:626` rules is replaced by a name the author did not choose.

### Shape B: one type former over a literal width, the operations typed over it

- **Form:** `(Bits n)` is one kernel type former whose index is a width literal
  from an admitted set, 64 the one built. Two `Bits` types are equal iff their
  widths are equal. Each operation is declared once and typed at the width of
  its operands: `(-> (Bits n) (Bits n) (Bits n))` for the bitwise and wrapping
  operations, `(-> (Bits n) (Bits n) Bool)` for the compares, and a conversion
  names its target width as a literal. The width reaches the erase boundary at
  every operation, where it selects the instruction and, below 64, the masking.
  A user def names concrete widths in its signature; it takes no width
  parameter.
- **Costs:** a type former in the kernel's term and value sums with its conv,
  eval and quote arms, a typing rule that reads the width off the operands, and
  a width carried to erase. A new width is one entry in the admitted set plus
  that width's lowering arms, with no new operation names. The compiler's blob
  changes, so one BUILD RULE cycle.
- **Forbids:** a width mismatch, an `I64` where `Bits` is expected and the
  reverse, an unadmitted width, a width chosen at run time, and a def generic
  over width, which has no consumer and whose lowering would need
  monomorphization.

### Shape C: a library data type indexed by a width term

- **Form:** `(data Bits ((0 n Width)) (bits (v I64)))` in `lib/prelude/`, the
  operations as defs that unwrap, compute on `I64` and rewrap.
- **Costs:** no kernel change. §2's `wrap` probe measured a 16-byte allocation
  per constructed value and a loop 4.4x to 6.3x slower, which requirement 5's
  no-allocation-in-the-inner-loop rule refuses for a lane. A def at a concrete
  index does not lower until E243 builds (GAP-29, `records/lenses/gaps.md:397`).
- **Forbids:** little. The `I64` inside is one `case` away from every `I64`
  operation, and keeping the constructor private waits on `enforcement/N54`
  (`records/lenses/unspoken.md:759-771` lists it unbuilt), so the type states a
  width it cannot hold to.

## 5. The call

- **Chosen: Shape B.** It is the `(Bits n)` the author ruled at
  `records/author-calls.md:626`, and the width rides the type as Cryptol's `[n]`
  does (HXCRYPTOL:337). Its admitted set is Jasmin's closed list of sizes
  (JASMINCCS:3858), which is expansion 1's *"what we need for canonical in a way
  extending is possible"*: a width enters as one entry and its lowering arms.
  Shape A spends the operation block again at every width and the conversions
  at every pair. Shape C allocates per lane value, measured in §2, and leaves the
  lane one `case` from `I64`.

**What the call costs, stated.** A kernel change inside the compiler's blob, and
a row whose run rows wait on a lowering no arc has rostered (§6 residue). The
width carrier at the erase boundary is constrained by both rows, so the two
SPECs read each other.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Which shape carries the width | RESOLVED, Shape B | The paragraph above, on `records/author-calls.md:626` and §2's `wrap` probe |
| 2 | Which widths are admitted | RESOLVED, 64 built; a width enters with the consumer row that moves onto it | `:626` expansion 1. Keccak's lane is 64 (`records/author-calls.md:78`). ChaCha20 and SHA-256 run on masked `I64` today (`lib/crypto/chacha.chiral:28-29`, `:734`), so 32 enters when a row moves one of them onto `Bits 32`, and 8 with `K51`'s byte-wide form. A literal or annotation at an unadmitted width, such as `0b101` at width 3, is refused at load with a named reason |
| 3 | What a shift or rotate count may be | RESOLVED, a closed term of type `I64`: one mentioning no variable the enclosing def binds | The row's security condition puts the count on a public constant, and UNS-55 asks a type rule to make the wrong program inexpressible (`records/lenses/unspoken.md:759-771`). A closed term reads no input, so no secret reaches it, and the checker decides closedness by a walk over the elaborated term. A literal-only rule was weighed and drops: globals are stuck at check time (`lib/typing/kernel.chiral:691`), so ρ's 25 counts would have to be transcribed as literals, which the widened `K2` cell rules out in favour of `rho-off` (`docs/arcs/crypto-primitives-arc.md:203`, `lib/crypto/keccak-p.chiral:31`). A literal count outside `[0, n)` is refused at load |
| 4 | A run-time count that is public, such as a loop index | DEFERRED to `crypto-primitives/K68` | A run-time count is public only by a label, and the label is `K68`'s carrier after `GS2` (`docs/arcs/crypto-primitives-arc.md:1346`). Until then the closed-term rule refuses it, and E205 writes none |
| 5 | What a closed count at or above the width means | RESOLVED. A rotate takes the count mod `n`; `shl` and `shr` at `k ≥ n` give zero and `sar` gives the sign in every bit | The rotate's rule is `emitted-speed/X8`'s identity, rotation by `n` and by `n mod w` being one permutation (`docs/arcs/parts/emitted-speed-X8.md:307`). For a shift the type's meaning is the bits moved out, and the masked count measured at `docs/arcs/parts/crypto-primitives-K2.md:177-190` is the encoding's, which X8 records as `F34`'s fault of choosing semantics to fit the encoding (`:307`). The lowering adds a fixup only at a non-literal count, and E205 shifts by literals alone. Cost `unmeasured` |
| 6 | The operation set | RESOLVED: `bxor`, `band`, `bor`, `bnot`, `shl`, `shr`, `sar`, `rotl`, `rotr`, wrapping `add` and `sub`, `eq`, `ltu`, `leu`, `lts`, `les`; views `bits->i64` and `i64->bits` at 64; `zext`, `sext` and `trunc` to a literal width | `:626` names the compares, the two right shifts, the conversions, the views, wrapping arithmetic and the rotate. E205 reads `bxor`, `band`, `bnot`, `shl`, `rotl` and `i64->bits` (§2). X8's two rotates are taken for its reason, that a right rotate as `rotl` by `64 − k` reaches a rotate by 64 at `k = 0` (`docs/arcs/parts/emitted-speed-X8.md:274`). `zext`, `sext` and `trunc` are typed now and get lowering arms with the second width, since at one width every instance is refused or the identity |
| 7 | Multiplication and division | RESOLVED, neither in this element | Division and remainder are variable-time and trap on zero, a sink UNS-54 lists and an effect (`records/lenses/unspoken.md:745-757`), so leaving them out keeps every operation total and branch-free. Multiplication has no consumer at `Bits` |
| 8 | Whether the family reaches `lib/evidence/` | RESOLVED for this row, the call staying at `records/author-calls.md:734` | The K24 design reads it as no, and either answer leaves this shape, its operations and its packet unchanged and moves only which consumers import it |
| 9 | Requirement 9's four placements | RESOLVED | **Type indices:** the width, a literal fixed in every signature, which no caller supplies and no operation changes except a conversion whose target width is in its type. **Grades in and out:** none in this element; the secrecy label is `K68`'s and composes as the weaker when it lands. **Witness:** none, since no operation is a check. **Effects:** none; every operation is total, since the set holds no division (decision 7) |
| 10 | The hex and binary literal | RESOLVED, this row owns the typing rule and the rule waits on `surface-syntax/SY6` | `:626`: `SY6` carries the radix and digit count in the datum and refuses a hex literal at type-check with a named reason until the family builds. This element replaces that refusal with `(Bits (4 × digits))` for hex and `(Bits digits)` for binary, refused by name at an unadmitted width. Until `SY6` builds, constants enter through `i64->bits`, as E205's fixture plans (`docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:67`) |
| 11 | Width-generic user defs | RESOLVED: refused at load | No consumer writes one: E205 is one width (`records/author-calls.md:78`). A def generic over a width would lower only by monomorphization, which no row holds, and an erased width binder over a type former is a neighbour of GAP-29 that E243 leaves uncovered |
| 12 | The bank | RESOLVED for this run; the bank is owed | §2 measures no bank, on X8's precedent at `docs/arcs/parts/emitted-speed-X8.md:311`, and the write surface excludes `docs/banks/` |

No question here is NEEDS-AUTHOR. Decision 3 is the one a reviewer should test
hardest: it is the session's reading of UNS-55 and the row's security condition,
and it makes every run-time count inexpressible until `K68`.

## 6. The mint packet

- **Elements: one.** The type former, the operation typing, the count rule, the
  views and conversions and the literal rule constrain each other through the
  width: the count rule reads the width for its literal range, the literal rule
  produces the width, and each operation types by it. Splitting them gives a
  type with no operations or operations with no type.
- **Band:** `UNASSIGNED`. The arc holds no reserved block
  (`docs/arcs/crypto-primitives-arc.md`, the bundle's arc header), so the mint
  takes the next free number tree-wide.
- **Catalog row:**
  `| E<NN> | **The spelled-width family: (Bits n) as one kernel type former over an admitted literal width, 64 built.** Bitwise, shift, rotate, wrapping add and sub, equality and signed and unsigned compares typed at the operands' width; an I64 or a mixed width refused at load; a shift or rotate count a closed I64 term, a literal one in [0, n); rotate mod n, shift at or past the width zero or sign-fill; views bits->i64 and i64->bits at 64; zext, sext and trunc to a literal width; the hex and binary literal typed by digit count once SY6 carries it. Lowering is lowering-and-emit's | primitive | Cryptol [n] (HXCRYPTOL:337), Jasmin's sized words (JASMINCCS:1320, :3858); records/author-calls.md:626, :668 | OURS | records/author-calls.md:626 rules the family and :668 gives it the rotate; E205 steps 2 to 5 wait on it | SH |`
- **Ledger row:**
  `| E<NN> | bits | design | (Bits n) type former, its operations typed at the width, the closed-count rule, the views and the literal rule | records/author-calls.md:626, :668, E205, crypto-primitives/K66 | SH |`
- **Size:** about 300 to 400 lines over five to seven files, estimated.
  `lib/typing/kernel.chiral` gains the type former's term and value arms with
  conv, eval and quote, the operation typing and the closed-count walk, about
  100 to 140 lines, sized against the refinement check at
  `lib/typing/kernel.chiral:1397-1420`, which is one type rule in about 25.
  `lib/typing/diag.chiral` gains three or four `Judg` codes beside
  `jg-refine-i64` (`:105`): width mismatch, unadmitted width, open count,
  literal count out of range. `lib/surface/parse.chiral` admits the `(Bits n)`
  type form beside `:452`. A new `lib/prelude/bits.chiral` declares the
  operations, about 40 lines. The gate is about 200 lines across a fixture and
  a judge. The basis for the extern half is E189, whose two externs touched six
  sites in three files (`docs/arcs/parts/emitted-speed-X8.md:57-72`). Inside the
  blob, so one BUILD RULE cycle with a fixpoint.
- **The gate, for the SPEC to fix.** Load rows: a `Bits 64` where `I64` is
  expected and the reverse, `bxor` on `I64` against `Bits 64`, an unadmitted
  width, an open count, a literal count of 64, each refused by its named code.
  Run rows, waiting on the lowering: each operation against the same
  computation on masked `I64` over fixed samples; `rotl` and `rotr` at every
  offset 0 to 63 against the two-shift form the E205 SPEC measured right
  (`docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:59`); the view round
  trip; a shift at a closed count of 64. Mutants: conv that ignores the width;
  the closed-count walk dropped; `rotl` and `rotr` swapped, red at offset 1;
  `i64->bits` as sign-extension at a narrower width once one is admitted.
- **Related:** [[arcs/crypto-primitives-arc]], [[translations/keccak-p]],
  `crypto-primitives/K2`, `K67`, `K68`, `emitted-speed/X8`,
  `surface-syntax/SY6`, [[records/author-calls]].

### Needed and unrostered

| need | why this design needs it | where it would sit |
|---|---|---|
| the family's lowering: the width carried to erase, the `Op` constructors for `rotl`, `rotr`, `ltu` and `leu` with their encoders, `bnot` as `xor` with imm32 −1 (`lib/lowering/x64/mach.chiral:855`), the shift fixup at a non-literal count, and the masking arms below 64 | `:626` gives the family's lowering to `lowering-and-emit`, which holds no row for it; every run row in the gate waits on it, and E205 steps 2 to 5 with them | `lowering-and-emit`, a new row |
| `emitted-speed/X8` re-read against `records/author-calls.md:668` | X8 is `designed` with `rotl` and `rotr` as `I64` operations (`docs/arcs/parts/emitted-speed-X8.md:274`); `:668` put the 64-bit rotate on the family and rejected X8 owning it, so X8's constructors and encoders are the lowering row above and its `I64` externs are a second surface for one instruction | `emitted-speed`, a `revisit` of X8 |
| a bank for words and the machine operation set | no bank holds the concept (§2), and X8 left the same bank owed | `docs/banks/`, a `doc-audit` or a bank-building run |
| an x86 pin for the `rol` and `ror` ModRM digits | X8 decision 6 records that the tree pins no x86 source (`docs/arcs/parts/emitted-speed-X8.md:101-104`); the lowering row owes it or a gate row that convicts the swap | `research`, owed by the lowering row |

Every `E#` named here is minted: E189, E205, E243. Every roster row named exists:
`crypto-primitives/K2`, `K51`, `K67`, `K68`, `emitted-speed/X8`,
`surface-syntax/SY6`, `lowering-and-emit/LE34`.
