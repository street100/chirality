---
row: crypto-primitives/K66
arc: crypto-primitives
title: the `Bits n` spelled-width family: the type and its operations. **The problem it solves**: a Keccak lane is a 64-bit pattern, and the tree has only `I64`, a signed value whose prelude carries sixteen operations and no rotate (`lib/prelude/prelude.chiral:36-39`), so a lane's width is a fact about the code and never about its type. `records/author-calls.md:626` rules the family: a hex or binary literal's width is its digit count, leading zeros counted (`0x0000000000008082` is `Bits 64`), and decimal stays `I64`; bits carry no sign, and signedness lives in the operations (signed and unsigned compare, arithmetic and logical shift); no conversion is implicit, so zero-extend, sign-extend, truncate and the `I64` views are named operations and a width mismatch is a type error; arithmetic wraps at the width. `:668` adds the rotate, a primitive at the width. **The operations `E205` reads**: XOR, AND, complement, a shift at the width to place a constant's bits, and the rotate, with the fixture's samples as `Bits 64` constants (CP-39). **Widths**: the ones the canonical profile needs, 64 first, built so a width is added without a restructure (`:626` expansion 1). **Placement**: the type is the kernel's, raw layer and phase 1, before crypto in the author's order, and its lowering is `lowering-and-emit`'s (`:626`). The radix and the spelled digit count in the datum are `surface-syntax/SY6`'s, and until this row builds a hex literal is refused at type-check with a named reason. **Security condition**: a shift or rotate count is read from a public constant. UNS-54 lists a count among the routes to an observable that no document enumerates, and `KL1` pins whether it is one. **Waits on** `SY6` for a hex constant; the type, its operations and the `I64` views wait on nothing. `E205` steps 2 to 5 wait on it
kind: primitive
origin: new
req: 2, 9
status: audited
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
| `records/author-calls.md:734`, `unreviewed` | whether the family reaches `lib/evidence/`; the K24 design recommends no, and the K24 DESIGN audit found K24's own packet moves under (b) and blocked K24 on it | `:734` |
| UNS-54, `unreviewed` | a shift or rotate count is among the routes from a secret bit to an observable that no document enumerates | `records/lenses/unspoken.md:745-757` |
| UNS-55, the author's direction of 2026-10-14 | a secret is producible only where it is declared able to be, and the raw inverse is inexpressible outside its declared place | `records/lenses/unspoken.md:759-771` |

### The live tree

| what exists | where | rung | reached by |
|---|---|---|---|
| a primitive type is a name: `v-primty (n Str)`, equal by `str-eq` | `lib/typing/kernel.chiral:29`, `:731` | IMPLEMENTED | every `I64`, `Str` and `Bytes` |
| the surface's base types are three names | `lib/surface/parse.chiral:452` | IMPLEMENTED | the surface |
| an integer literal is `I64` and nothing else | `lib/typing/kernel.chiral:841` | IMPLEMENTED | every literal |
| a global is stuck under the kernel's evaluation, so a call such as `(rho-off 1 2)` never normalizes to a literal at check time | `lib/typing/kernel.chiral:691` | IMPLEMENTED | conv, refinement checking |
| the closed `Op` sum, sixteen 64-bit operations, holding neither a rotate nor an unsigned compare nor a complement | `lib/prelude/prelude.chiral:36-39` | IMPLEMENTED | the erase boundary and the emitter |
| the bitwise externs on `I64`: `band`, `bor`, `bxor`, `shl`, `shr`, `sar` | `lib/prelude/prelude.chiral:67-72` | IMPLEMENTED | `lib/crypto/chacha.chiral`, `lib/crypto/keccak-p.chiral` |
| `op-parse` maps an extern's name to its `Op` | `lib/lowering/tal/erase.chiral:90-107` | IMPLEMENTED | erase |
| `ub-at`, a walk that answers whether a term mentions any of the enclosing binders; globals, prims and literals are inert leaves | `lib/typing/kernel.chiral:1201-1215` | IMPLEMENTED | `_ensure_escapes` |
| the pure seat: an erased position runs at `seat-none`, and a crossing callee applied there is refused `jg-pure-crossing` | `lib/typing/kernel.chiral:566-572`, `:898-901` | IMPLEMENTED | every application |
| an extern applied to literals reads input, such as `read`, typed `(=> I64 I64 Bytes)` | `lib/ports/fd.port:34` | IMPLEMENTED | the ports |
| a bare extern infers as a value of its declared type | `lib/typing/kernel.chiral:839` | IMPLEMENTED | every prim |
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
and the rotates `<<<` and `>>>` sit in its operator table beside the shifts, HXCRYPTOL:268 "|  ``>>`` ``<<`` ``>>>`` ``<<<`` ``>>$``  | left            |".
The Jasmin paper is pinned by FD-49 (`:1030`, `JASMINCCS`, origin
`transcribed`), and the two lines below are this design's reading of that
transcription. Jasmin fixes the sign rule `:626` took, JASMINCCS:1320 "terpretation: types only distinguish between sizes, whereas signed",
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
the loop runs 4.3x to 6.3x the `xor` loop. A one-field data type is boxed on this
backend. ⚑ *Re-run by the DESIGN audit on 2026-10-14, the same two sources
recompiled: `xor` 0.376, 0.358, 0.378 s and `wrap` 1.505, 1.596, 1.450 s, so
3.8x to 4.5x, and 3.8x to 6.3x over both runs. Sampled 0.3 s in, `wrap` held
699,660 kB resident and `xor` 52 kB, which is the per-value allocation.*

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
   states it: a count is any `I64`, and a global does not normalize at check
   time (`lib/typing/kernel.chiral:691`). ⚑ *The DESIGN audit: the two checks
   the rule is made of are built. `ub-at` decides whether a term mentions an
   enclosing binder (`lib/typing/kernel.chiral:1201-1215`), and the pure seat
   refuses a crossing callee (`:566-572`). The delta is the rule that applies
   them at a count, and no new walk.*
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
  per constructed value and a loop 3.8x to 6.3x slower, which requirement 5's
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
| 2 | Which widths are admitted | RESOLVED, 64 built; a width enters with the consumer row that moves onto it | `:626` expansion 1. Keccak's lane is 64 (`records/author-calls.md:78`). ChaCha20 runs on masked `I64` today (`lib/crypto/chacha.chiral:28-29`), and the SHA-256 `crypto-primitives/K24` designs plans the same form, unbuilt (`records/author-calls.md:734`), so 32 enters when a row moves one of them onto `Bits 32`, and 8 with `K51`'s byte-wide form. A literal or annotation at an unadmitted width, such as `0b101` at width 3, is refused at load with a named reason. ⚑ 2026-10-14: K24's SHA-256 no longer plans masked `I64`. Under `records/author-calls.md:734`, dissolved to (b), it runs on `Bits 32` as E248, a width-32 consumer through E247, which carries width 32's entry (`docs/elements/catalog.md:678-679`) |
| 3 | What a shift or rotate count may be | RESOLVED, a closed pure term of type `I64`: one mentioning no variable the enclosing def binds, checked at the pure seat, in an operation applied to both operands | The row's security condition puts the count on a public constant, UNS-54 lists a count among the unenumerated routes (`records/lenses/unspoken.md:745-757`), and the session reads UNS-55's direction, that what may not be produced is inexpressible outside its declared place (`:759-771`), as asking the same of a count. Three clauses make the rule hold. **Closed:** `ub-at` over the elaborated count at the context's length (`lib/typing/kernel.chiral:1201-1215`); it does not evaluate, so the stuck globals of `:691` do not reach it. **Pure:** the count is checked at `seat-none`, as an erased position is (`:572`), so `(bget (read 0 8) 0)`, closed and reading input through `lib/ports/fd.port:34`, is refused `jg-pure-crossing` (`:898-901`); the loader checks every def's body at that seat (`lib/module/loader.chiral:399`, `:438`), so a global whose type has no crossing arrow reads no input either, and one that has one is refused when applied inside the count. **Applied:** a shift or rotate appears only with both operands, since a bare extern is a value today (`:839`) and passing one unapplied would carry the count past the rule. A closed pure count is then a function of the program text. Its value is public so far as the text holds no secret; a key written into source is outside the rule until `K68`'s label reaches globals. A literal-only rule was weighed and drops: globals are stuck at check time, so ρ's 25 counts would have to be transcribed as literals, which the widened `K2` cell rules out in favour of `rho-off` (`docs/arcs/crypto-primitives-arc.md:203`, `lib/crypto/keccak-p.chiral:31`). A literal count outside `[0, n)` is refused at load. **Every count E205 needs passes:** θ's rotate by 1 is a literal, each ρ count `(rho-off x y)` at literal coordinates is closed and pure (`keccak-p` is category A, `lib/crypto/keccak-p.chiral:14`), and ι's seven bit positions pass as literals. **What it costs:** a def that takes a count as a parameter cannot hand it to a shift or rotate, so each call site names its count, and ι's positions are written out rather than walked. **What it does not reach:** `I64`'s own shifts take any count, so `(i64->bits (shl (bits->i64 x) k))` moves a lane by an open `k` through the views; the rule holds for operations at `Bits`, and closing the views is the label's (`K68`) |
| 4 | A run-time count that is public, such as a loop index | DEFERRED to `crypto-primitives/K68` | A run-time count is public only by a label, and the label is `K68`'s carrier after `GS2` (`docs/arcs/crypto-primitives-arc.md:1346`). Until then the closed-term rule refuses it, and E205 writes none |
| 5 | What a closed count at or above the width means | RESOLVED. A rotate takes the count mod `n`; `shl` and `shr` at `k ≥ n` give zero and `sar` gives the sign in every bit | The rotate's rule is `emitted-speed/X8`'s identity, rotation by `n` and by `n mod w` being one permutation (`docs/arcs/parts/emitted-speed-X8.md:307`). For a shift the type's meaning is the bits moved out, and the masked count measured at `docs/arcs/parts/crypto-primitives-K2.md:177-190` is the encoding's, which X8 records as `F34`'s fault of choosing semantics to fit the encoding (`:307`). The lowering adds a fixup only at a non-literal count, and E205 shifts by literals alone. Cost `unmeasured`. ⚑ *The DESIGN audit: a closed count below zero was unstated, and a literal one is refused by decision 3. A rotate takes its least non-negative residue mod `n`, which X8 states equals the low six bits at 64 (`:307`). A shift reads a negative count as at or past the width, so `shl` and `shr` give zero and `sar` the sign: the fixup's one unsigned compare of the count against `n` covers both cases, and every operation stays total* |
| 6 | The operation set | RESOLVED: `bxor`, `band`, `bor`, `bnot`, `shl`, `shr`, `sar`, `rotl`, `rotr`, wrapping `add` and `sub`, `eq`, `ltu`, `leu`, `lts`, `les`; views `bits->i64` and `i64->bits` at 64; `zext`, `sext` and `trunc` to a literal width | `:626` names the compares, the two right shifts, the conversions, the views, wrapping arithmetic and the rotate. E205 reads `bxor`, `band`, `bnot`, `shl`, `rotl` and `i64->bits` (§2). X8's two rotates are taken for its reason, that a right rotate as `rotl` by `64 − k` reaches a rotate by 64 at `k = 0` (`docs/arcs/parts/emitted-speed-X8.md:279-281`). `zext`, `sext` and `trunc` are typed now and get lowering arms with the second width, since at one width every instance is refused or the identity ⚑ *2026-10-14, `records/author-calls.md:737` (c) and E245 SPEC §7: the names stand, the operations are a kernel table entered in `base-senv`'s prims, and the six colliding `I64` externs become `bandi`, `bori`, `bxori`, `shli`, `shri`, `sari`; and by `records/author-calls.md:739` (`docs/decisions/decision-ord-verdict-names.md`, settled, author veto open) `eq` stands, `Ord`'s constructors become `less`, `equal`, `greater`, and no declaration may take a `Bits` operation's name* |
| 7 | Multiplication and division | RESOLVED, neither in this element | Division and remainder are variable-time and trap on zero, a sink UNS-54 lists and an effect (`records/lenses/unspoken.md:745-757`), so leaving them out keeps every operation total and branch-free. Multiplication has no consumer at `Bits` |
| 8 | Whether the family reaches `lib/evidence/` | RESOLVED for this row: the packet in §6 holds under either answer, and the call stays at `records/author-calls.md:734` | The K24 design recommends (a). ⚑ *The DESIGN audit tested the claim that either answer leaves this packet unchanged, since the same claim failed for K24. It holds at the shape, the operations, the count rule, the 64-only build and the gate. Under (b) two things move, both outside this packet's text. K24's hash runs on `Bits 32`, so a second width has a consumer, and decision 2 gives its entry and its lowering arms to the row that moves onto it, K24's revisit. And E205 step 1N waits on that hash (`docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:161-162`), so under (b) steps 2 to 5 wait on width 32 and the masking arms below 64 as well as on this element. §6's catalog row names E205 steps 2 to 5 as waiting on it, which holds under both answers; it names no other consumer and no second width, so the mint decides nothing at `:734`* |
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
  `| E<NN> | **The spelled-width family: (Bits n) as one kernel type former over an admitted literal width, 64 built.** Bitwise, shift, rotate, wrapping add and sub, equality and signed and unsigned compares typed at the operands' width; an I64 or a mixed width refused at load; a shift or rotate count a closed I64 term checked at the pure seat, the operation applied to both operands, a literal count in [0, n); rotate by the least non-negative residue mod n, a shift whose count is below zero or at or past the width gives zero or the sign fill; views bits->i64 and i64->bits at 64; zext, sext and trunc to a literal width; the hex and binary literal typed by digit count once SY6 carries it. Lowering is lowering-and-emit's under :626, and no row there holds it yet | primitive | Cryptol [n] (HXCRYPTOL:337), Jasmin's sized words (JASMINCCS:1320, :3858); records/author-calls.md:626, :668 | OURS | records/author-calls.md:626 rules the family and :668 gives it the rotate; E205 steps 2 to 5 wait on it | SH |`
- **Ledger row:**
  `| E<NN> | bits | design | (Bits n) type former, its operations typed at the width, the closed-count rule, the views and the literal rule | records/author-calls.md:626, :668, E205, crypto-primitives/K66 | SH |`
- **Size:** about 300 to 400 lines over five to seven files, estimated.
  `lib/typing/kernel.chiral` gains the type former's term and value arms with
  conv, eval and quote, the operation typing and the count rule, which calls
  `ub-at` and checks the count at `seat-none` rather than walking anew, about
  100 to 140 lines, sized against the refinement check at
  `lib/typing/kernel.chiral:1397-1420`, which is one type rule in about 25.
  `lib/typing/diag.chiral` gains three or four `Judg` codes beside
  `jg-refine-i64` (`:105`): width mismatch, unadmitted width, open count,
  literal count out of range. `lib/surface/parse.chiral` admits the `(Bits n)`
  type form beside `:452`. ⚑ *2026-10-14, E245 SPEC `:57`: no `bits.chiral` is written; a kernel table holds the operations.* A new `lib/prelude/bits.chiral` declares the
  operations, about 40 lines. The gate is about 200 lines across a fixture and
  a judge. The basis for the extern half is E189, whose one new constructor,
  `op-mulhu`, touched six sites in three files
  (`docs/arcs/parts/emitted-speed-X8.md:57-72`). Inside the
  blob, so one BUILD RULE cycle with a fixpoint.
- **The gate, for the SPEC to fix.** Load rows: a `Bits 64` where `I64` is
  expected and the reverse, `bxor` on `I64` against `Bits 64`, an unadmitted
  width, an open count, a literal count of 64, each refused by its named code.
  ⚑ *Added by the DESIGN audit:* a closed count that applies a crossing
  extern, such as `(bget (read 0 8) 0)`, refused `jg-pure-crossing`; a shift
  or rotate passed unapplied, refused; and a closed count of `(rho-off 1 2)`
  accepted. Run rows, waiting on the lowering: each operation against the same
  computation on masked `I64` over fixed samples; `rotl` and `rotr` at every
  offset 0 to 63 against the two-shift form the E205 SPEC measured right
  (`docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:59`), written as 64
  calls each at literal counts, since decision 3 refuses a loop index as a
  count; the view round trip; a shift at a closed count of 64, and one at a
  closed count of −1. Mutants: conv that ignores the width; the closed-count
  walk dropped; the count checked at the ambient seat in place of `seat-none`,
  red at the crossing-count row; `rotl` and `rotr` swapped, red at offset 1;
  `i64->bits` as sign-extension at a narrower width once one is admitted.
- **Related:** [[arcs/crypto-primitives-arc]], [[translations/keccak-p]],
  `crypto-primitives/K2`, `K67`, `K68`, `emitted-speed/X8`,
  `surface-syntax/SY6`, [[records/author-calls]].

### Needed and unrostered

| need | why this design needs it | where it would sit |
|---|---|---|
| the family's lowering: the width carried to erase, the `Op` constructors for `rotl`, `rotr`, `ltu` and `leu` with their encoders, `bnot` as `xor` with imm32 −1 (`lib/lowering/x64/mach.chiral:855`), the shift fixup at a non-literal count, and the masking arms below 64 | `:626` gives the family's lowering to `lowering-and-emit`, which holds no row for it; every run row in the gate waits on it, and E205 steps 2 to 5 with them. ⚑ *The DESIGN audit: rostered before this element's SPEC, and the mint does not wait on it. The packet names no row for the lowering and its catalog row says none holds it, so the mint defers nothing to a phantom. The SPEC fixes the width carrier at erase, which this design says both rows constrain (§5), and its run rows and two of its mutants need the lowering built, so a SPEC written first would plan against a row with no text* | `lowering-and-emit`, a new row |
| `emitted-speed/X8` re-read against `records/author-calls.md:668` | X8 is `designed` with `rotl` and `rotr` as `I64` operations (`docs/arcs/parts/emitted-speed-X8.md:274`); `:668` put the 64-bit rotate on the family and rejected X8 owning it, so X8's constructors and encoders are the lowering row above and its `I64` externs are a second surface for one instruction | `emitted-speed`, a `revisit` of X8 |
| a bank for words and the machine operation set | no bank holds the concept (§2), and X8 left the same bank owed | `docs/banks/`, a `doc-audit` or a bank-building run |
| an x86 pin for the `rol` and `ror` ModRM digits | X8 decision 6 records that the tree pins no x86 source (`docs/arcs/parts/emitted-speed-X8.md:101-104`); the lowering row owes it or a gate row that convicts the swap | `research`, owed by the lowering row |

Every `E#` named here is minted: E189, E205, E243. Every roster row named exists:
`crypto-primitives/K2`, `K24`, `K51`, `K67`, `K68`, `emitted-speed/X8`,
`surface-syntax/SY6`, `lowering-and-emit/LE34`.

## 7. Design audit, 2026-10-14

`pipeline-audit` at DESIGN level, read at `c9b396f` and checked again at
`d1df36a`. The commits between append to `records/author-calls.md` and move no
line this design cites. **Verdict: PASS.** This run mints nothing: the
orchestrator runs `pack.py crypto-primitives/K66 --mint`. The status moves from
`draft` to `audited`.

**The rulings, re-verified at their lines.** `records/author-calls.md:626` is
`ruled` 2026-10-03, option (c) with the spelled-width sub-question, and carries
every clause §2's table gives it. `:668` is `ruled` 2026-10-14, the author
delegating with *"you get it"* and the session taking (a): the family owns the
64-bit rotate. `:734` is `unreviewed`, options (a) and (b) as §5 decision 8
reads them, and its correction records the K24 DESIGN audit's block. `:78` and
`:661` say what §1 and decision 2 cite.

**The charter.**

1. *Citation truth.* Every `file:line` in §2 to §6 was opened. Three were wrong
   and are fixed: `op-parse` spans `lib/lowering/tal/erase.chiral:90-107`;
   X8's right-rotate reason sits at `docs/arcs/parts/emitted-speed-X8.md:279-281`;
   and decision 2's bare `:734` after a ChaCha citation read as a line of a
   197-line file, now `records/author-calls.md:734`. Decision 2 said SHA-256
   runs on masked `I64` today; no SHA-256 is in `lib/`, and K24 plans it. The
   E189 basis named two externs where X8 measured one constructor. UNS-55's
   paraphrase is replaced by its note's subject, and UNS-54 joins the rulings
   table as the count's ground.
2. *Phantom feature.* Delta 3's two checks are built: `ub-at` decides whether a
   term mentions an enclosing binder (`lib/typing/kernel.chiral:1201-1215`),
   and the pure seat refuses a crossing callee (`:566-572`, `:898-901`). The
   delta is the rule that applies them at a count. §3 and §6's size now say
   so. Nothing else in §3 is built: the `Op` sum holds no rotate, unsigned
   compare or complement, and no `Bits` form exists.
3. *Shape honesty.* Three shapes, distinct in where the width lives: a name per
   width, a kernel former with an index, a library datum. Shape C's rejection is
   measured and re-measured below.
4. *Decision discipline.* Decision 4 defers to `K68`, rostered at
   `docs/arcs/crypto-primitives-arc.md:1346`. No decision is NEEDS-AUTHOR, and
   none answers an open call: decision 8 resolves only this packet's
   independence from `:734`, tested below.
5. *Mint packet.* `UNASSIGNED` matches the bundle; the arc holds no band. The
   catalog row has the seven cells of E240 to E242 and E244, the ledger row the
   six of E243 and E244. One element: the count rule reads the width for its literal
   range and the literal rule produces it, so the split reason holds. Every
   `E#` named is minted.

**Decision 3 tested hardest.** *Does every count E205 needs pass?* θ's rotate
by 1 is a literal in range. Each ρ count is `(rho-off x y)` at literal
coordinates: `ub-at` finds no binder in it, and `rho-off` is a `->` def in a
category A module (`lib/crypto/keccak-p.chiral:14`, `:31`), so it passes the
pure seat; its value at the origin is 0, a rotate by 0. ι's seven positions
are literals if written out. *Is "closed" decidable where the kernel checks
it?* Yes, and without evaluation: `ub-at` reads the elaborated term, so the
stuck globals of `:691` never reach the question. *Does it refuse what it
claims?* As drafted, no, in two places. A closed term can read input:
`(bget (read 0 8) 0)` names no binder and applies `read`, a crossing extern
(`lib/ports/fd.port:34`), which an `=>` def's ambient seat admits. And a bare
extern is a value (`:839`), so an unapplied shift would carry its count past
the rule. Decision 3 now checks the count at `seat-none` and requires both
operands, and the gate gains a row and a mutant for each. Two limits are now
stated in decision 3. A closed pure count is public only so far as the source
holds no secret. And the `I64` views let an open count reach a lane through
`I64`'s own shifts, which the label (`K68`) closes. Decision 5 left a negative
closed count unstated, and now gives it.

**Decision 8 tested.** The claim was that either answer at `:734` leaves this
packet unchanged. It holds at the shape, the operations, the count rule, the
64-only build and the gate. Under (b) K24's hash moves to `Bits 32`, a second
width gains a consumer, and decision 2 gives its entry to the row that moves
onto it; E205 step 1N waits on that hash, so steps 2 to 5 then wait on width 32
and the masking arms below 64 as well. §6's catalog row names E205 steps 2 to 5
and no other consumer, which holds under both answers, so a mint now decides
nothing at `:734`. This differs from K24, whose word is the subject of `:734`.
Decision 8 now states the two consequences.

**The lowering row: needed before the SPEC, and the mint goes first.** The working
discipline's deferral rule (`docs/definitions/working-discipline.md:76-81`)
forbids deferring to an unminted `E#` and asks for a roster row instead. The
catalog row said *"Lowering is lowering-and-emit's"*, which reads as scheduled,
and now adds that no row there holds it, so the mint defers nothing. The SPEC
cannot be written first: it fixes the width carrier at erase, which §5 says
both rows constrain, and its run rows and two mutants need the lowering built.

**Measurements.** The `xor` and `wrap` probes were re-run from the design's
sources (§2), since Shape C's rejection leans on them: 3.8x to 4.5x, with
`wrap` resident at 699,660 kB against 52 kB, the allocation per value. The
design's 4.4x low end was 4.3x by its own figures. The rotate figures carry no
decision, and this run left them as measured.

**Prior art.** HXCRYPTOL:337, :347 and :268 resolve in the `raw` pin FD-76
quotes. JASMINCCS:1320 and :3858 resolve, and the list at :3869-3879 reads
`T_U8` to `T_U256`, but FD-76 does not cite the pin: FD-49 does (`:1030`), and
the pin is `transcribed`. §2 now says so. `tools/xlat/xlat.sh check` resolves
all five quotes (5 resolved, 0 moved).

**FIXes made here.** The three citations and the SHA-256 claim above; the E189
basis; UNS-55 restated and UNS-54 added; four live-tree rows (`ub-at`, the pure
seat, a crossing extern on literals, a bare extern as a value); delta 3 and the
size on the built walk; decision 3's pure and applied clauses, its E205 check,
its cost and its limit; decision 5's negative count; decision 8's test; the
catalog row's count rule and lowering clause; the gate's three load rows,
its literal-count offsets, the −1 run row and the seat mutant; the `wrap` ratio
and re-run; the Jasmin pin's row; the lowering row's ordering; `K24` in the
roster list. Frontmatter: `status: audited`.

**FLAGs.**

- **F1, non-blocking, for the author's veto.** *Decision 3 reads UNS-55's
  direction, that what may not be produced is inexpressible outside its
  declared place, onto a shift or rotate count, and with the row's security
  condition makes every run-time count at `Bits` inexpressible until `K68`. Is
  a closed pure count the reading you want, given that a helper taking its
  count as a parameter is refused and `I64`'s shifts stay open through the
  views?* No consumer in the tree needs a run-time count at `Bits`, so the mint
  does not wait on the answer.

**Owed outside this file.**

- E205's SPEC, step 2 (`docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:164-178`):
  ι places `rc-bit`'s seven bits at literal positions 0, 1, 3, 7, 15, 31 and 63,
  written out, since a walked position is an open count. Step 3 (`:180-189`):
  each ρ rotate is written at its lane with literal coordinates, through no
  helper that takes them.
- The lowering row, at its design: a closed pure count is what
  `enforcement/N32` would evaluate early once built
  (`docs/arcs/enforcement-arc.md:586`). Until a fold lands, ρ's 25 counts take
  the computed-count path, measured at about 2.8 ns per rotate over one
  operation, plus a `rho-walk` per call. ⚑ *2026-10-14, E205 SPEC §6: the 2.8 ns was measured on the two-shift form; E247 lowers a computed count to `x-rol-cl`, so the cost there is unmeasured.*
- `records/author-calls.md:734`: under (b), K24's revisit carries width 32's
  entry, and E205 steps 2 to 5 wait on width 32 through step 1N.

**Next step.** Mint: `pack.py crypto-primitives/K66 --mint`. Before the SPEC,
the family's lowering is rostered on `lowering-and-emit`, with the X8 revisit
against `:668` beside it.
