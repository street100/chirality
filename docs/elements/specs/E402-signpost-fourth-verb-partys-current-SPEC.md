---
element: E402
slug: signpost-fourth-verb-partys-current
title: "**The signpost and the fourth verb: a party's current signpost asked for by its party mark, answered with the signpost's mark, fetched by …"
design: arcs/parts/shrednet-SN21.md
status: audited
updated: 2026-11-22
---

# E402 SPEC: **The signpost and the fourth verb: a party's current signpost asked for by its party mark, answered with the signpost's mark, fetched by …

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/shrednet-SN21.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Written 2026-11-22 at `c140dbe8`, text-level. Builds and probes are on hold
on this VM (3.9 GB): no compiler run, no `contain.sh`. Every reading the gate
pins is a prediction from the cited text, Step 1 measures each one first, and
no row here is measured. Any other reading stops the build and returns to the
session.

## 1. Deliverable

- **After this runs:** `lib/protocol/shrednet/signpost.chiral` encodes a
  `Signpost` into its 89 B fixed layout with the key and signature
  length-prefixed last, at most 10240 B, decodes bytes into the value or one
  named refusal, and checks a signpost against a party mark, an empty
  signature, a strict expiry, an 86400 s cap and a freshness floor of at most
  256 parties; `signpost-asker.chiral` asks a party's signpost by kind 3 on a
  one-step route, takes kind 4's answered mark under `E391`'s accept rules and
  hands the caller a fetch, then judges the fetched bytes by
  `signpost-landed`; `signpost-holder.chiral` serves a party's signpost by
  `signpost-serve` alone and answers kind 3 from what it serves;
  `hop-table-route-party`, `E381`'s (its SPEC §9; ⚑ appended here until SN-42), routes a party over
  the ways. Phase 187 (`tools/test/signpost.sh`, judged by
  `prog/gate-signpost.chiral`) holds the golden bytes, every decode length and
  refusal, the check's order, the floor, both roles, the three-node
  walk over `E381`'s step 0 and the import narrowing, each row with a run mutant.
- **Chosen shape:** S3, F2, E1, C1, H2, D-in, R1
  (`docs/arcs/parts/shrednet-SN21.md` §5, `:256-270`), decisions 1 to 20
  (`:271-290`), the face (`:294-318`), the gate's rows and probes
  (`:413-452`); after revisit SN-35 (§8, the lifetimes on FD-243) and SN-37
  (§9: kinds 3 and 4, `reach-mark`, their encoders, `enc-mark`, `dec-mark` and
  `party-digest-of` are `E391`'s build), re-audited PASS in §10.
- **Non-goals:** the signature and its check, a raised ceiling and the moved
  constant (`shrednet/SN33`); key succession (`shrednet/SN33`, decision 19);
  the wall clock's read and its trust state (`clock/TI1`, decision 9); the
  holdings summary's producer (`shrednet/SN20`, the field reads `none`); a
  document form carrying marks (design residue 1, no row); the standing route
  of the walk's step 1 (`shrednet/SN22`); kinds 3 and 4, the wire mark and the
  party parse, which `E391` builds (its SPEC §9, `:726-908`); kept
  constructors (`enforcement/N54`). No compiler change and no generation.

## 2. What the code forces

Read at `c140dbe8`, working tree. `lib/protocol/shrednet/` does not exist, so
every face below is an audited or draft SPEC's text and none is built:
`E341`, `E342`, `E385`, `E394` and `E401` audited; `E391` audited after its
§9 and §10; `E381` in draft after SN-42 (its §9, re-audit owed); `E357` in draft. Every row is a
reading of text, none a measurement.

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `mark-check`, `MarkChecked`, E385 SPEC `:199-200`, `:273` | REACH-MODEL's step 3 is `mark-check` of the party mark against the key, any verdict but `mc-held` refused (decision 6) | `mark-check` is generic in `l`, a `(Mark l)` and `Bytes`, answering `mc-held (bytes)`, `mc-short`, `mc-over`, `mc-mismatch`; size first, then the digest | agrees: `(mark-check party-crypto-form (party-mark party-crypto-form P) key)` |
| `party-of`, `party-mark`, `mark-digest-get`, E385 SPEC `:223`, `:228`, `:232` | the floor and the entries keyed by the party digest | the digest of a party is `mark-digest-get party-crypto-form (party-mark party-crypto-form P)`, a `(MarkDigest party-crypto-form)`; `party-of` takes the key's bytes | agrees. `signpost-serve`'s party is `party-of` the decoded key (decision 10) |
| a mark's equality, decision 7's "same mark"; E385 SPEC `:247`; N1, E385 SPEC `:375-377` | equal sequence and the same mark answered current | `mark-digest-same` compares two digests; no def compares two whole marks, and only `mark.chiral` may case an algorithm or chunking arm, every `fnv1a-64` or `ch-whole` atom elsewhere an N1 site | **constrains:** `signpost-mark-same`, in `signpost.chiral`, is `mark-digest-same` of the two digests and `=i` of the two `mark-size`s, with no case over a `Mark`; none of the three modules spells `fnv1a-64` or `ch-whole`, so Phase 174's exempt literal stays 12 |
| the maps, `lib/prelude/map.chiral:86`, `:99`, `:113`, `:146`, `:163`; `mark-digest-cmp`, E385 SPEC `:658` | the floor a map per party digest, 256 entries, the soonest expiry evicted, a tie to the lower digest (decision 7) | `Map K V` under a `(-> K K Ord)`; no size reader; `m-fold`'s step is an unrestricted `(-> B K V B)`; `m-insert` last write wins, `m-insert-new` answers `none` on a held key | **constrains:** every map takes `(mark-digest-cmp party-crypto-form)` or `(mark-digest-cmp mark-crypto-form)`; the count is an `m-fold` over every entry, expired ones included; the evicted entry is an `m-fold` keeping the least `(expiry, digest)`, then one `m-delete`. An expired entry always holds a lesser expiry than a live one, so eviction takes the expired first and no sweep is written (design decision 7, `:277`, "soonest-expiry eviction takes them first") |
| `E391`'s §9: `enc-mark`, `dec-mark`, `party-digest-of`, `reach-ask-signpost`, `reach-give-signpost`, `reach-mark`, `enc-ask-signpost`, `enc-give-signpost`, E391 SPEC `:769-833` | this element imports them and writes neither module (decision 12, §9) | the three mark defs are appended to `mark.chiral` by `E391`'s Step 2a, the kinds and encoders sit in `reach-verb.chiral`; kind 4's answer reaches the caller as a decoded `(Mark mark-crypto-form)` | **constrains:** Step 0 waits on `E391`'s build with its §9 landed (Phase 178, Phase 174's literal at 12). The asker never re-decodes a mark; the codec reads `holdings` and the summary with `dec-mark` and writes them with `enc-mark` |
| `parcel-copy`, `parcel-nonzero-at`, `parcel-zeros`, E354 SPEC `:217-253`; `records/bounds-census.md:3-11` | the key and signature copied by `parcel-copy`-style spans, the summary's zeros tested (Shard 4, `:353-361`) | `parcel-copy k b at` copies `k` bytes behind its two guards with no `bslice`; `parcel-nonzero-at b i end` answers the first nonzero index or -1; every `bslice` under `lib/` owes a census verdict | **constrains:** the decoder copies the two wire marks, the key and the signature by `parcel-copy` and tests the absent summary by `parcel-nonzero-at b 51 85`; the encoder's one tag byte is `parcel-copy 1 (pack-u16 t) 0`, since the prelude has no one-byte constructor but `bslice` (E391 SPEC `:926-930`); no module here adds a `bslice` or a `str-sub`, so Phase 116 gains no row |
| the words, `lib/prelude/prelude.chiral:67-71`, `:101-104` | little-endian; `sequence` 8 B below 2^63; `expiry` 8 B signed; two 2 B lengths (decision 2) | `pack-u16`, `unpack-u16`, `pack-u32`, `unpack-u32` exist; `shr` is logical; `unpack-u16`'s and `unpack-u32`'s signs and `shl`'s wrap into bit 63 are unstated in the tree | **constrains:** a word is written as `(bcat (pack-u32 (band x 4294967295)) (pack-u32 (shr x 32)))` and read as `(bor (shl (unpack-u32 b (+ at 4)) 32) (unpack-u32 b at))`; the sequence is refused when `unpack-u32 b 4` is at or above 2147483648, then guarded `(<i seq 0)` for its refinement; probe P7 measures the reads at all-255 bytes (65535, 4294967295, an expiry of -1) and at an asymmetric negative expiry before Step 2 |
| `bcat`, `lib/prelude/prelude.chiral:99` | none named | the encode's pieces are each `Bytes` already: two words, two wire marks, the tag byte, two lengths, the key, the signature | agrees: `signpost-enc` joins a fixed chain of nine pieces, at most 10240 B in all, so the join is linear |
| a refined field from a decoded value; E354's `slot-id-of` (E354 SPEC `:254-260`) | `sequence (refine I64 (>= 0))` filled from the bytes | the checker proves a refinement through a guard | **constrains:** the guard's true arm, unreachable after the high-word test and P7, answers `signpost-sequence`, so no trap |
| `E391`'s asker, E391 SPEC `:237-305`; `AskerView` `:241`; the bound `:300-301`; `beat-span`, `beat-canon-local`, E347 SPEC `:154` | the accept rules, the bound and `asker-room` are `E391`'s (decision 13); `signpost-landed` takes an `AskerView` (decision 14) | `AskerView`, `asker-bound` 4000 and `asker-room` 16 are top-level in `asker.chiral`; the bound is `(* (/ asker-bound s0) (max span s0))`, the span read once at the put by `hop-table-link` and `beat-span` | **constrains:** `signpost-asker.chiral` imports `protocol/shrednet/asker` for `AskerView`, `asker-bound` and `asker-room`, and `protocol/shrednet/beat`, and writes no second constant for either; each kind-3 entry holds one ask, so `asker-room` entries per connection is also its window and no allotment is written |
| `connection-open`, `connection-put`, `connection-close`, `hop-table-link`, E357 SPEC `:192-198` | each role opens a connection per (link, row) on `E391`'s pattern | `connection-open` takes two `(SkeletonField c (Party k))` and a `(Maybe Bytes)`; a sum carrying a connection binds its party part as the table's `k`; a type variable carries no linearity (`checker-core/CK35`) | **constrains:** both roles open with `sf-opaque`, `sf-opaque`, `none`, each table at `k` = `party-crypto-form`; each role holds a monomorphic linear vector with one arm per row, `E391`'s `AskedVec` and `GivingVec` form (E391 SPEC `:83`); a call site per row (`:89`) |
| `E357`'s C3 census, E357 SPEC `:1094-1097` | none named | the token `hop-table` is admitted in three modules alone | **constrains:** neither role names `hop-table` whole; `hop-table-route-party` is `E381`'s, in `hop-table.chiral`, one of the three, and this element writes no line of it |
| `hop-table-way-any`, `hop-table-way`, `HopTableRouted`, `hop-table-route`, `hop-table-route-party`, E381 SPEC `:185`, `:209-228`, §9 `:639-691` | R1: `hop-table-route-party` in `E381`'s module (`:248-251`) | ⚑ `E381` holds the bus, tether and peer arms in `hop-table-way-any`, one way and the table, no request; `hop-table-way` serves `w-held` and calls it for the rest, and `hop-table-route-party` folds the ways as `hop-table-route` does, skipping `w-held` and serving `w-peer m` only when `mark-digest-same` holds of the digests of `party-mark k m` and `party-mark k P` (SN-42) | **constrains:** the asker and W1 call `hop-table-route-party` as `E381` writes it; this element appends nothing to `hop-table.chiral` and repeats none of its text. ⚑ *Said until 2026-11-22: the arms sat inside `hop-table-way` over a `(Mark v)` (`CK64`), so the append wrote its own three arms, about 50 lines, repeating no needle of `E381`'s M1 to M22 or `E357`'s Phase 159 mutants, P5 reading each.* |
| `hop-table-route-party`'s `(Party k)`, design `:248`, E381 SPEC `:228` | the request a party | ⚑ the party selects `w-peer`: a listed peer serves only when its party is P, `E381`'s M24 dropping the match | **constrains:** a caller lists `w-peer` of the party it asks, W1's B listing C's and A listing C's; another party's `w-peer` answers nothing. ⚑ *Said until 2026-11-22: no arm read the request; carried bound and read by nothing, named for the SPEC audit in §5.* |
| `E381`'s SPEC against the route by party; design residue 6 (`:475-484`), §10 (`:700`) | `E381`'s revisit names `hop-table-route-party` and its Phase 180 rows before this SPEC | ⚑ `E381`'s SPEC §9 (`:639-691`, SN-42 at `records/shrednet.md:386`) names `hop-table-way-any`, `hop-table-route-party`, G16, M23, M24 and M5 moved into `hop-table-way-any`; its status `draft`, the re-audit owed | **constrains:** Step 0 confirms `E381`'s §9 at its landed text and Phase 180 reading G16. ⚑ *Said until 2026-11-22: `grep hop-table-route-party` over `E381`'s SPEC found no site and Step 0 stopped until its revisit, as `E391`'s Step 0 waited on `E385`'s (E391 SPEC `:133`).* |
| `hop-table-hold`, `hop-table-held`, E381 SPEC `:207`, `:243-248` | `signpost-serve` puts the bytes in `held` (decision 10) | `hop-table-hold` is typed at `v` = `mark-crypto-form` and answers `hop-table-hold-ok` or `hop-table-hold-refused` (bytes of a held digest differing) | **constrains:** the holder's defs take the table at `(HopTable node-link-crypto-form parcel-crypto-form B r mark-crypto-form party-crypto-form g)`, generic in `B r g`, `E391`'s holder's form (E391 SPEC `:322`); a refused hold refuses the serve and leaves the served floor as it was |
| the served floor and decision 10; the design's H2 mutant (`:441`) | a checked signpost not served until `signpost-serve`, held by a run mutant "the holder serving checked signposts" | the served floor is the holder's record field, written by `signpost-serve` alone; `signpost-landed` takes neither the holder's record nor the table, and the asker never imports the holder (W3) | **constrains:** no edit inside `lib/` gives the holder a path to the asker's floor, so the "not until" half rests on the type, as `E381`'s X1 and X2 do (E381 SPEC `:369`, `:401`): a load fixture handing a `SignpostSeen` where the holder's record goes, refused `load: type mismatch`, with an accept twin. The run mutant on H2 is `signpost-serve` skipping the hold (K27), which reddens the served half. Named for the audit in §5 |
| `E341`'s census (Phase 138); E341 SPEC `:147-149` | the module owns `signpost-crypto-form` | every data under `lib/protocol/shrednet/` takes `CryptoForm` first; a constant is the four-item `(def <part>-crypto-form CryptoForm insecure)` | agrees: one constant in `signpost.chiral`; the asker, the holder, the append, the fixtures and the judge spell no `insecure` |
| `E342`'s name check, E342 SPEC `:148-162` | decision 20's names free | `git grep -w` over tracked `.chiral`, `.prog`, `.port`, `.sh`, `.manifest`, `.profile` at `c140dbe8` finds no site of `signpost`, `Signpost`, `SignpostSeen`, `holdings`, `holdings-summary`, `hop-table-route-party` (⚑ `E381`'s since SN-42, re-grepped by its §9); `sgf-` and `gsg-` have no site in the tree (`gsp-` is `E379`'s); no component is reserved and no whole name a reserved bare word (`summary` and `index` are reserved as whole names only) | agrees. Fixtures take `sgf-`, the judge `gsg-`; every name of §3 re-grepped at Step 0 and judged by Phase 139 at build |
| the clock, `lib/ports/clock.port:7-8`; decision 9 | `now` from the caller until `clock/TI1` | no program reads a wall instant; `E391`'s defs take monotonic ms | **constrains:** two arguments by name: `wall`, signed seconds from 0001-01-01 UTC, on every def that compares an expiry; `mono`, monotonic ms, on `signpost-ask` and `signpost-asker-expire` |
| the compiler closure, E385 SPEC `:65` | no generation (design `:458`) | no module under `lib/lowering/`, `lib/typing/`, `lib/surface/`, `lib/module/`, `lib/prelude/` or `lib/evidence/` imports a `protocol/` module | agrees: the three modules are leaves |
| `tools/test/run-tests.sh`, the phase | one phase line | `run_phase` lines reach 165 (`:441`); SPECs claim 150 to 186 (`E403` 186); `Phase 18[7-9]` and `Phase 19[0-9]` occur nowhere under `docs/`, `records/`, `.planning/`, `tools/`, `lib/` or `prog/` | **constrains:** Phase 187, re-grepped at Step 0 |
| the registration witness, `prog/gate-registration.chiral:31-38` | none | every judge is named by a `judge_build` call or the one `JUDGE=` assignment | **constrains:** one `JUDGE=` line, as `tools/test/route.sh:39` |

- **Constraints carried into §3:** Step 0 waits on `E391`'s §9 build and on
  `E381`'s §9 build (⚑ the route by party, SN-42); `signpost-mark-same` without a case over a
  `Mark`; maps under `mark-digest-cmp`, the count and the evicted entry by
  `m-fold`, no sweep; `parcel-copy` and `parcel-nonzero-at` in place of any slice, the
  tag byte by `parcel-copy 1`; the word forms and P7; the sequence guard;
  `AskerView`, `asker-bound` and `asker-room` imported from `E391`; `sf-opaque`,
  `sf-opaque`, `none`; per-row vectors and call sites; no `hop-table` token in
  the roles; no line in `hop-table.chiral`; `w-peer` of the asked party in
  the ways; the holder at `v` = `mark-crypto-form`; H2's type half and K27;
  `wall` and `mono`; `sgf-` and `gsg-`; Phase 187.
- **Refusals:** none. Every target admits S3, F2, E1, C1, H2, D-in and R1 once
  Step 0's prerequisites land.

**Prior art.** The design's pins carry the build: IPNS's record checked at most
10 KiB before the parse, compared by sequence, valid only while its validity is
ahead of now (FD-118, `records/findings.md:4087`, IPNSREC:254-255, :296,
:426-430); TUF's version floor, its discard at an equal version and its
rollback, freeze and fast-forward attacks (FD-72, `:2742`, TUFSPEC:726-727,
:1405-1410, :168-191); the one-day figure and the absent precedent for a far
cap or a drop at expiry (FD-243, `:6866`). The golden-byte form is `E354`'s and
`E385`'s: values written by a separate script from the layout, never by the
codec, a run mutant on every row (`records/author-calls.md:549`). A query of
`records/findings.md` this stage for `length-prefix`, `length prefix` and
`equivocat` matched nothing on point (one KERI line at `:4099`): the decode
order of a record with two length fields stays the design's own, held by
Shard 4's rows (`docs/banks/attack-position.md:559-581`). FD-243's note that
IPNS keeps a 5-minute re-check hint apart from validity (`:6874`) bears on
when a caller re-asks, which this SPEC leaves to the caller (§5).

## 3. Change plan (ordered, commit-sized)

### Step 0: the base check (writes nothing)

- **Change:** at the build's HEAD confirm, each by its phase line in
  `tools/test/run-tests.sh` and its module tracked: `E342` (Phase 139),
  `E341` (Phase 138), `E351`, `E354`, `E358`, `E347`, `E394`, `E357`
  (Phase 159), `E385` (Phase 174, its exempt literal at 12), `E401`
  (Phase 181), `E381` (Phase 180) and `E391` (Phase 178) with its §9 landed:
  `enc-mark`, `dec-mark` and `party-digest-of` in `mark.chiral`;
  `reach-ask-signpost`, `reach-give-signpost`, `reach-mark`,
  `enc-ask-signpost` and `enc-give-signpost` in `reach-verb.chiral`.
  ⚑ `E381`'s §9 landed: `hop-table-way-any` and `hop-table-route-party` in
  `hop-table.chiral`, Phase 180 reading G16 (SN-42). Re-read at their landed text: `HopTable`'s seven
  parameters, `Way`, `Hop`, `HopTableRouted`, `hop-table-route-party`'s
  face, `hop-table-link`, `hop-table-hold`, `hop-table-held`,
  `hop-route-links`, `hop-route-pair`, `route-next`, `connection-open`,
  `connection-put`, `connection-close`, `ConnectionOpenR`, `ConnectionPutR`,
  `AskerView`, `asker-bound`, `asker-room`, `beat-span`, `beat-canon-local`,
  `parcel-copy`, `parcel-nonzero-at`, `parcel-zeros`, `mark-check`,
  `mark-digest-same`, `mark-digest-cmp`, `party-of` and `party-mark`; ⚑ no
  needle of `E381`'s or `E357`'s mutants is read, this element writing none of their modules. Re-run §2's
  name grep over every name §3 introduces; confirm the three modules,
  `tools/test/samples/e402/`, `prog/gate-signpost.chiral` and
  `tools/test/signpost.sh` absent; re-grep `Phase 187` and `run_phase 187`.
  Any miss, or a face that moved, stops the run and returns to the session.
- **Size:** none.

### Step 1: measure first (writes nothing in the tree)

Each probe runs through `tools/contain/contain.sh` at its fixed cap over a
scratch overlay root placed before `lib` and `prog`, holding Steps 2 to 4's
text; sources stay in the run's scratchpad. Each expected line is this SPEC's
prediction. A probe that reads otherwise stops the build and returns to the
session with its output, except where the row names the fix inside the shape.

| # | probe | expected |
|---|---|---|
| P1 | the three modules load as Steps 2 to 4 write them (⚑ no append, SN-42), a fixture calling every def at each row | loads; a `cannot prove refinement` or `cannot infer type parameters` is fixed inside the shape by a guard or a `the` annotation (`E354`'s two-guard form, E391 SPEC `:76`) and recorded beside the step |
| P2 | the golden files from a separate script written from decision 2's layout, never from the codec | each `signpost-enc` output byte-equal to its file; each decode the value with equal fields |
| P3 | W1's timing: three tables over socketpairs driven by `hop-table-wake` at chosen `mono`, the B to C pair once a stream (`k` 2) and once a tether (`k` 6) | every kind-3 entry and every fetch answered inside its bound, 4000 ms at `k` 2 and 64,000 ms at `k` 6 (E391 SPEC `:621-626`); no entry ended, no re-put counted; the measured ages go to the session |
| P4 | none here: kinds 3 and 4 and the mark appends are `E391`'s, probed by its P9 to P11 (E391 SPEC `:837-841`) | no `E391` needle or red set moves at this build |
| P5 | Phases 159, 174 and 180 over the scratch root, this element writing none of their modules (⚑ no append, SN-42) | each unmoved: 159 and 180 every row ok and each red set as pinned, 180 holding `E381`'s G16; 174 `exempt lib/protocol/shrednet/mark.chiral 12` |
| P6 | Phases 138 and 139 over the scratch root | green, the new data and names counted |
| P7 | `unpack-u16` over `255 255`; `unpack-u32` over `255 255 255 255`; the word read over eight 255 bytes and over `0 0 0 0 0 0 0 192`; the word written for -1 and for `-(2^62)` | 65535; 4294967295; -1 and `-(2^62)`; eight 255 bytes and `0 0 0 0 0 0 0 192` |
| P8 | W3's refusal: a program importing the asker alone and calling `signpost-serve`; H2b's: a `SignpostSeen` handed where `signpost-holder-hear` takes its record | refused at load, the last non-empty stderr line naming `signpost-serve` as unknown; `load: type mismatch`; the exact lines pinned in §4 from this probe |
| P9 | each mutant of §4 over the rows | its red set as §4 predicts; the measured set replaces the prediction before Step 8 |
| P10 | the full mutant set timed, one base build of each subject with wall clock and peak | a total under 300 s and a peak under the 3072 MB cap; over either stops and reports (`E381` Step 4's measure-first form) |

- **Size:** none in the tree.

### Step 2: the signpost value, its codec and its check

- **Target:** `lib/protocol/shrednet/signpost.chiral`, new. No `module`
  coordinate, as `E341`'s and `E385`'s modules carry none. Imports
  `prelude/prelude`, `prelude/map`, `prelude/list`, `prelude/ord`,
  `protocol/shrednet/crypto-form`, `protocol/shrednet/parcel`,
  `protocol/shrednet/mark`. A header naming the design, the layout, the check's
  order and `SN33` as the module that fills the signature; it spells no
  `insecure` but the constant's.
- **Change:** these forms verbatim:

  ```
  (def signpost-crypto-form CryptoForm insecure)
  (def signpost-fixed-width I64 89)
  (def signpost-size-least  I64 90)
  (def signpost-size-limit  I64 10240)
  (def signpost-life-limit  I64 86400)
  (def signpost-seen-room   I64 256)
  (data Signpost ((l CryptoForm))
    (signpost (key Bytes) (holdings (Mark mark-crypto-form))
              (holdings-summary (Maybe (Mark mark-crypto-form)))
              (sequence (refine I64 (>= 0))) (expiry I64) (signature Bytes)))
  (data SignpostRefused ((l CryptoForm))
    (signpost-short) (signpost-long) (signpost-key-empty) (signpost-key-past)
    (signpost-signature-past) (signpost-trailing) (signpost-sequence)
    (signpost-holdings) (signpost-tag (byte I64)) (signpost-summary))
  (data SignpostRead ((l CryptoForm))
    (signpost-read (value (Signpost l))) (signpost-unread (why (SignpostRefused l))))
  (data SignpostSeen ((l CryptoForm))
    (signpost-seen (entries (Map (MarkDigest party-crypto-form) (Pair (Signpost l) (Mark mark-crypto-form))))))
  (data SignpostChecked ((l CryptoForm))
    (signpost-checked-current (value (Signpost l)))
    (signpost-checked-key (verdict (MarkChecked party-crypto-form)))
    (signpost-checked-signed) (signpost-checked-expired) (signpost-checked-far)
    (signpost-checked-older (floor (refine I64 (>= 0))))
    (signpost-checked-split)
    (signpost-checked-unread (why (SignpostRefused l))))
  ```

  The layout, offsets from 0: `sequence` `[0, 8)`, `expiry` `[8, 16)`,
  `holdings` `[16, 50)`, the tag at 50, the summary or zeros `[51, 85)`, the
  key's length `[85, 87)`, the key `[87, 87 + kl)`, the signature's length
  `[87 + kl, 89 + kl)`, the signature to `89 + kl + sl`.
  - `signpost-word`, `(-> I64 Bytes)`, and `signpost-read-word`,
    `(-> Bytes I64 I64)`, §2's word forms.
  - `signpost-enc`, `(-> (Signpost signpost-crypto-form) (Maybe Bytes))`, in
    this order, each `none`: a signature of nonzero length (the form is
    `insecure`); an empty key; a key over 65535 B; `89 + kl` above
    `signpost-size-limit`; `enc-mark` of `holdings` `none`; a summary whose
    `enc-mark` is `none`. Else the nine pieces joined by `bcat`:
    `signpost-word` of the sequence and of the expiry, `holdings`'s wire mark,
    `parcel-copy 1 (pack-u16 t) 0` with `t` 1 for `some` and 0 for `none`, the
    summary's wire mark or `parcel-zeros 34`, `pack-u16 kl`, the key,
    `pack-u16 0`, the empty signature.
  - `signpost-dec`, `(-> Bytes (SignpostRead signpost-crypto-form))`, over
    `total = blen b`, in this order, each test before the read it guards:
    `total` below `signpost-size-least` answers `signpost-short`; above
    `signpost-size-limit` `signpost-long`; `kl = unpack-u16 b 85` at 0
    `signpost-key-empty`; `total` below `(+ signpost-fixed-width kl)`
    `signpost-key-past`; `sl = unpack-u16 b (+ 87 kl)` and
    `t = (+ signpost-fixed-width (+ kl sl))`: `total` below `t`
    `signpost-signature-past`, above it `signpost-trailing`;
    `unpack-u32 b 4` at or above 2147483648 `signpost-sequence`, then the
    sequence guard; the expiry by `signpost-read-word b 8`, any value;
    `dec-mark (parcel-copy 34 b 16)` `none` `signpost-holdings`; the tag
    `bget b 50`: 0 with `parcel-nonzero-at b 51 85` other than -1
    `signpost-summary`, 1 with `dec-mark (parcel-copy 34 b 51)` `none`
    `signpost-summary`, any other `(signpost-tag t)`. Else `signpost-read` of
    the key `parcel-copy kl b 87` and the signature
    `parcel-copy sl b (+ signpost-fixed-width kl)`. Total: every path ends in
    an arm, and no byte selects a type.
  - `signpost-mark-same`, §2's row.
  - `signpost-seen-new`, the empty floor.
  - `signpost-seen-live`, a `(MarkDigest party-crypto-form)`, `wall`, a
    `(SignpostSeen l)`: `m-lookup` of the digest, answered `some` only when
    the entry's expiry is above `wall`. The one place an expired entry is
    read as absent; the check, `signpost-current` and the holder all call it.
  - `signpost-seen-put`, a digest, a signpost and its mark, the floor:
    a digest already in the map, live or expired, is replaced by `m-insert`;
    else, when the count of entries by `m-fold` is at `signpost-seen-room`,
    the entry with the least `(expiry, digest)` under `i64-cmp` then
    `mark-digest-cmp` is deleted, an expired one first by construction; then
    the insert. `wall` is not read here.
  - `signpost-judge`, `(-> (Party party-crypto-form) (Signpost signpost-crypto-form) (Mark mark-crypto-form) I64 (SignpostSeen signpost-crypto-form) (Pair (SignpostChecked signpost-crypto-form) (SignpostSeen signpost-crypto-form)))`,
    the party, the decoded value, its mark, `wall`, the floor, in decision 6's
    order: `mark-check` of the party's mark against the key, any arm but
    `mc-held` answering `signpost-checked-key` with it; a signature of nonzero
    length `signpost-checked-signed`; `(<i wall expiry)` false
    `signpost-checked-expired`; `d = (- expiry wall)`, `(<i d 0)` (a wrapped
    difference, reachable only at a `wall` below 0) or
    `(<i signpost-life-limit d)` `signpost-checked-far`; then decision 7 over
    `signpost-seen-live` of the party's digest: absent, `signpost-seen-put`
    and current; a lower sequence `signpost-checked-older` naming the floor's;
    an equal sequence with `signpost-mark-same` current, the floor unchanged;
    an equal sequence with another mark `signpost-checked-split`; a higher
    sequence `signpost-seen-put` and current. Every refusal hands the floor
    back unchanged.
  - `signpost-check`, `(-> (Party party-crypto-form) Bytes I64 (SignpostSeen signpost-crypto-form) (Pair …))`:
    `signpost-dec`; `signpost-unread` answers `signpost-checked-unread` with
    the floor unchanged; else `signpost-judge` with `mark-of` the bytes.
  - `signpost-current`, `(-> (Party party-crypto-form) I64 (SignpostSeen l) (Maybe (Signpost l)))`:
    `signpost-seen-live` of the party's digest, its signpost. The re-fetch at
    zero network (`.planning/REACH-MODEL.md:702`).
- **Check:** P1, P2 and P7 read as Step 1 predicts; Phases 138 and 139 by hand
  green with the module counted.
- **Size:** M, about 200 lines.

### Step 3: the asker

- **Target:** `lib/protocol/shrednet/signpost-asker.chiral`, new. Imports
  `prelude/prelude`, `prelude/list`, `prelude/map`, `prelude/route`,
  `protocol/shrednet/beat`, `protocol/shrednet/mark`,
  `protocol/shrednet/reach-verb`, `protocol/shrednet/asker`,
  `protocol/shrednet/hop-table`, `protocol/shrednet/signpost`; never
  `protocol/shrednet/signpost-holder` and never `protocol/shrednet/holder`. It
  names no `hop-table` token whole.
- **Change:**
  - `(data SignpostAskedEntry ((r CryptoForm)) (signpost-asked-entry (party (Party party-crypto-form)) (route (Route (Hop r))) (link I64) (span I64) (n I64) (h I64) (put I64)))`.
  - `SignpostAskedVec ((l CryptoForm) (p CryptoForm))`: a nil arm and one arm
    per row, each `(link I64) (1 c (Connection l party-crypto-form socket-crypto-form <row>)) (1 tl (SignpostAskedVec l p))`.
  - `SignpostAsked ((l CryptoForm) (p CryptoForm) (r CryptoForm))`:
    `(signpost-asked (1 links (SignpostAskedVec l p)) (entries (Map (MarkDigest party-crypto-form) (List (SignpostAskedEntry r)))) (answered (Map (MarkDigest mark-crypto-form) (Party party-crypto-form))) (unmatched I64) (row I64) (refused I64) (size I64) (full I64) (gone I64))`.
    Entries by party digest, one per link (decision 11).
  - Result sums, each carrying the record on every arm, and the table where
    the def takes it: `SignpostAskR` (`signpost-ask-queued`; refusals
    `signpost-ask-held`, `signpost-ask-long`, `signpost-ask-asked`,
    `signpost-ask-no-link`, `signpost-ask-pair`, `signpost-ask-full`);
    `SignpostAskerHeardR` (`signpost-heard-fetch (party …) (mark (Mark mark-crypto-form)) (route (Route (Hop r)))`,
    `signpost-heard-current (party …)`, `signpost-heard-dropped`);
    `SignpostAskerExpiredR` (`signpost-asker-expired (ended (List (Party party-crypto-form)))`);
    `SignpostLandedR` (`signpost-landed-checked (party …) (verdict (SignpostChecked signpost-crypto-form)) (seen (SignpostSeen signpost-crypto-form))`,
    `signpost-landed-refused (party …) (verdict (MarkChecked mark-crypto-form))`,
    `signpost-landed-none`).
  - `signpost-asker-new`, the empty record; `signpost-asker-close`, every
    connection closed by `connection-close` through the table.
  - `signpost-ask`, at `(HopTable node-link-crypto-form parcel-crypto-form B r v party-crypto-form g)`,
    generic in `B r v g`: a `(Party party-crypto-form)`, its
    `(Route (Hop r))`, `mono`, the record, the table. In order, `E391`'s
    `asker-put` order (E391 SPEC `:260-273`): `hop-route-links` `none`
    answers `signpost-ask-held`; `route-next` `rn-step` `signpost-ask-long`;
    an entry at the party's digest on the route's link `signpost-ask-asked`;
    the row from `hop-route-pair`, dispatched to its call site;
    `hop-table-link` of the link, its none arm `signpost-ask-no-link`, the
    span read as `E391`'s `asker-put` reads it; the connection at (link, row),
    else `connection-open` over `(route-of link nil)` with `sf-opaque`,
    `sf-opaque`, `none`, `connection-open-no-link` answering
    `signpost-ask-no-link` and every other refusal `signpost-ask-pair`;
    `asker-room` entries on that connection `signpost-ask-full`. Else
    `enc-ask-signpost` at the row over the party's digest and one
    `connection-put`: `connection-queued` and `connection-full` (the latter
    adding to `full`) insert the entry with `put` = `mono`, the entry ending
    at its bound when no answer comes; `connection-gone` adds to `gone`,
    closes that connection, removes it from the vector, inserts nothing and
    answers `signpost-ask-no-link`.
  - `signpost-asker-hear`, `(w n I64) (w h I64)`, the heard link, a
    `(ReachVerb mark-crypto-form p n h)`, `wall`, the asker's floor, the
    record. Any arm but `reach-give-signpost` adds to `refused`. For
    `reach-give-signpost d m`: no entry at `d` whose `link` equals the heard
    link adds to `unmatched` (A4, A1); an entry whose `(n h)` differs adds to
    `row` (A1); `mark-size m` below `signpost-size-least` or above
    `signpost-size-limit` adds to `size` (A2); each of these drops the answer
    and leaves the entry to its bound, `E391`'s drop form. Else the entry
    leaves: when `signpost-seen-live d wall` holds a mark
    `signpost-mark-same` as `m`, `signpost-heard-current`; else `m`'s digest
    is recorded against the entry's party in `answered` by `m-insert-new`,
    a held digest adding to `refused` and answering `signpost-heard-dropped`
    (one fetch of that mark is in flight), and the answer is
    `signpost-heard-fetch` with the party, `m` and the entry's route. The
    caller puts the fetch with `E391`'s `asker-put` on that route (decision
    14).
  - `signpost-asker-expire`, `mono`, the record: each entry with
    `mono - put` above `(* (/ asker-bound s0) (max span s0))`, `s0` the span
    of `beat-canon-local`'s beat (E391 SPEC `:300-301`), leaves and its party
    is answered in `ended`. Strict: at the bound nothing moves. No re-put; a
    re-ask is the caller's.
  - `signpost-landed`, an `(AskerView mark-crypto-form)`, `wall`, the asker's
    floor, the record: the view's mark digest absent from `answered` answers
    `signpost-landed-none`; else the record leaves; `mc-held bytes` runs
    `signpost-check` of the recorded party over the bytes at `wall` and
    answers `signpost-landed-checked` with the verdict and the floor; any
    other verdict `signpost-landed-refused`.
  - `signpost-asker-ended`, a `(List (Mark mark-crypto-form))` (`E391`'s
    `asker-expired` list) and the record: each mark's `answered` record
    removed.
- **Check:** P1 for the module; Phases 138 and 139 by hand.
- **Size:** L, about 160 lines.

### Step 4: the holder

- **Target:** `lib/protocol/shrednet/signpost-holder.chiral`, new. Imports
  `prelude/prelude`, `prelude/map`, `protocol/shrednet/mark`,
  `protocol/shrednet/reach-verb`, `protocol/shrednet/hop-table`,
  `protocol/shrednet/signpost`; never `protocol/shrednet/signpost-asker`. It
  names no `hop-table` token whole.
- **Change:**
  - `SignpostGivingVec ((l CryptoForm) (p CryptoForm))`, `SignpostAskedVec`'s
    form; `SignpostGiving ((l CryptoForm) (p CryptoForm))`:
    `(signpost-giving (1 links (SignpostGivingVec l p)) (served (SignpostSeen signpost-crypto-form)) (full I64) (gone I64) (refused I64))`.
    The served floor is this record's field, so no asker def reaches it.
  - `SignpostServeR` (`signpost-served (party (Party party-crypto-form))`,
    `signpost-serve-refused (verdict (SignpostChecked signpost-crypto-form))`,
    `signpost-serve-collides (mark (Mark mark-crypto-form))`, each with the
    record and the table); `SignpostHolderHeardR`
    (`signpost-holder-heard (1 g …) (1 t …)`); `signpost-holder-new`;
    `signpost-holder-close`.
  - Every def over the table at
    `(HopTable node-link-crypto-form parcel-crypto-form B r mark-crypto-form party-crypto-form g)`,
    generic in `B r g`.
  - `signpost-serve`, the bytes, `wall`, the record, the table:
    `signpost-dec`, `signpost-unread` answering `signpost-serve-refused` with
    `signpost-checked-unread`; the party `party-of` the key; `signpost-judge`
    of that party, the value and `mark-of` the bytes against `served`; a
    verdict other than current answers `signpost-serve-refused`; then
    `hop-table-hold` of the bytes: `hop-table-hold-refused` answers
    `signpost-serve-collides`, `served` unchanged; `hop-table-hold-ok` sets
    `served` to the judge's floor and answers `signpost-served`. A party
    publishes by `signpost-enc` then `signpost-serve` (decision 10).
  - `signpost-holder-hear`, `(w n I64) (w h I64)`, the heard link, the
    `(MarkDigest party-crypto-form)` of a `reach-ask-signpost`, `wall`, the
    record, the table: `signpost-seen-live` of the digest in `served`, a miss
    putting nothing (an expired entry reads as a miss); on a hit
    `enc-give-signpost` at the row over the digest and the entry's mark,
    `none` putting nothing; else the connection at (heard link, row), opened
    on first use over `(route-of link nil)` with `sf-opaque`, `sf-opaque`,
    `none` (a refusal adds to `refused`), and one `connection-put`:
    `connection-full` adds to `full`; `connection-gone` adds to `gone`, and
    that connection is closed and leaves the vector.
- **Check:** P1 for the module; Phases 138 and 139 by hand.
- **Size:** M, about 100 lines.

### Step 5: dropped, step 0 is `E381`'s

- ⚑ **Dropped.** `hop-table-route-party` is `E381`'s (its SPEC §9 `:639-691`,
  Step 2 `:209-228`), written over `hop-table-way-any`, the bus, tether and
  peer arms in one def that `hop-table-way` also calls (revisit SN-42,
  `records/shrednet.md:386`). This element writes no line of
  `hop-table.chiral` and edits no module of `E357` or `E381`.
- **What moved.** R1's rows are `E381`'s G16, with the party match added:
  for P, `[w-peer Q]` alone answers `none`, and `[w-peer Q, w-peer P, w-bus 6]`
  answers P's adjacency with `rest` `[w-bus 6]`. K28 is `E381`'s M23 (`w-held`
  served for a party); K29 is `E381`'s M5, heard ahead of joined, now in
  `hop-table-way-any` and red at G3 and G16. `E381`'s M24 drops the match.
- **What stays here.** The asker's step 0 calls `hop-table-route-party` with
  the party asked and ways listing that party's `w-peer`; W1 reads it end to
  end at Phase 187. Step 0 confirms the landed def.
- **The number.** Steps 6 to 9 keep their numbers so §4 and §5 cite them as
  before; the step count is eight with this one empty.
- **Check:** none here; Step 0 reads Phase 180 green with G16 at the
  build's HEAD.
- **Size:** none.
- ⚑ *Said until 2026-11-22:* "step 0, appended to the router": the append
  after `E381`'s last def, its own `w-bus`, `w-tether` and `w-peer` arms with
  the party read by no arm, a two-line header naming `SN21` decision 16, each
  spelling checked against `E381`'s needles, P5 the check, about 50 lines.

### Step 6: the fixtures and the golden files

- **Target:** `tools/test/samples/e402/`, new. Every def `sgf-`; no
  `extern`; no `insecure`, `fnv1a-64` or `ch-whole` outside the open-built
  marks K1's row needs. Each subject prints one line per reading, then
  `done`, and judges nothing (`E347`'s subject form).
- **Change:**
  - `golden/`, three files written by a separate script from decision 2's
    layout, never by the codec, their sha256 recorded here on first write.
    Values: sequence 506097522914230528 (`0 1 2 3 4 5 6 7`); expiry
    `T0 + 3600` = 63930906000 (`144 53 148 226 14 0 0 0`), `T0` = 63930902400,
    2026-11-22 00:00 UTC in seconds from 0001-01-01; `holdings`
    `mark-of "foobar"`'s wire mark (`E391`'s golden, its SPEC `:845`); the key
    258 bytes, byte `i` equal to `i mod 251` (length bytes `2 1`).
    `sp-plain.bin`, no summary, 347 B; `sp-summary.bin`, the summary
    `mark-of ""`'s wire mark, 347 B; `sp-signed.bin`, as `sp-plain` with a
    259 B signature of byte `i` equal to `(i + 7) mod 251` (length bytes
    `3 1`), 606 B, written by the script alone since `signpost-enc` refuses it.
  - `codec.chiral`: G1, G2, D1, D2, D4, the decode half of D3.
  - `check.chiral`: D3's check half, K1, E1, E2, F1 to F6, every instant from
    `T0`.
  - `asker.chiral`: A1 to A8, a table with one stream link over a socketpair
    it opens and closes, kind-4 answers hand-encoded by `enc-give-signpost`
    and decoded by `reach-verb`, the asks read back from the link's outbox by
    `node-link-frame`.
  - `holder.chiral`: H1 to H3, the asks hand-encoded by `enc-ask-signpost`,
    the puts read back by `node-link-frame` and decoded on a second table.
  - no `route.chiral`: R1 is `E381`'s G16 (⚑ SN-42).
  - `walk.chiral`: W1 and W2, three tables, A to B and B to C each over a
    socketpair, driven by `hop-table-wake` at chosen `mono`, every role
    composed by the subject as a caller would compose it, `wall` at `T0`.
  - `n1-asker.chiral` and `n1-holder-r.chiral` with its accept twin
    `n1-holder-a.chiral` (W3); `h2-served-r.chiral` with its accept twin
    `h2-served-a.chiral` (H2's type half).
- **Size:** M, about 215 lines over ten files and three golden files (230 over eleven until SN-42, the route fixture dropped).

### Step 7: the judge

- **Target:** `prog/gate-signpost.chiral`, new.
- **Change:** a raw entry module, entry `gate-signpost-main`, on `E391`'s
  Step 6 form (E391 SPEC `:379-394`): imports `prelude/prelude`,
  `prelude/list`, `prelude/string`, `ports/ports`, `runtime/proc`,
  `evidence/expect`, `evidence/gate-judge`, `surface/sexp`; no `protocol/`
  module, no `extern`, `str-sub`, `bslice` or `insecure`; names `gsg-`; a
  header listing inputs, rows and mutants. Inputs on stdin: `cc <path>`,
  `scratch <dir>`, `set base <dir>`, `mut <K> <dir>` per mutant, `golden
  <path>` per file, `mode full`. Each subject compiles and runs as a child
  through `gj-run-argv`; goldens are read from the files, never computed.
  Every row of §4 is a function of one set; the base set reads every row ok;
  under `mode full` each mutant set is first checked to differ from the base
  set's sources, then its whole red set compared with §4's table. One line
  per row and per mutant; exit 0 only when every row is ok and every red set
  matches.
- **Size:** L, about 340 lines.

### Step 8: the front end

- **Target:** `tools/test/signpost.sh`, new.
- **Change:** `tools/test/reach-verb.sh`'s form (E391 Step 7, its SPEC
  `:399-410`): `CC` from `CHIRALITY_COMPILE`, else `bin/chirality-bin`;
  `judge.sh` sourced; `JUDGE="$REPO/prog/gate-signpost.chiral"` on one line;
  a `set_of LIB DIR` helper; a `mutant LABEL FILE NEEDLE REPL` helper over a
  scratch copy of `lib/` with `route.sh`'s `edit`, each edit refused unless
  its needle occurs once and the file changed; §4's mutants its calls. The
  judge built by `judge_build "$JUDGE" gate-signpost-main` and run last. No
  `timeout` and no stderr file (`records/author-calls.md:546`, `:547`).
- **Size:** M, about 110 lines.

### Step 9: the phase line and the ledger

- **Target:** `tools/test/run-tests.sh`; `docs/elements/ledger.md`, the E402
  row at `:655`.
- **Change:** `run_phase 187 "the signpost and the fourth verb: the layout, the check and the floor, both roles, the walk (E402)" signpost.sh`
  after the last `run_phase` line, found by name; the patch cut against the
  index's copy and staged by `git apply --cached`, `E385` Step 7's procedure,
  so no other lane's hunk enters it. The ledger row's state to `built`,
  naming Phase 187, its rows, its run mutants and P10's measured cost.
- **Size:** S, one line and one row.

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]]: build-new, test, promote, generations from the same
> blob until two consecutive agree, a non-empty check before every `cmp`, a stop
> at `C4`. A comment-only edit counts. Steps 2 to 4 and 7 touch leaves outside
> the compiler closure (§2's closure row), so the promoted binary compiles them
> and nothing is promoted (`docs/definitions/working-discipline.md:23`, `:72`);
> the build confirms it by finding no `signpost` label in the resolved
> `prog/compiler.prog` blob. The stage changes `lib/`, `prog/` and `tools/` and
> runs the suite, so it runs as the one gate stage live
> (`docs/decisions/decision-dispatch-cadence.md:56-60`), one lib-touching build
> in flight; ⚑ no step writes `hop-table.chiral` (SN-42), so the build waits on
> `E381`'s landing and shares no module with it.

## 4. Conformance gate

- **Baseline:** no signpost and no fourth-verb role exist, the party router `E381`'s;
  Phase 187 is absent.
- **Expected:** Phase 187 prints every row ok on the base set and each
  mutant's red set as pinned below. Each row's expected line is predicted
  from the design and §3; P9 measures every red set before Step 8 and the
  measured set replaces the prediction. Every row is in at least one
  predicted red set (`records/author-calls.md:549`).

  The rows, the design's (`:413-441`) with the SPEC's additions marked +.
  `T` is `T0`; a signpost "at `s`, `e`" is the plain fixture with sequence `s`
  and expiry `e`.

  | row | form | expected |
  |---|---|---|
  | G1 | `signpost-enc` of the plain and the summary fixtures | byte-equal to `sp-plain.bin` and `sp-summary.bin` |
  | G2 | `signpost-dec` of all three golden files, then `signpost-enc` of the plain and summary values; the plain fixture at expiry -1 and at `-(2^62)` encoded then decoded | each `signpost-read` with every field equal; the two re-encodes byte-equal; the two expiries read back whole |
  | D1 | the plain fixture's layout at every total length 0 to 91 (lengths below 90 its prefix; 90 a 1 B key; 91 a 1 B key and one trailing byte, and a 2 B key), and at 10240 and 10241 (keys of 10151 and 10152 B) | 0 to 89 `signpost-short`; 90 read; 91 `signpost-trailing`, then read; 10240 read; 10241 `signpost-long`; the child exits 0 every time |
  | D2 | one fault each over the plain bytes: tag 2; tag 0 with byte 51, and with byte 84, at 1; key length 0; key length `total - 88`; signature length 1 with no byte; one trailing byte; byte 7 at 128; `holdings` with byte 16 at 0, byte 49 at 0, byte 25 at 1, byte 48 at 128; tag 1 over the zeros | `signpost-tag 2`; `signpost-summary` twice; `signpost-key-empty`; `signpost-key-past`; `signpost-signature-past`; `signpost-trailing`; `signpost-sequence`; `signpost-holdings` four times; `signpost-summary` |
  | D3 | `sp-signed.bin`: decoded, then checked at `T`; `signpost-enc` of its value | read; `signpost-checked-signed`; `none` |
  | D4 + | byte 7 at 128 and byte 16 at 0; one trailing byte and byte 7 at 128; byte 16 at 0 and tag 2 | `signpost-sequence`; `signpost-trailing`; `signpost-holdings`: the decode's order |
  | K1 | at `T`: a key whose party mark differs; an open-built party mark at the key's digest with size `kl + 1`, then `kl - 1` | `signpost-checked-key` with `mc-mismatch`, `mc-short`, `mc-over` |
  | E1 | expiry `T`, then `T + 1` | `signpost-checked-expired`; current |
  | E2 | expiry `T + 86400`, `T + 86401`; at `wall` `-(2^62)`, expiry `2^63 - 1` | current; `signpost-checked-far`; `signpost-checked-far` |
  | F1 | floor holding sequence 5; sequence 4 | `signpost-checked-older 5` |
  | F2 | floor at 5; the same bytes; sequence 5 with other bytes for the same party (the same key, `holdings` `mark-of "barfoo"`) | current, the floor unchanged; `signpost-checked-split` |
  | F3 | floor at 5; sequence 6 | current; the floor holds 6 |
  | F4 | floor at 5 with expiry `T + 100`; sequence 3 at `wall` `T + 99`, then at `T + 100` | `signpost-checked-older 5`; current, the floor holds 3 |
  | F5 | 256 parties at expiries `T + 1000 + i`; a 257th; then 256 with two at the least expiry and a 257th; then 256 with one at expiry `T + 10` and a 257th at `wall` `T + 10` | the soonest evicted, its party then taking sequence 0; the lower digest of the two evicted, the higher still holding its floor; the expired entry evicted and every live one kept |
  | F6 + | `signpost-current` of a party at expiry `T + 100` at `T + 99`, `T + 100` | the signpost; `none` |
  | A1 | an entry on link 1 at `(2048 8)`: a kind-4 answer heard on link 2; one at `(1024 8)` on link 1 | dropped, `unmatched 1`; dropped, `row 1`; the entry still out |
  | A2 | answered marks of size 89, 90, 10240, 10241 | `size 2`; fetch twice |
  | A3 | the floor holding the answered mark at `wall` `T`, then the same answer at `T + 3600` past its expiry | `signpost-heard-current`; `signpost-heard-fetch` |
  | A4 + | a kind-4 answer for a party with no entry; a kind-1 ask and a kind-3 ask handed to the asker | `unmatched 1`; `refused 2` |
  | A5 + | an entry on the stream link (span 4) at `put + 4000`, `put + 4001` | nothing; ended, its party in `ended` |
  | A6 + | a fetch's view with `mc-held` and good bytes; a second view for that mark; a view with `mc-mismatch`; a recorded mark passed to `signpost-asker-ended`, then its view | checked, current; `signpost-landed-none`; `signpost-landed-refused`; `signpost-landed-none` |
  | A7 | a seventeenth entry on one connection; a second ask for one party on one link; that party on a second link | `signpost-ask-full`; `signpost-ask-asked`; queued, both answers taken (decision 11) |
  | A8 + | `signpost-ask` on a two-step route; on a `hop-held` route | `signpost-ask-long`; `signpost-ask-held` |
  | H1 | a kind-3 ask for a party not served; for a party served with expiry `T + 100` at `wall` `T + 100`; at `T + 99` | nothing put twice; one kind-4 part put on the heard link at the ask's row, decoded to `reach-give-signpost` with the party digest and the served mark |
  | H2 | a signpost checked by `signpost-landed` at the same node; asked by kind 3, its mark asked by `E391`'s ask; then `signpost-serve` of it and the same two asks; `h2-served-r` and `h2-served-a` | silent twice; then answered twice, `hop-table-held` holding its bytes; `h2-served-r` refused at load with P8's line, the twin to 42 |
  | H3 + | `signpost-serve` of a signpost expired, far, older and split against `served`; then a served signpost served again | four `signpost-serve-refused`, nothing held; `signpost-served`, the floor and the hold unchanged |
  | R1 | ⚑ moved to `E381`'s G16 (E381 SPEC §9, SN-42): the same ways, the party match added | no row in Phase 187; Step 0 reads Phase 180's G16 |
  | W1 | the walk: C serves its own signpost (with `holdings` an index fixture of two wire marks and one value under the second); B resolves C by `hop-table-route-party`, asks by kind 3, fetches, checks against its copy of C's party mark, serves it, and takes and holds C's index and the value; A resolves C through B, asks, fetches, checks against A's copy of C's party mark, then fetches `holdings` and the value's mark from B by `E391` | at A: `signpost-landed-checked` current, then `mc-held` for the index and for the value |
  | W2 | after W1, B's holder closed and made new, serving C's signpost at a lower sequence, unexpired; A asks and fetches | `signpost-checked-older` naming the sequence A holds |
  | W3 | `n1-asker`; `n1-holder-r`; `n1-holder-a` | the first and the twin run to 42; `n1-holder-r` refused at load with P8's line |

  Mutants, the design's eleven (`:436-441`) as K1, K8 to K11, K13, K14, K15,
  K16, K20 and K27, and the SPEC's:

  | mutant | edit | breaks | red set (predicted) |
  |---|---|---|---|
  | K1 | `signpost-dec`: the `signpost-size-least` test dropped | the length order: a read past a short record | D1 |
  | K2 + | `signpost-dec`: the `signpost-size-limit` test dropped | the ceiling before the decode | D1 |
  | K3 + | `signpost-dec`: the `signpost-key-past` test dropped | the signature's length read past the end | D2 |
  | K4 + | `signpost-dec`: the trailing test dropped | trailing data accepted | D1, D2, D4 |
  | K5 + | `signpost-dec`: the zero test of an absent summary dropped | a storage channel in the zeros | D2 |
  | K6 + | `signpost-dec`: the sequence test moved after the `holdings` decode | the decode's order | D4 |
  | K7 + | `signpost-enc`: the expiry's two words swapped | byte order | G1, G2 |
  | K8 | `signpost-judge`: the `mark-check` verdict ignored | a key not the party's taken | K1 |
  | K9 | `signpost-judge`: the empty-signature test dropped | a signed signpost read as an insecure one | D3 |
  | K10 | `signpost-judge`: `(<i wall expiry)` read as `(<i (- wall 1) expiry)` | an expiry equal to now taken | E1 |
  | K11 | `signpost-judge`: the `signpost-life-limit` test dropped | the far cap | E2 |
  | K12 + | `signpost-judge`: the `(<i d 0)` test dropped | a wrapped difference taken | E2 |
  | K13 | `signpost-judge`: the lower-sequence test dropped | rollback | F1, W2, H3 |
  | K14 | `signpost-judge`: the split test dropped | equivocation taken as current | F2, H3 |
  | K15 | `signpost-seen-live`: the expiry test dropped | the floor kept past its signpost's expiry | F4, F6, A3, H1 |
  | K16 | `signpost-seen-put`: eviction takes the greatest expiry | the soonest kept | F5 |
  | K17 + | `signpost-seen-put`: the eviction's tie taken by the greater digest | an order from the input over the stated one | F5 |
  | K18 + | `signpost-asker-hear`: the link test dropped | an answer from another link taken | A1 |
  | K19 + | `signpost-asker-hear`: the row test dropped | an answer at another row taken | A1 |
  | K20 | `signpost-asker-hear`: the two size bounds dropped | one answer drawing an unbounded fetch | A2 |
  | K21 + | `signpost-asker-hear`: the current-mark test dropped | a fetch at zero change | A3 |
  | K22 + | `signpost-asker-hear`: the `unmatched` count dropped | a stray answer uncounted | A4 |
  | K23 + | `signpost-asker-expire`: `>` made `>=` | the bound's edge | A5 |
  | K24 + | `signpost-landed`: the record kept after a view lands | a second view for one mark judged | A6 |
  | K25 + | `signpost-ask`: the `asker-room` test dropped | the window | A7 |
  | K26 + | `signpost-ask`: the onward-step test dropped | a route past one step | A8 |
  | K27 | `signpost-serve`: `hop-table-hold` skipped, `served` set | a served signpost no fetch can reach | H2, W1 |
  | K28 | ⚑ moved: `E381`'s M23, `w-held` served for a party (E381 SPEC §9) | a held route for a party | G16, Phase 180 |
  | K29 | ⚑ moved: `E381`'s M5, heard ahead of joined in `hop-table-way-any` | a neighbour captures a declared party | G3, G16, Phase 180 |
  | K30 + | `signpost-asker.chiral` gains `(import "protocol/shrednet/signpost-holder")` | the import narrowing | W3 |

  Each needle is written once in Steps 2 to 4's text so `edit` applies; a
  needle matching other than once is fixed in its step before Step 8. H2's
  type half and W3's refusal rest on the loader and carry no lib mutant, as
  `E381`'s X1 and X2 (§2). K31 +, set below the table so the lines cited past it hold: `signpost-judge`, a higher sequence answering current with the floor handed back unchanged, its `signpost-seen-put` skipped; it breaks the floor's raise, the lower sequence it held taken later; red set F3, the one row no other mutant reds.
- **Named phase:** Phase 187, `tools/test/signpost.sh`, judged by
  `prog/gate-signpost.chiral`, subjects under `tools/test/samples/e402/`.
- **Mutant:** K1 to K27, K30 and K31 above, K28 and K29 run by `E381`'s Phase 180, each run by the phase over a scratch `lib/`.
- **Done when:** the suite is green with Phase 187 reading every row ok and
  every red set matching the table as P9 measured it, Phases 116, 159, 174,
  178 and 180 unchanged in verdict with every needle of 159 and 180 matching
  once, 138's and 139's counts moved by the three modules, and the ledger row
  reading `built`.

## 5. Residue and links

- **Deliberately unbuilt:**
  - The signature, its check, a raised `signpost-size-limit` and the moved
    `signpost-crypto-form`: `shrednet/SN33`; key succession, decision 19,
    the same row.
  - The wall instant's read and its `err` and `sync`: `clock/TI1`; until it
    lands every `wall` is the caller's, and a stepped clock revives or kills a
    signpost (Shard 11's clock row, `docs/banks/attack-position.md:559-581`).
  - The holdings summary's producer: `shrednet/SN20`; the field reads `none`.
  - A document form carrying marks: design residue 1, no owning row; W1's
    index is a fixture.
  - The standing route of the walk's step 1: `shrednet/SN22`.
  - When a caller re-asks a party whose signpost it holds: the caller's,
    unstated in the design; IPNS's 5-minute re-check hint apart from
    validity is the published form (FD-243, `records/findings.md:6874`).
  - A second party naming an answered mark already in flight is dropped and
    counted in `refused`; an adjacent liar answering first can so cost one
    round of an honest party's signpost, `E391`'s liar limit (its decision
    14).
  - Kept constructors for `Signpost`, the read and verdict sums:
    `enforcement/N54`.
- **For the session, from this run:**
  1. ⚑ **`E381`'s revisit landed** as SN-42 (`records/shrednet.md:386`):
     `E381`'s SPEC §9 owns `hop-table-route-party` over `hop-table-way-any`,
     and Step 0 confirms it at the landed text. Step 5 drops; R1, K28 and K29
     are `E381`'s G16, M23 and M5. *Said until 2026-11-22: Step 0 stopped
     until that revisit, and Step 5 carried a copy of the three arms.*
  2. ⚑ **The party argument of `hop-table-route-party`** selects `w-peer`
     (E381 SPEC `:228`), `E381`'s M24 dropping the match; closed. *Said until
     2026-11-22: read by no arm as the design wrote R1 (`:248-251`), for the
     SPEC audit to weigh against a revisit of Fork R.*
  3. **H2's mutant.** The design's "the holder serving checked signposts"
     has no edit inside `lib/` once the served floor is the holder's field;
     §2 records the type half and K27 in its place.
- **Follow-on:** a `pipeline-audit` SPEC audit of this file; P1 to P10, the
  golden files and their sha256, P8's two refusal lines and every red set,
  owed through `tools/contain/contain.sh` when builds resume; implement after
  Step 0's base, `E391` and `E381` last among it.
- **Related:** [[arcs/parts/shrednet-SN21]], [[arcs/shrednet-arc]] `SN17`
  (`E391`), `SN18` (`E381`), `SN16` (`E385`), `SN40` (`E394`), `SN7`
  (`E357`), `SN1` (`E341`), `SN41` (`E342`), `SN25` (`E401`), `SN20`, `SN22`,
  `SN33`; [[arcs/clock-arc]] `TI1`; [[banks/attack-position]],
  [[banks/wire]] Case 7; FD-118, FD-72, FD-243.

## 6. ⚑ Revisit SN-45, 2026-11-22: step 0 is `E381`'s (SN-42)

⚑ Step 5 appended `hop-table-route-party` to `hop-table.chiral` with its own
three arms, about 50 lines, its party read by no arm, gated by R1, K28 and
K29; Step 0 stopped until `E381`'s SPEC named it. SN-42
(`records/shrednet.md:386`; `docs/elements/specs/E381-router-hop-way-fields-hoptable-SPEC.md`
§9 `:639-691`, Step 2 `:209-228`) moved the route into `E381` over
`hop-table-way-any`, the party selecting `w-peer`.

- **Verdict AMEND**, the artifact side moved. Every value, codec, check,
  floor, role, fixture, gate row and mutant outside the three moved rows
  holds, as do S3, F2, E1, C1, H2, D-in and R1.
- **Step 0** confirms `E381`'s §9 landed (`hop-table-way-any`,
  `hop-table-route-party`, Phase 180 reading G16) and re-reads the route's
  face; no needle of `E381`'s or `E357`'s mutants is read, this element
  writing none of their modules.
- **Step 5 drops**, its number kept so Steps 6 to 9 and every citation of
  them hold; no `route.chiral` fixture.
- **The gate.** R1 is `E381`'s G16, K28 its M23, K29 its M5 in
  `hop-table-way-any`; `E381`'s M24 holds the match. Phase 187 runs K1 to K27
  and K30. P1 loads the three modules; P5 reads Phases 159, 174 and 180
  unmoved.
- **§2 re-read**, rows `:75-78`: the C3 row stands with the route `E381`'s;
  the `hop-table-way` row reads `hop-table-way-any` and the fold; the party
  row reads the selection; the row on `E381`'s SPEC reads §9 present. Row
  `:82`'s name grep stands, the name `E381`'s.
- **Written in place**, 654 lines held through `:654`: `:34`, `:37-38`,
  `:59`, `:75-78`, `:82`, `:89`, `:95-96`, `:129-132`, `:137-138`, `:148`,
  `:155`, `:159`, Step 5 `:398-422`, `:450`, `:505`, `:512-513`, `:517`, R1
  `:557`, K28 and K29 `:594-595`, `:598`, `:604`, residue 1 and 2
  `:634-642`, both closed. Status `draft`, the SPEC audit owed.
- **Prior art.** SN-42's: none pinned; libp2p's content and peer routing
  over one table owed `research`.

Next: `pipeline-audit` SPEC audit of this file, after `E381` §9's re-audit.

## 7. SPEC audit, 2026-11-22, after SN-45

**PASS, seven fixes, no FLAG.** Run at `7efff067` on the bundle of
`pack.py E402 --audit spec`, after the design's re-audit (`SN21` §12, PASS).
Text-level, no compiler and no `contain.sh`. Lines 1 to 690 still number
690, each FIX in place, so `records/shrednet.md:390`'s `:634-642` and
SN-45's `:75-78` hold.

- **Citation truth.** `E381` SPEC `:185`, `:209-228`, `:228`, §9
  `:639-691`, G16 `:664`, M23 and M24 `:671-674`, M5 `:382`; `E391` SPEC
  `:769-833`, `:237-305`, `:241`, `:837-841`, `:926-930`; `E385` SPEC
  `:199-200`, `:223`, `:228`, `:232`, `:247`, `:273`, `:375-377`, `:658`;
  FD-243 at `records/findings.md:6866`, its cache note `:6874`; the design's
  `:256-270`, `:271-290`, `:294-318`, `:413-452`, `:277`, `:458` resolve.
  FIX: `slot-id-of` read `:255-262`, its def `:254-260` (the tail was
  `slot-id-value`); R1 read design `:248-252` twice, R2 at `:252`, now
  `:248-251`.
- **Code-forces honesty.** FIX: two §2 rows still named "the append" after
  SN-45 (the equality row's N1 clause and the closure row); both now read the
  three modules alone. Step 0 confirms `E381` §9 at its landed text and reads
  none of `E381`'s or `E357`'s needles; `E381`'s SPEC and `SN18` are `draft`
  with their §9 and §13 re-audits owed, which Step 0's landed-text read
  absorbs.
- **Plan sizing.** FIX: Step 6 counted eleven files with `route.chiral`
  gone; ten, about 215 lines. The build-rule note stands, no step writing
  `hop-table.chiral`.
- **Gate soundness.** FIX: §4 states every row is in a predicted red set
  (`records/author-calls.md:549`), and F3, the floor raised by a higher
  sequence, was in none. K31, the higher arm's `signpost-seen-put` skipped,
  reds F3; written as prose below the table so no cited line moves, and the
  Mutant line reads K1 to K27, K30 and K31. §6's "K1 to K27 and K30" stands
  as its run's record. R1, K28 and K29 map onto `E381`'s G16, M23 and M5,
  each run by Phase 180; M24 holds the party match.
- **Residue.** Every `E#` in §5 is minted; residue 1 and 2 closed.
- **The phase.** `Phase 18[7-9]` and `run_phase 18[7-9]` occur under
  `docs/`, `records/`, `tools/`, `prog/`, `lib/` only as this element's;
  Phase 187 free.
- **Prior art.** SN-42's: `records/findings.md` holds no `libp2p` or
  `kademlia` row; libp2p's content and peer routing over one table stays owed
  `research`.

Next: implement, after `E381`'s and `E391`'s §9 builds land and `E381`'s
SPEC re-audit at §9.
