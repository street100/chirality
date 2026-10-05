---
row: crypto-primitives/K19
arc: crypto-primitives
title: the AEAD over the machine: a Farfalle or duplex mode at the keyed round count, which is the bulk path and the largest throughput lever in the stack ⚑ **WIDENED 2026-10-03 against `records/author-calls.md:628`.** Batching under a duplex: many small items absorbed in one duplex session under one nonce, one tag for the batch, each item's boundary and the batch's count in the domain separator (`K23`). **Saves** each item's initialization and finalization, `unmeasured` and uncounted at `.planning/CRYPTO-OPTIMIZATION.md:216`. **Costs** the whole batch when one item is bad, and locating that item takes an intermediate tag per item, at its bytes on the wire, or a tree (`K6`). **Security condition:** one nonce per batch (`K30`); the boundaries absorbed, so a batch cannot be re-split into another valid one; and an item acted on before the batch's tag verifies is authenticated only as far as its own intermediate tag. Research owed: `KO7`. ⚑ **RESCOPED 2026-10-03 against `records/author-calls.md:639`.** The construction is settled: the 12-round duplex as published, Keyak's arrangement, is the stack's one keyed mode and carries sealing, tags, keystream and key wraps, and the masked window takes its keystream from it keyed per segment. Its margin is 3 rounds: the deepest keyed attack reaches 9 of 12, Lake Keyak at 2^137 and the full-state keyed duplex at 2^90 (`records/findings.md:1423`, `:1428`). The speed path is several streams sealed at once, where 12 rounds costs what 6-round Farfalle costs, 1.63 against 1.50 cycles per byte on AVX2 at four streams and 0.82 against 0.92 on AVX-512 at eight (pin `FARFSWPERF`, `.planning/ENCRYPTION-MAP.md:317-320`). Those streams are independent states in SIMD lanes, `K14`'s multi-stream form, and the batch above is items inside one session, a second lever. Farfalle is out and returns only as a profile's option on a measured serial need, under FD-75's limits: neither designer claim caps data per key or per input (`records/findings.md:2935`), the expansion class reads known output of one input with no chosen input (`:2910`), six rounds are a stated belief (`:3005`), and a return owes a round count per permutation as a type index, two budget counters and a floor on `pe` (`:3022-3024`). ⚑ **WIDENED 2026-10-04, CP-33.** Key commitment is a property this AEAD owes and the cell never named. `key-custody/KC14`'s lock rests on it: L6 has *"the seal itself commits to its key and binding"* and marks that unpinned (`.planning/KEY-STALL-LOCK.md:15`), and `key-custody/KC1` is the research run it waits on (`docs/arcs/key-custody-arc.md:282`, `:295`). The problem: a ciphertext and tag that open under two keys let whoever knows both hand two openers two plaintexts, and let a key-guessing attacker test many keys in one query, the partitioning oracle named and left unfetched at `records/findings.md:2808`. Candidates: the duplex tag as published, if Keyak's claim covers the key, which is `KG2`'s to pin; a commitment to the key and binding absorbed or carried beside the tag, `K60`'s check value, which assumes that value is no offline oracle; a published key-committing transform, from memory and unpinned. A key wrap, which `:639` puts on this mode, is one of its sites, and `K64` states the wrap chain that consumes it. Research owed: `KG2`
kind: primitive
origin: bind
req: 2, 8 (and through them 1, 3, 7, 9)
status: blocked
updated: 2026-10-04
---

# crypto-primitives/K19: the AEAD over the machine: a Farfalle or duplex mode at the keyed round count, which is the bulk path and the largest throughput lever in the stack ⚑ **WIDENED 2026-10-03 against `records/author-calls.md:628`.** Batching under a duplex: many small items absorbed in one duplex session under one nonce, one tag for the batch, each item's boundary and the batch's count in the domain separator (`K23`). **Saves** each item's initialization and finalization, `unmeasured` and uncounted at `.planning/CRYPTO-OPTIMIZATION.md:216`. **Costs** the whole batch when one item is bad, and locating that item takes an intermediate tag per item, at its bytes on the wire, or a tree (`K6`). **Security condition:** one nonce per batch (`K30`); the boundaries absorbed, so a batch cannot be re-split into another valid one; and an item acted on before the batch's tag verifies is authenticated only as far as its own intermediate tag. Research owed: `KO7`. ⚑ **RESCOPED 2026-10-03 against `records/author-calls.md:639`.** The construction is settled: the 12-round duplex as published, Keyak's arrangement, is the stack's one keyed mode and carries sealing, tags, keystream and key wraps, and the masked window takes its keystream from it keyed per segment. Its margin is 3 rounds: the deepest keyed attack reaches 9 of 12, Lake Keyak at 2^137 and the full-state keyed duplex at 2^90 (`records/findings.md:1423`, `:1428`). The speed path is several streams sealed at once, where 12 rounds costs what 6-round Farfalle costs, 1.63 against 1.50 cycles per byte on AVX2 at four streams and 0.82 against 0.92 on AVX-512 at eight (pin `FARFSWPERF`, `.planning/ENCRYPTION-MAP.md:317-320`). Those streams are independent states in SIMD lanes, `K14`'s multi-stream form, and the batch above is items inside one session, a second lever. Farfalle is out and returns only as a profile's option on a measured serial need, under FD-75's limits: neither designer claim caps data per key or per input (`records/findings.md:2935`), the expansion class reads known output of one input with no chosen input (`:2910`), six rounds are a stated belief (`:3005`), and a return owes a round count per permutation as a type index, two budget counters and a floor on `pe` (`:3022-3024`). ⚑ **WIDENED 2026-10-04, CP-33.** Key commitment is a property this AEAD owes and the cell never named. `key-custody/KC14`'s lock rests on it: L6 has *"the seal itself commits to its key and binding"* and marks that unpinned (`.planning/KEY-STALL-LOCK.md:15`), and `key-custody/KC1` is the research run it waits on (`docs/arcs/key-custody-arc.md:282`, `:295`). The problem: a ciphertext and tag that open under two keys let whoever knows both hand two openers two plaintexts, and let a key-guessing attacker test many keys in one query, the partitioning oracle named and left unfetched at `records/findings.md:2808`. Candidates: the duplex tag as published, if Keyak's claim covers the key, which is `KG2`'s to pin; a commitment to the key and binding absorbed or carried beside the tag, `K60`'s check value, which assumes that value is no offline oracle; a published key-committing transform, from memory and unpinned. A key wrap, which `:639` puts on this mode, is one of its sites, and `K64` states the wrap chain that consumes it. Research owed: `KG2`


> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** the stack's one keyed mode exists as a module: Lake Keyak, Motorist
  over Keccak-p[1600, 12] at `c = 256`, one piston, as published
  (`records/author-calls.md:639`, `:621`), with entries for sealing, opening,
  tags, keystream, key wraps and the keyed name, each separated by an `E207`
  `DuplexUse` label, each output indexed under `E214`, its nonce taken from
  `K30`'s token, its batching the published session, and its key-commitment
  posture stated per site.
- **Serves:** requirements 2 and 8 of [[arcs/crypto-primitives-arc]] (the row's
  `req` column, `docs/arcs/crypto-primitives-arc.md:220`), and through them 1, 3,
  7 and 9. Requirement 2's amended observable names this row outright: *"The
  duplex's pair is owed by `crypto-primitives/K19`'s design"* (`:106`).
  Requirement 8: *"each keyed module's ciphertext, tag or derived key is a datum
  carrying its key and its domain as erased indices"* (`:162-180`).
- **Goal:** [[goals/own-web]], condition 4, *"Every layer's crypto is chirality's
  own, post-quantum, with the configuration derived from the target."*

## 2. What the tree holds

Measured 2026-10-04 at `9f79d1d`. No probe was run: every fact below is read
from the tree or a pin.

- **Bank:** none of the twelve banks names a keyed mode, a duplex or an AEAD; the
  bundle's bank hits are on generic words (capability, memory, port). The
  concept's shards are the arc's own rows and the translation tier, tabled below,
  and that table is the bank this row reads. Building a `crypto` bank is outside
  this run's write surface and is reported, not done.

| what exists | where | rung | reached by |
|---|---|---|---|
| the ruling: one permutation, one keyed mode, the 12-round duplex for sealing, tags, keystream and key wraps; 24 rounds for commitment and derivation | `records/author-calls.md:639` | ruled | every row below |
| Keccak-p[1600, nr], the round count a binder over `(data Nr () (n12) (n24))`, the 12-round member rounds 12 to 23 | `docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:196-198`; gate check 10 at `docs/arcs/crypto-primitives-arc.md:1072-1078` | SPEC audited; step 1 of 5 built (`lib/crypto/keccak-p.chiral`, 61 lines: `rho-off` `:31`, `rc-bit` `:60`) | phase 38 |
| any duplex, Motorist or keyed-mode code in `lib/` | `grep -rni duplex lib/` → no match; `lib/crypto/` holds `chacha.chiral`, `keccak-p.chiral`, `poly1305.chiral` | absent | — |
| the sponge, SHAKE256 at 24 rounds, its byte-to-lane layer | `docs/elements/specs/E206-keccak-sponge-SPEC.md:28-36`, `:74`, `:143` | SPEC, **blocked** on PRB-113 and GAP-28 (`:16-24`) | `E216`, `E217` |
| the use label: `DuplexUse` arms `x-seal` `0x80` (128), `x-tag t` `0x81` (64/128), `x-keystream` `0x82` (0), `x-wrap` `0x83` (128), `x-name` `0x84` (128) | `docs/arcs/parts/crypto-primitives-K23.md:186-189`, `:190` (amendment); `docs/elements/specs/E207-domain-separator-SPEC.md:56`, `:97-98` | E207 SPEC | this row |
| the label's placement in the duplex left to this row: *"the opening bytes of the session's associated data, or a key per use derived ... That choice is `K19`'s"* | `docs/arcs/parts/crypto-primitives-K23.md:225-232`, Q7 at `:260` | DESIGNED | — |
| the duplex key is 32 B | `docs/arcs/parts/crypto-primitives-K23.md:170-171`; `docs/arcs/parts/crypto-primitives-K30.md:61` | SPEC (E207) | — |
| a parent never keys the duplex; label-in-associated-data only for a leaf | `docs/arcs/parts/crypto-primitives-K35.md:267` (Q3) | E216 minted | — |
| the label is the output's domain index, never folded into the key | `docs/arcs/parts/crypto-primitives-K36.md:236` (Q2) | E214 minted | — |
| tag length per site: 8 B where gathered pieces assemble nothing, else 16 B; `x-seal` fixed at 128 against `K47`'s 8 B frame, deferred here | `records/author-calls.md:637`; `docs/arcs/parts/crypto-primitives-K27.md:141-146`, Q2 at `:246` | E212 minted | — |
| the nonce: a linear token from a per-key cell, the seal taking the token and no nonce; restart rule and failure cap open | `docs/arcs/parts/crypto-primitives-K30.md:166`, `:267`, Q2/Q3 `:287-288`; `records/author-calls.md:682`, `:683` (`unreviewed`) | DESIGNED, `blocked` | — |
| the per-key data budget deferred here | `docs/arcs/parts/crypto-primitives-K30.md:296` (Q11) | — | — |
| the keyed name: duplex output under `x-name` at 16 B, one fixed nonce per domain key, its placement deferred here | `docs/arcs/parts/crypto-primitives-K5.md:199`, Q4 `:271`; catalog `E217` | E217 minted | — |
| the keyed snapshot: a reordering neither publication holds; close recommended | `docs/arcs/parts/crypto-primitives-K44.md:243-250`; `records/author-calls.md:686` (`unreviewed`) | DESIGNED, `blocked` | — |
| the translation `keyak.md` owed under requirement 1; the sponge's translation hands this row the duplex | `docs/arcs/parts/crypto-primitives-K3.md:313`; `docs/translations/` holds no `keyak.md`; `translate keyak` waits on CW13 (`.planning/DISPATCH-QUEUE.md:626`, `:682`) | absent | — |
| the parameters in use: `keyak`, nr 12, c 256, rate 1344 bits (168 B) | `docs/arcs/parts/crypto-primitives-K3.md:233` | DESIGNED, audited | — |
| the sponge's capacity pair as the model for this row's: a KAT row whose mutant swaps the other instance's rate, a negative compile row whose mutant takes a capacity | `docs/arcs/parts/crypto-primitives-K4.md:293`, `:299` | DESIGNED | — |
| the published 12-round duplex vector: one Lake Keyak KAT, 16 B key, 150 B nonce, 6 B AD, 7 B plaintext, 23 B out | FD-86 (`records/findings.md:3444`); `.planning/sources/KEYAKLAKEKAT.txt:23-35`; whether it counts waits on CW13 (`.planning/DISPATCH-QUEUE.md:618`) | pinned | `K24` Q7 defers its running here (`docs/arcs/parts/crypto-primitives-K24.md:191`) |
| two 16 B Lake Keyak global tags over a generated session file | `.planning/sources/KEYAKUNIT.txt:114`, `:146`; the generator `testKeyakv2.inc` is included at `:60` and **not pinned** | partly pinned | — |
| the tag term `S/2^τ`, τ free, 64 admissible at `W = 64` | FD-95 (`records/findings.md:3629`); KEYAKV2:659, :1300 | pinned | `E212` |
| a fixed nonce per key for a MAC/PRF call: outside the nominal claim, inside the misuse case and Mennink's FSKS Theorem 6, three conditions | FD-99 (`records/findings.md:3695`); DUPLEXUNDERSTAND:1602 | pinned | `E217` |
| neither Keyak nor ChaCha20-Poly1305 commits to its key; the transfer of Xoodyak's 2^32 attack to Lake Keyak; transforms and costs | FD-101 (`records/findings.md:3737`); `records/author-calls.md:701` (`unreviewed`) | pinned; call open | `K60`, `K61`, `K64`, `key-custody/KC14` |
| the margin: 9 of 12 keyed rounds reached | FD-54 (`records/findings.md:1409`) | pinned | — |
| which sites carry a Poly1305 tag and which a duplex tag | `records/author-calls.md:696` (`unreviewed`) | open | — |
| the speed figures `:639` rests on | `.planning/ENCRYPTION-MAP.md:318-320`: one stream is **Lake** Keyak 3.82/2.80; four streams is **Ocean** Keyak 1.63/1.20; eight is **Lunar** Keyak 1.66/0.82 | pinned (`FARFSWPERF`) | — |

**Read from the published object** (`.planning/sources/KEYAKV2.txt`, FD-86).
Motorist is three layers, Piston, Engine, Motorist (KEYAKV2:276-303). At `b = 1600`,
`W = 64`, `c = 256`: the squeezing rate `Rs` is 168 B (KEYAKV2:561, :1020), the
absorbing rate `Ra` is `8⌊(1600 − 32)/64⌋ = 192` B (KEYAKV2:565, :666-668; FD-101
§5's arithmetic), and four offset bytes sit at `Ra` to `Ra + 3` (KEYAKV2:383). The
SUV is `keypack(K, ℓk) || N` with `ℓk = 40` and N of any length (KEYAKV2:981,
:997, :1001); the Engine appends `enc8(Π) || enc8(i)` to it (KEYAKV2:517-518). A
plaintext byte is enciphered with the state byte **before** that byte is
absorbed (KEYAKV2:389), so the first keystream block of a session is a function
of the SUV alone. A session's tag authenticates the whole sequence of messages
since its start, under one nonce (KEYAKV2:99-100, :217-218). Unwrap clears its
output on a failed tag (KEYAKV2:689) and the object enters `failed` (KEYAKV2:578).
Authentication-only messages are metadata alone (KEYAKV2:222-223). The claims are
`min(c/2, |K|)` for confidentiality and `min(c/2, |K|, |T|)` for integrity
(KEYAKV2:1006-1007), in the nominal case; nonce violation and release of
unverified plaintext keep integrity and the key and lose the in-sync prefix and
harvested keystream (KEYAKV2:1081-1096). The FSKD strength for Lake is 255 bits
nonce-respecting and `267 − a` under misuse (FSKDUPLEX:230, :232).

## 3. The delta

The ruling, the permutation's SPEC, the labels, the index, the tag-length law,
the nonce token's design and every research row the mode needs exist. Missing:

1. **The mode module.** No Piston, Engine, Motorist or entry exists in `lib/`, and
   no SPEC or element holds them.
2. **The label's placement**, deferred by `K23` Q7 and `K5` Q4. Both of `K23`'s
   placements leave a fault §2 measured: with the label in metadata, two labels
   under one key and one nonce share the first keystream block (KEYAKV2:389), so
   `x-keystream` and `x-seal` under one token value leak an XOR; a key per use
   moves the label into the key, which `K36` Q2 refuses.
3. **The tag length of `x-seal`** (`K27` Q2) and the session construction `K47`
   asks of it (`docs/arcs/parts/crypto-primitives-K47.md:278-280`).
4. **The duplex's half of requirement 2's pair** (`:106`).
5. **The gate**: no row runs KEYAKLAKEKAT, and no law, separation or mutant row
   exists for the mode.
6. **The per-key budgets** `K30` Q11 defers here.
7. **The key-commitment shape** at the sites `:701` names, with `:701` open.
8. **The instance**: Lake (Π = 1) is the tree's reading (`K3:233`), while the
   speed `:639` cites is Ocean and Lunar Keyak, Π = 4 and 8 in one session
   (`.planning/ENCRYPTION-MAP.md:319-320`), not the independent sessions the cell
   attributes it to (`K14`). Nothing measured covers `K14`'s form.

**Verdict:** a real delta. One module and its gate, plus three decisions this
design takes and two it cannot.

## 4. The shapes

The construction is fixed by `:639` and `:621`, so no shape varies the
mathematics. Three axes vary the form, and the tree settles none of them.

### Axis 1: the surface

**Shape A: Motorist as published, Π = 1, the session a linear state.**
- **Form:** Piston (Crypt, Inject, Spark, GetTag) and Motorist's `ready → riding
  → failed` phases, the Engine folded at Π = 1 (its two diversification bytes
  `01 00` kept). Entries: `start` (key, token, label) → `Riding i u`; `wrap` and
  `unwrap` per message, each returning a tag over the sequence so far; `end`.
  One-shot `seal`, `open`, `tag`, `keystream`, `wrap-key` and `name` are short
  compositions over the same core. Batching (`KO7`) is the published session:
  each item a message, its tag an intermediate tag (KEYAKV2:99-100), with no
  further mechanism.
- **Costs:** the session must be linear and constructed only by the module, the
  carrier `:675` names for the sponge: PRB-113, GAP-28 and PRB-112, none built.
  One 200 B state per live session against the 4 KB floor.
- **Forbids:** a session reused after `failed`, a second session from one token,
  and a plaintext released before its tag (once the carrier lands).

**Shape B: one-shot entries only.**
- **Form:** `seal`, `open`, `tag`, `keystream`, `wrap-key`, `name`, each one
  session of one message over whole `Bytes`.
- **Costs:** none beyond today's tree; buildable now.
- **Forbids:** batching inside a session, `K47`'s chained sessions on reliable
  links, two-way sessions (KEYAKV2:178-181), and a message past the RAM left on
  the floor target. It is `K4`'s option N, which `:675` refuses as a stand-in
  ("N now, L later" is not offered).

**Shape C: a raw full-state keyed duplex, Keyak one configuration of it.**
- **Form:** expose `duplex(state, block) → (state, output)`; Motorist is written
  over it, and so could `K44`'s snapshot or any other arrangement.
- **Costs:** small; the most general.
- **Forbids:** nothing, which is the defect: every arrangement over it is one no
  publication holds and owes its own evidence (`:621`; rung 5 at
  `docs/arcs/crypto-primitives-arc.md:196`).

### Axis 2: the label's placement

- **P1, opening the first message's metadata** (`K23:229`). Separates tags; does
  not separate the first keystream block across labels under one SUV
  (KEYAKV2:389). Forbids nothing, and leaks where two labels share a token value.
- **P2, a key per use under a `DeriveUse` arm** (`K23:230`). Separates
  everything; costs one 24-round call per use per key and folds the label into
  the key, which `K36` Q2 refuses, and makes a parent key the duplex for no leaf
  (`K35` Q3 holds only if each per-use key is a leaf).
- **P3, opening N: the SUV is `keypack(K, 40) || enc(u) || v`, `v` the token's
  value.** N is any length and the claim covers any length (KEYAKV2:1001); `enc`
  is prefix-free (`K23:164-167`), so distinct `(u, v)` give distinct N and the
  label separates the SUV, keystream and tag from the first permutation call. At
  5 B of label and a 16 to 24 B value, the SUV block holds `40 + 29 + 2 ≤ 192` B.
  Costs nothing. Forbids one N shared by two labels.

### Axis 3: key commitment at the lock and compartment seals

- **K-none:** the tag as published. FD-101 §5 reads Lake Keyak as CMT-1 broken at
  about 2^32 calls. Forbids nothing; fails L6
  (`.planning/KEY-STALL-LOCK.md:15`).
- **K-com:** CommitKey: a 32 B commitment `com` from the key, and binding outside
  the duplex state, from one SHAKE256 call at 24 rounds under a new `DeriveUse`
  arm, carried before the cryptogram and checked before unwrap (FD-101 §6, §7
  (iii); `:701` options (a) and (d)). 32 B per committing seal and one 24-round
  call. Absorbing `com` into the duplex instead does not answer FD-101 §5 (§7
  (iii)).
- **K-ctx:** CTX: the tag replaced by `H(K, N, A, T)` at 160 bits or wider
  (FD-101 §6). No added bytes at 128 bits of tag, but the hash is the sponge, and
  a 160-bit tag is a length `E212` does not hold.

## 5. The call

- **Chosen:** Shape A with P3. Shape A is the published object (`:639`, `:621`),
  carries `KO7`'s batch and `K47`'s chained sessions without new mechanism, and
  needs the same carrier `:675` already asks of the sponge and `:687` of the
  snapshot, so it adds no new dependency. B is refused as a stand-in by the same
  reasoning as `:675`; C admits unpublished arrangements. P3 is the one
  placement that separates keystream as well as tags under a shared token value,
  keeps the label out of the key (`K36` Q2), and costs no call. Axis 3 is the
  author's at `:701`.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Width, rate, capacity, rounds, tag | RESOLVED | Lake Keyak: `b = 1600`, nr 12, `c = 256`, `W = 64`, `Rs` 168 B, `Ra` 192 B, `ℓk` 40, τ from the label (64 or 128). KEYAKV2:987, :997, :561-565; `docs/arcs/parts/crypto-primitives-K3.md:233`. Each a module constant; no entry takes one (requirement 2, `:106`) |
| 2 | The claimed bound | RESOLVED | nominal case: 128-bit confidentiality and integrity at a 32 B key and τ = 128 (KEYAKV2:1006-1007), 64-bit integrity at τ = 64 by the term `S/2^τ` (FD-95); FSKD 255 bits nonce-respecting, `267 − a` under misuse (FSKDUPLEX:230). All in the ideal-permutation model; the permutation's margin is FD-54's 3 of 12 |
| 3 | The instance: Lake only, or also Ocean and Lunar (Π = 4, 8) | **NEEDS-AUTHOR** | N1 below |
| 4 | Surface | RESOLVED | Shape A, above |
| 5 | The session state linear, `C12` for the duplex | RESOLVED, its carrier blocked | linear: the state after the key absorption is key material (`docs/arcs/crypto-primitives-arc.md:700`), and `:628` reads the floor as streaming. The carrier is `:675`'s three language-lane pieces, `unreviewed`; this row is one more consumer of that call and opens no new one |
| 6 | Label placement (`K23` Q7, `K5` Q4) | RESOLVED, P3 | KEYAKV2:389 (keystream before absorb), :1001 (any N); `K36` Q2; `K23:164-167` injectivity. A `revisit` of `K23` §The duplex (`:225-232`) records the third placement; E207's bytes are unchanged |
| 7 | `x-name`'s fixed nonce (FD-99's conditions) | RESOLVED | under P3 the name's N is `enc(x-name)` alone, so its SUV equals no encrypting session's (condition 1 by construction); the 32 B key leaves over 128 bits after the `qiv` erosion (condition 2, FD-99 §4); the margin is 8 to 9 of 12 (condition 3, stated, not removable) |
| 8 | Deterministic tag-only calls | RESOLVED for the mode; DEFERRED(`K30`) per site | an entry with no token runs only labels that emit no keystream (`x-tag`, `x-name`, and `x-cache` if `K45` mints it), the FSKS PRF use (DUPLEXUNDERSTAND:1602; FD-99 §3) at a `(q − 1)N/2^c` term; whether a given site also takes a token is `K30`'s (`docs/arcs/parts/crypto-primitives-K45.md:301`) |
| 9 | `x-seal`'s tag length (`K27` Q2) | RESOLVED | `x-seal` takes `TagLen` as `x-tag` does, run as Motorist's own τ ∈ {64, 128} (KEYAKV2:659), so a 64-bit seal is an independent output and not a prefix (`K23` configuration rule). Owed: a `revisit` of `E207` changing `x-seal`'s `L` from fixed to `t`, and of `E212`'s site row |
| 10 | Nonce posture | RESOLVED | nonce-respecting by `K30`'s token (`K30` Q1, `:166`): `start` takes a token and no nonce. Not misuse-resistant; a repeat loses the in-sync prefix and the first differing block's XOR, keeps integrity and the key (KEYAKV2:1081-1096). Restart and failure cap are `:682`, `:683`, `unreviewed`, `K30`'s |
| 11 | Unverified plaintext | RESOLVED | never released: `unwrap` returns plaintext only on a matching tag and clears otherwise (KEYAKV2:689, :1079); outside every claim (DUPLEXUNDERSTAND:2605). A batch item is acted on only after its own message's tag |
| 12 | Per-key budgets (`K30` Q11) | RESOLVED | data: no binding budget below about 2^128 blocks at `c = 256` (KEYAKV2:1253-1254; FSKDUPLEX:249); the binding budget is failed checks, `S/2^τ`, whose cap is `:683`'s. Stated as the module's guarantee line under requirement 9 |
| 13 | Batch item count and truncation | RESOLVED | no batch arm: boundaries are message ends (EOM, KEYAKV2:434-439), so re-splitting changes a tag; a consumer needing truncation detection puts the count in its first message's metadata. What an intermediate tag costs on the wire stays `KO7` (`docs/arcs/crypto-primitives-arc.md:776`) |
| 14 | Key commitment at lock and compartment seals | **NEEDS-AUTHOR (existing)** | `records/author-calls.md:701`, `unreviewed`. The design holds K-com ready as a separate entry `seal-committed` over this module and E206, written only on `:701`'s answer |
| 15 | The keyed snapshot | DEFERRED(`K44`; `:686`) | under Shape A the published order absorbs key and SUV in one call, so the module needs no snapshot; `:686` recommends closing `K44` |
| 16 | Keystream and key wrap | RESOLVED | `keystream`: one session, the wrap of `n` zero bytes under `x-keystream`, its ciphertext the keystream (KEYAKV2:389), the tag not taken. The core takes any key length the key pack holds, so gate row 1 runs KEYAKLAKEKAT's 16 B key; the public entries type the key at 32 B (`K23:170-171`). `wrap-key`: `seal` of a 32 B key under `x-wrap`, τ 128. Their nonces are `K30`'s and the wrap chain is `K64`'s |
| 17 | Index and position | RESOLVED | every output `(… i u)` under E214's brand `i` and the `DuplexUse` term `u` (`K36` Q2); requirement 7 position per entry declared in the SPEC under `K33`; no public-key call reachable |
| 18 | Constant time | DEFERRED(`K54`) | the tag compare is a named site; the permutation is constant by form |
| 19 | Which sites carry a duplex tag and which Poly1305 | DEFERRED(`records/author-calls.md:696`) | not this row's; the mode is the same either way |
| 20 | Wide-block mode over this duplex | DEFERRED(`K26`; `:724`) | `K26` Q5 needs this interface: Shape A's `tag` and `keystream` are its candidates for the deck's PRF |
| 21 | Second representation for a differential | DEFERRED(`K15`; `records/author-calls.md:702`) | the anchor is the published vector, as `:702` recommends for the permutation |

### NEEDS-AUTHOR

- **N1 (new, owed a row in [[records/author-calls]], not written by this run).**
  *"Which Keyak instances the canonical profile carries. `:639` justifies the
  12-round duplex's cost by 1.63 and 0.82 cycles per byte at four and eight
  streams, and those figures are Ocean and Lunar Keyak (`.planning/ENCRYPTION-MAP.md:319-320`),
  which run 4 and 8 pistons inside one session and produce different
  ciphertexts from Lake Keyak. The tree's reading (`K3:233`) and this design
  carry Lake Keyak alone, one piston, at 3.82 and 2.80 cycles per byte for one
  stream (`:318`); its multi-stream speed would come from independent Lake
  sessions in SIMD lanes (`K14`), which no figure measures. Options: (a) Lake
  only, the bulk speed path `K14`'s independent sessions, measured before it is
  claimed; (b) Lake, with Ocean and Lunar as a profile's option for one long
  message, each a further instance and gate; (c) Ocean or Lunar as the
  canonical instance. Recommended: (a), the published primary recommendation
  (KEYAKV2:996), one instance, and the parallel instances returning like
  Farfalle, on a measured need."*
- **Carried, existing:** `records/author-calls.md:701` (key commitment, Q14) and
  `:675` (the linear carrier, Q5). Through `K30`: `:682` and `:683`.

`status: blocked` on N1 and `:701`. The core of the module (questions 1, 2, 4 to
13) does not depend on either answer, and the SPEC can stage the core first.

### Research owed

- **CW13** (`.planning/DISPATCH-QUEUE.md:618`): Keyak's standing after XKCP removed
  it; whether KEYAKLAKEKAT counts as requirement 3's vector. It also gates
  `translate keyak` (requirement 1).
- **K19-R1, new, no row holds it:** pin XKCP's `tests/UnitTests/testKeyakv2.inc`
  at `a41913e`, the generator behind KEYAKUNIT's two global tags (`:114`, `:146`),
  so the gate covers multi-message sessions, long messages and every boundary,
  where KEYAKLAKEKAT is one 7-byte message.
- **K19-R2, new:** whether Motorist's EOM coding acts as Mennink's pre-squeeze
  domain bit and drops the `q·N` term for the deterministic entries (FD-99 §5).
- **K19-R3, new:** whether a start-of-session tag (KEYAKV2:612-623) defeats FD-101
  §5's transfer; FD-101 §8 leaves it to this design, and no pin answers it.
- **KO7**, **KG2**'s residue (a targeted or k-way collision on Motorist, FD-101 §5),
  and `K26` Q5's deck-PRF proof, all unchanged.

## 6. The mint packet

- **Elements:** one. The entries, the label placement, the tag length and the
  session constrain each other through one SUV and one state, so they mint
  together. The committing seal (Q14) is a later part of the same element on
  `:701`'s answer, or a `revisit` if `:701` rules K-ctx.
- **Band:** `UNASSIGNED`; the arc holds no block (`docs/arcs/crypto-primitives-arc.md`,
  bundle §0). Next free number tree-wide at the mint (E221 is the highest
  catalogued today).
- **Catalog row:**
  `| E<NN> | **The keyed duplex: Lake Keyak, Motorist over Keccak-p[1600, 12] at c = 256 and one piston, as published, the stack's one keyed mode.** A session starts from a 32 B key, a K30 token and a DuplexUse label, its SUV keypack(K, 40) ‖ enc(u) ‖ v, and is linear; wrap and unwrap per message return a tag over the session so far, τ 64 or 128 read from the label, and unwrap releases no plaintext on a failed tag. seal, open, tag, keystream, wrap-key and name compose over it; tag and name run without a token on tag-only labels. Rates 168 and 192 B, capacity and round count are constants and no entry takes one. Every output is indexed by E214's key term and its label. | primitive | PUBLISHED | Not built | Keyak v2 (KEYAKV2), Motorist; FSKD (FSKDUPLEX); KEYAKLAKEKAT | SH |`
- **Ledger row:**
  `| E<NN> | keyak | design | the keyed duplex: Lake Keyak's Piston and Motorist at Π = 1 over E205's n12, the session linear, the label opening N, x-seal and x-tag at TagLen, seal/open/tag/keystream/wrap-key/name, the capacity pair and the KAT; blocked on records/author-calls.md:675 for the carrier | E205, E206, E207, E212, E214, K30 | SH |`
- **The gate** the SPEC writes, each row with its mutant:

| # | check | against | mutant that must go red |
|---|---|---|---|
| 1 | KEYAKLAKEKAT through the core with its own 16 B key and 150 B N | `.planning/sources/KEYAKLAKEKAT.txt:23-35` | `Rs` 136 (the sponge's rate) in place of 168, requirement 2's KAT half; `n24` in place of `n12`; the diversification bytes dropped; keystream read after the absorb (KEYAKV2:389); the keypack length byte wrong |
| 2 | negative compile: an entry taking a capacity, rate, round count or Π | requirement 2 (`:106`); `K4:299`'s form | an entry that takes one compiles |
| 3 | round trip `open ∘ seal` at lengths 0, 1, 167, 168, 169, 191, 192, 193, 400, with and without metadata | the law | — (a law; its mutants are rows 4 and 5) |
| 4 | one bit flipped in ciphertext, metadata, tag, label or token value refuses, and no plaintext leaves | KEYAKV2:689 | `unwrap` returning plaintext on a failed tag |
| 5 | session sequence: the second message's tag changes with the first message | KEYAKV2:99-100 | the tag taken without the session's prior state (a fresh session per message) |
| 6 | label separation: one key, one token value, two labels: first keystream blocks differ | KEYAKV2:389; this design's P3 | the label moved from N into metadata (P1) |
| 7 | tag lengths independent: `t64` is not the first 8 B of `t128` | `K23` configuration rule; `E212` check 4 | τ fixed at 128 and truncated |
| 8 | a session after `failed`, a second session from one token, and a released unverified plaintext do not construct | Shape A; carrier `:675` | the session's field at ω — convicts once PRB-113 closes, as `K4:299` |
| 9 | (owed, K19-R1) KEYAKUNIT's two global tags over the generated sessions | `.planning/sources/KEYAKUNIT.txt:114`, `:146` | every row 1 mutant at a multi-message session |

- **Size:** one module, `lib/crypto/keyak.chiral`, about 300 lines (Piston about
  120, Motorist about 80, entries about 80, the rest framing); one gate,
  `tools/test/keyak.sh` or E208's native judge, about 350 lines. Basis: E206's
  plan, about 150 module and 200 gate lines for a sponge with one rate
  (`docs/elements/specs/E206-keccak-sponge-SPEC.md:148`), here with two rates,
  four offset bytes, three phases and six entries; `K44`'s 60 to 100 lines for a
  part of this module (`docs/arcs/parts/crypto-primitives-K44.md:271`). Unmeasured.
- **Waits on:** E205 steps 2 to 5; E206's byte layer; `:675`'s carrier; `K30`'s
  token (blocked on `:682`, `:683`); requirement 1's `keyak.md`, behind CW13.
- **Owed revisits** (not this run's): `K23` §The duplex for P3; `E207` and `E212`
  for `x-seal`'s `TagLen`; the arc cell `:220` and `K14` for N1's figure
  attribution.
- **Related:** [[arcs/crypto-primitives-arc]] rows `K3`, `K4` (`E206`), `K5`
  (`E217`), `K14`, `K23` (`E207`), `K24`, `K26`, `K27` (`E212`), `K30`, `K35`
  (`E216`), `K36` (`E214`), `K44`, `K45`, `K46`, `K47`, `K54`, `K60`, `K61`,
  `K63`, `K64`; [[records/findings]] FD-54, FD-86, FD-95, FD-99, FD-101.

Every `E#` named here is minted. `K30`, `K44`, `K14`, `K26`, `K47` and `K64` are
existing roster rows.
