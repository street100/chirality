---
row: crypto-primitives/K57
arc: crypto-primitives
title: ChaCha20 as the stream cipher. **The problem it solves**: a keystream on a security assumption that shares nothing with Keccak, an ARX design of additions, XORs and fixed rotations with no key-dependent index or count (RFC8439:1442-1447), so a break of the permutation leaves it standing, and Grover leaves its 256-bit key standing (`.planning/CRYPTO-MODEL.md:47`). RFC8439:1409 states 256-bit security as a design goal and pins no margin for its 20 rounds (RFC8439:455); the best published attack on reduced rounds and the margin it leaves are `KP2`. The row holds the built cipher to this arc's requirements. **Requirement 2**: the key and nonce typed at 32 and 12 bytes in place of `Bytes` under a stated contract (`lib/crypto/chacha.chiral:3-9`), and no entry taking a round count, where `rounds` takes one today (`:76-80`) and `chacha-block` fixes ten double rounds (`:125-128`). **Requirement 3** in the form `K15`, `K16`, `K24` and `K38` fix at f[1600]: the word form against a form written from RFC 8439 §2.1 to §2.4, the quarter round's inverse as a law, the RFC vectors as declared data under `K24`, and mutants that must go red, one rotation changed, a diagonal round read as a column round, one constant word changed, and 8 or 12 rounds in place of 20. **Requirement 8**: its keystream under `K36`'s index (E214). Requirement 1 by `docs/translations/aead-chacha20-poly1305.md`; requirement 7's position is its design's to declare; `K54` reads it as constant time by form. Build ownership is unchanged: `N1` built it and keeps it
kind: tool
origin: bind
req: 1, 2, 3, 7, 8
status: draft
needs-author: []
updated: 2026-11-22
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
  mostly a gate. K56 read the same shards (`docs/arcs/parts/crypto-primitives-K56.md:38-45`):
  the Python oracle is cut, so every expected byte is the RFC's, and Rule 2
  (`docs/definitions/testing-floors.md:115-127`) prices a differential by its
  ratio. No bank covers a stream cipher, and the kernel is one module that needs
  none. The export question in requirement 2 sits in [[banks/module]] as GAP-28
  (`records/lenses/gaps.md:383`).

**The kernel.**

| what exists | where | rung | reached by |
|---|---|---|---|
| 32-bit lanes in `I64`: `M32`, `add32`, `rotl32` | `lib/crypto/chacha.chiral:18-25` | IMPLEMENTED | every def below ⚑ *2026-11-22, CP-93: this table is the kernel as built, on masked `I64`. The design moves the lanes to `Bits 32` (§6 **The words at `Bits 32`**, CP-70), and `docs/arcs/parts/crypto-primitives-K66.md:235` (decision 2) admits width 32 with ChaCha20 as the consumer row that moves onto it* |
| `cc-at`, a guarded byte read returning 0 out of range | `:31-35` | IMPLEMENTED | `cx-run` `:148` alone |
| the quarter round, `qround` | `:50-56` | IMPLEMENTED | `dround` |
| one double round, four columns then four diagonals | `dround` `:59-72` | IMPLEMENTED | `rounds`; any importer |
| a double-round loop on a caller's count | `rounds` `:76-80` | IMPLEMENTED | `chacha-block` `:128` at 10; `tools/bench/crypto-kernel.sh:85`, `:99`, `:107` at 10, 1 and 10 |
| the constants `C0` to `C3` | `:83-86` | IMPLEMENTED | `block-init` |
| the initial state: key words by `unpack-u32`, the counter masked to 32 bits, nonce words by `unpack-u32` | `block-init` `:90-98` | IMPLEMENTED | `chacha-block` |
| feed-forward, serialization | `st-add` `:101-110`, `st-bytes` `:113-122` | IMPLEMENTED | `chacha-block` |
| the block function, ten double rounds fixed | `chacha-block` `:125-128` | IMPLEMENTED | `cx-blocks` `:157`; `pl-otk` `lib/crypto/poly1305.chiral:210` |
| the stream xor, one block per 64 bytes, counter `+ 1` per block | `cx-run` `:142-150`, `cx-blocks` `:153-158`, `chacha-xor` `:161-163` | IMPLEMENTED | `aead-seal` `poly1305.chiral:215`, `aead-open` `:244` |
| the key, nonce and counter contract, prose | `:3-9` | comment only | nothing checks it ⚑ *2026-10-14, re-measured after the PRB-115 fix (`2e20161`, under `records/author-calls.md:708` (a)). This table is the kernel of 2026-10-04. The contract is now checked at run time: `cc-args-ok` (`lib/crypto/chacha.chiral:56-59`) refuses a key not 32 bytes, a nonce not 12 and a counter outside [0, 2^32), and `chacha-block` (`:150-155`) returns the empty `cc-empty` (`:53`) in place of a block; `cx-blocks` (`:182-190`) turns one refused block into an empty stream; `block-init` (`:114-122`) reads key and nonce through `cc-u32` (`:43-50`), which reads no byte past a short buffer, and still masks the counter (`:121`). The other defs moved: the lanes `:22-29`, `cc-at` `:35-39`, `qround` `:74-80`, `dround` `:83-96`, `rounds` `:100-104` (`chacha-block` calls it at 10, `:154`), `C0` to `C3` `:107-110`, `st-add` `:125-134`, `st-bytes` `:137-146`, `cx-run` `:168-176`, `chacha-xor` `:195-197`. The callers in `lib/crypto/poly1305.chiral` are `pl-otk` `:210`, `aead-seal` `:222` and `aead-open` `:255`, each seal and open first refusing on `cc-args-ok` (`:219`, `:247`). Every def is still exported* |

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
matching zeros is whatever lay past it on that run, not a guarantee. ⚑ *2026-10-14: fixed at `2e20161`. `block-init` reads through `cc-u32` (`chacha.chiral:43-50`, `:117-122`), and `chacha-block` refuses a short key or nonce (`:56-59`, `:150-155`); `records/lenses/problems.md:1616` reads `FIXED`.*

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
`chacha-xor` itself takes any counter from any caller. ⚑ *2026-10-14: fixed at `2e20161`. A block whose counter is past 2^32 − 1 is refused (`chacha.chiral:59`), and one refused block empties the stream (`:186-189`), so the stream never reaches block 0 again. Block 0 stays load-bearing: E246 lets the MAC take the `s-chacha0` class alone (`docs/arcs/parts/crypto-primitives-K55.md:245`), and the one Poly1305 key the tree makes is ChaCha20's counter-0 block (`docs/decisions/decision-poly1305-key-generator.md:35-36`).*

**The routes the row names, and their state.**

| route | owner | state |
|---|---|---|
| the pattern: a native gate in the element's own SPEC | E205 SPEC §4 (`docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:221-237`) | audited |
| the sibling that took that pattern for the other half of RFC 8439 | `K56` (`docs/arcs/parts/crypto-primitives-K56.md:275-286`) | designed, `status: blocked` on `records/author-calls.md:707` |
| the vectors read in place from the pin | `K24` Shape B, its Q9 handing RFC 8439's vectors to `K56` to `K58` (`docs/arcs/parts/crypto-primitives-K24.md:155-171`, its call `:197`, Q9 `:213`) | `status: blocked` on `records/author-calls.md:700` ⚑ *2026-10-14: `:700` dissolved; K24 waits on `Bits 32`, since `:734` dissolved to (b) types its SHA-256's words at their width (`docs/decisions/decision-instrument-word-width.md:38-40`)* ⚑ *2026-10-15, DESIGN audit: `K24` is minted as E248 (`docs/elements/catalog.md:679`), its SPEC audited; `pin-open` is its step 4 (`docs/elements/specs/E248-pin-reader-sha-256-that-SPEC.md:211`), and "`K24`'s reader" below reads as E248's* |
| the native judge floor, raw `.chiral` plus `.port` | `E208`; `records/author-calls.md:698` | minted; ruled |
| new gates written in chirality | `records/author-calls.md:546` | ruled |
| a second form from the published definition | `K15` Shape A, held on `records/author-calls.md:702`; at Poly1305, `:707` | unreviewed ⚑ *2026-10-14: `:702` and `:707` ruled 2026-10-06, dropping the Keccak and Poly1305 second forms; ChaCha20's, and the RFC 8439 composition's, is `records/author-calls.md:733`, `unreviewed`* ⚑ *2026-10-15: `:733` dissolved 2026-10-14 to (a), `docs/decisions/decision-chacha20-second-form.md`, settled with the author's veto open: no second form at ChaCha20 or at the composition, each survivor a row in its own gate* |
| the keystream's key-and-context index | `E214` (`docs/elements/catalog.md:663`); `K36`'s cell names ChaCha20's keystream | minted, design |
| constant time | `K54` (`docs/arcs/crypto-primitives-arc.md:1205`), last in the arc by `records/author-calls.md:672` | open |
| a type that only its module can build, a def only its module can call | GAP-28 (`records/lenses/gaps.md:383`) | open, unreviewed ⚑ *2026-10-14: rostered by `:708` as `enforcement/N54` (`docs/arcs/enforcement-arc.md:608`), open, after `N53`* |
| the carrier for one-time key material | `K55`, `status: blocked` on `records/author-calls.md:704` | designed ⚑ *2026-10-14: `:704` ruled (B); `K55` minted as E246 (`docs/elements/catalog.md:677`)* |
| the counter-0 block as a one-time key, and the nonce's uniqueness | `K55`'s `otk-chacha0` calls `chacha-block` on `K30`'s token (`docs/arcs/parts/crypto-primitives-K55.md:233`; `docs/arcs/parts/crypto-primitives-K30.md:161-180`). This row's key and nonce types carry length only: the long-term key is reused across nonces and is not `K55`'s datum (`K55.md:22-26`), and uniqueness stays `K30`'s. `otk-chacha0` calls the typed entry once both land | designed, blocked ⚑ *2026-10-14: E246, minted; `otk-chacha0` makes the `s-chacha0` class the MAC alone takes (`K55.md:233`, `:245`)* ⚑ *2026-11-22, CP-93: "uniqueness stays `K30`'s" covers the nonce and left the counter-0 path with no owner (CP-85, FLAG K55-F1). The session key reaching counter 0 outside `otk-chacha0` and `otk-chacha0-open` is a reach property of this row's entry, held here: the entries' counter has no value 0, and the block at counter 0 is one def kept to named importers (§8)* |
| the AEAD, its P_MAX and its one-time key block | `K58` (`docs/arcs/crypto-primitives-arc.md:1223`) | open ⚑ *2026-10-14: designed; `records/author-calls.md:714` ruled (a), so `K58` rewires `aead-seal` and `aead-open` onto E246's record and this row's types* |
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
the type: RFC8439:1210 *"K_LEN (key length) is 32 octets."*

## 3. The delta

The kernel's words are not in the delta. ⚑ *2026-10-14: they are, at their width. `records/author-calls.md:626` puts width in the type through the `Bits n` family, now E245 (`docs/elements/catalog.md:676`), and the kernel holds its 32-bit words in masked `I64` (`lib/crypto/chacha.chiral:24`, `:29`, `:59`, `:121`), where a missed mask is a width fault no type sees. E245 admits a width "with the consumer row that moves onto it" (`docs/arcs/parts/crypto-primitives-K66.md:235`), and `docs/decisions/decision-instrument-word-width.md:265-269` leaves ChaCha20's move to a revisit of this row against K66. So the words are owed at `Bits 32` through E245: the lanes, `qround`, the state, the constants, `block-init`'s word reads and the counter. That waits on width 32 being admitted and on the family's lowering below 64, `crypto-primitives/K71`, in design. Which element carries the move, and what it does to the packet's size, mutants and dependencies, is that revisit's; this one's trigger is `:708`.* ⚑ *2026-10-15: placed by the revisit against E245, E247 and E250 (CP-70); the move rides in this element, §6 **The words at `Bits 32`**.* It reproduces A.1 #1 to #5, five rows it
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
   contract: neighbouring memory reaches the keystream. ⚑ *2026-10-14: fixed at run time by `2e20161` (§2's contract row). What stays in the delta is the type: a key and a nonce whose length the signature carries, Shape A part 1.*
6. **The counter wraps.** `chacha-xor` at a caller's counter runs past 2^32 − 1
   into block 0, which under the AEAD's key and nonce is Poly1305's one-time
   key, and RFC8439:1430-1433 states what reused keystream loses. ⚑ *2026-10-14: fixed at run time by `2e20161`, a refused block emptying the stream (`chacha.chiral:182-190`). What stays is the typed counter and a refusal the caller cases on in place of an empty `Bytes` it must compare by length (`:192-194`).*
7. **Requirement 2 is unmet and cannot be met by hiding one def.** `rounds`
   takes a count, `dround` chains to any count (p2), and every def is exported
   (GAP-28), so an importer builds 6, 8 or 12 rounds today (p2, p8). ⚑ *2026-10-14: `records/author-calls.md:708` ruled (a). Requirement 2 counts met at the typed entries, and the reachable internals are a named limit that closes when GAP-28 lands as `enforcement/N54`.*
8. **A second form from §2.1 to §2.4** would be about the size of the kernel
   (`:18-128`, about 110 lines), Rule 2's ✗ at near 1:1. It is the question
   `records/author-calls.md:702` and `:707` ask, and it is carried there. ⚑ *2026-10-14: both ruled 2026-10-06 for Keccak and Poly1305 alone. ChaCha20's is `records/author-calls.md:733`, `unreviewed`, §5 Q7.* ⚑ *2026-10-15: `:733` dissolved to (a) (`docs/decisions/decision-chacha20-second-form.md`), so no second form is built. The note measured four mutants that survive every RFC row and the inverse law, each the counter word wrong above bit 5, and gives them three rows in the gate (§4 Shape A part 2).*

Routed, not this row's delta: the keystream's index (`E214`), constant time
(`K54`), the translation and its known-gaps slot (`K58`), P_MAX at the AEAD
(`K58`), phase 31's rows (`enforcement/N39`), the position check (`K33`).

**Verdict:** a real delta: a gate (items 1 to 4) and three repairs at the entry
(items 5 to 7), with item 7's reach the author's (Q1) and item 8 held on `:702`
and `:707`. ⚑ *2026-10-14: Q1 ruled (a) at `:708`; items 5 and 6 are fixed at run time and remain as types; item 8 is on `:733`; the words at `Bits 32` join the delta (the ⚑ above item 1).* ⚑ *2026-10-15: item 8 closed by `:733`'s dissolution to (a); the counter word above bit 5 joins item 1's gap, three rows beyond the RFC's.*

## 4. The shapes

The tree settles where the gate lives: in the element's own SPEC, as E205's §4
does, native (`records/author-calls.md:546`, `:698`), and K56 took the same
form. It does not settle whether the entry repairs ride in this element, nor
whether requirement 2 is met while every def exports.

### Shape A: one element, the gate and the typed entry, the internals' export a named limit
- **Form:** two parts that constrain each other.
  1. **The entry.** `ChaKey` and `ChaNonce` records made by a length-checked parse
     of exactly 32 and 12 bytes (p5), and the block and stream entries taking
     them (p6 refuses `Bytes`). The counter refined to `[0, 2^32)` (p7, p9, p10). ⚑ *2026-11-22, CP-93: at the entries the counter is refined to `[1, 2^32)`, and the block at counter 0 is `cha-block0`, kept to named importers (§8).*
     `chacha-xor` refuses when `ctr + ⌈len/64⌉ > 2^32`, returning a result sum as
     `aead-open` already does with `op-ok`, in place of wrapping. `chacha-block`
     unrolls its ten double rounds, or keeps `rounds` as an internal, and the
     entries take no count. `block-init` reads only from a key and nonce whose
     length is in their type, which closes item 5 at the entry. ⚑ *2026-10-14: the PRB-115 fix (`2e20161`) built these checks at run time, `cc-args-ok` (`chacha.chiral:56-59`) with an empty `Bytes` as the refusal (`:150-155`, `:182-190`). This part types them: the parse and the refined counter replace the run-time length and range test at the entries, and the result sum replaces the empty value, which `K58`'s seal and open read by length today (`lib/crypto/poly1305.chiral:223`, `:256`). The stream's refusal is built per block, a counter past 2^32 − 1 refused (`chacha.chiral:59`); it admits the same calls as `ctr + ⌈len/64⌉ ≤ 2^32`, and the SPEC picks which form the typed entry keeps.* ⚑ *2026-10-15: `block-init` reads the key's eight words and the nonce's three by `load-le 32` (E250), each guarded, a word leaving its buffer ending through `E176`'s fail routine; `cc-u32` (`chacha.chiral:43-50`) and its zero fallback go (§6 **The words at `Bits 32`**).*
  2. **The gate**, a native judge on `E208`'s floor. Vectors read in place
     through `K24`'s reader: §2.1.1, §2.2.1, §2.3.2, §2.4.2, A.1 #1 to #5, A.2
     #1 to #3. Laws over the module's own defs on declared samples: the quarter
     round's inverse round trip. Negative compile rows: a `Bytes` key, a
     counter of 2^32, an entry taking a round count. Refusal rows, run: a
     31-byte key and an 11-byte nonce each parse to the length failure; the
     stream at counter 2^32 − 1 over 65 bytes refuses, and over 64 bytes runs.
     Mutants, each with a row that convicts it: rotation 16 → 17 (§2.3.2, the
     inverse law); diagonal read as column (§2.3.2); `C0` + 1 (§2.3.2); 8
     rounds (§2.3.2); 12 rounds (§2.3.2); the feed-forward dropped (§2.3.2); the refusal's
     `⌈len/64⌉` read as `⌊len/64⌋` (the 65-byte refusal row); the key parse
     accepting 31 bytes (the 31-byte row); the nonce parse accepting 11 bytes (the 11-byte row); an entry taking a round count (its negative compile row). Removing the
     counter mask at `:97` is no mutant under this entry: the refined counter
     and the refusal keep every counter `block-init` sees below 2^32, so the
     mask computes nothing, the m6 case. ⚑ *2026-10-14. **The form** is E205 SPEC §3's opening (`docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:130-136`): a shell front end builds a fixture over the module and each mutant over a scratch `lib/` with one `edit`, and the judge is a raw entry module importing `evidence/gate-judge` and `evidence/expect` and never `crypto/chacha`, each mutant row pinning its whole red set (`prog/gate-shamir.chiral:641`, `:649`). **Samples** for the law are constants in the fixture, so the inverse row waits on no pin. **The pin rows**, all twelve vectors, read through `K24`'s `pin-open` under `pv-fixed` and wait on `K24`, which waits on `Bits 32` (`records/author-calls.md:734`). **The inverse** is test-side, since the judge imports no crypto module; `records/author-calls.md:674` places the permutation's five inverses in a `lib/evidence/` module, `crypto-primitives/K72`, and names no ChaCha20 step, so where the inverse quarter round lives is open. **Against the built per-block refusal** the ceiling-as-floor mutant reads as its bound off by one, `(<=i ctr M32)` read as `(<i ctr M32)`, convicted by the 64-byte row at counter 2^32 − 1, and the counter test dropped from `cc-args-ok`, convicted by the 65-byte row; the mask, now `:121`, stays no mutant.* ⚑ *2026-10-15, at `Bits 32`: the counter enters the state by `(trunc 32 (i64->bits ctr))` and no mask exists; a `trunc` removed does not load, since an `I64` or `Bits 64` value in a `Bits 32` field is a type mismatch. M1's needle reads `(rotl (bxor d a1) 16)`. The list under the type is §6's.* ⚑ *2026-10-15, under `records/author-calls.md:733` dissolved (`docs/decisions/decision-chacha20-second-form.md`, §The verdict). The RFC rows run at counters 0, 1, 2 and 42 alone, so the counter word is open above bit 5, and this list's mutants all pass a gate whose 64-byte row at 2^32 − 1 asserts a length. **Three rows join:** libsodium's fixed vector, key `00..1f`, nonce `000000090000004a00000000`, counter 0xfeffffff, 160 bytes, expected `SODIUMCHACHA20EXP:38` (`SODIUMCHACHA20:106-108`), read through `K24`'s `pin-open` under `pv-fixed`, which carries rank 2's clause 3 (`docs/definitions/testing-floors.md:361-364`); the counter law, for j from 0 to 31 the block at counter 2^j differs from the block at counter 0, needing no anchor; and five blocks minted by OpenSSL 3.0.20 on 2026-10-14 at the same key and nonce, counters 0xAAAAAAAA, 0xCCCCCCCC, 0xF0F0F0F0, 0xFF00FF00 and 0xFFFF0000, read the same way; clause 4, the oracle and date, is recorded, and the row is rank 2 once clause 1, a committed pin, and clause 3, its digest at the `pv-fixed` row, hold. **Mutants join, each run red in the note:** the counter word cut to 16 bits at `block-init` (c1: the vector, the law, the five blocks); bit 31 of the counter word dropped (c2: the same); counter bits 6 and 7 swapped (x2: the five blocks, at 0xAAAAAAAA; green at the vector and the law); the stream's counter step wrapped at 8 bits, `cx-blocks`' `(+ ctr 1)` (c5: the 65-byte refusal row and the vector). The counter word sign-extended from bit 31 (x3) is red at the vector and the five blocks on masked `I64`, and is **equivalent under `Bits 32`**: the counter enters by `(trunc 32 (i64->bits ctr))`, `trunc` is `mov eax, eax` and keeps bits 0 to 31 (`docs/arcs/parts/crypto-primitives-K71.md:347`), and a sign extension from bit 31 changes bits 32 to 63 alone, so the state is the same at every counter, the m6 case. c1, c2, x2 and c5 are edits on the `I64` side of the `trunc` and stay spellable.* ⚑ *2026-10-15, DESIGN audit: **one refusal row and one mutant join.** The row: a key record built by its constructor around 4 bytes, and a nonce record around 11, the limit `records/author-calls.md:708` (a) names until `enforcement/N54`, each applied to `block-init` directly, which the same limit exports, so a run-time length test the SPEC may keep at `chacha-block` does not stand in front of it, end through `E176`'s routine at the first word past the buffer, the status and line read from `E176`'s SPEC as E250's gate reads them (`docs/elements/specs/E250-byte-order-at-every-load-SPEC.md:318`). Today the same call returns a block over zero-filled words: on the tracked binary a 4-byte key at `block-init` gives the block of that key padded with 28 zero bytes, and differs from it padded with the nonce's bytes. The mutant: `block-init`'s eleven reads kept through `cc-u32`'s zero fill, each word entering by `trunc`, which every vector, law and parse row passes and this row alone convicts. When `N54` hides the constructors the row becomes a negative compile row, the constructor applied outside the module. Sixteen mutants.*
- **Costs:** `chacha.chiral`'s signatures change, and the phase 31 fixture and the bench (`tools/bench/crypto-kernel.sh:85`, `:99`, `:107`) follow.
  The AEAD's signatures in `poly1305.chiral` at `:217` and `:245`, and its move onto E246's record and this row's types, are `crypto-primitives/K58`'s edit by `records/author-calls.md:714` (a), landing after this element and E246. This element's commit keeps the AEAD loading: `pl-otk` (`:209-210`) takes the two records, and `aead-seal` (`:217-225`) and `aead-open` (`:245-259`) keep their `Bytes` types, parse the key and nonce where `cc-args-ok` stood and read `cx-ok` and `cx-wrap` where they compared lengths, each refusal returning what it returns today, about 20 lines. `K58`'s part 5 rewrites those lines as it rewrites today's `cc-args-ok` tests. ⚑ *2026-10-15: this read "The three chacha calls in `poly1305.chiral`, now `pl-otk` `:210`, `aead-seal` `:222` and `aead-open` `:255`, with the signatures at `:217` and `:245`, are `crypto-primitives/K58`'s edit … and are no cost here". Measured by E253's SPEC §2 R1: the order `:714` fixes lands this element first, and a retyped entry with its callers unedited leaves `crypto/poly1305` unloadable and phase 31's G3 to G6 red (CP-76).* ⚑ *2026-10-14: this read "its three callers in `poly1305.chiral` (`:210`, `:215`, `:244`) … follow".*
  One judge and its fixture. Its pin rows wait on `K24`'s reader, which waits on `Bits 32` (`records/author-calls.md:734`); `E208`'s floor is built (`docs/elements/catalog.md:657`). ⚑ *2026-10-14: this read "It waits on `E208` and on `K24`'s reader (`records/author-calls.md:700`)".*
  Until GAP-28 lands as `enforcement/N54`, an importer can still build
  `(cha-key short)` by constructor and can still call `rounds` or `dround`: the
  entries are typed, and the internals are a named limit, as `records/author-calls.md:708` (a) rules. A forged short key
  no longer reaches an unchecked read: `block-init` reads through `cc-u32` (`chacha.chiral:43-50`), and its keystream for a short key is wrong by contract and reads nothing past the buffer. ⚑ *2026-10-14: this read "A forged short key still reaches `block-init`'s unchecked read (PRB-115) unless that read also
  goes through `cc-at` (§5 Q6)"; `2e20161` made that repair.* ⚑ *2026-10-15: under E250 a forged short key's first word past its end ends the program through `E176`'s fail routine, the bounds class, where `cc-u32` gave a keystream over zero-filled words; `cc-u32` goes (§6).*
- **Forbids:** a short key, a counter out of range or a wrapping stream at the
  entry; a round count at the entry. It forbids nothing to an importer that
  reaches past the entry, which is what Q1 asks. ⚑ *2026-10-14: `records/author-calls.md:708` ruled (a), so this is the named limit and the shape stands.*

### Shape B: Shape A plus a second form written from RFC 8439 §2.1 to §2.4
- **Form:** A, plus ChaCha20 as the RFC states it, over a state of sixteen words
  in a different layout, compared with the kernel on declared samples.
- **Costs:** about the kernel's size again, Rule 2's ✗. On the eight measured
  mutants it convicts nothing §2.3.2 misses.
- **Forbids:** nothing new. Its reach is `records/author-calls.md:702`'s
  question at Keccak and `:707`'s at Poly1305, both unreviewed. ⚑ *2026-10-14: both ruled 2026-10-06, naming Keccak and Poly1305 alone; ChaCha20's is `records/author-calls.md:733`, `unreviewed`. Under its (a) this shape is eliminated, and each mutant only a second form would convict takes a rank-2 vector or a law in A's gate; §2 measured none (m1 to m5 and m7 red on §2.3.2, m6 equivalent), so A's gate gains no row. Under its (b) this shape is chosen in A's place, the second form about the kernel's size compared with the kernel on the fixture's samples.* ⚑ *2026-10-15: eliminated. `:733` dissolved to (a) (`docs/decisions/decision-chacha20-second-form.md`), by Rule 2 at about 1:1.25 and by `docs/decisions/decision-self-verification.md:24-26`: a comparison on declared samples convicts nothing a fixed vector minted at the same inputs misses. "§2 measured none" held for §2's eight; the note's run found four counter-word survivors, and A's gate gains three rows for them (part 2).*

### Shape C: the gate alone now, the entry repairs wait on GAP-28
- **Form:** K56's shape exactly: the judge of A part 2 without its negative
  compile rows, the kernel unchanged. Items 5 to 7 wait on GAP-28 and on the
  carrier `K55`'s `:704` chooses.
- **Costs:** the over-read and the counter wrap stay live in the tree until
  GAP-28 lands, and GAP-28 is unreviewed with no row scheduled to close it.
- **Forbids:** an entry type that an importer can forge, which is the honest
  reading of what A buys before GAP-28. ⚑ *2026-10-14: eliminated by `records/author-calls.md:708` (a), whose fix of PRB-115 took the defects out of the tree without GAP-28.*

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
  reasons K56 gives (`docs/arcs/parts/crypto-primitives-K56.md:275-286`): the
  gate is the gap, a port should not absorb a design, and the E205 form stands.
  A over C because two of the three repairs are defects with measured effects,
  the over-read and the wrap, and the entry types that close them run today
  (p5, p6, p7, p9, p10). They need no carrier GAP-28 owes. What they cannot
  stop is an importer using a constructor or an internal directly, which is the
  question below. ⚑ *2026-10-14: Q1 ruled (a) at `records/author-calls.md:708`, so A stands over C. B is held on `:733`, `unreviewed`, since `:702` and `:707` were ruled for Keccak and Poly1305 alone (Q7).* ⚑ *2026-10-15: `:733` dissolved to (a); Shape A is chosen and B eliminated (Q7).*

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Is requirement 2 met at ChaCha20 by typed entry points with the internals (`rounds`, `dround`, `block-init`, the key constructor) exported as a named limit until GAP-28, or does the requirement wait on GAP-28? | **RESOLVED by `records/author-calls.md:708`, ruled 2026-10-06, option (a)**: requirement 2 counts met at the typed entries; the callable internals are a named limit that closes when GAP-28 lands, rostered as `enforcement/N54`; PRB-115 fixed now, `2e20161` | requirement 2's observable (`docs/arcs/crypto-primitives-arc.md:102`) says *"no entry point"*, and GAP-28 (`records/lenses/gaps.md:383`) means every def is one until `N54`. ⚑ *2026-10-14: read **NEEDS-AUTHOR**, "Verbatim below"* |
| 2 | The cell's mutant set | RESOLVED: the cell's four, plus the feed-forward dropped; under Shape A also the refusal's ceiling read as a floor, each parse accepting one byte short, and an entry taking a round count; the column-order swap and the counter mask removed excluded as equivalent | measured in §2; the mask is equivalent under the entry (§4 Shape A). Requirement 3 (`:107`) records a mutant no check convicts as a finding; m6 computes the same state, so it is not a mutant. Drift in the cell, below. ⚑ *2026-10-14: against the run-time refusal `2e20161` built, the ceiling-as-floor mutant reads as the counter bound off by one, and the counter test dropped joins it (§4 Shape A part 2)* ⚑ *2026-10-15, at `Bits 32` (§6): no mutant joins or leaves the list; a lane mask dropped, the masked-`I64` fault class, has no site, since no word carries a bit above 31* ⚑ *2026-10-15, under `records/author-calls.md:733` dissolved: four join, the counter word cut to 16 bits, its bit 31 dropped, its bits 6 and 7 swapped, and the stream's counter step wrapped at 8 bits, each with its convicting row (§4 Shape A part 2); the counter word sign-extended from bit 31 is excluded as equivalent under `Bits 32`, since `trunc` keeps bits 0 to 31* ⚑ *2026-10-15, DESIGN audit: `cc-u32`'s zero fill kept at `block-init` joins, sixteen, convicted by the forged-record row (§4 Shape A part 2)* |
| 3 | Which vectors, and how they are read | RESOLVED: §2.1.1, §2.2.1, §2.3.2, §2.4.2, A.1 #1 to #5, A.2 #1 to #3, read in place from `RFC8439` | `K24` Shape B and Q9 (`docs/arcs/parts/crypto-primitives-K24.md:155-171`, its call `:197`, Q9 `:213`); the reader waits on `records/author-calls.md:700`, cited and unanswered. ⚑ *2026-10-14: `:700` dissolved; the reader waits on K24's SHA-256 at `Bits 32` (`records/author-calls.md:734`)* ⚑ *2026-10-15: beside the twelve, `records/author-calls.md:733` dissolved adds libsodium's vector at counter 0xfeffffff (`SODIUMCHACHA20:106-108`, `SODIUMCHACHA20EXP:38`) and five OpenSSL-minted blocks, both read through the same reader, and the counter law over the module's defs (§4 Shape A part 2). The five blocks have no pin in `.planning/sources/` yet* ⚑ *2026-11-22, CP-93: still none (`ls .planning/sources/` holds no file for them); the pin stays owed before V14 runs. A.1 #1, A.1 #5 and A.2 #1 run at counter 0 (`RFC8439:1636-1975`, "Block Counter = 0", "Initial Block Counter = 0") and read through `cha-block0` (§8)* |
| 4 | The judge's floor and file kind | DEFERRED(`E208`) | raw `.chiral` plus `.port`, `records/author-calls.md:698`; mutants built by the front end as `crypto.sh:284-311` builds M1. ⚑ *2026-10-14: E208 built 2026-10-08 (`docs/elements/catalog.md:657`); mutants are built by one `edit` each over a scratch `lib/`, E205 SPEC §3's opening (`docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:130-136`)* |
| 5 | The counter wrap | RESOLVED: `chacha-xor` refuses `ctr + ⌈len/64⌉ > 2^32`, the counter is refined to `[0, 2^32)` | RFC8439:1186-1188 bounds a key and nonce at 2^32 − 1 blocks; RFC8439:1430-1433 states the loss on reuse. The blocks a call uses are `ctr` to `ctr + ⌈len/64⌉ − 1`, so the bound keeps the last below 2^32 and none returns to block 0. The refusal at the stream covers the AEAD: at counter 1 it admits 2^32 − 1 blocks, P_MAX (`RFC8439:1212-1213`) exactly, and refuses P_MAX + 1. `K58` states P_MAX as that instance and owns `poly1305.chiral:209-216`. The refinement admits counter 0, which `RFC8439` §2.4 allows, so a direct caller at counter 0 under the AEAD's key and nonce reproduces the one-time key block; keeping the AEAD's nonce single-use is `K30`'s, and the generator over it `K55`'s. ⚑ *2026-10-14: the run-time form is built, per block (`chacha.chiral:59`, `:182-190`; §4 Shape A part 1). By `records/author-calls.md:714` (a) `K58` owns `aead-seal` and `aead-open`, now `lib/crypto/poly1305.chiral:217-225` and `:245-259`, and their move onto this row's types. The refusal stays load-bearing: E246's MAC takes `s-chacha0` alone (`docs/arcs/parts/crypto-primitives-K55.md:245`), so ChaCha20's counter-0 block is the only source of a Poly1305 key, and a stream wrapping onto it would hand the key out as keystream* ⚑ *2026-11-22, CP-93: "The refinement admits counter 0 … keeping the AEAD's nonce single-use is `K30`'s, and the generator over it `K55`'s" left the counter-0 path open (probes 8 and 9, CP-85). The entries' counter is `[1, 2^32)` and counter 0 is `cha-block0`'s alone, kept to named importers; §8 holds the rule, its waits and its window* |
| 6 | The short-key read, `records/lenses/problems.md` PRB-115 | RESOLVED: closed at the entry by the length in the key and nonce types | RFC8439:1210 fixes K_LEN at 32; the header's own contract (`chacha.chiral:4-6`) promises no read past the buffer. Under GAP-28 an importer can still build a key record around 4 bytes by its constructor (§4 Shape A, Costs), so the types close the over-read at the parse and not at `block-init`. `block-init` reading through `cc-at` is the one-line repair that closes it for a forged record too, its keystream for a short key wrong by contract; whether Shape A carries it rides on Q1. ⚑ *2026-10-14: built at `2e20161` under `:708` (a), through `cc-u32` (`chacha.chiral:43-50`), which falls back on `cc-at` past the end; PRB-115 reads `FIXED` (`records/lenses/problems.md:1616-1619`). Shape A keeps it beneath the types* ⚑ *2026-10-15: beneath the types now sits E250's guard on each `load-le 32` (§6); a forged short record ends through `E176`'s routine, and `cc-u32` goes* |
| 7 | A second form from §2.1 to §2.4 (Shape B) | **RESOLVED by `docs/decisions/decision-chacha20-second-form.md`**, dissolving `records/author-calls.md:733` on 2026-10-14 to (a), adversarial check held, the author's veto open: no second form; c1, c2, x2 and x3 take three rows in Shape A's gate. ⚑ *2026-10-14: read "held on `records/author-calls.md:702` and `:707`"* ⚑ *2026-10-15: read "**NEEDS-AUTHOR**: `records/author-calls.md:733`, `unreviewed`, its question verbatim there"* | Rule 2 (`docs/definitions/testing-floors.md:115-127`) scores it ✗ at near 1:1, and this run measured no mutant only a second form would catch. `:702` and `:707` were ruled 2026-10-06 for Keccak and Poly1305 alone; `:733` asks whether the ruling reaches ChaCha20 and, widened by `K58`'s Q17, the RFC 8439 composition. **Under (a)** Shape A stands as written: no second form, and no survivor to give a rank-2 vector or a law, since §2's mutants all go red on §2.3.2 or are equivalent. **Under (b)** Shape B is chosen, A plus the second form, and the packet gains the second form, its comparison rows on the fixture's samples and about 110 lines more. Not re-asked. ⚑ *2026-10-15: "this run measured no mutant only a second form would catch" holds for §2's eight; the note's run on the live module found four above bit 5 that no RFC row reaches, so (a) gives them the libsodium vector, the counter law and five minted blocks (§4 Shape A part 2), and the packet moves by those rows. The ground for (a) over (b) is Rule 2 and `docs/decisions/decision-self-verification.md:24-26`, and (d), a live OpenSSL or libsodium leg, is out by `records/author-calls.md:546` and `:547`* |
| 8 | The keystream indexed by its key's binding (requirement 8) | DEFERRED(`E214`) | `K36`'s cell names ChaCha20's keystream; lowering at a concrete index waits on GAP-29 |
| 9 | Constant time | DEFERRED(`crypto-primitives/K54`) | RFC8439:1442-1447. The kernel's branches read public values only: `cc-at` on a buffer length (`:33-34`), `rounds` on its count (`:78`), the walk on a message length (`:144`, `:155`). `qround` has none. `K54` checks it by form when it lands, last in the arc by `records/author-calls.md:672`. ⚑ *2026-10-14: the lines moved with `2e20161` (§2's contract row), and the fix added branches on public values only: `cc-args-ok` on the key and nonce lengths and the counter (`chacha.chiral:56-59`), `cc-u32` on a buffer length (`:45`), `cx-blocks` on a block's length (`:186`)* ⚑ *2026-10-15, at `Bits 32` (§6): `rotl` takes the literal counts 16, 12, 8 and 7, and each `load-le 32` guard compares a literal offset with the buffer's length, both public; the move adds no branch on a secret* |
| 10 | Requirement 1, the translation | DEFERRED(`crypto-primitives/K58`) | one artifact covers the AEAD, and `K58`'s cell owes its known-gaps slot and TRANSLATE audit; the over-read and the wrap are that slot's first ChaCha20 entries |
| 11 | Requirement 7, the position | RESOLVED: per parcel, inside the AEAD | `.planning/REACH-MODEL.md:513`, `:519` place the AEAD per parcel, built. ChaCha20 makes no public-key call; the gate row showing it is `K33`'s. A standalone keystream site would be `records/author-calls.md:696`'s, unanswered |
| 12 | The margin | RESOLVED: no gate row; the number is FD-104's | a margin is not testable. FD-104 reaches 7.5 of 20 rounds and leaves 12.5 unattacked, its own subtraction; the gate convicts 8 and 12 rounds as wrong ciphers, not as weak ones |
| 13 | The one-time key block and whether a duplex squeeze may key Poly1305 | not this row's | `K58`; `records/author-calls.md:697`, cited and unanswered. ⚑ *2026-10-14: `:697` dissolved; no squeeze keys Poly1305 (`docs/decisions/decision-poly1305-key-generator.md:32-36`)* |
| 14 | Project Wycheproof's ChaCha20 edge cases | owed research, unpinned | §2 prior art. ⚑ *2026-10-15: Wycheproof's ChaCha20-Poly1305 set is pinned since 2026-10-14 as `WYCHEPROOFCCP`; the note reads its 325 AEAD vectors (`:2-4`) at counters below 10, so none reaches the counter word above bit 5. The FD row is still owed* |

**NEEDS-AUTHOR, Q1, verbatim:** ⚑ *2026-10-14: ruled 2026-10-06, option (a), `records/author-calls.md:708`. The question stands below as it was put.*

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

**Drift, reported and not edited** (the arc file is outside this run's surface): ⚑ *2026-10-14: the first, second and fourth items are in the cell since CP-34 (`docs/arcs/crypto-primitives-arc.md:1222`); the third is PRB-115, fixed at `2e20161`.*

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

The packet below is Shape A's, Q1 being ruled (a) at `records/author-calls.md:708`. ⚑ *2026-10-14: read "Held until Q1 is answered", with K56's shape under (b) and a wait on the GAP-28 ruling under (c).*
It still moves on two counts before it mints. **`:733`**, `unreviewed`: under (a) it holds as written, its catalog row's last clause citing `:733`; under (b) it becomes Shape B's, A plus the second form, its size about 110 lines more and its rows the comparison on the fixture's samples (§5 Q7). ⚑ *2026-10-15: dissolved to (a); the packet stays Shape A's and gains `:733`'s three rows and four mutants, its catalog row's last clause citing the note.*
**The words at `Bits 32`** (the ⚑ above §3 item 1): the revisit of this row against K66 places the move and writes its size, its mutants under the type and its ledger dependencies on E245 and `crypto-primitives/K71`. ⚑ *2026-10-15: placed, §6 **The words at `Bits 32`** (CP-70).*
Both bear on the catalog row, the ledger row and the size below.

- **Elements:** one. The typed entry and the gate constrain each other: five
  of the gate's mutants (the counter bound off by one, the counter test dropped, each parse one
  byte short, an entry taking a count) are convicted only by the entry's
  refusal and negative rows, and the entry's refusals are shown only by the
  gate. The kernel's words stay
  `native-protocol/N1`'s and are not re-minted. ⚑ *2026-10-14: read "four", the refusal's ceiling read as a floor in place of the two counter mutants (§4 Shape A part 2). Whether the words' move to `Bits 32` rides in this element is the revisit against K66's (§6 opening).* ⚑ *2026-10-15: it rides here, beside the entry's retype of the same defs, since the twelve RFC rows are the move's one check; the module stays `N1`'s build and the words are not re-minted.*
- **The words at `Bits 32`.** Placed 2026-10-15 against E245
  (`docs/elements/specs/E245-spelled-width-family-bits-n-SPEC.md`), E247
  (`docs/elements/specs/E247-bits-n-familys-lowering-width-SPEC.md`) and E250
  (`docs/elements/specs/E250-byte-order-at-every-load-SPEC.md`), each audited.
  - **The word type.** The sixteen state words, the quarter round's four,
    `C0` to `C3` and the feed-forward are `(Bits 32)`, held zero-extended in a
    64-bit slot (`docs/arcs/parts/crypto-primitives-K71.md:347`). `M32` stays
    for the `I64` counter bound (`chacha.chiral:59`) and for Poly1305, which imports it for its limb packing (`lib/crypto/poly1305.chiral:21`, `:170-179`, `:190`). A constant is
    `(trunc 32 (i64->bits 1634760805))`: a view applies at 64 alone and a view
    of a literal lowers to a constant (E245 C8 and C10, `K71.md:355`); the hex literal
    waits on `surface-syntax/SY6` (E245 step 5). The counter enters by
    `(trunc 32 (i64->bits ctr))` on the mask's line, `:121`.
  - **The rotations.** `qround` applies `rotl` at its four literal counts, 16,
    12, 8 and 7, each in `[0, 32)` (E245 C7, R8). `rotl32` (`:28-29`) cannot
    stay a def over a count parameter: a count naming a binder of its def is
    refused `jg-bits-open-count` (R7, E245 step 3). E247 lowers each to the
    32-bit `rol` by imm8.
  - **The add.** Wrapping `add` at 32 replaces `add32` (`:24`) in `qround` and
    `st-add`; `bxor` at 32 takes the 64-bit arm under the zero-extended form
    (E247 step 3).
  - **The byte layer.** `block-init` reads eleven words, eight of the key and
    three of the nonce, by `(load-le 32 bs off)` at literal offsets, each
    guarded, a word leaving its buffer ending through `E176`'s routine, the
    bounds class's one fail routine (E250 §1, step 3). `st-bytes` writes sixteen
    by `(store-le x)`, each a fresh 4-byte cell joined by `bcat` as `pack-u32`'s
    are today. `cc-u32` (`:43-50`) goes; `cc-at` stays for the stream's bytes.
    The stream's xor stays byte-wise: a word-wise xor writes into the caller's
    buffer, and E250's store makes a fresh cell, so that form is the output's,
    `memory-discipline/M4` and `M8`'s (`records/author-calls.md:715`, *Open*).
  - **Prior art.** libsodium's reference holds the state as sixteen
    `uint32_t` (`SODIUMCHACHA20REF:84-86`), adds by `PLUS` masked to 32 bits
    (`:28`, `:32`), rotates at the literal counts 16, 12, 8 and 7 (`:36-43`),
    reads key and nonce by `LOAD32_LE` once per call (`:52-59`, `:74-77`), and
    per block loads sixteen message words and stores sixteen into the caller's
    output (`:165-180`, `:189-204`). HACL\* names the order in every word
    conversion (FD-141, `records/findings.md:4553`). No FD row carries the
    libsodium pin; one is owed beside `:733`'s three pins.
  - **The state's name.** `St` (`:66`) collides with `prog/demo/tomodachi.chiral:47`
    and `lib/lowering/upper/lower.chiral:124`, each a `St` with constructor
    `st`, and a second declaration is refused at load (PRB-121,
    `records/lenses/problems.md:1700`). E205's SPEC now names its state `KeccakSt` (`docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:165-167`), unbuilt, which removes
    the Keccak half once step 2 builds; the other two remain, and a stack carrying the AEAD beside
    either fails to load. The retype rewrites every field of `:66-69`, so the
    rename to `ChaSt`, constructor `cha-st`, rides it in the module's `cha-`
    prefix beside `ChaKey`. `Q4` collides with nothing and stays.
  - **The guard's cost.** By E250 §2's table a 32-bit load site is 29 B: 7 B
    setting the bound (`mov rdx, [rax]`, `sub rdx, 4`), 9 B a bound (a 3 B
    compare and a 6 B `jcc`) twice, and the 4 B read. At run time that is six
    instructions beside the read, two compares and two branches, never taken
    past the entry's parse. A block takes eleven, 66 instructions, against the
    rounds' 960 word operations, each lowered through slot loads and stores,
    and 92 cell constructions. `cc-u32` today spends a call, two compares, an
    add, a `blen` and a branch before four byte reads a word, so the move costs
    no more by form. libsodium's form, the key once per call and sixteen message
    loads a block, takes sixteen guards a block, 96 instructions, once `M8`
    gives the in-place store. Estimated by form; nothing is built to measure.
  - **The allocation.** The move changes none. A constructor cell is
    8(1 + fields) (`lib/lowering/x64/mach.chiral:517`) and a `Bits 32` field
    moves 64 bits (`K71.md:347`), so `ChaSt` is 136 B and `Q4` 40 B, as on
    `I64`. A block builds twelve states (`block-init`, ten double rounds,
    `st-add`), 1,632 B, and eighty quarter-round products, 3,200 B; `st-bytes`'
    sixteen `store-le 32` cells at 16 B each (`x-bnw`'s `(len + 15) & −8`,
    `mach.chiral:657-667` over `:621-627`) and fifteen `bcat` are 944 B, as `pack-u32`'s are.
    That is 5,776 B a block, the figure `K20` pins
    (`docs/arcs/parts/crypto-primitives-K20.md:53`). `records/author-calls.md:715`
    holds every kernel's per-block figure to zero. The cells' 4,832 B are
    `emitted-speed/X1` to `X3`'s under `K20`'s law (`K20.md:206`,
    `docs/arcs/emitted-speed-arc.md:326-328`); the 944 B are
    `memory-discipline/M4` and `M8`'s, since E250's store makes a fresh cell.
    The zero waits on those rows and on nothing this element builds.
  - **Mutants under the type.** None joins or leaves §4's list. The
    masked-`I64` faults, a lane mask dropped or misplaced, have no site. M1 is
    one literal, the `16` of `(rotl (bxor d a1) 16)`, and 17 is in `[0, 32)`; a
    count of 32 is E245's R8. `rotr` in `rotl`'s place is equivalent at 16, and
    at 12, 8 and 7 it is a rotation changed, m1's class. Of `records/author-calls.md:733`'s four
    counter-word survivors at `:121`, bit 31 sign-extended is equivalent under
    the type, since `trunc` drops every bit above 31; the cut to 16 bits, bit 31
    dropped and bits 6 and 7 swapped are edits on the `I64` side of the `trunc`
    and stay `:733`'s rows. The lowering's mutants are E247's and E250's. ⚑ *2026-10-15: the three join §4's list with the stream's step wrapped at 8 bits (§4 Shape A part 2, §5 Q2), fifteen in all.* ⚑ *2026-10-15, DESIGN audit: sixteen, with `cc-u32`'s zero fill kept at `block-init`, convicted by the forged-record row (§4 Shape A part 2).*
  - **What the move waits on.** E245 steps 1 to 4: the type, the operations
    and the count rule, the conversions. E247 steps 1 to 3: width 32 admitted
    and lowered, `trunc 64 32` among the conversions. E250 step 1, the names;
    step 2, `store-le 32`, which waits on E248 step 4; step 3, `load-le 32` and
    its guard, which waits on `E176`'s fail routine as a commit of its own and
    on `E176`'s SPEC fixing the naming form. No load lowers before its guard
    (E250 §3), so the move lands whole after E250 step 3, with no interim read
    through `cc-u32`. The entry's types, refusal rows and negative compile rows
    wait on none of these.
  - **Size.** About 40 of the kernel's lines rewritten and about 15 removed
    (`add32`, `rotl32`, `cc-u32`); M1's needle in phase 31
    (`tools/test/crypto.sh:293`, `:298`) and the bench's applications
    (`tools/bench/crypto-kernel.sh`) follow, as the entry's change already has
    them follow.
- **Band:** `UNASSIGNED`. The arc holds no reserved block
  (`docs/arcs/crypto-primitives-arc.md:14`), so the mint takes the next free
  number tree-wide.
- **Catalog row:**
  `| E<NN> | **ChaCha20 held to requirements 2 and 3: entry points take a 32-byte key, a 12-byte nonce and a counter in [0, 2^32), refuse a stream that would wrap, and take no round count; its words are Bits 32, read by load-le 32 and written by store-le 32; a native judge reproduces RFC 8439's twelve ChaCha20 rows read in place and three rows on the counter word above bit 5, checks the quarter round's inverse and the counter law, and turns red under every named mutant.** Rows: §2.1.1, §2.2.1, §2.3.2, §2.4.2, A.1 #1 to #5, A.2 #1 to #3; libsodium's vector at counter 0xfeffffff, 160 bytes; five blocks minted by OpenSSL 3.0.20 at counters 0xAAAAAAAA, 0xCCCCCCCC, 0xF0F0F0F0, 0xFF00FF00, 0xFFFF0000; each counter bit changes the block; a key or nonce record built short by its constructor ends through E176's routine. Mutants: rotation 16 to 17, diagonal read as column, C0 + 1, 8 rounds, 12 rounds, feed-forward dropped, the counter bound off by one, the counter test dropped, the key parse accepting 31 bytes, the nonce parse accepting 11, an entry taking a round count, the counter word cut to 16 bits, its bit 31 dropped, its bits 6 and 7 swapped, the stream's counter step wrapped at 8 bits, block-init's reads kept through cc-u32's zero fill | tool | RFC 8439 §2.1 to §2.4, A.1, A.2 (RFC8439:268, :1636, :1799); SODIUMCHACHA20:106-108, SODIUMCHACHA20EXP:38 | SPEC | Phase 31 runs two of the twelve rows. PRB-115's short-key read and counter wrap are fixed at run time (2e20161), and this element types the key, nonce and counter over that refusal. The internals stay exported until enforcement/N54 (GAP-28), a named limit by records/author-calls.md:708 (a). No second form, by docs/decisions/decision-chacha20-second-form.md (records/author-calls.md:733 dissolved); the five blocks are minted here and no publication carries them | SH |`
  ⚑ *2026-10-14: the mutant list read "the refusal's ceiling read as a floor", and the last column read "A short key reads past its end and the counter wraps onto Poly1305's key block, both measured, PRB-115. The internals stay exported under GAP-28, Q1. A second form waits on records/author-calls.md:702 and :707".* ⚑ *2026-10-15: the words clause added (CP-70).* ⚑ *2026-10-15: `:733`'s three rows, four mutants and pins added; the last clause read "A second form is records/author-calls.md:733".* ⚑ *2026-10-15, DESIGN audit: the forged-record row and its mutant added.* ⚑ *2026-11-22, CP-93: owed in the catalog, not written here: the entries' counter reads `[1, 2^32)`, the block at counter 0 is `cha-block0` kept to named importers, the counter-0 refusal rows join, and the mutant count follows §8.*
- **Ledger row:**
  `| E<NN> | chacha20-gate | design | ChaCha20's typed entry and native gate: key, nonce and counter typed, the wrap refused, no round count at the entry; the words at Bits 32 by load-le 32 and store-le 32; twelve RFC rows read in place, libsodium's vector at 0xfeffffff and five minted blocks, the inverse law and the counter law, a forged short key or nonce ending through E176's routine, sixteen named mutants each with its convicting row; the index is E214's, constant time K54's, P_MAX K58's | E176, E205, E208, E214, E245, E247, E248, E250, crypto-primitives/K54, crypto-primitives/K58 | SH |`
  ⚑ *2026-10-15: the words clause and E176, E245, E247 and E250 added (CP-70).* ⚑ *2026-10-15: read "the inverse law, eleven named mutants", before `:733`'s rows; the dependencies hold, the new rows reading through `K24`.* ⚑ *2026-10-15, DESIGN audit: read "fifteen named mutants" and "K24, K54, K58"; `K24` is E248, and `K54` and `K58` take the arc prefix the ledger's other rows give a roster row.* ⚑ *2026-11-22, CP-93: owed in the ledger: counter 0 confined to `cha-block0`, and `enforcement/N53`, `N91` and `E246` among the dependencies (§8).*
- **Size:** the entry about 40 to 60 lines in `lib/crypto/chacha.chiral`
  (p5's record and parse are 5 lines, p9's refined counter 6, and the result
  sum and refusal in `cx-blocks` on `aead-open`'s `op-ok` model), the phase 31
  fixture, the bench, and the AEAD's bodies in `lib/crypto/poly1305.chiral`, about 20 lines, its signatures
  `K58`'s (§4 Shape A, Costs). ⚑ *2026-10-15: read "The three call sites in `lib/crypto/poly1305.chiral` are `K58`'s" (CP-76).* ⚑ *2026-10-14: this counted them here.*
  The judge about 250 to 350 lines, on K56's estimate for the same shape
  (`docs/arcs/parts/crypto-primitives-K56.md:369-375`); the probes here hold
  five vectors in 30 lines as literals, and read in place under `K24` the data
  costs nothing. Measured on nothing yet; the SPEC stage sizes it.
  The words' move adds about 40 rewritten kernel lines and removes about 15
  (**The words at `Bits 32`**, Size). ⚑ *2026-10-15: `:733`'s three rows add a few lines of judge and fixture: one 160-byte vector, five blocks and one 32-iteration law, by the note's P4 count; no second form's 110.*
- **Waits on.** ⚑ *2026-10-14: read "`E208`'s floor; `K24`'s reader
  (`records/author-calls.md:700`); Q1". Q1 is ruled and `E208` is built.*
  - **The mint:** `records/author-calls.md:733` (Q7), the author's; and the
    revisit of this row against K66 that places the words at `Bits 32`. Each
    moves the catalog row, the ledger row and the size. Neither waits on a
    build. ⚑ *2026-10-15: the revisit against K66 ran against its SPECs, E245,
    E247 and E250 (CP-70), and is discharged. `:733` reads `dissolved` since
    2026-10-14; this row's revisit against it is the mint's one wait left.* ⚑ *2026-10-15: that revisit ran (CP-73) and Q7 is resolved; the mint waits on this design's DESIGN audit alone.*
  - **The build:** `K24`'s `pin-open` and pin reader for the twelve vector rows,
    and `K24` waits on its SHA-256 at `Bits 32` (`records/author-calls.md:734`);
    E245 at width 32 and its lowering below 64, `crypto-primitives/K71`, for
    the words; a home for the test-side inverse quarter round (§4 Shape A
    part 2). The entry's types, its refusal rows and its negative compile rows
    wait on none of these. ⚑ *2026-10-15: the words wait on E245 steps 1 to 4,
    E247 steps 1 to 3 and E250 steps 1 to 3, with `E176`'s routine before
    E250 step 3 (**The words at `Bits 32`**); `crypto-primitives/K71` is E247.* ⚑ *2026-10-15: `:733`'s vector and five blocks read through the same `pin-open`, and the five blocks need a pin file in `.planning/sources/` before their row runs, since none holds them; the counter law waits on nothing.* ⚑ *2026-10-15, DESIGN audit: `K24` is E248, specced and audited, and `pin-open` is its step 4 (`docs/elements/specs/E248-pin-reader-sha-256-that-SPEC.md:211`); the forged-record row waits on E250 step 3 and `E176`'s SPEC, as the move does.*
  - **Not a wait:** GAP-28 (`enforcement/N54`), a named limit by `:708` (a);
    `K58`'s rewire of the AEAD lands after this element.
- **Owed outside this file:** the arc cell's drift (§5). Q1's row is
  `records/author-calls.md:708`, and the lens row for the short-key read and
  the wrap is `records/lenses/problems.md` PRB-115. None is written here, since
  this run's write surface is this artifact alone. ⚑ *2026-10-14: the drift is
  in the cell (CP-34, CP-44), `:708` is ruled and PRB-115 reads `FIXED`. Owed
  now: the revisit against K66; `K58`'s note at
  `docs/arcs/parts/crypto-primitives-K58.md:601-605`, which reads this row's
  costs as counting the three caller edits that `:714` gives `K58`.*
  ⚑ *2026-10-15: the revisit against K66 is CP-70. Owed now: this row's
  revisit against `records/author-calls.md:733`, dissolved, which clears Q7
  and `status: blocked` and adds its rows; the arc cell
  (`docs/arcs/crypto-primitives-arc.md:1222`), which names neither the words
  at `Bits 32` nor requirement 5; PRB-121's ChaCha20 half, closed at build by
  `ChaSt`; an FD row for `SODIUMCHACHA20REF`.* ⚑ *2026-10-15: the revisit against `:733` is CP-73. Owed now: an FD row for `:733`'s pins, `SODIUMCHACHA20`, `SODIUMCHACHA20EXP` and `WYCHEPROOFCCP`, beside `SODIUMCHACHA20REF`'s; a pin for the five minted blocks; the arc's revisit recording the note at requirement 3 (`docs/arcs/crypto-primitives-arc.md:107`, `:110`) and amending the cells `:1222` and `:1223`, which still ask for a second form.*
- **Related:** [[arcs/crypto-primitives-arc]],
  `docs/arcs/parts/crypto-primitives-K56.md`,
  `docs/arcs/parts/crypto-primitives-K24.md`,
  `docs/arcs/parts/crypto-primitives-K55.md`, [[banks/verification]],
  [[records/findings]] FD-104, FD-49.

Every `E#` named here is already minted. Where one is owed, this names a roster
row instead.

## 7. Design audit, 2026-10-15

`pipeline-audit` at DESIGN level, at `38a79d24`, Shape A alone after CP-70 and
CP-73. **Verdict: PASS.** No FLAG blocks. The flip is
`python3 tools/pack/pack.py crypto-primitives/K57 --mint`, which this run did
not execute.

**What holds.**
- *Citations.* Every explicit `file:line` was opened, 142 in all, and the bare
  `:N` cites into `lib/crypto/chacha.chiral`, `lib/crypto/poly1305.chiral`,
  `records/author-calls.md` and the arc were read at their lines. The moved
  ones are FIXes below.
- *Phantom.* PRB-115's run-time refusal is built (`2e20161`), and §3 keeps only
  its types. `Bits` is unbuilt (E245 SPEC §2), so the words' move is delta. The
  pin reader is E248's and the floor E208's; neither is re-claimed.
- *Shapes.* A stands alone, B eliminated on
  `docs/decisions/decision-chacha20-second-form.md`, C on
  `records/author-calls.md:708` (a), D on the E205 pattern.
- *Decisions.* Q1 and Q7 rest on a ruled row and a settled note. The deferrals
  name minted elements (E208, E214) or roster rows (`K54`, `K58`), which
  `docs/definitions/working-discipline.md:76-84` admits. `:715` stays
  `unreviewed` and moves no row of this packet: the 5,776 B are stated, and the
  zero is `emitted-speed/X1` to `X3`'s and `memory-discipline/M4` and `M8`'s.
- *The move at `Bits 32`, against E245's SPEC text.* `rotl` at 16, 12, 8 and 7
  meets C7's literal range and R8, and M1's 17 does too. `rotl32` over its
  parameter `n` is R7's own example, refused `jg-bits-open-count`. A constant
  as `(trunc 32 (i64->bits N))` is C8's one entry below 64, with C10's view of
  a literal, and `trunc`'s form is step 4's `(trunc t x)`, resolved
  `"trunc 64 32"` (C3) once E247's C2 edit admits 32. The counter by
  `(trunc 32 (i64->bits ctr))` is the same form over a parameter, which A1
  admits for `i64->bits`.
- *Mutants.* Fifteen as written, each with a row, now named at each entry of
  §4's list. x3's equivalence rests on `K71.md:347`, `trunc` as
  `mov eax, eax`, and holds for every placement of a sign extension: one
  applied on the `Bits 32` side needs a `trunc` back into the field.
- *Allocation.* `ChaSt` is 8 × 17 = 136 B and `Q4` 8 × 5 = 40 B by
  `mach.chiral:517`. Twelve states and eighty products are 4,832 B, and the
  sixteen 4-byte cells with fifteen `bcat` results at `(len + 15) & −8` sum to
  256 + 688 = 944 B, so 5,776 B, `K20.md:53`. The guard's 29 B are E250 §2's
  32-bit column less the two operand loads: 3 + 4, then 3 + 6 twice, then 4.
- *The rename.* `(data St` is declared at `chacha.chiral:66`,
  `prog/demo/tomodachi.chiral:47` and `lib/lowering/upper/lower.chiral:124`,
  each with constructor `st`. No `ChaSt`, `cha-st`, `ChaKey` or `cha-key`
  exists in `lib/` or `prog/`, and `Q4` is declared once.
- *Packet.* `UNASSIGNED` matches an arc with no block. The catalog row has
  seven cells, the form of E220, E245 and E250; the ledger row six. Every `E#`
  named is minted. The split reason holds.

**Probes on the tracked binary, I64 analogues** (session scratch,
`k57-audit/probe.chiral`, importing the live module and copying no def, run by
`bin/chirality run`).

| probe | result |
|---|---|
| `chacha-block` at 0xAAAAAAAA, 0xCCCCCCCC, 0xF0F0F0F0, 0xFF00FF00, 0xFFFF0000, and `chacha-xor` over 160 zero bytes at 0xfeffffff, against OpenSSL 3.0.20 at the same inputs | all six match; the 160 bytes equal `SODIUMCHACHA20EXP:38` |
| x3 on masked `I64`, the counter word sign-extended and left unmasked, at 0xAAAAAAAA | red |
| x3 under `trunc`'s analogue, the same word masked to 32 bits, at 0xAAAAAAAA and 0xfeffffff | equal to the kernel: equivalent |
| x2 at the counter law, at 0xAAAAAAAA, at 0xfeffffff | green, red, green, as §4 states |
| a 4-byte key at `block-init`, against it padded with 28 zero bytes and with the nonce's bytes | equal to the zero padding, differs from the other: today's zero fill |

**FIX, applied in place, no line moved.**
- `RFC8439:1209` is blank; K_LEN is at `:1210` (§2, Q6).
- `K56.md:255-266` is now `:275-286`, `:345-351` is `:369-375`, `:37-44` is
  `:38-45`.
- `decision-instrument-word-width.md:242-246` is now `:265-269`, and
  `:252-255` read the Measured section; the answer is `:38-40`.
- `testing-floors.md:362-365` began one line late; clause 3 is `:361-364`.
- `M32` stays for Poly1305 too: `lib/crypto/poly1305.chiral:21`, `:170-179`
  and `:190` import it, and K56 keeps it (`crypto-primitives-K56.md:548`).
  "Alone" was wrong.
- The view's 64-only clause is E245 C8, beside C10.
- E205's `KeccakSt` is specced at its SPEC `:165-167` and unbuilt.
- `x-bnw` is `mach.chiral:657-667`; `:621-627` are its two encoders.
- §4's mutant list named no row for 8 rounds, 12 rounds and the two parses.
- The five minted blocks read "rank 2 by clause 4". Rank 2 needs all five
  clauses (`docs/definitions/testing-floors.md:352-370`), and clause 1, a
  committed artifact, and clause 3, the digest at the row, are owed. A row
  reading an unpinned file is honest at design when the wait is named, as §6's
  build wait names it; the minting is reproducible, since OpenSSL at the key
  and nonce and IV `<counter LE><nonce>` over 64 zero bytes gives the bytes
  again.
- `K24` is minted as E248 (`docs/elements/catalog.md:679`), specced and
  audited, with `pin-open` at step 4. The ledger row named `K24` as a
  dependency where E248 exists, and `K54` and `K58` without the arc prefix the
  ledger's other rows give a roster row. Now `E248`,
  `crypto-primitives/K54`, `crypto-primitives/K58`.
- **The forged short record.** §4 Costs stated that under E250 a forged short
  key ends through `E176`'s routine where `cc-u32` gave a keystream over zero
  fill, and no row showed it: every vector runs at full length, and the 31-
  and 11-byte rows stop at the parse. `cc-u32` kept at `block-init` passed the
  whole gate. A refusal row and that mutant join (§4 Shape A part 2, Q2, §6),
  sixteen mutants, the catalog and ledger rows following. The row calls
  `block-init` directly, so a run-time test the SPEC keeps at `chacha-block`
  cannot mask it, and it becomes a negative compile row when `enforcement/N54`
  hides the constructors.

**Findings, not blocking.**
- *Tier.* Q11 rests on `.planning/REACH-MODEL.md:513` and `:519`, and the
  title quotes the roster cell's `.planning/CRYPTO-MODEL.md:47`. The arc's
  requirement 7 names the same file as its authority, so the position table
  has no human-tier home to re-point to.
- *Prior art.* libsodium tests by fixed outputs and keeps no second
  implementation (`SODIUMCHACHA20:106-108`, `:125`); Wycheproof by 325 fixed
  AEAD vectors (`WYCHEPROOFCCP:2-4`); HACL\* by proof against a derived
  specification (FD-49, `records/findings.md:1074`). Owed research, unpinned
  in an FD row: `SODIUMCHACHA20`, `SODIUMCHACHA20EXP`, `SODIUMCHACHA20REF` and
  `WYCHEPROOFCCP`, and Q14's Wycheproof row.

**Owed outside this file.**
- A pin for the five minted blocks under `.planning/sources/`, its `.meta`
  naming OpenSSL 3.0.20, 2026-10-14, and the command, before their row runs.
- `docs/decisions/decision-chacha20-second-form.md:150` cites clause 3 as
  `testing-floors.md:362-365`; it is `:361-364`. Its `:202` reads fifteen
  mutants; the packet now holds sixteen.
- `lib/crypto/chacha.chiral:10-12`'s header promises a direct call never reads
  past a short buffer. Under E250 that call ends instead; the build's SPEC
  rewrites the header.
- The arc cell `docs/arcs/crypto-primitives-arc.md:1222`, already owed by
  CP-73, gains the forged-record row with the rest.

## 8. Revisit against CP-85, 2026-11-22

`revisit`, CP-93. **Trigger:** `records/crypto-primitives.md` CP-85 (`:778`) and
`docs/arcs/parts/crypto-primitives-K55.md` §8 (`:552-689`): the Poly1305 key of
RFC 8439's AEAD is ChaCha20's block at counter 0 (`RFC8439:1028-1029`), and the
one-time-key design's one-use claim rests on a premise no row owned, that the
session key reaches counter 0 only through `otk-chacha0` and
`otk-chacha0-open`. Homed on `crypto-primitives/K58`'s row with this row's
typed entry (`docs/arcs/crypto-primitives-arc.md:1223`, the ⚑ of 2026-11-22).
**Verdict: AMEND.** Shape A stands: one element, the typed entry and the native
gate. The counter's refinement at the entries narrows, one def joins, and the
block at counter 0 gets a reach this design states and the enforcement rows
hold.

**Probes,** session scratch `K57-revisit/`, `bash run.sh <name>` on the
released binary. Probe 8 (`chacha-xor` at counter 0 over 32 zero bytes keys
`poly1305-mac` to `pl-otk`'s tag) exit 1, and probe 9 (a tag from
`(bslice (chacha-block k n 0) 0 32)` equals `aead-seal`'s) exit 2: both
reproduce CP-85. Probe 10, a def over `(refine I64 (>= 1) (< 4294967296))`
applied at 1, exit 1. Probe 11, the same at 0, `load: cannot prove
refinement`. Probe 12, a walk casing `(<=i 1 n)` then `(<i n 4294967296)` before
the application, run at 0, exit 8, the first guard's false arm: one comparison
of a variable with a literal discharges the lower bound, as R3 of the `E253`
SPEC reads the upper one.

### The counter rule

1. **The entries' counter has no value 0.** `chacha-block` and `chacha-xor`
   take `(refine I64 (>= 1) (< 4294967296))`. A counter 0 at either does not
   load (probe 11), so probe 8's and probe 9's spellings lose their form. This
   is the AEAD's own construction: the key generator sets the counter to zero
   (`RFC8439:1028-1029`) and the stream starts one block later
   (`RFC8439:1250`), as the translation reads them
   (`docs/translations/aead-chacha20-poly1305.md:51-52`).
2. **The walk starts its guard at 1.** `cx-blocks` cases `(<=i 1 n)` then
   `(<i n 4294967296)` (probe 12). The walk only adds 1, so it never reaches 0,
   and the wrap refusal (`cx-wrap`) is unchanged.
3. **The block at counter 0 is one def.** `cha-block0 (-> ChaKey ChaNonce Bytes)`
   applies `block-init` at the literal 0 and the same feed-forward and
   serialization as `chacha-block`. It is total: 64 bytes over the records, no
   sum. No other def in the tree passes counter 0 to the block.
4. **Its reach is a module boundary.** At the end state `cha-block0` and every
   def that builds a block from a raw counter (`block-init`, `rounds`, `dround`,
   `qround`, `st-add`, `st-bytes`, `ChaSt`) sit in a core module beneath the
   entries, `crypto/chacha-core`, whose importers are named:
   `crypto/chacha`, `crypto/otk`, and the gate identities of `E253` and `E246`,
   never `<root>` (`docs/arcs/enforcement-arc.md:1698`). The records and their
   parses sit in `crypto/chacha-key`, open to every importer, since both the
   core and every caller of the entries name `ChaKey` and `ChaNonce`. The
   entries stay in `crypto/chacha`, which defines no def applying `cha-block0`
   or `block-init`. The SPEC fixes the cut; the property is that a module
   outside the list names neither `cha-block0` nor a block internal.

**The candidates, each against what holds and what waits.**

| candidate | holds today | waits on | outcome |
|---|---|---|---|
| a run-time refusal at counter 0 in `chacha-block` | builds | nothing | eliminated: the generator's call reads the same key, nonce and counter as a raw call, so it refuses `otk-chacha0` too (`docs/arcs/parts/crypto-primitives-K78.md:136-144`, its question 8 at `:233`) |
| a kept def (`enforcement/N54`, its question (2)) on `cha-block0` | no | `N54`, open, no design | not chosen: a kept def is kept from `crypto/otk` as well, the problem `docs/arcs/parts/crypto-primitives-K55.md` §8 point 4 met at the Poly1305 kernel; a def-granular importer list is on no row |
| the counter type with no 0 at the entries, `cha-block0` in a core module kept to named importers | the type half: probes 10 to 12 | the reach half: `enforcement/N53` (`E331`, audited, unbuilt), `N54` (`N91`'s own wait), `enforcement/N91` (open, no design) | **chosen** |
| a session-key type, refused at counter 0 by the entry | no | `K58`'s key type, `E214`'s index on `ChaKey`, custody of the bytes | not chosen; item 2 below |

**Conditions the chosen form puts on the enforcement designs,** owed to them
as text: `N53`'s question (1) answered so that an import does not carry the
imported module's names onward, or `N91` refusing a carried name of a listed
module, since otherwise every importer of `crypto/chacha` reaches the core's
names through it; `N91`'s gate identity (its form (a) or (b)) for `E253`'s and
`E246`'s fixtures; and an identity, or a move onto the entries, for the bench
(`tools/bench/crypto-kernel.sh:79`, `:251` apply `chacha-block`, and its other
loops `block-init`, `rounds` and `st-add`), which is no gate.

### Item 2: the bare stream

The census (`grep -rn 'chacha-xor\|chacha-block' lib prog tools`, 2026-11-22):
`pl-otk` at counter 0 (`lib/crypto/poly1305.chiral:210`); `aead-seal` and
`aead-open` at 1 (`:222`, `:255`); phase 31's fixture at 1
(`tools/test/crypto.sh:137-138`); the bench at 1 (`tools/bench/crypto-kernel.sh:181`)
and at `i` under `(<i 0 i)`, so `i ≥ 1` (`:77-79`, `:251`). No caller that is
not the AEAD's key generator uses counter 0.

**Decided: counter 0 is forbidden at the entries to every caller.** A rule
keyed on the key's use label cannot hold while the key is a parse of `Bytes`
that any module can run: the same 32 bytes parse under a bare-stream label,
and that label's counter-0 block under the AEAD's nonce is the MAC key. A label
holds only with custody of the key's bytes, which no rule in force gives
`ChaKey`: its index is `E214`'s and deferred (§5 Q8), its lowering at a
concrete index waits on GAP-29, and the AEAD's key type is `K58`'s. **Cost of
forbidding all:** one key and nonce give the bare stream 2^32 − 1 blocks in
place of 2^32, 64 bytes less, which is exactly the AEAD's P_MAX
(`RFC8439:1212-1213`); RFC 8439 §2.4 lets the initial counter be any number
(`RFC8439:606`), so a stream from 1 is RFC ChaCha20; the three published rows
at counter 0, A.1 #1, A.1 #5 and A.2 #1 (`RFC8439:1636-1975`), read through
`cha-block0` from the gate, a listed importer. A protocol that needs keystream
block 0 under a non-AEAD key has no caller in the tree; one that appears names
its module on the core's list, an edit a reviewer sees. **Cost of the label
route:** an index on `ChaKey`, a second key type, custody of the bytes, and it
still fails against a program that reparses the bytes.

### Item 3: what this changes in the `E253` SPEC

One later SPEC run does both, the R1 clearing CP-76 owes and this amendment.
Nothing here is edited in the SPEC.

- **R1 clearing**, CP-76 (ii): `docs/elements/specs/E253-chacha20-held-requirements-2-3-SPEC.md:16-21`,
  `:65`, `:81-107`, `:136-138`, `:155-156`, `:178`, `:485-499`, and `status:
  blocked` to `draft`.
- **§1** (`:26-31`): the counter reads `(refine I64 (>= 1) (< 4294967296))`;
  `cha-block0` joins the deliverable.
- **§2:** a new row for the counter-0 confinement (CP-85, CP-93); R3 (`:67`)
  reads the walk's first guard as `(<=i 1 n)`; R4 (`:68`) holds, `block-init`
  a plain `I64`, which `cha-block0` applies at 0; R7 (`:71`) gains the
  counter-0 mutant on `chacha-xor`'s line, which loads.
- **Step 1** (`:178-242`): `chacha-block`'s type (`:205`) and `chacha-xor`'s
  (`:215`) at `(>= 1)`; `cx-blocks`' guard (`:210`) at `(<=i 1 n)`;
  `cha-block0` new. `(rounds s0 10)` must still sit once in the file (`:207`,
  the needle of M-R8, M-R12, M-FF), so the feed-forward and serialization
  become one def, `cha-run (-> ChaSt Bytes)`, applied by `chacha-block` and by
  `cha-block0`, and `(block-init key nonce 0)` sits once. `pl-otk` (`:226`)
  becomes `(bslice (cha-block0 key nonce) 0 32)`, since `chacha-block` at 0 no
  longer loads. The header text (`:216-225`) states the counter `[1, 2^32)`,
  block 0 as `cha-block0`, and the window below.
- **Step 3** header (`:285-302`): the same counter and `cha-block0` lines.
- **§4 rows:** A1 (`:366`) ascribes both entries at `(>= 1)` and `cha-block0`
  at `(-> ChaKey ChaNonce Bytes)`. **N4 joins** (step 1): `(chacha-block k n 0)`
  and `(chacha-xor k n 0 m)` refused at load, `cannot prove refinement`, probe
  9's and probe 8's spellings. L2 (`:374`) reads the block at 0 through
  `cha-block0`. V5 and V9 (`:380`, A.1 #1 and #5) apply `cha-block0`; V10
  (`:381`, A.2 #1, 64 bytes at initial counter 0) is `cha-block0`'s 64 bytes
  XORed with the plaintext in the fixture. The instruments' caller guard
  (`:350-352`) reads `(<=i 1 c)`.
- **§4 mutants**, four join: **M-ZERO**, `chacha-xor`'s `(>= 1)` read as
  `(>= 0)`, red at N4's stream case and A1; **M-ZERO-B**, the same on
  `chacha-block`'s line, red at N4's block case and A1; **M-WALK0**, the walk's
  guard `(<=i 1 n)` read as `(<=i 0 n)`, which fails to load, `chacha-block`'s
  counter unproven at `cx-blocks`, red at every run row as M-CTRTEST is;
  **M-ZLIT**, `cha-block0`'s literal 0 read as 1, red at L2's `j` = 0 and, from
  step 2, V5, V9 and V10. Twenty-two mutants. "Every row has a killer"
  (`:434-440`) gains N4 by M-ZERO and M-ZERO-B. The exclusions (`:427-432`)
  hold.
- **§5:** deliberately unbuilt, the core's importer list and the module cut,
  until `N91`. Owed: the catalog and ledger rows at twenty-two mutants; `E246`'s
  steps 4 and 5 calling `cha-block0`.
- **A follow-on step**, after `N53`, `N54` and `N91` are built: the cut into
  `crypto/chacha-key`, `crypto/chacha-core` and `crypto/chacha`, the core's
  list, one reach row (a module outside the list importing the core, refused
  at load) and one mutant (the list widened by a module, convicted by that
  row), as F1 and F2 become compile rows when `N54` lands (`:466-469`).

**The `K78` fold holds.** It reads only step 1's `chacha.chiral` clauses: every
constructible call of `chacha-block` returns 64 bytes
(`docs/arcs/parts/crypto-primitives-K78.md:96-120`). After this amendment
`chacha-block` is total over typed records and `[1, 2^32)`, and `cha-block0`
total over the records. The rule narrows the refinement and the reach, the two
forms `K78.md:139-144` names, and adds no value-level refusal and no sum, so
it is no trigger for that part.

### Item 4: the order across `E253`, `E246` and `K58`

| commit | what lands | the premise |
|---|---|---|
| today | `pl-otk` applies `chacha-block` at 0 (`lib/crypto/poly1305.chiral:210`); the entries admit 0 | false: probes 8 and 9 |
| 1 | `E253` step 1: the entries at `[1, 2^32)`, `cha-block0`, `pl-otk` on `cha-block0` | false only against a module that imports `crypto/chacha` and applies `cha-block0` or `block-init` at 0; the entries hold |
| 2 | `E246` steps 4 and 5: `otk-chacha0` and `otk-chacha0-open` apply `cha-block0` | as at 1 |
| 3 | `K58` part 5: `aead-seal` and `aead-open` onto `E246`'s record, `pl-otk` gone | as at 1; `crypto/otk` is the one module in `lib/` applying `cha-block0` |
| 4 | `enforcement/N53` (`E331`), `N54`, `N91` built | as at 1 |
| 5 | `E253`'s follow-on: the cut and the core's list | **true** at the loader ⚑ *2026-11-22 (CP-97, CP-98): rows 2 to 4 cannot be built in this order. The order the waits allow is `E253` step 1; `N53` and `N54`; `E246` steps 1 and 2; `N91`; `E246` step 3; `E246` steps 4 and 5; `K58` part 5; `E253` step 4 (`docs/elements/specs/E253-chacha20-held-requirements-2-3-SPEC.md:692`, `docs/arcs/parts/crypto-primitives-K58.md:778-913`)* |

`records/author-calls.md:714` lands `K58` after `K55` and `K57`, which commits
1 to 3 keep. `E253` steps 2 and 3 commute with commits 2 and 3. **The window**
from today to commit 5 is a limit with its end: until `N91` is built and the
list declared, a module that imports the ChaCha20 module can compute block 0
under a session key it holds. From commit 1 the entries close the spellings
probes 8 and 9 measured. It is the same window `K55.md` §8 states for the bare
Poly1305 kernel and the forged key, "until N53, N54 and N91". It is no
interim: the rule is whole and built in `E253` step 1, and its reach half is
those rows' to hold.

### Item 5: stale lines, fixed in place

- `:55`: the kernel table is masked `I64` as built; the words move at
  `Bits 32` (§6, CP-70), and `docs/arcs/parts/crypto-primitives-K66.md:235`
  (decision 2) admits width 32 with this row as its consumer. ⚑ added.
- `:171`: uniqueness handed to `K30` left the counter-0 path ownerless. ⚑
  added, pointing here.
- `:242`, `:318`: the counter `[0, 2^32)` and "the refinement admits counter
  0". ⚑ added.
- `:316`: the five OpenSSL-minted blocks still hold no pin in
  `.planning/sources/`; owed before V14 runs. ⚑ added.
- `:478`, `:481`: the catalog and ledger rows' owed text. ⚑ added.

**Prior art.** No `FD` row pins how a library keeps an AEAD key away from raw
ChaCha20 at counter 0; `grep -ci 'xor_ic\|initial counter\|counter 0'
records/findings.md` returns 0. RFC 8439's own AEAD starts the stream at 1
(`RFC8439:1250`). From memory and unpinned: libsodium's
`crypto_stream_chacha20_ietf_xor_ic` takes any initial counter over the same
key type as its IETF AEAD, so its separation is the caller's contract, the
form this amendment refuses. Owed research, as `K55.md` §8 already owes it:
pin that, and whether any typed library separates the two.

**Owed outside this file, none written here:** the `E253` SPEC run of item 3;
`E246`'s SPEC steps 4 and 5 (`docs/elements/specs/E246-one-time-key-key-material-SPEC.md:176-183`,
`:200-203`) applying `cha-block0`; `enforcement/N91`'s consumers gaining `E253`,
with the core's list, and the three conditions above to `N53` and `N91`;
`K58`'s row and design reading its half against this rule (the stream entry at
1 is now `E253`'s, the session key's counter-0 path `cha-block0` kept to
`crypto/otk`); the catalog row (`docs/elements/catalog.md:684`) and ledger row
(`docs/elements/ledger.md:506`); the `K55` design's §8 "whose stream entry takes
counter 1 upward" now read as `E253`'s.
