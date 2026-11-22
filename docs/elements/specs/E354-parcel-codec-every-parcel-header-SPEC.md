---
element: E354
slug: parcel-codec-every-parcel-header
title: "**The parcel codec: every parcel is header, payload and tag at its medium's fixed length, encoded and decoded by one pair of total …"
design: arcs/parts/shrednet-SN10.md
status: audited
updated: 2026-11-22
---

# E354 SPEC: **The parcel codec: every parcel is header, payload and tag at its medium's fixed length, encoded and decoded by one pair of total …

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/shrednet-SN10.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

## 1. Deliverable

- **After this runs:** `lib/protocol/shrednet/parcel.chiral` defines
  `parcel-crypto-form`, `SlotId` (`slot-idle`, `slot-deliver`, `slot-next` at
  `(refine I64 (>= 1) (<= 65534))`), `ParcelSlot`, `Parcel` at `CryptoForm`
  then `(n I64) (h I64)` with its header an `(Arr (ParcelSlot f) h)` and its
  body `E351`'s `(Payload f n h)`, `ParcelField`, `ParcelMade`,
  `ParcelDecoded`, `ParcelEncoded`, `parcel-field-width`, `parcel-length`,
  `parcel-make`, `parcel-idle`, `enc-parcel` and `dec-parcel`. A frame on a
  link at `(2048 8)` is 2404 B, at `(1024 8)` 1380 B and at `(256 3)` 402 B:
  a 4 B field naming its parcel's pair, the parcel, and zero padding,
  byte-equal to nine committed golden files. Phase 152
  (`tools/test/parcel.sh`, native judge `prog/gate-parcel.chiral`) is green on
  rows G1 to G5, T1, T2, TOT, D1 to D6, M1 to M3, E1, E2 and L1 to L4, and each of the nineteen mutants K1 to K17, KC1 and KC2 reads its pinned red set (§4, §7).
- **Chosen shape:** Shape A, the header an `(Arr (ParcelSlot f) h)` so the
  slot count is the type's (design §5, `docs/arcs/parts/shrednet-SN10.md:231-237`;
  decisions 1 to 13, 15, 16 and 22 at `:241-256`, `:262`; the face at
  `:264-290`; the round trip at `:292-296`).
- **Non-goals:** the blinding element (decision 14, `shrednet/SN31`); the
  audience views and reading slot 0 (decision 18, `shrednet/SN12`, minted
  `E358`, which adds `parcel-audience` to this module later at the anchor
  Step 1 leaves); forwarding, re-padding and the replay cache (decisions 18
  and 19, `shrednet/SN19`); the budget comparison of each width against its
  line (decision 16, `shrednet/SN11`, `E355`); `E212`'s tag type on the check
  and tag fields (decision 22, `shrednet/SN30`); kept constructors (decision
  20, `enforcement/N54`); any seal or check computed (`shrednet/SN30`). No
  compiler change, so no generation and no promotion.

## 2. What the code forces

Read 2026-11-19 at `7cd60dd9` and re-checked at `6933bc5a`. Every probe below
was compiled by the promoted `bin/chirality-bin` `efb42830` (2,150,776 B) over
a scratch overlay root holding Step 1's text, a copy of `E341`'s kind and
`E351`'s Step 1 text with its reader `payload-bytes`,
resolved by `chirality_blob_file "<overlay>:lib:prog"`, under
`tools/contain/contain.sh` at the 3072 MB cap (peak 34 MB); sources sit in
this run's scratchpad, outside the tree. **Measured, unpinned.** The SPEC
audit re-ran every probe at `38d5c5cc` on the promoted `bin/chirality-bin`
`df30ae8b` (2,163,071 B) over the same overlay, carrying every row of §3
Step 3 (G1 to G4 over the six files, T1, TOT, D1 to D4, M1 to M3, E1 with a
31 B key, the ten load files) under every mutant, KC1 and KC2 included; peak
80 MB over the fixtures, 685 and 687 MB for the two kernel builds.

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `lib/protocol/shrednet/`, `crypto-form.chiral` and `payload.chiral` (`docs/elements/specs/E341-security-index-every-shrednet-values-SPEC.md:27-36`; `docs/elements/specs/E351-parcel-size-h-per-medium-SPEC.md:18-27`, Step 0 at `:121-136`) | built before this element (design §6 build order, `:407-408`) | neither file exists at `6933bc5a`; `E341` and `E351` are SPEC audited and unbuilt, and `E351` builds after `E342` and `E341` (`:56`, `:420`) | **constrains:** the build order is `E342`, then `E341`, then `E351`, then E354. Step 0 refuses to start unless all three have landed |
| `Payload`'s bytes, design decision 11 (`:251`); `E351`'s reader row and Step 1 (`docs/elements/specs/E351-parcel-size-h-per-medium-SPEC.md:62`, `:178-181`); `enforcement/N54` (`docs/arcs/enforcement-arc.md:608`) | encode reads the payload's length against `n`, by casing the field (design `:272-273`) | casing `payload` open from `parcel.chiral` is refused once `N54` keeps the constructor in `payload.chiral`. `E351`'s audited SPEC adds `payload-bytes` at `(-> (0 f CryptoForm) (0 n I64) (0 h I64) (Payload f n h) Bytes)`, its one reader, naming this encode as a consumer (`:62`). The probe's overlay carried that text. Step 1's module spells `payload-bytes` once, in `enc-parcel`, and no `(payload ` pattern; under `E351`'s K6 edit to the reader (`docs/elements/specs/E351-parcel-size-h-per-medium-SPEC.md:342`) both `(256 3)` encodings carry `61` bytes from offset 126, the payload's first byte, so encode takes the payload from the reader alone | **constrains:** `enc-parcel` reads the bytes through `payload-bytes`, and no def here cases `payload`. Fixtures read a payload the same way |
| `medium-pair?`, `E351` Step 1 (`docs/elements/specs/E351-parcel-size-h-per-medium-SPEC.md:163-167`); `E351` design decision 2 (`docs/arcs/parts/shrednet-SN8.md:243`) | the codec judges "the pair a row" (decisions 10 to 12) | the three rows are held once, in `medium-pair?`, and an arm spelling another pair holds nothing | **constrains:** every row test here calls `medium-pair?`; the module spells no row literal |
| `payload-make`'s arms, `E351` Step 1 (`:169-176`) | decode maps the two refusals to the first two arms (decision 10) | three arms; in `parcel-idle` the payload is `n` zero bytes after the row test, so neither refusal is reachable, but the case must name both | **constrains:** `dec-parcel` maps `payload-no-medium` to `parcel-dec-no-medium` and `payload-wrong-length` to `parcel-dec-length`; `parcel-idle` maps both to `parcel-no-medium`, the arm of the test that would have failed first |
| `buf-new`, `bbuf-new`, `lib/memory/buf.chiral:41`, `:59` | the header built inside `seal-arr` (Shape A costs, `:189-192`) | both take their length at `(w n (refine I64 (>= 0) (< 576460752303423488)))`. A helper taking `h` at a plain `(w h I64)` failed `load: cannot prove refinement` | **constrains:** the three header builders take `h` at that refinement, and each public def guards `(<i h 0)` and `(<i h 576460752303423488)` after its row test; the byte builders guard their length the same way |
| `buf-put`, `bbuf-put`, `arr-get` at `(refine I64 (>= 0) (< n))`, `lib/memory/buf.chiral:42`, `:47`, `:60` | the two-guard form (design R4b, `:98`) | every loop index guarded by `(<i i 0)` false then `(<i i h)` true loads | agrees |
| `bbuf-fill-from`, `lib/memory/buf.chiral:78-88` | none named; design §6 size allows a `Bbuf` loop in place of `bslice` (`:420-423`) | it writes source byte `i` to position `i`, with no source offset, so it cannot copy the payload out of the middle of the input | **constrains:** a module loop `parcel-copy-fill` writes source byte `at + i` to `i`; the module adds no `bslice` and no `str-sub`, so `records/bounds-census.md:3-11` (Phase 116) gains no row |
| `slot-next`'s refinement, design R5 and R5e (`:99-100`) | a total id read over every 16-bit value | `slot-id-of` guards `(<i v 1)` and `(<i 65534 v)` and loads; all 65536 values decode and re-encode to themselves (probe line `d4 ids 65536`) | agrees |
| `pack-u16`, `unpack-u16`, `lib/prelude/prelude.chiral:103-104` | little-endian (design B1, B3) | the routed encodings match files written from decision 7's table with id 258 as `02 01` | agrees |
| `length`, `lib/prelude/list.chiral:15` | a route of at most `h - 1` links (decision 12) | the module imports `prelude/list` for `length` over the refined list | agrees |
| `E341`'s census (Phase 138, `docs/elements/specs/E341-security-index-every-shrednet-values-SPEC.md:27-36`) | every data under the directory takes `CryptoForm` first; the one constant `<part>-crypto-form` | `SlotId`, `ParcelSlot`, `Parcel`, `ParcelField`, `ParcelMade`, `ParcelDecoded` and `ParcelEncoded` take `(f CryptoForm)` first; the module's one `insecure` is `(def parcel-crypto-form CryptoForm insecure)` | agrees. Fixtures and judge spell no `insecure` |
| `E342`'s name check, rules at `docs/arcs/parts/shrednet-SN41.md:269-270` (questions 5 to 7); the subject root `lib/protocol/shrednet/` | the face's 35 names free (design §2, `:79`) | re-grepped at `6933bc5a` over `lib/`, `prog/`, `tools/`: no definition site of any face name, nor of the seventeen helpers Step 1 adds (`parcel-width`, `parcel-slot-length`, `parcel-zeros`, `parcel-copy-fill`, `parcel-copy`, `parcel-nonzero-at`, `slot-id-of`, `slot-id-value`, `parcel-slot-zero`, `parcel-route-fill`, `parcel-route-slots`, `parcel-zero-slots`, `parcel-dec-slot`, `parcel-dec-fill`, `parcel-dec-slots`, `parcel-dec-zeros`, `parcel-enc-slots`). Their components (`parcel`, `slot`, `id`, `of`, `value`, `width`, `length`, `zeros`, `zero`, `copy`, `fill`, `nonzero`, `at`, `route`, `dec`, `enc`, `slots`) are SN41's own words or the tree's (`any-nonzero`, `lib/module/sig-derive.chiral:25`); none is a component word and no name is a bare word. `slot-get` and `slot-set` exist in `lib/typing/kernel.chiral:509-510` and are not taken | agrees. The build runs Phase 139 once beside Phase 152 |
| the face, design `:264-290` | the face's types | loads as written; `parcel-field-width` takes `(0 f CryptoForm) I64 (ParcelField f)`, so internal readers go through `parcel-width`, which fixes `f` at `parcel-crypto-form` | **constrains:** one helper `parcel-width`; `parcel-slot-length` is 42 computed from three arms, so no `42` literal stands in the module |
| `dec-parcel`'s order, decision 10 (`:250`), as revisit SN-16 amends it | the link's pair a row, the exact frame length, the field, zeros, padding, then slots | measured on the amended text (§7): `L - 1`, `L + 1`, 0 bytes at `(2048 8)` answer `length 2403`, `length 2405`, `length 0` (the arm carries the input's length, and `L` is 2404); `(7 7)`, `(2048 3)` (handed the radio idle frame) and `(2^40 8)` answer `no-medium`; a nonzero byte at offset 6, 332, 2388 at `(2048 8)` and 401 at `(256 3)` answers `form` at that offset; a field naming `(7 7)`, `(2048 3)` or `(0 0)` answers `no-medium`, a row wider than the link `wide`, a narrower row other than the one asked `pair <n> <h>`; a nonzero padding byte `pad` at its offset; each of the nine golden files decodes, again at the pair it names where it answers `pair`, and re-encodes equal. ⚑ *Before SN-16, at the frame without its field, this read `length 2399`, `length 2401` and offsets 2, 328, 2384, 397* | agrees |
| `enc-parcel`, decision 11 (`:251`) | width and zero re-checks, never truncating | measured over values built by the open constructors at `(256 3)`: a 31 B key, built by `seal-bytes` over `bbuf-new` at 31, answers `width key 31`; 255 B payload `width payload 255`; tag byte 5 nonzero `form 391`; key byte 3 nonzero `form 9`; a value at `(7 7)` `no-medium`; a `(1024 8)` parcel at a `(256 3)` link and a `(2048 8)` one at `(1024 8)` `wide` (§7; `form 387` and `form 5` before SN-16) | agrees |
| `parcel-make`, decision 12 (`:252`) | `h - 1` links made, `h` long, `(7 7)` no medium | measured at `(256 3)`: `[1, 258]` made, the empty route made, `[1, 2, 3]` `route-long 3`; at `(7 7)` `no-medium` | agrees |
| the golden files, design `:298-304` | written from decision 7's table and not by the codec | written by revisit SN-16 from the amended table by a separate script; the codec's nine encodings are byte-equal to them. sha256 in §3 Step 2 | agrees |
| the design's mutants K1 to K6 (`:334-338`) | each reds its named rows | measured; red sets in §4 | agrees |
| the design's gate (`:311-333`) | M2, M3, D2 and L3 have no mutant | the row tests and the route bound go unmutated, and L1 to L4 rest on the kernel | **constrains:** four module mutants join, K7 (route bound `<=`), K8 (`parcel-make` skips the row test), K9 (`dec-parcel` skips it), K10 (`slot-next`'s refinement dropped); `E351`'s two kernel mutants at `lib/typing/kernel.chiral:860` (`docs/elements/specs/E351-parcel-size-h-per-medium-SPEC.md:343-344`) join, KC1 reding `l1r` and `l2s` (two literals) and KC2 reding `l2r` (a literal against the variable `h`), so every L refusal half but L4's has a mutant. Each needle in §4 occurs once in Step 1's text, so the one-line `edit` applies; Step 1 writes the heads of `parcel-make` and `dec-parcel` on one line each so K8 and K9 differ |
| the load rows, design `:329-333` | L1 to L4 refused | measured: L1 `load: type mismatch`; L2 at a seat and through a def generic in `h`, `load: type mismatch` both; L3 `(slot-next 0)` and `(slot-next 65535)`, `load: cannot prove refinement` both; L4 `load: cannot prove refinement`. Each accept twin runs to exit 42 | **constrains:** every L row carries an accept twin, `E351`'s pattern (`:64`) |
| fixture names, `tools/test/arity.sh:39-44` | none named | three censuses grep `lib prog tools` for `^\((def\|data\|declare) <name>` | **constrains:** fixture names take `pcf-`, judge names `gpc-`; neither prefix has a site at `6933bc5a` nor at `38d5c5cc` |
| the round trip's compare (T1) | none named | compared through `slot-id-value`, a slot's id reads alike on both sides under K4, which edits that def: the audit measured all twelve `t1` lines `same` under K4. Compared arm by arm, K4 reds T1 idle and empty at every row and routed at `(2048 8)` and `(1024 8)` | **constrains:** `pcf-same` compares each slot's `SlotId` by casing both (`slot-idle`, `slot-deliver`, `slot-next` with its value by `=i`), never through the module's id defs |
| one child for every text row | none named | under K1 the decoder reads past a short input: the audit's TOT child died on SIGSEGV (exit 139) after its first decode, and D1's three inputs read `decoded`. In one child with the rest, the crash reds every text row and the red set rests on where the arena ends | **constrains:** `rows.chiral` defines no `compile-main`; the front end appends three, one each for the TOT lines, the D1 lines and the rest, so K1 reds TOT and D1 whichever way the overread goes |
| the fixture directory, `tools/test/user-refusal.sh:62` | `tools/test/samples/e<NN>/` (design `:298`) | Phase 44 reads `tools/test/samples/*.chiral` at the top level alone | agrees: `tools/test/samples/e354/` |
| writing bytes from a fixture, `lib/ports/fd.port:35`; `put`, `lib/ports/stdio.port:11` | none named | `write-fd 1` writes a `Bytes` whole, NUL bytes included (precedent `tools/test/samples/e170_port_zeros.prog:98`) | **constrains:** the encoding fixtures write through `write-fd 1`; text rows through `put` |
| comparing bytes in the judge, `ob-stdout` and `ex-eq`, `lib/evidence/expect.chiral:62`, `:94`; `gj-read-path`, `lib/evidence/gate-judge.chiral:88-95` | none named | an `ob-stdout` holds `Bytes` and `ex-eq` compares them whole; `gj-read-path` reads a file as `Bytes` | agrees: a G row is `(ex-eq (ob-stdout <golden>))` against the child's stdout, so the judge slices nothing |
| one fixture, nine encodings | none named | a judge child takes no stdin (it inherits the judge's, read to EOF, `lib/evidence/gate-judge.chiral:137-138`) | **constrains:** `enc.chiral` and `redo.chiral` define no `compile-main`; the front end resolves each once and appends one `compile-main` per golden, `E350`'s and `E271`'s form (`tools/test/route.sh:65`), the redo line carrying the golden's absolute path |
| the bounds census, `records/bounds-census.md:3-6` | none | every `str-sub` and `bslice` in `lib/` and `prog/` carries a verdict | **constrains:** the module and the judge add none |
| the registration witness, `prog/gate-registration.chiral:31-38` | none | every judge named by a `judge_build` call or the one assignment it reads | **constrains:** one `JUDGE=` line (precedent `tools/test/user-refusal.sh:40`) |
| the compiler closure | a leaf (design §6 size, `:419-420`) | nothing the compiler imports reaches `protocol/shrednet/` | agrees: no generation is owed (`docs/definitions/working-discipline.md:23`, `:72`) |
| `tools/test/run-tests.sh` | one phase line (design `:418-419`) | the working copy carries another lane's uncommitted hunks; the last dispatch line at HEAD is `run_phase 147` (`route.sh`) | **constrains:** the patch is cut against the index's copy, as `E342`'s and `E351`'s SPECs place theirs |
| the phase number | none | claims: 147 `E350` (built), 148 `E349`, 149 `E352`, 150 `E209`, 151 `E351` (`docs/elements/specs/E351-parcel-size-h-per-medium-SPEC.md:25`, `:71`). `Phase 152` and `run_phase 152` occur nowhere under `docs/`, `records/`, `tools/` or `.planning/`, working tree included, at `6933bc5a`, nor under those and `lib/`, `prog/` outside this file at `38d5c5cc`, where the untracked drafts `E355` and `E358` claim no phase | **constrains:** Phase 152, re-grepped at Step 0 |

- **Constraints carried into §3:** the order `E342`, `E341`, `E351`, E354;
  the payload read through `E351`'s reader `payload-bytes`; `medium-pair?` the one row test; the refined `h` on the header
  builders and the guards; `parcel-copy-fill` in place of `bslice`;
  `parcel-width`; the one-line heads of `parcel-make` and `dec-parcel`; K7 to
  K10, KC1 and KC2; accept twins; appended `compile-main` lines, three of them
  for `rows.chiral`; T1's arm-by-arm id compare; `pcf-` and `gpc-`;
  `write-fd 1`; the `JUDGE=` line; the index-cut phase commit; Phase 152; the
  `E358` anchor.
- **Refusals:** none. Every target admits Shape A.

**Prior art.** The design's rows stand: HORNET's fixed-length forwarding
segments re-padded per hop and its padded header and payload (FD-117,
`HORNET15:664-668`, `:681-683`, `:1617-1619`), Sphinx's identifier bound
(FD-53, `SPHINXOAK09:924-929`), Loopix's one length (`LOOPIX:431-433`),
WireGuard's reserved zeros and absent length field (`WGWHITEPAPER:510-512`,
`:734-743`), and LangSec's full recognition before use (FD-67,
`records/findings.md:2308`). Strict reserved-zero checking in a deployed
receiver, and an `FD` row reading `WGWHITEPAPER`, stay owed (design `:152-158`).
This SPEC's own fork, golden files written from the offset table by a script
separate from the codec and checked byte for byte, with one mutant per
refusal site, is the known-answer test (FD-54's KAT inventory,
`records/findings.md:1409`, `:1445`) and FD-73's one-negative-fixture-per-premise
method (`records/findings.md:2818`). Queries run over `records/findings.md`
this stage: `golden`, `known-answer`, `reserved`; the second finds FD-54's
row, the others nothing on point.

## 3. Change plan (ordered, commit-sized)

### Step 0: the base check

- **Target:** none written.
- **Change:** at the build's HEAD confirm that `E342`, `E341` and `E351`
  have landed: `run_phase 139`, `run_phase 138` and `run_phase 151` in
  `tools/test/run-tests.sh`; `lib/protocol/shrednet/crypto-form.chiral` and
  `lib/protocol/shrednet/payload.chiral` tracked. Read `E351`'s committed
  module for `payload-bytes` at the signature its SPEC gives (`:178-181`);
  absent, the run stops and returns to the session, since encode would have
  to case `payload` open.
  Re-run §2's name grep (no definition site of the face names, the seventeen
  helpers, or a `pcf-` or `gpc-` name); confirm `lib/protocol/shrednet/parcel.chiral`,
  `tools/test/samples/e354/`, `prog/gate-parcel.chiral` and
  `tools/test/parcel.sh` absent; re-grep `Phase 152` and `run_phase 152`. Any
  hit stops the run.
- **Size:** none.

### Step 1: the module

- **Target:** `lib/protocol/shrednet/parcel.chiral`, new.
- **Change:** this text, measured in §2 and, as revisit SN-16 amends it, in §7. The header comment spells no needle of §4's
  table and no `insecure`. The closing comment is the anchor `shrednet/SN12`
  (`E358`) appends `parcel-audience` under; this element defines nothing
  there. No `module` coordinate, as `E341`'s and `E351`'s modules carry none.

  ```
  ; parcel.chiral -- the parcel codec (E354, docs/elements/specs/E354-parcel-codec-every-parcel-header-SPEC.md;
  ; design docs/arcs/parts/shrednet-SN10.md). A parcel at its route's pair (n h)
  ; is h header slots of a 2 B little-endian link id, 32 B of per-hop key material
  ; and an 8 B per-hop check, then n payload bytes, then a 16 B end-to-end tag. A
  ; frame at its link's pair (m g) is the parcel's pair as two 2 B little-endian
  ; words, the parcel, then zero padding to the frame's length at (m g); the pair
  ; is a row no wider than (m g). Slot ids: 0 idle and pad, 65535 delivery, 1 to
  ; 65534 a link. Widths are read from parcel-field-width. This form writes the
  ; key, check and tag as zeros and refuses any other byte in them or in the
  ; padding, on both sides; until enforcement/N54 the encoder re-checks values.

  (import "prelude/prelude")
  (import "prelude/list")
  (import "memory/buf")
  (import "protocol/shrednet/crypto-form")
  (import "protocol/shrednet/payload")

  (def parcel-crypto-form CryptoForm insecure)

  (data SlotId ((f CryptoForm))
    (slot-idle)
    (slot-deliver)
    (slot-next (id (refine I64 (>= 1) (<= 65534)))))

  (data ParcelSlot ((f CryptoForm))
    (parcel-slot (id (SlotId f)) (key Bytes) (check Bytes)))

  (data Parcel ((f CryptoForm) (n I64) (h I64))
    (parcel (slots (Arr (ParcelSlot f) h)) (body (Payload f n h)) (tag Bytes)))

  (data ParcelField ((f CryptoForm))
    (pf-link-id) (pf-key) (pf-check) (pf-payload) (pf-tag) (pf-pair))

  (data ParcelMade ((f CryptoForm) (n I64) (h I64))
    (parcel-made (p (Parcel f n h)))
    (parcel-route-long (len I64))
    (parcel-no-medium))

  (data ParcelDecoded ((f CryptoForm) (n I64) (h I64))
    (parcel-decoded (p (Parcel f n h)))
    (parcel-dec-no-medium) (parcel-dec-wide) (parcel-dec-pair (n I64) (h I64))
    (parcel-dec-length (len I64))
    (parcel-dec-form (at I64)) (parcel-dec-pad (at I64)))

  (data ParcelEncoded ((f CryptoForm))
    (parcel-encoded (bytes Bytes))
    (parcel-enc-no-medium) (parcel-enc-wide)
    (parcel-enc-width (field (ParcelField f)) (len I64))
    (parcel-enc-form (at I64)))

  (def parcel-field-width (-> (0 f CryptoForm) I64 (ParcelField f) I64)
    (lam (f n pf)
      (case pf
        (pf-link-id 2)
        (pf-key 32)
        (pf-check 8)
        (pf-payload n)
        (pf-tag 16) (pf-pair 4))))

  (def parcel-width (-> I64 (ParcelField parcel-crypto-form) I64)
    (lam (n pf) (parcel-field-width parcel-crypto-form n pf)))

  (def parcel-slot-length I64
    (+ (parcel-width 0 pf-link-id) (+ (parcel-width 0 pf-key) (parcel-width 0 pf-check))))

  (def parcel-length (-> I64 I64 I64)
    (lam (n h)
      (+ (parcel-width 0 pf-pair) (+ (* h parcel-slot-length) (+ (parcel-width n pf-payload) (parcel-width n pf-tag))))))

  (def parcel-zeros (-> I64 Bytes)
    (lam (k)
      (case (<i k 0)
        (true (brepeat (pack-u16 0) 0))
        (false (case (<i k 576460752303423488)
          (false (brepeat (pack-u16 0) 0))
          (true (seal-bytes k (row) (lam (s u) (bbuf-new s k 0)))))))))

  (declare parcel-copy-fill (=> (row (st s)) (0 s Region) (w k I64) (Bbuf s k) Bytes I64 I64 Unit))
  (def parcel-copy-fill
    (lam (s k bb b at i)
      (case (<i i 0)
        (true unit)
        (false (case (<i i k)
          (false unit)
          (true (case (bbuf-put s k bb i (bget b (+ at i)))
            ((unit) (parcel-copy-fill s k bb b at (+ i 1))))))))))

  (def parcel-copy (-> I64 Bytes I64 Bytes)
    (lam (k b at)
      (case (<i k 0)
        (true (brepeat (pack-u16 0) 0))
        (false (case (<i k 576460752303423488)
          (false (brepeat (pack-u16 0) 0))
          (true (seal-bytes k (row) (lam (s u)
            (let (bb (bbuf-new s k 0))
              (case (parcel-copy-fill s k bb b at 0) ((unit) bb)))))))))))

  (declare parcel-nonzero-at (-> Bytes I64 I64 I64))
  (def parcel-nonzero-at
    (lam (b i end)
      (case (<i i end)
        (false -1)
        (true (case (=i (bget b i) 0)
          (true (parcel-nonzero-at b (+ i 1) end))
          (false i))))))

  (def slot-id-of (-> I64 (SlotId parcel-crypto-form))
    (lam (v)
      (case (<i v 1)
        (true slot-idle)
        (false (case (<i 65534 v)
          (true slot-deliver)
          (false (slot-next v)))))))

  (def slot-id-value (-> (SlotId parcel-crypto-form) I64)
    (lam (id)
      (case id
        (slot-idle 0)
        (slot-deliver 65535)
        ((slot-next v) v))))

  (def parcel-slot-zero (ParcelSlot parcel-crypto-form)
    (parcel-slot slot-idle (parcel-zeros (parcel-width 0 pf-key)) (parcel-zeros (parcel-width 0 pf-check))))

  (declare parcel-route-fill (=> (row (st s)) (0 s Region) (w h I64) (Buf s (ParcelSlot parcel-crypto-form) h) (List (refine I64 (>= 1) (<= 65534))) I64 Unit))
  (def parcel-route-fill
    (lam (s h bf r i)
      (case (<i i 0)
        (true unit)
        (false (case (<i i h)
          (false unit)
          (true (case r
            (nil (buf-put s (ParcelSlot parcel-crypto-form) h bf i (parcel-slot slot-deliver (parcel-zeros (parcel-width 0 pf-key)) (parcel-zeros (parcel-width 0 pf-check)))))
            ((cons x rest)
              (case (buf-put s (ParcelSlot parcel-crypto-form) h bf i (parcel-slot (slot-next x) (parcel-zeros (parcel-width 0 pf-key)) (parcel-zeros (parcel-width 0 pf-check))))
                ((unit) (parcel-route-fill s h bf rest (+ i 1))))))))))))

  (def parcel-route-slots (-> (w h (refine I64 (>= 0) (< 576460752303423488))) (List (refine I64 (>= 1) (<= 65534))) (Arr (ParcelSlot parcel-crypto-form) h))
    (lam (h r)
      (seal-arr (ParcelSlot parcel-crypto-form) h (row) (lam (s u)
        (let (bf (buf-new s (ParcelSlot parcel-crypto-form) h parcel-slot-zero))
          (case (parcel-route-fill s h bf r 0) ((unit) bf)))))))

  (def parcel-zero-slots (-> (w h (refine I64 (>= 0) (< 576460752303423488))) (Arr (ParcelSlot parcel-crypto-form) h))
    (lam (h)
      (seal-arr (ParcelSlot parcel-crypto-form) h (row) (lam (s u)
        (buf-new s (ParcelSlot parcel-crypto-form) h parcel-slot-zero)))))

  (def parcel-dec-slot (-> Bytes I64 (ParcelSlot parcel-crypto-form))
    (lam (b at)
      (parcel-slot (slot-id-of (unpack-u16 b at))
        (parcel-copy (parcel-width 0 pf-key) b (+ at (parcel-width 0 pf-link-id)))
        (parcel-copy (parcel-width 0 pf-check) b (+ at (+ (parcel-width 0 pf-link-id) (parcel-width 0 pf-key)))))))

  (declare parcel-dec-fill (=> (row (st s)) (0 s Region) (w h I64) (Buf s (ParcelSlot parcel-crypto-form) h) Bytes I64 Unit))
  (def parcel-dec-fill
    (lam (s h bf b i)
      (case (<i i 0)
        (true unit)
        (false (case (<i i h)
          (false unit)
          (true (case (buf-put s (ParcelSlot parcel-crypto-form) h bf i (parcel-dec-slot b (+ (parcel-width 0 pf-pair) (* i parcel-slot-length))))
            ((unit) (parcel-dec-fill s h bf b (+ i 1))))))))))

  (def parcel-dec-slots (-> (w h (refine I64 (>= 0) (< 576460752303423488))) Bytes (Arr (ParcelSlot parcel-crypto-form) h))
    (lam (h b)
      (seal-arr (ParcelSlot parcel-crypto-form) h (row) (lam (s u)
        (let (bf (buf-new s (ParcelSlot parcel-crypto-form) h parcel-slot-zero))
          (case (parcel-dec-fill s h bf b 0) ((unit) bf)))))))

  (declare parcel-dec-zeros (-> I64 Bytes I64 I64))
  (def parcel-dec-zeros
    (lam (h b i)
      (case (<i i h)
        (false -1)
        (true (let (at (+ (parcel-width 0 pf-pair) (+ (* i parcel-slot-length) (parcel-width 0 pf-link-id))))
          (let (z (parcel-nonzero-at b at (+ at (+ (parcel-width 0 pf-key) (parcel-width 0 pf-check)))))
            (case (<i z 0)
              (true (parcel-dec-zeros h b (+ i 1)))
              (false z))))))))

  (def parcel-make (-> (w n I64) (w h I64) (List (refine I64 (>= 1) (<= 65534))) (Payload parcel-crypto-form n h) (ParcelMade parcel-crypto-form n h))
    (lam (n h route pl) (case (medium-pair? n h)
        (false parcel-no-medium)
        (true (let (len (length (refine I64 (>= 1) (<= 65534)) route))
          (case (<i len h)
            (false (parcel-route-long len))
            (true (case (<i h 0)
              (true parcel-no-medium)
              (false (case (<i h 576460752303423488)
                (false parcel-no-medium)
                (true (parcel-made (parcel (parcel-route-slots h route) pl (parcel-zeros (parcel-width n pf-tag)))))))))))))))

  (def parcel-idle (-> (w n I64) (w h I64) (ParcelMade parcel-crypto-form n h))
    (lam (n h) (case (medium-pair? n h)
        (false parcel-no-medium)
        (true (case (<i h 0) (true parcel-no-medium)
          (false (case (<i h 576460752303423488) (false parcel-no-medium)
            (true (case (payload-make parcel-crypto-form n h (parcel-zeros (parcel-width n pf-payload)))
              ((payload-made pl) (parcel-made (parcel (parcel-zero-slots h) pl (parcel-zeros (parcel-width n pf-tag)))))
              ((payload-wrong-length len) parcel-no-medium) (payload-no-medium parcel-no-medium))))))))))

  (declare parcel-enc-slots (-> (w h I64) I64 (Arr (ParcelSlot parcel-crypto-form) h) I64 Bytes (ParcelEncoded parcel-crypto-form)))
  (def parcel-enc-slots
    (lam (h n sl i acc)
      (case (<i i 0)
        (true (parcel-encoded acc))
        (false (case (<i i h)
          (false (parcel-encoded acc))
          (true (case (arr-get (ParcelSlot parcel-crypto-form) h sl i)
            ((parcel-slot id k c)
              (case (=i (blen k) (parcel-width n pf-key))
                (false (parcel-enc-width pf-key (blen k)))
                (true (case (=i (blen c) (parcel-width n pf-check))
                  (false (parcel-enc-width pf-check (blen c)))
                  (true (let (z (parcel-nonzero-at (bcat k c) 0 (+ (blen k) (blen c))))
                    (case (<i z 0)
                      (false (parcel-enc-form (+ (parcel-width n pf-pair) (+ (* i parcel-slot-length) (+ (parcel-width n pf-link-id) z)))))
                      (true (parcel-enc-slots h n sl (+ i 1)
                        (bcat acc (bcat (pack-u16 (slot-id-value id)) (bcat k c)))))))))))))))))))

  (def enc-parcel (-> (w m I64) (w g I64) (w n I64) (w h I64) (Parcel parcel-crypto-form n h) (ParcelEncoded parcel-crypto-form))
    (lam (m g n h p)
      (case (and (medium-pair? m g) (medium-pair? n h))
        (false parcel-enc-no-medium)
        (true (case (and (<=i n m) (<=i h g)) (false parcel-enc-wide)
          (true (case p
            ((parcel sl body t)
              (let (bs (payload-bytes parcel-crypto-form n h body))
                (case (=i (blen bs) (parcel-width n pf-payload))
                  (false (parcel-enc-width pf-payload (blen bs)))
                  (true (case (=i (blen t) (parcel-width n pf-tag))
                    (false (parcel-enc-width pf-tag (blen t)))
                    (true (let (r (parcel-enc-slots h n sl 0 (bcat (pack-u16 n) (pack-u16 h))))
                     (case r
                      ((parcel-encoded hd)
                        (let (z (parcel-nonzero-at t 0 (blen t)))
                          (case (<i z 0)
                            (false (parcel-enc-form (+ (blen hd) (+ n z))))
                            (true (parcel-encoded (bcat hd (bcat bs (bcat t (parcel-zeros (- (parcel-length m g) (parcel-length n h)))))))))))
                      (_ r))))))))))))))))

  (def dec-parcel (-> (w m I64) (w g I64) (w n I64) (w h I64) Bytes (ParcelDecoded parcel-crypto-form n h))
    (lam (m g n h b) (case (medium-pair? m g)
        (false parcel-dec-no-medium)
        (true (case (=i (blen b) (parcel-length m g))
          (false (parcel-dec-length (blen b)))
          (true (let (pn (unpack-u16 b 0)) (let (ph (unpack-u16 b 2))
            (case (medium-pair? pn ph) (false parcel-dec-no-medium)
              (true (case (and (<=i pn m) (<=i ph g)) (false parcel-dec-wide)
                (true (case (and (=i pn n) (=i ph h)) (false (parcel-dec-pair pn ph))
                  (true (let (z (parcel-dec-zeros h b 0))
                    (case (<i z 0) (false (parcel-dec-form z))
                      (true (let (at (+ (parcel-width 0 pf-pair) (+ (* h parcel-slot-length) n)))
                        (let (z2 (parcel-nonzero-at b at (+ at (parcel-width n pf-tag))))
                          (case (<i z2 0)
                            (false (parcel-dec-form z2))
                            (true (let (z3 (parcel-nonzero-at b (parcel-length n h) (parcel-length m g)))
                              (case (<i z3 0) (false (parcel-dec-pad z3))
                                (true (case (<i h 0) (true parcel-dec-no-medium)
                                  (false (case (<i h 576460752303423488) (false parcel-dec-no-medium)
                                    (true (case (payload-make parcel-crypto-form n h (parcel-copy n b (+ (parcel-width 0 pf-pair) (* h parcel-slot-length))))
                                      ((payload-made pl) (parcel-decoded (parcel (parcel-dec-slots h b) pl (parcel-copy (parcel-width n pf-tag) b at))))
                                      ((payload-wrong-length len) (parcel-dec-length len))
                                      (payload-no-medium parcel-dec-no-medium))))))))))))))))))))))))))))))

  ; ---- the audience views ---------------------------------------------------
  ; shrednet/SN12 (E358) adds parcel-audience, its view types and their defs
  ; below this line, reading slot 0 of a decoded Parcel by the two-guard form;
  ; this element defines nothing here.
  ```

  Before and after: `chirality_blob_file lib:prog prog/compiler.prog` carries
  no `end-module "protocol/shrednet/parcel"`.
- **Size:** M, about 270 lines.

### Step 2: the golden files

- **Target:** `tools/test/samples/e354/`, nine binary files, written from
  decision 7's offset table (design `:247`) and never by the codec.
- **Change:** a parcel at `(n h)` in a frame at its link's pair `(m g)`, `L = 4 + 42 g + m + 16`:
  `n` then `h` as 2 B little-endian words, the parcel, then zero bytes to `L`.
  - `idle-<n>-<h>.bin`, at `(m g) = (n h)`: the field, then `L - 4` zero bytes.
  - `routed-<n>-<h>.bin` at `(m g) = (n h)`, and `routed-<n>-<h>-in-<m>-<g>.bin`
    for the three narrower pairs: slot 0 `01 00`, slot 1 `02 01`, slot 2
    `FF FF`, each followed by 40 zero bytes; every further slot 42 zero bytes;
    then payload byte `i` equal to `i mod 251` for `i` from 0 to `n - 1`;
    then 16 zero bytes; then the padding.
  Written by any script outside `lib/` and `prog/`; the recipe is not committed, the files are, and each must match:

  | file | bytes | sha256 |
  |---|---|---|
  | `idle-2048-8.bin` | 2404 | `17f4cf2c7dd107a4b54cde7eb88313ce4d61f39078e572f21378f35eab820959` |
  | `idle-1024-8.bin` | 1380 | `053b924c353bc00f91ccc5483b78fe5853e354901aee1320b92e5e1058fab0fb` |
  | `idle-256-3.bin` | 402 | `14aa532e153c14393575a01d3016c0a5aaa6be8714823672b0feb20a6bfa3714` |
  | `routed-2048-8.bin` | 2404 | `064f1de71f41dce5780eed8480ecdef43bc82b0127bb3887f16e6bf5d61224a4` |
  | `routed-1024-8.bin` | 1380 | `cd01bafb19adb54bc14b3ff0f0c6a43bb4d84f9fe9e0ca2c297633ebf9d6e720` |
  | `routed-256-3.bin` | 402 | `9d89e78881d17e7410166682f88e663a4cad3d0637f429e1c126940212b8cf4f` |
  | `routed-1024-8-in-2048-8.bin` | 2404 | `ef9011f447eecaca8dd8119cf7276613ab784d80050aba0f1cfdc7f06278712a` |
  | `routed-256-3-in-2048-8.bin` | 2404 | `041286c2fdc368a3de3637c485b4bb5517fa6c2c5d2ff4cac6f20c1f5115058e` |
  | `routed-256-3-in-1024-8.bin` | 1380 | `bd2ef23180fa0f71597d01c612134737c4407e00ba82cbad678a18f4885e993e` |
  Revisit SN-16 wrote them from the table by `gold.py` in its scratchpad, and the probe's nine encodings matched all 14,560 bytes.
- **Size:** S, nine files.

### Step 3: the fixtures

- **Target:** `tools/test/samples/e354/`, new modules, each with a one-line
  header naming its rows. Every one imports `prelude/prelude`,
  `protocol/shrednet/payload` and `protocol/shrednet/parcel`; none spells
  `insecure`, `bslice` or `str-sub`. Zero bytes are `seal-bytes` over
  `bbuf-new` at a guarded length (`pcf-zeros`); the ramp `pcf-ramp` writes
  `i mod 251` through a `bbuf-put` loop; `pcf-poke` copies a `Bytes` with one
  byte replaced, the same loop shape.
  - `enc.chiral`, no `compile-main`; imports `ports/fd`. `pcf-idle` at
    `(=> (w n I64) (w h I64) I64)` writes `enc-parcel` at `(n h n h)` of `parcel-idle`
    through `write-fd 1` and answers 0; `pcf-routed` at `(=> (w m I64) (w g I64) (w n I64) (w h I64) I64)` makes the payload
    `pcf-ramp n` through `payload-make`, then `parcel-make` at `(n h)` over
    `(cons 1 (cons 258 nil))`, and writes its encoding in a frame at `(m g)`. Any refusal writes
    nothing and answers 1. The front end appends one
    `(def compile-main (=> I64 I64) (lam (x) (pcf-<kind> …)))` per
    golden.
  - `redo.chiral`, no `compile-main`; imports `ports/fd` and
    `evidence/gate-judge` for `gj-read-path`. `pcf-redo` at
    `(=> (w m I64) (w g I64) Str I64)` reads the file and `dec-parcel` at `(m g m g)`, and on `parcel-dec-pair pn ph` again at
    `(m g pn ph)`; it writes `enc-parcel` of the decoded parcel at the pairs it decoded at and answers 0;
    a read error or any other refusal writes nothing and answers 1. The front end
    appends one `compile-main` per golden carrying its link's pair and absolute path.
  - `rows.chiral`, no `compile-main`; imports `ports/ports`,
    `memory/buf` and `evidence/ddc` (for `bytes=?`,
    `lib/evidence/ddc.chiral:54`). It defines three entries at
    `(=> I64 I64)`: `pcf-tot-rows` prints the `tot` lines, `pcf-d1-rows` the
    `d1` lines, `pcf-rows` every other line below in order; each then prints
    `end` and answers 0, asserting nothing. The front end appends one
    `compile-main` per entry (§2, one child for every text row). Arms render as `decoded`, `no-medium`,
    `length <len>`, `form <at>`, `wide`, `pair <n> <h>`, `pad <at>`, `made`, `route-long <len>`, `encoded <blen>`,
    `width <field> <len>` with the field `link-id`, `key`, `check`, `payload`,
    `tag` or `pair`. The rows T2, D5, D6 and E2 are §7's.
    - `t1 <n> <h> <case> same` or `… differs` or `… refused`, for each row
      and each case `idle`, `routed` (`[1, 258]`), `empty` (delivery in slot
      0), `full` (`h - 1` links, `1` to `h - 1`): the made parcel encoded at `(n h n h)`,
      decoded at its pair, and compared with the made one field by field by
      `pcf-same` (each slot's id by casing both `SlotId`s, `slot-next`'s
      value by `=i`, and its key and check by `bytes=?`, over a two-guard
      `arr-get` walk; the payload through `E351`'s reader; the tag). No id
      is compared through `slot-id-value`, which K4 edits (§2).
    - `tot <n> <h> <k>`: for every length `k` from 0 to `L`, `dec-parcel` at the pair
      of the first `k` bytes of the pair's idle frame, and at `L + 1` that frame and one zero byte; `<k>` counts the lengths answering
      `parcel-dec-length`, followed by ` decoded <j>` counting those
      answering `parcel-decoded`. Expected `L + 1` and 1.
    - `d1 L-1 …`, `d1 L+1 …`, `d1 0 …` at `(2048 8)`.
    - `d2 7-7 …` (0 bytes), `d2 2048-3 …` (the radio idle frame), `d2 2^40-8 …`
      (0 bytes, `1099511627776 8`).
    - `d3 key0 …`, `d3 check-last …`, `d3 tag …` at `(2048 8)` over the idle
      encoding poked to 1 at offsets 6, 332, 2388; `d3 radio-tag-last …` at
      `(256 3)` poked to 255 at 401.
    - `d4 ids <k>`: the count of `v` in 0 to 65535 with
      `slot-id-value (slot-id-of v)` equal to `v`; `d4 0 idle`,
      `d4 65535 deliver`, `d4 1 next 1`, `d4 258 next 258`,
      `d4 65534 next 65534`.
    - `m1 h-1 …`, `m1 empty …`, `m2 h …` (`[1, 2, 3]` at `(256 3)`),
      `m3 7-7 …` (`parcel-make 7 7 nil (payload <8 zero bytes>)`, the open
      constructor).
    - `e1 key31 …`, `e1 payload255 …`, `e1 tag …`, `e1 key-nonzero …`,
      `e1 7-7 …`, each `enc-parcel` over a value built by the open
      constructors at `(256 3)` (or `(7 7)`), the header by `seal-arr` over
      `buf-new` with every slot `slot-idle` and the stated key and check.
  - The load fixtures, each its own `compile-main`, a refused file `<x>r` and
    its accept twin `<x>a` answering 42:
    - `l1r`: the `parcel-made` value of `parcel-idle 256 3` handed to a
      holder at `(Parcel parcel-crypto-form 2048 8)`; `l1a`: the holder at
      `256 3`.
    - `l2r`: `(parcel (pcf-slots 3) b tag)` returned at
      `(Parcel parcel-crypto-form n h)` by a def over `(0 n I64) (0 h I64)`,
      called at `2048 8`; `l2s`: the same constructor bare at the `2048 8`
      holder; `l2a`: `l2s` with `(pcf-slots 8)`.
    - `l3r`: `(the (SlotId parcel-crypto-form) (slot-next 0))`; `l3s`: the
      same at 65535; `l3a`: at 65534.
    - `l4r`: `arr-get` at the literal 0 in a def over `(0 n I64) (w h I64)`;
      `l4a`: the same behind the two guards.
- **Size:** M, about 300 lines over thirteen files.

### Step 4: the judge

- **Target:** `prog/gate-parcel.chiral`, new.
- **Change:** a raw entry module, entry `gate-parcel-main`, importing
  `prelude/prelude`, `prelude/list`, `prelude/string`, `ports/ports`,
  `runtime/proc`, `evidence/expect`, `evidence/gate-judge`; it imports no
  `protocol/` and no `typing/` module and holds no `extern`, `porttype`,
  `str-sub`, `bslice` or `insecure`. Names prefixed `gpc-`. Its header lists
  inputs, rows and mutants as `prog/gate-refine-empty.chiral:1-35` does.
  Inputs on stdin:
  - `cc <path>`; `scratch <dir>`;
  - `gold <name> <path>` for each of the nine files;
  - `set base <dir>`, and `mut <K> <dir>` for K1 to K17: a set directory holds
    `enc-<name>.blob` and `redo-<name>.blob` for the nine names, `rows.blob`,
    `tot.blob` and `d1.blob`, the ten load blobs, and `parcel.chiral`, the
    module text it was resolved over;
  - `kc <KC> <compiler>` for KC1 and KC2: a compiler built from
    `prog/compiler.prog` over a scratch `lib/` whose `typing/kernel.chiral`
    carries that edit, or `none` when it did not build;
  - `mode full`.

  Each blob compiles as a child,
  `/bin/sh -c '"$0" <"$1" >"$2" && chmod +x "$2"' <cc> <blob> <elf>`, through
  `gj-run-argv`, and an ELF then runs as a child. Rows over one set:
  - **G1, G2, G3** for `(2048 8)`, `(1024 8)`, `(256 3)`: each of `enc-idle`
    and `enc-routed` exits 0, stderr empty, and its stdout equals the golden
    file byte for byte (`ex-eq (ob-stdout <bytes>)`). Two sub-rows each,
    labelled `G1 idle`, `G1 routed`, and so on.
  - **G4**: each of the nine `redo` children exits 0 and its stdout equals
    the golden it read (RT2).
  - **T1**: the twelve `t1` lines read `same`.
  - **TOT**: the three `tot` lines read `L + 1` and `decoded 1`, `L` from
    the row.
  - **D1** `length 2403`, `length 2405`, `length 0`. **D2** three
    `no-medium`. **D3** `form 6`, `form 332`, `form 2388`, `form 401`.
    **D4** `65536` and the five id lines.
  - **M1** two `made`; **M2** `route-long 3`; **M3** `no-medium`.
  - **E1** `width key 31`, `width payload 255`, `form 391`, `form 9`,
    `no-medium`.
  - **L1 to L4**: each refused file exits non-zero with no non-empty ELF and
    its last non-empty stderr line exactly the §2 sentence (`load: type
    mismatch` for L1 and L2, `load: cannot prove refinement` for L3 and L4);
    each twin compiles and runs to exit 42.

  Each of the three text children (`rows`, `tot`, `d1`) runs once per set and
  must exit 0 with stderr empty and its last line `end`; each text row it
  carries matches its labelled line whole, and a child that fails any of
  that reds every row it carries. The base set must read every row ok. Under
  `mode full`, each `mut`
  set is first checked to hold a `parcel.chiral` different from the base
  set's (equal reads that mutant red as unapplied), then judged by the same
  row functions, its whole red set compared with §4's table. KC1 and KC2
  each compile the base set's ten load files with their `kc` compiler and
  run the twins, and each red set is compared the same way; a `kc` line
  reading `none` reds that mutant as unbuilt. The judge prints one line per row and per
  mutant and exits 0 only when every row is ok and every red set matches.
- **Size:** L, about 330 lines.

### Step 5: the front end

- **Target:** `tools/test/parcel.sh`, new.
- **Change:** the header and body of `tools/test/route.sh` and
  `tools/test/refine-empty.sh`: it judges nothing. `CC` from
  `CHIRALITY_COMPILE`, else `bin/chirality-bin`; `judge.sh` sourced;
  `JUDGE="$REPO/prog/gate-parcel.chiral"` on one line; `MOD=protocol/shrednet/parcel.chiral`.
  A `set_of LIB DIR SRC` helper resolves `enc.chiral` and `redo.chiral` once
  each with `chirality_blob_file "<lib>:$REPO/prog"`, writes nine copies of
  each with its appended `compile-main` (`(pcf-idle 2048 8)`,
  `(pcf-routed 2048 8 2048 8)`, `(pcf-routed 2048 8 1024 8)`, …; `(pcf-redo 2048 8 "<abs path of idle-2048-8.bin>")`,
  …), resolves `rows.chiral` once and writes three copies with their
  appended `compile-main` (`(pcf-rows x)`, `(pcf-tot-rows x)`,
  `(pcf-d1-rows x)`) as `rows.blob`, `tot.blob` and `d1.blob`, resolves the
  ten load fixtures, and copies the module source it resolved over. The base set resolves over `$REPO/lib`. A
  `mutant LABEL NEEDLE REPL [NEEDLE REPL …]` helper copies `lib/` to a scratch
  directory (refusing a symlink), applies each pair to `$MOD` with
  `route.sh`'s `edit` (refused unless the needle matches once and the file
  changed; a refused edit hands in the base source, which the judge reads
  red), and resolves its set. §4's and §7's seventeen module mutants are its calls. KC1 and
  KC2 are built one after the other as `tools/test/refine-empty.sh:79-93`
  builds its compilers, each edit applied to its own scratch
  `lib/typing/kernel.chiral` with the same `edit`; a refused edit or a failed
  build hands the judge `kc <KC> none`, which reads that mutant red as
  unbuilt. The audit measured each build at 6 to 7 s and under 700 MB.
  The `gold` lines name the nine files under `tools/test/samples/e354/`. The
  judge is built with `judge_build "$JUDGE" gate-parcel-main` and run last,
  its lines on stdin under `ulimit -s unlimited`. No `timeout` and no stderr
  file: every deadline is the judge's (`records/author-calls.md:546`, `:547`).
- **Size:** M, about 130 lines.

### Step 6: the phase line

- **Target:** `tools/test/run-tests.sh`.
- **Change:** `run_phase 152 "the parcel codec: fixed length per medium, total decode, crypto fields zero (E354)" parcel.sh`
  after `E351`'s `run_phase 151`, found by name. The patch is cut against the
  index's copy (`git show :tools/test/run-tests.sh`) and staged by
  `git apply --cached`, the line also added to the working copy, so no other
  lane's hunk enters it. A commit with no pathspec takes the whole index, so it
  runs only when `git diff --cached --name-only` lists this step's paths alone;
  otherwise through a scratch index, `E342`'s procedure.
- **Size:** S, one line.

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]]: build-new, test, promote, generations from the same
> blob until two consecutive agree, a non-empty check before every `cmp`, a stop
> at `C4`. A comment-only edit counts. Steps 1 and 4 add leaves outside the
> compiler closure, which Step 1's closure check confirms: the promoted binary
> compiles them and nothing is promoted (`docs/definitions/working-discipline.md:23`,
> `:72`). With no promotion the build takes no promotion lock on
> `bin/chirality-bin` and owes no rebuild when another lane promotes while it
> runs; Phase 152 is then run on the binary HEAD carries before the commit.
> KC1's and KC2's compilers are built inside the phase in its scratch
> directory and replace nothing. The stage still changes `lib/`, `prog/` and
> `tools/` and runs the suite, so it runs as the one gate stage live
> (`docs/decisions/decision-dispatch-cadence.md:56-60`).

## 4. Conformance gate

- **Baseline:** no parcel type exists and no phase reads one; Phase 152 is
  absent.
- **Expected:** Phase 152 prints every row ok on the base set and each
  mutant's red set as pinned. Each needle below occurs once in Step 1's text
  (checked by this run, and by the audit applying each edit with
  `route.sh`'s refusing `edit`). The "measured" column is what the SPEC
  audit's probe printed under each mutant, carrying every row of §3 Step 3:
  G1 to G4 compared with the six files, T1 with the arm-by-arm compare,
  TOT and D1 in children of their own, and the ten load files under both
  kernel compilers. Every red set below is measured, none derived.

  | mutant | edit to `lib/protocol/shrednet/parcel.chiral` (needle → replacement) | breaks | measured | red set |
  |---|---|---|---|---|
| K1 | `(case (=i (blen b) (parcel-length m g))` → `(case true` | the length test | D1's `L - 1` and `L + 1` read `decoded` and its 0-byte input `no-medium`, the field read past the input; the TOT child dies on SIGSEGV (exit 139) before its first line, reading past a short input | D1, TOT |
  | K2 | `(let (z (parcel-dec-zeros h b 0))` → `(let (z -1)`; `(let (z2 (parcel-nonzero-at b at (+ at (parcel-width n pf-tag))))` → `(let (z2 -1)` | the zero test on slots and tag | D3's four inputs read `decoded`; nothing else moves | D3 |
| K3 | `(pack-u16 (slot-id-value id))` → `(pack-u16 (bor (shl (band (slot-id-value id) 255) 8) (shr (slot-id-value id) 8)))` | the id's byte order | the six routed encodings, three at their own pair and three narrower, and their six `redo` children differ from the files; `t1` and `t2` routed and full read `differs` at each pair, idle and empty `same` | G1 to G3 routed, G5, G4 routed, T1 and T2 routed and full (`FF FF` and `00 00` read the same both ways) |
| K4 | `(slot-idle 0)` → `(slot-idle 1)` | idle moved to 1 on encode | six encodings and their six `redo` children differ (every idle file, and the routed 2048, 1024 and 1024-inside-2048 files with pad slots; the radio parcels have none); `d4 ids 65535`; `t1` idle and empty `differs` at each row, routed at `(2048 8)` and `(1024 8)`; `t2` idle and empty at each pair, routed for the 1024 parcel | G1 to G3 idle, G1 and G2 routed, G5's 1024 file, G4 for the same six, D4, T1 idle and empty at every row and routed at `(2048 8)` and `(1024 8)`, T2 idle and empty at every pair and routed for the 1024 parcel (`full` has no pad slot) |
| K5 | `(=i (blen b) (parcel-length m g))` → `(<=i (parcel-length m g) (blen b))` | equality as a minimum | `d1 L+1 decoded`; `tot` reads `2404 decoded 2`, `1380 decoded 2`, `402 decoded 2` | D1, TOT |
| K6 | `(=i (blen k) (parcel-width n pf-key))` → `true` | encode's key width | the 31 B key encodes, `e1 key31 encoded 399` (the 4 B field, three 41 B slots, 256, 16) | E1 |
  | K7 | `(case (<i len h)` → `(case (<=i len h)` | the route bound | `m2 h made` | M2 |
  | K8 | `(lam (n h route pl) (case (medium-pair? n h)` → `(lam (n h route pl) (case true` | `parcel-make`'s row test | `m3 7-7 made` | M3 |
| K9 | `(lam (m g n h b) (case (medium-pair? m g)` → `(lam (m g n h b) (case true` | `dec-parcel`'s row test on the link's pair | `d2` reads `length 0`, `length 402`, `length 0` | D2 |
  | K10 | `(slot-next (id (refine I64 (>= 1) (<= 65534)))))` → `(slot-next (id I64)))` | the link id's range | `l3r` and `l3s` compile and exit 42 | L3 |
  | KC1 | `lib/typing/kernel.chiral:860`, `E351`'s KC1 edit, the first arm made `true` (`docs/elements/specs/E351-parcel-size-h-per-medium-SPEC.md:63`), compiler built in-phase | any two `I64` literals convert | `l1r` and `l2s` compile and exit 42; `l2r` stays `load: type mismatch`, L3 and L4 refused as the base, every twin 42. The build: 7 s, 685 MB peak, differing from `bin/chirality-bin` at byte 3,047 | L1, L2 (`l2s`) |
  | KC2 | `lib/typing/kernel.chiral:860`, `E351`'s KC2 edit, the fallthrough made `(_ true)` (`docs/elements/specs/E351-parcel-size-h-per-medium-SPEC.md:344`), compiler built in-phase | a literal converts with any non-literal, the variable `h` among them | `l2r` compiles and exits 42; every other load file reads as the base. The build: 6 s, 687 MB peak, differing at byte 1,890,129 | L2 (`l2r`) |

  Base readings on revisit SN-16's probe over the amended text (§7): the nine
  encodings and the nine `redo` children byte-equal to the files; the twelve
  `t1` and twelve `t2` lines `same`; `tot` `2405 decoded 1`, `1381 decoded 1`,
  `403 decoded 1`; `d1` `length 2403`, `length 2405`, `length 0`; `d2` three
  `no-medium`; `d3` `form 6`, `form 332`, `form 2388`, `form 401`; `d4 ids
  65536`, `idle`, `deliver`, `next 1`, `next 258`, `next 65534`; `m1` two
  `made`, `m2 route-long 3`, `m3 no-medium`; E1 as §2; D5, D6 and E2 as §7.
  L1 and L2 `load: type mismatch` (`l1r`, `l2r`, `l2s`), L3 and L4 `load:
  cannot prove refinement` (`l3r`, `l3s`, `l4r`), every twin exit 42, as the
  SPEC audit measured them; SN-16 changes no load file and did not re-run them.

- **Shard 4, each class held by a row.** The decoder's position as the
  bank holds it (`docs/banks/attack-position.md:326-354`), every class with
  the row that holds it here and the mutant that reds that row:

  | class (CWE) | row | mutant |
  |---|---|---|
  | input not validated before use (20) | D1 to D4, G4 | K1, K2, K9, K4 |
  | syntactically invalid input accepted (1286, 228) | D1, D3, TOT | K1, K2, K5 |
| fields inconsistent with each other (1288, 240) | G1 to G3 and G5: the files hold one field, the parcel's pair, whose value fixes only where the parcel ends and the padding starts; D4's pad and idle reading; D5's field rows | K3, K4, K11, K12 |
| validated before canonicalized (180) | G4 (RT2) over the nine files, D4, D6: one parcel has one frame on a link, its padding zero | K3, K4, K14 |
  | untrusted data deserialized into arbitrary objects (502, 1287) | D4: every 16-bit value reaches one of `SlotId`'s three arms and back | K4 |
  | uncontrolled recursion (674) | TOT at each pair; D2 at `(2^40 8)` refused before any walk | K1, K9 |
  | data amplification (409) | G4 and T1: the decoded value re-encodes to exactly `L` bytes | K3, K4 |
  | recursive entity expansion (776) | G1 to G3: the format is the offset table, with no reference | K3, K4 |
  | read past the input (125, 126, 805) | D1's 0-byte input; TOT's short lengths | K1 (measured: the TOT child dies on SIGSEGV reading past its input) |
| a length field inconsistent with the data (130) | D5: the field names a pair, admitted only as a row no wider than the link's, never a length; D1 and D6: the frame's length is the link's and the rest zero | K1, K5, K11, K12, K14 |
| a quantity or count read from the input (1284) | D2's `(2048 3)` row; D5: the pair read from the field is a row fitting inside the link's before it sizes anything | K9, K11, K12 |
| an index or offset read from the input (1285) | D4, L3, L4; D6: the field sets where the padding starts, among at most three offsets | K4, K10, K14 |
| offset arithmetic overflow (190) | D2 at `(2^40 8)`; D5: the field's two 2 B words are tested a row before `parcel-length` reads them | K9, K11 |
  | wrong byte order (198) | G1 to G3 routed, G4 | K3 |
| trailing data accepted with the frame (349) | D1 at `L + 1`; D6: the padding inside the frame must be zero | K5, K14 |
| two readers of one frame disagree (436, 115) | G4, T1 and T2: one decoder, its value re-encodes to the input; a narrower frame's pair reaches the caller as that decoder's `parcel-dec-pair` arm, never from a second reader | K3, K4, K13 |
  | authenticity not verified (345, 347) | limit: no row here verifies, and none can in this form. D3's tag row holds the insecure side, a nonzero tag refused; the check is `shrednet/SN30`'s and the seat refusal `shrednet/SN44`'s | K2 |
  | a frame read at a weaker form than written (757) | D3 | K2 |
  | a replayed frame accepted (294) | limit: no row here. The replay cache is `shrednet/SN19`'s (decision 19), and its rows belong to its element | none |
  | decode cost driven by the sender (400) | D2 at `(2^40 8)`: no allocation sized by the pair before the row test; TOT | K9, K1 |
| an idle, pad or delivery slot read as a link (843) | D4, T1, L1; D5's pair rows and G4's narrower files: a parcel at one pair is never decoded at another | K4, KC1, K13 |
  | a decode branch timed to reveal content (208) | limit: no row here; the insecure form holds no secret, and the constant-time tag compare is `shrednet/SN30`'s inside `K58`'s `aead-open` | none |
  | a malformed frame crashing the reader (617, 248) | TOT: every length 0 to `L + 1` answers an arm, the child exiting 0 | K1 (measured: the child crashes, exit 139), K5 |

  Twenty classes are held by a row with a run mutant. Three are limits the
  design named (`docs/arcs/parts/shrednet-SN10.md:384-389`) and stay their
  owners': authenticity has a row for its insecure half only, and replay and
  timing have none here. Each is a dependency on what this form lacks, not a
  stand-in for a row this element could carry. Verifying needs a key and the
  AEAD, which `shrednet/SN30` waits on (`K58`, `K19`, `K30`, `K36`,
  `docs/arcs/shrednet-arc.md:198`), and refusing an insecure frame at a
  secure seat needs `secure` in the kind (`shrednet/SN44`, `:212`). A replay
  is one frame accepted twice, which only state kept across frames can see;
  `dec-parcel` is a function of one frame, and the bounded cache is
  `shrednet/SN19`'s (`:187`). The insecure form holds no secret for a timing
  branch to leak, and the secure tag compare is `aead-open`'s `tag-eq`, one
  or-fold over sixteen xored pairs and one test (`lib/crypto/poly1305.chiral:232-239`).

- **Named phase:** Phase 152, `tools/test/parcel.sh`, judge
  `prog/gate-parcel.chiral`.
- **Mutant:** K1 to K17, KC1 and KC2, in this table and §7's, each run by the phase on every run.
  Every refusal row is red under at least one: G1 to G3, G4 and T1 under K3
  and K4, G5 and T2 under K3, K15 and K17, TOT under K1 and K5, D1 under K1 and K5, D2 under K9, D3 under K2,
  D4 under K4, D5 under K11, K12 and K13, D6 under K14, M2 under K7, M3 under K8, E1 under K6, E2 under K16, L1 and `l2s` under KC1,
  `l2r` under KC2 (the kernel's conversion of a literal against a variable,
  the fallthrough at `:860`), L3 under K10. L4's refusal is `arr-get`'s refinement, `E259`'s, witnessed with
  its own mutants by Phase 61; here it carries an accept twin and no module
  mutant. M1 is the accept half of the route bound: a `parcel-make` refusing
  a good route writes no routed encoding, so G1 to G3's routed sub-rows carry
  it, and K3 reds all three of them and K4 two.
- **Build state:** no generation and no promotion.
  `chirality_blob_file lib:prog prog/compiler.prog` carries no
  `end-module "protocol/shrednet/parcel"` before and after Step 1, and the
  build leaves `bin/chirality-bin` unchanged (`git status --short bin/`
  empty at the commit).
- **Done when:** `tools/test/run-tests.sh` prints Phase 152 green with every
  row ok and K1 to K17, KC1 and KC2 each at its pinned red set, Phase 139 and
  Phase 138 green over the new module, the nine golden files match their
  sha256, and the build state above holds.

## 5. Residue and links

- **Deliberately unbuilt:** the blinding element, `shrednet/SN31`; the
  audience views and slot-0 reading, `shrednet/SN12` (`E358`), at the anchor
  Step 1 leaves in this module; forwarding, re-padding and the replay cache,
  `shrednet/SN19`; the width comparison, `shrednet/SN11` (`E355`), which reads
  `parcel-field-width`; `E212`'s type on the check and tag and the seals,
  `shrednet/SN30`; `secure` and its seat fixture, `shrednet/SN44`; kept
  constructors, `enforcement/N54`; a trap on `bget` past the end,
  `docs/definitions/bug-classes.md:54`'s owner; the ceremonial row,
  `shrednet/SN22`.
- **For the session, from this run:**
  1. `E351`'s payload reader: `enc-parcel` and the T1 fixture read through
     `payload-bytes`, as `E351`'s audited SPEC spells it
     (`docs/elements/specs/E351-parcel-size-h-per-medium-SPEC.md:178-181`).
     The M3 and E1 fixtures still build values with the open constructors
     `payload` and `parcel`, as `E351`'s own fixtures do; they lose that when
     `enforcement/N54` lands and move with it.
  2. `slot-id-of` and `slot-id-value` are this module's exported id readers.
     `E358`'s design (decision 18 here, design `:258`) names the def a reader
     elsewhere takes the id through once `N54` lands; it can take these or
     name its own.
  3. The ledger row (`docs/elements/ledger.md:607`) reads "rows G1 to G4,
     T1, D1 to D4, M1 to M3, E1, L1 to L4; run mutants K1 to K6". The
     implement run restates its fourth column as: *"the parcel codec:
     SlotId with slot-id-of and slot-id-value, ParcelSlot, Parcel (header an
     Arr of h slots), ParcelField, parcel-field-width, parcel-length,
     parcel-make, parcel-idle, enc-parcel, dec-parcel and parcel-crypto-form
     in lib/protocol/shrednet/parcel.chiral, the payload read through
     E351's payload-bytes; nine golden files, three per medium; the judge
     prog/gate-parcel.chiral and front end tools/test/parcel.sh; rows G1 to
     G5, T1, T2, TOT, D1 to D6, M1 to M3, E1, E2, L1 to L4; run mutants K1 to K17
     and kernel mutants KC1 and KC2"*, and moves the rung to `BUILT` with
     Phase 152. The catalog row (`docs/elements/catalog.md:785`) needs no
     change.
  5. The anchor. `E358` appends below Step 1's closing comment, and its
     design puts any count this gate pins over `parcel.chiral` on its own
     SPEC (`docs/arcs/parts/shrednet-SN12.md:257`, decision 11). The count
     here is each §4 needle occurring once in the module: `parcel.sh`
     refuses an edit whose needle matches twice, and the judge then reads
     that mutant red. `E358`'s SPEC re-checks the eighteen needles of §4 and §7 (K2 carries
     two) over the module with its text appended, and rewrites any of its own
     lines that repeats one. Its names (`ParcelAudience`, `HopView`,
     `OnwardParcel`, `hop-view-onward` and the rest, design `:84`) meet no
     name Step 1 defines.
  4. The bank's Shard 4 table (`docs/banks/attack-position.md:326-354`) cites
     "gate D1 to D4" and mutant names that match this SPEC's; its row for
     a malformed frame names "the totality row", which is TOT here.
- **Owed research:** strict reserved-zero checking in a deployed fixed-frame
  receiver, and an `FD` row reading `WGWHITEPAPER` (design `:152-158`),
  still unpinned.
- **Follow-on:** implement this SPEC after `E342`, `E341` and `E351`; then
  `E355` (`shrednet/SN11`) and `E358` (`shrednet/SN12`), and `shrednet/SN19`
  and `shrednet/SN7` (`E357`), each through its own SPEC.
- **Related:** [[arcs/parts/shrednet-SN10]], [[arcs/parts/shrednet-SN8]],
  [[arcs/parts/shrednet-SN12]], [[arcs/shrednet-arc]], [[banks/wire]],
  [[banks/attack-position]], `E259`, `E341`, `E342`, `E350`, `E351`, `E355`,
  `E357`, `E358`, `shrednet/SN41`, `enforcement/N54`, [[working-discipline]].

## 6. SPEC audit, 2026-11-19

**PASS** at `38d5c5cc` after FIX. No author-tier FLAG. Every probe of §2 and
every row of §3 Step 3 was run on the promoted `bin/chirality-bin` `df30ae8b`
over a scratch overlay holding Step 1's text, `E351`'s Step 1 text and
`E341`'s kind, under `tools/contain/contain.sh` at the 3072 MB cap, under the
base text, K1 to K10, KC1 and KC2; probe sources sit in the audit's
scratchpad, outside the tree. The six golden files were rewritten from
decision 7's table by a shell recipe and match §3 Step 2's sha256; the codec's
six encodings and six `redo` children are byte-equal to them.

- **Citation truth.** The design, code and doc lines of §2 to §5 were read in
  place and hold, with three FIXes: D1's base readings were `length 2398` and
  `length 2402`, and the arm carries the input's length, so `L - 1` and
  `L + 1` at `(2048 8)` read `length 2399` and `length 2401` (§2, Step 4, §4);
  `write-fd 1`'s precedent is `tools/test/samples/e170_port_zeros.prog:98`,
  not the import at `:84`; the one-gate-stage rule is
  `docs/decisions/decision-dispatch-cadence.md:56-60`.
- **Code-forces honesty.** `enc-parcel` reads the payload through
  `payload-bytes` alone: the module spells it once and no `(payload `
  pattern, and under `E351`'s reader edit the encodings carry its bytes (§2).
  E1 now runs with a real 31 B key and reads `width key 31`. Two FIXes from
  measurement, each a row of §2. T1 compared ids through `slot-id-value`,
  the def K4 edits, so all twelve `t1` lines read `same` under K4 against the
  red set the SPEC derived; T1 now cases both `SlotId`s and reds as derived.
  Under K1 the TOT child dies on SIGSEGV reading past a short input, which in
  one child with every text row reds them all at a point set by the arena;
  `rows.chiral` now runs as three children, TOT and D1 apart.
- **Plan sizing.** Each step is one commit; Step 3 is thirteen files, not
  fifteen. The build-rule note covers Steps 1 and 4 and both scratch kernel
  builds.
- **Gate soundness.** Every red set in §4 is measured; the derived column is
  gone. K6's reading moves to the 31 B key (`encoded 395`). FIX, `l2r`'s
  refusal half had no mutant, against `records/author-calls.md:549`; `E351`'s
  KC2 reds it alone, and joins as the twelfth mutant (§1, Steps 4 and 5, §4).
  KC1 reds `l1r` and `l2s` and leaves `l2r` refused, as the SPEC said. L4's
  refusal stays with the kernel phases, `E259`'s split. The three Shard 4
  limits are dependencies on what the insecure form and a one-frame function
  lack, each owned by a minted roster row, and §4 now says why for each.
  Phase 152 re-grepped at `38d5c5cc`: it stands only in this SPEC.
- **Residue.** Every `E#` named is minted. FIX: the ledger restatement owed at
  implement is given verbatim (§5 item 3), and §5 item 5 hands `E358`'s SPEC
  the needle count over the module once it appends below the anchor. The
  anchor's comment now names the defs `E358`'s revisit adds beside its types.
- **Prior art.** As §2 states: FD-73's one mutant per refusal site, KC2 being
  that rule applied to `l2r`. Queries run over `records/findings.md` this
  stage: `crash`, `oracle`, `round trip`, `isolat`, `mutant`; none finds a row
  on isolating a crashing check from its neighbours, and that stays unpinned.

## 7. Revisit SN-16, 2026-11-22: the frame's pair field

⚑ This SPEC read the frame as the parcel alone, *"no length field, no form
byte, no version, no count"* (design decision 9), so a frame was exactly
`parcel-length n h` bytes at its link's pair, 2400, 1376 and 398 B, and
`enc-parcel` and `dec-parcel` took one pair. The author ruled at
`records/author-calls.md:814`, option (b), that a route runs at its narrowest
pair padded inside wider frames, and `SN8`'s revisit (`records/shrednet.md`
SN-13; `docs/arcs/parts/shrednet-SN8.md` decision 11, `:253`) gave the frame a
field naming the parcel's pair. Shape A, the slot widths, the id space,
`parcel-make`, `parcel-idle` and the payload's reader are unchanged. What moved,
each in place above with line counts held through every cited range: §1, §2
rows 74, 75, 77 and 87, Step 1's text, Step 2, Step 3's fixtures, Step 4's
readings, Step 5's copies, §4's K1, K3 to K6 and K9 rows, its base readings,
nine Shard 4 rows and the mutant paragraph, and §5 items 3 and 5
(`records/shrednet.md` SN-16).

**The frame.** At its link's pair `(m g)` a frame is `parcel-length m g`
bytes, `4 + 42 g + m + 16`: 2404 B at `(2048 8)`, 1380 B at `(1024 8)`, 402 B
at `(256 3)`, under radio's 500 B. Offset 0 holds the parcel's pair, `n` then
`h`, each a 2 B little-endian word by `pack-u16`; then the parcel at that
pair, `42 h + n + 16` bytes; then zero bytes from `parcel-length n h` to the
end. `pf-pair` is the field's arm of `ParcelField`, 4. `enc-parcel` takes
`(w m) (w g)`, the link's pair, before `(w n) (w h)`, the parcel's: both pairs
rows, else `parcel-enc-no-medium`; `n <= m` and `h <= g`, else
`parcel-enc-wide`; then the checks it made before, and the field, the parcel
and the padding. `dec-parcel` takes the same four: the link's pair a row, else
`parcel-dec-no-medium`; the input exactly `parcel-length m g` bytes, else
`parcel-dec-length`; the field read, a row, else `parcel-dec-no-medium`, no
wider than the link's, else `parcel-dec-wide`, equal to the asked `(n h)`,
else `parcel-dec-pair` naming it; the key, check and tag zero, else
`parcel-dec-form`; the padding zero, else `parcel-dec-pad` at the first
nonzero offset; then the slots and the payload at `(n h)`. A reader decodes at
its link's pair twice over, `(m g m g)`, and on `parcel-dec-pair pn ph` again
at `(m g pn ph)`: the second call takes the pair the first read, passed at `w`,
and answers a `(ParcelDecoded parcel-crypto-form pn ph)` (probe `pcf-redo`); a
result carrying its own pair in a field is refused at load (probe Q1,
`load: data-group: unknown name n`).
One decoder reads the field, and the pair leaves it only as that arm. The new
names, `pf-pair`, `parcel-enc-wide`, `parcel-dec-wide`, `parcel-dec-pair` and
`parcel-dec-pad`, have no definition site under `lib/`, `prog/`, `tools/` or
`docs/` at `5075377b`, and no component is a reserved word
(`docs/arcs/parts/shrednet-SN41.md:270`); every word is this module's or
`SN8`'s (`pair`, `wide`, `padded`, decision 11).

**Measured.** On the promoted `bin/chirality-bin` `7aa1941e` (2,183,551 B) at
HEAD `5075377b`, over a scratch overlay holding Step 1's amended text,
`E351`'s Step 1 text with `payload-bytes` and `E341`'s kind, each child under
`tools/contain/contain.sh` at a 768 MB cap, peak 2 MB; probe sources and the
golden script in the revisit's scratchpad, outside the tree. Every row below and
every row of Step 3 but the load files ran under the base text and under K1
to K9 and K11 to K17; all nine encodings and nine `redo` children match the
files byte for byte. **Measured, unpinned.** Not re-run: K10, KC1 and KC2 and
the ten load files, since SN-16 changes no slot type, no load fixture and no
kernel line, and their readings stand as the SPEC audit measured them. §2's
other rows were measured on the text before SN-16; row 62's payload offset is
126 there and 130 under the field, not re-measured.

**Rows SN-16 adds**: G5 as three more `enc` children, and T2, D5, D6 and E2
in `rows.chiral`'s `pcf-rows` entry after the `d4` lines, each rendered as
Step 3 renders arms:

- **G5**: `enc-routed-1024-8-in-2048-8`, `enc-routed-256-3-in-2048-8` and
  `enc-routed-256-3-in-1024-8` (`pcf-routed m g n h`) equal their golden files;
  their three `redo` children join **G4**, which then holds nine.
- **T2** `t2 <n>-<h> in <m>-<g> <case> same`, twelve lines: T1's four cases at
  `(1024 8)` and `(256 3)` inside `(2048 8)` and at `(256 3)` inside
  `(1024 8)`, encoded at `(m g n h)` and decoded at `(m g n h)`.
- **D5**, over the idle frames with field bytes poked: at `(2048 8)` a field of
  `(7 7)`, `(2048 3)` and `(0 0)`, three `no-medium`; at `(1024 8)` a field of
  `(2048 8)` and at `(256 3)` one of `(1024 8)`, two `wide`; the
  `routed-256-3-in-2048-8` frame decoded at `(2048 8)` asking `(2048 8)` and
  asking `(1024 8)`, `pair 256 3` twice, and asking `(256 3)`, `decoded`.
- **D6**, the same narrower frame poked to 1 at 402 and at 2403, and the
  `routed-1024-8-in-2048-8` frame at 1380, each decoded at its own pair:
  `pad 402`, `pad 2403`, `pad 1380`.
- **E2** `enc-parcel` of `parcel-idle`: `(1024 8)` at a `(256 3)` link and
  `(2048 8)` at `(1024 8)`, `wide` twice; `(256 3)` at `(7 7)`, `no-medium`;
  `(256 3)` at `(2048 8)`, `encoded 2404`, the accept half.

The judge reads each as Step 4 reads D1 to E1. The front end resolves `enc`
and `redo` nine times each (Step 5).

| mutant | edit to `lib/protocol/shrednet/parcel.chiral` (needle → replacement) | breaks | measured | red set |
|---|---|---|---|---|
| K11 | `(case (medium-pair? pn ph)` → `(case true` | the field's row test | D5 reads `pair 7 7`, `pair 2048 3`, `pair 0 0` | D5 |
| K12 | `(case (and (<=i pn m) (<=i ph g))` → `(case true` | the field's fit inside the link's pair | D5's two `wide` rows read `pair 2048 8`, `pair 1024 8` | D5 |
| K13 | `(case (and (=i pn n) (=i ph h))` → `(case true` | the field against the asked pair | D5's two `pair` rows read `form 132`; the `routed-1024-8-in-2048-8` `redo` decodes at `(2048 8)` and writes a frame naming `(2048 8)`; the two radio-inside `redo` children write nothing | D5, G4 narrower |
| K14 | `(let (z3 (parcel-nonzero-at b (parcel-length n h) (parcel-length m g)))` → `(let (z3 -1)` | the padding's zero test | D6's three rows read `decoded` | D6 |
| K15 | `(bcat (pack-u16 n) (pack-u16 h))` → `(bcat (pack-u16 m) (pack-u16 g))` | the field written as the link's pair | the three narrower encodings and `redo` children differ; the twelve `t2` lines `refused`; D5's `pair` rows read `form 132`, `pair 2048 8`, `pair 2048 8`; D6 reads `pair 2048 8` three times | G5, G4 narrower, T2, D5, D6 |
| K16 | `(case (and (<=i n m) (<=i h g))` → `(case true` | encode's fit test | E2's `wide` rows read `encoded 1380`, `encoded 2404` | E2 |
| K17 | `(bcat t (parcel-zeros (- (parcel-length m g) (parcel-length n h))))` → `t` | the padding written | the narrower encodings are 1380, 402 and 402 B and their `redo` children likewise; `t2` twelve `refused`; D5 `length 402` three times, D6 `length 402`, `length 402`, `length 1380`; E2's accept row `encoded 402` | G5, G4 narrower, T2, D5, D6, E2 |

Each needle above and in §4 occurs once in Step 1's text, by line and by
occurrence, counted by script over the amended text: eighteen needles, K2
carrying two. Under the base text every row reads as §4 states, and D5, D6,
E2, T2 and G5 as above.

**Shard 4, the classes the field adds.** The nine rows above in §4 now carry
the field. Two classes are new to this decoder's position; the bank's table
takes them at its end (`docs/banks/attack-position.md`, "Shard 4, the parcel
decoder, continued").

| class (CWE) | row | mutant |
|---|---|---|
| padding filled from memory not cleared, leaking it onto the link (212, 226) | G5: the padding is written from `parcel-zeros`, fresh bytes, and the files fix it zero; D6 refuses a peer whose padding is not | K17, K14 |
| the padding or the field used as a storage channel along a route (515) | D6, D5: the padding must be zero and the field a row no wider than the link, at most three values, the same at every hop since each hop writes it from the parcel's type; what the field does say, the route's narrowest row, every hop reads by the ruling (`records/author-calls.md:814`) | K14, K11, K12, K15 |

**Prior art.** Tor's proposal 340 carries a message in a fixed cell with a
`length u16` field before `data u8[length]` (`WPDTORP340:82`, `:86`), the cell
body exactly 493 bytes (`:71`), and receivers must validate lengths and destroy
the circuit on any invalid one (`:120-122`); FD-94 pins it
(`records/findings.md:3600`). The field here names a pair from a closed set of
rows, never a free length, and decode refuses rather than destroys, errors as
values. Uninitialized padding as a leak is FD-78's stale-data class
(`records/findings.md:3202`, `:3223`, citing `MFUNISAN:111`). Queries of
`records/findings.md` for `etherleak`, `RELAY_EARLY` and `8201` matched nothing;
IPv6's path-MTU rule stays owed and unpinned (`SN18` residue 7).

**Residue.**

1. `shrednet/SN7` (`E357`): every call of `enc-parcel` and `dec-parcel` takes
   the link's pair first. The stored `idle` is `enc-parcel` at `(m g m g)` of
   `parcel-idle`, so its field names the arm's pair. `node-link-hear` decodes
   at the arm's pair and, on `parcel-dec-pair pn ph`, again at `(pn ph)`, and
   how a link's heard queue and outbox hold every fitting row was that
   revisit's. `node-link-tail` cuts frames of `parcel-length` at the arm's
   pair, now 2404 and 1380 B, and the bus's `(Pool 79200)` becomes 33 slots of
   2404 B, 79,332 B. *Consumed by revisit SN-17* (`records/shrednet.md` SN-17,
   `fd068426`; the pool re-spelled at `efbfd6f5`): `Heard` takes six arms by
   audience and row (E357 SPEC `:189`); the hear decodes at the arm's pair,
   then on `parcel-dec-pair` again at the row the field names, chosen by
   comparing it with each row's literals, so no typed parcel sits at a pair
   read at run time (`:200`, `:529-531`); every frame is encoded `enc-parcel m
   g R` (`:200`, M34 at `:600`); the idle is `enc-parcel` at `(n h n h)` of
   the link's pair (`:184`); the ring is `(Pool 79332)`
   (`docs/arcs/parts/shrednet-SN7.md:324`, `:327`, `:381`). Each call meets
   Step 1's face as written.
2. `shrednet/SN12` (`E358`): `enc-onward` takes the link's pair and calls
   `enc-parcel m g n h` (E358 SPEC `:217-218`), so its mutant M6's needle moves
   with it (`:515`); its fixtures' `enc-parcel` and `dec-parcel` calls and
   their lengths (2400, 1376 and 398 B at `:66`) move to 2404, 1380 and 402 B
   and the four-pair form; its needle count (`:60`) re-counts eighteen over the
   amended text. Whether `onward-make` stays once the forward re-makes nothing
   is that revisit's, with `SN7`'s.
3. `shrednet/SN11` (`E355`): `ParcelField` gains `pf-pair`, so the budget
   check meets a fifth fixed field and the frame's lengths move to 2404, 1380
   and 402 B (`docs/arcs/parts/shrednet-SN11.md:53`, `:214`, `:320-322`;
   `docs/banks/wire.md:845-847`). `SN11` fails a field with no budget line
   (`docs/arcs/shrednet-arc.md:179`): the session adds the pair field's line
   at 4 B to `.planning/REACH-MODEL.md`, appended so no cited line moves, as
   the tag's line was added (design decision 17).
4. For the session: the catalog row (`docs/elements/catalog.md:785`) and the
   ledger row (`docs/elements/ledger.md:607`) carry 2400, 1376 and 398 B and
   six golden files; §5 item 3's restatement now reads nine files and the
   rows and mutants above. `SN9` decision 9 (`docs/arcs/parts/shrednet-SN9.md:312`)
   reads the idle frame as a reserved id and zero filler; the frame's field
   now precedes them.
5. The SPEC re-audit of §8 read this amendment.

## 8. SPEC re-audit, 2026-11-22: SN-16 against its consumers

**PASS** at `efbfd6f5` after FIX. No author-tier FLAG. Read against the
bundle, the amended design's closing ⚑ (`docs/arcs/parts/shrednet-SN10.md`,
"Ruling (b)"), and `E357`'s SPEC as revisit SN-17 left it.

- **The faces against `E357`.** `enc-parcel` and `dec-parcel` take
  `(w m) (w g) (w n) (w h)`, the link's pair first (Step 1, `:369`, `:390`).
  `E357` calls them so at every site: the idle `enc-parcel` at `(n h n h)`
  (E357 SPEC `:184`, `:193`), the frame writer `enc-parcel m g R` and
  `enc-onward m g R` (`:200`, Q7 at `:550`), the hear `dec-parcel` at the
  arm's pair twice over, then at the row `parcel-dec-pair pn ph` names, called
  at that row's literals (`:200`, `:529-531`). A second decode at literals is
  one of the calls §7's face admits, beside `pcf-redo`'s at a pair read at run
  time; both load. `E357` counts `parcel-dec-wide` and `parcel-dec-pad`
  (`:200`, M36 at `:602`), arms Step 1 defines, and cuts frames by
  `parcel-copy` and `parcel-length` at the arm's pair. `enc-onward` is
  `E358`'s; its SPEC still spells the two-pair call (E358 SPEC `:217-218`),
  owed by `E358`'s own revisit as §7 residue 2 says, and `E357`'s Q7 ran with
  it taking the link's pair first.
- **Citation truth.** The amended citations were read in place:
  `records/author-calls.md:814`, `docs/arcs/parts/shrednet-SN8.md:253`,
  `docs/arcs/parts/shrednet-SN41.md:270`, `WPDTORP340:71`, `:82`, `:86`,
  `:120-122`, FD-94 at `records/findings.md:3600` (the pin in its evidence),
  FD-78 at `:3202` and `:3223`, `E358`'s `:60`, `:66`, `:217-218`, `:515`,
  `SN11`'s and the wire bank's lengths, `docs/arcs/shrednet-arc.md:179`,
  `:187`, `:198`, `:212`, `SN9`'s `:312`, the ledger's `:607` and the
  catalog's `:785`; each holds. Two FIXes: the bank's Shard 4 table moved
  five lines down, `:321-349` to `:326-354` (§4, §5 item 4); §7 residue 1
  cited `E357`'s pre-SN-17 lines and the 79200 B pool, and now records SN-17
  consuming it, at the lines that carry it today.
- **Code-forces honesty.** The overlay module SN-16 probed
  (`sn10-revisit/ov/protocol/shrednet/parcel.chiral` in the session
  scratchpad) is byte-equal to Step 1's text, and `bin/chirality-bin` is
  still `7aa1941e` (2,183,551 B), so §7's readings stand on the binary HEAD
  carries. Every offset in D3, D5, D6 and E1 and every K11 to K17 reading was
  re-derived from the layout by hand and agrees.
- **Plan sizing.** Unchanged by SN-16 but for counts: Step 2 nine files, Step
  5 nine copies per fixture. FIX: §7 said G5 was a `rows.chiral` line; it is
  three `enc` children, as Step 5 resolves them.
- **Gate soundness.** K10, KC1, KC2 and the ten load files were not re-run.
  SN-16's text reaches none of them: K10's needle and the `SlotId` data are
  unchanged, a refinement erased at run time moves no text row, and the load
  files' refusals sit in their own bodies at `Parcel`, `SlotId` and
  `arr-get`, which SN-16 leaves, while every other fixture loads the amended
  module. No commit has touched `lib/typing/` since `38d5c5cc`;
  `lib/typing/kernel.chiral:860` still carries the arm both kernel edits
  apply to, and the two sentences the L rows read stand at
  `lib/typing/diag.chiral:388`, `:495`. Eighteen needles, nineteen mutants;
  every refusal row has one.
- **Residue.** Every `E#` named is minted. Items 2 to 4 of §7 stay open for
  `E358`, `E355` and the session.
- **Prior art.** §7's rows stand; no new fork in this run, no query run.
