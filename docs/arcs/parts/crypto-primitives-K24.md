---
row: crypto-primitives/K24
arc: crypto-primitives
title: the vector tier: the published constants as declared data rather than 403 lines of shell, which is `.planning/CRYPTO-MODEL.md` `C7` ⚑ **RESCOPED 2026-09-30 onto rung 3 of requirement 3's ladder, and onto every rung's published numbers.** It declares the four XKCP intermediate-value files, `KECCAKIV200` to `KECCAKIV1600`, as data: round constants, ρ offsets and the 840 per-step state dumps. It also holds each rung's published numbers as declared rows, each carrying its `PIN:LINE`, so a gate cites a number from one place. XKCP publishes no such file at `b = 25`, `50` or `100`, FD-54 section 7 ⚑ **WIDENED 2026-10-03 against `records/author-calls.md:628` and `:118`.** Every constant `K2` computes at build is checked against its declared vector wherever one is published, so the derivation is the source and the vector its check, which holds under every option of `.planning/CRYPTO-OPTIMIZATION.md` Q1 at `:367-386`, unruled. **Saves** nothing at run time, and it is what lets a derived constant ship. **Costs** one comparison per constant at build. **Security condition:** a derived constant that disagrees with its vector fails the build. ⚑ **RESCOPED 2026-10-03 against `records/author-calls.md:621` and `:639`.** The declared vectors are the anchors': `KECCAKIV800` and `KECCAKIV1600`, 460 dumps, and each rung's numbers at `b = 800` and `1600`. `KECCAKIV200` and `KECCAKIV400` stay declared only if `T7` keeps their widths as instruments. The ladder cites no published vector for the permutation at 12 rounds or for the duplex, and both are owed here, pinned, before `K19` is gated. ⚑ **2026-10-03, against `records/author-calls.md:78`.** The declared vectors are `KECCAKIV1600` alone, 240 dumps, and each rung's numbers at `b = 1600`. `KECCAKIV800` is set aside with its width, and `KECCAKIV200` and `KECCAKIV400` were `records/author-calls.md:661`'s. ⚑ **2026-10-03, against `records/author-calls.md:661`.** The small members do not exist, and no row reads `KECCAKIV200`, `KECCAKIV400` or `KECCAKIV800`; the pins stay. The declared vectors are `KECCAKIV1600`'s 24 round constants, 25 ρ offsets and 240 dumps (checks 1, 4 and 5 of §The gate at Keccak-f[1600]), and the 12-round vectors check 10 names. A published vector for the duplex at 12 rounds stays owed here, pinned, before `K19` is gated. ⚑ **WIDENED 2026-10-04, CP-32.** The 403 lines of shell `C7` named are `tools/test/crypto.sh`, which gates the built pair on RFC 8439's vectors, and the row declared only Keccak's. RFC 8439's vectors for ChaCha20, Poly1305 and the AEAD are declared data here too, each carrying its `RFC8439:LINE`, for `K56`, `K57` and `K58`.
kind: tool
origin: pair
req: 3
status: audited
updated: 2026-10-14
---

# crypto-primitives/K24: the vector tier: the published constants as declared data rather than 403 lines of shell, which is `.planning/CRYPTO-MODEL.md` `C7` ⚑ **RESCOPED 2026-09-30 onto rung 3 of requirement 3's ladder, and onto every rung's published numbers.** It declares the four XKCP intermediate-value files, `KECCAKIV200` to `KECCAKIV1600`, as data: round constants, ρ offsets and the 840 per-step state dumps. It also holds each rung's published numbers as declared rows, each carrying its `PIN:LINE`, so a gate cites a number from one place. XKCP publishes no such file at `b = 25`, `50` or `100`, FD-54 section 7 ⚑ **WIDENED 2026-10-03 against `records/author-calls.md:628` and `:118`.** Every constant `K2` computes at build is checked against its declared vector wherever one is published, so the derivation is the source and the vector its check, which holds under every option of `.planning/CRYPTO-OPTIMIZATION.md` Q1 at `:367-386`, unruled. **Saves** nothing at run time, and it is what lets a derived constant ship. **Costs** one comparison per constant at build. **Security condition:** a derived constant that disagrees with its vector fails the build. ⚑ **RESCOPED 2026-10-03 against `records/author-calls.md:621` and `:639`.** The declared vectors are the anchors': `KECCAKIV800` and `KECCAKIV1600`, 460 dumps, and each rung's numbers at `b = 800` and `1600`. `KECCAKIV200` and `KECCAKIV400` stay declared only if `T7` keeps their widths as instruments. The ladder cites no published vector for the permutation at 12 rounds or for the duplex, and both are owed here, pinned, before `K19` is gated. ⚑ **2026-10-03, against `records/author-calls.md:78`.** The declared vectors are `KECCAKIV1600` alone, 240 dumps, and each rung's numbers at `b = 1600`. `KECCAKIV800` is set aside with its width, and `KECCAKIV200` and `KECCAKIV400` were `records/author-calls.md:661`'s. ⚑ **2026-10-03, against `records/author-calls.md:661`.** The small members do not exist, and no row reads `KECCAKIV200`, `KECCAKIV400` or `KECCAKIV800`; the pins stay. The declared vectors are `KECCAKIV1600`'s 24 round constants, 25 ρ offsets and 240 dumps (checks 1, 4 and 5 of §The gate at Keccak-f[1600]), and the 12-round vectors check 10 names. A published vector for the duplex at 12 rounds stays owed here, pinned, before `K19` is gated. ⚑ **WIDENED 2026-10-04, CP-32.** The 403 lines of shell `C7` named are `tools/test/crypto.sh`, which gates the built pair on RFC 8439's vectors, and the row declared only Keccak's. RFC 8439's vectors for ChaCha20, Poly1305 and the AEAD are declared data here too, each carrying its `RFC8439:LINE`, for `K56`, `K57` and `K58`.

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** a gate never transcribes a published number. Every expected value
  a crypto gate checks is read from the one pinned copy of its publication, cited
  as `PIN:LINE`, and labelled with its provenance. That covers KECCAKIV1600's 24
  round constants, 25 ρ offsets and 240 dumps, the 12-round vectors of check 10,
  and RFC 8439's vectors for `K56` to `K58`. Every constant E205 derives at build
  is compared with its published vector, and a disagreement fails the build.
- **Serves:** requirement 3 of [[arcs/crypto-primitives-arc]], *"the published
  vectors live in a declared form rather than in shell"*
  (`docs/arcs/crypto-primitives-arc.md:110`), read with the row's cell at `:225`
  (re-read whole 2026-10-04: its last ⚑, CP-32, adds RFC 8439's vectors, each
  carrying its `RFC8439:LINE`).
- **Goal:** [[goals/own-web]], condition 4, *"The primitives"* (`docs/goals/own-web.md:46`).

## 2. What the tree holds

Measured 2026-10-04 at `eb46ae3`.

- **Bank:** [[banks/verification]], the provenance-ranked refraction
  (`docs/banks/verification.md:75-94`). A known answer is not a feature of its
  own. It is an expectation whose provenance is rank 2, *"a fixed committed
  artifact"* (`docs/definitions/testing-floors.md:274-277`), in a gate row that
  names its rank (`:285`). The shards this row touches are the provenance sum, the
  anchor admission test, the pins and the judge floor. No bank names "test
  vector", so no phantom is named here.

| what exists | where | rung | reached by |
|---|---|---|---|
| `ExProv`, the provenance sum; `pv-fixed (path Str) (digest Bytes)` is rank 2 | `lib/evidence/expect.chiral:20-25`, rank at `:44-48` | IMPLEMENTED | the test floor, E168 |
| `or-fixed`, which opens the path and compares the digest against the **whole file's bytes**: *"The digest IS the bytes and no hash is invented"*. Before that, *"a rank-2 anchor was a path plus an argument nothing consulted"* | `lib/evidence/test-floor.chiral:294-312`, the quotes at `:296-298` | IMPLEMENTED | `tools/test/samples/e168_rank_floor.prog` |
| the anchor admission test. Clause 3: the digest is carried in chirality source, and an anchor small enough to sit in the gate *"is its own digest"*. Clause 5: the anchor is *"small enough to review"* | `docs/definitions/testing-floors.md:353-371` | ruled | every `pv-fixed` anchor |
| a hash in `lib/` | `grep -rl sha256 lib/` returns 0 files. The only digest is FNV-1a-64 at `lib/protocol/apc.chiral:43`. Re-measured 2026-10-14 at `7f0d537`, `grep -rliE 'sha-?256\|sha2' lib`: 0 files | **absent** | — |
| the pins: 1378 `.meta` files, each carrying a `sha256` and a line count. `xlat.sh verify` recomputes every one. ⚑ *Said 1378 on 2026-10-04 at `eb46ae3`. Measured 2026-10-14 at `7f0d537`: 1534 `.meta` files, all 1534 with a `^sha256: [0-9a-f]{64}$` line and no other digest kind.* | `.planning/sources/`; `tools/xlat/xlat.sh:105-118` | built, shell tool | `ledger-lint` check AL, by hand |
| **how a native judge checks a pin, settled**: a SHA-256 written in chirality, a raw `.chiral` test instrument in `lib/evidence/` that imports no crypto module and no compiler module, checked against FD-105's two worked examples and 229 CAVP answers. `pin-open` hashes the pin and compares the result with the digest `tools/xlat/xlat.sh:97` wrote. Built inside this row as one `pair` element | `records/author-calls.md:700` (`dissolved`); `docs/decisions/decision-pin-digest.md:28-34`, `:155-178`, `:227-228` | settled | this design |
| the SHA-256 vectors, pinned: `KATSHA256S` (65 answers), `KATSHA256L` (64), `KATSHA256MC` (100 checkpoints), CRLF lines of `Len =`, `Msg =`, `MD =`; `SHA256EX`, two messages with every round's state; `FIPS180`, the round constants as hex words at `FIPS180:558-565` and `:586-593` (the transcription splits the table's sixteen rows into odd rows then even rows) and the initial words at `:767-788`, every third line | `records/findings.md:3815` (FD-105); `.planning/sources/KATSHA256S.txt:3-10`; `grep -c $'\r'` gives 267 of 267 lines in `KATSHA256S` | pinned | the hash's own gate |
| **a SHA-256 on this tree, measured** in a scratch probe: `I64` words masked to 32 bits in `chacha.chiral`'s form (`lib/crypto/chacha.chiral:22-29`), big-endian loads from `bget`, the 64 round constants and 8 initial words derived from their formula with `mulhu` for the high word, so no square or cube overflows. It reproduces the `.meta` digest of `KATSHA256S`, `KECCAKIV1600` and `KATSHAKE256`, and its derived initial words read `6a09e667` to `5be0cd19` as `FIPS180:767-788` prints them. Cost over `KATSHAKE256` (2,685,438 B, 41,961 blocks), read included, three runs: with the round loop carrying its 24 words as arguments, 0.23 s and 31,744 KB peak; with one 8-word and one 16-word product built per round, 0.38 to 0.52 s and 574,208 KB peak. `KECCAKIV1600`: 0.026 s, 23,040 KB. About 110 lines, 35 of them the derivation. ⚑ *Measured on masked `I64`, the form `records/author-calls.md:734` (b) removes (`docs/decisions/decision-instrument-word-width.md:38-40`). The hash runs on `Bits 32` (§5 Q13), which has no lowering until E247, minted from `crypto-primitives/K71`, builds the arms at 32, so these figures stand as a proxy, labelled as one at Q15. Its rotate took the count as a parameter, `(rotr x n)`, a form E245's count rule refuses at `Bits` (`docs/arcs/parts/crypto-primitives-K66.md:236`); Q15 gives the proxy re-run with every count a literal* | scratch probe, `bin/chirality compile`, 2026-10-14 at `7f0d537`; peak by `getrusage` | measured on `I64` | the cost owed at `docs/decisions/decision-pin-digest.md:171-173` |
| the pins this row names, all tracked: KECCAKIV1600 (1667 lines, 110,491 B, 240 `^After ` lines); RFC8439 (2579 lines, 88,847 B, 22 `Test Vector #` headers in Appendix A plus §2.1.1 to §2.8.2); RFC9861 (16 `TurboSHAKE128(M=` and 15 `TurboSHAKE256(M=` vectors from `:551`); KATSHAKE256 (2048 entries, 2,685,438 B); KEYAKLAKEKAT (36 lines, one vector) | `.planning/sources/*.meta`; `git ls-files` | pinned | below |
| **E205's gate reads its vectors from the pin and transcribes none**: *"Every published value is read from the tracked pin .planning/sources/KECCAKIV1600.txt after its sha256 is checked against the pin's .meta, so the gate transcribes no table either"* | `tools/test/keccak-p.sh:8-11`, P1 at `:122-131`, extraction by `sed` at `:137` | ENFORCED, phase 38 (`tools/test/run-tests.sh:395`) | the suite |
| **the widened clause is built for what is built so far**: `rho-off` and `rc-bit`, derived at build, checked against `KECCAKIV1600:30-54` (G1, G2) and `:3-26` (G3), with three mutants | `tools/test/keccak-p.sh:17-28` | ENFORCED, phase 38 | the suite |
| E205's audited SPEC plans to read check 1's 240 dumps and check 10(a)(b) from the same pin at step 4. It hands check 10(c), TurboSHAKE, and the four hash and XOF answer files to other homes, and leaves *"that routing ... owed to a revisit of the arc"* | `docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:196-205`, `:221-240`, `:293-297` | SPEC audited | — |
| E206's SPEC reads its checks 1 to 3 from `KATSHAKE256` (256 byte-aligned entries, and boundaries at `:3`, `:4291`, `:4323`, `:4355`) | `docs/elements/specs/E206-keccak-sponge-SPEC.md:77`, `:207-209` | SPEC `blocked` | — |
| E207's SPEC reads `left_encode` from `AUSP800185:458-469` | `docs/elements/specs/E207-domain-separator-SPEC.md:54-55`, `:65` | SPEC audited | — |
| **the built pair's only gate holds RFC 8439's numbers in bash**: `V232`, `V242`, `V252`, `V282CT`, `V282TAG`, `PT282` | `tools/test/crypto.sh:250-340`, 403 lines; phase 31 at `tools/test/run-tests.sh:367` | ENFORCED | the suite |
| those five transcriptions, compared with the pin 2026-10-04: all equal, byte for byte, the pin's rows at `RFC8439:577` (64 B), `:746` (114 B), `:973` (16 B), `:1325` (114 B) and `:1367` (16 B) | measured in this run | — | — |
| the duplex vector the arc says is owed: **already pinned**. *"KEYAKLAKEKAT is that vector, one input with no intermediate states"* | `records/findings.md:3461` (FD-86); `.planning/sources/KEYAKLAKEKAT.txt:20-35` | pinned | no gate. Whether it counts waits on queue row CW13 (`docs/arcs/crypto-primitives-arc.md:1078`) |
| the judge floor: a judge gets `gj-read-path`, an `openat` plus a 64K read loop. *"Constants under `ExProv` live in the judge source that compares against them, or in a `.chiral` data module beside it. A constant derived outside the compiler is plain bytes with a `pv-fixed` label (path and digest)"* | `docs/elements/specs/E208-gate-judge-floor-adopted-native-SPEC.md:53-56`, `:183-186` | SPEC `draft`, ledger `design` (`docs/elements/ledger.md:479`) ⚑ *Measured 2026-10-14: ledger `built` (`docs/elements/ledger.md:479`). `gj-read-path` is at `lib/evidence/gate-judge.chiral:87-95`; a judge is built by `judge_build` (`tools/test/judge.sh:41-48`); the worked judge imports `evidence/expect` and `evidence/gate-judge` and declares no `extern` and no `porttype` (`tools/test/samples/e208_floor_judge.chiral:41-48`). A child gets no argv and inherits a stdin already read, so a probe's inputs are baked in by the front end (`:34-38`, `:92`)* | — |
| the shell gates port, `keccak-p.sh` and `crypto.sh` among them | `docs/elements/specs/E208-gate-judge-floor-adopted-native-SPEC.md:790-800`; `enforcement/N39`, `docs/arcs/enforcement-arc.md:593` | open | — |
| rulings: no new gate in shell (`records/author-calls.md:546`); a judge is raw `.chiral` plus `.port`, no `.prog` (`:698`); every comparator ports, and an outside derivation sits behind a constant file under an `ExProv` label (`:547`, read at `docs/arcs/parts/enforcement-N10.md:278`); who computes build-time constants is `:629`, `unreviewed` | `records/author-calls.md` | ruled / open | — |
| the file kinds: `.manifest` is *"pure data"* (`MAP.md:13`), 2 tracked files. A judge writes *"`.chiral`, `.port`, `.profile`, or plain bytes"* in phase 1 (`docs/elements/specs/E208-gate-judge-floor-adopted-native-SPEC.md:135-138`) | `MAP.md:7-13` | `.manifest` outside phase 1 | — |
| text parts a reader would compose: `hex-val` (`lib/protocol/json.chiral:149`), `str-split` (`lib/prelude/string.chiral:47`). A hex literal does not lex (`docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:67`) | — | IMPLEMENTED | — |

**The publication formats the gates must read**, each measured at its pin:
KECCAKIV1600 holds `RC[..][0][0] = <hex16>`, `RhoOffset[x][y] = n` and five
`<hex16>` lanes per line (`:3`, `:30`, `:70-75`), and each example's input
and output as one line of 200 spaced bytes (`:59`, `:1666`), which check 10(a)
reads at `:1666`. RFC8439 holds hexdump rows,
`  000  hh x16  ascii` (`:577`), and colon runs (`:973`). RFC9861 holds
backtick-quoted spaced hex across lines (`:584-592`). KATSHAKE256 holds
`Len =`, `Msg =` and `Squeezed =` (`:3-5`). KEYAKLAKEKAT holds C `\xNN` escapes
(`:23-31`). That is six formats.

**The sibling design.** `docs/arcs/parts/crypto-primitives-K16.md:85-87`:
*"`K24` (`:225`) owns the published numbers as declared data, and checks 4 and 5
read the 25 offsets and 24 constants it declares. This row transcribes no
vector."* Its Shape A labels values read from KECCAKIV1600 *"`pv-fixed` with the
pin's path and digest"* (`:174-175`).

**Prior art.** From memory and unpinned: Wycheproof ships vectors as JSON files
that each harness parses; NIST CAVP ships `.rsp` files; XKCP's
`tests/TestVectors` is read by XKCP's own test program. In all three the data
sits in the publisher's file and the reader sits in the harness, which is the
split this tree already has with its pins. A `grep` for `Wycheproof`, `CAVP` and
`ACVP` over `docs/`, `records/` and the `.meta` files found nothing. A pinned
reading of how they authenticate their files is owed research, returned below.

## 3. The delta

Subtract §2 and very little of the row is left to build.

- **Keccak's numbers are already declared data.** The declared form is the
  tracked pin, read in place: phase 38 reads KECCAKIV1600 and transcribes no
  table (`tools/test/keccak-p.sh:8-11`). The 240 dumps and check 10(a)(b) are
  E205's step 4 (`docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:196-205`),
  and `KATSHAKE256` belongs to E206. Nothing here is minted for them.
- **The widened clause, derivation checked against vector, is built** for every
  constant E205 derives so far (G1 to G3, phase 38).
- **The duplex vector is pinned** (FD-86). The arc says it is owed at `:1078` and
  in this row's cell. That is drift, reported below. Running it is `K19`'s gate,
  and whether it counts at all waits on CW13.
- **RFC 8439's numbers are transcribed correctly** (measured equal above), but
  they are not declared data. They sit in bash, and porting that gate is
  `enforcement/N39`'s.

What no row, SPEC or element holds:

1. **Native reading of a pin.** Every crypto gate will be a native judge
   (`records/author-calls.md:546`), and phase 38's P1 check and `sed` extraction
   are shell that ports. No shared chirality code finds a line of a pin or parses any of
   its six formats into bytes or lanes. Each of E205's, E206's and E207's ported
   judges, `crypto.sh`'s port with `K56` to `K58`'s wider vectors, and `K19`'s
   gate would write this alone. ⚑ *Measured 2026-10-14 by the DESIGN audit: one
  native judge reads pins already. E220's `prog/gate-shamir.chiral` splits
  `TSSDRAFT` and `FIPS197` into lines (`:114`) and reads their hex with a
  reader of its own (`:116-140`), which its header calls *"the judge's own
  until K24's pin reader lands"* (`:27`). Its T1 checks line and byte counts
  and leaves integrity unestablished (`:24-27`). That reader serves one judge
  and checks no digest, so the delta stands. E220 is a consumer (§5 Q18).*
2. **Native authentication of a pin.** Under `pv-fixed` the digest has to be
   checked, since a digest nothing consults has lost *"the whole rank's meaning"*
   (`lib/evidence/test-floor.chiral:296-297`). Today the only native check
   compares whole bytes, and `lib/` holds no hash. Embedding the whole file as
   its digest means 53,683 to 2,685,438 bytes inside judge source, which fails
   clause 5 (`docs/definitions/testing-floors.md:368-370`). Phase 38's sha256
   check is shell. Once ported, a judge has no way to tell a pin someone edited
   from the published one. ⚑ *Settled 2026-10-04, `records/author-calls.md:700`
   and [[decisions/decision-pin-digest]]: the answer is a SHA-256 written in
   chirality, built here. So delta 2 is a hash, which `lib/` does not hold, and
   the reader's check that calls it.*
3. **The hash.** A SHA-256 that imports no crypto module and no compiler
   module (`docs/decisions/decision-pin-digest.md:228`), with its own gate over
   FD-105's vectors. The probe in §2 shows the tree can express it today.

**Verdict:** a real delta, and it is shared: one reader and one authentication
step that every crypto judge needs. It is not a table of vectors. The vectors
are already declared, once each, in their pins.

## 4. The shapes

### Shape A: per-gate reading, no shared tier
- **Form:** each judge opens its own pin through `gj-read-path` and parses the
  format it needs, as phase 38 does in shell today. The row closes as a convention.
- **Costs:** the parser is rewritten in each of five judges, two of which read
  the same RFC 8439 hexdump format. Pin authentication is solved once per judge,
  or not at all.
- **Forbids:** nothing it should. It also does not make the row's *"a gate
  cites a number from one place"* true of the reader code.

### Shape B: one pin reader, the pins as the declared data
- **Form:** one raw `.chiral` module beside E208's floor, every name prefixed
  `pin-`, outside the compiler's closure and importing no crypto module, so any
  crypto judge may import it (`docs/arcs/parts/enforcement-N10.md:222`). It gives
  `pin-open ID`, which reads `.planning/sources/<ID>.txt` and authenticates it
  against the digest the judge carries from the `.meta` (Q12); `pin-line`; one parser per format (lanes, `RC`
  and `RhoOffset`, hexdump rows, colon runs, backtick runs, `Len/Msg/Squeezed`,
  `\xNN`); and `pin-expect ID FROM TO FORMAT`, an `Expect` labelled
  `pv-fixed path digest`. A judge's expected value is then a span of a pin
  named by line, which is the cell's `PIN:LINE`. No vector is transcribed
  anywhere.
- **Costs:** one module of about 200 lines and its gate. The module waits on E208
  being built. It also needs a native answer to authentication, delta 2, which
  the tree does not give (§5 Q1). ⚑ *Answered 2026-10-04 by
  `records/author-calls.md:700`: a SHA-256 in `lib/evidence/`, so B grows by
  the hash, about 110 lines (§2), and the reader splits into a parser module
  that imports no hash and `pin-open` beside it (§5, the interface).*
- **Forbids:** any copy of a published number in gate source, `.chiral` or
  shell. That is the C7 defect the row cell names (`docs/arcs/crypto-primitives-arc.md:225`), refused by form.

### Shape C: a `.chiral` data module of constants per primitive
- **Form:** a data tool extracts each pin's spans into literal defs, one row per
  vector carrying `PIN:LINE`, imported by the judge. This is E208's *"`.chiral`
  data module beside it"* (`:183-184`) and N10 Q7's constant file.
- **Costs:** 6,000 lanes for KECCAKIV1600 alone. A hex literal does not lex, so
  lanes go in as strings or nibble lists. Every number exists a second time, and
  the copy has to be kept in step with its pin by a check, which is itself a
  gate.
- **Forbids:** nothing, and it re-creates the transcription the row exists to end.
  Its one gain is that each anchor is small and is its own digest under clause 3.

### Shape D: `.manifest`
Outside phase 1 (`docs/elements/specs/E208-gate-judge-floor-adopted-native-SPEC.md:135-138`).
It holds pure data and no reader, so a judge would still need B's reader. It is
listed and set aside.

The tree does not settle among A, B and C. E208's SPEC admits both the in-source
constant and the `.chiral` data module (`:183-186`). Phase 38, the only
precedent, reads the pin directly.

## 5. The call

- **Chosen:** Shape B. The tree's only precedent declares data as the pin read in
  place (`tools/test/keccak-p.sh:8-11`). K16's design already labels such values
  `pv-fixed` with path and digest (`docs/arcs/parts/crypto-primitives-K16.md:174-175`).
  One reader serves every judge that reads a pin, six with E220's (Q18). C copies the very numbers the
  row exists to stop copying.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | How a native judge authenticates a pin of 36 to 8193 lines with no hash in `lib/` | RESOLVED: option (a), a SHA-256 test instrument in `lib/evidence/`, in this element ⚑ *NEEDS-AUTHOR until 2026-10-04; dissolved then* | `records/author-calls.md:700`; `docs/decisions/decision-pin-digest.md:28-34`. Recommended (a) here is the survivor |
| 2 | One shared tier, or vectors in each element's gate | RESOLVED: the data stays in its pin, the selection of spans in each gate, the reader shared | Shape B. Phase 38 reads its pin in place (`tools/test/keccak-p.sh:8-11`) |
| 3 | Whether a gate may read the agent tier's `.planning/sources/` | RESOLVED: yes | phase 38 does (`tools/test/keccak-p.sh:48-49`), and `.planning/` is tracked (`CLAUDE.md`, [[decisions/decision-ai-tier]]) |
| 4 | The file kind of the reader | RESOLVED: raw `.chiral`, crossings from `lib/ports/file.port` | `records/author-calls.md:698` |
| 5 | Checking E205's build-time constants against their vectors | DEFERRED(E205) | built for `rho-off` and `rc-bit` (phase 38). Later constants land with E205's steps. Its port is `enforcement/N39` |
| 6 | Who computes build-time constants | DEFERRED(`records/author-calls.md:629`) | not answered here. Under every option the vector is the check, and B reads it the same way |
| 7 | The 12-round duplex vector | DEFERRED(`crypto-primitives/K19`; queue CW13) | pinned at FD-86 (`records/findings.md:3461`), so nothing is owed here. `K19`'s gate reads it through B's `\xNN` parser |
| 8 | Who runs check 10(c), TurboSHAKE | DEFERRED(revisit of the arc) | E205's SPEC routes it out (`:293-297`). B only reads it |
| 9 | RFC 8439's vectors for `K56` to `K58` | DEFERRED(`enforcement/N39`; `K56`, `K57`, `K58`) | the port of `crypto.sh` reads `RFC8439` through B. Which further vectors each row adds is that row's design |
| 10 | How Wycheproof, CAVP and XKCP authenticate their vector files | owed research, unpinned | §2's prior art. One query 2026-10-14 (*"Wycheproof test vectors loader verify file checksum sha256 harness"*) returned Go's loader at `go.googlesource.com/go/+/HEAD/src/crypto/internal/cryptotest/wycheproof/wycheproof.go`, which reads a local checkout by file name with no digest step in what the result showed, and the Ethereum execution-specs tests, which cite the upstream file in a comment. Both unpinned, and nothing here leans on them. The fork does not wait on it (`docs/decisions/decision-pin-digest.md:126-134`) |
| 11 | How the element divides into modules | RESOLVED: three. The hash imports no parser; the parsers import no hash; `pin-open` imports both | `docs/decisions/decision-pin-digest.md:160-166`, `:227`. The hash's own judge may not import `pin-open` (`records/author-calls.md:545`) and needs the parsers |
| 12 | Where clause 3's digest lives: read from the `.meta` at run time, or carried in each judge | RESOLVED by the DESIGN audit, 2026-10-14: carried in each judge, as the second argument of `pin-open` | `docs/decisions/decision-pin-digest.md:167-170` hands the pick to the audit, at the words of `docs/definitions/testing-floors.md:361-364`. Below, and §7 |
| 13 | Whether the hash runs on `I64` words masked to 32 bits for good, or waits on `Bits 32` | RESOLVED: `Bits 32`. The hash, its derived words and the parsers that read 32-bit words type them as `Bits 32`, and the build waits on E245 and on E247, minted from `crypto-primitives/K71`, which carries width 32's entry in E245's admitted set and its arms (`docs/arcs/parts/crypto-primitives-K71.md:348`) ⚑ *NEEDS-AUTHOR on `records/author-calls.md:734` until 2026-10-14, the design recommending (a), `I64` final; dissolved then to (b), its check held* | `docs/decisions/decision-instrument-word-width.md:38-40` (`settled`); `records/author-calls.md:734` (`dissolved`); E245 decision 2, a width entering with its consumer (`docs/arcs/parts/crypto-primitives-K66.md:235`). Below |
| 14 | The hash's 64 round constants and 8 initial words: transcribed or derived | RESOLVED: derived from their formula, each checked against `FIPS180` by the hash's own gate | `docs/arcs/crypto-primitives-arc.md:203`'s rule for `K2`, applied to the instrument, and this row's own clause, the derivation the source and the vector its check. `docs/decisions/decision-pin-digest.md:249-257` left it here. The probe derives all 72 in `I64` (§2). ⚑ *2026-10-14, under Q13: each derived word is a `Bits 32`. The roots stay integer arithmetic on `I64`, since they need `mulhu` and E245 holds no multiplication (`docs/arcs/parts/crypto-primitives-K66.md:240`), and the probe's last step, `(band root M32)`, becomes the view `i64->bits` and a truncation to 32 (`:239`)* |
| 15 | The cost of hashing 2.7 MB natively | RESOLVED: measured, 0.23 s and 31,744 KB peak, on one condition: the round loop carries its working words as arguments and builds no product per round. The product-per-round form peaks at 574,208 KB ⚑ *Measured on `I64`. On `Bits 32` the cost is unmeasured until E247 is built. The proxy, re-run 2026-10-14 at `1ff010d` over `KATSHAKE256`, three runs each, every one reproducing the `.meta` digest: the §2 probe as kept, 0.234 to 0.236 s; with every rotate written at its call site at a literal count, the form E245's count rule forces, 0.180 to 0.192 s; that form with a mask after every bitwise operation as well, 0.224 to 0.241 s; 31,744 KB peak in all three. It is a proxy because E247 is designed and unbuilt, and its arms at 32 are neither form measured: a `Bits 32` word sits zero-extended in a 64-bit slot, the bitwise operations run unmasked at 64, and `add`, the shifts and the rotates at the 32-bit operand size, `ror` one instruction (`docs/arcs/parts/crypto-primitives-K71.md:290-296`, `:379-383`). No decision here reads the proxy as a figure for `Bits 32`. What Q15 decides, the round loop's words carried as arguments, carries over by the same design: a slot store, a load, an argument, a return and a constructor field each move the word's 64 bits (`:347`), so a `Bits 32` word is an unboxed machine word as the masked `I64` is, and Shape C's per-value allocation does not arise (`docs/arcs/parts/crypto-primitives-K66.md:110-134`)* | §2, the probe; the re-run, a scratch copy with the four round functions rewritten, peak by `getrusage` |
| 16 | How the hash's own gate authenticates its five pins (`KATSHA256S`, `L`, `MC`, `SHA256EX`, `FIPS180`) | RESOLVED: the probe under test hashes each and the judge compares the result with the digest it carries, copied from the pin's `.meta` (Q12). A wrong hash reddens the gate and never greens it | `docs/decisions/decision-pin-digest.md:160-166`, which names the three KAT pins. The constants check (Q14) and the traces add `FIPS180` and `SHA256EX` |
| 17 | Whether a judge can build a `Pin` without `pin-open` | DEFERRED(`enforcement/N54`), a roster row (`docs/definitions/working-discipline.md:76-84`). Neither the mint nor the build waits on it | the constructor is kept to its module only once a module can export a type and keep its constructors, `N54`, `open` (`docs/arcs/enforcement-arc.md:608`). Until then a judge can build a `Pin` over bytes it never checked. ⚑ *Corrected by the DESIGN audit, 2026-10-14: that is one of three routes past `pin-open`, and `N54` closes only it. A judge can also read a pin through `gj-read-path` and parse it with `pin-text`, which the hash's own judge must do, and it can build `pv-fixed` from `evidence/expect` directly (`lib/evidence/expect.chiral:25`). No packet claim rests on a kept constructor: the decision's P4 is that `pin-open` offers no unchecked read (`docs/decisions/decision-pin-digest.md:79`), which holds without `N54`. The SPEC states the three routes, and `N54`'s consumers gain K24* |
| 18 | Whether K24's reader replaces E220's own | DEFERRED(E220) | yes. E220's T1 waits on this element for its digest row D (`docs/elements/specs/E220-shamir-over-gf-256-held-SPEC.md:485`), and its hex reader is its own until this one lands (`prog/gate-shamir.chiral:27`). The swap is a step on E220: `pin-open` for row D, `pin-line` and `pin-hex` for `gsh-lines` and `gsh-hex*`. Its formats, `0x..,` byte lists and decimal lists in `TSSDRAFT` (`:290`, `:340`) and `{hh}` products in `FIPS197` (`:453`), join `evidence/pin-text` in that step, under Q9's rule that a consumer adds the formats its own pins need |

⚑ *Until 2026-10-04 this section put Q1 to the author verbatim and set
`status: blocked`. The question is registered at `records/author-calls.md:700`,
which reconcile dissolved into [[decisions/decision-pin-digest]] (`settled`),
option (a), the recommendation here. No question here needs the author before
the DESIGN audit. Q13 carries one FLAG, open to veto.* ⚑ *2026-10-14, the
DESIGN audit: Q13 is registered at `records/author-calls.md:734` and holds the
mint (§7). Q12 is picked.* ⚑ *2026-10-14: `:734` dissolved to (b) and Q13 is resolved. No question here needs the author.*

### The interface a judge calls

Three raw `.chiral` modules in `lib/evidence/`, each with no `extern` and no
`porttype` (`records/author-calls.md:698`). A judge imports them beside
`evidence/gate-judge` and `evidence/expect` and is built by `judge_build`
(`tools/test/judge.sh:41-48`), as `tools/test/samples/e208_floor_judge.chiral:41-48`
is. The only crossing is the read, through `gj-read-path`
(`lib/evidence/gate-judge.chiral:87-95`) and so `lib/ports/file.port`.

| module | imports | gives |
|---|---|---|
| `evidence/sha256` | `prelude/prelude`, `prelude/list`, and `prelude/bits`, the family's operations as E245 plans them (`docs/arcs/parts/crypto-primitives-K66.md:274-275`). No crypto module, no compiler module, no parser | `sha256 (-> Bytes Bytes)`, the 32-byte digest. `sha256-k` and `sha256-h0`, the 64 and 8 derived words as `Bits 32`, for the hash's own gate (Q14). The round loop carries its working words as arguments (Q15). ⚑ *2026-10-14, under Q13: the words are `Bits 32`, where they were `I64` masked to 32 bits. Addition is E245's wrapping `add`, so no mask is written. Every rotate and shift count is a literal at its call site: the round's `ROTR` 2, 13, 22, 6, 11 and 25 and σ's 7, 18, `SHR` 3, 17, 19 and `SHR` 10 (`FIPS180:482-519`: the transcription prints each function's first count above it, 2, 6, 7 and 17 at `:482`, `:487`, `:491` and `:494`, and the rest at `:512-519`), each below 32, which E245's closed count rule admits (`:236`), and no helper takes a count, which the rule refuses. A load builds the word on `I64` from four `bget` bytes and enters the family by `i64->bits` and a truncation to 32; a store leaves by `zext` to 64 and `bits->i64` (`:239`)* ⚑ *Re-audit, 2026-10-14: E247 gives each of these at 32. `trunc` is `mov eax, eax` and `zext` emits nothing, since a `Bits 32` word is held zero-extended (`docs/arcs/parts/crypto-primitives-K71.md:290-296`, `:385-387`); `i64->bits` is admitted at 64 alone, so `trunc` is the one entry from `I64` (`:347`), which is the path written here; a literal count takes the imm8 form (`:380`, `:383`); and the module declares no `extern`, so E247's refusal of an extern naming `Bits 32` (`:347`) never reaches it* |
| `evidence/pin-text` | `prelude/prelude`, `prelude/list`, `prelude/string`, `prelude/bits`. No hash | the line index with CR stripped (the CAVP files are CRLF), `pin-line`, `pin-span`, `pin-hex (-> Str HexR)`, which refuses an odd length or a non-hex digit and is the tree's one hex-text reader for judges (`docs/elements/specs/E208-gate-judge-floor-adopted-native-SPEC.md:995-1002`), and one parser per format: KECCAKIV lanes, its `RC` and `RhoOffset` lines and its 200-byte input and output lines, RFC hexdump rows, colon runs, RFC 9861 backtick runs, `Len`/`Msg` records with the answer's field named (`MD` in CAVP, `Squeezed` in `KATSHAKE256`), C `\xNN` escapes, FIPS 180-4's spaced hex words and `H = ` lines, and `SHA256EX`'s `H[i] = ` and `W[i] = ` lines and `t=` round rows (`SHA256EX:9`, `:19`, `:36`). That is eight formats. ⚑ *Seven until the DESIGN audit, 2026-10-14: the hash's gate reads both worked examples round by round, and no parser named read them* ⚑ *2026-10-14, under Q13: a parser that yields a fixed-width word types it at its width. FIPS 180-4's words and `H = ` lines and `SHA256EX`'s `H[i]`, `W[i]` and round words are `Bits 32`; KECCAKIV's lanes and `RC` words are `Bits 64`, the width E245 builds. A word's digits are read on `I64` and enter the family as the hash's loads do. Byte strings stay `Bytes`, and `RhoOffset`'s counts stay `I64`* ⚑ *Re-audit, 2026-10-14: each width is the one its consumer compares at. The decision types an instrument's fixed-width words at their width (`docs/decisions/decision-instrument-word-width.md:38-40`); the hash's words are `Bits 32` (the row above), E205's lanes are `Bits 64` and enter by `i64->bits` (`docs/arcs/parts/crypto-primitives-K66.md:239`), and a count is a closed `I64` term (`:236`). A parser at another width would need a view at every compare. `prelude/bits` sits under `prelude/`, so X2 holds as written (§6)* |
| `evidence/pin` | `evidence/gate-judge`, `evidence/expect`, `evidence/sha256`, `evidence/pin-text` | `Pin`, the pin's path, digest and bytes; `pin-open (=> Str Str PinR)`, the pin's path as the front end hands it (a `<key> <path>` stdin line) and the digest the judge carries (Q12); `pin-prov (-> Pin ExProv)`, which is `pv-fixed` with the path and the digest (`lib/evidence/expect.chiral:20-25`); `pin-expect`, an `Expect` labelled by `pin-prov`; `pin-refusal-show` |

`PinR` has one arm that carries a `Pin`, `pin-ok`, and three refusals:
`pin-unread` (the path and `open-ro`'s errno), `pin-bad-digest` (carried text
that `pin-hex` refuses or that is not 32 bytes) and `pin-differs` (the carried
digest and the computed one). A judge that gets a refusal writes one failed row
from `pin-refusal-show` and reads nothing from the pin. A judge cites a
published value as a line span of a `Pin` (the arc cell's `PIN:LINE`) and builds
the expected value with a `pin-text` parser, so no published number is copied
into judge source. A carried digest is copied from the pin's `.meta` line,
which GNU `sha256sum` wrote (`tools/xlat/xlat.sh:97`). A digest copied from
this hash's own output would give the check nothing to disagree with
(`docs/decisions/decision-pin-digest.md:80`).

The hash's own judge imports `evidence/pin-text`, `evidence/gate-judge` and
`evidence/expect`, and not `evidence/pin`, whose closure holds the hash
(`records/author-calls.md:545`). It runs the hash as a probe built with `$CC`,
inputs baked in by the front end, since a child gets no argv and no unread
stdin (`tools/test/samples/e208_floor_judge.chiral:34-38`).

### Q12: where clause 3's digest lives

Clause 3 asks for the anchor's digest *"carried in chirality source"*
(`docs/definitions/testing-floors.md:361-364`). Two forms meet the decision.

- **Carried in the judge** (picked by the DESIGN audit): `pin-open PATH DIGEST`, 64 hex
  characters per pin in each judge that reads it. It meets the clause at its
  words. It also ties a judge's line citations to the bytes they were read
  against. A pin re-taken from a new publication gets a new `.meta` line, and
  every judge citing it reddens until its spans are re-read and its digest
  re-copied, which is the work a re-pin owes. The cost is the copy, and an edit
  per citing judge per re-pin.
- **Read from the `.meta` at run time**: `pin-open PATH`, the digest taken from
  the `sha256:` line beside the pin. One copy, and no judge changes on a re-pin.
  The `.meta` sits outside chirality source, so the clause holds only as read
  for its purpose, a real digest consulted. A re-pin that moves lines passes the digest
  check and leaves every citing judge reading lines that were never checked
  against it.

`docs/decisions/decision-pin-digest.md:167-170` gives the pick to the DESIGN
audit. Either way the interface keeps the same shape, and only `pin-open` loses
its second argument.

**Picked 2026-10-14 by the DESIGN audit: carried in the judge.** The decision
asks for the pick at the clause's words (`:170`), and clause 3 names the
`(digest Bytes)` argument of `pv-fixed` *"filled with the artifact's real
digest"* (`docs/definitions/testing-floors.md:361-362`). A digest read from the
`.meta` at run time is filled from a file outside chirality source. The carried
digest is also the one that binds a judge's `PIN:LINE` spans to the bytes they
were read against. `pin-open` keeps its
signature, `(=> Str Str PinR)`. It reads no `.meta`. Agreement between a pin
and its `.meta` stays `tools/xlat/xlat.sh verify`'s (`:105-118`), and clause
4's oracle and date are the `.meta`'s `url`, `origin` and `pinned` lines
(`tools/xlat/xlat.sh:94-96`).

### Q13: the word, `Bits 32`

`docs/decisions/decision-pin-digest.md:235-248` puts it plainly: the hash
either waits on the `Bits n` family or this design says why the `I64` form is
final. The design's call was that it is final, on the three grounds below. ⚑ *Dissolved 2026-10-14 to (b), `records/author-calls.md:734`, into [[decisions/decision-instrument-word-width]] (`settled`): the words are `Bits 32`.*

- The family's four expansions (`records/author-calls.md:626`) have nothing to
  carry here. The instrument reads public, tracked bytes, so a secrecy label
  has no subject. It is not Keccak, so the lane shapes do not apply. Byte order
  is one big-endian load and one store, and the 229 answers, both worked
  traces and every pin's digest check them. Its constants are derived rather
  than spelled (Q14), so no published hex is written in its source.
- It is outside the stack. `docs/decisions/decision-pin-digest.md:203-209`
  places it in `lib/evidence/` because it is no stack construction, and
  `chacha.chiral`'s 32-bit words stay in use in this same form (`:248`).
- Waiting would hold every native port that reads a pin on rows that do not
  exist yet (`records/author-calls.md:668`, the family's rows). ⚑ *2026-10-14:
  rostered since as `crypto-primitives/K66`, minted as E245
  (`docs/arcs/crypto-primitives-arc.md:1344`), its lowering E247 (`:1406`).* That includes the port of
  `keccak-p.sh`'s P1 and G1 to G3 for what E205 has built, and the port of
  `crypto.sh`.

⚑ *Said until 2026-10-14: "A move onto `Bits 32` once the family lands is then a choice, and nothing owes it." The decision finds the first ground silent on the width `:626` puts in the type, the second placing the module and leaving its word open, and the third the schedule (`docs/decisions/decision-instrument-word-width.md:59-91`).
It removes (a) and its narrow form (f) by P5's floor clause and P4: a masked `I64` shows no width in its type, and a missed mask is a fault the type cannot see (`:95-98`, `:127-146`).*

**FLAG, for the author's veto:** *Does the `Bits n` family ruled at
`records/author-calls.md:626` reach a test instrument in `lib/evidence/`? The
design reads it as not, so the SHA-256 that checks pins stays on `I64` words
masked to 32 bits, as `lib/crypto/chacha.chiral:22-29` does. If it does reach
it, the hash waits on CI3, and so does every native gate that reads a pin.*
⚑ *Said with the FLAG: "Either answer leaves the shape, the interface and the
packet unchanged." The DESIGN audit found that false at the packet (§7). The
FLAG is `records/author-calls.md:734`, dissolved 2026-10-14 to (b).*

**The word under (b).** The hash's words are `Bits 32`, typed at their width as
`lib/crypto`'s are, and E245's operations carry them: `bxor`, `band`, `bnot`,
`rotr`, `shr` and wrapping `add` (`docs/arcs/parts/crypto-primitives-K66.md:239`).
Each count is a literal below 32 (the interface), and the roots stay on `I64`
(Q14). Width 32 enters with this element as its consumer (`:235`), and its admitted-set entry and
arms are E247's, minted from `crypto-primitives/K71` (`docs/arcs/parts/crypto-primitives-K71.md:348`), so the build waits on E245 and E247, and so
does every native judge that reads a pin through `pin-open` (§6). The shape and both signatures hold. The hash's gate also checks the family's width-32 lowering against NIST's answers (`docs/decisions/decision-instrument-word-width.md:246-248`).

**Drift reported, not written here.**
- `docs/arcs/crypto-primitives-arc.md:1078` and this row's cell say a duplex
  vector is owed pinned. It is pinned: FD-86, `records/findings.md:3461`.
- The header of `tools/test/crypto.sh:6-9` says *"NOT YET REGISTERED"*, while
  `tools/test/run-tests.sh:367` registers it as phase 31.
- `records/author-calls.md:629` calls the vectors that check derived constants
  `K24`'s. Per §3 they are read by E205's gate, and `K24` supplies the reader.
- ⚑ *2026-10-14, the DESIGN audit.* The first item is spent: CP-34 marks the
  vector pinned at `docs/arcs/crypto-primitives-arc.md:1078` and in the cell
  at `:225`. Both cite this file at `:99-101` for CW13, and that text now sits
  in §3's third bullet. Five more, all outside this file:
  `records/author-calls.md:734` says either answer leaves the packet unchanged,
  which §7 finds false; `docs/decisions/decision-pin-digest.md:148` cites
  `or-fixed` at `lib/evidence/test-floor.chiral:251-260`, now `:303-312`;
  `docs/elements/specs/E208-gate-judge-floor-adopted-native-SPEC.md:999` cites
  Shape B here at `:138-146`; the step 1N text of
  `docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:162` checks P1's
  digest against its `.meta`, where under Q12 the judge carries the digest
  copied from the `.meta`; and the cell at `:225` still says origin `new`,
  where §6 mints a `pair`. ⚑ *2026-10-14: the `:734` item is spent: the row carries the audit's correction in its prior reading, and is dissolved.*

## 6. The mint packet

- **Elements:** one, origin `pair`: the SHA-256 instrument and the pin reader
  that consumes it. ⚑ *Said 2026-10-04: one element, with the SHA-256 inside it
  "if Q1 lands on (a)", because the reader returns nothing until the pin is
  authenticated. Q1 landed on (a) on 2026-10-04, and the ground is the one
  `docs/decisions/decision-pin-digest.md:227` corrects:* the hash does not need
  `pin-open`, but its own gate needs the reader's parsers, and `pin-open` needs
  the hash. So the hash cannot be built without the parsers, and
  `pin-open` cannot be built without the hash. That fails
  [[decisions/decision-primitive-with-consumer]]'s test for two rows
  (`:89-91`), so it mints as one element. Three modules (§5, the interface). If
  a stack use for the hash appears, that is a new row against
  `records/author-calls.md:639`, and the instrument does not move.
- **Band:** `UNASSIGNED`. The arc holds no block, so the element takes the next free
  number tree-wide at mint (E218 is the last minted, `docs/elements/ledger.md:489`).
  ⚑ *Measured 2026-10-14 by the re-audit: E247 is the last minted (`docs/elements/ledger.md:500`).*
- **Catalog row:**
  `| E<NN> | **The pin reader and the SHA-256 that checks it: a crypto gate's known answer is a span of its pinned publication, read by path and line, refused unless its SHA-256 equals the digest the judge carries (Q12), and transcribed nowhere.** evidence/sha256: SHA-256 on Bits 32 words, E245's operations at width 32 as E247 admits and lowers them, every rotate and shift count a literal below 32, its 64 round constants and 8 initial words derived from their formula on I64 and entering Bits 32 by i64->bits and a truncation, importing no crypto, compiler or parser module. evidence/pin-text: the CR-stripped line index, pin-hex, and eight format parsers (KECCAKIV lanes and RC words as Bits 64, RhoOffset lines and 200-byte state lines, RFC hexdump rows, colon runs, RFC 9861 backtick runs, Len/Msg records with MD or Squeezed, C \xNN escapes, FIPS 180-4 hex words and the SHA256EX round traces as Bits 32), importing no hash. evidence/pin: pin-open (path, carried digest) returns a Pin or one of three refusals, pin-prov labels pv-fixed with path and digest, pin-expect. No extern, no porttype; every crypto judge may import evidence/pin, and the hash's own judge imports evidence/pin-text and never evidence/pin; the gate holds each module's import closure to its imports column | tool | OURS | Not built | FIPS 180-4; NIST CAVP SHA-256 byte-oriented response files and the FIPS 180-4 worked examples (FD-105); XKCP KeccakF-1600-IntermediateValues; RFC 8439 §2 and Appendix A; RFC 9861 §5; Keccak team ShortMsgKAT; testing-floors.md rank 2 and the anchor admission test; records/author-calls.md:734 (b), decision-instrument-word-width | SH |`
- **Ledger row:**
  `| E<NN> | pin | design | the pin reader and its SHA-256 on Bits 32 (pair): a known answer read from its pin by path and line, the pin refused unless its SHA-256 equals the carried digest, eight format parsers apart from the hash, pv-fixed expectations, no transcription | E208, E245, E247 | SH |`
- **Size:** 3 new modules and 2 gates. The hash is about 110 lines, measured
  in the §2 probe on `I64`, 35 of them the derivation. ⚑ *On `Bits 32`, estimated at the same within a few lines, from the probe's source: its `a32` and `rotr` helpers go, since `add` wraps at the width and each rotate is written at its call site, and each derived and loaded word gains its conversion.* The parsers are about 220 lines:
  eight at 15 to 30 lines each, on the size of `hex-val`
  (`lib/protocol/json.chiral:149`) and phase 38's two-line extraction
  (`tools/test/keccak-p.sh:137`), plus the line index and `pin-hex`.
  `pin-open` and the label are about 40. The hash's gate checks 229 CAVP
  answers, the two worked examples round by round, the 72 derived words
  against `FIPS180:558-565`, `:586-593` and `:767-788`, and its five pins'
  digests, with mutants for one rotation amount (moved to another literal below 32, since one at 32 is refused at load, `docs/arcs/parts/crypto-primitives-K66.md:236`), one derived word and the
  padding's length field. The reader's gate has one mutant per parser, an
  edited pin that `pin-open` must refuse, and a carried digest one bit off.
  Each gate runs under `judge_build`. Both wait on E208, which is built, on E245, and on E247, minted from `crypto-primitives/K71`, whose
  arms at 32 every run of a `Bits 32` word needs. Width 32 is one entry in E245's admitted set, entering with this element as its consumer (`docs/arcs/parts/crypto-primitives-K66.md:195-196`, `:235`, `:441-442`). The entry is a kernel line inside the compiler's blob and this element's three modules sit outside it, so the entry lands with E247's arms in one BUILD RULE cycle, as K71's design took it (`docs/arcs/parts/crypto-primitives-K71.md:348`, `:406`). ⚑ *Said until 2026-10-14: "Neither waits on anything but E208, which is built. A veto of the FLAG at Q13 adds CI3."* ⚑ *Added by the DESIGN
  audit, 2026-10-14: the closure rows `docs/decisions/decision-pin-digest.md:228`
  owes. The front end resolves each module's closure with
  `chirality_blob_file`, as phase 38's C1 resolves the compiler's
  (`tools/test/keccak-p.sh:140`), and the judge reads the blob's `(end-module`
  keys, one per module (`bin/chirality-resolve.sh:255-258`). A key is a path,
  so a module with no `(module` header, `lib/module/resolve.chiral` among
  them, is still counted.
  X1: `evidence/sha256`'s closure holds no module outside itself and
  `prelude/`, so no crypto, compiler or parser module. X2:
  `evidence/pin-text`'s holds none outside itself and `prelude/`, so no hash.
  X3: `evidence/pin`'s holds no key under `crypto/`, which is what lets E205's
  and E206's judges import it under `records/author-calls.md:545`. Mutants:
  `(import "module/resolve")` added to `evidence/sha256`, red at X1 alone;
  `(import "crypto/chacha")` added to it, red at X1 and X3;
  `(import "evidence/sha256")` added to `evidence/pin-text`, red at X2 alone;
  `(import "crypto/keccak-p")` added to `evidence/pin`, red at X3 alone. Under
  answer (b) at `records/author-calls.md:734`, X1 admits the family's module if
  it has one, and the hash waits on `crypto-primitives/K66`.* ⚑ *2026-10-14, (b) taken: the family's operations module is `prelude/bits` (`docs/arcs/parts/crypto-primitives-K66.md:274-275`), under `prelude/`, so X1 and X2 admit it as written and no closure row or mutant changes.*
- **Cost a consumer pays:** reading and checking `KATSHAKE256` is 0.23 s and
  31,744 KB peak per run (§2), on `I64`. ⚑ *On `Bits 32` unmeasured until E247 is built. The proxy, masked `I64`, is 0.180 to 0.241 s and 31,744 KB (Q15).* The SPEC holds the round loop to arguments,
  since the product-per-round form peaks at 574,208 KB on that pin.
- **Roster:** the row stays `designed` until the DESIGN audit passes.
- **Related:** [[arcs/crypto-primitives-arc]], [[arcs/parts/crypto-primitives-K16]],
  [[definitions/testing-floors]], [[banks/verification]], [[records/author-calls]],
  [[records/findings]], [[decisions/decision-pin-digest]],
  [[decisions/decision-primitive-with-consumer]].

Every `E#` named here is minted. Consumers: E205, E206, E207 through their
ported judges; `enforcement/N39` for `crypto.sh` and `keccak-p.sh`;
`crypto-primitives/K19`, `K56`, `K57`, `K58`. A judge that reads a pin waits on
this element (`docs/elements/specs/E208-gate-judge-floor-adopted-native-SPEC.md:990-994`).
⚑ *Added by the DESIGN audit, 2026-10-14: E220, whose judge's row D and hex
reader wait on this element (§5 Q18).* ⚑ *2026-10-14, under Q13: each consumer waits through this element on E245 and on E247, which carries width 32, E205 step 1N among them.*

## 7. Design audit, 2026-10-14

`pipeline-audit` at DESIGN level, at `0d90e15`. **Verdict: BLOCKED.** Nothing
was minted. The status is `blocked` while `records/author-calls.md:734` is
`unreviewed`. ⚑ *`draft` since 2026-10-14, `:734` dissolved to (b).*

**What holds.**
- *Citations.* Every §2 row was opened. The counts were re-measured at
  `0d90e15`: 1534 `.meta` files, all 1534 with a `sha256:` line; 240 `^After `
  lines and 1667 lines in `KECCAKIV1600`; 2579 lines and 22 `Test Vector #`
  headers in `RFC8439`; 16 and 15 TurboSHAKE vectors in `RFC9861`; 2048 `Len`
  records in `KATSHAKE256`; no file in `lib/` naming SHA-256. RFC 8439's five
  rows sit at the lines §2 gives. The moved lines are FIXes below.
- *Phantom.* No bank row and no element builds a shared pin reader or a hash.
  The one native pin reading is E220's, private to its judge and checking no
  digest (§3, FIX), so the delta stands.
- *Shapes.* A, B and C differ in where the reader and the data sit. D is set
  aside on `docs/elements/specs/E208-gate-judge-floor-adopted-native-SPEC.md:135-138`.
- *Decisions.* Q1 rests on [[decisions/decision-pin-digest]] (`settled`).
  Q2 to Q4, Q11, Q14 and Q16 cite ruled rows or a settled decision. The
  deferrals name minted elements (E205, E220) or roster rows (`K19`, `N39`,
  `K56` to `K58`, `N54`), which `docs/definitions/working-discipline.md:76-84`
  admits.
- *Packet.* `UNASSIGNED` matches an arc with no block. The `pair` reason holds
  on `docs/decisions/decision-pin-digest.md:227`. Every `E#` it names is
  minted, and E208 is `built` (`docs/elements/ledger.md:479`).

**Q12, picked: the digest is carried in each judge.** Clause 3 at its words
names the `pv-fixed` argument *"filled with the artifact's real digest"*
(`docs/definitions/testing-floors.md:361-362`), and the decision asks for the
pick at those words (`docs/decisions/decision-pin-digest.md:170`). The carried
digest also binds a judge's line spans to the bytes they were read against.
Read from the `.meta`, a re-pin that moves lines passes the check. `pin-open`
keeps `(=> Str Str PinR)` and the catalog row stands. Prior art: GNU
`sha256sum` reads the recorded digests from a file at run time,
SHA256SUM:17 "-c, --check" and
SHA256SUM:18 "read checksums from the FILEs and check them",
which is the `.meta` form. The pick departs from it on the
clause and on the line binding, and a checksum file binds no line citation.

**Q13 tested: the claim fails, and the FLAG holds the mint.** §5 said either
answer to `:734` leaves the shape, the interface and the packet unchanged. The
shape holds, and so do the signatures `sha256 (-> Bytes Bytes)` and `pin-open
(=> Str Str PinR)`. The packet does not. Under (b) the catalog row's *"SHA-256
on I64 words masked to 32 bits"* changes. The ledger row's dependency gains
`crypto-primitives/K66`, rostered `open` since the design
(`docs/arcs/crypto-primitives-arc.md:1344`). §6's size and cost were measured
on `I64` alone. The types of `sha256-k`, `sha256-h0` and the FIPS 180-4 word
parser change with the word. A packet minted now would carry answer (a), and
that would decide `:734` inside the audit.

**Q17 tested: neither the mint nor the build needs `N54`.** A kept `Pin`
constructor closes one route past `pin-open`. Two stay open after `N54`: a
judge reading through `gj-read-path` and `pin-text`, and one building
`pv-fixed` directly (`lib/evidence/expect.chiral:25`). The decision's P4 is
that `pin-open` offers no unchecked read (`docs/decisions/decision-pin-digest.md:79`),
which holds today, and no packet claim rests on a kept constructor. The SPEC
states the three routes.

**The import rule's closure row.** The gate carried none for
`docs/decisions/decision-pin-digest.md:228`. §6 now carries X1 to X3, one per
module, on the `(end-module` keys of a resolved blob, with four mutants.

**E220's reader.** K24's reader replaces it: `pin-open` gives E220 its digest
row D, and `pin-line` and `pin-hex` replace `gsh-lines` and the `gsh-hex`
family. The step is E220's, named in its SPEC's residue
(`docs/elements/specs/E220-shamir-over-gf-256-held-SPEC.md:485`), and E220's
three formats join `evidence/pin-text` there (Q18).

**FIXes made here.**
- `or-fixed` moved: `lib/evidence/test-floor.chiral:242-260` to `:294-312`,
  and §3's quote from `:243-245` to `:296-297`.
- E208's SPEC moved: `:44-47` to `:53-56`, `:125-128` to `:183-186`, `:91-95`
  and `:92-95` to `:135-138`, `:450-460` to `:790-800`.
- K16's Shape A quote moved from `:144-146` to `:174-175`, in §2 and §5.
- Five agent-tier citations replaced with human-tier ones: CW13 by
  `docs/arcs/crypto-primitives-arc.md:1078`, `C7` by the cell at `:225`, CI3
  by `records/author-calls.md:668` and `crypto-primitives/K66`, `N54` by
  `docs/arcs/enforcement-arc.md:608`, and the hex home and the wait on this
  element by E208's SPEC at `:995-1002` and `:990-994`.
- §3 delta 1 names E220's judge-private reader.
- The formats: KECCAKIV1600's 200-byte input and output lines (`:59`, `:1666`,
  read by check 10(a)) and `SHA256EX`'s trace lines were missing. Eight
  formats, in the interface, the catalog row, the ledger row and §6's size.
- Q12 resolved, with Shape B's form, Q16 and the Q12 section brought to it.
- Q13 set NEEDS-AUTHOR on `:734`, and its section's last claim corrected.
- Q17's rationale names the three routes. Q18 added for E220.
- §6 gains the closure rows X1 to X3 and E220 as a consumer.
- Frontmatter: `status: blocked`, and `origin: pair` to match §6.

**FLAGs.**
- **F1, blocking.** `records/author-calls.md:734`, verbatim from §5: *"Does
  the `Bits n` family ruled at `records/author-calls.md:626` reach a test
  instrument in `lib/evidence/`? The design reads it as not, so the SHA-256
  that checks pins stays on `I64` words masked to 32 bits, as
  `lib/crypto/chacha.chiral:22-29` does. If it does reach it, the hash waits
  on CI3, and so does every native gate that reads a pin."* Since the call was
  opened, the family has a row, `crypto-primitives/K66`. Under (b) the packet
  changes as tested above.
- **F2, owed research, non-blocking.** Q10, and Q12's prior art beyond GNU's
  tools. How Wycheproof, CAVP, XKCP and Go's `go.sum` record and check the
  digests of their vector files is unpinned. It goes to a `research` row. The
  author has nothing to decide in it.

**For the SPEC.** `SHA256EX` is a transcription, and 108 of its 192 `t=` rows
carry five words where the table prints eight, since a page break puts F to H
elsewhere. Every row carries A and E, which fix the round's state. The trace
check reads those two, or the SPEC measures where the rest went.

**Needed and unrostered.** A check that a judge reading a pin under
`.planning/sources/` imports `evidence/pin`, with the hash's own judge exempt by
name. It closes Q17's second route, a ported judge that reads its pin through
`gj-read-path` with no digest, which is option N
(`docs/decisions/decision-pin-digest.md:63`). Its home would be `enforcement`,
beside `N54`.

**Owed outside this file.** The drift list in §5, and the citations into this
file that its revisits moved: `docs/arcs/crypto-primitives-arc.md:1078` and
`:225` cite `:99-101` for CW13, now `:104-106`;
`docs/decisions/decision-pin-digest.md:64` cites `:138-141`, now `:156-158`;
`:67` cites `:155-164`, now `:175-183`; `:105` cites `:234-235`, now
`:247-251`; `:107` cites `:186`, now `:206`; `:132` and `:262` cite `:194`, now
`:214`; `docs/elements/specs/E208-gate-judge-floor-adopted-native-SPEC.md:999`
cites `:138-146`, now `:155-165`. `enforcement/N54`'s consumers gain K24.

**Next step.** The author answers `records/author-calls.md:734`. Under (a) a
re-audit confirms §6 as written and mints. Under (b) a `revisit` of this design
moves the word to `Bits 32`, adds `K66` to the ledger row, and re-measures size
and cost, and then the re-audit runs. ⚑ *Spent 2026-10-14: `:734` took (b), and Q13 to Q15, the interface and §6 carry it, with E245 at width 32 and `crypto-primitives/K71` in the ledger row. The re-audit is next.*

## 8. Design re-audit, 2026-10-14

`pipeline-audit` at DESIGN level, at `c03bb42`, after `records/author-calls.md:734`
dissolved to (b) and the revisit that applied it (CP-46). **Verdict: PASS.**
This run mints nothing: the orchestrator runs `pack.py crypto-primitives/K24
--mint`. The status moves from `draft` to `audited`. No question here needs the
author.

**The charter.**

1. *Citation truth.* Every line CP-46 cites was opened: `docs/arcs/parts/crypto-primitives-K66.md:189-190`,
   `:195-196`, `:235` to `:240`, `:274-275` and `:441-442`;
   `docs/decisions/decision-instrument-word-width.md:38-40`, `:59-91`, `:95-98`,
   `:127-146` and `:246-248`; `records/author-calls.md:734`, `dissolved`. The
   lines under Q12, X1 to X3, Q17 and Q18 read as §7 found them
   (`docs/definitions/testing-floors.md:361-364`;
   `docs/decisions/decision-pin-digest.md:79`, `:167-170`, `:227-228`;
   `bin/chirality-resolve.sh:255-258`; `tools/test/keccak-p.sh:140`;
   `lib/evidence/expect.chiral:20-25`;
   `docs/elements/specs/E220-shamir-over-gf-256-held-SPEC.md:485`;
   `prog/gate-shamir.chiral:27`; `enforcement/N54` `open` at
   `docs/arcs/enforcement-arc.md:608`). Three were wrong and are fixed: the
   counts' `FIPS180:512-519` holds eight of the twelve, and the transcription
   prints each function's first count above it, at `:482`, `:487`, `:491` and
   `:494`; the last minted is E247 (`docs/elements/ledger.md:500`); and `K66`,
   cited `open` in Q13's third ground, is minted as E245 (`docs/arcs/crypto-primitives-arc.md:1344`).
2. *Phantom.* The word adds no delta. Width 32's admitted-set entry and its
   arms are E247's (`docs/arcs/parts/crypto-primitives-K71.md:348`), so this
   element builds nothing in the compiler's blob, and §6's size stays three
   modules in `lib/evidence/` and two gates.
3. *Shapes.* The word moves no shape.
4. *Decisions.* Q13 rests on a settled decision. Q14's roots on `I64` rest on
   E245 holding no multiplication (`docs/arcs/parts/crypto-primitives-K66.md:240`). Q15 is tested below.
5. *Packet.* The ledger row's dependency named `crypto-primitives/K71`, a
   roster row, and its element is E247. It reads `E208, E245, E247` now, each
   minted (`docs/elements/ledger.md:479`, `:498`, `:500`), and the catalog
   row's word clause names E247. `UNASSIGNED` matches the bundle. The `pair`
   reason does not touch the word.

**The word, across Q13 to Q15, the interface and §6.** It reads one way in each.
Every count is a literal below 32: 2, 13, 22, 6, 11 and 25 in the round, 7, 18
and 3, then 17, 19 and 10 in the schedule, as the pin prints them. A load enters
by `i64->bits` and `trunc`, and a store leaves by `zext` and `bits->i64`, in the
interface, Q14 and the catalog row. The roots stay on `I64` in Q14 and the
catalog row. The parsers carry their widths in the interface and the catalog
row: FIPS 180-4's and `SHA256EX`'s words at 32, KECCAKIV's lanes and `RC`
words at 64, `RhoOffset`'s counts on `I64`.

**What E247 gives, against what this interface asks.** Every piece is there.
- *Operations at 32.* `bxor`, `band`, `bnot`, `rotr`, `shr`, wrapping `add`,
  and `eq` for the trace check: each has its arm at 32
  (`docs/arcs/parts/crypto-primitives-K71.md:373-383`).
- *Entry.* `i64->bits` is admitted at 64 alone and `trunc` is `mov eax, eax`
  (`:347`, `:387`). That is the path the interface writes, so the hash needs no
  32-bit load from bytes, which E247 leaves to `K67` (`:347`).
- *Exit.* `zext` emits nothing (`:385`), and `bits->i64` is the view at 64.
- *Counts.* A literal count takes the imm8 form (`:380`, `:383`). No count is
  held in a register, so decision 8's register path and `enforcement/N32`
  never arise.
- *Slots.* `sha256-k`'s list, the round loop's arguments and every return move
  the word's 64 bits (`:347`), so R1's zero upper half survives each.
- *The extern refusal.* The three modules declare no `extern`, and the one
  crossing, `gj-read-path`, is typed in `Str` and bytes
  (`lib/evidence/gate-judge.chiral:87-95`). The hash's probe imports
  `evidence/sha256`, takes its inputs baked in and writes bytes. No crossing
  names `Bits 32`, so E247's refusal
  (`docs/arcs/parts/crypto-primitives-K71.md:347`) reaches none.
- *Build order.* E247 edits E245's admitted set once E245 has built it
  (`:348`), so E245, E247 and this element build in that order, which §6
  states.

What E247 defers, the reference interpreter's arms (decision 16) and a 32-bit
load from bytes (`K67`), this element does not use.

**The proxy.** Labelled in §2, Q15 and §6, each time as masked `I64`. No
decision reads it as a figure for `Bits 32`. Q15 said the proxy stood because
K71's masking arms below 64 were undesigned. E247's design holds them, and its
arms run neither measured form: bitwise at 64 unmasked, `add`, shifts and
rotates at the 32-bit operand size (`docs/arcs/parts/crypto-primitives-K71.md:290-296`). Q15 now says so. What
Q15 decides, the loop's words carried as arguments, carries to `Bits 32` by the
64-bit slots of `:347`, and Q15 now cites that in place of a planned width. The
SPEC measures the hash on `Bits 32` once E247 is built.

**The earlier picks stand.** Q12: `pin-open` keeps `(=> Str Str PinR)`, and the
word touches no signature. X1 to X3: `prelude/bits` sits under `prelude/`
(`docs/arcs/parts/crypto-primitives-K66.md:274-275`), so X1 and X2 admit it as written, and X3 reads keys under
`crypto/` alone. Q17: its three routes past `pin-open` carry no word. Q18:
E220's formats are byte lists, decimal lists and `{hh}` products, all `Bytes`
or `I64`.

**F2, the parser widths: tested, holds.** Each width is the one its consumer
compares at. The decision types an instrument's fixed-width words at their width
(`docs/decisions/decision-instrument-word-width.md:38-40`); E205's lanes are
`Bits 64` and enter by `i64->bits` (`docs/arcs/parts/crypto-primitives-K66.md:239`); the hash's words are
`Bits 32`. `evidence/pin-text` sits in `lib/evidence/`, inside the decision's
subject, so the edge it leaves open, modules outside `lib/crypto` and
`lib/evidence/`, is untouched. The interface now cites this. One consequence,
stated in §6: `pin-text` holds a parser at 32, so every judge that imports it
waits on E247, including one that reads only lanes at 64. Prior art types the
hash's words the same way:
HACLSPECSHA2:20 "| SHA2_224 | SHA2_256 -> 32"
and HACLINTTYPES:228 "type pub_uint32 = uint_t U32 PUB",
the form the decision reads for a public word.

**F3, citation drift: tested, real, and outside this file.** Every fix here
kept its line, so the file holds 559 lines before §8 as it did before this
run, and K71's citations into it at `:243` and `:396` resolve. Lines that
moved before this run are cited elsewhere at their old places (owed below).

**FIXes made here.** `FIPS180`'s count lines in the interface; E247 for
`crypto-primitives/K71` in §2's probe row, Q13, Q15, the word under (b), the
catalog row, the ledger row, §6's size and cost and the consumers' wait; Q15's
proxy reason and its slot grounding; the interface's E247 note for `evidence/sha256`
and its width note for `evidence/pin-text`; `K66` minted in Q13's third ground;
the last minted, E247 at `docs/elements/ledger.md:500`. Frontmatter:
`status: audited`.

**FLAGs.** None.

**Needed and unrostered.** Nothing new. §7's check that a judge reading a pin
under `.planning/sources/` imports `evidence/pin` stays unrostered.

**Owed outside this file.**
- `docs/arcs/parts/crypto-primitives-K56.md:137`, `:292`, `docs/arcs/parts/crypto-primitives-K57.md:163`,
  `:316` and `docs/arcs/parts/crypto-primitives-K59.md:282` cite Shape B here at `:177`, now
  `:155-171`, its call at `:197`; `docs/arcs/parts/crypto-primitives-K56.md:137`, `:292`, `docs/arcs/parts/crypto-primitives-K57.md:163`, `:316`
  and `docs/arcs/parts/crypto-primitives-K58.md:258`, `:537` cite Q9 at `:193`, now `:213`.
- `docs/arcs/parts/crypto-primitives-K19.md:73` cites `:101` for CW13, now
  `:104-106`, and `:191` for Q7, now `:211`.
- `docs/decisions/decision-pin-digest.md:222` cites Shape C at `:155-164`, now
  `:175-183`, beside §7's list for `:64` to `:262`, which still holds.
- `docs/elements/specs/E208-gate-judge-floor-adopted-native-SPEC.md:1000`
  cites Shape B at `:138-146`, now `:155-165`; §7 placed it at `:999`.
- `docs/arcs/parts/crypto-primitives-K66.md:235` says this design's SHA-256
  plans masked `I64`; under (b) it is a width-32 consumer through E247.
- E205's SPEC step 1N and `docs/elements/specs/E220-shamir-over-gf-256-held-SPEC.md:485`
  gain the wait through this element on E245 and E247 (CP-46's owed line).
- The arc's cell at `docs/arcs/crypto-primitives-arc.md:225` says origin `new`,
  where §6 mints a `pair` (§7).

**Next step.** Mint: `pack.py crypto-primitives/K24 --mint`. Then
`design-to-spec` on the new element, after E245 and E247 in build order.
