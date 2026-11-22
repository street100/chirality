---
element: E391
slug: verbs-destinations-payload-reads-ask
title: "**The verbs: a destination's payload reads as an ask or a give, an asker assembles a give bounded by its own mark and judges it by …"
design: arcs/parts/shrednet-SN17.md
status: audited
updated: 2026-11-22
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
  `reach-give` (digest, offset, room), else one of four refusal arms, and
  encodes an ask and a give part with `enc-ask` and `enc-give`;
  `lib/protocol/shrednet/asker.chiral` puts the asks of one mark on a
  one-step route at that route's row, at most 16 out and 16 entries per
  connection and a mark of at most 2 MiB, accepts a part only from the entry's link and at its
  cursor with its count `min(n - 33, size - cursor)` taken from the asker's
  own mark, joins the parts once into one `Bbuf` of `mark-size` and answers
  an `AskerView` carrying `E385`'s `mark-check` verdict, and at `asker-expire`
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
  call and values (`:554-611`), re-audited PASS in §9 (`:662-733`), the link test added by §10 (`:735-822`), the bound counted in the link's beats by §12 (`:883-1036`).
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
| `E357`'s `connection-open`, `connection-put`, `ConnectionPutR`, the `Heard` arms (`docs/elements/specs/E357-connection-type-over-hop-table-SPEC.md:189-198`, §8 `:731-751`) | one connection per (link, row), opened on first use; a destination heard as its row's `Heard` arm | `connection-open`, generic in the table's `B r v k g`, takes `(0 c) (w n) (w h)`, a `(Route I64)`, two `(SkeletonField c (Party k))` at the table's `k`, a `(Maybe Bytes)` service and the table, and answers `ConnectionOpenR` with four refusal arms; a sum carrying a connection beside the table binds the connection's party part as the table's `k` (`:195`, `:1060-1062`); `connection-put` answers `connection-queued`, `connection-full (body)` or `connection-gone (body)`, each with the connection and the table; `connection-hear` pops one table-wide queue | **constrains:** both roles open with `sf-opaque`, `sf-opaque`, `none` (`E357` Q12 at `:777`; `E394`'s call form), so each stored connection reads `(Connection l party-crypto-form socket-crypto-form n h)` at the table's `l`, and each role's table is at `k` = `party-crypto-form`; the caller pops `connection-hear` (or takes the destination entry `E397`'s `forwarding-heard` answers back untouched as `forwarding-mine`, `docs/elements/specs/E397-forwarding-heard-hop-sent-on-SPEC.md:25-26`, `:173`, `:180`), decodes the body once with `reach-verb` at the arm's row, and hands a `reach-give` to `asker-hear` and a `reach-ask`'s view to `holder-hear`. Neither role pops the queue |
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
  (Phase 159) and `E385` (Phase 174) landed, `E385` with its SN-25 text:
  `mark-digest-cmp` in `lib/protocol/shrednet/mark.chiral`, O1 to O3 green; `E381`'s design
  re-audited after SN-24 (PASS, its §9), its SPEC written and audited and its build landed, the hold
  keyed by the digest under `mark-digest-cmp`. Record the landed name of the hold's lookup and its
  type, and replace `hold-lookup` in Step 4 with it. Re-read at their landed
  text: `HopTable`'s parameters, `connection-open`, `connection-put`, `connection-close`,
  `ConnectionOpenR`, `ConnectionPutR`, the `Heard` arms, `node-link-plan-local`,
  `node-link-frame`, `node-link-tail`, `node-link-hear`, `hop-table-wake`,
  `hop-table-link`, `HopTableLinkR`, `beat-span`, `beat-canon-local`, `hop-route-links`, `hop-route-pair`, `parcel-copy`, `parcel-nonzero-at`,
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

- **Target:** `lib/protocol/shrednet/reach-verb.chiral`, new. No `module`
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
    (reach-ask  (view (HolderView l p n h)))
    (reach-give (digest (MarkDigest l)) (offset (refine I64 (>= 0))) (room Bytes))
    (reach-kind (byte I64)) (reach-digest) (reach-offset) (reach-tail))
  (def reach-header-width I64 33)
  (def reach-room (-> I64 I64) (lam (n) (- n reach-header-width)))
  ```

  - `reach-verb`, `(-> (0 p CryptoForm) (w n I64) (w h I64) (Payload p n h) (ReachVerb mark-crypto-form p n h))`,
    over `b = payload-bytes p n h x`, in this order, each test before any
    read it guards: `blen b` unequal to `n`, or `n` below 34, answers
    `(reach-kind -1)`; byte 0 neither 1 nor 2 answers `(reach-kind k)`;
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
- **Size:** M, about 110 lines.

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
  - `AskedEntry ((l CryptoForm))`, one record: `mark (Mark l)`, `link`, `span` (its link's beat in ms), `n`,
    `h`, `seq` (its put order on the connection), `cursor`, `next` (the
    lowest offset never asked), `out (List (Pair I64 I64))` (each ask out as
    offset and the instant it was put), `landed` (the instant a part last
    landed, its put at first), `parts (List (Pair I64 Bytes))` (each
    accepted part's offset and room).
  - `AskedVec ((l CryptoForm) (p CryptoForm))`: `asked-vec-nil` and one arm
    per row, `asked-vec-local`, `asked-vec-tether`, `asked-vec-radio`, each
    `(link I64) (turn I64) (1 c (Connection l party-crypto-form socket-crypto-form <row>)) (1 tl (AskedVec l p))`.
  - `Asked ((l CryptoForm) (p CryptoForm))`: `(asked (1 links (AskedVec l p)) (entries (Map (MarkDigest mark-crypto-form) (AskedEntry mark-crypto-form))) (seq I64) (duplicate I64) (gap I64) (unmatched I64) (row I64) (link I64) (tail I64) (refused I64) (full I64) (gone I64))`.
  - Result sums, each carrying `Asked` and the table on every arm:
    `AskerPutR` (`asker-put-queued`; refusals `asker-put-held`,
    `asker-put-long`, `asker-put-over`, `asker-put-asked`,
    `asker-put-no-link`, `asker-put-pair`, `asker-put-full`), `AskerHeardR`
    (`asker-heard (done (Maybe (AskerView mark-crypto-form)))`),
    `AskerExpiredR` (`asker-expired (ended (List (Mark mark-crypto-form)))`).
  - `asker-new` at an empty vector and map, counters 0; `asker-close` closing
    each connection by `connection-close`, discarding what it hands back.
  - `asker-put`, and every asker def over the table, at `(HopTable node-link-crypto-form parcel-crypto-form B r v party-crypto-form g)`, generic in `B r v g` (`E381`'s seven, `docs/arcs/parts/shrednet-SN18.md:308`; `hop-table-link`'s type and the connection's party part as `k`, `E357` SPEC `:1046`, `:1057-1062`), the route's `r` among them: a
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
    entry is inserted with `link` the route's link, `cursor` 0, `next` 0, `landed` `now`, `span` as read, `seq` from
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
  - `asker-hear`, `(w n I64) (w h I64)`, the heard link, a
    `(ReachVerb mark-crypto-form p n h)`, `now`, `Asked`, the table. Any arm
    but `reach-give` adds to `refused`. For `reach-give d off room`: no entry
    at `d` adds to `unmatched` (A3); an entry whose `(n h)` differs adds to
    `row` (A4); a heard link other than the entry's `link` adds to `link` (A10); `off` below `cursor` adds to `duplicate`, above it to `gap`,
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
    answers `mc-short`. No `bcat` over parts. Then the connection's free
    slots are allotted.
  - `asker-expire`, `now`, `Asked`, the table: each entry with `now - landed`
    above its bound, `(* (/ asker-bound s0) (max span s0))` with `s0` the span of `beat-canon-local`'s beat (4000 ms at a span of 4 or less, 1000 beats above it), is removed and its mark answered in `ended`; each
    other entry whose ask at `cursor` is out with `now - put` above
    that bound has every ask in `out` put again in offset order on the entry's own connection, its `link` unchanged, each
    instant set to `now`. Then every connection's free slots are allotted.
    The comparison is strict: at exactly the bound nothing moves (A7).
- **Check:** P5 for the module; Phases 138 and 139 by hand.
- **Size:** L, about 220 lines.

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
  - `golden/`, nine files written from decision 3's table by a separate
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
- **Size:** M, about 200 lines over ten files and nine golden files.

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
- **Size:** L, about 320 lines.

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
  | D1 | every kind byte 0 to 255 over an otherwise valid ask at each row | 1 `reach-ask`, 2 `reach-give`, every other `reach-kind <k>` |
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
  | A6 | one content byte changed in one part | `mc-mismatch` |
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
  | K3 | `asker-hear`: the count taken as `reach-room n` without `size` | the short last part | A1, A5 |
  | K4 | `asker-hear`: the cursor test dropped | duplicates and gaps accepted | A2, W2 |
  | K5 | `asker-hear`: the zero test past the count dropped | a storage channel in the tail | A5 |
  | K6 | `holder-hear`: every part from the view's offset put | amplification | S2, S3 |
  | K7 | the allotment's `asker-window` test dropped | the window | A9 |
  | K8 | `asker-expire`: `>` made `>=` at the re-put | the bound's edge | A7 |
  | K9 | the walk list gains `n2-bcat.chiral` | a quadratic join | N2 |
  | K10 + | `reach-verb`: the high-bit test on the offset dropped | a negative offset | D3 |
  | K11 + | `reach-verb`: the length test dropped | a read past a short payload | D5 |
  | K12 + | `enc-ask` and `enc-give`: the offset's two words swapped | byte order | C1, C2, W1 (its ask at one room reads `room · 2^32`, past the size, and the holder is silent) |
  | K13 + | `enc-give`: the test against `mark-size` dropped | an offset outside the value | E2, S1 |
  | K14 + | `asker-expire`: the no-progress end dropped | an ask that draws nothing never ends | A7 |
  | K15 + | `asker-put`: the ceiling test dropped | the mark cap | A8 |
  | K16 + | `asker-hear`: the link test dropped | a part from another link joins the entry | A10 |
  | K17 + | `reach-verb`: `mark-digest-of (parcel-copy 24 b 1)` replaced by `(some (the (MarkDigest mark-crypto-form) (mark-digest (parcel-copy 24 b 1))))` | a digest with a nonzero tail accepted | D2, D6 |
  | K18 + | `reach-verb`: the digest test moved before the kind test | decision 3's order | D6 |
  | K19 + | `enc-ask`: the room-multiple test dropped | an ask no holder answers | E1 |
  | K20 + | `asker-hear`: the `unmatched` count dropped | a give with no entry dropped uncounted | A3 |
  | K21 + | `asker-hear`: the row test dropped | a part at another row joins the entry | A4 |
  | K22 + | `asker-hear`: `(mark-check mark-crypto-form mark bytes)` → `(mark-check mark-crypto-form (mark-of bytes) bytes)` | the verdict not bound to the asker's own mark | A6, W3 |
  | K23 + | `asker.chiral`: `asker-window` 16 → 15 | the window drifts from the depth | X1, A9 |
  | K24 + | `asker.chiral` gains `(import "protocol/shrednet/holder")` | the import narrowing | N1 |

  Each needle is written once in Steps 2 to 4's text so `edit` applies; a needle matching other than once is fixed in the step before Step 7.
- **Named phase:** Phase 178, `tools/test/reach-verb.sh`, judged by `prog/gate-reach-verb.chiral`.
- **Mutant:** K1 to K24 above, K25 and K26 (§7), each run by the phase; K9 over the walk, the rest over a scratch `lib/`.
- **Done when:** the suite is green with Phase 178 reading every row ok and every red set matching the table as P8 measured it,
  and Phases 116, 138, 139, 159 and 174 unchanged in verdict (138's and 139's counts move by the three modules).

## 5. Residue and links

- **Deliberately unbuilt:**
  - A give over more than one node, the reply block in the ask's tail (2015,
    991 and 223 B), and a forwarder joining duplicate asks: `shrednet/SN49`.
  - The chunked mark, a part verified alone, the sibling path a give carries
    and resuming at another holder: `shrednet/SN32`, a revisit of this codec.
  - The sealed payload: `shrednet/SN30`.
  - Gated holdings: `shrednet/SN27`, `shrednet/SN22` (decision 13).
  - Kept constructors for `HolderView`, `ReachVerb` and the give part:
    `enforcement/N54` (decision 16); D5 and E1's open-built forms stand
    until then.
  - The `nl-bus` arm under the verbs: W2 and W3 relay frames; the bus's own
    delivery is `E357`'s gate.
  - A connection idle after its last entry stays open until `asker-close`;
    its count is bounded by the table's links.
  - The in-order window's ARQ precedent, Bitswap's duplicate-block measurement, and BitTorrent clients'
    handling of a block no request asked of that peer (design §10 residue 2): owed `research`, unpinned.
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
