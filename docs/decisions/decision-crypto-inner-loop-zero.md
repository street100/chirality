---
node: decision-crypto-inner-loop-zero
layer: decision
related: [crypto-primitives-arc, crypto-primitives-K20, crypto-primitives-K56, crypto-primitives-K57, crypto-primitives-K58, crypto-primitives-K59, memory-discipline-arc, benchmarks-crypto-kernel-allocation, author-calls]
status: superseded
updated: 2026-10-14
---

# Decision: requirement 5's zero binds every kernel this arc covers, the built pair and Shamir included

⚑ **Superseded 2026-10-14 by its adversarial check, which narrowed the call: `records/author-calls.md:715`.** An unlisted option (g) survives, that a copy made once per call whose length grows with the message is resident cost under requirement 5's second clause rather than inside the per-block zero. The per-block zero for every kernel a target links holds under both survivors. The text below is kept as the derivation's record; the row carries the corrections.

Dissolves `records/author-calls.md:715` by the reconcile stage
(`.planning/protocol/reconcile.md`), on 2026-10-14. It reads `draft` until its
adversarial check runs, and the author keeps a veto in the next batch.

## The fork

Whether `docs/arcs/crypto-primitives-arc.md:139-141`, requirement 5's *"no
allocation in an inner loop"*, holds the built ChaCha20, Poly1305 and AEAD to
zero. The row's options:

- (a) every kernel: `K20`'s gate pins every kernel's figure with target 0, and
  `K56` to `K58` gain requirement 5;
- (b) this arc's own kernels only, the built pair pinned as a measured limit;
- (c) (a), and the built pair also moves to caller-supplied output so nothing
  allocates per message.

Three options no document wrote down:

- (d) not at all for the pair: ChaCha20 and Poly1305 leave the stack, so the
  question lapses;
- (e) the zero as a profile minimum under requirement 9, which a written
  profile line may lower;
- (f) a nonzero ceiling per block in place of zero.

## The decision

Option (a), read at its own instrument. Every kernel a target links, built or
to be built, allocates zero bytes per added block of its inner loop. The count
is `K20`'s: the `heap-allocated` delta between N and 2N blocks, which cancels
per-message setup, with the returned output's own bytes outside it
(`docs/arcs/parts/crypto-primitives-K20.md:204`). A copy whose length grows with
the message is inside it, because it adds bytes for every added block. `K56`,
`K57`, `K58` and `K59` gain requirement 5, and `K20`'s gate carries target 0 on
each of their rows.

Applied to the built modules, measured below, the reading convicts:

| kernel | where it allocates | per added block, 2026-10-14 |
|---|---|---|
| ChaCha20 block | 80 `Q4` and 10 `St` cells in the rounds, one `St` each in init and feed-forward, 16 `pack-u32` and 15 `bcat` in `st-bytes` (`lib/crypto/chacha.chiral:137-147`) | 5,776 B per 64 B |
| ChaCha20 stream | the block, plus one `cc-b1` and one `bcat` per byte in `cx-run` (`:167-176`) and one whole-accumulator `bcat` per block in `cx-blocks` (`:182-190`) | 10,664 B per 64 B plus a term that grows with the message |
| Poly1305 | an `F` cell from each of `f-block`, `f-add`, `f-mul`, and a 16-byte `bslice` copy, per block (`lib/crypto/poly1305.chiral:136-140`, `:152-165`) | 168 B per 16 B |
| AEAD seal | the stream and the MAC, plus the MAC data built by concatenating the whole ciphertext (`:202-206`) and the tag appended by copying it again (`:224`) | 13,104 B per 64 B at 1 to 2 KiB |
| Shamir split and join | one `bcat` onto the whole accumulator per byte in `sh-ys` and `sh-bytes` (`lib/crypto/shamir.chiral:66-71`, `:172-177`) | read in the tree, unmeasured |

## The ground it stands on

- **The requirement's own words.** Requirement 5 is *"A primitive runs at the
  floor its target declared"* (arc `:139`). It names no owner, and the floor it
  amends to is 4 KB of RAM on every target (`:141`, `records/author-calls.md:628`).
- **The author's coverage direction.** Arc `:1210-1215`, verbatim: *"we're
  trying to cover all primitives for crypto security full round"*, and each row
  there *"holds it to this arc's requirements"*. Build ownership stays with
  `native-protocol/N1` and `N7`; the requirements do not.
- **The pair is in use.** `records/author-calls.md:80`: *"first we are going
  with poly for quite a bit"*, and `:696` fixes which sites carry a Poly1305
  tag.
- **The rows' columns.** `K56` to `K59` read `1, 3, 7, 8`, `1, 2, 3, 7, 8`,
  `1, 3, 4, 8` and `1, 3, 4, 8` (arc `:1221-1224`). The omission of 5 is what
  `K20`'s design found (`docs/arcs/parts/crypto-primitives-K20.md:117-120`), and
  no line gives a reason for it.

## The measurement

`bin/chirality compile` then the ELF, three runs each, probes in the session's
scratch directory `reconcile-715/`, tree at `5108a7c`, 12 vCPU Xeon, load 0.42
to 0.56. Every allocation figure was identical across its three runs.

| probe | allocated | time, three runs |
|---|---|---|
| 1,024 ChaCha20 blocks | 5,914,624 B | 8, 8, 9 ms |
| 2,048 blocks | 11,829,248 B, so 5,776 B per block | 12 to 14 ms |
| 16,384 blocks, 1 MiB of keystream | 94,633,984 B | 83 to 86 ms |
| the same 1,310,720 quarter rounds with the lanes as parameters, no product | 0 B | 28 to 32 ms |
| `chacha-xor`, 1 KiB / 2 KiB | 179,480 / 375,320 B | 1 to 2 ms |
| `chacha-xor`, 64 KiB | 44,515,352 B | 87 to 90 ms |
| `chacha-xor`, 128 KiB | 156,139,544 B | 315 to 323 ms |
| `poly1305-mac`, 1 KiB / 2 KiB / 64 KiB | 11,024 / 21,776 / 688,400 B | 1 to 3 ms |
| `aead-seal`, 12 B AAD, 1 KiB / 2 KiB / 64 KiB | 200,008 / 409,672 / 45,406,792 B | 2 ms, 2 ms, 88 to 89 ms |

What the figures say:

- The block's 5,776 B and Poly1305's 168 B match the 2026-10-04 figures at
  `docs/arcs/parts/crypto-primitives-K20.md:53` and
  `docs/benchmarks/crypto-kernel-allocation.md:84-91`.
- The no-product form runs the same quarter rounds 2.6 to 3.1 times faster and
  allocates nothing, against the benchmark's 3.1 to 3.4 (`:103-112`). The
  baseline skips the feed-forward and the serialization, so the ratio is an
  upper estimate of what removing the cells saves.
- The stream path is quadratic in both measures. Doubling 64 KiB to 128 KiB
  multiplies bytes by 3.5 and time by 3.5 to 3.7. At 64 KiB the block function's share
  is about 5 ms of 88, so the per-byte cells and the accumulator copies are
  about 94 percent of the stream's time.
- The seal adds 891,440 B over the stream at 64 KiB: Poly1305's cells, 4,098
  blocks at 168 B, which is 688,464 B, and about three whole copies of the
  ciphertext.
- One ChaCha20 block allocates 5,776 B against the 4,096 B floor. The arena's
  cursor only advances (`docs/benchmarks/crypto-kernel-allocation.md:55`), so
  under today's emission the built pair cannot produce one block on a target at
  the floor, and a 1 KiB seal allocates 49 times the floor. The figure is the
  x64 emission's; the cells come from the source form returning products, which
  any backend without `emitted-speed/X1` to `X3` keeps.

## Eliminations

- **(b) fails the coverage direction and the floor.** Arc `:1210-1215` holds
  each built primitive to this arc's requirements, and (b) holds it to all of
  them but 5. With `:80` keeping the pair in use and `:628` putting every target
  at 4 KB or more, (b) leaves a kernel in use that cannot run one block at the
  floor. The goal predicate fails too: `docs/goals/own-web.md:46-47` asks that
  the configuration be *"derived from the target"*, and a kernel whose cost
  ignores the target's declaration has no configuration a target can derive.
- **(c) adds a bar the requirement does not state, and its remaining content
  is a remedy owned elsewhere.** Its extra clause splits in two. The copies
  inside a call that grow with the message (the MAC data at
  `lib/crypto/poly1305.chiral:202-206`, the appended tag at `:224`, the
  accumulator at `lib/crypto/chacha.chiral:182-190`) are already convicted under
  (a), since each adds bytes per added block. What is left is who allocates the
  one output buffer per message. That buffer is outside the inner loop by the
  requirement's own phrase, and its resident cost is the requirement's second
  clause, measured against the budget (arc `:140-141`). A caller-supplied
  buffer moves that allocation to the caller; it removes nothing unless the
  caller reuses one buffer across messages, and reuse is the reclaim discipline:
  regions reset at phase boundaries (`memory-discipline/M2`), a linear drop
  reused in place (`M3`), and destination-passing through the indexed buffer
  (`M4`, `M8`; `docs/arcs/memory-discipline-arc.md:101-103`, `:107`), with the
  indexed write ruled first at `records/author-calls.md:534`. A per-message zero
  as a reading of requirement 5 is a new bar, and a bar is the author's
  (`.planning/protocol/reconcile.md`, §Which calls it runs on). The output's
  form is `K57`'s and `K58`'s SPECs to take from `M4`.
- **(d) contradicts a ruling.** `records/author-calls.md:80` keeps the pair for
  a long first stretch, and arc `:1213-1214` records *"they solve different
  issues"*.
- **(e) changes no build and adds a construction.** Requirement 9 lists the
  guarantees a profile sets, and allocation is absent from the list (arc
  `:1159-1175`). Read as one, the canonical profile sets every minimum at its
  strictest (`:1173`, and `records/author-calls.md:605`, canonical is the most
  hardened), so the canonical kernel owes zero under (e) as under (a). A
  profile that lowers it needs a second, allocating form of one kernel kept
  beside the first, against `records/author-calls.md:639`'s *"small counts
  constructions"* reading, and the second form buys nothing the first lacks.
- **(f) contradicts the text.** "No allocation" is zero. A ceiling would be a
  number setting a bar, which is the author's, and nothing proposes one.

## The principles and the goals, option by option

- **P2, the type is the whole cost** (`PRINCIPLES.md:56-58`): *"If any category
  of code opts out of the type... One atom with no exemptions is what makes the
  effect typing total."* (b) makes the N1-built kernels a category exempt from
  the cost requirement. (a) and (c) exempt nothing. The parse example at
  `:71-74` is the case in miniature: `qround` is `->` and allocates a cell per
  call.
- **P3, space is a port** (`PRINCIPLES.md:87-90`): unbounded allocation affects
  the world *"by running"*. The stream's allocation grows with the square of
  the message, measured above. (b) leaves that on the membrane with no target.
- **P4, the safe path is the cheap path** (`PRINCIPLES.md:125-128`, honest limit
  `:134-137`): the governed half is writer-side ceremony. (a) costs the writer
  one gate row per kernel, the same under every option, as `K20`'s Q1 found.
  The runtime half the limit names is here measured, and the zero form is also
  the faster one by 2.6 to 3.1 times, so no option trades safety for speed.
- **P5, where proof runs out** (`PRINCIPLES.md:191-196`, honest limit
  `:200-203`): "do what you can, and name it", a lower rung only where finite
  resources force it. Nothing forces it here: the zero form is measured. The
  honest limit names compiler-introduced copies as what breaks zeroing on drop.
  Every `Q4` and `St` cell holds key-derived state, and the cursor never
  reclaims, so a block leaves about 90 unzeroed copies resident. (a) removes
  them at the source; (b) keeps them.
- **P1, express everything** (`PRINCIPLES.md:25-32`): no option hides a path;
  it does not separate them.
- **`:629`, precompute** (ruled today, provisional until fast crypto lands):
  a table known at build is the compiler's under a totality and secrecy
  judgement, a table known at run time is `K21`'s dial. Either is built before
  the loop, so the N-against-2N count cancels it, and (a) leaves room for every
  table `:629` admits.
- **`goals/own-web` condition 4** (`docs/goals/own-web.md:46-47`): the
  configuration derived from the target holds under (a) and (c) and fails
  under (b), as above.

## The inspiration test

- **libsodium's reference ChaCha20** (pin `SODIUMCHACHA20REF`, added
  2026-10-14, origin `raw`): `chacha20_encrypt_bytes` holds the sixteen working
  words and the sixteen input words as locals and one 64-byte `tmp` for a short
  tail (`SODIUMCHACHA20REF:84-89`), loops by advancing pointers into the
  caller's buffers (`:112`, `:217-219`), and wipes its context after
  (`:280-281`). Nothing is allocated per block or per message. What it bakes
  in: a caller-owned mutable output, aliasing allowed, since the keystream
  entry zeroes the caller's buffer and encrypts it in place (`:234-236`, `m`
  and `c` the same pointer). Chirality refuses
  unrestricted aliasing and carries the same shape as a linear buffer
  (`memory-discipline/M8`, `M9`). The per-block half transfers as (a). The
  caller's buffer is the form `M4` builds, which is why (c)'s remainder is the
  remedy's and not the requirement's.
- **RFC 8439's pseudocode** states values and leaves memory open: `encrypted_message +=
  block ^ key_stream` (`RFC8439:632-644`) is the concatenation `cx-blocks`
  transcribes. It sets no allocation shape and decides nothing here.
- HACL\* and Jasmin are pinned for other runs; no step here leans on them.

## What this does not decide

- **The output's form.** Whether the pair's entries return a fresh buffer or
  write into one the caller holds is `K57`'s and `K58`'s SPECs, from `M4`.
  `K58`'s Q21 reads (a) as moving its packet by requirement 5 and one gate row
  (`docs/arcs/parts/crypto-primitives-K58.md:557`), and that holds.
- **Per-message resident cost** under constant sealing at 4 KB, which the
  requirement's second clause measures against the budget, rests on the reclaim
  remedies (`M2`, `M3`, `M4`). `K20`'s gate states it; this note sets no number.
- **Who removes the cells**: `emitted-speed/X1` to `X3`, and the Bytes path
  `memory-discipline/M4` and `M8`, as `K20`'s Q4 found.
- **`K34`'s memory-hard buffer**: `K20`'s Q6 reading, one buffer before the
  loop, stands as offered and is `K34`'s.
- **Check instruments.** The law binds the form a target links (arc `:139`). No
  second form of the pair is built (`records/author-calls.md:707`, `:733`), so
  no kernel here has a check-only twin to place.
- **The type-level refusal**, Shape C of `K20`, waits on `E38`.

## Gates and residues

- `K20`'s gate pins today's exact figures with target 0 on the block, the
  stream, Poly1305, the AEAD and Shamir's split and join.
- `K56` to `K59` gain requirement 5 in their arc rows, a clerical edit outside
  this note.
- PRB-117 stands confirmed in its claim; its owner, a revisit of E220's SPEC,
  reads this note.
