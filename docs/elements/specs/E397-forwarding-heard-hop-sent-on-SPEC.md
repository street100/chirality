---
element: E397
slug: forwarding-heard-hop-sent-on
title: "**Forwarding: a heard hop sent on at most once within a window, every refusal discarded and counted per inbound link, and a hop's code …"
design: arcs/parts/shrednet-SN19.md
status: audited
updated: 2026-11-22
---

# E397 SPEC: **Forwarding: a heard hop sent on at most once within a window, every refusal discarded and counted per inbound link, and a hop's code …

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/shrednet-SN19.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

> **Text-level, 2026-11-22.** Builds and probes are on hold on this VM, so
> nothing was run: every reading below is a citation, a definition or
> arithmetic, and every measurement is a measure-first step (§3 step 1, step
> 4's check) for a later run. No row reads measured.

## 1. Deliverable

- **After this runs:** `lib/protocol/shrednet/forwarding.chiral`, a `(cat A)`
  module naming no crossing, holds `ReplayCache`, `ForwardingDrops`,
  `ForwardingR` and `forwarding-heard`. Handed `now`, a `Heard` entry, the
  cache and the hop table, it answers a destination back untouched for `E391`;
  it sends a hop on through `E357`'s `hop-table-forward`, under the inbound
  link the hop arm names, at most once per distinct parcel within
  `W` = 2000 ms; and it discards and counts per inbound link every hop heard
  on a bus, every view whose key or check is off `E354`'s width, every onward
  that does not encode, every replay inside `W`, every hop past its inbound
  link's share, and every `no-link`, `pair` and `full` refusal, signalling
  nothing upstream. Phase 179 (`tools/test/forwarding.sh`, native judge
  `prog/gate-forwarding.chiral`) reads its rows green and each run mutant at
  its pinned red set, the ring row R1 among them: three programs, each hop's
  log naming its next link alone.
- **Chosen shape:** Shape B (design §5, `docs/arcs/parts/shrednet-SN19.md:176-179`):
  the key FNV-1a-64 over `next`, the width-checked `key` and `check`, and
  `enc-onward` of the onward at its own pair; an exact `E27` map with
  `E347`'s FIFO in arrival order; a share per inbound link, refused past it,
  never evicting. The face is the design's (`:183-219`), decisions 1 to 14
  (`:223-238`), with the constraints of §2. Since the design: `E357`'s revisit
  SN-23 (`records/shrednet.md`; `E357` SPEC §10, `:908-1021`) puts each
  forward under its inbound link's source `(- 0 inbound)`, so
  `forwarding-heard` passes the hop arm's `link` as `inbound`, and the design's
  outbound-queue limit (`:259`) and decision 12's sentence on source 0
  (`:236`) retire when `E357` lands (`E357` SPEC `:1014-1017`). `E381`'s
  revisit SN-24 makes `hop-table-join-gated` refuse what the read refuses
  (G8), so decision 7's premise holds for gated routes too (§2 row P).
- **Non-goals:** the slot read, the re-pad and the onward's encode (`E358`);
  the put and the source per inbound link (`E357`); a destination's reading
  (`E391`); a replay older than `W` and the aimed collision (`shrednet/SN31`,
  design decisions 11 and 12); an open-built view or `Heard`
  (`enforcement/N54`); the router (`E381`), which forwarding never calls
  (`docs/arcs/parts/shrednet-SN18.md:374`, SN-24 at `:638-644`); the stream links the ring runs on
  (`E379`); the monotonic read (`clock/TI2`). No `lib/typing/` change and no
  compiler generation: the module is a leaf.

## 2. What the code forces

Read 2026-11-22 at `8bfda450`, text only. `lib/protocol/shrednet/` does not
exist; every target below is a SPEC's text (each `E#` named reads `design` in
`docs/elements/ledger.md`) or a live `lib/` file.

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| A. `E341`'s census, `docs/elements/specs/E341-security-index-every-shrednet-values-SPEC.md:30-31`; the face (`:189-202`) | `(data ForwardingDrops () …)`, no index | every data under `lib/protocol/shrednet/` takes `CryptoForm` as its first parameter; Phase 138 counts it, and `E357` row Q refused its own index-free sum for the same reason (`E357` SPEC `:106`) | **constrains:** `ForwardingDrops ((l CryptoForm))`, so `dropped` is `(Map I64 (ForwardingDrops l))`. Every data this SPEC adds takes `(l CryptoForm)` first: the walk's result sum, and the drop helper's field sum if it takes one (Step 2) |
| B. the imports (`:183-185`) | `hop-table`, `parcel`, `prelude/fnv1a`, `prelude/map` | the module also names `i64-cmp` (`lib/prelude/ord.chiral:16`), `Maybe`, `Pair` and `List`, `CryptoForm`, `Beat`, `beat-span` and the FIFO helpers (`docs/elements/specs/E347-emission-discipline-connection-put-enqueues-SPEC.md:126`, `:133-138`, `:154`); `E357`'s Step 1 imports each module it names, `beat` and `crypto-form` among them, though `parcel` already imports the kind (`E357` SPEC `:176-178`) | **constrains:** imports `prelude/prelude`, `prelude/ord`, `prelude/maybe`, `prelude/list`, `prelude/map`, `prelude/fnv1a`, `protocol/shrednet/crypto-form`, `beat`, `parcel`, `hop-table`; probe P2 reads whether any is redundant |
| C. `Heard`, `E357` SPEC `:189`; `hop-table-forward`, `:199` | `forwarding-heard` over *"a (Heard l p)"*, generic in `(w n) (w h)` (probe P2, `:304-306`) | `Heard` has six arms by audience and row, each `(link I64) (peer I64)` then a view or a body at `(2048 8)`, `(1024 8)` or `(256 3)`; `hop-table-forward` is generic in `B` and `(w n) (w h)` at `node-link-crypto-form` and `parcel-crypto-form` | **constrains:** `forwarding-heard` is generic in `B` alone, at the two constants; it cases the six arms, answers the three destination arms `forwarding-mine`, and calls one helper generic in `(w n) (w h)` over the `HopView` from each hop arm at that row's literals, so the decision order of §5 is written once |
| D. `inbound`, `E357` SPEC §10 (`:931-936`), revisit SN-23 | none: the design put the forward under source 0 and named it a limit (`:259`) | `hop-table-forward` takes `(inbound I64)` after `(w n) (w h)`, the `link` of the `Heard` hop arm, tests it live and puts at `(- 0 inbound)`; `E357`'s SPEC is `draft`, owed a re-audit with Q13 and Q14 (`:990-999`) | agrees: the helper passes the hop arm's `link`. **Constrains:** step 0 reads the landed `hop-table-forward` and takes its argument order from it |
| E. `HopTableForwardR`, `E357` SPEC `:192` | `queued`, `no-link`, `pair`, `full` (design `:58`) | four arms, each refusal with the view, each with the table | agrees: `queued` records the key (decision 6); each refusal adds one to its field (decision 8) |
| **F. the share's inputs and the bus test**, decisions 4 and 7 (`:228`, `:231`) | the share reads *"the inbound link's beat"* and *"its plan's"* `heard-room`; the bus test reads `peer` or *"walks to the inbound link's arm"*, left to probe P5 | the beat and `heard-room` are fields of `NodeLinkPlan` (`E357` SPEC `:185`), held in the `NodeLink` arm (`:186`) inside `HopTable`'s linear `links` vector (`:191`); `Heard` carries `link` and `peer` alone; `hop-table.chiral` exports no query of a link's arm or plan; every walk over the vector threads a result sum carrying it (row O, `:104`) | **constrains:** one walk in `forwarding.chiral`, the module's one case of `hop-table`, naming every field and rebuilding the table, answering a three-arm result sum carrying it: a `Sock` link with its share, a bus link, or no live link of that id. Since the share forces the walk, the bus test reads the arm the walk found and `peer` is never read: P5's question is closed by construction. `E381` adds four unrestricted fields to `HopTable`, `held`, `peers-heard`, `joined` and `joined-gated` (`docs/arcs/parts/shrednet-SN18.md:308-312`; `E357` SPEC `:55-56`), and `SN20`'s `summaries` waits on `records/author-calls.md:817` (`shrednet-SN18.md:651-654`). `E391` builds only after `E381`'s build lands (`E391` SPEC `:134-136`), so W1, and the element's `built` with it, wait on `E381` whatever this SPEC orders. If `E381` lands first, nothing breaks: step 0 reads the landed field list and the case names it. If this module landed first, `E381`'s new fields would fail its load (`field binder usage mismatch`, P2's second form) and redden Phase 179 until `E381`'s build edited a file of this element. **Constrains:** steps 2 to 4 build after `E381` lands (row P) |
| G. the share's arithmetic, decision 4 | `floor(W / 2^k) + 1 + heard-room`; `beat-free` taking `beat-canon-local`'s `k` | `E347` reads the interval at one site, `beat-span`, `2^k` with `k` clamped to 0..10 (`E347` SPEC `:66`, `:154`); `(beat-fixed 12)` constructs until `N54` | **constrains:** `forwarding-share` is `(+ (/ forwarding-window (beat-span k)) (+ 1 heard-room))` under `beat-fixed k`, and the same at `k` 2 under `beat-free`; the span is at least 1, so no division by zero. At the canonical plans: 757 and 288 (row W2) |
| H. the key, decision 1 (`:225`) | FNV-1a-64 chained by `fnv1a-go`'s accumulator; `next` as 2 B little-endian; widths by `parcel-width` | `fnv1a-go bs i acc` folds from `i` and answers `acc` at the end, `fnv1a` starts it at the offset basis (`lib/protocol/apc.chiral:126-130`, lifted unchanged by `E385` Step 1, `docs/elements/specs/E385-insecure-mark-values-address-typed-SPEC.md:127-154`); `pack-u16` is little-endian (`E354` SPEC `:69`, `lib/prelude/prelude.chiral:103`); `parcel-width 0 pf-key` 32 and `pf-check` 8 (`E354` SPEC `:198-208`); `enc-onward` answers `ParcelEncoded` (`E358` SPEC `:217`, `E354` SPEC `:192-196`) | agrees. **Constrains:** `forwarding-key` is `fnv1a-go e 0 (fnv1a-go c 0 (fnv1a-go k 0 (fnv1a (pack-u16 next))))`, `e` the bytes of `parcel-encoded`, so the basis is `fnv1a`'s and no literal stands here; every other `ParcelEncoded` arm is the `encode` drop |
| I. the cache's parts, `lib/prelude/map.chiral:86`, `:99`, `:146`, `:163`; `E347`'s FIFO | an `E27` map from key to arrival, `E347`'s FIFO of `(arrival, (key, link))`, `held` per link | `m-lookup`, `m-insert`, `m-delete`, `m-fold` over a comparator; the FIFO helpers generic in `A` | agrees. **Constrains:** `held` drops a link's entry at 0, so `held` names only links with live entries; a key is inserted only after `m-lookup` answered `none` in the same call, so `m-insert` suffices |
| J. the clock, decision 10 (`:234`); `E357` SPEC `:214-215` | `now` read *"where `E357`'s wake already reads the monotonic clock"* (`:185-186`) | `hop-table-step` reads the clock inside and hands no `now` out; `hop-table-wake` takes `now` from its caller | **constrains:** a program that forwards drives `hop-table-wake` with its own read through `clock/TI2`'s porttype and passes the same `now` to `forwarding-heard`; R1's programs do so |
| K. row W1, decision 3 (`:227`) | *"A judge row holds `2W` at or below the ask bound"* | the bound is `asker-bound`, 4000, a def in `lib/protocol/shrednet/asker.chiral` (`docs/elements/specs/E391-verbs-destinations-payload-reads-ask-SPEC.md:237`, from `docs/arcs/parts/shrednet-SN17.md:242`); `E391`'s SPEC, `draft`, names W1 as reading it (`:537`); `asker.chiral` imports `protocol/shrednet/hop-table` (`:232-235`); the design's build order (`:290-292`) omits `E391` | **constrains:** W1 reads `asker-bound` in its own subject, the one importing `protocol/shrednet/asker`, so the other subjects build without it; W1 waits on `E391`'s build as R1 waits on `E379`'s; the element reads `built` only when both pass |
| L. row R1, decision 14 (`:238`) | three programs over `E379`'s `stream-link-listen`, `stream-link-accept`, `stream-link-connect` | the three are `E379`'s, each answering a link into the table or the `Sock` back (`docs/elements/specs/E379-shrednet-protocols-four-profile-forms-SPEC.md:186-192`); `E379`'s SPEC is `blocked` at its row C (`:16-23`), every protocol loading the codec whose six `lib/memory/buf.chiral` region externs `E261` charges as crossings; the settled reading builds `E379` after `E261`'s charge reads them as none (`records/shrednet.md:116`, SN-12), which is `syscall-custody/SC10` (`docs/arcs/syscall-custody-arc.md:185`) | **constrains:** R1 waits on `E379` built, behind `SC10`. The ring programs are plain roots with no `(profile …)` clause, so `E379`'s row C refusal does not reach them |
| M. names, `E342` (`docs/arcs/parts/shrednet-SN41.md:269-270`) | `ReplayCache`, `replay-cache`, `ForwardingDrops`, `forwarding-drops`, `ForwardingR`, `forwarding-sent`, `forwarding-dropped`, `forwarding-mine`, `forwarding-heard` free (`:216-219`) | re-grepped at `8bfda450` with `git grep -w` over tracked `.chiral`, `.prog`, `.port`, `.sh`, `.profile`, `.manifest`: those and this SPEC's `forwarding-window`, `forwarding-share`, `forwarding-key`, `forwarding-sweep`, `replay-cache-new`, the stem `gate-forwarding` and `forwarding.sh` have no site; prefixes `fws-` and `gfw-` occur only in a pinned source text. No component is a reserved component word and no whole name a reserved bare word | agrees. The walk's result sum and the hop helper are named at implement time against the same check, as `E357`'s walks are (`E357` SPEC `:192`) |
| N. the phase number | none | `run_phase` lines reach 165 (`tools/test/run-tests.sh:440-441`); SPECs claim through 177, and `E391`'s SPEC, written beside this one, claims 178 (its `:38`, `:92`); `Phase 179` occurs nowhere else under `docs/`, `records/`, `tools/`, `.planning/`, `lib/`, `prog/` | **constrains:** Phase 179, re-grepped at step 0 |
| O. the bounds census, `records/bounds-census.md:3-8` | none | every `str-sub` and `bslice` carries a verdict | **constrains:** no `bslice` or `str-sub` in the module, the subjects or the judge; `pack-u16 next` is hashed whole |
| P. `E381` after its revisit SN-24, `docs/arcs/parts/shrednet-SN18.md` decision 7 (`:374`), the ⚑ section (`:638-644`), G8 (`:473`); the design read 2026-11-22, `draft` for re-audit, no SPEC | decision 7 (`:231`): *"No route `E381` reads names a bus hop that is not last"*, so the bus drop removes nothing from an honest route | the read and `hop-table-join-gated` each refuse a bus hop that is not last (G8); *"Forwarding consults no router"*, `forwarding-heard` sending a hop on the link its own slot names; `HopTable` gains the four fields of row F | agrees: F4's drop rests on both refusals. **Constrains:** the module calls no `hop-table-route`, `hop-table-route-gated`, `hop-table-read` or `hop-table-join-gated`, C1 counting each absent (M22); steps 2 to 4 build after `E381` lands, the walk naming its fields (row F) |

- **Constraints carried into §3:** `ForwardingDrops` and every new data indexed
  by `(l CryptoForm)`; the ten imports; `forwarding-heard` generic in `B` at the
  two constants, one hop helper generic in `(w n) (w h)`; `inbound` the hop
  arm's `link`; the one walk over `HopTable` for the share and the bus test,
  `peer` unread, written after `E381` lands over its field list; no router
  call; the share through `beat-span`; the key through `fnv1a` then
  `fnv1a-go`; `held` cleared at 0; `now` from the caller's own read beside
  `hop-table-wake`; W1 after `E391` in its own subject, R1 after `E379`;
  names; Phase 179; no `bslice`.
- **Refusals:** none.

**Prior art.** The design's pins stand: Sphinx's seen-tag table stored once
the message is accepted (`SPHINXOAK09:763-771`), HORNET's session expiry
(`HORNET:543`, `:2806-2812`), Kerberos failing closed (FD-115,
`records/findings.md:4044`; `RFC4120:1708`, `:1723`), and FNV-1a-64's
definition (FD-238, `:6762`). One pin postdates the design and bears on its
owed question of an exact set against a Bloom filter: FD-242 (`:6852`) finds
chosen insertions pushing a Bloom filter's false-positive rate up and a known
salt no defence, so a filter keyed on bytes a neighbour chooses would add a
drop class the exact map lacks. This stage's own fork is reading the inbound
link's kind and rate from another module's record, which §2 row F settles
inside the tree's own forms. Queries of `records/findings.md` for
`Katzenpost`, `Nym`, `Oorschot`, `claw` and `second preimage` matched nothing
on replay filters or FNV, so Katzenpost's and Nym's replay filters, a
published FNV-1a-64 second-preimage cost, and a memoryless claw search for
P7 (van Oorschot and Wiener's parallel collision search) stay owed, unpinned.

## 3. Change plan (ordered, commit-sized)

### Step 0: the base check (writes nothing)

- **Change:** at the build's HEAD confirm, each by a named anchor:
  `lib/prelude/fnv1a.chiral` with `fnv1a` and `fnv1a-go` (`E385`);
  `lib/protocol/shrednet/crypto-form.chiral`, `parcel.chiral` with
  `parcel-width`, `pf-key`, `pf-check`, `ParcelEncoded`, `parcel-encoded`,
  `HopView`, `hop-view-next`, `hop-view-key`, `hop-view-check`,
  `hop-view-onward`, `enc-onward` (`E354`, `E358`); `beat.chiral` with `Beat`,
  `beat-fixed`, `beat-free`, `beat-span`, `outbox-fifo-push`,
  `outbox-fifo-pop` (`E347`); `hop-table.chiral` with `Heard`'s six arms,
  `NodeLinkPlan`, `NodeLink`, `HopTable`, `HopTableForwardR` and
  `hop-table-forward` taking `(inbound I64)` (`E357` after its SN-23
  re-audit); `E381`'s build landed in `hop-table.chiral`, `HopTable` holding
  its fields (§2 rows F and P); `sock-link.chiral` with `hop-table-wake`; `run_phase` lines for
  `E357`'s Phase 159, `E385`'s 174, and 138, 139, 152, 154. Read the landed
  `hop-table-forward` and `HopTable` field list and take their spellings and
  order from them. Re-grep `Phase 179` and `run_phase 179`, §2 row M's names,
  `fws-` and `gfw-`; confirm `lib/protocol/shrednet/forwarding.chiral`,
  `tools/test/samples/e397/`, `prog/gate-forwarding.chiral` and
  `tools/test/forwarding.sh` absent. For W1, `E391`'s `asker.chiral` with
  `asker-bound`; for R1, `E379`'s `stream-link.chiral`, its Phase 173, and
  `clock/TI2`'s routed read. Any miss stops the run and returns to the
  session, except `E391`'s and `E379`'s, which hold W1 and R1 out: the other
  rows build, the element stays below `built`.
- **Size:** none.

### Step 1: measure first (writes nothing in the tree)

Each probe runs through `tools/contain/contain.sh` at the 3072 MB cap, sources
in a scratch folder outside the tree, over the landed modules. Each expected
reading is a prediction; any other stops the run and returns to the session.

| # | form | expected | gates |
|---|---|---|---|
| P1 | two `parcel-make` parcels at `(2048 8)` toward link 2, payloads differing in one byte; `enc-parcel` of each, the first 46 bytes (pair field and slot 0) compared, then `forwarding-key` of each view | slot 0 equal (Shape A's refusal, design `:133-140`); the two keys differ | F3, M1 |
| P2 | the module of step 2 in a scratch root: `forwarding-heard` at `B` = `Unit` and at `(BusHandlesVec node-link-crypto-form)`, `hop-table-forward` threaded on every arm, the walk casing `hop-table` with every field named; then the walk dropping one field binder | loads; the dropped binder `load: field binder usage mismatch` (`E357` Q4b); any import P2 shows unused is cut | §2 rows B, C, F |
| P3 | `forwarding-key` beside `fnv1a` of `bcat` of the four pieces, for three views | equal | H1 |
| P4 | a hop stalled over a socketpair while its peer writes at `k` 2, then woken: frames read inside `W` against the share of 757 | at most 757; more is a finding against decision 4, returned to the session as a `revisit` trigger on the design | decision 4 |
| P7 | the aimed collision's cost, sliced: a meet in the middle matching the low `j` bits of a target state, its table 2^(j/2) states, at `j` 24, 32, 40 (4096, 65536 and 2^20 states), wall clock and peak each, the next slice run only while the last peak is under a quarter of the cap; the low `j` bits of FNV's state depend only on the low `j` bits before it (FD-238's step, a xor then a multiply mod 2^64). At `j` 16 the table is 256 states and shows no growth | cost per `j` measured, then extrapolated to 64: the full table, 2^32 states of 8 B, is about 32 GiB, past the cap, so unless a memoryless claw search (owed, §2) fits, P7 records decision 12's class as derived only and no gate row aims a collision | decision 12's limit |

P5 is closed by §2 row F, and the design's P8 is `E357`'s FW6 (`E357` SPEC
`:999`), run here through `forwarding-heard` as F9. P6 is R1.

- **Size:** none in the tree.

### Step 2: the module

- **Target:** `lib/protocol/shrednet/forwarding.chiral`, new; `MAP.md`, one
  line under the tree contract's module key.
- **Change:** a header naming the element, the design, decisions 1 to 10,
  that the module names no crossing and the fence holds it, that every data
  takes the link's `CryptoForm` first, and that the key's hashed fields are
  the `insecure` form's (decisions 11 and 12 hand the rest to `SN31`). The ten
  imports of §2 row B, then
  `(module protocol/shrednet/forwarding (cat A) (alt upper))`. The forms (`l`
  the link part, `p` the parcel part; every def at `node-link-crypto-form` and
  `parcel-crypto-form`, generic in `B`):
  - `(def forwarding-window I64 2000)`.
  - `ForwardingDrops ((l CryptoForm))`: `(forwarding-drops (replayed I64) (share I64) (bus I64) (width I64) (encode I64) (no-link I64) (pair I64) (full I64))`.
  - `ReplayCache ((l CryptoForm))`: `(replay-cache (seen (Map I64 I64)) (order (Pair (List (Pair I64 (Pair I64 I64))) (List (Pair I64 (Pair I64 I64))))) (held (Map I64 I64)) (dropped (Map I64 (ForwardingDrops l))))`; `replay-cache-new`, every map `mtip` and the FIFO two `nil`s.
  - `ForwardingR ((l CryptoForm) (p CryptoForm) (B (type 0)))`: `(forwarding-sent (next I64) (cache (ReplayCache l)) (1 t (HopTable l p B)))`, `(forwarding-dropped (next I64) (cache …) (1 t …))`, `(forwarding-mine (entry (Heard l p)) (cache …) (1 t …))`.
  - `forwarding-share`, `(-> (NodeLinkPlan node-link-crypto-form) I64)`: §2 row G.
  - the walk (§2 row F): an inbound id and the table, one `case` of `hop-table` naming every field, a recursion over `links` threading a one-field result sum per step (`E357` row O), answering the three-arm sum: `nl-stream` or `nl-tether` of that id with `forwarding-share` of its plan, `nl-bus` of that id, or none; the table rebuilt under its expected type on every arm.
  - `forwarding-key`, `(-> I64 Bytes Bytes Bytes I64)`: §2 row H.
  - `forwarding-sweep`, `now` and the cache: while the FIFO's oldest entry has `now - arrival > forwarding-window`, pop it, `m-delete` its key from `seen`, and take one from its link's `held`, deleting the entry at 0. An entry exactly `W` old stays (decision 4).
  - a drop helper: the inbound id, a field of `ForwardingDrops`, the cache; one added to that field of that link's counts, zeros when absent. The field is chosen by an index sum or by one def per field, at implement time, against row M; an index sum takes `(l CryptoForm)` first (row A).
  - the hop helper, generic in `(w n I64) (w h I64)`: `now`, `inbound`, the `HopView` at `(n h)`, the cache, the table. In order: (1) the walk; no live link answers the `no-link` drop, a bus link the `bus` drop (decision 7); (2) `hop-view-key` of width `parcel-width 0 pf-key` and `hop-view-check` of `parcel-width 0 pf-check`, else the `width` drop (decision 1); (3) `enc-onward n h n h` of `hop-view-onward`, any arm but `parcel-encoded` the `encode` drop; (4) `forwarding-key`; (5) `forwarding-sweep`; (6) `m-lookup` of the key in `seen`, `some` the `replayed` drop; (7) the link's `held` at its share, the `share` drop, never evicting (decision 5); (8) `hop-table-forward n h inbound view t`: `queued` inserts the key at `now` in `seen`, pushes `(now, (key, inbound))` on the FIFO, adds one to `held`, and answers `forwarding-sent` with `next`; `no-link`, `pair` and `full` each the drop of that name, nothing recorded (decisions 6 and 8). Every drop answers `forwarding-dropped` with `hop-view-next`, the view discarded. Never a throw.
  - `forwarding-heard`, generic in `B`: `now`, a `(Heard node-link-crypto-form parcel-crypto-form)`, the cache, the table. The three hop arms call the hop helper at `2048 8`, `1024 8` and `256 3` with the arm's `link` as `inbound`; the three destination arms answer `forwarding-mine` with the entry as given, the cache and the table untouched (decision 9). `peer` is bound and unread.
- **Check:** P2's root re-run over the committed module; Phases 138 and 139
  run by hand green with the module counted.
- **Size:** M, about 220 lines. A leaf; no generation.

### Step 3: the subjects

- **Target:** `tools/test/samples/e397/`, new: `fws-pure-subject.chiral`,
  `fws-bus-subject.chiral`, `fws-bound-subject.chiral`, `fws-ring-a.chiral`,
  `fws-ring-b.chiral`, `fws-ring-c.chiral`.
- **Change:** every def `fws-`; no `extern`; no `insecure`; no `bslice`. Each
  subject prints one line per reading, then `done`, and judges nothing
  (`E347` SPEC `:169-215`).
  - The pure subject, at `B` = `Unit`, opens socketpairs for its links (the
    makers take a `Sock`) and closes them: stream link 1 (`node-link-plan-local`),
    stream link 2, tether link 3 (`node-link-plan-tether`), stream link 4
    under `(node-link-plan (beat-fixed 10) 16 256 8 0)`, whose share is
    `2000 / 1024 + 1 + 0` = 2, and stream link 5. Views come from
    `parcel-make` then `parcel-audience`, each wrapped in its row's `Heard` hop
    arm with `peer` 0; open-built views and onwards by their constructors.
    Rows F1 to F3, F5 to F9, W2 and H1 of §4, every `now` a row passes
    rising within its sequence, each on a fresh
    `replay-cache-new` unless the row names a sequence. Every printed cache
    reading is `held` per link, the size of `seen` by `m-fold`, and each
    link's eight counts.
  - The bus subject, at `(BusHandlesVec node-link-crypto-form)`: stream link 1
    and `nl-bus` link 2 by `node-link-bus` over `pool-create 79332`, as
    `E357`'s SK2 makes its bus link; row F4; the pool and `Fd` closed.
  - The bound subject imports `protocol/shrednet/forwarding` and
    `protocol/shrednet/asker` and prints `(* 2 forwarding-window)` and
    `asker-bound`, row W1; it builds only once `E391` lands (§2 row K).
  - The ring: three roots, each a loop reading the monotonic clock once per
    turn through `clock/TI2`'s porttype, then `hop-table-wake` at that `now`
    (§2 row J), then `connection-hear` and `forwarding-heard` at the same
    `now` for each heard entry. Each listens on its own pathname socket in
    the scratch folder the front end passes. A connects to B, then accepts
    from C; B accepts from A, then connects to C; C connects to A, then
    accepts from B; each connect retried until the listener exists. Ids
    follow: at A, link 1 to B and 2 from C; at B, 1 from A and 2 to C; at C,
    1 to A and 2 from B. A opens a `(2048 8)` connection over route
    `(1 2 1)`, `sf-opaque`, `sf-opaque`, `none` (`E357` SPEC `:807-808`), and
    puts one payload. B and C print `sent <next>` for each `forwarding-sent`
    and `dropped <next>` for each `forwarding-dropped`, the only fields
    `ForwardingR` hands them, and stop once their outbox is empty after a
    send; A prints `delivered` and `fnv1a` of the payload on its
    `forwarding-mine`, then stops. Every role stops at 10 s whatever it heard,
  printing `stopped` first when it stops so; each role's last line is `done`.
- **Size:** L, about 395 lines: the pure subject near 220, the bus subject
  near 40, the bound subject near 15, the ring roots near 120.

### Step 4: the judge, the front end, Phase 179 (one commit)

- **Target:** `prog/gate-forwarding.chiral` (entry `gate-forwarding-main`),
  `tools/test/forwarding.sh`, `tools/test/run-tests.sh` one line.
- **Judge:** `E347`'s form (`E347` SPEC `:221-247`), as `E357`'s Step 5: a raw
  entry module importing the preludes, `surface/sexp`, `evidence/expect`,
  `evidence/gate-judge`; no `extern`, no `bslice`, no `str-sub`; names
  `gfw-`. Inputs on stdin: `cc`, `scratch`, `source` for the module,
  `subject` per ELF, `mut <M> <src> <elf|->` per mutant, `mode full`.
  Subjects run through `gj-run-argv` at a 20 s deadline; the ring through one
  `gj-run-argv` of the front end's ring runner, which starts the three roots
  together and gathers their logs. C1 reads the module source by
  `read-all-str`. Under `mode full` each mutant's source is first checked to
  differ from the base, then its rows run and its whole red set is compared
  with §4's pin. Tally by `gj-tally`.
- **Front end:** `tools/test/beat.sh`'s pattern (`E347` SPEC `:248-266`):
  contains itself, sources `tools/test/judge.sh`, `CHIRALITY_NO_CACHE=1`,
  builds each subject over `lib/` by `judge_build` and each mutant's over a
  scratch `lib/` through `JB_LIB`, every edit refused unless its needle occurs
  once and the file changed; one `JUDGE=` line; no `timeout`.
- **`run-tests.sh`:** `run_phase 179 "forwarding: a heard hop sent on once within a window (E397)" forwarding.sh`,
  the patch cut against the index's copy, staged by `git apply --cached`,
  committed with no pathspec only when the index holds this step's paths
  alone (`E354` SPEC step 6).
- **Check:** measure first, under `tools/contain/contain.sh` at the 3072 MB
  cap: one base build of each subject, wall clock and peak recorded; one ring
  run, its wall clock against the 20 s deadline; one mutant build, its cost
  times the mutant count. Stop and report if the full set would pass 300 s or
  the ring needs more than 20 s.
- **Size:** L. Judge about 350 lines, front end about 90, one line.

### Step 5: the ledger

- **Target:** `docs/elements/ledger.md`, the E397 row at `:650`.
- **Change:** state `built`, naming Phase 179, its rows, its run mutants and
  step 4's measured cost; only once W1 and R1 pass.
- **Size:** S.

> A step touching `lib/` or `prog/` is compiler source and owes the build rule
> in [[working-discipline]]: build-new, test, promote, generations from the
> same blob until two consecutive agree, a non-empty check before every `cmp`,
> a stop at `C4`. A comment-only edit counts. Steps 2 and 4 touch only leaves:
> nothing the compiler imports reaches `protocol/shrednet/`, so they are built
> and run and owe no generation (`docs/definitions/working-discipline.md:23`,
> `:72`). Nothing is promoted.

## 4. Conformance gate

- **Baseline:** no `forwarding.chiral`, no subject, no judge, no Phase 179.
- **Expected:** Phase 179 green on these rows, each line pinned whole at
  implement time from the subject's arithmetic:
  - **L1** every subject and ring role ran, exit 0, last line `done`.
  - **F1** a `(2048 8)` hop toward link 2 heard on link 1 at `now` 1000:
    `forwarding-sent` next 2; `held` 1 on link 1, `seen` 1, every count 0.
  - **F2** after F1, the same view on link 4 at 1500: `replayed` on link 4,
    the key carrying no origin (design `:156-158`); on link 1 at 2000 and at
    3000: `replayed`, counted on link 1, the entry exactly `W` old kept; on
    link 1 at 3001: `forwarding-sent`, `held` 1.
  - **F3** two hops toward link 2 differing in one payload byte: both sent;
    hops routed `(2 7)` and `(5 7)` with one payload, onwards byte-equal and
    `next` differing: both sent.
  - **F4** on the bus subject, a hop whose arm's `link` is the bus link 2:
    `bus` 1 on link 2, `seen` 0, link 1's outbox unchanged.
  - **F5** on link 4, share 2, three distinct hops toward link 2 at 10000:
    sent, sent, `share` 1; the third again at 12001: sent, `held` 1 on link 4.
  - **F6** a hop toward link 2 heard on link 6, which no link holds: the
    walk's absent arm, `no-link` 1 on link 6, `seen` 0. On link 1: a hop toward id 9, `no-link` 1; a `(2048 8)` hop toward
    tether link 3, `pair` 1; seventeen distinct `(1024 8)` hops toward link 3,
    sixteen sent and the seventeenth `full` 1; the seventeenth again at once,
    `full` 2 and `replayed` 0, decision 6's honest re-send; `held` 16, every
    count on links 2 and 3 zero.
  - **F7** open-built views toward link 2: a key of 31 and of 33 bytes, a
    check of 7, each `width`; an open-built onward whose body does not fit its
    pair, `encode`; `seen` 0.
  - **F8** a `heard-local-destination` and a `heard-tether-destination`, each
    `forwarding-mine` with the entry byte-equal by `payload-bytes`, the cache
    unchanged.
  - **F9** after F6's sequence, sixteen distinct `(1024 8)` hops toward link 3
    heard on link 5: all sent, each inbound link its own source (`E357` SN-23).
  - **W1** on the bound subject, `(* 2 forwarding-window)` at or below
    `E391`'s `asker-bound`, both read as defs: 4000 and 4000.
  - **W2** `forwarding-share` of `node-link-plan-local` 757, of
    `node-link-plan-tether` 288, of a `beat-free` plan at heard room 256 757,
    of link 4's plan 2.
  - **H1** `forwarding-key` equal to `fnv1a` of the four pieces joined by
    `bcat`, for three views (P3).
  - **C1** census over the module source: the form
    `(module protocol/shrednet/forwarding (cat A)`; no `extern`; calls of
    `hop-view-next`, `hop-view-key`, `hop-view-check`, `hop-view-onward`,
    `enc-onward` and `hop-table-forward` present; no `dec-parcel`,
    `parcel-audience`, `enc-parcel`, `parcel-peel`, and no `(parcel `,
    `(onward-parcel ` or `(hop-view ` pattern (design position row CWE 200,
    `:266`); no call of `hop-table-route`, `hop-table-route-gated`,
    `hop-table-read` or `hop-table-join-gated` (§2 row P).
  - **R1** the ring: B's log is exactly `sent 2` then `done`, C's exactly
    `sent 1` then `done`, A's `delivered` with `fnv1a` of the payload it put,
    then `done`; no role logs a `dropped` or `stopped` line.
  - Phases 138, 139, 152, 154, 159 green with the module counted.
- **Named phase:** Phase 179, `tools/test/forwarding.sh`, judge
  `prog/gate-forwarding.chiral`, subjects under `tools/test/samples/e397/`.
- **Mutants, each run**, needles fixed at implement time and checked once by
  the front end; red sets predicted here and pinned at step 4:

  | # | edit | breaks | red set |
  |---|---|---|---|
  | M1 | `forwarding-key` over `next`, `key` and `check` alone (Shape A) | every second distinct parcel toward a link dropped | F3, F5, F6, F9, H1 |
  | M2 | `forwarding-key` omits `next` | two routes with one onward collapse | F3, H1 |
  | M3 | the sweep takes an entry exactly `W` old | a replay at `now - W` forwarded | F2 |
  | M4 | the sweep skipped | nothing expires | F2, F5 |
  | M5 | the `seen` test skipped | a replay inside `W` forwarded | F2 |
  | M6 | the key recorded before `hop-table-forward`, on every answer | a `full` hop's honest re-send dropped as replayed | F6 |
  | M7 | a full share evicts the oldest entry | a flood reopens its own replays | F5 |
  | M8 | the share read from the next link's plan | link 4's share reads 757 | F5 |
  | M9 | the share without the `+ 1` | 756 and 287, link 4's 1 | W2, F5 |
  | M10 | the share without `heard-room` | 501 and 32 | W2 |
  | M11 | the bus test skipped | a crafted bus frame forwarded | F4 |
  | M12 | the width test skipped | an off-width key hashed and forwarded | F7 |
  | M13 | an `enc-onward` refusal hashed as empty and sent on | counted `pair` by `E357`, not `encode` | F7 |
  | M14 | a refusal counted under the view's `next` | link 1's counts stay 0 | F6 |
  | M15 | `no-link` answered without the count | `no-link` stays 0 | F6 |
  | M16 | `inbound` passed as the view's `next` | links 1 and 5 share one source toward link 3 | F9 |
  | M17 | a destination arm sent to the hop helper's drop | `forwarding-mine` never answered | F8, R1 |
  | M18 | every hop answered `forwarding-mine` | nothing forwarded or dropped | F1 to F7, F9, R1 |
  | M19 | `forwarding-window` 2001 | `2W` past the ask bound; an entry 2001 old kept | W1, F2, F5 |
  | M20 | the module calls `parcel-audience` (source only) | a hop's code reads past its view | C1 |
  | M21 | the sweep leaves `held` undecremented | an expired share stays full | F2, F5 |
  | M22 | the module calls `hop-table-route` (source only) | forwarding consults a router | C1 |

  W1's pin rests on two defs and M19 is among its mutants (M19 also keeps
  F2's and F5's 2001-old entries, `W2` unmoved since 2001 divides as 2000
  does at each span); C1's on the source text, M20 and M22. A red outside a pin is a finding, never a re-pin without a reason
  written beside it.
- **Done when:** `tools/test/run-tests.sh` prints Phase 179 green with every
  mutant at its pinned red set, W1 and R1 included, Phases 138, 139, 152, 154,
  159 green, and the ledger row reads `built`.

## 5. Residue and links

- **Deliberately unbuilt:** a replay older than `W`, and the cache's hashed
  fields readable only after the hop opens its layer, so no third party aims a
  collision (`shrednet/SN31`, design decisions 11 and 12); an open-built view
  or `Heard` (`enforcement/N54`; F7 holds the widths until then); a
  destination's reading (`E391`); the stream links (`E379`, behind
  `syscall-custody/SC10`); the monotonic read (`clock/TI2`).
- **Named limits:** the key carries no origin, so two senders' parcels equal
  from this hop on are one parcel inside `W` (F2 pins it); a re-put inside
  `W` past decision 3's skew is dropped; the cache takes `now` as given, so a
  `now` below the last arrival only delays expiry, the share still bounding
  `held`; `dropped` keeps a closed link's counts, at most one entry per link
  id ever made, 65534, since no id is reused (`E357` SPEC `:474`).
- **For the session:** §2 row F couples `forwarding.chiral` to `HopTable`'s
  field list by one `case`, and that list has at least two pending changes:
  `E381`'s four fields, met here by building after `E381`, and `SN20`'s
  `summaries`, waiting on `records/author-calls.md:817`, which would edit
  this case after the element lands. A query of a link's arm and plan
  exported by `hop-table.chiral` keeps every such edit in the module that
  owns the data; it is `E357`'s change, and `E357`'s SPEC is open for its
  SN-23 re-audit now. Row K puts `E391` before W1 and row P puts `E381`
  before steps 2 to 4, orders the design's build list omitted. P4 above its
  share, or P7 within the cap, returns to the session.
- **Owed research:** the design's residue 3 (Katzenpost's and Nym's replay
  filters, a published FNV-1a-64 second-preimage cost) and a memoryless claw
  search for P7, each unpinned.
- **Follow-on:** implement after `E385`, `E354`, `E358`, `E347`, `E356`,
  `E357` (after its SN-23 re-audit, and `syscall-custody/SC10` beneath it)
  and `E381`, with W1 after `E391` and R1 after `E379`.
- **Related:** [[arcs/parts/shrednet-SN19]], [[arcs/parts/shrednet-SN7]],
  [[arcs/parts/shrednet-SN9]], [[arcs/parts/shrednet-SN12]],
  [[arcs/parts/shrednet-SN17]], [[arcs/parts/shrednet-SN18]],
  [[arcs/shrednet-arc]], [[banks/wire]], [[banks/attack-position]],
  [[bug-classes]], `E27`, `E341`, `E342`, `E347`, `E354`, `E356`, `E357`,
  `E358`, `E379`, `E381`, `E385`, `E391`, `clock/TI2`, `shrednet/SN31`,
  `enforcement/N54`, `syscall-custody/SC10`.

## 6. SPEC audit, 2026-11-22

Run by `pipeline-audit` at SPEC level against the bundle of
`tools/pack/pack.py E397 --audit spec`, at HEAD `382787fd`, text only:
builds and probes are on hold on this VM, so nothing was built or run.
Verdict: **PASS**, audited with its measurements owed (§3 step 1's P1 to P4
and P7, step 4's cost check), no blocking FLAG. Fifteen FIXes, in place.

**What held.** Every `lib/` line cited (`ord.chiral:16`,
`prelude.chiral:103`, `map.chiral:86`, `:99`, `:146`, `:163`,
`apc.chiral:126-130`) and the SPEC lines of `E341` (`:30-31`), `E347`
(`:66`, `:126`, `:133-138`, `:154`), `E354` (`:69`, `:192-208`), `E358`
(`:217`) and `E357` (`:104`, `:106`, `:176-178`, `:185-199`, §10 at
`:908-1021`, `:931-936`, `:990-999`, `:1014-1017`) read as claimed. The
inbound argument matches SN-23's form: `(inbound I64)` after `(w n) (w h)`,
the put at `(- 0 inbound)`, an absent `inbound` answering `no-link`
uncounted, so this SPEC owns that count. `ForwardingDrops ((l CryptoForm))`
is what Phase 138's census forces, as `E357` row Q found for its own sum.
Row G's arithmetic holds: 757, 288, 2, and M9's 756, 287, 1 and M10's 501,
32. The key's chaining equals `fnv1a` of the four pieces joined in order.
Phase 179 is free: `run_phase` lines end at 165 and no tracked or untracked
file under `docs/`, `records/`, `tools/`, `.planning/`, `lib/` or `prog/`
names it outside this SPEC. Every step that touches `lib/` or `prog/` carries
the build rule, and each is one commit.

**The walk.** One `case` of `hop-table` in a second module stands where a
query exported by `hop-table.chiral` would. It is sound and buildable over
`E357` as written. What breaks depends on the order: `E381` landing first
breaks nothing, step 0 reading the landed fields; this module landing first
fails its load once `E381` adds four fields, and Phase 179 reds until
another element's build edits this file. Since `E391`'s build waits on
`E381`'s (`E391` SPEC `:134-136`) and W1 waits on `E391`, the element reads
`built` after `E381` in any order, so building the module earlier buys no
rung. FIX: steps 2 to 4 now build after `E381` (§2 rows F and P, step 0).

**FIXes.**

1. Row A required `CryptoForm` first of every result sum; Phase 138 counts
   every data, so a field sum for the drop helper is covered too (row A,
   step 2).
2. Row F cited `E357` for `E381`'s fields; now `shrednet-SN18.md:308-312`,
   with `SN20`'s pending field and what breaks in each order.
3. Row K read `E391`'s SPEC as naming no def; it names `asker-bound`
   (`:237`, `:537`). W1 reads it.
4. W1 moved to its own subject, `fws-bound-subject.chiral`, so the pure
   subject builds without `asker.chiral` while W1 waits on `E391`.
5. Row L tied `E379`'s block to `SC10` by `E379` SPEC `:16-23`, which names
   the `SN14` revisit; `SC10` is cited at its roster row and at
   `records/shrednet.md:116`.
6. Row P added for `E381`'s revisit SN-24: G8, and *"Forwarding consults no
   router"*; §1's since-the-design note and the non-goals carry it.
7. C1 counts the four router calls absent; M22 is its mutant.
8. Step 0 confirms `E381` landed and `asker-bound`.
9. P7's slices were at `j` 16 to 24, tables of 256 to 4096 states that show
   no growth; now `j` 24, 32, 40, each run only while the last peak is under
   a quarter of the cap.
10. F2 passed `now` 3000 then 1500; reordered so `now` rises, the subject
    told to keep it rising.
11. F6 adds a hop heard on a link no link holds: the walk's absent arm had no
    row.
12. L1 asked every role's last line be `done` while R1 pinned B's log as
    exactly `sent 2`; R1 now pins `done` after, and a role stopped at 10 s
    prints `stopped`, which R1 refuses.
13. M1 and M2 edit `forwarding-key`, so H1 reds too; added.
14. M19 keeps a 2001-old entry, so F2 and F5 red beside W1; W2 does not move.
15. §5's session note and follow-on: the coupling's pending edits, `E381`
    before the module, `SC10` beneath `E357`.

**Prior art.** No new pin. A query of `records/findings.md` for `FNV`,
`LLL` and `knapsack` matched FD-238 alone, which defines the function and
prices no attack. A published cost of reaching a chosen FNV-1a-64 value with
little memory stays owed beside §2's list; it decides whether P7 can aim a
collision under the cap.

**For the author.** Whether `E357`'s open SN-23 re-audit should export a
query of a link's arm and plan, so `HopTable`'s field list is cased only in
`hop-table.chiral`; until then this SPEC builds after `E381` and `SN20`'s
`summaries`, once ruled, edits the walk.
