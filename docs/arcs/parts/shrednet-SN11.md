---
row: shrednet/SN11
arc: shrednet
title: "the parcel budget check: a native judge joins three homes, each read once: the arms of `ParcelField` from `parcel.chiral`'s source, each arm's width from `parcel-field-width` through a witness compiled as the judge's child, and each arm's admitted widths from a field table in the wire bank's Shard 6 that cites its `.planning/REACH-MODEL.md` line; red on a width outside its row, on an arm with no row, on a row whose arm is gone, on a parcel over its medium's ceiling, and on a `parcel-length` that stopped summing the widths"
kind: tool
origin: new
req: 3
status: audited
updated: 2026-11-22
---

# shrednet/SN11: the parcel budget check

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.
>
> Written without `pack.py --start`, by the dispatch: `--start` moves the roster
> row (`docs/arcs/shrednet-arc.md:179`) to `designed`, and the arc is not this
> run's to edit. The orchestrating session has since moved it; it reads `designed`.
> `E354`'s design (`docs/arcs/parts/shrednet-SN10.md`, audited) is the input
> that fixes the widths.

## 1. The obligation

- **The row** (`docs/arcs/shrednet-arc.md:179`): each frame field's declared
  width compared against its line in `.planning/REACH-MODEL.md:618-626`,
  failing on a departure and on a field with no line. A primitive's own output
  size against the same table stays `crypto-primitives` requirement 7's.
- **Serves:** requirement 3, *"Every parcel is the fixed length of its medium,
  and the seal slot and the per-hop envelope are present in the first build"*,
  whose second observation is this check (`docs/arcs/shrednet-arc.md:146-150`).
  `SN36` leans on it: *"no field changes width without `SN11` passing"*
  (`:204`).
- **Goal:** [[goals/own-web]] condition 3, Shrednet, the reach.

## 2. What the tree holds

Measured in the working tree 2026-11-19 at HEAD `5b3da4f1`. No probe was run:
every fact below is a reading of a file.

**Banks.** [[banks/wire]] Shard 6 is the wire budget, state DECISION, with
*"No gate row exists"* (`docs/banks/wire.md:245`, `:268`). It points at the
field table in the reach model (`:246-247`) and restates only the four profile
rows (`:249-254`); its home line names `.planning/REACH-MODEL.md` §12
(`:266-267`). No bank holds the field widths as tracked rows.

| what exists | where | rung |
|---|---|---|
| the field table: link id `1 to 2 B`, key material `16 to 32 B`, per-hop MAC `16 B` with `8 B truncated` in the shrink column, the blinding element `32 B classical`, the payload *"a fixed size, then 16 B"* with a parenthetical on the same line, a mark's digest `32 B`, and the `×H` row; the frame's pair field `4 B`, §12's last row, appended at the file's end | `.planning/REACH-MODEL.md:618-626`, `:860` | DESIGNED, prose |
| the profile rows: `H`, payload, a `~` header and total per row; the radio row named *"500 B MTU"* in its label | `.planning/REACH-MODEL.md:628-633`; `docs/banks/wire.md:249-254` | DESIGNED |
| *"The radio row binds"*: `H` is per medium because a 500 B MTU cannot carry the LAN profile | `.planning/REACH-MODEL.md:635-636` | DESIGNED |
| the tag's line added on the payload's line *"so the lines cited below do not move"* | `.planning/REACH-MODEL.md:625` | DESIGNED |
| the widths chosen: link id 2 B, key 32 B, check 8 B, tag 16 B, the pair field 4 B; slot 42 B; frames of 2404, 1380 and 402 B at the three pairs | `docs/arcs/parts/shrednet-SN10.md:242-249` | audited, `E354` minted |
| the one statement of the widths: `ParcelField`, arms `pf-link-id`, `pf-key`, `pf-check`, `pf-payload`, `pf-tag`, `pf-pair`, and `parcel-field-width` total over it, the payload arm answering `n`; `enc-parcel`, `dec-parcel` and `parcel-length` read it, *"and `SN11` compares each arm with its line"* | `shrednet-SN10.md:256`, the face `:274`, `:283-284`, what it fixes for `SN11` `:345-346` | audited |
| no length, form, version or count field on the wire, held by this check failing a field with no line | `shrednet-SN10.md:249` | audited |
| the blinding element no field of the frame, `SN31`'s | `shrednet-SN10.md:254` | audited |
| the pairs held once in code as `medium-pair?`, its authority the bank's rows | `docs/arcs/parts/shrednet-SN8.md:244` | audited, `E351` minted |
| the human-tier home of these widths moved to the bank by audit: *"the catalog row cites the bank in its place, as `SN8`'s audit did"* | `shrednet-SN10.md:438-440` | audited |
| the per-hop check at 8 B, the end-to-end pair at 16 B | `records/author-calls.md:637`, `:696` | ruled |
| the wire as the second budget, the author's words *"we dont take up shit for space on the wire"*; the session text beside them names §12's table as the gate | `records/author-calls.md:628` | ruled |
| every gate is chirality, no new gate in shell | `records/author-calls.md:546` | ruled 2026-10-03 |
| a native judge is built by the promoted binary, and *"its import closure holds no module that defines what it judges"* | `records/author-calls.md:545` | ruled 2026-10-03 |
| element judges import prelude, ports, runtime and evidence modules only, and reach their subject through children compiled by the compiler under test | `prog/gate-region-buffer.chiral:7-24`, `:51-57` | BUILT |
| a judge reading tracked text files and parsing a declared row format: the registration witness reads `tools/test/run-tests.sh` and `records/census-readings.md` on every run | `prog/gate-registration.chiral:1-22`, its parsing held in `evidence/dispatch-table` (`:22-23`); `records/census-readings.md:16-25` | BUILT, `E208` |
| a judge's file read, and the pin reader's line index | `lib/evidence/gate-judge.chiral:88` (`gj-read-path`); `lib/evidence/pin-text.chiral:1-19` | BUILT |
| a `case` missing a constructor is refused, `non-exhaustive case` | `lib/typing/diag.chiral:487` | BUILT |
| the name check's subject: names under `lib/protocol/shrednet/` and its outside file; the match exact across seven namespaces in both directions; the reserved component and bare words | `docs/arcs/parts/shrednet-SN41.md:268-270` | SPEC, `E342` |
| the candidate names `gate-parcel-budget`, `gate-parcel-budget-main`, `parcel-budget`, `gpb-`, `pbw-` | a grep of `lib/`, `prog/`, `tools/` and the catalog finds none | free |
| a gate for requirement 7, a primitive's output against its line | a grep of the crypto arc's roster for the budget table finds no row; `docs/arcs/crypto-primitives-arc.md:161` states the requirement | none |

**Measured against `E354`'s widths.** The reach model's header figures take a
16 B key, a 16 B MAC and a 32 B blinding element (`shrednet-SN10.md:62`). At
`E354`'s 42 B slot and no element, the header is 336 B at `H` 8 and 126 B at
`H` 3, against the bank's `~304 B` and `~134 B` (`docs/banks/wire.md:251-253`);
the radio total, with the 4 B pair field, is 402 B against `~390 B`. Each sits under 500 B,
and each figure the bank prints is now stale.

### Prior art

Queries over `records/findings.md` for `static_assert`, `sizeof`, `size_of`,
`layout assert`, `packet diagram`, `kaitai` and `header width` matched nothing
on point. **Owed research, unpinned:** how deployed codecs hold a declared
width to a stated budget: C11 `_Static_assert` over `sizeof` and Linux's
`BUILD_BUG_ON` on on-wire structs, Rust's `const` assertions over `size_of`,
and a format language that states widths once and generates both sides
(Kaitai Struct, ASN.1 with PER). The question to pin is whether any of them
compares the code's width against a separate human document, or only against a
number written beside the code, which is the parallel table §4 rejects.
**Owed research, unpinned:** the radio ceiling. Its only statement is the
reach model's row label *"500 B MTU"* (`.planning/REACH-MODEL.md:632`), which
names no radio and pins no source; `FD-50` measures the profiles against it
(`records/findings.md:1087`) without establishing it, and `SN8`'s queries for
`MTU` and `LoRa` matched nothing (`shrednet-SN8.md:130`). The question to pin
is which radio the radio medium names and the largest frame it carries.

## 3. The delta

1. **No check.** Nothing compares a frame width with any budget, and the bank
   says so (`docs/banks/wire.md:268`).
2. **No machine-readable budget in the tracked tier.** The field lines live
   only in a `.planning/` file, as prose ranges: the 8 B check sits in a
   column headed *"can it shrink"* and is admitted by a ruling, not by the line
   (`:622`; `records/author-calls.md:696`), and one line carries two fields
   (`:625`).
3. **No field-to-line map.** `pf-check` is "per-hop MAC" in the reach model;
   nothing states which line governs which arm, or that three lines (`:623`,
   `:624`, `:626`) govern no parcel field.
4. **No ceiling as a number.** The radio MTU is a word in a row label.
5. **Stale derived figures.** The bank's header and total columns depart from
   `E354` (§2's measurement).

**Verdict:** a real delta, one element wide.

## 4. The shapes

Two forks are settled by the tree, and one is open.

**Where the widths come from: settled.** `E354` declares the widths once, in
`parcel-field-width`, and states that this row compares each arm
(`shrednet-SN10.md:256`, `:345-346`). A table of widths in the judge would be a
second statement of the same numbers, edited by hand beside the first, so it is
excluded before it is listed. `:545` adds where the reading happens: the judge
imports no module defining what it judges, so it reads the widths from a
witness program compiled as its child, the form every element judge already
takes (`prog/gate-region-buffer.chiral:7-24`, `:51-57`).

**The gate form: settled.** A native judge on `E208`'s floor
(`records/author-calls.md:546`), built by `tools/test/judge.sh`'s
`judge_build`, its front end building and listing only, on `E351`'s and
`E354`'s pattern (`shrednet-SN8.md:274-279`; `shrednet-SN10.md:306-309`).

**Where the budget lives: open.** Four shapes.

### Shape A: the judge parses `.planning/REACH-MODEL.md:618-626`

- **Costs.** A gate's authority sits in the tier a session reads, which
  `docs/decisions/decision-ai-tier.md:19-26` keeps apart from what a person
  reads and which the prune may consolidate (`:60-63`). The lines are prose:
  the judge would parse `1 to 2 B`, read the 8 B check out of the shrink column
  and then still need the ruling at `:696` to admit it, and split `:625` into
  two fields at its parenthetical. The arc already bends edits so that line
  numbers hold (`:625`'s own text), and a judge keyed by those lines makes that
  bending permanent.
- **Forbids.** Nothing B forbids, and it lets a reach-model edit change a
  verdict with no review in the tier a person reads: `.planning/` is tracked
  (`docs/decisions/decision-ai-tier.md:28-32`) and written for a session.

### Shape B: a field table in the wire bank's Shard 6, read by the judge

- **Form.** Shard 6 gains one table, one row per budget line: the field, the
  parcel arm it governs or `none` with its owner, the admitted widths in a
  declared grammar, and the reach-model line and ruling it takes them from.
  The profile table gains a pair, a ceiling and exact header and total figures.
  The judge reads the bank through `gj-read-path` and parses the two tables.
- **Costs.** A bank edit before the SPEC, and the tables' format becomes a
  contract the judge reads, as `records/census-readings.md`'s row format is
  for the registration witness (`records/census-readings.md:16-25`). A
  doc-audit run that rewrites the table's shape turns the gate red, loudly.
  The reach model keeps its pricing analysis and the bank holds what is
  admitted, so the two can drift as prose; each bank row cites its line, which
  is the doc tier's to keep.
- **Forbids.** A width with no human-tier authority; a verdict changed by a
  session-tier edit; a budget a person cannot read without reading code.

### Shape C: the budget as a chirality module the judge imports

- **Form.** A test-tier module, `lib/evidence/` beside `pin-text`, holding one
  value per budget line; the bank points at it.
- **Costs.** No parsing. But the authority a person reads becomes code, the
  reach-model citations become comments, and the tree's test-tier modules hold
  readers and instruments, never authorities (`lib/evidence/pin-text.chiral:6-10`:
  it *"reads no file"*; a judge hands it the bytes). A widening is then two
  code edits in one diff by one hand, with no doc touched.
- **Forbids.** What B forbids, except the session-tier case, which it trades
  for a budget only code readers see.

### Shape D: refinements on per-field width constants in `parcel.chiral`

- **Form.** `(def pf-key-width (refine I64 (>= 16) (<= 32)) 32)` and the like;
  the load checks each literal.
- **Costs.** The budget lives in the subject, written by the subject's author,
  which is what `:545` keeps a judge from leaning on. A new arm with no
  refinement passes, so *"a field with no line"* has no failure. It also
  changes `E354`'s face, one width function, into five constants.
- **Forbids.** A width outside a bound the same file states, and nothing else.

## 5. The call

**Chosen: Shape B.** It is the only shape in which the budget is a
human-tier document (`docs/decisions/decision-ai-tier.md:19-22`) and lies
outside the subject. A puts it in the session tier, D in the subject, and C
keeps it outside the subject but makes a person's authority code. B's cost is a
format contract on a bank table, a cost the tree already pays for a record the
registration witness reads.

The judge joins three homes, each read once: **the arms** of `ParcelField`,
read from the `(data ParcelField …)` form in `parcel.chiral`'s source text;
**the widths**, from a witness that imports `parcel` and `payload`, is compiled
by `cc` as the judge's child, and prints each arm's width and `parcel-length`
at each pair it is handed; **the budget**, from the bank's two tables. Reading
the source text for the arm set is the same statement the witness compiles, so
no second list exists.

| # | decision | disposition | basis |
|---|---|---|---|
| 1 | the widths are `parcel-field-width`'s, read through a witness compiled as the judge's child; the judge imports no shrednet module | RESOLVED | `shrednet-SN10.md:256`, `:345-346`; `records/author-calls.md:545`; `prog/gate-region-buffer.chiral:51-57` |
| 2 | the budget's home is a field table in [[banks/wire]] Shard 6, each row citing its `.planning/REACH-MODEL.md` line and any ruling; the reach model keeps the pricing | RESOLVED | `docs/decisions/decision-ai-tier.md:19-26`; the bank already the human-tier home of the rows (`shrednet-SN8.md:244`, `shrednet-SN10.md:438-440`); `:628`'s author words name no file, and its subject, wire space, is what the table carries |
| 3 | the admitted widths: link id 1 to 2 B (`:620`); key material 16 to 32 B (`:621`); per-hop check 8 or 16 B (`:622`, admitted at 8 by `records/author-calls.md:637`, `:696`); end-to-end tag 16 B (`:625`, `:637`); the pair field 4 B (`:860`, `records/author-calls.md:814`); payload the medium row's payload (`:625` *"a fixed size"*, `:628-633`). A departure is a width outside its row's set. `medium` is judged by B5 alone (decision 10), so one fault reddens one row | RESOLVED | the lines and rulings cited; a range is the line's own statement, so a width inside it is no departure, and narrowing a range is a bank edit with its reason |
| 4 | a field with no line: every arm in the source's `ParcelField` form must be named by exactly one field row, else red; two rows naming one arm is red too | RESOLVED | the row; `shrednet-SN10.md:249` puts every new field through this |
| 5 | a line with no field: the blinding element (`:624`), `SN31`'s; the `×H` row (`:623`), arithmetic; a mark's digest (`:626`), inside the payload, `SN16`'s. Each is a row marked `none` with its owner, and is no failure. A row naming an arm the source no longer declares is red, a stale line | RESOLVED | `shrednet-SN10.md:254`; `docs/arcs/shrednet-arc.md:184` (`SN16`) |
| 6 | the witness must report every arm at every pair; a witness that does not compile against the subject is red, since its `case` over `ParcelField` has no `_` arm and a new arm is refused there (`non-exhaustive case`) | RESOLVED | `lib/typing/diag.chiral:487` |
| 7 | the ceiling: a parcel's `parcel-length` at most its medium's stated ceiling. Radio's is 500 B; pool and tether state none, and their rows carry `none`. The check holds `parcel-length` to whatever ceiling the bank states; which radio the medium names and its frame are owed research (§2), and a frame under 402 B reopens `E351`'s radio pair, never this row | RESOLVED for the check | `:632`, `:635-636`, the figure's only statement, unpinned (§2). Every field inside its range sums to at most 426 B at radio, so today the ceiling binds only once a field is added; `SN31` and `SN36` add or widen fields, and this is the row that catches the sum |
| 8 | the sum: at each pair, `parcel-length` equals the pair field, plus `h` times the three slot widths, plus the payload, plus the tag | RESOLVED | `shrednet-SN10.md:256`: `parcel-length` reads the widths; a literal `42` there passes `E354`'s golden files until a width moves |
| 9 | the profile table's header and total are exact figures the judge checks (336 and 2404, 336 and 1380, 126 and 402); the reach model's `~` estimates stay in the reach model as pricing | RESOLVED | §2's measurement; a figure printed beside a gate-read row and left unchecked is the drift the brief names |
| 10 | each profile row names its pair, its `H` equal to the pair's `h` and its payload to the pair's `n`, and the witness answers `medium-pair?` true for it and a `pf-payload` width equal to its payload; header and total are computed at the pair. The ceremonial row is a route kind with no pair of its own, marked `none (<reason>)` in the pair column and skipped by that mark | RESOLVED | `shrednet-SN8.md:244`; `:633` |
| 11 | a pair `medium-pair?` admits beyond the bank's rows | DEFERRED(`E351`) | a predicate cannot be enumerated; `E351`'s gate tries outside pairs (`shrednet-SN8.md` gate rows, the `(7 7)` and `(2048 3)` refusals that `E354` repeats at `shrednet-SN10.md:317-318`) |
| 12 | no vacuous pass: a table not found, zero field rows, zero profile rows with a pair, or no `ParcelField` form with an arm in the source, is red. B2 to B8 are not judged under a red B1, and B5 to B8 not on a witness that did not compile or run, so one red names its cause and no row passes over nothing | RESOLVED | *"A check aimed at a guess passes by looking at nothing"* (`docs/decisions/decision-census-gates.md:58`) |
| 13 | form independence: `parcel-field-width` takes the form erased (`shrednet-SN10.md:283`), so one width serves both forms; the witness runs at `parcel-crypto-form` and `SN30` changes no width | RESOLVED | `shrednet-SN10.md:255`, `:350-354` |
| 14 | the gate form: native, on `E208`'s floor, front end building and listing only | RESOLVED | `records/author-calls.md:546`, `:545` |
| 15 | names: the judge `prog/gate-parcel-budget.chiral`, entry `gate-parcel-budget-main`, top-level defs prefixed `gpb-`; the front end `tools/test/parcel-budget.sh`; the witness `tools/test/samples/e<NN>/pb-widths.chiral`, defs prefixed `pbw-`. None is a shrednet name under `E342`'s subject set, none collides exactly, and no component is a reserved word; prose "frame" stays prose, as `SN41` keeps it | RESOLVED | §2's grep; `shrednet-SN41.md:268-270`, the `frame` row of its table |
| 16 | the table grammar the judge reads, stated in Shard 6 beside the tables: field table header `\| field \| parcel field \| admits \| line \|`; `parcel field` a backticked arm or `none (<owner>)`; on a row naming an arm, `admits` one of `<a> B`, `<a> to <b> B`, `<a> or <b> B`, `medium`, and on a `none` row the line's figure in prose, not read; `line` provenance, not read. Profile table header `\| profile \| pair \| H \| payload \| ceiling \| header \| total \|`; `pair` a backticked `(2048 8)` or `none (<reason>)`; `ceiling` `<n> B` or `none`; header and total exact in bytes on a row with a pair, prose and not read on a `none` row. The text is §6 item 1 | RESOLVED | the registration witness's declared row format (`records/census-readings.md:23-25`) |

**What this row does not own.** A primitive's stated output against the same
table is requirement 7's (`docs/arcs/crypto-primitives-arc.md:161`), and no
crypto row rosters that gate (§2). Shape B's field table can carry it later by
naming a primitive per row; nothing here builds it.

**Position sweep.** Not applicable: the judge reads the tree's own tracked
bank and source and a child's output, and builds, formats, parses, frees,
indexes and crosses nothing exposed, as `shrednet-SN41.md` §5 found for its own
gate.

### The gate

The judge `prog/gate-parcel-budget.chiral`, entry `gate-parcel-budget-main`,
built by `judge_build` with the promoted binary and run by
`tools/test/parcel-budget.sh`, which hands it on stdin `cc`, `tmp`, `budget
<path>` (the bank), `source <path>` (`parcel.chiral`), the witness, and the
mutant lines. Rows:

- **B1** both tables found, at least one field row and one profile row with a
  pair, and the source's `ParcelField` form read with at least one arm
  (decision 12). Under a red B1, B2 to B8 are not judged.
- **B2** every arm of the source's `ParcelField` form named by exactly one
  field row (decision 4).
- **B3** every field row naming an arm names one the source declares
  (decision 5).
- **B4** the witness compiles and reports the source's arms, every one at
  every pair; each width of an arm whose row admits a fixed set inside it
  (decisions 3, 6). On a witness that did not compile or run, B5 to B8 are not
  judged.
- **B5** each profile row's pair admitted by `medium-pair?`, its `H` and
  payload equal to the pair's `h` and `n`, and `pf-payload`'s width at the pair
  equal to its payload (decision 10).
- **B6** `parcel-length` equal to `pair + h × (link + key + check) + payload + tag`
  at each pair, every term the witness's width (decision 8).
- **B7** `parcel-length` at most the ceiling where one is stated (decision 7).
- **B8** the profile row's header and total equal to `h × (link + key + check)`
  and to `parcel-length` (decision 9).

**Mutants**, each one edit to a scratch copy that the front end makes, each
reddening its pinned rows and no other. A width moved with the bank left alone
is also a stale header or total, so B8 is pinned beside B4 wherever a width
moves:

- on `parcel.chiral`: **MS1** `pf-key` answers 33 (B4, B8); **MS2**
  `pf-check` 12 (B4, B8); **MS3** `pf-tag` 8 (B4, B8); **MS4** `pf-link-id` 3
  (B4, B8); **MS5** an arm `pf-extra` with width 4, added to
  `parcel-field-width` and not to `parcel-length`, the witness given its case
  (B2); **MS6** the same arm with the committed witness, refused at its `case`
  (B2, B4); **MS7** `pf-key` 16, inside its range, with `parcel-length` past the
  pair field written as the literal `42 h + n + 16` (B6, B8); **MS8** `pf-payload` answering
  `n + 1` (B5, B8); **MS9** the `ParcelField` form renamed in the source copy
  the judge reads (B1).
- on the bank: **MT1** `pf-tag`'s row removed (B2); **MT2** the key row
  narrowed to `16 B` (B4); **MT3** radio's ceiling `390 B` (B7); **MT4** the
  pool row's header `304` (B8); **MT5** the field table's header row renamed
  (B1); **MT6** a row naming `pf-gone` (B3); **MT7** the tether row's pair
  `(1000 8)`, payload `1000 B` and total `1352 B`, consistent but no medium
  (B5); **MT8** the tether row's `H` written `9` (B5).

## 6. The mint packet

- **Elements:** one, the gate. The three homes it joins already exist or are
  owed by named edits below; the table grammar and the rows constrain each
  other, so they are not split.
- **Band:** `UNASSIGNED`. The arc holds no band
  ([[decisions/decision-lane-split]]).
- **Build order:** after `E354` (`parcel.chiral`) and `E351`
  (`payload.chiral`, `medium-pair?`); `E208`'s floor is built.
- **Owed before the SPEC, by the orchestrating session, each clerical and
  outside this run's write surface:**
  1. [[banks/wire]] Shard 6, `docs/banks/wire.md:246-254` and `:266-268`,
     takes the text below: the What line and the profile table are replaced, the
     field table and the grammar are new, and the Home and Build-state lines
     open as shown, the rest of each kept. The radio row's label drops
     *"500 B MTU"*, since the ceiling column now carries it.

     ```markdown
     - **What.** The budget table prices each field and who reads it
       (`.planning/REACH-MODEL.md:618-626`), then four profiles (`:628-633`).
       The field table is what a parcel admits, one row per budget line, each citing
       the line and ruling it takes its widths from; the reach model keeps the pricing.
       The parcel budget check, E<NN>, reads both tables on every run against `parcel-field-width`.

       | field | parcel field | admits | line |
       |---|---|---|---|
       | the parcel's pair | `pf-pair` | 4 B | `.planning/REACH-MODEL.md:860`; `records/author-calls.md:814`, option (b) |
       | per-hop link id | `pf-link-id` | 1 to 2 B | `.planning/REACH-MODEL.md:620` |
       | per-hop key material | `pf-key` | 16 to 32 B | `.planning/REACH-MODEL.md:621` |
       | per-hop check | `pf-check` | 8 or 16 B | `.planning/REACH-MODEL.md:622`; 8 B by `records/author-calls.md:637`, `:696` |
       | the above, times H | none (arithmetic, the profile table's header) | ×H | `.planning/REACH-MODEL.md:623` |
       | the blinding element | none (`shrednet/SN31`) | 32 B classical | `.planning/REACH-MODEL.md:624` |
       | the payload | `pf-payload` | medium | `.planning/REACH-MODEL.md:625` |
       | the end-to-end tag | `pf-tag` | 16 B | `.planning/REACH-MODEL.md:625`; `records/author-calls.md:637`, `:696` |
       | a mark's digest | none (`shrednet/SN16`, inside the payload) | 32 B | `.planning/REACH-MODEL.md:626` |

       | profile | pair | H | payload | ceiling | header | total |
       |---|---|---|---|---|---|---|
       | pool, LAN segment | `(2048 8)` | 8 | 2048 B | none | 336 B | 2404 B |
       | tether | `(1024 8)` | 8 | 1024 B | none | 336 B | 1380 B |
       | radio | `(256 3)` | 3 | 256 B | 500 B | 126 B | 402 B |
       | ceremonial, rotating tag | none (a route kind, no pair of its own) | 8 | 2048 B | none | ~384 B, no blinding element | ~2.4 KB |

       The header is H slots of link id, key and check, 42 B a slot at E354's
       widths; the total is the 4 B pair field, header, payload and the 16 B tag, which is
       `parcel-length`. The reach model's `~304 B` and `~134 B` take a 16 B key,
       a 16 B MAC and a 32 B blinding element and leave the tag out
       (`docs/arcs/parts/shrednet-SN10.md:62`). The ceremonial row's figures are
       the reach model's estimates (`:633`) and the check reads neither. The
       500 B ceiling is the reach model's figure (`:632`): no radio is named
       and no source is pinned.

       **The grammar the check reads.** A table is found by its header row,
       exactly as printed. `parcel field` is one backticked arm of
       `ParcelField` or `none (<owner>)`. On a row naming an arm, `admits` is
       `<a> B`, `<a> to <b> B`, `<a> or <b> B` or `medium`, the profile's
       payload; on a `none` row it is the line's figure in prose and is not
       read. `line` is provenance and is not read. `pair` is a backticked
       `(<n> <h>)` or `none (<reason>)`, and H and payload equal it. `ceiling`
       is `<n> B` or `none`. Header and total are exact bytes on a row with a
       pair, and prose, not read, on a `none` row.
     - **Home.** The two tables above, the parcel budget check's authority
       (`docs/arcs/parts/shrednet-SN11.md` decision 2); the pricing stays in
       `.planning/REACH-MODEL.md` §12. …
     - **Build-state.** The parcel budget check is E<NN>, designed
       (`shrednet/SN11`). No gate row exists for crypto-primitives
       requirement 7. …
     ```

     The three header figures and three totals are §2's measurement: 8 × 42 =
     336, 4 + 336 + 2048 + 16 = 2404, 4 + 336 + 1024 + 16 = 1380, 3 × 42 = 126,
     4 + 126 + 256 + 16 = 402. They agree with `shrednet-SN10.md:247`.
  2. A revisit of the arc: requirement 3's observation and row `SN11`'s text
     re-pointed from `.planning/REACH-MODEL.md:618-626` to the bank's field
     table (`docs/arcs/shrednet-arc.md:149-150`, `:179`), edited in place.
  3. Optional, so the two statements point at each other:
     `.planning/REACH-MODEL.md:616`'s heading gains a pointer to the bank's
     table, on the same line so no cited line moves.
  4. Reported, not opened here: requirement 7's gate, a primitive's output
     against the same table, has no crypto row.
  5. Reported for the crypto lane, not edited here: requirement 7's amended
     text names *"the table at `.planning/REACH-MODEL.md:616-650`"* as its gate
     (`docs/arcs/crypto-primitives-arc.md:161`), and `:628`'s disposition names
     §12's table the same way. Once item 1 lands, a revisit of requirement 7
     re-points it to the bank's field table, so the tree states one budget
     table. The author's words at `:628` name no file, so the move changes
     where the budget is written, not what was ruled.
  6. Reported as owed research (§2): which radio the radio medium names and
     its largest frame. A frame under 402 B is a revisit of `E351`'s radio
     pair.
- **Catalog row:**
  `| E<NN> | **The parcel budget check: every parcel field's width is held to its line in the wire budget, every field has a line, and every parcel fits its medium.** A native judge, prog/gate-parcel-budget.chiral on E208's floor, joins three homes each read once: the arms of ParcelField read from lib/protocol/shrednet/parcel.chiral's source, each arm's width and parcel-length from parcel-field-width through a witness compiled by the compiler under test as the judge's child, and the admitted widths from the field table in the wire bank's Shard 6, each row citing its reach-model line and ruling; red on a width outside its row, an arm with no row, a row whose arm is gone, a witness that does not compile against the subject, a parcel over its medium's ceiling (radio 500 B), a parcel-length that is not the sum of its widths, a profile row whose pair is no medium or whose H or payload is not its pair's, a stale header or total in the bank, and on reading no rows | tool | none pinned; compile-time layout assertions (C11 _Static_assert over sizeof, Linux BUILD_BUG_ON, Rust const asserts over size_of) and width-once format languages (Kaitai Struct, ASN.1 PER), owed research | internal | requirement 3 of the shrednet arc: the budget check fails a field whose width departs from its line; the widths stated once by E354 (shrednet/SN10 decision 16), the budget tracked in the human tier by decisions/decision-ai-tier, the gate native by records/author-calls.md:546 and its judge importing nothing it judges by :545; shrednet/SN36 widens no field without it | SH |`
- **Ledger row:**
  `| E<NN> | parcel-budget | design | the parcel budget check: the judge prog/gate-parcel-budget.chiral and front end tools/test/parcel-budget.sh; the witness tools/test/samples/e<NN>/pb-widths.chiral; the field table and profile columns in docs/banks/wire.md Shard 6; rows B1 to B8; mutants MS1 to MS9 on parcel.chiral and MT1 to MT8 on the bank | shrednet/SN11, E354, E351, E208, E342, shrednet/SN31, shrednet/SN36 | SH |`
- **Size:** about six files and 420 lines, on `E354`'s planned gate (judge
  about 300, front end 50, `shrednet-SN10.md:413-419`) scaled to a judge with
  no codec rows. The judge, about 260 lines: a markdown row splitter over
  `pin-text`'s line index, the `ParcelField` form reader, the join and eight
  rows. The front end, about 60, making seventeen scratch copies. The witness,
  about 40, and one mutant witness for MS5. The bank edit, about 25 lines in
  Shard 6. One phase line in `tools/test/run-tests.sh`, its number taken when
  the SPEC lands. No compiler generation: no file the compiler imports changes.
- **Opened rows:** none; items 4 and 5 above are reported for the crypto
  arc, item 6 as research.
- **Next step:** the mint (`pack.py shrednet/SN11 --mint`), by the
  orchestrating session; then items 1 and 2 before the SPEC.

## 7. Design audit, 2026-11-19

**PASS** after FIX. No author-tier FLAG. Not minted, by the dispatch.

- **Citation truth.** FIX: the header said the roster row reads `open`; it
  reads `designed`. FIX: `shrednet-SN8.md:273-278` to `:274-279`, where the
  gate paragraph sits. FIX: `records/census-readings.md:15-24` to `:16-25`
  (`:15` is blank). FIX: decision 12 cited `decision-scope.md` through
  `records/author-calls.md:55`; the sentence is
  `docs/decisions/decision-census-gates.md:58`'s, cited there directly. FIX:
  Shapes A to C and the call called `.planning/` untracked; it is tracked
  (`decision-ai-tier.md:28-32`), and the line the call draws is the tier a
  person reads, so the text says session tier. Every other citation was read in
  place and holds: the reach model's lines `:616` to `:636`, Shard 6 at
  `docs/banks/wire.md:245-268`, `:545`, `:546`, `:628`, `:637`, `:696`,
  `shrednet-SN10.md` at every cited line, `diag.chiral:487`,
  `gate-judge.chiral:88`, `pin-text.chiral:6-10`, `gate-region-buffer.chiral:7-24`
  and `:51-57`, `shrednet-SN41.md:268-270`, the arc at `:146-150`, `:179`,
  `:184`, `:204`, and `crypto-primitives-arc.md:161`. §2's arithmetic holds:
  336, 126, 2400, 1376, 398, and 422 B as radio's largest in-range sum.
- **One source for widths.** Holds. The module states every width once; the
  field table states admitted ranges, a different fact, and no chosen width.
  The profile table's header and total are figures derived from the widths, and
  B8 holds them equal to the witness's, so they are a checked mirror: a width
  that moves without the bank reddens B8, and nothing reads the bank's figures
  to decide anything. FIX: the pair column and the `H` and payload columns
  stated `(n h)` twice in one row with nothing holding them equal; B5 now holds
  them, mutant MT8. The field table's ranges are the human-tier authority and
  each cites its reach-model line as provenance; drift between the two is
  unchecked, as Shape B's costs already state, and once the bank holds the
  table a reach-model edit changes no verdict, which is Shape B's point.
- **The move to the bank.** Follows `decision-ai-tier.md:19-26`: a gate's
  admitted widths are a decision a person reads, and the reach model sits in
  the session tier. `:628`'s author words name no file; its disposition and
  crypto requirement 7's text name §12's table, so §6 item 5 reports the
  re-point owed in the crypto lane.
- **The 500 B ceiling.** Its only statement is the reach model's row label,
  with no radio named and no source pinned; `FD-50` measures against it. FIX:
  decision 7 says so and names the research owed (§2, §6 item 6). The check is
  sound against any stated ceiling, so the value does not block this row; a
  smaller real frame reopens `E351`'s radio pair.
- **`:545`.** Holds. The judge imports prelude, ports, runtime and evidence
  modules; the witness imports `parcel` and `payload` and is compiled by the
  compiler under test as the judge's child, as `gate-region-buffer.chiral:7-24`
  compiles roots importing the module it judges; the source is read as text.
  The registration witness keeps its parsing in `evidence/dispatch-table`
  (`gate-registration.chiral:22-23`); where the markdown splitter and the form
  reader sit is the SPEC's.
- **Mutants.** FIX: MS1 to MS4 and MS8 move a width with the bank unchanged,
  so each also reddens B8, now pinned; MS6 leaves an arm with no row, so B2
  reddens beside B4. FIX: B4 and B5 both judged `pf-payload`'s width; B4 now
  skips `medium` rows. FIX: B2 to B8 under a red B1, and B5 to B8 on a failed
  witness, are stated as not judged, so MT5 and MS6 redden only their causes.
  FIX: B1 now reads the source's form, mutant MS9; B5's pair clause had no
  mutant, now MT7. Every row has a mutant: B1 MT5, MS9; B2 MS5, MS6, MT1; B3
  MT6; B4 MS1 to MS4, MS6, MT2; B5 MS8, MT7, MT8; B6 MS7; B7 MT3; B8 MS1 to
  MS4, MS7, MS8, MT4. MS5's arm is kept out of `parcel-length`, which the
  pins assume.
- **Names.** Hold against `SN41`'s check: the subject is names under
  `lib/protocol/shrednet/` and the outside file (`shrednet-SN41.md:268`), which
  `E351`'s and `E354`'s judges also stay out of; `gate-parcel-budget`,
  `parcel-budget`, `gpb-` and `pbw-` occur nowhere in `lib/`, `prog/`,
  `tools/` or the element tier, re-grepped.
- **Grammar.** FIX: decision 16 gave no form for `admits` on a `none` row
  (the ×H line has no width) or for the ceremonial row's estimates; both are now
  prose the judge does not read. §6 item 1 carries the exact Shard 6 text.
- **Mint packet.** Band `UNASSIGNED`, the arc holding none. One element, the
  split reason holds. Catalog row: seven columns, class `internal` as the
  tree's other tool rows; FIX: it no longer cites a `.planning/` path, and it
  names the new B5 failures. Ledger row and size updated to MS1 to MS9, MT1 to
  MT8, seventeen scratch copies. Every `E#` named is minted.
- **Position sweep.** Not applicable, as §5 says: tracked text and a child's
  output, nothing exposed.
- **Prior art.** Stated, unpinned, and owed: compile-time layout assertions and
  width-once format languages (§2), and now the radio frame.

## 8. Revisit SN-19, 2026-11-22: the frame's pair field

⚑ Before this revisit the design read `ParcelField` as five arms and
`parcel-length` as the slots, the payload and the tag, which made the frames
2400, 1376 and 398 B, with 422 B the largest in-range sum at radio. The author
ruled at `records/author-calls.md:814`, option (b), that a route runs at its
narrowest pair padded inside wider frames. `SN10`'s revisit then gave every
frame a field naming its parcel's pair: `pf-pair`, 4 B, two 2 B little-endian
words at offset 0, the sixth arm of `ParcelField`, counted once per frame by
`parcel-length` (`docs/arcs/parts/shrednet-SN10.md:249`, `:256`;
`records/shrednet.md` SN-16). The frames are now 2404, 1380 and 402 B. The
largest in-range sum at radio is 426 B, still under the 500 B figure. Shape
B, the three homes, decisions 1, 2, 4 to 6 and 10 to 16, rows B1 to B5, B7
and B8, and the seventeen mutants with their red sets are unchanged.

What moved, each in place with its line count held through every cited range:
- the date;
- §2's field-table row, which gains `:860`, and its rows `:53` and `:54`;
- the measurement paragraph;
- decision 3, which admits the pair field at 4 B from its new line;
- decisions 7, 8 and 9;
- B6, now `pair + h × (link + key + check) + payload + tag`;
- MS7's wording;
- §6 item 1's text, which gains the pair row (one line of its prose folded),
  the totals and the arithmetic;
- item 6's radio floor, now 402 B.

§7's audit reads as it did on 2026-11-19.

**The budget line.** `SN11` fails a field with no line, so the pair field
needed one. `.planning/REACH-MODEL.md:860` states it at 4 B, the last row of
§12's wire budget table. It sits at the file's end, and the §12 heading
(`:616`) points to it, so that no line cited into §12 moves. The tag's line was
instead put on the payload's line, which this design's §3 item 2 counts as two
fields on one line. The wire bank's field table carries the row
``| the parcel's pair | `pf-pair` | 4 B | … |`` at `docs/banks/wire.md:833`, and
the profile totals read 2404, 1380 and 402 B at `:845-847`. The header column
stays the slots alone (336, 336, 126 B), so B8 reads it as before.

**Measured.** The run is in E355 SPEC §6. Steps 1 to 3 as amended, over
`E354`'s Step 1 as SN-16 amends it, read 26 passed and 0 failed at
`9b71e67c`. They read the same with `E358`'s Step 1 appended.

**Prior art.** No new fork. The field's precedent is Tor's proposal 340, a
`length u16` inside a fixed cell (FD-94, `records/findings.md:3600`), which
`SN10` already cites. The width-to-budget question stays owed research, as §2
states. Queries of `records/findings.md` for `pair field`, `field width`,
`budget line`, `BUILD_BUG_ON` and `Kaitai` matched nothing.
`static_assert` matched only the font-layout prose (`:527`, `:619`).

**Residue.** None owed by this row. `SN9` decision 9
(`docs/arcs/parts/shrednet-SN9.md:312`) states no frame length. Its decisions
3 and 14 carry the reach model's estimates (about 390 B radio, about 1.3 KB
tether, 2.4 KB pool), and those are the session's to weigh. Nothing here has
been read by a `pipeline-audit`.
