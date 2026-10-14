---
element: E248
slug: pin-reader-sha-256-that
title: "**The pin reader and the SHA-256 that checks it: a crypto gate's known answer is a span of its pinned publication, read by path and line …"
design: arcs/parts/crypto-primitives-K24.md
status: audited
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
| `lib/prelude/bits.chiral` | E245's operations module under `prelude/` (`K24.md:243`, `:414`) | absent today, and E245's SPEC writes no such file: the operations are a kernel table whose twenty-one names enter `base-senv`'s prims (`docs/elements/specs/E245-spelled-width-family-bits-n-SPEC.md:57`). ⚑ *2026-10-14, E245 SPEC §7: until then this cell read that E245 creates the module* | constrains: steps 2 and 3 import no `bits` module; they wait on E245's step 3 |
| E245's steps | the operations and conversions at `Bits n` | step 2 the type former and admitted set, step 3 the operations and count rule, step 4 the conversions (`E245 SPEC:266`, `:304`, `:350`). The audit passes 1, 2 and 4 and holds step 3 BLOCKED on `records/author-calls.md:737` (`E245 SPEC:531-535`). ⚑ *Audit 2026-10-14: `:737` is dissolved to (c), so step 3 is amended under (c) and re-audited, the rename of the six `I64` externs with it (`docs/decisions/decision-bits-op-names.md:124-127`)* ⚑ *Re-audit 2026-10-14 (E245 SPEC §8): steps 2a to 2c and 3a PASS, step 3 BLOCKED on F5, the `Bits` `eq` shadowed by `Ord`'s constructor (`records/author-calls.md:739`). The hash uses no `eq`, so only the wait on step 3's build stands. ⚑ 2026-10-14, CP-56: `:739` dissolved; step 3 now follows step 2d, the `Ord` rename, and its re-audit* | constrains: the hash waits on step 3 as amended |
| `records/author-calls.md:737` | the operation names `bxor`, `band`, `rotr`, `shr`, `add` (`K24.md:335-336`) | `dissolved` 2026-10-14 to (c), in `docs/decisions/decision-bits-op-names.md` (`settled`, its adversarial check held at `8ef73d17`) and the author's veto open: the `Bits` family keeps its twenty-one names, and the six colliding `I64` externs at `lib/prelude/prelude.chiral:67-72` become `bandi`, `bori`, `bxori`, `shli`, `shri`, `sari`; `mulhi` and `mulhu` keep theirs (`decision-bits-op-names.md:95-99`). No name serves two families, so no annotation price | constrains: the hash's `Bits 32` operations are spelled as the design writes them; any bitwise operation on an `I64` is spelled with the suffix once E245's steps 2a to 2c land the rename (E245 SPEC §7). The check held, so no wait on `:737` remains |
| E247's steps | width 32's admitted entry and arms (`K24.md:338-339`) | step 1 the width below the kernel, step 2 the `Op` constructor and the arms at 64, step 3 width 32's entry and the conversions, steps 2 and 3 each waiting on `:737` (`docs/elements/specs/E247-bits-n-familys-lowering-width-SPEC.md:123`, `:142`, `:186`) | constrains: `Bits 64` parsers wait on E247 step 2, every `Bits 32` term on step 3 |
| the count rule | every count a literal below 32 (`K24.md:243`) | a count is a closed pure `I64` term mentioning no variable the def binds (`docs/arcs/parts/crypto-primitives-K66.md:236`) | agrees. A `rotr` helper taking `n` is refused, so each of the twelve counts is written at its call site |
| entry and exit | `i64->bits` plus `trunc`, `zext` plus `bits->i64` | the views are admitted at 64 alone and a narrower word is reached only through `trunc` (`E245 SPEC:161`, C8) | agrees |
| `gj-read-path` | the one crossing (`K24.md:238-239`) | `(=> Str GjReadR)`, arms `gj-read-ok (b Bytes)` and `gj-read-err (path Str) (errno I64)` (`lib/evidence/gate-judge.chiral:42-44`, `:87-95`) | agrees: `pin-unread` carries the path and the errno |
| `pv-fixed` | the label `pin-prov` builds | `(pv-fixed (path Str) (digest Bytes))`, rank 2 (`lib/evidence/expect.chiral:25`, `:48`) | agrees |
| `sha256` as the interface's only digest entry | `sha256 (-> Bytes Bytes)`, `sha256-k`, `sha256-h0` (`K24.md:243`) | the gate checks the worked examples round by round (`K24.md:389-391`), and a digest exposes no round. The probe that the design measured builds one 8-word product per block and none per round (the gitignored `.scratch/k24-revisit-2/lit.chiral:103-119`), which Q15 requires. The probe's round loop runs one round per word of the constant list it is handed and returns the working words, and `hadd` is applied outside it (`lit.chiral:103-107`, `hadd` at `:108-113`, the block loop at `:115-119`) | constrains: the round loop is a top-level def in the probe's form, `sha256-rounds (-> H8 W16 (List (Bits 32)) H8)` (the input state, the block's sixteen words, the round constants to run), returning the eight working words with no `hadd`. `sha256` hands it all 64 of `sha256-k` and adds the input state per block; the trace probe hands it the first `t + 1` words for row `t=` (`SHA256EX:36` is `t= 0`, one round). No def takes a round count. The loop's words stay arguments and the product is built once per call. ⚑ *Audit 2026-10-14: this read `sha256-block (-> H8 Bytes I64 I64 H8)` with a round count and `hadd` inside, which returns the input state plus the working words and so misses every `t=` row* |
| `SHA256EX`'s rows | the trace rows carry the state | 192 `t=` rows, three blocks of 64 (`SHA256EX:36-100`, `:198-412`); 84 carry eight words and 108 carry five, A to E (`:50` is one), measured | constrains: the `t=` parser returns A to E and F to H when present; the trace rows compare A and E, which fix every round's state. The final `H[i] = a + b = c` lines (`:101`, `:413`) are a third line kind of the same parser |
| `KATSHA256MC` | 100 checkpoints (`K24.md:52`) | the chaining procedure is `SHAVS:306-319`, three digests per message, 1000 per checkpoint, 100,000 hashes of 96 bytes. The masked-`I64` proxy run of it reproduces COUNT 0 and COUNT 99 (`KATSHA256MC:11`, `:308`) in 0.989 to 1.048 s and 289,024 KB peak over three runs | constrains: the MC row is the gate's heaviest; its deadline is written at 60 s, as `tools/test/samples/e208_floor_judge.chiral:89`'s is. The proxy is masked `I64` and the `Bits 32` cost is measured at step 3 |
| CAVP `Len = 0` | each record a message | `Len = 0` carries `Msg = 00` (`KATSHA256S:7-9`, `KATSHAKE256:3-4`), and `KATSHAKE256` holds bit lengths with a remainder mod 8 | constrains: the record parser yields `Len` in bits and the message cut to `Len / 8` bytes, and a consumer skips a record whose `Len` leaves a remainder mod 8 |
| the closure rows | X1 to X3 read `(end-module` keys through `chirality_blob_file` (`K24.md:397-412`) | the resolver writes one `(end-module "<key>")` per module (`bin/chirality-resolve.sh:255-258`); `prelude/prelude` imports nothing, `prelude/list` and `prelude/string` import `prelude/ord`, `ports/ports` imports ten `ports/` modules, and no module under `evidence/gate-judge`'s closure imports `crypto/` | agrees |
| the compiler's closure | the three modules sit outside the blob (`K24.md:396`) | phase 38's C1 counts `(module crypto/` in the compiler's blob (`tools/test/keccak-p.sh:139-141`); `docs/decisions/decision-pin-digest.md:228` finds no compiler module importing `lib/evidence/` | constrains: row C0 counts the three keys there and expects 0, so no generations are owed |
| mutants | `JB_LIB` and one `edit` (`tools/test/gate-judge.sh:45-54`, `:96`) | `judge_blob` resolves through `${JB_LIB:-$JB_REPO/lib}` (`tools/test/judge.sh:37`), and the resolve cache is per shell, stale once a tree is mutated mid-process (`bin/chirality-resolve.sh:80-82`, `:110`) | constrains: every mutant resolve runs with `CHIRALITY_NO_CACHE=1`. Phase 41's `probe` resolves a hard-coded `$REPO/lib` (`tools/test/gate-judge.sh:59`), and its mutants are built as judges through `judge_build` (`:96`), so `pin.sh`'s probe builder resolves `${JB_LIB:-$REPO/lib}` and a mutant probe reads its scratch tree |
| the probe's inputs | baked in by the front end (`K24.md:261-263`) | a child gets no argv and an already-read stdin (`tools/test/samples/e208_floor_judge.chiral:34-38`, `:92`) | agrees: each probe source carries its pin paths as `Str` defs the front end writes |
| phase | first free after 48 | 45 is the last committed (`tools/test/run-tests.sh:400` at `743e6e3`) and 46 is E243's, written at `:401` in the working tree and uncommitted, 47 is E245's (`E245 SPEC:26`), 48 E244's (`docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:80`), 49 E247's (`E247 SPEC:22`) | phase 50 |

- **Constraints carried into §3:** `pin-text`'s byte and integer parsers need
  no `Bits` and no `I64` bitwise extern and build first; its word parsers come
  after E247 step 3; the round loop takes the constants it runs, returns the
  working words and leaves `hadd` to `sha256`; the `t=` parser returns A and E
  always; the record parser cuts by `Len`; C0 joins X1 to X3; mutants resolve
  with `CHIRALITY_NO_CACHE=1` through a probe builder that honours `JB_LIB`;
  the hash's spelling follows `:737` (c), pending its check.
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
  trailing CR stripped from each, a final LF ending the last line and opening
  none (all ten pins end in LF, measured); `pin-lines (-> Bytes PinLines)`,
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
  Every value this step yields is `Bytes`, `I64` or `Str`, and its `I64` work
  is `+`, `-`, `*`, `/`, `%` and the `i` compares, with no `band`, `bor`,
  `bxor`, `shl`, `shr` or `sar`, so it reads no `Bits` type and `:737`'s
  rename at E245's amended step 3 never reaches it, whichever lands first.
- **Gate rows (judge `gate-pin`, probe imports `evidence/pin-text` and
  `evidence/gate-judge`):** T1 `pin-count` over each of the ten pins named at
  `K24.md:52-54` equals the LF count the judge takes from the bytes itself;
  T2 no line of `KATSHA256S` ends in CR; T3 `pin-hex` refuses `"abc"` and
  `"0g"` and reads `"0A"` as one byte 10; T4 to T9 one per parser, the render
  law, T4 KECCAKIV, T5 hexdump, T6 colon, T7 backtick, T8 records, T9 escapes: the probe's bytes printed as lowercase hex equal the cited span with
  its separators removed by the judge's own normalizer (T4's 25 `RhoOffset`
  counts printed in decimal against the span's digits), under `pv-meaning`,
  and the count of items equals the span's (`RhoOffset` 25, `KATSHA256S` 65
  records, `KATSHA256L` 64, `KATSHAKE256` 2048).
- **Mutants:** M-CR (strip removed), red T2 and T8; M-HEX (`a` to `f` read as
  `0` to `5`), red T3 to T9; one per parser, each an off-by-one in its
  separator skip, red at its own row alone.
- **Size:** M, about 150 lines in the module, 250 in the judge, 60 in the
  front end.

### Step 2: `pin-text`'s word parsers. Waits on E245 steps 2 and 4 and E247 steps 2 and 3, and through them on `records/author-calls.md:737` (c), whose check held (`:48`)
- **Target:** `lib/evidence/pin-text.chiral` gains the `Bits` operations, kernel prims needing no import (⚑ 2026-10-14: this read *"gains `(import "prelude/bits")`"*; E245 writes no `bits` module, `:46`);
  the probe, judge and front end `tools/test/pin.sh` of step 1, the last for the mutants.
- **Change:** the word parsers: the rest of KECCAKIV's, its five-lane lines and
  `RC[..][0][0] = <hex16>` lines to `Bits 64` (`KECCAKIV1600:3`, `:70-75`);
  FIPS 180-4's spaced hex words and `H = ` lines to `Bits 32`
  (`FIPS180:558-565`, `:586-593`, `:767-788`); `SHA256EX`'s `H[i] = `,
  `W[i] = `, `H[i] = a + b = c` and `t=` rows to `Bits 32`, a `t=` row as A to
  E with F to H when printed (`SHA256EX:9`, `:19`, `:36`, `:50`, `:101`). Each
  word's digits are read on `I64` and enter by `i64->bits`, and a 32-bit word
  then by `trunc`. The probe prints a word by `zext` (at 32) and `bits->i64`. The one-word reader is exported by name, `pin-word64 (-> Str PinWord64R)`, with arms `pin-word64-ok (wv (Bits 64))` and `pin-word64-bad (wwhy Str)`: it reads one word of exactly 16 hex digits, case-blind through `pt-hexv` (`lib/evidence/pin-text.chiral:124-129`), its digits combined on `I64` by `*` and `+`, and refuses another length or a non-hex digit. The fold wraps on `I64` and `i64->bits` at 64 keeps every bit, so the read is exact on the top bit (re-audit, §8). The 32-bit parsers read each word through one 8-digit reader of the same form, entering by `i64->bits` then `trunc`. KECCAKIV's five-lane parser and its `RC` parser call it on each word, so the parser's line split is theirs and the word read is its alone. It takes a `Str` and no span because a fixture's record line is no pin line: E249's judge and E205's read their record words through it (`docs/elements/specs/E249-keccak-p-1600-inverse-steps-SPEC.md` §6, *Owed outside this file*). Steps 2 to 4 build after E245 step 2c (its order, `E245 SPEC:214`), so an `I64` bitwise operation they write is `bandi`, `bori`, `bxori`, `shli`, `shri` or `sari`. ⚑ *2026-10-14, revisit CP-59: this step named no one-word reader, and every parser it named took a pin span.*
- **Gate rows:** T10 to T12, the render law per parser, with counts: T10 the 24 `RC`
  words and the 25 lane words of `KECCAKIV1600:137-141`; T11 the 64 `K` words across the two runs and the 8 `H` words; T12 `SHA256EX`'s 16 `H[i] = ` words, 48 `W[i] = ` words, 24 `H[i] = a + b = c` lines and 192 `t=` rows, of
  which 84 carry eight words and 108 five (⚑ *re-audit 2026-10-14: this named no row or count for the five-lane, `H[i] = `, `W[i] = ` and sum parsers*). T13, `pin-word64` by name: the word `0000130010018C89`, second on `KECCAKIV1600:137`, read as printed and as lowered by the judge's own normalizer, is one value both times (the lowered copy a `Str` in the probe, which the judge checks equals its normalizer's lowering of the span word), printed against the span's digits under `pv-meaning` as T4 to T12 are; a 15-digit word, a 17-digit word and a word holding `g` are each `pin-word64-bad`.
- **Mutants:** M-W64 (a lane's low 32 bits dropped), red T10; M-W32 (`v` read as `(bandi v 2147483647)`
  in the 8-digit reader before `i64->bits`, so bit 31 is dropped), red T11 and T12 (⚑ *re-audit 2026-10-14: this read "`trunc` replaced by a view and mask that keeps bit 32 of a 9-digit token", red T11*);
  M-TROW (F to H read as zero on a five-word row), red T12. M-W64 is written in `pin-word64`, so it reddens T13 as well as T10; M-W32's mask is `bandi`, written in the 8-digit reader and nowhere else. M-WLEN (`pin-word64`'s length check dropped, a 17-digit word read as its low 64 bits), red T13 alone.
- **Size:** M, about 190 module lines and 130 judge lines, step 1's measured ratio applied: it was sized at about 150 and 250 and built 348 and 339 non-comment lines (`lib/evidence/pin-text.chiral`, `prog/gate-pin.chiral` at `7c3b9a76`). One commit. ⚑ *Re-audit 2026-10-14: this read S, about 80 and 95.* ⚑ *2026-10-14, revisit CP-59: T13, M-WLEN and M-W64's second red row are new with `pin-word64`; this read about 70 and 80 lines.*

### Step 3: `evidence/sha256` and its gate. Waits on step 2, on E245 step 3 as amended under `:737` (c), pending its check, and on E247 step 3
- **Target:** new `lib/evidence/sha256.chiral`, importing `prelude/prelude`,
  `prelude/list`; the `Bits` operations are kernel prims needing no import (`E245 SPEC:57`; ⚑ *2026-10-14, revisit CP-59: this read "`prelude/list`, `prelude/bits`", a module E245 writes no file for, `:46`*). New `prog/gate-sha256.chiral` (entry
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
  `bnot`; wrapping `add`, no mask. These six are `Bits` names, which `:737`
  (c) leaves as the design writes them. The load builds each word on `I64` from
  four `bget` bytes, and the padding's length bytes and the store's bytes are
  cut on `I64`; a bitwise operation there is spelled `bandi`, `bori`, `shli`,
  `shri`, since this step builds after E245 step 2c drops the plain spelling (`E245 SPEC:214`; ⚑ *2026-10-14, revisit CP-59: this read "once the rename lands"*) (`docs/decisions/decision-bits-op-names.md:97-99`),
  or written with `*`, `/` and `%`, which no ruling renames. `sha256-rounds`
  runs one round per constant word it is handed over one block's sixteen
  words, its eight working words and sixteen schedule words carried as
  arguments, and builds the 8-word product once, with no `hadd` (§2). Padding:
  `0x80`, zeros to 56 mod 64, the bit length as eight big-endian bytes.
  `sha256 (-> Bytes Bytes)` runs `sha256-rounds` over each block with all 64
  of `sha256-k`, adds the block's input state (`hadd`), and stores the eight
  words big-endian by `zext` and `bits->i64`. The trace probe calls
  `sha256-rounds` with the first `t + 1` constants for each row `t=`, and with
  64 for the `H[i] = a + b = c` lines: their `a` is the input state, `b` the working words, and `c` is `sha256`'s digest words for a message's last block and the module's `hadd` for H5's first.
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
  and §2's MC row). Q15 carries its condition to `Bits 32` because a `Bits 32`
  word is an unboxed machine word as the masked `I64` is (`K24.md:219`), so
  the expected figures are the proxy's, 31,744 KB and 289,024 KB. Either peak
  above its proxy figure is reported with the round loop's form before the
  step lands. A `KATSHAKE256` peak near the per-round-product form's 574,208 KB
  means the loop builds a product per round, which Q15 refuses, and the step
  stops and fixes the loop. H3's peak is per-hash allocation outside the round
  loop and no requirement bounds it: `records/author-calls.md:715` reaches
  kernels a target links, and no target links a `lib/evidence/` instrument.
  Its bound is the 60 s deadline. ⚑ *Audit 2026-10-14: this read "A peak above
  600,000 KB on either is reported", a line no authority states.*
- **Mutants:** M-ROT (`13` in Σ0 moved to `12`), red H1 to H5 and H8; M-K
  (the cube-root step for one prime, `K[5]` off), red H6, H1 to H5, H8; M-H0
  (one square-root word off), red H7 and H1 to H5, H8; M-LEN (the length
  field written in bytes for bits), red H1 to H5 and H8, H1's `Len = 0`
  record agreeing inside H1 since its length is 0 either way, and H4 and H5
  red because the trace's padded block carries the length (`SHA256EX:34`,
  `W[15] = 00000018`); M-NOADD (`sha256`'s `hadd` dropped), red H1 to H3, H8,
  and the last block's `H[i]` lines of H4 and H5, with every `t=` row green.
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
each mutant as that probe over a scratch `lib/` with one `edit` under `JB_LIB`, through a builder that resolves `${JB_LIB:-$REPO/lib}` where `:59` hard-codes `$REPO/lib` (§2),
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
- **Expected:** phase 50 green: T1 to T13 (⚑ *2026-10-14, revisit CP-59: this read T1 to T12*), H1 to H9, P1 to P6, C0, X1 to X3,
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
- **Follow-on:** E245, E247 (the waits); `enforcement/N54`. E250 (`docs/elements/specs/E250-byte-order-at-every-load-SPEC.md`) moves step 3's load and store onto `load-be 32` and `store-be 32` (its §5; `docs/arcs/parts/crypto-primitives-K67.md:320-328`). The order is forced: step 4 waits on step 3 and E250's gate reads its vectors through step 4, so step 3 waiting on E250 is a cycle. Step 3 builds on `I64` as written, from four `bget` bytes and the store cut on `I64`; E250 builds; then a `revisit` of this SPEC against E250's build takes the move. Steps 2 to 4 stay as written for it.
- **Related:** [[arcs/parts/crypto-primitives-K24]],
  [[decisions/decision-pin-digest]], [[decisions/decision-instrument-word-width]],
  [[definitions/testing-floors]], [[records/author-calls]], [[records/findings]].

**FLAGs.**
- **F1, citation drift, outside this file.** The design's Q18 (`K24.md:222`), §7 (`:497`) and §8 (`:580`, `:696`) cite
  E220's digest row at `docs/elements/specs/E220-shamir-over-gf-256-held-SPEC.md:485`;
  that line is M3's mutant set, and the row sits at `:613` (residue) and
  `:247` (step 3's wait).
- **F2, phase.** Phase 50 assumes E247 keeps 49 (`E247 SPEC:22`), written in a
  SPEC still in draft. If E247's SPEC moves, E248 takes the first phase free
  after it. ⚑ *Audit 2026-10-14: the chain under 50 is three drafts deep and
  one uncommitted line. E245 holds 47 (`E245 SPEC:26`), E244 48
  (`E244 SPEC:80`), E247 49 (`E247 SPEC:22`), and 46 is E243's, in the working
  tree at `tools/test/run-tests.sh:401` and absent at `743e6e3`. Step 1 waits
  on none of them and may land first, so its `run_phase 50` line is placed
  after the highest line present.
  Not blocking.*
- **F3, E246's check 9.** The brief names E246's checks 8 and 9. Its design's
  gate reads a pin at check 8 alone (V0 to V2); no check 9 in
  `docs/arcs/parts/crypto-primitives-K55.md` reads one.
- **F4, the MC row's cost.** On the masked-`I64` proxy, H3 takes about 1 s
  and 289,024 KB peak, against 31,744 KB for `KATSHAKE256`'s 2.7 MB. The
  growth is per-hash allocation of the 96-byte messages and digests. Step 3
  measures it on `Bits 32`; a peak that grows past the 600,000 KB line is
  reported before landing. ⚑ *Answered by the SPEC audit, 2026-10-14, and
  closed: the 600,000 KB line had no authority and is gone. Step 3 reports
  each `Bits 32` peak beside its proxy figure, which Q15's carry-over
  predicts it meets, and stops only on the per-round-product signature at
  `KATSHAKE256`. `records/author-calls.md:715` does not reach H3: it holds
  kernels a target links, and the instrument is linked by none.*

## 6. SPEC audit, 2026-10-14

Run by `pipeline-audit` at SPEC level on the bundle
`python3 tools/pack/pack.py E248 --audit spec`, at `1a036ba`. Verdict:
**PASS**, no blocking FLAG. The flip, `--mark audited`, is left to the
dispatching session.

**Per step.**
- **Step 1: PASS.** It reads no `Bits` type: `pin-text` imports
  `prelude/prelude`, `prelude/list` and `prelude/string`, all present in
  `lib/prelude/`, and every value it yields is `Bytes`, `I64` or `Str`. The
  KECCAKIV lines it reads are decimal counts and spaced hex bytes
  (`KECCAKIV1600:30`, `:59`, `:1666`), and the 64-bit lane and `RC` words are
  step 2's. Its floor is built: `gj-read-path`, `gj-run` with `Deadline` and
  `Grace`, `gj-row` and `gj-tally` (`lib/evidence/gate-judge.chiral:87`,
  `:152`, `:222`, `:237`), `pv-meaning` (`lib/evidence/expect.chiral:28`), and
  `judge_build` with `JB_LIB` (`tools/test/judge.sh:37`, `:41`). T1 counts LF
  against lines, which agree because all ten pins end in LF; T2 and M-CR
  have their subject, since `KATSHA256S`, `L` and `MC` carry a CR on every
  line and the other seven on none. Two fixes made it runnable: a mutant probe
  needs a builder that honours `JB_LIB`, since phase 41's `probe` hard-codes
  `$REPO/lib` (`tools/test/gate-judge.sh:59`); and the step writes no `I64`
  bitwise extern, so `:737`'s rename leaves it untouched in either order.
- **Step 2: PASS**, waiting on E245 steps 2 and 4 and E247 steps 2 and 3.
- **Step 3: PASS**, waiting on E245 step 3 as amended under `:737` (c) and
  re-audited, on `:737`'s check, and on E247 step 3. Three fixes: the round
  loop, the measurement line and two mutants' red sets, below.
- **Step 4: PASS.** P1 to P6, C0 and X1 to X3 each name a mutant that a
  front end runs.

**The round count.** Requirement 2's last observable is that no entry point
takes a capacity, a rate, a suffix or a round count, at each instance of the
permutation family (`docs/arcs/crypto-primitives-arc.md:102-106`), and
`records/author-calls.md:708` counts it met at a primitive's typed entries,
its callable internals a named limit. The SHA-256 is no instance of the
family and no stack primitive: it is a test instrument placed in
`lib/evidence/` because it is no stack construction
(`docs/decisions/decision-pin-digest.md:203-209`), and its entry is
`sha256 (-> Bytes Bytes)`, which takes none. So the instrument reading holds
and a counted block step would not breach the requirement. The SPEC's
`sha256-block` had a different defect: it put `hadd` inside the block step,
so a call at `t` rounds returned the input state plus the working words and
missed every `t=` row of `SHA256EX`, which prints the working words. The fix
takes the measured probe's own form (`.scratch/k24-revisit-2/lit.chiral:103-107`):
`sha256-rounds` runs one round per constant word handed to it and returns
the working words, `sha256` hands it all 64 and adds, and the trace probe
hands it the first `t + 1`. No def takes a round count, and Q15's
measurement is of this form.

**H3 and the stop line.** The 600,000 KB line had no authority in the tree:
no memory bound sits on a judge's child, and the figure was neither Q15's
574,208 KB nor a proxy figure. `records/author-calls.md:715`, narrowed, holds
kernels a target links to zero allocation per block; no target links a
`lib/evidence/` instrument, and the row is `unreviewed` besides. H3's
growth is per-hash allocation outside the round loop, which no requirement
bounds, and its bound is the 60 s deadline. Step 3 now reports each `Bits 32`
peak beside its proxy figure, which Q15's unboxed-word carry-over predicts it
meets (`K24.md:219`), and stops on the one signature Q15 refuses, a
`KATSHAKE256` peak near the per-round-product form's 574,208 KB.

**`:737`.** Dissolved to (c) at `743e6e3`: the `Bits` names stand, so the
hash's operations are spelled as the design writes them; the six `I64`
externs take the `i` suffix at E245's amended step 3. Every wait here on
`:737` is on its check run, and the author's veto stays open on
`docs/decisions/decision-bits-op-names.md` (`draft`).

**FIX.**
1. §2's `:737` row: `unreviewed` with (a) and (b) to `dissolved` (c), its
   check pending, with the suffixed names; §2's E245 row notes step 3's
   amendment under (c).
2. §2's block-step row and step 3: `sha256-block` with a round count and
   `hadd` inside, to `sha256-rounds` taking its constants and returning the
   working words, `hadd` in `sha256`, the trace probe's prefix.
3. §2's mutant row and §4: the probe builder resolves `${JB_LIB:-$REPO/lib}`.
4. §2's phase row: 46 is E243's and uncommitted at `743e6e3`, where the
   draft read it as the last registered; 45 is the last committed (`:400`).
5. Step 1: no `I64` bitwise extern; a final LF opens no line; T4's
   `RhoOffset` counts render in decimal.
6. Step 3: the spelling under (c) for the `Bits` operations and the `I64`
   side; the measurement line replaced as above.
7. Step 3's mutants: M-LEN reddens H4 and H5 as well, since the trace's padded
   block carries the length (`SHA256EX:34`); M-NOADD reddens H1 to H3, H8 and
   the last block's `H[i]` lines, and leaves every `t=` row green.
8. F1 names the four design lines that cite `:485`; F2 and F4 annotated.

**Citations checked.** `E220 SPEC:247`, `:485`, `:613`; `E245 SPEC:26`,
`E244 SPEC:80`, `E247 SPEC:22`; `E205 SPEC:160-161`;
`docs/arcs/parts/crypto-primitives-K55.md:363-376`; `K24.md:214`, `:219`,
`:222`, `:243`, `:530-533`, `:540-545`, `:632-633`, `:661-663`;
`tools/test/gate-judge.sh:45-62`, `:96`; `tools/test/judge.sh:37`, `:41-48`;
`bin/chirality-resolve.sh:80-82`, `:110`;
`tools/test/samples/e208_floor_judge.chiral:89`;
`lib/evidence/gate-judge.chiral:42-44`, `:87-95`; `lib/prelude/prelude.chiral:67-72`.

**Prior art.** As §5 states: FD-105 for the vectors and the MC procedure,
HACL* for a public word typed at its width and for a constants table this
element derives instead. How published harnesses authenticate their vector
files stays owed research (`K24.md:530-533`); nothing here leans on it.

**Owed elsewhere, not written here.**
- `docs/arcs/parts/crypto-primitives-K24.md:222`, `:497`, `:580`, `:696`:
  E220's digest row is at `:613` and `:247`, not `:485` (F1).
- E247's SPEC is being amended for (c) in the working tree, uncommitted at
  this audit: its steps sit at `:132`, `:153` and `:203` there, against
  `:123`, `:142` and `:186` at `1a036ba`, and step 2 reads *"Follows `E245`'s
  step 4"*. When it lands, §2's E247 row here is re-cited and its claim that
  E247's steps 2 and 3 each wait on `:737` re-read, with step 2's header
  above.
- E245's SPEC step 3, amended under (c) and re-audited
  (`docs/decisions/decision-bits-op-names.md:124-127`), before step 3 here.

**Next step.** `--mark audited` by the dispatching session; then
`implement` on step 1, which waits on nothing.

## 7. Revisit, 2026-10-14: E249's SPEC audit

Trigger: `docs/elements/specs/E249-keccak-p-1600-inverse-steps-SPEC.md` §6,
*Owed outside this file*, and its record grammar in §3. E249's judge splits a
fixture record line on spaces and reads each word, lower case as E205's
printer writes it, as `Bits 64`; E205's judge reads its own records the same
way. Step 2's parsers each took a pin span, and a record line is no pin line.
**Verdict: AMEND**, record CP-59. The shape holds: step 2's word parsers were
already built from a one-word read on `I64` entering by `i64->bits`. The
detail was that the read had no name.

**In place, each marked ⚑, every cited line kept at its number.**
- Step 2's change (`:138`): `pin-word64 (-> Str PinWord64R)` exported by
  name, case-blind through `pt-hexv`, refusing another length or a non-hex
  digit; the five-lane and `RC` parsers call it; the `I64` bitwise spelling
  for steps 2 to 4, all built after E245 step 2c.
- Step 2's gate rows (`:141`): T13 on `pin-word64` alone. Its mutants
  (`:144`): M-W64 written in `pin-word64`, red at T13 too; M-W32's mask
  spelled `bandi`; M-WLEN new. Its size (`:145`).
- Step 3's target (`:149`): no `prelude/bits` import, kernel prims.
- Step 3's change (`:164-165`): the `I64` spelling made definite, since the
  step builds after E245 step 2c.
- §4's *Expected* (`:263`): T1 to T13.
- §5's *Follow-on* (`:298`): E250's move of step 3's load and store, after
  E250 builds, by a revisit.

**Prior art.** No new fork: exporting a token reader beside the line
parsers built from it is a naming detail and settles no design question.
`records/findings.md` was searched for a pinned single-token hex reader
(`from_str_radix`, `strtoull`, `from_hex`, `unhexlify`); none is pinned and
nothing here leans on one, so no research is owed.

**Re-audit owed.** SPEC level, bounded to step 2 as amended (`:131-145`) and
§4's *Expected*: T13 and M-WLEN's red sets, and that M-W64 written in
`pin-word64` reddens T10 and T13 and nothing else. Steps 1, 3 and 4 are
untouched in shape.

## 8. SPEC re-audit, 2026-10-14: step 2 as amended (CP-59)

Run by `pipeline-audit` at SPEC level on the bundle
`python3 tools/pack/pack.py E248 --audit spec`, at `d07db973` (E247 re-read at `aa03e4b6`), bounded to step
2 (`:128-145`) and §4's *Expected* (`:263`). Steps 1, 3 and 4 were read only
where step 2 reaches them. Verdict: **PASS** after fixes, no blocking FLAG.
The `audited` status stands.

**`(Bits 64)` as a field.** E245 step 2 admits it. A field's type elaborates
through the same `elab` as a def's (`lib/surface/parse.chiral:517`) and
crosses by `core->term`, both given their `Bits` arms at step 2
(`E245 SPEC:267-273`); the kernel evaluates it in `ctor-field-types`
(`lib/typing/kernel.chiral:1034`), whose `is-linear` ends in a default arm
(`:331`), and `infer` types `(t-bits 64)` at `Type 0`. Closconv's three
matches (`lib/lowering/upper/closconv.chiral:79`, `:158`, `:244`) are over
`Core` and take `c-bits` at step 2. A data type whose field does not lower is
dropped whole (`lib/lowering/compile-front.chiral:355-356`) until E247 step 1's
`term->ntalty` arm (`E247 SPEC:54`, `:136`), and step 2 waits on E247's steps 2
and 3, after it. E245's row with two `(Bits 64)` fields and a constructor
argument is A5 (`E245 SPEC:420`), at its step 3. `wwhy` repeats `pw-hex`'s
field (`lib/evidence/pin-text.chiral:172`); a probe with one field name in two
data types built and ran, so the name is legal.

**The read is exact on the top bit.** Probed on the tracked
`bin/chirality-bin` with `I64` alone: 16 digits through `pt-hexv`, folded by
`(+ (* acc 16) d)`. `FFFFFFFFFFFFFFFF` reads `-1`, `8000000000000000` reads
`I64`'s minimum, `800000000000808A` reads that plus 32906, and
`0000130010018C89` and `0000130010018c89` both read 20890989464713; a
15-digit, a 17-digit and a `g`-holding word fail the length-and-digit check.
Exit 0; a control with two expectations moved exited 10, the two bits. The
multiply wraps mod 2^64, so the fold is the word's two's-complement pattern,
and `i64->bits` at 64 keeps every bit (its sign-extension mutant is red only
below 64, `E245 SPEC:164`). The probe sits in the scratch directory and is
not tracked.

**T13.** `0000130010018C89` is the second word of `KECCAKIV1600:137` and
occurs once in the pin. It holds `C`, so the lowered read tests case. The
refusals are decidable.

**Red sets.** Each mutant runs over the text probe, whose rows are T1 to
T13. M-W64 at `pin-word64`'s result reddens T10 (`RC[01]` is `8082`) and T13
(low word `10018C89`); the 32-bit readers and step 1's parsers do not call
`pin-word64`, so nothing else is red. M-WLEN reddens T13 alone, since every
`RC` and lane word in T10 is 16 digits (`KECCAKIV1600:3-26`, `:137-141`).
M-TROW stays at T12. The needles are not yet written; `pin.sh`'s `edit`
refuses one that matches other than once (`tools/test/pin.sh:48-55`), and
`pin-word64-ok` and the `bandi` mask each sit on a line no other parser
shares.

**FIX.**
1. M-W32 had no runnable form. `i64->bits` is admitted at 64 alone and a
   narrower word is reached only through `trunc` (`E245 SPEC:161`), so
   "`trunc` replaced by a view and mask" yields no `Bits 32` and the probe
   does not build. A mask kept under `trunc` is equivalent, and no 9-digit
   hex token occurs in `FIPS180` or `SHA256EX`, measured. M-W32 is now bit 31
   dropped by `(bandi v 2147483647)` in the one 8-digit reader, red T11 (K's
   third word `b5c0fbcf`) and T12 (`t= 0`'s `FA2A4622`). `:138` names that
   reader.
2. T10 to T12 gave counts for three of eight parsers. They are now
   per row: T10 adds the 25 lane words of `KECCAKIV1600:137-141`; T12 adds
   `SHA256EX`'s 16 `H[i] = `, 48 `W[i] = ` and 24 sum lines, measured. The 84
   and 108 split was re-measured.
3. `pt-hexv` is `lib/evidence/pin-text.chiral:124-129`, not `:124-128`.
4. Step 2's header waited on `:737`'s check, which held (`:48`).
5. The target names `tools/test/pin.sh`, where the mutants live.
6. T13's lowered copy is a `Str` in the probe that the judge checks against its
   own normalizer, since a child takes no input (`:61`).
7. Size: step 1 built 348 and 339 non-comment lines against about 150 and
   250. Step 2 scaled by that ratio is M, about 190 and 130, and still one
   commit.

**Citations checked.** `KECCAKIV1600:3`, `:70-75`, `:137`; `FIPS180:558-565`,
`:586-593`, `:767-788`; `SHA256EX:9`, `:19`, `:36`, `:50`, `:101`;
`lib/evidence/pin-text.chiral:124-129`, `:172`; `E245 SPEC:57`, `:161`,
`:164`, `:214`, `:267-273`, `:420`; `E247 SPEC:54`, `:136`;
`docs/elements/specs/E249-keccak-p-1600-inverse-steps-SPEC.md` §6 (*Owed
outside this file*, `:575-577`); `records/author-calls.md:737`; this file's
`:46`, `:48`, `:61`.

**Prior art.** No new fork; §7's search stands.

**Next step.** `implement` on step 2 once E245 steps 2 and 4 and E247 steps 2
and 3 are built.
