---
node: arc-surface-syntax
layer: navigation
related: [arcs/README, goals/readable-surface, arcs/file-types-arc, arcs/diagnostics-arc, syntax-evolution, design-principles, modules-core, status-ledger, decisions/decision-lane-split, decisions/decision-work-ids, decisions/decision-scope, elements/catalog, records/homing-triage, records/lenses/unspoken, index]
status: current
updated: 2026-10-01
---

# Arc: surface-syntax

- goals: [[goals/readable-surface]], condition 4: "**Regularity holds at the
  surface.** One shape, one meaning. Observed on the three current instances:
  file kinds, syntax and the error vocabulary."
  ⚑ 2026-10-01: and [[goals/enforcement]], condition 1, for the eight source
  classes at `docs/definitions/bug-classes.md:429-436`, whose `owner` cells name
  this arc. Requirements 6 and 7 carry them.
- reserved element block: **none**. One row carries `E49`, minted long before
  this file, and the other three carry arc-local ids per
  [[decisions/decision-work-ids]] spelling the letters `SY`, for surface syntax:
  `surface-syntax/SY1` upward. A grep for `SY` followed by a digit over `docs/`
  and `records/` returns nothing, verified 2026-09-14; the five hits under
  `.planning/` are `[SY16]`, a bibliography key inside the pinned
  `.planning/sources/RFC9771.txt`. The
  two-letter form follows `terminal`'s `TM` and `syscall-custody`'s `SC`, and
  `S` was already spelled by [[arcs/scriba-arc]] and [[arcs/module-split-arc]].
- build-state authority: [[status-ledger]]
- checklist: none. No `records/surface-syntax.md` exists.
- siblings: [[arcs/file-types-arc]] holds the file-kinds instance of the same
  condition and [[arcs/diagnostics-arc]] holds the error-vocabulary instance.
  This arc holds the third, syntax, which the condition names and neither
  sibling states.

## Why this arc exists

Condition 4 names three instances and schedules two. The goal file gives
`[[arcs/file-types-arc]]` for the kinds and `[[arcs/diagnostics-arc]]` for the
vocabulary, and it gives the middle word, syntax, to nobody.
[[records/homing-triage]] measured `E49` as held by no roster and proposed this
arc; the author approved opening it 2026-09-14.

The condition's test is one shape, one meaning. Over time that reads as
[[syntax-evolution]] already states it: *"the same syntax must keep the same
meaning across versions, or a reader's recognition is worth less each release."*
That note reserves two occupied slots against a future break and nothing in
`lib/`, `prog/` or `tools/` checks either reservation. Beside it the tree calls
its own surface a scaffold while 198 files are written in it, and no tracked
document says what the surface it is a scaffold for would be.

**The ownership check was run before this arc claimed anything.** No file in
`docs/arcs/` names `E49`, verified 2026-09-14 by grep over the whole directory.
[[records/lenses/unspoken]] `UNS-14` records the same measurement on 2026-09-05
under the title *"E49 is unbuilt and no arc names it"*. The nearest claim is
`file-types/K3`, which holds `E190`, and §What this arc does not take draws that
boundary.

## What the tree already holds

Measured 2026-09-14 against the working tree. [[banks/INDEX]] holds thirteen and
[[banks/text]] owns the payload side of this territory, a payload plus a way to
name a part of it plus total functions between those. None of it is re-derived
below.

| group | what exists today | where | rung |
|---|---|---|---|
| G1 the fork | the evolution rule for the surface the tree has: additive forms are safe, an occupied slot must have its final shape reserved while it holds one inhabitant | `docs/definitions/syntax-evolution.md:20-29` | DESIGNED |
| G1 | reservation one, the quantity slot. `0/1/w` is declared the usage projection of a grade whose other factors default, and `(q x Ty)` the one-factor special case | `docs/definitions/syntax-evolution.md:40-51` | DESIGNED |
| G1 | reservation two, the arrow. `=>` is declared the default widest effect label and a labeled form a refinement of it | `docs/definitions/syntax-evolution.md:60-66` | DESIGNED |
| G1 | the losslessness law the two reservations serve: a surface rendering *"may not drop linearity, capabilities, or effects, or it becomes an ungoverned path"* | `docs/modules/modules-core.md:77-79` | DESIGNED |
| G1 | the co-gate, stated in the note's own words: implicit arguments land in the same reserved binder slot, so the shape is designed *"together with the grade-vector binder (Fork A) and the checker's inference story (stage 4)"* | `docs/definitions/syntax-evolution.md:86-88` | DESIGNED |
| G1 | ⚑ **no tracked file states that stage 4 is a different notation at all.** `docs/elements/catalog.md:179` records the live state as *"scaffold s-expr surface only"* and `docs/definitions/syntax-evolution.md` governs the evolution of that same s-expr surface. Graduated against replaced is unstated | measured 2026-09-14 | absent |
| G2 the inventory | the reader: a byte-directed S-expression reader over four `Sexp` formers, with line, column, depth and last-opened-form on a failure | `lib/surface/sexp.chiral`, 315 lines, 47 defs, positions at `:137`, `:151`, `:164` | IMPLEMENTED |
| G2 | the recognizer: `Sexp` to `Surf`, ten expression heads under one `cond`, plus the do-bind | `lib/surface/parse.chiral:181-190`, `:108`, 1,466 lines, 81 defs | IMPLEMENTED |
| G2 | the toplevel vocabulary: ten heads plus a named refusal for an eleventh | `lib/surface/parse.chiral:1276-1303` | IMPLEMENTED |
| G2 | ⚑ **that vocabulary grew by two and the archived scope note still reads eight.** `module` and `end-module` landed with E161 and are dispatched at `:1292` and `:1294`. `.planning/archive/audit/family-7-design-edges-b.md:564` lists the invariant toplevel set as `import/data/declare/def/porttype/extern/target/profile` | `lib/surface/parse.chiral:1292`, `:1294` | IMPLEMENTED |
| G2 | ⚑ **no form inventory exists.** The archived design named it the buildable-now artifact, *"every construct ... × every corpus exemplar file:line × its kernel elaboration"*, and a `find` over `docs/` and `.planning/` returns no such table | `.planning/archive/audit/family-7-design-edges-b.md:598-600` | absent |
| G3 the second surface | the elaborator the new surface must feed unchanged: name to de Bruijn, arrow, lam, let, case, do, cond, the, refine, and the profile and target verify | `lib/surface/surface.chiral`, 321 lines, 30 defs | IMPLEMENTED |
| G3 | the core the two surfaces would share: sixteen `Term` formers over de Bruijn indices, with `Qty` on the binder and `Seat` on the arrow | `lib/surface/syntax.chiral:12`, `:18-34` | ENFORCED |
| G3 | the written direction, and its output is chirality source: 30 `pp-` bindings, all sixteen `Term` arms, no `_` arm | `lib/surface/pretty.chiral`, 399 lines, gate phase 18 | ENFORCED |
| G3 | ⚑ **the quantity is one scalar and the effect is one bit, which is what the two reservations are about.** `is-quant` admits `0`, `1` and `w` and yields an `I64`; the arrow is parsed at two heads and carries `s-pure` or `s-proc` | `lib/surface/parse.chiral:55`, `:182-183`, `lib/surface/syntax.chiral:12` | IMPLEMENTED |
| G3 | ⚑ **nothing checks either reservation.** A grep for `grade-vector`, `grade vector`, `usage projection` and `widest effect` over `lib/`, `prog/` and `tools/` returns nothing. Every hit is prose under `docs/` | measured 2026-09-14 | absent |
| G3 | the two elements the fork is co-gated with, both minted, both `design`, both held by no roster: `E38` the cost grading and `E39` the surface effect algebra | `docs/elements/ledger.md`, `records/homing-triage.md:263`, `:268` | DESIGNED |
| G4 the judge | the corpus the judge would run over: 198 `.chiral` files under `lib/` and `prog/`, plus 9 `.port` files | measured 2026-09-14 | n/a |
| G4 | the composite verdict a diff would read: the loader threads a kernel `Sig` and an `SEnv` through the toplevel loop, and each installed item grows both | `lib/surface/parse.chiral:1276-1310` | IMPLEMENTED |
| G4 | the four verbs the CLI has | `bin/chirality:211-214`, `compile`, `run`, `check`, `test` | ENFORCED |
| G4 | ⚑ **no verb loads one file through two front-ends**, and `tools/test/run-tests.sh` registers no phase that compares two surfaces | measured 2026-09-14 | absent |
| G5 the record | ⚑ **three tracked claims describe the live surface as provisional and one names a file that is gone.** `lib/surface/sexp.chiral:4-5` reads *"sexp.py stays the bootstrap reader AND the differential oracle until the front end (E2/E49) switches"*, and `find . -name 'sexp.py'` returns nothing | `docs/elements/catalog.md:179`, `records/conformance-map.md:178`, `lib/surface/sexp.chiral:4` | SEEDED |

Three facts from that table govern the roster. **The surface stack is built and
self-hosted**, so no row here writes a reader, a recognizer or an elaborator.
**The reservations are prose with no instrument**, which is the gap the condition
reaches. **The fork sits above everything else**: `E49`'s own archived design
refuses to sketch a grammar on the ground that inventing surface syntax is the
one thing the design stage may not do, so the ruling comes before the parser.

## What is missing, and its structure

| group | owns |
|---|---|
| G1 the fork | what stage 4 is. The s-expr surface graduated with its reservations honored, or a second notation over the same core. The ruling restates the two reservations and the losslessness law as constraints on whatever it picks |
| G2 the inventory | every form the surface expresses today, its corpus exemplar and its kernel elaboration, in one table tied to the recognizer so a new head without a row fails |
| G3 the second surface | the grammar and the front-end that reads it, feeding `elab` unchanged. `E49` |
| G4 the judge | two front-ends, one `Sig`, diffed over the corpus as a named phase, with the s-expr side golden until the author retires it |
| G5 the record | the tree stops describing its only surface as a scaffold for something unnamed, or names it |

### The edges that run against the order

| edge | direction | what crosses |
|---|---|---|
| G4 to G3 | against, and the loudest | the judge is buildable with one front-end. Its golden side is the surface every file is already written in, and its diff is a `Sig` comparison over names. Ordering it after G3 reads as build the grammar and then check it, which is the order that ships an unjudged grammar. The archived design calls the harness G3's acceptance test, so the acceptance test can exist first |
| G2 to G1 | against | the fork is answerable only against what the surface expresses, and the inventory is that. G1 gates G3 and G2 feeds G1, so the inventory sits below a decision it supplies |
| G1 to outside the arc | out | the binder slot is co-gated with `E38` and the arrow with `E39`. `docs/definitions/syntax-evolution.md:86-88` states it: deciding stage-4 syntax before Fork A's binder shape re-occupies the reserved slot. Both elements are `design` and both are held by no roster, so the gate on this arc's first row sits on work nothing schedules |
| G5 to G1 | against | the stale claims are wrong under one arm of the fork and true-until-retired under the other, so the record cannot be repaired before the ruling. It is listed last and depends on the first |

## REQUIREMENTS

Seven, each with the observation beside it. One to five measured 2026-09-14,
six and seven added 2026-10-01.

1. **Stage 4 is ruled before a grammar is written.** Observed as a file under
   `docs/decisions/` naming the choice, the s-expr surface graduated or a second
   notation, and restating the two reservations
   (`docs/definitions/syntax-evolution.md:40`, `:60`) and the losslessness law
   (`docs/modules/modules-core.md:77`) as constraints on it. Today no such file
   exists and `docs/elements/catalog.md:179` states the live position as
   *"scaffold s-expr surface only"*.
   ⚑ 2026-10-01: ruled in [[records/author-calls]], the stage-4 fork row
   (`records/author-calls.md:543`). Both arms: raw s-expressions stay, and a
   simpler coder surface is added over the same core that translates to raw and
   back. The observation stands as written, since the note under
   `docs/decisions/` is still absent; it now restates the reservations and the
   losslessness law as constraints on the coder surface.

2. **Every form the recognizer admits has one tracked row, and a form added
   without one fails.** Observed as a table whose row count equals the head
   count in `lib/surface/parse.chiral`, checked by an instrument. Measured
   today: ten expression heads at `:181-190`, the do-bind at `:108`, and ten
   toplevel heads at `:1276-1303`. No table exists.

3. **Two surfaces agree on one core over the whole corpus.** Observed as a named
   phase in `tools/test/run-tests.sh` that loads each of the 198 `.chiral` files
   under `lib/` and `prog/` through both front-ends and fails on any difference
   in the resulting `Sig`. Today `bin/chirality` has four verbs
   (`bin/chirality:211-214`) and none of them loads a file twice.
   ⚑ 2026-10-01: the `SY1` ruling adds the translation. Observed also as each
   file read through the coder surface, shown as raw and read back, giving the
   same tree, the round trip `read (show v) = v` that
   `.planning/FILE-KIND-STRUCTURES.md` §The frame states for every kind, in both
   directions. Raw is the golden side for good: the ruling keeps it.

4. **The two reserved slots survive whatever the grammar becomes.** Observed as
   fixtures: a `(0 A (type 0))`, a `(1 x Ty)`, a `(w p Ty)` and a `=>` arrow
   yielding the same `Qty` and the same `Seat` under both front-ends. Today the
   reservation is prose and the grep for its four phrases over `lib/`, `prog/`
   and `tools/` returns nothing.

5. **No tracked file calls the live surface a scaffold while it is the only
   surface.** Observed by grep. Today three do, `docs/elements/catalog.md:179`,
   `records/conformance-map.md:178` and `lib/surface/sexp.chiral:4`, and the
   last names `sexp.py`, which `find` no longer returns.
   ⚑ 2026-10-01: under the `SY1` ruling all three are wrong. The s-expression
   surface is raw and stays, so it is a scaffold for nothing; the repair names
   it raw.

6. ⚑ **Added 2026-10-01. The raw reader meets the reader rules the findings
   support.** The rules are the eleven of `.planning/SYNTAX-REWORK.md:213-267`,
   each backed by FD-66 to FD-70 in [[records/findings]]. Observed as a refusal
   fixture per rule under a registered phase. Today none exists, and three
   probes accept what a rule refuses: bidi, invisible and confusable characters
   (PRB-102), an integer literal past `I64` that wraps (PRB-108), and nesting of
   5,000 that kills the compiler unrefused (PRB-109).

7. ⚑ **Added 2026-10-01. Each source class is shown absent by a refusal
   test.** The eight source rows of `docs/definitions/bug-classes.md:429-436`,
   whose `owner` cells name this arc, under [[goals/enforcement]] condition 1.
   Observed as one fixture per class that a registered phase runs and that goes
   red when the class is reachable. Today no phase holds one, and three of the
   eight read `N`, by construction with no gate.

## Roster

Twelve rows. One carries `E49`, minted long before this file and homed by no
roster until then; eleven carry arc-local ids. Ids spell `SY`.
**This arc mints nothing and allocates no number.** ⚑ 2026-10-01: four rows
became twelve. `SY5` to `SY12` opened on the `SY1` ruling, FD-66 to FD-70, the
source classes at `docs/definitions/bug-classes.md:429-436` and PRB-102,
PRB-103, PRB-104 and PRB-108; `SY1` to `SY4` were rescoped in place.

| row | what | group | kind | origin | req | state | element |
|---|---|---|---|---|---|---|---|
| `surface-syntax/SY1` | the stage-4 fork, ⚑ **ruled 2026-10-01** (`records/author-calls.md:543`): both arms. Raw s-expressions stay, and a simpler coder surface is added over the same core that translates to raw and back. What the row still owes is forced by the ruling, so it builds direct with no design: the note under `docs/decisions/` naming the arm and restating the two reservations (`docs/definitions/syntax-evolution.md:40`, `:60`) and the losslessness law (`docs/modules/modules-core.md:77`) as constraints on the coder surface, and G5's three claims repaired to call the s-expression surface raw. The state reads `direct` once both land. **Left open by the author's *"maybe"***: whether raw is named a kind of its own, which is the kind map's question and [[arcs/file-types-arc]]'s (queue `SR8`). **Blocking condition**: none. The gate on `E38`'s binder and `E39`'s row moved to `SY3`, since choosing the arm writes no grammar | G1, G5 | decision | new | 1, 5 | open | `unminted` |
| `surface-syntax/SY2` | the form inventory: every head `lib/surface/parse.chiral` admits, its corpus exemplar at `file:line`, and its kernel elaboration, in one table an instrument checks against the recognizer. The forms exist and the table does not, and the archived design names this the buildable-now artifact. ⚑ 2026-10-01: the draft exists. `.planning/FORM-INVENTORY.md`, queue row `SR7`, measured over 407 files with 304 refusal probes, is the draft this row's design adopts. **Blocking condition**: none measured. Nothing external gates this row | G2 | tool | bind | 2 | open | `unminted` |
| `surface-syntax/SY3` | the coder surface, stage 4, re-read under the `SY1` ruling: a simpler notation over the same core, the view the 2026-10-01 kind map gives `.prog` (`.planning/FILE-KIND-STRUCTURES.md:425-439`), and the front-end that reads it, producing the same `Surf` that `lib/surface/surface.chiral` already elaborates, so nothing below `elab`'s outputs moves. It translates to raw and back. The kernel term language, the toplevel vocabulary, the binder quantities and the effect seat are the invariant set it may not shrink. Rule 10 of `.planning/SYNTAX-REWORK.md:254-256` and three source classes bind it: it maps one to one onto the tree; it carries no precedence table and requires grouping where operators mix (`docs/definitions/bug-classes.md:431`); binding stays a form of its own and an arm never falls through (`:430`, `:432`); its grammar meets `SY5`'s rule; and no tracked file claims it reads easier until a measurement in PLIERS's or Stefik's placebo design says so (FD-69). **Blocking condition**: `E38`'s binder shape (`enforcement/N30`, `open`) and `E39`'s effect row (`enforcement/N25`, `designed`), moved here from `SY1`. The slots also wait on the author's review of `.planning/FORM-INVENTORY.md` and of the required fields per kind of program (`.planning/SYNTAX-REWORK.md:354-380`), a shape that is unruled and holds no register row | G3 | primitive | new | 3, 4 | open | `E49` |
| `surface-syntax/SY4` | the judge: one file loaded through both front-ends, the two `Sig`s diffed over globals, types and profiles, run over the 198 `.chiral` files as a registered phase. ⚑ 2026-10-01: and each file taken through the coder surface to raw and back, and from raw to the coder surface and back, to the same tree. Raw is the golden side and the `SY1` ruling keeps it, so nothing retires it. Both halves it joins are built, the loader's `Sig` threading at `lib/surface/parse.chiral:1276-1310` and the corpus itself. **Blocking condition**: none for the harness. Its second front-end is `SY3`, and until that lands the harness runs raw against itself, which is what makes it the acceptance test | G4 | law | connect | 3, 4 | open | `unminted` |
| `surface-syntax/SY5` | the raw datum grammar stated and checked. Rule 2: deterministic and LL(1), every disambiguation in a production, no precedence declaration, no ordered choice, no rule resolved in prose, no feedback from bindings, checked by a tool (FD-67, FD-70). Rule 3: the whole file recognized before the loader reads a form, which is then handed a type that cannot hold an unread form (FD-67). Today the grammar is the code: `lib/surface/sexp.chiral` splits atoms on trivia and four delimiters at `:74-78` and no file states the grammar. `read-all-forms` (`:286`) recognizes a whole file first and is reached by nothing; `checker-core/CK3` holds reaching it. The coder surface's grammar in `SY3` meets the same rule. **Trigger**: `.planning/SYNTAX-REWORK.md:222-227`. **Blocking condition**: none measured | G6 | law | new | 6 | open | `unminted` |
| `surface-syntax/SY6` | one spelling per datum, refused rather than repaired. Rule 4 and the class *a literal that silently becomes another value* (`docs/definitions/bug-classes.md:436`). An integer literal past the `I64` range is refused: `digits->i64` folds with no bound under a comment claiming the range was checked (`lib/surface/sexp.chiral:128-133`), and `99999999999999999999999` reads as `200376420520689663` (PRB-108). Numbers carry an explicit radix prefix and a leading `0` before a digit is refused; today `is-i64-lit` (`:118-124`) admits `007`. An unknown string escape is refused; today `esc-char` maps any `\X` to the byte `X` (`:179-186`), so one string has two spellings. **Trigger**: `.planning/SYNTAX-REWORK.md:228-230`, FD-66, FD-67, FD-70. **Blocking condition**: none measured | G6 | law | new | 6, 7 | designed | `unminted` |
| `surface-syntax/SY7` | the reader's bounds. Rule 5 and the class *a reader exhausted by nesting or size* (`docs/definitions/bug-classes.md:435`): token length, file size and any expansion bounded, each refusal naming the bound, and untrusted symbols kept out of any global intern table. The depth check itself is `checker-core/CK3`'s, `E102`, `building`: `MAX-DEPTH` is `200` at `lib/surface/sexp.chiral:44` and read by nothing, and nesting of 5,000 is OOM-killed with no refusal (PRB-109). This row owns the other bounds, their values, and the one refusal shape all four share. Which bounds and what values are a measurement the sources leave open (`.planning/SYNTAX-REWORK.md:261-266`). **Trigger**: `.planning/SYNTAX-REWORK.md:231-233`, FD-66, FD-67. **Blocking condition**: none measured. The refusal shape meets `CK3`'s depth check, and the design states the seam | G6 | law | new | 6, 7 | open | `unminted` |
| `surface-syntax/SY8` | the reader's text policy. Rule 6 and the class *look-alike, bidirectional or invisible characters in source* (`docs/definitions/bug-classes.md:433`): a declared Unicode version and the UAX #31 requirements met, XID identifiers under NFC, the twelve `Bidi_Control` code points and invisible characters kept out of source, confusables caught by skeleton, and every line terminator handled. Today the reader is 8-bit clean (`lib/surface/sexp.chiral:74-78`); a U+202E comment, a U+202E string and a Cyrillic `а` in a def name all compile and run (PRB-102), and `lib/protocol/utf8.chiral` sits off the reader's path. **The shape is unruled.** FD-68 gives a list of refusals; the author's turn of 2026-10-01 asks for typed, extendible text instead, a profile per position whose constructors cannot build the abused value (`.planning/SYNTAX-REWORK.md:286-353`). The session's reading of that turn is unruled, holds no register row, and wants PRECIS (RFC 8264) and IDNA2008 checked first. **Blocking condition**: that author call. The design names both shapes and takes neither | G6 | law | new | 6, 7 | open | `unminted` |
| `surface-syntax/SY9` | source equals its canonical print. Rule 7 and the class *a block whose extent the reader cannot see* (`docs/definitions/bug-classes.md:429`): one printer driven by the datum tree, reader and printer proved inverse in the shape of HOL4's `parse_print`, indentation that disagrees with the parentheses refused, and no rule reading columns that depend on tab width. Today `lib/surface/pretty.chiral` prints `Term`, and a grep over `lib/`, `prog/` and `tools/` finds no function printing a whole `Sexp`; `paren-audit` checks balance only. The term-level law `parse(source(t)) == t` stays `E146`'s in [[arcs/file-types-arc]] (§What this arc does not take); this row is the datum level of raw. **Trigger**: `.planning/SYNTAX-REWORK.md:245-248`, FD-66, FD-69, FD-70. **Blocking condition**: none measured | G6 | law | new | 6, 7 | open | `unminted` |
| `surface-syntax/SY10` | a lossless syntax tree with an exact offset in the writer's file on every node. Rule 8. A three-line file missing one paren reports `unclosed ( at 591:48`, a line of the blob the resolver builds from the file and its imports (PRB-103), and the four `Sexp` formers at `lib/surface/sexp.chiral:12-16` carry no position and drop comments. The coder surface's round trip in `SY4` needs the same tree to keep comments. The seam with `checker-core/CK2`, `E101`, which owns `p-err`'s position in the recognizer, is stated in the design. **Trigger**: `.planning/SYNTAX-REWORK.md:249-250`, FD-70. **Blocking condition**: none measured | G6 | primitive | new | 6 | open | `unminted` |
| `surface-syntax/SY11` | the reader's error states enumerated, each with a message listing what was expected, as Menhir and CompCert do, and known paren misuse refused by name. Rule 9, the reader half of PRB-104. Today the reader has five refusal texts (`lib/surface/sexp.chiral:194`, `:205`, `:220`, `:228`, `:240`), two of them naming no position, and `paren-fix` (`:290-315`) repairs one paren too many or too few and is reached by nothing. The def-level half of PRB-104 is `errors-as-values/EV15` and [[arcs/diagnostics-arc]]'s. **Trigger**: `.planning/SYNTAX-REWORK.md:251-253`, FD-69, FD-70. **Blocking condition**: none measured. It reads `SY5`'s grammar for the state list | G6 | law | new | 6 | open | `unminted` |
| `surface-syntax/SY12` | a refusal test per source class, under a registered phase. Rule 11: no source measures a class disappearing (FD-66), so absence is shown class by class. Eight fixtures, one per row of `docs/definitions/bug-classes.md:429-436`. The three `N` rows have none today: *assignment read as a comparison* (`:430`), *a case arm falling through* (`:432`) and *code run while reading source* (`:434`, rule 1). Each holds by construction in raw, and the fixture is what turns the construction into a gate and carries it onto `SY3`. The five others get theirs as `SY3`, `SY6` to `SY9` land. **Trigger**: `.planning/SYNTAX-REWORK.md:218-221`, `:257-259`. **Blocking condition**: none for the three `N` fixtures | G6 | law | new | 7 | open | `unminted` |

### Coverage

Run 2026-09-14 against the four rows, and ⚑ again 2026-10-01 against twelve.

- **Every requirement is served.** 1 and 5 by `SY1`, 2 by `SY2`, 3 and 4 by
  `SY3` and `SY4`, 6 by `SY5` to `SY11`, 7 by `SY6` to `SY9` and `SY12`. No
  requirement is unscheduled.
- **Every row serves a requirement.** All twelve name at least one. No row is
  out of scope.
- **Every `origin` is defensible from the measurement.**
  - `SY1` is `new` because no tracked file states the fork. The note that
    governs the surface governs the evolution of the one the tree has, and the
    graduated-against-replaced question appears in no `docs/decisions/` file.
    The ruling now sits in the register, and the decision note is still absent.
  - `SY2` is `bind` because the forms exist and the inventory does not. Twenty
    one heads are dispatched across `lib/surface/parse.chiral:108`, `:181-190`
    and `:1276-1303`, and nothing surfaces them as data.
  - `SY3` is `new` because the surface it names has no line in the tree. The
    existing front-end is the thing it stands beside.
  - `SY4` is `connect` because both halves are built: the `Sig` the loop threads
    is live at `lib/surface/parse.chiral:1276-1310`, and the corpus the diff
    runs over is 198 files that compile today. The join is the missing step.
  - `SY5` to `SY11` are `new`. Each asks the built reader for a guarantee it
    does not give, measured in its row: no stated grammar, a wrapping literal
    and a repairing escape, no bound read, 8-bit-clean text, no datum printer,
    no position on a node, five free-text refusals.
  - `SY12` is `new` because no phase holds a fixture for any source class.
- **Eleven rows read `unminted` and one reads `E49`.** `E49` carries ledger state
  `design` (`docs/elements/ledger.md:93`) with no design artifact at
  `docs/arcs/parts/surface-syntax-SY3.md`, no SPEC under
  `docs/elements/specs/` and no worked example, so the roster state is `open`:
  the number is held and the pipeline is owed.
- ⚑ **The group `G6`, the reader, is named in the rows and nowhere above.**
  §What the tree already holds and §What is missing carry G1 to G5, and their
  G6 lines are owed. The reader's built inventory is `checker-core`'s G1
  (`docs/arcs/checker-core-arc.md:72-75`).

## What this arc does not take

- **`<name>.m.gram`, the surface syntax as a declared signature.**
  [[arcs/file-types-arc]] rosters `E190` as `file-types/K3` and its requirement
  6 owns it. The boundary is which question each answers: `E190` asks whether a
  grammar can be a declared kind the reader is derived from, and its own catalog
  cell records that it is a new registry adding a judgment in all but name.
  `E49` asks what the grammar says. A ruling on `SY1` is an input to `E190` and
  neither row is the other. **No row of that arc is edited by this run.**
- **The error vocabulary.** [[arcs/diagnostics-arc]] holds the third instance of
  condition 4 and rosters `E157`, `E158`, `E174`, `E175`, `E181` and `E182`. The
  two arcs meet at `lib/surface/pretty.chiral`, which that arc built as
  `diagnostics/T1` and this one reads as the written direction of the surface.
  This arc writes no printer.
- **Position-bearing parse refusals.** `docs/elements/catalog.md:433` measures
  `E101`'s residue: the reader half is built and `parse.chiral`'s `p-err` still
  carries a bare string with no position at `:244-247`, `:261-270`, `:294` and
  `:331-333`. That is condition 1 of the same goal, a diagnostic telling the
  reader what to do, and `E101` is `built` with the residue recorded on its own
  cell. This arc adds no row for it.
- **The round-trip law `parse(source(t)) == t`.** [[arcs/file-types-arc]] states
  in its own words that the law is `E146`'s row and cannot be `E181`'s, because
  a `surface/pretty` to `module/loader` edge closes a cycle. This arc's judge
  compares two front-ends over source and asserts nothing about the printer.
- **The grade vector and the effect row themselves.** `E38` and `E39` are the
  co-gate on `SY1` and neither is this arc's work.
  [[records/homing-triage]] questions E and F put both to the author and both
  stand unanswered. This arc cites the gate and rosters neither element.
- **Repairing the catalog, the ledger and the conformance map.**
  Requirement 5 is what `SY1` buys and this run edits none of the three files.

## Resume state

⚑ **2026-10-03: scheduled by the author after the enforcement baseline.** File
types beyond `.chiral`, `.port` and `.profile`, and the language above raw, wait
for enforcement, full lowering and tuned raw syntax (`.planning/DISPATCH-QUEUE.md`
§The order). The reader rows `SY5` to `SY12` are raw syntax and stay in the baseline; `SY3` and `SY4` wait.

⚑ **2026-10-01: RESCOPE. The `SY1` ruling and the reader research fold in:
`SY5` to `SY12` open, `SY1` to `SY4` re-read, requirements 6 and 7 added, and
[[goals/enforcement]] condition 1 joins the goal line.** Trigger: the stage-4
fork row ruled in [[records/author-calls]] (`records/author-calls.md:543`);
FD-66 to FD-70 as `.planning/SYNTAX-REWORK.md:213-267` reads them into eleven
reader rules; the source classes at `docs/definitions/bug-classes.md:429-436`;
PRB-102, PRB-103, PRB-104, PRB-108 and PRB-109. `records/surface-syntax.md`
`SS-01` holds the row. Each item is settled one way: (a) a row here holds it,
(b) a new row here, (c) another arc owns it, (d) an author call.

| # | item | source | way | where |
|---|---|---|---|---|
| 1 | the reader runs nothing | rule 1, `SYNTAX-REWORK:218-221` | a, b | holds by construction; `SY12` gates it, `SY3` keeps it |
| 2 | a deterministic LL(1) grammar, tool-checked | rule 2, `:222-225` | b | `SY5` |
| 3 | the whole file recognized before it is read | rule 3, `:226-227` | b, c | `SY5`; reaching `read-all-forms` is `checker-core/CK3` |
| 4 | refuse rather than repair, one spelling per datum | rule 4, `:228-230` | b | `SY6`; `paren-fix` in `SY11` |
| 5 | bounds on depth, token, file, expansion | rule 5, `:231-233` | b, c | `SY7`; the depth check is `checker-core/CK3` |
| 6 | a declared Unicode policy | rule 6, `:234-244` | b, d | `SY8`, blocked on the typed-text shape, no register row |
| 7 | source equals its canonical print | rule 7, `:245-248` | b, c | `SY9`; the term-level law is `E146`, [[arcs/file-types-arc]] |
| 8 | a lossless tree with file offsets | rule 8, `:249-250` | b | `SY10` |
| 9 | error states enumerated, each saying what was expected | rule 9, `:251-253` | b | `SY11` |
| 10 | a notation over raw: one to one, no precedence, measured | rule 10, `:254-256` | a | `SY3`, rescoped |
| 11 | each class shown by a refusal test | rule 11, `:257-259` | b | `SY12` |
| 12 | a block whose extent the reader cannot see | `bug-classes:429` | b | `SY9`; fixture `SY12` |
| 13 | assignment read as a comparison | `:430` | a, b | `SY3`; fixture `SY12` |
| 14 | operator precedence misread | `:431` | a | `SY3`; fixture `SY12` |
| 15 | a case arm falling through | `:432` | a, b | `SY3`; fixture `SY12` |
| 16 | look-alike, bidi or invisible characters | `:433` | b, d | `SY8` |
| 17 | code run while reading source | `:434` | b | `SY12` |
| 18 | a reader exhausted by nesting or size | `:435` | b, c | `SY7`; depth `checker-core/CK3` |
| 19 | a literal that becomes another value | `:436` | b | `SY6` |
| 20 | PRB-102, bidi, invisible, confusable accepted | `problems.md:1434` | b, d | `SY8` |
| 21 | PRB-103, a position in the resolved blob | `:1448` | b | `SY10` |
| 22 | PRB-104, refusals name no def or place | `:1462` | b, c | `SY11` for the reader; `errors-as-values/EV15` the flattening; the def-level names, places and missing arms [[arcs/diagnostics-arc]], which holds no row for them |
| 23 | PRB-108, an `I64` literal wraps | `:1518` | b | `SY6` |
| 24 | PRB-109, `MAX-DEPTH` unread, OOM at 5,000 | `:1532` | c, b | `checker-core/CK3`, `E102`, `building`; `SY7` the other bounds |
| 25 | typed text in place of refusals | `SYNTAX-REWORK:286-353` | d | unruled, no register row; `SY8` waits on it |
| 26 | required fields per kind of program | `:354-380` | d, c | unruled, no register row; `SY3`'s slots wait on it; each kind's content check is [[arcs/file-types-arc]]'s |
| 27 | the form inventory | queue `SR7` | a | `SY2` adopts `.planning/FORM-INVENTORY.md` |
| 28 | whether raw is a kind of its own | `author-calls.md:543` | c | [[arcs/file-types-arc]], queue `SR8` |

**`SY1` stays `open`.** Its fork is ruled and what it owes is forced, so it
takes no design. `direct` is terminal and set when the decision note and G5's
repair land, so no state fits before them.

**The seam with `checker-core`.** That arc holds the built reader as `E1`,
`E101` and `E102` under [[goals/self-hosting]] (`docs/arcs/checker-core-arc.md:199-201`).
`SY5` to `SY11` hold new guarantees on the same file,
`lib/surface/sexp.chiral`, under this goal and [[goals/enforcement]]. Each design
names the `CK` row it meets.

**Handed to [[arcs/file-types-arc]]**, by the 2026-10-01 kind map
(`.planning/FILE-KIND-STRUCTURES.md:407-472`), for its revisit, queue `SR8`:
`.port` as the port-maker view, `.manifest` as the manifest realm, the split
schema for raw `.chiral`, each kind's content check, whether raw is a kind of
its own, and `MAP.md` §Extensions, where `.prog` becomes the coder view.

**Owed outside this file's write surface.** The two author calls in items 25 and
26 hold no register row. [[bug-classes]] `:429` and `:433` read `unrostered`, and
the `owner` cells of PRB-102, PRB-103, PRB-108 and PRB-109 read `none`. The header's
`checklist:` line reads that no `records/surface-syntax.md` exists, and its
reserved-block line counts three arc-local ids. The arc
registry row in [[arcs/README]] reads four rows. §What the tree already holds
and §What is missing carry no G6 line.

**The row to design first is `SY2`**, whose draft is in hand. Of the new rows,
`SY5`, whose grammar `SY11` reads.

Opened 2026-09-14 against [[goals/readable-surface]] condition 4, on the
author's approval of the `surface-syntax` proposal in
[[records/homing-triage]]. Four rows, five requirements, nothing designed. Rows
spell `SY`. The one element on the roster was minted long before this file and
this run mints nothing.

**The row to take up first is `SY2`.** It turns on no open call, its artifact is
an extraction from files already enumerated here, and it is the input `SY1`
needs to be answerable. `SY4` is the second for the same reason: its harness
half is buildable against one front-end and it becomes `SY3`'s acceptance test
the moment a second surface exists.

⚑ **Ruled 2026-10-01, after this file was written.** The author settled
`SY1` in session: raw s-expressions stay, and a simpler coder surface is added
over the same core and translates to raw and back. The register row is the
stage-4 fork row in [[records/author-calls]], and `.planning/SYNTAX-REWORK.md`
holds the discussion, the research (FD-66 to FD-70) and the reader rules it
supports. The paragraph below is the state before the ruling. The roster's
`SY1` cell moves with the arc's revisit, `SR6` in `.planning/DISPATCH-QUEUE.md`.

⚑ **The stage-4 fork is an author call and this run does not take it.** No row
in [[records/author-calls]] carries it, so there is nothing to quote. The
question, in the archived design's own words
(`.planning/archive/audit/family-7-design-edges-b.md:551-558`): *"What does NOT
exist: any decision that stage 4 is a different notation at all, vs the s-expr
surface graduated (reservations honored, additive forms landed, elaborator
self-hosted per E2). The tension is real and unowned ... That is an author
decision; name it, don't decide it."* `SY1` is the row that carries it and the
arc names it here rather than answering it.

⚑ **This arc is unanchored on `arc -> goal done-condition`.**
`docs/goals/readable-surface.md` condition 4 names `[[arcs/file-types-arc]]` and
`[[arcs/diagnostics-arc]]` and no third arc, so `tools/lens/lens.py chain`
reports this file in that rung's uncovered set. Three arcs on one condition
follows the condition's own three instances. The goal file is outside this run's
write scope and the edit is owed.

⚑ **`E49` carries a `records/lenses/unspoken.md` row and homing it moves no
count.** `UNS-14` admits the element under `docs/goals/README.md:27`, and
`ledger-lint` check AE excludes an element an unspoken row admits. The owed
count moves for elements with no such row, so this arc's roster row changes the
`catalog element -> arc roster row` rung and leaves `element homes owed` where
it was. `UNS-14` is now false as written, *"no file in docs/arcs/ names E49"*,
and `records/` is outside this run's write scope.

**What was measured before any row's state was written.** `E49` has no SPEC
under `docs/elements/specs/`, no file under `docs/examples/`, and no design
artifact under `docs/arcs/parts/`, checked 2026-09-14. Its catalog cell
(`docs/elements/catalog.md:179`) and its ledger row
(`docs/elements/ledger.md:93`) agree on `design`, and the tree agrees with both:
the surface is s-expressions everywhere and no second front-end exists. The
citation `supersedes sexp.py` that both the catalog's inspiration row and
`records/conformance-map.md:146` carry is stale in a direction that shrinks
nothing: `sexp.py` is gone, the self-hosted reader took its place at
`lib/surface/sexp.chiral`, and what `E49` supersedes is now a chirality file
inside the compiler blob.

## Roster, row added 2026-11-18

One row, opened by the minor-hole triage of `records/lenses/problems.md` for problem rows no roster row owned. Appended here so no cited line above moves.

| row | what | group | kind | origin | req | state | element |
|---|---|---|---|---|---|---|---|
| `surface-syntax/SY13` | whether `do` is the linear sequencer by design with a non-linear sibling, or a general sequencer, and in either case its refusals name `do` and `<-`. Today `do` binds every `<-` linearly, every plain step must return Unit, and its refusals name constructs the writer never wrote. Owns PRB-105; opened 2026-11-18 by the minor-hole triage | G2 | decision | new | 2 | open | `unminted` |
