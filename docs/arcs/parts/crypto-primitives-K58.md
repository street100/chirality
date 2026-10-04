---
row: crypto-primitives/K58
arc: crypto-primitives
title: the ChaCha20-Poly1305 AEAD of RFC 8439 §2.8. **The problem it solves**: one seal that hides and authenticates under a 256-bit key and a 96-bit nonce, on the pair's two assumptions and none of Keccak's. Its one-time key is ChaCha20's counter-0 block (`lib/crypto/poly1305.chiral:209-210`), so the composed tag's bound is Poly1305's with ChaCha20 standing in as a PRF: AEADLIMITS:486-498 gives the integrity advantage v(L+1)/2^103 as a reduction to Poly1305, and the composition analysis it rests on (AEADLIMITS:942-944) holds no pin, `KP1`. The row holds the built composition to this arc's requirements. **The nonce** comes from `K30`'s cell: RFC8439:996-999 makes it unique under one key and never random, RFC8439:1430-1433 states what a repeat loses, and today the seal takes it from its caller (`lib/crypto/poly1305.chiral:213`). **The key** is under `K36`'s index (E214), its ciphertext and tag indexed by the key's binding and the domain. **The limits** are stated numbers: the cap on failed verifications from AEADLIMITS:500, set against `K30`'s question 3 on forgery per key, and P_MAX at RFC8439:1212-1213. **The tag check** is constant time, RFC8439:1477-1479, which `te-fold` shapes (`lib/crypto/poly1305.chiral:223-230`) and `K54` checks. **Requirement 1**: the translation `docs/translations/aead-chacha20-poly1305.md` is `draft` with its known-gaps slot UNRUN (`:22`), and it owes that slot and `pipeline-audit` at TRANSLATE level. **Requirement 3**: RFC 8439 §2.8.2 and Appendix A.5 as declared data under `K24`. Build ownership is unchanged: `N1` built it and keeps it ⚑ **WIDENED 2026-10-04, CP-33.** This AEAD does not commit to its key: a ciphertext and tag that verify under two chosen keys can be built, from memory and unpinned, the partitioning-oracle literature `records/findings.md:2808` lists unfetched. So no lock that `key-custody/KC14` makes rests on this AEAD alone, and where one does, `K19`'s key-commitment candidates apply here. Research owed: `KG2`
kind: tool
origin: bind
req: 1, 3, 4, 7, 8
status: blocked
updated: 2026-10-04
---

# crypto-primitives/K58: the ChaCha20-Poly1305 AEAD of RFC 8439 §2.8. **The problem it solves**: one seal that hides and authenticates under a 256-bit key and a 96-bit nonce, on the pair's two assumptions and none of Keccak's. Its one-time key is ChaCha20's counter-0 block (`lib/crypto/poly1305.chiral:209-210`), so the composed tag's bound is Poly1305's with ChaCha20 standing in as a PRF: AEADLIMITS:486-498 gives the integrity advantage v(L+1)/2^103 as a reduction to Poly1305, and the composition analysis it rests on (AEADLIMITS:942-944) holds no pin, `KP1`. The row holds the built composition to this arc's requirements. **The nonce** comes from `K30`'s cell: RFC8439:996-999 makes it unique under one key and never random, RFC8439:1430-1433 states what a repeat loses, and today the seal takes it from its caller (`lib/crypto/poly1305.chiral:213`). **The key** is under `K36`'s index (E214), its ciphertext and tag indexed by the key's binding and the domain. **The limits** are stated numbers: the cap on failed verifications from AEADLIMITS:500, set against `K30`'s question 3 on forgery per key, and P_MAX at RFC8439:1212-1213. **The tag check** is constant time, RFC8439:1477-1479, which `te-fold` shapes (`lib/crypto/poly1305.chiral:223-230`) and `K54` checks. **Requirement 1**: the translation `docs/translations/aead-chacha20-poly1305.md` is `draft` with its known-gaps slot UNRUN (`:22`), and it owes that slot and `pipeline-audit` at TRANSLATE level. **Requirement 3**: RFC 8439 §2.8.2 and Appendix A.5 as declared data under `K24`. Build ownership is unchanged: `N1` built it and keeps it ⚑ **WIDENED 2026-10-04, CP-33.** This AEAD does not commit to its key: a ciphertext and tag that verify under two chosen keys can be built, from memory and unpinned, the partitioning-oracle literature `records/findings.md:2808` lists unfetched. So no lock that `key-custody/KC14` makes rests on this AEAD alone, and where one does, `K19`'s key-commitment candidates apply here. Research owed: `KG2`

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.
>
> The heading is the roster cell, quoted whole by the scaffold. In short: the
> ChaCha20-Poly1305 AEAD of RFC 8439 §2.8, the built composition held to the
> arc's requirements.

## 1. The obligation

- **The row:** the built AEAD composition (`lib/crypto/poly1305.chiral:187-245`)
  answers to a native gate of its own. That gate holds RFC 8439's two AEAD rows,
  §2.8.2 and A.5, read in place from the pin. It holds the round trip and the
  tamper refusals as laws over the module's own seal and open. It holds a
  mutant set in which every mutant of the composition turns a row red or is
  recorded as a finding. The element's SPEC states the limits as numbers:
  P_MAX as the instance of the stream refusal `K57` owns, and the cap on
  failed verifications from AEADLIMITS:500 as a formula whose probability is
  the author's. It states that the AEAD does not commit to its key. Each other
  requirement the cell names is routed to its owner, and this design measures
  what that leaves.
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
| `pl-otk`, the first 32 bytes of the counter-0 block | `:209-210` | IMPLEMENTED | `aead-seal` `:216`, `aead-open` `:242` |
| `aead-seal`: the stream from counter 1, the tag appended; key and nonce are `Bytes` from the caller | `:213-216` | IMPLEMENTED | `tools/test/crypto.sh:211` (G4) |
| `OpenR`, `op-ok` or `op-bad` | `:219` | IMPLEMENTED | `aead-open` |
| `te-fold` and `tag-eq`: sixteen byte pairs XORed, folded by `bor`, one test | `:223-227`, `:229-230` | IMPLEMENTED | `aead-open` `:242` |
| `aead-open`: a blob shorter than 16 refused, the tag checked, decryption only on a match | `:234-245` | IMPLEMENTED | `crypto.sh:215`, `:219` (G5, G6) |
| the key and nonce length contract, in prose | `:3-9` | comment only | nothing checks it |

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

**The routes the row names, and their state.**

| route | owner | state |
|---|---|---|
| the pattern: a native gate in the element's own SPEC | E205 SPEC §4 (`docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:221-237`) | audited |
| the two siblings that took the pattern for RFC 8439 | `K56` (`docs/arcs/parts/crypto-primitives-K56.md:214-238`), `K57` (`docs/arcs/parts/crypto-primitives-K57.md:238-273`) | designed; both `status: blocked`, on `records/author-calls.md:707` and `:708` |
| the counter wrap and P_MAX | `K57` Q5 (`K57.md:318`): `chacha-xor` refuses `ctr + ⌈len/64⌉ > 2^32`, which at counter 1 admits exactly P_MAX; `K58` states P_MAX as that instance | designed, blocked on `:708` |
| `pl-otk`'s two mutants, counter 1 and bytes past 32 | `K56`'s mutant group (`K56.md:231`), convicted by A.4 | designed |
| the key and nonce typed at 32 and 12 bytes | `K57` Shape A part 1 (`K57.md:240-247`); RFC8439:1210, `:1218` | designed, on `:708` |
| the vectors read in place from the pin | `K24` Shape B, whose Q9 hands RFC 8439's vectors to `K56` to `K58` (`docs/arcs/parts/crypto-primitives-K24.md:193`) | `status: blocked` on `records/author-calls.md:700` |
| the native judge floor, raw `.chiral` plus `.port` | `E208`; `records/author-calls.md:698` | minted; ruled |
| new gates written in chirality | `records/author-calls.md:546` | ruled |
| the nonce as a linear token from a counter cell | `K30` Shape C (`docs/arcs/parts/crypto-primitives-K30.md:161-180`); its site table (`:264-269`) has no row for this AEAD, the CP-32 drift its cell names | designed, blocked on `:682`, `:683` |
| the probability that sets the failed-verification cap | `K30` Q3 (`K30.md:288`), `records/author-calls.md:683` | unreviewed |
| the one-time key from the counter-0 block, spent once | `K55`'s `otk-chacha0` and `otk-chacha0-open` (`docs/arcs/parts/crypto-primitives-K55.md:233`, `:239-242`) | designed, blocked on `:704` |
| the ciphertext and tag indexed by key binding and domain | `E214` (`docs/elements/catalog.md:663`); `K36`'s cell names this AEAD | minted, design |
| the constant-time compare | `K54` (`docs/arcs/crypto-primitives-arc.md:1205`), last in the arc by `records/author-calls.md:672` | open |
| phase 31's G4 to G6 | `enforcement/N39` (`docs/arcs/enforcement-arc.md:593`), which keeps the phase | open |
| which sites take this tag and which the duplex's | `records/author-calls.md:696` | unreviewed |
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
   gives the cap on failed verifications as a number for this AEAD.
7. **The absence of key commitment is not stated at the module.** FD-101 pins
   it. The translation (§8, `:131-133`) still reads it as an open question.

Routed, not this row's delta: the nonce's token (`K30`); the one-time key's
carrier (`K55`); the typed key and nonce and the refusal of the wrap (`K57`);
the index (`E214`); constant time (`K54`); phase 31's own rows
(`enforcement/N39`); the position check (`K33`); the lock's commitment
transform (`records/author-calls.md:701`). The translation's known-gaps slot
and its TRANSLATE audit are a `translate` run and a `pipeline-audit` run on the
existing artifact, not an element's code.

**Verdict:** a real delta: one gate (items 1 to 5) and two statements in the
element's SPEC (items 6 and 7). The kernel and the composition's bytes stand.

## 4. The shapes

The tree settles where a gate lives: in the element's own SPEC, as E205's §4
does, and native (`records/author-calls.md:546`, `:698`). `K56` and `K57` took
that form for the other two parts of RFC 8439. The tree does not settle two
things: whether the AEAD's rows need an element of their own or ride in a
sibling's, and whether the AEAD's entry itself refuses an over-long message.

### Shape A: one element, the AEAD's gate and its stated limits
- **Form:** a native judge on `E208`'s floor, raw `.chiral` plus `.port`, and a
  SPEC that states the limits. Four parts:
  1. **Vectors**, read in place from `RFC8439` through `K24`'s reader: §2.8.2
     seal and open, A.5 open and seal, each compared on every byte.
  2. **Laws** over the module's own `aead-seal` and `aead-open`, on samples
     declared in the judge (E205's precedent):
     - the round trip at lengths 0, 1, 15, 16, 17, 63, 64, 65 and 129, under
       empty and non-empty aad;
     - on the module's own sealed blob, each of these returns `op-bad`: a flip
       in the ciphertext, a flip in the aad, a flip in the tag's first byte, a
       flip in the tag's last byte, and the blob cut to 15 bytes.
  3. **Mutants.** Each is built and run, and each is listed with the row
     measured to convict it (§2):
     - the seal at counter 0 (§2.8.2, round trip);
     - the open at counter 0 (A.5, round trip);
     - the length fields swapped;
     - aad unpadded;
     - ciphertext unpadded;
     - aad dropped from the MAC;
     - the aad length dropped;
     - the MAC taken over the plaintext;
     - the compare always true;
     - the compare over 8 bytes (convicted only by the flip of the tag's last
       byte).

     The dropped length guard is listed as a survivor and a finding, and no row
     claims it.
  4. **Stated in the SPEC, not tested:**
     - P_MAX = 274,877,906,880 bytes, the instance at counter 1 of `K57`'s
       refusal (`K57.md:318`);
     - C_MAX = P_MAX + 16 and A_MAX = 2^64 − 1 (`RFC8439:1215`, `:1220`);
     - the cap on failed verifications, v ≤ p·2^103/(L+1) (AEADLIMITS:500).
       `p` comes from `records/author-calls.md:683`, and `L` is the profile's
       largest aad plus plaintext, in 16-byte blocks;
     - *not key-committing*, FD-101.
- **Costs:** one judge and its fixture. It waits on `E208`'s floor and on
  `K24`'s reader (`records/author-calls.md:700`). This element changes neither
  the kernel nor the composition's code. Its entry's types follow `K57`'s
  ruling on `:708`.
- **Forbids:** an expected side computed by a second program, since every
  expected byte is the RFC's. It also forbids a refusal of P_MAX + 1 at the
  AEAD's own entry, which it leaves to the stream.

### Shape B: Shape A plus a second form written from §2.8.1's pseudocode
- **Form:** the composition written again from `RFC8439:1239-1256`, over the
  same kernels, and compared with the module on declared samples.
- **Costs:** about the composition's own size (`:189-245`, about 55 lines),
  Rule 2's ✗ at near 1:1. It shares both kernels with the module, so it reaches
  only the composition layer. There, the vectors convicted every one of the
  ten output-changing mutants measured.
- **Forbids:** nothing new. Its reach is the question
  `records/author-calls.md:702` asks at Keccak and `:707` asks at Poly1305.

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

### Shape E: no element; the rows join `enforcement/N39`'s port of phase 31
- **Form:** `N39` ports `crypto.sh` and gains A.5 and the mutants.
- **Costs:** a port absorbs a design (`docs/arcs/enforcement-arc.md:593`), and
  the laws and the limits have no owner.
- **Forbids:** the E205 pattern that `K56`, `K57` and `K15`'s Q2 adopted
  (`docs/arcs/parts/crypto-primitives-K15.md:277`).

## 5. The call

- **Chosen:** Shape A. B is held on `records/author-calls.md:702` and `:707`,
  and D is taken only if `:708` rules `K57`'s option (b).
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
| 1 | Which vectors, and how they are read | RESOLVED: §2.8.2 and A.5, seal and open each, read in place from `RFC8439` | `K24` Shape B and Q9 (`docs/arcs/parts/crypto-primitives-K24.md:193`). The reader waits on `records/author-calls.md:700`, cited and unanswered |
| 2 | The mutant set | RESOLVED: the ten in §4 Shape A part 3, each with its convicting row; the dropped length guard recorded as a survivor | Measured in §2. Requirement 3 (`docs/arcs/crypto-primitives-arc.md:107`) records a mutant no check convicts as a finding. `pl-otk`'s two mutants stay in `K56`'s group (`K56.md:231`), where A.4 convicts them, and are not duplicated |
| 3 | The compare over 8 bytes surviving G6 | RESOLVED: the gate holds a flip of the tag's last byte | RFC8439:1483-1484 forbids truncation. The row is r5, measured |
| 4 | The length guard at `:236` | RESOLVED: kept, named as the one survivor, and the slice it prevents reported | `sl.prog`: `bslice` at start −1 returns 16 bytes from a 15-byte buffer. The prelude's range behaviour is not this row's: `records/author-calls.md:97` rules a trap at `nb-bslice`, which covers `i < 0` (`docs/arcs/parts/diagnostics-L5.md:602`) and would convict m10 by r7 once built. The lens row is owed (§6) |
| 5 | The judge's floor and file kind | DEFERRED(`E208`) | Raw `.chiral` plus `.port`, `records/author-calls.md:698`. Mutants are built by the front end, as `crypto.sh:368-398` builds M2 |
| 6 | P_MAX and the wrap | NEEDS-AUTHOR, an existing call: `records/author-calls.md:708`. ⚑ Read DEFERRED(`crypto-primitives/K57`) until the DESIGN audit of 2026-10-04: `K57` is `status: blocked` on `:708`, whose option (b) holds the typed entry and its wrap refusal, and under (b) this row's chosen shape becomes D. The shape waits on the author, not on a row | `K57` Q5 (`K57.md:318`): the stream refuses `ctr + ⌈len/64⌉ > 2^32`, which at counter 1 is P_MAX, `RFC8439:1212-1213`. `K58` states it in its SPEC. If `records/author-calls.md:708` rules (b), Shape D's check at `aead-seal` is the fallback, one comparison |
| 7 | The key and nonce types at the AEAD's entry | DEFERRED(`crypto-primitives/K57`) | K_LEN 32 and N_MIN = N_MAX = 12 (`RFC8439:1210`, `:1218`). Under `:708` (a), the AEAD's entries take `K57`'s key and nonce types at `:210`, `:215` and `:244`, counted in `K57`'s costs (`K57.md:263-265`). Under (b) they stay `Bytes` |
| 8 | The cap on failed verifications | DEFERRED(`crypto-primitives/K30`) | The formula is AEADLIMITS:500, v ≤ p·2^103/(L+1). At `K30`'s recommended p = 2^-50 and L = 63 blocks (1,008 bytes of aad plus plaintext), the cap is 2^47 failures per key. At p = 2^-32 it is 2^65, past any 64-bit count. `p` is `records/author-calls.md:683`'s to set. The count lives with the receiver's state, in `K30` and in `K55`'s `otk-chacha0-open` (`K55.md:239-242`) |
| 9 | The nonce from a token (requirement 4) | DEFERRED(`crypto-primitives/K30`) | `K30` Shape C. Its site table owes the AEAD's row (CP-32 drift). The seal keeps its caller's nonce until `K30` lands |
| 10 | The one-time key (requirement 4) | DEFERRED(`crypto-primitives/K55`) | `otk-chacha0` replaces `pl-otk`'s bytes once `:704` is ruled. The gate's vectors hold across that change. ⚑ **A deferral cycle, found by the DESIGN audit.** `K55` Q9 defers the rewiring of `aead-seal` and `aead-open` onto its generators to this row (`docs/arcs/parts/crypto-primitives-K55.md:283`), and Shape A changes no line of `poly1305.chiral`. The rewiring has no owner. FLAG |
| 11 | The index (requirement 8) | DEFERRED(`E214`) | `K36`'s cell names this AEAD's ciphertext and tag. Lowering at a concrete index waits on GAP-29 |
| 12 | Constant time | DEFERRED(`crypto-primitives/K54`) | RFC8439:1477-1480. `te-fold` reads all sixteen pairs before one test (`:223-227`), and its branches read the index and buffer lengths, which are public. A compare that exits early gives the same output, so no functional row convicts it. It is `K54`'s to check by form |
| 13 | Key commitment | RESOLVED: stated as absent, a property of the object | FD-101 (`records/findings.md:3737`) pins it, and no lock rests on this AEAD alone. Which transform a lock takes is `records/author-calls.md:701`, cited and unanswered |
| 14 | Requirement 1, the translation | RESOLVED: a precondition of the SPEC, carried in §6 *Waits on*; requirement 1 (`docs/arcs/crypto-primitives-arc.md:98`) names the two runs, a `translate` run on `docs/translations/aead-chacha20-poly1305.md` and then `pipeline-audit` at TRANSLATE. ⚑ Read DEFERRED to that document until the DESIGN audit of 2026-10-04; a translation is neither an `E#` nor a roster row | The known-gaps slot now has its content pinned: FD-101 for commitment, FD-102 for the bound. Requirement 1 puts the translation first, so both runs are owed before the SPEC. Not this element's code |
| 15 | Requirement 7, the position | RESOLVED: per parcel, with a 16 B tag and a 12 B nonce on the wire | `.planning/REACH-MODEL.md:513`, `:519`, agent tier, cited because requirement 7 names it the authority (`docs/arcs/crypto-primitives-arc.md:145`). The AEAD makes no public-key call. The gate row that shows it is `K33`'s |
| 16 | The bound | RESOLVED: no gate row; the number is FD-102's | A bound cannot be tested. FD-102 gives it single-user in the standard model, DGGP Theorem 4.1, and multi-user only in the ideal-permutation model |
| 17 | A second form from §2.8.1 (Shape B) | NEEDS-AUTHOR, existing calls: `records/author-calls.md:702` and `:707`. ⚑ Read *held* until the DESIGN audit of 2026-10-04: requirement 3 asks for a differential (`docs/arcs/crypto-primitives-arc.md:107`), Shape A omits it, and only these calls can release that half | The same question at Keccak and Poly1305. Rule 2 scores it ✗ near 1:1, and this run measured no output-changing mutant that only it would catch. Not re-asked |
| 18 | Which sites take this tag, and whether a duplex squeeze keys Poly1305 | not this row's | `records/author-calls.md:696`, `:697`, cited and unanswered |
| 19 | Project Wycheproof's AEAD edge cases | owed research, unpinned | §2 prior art |

**NEEDS-AUTHOR:** none new. The row waits on existing calls `:683`, `:700`,
`:701`, `:702`, `:704`, `:707` and `:708`. Each is cited above, and none is
answered here. ⚑ **Split by the DESIGN audit, 2026-10-04.** Three of them
decide the chosen shape, so they block the mint and set `status: blocked`:
`:708` decides A or D (Q6), and `:702` with `:707` decide whether requirement
3's differential is answered without Shape B (Q17). The other four constrain
the build or the SPEC and leave the shape alone: `:700` is `K24`'s reader,
`:683` sets `p` in a stated formula, `:704` changes `pl-otk`'s bytes under
vectors that hold, and `:701` is the lock's, outside this row.

**Drift, reported and not edited** (the arc file, the translation and the
module are outside this run's surface):

- `docs/arcs/crypto-primitives-arc.md:1223` reads the composition analysis as
  holding *"no pin, `KP1`"*. FD-102 pins it (CCPOLYSU, CCPOLYMU) and answers
  `KP1`.
- The same cell's ⚑ calls the absence of commitment *"from memory and
  unpinned"* and points at `records/findings.md:2808`. FD-101 (`:3737`) pins
  it.
- The cell cites `te-fold` at `:223-230`. `te-fold` is `:223-227`, and `tag-eq`
  is `:229-230`.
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
- `K55` Q9 (`docs/arcs/parts/crypto-primitives-K55.md:283`) defers the
  rewiring to this row, and Q10 here defers it back (FLAG). Added by the DESIGN
  audit.

RESOLVED cites a settled doc. DEFERRED points at something that already exists.
NEEDS-AUTHOR sets `status: blocked` and earns a row in [[records/author-calls]].

## 6. The mint packet

- **Elements:** one. The vectors, the laws and the mutants constrain each
  other. Each mutant is listed with the row measured to convict it. The flip of
  the tag's last byte exists because the compare mutant survives every other
  row. The stated limits sit in the same SPEC as the rows that hold the
  composition. The composition stays `native-protocol/N1`'s and is not
  re-minted.
- **Band:** `UNASSIGNED`. The arc holds no reserved block
  (`docs/arcs/crypto-primitives-arc.md:14`), so the mint takes the next free
  number tree-wide.
- **Catalog row:**
  `| E<NN> | **The ChaCha20-Poly1305 AEAD held to requirement 3: a native judge reproduces RFC 8439's two AEAD rows read in place, checks the round trip and the tamper refusals on the module's own seal, and turns red under every named mutant; its SPEC states P_MAX, C_MAX, A_MAX, the failed-verification cap and the absence of key commitment.** Rows: §2.8.2 and A.5, seal and open. Laws: open(seal(p)) = p at nine lengths under empty and non-empty aad; a flip in the ciphertext, the aad, the tag's first byte or its last byte, and a 15-byte blob, each op-bad. Mutants: seal or open at counter 0, length fields swapped, aad or ciphertext unpadded, aad dropped from the MAC, aad length dropped, MAC over the plaintext, compare always true, compare over 8 bytes. The dropped length guard survives every row and is a finding | tool | RFC 8439 §2.8, §2.8.2, A.5 (RFC8439:1093, :1258, :2331); AEADLIMITS:486-500 | SPEC | Phase 31 runs §2.8.2 alone; A.5 never ran, and it matches. A compare over 8 bytes survives phase 31. P_MAX is K57's refusal at counter 1; the cap's probability is records/author-calls.md:683's; FD-101 pins the absence of key commitment. A second form waits on :702 and :707 | SH |`
- **Ledger row:**
  `| E<NN> | aead-gate | design | ChaCha20-Poly1305's native gate: §2.8.2 and A.5 read in place, the round-trip and tamper laws on its own seal, ten named mutants each with its convicting row, one survivor recorded; P_MAX, C_MAX, A_MAX, the failure cap and the absence of commitment stated; the nonce is K30's, the key K55's, the types K57's, the index E214's, constant time K54's | E205, E208, E214, K24, K30, K54, K55, K57 | SH |`
- **Size:** one judge module and a fixture, with mutants built by the front
  end. About 150 to 250 lines. The basis: `base.prog` and `rt.prog` hold eight
  rows, the hex reader and the copy of the composition in about 90 lines with
  the vectors as literals, and read in place under `K24` the data costs
  nothing. The mutant block, on `crypto.sh:368-398`'s model, is about 30 lines
  for one mutant, shared across ten. No line of `lib/crypto/poly1305.chiral`
  changes under Shape A. Nothing is measured yet; the SPEC stage sizes it.
- **Waits on:** `E208`'s floor; `K24`'s reader (`records/author-calls.md:700`);
  the translation's known-gaps run and its TRANSLATE audit (§5 Q14), before
  the SPEC. Before the mint: `records/author-calls.md:708`, since the catalog
  row's *"P_MAX is K57's refusal at counter 1"* holds only under its option
  (a), and `:702` with `:707` (§5 Q17). Added by the DESIGN audit.
- **Owed outside this file:** the drift listed in §5, and a lens row for
  `bslice` returning a slice that starts before its buffer (§2, `sl.prog`),
  beside PRB-47 and PRB-115. None is written here, since this run's write
  surface is this artifact alone.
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
