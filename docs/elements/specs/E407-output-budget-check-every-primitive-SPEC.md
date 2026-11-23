---
element: E407
slug: output-budget-check-every-primitive
title: "**The output budget check: every primitive output is held to its line in the wire budget, every output has a row, and an output with no …"
design: arcs/parts/crypto-primitives-K77.md
status: draft
updated: 2026-11-22
---

# E407 SPEC: **The output budget check: every primitive output is held to its line in the wire budget, every output has a row, and an output with no …

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/crypto-primitives-K77.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.
>
> Written 2026-11-22 against the working tree at `9498177b`. Text-level: no
> probe was run, since every target this SPEC leans on either exists as read
> below or waits on an unbuilt element. Nothing in the crypto lane is
> implemented until the memopts track finishes; this SPEC is for a later wave.

## 1. Deliverable

- **After this runs:** a new phase of `tools/test/run-tests.sh` reds on any
  primitive output whose stated size falls outside its line in the wire bank's
  Shard 6 field table, on any label value of `E207`'s three sums or any file
  under `lib/crypto/` that no row of Shard 6's output map names, on a map row
  whose output is gone, on a map line that names no field row, on the pair's
  measured seal expansion departing from its stated `16 B`, and on reading no
  rows at all.
- **Chosen shape:** Shape B of the design, one budget table and two gates with
  an output map beside it (`docs/arcs/parts/crypto-primitives-K77.md` §5, "Chosen:
  Shape B"), rows W1 to W7 and mutants MO1 to MO6, MT1 to MT7 as §5 and the
  audit's §7 state them. The map and its grammar are in the bank today
  (`docs/banks/wire.md:871-901`).
- **Non-goals:** no figure is written by this element: every admitted width is
  the field table's, every `L` is `E207`'s `digest-bits`, `derive-bits` and
  `duplex-bits`, and the one unlabelled size, the pair's `16 B`, is the map's
  row from RFC 8439 §2.8 (`docs/translations/aead-chacha20-poly1305.md`). No
  check that a placed output's size equals the parcel arm it fills (decision
  13, `shrednet/SN30`). No placement read from types (decision 14,
  `checker-core/CK60`). No row for the KEM, the signature, the PAKE, the
  wide-block peel or `crypto-primitives/K47`'s window identifier, none of which
  has a ruled size, a module or a label (decision 11). No edit to `E355`'s
  judge or SPEC.

### Prior art

`records/findings.md:1087` (FD-50) pins the post-quantum sizes against their
primary standards and finds no ML-KEM parameter set fits the radio row: the
departure W6 reports the day a KEM module lands against the blinding
element's `32 B`. `records/findings.md:3629` (FD-95) is the basis for the
duplex's 64-bit per-hop tag, the `8 B` that `x-seal t64` places on the
per-hop check. The design's queries of `records/findings.md` (`wire budget`,
`output size`, `size budget`, `budget table`, `output length`) found nothing
else on point. **Owed research, unpinned, shared with `shrednet/SN11`:** how
deployed systems hold a declared width to a budget written in a separate human
document (C11 `_Static_assert` over `sizeof`, Linux `BUILD_BUG_ON`, Rust
`const` assertions, Kaitai Struct, ASN.1 PER), and whether any compares
against a document rather than a number beside the code. No row of this SPEC
rests on that answer.

## 2. What the code forces

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| the bank, `docs/banks/wire.md:828-903` | the field table and the output map with its grammar, appended after the field table's grammar (design §6 items 1, 2) | landed: field table header `docs/banks/wire.md:831`, twelve rows to `docs/banks/wire.md:843` (the mark row now three: a seam name `24 B`, a keyed name `16 B`, the commitment `64 B`; the blinding element `32 B` with `classical` in `line`); the map's lead-in `docs/banks/wire.md:871`, header `docs/banks/wire.md:873`, 25 rows `docs/banks/wire.md:875-899` (18 labels, 7 modules), grammar `docs/banks/wire.md:901`, the count note `docs/banks/wire.md:903` | agrees. The map sits at `docs/banks/wire.md:871-903`; the brief's `870-903` counts the blank line before it |
| the label values, `docs/elements/specs/E207-domain-separator-SPEC.md:93-98` | three sums, `DigestUse`, `DeriveUse`, `DuplexUse`, one total `case` each in the witness | the sums carry three field sums: `Aud` (`a-hop`, `a-holder`, `a-asker`), `RStep` (`rs-node`, `rs-next`) and `TagLen` (`t64`, `t128`) (`docs/elements/specs/E207-domain-separator-SPEC.md:93-95`). A new `Aud` arm under a total `case` on `DeriveUse` alone would be printed by nobody | **constrains:** the witness holds one total `case` with no `_` arm per sum, six in all, and prints a count from them that W1 holds equal to the label lines printed (Step 2), `E212`'s `cover.chiral` form (`docs/elements/specs/E212-output-length-security-parameter-every-SPEC.md:115-120`) |
| `L` per value, `docs/elements/specs/E207-domain-separator-SPEC.md:102-104` | `digest-bits`, `derive-bits`, `duplex-bits` by total `case` | 512, 192; 256 for each `DeriveUse` arm; `tag-bits t`, `tag-bits t`, 0, 128, 128. `lib/crypto/domain.chiral` does not exist (`ls lib/crypto/` lists six files) | constrains. Every label row waits on `E207` built |
| the pair, `lib/crypto/poly1305.chiral:217-225` | the witness seals a fixed message and prints the expansion | `aead-seal` takes `key nonce aad pt`, answers `cc-empty` on a bad key or nonce length (`lib/crypto/poly1305.chiral:219-220`), else `ct` followed by the 16-byte tag | **constrains:** the witness seals with a 32 B key and a 12 B nonce, and a zero-length answer is a failed witness under W1 (an empty seal would read as expansion `-len(pt)`) |
| the module enumeration, `docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:100` | the front end writes the blob's root from `ls lib/crypto/*.chiral`, one import per file; `blob-owner` reads the extents | `chirality_blob_file "<lib>:<prog>" <root>` from `bin/chirality-resolve.sh` resolves a root into one blob (`tools/test/registration.sh:48`, `:58`); `bo-read` splits it into `BoExt` keyed by module name (`lib/evidence/blob-owner.chiral:46`, `:142`) | agrees. The blob also holds the closure's `prelude/` extents and `bo-root-key` (`lib/evidence/blob-owner.chiral:52`); W4 reads only keys opening `crypto/` |
| extent truth, `records/lenses/problems.md:3104` (PRB-235) | `bo-read`'s keys are the modules | a module can forge a key or swallow its neighbour's boundary, filing the neighbour's forms under its own key; the reader's redesign is `crypto-primitives/K76`, held on `records/author-calls.md:830` and `records/author-calls.md:832` | **constrains W4 and W1's extent clause** (below, "the extent question"). No other row reads an extent |
| the shared reader, `lib/evidence/budget-table.chiral` | one field-table parser both judges import (decision 2); `E355`'s SPEC moves its parser there by a revisit | the file does not exist; `E355`'s SPEC holds no mention of it (`grep -c budget-table` answers 0) and plans its parser inside its judge over `pin-lines` (`docs/elements/specs/E355-parcel-budget-check-every-parcel-SPEC.md:74`, `:77`). `E355` reads no `none` row's `admits`; this gate reads it on every field row a map row names (`docs/banks/wire.md:901`) | **constrains:** the reader parses `admits` on every row into a parsed set or prose, and each judge picks which rows it reads (Step 1). Who creates it, in either build order, is Step 1's |
| reading the bank, `lib/evidence/pin-text.chiral:67` | a row splitter over `pin-text`'s line index | `pin-lines` indexes the file in one pass; `str->i64` answers 0 on a non-digit, so `E355` reads a numeral only where its re-render equals the word (`docs/elements/specs/E355-parcel-budget-check-every-parcel-SPEC.md:75`) | constrains. The reader carries that numeral rule once, for both judges |
| the gate form, `records/author-calls.md:545-547`, `:698`; `tools/test/judge.sh:51` | a native judge on `E208`'s floor, built by `judge_build`, its import closure holding no crypto module | `judge_build` is at `tools/test/judge.sh:51`; `E355`'s judge imports `prelude/prelude`, `prelude/list`, `prelude/string`, `ports/ports`, `runtime/proc`, `evidence/expect`, `evidence/gate-judge`, `evidence/pin-text` (`docs/elements/specs/E355-parcel-budget-check-every-parcel-SPEC.md:77`) | agrees. This judge adds `evidence/budget-table` and `evidence/blob-owner`, whose imports are prelude and `surface/sexp` (`lib/evidence/blob-owner.chiral:36-39`); no `crypto/` module enters the closure |
| bank needles | a mutant needle spelled with its row context occurs once (audit §7, "For the SPEC") | the map's line cells repeat field cells: `per-hop check` and `the end-to-end tag` each occur in a field row and a map row | constrains. Each MT needle in §4 is a whole map row or its header, each occurring once; the front end refuses to run a mutant whose needle count is not 1 |
| names, decision 16 | `gob-`, `obw-`, `wbt-`, `output-budget`, `budget-table` free | unchanged since the design's grep; the only sites are the bank's map, this element's catalog and ledger rows and this file | agrees |

- **Constraints carried into §3:** six total cases in the witness and a count
  line; the empty-seal guard; the reader parses every row's `admits`; W4 keys
  on `crypto/` only; whole-row needles; the build order of Step 1.
- **Refusals:** none. Every target admits the chosen shape. The waits below are
  upstream elements and author calls, stated as waits.

**A map row with no file, and a file with no map row.** The judge treats both
as red, under W4. A file under `lib/crypto/` that no module row names is the
red case this element exists for (MO6). A module row naming a module with no
extent is "a row whose output is gone" (MT6), and the judge does not exempt a
row whose module is planned: an exemption list is a second statement of
build state, and a row that passes because its subject is absent is the
vacuous pass `docs/decisions/decision-census-gates.md:58` forbids. So the
`crypto/domain` row reds W4 until `E207`'s module lands, and the gate is
first green only after `E207` is built. That fixes the order in §3.

**The extent question.** Of the seven rows, only W4 and W1's clause "at least
one `crypto/` extent read" attribute anything by reading extents. W2, W3, W5,
W6 and W7 read the witness's printed lines and the bank, and no extent: they
hold without `records/author-calls.md:830`. W4's job is to see every module
file; under PRB-235 two adjacent new files, the first ending inside an open
`(import ...)`, file the second's forms under the first's key, so a file with
no map row loads and W4 never sees its key. That is exactly the red case the
element exists for, so W4 is sound only once the extent boundary cannot be
forged: **W4 and W1's extent clause wait on `records/author-calls.md:830`
ruled and `crypto-primitives/K76`'s reader built on that ruling.**
`records/author-calls.md:832` (the Term table) touches nothing this judge
reads: it reads no type and no form inside an extent. W4 lands with the rest
once that wait clears, and is not landed earlier as a weaker row. The listing
`ls lib/crypto/*.chiral` that writes the blob's root is immune to PRB-235; a
W4 keyed on that listing would hold without the wait, but the design keys W4
on extents as `blob-owner` reads them (catalog row; design §5, "The gate"),
so that change is a revisit of the design, returned in §5, and this SPEC does
not take it.

## 3. Change plan (ordered, commit-sized)

Waits outside this element, named once: `E207` built (`lib/crypto/domain.chiral`
with the six sums and the three `*-bits`); `E208`'s floor, built;
`records/author-calls.md:830` ruled with `crypto-primitives/K76` built (W4);
the memopts track finished (the author's standing order). `E212`, `E214`,
`E217`, `E244` are no waits (design §6, "Build order"). `E355` is no wait in
either order (Step 1).

### Step 0: the base check
- **Target:** none written; the implementation run records each reading.
- **Change:** confirm before Step 1: (a) the bank's two headers,
  `| field | parcel field | admits | line |` and `| output | stated | line |`,
  each occur once in `docs/banks/wire.md` at column 0, each followed by
  `|---|` separators; (b) the map's rows still number 18 labels and 7 modules,
  or whatever `E207`'s landed sums and `ls lib/crypto/*.chiral` then give,
  with any row the census adds landed in the same change as its module
  (`docs/banks/wire.md:903`); (c) whether `lib/evidence/budget-table.chiral`
  exists, which selects Step 1's branch; (d) the names of decision 16 still
  free; (e) the three doc items owed by this lane before the build, stated as
  waits on the orchestrating session and not done here: the commitment's line
  in `.planning/REACH-MODEL.md` beside `.planning/REACH-MODEL.md:860` and the
  hash row at `.planning/REACH-MODEL.md:517`, which still reads `32 B out`;
  requirement 7 at `docs/arcs/crypto-primitives-arc.md:145-161`, which still
  names the reach model's table and says "exceeds" where the row says
  departure; Shard 6's Build-state at `docs/banks/wire.md:268`, which still
  names `crypto-primitives/K77` where it should name `E407`. No row of the gate
  reads any of the three, so none blocks a step; each is owed before the gate's
  phase line is called done.
- **Size:** S, readings only.

### Step 1: the shared field-table reader. Rests on nothing outside this element
- **Target:** `lib/evidence/budget-table.chiral`, module `evidence/budget-table`
  (cat A), defs `wbt-`.
- **Change:**
  - **If the file does not exist** (this element builds before `E355`, or
    `E355` built with its parser inline): create it. Imports `prelude/prelude`,
    `prelude/list`, `prelude/string`, `evidence/pin-text` and nothing else.
    It holds: `wbt-cells (-> Str (List Str))`, one markdown row split into its
    trimmed cells, the leading and trailing `|` dropped; `wbt-num (-> Str
    (Maybe I64))`, a numeral read only where its re-render equals the word
    and the value is at least 0; `(data WbtAdmit () (wa-one (n I64))
    (wa-range (lo I64) (hi I64)) (wa-either (a I64) (b I64)) (wa-medium)
    (wa-prose (s Str)))`, `wbt-admit (-> Str WbtAdmit)` reading `<a> B`,
    `<a> to <b> B`, `<a> or <b> B` and `medium`, anything else `wa-prose`;
    `wbt-admits? (-> WbtAdmit I64 Bool)`, true only on `wa-one`, `wa-range`
    (inclusive, an inverted range admitting nothing) and `wa-either`;
    `(data WbtRow () (wbt-row (field Str) (arm Str) (admit WbtAdmit) (line Str)))`;
    `(data WbtR () (wbt-ok (rows (List WbtRow))) (wbt-no (why Str)))`;
    `wbt-find (-> PinLines Str I64)`, the one line index at which a header
    occurs exactly, or -1 where it occurs zero or several times;
    `wbt-table (-> PinLines Str (List (List Str)))`, the cell rows after a
    found header and its separator, up to the first line not opening `|`;
    `wbt-field-table (-> PinLines WbtR)`, the field table under its header,
    four cells per row, `wbt-no` on a missing header, zero rows or a row of
    another width. About 90 lines.
  - **If the file exists** (`E355` built first under its revised SPEC): import
    it, and confirm it exports the five readings this judge calls
    (`wbt-cells`, `wbt-find`, `wbt-table`, `wbt-field-table`, `wbt-admits?`)
    with `admits` parsed on `none` rows. A reader that leaves `none` rows'
    `admits` unparsed is extended in this step, the change confined to the
    reader and `E355`'s judge left reading only the rows it reads today.
  - **Who changes what after.** Whichever of `E355` and `E407` builds first
    lands the reader (design §6, "Build order"). If `E407` lands it, `E355`'s
    homed revisit moves `E355`'s plan onto it, and if `E355` is built by then
    with its parser inline, that revisit retires the inline parser; the
    shrednet lane owns both, and this element edits neither `E355`'s SPEC nor
    its judge. Two parsers of one grammar coexisting until that revisit lands
    is `E355`'s residue, named in §5.
- **Build rule:** `lib/evidence/` is outside the compiler's import closure;
  confirm by the registration witness's C1 keys holding no
  `evidence/budget-table` (`tools/test/registration.sh:58`). No compiler
  generation is owed, and the suite runs once on the result.
- **Size:** M, about 90 lines.

### Step 2: the witness. Waits on `E207` built
- **Target:** `tools/test/samples/e407/ob-sizes.chiral`, defs `obw-`.
- **Change:** imports `prelude/prelude`, `crypto/domain`, `crypto/poly1305`.
  - Six total `case`s with no `_` arm: `obw-aud-name`, `obw-rstep-name`,
    `obw-tlen-name` (each arm to its spelling, `a-hop` and so on), and
    `obw-digest-name`, `obw-derive-name`, `obw-duplex-name`, each arm to its
    spelling, a field arm joined to its field's name by one space
    (`d-slice a-hop`, `d-ratchet rs-node`, `x-seal t64`), the spellings the
    map's `output` cells carry.
  - Six counting cases, one per sum, no `_` arm, each arm to the number of
    values it contributes (a field arm to its field sum's count), summed into
    `count <n>`, printed first.
  - One line per label value, `label <spelling> <L>`, `<L>` from
    `digest-bits`, `derive-bits` or `duplex-bits`: the witness states no `L`
    of its own. The values are listed once, in one list per sum.
  - One line `measured crypto/poly1305 <e>`: `aead-seal` over a 32-byte key,
    a 12-byte nonce, empty `aad` and a 64-byte `pt`, `<e>` the answer's
    length less 64, and `measured-failed` in its place where the answer is
    empty.
- **Size:** S, about 70 lines.
- **Plus:** `tools/test/samples/e407/ob-sizes-mo5.chiral`, the witness with
  `obw-duplex-name`, the counting case and the duplex list given `x-extra`,
  for MO5. About 70 lines.

### Step 3: the judge. Waits on Steps 1 and 2; W4 waits on `records/author-calls.md:830`
- **Target:** `prog/gate-output-budget.chiral`, entry `gate-output-budget-main`,
  defs `gob-`.
- **Change:** imports `prelude/prelude`, `prelude/list`, `prelude/string`,
  `ports/ports`, `runtime/proc`, `evidence/expect`, `evidence/gate-judge`,
  `evidence/pin-text`, `evidence/budget-table`, `evidence/blob-owner`. Reads on
  stdin `cc <path>`, `tmp <dir>`, `budget <path>`, `blob <path>`, `witness
  <path>` and the mutant lines, `E355`'s stdin form. Compiles the witness with
  `cc` as its child and reads its stdout, every deadline its own through
  `evidence/gate-judge`. The map is read with `wbt-find` on
  `| output | stated | line |` and `wbt-table`, three cells per row: `output`
  a backticked word or two words, `stated` `label`, `<n> B (<basis>)` or
  `none`, `line` a field cell or a cell opening `none (` and closing `)`.
  - **W1** both headers found once; at least one map row; every map row three
    cells under the grammar; the witness compiled, ran, printed no
    `measured-failed`, and printed `count <n>` with `n` equal to its label
    lines and at least one; at least one extent keyed `crypto/`. Under a red
    W1 nothing else is judged.
  - **W2** each `label` line's spelling named by exactly one map row with
    `stated` `label`.
  - **W3** each map row with `stated` `label` names a spelling the witness
    printed.
  - **W4** each extent keyed `crypto/<m>` named by at least one module row
    `` `crypto/<m>` ``, and each module row names a key present.
  - **W5** each row's line is `none (<reason>)` or equal to exactly one field
    row's `field` cell, and that row's `admits` is not `wa-prose` and not
    `wa-medium`.
  - **W6** each row with a field line: for a label row, `L` divisible by 8 and
    `L/8` admitted by `wbt-admits?`; for a module row, `stated` `<n> B` and
    `n` admitted. A module row on a field line stating `none` is red.
  - **W7** each module row stating `<n> B` has a `measured` line equal to `n`,
    and each `measured` line names a module row stating `<n> B`. Not judged on
    a failed witness.
  - Each red prints its row, the map row or value, and the cause, one line
    each, as `E355`'s judge does.
- **Size:** L, about 240 lines.

### Step 4: the front end and the mutants. Waits on Step 3
- **Target:** `tools/test/output-budget.sh`.
- **Change:** builds the judge by `judge_build` (`tools/test/judge.sh:51`);
  writes the blob's root from `ls lib/crypto/*.chiral`, one `(import
  "crypto/<m>")` per file, and resolves it with `chirality_blob_file`
  (`tools/test/registration.sh:48`, `:58`); hands the judge the paths and
  runs it once clean, then once per mutant on a scratch copy of `lib/` or of
  the bank in its own `mktemp -d`, the scratch-copy form `E355`'s front end
  takes (`docs/elements/specs/E355-parcel-budget-check-every-parcel-SPEC.md`,
  Step 3), with an `edit`, a `drop` and an `add` beside `tools/test/route.sh:46-56`.
  Before each bank mutant it counts the needle with `grep -cF` and refuses to
  run on a count other than 1. It builds and lists only; every verdict is the
  judge's.
- **Size:** M, about 80 lines.

### Step 5: the phase line. Waits on Step 4 and on W4's wait
- **Target:** `tools/test/run-tests.sh`, one phase calling
  `tools/test/output-budget.sh`, its number taken when it lands.
- **Change:** one line, landed only with W1 to W7 all live.
- **Size:** S.

**What lands before what.** Step 1 rests on nothing and can land before
`E207` and in either order with `E355`. Steps 2 to 5 wait on `E207` as a
whole: the witness imports `crypto/domain`, and before it exists W4 reds the
`crypto/domain` row, so a module-rows-only gate before `E207` would be green
only with W2, W3 and every label case unrun, a weaker stand-in this SPEC does
not land. Step 5 also waits on `records/author-calls.md:830` through W4.

## 4. Conformance gate

- **Baseline:** no phase holds any primitive output to a line. `E355` (unbuilt)
  holds parcel field widths, `E212` (unbuilt) holds each `L` to its ruling;
  neither fails an output with no row.
- **Expected:** the new phase green on the tree, every mutant red on its named
  rows and no other row red unless named below.

| row | holds | convicted by |
|---|---|---|
| W1 | tables, rows, witness and extents read; counts agree | MO4, MT5 |
| W2 | every label value has exactly one row | MO5, MT1 |
| W3 | every label row names a value | MT4 |
| W4 | every `crypto/` file has a module row; every module row has its module | MO6, MT6 |
| W5 | every line is `none (…)` or one field row with a parsed `admits` | MT3 |
| W6 | every placed size inside its line | MO1, MO2, MT2, MT7 |
| W7 | the pair's measured expansion equals its stated size | MO3, MT7 |

**Mutants**, each run by Step 4 on its own scratch copy:

- **MO1** in scratch `crypto/domain`, `tag-bits`'s `t64` arm answers 72:
  `x-seal t64` is `9 B` against the per-hop check's `8 or 16 B`. W6 red.
- **MO2** in scratch `crypto/domain`, `digest-bits`'s `g-seam-name` arm answers
  256: `32 B` against a seam name's `24 B`. W6 red.
- **MO3** in scratch `crypto/poly1305`, `aead-seal`'s `bcat` takes the tag
  through `(bslice <tag> 0 12)`: measured 12 against stated 16. W7 red.
- **MO4** in scratch `crypto/domain`, `DuplexUse` gains `(x-extra)`, with arms
  in `duplex-bits` (64) and `enc-duplex` so the module itself loads; the
  committed witness's total cases refuse it. W1 red, the witness did not
  compile.
- **MO5** the MO4 lib with `ob-sizes-mo5.chiral` as the witness: `label
  x-extra 64` printed with no row. W2 red.
- **MO6** a new file `lib/crypto/kem-stub.chiral` in the scratch lib, holding
  `(module crypto/kem-stub (cat A) (alt upper))` and one def; the root written
  from the scratch listing imports it. W4 red. This is the mutant the element
  exists for.
- **MT1** the line `` | `x-seal t64` | label | per-hop check | `` dropped. W2 red.
- **MT2** the needle `` | per-hop check | `pf-check` | 8 or 16 B | `` made
  `` | per-hop check | `pf-check` | 16 B | ``: `x-seal t64`'s `8 B` outside it.
  W6 red.
- **MT3** the line `` | `x-seal t64` | label | per-hop check | `` made
  `` | `x-seal t64` | label | the per-hop MAC | ``. W5 red.
- **MT4** the line `` | `x-gone` | label | none (gone) | `` added after the
  map's `crypto/domain` row. W3 red.
- **MT5** the header `| output | stated | line |` made
  `| output | size | line |`. W1 red.
- **MT6** the line `` | `crypto/gone` | none | none (gone) | `` added after the
  map's `crypto/domain` row. W4 red.
- **MT7** the needle `` | `crypto/poly1305` | 16 B (RFC 8439 §2.8; `E254`) | ``
  made `` | `crypto/poly1305` | 12 B (RFC 8439 §2.8; `E254`) | ``: 12 outside
  the end-to-end tag's `16 B`, and measured 16 against stated 12. W6 and W7
  red.

Every row has a run mutant; MO4 and MO5 together show the label enumeration
is total, MO6 and MT6 that the module enumeration is two-sided. MO1, MO2,
MO4 and MO5 run on `E207`'s module; MO3, MO6, MT6 and MT7 on modules built
today.

- **Named phase:** the phase Step 5 adds to `tools/test/run-tests.sh`, its
  number taken when it lands.
- **Done when:** the phase is green on the tree, each of the thirteen mutants
  turns it red on exactly the rows named above with a cause line, and
  `records/author-calls.md:830`'s ruling has landed in the reader W4 reads.

## 5. Residue and links

- **Deliberately unbuilt:** a placed output's size against the width of the
  parcel arm it fills (decision 13, `shrednet/SN30`); placement read from types
  (decision 14, `checker-core/CK60`); rows for the KEM, signature, PAKE, peel
  and window identifier, each added with its ruled size by the change that
  lands its module or label (decision 11); the limit that placement is a
  declaration in the human tier, so a label put on the wire at a site the map
  calls `none` passes this gate (design §5, "The limit").
- **Waits, stated and not done here:** `E207` built; `records/author-calls.md:830`
  ruled and `crypto-primitives/K76` built (W4 only); the memopts track
  finished; the commitment's line in `.planning/REACH-MODEL.md` and the hash
  row at `.planning/REACH-MODEL.md:517`; requirement 7's text at
  `docs/arcs/crypto-primitives-arc.md:145-161`; Shard 6's Build-state at
  `docs/banks/wire.md:268` naming `E407`.
- **Follow-on:** `E355`'s SPEC revisit moving its field-table parser onto
  `lib/evidence/budget-table.chiral`, the shrednet lane's, homed in the queue;
  until it lands, two parsers of one grammar may coexist if `E355` builds
  first with its parser inline. A `revisit` of
  `docs/arcs/parts/crypto-primitives-K77.md` against PRB-235, returned by this
  run: keying W4 on the listing `ls lib/crypto/*.chiral` in place of
  `blob-owner`'s extents would hold without `records/author-calls.md:830`. The
  `crypto-primitives/K27` and `E212` site-row revisit against
  `records/author-calls.md:696` (design §6 item 6), no wait of this element,
  since the map already reads that ruling.
- **Drift, reported:** the design's §2 places the map's tables at
  `docs/banks/wire.md:828-867`; after the bank edits the field table runs
  `docs/banks/wire.md:831-843` and the map `docs/banks/wire.md:871-903`. The
  design names three total cases; `E207`'s sums carry three field sums more,
  each owing its own (§2).
- **Related:** [[arcs/parts/crypto-primitives-K77]], [[banks/wire]],
  [[arcs/crypto-primitives-arc]], [[arcs/shrednet-arc]], `E207`, `E208`,
  `E212`, `E214`, `E355`, `crypto-primitives/K76`, `crypto-primitives/K33`.
