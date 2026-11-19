---
row: shrednet/SN11
arc: shrednet
title: "the parcel budget check: a native judge joins three homes, each read once: the arms of `ParcelField` from `parcel.chiral`'s source, each arm's width from `parcel-field-width` through a witness compiled as the judge's child, and each arm's admitted widths from a field table in the wire bank's Shard 6 that cites its `.planning/REACH-MODEL.md` line; red on a width outside its row, on an arm with no row, on a row whose arm is gone, on a parcel over its medium's ceiling, and on a `parcel-length` that stopped summing the widths"
kind: tool
origin: new
req: 3
status: draft
updated: 2026-11-19
---

# shrednet/SN11: the parcel budget check

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.
>
> Written without `pack.py --start`, by the dispatch: `--start` moves the roster
> row (`docs/arcs/shrednet-arc.md:179`) to `designed`, and the arc is not this
> run's to edit. The row still reads `open`; the orchestrating session moves it.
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
| the field table: link id `1 to 2 B`, key material `16 to 32 B`, per-hop MAC `16 B` with `8 B truncated` in the shrink column, the blinding element `32 B classical`, the payload *"a fixed size, then 16 B"* with a parenthetical on the same line, a mark's digest `32 B`, and the `×H` row | `.planning/REACH-MODEL.md:618-626` | DESIGNED, prose |
| the profile rows: `H`, payload, a `~` header and total per row; the radio row named *"500 B MTU"* in its label | `.planning/REACH-MODEL.md:628-633`; `docs/banks/wire.md:249-254` | DESIGNED |
| *"The radio row binds"*: `H` is per medium because a 500 B MTU cannot carry the LAN profile | `.planning/REACH-MODEL.md:635-636` | DESIGNED |
| the tag's line added on the payload's line *"so the lines cited below do not move"* | `.planning/REACH-MODEL.md:625` | DESIGNED |
| the widths chosen: link id 2 B, key 32 B, check 8 B, tag 16 B; slot 42 B; 2400, 1376 and 398 B at the three pairs | `docs/arcs/parts/shrednet-SN10.md:242-247` | audited, `E354` minted |
| the one statement of the widths: `ParcelField`, arms `pf-link-id`, `pf-key`, `pf-check`, `pf-payload`, `pf-tag`, and `parcel-field-width` total over it, the payload arm answering `n`; `enc-parcel`, `dec-parcel` and `parcel-length` read it, *"and `SN11` compares each arm with its line"* | `shrednet-SN10.md:256`, the face `:274`, `:283-284`, what it fixes for `SN11` `:345-346` | audited |
| no length, form, version or count field on the wire, held by this check failing a field with no line | `shrednet-SN10.md:249` | audited |
| the blinding element no field of the frame, `SN31`'s | `shrednet-SN10.md:254` | audited |
| the pairs held once in code as `medium-pair?`, its authority the bank's rows | `docs/arcs/parts/shrednet-SN8.md:244` | audited, `E351` minted |
| the human-tier home of these widths moved to the bank by audit: *"the catalog row cites the bank in its place, as `SN8`'s audit did"* | `shrednet-SN10.md:438-440` | audited |
| the per-hop check at 8 B, the end-to-end pair at 16 B | `records/author-calls.md:637`, `:696` | ruled |
| the wire as the second budget, the author's words *"we dont take up shit for space on the wire"*; the session text beside them names §12's table as the gate | `records/author-calls.md:628` | ruled |
| every gate is chirality, no new gate in shell | `records/author-calls.md:546` | ruled 2026-10-03 |
| a native judge is built by the promoted binary, and *"its import closure holds no module that defines what it judges"* | `records/author-calls.md:545` | ruled 2026-10-03 |
| element judges import prelude, ports, runtime and evidence modules only, and reach their subject through children compiled by the compiler under test | `prog/gate-region-buffer.chiral:7-24`, `:51-57` | BUILT |
| a judge reading tracked text files and parsing a declared row format: the registration witness reads `tools/test/run-tests.sh` and `records/census-readings.md` on every run | `prog/gate-registration.chiral:1-22`; `records/census-readings.md:15-24` | BUILT, `E208` |
| a judge's file read, and the pin reader's line index | `lib/evidence/gate-judge.chiral:88` (`gj-read-path`); `lib/evidence/pin-text.chiral:1-19` | BUILT |
| a `case` missing a constructor is refused, `non-exhaustive case` | `lib/typing/diag.chiral:487` | BUILT |
| the name check's subject: names under `lib/protocol/shrednet/` and its outside file; the match exact across seven namespaces in both directions; the reserved component and bare words | `docs/arcs/parts/shrednet-SN41.md:268-270` | SPEC, `E342` |
| the candidate names `gate-parcel-budget`, `gate-parcel-budget-main`, `parcel-budget`, `gpb-`, `pbw-` | a grep of `lib/`, `prog/`, `tools/` and the catalog finds none | free |
| a gate for requirement 7, a primitive's output against its line | a grep of the crypto arc's roster for the budget table finds no row; `docs/arcs/crypto-primitives-arc.md:161` states the requirement | none |

**Measured against `E354`'s widths.** The reach model's header figures take a
16 B key, a 16 B MAC and a 32 B blinding element (`shrednet-SN10.md:62`). At
`E354`'s 42 B slot and no element, the header is 336 B at `H` 8 and 126 B at
`H` 3, against the bank's `~304 B` and `~134 B` (`docs/banks/wire.md:251-253`);
the radio total is 398 B against `~390 B`. Each sits under the 500 B ceiling,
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
`E354`'s pattern (`shrednet-SN8.md:273-278`; `shrednet-SN10.md:306-309`).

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
  verdict with no tracked review.

### Shape B: a field table in the wire bank's Shard 6, read by the judge

- **Form.** Shard 6 gains one table, one row per budget line: the field, the
  parcel arm it governs or `none` with its owner, the admitted widths in a
  declared grammar, and the reach-model line and ruling it takes them from.
  The profile table gains a pair, a ceiling and exact header and total figures.
  The judge reads the bank through `gj-read-path` and parses the two tables.
- **Costs.** A bank edit before the SPEC, and the tables' format becomes a
  contract the judge reads, as `records/census-readings.md`'s row format is
  for the registration witness (`records/census-readings.md:15-24`). A
  doc-audit run that rewrites the table's shape turns the gate red, loudly.
  The reach model keeps its pricing analysis and the bank holds what is
  admitted, so the two can drift as prose; each bank row cites its line, which
  is the doc tier's to keep.
- **Forbids.** A width with no tracked authority; a verdict changed by an
  untracked-tier edit; a budget a person cannot read without reading code.

### Shape C: the budget as a chirality module the judge imports

- **Form.** A test-tier module, `lib/evidence/` beside `pin-text`, holding one
  value per budget line; the bank points at it.
- **Costs.** No parsing. But the authority a person reads becomes code, the
  reach-model citations become comments, and the tree's test-tier modules hold
  readers and instruments, never authorities (`lib/evidence/pin-text.chiral:6-10`:
  it *"reads no file"*; a judge hands it the bytes). A widening is then two
  code edits in one diff by one hand, with no doc touched.
- **Forbids.** What B forbids, except the untracked-doc case, which it trades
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

**Chosen: Shape B.** It is the only shape in which the budget is tracked,
written for a person and outside the subject. A and D fail one of those three;
C keeps the third but moves a person's authority into code. B's cost is a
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
| 3 | the admitted widths: link id 1 to 2 B (`:620`); key material 16 to 32 B (`:621`); per-hop check 8 or 16 B (`:622`, admitted at 8 by `records/author-calls.md:637`, `:696`); end-to-end tag 16 B (`:625`, `:637`); payload the medium row's payload (`:625` *"a fixed size"*, `:628-633`). A departure is a width outside its row's set | RESOLVED | the lines and rulings cited; a range is the line's own statement, so a width inside it is no departure, and narrowing a range is a bank edit with its reason |
| 4 | a field with no line: every arm in the source's `ParcelField` form must be named by exactly one field row, else red; two rows naming one arm is red too | RESOLVED | the row; `shrednet-SN10.md:249` puts every new field through this |
| 5 | a line with no field: the blinding element (`:624`), `SN31`'s; the `×H` row (`:623`), arithmetic; a mark's digest (`:626`), inside the payload, `SN16`'s. Each is a row marked `none` with its owner, and is no failure. A row naming an arm the source no longer declares is red, a stale line | RESOLVED | `shrednet-SN10.md:254`; `docs/arcs/shrednet-arc.md:184` (`SN16`) |
| 6 | the witness must report every arm at every pair; a witness that does not compile against the subject is red, since its `case` over `ParcelField` has no `_` arm and a new arm is refused there (`non-exhaustive case`) | RESOLVED | `lib/typing/diag.chiral:487` |
| 7 | the ceiling: a parcel's `parcel-length` at most its medium's stated ceiling. Radio's is 500 B; pool and tether state none, and their rows carry `none` | RESOLVED | `:632`, `:635-636`. Every field inside its range sums to at most 422 B at radio, so today the ceiling binds only once a field is added; `SN31` and `SN36` add or widen fields, and this is the row that catches the sum |
| 8 | the sum: at each pair, `parcel-length` equals `h` times the three slot widths, plus the payload, plus the tag | RESOLVED | `shrednet-SN10.md:256`: `parcel-length` reads the widths; a literal `42` there passes `E354`'s golden files until a width moves |
| 9 | the profile table's header and total are exact figures the judge checks (336 and 2400, 336 and 1376, 126 and 398); the reach model's `~` estimates stay in the reach model as pricing | RESOLVED | §2's measurement; a figure printed beside a gate-read row and left unchecked is the drift the brief names |
| 10 | each profile row names its pair, and the witness answers `medium-pair?` true for it and a payload width equal to its payload. The ceremonial row is a route kind with no pair of its own and is marked so, skipped by name | RESOLVED | `shrednet-SN8.md:244`; `:633` |
| 11 | a pair `medium-pair?` admits beyond the bank's rows | DEFERRED(`E351`) | a predicate cannot be enumerated; `E351`'s gate tries outside pairs (`shrednet-SN8.md` gate rows, the `(7 7)` and `(2048 3)` refusals that `E354` repeats at `shrednet-SN10.md:317-318`) |
| 12 | no vacuous pass: a table not found, or zero field rows, or zero profile rows with a pair, is red | RESOLVED | a gate that reads nothing passes by looking at nothing (`docs/decisions/decision-scope.md`, as `records/author-calls.md:55` cites it) |
| 13 | form independence: `parcel-field-width` takes the form erased (`shrednet-SN10.md:283`), so one width serves both forms; the witness runs at `parcel-crypto-form` and `SN30` changes no width | RESOLVED | `shrednet-SN10.md:255`, `:350-354` |
| 14 | the gate form: native, on `E208`'s floor, front end building and listing only | RESOLVED | `records/author-calls.md:546`, `:545` |
| 15 | names: the judge `prog/gate-parcel-budget.chiral`, entry `gate-parcel-budget-main`, top-level defs prefixed `gpb-`; the front end `tools/test/parcel-budget.sh`; the witness `tools/test/samples/e<NN>/pb-widths.chiral`, defs prefixed `pbw-`. None is a shrednet name under `E342`'s subject set, none collides exactly, and no component is a reserved word; prose "frame" stays prose, as `SN41` keeps it | RESOLVED | §2's grep; `shrednet-SN41.md:268-270`, the `frame` row of its table |
| 16 | the table grammar the judge reads, stated in Shard 6 beside the tables: field table header `\| field \| parcel field \| admits \| line \|`; `parcel field` a backticked arm or `none (<owner>)`; `admits` one of `<a> B`, `<a> to <b> B`, `<a> or <b> B`, `medium`. Profile table header `\| profile \| pair \| H \| payload \| ceiling \| header \| total \|`; `pair` as `(2048 8)` or `none (<reason>)`; `ceiling` `<n> B` or `none`; header and total exact in bytes | RESOLVED | the registration witness's declared row format (`records/census-readings.md:23-25`) |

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
  pair (decision 12).
- **B2** every arm of the source's `ParcelField` form named by exactly one
  field row (decision 4).
- **B3** every field row naming an arm names one the source declares
  (decision 5).
- **B4** the witness compiles and reports every arm at every pair; each width
  inside its row's admitted set (decisions 3, 6).
- **B5** each profile row's pair admitted by `medium-pair?`, and `pf-payload`'s
  width equal to its payload (decision 10).
- **B6** `parcel-length` equal to `h × (link + key + check) + payload + tag` at
  each pair (decision 8).
- **B7** `parcel-length` at most the ceiling where one is stated (decision 7).
- **B8** the profile row's header and total equal to `h × (link + key + check)`
  and to `parcel-length` (decision 9).

**Mutants**, each one edit to a scratch copy that the front end makes, each
reddening its pinned rows and no other:

- on `parcel.chiral`: **MS1** `pf-key` answers 33 (B4); **MS2** `pf-check` 12
  (B4); **MS3** `pf-tag` 8 (B4); **MS4** `pf-link-id` 3 (B4); **MS5** an arm
  `pf-extra` with width 4, the witness given its case (B2); **MS6** the same
  arm with the committed witness (B4, refused); **MS7** `pf-key` 16, inside its
  range, with `parcel-length` written as the literal `42 h + n + 16` (B6, B8);
  **MS8** `pf-payload` answering `n + 1` (B5).
- on the bank: **MT1** `pf-tag`'s row removed (B2); **MT2** the key row
  narrowed to `16 B` (B4); **MT3** radio's ceiling `390 B` (B7); **MT4** the
  pool row's header `304` (B8); **MT5** the field table's header row renamed
  (B1); **MT6** a row naming `pf-gone` (B3).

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
  1. [[banks/wire]] Shard 6 gains the field table and the profile table's new
     columns in decision 16's grammar, the figures of decision 9, the ceremonial
     row marked, and its home line naming the table as the gate's authority;
     its build-state line names this element.
  2. A revisit of the arc: requirement 3's observation and row `SN11`'s text
     re-pointed from `.planning/REACH-MODEL.md:618-626` to the bank's field
     table (`docs/arcs/shrednet-arc.md:149-150`, `:179`), edited in place.
  3. Optional, so the two statements point at each other:
     `.planning/REACH-MODEL.md:616`'s heading gains a pointer to the bank's
     table, on the same line so no cited line moves.
  4. Reported, not opened here: requirement 7's gate, a primitive's output
     against the same table, has no crypto row.
- **Catalog row:**
  `| E<NN> | **The parcel budget check: every parcel field's width is held to its line in the wire budget, every field has a line, and every parcel fits its medium.** A native judge, prog/gate-parcel-budget.chiral on E208's floor, joins three homes each read once: the arms of ParcelField read from lib/protocol/shrednet/parcel.chiral's source, each arm's width and parcel-length from parcel-field-width through a witness compiled by the compiler under test as the judge's child, and the admitted widths from the field table in the wire bank's Shard 6, each row citing its .planning/REACH-MODEL.md line and ruling; red on a width outside its row, an arm with no row, a row whose arm is gone, a witness that does not compile against the subject, a parcel over its medium's ceiling (radio 500 B), a parcel-length that is not the sum of its widths, a stale header or total in the bank, and on reading no rows | tool | none pinned; compile-time layout assertions (C11 _Static_assert over sizeof, Linux BUILD_BUG_ON, Rust const asserts over size_of) and width-once format languages (Kaitai Struct, ASN.1 PER), owed research | internal | requirement 3 of the shrednet arc: the budget check fails a field whose width departs from its line; the widths stated once by E354 (shrednet/SN10 decision 16), the budget tracked in the human tier by decisions/decision-ai-tier, the gate native by records/author-calls.md:546 and its judge importing nothing it judges by :545; shrednet/SN36 widens no field without it | SH |`
- **Ledger row:**
  `| E<NN> | parcel-budget | design | the parcel budget check: the judge prog/gate-parcel-budget.chiral and front end tools/test/parcel-budget.sh; the witness tools/test/samples/e<NN>/pb-widths.chiral; the field table and profile columns in docs/banks/wire.md Shard 6; rows B1 to B8; mutants MS1 to MS8 on parcel.chiral and MT1 to MT6 on the bank | shrednet/SN11, E354, E351, E208, E342, shrednet/SN31, shrednet/SN36 | SH |`
- **Size:** about six files and 420 lines, on `E354`'s planned gate (judge
  about 300, front end 50, `shrednet-SN10.md:413-419`) scaled to a judge with
  no codec rows. The judge, about 260 lines: a markdown row splitter over
  `pin-text`'s line index, the `ParcelField` form reader, the join and eight
  rows. The front end, about 60, making fourteen scratch copies. The witness,
  about 40, and one mutant witness for MS5. The bank edit, about 25 lines in
  Shard 6. One phase line in `tools/test/run-tests.sh`, its number taken when
  the SPEC lands. No compiler generation: no file the compiler imports changes.
- **Opened rows:** none; item 4 above is reported for the crypto arc.
- **Next step:** the design audit (`pipeline-audit`, DESIGN level), after the
  roster row moves to `designed`.
