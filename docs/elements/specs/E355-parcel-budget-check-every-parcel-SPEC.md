---
element: E355
slug: parcel-budget-check-every-parcel
title: "**The parcel budget check: every parcel field's width is held to its line in the wire budget, every field has a line, and every parcel fits …"
design: arcs/parts/shrednet-SN11.md
status: draft
updated: 2026-11-19
---

# E355 SPEC: **The parcel budget check: every parcel field's width is held to its line in the wire budget, every field has a line, and every parcel fits …

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/shrednet-SN11.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

## 1. Deliverable

- **After this runs:** Phase 153 (`tools/test/parcel-budget.sh`, a native
  judge `prog/gate-parcel-budget.chiral`, entry `gate-parcel-budget-main`)
  joins three homes, each read once on every run: the arms of `ParcelField`
  from `lib/protocol/shrednet/parcel.chiral`'s source text; each arm's width,
  `medium-pair?` and `parcel-length` at every bank pair, printed by the
  witness `tools/test/samples/e355/pb-widths.chiral`, which the compiler under
  test compiles as the judge's child; and the two tables at "Shard 6, the
  parcel budget tables" in `docs/banks/wire.md`. Rows B1 to B8 read ok on the
  tracked tree, and each of the seventeen mutants MS1 to MS9 and MT1 to MT8
  reads its pinned red set.
- **Chosen shape:** Shape B, the budget a field table and a profile table in
  the wire bank, read by the judge against widths from a child-compiled
  witness (design §5, `docs/arcs/parts/shrednet-SN11.md:187-202`; decisions
  1 to 16 at `:206-221`; rows and mutants at `:233-280`). The bank text the
  design's §6 item 1 owed has landed (`docs/banks/wire.md:828-867`).
- **Non-goals:** no width chosen or changed (`E354` states them); no
  primitive's output size against the table (`crypto-primitives/K77`,
  requirement 7); no blinding element field (`shrednet/SN31`); no ceiling for
  pool or tether, and no research into which radio the 500 B figure names
  (design §2, owed); no enumeration of pairs `medium-pair?` admits beyond the
  bank's rows (decision 11, `E351`'s); no reach-model edit; no compiler
  change, so no generation and no promotion.

## 2. What the code forces

Read 2026-11-19 at `21a9dcb4`. Every probe below was compiled by the promoted
`bin/chirality-bin` over a scratch overlay root holding three modules taken
verbatim from their audited or draft SPECs (`E341`'s kind,
`docs/elements/specs/E341-security-index-every-shrednet-values-SPEC.md:142-143`;
`E351`'s Step 1, `docs/elements/specs/E351-parcel-size-h-per-medium-SPEC.md:150-181`;
`E354`'s Step 1, `docs/elements/specs/E354-parcel-codec-every-parcel-header-SPEC.md:140-409`),
resolved by `chirality_blob_file "<overlay>:lib:prog"`, under
`tools/contain/contain.sh` at the 3072 MB cap. Probe sources sit in this run's
scratchpad, outside the tree. **Measured, unpinned.**

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| the subject, `lib/protocol/shrednet/parcel.chiral` (`E354` Step 1, `E354-…-SPEC.md:170-207`) | `ParcelField` with five arms, `parcel-field-width` total over it, `parcel-length` reading it (design decisions 1 and 8, `:206`, `:213`; `shrednet-SN10.md:256`) | unbuilt at `21a9dcb4`; nothing exists under `lib/protocol/shrednet/`. `E354`'s text: the form spans two lines (`:170-171`); `parcel-field-width` cases with bare arm patterns, `(pf-key 32)` (`:190-197`); `parcel-length` is `(+ (* h parcel-slot-length) (+ (parcel-width n pf-payload) (parcel-width n pf-tag)))` over `(n h)` (`:205-207`), `parcel-slot-length` summing three arms (`:202-203`); no other `case` over `ParcelField` in the module | **constrains:** the build order is `E342`, `E341`, `E351`, `E354`, then E355; Step 0 stops unless `E354` has landed with each of §4's MS needles occurring once in its committed module |
| the arm reader over the source text | the `(data ParcelField …)` form read from source (decision 1, B1) | the form spans lines and the arms sit on a line of their own, so no one-line match reads them | **constrains:** the judge strips each line at `;`, pads every paren with spaces, splits on whitespace, finds the token run `(`, `data`, `ParcelField` exactly once, skips the first group at depth 1 (the parameter list) and takes the head token of every later group at depth 1 until depth 0. Only `str-split`, `str-replace` and `str-trim` (`lib/prelude/string.chiral:47`, `:186`, `:163`): no `str-sub`, no `bslice`, so `records/bounds-census.md:3-6` gains no row |
| the witness, design decision 6 and B4 (`:211`, `:248-251`) | a `case` over `ParcelField` with no `_` arm, refusing a new arm | probe: the witness loads and prints at `(2048 8)`, `(1024 8)`, `(256 3)` and `(1000 8)` the widths 2, 32, 8, n, 16, `medium yes` on the three rows and `no` on `(1000 8)`, and lengths 2400, 1376, 398, 1352. With `pf-extra` added to the module's form and to `parcel-field-width`, the committed witness is refused `load: non-exhaustive case` (`lib/typing/diag.chiral:487`), 10 MB peak | agrees |
| how the witness takes its pairs | "at each pair it is handed" (`:199-200`) | a judge's child inherits a stdin already read to EOF and has no argv (`lib/evidence/gate-judge.chiral:137-138`; `tools/test/samples/e248_text_probe.chiral:9-11`). `gj-run-argv` runs `/bin/sh -c` with arguments, and `prog/gate-region-buffer.chiral:98-101` already redirects a child's stdin from a file that way | **constrains:** the judge writes the profile rows' pairs to `<scratch>/<label>.pairs`, one `<n> <h>` per line, through `gj-write-path` (`lib/evidence/gate-judge.chiral:417`), and runs the ELF as `/bin/sh -c 'exec "$0" <"$1"' <elf> <pairs>`. The probe read its pairs this way |
| the witness's imports | `parcel` and `payload` (`:198`) | an import of `evidence/gate-judge` for `gj-stdin-lines` makes the file a judge to the registration witness, which reads every `.chiral` under `tools/test/samples/` carrying that import (`prog/gate-registration.chiral:414-429`, inputs `tools/test/registration.sh:77`) and reds G7 on one no `judge_build` names | **constrains:** the witness reads fd 0 through `ports/ports`' `read` in a loop of its own and imports `prelude/prelude`, `prelude/string`, `ports/ports`, `protocol/shrednet/crypto-form`, `protocol/shrednet/payload`, `protocol/shrednet/parcel`; the probe loaded at a 26 MB peak |
| MS5's witness | "the witness given its case" (`:269-270`) | the committed witness's case and arm list name five arms | **constrains:** a second tracked file `tools/test/samples/e355/pb-widths-extra.chiral`, the witness with `pf-extra` in `pbw-arms` and in `pbw-name`'s case; nothing else differs. The probe compiled it under MS5's module and it printed `pf-extra 4` at each pair |
| the design's mutants on the module (`:266-274`) | each reds its pinned rows | probe readings, the witness at the three bank pairs: MS1 key 33, lengths 2408, 1384, 401; MS2 check 12, lengths 2432, 1408, 410; MS3 tag 8, lengths 2392, 1368, 390; MS4 link id 3, lengths 2408, 1384, 401; MS5 the five widths unchanged plus `pf-extra 4`, lengths 2400, 1376, 398; MS6 refused at load; MS7 key 16, lengths 2400, 1376, 398 (the literal); MS8 payload widths 2049, 1025, 257, lengths 2401, 1377, 399 | agrees: §4's red sets follow from these readings against the bank's rows, each row's arithmetic given there |
| the bank, `docs/banks/wire.md:828-867` | the tables and the grammar of design §6 item 1 (`:293-349`) | present as written: field table header `:832`, separator `:833`, eight rows `:834-841`; profile table header `:843`, separator `:844`, four rows `:845-848`; grammar `:859-867`. Both headers sit at column 0. Shard 6's What line keeps a second profile table (`:249-254`, header `` | profile | `H` | payload | header | total | ``, indented two spaces) restating the same header and total figures | **constrains:** a table is found by an exact whole-line match of its header, unindented, exactly once; the upper table differs in header and indent and is not read. That table is an unchecked restatement of B8's figures, reported in §5 for the doc tier |
| the bank mutants' needles | MT1 to MT8 (`:275-280`) | at `21a9dcb4` each needle of §4 occurs once in `docs/banks/wire.md` (`grep -cF`) | agrees. MT1 deletes a line and MT6 inserts one, so the front end carries a `drop` beside `route.sh`'s `edit` (`tools/test/route.sh:46-56`), and an edit whose replacement holds a newline, as `route.sh`'s M6 does |
| reading the bank | a markdown row splitter over `pin-text`'s line index (design §6 size, `:378-379`) | `pin-lines` (`lib/evidence/pin-text.chiral:67`) indexes the file's lines in one pass; a 55,034 B bank through `str-split "\n"` would re-copy the remaining text once per line | **constrains:** the judge imports `evidence/pin-text` and reads both files through `gj-read-path` then `pin-lines` |
| numbers in a cell | `<a> B` and the like (decision 16) | `str->i64` answers 0 on a non-digit (`lib/prelude/prelude.chiral:150`) | **constrains:** a numeral is read only where `(str-eq (i64->str (str->i64 w)) w)` and the value is at least 0; any other word breaks the row's grammar and reds B1 |
| the gate form | native, on `E208`'s floor, front end building and listing only (decision 14) | since 2026-10-03 every gate is chirality and every gate row owes a run mutant (`records/author-calls.md:545`, `:546`, `:549`), and a judge holds no `extern` (`:698`); `E199`'s SPEC applies the same rulings (`docs/elements/specs/E199-sock-send-fd-lowers-tal-SPEC.md:96`). `judge_build` builds with the promoted binary (`tools/test/judge.sh:51-58`) | agrees. Every deadline is the judge's through `gj-run-argv` (`:547`); the front end carries no `timeout` and no stderr file |
| `:545`, the judge's import closure | no shrednet module (decision 1) | the judge imports `prelude/prelude`, `prelude/list`, `prelude/string`, `ports/ports`, `runtime/proc`, `evidence/expect`, `evidence/gate-judge`, `evidence/pin-text`; `pin-text` imports prelude only (`lib/evidence/pin-text.chiral:35-37`) | agrees: the registration witness's C1 and C2 read nothing new |
| names, decision 15 (`:220`) | `gate-parcel-budget`, `gate-parcel-budget-main`, `parcel-budget`, `gpb-`, `pbw-` free | re-grepped at `21a9dcb4` over `lib/`, `prog/`, `tools/` and `docs/elements/`: no site outside this element's catalog and ledger rows. `E342`'s subject is names under `lib/protocol/shrednet/` and its outside file (`docs/arcs/parts/shrednet-SN41.md:268`); the judge and witness sit outside it | agrees |
| the fixture directory, `tools/test/user-refusal.sh:62` | `tools/test/samples/e<NN>/` (decision 15) | Phase 44 reads `tools/test/samples/*.chiral` at the top level alone | agrees: `tools/test/samples/e355/` |
| the registration witness's G7 and G8 (`prog/gate-registration.chiral:31-38`) | none | every judge named by a `judge_build` call or the one assignment it reads | **constrains:** one `JUDGE=` line (precedent `tools/test/route.sh:39`) |
| `tools/test/run-tests.sh` | one phase line (design §6 size, `:382-383`) | the working copy carries another lane's uncommitted hunks; at the index the last dispatch line is `run_phase 147` (`route.sh`), before the `# ---- registration` block | **constrains:** the patch is cut against the index's copy, `E342`'s, `E351`'s and `E354`'s procedure |
| the phase number | taken when the SPEC lands (`:382-383`) | committed claims: 150 `E209`, 151 `E351` (`docs/elements/specs/E351-parcel-size-h-per-medium-SPEC.md:71`), 152 `E354` (`docs/elements/specs/E354-parcel-codec-every-parcel-header-SPEC.md:85`, committed `38d5c5cc`). `Phase 153` and `run_phase 153` occur nowhere under `docs/`, `records/`, `tools/`, `.planning/`, `prog/` or `lib/`, working tree included | **constrains:** Phase 153, re-grepped at Step 0 |
| the compiler closure | no file the compiler imports changes (design §6 size, `:383`) | the witness and judge are leaves; nothing in `prog/compiler.prog`'s closure reaches `protocol/shrednet/` or `evidence/` | agrees: no generation (`docs/definitions/working-discipline.md:23`, `:72`) |

- **Constraints carried into §3:** the order `E342`, `E341`, `E351`,
  `E354`, E355; the token-walk arm reader; the pairs file and the `sh`
  redirect; the witness reading fd 0 through `ports/ports` with no
  `evidence/` import; the second witness for MS5; `pin-lines` over both
  files; the numeral round trip; exact unindented header matches; `drop` and
  the newline edit in the front end; the `JUDGE=` line; the index-cut phase
  commit; Phase 153.
- **Refusals:** none. Every target admits Shape B.

**Prior art.** The design's rows stand: how deployed codecs hold a declared
width to a stated budget (C11 `_Static_assert` over `sizeof`, Linux's
`BUILD_BUG_ON`, Rust's `const` assertions over `size_of`, Kaitai Struct and
ASN.1 PER), and whether any compares the code's width against a separate human
document, is owed research, unpinned (design `:80-94`). So is the radio
ceiling's source. This SPEC's own fork, a judge reading a declared row format
from a tracked human-tier file on every run, has the tree's precedent in the
registration witness reading `records/census-readings.md`
(`prog/gate-registration.chiral:19`, `:1042-1069`), and its mutant method is
FD-73's, one negative input per premise and one edit that disables the rule it
leans on (`records/findings.md:2818`). Queries run over `records/findings.md`
this stage: `static_assert`, `Kaitai`, `BUILD_BUG_ON`, `size_of`,
`markdown table`, `wire budget`; the first matches font-layout prose at `:527`
and `:619`, the last FD-50's heading at `:1085`, neither on point; the rest
match nothing.

## 3. Change plan (ordered, commit-sized)

### Step 0: the base check

- **Target:** none written.
- **Change:** at the build's HEAD confirm `E354` has landed:
  `lib/protocol/shrednet/parcel.chiral` tracked and `run_phase 152` in
  `tools/test/run-tests.sh`, which puts `E342`, `E341` and `E351` before it.
  In the committed module, each of these occurs exactly once (`grep -cF`):
  `(pf-key 32)`, `(pf-check 8)`, `(pf-tag 16))))`, `(pf-link-id 2)`,
  `(pf-payload n)`, `(pf-link-id) (pf-key) (pf-check) (pf-payload) (pf-tag))`,
  `(+ (* h parcel-slot-length) (+ (parcel-width n pf-payload) (parcel-width n pf-tag)))`,
  `(data ParcelField ((f CryptoForm))`. In `docs/banks/wire.md`, each bank
  needle of §4 occurs exactly once, and the two header lines stand at column 0.
  Confirm `tools/test/samples/e355/`, `prog/gate-parcel-budget.chiral` and
  `tools/test/parcel-budget.sh` absent; re-grep `gpb-`, `pbw-`,
  `Phase 153` and `run_phase 153`. Any miss or hit stops the run and returns
  to the session: a moved needle is a revisit of this SPEC's §4, never an
  edit picked at build time.
- **Size:** none.

### Step 1: the witnesses

- **Target:** `tools/test/samples/e355/pb-widths.chiral` and
  `tools/test/samples/e355/pb-widths-extra.chiral`, new.
- **Change:** `pb-widths.chiral` is this text under a header comment naming
  this SPEC, the design, the output format below, that it prints and judges
  nothing, and that its `case` over `ParcelField` carries no `_` arm so a new
  arm refuses it at load. The comment spells no `insecure` and no MS needle.
  Measured in §2.

  ```
  (import "prelude/prelude")
  (import "prelude/string")
  (import "ports/ports")
  (import "protocol/shrednet/crypto-form")
  (import "protocol/shrednet/payload")
  (import "protocol/shrednet/parcel")

  (def pbw-arms (List (ParcelField parcel-crypto-form))
    (cons pf-link-id (cons pf-key (cons pf-check (cons pf-payload (cons pf-tag nil))))))

  (def pbw-name (-> (ParcelField parcel-crypto-form) Str)
    (lam (a)
      (case a
        (pf-link-id "pf-link-id")
        (pf-key "pf-key")
        (pf-check "pf-check")
        (pf-payload "pf-payload")
        (pf-tag "pf-tag"))))

  (def pbw-yes (-> Bool Str) (lam (b) (case b (true "yes") (false "no"))))

  (declare pbw-widths (=> I64 I64 (List (ParcelField parcel-crypto-form)) Unit))
  (def pbw-widths
    (lam (n h as)
      (case as
        (nil unit)
        ((cons a r)
          (do (put (str-join " " (cons "width" (cons (i64->str n) (cons (i64->str h) (cons (pbw-name a) (cons (i64->str (parcel-field-width parcel-crypto-form n a)) nil)))))))
              (put "\n")
              (pbw-widths n h r))))))

  (declare pbw-word (-> (List Str) I64 Str))
  (def pbw-word
    (lam (ws i)
      (case ws
        (nil "")
        ((cons w r) (case (=i i 0) (true w) (false (pbw-word r (- i 1))))))))

  (def pbw-pair (=> Str Unit)
    (lam (l)
      (let (ws (str-split " " l))
        (let (n (str->i64 (pbw-word ws 0)))
          (let (h (str->i64 (pbw-word ws 1)))
            (do (put (str-join " " (cons "pair" (cons (i64->str n) (cons (i64->str h) (cons "medium" (cons (pbw-yes (medium-pair? n h)) (cons "length" (cons (i64->str (parcel-length n h)) nil)))))))))
                (put "\n")
                (pbw-widths n h pbw-arms)))))))

  (declare pbw-pairs (=> (List Str) Unit))
  (def pbw-pairs
    (lam (ls)
      (case ls
        (nil unit)
        ((cons l r) (do (pbw-pair l) (pbw-pairs r))))))

  (declare pbw-read (=> Bytes Bytes))
  (def pbw-read
    (lam (acc)
      (let (c (read 0 4096))
        (case (=i (blen c) 0)
          (true acc)
          (false (pbw-read (bcat acc c)))))))

  (declare pbw-lines (-> (List Str) (List Str)))
  (def pbw-lines
    (lam (ls)
      (case ls
        (nil ls)
        ((cons l r) (case (=i (str-len l) 0) (true (pbw-lines r)) (false (cons l (pbw-lines r))))))))

  (def compile-main (=> I64 I64)
    (lam (x)
      (do (pbw-pairs (pbw-lines (str-split "\n" (bytes->str (pbw-read (str->bytes ""))))))
          (put "end\n")
          0)))
  ```

  Output, for each `<n> <h>` line on stdin in order: `pair <n> <h> medium
  <yes|no> length <L>`, then `width <n> <h> <arm> <w>` for each arm; then
  `end`. `pb-widths-extra.chiral` is the same text with
  `(cons pf-tag (cons pf-extra nil))` in `pbw-arms` (one more closing paren)
  and `(pf-extra "pf-extra")` as `pbw-name`'s last arm, under a header naming
  it MS5's witness, compiled only over MS5's module.
- **Size:** S, about 160 lines over two files.

### Step 2: the judge

- **Target:** `prog/gate-parcel-budget.chiral`, new.
- **Change:** a raw entry module, entry `gate-parcel-budget-main`, importing
  `prelude/prelude`, `prelude/list`, `prelude/string`, `ports/ports`,
  `runtime/proc`, `evidence/expect`, `evidence/gate-judge`,
  `evidence/pin-text`; no `typing/` or `protocol/` module, no `extern`,
  `porttype`, `str-sub`, `bslice` or `insecure`. Names prefixed `gpb-`. Its
  header lists inputs, rows and mutants as `prog/gate-refine-empty.chiral:1-35`
  does, and names `docs/banks/wire.md` "Shard 6, the parcel budget tables" as
  the format it reads.
  - **Inputs on stdin** (`gj-stdin-lines`): `cc <path>`; `scratch <dir>`;
    `set base <dir>`; `mut <label> <dir>` per mutant; `mode full`. A set
    directory holds `witness.blob`, `source.chiral` and `budget.md`.
  - **Reading a set.** `budget.md` and `source.chiral` through `gj-read-path`
    and `pin-lines`. A table is the line equal, whole and unindented, to its
    header, `| field | parcel field | admits | line |` or
    `| profile | pair | H | payload | ceiling | header | total |`, found exactly
    once; the next line is exactly `|---|` repeated per column then `|`; its
    rows are the following lines that begin `|`, ending at the first that does
    not. A row's cells are `str-split "|"` less the empty first and last
    piece, each `str-trim`med, and number exactly the header's columns. Field
    row: `parcel field` is a backticked arm, the cell equal to `` ` `` + arm +
    `` ` `` with no space in the arm, or begins `none (`; on an arm row
    `admits` splits on spaces into `medium`, `<a> B`, `<a> to <b> B` with
    `a <= b`, or `<a> or <b> B`; `line`, and `admits` on a `none` row, are not
    read. Profile row: `pair` is `` `(<n> <h>)` ``, the cell equal to its
    re-rendering, or begins `none (`; on a pair row `H` is a numeral,
    `payload`, `header` and `total` are `<k> B`, and `ceiling` is `<k> B` or
    `none`; on a `none` row nothing past `pair` is read. A numeral passes the
    round trip of §2. The arms: §2's token walk over `source.chiral`.
  - **Running the witness.** The pairs of the profile rows with a pair, in
    table order, written as `<n> <h>` lines to `<scratch>/<label>.pairs`; the
    blob compiled `/bin/sh -c '"$0" <"$1" >"$2" && chmod +x "$2"' <cc> <blob> <elf>`
    through `gj-run-argv` under a 300 s deadline (`prog/gate-region-buffer.chiral:95-101`),
    the base ELF reused for a set whose `witness.blob` is byte-equal to the
    base set's; the ELF run `/bin/sh -c 'exec "$0" <"$1"' <elf> <pairs>` under
    60 s.
  - **Rows**, each printed `B<k> ok` or `B<k> FAIL <observation>`, or
    `B<k> skip <cause>` where a row is not judged:
    - **B1** both tables found once with their separators, at least one field
      row and one profile row with a pair, every row under the grammar, and
      the source's form found once with at least one arm. Under a red B1,
      B2 to B8 skip.
    - **B2** every source arm named by exactly one field row.
    - **B3** every arm a field row names is a source arm.
    - **B4** the report: the compile exits 0 with a non-empty ELF, the run
      exits 0 with stderr empty and `end` its last line, one `pair` line per
      handed pair in order, and at each pair one `width` line for every source
      arm and for no other arm. Then the widths: each width of an arm whose
      row admits a fixed set lies in it. A red report skips B5 to B8; a red
      width does not.
    - **B5** per profile row with a pair: `medium yes`; `H` equals `h`;
      `payload` equals `n`; and every arm whose row admits `medium` has width
      `n` at the pair.
    - **B6** at each pair, `length` equals
      `h × (w pf-link-id + w pf-key + w pf-check) + w pf-payload + w pf-tag`,
      each term the witness's width at that pair; a term with no width line
      reds B6 naming it.
    - **B7** at each row stating a ceiling, `length` at most it.
    - **B8** at each row with a pair, `header` equals
      `h × (w pf-link-id + w pf-key + w pf-check)` and `total` equals
      `length`.
  - **Mutants.** The base set must read every row ok. Under `mode full` each
    `mut` set is first checked to hold at least one of its three files
    differing from the base set's; an unapplied mutant reads red. Each is
    judged by the same row functions and its red set (rows printing `FAIL`;
    `skip` is neither) compared with §4's table, held in the judge as
    `gpb-pinned`; a mismatch prints each red row's observation. Tally through
    `gj-tally`; the judge exits 0 only when every base row is ok and every red
    set matches.
- **Size:** M, about 290 lines.

### Step 3: the front end

- **Target:** `tools/test/parcel-budget.sh`, new.
- **Change:** the body of `tools/test/route.sh`, judging nothing. `CC` from
  `CHIRALITY_COMPILE`, else `bin/chirality-bin`; `judge.sh` sourced;
  `JUDGE="$REPO/prog/gate-parcel-budget.chiral"` on one line; `edit` as
  `route.sh:46-56`, and `drop FILE NEEDLE`, which deletes the one line holding
  the needle and is refused unless the needle occurs once and the file
  changed. `set_of LIB DIR WITNESS SRC BANK` resolves
  `tools/test/samples/e355/<WITNESS>` with `chirality_blob_file "<LIB>:$REPO/prog"`
  into `DIR/witness.blob` and copies `SRC` to `DIR/source.chiral` and `BANK`
  to `DIR/budget.md`. The base set: `$REPO/lib`, `pb-widths.chiral`,
  `lib/protocol/shrednet/parcel.chiral`, `docs/banks/wire.md`. Three mutant
  forms, each emitting a `mut` line, each refused edit handing in the base
  files so the judge reads that mutant red as unapplied:
  - `mutant_m LABEL WITNESS NEEDLE REPL …` copies `lib/` to a scratch
    directory (refusing a symlink), applies each edit in turn to
    `protocol/shrednet/parcel.chiral`, and resolves the set over that copy,
    the edited module as its source; the scratch `lib/` is removed before the
    next. MS1 to MS8.
  - `mutant_s LABEL NEEDLE REPL` edits a scratch copy of the module handed
    as the source only, the base blob copied in. MS9.
  - `mutant_b LABEL (edit NEEDLE REPL | drop NEEDLE)` edits a scratch copy of
    the bank, the base blob and source copied in. MT1 to MT8.

  The judge is built with `judge_build "$JUDGE" gate-parcel-budget-main "$S/judge"`
  and run last under `ulimit -s unlimited`, its lines `cc`, `scratch`,
  `set base`, `mode full` and the seventeen `mut` lines. No `timeout` and no
  stderr file (`records/author-calls.md:546`, `:547`).
- **Size:** M, about 100 lines.

### Step 4: the phase line

- **Target:** `tools/test/run-tests.sh`.
- **Change:** `run_phase 153 "the parcel budget check: every parcel field held to its line in the wire budget (E355)" parcel-budget.sh`
  as the last dispatch line before the `# ---- registration` block, found by
  name, after `E354`'s `run_phase 152`. The patch is cut against the index's
  copy (`git show :tools/test/run-tests.sh`) and staged by
  `git apply --cached`, the line also added to the working copy, so no other
  lane's hunk enters it. A commit with no pathspec takes the whole index, so
  it runs only when `git diff --cached --name-only` lists this step's paths
  alone; otherwise through a scratch index, `E342`'s procedure.
- **Size:** S, one line.

> A step touching `lib/` or `prog/` is compiler source and owes the build rule
> in [[working-discipline]]: build-new, test, promote, generations from the
> same blob until two consecutive agree, a non-empty check before every `cmp`,
> a stop at `C4`. A comment-only edit counts. Step 2 adds a leaf judge under
> `prog/` outside the compiler closure and nothing under `lib/` changes; the
> promoted binary builds the judge and the witness, and nothing is promoted
> (`docs/definitions/working-discipline.md:23`, `:72`). With no promotion the
> build takes no promotion lock and holds no place in the order of compiler
> builds. It still changes `prog/` and `tools/` and runs the suite, so it runs
> as the one gate stage live (`docs/decisions/decision-dispatch-cadence.md:55-59`).

## 4. Conformance gate

- **Baseline:** no parcel budget check exists; Phase 153 is absent; the bank
  says the check is designed (`docs/banks/wire.md:268`).
- **Expected:** Phase 153 prints B1 to B8 ok on the base set and each
  mutant's red set as pinned. The witness readings under MS1 to MS8 are
  measured (§2); each red set is those readings against the bank's rows, the
  arithmetic in the third column. The judge is unwritten, so the
  implementation's first run of Phase 153 pins the sets or returns the
  difference to the session.

  | mutant | edit (needle → replacement) | breaks, and why the set is what it is | red set |
  |---|---|---|---|
  | MS1 | `(pf-key 32)` → `(pf-key 33)` | 33 outside 16 to 32; header 8 × 43 = 344 ≠ 336, total 2408 ≠ 2400; radio 401 ≤ 500 | B4, B8 |
  | MS2 | `(pf-check 8)` → `(pf-check 12)` | 12 not 8 or 16; header 368, total 2432; radio 410 | B4, B8 |
  | MS3 | `(pf-tag 16))))` → `(pf-tag 8))))` | 8 not 16; total 2392 ≠ 2400 | B4, B8 |
  | MS4 | `(pf-link-id 2)` → `(pf-link-id 3)` | 3 outside 1 to 2; header 344 | B4, B8 |
  | MS5 | `(pf-link-id) (pf-key) (pf-check) (pf-payload) (pf-tag))` → `(pf-link-id) (pf-key) (pf-check) (pf-payload) (pf-tag) (pf-extra))`; `(pf-tag 16))))` → `(pf-tag 16) (pf-extra 4))))`; witness `pb-widths-extra.chiral` | `pf-extra` has no row; it is reported at every pair, has no set to sit in, and is outside `parcel-length` and B6's sum | B2 |
  | MS6 | MS5's two edits; committed witness | `pf-extra` has no row; the witness is refused `load: non-exhaustive case`, so B5 to B8 skip | B2, B4 |
  | MS7 | `(pf-key 32)` → `(pf-key 16)`; `(+ (* h parcel-slot-length) (+ (parcel-width n pf-payload) (parcel-width n pf-tag)))` → `(+ (* h 42) (+ n 16))` | 16 inside its range; `length` 2400 ≠ 8 × 26 + 2048 + 16 = 2272; header 208 ≠ 336, total 2400 equal | B6, B8 |
  | MS8 | `(pf-payload n)` → `(pf-payload (+ n 1))` | payload width 2049 ≠ 2048 (B4 skips a `medium` row); `length` 2401 still the sum; total 2401 ≠ 2400; radio 399 | B5, B8 |
  | MS9 | in the source copy only, `(data ParcelField ((f CryptoForm))` → `(data ParcelFields ((f CryptoForm))` | no `ParcelField` form; B2 to B8 skip | B1 |
  | MT1 | drop the line holding ``| the end-to-end tag | `pf-tag` |`` | `pf-tag` has no row; its width has no set | B2 |
  | MT2 | `| 16 to 32 B |` → `| 16 B |` | key 32 not 16 | B4 |
  | MT3 | `| 256 B | 500 B |` → `| 256 B | 390 B |` | radio 398 > 390 | B7 |
  | MT4 | `| 2048 B | none | 336 B | 2400 B |` → `| 2048 B | none | 304 B | 2400 B |` | pool header 304 ≠ 336 | B8 |
  | MT5 | `| field | parcel field | admits | line |` → `| field | parcel arm | admits | line |` | field table not found; B2 to B8 skip | B1 |
  | MT6 | ``| the end-to-end tag | `pf-tag` |`` → a line ``| gone | `pf-gone` | 4 B | none |``, a newline, then the needle | a row names an arm the source lacks | B3 |
  | MT7 | ``| tether | `(1024 8)` | 8 | 1024 B | none | 336 B | 1376 B |`` → ``| tether | `(1000 8)` | 8 | 1000 B | none | 336 B | 1352 B |`` | `medium-pair?` false at `(1000 8)` (measured `medium no length 1352`); H, payload, the payload width, the sum, header and total all agree | B5 |
  | MT8 | ``| tether | `(1024 8)` | 8 |`` → ``| tether | `(1024 8)` | 9 |`` | H 9 ≠ 8; B8 computes at the pair's `h` | B5 |

  MS1 to MS8 edit `lib/protocol/shrednet/parcel.chiral` in a scratch `lib/`
  and recompile the witness over it; MS9 edits the source copy alone; MT1 to
  MT8 edit a scratch copy of `docs/banks/wire.md`.
- **Named phase:** Phase 153, `tools/test/parcel-budget.sh`, judge
  `prog/gate-parcel-budget.chiral`.
- **Mutant:** the seventeen above, each run on every run of the phase. Every
  row is red under at least one: B1 under MS9 and MT5, B2 under MS5, MS6 and
  MT1, B3 under MT6, B4 under MS1 to MS4, MS6 and MT2, B5 under MS8, MT7 and
  MT8, B6 under MS7, B7 under MT3, B8 under MS1 to MS4, MS7, MS8 and MT4. The
  skips are themselves pinned: a mutant whose B1 or B4 report goes red with a
  later row printing `FAIL` rather than `skip` mismatches its set.
- **Build state:** no generation and no promotion; `git status --short bin/`
  empty at the commit. The phase reads the tracked bank, so a doc-tier edit
  to Shard 6's two tables or their headers reddens it by design (design
  Shape B costs, `:155-161`).
- **Done when:** `tools/test/run-tests.sh` prints Phase 153 green with B1 to
  B8 ok on the base set and MS1 to MS9 and MT1 to MT8 each at its pinned red
  set, Phases 138, 139 and 152 green on the same tree, and the build state
  above holds.

## 5. Residue and links

- **Deliberately unbuilt:** a primitive's output size against the same table,
  `crypto-primitives/K77` (requirement 7, `docs/banks/wire.md:268`); the
  blinding element as a field, `shrednet/SN31`; widening any field,
  `shrednet/SN36`, which passes through this phase; pairs `medium-pair?`
  admits beyond the bank's rows, `E351`'s gate (decision 11); ceilings for
  pool and tether, stated as `none` until the bank states one.
- **Owed research:** which radio the radio medium names and its largest
  frame; a frame under 398 B is a revisit of `E351`'s radio pair, never of
  this row (design decision 7, §2). How deployed codecs hold a declared width
  to a stated budget (design §2). Both unpinned.
- **For the session, from this run:**
  1. Shard 6's What line keeps a profile table (`docs/banks/wire.md:249-254`)
     restating the header and total figures that the gated table at
     `:845-848` carries; the design's §6 item 1 had it replaced. Nothing
     checks the upper copy, so it can drift from the gated one. A `doc-audit`
     of Shard 6 settles whether it goes or points at the gated table.
  2. Shard 6's Build-state line (`docs/banks/wire.md:268`) reads "designed";
     the implement run restates it as built, Phase 153, and moves the ledger
     row (`docs/elements/ledger.md:608`) to its built rung.
  3. Build order: `E342`, `E341`, `E351`, `E354`, then E355.
- **Follow-on:** `pipeline-audit` at SPEC level on this file; implement after
  `E354` lands.
- **Related:** [[arcs/parts/shrednet-SN11]], [[arcs/parts/shrednet-SN10]],
  [[arcs/parts/shrednet-SN8]], [[arcs/parts/shrednet-SN41]],
  [[arcs/shrednet-arc]], [[banks/wire]], `E208`, `E341`, `E342`, `E351`,
  `E354`, `crypto-primitives/K77`, `shrednet/SN31`, `shrednet/SN36`,
  [[working-discipline]].
