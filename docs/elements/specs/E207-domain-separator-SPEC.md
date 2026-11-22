---
element: E207
slug: domain-separator
title: "**The use label: every input to the sponge and the duplex opens with a label from a closed set, SHAKE256's suffix left as published**"
design: arcs/parts/crypto-primitives-K23.md
status: audited
updated: 2026-11-22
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
  a gate at phase 40 prints all sixteen and checks them (⚑ CP-72, CP-83 below).
- **Chosen shape:** Shape B, three sums over one tag byte split by quarter
  (`docs/arcs/parts/crypto-primitives-K23.md:107-117`, the call at `:142-149`),
  encoded as `:151-175` states, with the nine arms of the table at `:177-192` and two of the three its note at `:192` adds, `d-epoch` and `x-name`, with `x-seal` taking `TagLen` and `d-commit` joining `DeriveUse` by `K19` (`docs/arcs/parts/crypto-primitives-K19.md:204-206`, `:253`), ahead of the design's table at `docs/arcs/parts/crypto-primitives-K23.md:186`, whose revisit is owed (⚑ CP-83 below).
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
| the hand-off | `E206` step 3 under option L or N of `records/author-calls.md:675` (`docs/arcs/parts/crypto-primitives-K23.md:306-312`) | `E206` is `blocked` on two refusals and on `E205` (`docs/elements/specs/E206-keccak-sponge-SPEC.md:99-129`); `:675` is `unreviewed`. The encoders return `Bytes` whatever the state carrier, and nothing in this module names a state | agrees: no step here waits on `E206` or `:675` |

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
  - Two field sums: `(data Aud () (a-hop) (a-holder) (a-asker))` and
    `(data TagLen () (t64) (t128))`, with `aud-ix` giving 0, 1, 2 and
    `tag-bits` giving 64, 128.
  - The three sums: `DigestUse` with `g-commit`, `g-seam-name`; `DeriveUse` with
    `d-link`, `d-route`, `d-slice (aud Aud)`, `d-epoch`, `d-commit`; `DuplexUse` with `x-seal (tlen TagLen)`,
    `x-tag (tlen TagLen)`, `x-keystream`, `x-wrap`, `x-name` (⚑ CP-83 below).
  - `left-encode (-> I64 Bytes)`, AUSP800185:458-466 for any non-negative
    `I64`, over `dm-b1`, the one-byte helper, and a width loop that stops at 8
    bytes: a loop with no stop never returned at 2^56 (§2).
  - `digest-bits`, `derive-bits`, `duplex-bits`, each `(-> <Sum> I64)` by a
    total `case`, carrying the table's `L`: 512, 192; 256, 256, 256, 256, 256; `tag-bits t`,
    `tag-bits t`, 0, 128, 128.
  - `enc-digest`, `enc-derive`, `enc-duplex`, each `(-> <Sum> Bytes)` by a total
    `case`: the arm's tag through `dm-b1`, then `left-encode` of the sum's length
    function, then for `d-slice` one byte of `aud-ix`. Tags in decimal with hex
    comments, 0, 1; 64, 65, 66, 68, 69; 128, 129, 130, 131, 132. 67 (`0x43`) stays unwritten, `d-stage s`'s.
  - The fixture, inline in the gate as `tools/test/crypto.sh:92-140` does,
    prints each label's bytes in one `==BEGIN label==` block per arm and field
    value, sixteen blocks, and `left-encode` at 0, 64, 128, 192, 255, 256, 512,
    65535, 65536, 2^56 − 1, 2^56 and 2^63 − 1, the last three spelled in
    decimal. The fixture runs under `timeout`, so a width loop that never
    returns reads red instead of holding the suite.
- **Gate rows:** P1, C1, G1 to G5 of §4, mutants M1 to M6 and M9 to M12.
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
    printed count is 16, equal to G1's block count. It stands apart from step
    1's fixture, which holds no `case` over a sum, so an arm added to a sum
    reddens N2 and leaves G1 to G5 scored.
- **Gate rows:** N1, N2 of §4, mutants M7, M8.
- **Size:** S, about 80 gate lines.
- **Waits on:** step 1.

## 4. Conformance gate

The design's four checks (`docs/arcs/parts/crypto-primitives-K23.md:297-305`)
are G1 to G4. G5, N1 and N2 are added here: G5 measures the budget `E206` step
5 asserts, N1 the type refusal the call rests on (`:142-145`), N2 the
enumeration G3 quantifies over. The fixture prints and asserts nothing; bash
asserts.

| row | checks | mutant |
|---|---|---|
| P1 | AUSP800185's sha256 equals its `.meta`, and `:469` reads `yield 10000000 00000000` | none; a pin row |
| C1 | `chirality_blob_file "lib:prog" prog/compiler.prog \| grep -c '(module crypto/'` prints 0 | none; a measurement |
| G1 | each of the sixteen blocks equals the bytes bash builds from the design table's `T`, `L` and `F` columns (`:181-189`), and for `d-epoch` and `x-name` the note's (`:192`), for `d-commit` and `x-seal t` `K19`'s (`docs/arcs/parts/crypto-primitives-K19.md:204-206`, `:253`, `:564-565`), with its own `left_encode` | M1 to M6, M9 to M12 |
| G2 | `left-encode 0` equals P1's line read bit 0 first (AUSP800185:408-409), `01 00`; 256, 65536, 2^56 and 2^63 − 1 equal the literals `2 1 0`, `3 1 0 0`, `8 1 0 0 0 0 0 0 0` and `8 127 255 255 255 255 255 255 255`, read from the definition at AUSP800185:461-466, which fix the digit order and the top width apart from bash's own `left_encode`; all twelve values equal bash's `left_encode` | M3 |
| G3 | sixteen blocks, and no block equals or begins another, over all 240 ordered pairs | M1, M2, M9, M11, M12 |
| G4 | `DigestUse` tags in 0 to 63, `DeriveUse` in 64 to 127, `DuplexUse` in 128 to 191, none in 192 to 255 | M4 |
| G5 | every block is 3 to 5 B, so `103 − max` is at least 98 | M3, M6 |
| N1 | the three cross-sum programs fail with the `checked against a different data type` diagnostic naming the arm; their twins compile | M7 |
| N2 | the second fixture compiles with its three total `case`s and prints 16 | M8 |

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
- **M8** a third arm added to `DigestUse` with its length and its encoder case,
  so the module still loads. The second fixture's `cov-digest` is refused,
  `load: non-exhaustive case`, as probe N2 measured, and N2 goes red on that
  diagnostic. Step 1's fixture still loads and prints its sixteen blocks, so G1
  to G5 hold: the new arm is unprinted, which is the hole N2 closes.

- **Baseline:** no `lib/crypto/domain.chiral`, no `tools/test/domain.sh`, no
  phase 40.
- **Expected:** after step 1, phase 40 prints P1, C1 and G1 to G5 `ok` and M1 to
  M6 and M9 to M12 each red where the table says; after step 2, N1 and N2 `ok` and M7, M8 red.
  `registration.sh` stays green.
- **Named phase:** "the use label (E207)", `domain.sh`, phase 40.
- **Done when:** `tools/test/domain.sh` prints every row `ok` with all twelve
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
  - the tree's node labels: `K6` (`:261`), six arms and the field sum `Band`, each landing at `K6`'s mint (⚑ below);
  - a derivation context's fields and their framing past one field, `encode_string`
    on all but the last (`:173-175`): `K35` (`:262`), minted as `E216`; and `E216`'s arm `d-stage s`, held until the stage set has an owner (⚑ CP-72 below);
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
  length case and encoder case, and G1, G3 and N2 rerun at 16 + n strings (14 + n before CP-83).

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
  holds 67, so G3, G4 and G5 hold and G1 alone goes red. This is the mutant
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
SPEC's sixteen strings.

| sum | arm | T | L | F | bytes, decimal | owner | consumer |
|---|---|---|---|---|---|---|---|
| `DuplexUse` | `x-seal t` | 128 (`0x80`) | `tag-bits t`: 64 or 128 | none, `t` read by `L`, as `x-tag` | `128 1 64`, `128 1 128` | `E244`, `docs/arcs/parts/crypto-primitives-K19.md:253` | `E244` step 4's `seal` and `open`; `E212`'s step 4 rows |
| `DeriveUse` | `d-commit` | 69 (`0x45`) | 256 | none | `69 2 1 0` | `E244`, `docs/arcs/parts/crypto-primitives-K19.md:204-206`, `:564-565` | `E244`'s `seal-committed` and `open-committed`, through `E206`'s `derive` (`docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:213`) |

`x-seal t128` keeps the string the field-free arm printed, `128 1 128`, so
every 128-bit seal's bytes are unchanged. The two `x-seal` strings share their
tag and length and differ at byte 3, as `x-tag`'s pair does (§2 `:57`); tag 69
is held by one string. Twelve arms and sixteen strings: G1 at 16 blocks, G3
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
  row holds it, so the arm has no field sum to case over.

Neither step waits on `E206`. The encoders return `Bytes` and name no sponge
state (§2 `:66`); `d-commit`'s bytes need no `derive`, and what waits on
`E206` is its consumer, `E244`'s committing pair. `E206` is `blocked` on
`enforcement/N53` (`E331`, specced) and `enforcement/N54` (`open`, no design).
Steps 1 and 2 still wait on the order that holds the crypto lane until the
memopts track finishes, and the gate's file kind is
`records/author-calls.md:698`'s, a trigger of its own
(`docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:65`).

This SPEC is ahead of its design on two arms. The `K23` design's table still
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
