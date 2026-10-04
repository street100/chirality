---
row: crypto-primitives/K56
arc: crypto-primitives
title: Poly1305 as the one-time MAC. **The problem it solves**: a 16-byte tag whose forgery bound rests on no computational assumption once its key is uniform and used once, which is why a quantum adversary leaves it *"untouched"* (`.planning/CRYPTO-MODEL.md:48`). RFC8439:1411-1414 states the bound, rejection with probability 1-(n/(2^102)) for a 16n-byte message after 2^64 legitimate ones; that the bound is unconditional given a uniform key is the tree's reading, and its pin is `KP1`. The duplex tag solves a different problem on a different assumption, the term S/2^τ under an ideal Keccak-p[1600, 12] (FD-95, `records/findings.md:3629`). The row holds the built MAC to this arc's requirements. **Its key** is `K55`'s. **Its field arithmetic** mod 2^130-5 selects its result with a branch on a secret carry (`lib/crypto/poly1305.chiral:108-131`), the hazard RFC8439:1450-1466 names; it is a named site of `K54` and a limit until `K54` lands. **Requirement 3** in the form `K15`, `K16`, `K24` and `K38` fix at f[1600]: the five-limb form against a form written from RFC 8439 §2.5, the field's laws at the prime on samples, the RFC vectors as declared data under `K24`, and mutants that must go red, a dropped clamp on `r`, `s` added mod 2^130 in place of 2^128, and the final select inverted. The only gate today is RFC 8439's vectors in shell (phase 31). **Requirement 8**: its tag indexed by its key's binding under `K36` (E214). Requirement 1 by `docs/translations/aead-chacha20-poly1305.md`; requirement 7's position is its design's to declare. No tag is truncated, RFC8439:1483-1484. Build ownership is unchanged: `N1` built it and keeps it
kind: tool
origin: bind
req: 1, 3, 7, 8
status: blocked
needs-author: [Q1]
updated: 2026-10-04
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
  (`lib/evidence/test-floor.chiral:51-52`). Rule 1 of
  `docs/definitions/testing-floors.md:108` and Rule 2 at `:115-124` price a
  differential. No bank covers a MAC or a field: the kernel is one module and
  needs none.

**The kernel, read 2026-10-04 at `7c3580f`.**

| what exists | where | rung | reached by |
|---|---|---|---|
| Poly1305 over five 26-bit limbs: load, clamp, add, mul, final reduction, the tag | `lib/crypto/poly1305.chiral:46-185` | IMPLEMENTED | `aead-seal` `:213-216`, `aead-open` `:234-245`; no other importer in `lib/` or `prog/` (grep for `crypto/poly1305` and `poly1305-mac`) |
| the key's length and single use, a stated contract and no type | `:3-9`; `poly1305-mac` takes `Bytes` `:183` | contract only | every caller |
| the limb-bound argument, prose | `:11-14`; LIM-21 at `records/lenses/limits.md:285-294` | comment only | nothing checks it |
| the final select, a branch on the secret carry `g4` | `:130-133` | IMPLEMENTED, not constant time | `f-final` `:111`. Named in the arc's cells (`docs/arcs/crypto-primitives-arc.md:1205`, `:1221`) and recorded as LIM-29 (`records/lenses/limits.md:397`), owner `K54` |
| the tag: h mod 2^128 plus s, carried across four u32 words | `:164-179` | IMPLEMENTED | `poly1305-mac` |
| the one-time key from ChaCha20's counter-0 block | `pl-otk` `:209-210` | IMPLEMENTED | both AEAD entries |
| the tag compare, folded over 16 bytes | `te-fold` `:223-230` | IMPLEMENTED | `aead-open`; K58's and K54's |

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
`/root/.claude/hermes/cache/scratch/k56/`, run by `bin/chirality run`.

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
| `pl-otk` at counter 1, or bytes 32 to 63 | all three A.4 rows | not reached | — |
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
| the key, typed and used once | `K55` (`docs/arcs/crypto-primitives-arc.md:1220`) | designed, `status: blocked` on `records/author-calls.md:704` |
| the tag's key-and-context index | `E214` (catalog `docs/elements/catalog.md:663`); the arc widened it to Poly1305's tag at `K36`'s cell | minted, design |
| the branch at `:130` | `K54` (`:1205`), last in the arc by `records/author-calls.md:672` | open |
| the vectors read in place from the pin | `K24`, Shape B (`docs/arcs/parts/crypto-primitives-K24.md:177`); its Q9 hands RFC 8439's vectors to `K56` to `K58` (`:193`) | designed, `status: blocked` on `records/author-calls.md:700` |
| the native judge floor | `E208` (`docs/elements/catalog.md:657`); a judge is raw `.chiral` plus `.port` (`records/author-calls.md:698`) | minted, design |
| porting phase 31's own rows | `enforcement/N39` (`docs/arcs/enforcement-arc.md:593`), which keeps the phase number | open |
| the pattern: a native gate in the element's own SPEC | E205 SPEC §4 (`docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:221-237`), into which `K16` and `K38` closed | audited |
| a second form from the published definition | `K15` Shape A (`docs/arcs/parts/crypto-primitives-K15.md:172`) | `status: blocked` on `records/author-calls.md:702` |
| the translation | `docs/translations/aead-chacha20-poly1305.md`, `status: draft`, known-gaps UNRUN (`:22`) | owed by `K58` (`:1223`) |
| the bound | FD-102 (`records/findings.md:3760`), answering `KP1` | OPEN |
| key commitment | FD-101 (`records/findings.md:3737`); `records/author-calls.md:701` | open |
| which sites take a Poly1305 tag, and whether a duplex squeeze may key it | `records/author-calls.md:696`, `:697` | unreviewed |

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
   aimed at that add (`RFC8439.txt:2168`).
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
   (`records/author-calls.md:702`) at Poly1305, and §5 Q1 carries it.

Routed, and not this row's delta: the key's type (`K55`), the tag's index
(`E214`), the select's constant time (`K54`, after `:672`), the translation
and its known-gaps slot (`K58`), phase 31's AEAD rows and M1 (`enforcement/N39`),
the position check (`K33`), and the bound (FD-102, OPEN).

**Verdict:** a real delta, one gate: items 1 to 4, with item 5 the author's.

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
  1. **Vectors**, read in place from `RFC8439` through `K24`'s reader: §2.5.2,
     A.3 #1 to #11 and A.4 #1 to #3, fifteen rows, each compared on all 16 or
     32 bytes.
  2. **Laws** over the module's own defs on fixed samples declared in the judge
     (the E205 precedent, SPEC `:215`): the ring structure, commutativity and
     associativity of `f-mul` read through `f-final` and the identity; the
     boundary facts at p, 2^130 ≡ 5 (2^65 · 2^65 reads 5), `f-final(p) = 0` and
     `f-final(p − 1) = p − 1`; and samples at the limb maxima LIM-21 argues
     about. The ring laws hold under any uniform fold weight, so the modulus is
     pinned by 2^130 ≡ 5 and the vectors, not by them.
  3. **Mutants**, each built and run, each with the row measured to convict it
     (§2): the clamp dropped; the carry from s word 0 dropped; the select
     inverted; the select boundary `<` read as `<=`; one fold weight 5 read as
     4; every fold weight read as 4; M2; the 2^128 pad bit dropped from full
     blocks; the `01` length marker dropped; `pl-otk` at counter 1; `pl-otk`
     reading bytes 32 to 63; the tag cut to 8 bytes.
- **Costs:** one judge and its fixture. It waits on `E208`'s floor and on
  `K24`'s reader, which is blocked on `records/author-calls.md:700`.
- **Forbids:** an expected side computed by a second program. Every expected
  byte is the RFC's, `pv-fixed` in Shard 7's ranking. A sampled input with no
  published answer is checked only by a law. That is wanted under Rule 2
  unless Q1 rules otherwise.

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
  unreviewed.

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
  blocks.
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
  here: none on the mutants measured, at a ratio near 1:1.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Is the second form from RFC 8439 §2.5 built, when it convicts no measured mutant the vectors and laws miss and its ratio is near 1:1? | **NEEDS-AUTHOR** | requirement 3 (`docs/arcs/crypto-primitives-arc.md:107`) names a differential, and Rule 2 (`docs/definitions/testing-floors.md:115-124`) scores this one ✗. It is the question `records/author-calls.md:702` asks at Keccak. Verbatim below |
| 2 | The cell's mutant `s` added mod 2^130 in place of 2^128 | RESOLVED: replaced by the carry dropped from s word 0 into word 1 | it is equivalent: the tag keeps the low 128 bits, which agree under both moduli (§2; 0 of 20,000 differ). Requirement 3 (`:107`) records a mutant no check can convict as a finding. A.3 #6 convicts the replacement and G3 does not. Drift in the cell, below |
| 3 | Which vectors, and how they are read | RESOLVED: §2.5.2, A.3 #1 to #11 and A.4 #1 to #3, read in place from `RFC8439` | `K24` Shape B and its Q9 (`docs/arcs/parts/crypto-primitives-K24.md:177`, `:193`). The reader waits on `records/author-calls.md:700`, which this row cites and does not answer |
| 4 | The judge's floor and file kind | DEFERRED(`E208`) | raw `.chiral` plus `.port`, `records/author-calls.md:698`. Mutants are built by the shell front end as `crypto.sh:368-398` builds M2, and judged natively |
| 5 | Phase 31's AEAD rows G4 to G6 and ChaCha20's M1 | DEFERRED(`enforcement/N39`; `K57`, `K58`) | `N39` ports phase 31 under its own number (`docs/arcs/enforcement-arc.md:593`). `K56`'s gate is a new phase beside it. G3 stays in both until `N39` lands, since a port keeps its rows |
| 6 | The key's length and single use | DEFERRED(`crypto-primitives/K55`) | blocked on `records/author-calls.md:704`. The gate keeps `Bytes` keys until `K55`'s carrier lands, and K55's gate holds the reuse and length checks |
| 7 | The tag indexed by its key's binding (requirement 8) | DEFERRED(`E214`) | the arc widened `K36` to Poly1305's tag. No `K56` row is owed |
| 8 | The branch on the secret carry at `:130` | DEFERRED(`crypto-primitives/K54`) | recorded as LIM-29 (`records/lenses/limits.md:397`), owner `K54`, last in the arc by `records/author-calls.md:672`. The gate's laws and vectors pass the masked select, measured in §2, so `K54`'s rewrite lands under this gate unchanged |
| 9 | The limb bound, LIM-21 | RESOLVED: stays a named limit | the cell does not name it. The law group's samples at the limb maxima are evidence and prove nothing. A bound held in a type waits on GAP-23 (`records/lenses/gaps.md:313`) |
| 10 | Requirement 1, the translation and its known-gaps slot | DEFERRED(`crypto-primitives/K58`) | the artifact covers the whole AEAD and `K58`'s cell owes the slot and the TRANSLATE audit. FD-101 (`records/findings.md:3737`) is the slot's first content |
| 11 | Requirement 7, the position | RESOLVED: per parcel, inside the AEAD, 16 B on the wire | requirement 7 (`docs/arcs/crypto-primitives-arc.md:145`) takes the position classes and the wire budget from REACH-MODEL §11 and §12 as its authority, and those place the AEAD per parcel with a 16 B tag (`.planning/REACH-MODEL.md:513`, `:519`, agent tier). Poly1305 makes no public-key call. The gate row showing that is `K33`'s. A standalone Poly1305 site is `records/author-calls.md:696`'s, unanswered |
| 12 | The bound the cell states | RESOLVED: no gate row; the number is FD-102's | a forgery bound is not testable. FD-102 (`records/findings.md:3760`) holds it unconditional for the bare hash under a uniform key alone, and the RFC's 2^102 against 2^103 unexplained. Drift in the cell, below |
| 13 | Whether a duplex squeeze may key Poly1305, and which sites take its tag | not this row's | `records/author-calls.md:697`, `:696`, cited and unanswered. The gate tests the MAC under any 32-byte key |
| 14 | Key commitment | not this row's | FD-101, `records/author-calls.md:701`, the lock seal's. Poly1305 alone makes no commitment claim |
| 15 | The pad-bit mutants: the 2^128 bit dropped from full blocks, the `01` marker dropped | RESOLVED: both join the mutant group | measured natively against the built kernel by the DESIGN audit (§2, `pad.prog`): the pad bit dropped is convicted by A.3 #3, #4, #5, #7, #8, #10, #11, G3 and G4; the marker dropped by A.3 #3, #4 and G3. Requirement 3 (`docs/arcs/crypto-primitives-arc.md:107`) asks each mutant to turn a row red, and both do |
| 16 | Project Wycheproof's Poly1305 and AEAD edge cases | owed research, unpinned | §2's prior-art queries. No `FD` row and no pin |

**NEEDS-AUTHOR, Q1, verbatim:**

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

**Drift, reported and not edited** (the arc file is outside this run's surface):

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

Held until Q1 is answered. The packet below is Shape A's. Under Q1's option
(a) it gains the §2.5 form and its comparison group, and the size grows by
the second form's lines.

- **Elements:** one. The vectors, laws and mutants constrain each other: each
  mutant is listed with the row that convicts it, and a law earns its place by
  reaching an input no vector covers. The kernel stays `native-protocol/N1`'s
  and is not re-minted. The element is the gate alone.
- **Band:** `UNASSIGNED`. The arc holds no reserved block
  (`docs/arcs/crypto-primitives-arc.md:14`), so the mint takes the next free
  number tree-wide.
- **Catalog row:**
  `| E<NN> | **Poly1305 held to requirement 3: a native judge reproduces RFC 8439's fifteen Poly1305 rows read in place from the pin, checks the ring's laws and the boundary facts at p = 2^130 − 5 on declared samples, and turns red under every named mutant.** Rows: §2.5.2, A.3 #1 to #11 and A.4 #1 to #3. Laws: f-mul commutative and associative through f-final, the identity, 2^130 ≡ 5 (2^65 · 2^65 reads 5), f-final(p) = 0 and f-final(p − 1) = p − 1. Mutants: the clamp dropped, the carry from s word 0 dropped, the select inverted, its boundary read as <=, one fold weight 5 read as 4, every fold weight read as 4, the top fold dropped, the 2^128 pad bit dropped, the 01 marker dropped, pl-otk at counter 1 or past byte 32, the tag cut to 8 bytes | tool | RFC 8439 §2.5, A.3, A.4 (RFC8439:1977, :2276) | SPEC | Phase 31 runs one of the fifteen rows, and the select-boundary mutant survives it, convicted by A.3 #5 alone. The cell's s-mod-2^130 mutant is equivalent and is replaced. A second form from §2.5 waits on Q1 and records/author-calls.md:702 | SH |`
- **Ledger row:**
  `| E<NN> | poly1305-gate | design | Poly1305's native gate: fifteen RFC rows read in place, the ring's laws and the boundary facts at p on declared samples, twelve named mutants each with its convicting row; the key's type is K55's, the index E214's, the select's constant time K54's | E205, E208, E214, K24, K54, K55 | SH |`
- **Size:** one judge module and a fixture, with mutants built by the front
  end. About 250 to 350 lines: E205's estimate for one check group, its
  inverse round trip on fixed samples (SPEC `:218`, about 200 gate lines), phase 31's slice-2
  fixture and M2 block (`crypto.sh:142-221`, `:368-398`, about 110 lines for one
  row and one mutant), and the probes here (`a3f.prog`, 11 rows in 38 lines as
  literals; read in place under `K24` the data costs nothing). Measured on
  nothing yet. The SPEC stage sizes it.
- **Waits on:** `E208`'s floor; `K24`'s reader (`records/author-calls.md:700`);
  Q1 for Shape B.
- **Owed outside this file:** the arc cell's drift (§5). Q1's row stands at
  `records/author-calls.md:707`, and the select's limit is LIM-29
  (`records/lenses/limits.md:397`). None is written here, since this run's write surface is this
  artifact alone.
- **Related:** [[arcs/crypto-primitives-arc]], `docs/arcs/parts/crypto-primitives-K15.md`,
  `docs/arcs/parts/crypto-primitives-K24.md`, `docs/arcs/parts/crypto-primitives-K55.md`,
  [[banks/verification]], [[records/findings]] FD-101, FD-102.

Every `E#` named here is already minted. Where one is owed, this names a roster
row instead.
