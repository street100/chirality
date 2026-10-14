---
node: decision-chacha20-second-form
layer: decision
related: [crypto-primitives-arc, crypto-primitives-K57, crypto-primitives-K58, testing-floors, author-calls]
status: draft
updated: 2026-10-14
---

# Decision: no second form at ChaCha20 or at the RFC 8439 composition

Dissolves `records/author-calls.md:733` by the reconcile stage
(`.planning/protocol/reconcile.md`), on 2026-10-14. It stays `draft` until its
adversarial check runs, and the author keeps a veto in the next batch.

## The fork

Whether `crypto-primitives/K57` compares ChaCha20's word form with a second form
written from RFC 8439 §2.1 to §2.4, and whether `crypto-primitives/K58` compares
the AEAD composition with a second form written from §2.8.1
(`docs/arcs/parts/crypto-primitives-K58.md` §5 Q17).

- (a) Neither is built. Each mutant only a second form would convict takes a
  rank-2 fixed vector or a law in its own gate.
- (b) Both are built: K57 Shape B (`docs/arcs/parts/crypto-primitives-K57.md:275-281`)
  and K58 Shape B (`docs/arcs/parts/crypto-primitives-K58.md:480-491`).
- (c) Split: one built and the other not.
- (d) OpenSSL or libsodium run as a live comparator at test time, in place of a
  second form written here.
- (e) A second form restricted to the counter's high bits, the one region the
  measurement below finds the RFC rows leave open.

## The ground

The ruling at `records/author-calls.md:702` and `:707` names Keccak and Poly1305
and is cited on its words. This note derives from the same ground and does not
stretch the quote.

- `docs/definitions/testing-floors.md:115-124`, Rule 2: a differential earns its
  place only when the new form is much smaller than what it tests, and a 1:1.3
  form is *"a rewrite wearing a differential's clothes"* (`:124`).
- `:287`, the run-the-mutant rule: a row names a mutant that falsifies it, and
  the mutant is run.
- `:275-277` and `:322-370`, rank 2: a fixed reference outside both legs,
  admitted by the five clauses at `:356-370`.
- `docs/decisions/decision-self-verification.md:24-26`: the criterion on a second
  core is a different formulation, and three encodings of one rule set are worth
  nothing.

## The measurement

Run 2026-10-14 in session scratch (`reconcile-733/gen.sh`, `reconcile-733/mut.sh`).
`gen.sh` writes a probe that calls the live `lib/crypto/chacha.chiral` defs with
no copy. `mut.sh` copies `bin/`, `lib/` and `prog/` to a scratch root, applies one
literal edit per mutant to `chacha.chiral`, refused unless the needle matches once
and the file changes, and runs `bin/chirality run probe.chiral` under
`CHIRALITY_NO_CACHE=1` (`bin/chirality-resolve.sh:81`). Expected bytes come from
OpenSSL 3.0.20 run on the same inputs, checked against `RFC8439` at §2.3.2 and
against `SODIUMCHACHA20EXP:38`. The control is green on every row.

Rows: §2.1.1 on `qround`; §2.3.2; §2.4.2; A.1 #1 to #5; A.2 #1 to #3, run as their
keystream over a zero plaintext of the same length, which goes red exactly when
the RFC row does, since the ciphertext is the keystream xor the plaintext; the
inverse-quarter-round law on four samples; the four refusal rows (a 31-byte key,
an 11-byte nonce, a block at counter 2^32, a 65-byte stream at 2^32 − 1). Beside
them, rows a second form's samples would reach: the block at 2^32 − 1 by its
bytes, five samples at counters 300, 65536, 2^31, 0x9abcdef0 and 0xfffffff0 (a
640-byte stream), libsodium's 160-byte vector at counter 0xfeffffff, and the law
that each of the counter's 32 bits changes the block.

| mutant | edit | red at an RFC row | red elsewhere |
|---|---|---|---|
| n1 to n6 | K57's rotation, diagonal, C0, 8 and 12 rounds, feed-forward | every row | every sample |
| n7 | the counter bound off by one | none | the 64-byte row at 2^32 − 1, by length |
| n8 | the counter test dropped | none | the 2^32 block and the 65-byte refusal rows |
| n9, n10 | the key parse at 31 bytes, the nonce parse at 11 | none | the 31-byte key and 11-byte nonce refusal rows |
| c1 | the counter word cut to 16 bits at `block-init` (`:121`) | **none** | the 2^32 − 1 block by its bytes, the libsodium vector, the counter law, four samples |
| c2 | bit 31 of the counter word dropped (`:121`) | **none** | the same, less the 65536 sample |
| c4 | nonce word 2 read as 0 | A.1 #5, A.2 #2, A.2 #3 | every sample |
| c5 | the stream's counter step wrapped at 8 bits (`:187`) | **none** | the 65-byte refusal row, the libsodium vector, two samples |
| c8 | `add32` unmasked | every row | every sample |
| c3, c6, c7 | the mask at `:121` dropped; `cc-u32`'s full read narrowed; `sar` for `shr` | none | none: equivalent, since the refusal bounds the counter, the guarded read computes the same word, and every lane is non-negative |

K57's eleventh mutant, an entry taking a round count, is a load refusal under
the typed entry and no output a second form compares.

**Survivors of every RFC 8439 vector and K57's inverse law: c1 and c2**, the
counter word losing its high bits. c5 survives the vectors too and is red at
K57's 65-byte refusal row. K57's 64-byte row at 2^32 − 1 asserts a 64-byte
block, since no RFC row gives its bytes, so c1 and c2 also pass K57's gate as
designed (`docs/arcs/parts/crypto-primitives-K57.md:262`). Every other
output-changing mutant is red at an RFC row or a refusal row.

At the composition, `docs/arcs/parts/crypto-primitives-K58.md:197-245` measured
m1 to m14: each output-changing mutant is red at a vector or law row. m10 and
m12 to m14 survive with the module's own outputs, so a second form comparing
outputs convicts none of them; m10's read before the buffer is PRB-116's trap,
and m12 to m14 test lengths K57's types carry. The composition's long streams
run on K57's counter, which K57's gate holds.

## The principle test

- **P5** (`PRINCIPLES.md:149-214`). A second form is T1, N copies compared, and
  T1's catch at `:172` is that its writers must be independent as well as its
  copies, since one writer updating all N gets agreement that is all wrong. Shape B has this tree's writer on both sides, the case §0 of the
  self-verification note refuses. The published vectors and libsodium's vector
  are written by others, the independent writer T1 asks for. P5 removes (b) and
  (e) and keeps (a).
- **P2** (`PRINCIPLES.md:51`). n9, n10 and the round-count entry are type
  refusals under K57's typed entry, and m12 to m14 are lengths the type carries.
  A second form reaches none of them. P2 places those checks in the type and
  separates no option.
- **P4** (`PRINCIPLES.md:123`). The cheap path is the row. One 160-byte vector
  and one 32-iteration law cost a few lines of gate; Shape B costs about 110
  lines at K57 and about 55 to 70 at K58, each a body that can itself be wrong.
- **P1 and P3** say nothing about how a gate checks a pure function.

## The standing constraints

- Rule 2 (`docs/definitions/testing-floors.md:115-124`). K57's Shape B is about
  110 lines over a kernel of 138 (`lib/crypto/chacha.chiral:18-155`), about 1:1.25.
  K58's is about 55 to 70 lines over the composition's 55 to 70
  (`docs/arcs/parts/crypto-primitives-K58.md:483-484`, `:553`), about 1:1. Both
  score ✗. (b) is out, and (c) is out at either half, since each half scores ✗
  alone and neither half has a survivor the other lacks.
- Rank 2 (`:275-277`, `:356-370`). The libsodium vector is a fixed artifact
  outside both legs: pinned (clause 1), written by no build (clause 2), its digest
  in its `.meta` (clause 3), minted by libsodium's test at commit `fbd637d8` and
  matched by OpenSSL 3.0.20 on 2026-10-14 (clause 4), and 160 bytes (clause 5).
  The counter law needs no anchor.
- `records/author-calls.md:546` and `:547`: every gate is chirality, and every
  comparator ports. A live OpenSSL or libsodium leg is out, so (d) is out.
- (e) is a second form whose only reach is c1 and c2. The fixed vector and the
  law reach both at a few lines, so (e) fails Rule 2 by the same ratio at a
  smaller size, and its expected values are still this tree's.

## The inspiration test

- libsodium tests IETF ChaCha20 by fixed expected outputs, one of them at initial
  counter 0xfeffffff over 160 bytes, three blocks across the carry out of bit 24
  (`SODIUMCHACHA20:106-108`, `:125`; `SODIUMCHACHA20EXP:38`), and checks each
  shorter length against the full output (`SODIUMCHACHA20:129-134`). It keeps no
  second reference implementation in the test.
- Wycheproof tests the AEAD by 325 fixed vectors (`WYCHEPROOFCCP:2-4`) and runs no
  reference. Its longest message, measured, is about 513 bytes, so every vector
  sits at counters below 10 and none reaches the counter's high bits.
- HACL\* and EverCrypt check an implementation against a specification derived
  from the standard, by proof (`records/findings.md:1074`). The specification is
  a second form, and what it buys is the equivalence proof. This tree has no
  proof tier for a crypto kernel, and a second form run on samples without the
  proof keeps the same writer on both sides, so the precedent does not transfer.

## The verdict

`DISSOLVED` to (a). No second form at ChaCha20 or at the composition. The
survivors and their rows:

| survivor | row in K57's gate | mutant run red |
|---|---|---|
| c1, c2 | libsodium's vector: key `00..1f`, nonce `000000090000004a00000000`, counter 0xfeffffff, 160 bytes, expected `SODIUMCHACHA20EXP:38`, read through `K24`'s `pin-open` | both, measured |
| c1, c2 | the counter law: for j from 0 to 31, the block at counter 2^j differs from the block at counter 0 | both, measured |

The vector also convicts c5. The law convicts no high-bit permutation that keeps
counter 1; the vector convicts one that moves bit 24. K58's gate gains no row.

## What it leaves open

- Requirement 3 still asks for a differential beside the vectors
  (`docs/arcs/crypto-primitives-arc.md:107`). The arc's revisit records this note
  at `:110` beside CP-38's, and amends the cells at `:1222` and `:1223`.
- c1 and c2 enter K57's mutant list; its Q2 (`docs/arcs/parts/crypto-primitives-K57.md:315`)
  and packet (`:384`) read eleven today.
- Under `Bits 32` the mask at `:121` goes and a counter cut stays spellable, so
  the two rows hold after K57's revisit against K66.
- No FD row cites the three pins yet. A `research` run writes it.

## What it unblocks

K57's DESIGN audit, with Shape A chosen and Q7 closed, and K58's, with Q17
closed. Neither mint moves on this note beyond the two rows above.
