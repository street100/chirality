---
row: crypto-primitives/K57
arc: crypto-primitives
title: ChaCha20 as the stream cipher. **The problem it solves**: a keystream on a security assumption that shares nothing with Keccak, an ARX design of additions, XORs and fixed rotations with no key-dependent index or count (RFC8439:1442-1447), so a break of the permutation leaves it standing, and Grover leaves its 256-bit key standing (`.planning/CRYPTO-MODEL.md:47`). RFC8439:1409 states 256-bit security as a design goal and pins no margin for its 20 rounds (RFC8439:455); the best published attack on reduced rounds and the margin it leaves are `KP2`. The row holds the built cipher to this arc's requirements. **Requirement 2**: the key and nonce typed at 32 and 12 bytes in place of `Bytes` under a stated contract (`lib/crypto/chacha.chiral:3-9`), and no entry taking a round count, where `rounds` takes one today (`:76-80`) and `chacha-block` fixes ten double rounds (`:125-128`). **Requirement 3** in the form `K15`, `K16`, `K24` and `K38` fix at f[1600]: the word form against a form written from RFC 8439 §2.1 to §2.4, the quarter round's inverse as a law, the RFC vectors as declared data under `K24`, and mutants that must go red, one rotation changed, a diagonal round read as a column round, one constant word changed, and 8 or 12 rounds in place of 20. **Requirement 8**: its keystream under `K36`'s index (E214). Requirement 1 by `docs/translations/aead-chacha20-poly1305.md`; requirement 7's position is its design's to declare; `K54` reads it as constant time by form. Build ownership is unchanged: `N1` built it and keeps it
kind: tool
origin: bind
req: 1, 2, 3, 7, 8
status: blocked
needs-author: [Q1]
updated: 2026-10-04
---

# crypto-primitives/K57: ChaCha20 as the stream cipher, the built kernel held to the arc's requirements

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.
>
> The roster cell is quoted whole in the frontmatter `title`. The heading is
> shortened.

## 1. The obligation

- **The row:** the built ChaCha20 (`lib/crypto/chacha.chiral`) answers to a
  native gate of its own: RFC 8439's ChaCha20 rows as declared data, the quarter
  round's inverse as a law over the module's own defs, and a mutant set in which
  every mutant turns a row red. Its entry points take a key and a nonce of
  fixed length and a counter in range, refuse a keystream that would wrap the
  32-bit counter, and take no round count. Each other requirement the row names
  is routed to its owner, and this design measures what that leaves.
- **Serves:** requirement 3 of [[arcs/crypto-primitives-arc]]
  (`docs/arcs/crypto-primitives-arc.md:107`), *"Correctness is checked by laws
  and by a differential, beside the vectors."*, and requirement 2 (`:102`), whose
  amended observable reads *"no entry point takes a capacity, a rate, a suffix or
  a round count"*. Requirements 1 (`:98`), 7 (`:145`) and 8 (`:162`) are
  disposed in §5, since each has another owner.
- **Goal:** [[goals/own-web]], condition 4 (`docs/goals/own-web.md:46`).

## 2. What the tree holds

Measured 2026-10-04. The bank comes first: a feature that is one thing elsewhere
is here a sum of shards, each in its own home, usually mostly built.

- **Bank:** [[banks/verification]] (`docs/banks/INDEX.md:33`), the row being
  mostly a gate. K56 read the same shards (`docs/arcs/parts/crypto-primitives-K56.md:37-44`):
  the Python oracle is cut, so every expected byte is the RFC's, and Rule 2
  (`docs/definitions/testing-floors.md:115-127`) prices a differential by its
  ratio. No bank covers a stream cipher, and the kernel is one module that needs
  none. The export question in requirement 2 sits in [[banks/module]] as GAP-28
  (`records/lenses/gaps.md:383`).

**The kernel.**

| what exists | where | rung | reached by |
|---|---|---|---|
| 32-bit lanes in `I64`: `M32`, `add32`, `rotl32` | `lib/crypto/chacha.chiral:18-25` | IMPLEMENTED | every def below |
| `cc-at`, a guarded byte read returning 0 out of range | `:31-35` | IMPLEMENTED | `cx-run` `:148` alone |
| the quarter round, `qround` | `:50-56` | IMPLEMENTED | `dround` |
| one double round, four columns then four diagonals | `dround` `:59-72` | IMPLEMENTED | `rounds`; any importer |
| a double-round loop on a caller's count | `rounds` `:76-80` | IMPLEMENTED | `chacha-block` `:128` at 10; `tools/bench/crypto-kernel.sh:85`, `:99`, `:107` at 10, 1 and 10 |
| the constants `C0` to `C3` | `:83-86` | IMPLEMENTED | `block-init` |
| the initial state: key words by `unpack-u32`, the counter masked to 32 bits, nonce words by `unpack-u32` | `block-init` `:90-98` | IMPLEMENTED | `chacha-block` |
| feed-forward, serialization | `st-add` `:101-110`, `st-bytes` `:113-122` | IMPLEMENTED | `chacha-block` |
| the block function, ten double rounds fixed | `chacha-block` `:125-128` | IMPLEMENTED | `cx-blocks` `:157`; `pl-otk` `lib/crypto/poly1305.chiral:210` |
| the stream xor, one block per 64 bytes, counter `+ 1` per block | `cx-run` `:142-150`, `cx-blocks` `:153-158`, `chacha-xor` `:161-163` | IMPLEMENTED | `aead-seal` `poly1305.chiral:215`, `aead-open` `:244` |
| the key, nonce and counter contract, prose | `:3-9` | comment only | nothing checks it |

Importers of `crypto/chacha` in the tree: `lib/crypto/poly1305.chiral`,
`tools/test/crypto.sh` and `tools/bench/crypto-kernel.sh` (grep for
`crypto/chacha` under `lib/`, `prog/`, `tools/`). Every def is exported, since a
module cannot export a type and keep its constructors or hide a def (GAP-28,
`records/lenses/gaps.md:383`, `author: unreviewed`).

**The gate, phase 31** (`tools/test/run-tests.sh:367`, `tools/test/crypto.sh`, 403
lines of shell): G1, the §2.3.2 block, 64 bytes (`crypto.sh:278`); G2, the §2.4.2
cipher, 114 bytes over two blocks and a 50-byte tail (`:281`); M1, `rotl32` 16 to
17 in `qround`, built and run, both rows red (`:284-311`). No other ChaCha20 row
runs; G4 and G5 reach `chacha-xor` only through the AEAD's §2.8.2 row
(`crypto.sh:359-363`), which is `K58`'s. `grep -n 'A\.1\|A\.2' tools/test/*.sh`
returns nothing.

**The pin.** `.planning/sources/RFC8439.txt`: §2.1.1 the quarter-round vector
(`:302-317`); §2.2.1 a diagonal quarter round on a state (`:346-367`); §2.3.2 the
block (`:523`); §2.4.2 the cipher (`:647`); A.1 #1 to #5, block function vectors
with the end state and the keystream (`:1636-1771`); A.2 #1 to #3, encryption
(`:1799-1975`). The counter field bounds one key and nonce at 2^32 − 1 blocks,
274,877,906,880 bytes (`:1186-1188`), and P_MAX is that number (`:1212-1213`).

**Measured this run.** Probes under
`/root/.claude/hermes/cache/scratch/k57probe/`, each run by
`timeout 600 bin/chirality run <file>`, exit status read as the result.

*Vectors and laws on the built kernel.*

| probe | what | result |
|---|---|---|
| `a1.prog` | A.1 #1 to #5: all sixteen end-state words of each, read from the RFC's hex, against `chacha-block`'s words. Exit = Σ 2^(n−1) over matching vectors | **exit 31: all five match.** The kernel needs no fix for rows it never ran |
| `qinv.prog` | §2.1.1 on `qround`; the inverse written in the probe from `qround`'s steps reversed (about 10 lines), and the round trip on §2.1.1's words and three more samples (all zero, all ones, mixed); the round trip against a `qround` with rotation 16 read as 17 | **exit 15**: §2.1.1 matches, the round trip holds on all four samples, and the mutant breaks it |

*Mutants.* `mut2/m0.prog` inlines the kernel (`chacha.chiral:18-128` verbatim)
and counts how many of the first sixteen §2.3.2 keystream bytes match
(the serialized block, `RFC8439:574-576`; the end state's word 1 is `15593bd1`,
`RFC8439:569`). Each `mN` differs from `m0` by one edit, checked by `diff`.
Sixteen bytes convict each mutant below, since each changes the state before
twenty rounds diffuse it and scores 0 of 16. They would not convict a mutant
local to the feed-forward or the serialization of words 4 to 15; the gate's rows
read all 64 bytes.

| probe | edit | matches of 16 | verdict |
|---|---|---|---|
| m0 | none | **16** | control |
| m1 | `qround`'s first rotation 16 → 17 | 0 | red |
| m2 | `dround`'s second half reads columns `(a0 b0 c0 d0)` … in place of diagonals | 0 | red |
| m3 | `C0` + 1 | 0 | red |
| m4 | `rounds s0 4`, 8 rounds | 0 | red |
| m5 | `rounds s0 6`, 12 rounds | 0 | red |
| m6 | first two column quarter rounds swapped in order | **16** | **equivalent**: the four column quarter rounds touch disjoint words, so order does not change the state. Not a mutant |
| m7 | feed-forward dropped, `st-bytes (rounds s0 10)` | 0 | red. **Not in the cell's mutant set** |

*The contract at `:3-9`.*

| probe | what | exit | reading |
|---|---|---|---|
| p1 | a 4-byte key into `chacha-block` | 64 | a full block, no refusal |
| p11 | the 4-byte key against the same 4 bytes padded to 32 with zeros; the empty nonce against 12 zero bytes | 1 | the 4-byte key does **not** read as zero-padded; the empty nonce matched zeros on this run |
| p12 | one 4-byte key, two blocks, each beside a different 4-byte neighbour allocated in the same `let` | 0, three runs | **the two blocks differ**: the keystream depends on bytes past the key's end |
| p13 | p12 with the same neighbour twice | 1 | control: same neighbour, same block |
| p14 | p12 with a 32-byte key | 1 | control: a full-length key is independent of the neighbour |

**Established: a short key reads past its end.** `block-init` reads with
`unpack-u32` (`chacha.chiral:93-98`), which erases to `nb-unpack32`
(`lib/lowering/tal/erase.chiral:137`), four `ti-bget` with no bound check
(`lib/lowering/tal/bytes.chiral:225-236`). The header's *"Every bget goes through
cc-at … so a short buffer yields bytes of 0"* (`chacha.chiral:4-6`) holds for the
stream's message and keystream bytes (`:148`) and is false for the key and the
nonce. A short key or nonce turns adjacent heap bytes into key or nonce words,
so neighbouring memory flows into the keystream. p3's and p11's empty nonce
matching zeros is whatever lay past it on that run, not a guarantee.

*Requirement 2, the round count and the counter.*

| probe | what | exit | reading |
|---|---|---|---|
| p2 | an importer builds 6-round ChaCha twice, `rounds s 3` and `dround` chained three times | 1 | the two agree with each other and differ from `chacha-block`: reduced rounds are reachable both ways |
| p8 | an importer defines `(rounds s 4)` | 0 | loads and runs |
| p4 | `chacha-xor` at counter 2^32 − 1 over 128 bytes; the second block against `chacha-block` at counter 0 | 1 | **the counter wraps.** Block 2 is block 0, because `block-init` masks the counter (`:97`) and `cx-blocks` adds 1 with no bound (`:156`) |
| p5 | a key record made only by a parse of exactly 32 bytes, `cha-key-of`; a block under it | 64 | runs; the 31-byte parse returns `kr-len` |
| p6 | `Bytes` passed where `ChaKey` is required | 1 | `load: type mismatch` |
| p7, p10 | a counter refined to `[0, 2^32)` called with `n − 1` and with 2^32 | 1, 1 | `load: cannot prove refinement` |
| p9 | the refined counter called under a guard `−1 < c < 2^32` | 6 | accepted and runs |

Block 0 under a key and nonce is Poly1305's one-time key in the AEAD
(`pl-otk`, `lib/crypto/poly1305.chiral:209-210`). The AEAD's stream starts at
counter 1 (`:215`, `:244`), so it reaches the wrap only past 2^32 − 1 blocks,
which is P_MAX (`RFC8439:1212-1213`; 4,294,967,295 × 64 = 274,877,906,880).
`chacha-xor` itself takes any counter from any caller.

**The routes the row names, and their state.**

| route | owner | state |
|---|---|---|
| the pattern: a native gate in the element's own SPEC | E205 SPEC §4 (`docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:221-237`) | audited |
| the sibling that took that pattern for the other half of RFC 8439 | `K56` (`docs/arcs/parts/crypto-primitives-K56.md:255-266`) | designed, `status: blocked` on `records/author-calls.md:707` |
| the vectors read in place from the pin | `K24` Shape B, its Q9 handing RFC 8439's vectors to `K56` to `K58` (`docs/arcs/parts/crypto-primitives-K24.md:177`, `:193`) | `status: blocked` on `records/author-calls.md:700` |
| the native judge floor, raw `.chiral` plus `.port` | `E208`; `records/author-calls.md:698` | minted; ruled |
| new gates written in chirality | `records/author-calls.md:546` | ruled |
| a second form from the published definition | `K15` Shape A, held on `records/author-calls.md:702`; at Poly1305, `:707` | unreviewed |
| the keystream's key-and-context index | `E214` (`docs/elements/catalog.md:663`); `K36`'s cell names ChaCha20's keystream | minted, design |
| constant time | `K54` (`docs/arcs/crypto-primitives-arc.md:1205`), last in the arc by `records/author-calls.md:672` | open |
| a type that only its module can build, a def only its module can call | GAP-28 (`records/lenses/gaps.md:383`) | open, unreviewed |
| the carrier for one-time key material | `K55`, `status: blocked` on `records/author-calls.md:704` | designed |
| the counter-0 block as a one-time key, and the nonce's uniqueness | `K55`'s `otk-chacha0` calls `chacha-block` on `K30`'s token (`docs/arcs/parts/crypto-primitives-K55.md:233`; `docs/arcs/parts/crypto-primitives-K30.md:161-180`). This row's key and nonce types carry length only: the long-term key is reused across nonces and is not `K55`'s datum (`K55.md:22-26`), and uniqueness stays `K30`'s. `otk-chacha0` calls the typed entry once both land | designed, blocked |
| the AEAD, its P_MAX and its one-time key block | `K58` (`docs/arcs/crypto-primitives-arc.md:1223`) | open |
| phase 31's own rows, G1, G2 and M1 | `enforcement/N39` (`docs/arcs/enforcement-arc.md:593`), which keeps the phase | open |
| the translation | `docs/translations/aead-chacha20-poly1305.md`, `draft`, known-gaps UNRUN (`:22`) | owed by `K58` |
| `N1` stays post-quantum-scoped as built | `records/author-calls.md:80`, *"first we are going with poly for quite a bit"* | ruled |

**Prior art.** FD-104 (`records/findings.md:3796`) answers `KP2`: the best pinned
key-recovery attack on ChaCha256 reaches 7.5 of 20 rounds, at time 2^242.02 and
data 2^125.04 (CHACHAREBITP), and 7 rounds at 2^142.08; no pinned source reports
an attack or a distinguisher on 8 rounds. 12.5 rounds stand unattacked, and the
margin in rounds is FD-104's own subtraction (its §5), stated by no pin. The m4
and m5 mutants are the 8- and 12-round members FD-104 places just past and well
past the attacked depth. FD-49 (`records/findings.md:1074`) is the precedent for
an implementation checked against a form derived from the standard, by proof
(HACL\*, EverCrypt). K56's query for Project Wycheproof (`grep -ci wycheproof
records/findings.md` returns 0) covers ChaCha20 too: its edge-case sets are
**owed research, unpinned**. The published answer to a short key is refusal at
the type: RFC8439:1209 *"K_LEN (key length) is 32 octets."*

## 3. The delta

The kernel's words are not in the delta. It reproduces A.1 #1 to #5, five rows it
never ran, and §2.1.1. What is missing:

1. **Ten of the RFC's twelve ChaCha20 rows run nowhere.** §2.1.1, §2.2.1, A.1
   #1 to #5 and A.2 #1 to #3 are pinned and unread; phase 31 runs §2.3.2 and
   §2.4.2. Within A.1, #3 and #4 are the only rows with a nonzero key, one byte
   in word 7 and in word 0 (`RFC8439:1698`, `:1721`), and #5 the only one with a
   nonzero nonce, in word 2 (`:1757`).
2. **No law runs.** The quarter round's inverse is about ten lines over the
   module's own `add32` and `rotl32` and convicts the rotation mutant (`qinv`,
   §2). Every measured mutant is also convicted by §2.3.2, so the law adds reach
   only where no published number sits.
3. **The vectors and the mutant live in shell** (`crypto.sh:268-311`), and
   `records/author-calls.md:546` stops the shell tier from growing.
4. **The cell's mutant set misses one and its list is short of the RFC's
   structure.** The feed-forward dropped (m7) is a real mutant the cell does not
   name; m6, the column order swapped, is equivalent and is no mutant. The
   cell's four named mutants all go red on one §2.3.2 row.
5. **A short key or nonce reads past its end**, against the header's stated
   contract (`chacha.chiral:4-6`). This is a defect, not only an untyped
   contract: neighbouring memory reaches the keystream.
6. **The counter wraps.** `chacha-xor` at a caller's counter runs past 2^32 − 1
   into block 0, which under the AEAD's key and nonce is Poly1305's one-time
   key, and RFC8439:1430-1433 states what reused keystream loses.
7. **Requirement 2 is unmet and cannot be met by hiding one def.** `rounds`
   takes a count, `dround` chains to any count (p2), and every def is exported
   (GAP-28), so an importer builds 6, 8 or 12 rounds today (p2, p8).
8. **A second form from §2.1 to §2.4** would be about the size of the kernel
   (`:18-128`, about 110 lines), Rule 2's ✗ at near 1:1. It is the question
   `records/author-calls.md:702` and `:707` ask, and it is carried there.

Routed, not this row's delta: the keystream's index (`E214`), constant time
(`K54`), the translation and its known-gaps slot (`K58`), P_MAX at the AEAD
(`K58`), phase 31's rows (`enforcement/N39`), the position check (`K33`).

**Verdict:** a real delta: a gate (items 1 to 4) and three repairs at the entry
(items 5 to 7), with item 7's reach the author's (Q1) and item 8 held on `:702`
and `:707`.

## 4. The shapes

The tree settles where the gate lives: in the element's own SPEC, as E205's §4
does, native (`records/author-calls.md:546`, `:698`), and K56 took the same
form. It does not settle whether the entry repairs ride in this element, nor
whether requirement 2 is met while every def exports.

### Shape A: one element, the gate and the typed entry, the internals' export a named limit
- **Form:** two parts that constrain each other.
  1. **The entry.** `ChaKey` and `ChaNonce` records made by a length-checked parse
     of exactly 32 and 12 bytes (p5), and the block and stream entries taking
     them (p6 refuses `Bytes`). The counter refined to `[0, 2^32)` (p7, p9, p10).
     `chacha-xor` refuses when `ctr + ⌈len/64⌉ > 2^32`, returning a result sum as
     `aead-open` already does with `op-ok`, in place of wrapping. `chacha-block`
     unrolls its ten double rounds, or keeps `rounds` as an internal, and the
     entries take no count. `block-init` reads only from a key and nonce whose
     length is in their type, which closes item 5 at the entry.
  2. **The gate**, a native judge on `E208`'s floor. Vectors read in place
     through `K24`'s reader: §2.1.1, §2.2.1, §2.3.2, §2.4.2, A.1 #1 to #5, A.2
     #1 to #3. Laws over the module's own defs on declared samples: the quarter
     round's inverse round trip. Negative compile rows: a `Bytes` key, a
     counter of 2^32, an entry taking a round count. Refusal rows, run: a
     31-byte key and an 11-byte nonce each parse to the length failure; the
     stream at counter 2^32 − 1 over 65 bytes refuses, and over 64 bytes runs.
     Mutants, each with a row that convicts it: rotation 16 → 17 (§2.3.2, the
     inverse law); diagonal read as column (§2.3.2); `C0` + 1 (§2.3.2); 8
     rounds; 12 rounds; the feed-forward dropped (§2.3.2); the refusal's
     `⌈len/64⌉` read as `⌊len/64⌋` (the 65-byte refusal row); the key parse
     accepting 31 bytes; the nonce parse accepting 11 bytes. Removing the
     counter mask at `:97` is no mutant under this entry: the refined counter
     and the refusal keep every counter `block-init` sees below 2^32, so the
     mask computes nothing, the m6 case.
- **Costs:** `chacha.chiral`'s signatures change, and its three callers in
  `poly1305.chiral` (`:210`, `:215`, `:244`), the phase 31 fixture and the bench
  follow. One judge and its fixture. It waits on `E208` and on `K24`'s reader
  (`records/author-calls.md:700`). Under GAP-28 an importer can still build
  `(cha-key short)` by constructor and can still call `rounds` or `dround`: the
  entries are typed, and the internals are a named limit. A forged short key
  still reaches `block-init`'s unchecked read (PRB-115) unless that read also
  goes through `cc-at` (§5 Q6).
- **Forbids:** a short key, a counter out of range or a wrapping stream at the
  entry; a round count at the entry. It forbids nothing to an importer that
  reaches past the entry, which is what Q1 asks.

### Shape B: Shape A plus a second form written from RFC 8439 §2.1 to §2.4
- **Form:** A, plus ChaCha20 as the RFC states it, over a state of sixteen words
  in a different layout, compared with the kernel on declared samples.
- **Costs:** about the kernel's size again, Rule 2's ✗. On the eight measured
  mutants it convicts nothing §2.3.2 misses.
- **Forbids:** nothing new. Its reach is `records/author-calls.md:702`'s
  question at Keccak and `:707`'s at Poly1305, both unreviewed.

### Shape C: the gate alone now, the entry repairs wait on GAP-28
- **Form:** K56's shape exactly: the judge of A part 2 without its negative
  compile rows, the kernel unchanged. Items 5 to 7 wait on GAP-28 and on the
  carrier `K55`'s `:704` chooses.
- **Costs:** the over-read and the counter wrap stay live in the tree until
  GAP-28 lands, and GAP-28 is unreviewed with no row scheduled to close it.
- **Forbids:** an entry type that an importer can forge, which is the honest
  reading of what A buys before GAP-28.

### Shape D: no element; the rows join `enforcement/N39`'s port of phase 31
- **Form:** `N39` ports `crypto.sh` and gains the eight rows; the repairs go to
  `N1` as defects.
- **Costs:** a port absorbs a design (`docs/arcs/enforcement-arc.md:593`), the
  law and the mutant set have no owner, and requirement 2 has no row.
- **Forbids:** the E205 pattern that K56 and `K15`'s Q2 adopted
  (`docs/arcs/parts/crypto-primitives-K15.md:277`).

## 5. The call

- **Chosen:** Shape A, with B held on `records/author-calls.md:702` and `:707`,
  and the choice between A and C carried to the author as Q1. A over D for the
  reasons K56 gives (`docs/arcs/parts/crypto-primitives-K56.md:255-266`): the
  gate is the gap, a port should not absorb a design, and the E205 form stands.
  A over C because two of the three repairs are defects with measured effects,
  the over-read and the wrap, and the entry types that close them run today
  (p5, p6, p7, p9, p10). They need no carrier GAP-28 owes. What they cannot
  stop is an importer using a constructor or an internal directly, which is the
  question below.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Is requirement 2 met at ChaCha20 by typed entry points with the internals (`rounds`, `dround`, `block-init`, the key constructor) exported as a named limit until GAP-28, or does the requirement wait on GAP-28? | **NEEDS-AUTHOR** | requirement 2's observable (`docs/arcs/crypto-primitives-arc.md:102`) says *"no entry point"*, and GAP-28 (`records/lenses/gaps.md:383`, unreviewed) means every def is one. Verbatim below |
| 2 | The cell's mutant set | RESOLVED: the cell's four, plus the feed-forward dropped; under Shape A also the refusal's ceiling read as a floor, each parse accepting one byte short, and an entry taking a round count; the column-order swap and the counter mask removed excluded as equivalent | measured in §2; the mask is equivalent under the entry (§4 Shape A). Requirement 3 (`:107`) records a mutant no check convicts as a finding; m6 computes the same state, so it is not a mutant. Drift in the cell, below |
| 3 | Which vectors, and how they are read | RESOLVED: §2.1.1, §2.2.1, §2.3.2, §2.4.2, A.1 #1 to #5, A.2 #1 to #3, read in place from `RFC8439` | `K24` Shape B and Q9 (`docs/arcs/parts/crypto-primitives-K24.md:177`, `:193`); the reader waits on `records/author-calls.md:700`, cited and unanswered |
| 4 | The judge's floor and file kind | DEFERRED(`E208`) | raw `.chiral` plus `.port`, `records/author-calls.md:698`; mutants built by the front end as `crypto.sh:284-311` builds M1 |
| 5 | The counter wrap | RESOLVED: `chacha-xor` refuses `ctr + ⌈len/64⌉ > 2^32`, the counter is refined to `[0, 2^32)` | RFC8439:1186-1188 bounds a key and nonce at 2^32 − 1 blocks; RFC8439:1430-1433 states the loss on reuse. The blocks a call uses are `ctr` to `ctr + ⌈len/64⌉ − 1`, so the bound keeps the last below 2^32 and none returns to block 0. The refusal at the stream covers the AEAD: at counter 1 it admits 2^32 − 1 blocks, P_MAX (`RFC8439:1212-1213`) exactly, and refuses P_MAX + 1. `K58` states P_MAX as that instance and owns `poly1305.chiral:209-216`. The refinement admits counter 0, which `RFC8439` §2.4 allows, so a direct caller at counter 0 under the AEAD's key and nonce reproduces the one-time key block; keeping the AEAD's nonce single-use is `K30`'s, and the generator over it `K55`'s |
| 6 | The short-key read, `records/lenses/problems.md` PRB-115 | RESOLVED: closed at the entry by the length in the key and nonce types | RFC8439:1209 fixes K_LEN at 32; the header's own contract (`chacha.chiral:4-6`) promises no read past the buffer. Under GAP-28 an importer can still build a key record around 4 bytes by its constructor (§4 Shape A, Costs), so the types close the over-read at the parse and not at `block-init`. `block-init` reading through `cc-at` is the one-line repair that closes it for a forged record too, its keystream for a short key wrong by contract; whether Shape A carries it rides on Q1 |
| 7 | A second form from §2.1 to §2.4 (Shape B) | held on `records/author-calls.md:702` and `:707` | the same question at Keccak and Poly1305, both unreviewed; Rule 2 (`docs/definitions/testing-floors.md:115-127`) scores it ✗ at near 1:1, and this run measured no mutant only a second form would catch. Not re-asked |
| 8 | The keystream indexed by its key's binding (requirement 8) | DEFERRED(`E214`) | `K36`'s cell names ChaCha20's keystream; lowering at a concrete index waits on GAP-29 |
| 9 | Constant time | DEFERRED(`crypto-primitives/K54`) | RFC8439:1442-1447. The kernel's branches read public values only: `cc-at` on a buffer length (`:33-34`), `rounds` on its count (`:78`), the walk on a message length (`:144`, `:155`). `qround` has none. `K54` checks it by form when it lands, last in the arc by `records/author-calls.md:672` |
| 10 | Requirement 1, the translation | DEFERRED(`crypto-primitives/K58`) | one artifact covers the AEAD, and `K58`'s cell owes its known-gaps slot and TRANSLATE audit; the over-read and the wrap are that slot's first ChaCha20 entries |
| 11 | Requirement 7, the position | RESOLVED: per parcel, inside the AEAD | `.planning/REACH-MODEL.md:513`, `:519` place the AEAD per parcel, built. ChaCha20 makes no public-key call; the gate row showing it is `K33`'s. A standalone keystream site would be `records/author-calls.md:696`'s, unanswered |
| 12 | The margin | RESOLVED: no gate row; the number is FD-104's | a margin is not testable. FD-104 reaches 7.5 of 20 rounds and leaves 12.5 unattacked, its own subtraction; the gate convicts 8 and 12 rounds as wrong ciphers, not as weak ones |
| 13 | The one-time key block and whether a duplex squeeze may key Poly1305 | not this row's | `K58`; `records/author-calls.md:697`, cited and unanswered |
| 14 | Project Wycheproof's ChaCha20 edge cases | owed research, unpinned | §2 prior art |

**NEEDS-AUTHOR, Q1, verbatim:**

> **Can ChaCha20 count as taking no round count and a fixed-size key when its
> inner pieces stay callable from outside?** Requirement 2 says no entry point of
> a primitive takes a round count. This design gives ChaCha20's two entry points
> a 32-byte key type, a 12-byte nonce type and a counter that cannot wrap, and
> none of them takes a count. But a module here cannot hide a definition or keep
> a type's constructor to itself (GAP-28, unreviewed), so any importer can still
> call `rounds` or chain `dround` to build 6, 8 or 12 rounds, or build a key
> record around 4 bytes. Both were run this session. **Options.** (a) Count the
> requirement met at the entry points, and record the reachable internals as a
> named limit that closes when GAP-28 does; the two defects found this run, a
> short key reading past its end into neighbouring memory and the counter
> wrapping onto the block that keys Poly1305, are fixed now. (b) Hold the typed
> entry until GAP-28 lands, and build only the test gate now, as Poly1305's
> design did; both defects stay until then. (c) Rule GAP-28 first, since K55's
> key carrier (`records/author-calls.md:704`) waits on the same gap. **The
> session's lean:** (a), because the defects are live and their fix needs
> nothing GAP-28 owes.

**Drift, reported and not edited** (the arc file is outside this run's surface):

- `docs/arcs/crypto-primitives-arc.md:1222` lists four mutants and omits the
  feed-forward dropped (m7), which is a real mutant. A swapped column order is
  equivalent and should not join the list.
- The same cell and `K58`'s (`:1223`) do not name the counter wrap: `chacha-xor`
  accepts any counter and wraps to block 0, Poly1305's one-time key block.
  P_MAX in `K58` is the AEAD's instance of the stream's bound.
- `lib/crypto/chacha.chiral:4-6` states that every read goes through `cc-at`
  and a short buffer yields zeros. `block-init` reads through `unpack-u32` and
  a short key reads past its end. Recorded as `records/lenses/problems.md`
  PRB-115, with the counter wrap.
- The cell names *"the form `K15`, `K16`, `K24` and `K38` fix"*. `K16` and
  `K38` closed into E205, so the form is E205 SPEC §4, as K56 reports.

RESOLVED cites a settled doc. DEFERRED points at something that already exists.
NEEDS-AUTHOR sets `status: blocked` and earns a row in [[records/author-calls]].

## 6. The mint packet

Held until Q1 is answered. The packet below is Shape A's under Q1 (a). Under
(b) it drops the entry part, its three negative compile rows, its refusal rows
and its four mutants, and becomes K56's shape; under (c) it waits on the GAP-28
ruling.

- **Elements:** one. The typed entry and the gate constrain each other: four
  of the gate's mutants (the refusal's ceiling read as a floor, each parse one
  byte short, an entry taking a count) are convicted only by the entry's
  refusal and negative rows, and the entry's refusals are shown only by the
  gate. The kernel's words stay
  `native-protocol/N1`'s and are not re-minted.
- **Band:** `UNASSIGNED`. The arc holds no reserved block
  (`docs/arcs/crypto-primitives-arc.md:14`), so the mint takes the next free
  number tree-wide.
- **Catalog row:**
  `| E<NN> | **ChaCha20 held to requirements 2 and 3: entry points take a 32-byte key, a 12-byte nonce and a counter in [0, 2^32), refuse a stream that would wrap, and take no round count; a native judge reproduces RFC 8439's twelve ChaCha20 rows read in place, checks the quarter round's inverse, and turns red under every named mutant.** Rows: §2.1.1, §2.2.1, §2.3.2, §2.4.2, A.1 #1 to #5, A.2 #1 to #3. Mutants: rotation 16 to 17, diagonal read as column, C0 + 1, 8 rounds, 12 rounds, feed-forward dropped, the refusal's ceiling read as a floor, the key parse accepting 31 bytes, the nonce parse accepting 11, an entry taking a round count | tool | RFC 8439 §2.1 to §2.4, A.1, A.2 (RFC8439:268, :1636, :1799) | SPEC | Phase 31 runs two of the twelve rows. A short key reads past its end and the counter wraps onto Poly1305's key block, both measured, PRB-115. The internals stay exported under GAP-28, Q1. A second form waits on records/author-calls.md:702 and :707 | SH |`
- **Ledger row:**
  `| E<NN> | chacha20-gate | design | ChaCha20's typed entry and native gate: key, nonce and counter typed, the wrap refused, no round count at the entry; twelve RFC rows read in place, the inverse law, ten named mutants each with its convicting row; the index is E214's, constant time K54's, P_MAX K58's | E205, E208, E214, K24, K54, K58 | SH |`
- **Size:** the entry about 40 to 60 lines in `lib/crypto/chacha.chiral`
  (p5's record and parse are 5 lines, p9's refined counter 6, and the result
  sum and refusal in `cx-blocks` on `aead-open`'s `op-ok` model), three call
  sites in `lib/crypto/poly1305.chiral`, the phase 31 fixture and the bench.
  The judge about 250 to 350 lines, on K56's estimate for the same shape
  (`docs/arcs/parts/crypto-primitives-K56.md:345-351`); the probes here hold
  five vectors in 30 lines as literals, and read in place under `K24` the data
  costs nothing. Measured on nothing yet; the SPEC stage sizes it.
- **Waits on:** `E208`'s floor; `K24`'s reader (`records/author-calls.md:700`);
  Q1.
- **Owed outside this file:** the arc cell's drift (§5). Q1's row is
  `records/author-calls.md:708`, and the lens row for the short-key read and
  the wrap is `records/lenses/problems.md` PRB-115. None is written here, since
  this run's write surface is this artifact alone.
- **Related:** [[arcs/crypto-primitives-arc]],
  `docs/arcs/parts/crypto-primitives-K56.md`,
  `docs/arcs/parts/crypto-primitives-K24.md`,
  `docs/arcs/parts/crypto-primitives-K55.md`, [[banks/verification]],
  [[records/findings]] FD-104, FD-49.

Every `E#` named here is already minted. Where one is owed, this names a roster
row instead.
