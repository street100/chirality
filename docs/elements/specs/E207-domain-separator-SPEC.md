---
element: E207
slug: domain-separator
title: "**The use label: every input to the sponge and the duplex opens with a label from a closed set, SHAKE256's suffix left as published**"
design: arcs/parts/crypto-primitives-K23.md
status: audited
updated: 2026-11-23
---

# E207 SPEC: **The use label: every input to the sponge and the duplex opens with a label from a closed set, SHAKE256's suffix left as published**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/crypto-primitives-K23.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

## 1. Deliverable

- **After this runs:** `lib/crypto/domain.chiral` holds three closed sums by
  entry kind, `DigestUse`, `DeriveUse` and `DuplexUse`, and an encoder and a
  length function for each, so every label the tree uses has one byte string,
  `T || left_encode(L) || F`, that no other label's string equals or begins, and
  a gate at phase 40 prints all twenty-nine and checks them (⚑ CP-72, CP-83, CP-92 below; eighteen until CP-103, §8; twenty-three until CP-108, §10).
- **Chosen shape:** Shape B, three sums over one tag byte split by quarter
  (`docs/arcs/parts/crypto-primitives-K23.md:107-117`, the call at `:142-149`),
  encoded as `:151-175` states, with the nine arms of the table at `:177-192` and two of the three its note at `:192` adds, `d-epoch` and `x-name`, with `x-seal` taking `TagLen` and `d-commit` joining `DeriveUse` by `K19` (`docs/arcs/parts/crypto-primitives-K19.md:204-206`, `:253`), ahead of the design's table at `docs/arcs/parts/crypto-primitives-K23.md:186`, whose revisit is owed (⚑ CP-83 below); and `d-ratchet p` joining `DeriveUse` by `K35` (`docs/arcs/parts/crypto-primitives-K35.md:628-639`), a third point ahead of that table (⚑ CP-92, §6). ⚑ *2026-11-22 (CP-95): the `K23` design revisit has run; `docs/arcs/parts/crypto-primitives-K23.md` §7 (`:321-454`) holds `x-seal t`, `d-commit` and `d-ratchet p`, and the design is level with this SPEC. Read the later statements that it is owed (`:388-397`, `:578-583`, `:655-657` of this file) as done.* ⚑ *CP-103 (§8): `crypto-primitives/K63`, minted `E415`, adds `g-log-link`, `g-log-agg` and `d-log k` (`docs/arcs/parts/crypto-primitives-K63.md:471-512`), a fourth point ahead of the `K23` table.* ⚑ *CP-108 (§10): `crypto-primitives/K30`, minted `E414`, adds `d-epoch-mode m` and `d-child m` over `NonceMode` (`docs/arcs/parts/crypto-primitives-K30.md:785-796`), a fifth point.*
- **Builds on today's tree.** Both steps of §3 wait on no element; their one wait is the order holding the crypto lane until memopts finishes (⚑ CP-83). The encoder
  emits `Bytes` through the prelude's byte layer and needs no `Bits n`, measured
  in §2.
- **Non-goals:** wiring a label into any entry point. `start`, `digest` and
  `derive` absorbing `enc(u)` are `E206`'s steps 2, 3 and 5
  (`docs/elements/specs/E206-keccak-sponge-SPEC.md:152-198`), and the duplex's
  placement of the label is `K19`'s (`docs/arcs/parts/crypto-primitives-K23.md:225-234`).
  Each arm's final length is `K27`'s; the table's values are the working ones
  (`:259`). A key type indexed by a label is `K36`'s (`:263`). An export form that
  hides a constructor is GAP-28's (`records/lenses/gaps.md:383`). Ruled out before
  any shape and not reopened here: cSHAKE, whose `00` suffix
  `records/author-calls.md:673` refuses; KMAC, refused at `:639`; one sum for
  every use, the design's Shape A (`docs/arcs/parts/crypto-primitives-K23.md:97-105`);
  a width other than 1600.

## 2. What the code forces

Measured 2026-10-03 against the working tree at `cfafbab`. The probes were a
scratch `lib/crypto/domain.chiral` of 45 lines under a scratch root, put first
on the search path, `chirality_blob_file "<scratch>/lib:lib:prog" <fixture>`
(`bin/chirality-resolve.sh:269`), compiled with `bin/chirality-bin` and run, as
`build_raw` does at `tools/test/crypto.sh:226-234`. The files are removed.

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| the byte layer | an encoder over `bcat`, `bslice` and `pack-u16` (`docs/arcs/parts/crypto-primitives-K23.md:64`) | `Bytes` with `bcat`, `bslice`, `blen`, `bget`, `pack-u16` at `lib/prelude/prelude.chiral:96-103`. Probe E1 printed all twelve labels and `left_encode` at five boundaries (below). The `Bits n` family ruled at `records/author-calls.md:626` (option (c) and its sub-question, `Bits n` beside `I64`) has no row and no code, and nothing here needs it: a label is a whole number of bytes, every value fits `I64`, and its consumer absorbs bytes | agrees: the module builds on today's tree |
| one byte from an integer | `(bslice (pack-u16 x) 0 1)` (`:65`) | `pack-u16` writes its low byte first: E1 printed `192` for `g-seam-name`'s length byte. `lib/crypto/chacha.chiral:134` does the same over `pack-u32` | constrains: one private byte helper, and the empty `Bytes` as a zero-length slice, as `lib/crypto/chacha.chiral:131` |
| tag spelling | tags `0x00` to `0xBF` (`docs/arcs/parts/crypto-primitives-K23.md:155-157`) | hex does not lex (`lib/crypto/chacha.chiral:18`); `records/author-calls.md:626` rules hex into `SY6`, unbuilt | constrains: tags written in decimal, 0, 1, 64, 65, 66, 128 to 131, each with its hex in a comment |
| `left_encode` | AUSP800185:458-466, sized at the design for lengths below 2^16 bits (`docs/arcs/parts/crypto-primitives-K23.md:290`) | the definition is general: `n` the least positive integer with 2^(8n) > x (AUSP800185:461), `O0 = enc8(n)` (`:465`), the base-256 digits most significant first (`:462-463`, `:466`). E1 over a general width loop printed `1 0`, `1 255`, `2 1 0`, `2 255 255`, `3 1 0 0` at 0, 255, 256, 65535 and 65536. The audit's rerun added the top of `I64`: a width loop that stops at 8 bytes printed `7 255 255 255 255 255 255 255` at 2^56 − 1, `8 1 0 0 0 0 0 0 0` at 2^56 and `8 127 255 255 255 255 255 255 255` at 2^63 − 1; the same loop with no stop never returned at 2^56 and was killed at 10 s | constrains: the general form, for any non-negative `I64`, departs from the design's sizing below 2^16 bits and changes no label byte, since every `L` is 512 or less. Its loop stops at 8 bytes, and the gate reads the top of the range under a timeout (§4, G2) |
| the publication's bit order | AUSP800185:468-469 written bit 0 first, read as `01 00` (`docs/arcs/parts/crypto-primitives-K23.md:298-299`) | `enc8(i)` has "bit 0 being the low-order bit of the byte" (AUSP800185:408-409), so `10000000 00000000` is the bytes `01 00`, which E1 printed | agrees |
| the twelve encodings, 3 to 5 B | the table at `docs/arcs/parts/crypto-primitives-K23.md:177-192`; context budget 98 B (`:173-175`) | E1, decimal: `g-commit` 0 2 2 0; `g-seam-name` 1 1 192; `d-link` 64 2 1 0; `d-route` 65 2 1 0; `d-slice` 66 2 1 0 then 0, 1 or 2; `x-seal` 128 1 128; `x-tag t64` 129 1 64; `x-tag t128` 129 1 128; `x-keystream` 130 1 0; `x-wrap` 131 1 128. Twelve strings, pairwise prefix-free, the longest 5 B, so 103 − 5 = 98 B | agrees |
| `x-tag`'s field | "none, `t` read by `L`" (`:187`) | an arm with a field of a two-arm sum whose value enters only through the length function compiled and printed two strings that differ at byte 2 | agrees: the field sum is `TagLen`, `t64` and `t128`, the 8 B and 16 B of `records/author-calls.md:637` |
| the type refusal | a function over one sum refuses another sum's arm (`docs/arcs/parts/crypto-primitives-K23.md:142-145`) | probe N1: `(enc-digest d-link)` failed to load, `load: d-link checked against a different data type`; its twin `(enc-derive d-link)` compiled | agrees, bounded by the next row |
| what the type proves | the partition holds at the entry points and for a key held in custody (`:236-250`) | a module exports every def and every data declaration it holds, by kind, with no form that hides one (`lib/module/loader.chiral:198-206`). GAP-28 is the last entry of `records/lenses/gaps.md` (`:383`), open and unreviewed | agrees: the limit is the design's and §5 carries it |
| exported names | the design names the module's defs freely | every helper is exported (the row above), so a helper's name reaches each importer. No def or data in `lib/` or `prog/` is named `left-encode`, `enc-digest`, `enc-derive`, `enc-duplex`, `digest-bits`, `derive-bits`, `duplex-bits`, `Aud`, `TagLen` or any of the sums (grep, 2026-10-03) | constrains: private helpers take a `dm-` prefix |
| the extension rule | an arm added to a sum is named unencoded by the compiler (`docs/arcs/parts/crypto-primitives-K23.md:211-213`) | probe N2: with `g-extra` added to `DigestUse` and to both of its functions, the module compiled, and a fixture holding a `case` over `DigestUse`'s two original arms failed, `load: non-exhaustive case` | constrains: the fixture's enumeration is made total by the same refusal (§4, check N2), so a new arm cannot pass the gate unprinted |
| the module and its category | `(module crypto/domain (cat A) (alt upper))`, chacha's form (`lib/crypto/chacha.chiral:15`) | E1's module carried that header and loaded; it imports only `prelude/prelude` | agrees |
| the build rule | outside the compiler's closure (`docs/arcs/parts/crypto-primitives-K23.md:293-296`) | `chirality_blob_file "lib:prog" prog/compiler.prog \| grep -c '(module crypto/'` prints 0. The one importer of `crypto/` is `lib/crypto/poly1305.chiral` | agrees: no generations owed; each step re-runs the count |
| the gate harness | `tools/test/crypto.sh`'s printing fixture and bash assertions (`:13-16`) | the fixture prints and bash asserts; a module mutant is a `sed` over a scratch `lib/` copy, refused when it changes nothing (`tools/test/crypto.sh:55-61`); `tools/test/keccak-p.sh:8-11` adds the pin check against its `.meta`. Phase 38 is registered for `E205` (`tools/test/run-tests.sh:395`, committed `82f6ce0`), 39 is `E206`'s (`docs/elements/specs/E206-keccak-sponge-SPEC.md:221`); no spec, arc or gate names 40. `registration.sh` reddens a script on disk with no `run_phase` line (`tools/test/registration.sh:22-29`) | constrains: the gate takes phase 40, and its script and its `run_phase` line land in one commit |
| the pin | AUSP800185, `.planning/sources/AUSP800185.meta` | both files tracked; the `.meta` carries a sha256 and 1503 lines | agrees |
| the hand-off | `E206` step 3 under option L or N of `records/author-calls.md:675` (`docs/arcs/parts/crypto-primitives-K23.md:306-312`) | `E206` is `blocked` on two refusals and on `E205` (`docs/elements/specs/E206-keccak-sponge-SPEC.md:99-129`); `:675` is `ruled` 2026-10-06, option L (⚑ CP-92: read `unreviewed` until 2026-11-22). The encoders return `Bytes` whatever the state carrier, and nothing in this module names a state | agrees: no step here waits on `E206` or `:675` |

- **Constraints carried into §3:** decimal tags with hex comments; the general
  `left_encode` with its loop stopped at 8 bytes; `dm-`-prefixed helpers;
  `TagLen` as `x-tag`'s field sum; a second fixture holds one total `case` per
  sum; the gate script and its phase line in one commit.
- **Refusals:** none.

## 3. Change plan (ordered, commit-sized)

Both steps touch `lib/crypto/domain.chiral` or `tools/test/`, outside the
compiler's closure (§2), so `docs/definitions/working-discipline.md`'s
generations clause does not reach them: no compiler is rebuilt or promoted. Each
step re-runs the closure count and expects 0. Each module mutant runs in a
scratch `lib/` copy, `tools/test/crypto.sh:55-61`.

**Sequencing, no blocker.** `E205` step 1 committed phase 38 at `82f6ce0`, so
`tools/test/run-tests.sh` holds no uncommitted phase line. Step 1's `run_phase 40`
line may land before `E206`'s 39: `run_phase` dispatches in file order and checks
no contiguity (`tools/test/run-tests.sh:125-137`).

### Step 1: the module and the byte checks. Builds on today's tree
- **Target:** new `lib/crypto/domain.chiral`; new `tools/test/domain.sh`; one
  line `run_phase 40 "the use label (E207)" domain.sh` in `tools/test/run-tests.sh`.
- **Change:**
  - `(module crypto/domain (cat A) (alt upper))`, importing `prelude/prelude`
    only.
  - Five field sums (⚑ CP-108, §10; four before): `(data Aud () (a-hop) (a-holder) (a-asker))`, `(data RStep () (rs-node) (rs-next))` (⚑ CP-92, §6), `(data LogKey () (lk-start) (lk-seal) (lk-mac))` (⚑ CP-103, §8), `(data NonceMode () (nm-duplex) (nm-chacha) (nm-parent))` (⚑ CP-108, §10) and
    `(data TagLen () (t64) (t128))`, with `aud-ix` giving 0, 1, 2 and
    `tag-bits` giving 64, 128, and `rs-ix` giving 0, 1, and `lk-ix` giving 0, 1, 2 (⚑ CP-103), and `nm-ix` giving 0, 1, 2 (⚑ CP-108).
  - The three sums: `DigestUse` with `g-commit`, `g-seam-name`, `g-log-link`, `g-log-agg` (⚑ CP-103); `DeriveUse` with
    `d-link`, `d-route`, `d-slice (aud Aud)`, `d-epoch`, `d-commit`, `d-ratchet (pos RStep)`, `d-log (k LogKey)` (⚑ CP-103), `d-epoch-mode (m NonceMode)`, `d-child (m NonceMode)` (⚑ CP-108, §10); `DuplexUse` with `x-seal (tlen TagLen)`,
    `x-tag (tlen TagLen)`, `x-keystream`, `x-wrap`, `x-name` (⚑ CP-83, CP-92, CP-103 below).
  - `left-encode (-> I64 Bytes)`, AUSP800185:458-466 for any non-negative
    `I64`, over `dm-b1`, the one-byte helper, and a width loop that stops at 8
    bytes: a loop with no stop never returned at 2^56 (§2).
  - `digest-bits`, `derive-bits`, `duplex-bits`, each `(-> <Sum> I64)` by a
    total `case`, carrying the table's `L`: 512, 192, 512, 128; 256, 256, 256, 256, 256, 256, 256, 256, 256 (⚑ CP-103; CP-108 adds the last two); `tag-bits t`,
    `tag-bits t`, 0, 128, 128.
  - `enc-digest`, `enc-derive`, `enc-duplex`, each `(-> <Sum> Bytes)` by a total
    `case`: the arm's tag through `dm-b1`, then `left-encode` of the sum's length
    function, then for `d-slice` one byte of `aud-ix`, for `d-ratchet` one byte of `rs-ix`, for `d-log` one byte of `lk-ix` (⚑ CP-103), and for `d-epoch-mode` and `d-child` one byte of `nm-ix` (⚑ CP-108). Tags in decimal with hex
    comments, 0, 1, 5, 6; 64, 65, 66, 68, 69, 70, 71, 72, 73; 128, 129, 130, 131, 132 (⚑ CP-103; CP-108 adds 72 and 73, `0x48` and `0x49`). 67 (`0x43`) stays unwritten, `d-stage s`'s, and 2 to 4 (`0x02` to `0x04`) stay unwritten, `K6`'s (§8).
  - The fixture, inline in the gate as `tools/test/crypto.sh:92-140` does,
    prints each label's bytes in one `==BEGIN label==` block per arm and field
    value, twenty-nine blocks (⚑ CP-108, §10; twenty-three at CP-103, eighteen before), and `left-encode` at 0, 64, 128, 192, 255, 256, 512,
    65535, 65536, 2^56 − 1, 2^56 and 2^63 − 1, the last three spelled in
    decimal. The fixture runs under `timeout`, so a width loop that never
    returns reads red instead of holding the suite.
- **Gate rows:** P1, C1, G1 to G5 of §4, mutants M1 to M6, M9 to M15, M17 to M19 of §8, M21 to M24 of §9, and M25 to M28, M31 and M32 of §10 (⚑ CP-103, §9, §10).
- **Size:** M. The module about 60 lines, measured from the 45-line probe plus
  comments; the gate about 220 lines on `tools/test/keccak-p.sh`'s layout; one
  phase line.
- **Waits on:** no element; the order holding the crypto lane until memopts finishes (⚑ CP-83).

### Step 2: the compile rows. Builds on today's tree; waits on step 1
- **Target:** `tools/test/domain.sh` only.
- **Change:**
  - N1: three scratch programs that must fail to load, each handing one sum's
    function an arm of another: `(enc-digest d-link)`, `(enc-derive (x-seal t128))`,
    `(enc-duplex g-commit)`. Each row reads the diagnostic, `<arm> checked
    against a different data type`, and each has a positive twin that compiles.
  - N2: a second fixture holds `cov-digest`, `cov-derive`, `cov-duplex`, each a
    total `case` over its sum returning the arm's block count, and prints their
    sum over one value of each arm. The row asserts the fixture compiled and the
    printed count is 29 (⚑ CP-108, 4 + 18 + 7; 23 at CP-103, 18 before), equal to G1's block count. It stands apart from step
    1's fixture, which holds no `case` over a sum, so an arm added to a sum
    reddens N2 and leaves G1 to G5 scored. N3, the closed field of `d-ratchet`, is §6's, its `d-log` programs §8's (⚑ CP-103), and its `d-epoch-mode` and `d-child` programs §10's (⚑ CP-108).
- **Gate rows:** N1, N2 of §4 and N3 of §6, mutants M7, M8, M16, M20 of §8, and M29 and M30 of §10 (⚑ CP-103, CP-108).
- **Size:** S, about 80 gate lines.
- **Waits on:** step 1.

## 4. Conformance gate

The design's four checks (`docs/arcs/parts/crypto-primitives-K23.md:297-305`)
are G1 to G4. G5, N1, N2 and §6's N3 are added here: G5 measures the budget `E206` step
5 asserts, N1 the type refusal the call rests on (`:142-145`), N2 the
enumeration G3 quantifies over. The fixture prints and asserts nothing; bash
asserts.

| row | checks | mutant |
|---|---|---|
| P1 | AUSP800185's sha256 equals its `.meta`, and `:469` reads `yield 10000000 00000000` | none; a pin row |
| C1 | `chirality_blob_file "lib:prog" prog/compiler.prog \| grep -c '(module crypto/'` prints 0 | none; a measurement |
| G1 | each of the twenty-nine blocks (⚑ CP-108; twenty-three at CP-103, eighteen before; `g-log-link`, `g-log-agg` and `d-log k` from §8's table, `docs/arcs/parts/crypto-primitives-K63.md:479-483`; `d-epoch-mode m` and `d-child m` from §10's, `docs/arcs/parts/crypto-primitives-K30.md:793-796`) equals the bytes bash builds from the design table's `T`, `L` and `F` columns (`:181-189`), and for `d-epoch` and `x-name` the note's (`:192`), for `d-commit` and `x-seal t` `K19`'s (`docs/arcs/parts/crypto-primitives-K19.md:204-206`, `:253`, `:564-565`), for `d-ratchet p` §6's (`docs/arcs/parts/crypto-primitives-K35.md:628-634`), with its own `left_encode` | M1 to M6, M9 to M15, M17 to M19, M21 to M28, M31, M32 (⚑ §9, §10) |
| G2 | `left-encode 0` equals P1's line read bit 0 first (AUSP800185:408-409), `01 00`; 256, 65536, 2^56 and 2^63 − 1 equal the literals `2 1 0`, `3 1 0 0`, `8 1 0 0 0 0 0 0 0` and `8 127 255 255 255 255 255 255 255`, read from the definition at AUSP800185:461-466, which fix the digit order and the top width apart from bash's own `left_encode`; all twelve values equal bash's `left_encode` | M3 |
| G3 | twenty-nine blocks, and no block equals or begins another, over all 812 ordered pairs (⚑ CP-108; twenty-three and 506 at CP-103, eighteen and 306 before) | M1, M2, M9, M11 to M15, M17 to M19, M25 to M28 (⚑ §10) |
| G4 | `DigestUse` tags in 0 to 63, `DeriveUse` in 64 to 127, `DuplexUse` in 128 to 191, none in 192 to 255, and none at a held tag, 2 to 4 or 67 (`:108`; ⚑ §9) | M4, M10, M24 (⚑ §9) |
| G5 | every block is 3 to 5 B, so `103 − max` is at least 98 | M3, M6 |
| N1 | the three cross-sum programs fail with the `checked against a different data type` diagnostic naming the arm; their twins compile | M7 |
| N2 | the second fixture compiles with its three total `case`s and prints 29 (⚑ CP-108; 23 at CP-103, 18 before); N3's row is §6's | M8 |

Mutants, each a `sed` over the scratch copy, refused when it changes nothing:

- **M1** `d-route`'s tag 65 made 64: `d-link` and `d-route` print one string. G3
  and G1 go red.
- **M2** `d-slice`'s field byte dropped: three `d-slice` blocks print one
  string. G3 and G1 go red.
- **M3** `left-encode`'s length byte `O0` omitted. G2 goes red, and G1, and
  G5: `g-seam-name` prints `1 192` and `x-seal t128` `128 128`, two bytes each. The
  tags still differ, so G3 and G4 hold.
- **M4** `x-wrap`'s tag 131 made 63, into the digest quarter. G4 goes red, and
  G1.
- **M5** `g-seam-name`'s length 192 made 512, `g-commit`'s. G1 alone goes red;
  the tags still differ, so G3 and G4 hold. This is the mutant that shows G1
  reads `L`.
- **M6** `d-slice`'s field byte written twice. G5 goes red, and G1.
- **M7** `enc-digest` declared over `DeriveUse` with its body handed to
  `enc-derive`, Shape A's admission at one entry. `(enc-digest d-link)` compiles,
  so N1 goes red. Step 1's fixture hands `enc-digest` the `DigestUse` arms and
  fails to load under M7, so M7 is scored on N1's six programs alone, with G1
  to G5 unscored.
- **M8** an arm added to `DigestUse` (a fifth since CP-103; ⚑ §9) with its length and its encoder case,
  so the module still loads. The second fixture's `cov-digest` is refused,
  `load: non-exhaustive case`, as probe N2 measured, and N2 goes red on that
  diagnostic. Step 1's fixture still loads and prints its twenty-nine blocks (⚑ §9, §10), so G1
  to G5 hold: the new arm is unprinted, which is the hole N2 closes.

- **Baseline:** no `lib/crypto/domain.chiral`, no `tools/test/domain.sh`, no
  phase 40.
- **Expected:** after step 1, phase 40 prints P1, C1 and G1 to G5 `ok` and M1 to
  M6, M9 to M15, M17 to M19, M21 to M28, M31 and M32 (⚑ §9, §10) each red where the tables say; after step 2, N1 to N3 `ok` and M7, M8, M16, M20, M29, M30 red (⚑ CP-103, CP-108).
  `registration.sh` stays green.
- **Named phase:** "the use label (E207)", `domain.sh`, phase 40.
- **Done when:** `tools/test/domain.sh` prints every row `ok` with all thirty-two (⚑ §10; twenty-four at §9, twenty at CP-103, sixteen before)
  mutants run and each reddening its rows, and `run-tests.sh` dispatches it as
  phase 40.

## 5. Residue and links

- **Deliberately unbuilt:**
  - the label at the entry points: `E206` steps 2, 3 and 5
    (`docs/elements/specs/E206-keccak-sponge-SPEC.md:152-198`), which import
    `crypto/domain`; once it lands they wait on their own blockers alone; the hand-off reads under either answer to `records/author-calls.md:675`
    (`docs/arcs/parts/crypto-primitives-K23.md:306-312`);
  - `E206` step 4's row, `digest` handed a `DeriveUse` fails to elaborate:
    `E206`'s, N1 here measures the same refusal on the encoders;
  - the duplex's placement of the label: `K19` (`:225-234`), which receives
    `DuplexUse` as built;
  - each arm's final length: `K27` (`:259`);
  - the tree's node labels: `K6` (`:261`), six arms and the field sum `Band`, each landing at `K6`'s mint (⚑ below), with tags 2 to 4 held unwritten for its three `DigestUse` arms (`:108`, `:153`; ⚑ §8, §9);
  - a derivation context's fields and their framing past one field, `encode_string`
    on all but the last (`:173-175`): `K35` (`:262`), minted as `E216`; and `E216`'s arm `d-stage s`, waiting on the stage set's row, `key-custody/KC99` (⚑ CP-72, CP-92 below);
  - a label as an erased index on keyed output: `K36` (`:263`), with the limit
    below;
  - the module's position class: `K33` (`:264`);
  - an export form that keeps a constructor inside its module: GAP-28
    (`records/lenses/gaps.md:383`), and PRB-112 for the reach of a module later
    in the blob (`records/lenses/problems.md:1574`). Until it exists the label
    types separate the entry points only, as the catalog row states;
  - hex tag literals: `SY6` under `records/author-calls.md:626`. A respelling is
    a source change outside the closure and owes no generations. Under the
    same ruling `0x40` is a `Bits 8` and no conversion is implicit, so the
    respelling also moves `dm-b1`'s argument to `Bits 8` or names a view to
    `I64` at each tag;
  - the bank for domain separation the design reported owed
    (`docs/arcs/parts/crypto-primitives-K23.md:41-45`): no home named.
- **Follow-on:** roster rows `K19`, `K27`, `K6`, `K35`, `K36`, `K33`, `K48`
  (`K48`'s encoding and generator become a field of their arm,
  `docs/arcs/parts/crypto-primitives-K23.md:205-206`); `E206`, already minted.
- **Related:** [[arcs/parts/crypto-primitives-K23]], [[arcs/crypto-primitives-arc]],
  [[translations/keccak-sponge]], [[elements/specs/E206-keccak-sponge-SPEC]],
  [[elements/specs/E205-keccak-p-1600-nr-five-SPEC]].

⚑ **AMENDED 2026-10-15 against `records/author-calls.md:692`, ruled (c), keyed
by layer.** `:206` named `K6`'s labels in one residue line, as `DigestUse`
arms. Under (c) `crypto-primitives/K6` claims six arms by the extension rule
(`docs/arcs/parts/crypto-primitives-K23.md:211-214`): `DigestUse` `g-leaf`
`0x02`, `g-node` `0x03`, and `g-root` `0x04` at 192 bits, `04 01 C0`
(`docs/arcs/parts/crypto-primitives-K6.md:413-415`); `DuplexUse` `x-leaf` and
`x-node` at 128 bits, `T 01 80`, and `x-root b`, `T 01 80 b` (`:430-432`).
`x-root`'s field is the closed sum `Band`, arms `b-sealed` and `b-open`
(`:333-338`), typed as `x-tag`'s `TagLen` is (`:57` here) and encoded as
`d-slice`'s `Aud` is, one `F` byte (§3 step 1). This SPEC builds none of the
six before `K6` mints, on four facts read 2026-10-15:

- `K6` is designed, unminted and blocked on `records/author-calls.md:693`,
  `unreviewed`. `g-leaf`'s and `g-node`'s `L` is 512 at a 64 B chaining value
  or 384 at 48 B, so their bytes are `02 02 02 00` or `02 02 01 80` and
  `03 02 02 00` or `03 02 01 80` (`docs/arcs/parts/crypto-primitives-K6.md:413-414`),
  and which pair is written waits on that call.
- `Band` has no code per arm: `docs/arcs/parts/crypto-primitives-K6.md:432`
  gives `b` one byte and assigns neither arm a value. Its value per kind of site
  is a column of `E212`'s site table, which holds none
  (`docs/arcs/parts/crypto-primitives-K27.md:139-154`). When built, `Band` is
  declared in this module beside `TagLen`, since `crypto/domain` imports
  `prelude/prelude` alone and the encoder cases over it.
- The three `DuplexUse` tags are unassigned until mint. `x-name` holds `0x84`
  in the design (`docs/arcs/parts/crypto-primitives-K23.md:192`), and
  `crypto-primitives/K45`'s `x-cache` and `crypto-primitives/K26`'s peel arm
  each claim a `DuplexUse` tag too
  (`docs/arcs/parts/crypto-primitives-K45.md:307`;
  `docs/arcs/parts/crypto-primitives-K26.md:225`). Each takes the next free tag
  past `0x84` in the order the rows mint, so this SPEC assigns none.
- The deferral rule binds an `E#` and admits a roster row
  (`docs/definitions/working-discipline.md:76-83`), so `K6`, `K45` and `K26`
  are named here as rows.

The arms land by a revisit of this SPEC at `K6`'s mint: three `DigestUse` and
three `DuplexUse` arms, `Band` with a code per arm, each length function and
encoder case, and every count the gate holds, G1's blocks, G3's pairs, G4's
quarters and N2's total, rerun over the larger set. §3 is unchanged and no step
waits on `K6`.

⚑ **AMENDED 2026-10-15 against CP-28 (`records/crypto-primitives.md`), recorded as CP-72,
the three arms the design's table note adds (`docs/arcs/parts/crypto-primitives-K23.md:192`).**
§1, §3, §4 and §5 held nine arms and twelve strings, G3 over 132 ordered
pairs, N2 at 12 and eight mutants, and named none of `x-name`, `d-epoch` or
`d-stage s`. Two land in step 1 and one is held, read 2026-10-15:

| sum | arm | T | L | F | bytes, decimal | owner | consumer |
|---|---|---|---|---|---|---|---|
| `DuplexUse` | `x-name` | 132 (`0x84`) | 128 | none | `132 1 128` | `E217`, `docs/arcs/parts/crypto-primitives-K5.md:194`, `:269` | `E244` step 3, `name` at 16 B with N `enc(x-name)` alone (`docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:177-178`) |
| `DeriveUse` | `d-epoch` | 68 (`0x44`) | 256 | none | `68 2 1 0` | `E216`, `docs/arcs/parts/crypto-primitives-K35.md:238-242`, `:269` | `crypto-primitives/K30`'s epoch key under R2 (`docs/arcs/parts/crypto-primitives-K30.md:197-201`) |
| `DeriveUse` | `d-stage s` | 67 (`0x43`) | 256 | `s`, the stage set's index | `67 2 1 0 s` | `E216`, `docs/arcs/parts/crypto-primitives-K35.md:238` | held |

- `x-name` waits on nothing. Its tag is the design's, so the earlier ⚑'s
  "`x-name` holds `0x84` in the design" is now written here; the tags past
  `0x84` still go in the order their rows mint.
- `d-epoch` was conditional on `K30`'s R2 (`docs/arcs/parts/crypto-primitives-K35.md:242`).
  `records/author-calls.md:682` is `ruled` since 2026-10-14 with a wire
  session taking a fresh epoch per open, R2, so the arm is written and keeps
  `0x44`. Under `docs/arcs/parts/crypto-primitives-K19.md:564-565` that puts
  `d-commit` at `0x45`; `d-commit` is `E244`'s owed revisit of this SPEC and
  is not written here (⚑ written since 2026-11-22, CP-83).
- `d-stage s` is held. Its field is a closed sum over the boot chain's stages,
  and that set has no owner: `docs/arcs/parts/crypto-primitives-K35.md:270`
  carries it as "owed, unrostered". The encoder cases over the field, so the
  arm has no bytes until the sum exists. The deferral rule admits a roster row
  (`docs/definitions/working-discipline.md:76-83`) and none holds the stage
  set, so the hold names `E216` as the arm's owner and the stage set's row as
  unopened. Tag 67 stays unwritten for it, as the design assigns and as
  `K19`'s byte for `d-commit` assumes. It lands by a revisit of this SPEC once
  a roster row owns the set: one `F` byte, at most 256 values, `d-stage`'s
  length case and encoder case, and G1, G3 and N2 rerun at 29 + n strings (⚑ §10; 23 + n before CP-108, 18 + n before CP-103, 14 + n before CP-83, 16 + n before CP-92). ⚑ *CP-92: the row is `key-custody/KC99`, opened 2026-11-22 (§6).*

The bytes are read from the definition, not probed: E1 printed
`left_encode(256)` as `2 1 0` and `left_encode(128)` as `1 128` inside
`d-link` and `x-seal` (§2), and both new arms are field-free arms of those
forms. Tags 68 and 132 are each held by one string, and the two shared tags,
66 (`d-slice`) and 129 (`x-tag`), are unchanged, so no block equals or begins
another over the 182 ordered pairs; CP-28's enumeration covered all 270
strings at a full stage set. The longest block stays 5 B, so G5 and the 98 B
context hold. Each tag sits in its quarter, so G4 holds. Step 1 still waits on
nothing. The two mutants step 1 gains:

- **M9** `x-name`'s tag 132 made 129: `x-name` prints `129 1 128`, `x-tag
  t128`'s string, the aliasing `docs/arcs/parts/crypto-primitives-K5.md:194-198`
  gives `x-name` its own arm against. G3 and G1 go red; G4 and G5 hold.
- **M10** `d-epoch`'s tag 68 made 67, `d-stage s`'s held tag: no other block
  holds 67, so G3 and G5 hold, and G1 and G4's held-tag clause go red (⚑ §9). This is the mutant
  that shows G1 reads `d-epoch`'s tag from the design and not from uniqueness
  alone.

⚑ **AMENDED 2026-11-22 against `crypto-primitives/K19` Q9
(`docs/arcs/parts/crypto-primitives-K19.md:253`) and K-com
(`:204-206`), recorded as CP-83.** §1, §3 and §4 wrote `x-seal` field-free at
128 (`:97-98`, `:103-104`), named no `d-commit`, and held eleven arms, fourteen
strings, G3 over 182 ordered pairs, N2 at 14 and mutants M1 to M10. `K19` Q9
puts `x-seal` on `TagLen`, run as Motorist's τ ∈ {64, 128} (KEYAKV2:659), so a
64-bit seal is an independent output and no prefix of the 128-bit one, by
`K23`'s configuration rule (`docs/arcs/parts/crypto-primitives-K23.md:196-202`).
K-com, ruled at `records/author-calls.md:701`, gives the lock and compartment
seals a 32 B block from `E206`'s `derive` under a `DeriveUse` arm of its own,
`d-commit`, `L` = 256; with `d-epoch` written its tag is `0x45`
(`docs/arcs/parts/crypto-primitives-K19.md:564-565`). The amended
`docs/arcs/parts/crypto-primitives-K27.md:142`, `:145`, `:147` and `:152` read
the same two changes, and `E212`'s sixteen values (its §2 `:55`) are this
SPEC's sixteen strings. ⚑ *CP-92: eighteen since 2026-11-22; `E212` owes the two `d-ratchet` values (§6).* ⚑ *§9: twenty-three since CP-103; `E212` owes five more (§9).*

| sum | arm | T | L | F | bytes, decimal | owner | consumer |
|---|---|---|---|---|---|---|---|
| `DuplexUse` | `x-seal t` | 128 (`0x80`) | `tag-bits t`: 64 or 128 | none, `t` read by `L`, as `x-tag` | `128 1 64`, `128 1 128` | `E244`, `docs/arcs/parts/crypto-primitives-K19.md:253` | `E244` step 4's `seal` and `open`; `E212`'s step 4 rows |
| `DeriveUse` | `d-commit` | 69 (`0x45`) | 256 | none | `69 2 1 0` | `E244`, `docs/arcs/parts/crypto-primitives-K19.md:204-206`, `:564-565` | `E244`'s `seal-committed` and `open-committed`, through `E206`'s `derive` (`docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:213`) |

`x-seal t128` keeps the string the field-free arm printed, `128 1 128`, so
every 128-bit seal's bytes are unchanged. The two `x-seal` strings share their
tag and length and differ at byte 3, as `x-tag`'s pair does (§2 `:57`); tag 69
is held by one string. Twelve arms and sixteen strings (thirteen and eighteen since CP-92, §6; sixteen and twenty-three since CP-103, §8): G1 at 16 blocks, G3
over 240 ordered pairs, N2 at 16. The longest block is still `d-slice` at 5 B,
`d-commit` 4 B and `x-seal t` 3 B, so G5 and the 98 B context hold; 69 sits in
`DeriveUse`'s quarter, so G4 holds. The bytes are read from the definition:
E1 printed `left_encode(256)` as `2 1 0` and `left_encode(64)` and `(128)` as
`1 64` and `1 128` (§2 `:56`). N1's second program hands `enc-derive` the
applied arm, `(enc-derive (x-seal t128))`: a probe of 2026-11-22 over these
sums refused `(derive-bits (x-seal t128))`, a function over `DeriveUse` as `enc-derive` is, `load: x-seal checked against a different data type`, the
diagnostic N1 reads, and its twin compiled and read `x-seal t64`'s length as
64 through the field. M3's `x-seal t64` prints `128 64` under the omitted `O0`,
still apart from `x-seal t128`'s `128 128`. Step 1 still waits on nothing. The
two mutants step 1 gains:

- **M11** `duplex-bits`'s `x-seal` case returns 128 whatever `t`: `x-seal t64`
  prints `128 1 128`, `x-seal t128`'s string, so a 64-bit seal is the prefix
  of the 128-bit one again, the relation `K23`'s configuration rule puts the
  tag length in the label to break. G3 and G1 go red; G4 and G5 hold.
- **M12** `d-commit`'s tag 69 made 68: `d-commit` prints `68 2 1 0`,
  `d-epoch`'s string, so the key-committing block and an epoch key over one key
  and context are one output. G3 and G1 go red; G4 and G5 hold.

The arms owed to this SPEC, read 2026-11-22:

- `x-name` 132 (`0x84`): present in step 1 since CP-72 (`:98`, `:278`).
- `d-epoch` 68 (`0x44`): present in step 1 since CP-72 (`:97`, `:279`).
- `x-seal t` and `d-commit`: added by this amendment.
- `K6`'s six arms, `DigestUse` `g-leaf`, `g-node`, `g-root` and `DuplexUse`
  `x-leaf`, `x-node`, `x-root b` with `Band` as `x-root`'s field: still owed to
  `K6`'s mint, as `:230-268` state. `crypto-primitives/K6` reads `designed`,
  `unminted`, and `records/author-calls.md:693`, which fixes `g-leaf`'s and
  `g-node`'s `L`, reads `unreviewed`.
- `d-stage s` 67 (`0x43`): still held. The boot chain's stage set is "owed,
  unrostered" (`docs/arcs/parts/crypto-primitives-K35.md:270`) and no roster
  row holds it, so the arm has no field sum to case over. ⚑ *CP-92: `key-custody/KC99` holds the set since 2026-11-22, `open`; the arm waits on it (§6).*

Neither step waits on `E206`. The encoders return `Bytes` and name no sponge
state (§2 `:66`); `d-commit`'s bytes need no `derive`, and what waits on
`E206` is its consumer, `E244`'s committing pair. `E206` is `blocked` on
`enforcement/N53` (`E331`, specced) and `enforcement/N54` (`open`, no design).
Steps 1 and 2 still wait on the order that holds the crypto lane until the
memopts track finishes, and the gate's file kind is
`records/author-calls.md:698`'s, a trigger of its own
(`docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:65`).

This SPEC is ahead of its design on two arms (three since CP-92: `d-ratchet p`, §6; four since CP-103, §8). The `K23` design's table still
writes `x-seal` field-free at 128 (`docs/arcs/parts/crypto-primitives-K23.md:186`)
and holds no `d-commit` (`:177-192`). Both changes rest on `K19`
(`docs/arcs/parts/crypto-primitives-K19.md:204-206`, `:253`, `:564-565`), which
names the `E207` revisit as owed, and the design's own configuration rule
(`docs/arcs/parts/crypto-primitives-K23.md:196-202`) is what puts `TagLen` in
the label. A `revisit` of the `K23` design's table is owed, and it moves no byte
written here. Also owed and not this SPEC's to settle: the gate's file kind
under `records/author-calls.md:698`, whose revisit may move step 1's and step
2's gate from `tools/test/domain.sh` to the ruled form.

⚑ **AUDITED 2026-11-22, SPEC level, bounded re-audit after CP-83. PASS after 5
fixes.** Region: `:97-98`, `:103-108`, N1, G1, G3, N2, M11, M12, `:319-386`, and
the earlier lines they made false.

- **Citation truth.** Re-read at source: `records/author-calls.md:701` `ruled`,
  a 32 B commitment through `E206`'s `derive` under a `DeriveUse` arm of its own;
  `:670` (`g-commit`, 64 B) and `:673` (the suffix as published) `ruled`; `:637`
  `ruled`, the tag rule `TagLen` carries; `:693` `unreviewed`.
  `docs/arcs/parts/crypto-primitives-K19.md:253` is Q9, `x-seal` on `TagLen`;
  `:204-206` names `d-commit` at `L` = 256; `:564-565` puts it at `0x45` with
  `d-epoch` written. `docs/arcs/parts/crypto-primitives-K27.md:142`, `:145`,
  `:147`, `:152` read the two changes; `E212`'s `:55` reads sixteen values.
  `docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:213` is
  `seal-committed` over `derive(d-commit, …)`. `enforcement/N53` reads
  `specced`, `E331`, and `N54` `open`, `unminted`
  (`docs/arcs/enforcement-arc.md:607-608`); `E206` reads `blocked`. FIX: `:351`
  said a probe refused `(enc-derive (x-seal t128))`; the revisit's probe ran
  `(derive-bits (x-seal t128))`, the same refusal over a `DeriveUse` function,
  and the line now says so. A rerun with `enc-derive` queued behind the
  containment cap and was dropped.
- **Arithmetic.** Counted from `:96-108`: `DigestUse` 2 arms, 2 strings;
  `DeriveUse` 5 arms, 7 strings; `DuplexUse` 5 arms, 7 strings; twelve arms,
  sixteen strings, 16 × 15 = 240 ordered pairs. Every string recomputed from
  AUSP800185:458-466 matches `:338-339` and `:56`; no string equals or begins
  another; lengths 3 to 5 B; each tag in its quarter. The twelve `left-encode`
  values of G2 recompute to `:54`'s and `:151`'s literals. M3, M11 and M12
  redden the rows `:164-166` and `:357-363` name and hold the rest.
- **Code-forces honesty.** No new target is asserted; the field arm reuses
  `x-tag`'s measured form (`:57`). The SPEC ahead of its design was unstated:
  FIX at `:25` and the paragraph above.
- **Plan sizing.** Step 1 gains two arms and two mutants, still one commit;
  no step touches the compiler's closure. FIX: `:26` and `:119` read "wait on
  nothing" against `:383-384`; both now state the crypto lane's hold as the
  wait.
- **Gate soundness.** M11 and M12 each change one token and each redden G3
  and G1; N2's total, 2 + 7 + 7, is 16. FIX: `:300` read `14 + n`, now `16 + n`.
- **Residue.** Every `E#` named is minted. `K6`'s six arms and `Band` are owed
  to `K6`'s mint (`:370-374`), `d-stage s` held for an unrostered stage set
  (`:375-377`), each with its reason.
- **Tripped over, outside the region.** `:66` (§2, measured 2026-10-03) reads
  `records/author-calls.md:675` `unreviewed`; it is `ruled` since 2026-10-06.
  The row's verdict, no step waits on `E206` or `:675`, stands.
- **Prior art.** Unchanged from CP-83: KMAC's `right_encode(L)` (AUSP800185:755,
  `:788`) puts the output length in the input; FD-95 and FD-101. No query run.

Lines 1 to 318 keep their numbers. Lines edited in place: `:25`, `:26`, `:119`,
`:300`, `:351`.

## 6. Revisit, 2026-11-22: against the serial edge (CP-92)

The trigger is `records/author-calls.md:684`, `ruled` 2026-10-14, option (b),
serial edges where a profile names them, as `docs/arcs/parts/crypto-primitives-K35.md`
§8 designs them (`:471-697`), its item 5 the label (`:628-639`), re-audited
PASS in its §9 (`:718`), which names this revisit as owed (`:757`, `:772`).
The `E216` SPEC's steps 4 and 5 write the arm and wait on it
(`docs/elements/specs/E216-derivation-hierarchy-key-held-by-SPEC.md:87`,
`:249-253`, `:265`, `:282-286`). One `DeriveUse` arm joins step 1:

| sum | arm | T | L | F | bytes, decimal | hex | owner | consumer |
|---|---|---|---|---|---|---|---|---|
| `DeriveUse` | `d-ratchet p` | 70 (`0x46`) | 256 | `p`, the closed sum `RStep`: `rs-node` 0, `rs-next` 1 | `70 2 1 0 0`, `70 2 1 0 1` | `46 02 01 00 00`, `46 02 01 00 01` | `E216`, `docs/arcs/parts/crypto-primitives-K35.md:628-634` | `E216` step 4's `ratchet`: `rs-node` for the step's node over the parent's bytes and an empty context, `rs-next` for the successor over the parent's bytes and `x` (`docs/elements/specs/E216-derivation-hierarchy-key-held-by-SPEC.md:248-251`) |

- **The tag.** `0x46` is the next free `DeriveUse` tag past `d-commit`'s
  `0x45` (`:339`), inside the quarter 64 to 127 (`:153`). 67 stays unwritten
  for `d-stage s`. No design, SPEC or record claims `0x46` for another arm
  (grep of `docs/`, `records/`, `.planning/`, 2026-11-22).
- **The length.** 256, a derived key of 32 B: the derived-key row of `E212`'s
  site table (`docs/elements/specs/E212-output-length-security-parameter-every-SPEC.md:128`)
  and `K35`'s C5, every `DeriveUse` arm at 256 bits
  (`docs/arcs/parts/crypto-primitives-K35.md:219`).
- **The field.** `RStep` is a closed two-arm sum, declared beside `Aud` and
  `TagLen`, and its byte is `rs-ix`'s, encoded as `d-slice`'s `Aud` is. A
  third value would be a third child of one parent under one label, which no
  step names, so it has no spelling. Measured 2026-11-22 on the released
  `bin/chirality-bin`, over a scratch module of `Aud`, `RStep`, `DeriveUse`
  with five of its arms and `enc-derive` (its length bytes written as the
  literal `2 1 0`, not the general `left-encode`): probe r1,
  `(enc-derive (d-ratchet rs-node))` and `rs-next`, loads and exits 52, a
  length of 5 B and `F` bytes 0 and 1; probe r1b exits 73, the sum of 70, 2,
  1 and 0; probe r2, `(enc-derive (d-ratchet 2))`, fails `load: type
  mismatch`; probe r3, `(d-ratchet rs-third)`, fails `load: unknown name
  rs-third`; probe r4, `(enc-derive (d-slice rs-node))`, fails `load: rs-node
  checked against a different data type`, `N1`'s diagnostic. The names are
  this SPEC's, as the `E216` SPEC leaves them
  (`docs/elements/specs/E216-derivation-hierarchy-key-held-by-SPEC.md:87`):
  its `(d-ratchet 0)` reads `(d-ratchet rs-node)` and its `(d-ratchet 1)`
  reads `(d-ratchet rs-next)`. No def or data in `lib/`, `prog/` or `tools/`
  is named `RStep`, `rs-node`, `rs-next`, `rs-ix` or `d-ratchet` (grep,
  2026-11-22).
- **Distinct and prefix-free.** The two strings share `T` and `L`, differ at
  byte 5, and are both 5 B, so neither begins the other; tag 70 is held by
  these two alone, so no other string begins either or is begun by one. That
  is `K35`'s C3 under a `Ratchet` parent, whose two children differ in `p`
  (`docs/arcs/parts/crypto-primitives-K35.md:634-635`).

**The counts, recomputed** (⚑ *the set at CP-92; sixteen arms and twenty-three strings since CP-103, §8*). `DigestUse` 2 arms, 2 strings; `DeriveUse` 6
arms, 9 strings; `DuplexUse` 5 arms, 7 strings: thirteen arms, eighteen
strings, 18 × 17 = 306 ordered pairs, none equal and none a prefix of
another, by a scratch enumeration of every string from AUSP800185:458-466.
Lengths 3 to 5 B, the longest `d-slice` and `d-ratchet` at 5 B, so G5 holds and
the context keeps 98 B. 70 sits in `DeriveUse`'s quarter, so G4 holds. N2's
total is 2 + 9 + 7 = 18. G2's twelve `left-encode` values do not move. With
`d-stage s` at a full set of 256 values the code would hold 274 strings, its
tag 67 held by it alone. The mutants are M1 to M16. The counts at `:333-334`,
`:344-345` and the audit record at `:419-434` are the set at CP-83, dated.

**Gate rows and mutants.** G1 and G3 read the two new blocks (`:150`, `:152`).
Step 1 gains three mutants and step 2 one row and one mutant:

- **M13** `rs-ix`'s `rs-next` case returns 0: `d-ratchet rs-next` prints
  `70 2 1 0 0`, `rs-node`'s string, so the step's node equals the successor,
  the key `work` uses is the key carried forward, and the step's one-wayness
  is gone (`docs/arcs/parts/crypto-primitives-K35.md:634`). G3 goes red on the
  equal pair, and G1; G4 and G5 hold.
- **M14** `d-ratchet`'s tag 70 made 69: both blocks print `69 2 1 0 p`, and
  `d-commit`'s `69 2 1 0` begins each. No two blocks are equal, so G3 goes red
  on its prefix clause alone, and G1; G4 and G5 hold. `enc(u) || m` then no
  longer determines `u` (`docs/arcs/parts/crypto-primitives-K23.md:164-167`):
  a ratchet input reads as a commitment input whose key opens with the `F`
  byte.
- **M15** `d-ratchet`'s tag 70 made 68: `d-epoch`'s `68 2 1 0` begins both
  blocks. G3 red on the prefix clause, and G1; G4 and G5 hold.
- **N3** (step 2, compile rows) the field is closed: probes r2, r3 and r4's
  three programs each fail to load with the diagnostic quoted above, and their
  twin, `(enc-derive (d-ratchet rs-next))`, compiles (probe r1).
- **M16** `d-ratchet`'s field declared `(pos I64)`, its encoder case writing
  `pos` through `dm-b1`: `(enc-derive (d-ratchet 2))` compiles and prints a
  third string, `70 2 1 0 2`, so N3 goes red. Step 1's fixture and N2's hand
  `d-ratchet` an `RStep` arm and fail to load under M16, so it is scored on
  N3's programs alone, as M7 is on N1's.

The byte-level twin of `K35`'s check 9 mutant "the `F` byte dropped" is M13
here; check 9 itself is the `E216` SPEC's row T9.

**The stream label: no product label is owed.** The readers past `L(u)` the
`E206` SPEC names are two (`docs/elements/specs/E206-keccak-sponge-SPEC.md:358`,
`:403-416`, `:461`): check 5's 512-byte prefix read, a gate's vector check,
and the product `squeeze`'s count, a surface no consumer calls. Every
consumer of the unkeyed sponge in the tree reads a fixed length: `K50`'s
commitment squeezes 64, `g-commit`'s (`docs/arcs/parts/crypto-primitives-K50.md:141`);
`E216`'s edges and `E244`'s committing block read 32 B through `derive`;
the seam name reads 24 B under `g-seam-name`; `crypto-primitives/K12`'s four
oracles, unminted and `blocked`, each read a length its parameter set fixes,
H1 24 B per coefficient (`docs/arcs/parts/crypto-primitives-K12.md:64`,
`:142-143`), and land as fixed-length arms at `K12`'s mint by the extension
rule (`:361`). The one squeeze generator named, `E246`'s pad, joins only on
`key-custody/KC89` (`docs/elements/specs/E246-one-time-key-key-material-SPEC.md:379`),
and `K55` holds none (`docs/arcs/parts/crypto-primitives-K55.md:238`). `K4`'s
"an output stream of any length" (`docs/arcs/parts/crypto-primitives-K4.md:19-21`)
names an entry and no caller. Under `records/author-calls.md:673` every use
is a label inside the message, and the extension rule writes an arm when a
use exists (`docs/arcs/parts/crypto-primitives-K23.md:209-214`); the design
already fixes a stream arm's form, `L = 0` (`:158-161`, `:198-201`), as
`x-keystream`'s (`:188`). So a `DigestUse` stream arm lands by that rule, at
`L = 0` and the next free tag, when a row names its caller, and none is owed
here now. A label written for a gate alone would add a product arm no product
calls. What the `E206` SPEC owes itself: the product `squeeze` bounded to
`L(u)`, its second option (`:413-415`), and check 5's route, from the core's
root where checks 1 to 3 run or by revisit of `K4`'s check 5 at
`docs/arcs/parts/crypto-primitives-K4.md:297`. The gap is closed on this SPEC. ⚑ *Re-audit 2026-11-22 (§7): the census holds for what is specced today. Rows whose design would reopen it by reading a length chosen at run time from the unkeyed sponge: `crypto-primitives/K34`, the memory-hard fill, `blocked`, its block fixed at 64 B so far (`docs/arcs/parts/crypto-primitives-K34.md:142`); `crypto-primitives/K25`, a KEM's rejection sampling, no design (the published sampler reads SHAKE128, which `E206` does not hold; from memory, unpinned); `key-custody/KC31`, the mask over factor answers, no design; `key-custody/KC89`, `E246`'s squeeze-class pad; and `K12`'s H1 if its parameter set leaves the coefficient count open. `E215` derives at 32 B through `derive`, and `K26` labels the keyed duplex with a `DuplexUse` arm.*

**Items still owed, read 2026-11-22.**

- `K6`'s six arms and `Band`: still owed to `K6`'s mint (`:230-268`).
  `crypto-primitives/K6` reads `designed` and unminted, and
  `records/author-calls.md:693` reads `unreviewed`.
- `d-stage s` 67 (`0x43`): waits on `key-custody/KC99`
  (`docs/arcs/key-custody-arc.md:697`), `open` and unminted, which wants the
  set as a closed sum per profile. The hold's reason, no row owning the set
  (`:291-299`, `:375-377`), is gone; the arm lands by revisit of this SPEC
  once `KC99`'s design gives that sum, at one `F` byte if it holds 256 values
  or fewer in each profile. Under a serial boot profile its one use is the
  chain's first edge (`docs/arcs/parts/crypto-primitives-K35.md:580-581`).
- The gate's file kind, `records/author-calls.md:698`, `ruled` 2026-10-04, a judge in `.chiral` modules and the `.port`s it imports (⚑ re-audit, §7: read "still owed" as though unruled): the revisit that moves steps 1 and 2 off `tools/test/domain.sh` is still owed, a trigger
  of its own (`:395-397`).
- `:66`'s reading of `records/author-calls.md:675`: done by this run, now
  `ruled` 2026-10-06, option L; its verdict, no step waits on `E206` or
  `:675`, stands.

**Ahead of the design on three points** (⚑ *four since CP-103, §8*). The `K23` design's table
(`docs/arcs/parts/crypto-primitives-K23.md:177-192`) writes `x-seal`
field-free at 128 (`:186`), holds no `d-commit`, and holds no `d-ratchet p`.
This SPEC writes all three, on `K19` (`:388-394`) and on `K35` §8 item 5. A
`revisit` of the `K23` design's table is owed, and it moves no byte written
here.

**Prior art.** Two PRF calls at inputs distinct in one byte, one for the
step's output and one for the next state: FARFREKEY:78's serial generator, as
`K35` §8 cites it; Signal's symmetric chain, which keys its message key and
its next chain key by HMAC over two distinct constant bytes; HKDF-Expand's
counter byte. Strobe's `RATCHET` and Xoodyak's `Ratchet` step in place. The
last four are from memory and unpinned (`.planning/sources/LXSIGNAL*` is
Linux's `signal.c`, not the protocol); no query ran.

The SPEC reads `draft` until a bounded SPEC re-audit of this section and the
⚑ lines it lists. Lines edited in place: `:6`, `:22`, `:25`, `:66`, `:93`,
`:95`, `:97`, `:98`, `:103`, `:107`, `:108`, `:111`, `:115`, `:131`, `:133`,
`:134`, `:141`, `:150`, `:152`, `:156`, `:181`, `:187`, `:190`, `:208`,
`:300`, `:334`, `:344`, `:377`, `:388`. Lines 1 to 445 keep their numbers.

## 7. SPEC re-audit, 2026-11-22: §6 and its in-place lines (CP-92)

**Verdict: PASS after 2 fixes.** Region: §6 (`:447-597`) and the 29 lines its
last paragraph lists, plus the earlier lines they could make false. No
author-tier FLAG.

- **Arithmetic, recomputed from the rule, not the listed bytes.** The rule is
  `docs/arcs/parts/crypto-primitives-K23.md:153` and `:162`, `F` one byte per
  field, the index of a closed-sum value. From `:93-108`: `DigestUse` 2 arms,
  2 strings (`0 2 2 0`, `1 1 192`); `DeriveUse` 6 arms, 9 strings (`64 2 1 0`,
  `65 2 1 0`, `66 2 1 0 a` for a in 0 to 2, `68 2 1 0`, `69 2 1 0`,
  `70 2 1 0 p` for p in 0, 1); `DuplexUse` 5 arms, 7 strings (`128 1 64`,
  `128 1 128`, `129 1 64`, `129 1 128`, `130 1 0`, `131 1 128`, `132 1 128`).
  Thirteen arms, eighteen strings, 18 × 17 = 306 ordered pairs. The tag is
  byte 0, so strings under distinct tags are neither equal nor prefixes; the
  four shared tags (66, 70, 128, 129) hold strings of one length that differ
  in their last byte. None equal, none a prefix; lengths 3 to 5 B; every tag in
  its quarter; N2 = 18; `d-stage s` at 256 values gives 18 + 256 = 274. Every
  printed count was checked: `:22`, `:111`, `:131`, `:150`, `:152`, `:156`,
  `:181`, `:190` (sixteen mutants, M1 to M16), `:300`, `:494-502` are current;
  `:272`, `:307`, `:323-324`, `:333-334`, `:344-345`, `:419-434` state an
  earlier set and are dated or carry a ⚑.
- **The field's encoding.** Admitted by the rule: `RStep` is `F`, one byte, a
  closed-sum index, as `d-slice`'s `Aud`. `TagLen` is the exception the design
  marks, "none, `t` read by `L`" (`docs/arcs/parts/crypto-primitives-K23.md:187`),
  because its value changes `L`; `RStep`'s does not, so it must be `F`. No new
  convention.
- **Gate soundness, per mutant.** M13: two blocks equal, G3's equality clause
  and G1 (bash builds `70 2 1 0 1`). M14: `69 2 1 0` begins both ratchet
  blocks, G3's prefix clause and G1. M15: `68 2 1 0` begins both, G3's prefix
  clause and G1. G4 and G5 hold under all three. M16: step 1's fixture and
  N2's load fail on an `RStep` argument, so G1 to G5 and N2 are unscored; N3's
  `(enc-derive (d-ratchet 2))` compiles, and N3's twin `(d-ratchet rs-next)`
  now fails, so N3 reddens twice. Each of M13 to M16 is convicted. The
  re-audit re-ran probes r1, r1b, r2, r3, r4 on `bin/chirality-bin`: exit 52,
  exit 73, `load: type mismatch`, `load: unknown name rs-third`, `load: rs-node
  checked against a different data type`. A probe of M16's module, the field
  `(pos I64)` and `dm-b1 p`, compiled `(enc-derive (d-ratchet 2))` and exited
  52: 5 B with byte 4 equal to 2, the third string N3 refuses.
- **Citation truth.** At source: `docs/arcs/parts/crypto-primitives-K35.md:471`
  (§8), `:628-639` (item 5, `0x46`, `70 2 1 0 0`/`1`), `:219` (C5), `:580-581`,
  `:718`, `:757`, `:772`; `docs/elements/specs/E216-derivation-hierarchy-key-held-by-SPEC.md:87`,
  `:248-253`, `:265`, `:282-286`; `docs/elements/specs/E212-output-length-security-parameter-every-SPEC.md:128`;
  `docs/elements/specs/E206-keccak-sponge-SPEC.md:358`, `:403-416`, `:461`;
  `docs/arcs/parts/crypto-primitives-K50.md:141`; `docs/arcs/parts/crypto-primitives-K12.md:64`,
  `:142-143`, `:361`; `docs/elements/specs/E246-one-time-key-key-material-SPEC.md:379`;
  `docs/arcs/parts/crypto-primitives-K55.md:238`; `docs/arcs/parts/crypto-primitives-K4.md:19-21`,
  `:297`; `docs/arcs/key-custody-arc.md:697` (`KC99`, `open`, unminted, the
  set as a closed sum per profile). `records/author-calls.md:675` `ruled`
  2026-10-06; `:684` `ruled` 2026-10-14; `:693` `unreviewed`;
  `crypto-primitives/K6` `designed`, `unminted`. FIX: `:572` read `:698`
  "still owed" as though open; it is `ruled` 2026-10-04 and what is owed is
  the revisit that applies it, as `:384-386` and `:395-397` already say.
- **Code-forces honesty.** The one new target, a closed two-arm field, is
  measured (probes r1 to r4, re-run above); no `RStep`, `rs-node`, `rs-next`,
  `rs-ix` or `d-ratchet` in `lib/`, `prog/` or `tools/` (grep). The SPEC
  states plainly it is ahead of `docs/arcs/parts/crypto-primitives-K23.md:186`
  on three points and names the `K23` table's revisit as owed (`:25`, `:388`,
  `:578-583`).
- **Plan sizing.** Step 1 gains one arm, one field sum and three mutants, one
  commit, outside the compiler's closure; step 2 gains one row and one mutant.
- **The stream census.** Every consumer of the unkeyed sponge specced today
  reads a fixed length; the candidates that might not (`K34`, `K25`, `KC31`,
  `KC89`) are unminted and unspecified, and `K26` is keyed. FIX: `:558` now
  names them as the rows that reopen the decision.
- **Residue.** Every `E#` named is minted; `KC99`, `K6`, `K34`, `K25`,
  `KC31`, `KC89` are named as rows.
- **Tripped over, outside the region.** `:53` (§2, measured 2026-10-03) lists
  the tags of its day, 0, 1, 64, 65, 66, 128 to 131; `:108` holds today's set.
  The row's constraint, decimal with hex comments, stands.
- **Downstream, stale and owed elsewhere (not edited).**
  `docs/elements/specs/E212-output-length-security-parameter-every-SPEC.md:55`,
  `:110`, `:128`, `:314` (sixteen values; `d-ratchet`'s two 256s owed);
  `docs/banks/wire.md:870-912` (rows `d-ratchet rs-node` and
  `d-ratchet rs-next` owed after `d-commit`);
  `docs/elements/specs/E216-derivation-hierarchy-key-held-by-SPEC.md:249-251`,
  `:284-285` (`d-ratchet 0`/`1` to `rs-node`/`rs-next`);
  `docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:849`
  (twelve arms and sixteen strings); `docs/arcs/parts/crypto-primitives-K77.md:83`,
  `:482` (sixteen values); `docs/arcs/parts/crypto-primitives-K6.md:59`
  (twelve arms); `docs/elements/specs/E206-keccak-sponge-SPEC.md:358`,
  `:403-416`, `:461`, where the stream question resolves to `squeeze` bounded
  to `L(u)` and check 5's route.
- **Prior art.** Unchanged from §6; no query run.

Lines 1 to 597 keep their numbers. Lines edited in place: `:558`, `:572`.

## 8. Revisit, 2026-11-22: against the audit record's chain (CP-103)

The trigger is `docs/arcs/parts/crypto-primitives-K63.md`, `audited` by its
re-audit (`:1101`) and minted as `E415` (`docs/elements/ledger.md:668`). Its §7
item 3 (`docs/arcs/parts/crypto-primitives-K63.md:471-512`) owes this SPEC
three arms, its ledger row names them (`:350`), and its re-audit fixes their
widths (`:1162-1174`). Three arms and one field sum join step 1:

| sum | arm | T | L | F | bytes, decimal | hex | owner | consumer |
|---|---|---|---|---|---|---|---|---|
| `DigestUse` | `g-log-link` | 5 (`0x05`) | 512 | none | `5 2 2 0` | `05 02 02 00` | `E415`, `docs/arcs/parts/crypto-primitives-K63.md:482`, `:501` | `link_k`, `E206`'s `digest` over `left-encode(k)`, `link_{k-1}` at 64 B and the sealed body (`docs/arcs/parts/crypto-primitives-K63.md:515-520`, `:861-864`) |
| `DigestUse` | `g-log-agg` | 6 (`0x06`) | 128 | none | `6 1 128` | `06 01 80` | `E415`, `docs/arcs/parts/crypto-primitives-K63.md:483`, `:501` | `μ_i`, `digest` over `μ_{i-1}` and `t_i`, 16 B each (`docs/arcs/parts/crypto-primitives-K63.md:521-523`) |
| `DeriveUse` | `d-log k` | 71 (`0x47`) | 256 | `k`, the closed sum `LogKey`: `lk-start` 0, `lk-seal` 1, `lk-mac` 2 | `71 2 1 0 0`, `71 2 1 0 1`, `71 2 1 0 2` | `47 02 01 00 00`, `47 02 01 00 01`, `47 02 01 00 02` | `E415`, `docs/arcs/parts/crypto-primitives-K63.md:479-481`, `:487-500` | `derive-ratchet` from the ceremony's root under `lk-start`, the record's identity as context (`docs/arcs/parts/crypto-primitives-K63.md:425`); `derive-key` of `K_i` and `M_i` under `lk-seal` and `lk-mac` from the step's `Node` (`:424`) |

- **The tags.** `DeriveUse` writes 64 to 70 with 67 held for `d-stage s`
  (`:108`), so 71 is the next free tag. A grep of `docs/`, `records/` and
  `.planning/` for `0x47` on 2026-11-22 finds only `K63`
  (`docs/arcs/parts/crypto-primitives-K63.md:498`, `:683`), its record row
  (`records/crypto-primitives.md:908`) and a note in the session tier's queue
  (⚑ §9). `DigestUse` writes 0 and 1. Tags 2 to
  4 are `K6`'s, recorded here at `:233-235` from
  `docs/arcs/parts/crypto-primitives-K6.md:413-415` and read by
  `docs/arcs/parts/crypto-primitives-K29.md:56`; `K11`'s `g-transcript`
  claims no tag (`docs/arcs/parts/crypto-primitives-K11.md:127`). They stay
  unwritten as 67 does, so the two new `DigestUse` arms take 5 and 6.
  `docs/arcs/parts/crypto-primitives-K63.md:504-505` left them "the next two
  free at mint, `0x05` and `0x06` if `K6` lands first"; `K63` minted first,
  and holding `K6`'s three gives the same pair while leaving `K6`'s bytes as
  its design writes them.
- **Injectivity.** Each label fixes `F`'s width, none, none and one byte, so
  `enc(u)` delimits itself (`docs/arcs/parts/crypto-primitives-K23.md:164-167`).
  After `g-log-link` come `left-encode(k)`, self-delimiting, `link_{k-1}` at
  64 B and the body, the one variable field, last
  (`docs/arcs/parts/crypto-primitives-K63.md:520`, `:861-864`). After
  `g-log-agg` come two fixed 16 B fields. After `d-log k` come the 32 B parent
  and the context (`docs/arcs/parts/crypto-primitives-K23.md:169-175`):
  `lk-start`'s context is the record's 8 B identity, one field, last
  (`docs/arcs/parts/crypto-primitives-K63.md:425`, `:845`); `lk-seal` and
  `lk-mac` take leaves of the step's `Node` by `derive-key` with no context
  field named (`:424`, `:716-719`). Framing past one field stays `E216`'s
  (`:208`).
- **The configuration rule**
  (`docs/arcs/parts/crypto-primitives-K23.md:196-202`). The output length
  rides in `L` for both digests. `g-log-agg` is the first `DigestUse` arm at
  128 bits; its basis is `records/author-calls.md:637`'s tag rule, argued at
  `docs/arcs/parts/crypto-primitives-K63.md:1168-1172`: the fold's inputs are
  secret below t, so a forged `μ` is a 2^-128 guess. `LogKey` is a closed set
  known at build, so it rides in the label as an `F` byte by
  `docs/arcs/parts/crypto-primitives-K35.md:245-248`, encoded as `RStep` is
  (`:469-470`). The three keys come from two parents, the root for
  `lk-start` and the step's `Node` for the other two, and the three `F`
  values differ, so no two collide from one parent either
  (`docs/arcs/parts/crypto-primitives-K63.md:497`).
- **The extension rule**
  (`docs/arcs/parts/crypto-primitives-K23.md:209-214`). Each arm sits in the
  sum of the entry it calls: the two digests in `DigestUse`, the keys in
  `DeriveUse`. N2 refuses the module until each is cased.
- **Measured.** Probe one to probe four, 2026-11-22 at `a936b8d1`, through
  `bin/chirality run` at 512 MB, over a scratch module of `RStep`, `LogKey`,
  three `DeriveUse` arms and a total `case` returning the tag plus the field
  index. Probe one, `(d-log lk-mac)`, exits 73, which is 71 plus 2; probe two,
  `(d-log 3)`, fails `load: type mismatch`; probe three, `(d-log lk-other)`,
  fails `load: unknown name lk-other`; probe four, `(d-ratchet lk-mac)`, fails
  `load: lk-mac checked against a different data type`. No def or data in
  `lib/`, `prog/` or `tools/` is named `LogKey`, `lk-start`, `lk-seal`,
  `lk-mac`, `lk-ix`, `d-log`, `g-log-link` or `g-log-agg` (grep, 2026-11-22).

**The counts, recomputed.** `DigestUse` 4 arms, 4 strings; `DeriveUse` 7
arms, 12 strings; `DuplexUse` 5 arms, 7 strings: sixteen arms, twenty-three
strings, 23 × 22 = 506 ordered pairs. A scratch enumeration of every string
from AUSP800185:458-466 finds none equal and none a prefix of another. The
tag is byte 0, and the five tags that hold more than one string (66, 70, 71,
128, 129) hold strings of one length that differ in their last byte. Lengths
3 to 5 B, the longest `d-slice`, `d-ratchet` and `d-log` at 5 B, so G5 holds
and the context keeps 98 B. Tags 5 and 6 sit in 0 to 63 and 71 in 64 to 127,
so G4 holds. N2's total is 4 + 12 + 7 = 23. G2's twelve `left-encode` values
do not move. With `d-stage s` at 256 values: seventeen arms, 279 strings,
none equal or a prefix. With `K6`'s three `DigestUse` arms at a 64 B chaining
value: 26 strings, also clean. The counts at `:494-502` and the re-audit at
`:605-620` are the set at CP-92, dated.

**Change plan.** Step 1 gains `LogKey` beside `RStep`, `lk-ix`, the three
arms, their cases in `digest-bits` (512, 128), `derive-bits` (256) and the two
encoders, five fixture blocks, and M17 to M19: about 12 module lines, one
commit, outside the compiler's closure. Step 2 gains three arms in N2's
`cov-digest` and `cov-derive`, three programs in N3 and M20. Neither step waits
on `E415`; `E415`'s build waits on these arms
(`docs/arcs/parts/crypto-primitives-K63.md:1201-1204`).

**Gate rows and mutants.** G1 and G3 read the five new blocks (`:150`,
`:152`). Each mutant changes one token:

- **M17** `g-log-link`'s tag 5 made 0: it prints `0 2 2 0`, `g-commit`'s
  string, so a record's link and a commitment over one message are one output.
  G3 red on the equal pair, and G1; G4 and G5 hold.
- **M18** `d-log`'s tag 71 made 70: `d-log lk-start` prints `70 2 1 0 0`,
  `d-ratchet rs-node`'s string, and `d-log lk-seal` prints `70 2 1 0 1`,
  `rs-next`'s, so the chain's start equals a step's `Node` and the seal key
  equals the successor over one parent. G3 red on two equal pairs, and G1; G4
  and G5 hold.
- **M19** `lk-ix`'s `lk-mac` case returns 1: `d-log lk-mac` prints
  `lk-seal`'s string, so `M_i` equals `K_i` and the seal key also keys the
  unkept tag. G3 red, and G1; G4 and G5 hold.
- **N3** (step 2) gains probe two, three and four's programs, each failing to
  load with the diagnostic quoted above, and their twin, probe one's
  `(d-log lk-mac)` handed to `enc-derive`, which compiles.
- **M20** `d-log`'s field declared `(k I64)`, its encoder writing `k` through
  `dm-b1`: `(enc-derive (d-log 3))` compiles and prints a fourth string,
  `71 2 1 0 3`, so N3 goes red. Step 1's fixture and N2's hand `d-log` a
  `LogKey` arm and fail to load under M20, so it is scored on N3's programs
  alone, as M16 is.

Twenty mutants, M1 to M20 (⚑ twenty-four with §9's M21 to M24).

**`E414`, the nonce cell, needs no label this SPEC lacks.** Read against
`docs/arcs/parts/crypto-primitives-K30.md` §7 and §8 (`:341-760`):

- The epoch key is `derive` under `d-epoch`, written at `:279`
  (`docs/arcs/parts/crypto-primitives-K30.md:474-476`, `:528`). ⚑ *CP-108 (§10): the nonce cell's epoch key is `derive` under `d-epoch-mode m`, tag 72; `d-epoch` stays the compartment epoch key's.*
- A child open spends a parent token's value in a derived key's context; the
  label of that derivation is `K35`'s and requirement 7's
  (`docs/arcs/parts/crypto-primitives-K30.md:477-484`), and no row names an
  arm for it. ⚑ *CP-108 (§10): `K30` names it, `d-child m`, tag 73, its context the parent token's 8 B.*
- A seal at rest takes a derived nonce at `key-custody/KC15`'s site, which
  waits on `records/author-calls.md:736`, `unreviewed`
  (`docs/arcs/parts/crypto-primitives-K30.md:506`, `:697-699`). An arm lands
  by the extension rule when that design names one.
- Tripped over, and left to its owner: `docs/arcs/parts/crypto-primitives-K30.md:627-628`
  puts the `NonceMode` byte in `d-epoch`'s context. That set is closed and
  known at build, and `docs/arcs/parts/crypto-primitives-K35.md:245-248` puts
  such a field in the label as an `F` byte. The bytes stay injective either
  way, the epoch at a fixed 16 B and the mode at one byte, and `d-epoch` has a
  second consumer with no mode, the compartment epoch key
  (`docs/arcs/parts/crypto-primitives-K64.md:186`). Moving the mode into the
  label reshapes `d-epoch` for two consumers, which is a revisit of the `K30`
  design against `K35`'s rule. The epoch row at
  `docs/arcs/parts/crypto-primitives-K35.md:242` names the 16 B epoch as the
  whole context and owes the mode byte under either answer. ⚑ *§9 decides it: the label.*

**Owed in other files, which this run leaves unedited.**

- `docs/elements/specs/E212-output-length-security-parameter-every-SPEC.md`:
  `:110-113`, twenty-three values, adding `g-log-link`, `g-log-agg`,
  `d-log lk-start`, `d-log lk-seal`, `d-log lk-mac`; `:126`, a row
  `g-log-link` at 512 on `records/author-calls.md:638`
  (`docs/arcs/parts/crypto-primitives-K63.md:1162-1163`); a row `g-log-agg` at
  128 on `:637`'s tag rule (`docs/arcs/parts/crypto-primitives-K63.md:1168-1172`);
  `:128`, the derived-key row gains the three `d-log` values at 256; `:200`
  and `:202`, G1's lines and G3's total at 23; `:55` and `:314`, eighteen to
  twenty-three; `:115`, whether `cover.chiral` gains a `LogKey` case, as it
  holds none for `Aud` or `RStep`.
- `docs/elements/specs/E407-output-budget-check-every-primitive-SPEC.md`:
  `:76`, field sums gain `LogKey` (`lk-start`, `lk-seal`, `lk-mac`), "six in
  all" reads seven, "Thirteen arms, eighteen values" reads sixteen and
  twenty-three; `:77`, `L` per value `512, 192, 512, 128` for `DigestUse`;
  `:88`, seven total cases; `:519`, sixteen arms and twenty-three values over
  seven sums; `:75` and `:132`, the map at 23 labels and 7 modules, 30 rows.
- `docs/banks/wire.md`: after `:883` (`g-commit`), rows `g-log-link` (label,
  `none` (the record's link and head, storage; whether the head travels is
  `KC74`'s, `docs/arcs/parts/crypto-primitives-K63.md:1087-1088`)) and
  `g-log-agg` (label, `none` (inside the sealed state; it does not travel)); after
  `:892` (`d-ratchet rs-next`), rows `d-log lk-start`, `d-log lk-seal`,
  `d-log lk-mac`, each `none (a derived key)`; `:903`, 30 rows (23 labels,
  7 modules), 24 outputs carrying a ruled size, 19 with no wire site. The
  `crypto/record` module row lands at `E415`'s build
  (`docs/arcs/parts/crypto-primitives-K63.md:1227-1228`).
- Also counting this SPEC's arms:
  `docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:849`;
  `docs/arcs/parts/crypto-primitives-K77.md:83`, `:482-484`, `:632`;
  `docs/arcs/parts/crypto-primitives-K23.md:177-192`, whose table revisit is
  owed on four points now.

**Prior art.** Schneier and Kelsey derive each entry's key and the next
secret from one secret under two distinct constant strings,
`hash("Encryption Key"; W; A_j)` and `hash("Increment Hash"; A_j)`
(SCHNEIERKELSEY99:321, :366), the shape `d-log`'s `F` byte and
`d-ratchet rs-next` give. RFC 9162 prefixes a leaf hash with `0x00` and a node
hash with `0x01` and states that "domain separation is required to give
second preimage resistance" (RFC9162:337, :343, :355), the shape that gives
the record's link a `DigestUse` tag of its own. Both are pinned and read by
FD-108 (`records/findings.md:3870`). No query ran.

The SPEC reads `draft` until a bounded SPEC re-audit of this section and the
⚑ lines it lists. Lines edited in place: `:6`, `:22`, `:25`, `:93`, `:95`,
`:96`, `:97`, `:98`, `:103`, `:107`, `:108`, `:111`, `:115`, `:131`, `:133`,
`:134`, `:150`, `:152`, `:156`, `:187`, `:190`, `:494`, `:578`. Lines 1 to 684
keep their numbers.

## 9. SPEC re-audit, 2026-11-23: §8 and its in-place lines (CP-103)

**Verdict: PASS after 8 fixes.** Region: §8 (`:686-872`), the 23 lines its
last paragraph lists, and the earlier lines §8 made false. No author-tier FLAG.

- **Arithmetic, from the SPEC's text alone.** A scratch enumeration built each
  string from the tags at `:108`, the lengths at `:103`, the fields at
  `:93-98` and the encoding at `:21` and `:99`, by AUSP800185:458-466.
  `DigestUse` 4 arms, 4 strings (`0 2 2 0`, `1 1 192`, `5 2 2 0`, `6 1 128`);
  `DeriveUse` 7 arms, 12 strings; `DuplexUse` 5 arms, 7 strings. Sixteen arms,
  twenty-three strings, 23 × 22 = 506 ordered pairs, none equal and none a
  prefix of another, 3 to 5 B, every tag in its quarter, none at a held tag.
  The list equals the revisit's string for string, so the SPEC states one set.
  With `d-stage s` at 256 values, 279 strings; with `K6`'s three `DigestUse`
  arms at a 64 B chaining value, 26; both clean. N2 is 4 + 12 + 7 = 23. The
  sums are seven: three use sums and four field sums, `Aud`, `RStep`, `LogKey`
  and `TagLen` (`:93`).
- **The length's spelling.** The SPEC states one encoding, `left_encode`
  (`:21`, `:99`), whose `n` is the least positive integer with 2^(8n) > x
  (AUSP800185:461), so each length has one spelling: 128 is `01 80`, 256 is
  `02 01 00` and 512 is `02 02 00`, as §8's hex column writes them.
- **Injectivity.** `d-log k`'s label fixes `F` at one byte. The 32 B parent
  follows, its width held by `derive` (`docs/arcs/parts/crypto-primitives-K23.md:175`),
  then the context: `lk-start`'s is the record's 8 B identity, one field and
  last (`docs/arcs/parts/crypto-primitives-K63.md:425`, `:845`), and `lk-seal`
  and `lk-mac` name none (`:424`). After `g-log-link`, `left-encode(k)`
  delimits itself, `link_{k-1}` is 64 B by that label's own `L`, and the body
  sits last (`:861-864`). After `g-log-agg`, `μ_{i-1}` and `t_i` are 16 B
  each, fixed by `g-log-agg`'s `L` and `x-tag t128`'s (`:521-523`).
- **Held tags.** `:108` stated both holds. `:206` named `K6`'s arms without
  their tags, and no row reddened an arm written at a held tag: M10 reddened
  G1 alone, which reads the table and agrees with any table that takes the tag
  too. FIX: G4 gains a held-tag clause, 2 to 4 and 67 (`:153`); M10 reddens it
  (`:316`); M24 aims it at `K6`'s tags; `:206` states the hold. The held set
  shrinks by the revisit that lands `K6`'s arms or `d-stage s`.
- **Gate soundness.** The enumeration recomputed M17 to M20. M17: one equal
  pair, G3 and G1. M18: two equal pairs, `d-log lk-start` with
  `d-ratchet rs-node` and `lk-seal` with `rs-next`; `lk-mac`'s `70 2 1 0 2`
  stays unique. M19: one equal pair. M20: scored on N3 alone. None is
  equivalent: each changes a printed block or a load result. Probe one
  (exit 73) and probe two (`load: type mismatch`) were re-run through
  `bin/chirality run` at 512 MB. No mutant aimed at a new arm's length. FIX:
  M21 to M23 below. A `g-log-agg` emitted at 256 reddens G1 here (M22), and
  `E212`'s G1 once its site table holds `g-log-agg` at 128.
- **Citation truth.** At source: `docs/arcs/parts/crypto-primitives-K63.md:350`,
  `:424-425`, `:479-483`, `:487-505`, `:515-523`, `:683`, `:716-719`, `:845`,
  `:861-864`, `:1087-1088`, `:1101`, `:1162-1174`, `:1201-1204`,
  `:1227-1228`; `docs/elements/ledger.md:668` (`E415`, `design`);
  `records/crypto-primitives.md:908` (CP-100's `0x47`);
  `records/author-calls.md:637`, `:638` `ruled`, `:736` `unreviewed`;
  `docs/arcs/parts/crypto-primitives-K6.md:413-415`;
  `docs/arcs/parts/crypto-primitives-K29.md:56`;
  `docs/arcs/parts/crypto-primitives-K11.md:127`;
  `docs/arcs/parts/crypto-primitives-K64.md:186`;
  `docs/arcs/parts/crypto-primitives-K30.md:474-484`, `:506`, `:528`,
  `:627-628`, `:697-699`; `docs/arcs/parts/crypto-primitives-K35.md:242`,
  `:245-248`; `docs/arcs/parts/crypto-primitives-K23.md:164-175`,
  `:196-202`, `:209-214`; FD-108 at `records/findings.md:3870`. FIX: `:705`
  cited the session tier's queue by path and line, a tier violation; the
  citation is gone.
- **Earlier lines §8 made false.** FIX: `:178` and `:181`, M8's "a third arm"
  and "eighteen blocks"; `:300`, `18 + n`; `:334`, `:344` and `:388`, counts
  and points ahead of the design, now carrying CP-103.
- **Code-forces honesty.** No new target. `LogKey` reuses `RStep`'s measured
  form (`:469-487`).
- **Plan sizing.** Step 1 gains three arms, one field sum and seven mutants,
  M17 to M19 and M21 to M24, one commit outside the compiler's closure; step 2
  gains N3's three programs and M20.
- **Residue.** Every `E#` named is minted; `K6`, `K30`, `KC15`, `KC74` and
  `KC99` are named as rows.

The four mutants this audit adds, each one token:

- **M21** `digest-bits`'s `g-log-link` case returns 256: the block prints
  `5 2 1 0`. Tag 5 holds it alone, so G3, G4 and G5 hold and G1 goes red.
- **M22** `digest-bits`'s `g-log-agg` case returns 256: `6 2 1 0`, 4 B. G1
  alone goes red. This is the mutant that shows the first 128-bit digest's
  length is read per arm.
- **M23** `derive-bits`'s `d-log` case returns 512: the three blocks print
  `71 2 2 0 k`, 5 B under tag 71 alone. G1 alone goes red; it is the first
  length mutant in `DeriveUse`.
- **M24** `g-log-agg`'s tag 6 made 4, `g-root`'s held tag: `4 1 128`. No
  block holds 4 and 4 sits in `DigestUse`'s quarter, so G3 and G5 hold; G4's
  held-tag clause and G1 go red.

Twenty-four mutants, M1 to M24 (⚑ thirty-two with §10's M25 to M32).

**The nonce cell's mode byte.** `docs/arcs/parts/crypto-primitives-K30.md:627-628`
puts `NonceMode` in `d-epoch`'s context; `docs/arcs/parts/crypto-primitives-K35.md:245-248`
puts a closed set known at build in the label. The configuration rule decides
it (`docs/arcs/parts/crypto-primitives-K23.md:196`): a parameter rides in the
label exactly when two of its values can run over one input under one
construction and one key. `nm-duplex` and `nm-chacha` both run over one link
key and one epoch under `derive`, so the mode rides in the label, as an `F`
byte over a closed sum (`docs/arcs/parts/crypto-primitives-K23.md:162`). The
label is right and `K30` loses. The extension rule
(`docs/arcs/parts/crypto-primitives-K23.md:211-214`) reads a use with a field
of its own as an arm: `d-epoch` has a modeless consumer, the compartment epoch
key (`docs/arcs/parts/crypto-primitives-K64.md:186`), and a field on `d-epoch`
would move `68 2 1 0` under it. Owed by `K30`, at `:627-628`: the epoch open
names its mode in the label, an arm of its own at the next free `DeriveUse`
tag, 72 (`0x48`) today, over a mode sum declared in `crypto/domain`, which
imports `prelude/prelude` alone (`:251`). `K35`'s epoch row (`:242`) owes the
mode in its label column. The arm lands here by revisit once `K30`'s design
writes it; no byte written here moves. ⚑ *CP-108: `K30` wrote it, two arms, `d-epoch-mode m` at 72 and `d-child m` at 73 (`docs/arcs/parts/crypto-primitives-K30.md:785-796`); landed by §10.*

**Prior art.** Unchanged from §8 for the chain. For the mode: NIST SP 800-108's
KDF input separates a Label naming the derived key's purpose from a Context of
values bound to one instance, which places a mode with the label. From memory,
unpinned, and owed to a `research` run; no query ran.

**Owed in other files, which this audit leaves unedited.** §8's list
(`:825-856`) holds, with three corrections: `E212`'s `:115` needs no `LogKey`
case, since its `DeriveUse` case returns 3 for `d-log` as it returns 3 for
`d-slice` with no `Aud` case; `E212`'s `:200` and `:202` read sixteen today, stale since
CP-92 as well; and `docs/arcs/parts/crypto-primitives-K77.md:82`, the label
sums and their `L`, joins the list.

The SPEC reads `audited`. Lines edited in place: `:115`, `:150`, `:153`,
`:178`, `:181`, `:187`, `:190`, `:206`, `:300`, `:316`, `:334`, `:344`,
`:388`, `:705`, `:798`, `:823`. Lines 1 to 872 keep their numbers.

## 10. Revisit, 2026-11-23: against the nonce design's two arms (CP-108)

The trigger is `docs/arcs/parts/crypto-primitives-K30.md` §9 (`:762-1001`),
`audited`, minted `E414`, recorded as CP-107. Its item 1 (`:785-877`) spells the
arm §9 here owed it (`:961-978`) and a second one for the child open, and its
item 6 (`:952-988`) owes this SPEC both. `docs/elements/specs/E414-nonce-cell-under-each-key-SPEC.md:253-254`
rests step 2 on them. Two `DeriveUse` arms and one field sum join step 1:

| sum | arm | T | L | F | bytes, decimal | hex | owner | consumer |
|---|---|---|---|---|---|---|---|---|
| `DeriveUse` | `d-epoch-mode m` | 72 (`0x48`) | 256 | `m`, the closed sum `NonceMode`: `nm-duplex` 0, `nm-chacha` 1, `nm-parent` 2 | `72 2 1 0 0`, `72 2 1 0 1`, `72 2 1 0 2` | `48 02 01 00 00`, `48 02 01 00 01`, `48 02 01 00 02` | `E414`, `docs/arcs/parts/crypto-primitives-K30.md:795`, `:891-901` | `open-epoch` at `m`, `open-epoch-parent` and `recv-epoch-parent` at `nm-parent`, `recv-epoch-duplex` and `recv-epoch-chacha` at their modes, each over the link `Node` with the 16 B epoch as the whole context (`docs/elements/specs/E414-nonce-cell-under-each-key-SPEC.md:284-289`, `:300-302`) |
| `DeriveUse` | `d-child m` | 73 (`0x49`) | 256 | `m`, the same sum and index | `73 2 1 0 0`, `73 2 1 0 1`, `73 2 1 0 2` | `49 02 01 00 00`, `49 02 01 00 01`, `49 02 01 00 02` | `E414`, `docs/arcs/parts/crypto-primitives-K30.md:796`, `:891-901` | `open-child` at `m`, `recv-child-duplex` and `recv-child-chacha`, each over the parent form's `(Node p)` with the parent token's 8 B as the whole context (`docs/elements/specs/E414-nonce-cell-under-each-key-SPEC.md:286-288`, `:302-305`) |

- **The field.** `(data NonceMode () (nm-duplex) (nm-chacha) (nm-parent))`,
  declared beside `TagLen` in this module, which imports `prelude/prelude`
  alone (`:91-92`); `E414` imports it from here
  (`docs/elements/specs/E414-nonce-cell-under-each-key-SPEC.md:264-266`).
  `nm-ix` follows declaration order and is encoded as `rs-ix` and `lk-ix` are,
  one `F` byte (`docs/arcs/parts/crypto-primitives-K23.md:162`). `NonceMode`'s
  value leaves `L` unchanged, so it is `F`, as §7 reads `RStep` against
  `TagLen`'s exception (`:621-625`). `d-child nm-parent` is written, and no `Node` is derived under it: `open-child` at `nm-parent` derives a `Key` there with a cell whose tokens no open spends (`docs/arcs/parts/crypto-primitives-K30.md:804-806`; ⚑ re-audit, §11). It is the
  label of a deeper chain `E414` leaves to `K35`
  (`docs/arcs/parts/crypto-primitives-K30.md:801-806`).
- **The tags.** `DeriveUse` writes 64 to 71 with 67 held for `d-stage s`
  (`:108`), so 72 and 73 are the next two free, both inside 64 to 127. The held
  set, 2 to 4 and 67, is untouched, and G4 refuses a block at any of them
  (`:153`). A grep of `docs/`, `records/` and `.planning/` on 2026-11-23 finds
  `0x48` and `0x49` outside this run's lines only in
  `docs/arcs/parts/crypto-primitives-K30.md` §9, its record row, a note in the
  session tier's queue, and `:975` here naming 72 for this arm. `K45`'s cache key names a
  `DeriveUse` edge with no tag (`docs/arcs/parts/crypto-primitives-K45.md:211`),
  so it takes the next free tag after these.
- **Injectivity.** Each label fixes `F` at one byte, so `enc(u)` delimits
  itself (`docs/arcs/parts/crypto-primitives-K23.md:164-167`). The 32 B parent
  follows, its width held by `derive` (`docs/arcs/parts/crypto-primitives-K23.md:175`),
  then the context, one field and last: for `d-epoch-mode m` the `Epoch` at
  exactly 16 B, for `d-child m` the `PVal` at exactly 8 B, each length checked
  once by `epoch-of` and `pval-of`
  (`docs/elements/specs/E414-nonce-cell-under-each-key-SPEC.md:84`). Neither
  context needs `encode_string`, and both fit the 98 B context G5 keeps.
- **The configuration rule** (`docs/arcs/parts/crypto-primitives-K23.md:196`).
  Two values of `m` run over one input under `derive` and one parent:
  `open-epoch` at `nm-duplex` and at `nm-chacha` over one link node and one
  epoch; the two receiving twins over one received epoch or parent value; and
  `open-epoch-parent` beside `open-epoch`, since `derive-node` and `derive-key`
  each make one call of `derive` on the same input
  (`docs/elements/specs/E216-derivation-hierarchy-key-held-by-SPEC.md:176-181`).
  All three values ride in the label, `nm-parent` the one that keeps a parent
  node apart from either sealing key.
- **The extension rule** (`docs/arcs/parts/crypto-primitives-K23.md:209-214`).
  Each is a use with a field of its own, one arm in the sum of the entry it
  calls, and N2 refuses the module until each is cased. A field on `d-epoch`
  would move `68 2 1 0` under the compartment epoch key, which has no mode
  (`docs/arcs/parts/crypto-primitives-K64.md:186`), so `d-epoch` keeps its
  bytes. The child is its own edge: its parent is a nonce parent node and its
  context a token's value.
- **Measured.** Probes one to five, 2026-11-23 at `ab1a2f9d`, through
  `bin/chirality run` at 512 MB, peak 19 MB, over a scratch module of `RStep`,
  `LogKey`, `NonceMode`, five `DeriveUse` arms and a total `case` returning the
  tag plus the field index, the form of the trigger's probes one to four
  (`docs/arcs/parts/crypto-primitives-K30.md:851-868`): probe one,
  `(d-child 3)`, fails `load: type mismatch`; probe two, M29's module,
  `(d-epoch-mode 3)` exits 75, which is 72 plus 3; probe three, M30's module,
  `(d-child 3)` exits 76; probe four, M30's module, `(d-child nm-parent)` fails
  `load: nm-parent checked against a non-data type`; probe five,
  `(d-epoch-mode nm-other)`, fails `load: unknown name nm-other`. The trigger's
  probes, at `6b0b6c86`: `(d-child nm-parent)` exits 75, `(d-epoch-mode 2)`
  fails `load: type mismatch`, `(d-child lk-mac)` fails `load: lk-mac checked
  against a different data type`, `(d-epoch-mode nm-chacha)` exits 73. No def
  or data under `lib/`, `prog/` or `tools/` is named `NonceMode`, `nm-duplex`,
  `nm-chacha`, `nm-parent`, `nm-ix`, `d-epoch-mode` or `d-child`
  (`docs/arcs/parts/crypto-primitives-K30.md:864-868`).

**The counts, recomputed.** A scratch enumeration read the field sums at
`:93-94`, the arms at `:96-98`, the lengths at `:103-104` and the tags at
`:108` as this run left them, and built each string by AUSP800185:458-466.
`DigestUse` 4 arms, 4 strings; `DeriveUse` 9 arms, 18 strings; `DuplexUse` 5
arms, 7 strings: eighteen arms, twenty-nine strings, 29 × 28 = 812 ordered
pairs, none equal and none a prefix of another. The seven tags that hold more
than one string (66, 70, 71, 72, 73, 128, 129) hold strings of one length that
differ in their last byte. Lengths 3 to 5 B, so G5 holds and the context keeps
98 B. Every tag sits in its quarter and none at a held tag, so G4 holds. N2's
total is 4 + 18 + 7 = 29. G2's twelve `left-encode` values do not move. The
sums are eight: three use sums and five field sums, `Aud`, `RStep`, `LogKey`,
`NonceMode` and `TagLen`. With `d-stage s` at 256 values: nineteen arms, 285
strings, clean. With `K6`'s three `DigestUse` arms at a 64 B chaining value:
twenty-one arms, 32 strings, clean. The enumeration equals the trigger's
string for string (`docs/arcs/parts/crypto-primitives-K30.md:851-858`). The
counts at `:753-766` and `:879-890` are the set at CP-103, dated.

**Change plan.** Step 1 gains `NonceMode` beside `LogKey`, `nm-ix`, the two
arms, their cases in `derive-bits` (256 each) and `enc-derive`, six fixture
blocks, and M25 to M28, M31 and M32: about 10 module lines, one commit,
outside the compiler's closure. Step 2 gains two arms in N2's `cov-derive`,
N3's programs below and M29, M30. Neither step waits on `E414`; `E414`'s step
2 waits on these arms
(`docs/elements/specs/E414-nonce-cell-under-each-key-SPEC.md:253-254`).

**Gate rows and mutants.** G1 and G3 read the six new blocks (`:150`, `:152`).
N3 gains five programs that must fail to load: `(enc-derive (d-epoch-mode 2))`
and `(enc-derive (d-child 3))`, `load: type mismatch` (the trigger's probe two,
probe one here); `(enc-derive (d-child lk-mac))` and `(enc-derive (d-epoch-mode lk-mac))` (⚑ re-audit, §11, its probe two), `load: lk-mac checked against
a different data type`; `(enc-derive (d-epoch-mode nm-other))`, `load: unknown
name nm-other` (probe five). Their twins, `(enc-derive (d-epoch-mode nm-chacha))`
and `(enc-derive (d-child nm-parent))`, compile. Each mutant changes one token,
and the field mutants one declaration with its case, as M16 and M20 do:

- **M25** `d-epoch-mode`'s tag 72 made 71: its three blocks print `71 2 1 0 m`,
  `d-log`'s three strings, so the nonce cell's epoch key at `nm-duplex` and the
  log chain's start share a label. G3 red on three equal pairs, and G1; G4 and
  G5 hold.
- **M26** `d-child`'s tag 73 made 68: `d-epoch`'s `68 2 1 0` begins all three
  `d-child` blocks. No two blocks are equal, so G3 goes red on its prefix
  clause alone, three pairs, and G1; G4 and G5 hold. `enc(u) || m` then no
  longer determines `u`: a child input reads as a compartment epoch input whose
  parent opens with the `F` byte.
- **M27** `d-child`'s tag 73 made 72: its blocks print `d-epoch-mode`'s three
  strings, so a child key and an epoch key at one mode share a label. G3 red on
  three equal pairs, and G1; G4 and G5 hold.
- **M28** `nm-ix`'s `nm-parent` case returns 0: `d-epoch-mode nm-parent` prints
  `72 2 1 0 0` and `d-child nm-parent` `73 2 1 0 0`, so the parent node opened
  over a link node and an epoch equals the duplex sealing key opened over the
  same two, and the parent's values seal. G3 red on two equal pairs, and G1;
  G4 and G5 hold.
- **M29** `d-epoch-mode`'s field declared `(m I64)`, its encoder writing `m`
  through `dm-b1`: `(enc-derive (d-epoch-mode 2))` compiles and the twin `(enc-derive (d-epoch-mode nm-chacha))` fails, `load: nm-chacha checked against a non-data type` (⚑ re-audit, §11, its probe one), so N3 goes red twice, and
  `(d-epoch-mode 3)` prints a fourth string (probe two). Step 1's fixture and
  N2's hand `d-epoch-mode` a `NonceMode` arm and fail to load, so it is scored
  on N3's programs alone, as M16 is.
- **M30** `d-child`'s field declared `(m I64)`, likewise: `(enc-derive (d-child 3))`
  compiles (probe three) and the twin `(d-child nm-parent)` fails (probe four),
  so N3 goes red twice. Scored on N3 alone.
- **M31** `derive-bits`'s `d-epoch-mode` case returns 512: the three blocks
  print `72 2 2 0 m`, 5 B under tag 72 alone. G1 alone goes red.
- **M32** `derive-bits`'s `d-child` case returns 128: the three blocks print
  `73 1 128 m`, 4 B under tag 73 alone. G1 alone goes red; G5 holds.

The enumeration scored M25 to M28, M31 and M32 over the written set. Thirty-two
mutants, M1 to M32: step 1 holds M1 to M6, M9 to M15, M17 to M19, M21 to M28,
M31, M32; step 2 holds M7, M8, M16, M20, M29, M30.

**Owed in other files, which this run leaves unedited.** Each figure stacks
CP-103's (`:825-856`, `:985-990`) under this run's.

- `docs/elements/specs/E212-output-length-security-parameter-every-SPEC.md`:
  `:55`, eighteen values read twenty-nine; `:110-113`, the list gains
  `g-log-link`, `g-log-agg`, `d-log lk-start`, `d-log lk-seal`,
  `d-log lk-mac`, `d-epoch-mode nm-duplex`, `d-epoch-mode nm-chacha`,
  `d-epoch-mode nm-parent`, `d-child nm-duplex`, `d-child nm-chacha`,
  `d-child nm-parent`; `:126`, rows `g-log-link` 512 on
  `records/author-calls.md:638` and `g-log-agg` 128 on `:637`; `:128`, the
  derived-key row gains `d-log k` (×3), `d-epoch-mode m` (×3) and `d-child m`
  (×3) at 256, a derived key or node, basis §8's table and this section's;
  `:200`, G1 at twenty-nine lines; `:202`, G3 at 29; `:314`, twenty-nine:
  four digest, eighteen derived, seven duplex; `:115`, no `NonceMode` case.
- `docs/elements/specs/E407-output-budget-check-every-primitive-SPEC.md`:
  `:75`, the map at 36 rows, 29 labels and 7 modules; `:76`, field sums gain
  `LogKey` and `NonceMode` (`nm-duplex`, `nm-chacha`, `nm-parent`), eight total
  cases, eighteen arms, twenty-nine values; `:77`, `L` per value `512, 192,
  512, 128` for `DigestUse`, 256 for each of nine `DeriveUse` arms; `:88`,
  eight total cases; `:132`, 29 labels and 7 modules; `:519`, eighteen arms
  and twenty-nine values over eight sums.
- `docs/banks/wire.md`: after `:883`, `g-log-link` and `g-log-agg`; after
  `:892`, `d-log lk-start`, `d-log lk-seal`, `d-log lk-mac`, then
  `d-epoch-mode nm-duplex`, `d-epoch-mode nm-chacha`, each `none (a derived
  key)`, `d-epoch-mode nm-parent` `none (a derived node)`, `d-child nm-duplex`,
  `d-child nm-chacha`, `d-child nm-parent`, each `none (a derived key)`; `:903`,
  36 rows (29 labels, 7 modules), 30 outputs carrying a ruled size, 25 with no
  wire site.
- `docs/elements/specs/E414-nonce-cell-under-each-key-SPEC.md`: `:80`, `:106`,
  `:627`, the citation `:923-940` reads `:961-978`, and `:80`'s `:805-808`
  reads this section; `:253-254`, step 2 rests on `d-epoch-mode m`,
  `d-child m`, `NonceMode` and `nm-ix`; `:300-305`, `d-epoch-mode m` for
  `open-epoch`, `d-epoch-mode nm-parent` for `open-epoch-parent` and
  `recv-epoch-parent`, `d-child m` for `open-child`, each receiving open its
  sending twin's arm and mode; `:449`, ME3 at `d-epoch-mode nm-duplex`.
- `docs/arcs/parts/crypto-primitives-K35.md:242`: label `d-epoch-mode m`, tag
  72, child `Key` at `nm-duplex` and `nm-chacha`, `Node` at `nm-parent`,
  context the 16 B epoch; a `d-child m` row beside it, tag 73, parent the
  parent form's `Node`, context the parent token's 8 B, child `Key`.
- `docs/arcs/parts/crypto-primitives-K77.md:82`, `DigestUse` gains `g-log-link`
  512 and `g-log-agg` 128, `DeriveUse` gains `d-log k` (three),
  `d-epoch-mode m` (three), `d-child m` (three) at 256, twenty-nine values;
  `:83`, twenty-nine; `:482-484`, eighteen arms and twenty-nine values
  (`DigestUse` 4, `DeriveUse` 18, `DuplexUse` 7), 30 outputs carrying a ruled
  size, 36 map rows; `:632`, eight sums with field sums `Aud`, `RStep`,
  `LogKey`, `NonceMode`, `TagLen`, eighteen arms and twenty-nine values.
- `docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:849`:
  eighteen arms and twenty-nine strings.

**Prior art.** TLS 1.3 derives a sender's write key and write IV from one
secret under the labels "key" and "iv" with an empty context
(RFC8446:5285-5286), its `HKDF-Expand-Label` carrying the length, the label and
the context as separate fields (RFC8446:5053-5060): the purpose rides in the
label, as the mode does here, and the length leads, as `L` does. RFC8446 is
pinned and read under FD-75 (`records/findings.md:2960`). Query over
`records/findings.md` for `800-108` and `Expand-Label`: FD-75's TLS 1.3 line
alone. NIST SP 800-108 stays unpinned and owed to `research`, as §9 left it.

The SPEC reads `draft` until a bounded SPEC re-audit of this section and the
⚑ lines it lists. Lines edited in place: `:6`, `:7`, `:22`, `:25`, `:93`,
`:95`, `:97`, `:103`, `:107`, `:108`, `:111`, `:115`, `:131`, `:133`, `:134`,
`:150`, `:152`, `:156`, `:181`, `:187`, `:190`, `:300`, `:804`, `:808`,
`:959`, `:978`. Lines 1 to 994 keep their numbers.

## 11. SPEC re-audit, 2026-11-23: §10 and its in-place lines (CP-108)

**Verdict: PASS after 6 fixes.** Region: §10 (`:996-1199`), the 26 lines its
last paragraph lists, and the earlier lines §10 could make false. No
author-tier FLAG.

- **Arithmetic, from the SPEC's text alone.** This audit's own scratch
  enumeration built each string from the field sums at `:93-95`, the arms at
  `:96-98`, the lengths at `:103-104`, the tags at `:108` paired with the arms
  in the order `:97` lists them, and `left_encode` by AUSP800185:458-466.
  `DigestUse` 4 arms, 4 strings; `DeriveUse` 9 arms, 18 strings; `DuplexUse` 5
  arms, 7 strings. Eighteen arms, twenty-nine strings, 29 × 28 = 812 ordered
  pairs, none equal and none a prefix of another, 3 to 5 B, every tag in its
  quarter, none at a held tag. The list equals the revisit's string for string,
  so the SPEC states one set. N2 is 4 + 18 + 7 = 29; the sums are eight.
- **Contexts.** Each new label fixes `F` at one byte, so `enc(u)` delimits
  itself (`docs/arcs/parts/crypto-primitives-K23.md:164-167`); the parent
  follows at 32 B, held by `derive`'s `Bytes32`
  (`docs/elements/specs/E206-keccak-sponge-SPEC.md:360`); the context is one
  field and last. `d-epoch-mode m` takes the 16 B `Epoch` at all three values,
  the parent form included: `open-epoch-parent` and `recv-epoch-parent` derive
  the parent node from the link node over the epoch
  (`docs/elements/specs/E414-nonce-cell-under-each-key-SPEC.md:285`, `:289`,
  `:302-303`). `d-child m` takes the parent token's 8 B, `nonce-le64` of its
  word (`docs/elements/specs/E414-nonce-cell-under-each-key-SPEC.md:303-305`).
  A context last in the input needs no length for injectivity, so two
  distinct (label, parent, context) triples give two distinct strings whatever
  length a caller of `derive-key` passes; `epoch-of` and `pval-of` fix the
  lengths the opens use (`docs/elements/specs/E414-nonce-cell-under-each-key-SPEC.md:84`).
- **Three labels that yield a node.** `d-link` makes the link node from a
  pairing output, no context
  (`docs/arcs/parts/crypto-primitives-K35.md:239`); `d-ratchet rs-node` makes
  a chain step's node from a `Ratchet`, written only inside `ratchet`, empty
  context (`:459`, `docs/arcs/parts/crypto-primitives-K35.md:628-639`);
  `d-epoch-mode nm-parent` makes a parent node per epoch open from the link
  node, the epoch its context, its children the `d-child` keys. Tags 64, 70
  and 72 differ in byte 0, so no two of them share a string under any parent
  or context. Each is a distinct edge, differing in its parent's kind, its
  context and what consumes its child, and the extension rule gives a distinct
  use its own arm (`docs/arcs/parts/crypto-primitives-K23.md:209-214`). `E214`'s
  index records the label in a derived key's term
  (`docs/arcs/parts/crypto-primitives-K36.md:170`), so a node from one edge is
  refused where another edge's is asked; one shared arm would leave the bytes
  apart through the context alone and the index blind to the edge. FIX: this
  bullet; §10 named the edges and did not say why the three node labels stand
  apart.
- **`d-epoch` beside `d-epoch-mode`.** Who uses which: `d-epoch`, tag 68, is
  the compartment epoch key's alone, its parent the unwrapped compartment
  root and its context the 16 B epoch
  (`docs/arcs/parts/crypto-primitives-K64.md:186`), sealed with the place and
  version as nonce and no nonce cell; `d-epoch-mode m`, tag 72, is `E414`'s
  epoch opens' alone; `d-child m`, tag 73, is `E414`'s child opens' alone
  (`docs/elements/specs/E414-nonce-cell-under-each-key-SPEC.md:297-305`). No
  key is reachable two ways. In bytes, a `d-epoch` key over a link node and an
  epoch differs from a `d-epoch-mode` key over the same two in byte 0, and M26
  shows the prefix that a shared lead would open. In type, each open hands its
  callback the key and the cell at a binder rigid inside the callback
  (`docs/elements/specs/E414-nonce-cell-under-each-key-SPEC.md:297-299`), and
  a seal handed a key and a token at two indexes fails to load (L2,
  `docs/elements/specs/E414-nonce-cell-under-each-key-SPEC.md:387`), so a key
  a caller derives through `derive-key` under either label never meets a
  cell's token. The rule binds by convention past that point, since every
  constructor is exported (`:212-215`, GAP-28). FIX: this bullet; §10 stated
  why `d-epoch` keeps its bytes and named no user of each label.
- **A `Key` at `nm-parent`.** `open-epoch` is generic in its mode
  (`docs/elements/specs/E414-nonce-cell-under-each-key-SPEC.md:284`), so at
  `nm-parent` it derives a `Key` whose bytes equal the `Node`
  `open-epoch-parent` derives over the same link node and epoch, the one-kind
  limit `E216` pins (`docs/elements/specs/E216-derivation-hierarchy-key-held-by-SPEC.md:447-452`,
  D3 at `:126`). The pair needs one `Epoch` handed to two opens, `E414`'s third
  door (`docs/elements/specs/E414-nonce-cell-under-each-key-SPEC.md:152`),
  closed at its step 3; alone, that open's cell holds parent tokens and its
  callback holds no `Node` at the rigid index to spend them. No byte here
  moves. Owed to `E414`'s next revisit: name the pair beside that door, or
  keep `open-epoch`'s mode to `nm-duplex` and `nm-chacha`. FIX on the same
  grounds at `:1016`: it read that no open reaches `d-child nm-parent`, and
  `open-child` at `nm-parent` does
  (`docs/arcs/parts/crypto-primitives-K30.md:804-806`).
- **Gate soundness.** The enumeration recomputed M25 to M28, M31 and M32:
  M25 three equal pairs with `d-log`, M26 three prefix pairs under `d-epoch`,
  M27 three equal pairs with `d-epoch-mode`, M28 two equal pairs, M31 and M32
  a changed block under a tag held alone. Each changes a printed block, so
  none is equivalent, and each module still loads. M29 and M30 load the
  module and fail only the fixtures that hand the arm a `NonceMode` value, so
  each is scored on N3. FIX: `:1095` counted five refusing programs and
  listed four; the fifth, `(enc-derive (d-epoch-mode lk-mac))`, is now on
  `:1097`. FIX: M29 (`:1121`) named one red; its twin fails too. N3's new rows
  are now five refusing programs and two twins, as `:1095-1100` state.
  Probes, 2026-11-23 at `cd236627`, `bin/chirality run` at 512 MB, over the
  revisit's scratch module: probe one, M29's module, `(d-epoch-mode nm-chacha)`
  fails `load: nm-chacha checked against a non-data type`; probe two,
  `(d-epoch-mode lk-mac)`, fails `load: lk-mac checked against a different
  data type`; probe three, `(d-child nm-other)`, fails `load: unknown name
  nm-other`; probe four, `(d-epoch-mode nm-parent)`, exits 74, which is 72
  plus 2.
- **Counts on the in-place lines.** `:22`, `:111`, `:150`, `:181` twenty-nine;
  `:103` nine 256s; `:108` nine `DeriveUse` tags; `:131`, `:156` 29 as
  4 + 18 + 7; `:152` 812; `:93` five field sums; `:190`, `:959` thirty-two;
  `:300` 29 + n. Step 1 holds 26 mutants and step 2 holds 6 (`:115`, `:134`,
  `:187`, `:1133-1135`). All agree with §10 and with each other.
- **Citation truth.** At source: `docs/arcs/parts/crypto-primitives-K30.md:785-796`,
  `:801-806`, `:851-868`, `:891-901`, `:952-988`;
  `docs/elements/specs/E414-nonce-cell-under-each-key-SPEC.md:84`, `:253-254`,
  `:264-266`, `:284-289`, `:300-305`;
  `docs/elements/specs/E216-derivation-hierarchy-key-held-by-SPEC.md:176-181`;
  `docs/arcs/parts/crypto-primitives-K23.md:162`, `:164-167`, `:175`, `:196`,
  `:209-214`; `docs/arcs/parts/crypto-primitives-K45.md:211`;
  `docs/arcs/parts/crypto-primitives-K64.md:186`; FD-75 at
  `records/findings.md:2960`; RFC8446:5053-5060 and :5285-5286.
- **Code-forces honesty.** No new target; `NonceMode` takes `LogKey`'s
  measured form, and the probes above run it.
- **Plan sizing.** Step 1 gains two arms, one field sum, six blocks and six
  mutants, one commit outside the compiler's closure; step 2 gains two `case`
  arms, five programs and two mutants.
- **Residue.** Every `E#` named is minted; `K6`, `K35`, `K45`, `K47`, `KC99`
  and `KC100` are named as rows.

**Owed in other files, which this audit leaves unedited.** §10's list
(`:1137-1184`) holds. FIX: it missed these lines:
`docs/elements/specs/E407-output-budget-check-every-primitive-SPEC.md:121`
(eight sums), `:201-203` and `:208` (eight total cases and eight counting
cases, a name case for `LogKey` and for `NonceMode`), `:474` (eight sums);
`docs/arcs/parts/crypto-primitives-K77.md:244` and `:438` (eight sums, eight
total and counting cases), `:631-632` and `:634` (eight sums, eight total and
counting cases); `docs/arcs/parts/crypto-primitives-K35.md:243` (the duplex key
also a `Key` under `d-epoch-mode m` and `d-child m`); and every citation into
`docs/banks/wire.md` past `:883`, which moves when the eleven rows land
(`docs/elements/specs/E407-output-budget-check-every-primitive-SPEC.md:75`,
`:82`, `:135`, `:440`, `:474`, `:558`, `:771`, `:820`;
`docs/elements/specs/E253-chacha20-held-requirements-2-3-SPEC.md:736`;
`docs/arcs/parts/crypto-primitives-K63.md:1087`, `:1228`). `E212`'s `:115`
needs no change: its `DeriveUse` case counts three for each new arm, and
`NonceMode` leaves `L` unchanged, so it takes no `TagLen`-style case.

**Prior art.** Unchanged from §10; no query run.

The SPEC reads `audited`. Lines edited in place: `:6`, `:1016`, `:1097`,
`:1121`. Lines 1 to 1199 keep their numbers.
