---
row: crypto-primitives/K24
arc: crypto-primitives
title: the vector tier: the published constants as declared data rather than 403 lines of shell, which is `.planning/CRYPTO-MODEL.md` `C7` ⚑ **RESCOPED 2026-09-30 onto rung 3 of requirement 3's ladder, and onto every rung's published numbers.** It declares the four XKCP intermediate-value files, `KECCAKIV200` to `KECCAKIV1600`, as data: round constants, ρ offsets and the 840 per-step state dumps. It also holds each rung's published numbers as declared rows, each carrying its `PIN:LINE`, so a gate cites a number from one place. XKCP publishes no such file at `b = 25`, `50` or `100`, FD-54 section 7 ⚑ **WIDENED 2026-10-03 against `records/author-calls.md:628` and `:118`.** Every constant `K2` computes at build is checked against its declared vector wherever one is published, so the derivation is the source and the vector its check, which holds under every option of `.planning/CRYPTO-OPTIMIZATION.md` Q1 at `:367-386`, unruled. **Saves** nothing at run time, and it is what lets a derived constant ship. **Costs** one comparison per constant at build. **Security condition:** a derived constant that disagrees with its vector fails the build. ⚑ **RESCOPED 2026-10-03 against `records/author-calls.md:621` and `:639`.** The declared vectors are the anchors': `KECCAKIV800` and `KECCAKIV1600`, 460 dumps, and each rung's numbers at `b = 800` and `1600`. `KECCAKIV200` and `KECCAKIV400` stay declared only if `T7` keeps their widths as instruments. The ladder cites no published vector for the permutation at 12 rounds or for the duplex, and both are owed here, pinned, before `K19` is gated. ⚑ **2026-10-03, against `records/author-calls.md:78`.** The declared vectors are `KECCAKIV1600` alone, 240 dumps, and each rung's numbers at `b = 1600`. `KECCAKIV800` is set aside with its width, and `KECCAKIV200` and `KECCAKIV400` were `records/author-calls.md:661`'s. ⚑ **2026-10-03, against `records/author-calls.md:661`.** The small members do not exist, and no row reads `KECCAKIV200`, `KECCAKIV400` or `KECCAKIV800`; the pins stay. The declared vectors are `KECCAKIV1600`'s 24 round constants, 25 ρ offsets and 240 dumps (checks 1, 4 and 5 of §The gate at Keccak-f[1600]), and the 12-round vectors check 10 names. A published vector for the duplex at 12 rounds stays owed here, pinned, before `K19` is gated. ⚑ **WIDENED 2026-10-04, CP-32.** The 403 lines of shell `C7` named are `tools/test/crypto.sh`, which gates the built pair on RFC 8439's vectors, and the row declared only Keccak's. RFC 8439's vectors for ChaCha20, Poly1305 and the AEAD are declared data here too, each carrying its `RFC8439:LINE`, for `K56`, `K57` and `K58`.
kind: tool
origin: new
req: 3
status: blocked
updated: 2026-10-04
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
| `ExProv`, the provenance sum; `pv-fixed (path Str) (digest Bytes)` is rank 2 | `lib/evidence/test-floor.chiral:51-56`, rank at `:75-79` | IMPLEMENTED | the test floor, E168 |
| `or-fixed`, which opens the path and compares the digest against the **whole file's bytes**: *"The digest IS the bytes and no hash is invented"*. Before that, *"a rank-2 anchor was a path plus an argument nothing consulted"* | `lib/evidence/test-floor.chiral:349-367` | IMPLEMENTED | `tools/test/samples/e168_rank_floor.prog` |
| the anchor admission test. Clause 3: the digest is carried in chirality source, and an anchor small enough to sit in the gate *"is its own digest"*. Clause 5: the anchor is *"small enough to review"* | `docs/definitions/testing-floors.md:353-371` | ruled | every `pv-fixed` anchor |
| a hash in `lib/` | `grep -rl sha256 lib/` returns 0 files. The only digest is FNV-1a-64 at `lib/protocol/apc.chiral:43` | **absent** | — |
| the pins: 1378 `.meta` files, each carrying a `sha256` and a line count. `xlat.sh verify` recomputes every one | `.planning/sources/`; `tools/xlat/xlat.sh:105-118` | built, shell tool | `ledger-lint` check AL, by hand |
| the pins this row names, all tracked: KECCAKIV1600 (1667 lines, 110,491 B, 240 `^After ` lines); RFC8439 (2579 lines, 88,847 B, 22 `Test Vector #` headers in Appendix A plus §2.1.1 to §2.8.2); RFC9861 (16 `TurboSHAKE128(M=` and 15 `TurboSHAKE256(M=` vectors from `:551`); KATSHAKE256 (2048 entries, 2,685,438 B); KEYAKLAKEKAT (36 lines, one vector) | `.planning/sources/*.meta`; `git ls-files` | pinned | below |
| **E205's gate reads its vectors from the pin and transcribes none**: *"Every published value is read from the tracked pin .planning/sources/KECCAKIV1600.txt after its sha256 is checked against the pin's .meta, so the gate transcribes no table either"* | `tools/test/keccak-p.sh:8-11`, P1 at `:122-131`, extraction by `sed` at `:137` | ENFORCED, phase 38 (`tools/test/run-tests.sh:395`) | the suite |
| **the widened clause is built for what is built so far**: `rho-off` and `rc-bit`, derived at build, checked against `KECCAKIV1600:30-54` (G1, G2) and `:3-26` (G3), with three mutants | `tools/test/keccak-p.sh:17-28` | ENFORCED, phase 38 | the suite |
| E205's audited SPEC plans to read check 1's 240 dumps and check 10(a)(b) from the same pin at step 4. It hands check 10(c), TurboSHAKE, and the four hash and XOF answer files to other homes, and leaves *"that routing ... owed to a revisit of the arc"* | `docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:196-205`, `:221-240`, `:293-297` | SPEC audited | — |
| E206's SPEC reads its checks 1 to 3 from `KATSHAKE256` (256 byte-aligned entries, and boundaries at `:3`, `:4291`, `:4323`, `:4355`) | `docs/elements/specs/E206-keccak-sponge-SPEC.md:77`, `:207-209` | SPEC `blocked` | — |
| E207's SPEC reads `left_encode` from `AUSP800185:458-469` | `docs/elements/specs/E207-domain-separator-SPEC.md:54-55`, `:65` | SPEC audited | — |
| **the built pair's only gate holds RFC 8439's numbers in bash**: `V232`, `V242`, `V252`, `V282CT`, `V282TAG`, `PT282` | `tools/test/crypto.sh:250-340`, 403 lines; phase 31 at `tools/test/run-tests.sh:367` | ENFORCED | the suite |
| those five transcriptions, compared with the pin 2026-10-04: all equal, byte for byte, the pin's rows at `RFC8439:577` (64 B), `:746` (114 B), `:973` (16 B), `:1325` (114 B) and `:1367` (16 B) | measured in this run | — | — |
| the duplex vector the arc says is owed: **already pinned**. *"KEYAKLAKEKAT is that vector, one input with no intermediate states"* | `records/findings.md:3461` (FD-86); `.planning/sources/KEYAKLAKEKAT.txt:20-35` | pinned | no gate. Keyak's standing waits on queue CW13, *"the author's word"* (`.planning/DISPATCH-QUEUE.md:618`) |
| the judge floor: a judge gets `gj-read-path`, an `openat` plus a 64K read loop. *"Constants under `ExProv` live in the judge source that compares against them, or in a `.chiral` data module beside it. A constant derived outside the compiler is plain bytes with a `pv-fixed` label (path and digest)"* | `docs/elements/specs/E208-gate-judge-floor-adopted-native-SPEC.md:44-47`, `:125-128` | SPEC `draft`, ledger `design` (`docs/elements/ledger.md:479`) | — |
| the shell gates port, `keccak-p.sh` and `crypto.sh` among them | `docs/elements/specs/E208-gate-judge-floor-adopted-native-SPEC.md:450-460`; `enforcement/N39`, `docs/arcs/enforcement-arc.md:593` | open | — |
| rulings: no new gate in shell (`records/author-calls.md:546`); a judge is raw `.chiral` plus `.port`, no `.prog` (`:698`); every comparator ports, and an outside derivation sits behind a constant file under an `ExProv` label (`:547`, read at `docs/arcs/parts/enforcement-N10.md:278`); who computes build-time constants is `:629`, `unreviewed` | `records/author-calls.md` | ruled / open | — |
| the file kinds: `.manifest` is *"pure data"* (`MAP.md:13`), 2 tracked files. A judge writes *"`.chiral`, `.port`, `.profile`, or plain bytes"* in phase 1 (`docs/elements/specs/E208-gate-judge-floor-adopted-native-SPEC.md:91-95`) | `MAP.md:7-13` | `.manifest` outside phase 1 | — |
| text parts a reader would compose: `hex-val` (`lib/protocol/json.chiral:149`), `str-split` (`lib/prelude/string.chiral:47`). A hex literal does not lex (`docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:67`) | — | IMPLEMENTED | — |

**The publication formats the gates must read**, each measured at its pin:
KECCAKIV1600 holds `RC[..][0][0] = <hex16>`, `RhoOffset[x][y] = n` and five
`<hex16>` lanes per line (`:3`, `:30`, `:70-75`). RFC8439 holds hexdump rows,
`  000  hh x16  ascii` (`:577`), and colon runs (`:973`). RFC9861 holds
backtick-quoted spaced hex across lines (`:584-592`). KATSHAKE256 holds
`Len =`, `Msg =` and `Squeezed =` (`:3-5`). KEYAKLAKEKAT holds C `\xNN` escapes
(`:23-31`). That is six formats.

**The sibling design.** `docs/arcs/parts/crypto-primitives-K16.md:85-87`:
*"`K24` (`:225`) owns the published numbers as declared data, and checks 4 and 5
read the 25 offsets and 24 constants it declares. This row transcribes no
vector."* Its Shape A labels values read from KECCAKIV1600 *"`pv-fixed` with the
pin's path and digest"* (`:144-146`).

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
   are shell that ports. No chirality code finds a line of a pin or parses any of
   its six formats into bytes or lanes. Each of E205's, E206's and E207's ported
   judges, `crypto.sh`'s port with `K56` to `K58`'s wider vectors, and `K19`'s
   gate would write this alone.
2. **Native authentication of a pin.** Under `pv-fixed` the digest has to be
   checked, since a digest nothing consults has lost *"the whole rank's meaning"*
   (`lib/evidence/test-floor.chiral:350-352`). Today the only native check
   compares whole bytes, and `lib/` holds no hash. Embedding the whole file as
   its digest means 53,683 to 2,685,438 bytes inside judge source, which fails
   clause 5 (`docs/definitions/testing-floors.md:368-370`). Phase 38's sha256
   check is shell. Once ported, a judge has no way to tell a pin someone edited
   from the published one.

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
  against the `.meta`'s digest; `pin-line`; one parser per format (lanes, `RC`
  and `RhoOffset`, hexdump rows, colon runs, backtick runs, `Len/Msg/Squeezed`,
  `\xNN`); and `pin-expect ID FROM TO FORMAT`, an `Expect` labelled
  `pv-fixed path digest`. A judge's expected value is then a span of a pin
  named by line, which is the cell's `PIN:LINE`. No vector is transcribed
  anywhere.
- **Costs:** one module of about 200 lines and its gate. The module waits on E208
  being built. It also needs a native answer to authentication, delta 2, which
  the tree does not give (§5 Q1).
- **Forbids:** any copy of a published number in gate source, `.chiral` or
  shell. That is the C7 defect (`.planning/CRYPTO-MODEL.md:494`) refused by form.

### Shape C: a `.chiral` data module of constants per primitive
- **Form:** a data tool extracts each pin's spans into literal defs, one row per
  vector carrying `PIN:LINE`, imported by the judge. This is E208's *"`.chiral`
  data module beside it"* (`:125-126`) and N10 Q7's constant file.
- **Costs:** 6,000 lanes for KECCAKIV1600 alone. A hex literal does not lex, so
  lanes go in as strings or nibble lists. Every number exists a second time, and
  the copy has to be kept in step with its pin by a check, which is itself a
  gate.
- **Forbids:** nothing, and it re-creates the transcription the row exists to end.
  Its one gain is that each anchor is small and is its own digest under clause 3.

### Shape D: `.manifest`
Outside phase 1 (`docs/elements/specs/E208-gate-judge-floor-adopted-native-SPEC.md:92-95`).
It holds pure data and no reader, so a judge would still need B's reader. It is
listed and set aside.

The tree does not settle among A, B and C. E208's SPEC admits both the in-source
constant and the `.chiral` data module (`:125-128`). Phase 38, the only
precedent, reads the pin directly.

## 5. The call

- **Chosen:** Shape B. The tree's only precedent declares data as the pin read in
  place (`tools/test/keccak-p.sh:8-11`). K16's design already labels such values
  `pv-fixed` with path and digest (`docs/arcs/parts/crypto-primitives-K16.md:144-146`).
  One reader serves five judges and six formats. C copies the very numbers the
  row exists to stop copying.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | How a native judge authenticates a pin of 36 to 8193 lines with no hash in `lib/` | **NEEDS-AUTHOR** | verbatim below |
| 2 | One shared tier, or vectors in each element's gate | RESOLVED: the data stays in its pin, the selection of spans in each gate, the reader shared | Shape B. Phase 38 reads its pin in place (`tools/test/keccak-p.sh:8-11`) |
| 3 | Whether a gate may read the agent tier's `.planning/sources/` | RESOLVED: yes | phase 38 does (`tools/test/keccak-p.sh:48-49`), and `.planning/` is tracked (`CLAUDE.md`, [[decisions/decision-ai-tier]]) |
| 4 | The file kind of the reader | RESOLVED: raw `.chiral`, crossings from `lib/ports/file.port` | `records/author-calls.md:698` |
| 5 | Checking E205's build-time constants against their vectors | DEFERRED(E205) | built for `rho-off` and `rc-bit` (phase 38). Later constants land with E205's steps. Its port is `enforcement/N39` |
| 6 | Who computes build-time constants | DEFERRED(`records/author-calls.md:629`) | not answered here. Under every option the vector is the check, and B reads it the same way |
| 7 | The 12-round duplex vector | DEFERRED(`crypto-primitives/K19`; queue CW13) | pinned at FD-86 (`records/findings.md:3461`), so nothing is owed here. `K19`'s gate reads it through B's `\xNN` parser |
| 8 | Who runs check 10(c), TurboSHAKE | DEFERRED(revisit of the arc) | E205's SPEC routes it out (`:293-297`). B only reads it |
| 9 | RFC 8439's vectors for `K56` to `K58` | DEFERRED(`enforcement/N39`; `K56`, `K57`, `K58`) | the port of `crypto.sh` reads `RFC8439` through B. Which further vectors each row adds is that row's design |
| 10 | How Wycheproof, CAVP and XKCP authenticate their vector files | owed research, unpinned | §2's prior art |

**NEEDS-AUTHOR, Q1, verbatim:**

> **How does a native test judge confirm that a pinned publication it reads is the
> one that was pinned, when chirality has no hash?** Every crypto gate reads its
> known answers straight from a tracked pin in `.planning/sources/`. Today the
> shell gate checks the pin's sha256 first (`tools/test/keccak-p.sh:122-131`), and
> that check ports with the gate. `lib/` holds no hash (0 files), and the floor's
> one native check compares the file's whole bytes
> (`lib/evidence/test-floor.chiral:358-367`), which for a 110 KB to 2.7 MB pin
> fails "small enough to review" (`docs/definitions/testing-floors.md:368-370`).
> Options: **(a)** a SHA-256 written in chirality as a test-tier instrument in
> `lib/evidence/`, checking every pin's `.meta` digest. It is a second hash
> beside the stack's one permutation (`records/author-calls.md:639`) and needs
> FIPS 180-4 vectors, which are unpinned. **(b)** pins hashed with the tree's
> own SHAKE256 (E206) once it lands, with each `.meta` gaining a SHAKE256
> digest. E205's and E206's own judges cannot use it, since a judge never
> imports what it judges (`docs/arcs/parts/enforcement-N10.md:222`), so those
> two need (a) or (c). **(c)** the whole pin is the anchor, compared byte for
> byte against a copy, which keeps the floor as it is and breaks clause 5.
> **(d)** a judge reads only the lines it cites and carries those lines as its
> own digest. That is a transcription, which is Shape C. **Recommended: (a).**
> It is the only option that keeps every pin at rank 2 for every judge, E205's
> and E206's included, and it checks numbers rather than carrying the stack's
> crypto. FIPS 180-4's vectors would be pinned before it is gated.

One question needs the author, so `status: blocked`. It earns a row in
[[records/author-calls]], which this run does not write (write surface).

**Drift reported, not written here.**
- `docs/arcs/crypto-primitives-arc.md:1078` and this row's cell say a duplex
  vector is owed pinned. It is pinned: FD-86, `records/findings.md:3461`.
- The header of `tools/test/crypto.sh:6-9` says *"NOT YET REGISTERED"*, while
  `tools/test/run-tests.sh:367` registers it as phase 31.
- `records/author-calls.md:629` calls the vectors that check derived constants
  `K24`'s. Per §3 they are read by E205's gate, and `K24` supplies the reader.

## 6. The mint packet

- **Elements:** one. The reader and its authentication constrain each other: the
  reader returns nothing until the pin is authenticated. If Q1 lands on (a), the
  SHA-256 sits in the same element, since its only consumer is the reader. If a
  stack use for it appears, it splits at the SPEC.
- **Band:** `UNASSIGNED`. The arc holds no block, so the element takes the next free
  number tree-wide at mint (E218 is the last minted, `docs/elements/ledger.md:489`).
- **Catalog row:**
  `| E<NN> | **The pin reader: a crypto gate's known answer is a span of its pinned publication, read by pin and line, authenticated against the pin's digest, and transcribed nowhere.** pin-open reads .planning/sources/<ID>.txt and refuses a pin whose digest differs from its .meta; pin-line and six format parsers (KECCAKIV lanes and RC/RhoOffset lines, RFC hexdump rows, colon runs, RFC 9861 backtick runs, KAT Len/Msg/Squeezed, C \xNN escapes) return bytes or lanes; pin-expect builds an Expect labelled pv-fixed with path and digest. It imports no crypto module, so every crypto judge may import it | tool | OURS | Not built | XKCP KeccakF-1600-IntermediateValues; RFC 8439 §2 and Appendix A; RFC 9861 §5; Keccak team ShortMsgKAT; testing-floors.md rank 2 and the anchor admission test | SH |`
- **Ledger row:**
  `| E<NN> | pin | design | the pin reader: a known answer read from its pin by ID and line, authenticated, six format parsers, pv-fixed expectations, no transcription | E208 | SH |`
- **Size:** 2 to 3 new files. The module is about 200 lines: the six parsers at
  15 to 30 lines each, on the size of `hex-val` (`lib/protocol/json.chiral:149`)
  and phase 38's two-line extraction (`tools/test/keccak-p.sh:137`), plus the
  open, the line index and the label. A SHA-256 adds about 120 if Q1 is (a). Its
  native gate is about 150 lines and 6 mutants: one per parser, plus an edited
  pin that must be refused. It waits on E208 built and on Q1.
- **Roster:** the row stays `designed` until Q1 is answered and the design audit
  passes.
- **Related:** [[arcs/crypto-primitives-arc]], [[arcs/parts/crypto-primitives-K16]],
  [[definitions/testing-floors]], [[banks/verification]], [[records/author-calls]],
  [[records/findings]].

Every `E#` named here is minted. Consumers: E205, E206, E207 through their
ported judges; `enforcement/N39` for `crypto.sh`; `crypto-primitives/K19`, `K56`,
`K57`, `K58`.
