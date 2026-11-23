---
row: crypto-primitives/K58
arc: crypto-primitives
title: the ChaCha20-Poly1305 AEAD of RFC 8439 §2.8. **The problem it solves**: one seal that hides and authenticates under a 256-bit key and a 96-bit nonce, on the pair's two assumptions and none of Keccak's. Its one-time key is ChaCha20's counter-0 block (`lib/crypto/poly1305.chiral:209-210`), so the composed tag's bound is Poly1305's with ChaCha20 standing in as a PRF: AEADLIMITS:486-498 gives the integrity advantage v(L+1)/2^103 as a reduction to Poly1305, and the composition analysis it rests on (AEADLIMITS:942-944) holds no pin, `KP1`. The row holds the built composition to this arc's requirements. **The nonce** comes from `K30`'s cell: RFC8439:996-999 makes it unique under one key and never random, RFC8439:1430-1433 states what a repeat loses, and today the seal takes it from its caller (`lib/crypto/poly1305.chiral:213`). **The key** is under `K36`'s index (E214), its ciphertext and tag indexed by the key's binding and the domain. **The limits** are stated numbers: the cap on failed verifications from AEADLIMITS:500, set against `K30`'s question 3 on forgery per key, and P_MAX at RFC8439:1212-1213. **The tag check** is constant time, RFC8439:1477-1479, which `te-fold` shapes (`lib/crypto/poly1305.chiral:223-230`) and `K54` checks. **Requirement 1**: the translation `docs/translations/aead-chacha20-poly1305.md` is `draft` with its known-gaps slot UNRUN (`:22`), and it owes that slot and `pipeline-audit` at TRANSLATE level. **Requirement 3**: RFC 8439 §2.8.2 and Appendix A.5 as declared data under `K24`. Build ownership is unchanged: `N1` built it and keeps it ⚑ **WIDENED 2026-10-04, CP-33.** This AEAD does not commit to its key: a ciphertext and tag that verify under two chosen keys can be built, from memory and unpinned, the partitioning-oracle literature `records/findings.md:2808` lists unfetched. So no lock that `key-custody/KC14` makes rests on this AEAD alone, and where one does, `K19`'s key-commitment candidates apply here. Research owed: `KG2`
kind: tool
origin: bind
req: 1, 3, 4, 7, 8
status: blocked
needs-author: [Q21]
updated: 2026-11-22
---

# crypto-primitives/K58: the ChaCha20-Poly1305 AEAD of RFC 8439 §2.8. **The problem it solves**: one seal that hides and authenticates under a 256-bit key and a 96-bit nonce, on the pair's two assumptions and none of Keccak's. Its one-time key is ChaCha20's counter-0 block (`lib/crypto/poly1305.chiral:209-210`), so the composed tag's bound is Poly1305's with ChaCha20 standing in as a PRF: AEADLIMITS:486-498 gives the integrity advantage v(L+1)/2^103 as a reduction to Poly1305, and the composition analysis it rests on (AEADLIMITS:942-944) holds no pin, `KP1`. The row holds the built composition to this arc's requirements. **The nonce** comes from `K30`'s cell: RFC8439:996-999 makes it unique under one key and never random, RFC8439:1430-1433 states what a repeat loses, and today the seal takes it from its caller (`lib/crypto/poly1305.chiral:213`). **The key** is under `K36`'s index (E214), its ciphertext and tag indexed by the key's binding and the domain. **The limits** are stated numbers: the cap on failed verifications from AEADLIMITS:500, set against `K30`'s question 3 on forgery per key, and P_MAX at RFC8439:1212-1213. **The tag check** is constant time, RFC8439:1477-1479, which `te-fold` shapes (`lib/crypto/poly1305.chiral:223-230`) and `K54` checks. **Requirement 1**: the translation `docs/translations/aead-chacha20-poly1305.md` is `draft` with its known-gaps slot UNRUN (`:22`), and it owes that slot and `pipeline-audit` at TRANSLATE level. **Requirement 3**: RFC 8439 §2.8.2 and Appendix A.5 as declared data under `K24`. Build ownership is unchanged: `N1` built it and keeps it ⚑ **WIDENED 2026-10-04, CP-33.** This AEAD does not commit to its key: a ciphertext and tag that verify under two chosen keys can be built, from memory and unpinned, the partitioning-oracle literature `records/findings.md:2808` lists unfetched. So no lock that `key-custody/KC14` makes rests on this AEAD alone, and where one does, `K19`'s key-commitment candidates apply here. Research owed: `KG2`

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.
>
> The heading is the roster cell, quoted whole by the scaffold. In short: the
> ChaCha20-Poly1305 AEAD of RFC 8439 §2.8, the built composition held to the
> arc's requirements.

## 1. The obligation

- **The row:** the built AEAD composition (`lib/crypto/poly1305.chiral:187-259`)
  answers to a native gate of its own. That gate holds RFC 8439's two AEAD rows,
  §2.8.2 and A.5, read in place from the pin and opened at their nonces. It holds the round trip and the
  tamper refusals as laws over the module's own seal and open. It holds a
  mutant set in which every mutant of the composition turns a row red or is
  recorded as a finding. The element's SPEC states the limits as numbers:
  P_MAX as the instance of the stream refusal `K57` owns, and the cap on
  failed verifications from AEADLIMITS:500 as a formula whose probability is
  the author's. It states that the AEAD does not commit to its key. Each other
  requirement the cell names is routed to its owner, and this design measures
  what that leaves.
- **The rewire:** this row moves `aead-seal` and `aead-open`
  (`lib/crypto/poly1305.chiral:217-259`) onto `K55`'s one-time-key record and
  `K57`'s typed key and nonce, landing after both (`records/author-calls.md:714`,
  ruled 2026-10-06, option (a)). The seal's one-time key comes from
  `otk-chacha0`, which spends `K30`'s token, and the open's from
  `otk-chacha0-open` (`docs/arcs/parts/crypto-primitives-K55.md:233`,
  `:239-242`). The gate's rows hold across the move. ⚑ 2026-10-14: this row
  changed no line of the module, and `K55` Q9 and this design's Q10 each
  deferred the move to the other; `:714` gives it to this row.
- **Serves:** requirement 3 of [[arcs/crypto-primitives-arc]]
  (`docs/arcs/crypto-primitives-arc.md:107`), *"Correctness is checked by laws
  and by a differential, beside the vectors."* Requirements 1 (`:98`), 4
  (`:135`), 7 (`:145`) and 8 (`:162`) are disposed in §5, since each has
  another owner or another stage.
- **Goal:** [[goals/own-web]], condition 4 (`docs/goals/own-web.md:46`).

## 2. What the tree holds

Measured 2026-10-04. The bank comes first: a feature that is one thing elsewhere
is here a sum of shards, each in its own home, usually mostly built.

- **Bank:** [[banks/verification]] (`docs/banks/INDEX.md:33`), since the row is
  mostly a gate, as for `K56` and `K57`. The Python oracle is cut, so every
  expected byte is the RFC's, and Rule 2
  (`docs/definitions/testing-floors.md:115-127`) prices a differential by its
  ratio. No bank covers an AEAD. The composition is one section of one module
  and needs none. The nonce's carrier is `K30`'s and the one-time key's is
  `K55`'s. Each is a designed row, and neither is a bank.

**The composition.** All of it sits in `lib/crypto/poly1305.chiral`, a pure
module `(cat A)` (`:22`) that imports `crypto/chacha` (`:17`).

| what exists | where | rung | reached by |
|---|---|---|---|
| `le-u64`, a length as eight LE bytes | `:189-190` | IMPLEMENTED | `pl-mac-data` |
| `pad16`, zero-pad to 16 | `:194-199` | IMPLEMENTED | `pl-mac-data` |
| `pl-mac-data`: padded aad, padded ct, both lengths | `:202-206` | IMPLEMENTED | `aead-seal`, `aead-open` |
| `pl-otk`, the first 32 bytes of the counter-0 block | `:209-210` | IMPLEMENTED | `aead-seal` `:224`, `aead-open` `:253` |
| `aead-seal`: the stream from counter 1, the tag appended; key and nonce are `Bytes` from the caller; empty Bytes when `cc-args-ok` fails or the stream comes back short | `:217-225` | IMPLEMENTED | `tools/test/crypto.sh:211` (G4) |
| `OpenR`, `op-ok` or `op-bad` | `:228` | IMPLEMENTED | `aead-open` |
| `te-fold` and `tag-eq`: sixteen byte pairs XORed, folded by `bor`, one test | `:232-236`, `:238-239` | IMPLEMENTED | `aead-open` `:253` |
| `aead-open`: a blob shorter than 16 or a key or nonce `cc-args-ok` refuses is `op-bad`, the tag checked, decryption only on a match | `:245-259` | IMPLEMENTED | `crypto.sh:215`, `:219` (G5, G6) |
| the key and nonce length contract, in prose | `:3-9` | comment only; checked at run time by `cc-args-ok` (`lib/crypto/chacha.chiral:56-59`) | `aead-seal` `:219`, `aead-open` `:247` |

⚑ 2026-10-14: this table cited the seal at `:213-216`, `OpenR` at `:219`, the
compare at `:223-230` and the open at `:234-245`, with no length check. The
PRB-115 fix (`records/lenses/problems.md:1616`, `FIXED`) moved them, committed
in `2e20161` on 2026-10-06: `chacha-block` refuses a key that is not 32 bytes, a
nonce that is not 12 and a counter outside [0, 2^32) by returning empty Bytes,
and the seal and the open pass that refusal on.

A grep for `aead-seal` and `aead-open` under `lib/`, `prog/` and `tools/` finds
`poly1305.chiral` and `tools/test/crypto.sh` and nothing else. No program seals
with it.

**The gate, phase 31** (`tools/test/run-tests.sh:367`, `tools/test/crypto.sh`):
- G4: `aead-seal` on §2.8.2, all 114 ciphertext bytes and the 16 tag bytes
  (`crypto.sh:359`).
- G5: `aead-open` on that blob returns the plaintext (`:362`).
- G6: with ciphertext byte 0 flipped, the open returns `op-bad` (`:365`).

No mutant of the composition runs. M1 is ChaCha20's (`:284-316`) and M2 is
Poly1305's (`:368-398`). A.5 runs nowhere: `grep -n 'A\.5\|2331' tools/test/crypto.sh`
returns nothing.

**The pin.** `.planning/sources/RFC8439.txt` holds:
- §2.8, the construction (`:1093`), and §2.8.1, its pseudocode (`:1239-1256`).
- The RFC 5116 parameters (`:1207-1220`): K_LEN 32, P_MAX 274,877,906,880,
  A_MAX 2^64 − 1, N_MIN = N_MAX = 12, C_MAX = P_MAX + 16.
- §2.8.2, the seal row (`:1258-1368`).
- A.5, the open row (`:2331-2495`): key, nonce, aad, a 265-byte ciphertext, the
  received tag, the one-time key, the MAC input, the calculated tag and the
  plaintext.
- The nonce rule (`:996-999`), what a repeat loses (`:1430-1433`), the
  constant-time compare (`:1477-1480`) and the ban on truncation
  (`:1483-1484`).

`xlat.sh check docs/translations/aead-chacha20-poly1305.md` exits 0 with 13
citations resolved, run this session.

**Measured this run.** The probes are under
`/root/.claude/hermes/cache/scratch/k58probe/`. Each was run by `timeout …
bin/chirality run <file>`, and its exit status is read as the result.
`base.prog` copies the composition (`:194-245`) under an `x` prefix, over the
real `chacha-xor`, `chacha-block`, `poly1305-mac`, `le-u64`, `pl-zeros` and
`pl-at`. It reads every vector from the RFC's hex and scores eight rows. The
exit status is Σ 2^(r−1) over the rows that pass.

| row | what | source |
|---|---|---|
| r1 | seal §2.8.2, all 130 bytes | `RFC8439:1263-1368` |
| r2 | open A.5 → `op-ok` with the 265-byte plaintext | `RFC8439:2359-2495` |
| r3 | seal A.5's plaintext → A.5's ciphertext and tag | the same |
| r4 | §2.8.2 blob with ciphertext byte 0 flipped → `op-bad` | G6's row |
| r5 | §2.8.2 blob with the tag's last byte (index 129) flipped → `op-bad` | new |
| r6 | §2.8.2 blob with aad byte 0 flipped → `op-bad` | new |
| r7 | the §2.8.2 blob cut to 15 bytes → `op-bad` | new |
| r8 | the empty plaintext under empty aad, sealed then opened → `op-ok`, empty | new |

**base: exit 255, all eight pass.** A.5 had never run in the tree, and it
matches in both directions. The composition needs no fix for its vectors.

*The round-trip law.* `rt.prog` checks open(seal(p)) = p under A.5's key and
nonce, for prefixes of A.5's plaintext at lengths 1, 15, 16, 17, 63, 64, 65 and
129, each under A.5's aad and under the empty aad. **Exit 255: all hold.**

*Mutants.* Each `mN` differs from `base.prog` by one edit, checked by `diff`.
The round-trip column is the same edit applied to `rt.prog`.

| probe | edit | base rows | round trip | verdict |
|---|---|---|---|---|
| m1 | the seal's stream at counter 0 | 250: r1, r3 red | 0, red | red |
| m2 | the two length fields swapped | 248: r1, r2, r3 red | not run | red |
| m3 | aad not padded | 248 | not run | red |
| m4 | the seal's MAC taken over the plaintext | 250: r1, r3 red | 0, red | red |
| m5 | the compare returns true | 199: r4, r5, r6 red | not run | red |
| m6 | the compare reads 8 of 16 bytes | **239: r5 alone red** | 255 | red **by r5 alone**; r4, G6's row, stays green |
| m7 | aad dropped from the MAC input | 248 | not run | red |
| m8 | the open's stream at counter 0 | 253: r2 alone red | 0, red | red |
| m9 | ciphertext not padded | 248 | 255 | red by the vectors alone |
| m10 | the `< 16` guard on the blob's length dropped | **255** | not run | **survives every row** |
| m11 | the aad length field dropped | 248 | not run | red |

The rows that tamper with the RFC's blob (r4 to r6) go red only under the two
compare mutants, m5 and m6, which leave the vectors green. A mutant that
changes the MAC already fails the blob's own tag, so those rows still read
`op-bad` under it. The session's reading is that a tamper law reaches further
only when built on the module's own seal, which `rt.prog`'s form allows. No
probe here ran that form. ⚑ **Audit reading, 2026-10-04, unmeasured.** The
seal and the open share one MAC input, so a mutant of `pl-mac-data` is
symmetric and a tamper on the module's own blob convicts it only where the
mutant drops the tampered field: an aad flip under m7. m2, m3, m9 and m11 keep
every field in the MAC and stay green under that law.

*Re-run by the DESIGN audit, 2026-10-04, same command.* base 255, `rt` 255,
m1 250, m2 248, m3 248, m4 250, m5 199, m6 239, m7 248, m8 253, m9 248,
m10 255, m11 248; `rt1`, `rt4`, `rt8` 0; `rt6`, `rt9` 255; `sl` 117; `g`,
`g10` 3; `v`, `v10` 161. Each `.out` was empty, so no exit is a runtime error
read as a score. The probe directory's `results.txt` records m7 as exit 1:
that build failed (`m7.out`, *"load: unknown name e0"*), and the re-run built
and scored 248, so the table's m7 row stands on the re-run.

*m10, read further.* `g.prog`, `v.prog` and `v10.prog` open 15-byte blobs, one
a prefix of a sealed empty message and one its suffix, with and without the
guard. Every case returns `op-bad` (exits 3, 3, 161, 161). `sl.prog` asks what
the unguarded path computes. On a 15-byte buffer, `bslice s 0 -1` has length 0
and `bslice s -1 15` has **length 16** (exit 117). Without the guard, a short
blob's "tag" is sixteen bytes that start one byte before the buffer. The output
stays `op-bad` except with probability about 2^-128, so no output row convicts
m10. What it changes is a read outside the buffer, of the kind
`records/lenses/problems.md` PRB-47 recorded for `str-sub` (`:660-664`) and
PRB-115 recorded for the key. ⚑ **Audit, 2026-10-04.** The slice at a negative
start is a live defect of `nb-bslice`, not of the AEAD: `aead-open`'s guard at
`:236` keeps the built composition off it. It is the case
`docs/arcs/parts/diagnostics-L5.md:99` measured for `str-sub` at start −2 and
recorded as having no lens row, and `records/author-calls.md:97` rules that an
out-of-range `nb-bslice` request traps, which `diagnostics-L5.md:602` reads as
covering `i < 0`. The trap is unbuilt. Once it lands, m10 traps on r7 and is
convicted, so m10 survives only while that ruling is unbuilt. Unmeasured: a
blob of length 0 without the guard slices from 16 bytes before the payload,
which passes the cell's length word.

**Re-measured 2026-10-14, on the live module.** The 2026-10-04 probe directory
no longer exists. `k58-revisit/gen.sh` writes `live.chiral` with A.5's fields
read from the pin (`RFC8439:2360-2361`, `:2364-2380`, `:2383`, `:2386`,
`:2389`, `:2479-2495`), and the probe calls the module's own `aead-seal` and
`aead-open`, with no copy. `k58-revisit/mut.sh` builds each mutant over a
scratch copy of `lib/` with one `sed` edit to `poly1305.chiral`, refused when
the edit changes nothing, under `CHIRALITY_NO_CACHE=1`. Without that variable
the resolver's in-process cache served the first mutant's module to every later
one, and all fourteen scored 249. The exit is Σ 2^(r−1) over passing rows.

| row | what |
|---|---|
| r1 | open A.5 at its nonce → `op-ok`, the 265-byte plaintext |
| r2 | seal A.5's plaintext → A.5's ciphertext and tag |
| r3 | the round trip at 0, 1, 15, 16, 17, 63, 64, 65, 129 bytes, under A.5's aad and under the empty aad |
| r4 | the module's own A.5 blob, the tag's last byte flipped → `op-bad` |
| r5 | the module's own blob, aad byte 0 flipped → `op-bad` |
| r6 | the own blob cut to 15 bytes → `op-bad` |
| r7 | a 31-byte key: the seal returns empty and the open `op-bad` |
| r8 | the own blob, ciphertext byte 0 flipped → `op-bad` |

**base 255**, and a control with the tag's first byte changed in the probe's
expected side scores 124 (r1 and r2 red). The mutants, at the live lines:

| probe | edit | exit | red rows |
|---|---|---|---|
| m1 | the seal's stream at counter 0 (`:222`) | 249 | r2, r3 |
| m2 | the two length fields swapped (`:206`) | 252 | r1, r2 |
| m3 | aad not padded (`:204`) | 252 | r1, r2 |
| m4 | the seal's MAC over the plaintext (`:224`) | 249 | r2, r3 |
| m5 | the compare returns true (`:236`) | 103 | r4, r5, r8 |
| m6 | the compare reads 8 of 16 bytes (`:234`) | 247 | r4 alone |
| m7 | aad emptied in the MAC input (`:204`) | 236 | r1, r2, r5 |
| m8 | the open's stream at counter 0 (`:255`) | 250 | r1, r3 |
| m9 | ciphertext not padded (`:205`) | 252 | r1, r2 |
| m10 | the `< 16` guard dropped (`:247`) | 255 | none |
| m11 | the aad length field dropped (`:206`) | 252 | r1, r2 |
| m12 | the seal's `cc-args-ok` test dropped (`:219`) | 255 | none ⚑ *2026-10-15: leaves with `E253` step 1, which replaces the test by the two parses (`docs/arcs/parts/crypto-primitives-K57.md:264`, CP-76)* |
| m13 | the seal's short-stream test dropped (`:223`) | 255 | none ⚑ *2026-10-15: under `E253` step 1 the seal cases `cx-ok` and `cx-wrap` where it compared lengths (`K57.md:264`), and a dropped test has no spelling, since the case names both arms and `cx-wrap` carries no output. The successor is the `cx-wrap` arm's refusal edited, reached only past P_MAX at counter 1, so no row convicts it, as none convicts m13; §7* |
| m14 | the open's `cc-args-ok` test dropped (`:247`) | 255 | none ⚑ *2026-10-15: leaves with `E253` step 1, as m12 does* |

Three readings follow. The audit's reading of 2026-10-04 holds as measured: a
tamper law on the module's own seal convicts m7 by its aad flip, and m2, m3, m9
and m11 are red only at a vector row. **No mutant is red at the seal vector
row alone**: each one red at r2 is red at r1 or r3. m12 to m14 survive because
the guards repeat one another: `chacha-block`'s own refusal reaches the seal
through `:223`, and under m14 a short key gives `pl-otk` an empty block to slice
32 bytes from (`:210`), the `j > len` case of `records/author-calls.md:97`,
whose tag then fails. All three test lengths that `K57`'s typed key and nonce
carry in their type, so under the rewire each has no spelling. ⚑ *2026-10-15: m12 and m14 test the key and nonce lengths; m13 tests the stream's refusal, which `E253` types as `cx-wrap`, and its successor keeps a spelling (§7).*

**The routes the row names, and their state.**

| route | owner | state |
|---|---|---|
| the pattern: a native gate in the element's own SPEC | E205 SPEC §4 (`docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:221-237`) | audited |
| the two siblings that took the pattern for RFC 8439 | `K56` (`docs/arcs/parts/crypto-primitives-K56.md:214-238`), `K57` (`docs/arcs/parts/crypto-primitives-K57.md:238-273`) | designed; both still read `status: blocked` on `records/author-calls.md:707` and `:708`, each ruled 2026-10-06, and each owes a revisit stating its ruling ⚑ *2026-10-15: both minted. `K56` is `E254`, its SPEC `draft`; `K57` is `E253`, its SPEC `blocked` on its §2 R1, which CP-76 settles (§7)* |
| the counter wrap and P_MAX | `K57` Q5 (`K57.md:318`): `chacha-xor` refuses `ctr + ⌈len/64⌉ > 2^32`, which at counter 1 admits exactly P_MAX; `K58` states P_MAX as that instance | built as a run-time refusal, empty Bytes, by the PRB-115 fix (`2e20161`; `lib/crypto/chacha.chiral:182-189`); `K57`'s result sum designed, `:708` ruled (a) |
| `pl-otk`'s two mutants, counter 1 and bytes past 32 | `K56`'s mutant group (`K56.md:231`), convicted by A.4. Under the rewire the counter-0 block is `otk-chacha0`'s, and `K55`'s gate check 9 runs the counter-1 mutant on it (`docs/arcs/parts/crypto-primitives-K55.md` §6) | designed ⚑ *2026-10-15: they are `E246`'s, p13 and p14, convicted at §2.8.2's tag through the receiver's entry, p14 owed a line in its list (`docs/arcs/parts/crypto-primitives-K56.md:509`); this read "`K56`'s mutant group"* ⚑ *2026-11-22: `E246`'s M-1 and M-2 sit on `otk-c0-bytes`, `(bslice (cha-block0 key nonce) 0 32)`, M-1 re-spelled at block 1 (`docs/elements/specs/E246-one-time-key-key-material-SPEC.md:348-349`); §8* |
| the key and nonce typed at 32 and 12 bytes | `K57` Shape A part 1 (`K57.md:240-247`); RFC8439:1210, `:1218` | designed, `:708` ruled (a); unbuilt, since the PRB-115 fix checks lengths at run time |
| moving `aead-seal` and `aead-open` onto the record and the types | this row, `records/author-calls.md:714` | ruled (a) 2026-10-06; lands after `K55` and `K57` |
| the vectors read in place from the pin | `K24` Shape B, whose Q9 hands RFC 8439's vectors to `K56` to `K58` (`docs/arcs/parts/crypto-primitives-K24.md:213`) | `status: blocked` on `records/author-calls.md:700` ⚑ *2026-10-15: `K24` is `E248`, SPEC `audited`; `pin-text` is built at its step 1 (`7c3b9a76`) and `pin-open` lands at its step 4 (`docs/elements/specs/E254-poly1305-held-requirement-3-by-SPEC.md:48`)* |
| the native judge floor, raw `.chiral` plus `.port` | `E208`; `records/author-calls.md:698` | minted; ruled |
| new gates written in chirality | `records/author-calls.md:546` | ruled |
| the nonce as a linear token from a counter cell | `K30` Shape C (`docs/arcs/parts/crypto-primitives-K30.md:161-180`); its site table (`:264-269`) has no row for this AEAD, the CP-32 drift its cell names | designed, blocked on `:682`, `:683` |
| the probability that sets the failed-verification cap | `K30` Q3 (`K30.md:288`), `records/author-calls.md:683` | unreviewed |
| the one-time key from the counter-0 block, spent once | `K55`'s `otk-chacha0` and `otk-chacha0-open` (`docs/arcs/parts/crypto-primitives-K55.md:233`, `:239-242`; the receiver entry now returns a verdict and keeps its key, A3), class `s-chacha0`, the one class the MAC takes (§4, the rule's item 3); `docs/decisions/decision-poly1305-key-generator.md:57-58` | designed; `:704` ruled (B); the design reads `status: draft` and is under revisit |
| the ciphertext and tag indexed by key binding and domain | `E214` (`docs/elements/catalog.md:663`); `K36`'s cell names this AEAD | minted, design |
| the constant-time compare | `K54` (`docs/arcs/crypto-primitives-arc.md:1205`), last in the arc by `records/author-calls.md:672` | open |
| phase 31's G4 to G6 | `enforcement/N39` (`docs/arcs/enforcement-arc.md:593`), which keeps the phase | open |
| which sites take this tag and which the duplex's | `records/author-calls.md:696`: under both survivors the pair's one canonical site is a parcel's payload sealed end to end, 16 B | ruled (a) 2026-10-14: the site-to-family table fixed in every profile, the pair at this row's site alone ⚑ *2026-11-22: read "unreviewed, narrowed 2026-10-14 (`6d0abca`)"; §8* |
| the transform a lock seal takes for key commitment | `records/author-calls.md:701` | unreviewed |
| the translation | `docs/translations/aead-chacha20-poly1305.md`, `status: draft` (`:5`), known-gaps UNRUN (`:22`) | xlat check exits 0; no TRANSLATE audit |

**Prior art.**
- **FD-101** (`records/findings.md:3737`, OPEN) answers `KG2` for this
  construction with pins. It is CMT-1-insecure by three sources (BHCMT:111,
  KCABUSE:484-486, LENPART:78). The partitioning oracle against it reaches ten
  keys per ciphertext (LENPART:870-871). The transforms' costs are its §6. The
  cell's *"from memory and unpinned"* and its pointer to
  `records/findings.md:2808` predate it.
- **FD-102** (`:3760`, OPEN) answers `KP1`. Single-user, the composed bound is
  Adv^PRF of the ChaCha20 block plus q_v·2^25(ℓ+1)/2^128, DGGP's Theorem 4.1
  (CCPOLYMU:565-575). That equals AEADLIMITS:495's v(L+1)/2^103. The RFC's
  2^102 (RFC8439:1412) is looser by a factor of two, and no pin explains it.
  AEADLIMITS:740-754 gives the same limit for protocols that randomize the
  nonce.
- **FD-104** (`:3796`) is the ChaCha20 margin that `K57` carries.
- **FD-49** (`:1074`) is the precedent for checking an implementation, by
  proof, against a form derived from the standard.
- **Project Wycheproof's AEAD sets:** `grep -ci wycheproof records/findings.md`
  returns 0. They are **owed research, unpinned**, as in `K56` and `K57`.
- RFC 5116 is pinned (`.planning/sources/RFC5116.txt`). It states the interface
  whose parameters RFC8439:1207-1220 fills.

## 3. The delta

The composition's bytes are not in the delta. It reproduces A.5, a row it had
never run, in both directions, and the round trip holds at every length tried.
What is missing:

1. **A.5 runs nowhere.** Phase 31 runs only §2.8.2, as G4 and G5. A.5 is the
   RFC's only open row that carries a received tag. The open at counter 0 (m8)
   is convicted by A.5's open and by the round trip, and by no seal row.
2. **One mutant survives phase 31.** The compare that reads 8 of 16 bytes (m6)
   leaves G6's row green. Flipping ciphertext byte 0 changes the whole tag, so
   any partial compare still refuses it. Only a flip inside the tag's last
   eight bytes convicts this mutant (r5). The mutant is a truncated tag at the
   verifier, which RFC8439:1483-1484 forbids.
3. **No law runs.** The round trip convicts m1, m4 and m8, each also convicted
   by a vector, and it holds under m9, which only the vectors convict. The
   tamper refusals reach mutants that no vector covers only when built on the
   module's own seal (§2).
4. **One mutant survives every row: the blob's length guard dropped (m10).**
   Its output differs only with probability about 2^-128, so requirement 3's
   rule applies (`docs/arcs/crypto-primitives-arc.md:107`, *"A mutant that no
   check at its rung convicts is recorded as a finding"*). The guard prevents a
   16-byte slice that starts before a 15-byte buffer (`sl.prog`), which
   `bslice` returns without refusing.
5. **The vectors live in shell** (`crypto.sh:146-221`, `:343-366`), and
   `records/author-calls.md:546` stops the shell tier from growing.
6. **The limits are stated nowhere a reader of the module will find them.**
   P_MAX has no line in `poly1305.chiral`, and `aead-seal` takes any length. The
   stream refusal that `K57` designs is what bounds it. No file in the tree
   gives the cap on failed verifications as a number for this AEAD. ⚑
   2026-10-14: the bound is now enforced. The seal's comment names P_MAX
   (`lib/crypto/poly1305.chiral:215-216`) and the seal returns empty Bytes when
   the stream refuses (`:223-225`), by the PRB-115 fix. The number is still
   stated in no SPEC, and the refusal is an empty value the caller must test.
7. **The absence of key commitment is not stated at the module.** FD-101 pins
   it. The translation (§8, `:131-133`) still reads it as an open question.
8. **The AEAD's entries still take `Bytes` and make their key inline.**
   `aead-seal` takes a caller's nonce and computes `pl-otk` from it (`:217-224`);
   `aead-open` computes the same key again from the received nonce (`:253`).
   Each tests lengths at run time (`:219`, `:247`), and the measured m12 to m14
   survive because the tests repeat one another (§2). `records/author-calls.md:714`
   makes the move this row's: the seal spends `K30`'s token through
   `otk-chacha0`, the open takes `otk-chacha0-open`, both take `K57`'s key and
   nonce, and the stream's refusal reaches the caller as `K57`'s result sum.

Routed, not this row's delta: the nonce's token (`K30`); the one-time key's
carrier and its generators (`K55`); the typed key and nonce and the refusal of the wrap (`K57`);
the index (`E214`); constant time (`K54`); phase 31's own rows
(`enforcement/N39`); the position check (`K33`); the lock's commitment
transform (`records/author-calls.md:701`). The translation's known-gaps slot
and its TRANSLATE audit are a `translate` run and a `pipeline-audit` run on the
existing artifact, not an element's code.

**Verdict:** a real delta: one gate (items 1 to 5), two statements in the
element's SPEC (items 6 and 7), and the move of the AEAD's two entries (item 8).
The kernel and the composition's bytes stand. ⚑ 2026-10-14: item 8 was routed to
`K55` and `K57`, and this verdict changed no code; `:714` puts it here.

## 4. The shapes

The tree settles where a gate lives: in the element's own SPEC, as E205's §4
does, and native (`records/author-calls.md:546`, `:698`). `K56` and `K57` took
that form for the other two parts of RFC 8439. The tree does not settle two
things: whether the AEAD's rows need an element of their own or ride in a
sibling's, and whether the AEAD's entry itself refuses an over-long message.

### Shape A: one element, the AEAD's gate, its stated limits and the move of its entries
- **Form:** a native judge on `E208`'s floor and a SPEC that states the
  limits, in the form E205's SPEC gives its gate
  (`docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:134-136`). A front
  end builds and never judges: the fixture
  `tools/test/samples/e<NN>_aead_fixture.chiral` against `lib/`, each module
  mutant as that fixture over a scratch `lib/` with one edit, and the judge
  `prog/gate-aead.chiral`. The judge is a raw entry module that imports
  `evidence/gate-judge` and `evidence/expect` and never `crypto/poly1305` or
  `crypto/chacha`; each child runs through `gj-run`, rows are `gj-row` or
  `ex-has`, and the module ends in `gj-tally`. `prog/gate-shamir.chiral` is the
  built instance: its header lists each row with the mutants it convicts, and
  each mutant's whole red set is pinned (`:23-48`). Five parts, with the row
  names the judge would carry:
  1. **Vectors**, read in place from `RFC8439` through `K24`'s `pin-open` and
     reader under `pv-fixed`:
     - P1: the pin's digest against its `.meta`;
     - V1: §2.8.2's blob (`RFC8439:1258-1368`) opened at its nonce → `op-ok`
       with its 114-byte plaintext;
     - V2: A.5 opened at its received nonce and tag (`RFC8439:2359-2389`) →
       `op-ok` with the plaintext at `:2478-2495`.

     The seal carries no vector row (Q20). Under part 5 it names no nonce, so
     an RFC row's nonce has no spelling at the seal, and no mutant measured is
     red at the seal's vector row alone (§2, 2026-10-14). ⚑ 2026-10-14: this
     part held §2.8.2 and A.5 as seal rows too.
  2. **Laws** over the module's own entries, on samples written once in the
     fixture (E205's form, `:136`):
     - L1: open(seal(p)) = p at lengths 0, 1, 15, 16, 17, 63, 64, 65 and 129,
       under A.5's aad and under the empty aad;
     - L2: on the module's own sealed blob, each of these returns `op-bad`: a
       flip of ciphertext byte 0, of aad byte 0, of the tag's first byte and
       of its last byte;
     - R1: the own blob cut to 15 bytes → `op-bad`;
     - N1: a fixture that hands the seal nonce bytes or a `ChaNonce` fails to
       load. Mutant: the seal's nonce parameter typed `ChaNonce`.
  3. **Mutants**, each built and run, each with its red set as measured on
     2026-10-14 (§2), the seal row's column left out:
     - the seal's stream at counter 0: L1;
     - the open's stream at counter 0: V2 and L1; ⚑ *2026-11-22: from `E253` step 1 neither spelling loads (`chacha-xor` at a literal 0, row N4 of `docs/elements/specs/E253-chacha20-held-requirements-2-3-SPEC.md:617`); both move to counter 2, red sets as before by reading, unmeasured; §8*
     - the seal's MAC over the plaintext: L1;
     - the length fields swapped, aad unpadded, ciphertext unpadded, the aad
       length dropped: V2 alone, each;
     - aad emptied in the MAC input: V2 and L2's aad flip;
     - the compare always true: L2, at the three flips measured;
     - the compare over 8 bytes: L2's flip of the tag's last byte alone.

     The dropped length guard (m10) survives every row and is a finding,
     PRB-116 (`records/lenses/problems.md:1630`, `OPEN`), until the trap that
     `records/author-calls.md:97` rules is built. The three run-time length
     tests (m12 to m14) leave with part 5.
  4. **Stated in the SPEC, not tested:**
     - P_MAX = 274,877,906,880 bytes, the instance at counter 1 of `K57`'s
       refusal (`K57.md:318`), enforced today as empty Bytes
       (`lib/crypto/chacha.chiral:182-189`);
     - C_MAX = P_MAX + 16 and A_MAX = 2^64 − 1 (`RFC8439:1215`, `:1220`);
     - the cap on failed verifications, v ≤ p·2^103/(L+1) (AEADLIMITS:500).
       `p` comes from `records/author-calls.md:683`, and `L` is the profile's
       largest aad plus plaintext, in 16-byte blocks;
     - *not key-committing*, FD-101.
  5. **The move** (`records/author-calls.md:714`). `aead-seal` and `aead-open`
     change in place:
     - the seal takes `K57`'s key, `K30`'s token, the aad and the plaintext.
       `otk-chacha0` spends the token and yields the one-time key; the MAC
       consumer spends the key once over `pl-mac-data`; the stream runs under
       the same nonce from counter 1. The seal returns the nonce it spent with
       the ciphertext and tag, since no caller named it and the parcel carries
       it, 12 B on the wire (Q15);
     - the open takes the key, the received nonce as `K57`'s `ChaNonce` parsed
       from the wire, the aad and the blob. It hands `otk-chacha0-open` the
       nonce, `pl-mac-data` over the aad and ciphertext, and the received tag,
       and decrypts only on the verdict that comes back. Each `op-bad` is one
       use under `K30`'s failure cap (Q8);
     - the stream's refusal reaches the seal as `K57`'s result sum, and the
       seal returns a sum of its own in place of empty Bytes;
     - `cc-args-ok` leaves both entries, since the types carry the lengths
       (m12 to m14); ⚑ *2026-10-15: `E253` step 1 replaces it by the two parses (`K57.md:264`, CP-76), so the parses leave both entries here, and m12 and m14 have left already (§7);*
     - the callers follow: phase 31's fixture (`tools/test/crypto.sh:211`,
       `:215`), the only ones (§2). ⚑ *2026-11-22: `pl-otk` leaves `crypto/poly1305` in this part, before `E253` step 4, whose core list does not name `crypto/poly1305` (`docs/elements/specs/E253-chacha20-held-requirements-2-3-SPEC.md:631`, `:646`); §8*

     **What it assumes of `K55`**, read as it stands on 2026-10-14, `status:
     draft` and under revisit against `records/author-calls.md:704`:
     - A1: `otk-chacha0` returns, beside the key, the nonce it spent as a
       public `ChaNonce`, which the stream and the wire read. K55's rule 1
       names the token as its input and names no output but the key;
     - A2: the MAC consumer takes `(1 k (Otk s-chacha0 32))` and returns the
       16-byte tag as `Bytes` in its result record (K55 Shape B, O6), and the
       seal calls it in place of `poly1305-mac (pl-otk …)`; the open reaches
       the MAC only inside `otk-chacha0-open` (A3). Which module
       holds the record, and so whether the AEAD's two defs sit beside it, is
       K55's SPEC's (Shape B). ⚑ 2026-10-14: this item holds under E246's rule 2 (`docs/arcs/parts/crypto-primitives-K55.md:239`), as that design's audit owes it (`docs/arcs/parts/crypto-primitives-K55.md:537-538`): only the seal calls the MAC consumer, and the open hands `otk-chacha0-open` its inputs;
     - A3: `otk-chacha0-open` takes the received nonce, the MAC input and the
       received tag and returns the verdict, with the key spent inside it
       (K55's rule 2, as its DESIGN audit amended it on 2026-10-14). The
       nonce is a `ChaNonce`. The compare therefore runs inside K55's entry:
       `te-fold` and `tag-eq` (`lib/crypto/poly1305.chiral:232-239`) move to
       the record's module or are imported by it, and the two compare mutants
       (m5, m6) stay in this gate, reached through the open. The count against
       the failure cap sits in receiver state that `K30` or `K55` holds, which
       the verdict's failure path advances;
     - A4: the one-time-key vector and the counter-1 mutant on the generator
       are K55's gate check 9, and this gate does not repeat them.

     **Of `K30`**, A5: a token for this site whose value forms RFC 8439's
     96-bit nonce, a 32-bit constant and a 64-bit counter
     (`RFC8439:996-1002`, `:1248`). K30's site table has no row for this AEAD
     (CP-32). **Of `K57`**, A6: `ChaKey`, `ChaNonce` and `chacha-xor`'s result
     sum as its Shape A part 1 gives them (`K57.md:240-247`).
- **Costs:** one judge and its fixture, and part 5's edit, about 25 to 35 of
  the 43 lines at `lib/crypto/poly1305.chiral:217-259`, unmeasured; the SPEC
  sizes it. ⚑ *2026-10-15: `E253` step 1 takes about 20 of those lines (`K57.md:264`); part 5 keeps the signatures, the one-time key and the result sums, and the module move (§7).* P1, V1 and V2 wait on `K24`'s reader. The law, refusal and mutant
  rows need `E208`'s floor, which is live, and after part 5 they also need
  `K55`'s generators, `K57`'s types and `K30`'s token, so the element lands
  after all three (`:714`). ⚑ 2026-10-14: this read *"This element changes
  neither the kernel nor the composition's code. Its entry's types follow
  `K57`'s ruling on `:708`."*
- **Forbids:** an expected side computed by a second program, since every
  expected byte is the RFC's. Once part 5 lands it forbids a seal under a nonce
  its caller names and a one-time key made inline at either entry. It also
  forbids a refusal of P_MAX + 1 at the AEAD's own entry, which it leaves to the
  stream and passes on.

### Shape B: Shape A plus a second form written from §2.8.1's pseudocode
- **Form:** the composition written again from `RFC8439:1239-1256`, over the
  same kernels, and compared with the module on declared samples.
- **Costs:** about the composition's own size (`:189-245`, about 55 lines),
  Rule 2's ✗ at near 1:1. It shares both kernels with the module, so it reaches
  only the composition layer. There, the vectors convicted every one of the
  ten output-changing mutants measured.
- **Forbids:** nothing new. Its reach is the question
  `records/author-calls.md:702` asks at Keccak and `:707` asks at Poly1305. ⚑
  2026-10-14: both are ruled, dropping the second form at Keccak and at
  Poly1305 by name; `:733` asks the same at ChaCha20, and no row asks it at
  this composition (Q17). ⚑ *2026-11-22: eliminated. `:733` is `dissolved` into `docs/decisions/decision-chacha20-second-form.md`, option (a), no second form at ChaCha20 or at the RFC 8439 composition, its fork naming this Shape B (`:17-24`); §8*

### Shape C: no element; the AEAD rows join `K56`'s gate
- **Form:** `K56`'s element, which already holds `pl-otk`'s two mutants
  (`K56.md:231`), gains A.5, the laws and the ten mutants above. It becomes the
  gate for Poly1305 and the AEAD together.
- **Costs:** `K56`'s packet is drafted and blocked on `:707`, so widening it
  reopens a design under its own author call. The P_MAX statement depends on
  `K57`, which `K56` does not read.
- **Forbids:** a gate for the AEAD before `:707` is answered.

### Shape D: Shape A, and the seal refuses P_MAX + 1 itself
- **Form:** A, plus a length check at `aead-seal` that returns a result sum.
- **Costs:** a second refusal of one bound, beside `K57`'s at the stream, and
  the two can drift apart. If `:708` takes `K57`'s option (b), the stream is not
  retyped and this check is the only refusal the AEAD has.
- **Forbids:** an over-long seal, even where the stream is reached without its
  refusal.
- ⚑ 2026-10-14: eliminated. `records/author-calls.md:708` ruled option (a), so
  the stream is retyped and refuses the wrap, and the seal passes that refusal on.

### Shape E: no element; the rows join `enforcement/N39`'s port of phase 31
- **Form:** `N39` ports `crypto.sh` and gains A.5 and the mutants.
- **Costs:** a port absorbs a design (`docs/arcs/enforcement-arc.md:593`), and
  the laws and the limits have no owner.
- **Forbids:** the E205 pattern that `K56`, `K57` and `K15`'s Q2 adopted
  (`docs/arcs/parts/crypto-primitives-K15.md:277`).

## 5. The call

- **Chosen:** Shape A. B is held on Q17, and D fell when
  `records/author-calls.md:708` ruled `K57`'s option (a) on 2026-10-06. ⚑
  2026-10-14: this read *"B is held on `records/author-calls.md:702` and `:707`,
  and D is taken only if `:708` rules `K57`'s option (b)."* ⚑ *2026-10-15: Shape A gains part 6, the AEAD's defs in a module of their own, by the one-gate rule (§7).* ⚑ *2026-11-22: B is eliminated by `docs/decisions/decision-chacha20-second-form.md` (Q17 RESOLVED); §8*
  - A over C: each RFC 8439 row carries its own gate, `K56` and `K57` each set
    one up, and C reopens a blocked design.
  - A over E: for the reasons `K56` and `K57` give.
  - A over D: `K57` Q5 already places the wrap's refusal at the stream, where
    it covers this AEAD at exactly P_MAX. One bound refused in two places
    drifts.

  No question here is new to the author. Each open one is an existing call,
  cited and not re-asked.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Which vectors, and how they are read | RESOLVED: §2.8.2 and A.5, each opened at its nonce, read in place from `RFC8439`. ⚑ 2026-10-14: read *"seal and open each"* until the seal stopped naming a nonce (Q20) | `K24` Shape B and Q9 (`docs/arcs/parts/crypto-primitives-K24.md:213`). ⚑ 2026-10-14: `:700` is dissolved into `docs/decisions/decision-pin-digest.md`, and `K24`'s DESIGN audit is blocked on `records/author-calls.md:734` (`af54845`), so P1, V1 and V2 wait on `K24` and the four mutants red at V2 alone wait with them |
| 2 | The mutant set | RESOLVED: the ten in §4 Shape A part 3, each with its convicting row; the dropped length guard recorded as a survivor | Measured in §2. Requirement 3 (`docs/arcs/crypto-primitives-arc.md:107`) records a mutant no check convicts as a finding. `pl-otk`'s two mutants stay in `K56`'s group (`K56.md:231`), where A.4 convicts them, and are not duplicated ⚑ *2026-10-15: they are `E246`'s, p13 and p14, convicted at §2.8.2's tag through the receiver (`K56.md:509`). m12 and m14 leave with `E253` step 1, and m13 is re-read against `cx-wrap` (§7)* |
| 3 | The compare over 8 bytes surviving G6 | RESOLVED: the gate holds a flip of the tag's last byte | RFC8439:1483-1484 forbids truncation. The row is r5, measured |
| 4 | The length guard at `:236` | RESOLVED: kept, named as the one survivor, and the slice it prevents reported | `sl.prog`: `bslice` at start −1 returns 16 bytes from a 15-byte buffer. The prelude's range behaviour is not this row's: `records/author-calls.md:97` rules a trap at `nb-bslice`, which covers `i < 0` (`docs/arcs/parts/diagnostics-L5.md:602`) and would convict m10 by r7 once built. The lens row is owed (§6) |
| 5 | The judge's floor and file kind | DEFERRED(`E208`) | Raw `.chiral` plus `.port`, `records/author-calls.md:698`. Mutants are built by the front end, as `crypto.sh:368-398` builds M2 |
| 6 | P_MAX and the wrap | RESOLVED: Shape A, P_MAX the stream's refusal at counter 1, passed on by the seal. `records/author-calls.md:708` ruled (a) on 2026-10-06. ⚑ 2026-10-14: read NEEDS-AUTHOR on `:708`; ⚑ read DEFERRED(`crypto-primitives/K57`) until the DESIGN audit of 2026-10-04: `K57` is `status: blocked` on `:708`, whose option (b) holds the typed entry and its wrap refusal, and under (b) this row's chosen shape becomes D | `K57` Q5 (`K57.md:318`): the stream refuses `ctr + ⌈len/64⌉ > 2^32`, which at counter 1 is P_MAX, `RFC8439:1212-1213`. `K58` states it in its SPEC. Built at run time by the PRB-115 fix (`lib/crypto/chacha.chiral:182-189`), the seal returning empty at `lib/crypto/poly1305.chiral:223-225`; `K57`'s result sum replaces the empty value under part 5 |
| 7 | The key and nonce types at the AEAD's entry | The types DEFERRED(`crypto-primitives/K57`); the edit at the AEAD's entries this row's, by `records/author-calls.md:714` | K_LEN 32 and N_MIN = N_MAX = 12 (`RFC8439:1210`, `:1218`). `:708` ruled (a), so the AEAD's entries take `K57`'s key and nonce types, at the three chacha calls now at `lib/crypto/poly1305.chiral:210`, `:222` and `:255` and the signatures at `:217` and `:245` (Shape A part 5, A6). ⚑ 2026-10-14: read *"counted in `K57`'s costs (`K57.md:263-265`). Under (b) they stay `Bytes`"*, at `:210`, `:215` and `:244`. ⚑ *2026-10-15, CP-76 (`K57.md:264` amended, `E253` §2 R1 option (ii)): `E253` step 1 edits the three call sites to keep the module loading, `pl-otk` taking the two records and both entries keeping `Bytes` and parsing the key and nonce where `cc-args-ok` stood. Part 5 starts there: the signatures at `:217` and `:245` and the move onto `E246`'s record stay this row's under `:714`* |
| 8 | The cap on failed verifications | DEFERRED(`crypto-primitives/K30`) | The formula is AEADLIMITS:500, v ≤ p·2^103/(L+1). At `K30`'s recommended p = 2^-50 and L = 63 blocks (1,008 bytes of aad plus plaintext), the cap is 2^47 failures per key. At p = 2^-32 it is 2^65, past any 64-bit count. `p` is `records/author-calls.md:683`'s to set. The count lives with the receiver's state, in `K30` and in `K55`'s `otk-chacha0-open` (`K55.md:239-242`). `:683` is a profile value here: it sets `p` in a stated formula and moves no shape or packet line of this row |
| 9 | The nonce from a token (requirement 4) | DEFERRED(`crypto-primitives/K30`) for the token; the seal's taking it is this row's (Shape A part 5) | `K30` Shape C. Its site table owes the AEAD's row (CP-32 drift), and A5 names the nonce's form. The seal keeps its caller's nonce until part 5 lands. `K30` waits on `records/author-calls.md:682` and `:683`; neither changes the token's type, so each gates `K30`'s design and this row's build, through `K55`, and neither gates this row's mint |
| 10 | The one-time key (requirement 4) | RESOLVED: this row moves the AEAD onto `otk-chacha0` and `otk-chacha0-open`, `records/author-calls.md:714`, ruled (a) 2026-10-06 | Shape A part 5, A1 to A4. `:704` ruled (B), the linear record. The gate's open vectors and laws hold across the move, and the seal's vector rows leave (Q20). ⚑ 2026-10-14: read DEFERRED(`crypto-primitives/K55`), with the DESIGN audit's FLAG: `K55` Q9 deferred the rewiring to this row and this row back, and the rewiring had no owner |
| 11 | The index (requirement 8) | DEFERRED(`E214`) | `K36`'s cell names this AEAD's ciphertext and tag. Lowering at a concrete index waits on GAP-29 |
| 12 | Constant time | DEFERRED(`crypto-primitives/K54`) | RFC8439:1477-1480. `te-fold` reads all sixteen pairs before one test (`:232-236`, ⚑ `:223-227` before `2e20161`), and its branches read the index and buffer lengths, which are public. A compare that exits early gives the same output, so no functional row convicts it. It is `K54`'s to check by form. Under part 5 the compare runs inside `K55`'s receiver entry (A3), so the site `K54` reads moves with it. ⚑ *2026-10-15: under `E250` the sixteen `pl-at` reads can be two `load-le 64` a side and one test, an option for this row's SPEC and `K54`'s check (§7)* |
| 13 | Key commitment | RESOLVED: stated as absent, a property of the object | FD-101 (`records/findings.md:3737`) pins it, and no lock rests on this AEAD alone. Which transform a lock takes is `records/author-calls.md:701`, cited and unanswered |
| 14 | Requirement 1, the translation | RESOLVED: a precondition of the SPEC, carried in §6 *Waits on*; requirement 1 (`docs/arcs/crypto-primitives-arc.md:98`) names the two runs, a `translate` run on `docs/translations/aead-chacha20-poly1305.md` and then `pipeline-audit` at TRANSLATE. ⚑ Read DEFERRED to that document until the DESIGN audit of 2026-10-04; a translation is neither an `E#` nor a roster row | The known-gaps slot now has its content pinned: FD-101 for commitment, FD-102 for the bound. Requirement 1 puts the translation first, so both runs are owed before the SPEC. Not this element's code |
| 15 | Requirement 7, the position | RESOLVED: per parcel, with a 16 B tag and a 12 B nonce on the wire | `.planning/REACH-MODEL.md:513`, `:519`, agent tier, cited because requirement 7 names it the authority (`docs/arcs/crypto-primitives-arc.md:145`). The AEAD makes no public-key call. The gate row that shows it is `K33`'s |
| 16 | The bound | RESOLVED: no gate row; the number is FD-102's | A bound cannot be tested. FD-102 gives it single-user in the standard model, DGGP Theorem 4.1, and multi-user only in the ideal-permutation model |
| 17 | A second form from §2.8.1 (Shape B) | RESOLVED: none, by `docs/decisions/decision-chacha20-second-form.md`, which dissolves `records/author-calls.md:733` to option (a) and names this composition and this question (`:9`, `:17-24`); the author keeps a veto (`:13`). ⚑ *2026-11-22: read "NEEDS-AUTHOR, a call no row holds yet"; §8.* ⚑ 2026-10-14: read *"existing calls: `records/author-calls.md:702` and `:707`"*. ⚑ Read *held* until the DESIGN audit of 2026-10-04: requirement 3 asks for a differential (`docs/arcs/crypto-primitives-arc.md:107`), Shape A omits it, and only these calls can release that half | `:702` and `:707`, ruled 2026-10-06, drop the second form at Keccak and at Poly1305 by name, and requirement 3's ⚑ of CP-38 records those two (`docs/arcs/crypto-primitives-arc.md:110`). `:733` asks the same at ChaCha20 and names neither the AEAD nor this row. The composition is a fourth instance that no row names, and the ruling's words are scoped to their subjects. Rule 2 scores Shape B ✗ near 1:1 (`:189-259`, about 70 lines, over the same kernels), and the 2026-10-14 run measured no output-changing mutant that only it would catch. Owed: a row in `records/author-calls.md`, or `:733` widened before it is ruled to name this composition beside ChaCha20. Recommended there: drop it, on the ruling's ground |
| 18 | Which sites take this tag, and whether a duplex squeeze keys Poly1305 | not this row's | `records/author-calls.md:696`, `:697`. ⚑ 2026-10-14: read *"cited and unanswered"*. `:697` is dissolved (`docs/decisions/decision-poly1305-key-generator.md`, `feb73c8`): the one Poly1305 key the tree makes is this row's counter-0 block. `:696` is narrowed and `unreviewed` (`6d0abca`): under both survivors this row's canonical site is a parcel's payload sealed end to end, 16 B, and the duplex (`E244`) takes the lock seal and every other site. Neither moves Shape A, and under both no lock seal takes this AEAD, so `:701` reaches this row only where a profile moves a class to it. ⚑ *2026-11-22: `:696` is ruled (a) 2026-10-14, the table fixed in every profile; this row's site stays a parcel's payload sealed end to end, and Shape A does not move; §8* |
| 19 | Project Wycheproof's AEAD edge cases | owed research, unpinned | §2 prior art |
| 20 | The seal's vector rows once the seal names no nonce | RESOLVED: dropped; V1 and V2 open the RFC's blobs at their nonces, and L1 holds the seal | Measured 2026-10-14 (§2): every mutant red at the seal's vector row is red at V2 or L1. At a sample, an open that is correct and the round trip together fix the seal's output: the ciphertext must be the plaintext XOR the open's stream, and the tag the open's MAC over it. Eliminated: a test entry that seals at a named nonce, and a `K30` cell opened at a chosen value. Each is a seal under a value a caller names, which `K30` Shape C forbids (`docs/arcs/parts/crypto-primitives-K30.md:173-176`), and the first stays reachable by every importer until `enforcement/N54` keeps a def |
| 21 | Which open calls touch this row | `:682`: `K30`'s, gates this row's build through `K55`. `:683`: a profile value (Q8). `:733`: `K57`'s, gates neither this row's mint nor its build, since ChaCha20's second form lives in `K57`'s gate; its form is Q17's. `:715` (requirement 5, allocation), `unreviewed`: under its recommended (a) this row gains requirement 5 and a row pinning the AEAD's allocation figure, and under (c) part 5's entries write to a caller-supplied buffer. Either moves the packet, as `:734` moves `K24`'s, so `:715` gates the mint. ⚑ *2026-10-15: `:715` is narrowed and still `unreviewed`; (b) and (c) are eliminated. Its survivors differ at this row's sites alone (`lib/crypto/poly1305.chiral:202-206`, `:224`): under (a) the MAC reads aad and ciphertext in place with a third tail form, and the seal appends no tag by copy; under (g) nothing new. Under both, requirement 5 reaches this row, as `K56`'s Q18 reads it, and the `req` cell takes 5 when `:715` is ruled. It still gates the mint (§7)* ⚑ *2026-11-22: `:733` is `dissolved` (Q17 RESOLVED); `:715` is the one call that gates the mint, and `needs-author` names this question; §8* | None is settled here |

**NEEDS-AUTHOR:** none new. The row waits on existing calls `:683`, `:700`,
`:701`, `:702`, `:704`, `:707` and `:708`. Each is cited above, and none is
answered here. ⚑ **Split by the DESIGN audit, 2026-10-04.** Three of them
decide the chosen shape, so they block the mint and set `status: blocked`:
`:708` decides A or D (Q6), and `:702` with `:707` decide whether requirement
3's differential is answered without Shape B (Q17). The other four constrain
the build or the SPEC and leave the shape alone: `:700` is `K24`'s reader,
`:683` sets `p` in a stated formula, `:704` changes `pl-otk`'s bytes under
vectors that hold, and `:701` is the lock's, outside this row.

⚑ **2026-10-14, after `records/author-calls.md:714`.** `:708` ruled (a), so Q6
holds Shape A, and `:704` ruled (B), so the record is linear. `:702` and `:707`
are ruled at Keccak and Poly1305 alone, which leaves Q17 on a call no row
holds. Two things block the mint and keep `status: blocked`:
- Q17, the composition's second form, owed as an author-call row;
- `:715`, whose options (a) and (c) move the packet (Q21). ⚑ *2026-11-22: Q17 is RESOLVED by `docs/decisions/decision-chacha20-second-form.md`, and `:696` is ruled (a); `:715` alone keeps `status: blocked`; §8*

The rest gate the build or set a value: `:682` gates `K30` and so the build
through `K55`; `:683` sets `p` (Q8); `:734` blocks `K24`, so P1, V1, V2 and the
four mutants red at V2 alone land with `K24`; `:733` is `K57`'s; `:696` leaves
the shape alone under both survivors (Q18).

**Drift, reported and not edited** (the arc file, the translation and the
module are outside this run's surface):

- `docs/arcs/crypto-primitives-arc.md:1223` reads the composition analysis as
  holding *"no pin, `KP1`"*. FD-102 pins it (CCPOLYSU, CCPOLYMU) and answers
  `KP1`.
- The same cell's ⚑ calls the absence of commitment *"from memory and
  unpinned"* and points at `records/findings.md:2808`. FD-101 (`:3737`) pins
  it.
- The cell cites `te-fold` at `:223-230`. `te-fold` is `:223-227`, and `tag-eq`
  is `:229-230`. ⚑ 2026-10-14: since `2e20161` they are `:232-236` and
  `:238-239`.
- The cell names no mutant set and no owner for P_MAX. P_MAX is `K57`'s refusal
  at counter 1 (`K57.md:318`), which `K57`'s drift list also reports.
- `docs/translations/aead-chacha20-poly1305.md:116-117` says *"The vector rows
  already run"*, but A.5 does not run. `:142` names `native-protocol/N5` as the
  owner of constant time, which the arc now gives to `K54`. `:131-133` leaves
  commitment open, and FD-101 settles it as absent.
- `K30`'s site table (`docs/arcs/parts/crypto-primitives-K30.md:264-269`)
  still has no row for this AEAD, as CP-32 records.
- `K57` Q5 (`docs/arcs/parts/crypto-primitives-K57.md:318`) says `K58` *"owns
  `poly1305.chiral:209-216`"*. Shape A changes no line there, and `K57`'s own
  costs (`:263-265`) count the three caller edits. Added by the DESIGN audit.
  ⚑ 2026-10-14: under `records/author-calls.md:714` Q5's sentence holds, and
  `K57`'s costs (`docs/arcs/parts/crypto-primitives-K57.md:264`) give the three caller edits to this row's part 5 under `:714`. ⚑ *2026-10-15: `K57.md:264` as amended by CP-76 gives `E253` step 1 the bodies' follow at `:209-210`, `:217-225` and `:245-259`, which keeps the module loading, and leaves the signatures and the move onto `E246`'s record to this row.*
- `K55` Q9 (`docs/arcs/parts/crypto-primitives-K55.md:283`) defers the
  rewiring to this row, and Q10 here defers it back (FLAG). Added by the DESIGN
  audit. ⚑ 2026-10-14: closed. `:714` ruled, `K55` Q9 now reads
  DEFERRED(`K58`), and Q10 here is RESOLVED.
- ⚑ 2026-10-14: the arc's cell (`docs/arcs/crypto-primitives-arc.md:1223`)
  reads *"Build ownership is unchanged: `N1` built it and keeps it"*, and cites
  the seal at `:213` and `te-fold` at `:223-230`. Under `:714` this row edits
  `aead-seal` and `aead-open`; the seal is `:217-225` and the compare
  `:232-239`.
- ⚑ 2026-10-14: `records/lenses/problems.md:1616`'s note on PRB-115 reads
  *"uncommitted at this writing"*. The fix is in `2e20161`, 2026-10-06.

RESOLVED cites a settled doc. DEFERRED points at something that already exists.
NEEDS-AUTHOR sets `status: blocked` and earns a row in [[records/author-calls]].

## 6. The mint packet

- **Elements:** one. The vectors, the laws and the mutants constrain each
  other. Each mutant is listed with the row measured to convict it. The flip of
  the tag's last byte exists because the compare mutant survives every other
  row. The stated limits sit in the same SPEC as the rows that hold the
  composition. The move of the two entries (part 5) and the gate constrain each
  other too: the move takes the seal's vector rows away (Q20), and the gate's
  open rows and laws are what show the moved entries still compute RFC 8439.
  The composition's kernel stays `native-protocol/N1`'s, and no element
  re-mints it.
  ⚑ 2026-10-14, after `records/author-calls.md:714`: this packet changed no
  module line, held §2.8.2 and A.5 as seal rows, and waited before the mint on
  `:708`, `:702` and `:707`.
- **Band:** `UNASSIGNED`. The arc holds no reserved block
  (`docs/arcs/crypto-primitives-arc.md:14`), so the mint takes the next free
  number tree-wide.
- **Catalog row:**
  `| E<NN> | **The ChaCha20-Poly1305 AEAD held to requirement 3, in a module of its own, with its entries on the one-time key and the typed key and nonce: the seal spends K30's token through K55's otk-chacha0 and names no nonce, the open takes otk-chacha0-open, both take K57's key and nonce, and a native judge opens RFC 8439's two AEAD rows read in place, checks the round trip and the tamper refusals on the module's own seal, and turns red under every named mutant; its SPEC states P_MAX, C_MAX, A_MAX, the failed-verification cap and the absence of key commitment.** Rows: §2.8.2 and A.5, each opened at its nonce. Laws: open(seal(p)) = p at nine lengths under empty and non-empty aad; a flip in the ciphertext, the aad, the tag's first byte or its last byte, and a 15-byte blob, each op-bad; a seal handed a nonce fails to load. Mutants: seal or open at counter 2, length fields swapped, aad or ciphertext unpadded, aad emptied in the MAC, aad length dropped, MAC over the plaintext, compare always true, compare over 8 bytes, the seal's nonce typed ChaNonce. The dropped length guard survives every row and is a finding, PRB-116 | tool | RFC 8439 §2.8, §2.8.2, A.5 (RFC8439:1093, :1258, :2331); AEADLIMITS:486-500 | SPEC | Phase 31 runs §2.8.2 alone; A.5 never ran, and it matches. A compare over 8 bytes survives phase 31. No mutant is red at a seal vector row alone. P_MAX is K57's refusal at counter 1; the cap's probability is records/author-calls.md:683's; FD-101 pins the absence of key commitment. The entries move by records/author-calls.md:714, pl-otk removed before E253 step 4. No second form, by docs/decisions/decision-chacha20-second-form.md | SH |` ⚑ *2026-10-15: "in a module of its own" added (§7).* ⚑ *2026-11-22: read "seal or open at counter 0" and "A second form waits on Q17's call"; "pl-otk removed before E253 step 4" added (§8).*
- **Ledger row:**
  `| E<NN> | aead-gate | design | ChaCha20-Poly1305's entries moved onto K55's one-time key and K57's types, and its native gate: §2.8.2 and A.5 opened in place, the round-trip and tamper laws on its own seal, eleven named mutants each with its convicting row, one survivor recorded; P_MAX, C_MAX, A_MAX, the failure cap and the absence of commitment stated; the nonce token is K30's, the key K55's, the types K57's, the index E214's, constant time K54's | E205, E208, E214, K24, K30, K54, K55, K57 | SH |`
- **Size:** one judge module and a fixture, with mutants built by the front
  end, about 150 to 250 lines, and part 5's edit, about 25 to 35 lines in
  `lib/crypto/poly1305.chiral:217-259` with phase 31's fixture following.
  The basis: `k58-revisit/live.chiral` holds eight rows and a hex reader in
  about 70 lines with A.5 as literals, and read in place under `K24` the data
  costs nothing. The mutant block, on `crypto.sh:368-398`'s model, is about 30
  lines for one mutant, shared across eleven. Nothing in part 5 is measured;
  the SPEC sizes it. ⚑ 2026-10-14: this read *"No line of
  `lib/crypto/poly1305.chiral` changes under Shape A."* ⚑ *2026-10-15: part 5 is about 15 to 25 lines once `E253` step 1 has taken its 20 (`K57.md:264`), by form; the module move relocates `:187-259` whole; under `:715` (a) `:189-206` leave for the segment walk (§7).*
- **Waits on:** before the mint, `records/author-calls.md:715`
  (§5 Q21). ⚑ *2026-11-22: read "Q17's call and"; Q17 is RESOLVED (§8).* Before the SPEC, the translation's known-gaps run and its
  TRANSLATE audit (§5 Q14), and `K55`'s design settled on A1 to A4, which part
  5 quotes. Before the build, `E208`'s floor (live); `K55`, `K57` and `K30`'s
  token, in that order of landing for part 5 (`:714`); `K24`'s reader for P1,
  V1, V2 and the four mutants red at V2 alone, `K24` being blocked on
  `records/author-calls.md:734`. ⚑ 2026-10-14: before the mint this waited on
  `:708` and on `:702` with `:707`, and `K24`'s reader on `:700`, now dissolved. ⚑ *2026-11-22: part 5 lands after `E246` steps 4 and 5 and before `E253` step 4, in the order `E253` step 1; `N53` and `N54`; `E246` steps 1 and 2; `N91`; `E246` step 3; `E246` steps 4 and 5; part 5; `E253` step 4 (`docs/elements/specs/E253-chacha20-held-requirements-2-3-SPEC.md:692`); §8*
- **Owed outside this file:** the drift listed in §5. The lens row for
  `bslice` returning a slice that starts before its buffer is PRB-116
  (`records/lenses/problems.md:1630`, `OPEN`), which has no roster home. None
  is written here, since this run's write surface is this artifact alone.
- **Related:** [[arcs/crypto-primitives-arc]],
  `docs/arcs/parts/crypto-primitives-K56.md`,
  `docs/arcs/parts/crypto-primitives-K57.md`,
  `docs/arcs/parts/crypto-primitives-K30.md`,
  `docs/arcs/parts/crypto-primitives-K55.md`,
  `docs/arcs/parts/crypto-primitives-K24.md`,
  `docs/translations/aead-chacha20-poly1305.md`, [[banks/verification]],
  [[records/findings]] FD-101, FD-102, FD-104, FD-49.

Every `E#` named here is already minted. Where one is owed, this names a roster
row instead.

## 7. The AEAD at `Bits 32`, the segment MAC and the one-gate rule

Placed 2026-10-15 against E250 (`docs/elements/specs/E250-byte-order-at-every-load-SPEC.md`,
`audited`) with `K57` and `K56` on `Bits 32` as `E253` and `E254` (CP-70,
CP-74), `E253` §2 R1 as CP-76 settles it (`docs/arcs/parts/crypto-primitives-K57.md:264`),
and `E254`'s SPEC §5 (`docs/elements/specs/E254-poly1305-held-requirement-3-by-SPEC.md:289-297`).
Shape A holds; four details move and one part is added.

**`le-u64`** (`lib/crypto/poly1305.chiral:189-190`). Under `records/author-calls.md:715`
(g), it becomes `(lam (n) (store-le (i64->bits n)))`: one fresh cell of 8 bytes
(E250 SPEC:20-21), in place of two `pack-u32` cells and a `bcat`, and `M32`
leaves it. `pl-mac-data`'s `bcat` of the two stays (`:206`). A needle at
`store-be 64` is red at V1 and V2, whose aad is 12 bytes; m2 and m11 keep
their sites. Under (a) `le-u64`, `pad16` and `pl-mac-data` (`:189-206`) leave:
the length block enters the accumulator as four words,
`(band a M32)`, `(shr a 32)`, `(band c M32)`, `(shr c 32)`, through `f-load4`
(`:52`) at the 2^128 bit, with no `Bytes`. A length is a `blen`, below 2^63,
so `shr` gives the high word. Neither form is measured.

**The segment MAC under `:715` (a).** §2.8's MAC input is aad, its pad, the
ciphertext, its pad and the two lengths (`RFC8439:1241-1244`, `:1251-1254`),
so every block is 16 bytes and carries the 2^128 bit (`RFC8439:849-853`), and
`pl-last`'s `01` marker never fires on it. Read in place, each segment walks
as `pl-loop`'s in-place form does under `E254` (CP-74: `f-block` reads `msg` at
`base`). A segment's short tail of n bytes, 1 to 15, is zero-padded to 16 and
read as a full block with the 2^128 bit: the number m + 2^128, where `pl-last`
reads m + 2^(8n) with none. That is a third tail form. Its tail is a 16-byte
copy, since a read in place traps at `base + 12` for every n (CP-74): at most
two per seal, the same in every call, so outside `K20`'s N-to-2N delta
(`docs/arcs/parts/crypto-primitives-K20.md:204`). The tag append (`:224`) grows
with the message too, so the seal returns ciphertext and tag apart, as
`RFC8439:1256` returns them, in the record part 5 already gives it with the
nonce. The open's `bslice`s (`:251-252`) do not grow. Whether one walk takes the
tail form as a parameter or two walks are written is the SPEC's.
- **Where it runs.** The walk multiplies by `r`, so it runs where the key is
  opened. Under `E246` that is the record's module, whose file is `E246`'s SPEC's
  (`docs/arcs/parts/crypto-primitives-K55.md:183`). Under (a), A2's consumer and
  A3's `otk-chacha0-open` take the two segments in place of one MAC input, and
  `E246`'s SPEC owes that.
- **Its mutants**, by reading, unmeasured: the tail read with `pl-last`'s
  marker; the tail's 2^128 bit dropped; the ciphertext's tail read past its
  segment. Seal and open share the walk, so L1 stays green, and V1 and V2 convict
  each (§2.8.2's 114 and A.5's 265 bytes leave tails of 2 and 9, each aad 12).
  They wait with V1 and V2 on `E248`'s `pin-open`.
- Under (g), nothing new.

**`te-fold`** (`:232-236`). Under E250 the compare can be one expression:
`(=i (bits->i64 (bor (bxor (load-le 64 a 0) (load-le 64 b 0)) (bxor (load-le 64 a 8) (load-le 64 b 8)))) 0)`.
That is four guarded loads, 29 B a site by E250 §2's table as CP-70 reads it, no
recursion and no branch on the bytes, in place of sixteen `pl-at` reads each
under its own test. Both tags are 16 bytes by construction (`:252` and the MAC's
output), so no guard ends. m6 becomes the second word dropped, and L2's flip of
the last byte still convicts it; m5 holds. Under A3 the compare moves to
`E246`'s module, so the option goes to whichever SPEC writes it there, with
`K54` reading constant time by form on the lowered code. It is an option, and
nothing here takes it.

**The call sites under CP-76.** `E253` step 1 edits `:209-210`, `:217-225` and
`:245-259` so the module keeps loading: `pl-otk` takes the two records, the
entries keep `Bytes` and parse key and nonce where `cc-args-ok` stood, and read
`cx-ok` and `cx-wrap` where they compared lengths, each refusal as today
(`K57.md:264`). Part 5 starts there and keeps the signatures and the move onto
`E246`'s record (`records/author-calls.md:714`). m12 and m14 leave with step 1. ⚑ *2026-11-22: under the audited `E253` SPEC step 1 also respells `pl-otk` as `(bslice (cha-block0 key nonce) 0 32)` (`docs/elements/specs/E253-chacha20-held-requirements-2-3-SPEC.md:226`), and part 5 removes it; §8*
m13's dropped test has no spelling under a case over `ChaXorR`; its successor,
the `cx-wrap` arm's refusal edited, is reached only past P_MAX at counter 1
(274,877,906,880 bytes) and is recorded beside m10 as a survivor, the stream's
refusal itself convicted in `E253`'s gate. Under part 5 the arm becomes the
seal's own refusal and the reach is the same.

**Part 6: the one-gate rule at `crypto/poly1305`.** `crypto-primitives/K16`
Shape A forbids a second gate over one module and its mutants split across two
phases (`docs/arcs/parts/crypto-primitives-K16.md:183-186`). `E254`'s phase 55
is `crypto/poly1305`'s gate, and the AEAD's defs share that module
(`:187-259`, `lib/crypto/poly1305.chiral:22`; `E254` SPEC:290). Three readings:
- the AEAD's defs move to a module of their own, its name the SPEC's, importing
  `crypto/chacha` and `crypto/poly1305`, and this row's gate is the one gate
  over it. **Chosen**, by the rule's text. Phase 31's fixture is the only
  importer (`tools/test/crypto.sh:211`, `:215`);
- this row's rows join phase 55: Shape C over `E254`, which widens a drafted
  SPEC that §2.8.2 has left (`docs/arcs/parts/crypto-primitives-K56.md:173`).
  Eliminated, as Shape C was;
- the rule read at def grain: against *"the same module"*. Eliminated.

If `E246`'s SPEC puts its record in `crypto/poly1305`, it meets the same rule;
that is `E246`'s to read. Prior art: libsodium keeps its ChaCha20-Poly1305 AEAD
apart from its Poly1305 one-time authenticator, and feeds the MAC by segments
with a zero pad; both from memory, unpinned, owed research.

**This row holds §2.8.2.** Its tag left `K56` (`K56.md:173`), and V1 opens
§2.8.2 at its nonce with the tag checked. After `E253` step 2 and `E254` step 2,
phase 31 runs G4 to G6 and no mutant (`E254` SPEC:289). This gate owns them: G4,
the seal at §2.8.2's nonce, has no spelling once part 5 lands (Q20); G5 is L1;
G6 is L2's ciphertext flip. G4 to G6 leave `crypto.sh` at the step that lands
this gate, as `E253` retires slice 1 at its step 2 (`E253` SPEC §2 R13). Phase
31 then holds nothing, and `enforcement/N39` ports nothing of it
(`docs/arcs/enforcement-arc.md:593`), owed to that row.

**Owed outside this file:** `E246`'s SPEC, the consumer's inputs under `:715`
(a) and its module under the one-gate rule; `enforcement/N39`, phase 31 emptied; the packet's `K24`,
`K55` and `K57` read `E248`, `E246` and `E253` at mint; Q17 against
`records/author-calls.md:733`, dissolved 2026-10-14 to (a) and naming this
composition, a revisit of its own; a pin of libsodium's AEAD source. ⚑ *2026-11-22: the Q17 revisit is §8.*

## 8. Revisit against the E253 SPEC, 2026-11-22

`revisit`, CP-98. **Trigger:** `docs/elements/specs/E253-chacha20-held-requirements-2-3-SPEC.md`
(`status: audited`), its counter rule and order across elements (§6, `:529-745`)
and three notes: step 4 waits on this row's part 5 (`:631`), the core's
importer list (`:646`), and the buildable order (`:692`, CP-97). Read beside
the one-time key's counter-0 call in
`docs/elements/specs/E246-one-time-key-key-material-SPEC.md` §7 (`:497-669`).
**Verdict: AMEND.** Shape A, its six parts, the gate and the packet's one
element stand. Part 5 gains the removal of `pl-otk` and a place in the order;
two mutants move from counter 0 to counter 2; Q17 resolves; Q18 reads `:696`
ruled. The design stays `status: blocked`, on `records/author-calls.md:715`
alone (Q21).

### The counter rule, as it reaches this row

| `E253` holds | where | what it does here |
|---|---|---|
| both entries take `(refine I64 (>= 1) (< 4294967296))`; a literal 0 at either is refused at load | `E253` SPEC `:205`, `:215`, row N4 `:617` | the seal's and the open's stream at counter 1 load as written; m1 and m8, each the stream at counter 0 (`lib/crypto/poly1305.chiral:222`, `:255`), no longer load |
| block 0 is one total def, `cha-block0 (-> ChaKey ChaNonce Bytes)`; step 1 respells `pl-otk` as `(bslice (cha-block0 key nonce) 0 32)` | `:226`, `:573-576` | after step 1, `pl-otk` still computes block 0 inside `crypto/poly1305` (built today as `chacha-block` at 0, `lib/crypto/poly1305.chiral:209-210`) |
| step 4 moves `cha-block0` and every block internal into `crypto/chacha-core`, whose importers are `crypto/chacha`, `crypto/otk` and `E253`'s gate identity, with no `<root>` | `:638-650`, `:646` | `crypto/poly1305` is off the list, so a `pl-otk` left in it does not load at step 4; step 4 waits on part 5 (`:631`) |

The three designs agree on whose half is whose.
`docs/arcs/parts/crypto-primitives-K55.md:646-650` recommended homing the
premise here as a session-key type of this row's whose stream starts at 1.
`docs/arcs/parts/crypto-primitives-K57.md:707-714` chose the counter type and
the core's list, eliminated the session-key type, and gave the stream at 1 to
`E253` (`docs/arcs/parts/crypto-primitives-K57.md:857-858`). This row takes no
key type of its own: its key is `K57`'s `ChaKey` (A6). Its half of the premise
is that no def of this row computes block 0.

### Part 5, amended

- **`pl-otk` leaves.** Part 5's commit removes `pl-otk` from
  `crypto/poly1305`. The seal's one-time key is the `Otk` that `otk-chacha0`
  returns, built by `otk-c0-bytes`, `(bslice (cha-block0 key nonce) 0 32)`,
  the one counter-0 call `E246` writes
  (`docs/elements/specs/E246-one-time-key-key-material-SPEC.md:225-227`,
  `:516-519`). The seal's tag is `otk-mac`'s
  (`docs/elements/specs/E246-one-time-key-key-material-SPEC.md:235`), the
  consumer A2 names without a name. The open hands `otk-chacha0-open` the
  received `ChaNonce`, the MAC input and the received tag
  (`docs/elements/specs/E246-one-time-key-key-material-SPEC.md:250-257`), as A3
  reads. After part 5, `otk-c0-bytes` is the one def in `lib/` outside the
  ChaCha20 module that applies `cha-block0`
  (`docs/arcs/parts/crypto-primitives-K57.md:817`).
- **The AEAD's module** (part 6) imports `crypto/chacha` for `ChaKey`,
  `ChaNonce`, `chacha-xor` and `ChaXorR`, and `crypto/otk` for the key. From
  `E253` step 4 the records come from `crypto/chacha-key`. It never imports
  `crypto/chacha-core`, whose list omits it. This row's gate opens V1 and V2
  through `otk-chacha0-open`, so it needs no gate identity on the core's list,
  and `E253` step 4's list stands as `:646` leaves it.
- **What part 5 does to the window.** It removes the last counter-0 caller
  outside `crypto/otk`, which lets `E253` step 4 land. It does not end the
  window: until step 4's commit an importer of `crypto/chacha` computes block
  0 by `cha-block0`, `block-init` at 0 or `cha-run` over a `cha-st` state
  (`docs/elements/specs/E253-chacha20-held-requirements-2-3-SPEC.md:691`,
  `:697-705`). The premise holds at the loader from step 4.

### The order

`docs/elements/specs/E253-chacha20-held-requirements-2-3-SPEC.md:692` and
`docs/elements/specs/E246-one-time-key-key-material-SPEC.md:599-606` give the
order the waits allow:

| commit | what lands | this row |
|---|---|---|
| 1 | `E253` step 1 | `pl-otk` on `cha-block0`; the two entries keep `Bytes` and parse key and nonce (§7) |
| 2 | `N53` (`E331`) and `N54` | none |
| 3 | `E246` steps 1 and 2 | none |
| 4 | `N91` | none |
| 5 | `E246` step 3 | none |
| 6 | `E246` steps 4 and 5: `otk-chacha0`, `otk-mac`, `otk-chacha0-open` on `otk-c0-bytes` | the record part 5 reads exists |
| 7 | part 5 | both entries on `E246`'s record and `E253`'s types; `pl-otk` gone |
| 8 | `E253` step 4 | the AEAD's module imports the key module and the entries |

§6's *Waits on* named `K55`, `K57` and `K30`'s token "in that order of landing
for part 5". The table refines it: part 5 rests on `E253` step 1 alone of
`E253`'s steps (steps 2 and 3 commute with commits 2 to 7), and on `K30`'s
token through `E246` step 4
(`docs/elements/specs/E246-one-time-key-key-material-SPEC.md:215`). So
`E253` step 4, and with it the window's end, waits on `K30` (`designed`,
`unminted`) through this row. The order printed at
`docs/arcs/parts/crypto-primitives-K57.md:812-819` puts `N53`, `N54` and `N91`
after part 5, which `E246`'s waits forbid.

### m1 and m8

From `E253` step 1, `(chacha-xor key nonce 0 pt)` does not load (row N4,
`docs/elements/specs/E253-chacha20-held-requirements-2-3-SPEC.md:617`). Kept
as spelled, m1 and m8 turn every row red by a load failure, the form `E253`
counts for M-WALK0 (`:623`), and that tests the type. The class they stand for,
a stream that reuses block 0, is `E253`'s N4 and M-ZERO. The successors edit
the same literal 1 to 2, which loads (probe 10 of
`docs/arcs/parts/crypto-primitives-K57.md:672-673`, a literal 1 at the refined
counter): the seal's stream at
counter 2, red at L1, since the open decrypts from 1; the open's at counter 2,
red at V2 and L1. Both red sets are by reading and unmeasured, the SPEC's to
measure. The mutant count stays eleven.

### The calls

- **Q17, the composition's second form: RESOLVED.**
  `records/author-calls.md:733` is `dissolved` into
  `docs/decisions/decision-chacha20-second-form.md`, option (a): no second form
  at ChaCha20 or at the RFC 8439 composition, each survivor a row in its own
  gate. Its fork names this row's Q17 and Shape B
  (`docs/decisions/decision-chacha20-second-form.md:17-24`), and the author
  keeps a veto (`:13`). Requirement 3's differential half is answered by the
  vectors, the laws and the mutants in this gate. Shape B is eliminated.
- **Q18:** `records/author-calls.md:696` is ruled (a): the site-to-family table
  fixed in every profile, the pair at a parcel's payload sealed end to end.
  Shape A does not move.
- **Still blocking the mint: Q21,** `records/author-calls.md:715`,
  `unreviewed`, survivors (a) and (g). Without it the design can carry
  everything above, the SPEC's preconditions (the translation's known-gaps
  run and its TRANSLATE audit, Q14) and every part of Shape A whose form both
  survivors share. The mint waits because the packet's MAC input and the
  seal's return differ between them (§7).

**Prior art.** No `FD` row pins how a library keeps an AEAD's key off raw
ChaCha20 at counter 0, as `docs/arcs/parts/crypto-primitives-K55.md:683-689`
and `docs/arcs/parts/crypto-primitives-K57.md:844-851` record, each owing it as
research. RFC 8439's own AEAD starts the stream at 1 (`RFC8439:1250`), the
rule `E253` types. No query ran here.

**Owed outside this file, none written here:**
- `docs/arcs/crypto-primitives-arc.md:1223`: the ⚑ of 2026-11-22 gives the
  counter-0 refusal to this row with `E253`; `E253` holds it (step 1 the
  entries, step 4 the reach), and this row's half is part 5 removing `pl-otk`
  before step 4. The same cell reads `:733` "widened to the composition" and
  `unreviewed`; it is `dissolved`.
- `docs/arcs/parts/crypto-primitives-K57.md:812-819`: item 4's order, not
  buildable; the order above.
- `docs/elements/specs/E253-chacha20-held-requirements-2-3-SPEC.md:631`: step
  4's waits gain `K30`'s token, through part 5 and `E246` step 4.
