---
element: E358
slug: audience-views-one-reader-parcels
title: "**The audience views: one reader of a parcel's first slot answers which audience this node is, and a hop's value holds its next link and …"
design: arcs/parts/shrednet-SN12.md
status: draft
updated: 2026-11-19
---

# E358 SPEC: **The audience views: one reader of a parcel's first slot answers which audience this node is, and a hop's value holds its next link and …

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/shrednet-SN12.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

## 1. Deliverable

- **After this runs:** `lib/protocol/shrednet/parcel.chiral` carries, below
  `E354`'s closing anchor, `OnwardParcel`, `HopView` and `ParcelAudience`
  (`pa-idle`, `pa-unopened`, `pa-hop`, `pa-destination`), `parcel-audience`
  at `(w n) (w h)` typed at `parcel-crypto-form`, the four accessors
  `hop-view-next`, `hop-view-key`, `hop-view-check` and `hop-view-onward`,
  `enc-onward`, and the peel `parcel-peel` with its loop `parcel-peel-fill`.
  A parcel routed over `h - 1` links walks to its destination at each medium
  row through `parcel-audience`, `hop-view-onward`, `enc-onward` and
  `dec-parcel`, casing neither view type; the onward of `E354`'s routed
  parcel encodes byte-equal to three committed golden files. Phase 153
  (`tools/test/parcel-audience.sh`, native judge
  `prog/gate-parcel-audience.chiral`) is green on rows V1 to V7, L1 to L5,
  C1, C2 and the known-accept rows K-A and K-B, and each of the fifteen
  mutants M1 to M12, MC1, MC2 and KC1 reads its pinned red set.
- **Chosen shape:** Shape A, the onward a one-constructor type whose one
  eliminator is its encode (design §5, `docs/arcs/parts/shrednet-SN12.md:232-245`;
  decisions 1 to 17 at `:247-263`; the face at `:267-294`).
- **Non-goals:** the holder's and asker's views (decision 2, `shrednet/SN17`);
  whether to forward, the replay cache and a refused view (decisions 5 and 17,
  `shrednet/SN19`); the put on a link and the outbox's `ob-onward`
  (`E357`'s `hop-table-forward`, `docs/arcs/parts/shrednet-SN7.md:354`);
  a check verified, a layer opened or a pad slot derived (decisions 7, 12 and
  14, `shrednet/SN30`, `shrednet/SN31`); kept constructors (decision 10,
  `enforcement/N54`); the give's way back (decision 16, `shrednet/SN49`). No
  compiler change, so no generation and no promotion.

## 2. What the code forces

Read 2026-11-19 at `21a9dcb4`, `E354`'s SPEC re-read after its audit's edit
the same day. Every probe below was compiled by the promoted
`bin/chirality-bin` (sha256 prefix `8f612321`, 2,163,071 B, promoted by
`df30ae8b`) over a scratch overlay root holding `E354`'s Step 1 text as its
SPEC now gives it (`docs/elements/specs/E354-parcel-codec-every-parcel-header-SPEC.md:148-417`),
a copy of `E341`'s kind, `E351`'s module with `payload-bytes` and
`medium-pair?`, and Step 1 below appended, resolved by
`chirality_blob_file "<overlay>:lib:prog"`, under `tools/contain/contain.sh`
at the 3072 MB cap (peak 51 MB; 690 MB for KC1's compiler build). Sources sit
in this run's scratchpad, outside the tree. **Measured, unpinned.**

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `lib/protocol/shrednet/parcel.chiral`, `E354`'s SPEC Step 1 and its anchor (`docs/elements/specs/E354-parcel-codec-every-parcel-header-SPEC.md:139-417`, the anchor at `:414-417`) | built before this element, which appends to it (decision 11, `:257`; build order `:368-370`) | absent at `21a9dcb4`; `E354` is SPEC drafted and under audit, and builds after `E342`, `E341` and `E351` (`:122-137`) | **constrains:** the order is `E342`, `E341`, `E351`, `E354`, then E358, then `E357`. Step 0 refuses to start unless `E354` has landed |
| `E354`'s eleven mutant needles, K1 to K10 with K2 carrying two (`docs/elements/specs/E354-parcel-codec-every-parcel-header-SPEC.md:659-668`; its §5 item 5 at `:784-792`) | none (decision 11 puts any count `E354`'s gate pins over the module on this SPEC) | `parcel.sh` refuses an edit whose needle matches other than once, and the judge then reads that mutant red. Over the module with Step 1 appended each needle occurs once, and Step 1's text holds none of them (counted by script from the §4 table) | **constrains:** Step 0 counts the eleven over the committed module, and Step 1's land check counts them again over the module with the text appended, before Phase 152 is re-run. Any E358 line repeating one is rewritten, never the needle |
| the peel, decision 5 (`:251`), the probes' `peel` (§2 head) | the header shifted one slot and an idle slot appended, made inside `parcel-audience` | `buf-new` takes `h` at `(refine I64 (>= 0) (< 576460752303423488))` (`lib/memory/buf.chiral:41`); a helper over a plain `(w h I64)` fails, so `parcel-audience` guards `(<i h 0)` and `(<i h 576460752303423488)` after its row test, `E354`'s guard (its §2, `:65`). `arr-get` at `j = i + 1` loads behind the four guards `i < 0`, `i < h`, `j < 0`, `j < h` | **constrains:** two helpers, `parcel-peel-fill` and `parcel-peel`. `parcel-peel` takes the re-pad slot as an argument, called with `E354`'s `parcel-slot-zero`, so the re-pad is a named value at the call (`SN31`'s derived pad slot, decision 12, goes in that seat) and mutant M2 can hand it slot 0 |
| the zero tests, decision 7 (`:253`) | slot 0's key or check, and the tag at delivery, tested for a nonzero byte | `E354`'s `parcel-nonzero-at` (its Step 1, `docs/elements/specs/E354-parcel-codec-every-parcel-header-SPEC.md:245-252`) answers `-1` or the first nonzero offset, and loads over each field by its own `blen` | **constrains:** no new zero helper; `parcel-audience` calls `parcel-nonzero-at` three times, one per field, so M4 and M8 each cut one test |
| the row test, decision 8 (`:254`) | a pair outside the rows answers `pa-unopened` | `medium-pair?` is the module's one row test (`E354`'s §2, `E351`'s Step 1) | agrees: `parcel-audience` calls it first, and spells no row literal |
| the face, design `:269-285` | the types as sketched; the accessors over `(0 f CryptoForm) (0 n I64) (0 h I64)` | loads as written. `hop-view-onward` and the other three take the view at ω; the view holds no quantity-1 field (Q12, Q12b at design `:527-532`) | agrees |
| `parcel-audience`'s arms, decisions 1, 6, 7, 9 | Q1 to Q4b, Q10 (design `:99-117`) | measured over the overlay: the routed walk at `(2048 8)`, `(1024 8)`, `(256 3)` reads links `11` to `17`, `11` to `17`, `11 12` then the payload byte-equal; the decoded idle frame and a pad in slot 0 `pa-idle`; a nonzero key byte, check byte, or delivery tag byte `pa-unopened`; a nonzero tag under a link slot `pa-hop`; a `(7 7)` parcel `pa-unopened` | agrees |
| `enc-onward`, decision 17 (`:263`) | `enc-parcel` of the onward's parcel (Q11) | the onward of `parcel-make` over `[1, 258]` encodes to 2400 B, 1376 B and 398 B, byte-equal to files written from `E354`'s decision 7 offset table by a separate script (slot 0 `02 01`, slot 1 `FF FF`, every other slot zero, the ramp, a zero tag) | agrees |
| the load rows, design `:395-398` | L1 to L5 refused | measured: L1 `load: type mismatch` for the onward and for the key returned as a `Payload`; L2 `(hop-view 0 …)` and `(hop-view 65535 …)` `load: cannot prove refinement`; L3 `load: type mismatch`; L4 `load: non-exhaustive case`; L5 `load: type mismatch`. Each accept twin runs to exit 42 | **constrains:** every L row carries an accept twin, `E354`'s pattern |
| K-A and K-B, design `:401-403` | each loads today, pinned against `N54` | measured: casing the onward open to the payload exits 7 (`7 + 2048` mod 256); a view rebuilt with `next` 77 answers 77 through `hop-view-next` | agrees |
| C1 and C2, design `:399-400` | a census of the declarations | a judge reads the set's module source with `gj-read-path` and parses it with `surface/sexp`'s `read-all` (precedent `prog/gate-dep-seat.chiral:82`, a judge importing it); a probe of that walk reads `HopView`'s arm as four fields naming none of `Payload`, `Parcel`, `ParcelSlot`, `Route`, and `pa-destination` as one field headed `Payload` | **constrains:** the judge imports `surface/sexp`; it imports no `protocol/` and no `typing/` module |
| the design's mutants M1 to M7 (`:404-408`) | each reds its named rows | M1 to M6 measured as named. M7 as sketched, *"an onward over the idle parcel"*, cannot be written: `hop-view-onward` holds `f`, `n` and `h` at quantity 0, and `parcel-idle` takes `(w n) (w h)` and answers at `parcel-crypto-form` alone | **constrains:** M7 answers an onward rebuilt with the view's check in the tag seat, the one wrong onward constructible at those quantities; `enc-onward` refuses it `width tag 8`, so V1, V2 and V6 read red. This is a mutant's form, and the face is unchanged |
| the design's gate (`:376-408`) | V1 to V6 and L1 to L5 carry their mutants | the key and check accessors are read by no row; V4's tag test, V5's row test, `hop-view-next`, L2's refinement and C1, C2 have no mutant; L3 and L5 rest on the kernel | **constrains:** V7 reads both accessors; M8 (tag test cut), M9 (row test cut), M10 (key accessor answers the check), M11 (`hop-view-next` answers 1), M12 (`next`'s refinement dropped, with `hop-view-next`'s), MC1 (a payload field added to `HopView`), MC2 (`pa-destination` holding the `Parcel`) and KC1 (`E351`'s kernel mutant at `lib/typing/kernel.chiral:860`) join. A literal `65534` as M11's answer failed `load: cannot prove refinement`, as did `nx + 1` behind both guards; `(the (refine I64 (>= 1) (<= 65534)) 1)` loads |
| `E341`'s census (Phase 138) | every data takes `CryptoForm` first; one `insecure` per module | the three data take `(f CryptoForm)` first; Step 1 adds no `insecure` | agrees. Fixtures and judge spell no `insecure` |
| `E342`'s name check (Phase 139; rules at `docs/arcs/parts/shrednet-SN41.md:269-270`) | the seventeen face names free (design `:96`, re-checked for `hop-view-onward`) | re-grepped at `21a9dcb4` with `git grep -w` over `.chiral`, `.prog`, `.port` and `.sh`: no site of the face names nor of `parcel-peel` and `parcel-peel-fill`. Components `onward`, `parcel`, `hop`, `view`, `next`, `key`, `check`, `audience`, `pa`, `idle`, `unopened`, `destination`, `enc`, `peel`, `fill`: none a component word, no name a bare word. `peel` is the reach model's per-hop step (design §2 row at `:66`). The subject set gains seventeen names and the check pins no count | agrees. The build runs Phase 139 once beside Phase 153 |
| the fixture and judge prefixes, `tools/test/arity.sh:39-44` | none named | no site of a `pav-` or `gpa-` name; `pa-` is used by `prog/paren-audit.prog`, outside the subject root | **constrains:** fixtures `pav-`, judge `gpa-` |
| the fixture language | none named | a case arm binding a variable as a catch-all is refused (`load: unknown name`); `put` answers `Unit` (`lib/ports/stdio.port:11`) | **constrains:** fixtures bind a scrutinee by `let` and use `_`; a printing helper cases `put`'s `unit` |
| the shape census (`tools/test/shape-census.sh:94-107`) | none | its `WANT_LIVE` pins move with any def added to `lib/`, but no `run_phase` line in `tools/test/run-tests.sh` runs it | agrees: nothing to re-pin in the suite |
| the bounds census, `records/bounds-census.md:3-6` | none | every `str-sub` and `bslice` carries a verdict | **constrains:** Step 1, fixtures and judge add none |
| the registration witness, `prog/gate-registration.chiral:31-38` | none | every judge named by a `judge_build` call or one `JUDGE=` assignment | **constrains:** one `JUDGE=` line |
| the compiler closure | a leaf (design `:409-415`) | nothing the compiler imports reaches `protocol/shrednet/` | agrees: no generation is owed (`docs/definitions/working-discipline.md:23`, `:72`) |
| `tools/test/run-tests.sh` | one phase line | the working copy carries another lane's uncommitted hunks; the dispatch line at HEAD after `E350` is `run_phase 147` | **constrains:** the patch is cut against the index's copy, `E354`'s Step 6 (`:618-628`) |
| the phase number | none | claims at `21a9dcb4`, working tree included: 150 `E209`, 151 `E351`, 152 `E354`. `Phase 153` and `run_phase 153` occur nowhere under `docs/`, `records/`, `tools/`, `.planning/`, `lib/` or `prog/`; the untracked draft `E355` claims none | **constrains:** Phase 153, re-grepped at Step 0 |

- **Constraints carried into §3:** the order `E342`, `E341`, `E351`, `E354`,
  E358, `E357`; `E354`'s eleven needles counted at Step 0 and at the land;
  `parcel-peel` taking its re-pad slot; `parcel-nonzero-at` per field;
  `medium-pair?` first; the `h` guards; M7's form; V7, M8 to M12, MC1, MC2,
  KC1; accept twins; the `surface/sexp` import; `pav-` and `gpa-`; `let`
  scrutinees; the `JUDGE=` line; the index-cut phase commit; Phase 153.
- **Refusals:** none. Every target admits Shape A.

**Prior art.** The design's rows stand: a hop determines only its next hop
(FD-117, `HORNET15:136-138`), and per-hop state is the hop's own
transformation (FD-53, `SPHINXOAK09:89-94`, `:164-169`). This SPEC's fork,
an onward frame checked byte for byte against files written from the offset
table by a script separate from the codec, with one mutant per refusal site,
is `E354`'s known-answer method (FD-54's KAT inventory,
`records/findings.md:1409`) and FD-73's one-negative-fixture-per-premise
method. The known-accept rows pinned against a later refusal follow the
suite's own reject-twin floor (`tools/test/run-tests.sh`, Phase 12). Queries
over `records/findings.md` this stage: `known-accept`, `full abstraction`,
`fully abstract`; none matched. Abadi 1998 on full abstraction, which bears
on R13, stays owed (design residue 6).

## 3. Change plan (ordered, commit-sized)

### Step 0: the base check

- **Target:** none written.
- **Change:** at the build's HEAD confirm that `E354` has landed:
  `run_phase 152` in `tools/test/run-tests.sh`,
  `lib/protocol/shrednet/parcel.chiral` tracked and ending in the anchor
  `E354`'s SPEC gives (`:414-417`), and `parcel-nonzero-at`,
  `parcel-slot-zero`, `medium-pair?` (imported from `payload.chiral`),
  `enc-parcel` and `dec-parcel` at the signatures that SPEC gives. Count each
  of `E354`'s eleven needles (its §4, `:659-668`) in the committed module: each
  occurs once. Re-run §2's name grep (no site of the seventeen names, nor of a
  `pav-` or `gpa-` name); confirm `tools/test/samples/e358/`,
  `prog/gate-parcel-audience.chiral` and `tools/test/parcel-audience.sh`
  absent; re-grep `Phase 153` and `run_phase 153`. Any miss or hit stops the
  run and returns to the session.
- **Size:** none.

### Step 1: the face

- **Target:** `lib/protocol/shrednet/parcel.chiral`, appended below `E354`'s
  closing anchor comment, which stays as it is.
- **Change:** this text, measured in §2. It spells none of `E354`'s eleven
  needles and no `insecure`, `bslice` or `str-sub`.

  ```
  
  ; E358 (docs/elements/specs/E358-audience-views-one-reader-parcels-SPEC.md;
  ; design docs/arcs/parts/shrednet-SN12.md). parcel-audience is the one reader
  ; of slot 0: an idle slot is no audience; a delivery slot answers the payload
  ; alone; a link slot answers a HopView holding the link, the slot's own key and
  ; check, and the parcel peeled one slot and re-padded to h, held as an
  ; OnwardParcel whose one eliminator is enc-onward. A nonzero crypto byte, a
  ; nonzero tag at delivery, or a pair outside the rows answers pa-unopened, one
  ; arm with no reason. The views keep no length field: the pair is the type's.
  
  (data OnwardParcel ((f CryptoForm) (n I64) (h I64))
    (onward-parcel (p (Parcel f n h))))
  
  (data HopView ((f CryptoForm) (n I64) (h I64))
    (hop-view (next (refine I64 (>= 1) (<= 65534))) (key Bytes) (check Bytes) (onward (OnwardParcel f n h))))
  
  (data ParcelAudience ((f CryptoForm) (n I64) (h I64))
    (pa-idle)
    (pa-unopened)
    (pa-hop (view (HopView f n h)))
    (pa-destination (body (Payload f n h))))
  
  (declare parcel-peel-fill (=> (row (st s)) (0 s Region) (w h I64) (Buf s (ParcelSlot parcel-crypto-form) h) (Arr (ParcelSlot parcel-crypto-form) h) I64 Unit))
  (def parcel-peel-fill
    (lam (s h pb sl i)
      (let (j (+ i 1))
        (case (<i i 0)
          (true unit)
          (false (case (<i i h)
            (false unit)
            (true (case (<i j 0)
              (true unit)
              (false (case (<i j h)
                (false unit)
                (true (case (buf-put s (ParcelSlot parcel-crypto-form) h pb i (arr-get (ParcelSlot parcel-crypto-form) h sl j))
                  ((unit) (parcel-peel-fill s h pb sl j))))))))))))))
  
  (def parcel-peel (-> (w h (refine I64 (>= 0) (< 576460752303423488))) (ParcelSlot parcel-crypto-form) (Arr (ParcelSlot parcel-crypto-form) h) (Arr (ParcelSlot parcel-crypto-form) h))
    (lam (h pad sl)
      (seal-arr (ParcelSlot parcel-crypto-form) h (row) (lam (s u)
        (let (pb (buf-new s (ParcelSlot parcel-crypto-form) h pad))
          (case (parcel-peel-fill s h pb sl 0) ((unit) pb)))))))
  
  (def parcel-audience (-> (w n I64) (w h I64) (Parcel parcel-crypto-form n h) (ParcelAudience parcel-crypto-form n h))
    (lam (n h p) (case (medium-pair? n h)
        (false pa-unopened)
        (true (case (<i h 0)
          (true pa-unopened)
          (false (case (<i h 576460752303423488)
            (false pa-unopened)
            (true (case p
              ((parcel sl body tag)
                (let (i 0)
                  (case (<i i 0)
                    (true pa-unopened)
                    (false (case (<i i h)
                      (false pa-unopened)
                      (true (case (arr-get (ParcelSlot parcel-crypto-form) h sl i)
                        ((parcel-slot id key check)
                          (let (zk (parcel-nonzero-at key 0 (blen key)))
                            (let (zc (parcel-nonzero-at check 0 (blen check)))
                              (case (and (<i zk 0) (<i zc 0))
                                (false pa-unopened)
                                (true (case id
                                  (slot-idle pa-idle)
                                  (slot-deliver (case (<i (parcel-nonzero-at tag 0 (blen tag)) 0) (false pa-unopened) (true (pa-destination body))))
                                  ((slot-next v) (pa-hop (hop-view v key check (onward-parcel (parcel (parcel-peel h parcel-slot-zero sl) body tag)))))))))))))))))))))))))))
  
  (def hop-view-next (-> (0 f CryptoForm) (0 n I64) (0 h I64) (HopView f n h) (refine I64 (>= 1) (<= 65534)))
    (lam (f n h v) (case v ((hop-view nx ky ck on) nx))))
  
  (def hop-view-key (-> (0 f CryptoForm) (0 n I64) (0 h I64) (HopView f n h) Bytes)
    (lam (f n h v) (case v ((hop-view nx ky ck on) ky))))
  
  (def hop-view-check (-> (0 f CryptoForm) (0 n I64) (0 h I64) (HopView f n h) Bytes)
    (lam (f n h v) (case v ((hop-view nx ky ck on) ck))))
  
  (def hop-view-onward (-> (0 f CryptoForm) (0 n I64) (0 h I64) (HopView f n h) (OnwardParcel f n h))
    (lam (f n h v) (case v ((hop-view nx ky ck on) on))))
  
  (def enc-onward (-> (w n I64) (w h I64) (OnwardParcel parcel-crypto-form n h) (ParcelEncoded parcel-crypto-form))
    (lam (n h o) (case o ((onward-parcel p) (enc-parcel n h p)))))
  ```

  **Land check:** count `E354`'s eleven needles over the module with this
  text appended (each once), then run Phase 152 on the base set: it stays
  green with every red set unchanged, since no `E354` row reads a name this
  step adds. Before and after: `chirality_blob_file lib:prog prog/compiler.prog`
  carries no `end-module "protocol/shrednet/parcel"`.
- **Size:** S, 82 lines.

### Step 2: the golden files

- **Target:** `tools/test/samples/e358/`, three binary files, written from
  `E354`'s decision 7 offset table (`docs/arcs/parts/shrednet-SN10.md:247`)
  and never by the codec.
- **Change:** for each row `(n h)`, `L = 42 h + n + 16`,
  `onward-<n>-<h>.bin`: slot 0 `02 01`, slot 1 `FF FF`, each followed by 40
  zero bytes; every further slot 42 zero bytes; payload byte `i` equal to
  `i mod 251` for `i` from 0 to `n - 1`; then 16 zero bytes. That is
  `E354`'s `routed-<n>-<h>.bin` with its header moved down one slot and a
  zero slot at the end. Written by any script outside `lib/` and `prog/`; the
  recipe is not committed, the files are, and each must match:

  | file | bytes | sha256 |
  |---|---|---|
  | `onward-2048-8.bin` | 2400 | `377a6cc5d77431620115f83d64afe5e4c30c46ae5577e7e08d070d9078bd54d9` |
  | `onward-1024-8.bin` | 1376 | `696a97a017b52b0b568f82a984f0dbb2011c8c5c1c980530fe2ab316fa8c8955` |
  | `onward-256-3.bin` | 398 | `7623cafc9dcdafa39051e8df87340d87cb0ba80273cea21f723ce8953fbd2bb8` |

  This run wrote them in its scratchpad and the probe's three onward
  encodings matched all 4,174 bytes.
- **Size:** S, three files.

### Step 3: the fixtures

- **Target:** `tools/test/samples/e358/`, new modules, each with a one-line
  header naming its rows. Every one imports `prelude/prelude`,
  `protocol/shrednet/payload` and `protocol/shrednet/parcel`; none spells
  `insecure`, `bslice` or `str-sub`, and none cases `HopView` or
  `OnwardParcel` except `ka` and `l1a`. Zero bytes are `seal-bytes` over `bbuf-new` at a guarded length
  (`pav-zeros`); `pav-ramp` writes `i mod 251` through a `bbuf-put` loop;
  `pav-poke` copies a `Bytes` with one byte replaced; `pav-links i c` is the
  refined list `11` to `10 + c`; `pav-routed n h r` makes the ramp payload
  through `payload-make` and the parcel through `parcel-make`, answering a
  `Maybe`. Each module carrying these helpers holds its own copy, `E354`'s
  pattern.
  - `enc.chiral`, no `compile-main`; imports `ports/fd`. `pav-onward` at
    `(=> (w n I64) (w h I64) I64)` reads `pav-routed n h [1, 258]` by
    `parcel-audience`, takes the `pa-hop` view's onward by
    `hop-view-onward`, writes `enc-onward`'s bytes through `write-fd 1` and
    answers 0; any other arm writes nothing and answers 1. The front end
    appends one `(def compile-main (=> I64 I64) (lam (x) (pav-onward <n> <h>)))`
    per golden.
  - `rows.chiral`, its own `compile-main`; imports `ports/ports`,
    `memory/buf`, `prelude/list` and `evidence/ddc` (for `bytes=?`). Prints
    one line per row below, then `end`, exit 0, asserting nothing. Arms
    render as `idle`, `unopened`, `hop`, `destination`; encode refusals as
    `enc no-medium`, `enc width <len>`, `enc form <at>`.
    - `v1 <n> <h> <next> … dest same` (or `dest differs`, `idle`,
      `unopened`, `dec-refused`, `enc …`, `overrun` past `h + 1` steps) for
      each row: `pav-routed n h (pav-links 0 (- h 1))` walked by
      `parcel-audience`; at `pa-hop` the line takes `hop-view-next`, then
      `hop-view-onward`, `enc-onward` and `dec-parcel` at the pair; at
      `pa-destination` `payload-bytes` compared with `pav-ramp n`.
    - `v3 idle <arm>`: `dec-parcel` of `parcel-idle`'s encoding at
      `(2048 8)`, read. `v3 pad <arm>`: a `(2048 8)` parcel built by the
      constructors with header `[idle, next 5, deliver]`.
    - `v4 key <arm>`, `v4 check <arm>` at `(2048 8)`: slot 0 `next 5` with
      key byte 31, then check byte 0, poked to 1. `v4 tag <arm>` at
      `(256 3)`: slot 0 `deliver`, tag byte 15 poked to 1. `v4b hop-tag <arm>`:
      the same tag under slot 0 `next 5`.
    - `v5 7-7 <arm>`: a `(7 7)` parcel built by the constructors, slot 0
      `next 5`, behind the `h` guards.
    - `v6 <n> <h> same next <v>` (or `differs`, `next moved`, an encode
      refusal) for each row: one `pa-hop` view of the walk's parcel, its
      onward taken by `hop-view-onward`, `hop-view-next` read, the onward
      taken again and `next` read again; both encodings compared by
      `bytes=?`.
    - `v7 key <len> check <len>`: `hop-view-key` and `hop-view-check` of the
      `(256 3)` walk's first view, by `blen`.
  - The load fixtures, each its own `compile-main`, a refused file `<x>r` (or
    `<x>s`) and its accept twin `<x>a` answering 42. A view for them is
    `pav-hop`, the `pa-hop` arm of `pav-routed 2048 8 [5]`.
    - `l1r`: `(-> (HopView parcel-crypto-form 2048 8) (Payload parcel-crypto-form 2048 8))`
      answering `hop-view-onward` of its view; `l1s`: answering
      `hop-view-key`; `l1a`: the first at `OnwardParcel`, cased once.
    - `l2r`: `(hop-view 0 <key> <check> <onward>)` from `pav-hop`'s
      accessors; `l2s`: 65535; `l2a`: 65534, `compile-main` answering
      `hop-view-next` less 65492.
    - `l3r`: a `(HopView parcel-crypto-form 2048 8)` built over the onward
      of `parcel-idle 256 3`; `l3a`: of `parcel-idle 2048 8`, answering
      `37 + hop-view-next`, the next being 5.
    - `l4r`: a consumer of `(ParcelAudience parcel-crypto-form 2048 8)`
      omitting `pa-unopened`; `l4a`: all four arms, applied to
      `pav-routed 2048 8 nil`.
    - `l5r`: `(pa-destination p)` held at `(2048 8)` with `p` a
      `(Payload parcel-crypto-form 256 3)` from `payload-make`; `l5a`: `p`
      at `(2048 8)`.
  - The known-accept fixtures: `ka`, `pav-hop`'s onward cased open to its
    parcel and `payload-bytes` of its body, answering `7 + blen`; `kb`, a
    view rebuilt from `pav-hop`'s accessors with `next` 77, answering its
    `hop-view-next`.
- **Size:** M, about 330 lines over eighteen files.

### Step 4: the judge

- **Target:** `prog/gate-parcel-audience.chiral`, new.
- **Change:** a raw entry module, entry `gate-parcel-audience-main`,
  importing `prelude/prelude`, `prelude/list`, `prelude/string`,
  `ports/ports`, `runtime/proc`, `evidence/expect`, `evidence/gate-judge`
  and `surface/sexp`; it imports no `protocol/` and no `typing/` module and
  holds no `extern`, `porttype`, `str-sub`, `bslice` or `insecure`. Names
  prefixed `gpa-`. Its header lists inputs, rows and mutants as
  `E354`'s judge's does. Inputs on stdin: `cc <path>`; `scratch <dir>`;
  `gold <n> <h> <path>` for the three files; `set base <dir>` and
  `mut <M> <dir>` for M1 to M12, MC1, MC2, a set holding `enc-<n>.blob` for
  the three rows, `rows.blob`, the sixteen load and known-accept blobs, and
  `parcel.chiral`, the module text it was resolved over; `kc1 <compiler>`;
  `mode full`. Each blob compiles as a child,
  `/bin/sh -c '"$0" <"$1" >"$2" && chmod +x "$2"' <cc> <blob> <elf>`, through
  `gj-run-argv`, and an ELF then runs as a child. Rows over one set:
  - **V1** the three `v1` lines read `v1 2048 8 11 12 13 14 15 16 17 dest same`,
    `v1 1024 8 11 12 13 14 15 16 17 dest same`, `v1 256 3 11 12 dest same`.
  - **V2** for each row, the `enc` child exits 0, stderr empty, and its
    stdout equals the golden byte for byte (`ex-eq (ob-stdout <bytes>)`);
    sub-rows `V2 2048`, `V2 1024`, `V2 256`.
  - **V3** `v3 idle idle`, `v3 pad idle`. **V4** `v4 key unopened`,
    `v4 check unopened`, `v4 tag unopened`, three sub-rows. **V4b**
    `v4b hop-tag hop`. **V5** `v5 7-7 unopened`.
  - **V6** `v6 2048 8 same next 11`, `v6 1024 8 same next 11`,
    `v6 256 3 same next 11`. **V7** `v7 key 32 check 8`.
  - **L1 to L5**: each refused file exits non-zero with no non-empty ELF and
    its last non-empty stderr line exactly the §2 sentence (`load: type
    mismatch` for L1, L3 and L5, `load: cannot prove refinement` for L2,
    `load: non-exhaustive case` for L4); each twin compiles and runs to
    exit 42.
  - **K-A** `ka` compiles and exits 7; **K-B** `kb` compiles and exits 77.
    Each prints, when it fails, that a failure here is the expected
    movement once `enforcement/N54` refuses the case or the constructor, and
    the row is then re-pinned refused by that element's SPEC.
  - **C1** the set's `parcel.chiral`, read by `gj-read-path` and parsed by
    `read-all`, holds one `(data HopView …)` whose `hop-view` arm has four
    fields, no symbol in any field type being `Payload`, `Parcel`,
    `ParcelSlot` or `Route`. **C2** its `(data ParcelAudience …)` arm
    `pa-destination` has one field, its type headed `Payload`.

  `rows.chiral` runs once per set; each text row matches its labelled line
  whole. The base set must read every row ok. Under `mode full`, each `mut`
  set is first checked to hold a `parcel.chiral` different from the base
  set's (equal reads that mutant red as unapplied), then judged by the same
  row functions, its whole red set compared with §4's table. KC1 compiles
  the base set's fourteen L files with the `kc1` compiler, and its red set is
  compared the same way. The judge prints one line per row and per mutant
  and exits 0 only when every row is ok and every red set matches.
- **Size:** L, about 340 lines.

### Step 5: the front end

- **Target:** `tools/test/parcel-audience.sh`, new.
- **Change:** `E354`'s `tools/test/parcel.sh` (its Step 5, `:587-616`): it
  judges nothing. `CC` from `CHIRALITY_COMPILE`, else `bin/chirality-bin`;
  `judge.sh` sourced; `JUDGE="$REPO/prog/gate-parcel-audience.chiral"` on one
  line; `MOD=protocol/shrednet/parcel.chiral`. A `set_of LIB DIR` helper
  resolves `enc.chiral` once with `chirality_blob_file "<lib>:$REPO/prog"`,
  writes three copies with their appended `compile-main`, resolves
  `rows.chiral` and the sixteen load and known-accept fixtures, and copies the
  module source it resolved over. The base set resolves over `$REPO/lib`. A
  `mutant LABEL NEEDLE REPL [NEEDLE REPL …]` helper copies `lib/` to a
  scratch directory (refusing a symlink), applies each pair to `$MOD` with
  `route.sh`'s `edit` (refused unless the needle matches once and the file
  changed; a refused edit hands in the base source, which the judge reads
  red), and resolves its set. §4's fourteen module mutants are its calls. KC1
  is built as `tools/test/refine-empty.sh:79-93` builds its compilers, its
  edit applied to the scratch `lib/typing/kernel.chiral` with the same
  `edit`; a failed build hands the judge `kc1 none`, which reads KC1 red as
  unbuilt. The `gold` lines name the three files under
  `tools/test/samples/e358/`. The judge is built with
  `judge_build "$JUDGE" gate-parcel-audience-main` and run last, its lines on
  stdin under `ulimit -s unlimited`. No `timeout` and no stderr file: every
  deadline is the judge's (`records/author-calls.md:546`, `:547`).
- **Size:** M, about 140 lines.

### Step 6: the phase line

- **Target:** `tools/test/run-tests.sh`.
- **Change:** `run_phase 153 "the audience views: one reader of slot 0, a hop's view with no payload field (E358)" parcel-audience.sh`
  after `E354`'s `run_phase 152`, found by name. The patch is cut against the
  index's copy (`git show :tools/test/run-tests.sh`) and staged by
  `git apply --cached`, the line also added to the working copy, so no other
  lane's hunk enters it. A commit with no pathspec takes the whole index, so
  it runs only when `git diff --cached --name-only` lists this step's paths
  alone; otherwise through a scratch index, `E342`'s procedure.
- **Size:** S, one line.

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]]: build-new, test, promote, generations from the same
> blob until two consecutive agree, a non-empty check before every `cmp`, a stop
> at `C4`. A comment-only edit counts. Steps 1 and 4 add leaves outside the
> compiler closure, which Step 1's closure check confirms: the promoted binary
> compiles them and nothing is promoted (`docs/definitions/working-discipline.md:23`,
> `:72`). With no promotion the build takes no promotion lock on
> `bin/chirality-bin`; Phases 152 and 153 are run on the binary HEAD carries
> before the commit. KC1's compiler is built inside the phase in its scratch
> directory and replaces nothing. The stage changes `lib/`, `prog/` and
> `tools/` and runs the suite, so it runs as the one gate stage live
> (`docs/decisions/decision-dispatch-cadence.md:56-60`).

## 4. Conformance gate

- **Baseline:** no view type exists and no phase reads one; Phase 153 is
  absent.
- **Expected:** Phase 153 prints every row ok on the base set and each
  mutant's red set as pinned. Each needle below occurs once in the module
  with Step 1 appended, `E354`'s text included (checked by script). The
  "measured" column is what this run's probe fixtures printed under each
  mutant; the judge's row grouping is §3 Step 4's, and the implementation's
  first run of Phase 153 pins any difference or returns it to the session.

  | mutant | edit to `lib/protocol/shrednet/parcel.chiral` (needle → replacement) | breaks | measured | red set |
  |---|---|---|---|---|
  | M1 | `(arr-get (ParcelSlot parcel-crypto-form) h sl j)` → `(arr-get (ParcelSlot parcel-crypto-form) h sl i)` | the peel's shift | every walk reads `11` until `overrun`; the three onward frames differ | V1, V2 |
  | M2 | `(parcel-peel h parcel-slot-zero sl)` → `(parcel-peel h (arr-get (ParcelSlot parcel-crypto-form) h sl i) sl)` | the re-pad slot carries the hop's own slot | the three onward frames differ in their last slot; the walks reach the destination before reading it | V2 |
  | M3 | `((slot-next v) (pa-hop (hop-view v key check (onward-parcel (parcel (parcel-peel h parcel-slot-zero sl) body tag)))))` → `((slot-next v) (case (<i (parcel-nonzero-at tag 0 (blen tag)) 0) (false pa-unopened) (true (pa-hop (hop-view v key check (onward-parcel (parcel (parcel-peel h parcel-slot-zero sl) body tag)))))))` | the tag tested at a hop | `v4b hop-tag unopened` | V4b |
  | M4 | `(let (zk (parcel-nonzero-at key 0 (blen key)))` → `(let (zk -1)`; `(let (zc (parcel-nonzero-at check 0 (blen check)))` → `(let (zc -1)` | slot 0's zero tests | `v4 key hop`, `v4 check hop` | V4 key, V4 check |
  | M5 | `(slot-idle pa-idle)` → `(slot-idle pa-unopened)` | idle answered unopened | `v3 idle unopened`, `v3 pad unopened` | V3 |
  | M6 | `((onward-parcel p) (enc-parcel n h p))` → `((onward-parcel p) (case (parcel-idle n h) ((parcel-made q) (enc-parcel n h q)) (_ parcel-enc-no-medium)))` | `enc-onward` encodes the idle parcel | each walk `11 idle`; the onward frames differ | V1, V2 |
  | M7 | `((hop-view nx ky ck on) on)` → `((hop-view nx ky ck on) (case on ((onward-parcel q) (case q ((parcel sl b t) (onward-parcel (parcel sl b ck)))))))` | `hop-view-onward` answers another onward | each walk `11 enc width 8`; the `enc` children answer 1; `v6 enc width 8` | V1, V2, V6 |
  | M8 | `(slot-deliver (case (<i (parcel-nonzero-at tag 0 (blen tag)) 0)` → `(slot-deliver (case true` | the tag test at delivery | `v4 tag destination` | V4 tag |
  | M9 | `(lam (n h p) (case (medium-pair? n h)` → `(lam (n h p) (case true` | the row test | `v5 7-7 hop` | V5 |
  | M10 | `((hop-view nx ky ck on) ky)` → `((hop-view nx ky ck on) ck)` | the key accessor | `v7 key 8 check 8` | V7 |
  | M11 | `((hop-view nx ky ck on) nx)` → `((hop-view nx ky ck on) (the (refine I64 (>= 1) (<= 65534)) 1))` | the next accessor | walks read `1 1 …`; `v6 … next 1`; `l2a` exits 45, `l3a` 38, `kb` 1 | V1, V6, L2, L3, K-B |
  | M12 | `(hop-view (next (refine I64 (>= 1) (<= 65534)))` → `(hop-view (next I64)`; `(def hop-view-next (-> (0 f CryptoForm) (0 n I64) (0 h I64) (HopView f n h) (refine I64 (>= 1) (<= 65534)))` → `(def hop-view-next (-> (0 f CryptoForm) (0 n I64) (0 h I64) (HopView f n h) I64)` | the link id's range in the view | `l2r` and `l2s` compile and exit 44 and 43 | L2 |
  | MC1 | `(check Bytes) (onward (OnwardParcel f n h))))` → `(check Bytes) (onward (OnwardParcel f n h)) (carry (Payload f n h))))`; `(onward-parcel (parcel (parcel-peel h parcel-slot-zero sl) body tag)))` → `(onward-parcel (parcel (parcel-peel h parcel-slot-zero sl) body tag)) body)`; and each accessor's arm `((hop-view nx ky ck on) <x>)` → `((hop-view nx ky ck on cy) <x>)` for `<x>` `nx`, `ky`, `ck`, `on` | a field naming the payload added to the view | the census reads `c1 names`; every V row holds; the fixtures building a view refuse `load: hop-view wrong number of arguments (expected 5, actual 4)` | C1, L2, L3, K-B |
  | MC2 | `(pa-destination (body (Payload f n h))))` → `(pa-destination (body (Parcel f n h))))`; `(true (pa-destination body))` → `(true (pa-destination p))` | the destination handed the header | the census reads `c2 one Parcel`; `rows.chiral` refuses `load: type mismatch`; `l5a` refuses; V2 holds | C2, V1, V3, V4, V4b, V5, V6, V7, L5 |
  | KC1 | `lib/typing/kernel.chiral:860`, `((v-lit-i n)    (case b ((v-lit-i m) (=i n m)) (_ false)))` → `((v-lit-i n)    (case b ((v-lit-i m) true) (_ false)))`, `E351`'s KC1 (`docs/elements/specs/E351-parcel-size-h-per-medium-SPEC.md:343`), compiler built in-phase | two `I64` literals convert | `l3r` and `l5r` compile and exit 42; L1, L2 and L4's refusals hold (nine L files run; the twins only gain convertibility) | L3, L5 |

  Base readings on the probe: the V lines of §3 Step 4 exactly; the three
  onward frames byte-equal to the files; L1 to L5 as §2; `ka` 7, `kb` 77;
  `c1 clean 4`, `c2 one Payload`. M1 to M11, MC1 and MC2 were measured over
  the overlay before `E354`'s audit re-worded its anchor comment and the
  base rows re-run after it; the code is the same text.

- **The position, each class held by a row.** The design's sweep (Shard 6
  and its own class, `docs/arcs/parts/shrednet-SN12.md:343-351`), each class
  with the row that holds it here and the mutant that reds that row:

  | class (CWE) | row | mutant |
  |---|---|---|
  | an index not validated before use (129) | V1, V2: the peel reads every slot through the two-guard form; `arr-get`'s refinement is `E259`'s, witnessed by Phase 61 | M1, M2 |
  | a range checked at one end (839) | L2: `next` refined at both ends | M12, M11 |
  | an index read under speculation (1342) | limit: no row; the indices are 0 to `h - 1` for every parcel and no secret | none |
  | a secret index used as an address (208) | limit: no row; no index depends on content, and the slot-0 id's lookup is `shrednet/SN19`'s | none |
  | offset arithmetic wrapping (190, 680) | V1 at each row: the one sum `i + 1` runs behind the row test and the four guards | M1 |
  | a hop's code reading what its audience may not (200) | C1, L1, V4b; K-A and K-B pin the `N54` limit as known-accept; the onward's bytes by `enc-onward` and `dec-parcel` are the row's accepted limit (decision 17) | MC1, M3; L1's refusal is the kernel's with no mutant here |
  | one allocation per forwarded parcel, never freed (400) | limit: no row; reclaiming is `E82`'s, and the rate is `E357`'s read budget | none |

  Four classes are held by a row with a run mutant. Three are limits the
  design named and stay their owners'.

- **Named phase:** Phase 153, `tools/test/parcel-audience.sh`, judge
  `prog/gate-parcel-audience.chiral`.
- **Mutant:** M1 to M12, MC1, MC2 and KC1 above, each run by the phase on
  every run. Every row is red under at least one: V1 under M1, M6, M7, M11;
  V2 under M1, M2, M6, M7; V3 under M5; V4 under M4 and M8; V4b under M3;
  V5 under M9; V6 under M7 and M11; V7 under M10; L2 under M12; L3 and L5
  under KC1; C1 under MC1; C2 under MC2; K-B under M11 and MC1. L1's
  refusal is the kernel's conversion of two type names, and L4's is
  `jg-nonexhaustive` (`lib/typing/kernel.chiral:1756`), each with an
  accept twin and no mutant here. K-A has no mutant: it is a pin on a
  limit, and the day `N54` lands it reads red by design.
- **Build state:** no generation and no promotion.
  `chirality_blob_file lib:prog prog/compiler.prog` carries no
  `end-module "protocol/shrednet/parcel"` before and after Step 1, and the
  build leaves `bin/chirality-bin` unchanged (`git status --short bin/`
  empty at the commit).
- **Done when:** `tools/test/run-tests.sh` prints Phase 153 green with every
  row ok and the fifteen mutants each at its pinned red set, Phase 152 green
  with its red sets unchanged and `E354`'s eleven needles each once in the
  module, Phases 139 and 138 green over the module, the three golden files
  match their sha256, and the build state above holds.

## 5. Residue and links

- **Deliberately unbuilt:** the holder's and asker's views,
  `shrednet/SN17`; whether to forward, the replay cache and a refused view,
  `shrednet/SN19`; the put and `ob-onward`, `E357`; the check, the layer's
  open and the pad slot's bytes, `shrednet/SN30` and `shrednet/SN31`, which
  change `parcel-audience`'s body and the pad handed to `parcel-peel`; kept
  constructors, `enforcement/N54`; the give's way back, `shrednet/SN49`;
  reclaiming the peel's allocation, `E82`.
- **For the session, from this run:**
  1. The ledger row (`docs/elements/ledger.md:611`) reads rows V1 to V6 and
     mutants M1 to M7; this SPEC adds V7, M8 to M12, MC1, MC2 and KC1, and
     M7's form differs (§2). The row is restated at implement.
  2. A slot 0 whose key or check has the wrong width, built by the open
     constructors, is not tested by `parcel-audience` and reaches the view;
     `dec-parcel` never makes one, and `enc-onward` re-checks every slot the
     onward keeps. It is decision 10's limit, closed by `N54`, and `SN19`,
     which keys its cache over the view's key and check, should know it.
  3. K-A and K-B, and the fixtures V3 pad, V4, V4b, V5, L2, L3 and L5,
     build values with open constructors; they move when `N54` lands, as
     `E354`'s M3 and E1 fixtures do, and K-A and K-B are re-pinned refused by
     that element's SPEC.
  4. `E354`'s anchor comment stays as written; Step 1 appends below it.
- **Owed research:** Abadi 1998 on full abstraction, for R13's prior art
  (design residue 6), still unpinned.
- **Follow-on:** implement this SPEC after `E354`; then `E357`
  (`shrednet/SN7`), whose step calls `parcel-audience` and whose
  `hop-table-forward` takes the onward by `hop-view-onward`; then
  `shrednet/SN19` and `shrednet/SN17` through their own designs.
- **Related:** [[arcs/parts/shrednet-SN12]], [[arcs/parts/shrednet-SN10]],
  [[arcs/parts/shrednet-SN7]], [[arcs/shrednet-arc]], [[banks/wire]],
  [[banks/attack-position]], `E259`, `E265`, `E341`, `E342`, `E351`,
  `E354`, `E357`, `shrednet/SN41`, `enforcement/N54`, [[working-discipline]].
