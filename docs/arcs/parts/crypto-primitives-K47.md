---
row: crypto-primitives/K47
arc: crypto-primitives
title: wire erasure by quantity 0: a message field that is a total pure function of state both sides provably hold is erased from the wire and re-derived at the receiver. A counter nonce both ends keep (`K30`), 12 B per parcel at `.planning/REACH-MODEL.md:519`, and the per-packet key on a ceremonial route, derived from the route key and a nonce so no element is carried (`:640-641`), are the first cases. **Saves** the field's bytes on every message: 12 B for the nonce, and the blinding element's 32 B classical or ~1.1 KB under PQ for the ceremonial key (`:624`), both sizes from the field set and `unmeasured` on any wire here. **Costs** one derivation per erased field at each end, and state the two ends keep in step. **Security condition:** the membrane makes the derivation reproducible with no clock and no RNG and totality makes it terminate (`.planning/CRYPTO-TRANSLATION.md:512-515`), and the differential (`K15`) shows the two ends' derivations agree. The re-derived value enters the tag as associated data, so a divergence fails the tag check and never yields a wrong field silently. The receiver recomputes the value at run time and nothing erased is lifted into code (`records/author-calls.md:118`). **Limits:** the entropy floor, since a field carrying fresh entropy, a ciphertext or a tag has nothing to derive it from; and divergence on loss, since a lost message leaves the two states apart until a resynchronisation spends bytes. Research owed: `KO4`
kind: law
origin: new
req: 4, 7
status: blocked
needs-author: [Q1]
updated: 2026-10-03
---

# crypto-primitives/K47: wire erasure by quantity 0

The roster cell is at `docs/arcs/crypto-primitives-arc.md:703`. Queue row CW9
(`.planning/DISPATCH-QUEUE.md:606`) asks for it read on a slow, lossy radio
link, after the author's word of 2026-10-03 on shrinking what crosses the wire
with the Keccak-f[1600] primitives: *"i know we need to fully outline that
mechanism anyway"*.

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** a packet carries no field that both ends can compute from state
  they already share. On a lossy link the receiver recovers each erased value
  after a run of lost packets from a few bits on air or from none, a wrong
  recovery fails the seal and is dropped, and the bytes each packet spends on
  air are stated numbers.
- **Serves:** requirement 4 of [[arcs/crypto-primitives-arc]]
  (`docs/arcs/crypto-primitives-arc.md:135`), "everything downstream of it is
  deterministic and reproducible", since an erased field is a derivation both
  ends run; and requirement 7 (`:145`), whose observable asks that "each
  primitive's wire output is a stated number checked against §12's budget
  table".
- **Goal:** [[goals/own-web]], condition 4 (`docs/goals/own-web.md:46`).

## 2. What the tree holds

Measured 2026-10-03.

- **Bank:** [[banks/erasure]]. Its shard A is quantity erasure, "a `q=0` binder
  has no runtime presence" (`docs/banks/erasure.md:78`). A field erased from the
  wire is a different thing: it has a runtime value at both ends and lacks only
  an encoding. Shard A carries its type half, a packet type that names the
  counter it was sealed under as an erased index, and `records/author-calls.md:118`
  rules that no quantity-0 value is lifted into code, so the run-time value
  comes from the receiver's own state. The codec half, which field the encoder
  omits and how the decoder recovers it, sits in no shard of any bank. That is
  a bank gap, reported in the return and left unbuilt here, since this run
  writes one file.

| what exists | where | rung | reached by |
|---|---|---|---|
| the built AEAD, the nonce an argument the caller supplies | `lib/crypto/poly1305.chiral:214`, `:235`; ChaCha20's 12 B nonce and u32 counter at `lib/crypto/chacha.chiral:4`, `:91` | IMPLEMENTED | phase 31, `tools/test/run-tests.sh:367` |
| quantity erasure | `docs/banks/erasure.md:78` | IMPLEMENTED | the kernel |
| no lift of a quantity-0 value | `records/author-calls.md:118` | ruled | every row |
| one keyed mode, the 12-round duplex as Keyak arranges it | `records/author-calls.md:639`; `K19` at `docs/arcs/crypto-primitives-arc.md:220` | ruled; the module is an open row | nothing |
| Keyak's session rule and its nonce, pinned | `records/findings.md` FD-86; `KEYAKV2` | pinned; translation `K3` designed | `K3`, `K19` |
| the duplex use labels, `x-tag t` at 64 or 128 bits | `docs/arcs/parts/crypto-primitives-K23.md:186-189` | SPEC, `E207` | `K19` when built |
| tag length per site | `records/author-calls.md:637` | ruled; the carrier in a type is unbuilt (`K27`) | nothing |
| the nonce discipline | `K30`, `docs/arcs/crypto-primitives-arc.md:231` | open row, undesigned | nothing |
| truncated counters in deployed protocols | `records/findings.md:3618` (FD-94 §8) and its verdict at `:3620` | pinned research, state OPEN | queue row CL5 |
| the author's accepted wire shape, a short truncated counter for lossy links and full erasure kept for links known reliable | `.planning/DISPATCH-QUEUE.md:599` | accepted by the author, the design the session's | `K47`, by name |
| the wire budget and its radio profile | `.planning/REACH-MODEL.md:616-650`, the radio row at `:632` | design text | requirement 7 |
| the rotating-tag corner and its hop state | `.planning/REACH-MODEL.md:559-560`, `:633` | design text | nothing |
| the hop's replay cache | `.planning/REACH-MODEL.md:596`, `:663` | design text | nothing |
| a record with a quantity-1 field lacks linearity | `records/lenses/problems.md:1588`, PRB-113 | open problem | every linear state |
| a module exports every constructor | `records/lenses/gaps.md:383`, GAP-28 | open gap | every guarded type |
| a wire codec under `lib/protocol/` | `lib/protocol/wire.chiral:13`, Wayland's | IMPLEMENTED | unrelated: it carries every field it names |

No status-ledger rung exists for this row, since it is unminted.

**What Keyak does with a nonce.** One nonce opens a session and none rides a
message. The nonce requirement is that the session's secret and unique value
is unique (KEYAKV2:638), and KEYAKV2:639 "is unique) plays at the level of the session. Within a session, messages have no explicit"
message number. The price is order: KEYAKV2:640 "message number or nonce. However, the communicating parties must process them in the"
same order for the tags to verify. A session of short messages costs one
permutation call per message (KEYAKV2:854 "part and the metadata in the inner part, the user can encrypt and get a tag in just one call").
A session's setup can itself produce a tag over the secret and nonce, KEYAKV2:246 "Tag on session setup The setup of a session can return a tag, or can be subject to a tag.",
which the far end checks before it unwraps anything (`:247-250`). The nonce has
no fixed length, KEYAKV2:998 "All these instances take a variable-length public message number (or nonce) N, but".
Starting every link's counter at zero is safe at this tree's key length, since
KEYAKV2:1058 "security strength of 128 bits by taking suﬃciently long keys: |K | ≥ 128 + log2 nmax ."
and the duplex key is 32 B (`docs/arcs/parts/crypto-primitives-K23.md:170-171`).
A repeated nonce under one key breaks confidentiality, KEYAKV2:1081 "A nonce-violation on N in general breaks conﬁdentiality of part of the plaintext. In".

**What deployed protocols do on loss** (FD-94 §8, `records/findings.md:3618`,
which answers the research `KO4` owed). TLS 1.3 sends no sequence number and
DTLS states why that fails off a reliable transport (WPDRFC9147:255-256): one lost record leaves the receiver on the wrong number for every later record.
DTLS 1.3 sends 8 or 16 bits (WPDRFC9147:445 "means an 8-bit sequence number, 1 means 16-bit.  Implementations")
and encrypts them under a mask taken from a sample of the ciphertext, WPDRFC9147:684 "Mask = ChaCha20(sn_key, Ciphertext[0..3], Ciphertext[4..15])".
QUIC sends 1 to 4 bytes sized to twice the unacknowledged range, which needs
acknowledgments (RFC9000:4918 "twice as large a range as the difference between the largest").
ESP sends 32 of 64 bits and needs a resynchronisation procedure after a long
gap (WPDRFC4303:2317 "fail authentication checks and be discarded.  The following procedure").
In every precedent the reconstructed counter enters the seal, so a wrong decode
fails authentication; FD-94's verdict adds that a counter carried inside the
sealed plaintext and bound into neither nonce nor associated data gets no such
check (`records/findings.md:3620`). FD-94 found no width rule for a link
without acknowledgments beyond QUIC's (`:3624`).

## 3. The delta

1. **No rule names an erasable field.** Nothing in the tree states which fields
   of a packet are functions of shared state, or how each re-derived value is
   bound into the seal.
2. **No loss-tolerant carrier for the counter.** Keyak's own form is the
   cheapest and fails at the first lost packet (KEYAKV2:640). A lossy link
   needs a way for the receiver to find the counter after a run of losses, and
   nothing in the tree gives one.
3. **No resynchronisation.** A run of losses longer than any window leaves the
   two ends apart, and no rule says what brings them back or what it spends.
4. **No per-packet byte budget on radio with erasure applied.** The radio row
   at `.planning/REACH-MODEL.md:632` prices a header of ~134 B at `H` of 3 with
   every field carried.
5. **Pairing is unpriced against the link.** `.planning/REACH-MODEL.md:577`
   gives ~2.3 KB once for an on-air pairing, and nothing states what the radio
   link pays for it or what pairing off air leaves it.
6. **The row's own saving is misattributed.** The blinding element of 32 B or
   ~1.1 KB leaves the ceremonial header because the route key was shared at the
   ceremony (`.planning/REACH-MODEL.md:640-641`). Erasure does not remove it.
   What erasure removes on that route is the per-hop nonce and the per-hop key
   material, 16 to 32 B a hop (`:621`).

**Verdict:** a real delta. Items 1 to 4 are this row's; 5 is priced here and
built elsewhere; 6 is a cell amendment reported in the return.

## 4. The shapes

### The law every shape obeys

A field `f` may be erased iff `f = d(S)` for a total pure `d` over state `S`
both ends hold before the packet is sent, and `d(S)` enters the duplex as part
of the session's secret and unique value, so a receiver holding a different
`S` derives another keystream and fails the tag. Binding by nonce is stronger
than the row's "associated data": a divergent value yields no plaintext at all.
Three fields meet the law on a paired link or a ceremonial route:

| field | derived from | bytes saved |
|---|---|---|
| the nonce | the packet counter, the direction and the use label (`docs/arcs/parts/crypto-primitives-K23.md:186`) | 12 B at `.planning/REACH-MODEL.md:519` |
| per-hop key material on a ceremonial route | the hop's route key and the counter, as the session's secret and unique value, so no per-packet key is derived or carried | 16 to 32 B a hop (`:621`) |
| the direction | each end's role, fixed at pairing (KEYAKV2:178-181 asks that two-way use mark its sender) | the bit a two-way session would spend |

The entropy floor holds the rest: the payload, the tag and any fresh public
value carry nothing derivable, and a pairing on air is all of that. The three
shapes below differ in how the counter is recovered after loss.

### Shape A: one session per link, chained

- **Form:** Keyak as published. One session per link and direction, opened once
  from the link key and a nonce; each packet is the next message in it.
- **On air:** zero counter bits. The link id stays, 1 to 2 B (`:620`).
- **Costs:** one call per short packet (KEYAKV2:854), the cheapest form. The
  session state, 200 B, is held for the link's life against the 4 KB floor
  (requirement 5).
- **Forbids:** any loss. One lost packet fails every later tag
  (KEYAKV2:640), so recovery is a new session and its nonce on air. A
  retransmitting layer below makes a link reliable at the cost of
  acknowledgments on air, `unmeasured`. This is the form CL5's acceptance keeps
  for links known reliable (`.planning/DISPATCH-QUEUE.md:599`).

### Shape B: a masked truncated counter

- **Form:** DTLS 1.3's arrangement on the duplex. Each packet opens its own
  session from the link key, the direction and the full 64-bit counter. The
  packet carries a flag bit and the low `k` bits of the counter, masked with
  keystream taken under a separate derived key over a sample of the ciphertext
  (WPDRFC9147:684). The receiver decodes forward from the next expected value,
  which tolerates up to `2^k − 1` consecutive losses with no acknowledgments.
  The flag selects a long form carrying the full counter, the resynchronisation
  (DTLS mixes lengths on one connection, WPDRFC9147:445-446).
- **On air:** 1 B for the flag and 7 counter bits, beside a link id of 1 to
  2 B. The long form spends 8 B of the fixed payload area when sent.
- **Costs:** a session start and one mask call per packet beyond Shape A,
  `unmeasured`. The sender cannot know when to send the long form without
  acknowledgments, so it sends one on a schedule, every `2^k` packets, at 8 B
  each time.
- **Forbids:** a per-packet unlinkable link id. The mask hides the counter, and
  the 1 to 2 B link id at `:620` stays fixed across a link's packets, so an
  observer links them. Every frame an attacker sends decodes to some counter
  and costs the receiver a mask call and an open.

### Shape C: a window-matched identifier

- **Form:** each packet opens its own session from the link key, the direction
  and the counter, and requests Keyak's setup tag (KEYAKV2:246). The packet
  carries that tag truncated to `m` bits as its identifier, in place of the
  link id and of any counter bits. The receiver precomputes the identifiers of
  the next `W` counters on each link and route it serves, plus `J` anchors
  spaced `W` apart beyond them. A match names the link and the counter in one
  lookup; the frame's tag then decides. Each accepted identifier leaves the
  table and one new one enters, so the table is also the replay window.
- **On air:** `m` bits, 2 B at the working value below, covering the link id
  and the counter together.
- **Tolerates:** a run of up to `W − 1` losses at once, and up to `(J + 1)·W − 1`
  with up to `W − 1` further packets dropped while the counter reaches the next
  anchor. Resynchronisation spends no bytes on air.
- **Costs:** at the receiver, `N = (links and routes served) × (W + J)`
  identifiers of `m` bits, and one session start per accepted packet to refill
  the table. Per packet, a non-matching frame costs one table lookup, and a
  false match costs one open at odds `N / 2^m`. The width rule is
  `m ≥ log2 N + s`, with `2^−s` the false-match rate per frame. At `W` of 64,
  `J` of 4 and one link, `N` is 272 and 16 bits give `s` of about 7.9: one false
  open in about 240 foreign frames. Every number in this paragraph is a working
  value, and the loss runs on the target radio that would set `W` and `J` are
  `unmeasured`.
- **Forbids:** recovery past `(J + 1)·W − 1` lost packets without a new session.
  The identifier rotates every packet, so an observer of the air cannot link a
  link's packets by any field. An attacker's flood reaches no state, since the
  table holds only precomputed values.

### The bytes on air per packet, radio profile

Derived from the field set, `unmeasured` on any wire. The payload is the radio
row's 256 B (`.planning/REACH-MODEL.md:632`), filled by CL5's packer, shrunk by
`K48` and padded by `K49`; a parcel sealed end to end carries its own 16 B tag
inside it (`records/author-calls.md:637`, the session's application). The frame
tag is 8 B under the same application, "the per-hop check on a packet"; Keyak's
published tag is 128 bits (KEYAKV2:987), so 64 is an arrangement owing evidence
under `:621` and is `K27`'s. The tag column is `:637`'s saving and the other
columns are erasure's.

**One radio hop, neighbour to neighbour:**

| field | as priced at `:519`, `:620`, `:622` | Shape A | Shape B | Shape C |
|---|---|---|---|---|
| link id | 1 to 2 B | 1 to 2 B | 1 to 2 B | in the identifier |
| counter or identifier | none | 0 | 1 B | 2 B |
| nonce | 12 B | 0 | 0 | 0 |
| frame tag | 16 B | 8 B | 8 B | 8 B |
| payload | 256 B | 256 B | 256 B | 256 B |
| **total** | **285 to 286 B** | **265 to 266 B** | **266 to 267 B** | **266 B** |

**A ceremonial route at `H` of 3:** each layer carries its identifier and its
tag, and nothing else. Per hop, 2 B and 8 B under Shape C, so the header is
30 B against the ~134 B of the radio row (`:632`). Of the ~104 B, the blinding
element's 32 B and the stateless hop are the ceremony's trade (`:560`), the tag
halving is `:637`'s, and the nonce and the 16 to 32 B of key material per hop
are erasure's. One route counter serves every layer under each hop's own key,
and the end-to-end seal takes the same counter under the recipient's key, so
when the last hop's identifier matches, the inner nonce is known at no byte.
Each hop's table is `O(routes crossing it)`, the state `:560` already prices,
and it replaces the hash-keyed replay cache at `:596`, which `:663` names as
the one hop state an attacker can grow.

### Pairing on air against pairing off it

Erasure starts from pairing's output: a link key, each end's role, and the
counter at zero. It spends no byte of its own either way.

| pairing | on air | what the link starts with |
|---|---|---|
| off air, in person over a physical channel (`records/author-calls.md:627`, the author's focus, *"our focus is in person, secured routes"*) | 0 B, and no sign on air that a pairing happened | the key, the roles and an aligned window |
| on air, a PAKE (`:627`, *"We need pake"*) | ~2 round trips (`.planning/REACH-MODEL.md:521`), sizes owed to `KS5` | the same, after the exchange |
| on air, the KEM | ~2.3 KB once (`:577`): at least five frames at a 500 B MTU, each resent on loss | the same |

Every on-air pairing figure is from memory under the VERIFY caveat at
`.planning/REACH-MODEL.md:528-530`. A pairing on air shows an observer that two
radios paired and when. No row holds the in-person ceremony: the `K7` and `K12`
cells say so (`docs/arcs/crypto-primitives-arc.md:208`, `:213`, the latter
citing `docs/arcs/key-custody-arc.md:530`).

### The boundaries

- **`K48`** shrinks the plaintext the seal protects, from content both ends'
  dictionaries and types can predict. `K47` erases the fields the seal itself
  consumes: nonce, counter, direction, per-hop key material and the link id.
  The rule between them: a value independent of the content is `K47`'s, and a
  value that depends on it is `K48`'s. CL5's per-stream positions inside a
  packed payload sit on `K48`'s side.
- **`K30`** owns the counter: its uniqueness under a key, where it lives, its
  persistence across a restart, and what a repeat costs. `K47` takes the counter
  as given and owns how its value crosses the air, the decode, the window and
  the resynchronisation.
- **`K19`** owns the session construction; `K47` asks of it a session per
  packet opened from key, direction and counter, with the setup tag under
  Shape C. **`K27`** owns the 8 B frame tag. **`K23`** owns the label the
  identifier and the mask are drawn under.

### The carriers this meets

The counter is state that must not fork, and it meets the same carriers the
sponge state meets. A copied counter repeats a nonce (KEYAKV2:1081), and a
linear record would stop the copy in the program, but a record holding a
quantity-1 field lacks linearity on this tree (PRB-113,
`records/lenses/problems.md:1588`). A counter built at zero by any module
repeats every nonce, and a module exports every constructor (GAP-28,
`records/lenses/gaps.md:383`). Linearity reaches the in-program half only; a
counter restored from an old disk image repeats as well, and that durability
half is `K30`'s. The receiver's table is safer to fork: a stale copy accepts
replays inside its window. This design leans on neither answer of
`records/author-calls.md:675`, which concerns `K4`'s state carrier: under
either one, the counter persists across packets and needs the two carriers.

## 5. The call

- **Recommended:** Shape C on a lossy link, and Shape A on a link its profile
  declares reliable, the profile choosing per medium as it chooses `H`
  (`.planning/REACH-MODEL.md:636`). Shape C spends the same bytes as Shape B,
  2 B against 2 to 3 B, and it alone rotates the link id per packet, bounds the
  receiver's state by topology, recovers without bytes on air, and gives an
  attacker's flood no growable state. Shape B is what CL5's acceptance names, a
  short truncated counter (`.planning/DISPATCH-QUEUE.md:599`), so moving off it
  is the author's call, Q1.
- **Against CL5's wording.** CL5 places the counter "inside the seal". A
  counter the receiver needs to open the seal cannot sit in the sealed
  plaintext, and FD-94 finds no check on one that does (`records/findings.md:3620`).
  Both lossy shapes bind the counter as the session's nonce, which reads CL5's
  phrase as "bound into the seal".

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | On a lossy link, does the counter cross the air as a window-matched identifier (Shape C), or as the masked truncated counter CL5 accepted (Shape B)? | NEEDS-AUTHOR | CL5's acceptance is the session's design accepted by the author, and the tree holds both parts of C (the rotating-tag corner at `.planning/REACH-MODEL.md:559`, Keyak's setup tag at KEYAKV2:246) without holding their composition. Recommended: C |
| 2 | Shape A on links known reliable | RESOLVED | CL5's acceptance at `.planning/DISPATCH-QUEUE.md:599`; TLS's precedent, FD-94 §9 (`records/findings.md:3620`) |
| 3 | Is the erased counter bound as nonce or as associated data? | RESOLVED | as the session's nonce. KEYAKV2:638-639 puts uniqueness on the session's value, and FD-94's precedents bind it there (`records/findings.md:3620`) |
| 4 | Is a per-packet key derived on a ceremonial route? | RESOLVED | none. A session opened from the route key and the counter is sealing, the duplex's job under `records/author-calls.md:639`; the derivation the 24-round sponge carries never runs per packet |
| 5 | The frame tag at 8 B | DEFERRED(`K27`) | `records/author-calls.md:637`'s application; 64 bits is off Keyak's published 128 (KEYAKV2:987) and owes evidence under `:621` |
| 6 | The counter's uniqueness, residence and persistence across a restart | DEFERRED(`K30`) | `docs/arcs/crypto-primitives-arc.md:231`; it meets PRB-113 and GAP-28 |
| 7 | The values of `W`, `J` and `m` per medium | DEFERRED(`K13`) | a target's declaration; the loss runs that set them are `unmeasured` on any radio here |
| 8 | The in-person pairing ceremony | DEFERRED, no row | no row holds it; reported in the return |

NEEDS-AUTHOR sets `status: blocked`. Q1 earns a row in [[records/author-calls]],
which this run does not write.

## 6. The mint packet

- **Elements:** one. The law, the decode, the window and the resynchronisation
  constrain each other: the window's width sets the identifier's, and the
  resynchronisation reads the window. Shape A needs no code beyond `K19`'s
  session.
- **Band:** `UNASSIGNED`. The arc holds no reserved block
  (`docs/arcs/crypto-primitives-arc.md:14`), so the mint takes the
  next free number tree-wide.
- **Catalog row:**
  `| E<NN> | **Wire erasure: a packet field that is a total function of state both ends hold leaves the air and is re-derived as the session's nonce.** The nonce, the direction and a ceremonial route's per-hop key material are erased; on a lossy link each packet opens its own 12-round duplex session from key, direction and counter, and carries Keyak's setup tag truncated to m bits as its identifier, matched against a receiver window of W next counters and J anchors, which is also the replay window; on a link its profile declares reliable, one chained session per link. A wrong recovery fails the tag and is dropped. | Not built | Keyak v2 Motorist sessions and setup tag (KEYAKV2); DTLS 1.3, QUIC and ESP truncated counters (FD-94) (\`SPEC\`) | SH |`
- **Ledger row:**
  `| E<NN> | wire-erase | design | erased packet fields re-derived from shared state: the counter bound as nonce, a rotating window-matched identifier on lossy links, chained sessions on reliable ones | K19, K30, E207 | SH |`
- **Size:** one module and one gate, estimated at 150 to 250 lines of chiral
  and 60 to 100 of gate, on the basis of `lib/crypto/chacha.chiral`'s 163 lines
  for a comparable fixed-function module. `unmeasured`. The gate carries the
  round trip, the decode inside the window, a wrong counter failing the tag,
  replay rejection, and three mutants: a counter left out of the session's
  value, a window off by one, and an identifier computed without the direction.
- **Waits on:** `K19`'s duplex module, `K30`'s counter, `E207`'s labels, and
  Q1.
- **Related:** [[arcs/crypto-primitives-arc]], [[banks/erasure]],
  [[records/findings]] FD-86 and FD-94.
