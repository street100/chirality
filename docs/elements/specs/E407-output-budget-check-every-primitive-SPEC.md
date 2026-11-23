---
element: E407
slug: output-budget-check-every-primitive
title: "**The output budget check: every primitive output is held to its line in the wire budget, every output has a row, and an output with no …"
design: arcs/parts/crypto-primitives-K77.md
status: audited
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
>
> ⚑ *2026-11-22, the SPEC audit (§6):* brought level with the design's §8
> (`docs/arcs/parts/crypto-primitives-K77.md:544-684`, the revisit recorded as
> CP-96 in `records/crypto-primitives.md`). W4 and W1's module clause are keyed
> on the file listing under `lib/crypto/`, the judge reads no blob, and no row
> waits on `records/author-calls.md:830`. Where an old reading is kept, it is
> marked ⚑ beside its replacement.

## 1. Deliverable

- **After this runs:** a new phase of `tools/test/run-tests.sh` reds on any
  primitive output whose stated size falls outside its line in the wire bank's
  Shard 6 field table, on any label value of `E207`'s three sums or any
  `.chiral` file under `lib/crypto/`, at any depth, that no row of Shard 6's
  output map names, on a map row whose output is gone, on a map line that
  names no field row, on the pair's measured seal expansion departing from its
  stated `16 B`, on a listing of `lib/crypto/` that does not read cleanly, and
  on reading no rows at all. ⚑ *2026-11-22, §7: a file of any of the three importable extensions, `.chiral`, `.port` and `.manifest`, and the listing read through `lib/evidence/file-listing.chiral`, the reader `E214`'s census shares.*
- **Chosen shape:** Shape B of the design, one budget table and two gates with
  an output map beside it (`docs/arcs/parts/crypto-primitives-K77.md` §5, "Chosen:
  Shape B"), rows W1 to W7 as §5, the audit's §7 and the revisit's §8 state
  them, and mutants MO1 to MO9, MT1 to MT14: the design's thirteen, §8's MO7,
  and nine this SPEC's audit adds against the listing and the reader (§4). The
  map and its grammar are in the bank today (`docs/banks/wire.md:871-914`). ⚑ *§7: rows W1 to W8, W8 the listing; mutants MO1 to MO13, MT1 to MT14.*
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
| the bank, `docs/banks/wire.md:828-914` | the field table and the output map with its grammar, appended after the field table's grammar (design §6 items 1, 2) | landed: field table header `docs/banks/wire.md:831`, twelve rows to `docs/banks/wire.md:843` (the mark row now three: a seam name `24 B`, a keyed name `16 B`, the commitment `64 B`; the blinding element `32 B` with `classical` in `line`); the map's lead-in `docs/banks/wire.md:871`, header `docs/banks/wire.md:873`, 25 rows `docs/banks/wire.md:875-899` (18 labels, 7 modules; ⚑ *2026-11-23: 36 rows `docs/banks/wire.md:875-910`, 29 labels and 7 modules, the eleven labels of `docs/elements/specs/E207-domain-separator-SPEC.md` §8 and §10 appended at the map's end*), grammar `docs/banks/wire.md:912`, the count note `docs/banks/wire.md:914` | agrees. The map sits at `docs/banks/wire.md:871-914`; the brief's `870-903` counts the blank line before it |
| the label values, `docs/elements/specs/E207-domain-separator-SPEC.md:93-98` | three sums, `DigestUse`, `DeriveUse`, `DuplexUse`, one total `case` each in the witness | the sums carry three field sums: `Aud` (`a-hop`, `a-holder`, `a-asker`), `RStep` (`rs-node`, `rs-next`) and `TagLen` (`t64`, `t128`) (`docs/elements/specs/E207-domain-separator-SPEC.md:93-95`). ⚑ *2026-11-23: five field sums, `LogKey` (`lk-start`, `lk-seal`, `lk-mac`) and `NonceMode` (`nm-duplex`, `nm-chacha`, `nm-parent`) joining, `docs/elements/specs/E207-domain-separator-SPEC.md` §8 (`:694-698`) and §10 (`:1004-1007`).* A new `Aud` arm under a total `case` on `DeriveUse` alone would be printed by nobody | **constrains:** the witness holds one total `case` with no `_` arm per sum, six in all (⚑ *2026-11-23: eight, `docs/elements/specs/E207-domain-separator-SPEC.md:1211-1215`*), and prints a count from them that W1 holds equal to the label lines printed (Step 2), `E212`'s `cover.chiral` form (`docs/elements/specs/E212-output-length-security-parameter-every-SPEC.md:115-120`). Thirteen arms, eighteen values (`docs/elements/specs/E207-domain-separator-SPEC.md:96-98`; ⚑ *2026-11-23: eighteen arms, twenty-nine values, `docs/elements/specs/E207-domain-separator-SPEC.md:1211-1215`*) |
| `L` per value, `docs/elements/specs/E207-domain-separator-SPEC.md:102-104` | `digest-bits`, `derive-bits`, `duplex-bits` by total `case` | 512, 192; 256 for each `DeriveUse` arm (⚑ *2026-11-23: 512, 192, 512, 128 with `g-log-link` and `g-log-agg`; 256 for each of the nine `DeriveUse` arms, `docs/elements/specs/E207-domain-separator-SPEC.md` §8 (`:694-698`) and §10 (`:1004-1007`)*); `tag-bits t`, `tag-bits t`, 0, 128, 128. `lib/crypto/domain.chiral` does not exist (`ls lib/crypto/` lists six files) | constrains. Every label row waits on `E207` built |
| the pair, `lib/crypto/poly1305.chiral:217-225` | the witness seals a fixed message and prints the expansion | `aead-seal` takes `key nonce aad pt`, answers `cc-empty` on a bad key or nonce length (`lib/crypto/poly1305.chiral:219-220`), else `ct` followed by the 16-byte tag | **constrains:** the witness seals with a 32 B key and a 12 B nonce, and a zero-length answer is a failed witness under W1 (an empty seal would read as expansion `-len(pt)`) |
| the module enumeration, `docs/arcs/parts/crypto-primitives-K77.md:561-569` (§8) | the front end lists every `.chiral` file under `lib/crypto/` at any depth and hands the judge one `module crypto/<p>` line per file, `<p>` the path below `lib/crypto/` less `.chiral`; the judge resolves no blob | the key is the root-relative path (`MAP.md:54-64`); every file under `lib/` today has a key of lowercase-led segments of `a-z`, `0-9` and `-` joined by `/` (a `find lib -name '*.chiral'` read at this audit: 0 exceptions); `lib/crypto/` holds six regular files, no subdirectory and no symlink, and `find lib prog -type l` answers nothing | agrees. ⚑ *Was:* the front end wrote a blob root from `ls lib/crypto/*.chiral` and `blob-owner` read the extents (`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:100`, `tools/test/registration.sh:48`, `:58`, `lib/evidence/blob-owner.chiral:46`, `:142`); the design's §8 re-keyed it. ⚑ *§7: the importable extensions are three (`MAP.md:28`, `bin/chirality-resolve.sh:65`), so the enumeration lists `.port` and `.manifest` beside `.chiral`; `lib/crypto/` holds six `.chiral` files and neither other kind today* |
| extent truth, `records/lenses/problems.md:3104` (PRB-235) | no row reads an extent (§8, `docs/arcs/parts/crypto-primitives-K77.md:573-578`) | a module can forge a key or swallow its neighbour's boundary in a blob, never its neighbour's file; the listing comes from the file system | agrees: PRB-235 reaches no row. MO7 is its swallow, green through extents and red from the listing (§4). ⚑ *Was:* "constrains W4 and W1's extent clause", waiting on `records/author-calls.md:830` and `crypto-primitives/K76` |
| the listing crossing into the judge, `docs/elements/specs/E355-parcel-budget-check-every-parcel-SPEC.md:66` | one `module` line per file | the judge reads its stdin as lines; a file name may hold a newline, a space, a leading dash or a dot, and an entry may be a symlink whose target lies outside `lib/crypto/` (or a symlinked directory the resolver walks through) | **constrains:** the front end hands the judge counts beside the lines (Step 4), so a name that splits into two lines changes the line count against a count no name can change, and the judge refuses a key outside the key grammar, a repeated key and any symlink (W1, Step 3; MO8, MO9). ⚑ *§7: the counts are per root tag, the refusals are `evidence/file-listing`'s under row W8, and the front end lists by the shared `fls_list`, so `E214`'s census and this gate take one predicate for what a file is* |
| the shared reader, `lib/evidence/budget-table.chiral` | one field-table parser both judges import (decision 2); `E355`'s SPEC moves its parser there by a revisit | the file does not exist; `E355`'s SPEC holds no mention of it (`grep -c budget-table` answers 0) and plans its parser inside its judge over `pin-lines` (`docs/elements/specs/E355-parcel-budget-check-every-parcel-SPEC.md:74`, `:77`). `E355` reads no `none` row's `admits`; this gate reads it on every field row a map row names (`docs/banks/wire.md:912`) | **constrains:** the reader parses `admits` on every row into a parsed set or prose, and each judge picks which rows it reads (Step 1). Who creates it, in either build order, is Step 1's |
| reading the bank, `lib/evidence/pin-text.chiral:67` | a row splitter over `pin-text`'s line index | `pin-lines` indexes the file in one pass; `str->i64` answers 0 on a non-digit, so `E355` reads a numeral only where its re-render equals the word (`docs/elements/specs/E355-parcel-budget-check-every-parcel-SPEC.md:75`) | constrains. The reader carries that numeral rule once, for both judges |
| the gate form, `records/author-calls.md:545-547`, `:698`; `tools/test/judge.sh:51` | a native judge on `E208`'s floor, built by `judge_build`, its import closure holding no crypto module | `judge_build` is at `tools/test/judge.sh:51`; `E355`'s judge imports `prelude/prelude`, `prelude/list`, `prelude/string`, `ports/ports`, `runtime/proc`, `evidence/expect`, `evidence/gate-judge`, `evidence/pin-text` (`docs/elements/specs/E355-parcel-budget-check-every-parcel-SPEC.md:77`) | agrees. This judge adds `evidence/budget-table` only; no `crypto/` module enters the closure. ⚑ *Was:* it also added `evidence/blob-owner`, dropped by §8 (`docs/arcs/parts/crypto-primitives-K77.md:565`) |
| bank needles | a mutant needle spelled with its row context occurs once (audit §7, "For the SPEC") | the map's line cells repeat field cells: `per-hop check` and `the end-to-end tag` each occur in a field row and a map row | constrains. Each MT needle in §4 is a whole map row, a field-row prefix or a header, each occurring once; the front end refuses to run a mutant whose needle count is not 1 |
| names, decision 16 | `gob-`, `obw-`, `wbt-`, `output-budget`, `budget-table` free | unchanged since the design's grep; the only sites are the bank's map, this element's catalog and ledger rows and this file | agrees. ⚑ *§7: `fl-` is taken (`fl-head`, `fl-tail` at `lib/lowering/compile-front.chiral:272`, `:274`); `fls-`, `fls_list` and `file-listing` are (grep, 0 hits)* |

- **Constraints carried into §3:** six total cases (⚑ *2026-11-23: eight, `docs/elements/specs/E207-domain-separator-SPEC.md:1211-1215`*) in the witness and a count
  line; the empty-seal guard; the reader parses every row's `admits`; W4 keys
  on the listing of `lib/crypto/` at any depth, handed over with its counts;
  whole-row needles; the build order of Step 1. ⚑ *§7: the listing through `evidence/file-listing` and `fls_list`, all three importable extensions, and the build order of Step 1b.*
- **Refusals:** none. Every target admits the chosen shape. The waits below are
  upstream elements, stated as waits.

**A map row with no file, and a file with no map row.** The judge treats both
as red, under W4. A file under `lib/crypto/` that no module row names is the
red case this element exists for (MO6, MO7). A module row naming no listed
file is "a row whose output is gone" (MT6), and the judge does not exempt a
row whose module is planned: an exemption list is a second statement of
build state, and a row that passes because its subject is absent is the
vacuous pass `docs/decisions/decision-census-gates.md:58` forbids. So the
`crypto/domain` row reds W4 until `E207`'s module lands, and the gate is
first green only after `E207` is built. That fixes the order in §3.

**The extent question, settled by the design's §8.** No row reads an extent.
W4 compares the listed keys with the module rows' `output` cells, W1's clause
reads at least one `module` line, and W2, W3, W5, W6 and W7 read the witness's ⚑ *§8: the at-least-one clause over the listing is W8's (§7).*
printed lines and the bank (`docs/arcs/parts/crypto-primitives-K77.md:553-571`).
The witness's enumeration is the checker's totality over the sums it installs;
a swallow inside its closure leaves `domain`'s sums uninstalled and the
witness uncompiled, a W1 red (`docs/arcs/parts/crypto-primitives-K77.md:624-630`).
A module whose `(module ...)` key differs from its path is listed by its path,
which is how every import resolves it. ⚑ *Was:* W4 and W1's extent clause
waited on `records/author-calls.md:830` ruled and `crypto-primitives/K76`
built, and the listing form was returned to the design as a revisit; CP-96
took it.

## 3. Change plan (ordered, commit-sized)

Waits outside this element, named once: `E207` built (`lib/crypto/domain.chiral`
with the six sums (⚑ *2026-11-23: eight, `docs/elements/specs/E207-domain-separator-SPEC.md:1211-1215`*) and the three `*-bits`); `E208`'s floor, built; the memopts
track finished (the author's standing order). `E212`, `E214`, `E217`, `E244`
are no waits (design §6, "Build order"). `E355` is no wait in either order
(Step 1). ⚑ *§7: nor is `E214` for the shared listing reader, in either order (Step 1b).* ⚑ *Was also:* `records/author-calls.md:830` ruled with
`crypto-primitives/K76` built, for W4; dropped by the design's §8.

### Step 0: the base check
- **Target:** none written; the implementation run records each reading.
- **Change:** confirm before Step 1: (a) the bank's two headers,
  `| field | parcel field | admits | line |` and `| output | stated | line |`,
  each occur once in `docs/banks/wire.md` at column 0, each followed by
  `|---|` separators; (b) the map's rows still number 18 labels and 7 modules (⚑ *2026-11-23: 29 labels and 7 modules, `docs/elements/specs/E207-domain-separator-SPEC.md` §10*),
  or whatever `E207`'s landed sums and the listing of Step 4 (every `.chiral`
  file under `lib/crypto/`, at any depth) then give, with any row the census ⚑ *§7: every `.chiral`, `.port` and `.manifest` file; and (f) whether `lib/evidence/file-listing.chiral` exists, which selects Step 1b's branch* ⚑ *§8: (f) read again on the HEAD a rebuilt step lands on (`records/author-calls.md:828`).*
  adds landed in the same change as its module (`docs/banks/wire.md:914`);
  (c) whether `lib/evidence/budget-table.chiral` exists, which selects Step
  1's branch; (d) the names of decision 16 still free; (e) the two doc items
  owed by this lane before the build, stated as waits on the orchestrating
  session and not done here: the commitment's line in
  `.planning/REACH-MODEL.md` beside `.planning/REACH-MODEL.md:860` and the
  hash row at `.planning/REACH-MODEL.md:517`, which still reads `32 B out`;
  requirement 7 at `docs/arcs/crypto-primitives-arc.md:145-161`, which still
  names the reach model's table and says "exceeds" where the row says
  departure. No row of the gate reads either, so neither blocks a step; each
  is owed before the gate's phase line is called done. ⚑ *Was a third item:*
  Shard 6's Build-state naming `E407`, now landed (`docs/banks/wire.md:268`).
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
    `<a> to <b> B`, `<a> or <b> B` and `medium`, the whole cell and nothing
    after it, anything else `wa-prose`;
    `wbt-admits? (-> WbtAdmit I64 Bool)`, true only on `wa-one`, `wa-range`
    (inclusive, an inverted range admitting nothing) and `wa-either`;
    `(data WbtRow () (wbt-row (field Str) (arm Str) (admit WbtAdmit) (line Str)))`;
    `(data WbtR () (wbt-ok (rows (List WbtRow))) (wbt-no (why Str)))`;
    `wbt-find (-> PinLines Str I64)`, the one line index at which a header
    occurs exactly, or -1 where it occurs zero or several times;
    `wbt-table (-> PinLines Str (List (List Str)))`, the cell rows after a
    found header and its separator, up to the first line not opening `|`;
    `wbt-field-table (-> PinLines WbtR)`, the field table under its header,
    four cells per row, `wbt-no` with a named reason on each refusal:
    `header absent`, `header repeated`, `no rows`, `width <n> at <field>`,
    `field repeated <field>`. About 95 lines.
  - **If the file exists** (`E355` built first under its revised SPEC): import
    it, and confirm it exports the five readings this judge calls
    (`wbt-cells`, `wbt-find`, `wbt-table`, `wbt-field-table`, `wbt-admits?`)
    with `admits` parsed on `none` rows and the five named refusals. A reader
    that lacks either is extended in this step, the change confined to the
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
- **Gate:** none of its own. Nothing imports the reader until a judge does,
  and its refusals are convicted by this gate's mutants (MT2, MT3, MT8, MT11,
  MT12) once Step 4 runs, or by `E355`'s if that judge imports it first. A
  Step 1 committed alone is an uncalled module, never a green row.
- **Size:** M, about 95 lines.

### Step 2: the witness. Waits on `E207` built
- **Target:** `tools/test/samples/e407/ob-sizes.chiral`, defs `obw-`.
- **Change:** imports `prelude/prelude`, `crypto/domain`, `crypto/poly1305`.
  - Six total `case`s with no `_` arm: `obw-aud-name`, `obw-rstep-name`, ⚑ *2026-11-23: eight, `obw-logkey-name` and `obw-nmode-name` (grep, 0 hits) joining for `LogKey` and `NonceMode`, `docs/elements/specs/E207-domain-separator-SPEC.md` §10*
    `obw-tlen-name` (each arm to its spelling, `a-hop` and so on), and
    `obw-digest-name`, `obw-derive-name`, `obw-duplex-name`, each arm to its
    spelling, a field arm joined to its field's name by one space
    (`d-slice a-hop`, `d-ratchet rs-node`, `x-seal t64`), the spellings the
    map's `output` cells carry.
  - Six counting cases (⚑ *2026-11-23: eight, `docs/elements/specs/E207-domain-separator-SPEC.md:1211-1215`*), one per sum, no `_` arm, each arm to the number of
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

### Step 3: the judge. Waits on Steps 1 and 2
- **Target:** `prog/gate-output-budget.chiral`, entry `gate-output-budget-main`,
  defs `gob-`.
- **Change:** imports `prelude/prelude`, `prelude/list`, `prelude/string`,
  `ports/ports`, `runtime/proc`, `evidence/expect`, `evidence/gate-judge`,
  `evidence/pin-text`, `evidence/budget-table`. Reads on stdin `cc <path>`, ⚑ *§7: imports `evidence/file-listing` too*
  `tmp <dir>`, `budget <path>`, `witness <path>`, `files <n>`, `links <k>`,
  the `module crypto/<p>` and `link <p>` lines of Step 4's listing, and the ⚑ *§7: the listing is `files L <n>`, `links L <k>` and `module L <key> <ext>`, no `link` line* ⚑ *§8: the listing arrives as `listing <path>`, a file holding `fls_list`'s whole output, beside `emitter <path>`; no listed text is a stdin line.*
  mutant lines, `E355`'s stdin form. ⚑ *Was:* `blob <path>` and an import of
  `evidence/blob-owner`, dropped by §8. Compiles the witness with
  `cc` as its child and reads its stdout, every deadline its own through
  `evidence/gate-judge`. The map is read with `wbt-find` on
  `| output | stated | line |` and `wbt-table`, three cells per row: `output`
  a backticked word or two words, `stated` `label`, `<n> B (<basis>)` or
  `none`, `line` a field cell or a cell opening `none (` and closing `)`,
  each cell whole with nothing after its closing mark.
  - **W1** both headers found once; the field table read `wbt-ok`; at least
    one map row; every map row three cells under the grammar; no `output`
    cell repeated; the witness compiled, ran, printed no `measured-failed`,
    and printed `count <n>` with `n` equal to its label lines and at least
    one; the listing: `links` 0 (a symlink under `lib/crypto/` is red, whatever
    its target), the `module` lines numbering exactly `files`, at least one,
    each key lowercase-led segments of `a-z`, `0-9` and `-` joined by `/`,
    and no key repeated. Under a red W1 nothing else is judged. ⚑ *§7: the listing clause, from `the listing:` to here, leaves W1 and is row W8, judged first through `evidence/file-listing`; W1 keeps the tables, the rows and the witness.*
  - **W2** each `label` line's spelling named by exactly one map row with
    `stated` `label`.
  - **W3** each map row with `stated` `label` names a spelling the witness
    printed.
  - **W4** each listed key `crypto/<p>` named by a module row
    `` `crypto/<p>` ``, and each module row names a listed key.
    ⚑ *Was:* keyed on the blob's extents keyed `crypto/`. ⚑ *§7: a listed key is any `module L crypto/<p> <ext>` entry, whatever its extension.*
  - **W5** each row's line is `none (<reason>)` or equal to exactly one field
    row's `field` cell, and that row's `admits` is not `wa-prose` and not
    `wa-medium`.
  - **W6** each row with a field line: for a label row, `L` divisible by 8 and
    `L/8` admitted by `wbt-admits?`; for a module row, `stated` `<n> B` and
    `n` admitted. A module row on a field line stating `none` is red.
  - **W7** each module row stating `<n> B` has a `measured` line equal to `n`,
    and each `measured` line names a module row stating `<n> B`. Not judged on
    a failed witness.
  - Each red prints its row, the map row, value or listed key, and the cause,
    one line each, as `E355`'s judge does.
- **Size:** L, about 260 lines.

### Step 4: the front end and the mutants. Waits on Step 3
- **Target:** `tools/test/output-budget.sh`.
- **Change:** builds the judge by `judge_build` (`tools/test/judge.sh:51`);
  lists `$L/crypto` (`$L` the clean or scratch `lib/`) by `find` with no
  option that follows a link, every path handed to `find` absolute and built
  by the script, so no file name is ever an argument: ⚑ *§7: replaced by one call, `fls_list L "$L" crypto`, the shared emitter in `tools/test/judge.sh`; the three items below are the old predicate*
  - `files <n>`, `n` the NUL count of
    `find "$L/crypto" ! -type d ! -type l -name '*.chiral' -print0`; ⚑ *§7: `-type f`, the resolver's test (`bin/chirality-resolve.sh:181`), over each extension of `CHIRALITY_EXTS`; a FIFO is unlisted, as the resolver does not resolve it*
  - `links <k>`, `k` the NUL count of `find "$L/crypto" -type l -print0`;
  - then `module crypto/<p>` per entry of the first listing, printed by
    `-printf 'module crypto/%P\n'` with one trailing `.chiral` dropped from
    each line, and `link <p>` per entry of the second, for the cause line.

  A name holding a newline prints more lines than its NUL count, so it reds
  W1 whatever the lines say; a name holding a space, a leading dash or a dot ⚑ *§7: each listing red here is W8's*
  prints a key outside the grammar; a symlink, to a file or a directory, is
  counted and red. ⚑ *Was:* a blob root written from `ls lib/crypto/*.chiral`
  and resolved with `chirality_blob_file` (`tools/test/registration.sh:48`,
  `:58`). It hands the judge the paths and the listing and
  runs it once clean, then once per mutant on a scratch copy of `lib/` or of
  the bank in its own `mktemp -d`, both for MO7, the scratch-copy form
  `E355`'s front end takes
  (`docs/elements/specs/E355-parcel-budget-check-every-parcel-SPEC.md`,
  Step 3), with an `edit`, a `drop`, a `drop` over a line range and an `add`
  beside `tools/test/route.sh:46-56`. Before each bank mutant it counts the
  needle with `grep -cF` and refuses to run on a count other than 1. It
  builds, lists and counts only; every verdict is the judge's.
- **Size:** M, about 100 lines.

### Step 5: the phase line. Waits on Step 4
- **Target:** `tools/test/run-tests.sh`, one phase calling
  `tools/test/output-budget.sh`, its number taken when it lands.
- **Change:** one line, landed only with W1 to W7 all live. ⚑ *§8: W1 to W8.*
- **Size:** S.

**What lands before what.** Step 1 can be committed before `E207` and in
either order with `E355`, carrying no gate of its own (Step 1, "Gate").
Steps 2 to 5 wait on `E207` as a whole: the witness imports `crypto/domain`,
and before it exists W4 reds the `crypto/domain` row, so a module-rows-only
gate before `E207` would be green only with W2, W3 and every label case
unrun, a weaker stand-in this SPEC does not land. No step lands a gate that
is red by design: the phase line (Step 5) is the only step that runs the gate
in the suite, and it waits on all of them. ⚑ *Was also:* Step 5 waited on
`records/author-calls.md:830` through W4.

## 4. Conformance gate

- **Baseline:** no phase holds any primitive output to a line. `E355` (unbuilt)
  holds parcel field widths, `E212` (unbuilt) holds each `L` to its ruling;
  neither fails an output with no row.
- **Expected:** the new phase green on the tree, every mutant red on its named
  rows and no other row red unless named below.

| row | holds | convicted by |
|---|---|---|
| W1 | tables, rows, witness and listing read; counts agree; no repeat; keys in grammar; no link | MO4, MO8, MO9, MT5, MT8, MT9, MT10, MT11, MT13, MT14. ⚑ *§7: the listing half and MO8, MO9 move to W8* |
| W2 | every label value has exactly one row | MO5, MT1 |
| W3 | every label row names a value | MT4 |
| W4 | every listed `crypto/` file has a module row; every module row has its file | MO6, MO7, MT6. ⚑ *§7: and MO10, a `.port` module* ⚑ *§8: and MO14, a `.manifest` module one directory down* |
| W5 | every line is `none (…)` or one field row with a parsed `admits` | MT3, MT12 |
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
  `(module crypto/kem-stub (cat A) (alt upper))` and one def; the scratch
  listing names it. W4 red. This is the mutant the element exists for.
- **MO7** PRB-235's swallow (`docs/arcs/parts/crypto-primitives-K77.md:580-586`):
  in the scratch lib, `lib/crypto/kem-a.chiral` ends inside an open
  `(import "prelude/prelude"` and `lib/crypto/kem-b.chiral` closes it with one
  def; in the scratch bank, `` | `crypto/kem-a` | none | none (mutant) | `` is
  added after the map's `crypto/domain` row and `kem-b` gets none. Read
  through extents W4 would be green; from the listing it is red on
  `crypto/kem-b`. The one mutant that edits both copies.
- **MO8** a name that splits: in the scratch lib, a file named `prim`, a
  newline, `module crypto/prim.chiral`, holding one def. It prints the lines
  `module crypto/prim` twice against a `files` count one higher than the six
  real files: the `module` lines number one more than `files`, and the key
  `crypto/prim` repeats. W1 red. A judge that read the keys as a set would ⚑ *§7: W8 red; the second name is `prim`, a newline, and a copy of `crypto/prim`'s listing line, `E214`'s M18 form*
  be green on W4.
- **MO9** a link out of the tree: in the scratch lib, `lib/crypto/ext.chiral`
  a symlink to a `.chiral` file in the mutant's own `mktemp -d`, outside the
  scratch lib, and `` | `crypto/ext` | none | none (mutant) | `` added to the
  scratch bank so W4 alone would be green. `links 1`. W1 red. ⚑ *§7: `links L 1`, W8 red.*
- **MT1** the line `` | `x-seal t64` | label | per-hop check | `` dropped. W2 red.
- **MT2** the needle `` | per-hop check | `pf-check` | 8 or 16 B | `` made
  `` | per-hop check | `pf-check` | 16 B | ``: `x-seal t64`'s `8 B` outside it.
  W6 red.
- **MT3** the line `` | `x-seal t64` | label | per-hop check | `` made
  `` | `x-seal t64` | label | the per-hop MAC | ``. W5 red.
- **MT4** the line `` | `x-gone` | label | none (gone) | `` added after the
  map's `crypto/domain` row. W3 red.
- **MT5** the header `| output | stated | line |` made
  `| output | size | line |`: the map is not found. W1 red.
- **MT6** the line `` | `crypto/gone` | none | none (gone) | `` added after the
  map's `crypto/domain` row. W4 red.
- **MT7** the needle `` | `crypto/poly1305` | 16 B (RFC 8439 §2.8; `E254`) | ``
  made `` | `crypto/poly1305` | 12 B (RFC 8439 §2.8; `E254`) | ``: 12 outside
  the end-to-end tag's `16 B`, and measured 16 against stated 12. W6 and W7
  red.
- **MT8** a field row of the wrong width: the needle
  `` | per-hop link id | `pf-link-id` | 1 to 2 B | `` made
  `` | per-hop link id | `pf-link-id` | 1 to 2 B | extra | ``: `wbt-no`
  `width 5 at per-hop link id`. W1 red.
- **MT9** a map row of the wrong width: the line
  `` | `crypto/chacha` | none | none (a keystream, length-preserving) | `` made
  `` | `crypto/chacha` | none | none (a keystream, length-preserving) | extra | ``.
  W1 red.
- **MT10** a repeated key in the map: the line
  `` | `crypto/prim` | none | none (field arithmetic, internal) | `` added
  after the map's `crypto/domain` row. W1 red (W4 alone would be green).
- **MT11** a repeated field: the line
  `` | per-hop check | none (mutant) | 16 B | mutant | `` added after the
  field table's per-hop check row: `wbt-no` `field repeated per-hop check`.
  W1 red.
- **MT12** an `admits` that does not parse: the needle
  `` | per-hop check | `pf-check` | 8 or 16 B | `` made
  `` | per-hop check | `pf-check` | 8 or sixteen B | ``: `wa-prose`, and the
  map's `x-seal t64` row names it. W5 red.
- **MT13** trailing garbage in a cell: the needle
  `` | `crypto/poly1305` | 16 B (RFC 8439 §2.8; `E254`) | `` made
  `` | `crypto/poly1305` | 16 B (RFC 8439 §2.8; `E254`) trailing | ``: `stated`
  outside the grammar. W1 red.
- **MT14** the whole map deleted: every line from the header
  `| output | stated | line |` through the `crypto/domain` row dropped. The
  census read nothing (`docs/decisions/decision-census-gates.md:58`). W1 red.

Every row has a run mutant; MO4 and MO5 together show the label enumeration
is total, MO6, MO7 and MT6 that the module enumeration is two-sided, MO8 and
MO9 that no file name or link steers the listing, and MT8 to MT14 that the
reader and the map grammar refuse rather than read past. MO1, MO2, MO4 and
MO5 run on `E207`'s module; MO3, MO6 to MO9, MT6 and MT7 on modules built
today. ⚑ *Was:* thirteen mutants, MO6 and MT6 alone on W4. ⚑ *§7: MO8 to MO13 on W8 and W4's listing, twenty-seven in all; MO10 to MO13 run on modules built today.* ⚑ *§8: thirty-one, MO1 to MO17 and MT1 to MT14.*

- **Named phase:** the phase Step 5 adds to `tools/test/run-tests.sh`, its
  number taken when it lands.
- **Done when:** the phase is green on the tree, and each of the twenty-three ⚑ *§7: twenty-seven* ⚑ *§8: thirty-one*
  mutants turns it red on exactly the rows named above with a cause line.
  ⚑ *Was also:* `records/author-calls.md:830`'s ruling landed in the reader
  W4 reads.

## 5. Residue and links

- **Deliberately unbuilt:** a placed output's size against the width of the
  parcel arm it fills (decision 13, `shrednet/SN30`); placement read from types
  (decision 14, `checker-core/CK60`); rows for the KEM, signature, PAKE, peel
  and window identifier, each added with its ruled size by the change that
  lands its module or label (decision 11); the limit that placement is a
  declaration in the human tier, so a label put on the wire at a site the map
  calls `none` passes this gate (design §5, "The limit").
- **The five outputs with no ruled size.** The KEM, the signature, the PAKE,
  the wide-block peel and `crypto-primitives/K47`'s window identifier get no
  row here, and this SPEC writes no size for any of them. The day one lands a
  file under `lib/crypto/` or a label in `E207`'s sums, W4 or W2 reds until
  its row lands, and its row's size is the author's to rule. That red is the
  gate working; a `none` row written to quiet it would state a wire site the
  author has not ruled.
- **Neighbours that add files under `lib/crypto/`.** Each must gain a module
  row in the map or W4 is red. The rule: whichever of the element and `E407`
  lands second writes the row, in the same change as its module
  (`docs/banks/wire.md:914`). Known: `crypto/keyix` and `crypto/keyguar`
  (`E214`); the sponge's two modules (`E206`); `crypto/keyak` and its core
  (`E244`); `crypto/otk` (`E246`); `crypto/chacha-key` and `crypto/chacha-core`
  (`E253`, its step 4); `crypto/mark` (`E217`); `crypto/msg-pad`
  (`crypto-primitives/K70`, designed); and `crypto/domain` itself (`E207`),
  whose row is in the map now.
- **A primitive output outside `lib/crypto/`** has no row and no gate: the
  listing reaches only that directory, and `E214`, `E219` and
  `crypto-primitives/K79` bound crypto modules only
  (`docs/arcs/parts/crypto-primitives-K77.md:597-622`). Homed:
  `crypto-primitives/K79`, widened so a crypto module imports only `prelude/`
  and `crypto/` modules (`docs/arcs/crypto-primitives-arc.md:1467`), and
  `crypto-primitives/K80`, a census that no primitive output is defined
  outside `lib/crypto/` (`docs/arcs/crypto-primitives-arc.md:1468`). Neither
  is a wait of this element.
- **Waits, stated and not done here:** `E207` built; `E208`'s floor; the
  memopts track finished. Owed by this lane, each the orchestrator's: the
  commitment's line in `.planning/REACH-MODEL.md` and the hash row at
  `.planning/REACH-MODEL.md:517` (still `32 B out`); requirement 7's text at
  `docs/arcs/crypto-primitives-arc.md:145-161`; the catalog row
  `docs/elements/catalog.md:838` and the ledger row
  `docs/elements/ledger.md:660`, which still describe a read of the resolved
  blob through `blob-owner`. ⚑ *Was also:* `records/author-calls.md:830` and
  `crypto-primitives/K76` (W4), and Shard 6's Build-state, which now names
  `E407` (`docs/banks/wire.md:268`).
- **Follow-on:** `E355`'s SPEC revisit moving its field-table parser onto
  `lib/evidence/budget-table.chiral`, the shrednet lane's, homed in the queue;
  until it lands, two parsers of one grammar may coexist if `E355` builds
  first with its parser inline. The `crypto-primitives/K27` and `E212`
  site-row revisit against `records/author-calls.md:696` (design §6 item 6),
  no wait of this element, since the map already reads that ruling.
  ⚑ *Was also:* a revisit of the design against PRB-235, returned by this
  run; it ran as CP-96 and the design's §8 is it.
- **Drift:** level. The design's §8 places the map at
  `docs/banks/wire.md:871-914` and counts six sums (⚑ *2026-11-23: eight, `docs/elements/specs/E207-domain-separator-SPEC.md:1211-1215`*)
  (`docs/arcs/parts/crypto-primitives-K77.md:631-637`). ⚑ *Was:* the design's
  §2 placed the tables at `docs/banks/wire.md:828-867` and named three total
  cases.
- **Related:** [[arcs/parts/crypto-primitives-K77]], [[banks/wire]],
  [[arcs/crypto-primitives-arc]], [[arcs/shrednet-arc]], `E207`, `E208`,
  `E212`, `E214`, `E355`, `crypto-primitives/K79`, `crypto-primitives/K80`,
  `crypto-primitives/K33`.

## 6. SPEC audit, 2026-11-22

**PASS after fixes.** Charter: citation truth, code-forces honesty, plan
sizing, gate soundness, residue. Text-level; no probe beyond `find` reads of
`lib/`.

- **Stale against the design's §8**, every line the revisit listed, fixed in
  place with the old reading marked ⚑: §2's module-enumeration, extent-truth
  and gate-form rows; the constraints and the map-row paragraph; the extent
  question; the waits; Step 0 (b) and (e); Step 3's heading, imports, stdin,
  W1 and W4; Step 4's listing; Step 5's wait; the gate table, MO6, the tallies
  and "Done when"; §5's waits, follow-on and drift.
- **The listing as the source of truth.** A file name crossed into a
  line-read stdin unguarded: a name holding a newline could print a second
  `module` line, and a symlink could stand in a file from outside the tree.
  Fixed: the front end hands `files` and `links` counts taken over
  NUL-terminated `find` output, with no option that follows a link and no
  name as an argument; W1 holds the line count to `files`, `links` to 0, each
  key to the grammar every `lib/` key meets today, and no key repeated. Key
  collision is unreachable: the path-to-key rule drops one `.chiral`, and the
  grammar admits no dot. Added mutants MO8 (a name that splits into a
  duplicate key) and MO9 (a link out of the tree).
- **The reader and the map.** Added named refusals (`field repeated`, a cell
  read whole) and mutants for a wrong width on each table (MT8, MT9), a
  repeated key on each (MT10, MT11), an unparsed `admits` (MT12), trailing
  garbage (MT13) and the whole map deleted (MT14); a size outside its row is
  MT2 and MT7. Step 1 has no gate of its own; stated, and no step lands a red
  gate, since only Step 5 runs it in the suite.
- **Residue added:** the five unruled outputs as the gate's expected red;
  the neighbours that add files and the second-lander rule; the gap outside
  `lib/crypto/` with `crypto-primitives/K79` and `K80`; the catalog and ledger
  rows owed.
- **Checked and holding:** the sizes against `E207`'s `*-bits`
  (`docs/elements/specs/E207-domain-separator-SPEC.md:102-104`): `x-seal t64`
  8 B in `8 or 16 B`, `x-name` 16 B, `g-seam-name` 24 B, `g-commit` 64 B, the
  pair's 16 B tag (`records/author-calls.md:696`); the SPEC writes no figure.
  Thirteen arms and eighteen values over six sums. ⚑ *2026-11-23: eighteen arms and twenty-nine values over eight sums, `docs/elements/specs/E207-domain-separator-SPEC.md:1211-1215`.* A new arm in `E207` with no
  case fails to build the witness (MO4); a label with a case and no row reds
  W2 (MO5); a row for a gone label reds W3 (MT4). No `E#` unminted.
- **Tier note:** `.planning/REACH-MODEL.md` is cited only as an edit owed to
  it, never as an authority a row leans on; left as written.
- **No FLAG.**

## 7. Revisit against E214's listing re-audit, 2026-11-22

**AMEND, `records/crypto-primitives.md` CP-102.** Status `draft`; a bounded
re-audit of this section and the ⚑ lines it adds follows. Lines 1 to 524 keep
their numbers. Trigger: `docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:697-756`
(§8, the listing front end and one listing reader), with §7's front-end
bullet at `docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:524-536`
and the line it says this SPEC owes at
`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:951-955`.
Text-level at `a9cf40a4`; no probe beyond plain `find` reads of `lib/`.

### What the trigger reaches

| this SPEC as audited | what moved | here |
|---|---|---|
| W1's listing half (`docs/elements/specs/E407-output-budget-check-every-primitive-SPEC.md:243-246`) and Step 4's `find` (`:270-283`), a reader of its own | `E214`'s census reads the same input, and its re-audit puts the judge half in one module, `lib/evidence/file-listing.chiral`, "so `E407`'s W1 and this census read a listing by one function" (`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:742-747`). The two front ends also disagree on what a file is: `:274` lists `! -type d ! -type l`, `E214` lists `-type f` (`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:710`), so a FIFO named `x.chiral` is a module here and none there. Two readers of one input is `records/lenses/problems.md:3119` (PRB-236) | both halves shared: row W8 reads through the module, Step 4 lists through one emitter, Step 1b lands them |
| the listing takes `*.chiral` alone (`:274`, `:277`) | the importable extensions are three (`MAP.md:28`, `bin/chirality-resolve.sh:65`), and `E214` returned the other two to this SPEC (`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:749-750`) | the listing takes `.port` and `.manifest`; W4 ranges over them; MO10, MO11 |
| the key grammar, one for the listing (`:245`) | `E214` moved to per-root grammars after 12 `prog/*.chiral` and 45 `.prog` paths missed it (`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:699-702`) | this gate lists `lib/crypto/` alone, under tag L, whose grammar is unchanged; green today (below) |

### A `.port` or `.manifest` under `lib/crypto/`

A `.port` file at `lib/crypto/<p>.port` resolves as `crypto/<p>` like any
module (`bin/chirality-resolve.sh:180-182`), and its kind is declarations
with at least one `extern` or `porttype` (`MAP.md:11`). An `extern` declares
a host function by its type alone, as `lib/ports/fd.port:35` declares
`(extern read (=> I64 I64 Bytes))`, so `(extern kem-encap (=> Bytes Bytes))`
in `lib/crypto/kem.port` is a primitive output with no body in the tree. A ⚑ *§8: `MAP.md:72-75` places every file that declares a crossing in `ports/`, so such a file also breaks the tree contract; no check under `tools/test/` or `tools/ledger-lint/` enforces that today (grep), and W4 reds it whatever directory it sits in.*
`.manifest` holds defs whose bodies are literal values (`MAP.md:42`), which
can be a constant output such as a fixed digest. Under `E331` either kind
re-exports a `crypto/` module's names by `carry`
(`docs/elements/specs/E331-import-scope-SPEC.md:20-22`). W4 is keyed on
modules, and the map gives a `none` row to a module with no wire output
(`docs/banks/wire.md:894`, `:896`), so W4 ranges over every module under
`lib/crypto/` of all three extensions, output or none. Today `lib/crypto/`
holds neither kind; `lib/` holds nine `.port` files, all under `lib/ports/`,
and one `.manifest`, `lib/lowering/tal/target-linux.manifest` (`find`). No map
row changes.

### The listing on today's tree

Measured at `a9cf40a4` with plain `find`, the three extensions, `-type f`:
`lib/crypto/` lists 6 entries, all `.chiral`, 0 links, 0 keys outside tag L's
grammar, 0 keys repeated. The whole of `lib/` lists 125 (115 `.chiral`, 9
`.port`, 1 `.manifest`), 0 links, 0 outside, 0 repeated. W8 is green on the
tree.

### Step 1b: the shared listing reader and emitter. Rests on nothing outside this element

- **Target:** `lib/evidence/file-listing.chiral`, module
  `evidence/file-listing` (cat A), defs `fls-`, importing `prelude/prelude`,
  `prelude/list` and `prelude/string` alone; and the shell function
  `fls_list` in `tools/test/judge.sh`, which every judge's front end already
  sources and which already sources the resolver (`tools/test/judge.sh:43`).
  `fl-` is taken (`lib/lowering/compile-front.chiral:272`, `:274`).
- **If neither exists** (this element's Step 3 lands before `E214`'s step 5):
  create both, in one commit, before Step 3.
  - `fls_list <tag> <root> [<sub>]` lists `<root>/<sub>`, or `<root>`, by
    `find` with no option that follows a link, every path absolute and built
    by the script. It prints `files <tag> <n>`, `n` the NUL count of `-type f`
    entries ending in an extension of the tag's set; `links <tag> <k>`, `k`
    the NUL count of `-type l`; then one line per entry: `module <tag> <key>
    <ext>` for tags L and F, the key the path below `<root>` less `<ext>`, and
    `root <tag> <path>` for tag P, the path below `<root>` with its extension.
    Tags L and F take `CHIRALITY_EXTS` (`bin/chirality-resolve.sh:65`), read
    and never restated; tag P takes `.chiral` and `.prog`
    (`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:716-717`).
    It writes each link's path to stderr for the reader and decides nothing. ⚑ *§8: and `tools/test/judge.sh:4`'s `not-a-phase` header names the emitter beside the builder in the same commit.*
  - `evidence/file-listing` holds `(data FlsEnt () (fls-mod (tag Str) (key
    Str) (ext Str)) (fls-root (tag Str) (path Str)))`, `(data FlsR ()
    (fls-ok (ents (List FlsEnt))) (fls-no (why Str)))` and `fls-read (-> (List
    Str) FlsR)` over the listing lines. Per tag present: the entry lines
    number exactly its `files`, at least one, and its `links` is 0. A tag L
    or F key is lowercase-led segments of `a-z`, `0-9` and `-` joined by `/`
    and its `<ext>` one of the three; a tag P path meets
    `docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:718-720`;
    no key repeats across L and F; any other line is refused. Named ⚑ *§8: no key repeats within a tag or across L and F; MO11 repeats within L.*
    refusals: `count <tag> <lines> of <n>`, `empty <tag>`, `links <tag> <k>`,
    `key <tag> <key>`, `path <tag> <path>`, `repeat <key>`, `line <text>`.
    About 40 lines, and about 25 for `fls_list`. ⚑ *§8: about 50 with `fls-emitter`.*
- **If they exist** (`E214`'s step 5 landed them): import the module, call
  the emitter, and confirm `fls-read` answers tag L with the named refusals.
  A lack is extended here for tag L alone, `E214`'s tags left as they are.
- **Who lands it.** Whichever of `E214`'s step 5 and this element's Step 3 ⚑ *§8: what the second lander sees and what reds a second copy are §8, "Two landers".*
  lands first lands both, in its own commit before that step; the other
  imports the module and calls the emitter. This agrees with
  `docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:745-747`
  on the module; that SPEC names no emitter, owed below. The lander writes all
  three tags from `E214`'s §8 grammars, so the module states each grammar
  once. Tag L's clauses are convicted by this gate's MO8, MO9 and MO11 to
  MO13; tags F and P by `E214`'s C14 when that census lands, an uncalled
  branch until then and never a green row. ⚑ *§8: tag L's count, line and emitter clauses also by MO15, MO16 and MO17; the extension set and the depth by MO10 and MO14.*
- **Build rule:** `lib/evidence/` is outside the compiler's closure; the
  registration witness's compiler keys hold no `evidence/file-listing`
  (`tools/test/registration.sh:58`).
- **Gate:** none of its own, as Step 1.
- **Size:** S, about 65 lines. ⚑ *§8: about 75.*

Step 3 waits on Steps 1, 1b and 2.

### Row W8, the listing

- **W8** `fls-read` answers `fls-ok` on the listing lines; tag L is present;
  every entry is a `fls-mod` of tag L whose key opens `crypto/`. Judged
  first; under a red W8 nothing else is judged, W1 included. The cause line
  is the named refusal.
- Step 4's listing is one call, `fls_list L "$L" crypto`, for the clean
  `lib/` and each scratch copy. ⚑ *§8: its output written whole to one file in the run's `mktemp -d` and handed as `listing <path>`; the judge gives every line of that file to `fls-read`.*

| row | holds | convicted by |
|---|---|---|
| W8 | the listing read by `evidence/file-listing`: entries per tag equal to its count, at least one, no link, keys in tag L's grammar, no key repeated | MO8, MO9, MO11, MO12, MO13. ⚑ *§8: and MO15, MO16, MO17; W8 also holds the emitter to one definition* |

### Mutants added

- **MO10** `lib/crypto/kem.port` in the scratch lib, holding `(import
  "prelude/prelude")` and `(extern kem-encap (=> Bytes Bytes))`: the listing
  names `crypto/kem .port` and no module row does. W4 red. The predicate at
  `:274` would not list it.
- **MO11** `lib/crypto/prim.port` beside `lib/crypto/prim.chiral` in the
  scratch lib, holding one `extern`: the key `crypto/prim` twice, the
  resolver's own collision refusal (`bin/chirality-resolve.sh:183-192`). W8
  red. `E214`'s M19 on the same module.
- **MO12** `lib/crypto/kem.v2.chiral` in the scratch lib holding one def, and
  `` | `crypto/kem.v2` | none | none (mutant) | `` added after the scratch
  map's `crypto/domain` row, so W4 alone would be green: the key holds a dot.
  W8 red.
- **MO13** the six files of the scratch `lib/crypto/` removed, the directory
  kept: `files L 0`. W8 red alone. Without the at-least-one clause the red
  set would be {W1}, the witness's import of `crypto/poly1305` gone.

Red sets: MO8 and MO9 move from {W1} to {W8}; MO6, MO7 and MT6 stay {W4};
no other mutant touches the listing. Twenty-seven mutants, MO1 to MO13 and
MT1 to MT14. MO10 to MO13 run on modules built today. ⚑ *§8: thirty-one, MO1 to MO17 and MT1 to MT14; MO14 to MO17 touch the listing and run on modules built today.*

### Prior art

`records/findings.md:2308` (FD-67) and `:2546` (FD-70) pin the published rule
that two readers of one input agree only by one grammar, which W8 meets by
calling one module and one emitter. The resolver's two providers, pinned
against each other on one extension list (`bin/chirality-resolve.sh:63-65`),
are the tree's precedent; `fls_list` reads that list and adds no third copy. ⚑ *§8: true of the emitter; `fls-read`'s extension set is a third statement beside `bin/chirality-resolve.sh:65` and `lib/module/resolve.chiral:226-250`, and it errs toward red, since a fourth extension added there and not here reds W8 on its first file.*
No outside query ran.

### Owed outside this SPEC

- `docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:742-747`:
  the prefix `fls-`, and the commit holds `fls_list` beside the module, size
  S about 65 lines.
- `docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:708-723`:
  the front end calls `fls_list L "$L"`, `fls_list F "$F"` and
  `fls_list P prog`, with counts per tag (`files <tag> <n>`, ⚑ *§8: `fls_list P "$JB_REPO/prog"`, an absolute root as Step 1b asks.*
  `links <tag> <k>`) and `root P <path>`; `:714` cites the module for tag L's
  grammar in place of `:244-246` here.
- `docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:303`: step
  5 names no shared module; it rests on `evidence/file-listing` and
  `fls_list`, landed before it unless this element's Step 3 landed them.
- `records/crypto-primitives.md`: CP-102, after CP-101.

## 8. Bounded SPEC re-audit of §7, 2026-11-22

**PASS after fixes**, no FLAG. Twelve FIXes, each marked ⚑ on the line it
corrects. Bound: §7 (`:526-682`), the ⚑ lines §7 put on lines 1 to 524, and
what in those lines §7 contradicts. Text-level at `290e8c64`; no probe, plain
`find` and `grep` reads of `lib/`, `bin/` and `tools/test/` only.

### One front end across two SPECs

`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md` now states
the predicate, the grammar, the module, the emitter, the prefix and the
landing rule as Step 1b does, by same-line ⚑ corrections at its `:303`,
`:710`, `:714`, `:717`, `:723`, `:744`, `:745` and `:747`; its status stays
`audited`. Before them it listed `$L` and `$F` in one `find` with one
`files` and one `links` count (`:709-710`, `:723`), listed `prog` by a
relative path (`:717`), cited this SPEC's W1 for the grammar (`:714`), named
the prefix `fl-` (`:744`), which `lib/lowering/compile-front.chiral:272`
holds, and named no emitter (`:746-747`). Two of its lines lie outside the
lines this run may write and are owed: `:753-754` cites W1 at `:246` here for
"nothing else is judged", which is W8's now, and `:906` onward holds no
mutant for the emitter, the listing file or the count alone, which MO15 to
MO17 here convict in the shared module and emitter for both censuses.

### Two landers

`records/author-calls.md:828` rules that a build on an older base is rebuilt
and its suite re-run on HEAD before it lands, one landing at a time.

| the second lander | what happens |
|---|---|
| its Step 0 (f), read again on the HEAD it lands on (`:134`) | `lib/evidence/file-listing.chiral` exists, so it takes the import branch and makes no Step 1b commit |
| a Step 1b commit of its own, replayed onto that HEAD | the module's path exists on both sides, an add/add conflict that stops the rebuild; no merge lands a second file at one path silently |
| a second `fls_list` added to `tools/test/judge.sh` at another place in the file | the merge can be clean and bash keeps the last definition. W8 reds it: `evidence/file-listing` gains `fls-emitter (-> (List Str) (Maybe Str))`, which counts the lines of `tools/test/judge.sh` opening `fls_list()`, `fls_list ()` or `function fls_list` and answers `emitter <n>` on any count but 1; the front end hands the path as `emitter <path>`. MO17 |
| a reader copy under another module key | out of this gate's reach. Step 3's judge imports `evidence/file-listing`, defines no `fls-` def and splits no listing line itself; the limit is named here |

### A shell emitter feeding a native judge

`records/author-calls.md:545` asks that a native judge be built by the
promoted binary and that its import closure hold no module defining what it
judges; `:546` makes every gate's judgment half native. Step 3's judge is
built by `judge_build` (`tools/test/judge.sh:51`), and `evidence/file-listing`
imports the preludes alone, so no `crypto/` module enters the closure. The
emitter lists and counts and decides nothing, the role
`tools/test/duplicate-label.sh:5-8` states for every native gate's front end.
The tree's precedent for a shell listing read by a native judge is
`tools/test/registration.sh:77`, a `find` over `prog/` and the samples
printed as `prog <path>` lines into `$S/inputs` (`:83`) and handed to
`prog/gate-registration.chiral` (`:88`). That precedent hands no count; this
gate's counts are what let the judge refuse a wrong emitter.

| what the emitter claims | what the judge re-checks | what convicts a wrong emitter |
|---|---|---|
| `files L <n>` is the NUL count | the entry lines number `n`, at least one | MO15 (a line-counting emitter is green on it), MO13 |
| `links L <k>` is the `-type l` count, no option following a link | `k` is 0 | MO9: with `-L` the link is a regular file, `links L 0`, and its map row makes the run green |
| the entries carry every extension of `CHIRALITY_EXTS` at any depth | nothing; an unlisted file prints no line | MO6 (`.chiral`), MO10 (`.port`), MO14 (`.manifest`, one directory down) |
| each line is `module L <key> <ext>` | `fls-read` refuses any other line in the listing file | MO16 |
| one emitter | `fls-emitter` | MO17 |

An entry line of a tag is a line opening `module <tag>` or `root <tag>`, whatever follows; `count` compares those lines with `files`, and any line that is neither an entry nor a `files` or `links` line is `line <text>`. `fls-read` answers the first refusal in the order `:602-603` lists them, so a listing with several faults names its count first, and MO16, whose entries match its count, names its line. The judge cannot see a file the emitter left out; each predicate clause is
held by the mutant that puts a file of that kind where the clause must reach
it.

### W8 on paper

| attack | the emitter prints | W8 |
|---|---|---|
| a name holding a newline and a copy of `crypto/prim`'s line | 7 files, 8 lines | `count L 8 of 7` (MO8) |
| a name holding a newline that splits into two new keys, both given map rows | 7 files, 8 well-formed lines, no repeat | `count L 8 of 7` (MO15) |
| a name holding a newline whose second line is a stdin directive | 7 files, 7 `module` lines and one foreign line, all inside the listing file | `line <text>` (MO16); the directive never reaches stdin |
| a symlink to a file outside the tree | not `-type f`; `links L 1` | red (MO9) |
| a symlinked directory | `find` with no `-L` does not descend; `-type l` counts it | `links L 1` |
| `lib/crypto` itself a link | the start point is passed with no trailing slash, so `find` examines the link: `links L 1` | red |
| a dot in a key, `kem.v2.chiral` | `crypto/kem.v2` | `key L crypto/kem.v2` (MO12) |
| `x.chiral` beside `x.port` | `crypto/x` twice, the resolver's collision (`bin/chirality-resolve.sh:183-192`) | `repeat crypto/x` (MO11) |
| a directory named `kem.chiral` | not `-type f`; a file inside keys `crypto/kem.chiral/<f>` | empty: unlisted, and the resolver's `[ -f ]` (`bin/chirality-resolve.sh:181`) does not resolve it either; a file inside reds `key` |
| the listing empty | `files L 0` | `empty L` (MO13) |
| a hard link to a file outside | a regular file, listed and keyed | green on W8; W4 holds it to a row as any file |
| a `.prog`, `.profile` or other file under `lib/crypto/` | unlisted | none owed: no module key (`MAP.md:28-31`) |
| a file created or removed after the listing | the listing is one moment and the witness's compile another; this judge opens no listed file | a file added after the listing is unlisted for that run and listed by the next; every rung is held against error (`docs/definitions/status-ledger.md:192`), and a tree changing under a running suite is outside it. `E214`'s judge opens listed files, so a file swapped for a link there is followed; the same claim bounds it |

### `.port` and `.manifest`

`MAP.md:11` gives a `.port` declarations only, zero lambdas and at least one
`extern` or `porttype`; `MAP.md:42` gives a `.manifest` defs whose bodies
are literal values. An `extern` returning `Bytes` is a host function's output
whose body is outside the tree, and a manifest def can be a constant output.
W4's reading holds and does not turn on that: W4 owes a row per module, the
row `none` where the module has no wire output (`docs/banks/wire.md:894`,
`:896`), so a `.port` or `.manifest` under `lib/crypto/` reds until its row
lands, and its size is the author's (decision 11). `MAP.md:72-75` puts every
file declaring a crossing in `ports/`, so a `lib/crypto/<p>.port` also breaks
the tree contract, unchecked today (`:552`).

### Mutants added

- **MO14** `lib/crypto/sub/fixed.manifest` in the scratch lib, holding
  `(def fixed-len 16)`: the listing names `crypto/sub/fixed .manifest` and no
  module row does. W4 red. An emitter taking `.chiral` and `.port` alone, or
  stopping at depth one, leaves the run green.
- **MO15** a name that splits into two keys: in the scratch lib a file named
  `split-a .chiral`, a newline, `module L crypto/split-b.chiral`, holding one
  def, and in the scratch bank `` | `crypto/split-a` | none | none (mutant) | ``
  and `` | `crypto/split-b` | none | none (mutant) | `` after the
  `crypto/domain` row. The emitter prints `module L crypto/split-a .chiral`
  and `module L crypto/split-b .chiral` against `files L 7`. W8 red,
  `count L 8 of 7`. Every line is well-formed, no key repeats and both keys
  have rows, so the count is the only clause that reds it.
- **MO16** a name that writes a directive: in the scratch lib a file named
  `inj .chiral`, a newline, `budget x.chiral`, holding one def, and
  `` | `crypto/inj` | none | none (mutant) | `` in the scratch bank. The
  listing file holds `module L crypto/inj .chiral` and `budget x .chiral`,
  seven `module` lines against `files L 7`. W8 red, `line budget x .chiral`.
- **MO17** a second emitter: `emitter <path>` names a scratch copy of
  `tools/test/judge.sh` with a second `fls_list() {` definition appended.
  W8 red, `emitter 2`.

Red sets: MO14 {W4}; MO15, MO16 and MO17 {W8}. Thirty-one mutants, MO1 to
MO17 and MT1 to MT14; W8 is convicted by MO8, MO9, MO11, MO12, MO13, MO15,
MO16 and MO17, and each of its clauses by one mutant that reds that clause
alone: count MO15, repeat MO11, links MO9, key MO12, empty MO13, line MO16,
emitter MO17.

### Gate soundness

- Every mutant names its red row. MO8 and MO9 read W8 at `:322`, `:358`,
  `:363`, `:412` and §7's table; `:409` names no row.
- No row passes on zero entries: W8 needs tag L present, at least one entry
  and one emitter; W1 needs at least one map row and a count of at least one.
- Step order: Step 1b before Step 3; the gate enters the suite at Step 5
  alone, now landed with W1 to W8 live (`:299`).

### Charter

- **Citation truth.** `bin/chirality-resolve.sh:65`, `:180-182`, `:183-192`;
  `MAP.md:11`, `:28`, `:42`; `lib/ports/fd.port:35`;
  `lib/lowering/compile-front.chiral:272`, `:274`; `tools/test/judge.sh:43`;
  `tools/test/registration.sh:58`; `docs/banks/wire.md:894`, `:896`;
  `docs/elements/specs/E331-import-scope-SPEC.md:20-22`; FD-67, FD-70,
  PRB-236 hold. The measured counts hold at `290e8c64`: `lib/crypto/` 6
  `.chiral`; `lib/` 115 `.chiral`, 9 `.port`, 1 `.manifest`, 0 links.
- **Code-forces honesty.** FIX: `MAP.md:72-75` was unread (`:552`). FIX:
  the "no third copy" claim (`:666`).
- **Plan sizing.** Step 1b stays one S commit, about 75 lines.
- **Gate soundness.** FIX: W8 judged first but `:107` and `:299` still named
  W1 and W7; repeat within a tag (`:601`); the listing moved off stdin
  (`:230`, `:632`); MO14 to MO17 added; tallies (`:412`, `:416`, `:616`,
  `:636`, `:658`, `:325`).
- **Residue.** No `E#` unminted; `E214`, `E331`, `E355` and `E207` are
  minted.
- FIX also: the second lander's reading (`:134`, `:608`), `judge.sh`'s
  header (`:592`), Step 1b's size (`:604`, `:621`), the absolute program root
  (`:676`).

### Prior art

FD-67 and FD-70 (`records/findings.md:2308`, `:2546`) stay the basis for one
grammar. `records/findings.md` holds no row on file names carrying newlines,
links followed by a listing, or a listing checked and then opened (queries
`toctou`, `time-of-check`, `file name`, `filename`, `symlink`, `newline`,
`listing`, 0 rows on point). **Owed research, unpinned:** published guidance
on NUL-delimited listings and newline-bearing names, and on the gap between
a listing and an open (CWE-367). No row here rests on it.

### Owed outside this SPEC

- `docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:753-754`:
  cites W1 at `:246` here; W8 now.
- `docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:906`:
  after M24, no mutant of its own for the emitter, the listing file or the
  count alone; MO15 to MO17 here convict the shared module and emitter, and
  its `:917` reads "M11 to M24".
- `records/crypto-primitives.md`: a row for this re-audit after CP-102, whose
  "twenty-seven mutants" now reads thirty-one.
