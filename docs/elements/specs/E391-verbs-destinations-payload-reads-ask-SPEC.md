---
element: E391
slug: verbs-destinations-payload-reads-ask
title: "**The verbs: a destination's payload reads as an ask or a give, an asker assembles a give bounded by its own mark and judges it by …"
design: arcs/parts/shrednet-SN17.md
status: audited
updated: 2026-11-23
---

# E391 SPEC: **The verbs: a destination's payload reads as an ask or a give, an asker assembles a give bounded by its own mark and judges it by …

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/shrednet-SN17.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Written 2026-11-22 at `3a84b1fa`, text-level. Builds and probes are on hold
on this VM (3.9 GB), so no row below was measured: every reading the gate pins
is a prediction from the cited text, and Step 1 measures each one first. Any
other reading stops the build and returns to the session.

## 1. Deliverable

- **After this runs:** `lib/protocol/shrednet/reach-verb.chiral` decodes a
  destination's `(Payload p n h)` into one `(ReachVerb mark-crypto-form p n h)`
  arm, `reach-ask` holding a `HolderView` (the 24 B digest and an offset) or
  `reach-give` (digest, offset, room), or `shrednet/SN21`'s kinds 3 and 4 as `reach-ask-signpost` and `reach-give-signpost`, else one of five refusal arms, `reach-mark` the fifth (§9), and
  encodes an ask and a give part with `enc-ask` and `enc-give`;
  `lib/protocol/shrednet/asker.chiral` puts the asks of one mark on a
  one-step route at that route's row, at most 16 out and 16 entries per
  connection and a mark of at most 2 MiB, accepts a part only from the entry's link and at its
  cursor with its count `min(n - 33, size - cursor)` taken from the asker's
  own mark, joins the parts once into one `Bbuf` of `mark-size` and answers
  an `AskerView` carrying `E385`'s `mark-check` verdict, on `mc-mismatch` alone writing `E381`'s record by `hop-table-fail` over the entry's mark, the route it was put by (§15) and the lane's view, 0 off a bus; on a bus joining one view's parts per entry, a recorded view's passed by, a lying or silent lane replaced in the entry by a spare view that answered offset 0, re-reading from offset 0 (⚑ §17), and at `asker-expire`
  puts the asks from a cursor older than the bound again and ends an entry with
  no part landed within it, the bound 1000 beats of the entry's link and never under 4000 ms; `lib/protocol/shrednet/holder.chiral` answers each
  ask with the one part at its offset from the hold, on the link it heard the
  ask on and at the ask's row, silent on a miss, holding no give in progress.
  Phase 178 (`tools/test/reach-verb.sh`, judged by
  `prog/gate-reach-verb.chiral`) holds the golden bytes, every kind byte at
  every row, the asker's accept rules, window and bound, the holder's one part
  per ask, three two-table runs and the import narrowing, each row with a run
  mutant.
- **Chosen shape:** V1 (two verbs, `have` does not exist), G1 with one part
  per ask, H1 (the hold is `SN18`'s `held`, widened), L2 (a codec and two
  roles), B1 (adjacent only), on the two settled answers (the digest alone
  crosses; a give rides the ask's row): `docs/arcs/parts/shrednet-SN17.md` §5
  (`:202-227`), decisions 1 to 16 (`:233-248`), the face (`:252-289`), §8's
  call and values (`:554-611`), re-audited PASS in §9 (`:662-733`), the link test added by §10 (`:735-822`), the bound counted in the link's beats by §12 (`:883-1036`), kinds 3 and 4 carried here by §14 from `docs/arcs/parts/shrednet-SN21.md` decision 12 (`:282`), this SPEC's §9.
- **Non-goals:** a give over more than one node and the reply block
  (`shrednet/SN49`, decision 7); the chunked mark, per-part verification and
  resuming at another holder (`shrednet/SN32`); the sealed payload
  (`shrednet/SN30`); gated holdings (`shrednet/SN27`, `shrednet/SN22`,
  decision 13); the holdings summary (`shrednet/SN20`); cover asks
  (`shrednet/SN45`, `shrednet/SN47`); the hold's own change in `E381` and the
  digest order in `E385` (Step 0 waits on both); kept constructors
  (`enforcement/N54`). No compiler change and no generation.

## 2. What the code forces

Read at `3a84b1fa`, re-read at the audit (`35f32344`, working tree) and the re-audit (`6cbe65ac`, working tree). The three modules and the gate files are absent. Six of
the faces this element consumes are audited SPECs and unbuilt (`E351`,
`E354`, `E358`, `E347`, `E394`, and `E357` re-audited PASS after its revisits SN-23 and SN-27, §12); `E385`'s SPEC is in draft under its revisit SN-25 (§7, `mark-digest-cmp`), read
here and not edited, as `E357`'s is
(`docs/elements/specs/E357-connection-type-over-hop-table-SPEC.md` §10, §11, `:1155-1234`); `E381` is minted, its design
re-audited PASS after SN-24 (`docs/arcs/parts/shrednet-SN18.md` §9, `:664`), its SPEC written and in draft; `E397`'s SPEC, revisited by SN-29
the same day, hands this element destination entries. Every row is a reading of text, none a measurement.

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `E385`'s `mark-digest-of`, `docs/elements/specs/E385-insecure-mark-values-address-typed-SPEC.md:265-271` | the decoder parses the 24 B digest (decision 2) | it answers `(Maybe (MarkDigest mark-crypto-form))`, exactly 24 B with bytes 8 to 23 zero | agrees: the decoder's `l` is `mark-crypto-form`, the face's codomain (design `:266`). A digest the parse refuses is `reach-digest` |
| a total order over `MarkDigest`, decision 9 (`:241`) | `mark-digest-cmp` added to `E385` by a revisit before this SPEC | landed in text: revisit SN-25 appends `mark-digest-cmp` at `(-> (0 l CryptoForm) (MarkDigest l) (MarkDigest l) Ord)` after `mark-check`, the shorter digest first, then bytewise from byte 0 as stored (`docs/elements/specs/E385-insecure-mark-values-address-typed-SPEC.md:610`, its text `:658`, rows O1 to O3), the SPEC back to `draft` for re-audit and unbuilt; `E27`'s maps take `(-> K K Ord)` (`lib/prelude/map.chiral:86`) | **constrains:** Step 0 refuses to start until `E385`'s build lands with SN-25's text, O1 to O3 green; the entries map takes `mark-digest-cmp` applied at `mark-crypto-form` |
| the hold, decision 8 (`:240`); `docs/arcs/parts/shrednet-SN18.md:309`, `:320`, `:348-349`, its revisit SN-24 at `:607-662` | `held` widened to a map from the digest to the mark and its bytes, by a revisit of `E381`'s design before its SPEC | SN-24 landed and the design re-audited PASS (§9, `:664`): `HopTable ((l) (p) (B) (r) (v) (k) (g))`, `held (Map (MarkDigest v) (Pair (Mark v) Bytes))` under `mark-digest-cmp` (`:308-309`), `v` the mark part and `k` the party part, `hop-table-hold` taking bytes and computing the mark by `mark-of`, so the hold is read on a table at `v` = `mark-crypto-form`; the design names no lookup def over `held`, and `E381`'s SPEC, in draft, names `hop-table-held`, a `(MarkDigest v)` and the table, answering `hop-table-held-hit (mark) (bytes) (1 t …)` or `hop-table-held-none (1 t …)` (`docs/elements/specs/E381-router-hop-way-fields-hoptable-SPEC.md:80`, `:186`, `:207-208`) | **constrains:** Step 0 refuses to start until `E381`'s SPEC is audited and its build has landed. The holder reads `held` through the lookup that SPEC names over the linear table, keyed by the digest and answering the held `(Mark mark-crypto-form)` and its bytes. This SPEC writes it as `hold-lookup`, `hop-table-held` in that draft, and Step 0 replaces that placeholder with the landed name |
| `E351`'s `payload-make` and `payload-bytes`, `docs/elements/specs/E351-parcel-size-h-per-medium-SPEC.md:169-181` | the payload is `n` bytes at one of three rows | `payload-make` tests `medium-pair?` then the length; `payload-bytes` is the one reader | agrees. Every encode ends in `payload-make` and maps `payload-no-medium` and `payload-wrong-length` to `none` |
| a payload's length at decode; `E358`'s limit, `docs/elements/specs/E358-audience-views-one-reader-parcels-SPEC.md:617-619` | the payload is `n` bytes by its type (Shard 4, CWE 125, design `:329`) | a delivery whose body is not `n` bytes, built by the open `payload` constructor, reaches `pa-destination` with that body (an 8 B body at `(2048 8)`); `bget` past the end traps | **constrains:** `reach-verb` tests `blen` against `n` and against 33 before any `bget`; a short or long body answers `reach-kind -1`, reachable only by an open constructor (decision 16). Gate row D5 |
| `bslice` in `lib/`; `records/bounds-census.md:3-11` | the room cut at `[33, n)` (Shard 4, `:329`) | every `bslice` under `lib/` owes a census verdict read by Phase 116; `E354`'s `parcel-copy` (`k b at`) and `parcel-nonzero-at` (`b i end`) copy and test a span with no `bslice` (`docs/elements/specs/E354-parcel-codec-every-parcel-header-SPEC.md:218-253`) | **constrains:** the codec imports `protocol/shrednet/parcel` and calls `parcel-copy` for the digest's 24 B and the room, and `parcel-nonzero-at` for every zero test; no module here adds a `bslice` or a `str-sub`, so Phase 116 gains no row |
| `bbuf-new` and `bbuf-put`, `lib/memory/buf.chiral:59-60`; `E354`'s refinement row (`:65`) | the encode writes into fresh zero bytes; the join fills one `Bbuf` | both take the length at `(w n (refine I64 (>= 0) (< 576460752303423488)))`, and every index at `(refine I64 (>= 0) (< n))`; `E354` measured that a helper taking its length at a plain `(w h I64)` fails `load: cannot prove refinement` | **constrains:** each builder guards its length `(<i k 0)` and `(<i k 576460752303423488)` and each index `(<i i 0)` and `(<i i k)` before the call, `E354`'s two-guard form; the false arm of a guard the earlier checks make unreachable answers a refusal, never a trap |
| `bbuf-fill-from`, `lib/memory/buf.chiral:76-88` | the join writes each part at its offset | it writes source byte `i` to position `i`, with no offset | **constrains:** the asker adds a join loop writing byte `i` of a part's room to position `offset + i` for `i` below the part's count |
| `unpack-u32`, `pack-u32`, `lib/prelude/prelude.chiral:101-102`; `E385`'s byte order (`:70`) | the offset one 8 B little-endian word (decision 3, `:235`) | `pack-u32` writes the low byte first, as `E385`'s digest word measured against RFC 9923's vectors; `unpack-u32`'s sign is unstated in the tree | **constrains:** the offset reads as `unpack-u32 b 29` (the high word), refused when at or above `2^31`, then `(bor (shl hi 32) (unpack-u32 b 25))`; probe P6 measures `unpack-u32` over `255 255 255 255` as 4294967295 before Step 2 |
| `%`, `lib/prelude/prelude.chiral:63` | the offset tested a multiple of the room | the remainder is an extern over `I64` | agrees: `(=i (% off room) 0)` after the non-negative test |
| the offset's refinement `(refine I64 (>= 0))` in `HolderView` and `reach-give` | the decoded offset fills the field | the checker proves a refinement through a guard (`E354`'s `slot-id-of`, `:255-262`) | **constrains:** the decoder guards `(<i off 0)` before building either arm |
| `E357`'s `connection-open`, `connection-put`, `ConnectionPutR`, the `Heard` arms (`docs/elements/specs/E357-connection-type-over-hop-table-SPEC.md:189-198`, §8 `:731-751`) | one connection per (link, row), opened on first use; a destination heard as its row's `Heard` arm | `connection-open`, generic in the table's `B r v k g`, takes `(0 c) (w n) (w h)`, a `(Route I64)`, two `(SkeletonField c (Party k))` at the table's `k`, a `(Maybe Bytes)` service and the table, and answers `ConnectionOpenR` with four refusal arms; a sum carrying a connection beside the table binds the connection's party part as the table's `k` (`:195`, `:1060-1062`); `connection-put` answers `connection-queued`, `connection-full (body)` or `connection-gone (body)`, each with the connection and the table; `connection-hear` pops one table-wide queue | **constrains:** both roles open with `sf-opaque`, `sf-opaque`, `none` (`E357` Q12 at `:777`; `E394`'s call form), so each stored connection reads `(Connection l party-crypto-form socket-crypto-form n h)` at the table's `l`, and each role's table is at `k` = `party-crypto-form`; the caller pops `connection-hear` (or takes the destination entry `E397`'s `forwarding-heard` answers back untouched as `forwarding-mine`, `docs/elements/specs/E397-forwarding-heard-hop-sent-on-SPEC.md:25-26`, `:173`, `:180`), decodes the body once with `reach-verb` at the arm's row, and hands a `reach-give` to `asker-hear` with the arm's `peer` (⚑ §17) and a `reach-ask`'s view to `holder-hear`. Neither role pops the queue |
| `E357`'s revisit SN-23 (§10, a source per inbound link for forwards) | none named | forwards take source `(- 0 inbound)`, below 0; connections take `next-source` from 1 upward (`:191`) | agrees: each role's connection is its own source; Step 0 re-reads the faces above at their landed text |
| a connection inside a record; `checker-core/CK35` (`docs/definitions/status-ledger.md:199`, `:210`) | `Asked` and `Giving` hold their connections linear (design `:272-282`) | a type variable carries no linearity, so a `List` of connections is unchecked; `E357` holds its linear links in a monomorphic vector, `NodeLinkVec`, and a connection's `(n h)` differs by row | **constrains:** each role holds a monomorphic linear vector with one arm per row, `AskedVec` and `GivingVec` on `NodeLinkVec`'s pattern, each arm `(link I64)`, the row's connection `(1 c …)` and `(1 tl …)`; a walk threads a one-field result sum per outcome, `E357`'s row O, those sums named at implement time under Phase 139 |
| the linear records' life | `Asked` and `Giving` (design `:272-282`) | a linear value must be consumed; the face names no introduction and no elimination | **constrains:** `asker-new` and `holder-new` make the empty records, `asker-close` and `holder-close` close every connection by `connection-close` through the table and answer it, the asks still queued discarded; four defs beyond the face |
| an ask's instant (decision 10, `:242`) | each ask records the instant it was put | `asker-put` and `asker-hear` in the face take no clock; the modules are pure, `E347`'s instant monotonic ms (`docs/elements/specs/E347-emission-discipline-connection-put-enqueues-SPEC.md:69`); the bound is 1000 beats of the entry's link, never under 4000 ms (design §12) | **constrains:** `asker-put`, `asker-hear` and `asker-expire` each take `now`, an `I64` of monotonic ms, from the caller; `asker-put` reads the link's beat once, by `E357`'s `hop-table-link` (SN-27, `docs/elements/specs/E357-connection-type-over-hop-table-SPEC.md:198`, `:1046`), whose arm carries the link's `plan`, and `E347`'s `beat-span` (`docs/elements/specs/E347-emission-discipline-connection-put-enqueues-SPEC.md:154`), and records it in the entry as `span`; under `beat-free` the span is `beat-canon-local`'s |
| the window shared round robin (decision 10, §8 `:588-590`) | 16 asks out per connection, 16 entries, every live entry holding an ask out | when an entry is put on a connection whose 16 asks are already out, giving it an ask at once exceeds the holder's source depth, which the design forbids (`:582-587`) | **constrains:** a slot freed on a connection goes first to an entry on it with no ask out, the oldest first, then round robin from the connection's `turn`; an entry put on a full window holds its first ask from the next freed slot. The no-progress clock still starts at the entry's put, so an entry starved for its bound ends. Gate row A9 pins the order |
| the window's value against `E347`'s depth (`:582`; `docs/elements/specs/E347-emission-discipline-connection-put-enqueues-SPEC.md:162`) | 16 because the holder's source holds 16 | two literals 16 in two modules may drift | **constrains:** gate row X1 compares `asker-window` with the depth `E357`'s `node-link-plan-local` holds (`docs/elements/specs/E357-connection-type-over-hop-table-SPEC.md:185`), casing the plan record's `depth` field directly; `SN7`'s link query landed as SN-27's `hop-table-link`, which answers a live link's plan from the table (`:198`), and X1 reads the canonical def without a table |
| the router's faces, `docs/arcs/parts/shrednet-SN18.md:339-359` | `asker-put` refuses a route with onward steps and one whose first hop is `hop-held` (decision 7, `:239`) | `hop-route-links` answers `none` for a `hop-held` first hop; `route-next` (`lib/prelude/route.chiral:28-34`) answers `rn-last` or `rn-step`; `hop-route-pair` answers the narrowest pair, `(2048 8)` or `(1024 8)` for every hop arm | agrees. The asker takes the `(Route (Hop r))` the caller's router answered. A `(256 3)` entry cannot arise until `w-near` (`SN18` `:307`), yet each role is written at all three rows, as `E357`'s put is, since a holder hears an ask at the row its frame's field named |
| a row chosen at run time | the give at the ask's row by type (decision 6, `:238`) | a type index is static at each call; `E357` chooses a row by comparing `(n, h)` with each row's literals and calls a def per row (`:196`, its row F) | **constrains:** `asker-put` and the vectors' walks dispatch on the pair to three call sites at literal rows |
| `E342`'s name check, `docs/arcs/parts/shrednet-SN41.md:269-270`; the reserved lists, `docs/elements/specs/E342-shrednet-name-check-every-name-SPEC.md:148-162` | the face's names free (decision 12, `:244`) | `git grep -w` over tracked `.chiral`, `.prog`, `.port`, `.sh`, `.profile` and `.manifest` at `3a84b1fa` finds no site of the face's names, nor of `AskedVec`, `GivingVec`, `AskedEntry`, `AskerPutR`, `AskerHeardR`, `AskerExpiredR`, `HolderHeardR`, `asker-new`, `asker-close`, `holder-new`, `holder-close`, `asker-bound`, `asker-window`, `asker-room`, `asker-size-limit`, `reach-header-width`, `reach-room`, `reach-put-from`, the placeholder `hold-lookup`, `rvf-`, `grv-` (re-run at the audit, working tree, none found); no component is reserved and no name a reserved bare word | agrees. Fixtures take `rvf-`, the judge `grv-`; every name is re-grepped at Step 0 and judged by Phase 139 at build. `E397`'s W1 reads the ask bound by the name this SPEC gives (`docs/elements/specs/E397-forwarding-heard-hop-sent-on-SPEC.md:77`, `:309-310`): `asker-bound`, still 4000, the bound's floor and its figure at the canonical local beat (design §12) |
| `E341`'s census (Phase 138) | every data `CryptoForm`-first; the codec owns `reach-verb-crypto-form` (decision 5) | an `insecure` atom outside the kind's form is a site unless it is a four-item `(def <part>-crypto-form CryptoForm insecure)` under `lib/protocol/shrednet/` | agrees: one constant, in the codec; the asker, the holder, the fixtures and the judge spell no `insecure` |
| the compiler closure | no generation (design `:421-425`) | no module under `lib/lowering/`, `lib/typing/`, `lib/surface/`, `lib/module/`, `lib/prelude/` or `lib/evidence/` imports a `protocol/` module (`E385`'s closure row, `docs/elements/specs/E385-insecure-mark-values-address-typed-SPEC.md:65`) | agrees: the three modules are leaves |
| `tools/test/run-tests.sh`, the phase | one phase line (design `:425`) | `run_phase` lines reach 165; SPECs claim up to 177 (`E383`); `Phase 178` and `run_phase 178` occur nowhere under `docs/`, `records/`, `tools/` or `.planning/DISPATCH-QUEUE.md`, working tree included | **constrains:** Phase 178, re-grepped at Step 0 |
| the registration witness, `prog/gate-registration.chiral:31-38` | none | every judge is named by a `judge_build` call or the one `JUDGE=` assignment it reads | **constrains:** one `JUDGE=` line, as `tools/test/route.sh:39` |

- **Constraints carried into §3:** Step 0 waits on `E385`'s digest order and
  `E381`'s hold; the length test first in `reach-verb`; `E354`'s
  `parcel-copy` and `parcel-nonzero-at` in place of any slice; the two-guard
  form at every `Bbuf` call; the offset read high word first; the join loop
  at an offset; `sf-opaque`, `sf-opaque`, `none` at every open; the caller
  dispatches the decoded verb; `AskedVec` and `GivingVec` per row; the four
  life defs; `now` on the asker's three defs; the zero-out-first allotment;
  X1; a call site per row; `rvf-` and `grv-`; Phase 178.
- **Refusals:** none. Every target admits V1, G1, H1, L2 and B1 once Step 0's
  two prerequisites land.

**Prior art.** FD-241 (`records/findings.md:6827`) pins the three systems the
design's forks met, at fixed commits: one request draws at most one unit in
Bitswap 1.2.0 (a whole block of at most 2 MiB, BITSWAP12:69-70), NDN (one
Data per Interest, a larger value as segments each fetched by its own
Interest, NDNDATA:89, :101) and BitTorrent (one asker-sized range of at most
16 kiB, BEP3:321, :324). The values this SPEC fixes as defs are FD-241's: the
bound's 4000 ms is NDN's default Interest lifetime (NDNINTEREST:109), the application's to set (:108), timed at
every node there (:104) and at the asker alone here, counted in the entry's link's beats with 4000 ms its floor (design §12); the mark ceiling is
Bitswap's block; the window's 16 is `E347`'s depth, the three stating no
count (BitTorrent's reqq 250 is an implementation default, BEP10:109-111).
The golden-byte gate form is `E354`'s and `E385`'s: values written by a
separate script from the field table, never by the codec, a run mutant on
every row (`records/author-calls.md:549`). Queries of `records/findings.md`
this stage for `go-back`, `selective repeat`, `ARQ` and `sliding window`
matched nothing on point (one sealed-memory line, `:3488`): the precedent
for the asker's in-order window, and whether parts above the cursor are kept
or asked again, stays owed research, as design §8 left it (`:648-650`).
Bitswap's duplicate-block measurement stays unpinned; the spec states none.

## 3. Change plan (ordered, commit-sized)

### Step 0: the base check (writes nothing)

- **Change:** at the build's HEAD confirm, each by its phase line in
  `tools/test/run-tests.sh` and its module tracked: `E342` (Phase 139),
  `E341` (Phase 138), `E351`, `E354`, `E358`, `E347`, `E394`, `E357`
  (Phase 159) and `E385` (Phase 174) landed, `E394`'s exempt literal at 8, `E385`'s SPEC naming §9's Step 2a appends by a revisit, and `E385` with its SN-25 text:
  `mark-digest-cmp` in `lib/protocol/shrednet/mark.chiral`, O1 to O3 green; `E381`'s design
  re-audited after SN-24 (PASS, its §9), its SPEC written and audited and its build landed, the hold
  keyed by the digest under `mark-digest-cmp`. Record the landed name of the hold's lookup and its
  type, and replace `hold-lookup` in Step 4 with it. Re-read at their landed
  text: `HopTable`'s parameters, `connection-open`, `connection-put`, `connection-close`,
  `ConnectionOpenR`, `ConnectionPutR`, the `Heard` arms, `node-link-plan-local`,
  `node-link-frame`, `node-link-tail`, `node-link-hear`, `hop-table-wake`,
  `hop-table-link`, `HopTableLinkR`, `beat-span`, `beat-canon-local`, `hop-route-links`, `hop-route-pair`, `parcel-copy`, `parcel-nonzero-at`, `hop-table-fail` with its view argument, `hop-table-view-failed`, `HopTableViewFailedR`, `hop-table-view-live`, `HopTableViewLiveR` (⚑ §17),
  `payload-make`, `payload-bytes`, `mark-digest-of`, `mark-digest-bytes`,
  `mark-check`. Re-run §2's name grep; confirm the three modules,
  `tools/test/samples/e391/`, `prog/gate-reach-verb.chiral` and
  `tools/test/reach-verb.sh` absent; re-grep `Phase 178` and
  `run_phase 178`. Any miss, or a face that moved, stops the run and returns
  to the session.
- **Size:** none.

### Step 1: measure first (writes nothing in the tree)

Each probe runs through `tools/contain/contain.sh` at its fixed cap over a
scratch overlay root placed before `lib` and `prog`, holding Steps 2 to 4's
modules as written; sources stay in the run's scratchpad. Each expected line
is this SPEC's prediction. A probe that reads otherwise stops the build and
returns to the session with its output, except where the row names the fix
inside the chosen shape.

| # | probe | expected |
|---|---|---|
| P1 | SN17 §9 (1), its bound as design §12 counts it: the window against the bound, two tables over a socketpair driven by `hop-table-wake` at chosen `now`, at `k` 2 (stream) and `k` 6 (tether): one entry of 16 parts, each part's age from its ask's put to its landing; then `s` sources sharing the holder's tether link, each holding 16 queued, `s` raised from 1 to 16, the room's full share; then the entry's source holding 16 beside 62 sources each holding one parcel, refilled every beat | the last of 16 parts lands at about 18 beats, about 72 ms at `k` 2 and about 1,152 ms at `k` 6; with `s` sources the 16th part lands about `16s + 2` beats after its put, 66 beats (4,224 ms) at `s` 4 and 258 beats (16,512 ms) at `s` 16, each inside the tether's bound of 1000 beats (64,000 ms), so no ask ages out and no re-put is counted; beside the 62 one-parcel sources, about 1,010 beats (64,640 ms), the first age-out, re-put and counted (design §12's table, `:883-1036`). Under the 4000 ms bound the first age-out came at `s` 4, where design §8 read about 63; the measured ages go to the session beside §12's table. An age-out below 63 sources, or an age off `16s + 2` by more than two beats, stops: §12's model is re-derived |
| P2 | SN17 §9 (2): one entry's peak at 2 MiB and 16 entries of 2 MiB on one connection, peak memory read from `contain.sh` | the parts' list of rooms beside the join's `Bbuf`, about twice the mark per entry at the join; 16 entries about 64 MiB at peak, under the 3072 MB cap |
| P3 | SN17 §9 (3): ask order through `E347`'s FIFO on a stream, under S3 and W1 | the holder's parts leave in the order the asks were heard; no part lands above the cursor (gap count 0) |
| P4 | SN17 §9 (4): C1 and C2's golden bytes at the three rows; each encode's payload placed in a parcel by `parcel-make` and encoded by `enc-parcel` at `(n h n h)` | every encode byte-equal to its golden file; each payload `n` bytes, the 33 B header inside it; each encoded parcel `parcel-length n h` bytes, the length `E355`'s Phase 153 holds at that row (`docs/elements/specs/E355-parcel-budget-check-every-parcel-SPEC.md:18-28`, a judge over the field table, no def a probe calls) |
| P5 | the three modules load as Steps 2 to 4 write them, with a fixture calling every def at each row | loads; a `cannot prove refinement` or `cannot infer type parameters` is fixed inside the shape by a guard or a `the` annotation (`E385`'s `let`-bound digest row, `:67`) and recorded beside the step |
| P6 | `unpack-u32` over `255 255 255 255` and over each asymmetric offset's eight bytes below | 4294967295, and each offset read back whole |
| P7 | N1's refusal: a program importing the asker alone and calling `holder-hear` | refused at load, its last non-empty stderr line naming `holder-hear` as unknown; the exact line is pinned in §4 from this probe |
| P8 | each mutant of §4 over the rows | its red set as §4 predicts; the measured set replaces the prediction before Step 7 |

- **Size:** none in the tree.

### Step 2: the codec

- **Target:** `lib/protocol/shrednet/reach-verb.chiral`, new, after §9's Step 2a. No `module`
  coordinate, as `E341`'s and `E385`'s modules carry none. Imports
  `prelude/prelude`, `protocol/shrednet/crypto-form`,
  `protocol/shrednet/payload`, `protocol/shrednet/parcel`,
  `protocol/shrednet/mark`. A header naming the design, the layout, the one
  decoder and the encode's zero rule; it spells no `insecure` but the
  constant's.
- **Change:** the face as the design fixes it (`:258-266`), these forms
  verbatim:

  ```
  (def reach-verb-crypto-form CryptoForm insecure)
  (data HolderView ((l CryptoForm) (p CryptoForm) (n I64) (h I64))
    (holder-view (digest (MarkDigest l)) (offset (refine I64 (>= 0)))))
  (data ReachVerb ((l CryptoForm) (p CryptoForm) (n I64) (h I64))
    (reach-ask  (view (HolderView l p n h))) (reach-ask-signpost (party (MarkDigest party-crypto-form)))
    (reach-give (digest (MarkDigest l)) (offset (refine I64 (>= 0))) (room Bytes)) (reach-give-signpost (party (MarkDigest party-crypto-form)) (signpost (Mark mark-crypto-form)))
    (reach-kind (byte I64)) (reach-digest) (reach-offset) (reach-tail) (reach-mark))
  (def reach-header-width I64 33)
  (def reach-room (-> I64 I64) (lam (n) (- n reach-header-width)))
  ```

  - `reach-verb`, `(-> (0 p CryptoForm) (w n I64) (w h I64) (Payload p n h) (ReachVerb mark-crypto-form p n h))`,
    over `b = payload-bytes p n h x`, in this order, each test before any
    read it guards: `blen b` unequal to `n`, or `n` below 34, answers
    `(reach-kind -1)`; byte 0 none of 1 to 4 answers `(reach-kind k)`, kinds 3 and 4 then taking §9's path;
    `mark-digest-of (parcel-copy 24 b 1)` `none` answers `reach-digest`;
    `unpack-u32 b 29` at or above 2147483648 answers `reach-offset`; the
    offset `off = (bor (shl hi 32) (unpack-u32 b 25))`, guarded `(<i off 0)` (its true arm, unreachable after the high-bit test and P6, answers `(reach-kind -1)`, so K10 shows),
    with `(% off (reach-room n))` nonzero answers `reach-offset`; kind 1 with
    `parcel-nonzero-at b 33 n` other than -1 answers `reach-tail`, else
    `(reach-ask (holder-view d off))`; kind 2 answers
    `(reach-give d off (parcel-copy (reach-room n) b 33))`. Total: every
    path ends in an arm, and no byte selects a type.
  - `enc-ask`, `(-> (0 l CryptoForm) (0 p CryptoForm) (w n I64) (w h I64) (MarkDigest l) (refine I64 (>= 0)) (Maybe (Payload p n h)))`:
    `none` when `medium-pair? n h` is false, when the digest's bytes are not
    24 long (an open-built digest; never truncated), or when the offset is
    not a multiple of `reach-room n`; else `n` fresh zero bytes from
    `bbuf-new s n 0` under `seal-bytes`, byte 0 set to 1, bytes 1 to 24 the
    digest's, bytes 25 to 32 the offset's low and high `pack-u32` words byte
    by byte, then `payload-make p n h`, its `payload-made` answered `some`
    and either refusal `none`.
  - `enc-give`, `(-> (0 l CryptoForm) (0 p CryptoForm) (w n I64) (w h I64) (Mark l) Bytes (refine I64 (>= 0)) (Maybe (Payload p n h)))`:
    `none` when `medium-pair? n h` is false, when `blen` of the bytes is not
    `mark-size`, when the offset is not a multiple of `reach-room n`, or when
    the offset is at or past `mark-size` unless both are 0 (design `:287-289`);
    else the ask's layout with byte 0 set to 2 and the
    `min(reach-room n, size - offset)` bytes of the value from the offset
    written at 33, the rest of the fresh zeros left, then `payload-make`.
  - one module loop, `reach-put-from`, writing byte `at + i` of a source to
    position `to + i` of a `Bbuf` for `i` below a count, each index under
    the two-guard form; both encoders build through it.
- **Check:** P5 and P6 read as §3 Step 1 predicts; Phases 138 and 139 run by
  hand green with the module counted.
- **Size:** M, about 110 lines, about 155 with §9's kinds 3 and 4.

### Step 3: the asker

- **Target:** `lib/protocol/shrednet/asker.chiral`, new. Imports
  `prelude/prelude`, `prelude/list`, `prelude/map`, `prelude/route`,
  `protocol/shrednet/beat`, `protocol/shrednet/mark`, `protocol/shrednet/reach-verb`,
  `protocol/shrednet/hop-table`; never `protocol/shrednet/holder`; it names no `hop-table` token whole (`E357`'s C3, its SPEC `:1094-1097`), nor does the holder.
- **Change:**
  - Constants, each a def with its source in a comment: `asker-bound` 4000
    (NDN's lifetime, FD-241; the bound's floor and its figure at `beat-canon-local`'s 4 ms, design §12), `asker-window` 16 (`E347`'s depth),
    `asker-room` 16 (entries per connection), `asker-size-limit` 2097152
    (Bitswap's block, FD-241).
  - `(data AskerView ((l CryptoForm)) (asker-view (mark (Mark l)) (verdict (MarkChecked l))))`.
  - `AskedEntry ((l CryptoForm) (r CryptoForm))`, one record: `mark (Mark l)`, `route (Route (Hop r))` (the route it was put by, §15), `link`, `view` (the lane's view: 0 off a bus, -1 on a bus until a lane opens), `spares (List I64)` (spare views in arrival order) and `shed (List I64)` (views this entry shed) (⚑ §17), `span` (its link's beat in ms), `n`,
    `h`, `seq` (its put order on the connection), `cursor`, `next` (the
    lowest offset never asked), `out (List (Pair I64 I64))` (each ask out as
    offset and the instant it was put), `landed` (the instant a part last
    landed, its put at first), `parts (List (Pair I64 Bytes))` (each
    accepted part's offset and room).
  - `AskedVec ((l CryptoForm) (p CryptoForm))`: `asked-vec-nil` and one arm
    per row, `asked-vec-local`, `asked-vec-tether`, `asked-vec-radio`, each
    `(link I64) (turn I64) (1 c (Connection l party-crypto-form socket-crypto-form <row>)) (1 tl (AskedVec l p))`.
  - `Asked ((l CryptoForm) (p CryptoForm) (r CryptoForm))`: `(asked (1 links (AskedVec l p)) (entries (Map (MarkDigest mark-crypto-form) (AskedEntry mark-crypto-form r))) (seq I64) (duplicate I64) (gap I64) (unmatched I64) (row I64) (link I64) (tail I64) (refused I64) (full I64) (gone I64) (unrecorded I64) (suspects (List (Pair I64 I64))) (passed I64) (spare I64) (stalled I64))`, its `r` the table's (§15). ⚑ *Said until 2026-11-22: `Asked` and `AskedEntry` without `r`, the entry without its route, no `unrecorded`; SN51, §15* ⚑ *Said until 2026-11-23: no `suspects`, `passed`, `spare` or `stalled`, and no `view`, `spares` or `shed` on the entry; §17*
  - Result sums, each carrying `Asked` and the table on every arm:
    `AskerPutR` (`asker-put-queued`; refusals `asker-put-held`,
    `asker-put-long`, `asker-put-over`, `asker-put-asked`,
    `asker-put-no-link`, `asker-put-pair`, `asker-put-full`), `AskerHeardR`
    (`asker-heard (done (Maybe (AskerView mark-crypto-form)))`),
    `AskerExpiredR` (`asker-expired (ended (List (Mark mark-crypto-form)))`).
  - `asker-new` at an empty vector and map, counters 0; `asker-close` closing
    each connection by `connection-close`, discarding what it hands back.
  - `asker-put`, and every asker def over the table but `asker-hear`, which fixes `v` at `mark-crypto-form` (§15), at `(HopTable node-link-crypto-form parcel-crypto-form B r v party-crypto-form g)`, generic in `B r v g` (`E381`'s seven, `docs/arcs/parts/shrednet-SN18.md:308`; `hop-table-link`'s type and the connection's party part as `k`, `E357` SPEC `:1046`, `:1057-1062`), the route's `r` among them: a
    `(Mark mark-crypto-form)`, its `(Route (Hop r))`, `now`, `Asked`, the
    table. In order: `hop-route-links` `none` answers `asker-put-held`;
    `route-next` of the links answering `rn-step` answers `asker-put-long`;
    `mark-size` above `asker-size-limit` answers `asker-put-over`; an entry
    at the digest (`m-lookup` under `mark-digest-cmp`) answers
    `asker-put-asked`; the row from `hop-route-pair`, dispatched to its call
    site; `hop-table-link` of the link, its `hop-table-link-none` answering `asker-put-no-link`, `span` its plan's beat by `beat-span k` under `beat-fixed k` and `beat-canon-local`'s span under `beat-free`; the connection at (link, row) from the vector, else
    `connection-open` over `(route-of link nil)` with `sf-opaque`,
    `sf-opaque`, `none`, whose `connection-open-no-link` answers
    `asker-put-no-link` and every other refusal `asker-put-pair`; `asker-room`
    entries already on that connection answers `asker-put-full`. Else the
    entry is inserted with `route` the route handed in, `link` the route's link, `cursor` 0, `next` 0, `landed` `now`, `span` as read, `seq` from
    `Asked`'s counter, and the connection's free slots are allotted (below).
  - Allotment, one def: while the connection holds fewer than `asker-window`
    asks out (summed over its entries by `m-fold`) and some entry on it has
    `next` below its part count (`max(1, ⌈size / room⌉)`), the slot goes to
    the oldest such entry with no ask out, else to the next such entry after
    `turn` in `seq` order; its ask at `next` is encoded by `enc-ask` at the
    row and put by `connection-put`, recorded in `out` at `now` whatever the
    put answers (decision 10), `next` advanced by the room, `turn` set to its
    `seq`. `connection-full` adds to `full`; `connection-gone` adds to `gone`
    and allots no further slot on that connection.
  - `asker-hear`, `(w n I64) (w h I64)`, the heard link, the heard `view` (`Heard`'s `peer`, ⚑ §17), a
    `(ReachVerb mark-crypto-form p n h)`, `now`, `Asked`, the table at `(HopTable node-link-crypto-form parcel-crypto-form B r mark-crypto-form party-crypto-form g)`, generic in `B r g` (§15). Any arm
    but `reach-give` adds to `refused`. For `reach-give d off room`: no entry
    at `d` adds to `unmatched` (A3); an entry whose `(n h)` differs adds to
    `row` (A4); a heard link other than the entry's `link` adds to `link` (A10); ⚑ §17: a nonzero `view` that `hop-table-view-failed` answers recorded on `link`, or one in `shed`, adds to `passed`; at an entry `view` of -1, a part at offset 0 from a view not in `suspects` opens the lane on it; any other view than the entry's adds to `spare`, at offset 0 enrolling it in `spares` once; then, for the lane's view, `off` below `cursor` adds to `duplicate`, above it to `gap`,
    the ask staying out (A2); `c = min(reach-room n, size - cursor)`, and a
    nonzero byte of `room` at or past `c` (`parcel-nonzero-at room c (blen room)`)
    adds to `tail` (A5). Else the part lands: `(off, room)` onto `parts`, the
    ask at `off` leaves `out`, `cursor` becomes `cursor + c`, `landed` becomes
    `now`. When `cursor + c` equals `size`, the entry is removed and joined:
    under `seal-bytes size`, one `bbuf-new` of `size`, each part's first
    `min(reach-room n, size - offset)` bytes written at its offset by the
    join loop, then `(asker-view mark (mark-check mark-crypto-form mark bytes))`
    answered in `done`. The size's refinement guard's false arm, unreachable
    after `asker-put`'s ceiling, joins the empty bytes, which `mark-check`
    answers `mc-short`. No `bcat` over parts. The verdict is cased before the view leaves: on `mc-mismatch` alone, `(hop-table-fail mark route view t)` over the entry's `mark` and `route`, the lane's `view` and the table, its three arms cased back to the table, `hop-table-fail-none` and `hop-table-fail-full` each adding one to `unrecorded`, `hop-table-fail-recorded` adding nothing; every other verdict calls nothing; the view answered unchanged (§15, R1 to R3). ⚑ §17: after the call, a promotable spare takes the lane and the entry stays, unanswered; with none it is removed and answered as stated; on `mc-held` the lane's (link, view) leaves `suspects`. *Said until 2026-11-23: `(hop-table-fail mark route t)`, the entry always removed.* Then the connection's free
    slots are allotted.
  - `asker-expire`, `now`, `Asked`, the table: each entry with `now - landed`
    above its bound, `(* (/ asker-bound s0) (max span s0))` with `s0` the span of `beat-canon-local`'s beat (4000 ms at a span of 4 or less, 1000 beats above it), is removed and its mark answered in `ended`, unless it holds a promotable spare, when its lane's view, if set, joins `shed` and `suspects`, `stalled` counts it, and the spare takes the lane (⚑ §17); each
    other entry whose ask at `cursor` is out with `now - put` above
    that bound has every ask in `out` put again in offset order on the entry's own connection, its `link` unchanged, each
    instant set to `now`. Then every connection's free slots are allotted.
    The comparison is strict: at exactly the bound nothing moves (A7). No expiry calls `hop-table-fail` (§15). ⚑ §17: last, `suspects` is pruned of every pair whose view `hop-table-view-live` answers closed.
- **Check:** P5 for the module; Phases 138 and 139 by hand.
- **Size:** L, about 220 lines, about 245 with §15's report, about 305 with §17's lane and spares.

### Step 4: the holder

- **Target:** `lib/protocol/shrednet/holder.chiral`, new. Imports
  `prelude/prelude`, `protocol/shrednet/mark`, `protocol/shrednet/reach-verb`,
  `protocol/shrednet/hop-table`; never `protocol/shrednet/asker`.
- **Change:**
  - `GivingVec ((l CryptoForm) (p CryptoForm))`, `AskedVec`'s form without
    `turn`; `Giving ((l CryptoForm) (p CryptoForm))`:
    `(giving (1 links (GivingVec l p)) (full I64) (gone I64) (refused I64))`.
    No room, no expiry, no give in progress (decision 11).
  - `HolderHeardR`, `(holder-heard (1 g …) (1 t …))`; `holder-new`;
    `holder-close`.
  - `holder-hear`, `(w n I64) (w h I64)`, the heard link, a
    `(HolderView mark-crypto-form p n h)`, `Giving`, the table at `(HopTable node-link-crypto-form parcel-crypto-form B r mark-crypto-form party-crypto-form g)`, generic in `B r g`: `hold-lookup`
    of the view's digest (Step 0's landed name); a miss answers both records
    unchanged and puts nothing (S1). On a hit, `enc-give` at the row over the
    held mark, its bytes and the view's offset; `none` puts nothing (S1). Else
    the connection at (heard link, row), opened on first use over
    `(route-of link nil)` with `sf-opaque`, `sf-opaque`, `none` (an open
    refusal adds to `refused`), and one `connection-put`: `connection-full`
    adds to `full` (S2); `connection-gone` adds to `gone`, and that
    connection is closed and leaves the vector.
- **Check:** P5 for the module; Phases 138 and 139 by hand.
- **Size:** M, about 80 lines.

### Step 5: the fixtures and the golden files

- **Target:** `tools/test/samples/e391/`, new. Every def `rvf-`; no
  `extern`; no `insecure`. Each subject prints one line per reading, then
  `done`, and judges nothing (`E347`'s subject form).
- **Change:**
  - `golden/`, fifteen files (§9 adds eight) written from decision 3's table by a separate
    script, never by the codec, their sha256 recorded in this step on first
    write: at each row, an ask for `mark-of "foobar"`'s digest at offset 0
    and at the row's asymmetric offset; and a give over the value `R`,
    `2 · room + 7` bytes with byte `i` equal to `i mod 251`, at offset 0, one
    room, and two rooms (its last part, 7 bytes). The ask's digest bytes are
    `E385`'s V1 line for `foobar`, `232 103 57 247 113 65 148 133` and 16
    zeros. The asymmetric offsets, multiples of the room with eight distinct
    little-endian bytes, the high byte under 128, derived by arithmetic in
    this run: at `(2048 8)` 506097522914229610 (`106 253 1 3 4 5 6 7`), at
    `(1024 8)` 506097522914229870 (`110 254 1 3 4 5 6 7`), at `(256 3)`
    506097522914230472 (`200 0 2 3 4 5 6 7`). The script re-derives them.
  - `codec.chiral`: rows C1, C2, D1 to D6, E1, E2 at each row, bytes printed
    as space-separated decimals.
  - `asker.chiral`: rows A1 to A10 and X1 (A10 the link test, K16's red set), a table with one stream link over
    a socketpair it opens and closes and a tether link over a second, for A7's tether case (the makers take a `Sock`), the holder's
    parts hand-encoded by `enc-give` and handed to `asker-hear` directly, the
    puts read back from the link's outbox by `node-link-frame`.
  - `holder.chiral`: rows S1 to S3, the asks hand-encoded by `enc-ask`, the
    puts read back by `node-link-frame` and decoded by `node-link-tail` and
    `node-link-hear` on a second table.
  - `wire.chiral`: W1, two tables over a socketpair driven by
    `hop-table-wake` at chosen `now`, `E357`'s wire subject form. `relay.chiral`:
    W2 and W3, three tables, each holder's frames from `node-link-frame`
    handed to the asker's one link by `node-link-tail` and `node-link-hear`,
    and the asker's frames to both holders, which is what a bus delivers to
    each of its readers (`.planning/REACH-MODEL.md:34`); `E357`'s gate owns
    the `nl-bus` arm itself.
  - `n1-asker.chiral` and `n1-holder-r.chiral` with its accept twin
    `n1-holder-a.chiral`: the asker imported alone, loading and running to
    42; the same calling `holder-hear` without the holder's import; the twin
    with it.
  - `n2-bcat.chiral`: the asker's join with a `bcat` fold over parts, read
    only by the census walk under mutant K9, never compiled.
- **Size:** M, about 200 lines over ten files and fifteen golden files, twenty-three with §9's; ⚑ about 230 with §15's rows, and about 380 over eleven files with §17's `bus.chiral`, still one commit.

### Step 6: the judge

- **Target:** `prog/gate-reach-verb.chiral`, new.
- **Change:** a raw entry module, entry `gate-reach-verb-main`, on
  `prog/gate-mark.chiral`'s form as `E385`'s Step 5 writes it: imports
  `prelude/prelude`, `prelude/list`, `prelude/string`, `ports/ports`,
  `runtime/proc`, `evidence/expect`, `evidence/gate-judge`, `surface/sexp`;
  no `protocol/` module, no `extern`, `str-sub`, `bslice` or `insecure`;
  names `grv-`; a header listing inputs, rows and mutants. Inputs on stdin:
  `cc <path>`, `scratch <dir>`, `set base <dir>`, `mut <K> <dir>` per module
  mutant, `golden <path>` per file, `walk base <path>` and `walk K9 <path>`,
  `mode full`. Each subject blob compiles and runs as a child through
  `gj-run-argv`; goldens are read from the files, never computed. Every row
  of §4 is a function of one set; the base set reads every row ok; under
  `mode full` each mutant set is first checked to differ from the base set's
  sources, then its whole red set compared with §4's table. N2 reads
  `asker.chiral`'s forms by `read-all-forms` and counts `bcat` atoms in it:
  zero. One line per row and per mutant; exit 0 only when every row is ok
  and every red set matches.
- **Size:** L, about 320 lines; ⚑ about 380 with §15's and §17's rows.

### Step 7: the front end

- **Target:** `tools/test/reach-verb.sh`, new.
- **Change:** `tools/test/mark.sh`'s form (`E385` Step 6): `CC` from
  `CHIRALITY_COMPILE`, else `bin/chirality-bin`; `judge.sh` sourced;
  `JUDGE="$REPO/prog/gate-reach-verb.chiral"` on one line; a `set_of LIB DIR`
  helper resolving each subject over `<lib>:$REPO/prog` and appending its
  `compile-main`; a `mutant LABEL FILE NEEDLE REPL` helper over a scratch
  copy of `lib/` with `route.sh`'s `edit` (`tools/test/route.sh:46-54`), §4's
  module mutants its calls. W1's socketpair and the relay run inside one
  subject process each. The judge built with
  `judge_build "$JUDGE" gate-reach-verb-main` (`tools/test/judge.sh:51`) and
  run last, its lines on stdin. No `timeout` and no stderr file: every
  deadline is the judge's (`records/author-calls.md:546`, `:547`).
- **Size:** M, about 110 lines.

### Step 8: the phase line

- **Target:** `tools/test/run-tests.sh`.
- **Change:** `run_phase 178 "the verbs: ask and give, one part per ask, the asker's window and bound, the holder silent on a miss (E391)" reach-verb.sh`
  after the last `run_phase` line, found by name; the patch cut against the
  index's copy and staged by `git apply --cached`, `E385` Step 7's procedure,
  so no other lane's hunk enters it.
- **Size:** S, one line.

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]]: build-new, test, promote, generations from the same
> blob until two consecutive agree, a non-empty check before every `cmp`, a stop
> at `C4`. A comment-only edit counts. Steps 2, 3, 4 and 6 touch leaves outside
> the compiler closure (§2's closure row), so the promoted binary compiles
> them and nothing is promoted (`docs/definitions/working-discipline.md:23`,
> `:72`); the build confirms it by finding no `reach-verb` label in the
> resolved `prog/compiler.prog` blob. The stage changes `lib/`, `prog/` and
> `tools/` and runs the suite, so it runs as the one gate stage live
> (`docs/decisions/decision-dispatch-cadence.md:56-60`), one lib-touching
> build in flight.

## 4. Conformance gate

- **Baseline:** no verb exists and no phase reads one; Phase 178 is absent.
- **Expected:** Phase 178 prints every row ok on the base set and each mutant's red set as pinned below. Each row's expected line is predicted from the design and §3; P8 measures every red set before Step 7 and the measured set replaces the prediction. Every row is in at least one predicted red set (`records/author-calls.md:549`).

  The rows, the design's (`:395-420`) with the SPEC's additions marked +:

  | row | form | expected |
  |---|---|---|
  | C1 | `enc-ask` then `reach-verb` at each row, offsets 0 and the asymmetric offset | byte-equal to the golden ask; decodes to `reach-ask` with the same digest and offset |
  | C2 | `enc-give` over `R` at offsets 0, one room, two rooms, at each row | byte-equal to the golden give; decodes to `reach-give`, the room's first `min(room, size - offset)` bytes `R`'s and the rest zero |
  | D1 | every kind byte 0 to 255 over an otherwise valid ask at offset 0 at each row | 1 `reach-ask`, 2 `reach-give`, 3 `reach-ask-signpost`, 4 `reach-mark` (bytes 33 to 66 zero hold no wire mark, §9), every other `reach-kind <k>` |
  | D2 | a digest with byte 8 set to 1 | `reach-digest` in both kinds |
  | D3 | an offset of room + 1, and one with byte 32 at 128 | `reach-offset` in both kinds |
  | D4 | an ask with byte 33, and one with byte `n - 1`, set to 1 | `reach-tail` |
  | D5 + | an open-built payload of 0 B and of `n + 1` B at `(256 3)` | `reach-kind -1`, the child exiting 0 |
  | D6 + | kind 7 with a bad digest; kind 1 with a bad digest and a bad offset | `reach-kind 7`; `reach-digest`: the tests run in decision 3's order |
  | E1 + | `enc-ask` at an offset of room + 1; a 23 B open-built digest | `none` both |
  | E2 + | `enc-give` at an offset of `size`, of `size + room`, of room + 1; over bytes one short of `mark-size`; over a value of size 0 at offset 0 | `none` four times; the last a payload of kind 2 and zero room |
  | A1 | values of size 0, one room, one room + 1, seven rooms, asked and given in order | each `mc-held`, the bytes equal to the value |
  | A2 | a part replayed below the cursor; a part one room above it | dropped; `duplicate 1`, `gap 1`; the value then completes `mc-held` |
  | A3 | a give for a digest with no entry | dropped, `unmatched 1` |
  | A4 | an entry at `(2048 8)` handed a give at `(1024 8)` | dropped, `row 1` |
  | A5 | a last part with a nonzero byte past its count | dropped, `tail 1` |
  | A6 | one content byte changed in one part | `mc-mismatch`, the view's mark the put mark (§11) |
  | A7 | on the stream link (`span` 4): a cursor's ask at `put + 4000` and `put + 4001` with a part landed at `put + 3000`; an entry with none landed at `put + 4000` and `put + 4001`; the same two on the tether link (`span` 64) at `put + 4001`, `put + 64000` and `put + 64001`, its part landed at `put + 48000` | nothing at 4000; the asks from the cursor put again at 4001; the second entry ended at 4001, its mark in `ended`; on the tether nothing at 4001 or 64000, the re-put and the end at 64001 |
  | A8 | `asker-put` of a two-step route, a `hop-held` route, a mark of 2097153 B, a second put of one digest, a seventeenth entry on one connection | `long`, `held`, `over`, `asked`, `full` in turn; a mark of 2097152 B queued |
  | A9 | a value of 40 parts; then a second entry on the same connection | 16 asks at offsets 0 to 15 rooms, then one per landing; the second entry's put sends nothing, and the next four asks after it are its offset 0, the first's 16 rooms, its one room, the first's 17 rooms |
  | A10 + | a value of two parts put on link 1: its first part heard on link 2 with the value's bytes, then with one byte wrong; the first part heard on link 1 at `put + 3000`; `asker-expire` at `put + 4001`; the second part heard on link 2, then on link 1 | the three link-2 parts dropped, `link 3`, none moving the cursor or `landed`; the re-put ask read back from link 1's outbox; both link-1 parts land and the value completes `mc-held` |
  | X1 + | `asker-window` against `node-link-plan-local`'s depth | equal, 16 |
  | S1 | an ask for an absent digest; one at the held size and past it; offset 0 of a held value of size 0 | nothing put three times; one part put for the last |
  | S2 | two asks for one part on one link; an ask heard while the connection's source holds 16 | two parts put; nothing put, `full 1` |
  | S3 | asks at offsets 0 to 39 heard 16 at a time as the source drains | 40 parts in ask order, one each; `Giving` holds connections and counters alone |
  | W1 | two tables over a stream, at each of `(2048 8)` and `(1024 8)`, the value `R` (three parts) | ask, give, `mc-held` |
  | W2 | the relay with two holders of one value | one `mc-held`; parts accepted equal to the part count; every other part `duplicate`; `gap 0` |
  | W3 | the relay with one holder sending one wrong byte | `mc-mismatch` |
  | N1 | `n1-asker`; `n1-holder-r`; `n1-holder-a` | the first and the twin run to 42; `n1-holder-r` refused at load with P7's line |
  | N2 + | `bcat` atoms in `asker.chiral` | 0 |

  Mutants, the design's nine (`:416-420`) and the SPEC's, K25 and K26 and A7's third case stated in §7:

  | mutant | edit | breaks | red set (predicted) |
  |---|---|---|---|
  | K1 | `reach-verb`: the kind-0 refusal dropped (kind 0 read as an ask) | a zero payload read as an ask | D1 |
  | K2 | `reach-verb`: the ask-tail test dropped | trailing data | D4 |
  | K3 | `asker-hear`: the count taken as `reach-room n` without `size` | the short last part | A1, A5, W1, R1, R2, R3 (`R`'s 7 B last part never brings the cursor to `size`, so W1 ends with no verdict and R1 to R3 with no call; §15, §16), ⚑ R4 to R7 (each holds an `R` entry, which ends with no verdict; §17) |
  | K4 | `asker-hear`: the cursor test dropped | duplicates and gaps accepted | A2, W2, ⚑ R4, R6 (a promoted spare's earlier answer lands above its new cursor; §17) |
  | K5 | `asker-hear`: the zero test past the count dropped | a storage channel in the tail | A5 |
  | K6 | `holder-hear`: every part from the view's offset put | amplification | S2, S3, ⚑ R4, R5, R7 (one ask draws every part: R4's counts move, and R5's and R7's silent member serves the whole value from its one answer; §17) |
  | K7 | the allotment's `asker-window` test dropped | the window | A9 |
  | K8 | `asker-expire`: `>` made `>=` at the re-put | the bound's edge | A7 |
  | K9 | the walk list gains `n2-bcat.chiral` | a quadratic join | N2 |
  | K10 + | `reach-verb`: the high-bit test on the offset dropped | a negative offset | D3 |
  | K11 + | `reach-verb`: the length test dropped | a read past a short payload | D5 |
  | K12 + | `enc-ask` and `enc-give`: the offset's two words swapped | byte order | C1, C2, W1 (its ask at one room reads `room · 2^32`, past the size, and the holder is silent), R1, R2, R3 (the same silence: no verdict, no call; §15), ⚑ R4 to R7 (the same silence; §17) |
  | K13 + | `enc-give`: the test against `mark-size` dropped | an offset outside the value | E2, S1 |
  | K14 + | `asker-expire`: the no-progress end dropped | an ask that draws nothing never ends | A7 |
  | K15 + | `asker-put`: the ceiling test dropped | the mark cap | A8 |
  | K16 + | `asker-hear`: the link test dropped | a part from another link joins the entry | A10 |
  | K17 + | `reach-verb`: `mark-digest-of (parcel-copy 24 b 1)` replaced by `(some (the (MarkDigest mark-crypto-form) (mark-digest (parcel-copy 24 b 1))))` | a digest with a nonzero tail accepted | D2, D6 |
  | K18 + | `reach-verb`: the digest test moved before the kind test | decision 3's order | D6 |
  | K19 + | `enc-ask`: the room-multiple test dropped | an ask no holder answers | E1 |
  | K20 + | `asker-hear`: the `unmatched` count dropped | a give with no entry dropped uncounted | A3 |
  | K21 + | `asker-hear`: the row test dropped | a part at another row joins the entry | A4 |
  | K22 + | `asker-hear`: `(mark-check mark-crypto-form mark bytes)` → `(mark-check mark-crypto-form (mark-of bytes) bytes)` | the verdict not bound to the asker's own mark | A6, W3, R1, R2, R3 (every verdict `mc-held`, so no call; §15), ⚑ R4, R6 (the liar's lane `mc-held`, no promotion; §17) |
  | K23 + | `asker.chiral`: `asker-window` 16 → 15 | the window drifts from the depth | X1, A9 |
  | K24 + | `asker.chiral` gains `(import "protocol/shrednet/holder")` | the import narrowing | N1 |

  Each needle is written once in Steps 2 to 4's text so `edit` applies; a needle matching other than once is fixed in the step before Step 7.
- **Named phase:** Phase 178, `tools/test/reach-verb.sh`, judged by `prog/gate-reach-verb.chiral`.
- **Mutant:** K1 to K24 above, K25 and K26 (§7), K27 to K38 (§9), K39 (§11), K40 to K43 (§15), K44 to K52 (§17), each run by the phase; K9 over the walk, the rest over a scratch `lib/`.
- **Done when:** the suite is green with Phase 178 reading every row ok and every red set matching the table as P8 measured it,
  and Phases 116, 138, 139, 159 and 174 unchanged in verdict (138's and 139's counts move by the three modules; 174's exempt literal moves to 12 by §9's Step 2a).

## 5. Residue and links

- **Deliberately unbuilt:**
  - A give over more than one node, the reply block in the ask's tail (2015,
    991 and 223 B), and a forwarder joining duplicate asks: `shrednet/SN49`.
  - The chunked mark, a part verified alone, the sibling path a give carries
    and resuming at another holder: `shrednet/SN32`, a revisit of this codec. A record keeping a later fetch off a way whose give failed `mark-check`: `shrednet/SN18`'s router (`E381`), design decision 14, §11.
  - The sealed payload: `shrednet/SN30`.
  - Gated holdings: `shrednet/SN27`, `shrednet/SN22` (decision 13).
  - Kept constructors for `HolderView`, `ReachVerb` and the give part:
    `enforcement/N54` (decision 16); D5 and E1's open-built forms stand
    until then.
  - The `nl-bus` arm under the verbs: W2 and W3 relay frames; the bus's own
    delivery is `E357`'s gate.
  - A connection idle after its last entry stays open until `asker-close`;
    its count is bounded by the table's links.
  - The in-order window's ARQ precedent and Bitswap's duplicate-block measurement: owed `research`, unpinned. BitTorrent clients'
    handling of a block no request asked of that peer (design §10 residue 2): FD-249 (`records/findings.md:6945`), §11.
  - A failed allocation in the join traps: `errors-as-values/EV19`. A linear
    connection dropped through a `(_ …)` arm: `checker-core/CK32`.
- ⚑ **Said until 2026-11-22 that this SPEC adds no link test**, leaving to a
  revisit of `shrednet/SN17` whether the asker drops a part from a link other
  than its entry's: decision 4 named the digest, the row and the cursor, so
  a part at the cursor from any adjacent link joined an entry another link
  serves and decision 14's liar limit reached every adjacent link. Revisit
  SN-26 settled it (design §10): a part is accepted only from its entry's
  link, on a bus the bus link, fixed at the put, a re-put on its own
  connection. Step 3 counts a drop in `link`; A10 and K16 hold it.
- **Follow-on:** Step 0's prerequisites, each owned elsewhere: `E385`'s
  SN-25 text adding `mark-digest-cmp` (design residue 2, in its SPEC, its re-audit and build owed), and `E381`'s design
  re-audit after SN-24 (design residue 1, PASS), then its SPEC, now a draft, its audit and its build.
  `E397`'s W1 reads `asker-bound`, still 4000, and waits on this build. Revisit SN-28 counted the bound in
  beats (design §12, this SPEC §7); `SN19`'s re-audit moved decision 3's cites into design §8 (`shrednet-SN19.md:489-495`).
- **Related:** [[arcs/shrednet-arc]] `SN17`, `SN12` (`E358`), `SN16`
  (`E385`), `SN18` (`E381`), `SN7` (`E357`), `SN8` (`E351`), `SN9` (`E347`),
  `SN10` (`E354`), `SN40` (`E394`), `SN41` (`E342`), `SN1` (`E341`), `SN19`
  (`E397`), `SN20`,
  `SN22`, `SN27`, `SN30`, `SN32`, `SN45`, `SN47`, `SN49`;
  [[banks/attack-position]]; FD-241, FD-238.

## 6. SPEC audit, 2026-11-22

**PASS, text-level, after twenty FIXes**, each in place, so lines 1 to 546 keep their numbers
and the citations into them (`:38`, `:134-136`, `:237`, `:528-535`) hold. No author-tier FLAG.
Read at `35f32344` and the working tree against the pack bundle for `E391`, design §10 and §11
(`docs/arcs/parts/shrednet-SN17.md:735-881`), `E385`'s SPEC after SN-25, `E381`'s design after
SN-24 and its §9, `E357`'s SPEC after SN-23, `E354`, `E355`, `E347`, `E394` and `E397`. Nothing
was compiled or run: builds and probes are on hold on this VM.

- **Citation truth.** FIXed: §2's opening (`E385` and `E357` in draft, `E381`'s design PASS and
  its SPEC a scaffold, `E397` audited); the comparator row, which read `mark-digest-cmp` absent
  where SN-25 states it (`E385` SPEC `:610`, `:658`); the hold row, which read `held` at `k`
  where SN18 §9 settles `HopTable ((l) (p) (B) (r) (v) (k) (g))` and the hold at `v`; four
  refusal arms of `ConnectionOpenR`, not five (`E357` SPEC `:192`); `E357`'s row F at `:196`;
  `SN18`'s router lines `:339-359`; the design's mutants nine, not eight.
- **Code-forces honesty.** Every target the SPEC names was opened at its cited text. FIXed:
  `asker-put` generic in the table's seven parameters; the holder's table at `v` =
  `mark-crypto-form`; Step 0 re-reads `HopTable`'s parameters and waits on `E385`'s build with
  O1 to O3 green and on `E381`'s SPEC audited and built. X1 cases `NodeLinkPlan`'s `depth`
  directly and reads none of the link plan query an `SN7` revisit was adding at this audit.
  `reach-put-from` and `hold-lookup` added to the name grep; none has a site.
- **Plan sizing.** Each step is one commit; Steps 2, 3, 4 and 6 carry the build rule's leaf
  reading; Phase 178 is free (`run_phase` ends at 165, `E383` claims 177, `E397` 179).
- **Gate soundness.** FIXed: K10 was equivalent, since the sign guard `(<i off 0)` refused
  every offset the high-bit test refuses; the guard's unreachable arm now answers
  `(reach-kind -1)`, so dropping the test turns D3. FIXed: D2, D6, E1, A3, A4, A6, X1, W1, W3 and
  N1 had no run mutant while §1 and the prior art claimed one on every row; K17 to K24 and W1
  in K12's set cover them. FIXed: P4 named `E355`'s budget check as a call, where `E355` is a
  judge over the field table (its Phase 153); P4 now reads each parcel's length as
  `parcel-length n h`. P2 names the cap.
- **Residue.** Every `E#` named is minted. BitTorrent's unrequested-block handling (design §10
  residue 2) joins the owed research.

**Step 1's probes**, each stated with its reading: P1 to P4 are design §9's four, P5 to P8
the SPEC's. FIXed in P1: with `s` sources sharing a tether the 16th part waits about `16s + 2`
beats, so the first ask past the bound comes at 4 sources (4,224 ms), where design §8's named
limit reads about 63; the measured `s` goes to the session beside §8's figure.

**Owed before the build lands**, through `tools/contain/contain.sh` when builds resume: P1 to
P8; the golden files and their sha256 (Step 5); N1's refusal line from P7; every red set from
P8, K17 to K24 among them. The build waits on `E385` (SN-25's text built, Phase 174) and on
`E381` (its SPEC written, audited and built).

## 7. Revisit SN-28, 2026-11-22: the bound in the link's beats

⚑ **Said until 2026-11-22 that the bound is 4000 ms from an ask's put on
every link**, `asker-expire` comparing `now - landed` and `now - put` with
`asker-bound` alone. §6's P1 fix found design §8's arithmetic wrong: a full
window waits 16 turns of the holder's source, so a tether's asks aged out at
4 sources sharing it (4,224 ms) and at one source at `k` 8 (4,608 ms).
Revisit SN-28 (design §12, `docs/arcs/parts/shrednet-SN17.md:883-1036`)
counts the bound in the entry's link's beats: 1000 beats, never under 4000
ms, so an ask ages out only at 63 sources or more on every link. Counting
from the frame written was weighed and refused there: it removes the asker's
wait alone, and the write instant is the driver's.

**What moved here,** each edit in place, lines 1 to 589 still numbering 589,
so every citation into them holds (`:38`, `:85`, `:134-136`, `:232-235`,
`:237`, `:528-535`, `:539` among them):
- the status, now `draft` for a re-audit;
- §1's deliverable (`:34-35`) and chosen shape (`:48`);
- §2's instant row (`:85`), now reading the link's beat by `hop-table-link`
  and `beat-span` at the put, the window row's starved entry (`:86`), the
  name row's `asker-bound` (`:90`); the prior art (`:113-114`);
- Step 0's re-read list (`:141`); P1 (`:161`), its expected ages at design
  §12's bound;
- Step 3's imports (`:234`, `protocol/shrednet/beat`), the constant's comment
  (`:237-238`), `AskedEntry`'s `span` (`:242`), `asker-put`'s
  `hop-table-link` (`:267`) and `span` (`:272`), `asker-expire`'s bound
  (`:300-305`);
- Step 5's tether link in `asker.chiral` (`:354-355`); A7's tether case
  (`:459`); the mutant lines (`:473`, `:504`), naming K25, K26 and A7's third case; the follow-on (`:539-540`).

**The bound at `asker-expire`:** `(* (/ asker-bound s0) (max span s0))`,
`s0` the span of `beat-canon-local`'s beat (4) and `span` the entry's, read
once at `asker-put`. It is 4000 ms at a span of 4 or less and `1000 · span`
above it: 64,000 ms at `k` 6, 256,000 ms at `k` 8. `asker-bound` stays 4000,
so `E397`'s W1 (`2W` at or below it, 4000 and 4000) holds as written, and
every link's bound is at least it.

**A7, a third case.** On a stream link under `(node-link-plan (beat-fixed 0)
16 256 8 0)` (span 1), the open plan constructor `E397`'s link 4 uses
(`docs/elements/specs/E397-forwarding-heard-hop-sent-on-SPEC.md:196`), with
a part landed at `put + 3000`: nothing at `put + 1001` or `put + 4000`, the
re-put at `put + 4001`. The fixture opens a third socketpair for it.

**Mutants added:**

| mutant | edit | breaks | red set (predicted) |
|---|---|---|---|
| K25 | `asker-expire`: the bound read as `asker-bound` alone, the span dropped | a tether's asks age out at the 4000 ms of a local link | A7 (the tether case moves at `put + 4001`) |
| K26 | `asker-expire`: `(max span s0)` read as `span`, the floor dropped | a link faster than the local beat ages out under 4000 ms | A7 (the span-1 case moves at `put + 1001`) |

**Residue.** A `pipeline-audit` SPEC re-audit of this section and the lines
it moved, with the design's re-audit of §12; the status stays `draft` until
both pass. P1's ages are owed with the other probes through
`tools/contain/contain.sh` when builds resume. `SN19` decision 3's cites into
design §8 (`:600-605`, `:603-608`) and its slow-link clause, now a regime at
63 sources or more, are named for `SN19`'s and `E397`'s next revisit; `W` and
W1 hold. The catalog row's *"older than 4000 ms"*
(`docs/elements/catalog.md:822`) goes to the session with design §6's copy.
A retransmission timer from a measured round trip (RFC 6298) is owed
`research`. Nothing under `lib/` or `prog/` changed.

## 8. SPEC re-audit of §7, 2026-11-22

**PASS, text-level, after seven FIXes**, each an in-line edit, so lines 1 to
650 keep their numbers and the citations into them hold (`E381` SPEC row Q's
`:72`, `:137`, `:322`; `E397`'s `:134-136`, `:237`, `:539`; design §12's
`:85`, `:161`, `:242`, `:267`, `:301`, `:638-639`). No author-tier FLAG.
Read at `6cbe65ac` and the working tree against the pack bundle for `E391`,
design §12 and §13 (`docs/arcs/parts/shrednet-SN17.md:883-1099`), `E357`'s
SPEC after SN-23 and SN-27 (§11, §12), `E347`'s, `E381`'s draft, `E385`'s
§7 and `E397`'s after SN-29. Nothing was compiled or run: builds and probes
are on hold on this VM.

- **The bound.** `(* (/ asker-bound s0) (max span s0))` at 4000 and `s0` =
  `beat-span 2` = 4 (`E347` SPEC `:154`, `:160`) is `1000 · max(2^k, 4)` ms,
  design §13's reading: 4,000, 64,000 and 256,000 ms at `k` 2, 6 and 8, and
  4000 ms at `k` 1 and 0. P1's figures recompute (18 · 64 = 1,152; 66 · 64 =
  4,224; 258 · 64 = 16,512; 16 · 63 + 2 = 1,010 and 1,010 · 64 = 64,640).
  A7's three cases and K25, K26 move as §7 says: K25 moves the tether case
  alone at `put + 4001`, K26 the span-1 case alone at `put + 1001`, the
  stream case unmoved by either. `max` and `/` are prelude defs
  (`lib/prelude/prelude.chiral:62`, `:179`). The span-1 case is design §13's
  `k` 0 case, `beat-span 0` = 1; its open plan constructor is `E397`'s link
  4 form at `:196`, which holds after SN-29.
- **`hop-table-link`.** `E357` SPEC `:198` and `:1046-1056` give the four
  arms, each stream, tether or bus arm with its plan, `hop-table-link-none`
  for an absent or closed id, the table back on every arm; `asker-put` reads
  it once (`:267`) and records `span` (`:242`, `:272`).
- **Citation truth.** FIXed: §2's opening, where `E357` read in draft under
  SN-23 alone (it is audited after SN-23 and SN-27, its §12), `E381`'s SPEC a
  scaffold (it is written, in draft) and `E397` audited (revisited by SN-29);
  the hold row, which now cites `E381`'s draft lookup `hop-table-held`
  (`E381` SPEC `:80`, `:186`, `:207-208`) beside the placeholder Step 0
  replaces; row `:81`'s cite of `E397`, whose `:175` is now the inbound
  read and whose destination arm sits at `:173`, `:180`; X1's row, which read
  `SN7`'s link query as in flight where SN-27 landed it; §5's follow-on,
  `E381`'s SPEC a draft and `SN19`'s cites into design §8 moved by its
  re-audit (`shrednet-SN19.md:489-495`).
- **Code-forces honesty.** FIXed: Step 3 made `asker-put` generic in the
  table's `l p B r v k g`. `hop-table-link` takes the table at
  `node-link-crypto-form` and `parcel-crypto-form` (`E357` SPEC `:1046`),
  and a sum carrying a connection binds its party part as the table's `k`
  (`:1060-1062`), while `AskedVec` and `GivingVec` store each connection at
  `party-crypto-form` (`:250`). So the asker's defs over the table take it at
  those two constants and `k` = `party-crypto-form`, generic in `B r v g`,
  and the holder's at `v` = `mark-crypto-form` beside them, generic in
  `B r g` (`:260`, `:322`, row `:81`). `E357` row Q's subjects and `E397`'s
  instantiate `v` and `k` the same way. FIXed: Step 3's target names no
  `hop-table` token in the asker or the holder, which Phase 159's C3 counts
  over every module under `lib/protocol/shrednet/` (`E357` SPEC
  `:1094-1097`).
- **Plan sizing.** Unchanged: each step one commit, the build rule's leaf
  reading at Steps 2, 3, 4 and 6. Phase 178 stays free: `run_phase` ends at
  165, and only this SPEC and `records/shrednet.md:245` name it.
- **Gate soundness.** Every row keeps a run mutant: §6's K10 and K17 to K24
  fixes hold at `:202`, `:493-500`; A7 holds three cases and K8, K14, K25,
  K26 each move one. No row's reading moves under the FIXes above.
- **Residue.** Every `E#` named is minted. §7's residue: design §12's
  re-audit passed (§13); the catalog row's re-spell landed and matches
  design §6 (`docs/elements/catalog.md:822`); `SN19` decision 3's cites
  moved in its re-audit. RFC 6298's measured round-trip timer stays owed
  `research`, with the ARQ precedent and Bitswap's duplicate-block
  measurement.

**Prior art.** No new fork. FD-241's pins stand as §2 and design §12 read
them; the table's instantiation follows `E357`'s own parameter rule and is
no published-practice question.

**Owed before the build lands**, through `tools/contain/contain.sh` when
builds resume: P1 to P8, P1's ages at design §12's bound among them; the
golden files and their sha256 (Step 5); N1's refusal line from P7; every red
set from P8, K25 and K26 among them. The build waits on `E385` (SN-25's text
re-audited and built, Phase 174) and on `E381` (its SPEC audited and built,
`hop-table-held` or its landed name recorded at Step 0).

## 9. Revisit SN-34, 2026-11-22: kinds 3 and 4 in this codec

⚑ **Said until 2026-11-22 that the codec reads two kinds**, byte 0 neither 1
nor 2 answering `(reach-kind k)` (`:199`), its data, decoder and gate this
element's alone. `shrednet/SN21`, minted `E402`
(`docs/arcs/parts/shrednet-SN21.md`, audited), puts the fourth verb into
`ReachVerb` and `reach-verb` by its decision 12 (`:282`, Fork C's C1 at
`:215-220`): kind 3 asks by a party digest, offset and tail zero; kind 4
answers with the party digest, offset zero, the signpost's 34 B wire mark at
33 to 66 and zeros; one refusal arm, `reach-mark`. As written there the kinds
landed at `E402`'s build after this one, editing this element's data and
decoder and moving D1 in the same commit, which `E394`'s append precedent
does not cover (its residue 6, `:475-484`). Revisit SN-34 (design §14,
`docs/arcs/parts/shrednet-SN17.md`) settles it: this element builds kinds 3
and 4 itself.

**The shape.** (a) `E402` edits `reach-verb.chiral` after this element
lands: D1 reads 3 and 4 as `reach-kind` at this landing and turns red at
`E402`'s commit, so this gate holds only until another element rewrites its
data and its row. (b) This element builds them: each gate holds as it lands,
and no element edits another's data. (b) is taken. Kind 3's digest test is
`party-digest-of` and kind 4's mark is `dec-mark` (`SN21` decisions 3 and 4,
`:273-274`), so both land here, `enc-mark` beside `dec-mark` so one wire
form's two directions share one gate, all three appended to `E385`'s
`mark.chiral` on `E394`'s precedent
(`docs/elements/specs/E394-connection-skeleton-one-unrestricted-record-SPEC.md:167-200`).
The two encoders kinds 3 and 4 need land here too, so `E402` writes nothing
into this module and imports it whole. The layouts, names and refusal stay
`SN21`'s decisions 3, 4, 12 and 20; which build carries them is what moved.

**What moved here,** each edit in place, lines 1 to 724 still numbering 724,
so every citation into them holds (`:28-32`, `:76`, `:85`, `:185-216`,
`:237-305`, `:283-302`, `:312-330`, `:445` from `SN21`; `:72`, `:137`, `:322`
from `E381`; `:134-136`, `:237`, `:539` from `E397`):
- the status, now `draft` for a re-audit;
- §1's deliverable (`:26`) and chosen shape (`:48`);
- Step 0's base (`:133`): `E394`'s exempt literal at 8, and `E385`'s SPEC
  naming Step 2a's appends;
- Step 2's target (`:174`), `ReachVerb`'s arms (`:189-191`), the kind test
  (`:199`), the size (`:228`); Step 5's golden count (`:340`);
- D1 (`:445`), now at offset 0, kind 3 reading `reach-ask-signpost` and kind
  4 `reach-mark`; the mutant line (`:504`); done-when (`:506`).

### Step 2a: the wire mark and the party digest (one commit, before Step 2)

- **Target:** `lib/protocol/shrednet/mark.chiral` (`E385`'s), appended after
  `E394`'s text, and one line `(import "memory/buf")` beside the module's four imports (`E385` SPEC `:185-188`), since the two byte loops below call `bbuf-new`, `bbuf-put` and `seal-bytes` (`lib/memory/buf.chiral:59-60`, `:68`) and no import of the module reaches them; `prog/gate-mark.chiral` (`E385`'s), one literal.
- **Change:** three defs at their fixed forms, `SN21` decisions 3 and 4:
  - `enc-mark`, `(-> (Mark mark-crypto-form) (Maybe Bytes))`: `none` when
    the digest's bytes are not 24 long (an open-built digest, never
    truncated); else 34 fresh zero bytes from `bbuf-new` under `seal-bytes`, as `enc-ask` writes, with byte 0 `1` by a case over the algorithm arm,
    bytes 1 to 24 the digest's as `mark-digest-bytes` gives them, bytes 25 to
    32 the size by `mark-digest-word`, byte 33 `1` by a case over the
    chunking arm.
  - `dec-mark`, `(-> Bytes (Maybe (Mark mark-crypto-form)))`, in this order,
    each test before the read it guards, each refusal `none`: a length other
    than 34; byte 0 other than 1; bytes 1 to 24, copied out by a module loop
    on `parcel-copy-fill`'s pattern (no `bslice`, so Phase 116 gains no
    row), refused by `mark-digest-of`; the size
    `(bor (shl (unpack-u32 b 29) 32) (unpack-u32 b 25))` guarded `(<i n 0)`,
    one guard that refuses a size at or past 2^63 and proves the refinement,
    `mark-make`'s form; byte 33 other than 1. Else
    `(some (mark fnv1a-64 d n ch-whole))`.
  - `party-digest-of`, `(-> Bytes (Maybe (MarkDigest party-crypto-form)))`:
    `mark-digest-of` of the bytes, its `some` re-wrapped at
    `party-crypto-form` by `mark-digest-bytes` and the `the`-annotated
    constructor, its `none` answered. No parse generic in the index.
  - The copy loop's name is fixed at implement time under Phase 139, as
    Step 3's result sums are.

  The text repeats no needle of `E385`'s §4 and §7 or `E394`'s M1 to M4: its
  length test spells 34 and never `(case (=i (blen b) n)`, and it calls
  `mark-digest-of` and never spells `(case (mark-tail-zero-from b mark-word-width)`; its import line is not K7's needle `(import "prelude/fnv1a")`, which still matches once.
  In `prog/gate-mark.chiral` the exempt literal moves from 8 to 12 and its
  header line says twelve: one pattern atom in each of `enc-mark`'s two
  cases, and the two atoms of `dec-mark`'s one construction. One commit,
  both files; before it Phase 174 reads every row ok and each red set as
  pinned, and Phases 116, 138 and 139 stay green.
- **Check:** P9 below.
- **Size:** S, about 45 lines added, 2 changed.

### Step 2, continued: kinds 3 and 4

- `reach-verb`, past the kind test admitting 1 to 4, kinds 3 and 4 in
  decision 3's order: kind 4 with `n` below 67 answers `(reach-kind -1)`
  before any read past 33, reachable only by an open constructor at a
  narrower `n`, as D5's forms are; `party-digest-of (parcel-copy 24 b 1)`
  `none` answers `reach-digest`; bytes 25 to 32 not all zero
  (`parcel-nonzero-at b 25 33` other than -1) answer `reach-offset`, the
  layout's offset being zero; for kind 4, `dec-mark (parcel-copy 34 b 33)`
  `none` answers `reach-mark`; kind 3 with `parcel-nonzero-at b 33 n`, and
  kind 4 with `parcel-nonzero-at b 67 n`, other than -1 answers
  `reach-tail`; else `(reach-ask-signpost d)` or
  `(reach-give-signpost d m)`. Kinds 1 and 2 read as before.
- `enc-ask-signpost`,
  `(-> (0 p CryptoForm) (w n I64) (w h I64) (MarkDigest party-crypto-form) (Maybe (Payload p n h)))`:
  `none` when `medium-pair? n h` is false or the digest's bytes are not 24
  long; else `n` fresh zero bytes, byte 0 set to 3, bytes 1 to 24 the
  digest's, through `reach-put-from`, then `payload-make`, as `enc-ask`.
- `enc-give-signpost`,
  `(-> (0 p CryptoForm) (w n I64) (w h I64) (MarkDigest party-crypto-form) (Mark mark-crypto-form) (Maybe (Payload p n h)))`:
  `none` as `enc-ask-signpost`, or when `enc-mark` answers `none`; else byte
  0 set to 4, bytes 1 to 24 the party digest's, bytes 33 to 66 `enc-mark`'s,
  the rest zero, then `payload-make`.
- Names: the encoders take the arms' words under the codec's `enc-` prefix,
  every word `SN41`'s or `SN21`'s; both free by `git grep -w` over tracked
  `.chiral`, `.prog` and `.port` (2026-11-22). `E342`'s gate judges every
  new name at the build.

### Step 1, Step 5 and Step 6, added

| # | probe | expected |
|---|---|---|
| P9 | Step 2a's text in a scratch copy of `mark.chiral` after `E394`'s, a fixture calling each def; Phase 174 over it with the literal at 12, then at 8 | loads; every row ok, A2a and A2b among them, so `memory/buf`'s import keeps the module inside `(ports)`; N1 printing `exempt lib/protocol/shrednet/mark.chiral 12`; each of `E385`'s and `E394`'s needles matching once; at 8, N1 red |
| P10 | the eight new golden files from the separate script, written from `SN21` decisions 3 and 12 | each encode byte-equal to its file; each decode the arm with equal fields |
| P11 | K27 to K38 over the rows | each red set as predicted below; the measured set replaces the prediction before Step 7 |

Step 5's `golden/` gains eight files, their sha256 recorded on first write:
kinds 3 and 4 at each row over `party-of "key"`'s digest, kind 4 carrying
`mark-of "foobar"`'s wire mark; and the 34 B wire marks of `mark-of "foobar"`
and `mark-of ""`. `codec.chiral` gains rows C3, C4, D7, D8, E3 and M1 to
M3, and the judge reads them as rows of the base set.

### Gate rows added

| row | form | expected |
|---|---|---|
| C3 + | `enc-ask-signpost` over `party-of "key"`'s digest (`party-digest-of` of its 24 B), then `reach-verb`, at each row | byte-equal to the golden kind-3 file; decodes to `reach-ask-signpost` with the same digest bytes |
| C4 + | `enc-give-signpost` over that digest and `mark-of "foobar"`, at each row | byte-equal to the golden kind-4 file; decodes to `reach-give-signpost`, the party digest's bytes, the mark's digest bytes and its size equal |
| D7 + | at each row, in each of kinds 3 and 4: the party digest's byte 8 at 1; byte 25 at 1; byte 32 at 128; then kind 3's byte 33, then byte `n - 1`, at 1; kind 4's byte 67, then byte `n - 1`, at 1; kind 4's byte 33 at 0 and at 2, byte 66 at 0 and at 2, byte 42 at 1, byte 65 at 128; an open-built kind-4 payload of 40 B at `(40 3)` | `reach-digest` once and `reach-offset` twice in each kind; `reach-tail` four times; `reach-mark` six times; `reach-kind -1`, the child exiting 0 |
| D8 + | kind 4 with a bad party digest and a bad wire mark; with byte 25 at 1 and a bad wire mark; with a bad wire mark and byte 67 at 1; the bad wire mark each time byte 65 at 128, refused by the size guard, which no run mutant edits, so K32 to K34 leave D8 | `reach-digest`; `reach-offset`; `reach-mark`: decision 3's order, the mark before the tail |
| E3 + | `enc-ask-signpost` and `enc-give-signpost` over a 23 B open-built party digest; `enc-give-signpost` over a mark whose digest is 23 B open-built | `none` three times |
| M1 + | `enc-mark` of `mark-of "foobar"` and of `mark-of ""`, then `dec-mark` of each; `enc-mark` of a mark over a 23 B open-built digest | byte-equal to the two golden wire marks; each decodes to a mark with equal digest bytes and size; `none` |
| M2 + | `dec-mark` over 33 B and 35 B; over `foobar`'s wire mark with byte 0 at 0 and at 2, byte 33 at 0 and at 2, byte 9 at 1, byte 32 at 128 | `none` eight times |
| M3 + | `party-digest-of` over `party-of "key"`'s 24 B digest bytes; the same with byte 8 at 1; 23 B; 25 B | `some` with equal bytes; `none` three times |

The size guard in `dec-mark` is held by type: dropping it leaves the
refinement unproven and the module refused at load, so it has no run mutant;
M2's byte-32 case reads it.

| mutant | edit | breaks | red set (predicted) |
|---|---|---|---|
| K27 | `reach-verb`: the kind test admits 1 and 2 alone | the fourth verb read as a refusal | C3, C4, D1, D7, D8 |
| K28 | `reach-verb`: the zero-offset test of kinds 3 and 4 dropped | an offset accepted where the layout holds zero | D7, D8 |
| K29 | `reach-verb`: kind 3's tail test dropped | trailing data in a kind-3 ask | D7 |
| K30 | `reach-verb`: kind 4's tail read from 33 | the wire mark read as tail | C4 |
| K31 | `reach-verb`: kind 4's test of `n` against 67 dropped | a read past a narrow payload | D7 (the 40 B case leaves `reach-kind -1`, trapping or reading `reach-mark`) |
| K32 | `dec-mark`: the algorithm byte test dropped | a mark of no algorithm read | M2, D7 |
| K33 | `dec-mark`: the chunking byte test dropped | a mark of no chunking read | M2, D7 |
| K34 | `dec-mark`: the digest wrapped without `mark-digest-of` | a nonzero digest tail read | M2, D7 |
| K35 | `party-digest-of`: the bytes wrapped without `mark-digest-of` | a party digest with a nonzero tail | M3, D7, D8 |
| K36 | `enc-mark`: byte 33 written 0 | the chunking word dropped from the wire | M1, C4 |
| K37 | `enc-ask-signpost` and `enc-give-signpost`: the 24 B digest test dropped | a short party digest written | E3 |
| K38 | `enc-mark`: the 24 B digest test dropped | a short digest written | M1, E3 |

D1 under K32 and K33 is unmoved: its kind-4 bytes 33 to 66 are zero, so the
other byte test still refuses. Each needle is written once in Step 2a's and
Step 2's text, as §4 requires of the rest; kind 1's and kind 3's tail tests are one spelling, `parcel-nonzero-at b 33 n`, so K2's and K29's needles each carry their kind's surrounding form to match once.

### What `E402` keeps, and what is owed

- `E402` imports `reach-verb` and `mark` and writes neither. Its gate rows V1
  and V2 (`SN21` `:425-426`) are this gate's C3, C4, D7 and D8, and its V3
  holds by this gate's base set. `SN21` owes a revisit against SN-34:
  decision 12's rationale (`:282`), the sketch's appends and edits
  (`:315-318`), the elements note (`:398-403`), its catalog and ledger rows
  (`docs/elements/catalog.md:833`, `docs/elements/ledger.md:655`), V1 to V3,
  P4 and P5, each reading the kinds and the mark appends as `E402`'s. Landed as SN-37 (`docs/arcs/parts/shrednet-SN21.md` §9).
- `E385`'s revisit, owed under `SN21` residue 6, names this element as the
  appender of `enc-mark`, `dec-mark` and `party-digest-of` and of the
  literal's move from 8 to 12, as SN-25 named `E394`'s (`E385` SPEC §7).
  Landed as SN-38 (`E385` SPEC §8); Step 0's check of it now reads true.
- `asker-hear` counts every arm but `reach-give` in `refused` (`:284-285`),
  kinds 3 and 4 among them; the caller hands those to `E402`'s roles once
  they are built, and drops them before.
- Kept constructors for the new arms: `enforcement/N54`, decision 16's limit.

**Residue.** A `pipeline-audit` SPEC re-audit of this section and the lines
it moved, with the design's re-audit of §14; the status stays `draft` until
both pass. P9 to P11 are owed with the other probes through
`tools/contain/contain.sh` when builds resume. NDN's TLV-TYPE registry and
protobuf's field evolution, the published practice for one decoder taking
new kinds, are owed `research`. Nothing under `lib/` or `prog/` changed.

## 10. SPEC re-audit of §9, 2026-11-22

**PASS, text-level, after six FIXes**, each an in-line edit, so lines 1 to
908 still number 908 and `:769-805`, `:788` and `:133`, which SN-38 and
`E385`'s SPEC §8 cite, hold. Read at `ef1e8ffb` against the pack bundle for
`E391 --audit spec`, beside design §14, `SN21` §9 and `E385`'s SPEC §8.
Builds are on hold, so no probe ran; P9 to P11 stay owed.

- **Citation truth.** `SN21` decisions 3, 4, 12 (`shrednet-SN21.md:273-274`,
  `:282`), `E394` SPEC `:167-200`, `E385` SPEC `:185-188`, `:265`, `E354`'s
  `parcel-copy`, `parcel-copy-fill` and `parcel-nonzero-at` (its SPEC
  `:225-253`), `mark-digest-word` (`E385` SPEC `:209`) and `unpack-u32`
  (`lib/prelude/prelude.chiral:102`) read as §9 uses them. The size word
  `(bor (shl (unpack-u32 b 29) 32) (unpack-u32 b 25))` is bytes 25 to 32
  little-endian, and `(<i n 0)` refuses a size at or past 2^63 once P6 reads
  `unpack-u32` unsigned, as the offset's read already rests on.
- **Code forces.** FIX: `enc-mark` writes single bytes and `dec-mark` copies
  24 bytes out by a `Bbuf` loop, and `mark.chiral` imports `prelude/prelude`,
  `prelude/fnv1a`, `crypto-form` and `prelude/ord`, none of which reaches
  `memory/buf`; the prelude has no one-byte constructor but `bslice`, which
  Phase 116 counts. Step 2a now adds `(import "memory/buf")` beside the four,
  `enc-mark` writes into fresh zeros under `seal-bytes`, the import is shown
  to leave K7's needle matching once, and P9 reads A2a and A2b with it under
  `(ports)`. `mark-alg-word` answers a `Str` (`E394` SPEC `:188-191`), so
  `enc-mark`'s own two cases are needed and the count 8 to 12 holds.
- **Plan sizing.** Step 2a is one commit over two files, the literal paired
  as `E394`'s Step 2 pairs it; Step 2's size 110 to 155 carries the kinds'
  path and the two encoders. FIX: Step 5 counted nine base golden files; an
  ask at two offsets and a give at three, at three rows, is fifteen, and
  twenty-three with §9's eight (kinds 3 and 4 at three rows and two wire
  marks).
- **Gate soundness.** Every new row sits in a predicted red set: C3 (K27), C4
  (K27, K30, K36), D7, D8 (K27, K28, K35), E3 (K37, K38), M1 (K36, K38), M2
  (K32 to K34), M3 (K35). Counts recomputed: D7's tail cases four, its mark
  cases six (bytes 33 and 66 at 0 and 2, byte 42 the wire digest's byte 8,
  byte 65 the size's high byte), M2's eight, E3's three. FIX: D7 changes one
  digest byte per kind, so `reach-digest` reads once in each, not twice. FIX:
  D8 named no bad wire mark, and K32's set held only if it was not the
  algorithm byte; it is now byte 65 at 128, refused by the size guard that no
  run mutant edits. FIX: kind 1's and kind 3's tail tests share the spelling
  `parcel-nonzero-at b 33 n`, so K2's and K29's needles carry their kind's
  form. The base mutants hold: K17's needle is not `party-digest-of`'s, K18
  moves no kind-3 or kind-4 verdict, K10 and K11 leave the kinds' tests.
- **Residue.** FIX, two landings: `SN21`'s revisit is SN-37 and `E385`'s is
  SN-38, so Step 0's check of `E385`'s SPEC naming Step 2a reads true. Every
  `E#` named is minted. Prior art is design §14's: Bitswap 1.2.0's kinds in
  one message (FD-241, `records/findings.md:6827`) and glTF's second reader
  refused (FD-43, `:709`); NDN's TLV-TYPE registry and protobuf's field
  evolution stay owed `research`.
- **Earlier fixes.** §8's seven, the asker generic in `B r v g` with `k` the
  party part and the holder in `B r g`, re-read at `:283-330` and held.

For the session: `docs/elements/ledger.md:644` names no encoder of kinds 3
and 4, beside `E402`'s row naming "their encoders". Nothing under `lib/` or
`prog/` changed. Next: implement, once Step 0's base has landed.

⚑ *Pointer, 2026-11-22, from `E405`'s SPEC audit.* `E405` Step 1 appends three
defs to `mark.chiral` (`mark-alg-canon`, `mark-alg-byte`, `mark-alg-of-byte`,
one arm atom each) and moves `prog/gate-mark.chiral`'s exempt literal by 3 in
the same commit
(`docs/elements/specs/E405-holdings-summary-bloom-filter-over-SPEC.md` §3
Step 1). If `E405` builds first, as it does when it lands before `E381`,
which Step 0 requires, Step 0 here reads `E394`'s literal at 11, not 8,
Step 2a moves it from 11 to 15, and P9 reads 15 and goes red at 11. Step 2a's
`enc-mark` and `dec-mark` may call `mark-alg-byte` and `mark-alg-of-byte` in
place of their own byte-0 cases, which moves the literal by less; that is
this element's to weigh (`E405` SPEC §5, item 2).

## 11. Revisit SN-60, 2026-11-22: the liar's record is the router's

Design §16 (`docs/arcs/parts/shrednet-SN17.md`), against FD-249
(`records/findings.md:6945`), holds decision 4's link rule, drop-and-count,
the ask by offset and the ask bound, and moves two details. Design §10's prior art
now names libtorrent's parole mode as the link rule's precedent, which
changes nothing here. Design decision 14 now places the record against a way whose
give failed `mark-check` in `shrednet/SN18`'s router (`E381`), which chooses
ways, and has the asker hand its `hop-table-fail` an `mc-mismatch`'s entry mark and the route `HopTableRouted` answered for it, the route the entry was put by (⚑ *said until 2026-11-22: the mark it routed, read as the way; SN-62, §13*) (⚑ *said until 2026-11-22 that the program makes the call; SN51, §15*).

This element changes no face and keeps no state past an entry's life. The
program's key is the view's mark: `AskerView` holds `mark` and `verdict`
(`:241`), and `asker-put` refuses a second entry at one digest (`:264-266`),
so one mark names one route at a time, the one put by (⚑ *said until 2026-11-22: one way; SN-62, §13*) (⚑ *said until 2026-11-22 that this element changes no face and the program keys its route by the view's mark; the entry keeps the route and the asker makes the call since §15*). A6 read only the verdict, so nothing
held the view's mark to the asker's own; a view built over `(mark-of bytes)`
passes every row on a match and names a mark the program never routed on a
mismatch.

### Gate row amended

A6 (`:458`) now reads `mc-mismatch` and the view's mark digest equal to the
put mark's. Step 5's `asker.chiral` prints the view's 24 digest bytes on A6's
line beside the verdict, and the put mark's digest bytes on the line before,
which the judge requires equal.

| mutant | edit | breaks | red set (predicted) |
|---|---|---|---|
| K39 | `asker-hear`: `(asker-view mark (mark-check` → `(asker-view (mark-of bytes) (mark-check` | the view names a mark the caller never put; the record is untouched, since `hop-table-fail` takes the entry's own `mark` (§15) (⚑ *said until 2026-11-22: the router's record misses the way; SN-62, §13*) (⚑ *said until 2026-11-22 that the caller's map finds no route and the router records nothing; no caller map exists since §15*) | A6 |

A1, A2, A10, W1 and W2 end `mc-held`, where `mark-of` over the value's
bytes equals the put mark, so K39 leaves them; W3 reads the verdict alone. K22's needle
`(mark-check mark-crypto-form mark bytes)` and K39's are each written once at
`:295`; each mutant edits its own scratch `lib/`.

| # | probe | expected |
|---|---|---|
| P12 | K39 over the rows | red set A6 as predicted; the measured set replaces the prediction before Step 7 |

### Residue

- A `pipeline-audit` SPEC re-audit of this section and the lines it moved
  (`:458`, `:504`, `:514`, `:524-525`), with the design's re-audit of §16;
  the status stays `draft` until both pass.
- `shrednet/SN18` (`E381`) carries the record, design §16 items 1 to 6, through
  its own revisit against SN-60, then `E381`'s SPEC.
- Nothing under `lib/` or `prog/` changed.

## 12. SPEC re-audit of §11, 2026-11-22

**PASS, text-level, after one FIX**, an in-line edit, so lines 1 to 976 still
number 976 and every citation into them holds. Read beside design §16 and its
re-audit (§17). Builds are on hold, so no probe ran; P12 is owed with P9 to
P11.

- **Citation truth.** `:241` (`AskerView`), `:264-266` (`asker-put-asked`),
  `:295` (the view built over the entry's `mark`, with `bytes` in scope),
  `:458`, `:504`, `:514` and `:524-525` read as §11 uses them. FIX: §11 named
  "§10's prior art" and "decision 14", which in this file read as its own
  §10; both now say design.
- **Code forces.** No face moves. The view's `mark` is the entry's, and
  `mark-of` over `bytes` typechecks there, as K22's edit already relies on.
- **Plan sizing.** A6's extra line sits in Step 5's fixture and Step 6's
  judge, inside their commits.
- **Gate soundness.** K39 is listed at `:504`, run by the phase, and its
  needle is written once at `:295`. Under it only A6 moves: every other row
  that builds a view ends `mc-held`, where `mark-of` over the bytes is the put
  mark, and FNV-1a-64 changes its digest under a one-byte change at equal
  length, each step being invertible. K22 still reds A6 by its verdict.
- **Residue.** `E381` and `SN18` are minted; FD-249 discharges design §10's
  residue 2 at `:524-525`.

Nothing under `lib/` or `prog/` changed. Next: implement, once Step 0's base
has landed; `SN18`'s revisit against SN-60 is its own run.

## 13. Revisit SN-64, 2026-11-22: the route `hop-table-fail` takes

**AMEND**, words only. Trigger: SN-62 (`records/shrednet.md:566`), `E381`'s
design `docs/arcs/parts/shrednet-SN18.md` §19 (`:1553-1795`) and its re-audit
§20 (`:1797-1849`). `E381`'s `hop-table-fail` takes the mark and the route
`HopTableRouted` answered, never the serving way, which the routed data does
not hand back (`shrednet-SN18.md:313-314`; E381 SPEC `:1172-1173`). Its key is
the route's first link, for every mark on a one-step stream or tether route
and for the asked mark on a bus route or a route of more than one hop, and it
ends with its link. §11 said the program hands the router *"the mark it
routed"* and that one mark names *"one way"* at a time. Design §18 carries the
same change.

This element changes no face, and its view carries what the call needs.

- **The mark.** `AskerView`'s `mark` (`:241`) is the entry's own (`:295`),
  held to the put mark by A6. At the program's table `v` is the mark's form,
  the one its router's request and `asker-put` both take, so the view's mark
  passes as `hop-table-fail`'s `(Mark v)` unchanged.
- **The route.** The view does not carry it, and need not. The program had it
  as `HopTableRouted`'s `answer` and handed it to `asker-put` (`:260-273`).
  `Route` holds no linear field (`lib/prelude/route.chiral:21-22`) and `Hop`'s
  arms hold an `I64` each (E381 SPEC `:165`), so the program keeps its copy
  keyed by the mark's digest, and `asker-put-asked` (`:264-266`) makes that key
  name one route at a time. Carrying the route in the entry and the view was
  weighed and not taken: the entry keeps the route's link alone, as decision
  4's link rule needs, and a route in the view hands back what its caller
  already holds. ⚑ *Said until 2026-11-22 that this element changes no face and the program keeps the route; since §15 the entry keeps it beside the link, a second reader being the asker's own call, and the asker calls `hop-table-fail` itself; the view's half holds*
- **The link.** The entry accepts a part only from its `link`, the route's
  first link (`:272`; the link test `:287`, A10), and that link is the record's
  key, so the record falls on the link the failed give came over.
- **The kinds that reach it here.** `asker-put` refuses a `hop-held` first hop
  (`:262`) and a route with onward steps (`asker-put-long`, `:263`, design
  decision 7's B1), so a give this element judges came over a one-step
  `hop-peer` or `hop-tether` route, recorded for every mark, or a `hop-bus`
  route, recorded for its mark. A route of several hops reaches
  `hop-table-fail` once `SN49` gives over more than one node.
- **An expiry records nothing.** An `asker-expired` mark (`:257`) failed no
  `mark-check`; the caller tries its next way (design decision 10).

### Edits

In place, lines 1 to 1050 still numbering 1050: §11's `:986` and `:991`, and
K39's *breaks* cell at `:1005`, each with a ⚑. A6 (`:458`) and P12 read right
as written: A6 holds the view's mark to the put mark, the program's key to
its route, and K39's needle and red set, A6 alone, do not move. No row or
mutant is added: the map and the call are the caller's, and `E381`'s G21 to
G25 gate the record.

### Residue

- The caller's map from a view's mark to the route it put by, and its call of
  `hop-table-fail` on `mc-mismatch`, are named by no row; owed homing, with a
  composition row over this view and `E381`'s face. ⚑ *Homed 2026-11-22 as `shrednet/SN51`, folded here by §15: no caller map, the call in `asker-hear`*
- Nothing under `lib/` or `prog/` changed.

## 14. SPEC re-audit of §13, 2026-11-22

**PASS, text-level, after two FIXes**, both in §13, so lines 1 to 1050 still
number 1050. Read beside design §18 and `E381`'s SPEC §15. Builds are on hold,
so no probe ran; P12 stays owed with P9 to P11.

- **Citation truth.** SN-62 at `records/shrednet.md:566`; `SN18` §19
  `:1553-1795`, §20 `:1797-1849`, `HopTableRouted`'s `answer` a route at
  `:313-314`; E381 SPEC `:165` (`Hop`, an `I64` per arm), `:1172-1173`
  (`hop-table-fail` over a `(Mark v)`, a `(Route (Hop r))` and the table);
  `lib/prelude/route.chiral:21-22`; this file's `:241`, `:257`, `:262`,
  `:263`, `:264-266`, `:287`, `:295`, `:458`, `:986`, `:991`, `:1005` read as
  §13 uses them. FIX: `asker-put`'s span read `:260-272`, short of the
  allotment hand-off at `:273`; now `:260-273`. FIX: the entry's link cited
  `:271`, the room refusal; the insert is `:272`, and the link test `:287`
  added.
- **Code forces.** No face moves. `Mark`'s fields are unrestricted (E385 SPEC
  `:196-198`), as is `AskerView`'s `mark` (`:241`) and every field of `Route`
  and `Hop`, so the caller can hold a route past `asker-put` and hand the
  view's mark on; the asker's table is generic in `v` (`:260`), so nothing
  here fixes `v` apart from the mark's form at the caller.
- **Plan sizing.** No step, fixture or judge line moves; the K39 cell is
  prose.
- **Gate soundness.** A6's reading and K39's needle and red set are unchanged;
  K39 now names the effect the router sees through the caller, a missed map
  and no record, which holds for a link-wide record as for a set, since the
  caller finds no route at all. P12 unchanged.
- **Residue.** The caller's map and call are homed nowhere, named for homing;
  `SN49` named for the route of several hops; no unpinned source is leaned on.

Nothing under `lib/` or `prog/` changed. Next: implement, once Step 0's base
has landed.

## 15. Revisit SN-68, 2026-11-22: the asker reports its own lie (`SN51`)

**AMEND.** Trigger: `docs/arcs/parts/shrednet-SN51.md` (SN-66,
`records/shrednet.md:602`), audited PASS as SN-67 (`:611`). Its Shape B folds
the report into this element. The entry keeps the route it was put by, and on
`mc-mismatch` alone `asker-hear` calls `E381`'s `hop-table-fail` with the
entry's mark and that route, through the table it already takes. The `none`
and `full` outcomes go to one new counter, `unrecorded`. Design §19 carries
the same change. §11 and §13 put the call in the program, and §13 weighed the
route in the entry and did not take it (`:1076-1079`). The record stays
`E381`'s, and the view and its readings are unchanged.

### What moves, in place

Lines 1 to 1139 still number 1139.

- §1 (`:33`): the deliverable names the report.
- Step 3: `AskedEntry` gains `r` and `route (Route (Hop r))` (`:242`).
  `Asked` gains `r` and `(unrecorded I64)`, with a ⚑ (`:251`). The generic
  sentence excepts `asker-hear` (`:260`). The insert stores the route
  (`:272`). `asker-hear`'s table is fixed at `v` = `mark-crypto-form`,
  generic in `B r g` (`:284`), the form `holder-hear` already takes (`:322`).
  The mismatch arm is added after the join (`:298`), expiry calls nothing
  (`:305`), and the size grows by about 25 lines (`:307`).
- §4: K3's, K12's and K22's red sets gain R1 to R3 (`:479`, `:488`, `:498`).
  The mutant line names K40 to K43 (`:504`).
- §11 (`:986`, `:991`) and K39's *breaks* cell (`:1005`), §13's route
  paragraph (`:1079`) and its residue (`:1105`), each with a ⚑.

### Against the SPEC as it stands

- **The face called.** `hop-table-fail` is generic in the seven parameters
  and takes a `(Mark v)`, a `(Route (Hop r))` and the table
  (`docs/elements/specs/E381-router-hop-way-fields-hoptable-SPEC.md:1172-1173`).
  It answers `HopTableFailR`, three arms, each carrying the table (`:190`).
  The entry's mark is `(Mark mark-crypto-form)` (`:251`), so `asker-hear`'s
  table takes `v` = `mark-crypto-form`. `asker-put` keeps its generic `v`. A
  caller at any other `v` could put but never hear, and every caller's router
  request already takes the mark's form (design `:1439-1443`).
- **`r`.** `asker-put` takes the route at the table's `r` (`:260-261`), so
  the entry stores it at that `r`, and `Asked` takes `r` as a parameter, the
  form of `E402`'s `SignpostAsked` (E402 SPEC `:285-289`). The result sums
  already carry the table, and with it `r`, on every arm (`:252`), so `Asked`
  at `r` adds no parameter to them. `Route` and `Hop` hold no linear field
  (`lib/prelude/route.chiral:21-22`, E381 SPEC `:165`), and `Mark`'s fields
  are unrestricted (E385 SPEC `:196-198`). So the removed entry's `mark` and
  `route` both stay readable after the entry leaves the map.
- **The arm.** `MarkChecked` has four arms (E385 SPEC `:199-200`). The join
  writes exactly `size` bytes, so `mc-over` cannot arise. `mc-short` comes
  only from the unreachable guard (`:296-298`), and `mc-held` is a match, so
  `mc-mismatch` is the only arm that can report a lie. When the first link has
  closed or relinked since the put, or is of another arm,
  `hop-table-fail-none` answers (E381 SPEC `:1174-1179`). When the room is
  spent, `hop-table-fail-full` answers (`:1189-1194`). Each of those adds one
  to `unrecorded`, and `hop-table-fail-recorded` adds nothing. A second
  report of a held record answers `recorded` (`:1187-1188`).
- **Imports and names.** The asker already imports
  `protocol/shrednet/hop-table` (`:234-235`) and calls `hop-table-link`, so
  `hop-table-fail` adds no import and no whole `hop-table` token (C3).
  `unrecorded` is free by `git grep -w` over tracked `.chiral`, `.prog`,
  `.port`, `.sh`, `.profile` and `.manifest` at `68b95881`, and Step 0
  re-greps it with the rest.
- **The base.** Step 0 already waits on `E381`'s build (`:72`), and that
  build carries `hop-table-fail` (E381 SPEC §15). Step 0 reads the face at
  its landed text.
- **Siblings.** `E402` names neither `Asked` nor `AskedEntry`. Its caller
  puts through `asker-put` on the route `signpost-heard-fetch` hands back
  (E402 SPEC `:335-337`), so that fetch now reports through this arm. The
  signpost's own key check is `shrednet/SN52` (`docs/arcs/shrednet-arc.md:220`),
  `open`.
- **The fixtures' tables.** `asker.chiral`'s table and the W rows' tables take
  `v` = `mark-crypto-form`. A6 now writes a record on its stream link, and no
  A row reads it.

### Step 5 and Step 6, added

- Step 5: `wire.chiral` gains R1 and R3, on the same two-table form as W1.
  Party P is heard on the asker's dialed link `L`, as `E381`'s G9 hears it
  (E381 SPEC `:350`). The asker puts on the route `hop-table-route` answers
  over `[w-peer P]` (`:224-226`). R3 closes `L` the way `E381`'s gate closes
  a stream link: it closes the peer's end and runs one `hop-table-wake`
  (`:263-264`). `relay.chiral` gains R2. The asker's one link there is a bus
  link opened the way `E381`'s gate opens one, by `pool-bus-open`
  (`:262-263`), which gives the `nl-bus` arm `node-link-bus` adds (E357 SPEC
  `:194`). The asker puts on the route `[w-bus B]` answers. The wrong byte is
  placed the way W3 places it. Each row prints the view's verdict,
  `unrecorded`, and the router's answers. This adds about 30 lines.
- Step 6: the judge reads R1 to R3's lines, about 15 lines more.

### Gate rows added

SN51's rows (`shrednet-SN51.md:177-186`), over the value `R`, the three-part
value W1 already uses.

| row | form | expected |
|---|---|---|
| R1 + | two tables over a dialed stream `L`, P heard on `L`; `R` put on the route `[w-peer P]` answered; one byte of one part wrong (W3's relay) | the view `mc-mismatch`; `hop-table-route` over `[w-peer P]` then `none` for `R`'s mark and for `mark-of "foobar"` (a one-step stream route, link-wide); `unrecorded 0` |
| R2 + | the same over a bus link `B` in place of the stream, `R` put on the route `[w-bus B]` answered | ⚑ §17: one member V joined to `B` as `E381`'s P10 joins it (E381 SPEC `:1531-1538`), in `bus.chiral`; the view `mc-mismatch`; `hop-table-view-failed` for (B, V) `true`; `[w-bus B]` the bus for `R`'s mark and for `mark-of "foobar"`; `unrecorded 0`. *Said until 2026-11-23: no member joined, and `[w-bus B]` `none` for `R`'s mark* |
| R3 + | on fresh tables as R1's: `R` given whole (A1's form); a mark the holder does not hold, its entry ended by `asker-expire` past its bound (A7's form); `R` again with one byte of its last part wrong, that part popped and held while the holder's end closes and the wake closes `L`, then handed to `asker-hear` on `L` | after each of the first two, `[w-peer P]` still serves `R`'s mark; the third `mc-mismatch` with `unrecorded 1` (`hop-table-fail-none`, the first link gone) |

| mutant | edit | breaks | red set (predicted) |
|---|---|---|---|
| K40 + | `asker-hear`: the mismatch arm's call dropped, the table passed through (SN51's U1) | a liar asked again | R1, R2, R3 (its `unrecorded` stays 0), ⚑ R4, R6 (the liar's pair `false`; §17) |
| K41 + | `asker-hear`: the call made on every verdict (U2) | a held value records against an honest holder | R3, ⚑ R4, R5, R7 (each passing view recorded; §17) |
| K42 + | `(hop-table-fail mark route view t)` → `(hop-table-fail mark (route-of (hop-peer link) nil) view t)`, `link` the removed entry's (U3; ⚑ §17, the needle carries the view) | a bus liar goes unrecorded: a `hop-peer` hop over a bus link is of another arm, `hop-table-fail-none` (E381 SPEC `:1176-1179`), counted in `unrecorded`, and (B, V) reads `false`; on a stream the rebuilt route equals the put one | R2, R4, R6 (⚑ §17) |
| K43 + | `asker-expire`: `hop-table-fail` called with each ended entry's mark and route (U4) | a silent holder recorded as a liar | R3 |

Every row is in a red set: R1 in K3, K12, K22 and K40; R2 in those and K42;
R3 in K3, K12, K22, K40, K41 and K43. The other mutants leave R1 to R3 as
they are. K4's cursor and K16's link tests see one holder sending in order
on the entry's own link. K39 renames only the view, since the call reads the
entry's own `mark`. K14 leaves R3's expiry entry live, and R3 does not read
that entry. No existing row reads a record or `unrecorded`, so K40 to K43
leave every other row as it is. K42's needle is written once, at `:298`. K40,
K41 and K43 are prose edits whose needles are written once in Step 3's text,
§4's rule (`:502`).

| # | probe | expected |
|---|---|---|
| P13 | R1 to R3, then K3, K12, K22 and K40 to K43, over the rows | the readings and red sets above; the measured sets replace the predictions before Step 7 |

### The position

SN51's eight classes at the call site (`shrednet-SN51.md:202-211`) map onto
these rows as follows. A lie never reported: K40, R1, R2. A report on a route
the parts did not come over: K42, with no caller map left. A route that moved
between the put and the verdict: R3's closed link. A record for the node's
own fault: K41, K43, R3. Reports filling the room: `unrecorded`. A forged
mismatch on the entry's own link, unsealed, stays the bank's limit until
`shrednet/SN30` (`docs/banks/attack-position.md:641`).

### Prior art

libtorrent's verifier reports a failed piece itself, and the application
hears of it afterward (LTTORRENT:4195-4197, :4287-4290, :4913-4914, FD-249,
`records/findings.md:6945`). Design §19 carries it. No query was run for
Bitswap's or NFD's seam.

### Residue

- `E381`'s SPEC residue 3 (`:1286-1290`) and `SN18` §19 residue 1 name *"the
  asker's caller"*, which is now the asker. Words only, owed at each one's
  next revisit.
- The bank's Shard 11 rows from SN51's position, owed once this fold lands.
- P13, owed with P9 to P12.
- Nothing under `lib/` or `prog/` changed.

## 16. SPEC re-audit of §15, 2026-11-22

**PASS, text-level, after four FIXes.** Three are in §15 and one is in K3's
red set at `:479`. Each was an in-line edit, so lines 1 to 1139 still number
1139. The audit read §15 beside design §19 and `SN51` §5 and §7, `E381`'s
SPEC Step 2 and §15, and `E402`'s Step 3. Builds are on hold, so no probe
ran. P13 is owed with P9 to P12. The status stays `audited`, and the flip
has nothing to move.

- **Citation truth.** These were read in place: E381 SPEC `:165`, `:190`,
  `:224-226` (`hop-table-route` over a mark and a way list), `:262-264`,
  `:350`, `:1172-1196` and `:1286-1290`; E385 SPEC `:196-200`; E402 SPEC
  `:285-289` and `:335-337`; E357 SPEC `:194`; `lib/prelude/route.chiral:21-22`;
  design `:1439-1443`; `shrednet-SN51.md:177-186` and `:202-211`;
  `docs/arcs/shrednet-arc.md:220`; `docs/banks/attack-position.md:641` (the
  unsealed forger's limit); and this file's `:33`, `:72`, `:234-235`, `:242`,
  `:251-252`, `:260-261`, `:272`, `:284`, `:296-298`, `:305`, `:307`, `:322`,
  `:479`, `:488`, `:498`, `:502`, `:504`, `:986`, `:991`, `:1005`,
  `:1076-1079` and `:1105`. Two FIXes. `hop-table-route` was cited at
  `:225-226`, but its entry opens at `:224`. The bus link was said to be
  made by `node-link-bus` as `E381`'s gate makes one. That gate opens it by
  `pool-bus-open` (`:262-263`), and `node-link-bus` is the `E357` def that
  adds the arm, so the sentence now says that.
- **Code forces.** `hop-table-fail`'s face takes the entry's
  `(Mark mark-crypto-form)` only at `v` = `mark-crypto-form`, so fixing
  `asker-hear`'s `v` is forced. `holder-hear` already fixes `v` the same way
  (`:322`). `Asked` at `r` matches `asker-put`'s route at the table's `r`,
  and the result sums already bind `r` through the table they carry. The
  route and the mark are unrestricted, so both stay readable after the entry
  leaves the map. The shape is SN51's Shape B, settled at its audit and not
  re-decided here. `unrecorded` is free in the tree at `68b95881`.
- **Plan sizing.** Step 3 grows by about 25 lines inside its one L commit.
  Steps 5 and 6 grow by about 45 lines inside theirs. No step is added, and
  the build rule note at `:422-432` covers Steps 3, 5 and 6 as before.
- **Gate soundness.** R1 to R3 each sit in a red set (§15). K40 to K43 are
  listed at `:504` and run by the phase. K42's needle is written once, at
  `:298`, and K22's and K39's needles at `:295` stay single, since `:298`
  repeats neither. Two FIXes. First, R3 said how its link closes nowhere a
  fixture could follow, and now it closes `L` the way `E381`'s gate does
  (`:263-264`). Second, K3's red set omitted W1. Under K3 the last part of
  `R` (`2 · room + 7` bytes, W1's value, `:467`) counts a whole room, so the
  cursor passes `size` without ever equalling it (`:291-292`), and W1 ends
  with no verdict. The same reading holds for A1's `room + 1` case, which the
  set already lists. W1 is now in the set. W2 and W3 name no value in Step 5
  (`:361-367`), so their reading under K3, and under K12 likewise, is left to
  P8's measurement, as `:437` provides. K4 and K16 leave R1 to R3 as they
  are, since one holder sends in order on the entry's own link. K39 leaves
  them as they are, since the call reads the entry's `mark`.
- **Residue.** Every `E#` named is minted: `E381`, `E385`, `E402`, `E357`.
  `shrednet/SN52` and `shrednet/SN30` are roster rows. No unpinned source is
  leaned on.
- **Prior art.** FD-249's pin was read at LTTORRENT:4287-4290 and
  :4913-4914. Bitswap's and NFD's seam remains unsought, and no claim leans
  on it.

Nothing under `lib/` or `prog/` changed. Next: implement, once Step 0's base
has landed.

## 17. ⚑ Revisit SN-82, 2026-11-23: on a bus, one view's parts per entry, and a spare for a lying or silent lane (`records/author-calls.md:833`)

**AMEND.** Trigger: the ruling at `records/author-calls.md:833`, *"Do
everything we can to kill the lie and let system run normal but take no
shortcuts to not leave holes"*, read as (b) carried in full. SN-80 carries it
through `SN18` §23 and §24 (`docs/arcs/parts/shrednet-SN18.md:1982-2239`) and
`E381`'s SPEC §19 and §20 (`:1479-1649`), and SN-81 through `E357`'s SPEC §19
and §20 (`:1886` on), with FD-258 (`records/findings.md:7076`). `SN18` §23's
owed item 2 (`:2118-2127`) names this element's part. Design §21
(`docs/arcs/parts/shrednet-SN17.md:1644` on) weighs three shapes and takes
S3: one lane per entry, and spares. This section carries it. V1, G1, H1, L2,
B1, Steps 0 to 8, every row and mutant not named below, and every stream and
tether reading hold.

### Against the SPEC as it stands (SN-68, §15)

Each item was read at its line before this section was written.

1. **The view to `hop-table-fail`.** Absent. `asker-hear` took the heard link
   and no view (`:283`), and its call was `(hop-table-fail mark route t)`
   (`:298`). `E381`'s face takes `(view I64)` after the route. Its step 2b
   refuses a `hop-bus` route at a view `hop-table-view-live` does not answer
   live, and a stream or tether route at a nonzero view (E381 SPEC
   `:1505-1509`). Every caller now passes `Heard`'s `peer`, 0 on a stream or
   tether (E357 SPEC `:189`).
2. **One view's parts per entry.** Absent. A part at the cursor from any
   member of the entry's bus link joined it (`:285-292`), so an `mc-mismatch`
   named no sole sender.
3. **A recorded view passed by.** Absent. `hop-table-view-failed` (E381 SPEC
   `:1518-1521`) had no caller here.
4. **The stall.** Real. Fixing the view at the first part leaves a member that
   sends one part and stops holding the entry until `asker-expire` ends it
   (`:300-305`), with nothing recorded, and the caller's retry meets the same
   race. Design §21 item 5.
5. **R2 and K42.** R2 (`:1238`) read `[w-bus B]` `none` for `R`'s mark, but
   `hop-route-failed` answers `false` for a views entry (E381 SPEC
   `:1502-1504`), so the bus serves. R2's relay opened its bus by
   `pool-bus-open` alone, so it held no live view, and step 2b would answer
   `hop-table-fail-none`. R2 needs a joined member. K42 (`:1245`) still reds
   R2.

### What moves, in place

Lines 1 to 1344 still number 1344: `:7`; §1 `:33`; §2's caller row `:81`;
Step 0's re-read list `:141`; Step 3's `AskedEntry` `:242`, `Asked` `:251`,
`asker-hear` `:283`, `:287` and `:298`, `asker-expire` `:301` and `:305`, its
size `:307`; Step 5's size `:374`; Step 6's size `:395`; K3 `:479`, K4
`:480`, K6 `:482`, K12 `:488`, K22 `:498`; §4's mutant line `:504`; R2 `:1238`; K40 `:1243`, K41
`:1244`, K42 `:1245`. Each carries a ⚑.

### Step 3, the rules

- **The entry.** `asker-put` sets `view` to -1 when the route's first hop is
  `hop-bus` and to 0 otherwise, with `spares` and `shed` both `nil`. View ids
  start at 65535 and none is issued twice (E357 SPEC `:187`, `:191`), so -1
  names no view, and `peer` alone names one member across every link
  (`:2033-2034`).
- **`asker-hear`'s order** for `reach-give d off room` on link `L` at view
  `w`. The digest, row and link tests come first, as stated (`:285-287`).
  Then:
  1. `w` nonzero and `(hop-table-view-failed L w t)` answering `true`, or `w`
     in `shed`: `passed` + 1, dropped.
  2. The entry's `view` at -1, `off` 0 and `(L, w)` not in `suspects`: the
     entry's `view` becomes `w` and the part goes on to the lane's tests.
  3. `w` other than the entry's `view`: `spare` + 1, dropped. At `off` 0 it
     enrolls `w` at the tail of `spares` unless `w` is there.
  4. The lane's view: the cursor, tail and landing tests as stated
     (`:287-292`).
  Off a bus every part carries `w` 0 and the entry's `view` is 0, so steps 1
  to 3 never fire.
- **The verdict.** At the cursor's end the join and `mark-check` run as
  stated. On `mc-mismatch`, the call at `:298` runs with the entry's `view`,
  counted as §15 counts it. Then `asker-promote` runs (below). When it answers
  a view, the entry stays with that `view`, cursor 0, `parts` `nil`, `out`
  `nil`, `next` 0 and `landed` `now`, and `done` is `none`. When it answers
  none, the entry is removed and the view answered, as §15 states. On
  `mc-held` the entry is removed, the view answered, and `(L, view)` leaves
  `suspects`. Every other verdict ends the entry as stated. The allotment that
  follows each hear puts the asks from offset 0 for a promoted lane, since its
  `out` is empty.
- **`asker-promote`**, one def: the entry's link, its `spares` and the table.
  It walks `spares` from the head, threading the table through
  `(hop-table-view-live L w t)` (E357 SPEC `:2010-2018`) and
  `(hop-table-view-failed L w t)`. A spare is dropped when the first answers
  `false` or the second `true`. The first spare kept is answered with the
  spares after it. Its result sums are one field per outcome, row O's form,
  named at implement under Phase 139 as Step 3's other sums are (`:252`).
- **`asker-expire`.** An entry with `now - landed` above its bound first runs
  `asker-promote`. When it answers a view, the entry's `view`, if not -1, is
  added to `shed` and, when nonzero, `(link, view)` to `suspects` unless
  present, and `stalled` + 1 when a view was shed. The entry is then reset to
  the promoted view as the verdict's arm resets it. When it answers none, the
  entry ends in `ended`, as stated. After every entry is handled, `suspects`
  is pruned of each pair whose view `hop-table-view-live` answers `false`.
- **Types.** `hop-table-view-failed` is generic in the table's seven
  parameters and `hop-table-view-live` in `B r v k g` at
  `node-link-crypto-form` and `parcel-crypto-form`, so both take `asker-hear`'s
  table at `v` = `mark-crypto-form` and `asker-expire`'s generic table.
  `Pair` and the counters are unrestricted. Neither reader adds an import,
  since the asker imports `protocol/shrednet/hop-table` (`:234-235`), and
  neither name is a whole `hop-table` token for `E357`'s C3 (its SPEC
  `:1094-1097`).
- **Names.** `asker-promote`, `suspects`, `spares`, `shed`, `passed`, `spare`
  and `stalled` have no def or field site under `git grep -w` over tracked
  `.chiral`, `.prog`, `.port`, `.sh`, `.profile` and `.manifest` at
  `d6c189e0`. `passed` occurs in comments under `lib/evidence/` alone. Step 0
  re-greps them.
- **Memory.** One lane's parts per entry, as before, so P2 (`:162`) reads as
  written. A spare is one `I64` in its entry and a suspect one pair in
  `Asked`, each pruned when its view closes, at promotion or at
  `asker-expire`. Both are bounded by the live views of the asker's buses,
  which no room bounds (E357 SPEC `:2170-2178`). Design §21's table weighs
  the shapes: a lane per view at 2 GiB per entry at 1024 views, two lanes at
  about 96 MiB per connection, and this one at about 64 MiB and 128 KiB.

### Step 1, Step 5 and Step 6, added

| # | probe | expected |
|---|---|---|
| P14 | `bus.chiral`'s subject alone: the asker's table and three member tables in one process, each `pool-bus-open`ed and joined by `bus-offer` with `now` and `pool-bus-step` on both sides, `E381`'s P10 form (E381 SPEC `:1531-1538`), each member holding `R` and answering by `holder-hear` on its own table | each member reaches `pv-live` on the asker's side; each member's give reaches the asker's `heard` with `peer` its view's id, read from the `Heard`, never assumed; a refusal stops the run, a `revisit` with this SPEC as trigger, as `E381`'s P10 states |
| P15 | R2 and R4 to R7, then K44 to K52 and K3, K4, K6, K12, K22, K40, K41, K42 over them | the readings and red sets below; the measured sets replace the predictions before Step 7 |

Step 5 gains `bus.chiral`, about 150 lines. R2 moves there from
`relay.chiral`, which keeps W2 and W3. Each reading holds a member's frames
or hands them, as the row says, and every subject instant is chosen. Step 6
reads R4 to R7, about 45 lines more.

### Gate rows

`R` is W1's three-part value. `R40` is A9's value of 40 parts. `T` is each
put's instant, at the bus's span of 4 ms and so a bound of 4000 ms. "Asked
twice" means the asker's bus outbox, read by `node-link-frame`, holds two asks
at offset 0 for that entry.

| row | form | expected |
|---|---|---|
| R2 + | §15's form, re-read at `:1238` | as `:1238` reads |
| R4 + | members V and V2 hold `R`, V with one byte of its last part wrong; every ask is answered by both, V's frame handed first; then `R` put again, both answering | the first entry: V's lane `mc-mismatch` writes (B, V); V2 promoted, offset 0 asked twice; V2's re-read `mc-held`, the view's digest the put mark's; `spare 2` and `gap 1` (V2's answer to the third ask arrives after the promotion, above the new lane's cursor); `passed 3` (V's answers to the re-put asks); `unrecorded 0`; `hop-table-view-failed` (B, V) `true`, (B, V2) `false`; `[w-bus B]` the bus for `R`'s mark. The second entry: V's three parts `passed`, 6 in all; V2's part at offset 0 opens the lane; `mc-held`, offset 0 asked once |
| R5 + | members V and V2 hold `R40`; V answers its first ask at `T + 10` and no other; V2 answers all, its frames handed as its source drains; `asker-expire` at `T + 4011`. Then `R` put, V again answering its first ask, first, and no other, V2 answering all. Then V closes its join `Sock` end, one `pool-bus-step` closes V's view (E357 decision 17), and one `asker-expire` runs | `R40`: at `T + 4011` `stalled 1`, V2 promoted, offset 0 asked twice; V2 `mc-held`; (B, V) `false`. `R`: V's part at offset 0 is `spare` and V2's opens the lane; `mc-held` before `T + 4000`, offset 0 asked once. After V's close: `suspects` empty |
| R6 + | members V1, V2 and V3 hold `R`, V1 with one byte of its last part wrong; each ask is answered in the order V1, V2, V3; after V1's second part, V2 closes its join end and one `pool-bus-step` closes V2's view | V1's lane `mc-mismatch`, (B, V1) `true`; V2 skipped, V3 promoted, offset 0 asked twice; V3 `mc-held` before `T + 4000`; `unrecorded 0` |
| R7 + | members V3 and V4 hold `R40`; V3 as R5's V, V4 as R5's V2, through `T + 4011`. Then V4 closes as R5's V does. Then `R` put, V3 answering every ask. Then `R` put again | `R40` as R5's. The first `R`: V3's part at offset 0 is `spare`, no lane opens; at `T + 4000` no promotion; at `T + 4001` V3 promoted with no view shed, `stalled` still 1; V3 `mc-held`; `suspects` empty. The second `R`: V3's part at offset 0 opens the lane; `mc-held` before `T + 4000`, offset 0 asked once |

| mutant | edit | breaks | red set (predicted) |
|---|---|---|---|
| K44 + | `(hop-table-fail mark route view t)` → `(hop-table-fail mark route 0 t)` | a bus lie never recorded: step 2b refuses view 0 on a bus route (E381 SPEC `:1505-1509`) | R2, R4, R6 (`unrecorded 1`, the liar's pair `false`) |
| K45 + | `asker-hear`: the `hop-table-view-failed` test dropped | a recorded liar takes the lane again | R4 (`passed 0`, V's answers to the re-put asks counted `spare`; the second entry: V opens the lane again, offset 0 asked twice) |
| K46 + | `asker-hear`: `asker-promote` not run on `mc-mismatch`, the entry always removed and answered | a lie ends the fetch while an honest spare stands | R4, R6 (the view `mc-mismatch`, no `mc-held`) |
| K47 + | `asker-expire`: `asker-promote` not run, every entry past its bound ended | the stall: a silent lane holds the entry to its bound | R5, R7 (`R40` in `ended`, no `mc-held`) |
| K48 + | `asker-expire`: the shed view never added to `suspects` | a staller holds every later entry for a bound | R5 (V opens the lane for `R`; no `mc-held` before `T + 4000`), R7 (V3 opens the lane for the first `R`, `mc-held` before `T + 4001`) |
| K49 + | `asker-hear`: `mc-held` leaves `suspects` as it is | a suspect never withdrawn | R7 (the second `R`: V3 enrolls as a spare, no `mc-held` before `T + 4000`) |
| K50 + | `asker-promote`: the `hop-table-view-live` test dropped | a closed spare promoted, a bound lost | R6 (V2 promoted, no `mc-held` before `T + 4000`) |
| K51 + | `asker-hear`: step 3's view test dropped, any view's part at the cursor going on to the lane's tests | one entry joins two members' parts | R4 (V2's parts counted `duplicate`, never enrolled, so the lie ends the entry `mc-mismatch`), R5 (V2's parts land after V's first, `stalled 0`) |
| K52 + | `asker-expire`: the prune of `suspects` dropped | a closed view's pair kept | R5 (`suspects` holds (B, V)) |

Each pin, traced. Under K42, whose needle now carries `view`, R4's lie
records nothing: (B, V) `false`, `unrecorded 1`. K3 and K12 leave every R4 to
R7 entry without a verdict, as they leave R1 to R3 (§15). K22 turns R4's and
R6's lies into `mc-held` from V and V1, with no promotion. K40 leaves the
liar's pair unrecorded, red R4 and R6. K41 records each passing view: (B, V2)
`true` in R4, and the later entries of R5 and R7 find their honest member
passed by, with no `mc-held` before `T + 4000`. K43 leaves R4 to R7, since no
entry in them ends at an expiry. K16 leaves them, since every part comes on
the entry's link. K4 reds R4 and R6, where the promoted spare's answer to the
first round's third ask lands above the new lane's cursor, and leaves R5 and
R7, whose spares' first answers all arrive before the promotion. K6 reds R4,
R5 and R7: one ask draws every part, so R4's counts move and R5's and R7's
silent member serves the whole value from its one answer. K14's needle is the
end arm alone, taken when `asker-promote` answers none, so it leaves R4 to R7.
K39 leaves them, since every view they read the mark of is `mc-held`, where
`mark-of` over the bytes is the put mark. A1 to A10, W1 to W3, R1 and
R3 run on streams at view 0, so K44 to K52 leave them. Every new row sits in
a red set: R4 (K44, K45, K46, K51, K42, K4, K6), R5 (K47, K48, K51, K52,
K6), R6 (K44, K46, K50, K42, K4), R7 (K47, K48, K49, K6). The predicted sets
of K3, K4, K6, K12, K22, K40, K41 and K42 gain these rows in place (`:479`,
`:480`, `:482`, `:488`, `:498`, `:1243`, `:1244`, `:1245`). K44's needle is K42's, written once at `:298`;
K45 to K52 are prose edits whose needles are written once in Step 3's text,
§4's rule (`:502`).

### The position

Design §21's sweep, at the asker. The bank's row *"a member holding an
asker's entry with one part"* (`docs/banks/attack-position.md`, the SN-80
section's last row) is held by construction: R5, K47. A lie charged to its
one sender: R4, K51, K44. A recorded liar asked again: R4, K45. A spare's
member overflowed by the lane's window: construction, the promoted spare
re-reading from offset 0 (R4, R6). Spares and suspects held per view: pruned
by liveness (R5, K52; R6, K50), a limit at the bus's view room. A suspicion
holding an honest member back: withdrawn on a pass (R7, K49). The floor and
views racing for the lane: named limits, design §21.

### Prior art

Design §21's. libtorrent's parole mode, one sender per judged piece
(LTSETTINGSH:453-458), and its smart ban, a digest per block per peer in
place of the bytes (LTSMARTBAN:225-248), both under FD-249
(`records/findings.md:6945`). PeerReview's suspicion, withdrawn on an answer
(PEERREVIEW07:46, :117, FD-258). This stage's forks are the tree's own: a
helper in row O's form, and two readers threaded through the table.

### Residue

1. Step 0 now waits on `E381`'s §19 build (`hop-table-fail`'s view,
   `hop-table-view-failed`) and on `E357`'s §19 build (view ids,
   `hop-table-view-live`), each at its landed text. Both elements are already
   in Step 0's base (`:132-135`).
2. P14 leans on `E381`'s P10. If P10 measures the two-process fallback
   (E381 SPEC `:1537-1538`), `bus.chiral` takes the same form, decided at
   this SPEC's next revisit.
3. `E402`'s own signpost asker is `SN18` §23 owed item 3, its revisit.
4. `docs/elements/catalog.md:822` names the cursor rule alone. This is for the
   session's next catalog pass, with design §21 residue 3.
5. The floor, until `SN32`, and the bus's view room, `E357`'s residue 3, are
   named limits (design §21).
6. P14 and P15 are owed with P9 to P13.
7. Nothing under `lib/` or `prog/` changed.

Next: `pipeline-audit` at SPEC level on this section.

## 18. SPEC re-audit of §17, 2026-11-23

**PASS, text-level, after seven FIXes**, each in §17's rows or traces or in an
existing mutant's cell, so lines 1 to 1344 still number 1344 and every
citation into them holds. No author-tier FLAG; the status `:6` stays
`audited`. The audit read §17 against design §21 and its re-audit §22
(`docs/arcs/parts/shrednet-SN17.md:1644` on), `E381`'s SPEC §19, `E357`'s
SPEC §19 and residue 3, and this file's Steps 3, 5 and 6 and §4. No probe, no
compiler, no `contain.sh`, no `pack.py` bundle.

- **Citation truth.** Each reads as §17 uses it: `SN18` `:1982-2239`,
  `:2118-2127`; E381 SPEC `:1479-1649`, `:1502-1504`, `:1505-1509`,
  `:1518-1521`, `:1531-1538`, `:1537-1538`; E357 SPEC `:187`, `:189`, `:191`,
  `:1094-1097`, `:1886`, `:2010-2018`, `:2033-2034`, `:2170-2178`;
  `records/findings.md:6945`, `:7076`; LTSETTINGSH:453-458, LTSMARTBAN:225-248,
  PEERREVIEW07:46, :117; `docs/elements/catalog.md:822`; this file's `:132-135`,
  `:162`, `:234-235`, `:252`, `:283`, `:285-292`, `:298`, `:300-305`, `:502`,
  `:1238`, `:1245`. Every in-place line §17 lists carries its ⚑.
- **Code-forces honesty.** Two targets §17 calls are SPEC text and unbuilt,
  `hop-table-view-failed` (`E381`) and `hop-table-view-live` (`E357`); Step 0
  re-reads both at their landed text (`:141`) or stops. Their parameters were
  read where they are stated, generic in the seven and in `B r v k g`. No shape
  is re-decided: S3, the lane and spares, is design §21's, re-audited at §22.
- **Plan sizing.** Steps 3, 5 and 6 grow inside their one commit each (`:307`,
  `:374`, `:395`). No step is added, and the build rule note at `:422-432`
  covers them as before.
- **Gate soundness.** Every new row sits in a predicted red set, and every new
  mutant is listed at `:504` and run by the phase. The existing mutants were
  walked over R4 to R7, and each set that moves is re-pinned in place. Seven
  FIXes:
  1. R4 read `spare 3`. V2's answer to the first round's third ask follows V's
     lying part, so it arrives after the promotion, above the new lane's
     cursor. It now reads `spare 2` and `gap 1`.
  2. K4's set omitted R4 and R6, where that late answer is a gap the dropped
     cursor test would accept. Added at `:480`, with the trace.
  3. K6's set omitted R4, R5 and R7. One ask drawing every part moves R4's
     counts and lets R5's and R7's silent member serve the whole value. Added
     at `:482`, with the trace, and both added to P15.
  4. K45's R4 reading said `passed` stays 3. With the test dropped, V's
     answers after its record are not passed by either, so it reads `passed 0`.
  5. K51's R4 reading said `spare 0` alone. Under it V2 never enrolls, so the
     lie ends the entry `mc-mismatch`, which is the red reading.
  6. R5's second value had V answer every ask. Under K48 V would then open the
     lane and serve honestly, and under K41 nothing would move, so neither
     mutant could red R5. V now answers its first ask and no other.
  7. R7's *"at `T + 4000` nothing"* would move under K8, whose re-put at the
     edge adds an ask to the outbox. It now reads *"no promotion"*, which K8
     does not touch. K14's needle is pinned to the end arm alone, so it leaves
     R4 to R7, and K39's trace now names why it leaves them.
- **Residue.** Every `E#` named is minted: `E357`, `E381`, `E391`, `E402`.
  `SN32` and `SN33` are roster rows. The catalog follow-on and the view room
  fork are named for the session.
- **Prior art.** Design §21's pins, FD-249 and FD-258, read at the lines
  cited. No fork at this stage beyond the tree's own forms.

Owed before any edit lands: P1 to P15, `E381`'s and `E357`'s §19 builds at
Step 0, and P14's reading of `E381`'s P10 form.

Next: implement, once Step 0's base has landed.
