---
element: E358
slug: audience-views-one-reader-parcels
title: "**The audience views: one reader of a parcel's first slot answers which audience this node is, and a hop's value holds its next link and …"
design: arcs/parts/shrednet-SN12.md
status: audited
updated: 2026-11-22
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
  `enc-onward`, the peel `parcel-peel` with its loop `parcel-peel-fill`, and the re-make `onward-make` with its loop `onward-make-fill`, which holds an onward at a pair its caller names.
  A parcel routed over `h - 1` links walks to its destination at each medium
  row through `parcel-audience`, `hop-view-onward`, `enc-onward` and
  `dec-parcel`, casing neither view type; the onward of `E354`'s routed
  parcel encodes byte-equal to three committed golden files. Phase 154
  (`tools/test/parcel-audience.sh`, native judge
  `prog/gate-parcel-audience.chiral`) is green on rows V1 to V8, L1 to L5,
  C1, C2 and the known-accept rows K-A and K-B, and each of the twenty-one
  mutants M1 to M17, MC1, MC2, KC1 and KN1 reads its pinned red set.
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
| `E354`'s eighteen mutant needles, K1 to K10 with K2 carrying two, and K11 to K17 (`docs/elements/specs/E354-parcel-codec-every-parcel-header-SPEC.md:659-668`, `:942-948`; its §5 item 5 at `:784-793`) | none (decision 11 puts any count `E354`'s gate pins over the module on this SPEC) | `parcel.sh` refuses an edit whose needle matches other than once, and the judge then reads that mutant red. `route.sh`'s `edit` counts lines (`grep -cF`, `tools/test/route.sh:46-54`). Over the module with Step 1 appended each needle sits on one line and occurs once, and Step 1's text holds none of them (counted by script from the §4 table, by line and by occurrence; re-counted by the SPEC audit). `E355`'s eight distinct module needles, those of its MS1 to MS9 (`docs/elements/specs/E355-parcel-budget-check-every-parcel-SPEC.md:1513-1521` at `5defe86c`, its audited text), likewise occur once and none in Step 1's text; `E355` and E358 both build after `E354`, in either order | **constrains:** Step 0 counts the eighteen over the committed module, and Step 1's land check counts them again over the module with the text appended, before Phase 152 is re-run; where `run_phase 153` has landed, it counts `E355`'s module needles as that SPEC then stands and re-runs Phase 153. Any E358 line repeating one is rewritten, never the needle. With the re-make appended (revisit SN-08) the eleven, the eight, and the needles of M1 to M17, MC1 and MC2 each still sit on one line once, counted by script (re-counted by the SPEC re-audit). Over SN-16's module with Step 1 as revisit SN-18 amends it, `E354`'s eighteen and every needle of §4, M6's moved one included, each sit on one line once and Step 1's text holds none of `E354`'s; of `E355`'s eight at its audited text, MS3's `(pf-tag 16))))` and MS5's first needle occurred nowhere, `pf-pair` now closing the field list (§8); `E355`'s revisit SN-19 rewrote them, and at its text now (`:1513-1521`) all eight sit on one line once, counted by script by the SPEC re-audit of 2026-11-22, and Step 1 spells none of them (§9) |
| the peel, decision 5 (`:251`), the probes' `peel` (§2 head) | the header shifted one slot and an idle slot appended, made inside `parcel-audience` | `buf-new` takes `h` at `(refine I64 (>= 0) (< 576460752303423488))` (`lib/memory/buf.chiral:41`); a helper over a plain `(w h I64)` fails, so `parcel-audience` guards `(<i h 0)` and `(<i h 576460752303423488)` after its row test, `E354`'s guard (its §2, `:65`). `arr-get` at `j = i + 1` loads behind the four guards `i < 0`, `i < h`, `j < 0`, `j < h` | **constrains:** two helpers, `parcel-peel-fill` and `parcel-peel`. `parcel-peel` takes the re-pad slot as an argument, called with `E354`'s `parcel-slot-zero`, so the re-pad is a named value at the call (`SN31`'s derived pad slot, decision 12, goes in that seat) and mutant M2 can hand it slot 0 |
| the zero tests, decision 7 (`:253`) | slot 0's key or check, and the tag at delivery, tested for a nonzero byte | `E354`'s `parcel-nonzero-at` (its Step 1, `docs/elements/specs/E354-parcel-codec-every-parcel-header-SPEC.md:245-252`) answers `-1` or the first nonzero offset, and loads over each field by its own `blen` | **constrains:** no new zero helper; `parcel-audience` calls `parcel-nonzero-at` three times, one per field, so M4 and M8 each cut one test |
| the row test, decision 8 (`:254`) | a pair outside the rows answers `pa-unopened` | `medium-pair?` is the module's one row test (`E354`'s §2, `E351`'s Step 1) | agrees: `parcel-audience` calls it first, and spells no row literal |
| the face, design `:269-285` | the types as sketched; the accessors over `(0 f CryptoForm) (0 n I64) (0 h I64)` | loads as written. `hop-view-onward` and the other three take the view at ω; the view holds no quantity-1 field (Q12, Q12b at design `:527-532`) | agrees |
| `parcel-audience`'s arms, decisions 1, 6, 7, 9 | Q1 to Q4b, Q10 (design `:99-117`) | measured over the overlay: the routed walk at `(2048 8)`, `(1024 8)`, `(256 3)` reads links `11` to `17`, `11` to `17`, `11 12` then the payload byte-equal; the decoded idle frame and a pad in slot 0 `pa-idle`; a nonzero key byte, check byte, or delivery tag byte `pa-unopened`; a nonzero tag under a link slot `pa-hop`; a `(7 7)` parcel `pa-unopened` | agrees |
| `enc-onward`, decision 17 (`:263`) | `enc-parcel` of the onward's parcel (Q11) | the onward of `parcel-make` over `[1, 258]`, encoded at its own pair as link and parcel, `enc-onward n h n h`, is 2404 B, 1380 B and 402 B (2400, 1376 and 398 B before SN-16's 4 B field), byte-equal to files written from `E354`'s decision 7 offset table by a separate script (the pair field, slot 0 `02 01`, slot 1 `FF FF`, every other slot zero, the ramp, a zero tag) | agrees |
| the load rows, design `:395-398` | L1 to L5 refused | measured: L1 `load: type mismatch` for the onward and for the key returned as a `Payload`; L2 `(hop-view 0 …)` and `(hop-view 65535 …)` `load: cannot prove refinement`; L3 `load: type mismatch`; L4 `load: non-exhaustive case`; L5 `load: type mismatch`. Each accept twin runs to exit 42 | **constrains:** every L row carries an accept twin, `E354`'s pattern |
| K-A and K-B, design `:401-403` | each loads today, pinned against `N54` | measured: casing the onward open to the payload exits 7 (`7 + 2048` mod 256); a view rebuilt with `next` 77 answers 77 through `hop-view-next` | agrees |
| C1 and C2, design `:399-400` | a census of the declarations | a judge reads the set's module source with `gj-read-path` and parses it with `surface/sexp`'s `read-all` (precedent `prog/gate-dep-seat.chiral:82`, a judge importing it); a probe of that walk reads `HopView`'s arm as four fields naming none of `Payload`, `Parcel`, `ParcelSlot`, `Route`, and `pa-destination` as one field headed `Payload` | **constrains:** the judge imports `surface/sexp`; it imports no `protocol/` and no `typing/` module |
| the design's mutants M1 to M7 (`:404-408`) | each reds its named rows | M1 to M6 measured as named. M7 as sketched, *"an onward over the idle parcel"*, cannot be written over the face: `hop-view-onward` holds `f`, `n` and `h` at quantity 0, and `parcel-idle` takes `(w n) (w h)` and answers at `parcel-crypto-form` alone, so the sketch needs the accessor's signature changed at three seats, a different face | **constrains:** M7 answers an onward rebuilt with the view's check in the tag seat, the shortest wrong onward constructible at those quantities (an encodable one needs a byte-copy loop over the payload); `enc-onward` refuses it `width tag 8`, so V1, V2 and V6 read red. It kills what the design's M7 aimed at, a row that reaches the onward other than through `hop-view-onward`: V1, V2 and V6 each read red. That the walk and V2 see a well-formed wrong frame is M6's to show. V6 compares the two takes with each other, and the frame's equality with the file is V2's, whose `enc` child takes the onward through the same accessor; the design's V6 (`:392-394`) asked both, and the SPEC splits them. This is a mutant's form, and the face is unchanged |
| the design's gate (`:376-408`) | V1 to V6 and L1 to L5 carry their mutants | the key and check accessors are read by no row; V4's tag test, V5's row test, `hop-view-next`, L2's refinement and C1, C2 have no mutant; L3 and L5 rest on the kernel | **constrains:** V7 reads both accessors; M8 (tag test cut), M9 (row test cut), M10 (key accessor answers the check), M11 (`hop-view-next` answers 1), M12 (`next`'s refinement dropped, with `hop-view-next`'s), MC1 (a payload field added to `HopView`), MC2 (`pa-destination` holding the `Parcel`) and KC1 (`E351`'s kernel mutant at `lib/typing/kernel.chiral:860`) join. A literal `65534` as M11's answer failed `load: cannot prove refinement`, as did `nx + 1` behind both guards; `(the (refine I64 (>= 1) (<= 65534)) 1)` loads. The SPEC audit added M13 (the key and onward accessors answering a `Payload`), the run mutant L1's two refused files owe (`records/author-calls.md:549`), and KN1, a kernel mutant cutting the exhaustiveness test at `lib/typing/kernel.chiral:1755`, which no gate in `tools/` or `prog/` mutates (`all-covered?` occurs in neither), for L4 |
| `E341`'s census (Phase 138) | every data takes `CryptoForm` first; one `insecure` per module | the three data take `(f CryptoForm)` first; Step 1 adds no `insecure` | agrees. Fixtures and judge spell no `insecure` |
| `E342`'s name check (Phase 139; rules at `docs/arcs/parts/shrednet-SN41.md:269-270`) | the seventeen candidate names free (design `:84`, re-checked for `hop-view-onward`) | re-grepped at `21a9dcb4` with `git grep -w` over `.chiral`, `.prog`, `.port` and `.sh`: no site of the face names nor of `parcel-peel` and `parcel-peel-fill`. Components `onward`, `parcel`, `hop`, `view`, `next`, `key`, `check`, `audience`, `pa`, `idle`, `unopened`, `destination`, `enc`, `peel`, `fill`: none a component word, no name a bare word. `peel` is the reach model's per-hop step (design §2 row at `:66`). `onward-make` and `onward-make-fill`, added by revisit SN-08, re-grepped at `c33b7022`: no site; components `onward`, `make`, `fill`, none a component word. The subject set gains nineteen names and the check pins no count | agrees. The build runs Phase 139 once beside Phase 153 |
| the fixture and judge prefixes, `tools/test/arity.sh:39-44` | none named | no site of a `pav-` or `gpa-` name; `pa-` is used by `prog/paren-audit.prog`, outside the subject root | **constrains:** fixtures `pav-`, judge `gpa-` |
| the fixture language | none named | a case arm binding a variable as a catch-all is refused (`load: unknown name`); `put` answers `Unit` (`lib/ports/stdio.port:11`) | **constrains:** fixtures bind a scrutinee by `let` and use `_`; a printing helper cases `put`'s `unit` |
| the shape census (`tools/test/shape-census.sh:94-107`) | none | its `WANT_LIVE` pins move with any def added to `lib/`, but no `run_phase` line in `tools/test/run-tests.sh` runs it | agrees: nothing to re-pin in the suite |
| the bounds census, `records/bounds-census.md:3-6` | none | every `str-sub` and `bslice` carries a verdict | **constrains:** Step 1, fixtures and judge add none |
| the registration witness, `prog/gate-registration.chiral:31-38` | none | every judge named by a `judge_build` call or one `JUDGE=` assignment | **constrains:** one `JUDGE=` line |
| the compiler closure | a leaf (design `:409-415`) | nothing the compiler imports reaches `protocol/shrednet/` | agrees: no generation is owed (`docs/definitions/working-discipline.md:23`, `:72`) |
| `tools/test/run-tests.sh` | one phase line | the working copy carries another lane's uncommitted hunks; the dispatch line at HEAD after `E350` is `run_phase 147` | **constrains:** the patch is cut against the index's copy, `E354`'s Step 6 (`:618-628`) |
| the phase number | none | claims re-grepped by the SPEC audit at `50fdc38f`, committed and working tree: 150 `E209`, 151 `E351`, 152 `E354`, 153 `E355` (committed in `2395fd19`, `docs/elements/specs/E355-parcel-budget-check-every-parcel-SPEC.md:18`, `:323`), 155 `E213` (`docs/elements/specs/E213-gate-witness-SPEC.md:28`). `Phase 154` and `run_phase 154` occur nowhere under `docs/`, `records/`, `tools/`, `.planning/`, `lib/` or `prog/` | **constrains:** Phase 154, re-grepped at Step 0 |
| `onward-make`, revisit SN-08 (design decision 17 at `:263`, the face's line in its second ⚑; `E357`'s SPEC §2 row F and probe Q2, `docs/elements/specs/E357-connection-type-over-hop-table-SPEC.md:80`, `:71`) | an onward re-made at a pair its caller names: the two pairs tested equal, the header copied and the body re-made at the target, `none` otherwise | `buf-new` takes `g` refined, so `onward-make` guards `(<i g 0)` and `(<i g 576460752303423488)` after the pair test; the copy reads at `h` and writes at `g`, so its loop guards `i < 0`, `i < h` and `i < g`; `payload-make` (`E351`'s Step 1) is the one way to a `Payload` at `(m g)` and `payload-bytes` the one reader at `(n h)`; `Maybe` is the prelude's (`lib/prelude/prelude.chiral:23-25`). Measured over the overlay (design Q13): the walk's first onward at each row re-made at its own pair encodes equal to the source's frame and answers `none` at the other two; a def generic in `(w n) (w h)` re-makes a view's onward at `(2048 8)` into a `(List (OnwardParcel parcel-crypto-form 2048 8))`, queued at `(2048 8)` with the source's frame and refused at the other two rows; open-built onwards at `(2048 3)`, and at `(1024 8)` holding 2048 B, re-made at `(2048 8)`, answer `none`. The same def with the run-time test and no re-make: `load: type mismatch` (design Q13b, `E357`'s Q2). Every walk and open-built onward holds a zero tag, so those lines read the tag seat at nothing; the SPEC re-audit added an open-built `(2048 8)` onward whose tag ends `00 01 00`, re-made at its own pair, both encodings refused at the same tag offset, `form 2402 form 2402` (2398 before SN-16's 4 B field, revisit SN-18), and with the tag replaced by zeros of its width (M17) `form 2402 encodes`. Under M7 every V8 line taken through the view and not reading `none` reads `some`, the source refused before the re-made frame is read, and the one forward line not `refused`, `(2048 8)`'s, `source enc-refused` (re-measured by the SPEC re-audit of 2026-11-22, §9); under M13 the V8 source refuses `load: type mismatch`; M1 to M5, M8 to M12 and MC1 leave every V8 line as the base, and M6 moves the tag line alone, to `encodes encodes`, measured one by one by the re-audit; `rows.chiral` as a whole refuses under M13 and MC2 (§4), measured by the re-audit over a file holding the V8 lines and V1's destination read | **constrains:** one more helper, `onward-make-fill`; the V8 lines in `rows.chiral`; mutants M14 and M15, one per half of the pair test, each killed only by an open-built onward, since a row-honest onward at another row fails `payload-make`'s length test too; M16 for the copy; M17 and the tag line for the tag kept; V8 joins M6's, M7's, M13's and MC2's red sets |

- **Constraints carried into §3:** the order `E342`, `E341`, `E351`, `E354`,
  E358, `E357`; `E354`'s eighteen needles counted at Step 0 and at the land;
  `parcel-peel` taking its re-pad slot; `parcel-nonzero-at` per field;
  `medium-pair?` first; the `h` guards; M7's form; V7, M8 to M12, MC1, MC2,
  KC1, and M13 and KN1 from the audit; accept twins; the `surface/sexp`
  import; `pav-` and `gpa-`; `let` scrutinees; the `JUDGE=` line; the
  index-cut phase commit; Phase 154; `onward-make` and its fill, V8, M14 to
  M17.
- **Refusals:** none. Every target admits Shape A.

**Prior art.** The design's rows stand: a hop determines only its next hop
(FD-117, `HORNET15:136-138`), and per-hop state is the hop's own
transformation (FD-53, `SPHINXOAK09:89-94`, `:164-169`). This SPEC's fork,
an onward frame checked byte for byte against files written from the offset
table by a script separate from the codec, with one mutant per refusal site,
is `E354`'s known-answer method (FD-54's KAT inventory,
`records/findings.md:1409`, `:1445`) and FD-73's one-negative-fixture-per-premise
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
  of `E354`'s eighteen needles (its §4 and §7, `:659-668`, `:942-948`) in the committed module: each
  sits on one line. Where `run_phase 153` is present, count `E355`'s module
  needles (its §4 rows editing `parcel.chiral`, eight at `:1513-1521`) the
  same way. Re-run §2's name grep (no site of the fifteen
  face names, `parcel-peel`, `parcel-peel-fill`, `onward-make` or `onward-make-fill`, nor of a `pav-` or `gpa-`
  name); confirm `tools/test/samples/e358/`,
  `prog/gate-parcel-audience.chiral` and `tools/test/parcel-audience.sh`
  absent; re-grep `Phase 154` and `run_phase 154`. Any miss or hit stops the
  run and returns to the session.
- **Size:** none.

### Step 1: the face

- **Target:** `lib/protocol/shrednet/parcel.chiral`, appended below `E354`'s
  closing anchor comment, which stays as it is.
- **Change:** this text, measured in §2 and §8. It spells none of `E354`'s eighteen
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
  
  (def enc-onward (-> (w m I64) (w g I64) (w n I64) (w h I64) (OnwardParcel parcel-crypto-form n h) (ParcelEncoded parcel-crypto-form))
    (lam (m g n h o) (case o ((onward-parcel p) (enc-parcel m g n h p)))))
  ```

  **Land check:** count `E354`'s eighteen needles over the module with this
  text and the re-make's below appended (each on one line), and `E355`'s module needles where
  `run_phase 153` is present, then run Phase 152, and Phase 153 where present: each stays
  green with every red set unchanged, since no `E354` or `E355` row reads a
  name this step adds. Before and after: `chirality_blob_file lib:prog prog/compiler.prog`
  carries no `end-module "protocol/shrednet/parcel"`.
- **Size:** S, 82 lines, then 36.
- **Then the re-make,** revisit SN-08, appended below `enc-onward` in the same commit, measured in §2 (its row after the phase number). It spells no needle of `E354`'s, `E355`'s or §4's M1 to M13, MC1 and MC2, and no `insecure`, `bslice` or `str-sub`.

  ```
  ; onward-make re-makes an onward at its own row named as literals, an outbox
  ; arm's, from one held at a pair read at run time, never at a link's pair. The
  ; pair is erased, so it is tested: the two pairs equal, then the header copied
  ; slot for slot into a fresh array at the target's h and the body re-made by
  ; payload-make at the target pair, the tag kept. Any other pair, or a body
  ; payload-make refuses, answers none.

  (declare onward-make-fill (=> (row (st s)) (0 s Region) (w h I64) (w g I64) (Buf s (ParcelSlot parcel-crypto-form) g) (Arr (ParcelSlot parcel-crypto-form) h) I64 Unit))
  (def onward-make-fill
    (lam (s h g ob hs i)
      (case (<i i 0)
        (true unit)
        (false (case (<i i h)
          (false unit)
          (true (case (<i i g)
            (false unit)
            (true (case (buf-put s (ParcelSlot parcel-crypto-form) g ob i (arr-get (ParcelSlot parcel-crypto-form) h hs i))
              ((unit) (onward-make-fill s h g ob hs (+ i 1))))))))))))

  (def onward-make (-> (w n I64) (w h I64) (w m I64) (w g I64) (OnwardParcel parcel-crypto-form n h) (Maybe (OnwardParcel parcel-crypto-form m g)))
    (lam (n h m g o) (case (and (=i n m) (=i h g))
        (false none)
        (true (case (<i g 0)
          (true none)
          (false (case (<i g 576460752303423488)
            (false none)
            (true (case o
              ((onward-parcel q) (case q
                ((parcel hs pb pt)
                  (case (payload-make parcel-crypto-form m g (payload-bytes parcel-crypto-form n h pb))
                    ((payload-made pl)
                      (some (onward-parcel (parcel (seal-arr (ParcelSlot parcel-crypto-form) g (row) (lam (s u)
                        (let (ob (buf-new s (ParcelSlot parcel-crypto-form) g parcel-slot-zero))
                          (case (onward-make-fill s h g ob hs 0) ((unit) ob))))) pl pt))))
                    ((payload-wrong-length len) none)
                    (payload-no-medium none))))))))))))))
  ```

### Step 2: the golden files

- **Target:** `tools/test/samples/e358/`, three binary files, written from
  `E354`'s decision 7 offset table (`docs/arcs/parts/shrednet-SN10.md:247`)
  and never by the codec.
- **Change:** for each row `(n h)`, `L = 4 + 42 h + n + 16`,
  `onward-<n>-<h>.bin`: the pair field, `n` then `h` as 2 B little-endian words; slot 0 `02 01`, slot 1 `FF FF`, each followed by 40
  zero bytes; every further slot 42 zero bytes; payload byte `i` equal to
  `i mod 251` for `i` from 0 to `n - 1`; then 16 zero bytes. That is
  `E354`'s `routed-<n>-<h>.bin`, the frame at `(m g) = (n h)` with no padding, with its header moved down one slot and a
  zero slot at the end. Written by any script outside `lib/` and `prog/`; the
  recipe is not committed, the files are, and each must match:

  | file | bytes | sha256 |
  |---|---|---|
  | `onward-2048-8.bin` | 2404 | `35b585c588ea23741da4ffe8ba9e3066ee5cfd8aed947722513ffc2e7a5f3863` |
  | `onward-1024-8.bin` | 1380 | `028704343fb8512ce3c7d61eb1e251aef67fc40e0ecb69ac15cb0faeef18d11a` |
  | `onward-256-3.bin` | 402 | `566c8b4fd08732769b0e928db01b05b4ca8e6ed700b7ecdfe46b5c979d4f174e` |

  Revisit SN-18 wrote them in its scratchpad and the probe's three onward
  encodings, `enc-onward n h n h`, matched all 4,186 bytes (§8).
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
    `hop-view-onward`, writes `enc-onward n h n h`'s bytes through `write-fd 1` and
    answers 0; any other arm writes nothing and answers 1. The front end
    appends one `(def compile-main (=> I64 I64) (lam (x) (pav-onward <n> <h>)))`
    per golden.
  - `rows.chiral`, its own `compile-main`; imports `ports/ports`,
    `memory/buf`, `prelude/list` and `evidence/ddc` (for `bytes=?`). Prints
    one line per row below, then `end`, exit 0, asserting nothing. Arms
    render as `idle`, `unopened`, `hop`, `destination`; encode refusals as
    `enc no-medium`, `enc wide`, `enc width <len>`, `enc form <at>`.
    - `v1 <n> <h> <next> … dest same` (or `dest differs`, `idle`,
      `unopened`, `dec-refused`, `enc …`, `overrun` past `h + 1` steps) for
      each row: `pav-routed n h (pav-links 0 (- h 1))` walked by
      `parcel-audience`; at `pa-hop` the line takes `hop-view-next`, then
      `hop-view-onward`, `enc-onward` and `dec-parcel` at the pair as link and parcel, `n h n h`; at
      `pa-destination` `payload-bytes` compared with `pav-ramp n`.
    - `v3 idle <arm>`: `dec-parcel 2048 8 2048 8` of `parcel-idle`'s encoding by
      `enc-parcel 2048 8 2048 8`, read. `v3 pad <arm>`: a `(2048 8)` parcel built by the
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
      taken again and `next` read again; both encoded by `enc-onward n h n h`, compared by
      `bytes=?`.
    - `v7 key <len> check <len>`: `hop-view-key` and `hop-view-check` of the
      `(256 3)` walk's first view, by `blen`.
    - `v8 <n> <h> at <m> <g> <res>` for each row and each of the three row
      pairs: the walk's parcel over `[1, 258]` read by `parcel-audience`,
      its onward by `hop-view-onward`, re-made by `onward-make` at `(m g)`;
      `<res>` is `none`, or the re-made onward's `enc-onward` frame against
      the source's, each at its own pair as link and parcel, `same` or `differs` (`some` where the source does not
      encode, tested first, `some enc-refused` where the re-made one does not).
      `v8 forward <n> <h> <res>` for each row: `pav-forward`, a def generic
      in `(w n) (w h)` taking the view, re-makes its onward at `(2048 8)`
      and puts it in a `(List (OnwardParcel parcel-crypto-form 2048 8))`,
      the shape of `E357`'s forward at its `(2048 8)` row, applied to every row's view; `<res>` is `refused`, or the listed onward's frame
      against the source's, `queued same` or `queued differs`
      (`source enc-refused` where the source does not encode).
      `v8 open 2048 3 at 2048 8 <res>` and `v8 open 1024 8 at 2048 8 <res>`:
      onwards built by the open constructors, `parcel-zero-slots` at 3 and 8
      and `payload` over 2048 ramp bytes, re-made at `(2048 8)`.
      `v8 tag 2048 8 at 2048 8 <src> <made>`: an onward built the same way at
      `(2048 8)` with the tag `(bcat (parcel-zeros 14) (pack-u16 1))`,
      re-made by `onward-make` at its own pair; `<src>` and `<made>` render
      `enc-onward` of the source and of the re-made one as `encodes`,
      `no-medium`, `wide`, `width <len>` or `form <at>` (`none` where the re-make
      answers `none`).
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
- **Size:** M, about 380 lines over sixteen files.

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
  `mut <M> <dir>` for M1 to M17, MC1, MC2, a set holding `enc-<n>.blob` for
  the three rows, `rows.blob`, the fourteen load and known-accept blobs, and
  `parcel.chiral`, the module text it was resolved over; `kc1 <compiler>`;
  `kn1 <compiler>`; `mode full`. Each blob compiles as a child,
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
  - **V8** the fifteen `v8` lines read `v8 2048 8 at 2048 8 same`,
    `v8 2048 8 at 1024 8 none`, `v8 2048 8 at 256 3 none`,
    `v8 forward 2048 8 queued same`, `v8 1024 8 at 2048 8 none`,
    `v8 1024 8 at 1024 8 same`, `v8 1024 8 at 256 3 none`,
    `v8 forward 1024 8 refused`, `v8 256 3 at 2048 8 none`,
    `v8 256 3 at 1024 8 none`, `v8 256 3 at 256 3 same`,
    `v8 forward 256 3 refused`, `v8 open 2048 3 at 2048 8 none`,
    `v8 open 1024 8 at 2048 8 none`, `v8 tag 2048 8 at 2048 8 form 2402 form 2402`,
    in that order after the `v7` line.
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
  row functions, its whole red set compared with §4's table. KC1 and KN1
  each compile the base set's twelve L files with their compiler, and each
  red set is compared the same way. The judge prints one line per row and per mutant
  and exits 0 only when every row is ok and every red set matches.
- **Size:** L, about 350 lines.

### Step 5: the front end

- **Target:** `tools/test/parcel-audience.sh`, new.
- **Change:** `E354`'s `tools/test/parcel.sh` (its Step 5, `:587-616`): it
  judges nothing. `CC` from `CHIRALITY_COMPILE`, else `bin/chirality-bin`;
  `judge.sh` sourced; `JUDGE="$REPO/prog/gate-parcel-audience.chiral"` on one
  line; `MOD=protocol/shrednet/parcel.chiral`. A `set_of LIB DIR` helper
  resolves `enc.chiral` once with `chirality_blob_file "<lib>:$REPO/prog"`,
  writes three copies with their appended `compile-main`, resolves
  `rows.chiral` and the fourteen load and known-accept fixtures, and copies the
  module source it resolved over. The base set resolves over `$REPO/lib`. A
  `mutant LABEL NEEDLE REPL [NEEDLE REPL …]` helper copies `lib/` to a
  scratch directory (refusing a symlink), applies each pair to `$MOD` with
  `route.sh`'s `edit` (refused unless the needle matches once and the file
  changed; a refused edit hands in the base source, which the judge reads
  red), and resolves its set. §4's nineteen module mutants are its calls. KC1
  and KN1 are built as `tools/test/refine-empty.sh:79-93` builds its
  compilers, one at a time, each edit applied to its own scratch
  `lib/typing/kernel.chiral` with the same `edit`; a failed build hands the
  judge `kc1 none` or `kn1 none`, which reads that mutant red as unbuilt. The `gold` lines name the three files under
  `tools/test/samples/e358/`. The judge is built with
  `judge_build "$JUDGE" gate-parcel-audience-main` and run last, its lines on
  stdin under `ulimit -s unlimited`. No `timeout` and no stderr file: every
  deadline is the judge's (`records/author-calls.md:546`, `:547`).
- **Size:** M, about 150 lines.

### Step 6: the phase line

- **Target:** `tools/test/run-tests.sh`.
- **Change:** `run_phase 154 "the audience views: one reader of slot 0, a hop's view with no payload field (E358)" parcel-audience.sh`
  after `E355`'s `run_phase 153` where it has landed, else after `E354`'s
  `run_phase 152`, found by name, so the dispatch reads in phase order. The patch is cut against the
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
> `bin/chirality-bin`; Phases 152 and 154 are run on the binary HEAD carries
> before the commit. KC1's and KN1's compilers are built inside the phase in
> their scratch directories and replace nothing. The stage changes `lib/`, `prog/` and
> `tools/` and runs the suite, so it runs as the one gate stage live
> (`docs/decisions/decision-dispatch-cadence.md:56-60`).

## 4. Conformance gate

- **Baseline:** no view type exists and no phase reads one; Phase 154 is
  absent.
- **Expected:** Phase 154 prints every row ok on the base set and each
  mutant's red set as pinned. Each needle below occurs once in the module
  with Step 1 appended, `E354`'s text included (checked by script). The
  "measured" column is what this run's probe fixtures printed under each
  mutant; the judge's row grouping is §3 Step 4's, and the implementation's
  first run of Phase 154 pins any difference or returns it to the session.

  | mutant | edit to `lib/protocol/shrednet/parcel.chiral` (needle → replacement) | breaks | measured | red set |
  |---|---|---|---|---|
  | M1 | `(arr-get (ParcelSlot parcel-crypto-form) h sl j)` → `(arr-get (ParcelSlot parcel-crypto-form) h sl i)` | the peel's shift | every walk reads `11` until `overrun`; the three onward frames differ | V1, V2 |
  | M2 | `(parcel-peel h parcel-slot-zero sl)` → `(parcel-peel h (arr-get (ParcelSlot parcel-crypto-form) h sl i) sl)` | the re-pad slot carries the hop's own slot | the three onward frames differ in their last slot; the walks reach the destination before reading it | V2 |
  | M3 | `((slot-next v) (pa-hop (hop-view v key check (onward-parcel (parcel (parcel-peel h parcel-slot-zero sl) body tag)))))` → `((slot-next v) (case (<i (parcel-nonzero-at tag 0 (blen tag)) 0) (false pa-unopened) (true (pa-hop (hop-view v key check (onward-parcel (parcel (parcel-peel h parcel-slot-zero sl) body tag)))))))` | the tag tested at a hop | `v4b hop-tag unopened` | V4b |
  | M4 | `(let (zk (parcel-nonzero-at key 0 (blen key)))` → `(let (zk -1)`; `(let (zc (parcel-nonzero-at check 0 (blen check)))` → `(let (zc -1)` | slot 0's zero tests | `v4 key hop`, `v4 check hop` | V4 key, V4 check |
  | M5 | `(slot-idle pa-idle)` → `(slot-idle pa-unopened)` | idle answered unopened | `v3 idle unopened`, `v3 pad unopened` | V3 |
  | M6 | `((onward-parcel p) (enc-parcel m g n h p))` → `((onward-parcel p) (case (parcel-idle n h) ((parcel-made q) (enc-parcel m g n h q)) (_ parcel-enc-no-medium)))` | `enc-onward` encodes the idle parcel | each walk `11 idle`; the onward frames differ; `v8 tag … encodes encodes` | V1, V2, V8 |
  | M7 | `((hop-view nx ky ck on) on)` → `((hop-view nx ky ck on) (case on ((onward-parcel q) (case q ((parcel sl b t) (onward-parcel (parcel sl b ck)))))))` | `hop-view-onward` answers another onward | each walk `11 enc width 8`; the `enc` children answer 1; `v6 enc width 8`; V8's three equal-pair lines `some`, `v8 forward 2048 8 source enc-refused` | V1, V2, V6, V8 |
  | M8 | `(slot-deliver (case (<i (parcel-nonzero-at tag 0 (blen tag)) 0)` → `(slot-deliver (case true` | the tag test at delivery | `v4 tag destination` | V4 tag |
  | M9 | `(lam (n h p) (case (medium-pair? n h)` → `(lam (n h p) (case true` | the row test | `v5 7-7 hop` | V5 |
  | M10 | `((hop-view nx ky ck on) ky)` → `((hop-view nx ky ck on) ck)` | the key accessor | `v7 key 8 check 8` | V7 |
  | M11 | `((hop-view nx ky ck on) nx)` → `((hop-view nx ky ck on) (the (refine I64 (>= 1) (<= 65534)) 1))` | the next accessor | walks read `1 1 …`; `v6 … next 1`; `l2a` exits 45, `l3a` 38, `kb` 1 | V1, V6, L2, L3, K-B |
  | M12 | `(hop-view (next (refine I64 (>= 1) (<= 65534)))` → `(hop-view (next I64)`; `(def hop-view-next (-> (0 f CryptoForm) (0 n I64) (0 h I64) (HopView f n h) (refine I64 (>= 1) (<= 65534)))` → `(def hop-view-next (-> (0 f CryptoForm) (0 n I64) (0 h I64) (HopView f n h) I64)` | the link id's range in the view | `l2r` and `l2s` compile and exit 44 and 43 | L2 |
  | M13 | `(def hop-view-onward (-> (0 f CryptoForm) (0 n I64) (0 h I64) (HopView f n h) (OnwardParcel f n h))` → `(def hop-view-onward (-> (0 f CryptoForm) (0 n I64) (0 h I64) (HopView f n h) (Payload f n h))`; `((hop-view nx ky ck on) on)` → `((hop-view nx ky ck on) (case on ((onward-parcel q) (case q ((parcel sl b t) b)))))`; `(def hop-view-key (-> (0 f CryptoForm) (0 n I64) (0 h I64) (HopView f n h) Bytes)` → `(def hop-view-key (-> (0 f CryptoForm) (0 n I64) (0 h I64) (HopView f n h) (Payload f n h))`; `((hop-view nx ky ck on) ky)` → `((hop-view nx ky ck on) (payload ky))` | the view's accessors hand out the payload | `l1r` and `l1s` compile and exit 42; `rows.chiral`, the three `enc` children, `l1a`, `l2a`, `l3a` and `kb` refuse `load: type mismatch`, `ka` `load: branch names a non-constructor`; L4, L5, C1, C2 hold | V1, V2, V3, V4, V4b, V5, V6, V7, V8, L1, L2, L3, K-A, K-B |
  | MC1 | `(check Bytes) (onward (OnwardParcel f n h))))` → `(check Bytes) (onward (OnwardParcel f n h)) (carry (Payload f n h))))`; `(onward-parcel (parcel (parcel-peel h parcel-slot-zero sl) body tag)))` → `(onward-parcel (parcel (parcel-peel h parcel-slot-zero sl) body tag)) body)`; and each accessor's arm `((hop-view nx ky ck on) <x>)` → `((hop-view nx ky ck on cy) <x>)` for `<x>` `nx`, `ky`, `ck`, `on` | a field naming the payload added to the view | the census reads `c1 names`; every V row holds; the fixtures building a view refuse `load: hop-view wrong number of arguments (expected 5, actual 4)` | C1, L2, L3, K-B |
  | MC2 | `(pa-destination (body (Payload f n h))))` → `(pa-destination (body (Parcel f n h))))`; `(true (pa-destination body))` → `(true (pa-destination p))` | the destination handed the header | the census reads `c2 one Parcel`; `rows.chiral` refuses `load: type mismatch`; `l5a` refuses; V2 holds | C2, V1, V3, V4, V4b, V5, V6, V7, V8, L5 |
  | M14 | `(lam (n h m g o) (case (and (=i n m) (=i h g))` → `(lam (n h m g o) (case (=i n m)` | the re-make's `h` test | `v8 open 2048 3 at 2048 8 some`: the three source slots copied, the rest the pad | V8 |
  | M15 | `(lam (n h m g o) (case (and (=i n m) (=i h g))` → `(lam (n h m g o) (case (=i h g)` | the re-make's `n` test | `v8 open 1024 8 at 2048 8 some` | V8 |
  | M16 | `(case (onward-make-fill s h g ob hs 0) ((unit) ob))` → `(case (onward-make-fill s h g ob hs 1) ((unit) ob))` | the re-make's header copy | slot 0 left the pad: the three equal-pair lines `differs`, `v8 forward 2048 8 queued differs` | V8 |
  | M17 | `ob))))) pl pt))))` → `ob))))) pl (parcel-zeros (blen pt))))))` | the re-make's tag kept | `v8 tag 2048 8 at 2048 8 form 2402 encodes`: the tag zeroed at its width, the re-made onward encodes where its source is refused | V8 |
  | KC1 | `lib/typing/kernel.chiral:860`, `((v-lit-i n)    (case b ((v-lit-i m) (=i n m)) (_ false)))` → `((v-lit-i n)    (case b ((v-lit-i m) true) (_ false)))`, `E351`'s KC1 (`docs/elements/specs/E351-parcel-size-h-per-medium-SPEC.md:343`), compiler built in-phase | two `I64` literals convert | `l3r` and `l5r` compile and exit 42; the other ten L files read as the base, L1, L2 and L4 refused and every twin 42 (all twelve run by the audit) | L3, L5 |
  | KN1 | `lib/typing/kernel.chiral:1755`, `(none (case (all-covered? decl covered)` → `(none (case true`, compiler built in-phase | a case omitting a constructor loads | `l4r` compiles and exits 42 (`pav-routed 2048 8 nil` reads `pa-destination`); the other eleven L files read as the base, `ka` 7 and `kb` 77. The build, from HEAD's `lib/` with the one edit: 692 MB peak, differing from `bin/chirality-bin` at byte 3,047 | L4 |

  Base readings on the probe: the V lines of §3 Step 4 exactly; the three
  onward frames byte-equal to the files; L1 to L5 as §2; `ka` 7, `kb` 77;
  `c1 clean 4`, `c2 one Payload`; the V8 lines as Step 4's, and M14 to M16
  and the V8 reading under every other module mutant, measured by revisit
  SN-08 on `8f612321` over the overlay with the re-make appended (§2's row
  after the phase number). M1 to M11, MC1 and MC2 were measured over
  the overlay before `E354`'s audit re-worded its anchor comment and the
  base rows re-run after it; the code is the same text. The SPEC audit
  re-ran on `8f612321` under `tools/contain/contain.sh`: the base L, K-A and
  K-B readings, M7's whole set, KC1 over all twelve L files, and M13 and KN1
  for the first time. The SPEC re-audit of revisit SN-08's additions re-ran
  the V8 lines on `8f612321` under `tools/contain/contain.sh` (peak 40 MB),
  over a fresh overlay of HEAD `2d7fa478`'s `lib/` with `E341`'s, `E351`'s
  and `E354`'s module texts and both Step 1 blocks extracted from the SPECs:
  the base, M14 to M16 as pinned, M17 and the tag line for the first time,
  and every other module mutant one by one. Revisit SN-18 re-ran V1, V2, V3's idle line, V6, V8 and every module mutant over SN-16's module (§8).

- **The position, each class held by a row.** The design's sweep (Shard 6
  and its own class, `docs/arcs/parts/shrednet-SN12.md:343-351`), each class
  with the row that holds it here and the mutant that reds that row:

  | class (CWE) | row | mutant |
  |---|---|---|
  | an index not validated before use (129) | V1, V2: the peel reads every slot through the two-guard form; `arr-get`'s refinement is `E259`'s, witnessed by Phase 61. V8: `onward-make-fill` reads at `h` and writes at `g` behind both bounds | M1, M2, M16 |
  | a range checked at one end (839) | L2: `next` refined at both ends | M12, M11 |
  | an index read under speculation (1342) | limit: no row; the indices are 0 to `h - 1` for every parcel and no secret | none |
  | a secret index used as an address (208) | limit: no row; no index depends on content, and the slot-0 id's lookup is `shrednet/SN19`'s | none |
  | offset arithmetic wrapping (190, 680) | V1 at each row: the one sum `i + 1` runs behind the row test and the four guards | M1 |
  | a hop's code reading what its audience may not (200) | C1, L1, V4b; K-A and K-B pin the `N54` limit as known-accept; the onward's bytes by `enc-onward` and `dec-parcel` are the row's accepted limit (decision 17) | MC1, M13, M3 |
  | one allocation per forwarded parcel, never freed (400) | limit: no row; the peel's array and, per forward, `onward-make`'s second; reclaiming is `E82`'s, and the rate is `E357`'s read budget | none |

  Four classes are held by a row with a run mutant. Three are limits the
  design named and stay their owners'.

- **Named phase:** Phase 154, `tools/test/parcel-audience.sh`, judge
  `prog/gate-parcel-audience.chiral`.
- **Mutant:** M1 to M17, MC1, MC2, KC1 and KN1 above, each run by the
  phase on every run. Every row is red under at least one, and every
  refused file of an L row compiles under at least one: V1 under M1, M6,
  M7, M11, M13; V2 under M1, M2, M6, M7, M13; V3 under M5; V4 under M4 and
  M8; V4b under M3; V5 under M9; V6 under M7 and M11; V7 under M10; V8 under M14, M15, M16, M17, M6, M7, M13 and MC2; L1
  (`l1r`, `l1s`) under M13; L2 (`l2r`, `l2s`) under M12; L3 (`l3r`) and
  L5 (`l5r`) under KC1; L4 (`l4r`) under KN1, the kernel's
  `jg-nonexhaustive` (`lib/typing/kernel.chiral:1756`) cut at its test;
  C1 under MC1; C2 under MC2; K-A under M13; K-B under M11, M13 and MC1.
  K-A is a pin on a limit: the day `N54` lands it reads red by design, and
  M13 shows meanwhile that it reads the onward through `hop-view-onward`.
- **Build state:** no generation and no promotion.
  `chirality_blob_file lib:prog prog/compiler.prog` carries no
  `end-module "protocol/shrednet/parcel"` before and after Step 1, and the
  build leaves `bin/chirality-bin` unchanged (`git status --short bin/`
  empty at the commit).
- **Done when:** `tools/test/run-tests.sh` prints Phase 154 green with every
  row ok and the twenty-one mutants each at its pinned red set, Phase 152 green
  with its red sets unchanged and `E354`'s eighteen needles each once in the
  module, Phase 153 green with its red sets unchanged where `E355` has
  landed, Phases 139 and 138 green over the module, the three golden files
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
     V8 and mutants M1 to M7 and M14 to M16; this SPEC adds `parcel-peel`,
     `parcel-peel-fill` and `onward-make-fill`, V7, V8's tag line, M8 to M13, M17, MC1, MC2, KC1 and KN1, and M7's form differs (§2). The
     implement run restates the row's state and text as, verbatim with its
     commit and counts filled: *"built | the audience views: ParcelAudience,
     HopView, OnwardParcel, parcel-audience, parcel-peel, parcel-peel-fill,
     hop-view-next, hop-view-key, hop-view-check, hop-view-onward,
     enc-onward, onward-make, onward-make-fill in lib/protocol/shrednet/parcel.chiral; three golden onward
     frames in tools/test/samples/e358/; the judge
     prog/gate-parcel-audience.chiral and front end
     tools/test/parcel-audience.sh: rows V1 to V8, L1 to L5, C1, C2, the N54
     rows K-A and K-B known-accept; run mutants M1 to M17, MC1, MC2 and
     kernel mutants KC1 and KN1; built <date> at `<commit>`, Phase 154
     <ok>/<fail>"*, the dependency and lane cells unchanged.
  2. What `parcel-audience` does not test, each reachable only through the
     open constructors and measured by the SPEC audit on `8f612321`: a slot 0
     whose key or check has the wrong width reaches the view (a 3 B key and
     an empty check read `pa-hop`, key 3, check 0); a delivery parcel whose
     body is not `n` bytes reaches `pa-destination` with that body (an 8 B
     body at `(2048 8)`, design Q8d); and a delivery tag of the wrong width is
     tested for zero bytes only (a 3 B zero tag reads `pa-destination`).
     `dec-parcel` makes none of them, and `enc-onward` re-checks every field
     the onward keeps, so none leaves a hop on the wire. They are decision
     10's limit, `E351`'s open `payload` and `E354`'s open `parcel`, closed by
     `N54`; `SN19`, which keys its cache over the view's key and check, and
     `SN17`, which decodes the destination's payload, should know them. `N54`
     keeps constructors and leaves defs exported, so `parcel-peel` and
     `parcel-peel-fill` stay importable after it; each answers or fills an
     `Arr`, and only the kept `parcel` constructor makes a `Parcel` of one.
     `onward-make` tests the pair and the body's length and none of these
     widths, so a wrong-width slot or tag the source holds passes to the
     re-made onward, and `enc-onward` refuses it as before; `onward-make-fill`
     stays importable after `N54` and fills a `Buf` alone.
  3. K-A and K-B, and the fixtures V3 pad, V4, V4b, V5, V8's three open-built lines, L2, L3 and L5,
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

## 6. SPEC audit, 2026-11-19

**PASS** at `50fdc38f` after FIX. No author-tier FLAG. Probes ran on the
promoted `bin/chirality-bin` `8f612321` under `tools/contain/contain.sh` at
the 3072 MB cap, over the SPEC run's overlay, which holds `E354`'s audited
Step 1 text and this Step 1 byte for byte (diffed); sources sit in the
audit's scratchpad, outside the tree.

- **Citation truth.** The code, doc and design lines of §2 to §5 were read
  in place. FIX: Phase 153 is `E355`'s, committed in `2395fd19` before this
  SPEC's draft; E358 takes 154, free at `50fdc38f` in every tree and in the
  untracked `E356` and `E359` drafts (§1, §2, Steps 0 and 6, §4). FIX: the
  candidate names are design `:84`, not `:96`; FD-54's KAT table is `:1445`.
- **Code-forces honesty.** Every addition beyond the design is forced or
  owed. `parcel-peel` and `parcel-peel-fill` are what `buf-new`'s refined
  length and the guarded `arr-get` force, and the pad argument is
  `SN31`'s seat and M2's target. V7 gives the key and check accessors a
  reader, M8 to M12 give V4's tag test, V5, V7, `hop-view-next` and L2 a
  mutant each, MC1 and MC2 give C1 and C2 theirs, and KC1 gives L3 and L5
  theirs. FIX: M7's form does kill what the design's M7 aimed at, a row
  reaching the onward other than through `hop-view-onward` (measured: V1, V2
  and V6 red, nothing else moves), but it is not the one wrong onward
  constructible, and the design's sketch is writable only over a changed
  signature; §2 says so, and says V6 compares the two takes while the
  frame's equality with the file is V2's.
- **Plan sizing.** Each step is one commit. FIX: the fixtures are sixteen
  files, the load and known-accept blobs fourteen, the L files twelve. The
  build-rule note covers Steps 1 and 4 and both scratch kernel builds.
- **Gate soundness.** `E354`'s eleven needles each sit on one line and occur
  once in the module with Step 1 appended, as do `E355`'s eight and every
  needle of §4 (counted by line, `route.sh`'s rule). FIX, against
  `records/author-calls.md:549`: L1's two refused files and L4's had no run
  mutant. M13 (the key and onward accessors answer a `Payload`) compiles
  `l1r` and `l1s` and gives K-A a mutant; KN1, the exhaustiveness test cut
  at `lib/typing/kernel.chiral:1755`, compiles `l4r` alone and is the first
  mutant of that test anywhere in `tools/` or `prog/`. Both measured, as is
  KC1 over all twelve L files (the SPEC had run nine). FIX: Steps 0, 1 and 6
  now meet `E355` landing in either order, its needles counted and its
  phase kept ahead of 154.
- **Residue.** Every `E#` named is minted. FIX: the ledger restatement owed
  at implement is given verbatim (§5 item 1). FIX: the `N54` limits now
  include, measured, a delivery body not `n` bytes and a delivery tag of the
  wrong width reaching `pa-destination`, beside the wrong-width slot 0, and
  that the two peel helpers stay exported after `N54` with no way to a
  `Parcel` (§5 item 2).
- **Prior art.** As §2 states, with FD-73's one mutant per refusal site the
  rule M13 and KN1 apply. Queries over `records/findings.md` this stage:
  `exhaustiv`, `mutation testing`, `information hiding`; none finds a row
  on mutating an exhaustiveness check. Abadi 1998 stays owed.

## 7. SPEC re-audit of revisit SN-08's additions, 2026-11-19

**PASS** at `2d7fa478` after FIX. No author-tier FLAG. Scope: `onward-make`
and `onward-make-fill` (Step 1's second block), §2's re-make row, V8, M14 to
M16, V8's joins to M7's, M13's and MC2's red sets, and every count they move.
Probes ran on the promoted `bin/chirality-bin` `8f612321` (HEAD's; the working
copy's binary is another lane's) under `tools/contain/contain.sh` at the
3072 MB cap, peak 40 MB, over a fresh overlay: `git archive` of HEAD's `lib/`
and `prog/`, with `E341`'s kind, `E351`'s and `E354`'s Step 1 texts and both
of this Step 1's blocks extracted from the SPECs. Sources sit in the audit's
scratchpad, outside the tree.

- **Citation truth.** Design decision 17 (`:263`), the face line in its
  second ⚑ (`:534-537`), `E357`'s row F (`:80`) and Q2 (`:71`), `buf-new`'s
  refined length (`lib/memory/buf.chiral:41`) and the prelude's `Maybe`
  (`lib/prelude/prelude.chiral:23-25`) carry what §2 says. FIX: `E355`'s
  module needles sit at `:1513-1521` at `5defe86c`, not `:357-364`, which is
  `2395fd19`'s numbering, and are the eight distinct needles of MS1 to MS9.
- **Code-forces honesty.** `onward-make` is sound as written: the run-time
  test `n = m` and `h = g` comes first, then the two `g` guards `buf-new`
  needs; the header is a fresh `seal-arr` at `g` filled behind `i < h` and
  `i < g`, the body `payload-make`'s at `(m g)`, which re-tests the row and
  the length, and the tag a `Bytes` with no pair in its type. No `the`, no
  cast and no indexed value crosses unrebuilt, so a source whose indices lie
  passes nothing false; the pair test is what makes the result the same
  onward, which M14 and M15 show by cutting each half.
- **Plan sizing.** FIX: the re-make block is 36 lines, not 34; Step 1's land
  check sentence was garbled and is restated.
- **Gate soundness.** Base, M14, M15, M16, M7 and M13 read as pinned. Every
  walk and open-built onward holds a zero tag, so no V8 line read the
  re-make's tag seat, which its comment and SN-08 state as kept: a re-make
  answering a fresh zero tag passed V8. FIX: a fifteenth V8 line (Step 4 had
  said fifteen and listed fourteen), an open-built `(2048 8)` onward with a
  nonzero tag re-made at its own pair, reading `form 2398 form 2398`, and
  M17, the tag replaced by zeros of its width, reading `form 2398 encodes`.
  The new line also moves under M6 (`encodes encodes`), so V8 joins M6's red
  set; M1 to M5, M8 to M12 and MC1 leave all fifteen lines as the base.
  MC2's refusal of `rows.chiral` re-measured over the V8 lines with V1's
  destination read, `load: type mismatch`. `E354`'s eleven needles, `E355`'s
  eight and every needle of §4, M17's included, sit on one line once over
  the module (counted by line, `route.sh`'s rule). Counts moved with M17:
  twenty-one mutants, nineteen module mutants in Step 5.
- **Residue.** Every `E#` named is minted. The ledger restatement owed at
  implement (§5 item 1) names `onward-make` and `onward-make-fill`, and now
  M17 and the tag line; the live ledger row (`docs/elements/ledger.md:611`)
  names `onward-make` alone, as item 1 says.
- **Prior art.** FD-73's one negative fixture per premise is the rule M17
  applies to the tag seat, as M10 applied it to the key accessor. Queries
  over `records/findings.md` this stage: `tag`, `pass-through`; no row on
  mutating a copied field. How Idris 2 or Agda carry a run-time-checked
  length into a length-indexed buffer stays owed, as SN-08 states.

## 8. Revisit SN-18, 2026-11-22: the frame's pair field and the link's pair first

**AMEND**, against the author's ruling at `records/author-calls.md:814`,
option (b), as SN-13 settled it (`docs/arcs/parts/shrednet-SN8.md:253`),
SN-16 framed it in `E354` (its §7, residue 2: `enc-onward` calls
`enc-parcel m g n h`, M6's needle, the fixtures' lengths and the needle count
move) and SN-17 placed the forward (`docs/arcs/parts/shrednet-SN7.md`,
decision 28 at `:661`; `onward-make` keeps its face and body, its text owed,
`:683-689`, residue 1 at `:736-742`). The trigger side moved; Shape A, the
face but `enc-onward`'s, `onward-make`'s face and body, every L, K and C row,
and V3's pad, V4, V4b, V5 and V7 are unchanged.

- **Written in place, line counts held:** the status, set to `draft` for a
  re-audit, and the date; §2 rows 60 (eighteen needles, `E354`'s §7 range,
  `E355`'s two unmatched), 66 (the lengths and the field) and 82 (the tag
  offset); the constraints; Step 0's count; Step 1's `enc-onward`, now
  `(-> (w m I64) (w g I64) (w n I64) (w h I64) (OnwardParcel parcel-crypto-form n h) (ParcelEncoded parcel-crypto-form))`
  calling `enc-parcel m g n h p`, and the re-make's comment, now the onward's
  own row and never a link's pair; Step 1's change and land check; Step 2's
  recipe, table and byte count; Step 3's `enc` writer, refusal renderings
  (`wide`, the arm SN-16 added) and the four-pair calls of V1, V3 and V8;
  Step 4's V8 tag line; §4's M6 and M17 rows and base readings; the done
  line.
- **Measured** on the promoted `bin/chirality-bin` (sha256 prefix
  `7aa1941e`, HEAD's) at `b71981f2`, each compile and run through
  `tools/contain/contain.sh` at 768 MB, peak 12 MB, over a scratch overlay
  holding `E341`'s kind, `E351`'s Step 1 text, `E354`'s Step 1 text as SN-16
  amends it (`:148-417`) and both of this SPEC's Step 1 blocks as amended,
  extracted from the SPECs; sources at
  `/tmp/claude-0/-workspace-chirality/74287982-7738-46f4-b880-89fe29afb9cc/scratchpad/sn12-revisit/`,
  outside the tree. The goldens were written by a script from `E354`'s
  decision 7 offsets alone (`docs/arcs/parts/shrednet-SN10.md:247`); the bytes
  after each file's 4 B field hash to the three sha256 this table held
  before. Base: the three `enc` children's frames equal the files, 2404,
  1380 and 402 B; V1's three walks, V3's idle line, V6's three lines and
  the fifteen V8 lines read as Step 4 pins them, the tag line now
  `form 2402 form 2402`. Each of the nineteen module mutants, applied by
  needle once: M1, M2, M6, M7, M11, M14, M15, M16 and M17 move the rows
  §4 names, M6 now `11 idle` on each walk, the three frames differing and
  the tag line `encodes encodes`, M17 `form 2402 encodes`; M13 refuses
  `rows.chiral` and the `enc` children `load: type mismatch`; MC2 refuses
  `rows.chiral` and its `enc` children match the files; M3, M4, M5's idle
  line, M8, M9, M10, M12 and MC1 leave every re-run line as the base or move
  it as pinned. Under M7 the probe's equal-pair V8 lines read `some` and
  two forward lines `refused`, where §4 pins `some enc-refused` and
  `source enc-refused`: the probe tested the source and the forward's list
  before the re-made frame, an order Step 3's renderings leave to the
  fixture, and V8 is red either way. Not re-run: V3's pad, V4, V4b, V5, V7,
  L1 to L5, K-A, K-B, C1, C2, KC1 and KN1, none of which calls `enc-onward`,
  `enc-parcel` or `dec-parcel`.
- **Needles.** Over SN-16's module with Step 1 appended, `E354`'s eighteen
  (§4 and §7, `:659-668`, `:942-948`) each sit on one line once and Step 1's
  text holds none; every needle of §4 here, M6's moved one included, sits on
  one line once. Of `E355`'s eight at `:1513-1521`, MS3's `(pf-tag 16))))`
  and MS5's first needle occur nowhere: `ParcelField`'s list now ends in
  `pf-pair`. That is `E355`'s own revisit, owed since SN-16 (its residue 3);
  Step 1 spells none of the eight.
- **Prior art.** Tor's proposal 340 carries an inner `length u16` inside a
  fixed 493-byte cell body that every relay re-frames into its next cell
  (`WPDTORP340:82`, `:86`; FD-94, `records/findings.md:3600`), the shape
  SN-16 took and `enc-onward` inherits. Queries over `records/findings.md`
  this stage: `reframe`, `re-frame`, `inner length`, `8201`; none matched.
  RFC 8200 §5 and RFC 8201 stay owed (`shrednet/SN18` residue 7).
- **Residue.** A `pipeline-audit` at SPEC level reads this amendment before
  the build. `E355`'s two unmatched needles are its revisit's. The ledger row
  owed at implement (§5 item 1) needs no change. No part coined; nothing
  under `lib/` or `prog/` changed.

## 9. SPEC re-audit of revisit SN-18, 2026-11-22

**PASS** at `b68def1a` after FIX. No author-tier FLAG. Probes ran on the
promoted `bin/chirality-bin` (sha256 prefix `7aa1941e`) under
`tools/contain/contain.sh` at 768 MB, peak 33 MB, over a scratch overlay whose
`parcel.chiral` is `E354`'s Step 1 text (`:146-418`) and both of this SPEC's
Step 1 blocks extracted from the SPECs, equal to SN-18's overlay but for blank
lines, with SN-18's probe fixtures; sources sit in the audit's scratchpad,
outside the tree.

- **Citation truth.** The amended lines were read against their authorities.
  `enc-onward` calls `enc-parcel` at the face `E354`'s re-audited Step 1 gives
  (`:369`, link's pair first), `dec-parcel` likewise (`:390`), and the tag
  offset is that encoder's `(+ (blen hd) (+ n z))`: 4 + 336 + 2048 + 14 =
  2402. `E357`'s re-audited SPEC calls `enc-onward m g R` and
  `onward-make n h R` (its §6, `:530`, Q7 at `:550`) and cites this face at
  `:214`, `:217`, `:231` and `:250`, each still the line it names. FIX:
  `E354`'s §5 item 5 ends at `:793`, not `:794`.
- **Code-forces honesty.** No shape re-decided: Shape A, `onward-make`'s face
  and body and every L, K and C row stand as SN-18 states. FIX: V8's forward
  line re-makes at `(2048 8)` for every row, the shape of `E357`'s forward at
  that row alone since SN-17 (the forward re-makes at the onward's own row),
  so Step 3 now says so; the design's V8 at `docs/arcs/parts/shrednet-SN12.md:394`
  keeps the older gloss *"the forward's shape"*, for the session.
- **Plan sizing.** Unchanged: each step one commit; Step 1 is 82 lines, then 36.
- **Gate soundness.** Re-measured what the change reaches: the three goldens,
  rewritten from the offset table by a separate script, hash to Step 2's
  sha256 (4,186 B), and the bytes after each 4 B field to the three sha256
  the table held before; the three `enc` children's frames equal them; the
  `rows.chiral` lines V1, V3's idle, V6 and the fifteen V8 read as Step 4
  pins them, the tag line `form 2402 form 2402`; M6 reads `11 idle` on each
  walk, three frames differing and `encodes encodes`; M17 `form 2402
  encodes`. FIX: under M7 the equal-pair V8 lines read `some` and only
  `v8 forward 2048 8` reads `source enc-refused`, the other two forward
  lines staying `refused` as the base; §2 row 82, Step 3's V8 rendering
  (the source tested first) and §4's M7 row now say that, its red set
  unchanged. FIX: V6's two encodings name their pair, `enc-onward n h n h`.
  Needles counted by script over the module, by line and by occurrence:
  `E354`'s eighteen, every needle of §4's M1 to M17, MC1 and MC2, and
  `E355`'s eight at its SN-19 text (`:1513-1521`) each sit on one line once;
  Step 1 spells none of `E354`'s or `E355`'s. FIX: §2 row 60 and Step 0 no
  longer read `E355`'s MS3 and MS5 needles as unmatched or pin them at
  `5defe86c`.
- **Residue.** Every `E#` named is minted. Not re-run: V3's pad, V4, V4b, V5,
  V7, L1 to L5, K-A, K-B, C1, C2, KC1, KN1 and the other sixteen module
  mutants, which SN-18 measured over the same module text.
- **Prior art.** SN-18's rows stand (FD-94, Tor proposal 340's inner length
  re-framed per hop). Queries over `records/findings.md` this stage:
  `render order`, matching only a layout row's text (`:811`, `:845`), and
  `refusal order`, none. RFC 8200 §5 and RFC 8201
  stay owed (`shrednet/SN18` residue 7).
