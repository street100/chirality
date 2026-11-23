---
row: crypto-primitives/K70
arc: crypto-primitives
title: size-class padding of a message's plaintext before the seal. **The problem it solves**: a sealed message's length follows its plaintext's, so a length that tracks content reveals it. `K49`'s fence pads such a length *"to a typed size class before the seal"*, and no row builds the pad. Storage pads bundles and compartments, `key-custody/KC29` and `KC59` (`docs/arcs/key-custody-arc.md:310`, `:340`), and `K26` fixes one payload size on the wire; nothing pads a message's plaintext (§Needed and unrostered, `:815-820`). **The obligation**: the plaintext padded to the next class of a class set the profile fixes, inside the seal so the padding is authenticated, removed only after the tag verifies, with the class carried in the padded value's type. **Prior art**: Padmé, whose leak is O(log log M) bits at an overhead of at most 12% (`records/findings.md` FD-85 §7, `:3437`), and FD-96 (`KO5`) on padding beside compression. **Costs** the padding to the next class on every message, and the class's own leak, which `K49`'s cell prices at log2 of the class count per packet. **Security condition**: removal reads the class and the plaintext length inside the opened value and branches on nothing else secret, a `K54` site; no entry takes a class set. **Consumer**: `K49`
kind: primitive
origin: new
req: 7
status: blocked
needs-author: [records/author-calls.md:681]
updated: 2026-11-22
---

# crypto-primitives/K70: size-class padding of a message's plaintext

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** a part of a message leaves its sender as a value whose length is
  a function of its size class alone. The class is computed by the wire's
  ruled rounding from the plaintext length, the padding sits inside the sealed
  plaintext, the receiver removes it only from bytes an open has verified, and a
  padded value is a type distinct from bytes, so nothing unpadded reaches a
  position that demands padding and nothing unverified reaches the unpad.
- **Serves:** requirement 7 of [[arcs/crypto-primitives-arc]]
  (`docs/arcs/crypto-primitives-arc.md:145`), "each primitive's wire output is a
  stated number checked against §12's budget table rather than read off the
  implementation": a padded part's size is its class, a stated function, and
  never its content's length. `K49` reads the same requirement for its padding
  half (`docs/arcs/parts/crypto-primitives-K49.md:26-31`).
- **Goal:** [[goals/own-web]], condition 4, "Every layer's crypto is
  chirality's own, post-quantum, with the configuration derived from the
  target."

## 2. What the tree holds

Measured 2026-11-22.

- **Bank:** no bank names padding or size classes. [[banks/wire]] Shard 6
  holds the parcel budget tables (`docs/banks/wire.md:828-850`) and the output
  map `E407` reads (`docs/banks/wire.md:871-901`); neither has a line for a
  plaintext size class, which the arc already records
  (`docs/arcs/crypto-primitives-arc.md:810-815`). [[banks/attack-position]]
  Shard 4, the parser and decoder, is swept for the parcel decoder
  (`docs/banks/attack-position.md:326-354`); the unpad is a second decoder in
  that position, swept below in §The position. `K49`'s design found the same
  absence of a padding bank (`docs/arcs/parts/crypto-primitives-K49.md:40-47`).

| what exists | where | rung | reached by |
|---|---|---|---|
| a padding function or a size class in code | `grep -rn 'size-class\|size class\|pad-to\|padme' lib prog`, no hit (`docs/arcs/parts/crypto-primitives-K49.md:61`); not re-run, `lib/crypto/` holds no new module since | absent | nothing |
| the padding primitive's direction: an outside view, a size class; an authorized view, the real type; the padding a quantity-0 part with no runtime presence; on the wire, derived or useful filler (CL5) | `.planning/DISPATCH-QUEUE.md:608` (CL8), "a row, then design" | direction | `K49` §5 Q4 (`docs/arcs/parts/crypto-primitives-K49.md:319`) |
| the same form as a research row: "never found published as a typed form" | `.planning/DISPATCH-QUEUE.md:654` (NG11), owners `crypto-primitives` with `memory-discipline` | research, unrun | nothing |
| the wire's rounding, ruled by the author after FD-85: "the wire takes Padmé, its overhead at most 11.11% of real bandwidth and a size kept to about 2%"; storage rounds to powers of two; "The same rounding rule serves the wire's size classes (CL5, `K49`)" | `.planning/DISPATCH-QUEUE.md:598` (CL4) | ruled | `K49` §4 Padding (`docs/arcs/parts/crypto-primitives-K49.md:272-278`) |
| Padmé's formula and bounds: E = ⌊log2 L⌋, S = ⌊log2 E⌋ + 1, the low E − S bits rounded up; leakage O(log log M) bits, overhead at most 12%, worst +11.11% at a 9-byte input | `records/findings.md:3437` (FD-85 §7, OBPADME:55, :57, :727); the formula as `K49` computed it (`docs/arcs/parts/crypto-primitives-K49.md:106-121`) | pinned | `K49`'s R1 table |
| the radio unit and a smallest class: bytes or packet counts at 240 B, with or without a floor every short message pads to | `records/author-calls.md:681`, `unreviewed`, from `K49`'s Q2 | open | `K49` (blocked) |
| the fence: each part padded alone to its class, so the packer sees the sum of classes and never a raw length; the rounding function and the class type "DEFERRED(a CL8 row, owed)" | `docs/arcs/parts/crypto-primitives-K49.md:272-284`, `:318-325`, `:390-391` | DESIGNED, blocked on `records/author-calls.md:681` and Q1 | this row is the owed CL8 row on the message path |
| `K48`'s levers: a fixed-width encoding per type, three levers whose length varies with content | `docs/arcs/crypto-primitives-arc.md` `K48` cell; `docs/arcs/parts/crypto-primitives-K48.md:137-139` | DESIGNED | `K49` |
| the packer: streams packed into fixed parcels, per-stream order inside, as the filler `SN9`'s beat sends | `docs/arcs/shrednet-arc.md:215` (`SN47`); `.planning/DISPATCH-QUEUE.md:599` (CL5) | open | nothing |
| the cover mix: what an idle beat carries between useful filler and pure padding | `docs/arcs/shrednet-arc.md:213` (`SN45`) | open | nothing |
| the parcel: payload at the medium's fixed size, 2048, 1024 or 256 B, end-to-end tag 16 B | `docs/arcs/shrednet-arc.md:178` (`SN10`, `E354`); `docs/banks/wire.md:845-850` | specced | `SN30`, `SN36` |
| the content length inside the payload "is `SN17`'s and `SN47`'s, which inherit this row" (the parcel decoder's length rule) | `docs/banks/attack-position.md:341` | swept | `SN47` |
| the seal over the parcel: the pair end to end, the duplex's 8 B check per hop | `docs/arcs/shrednet-arc.md:198` (`SN30`); `records/author-calls.md:696`, ruled (a) | open | waits on `K58`, `K19`, `K30`, `K36` |
| the open verifies before it decrypts: `tag-eq` over the MAC, `chacha-xor` only on a match, every refusal one `op-bad` | `lib/crypto/poly1305.chiral:245-258`; `OpenR` at `:228` | IMPLEMENTED | `K58` rewires it |
| the split of `op-bad` into a tag failure and malformed input, the peer seeing no difference | `docs/arcs/alarm-response-arc.md:207` (`AR21`) | open | `AR6` counts tag failures |
| a big-endian 16-bit reader, `unpack-u16` | `lib/prelude/prelude.chiral:104` | IMPLEMENTED | the parcel decoder's precedent |
| an index over a closed sum refuses a mismatch at load and lowers when generic; any importer constructs at any index | `docs/arcs/parts/crypto-primitives-K49.md:89-103` (probes P1a, P1b, P2 of 2026-10-04) | measured then | `records/lenses/gaps.md:383` (GAP-28) |
| a def at a concrete data-term index: lowers by `E243` | `docs/arcs/lowering-and-emit-arc.md:311` (`LE34`); `docs/elements/ledger.md:496` reads `design` | see the probe note | `E212`'s strict sites |
| the shrinking of the bundle, waiting on this row | `docs/arcs/shrednet-arc.md:204` (`SN36`) | open | nothing |
| the wire budget gate: one map row per `crypto/` module, a figure or `none (<reason>)` | `docs/banks/wire.md:871-901`; `docs/elements/specs/E407-output-budget-check-every-primitive-SPEC.md:30-44` | specced, draft | every `crypto/` module |

**The probe note.** Three probes were written to measure the smallest form, a
class-indexed `Padded` with a concrete-index constructor, a mismatch, and a
generic reader. `bin/chirality run` routes through `tools/contain/contain.sh`,
which waited on 1024 MB with 0 MB claimable on 2026-11-22 (a trivial program
timed out at 30 s), so none answered and all were deleted. The type claims in
§4 rest on `K49`'s measured probes and `LE34`'s cell, and the SPEC re-runs the
three probes once the VM has room.

## 3. The delta

1. **No class function.** Padmé is ruled for the wire and computed once in a
   design table; nothing in the tree computes it, and the radio's unit and
   floor are open at `records/author-calls.md:681`.
2. **No padded type.** Nothing distinguishes a padded plaintext from bytes, so
   no position can demand one.
3. **No encoding and no unpad.** CL8 says the slack has no runtime presence; it
   says nothing of how the receiver finds the real length inside the class's
   bytes, and that is the exposed parse.
4. **No seam with the open.** Today's open returns verified plaintext as bare
   `Bytes` in `op-ok` (`lib/crypto/poly1305.chiral:228`), so nothing stops an
   unpad being handed bytes no tag covered, and a pad failure has no arm to land
   on until `AR21` splits `op-bad`.
5. **No budget line.** The output map holds no row for a padding module and the
   field table no line for a part's class.

**Verdict:** a delta.

## 4. The shapes

### Who owns what

One owner per mechanism, read from §2:

| mechanism | owner |
|---|---|
| which parts are padded, and separating attacker bytes from secrets | `K49` (`docs/arcs/parts/crypto-primitives-K49.md:272-284`) |
| the encodings whose length varies and which feed the fence | `K48` |
| the class function on the message path, the padded type, its byte encoding, pad and unpad | **this row** |
| framing padded parts into fixed parcels, naming each part's class there, and the parcel's leftover filler | `SN47` |
| what an idle beat carries | `SN45` |
| the parcel's seal and its open | `SN30` over `K58` and `K19` |
| the tag-failure against malformed split | `AR21` |
| padding of bundles, compartments and storage blocks, powers of two | `key-custody/KC29`, `KC59` |
| whether a typed padding form is published at all | `NG11`, research; this row does not wait on it |
| the constant-time judgment of the unpad | `K54` |

### The type

The length of a message part is a runtime value, so its class is too: a class
fixed as a static erased index fits only a producer whose bound is static. Two
forms follow.

- **T1, the class as a static index**, `(Padded c)` with `c` a closed sum. Load
  refuses a mismatch (as `K49`'s P1b); it needs `E243` for a concrete index to
  lower, and it cannot hold a part whose length is known only at run time.
- **T2, the class as a field of an abstract record**, `MsgPadded` holding the
  class `k`, the real length `n` refined to at most `room k`, and the data; the
  slack is CL8's quantity-0 part, absent in memory and written only when the
  value is encoded. Construction goes through `msg-pad` alone, which GAP-28
  leaves forgeable by any importer until an exported type can keep its
  constructors.

T2 is forced for variable parts; T1 adds nothing T2 does not give once the
class is a field. The class on the wire is a function of `k` alone in both.

### The encoding: three candidates

#### Shape A: a length prefix inside the class, zero slack

- **Form:** the class's bytes are `[n, w bytes][data, n bytes][zeros]`, with
  `w` the fewest bytes holding `room k`, a total function of the public class
  both sides compute. `msg-pad` takes the smallest Padmé class `P` with
  `P ≥ n + w(P)`. The unpad is handed the class from outside the seal (the
  packer's framing, `SN47`) and the verified bytes, checks their length equals
  `cap k`, then reads `n`, then checks `n ≤ room k`, then checks every slack
  byte zero with one pass over all `cap k` bytes that accumulates a mask and
  exits at no byte, then yields the data.
- **Costs:** `w` bytes per part (1 to 3 at the parcel sizes); one pass over the
  whole class per unpad.
- **Forbids:** a length read before the buffer's length is known, by order, the
  parcel decoder's (`docs/banks/attack-position.md:340`); two byte strings for
  one value, since the slack is zero; a slack that carries anything.

#### Shape B: a marker and zeros, scanned from the end

- **Form:** `[data][0x80][zeros]`, the shape of TLS 1.3's record padding and
  ISO/IEC 7816-4, both from memory and unpinned. The unpad finds the last
  nonzero byte and requires it to be the marker.
- **Costs:** one byte per part; a search whose natural form runs in time that
  follows the slack's length, and whose constant-time form is a masked
  last-nonzero scan over the whole class, code with no precedent here.
- **Forbids:** any length field, so a length read past its check has no
  spelling. It admits an all-zero buffer as a malformed case of its own.

#### Shape C: the length in the type, no encoding (NG11 alone)

- **Form:** `(Padded c n)`, both indices erased; the receiver computes `n` from
  the type.
- **Costs:** nothing on the wire.
- **Forbids:** every variable length. A part whose length its type fixes is
  `K48`'s fixed-width encoding, whose length reveals only its type, which `K49`
  leaves unpadded. So C pads only what needs no pad.

### The slack's content

CL8 lets the wire's slack be "derived or useful filler" (`.planning/DISPATCH-QUEUE.md:608`).
`K49` settles which: the packer sees each part's class and never its raw length
(`docs/arcs/parts/crypto-primitives-K49.md:280-284`), so a part spends its whole
class in parcels. Useful bytes from another stream placed in a part's slack
would make the parcel count follow the real length again, which undoes the
pad. The slack is therefore derived filler, zero, and checked; CL5's useful
filler lives in the parcel's leftover, which is `SN47`'s.

## 5. The call

- **Chosen:** T2 with Shape A. A is the tree's own precedent for a length inside
  a payload: the parcel decoder admits a field only after the exact length, and
  bounds it by a public figure before any read
  (`docs/banks/attack-position.md:340`, `:341`), and `SN47` inherits that rule
  for content length (`:341`). B's search has no precedent and its constant-time
  form is new code for one byte saved; C covers no variable part.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | The rounding rule on the message path | RESOLVED | Padmé, ruled for the wire in CL4 (`.planning/DISPATCH-QUEUE.md:598`), which names `K49` |
| 2 | On the radio, bytes or packet counts, and a smallest class | NEEDS-AUTHOR, held at `records/author-calls.md:681` | already open from `K49`'s Q2; not re-asked. It sets two constants of the radio profile, the unit and the floor, and moves neither the type nor the encoding |
| 3 | Is a part padded alone or the message whole | RESOLVED | alone, `K49` §5 Q3 (`docs/arcs/parts/crypto-primitives-K49.md:318`) on CL8 |
| 4 | Does any entry take a class set | RESOLVED | no; the rule is a constant of the module and the radio's unit and floor constants of its profile, per the row's security condition (`docs/arcs/crypto-primitives-arc.md:1348`) |
| 5 | The slack's content | RESOLVED | zero and checked, from `K49`'s outside view (`docs/arcs/parts/crypto-primitives-K49.md:280-284`); the parcel's leftover filler is `SN47`'s |
| 6 | Where the class travels | DEFERRED(`shrednet/SN47`) | the packer's framing names each part's class, outside this row's bytes and inside the parcel's seal |
| 7 | The unpad in constant time, beyond its structure | DEFERRED(`K54`) | Shape A's slack pass touches every byte of the class and exits early at none; the timing judgment is `K54`'s, a named site |
| 8 | The pad failure's arm | DEFERRED(`alarm-response/AR21`) | lands on the malformed-input side; §The position, class 17 |
| 9 | The unpad's input type | DEFERRED(`K58`) | the open's verified plaintext as its own type, which `K58` builds when it moves `aead-open` onto `K55`'s record; until then the unpad takes `OpenR`'s `op-ok` payload, the one constructor today |
| 10 | Whether a typed padding form is published | DEFERRED(`NG11`, queue research) | this row's form stands on CL8 and the tree's decoder precedent; an outside form found later is a revisit trigger |

**The question, in plain words.** The radio question is `records/author-calls.md:681`
as it stands: *"Whether the radio profile's size rounding counts bytes or
packets, and whether short messages pad up to a smallest class."* Options (a)
round packet counts on the radio; (b) round bytes as elsewhere; either with or
without a smallest class. Bytes on the radio spend packets below about 4 KB and
hide nothing there (18 counts stay 18); packet counts hide more above 8 packets
(274 counts to 82 up to 64 KB) and leave 8 or fewer exact; a floor hides short
lengths at the cost of airtime. This design builds the class function with the
unit and the floor as the profile's two constants, and the radio profile is not
built until the call is ruled.

**Named limits, each carried into the SPEC:** GAP-28 (any importer constructs
`MsgPadded`, so the invariant `n ≤ room k` and the zero slack hold only for
values `msg-pad` made); the unpad's input forgeable as bytes until `K58`'s
verified-plaintext type exists; the copy of `n` bytes runs in time that follows
`n`, which the receiver is authorized to learn, and whose reflection in a reply's
timing is `K54`'s.

## The position: the unpad, Shard 4

The unpad reads bytes from a peer. They reach it only after a tag verifies, so
every byte was chosen by a holder of the key, and an on-path attacker who
alters one fails the tag before the unpad runs. The classic padding oracle needs
the receiver to parse attacker-modified padding; here none can reach the parse.
What remains is a malformed pad from a keyed sender or a bug, and the peer must
not tell it from a tag failure.

| # | class | CWE (`CVCWECSV`) | held by | gate row | mutant |
|---|---|---|---|---|---|
| 1 | input not validated before use | 20 (`:12`) | construction: `msg-unpad` is the one way from verified bytes to `MsgPadded` | U1 round trip, every `n` from 0 to `room k` at each class the gate covers | MU1: unpad returns the prefix's span without the slack check |
| 2 | syntactically invalid input accepted | 1286 (`:874`), 228 (`:197`) | construction: the language is `cap k` bytes, a prefix at most `room k`, zeros after the data; anything else is the malformed arm | U4 a nonzero byte at each slack position | MU2: slack check skipped |
| 3 | fields inconsistent with each other | 1288 (`:876`), 240 (`:209`) | construction: one field, `n`, consistent with the public class only through `n ≤ room k` | U3 `n = room k + 1` and `n = 2^(8w) − 1` | MU3: the bound read as `n ≤ cap k` |
| 4 | validated before canonicalized | 180 (`:156`) | construction: one encoding per value, the slack zero | U1 with U4 | MU2 |
| 5 | deserialized into arbitrary objects | 502 (`:432`), 1287 (`:875`) | construction: no byte selects a type; the output is bytes of length `n` | none owed | none |
| 6 | uncontrolled recursion | 674 (`:575`) | construction: no nesting | none owed | none |
| 7 | data amplification | 409 (`:354`) | construction: the output is no longer than the input | U1 | none beyond MU3 |
| 8 | recursive entity expansion | 776 (`:628`) | construction: no references | none owed | none |
| 9 | read past the input | 125 (`:108`), 126 (`:109`), 805 (`:653`) | construction by order: the input's length equals `cap k` before the prefix is read, and every later offset is below `cap k`; `bget` answers past the end with no trap, so the order carries it (`docs/banks/attack-position.md:340`) | U5 inputs of `cap k − 1`, `cap k + 1` and 0 | MU4: prefix read before the length check |
| 10 | a length field inconsistent with the data | 130 (`:113`) | construction: the field is checked against `room k`, a function of the public class, before it sizes anything | U3 | MU3 |
| 11 | a count read from the input | 1284 (`:872`) | as 10 | U3 | MU3 |
| 12 | an offset read from the input | 1285 (`:873`) | type: `n` refined to at most `room k` before it is an offset | U3 | MU3 |
| 13 | offset arithmetic overflow | 190 (`:165`) | construction: `w + n ≤ cap k` holds after the check, and `cap k` is at most the medium's payload, 2048 B | U3 at the field's maximum | MU3 |
| 14 | wrong byte order | 198 (`:173`) | gate: one order, fixed by a golden vector with an asymmetric length, 258 | U6 golden bytes per class width | MU5: the prefix in the other byte order |
| 15 | trailing data accepted | 349 (`:307`) | construction: length equality, never a minimum, and zero slack | U4, U5 | MU2 |
| 16 | two readers of one value disagree | 436 (`:376`), 115 (`:98`) | construction: one unpad; the packer hands it the class and never reads the prefix itself | none owed beyond U1 | none |
| 17 | authenticity not verified | 345 (`:303`), 347 (`:305`) | type: the unpad's input is the open's verified payload (question 9); a pad failure returns the malformed arm, which `AR21` keeps apart from a tag failure for `AR6` and makes the same to the peer | U7 a bad tag and a good tag over a bad pad: both drop with the same reply, and only the local count differs; U9 negative compile, raw `Bytes` handed to the unpad | MU6: a pad failure reported on the tag-failure arm; MU7: unpad typed over `Bytes` |
| 18 | read at a weaker form than written | 757 (`:610`) | type: a position that demands padding takes `MsgPadded` and never `Bytes` | U9 negative compile, `Bytes` handed where padding is demanded | MU8: the padded entry widened to `Bytes` |
| 19 | replay | 294 (`:254`) | not this position: the parcel's replay cache, `SN19` | none owed | none |
| 20 | decode cost driven by the sender | 400 (`:345`) | construction: one pass over `cap k`, a public figure at most the payload | U1 | none |
| 21 | a decode branch timed to reveal content | 208 (`:182`) | structure: the slack pass touches every byte and exits at none; the check is `K54`'s | U8 the pass's iteration count equals `cap k` for every `n`, read by a counter the gate build adds | MU9: the slack pass exits at the first nonzero byte |
| 22 | a malformed value crashing the reader | 617 (`:529`), 248 (`:216`) | construction: total, an arm per refusal | U10 every input length from 0 to `cap k + 1` and every prefix value at the smallest class | MU4 |

The class function has its own rows: U2, Padmé's vectors, the 9-byte input to
10 (OBPADME:727) and `K49`'s 129 to 144 (`docs/arcs/parts/crypto-primitives-K49.md:119-120`),
and the class count to 4 KiB as `K49`'s R1 (`:112`); mutant MU10 rounds the
mantissa one bit short.

**A class the bank lacks.** An observable difference between two failure
causes, the padding oracle's own class, is answered above by class 17 and
`AR21`; Shard 4 names no CWE for it. From memory, CWE 203 and the padding-oracle
literature (Vaudenay 2002; Lucky Thirteen); neither is pinned, and both are
owed research for the register.

## 6. The mint packet

- **Elements:** one. The class function, the type, the encoding and the unpad
  constrain each other: `w` depends on the class, the class on `n + w`, and the
  unpad's bound on both.
- **Band:** `UNASSIGNED`. The arc holds no reserved block
  (`docs/arcs/crypto-primitives-arc.md:14`), so it
  mints the next free number tree-wide.
- **Catalog row:**
  `| E<NN> | **Message plaintext padded to its Padmé size class inside the seal, removed only from verified bytes.** MsgPadded holds the class, the real length refined to the class's room, and the data, the slack a quantity-0 part written as zeros only at encode; msg-pad picks the smallest Padmé class holding the data and a length prefix whose width the class fixes; msg-unpad takes the public class and the open's verified payload, checks the exact length, then the prefix against the room, then every slack byte in one pass with no early exit, and yields the malformed arm AR21 keeps apart from a tag failure | primitive | Padmé (OBPADME, records/findings.md FD-85 §7); CL4's ruling for the wire | PAPER | a sealed length follows its plaintext's; K49's fence pads each part to a class, and nothing builds the class or the pad | SH |`
- **Ledger row:**
  `| E<NN> | crypto | design | the message-path pad: Padmé class function, MsgPadded, msg-pad and msg-unpad with zero slack checked in one pass | K49, SN47, SN36, K58, AR21, K54 | SH |`
- **Size:** one module, `lib/crypto/msg-pad.chiral`, about 120 lines: the class
  function about 25 (Padmé is three shifts and a mask), the prefix width about
  10, the type and `msg-pad` about 30, `msg-unpad` about 40, the arms about 15.
  One gate script about 110 lines for U1 to U10 with MU1 to MU10; three reject
  fixtures about 15 lines each (U9's two, a forged class at a concrete index
  once `E243` lowers it); one map row in `docs/banks/wire.md`; two lines
  registering the phase. About 280 lines in seven files, on the basis of `K49`'s
  size estimate for its probes and fixtures
  (`docs/arcs/parts/crypto-primitives-K49.md:379-387`).
- **Consumers:** `K49` (pads each part through it); `SN47` (frames classes,
  places `cap k` bytes, calls the unpad after `SN30`'s open); `SN36` (waits on
  this row, `docs/arcs/shrednet-arc.md:204`); `E407` (a map row for
  `crypto/msg-pad`, proposed `none (a part inside the payload, sized by its
  class and bounded by the payload line)`).
- **Waits:** `records/author-calls.md:681` for the radio profile's two
  constants; `K58` for the verified-plaintext type (question 9); `AR21` for the
  malformed arm; `K54` for the timing judgment, a named site; the memopts track
  before any crypto build. Not `GS2`: the pad carries no secrecy label, which
  is `K49`'s.
- **Owed, reported for the arc and the records:** `K49`'s §6 owed "a roster
  row for CL8's padding primitive" (`docs/arcs/parts/crypto-primitives-K49.md:390-391`);
  this row is it on the message path, and `K49`'s question 10 can read
  DEFERRED(`K70`). CL8's "One geometric rounding rule serves storage, memory and
  the wire" (`.planning/DISPATCH-QUEUE.md:608`) predates CL4's split ruling,
  powers of two for storage and Padmé for the wire (`:598`). The wire ruling
  is quoted only in the queue, and `records/author-calls.md` holds no row for
  it. Research owed: the published padding encodings (TLS 1.3 record padding,
  ISO/IEC 7816-4, PURB's layout) and the padding-oracle literature, all
  unpinned here.
- **Prior art:** Padmé (FD-85 §7, `records/findings.md:3437`) for the classes;
  FD-96 through `K49` for padding beside compression, which places each part's
  pad before the packer; no source in either row states an encoding inside the
  class, so Shape A rests on the tree's decoder precedent.
- **Related:** [[arcs/parts/crypto-primitives-K49]],
  [[arcs/parts/crypto-primitives-K48]], [[arcs/parts/shrednet-SN10]],
  [[banks/attack-position]], [[banks/wire]].

Every `E#` named here is already minted. Where one is owed, this names a roster
row instead.
