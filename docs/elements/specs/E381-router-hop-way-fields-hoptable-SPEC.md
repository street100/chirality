---
element: E381
slug: router-hop-way-fields-hoptable
title: "**The router: Hop and Way, the fields HopTable gains, the read from a .manifest, and two routers, open and gated, each answering a route or …"
design: arcs/parts/shrednet-SN18.md
status: audited
updated: 2026-11-23
---

# E381 SPEC: **The router: Hop and Way, the fields HopTable gains, the read from a .manifest, and two routers, open and gated, each answering a route or …

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/shrednet-SN18.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

> **Text-level, 2026-11-22.** Written while builds and probes are on hold on
> this VM: no compiler run, no `contain.sh`. Every probe and cost below is a
> measure-first step for the implement run, and no row here is measured. The
> design was read at `96fb855b` after its re-audit (§9), and after SN-30 (§10) at its re-audit (§11); `E357`'s SPEC carries
> `hop-table-link` and the parameters `r v k g` by its revisit SN-27 (§11) and
> reads `audited` after its re-audit (§12, `:6`), its seven-parameter form unmeasured
> (Q16 owed); `shrednet/SN7` decisions 30 and 31 (`docs/arcs/parts/shrednet-SN7.md:957-958`). ⚑ §11 carries `E405`'s router side (SN-49). ⚑ §13 carries design §17 (SN-55): a joined party never served from `peers-heard` or skipped by a summary, and the hear's three tests. ⚑ §15 carries design §19 (SN-62): the record of a way whose give failed `mark-check`. ⚑ §17 carries design §21 (SN-75): the hear's dialed test reads `E357`'s `hop-table-dialed`. ⚑ §19 carries design §23 (SN-80): a bus record keyed by the answering view, read at the asker.

## 1. Deliverable

- **After this runs:** `lib/protocol/shrednet/hop-table.chiral` holds `Hop`,
  `Way`, the route part's constant, `HopTable`'s fields `held`,
  `peers-heard`, `joined` and `joined-gated`, and since §11 `summaries` and `own-summary`, and the defs that read and fill
  them: `hop-table-route`, `hop-table-route-gated` and `hop-table-route-party` (⚑ §9) answer
  `HopTableRouted`, a `(Maybe (Route (Hop r)))` with the ways after the one
  that served and the table handed back; `hop-table-read` puts declared open
  routes (rows the program builds; no manifest spells one until `E163` admits a `Bytes` literal, §2 row K) into `joined` or refuses the whole read naming the
  first refused row, a second row for a party already joined among them; `hop-table-join-gated`, `hop-table-hear-peer` and
  `hop-table-hold` fill the other three; `hop-table-held` reads one held
  entry for `E391`'s holder; `hop-route-links` and `hop-route-pair` map a route
  to `connection-open`'s link ids and to its narrowest pair; `hop-table-hear-summary`, `hop-table-publish-summary`, `hop-table-own-summary` and the `w-peer` skip are `E405`'s router side (⚑ §11); ⚑ §15: `failed-links`, `hop-table-fail` and `hop-route-failed`, the record of a failed give, read by all three routers; ⚑ §19: on a bus keyed by the answering view and read at the asker through `hop-table-view-failed`. Phase 180
  (`tools/test/router.sh`, native judge `prog/gate-router.chiral`) reads its
  rows green and each run mutant at its pinned red set.
- **Chosen shape:** R1, F1, G1, and P-b by the author's ruling (design §5,
  `docs/arcs/parts/shrednet-SN18.md:285-287`; `records/author-calls.md:814`,
  ruled (b)). The face is the design's sketch and prose (`:298-362`) as the
  re-audit left it (§9, `:664-749`) and SN-30 (§10, `:751-826`), SN-32 (§12), SN-42 (§13) and SN-55 (§17) amended it: `w-peer` names a `(Party k)`, the hold
  keys by `MarkDigest v` and holds the mark and its bytes, and `HopTable`
  binds `r`, `v`, `k`, `g` after `l p B`. The decisions are the design's
  table (`:368-382`).
- **Non-goals:** the holdings summary's own module, its build, codec and
  judgement (`E405`, `lib/protocol/shrednet/holdings-summary.chiral`), which
  this element imports; a summary's freshness past `E405` decision 15 (`SN21`);
  ⚑ *said until 2026-11-22: `SN20`'s router change left out, pending on
  `records/author-calls.md:817`* (§11); the grant's issue and the endpoint's check (`shrednet/SN25`,
  `SN27`); the introduction and the splice (`shrednet/SN22`); `w-near`
  (unbuilt, design `:307`); the manifest's literal-only check and the `Bytes` literal a declared party needs
  (`E163`); the program that opens a deployment's tethers from its rows
  (`shrednet/SN29`); forwarding (`E397`, which calls no router); the asker and
  the holder (`E391`). No `lib/typing/` change, no compiler generation.

## 2. What the code forces

Read 2026-11-22 at `96fb855b`, the working tree, by reading only. No probe
ran (§3 step 1 owes P1 to P7).

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| A. `HopTable`, `E357` SPEC `:191`; `docs/arcs/parts/shrednet-SN7.md:331`, decision 31 (`:958`), working tree | the table binds `r v k g` after `l p B` before `E381` builds, so this element adds fields and no parameters (design §9 residue 1, `:738-745`) | the SPEC at `:191` declares the seven in that order (SN-27, §11), every sum carrying the table takes `r v k g` after `B` (`:192`), and the SPEC reads `audited` (`:6`); the seven-parameter form is unmeasured, its Q16 owed (`:110`) | **constrains:** step 0 stops unless the landed `HopTable` binds all seven in that order. Every sum this element adds that carries the table takes the seven |
| B. a field added to the table, decision 30 (`docs/arcs/parts/shrednet-SN7.md:957`) | the four fields join `E357`'s data in the same module (SN7 `:409`) | a case binds every field: dropping a binder is `load: field binder usage mismatch` (E357 SPEC Q4b, `:84`), and decision 30 states a field added to the table breaks each case of it. ⚑ §11: six fields, so six binders where this row says four, `own-summary` empty as `none`. ⚑ §15: seven, `failed-links` empty as `mtip`. `E357`'s three modules case `hop-table` (`sock-link.chiral` and `pool-bus.chiral` too, decision 30), and its subjects and fixtures under `tools/test/samples/e357/` build it with the constructor | **constrains:** step 1 adds the four binders to every `hop-table` pattern and constructor in `hop-table.chiral`, `sock-link.chiral`, `pool-bus.chiral` and `E357`'s samples, each passed through untouched, and an empty table's four fields are `mtip`. Phase 159 runs green after it, its mutant needles re-checked to occur once. The site count is measured at step 0. `E357`'s C3 census (`:1094-1097`) admits the token `hop-table` in those three files alone, so every def here lives in `hop-table.chiral` and `E391`'s holder reads through `hop-table-held`; the samples sit outside C3's `lib/protocol/shrednet/` |
| C. reading a link, decision 30; `hop-table-link`, SN7 `:957`, the forward's walk `:354`; E357 SPEC `:198`, §11 | the router checks a link's presence and arm (`:321-326`) | `hop-table-link` answers `hop-table-link-stream`, `-tether`, `-bus` with the plan, or `hop-table-link-none`, the table handed back; it walks `links` as the forward does | agrees: every presence-and-arm check here is one `hop-table-link` call, `hop-peer` against the stream arm, `hop-tether` the tether arm, `hop-bus` the bus arm. No def here walks `links` |
| D. the maps, `lib/prelude/map.chiral:19-21`, `m-lookup` `:86`, `m-insert` `:99`, `m-insert-new` `:113`, `m-fold` `:163` | four `E27` maps keyed under `E385`'s `mark-digest-cmp` | `Map K V` with `mtip`; the comparator is `(-> K K Ord)`; `mark-digest-cmp` is `(-> (0 l CryptoForm) (MarkDigest l) (MarkDigest l) Ord)` (E385 SPEC `:658`); no size reader; `m-insert` is last write wins (`:97`) | **constrains:** each map takes `(mark-digest-cmp v)` or `(mark-digest-cmp k)`, applied at the def's erased binder (P2); `peers-heard`'s live count is an `m-fold`; the hold tests with `m-lookup` before it inserts |
| E. the mark face, E385 SPEC `:189-191`, `:196-201`, `:221-233` | `mark-of` makes the held mark; the party maps key by the digest of `party-mark` | `mark-of : (-> Bytes (Mark mark-crypto-form))`, `party-of` at `party-crypto-form`; `mark-digest-get`, `mark-size`, `party-mark` generic in `l` | **constrains:** `hop-table-hold` is typed at `v` = `mark-crypto-form` and generic in the other six (P3); a table at another `v` cannot be handed to it (fixture X2). The router, the read and the inserts stay generic in `v` and `k` |
| F. the same-bytes test in the hold, design `:348` | bytes whose digest is held under other bytes are refused; the same bytes leave the table as it is | the mark module's `mark-bytes-same-from` is internal (E385 SPEC `:68`); `lib/prelude/string.chiral:76-89` holds `su-cmp-bytes`, a total byte order in a `(cat A)` module; `lib/evidence/ddc.chiral:54`'s `bytes=?` sits under `evidence/`. `E385` reads `su-cmp-bytes` as the string module's private helper and carries its own loop (E385 SPEC `:635-636`); the loader charges every top-level `def` as an export (`lib/module/loader.chiral:201-215`), so the privacy is the `su-` prefix's convention and the call loads | **constrains:** the hold compares by `su-cmp-bytes a b 0` answering `eq`, and `hop-table.chiral` imports `prelude/string`, a cross-module call on a helper `E385` declined to take, named here. No new helper |
| G. the per-way answer over the linear table, decision 1; E357 row O (`:104`) | one result data, `HopTableRouted` | a value computed from a linear field binder cannot pass an ω seat, and every walk threads a result sum (row O) | **constrains:** each way is one call of `hop-table-way` (open), `hop-table-way-any` (the route by party, §9) or `hop-table-way-gated`, each answering `HopTableRouted` with `rest` `nil`; the fold over the ways sets `rest`. No second per-way sum |
| H. dropping closed links from `peers-heard`, design `:350-355` | entries whose link is absent are dropped before the room is checked | `m-fold`'s step is an unrestricted `(-> B K V B)` (`map.chiral:163-164`), so it cannot thread the table through `hop-table-link` | **constrains:** the entries are first listed by `m-fold` into a `(List (Pair (MarkDigest k) I64))`, a pure value, then a recursion over that list threads the table through `hop-table-link`, deleting each entry answering `hop-table-link-none` by `m-delete`, the map an accumulator argument (Q6, `:86`) |
| I. a route with `hop-held` not first | `hop-route-links` and `hop-route-pair` answer `none` for a route whose first hop is `hop-held` (`:340-347`, `:356-359`) | the read and the join refuse `hop-held` anywhere, and `w-held` makes a one-step route; `route-of` is open to importers until `enforcement/N54` (`lib/prelude/route.chiral:11-12`), so a later `hop-held` is buildable, and it maps to no link id and no pair | **constrains:** both answer `none` for `hop-held` at any position |
| J. the shared refusals, decision 7 (`:374`) | the read and `hop-table-join-gated` refuse a held hop, a bus hop that is not last, and more than `h - 1` onward steps at the route's pair | one condition set at two call sites | **constrains:** one pure check, `hop-route-check`, answers `(Maybe (HopRouteRefused r))`, and both call it; mutant M6 reddens both rows through it, M11 the join's call alone |
| K. the manifest, decision 9, decision 10 (`:376-377`); `MAP.md:40-43`; `lib/surface/syntax.chiral:34` | a manifest declares `(List (Way r k))` and `(List (Pair (Party k) (Route (Hop r))))` (`:360-362`) | `MAP.md:40-43` holds every `def` body of a manifest to constructor applications and literals, no computation. The literals are `t-lit-i` and `t-lit-s` alone (`syntax.chiral:34`), so no `Bytes` value has a literal spelling. A `Party` holds a `Mark` whose `MarkDigest` holds `Bytes` (E385 SPEC `:195-201`), and the one maker tying the digest to a key is `party-of`, a call that hashes (`:223-224`). So the second list and every `w-peer` way have no manifest spelling: a `party-of` call breaks the rule, and a `party` over an open-built `mark` needs a `Bytes` literal and writes a digest no key is checked against. The loader does not check the kind today (`E163`, `design`), so a call would load now and be refused once `E163` builds; `hop-table-read` validates whatever produced its rows (decision 10) | **refuses the joined half of `:360-362`:** the sample manifest declares only `hrs-ways`, every body a constructor application or literal, no `w-peer`; the subject builds the joined rows and the `w-peer` ways by `party-of` and hands the rows to `hop-table-read`. Returned to the session in §5 item 2 as a revisit of the design's manifest clause, with `E163`; settled by SN-30 as this row reads (design `:360-362`, decision 10), the `Bytes` literal a dependency of `E163` for declaring joined routes later |
| L. resolving a manifest from a subject, `tools/test/judge.sh:45-48`, `:51-54`; `tools/test/user-refusal.sh:14-15`, `:42` | none | `judge_build` builds from `judge_blob`, which resolves under `${JB_LIB:-lib}:prog:tools/test/census` (`:47`), and a manifest must sit under a root; `user-refusal.sh` resolves its fixtures under `tools/test/samples/e219:lib:prog` | **constrains:** the manifest is `tools/test/samples/e381/e381fx/deploy.manifest`, key `e381fx/deploy`, and the front end resolves the subject under `tools/test/samples/e381:lib:prog:tools/test/census`, as `user-refusal.sh` does, by `JB_LIB` set to the samples root then the base or mutant `lib/` |
| M. totality, decision 14 (`:381`), G11 (`:479`); `lib/typing/totality-check.chiral:15-20`, `:152-156` | the module compiles under a `(total)` profile in the gate | `tot-gate` scans the whole composite; a `(total)` profile over any `fnv1a` importer is refused at `fnv1a-go` (`docs/arcs/parts/shrednet-SN16.md:134`, probe F1t; E385 SPEC `:506-508`), and `hop-table.chiral` imports `mark`, which imports `prelude/fnv1a`. Decision 14 also has the defs recurse on a route: a walk by `route-next` recurses on the onward that `route-next` rebuilds (`lib/prelude/route.chiral:30-34`), no case-bound field of the parameter, and whether `E11`'s classifier reads that as decreasing is unmeasured (P8) | **refuses G11's totality half:** no blob holding this module passes `(total)`. The router's shape is untouched, so the SPEC stays `draft`; G11 keeps its census half, totality is a named limit homed at `checker-core/CK22` (as `E350` homed a router's totality, E350 SPEC `:335`), and decision 14's gate clause is returned to the session as a revisit of the design with this run as trigger (§5); settled by SN-30 (design decision 14): G11 the census, P8 the measure of a `route-next` walk, `CK22` otherwise |
| N. the grant, design §6 (`:446-449`); `docs/arcs/shrednet-arc.md:193` | `SN25`'s `Grant` and its equality, built before this element | `SN25`'s design is audited and minted `E401` (`docs/arcs/parts/shrednet-SN25.md:8`; roster row `specced`), its SPEC `audited` (`docs/elements/specs/E401-unsigned-grant-sixteen-bearer-bytes-SPEC.md:6`); no `Grant` exists, and `joined-gated`'s type names it. The design settles `(Grant g)` unrestricted, `grant-crypto-form`, and `grant-same`, `(-> (0 g CryptoForm) (Grant g) (Grant g) Bool)`, in `lib/protocol/shrednet/grant.chiral`, which imports `crypto/poly1305` for `tag-eq` (`shrednet-SN25.md:122-128`, decision 3 `:199`); Phase 181 is its line (E401 SPEC `:79`) | **constrains:** step 0 stops unless `E401`'s `Grant`, `grant-crypto-form` and `grant-same` have landed; the equality's spelling is taken there, `(grant-same g x y)`. Every def here stays generic in `g`. `hop-table.chiral` imports `protocol/shrednet/grant`, so every composite holding the table, `E357`'s subjects among them, holds `crypto/poly1305` (E401 SPEC §2); Phase 159 at step 1 reads it |
| O. the route part's constant, decision 12; E341 SPEC `:147-149` | the module owns one constant for the route part | a constant is the four-item `(def <part>-crypto-form CryptoForm insecure)`, `<part>` as `SN41` spells the type (`docs/arcs/parts/shrednet-SN41.md:232`: `Hop`) | **constrains:** `(def hop-crypto-form CryptoForm insecure)`, the module's second `insecure` beside `node-link-crypto-form` |
| P. names, `E342` (`docs/elements/specs/E342-shrednet-name-check-every-name-SPEC.md:18-25`, reserved lists `:148-162`) | the design's names free (decision 13, `:380`) | `git grep -lw` over `.chiral`, `.prog`, `.port`, `.sh`, `.manifest`: `Hop`, `Way`, the four `hop-` and four `w-` arms, `peers-heard`, `joined-gated`, `hop-crypto-form`, `HopTableRouted`, `hop-table-routed`, `hop-table-route`, `hop-table-route-gated`, `hop-table-read`, `hop-table-hold`, `hop-table-hear-peer`, `hop-table-join-gated`, `hop-route-links`, `hop-route-pair`, and this SPEC's `hop-table-held`, `HopTableHeldR`, `hop-table-held-hit`, `hop-table-held-none`, `HopTableReadR`, `hop-table-read-ok`, `hop-table-read-refused`, `hop-table-read-twice` (SN-30, grepped free at `a72bdcc3`), `HopTableJoinR`, `hop-table-joined`, `hop-table-join-refused`, `HopTableHearR`, `hop-table-heard`, `hop-table-hear-full`, `hop-table-hear-refused` and `hop-table-summary-unread` (§13, grepped free at `31f2739b`), §11's names (grepped free at `bb034094`), §15's names (grepped free at `a5c4f36c`), `HopTableHoldR`, `hop-table-hold-ok`, `hop-table-hold-refused`, `HopRouteRefused`, `hop-route-held`, `hop-route-bus`, `hop-route-long`, `hop-route-check`, `hop-table-way`, `hop-table-way-gated`, `peers-heard-room`, `router.sh`, `gate-router`, `e381fx`, prefixes `hrs-` and `grr-`: no site (re-grepped at the audit; `grt-` is `E350`'s judge prefix, 146 sites in `prog/gate-route.chiral`). `held` and `joined` occur as words and as other data's fields (`lib/typing/kernel.chiral:442`); a field is no top-level site. No component is reserved and no whole name a reserved bare word | agrees. Re-grepped at step 0 |
| Q. `E391`'s holder, its SPEC `:72`, `:137`, `:322` | the design names no read of `held` from outside the module | no module outside the element cases `hop-table` (decision 30), and `E391`'s holder needs the held mark and bytes at a digest; its SPEC writes the lookup as `hold-lookup` for this SPEC to name | **constrains:** `hop-table-held`, generic in the seven, a `(MarkDigest v)` and the table, answers `HopTableHeldR`, decision 30's form for one query. `w-held` serves through it, so the hold has one lookup site. The one def this SPEC adds beyond the design's list; named for the audit in §5 |
| R. `E341`'s census (Phase 138; E357 row Q, `:106`) | every data `CryptoForm`-first | every data under `lib/protocol/shrednet/` takes `CryptoForm` first; a constant spelled `insecure` outside the directory is a site | **constrains:** `Hop ((r CryptoForm))`, `Way ((r CryptoForm) (k CryptoForm))`, `HopRouteRefused ((r CryptoForm))`, and every sum carrying the table `((l CryptoForm) (p CryptoForm) (B (type 0)) (r CryptoForm) (v CryptoForm) (k CryptoForm) (g CryptoForm))`; subjects name `hop-crypto-form`, `mark-crypto-form`, `party-crypto-form` and `SN25`'s constant, never `insecure` |
| S. the phase number | none | `run_phase` lines reach 165 (`tools/test/run-tests.sh:440-441`); `Phase 150` to `Phase 179` are each claimed under `docs/`, `records/`, `tools/`, `.planning/`, `lib/`, `prog/` (`E397` 179, `E391` 178); SPECs claim 181 to 187 (`E401` 181, `E390` 182, `E387` 183, `E388` 184, `E389` 185, `E403` 186, `E402` 187; E401 SPEC `:79`), and `Phase 180` occurs only as this element's, in its design, this SPEC, `SN21`, `E402`, `E403` and `records/shrednet.md` | **constrains:** Phase 180, re-grepped at step 0 |
| T. the build order, design §6 (`:446-452`) | after `E350`, `E357`, `E385`, `SN25`, `E341`, `E27`, and `E405` since design §15 (⚑ §11) | `E350` built (Phase 147, `tools/test/run-tests.sh:437`); `E27` built; `E341`, `E342`, `E357`, `E385` SPECs `draft` or audited and unbuilt; `E401` SPEC `audited` and unbuilt | **constrains:** `E341`, `E342`; `E385` with its revisit's `mark-digest-cmp`; `E357` with `hop-table-link` and the seven parameters; `E401`, Phase 181; `E405` with its face's second index (§11); then this element. `E391` and `E397` build after it (E391 SPEC `:72`; E397 SPEC row P, `:82`) |

- **Constraints carried into §3:** the seven parameters landed first; six (⚑ §11; seven by §15)
  binders through every `hop-table` case and constructor of `E357`'s modules
  and samples, empty fields `mtip`; `hop-table-link` for every link check;
  `mark-digest-cmp` applied at the erased binder; `hop-table-hold` at
  `mark-crypto-form`; `su-cmp-bytes` for the same-bytes test; the per-way
  helpers answering `HopTableRouted`; entries listed then threaded for the
  drop; `none` for `hop-held` anywhere in the two maps; one `hop-route-check`;
  a literal-only manifest of ways, the joined rows built in the subject; the samples root on the resolve
  path; G11 to its census half; `E401` landed first; `hop-crypto-form`;
  `hrs-` and `grr-`; `hop-table-held`; Phase 180; the order of row T.
- **Refusals:** row M refuses G11's totality half, a gate clause of decision
  14, and row K the manifest's joined rows (`:360-362`); each leaves the chosen shape whole. Named for a revisit of
  `docs/arcs/parts/shrednet-SN18.md` decision 14 and its manifest clause in §5.

**Prior art.** The design's pins stand: `FD-53` for per-hop state
(`records/findings.md:1323`), `FD-46` for the gate at formation (`:852`),
`FD-241` for a lookup by the hash (`:6831`, `:6842`), `FD-238` for the
meet in the middle on FNV-1a-64 (`:6762`). IPv6's path MTU, which the design
called unpinned, is now `FD-240` (`:6802`), pinning RFC 8200 and RFC 8201:
the source sizes to the least link MTU, and RFC 8201 corrects it over rounds
where this asker states the pair once from its own table (`:6822`). This
stage's forks were a read of the table from outside the module and one check
at two call sites. The first follows the tree's own `hop-table-link`
(decision 30) and `E358`'s `hop-view-next`; the second has no published
precedent sought. Queries of `records/findings.md` for `reticulum`, `first
writer`, `blockstore`, `threaded state` and `state monad` matched nothing, so
Reticulum's path table and a content-addressed store's put at a held key
stay owed (design residue 7, §9).

## 3. Change plan (ordered, commit-sized)

### Step 0: the base check (writes nothing)

- **Change:** at the build's HEAD confirm, each by a named anchor:
  `lib/protocol/shrednet/hop-table.chiral` with `HopTable` binding
  `(l CryptoForm) (p CryptoForm) (B (type 0)) (r CryptoForm) (v CryptoForm) (k CryptoForm) (g CryptoForm)`
  and `hop-table-link` with its four arms, ⚑ §17: `hop-table-dialed` with `HopTableDialedR`'s one arm and `StreamOrigin`'s three (E357 SPEC `:186`, `:198`, §17), `sock-link.chiral`, `pool-bus.chiral`,
  `run_phase 159`; `lib/protocol/shrednet/mark.chiral` with `mark-of`,
  `party-of`, `party-mark`, `mark-digest-get`, `mark-size`,
  `mark-digest-cmp`, `mark-crypto-form`, `party-crypto-form`, and
  `run_phase 174`; `lib/protocol/shrednet/grant.chiral` (`E401`) with `Grant`, `grant-crypto-form` and
  `grant-same`, and `run_phase 181`; `lib/protocol/shrednet/holdings-summary.chiral` (`E405`) with §11's face and its phase line; `run_phase 138`, `139`, `147`; `lib/prelude/map.chiral`,
  `lib/prelude/route.chiral`, `lib/prelude/string.chiral`'s `su-cmp-bytes`.
  Confirm `E401`'s landed spelling, `(grant-same g x y)`, for step 2. Count every
  `hop-table` pattern and constructor in `E357`'s three modules and under
  `tools/test/samples/e357/`, and every mutant needle in
  `tools/test/hop-table.sh` that contains one: that is step 1's size. Re-grep
  row P's names, `Phase 180`, `run_phase 180`, `hrs-`, `grr-`; confirm
  `tools/test/samples/e381/`, `prog/gate-router.chiral` and
  `tools/test/router.sh` absent. Any miss stops the run and returns to the
  session.
- **Size:** none.

### Step 1: the probes, then the types, the fields and the ripple (one commit)

- **Probes first, measure-first, none run today,** each under
  `tools/contain/contain.sh` at the 3072 MB cap over a scratch overlay, source
  outside the tree, each result recorded in this SPEC beside its row before
  any edit lands:
  - **P1** `HopTable` with the four fields at the seven parameters loads, the module importing `mark` and `grant` in one composite (E401's P1 `mark` half, E401 SPEC §5), and
    a table at `Unit` with four `mtip` runs.
  - **P2** `(m-lookup (MarkDigest v) V (mark-digest-cmp v) d m)` inside a def
    generic in `(0 v CryptoForm)` loads.
  - **P3** `hop-table-hold` typed at `mark-crypto-form` beside generic
    `l p B r k g` loads; X2's call at `party-crypto-form` is refused
    `load: type mismatch`.
  - **P4** the fold of row G, the per-way helper answering `HopTableRouted`
    with `rest` `nil`, the fold rebuilding it with `rest`, loads.
  - **P5** row H's drop, the list by `m-fold` then the recursion threading
    the table through `hop-table-link`, loads.
  - **P6** `e381fx/deploy.manifest`, `hrs-ways` alone, every body a constructor
    application or literal (row K), resolves under row L's rootspec and loads.
  - **P7** X1, `(w-peer (mark-of …))`, is refused `load: type mismatch`. **P8** a scratch root importing `prelude/prelude` and `prelude/route` alone under `(total)`, holding `hop-route-links`' walk by `route-next`: proven or refused, recorded beside row M; a refusal puts the walk under `CK22`'s limit (design decision 14) and stops nothing.
  A refusal in P1 to P6 stops the run: it is new information against the
  design, a `revisit` with this SPEC as trigger.
- **Target:** `lib/protocol/shrednet/hop-table.chiral`, then
  `sock-link.chiral`, `pool-bus.chiral` and `tools/test/samples/e357/`.
- **Change:** the header gains decisions 1 to 15 of `SN18` and the six fields (⚑ §11; seven and design §19's record by §15);
  imports gain `prelude/map` and `prelude/string` and `protocol/shrednet/grant` (`E401`) and `protocol/shrednet/holdings-summary` (`E405`).
  - `(def hop-crypto-form CryptoForm insecure)`.
  - `(data Hop ((r CryptoForm)) (hop-held) (hop-bus (link I64)) (hop-peer (link I64)) (hop-tether (link I64)))`.
  - `(data Way ((r CryptoForm) (k CryptoForm)) (w-held) (w-bus (link I64)) (w-peer (party (Party k))) (w-tether (link I64)))`.
  - `HopTable` gains, after `next-source` and before `(1 buses B)`, as
    unrestricted fields: `(held (Map (MarkDigest v) (Pair (Mark v) Bytes)))`,
    `(peers-heard (Map (MarkDigest k) I64))`,
    `(joined (Map (MarkDigest k) (Route (Hop r))))`,
    `(joined-gated (Map (MarkDigest k) (List (Pair (Grant g) (Route (Hop r))))))`, then (⚑ §11) `(summaries (Map (MarkDigest k) (HoldingsSummary v k)))`, `(own-summary (Maybe (Mark v)))`, then (⚑ §15) `(failed-links (Map I64 (HopFailed v)))`.
  - Every `hop-table` pattern in the three modules binds the six and every
    constructor passes them through; every table the samples build takes five
    `mtip` and `none`. No behavior of `E357`'s changes. ⚑ §15: seven binders, and `failed-links` a sixth `mtip`.
- **Check:** Phase 159 run by hand green with every mutant at its pin;
  Phases 138 and 139 green with the new data and names counted.
- **Size:** M, about 25 lines in `hop-table.chiral` plus four binders per
  site counted at step 0. A leaf; no generation.

### Step 2: the router, the read and the inserts (one commit)

- **Target:** `lib/protocol/shrednet/hop-table.chiral`.
- **Change:** every def `->`, generic in `(0 l CryptoForm) (0 p CryptoForm) (0 B (type 0)) (0 r CryptoForm) (0 v CryptoForm) (0 k CryptoForm) (0 g CryptoForm)` unless named, the table `(1 t (HopTable l p B r v k g))`:
  - Result sums, each carrying the table on every arm:
    `HopTableRouted` (`hop-table-routed (answer (Maybe (Route (Hop r)))) (rest (List (Way r k))) (1 t …)`);
    `HopTableHeldR` (`hop-table-held-hit (mark (Mark v)) (bytes Bytes) (1 t …)`, `hop-table-held-none (1 t …)`);
    `HopTableReadR` (`hop-table-read-ok (1 t …)`, `hop-table-read-refused (row I64) (why (HopRouteRefused r)) (1 t …)`, `hop-table-read-twice (row I64) (1 t …)`, `row` counted from 0);
    `HopTableJoinR` (`hop-table-joined (1 t …)`, `hop-table-join-refused (why (HopRouteRefused r)) (1 t …)`);
    `HopTableHearR` (`hop-table-heard (1 t …)`, `hop-table-hear-full (1 t …)`, `hop-table-hear-refused (1 t …)` ⚑ §13);
    `HopTableHoldR` (`hop-table-hold-ok (mark (Mark v)) (1 t …)`, `hop-table-hold-refused (mark (Mark v)) (1 t …)`); ⚑ §15: `HopTableFailR` (`hop-table-fail-recorded (1 t …)`, `hop-table-fail-none (1 t …)`, `hop-table-fail-full (1 t …)`); ⚑ §19: `HopTableViewFailedR` (`hop-table-view-failed-read (failed Bool) (1 t …)`).
    `(data HopRouteRefused ((r CryptoForm)) (hop-route-held) (hop-route-bus (at I64)) (hop-route-long (steps I64)))`. ⚑ §15: `(data HopFailed ((v CryptoForm)) (hop-failed-all) (hop-failed-marks (marks (Map (MarkDigest v) Unit))))`; ⚑ §19: a third arm, `(hop-failed-views (views (Map I64 Unit)))`.
  - `(def peers-heard-room I64 256)`, `NodeLinkPlan`'s `heard-room` the
    precedent (E357 SPEC `:185`; design `:349-350`). ⚑ §15: `(def hop-fail-room I64 256)`, the same value (design §19 item 4).
  - `hop-route-pair`, `(0 r CryptoForm) (Route (Hop r))` to `(Maybe (Pair I64 I64))`:
    by `route-next`, `hop-bus` and `hop-peer` `(2048 8)`, `hop-tether`
    `(1024 8)`, the pair of least payload length; `none` on any `hop-held`
    (row I). The literals are `E357`'s arm pairs (E357 SPEC `:186`), and G15
    holds them to `connection-open`'s fit test.
  - `hop-route-links`, `(0 r CryptoForm) (Route (Hop r))` to `(Maybe (Route I64))`:
    by `route-next` and `route-of`, each hop's `link` in order; `none` on any
    `hop-held`.
  - `hop-route-check`, `(0 r CryptoForm) (Route (Hop r))` to
    `(Maybe (HopRouteRefused r))`: in order `hop-route-held` for any
    `hop-held`; `hop-route-bus` with the position of a `hop-bus` that is not
    last; `hop-route-long` when the hop count less one exceeds `h - 1` at the
    pair `hop-route-pair` answers; else `none`. A route mixing pairs passes.
  - `hop-table-held`, a `(MarkDigest v)` and the table: `m-lookup` of `held`
    under `(mark-digest-cmp v)`.
  - `hop-table-way-any` (⚑ §9), one `(Way r k)` and the table, no request,
    answering `HopTableRouted` with `rest` `nil`: `w-held` `none`; `w-bus b`
    and `w-tether t`, one `hop-table-link` call, served as a one-step route on
    the bus or tether arm; `w-peer m`, the digest of `party-mark k m`:
    a hit in `joined` answers its route when `hop-table-link` of its first hop's link answers that
    hop's arm, and `none` when it does not, `peers-heard` unread (⚑ §13); on a miss in `joined`, `(route-of (hop-peer L) nil)` when `peers-heard` maps the
    digest to `L` and `hop-table-link L` answers the stream arm, else `none`
    (decision 4). It reads no `joined-gated`. ⚑ §15: every route it would answer is first tested by `hop-route-failed` with `none` for the mark, a recorded one answering `none`; a joined party's recorded route so answers `none` with `peers-heard` unread. ⚑ *Said until 2026-11-22: a joined party whose first link was absent fell through to `peers-heard` (design §17, FD-247 item 4(b))* `hop-table-way`, a `(Mark v)`,
    one way and the table: `w-held`, `hop-table-held` of `mark-digest-get`, served as
    `(route-of hop-held nil)` when the hit's `mark-size` equals the request's; `w-peer m`, when `joined` holds no entry at the digest of `party-mark k m` (⚑ §13), first reads `summaries` at that digest, a summary that does not claim the request's digest answering `none` (⚑ §11, design decision 8); every other way, `w-peer` for a joined party, and `w-peer` with no summary or a claiming one, `hop-table-way-any`. ⚑ §15: a `some` route `hop-table-way-any` answers is then tested by `hop-route-failed` with `mark-digest-get v` of the request, a recorded one answering `none` with `rest` `nil`. ⚑ *Said until 2026-11-22: the summary check ran ahead of a joined route (design §17, FD-247 item 4(f))*
  - `hop-table-way-gated`, the same with a `(Grant g)`: `w-held` as above;
    `w-peer m`, the first pair in `joined-gated` at the digest whose grant is
    equal by `SN25`'s equality, `(grant-same g x y)`, and whose first hop's link answers its arm,
    else `none`, with no heard fallback and no `joined`; `w-bus` and
    `w-tether` `none` (decision 5). ⚑ §15: the pair's route tested by `hop-route-failed` with the request's digest, a recorded one answering `none`.
  - `hop-table-route`, a `(Mark v)`, the table, a `(List (Way r k))`: the
    ways in order through `hop-table-way`; the first `some` answers with
    `rest` the ways after it; none serving answers `none` with `rest` `nil`.
    `hop-table-route-gated` the same with the grant through
    `hop-table-way-gated`. `hop-table-route-party` (⚑ §9) the same with a `(Party k)` P in place of the mark: `w-held` skipped; `w-peer m` skipped unless `mark-digest-same` (E385 SPEC `:247`) holds of the digests of `party-mark k m` and `party-mark k P`; every other way, and a matching `w-peer`, through `hop-table-way-any`.
  - `hop-table-read`, a `(List (Pair (Party k) (Route (Hop r))))` and the
    table: the rows in order into an accumulator that starts as `joined`; each
    row's `hop-route-check` first, a refusal answering `hop-table-read-refused` with its row;
    then `m-insert-new` (`map.chiral:113`) at the digest of its party's mark, `none` answering
    `hop-table-read-twice` with its row (design decision 15); either refusal leaves the table unchanged;
    else the accumulator becomes `joined`, answering `hop-table-read-ok`.
  - `hop-table-join-gated`, a `(Grant g)`, a `(Party k)`, a `(Route (Hop r))`
    and the table: `hop-route-check` first, a refusal answering
    `hop-table-join-refused` with the table unchanged; else the pair consed
    onto the list at the party's digest, `nil` when absent.
  - `hop-table-hear-peer`, a `(Party k)`, a link id `L` and the table: row H's
    drop, which every arm below keeps; then (⚑ §13, design §17) **dialed only**: `hop-table-dialed L` answering `hop-table-dialed-read` with `true`, the table taken from that arm (E357 SPEC `:198`, §17), else `hop-table-hear-refused`; ⚑ §17, *said until 2026-11-22: `L` within 1 to 65534 and `hop-table-link L` answering the stream arm*; **the first live entry stands**: `m-lookup` of the party's digest answering `L` leaves the table as it is, answering `hop-table-heard`, and answering another id answers `hop-table-hear-refused`, the entry unchanged; **one party per link**: an `m-fold` finding any entry whose id is `L`, held for another party, answers `hop-table-hear-refused`; after the drop every entry is live, so each test reads live entries alone. ⚑ *Said until 2026-11-22: "an entry already at the digest replaced", any link id admitted (design §17, FD-247 item 4(d))* Else
    `hop-table-hear-full` when the live count is at `peers-heard-room`; else
    inserted (G9, G13). Neither refusal inserts anything.
  - `hop-table-hold`, generic in `l p B r k g` at `v` = `mark-crypto-form`,
    a `Bytes` and the table: the mark by `mark-of`; `hop-table-held` of its
    digest; a hit whose bytes compare `eq` by `su-cmp-bytes` answers
    `hop-table-hold-ok` with the table unchanged; a hit with other bytes
    `hop-table-hold-refused`, unchanged; a miss inserts the mark and the bytes
    and answers `hop-table-hold-ok`. ⚑ §11: `hop-table-hear-summary`, `hop-table-publish-summary` and `hop-table-own-summary`, with their sums. ⚑ §15: `hop-route-failed` and `hop-table-fail`, as §15 writes them; ⚑ §19: `hop-table-fail` with the view, and `hop-table-view-failed`.
- **Check:** a scratch root importing the module runs one call of each def
  at `Unit` and prints its arm; Phases 138, 139 and 159 green.
- **Size:** L, about 440 lines with §11's and §13's. A leaf; no generation. ⚑ §15: about 510.

### Step 3: the subject, the manifest and the fixtures (one commit)

- **Target:** `tools/test/samples/e381/`, new: `hrs-subject.chiral`,
  `e381fx/deploy.manifest`, and load fixtures with accept twins `x1-way-mark`
  and `x2-hold-kind` (each `.chiral` and `-ok.chiral`).
- **Change:** every def `hrs-`; no `extern`; no `insecure`. The subject prints
  one line per reading, then `done`, and judges nothing (`E347`'s subject
  form, as `E357`'s Step 4 takes it). It imports `hop-table.chiral`,
  `sock-link.chiral` and `pool-bus.chiral` and the manifest; it makes stream
  and tether links over socketpairs by `E357`'s makers, streams at `stream-origin-dial` and tethers at `slot` `true`, ids from `next-link` at 1 (E357 SPEC `:193`, §15), one stream at `stream-origin-accept` for G9's accepted link, its id from `next-local` at 65535 (⚑ §13), then one at `stream-origin-redial` for G9's relinked link `LR`, its id from `next-local` at 65536 (⚑ §17; *said until 2026-11-22: streams at `slot` `true`, the accepted one at `slot` `false`, no relinked one*), and a bus link by
  `pool-bus-open`, closes a stream link by closing its peer's end and running
  one `hop-table-wake` at the subject's `now` with `none`, `ps-nil` and `pl-nil` (E357 SPEC `:214`, §16), the table taken from its one arm, and instantiates `r` at `hop-crypto-form`, `v` at
  `mark-crypto-form`, `k` at `party-crypto-form` and `g` at `SN25`'s
  constant `grant-crypto-form`. The colliding hold of G1 is an open-built table whose `held`
  holds, at the digest of `mark-of` of bytes Y, an entry with bytes X: the
  subject computes no natural FNV-1a-64 collision, and the lookup and compare
  are the path a real one takes (as `E357`'s FW3 uses an open-built onward
  until `enforcement/N54`). The manifest imports the hop-table and mark
  modules and declares `hrs-ways`, G4's way list, a `(List (Way hop-crypto-form party-crypto-form))`,
  every body a constructor application or literal and no `w-peer` (row K); the joined rows of G3 and G8 and
  every `w-peer` way are built in the subject by `party-of`. `x1-way-mark` puts a `(Mark mark-crypto-form)` at
  `w-peer`; `x2-hold-kind` calls `hop-table-hold` on a table at
  `v` = `party-crypto-form`. Each twin runs to exit 42.
- **Size:** L, about 405 lines with §11's and §13's. ⚑ §15: about 465.

### Step 4: the judge, the front end, Phase 180 (one commit)

- **Target:** `prog/gate-router.chiral` (entry `gate-router-main`),
  `tools/test/router.sh`, `tools/test/run-tests.sh` one line.
- **Judge:** `E347`'s form as `E357`'s Step 5 takes it: a raw entry module
  importing the preludes, `surface/sexp`, `evidence/expect`,
  `evidence/gate-judge`; no `extern`, no `bslice`, no `str-sub`; names
  `grr-`. Inputs on stdin: `cc`, `scratch`, `source` per module, `subject`,
  `fx` per fixture, `mut <M> <src> <elf|->` per mutant, `mode full`. The
  subject runs through `gj-run-argv` at a 20 s deadline. Under `mode full`
  each mutant's source is first checked to differ from the base, then its
  rows run, its whole red set compared with §4's pin. Tally by `gj-tally`.
- **Front end:** `tools/test/hop-table.sh`'s pattern: contains itself,
  sources `tools/test/judge.sh`, `CHIRALITY_NO_CACHE=1`; the subject resolved
  under row L's rootspec; each mutant's over a scratch `lib/` through
  `JB_LIB`, every edit refused unless its needle occurs once and the file
  changed; one `JUDGE=` line; no `timeout`.
- **`run-tests.sh`:** `run_phase 180 "the router over Way, the read and the hold (E381)" router.sh`,
  the patch cut against the index's copy, staged by `git apply --cached`,
  committed with no pathspec only when the index holds this step's paths
  alone.
- **Check, measure-first:** under `tools/contain/contain.sh` at the 3072 MB
  cap, one base build of the subject with wall clock and peak recorded, then
  the full mutant set timed. Stop and report if the set would pass 300 s. ⚑ §13: G9 and G13 fill the room one party per dialed link, about 260 stream links and 520 descriptors with their far ends, each hear's drop walking every entry through `hop-table-link`; the run records the subject's descriptor peak and its wall clock beside `ulimit -n`.
- **Size:** L. Judge about 310 lines with §11's and §13's, front end about 120, one line. ⚑ §15: judge about 345.

### Step 5: the ledger

- **Target:** `docs/elements/ledger.md`, the E381 row at `:634`.
- **Change:** state `built`, naming Phase 180, its rows, its run mutants and
  step 4's measured cost.
- **Size:** S.

> A step touching `lib/` or `prog/` is compiler source and owes the build rule
> in [[working-discipline]]: build-new, test, promote, generations from the
> same blob until two consecutive agree, a non-empty check before every `cmp`,
> a stop at `C4`. A comment-only edit counts. Steps 1, 2 and 4 touch only
> leaves: nothing the compiler imports reaches `protocol/shrednet/`, so they
> are built and run and owe no generation
> (`docs/definitions/working-discipline.md:23`, `:72`). Nothing is promoted.

## 4. Conformance gate

- **Baseline:** no `Hop`, `Way`, router, hold or read in `lib/`; no subject,
  no judge, no Phase 180.
- **Expected:** Phase 180 green on these rows, each line pinned whole at
  implement time from the subject's run:
  - **L1** the subject ran, exit 0, last line `done`.
  - **G1** `hop-table-hold` of bytes A answers ok with `mark-of A`; `[w-held]`
    for that mark serves `hop-held`; for `mark-of B`, B of A's length, not held, `none`; for
    a mark at A's digest with size plus one, open-built, `none`; A held again
    answers ok and `hop-table-held` of the digest answers A's mark and bytes;
    the open-built colliding entry: bytes Y refused, the entry still X.
  - **G2** `w-bus` serves the bus link; `w-bus` of the stream id and of an
    absent id `none`; `w-tether` serves the tether link and refuses the
    stream id.
  - **G3** party P joined by `hop-table-read` on `[hop-peer 1, hop-tether 4]` and heard on link 1: `[w-peer P]`
    answers that two-hop route, never the adjacency; party Q heard alone on a second dialed stream `L2`: `(route-of (hop-peer L2) nil)`;
    party R joined on an absent first link and heard on a third dialed stream `L3`: `[w-peer R]` `none`, and `[w-peer R, w-tether 4]` the one-step tether with `rest` `nil`, never R's
    adjacency (⚑ §13); party S: `none`. ⚑ *Said until 2026-11-22: Q and R heard on link 1 beside P, and R's reading the adjacency (design §17)*
  - **G4** `[w-tether absent, w-held, w-bus]` answers `hop-held` with
    `rest` `[w-bus]`; called again with `rest`, the bus.
  - **G5** no way serves: `none`, `rest` `nil`.
  - **G6** a route joined under grant A: `hop-table-route-gated` under A
    serves it, under B `none`; `[w-bus]` and `[w-tether]` `none`; `[w-held]`
    serves `hop-held`; a second join of that party under A on an absent first link leaves the first served, and a third under A on the tether link is served ahead of the first (design decision 15).
  - **G7** party T only in `joined-gated`: the open router answers `none`.
  - **G8** the read refuses a row holding `hop-held`, a row with a bus hop
    first of two, and a row of nine hops, each naming its row and reason, a
    refused read leaving no earlier row joined; eight hops read; the join
    refuses the same three; a route from a stream to a tether reads and
    joins; on a table with nothing joined, a read of party U on route a then U on route b refuses `hop-table-read-twice` at row 1, U not joined, and after U is read alone a second read naming U refuses at its row 0, `[w-peer U]` still answering U's first route (design decision 15).
  - **G9** on a table with nothing heard, holding the subject's links (⚑ §13): P heard on dialed stream `L1`, heard; X heard on the accepted stream, its id from the local range, refused; Y heard on `L1` refused; P heard again on `L1` heard, the table as it was; Z heard on the bus link refused; `[w-peer P]` answering `(route-of (hop-peer L1) nil)` and `[w-peer X]`, `[w-peer Y]`, `[w-peer Z]` `none`. ⚑ §17: W heard on the relinked stream `LR`, made at `stream-origin-redial`, its id 65536 from the local range, heard, `[w-peer W]` answering `(route-of (hop-peer LR) nil)`. Then 254 parties more, each on its own dialed stream, all heard; the 257th, on a 257th, `hop-table-hear-full`. ⚑ *Said until 2026-11-22: 256 parties heard on live link 1 (design §17); then, until SN-75, no relinked stream and 255 parties more*
  - **G10** `hop-route-links` of `[hop-peer 1, hop-tether 4, hop-bus 6]`
    answers `(route-of 1 (4 6))`; of `[hop-held]` and of an open-built
    `[hop-peer 1, hop-held]`, `none`.
  - **G11** census over the module source: `Hop`, `Way`, `HopRouteRefused`
    and the nine sums (six, and §11's three) take `CryptoForm` first, and no def of this element is
    typed `=>`. Totality is `CK22`'s limit (row M, design decision 14), P8 the measure of a `route-next` walk. ⚑ §15: `HopFailed` beside `HopRouteRefused`, and `HopTableFailR`, ten sums; ⚑ §19: and `HopTableViewFailedR`, eleven.
  - **G12** `hop-route-pair`: `(2048 8)` for streams then a bus; `(1024 8)`
    for a stream then a tether and for a tether then a bus; `none` for
    `hop-held`.
  - **G13** on G9's full table, one heard party's link `LN` closed by the wake: the 257th party, heard again on its link, is admitted; another party on another new dialed stream, every entry
    live, refused full; the next link made takes an id above every earlier one, `LN` among them. On a table with nothing heard (⚑ §13): P heard on dialed `L1`, then on dialed `L2`, refused, `[w-peer P]` still `(route-of (hop-peer L1) nil)`; `L1` closed by the wake, P heard on `L2` heard, `[w-peer P]` `(route-of (hop-peer L2) nil)`.
    ⚑ *Said until 2026-11-22: the room full on link 1's parties and one entry on link 5 (design §17)*
  - **G14** `hop-table-held`: a held digest answers its mark and bytes; an
    absent one `hop-table-held-none`; a route call after it answers as before.
  - **G15** for a one-step route on a stream link and on a tether link, and a
    stream then a tether, `connection-open` at the pair `hop-route-pair`
    answers, over the `(Route I64)` `hop-route-links` answers, answers `connection-opened`
    (E357 SPEC §6 residue 3). **G16**, the route by party, is §9's; **G17** to **G20**, the summaries, are §11's; §13 extends G3, G9, G13, G16, G17 and G19 in place. **G21** to **G25**, the record of a failed give, are §15's; ⚑ §17 extends G9 with a relinked stream's party.
  - **X1**, **X2** `x1-way-mark` and `x2-hold-kind` refused
    `load: type mismatch`; each twin exit 42.
  - Phases 138, 139, 147, 159, 174, 181 green, and `E405`'s (§11).
- **Named phase:** Phase 180, `tools/test/router.sh`, judge
  `prog/gate-router.chiral`, subject under `tools/test/samples/e381/`.
- **Mutants, each run** (the design's at `:488-493`, then this SPEC's):

  | # | edit | breaks | red set |
  |---|---|---|---|
  | M1 | the fold keeps the last serving way | first served lost | G4, G16, G17 (⚑ §16) |
  | M2 | `rest` keeps the way that served | a retry repeats it | G3, G4, G16, G17, G21, G22, G23 (⚑ §16) |
  | M3 | the gated compare dropped | any grant serves | G6 |
  | M4 | `hop-table-way`'s `w-peer` reads `joined-gated` | the open router reaches a gated route | G7 |
  | M5 | heard ahead of joined, in `hop-table-way-any` | a neighbour captures a declared party | G3, G16, G23 (⚑ §16) |
  | M6 | `hop-route-check` drops the bus-last test | a bus hop mid-route read | G8 |
  | M7 | `hop-route-pair` takes the widest pair | a tether route sized at 2048 | G12, G15 |
  | M8 | `hop-route-check` refuses a mixed route | ruling (b) undone | G3, G8, G16 (⚑ §16) |
  | M9 | the drop of closed links skipped | closed links fill the room | G13, G19 |
  | M10 | the size test dropped from `w-held` | another size served | G1 |
  | M11 | `hop-table-join-gated` skips `hop-route-check` | a gated route with a mid bus hop | G8 |
  | M12 | the hold inserts over a held digest | a collision evicts a held value | G1 |
  | M13 | `w-bus` serves any present arm | a stream id served as a bus | G2 |
  | M14 | the room test skipped | `peers-heard` unbounded | G9, G13 |
  | M15 | `hop-route-links` maps `hop-held` to id 0 | a held route opens a connection | G10 |
  | M16 | the hold refuses equal bytes | a value held twice refused | G1 |
  | M17 | `hop-table-held` answers the map's least entry | the holder serves another value | G1, G14 |
  | M18 | the gated router serves `w-bus` | a gated ask leaks onto a bus | G6 |
  | M19 | the read inserts rows before the refused one | a refused read half-applied | G8 |
  | M20 | `hop-route-long` at `h` steps | eight onward steps read | G8 |
  | M21 | the read inserts by `m-insert`, no joined test | a second row for a party replaces the first | G8 |
  | M22 | `hop-table-join-gated` appends its pair at the tail | an earlier gated join shadows a later one | G6 |

  M23 and M24, the route by party's, are §9's; M25 to M30 §11's; M31 to M36 §13's; M37 to M47 §15's; M48 §17's. X1 and X2 rest on the kernel's kind refusal (E385 SPEC `:71`) and carry no mutant here. A red outside a pin is a finding, never a re-pin without a reason written beside it.
- **Done when:** `tools/test/run-tests.sh` prints Phase 180 green with every
  mutant at its pinned red set, Phases 138, 139, 147, 159, 174, 181 and `E405`'s green, and the
  ledger row reads `built`.

## 5. Residue and links

- **Deliberately unbuilt:** the summary module itself (`E405`) and a summary's
  freshness past `E405` decision 15 (`shrednet/SN21`); the grant's issue and the
  endpoint's honouring (`shrednet/SN25`, `shrednet/SN27`); the introduction
  (`shrednet/SN22`); `w-near` (design `:307`, no row); tethers opened
  from a deployment's rows (`shrednet/SN29`); the manifest's literal-only
  check (`E163`); `route-of` kept in its module (`enforcement/N54`); the
  router's totality under a classifier that reaches it (`checker-core/CK22`).
- **For the session, from this run:**
  1. **Settled by SN-30: decision 14 (row M).** `docs/arcs/parts/shrednet-SN18.md`
     decision 14 and G11 hold totality under a `(total)` profile; no blob
     importing `mark.chiral` passes one (SN16 F1t, `:134`). The SPEC keeps
     G11's census half and homes totality at `CK22`, as `E350` homed a router's (E350 SPEC `:335`). A revisit with this run
     as trigger brings the decision's gate clause in line, and its *"recurses only on a list or a route"* with P8's reading of a `route-next` walk. Settled: G11 the census, P8 the measure, `CK22` otherwise (design decision 14).
  2. **Settled by SN-30: the manifest clause (row K), with `E163`.** `MAP.md:40-43` admits constructor applications and literals; the literals are `I64` and `Str` (`syntax.chiral:34`); a `Party` carries a digest over `Bytes` and only `party-of`, a call, ties it to a key. So design `:360-362`'s
     `(List (Pair (Party k) (Route (Hop r))))` and every `w-peer` way are unwritable in a manifest; a `party-of` call loads today only because `E163` is unbuilt.
     The SPEC builds the read and feeds it from the subject, and the manifest holds the ways alone. The design's revisit picks the form: a `Bytes`
     literal owed by `E163` with the party computed at the read (`hop-table-read` then at `k` = `party-crypto-form`), or the key declared as a `Str` and converted at the read. The author's call if neither settles by principle. Settled: the ways alone in the manifest, the joined rows and every `w-peer` way built by the program, and `E163`'s `Bytes` literal the dependency for declaring joined routes later (design `:360-362`, decision 10).
  3. **`hop-table-held` (row Q)** is the one def beyond the design's list:
     `E391` Step 0 replaces its `hold-lookup` placeholder with it, at
     `v` = `mark-crypto-form`. Audited: decision 30's query form, gated by G14 and M17 (§6).
  4. **`E401` holds this build.** `SN25`'s design is audited and minted `E401`, its SPEC `audited`, and
     `joined-gated`'s type names its `Grant`; step 0 takes its landed names, not the draft's.
  5. **Two rows for one party,** settled by SN-30: the read refuses a second
     row for a party already joined, in the read or before it, `hop-table-read-twice`
     (design decision 15; G8, M21).
  6. Design residue 4 to 8 (`:535-548`) stand for the session.
- **Owed research:** Reticulum's path table, and how a content-addressed
  store treats a put at a key it holds (design residue 7, §9). RFC 8200 and
  RFC 8201 are met by `FD-240`.
- **Follow-on:** re-audited after SN-30 (§8), SN-42 (§10), SN-49 (§12), SN-55 (§14) and SN-62 (§16); P1 to P9 owed (P9 §11's); implement after row T,
  `E385`'s revisit, `E401` and `E405` among it. `E391` and `E397` build after this
  element.
- **Related:** [[arcs/parts/shrednet-SN18]], [[arcs/parts/shrednet-SN7]],
  [[arcs/parts/shrednet-SN17]], [[arcs/parts/shrednet-SN19]],
  [[arcs/shrednet-arc]], [[banks/wire]], [[banks/attack-position]], `E27`,
  `E163`, `E341`, `E342`, `E350`, `E357`, `E385`, `E391`, `E397`,
  `shrednet/SN20`, `shrednet/SN22`, `shrednet/SN25`, `shrednet/SN29`,
  `checker-core/CK22`, `enforcement/N54`.

## 6. SPEC audit, 2026-11-22

**PASS, text-level.** No author-tier FLAG blocks the build. Read at
`489f2c3b` with the working tree; no probe, no compiler, no `contain.sh`.
Fifteen FIXes, each in place, so lines 1 to 445 keep their numbers and the
citations `shrednet/SN25`'s design makes into this file (`:77`, `:125-128`,
`:171`, `:219-221`, `:341-343`, `:380`) hold. Owed before any edit lands: P1
to P8 (§3 step 1), `E357`'s Q16, and step 4's measured cost.

- **Citation truth.** FIX: `E357`'s SPEC declares the seven at `:191` and
  reads `audited` (SN-27, §11, §12); the note and row A said it did not
  (`:19-22`, `:64`). FIX: row B's `:409` is SN7's, row C's `hop-table-link` is
  SN7 `:957`, `:354` being the forward (`:65-66`). FIX: row L's lines are
  `judge_blob` `:45-48` and `judge_build` `:51-54` (`:75`). FIX: row N read
  `SN25` `open`; its design is in progress, roster row `designed` (`:77`,
  `:428-429`). FIX, tier: `w-near` cited `.planning/REACH-MODEL.md`; it now
  cites design `:307` (`:52`, `:411`). Every other citation was read in place
  and holds: SN18 `:285-287`, `:298-362`, `:368-381`, `:446-452`, `:488-493`,
  `:535-548`, `:651-656`, `:664-749`; E357 SPEC `:79`, `:84`, `:86`, `:104`,
  `:106`, `:185`, `:186`, `:191`; E385 SPEC `:68`, `:71`, `:189-201`,
  `:221-233`, `:506-508`, `:658`; E391 SPEC `:72`, `:137`, `:322`; `map.chiral`
  `:19-21`, `:86`, `:97`, `:99`, `:113`, `:163`; `route.chiral:11-12`;
  `string.chiral:76-89`; `totality-check.chiral:15-20`, `:152-156`; SN16
  `:134`; E350 SPEC `:335`; E341 SPEC `:147-149`; SN41 `:232`; E342 SPEC
  `:18-25`, `:148-162`; `run-tests.sh:440-441`; ledger `:634`; `FD-46`,
  `FD-53`, `FD-238`, `FD-240`, `FD-241` at their lines.
- **Code-forces honesty.** The design re-audit's face holds in §3: two indices
  `v` and `k`, `w-peer` at `(Party k)`, the hold refusing other bytes at a
  held digest (M12) and leaving the same bytes as they are (M16), `w-held`'s
  size test (M10), G8 on `hop-table-join-gated` (M11), `hop-table-link` for
  every link check, `mark-digest-cmp` at each erased binder. FIX, row F:
  `E385` reads `su-cmp-bytes` as the string module's private helper and keeps
  its own loop (`:635-636`); every top-level def is charged as an export
  (`loader.chiral:201-215`), so the call loads, and the row now names the
  convention it crosses. FIX, row K, the `E163` note: the draft spelled each
  party `(party-of (str->bytes …))` in the sample manifest, a call `MAP.md:40-43`
  forbids, loading only because `E163` is unbuilt. The precise conflict: the
  literals are `I64` and `Str` (`syntax.chiral:34`), a `Party` carries a
  digest over `Bytes`, and `party-of` alone ties it to a key, so design
  `:360-362`'s joined rows and every `w-peer` way have no manifest spelling.
  The smallest honest resolution: the manifest declares the ways alone,
  literal-only; the subject builds the joined rows by `party-of` and feeds
  `hop-table-read`, which validates any producer (decision 10); the manifest
  clause goes to a design revisit with `E163` (§5 item 2). Row K now refuses,
  as row M does, and the shape stays whole. FIX, row M: decision 14's
  *"recurses on a route"* meets a `route-next` walk, whose recursion is on a
  rebuilt onward, no case-bound field; P8 reads it under `(total)` without
  `fnv1a`, and §5 item 1 carries it. The totality move holds: `fnv1a-go`
  refuses any `(total)` composite holding `mark` (SN16 F1t), G11 keeps its
  census half, and `CK22` is the home `E350` used for a router's totality.
  `hop-table-held` holds: one read query in decision 30's form, generic in the
  seven, answering the held `(Mark v)` and bytes that `E391`'s holder needs at
  `v` = `mark-crypto-form` (E391 SPEC `:72`, `:322`); `w-held` reads through
  it, so the hold has one lookup site.
- **Plan sizing.** FIX: steps 2 and 3 now say one commit each (`:180`,
  `:253`). Each `lib/` and `prog/` step states the leaf rule
  (`working-discipline.md:23`, `:72`). Step 0 holds the build on `SN25`'s
  landed `Grant`, constant and equality, and on `E357` and `E385` landed.
- **Gate soundness.** Every mutant names a row that runs. FIX, M17: with only
  A held, the map's least entry is A, and a `mark-of B` of another length is
  refused by the size test, so G1 read nothing of M17; B is now A's length
  (`:327`). FIX, M5: a joined route equal to the adjacency answers alike
  either way; P's joined route is now `[hop-peer 1, hop-tether 4]` (`:334-335`).
  FIX: G15's wording names the `(Route I64)` `connection-open` takes (`:366-367`).
  FIX, row P: `grt-` is `E350`'s judge prefix (146 sites in
  `prog/gate-route.chiral`); the judge takes `grr-`, free (`:79`, `:94`, `:132`,
  `:285`). Phase 180 is claimed nowhere else and `run_phase` reaches 165.
- **Residue.** Every `E#` named is minted; every roster row named exists.
  `SN20`'s router change stays out on `records/author-calls.md:817`.
- **Prior art.** The SPEC's pins stand. For row K, how a data-only config
  language spells a byte string (a bytes literal or a string converted by the
  reader) is unpinned; `grep -i` of `records/findings.md` for `dhall`,
  `bytes literal` and `literal-only` matched nothing. Owed with §5 item 2's
  revisit.

**For the author.** A deployment's manifest cannot declare a joined route or
a `w-peer` way until the design's revisit picks a form for a party (§5 item
2). Until then the read is built and gated, and nothing declares its rows
from a manifest.

## 7. ⚑ Revisit SN-30, 2026-11-22: the manifest clause, a second row, decision 14

**Trigger.** §5 items 1, 2 and 5 of this SPEC, settled in the design's §10
(`docs/arcs/parts/shrednet-SN18.md:751-826`). Verdict **AMEND**. The shape,
the order of steps 0 to 5, and every row and mutant not named here stand.

- **Row K.** The design now reads as this SPEC did (`:360-362`, decision
  10): the ways alone in the manifest, the joined rows and every `w-peer` way
  built by the subject by `party-of`, and `E163`'s `Bytes` literal the
  dependency for declaring joined routes later. Step 3 already reads so.
  Written `:32`, `:52`, `:74`, `:421`, `:424`.
- **Row M.** Design decision 14 takes G11 as the census and P8 as the measure
  of a `route-next` walk, `CK22` otherwise. Written `:76`, `:157`, `:356`,
  `:416`, `:420`.
- **A second row for one party.** Design decision 15. `HopTableReadR` gains
  `hop-table-read-twice (row I64) (1 t …)` (`:187`). `hop-table-read` folds
  its rows into an accumulator from `joined`, each row's `hop-route-check`
  then `m-insert-new` at its party's digest, `none` the refusal, either
  refusal leaving the table unchanged (`:229-234`). G8 reads two rows for P
  refused at row 1 and a later read of P refused at its row 0, P's first route
  still served (`:349`). M21, the read inserting by `m-insert` with no joined
  test, reds G8 (`:398`); the blank line under the table moved down one and
  X1's note folded into two lines (`:399-401`). The name is grep-free at
  `a72bdcc3` (row P, `:79`). §5 item 5 reads settled (`:430-432`), the
  follow-on `draft` (`:437`), and `:33` names the refusal.
- **Mutant check, text-level.** M21 reds G8 on both cases: the duplicate row
  is joined, and the second read's P answers route b. M19 still reds G8, the
  accumulator written on a refusal. No other row reads a duplicate party, so
  no other pin moves. Step 2's read gains about five lines inside its estimate.

Status `draft`. Owed: a `pipeline-audit` re-audit beside the design's §10,
then P1 to P8 (§3 step 1). Text-level: no probe, no compiler.

## 8. SPEC re-audit, 2026-11-22, after SN-30

**PASS, text-level.** No author-tier FLAG blocks the build. Read with the
working tree after the design's re-audit (design §11, `:828-911`); no probe,
no compiler, no `contain.sh`. Seventeen FIXes, each in place, so lines 1 to
559 keep their numbers and the citations into this file from `SN25`'s design
(`:77`, `:125-128`, `:171`, `:219-221`, `:341-343`, `:380`), from `E401`'s
SPEC (`:76`, `:77`, `:120-127`, `:171`, `:219-221`) and from the design's §10
(`:74`, `:76`, `:416-432`, `:481-496`) hold. Owed before any edit lands: P1
to P8, `E357`'s Q16, and step 4's measured cost.

- **Against the design.** SN-30's three moves read as the design now states
  them: the manifest declares `hrs-ways` alone and the subject builds the
  joined rows and every `w-peer` way by `party-of` (row K, step 3; design
  `:360-362`, decision 10); `hop-table-read-twice` refuses a second row for a
  joined party, the accumulator from `joined` by `m-insert-new` (step 2
  `:229-234`; decision 15; G8, M21); G11 is the census, P8 the measure, `CK22`
  otherwise (row M; decision 14). FIX: §1 and the note named only §9 of the
  design (`:19`, `:42`), and the decisions run to 15 (`:45`, `:368-382`). FIX,
  gate soundness: the design now states that the gated list is tried latest
  join first, falling back when the latest's first link is gone (decision 15,
  design §11); step 2 already conses at the head and takes the first equal
  pair with a live link, but no row read the order, so a join appending at the
  tail passed. G6 gains the two joins (`:343`) and M22 reds it (`:399`, the
  blank line and X1's note folded into `:400-401`). FIX: G8's duplicate
  party was P, whom G3 already joins, so on G3's table the first read would
  refuse at row 0; it is now party U on a table with nothing joined (`:349`).
- **Against `E357`.** Agrees: `HopTable`'s seven parameters in order (E357
  SPEC `:191`), the sums taking `r v k g` after `B` (`:192`), `hop-table-link`
  and its four arms (`:198`, §11), Q4b (`:84`), Q6 (`:86`), row O (`:104`),
  row U and Q16 (`:110`, `:1117`), the arm pairs (`:186`) and §6 residue 3
  (`:636-638`) for G15. FIX, code-forces: row B named no boundary; C3
  (`:1094-1097`) admits the token `hop-table` in `hop-table.chiral`,
  `sock-link.chiral` and `pool-bus.chiral` alone, an import path one token
  that never counts. Every def here sits in `hop-table.chiral`, `E391` reads
  through `hop-table-held`, and the samples lie outside C3's directory, so the
  plan stays inside it (`:65`).
- **Against `E385`.** Agrees: `mark-of` and `party-of` (`:221-224`),
  `mark-size`, `mark-digest-get`, `party-mark` (`:226`, `:228`, `:232`),
  `mark-digest-cmp` (`:658`), the kind refusal X1 and X2 rest on (`:71`), the
  totality line (`:506-508`). FIX: a `MarkDigest`'s `Bytes` is `:195`, so row
  K cites `:195-201` (`:74`).
- **Against `E401`.** Its SPEC is `draft` and being written; its design is
  audited and minted. FIX: row N, row T, the constraints, step 0, step 1's
  imports, step 3's `g` and §5 item 4 read `SN25` as in progress and
  unminted; they now name `E401`, `lib/protocol/shrednet/grant.chiral`,
  `grant-crypto-form`, `grant-same` with the index erased and first, and
  Phase 181 (`:77`, `:83`, `:93`, `:125-128`, `:163`, `:266`, `:428`), and the
  gated way records the spelling `(grant-same g x y)` that `E401`'s row on
  this SPEC expects (`:221`). FIX: `E401` hands its P1 `mark` half to this
  step when `E385` lands after it; P1 now loads the module with `mark` and
  `grant` in one composite (`:144`), and row N names that every composite
  holding the table then holds `crypto/poly1305`. FIX: Phase 181 joins the
  phases that stay green (`:371`, `:403`).
- **Citation truth.** Read in place and holding: `map.chiral` `:19-21`,
  `:86`, `:97`, `:99`, `:113`, `:163-164`; `route.chiral:11-12`, `:30-34`;
  `string.chiral:76-89`; `loader.chiral:201-215`; `totality-check.chiral:15-20`,
  `:152-156`; `judge.sh:45-48`, `:51-54`; `user-refusal.sh:14-15`, `:42`;
  `run-tests.sh:437`, `:440-441`; `working-discipline.md:23`, `:72`; SN16
  `:134`; E350 SPEC `:335`; `syntax.chiral:34`; `MAP.md:40-43`; ledger `:634`.
  Phase 180 is claimed by this SPEC alone; `E387`'s SPEC names it only as the
  phase its line follows.
- **Plan sizing.** Unchanged: one commit per step, each `lib/` and `prog/`
  step a leaf. G6's two joins and M22 sit inside step 3's and step 4's
  estimates.
- **Residue.** Every `E#` named is minted (`E401` among them); every roster
  row named exists.
- **Prior art.** The SPEC's pins and the design's stand. For the gated
  list's latest-first order no row was found (design §11).

**For the session.** Phase 181 is claimed twice, by `E401`'s SPEC (`:79`) and
`E387`'s (`docs/elements/specs/E387-every-lambda-literal-lifted-global-SPEC.md:164`);
step 0 checks for the line `E401` lands under, and re-reads this SPEC's 181
if it moves.

**For the author.** A second gated join for one party under an equal grant
shadows the first, which serves again only once the later route's first link
is gone (design decision 15). This is a default, not a ruling.

## 9. ⚑ Revisit SN-42, 2026-11-22: the route by party (`E402`)

⚑ Step 2 gave `hop-table-way` the bus, tether and peer arms inside one def
over a `(Mark v)` request, and named no route by party. `E402`'s SPEC draft
found that `SN21`'s step 0, `hop-table-route-party`, could not call it and
would copy the three arms into its append, with a `(Party k)` no arm read
(`docs/elements/specs/E402-signpost-fourth-verb-partys-current-SPEC.md:76-78`,
`:403-418`). Design §13 (`docs/arcs/parts/shrednet-SN18.md`) moves the route
by party into this element over one shared def. Written in place above:
§1 `:29`, Step 2 `:209-218` (`hop-table-way-any`, `hop-table-way` over it),
`:225-228` (`hop-table-route-party`), the size `:251`, M5 `:382`; status `:6` `draft`.

- **The defs.** `hop-table-way-any`, `hop-table-way` and
  `hop-table-route-party` as Step 2 now writes them, all in
  `hop-table.chiral`, generic in `l p B r v k g`, the table `(1 t …)`
  threaded, every arm answering `HopTableRouted`. `hop-table-route-party`'s
  match reads `mark-digest-same k` of two `mark-digest-get k` digests; no
  whole mark is compared and no `Mark` is cased, so N1 holds. It imports
  nothing new: `party-mark`, `mark-digest-get` and `mark-digest-same` are
  `E385`'s, imported already for `w-peer`.
- **Step 0 adds:** `git grep -w hop-table-way-any hop-table-route-party`
  over tracked `.chiral`, `.prog`, `.port`, `.sh`, `.manifest`, `.profile`
  answers no site but this element's (`E342`'s rules, row P);
  `mark-digest-same` at its landed text (E385 SPEC `:247`).
- **The gate adds** to Phase 180, the subject printing each answer:
  - **G16** `hop-table-route-party`, P heard on link 1 and Q joined on
    `[hop-peer 1, hop-tether 4]` and heard on a second dialed stream `L2` (⚑ §13; *said until 2026-11-22: heard on link 1, beside P*); for R, joined on an absent first link and heard on a third dialed stream `L3` (⚑ §13), `[w-peer R, w-bus 6]` answers the bus with `rest` `nil`, never R's adjacency; for P, `[w-held, w-peer P]`
    answers `(route-of (hop-peer 1) nil)` with `rest` `nil`; `[w-held]`
    `none`; `[w-tether 4]` the one-step tether; `[w-bus 6]` the bus; for Q,
    `[w-peer Q]` the joined route, never the adjacency; for P,
    `[w-peer Q, w-peer P, w-bus 6]` answers P's adjacency with `rest`
    `[w-bus 6]`, and `[w-peer Q]` alone `none`, Q heard.
  - Mutants: **M23** `hop-table-route-party` answers `w-held` with
    `(route-of hop-held nil)` in place of skipping it, a held route answered for a party, red G16;
    **M24** the party match dropped, any listed peer serving, a party routed
    to another party's peer, red G16; M5, now in `hop-table-way-any`, reds
    G3 and G16, which holds the two routers to one arm set.
- **Unchanged:** `hop-table-route-gated` and `hop-table-way-gated`, whose
  arms differ on every way but `w-held` (design decision 5); the result sums;
  the read, the joins, the hold and the room; every other gate row and
  mutant; Phase 180 the one phase.
- **Residue.** `E402`'s SPEC appends nothing to `hop-table.chiral`: Step 5
  drops, Step 0 confirms this section, R1, K28 and K29 become G16, M23 and
  M5 here, and its §2 rows on `hop-table-way`, the unread party, the append
  and C3 re-read; owed by a `revisit` of `E402`'s SPEC. `SN21` decision 16
  and the sites design §13 residue 3 lists name the append, owed by its
  revisit. The catalog and ledger rows (`docs/elements/catalog.md:812`,
  `docs/elements/ledger.md:634`) name the route by party and the shared def.
- **Prior art.** Design §13: none pinned, libp2p's content and peer routing
  over one table unpinned, owed `research`.

Next: `pipeline-audit` re-audits this SPEC at §9 after the design's
re-audit; `E402`'s revisit then drops its Step 5.

## 10. SPEC re-audit, 2026-11-22, after SN-42

**PASS**, text-level: no probe, no compiler, P1 to P8 still owed. Eleven
FIXes, each in place, so lines 1 to 691 keep their numbers and every citation
into them holds its line. Checked against the design re-audited at its §14,
`E357`'s SPEC §15 and §16, `E402`'s audited SPEC, `E385`'s SPEC and `E401`'s.

- **Citation truth.** §9 reads in place: Step 2 `:209-228`, the size `:251`,
  M5 `:382`; `mark-digest-same` and `party-mark` generic in `l` (E385 SPEC
  `:247`, `:232`); `mark-digest-cmp` (`:658`); `grant-same` and
  `grant-crypto-form` (E401 SPEC `:156`, `:170`). The design lines the SPEC
  cites hold after the design's re-audit, which held its line count. FIX:
  `E401`'s SPEC reads `audited` (rows N and T, §5 item 4: `:77`, `:83`,
  `:428`). FIX: row S said no `Phase 18x` was claimed; SPECs claim 181 to 187,
  and `Phase 180` is this element's alone (`:82`). FIX: §1 named SN-30 as the
  last amendment; SN-32 and SN-42 follow it (`:42`).
- **Code-forces honesty.** FIX: `E357`'s stream and tether makers take
  `(slot Bool)` since SN-33 (E357 SPEC `:193`, §15); the subject's makers now
  pass `true`, ids from `next-link` at 1, which G10's and G13's ids assume
  (`:262`). FIX: `hop-table-wake` takes `now`, the caller's instant, a
  `PollSocks` and a `PollLSocks` since SN-44 (E357 SPEC `:214`, §16;
  `E356`'s `ps-nil`, `pl-nil`); the subject's one wake passes `none`, `ps-nil`
  and `pl-nil` and takes the table from its one arm (`:264`). FIX: row G named
  two per-way helpers; `hop-table-way-any` is the third (`:70`). FIX: Step 1's
  header named decisions 1 to 14; the design has 15 (`:162`). §12's residue 2
  holds: no type here moves under the two ranges. `E402`'s audited SPEC calls
  `hop-table-route-party` with a `(Party k)`, the table and the ways and
  writes no line of the module (E402 SPEC `:76-77`, `:400-416`), as Step 2
  writes it.
- **Plan sizing.** Unchanged: Steps 1 to 4 one commit each, Step 2 about 340
  lines with the shared def and the route by party, every `lib/`/`prog/` step
  under the build rule's leaf clause.
- **Gate soundness.** FIX: M23 read *"serves `w-held` as `hop-table-way`
  does"*; that lookup takes a `(Mark v)` and the route by party holds a
  `(Party k)`, which at the subject's `v` = `mark-crypto-form` and `k` =
  `party-crypto-form` is P3's and X2's type refusal, so the mutant as written
  would not load and could not land at its red set. It now answers `w-held`
  with `(route-of hop-held nil)`, which G16's `[w-held]` `none` and its
  `[w-held, w-peer P]` row each turn red (`:671-672`). M24 reds G16's
  `[w-peer Q, w-peer P, w-bus 6]` row; M5 reds G3 and G16's joined-ahead row.
  FIX: §4's rows and mutant table pointed nowhere at G16, M23 and M24; G15's
  line and the table's note now name §9 (`:368`, `:401`).
- **Residue.** Every `E#` named is minted. `checker-core/CK22`,
  `enforcement/N54` and the roster rows named exist.
- **Prior art.** The design's §14 stands: no pin for one arm set under two
  lookups; libp2p's routing split unpinned, owed.

**For the author.** Nothing new.

Next: `E402`'s revisit has run (SN-45); P1 to P8 at implement, after row T.

## 11. ⚑ Revisit SN-49, 2026-11-22: `E405`'s router side, the publish default ruled

**AMEND.** Trigger: `SN20` minted `E405` (commit `dd731632`, record SN-48),
carrying `records/author-calls.md:817`, ruled (b): a node publishes no
holdings summary unless a setting turns it on. The ruling lifts the block
§1's non-goals and §5 named, and design §15 (`docs/arcs/parts/shrednet-SN18.md`)
takes `SN20`'s router change. Written in place above, lines held at 742:
status `:6` `draft`, the note `:22`, §1 `:27-28`, `:36`, the non-goals
`:46-50`, row B `:65`, row P `:79`, row T `:83`, constraints `:85`, step 0
`:126`, step 1 `:162-163`, `:171-174`, step 2 `:218`, `:248`, the sizes
`:251`, `:276`, `:302`, §4 `:368`, `:371`, `:401`, `:403`, §5 `:408-409`.
The shape, steps 0 to 5, rows G1 to G16 and mutants M1 to M24 stand.

- **The seam.** `E405` decision 11 places one check in one arm; since §9 the
  `w-peer` body is `hop-table-way-any`, which takes no request and is shared
  with the route by party. The check sits in `hop-table-way`'s `w-peer m`
  branch, before that call (Step 2 `:218`): ⚑ §13, only when `m-lookup` of `joined` at the digest of `party-mark k m` answers `none` (design §17, decision 8), *said until 2026-11-22: at every `w-peer m`*; then `m-lookup` of `summaries` at the
  digest of `party-mark k m`; `some s` with
  `holdings-summary-claims s (mark-digest-get v req)` `false` answers
  `hop-table-routed none nil t`; `none`, or a claiming summary, calls
  `hop-table-way-any`. With no summary held, the canonical case under
  `holdings-summary-publish-canon` `false`, the router reads nothing more than
  one empty lookup and answers as before. `hop-table-route-party` and
  `hop-table-way-gated` read no summary.
- **The fields** (Step 1 `:171`): `(summaries (Map (MarkDigest k) (HoldingsSummary v k)))`
  and `(own-summary (Maybe (Mark v)))`, unrestricted, after `joined-gated`;
  every case of the table binds six, every built table passes five `mtip`
  and `none`. Step 0's site count counts six binders.
- **The sums and defs** (Step 2 `:248`), each sum carrying the table on every arm:
  - `HopTableSummaryR`: `hop-table-summary-heard (1 t …)`,
    `hop-table-summary-refused (why (HoldingsSummaryRead v k)) (1 t …)`,
    `hop-table-summary-unread (1 t …)` (⚑ §13, `SN20` §11). `hop-table-hear-summary`, a
    `(Party k)` P, `Bytes` and the table: first the party test, P's digest held in `peers-heard` and absent from `joined` (two `m-lookup`s), failing it answering `hop-table-summary-unread`, the table unchanged and nothing decoded; then `holdings-summary-dec` with
    `mark-digest-get k (party-mark k P)`; a non-ok read answers refused,
    the table unchanged; else the `summaries` keys listed by `m-fold`, each
    failing the same party test, absent from `peers-heard` or present in `joined`, deleted by `m-delete`; then
    P's entry put by `m-insert`, replacing any at its digest, answering heard. Every entry names a distinct party in `peers-heard`, so the count stays within `peers-heard-room` by construction and no room check is made.
    ⚑ *Said until 2026-11-22: any party's summary admitted, an entry kept while its party was in `peers-heard` or `joined`, and `hop-table-summary-full` when the count reached `peers-heard-room` (`SN20` §11, SN-57)*
  - `HopTablePublishR`: `hop-table-published (mark (Mark v)) (1 t …)`,
    `hop-table-publish-off (1 t …)`, `hop-table-publish-none (1 t …)`,
    `hop-table-publish-refused (mark (Mark v)) (1 t …)`.
    `hop-table-publish-summary`, generic in `l p B r k g` at `v` =
    `mark-crypto-form`, a `Bool` setting, a `(Party k)` the node's own and the
    table: `false`, off, nothing touched; `true`, `holdings-summary-build`
    over the node's digest and `held`'s keys listed by `m-fold` (ascending
    under `mark-digest-cmp`), `none` answering publish-none; else
    `holdings-summary-enc` into `hop-table-hold`, refused answering
    publish-refused with `own-summary` untouched, ok setting `own-summary` to
    the mark and answering published.
  - `HopTableOwnR`: `hop-table-own (mark (Maybe (Mark v))) (1 t …)`.
    `hop-table-own-summary`, the table: `own-summary` as it is.
- **Step 0 adds:** `E405`'s landed face takes the party at a second index, as
  `SN20`'s revisit has landed it (SN-51; `docs/arcs/parts/shrednet-SN20.md` §9, §10, the face
  `:361-385`; `docs/elements/catalog.md:836`): `HoldingsSummary` over `(v CryptoForm) (k CryptoForm)`,
  the marks at `v`, the party digest at `k`, no index constant of its own; `holdings-summary-build`
  from a `(MarkDigest k)` and a `(List (MarkDigest v))`; `holdings-summary-dec` from a `(MarkDigest k)`
  to a `(HoldingsSummaryRead v k)`, comparing bytes 2 to 25 with `mark-digest-bytes k` of that digest and
  parsing none, a malformed party field and another party's both `hsr-other-party`; `holdings-summary-claims`
  over a `(MarkDigest v)`. Parties sit at `k`, marks at `v`, and X2 holds the two apart, so a landed module
  at one index stops the run. ⚑ *Said until 2026-11-22: the design face bound one form to both, and a
  one-index face went back as a revisit of `SN20`; that revisit has landed (SN-51).* Re-grep §11's names, free at `bb034094` (`git grep -w` over
  tracked `.chiral`, `.prog`, `.port`, `.sh`, `.manifest`, `.profile`).
- **Probe P9**, with P1 to P8: `HopTable` with the six fields loads beside
  `E405`'s module at the two-index face, and the `w-peer` check's
  `holdings-summary-claims` call loads inside a def generic in `(0 v
  CryptoForm) (0 k CryptoForm)`. A refusal stops the run.
- **Step 3 adds:** the subject builds summaries by `E405`'s builder and
  encoder: S1 for party P over a hold lacking mark A, checked in the subject
  that it does not claim A (a false positive picks another A, pinned at
  implement time); S2 for P over a hold holding A; S3 encoded for P and fed
  to the hear under party Q; S4 for Q over a hold holding A; S5 for party J over a hold lacking A, checked as S1 is (⚑ §13). It publishes
  from a table holding two values, and computes G20's M0, the `mark-of` of `holdings-summary-enc` of `holdings-summary-build` over the node's party digest and the two values' digests in `mark-digest-cmp` order.
- **The gate adds** to Phase 180, `E405`'s router rows R1 to R7
  (`shrednet-SN20.md:517-522`) taken here, since they need the table:
  - **G17** (R1 to R3) P heard on link 1, Q heard on link 2: S1 heard for P,
    `[w-peer P, w-peer Q]` for A answers Q's adjacency with `rest` `nil`; Q
    with no summary served; S2 heard for P, the same list answers P's
    adjacency with `rest` `[w-peer Q]`; on a table with no summary held, P and Q heard on their own dialed streams, S4 heard for Q
    and none for P (⚑ §14: the summary hear's party test needs Q heard first), `[w-peer P, w-peer Q]` answers P, Q's claim moving
    nothing ahead. ⚑ §13: on a table with nothing joined and no summary held, J heard on a dialed stream `LJ` and S5 heard for J, heard; then J joined by `hop-table-read` on a route whose first link is present: `[w-peer J]` for A answers J's joined route, the denying summary skipping no declared route (`SN18` §17, `SN20` §11's R1).
  - **G18** (R4) S1 held for P: `hop-table-route-party` for P over
    `[w-peer P]` answers P's adjacency; the gated router, P joined under
    grant G, `[w-peer P]` for A under G answers the joined route.
  - **G19** (R5, R6) ⚑ §13 (`SN20` §11's R6): on G17's first table, S3 heard under party U, heard nowhere, answers `hop-table-summary-unread`, never `hsr-other-party`, nothing decoded; on G17's J table after J's join, S5 heard again for J answers `hop-table-summary-unread`. On G17's first table: S3 heard under Q refused, the read `hsr-other-party`,
    the table unchanged; S2 then S1 heard for P, S1 replacing, `[w-peer P]` for A `none`; P's link
    closed by the wake and a `hop-table-hear-peer` of a third party dropping
    P from `peers-heard` (row H), P in no `joined`: the next hear, S4 for Q,
    drops P's entry, and P heard again on a new live dialed stream (⚑ §13, the hear's dialed test), `[w-peer P]` for A answers P's adjacency, no summary read. ⚑ *Said until the re-audit: S1 then S2, and `[w-peer P]` read with P heard nowhere, which answers `none` with or without the entry*
  - **G20** (R7) `hop-table-publish-summary false` answers off,
    `hop-table-own-summary` `none`, `hop-table-held` of M0's digest `hop-table-held-none` (step 3);
    `true` answers published with M0 (`E405` decision 9, byte-identical builds), `hop-table-held` of M0's digest a hit, `w-held`
    serving M0, `hop-table-own-summary` M0; `true` again answers published with a mark other
    than M0, `held` now holding M0 and the second summary covering it (`E405` decision 13, `shrednet-SN20.md:325`),
    and `hop-table-own-summary` that mark. ⚑ *Said until the re-audit: `held`'s count read, which no def answers, and `true` again answering the same mark and holding nothing new*
- **Mutants:**

  | # | edit | breaks | red set |
  |---|---|---|---|
  | M25 | the `w-peer` check dropped | a denying summary skips nothing | G17, G19 |
  | M26 | a claiming summary moves its way to the front | a liar gains a place | G17 |
  | M27 | the check moved into `hop-table-way-any`: `hop-table-way`'s removed, and `hop-table-way-any`'s `w-peer` answering `none` whenever `summaries` holds an entry at the party's digest, the arm holding no request to test a claim against | the party route skips by a summary | G17, G18 |
  | M28 | `hop-table-way-gated`'s `w-peer` reads `summaries` | an open summary skips a gated holder | G18 |
  | M29 | the hear skips the drop of absent parties | summaries outlive their parties | G19 |
  | M30 | the publish ignores the setting | the canonical node publishes | G20 |

  M27 is the one-arm check: it holds the seam to `hop-table-way`. `E405`'s
  own P1 pins `holdings-summary-publish-canon` `false` in its phase.
- **Residue.** (1) `E405`'s SPEC takes the two-index face of Step 0 and
  cites R1 to R7 as G17 to G20 here, its own gate keeping C, D, B, P1 and
  the module's mutants; the router mutants of its design's list (reorder in
  place of skip, the gated router reading open summaries, the setting ignored
  by the publish) are M26, M28, M30 here. (2) `E402`'s signpost maker reads
  the mark through `hop-table-own-summary`; who calls it is the program that
  signs (`SN29`'s or `E402`'s caller), no change to `E402`'s SPEC, whose field
  reads `none` until then. (3) The size moves Step 2 to about 420 lines.
- **Prior art.** Squid consults a peer's digest per request when it picks a
  neighbour; the lookup site is unpinned (design §15). FD-242 pins the rest.

Status `draft`. Next: `pipeline-audit` re-audits the design at §15, then this
SPEC at §11; `E405`'s SPEC takes residue 1.

## 12. SPEC re-audit, 2026-11-22, after SN-49 and SN-51

**PASS, text-level.** No author-tier FLAG blocks the build. Read at
`82b10673` with the working tree, against the design re-audited at its §16
(SN-50) and `SN20` revisited to two indices (SN-51, `shrednet-SN20.md` §9,
§10; `docs/elements/catalog.md:836`); no probe, no compiler, no `contain.sh`.
Seven FIXes, each in place, so lines 1 to 863 keep their numbers and every
citation into them holds its line, `:795-805` among them. Owed before any edit
lands: P1 to P9, `E357`'s Q16, and step 4's measured cost.

- **Citation truth.** §11 reads in place: Step 2 `:218`, `:248`; the sizes
  `:251`, `:276`, `:302`; §4 `:368`, `:371`, `:401`, `:403`; `SN20`
  decisions 9, 11, 12, 13, 15 (`:321`, `:323-325`, `:327`) and its gate rows;
  `records/author-calls.md:817` ruled (b); `dd731632` the mint (SN-48);
  `mark-digest-bytes` generic in `l` (E385 SPEC `:230`). FIX: `E405`'s router
  rows R1 to R7 run to `:522`, where R7 sits (`:817`).
- **Code-forces honesty, the seam.** FIX, Step 0 (`:795-805`): the two-index
  face was written over `l`, which in this SPEC is the table's link form;
  `SN20`'s face and the catalog row write `v k`, the marks at `v`. Step 0 now
  takes the face as SN-51 landed it: no index constant; build from a
  `(MarkDigest k)` and a `(List (MarkDigest v))`; the decoder comparing bytes
  2 to 25 with `mark-digest-bytes k` of the expected digest and parsing none,
  a malformed field and another party's both `hsr-other-party`; claims over a
  `(MarkDigest v)`. A landed module at one index still stops the run. The rest
  of §11 agrees with it: the hear passes `mark-digest-get k (party-mark k P)`,
  a `(MarkDigest k)`, to the decoder; the refused arm carries a
  `(HoldingsSummaryRead v k)`; the `w-peer` check calls claims with
  `mark-digest-get v` of the request; the publish builds from the node's
  `(MarkDigest k)` and `held`'s `(MarkDigest v)` keys at `v` =
  `mark-crypto-form`, as `hop-table-hold` is. G19's refusal reads
  `hsr-other-party`; no line here names `hsr-party` or
  `holdings-summary-crypto-form`. §11's names re-grepped free at `82b10673`.
- **Plan sizing.** Unchanged: Steps 1 to 4 one commit each, every `lib/` and
  `prog/` step a leaf. FIX: §5's follow-on named P1 to P8 and the re-audit
  after SN-30 alone; it now names P9 and `E405` in the order (`:437-438`).
- **Gate soundness.** FIX, G11 (`:355`): the census named six sums; §11 adds
  `HopTableSummaryR`, `HopTablePublishR` and `HopTableOwnR`, nine. FIX, M27
  (`:844`): *"the check moved into `hop-table-way-any`"* has no loadable
  spelling as a claim test, since that def holds no request, and a claim over
  the party digest is a `k`-for-`v` type refusal at the subject's forms, as
  §10 found of M23. Spelled now as the one loadable move, the arm skipping on
  any held summary, which reds G18's party route and G17's claiming case,
  pinned G17, G18. FIX, G19 and M29 (`:827-831`): the last reading took
  `[w-peer P]` with P heard nowhere, which answers `none` with the entry kept
  or dropped, so M29 reddened nothing. P's last summary is now S1, the denying
  one, and P is heard again before the reading, so a kept entry skips and a
  dropped one serves; S1 replacing S2 is read where it lands, so M25 now reds
  G19 too (`:842`). FIX, G20 (`:832-837`, step 3 `:815`): *"`held`'s count"*
  is read by no def, and *"`true` again ... the same mark, nothing new"*
  contradicts `E405` decision 13: the first publish holds its summary, so the
  second builds over a larger hold and covers the first
  (`shrednet-SN20.md:325`). The off and first-on readings now test M0, the
  subject's own build of the same set, by `hop-table-held`, and the second
  publish answers another mark. M26, M28 and M30 hold their pins.
- **Residue.** Every `E#` named is minted (`E405` among them); `SN21`,
  `SN22`, `SN29`, `checker-core/CK22` and `enforcement/N54` exist.
- **Prior art.** §11's stands: Squid's per-request digest consult unpinned at
  the lookup site, FD-242 for generation and fetch. No query added; no claim
  here rests on outside practice.

**For the author.** Nothing new. Every publish leaves the earlier summary in
the hold, covered by the next, until removal from the hold lands (`E405`
decision 13); G20 now reads that.

Next: P1 to P9 at implement, after row T, `E405`'s SPEC and build among it.

⚑ *Pointer, 2026-11-22, from `E405`'s SPEC audit.* Every function of
`E405`'s face takes `(0 v CryptoForm) (0 k CryptoForm)` first, `E385`'s form,
and is called with both
(`docs/elements/specs/E405-holdings-summary-bloom-filter-over-SPEC.md` §2, its
first row; §3 Step 2). §11's calls to `holdings-summary-claims` (`:762`),
`holdings-summary-dec` (`:776-777`), `holdings-summary-build` and
`holdings-summary-enc` (`:787-790`, `:815`) are written without them; at the
build each passes the marks' form and then the party's form first, `v` and `k`,
with `v` = `mark-crypto-form` in the publish. No change to §11's shape.

## 13. ⚑ Revisit SN-55 and SN-57, 2026-11-22: a joined party never served from `peers-heard`, the hear's three tests, the summary hear's party test

**AMEND.** Two triggers, carried in one run at the session's direction since
the second is owed through the first: `SN20`'s revisit SN-57
(`docs/arcs/parts/shrednet-SN20.md` §11 `:738-811`, its list `:795-803`,
re-audited §12) answers `SN18` §17's residue 2 and names what this SPEC must
carry beside §17's list. First trigger: `SN18`'s revisit SN-55 (commit `d277c042`;
`records/shrednet.md` SN-55), design §17 (`docs/arcs/parts/shrednet-SN18.md:1368-1499`)
and its re-audit §18 (`:1501-1546`), on FD-247 (`records/findings.md:6920`).
§17 lists what this SPEC must carry (`:1452-1465`), each read against the
design's amended text before it was written here: the `w-peer` arm `:325-326`,
the hear `:348`, decision 4 `:371`, decision 8 `:375`, the gate rows `:486`,
the mutants `:493`, the size `:501`. The shape, R1, F1, G1, P-b, steps 0 to 5,
the result sums but the hear's, rows G1 to G20 but those named below, and
mutants M1 to M30 stand.

- **The `w-peer` arm** (Step 2 `:213-216`). A hit in `joined` answers its route
  when the first hop's link answers its arm and `none` when it does not;
  `peers-heard` is read only on a miss in `joined`. While a joined party's
  first link is down its way answers `none` and the fold goes on, so the
  route-of-last-resort is the next way in the list and never an announcer's
  adjacency (design decision 4; FD-247 item 4(b), PRUNSTER22:405, :832). One
  `m-lookup` of `joined` decides the branch, as before; the heard read moves
  under its `none` arm. `hop-table-route-party` takes it through
  `hop-table-way-any` with no change of its own.
- **The summary branch** (Step 2 `:218`; §11's seam `:760`). `hop-table-way`'s
  `w-peer m` reads `summaries` only when `m-lookup` of `joined` at the digest
  answers `none`, so a held summary skips a heard adjacency and never a
  declared route (design decision 8; FD-247 item 4(f)). For a joined party the
  arm calls `hop-table-way-any` directly. That def takes no lookup result and
  reads `joined` itself (§9), so a `w-peer` way reads `joined` twice, the price
  of the shared def.
- **The hear** (Step 2 `:239-242`, the sum `:189`). After row H's drop: the
  dialed test, `hop-table-dialed L` answering `true`, the record
  `node-link-stream` sets at `stream-origin-dial` and `stream-origin-redial`
  and not at `stream-origin-accept`, reading no id's range (E357 SPEC `:193`,
  `:198`, §17; ⚑ §17, *said until 2026-11-22: `L` within 1 to 65534 and the stream arm, the slot range where `node-link-stream` at `slot` `true` put a dialed stream and the local range from 65535 where an accept went, E357 SPEC `:193`, residue 2 at `:1536`; `shrednet-SN14.md:283`*); the
  first-live test, an entry at the party's digest naming `L` leaving the
  table as it is, answering heard, and one naming another id refusing; the
  one-per-link test, an `m-fold` over `peers-heard` for an entry naming `L`,
  a pure step over `I64` values (row H's limit is the table's threading, which
  this fold needs none of). Each test reads live entries alone, since the drop
  ran first and an id is never issued twice (design decision 11). The sum
  gains one arm, `hop-table-hear-refused (1 t …)`, `hop-table-hold-refused`'s
  form: each of G9's and G13's refusing readings fails one test alone, so the
  arm needs no reason field for a mutant to land. Neither refusal inserts,
  and the drop stands on every arm, as design §17 orders the tests after it
  (`:1410-1411`) and `hop-table-hear-full` already keeps it. A party heard
  again on its own live link is no insertion and answers heard, as the hold
  answers the same bytes again.
- **The summary hear** (§11 `:773-781`; `SN20` decision 12 `:324`, R1 and R6
  `:517-526`). `hop-table-hear-summary` tests the party first, its digest in
  `peers-heard` and absent from `joined`, and refuses by its own arm
  `hop-table-summary-unread`, the table unchanged and nothing decoded, so a
  summary's bytes are read only for a party this node dialed and nothing
  joined. The drop deletes every key failing the same test. Each entry then
  names a distinct party in `peers-heard`, so the count is bounded by
  `peers-heard-room` by construction and `hop-table-summary-full` is
  withdrawn, unreachable; `HopTableSummaryR` keeps three arms, and G11's nine
  sums stand.
- **The gate, extended in place.** G3 (`:334-337`): Q and R each on their own
  dialed stream, and R, joined on an absent first link and heard, answering
  `none` alone and the tether after it. G9 (`:350`): on a fresh table the
  accepted stream, a second party on a held link and a hear on the bus link
  refused, a party heard again on its own link unchanged, then the room filled
  one party per dialed link. G13 (`:360-362`): the room's drop over G9's
  table, then a party live on one link refused on another, its entry
  unchanged, and admitted on that link once its first closed. G16 (`:665`): Q
  on its own link, and R's joined-and-down reading answering the bus after
  it. G17 (`:823`): S5, a summary denying A heard for J before a read joins J,
  leaves J's route served (`SN20` R1's joined-later case). G19 (`:827`,
  `:831`): a summary under a party heard nowhere and one for J after its join
  each answer `hop-table-summary-unread` (`SN20` R6's two refusals), the first
  fed S3's bytes so a decode would answer `hsr-other-party` instead; P's new
  link a dialed stream. Step 3 gains the
  accepted stream (`:262`) and S5 (`:814`); step 4 records the descriptor peak
  (`:301`). Every earlier reading that put two parties on one link is
  rewritten, since the one-per-link test refuses it.
- **Mutants:**

  | # | edit | breaks | red set |
  |---|---|---|---|
  | M31 | `hop-table-way-any`'s `w-peer` falls through to `peers-heard` when a joined party's first link is absent | an announcer captures a party whose link dropped | G3, G16 |
  | M32 | the hear's dialed test dropped | a stranger's accepted stream, or a bus, enters `peers-heard` | G9 |
  | M33 | the hear's one-party-per-link test dropped | one link fills the room | G9 |
  | M34 | a party heard on another link replaces its live entry | a later announcer displaces a live adjacency | G13 |
  | M35 | `hop-table-way`'s summary check reads `summaries` for a joined party | a heard summary skips a declared route | G17 |
  | M36 | `hop-table-hear-summary`'s party test dropped | a stranger's or a joined party's summary held | G19 |

  M35 and M36 are `SN20` §11's two mutants (`:526`; E405 SPEC `:577`). M5 keeps G3, G16. M9's drop skipped also leaves P's dead entry standing in
  G13's last reading, which the first-live test then refuses, and in G19,
  where P's summary outlives its entry and denies A (§14), so M9 pins G13, G19.
- **Step 0 adds:** `git grep -w hop-table-hear-refused hop-table-summary-unread`
  over tracked `.chiral`, `.prog`, `.port`, `.sh`, `.manifest`, `.profile`
  answers this element alone (row P, free at `31f2739b`).
- **Size.** About 45 lines, design §17's, the summary hear's test trading
  for its room check: Step 2 to about 440 (`:251`), Step 3 to about 405
  (`:276`), the judge to about 310 (`:302`).
- **Residue.**
  1. Design §17 residue 1: a joined route over a dialed stream stays down after
     a drop until the table is rebuilt; G3's and G16's R readings pin that
     denial. A stream relink beside `SN29`'s tether relink is unhomed.
  2. Design §17 residue 2 is `SN20`'s SN-57, carried above. `SN18` §15's hear
     def text (`shrednet-SN18.md:1228-1236`) still admits any party's summary
     under a room check; this SPEC follows `SN20` §11, the later settled
     design, and the line in `SN18` is owed by its own revisit.
  3. `SN33`'s key binding may admit a heard adjacency and a summary check for
     a joined party in place (design decisions 4, 8); nothing here pre-builds it.
  4. The catalog and ledger rows (`docs/elements/catalog.md:812`,
     `docs/elements/ledger.md:634`) name `peers-heard` and the hear without
     its admission rule; the ledger row is rewritten at Step 5.
- **Prior art.** FD-247 pins the behaviour: libp2p keeps a disconnected peer
  and reconnects (PRUNSTER22:1253-1254), admits to its table only a peer that
  answered its own query (KADDHTGO:608), caps entries per source
  (PRUNSTER22:1291), and Kademlia keeps the live old contact (KADEMLIA02:193).
  `SN20` §11 adds Squid's per-peer digest fetch (`SQPEERDIG:242`, under FD-242 as `SN20` §9 reads it).
  This stage's forks are the tree's own: one refusal arm, on `hop-table-hold`'s
  pattern, and the drop kept on a refusal, on `hop-table-hear-full`'s. No
  query added.

Next: `pipeline-audit` at SPEC level on this section.

## 14. SPEC re-audit, 2026-11-22, after SN-55 and SN-57

**PASS, text-level.** No author-tier FLAG blocks the build; status `:6` stays
`audited`. Read at `31f2739b` with the working tree, against `SN18` re-audited
at its §18 (SN-55) and `SN20` at its §12 (SN-57); no probe, no compiler, no
`contain.sh`. Four FIXes, each in place, so lines 1 to 939 keep their count and every citation
into them holds its line. Owed before any edit lands: P1 to P9, `E357`'s Q16,
and step 4's measured cost, now with the descriptor peak.

- **Citation truth.** §13 reads in place: design §17 `:1368-1499`, its list
  `:1452-1465`, the tests after the drop `:1410-1411`, the arm `:325-326`, the
  hear `:348`, decisions 4 and 8 `:371`, `:375`, §6 `:486`, `:493`, `:501`,
  §18 `:1501-1546`; FD-247 (`records/findings.md:6920`) carrying
  PRUNSTER22:405, :832, :1253-1254, :1291, KADDHTGO:608, KADEMLIA02:193;
  `node-link-stream` at `slot` `true` and `false` (E357 SPEC `:193`; ⚑ §17: since SN-75 the maker takes a `StreamOrigin` and the hear reads `hop-table-dialed`, `:198`, §17, re-read at §18) and the
  accept's call at `false` (`:1536`; `shrednet-SN14.md:283`); `hop-table-link`'s
  arms (row C); `m-fold`'s pure step (`lib/prelude/map.chiral:163`); the
  catalog and ledger rows (`docs/elements/catalog.md:812`,
  `docs/elements/ledger.md:634`). Each in-place line §13 names carries the
  change it names: `:22`, `:42`, `:79`, `:189`, `:213-218`, `:239-242`, `:251`,
  `:262`, `:276`, `:301-302`, `:334-337`, `:350`, `:360-362`, `:368`, `:401`,
  `:437`, `:665`, `:760`, `:773-781`, `:814`, `:821-823`, `:827`, `:831`.
  `SN20` §11 (`shrednet-SN20.md:738-811`), its list `:795-803`, decision 12
  `:324`, R1 and R6 `:517-526`, the mutants `:526`, and E405 SPEC `:577`
  leaving M35 and M36's numbers to this revisit; `SN18` §15's hear def
  `:1228-1236`.
- **Code-forces honesty.** The summary hear's party test is two `m-lookup`s
  over unrestricted fields before the decode, and its drop the `m-fold` and
  `m-delete` §11 already uses, now under that test. The hear's three tests need nothing §2 did not
  open: `hop-table-link` for the arm (row C), the id's range from `E357`'s two
  counters (row A), `m-lookup` and a pure `m-fold` over `I64` values (rows D
  and H). The joined test in two arms reads an unrestricted field, as the
  arms already did. FIX: §13 gave the arm's second read of `joined` as forced
  by row G's ω seat; `joined` is an unrestricted field, and the second read is
  forced by `hop-table-way-any` taking no lookup result, which §13 now says.
- **Plan sizing.** Unchanged: Steps 1 to 4 one commit each, Step 2 about 440
  lines, every `lib/` and `prog/` step a leaf under the build rule.
- **Gate soundness.** Each of M31 to M36 turns one reading red, each refusing
  reading of G9 and G13 failing one test alone: M31 G3's and G16's R
  readings; M32 G9's accepted-stream and bus readings; M33 G9's `L1` second
  party; M34 G13's `L2` reading; M35 G17's J reading; M36 both of G19's
  unread readings, U's decoding to `hsr-other-party` and J's admitted. The
  drop's joined half has no mutant that answers differently through the face,
  as `SN20` §11 says; it shares the test M36 removes. M5, M14, M27 and M29 hold
  their pins (M27's skip on any summary also turns J's reading, inside G17).
  FIX: M9's red set read G13; since §12 rewrote G19, a skipped drop keeps P in
  `peers-heard`, so `hop-table-hear-summary` keeps S1 and `[w-peer P]` for A
  answers `none`, red G19 too; pinned G13, G19 (`:386`), §13's note with it.
  FIX: G9, G13 and G17's J reading each said *"a fresh table"*, which names no
  links for `L1`, `L2` or the bus to be present on; each now reads a table
  with nothing heard (or nothing joined) holding the subject's links
  (`:350`, `:361`, `:823`).
  FIX: G17's second table heard S4 for Q with Q heard nowhere, which the
  summary hear's party test now refuses; P and Q are heard on their own
  dialed streams first (`:821-822`).
- **Residue.** Every `E#` named is minted; `SN20`, `SN29` and `SN33` exist
  as roster rows. `SN18` §15's hear text still states the room check and any
  party admitted; owed by `SN18`'s own revisit (§13 residue 2).
- **Prior art.** §13's stands: FD-247 for the behaviour, the tree's own
  `hop-table-hold-refused` and `hop-table-hear-full` for the two SPEC forks.
  No query added.

**For the author.** Nothing new. G9 and G13 now open about 260 stream links
in one subject, measured at step 4.

Next: P1 to P9 at implement, after row T.

## 15. ⚑ Revisit SN-62, 2026-11-22: the record of a way whose give failed `mark-check`

**AMEND.** Trigger: `SN18`'s revisit SN-62 (`records/shrednet.md` SN-62),
design §19 (`docs/arcs/parts/shrednet-SN18.md:1553-1795`) and its re-audit §20
(`:1797-1849`), on `SN17`'s SN-60 (`records/shrednet.md:548`). §19's list
(`:1764-1767`) was read against the design's text before it was written here:
items 1 to 6 (`:1569-1671`), the face (`:1673-1706`), the gate rows
(`:1708-1730`), the mutants (`:1732-1740`), and the in-place lines `:312`,
`:329`, `:355`, `:369`, `:371`, `:378`, `:406`, `:486`, `:493`, `:501`. The
shape, R1, F1, G1, P-b, steps 0 to 5, rows G1 to G20 and mutants M1 to M36
stand. Written in place above, lines held at 1128: `:22`, `:36`, row B `:65`,
row P `:79`, the constraints `:85`, Step 1 `:162`, `:171`, `:174`, Step 2
`:190`, `:191`, `:193`, `:216`, `:218`, `:223`, `:248`, the sizes `:251`,
`:276`, `:302`, G11 `:356`, §4 `:368`, `:401`, §5 `:437`.

- **The field and the data** (Step 1 `:171`, Step 2 `:191`):
  `(failed-links (Map I64 (HopFailed v)))`, unrestricted, after
  `own-summary`, keyed under `i64-cmp` (`lib/prelude/ord.chiral:16`), which
  `prelude/map` imports (`lib/prelude/map.chiral:11`); Step 0 confirms it
  reaches `hop-table.chiral`, else Step 1 adds `(import "prelude/ord")`.
  `(data HopFailed ((v CryptoForm)) (hop-failed-all) (hop-failed-marks (marks (Map (MarkDigest v) Unit))))`,
  `v` first, the mark part, as row R requires (⚑ §19: and `(hop-failed-views (views (Map I64 Unit)))`, view ids under `i64-cmp`). Every case of the table binds
  seven (row B), and every built table passes six `mtip` and `none`.
- **`hop-route-failed`**, `(0 r CryptoForm) (0 v CryptoForm)`, a
  `(Map I64 (HopFailed v))`, a `(Maybe (MarkDigest v))` and a
  `(Route (Hop r))`, to `Bool`, pure: `route-next` of the route; a first hop
  `hop-held` `false`; else `m-lookup` under `i64-cmp` at the hop's link:
  `none` `false`, `hop-failed-all` `true`, `hop-failed-marks s` `true` only
  when the digest is `some d` and `m-lookup` of `d` in `s` under
  `(mark-digest-cmp v)` hits; ⚑ §19: `hop-failed-views` `false`. It reads an unrestricted field the per-way
  helpers already case, so it threads nothing (row G).
- **The three per-way helpers** (Step 2 `:216`, `:218`, `:223`).
  `hop-table-way-any` tests each route it would answer with `none`: the
  joined route's hit, the heard adjacency, `w-bus`, `w-tether`; a recorded
  route answers `hop-table-routed none nil t`, and a joined party's recorded
  route answers so on the joined branch, so `peers-heard` stays unread
  (design decision 4). `hop-table-way` tests a `some` from
  `hop-table-way-any` with `some (mark-digest-get v req)`; `w-held` is not
  tested, a `hop-held` route never being recorded. `hop-table-way-gated`
  tests the pair's route with the request's digest. `hop-table-route-party`
  calls `hop-table-way-any` alone, so it reads link-wide records and no set
  (design §19, the face).
- **`hop-table-fail`** (Step 2 `:248`), generic in the seven, a `(Mark v)`,
  a `(Route (Hop r))` and the table, answering `HopTableFailR` (`:190`) (⚑ §19: an `I64` view after the route, its two tests after step 2, the drop of closed views in step 3, a bus's record in step 4):
  1. a first hop `hop-held` answers `hop-table-fail-none`, the table
     unchanged;
  2. `hop-table-link` of the first hop's link (row C): `hop-table-link-none`,
     or an arm other than the hop's (`hop-peer` the stream arm, `hop-tether`
     the tether arm, `hop-bus` the bus arm), answers `hop-table-fail-none`,
     unchanged;
  3. the drop, row H's form over `failed-links`: its keys listed by `m-fold`
     into a `(List I64)`, then a recursion threading the table through
     `hop-table-link`, deleting by `m-delete` every key answering
     `hop-table-link-none`; every later arm keeps the drop;
  4. the kind, by `route-next` of the onward: a one-step `hop-peer` or
     `hop-tether` route is link-wide; a `hop-bus` route or any route with an
     onward hop is for the asked mark, `mark-digest-get v` of the mark; ⚑ §19: a `hop-bus` route records the view in `hop-failed-views`, and only a route with an onward hop takes the mark (*said until 2026-11-23: a bus for the asked mark*);
  5. already held: the link `hop-failed-all`, or for a set the digest in it,
     answers `hop-table-fail-recorded`, nothing added;
  6. the count of live records, an `m-fold` summing one per
     `hop-failed-all` and the size of each set (a nested `m-fold`, the map
     having no size reader, row D); a record that adds one at a count of
     `hop-fail-room` answers `hop-table-fail-full`; a link-wide record over a
     link holding a set adds one and frees the set's size, so it is refused
     only when the count less that size is at the room;
  7. else `m-insert` at the link, `hop-failed-all` or the set with the digest
     added (`mtip` to start), answering `hop-table-fail-recorded`.
- **Step 0 adds:** `git grep -w` over tracked `.chiral`, `.prog`, `.port`,
  `.sh`, `.manifest`, `.profile` for `HopFailed`, `hop-failed-all`,
  `hop-failed-marks`, `failed-links`, `hop-fail-room`, `hop-route-failed`,
  `hop-table-fail`, `HopTableFailR`, `hop-table-fail-recorded`,
  `hop-table-fail-none`, `hop-table-fail-full` (⚑ §19: and `hop-failed-views`, `hop-table-view-failed`, `HopTableViewFailedR`, `hop-table-view-failed-read`) answers this element alone
  (each free at `a5c4f36c`; `failed` alone is a constructor in
  `prog/prapanca/manas.chiral:24`, and the field takes the compound name);
  `i64-cmp`'s reach as above.
- **Step 3 adds** (the subject): tables T21 to T25, each with nothing
  recorded and holding the subject's links; dialed streams L1 to L7 by
  `E357`'s maker at `stream-origin-dial` (⚑ §17, *said until 2026-11-22: at `slot` `true`*); the tether 4 and the bus 6 of G3 and G2;
  marks A, B, C of three values, and M1 to M256 by `mark-of` of 256 distinct
  byte strings built in a loop, each asked over a route alone, no value
  held; party G joined under grant g1 by `hop-table-join-gated`. Every
  route of two hops here is `[hop-peer Lx, hop-peer 9]`, the onward id in the
  next node's space and unchecked locally (decision 11), one pair `(2048 8)`,
  so no reading leans on the read of a mixed route. Every
  `hop-table-fail` answer and every route answer is printed.
- **The gate adds** to Phase 180:
  - **G21** (T21) P heard on L1, Q joined on `[hop-peer L1, hop-peer 9]`:
    `hop-table-fail` of A over `(route-of (hop-peer L1) nil)` recorded;
    `[w-peer P]` for A `none`, for B `none`; `[w-peer P, w-tether 4]` for B
    the one-step tether, `rest` `nil`; `[w-peer Q]` for B `none`; the same
    fail again recorded; then A over `(route-of (hop-tether 4) nil)`
    recorded and `[w-tether 4]` for B `none`.
  - **G22** (T22) Q joined on `[hop-peer L2, hop-peer 9]`: A over
    `(route-of (hop-bus 6) nil)` recorded, `[w-bus 6]` for A `none` and for B
    the bus; A over Q's route recorded, `[w-peer Q]` for A `none`,
    `[w-peer Q, w-tether 4]` for A the tether with `rest` `nil`, `[w-peer Q]`
    for B Q's route; B over `(route-of (hop-peer L2) nil)` recorded and
    `[w-peer Q]` for C `none`. ⚑ §19: the bus readings move to G26 at T26, the table holding live views; here A over `(route-of (hop-bus 6) nil)` with view 0 answers `hop-table-fail-none`, and `[w-bus 6]` serves A and B; every other fail here passes view 0.
  - **G23** (T23) R joined on `[hop-peer L3]` and heard on L4, S joined on
    `[hop-peer L5, hop-peer 9]`, G joined under g1 on `[hop-peer L6]`: A
    over R's route recorded, `[w-peer R]` for B `none`, never
    `(route-of (hop-peer L4) nil)`; `hop-table-route-party` for R over
    `[w-peer R, w-bus 6]` the bus with `rest` `nil`; A over S's route
    recorded, `hop-table-route-party` for S over `[w-peer S]` S's route; the
    gated router under g1, `[w-peer G]` for A, G's route; A over it recorded,
    and `[w-peer G]` for B under g1 `none`.
  - **G24** (T24) P heard on L1: A over `(route-of hop-held nil)`, over
    `(route-of (hop-peer 900) nil)` (no such link), and over
    `(route-of (hop-tether L1) nil)` (L1 a stream) each
    `hop-table-fail-none`; `[w-peer P]` for A then answers
    `(route-of (hop-peer L1) nil)`.
  - **G25** (T25) P heard on L1, Q joined on `[hop-peer L2, hop-peer 9]`:
    A over `(route-of (hop-peer L1) nil)` recorded; M1 to M255 over Q's
    route each recorded, 256 live records; M256 over Q's route
    `hop-table-fail-full`; `[w-peer P]` for A `none`, L1 the least key; L2
    closed by the wake (Step 3's close, E357 SPEC `:214`); A over
    `(route-of (hop-bus 6) nil)` recorded, the drop having removed L2's 255 (⚑ §19: A over `(route-of (hop-peer L3) nil)`, view 0, a bus fail needing a live view);
    X heard on a new dialed L7, `[w-peer X]` for A
    `(route-of (hop-peer L7) nil)`.
- **Mutants:**

  | # | edit | breaks | red set |
  |---|---|---|---|
  | M37 | `hop-table-way-any` skips `hop-route-failed` | the route by party reaches a liar's link | G23 |
  | M38 | `hop-table-way` skips `hop-route-failed` | a value served again on the bus or route that failed it | G22 |
  | M39 | a one-step stream or tether route recorded for its mark alone | a sole sender asked again for every other value | G21, G22, G23 |
  | M40 | a route with an onward hop recorded link-wide | a far holder denies the neighbour every value | G22, G23, G25 |
  | M41 | a `hop-bus` route recorded link-wide (⚑ §19: or for the asked mark, by its link and no view) | one member's lie denies the bus every value | G22 (⚑ §19: G26; T22's bus fail passes view 0 and is refused first) |
  | M42 | `hop-table-way-any` reads `peers-heard` for a joined party whose route is recorded | an announcer captures a party whose route failed | G23 |
  | M43 | `hop-table-way-gated` skips `hop-route-failed` | a gated liar asked again | G23 |
  | M44 | `hop-table-fail` skips the drop of closed links' records | closed links fill the room | G25 |
  | M45 | `hop-table-fail` skips the room test | `failed-links` unbounded | G25 |
  | M46 | a full room deletes its least key and records | a filled room flushes a liar's record | G25 |
  | M47 | a route on an absent link recorded | a record no link can carry, counted | G24 |

  Each pin was traced through every reading: M37 leaves the open router's
  denial in place, since `hop-table-way`'s test with a digest reads a
  link-wide entry too, so only G23's party readings turn; M39 turns G21's B
  reading, G22's C reading after the one-step fail on L2, and G23's R and G
  readings for B, and leaves G25's A reading `none`; M40 turns G22's B
  reading of Q, G23's party reading of S, and G25's M256, which answers
  recorded on a link already link-wide; M42 turns both of G23's R readings,
  the adjacency on L4 passing the test. M9, M14 and M31 hold their pins: no
  G21 to G25 reading fills the heard room, closes a heard link, or joins a
  party on an absent first link. M5 and M2 gain rows here, §16.
- **Size.** About 70 lines in `hop-table.chiral`, 60 in the subject, 35 in
  the judge: Step 2 to about 510 (`:251`), Step 3 to about 465 (`:276`), the
  judge to about 345 (`:302`). The 256 fails each count the room by a nested
  fold, about 33,000 map steps in all, inside step 4's measured run.
- **Residue.**
  1. `E403`'s `hop-table-relink` (E403 SPEC `:533-536`) binds a seventh field
     and passes it through; a record follows no relink (design §19 item 3),
     so it rewrites nothing in `failed-links`. Its binder count moves with
     this face, which its step 0 reads.
  2. `SN50`, designed now by another run: a relink of a dialed stream
     likewise rewrites no record. Named as the seam; nothing here builds it.
  3. The program that calls `hop-table-fail` on `E391`'s `mc-mismatch` is the
     asker's caller (`shrednet-SN17.md:246`); `E391`'s SPEC (`:986`) and
     `SN17` (`:1336`) say *"the way"* and *"the mark it routed"*, where the
     face takes the mark and the route `HopTableRouted` answered (design §19
     residue 1).
  4. The catalog and ledger rows (`docs/elements/catalog.md:812`,
     `docs/elements/ledger.md:634`) name no record; the ledger row is
     rewritten at Step 5.
- **Prior art.** Design §19's: libtorrent's sole-sender ban and its
  persistence (FD-249's pin, LTTORRENT:4771-4774, :4863-4864, :7352-7354),
  departed from at the relink; Kademlia's live old contact for the full room
  (KADEMLIA02:193, FD-247). This stage's forks are the tree's own: one more
  arm-free test on row H's drop, and a count by fold on row D's map. No query
  added.

Next: `pipeline-audit` at SPEC level on this section.

## 16. SPEC re-audit, 2026-11-22, after SN-62

**PASS, text-level.** No author-tier FLAG blocks the build; status `:6` stays
`audited`. Read at `a5c4f36c` with the working tree, against `SN18`
re-audited at its §20; no probe, no compiler, no `contain.sh`. Six FIXes, each
in place, so lines 1 to 1128 keep their count and every citation into them
holds its line. Owed before any edit lands: P1 to P9, `E357`'s Q16, and step
4's measured cost.

- **Citation truth.** §15 reads in place: design §19 `:1553-1795`, its list
  `:1764-1767`, items `:1569-1671`, the face `:1673-1706`, the mutants
  `:1732-1740`, §20 `:1797-1849`; SN-60 `records/shrednet.md:548`; E403 SPEC
  `:533-536` (*"every other field passed through"*); `i64-cmp`
  (`lib/prelude/ord.chiral:16`) and `prelude/map`'s import of `prelude/ord`
  (`lib/prelude/map.chiral:11`); `m-delete` (`:146`); `route-next`
  (`lib/prelude/route.chiral:28`); the `failed` constructor
  (`prog/prapanca/manas.chiral:24`); `SN17` `:246`, `:1336`; E391 SPEC
  `:986`; the catalog and ledger rows `:812`, `:634`; LTTORRENT:4771-4774,
  :4863-4864, :7352-7354; KADEMLIA02:193. Each in-place line §15 names
  carries its change. FIX: the gate rows' span read `:1708-1731`, one past
  the last row; `:1708-1730`.
- **Code-forces honesty.** The record needs nothing §2 did not open:
  `hop-table-link` for the arm (row C), row H's list-then-thread for the drop,
  `m-lookup`, `m-insert`, `m-delete` and a pure `m-fold` (row D, no size
  reader, so the count is a fold), `route-next` for the first hop and the
  onward, and an unrestricted field the per-way helpers already case (row G).
  `hop-route-failed` is pure because `failed-links` is unrestricted. FIX: the
  two-hop routes of G21 to G25 read `[hop-peer Lx, hop-tether 4]`, a mixed
  route, so their joins leaned on the read of a mixed route that M8 refuses;
  each is now `[hop-peer Lx, hop-peer 9]`, one pair, and Step 3 says why.
- **Plan sizing.** Unchanged: Steps 1 to 4 one commit each, Step 2 about 510
  lines, every `lib/` and `prog/` step a leaf under the build rule.
- **Gate soundness.** Every new row has a mutant: G21 M39, G22 M38, M40,
  M41, G23 M37, M42, M43, G24 M47, G25 M44 to M46; each pin traced through
  every reading of G21 to G25. Tracing the older mutants through the new rows
  turned four pins, two of them already short before this revisit:
  FIX: M5, heard ahead of joined, serves R's adjacency on L4 in G23, where R
  is joined and heard; pinned G3, G16, G23 (`:382`).
  FIX: M2, `rest` keeping the server, turns every reading that names `rest`
  `nil` after a serving last way: G21's, G22's and G23's, and §13's G3 R
  reading, G16's R and P readings and G17's first, which its pin of G4 alone
  missed; pinned G3, G4, G16, G17, G21, G22, G23 (`:379`). A row whose printed
  line carries `rest` though this text names none turns too, and the
  implement run pins that from the subject's print, the reason written here.
  FIX: M1, the last serving way kept, turns G16's
  `[w-peer Q, w-peer P, w-bus 6]` and G17's `[w-peer P, w-peer Q]` with S2,
  each with two serving ways; pinned G4, G16, G17 (`:378`).
  FIX: M8, a mixed route refused, refuses G3's and G16's joins on
  `[hop-peer 1, hop-tether 4]`, so P and Q fall to their adjacencies; pinned
  G3, G8, G16 (`:385`). The routes of G6, G17 and G18 are the subject's to
  pick and M8 reaches them only if one mixes pairs.
- **Residue.** Every `E#` named is minted; `SN30`, `SN33` and `SN50` exist
  as roster rows (`docs/arcs/shrednet-arc.md:198`, `:201`, `:218`). `E403`'s
  binder and `SN50`'s seam are named for their own stages.
- **Prior art.** §15's stands: design §19's FD-249 and FD-247 pins, and the
  tree's own drop and fold for this stage's forks. No query added.

**For the author.** Nothing new. One reading of the design is the session's
by principle and open to a veto: a record ends with its link and does not
follow a tether across `SN29`'s relink (design §19 item 3), where libtorrent
keeps an address banned.

Next: P1 to P9 at implement, after row T.

## 17. ⚑ Revisit SN-75, 2026-11-22: the hear's dialed test reads `hop-table-dialed`

**AMEND.** Trigger: `E357`'s revisit SN-75 (`records/shrednet.md:683`), E357
SPEC §17 and its re-audit §18
(`docs/elements/specs/E357-connection-type-over-hop-table-SPEC.md:1683-1884`),
and design §21 with its re-audit §22
(`docs/arcs/parts/shrednet-SN18.md:1851-1941`, `:1943-1980`). A relinked
dialed stream takes the local range (`shrednet-SN50.md:277`), so the dialed
test as written refused a party on a stream this node redialed. E357 SPEC §17
gives `nl-stream` a `dialed` record set by `node-link-stream`'s
`StreamOrigin` (`:186`, `:193`) and adds `hop-table-dialed`, generic in
`B r v k g`, a link id and the table, answering `HopTableDialedR`'s one arm
`hop-table-dialed-read (dialed Bool) (1 t …)`: `true` only for a live
`nl-stream` of that id recording `true`, reading no id's range (`:198`).
Design §21's list (`:1919-1925`) was read against this SPEC before it was
written here. The shape, R1, F1, G1, P-b, steps 0 to 5, rows G1 to G25 but
G9, and mutants M1 to M47 stand. Written in place above, lines held at 1365:
`:22`, Step 0 `:121`, Step 2 `:240`, Step 3 `:262`, G9 `:350`, `:368`, §4
`:401`, §13's reason `:974-977`, §14's citation `:1077`, §15's subject
`:1207`.

- **The hear** (Step 2 `:240`). After row H's drop, the dialed test is one
  call, `hop-table-dialed L`, the table taken from its one arm and the hear
  going on when it carries `true`, else `hop-table-hear-refused`. The id's
  range test and `hop-table-link L`'s stream-arm test retire together:
  `hop-table-dialed` answers `false` for a tether, a bus, an accepted stream,
  an id 0 or below and a closed link (`:198`), so the refusals G9 pins for the
  accepted stream and the bus link stand on the one call. The first-live and
  one-per-link tests, the room test and the drop are untouched. The hear sits
  in `hop-table.chiral` beside `hop-table-dialed`, so nothing is imported.
- **The base check** (Step 0 `:121`): `hop-table-dialed`, its sum and
  `StreamOrigin`'s three arms are confirmed at the build's HEAD, or the run
  stops. They land with `E357`'s Step 1 as its §17 amends it; row T already
  orders `E357` first, and `E357`'s Q20 is owed before that step.
- **The subject** (Step 3 `:262`). Stream links are made at
  `stream-origin-dial` from `next-link` at 1, tethers at `slot` `true` (the
  tether maker keeps `slot`, E357 SPEC §17); the accepted stream at
  `stream-origin-accept`, 65535; then one at `stream-origin-redial`, 65536,
  for G9's `LR`. Over a socketpair the maker cannot tell a dial from an
  accept, so the origin is the subject's word, E357 SPEC §17's named limit,
  and the gate reads what the hear does with the record. §15's L1 to L7
  (`:1207`) are made at `stream-origin-dial`; their ids hold.
- **G9** (`:350`): W heard on `LR` is heard, and `[w-peer W]` answers
  `(route-of (hop-peer LR) nil)`, the `w-peer` arm's present-stream test
  (Step 2 `:215`) passing for a local id. The fill is 254 parties more, so the
  room is still full at 256 and the 257th still refused; G13's readings over
  G9's full table hold.

**Mutant.**

| # | edit | breaks | red set |
|---|---|---|---|
| M48 | the hear's dialed test reads `L` within 1 to 65534 and `hop-table-link L`'s stream arm again | a party on a stream this node redialed refused | G9 |

M48 turns only W's two readings: X's stream is in the local range and Z's
link is a bus, so both stay refused, and every other hear in the gate is on a
stream made at `stream-origin-dial`, in the slot range, which both tests
admit. M32 (the test dropped) holds G9 through X and Z. M14, M33 and M9 hold
their pins: W adds one live entry that the fill's count absorbs. A wrong
record set by the maker or read by `hop-table-dialed` is `E357`'s M59 to M63,
red in its P10.

- **Size.** Step 2 about level, one call for two tests; Step 3 about 4 lines
  more; the judge about 3. The sizes `:251`, `:276`, `:302` hold within their
  rounding.
- **Residue.** `E379`'s and `E397`'s SPECs took the origins by SN-76
  (`records/shrednet.md:692`), and `E408`'s takes them by its own (E357 SPEC
  §17 items 3 to 5); the census of the files naming
  the two dial origins is `E408`'s SPEC's. The catalog row
  (`docs/elements/catalog.md:812`) names no test spelling and stays.
- **Prior art.** go-libp2p keeps a connection's direction from the caller
  that made it (LP2PSWARM:367, :378; LP2PSWDIAL:616; FD-248) and its DHT
  admits only queried peers (KADDHTGO:608-609; FD-247), which design §21
  cites; this stage forks nothing new. No query added; Tor's channel
  direction stays owed, cited for no claim.

Next: `pipeline-audit` at SPEC level on this section.

## 18. SPEC re-audit, 2026-11-22, after SN-75

**PASS, text-level.** No author-tier FLAG; status `:6` stays `audited`. Read
against design §21 re-audited at its §22 and E357 SPEC §17 re-audited at its
§18; no probe, no compiler, no `contain.sh`, no `pack.py` bundle. Lines 1 to
1365 keep their count, so every citation into them holds its line.

- **Citation truth.** §17 reads in place: SN-75 `records/shrednet.md:683`,
  SN-76 `:692`; E357 SPEC `:186` (`(dialed Bool)` after `id`, and `StreamOrigin`), `:193`
  (the stream maker's origin), `:198` (`hop-table-dialed`, `false` for a
  tether, a bus, no such link), `:1683-1884`; design §21 `:1851-1941`, its
  list `:1919-1925`, §22 `:1943-1980`; `shrednet-SN50.md:277`; this SPEC's
  Step 2 `:215` (the `w-peer` arm's stream test), the sizes `:251`, `:276`,
  `:302`; LP2PSWARM:367, :378, LP2PSWDIAL:616, KADDHTGO:608-609. Each in-place
  line §17 names carries its change.
- **Code-forces honesty.** The hear needs one target §2 did not open,
  `hop-table-dialed`, which is E357 SPEC text, not built: no
  `lib/protocol/shrednet/` exists and no `.chiral` file names it (grepped).
  Step 0 now confirms it, as it confirms `hop-table-link`. No shape was
  re-decided: A2, the three arms and the query are SN50's and E357's.
- **Plan sizing.** Unchanged: Steps 1 to 4 one commit each, every `lib/` and
  `prog/` step a leaf under the build rule.
- **Gate soundness.** G9's new readings have a mutant, M48, traced through
  every hear in the gate: only W's readings turn. M32, M33, M14 and M9 traced
  through the added stream and party hold their pins.
- **Residue.** Every `E#` named is minted: `E357`, `E379`, `E397`, `E403`,
  `E408`.
- **Prior art.** §17's stands, design §21's pins; no fork at this stage.

No FIX, no FLAG. Owed before any edit lands: P1 to P9, `E357`'s Q16 and Q20,
and step 4's measured cost.

Next: P1 to P9 at implement, after row T.

## 19. ⚑ Revisit SN-80, 2026-11-23: a bus record keyed by the answering view

**AMEND.** Trigger: the ruling at `records/author-calls.md:833`, read as (b)
carried in full, and FD-258 (`records/findings.md:7076`), through design §23
(`docs/arcs/parts/shrednet-SN18.md:1982-2195`) and its re-audit §24
(`:2197-2239`). A bus member writes only its own pool (`E349` SPEC `:20-21`;
E357 SPEC `:1257-1260`) and `Heard` names its view in `peer` (E357 SPEC
`:189`), so a bus record is keyed by the bus link and the answering view,
for every mark, and ends with that view. Design §23's list (`:2179-2182`) was
read against this SPEC before it was written here: items 1 to 6
(`:2004-2079`), the face (`:2081-2104`), the owed list (`:2106-2135`), the
gate rows and mutants (`:2137-2154`). The shape, R1, F1, G1, P-b, steps 0 to
5, rows G1 to G25 and mutants M1 to M48 stand, but for the readings named
here. Written in place above, lines held at 1477: the frontmatter `:7`,
`:22`, `:36`, Step 2 `:190`, `:191`, `:248`, G11 `:356`, §15's data `:1151`,
`hop-route-failed` `:1159`, `hop-table-fail` `:1173`, its step 4 `:1186`,
Step 0's names `:1201`, G22 `:1227`, G25 `:1246`, M41 `:1257`.

- **The data and the sum** (Step 2 `:190`, `:191`). `HopFailed` gains
  `(hop-failed-views (views (Map I64 Unit)))`, view ids under `i64-cmp`, which
  §15 already reaches. `HopTableViewFailedR`, `v`'s seven after `l`, one arm
  `(hop-table-view-failed-read (failed Bool) (1 t (HopTable l p B r v k g)))`,
  `ConnectionSkeletonR`'s one-arm form as `HopTableDialedR` takes it (E357
  SPEC `:192`).
- **`hop-route-failed`** answers `false` for `hop-failed-views`, so none of
  the three routers denies a bus by a view record and `w-bus b` serves as §5
  of the design has it.
- **`hop-table-fail`** takes `(view I64)` after the route. Steps 1 and 2 hold.
  Then, new, step 2b: a `hop-bus` first hop goes on only when
  `hop-table-view-live` of the link and the view answers `true`; a
  `hop-peer` or `hop-tether` first hop only when the view is 0; else
  `hop-table-fail-none`, the table unchanged. Step 3's drop, after closed
  links, rewrites each `hop-failed-views` entry by the same list-then-thread
  form (row H): its view ids listed by `m-fold`, each threaded through
  `hop-table-view-live` at the entry's link, a closed one deleted by
  `m-delete`, an emptied set's entry deleted. Step 4: a `hop-bus` route
  records the view. Step 5: the view already in its link's set answers
  `hop-table-fail-recorded`. Step 6 counts one per view, a set's size by the
  same nested `m-fold`. Step 7 inserts the view into the link's set, `mtip`
  to start.
- **`hop-table-view-failed`**, generic in the seven, a bus link id, a view id
  and the table: `m-lookup` of the link in `failed-links` under `i64-cmp`;
  `true` only for `hop-failed-views` whose set holds the view; the table
  rebuilt into the one arm. It reads an unrestricted field and walks no link.
- **Step 0 adds:** `hop-table-view-live`, generic in `B r v k g`, a bus link
  id, a view id and the table, answering `true` only for a `pv-live` view of
  that id on a live `nl-bus` of that id, and a view-id issue that never
  repeats in the table's life, each confirmed in `E357`'s SPEC and at the
  build's HEAD, or the run stops. Neither is in E357's SPEC today (`:187`
  names a `pv-pending` `id` and no issue rule; `:188` cases `buses` in no def
  but `node-link-bus`'s cons): design §23 owed item 1, `E357`'s revisit. Row
  T already orders `E357` first. The four new names join Step 0's grep.
- **Step 1 adds P10**, measure-first under `tools/contain/contain.sh`: in one
  process, two member tables, each `pool-bus-open`ed, joined to the subject
  table's bus over two socketpairs by `bus-offer` both ways and
  `pool-bus-step` on each side, reach `pv-live` on the subject's side; a
  frame one member's bus carries reaches the subject's `heard` with `peer`
  its view's id. A refusal stops the run, a `revisit` with this SPEC as
  trigger; E357's bus pair runs as two processes (E357 SPEC `:254-255`) and
  that form is the fallback the revisit weighs.
- **Step 3 adds** T26: P heard on L1, Q joined on `[hop-peer L2, hop-peer 9]`,
  bus 6 with members V and V2 joined as P10 joins them, each view's id read
  from the `peer` of a `Heard` its frame produced, never assumed. Every
  §15 fail on T21 to T25 passes view 0.
- **G26** (T26), in order:
  1. A over `(route-of (hop-bus 6) nil)` with V recorded; `[w-bus 6]` for A
     the bus, for B the bus; `hop-table-view-failed` for (6, V) `true`, for
     (6, V2) `false`, for (L1, V) `false`; A again with V, and B with V, each
     recorded.
  2. A over the bus route with view 0 `hop-table-fail-none`; A over
     `(route-of (hop-peer L1) nil)` with V2 `hop-table-fail-none`, and
     `[w-peer P]` for A then `(route-of (hop-peer L1) nil)`.
  3. V's member closes its join `Sock` end and the subject runs one
     `pool-bus-step`, which closes V (E357 decision 17, `:231`); A over the
     bus route with V `hop-table-fail-none`; A with V2 recorded, the drop
     having removed V; `hop-table-view-failed` for (6, V) `false`, for
     (6, V2) `true`.
  4. M1 to M254 over Q's route each recorded, 255 live records with V2;
     M255 recorded, 256; M256 `hop-table-fail-full`.
- **Mutants:**

  | # | edit | breaks | red set |
  |---|---|---|---|
  | M49 | `hop-route-failed` answers `true` for `hop-failed-views` | a bus denied to every member for one member's lie | G26 |
  | M50 | `hop-table-view-failed` ignores the view, `true` for any view of a recorded bus | an honest member's parts passed by | G26 |
  | M51 | step 3 skips the drop of closed views | a departed member's record kept in the room | G26 |
  | M52 | step 2b's liveness test dropped | a lie and a leave recorded | G26 |
  | M53 | step 2b's view-0 test off a bus dropped | a view from another link recorded on a stream | G26 |
  | M54 | step 6 counts a views entry as zero | records past the room | G26 |

  Each pin traced: M41 (re-read at `:1257`) turns reading 1's `[w-bus 6]`
  for B, or for A when it keeps the mark; M49 turns reading 1's two bus
  answers; M50 turns (6, V2) and (L1, V) to `true`, reading 1; M51 leaves
  (6, V) `true` in reading 3; M52 records A with V after the close and with
  view 0, readings 2 and 3; M53 records A over L1 with V2, so `[w-peer P]`
  answers `none`, reading 2; M54 records M256, reading 4. M44 to M47 hold:
  reading 4 closes no link, and no G26 fail is on an absent link. M38 holds
  G22 through Q's route; M41 leaves T22, whose bus fail passes view 0 and
  stops at step 2b.
- **Size.** About 35 lines in `hop-table.chiral`, 40 in the subject, 20 in
  the judge: Step 2 to about 545 (`:251`), Step 3 to about 505 (`:276`),
  the judge to about 365 (`:302`). Reading 4's 256 fails, about 33,000 map
  steps as §15's G25, inside step 4's measured run.
- **Residue**, owed with their owners (design §23 `:2106-2135`):
  1. `E357`: no view id issued twice; a pace on `bus-offer`'s joins;
     `hop-table-view-live`. Step 0 stops on the first and third.
  2. `E391`: the asker carries the judged view to `hop-table-fail`, 0 off a
     bus; joins to an entry only one view's parts on a bus; passes a
     recorded view's parts by through `hop-table-view-failed`, counted; and
     weighs, at its revisit, parts kept per view against the stall a view
     fixed at the first part allows. Its R2 (`:1238`) reads the bus serving
     `R`'s mark after the record, and K42 (`:1245`) moves with the face.
  3. `E402`: the heard view beside the heard link (E402 SPEC `:322`), a
     recorded view passed by, the view handed to `SN52`'s write.
  4. `SN30`: seals kept per member on a bus. `SN33`: a record following a
     key-bound member across views. `SN52`: its revisit takes the view entry
     on a bus.
- **Prior art.** Design §23's, pinned by FD-258: seL4's badge and its reuse
  step (SEL4MAN:3929-3930), Bitcoin Core's shared-address refusal
  (BTCNETPROC29:4916-4917), libtorrent's sole sender (LTTORRENT:4847),
  PeerReview's accuracy and withdrawable suspicion (PEERREVIEW07:64, :117).
  This stage's forks are the tree's own: row H's drop over a second level,
  and a one-arm reader in `HopTableDialedR`'s form. No query added.

Next: `pipeline-audit` at SPEC level on this section.

## 20. SPEC re-audit, 2026-11-23, after SN-80

**PASS, text-level.** No author-tier FLAG; status `:6` stays `audited`. Read
against design §23 re-audited at its §24; no probe, no compiler, no
`contain.sh`, no `pack.py` bundle. Lines 1 to 1477 keep their count, so every
citation into them holds its line. The build is gated by Step 0 on `E357`'s
owed revisit (§19 Step 0), stated, not hidden.

- **Citation truth.** §19 reads in place: design §23 `:1982-2195`, its items
  `:2004-2079`, face `:2081-2104`, owed `:2106-2135`, gate `:2137-2154`, list
  `:2179-2182`, §24 `:2197-2239`; `records/author-calls.md:833`;
  `records/findings.md:7076`; `E349` SPEC `:20-21`; E357 SPEC `:187`, `:188`,
  `:189`, `:192` (`HopTableDialedR`'s one arm), `:231`, `:254-255` (the bus
  pair as two processes), `:1257-1260`; E391 SPEC `:1238`, `:1245`; E402
  SPEC `:322`; SEL4MAN:3929-3930, BTCNETPROC29:4916-4917, LTTORRENT:4847,
  PEERREVIEW07:64, :117. Each in-place line §19 names carries its change.
  FIX: the one-arm sum was cited at E357 SPEC `:195`; `HopTableDialedR` is
  in the result sums at `:192`. FIX: design §23's items were cited from
  `:2000`; item 1 opens at `:2004`.
- **Code-forces honesty.** One target §2 did not open, `hop-table-view-live`,
  is E357 text owed and not written; Step 0 confirms it or stops, as it
  confirms `hop-table-dialed`. No shape re-decided: the key, the reader's
  place and the refusal of a closed view are design §23's. G22's bus half
  moved to G26 at T26 because a bus fail needs a live view, which only T26
  holds; the design's readings are all carried there.
- **Plan sizing.** Unchanged: Steps 1 to 4 one commit each, every `lib/` and
  `prog/` step a leaf under the build rule; P10 joins Step 1's probes.
- **Gate soundness.** Every G26 reading class has a mutant: M41 re-read,
  M49 to M54, each traced through G26's four readings; M38, M41 and M44 to
  M47 traced through T22 and T25's moved readings. FIX: G25's bus fail
  passed no view and would answer `hop-table-fail-none` under the new face,
  so its drop reading stood on nothing; it now fails over a one-step stream
  route at view 0 (`:1246`). FIX: M41's red set read G22, where the bus
  fail now stops at step 2b; it reads G26 (`:1257`).
- **Residue.** Every `E#` named is minted: `E349`, `E357`, `E391`, `E402`.
  `SN30`, `SN33`, `SN52` are roster rows (`docs/arcs/shrednet-arc.md:198`,
  `:201`, `:220`).
- **Prior art.** §19's stands, design §23's FD-258 pins; no fork at this
  stage beyond the tree's own forms.

Owed before any edit lands: P1 to P10, `E357`'s Q16 and Q20, `E357`'s
revisit carrying design §23's owed item 1, and step 4's measured cost.

Next: `E357`'s revisit against design §23, then P1 to P10 at implement,
after row T.
