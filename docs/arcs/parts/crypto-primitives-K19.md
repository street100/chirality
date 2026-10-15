---
row: crypto-primitives/K19
arc: crypto-primitives
title: the AEAD over the machine: a Farfalle or duplex mode at the keyed round count, which is the bulk path and the largest throughput lever in the stack ⚑ **WIDENED 2026-10-03 against `records/author-calls.md:628`.** Batching under a duplex: many small items absorbed in one duplex session under one nonce, one tag for the batch, each item's boundary and the batch's count in the domain separator (`K23`). **Saves** each item's initialization and finalization, `unmeasured` and uncounted at `.planning/CRYPTO-OPTIMIZATION.md:216`. **Costs** the whole batch when one item is bad, and locating that item takes an intermediate tag per item, at its bytes on the wire, or a tree (`K6`). **Security condition:** one nonce per batch (`K30`); the boundaries absorbed, so a batch cannot be re-split into another valid one; and an item acted on before the batch's tag verifies is authenticated only as far as its own intermediate tag. Research owed: `KO7`. ⚑ **RESCOPED 2026-10-03 against `records/author-calls.md:639`.** The construction is settled: the 12-round duplex as published, Keyak's arrangement, is the stack's one keyed mode and carries sealing, tags, keystream and key wraps, and the masked window takes its keystream from it keyed per segment. Its margin is 3 rounds: the deepest keyed attack reaches 9 of 12, Lake Keyak at 2^137 and the full-state keyed duplex at 2^90 (`records/findings.md:1423`, `:1428`). The speed path is several streams sealed at once, where 12 rounds costs what 6-round Farfalle costs, 1.63 against 1.50 cycles per byte on AVX2 at four streams and 0.82 against 0.92 on AVX-512 at eight (pin `FARFSWPERF`, `.planning/ENCRYPTION-MAP.md:317-320`). Those streams are independent states in SIMD lanes, `K14`'s multi-stream form, and the batch above is items inside one session, a second lever. Farfalle is out and returns only as a profile's option on a measured serial need, under FD-75's limits: neither designer claim caps data per key or per input (`records/findings.md:2935`), the expansion class reads known output of one input with no chosen input (`:2910`), six rounds are a stated belief (`:3005`), and a return owes a round count per permutation as a type index, two budget counters and a floor on `pe` (`:3022-3024`). ⚑ **WIDENED 2026-10-04, CP-33.** Key commitment is a property this AEAD owes and the cell never named. `key-custody/KC14`'s lock rests on it: L6 has *"the seal itself commits to its key and binding"* and marks that unpinned (`.planning/KEY-STALL-LOCK.md:15`), and `key-custody/KC1` is the research run it waits on (`docs/arcs/key-custody-arc.md:282`, `:295`). The problem: a ciphertext and tag that open under two keys let whoever knows both hand two openers two plaintexts, and let a key-guessing attacker test many keys in one query, the partitioning oracle named and left unfetched at `records/findings.md:2808`. Candidates: the duplex tag as published, if Keyak's claim covers the key, which is `KG2`'s to pin; a commitment to the key and binding absorbed or carried beside the tag, `K60`'s check value, which assumes that value is no offline oracle; a published key-committing transform, from memory and unpinned. A key wrap, which `:639` puts on this mode, is one of its sites, and `K64` states the wrap chain that consumes it. Research owed: `KG2`
kind: primitive
origin: bind
req: 2, 8 (and through them 1, 3, 7, 9)
status: audited
updated: 2026-10-14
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
  posture stated per site. Lake alone is built, with the piston count Π one
  named structural point set to 1 (`records/author-calls.md:725`, ruled
  2026-10-06), and the lock and compartment seals carry a 32 B commitment
  through `E206`'s `derive` (`:701`, ruled 2026-10-06).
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
from the tree or a pin. Re-read 2026-10-14 at `0374576` by the re-audit (§8),
which brought the `lib/crypto/` listing, the call states and the speed row
current.

- **Bank:** none of the thirteen banks names a keyed mode, a duplex or an AEAD; the
  bundle's bank hits are on generic words (capability, memory, port). The
  concept's shards are the arc's own rows and the translation tier, tabled below,
  and that table is the bank this row reads. Building a `crypto` bank is outside
  this run's write surface and is reported, not done.

| what exists | where | rung | reached by |
|---|---|---|---|
| the ruling: one permutation, one keyed mode, the 12-round duplex for sealing, tags, keystream and key wraps; 24 rounds for commitment and derivation | `records/author-calls.md:639` | ruled | every row below |
| the instance: Lake Keyak alone, nothing beside it built, gated or carried as a profile option; Π and the instance parameters one named structural point in the Motorist layer, set to Π = 1 and taken by no entry, so a later instance is a new constant and a new vector; `:639`'s 1.63 and 0.82 read as Ocean and Lunar | `records/author-calls.md:725` | ruled 2026-10-06 | this row; `K14` |
| the key commitment: lock and compartment seals carry a 32 B block H(label, key, nonce), SHAKE256 at 24 rounds through `E206`'s `derive` under a `DeriveUse` arm of its own; wire seals under link keys unchanged; `E207` gains the arm | `records/author-calls.md:701` | ruled 2026-10-06 | this row; `key-custody/KC14` |
| Keccak-p[1600, nr], the round count a binder over `(data Nr () (n12) (n24))`, the 12-round member rounds 12 to 23 | `docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:196-198`; gate check 10 at `docs/arcs/crypto-primitives-arc.md:1072-1078` | SPEC audited; step 1 of 5 built (`lib/crypto/keccak-p.chiral`, 61 lines: `rho-off` `:31`, `rc-bit` `:60`) | phase 38 |
| any duplex, Motorist or keyed-mode code in `lib/` | `grep -rni duplex lib/` → no match; `lib/crypto/` holds `chacha.chiral`, `keccak-p.chiral`, `poly1305.chiral`, and E220's `prim.chiral`, `shamir.chiral` and `shamir-refresh.chiral` (GF(256) and Shamir, no keyed mode) | absent | — |
| the sponge, SHAKE256 at 24 rounds, its byte-to-lane layer | `docs/elements/specs/E206-keccak-sponge-SPEC.md:28-36`, `:74`, `:143` | SPEC, **blocked** on PRB-113 and GAP-28 (`:16-24`); `records/author-calls.md:675`, ruled 2026-10-06 with `:687` and `:704` as one fork, has the sponge wait for a linear record whose constructors stay in its module, landing after PRB-112, GAP-28 and `checker-core/CK31` | `E216`, `E217` |
| the use label: `DuplexUse` arms `x-seal` `0x80` (128), `x-tag t` `0x81` (64/128), `x-keystream` `0x82` (0), `x-wrap` `0x83` (128), `x-name` `0x84` (128) | `docs/arcs/parts/crypto-primitives-K23.md:186-189`, `:192` (amendment); `docs/elements/specs/E207-domain-separator-SPEC.md:56`, `:97-98` | E207 SPEC | this row |
| the label's placement in the duplex left to this row: *"the opening bytes of the session's associated data, or a key per use derived ... That choice is `K19`'s"* | `docs/arcs/parts/crypto-primitives-K23.md:225-232`, Q7 at `:260` | DESIGNED | — |
| the duplex key is 32 B: `K23:170-171` states the derivation's 32 B key, and `K30:61` carries that length to the duplex | `docs/arcs/parts/crypto-primitives-K23.md:170-171`; `docs/arcs/parts/crypto-primitives-K30.md:61` | SPEC (E207) | — |
| a parent never keys the duplex; label-in-associated-data only for a leaf | `docs/arcs/parts/crypto-primitives-K35.md:267` (Q3) | E216 minted | — |
| the label is the output's domain index, never folded into the key | `docs/arcs/parts/crypto-primitives-K36.md:236` (Q2) | E214 minted | — |
| tag length per site: 8 B where gathered pieces assemble nothing, else 16 B; `x-seal` fixed at 128 against `K47`'s 8 B frame, deferred here | `records/author-calls.md:637`; `docs/arcs/parts/crypto-primitives-K27.md:141-146`, Q2 at `:246` | E212 minted | — |
| the nonce: a linear token from a per-key cell, the seal taking the token and no nonce; restart rule and failure cap open | `docs/arcs/parts/crypto-primitives-K30.md:166`, `:267`, Q2/Q3 `:287-288`; `records/author-calls.md:682`, `:683` (`unreviewed`) | DESIGNED, `blocked` | — |
| the per-key data budget deferred here | `docs/arcs/parts/crypto-primitives-K30.md:296` (Q11) | — | — |
| the keyed name: duplex output under `x-name` at 16 B, one fixed nonce per domain key, its placement deferred here | `docs/arcs/parts/crypto-primitives-K5.md:199`, Q4 `:271`; catalog `E217` | E217 minted | — |
| the keyed snapshot: a reordering neither publication holds; close recommended | `docs/arcs/parts/crypto-primitives-K44.md:243-250`; `records/author-calls.md:686` (`unreviewed`) | DESIGNED, `blocked` | — |
| the translation `keyak.md` owed under requirement 1; the sponge's translation hands this row the duplex | `docs/arcs/parts/crypto-primitives-K3.md:313`; `docs/translations/` holds no `keyak.md`; whether the Keyak vector counts waits on CW13 (`docs/arcs/crypto-primitives-arc.md:1148`) | absent | — |
| the parameters in use: `keyak`, nr 12, c 256, rate 1344 bits (168 B) | `docs/arcs/parts/crypto-primitives-K3.md:233` | DESIGNED, audited | — |
| the sponge's capacity pair as the model for this row's: a KAT row whose mutant swaps the other instance's rate, a negative compile row whose mutant takes a capacity | `docs/arcs/parts/crypto-primitives-K4.md:293`, `:299` | DESIGNED | — |
| the published 12-round duplex vector: one Lake Keyak KAT, 16 B key, 150 B nonce, 6 B AD, 7 B plaintext, 23 B out; ⚑ *its Motorist flags unread until 2026-10-14:* start tag 0 and forget 0 at start, forget 0 on its one wrap (FD-133 §5) | FD-86 (`records/findings.md:3444`); KEYAKLAKEKAT:23-35; KEYAKSUPENC:31-33; whether it counts waits on CW13 (`docs/arcs/crypto-primitives-arc.md:1148`; `docs/arcs/parts/crypto-primitives-K24.md:104-106`) | pinned | `K24` Q7 defers its running here (`docs/arcs/parts/crypto-primitives-K24.md:211`) |
| two 16 B Lake Keyak global tags over a generated session file; the default build checks `:146` and the `NONCE_200` build `:114` (KEYAKUNIT:29, :104). ⚑ *Read with the generator unpinned until 2026-10-14; FD-132 pins it as KEYAKGEN.* At the default bound it runs 2672 sessions and 5064 messages, and its global tag is a second session under a 0 B key and nonce that absorbs each start tag, ciphertext and tag as metadata (KEYAKGEN:463, :56-62, :429-430, :551; FD-132 §3, §5) | KEYAKUNIT:114, :146; the generator `testKeyakv2.inc`, included at `:60`, is KEYAKGEN; FD-132 (`records/findings.md:4358`) | pinned; neither tag computed from an XKCP build (FD-132 §6) | gate row 9 |
| the tag term `S/2^τ`, τ free, 64 admissible at `W = 64` | FD-95 (`records/findings.md:3629`); KEYAKV2:659, :1300 | pinned | `E212` |
| a fixed nonce per key for a MAC/PRF call: outside the nominal claim, inside the misuse case and Mennink's FSKS Theorem 6, three conditions | FD-99 (`records/findings.md:3695`); DUPLEXUNDERSTAND:1602 | pinned | `E217` |
| neither Keyak nor ChaCha20-Poly1305 commits to its key; the transfer of Xoodyak's 2^32 attack to Lake Keyak; transforms and costs | FD-101 (`records/findings.md:3737`); `records/author-calls.md:701` (ruled 2026-10-06, the row above) | pinned; call ruled | `K60`, `K61`, `K64`, `key-custody/KC14` |
| the margin: 9 of 12 keyed rounds reached | FD-54 (`records/findings.md:1409`) | pinned | — |
| which sites carry a Poly1305 tag and which a duplex tag | `records/author-calls.md:696` (`unreviewed`) | open | — |
| the speed figures `:639` rests on, Skylake (AVX2) / SkylakeX (AVX-512), plaintext-only end of each range: **Lake** Keyak 3.82/2.80 (FARFSWPERF:362-364), **Ocean** Keyak 1.63/1.20 (FARFSWPERF:374-376), **Lunar** Keyak 1.66/0.82 (FARFSWPERF:380-382); Ocean is Π = 4 and Lunar Π = 8 inside one Motorist (KEYAKV2:991-995; FD-86 at `records/findings.md:3452`). Under `:725` the instance this tree builds is Lake, so its own figure is 3.82 and 2.80; the 1.63 and 0.82 belong to instances the tree does not build, and the multi-stream figure for independent Lake sessions is `K14`'s to measure before it is claimed | pinned (`FARFSWPERF`, `KEYAKV2`) | `K14` |

**Read from the published object** (pin `KEYAKV2`, FD-86).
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
7. **The committing seal** at the lock and compartment sites, whose form `:701`
   rules: the 32 B block, its input, where it rides and when it is checked.
8. **The instance's structural point**: `:725` rules Lake alone (Π = 1, the
   tree's reading at `K3:233`) and asks that Π and the instance parameters be
   one named point in the Motorist layer, so Ocean or Lunar (Π = 4 and 8,
   KEYAKV2:991-995) would be a new constant and a new vector. The speed `:639`
   cites is those two instances (FARFSWPERF:374-382), and nothing measured
   covers `K14`'s independent Lake sessions.

**Verdict:** a real delta. One module and its gate, the decisions this design
takes, and the two the author ruled on 2026-10-06.

## 4. The shapes

The construction is fixed by `:639` and `:621`, so no shape varies the
mathematics. Three axes vary the form, and the tree settles none of them.

### Axis 1: the surface

**Shape A: Motorist as published, Π = 1, the session a linear state.**
- **Form:** Piston (Crypt, Inject, Spark, GetTag), the Engine as published, and
  Motorist's `ready → riding → failed` phases. Π is one named module constant,
  the structural point `:725` rules, set to 1 and taken by no entry: the
  Engine's per-piston loops run to it, the SUV's diversification bytes are
  `enc8(Π) || enc8(i)` computed from it (KEYAKV2:517-518, `01 00` at Π = 1),
  GetTag takes one length per piston, and Motorist.Wrap keeps its knot condition
  `(Π > 1) OR forget` (KEYAKV2:687). The forget flag is Lake's own: at Π = 1 a
  knot runs only when forgetting is requested (KEYAKV2:580-581), so MakeKnot is
  built and reached at Π = 1, and the entries pass forget as false. Ocean or
  Lunar is then a new Π and a new vector (KEYAKV2:991-995), with no restructure.
  Entries: `start` (key, token, label) → `Riding i u`; `wrap` and
  `unwrap` per message, each returning a tag over the sequence so far; `end`. ⚑ *Read with `start` the only way in, and no start-tag or forget flag, until 2026-10-14 (FD-132 §7 (c), (d)).* Beneath the entries sits the core, Motorist's own start (KEYAKV2:675-680), with a raw key, a raw N, a tag length τ, a start-tag flag and a forget flag, reachable by the entries' module and the gate's fixture roots alone; Q4 states it. ⚑ *Read "reachable by the entries and the gate's judge alone", with no τ, until 2026-10-14 (E244 SPEC audit FLAG 1 and its τ fix, `docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:333-338`, `:363-365`).*
  One-shot `seal`, `open`, `tag`, `keystream`, `wrap-key` and `name` are short
  compositions over the same core. Batching (`KO7`) is the published session:
  each item a message, its tag an intermediate tag (KEYAKV2:99-100), with no
  further mechanism.
- **Costs:** the session must be linear and constructed only by the module, the
  carrier `:675` names for the sponge: PRB-113, GAP-28 and PRB-112. ⚑ *Read "none built" until 2026-10-14:* PRB-113 is FIXED by E242, a data type with a quantity-1 field linear at load (`records/lenses/problems.md:1588-1597`); GAP-28 (`enforcement/N54`) and PRB-112 stay open.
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
  Costs nothing. Forbids one N shared by two labels. The designers name this
  use of N: *"a variable-length nonce field N allowing users to put multiple
  data elements ... elements related to the context of the session"*
  (KEYAKV2:1523-1526), and `K44` Q3 already puts the label beside the nonce
  (`docs/arcs/parts/crypto-primitives-K44.md:245`).

### Axis 3: key commitment at the lock and compartment seals

- **K-none:** the tag as published. FD-101 §5 reads Lake Keyak as CMT-1 broken at
  about 2^32 calls, a transfer from Xoodyak that no pin checks (FD-101 §8).
  Forbids nothing; fails the lock's assumption that the seal commits
  (`records/author-calls.md:701`).
- **K-com, ruled at `:701`:** a 32 B commitment block H(label, key, nonce) at the
  lock and compartment seals alone, computed outside the duplex state by
  `E206`'s `derive` under a `DeriveUse` arm of its own, `d-commit`, `L` = 256.
  Its input is derive's own order (`K23:170-175`): `enc(d-commit) || K || N`,
  where N is this session's nonce field under P3, `enc(u) || v`, so the block
  binds the seal's label, its key and its token value. N is one context field,
  since `enc(u)` delimits itself, so it sits last as it is. That is 4 B of
  label and at most 29 B of context, inside derive's one-block bound of 103 B, so one
  SHAKE256 call at 24 rounds per seal. `seal-committed` writes `com` before the
  cryptogram; `open-committed` recomputes it under the key it holds and refuses
  on a mismatch before any session starts, so no duplex call runs under a key
  the block refuses, and the refusal names the commitment as its cause, apart
  from a failed tag. Two keys opening one blob need a collision on 256 bits,
  128-bit key commitment (FD-101 §7 (i)). The block adds no offline test a
  stored ciphertext and tag did not already give (FD-101 §7 (ii)). It stays out
  of the duplex, since a value absorbed before the tag does not answer FD-101 §5
  (§7 (iii)). Wire seals under link keys take the plain entries, unchanged.
- **K-utc:** UtC plus HtE (`:701` option (b); FD-101 §6): a committing PRF over
  the key and nonce, or a hash over key, nonce and metadata, yields the key the
  duplex runs under, one block or one short hash per seal. The core is
  unchanged, since it takes any key, but the duplex then runs under a derived
  per-message key, so the output's `E214` index is that key's term and not the
  lock key's.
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
  keeps the label out of the key (`K36` Q2), and costs no call. Axis 3 is
  K-com, ruled at `:701`, and the instance is Lake with Π a structural point,
  ruled at `:725`.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Width, rate, capacity, rounds, tag | RESOLVED | Lake Keyak: `b = 1600`, nr 12, `c = 256`, `W = 64`, `Rs` 168 B, `Ra` 192 B, `ℓk` 40, τ from the label (64 or 128). τ = 128 is the named Lake Keyak (KEYAKV2:987); τ = 64 is the generic `Keyak[1600, 12, 1, 256, 64]` (KEYAKV2:976-979, :659), admissible but named by no instance and covered by no vector. KEYAKV2:987, :997, :561-565; `docs/arcs/parts/crypto-primitives-K3.md:233`. Each a module constant; no entry takes one (requirement 2, `:106`). τ is Motorist's session constant (KEYAKV2:659): an entry reads it from its label, and the core takes it at start (Q4) |
| 2 | The claimed bound | RESOLVED | nominal case: 128-bit confidentiality and integrity at a 32 B key and τ = 128 (KEYAKV2:1006-1007), 64-bit integrity at τ = 64 by the term `S/2^τ` (FD-95); FSKD 255 bits nonce-respecting, `267 − a` under misuse (FSKDUPLEX:230). All in the ideal-permutation model; the permutation's margin is FD-54's 3 of 12 |
| 3 | The instance: Lake only, or also Ocean and Lunar (Π = 4, 8) | RESOLVED, ruled | `records/author-calls.md:725`, ruled 2026-10-06: Lake alone, nothing beside it built, gated or carried as a profile option. Π is one named constant in the Motorist layer, set to 1 and taken by no entry, and the Engine, the SUV's diversification bytes (KEYAKV2:517-518) and the knot condition (KEYAKV2:687) read it, as Shape A states. A later instance is a new constant and a new vector (KEYAKV2:991-995). The bulk speed path is `K14`'s independent Lake sessions, measured before it is claimed |
| 4 | Surface | RESOLVED | Shape A, above. ⚑ **AMENDED 2026-10-14 against FD-132 and FD-133** (`records/findings.md:4358`, `:4391`); *read "Shape A, above" alone until this line, `start` taking key, token and label and neither flag.* **The core.** Beneath the entries sits Motorist's own start (KEYAKV2:675-680, built by XKCP at KEYAKMOTOR:688-703). It takes a raw key of 0 B or of 16 to 32 B, a raw N of 0 to 150 B, a tag length τ of 64 or 128 bits, refused otherwise and held as Motorist's session constant (KEYAKV2:659), so rows 1, 7 and 9 reach 8 and 16 B tags at the core, a start-tag flag and a forget flag (⚑ *read without τ until 2026-10-14, E244 SPEC audit fix 2, `docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:363-365`*), and builds the SUV `keypack(K, 40) ‖ N` (KEYAKINIT:47-51). The bounds are what the published vectors reach: SUPERCOP's entry runs a 16 B key and a 150 B nonce (KEYAKSUPENC:31), the generator's global session a 0 B key and nonce (KEYAKGEN:463), its sweep keys of 16 to 32 B (KEYAKGEN:466) and nonces up to the 150 B bound (KEYAKGEN:467, KEYAKH:145). 150 B is the room that keeps the SUV and its two diversification bytes in one block (KEYAKV2:1001-1002). A length outside the bounds is refused at start, so the core admits no length that no vector reaches. **Forget at start** knots right after the SUV and before T(0) (KEYAKV2:677-680; KEYAKMOTOR:694-699) at one more call (KEYAKV2:692-695), and its gain is that the state no longer yields the loaded key (KEYAKV2:255-257). **The start tag** is T(0), τ/8 B read from the state the SUV call leaves, at no call of its own (KEYAKMOTOR:659, :664; FD-133 §2). Sealing, the core returns it beside the session. Opening, the core takes it, compares it in constant time (Q18), and on a mismatch builds no session, the phase going `failed` at start (KEYAKMOTOR:670-674; KEYAKV2:248-250). With it the first fragment carries `Rs − 16` B of plaintext (KEYAKV2:799). Forget per wrap stays the core's flag, as Shape A states. **Who reaches the core.** The entries' own module and the gate's fixture roots under `tools/test/samples/`. E208's native judge imports no module it judges (`docs/arcs/parts/enforcement-N10.md:222`; `prog/gate-shamir.chiral:17`), so the fixture makes the core's calls and the judge reads what the fixture prints. ⚑ *Read "the entries' own module and the gate's judge", the judge under `lib/evidence/`, until 2026-10-14 (E244 SPEC audit FLAG 1, `docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:333-338`, `:442-445`).* A product caller holding the core would start a session without a label, leaving P3's separation to itself, without a token, leaving the nonce to itself, and under a 0 B key, whose claim is `min(c/2, |K|)`, zero (KEYAKV2:1006). UNS-55's direction puts a secret's producer only where it is declared (`records/lenses/unspoken.md:759-771`), so the core is inexpressible outside its declared callers. **The route:** the core is its own module's export, and the loader refuses any importer of that module other than the entries' module and the gate's fixture roots. That is the refusal `K72` owes for `:674`'s inverse module (`docs/arcs/crypto-primitives-arc.md:1407`). It stands on `enforcement/N53`, a name reached only through its import (`docs/arcs/enforcement-arc.md:607`, `designed`), since blob order otherwise hands the core to every later extent, and on `N54` for the session's kept constructors (`:608`, `open`, after `N53`). No enforcement row holds the importer refusal itself. Until all three land the boundary is the tree's convention and gate row 16 convicts nothing, as row 8's clause on a session built outside the module waits on `N54`. The other route, a kept def under `N54`'s open question 2, keeps the core from the fixture as well and needs an exemption no row states. ⚑ *Since the 2026-10-14 audit (§9):* the tree holds a built census of the same class, `E219`'s owner-based refusal over a resolved blob, each referenced symbol's owner read over the whole blob and refused outside an allowed set (`lib/evidence/user-refusal.chiral:7-11`, `:144-155`; phase 44, `tools/test/run-tests.sh:399`), which does not wait on blob order; its inverse, any extent outside the core's own, the entries' module and the fixture roots referencing a core-owned name, would let row 16 go red at the suite before the load-time refusal lands. Whether row 16 takes it is §9's F2. **The entries' flags.** Every entry passes forget false at start and on each wrap. The plain `seal` and `open` pass the start-tag flag false until `records/author-calls.md:738` rules, the state `:701` leaves the wire seals in (`records/author-calls.md:701`); whether they carry T(0) is the author's at `:738` (§5 NEEDS-AUTHOR). `seal-committed` and `open-committed` pass it false: their block binds the key at 256 bits and is checked before any session starts (§4 Axis 3), which leaves T(0) nothing to add there |
| 5 | The session state linear, `C12` for the duplex | RESOLVED, its carrier blocked | linear: the state after the key absorption is key material (`docs/arcs/crypto-primitives-arc.md:700`), and `:628` reads the floor as streaming. The carrier is `:675`'s, ruled 2026-10-06 with `:687` and `:704` as one fork: a linear record whose constructors stay in its module, landing after PRB-112, GAP-28 and `checker-core/CK31`. This row is one more consumer of that ruling and opens no new call |
| 6 | Label placement (`K23` Q7, `K5` Q4) | RESOLVED, P3 | KEYAKV2:389 (keystream before absorb), :1001 (any N); `K36` Q2; `K23:164-167` injectivity. A `revisit` of `K23` §The duplex (`:225-232`) records the third placement; E207's bytes are unchanged |
| 7 | `x-name`'s fixed nonce (FD-99's conditions) | RESOLVED | under P3 the name's N is `enc(x-name)` alone, so its SUV equals no encrypting session's (condition 1 by construction); the 32 B key leaves over 128 bits after the `qiv` erosion (condition 2, FD-99 §4); the published attacks reach 8 rounds with repeated nonces (KEYAKV2:1406-1407) and 9 at all (FD-54), a margin of 3 to 4 of 12 (condition 3, stated, not removable) |
| 8 | Deterministic tag-only calls | RESOLVED for the mode; DEFERRED(`K30`) per site | an entry with no token runs only labels that emit no keystream (`x-tag`, `x-name`, and `x-cache` if `K45` mints it), the FSKS PRF use (DUPLEXUNDERSTAND:1602; FD-99 §3) at a `(q − 1)N/2^c` term; whether a given site also takes a token is `K30`'s (`docs/arcs/parts/crypto-primitives-K45.md:301`) |
| 9 | `x-seal`'s tag length (`K27` Q2) | RESOLVED | `x-seal` takes `TagLen` as `x-tag` does, run as Motorist's own τ ∈ {64, 128} (KEYAKV2:659), so a 64-bit seal is an independent output and not a prefix (`K23` configuration rule). Owed: a `revisit` of `E207` changing `x-seal`'s `L` from fixed to `t`, and of `E212`'s site row |
| 10 | Nonce posture | RESOLVED | nonce-respecting by `K30`'s token (`K30` Q1, `:166`): `start` takes a token and no nonce. Not misuse-resistant; a repeat loses the in-sync prefix and the first differing block's XOR, keeps integrity and the key (KEYAKV2:1081-1096). Restart and failure cap are `:682`, `:683`, `unreviewed`, `K30`'s |
| 11 | Unverified plaintext | RESOLVED | never released: `unwrap` returns plaintext only on a matching tag and clears otherwise (KEYAKV2:689, :1079); outside every claim (DUPLEXUNDERSTAND:2605). A batch item is acted on only after its own message's tag |
| 12 | Per-key budgets (`K30` Q11) | RESOLVED | data: no binding budget below about 2^128 blocks at `c = 256` (KEYAKV2:1253-1254; FSKDUPLEX:249); the binding budget is failed checks, `S/2^τ`, whose cap is `:683`'s. Stated as the module's guarantee line under requirement 9 |
| 13 | Batch item count and truncation | RESOLVED | no batch arm: boundaries are message ends (EOM, KEYAKV2:434-439), so re-splitting changes a tag; a consumer needing truncation detection puts the count in its first message's metadata. An intermediate tag is the tag every wrap already makes: τ/8 B on the wire and at least one call per item at Lake, against one tag for a single message; the count in the first message is authenticated by tag 1, and only a receiver holding every tag against it knows the batch is whole (`KO7`, FD-127 at `records/findings.md:4249`, parts 2 and 3) |
| 14 | Key commitment at lock and compartment seals | RESOLVED, ruled | `records/author-calls.md:701`, ruled 2026-10-06: K-com as §4 states it, the entries `seal-committed` and `open-committed` over this module and `E206`'s `derive` under `d-commit`. The commitment is the unkeyed sponge's `derive`, so `:639`'s one keyed mode stands. Which sites are lock and compartment seals is `key-custody/KC14`'s; wire seals under link keys take `seal` and `open` |
| 15 | The keyed snapshot | DEFERRED(`K44`; `:686`) | under Shape A the published order absorbs key and SUV in one call, so the module needs no snapshot; `:686` recommends closing `K44` |
| 16 | Keystream and key wrap | RESOLVED | `keystream`: one session, the wrap of `n` zero bytes under `x-keystream`, its ciphertext the keystream (KEYAKV2:389), the tag not taken. The core takes the key and N lengths Q4 bounds, 0 B or 16 to 32 B of key and 0 to 150 B of N (⚑ *read "any key length the key pack holds" until 2026-10-14, FD-132 §7 (a), (b)*), so gate row 1 runs KEYAKLAKEKAT's 16 B key and row 9 the generator's 0 B global key; the public entries type the key at 32 B (`K23:170-171`). `wrap-key`: `seal` of a 32 B key under `x-wrap`, τ 128. Their nonces are `K30`'s and the wrap chain is `K64`'s |
| 17 | Index and position | RESOLVED | every output `(… i u)` under E214's brand `i` and the `DuplexUse` term `u` (`K36` Q2); requirement 7 position per entry declared in the SPEC under `K33`; no public-key call reachable |
| 18 | Constant time | DEFERRED(`K54`) | the tag compare is a named site, and ⚑ *since 2026-10-14 (FD-133 §4)* the start tag's compare at an opening start is a second, which XKCP makes with `memcmp` (KEYAKMOTOR:670); the permutation is constant by form |
| 19 | Which sites carry a duplex tag and which Poly1305 | DEFERRED(`records/author-calls.md:696`) | not this row's; the mode is the same either way |
| 20 | Wide-block mode over this duplex | DEFERRED(`K26`; `:724`) | `K26` Q5 needs this interface: Shape A's `tag` and `keystream` are its candidates for the deck's PRF |
| 21 | Second representation for a differential | RESOLVED | no second form of the duplex. `docs/definitions/testing-floors.md` Rule 2 (`:115-124`) prices a differential that convicts nothing the fixed anchors miss as unworth its size, and `records/author-calls.md:702`, ruled 2026-10-06 for the permutation on that ground, closes `K15` on E205's checks. The anchors here are rank 2: KEYAKLAKEKAT (row 1) and, once pinned, KEYAKUNIT (row 9), with the laws of rows 3 to 7 and 11 |

### NEEDS-AUTHOR

- **N1, filed at `records/author-calls.md:725`, ruled 2026-10-06.** The author
  chose (a), Lake Keyak alone, with the amendment that Lake is built so Ocean
  or Lunar is a configuration and never a rewrite. Q3 carries it, and Shape A
  states the structural point.
- **`records/author-calls.md:701`, ruled 2026-10-06.** Option (d) with (a): the
  32 B commitment at lock and compartment seals through `E206`'s `derive`. Q14
  carries it, and §4 Axis 3 designs K-com in place. The 2026-10-04 audit's F3
  is answered by the same ruling.
- **`records/author-calls.md:675`, ruled 2026-10-06** (Q5's carrier).
- **Carried, open, none gating the mint:** `:682` and `:683` through `K30` (Q10,
  Q12), `:686` through `K44` (Q15), `:696` (Q19), `:724` through `K26` (Q20). ⚑ **Open since 2026-10-14, FD-133, gating the entries' SPEC step and not the core's:** whether the plain wire seals carry T(0) (Q4), filed at `records/author-calls.md:738`. It is the author's because `:701` leaves the wire seals as they are, and T(0) changes their bytes.
  §8 tests each against the mint packet.

No call this design depends on for its mint text is open. No SPEC exists before
the mint, so "the SPEC stages the core first" holds only after it.

### Research owed

- **CW13** (`docs/arcs/crypto-primitives-arc.md:1148`; FD-86 records the removal
  at `records/findings.md:3444`): Keyak's standing after XKCP removed
  it; whether KEYAKLAKEKAT counts as requirement 3's vector. It also gates
  `translate keyak` (requirement 1).
- **K19-R1, new, no row holds it:** pin XKCP's `tests/UnitTests/testKeyakv2.inc`
  at `a41913e`, the generator behind KEYAKUNIT's two global tags (`:114`, `:146`),
  so the gate covers multi-message sessions, long messages and every boundary,
  where KEYAKLAKEKAT is one 7-byte message. ⚑ **Landed 2026-10-14 as FD-132** (`records/findings.md:4358`), the generator pinned as KEYAKGEN: row 9 runs `:146` at the core once the core admits a 0 B key, the start tag and forget at start, which Q4 now states (FD-132 §7 (a) to (d)).
- **K19-R2, new:** whether Motorist's EOM coding acts as Mennink's pre-squeeze
  domain bit and drops the `q·N` term for the deterministic entries (FD-99 §5).
- **K19-R3, new:** whether a start-of-session tag (KEYAKV2:612-623) defeats FD-101
  §5's transfer; FD-101 §8 leaves it to this design, and no pin answers it.
  Since `:701` puts the commitment outside the duplex, the answer bears on the
  plain wire seals alone, which claim no commitment. ⚑ **Answered 2026-10-14 by FD-133** (`records/findings.md:4391`) as far as the sources reach: T(0) binds K and N alone, costs 16 B on the wire and no call, and rejects a wrong key or nonce at start; by that run's reading it closes §5's 2^32 path and leaves the 2^64 ceiling every 128-bit tag has. No source proves or breaks commitment for it, so the wire seals still claim none and `:701` stands. Q4 carries the core's flag, and whether the wire seals take it is the author's.
- **K19-R4, new:** pin XKCP's `tests/SUPERCOP/LakeKeyak/encrypt.c` at `a41913e`.
  KEYAKLAKEKAT calls `test_crypto_aead` and states none of Motorist's flags; the
  start and wrap flags gate row 1 must reproduce (no start tag, no forget, so no
  knot at Π = 1, KEYAKV2:687) are in that file, which no pin holds. ⚑ **Closed 2026-10-14 by FD-133 §5,** the file pinned as KEYAKSUPENC: start-tag flag 0 and forget 0 at start, forget 0 on the one wrap, a 16 B key and a 150 B nonce (KEYAKSUPENC:31-33), so row 1 is a one-message session with no knot.
- **KG2**'s residue (a targeted or k-way collision on Motorist, FD-101 §5) and
  `K26` Q5's deck-PRF proof, unchanged. **KO7** landed during the 2026-10-14
  re-audit as FD-127 (`records/findings.md:4249`, `76721a2`): Q11 is the OAE2
  segment model inside Keyak's nominal case, and Q13's wire cost is τ/8 B per
  item. The batch's form rests on KEYAKV2:99-100.

## 6. The mint packet

- **Elements:** one. The entries, the label placement, the tag length and the
  session constrain each other through one SUV and one state, so they mint
  together. The committing pair (Q14) is part of the same element: it reads the
  session's N and wraps the same core, so a split would carry the SUV's framing
  twice.
- **Band:** `UNASSIGNED`; the arc holds no block (`docs/arcs/crypto-primitives-arc.md`,
  bundle §0). Next free number tree-wide at the mint (E243 is the highest
  catalogued at `76721a2`).
- **Catalog row:** ⚑ *read "reachable from the entries' module and the gate's judge alone", with no τ among the core's inputs, until 2026-10-14 (Q4). The catalog's row at `docs/elements/catalog.md:675` carries τ and still reads "the gate's judge".*
  `| E<NN> | **The keyed duplex: Lake Keyak, Motorist over Keccak-p[1600, 12] at c = 256 and one piston, as published, the stack's one keyed mode.** A session starts from a 32 B key, a K30 token and a DuplexUse label, its SUV keypack(K, 40) ‖ enc(u) ‖ v, and is linear; wrap and unwrap per message return a tag over the session so far, τ 64 or 128 read from the label, and unwrap releases no plaintext on a failed tag. Beneath the entries a core, reachable from the entries' module and the gate's fixture roots alone, takes a raw key of 0 or 16 to 32 B, a raw nonce of 0 to 150 B, a tag length τ of 64 or 128 bits, a start-tag flag and a forget flag: sealing it returns the start tag T(0), opening it checks T(0) in constant time and builds no session on a mismatch, and forget knots after the SUV and before T(0); every entry passes forget false. seal, open, tag, keystream, wrap-key and name compose over it; tag and name run without a token on tag-only labels. seal-committed and open-committed, for lock and compartment seals alone, carry a 32 B block SHAKE256(enc(d-commit) ‖ K ‖ N) from E206's derive before the cryptogram, checked before any session starts. Rates 168 and 192 B, capacity, round count and the piston count Π = 1 are constants and no entry takes one; Π is the one structural point a later instance changes. Every output is indexed by E214's key term and its label. | primitive | SPEC | Not built | Keyak v2 (KEYAKV2), Motorist; FSKD (FSKDUPLEX); KEYAKLAKEKAT, its flags KEYAKSUPENC; KEYAKUNIT:146's global tag by KEYAKGEN | SH |`
- **Ledger row:**
  `| E<NN> | keyak | design | the keyed duplex: Lake Keyak's Piston, Engine and Motorist over E205's n12, Π one named constant at 1 with the knot kept, the session linear, the label opening N, x-seal and x-tag at TagLen, seal/open/tag/keystream/wrap-key/name, the committing pair over E206's derive under d-commit, the gate-only core with the start-tag and forget flags, the capacity pair, the KAT and KEYAKUNIT's global tag; waits on the linear record records/author-calls.md:675 rules | E205, E206, E207, E212, E214, K30 | SH |`
- **The gate** the SPEC writes, each row with its mutant:

| # | check | against | mutant that must go red |
|---|---|---|---|
| 1 | KEYAKLAKEKAT through the core with its own 16 B key and 150 B N, raw N and no label (the label is an N this tree chooses, so conformance is tested at the core and the entries add only N's bytes, row 10); ⚑ *its flags unstated until 2026-10-14:* start-tag flag false and forget false at start, forget false on its one wrap (FD-133 §5); the opening side the same flags with unwrap set (KEYAKSUPENC:51) | KEYAKLAKEKAT:23-35; KEYAKSUPENC:31-33, :51 | `Rs` 136 (the sponge's rate) in place of 168, requirement 2's KAT half; `n24` in place of `n12`; the diversification bytes dropped; Π set to 2 (`enc8(Π)` changes, KEYAKV2:517); keystream read after the absorb (KEYAKV2:389); the keypack length byte wrong; a start tag taken with the flag false (EOM 16 in place of 255 on the SUV block, KEYAKV2:777, :798); a knot at start with forget false |
| 2 | negative compile: an entry taking a capacity, rate, round count or Π | requirement 2 (`:106`); `K4:299`'s form | an entry that takes one compiles |
| 3 | round trip `open ∘ seal` at lengths 0, 1, 167, 168, 169, 191, 192, 193, 400, with and without metadata | the law | — (a law; its mutants are rows 4 and 5) |
| 4 | one bit flipped in ciphertext, metadata, tag, label or token value refuses, and no plaintext leaves | KEYAKV2:689 | `unwrap` returning plaintext on a failed tag |
| 5 | session sequence: the second message's tag changes with the first message | KEYAKV2:99-100 | the tag taken without the session's prior state (a fresh session per message) |
| 6 | label separation: one key, one token value, two labels: first keystream blocks differ. Run at the core with a value the test builds, since one token cannot open two sessions (row 8) | KEYAKV2:389; this design's P3 | the label moved from N into metadata (P1) |
| 7 | tag lengths independent at the core: one SUV, one message, a tag at ℓ = 8 is not the first 8 B of the tag at ℓ = 16. Not across two labels, where P3's distinct N passes any mutant | KEYAKV2:409-416 (ℓ coded into EOM before the call); `K23` configuration rule | τ fixed at 128 and truncated |
| 8 | a session after `failed`, a second session from one token, and a released unverified plaintext do not construct | Shape A; carrier `:675` | the session's field at ω, red at load since E242 fixed PRB-113 (`records/lenses/problems.md:1588-1597`), so it runs with the core; the clause on a session built outside the module waits on `N54` (GAP-28). ⚑ *Read "convicts once PRB-113 closes, as `K4:299`" until 2026-10-14* |
| 9 | KEYAKUNIT's default global tag by FD-132's generator, at the core. ⚑ *Read "(owed, K19-R1) KEYAKUNIT's two global tags", running nothing until the generator was pinned, until 2026-10-14.* The four loops at the default nonce bound (KEYAKGEN:466-548), every key and nonce byte and every metadata and plaintext byte of loops 2 to 4 from the driver's one function (KEYAKUNIT:31-37), loop 1's metadata and plaintext the literals `ABC` and `DEF` (KEYAKGEN:474); the global a second core session under a 0 B key and nonce with both start flags false (KEYAKGEN:463), absorbing each start tag, ciphertext and tag as the metadata of an empty wrap (KEYAKGEN:56-62, :429-430), its tag that of one last empty wrap (KEYAKGEN:551). Mode 0 alone: KEYAKGEN:567 runs six modes against one expected tag (KEYAKGEN:557), and modes 1 to 5 are XKCP's streaming interface. The expected value is the pin's; no XKCP build has computed it (FD-132 §6), and with no transcript at `a41913e` a red row names no session (FD-132 §8). As a rank-2 anchor its minting oracle is XKCP's own unit test at `a41913e`, which asserts it (KEYAKGEN:557), pinned 2026-10-14 (`docs/definitions/testing-floors.md:362-365`, criterion 4); it is 16 B, so the gate file carries it as its own digest (criterion 3). A local XKCP build at `a41913e` under `UT_OUTPUT` confirms the anchor and writes the transcript (KEYAKGEN:456-458), and is owed before a red row 9 is read as the module's defect. `:114` needs `NONCE_200`'s 200 B nonces, a two-block SUV outside Q4's bound, so the row leaves it out | KEYAKUNIT:146; KEYAKGEN:463-551; FD-132 §3 to §5 | every row 1 mutant at a multi-message session; the start tags left out of the global session; forget at start ignored; the start's knot placed after T(0); the start tag's 16 B left as keystream in the first fragment (KEYAKV2:799); a 0 B key refused |
| 10 | entry framing: `seal`'s SUV is `keypack(K, 40) ‖ enc(u) ‖ v` byte for byte, read through the core at one fixed key, label and value | this design's P3; `K23:164-167` | `v` before `enc(u)`; the keypack at `ℓk` 36; the label omitted |
| 11 | the knot at Π = 1: at the core, one message wrapped with forget true and again with forget false gives two different tags; ⚑ *since 2026-10-14 (FD-132 §7 (d)),* one SUV started with forget true and again with forget false, the start-tag flag true both times, gives two different T(0) | KEYAKV2:580-581, :687, :677-680; KEYAKMOTOR:696-699 | MakeKnot made a no-op; the knot condition reading `Π > 1` alone; the start's forget flag ignored |
| 12 | commitment framing: `seal-committed`'s block equals SHAKE256 of `enc(d-commit) ‖ K ‖ enc(u) ‖ v` read to 32 B, byte for byte, at one fixed key, label and value | `records/author-calls.md:701`; `K23:170-175`; `E206` step 5's derivation row | N dropped from the context; `enc(u)` dropped from N; `d-link` in place of `d-commit`; the block read to 16 B |
| 13 | one bit flipped in the block refuses, and the refusal names the commitment | `:701`; FD-101 §6 | the block's check skipped |
| 14 | a committed seal made under one key and opened under another refuses at the commitment, and the tag is never checked | `:701`; FD-101 §7 (i) | the block computed without the key, which passes it and leaves the refusal to the tag |
| 15 | the start tag checked at the core: a session started with the flag and opened with T(0) as made runs; opened with one bit of T(0) flipped, or under another key or N, it builds no session and no unwrap runs | KEYAKMOTOR:670-674; KEYAKV2:248-250; FD-133 §1 | the opening compare skipped, so a wrong T(0) starts a session; the compare left to the first unwrap's tag |
| 16 | the core's boundary: a module other than the core's own, the entries' own and the gate's fixture roots that imports or names the core is refused at load. Convicts once `enforcement/N53` and the importer refusal of Q4 land, as row 8's clause on a session built outside the module waits on `N54`. ⚑ *Read "the entries' own and a judge under `lib/evidence/`", and "as row 8 waits on PRB-113", until 2026-10-14 (Q4)* | Q4; `records/lenses/unspoken.md:759-771` (UNS-55) | a product module calling the core under a 0 B key loads |

- **Size:** one module, `lib/crypto/keyak.chiral`, about 340 lines (Piston about
  120, Engine and Motorist about 100 with the knot, entries about 100 with the
  committing pair, the rest framing); one gate, `tools/test/keyak.sh` or E208's
  native judge, about 420 lines. Basis: E206's
  plan, about 150 module and 200 gate lines for a sponge with one rate
  (`docs/elements/specs/E206-keccak-sponge-SPEC.md:148`), here with two rates,
  four offset bytes, three phases and six entries; `K44`'s 60 to 100 lines for a
  part of this module (`docs/arcs/parts/crypto-primitives-K44.md:271`). Unmeasured.
  ⚑ *Read as one module and either gate form until 2026-10-14.* Q4's route
  makes it two modules, the core (Piston, Engine, Motorist and its start with
  both flags and the length bounds, about 20 lines more) and the entries over
  it, and the gate E208's native judge, which imports neither module, over a fixture root under `tools/test/samples/`,
  the gate's one caller Q4 admits to the core (⚑ *read "a judge under `lib/evidence/`" as that caller until 2026-10-14*). Rows 9, 15 and 16 add about 80 gate
  lines: FD-132 §4's byte function, the four loops and the global session.
- **Waits on:** ⚑ *2026-10-15, CP-64: E251 (the state map, SPEC audited) over E250 and E252, the core importing `crypto/keccak-state` and reaching `KeccakSt` through `ks-xor-in`, `ks-xor-byte`, `ks-out` and `ks-out-xor`; R5a gains R5a-map and gates its residue (E244 SPEC §7). The text below predates it.* E205 steps 2 to 5; the lane load and the state map, `crypto-primitives/K67` (byte order, designed, its DESIGN audit BLOCKED on `records/author-calls.md:741`) and `K73` (`open`, `docs/arcs/crypto-primitives-arc.md:1435`), which the core imports in place of E206's byte layer (⚑ *read "E206's byte layer" until 2026-10-14, `docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:59`, `:356-363`*); for the committing
  pair, E206's step 5 `derive`; `E207`'s `d-commit` arm; the linear record `:675`
  rules (PRB-112, GAP-28, `checker-core/CK31`); `K30`'s token (blocked on
  `:682`, `:683`); requirement 1's `keyak.md`, behind CW13. The core's boundary
  waits on `enforcement/N53`, `N54` and the importer refusal Q4 names, and only
  gate row 16 waits with it; the core builds before them.
- **Owed revisits** (not this run's): `K23` §The duplex for P3; `E207` for
  `x-seal`'s `TagLen` and the `d-commit` arm; `E212`'s site row; the arc cell
  `:220` and `:639`'s speed sentence, which `:725` corrects; `K14`, which
  measures independent Lake sessions before the claim; `K36` (`E214`) for the
  commitment's released output; `key-custody/KC14`, which names the lock sites
  that take the committing pair; an enforcement row for Q4's importer refusal,
  which `K72` owes as well.
- **Related:** [[arcs/crypto-primitives-arc]] rows `K3`, `K4` (`E206`), `K5`
  (`E217`), `K14`, `K23` (`E207`), `K24`, `K26`, `K27` (`E212`), `K30`, `K35`
  (`E216`), `K36` (`E214`), `K44`, `K45`, `K46`, `K47`, `K54`, `K60`, `K61`,
  `K63`, `K64`; [[records/findings]] FD-54, FD-86, FD-95, FD-99, FD-101,
  FD-127, FD-132, FD-133; `K72` and `enforcement/N53`, `N54` for Q4's route.

Every `E#` named here is minted. `K30`, `K44`, `K14`, `K26`, `K47` and `K64` are
existing roster rows.

## 7. Design audit, 2026-10-04

`pipeline-audit` at DESIGN level, at `cf7f449`. **Verdict: BLOCKED.** Nothing
was minted. The status stays `blocked` while `records/author-calls.md:725` and
`:701` are open.

**What holds, each tested against a pin or an FD row.**

- **The speed figures are Ocean and Lunar, not Lake.** FARFSWPERF:374-376 gives
  Ocean Keyak 1.63 on Skylake (AVX2) and FARFSWPERF:380-382 gives Lunar Keyak 0.82
  on SkylakeX (AVX-512). Lake is 3.82 and 2.80 (FARFSWPERF:362-364). KEYAKV2:991-995
  sets Ocean at Π = 4 and Lunar at Π = 8, and FD-86 (`records/findings.md:3452`)
  says the same. The Engine appends `enc8(Π) ‖ enc8(i)` to the SUV (KEYAKV2:517-518),
  so the three instances produce different ciphertexts. `:639`'s attribution to
  independent streams does not hold, and `:725` is a sound author call.
- **The Lake parameters hold.** By KEYAKV2:663-670: `Rs = 8⌊(1600 − 256)/64⌋ = 168`,
  `Ra = 8⌊(1600 − 32)/64⌋ = 192`, `c′ = 256`. By KEYAKV2:981, `ℓk = 8⌈265/64⌉ = 40`.
  KEYAKV2:1020-1021 states 192 B of metadata or 168 B of plaintext per call, and
  KEYAKV2:987 states nr 12, c 256, τ 128. The KAT's SUV is 40 + 150 + 2 = 192 B,
  exactly one block (KEYAKV2:1001-1002).
- **P3 does what §4 says it does.** `Piston.Crypt` writes `s[ωC] ⊕ x` before it
  updates `s` (KEYAKV2:386-392, :724-725), so a session's first keystream block is
  a function of the state after the SUV call alone. A distinct N separates the
  keystream, and putting the label in metadata (P1) does not. The label stays out
  of the key (`K36` Q2). N has any length under the claim (KEYAKV2:1001), and the
  designers name context elements in N as intended use (KEYAKV2:1523-1526).
- **Bounds.** The nominal 128 bits is `min(c/2, |K|)` and `min(c/2, |K|, |T|)`
  (KEYAKV2:1006-1007). 64-bit integrity at τ = 64 is the same line's `|T|` and the
  term `S/2^τ` (KEYAKV2:1300; FD-95). A τ of 64 is a multiple of W
  (KEYAKV2:659). FSKD gives 255 nonce-respecting and `267 − a` under misuse
  (FSKDUPLEX:230, Table 2 at :218-222). The 2^137 and 2^90 attacks are FD-54
  (`records/findings.md:1428`, `:1423`).
- **No phantom.** No duplex, Motorist or Keyak code exists in `lib/` or `prog/`,
  and no SPEC holds one. The band is `UNASSIGNED` and E221 is the highest number
  catalogued.

**FIXes applied in place.**

1. The number of banks: twelve changed to thirteen (`docs/banks/` holds 13 besides
   `INDEX.md`).
2. `K23`'s `x-name` amendment: `:190` changed to `:192`.
3. The 32 B duplex key: `K23:170-171` states the derivation's key, so the row now
   says the length reaches the duplex through `K30:61`.
4. Tier: every `.planning/` citation used as ground is replaced by a pin or a
   human-tier row. `ENCRYPTION-MAP` becomes FARFSWPERF and KEYAKV2 line ranges,
   `DISPATCH-QUEUE` (CW13) becomes `docs/arcs/crypto-primitives-arc.md:1148`, and
   `KEY-STALL-LOCK` (L6) becomes `records/author-calls.md:701`. Pin paths now use
   the `PIN:LINE` form. The title and frontmatter copy the roster cell and still
   cite `.planning/CRYPTO-OPTIMIZATION.md:216` and `.planning/ENCRYPTION-MAP.md:317-320`.
   That cell belongs to the arc and falls outside this write surface; it is owed to
   the arc revisit §6 already names.
5. N1 is now filed. The pointer reads `records/author-calls.md:725`.
6. Q7's margin: the published nonce-repeating attacks reach 8 rounds
   (KEYAKV2:1406-1407) and the deepest attack 9 (FD-54), so the margin is 3 to 4
   rounds of 12. The old text read "8 to 9 of 12".
7. Q1: a τ of 64 is the generic `Keyak[1600, 12, 1, 256, 64]` (KEYAKV2:976-979).
   No named instance has it and no vector covers it.
8. §4 Axis 3 lacked `:701` option (b). K-utc is added. K-none now states that
   FD-101 §5's transfer is unchecked (FD-101 §8).
9. The catalog row's reference class: `PUBLISHED` is not one of the four classes
   (`docs/elements/catalog.md:78-83`). It is now `SPEC`.
10. Gate row 6: one token cannot open two sessions (row 8), so the row runs at the
    core with a value the test builds.
11. Gate row 7: with `x-tag t64` and `x-tag t128` the two labels differ, so P3
    gives them distinct N and a truncation mutant passes. The row now runs at the
    core under one SUV. There GetTag codes ℓ into EOM before the call
    (KEYAKV2:409-416), so a truncated τ = 128 tag is convicted.
12. Gate row 1: the label is an N this tree chooses, so the published vector tests
    only the core, under a raw N. A new row 10 checks the entry framing
    `keypack ‖ enc(u) ‖ v` against the core, with its own mutants.
13. Research K19-R4: the KAT's flags sit in an unpinned file.
14. The staging claim: no SPEC exists before a mint. The core holds under
    `:725` (a) and (b) and under `:701` (a), (b) and (d). It does not hold under
    `:725` (c), which changes Π and the KAT, or under `:701` (c), which changes the
    tag at committing sites and has no published session form.

**Mutant coverage.** Each mutant in row 1 changes the single KAT block. `Rs` 136
moves the AD's inject offset and its `Inject Start` byte. `n24`, the dropped
diversification bytes, the keystream read after the absorb and a wrong keypack
byte each change the state. All are convicted. Rows 4, 5, 6 (at the core), 7 (at
the core) and 10 each convict their named mutant. Row 2 convicts once an entry
taking a parameter exists. Row 3 is a law. **Rows 8 and 9 convict nothing today.**
Row 8 waits on PRB-113 (`:675`) and row 9 on K19-R1. Both are declared, and neither
counts toward the gate until it runs.

**Under each option of the open calls.** `:725` (a) changes nothing. (b) adds
Ocean and Lunar as further instances. Shape A folds the Engine at Π = 1, so (b)
unfolds it: the knot always runs when Π > 1 (KEYAKV2:687), and each instance
needs its own KAT from KEYAKUNIT:124-134 and a generator nobody has pinned.
(c) rewrites the catalog row, row 1 and the Π constant. `:701` (a) and (d) keep
CommitKey as a separate `seal-committed` entry, and the core is untouched.
(b) runs the core under a derived per-message key, which moves the `E214` index
from the lock key to that key. (c) replaces the tag at committing sites. The core
holds under (a), (b) and (d), and the mint text depends on `:725` alone.

**FLAGs (author tier).**

- F1, existing: `records/author-calls.md:725`, verbatim: *"Which Keyak instances
  the canonical profile carries."* Options (a), (b) and (c) as filed;
  recommended (a).
- F2, existing: `records/author-calls.md:701`, verbatim: *"Which key-committing
  transform the lock seal takes, at what width, given that neither built AEAD nor
  the Keyak duplex commits to its key."*
- F3, new, a sub-question to `:701`: *"`:701` recommends (a) 'keyed from the
  duplex at 24 rounds'. Does that mean E206's `derive`, SHAKE256 at 24 rounds under
  a `DeriveUse` arm, which is how K19's K-com reads it? Or does it mean a 24-round
  keyed duplex, a second keyed construction that `:639` rules out?"*

**Prior art.** KEYAKV2 §4.6 (:1515-1532) recommends context elements inside N
and a tag at session start against keystream harvesting. FD-101 §8 records three
queries that found no analysis of Keyak's key commitment. No pin covers the
framing of a label in N beyond KEYAKV2:1523-1526.

**Next step.** The author answers `:725` and `:701` (with F3). Then this design
gets a DESIGN re-audit, and `pack.py crypto-primitives/K19 --mint` runs on PASS.

## 8. Design re-audit, 2026-10-14

`pipeline-audit` at DESIGN level, read at `0374576` and checked again at
`76721a2`. The four commits between leave E205's SPEC at `:196-198` as §2 cites
it, move no `records/author-calls.md` line this design cites, and append FD-127.
**Verdict: PASS.** This run mints nothing: the orchestrator runs
`pack.py crypto-primitives/K19 --mint`. The status moves from `blocked` to
`audited`.

**The two rulings, re-verified at their lines.**

- `records/author-calls.md:725`, `ruled` 2026-10-06: option (a), Lake Keyak
  alone, *"we dont do anything besides lake we just build it so configuring to
  the other ones isnt a fight"*. The row states the amendment: Π and the instance
  parameters one named structural point in the Motorist layer (KEYAKV2:991-995,
  :517-518), set to Π = 1 and taken by no entry, and `:639`'s 1.63 and 0.82 read
  as Ocean and Lunar (FARFSWPERF:374-382). Each pin line resolves:
  KEYAKV2:992 lists Lake at `b` 1600 and Π 1, :994 Ocean at Π 4, :995 Lunar at
  Π 8; KEYAKV2:517-518 push `enc8(Π)` and `enc8(i)` per piston; FARFSWPERF:362,
  :374 and :380 open the Lake, Ocean and Lunar rows.
- `records/author-calls.md:701`, `ruled` 2026-10-06: option (d) with (a),
  *"commitment at lock and compartment seals only, 32 B, SHAKE256 through
  E206's derive under its own label"*. The row states H(label, key, nonce) at 24
  rounds under a `DeriveUse` arm of its own, wire seals unchanged, and that this
  answers the 2026-10-04 audit's F3, so `:639`'s one keyed mode stands.

**Found in the tree since the last audit.** FD-127, `KO7`'s row, landed at `76721a2` while this run worked (FIX 9). Ruled: `:675` (with `:687` and `:704`), the
linear record whose constructors stay in its module, and `:702`, which closes
`K15` on E205's checks under `docs/definitions/testing-floors.md` Rule 2. The
design cited both as open.

**The charter.**

1. **Citation truth.** Every file §2 cites is unchanged since `cf7f449` except
   `docs/arcs/crypto-primitives-arc.md` (two one-line cell edits, K17 and K59,
   no line moved), `docs/arcs/parts/crypto-primitives-K24.md` (its `test-floor`
   citations, `:101` and `:191` unmoved) and `records/findings.md` (rows appended
   at its end, so FD-54, FD-86, FD-95, FD-99 and FD-101 hold their lines).
   `lib/crypto/` now holds E220's three modules besides the three §2 listed
   (FIX 1). The quote at KEYAKV2:1523-1526 resolves word for word. Each new pin
   citation resolves: KEYAKV2:580-581 (a knot when Π > 1, or at Π = 1 when
   forgetting is requested), :687 (`if (Π > 1) OR (forget = T) then
   Motorist.MakeKnot()`), :99-100 (a session's tag over every message since its
   start), KCABUSE:179 (CommitKey's commitment string beside an encryption key).
2. **Phantom feature.** `grep -rli 'duplex\|keyak\|motorist' lib/ prog/`
   returns nothing on 2026-10-14. No SPEC holds a keyed mode. No bank names one.
3. **Shape honesty.** Axis 1 and Axis 2 stand as audited. Axis 3 lists four
   shapes, each cited, and K-com is now the ruled one (FIX 4). The structural
   point is no new shape: `:725` asks for it inside Shape A, and Shape A now
   states it (FIX 3).
4. **Decision discipline.** Q3 and Q14 were NEEDS-AUTHOR and are RESOLVED on
   their rulings, each cited. Q5 cited `:675` as `unreviewed` (FIX 6). Q21
   deferred to `K15`, which `:702` closes; it is RESOLVED on Rule 2 at
   `docs/definitions/testing-floors.md:115-124`, with `:702` cited as the same
   ground applied to the permutation and kept to its subject (FIX 7). No answer
   to an open call was taken inside this run.
5. **Mint packet soundness.** The band reads `UNASSIGNED`, which bundle §6
   requires. E243 is the highest number catalogued, and every `E#` §6 names is
   minted. Both rows are complete, with no cell holding a `|`. The one-element
   reason holds, and the committing pair joins it, since it reads the session's
   N and wraps the same core.

**The open calls, tested against the mint text.**

- `:682` (restart). Under either option the token still yields a value `v`;
  the SUV block has `192 − 40 − 5 − 2 = 145` B for it, so no answer moves P3 or
  row 10. The byte of `d-commit` follows `K23`'s extension rule: `0x44` if
  `d-epoch` is left unwritten, `0x45` otherwise (`K23:192`). That byte is
  `E207`'s, and the mint text names the arm alone.
- `:683` (the failure cap). Q12 states the binding budget as failed checks at
  `S/2^τ` and leaves its value to the profile. The module's form is the same
  at either cap.
- `:686` (the keyed snapshot). Shape A absorbs key and SUV in one call as
  published, so the module needs no snapshot under either option. A kept
  snapshot is `K44`'s element and reorders over this one.
- `:696` and `:724` stay deferred as Q19 and Q20 state, and neither changes
  this module.

None gates the mint. All of them gate the build through `K30`, `K44` and
`K26`, which §6's waits-on line already carries.

**FIXes applied in place.**

1. §2: `lib/crypto/` also holds `prim.chiral`, `shamir.chiral` and
   `shamir-refresh.chiral` (E220), none a keyed mode. A re-read line dates the
   section's refresh.
2. §2: two rows added for `:725` and `:701` as ruled; the FD-101 row reads
   "ruled"; the E206 row carries `:675`'s ruling; the speed row states Lake's
   own figure, 3.82 and 2.80, puts 1.63 and 0.82 on instances the tree does not
   build, and hands the multi-stream figure to `K14`.
3. §1, §3 item 8, §4 Shape A, Q3: Π is one named constant at 1. The Engine's
   loops, the SUV's diversification bytes and GetTag read it, and Motorist.Wrap
   keeps its knot condition `(Π > 1) OR forget` as published. Shape A had
   folded the Engine at Π = 1 with the two bytes hard-kept, which left Ocean a
   restructure, the form `:725` refuses. Since at Π = 1 a knot runs only on
   forget (KEYAKV2:580-581), MakeKnot is built and gated by row 11, and the
   entries pass forget as false.
4. §3 item 7, §4 Axis 3, Q14: K-com designed in place as `:701` rules. The block
   is `derive` under `d-commit` over `enc(d-commit) ‖ K ‖ N`, N being P3's
   `enc(u) ‖ v`, so H(label, key, nonce) binds the seal's label, key and token
   value in one SHAKE256 call. `seal-committed` writes it before the cryptogram,
   and `open-committed` checks it before any session starts and names the
   commitment in its refusal. 32 B gives 128-bit key commitment (FD-101 §7 (i)).
   The axis's three other shapes stay as the record of what the ruling chose
   among.
5. §5 NEEDS-AUTHOR: N1 and `:701` read ruled; the open calls are listed with
   the question each reaches; the `status: blocked` paragraph is replaced.
6. Q5: `:675` is ruled, the carrier named with its three pieces.
7. Q21: RESOLVED on Rule 2, as check 4 above states.
8. §6: the committing pair joins the element; E221 becomes E243; the catalog
   row names the pair and Π; the ledger row names the Engine, the knot and the
   pair, and reads "waits on" the ruled record in place of "blocked on" an open
   call; row 1 gains the Π = 2 mutant; rows 11 to 14 are added; size, waits-on
   and owed revisits are brought current.
9. Research owed and Q13: K19-R3 now bears on the plain wire seals alone.
   `KO7` landed mid-run as FD-127 (`records/findings.md:4249`, `76721a2`), and
   Q13 now states its per-item cost, τ/8 B and at least one call, from parts 2
   and 3. FD-127 agrees with Q11 and Q13 as designed and changes no gate row.

**Mutant coverage of the new rows.** Row 1's Π = 2 changes `enc8(Π)` in the one
KAT block, so the state differs and row 1 convicts it. Row 11: with MakeKnot a
no-op, or the condition read as `Π > 1` alone, forget true and forget false give
one tag, and the row goes red. Row 12 compares bytes against SHAKE256 of the
stated input, so each of its four mutants changes the block. Row 13: with the
check skipped, a flipped block under the right key opens, and the row goes red.
Row 14: a block computed without the key matches under the second key, the
refusal comes from the tag, and the row, which asks for the commitment as the
cause, goes red. Rows 8 and 9 still convict nothing today, as §7 states.

**FLAGs (author tier).** None blocking, and none new. The reading in FIX 3,
that `:725`'s *"never a restructure"* keeps the published knot condition and so
builds MakeKnot at Π = 1, is the audit's, from KEYAKV2:687, and open to the
author's veto.

**Prior art.** The ruled form is CommitKey's commitment string carried beside an
unchanged encryption key (KCABUSE:179; FD-101 §6), its value a hash of key and
nonce under a label of its own. FD-101 §6 records that the padding fix fails on
a full-state duplex, and §7 (iii) that a value absorbed before the tag does not
answer §5, which is why the block sits outside the state. No new query was run.
`KO7` arrived mid-run as FD-127, which pins OAE2HRRV and RUPABLMMY for the
batch: release per verified segment is the online-AE model (part 4).

**Owed outside this file** (text in the run's report): the arc cell `:220` and
`:639`'s speed sentence; `E207`'s `d-commit` arm and `x-seal`'s `TagLen`; `K36`
for the commitment as released output; `K14`'s measurement; `K23` for P3;
`key-custody/KC14` for the lock sites.

**Next step.** `pack.py crypto-primitives/K19 --mint`, run by the orchestrator.

## 9. Design re-audit of CP-52, 2026-10-14

`pipeline-audit` at DESIGN level, bounded to what the revisit at `fd257fe7`
(CP-52, against FD-132 and FD-133) added: §5 Q4's core, gate rows 1, 9, 11, 15
and 16 with their mutants, the amended catalog and ledger rows, and the call now
at `records/author-calls.md:738`. §8 stands for everything else. **Verdict:
PASS.** E244 is minted already, so no flip runs.

**The pins, re-read at their lines.**

- KEYAKMOTOR:694-699: the SUV injected (`:694`), the knot on forget
  (`:696-698`), then `Motorist_HandleTag` (`:699`). Forget knots after the SUV
  and before T(0), as Q4 says. `:688-703` is `Motorist_StartEngine` whole, and
  `:700-701` set `riding` only on a true result.
- KEYAKMOTOR:670-674: `memcmp` against the received tag; on a mismatch the
  phase goes `failed` and the call returns false. `:659` and `:664` both call
  `Engine_GetTags`, at length 0 and at `TagLength`, so the SUV block's last call
  runs with or without T(0), and T(0) costs no call of its own.
- KEYAKSUPENC:31-33: `LakeKeyak_Initialize(&instance, k, 16, npub, 150, 0, 0,
  0, 0)`, one `LakeKeyak_Wrap` with unwrap 0 and forget 0, `clen = mlen + 16`.
  `:51` is the opening side, the same call with unwrap 1 and both other flags 0
  (FIX 5).
- KEYAKGEN:463-567: the global under a 0 B key and nonce, all three flags false
  (`:463`); the four loops (`:466-475`, `:477-501`, `:503-528`, `:530-548`),
  keys 16 to 32 B at `:466`, nonces 0 to `MaxNoncelength` at `:467`, which
  KEYAKH:145 sets at 150; start tags absorbed only when made (`:56-62`), each
  ciphertext and tag after (`:429-430`); the final empty wrap (`:551`), the
  compare (`:557`), six modes (`:567`). Loop 1 feeds the literals `ABC` and
  `DEF` (`:474`), which row 9 read as the byte function's (FIX 3).
- KEYAKUNIT:146: Lake's default global tag in the `#else` branch of `:104`,
  `NONCE_200` commented out at `:29`; `:114` is that build's.
- KEYAKINIT:41 admits a key up to `Lk − 2` = 38 B and a key and nonce together
  up to 188 B. Q4's 0 or 16 to 32 B and 0 to 150 B are narrower, by Q4's own
  rule that the core admits no length no vector reaches. KEYAKV2:1001-1002
  gives 150 B as the one-block bound, and KEYAKV2:1006 the `min(c/2, |K|)`
  claim Q4 reads as zero at a 0 B key. KEYAKV2:799 gives `Rs − 16` B of
  plaintext in the first fragment with T(0), and KEYAKV2:777, :798 the EOM of
  16 and of 255 that row 1's start-tag mutant changes.

**The charter, over CP-52's text.**

1. **Citation truth.** Every pin line above resolves. FD-132 sits at
   `records/findings.md:4358`, FD-133 at `:4391`, and the sections Q4, Q18 and
   rows 9 and 15 cite carry what they are cited for (FD-133 §1 the opening
   compare, §2 the cost, §4 the `memcmp`, §5 KEYAKSUPENC). UNS-55 is
   `records/lenses/unspoken.md:759-771`. `docs/arcs/enforcement-arc.md:607` is
   `N53`, `designed`; `:608` is `N54`, `open`, blocked on `N53`, its open
   question 2 the kept def. `docs/arcs/crypto-primitives-arc.md:1407` is `K72`,
   whose owed line names the load-time refusal of any non-judge importer with
   `N53` and `N54`. One reading was wrong (FIX 3).
2. **Phantom feature.** `grep -rli 'duplex\|keyak\|motorist' lib/ prog/` still
   returns nothing. The core is unbuilt. §2 missed one built neighbour of
   Q4's route: `E219`'s owner-based census refuses a crypto extent's reference
   to a symbol owned outside an allowed set, over a resolved blob and
   independent of blob order (`lib/evidence/user-refusal.chiral:7-11`,
   `:144-155`; phase 44 at `tools/test/run-tests.sh:399`; ENFORCED per
   `docs/arcs/parts/enforcement-N53.md:55`). It builds no load-time refusal,
   so Q4's dependency on `N53`, `N54` and an unrostered importer refusal is no
   phantom. It does mean row 16 has a runnable form today. Q4 now names it
   (FIX 7); whether row 16 takes it is F2.
3. **Shape honesty.** The core is no new shape: Shape A always had a core
   beneath its entries (§4 Axis 1), and CP-52 states its inputs. The route
   lists two forms, the importer refusal and the kept def, each cited; the
   census is a third, now named.
4. **Decision discipline.** Q4 stated the plain seals' start-tag flag as false
   while calling the choice the author's, with no pointer to the filed row. It
   now reads false until `:738` rules, and the NEEDS-AUTHOR line names `:738`
   (FIX 1, FIX 2). No answer to `:738` was taken. Q18 stays DEFERRED(`K54`)
   with a second named site.
5. **Mint packet soundness.** The catalog row at `docs/elements/catalog.md:675`
   and the ledger row at `docs/elements/ledger.md:497` match §6's text byte for
   byte with E244 for `E<NN>`. Two statements in the catalog row read wider
   than Q4: *"sealing it returns the start tag T(0)"* holds only with the flag
   set, and *"reachable from the entries' module and the gate's judge alone"*
   is the tree's convention until the boundary's route lands, which Q4 states
   and the row does not. Both are owed to the catalog, outside this surface.

**The gate rows.**

- **Row 1.** Its two new mutants change the KAT's one block: a start tag taken
  writes EOM 16 for 255 on the SUV block, and a knot at start adds a call. Both
  convicted. KEYAKSUPENC:51 added for the opening side (FIX 5).
- **Row 9.** Each listed mutant reaches the global tag: dropped start tags
  remove metadata wraps the global absorbs; an ignored start forget and a knot
  after T(0) change every forget-true T(0) and ciphertext; a refused 0 B key
  cannot start the global; the first fragment left at `Rs` shifts every
  tag-true session's ciphertext. **Is the pin's expected tag sound at rank 2?**
  Yes. Rank 2 asks for a reference outside both legs
  (`docs/definitions/testing-floors.md:322-370`), and the tag is XKCP's
  published expectation, which neither the module nor its judge produces. The
  admission test holds: the pin is tracked, no build writes it, 16 B is its own
  digest in the gate file, and the minting oracle is XKCP's own unit test at
  `a41913e`, which asserts it at KEYAKGEN:557, pinned 2026-10-14 (criterion 4).
  A local build is a check on the anchor and no condition of the rank. What it
  costs to skip: a first red row cannot tell a module defect from a stale
  anchor, and names no session (FD-132 §8). XKCP builds on CPU with the egress
  this host has, and under `UT_OUTPUT` writes the transcript (KEYAKGEN:456-458),
  so the row now owes that run before a red is read as the module's (FIX 6).
  Mode 0 alone is sound: `:567` asserts one expected tag across all six modes,
  so mode 0 must produce it.
- **Row 11.** The T(0) clause needs the start-tag flag set to have a T(0) to
  compare (FIX 4). Then an ignored start forget gives one T(0) and the row goes
  red. A knot moved after T(0) passes row 11 and is row 9's to convict.
- **Row 15.** A skipped compare starts a session on a flipped T(0), and a
  compare left to the first unwrap starts one too; the row asks for no session,
  so both go red. Constant time is no row's: Q18 defers the compare's form to
  `K54`.
- **Row 16.** It cannot go red until `N53` and an importer refusal no row holds
  land. It belongs in the packet: the tree declares rows that wait on a carrier,
  row 8 on PRB-113 and row 2 on an entry that takes a parameter, and counts none
  until it runs (§7, §8). Leaving it out would leave Q4's boundary claim with no
  row at all. Unlike row 8's carrier, a census of the class it needs is built,
  which is F2.

**`:738`, against the mint.** The catalog and ledger rows are silent on the
plain entries' start-tag flag, and under either option the core, its two flags
and rows 1, 9, 11 and 15 stand. Option (a) adds T(0) to the plain `seal` and
`open`, which moves rows 3, 4 and 10 in the SPEC (a flipped T(0) refused at
start, the first fragment at `Rs − 16`) and `E212`'s site row, which Q9 already
owes a revisit. So `:738` gates the entries' SPEC step and that revisit, and
not the mint, as Q4 says. One residue for the row itself: its *"16 B per
one-shot `seal`"* holds at τ = 128; an `x-seal` at `TagLen` 64 (Q9) carries an
8 B T(0) under FD-133's τ/8, a width no vector reaches.

**FIXes applied in place.**

1. Q4: the plain seals pass the start-tag flag false until `:738` rules, the
   call named at its line.
2. §5 NEEDS-AUTHOR: the T(0) call names `records/author-calls.md:738`.
3. Row 9: loop 1's metadata and plaintext are the literals `ABC` and `DEF`
   (KEYAKGEN:474); the byte function feeds every key, nonce and loops 2 to 4.
4. Row 11: the start-forget clause runs with the start-tag flag true.
5. Row 1: KEYAKSUPENC:51, the opening side's flags.
6. Row 9: the anchor's minting oracle and date under criterion 4, and the local
   XKCP build owed before a red is read as the module's.
7. Q4: `E219`'s owner census named as the built neighbour of the route, with F2
   holding the choice.

**FLAGs (author tier).** None blocking.

- F2, new, non-blocking, reaching gate row 16 at the SPEC: *"Gate row 16 can go
  red today as a suite-time census over `evidence/blob-owner`, `E219`'s form at
  phase 44: any extent other than the entries' module and a judge under
  `lib/evidence/` that references a core-owned name fails the suite. `K72`'s
  owed line asks for a load-time refusal with `N53` and `N54`, and UNS-55 asks
  that the core be inexpressible elsewhere, which a suite run does not give
  code outside the tree. Does row 16 take the census now beside the load-time
  refusal it keeps waiting on, or wait for the load-time refusal alone?"*
  The session's reading: both, the census as row 16a convicting the tree's own
  modules from the core's first build, the load-time row unchanged. A census
  is complete for what the suite sees and does not stand in for the refusal.

**Prior art.** The designers put T(0) at session setup so no unwrap starts
without a legitimate session (KEYAKV2:248-250, FD-133 §1), and XKCP builds it at
KEYAKMOTOR:688-703. For the boundary the tree's own precedents are `E219`'s
census and `K72`'s owed load-time refusal. No external query was run.

**Owed outside this file.**

- `docs/elements/catalog.md:675`: *"sealing it returns the start tag T(0)"*
  read as *"with the start-tag flag set, sealing returns the start tag T(0)"*;
  the reach clause marked as convention until `N53`, `N54` and the importer
  refusal land.
- FD-132 §4 (`records/findings.md:4358` block): *"Every byte comes from one
  function"* excepts loop 1's `ABC` and `DEF` (KEYAKGEN:474).
- `records/author-calls.md:738`: its *"16 B per one-shot `seal`"* is τ = 128's;
  a 64-bit `x-seal` carries 8 B.
- Queue ask 13 (the importer refusal) gains F2's census as a candidate first
  form.

**Next step.** The orchestrator relays F2 with the batched calls and the owed
edits above; E244's next stage is `design-to-spec`, whose entries' step waits on
`:738` and whose core step does not.
