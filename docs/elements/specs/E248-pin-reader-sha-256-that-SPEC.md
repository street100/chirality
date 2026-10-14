---
element: E248
slug: pin-reader-sha-256-that
title: "**The pin reader and the SHA-256 that checks it: a crypto gate's known answer is a span of its pinned publication, read by path and line …"
design: arcs/parts/crypto-primitives-K24.md
status: draft
updated: 2026-10-14
---

# E248 SPEC: **The pin reader and the SHA-256 that checks it: a crypto gate's known answer is a span of its pinned publication, read by path and line …

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/crypto-primitives-K24.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Measured 2026-10-14 at `743e6e3`. Design lines are cited as `K24.md:N`.

## 1. Deliverable

- **After this runs:** a native judge reads a published value as a line span
  of its pin through `pin-open PATH DIGEST`, which hands back the pin only when
  this tree's own SHA-256 of the file's bytes equals the 32 bytes the judge
  carries, and refuses it by name otherwise. The SHA-256 on `Bits 32` words
  reproduces NIST's 229 CAVP answers, both FIPS 180-4 worked traces round by
  round, its 72 derived words against `FIPS180`, and the `.meta` digest of
  each pin it reads. Phase 50 shows each row and each mutant red.
- **Chosen shape:** Shape B, three raw `.chiral` modules in `lib/evidence/`
  (`K24.md:197-201`, the interface at `:232-263`): `evidence/sha256`,
  `evidence/pin-text` (no hash), `evidence/pin` (both). The digest is carried
  in each judge as `pin-open`'s second argument (Q12, `K24.md:288-298`). The
  words are `Bits 32` (Q13, `K24.md:334-340`), every count a literal below 32,
  a load `i64->bits` then `trunc`, a store `zext` then `bits->i64`, the roots of
  the derivation on `I64` (Q14, `K24.md:218`).
- **Non-goals:** no consumer's gate is ported here. E205 step 1N, E220's
  digest row, E244's pin rows and E246's vector rows each port in their own
  element (§5). No `.meta` is read at run time (`K24.md:295-296`). No kept
  constructor for `Pin` (Q17, `enforcement/N54`). No format a consumer's pin
  alone needs (E220's three, `K24.md:222`). No stack use of the hash
  (`K24.md:374-376`).

## 2. What the code forces

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `lib/evidence/` names | three new modules, every name prefixed `pin-` or `sha256` | `grep` for `(def pin-` and `(def sha256` over `lib/` and `prog/` returns nothing; `lib/evidence/` holds eight modules and none of the three | agrees |
| `lib/prelude/bits.chiral` | E245's operations module under `prelude/` (`K24.md:243`, `:414`) | absent today. E245's SPEC creates it (`docs/elements/specs/E245-spelled-width-family-bits-n-SPEC.md:57`) | constrains: steps 2 and 3 wait on it |
| E245's steps | the operations and conversions at `Bits n` | step 2 the type former and admitted set, step 3 the operations and count rule, step 4 the conversions (`E245 SPEC:266`, `:304`, `:350`). The audit passes 1, 2 and 4 and holds step 3 BLOCKED on `records/author-calls.md:737` (`E245 SPEC:531-535`) | constrains: the hash waits on step 3 |
| `records/author-calls.md:737` | the operation names `bxor`, `band`, `rotr`, `shr`, `add` (`K24.md:335-336`) | `unreviewed`: (a) the six names shared with the `I64` externs at `lib/prelude/prelude.chiral:67-72`, dispatched on the first operand, with an annotation price on a `let`, `case` or constructor first operand; (b) distinct names for the `Bits` forms | constrains: the hash's spelling follows the ruling; under (a) each word passed through a `let` gets its annotation |
| E247's steps | width 32's admitted entry and arms (`K24.md:338-339`) | step 1 the width below the kernel, step 2 the `Op` constructor and the arms at 64, step 3 width 32's entry and the conversions, steps 2 and 3 each waiting on `:737` (`docs/elements/specs/E247-bits-n-familys-lowering-width-SPEC.md:123`, `:142`, `:186`) | constrains: `Bits 64` parsers wait on E247 step 2, every `Bits 32` term on step 3 |
| the count rule | every count a literal below 32 (`K24.md:243`) | a count is a closed pure `I64` term mentioning no variable the def binds (`docs/arcs/parts/crypto-primitives-K66.md:236`) | agrees. A `rotr` helper taking `n` is refused, so each of the twelve counts is written at its call site |
| entry and exit | `i64->bits` plus `trunc`, `zext` plus `bits->i64` | the views are admitted at 64 alone and a narrower word is reached only through `trunc` (`E245 SPEC:161`, C8) | agrees |
| `gj-read-path` | the one crossing (`K24.md:238-239`) | `(=> Str GjReadR)`, arms `gj-read-ok (b Bytes)` and `gj-read-err (path Str) (errno I64)` (`lib/evidence/gate-judge.chiral:42-44`, `:87-95`) | agrees: `pin-unread` carries the path and the errno |
| `pv-fixed` | the label `pin-prov` builds | `(pv-fixed (path Str) (digest Bytes))`, rank 2 (`lib/evidence/expect.chiral:25`, `:48`) | agrees |
| `sha256` as the interface's only digest entry | `sha256 (-> Bytes Bytes)`, `sha256-k`, `sha256-h0` (`K24.md:243`) | the gate checks the worked examples round by round (`K24.md:389-391`), and a digest exposes no round. The probe that the design measured builds one 8-word product per block and none per round (the gitignored `.scratch/k24-revisit-2/lit.chiral:103-119`), which Q15 requires | constrains: the block step is a top-level def taking a round count, `sha256-block (-> H8 Bytes I64 I64 H8)` (state, padded bytes, offset, rounds), so `sha256` calls it at 64 and the trace probe at each `t`. The loop's words stay arguments and the product is built once per call |
| `SHA256EX`'s rows | the trace rows carry the state | 192 `t=` rows, three blocks of 64 (`SHA256EX:36-100`, `:198-412`); 84 carry eight words and 108 carry five, A to E (`:50` is one), measured | constrains: the `t=` parser returns A to E and F to H when present; the trace rows compare A and E, which fix every round's state. The final `H[i] = a + b = c` lines (`:101`, `:413`) are a third line kind of the same parser |
| `KATSHA256MC` | 100 checkpoints (`K24.md:52`) | the chaining procedure is `SHAVS:306-319`, three digests per message, 1000 per checkpoint, 100,000 hashes of 96 bytes. The masked-`I64` proxy run of it reproduces COUNT 0 and COUNT 99 (`KATSHA256MC:11`, `:308`) in 0.989 to 1.048 s and 289,024 KB peak over three runs | constrains: the MC row is the gate's heaviest; its deadline is written at 60 s, as `tools/test/samples/e208_floor_judge.chiral:89`'s is. The proxy is masked `I64` and the `Bits 32` cost is measured at step 3 |
| CAVP `Len = 0` | each record a message | `Len = 0` carries `Msg = 00` (`KATSHA256S:7-9`, `KATSHAKE256:3-4`), and `KATSHAKE256` holds bit lengths with a remainder mod 8 | constrains: the record parser yields `Len` in bits and the message cut to `Len / 8` bytes, and a consumer skips a record whose `Len` leaves a remainder mod 8 |
| the closure rows | X1 to X3 read `(end-module` keys through `chirality_blob_file` (`K24.md:397-412`) | the resolver writes one `(end-module "<key>")` per module (`bin/chirality-resolve.sh:255-258`); `prelude/prelude` imports nothing, `prelude/list` and `prelude/string` import `prelude/ord`, `ports/ports` imports ten `ports/` modules, and no module under `evidence/gate-judge`'s closure imports `crypto/` | agrees |
| the compiler's closure | the three modules sit outside the blob (`K24.md:396`) | phase 38's C1 counts `(module crypto/` in the compiler's blob (`tools/test/keccak-p.sh:139-141`); `docs/decisions/decision-pin-digest.md:228` finds no compiler module importing `lib/evidence/` | constrains: row C0 counts the three keys there and expects 0, so no generations are owed |
| mutants | `JB_LIB` and one `edit` (`tools/test/gate-judge.sh:45-54`, `:96`) | `judge_blob` resolves through `${JB_LIB:-$JB_REPO/lib}` (`tools/test/judge.sh:37`), and the resolve cache is per shell, stale once a tree is mutated mid-process (`bin/chirality-resolve.sh:80-82`, `:110`) | constrains: every mutant resolve runs with `CHIRALITY_NO_CACHE=1` |
| the probe's inputs | baked in by the front end (`K24.md:261-263`) | a child gets no argv and an already-read stdin (`tools/test/samples/e208_floor_judge.chiral:34-38`, `:92`) | agrees: each probe source carries its pin paths as `Str` defs the front end writes |
| phase | first free after 48 | 46 is the last registered (`tools/test/run-tests.sh:401`), 47 is E245's (`E245 SPEC:26`), 48 E244's (`docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:80`), 49 E247's (`E247 SPEC:22`) | phase 50 |

- **Constraints carried into §3:** `pin-text`'s byte and integer parsers need
  no `Bits` and build first; its word parsers come after E247 step 3; the
  block step takes a round count; the `t=` parser returns A and E always; the
  record parser cuts by `Len`; C0 joins X1 to X3; mutants resolve with
  `CHIRALITY_NO_CACHE=1`; the hash's spelling follows `:737`.
- **Refusals:** none.

**The three routes past `pin-open`** (Q17, `K24.md:221`), stated as the audit
asks: a judge can build `pin` over bytes it never checked until `N54`; it can
read a pin through `gj-read-path` and parse it with `pin-text`, which the
hash's own judge does by design; it can build `pv-fixed` directly
(`lib/evidence/expect.chiral:25`). P4 holds without closing any: `pin-open`
has no unchecked read path (`docs/decisions/decision-pin-digest.md:79`).

## 3. Change plan (ordered, commit-sized)

All three modules sit outside the compiler's blob. Each step compiles them with
the promoted `bin/chirality-bin` and promotes nothing, and C0 shows the blob
untouched, so the generations of
`docs/definitions/working-discipline.md:22-33` are owed by no step. A step that
finds C0 above 0 stops and runs the build rule.

### Step 1: `evidence/pin-text`, its line index, `pin-hex` and the byte and integer parsers. Waits on nothing (E208 is built)
- **Target:** new `lib/evidence/pin-text.chiral`, importing `prelude/prelude`,
  `prelude/list`, `prelude/string`. New `tools/test/pin.sh` (front end),
  `prog/gate-pin.chiral` (judge, entry `gate-pin-main`),
  `tools/test/samples/e248_text_probe.chiral`. `tools/test/run-tests.sh`:
  `run_phase 50 "the pin reader and its SHA-256 (E248)" pin.sh`, placed after
  the highest phase line present.
- **Change:** `PinLines`, the lines of a byte string split at LF with one
  trailing CR stripped from each; `pin-lines (-> Bytes PinLines)`,
  `pin-line (-> PinLines I64 Str)` one-based, `pin-span (-> PinLines I64 I64
  (List Str))` inclusive, `pin-count`. `PinHexR` with `pin-hex-ok (b Bytes)`
  and `pin-hex-bad (why Str)`; `pin-hex (-> Str PinHexR)` refuses an odd
  length or a non-hex digit and reads either case. Six of the eight parsers, KECCAKIV's in part,
  each over a span: KECCAKIV's `RhoOffset[x][y] = n` lines to `I64` and its
  200-byte state lines to `Bytes` (`KECCAKIV1600:30`, `:59`, `:1666`); RFC
  hexdump rows (`RFC8439:577`); colon runs (`:973`); RFC 9861 backtick runs
  across lines (`RFC9861:584-592`); `Len`/`Msg` records with the answer field
  named, `MD` or `Squeezed` (`KATSHA256S:7-9`, `KATSHAKE256:3-5`), cut by
  `Len`; C `\xNN` escapes (`KEYAKLAKEKAT:23-31`). Each refusal is a named arm.
- **Gate rows (judge `gate-pin`, probe imports `evidence/pin-text` and
  `evidence/gate-judge`):** T1 `pin-count` over each of the ten pins named at
  `K24.md:52-54` equals the LF count the judge takes from the bytes itself;
  T2 no line of `KATSHA256S` ends in CR; T3 `pin-hex` refuses `"abc"` and
  `"0g"` and reads `"0A"` as one byte 10; T4 to T9 one per parser, the render
  law, T4 KECCAKIV, T5 hexdump, T6 colon, T7 backtick, T8 records, T9 escapes: the probe's bytes printed as lowercase hex equal the cited span with
  its separators removed by the judge's own normalizer, under `pv-meaning`,
  and the count of items equals the span's (`RhoOffset` 25, `KATSHA256S` 65
  records, `KATSHA256L` 64, `KATSHAKE256` 2048).
- **Mutants:** M-CR (strip removed), red T2 and T8; M-HEX (`a` to `f` read as
  `0` to `5`), red T3 to T9; one per parser, each an off-by-one in its
  separator skip, red at its own row alone.
- **Size:** M, about 150 lines in the module, 250 in the judge, 60 in the
  front end.

### Step 2: `pin-text`'s word parsers. Waits on E245 steps 2 and 4 and E247 steps 2 and 3, so on `records/author-calls.md:737`
- **Target:** `lib/evidence/pin-text.chiral` gains `(import "prelude/bits")`;
  the probe and judge of step 1.
- **Change:** the word parsers: the rest of KECCAKIV's, its five-lane lines and
  `RC[..][0][0] = <hex16>` lines to `Bits 64` (`KECCAKIV1600:3`, `:70-75`);
  FIPS 180-4's spaced hex words and `H = ` lines to `Bits 32`
  (`FIPS180:558-565`, `:586-593`, `:767-788`); `SHA256EX`'s `H[i] = `,
  `W[i] = `, `H[i] = a + b = c` and `t=` rows to `Bits 32`, a `t=` row as A to
  E with F to H when printed (`SHA256EX:9`, `:19`, `:36`, `:50`, `:101`). Each
  word's digits are read on `I64` and enter by `i64->bits`, and a 32-bit word
  then by `trunc`. The probe prints a word by `zext` (at 32) and `bits->i64`.
- **Gate rows:** T10 to T12, the render law per parser, with counts: 24 `RC`
  words, 64 `K` words across the two runs, 8 `H` words, 192 `t=` rows of
  which 84 carry eight words and 108 five.
- **Mutants:** M-W64 (a lane's low 32 bits dropped), red T10; M-W32 (`trunc`
  replaced by a view and mask that keeps bit 32 of a 9-digit token), red T11;
  M-TROW (F to H read as zero on a five-word row), red T12.
- **Size:** S, about 70 module lines and 80 judge lines.

### Step 3: `evidence/sha256` and its gate. Waits on step 2, on E245 step 3 (BLOCKED on `:737`) and on E247 step 3
- **Target:** new `lib/evidence/sha256.chiral`, importing `prelude/prelude`,
  `prelude/list`, `prelude/bits`. New `prog/gate-sha256.chiral` (entry
  `gate-sha256-main`, importing `evidence/pin-text`, `evidence/gate-judge`,
  `evidence/expect`, never `evidence/pin` or `evidence/sha256`,
  `records/author-calls.md:545`), `tools/test/samples/e248_sha256_probe.chiral`
  (imports `evidence/sha256`, `evidence/pin-text`, `evidence/gate-judge`).
  `tools/test/pin.sh` builds both judges.
- **Change:** the 64 primes and the fractional parts of their square and cube
  roots on `I64`, the high word by `mulhu` as in the probe
  (`.scratch/k24-revisit-2/lit.chiral:16-54`), each word entering by
  `i64->bits` and `trunc` into `sha256-k` and `sha256-h0`. Σ0, Σ1, σ0 and σ1
  with `rotr` and `shr` at the literals 2, 13, 22; 6, 11, 25; 7, 18, `shr` 3;
  17, 19, `shr` 10 (`FIPS180:482-519`); Ch and Maj with `band`, `bxor`,
  `bnot`; wrapping `add`, no mask. The load builds each word on `I64` from four
  `bget` bytes. `sha256-block` runs a given number of rounds over one 64-byte
  block, its eight working words and sixteen schedule words carried as
  arguments, and builds the 8-word product once. Padding: `0x80`, zeros to
  56 mod 64, the bit length as eight big-endian bytes. `sha256 (-> Bytes
  Bytes)` stores the eight words big-endian by `zext` and `bits->i64`.
- **Gate rows:** H1 the 65 `KATSHA256S` answers; H2 the 64 `KATSHA256L`
  answers; H3 the 100 `KATSHA256MC` checkpoints by `SHAVS:306-319`, deadline
  60 s; H4 the `abc` trace, each round's A and E and the four `H[i]` sums
  against `SHA256EX:36-101`; H5 the two-block trace against `:198-413`, its
  `W[i]` lines included; H6 the 64 derived `K` words against
  `FIPS180:558-565` and `:586-593`, which list rows odd then even; H7 the 8
  derived `H` words against `:767-788`; H8 each of the five pins'
  (`KATSHA256S`, `L`, `MC`, `SHA256EX`, `FIPS180`) digest from the probe equals
  the digest the judge carries, copied from its `.meta`; H9 the counts, 229
  answers read and 192 trace rows read. Every expected value comes from a
  `pin-text` parse under `pv-fixed` with the carried digest. `SHAVS` is cited
  for the procedure and no value is read from it.
- **Measured here:** the cost over `KATSHAKE256` and over H3 on `Bits 32`,
  three runs each, peak by `getrusage`, beside the proxy (Q15, `K24.md:219`,
  and §2's MC row). A peak above 600,000 KB on either is reported before the
  step lands.
- **Mutants:** M-ROT (`13` in Σ0 moved to `12`), red H1 to H5 and H8; M-K
  (the cube-root step for one prime, `K[5]` off), red H6, H1 to H5, H8; M-H0
  (one square-root word off), red H7 and H1 to H5, H8; M-LEN (the length
  field written in bytes for bits), red H1 to H3 and H8 except H1's `Len = 0`
  record, which stays green; M-NOADD (the final `hadd` dropped), red H1 to H5.
- **Size:** M, about 110 module lines (`K24.md:384-385`), 300 judge lines.

### Step 4: `evidence/pin`, `pin-open` and the closure rows. Waits on step 3
- **Target:** new `lib/evidence/pin.chiral`, importing `evidence/gate-judge`,
  `evidence/expect`, `evidence/sha256`, `evidence/pin-text`. New
  `tools/test/samples/e248_pin_probe.chiral`; rows in `prog/gate-pin.chiral`.
- **Change:** `Pin` with path, digest and `PinLines`; `PinR` with `pin-ok`,
  `pin-unread (path Str) (errno I64)`, `pin-bad-digest (got Str)`, `pin-differs
  (carried Bytes) (computed Bytes)`. `pin-open (=> Str Str PinR)` reads through
  `gj-read-path`, decodes the carried text with `pin-hex`, refuses anything but
  32 bytes, hashes the bytes and compares all 32. `pin-prov (-> Pin ExProv)` is
  `pv-fixed` with the path and digest; `pin-expect` builds an `Expect` under
  it; `pin-refusal-show`.
- **Gate rows:** P1 `pin-open` on `KECCAKIV1600` with its carried digest is
  `pin-ok`, and `pin-line` 3 of the result equals step 1's read of the same
  line; P2 a path that does not exist is `pin-unread` with errno `-2`; P3 a
  63-character digest is `pin-bad-digest`; P4 the carried digest one bit off
  is `pin-differs`; P5 a scratch copy of `KECCAKIV1600` with one byte changed,
  under the true digest, is `pin-differs`; P6 `prov-rank` of `pin-prov` is 2,
  its path and digest those handed in. C0 the compiler's closure blob holds
  none of the three keys. X1 `evidence/sha256`'s closure keys are itself and
  `prelude/` alone; X2 `evidence/pin-text`'s likewise; X3 `evidence/pin`'s
  hold no key under `crypto/` (`K24.md:404-408`).
- **Mutants:** M-CMP (`pin-open` compares the first byte only), red P4 and
  P5; M-SKIP (`pin-open` returns `pin-ok` before comparing), red P4 and P5;
  the four closure mutants of `K24.md:409-412`: `(import "module/resolve")` in
  `evidence/sha256`, red X1 alone; `(import "crypto/chacha")` in it, red X1
  and X3; `(import "evidence/sha256")` in `evidence/pin-text`, red X2 alone;
  `(import "crypto/keccak-p")` in `evidence/pin`, red X3 alone.
- **Size:** S, about 40 module lines and 120 judge lines.

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]]: build-new, test, promote, generations from the same
> blob until two consecutive agree, a non-empty check before every `cmp`, a stop
> at `C4`. A comment-only edit counts.

## 4. Conformance gate

The gate is native in E205's form (`docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:135`):
the front end `tools/test/pin.sh` builds and never judges. It builds each
probe with `$CC` through `chirality_blob_file` (`tools/test/gate-judge.sh:56-62`),
each mutant as that probe over a scratch `lib/` with one `edit` under `JB_LIB`
and `CHIRALITY_NO_CACHE=1`, the closure blobs for C0 and X1 to X3, and the two
judges with `judge_build` (`tools/test/judge.sh:41-48`), run last with their
inputs as `<key> <path>` lines on stdin. It holds no `timeout`, no `2>file` and
no `sha256sum`. Each judge is a raw entry module with no `extern` and no
`porttype` (`records/author-calls.md:698`); each child runs through `gj-run`
under a written `Deadline`; rows are `gj-row` or `ex-has`; each ends in
`gj-tally`. A digest a judge carries is copied from the pin's `.meta` line,
which GNU `sha256sum` wrote (`tools/xlat/xlat.sh:97`). A digest copied from this
hash's output would give the check nothing to disagree with
(`docs/decisions/decision-pin-digest.md:80`).

- **Baseline:** no phase 50; `lib/` holds no hash and no pin reader.
- **Expected:** phase 50 green: T1 to T12, H1 to H9, P1 to P6, C0, X1 to X3,
  and every mutant red at the rows each step names and green elsewhere.
- **Named phase:** 50, `the pin reader and its SHA-256 (E248)`, front end
  `pin.sh`, judges `gate-pin` and `gate-sha256`.
- **Mutant:** each step's set above. The ones that carry the element: M-ROT,
  a wrong hash that reddens every digest row; M-SKIP, a `pin-open` that
  accepts an edited pin, red at P5; the four closure mutants.
- **Done when:** `tools/test/run-tests.sh` prints phase 50 green with every
  named row passing and every mutant red where named.

## 5. Residue and links

- **Prior art.** The vectors and the MC procedure are FD-105's
  (`records/findings.md:3815`), all six pins tracked. On the word,
  HACLSPECSHA2:20 "| SHA2_224 | SHA2_256 -> 32" and HACLINTTYPES:228
  "type pub_uint32 = uint_t U32 PUB" type a public word at its width, as
  this element does (`K24.md:661-663`). HACL*'s spec takes its round
  constants from a constants module, HACLSPECSHA2:145 "| SHA2_256 ->
  C.k224_256", which is a table; this element derives them and checks the
  table. On the names `:737` rules, FD-135 (`records/findings.md:4431`). How
  Wycheproof, CAVP and XKCP authenticate their vector files stays owed
  research (`K24.md:214`, F2 at `:530-533`); nothing here leans on it.
- **Deliberately unbuilt:** E220's three formats (`0x..,` byte lists, decimal
  lists, `{hh}` products), with E220's swap; the check that a judge reading a
  pin under `.planning/sources/` imports `evidence/pin`, needed and unrostered
  (`K24.md:540-545`), its home `enforcement` beside `N54`; a kept `Pin`
  constructor, `enforcement/N54`; the reference interpreter's `Bits` arms and
  a 32-bit load from bytes, which E247 defers and this element does not use
  (`K24.md:632-633`).
- **Consumers, each waiting on step 4 and through it on step 2's width 32:**
  E205 step 1N, P1 through `pin-open` (`docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:160-161`);
  E220's digest row and its reader swap (`docs/elements/specs/E220-shamir-over-gf-256-held-SPEC.md:247`, `:613`);
  E244's pin rows (`docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:67`, `:86-89`);
  E246's check 8, rows V0 to V2 (`docs/arcs/parts/crypto-primitives-K55.md:363-376`);
  roster rows `enforcement/N39`, `crypto-primitives/K19`, `K56`, `K57`, `K58`.
- **Follow-on:** E245, E247 (the waits); `enforcement/N54`.
- **Related:** [[arcs/parts/crypto-primitives-K24]],
  [[decisions/decision-pin-digest]], [[decisions/decision-instrument-word-width]],
  [[definitions/testing-floors]], [[records/author-calls]], [[records/findings]].

**FLAGs.**
- **F1, citation drift, outside this file.** The design's Q18 and §8 cite
  E220's digest row at `docs/elements/specs/E220-shamir-over-gf-256-held-SPEC.md:485`;
  that line is M3's mutant set, and the row sits at `:613` (residue) and
  `:247` (step 3's wait).
- **F2, phase.** Phase 50 assumes E247 keeps 49 (`E247 SPEC:22`), written in a
  SPEC still in draft. If E247's SPEC moves, E248 takes the first phase free
  after it.
- **F3, E246's check 9.** The brief names E246's checks 8 and 9. Its design's
  gate reads a pin at check 8 alone (V0 to V2); no check 9 in
  `docs/arcs/parts/crypto-primitives-K55.md` reads one.
- **F4, the MC row's cost.** On the masked-`I64` proxy, H3 takes about 1 s
  and 289,024 KB peak, against 31,744 KB for `KATSHAKE256`'s 2.7 MB. The
  growth is per-hash allocation of the 96-byte messages and digests. Step 3
  measures it on `Bits 32`; a peak that grows past the 600,000 KB line is
  reported before landing.
