---
row: crypto-primitives/K56
arc: crypto-primitives
title: Poly1305 as the one-time MAC. **The problem it solves**: a 16-byte tag whose forgery bound rests on no computational assumption once its key is uniform and used once, which is why a quantum adversary leaves it *"untouched"* (`.planning/CRYPTO-MODEL.md:48`). RFC8439:1411-1414 states the bound, rejection with probability 1-(n/(2^102)) for a 16n-byte message after 2^64 legitimate ones; that the bound is unconditional given a uniform key is the tree's reading, and its pin is `KP1`. The duplex tag solves a different problem on a different assumption, the term S/2^τ under an ideal Keccak-p[1600, 12] (FD-95, `records/findings.md:3629`). The row holds the built MAC to this arc's requirements. **Its key** is `K55`'s. **Its field arithmetic** mod 2^130-5 selects its result with a branch on a secret carry (`lib/crypto/poly1305.chiral:108-131`), the hazard RFC8439:1450-1466 names; it is a named site of `K54` and a limit until `K54` lands. **Requirement 3** in the form `K15`, `K16`, `K24` and `K38` fix at f[1600]: the five-limb form against a form written from RFC 8439 §2.5, the field's laws at the prime on samples, the RFC vectors as declared data under `K24`, and mutants that must go red, a dropped clamp on `r`, `s` added mod 2^130 in place of 2^128, and the final select inverted. The only gate today is RFC 8439's vectors in shell (phase 31). **Requirement 8**: its tag indexed by its key's binding under `K36` (E214). Requirement 1 by `docs/translations/aead-chacha20-poly1305.md`; requirement 7's position is its design's to declare. No tag is truncated, RFC8439:1483-1484. Build ownership is unchanged: `N1` built it and keeps it
kind: tool
origin: bind
req: 1, 3, 5, 7, 8
status: draft
needs-author: []
updated: 2026-10-15
---

# crypto-primitives/K56: Poly1305 as the one-time MAC. **The problem it solves**: a 16-byte tag whose forgery bound rests on no computational assumption once its key is uniform and used once, which is why a quantum adversary leaves it *"untouched"* (`.planning/CRYPTO-MODEL.md:48`). RFC8439:1411-1414 states the bound, rejection with probability 1-(n/(2^102)) for a 16n-byte message after 2^64 legitimate ones; that the bound is unconditional given a uniform key is the tree's reading, and its pin is `KP1`. The duplex tag solves a different problem on a different assumption, the term S/2^τ under an ideal Keccak-p[1600, 12] (FD-95, `records/findings.md:3629`). The row holds the built MAC to this arc's requirements. **Its key** is `K55`'s. **Its field arithmetic** mod 2^130-5 selects its result with a branch on a secret carry (`lib/crypto/poly1305.chiral:108-131`), the hazard RFC8439:1450-1466 names; it is a named site of `K54` and a limit until `K54` lands. **Requirement 3** in the form `K15`, `K16`, `K24` and `K38` fix at f[1600]: the five-limb form against a form written from RFC 8439 §2.5, the field's laws at the prime on samples, the RFC vectors as declared data under `K24`, and mutants that must go red, a dropped clamp on `r`, `s` added mod 2^130 in place of 2^128, and the final select inverted. The only gate today is RFC 8439's vectors in shell (phase 31). **Requirement 8**: its tag indexed by its key's binding under `K36` (E214). Requirement 1 by `docs/translations/aead-chacha20-poly1305.md`; requirement 7's position is its design's to declare. No tag is truncated, RFC8439:1483-1484. Build ownership is unchanged: `N1` built it and keeps it

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** the built Poly1305 (`lib/crypto/poly1305.chiral`) answers to a
  native gate of its own that reproduces RFC 8439's Poly1305 vectors as declared
  data, checks the ring's laws and the boundary facts at p = 2^130 − 5 on
  samples, and runs a mutant set
  where every mutant turns a row red. Each other requirement the row names is
  routed to the row that owns it, and this design measures what that leaves.
- **Serves:** requirement 3 of [[arcs/crypto-primitives-arc]] (`:107`),
  *"Correctness is checked by laws and by a differential, beside the vectors."*,
  whose observable asks that *"the published vectors live in a declared form
  rather than in shell"*. Requirements 1 (`:98`), 7 (`:145`) and 8 (`:162`) are
  read in §5 and disposed there, since each has another owner.
- **Goal:** [[goals/own-web]], condition 4 (`docs/goals/own-web.md:46`).

## 2. What the tree holds

Measured. The bank comes first: a feature that is one thing elsewhere is here a
sum of shards, each in its own home, usually mostly built.

- **Bank:** [[banks/verification]] (`docs/banks/INDEX.md:33`), the row being a
  gate. Shard 5, the Python oracle, is CUT (`docs/banks/verification.md:206-207`),
  so no outside implementation is a gate's expected side. Shard 7, expectation
  provenance and the run-the-mutant rule (`:260`), ranks an expected side
  (`lib/evidence/expect.chiral:20-21`). Rule 1 of
  `docs/definitions/testing-floors.md:108` and Rule 2 at `:115-124` price a
  differential. No bank covers a MAC or a field: the kernel is one module and
  needs none.

**The kernel, read 2026-10-04 at `7c3580f`.**

| what exists | where | rung | reached by |
|---|---|---|---|
| Poly1305 over five 26-bit limbs: load, clamp, add, mul, final reduction, the tag | `lib/crypto/poly1305.chiral:46-185` | IMPLEMENTED | `aead-seal` `:217-225`, `aead-open` `:245-259`; no other importer in `lib/` or `prog/` (grep for `crypto/poly1305` and `poly1305-mac`). ⚑ 2026-10-14: the entries read `:213-216` and `:234-245` before PRB-115's fix (`2e20161`) |
| the key's length and single use, a stated contract and no type | `:3-9`; `poly1305-mac` takes `Bytes` `:183` | contract only | every caller |
| the limb-bound argument, prose | `:11-14`; LIM-21 at `records/lenses/limits.md:285-294` | comment only | nothing checks it |
| the final select, a branch on the secret carry `g4` | `:130-133` | IMPLEMENTED, not constant time | `f-final` `:111`. Named in the arc's cells (`docs/arcs/crypto-primitives-arc.md:1205`, `:1221`) and recorded as LIM-29 (`records/lenses/limits.md:397`), about `K56` and `K54` (`:403`). ⚑ 2026-10-14: this read "owner `K54`"; LIM-29's owner field reads none (`:408`) |
| the tag: h mod 2^128 plus s, carried across four u32 words | `:164-179` | IMPLEMENTED | `poly1305-mac` |
| the one-time key from ChaCha20's counter-0 block | `pl-otk` `:209-210` | IMPLEMENTED | both AEAD entries |
| the tag compare, folded over 16 bytes | `te-fold` `:232-239` | IMPLEMENTED | `aead-open`; K58's and K54's. ⚑ 2026-10-14: this read `:223-230` before `2e20161` |

**The gate, phase 31** (`tools/test/run-tests.sh:367`, `tools/test/crypto.sh`, 403
lines, shell).

| row | what it checks | where |
|---|---|---|
| G3 | the §2.5.2 tag, 16 bytes | `crypto.sh:356-357` |
| G4 | the §2.8.2 seal, ciphertext and tag, so a second Poly1305 tag under a ChaCha20 key | `:359-360` |
| G5, G6 | open returns the plaintext; a flipped ciphertext byte opens to `op-bad` | `:362-366` |
| M2 | the weight-5 carry fold dropped in `f-mul`, built and run; G3 must go red | `:368-398` |

No other Poly1305 vector and no law runs anywhere. `grep -n 'A\.3\|A\.4'
tools/test/*.sh` returns nothing.

**The pin.** `.planning/sources/RFC8439.txt` holds A.3 at `:1977`, eleven
vectors (#1 `:1986`, #2 `:2002`, #3 `:2052`, #4 `:2135`, #5 `:2155`, #6 `:2168`,
#7 `:2191`, #8 `:2205`, #9 `:2219`, #10 `:2247`, #11 `:2262`), and A.4 at
`:2276`, three key-generation vectors (`:2278`, `:2303`, `:2317`). #5 to #11
carry their purpose in their headings: partial reduction (`:2155`), s
overflowing 2^128 (`:2168`), a result at exactly 2^130 − 5 and − 6
(`:2205`, `:2219`), and the 5*H+L reduction (`:2247`, `:2262`).

**Measured 2026-10-04, this run.** Probes in
`/root/.claude/hermes/cache/scratch/k56/`, run by `bin/chirality run`. ⚑ 2026-10-14: these probes are gone, and the table below is the model's. §7 re-measures the set natively on the live module at `2e20161`, 26 mutants with one edit each, and finds one survivor of every RFC row, the second reduction pass's carry.

- The built kernel reproduces **all eleven A.3 tags** (`a3f.prog` returns
  `2047 − Σ 2^(n−1)·match_n` and exits 0) and **all three A.4 one-time keys**
  through `pl-otk` (`a4.prog` exits 7, bits 0 to 2 set). Nothing in the kernel
  needs fixing for these rows.
- The previous run's A.3 #10 mismatch came from its parser, which read Python's
  `splitlines` positions as file lines. The pin's form feeds count as line
  breaks there and shifted every anchor past `:2155`, so the label "#10" was
  reading #8's data with #10's tag. Parsed by heading, the limb model
  (`model.py`, built from `k56mut.py`) matches §2.5.2, §2.8.2, A.3 #1 to #11 and
  A.4 #1 to #3.
- **Mutants on the model**, each run against the thirteen tag rows (§2.5.2,
  §2.8.2, A.3 #1 to #11) and against laws on 300 samples, with the built kernel
  measured only unmutated:

| mutant | rows red | today's G3/G4 | laws red |
|---|---|---|---|
| clamp dropped on `r` | §2.5.2, §2.8.2, A.3 #3, #4 | red | — |
| **s added mod 2^130, low 128 bits kept** | **none; 0 of 20,000 random keys and messages differ** | green | — |
| carry from s word 0 into word 1 dropped | §2.8.2, A.3 #4, #6 | G3 green, G4 red | — |
| carry into word 2 dropped | §2.5.2, §2.8.2, A.3 #6 | red | — |
| carry into word 3 dropped | §2.5.2, A.3 #4, #6 | G3 red, G4 green | — |
| final select inverted | all thirteen | red | `f-final(p) = 0`, `f-final(p−1) = p−1` |
| select boundary `<` read as `<=` | **A.3 #5 alone** | **both green** | `f-final(p) = 0` |
| one fold weight 5 read as 4 in `t0` | §2.5.2, §2.8.2, A.3 #3, #4 | red | commutativity, associativity, 300 of 300 |
| every fold weight 5 read as 4, or as 6 (native, `law2.prog`) | A.3 #3, #4, #7, #8, #10, #11, G3 | red | **commutativity and associativity hold, 0 of 200 each** (`law.prog`); 2^65 · 2^65 reads 4 or 6 through `f-final`, not 5 (`law3.prog`) |
| M2, the top fold dropped | §2.5.2, §2.8.2, A.3 #3, #4, #7, #8, #10, #11 | red | associativity, 300 of 300 |
| the 2^128 pad bit dropped from full blocks (native, `pad.prog`) | A.3 #3, #4, #5, #7, #8, #10, #11 | red | — |
| the `01` length marker dropped from the short block (native, `pad.prog`) | A.3 #3, #4 | G3 red, G4 green | — |
| `pl-otk` at counter 1, or bytes 32 to 63 | all three A.4 rows | G3 green, G4 red (§7, p13 and p14). ⚑ 2026-10-14: this cell read "not reached" | — |
| the tag cut to 8 bytes | every row, by length | red | — |
| control, not a mutant: the select rewritten masked, the form `K54` would read | none, and no law breaks, so the gate would hold that rewrite | green | — |

  "s mod 2^130" cannot be convicted: (h + s) mod 2^130 keeps the same low 128
  bits as (h + s) mod 2^128, so the mutant is equivalent. The select-boundary
  mutant survives phase 31 today, which requirement 3 (`docs/arcs/crypto-primitives-arc.md:107`)
  records as a finding against the gate. A uniform change of the fold weight
  keeps the ring's laws: multiplication mod 2^130 − w is still commutative and
  associative, so those two laws cannot see which modulus the code reduces by.
  The law that does see it is 2^130 ≡ 5: `f-mul` of 2^65 by 2^65 read through
  `f-final` is `5 0 0 0 0` on the built kernel and `4` or `6` under the uniform
  mutants (`law3.prog`, run by the DESIGN audit). Both pad-bit mutants were run
  natively against the built kernel by the DESIGN audit (`pad.prog`, control
  all green). The pad bit dropped turns A.3 #3, #4, #5, #7, #8, #10, #11, G3 and
  G4 red. The marker dropped turns A.3 #3, #4 and G3 red and leaves G4 green.
  The message lengths are 64, 375, 375 and 127 bytes for #1 to #4, so #1's
  64-byte message has no short block for the marker to reach.

**The routes the row names, and their state.**

| route | owner | state |
|---|---|---|
| the key, typed and used once | `K55` (`docs/arcs/crypto-primitives-arc.md:1220`) | minted as E246 (`37a815c`, `docs/elements/catalog.md:677`), design. ⚑ 2026-10-14: this read designed and blocked on `records/author-calls.md:704`, since ruled |
| the tag's key-and-context index | `E214` (catalog `docs/elements/catalog.md:663`); the arc widened it to Poly1305's tag at `K36`'s cell | minted, design |
| the branch at `:130` | `K54` (`:1205`), last in the arc by `records/author-calls.md:672` | designed. ⚑ 2026-10-14: this read open |
| the vectors read in place from the pin | `K24`, Shape B (`docs/arcs/parts/crypto-primitives-K24.md:155-171`, its call `:197`); its Q9 hands RFC 8439's vectors to `K56` to `K58` (`:213`) | designed, `status: draft`, unminted. ⚑ 2026-10-14: this read blocked on `records/author-calls.md:700`, dissolved into `docs/decisions/decision-pin-digest.md`; `:734` is dissolved too. ⚑ *DESIGN audit 2026-10-15: minted as E248, specced and audited; the rows read through its `pin-open`, step 4 (`docs/elements/specs/E248-pin-reader-sha-256-that-SPEC.md:211`)* |
| the native judge floor | `E208` (`docs/elements/catalog.md:657`); a judge is raw `.chiral` plus `.port` (`records/author-calls.md:698`) | built (`docs/elements/ledger.md:479`). ⚑ 2026-10-14: this read minted, design |
| porting phase 31's own rows | `enforcement/N39` (`docs/arcs/enforcement-arc.md:593`), which keeps the phase number | open |
| the pattern: a native gate in the element's own SPEC | E205 SPEC §4 (`docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:221-237`), into which `K16` and `K38` closed | audited |
| a second form from the published definition | `K15` Shape A (`docs/arcs/parts/crypto-primitives-K15.md:172`) | none built: `records/author-calls.md:702` and `:707` ruled 2026-10-06, and `K15` closed on E205's checks (CP-38). ⚑ 2026-10-14: this read blocked on `:702` |
| the translation | `docs/translations/aead-chacha20-poly1305.md`, `status: draft`, known-gaps UNRUN (`:22`) | owed by `K58` (`:1223`) |
| the bound | FD-102 (`records/findings.md:3760`), answering `KP1` | OPEN |
| key commitment | FD-101 (`records/findings.md:3737`); `records/author-calls.md:701` | open |
| which sites take a Poly1305 tag, and whether a duplex squeeze may key it | `records/author-calls.md:696`, `:697` | `:696` ruled (a) 2026-10-14: Poly1305 sits only inside `K58`, at a parcel's payload sealed end to end. `:697` dissolved: no squeeze keys it (`docs/decisions/decision-poly1305-key-generator.md:30-36`). ⚑ 2026-10-14: this read unreviewed |

**Prior art.** FD-102 pins the bound: Bernstein's 8⌈L/16⌉/2^106 per forgery
attempt holds for the bare hash under a uniform key alone. Under a ChaCha20
key the bound adds ChaCha20's PRF advantage. Procter's single-user proof was
flawed and Degabriele, Govinden, Günther and Paterson re-proved it. The
multi-user bound holds only with the permutation modelled as ideal, and the
RFC's 2^102 against the pinned 2^103 is unexplained. FD-101 finds the
construction not key-committing. FD-49 (`records/findings.md:1074`) records
HACL\*, F\* and EverCrypt checking an implementation against a specification
derived from the standard by proof, the published precedent for "the five-limb
form against a form written from the RFC". It is a refinement proof, not a
sampled test. Queries: `grep -ci wycheproof records/findings.md` returns 0, and
`.planning/sources/` holds no Wycheproof file, so Project Wycheproof's Poly1305
and ChaCha20-Poly1305 edge-case sets are **owed research, unpinned**. A.3 #5 to
#11 are the RFC's own edge-case set aimed at the reduction and the add of s.

## 3. The delta

The kernel itself is not in the delta. It reproduces all fourteen RFC rows it
was never tested on, so nothing in `lib/crypto/poly1305.chiral` changes. What
is missing is the gate, and four routed items whose owners already exist.

1. **Fourteen of the RFC's fifteen Poly1305 rows run nowhere.** A.3 #1 to #11
   and A.4 #1 to #3 are pinned and unread, and §2.5.2 alone runs (G3). That gap is measured, not hypothetical:
   the select-boundary mutant (`<` read as `<=` at `:130`) leaves G3 and G4
   green and only A.3 #5 convicts it. A carry dropped between s words survives
   G3 at word 1 and G4 at word 3. A.3 #6 convicts both, and it is the vector
   aimed at that add (`RFC8439.txt:2168`). ⚑ 2026-10-14: the gate's own rows are now §2.5.2 and A.3 #1 to #11, twelve. A.4 tests `pl-otk`, which E246 replaces with its generator, and §2.8.2 is the composition's: both leave this row (§7 Q21).
2. **No law runs.** The laws need no second form. They are the ring's
   structure, commutativity and associativity of `f-mul` read through
   `f-final` and the identity, plus the facts that fix the modulus at
   p = 2^130 − 5: 2^130 ≡ 5 (`f-mul` of 2^65 by 2^65 reads 5), `f-final(p) = 0`
   and `f-final(p − 1) = p − 1`. All are stated over the module's own defs.
   The ring laws alone do not pin p: a uniform fold weight of 4 or 6 keeps them
   (0 of 200, §2), and only 2^130 ≡ 5 and the vectors convict it. Measured, the
   laws convict the one misweighted fold, M2, the uniform weight, the inverted
   select and the boundary mutant. Each of those is also convicted by a vector
   row, so the laws add reach only where no published number sits, such as the
   boundary at `p` for an input that no A.3 vector hits.
3. **The vectors and the mutants live in shell** (`crypto.sh:248-398`), and
   `records/author-calls.md:546` stops the shell tier from growing. A native
   judge is raw `.chiral` plus `.port` (`:698`) on `E208`'s floor.
4. **The cell's mutant set holds one mutant no check can convict.** `s` added
   mod 2^130 is equivalent to the published add, measured on every row and on
   20,000 random inputs. It is replaced by the carry dropped between s words,
   which A.3 #6 convicts.
5. **The second form from §2.5** needs 130-bit arithmetic. `lib/` holds none:
   the five-limb module *is* the tree's multi-precision code. Such a form would
   be about the size of the field code it checks (`:46-185`). On the mutants
   measured it convicts nothing that items 1 and 2 miss. This is `K15`'s Q11
   (`records/author-calls.md:702`) at Poly1305, and §5 Q1 carries it. ⚑ 2026-10-14: `records/author-calls.md:707` ruled 2026-10-06 that no second Poly1305 is built, under `docs/definitions/testing-floors.md` Rule 2 (`:115-124`), and that each survivor takes a fixed vector or a law with its mutant run red. The item closes.

Routed, and not this row's delta: the key's type (`K55`), the tag's index
(`E214`), the select's constant time (`K54`, after `:672`), the translation
and its known-gaps slot (`K58`), phase 31's AEAD rows and M1 (`enforcement/N39`),
the position check (`K33`), and the bound (FD-102, OPEN).

**Verdict:** a real delta, one gate: items 1 to 4, with item 5 the author's. ⚑ 2026-10-14: item 5 is ruled out (`records/author-calls.md:707`), and the delta gains one item, measured on the live module (§7). The carry out of limb 0 in `f-final`'s second pass (`lib/crypto/poly1305.chiral:120-121`) fires only when the accumulator reaches `f-final` at or above 2^130 with its low limb within 5 of 2^26. No RFC row reaches it, and neither the select edge vector nor 2^130 ≡ 5 convicts its mutant. A 16-byte message reaches it (§7, `xq2`), and an edge fact at that input convicts it.

## 4. The shapes

The tree settles where the gate lives: in the element's own SPEC, as E205's §4
does (`docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:221-237`), and
native (`records/author-calls.md:546`, `:698`). It does not settle how much
checking that gate holds, or whether the row is an element at all. Four shapes,
the last of them the previous run's lean widened, so the lean is tested rather
than adopted.

### Shape A: one element, the gate holding vectors, laws and mutants, with no second form
- **Form:** a native judge on `E208`'s floor, raw `.chiral` plus `.port`. Three
  check groups, each with its mutants:
  1. **Vectors**, read in place from `RFC8439` through `K24`'s reader: §2.5.2
     and A.3 #1 to #11, twelve rows, each compared on all 16 bytes. A.3 #5
     (`RFC8439.txt:2155`) is the select edge vector `:707` names. ⚑ 2026-10-14: this read fifteen rows with A.4 #1 to #3, which move to E246 (§7 Q21).
  2. **Laws and edge facts** over the module's own defs on fixed samples
     declared in the judge (the E205 precedent, SPEC `:215`): the ring
     structure, commutativity and associativity of `f-mul` read through
     `f-final` and the identity; 2^130 ≡ 5 (2^65 · 2^65 reads 5), the law `:707`
     names; and `f-final` at two edges, `f-final(p) = 0` beside A.3 #5, and
     `f-final(2^130 + 2^26 − 1) = 2^26 + 4`, the row the second-pass carry takes (§7). The ring laws hold under any uniform fold weight, so the modulus is
     pinned by 2^130 ≡ 5 and the vectors. ⚑ 2026-10-14: this group read `f-final(p − 1) = p − 1` and samples at the limb maxima; §7 measures neither convicting a mutant the rest miss. ⚑ *DESIGN audit 2026-10-15: and one run row, `poly1305-mac` on a 31-byte key ending through `E176`'s routine at `pl-tag`'s read at 28 (§8, A short key; §9).*
  3. **Mutants**, each built and run, each with the row measured to convict it
     (§7's table, the rows marked `K56`): the clamp dropped; each carry between
     s words dropped; the select inverted; its boundary `<` read as `<=`; one
     fold weight 5 read as 4; every fold weight read as 4; M2; the 2^128 pad bit
     dropped; the `01` marker dropped; the tag cut to 8 bytes; and the reduction-path mutants q1 to q6, q10 and q11. ⚑ 2026-10-14: `pl-otk` at counter 1 and
     `pl-otk` reading bytes 32 to 63 leave this list for E246's vector check (§7 Q21). ⚑ *DESIGN audit 2026-10-15: and r1 and r4, the offset at `f-block` (§8 Q23), and r5, `pl-tag`'s read at 28 kept on `unpack-u32`, red at the short-key row (§9).*
- **Costs:** one judge and its fixture. It waits on `K24`'s reader. ⚑ 2026-10-14: this read `E208`'s floor, now built, and the reader
  blocked on `records/author-calls.md:700`, now dissolved; after E246 builds, the judge also needs a reach into the kept kernel (§7 Q19).
- **Forbids:** an expected side computed by a second program. Every expected
  byte is the RFC's, `pv-fixed` in Shard 7's ranking. A sampled input with no
  published answer is checked only by a law. That is wanted under Rule 2,
  and `records/author-calls.md:707` ruled it. ⚑ 2026-10-14: this read "unless Q1 rules otherwise".

### Shape B: Shape A plus a second form written from RFC 8439 §2.5
- **Form:** Shape A, plus Poly1305 as §2.5 states it (accumulate, add the block
  with its high bit, multiply by `r`, reduce mod p, add `s`), written over a
  radix the module does not use, such as sixteen 8-bit digits, and compared
  with the five-limb form on fixed samples. This is the form the cell names.
- **Costs:** a 130-bit multiply and reduce that `lib/` does not hold. The
  module's own field code runs about 140 lines (`:46-185`), so by Rule 2's
  table (`docs/definitions/testing-floors.md:115-124`) the ratio is near 1:1. On
  the measured mutants it convicts nothing that groups 1 and 2 miss.
- **Forbids:** nothing new. It buys reach on random samples that no published
  number covers. That is `records/author-calls.md:702`'s question at Keccak,
  unreviewed. ⚑ 2026-10-14: `:702` and `:707` were ruled together on 2026-10-06, and neither second form is built. Shape B is out. On the live module no output-changing mutant needs it (§7).

### Shape C: no element; the rows join `enforcement/N39`'s port of phase 31
- **Form:** `K56` closes as routed. When `N39` ports `crypto.sh`, the port
  gains A.3 and A.4 beside G3, and the laws go nowhere.
- **Costs:** `N39` is a port that keeps each script's rows and phase
  (`docs/arcs/enforcement-arc.md:593`), so fifteen new rows and a law group
  widen a port into a design. Requirement 3's laws have no owner, and the
  cell's own requirement 3 stays unmet.
- **Forbids:** an element SPEC for Poly1305's checks. That runs against the
  pattern E205 set and `K15`'s Q2 adopted, under which each RFC 8439 row
  carries its form in its own gate (`docs/arcs/parts/crypto-primitives-K15.md:277`).

### Shape D: one element carrying the gate, the key's type, the tag's index and the constant-time select
- **Form:** the previous run's lean, widened to absorb its routes into one
  Poly1305 element.
- **Costs:** it takes work owned elsewhere: the key is `K55`'s, blocked on
  `records/author-calls.md:704`; the index is `E214`'s, minted; the select is
  `K54`'s, last in the arc by `:672`. The element would inherit all three
  blocks. ⚑ 2026-10-14: the key is E246, minted, and its build waits on `enforcement/N53` and `N54` (`docs/arcs/parts/crypto-primitives-K55.md:387-390`), so D still inherits two waits.
- **Forbids:** a gate before the carriers land, which today means no gate at all.

## 5. The call

- **Chosen:** Shape A, with Shape B held on Q1. The previous run's lean, one
  element for `K56`'s native gate with the key to `K55`, the index to `E214`
  and the branch a limit under `K54`, survives the test. It survives as Shape A,
  not as D, for three reasons. (1) The measured gap is in the gate, not the
  kernel: the kernel passed all fourteen rows it had never run, and one mutant
  at the select boundary survives phase 31 today. (2) D would take three rows
  that already have owners, and those owners are blocked on
  `records/author-calls.md:704` and `:672`. (3) C has `N39`, a port, absorb a
  design, and leaves requirement 3's laws with no owner. E205 SPEC §4 is the
  form, and a native judge is required (`:546`, `:698`). B's extra reach is the
  open question `:702` asks at Keccak, and this run measures the same answer
  here: none on the mutants measured, at a ratio near 1:1. ⚑ 2026-10-14: Shape B is out under `records/author-calls.md:707`. Shape A holds, with the twelve vectors, the laws and edge facts and the mutant set in §4 and §7.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Is the second form from RFC 8439 §2.5 built, when it convicts no measured mutant the vectors and laws miss and its ratio is near 1:1? | RESOLVED: no. `records/author-calls.md:707`, ruled 2026-10-06 with `:702`: *"drop both second forms under testing-floors Rule 2. Each survivor gets a rank-2 fixed vector or law, with the mutant run red: the Poly1305 select edge vector and the 2^130 ≡ 5 law"* | requirement 3 (`docs/arcs/crypto-primitives-arc.md:107`) names a differential, and Rule 2 (`docs/definitions/testing-floors.md:115-124`) scores this one ✗. The arc records the answer at `:107` (CP-38). The survivors and their rows are §7's. ⚑ 2026-10-14: this read **NEEDS-AUTHOR** |
| 2 | The cell's mutant `s` added mod 2^130 in place of 2^128 | RESOLVED: replaced by the carry dropped from s word 0 into word 1 | it is equivalent: the tag keeps the low 128 bits, which agree under both moduli (§2; 0 of 20,000 differ). Requirement 3 (`:107`) records a mutant no check can convict as a finding. A.3 #6 convicts the replacement and G3 does not. Drift in the cell, below |
| 3 | Which vectors, and how they are read | RESOLVED: §2.5.2 and A.3 #1 to #11, read in place from `RFC8439` | `K24` Shape B and its Q9 (`docs/arcs/parts/crypto-primitives-K24.md:155-171`, its call `:197`, Q9 `:213`). ⚑ 2026-10-14: this read A.4 #1 to #3 too, and the reader waiting on `records/author-calls.md:700`. `:700` is dissolved and `K24` is designed and unminted; A.4 leaves this row (§7 Q21). ⚑ *DESIGN audit 2026-10-15: `K24` is E248, specced (`docs/elements/specs/E248-pin-reader-sha-256-that-SPEC.md:211`)* |
| 4 | The judge's floor and file kind | DEFERRED(`E208`) | raw `.chiral` plus `.port`, `records/author-calls.md:698`. Mutants are built by the shell front end as `crypto.sh:368-398` builds M2, and judged natively |
| 5 | Phase 31's AEAD rows G4 to G6 and ChaCha20's M1 | DEFERRED(`enforcement/N39`; `K57`, `K58`) | `N39` ports phase 31 under its own number (`docs/arcs/enforcement-arc.md:593`). `K56`'s gate is a new phase beside it. G3 stays in both until `N39` lands, since a port keeps its rows |
| 6 | The key's length and single use | DEFERRED(`E246`) | ⚑ 2026-10-14: this read DEFERRED(`K55`), blocked on `records/author-calls.md:704`. `K55` minted as E246 (`37a815c`), and its gate holds the reuse and length checks. The MAC takes the counter-0 class alone, and the `Bytes`-keyed kernel is reachable only through the record (`docs/elements/catalog.md:677`), so this gate's reach into it after E246 builds is §7 Q19 |
| 7 | The tag indexed by its key's binding (requirement 8) | DEFERRED(`E214`) | the arc widened `K36` to Poly1305's tag. No `K56` row is owed |
| 8 | The branch on the secret carry at `:130` | DEFERRED(`crypto-primitives/K54`) | recorded as LIM-29 (`records/lenses/limits.md:397`), about `K56` and `K54`, with `K54` last in the arc by `records/author-calls.md:672`. The gate's laws and vectors pass the masked select, measured in §2, so `K54`'s rewrite lands under this gate unchanged. ⚑ 2026-10-14: measured natively on the live module (§7, `k54`, green on every row). This gate carries LIM-29 as a named limit and judges no timing. Its select rows, A.3 #5 and `f-final(p) = 0`, are the rows a masked rewrite that gets the boundary wrong turns red. The constant-time judge is `K54`'s |
| 9 | The limb bound, LIM-21 | RESOLVED: stays a named limit | the cell does not name it. The law group's samples at the limb maxima are evidence and prove nothing. A bound held in a type waits on GAP-23 (`records/lenses/gaps.md:313`) |
| 10 | Requirement 1, the translation and its known-gaps slot | DEFERRED(`crypto-primitives/K58`) | the artifact covers the whole AEAD and `K58`'s cell owes the slot and the TRANSLATE audit. FD-101 (`records/findings.md:3737`) is the slot's first content |
| 11 | Requirement 7, the position | RESOLVED: per parcel, inside the AEAD, 16 B on the wire | requirement 7 (`docs/arcs/crypto-primitives-arc.md:145`) takes the position classes and the wire budget from REACH-MODEL §11 and §12 as its authority, and those place the AEAD per parcel with a 16 B tag (`.planning/REACH-MODEL.md:513`, `:519`, agent tier). Poly1305 makes no public-key call. The gate row showing that is `K33`'s. A standalone Poly1305 site is `records/author-calls.md:696`'s, unanswered. ⚑ 2026-10-14: `:696` ruled (a), and Poly1305 appears only inside `K58`, at a parcel's payload sealed end to end, so no standalone site exists. This gate tests the kernel and no site |
| 12 | The bound the cell states | RESOLVED: no gate row; the number is FD-102's | a forgery bound is not testable. FD-102 (`records/findings.md:3760`) holds it unconditional for the bare hash under a uniform key alone, and the RFC's 2^102 against 2^103 unexplained. Drift in the cell, below |
| 13 | Whether a duplex squeeze may key Poly1305, and which sites take its tag | RESOLVED at `:697` and `:696`, outside this row | `:697` dissolved into `docs/decisions/decision-poly1305-key-generator.md`, and `:696` ruled (a). The gate tests the kernel under the RFC's raw 32-byte keys. ⚑ 2026-10-14: this read "cited and unanswered" |
| 14 | Key commitment | not this row's | FD-101, `records/author-calls.md:701`, the lock seal's. Poly1305 alone makes no commitment claim |
| 15 | The pad-bit mutants: the 2^128 bit dropped from full blocks, the `01` marker dropped | RESOLVED: both join the mutant group | measured natively against the built kernel by the DESIGN audit (§2, `pad.prog`): the pad bit dropped is convicted by A.3 #3, #4, #5, #7, #8, #10, #11, G3 and G4; the marker dropped by A.3 #3, #4 and G3. Requirement 3 (`docs/arcs/crypto-primitives-arc.md:107`) asks each mutant to turn a row red, and both do |
| 16 | Project Wycheproof's Poly1305 and AEAD edge cases | owed research | §2's prior-art queries. No `FD` row. ⚑ 2026-10-14: Wycheproof's AEAD set is now pinned (`WYCHEPROOFCCP`, `docs/decisions/decision-chacha20-second-form.md:170`), and no FD row cites it. Whether it or libsodium's Poly1305 test reaches the second-pass carry is owed (§7) |

**NEEDS-AUTHOR, Q1, verbatim:** ⚑ 2026-10-14: answered at `records/author-calls.md:707`, ruled 2026-10-06 with `:702`, option (b). The question stays as it was put.

> **Is a second Poly1305, written straight from RFC 8439 §2.5, built and
> compared with the shipped five-limb one, when the vectors and laws already
> catch every mistake tried?** Requirement 3 asks each primitive for two
> representations that agree. For Poly1305 the second one needs 130-bit
> arithmetic, which the tree holds only in the module under test, so it would
> be about as large as the field code it checks (about 140 lines,
> `lib/crypto/poly1305.chiral:46-185`). `docs/definitions/testing-floors.md`
> Rule 2 scores a differential at that ratio as not worth building. This run
> tried twelve changes on a model of the kernel. Eleven change the output, and
> fifteen RFC rows caught every one of them, four of them also by the field's
> laws. The twelfth (`s` added mod 2^130) is no mistake, because it computes
> the same tag. So a second form has no measured mistake left to catch. **Options.** (a) build it, as requirement 3 reads, for reach on
> random inputs that no published answer covers; (b) leave it out and record
> requirement 3's differential as answered at Poly1305 by vectors and laws;
> (c) let the ruling on `records/author-calls.md:702`, the same question at
> Keccak, decide both. **The session's lean:** (c), reading toward (b), since
> the two cases differ only in which module sits under test.

**Drift, reported and not edited** (the arc file is outside this run's surface): ⚑ 2026-10-14: all six landed in the arc cell at `docs/arcs/crypto-primitives-arc.md:1221`, the first five under CP-34 and the sixth under CP-44.

- `docs/arcs/crypto-primitives-arc.md:1221` names the mutant *"`s` added mod
  2^130 in place of 2^128"*. It is equivalent and no check can convict it. The
  replacement is the carry dropped between s words.
- The same cell's *"rests on no computational assumption once its key is uniform
  and used once"* holds for the bare hash alone (FD-102). The deployed key is a
  ChaCha20 block, and the bound then carries ChaCha20's PRF advantage.
  `.planning/CRYPTO-MODEL.md:48`'s *"untouched"* reads the same way.
- The cell names *"the form `K15`, `K16`, `K24` and `K38` fix"*. `K16` and
  `K38` closed into E205, so the form is E205 SPEC §4
  (`docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:221-237`).
- The cell and `K54`'s cite the branch at `lib/crypto/poly1305.chiral:108-131`.
  The select is `:130-133`, and `:108-110` is its comment.
- The cell calls the branch *"a limit until `K54` lands"*. LIM-29
  (`records/lenses/limits.md:397`) now records it, at `:130-133`.
- The cell's *"the field's laws at the prime"*: the ring laws hold at any
  uniform fold weight (§2), so the law that fixes the prime is 2^130 ≡ 5,
  beside `f-final`'s boundary facts.

RESOLVED cites a settled doc. DEFERRED points at something that already exists.
NEEDS-AUTHOR sets `status: blocked` and earns a row in [[records/author-calls]].

## 6. The mint packet

The packet below is Shape A's. ⚑ 2026-10-14: this read "Held until Q1 is answered. Under Q1's option
(a) it gains the §2.5 form and its comparison group, and the size grows by
the second form's lines." Q1 is answered (b) at `records/author-calls.md:707`, and Shape B is out.

- **Elements:** one. The vectors, laws and mutants constrain each other: each
  mutant is listed with the row that convicts it, and a law earns its place by
  reaching an input no vector covers. The kernel stays `native-protocol/N1`'s
  and is not re-minted. The element is the gate alone. ⚑ *2026-10-15: and the kernel's byte reads and tag writes at `Bits 32`, each full block read in place (§8); the module stays `N1`'s build and is not re-minted.*
- **Band:** `UNASSIGNED`. The arc holds no reserved block
  (`docs/arcs/crypto-primitives-arc.md:14`), so the mint takes the next free
  number tree-wide.
- **Catalog row:**
  `| E<NN> | **Poly1305 held to requirement 3 by vectors and laws, with no second form, its byte reads load-le 32 and its tag words store-le 32, each full block read in place: a native judge reproduces RFC 8439's twelve Poly1305 MAC rows read in place from the pin, checks the ring's laws, 2^130 ≡ 5 and f-final at two edges on declared samples, and turns red under every named mutant.** Rows: §2.5.2 and A.3 #1 to #11, A.3 #5 the select edge vector. Laws: f-mul commutative and associative through f-final, the identity, 2^130 ≡ 5 (2^65 · 2^65 reads 5), f-final(p) = 0, and f-final(2^130 + 2^26 − 1) = 2^26 + 4. A 31-byte key ends through E176's routine. Mutants: the clamp dropped, each carry between s words dropped, the select inverted, its boundary read as <=, one fold weight 5 read as 4, every fold weight read as 4, the top fold dropped, the 2^128 pad bit dropped, the 01 marker dropped, the tag cut to 8 bytes, eight on the reduction path, two at f-block's offset, a word read 4 bytes early and the block read from base + 4, and the s word at 28 kept on unpack-u32, each with its red set | tool | RFC 8439 §2.5 and A.3 (RFC8439:755, :903, :1977); records/author-calls.md:707 | SPEC | Phase 31 runs one of the twelve rows, and the select-boundary mutant survives it, convicted by A.3 #5 and f-final(p) = 0. The second reduction pass's carry survives every RFC row and is convicted by the 2^130 + 2^26 − 1 edge alone. The cell's s-mod-2^130 mutant is equivalent and is replaced. No second form, by records/author-calls.md:707. The limbs stay I64, since E245 holds no multiply, and the tag's carry chain stays I64 under its store; the per-block figure falls from 168 B to 144 B, three F cells, emitted-speed/X1 to X3's | SH |`
  ⚑ 2026-10-14: this row read fifteen RFC rows with A.4, `f-final(p − 1) = p − 1`, the `pl-otk` mutants, and a second form waiting on Q1. ⚑ 2026-10-15: the words clause, the read in place and the per-block figure added (§8). ⚑ *DESIGN audit 2026-10-15: the short-key row and three mutants added, the two offsets and the unguarded s read (§9).*
- **Ledger row:**
  `| E<NN> | poly1305-gate | design | Poly1305's native gate: twelve RFC rows read in place, the ring's laws, 2^130 ≡ 5 and two f-final edges on declared samples, a 31-byte key ending through E176's routine, twenty-four named mutants each with its convicting row, no second form (records/author-calls.md:707); the byte reads by load-le 32 and the tag by store-le 32, the limbs I64, each full block read in place; the key is E246's, the index E214's, the select's constant time K54's | E176, E205, E208, E214, E245, E246, E247, E248, E250, crypto-primitives/K54 | SH |`
  ⚑ 2026-10-14: this row read fifteen RFC rows, twelve mutants and `K55` for the key. ⚑ 2026-10-15: the words clause and E176, E245, E247 and E250 added (§8). ⚑ *DESIGN audit 2026-10-15: read "twenty-one" with no short-key row, and `K24` and `K54` for `E248` and `crypto-primitives/K54`: `K24` is E248, specced, whose `pin-open` the rows read and whose step 4 E250's store waits on.*
- **Size:** one judge module and a fixture, with mutants built by the front
  end. About 250 to 350 lines: E205's estimate for one check group, its
  inverse round trip on fixed samples (SPEC `:218`, about 200 gate lines), phase 31's slice-2
  fixture and M2 block (`crypto.sh:142-221`, `:368-398`, about 110 lines for one
  row and one mutant), and §7's probe (26 rows in 39 generated lines, its
  main def one long line, the RFC rows as hex literals; read in place under `K24` the data costs
  nothing). The SPEC stage sizes it. ⚑ 2026-10-15: the words' move rewrites about 25 kernel lines and adds one def of two lines (§8, Size).
- **What blocks the mint:** this design's DESIGN audit, and
  `records/author-calls.md:715`, `unreviewed`, whose options (a) and (c) move
  the packet (§7 Q18). ⚑ 2026-10-14: this list read `E208`'s floor, `K24`'s
  reader on `:700` and Q1. ⚑ 2026-10-15: `:715` narrowed holds every kernel's per-block loop at zero under both survivors, and this packet reads the same under each (§8, Q18), so the mint waits on this design's DESIGN audit alone.
- **What blocks the build:** `K24`'s reader, designed and unminted, for the rows
  read in place. If E246 builds before this gate, the judge's reach into the
  kept kernel (§7 Q19), which `enforcement/N54`, `open`, answers. `E208` is
  built. The words at `Bits 32` wait on `K71` and hold no build (§7 Q17). ⚑ 2026-10-15: the words ride in this element and wait on E245 steps 1 to 4, E247 steps 1 to 3 and E250 steps 1 to 3, with `E248` step 4 before E250's store and `E176`'s routine commit before its load (§8); the gate's rows wait on none of these. ⚑ *DESIGN audit 2026-10-15: the reader is E248's `pin-open`, its step 4; the short-key row waits on E250 step 3 and `E176`'s SPEC, as the move does.*
- **Owed outside this file:** the arc cell (`docs/arcs/crypto-primitives-arc.md:1221`)
  names two survivors and gains the second-pass carry with its edge fact, A.4
  leaving this row, and `:715` open on it. E246's vector check gains p14 beside
  its counter-1 mutant (§7 Q21). `enforcement/N54`'s row gains this gate as a
  consumer of a gate's reach into a kept def (§7 Q19). LIM-29
  (`records/lenses/limits.md:397`) takes the native masked control and a fresh
  `checked:`. Q1's row stands ruled at `records/author-calls.md:707`. None is
  written here, since this run's write surface is this artifact alone. ⚑ 2026-10-15, owed besides: the arc cell names neither the words at `Bits 32` nor requirement 5; E250's SPEC (`docs/elements/specs/E250-byte-order-at-every-load-SPEC.md:417-418`) and catalog row (`docs/elements/catalog.md:681`) give Poly1305's word reads to `K58`, and they are this row's, `K58` holding `le-u64` and the composition (§8); `K20`'s Poly1305 figure (`docs/arcs/parts/crypto-primitives-K20.md:55`) reads 144 B once the read in place lands; an FD row for the read form's pins, SODIUMCHACHA20REF:113-120, :165-180 and POLY1305AES:224-229. ⚑ *DESIGN audit 2026-10-15: the arc cell's CP-74 note, `E250 SPEC:417` and the catalog row landed in `38a79d24`. Still owed: the roster row's `req` column reads `1, 3, 7, 8` where this design's reads `1, 3, 5, 7, 8`; `K20`'s figure; the FD row; a pin for poly1305-donna (§9); `N54`'s consumers, which name `K55` and not this gate.*
- **Related:** [[arcs/crypto-primitives-arc]], `docs/arcs/parts/crypto-primitives-K15.md`,
  `docs/arcs/parts/crypto-primitives-K24.md`, `docs/arcs/parts/crypto-primitives-K55.md`,
  `docs/decisions/decision-chacha20-second-form.md`, `docs/decisions/decision-poly1305-key-generator.md`,
  [[banks/verification]], [[records/findings]] FD-101, FD-102.

Every `E#` named here is already minted. Where one is owed, this names a roster
row instead.

## 7. The survivors, measured on the live module

`records/author-calls.md:707` drops the second Poly1305 and gives each survivor
a fixed vector or a law, with its mutant run red. The method is
`docs/decisions/decision-chacha20-second-form.md` §The measurement (`:49-58`),
applied here to `lib/crypto/poly1305.chiral` at `2e20161`.

**The harness**, in session scratch `k56-revisit/`. `pin.py` reads §2.5.2,
A.3 #1 to #11, A.4 #1 to #3 and §2.8.2 from `RFC8439` by heading and line, and
each of the twelve MAC tags it reads matches OpenSSL 3.0.20's `POLY1305` mac on
the same key and message. `gen.sh` writes a probe that calls the live defs
with no copy, through a `compile-main` def. `mut.sh` is the `reconcile-733`
harness at this module: it copies `bin/`, `lib/` and `prog/` to a scratch root,
applies one edit per mutant (a needle refused unless it matches once, the
uniform-weight mutants alone replacing every match), and runs
`bin/chirality run probe.chiral` under `CHIRALITY_NO_CACHE=1`
(`bin/chirality-resolve.sh:81`). The control is green on all 26 rows.

**The rows.** The RFC rows: §2.5.2 (G3's), A.3 #1 to #11, A.4 #1 to #3 through
`pl-otk`, and §2.8.2's tag through `aead-seal` (G4's). The edge facts, each an
arithmetic fact at p = 2^130 − 5 that needs no anchor: `lp`, `f-final(p) = 0`;
`lp1`, `f-final(p − 1) = p − 1`; `lp4`, `f-final(2^130 − 1) = 4`; `l2e130`,
`f-final(2^130) = 5`; `l2e130b`, `f-final(2^130 + 2^26 − 1) = 2^26 + 4`, given
as the limbs `f-mul` leaves (limb 1 at 2^26). The laws: `l130`, 2^130 ≡ 5;
commutativity, associativity and the identity on four fixed samples, one at
every limb's maximum. And `xq2`, a constructed row below.

| mutant | edit, at the live line | red at an RFC row | red at an edge row or law | `K56` |
|---|---|---|---|---|
| p1 | the clamp dropped from all four `r` words (`:65-68`) | §2.5.2, A.3 #3, #4, §2.8.2 | none | yes |
| p2 | the carry from s word 0 into word 1 dropped (`:175`) | A.3 #4, #6, §2.8.2 | none | yes |
| p3 | the carry into s word 2 dropped (`:176`) | §2.5.2, A.3 #6, §2.8.2 | none | yes |
| p4 | the carry into s word 3 dropped (`:177`) | §2.5.2, A.3 #4, #6 | none | yes |
| p5 | the select inverted (`:130`) | every MAC row | every edge row, 2^130 ≡ 5 | yes |
| p6 | the select boundary `<` read as `<=` (`:130`) | **A.3 #5 alone** | `lp`, `lp4` | yes |
| p7 | one fold weight 5 read as 4, `h1 r4` in `t0` (`:87`) | §2.5.2, A.3 #3, #4, §2.8.2 | commutativity, associativity | yes |
| p8 | every fold weight in `f-mul` read as 4 (`:87-95`, `:102`) | §2.5.2, A.3 #3, #4, #7, #8, #10, #11, §2.8.2 | 2^130 ≡ 5 alone; the ring laws hold | yes |
| p8b | p8, and `f-final`'s weights read as 4 too (`:119`, `:125`) | p8's, and A.3 #5 | 2^130 ≡ 5, `lp`, `lp4`, `l2e130`, `l2e130b` | yes |
| p9 | M2, the top fold dropped (`:102`) | §2.5.2, A.3 #3, #4, #7, #8, #10, #11, §2.8.2 | 2^130 ≡ 5, associativity | yes |
| p10 | the 2^128 pad bit dropped from full blocks (`:159`) | §2.5.2, A.3 #3, #4, #5, #7, #8, #10, #11, §2.8.2 | none | yes |
| p11 | the `01` marker dropped from the short block (`:147`) | §2.5.2, A.3 #3, #4 | none | yes |
| p12 | the tag cut to 8 bytes (`:185`) | every MAC row | none | yes |
| p13 | `pl-otk` at counter 1 (`:210`) | A.4 #1 to #3, §2.8.2 | none | E246 |
| p14 | `pl-otk` reading bytes 32 to 63 (`:210`) | A.4 #1 to #3, §2.8.2 | none | E246 |
| q1 | `f-final`'s weight-5 fold of the bit-130 carry dropped (`:119`) | A.3 #11 | `l2e130`, `l2e130b` | yes |
| q2 | **the second pass's carry out of limb 0 dropped (`:121`)** | **none** | **`l2e130b` alone**, and `xq2` | yes |
| q3 | the `g` chain's first carry dropped (`:126`) | A.3 #5 | `lp`, `lp4` | yes |
| q4 | `g0` as `e0 + 4` (`:125`) | A.3 #5 | `lp`, `lp4` | yes |
| q5 | `f-mul`'s last carry into limb 1 dropped (`:104`) | §2.5.2, A.3 #3, #4, #8, #10, #11, §2.8.2 | associativity | yes |
| q6 | `f-final`'s first-pass carry into limb 2 dropped (`:116`) | A.3 #8, #10, #11 | `l2e130`, `l2e130b` | yes |
| q10 | `g4` without its carry `k3` (`:129`) | A.3 #5 | `lp`, `lp4` | yes |
| q11 | the bit-130 carry read at shift 27 (`:118`) | A.3 #11 | `l2e130`, `l2e130b` | yes |
| q7 | the band on `g4` dropped (`:133`) | none | `lp`, `lp4`, which read limbs | no: equivalent at the tag |
| q8 | the first pass's carry out of limb 0 dropped (`:115`) | none | none | no: equivalent |
| q9 | the second pass's carry into limb 4 dropped (`:124`) | none | none | no: equivalent |
| `k54` | control: the select rewritten masked, no branch on `g4` | none | none | the form `K54` would read |

**The survivors of every RFC row are q2, q7, q8 and q9, and only q2 changes a
tag.** p6 survives phase 31 (G3 and G4) and every A.3 row but #5.

- **q7 is equivalent at the tag.** Bit 26 of limb 4 is bit 130, and `pl-tag`
  keeps bits 0 to 127 (`:173`). It is red at `lp` and `lp4` only because those
  rows read `f-final`'s limbs, whose output its comment states reduced below p (`:107-109`).
- **q8 is equivalent on every input `pl-loop` gives `f-final`.** That input is
  `f5 0 0 0 0 0` or an `f-mul` output, whose limb 0 is banded under 2^26
  (`:104`), so the carry it drops is always 0.
- **q9 is equivalent on the same inputs.** An `f-mul` output exceeds 2^130 by
  under 2^35, by LIM-21's bound (`:11-14`): limb 1 holds at most 2^26 plus a
  9-bit carry. So when the bit-130 carry is 1, limbs 2 and 3 are 0 after the
  first pass, the second pass stops at limb 1, and the carry into limb 4 is
  always 0.
- **q2 is live.** Its path fires when `f-final`'s input is at least 2^130 and
  its low limb is within 5 of 2^26. `xq2` reaches it with one 16-byte block:
  key `ffffff03` then 28 zero bytes (r = 2^26 − 1, s = 0), message
  `01000005000014000050000040010000`, tag `04000004` then twelve zero bytes,
  matched by OpenSSL 3.0.20. Under q2 the tag reads `04` then fifteen zero
  bytes. `reach.py` constructs it, with r in one limb so that `f-mul`'s sum is
  r times the block exactly, and the f-mul output is
  `67108863 67108864 67108863 67108863 67108863`, the input `l2e130b` names. `xq2` is also red under p5, p8, p8b, p9, p10, p12, q1, q5, q6 and q11.

**Do the select edge vector and the 2^130 ≡ 5 law convict them?** A.3 #5
convicts p6, and with it q3, q4 and q10, the three other faults at the select's
boundary; `lp` and `lp4` convict the same four. 2^130 ≡ 5 convicts p5, p8, p8b
and p9, each also red at a vector. Its own reach is p8 against the ring laws,
which hold under a uniform fold weight, so it is the law that pins the prime.
**Neither convicts q2.** q2 takes `l2e130b`, an edge fact that needs no anchor,
with its mutant run red. `xq2` is the evidence that q2 is no equivalent mutant.
It enters the gate only as a minted vector under the precedent of
`docs/decisions/decision-chacha20-second-form.md:188`, which goes to the
author's batch, and the law alone convicts q2, so the gate carries the law.
`lp1` and the limb-maximum samples convict nothing the other rows miss and
leave the gate.

**Prior art.** The method is the one `docs/decisions/decision-chacha20-second-form.md`
settled at ChaCha20: libsodium and Wycheproof test by fixed expected outputs
and keep no second reference (`:162-172`), and HACL\*'s specification is a
second form whose value is the equivalence proof, which this tree has no tier
for (`:173-177`, `records/findings.md:1074`). RFC 8439's own A.3 #5 to #11 are
the published edge set for the reduction and the add of s, and none of them
reaches q2's path. Owed research: whether Wycheproof's pinned AEAD set
(`WYCHEPROOFCCP`) or libsodium's Poly1305 test, unpinned, holds a published row
that reaches it.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 17 | The words: Poly1305 runs on masked `I64`, `M32` named ten times, nine in code | RESOLVED: the move rides in this element, §8. ⚑ 2026-10-15: read DEFERRED(a revisit of this design against `K66`, after `crypto-primitives/K71`) | `docs/decisions/decision-instrument-word-width.md:109-113` and E245 (`docs/elements/catalog.md:676`) put a fixed-width word at `Bits n` at its width. The tag's four u32 words (`:170-179`) move to `Bits 32` once `K71` lowers width 32; `le-u64` (`:190`) is the composition's, `K58`'s. The five limbs are bounded integers under LIM-21, with products near 2^53, and E245 holds no multiply, so they stay `I64`. No expected side here changes under the move; the needles of p2 to p4 do. This row owes that revisit, as `K57`'s cell owes its own (`docs/arcs/crypto-primitives-arc.md:1222`). ⚑ 2026-10-15: the tag's four words stay `I64`. Each sum carries past 2^32 into the next word, E245's `add` wraps, and a compare's `Bool` reaches a word only through a branch (`docs/arcs/parts/crypto-primitives-K71.md:347`). The four stores move, `(store-le (trunc 32 (i64->bits x)))`; `:178-179`'s four masks go and `:170-173`'s four stay. p1 to p4's needles change with the move, since each names `unpack-u32`, and those, q7's, q11's and the `k54` control's with E245 step 2b's rename (§8). ⚑ *DESIGN audit 2026-10-15: read "p1's needle changes with the move, and p2 to p4's with E245 step 2b's rename"; the set is the needles of `k56-revisit/mut.sh` (§9)* |
| 18 | Requirement 5, allocation, at Poly1305 | RESOLVED by `records/author-calls.md:715` narrowed: requirement 5 joins `req`, the per-block loop at zero under both survivors; the read in place is this element's, the cells `emitted-speed/X1` to `X3`'s (§8). ⚑ 2026-10-15: read "open: `records/author-calls.md:715`, `unreviewed`, gates the mint" | measured 168 B per 16-byte block (`:715`). Under its recommended (a) this row gains requirement 5 and a row pinning the MAC's figure at target 0, which the kernel does not meet, so the kernel enters a delta no row holds. Under (c) the tag writes to a caller-supplied buffer. Either moves the packet, as `K58`'s Q21 reads the same call (`docs/arcs/parts/crypto-primitives-K58.md:557`). Under (b) the figure is a measured limit and nothing here moves. ⚑ 2026-10-15: `:715` narrowed eliminates (b) and (c). Its survivors, (a) and (g), differ at the AEAD's MAC input and tag append (`lib/crypto/poly1305.chiral:202-206`, `:224`), `K58`'s sites, and hold the bare MAC alike. 168 B is one `bslice` and three `F` cells (`docs/arcs/parts/crypto-primitives-K20.md:55`); the read in place removes the 24 B, and the 144 B left are `X1` to `X3`'s under `K20`'s law (`:206`). The pinned figure is `K20`'s gate's. ⚑ *DESIGN audit 2026-10-15: `:715` stays `unreviewed`; the zero both survivors share is requirement 5's text (`docs/arcs/crypto-primitives-arc.md:139-140`), read as `K20` decision 2 measures it (`docs/arcs/parts/crypto-primitives-K20.md:204`), and those settle this RESOLVED* |
| 19 | The judge's reach into the kept kernel | DEFERRED(`enforcement/N54`, question (2)) | the judge calls `poly1305-mac` on A.3's raw keys and `f-mul` and `f-final` directly. E246 makes the `Bytes`-keyed kernel reachable only through the record (`docs/elements/catalog.md:677`), and its `Kb` route keeps `Kb`'s constructor, so the judge builds neither. Either the gate builds before E246 and E246's build keeps it reachable, or `N54` states how a registered gate reaches a kept def. `docs/arcs/parts/crypto-primitives-K55.md:412-414` owes that line on `N54`'s row for G3 and this gate |
| 20 | The survivors and their rows | RESOLVED | this section's table. p6 takes A.3 #5 and `lp`; q2 takes `l2e130b`; the uniform weight takes 2^130 ≡ 5. Every other output-changing mutant is red at an RFC row |
| 21 | A.4 and the `pl-otk` mutants | DEFERRED(`E246`) | E246's generator replaces `pl-otk`, and its vector check reads §2.8.2 through the receiver's entry, with counter 1 as its mutant (`docs/arcs/parts/crypto-primitives-K55.md:363-371`). p13 and p14 are both red at §2.8.2's tag, and the receiver's compare reads all 16 bytes (`lib/crypto/poly1305.chiral:232-239`), so that check convicts both; p14 is owed a line in its list. A.4's three rows convict nothing §2.8.2's tag misses, and reading a key's bytes is what E246 forbids outside its module, so A.4 has no owed home |

## 8. The words at `Bits 32`

Placed 2026-10-15 against E245
(`docs/elements/specs/E245-spelled-width-family-bits-n-SPEC.md`), E247
(`docs/elements/specs/E247-bits-n-familys-lowering-width-SPEC.md`) and E250
(`docs/elements/specs/E250-byte-order-at-every-load-SPEC.md`), each audited,
beside `K57`'s placement for ChaCha20
(`docs/arcs/parts/crypto-primitives-K57.md:379-472`). The kernel computes the
same function at every well-formed input, so no expected side in §7 moves.

- **Where it rides.** In this element, beside the gate. The gate's twelve RFC
  rows and its laws are the move's one check, since phase 31 runs §2.5.2 and
  §2.8.2 alone (§2), and `K57` placed its own move in its element on the same
  ground. The module stays `native-protocol/N1`'s build. E250's catalog row
  and its §5 give Poly1305's word reads to `K58`
  (`docs/elements/catalog.md:681`, `E250 SPEC:417-418`); the reads sit in the
  MAC's defs, which are this row's, and `K58` holds `le-u64`
  (`lib/crypto/poly1305.chiral:189-190`) and the composition. ⚑ *DESIGN audit 2026-10-15: both now name `K56`, `38a79d24`.*
- **The byte reads.** Twelve sites, each `(load-le 32 bs off)` widened into the
  limbs by `(bits->i64 (zext 64 w))`, through one def, `pl-le32`, of type
  `(-> Bytes I64 I64)`. `zext` from 32 to 64 and both views emit nothing
  (`docs/arcs/parts/crypto-primitives-K71.md:355`) over a word held
  zero-extended (`:347`), so the def gives what `unpack-u32` gives at every
  in-range offset. `clamp-r` reads `r`'s four words at 0, 4, 8 and 12
  (`:65-68`) and keeps its clamp as an `I64` mask, the RFC's `clamp(r)`
  (RFC8439:875); `f-block` reads a block's four (`:138-139`); `pl-tag` reads
  `s` at 16, 20, 24 and 28 (`:174-177`). The limbs stay `I64`: a product
  reaches 2^53 (`:11-14`), and E245 holds no multiply (decision 7,
  `docs/arcs/parts/crypto-primitives-K66.md:240`).
- **The tag.** `pl-tag`'s four words stay `I64`. Each sum carries past 2^32
  into the next word (`:175-177`); E245's `add` wraps, and its compares give a
  `Bool` (`K71.md:347`), which reaches a word only through a `case`, a branch
  on secret data (RFC8439:1450-1466). The four stores become
  `(store-le (trunc 32 (i64->bits x)))`, resolved `"store-le 32"`, each a
  fresh 4-byte cell joined by `bcat` as `pack-u32`'s are today (`:178-179`).
  `trunc` is `mov eax, eax` (`K71.md:347`), so `:178-179`'s four `M32` masks
  go. `:170-173`'s four stay: they cut h mod 2^128 into the pieces the carry
  chain adds. `M32` stays imported for them and for `le-u64`.
- **The read in place, and the tail.** `f-block` takes the buffer and an
  offset, `(f-block msg base hi)`, and `pl-loop`'s full-block arm passes `msg`
  and `base` (`:157-160`), so the per-block `bslice` goes. That arm runs only
  under `(<=i 16 (- (blen msg) base))` (`:156`), with `base` climbing from 0,
  so its four loads end at or before `blen` and the guard never fires there.
  The short final block cannot be read in place: at `n = blen − base` from 1
  to 15, the load at `base + 12` passes the end for every n, and E250's guard
  ends it through `E176`'s routine. The tail keeps `pl-last`'s padded 16-byte
  copy (`:143-147`) and is read from it at offset 0 (Q22). No load in the
  kernel then ends on any message. Today every block is read from a 16-byte
  cell, so nothing reads past a buffer at the tail now either.
- **A short key.** A key under 32 bytes reaches `clamp-r` or `pl-tag` only by a
  direct call of `poly1305-mac`: both AEAD entries refuse one first
  (`cc-args-ok`, `:219`, `:247`), `pl-otk` gives 32 bytes, and E246 leaves the
  `Bytes`-keyed kernel reachable through its record alone
  (`docs/elements/catalog.md:677`). `unpack-u32` lowers to `nb-unpack32`, four
  unguarded byte reads (`lib/lowering/tal/bytes.chiral:225-243`), so today such
  a key reads past its cell, PRB-115's class
  (`records/lenses/problems.md:1616`), and gives a tag with no signal, as the
  module's header states (`:7-9`). Under E250 its first word past the end ends
  the program through `E176`'s routine. The header's cost line changes with
  the move. ⚑ *DESIGN audit 2026-10-15: no row showed it, and a read left on `unpack-u32` passed the gate; the short-key row and r5 join (§9).*
- **The allocation.** 168 B per 16-byte block is one `bslice` of 24 B and three
  `F` cells of 48 B, from `f-block`, `f-add` and `f-mul`
  (`docs/arcs/parts/crypto-primitives-K20.md:55`;
  `lib/lowering/x64/mach.chiral:517`). The read in place removes the 24 B. The
  144 B left are the three cells, `emitted-speed/X1` to `X3`'s under `K20`'s
  law (`K20.md:206`). `load-le 32` returns a word and allocates nothing. Per
  call, and outside `K20`'s delta between N and 2N blocks: `clamp-r`'s and
  `f-final`'s cells, `pl-last`'s copy, bounded at 16 bytes, and the tag's four
  16 B store cells and three `bcat`, as `pack-u32`'s are. `records/author-calls.md:715`
  narrowed holds the per-block loop at zero under both survivors; the tail's
  copy has a fixed bound, so neither (a)'s count of a copy growing with the
  message nor (g)'s resident cost reads it differently. The tag's cells are
  the output, `memory-discipline/M4` and `M8`'s (`:715`, *Open*). Each size is
  by form from the cited formula; nothing built is measured.
- **The guard's cost.** By E250 §2's table a 32-bit load site is 29 B and six
  instructions beside the read, the figure `K57` takes (`K57.md:425-435`).
  Twelve sites, 348 B of code. A block runs four, 24 instructions, never taken
  on a well-formed call. Today's four `nb-unpack32` calls a block each run four
  byte reads, three multiplies and six adds beside the call
  (`bytes.chiral:225-243`). By form; nothing built is measured.
- **Mutants under the type.** None joins or leaves §7's list. The four store
  masks have no site under `trunc`, and none was a mutant. p1 to p4's needles
  name `unpack-u32` and read the moved lines. Every needle naming one of the six `I64` operations
  E245 step 2b renames, `bandi`, `bori`, `bxori`, `shli`, `shri` and `sari`
  (`E245 SPEC:125-127`), takes the new name, p1 to p4, q7, q11 and the `k54` control; the module holds 84 applications
  (`E245 SPEC:627`). The read in place opens one fault class, the offset at `f-block`,
  whose red set is unmeasured (Q23). The lowering's mutants are E247's and
  E250's. ⚑ *DESIGN audit 2026-10-15: read "None joins"; r1 and r4 join, and p1 to p4's needles read "p1's needle" (§9).*
- **Prior art.** RFC 8439 reads each block of the message in place as a
  little-endian number, `msg[((i-1)*16)..(i*16)]` (RFC8439:850, :883), and
  serializes the low 128 bits little-endian (:870-871, :888). Bernstein's
  reference walks the message in place and reads a short chunk byte by byte
  under `j < l`, its 1 at byte j (POLY1305AES:224-229), the pin FD-102 holds
  for the bound (`records/findings.md:3760`). libsodium's ChaCha20 reference
  reads full blocks in place by `LOAD32_LE(m + k)` and copies a block under 64
  bytes into a zeroed `tmp` first (SODIUMCHACHA20REF:113-120, :165-180), the
  form taken here. HACL\* names the order on every word conversion (FD-141,
  `records/findings.md:4553`). Queried 2026-10-15: `ls .planning/sources |
  grep -i -E 'poly|sodium|donna'` lists no Poly1305 implementation pin, so
  poly1305-donna's 64-bit carry across 32-bit tag words, the form `pl-tag`
  keeps, is from memory, unpinned and owed research. No FD row cites the code
  lines of POLY1305AES or SODIUMCHACHA20REF. ⚑ *DESIGN audit 2026-10-15: the query lists POLY1305AES, whose reference reads bytes into a gmp integer, and no limb implementation. The audit read poly1305-donna-32 unpinned: its tag form is `pl-tag`'s, and its reads are five overlapping words where the kernel's are four (§9).*
- **What the move waits on.** E245 steps 1 to 4, step 2b's rename among them;
  E247 steps 1 to 3, width 32 with `zext 32 64` and `trunc 64 32`; E250 step 1,
  the names; step 2, `store-le 32`, after `E248` step 4 (`E250 SPEC:159-160`);
  step 3, `load-le 32` and its guard, after `E176`'s routine commit and the
  naming form its SPEC fixes (`:72-93`, `:259`). No load lowers before its
  guard, so the move lands whole after E250 step 3, with no interim read. The
  gate's rows wait on none of these; a gate built first holds the move, and
  the move's commit re-points p1 to p4's needles. ⚑ *DESIGN audit 2026-10-15: read "p1's needle".*
- **Size.** About 25 kernel lines rewritten: the header's cost lines
  (`:5-9`), `clamp-r`'s four, `f-block`'s def and body, `pl-loop`'s full-block
  arm and its tail arm (`:161`), whose call gains offset 0, `pl-tag`'s six. One def of two lines joins, `pl-le32`. None goes:
  `unpack-u32` and `pack-u32` stay prelude externs, `pack-u32` still serving
  `pl-b1` (`:34`) and `le-u64`.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 22 | The short final block under a guarded load | RESOLVED: read from `pl-last`'s padded copy at offset 0; full blocks in place | A load in place at the tail ends through `E176`'s routine for every n below 16. The copy is per call with a fixed bound, outside `K20`'s per-block delta under both of `:715`'s survivors, and it is libsodium's form (SODIUMCHACHA20REF:113-120). Bernstein's byte loop (POLY1305AES:224-229) removes the copy through sixteen guarded `pl-at` reads and the 1 added at byte n; requirement 5 does not reach a per-call copy, and the loop adds a word assembly the gate would have to convict |
| 23 | The offset fault the read in place opens | RESOLVED at the DESIGN audit: two mutants join, r1 and r4, each red at the gate's own rows on the live module's analogue; the moved form's red sets are the SPEC's to re-measure | an offset off at `f-block` changes every full block's words, so a row with a full block should convict it. ⚑ *DESIGN audit 2026-10-15: this read DEFERRED(the SPEC), "unmeasured". r1, a word read 4 bytes early (`(unpack-u32 blk 12)` as `8` at `:139`, the moved form's `(+ base 12)` as `(+ base 8)`), is red at §2.5.2, A.3 #3, #4, #10 and #11. r4, the block read from base + 4 (`:158`'s slice at `(+ base 4)`, the moved form's arm passing `(+ base 4)`), is red at §2.5.2 and A.3 #3 to #11. Both are measured in §9* |

## 9. Design audit, 2026-10-15

`pipeline-audit` at DESIGN level, at `f564afb9`, Shape A after CP-48 and CP-74.
**Verdict: PASS.** No FLAG blocks. The flip is
`python3 tools/pack/pack.py crypto-primitives/K56 --mint`, which this run did
not execute.

**What holds.**
- *Citations.* Every explicit `file:line` resolves, 137 by the existence check,
  and §8's were read at their lines, as were the bare `:N` cites into
  `lib/crypto/poly1305.chiral`. One was ambiguous: `:627`, the 84 applications,
  is `E245 SPEC:627`.
- *Phantom.* `Bits` and the guarded load are unbuilt (E245, E247 and E250 are
  `design` in the ledger), so the move is delta. The kernel computes the same
  function, and the gate is unbuilt (§2).
- *Shapes and decisions.* A stands alone: B out under `records/author-calls.md:707`,
  C and D as §5 tested them. Q18's RESOLVED rested on `:715`, `unreviewed`; the
  zero both survivors share is requirement 5's text
  (`docs/arcs/crypto-primitives-arc.md:139-140`), measured as `K20` decision 2
  reads it (`docs/arcs/parts/crypto-primitives-K20.md:204`), and the survivors
  differ only at `K58`'s sites (`lib/crypto/poly1305.chiral:202-206`, `:224`).
  Q19 defers to a roster row, which `docs/definitions/working-discipline.md:76-84`
  admits.
- *The limb split.* `f-load4` (`:52-58`) cuts four words at 0, 4, 8 and 12 into
  limb j = bits 26j to 26j + 25, RFC 8439's number in five 26-bit limbs. The
  clamp lands on the words before the split (`:65-68`): RFC8439:875's mask word
  by word, `0x0fffffff` and then `0x0ffffffc` three times. poly1305-donna-32,
  read unpinned at `floodyberry/poly1305-donna` commit `e6ad6e0`,
  `poly1305-donna-32.h` (sha256 `85bc63c1…bcb6`), reads five overlapping words
  at 0, 3, 6, 9 and 12 and clamps each limb (`0x3ffffff`, `0x3ffff03`,
  `0x3ffc0ff`, `0x3f03fff`, `0x00fffff`), the same mask moved into the limbs.
  Its tag is `pl-tag`'s: h cut to four words under `0xffffffff`, a 64-bit sum
  carried at `f >> 32`, the low 32 bits stored. So twelve sites is the
  kernel's four-word form; donna's would be fifteen. A word from `pl-le32` is
  held zero-extended (`docs/arcs/parts/crypto-primitives-K71.md:347`), so limb
  4's unmasked `(shr w3 8)` (`:58`) stays under 2^24 as it does today.
- *The read in place.* `tail.chiral`, run by `bin/chirality run` at `f564afb9`
  on `I64` analogues: at base 0, 16 and 352 and n = blen − base from 1 to 15
  the full-block arm (`:156`) is not taken, and the load at base + 12 passes
  the end at every n, with 4 − ⌊n/4⌋ of the four loads past it. From n = 16 the
  arm is taken and no load passes. Q22 holds. E250's guard is `sub rdx, 4`
  then `jg` on the offset (`E250 SPEC:114`), the same bound.
- *The tag's words.* A sum reaches 2^33, so a word at `Bits 32` would lose the
  carry under E245's wrapping `add`. `trunc 32` of the 64-bit view keeps what
  `(band x M32)` keeps. `:170-173`'s masks stay: `(shl h1 26)` and its
  neighbours reach past bit 31 and would enter the carry.
- *168 to 144 B.* `docs/arcs/parts/crypto-primitives-K20.md:55` gives one 24 B `bslice` and three 48 B `F` cells;
  the read in place removes the first, and `:206` gives the cells to `X1` to
  `X3`. The guard's 29 B is `E250 SPEC:114`'s 7 + 9 + 9 + 4.
- *Mutants.* §7's table matches `k56-revisit/results.txt` row for row. The
  module holds 84 applications of the six renamed names on its code lines
  (37 `band`, 9 `bor`, 1 `bxor`, 7 `shl`, 30 `shr`), as `E245 SPEC:627`
  counts. In `k56-revisit/mut.sh` the needles of p1 to p4 name `unpack-u32`,
  and those of p1 to p4, q7, q11 and the `k54` control name a renamed
  operation. Phase 31's M2 needle, `(x0 (+ u0 w5))` (`tools/test/crypto.sh:376`),
  holds neither. The CP-48 survivors keep their rows: p6 A.3 #5 and `lp`, q2
  `l2e130b` alone, p8 2^130 ≡ 5.
- *The packet.* No band (`docs/arcs/crypto-primitives-arc.md:14`); every `E#` in
  it is minted; the roster row is `designed`; §6 carries both `| E<NN> |` rows.

**Q23, measured.** `k56-audit/mut23.sh`, the `k56-revisit` probe and needle
rule on the live module, control green:

| mutant | edit | red |
|---|---|---|
| r1 | `f-block`'s fourth word at 8, `(unpack-u32 blk 12)` as `8` (`:139`) | §2.5.2, A.3 #3, #4, #10, #11, §2.8.2, `xq2` |
| r2 | the first word at 4 (`:138`) | §2.5.2, A.3 #3, #4, #6 to #11, §2.8.2, `xq2` |
| r3 | the second word at 0 (`:138`) | as r2 |
| r4 | the full block sliced from base + 4 (`:158`) | §2.5.2, A.3 #3 to #11, §2.8.2, `xq2` |

A.3 #1 and #2 hold r = 0, so no message mutant reaches them. r1 and r4 join
the list, the moved form's `(+ base 12)` read as `(+ base 8)` and the arm
passing `(+ base 4)`. Under the guarded load r4 also ends the program on a row
whose last full block ends the message, A.3 #1's 64 bytes among them, so its
red set grows; the SPEC re-measures both on the moved form.

**The short key.** §8 states that under E250 a key under 32 bytes ends through
`E176`'s routine, and no row showed it: every vector runs at 32 bytes, and a
read left on `unpack-u32` passed the gate. One run row joins, `poly1305-mac` on
a 31-byte key ending at `pl-tag`'s read at 28, and r5, that read kept on
`unpack-u32`, red there alone, as `K57`'s audit added at `block-init`
(`docs/arcs/parts/crypto-primitives-K57.md:620-628`). The row calls the
`Bytes`-keyed kernel directly, so it shares Q19's reach.

**FIXes made here.** `:627` to `E245 SPEC:627`. The needle sets in Q17 and §8
(p1 to p4 move with the read; p1 to p4, q7, q11 and `k54` with the rename).
Size gains `pl-loop`'s tail arm (`:161`). Q18 cites its settled text. Q23
RESOLVED with r1 and r4. The short-key row and r5. Shape A group 3, the
catalog row (RFC8439:755 added for §2.5) and the ledger row, twenty-four
mutants, its deps `E248` for `K24` and `crypto-primitives/K54`. The `K24`
states at §2 and Q3 and the build blocks read E248, specced. §8's and §6's
`K58` attribution and owed items marked landed in `38a79d24`. §8's prior-art
query names POLY1305AES.

**Findings, not blocking.**
- *Tier.* The title quotes the roster cell's `.planning/CRYPTO-MODEL.md:48`,
  and Q11 rests on `.planning/REACH-MODEL.md:513` and `:519`, as `K57`'s audit
  found for its own row.
- *`:715`.* Should the author restore (c), eliminated, the tag writes to a
  caller's buffer and `pl-tag`'s stores move; (a) and (g) move nothing here.
- *Prior art.* RFC 8439 A.3 #5 to #11 are the published edge set and reach
  neither q2 nor the offsets. Owed research: a pin and an FD row for
  poly1305-donna-32 and for the code lines of POLY1305AES and
  SODIUMCHACHA20REF; whether Wycheproof's `WYCHEPROOFCCP` or libsodium's
  Poly1305 test reaches q2's path.

**Owed elsewhere, as text.**
- `docs/arcs/crypto-primitives-arc.md:1221`: the roster row's `req` reads
  `1, 3, 7, 8`; this design serves 5 too.
- `enforcement/N54`'s consumers: this gate's reach into the kept kernel (Q19).
- `docs/arcs/parts/crypto-primitives-K20.md:55`: 144 B once the read in place
  is built.
