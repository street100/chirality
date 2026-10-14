---
row: crypto-primitives/K48
arc: crypto-primitives
title: plaintext-layer minimization, before the seal and inside the domain: the sender shrinks the content and the receiver re-expands it. Four levers. An encoding derived from the type puts a refined range at its bit width, a closed sum at its tag width and an erased index at no bytes. Marks are the shared dictionary, so a value both sides hold travels as its mark. Per-program generators are named by mark, total and pure, and a generator's expansion is bounded by the mark's `size` before a byte is accepted (`.planning/REACH-MODEL.md:71`), so a decompression bomb has no spelling. A deterministic shared predictor is a profile choice. **Saves** bytes before the seal, `unmeasured`; the encoding is fixed-width per type, and the other three vary with content. **Costs** an encoder and a decoder per type, the dictionary both sides hold, a generator run at the receiver, and the predictor's state against requirement 5's floor. **Security condition:** the encoding and any generator or predictor in use ride in the domain separator (`K23`), so content decoded under the wrong one does not construct; decoding is total and round-trips under the differential (`K15`); and every lever whose output length varies with content passes `K49`'s fence. Research owed: `KO5`
kind: decision
origin: new
req: 7
status: blocked
needs-author: [Q1, Q2, Q3]
updated: 2026-10-14
---

# crypto-primitives/K48: plaintext-layer minimization

The roster cell is at `docs/arcs/crypto-primitives-arc.md:704`. Queue row CW9
(`.planning/DISPATCH-QUEUE.md:606`) asks for it after `K47`, read on a slow,
lossy radio link, after the author's word of 2026-10-03 on shrinking what
crosses the wire: *"i know we need to fully outline that mechanism anyway"*.
`K47`'s design is blocked on `records/author-calls.md:676`, and nothing here
leans on either answer to it.

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** the content a sealed payload carries is written at the fewest
  bytes its type and the state both ends already hold allow. The receiver
  re-expands it by a total decode that refuses every byte string no encoder
  wrote. Each lever states whether its output length is fixed by the type or
  varies with the content, and a lever of the second kind runs only inside
  `K49`'s fence. The bytes each lever frees inside the radio row's 256 B
  payload are stated numbers, marked `unmeasured` where they are.
- **Serves:** requirement 7 of [[arcs/crypto-primitives-arc]]
  (`docs/arcs/crypto-primitives-arc.md:145`), whose observable asks that "each
  primitive's wire output is a stated number checked against §12's budget
  table". The security condition reads requirement 3 (`:107`) for the round
  trip, as laws and vectors in this row's own gate (§7), and requirement 8 (`:162`) for an expansion under
  the wrong encoding failing; requirement 5 (`:139`) prices the dictionary and
  the predictor's state.
- **Goal:** [[goals/own-web]], condition 4 (`docs/goals/own-web.md:46`).

## 2. What the tree holds

Measured 2026-10-03 against the working tree at `7cfa325`.

- **Bank:** none. No bank names an encoding, a wire form, a codec or
  compression: `docs/banks/INDEX.md` holds no line matching `encod`, `serial`,
  `codec` or `compress` (grep, 2026-10-03). Three banks hold shards this row
  reads. [[banks/erasure]] holds the erased index (`docs/banks/erasure.md:52`,
  `:78`). [[banks/text]] holds `Bytes` as a payload. [[banks/memory]] holds the
  resident cost the dictionary and the predictor are priced against. A bank for
  a value's wire form is owed, and this run's write surface does not reach it;
  §6 reports it.

| what exists | where | rung | reached by |
|---|---|---|---|
| a quantity-0 binder has no runtime presence | `docs/banks/erasure.md:52`, `:78`; `lib/typing/qtt.chiral` | IMPLEMENTED | the kernel, on every erased index |
| a refinement over `I64` as an interval with holes: floor, ceiling, excluded values, symbolic bounds | `lib/typing/refine.chiral:13-18`; `v-refine` at `lib/typing/kernel.chiral:33` | IMPLEMENTED | refined fields in data declarations, `lib/runtime/proc.chiral:42-43`; a refined argument, `lib/memory/mem-linear.chiral:27` |
| path-sensitive refinement on nested guards, none on guards joined by `and` | `records/lenses/problems.md:1602` (PRB-114) | IMPLEMENTED, with the limit | probes P1 and P2 below |
| a closed sum and the exhaustive `case` | `docs/elements/specs/E207-domain-separator-SPEC.md:61`, probe N2: an arm added to a sum makes an older `case` fail to load | IMPLEMENTED | every `data` in `lib/` |
| the byte layer: `blen`, `bget`, `bslice`, `bcat`, `brepeat`, `pack-u32`, `pack-u16` and their unpacks | `lib/prelude/prelude.chiral:96-104` | IMPLEMENTED | no sub-byte write exists; one byte is a slice of `pack-u32` (`lib/protocol/wire.chiral:10`) |
| the `Bits n` family: a bit vector at its spelled width, no implicit conversion, rotate at the width | `records/author-calls.md:626`, ruled | DESIGNED | owed; `E205`'s steps 2 to 5 wait on it (the `K2` cell, `docs/arcs/crypto-primitives-arc.md:203`) |
| codecs written by hand, one per type | `lib/protocol/wire.chiral:13-26`, a `u32` per field; `lib/protocol/apc.chiral:30-59`, `Rendering` to `Str` and back | IMPLEMENTED | the Wayland port and the render protocol |
| a pass that writes a type's encoder from its declaration | none. `lib/surface/parse.chiral` holds no deriving form (grep `deriv`: comments only, at `:1023-1229`); a type is no run-time value a library reads (probe P4) | absent | nothing |
| the mark as a typed record, `size` read by the receiver before it accepts anything | `.planning/REACH-MODEL.md:71`; the four fields are what an asker holds and the wire form is separate (`:88-90`) | DESIGNED | `K5`, open (`docs/arcs/crypto-primitives-arc.md:206`) |
| the name's length: keyed and 16 B inside a domain, 24 B at the seam | `records/author-calls.md:638`, ruled | DESIGNED | `K5` |
| `mark-of` | `.planning/REACH-MODEL.md:92-96`: new work, with E112's FNV-1a-64 `block-id` at `lib/protocol/apc.chiral:48` as a precedent for the shape | absent | nothing |
| the holdings summary, what one side knows the other holds | `.planning/REACH-MODEL.md:369` | DESIGNED | nothing built |
| `K48`'s field in the use label | `docs/arcs/parts/crypto-primitives-K23.md:205-206`: the encoding and the generator ride as a field of the arm that carries them; `docs/elements/specs/E207-domain-separator-SPEC.md:223-225` names `K48` a follow-on | DESIGNED, `E207` specced | `K48` |
| a fuel-bounded interpreter | `lib/lowering/tal/eval.chiral`, named fuel-bounded at `docs/definitions/status-ledger.md:224` | SEEDED, off the compile path | nothing; the precedent for Q3 |
| a generator, a shared predictor, arithmetic coding | none: no file in `lib/` matches `generator`, `predictor` or `arithmetic cod` (grep, 2026-10-03) | absent | nothing |
| the radio payload | 256 B at `H` of 3 under a 500 B MTU (`.planning/REACH-MODEL.md:632`); "size classes, at a stated leak" (`:625`, `:648`) | DESIGNED | `K47`'s byte table (`docs/arcs/parts/crypto-primitives-K47.md:228-235`) |
| packed payloads | CL5, streams packed into fixed sealed packets with per-stream order inside the seal (`.planning/DISPATCH-QUEUE.md:599`); CL8, an outside view, a size class, the padding a quantity-0 part (`:608`) | the author's directions, no row | context for this row, designed elsewhere |

**The probes.** Four scratch programs, compiled and run with `bin/chirality run`
on 2026-10-03, then deleted. Each declared `Msg`, a record of a three-arm sum
and a field `(refine I64 (>= 0) (< 200))`, with a hand encoder writing one byte
per field and a decoder returning `(Maybe Msg)`.

| probe | what it held | result |
|---|---|---|
| P1 | the decoder guards the range as two nested `case` forms, and `compile-main` returns the length of a round-tripped message | compiled; exit 2, two bytes, the round trip held |
| P2 | P1 with the decoder's ceiling guard at 256 | `load: cannot prove refinement` |
| P3 | P1 with the encoder handed the literal 250 | `load: cannot prove refinement` |
| P4 | a function over `(type 0)` applied to a refined type, to read its width | `the entry def does not lower: compile-main` |

So a hand codec can be held to its type: a decode into a refined field must
prove the range, and an encoder cannot be handed a value outside it. A program
cannot read a type's range at run time, so a width derived from the type needs
a pass at compile time, and the tree holds none.

## 3. The delta

Six things are missing once §2 is subtracted.

1. **The derivation.** No pass writes a type's encoder and decoder from its
   declaration. Without one the width is written twice, once in the type and
   once in the codec. The checker refuses a codec that writes too few bits for
   the range (P3's shape) and accepts one that writes too many.
2. **The width rules.** Nothing states what each type former costs on the wire,
   or which formers have a width fixed by the type. A record of finite fields
   does; a list, a string or `Bytes` has one only when a refinement bounds its
   length and the encoding pads to that bound.
3. **The bit layer.** Every write in the tree is whole bytes. A refined range at
   its bit width needs `Bits n`, ruled at `records/author-calls.md:626` and
   unbuilt.
4. **The reference.** No form says that a field travels inline or as the name
   of a value the receiver holds, and no receiver looks a name up. `K5`'s module
   and `mark-of` do not exist.
5. **The generator's set and its bound.** No closed set of generators per
   program exists. The mark's `size` bounds a generator's bytes, and nothing
   bounds its running time at the receiver.
6. **The predictor.** Nothing exists, and no research row names the prior art
   for coding on a slow, lossy link.

**Verdict:** a real delta, in the encoding and in the levers that vary with
content.

## 4. The shapes

### The law every shape obeys

- **A total, canonical decode.** Decoding returns a refusal as a value, as P1's
  `(Maybe Msg)` does. `dec (enc v)` is `some v`, and every string `dec` accepts
  re-encodes to itself, so one value has one string. A range of 200 written in
  8 bits refuses 200 to 255, which is what makes it canonical; without that, two
  strings would open to one value under one seal. Both are laws in this row's
  own gate, with fixed vectors and refusal rows beside them (§7). ⚑ 2026-10-14: this read "The pair is `K15`'s differential, the value against its encoded bytes"; `K15` closed into E205 (CP-38).
- **The lever rides in the label.** The encoding's name, the generator set and
  the predictor are a field of the use label's arm
  (`docs/arcs/parts/crypto-primitives-K23.md:205-206`), so an expansion under a
  different one opens under a different label and fails the tag. The refusal
  sits at the seal, since a module exports every constructor
  (`records/lenses/gaps.md:383`, GAP-28) and no type can witness that a value
  came through the decoder.
- **Every lever declares its length class.** *Fixed* means the output length is
  a function of the type alone. *Variable* means it follows the content, and the
  lever runs inside `K49`'s fence.
- **Decoders nest their guards.** A decode guarded by `and` proves nothing
  (`records/lenses/problems.md:1602`, PRB-114), so each range check is its own
  `case`, as P1's is.

### Lever 1, the encoding

The width each former takes, read from the row's own terms, "a refined range at
its bit width, a closed sum at its tag width and an erased index at no bytes",
and from "the encoding is fixed-width per type":

| former | width | length class |
|---|---|---|
| `(refine I64 (>= lo) (<= hi))` | ⌈log2(hi − lo + 1)⌉ bits, written as `v − lo` | fixed |
| a closed sum of `k` arms | ⌈log2 k⌉ bits, then the widest arm, a narrower arm padded to it | fixed |
| a record | the sum of its fields | fixed |
| an erased index | 0 | fixed |
| `I64` with no refinement | 64 bits | fixed |
| `Bits n` | `n` bits | fixed |
| a list, `Str` or `Bytes` whose length a refinement bounds by `m` | the length at its range, then `m` elements, the unused ones padded | fixed |
| a list, `Str` or `Bytes` with no bound | the length, then the elements present | **variable**, so inside `K49` |

A sum whose narrower arm is written short would have a length that names its
arm, which is a length that follows content. Padding to the widest arm keeps the
row's fixed width. The pad is CL8's quantity-0 part (`.planning/DISPATCH-QUEUE.md:608`),
and useful filler is CL5's to place.

#### Shape E1: the encoder derived by a compiler pass

- **Form:** a declaration form asks the compiler for a type's encoder and
  decoder. The pass reads the data declaration's arms and each field's
  refinement, the `Constraint` at `lib/typing/refine.chiral:13-18`, and emits a
  writer and a reader over `Bits n` by the table above.
- **Costs:** a new compiler pass and a new surface form, neither of which has a
  precedent in the tree (§2); the generations a change inside the compiler's
  closure owes; and `Bits n` first.
- **Forbids:** a codec whose width disagrees with its type in either direction,
  and a type changed without its codec.

#### Shape E2: a codec written by hand over a typed field writer

- **Form:** a library writer `put-range` takes the range's bound as a run-time
  value and a value refined below it, and writes ⌈log2 bound⌉ bits. Each type's
  codec calls it once per field. P1 to P3 show the checker holding such a codec
  to the type's range.
- **Costs:** one codec per type, written by hand, as `lib/protocol/apc.chiral`
  and `lib/protocol/wire.chiral` are today.
- **Forbids:** a codec that writes fewer bits than its range needs. It permits
  one that writes more, since `(< 200)` entails `(< 256)`, and it permits a type
  edited without its codec until the round trip catches it on an input the gate
  covers.

The row names E1's form, "an encoding derived from the type". E2 is the form
with that derivation deferred, so it is a stand-in. A third form, writing a
whole message as one mixed-radix integer of ⌈log2 N⌉ bits for `N` values, saves
under one bit per field, needs arithmetic over a 2048-bit integer for a 256 B
payload, and departs from the row's "bit width"; it is out.

### Lever 2, the dictionary

A field the sender may send by reference is the sum `inline T | by-name Name`,
laid out by lever 1. The sender picks the shorter, so the length follows the
content and the receiver's holdings: **variable**, inside `K49`.

#### Shape D1: names of values both ends hold

- **Form:** the reference is the value's name, keyed and 16 B inside a domain
  (`records/author-calls.md:638`). The receiver looks it up among what it holds;
  a miss is a refusal and an ask, at a round trip on the slow link.
- **Costs:** 16 B per reference and one bit of arm. The holdings both ends know
  of, from the holdings summary (`.planning/REACH-MODEL.md:369`), which is
  itself a disclosure the reach model prices.
- **Forbids:** an expansion to the wrong value, since the name is
  collision-hard inside its domain. It holds no state that changes as content
  flows, so a lost packet costs that packet alone.

#### Shape D2: a session table of short references

- **Form:** each end appends what crosses the link to a table, and a later
  occurrence travels as a one- or two-byte index into it, in the shape of a
  header compression table, from memory and unpinned.
- **Costs:** the table resident at each end against the 4 KB floor
  (requirement 5). The table changes with every packet, so a lost packet leaves
  the two tables apart, and an index then names the wrong entry. Binding the
  table's digest into the seal turns that into a failed tag, and recovering
  spends bytes, the same divergence `K47` meets for its counter.
- **Forbids:** nothing D1 forbids, once the digest is bound. It permits the
  CRIME shape whenever attacker bytes and secret bytes share one table, which
  is `K49`'s to fence.

The tree holds D1's parts and none of D2's, so D2 is an idea the tree does not
hold, and Q2 carries it.

### Lever 3, generators

The row settles the form. A program carries a closed set of generators,
compiled into both ends, each total and pure and named by mark, so no code
crosses the wire. A payload carries a generator's name and its parameters, and
the receiver runs it. The generator's output stops at the mark's `size`, read
before a byte is accepted (`.planning/REACH-MODEL.md:71`), and the expansion
is checked against the mark's digest before it is used. The set's name rides in
the label. A delta against a held version is the case that pays on a slow link:
the base by name (lever 2) and an edit script as the parameters. The length
class is **variable**, inside `K49`, and a generator over a secret runs in time
that follows its content, which `native-protocol/N5` names a timing path.

One point is open. Totality makes a generator finish and `size` bounds its
bytes, and nothing bounds its steps, so a slow receiver can be handed a
generator that finishes late. The tree's one fuel-bounded evaluator is the
precedent (`docs/definitions/status-ledger.md:224`). Q3 carries it.

### Lever 4, the predictor

Both ends run one deterministic model and code each symbol at about −log2 of the
probability the model gives it. The row makes it a profile choice. Its length
class is **variable**, inside `K49`.

#### Shape P1: a static model per profile

- **Form:** the model's tables are fixed per profile and per type, carried in
  the program, and named in the label.
- **Costs:** the tables in code space; one integer coder at each end.
- **Forbids:** divergence on loss, since nothing changes as content flows.

#### Shape P2: an adaptive model

- **Form:** the model updates on what it has coded.
- **Costs:** the model's state resident against the floor, and the same
  divergence on loss as D2. On this tree a record holding that state as a
  quantity-1 field lacks linearity (`records/lenses/problems.md:1588`,
  PRB-113), so nothing stops the state being copied, which forks the two ends'
  models.
- **Forbids:** nothing P1 forbids.

No row names the prior art for either, so the research is owed (§6). Q2 carries
P2 with D2, since both are state that changes with content on a lossy link.

### The bytes in the radio payload

The payload is 256 B (`.planning/REACH-MODEL.md:632`), and a parcel sealed end
to end spends 16 B of it on its own tag
(`docs/arcs/parts/crypto-primitives-K47.md:219-220`), which is entropy and
nothing shrinks. Every number below is derived from an assumed field set and is
`unmeasured` on any wire.

| lever | what it frees inside the 256 B | basis |
|---|---|---|
| the encoding, on CL5's per-chunk header | 9 B per chunk against a `u32` per field, 21 B against `I64`; 36 B per packet at four chunks | a header of stream, position and length. Assumed: 8 streams (3 bits), a window of 64 positions (6 bits), a length up to 255 (8 bits), 17 bits at 3 B. The stream count and the window are CL5's, the window's size is `KO4`'s research, and the baselines are `lib/protocol/wire.chiral:13-17` and an `I64` field |
| the encoding, on content | the content type's I64 or byte-wide width minus its derived width, per field | `unmeasured`; no message type for the radio link exists in the tree |
| the dictionary, D1 | a held value's length minus 16 B, per reference; nothing below 16 B | the name's length at `records/author-calls.md:638` |
| generators | a value's length minus its name and parameters | `unmeasured`; no generator exists |
| the predictor | `unmeasured` | no model and no research |

The packet stays fixed at 266 B on air under `K47`'s Shape C
(`docs/arcs/parts/crypto-primitives-K47.md:235`). CL5's packets are fixed and
sealed, so what `K48` frees becomes room inside them: fewer packets per message,
or more parity in the free space. Whether a message's packet count may follow
its compressed length is `K49`'s.

### The boundaries

- **`K47`.** A value that does not depend on content is `K47`'s: the nonce, the
  counter, the direction, per-hop key material, the link id
  (`docs/arcs/parts/crypto-primitives-K47.md:268-273`). A value that depends on
  content is `K48`'s, and that includes CL5's per-stream positions inside a
  packed payload. `K48` writes a position at the width its refined type states;
  the window that sets the width is CL5's, and its loss tolerance is `KO4`'s
  research.
- **`K49`.** `K48` declares each lever's length class. Every variable lever
  (an unbounded list, the dictionary, generators, the predictor) runs inside
  `K49`'s fence. The fence itself, the secrecy label on a compression context,
  the size class a length is padded to, and the packet count a message spends,
  are `K49`'s (`docs/arcs/crypto-primitives-arc.md:705`). The fixed encoding
  runs outside it.
- **CL5 and CL8.** The packer, the order inside the seal and the filler are
  CL5's; the outside view and the size class are CL8's
  (`.planning/DISPATCH-QUEUE.md:599`, `:608`). `K48` writes what goes in.
- **`K23`.** It owns the label; `K48` supplies one field of an arm.
- **`K15` and `K14`.** Neither holds the codec pair: its round trip is an inverse law with no second form, so it is `K48`'s own gate (§7). ⚑ 2026-10-14: this read "It owns the differential; `K48` supplies the codec pair"; `K15` closed into E205 (CP-38).
- **`K5` and `K27`.** `K5` owns the name; a reference shorter than 16 B is a
  name below its floor and is `K27`'s.

## 5. The call

- **Chosen:** E1 for the encoding, since the row names a form derived from the
  type and E2 defers that derivation. Q1 asks whether to build the pass. D1 for
  the dictionary, the row's form for generators, and P1 for the predictor, each
  because the tree holds the parts and none keeps state that a lost packet
  forks. Q2 asks whether D2 or P2 joins them, and Q3 bounds the generator's
  steps.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Does the compiler gain a pass that writes a type's encoder and decoder from its declaration? | NEEDS-AUTHOR, Q1 | the tree holds none (§2, P4), it is new compiler surface outside this arc, and E2 is a stand-in for it |
| 2 | May a lever keep state that changes as content flows over a lossy link, a session table (D2) or an adaptive model (P2)? | NEEDS-AUTHOR, Q2 | an idea the tree does not hold; recommended no, since a lost packet forks the state and recovery spends what it saved |
| 3 | Does a generator carry a declared step budget the receiver checks before running it? | NEEDS-AUTHOR, Q3 | totality and `size` leave its running time unbounded; the fuel-bounded evaluator at `docs/definitions/status-ledger.md:224` is the precedent |
| 4 | A sum's arms: padded to the widest, or written at their own widths? | RESOLVED | padded, by the row's "fixed-width per type" (`docs/arcs/crypto-primitives-arc.md:704`); arm-dependent widths are a variable length |
| 5 | Per-field bit widths, or one mixed-radix integer? | RESOLVED | per field, by the row's "bit width" (`:704`) |
| 6 | Where does the lever's name travel? | RESOLVED | a field of the label's arm, `docs/arcs/parts/crypto-primitives-K23.md:205-206` |
| 7 | An unbounded list's length, and every variable lever's fence | DEFERRED(`K49`) | `docs/arcs/crypto-primitives-arc.md:705` |
| 8 | A reference shorter than the 16 B name | DEFERRED(`K27`) | `docs/arcs/crypto-primitives-arc.md:228` |
| 9 | The bit layer | DEFERRED(`records/author-calls.md:626`) | `Bits n`, ruled and owed |
| 10 | The name and its lookup | DEFERRED(`K5`) | `docs/arcs/crypto-primitives-arc.md:206` |

**The questions, in plain words.**

- **Q1.** The row says the encoding is derived from the type, and the tree has
  no pass that writes a type's encoder from its declaration; should the
  compiler gain one? Without it each type's codec is written by hand, and the
  checker then stops a codec that writes too few bits for its range and lets
  through one that writes too many.
- **Q2.** Should any lever keep state that changes as content crosses a lossy
  link, such as a table of short references both ends build or a predictor that
  learns? Each saves more than its fixed form, and a lost packet leaves the two
  ends' copies apart until a repair spends bytes. The recommendation is to hold
  every lever to state fixed before the link opens.
- **Q3.** A generator's output is bounded by the mark's `size` and totality
  makes it finish, and nothing bounds how many steps it takes on a slow
  receiver. Should each generator declare a step budget that the receiver
  checks before it runs?

## 6. The mint packet

Provisional while Q1 to Q3 are open.

- **Elements:** two. The encoding is fixed-width and runs outside `K49`; the
  dictionary and the generators vary with content and run inside it. The second
  writes its reference sum in the first's widths and the first reads nothing of
  the second, so neither constrains the other in both directions. The
  predictor leaves for a roster row of its own (below), since nothing in the
  tree or its research rows names its prior art.
- **Band:** `UNASSIGNED`. The arc holds none
  (`docs/arcs/crypto-primitives-arc.md`, bundle §the arc).
- **Catalog row, the encoding:**
  `| E<NN> | **The type's wire form: each value written at the width its type states, and read back by a total decode that refuses every string no encoder wrote.** A refined range takes ⌈log2⌉ of its span in bits, a closed sum its tag width over its widest arm, a record the sum of its fields, an erased index no bytes, and a bounded list its declared maximum. One value has one string, the encoding's name rides in the use label's arm (docs/arcs/parts/crypto-primitives-K23.md:205-206), and its length is a function of the type alone, so it runs outside K49's fence | Not built | OURS; ITU-T X.691 unaligned PER writes a constrained whole number at its bit width, from memory, pin owed | SH |`
- **Ledger row, the encoding:**
  `| E<NN> | wire-form | design | the type's wire form: a refined range at its bit width, a sum at its tag width over its widest arm, an erased index at no bytes, decode total and canonical | crypto-primitives/K48 | SH |`
- **Catalog row, the references:**
  `| E<NN+1> | **A held value travels as its name, and a program's generator expands a named seed, both bounded by the mark's size before a byte is accepted.** A field the sender may send by reference is the sum inline or by name, the name keyed and 16 B in a domain (records/author-calls.md:638). A generator is one arm of a closed set compiled into both ends, total and pure, its output stopped at the mark's size and checked against the digest. Both vary in length with content and run inside K49's fence | Not built | OURS | SH |`
- **Ledger row, the references:**
  `| E<NN+1> | by-name | design | a held value by its name and a named generator's expansion, bounded by size, inside K49's fence | E<NN> | SH |`
- **Size:** the encoding, about 150 to 250 lines of library and a gate of about
  100, on the basis of `lib/protocol/apc.chiral` (286 lines) and
  `lib/protocol/wire.chiral` (96 lines) as one hand codec each; the pass Q1
  asks for is unsized and sits outside this arc. The references, about 150 to
  250 lines on the same basis. Every figure is an estimate.
- **Gate, the encoding:** the five row kinds of §7, each with its mutant run:
  the round-trip law, the canonical law, the length row, fixed vectors and
  refusal rows, held in the encoding's own gate.
- **Waits on:** Q1 to Q3; `Bits n` (`records/author-calls.md:626`); `E207` for
  the arm's field; `K5` for the name and `mark-of`; `K49` for the fence.
- **Related:** [[arcs/parts/crypto-primitives-K47]],
  [[arcs/parts/crypto-primitives-K23]], [[arcs/crypto-primitives-arc]].

**Rows this run would add, for the session to write:**

- `records/author-calls.md`, appended at the end: Q1, Q2 and Q3 above.
- `docs/arcs/crypto-primitives-arc.md`, a research row after `KO7`: coding on a
  slow, lossy link, meaning static-context header compression for low-power
  radio (SCHC, RFC 8724), robust header compression's context repair (ROHC,
  RFC 5795), ASN.1's packed encoding rules (X.691), and arithmetic coding under
  a shared model, all from memory and unpinned, for `K48` and the predictor row.
- `docs/arcs/crypto-primitives-arc.md`, a roster row at the next free id: the
  deterministic shared predictor, split from `K48`, a profile choice inside
  `K49`'s fence, waiting on that research and on Q2.
- If Q1 is answered yes, a row for the deriving pass in the arc that owns the
  compiler's surface.
- A bank for a value's wire form (§2).

## 7. The round trip's gate

`crypto-primitives/K15` closed into E205 on 2026-10-14 under
`records/author-calls.md:702`: no bit-indexed second form is built, and each
representation's comparison with the plain form is `K14`'s admission
(`docs/arcs/crypto-primitives-arc.md:216`, record CP-38). §4 handed the codec
pair's round trip to `K15`, and with `K15` closed nothing held it (CP-44).

**The owner.** The rows sit in this row's own gate, the gate of §6's encoding
element. `K14` admits a second encoding of E205's permutation, converted back to the
plain state and compared after every step on the inputs of checks 1 and 7
(`docs/arcs/crypto-primitives-arc.md:215`). A codec pair is one map and its
inverse, with no plain form beside it to compare against, so its check is an
inverse law, the kind E205's check 7
(`docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:207`) and `K57`'s
inverse quarter round (`docs/decisions/decision-chacha20-second-form.md:63`) are. The
pattern is `records/author-calls.md:702` and `:707`'s: each check a second form would have carried
becomes a law or a fixed vector in the gate that owns the code, with its mutant
run red. Whichever shape Q1 picks, the rows check the codec pair the encoding
element ships, and under E1 they run at each derived type. The reference sum
`inline T | by-name Name` is laid out by lever 1, so its codec takes the same
rows at that type. A generator's expansion is checked against the mark's
digest (lever 3) and a name is collision-hard inside its domain (D1), so
neither is a codec round trip.

**The measurement.** Run 2026-10-14 in session scratch (`k48-revisit/probe.chiral`,
`k48-revisit/mut.sh`), kept out of the tree. No codec exists in `lib/`, so the
probe models Shape E2 at byte width, as P1 did: `Msg` is a three-arm sum and a
field `(refine I64 (>= 0) (< 200))`, one byte each. `mut.sh` changes one
constant per mutant, refused unless the file changes, and runs
`bin/chirality run`, whose exit code sums the red rows. The control is green on
all five.

| row | holds |
|---|---|
| RT | `dec (enc v)` is `some v`, over all 600 values |
| LEN | every value encodes at 2 bytes, the type's width |
| CAN | every 2-byte string `dec` accepts re-encodes to itself, over all 65,536 |
| VEC | three fixed vectors, hand-derived from §4's width table |
| REF | four refusal rows: a field byte of 200, a tag byte of 3, three bytes, one byte |

| mutant | edit | red at |
|---|---|---|
| m1 | the tag map permuted in the encoder and the decoder alike | VEC |
| m2 | the tag map permuted in the decoder alone | RT, CAN |
| m3 | the decoder clamps a field byte of 200 or more to 199 | CAN, REF |
| m4 | the decoder accepts a string longer than 2 bytes | REF |
| m5 | the decoder reads tag 3 as the first arm | CAN, REF |
| m6 | the field written as `n + 1` and read back less 1 | VEC, REF |
| m7 | the field written in 2 bytes and read from 2 | LEN, VEC, REF |
| m8 | the encoder writes the field as 0 | RT, CAN, VEC |

The round-trip law alone convicts two of the eight, m2 and m8, the mutants
where encoder and decoder disagree. The canonical law adds m3 and m5, a decoder
that opens a string no encoder wrote. m1, m6 and m7 change the bytes and keep
the two sides inverse, so both laws pass them, and only an expectation outside
both legs convicts them: the vectors convict all three, and the length row
convicts m7. m4 accepts a string of another length, outside the canonical
law's enumeration, and a refusal row at that length alone convicts it.

A fixed vector earns its row on m1, m6 and m7. The encoding's name rides in
the label (`docs/arcs/parts/crypto-primitives-K23.md:205-206`), and its layout
does not, so two builds whose layouts drifted under one name open each other's
seals and decode to a different value or a refusal. The vector holds the name
to its bytes, and the length row is requirement 7's stated number
(`docs/arcs/crypto-primitives-arc.md:145`) checked at each type the gate
covers. Under E2 that row also convicts the codec that writes more bits than
its range needs, which §4 Shape E2 says the checker lets through; Q1 is
unchanged by it.

**The rows, for the gate.**

- **The round-trip law**, over every value while the type's width is at most
  16 bits, and on samples above it.
- **The canonical law**, over every string of the type's width while it is at
  most 16 bits; above it, at each field's out-of-range boundary, each unused
  tag value and, at bit width, each narrower arm's pad set nonzero. The pad
  case is derived, since `Bits n` is unbuilt (`records/author-calls.md:626`).
- **The length row**, at each type's width from §4's table.
- **Fixed vectors**, each type's boundary values by hand from §4's table before
  the code runs, rank 3 (`docs/definitions/testing-floors.md:278`).
- **Refusal rows**, at a length one short and one long, and at each boundary
  the canonical law names.

Each row names its mutant from the table above, run red at the gate
(`docs/definitions/testing-floors.md:287`).

**Prior art.** A grep of `records/findings.md` for `X.691`, `round trip`,
`roundtrip`, `protobuf`, `codec`, `canonical encod` and `DER` finds no row on
how a published codec checks its encoder and decoder. Owed research: how
published codec suites pair a round-trip property with fixed encodings, and
whether an outside unaligned PER encoder can mint vectors for the formers it
shares with §4's table, a constrained whole number and a sequence, which would
lift those rows to rank 2 by clause 4 (`docs/definitions/testing-floors.md:365`).
The X.691 pin is already owed (§6).

**Left open.** Q1 to Q3 (`records/author-calls.md:677`, `:678`, `:679`) and
`K47`'s `:676` stand as they are, all `unreviewed`. Nothing in this section
leans on an answer to any of them.
