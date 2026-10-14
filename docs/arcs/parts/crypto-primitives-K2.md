---
row: crypto-primitives/K2
arc: crypto-primitives
title: the permutation module: named lanes, no array, the width as an erased index, the round count as a type index
kind: primitive
origin: new
req: 2
status: draft
updated: 2026-10-03
---

# crypto-primitives/K2: the permutation module: named lanes, no array, the width as an erased index, the round count as a type index

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** one module under `lib/crypto/` realizes Keccak-p as chirality
  code, with its five step mappings each carrying its own signature, its state a
  record of named lanes holding no array, its lane width an erased index, and its
  round count a type index, so that a target below the family's floor fails to
  construct rather than producing a weakened permutation. ⚑ **Amended 2026-10-03 against `records/author-calls.md:78` and `:661`, record `records/crypto-primitives.md` CP-14:** the lane width is no index and a lane is 64 bits, on the session's reading at `:661` for the author's veto, and the round count stays a type index. §One width, Keccak-f[1600] states the module as it now stands.
- **Serves:** requirement 2 of [[arcs/crypto-primitives-arc]], "**The permutation
  is a family parameterized only where the mathematics is, and a target below its
  floor fails to construct.** Observable: the module carries the lane width as an
  erased index, carries no parameter the published family lacks, and a gate row
  shows the refusal for a state that cannot hold its capacity." ⚑ 2026-10-03, CP-14: requirement 2 is amended at `docs/arcs/crypto-primitives-arc.md:106` against `records/author-calls.md:661`.
- **Goal:** [[goals/own-web]], condition 4.

The row is `kind: primitive` and `origin: new`, and its `req` cell reads 2 alone.
All three come from the roster cell at `docs/arcs/crypto-primitives-arc.md:203`. ⚑ 2026-10-03, CP-14: cited at `:163` when written, and the cell has moved.

**Two rulings are the input to this design and neither is re-opened here.** `T1`
at `.planning/CRYPTO-TRANSLATION.md:582` reads "**RULED 2026-09-07: the
mathematics, realized as separated primitives.** The five step mappings are each
their own primitive with its own signature. The family is the layer above them,
and any fusion is a composition there that owes a proof of equality", which fixes
the factoring. `docs/arcs/parts/crypto-primitives-K1.md` §5 chose Shape B, the
object is KECCAK-p[b, nr] with KECCAK-f[b] as its instantiation, and
`.planning/CRYPTO-MODEL.md:120-127` reaches the same level independently and
cites `K1` for it. So this row inherits the level and the factoring, and what it
owes is the carriage. ⚑ 2026-10-03, CP-14: `K1` now fixes the object at Keccak-p[1600, nr] (`docs/arcs/parts/crypto-primitives-K1.md:296-318`).

## 2. What the tree holds

Measured 2026-09-23 against the working tree at `c71ca2d`.

**Bank: none names a permutation, and none is owed for one.**
`docs/banks/INDEX.md` carries thirteen banks and no crypto entry. A bank refracts
one chirality concept across the homes it is split into, and a permutation is an
external object with no shard in this tree. The bank obligation lands on the
carriers instead, and four banks own them: [[banks/erasure]] for the erased
index, [[banks/memory]] for allocation and the `budget` dial,
[[banks/verification]] for the instrument tiering requirement 3 asks of the
result, and [[banks/module]] for the module key. `K1` §2 reached the same verdict
on 2026-09-07 and this run re-tested it rather than inheriting it.

### The translation this design builds against does not exist

`docs/translations/` holds two files, `README.md` and
`aead-chacha20-poly1305.md`. `docs/translations/keccak-p.md` is `K1`'s product
and `K1` is `status: draft`, so **this design is written before the object has
been rendered into this tree's forms**, which inverts requirement 1's order.

What that costs is exact and it is stated so §6 can be re-tested when the
translation lands. Every claim below about **the object** rests on
`.planning/CRYPTO-MODEL.md` §4 at `:107-215` rather than on a pinned source:
the five step mappings and their order, ρ's per-position offsets taken mod `w`,
π carrying no plane-count term, the boundary `R = 12 + 2l` between the `p` and
`f` levels, and Keccak-f[800] at 22 rounds. That section carries its own quotes
into `FIPS202` and `KECCAKSUM` and this design did not re-resolve them; `K1` §2
did, against [[records/findings]] FD-13. Every claim below about **this tree** is
first-hand and carries its own `file:line` or its own command. ⚑ 2026-10-03, CP-14: the 800-bit width is set aside (`records/author-calls.md:78`), and §One width, Keccak-f[1600] rests its claims about the object on pinned quotes.

### The word layer the permutation sits on

| what exists | where | rung | reached by |
|---|---|---|---|
| the 32-bit lane idiom, `M32`, `add32` and `rotl32` inside signed `I64` | `lib/crypto/chacha.chiral:18-25` | ENFORCED | every quarter round |
| a named-lane state record holding no array, sixteen lanes | `lib/crypto/chacha.chiral:42-46` | ENFORCED | `qround`, `dround`, `st-add` |
| the round count as a runtime `I64` argument on a decreasing counter | `lib/crypto/chacha.chiral:76-80` | ENFORCED | `chacha-block` |
| the closed `Op` sum, sixteen constructors and no rotate | `lib/prelude/prelude.chiral:36-39` | ENFORCED | the tal emitter, exhaustively |
| the erased index: an erased `(0 n I64)` binder beside a value-indexed datum | `lib/memory/mem-region.chiral:23-27` | ENFORCED | `region-open`, `mem-alloc` |
| the refinement carrier, `(refine I64 (>= 0) (< n))` against an erased capacity | `lib/memory/mem-linear.chiral:26-28` | ENFORCED | `mem-put-checked` |
| what a refinement predicate may say: five `SymOp`s over a constant or an operand level | `lib/typing/refine.chiral:11-18` | ENFORCED | the entailment decision |
| the crypto gate, 403 lines of shell at suite phase 31 | `tools/test/crypto.sh`, dispatched at `tools/test/run-tests.sh:367` | ENFORCED | phase 31 |

`lib/crypto/` holds two files, `chacha.chiral` at 163 lines and
`poly1305.chiral` at 245, **and no permutation**. Nothing under
`prog/compiler.prog` imports `crypto/`, so an element landing here owes no
compiler rebuild.

### What the erased-binder idiom actually reaches

[[records/crypto-primitives]] `CP-04` measured it on 2026-09-22 and this design
rests on that count: every erased binder in `lib/` is one of two shapes, **77**
are `(0 _ (type 0))` and **31** are `(0 _ I64)`, the `(Pool n)` / `(Region n)` /
`(Grid n)` capacity index, and **nothing anywhere in `lib/` is indexed by a data
term**. So an erased lane width is the second shape and is a built idiom, while
anything indexed by a key, a domain or a step is new carrier work, which is what
`crypto-primitives/K36` says of requirement 8's key-and-context index. ⚑ 2026-10-03, CP-14: no lane width is indexed (`records/author-calls.md:661`, the session's reading), and the round count is the one index the module carries.

**A `(Region n)` has the same three fields at every `n`**, which is the property
that decides §4. The index changes how a field is read and never how many fields
there are. `(Grid n)` is the case that shows the alternative: it holds a
`(Pool n)` byte pool at `lib/protocol/grid.chiral:28-30`, so a collection whose
size varies is carried as bytes behind an index rather than as fields.

### Four measurements this run took of the lowering, because FD-49's conclusion is conditional on them

[[records/findings]] FD-49 priced `T1`'s separated factoring in C at 1.14x
against hand-fused `opt64` when `gcc -O3` inlines and at 5.43x when the step
boundary survives to runtime, and its `element:` field states the condition:
"the tree has no measured answer for whether its compiler inlines a five-call
chain over a 25-field record, and that is the question a `K2` design owes". Four
probes, each reproducible from the command beside it.

**1. `bin/chirality` erases no call.** A five-lane state record, five step
mappings as five top-level defs, and a round applying them in sequence compiles
to five call sites, one per step. The probe source is a five-field `I64` record,
five defs at `(-> L L)`, a `s-round` composing them, a tail-recursive loop, and
an entry def named `compile-main` at `(=> I64 I64)`, which is the name
`bin/chirality:88-90` fixes. The emitted ELF carries no sections and no symbols,
so it is disassembled flat:

```
bin/chirality compile /abs/path/sep.chiral -o /abs/path/sep.elf
objdump -D -b binary -m i386:x86-64 -M intel --adjust-vma=0x400000 sep.elf
```

The round body at `0x407ef6` reads `call 0x408726`, `call 0x408485`,
`call 0x40835c`, `call 0x4080b2` and a tail `jmp 0x407f64`: the four calls and
the tail jump are the five step mappings, standing in the machine code exactly as
they stand in the source. **There is no inlining pass in the lowering.**
`lib/lowering/upper/optimize.chiral` holds `specialize` and `fold`, and
`docs/definitions/status-ledger.md:212` records that
`lib/lowering/compile-back.chiral` "calls `fold` alone, so `specialize` is built
and unadopted"; neither is an inliner. A grep for the word over `lib/` and
`prog/` returns comments about hand-inlined helpers and no pass.

**2. The call itself is cheap, and the separation's cost sits elsewhere.**
Five step mappings over a bare `I64`, so that the boundary is a call and nothing
else, against the same five bodies `let`-bound inside one def, 40,000,000
iterations, minimum of seven runs on this host:

| form | wall clock | per iteration |
|---|---|---|
| five top-level defs, five calls | 377 ms | 9.4 ns |
| one def, the five bodies `let`-bound | 195 ms | 4.9 ns |

Four extra calls cost 4.5 ns, so **a call in this tree is about 1.1 ns**. Both
forms print `1152921496016945024`.

**3. What the separation costs is the intermediate state, because every
constructor heap-allocates.** The same comparison over the five-lane record, five
steps against one fused body, 4,000,000 rounds:

| form | wall clock | per round | user | sys |
|---|---|---|---|---|
| five step defs over the record | 571 ms | 143 ns | 0.228 s | 0.240 s |
| one fused round body | 195 ms | 49 ns | 0.111 s | 0.055 s |

Both print `-4989674163969107408`, which is this design's own differential in
miniature. The gap is 2.93x and it decomposes: four of those extra calls are
4.5 ns by probe 2, and the remaining **89 ns is four heap records**. The
disassembly shows why. Each step's constructor emits the bump-allocator sequence
at `0x40801a`, `lea rcx,[rax+0x30]` against the arena limit with a grow call
beside it, so **a five-lane state costs 0x30 bytes and a 25-lane state costs
0xD0, 208 bytes, allocated once per step**. At Keccak-f[1600] that is five
allocations per round over 24 rounds, **120 allocations and 24,960 bytes per
permutation**, against the 5,776 bytes per 64-byte ChaCha block that
[[benchmarks/crypto-kernel-allocation]] measured. The `sys` column is the arena
growing: it reclaims nothing, which is the same property `docs/elements/catalog.md:336`
records for `E200` as "a 64 MB arena that reclaims nothing".

**4. A shift by the full width is the identity, so ρ's zero offset is correct at
`w = 64` by an accident of the hardware.** `.planning/CRYPTO-MODEL.md:522-525`
carries the question as owed and `K1` §5 question 8 deferred it here. Measured
with a runtime count, so no constant fold can be responsible:

```
(def w (-> I64 I64) (lam (k) (+ 60 k)))
(shl 1 (w 4))                        => 1
(shr 1024 (w 4))                     => 1024
(bor (shl 12345 0) (shr 12345 (w 4))) => 12345
```

The count is masked to six bits before the shift, which is x86-64's `shl`/`shr`
behaviour surfaced unchanged through `op-shl` and `op-shr`. **What the emitted
code does is now measured and what it ought to mean is still open**, and the two
are different questions. The second is `C34` at
`docs/benchmarks/OPT-CANDIDATES-2026-09.md:350`, "shift semantics for an
out-of-range count", state `open`, and `docs/arcs/parts/emitted-speed-X8.md:307`
states the asymmetry that keeps it open: "for a shift, masking gives `shl x 64`
the value `x` where the arithmetic reading gives 0".

**ρ's zero offset is correct under both readings, so `C34` does not gate this
row.** Under masking `(bor (shl x 0) (shr x 64))` is `(bor x x)`, which is `x`.
Under the arithmetic reading the same expression is `(bor x 0)`, which is `x`.
That is the whole of what `K1` §5 question 8 asked and the answer does not wait
on `C34`. At `w = 32` the idiom is correct for a third reason,
`(shr 3735928559 32)` is `0` because a 32-bit lane zero-extended in `I64` has
nothing above bit 31. ⚑ 2026-10-03, CP-14: no 32-bit lane exists (`records/author-calls.md:78`). The 32-bit bit-interleaved form is a representation under `crypto-primitives/K14`.

**What the language still does not name is the rotate itself.**
`lib/prelude/prelude.chiral:36-39` has `op-shl`, `op-shr` and `op-sar` and no
constructor that turns a word, which is the shape
`docs/definitions/working-discipline.md:134-147` names for `op-mulhi`: an
operation the backend emits that the language does not name is a hole one level
down, and a constant-time judgment can reason about a rotate and cannot reason
about a shift and a shift and an or that an emitter happens to fuse. That is
owned, by `emitted-speed/X8` at `docs/arcs/emitted-speed-arc.md:333`, `designed`
and `unminted`, whose own §6 at `docs/arcs/parts/emitted-speed-X8.md:358` names
"the one scheduled consumer is `crypto-primitives/K2`".

**A fifth measurement, found while taking the fourth, and it belongs to no row in
this arc.** `i64->str` faults on the minimum `I64`: `(i64->str (- (- 0
9223372036854775807) 1))` segfaults at exit 139 while
`(i64->str (- 0 9223372036854775807))` prints. A 64-bit permutation produces that
lane value, and requirement 3's vector gate prints lanes, so the defect is on the
path this arc walks. It is reported and not repaired here. ⚑ Audit 2026-10-03: the problems lens already held it as PRB-78 (`records/lenses/problems.md:1094`), measured 2026-09-08 with owner none.

## 3. The delta

Nothing in this tree is a permutation, so the delta is the whole module. Four
things are missing and the fourth is the one this run discovered.

**1. The state type.** `lib/crypto/chacha.chiral:42-46` is the only named-lane
record in the tree and it is sixteen `I64` fields at one fixed width. A Keccak
state is 25 lanes at a width the target supplies, so the record is new and the
index it carries is new beside it. ⚑ 2026-10-03, CP-14: the state is 25 lanes of 64 bits and the record carries no width index, on the session's reading at `records/author-calls.md:661`.

**2. The five step mappings and the family over them.** `T1` fixes that these are
five signatures, and `.planning/CRYPTO-MODEL.md:135-141` fixes what each one
computes. The family layer owes the derivation `R = 12 + 2l` and the refusal for
a target below the floor, which is requirement 2's third observable and which
nothing in this tree has ever written: there is no gate anywhere showing a crypto
configuration failing to construct. ⚑ 2026-10-03, CP-14: at one width no derivation of `R` runs, and the round count is an index at 12 and 24 (`records/author-calls.md:639`). Where requirement 2's refusal lands is stated in §One width.

**3. A width-generic rotate.** `rotl32` at `lib/crypto/chacha.chiral:24-25` is
fixed at 32 and masks with `M32`. A family over the seven widths needs the
rotation to move with `w`, and §2's probe 4 shows the two-shift idiom is correct
at both 64 and 32 for two unrelated reasons. ⚑ **Lapsed** 2026-10-03, CP-14: one width leaves one rotation width, 64 (`records/author-calls.md:78`).

**4. ⚑ The lowering erases no call, which was assumed by nothing in this arc and
is now measured.** FD-49's price for `T1` was 1.14x under the condition that the
step boundary is a source-level fact the compiler may erase. **In this tree it is
not.** The five calls stand in the emitted code and each step's return value is a
208-byte heap record at Keccak's width. `docs/definitions/working-discipline.md:112-124`
gives the form this takes: a capability the substrate lacks is a finding rather
than a blocker, and the honest reading is that crypto is the first workload to
ask this substrate to erase a call boundary. The number the asking costs is §2's
2.93x, and **§2's probes 2 and 3 locate 95% of it in allocation rather than in
the call**, which is `crypto-primitives/K20`'s subject and not this row's.

**Verdict:** a real delta, and the largest in the arc. Nothing here is built.

## 4. The shapes

The axis is what carries the state between two step mappings, because `T1` has
already fixed that there are five of them and `K1` has already fixed the level.
Three forms answer it and the tree settles none of them.

### Shape A: one named-lane record per family member, five top-level step defs

- **Form:** `(data St ((w I64)) (st (a00 I64) … (a44 I64)))`, 25 named fields,
  with `w` an erased index carried as `(0 w I64)` on every signature, on the
  `(Region n)` idiom at `lib/memory/mem-region.chiral:23-27`. Five defs
  `(-> (0 w I64) (-> (St w) (St w)))`, one per step mapping, and a round that
  composes them. The round count rides as a second index with a runtime witness
  beside it, the same two-part shape `region-open` uses for its capacity. ⚑ 2026-10-03, CP-14: the `w` index lapses (`records/author-calls.md:661`, the session's reading). The record is one type and the round count is its one index. ⚑ 2026-10-03, CP-15: the runtime witness beside the index lapses, and one binder carries the round count as index and value (`records/author-calls.md:671`). §One width states the carrier.
- **Costs:** §2's 2.93x, and the five calls and five 208-byte records per round it
  decomposes into. A 25-lane record is destructured and rebuilt five times per
  round, which is the shape `lib/crypto/chacha.chiral:59-72` already writes for
  sixteen lanes in 14 lines, five times over and against a wider record.
- **Forbids:** `planes` as a derived dial. A record's field count is fixed at its
  declaration, so a one-plane state and a five-plane state are two types, and
  `.planning/CRYPTO-MODEL.md:320-325`'s promise that the target's `budget`
  fixes `planes` has no carrier over one type. It also forbids the in-place round
  structure that FD-49's fourth technique names, because every step materialises
  a whole state. ⚑ 2026-10-03, CP-14: `planes` lapsed with the one-plane state (`records/crypto-primitives.md` CP-10), so the first clause forbids nothing in use. The state updated in place is `crypto-primitives/K52`'s, which waits on this design and on the state's linearity, `C12`, decided at `K4` and `K19`.

### Shape B: Shape A's five defs kept as the specification, with a fused round beside them

- **Form:** the five mappings exactly as Shape A writes them, plus one
  `f-round` whose body is the five bodies `let`-bound in sequence with no
  intermediate `St` constructed. The fused one ships and the five are what
  `crypto-primitives/K15`'s differential gate compares it against. `T1` licenses
  this in its own words: "any fusion is a composition there that owes a proof of
  equality".
- **Costs:** the proof. FD-49 §6 surveyed five families and found four of them
  verify a hand-written fast form against a specification rather than deriving
  it, so what this tree can actually supply is a differential over test vectors
  and not an equality. It also doubles the source for every family member, and
  `.planning/CRYPTO-MODEL.md` `C6` already prices writing every kernel twice as a
  cost worth avoiding.
- **Forbids:** nothing structurally. It converts `T1`'s free property, that
  separated steps reproduce the published order, into a property one artifact has
  and the shipping one owes.

### Shape C: the state as bytes behind a `(Pool n)`

- **Form:** `(data St ((n I64)) (st (1 pool (Pool n)) (w I64) (planes I64)))` on
  the `(Grid n)` precedent at `lib/protocol/grid.chiral:28-30`. One type reaches
  every member of the family, the lane count and the width are both real indices,
  and `planes` becomes the derived dial requirement 2 and
  `.planning/CRYPTO-MODEL.md` §8 both want. ⚑ 2026-10-03, CP-14: one width and no plane count leave this form no dial to gain, and its Forbids line stands.
- **Costs:** every lane access becomes an offset computation and a bounds
  obligation. `lib/typing/refine.chiral:11-18` admits five `SymOp`s over a
  constant or an operand level, so `(refine I64 (>= 0) (< n))` proves an offset in
  range and an offset derived from a lane coordinate and a width is arithmetic
  that fragment cannot decide, which is the same wall `docs/elements/catalog.md:336`
  records for `E200` where "`blen dst == 4 * blen cover` has no spelling there".
  A `Pool` is a linear atom, so the state becomes linear and every step mapping
  threads it, which settles `C12` at `.planning/CRYPTO-MODEL.md:518` by side
  effect rather than by decision.
- **Forbids:** `.planning/CRYPTO-MODEL.md:230-243`'s whole argument. That section
  derives constant time from the state being a record of named lanes with no
  array: π costs nothing because it is which field is read next, ρ needs no table,
  no bounds check appears because there is no index, and **a secret-dependent
  index has no spelling because there is no index at all**. Shape C gives the
  index a spelling and hands `native-protocol/N5` back the work that section says
  it has nothing left to do.

## 5. The call

- **Chosen:** **Shape A**, one named-lane record per family member with five
  top-level step defs, the width erased, and the round count indexed. ⚑ 2026-10-03, CP-14: no width index exists to erase (`records/author-calls.md:661`, the session's reading), and the round count is indexed at 12 and 24.

Three reasons, in order of weight.

**The measured cost does not sit where fusing would spend the proof.** §2's
probes 2 and 3 put 4.5 ns of the 94 ns per-round gap at the call boundary and
89 ns at four heap records. Shape B buys the whole 2.93x by taking on `T1`'s
equality obligation, and FD-49 §6 measured that no surveyed mechanism lets an
author write the clean form and get the fast one: four of five families verify a
hand-written fast form and the fifth withdraws its own ideal. Paying that for a
term that is 5% of the gap is the wrong trade, and the other 95% has a roster row
already, `crypto-primitives/K20`, whose cell reads "zero allocation in the inner
loop".

**Shape A is what makes the instruments possible.** `crypto-primitives/K15`'s
differential gate needs two representations of one object and
`crypto-primitives/K16`'s law gate runs at the smallest member. Shape A written
first gives `K15` its first representation and Shape B's fusion is then the
second, which is the ordering the arc's own edge note at
`docs/arcs/crypto-primitives-arc.md:85-87` demands when it says `assurance` runs
backward into `permutation` and constrains how the first representation is
written. ⚑ 2026-10-03, CP-14: no smallest member exists (`records/author-calls.md:661`). The module answers to the ten checks at `docs/arcs/crypto-primitives-arc.md:1016-1078`, whose check 9 compares each representation against this plain form.

**Shape C forfeits the property the arc was opened to get.**
`.planning/CRYPTO-MODEL.md:230-243` derives constant time from the absence of an
index, and the row's own cell says "named lanes, no array" for that reason. A
form that reintroduces the index to gain a `planes` dial trades a structural
guarantee for a configuration knob, and §6 records the dial as the cost Shape A
pays instead. ⚑ 2026-10-03, CP-14: no cost remains, as the ⚑ under §4 Shape A's Forbids states.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | What carries the state between two step mappings | RESOLVED | Shape A, on the three reasons above and on §2's probes 2 and 3 |
| 2 | Whether the factoring itself is re-opened by §2's 2.93x | RESOLVED | No. `T1` at `.planning/CRYPTO-TRANSLATION.md:582` is ruled and this design takes it as input. FD-49's `element:` field states the same, "it does not reopen `T1`" |
| 3 | Whether a shift by the full width is defined, which ρ's zero offset reaches at `w = 64` | ⚑ **RESOLVED**, having been DEFERRED to this row by `docs/arcs/parts/crypto-primitives-K1.md` §5 question 8 | §2's probe 4 measured it in the emitted code: the count is masked to six bits, so a shift by 64 is the identity. **The narrower question ρ raises is answered under either semantics**, because `(bor (shl x 0) (shr x 64))` is `x` whether the second term is `x` or `0`, so this row is unblocked. `.planning/CRYPTO-MODEL.md:522-525` carries it as owed and this measurement discharges the half that belongs to this arc. What the shift **ought** to mean stays open as `C34` at `docs/benchmarks/OPT-CANDIDATES-2026-09.md:350`, and this row neither settles it nor needs it |
| 4 | Whether the rotate is named in the language or left to the shift-shift-or idiom | DEFERRED | `emitted-speed/X8` at `docs/arcs/emitted-speed-arc.md:333`, `designed` and `unminted`, which owns "the rotate's name and its width" and whose §6 already names this row as its one scheduled consumer. Its §5 question 3 resolves the out-of-range amount at `docs/arcs/parts/emitted-speed-X8.md:307`, "`rot x n` equals `rot x (n mod 64)`, and the machine implements it with no fixup". This element ships on the shift-shift-or idiom and adopts `rotl` when `X8` lands. The cost in the meantime is stated at `.planning/CRYPTO-MODEL.md:225`, where ρ's "rotation itself stays three ops, because the closed `Op` sum has no rotate and the backend emits shift, shift, or", once per lane at `:138`'s "one rotation per lane, offsets taken mod `w`" ⚑ 2026-10-03, CP-14: `records/author-calls.md:626` makes rotate a primitive at each `Bits n` width and places that family ahead of crypto, so the rotate this module calls is the one at `Bits 64`, and which row builds it is open between `X8` and the family's row. |
| 5 | Whether Ascon-p is a second instance of this family or a second design | ⚑ **RESOLVED** 2026-10-03, having been DEFERRED | `records/author-calls.md:667` rules Ascon-p never a second permutation beside Keccak-f[1600], for small devices or anything else, so neither a second instance nor a second design is carried. It was `C2` at `.planning/CRYPTO-MODEL.md:508`, deferred here by `K1` §5 question 4, and `records/author-calls.md:639` had ruled one permutation. The module's form never depended on the answer, because `.planning/CRYPTO-MODEL.md:181-190` measured Ascon's round as a composition at the family layer, CP-14 |
| 6 | What carries `planes`, given that a record's field count is fixed at its declaration | ⚑ **LAPSED** 2026-10-03, having been DEFERRED | `crypto-primitives/K13`, the target declaration row, whose cell reads "what a target states beyond width, and the cost model that gives `best` a meaning". §4 Shape A forbids a derived `planes` and `.planning/CRYPTO-MODEL.md:320-325` promises one, and which side moves is a statement about what a target declares ⚑ **LAPSED** 2026-10-03, CP-14: `planes` left the arc with the one-plane state (`records/crypto-primitives.md` CP-10). |
| 7 | Whether Keccak-f[25] is a real module or a test-only instance, which decides what the smallest member is | ⚑ **RESOLVED** 2026-10-03, having been DEFERRED | `crypto-primitives/K16`, the law gate row, which owns "run exhaustively at the smallest member of each family". `T7` at `.planning/CRYPTO-TRANSLATION.md:588` is the open decision and `K1` §5 question 7 already routed it there ⚑ **RESOLVED** 2026-10-03 by `records/author-calls.md:661`: the small members do not exist, as modules or as test instances. |
| 8 | Whether the arc's requirement 8 index reaches this module | RESOLVED | No. `docs/arcs/crypto-primitives-arc.md:162-180` scopes requirement 8 to a keyed module's output, and this row is unkeyed: the permutation takes a state and returns a state with no key anywhere in either. `crypto-primitives/K19` and `crypto-primitives/K4` are the keyed rows over this one and they carry the `8` cell, which this row does not |
| 9 | ⚑ Whether `i64->str` faulting on the minimum `I64` is this row's | RESOLVED, with residue | No. It is a defect in `lib/prelude/prelude.chiral`'s `i64->str`, measured by §2 and reachable from every program in the tree, and this element neither causes it nor repairs it. **It belongs to no roster row anywhere**, and `docs/definitions/working-discipline.md:76-86` forbids opening a follow-on `E#` for it, so it is reported here and left for the arc to route. Requirement 3's vector gate is what meets it first, because a 64-bit lane takes that value. ⚑ Audit 2026-10-03: it is PRB-78 at `records/lenses/problems.md:1094`, owner none, so the routing owed is that row's |

No question here is NEEDS-AUTHOR, the frontmatter reads `draft`, and no row is
owed in [[records/author-calls]]. Question 5 is an author call that stands open
in `.planning/CRYPTO-MODEL.md` §13 and this design carries it rather than
settling it. ⚑ 2026-10-03, CP-14: question 5 now goes to the author, in plain words at §One width. ⚑ Audit 2026-10-03: the author ruled it the same day at `records/author-calls.md:667`, and the table's row 5 reads RESOLVED.

## 6. The mint packet

- **Elements: one.** The five step mappings, the state type and the family over
  them are one element because they constrain each other: every step's signature
  is `(-> (St w) (St w))`, so the state type's index set is the family's dial set
  and neither can be settled without the other. The three parts of requirement
  2's observable land inside it, the erased width on the state type, the absent
  extra parameter on the family layer, and the refusal on the construction of a
  configuration below its floor. `crypto-primitives/K15` and
  `crypto-primitives/K16` carry the instruments and are separate rows already. ⚑ 2026-10-03, CP-14: requirement 2 as amended at `docs/arcs/crypto-primitives-arc.md:106` leaves this element no erased width and no member below a floor. §One width states what lands here and what is owed. ⚑ Audit 2026-10-03: the one-element reason holds without `w`, since each step's signature is the one state record to itself, so the state type and the five steps still settle together.
- **Band:** `UNASSIGNED`. The arc reserves none, per
  `docs/arcs/crypto-primitives-arc.md:14-16` and
  [[decisions/decision-lane-split]], which rules at `:48` that an arc without a
  band "mints the next number free **tree-wide**". Stated as a fact and not as a
  reservation, measured 2026-09-23 by `tools/pack/pack.py`'s own allocator: the
  highest taken number is `E200`, the first free numbers tree-wide are 191
  through 195 inside Lane B's `E190-E195`, and the first free number outside
  every reserved band is 264. **Those numbers are written without an `E` prefix
  on purpose.** `ledger-lint` check AJ enforces the deferral rule on the
  spelling, so writing them as element ids in this artifact would name two
  elements that do not exist, which is the defect the rule is for. The mint takes
  what the allocator gives. ⚑ Audit 2026-10-03: the allocator takes the highest taken number plus one (`tools/pack/pack.py:1343-1344`), so it never reaches 191 to 195 or 264; today the highest taken is `E204` and it gives 205.
- **Catalog row**, five columns on the header at `docs/elements/catalog.md:93`,
  `| E# | Element | State / location | Reference (class) | Track |`: ⚑ 2026-10-03, CP-14: the row below was written over an erased width, `R = 12 + 2l` and a refusal below the floor, and is restated at one width.

  `| E<NN> | **Keccak-p[1600, nr] as five step primitives and the round over them.** The state is a record of 25 named 64-bit lanes holding no array, so π is which field is read next and a secret-dependent index has no spelling (`.planning/CRYPTO-MODEL.md:230-243`). The round count is a type index at 12 for the keyed duplex and 24 for Keccak-f[1600] (`records/author-calls.md:639`), and no lane width is indexed, on the session's reading at `records/author-calls.md:661`. ρ's offsets and ι's constants are computed at build from their formulas by total functions. `T1` fixes the five signatures and `docs/arcs/parts/crypto-primitives-K1.md` fixes the object at Keccak-p[1600, nr]. **Measured before it was designed**: the lowering erases no call, so the five step boundaries stand in the emitted code and each step's state is a 208-byte heap record, 2.93x against a fused round on a five-lane probe, of which 95% is allocation and belongs to `crypto-primitives/K20` | Not built | FIPS 202 Keccak-p[1600, nr] (`SPEC`) | SH |`

- **Ledger row**, six columns under `## CRY · Cryptography` at
  `docs/elements/ledger.md:349`, on the shape `docs/elements/ledger.md:184` uses: ⚑ 2026-10-03, CP-14: the row below was written over an erased width and a refusal below the floor, and is restated at one width. ⚑ Audit 2026-10-03: the `## CRY` heading is now at `:352` over a four-column slot table, and the mint appends this row at the ledger's end (`tools/pack/pack.py:1378`), where the tail rows carry the six columns below.

  `| E<NN> | keccak-p | design | Keccak-p[1600, nr] as five step primitives: 25 named 64-bit lanes, no array, the round count indexed at 12 and 24, and ρ's offsets and ι's constants computed at build | — | SH |`

  The deps cell is empty on purpose. Every consumer of this element is an
  unminted roster row, `crypto-primitives/K3`, `K4`, `K16` and `K19`, and
  `docs/definitions/working-discipline.md:76-86` forbids writing an `E#` that
  does not exist into a tracked cell.

- **Size:** one new file `lib/crypto/keccak-p.chiral` at an estimated 300 lines,
  and one new gate under `tools/test/` at an estimated 150. The basis for the
  first is `lib/crypto/chacha.chiral`, 163 lines for a sixteen-lane state whose
  `dround` at `:59-72` spends 14 lines destructuring and rebuilding: five step
  bodies over 25 lanes is that shape five times with a wider record, against
  chacha's one. The basis for the second is `tools/test/crypto.sh` at 403 lines
  covering two modules. **Nothing under `lib/` or `prog/` that the compiler
  imports is touched**, measured 2026-09-23: no file in `prog/compiler.prog`'s
  closure imports `crypto/`, and `lib/crypto/poly1305.chiral:17` is the only
  in-tree importer of `crypto/chacha`. So the element owes no rebuild-and-promote
  under `docs/definitions/working-discipline.md:17-50`. ⚑ 2026-10-03, CP-14: the module answers to the ten checks at `docs/arcs/crypto-primitives-arc.md:1016-1078`, and the 150-line gate estimate predates them, unmeasured.
- **Related:** [[arcs/crypto-primitives-arc]], [[arcs/emitted-speed-arc]],
  [[goals/own-web]],
  [[records/findings]], [[records/crypto-primitives]],
  [[benchmarks/crypto-kernel-allocation]], [[banks/erasure]], [[banks/memory]],
  [[banks/verification]], [[banks/module]],
  [[decisions/decision-design-before-mint]], [[decisions/decision-lane-split]],
  [[definitions/working-discipline]].

Every `E#` named here is already minted. Where one is owed, this names a roster
row instead. Five rows carry this design's deferrals and every one of them exists
today: `crypto-primitives/K13`, `K15`, `K16` and `K20` in
`docs/arcs/crypto-primitives-arc.md`'s roster, and `emitted-speed/X8` at
`docs/arcs/emitted-speed-arc.md:333`, which names this row as its own scheduled
consumer. ⚑ 2026-10-03, CP-14: question 6 lapsed and question 7 is resolved, so `K13` and `K16` carry no deferral of this design. `K15`, `K20` and `X8` still do.

## One width, Keccak-f[1600]

⚑ **Amended 2026-10-03 against `records/author-calls.md:78` and `:661` and the roster cell at `docs/arcs/crypto-primitives-arc.md:203`, record `records/crypto-primitives.md` CP-14.** The sections above were written over a width index and seven widths, and their ⚑ lines point here. Shape A and the call in §5 hold at one width.

**The object** is `K1`'s as amended (`docs/arcs/parts/crypto-primitives-K1.md:296-318`): Keccak-p[1600, nr], whose instance at 24 rounds is Keccak-f[1600], FIPS202:26 "Consequently, the KECCAK-p[1600, 24] permutation, which underlies the six SHA-3 functions, is equivalent to KECCAK-f [1600]."
The round count takes the two values `records/author-calls.md:639` puts in use, 12 for the one keyed mode and 24 for the unkeyed commitment and key derivation.
A member at `nr` runs the last `nr` rounds of the 24, FIPS202:26 "the rounds of KECCAK-p[b, nr] match the last rounds of KECCAK-f [b], or vice versa." so the 12-round member reads the constants of rounds 12 to 23.
The step formulas stay as published (`records/author-calls.md:621`).

**The session's readings this design relies on, for the author's veto.** Two of the three at `records/author-calls.md:661`: the module carries no width index and a lane is 64 bits; and bijectivity over every state is shown by no check, the limit `records/lenses/limits.md` LIM-24 names.

**The state and the steps.** The state is one record type of 25 named lanes holding no array, with no width index. θ, ρ, π, χ and ι are five defs from that record to that record, each with its own signature (`T1`). The round applies them in that order, and the permutation runs the round over the rounds its count selects. The round count is the module's one type index, carried by one binder that is both index and value, `(w k Nr)` over the two-member sum `(data Nr () (n12) (n24))`, and the round window is a two-arm case on that binder. ⚑ **Amended 2026-10-03 against `records/author-calls.md:671`, record `records/crypto-primitives.md` CP-15:** this line said the index carried a runtime witness beside it, on the two-part shape §4 Shape A gave it. The E205 SPEC measured that a quantity-0 index cannot be cased on and that nothing ties it to a separate witness, so a 12-round index beside a 24-round witness type-checks (`docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:93-107`). The author ruled the one binder, which refuses a state at one count where the other is named, on the precedent `(w n I64)` at `lib/protocol/grid.chiral:131`.

**The lane's carrier is unbuilt.** A lane is `Bits 64`, the 64-bit member of the spelled-width family `records/author-calls.md:626` rules, whose rotate is a primitive at the width and whose byte order is a named operation at every load and store. `:626` places that family in phase 1 ahead of crypto, so the module's build follows the family's roster row, which `:626` owes. The `I64` lanes of §2's probes measured the lowering and are no part of the module's signature.

**The public constants are computed at build, the widened cell at `docs/arcs/crypto-primitives-arc.md:203`.** The module transcribes no table.
- ρ's offsets come from the generating formula, KECCAKREF:176 "r : a[x][y][z] ←a[x][y][z −(t + 1)(t + 2)/2]," with KECCAKREF:177 "with t satisfying 0 ≤t < 24 and" and the origin's KECCAKREF:188 "or t = −1 if x = y = 0,", taken KECCAKREF:677 "modulo the lane length." at 64.
- ι's constants come from the LFSR, KECCAKREF:205 "RC[ir][0][0][2j −1] =rc[j + 7ir] for all0 ≤j ≤ℓ," over KECCAKREF:210 "xt mod x8 + x6 + x5 + x4 + 1", for the 24 rounds.
- π is a reindexing of the named lanes, KECCAKREF:189 "p : a[x][y] ←a[x′][y′], with": its body states which lane each field is read from, so it runs no operation and reads no table, `unmeasured`.
- Each formula is a total function over a finite domain, 25 positions or 24 rounds, and the security condition the cell states binds as written there. The gate's checks 4 and 5 compare what the functions compute with the published offsets and constants.
- **Owed:** who evaluates them, a compiler pass or the module, is `.planning/CRYPTO-OPTIMIZATION.md` Q1 at `:367-386`, unruled. The module writes each formula as a total function under either answer, and the evaluation site waits on Q1. ⚑ Audit 2026-10-03: Q1 is registered at `records/author-calls.md:629`, `unreviewed`. ⚑ *2026-10-14: `:629` ruled (c), the compiler pass, `enforcement/N32`, unminted; until it folds, the module evaluates both formulas, ι's at the round loop's index (E205 SPEC §6).*

**Requirement 2's refusal.** The module takes a state and a round count and no capacity (the type indices row below), so no configuration of this module holds a state below its capacity. Requirement 2 at `docs/arcs/crypto-primitives-arc.md:106` keeps the refusal, and the capacity is a parameter of the sponge and the duplex over this module, `crypto-primitives/K4` and `K19`. Which row carries the refusal is owed to a revisit of the arc's requirement 2.

**What this design leaves to the rows beside it.** It designs the plain form. The byte-wide form `crypto-primitives/K51` and the 32-bit bit-interleaved form are representations admitted under `K14`, each compared against this plain form by the gate's check 9. The state updated in place is `K52`'s: the plain form fixes each step's input and output, and whether emitted code reuses the state's storage rests on `C12` and on the backend. A target whose word is narrower than 64 bits is `K53`'s, under `K13`, and this module states nothing about a target's word.

**The gate.** The module answers to the ten checks at `docs/arcs/crypto-primitives-arc.md:1016-1078`. Each step is its own def, so checks 2 to 6 run on one step at a time and check 1 reads the state after each step of each round. Check 7 runs each step's published inverse, which this design does not build, and which row writes those inverses is owed.

**Requirement 9's four placements** (`docs/arcs/crypto-primitives-arc.md:1150-1195`). The carriers are unbuilt (`docs/arcs/crypto-primitives-arc.md:1186-1189`), so a placement with no carrier is owed.

| placement | the permutation module |
|---|---|
| type indices | the round count, at 12 and 24 (`records/author-calls.md:639`). ⚑ 2026-10-03, CP-15: the index is a binder that is also the value, over a two-member sum, and no witness rides beside it (`records/author-calls.md:671`). No width index, on the session's reading at `:661`. No key, context, use label, peer or channel: the module takes FIPS202:26 "Input: string S of length b; number of rounds nr." and nothing more |
| grades in and out | owed. The grade carrier (queue row GS2) and the secrecy label on `Bits n` (`records/author-calls.md:626`, expansion 4) are unbuilt, and where the constant-time judgment lives is `records/author-calls.md:660`, open. The steps are XOR, AND, NOT and rotation by public amounts (`records/author-calls.md:78`), and the named lanes give a secret no index to drive (`.planning/CRYPTO-MODEL.md:230-243`) |
| witness | none. The module maps a state to a state and makes no check |
| effects | none in the published definition, which returns FIPS202:26 "Output: string S of length b." The state updated in place is `K52`'s |

**Put to the author.** Question 5 in plain words: `records/author-calls.md:639` rules one permutation and one keyed mode, so is Ascon-p never carried as a second permutation, or may it return as a profile's option on a measured need, the way `:639` holds Farfalle? The module's form is the same under either answer. ⚑ Audit 2026-10-03: answered the same day at `records/author-calls.md:667`, which rules Ascon-p never a second permutation, so nothing here is put to the author.

The part is ready for its `pipeline-audit` run at DESIGN level.
