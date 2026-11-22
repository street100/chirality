---
element: E355
slug: parcel-budget-check-every-parcel
title: "**The parcel budget check: every parcel field's width is held to its line in the wire budget, every field has a line, and every parcel fits …"
design: arcs/parts/shrednet-SN11.md
status: audited
updated: 2026-11-22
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
  parcel budget tables" in `docs/banks/wire.md`. Rows B1 to B8 and MX read ok
  on the tracked tree, and each of the seventeen mutants MS1 to MS9 and MT1 to
  MT8 reads its pinned red set, each set measured by running Steps 1 to 3's
  text (§2, §4).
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
`E354`'s Step 1, `docs/elements/specs/E354-parcel-codec-every-parcel-header-SPEC.md:148-417`),
resolved by `chirality_blob_file "<overlay>:lib:prog"`, under
`tools/contain/contain.sh` at the 3072 MB cap. Probe sources sit in this run's
scratchpad, outside the tree. **Measured, unpinned.** The SPEC audit rebuilt
the overlay at `7bf1f7ab` from `git archive` of `lib/`, `prog/`, `bin/`,
`tools/` and `docs/banks/wire.md`, the three modules taken from the same SPEC
lines (`E354`'s Step 1 at `482743c9`, its audit, differs from the text first probed only in the closing comment, and its lines are cited there), and wrote
into it Step 1's two witnesses, Step 2's judge and Step 3's front end exactly
as they stand below. `judge_build` built the judge (62 MB peak) and the front
end ran whole: B1 to B8 and MX ok, all seventeen mutants at their pinned sets,
`parcel-budget: 26 passed, 0 failed`, peak 64 MB, 9.6 s wall. Re-run over `E354`'s audited module text: the same 26 and 0, peak 63 MB. `lib/`, `prog/`, `bin/`, `tools/` and the bank are unchanged from `7bf1f7ab` to `25d486c6`. Re-measured at `9b71e67c` over `E354`'s Step 1 as revisit SN-16 amends it, with the text below as revisit SN-19 amends it: 26 passed, 0 failed, peak 61 MB (§6).

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| the subject, `lib/protocol/shrednet/parcel.chiral` (`E354` Step 1, `E354-…-SPEC.md:178-215`) | `ParcelField` with six arms, `pf-pair` the sixth, `parcel-field-width` total over it, `parcel-length` reading it (design decisions 1 and 8, `:206`, `:213`; `shrednet-SN10.md:256`) | unbuilt at `21a9dcb4`; nothing exists under `lib/protocol/shrednet/`. `E354`'s text: the form spans two lines (`:178-179`); `parcel-field-width` cases with bare arm patterns, `(pf-key 32)` (`:198-205`); `parcel-length` is `(+ (parcel-width 0 pf-pair) (+ (* h parcel-slot-length) (+ (parcel-width n pf-payload) (parcel-width n pf-tag)))))` over `(n h)` (`:213-215`), the pair counted once, `parcel-slot-length` summing three arms (`:210-211`); no other `case` over `ParcelField` in the module | **constrains:** the build order is `E342`, `E341`, `E351`, `E354`, then E355; Step 0 stops unless `E354` has landed with each of §4's MS needles occurring once in its committed module |
| the arm reader over the source text | the `(data ParcelField …)` form read from source (decision 1, B1) | the form spans lines and the arms sit on a line of their own, so no one-line match reads them | **constrains:** the judge strips each line at `;`, pads every paren with spaces, splits on whitespace, finds the token run `(`, `data`, `ParcelField` exactly once, skips the first group at depth 1 (the parameter list) and takes the head token of every later group at depth 1 until depth 0. Only `str-split`, `str-replace` and `str-trim` (`lib/prelude/string.chiral:47`, `:186`, `:163`): no `str-sub`, no `bslice`, so `records/bounds-census.md:3-6` gains no row |
| the witness, design decision 6 and B4 (`:211`, `:248-251`) | a `case` over `ParcelField` with no `_` arm, refusing a new arm | probe: the witness loads and prints at `(2048 8)`, `(1024 8)`, `(256 3)` and `(1000 8)` the widths 2, 32, 8, n, 16, 4, `medium yes` on the three rows and `no` on `(1000 8)`, and lengths 2404, 1380, 402, 1356. With `pf-extra` added to the module's form and to `parcel-field-width`, the committed witness is refused `load: non-exhaustive case` (`lib/typing/diag.chiral:487`), 10 MB peak | agrees |
| how the witness takes its pairs | "at each pair it is handed" (`:199-200`) | a judge's child inherits a stdin already read to EOF and has no argv (`lib/evidence/gate-judge.chiral:137-138`; `tools/test/samples/e248_text_probe.chiral:9-11`). `gj-run-argv` runs `/bin/sh -c` with arguments, and `prog/gate-region-buffer.chiral:98-101` already redirects a child's stdin from a file that way | **constrains:** the judge writes the profile rows' pairs to `<scratch>/<label>.pairs`, one `<n> <h>` per line, through `gj-write-path` (`lib/evidence/gate-judge.chiral:417`), and runs the ELF as `/bin/sh -c 'exec "$0" <"$1"' <elf> <pairs>`. The probe read its pairs this way |
| the witness's imports | `parcel` and `payload` (`:198`) | an import of `evidence/gate-judge` for `gj-stdin-lines` makes the file a judge to the registration witness, which reads every `.chiral` under `tools/test/samples/` carrying that import (`prog/gate-registration.chiral:414-429`, inputs `tools/test/registration.sh:77`) and reds G7 on one no `judge_build` names | **constrains:** the witness reads fd 0 through `ports/ports`' `read` in a loop of its own and imports `prelude/prelude`, `prelude/string`, `ports/ports`, `protocol/shrednet/crypto-form`, `protocol/shrednet/payload`, `protocol/shrednet/parcel`; the probe loaded at a 26 MB peak |
| MS5's witness | "the witness given its case" (`:269-270`) | the committed witness's case and arm list name six arms | **constrains:** a second tracked file `tools/test/samples/e355/pb-widths-extra.chiral`, the witness with `pf-extra` in `pbw-arms` and in `pbw-name`'s case; nothing else differs. The probe compiled it under MS5's module and it printed `pf-extra 4` at each pair |
| the design's mutants on the module (`:266-274`) | each reds its pinned rows | probe readings, the witness at the three bank pairs: MS1 key 33, lengths 2412, 1388, 405; MS2 check 12, lengths 2436, 1412, 414; MS3 tag 8, lengths 2396, 1372, 394; MS4 link id 3, lengths 2412, 1388, 405; MS5 the six widths unchanged plus `pf-extra 4`, lengths 2404, 1380, 402; MS6 refused at load; MS7 key 16, lengths 2404, 1380, 402 (the literal); MS8 payload widths 2049, 1025, 257, lengths 2405, 1381, 403 | agrees. The audit's run of the judge measured every red set of §4, and each red row's observation is the reading here (below) |
| the judge and front end, Steps 2 and 3 | none; the SPEC run worked §4's sets from the readings above with the judge unwritten | written by the audit into the overlay. With every pin set wrong, each mutant printed its red rows' causes: MS1 `at (2048 8) pf-key width 33 outside its row`, `header 336 B, the slots take 344`; MS2 check 12, slots 368; MS3 tag 8, `total 2404 B, length 2396`; MS4 link id 3, slots 344; MS5 `pf-extra named by 0 field rows`; MS6 that and `the witness did not compile: ran exit 1, load: non-exhaustive case`; MS7 `length 2404, the widths sum to 2276`, slots 208; MS8 `pf-payload width 2049, payload 2048`, `total 2404 B, length 2405`; MS9 `(data ParcelField found 0 times in the source`; MT1 `pf-tag named by 0 field rows`; MT2 `pf-key width 32 outside its row`; MT3 `at (256 3) length 402 over the ceiling 390`; MT4 `header 304 B, the slots take 336`; MT5 `header line found 0 times`; MT6 `pf-gone has a field row and is not a source arm`; MT7 `at (1000 8) medium-pair? answers no`; MT8 `at (1024 8) H 9`. Negative probes over the built judge: a set equal to the base reads `unapplied`; `1 to 2 b`, a pair cell `none (a route kind` left open, and a blank line under the profile header each red B1 alone; an inverted range `32 to 16 B` reds B4 alone; five mutant lines read MX red | agrees: Steps 2 and 3 carry the measured text, and §4's sets are measured on it |
| the bank, `docs/banks/wire.md:828-867` | the tables and the grammar of design §6 item 1 (`:293-349`) | present as written: field table header `:831`, separator `:832`, nine rows `:833-841`; profile table header `:843`, separator `:844`, four rows `:845-848`; grammar `:859-867`. Both headers sit at column 0. Shard 6's What line keeps an older profile table (`:249-254`, header `` | profile | `H` | payload | header | total | ``, indented two spaces) whose three pair rows read `at the parcel budget tables` in the header and total cells (`:251-253`) since `7bf1f7ab`; its ceremonial row keeps the reach model's estimates, as the gated table's does. The tables state admitted sets and derived header and total figures, never a width: the one statement of each width is `parcel-field-width` in the module, read through the witness, and the tables are its checked mirror (B4 against the field rows' sets, B8 against header and total). The prose under the tables, which once restated `42 B a slot` and `the 16 B tag`, now names `parcel-field-width` and `the tag` with no figure (`:850-851`, since `790191e0`), so no prose restates a width (§5 item 2) | **constrains:** a table is found by an exact whole-line match of its header, unindented, exactly once; the older table differs in header and indent and is not read. The judge and witness hold no width literal |
| the grammar the judge parses, against the bank's text (`:859-867`) | decision 16 (`:221`) | the judge accepts the bank's grammar as written: a `parcel field` cell one backticked arm or `none (<owner>)`, opening `none (` and closing `)`; `admits` one of `<a> B`, `<a> to <b> B`, `<a> or <b> B`, `medium`, with no order asked of `a` and `b` (an inverted range admits no width, so B4 reds it); `line` and a `none` row's `admits` unread; `pair` a backticked `(<n> <h>)`, the cell equal to its re-rendering, or `none (<reason>)`; `ceiling` `<n> B` or `none`; header and total `<k> B` on a pair row, unread on a `none` row. It also reads four things the paragraph leaves unstated and the tables as printed meet: each header once, the separator `|---` per column then `|` on the next line, `H` a numeral, `payload` `<k> B` | agrees. The four unstated readings are reported in §5 for the doc tier |
| the bank mutants' needles | MT1 to MT8 (`:275-280`) | at `21a9dcb4` each needle of §4 occurs once in `docs/banks/wire.md` (`grep -cF`) | agrees. MT1 deletes a line and MT6 inserts one, so the front end carries a `drop` beside `route.sh`'s `edit` (`tools/test/route.sh:46-56`), and an edit whose replacement holds a newline, as `route.sh`'s M6 does |
| reading the bank | a markdown row splitter over `pin-text`'s line index (design §6 size, `:378-379`) | `pin-lines` (`lib/evidence/pin-text.chiral:67`) indexes the file's lines in one pass; a 55,034 B bank through `str-split "\n"` would re-copy the remaining text once per line | **constrains:** the judge imports `evidence/pin-text` and reads both files through `gj-read-path` then `pin-lines` |
| numbers in a cell | `<a> B` and the like (decision 16) | `str->i64` answers 0 on a non-digit (`lib/prelude/prelude.chiral:150`) | **constrains:** a numeral is read only where `(str-eq (i64->str (str->i64 w)) w)` and the value is at least 0; any other word breaks the row's grammar and reds B1 |
| the gate form | native, on `E208`'s floor, front end building and listing only (decision 14) | since 2026-10-03 every gate is chirality and every gate row owes a run mutant (`records/author-calls.md:545`, `:546`, `:549`), and a judge holds no `extern` (`:698`); `E199`'s SPEC applies the same rulings (`docs/elements/specs/E199-sock-send-fd-lowers-tal-SPEC.md:96`). `judge_build` builds with the promoted binary (`tools/test/judge.sh:51-58`) | agrees. Every deadline is the judge's through `gj-run-argv` (`:547`); the front end carries no `timeout` and no stderr file |
| `:545`, the judge's import closure | no shrednet module (decision 1) | the judge imports `prelude/prelude`, `prelude/list`, `prelude/string`, `ports/ports`, `runtime/proc`, `evidence/expect`, `evidence/gate-judge`, `evidence/pin-text`; `pin-text` imports prelude only (`lib/evidence/pin-text.chiral:35-37`) | agrees: the registration witness's C1 and C2 read nothing new |
| names, decision 15 (`:220`) | `gate-parcel-budget`, `gate-parcel-budget-main`, `parcel-budget`, `gpb-`, `pbw-` free | re-grepped at `21a9dcb4` and again at `7bf1f7ab`, working tree included, over `lib/`, `prog/`, `tools/` and `docs/elements/`: no site outside this SPEC and this element's catalog and ledger rows. `E342`'s subject is names under `lib/protocol/shrednet/` and its outside file (`docs/arcs/parts/shrednet-SN41.md:268`); the judge and witness sit outside it | agrees |
| the fixture directory, `tools/test/user-refusal.sh:62` | `tools/test/samples/e<NN>/` (decision 15) | Phase 44 reads `tools/test/samples/*.chiral` at the top level alone | agrees: `tools/test/samples/e355/` |
| the registration witness's G7 and G8 (`prog/gate-registration.chiral:31-38`) | none | every judge named by a `judge_build` call or the one assignment it reads | **constrains:** one `JUDGE=` line (precedent `tools/test/route.sh:39`) |
| `tools/test/run-tests.sh` | one phase line (design §6 size, `:382-383`) | the working copy carries another lane's uncommitted hunks; at the index the last dispatch line is `run_phase 147` (`route.sh`), before the `# ---- registration` block | **constrains:** the patch is cut against the index's copy, `E342`'s, `E351`'s and `E354`'s procedure |
| the phase number | taken when the SPEC lands (`:382-383`) | committed claims: 150 `E209`, 151 `E351` (`docs/elements/specs/E351-parcel-size-h-per-medium-SPEC.md:71`), 152 `E354` (`docs/elements/specs/E354-parcel-codec-every-parcel-header-SPEC.md:92`, audited `482743c9`). This claim is committed (`2395fd19`). Re-grepped at `25d486c6` over `docs/`, `records/`, `tools/`, `.planning/`, `prog/` and `lib/`, working tree included: `run_phase 153` occurs nowhere; `Phase 153` occurs outside this file only in `docs/elements/specs/E358-audience-views-one-reader-parcels-SPEC.md` (`:27`, `:81`, `:397`, `:471`), committed later (`b0ea7552`), whose commit names the collision with this earlier claim and moves its own number at its audit | **constrains:** Phase 153. `E358` took Phase 154 at its audit (`d8416bb5`) and names 153 since only as this element's, a reference and no claim; Step 0 stops on a claim outside this file (§5) |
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
  `(pf-key 32)`, `(pf-check 8)`, `(pf-tag 16) (pf-pair 4))))`, `(pf-link-id 2)`,
  `(pf-payload n)`, `(pf-link-id) (pf-key) (pf-check) (pf-payload) (pf-tag) (pf-pair))`,
  `(+ (* h parcel-slot-length) (+ (parcel-width n pf-payload) (parcel-width n pf-tag)))`,
  `(data ParcelField ((f CryptoForm))`. In `docs/banks/wire.md`, each bank
  needle of §4 occurs exactly once, and the two header lines stand at column 0.
  Confirm `tools/test/samples/e355/`, `prog/gate-parcel-budget.chiral` and
  `tools/test/parcel-budget.sh` absent; re-grep `gpb-` and `pbw-` under `lib/`, `prog/` and `tools/`, each absent,
  and `Phase 153` and `run_phase 153`, each claimed by no file but this one (`E358`'s SPEC names both as this element's). Any
  miss or hit stops the run and returns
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
    (cons pf-link-id (cons pf-key (cons pf-check (cons pf-payload (cons pf-tag (cons pf-pair nil)))))))

  (def pbw-name (-> (ParcelField parcel-crypto-form) Str)
    (lam (a)
      (case a
        (pf-link-id "pf-link-id")
        (pf-key "pf-key")
        (pf-check "pf-check")
        (pf-payload "pf-payload")
        (pf-tag "pf-tag") (pf-pair "pf-pair"))))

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
  `(cons pf-pair (cons pf-extra nil))` in `pbw-arms` (one more closing paren)
  and `(pf-extra "pf-extra")` as `pbw-name`'s last arm, under a header naming
  it MS5's witness, compiled only over MS5's module.
- **Size:** S, about 160 lines over two files.

### Step 2: the judge

- **Target:** `prog/gate-parcel-budget.chiral`, new.
- **Change:** a raw entry module, entry `gate-parcel-budget-main`, importing
  `prelude/prelude`, `prelude/list`, `prelude/string`, `ports/ports`,
  `runtime/proc`, `evidence/expect`, `evidence/gate-judge`,
  `evidence/pin-text`; no `typing/` or `protocol/` module, no `extern` or
  `porttype` form, no `str-sub`, `bslice` or `insecure` in its text. Names
  prefixed `gpb-`. Its header lists inputs, rows and mutants as
  `prog/gate-refine-empty.chiral:1-35` does, and names `docs/banks/wire.md`
  "Shard 6, the parcel budget tables" as the format it reads.
  - **Inputs on stdin** (`gj-stdin-lines`): `cc <path>`; `scratch <dir>`;
    `set base <dir>`; `mut <label> <dir>` per mutant; `mode full`. A set
    directory holds `witness.blob`, `source.chiral` and `budget.md`.
  - **Reading a set.** `budget.md` and `source.chiral` through `gj-read-path`
    and `pin-lines`. A table is the line equal, whole and unindented, to its
    header, `| field | parcel field | admits | line |` or
    `| profile | pair | H | payload | ceiling | header | total |`, found exactly
    once; the next line is exactly `|---` once per column, then `|`; its rows
    are the following lines that begin `|`, ending at the first that does not.
    A row's cells are `str-split "|"` less an empty first and last piece, each
    `str-trim`med, and number exactly the header's columns. Field row:
    `parcel field` is a backticked arm, the cell equal to `` ` `` + arm +
    `` ` `` with no space in the arm, or opens `none (` and closes `)`; on an
    arm row `admits` splits on single spaces into `medium`, `<a> B`,
    `<a> to <b> B` or `<a> or <b> B`, no order asked of `a` and `b`; `line`,
    and `admits` on a `none` row, are not read. Profile row: `pair` is
    `` `(<n> <h>)` ``, the cell equal to its re-rendering, or opens `none (`
    and closes `)`; on a pair row `H` is a numeral, `payload`, `header` and
    `total` are `<k> B`, and `ceiling` is `<k> B` or `none`; on a `none` row
    nothing past `pair` is read. A numeral passes the round trip of §2. The
    arms: §2's token walk over `source.chiral`.
  - **Running the witness.** The pairs of the profile rows with a pair, in
    table order, written as `<n> <h>` lines to `<scratch>/<label>.pairs`; the
    blob compiled `/bin/sh -c '"$0" <"$1" >"$2" && chmod +x "$2"' <cc> <blob> <elf>`
    through `gj-run-argv` under a 300 s deadline (`prog/gate-region-buffer.chiral:95-101`),
    the base ELF reused for a set whose `witness.blob` is byte-equal to the
    base set's; the ELF run `/bin/sh -c 'exec "$0" <"$1"' <elf> <pairs>` under
    60 s.
  - **Rows**, each printed through `gj-ok` or `gj-fail` with its observation;
    on the base set a skipped row prints `FAIL` with `skipped: <cause>`:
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
      `w pf-pair + h × (w pf-link-id + w pf-key + w pf-check) + w pf-payload + w pf-tag`,
      each term the witness's width at that pair; a term with no width line
      reds B6 naming it.
    - **B7** at each row stating a ceiling, `length` at most it.
    - **B8** at each row with a pair, `header` equals
      `h × (w pf-link-id + w pf-key + w pf-check)` and `total` equals
      `length`.
    - **MX** under `mode full`, the `mut` labels are MS1 to MS9 then MT1 to
      MT8, each once, so a mutant the front end failed to hand in reds here.
  - **Mutants.** The base set must read every row ok. Under `mode full` each
    `mut` set is first checked to hold at least one of its three files
    differing from the base set's; an unapplied mutant reads red. Each is
    judged by the same row functions and its red set (rows printing `FAIL`;
    `skip` is neither) compared with §4's table, held in the judge as
    `gpb-pinned`; a mismatch prints each red row's observation. Tally through
    `gj-tally`; the judge exits 0 only when every base row is ok, MX is ok and
    every red set matches.

  The module is this text, measured in §2:

  ```
  ; gate-parcel-budget.chiral -- E355's native judge
  ; (docs/elements/specs/E355-parcel-budget-check-every-parcel-SPEC.md §3 step 2,
  ; §4; design docs/arcs/parts/shrednet-SN11.md). A raw entry module
  ; (records/author-calls.md:698), its entry `gate-parcel-budget-main`, built by
  ; tools/test/judge.sh's `judge_build` with the promoted binary and run last by
  ; tools/test/parcel-budget.sh, which hands it its inputs on stdin as lines:
  ;
  ;   cc <path>          the compiler under test, which compiles the witness
  ;   scratch <dir>      where a set's pairs file and ELF are written
  ;   set base <dir>     the tracked tree's set
  ;   mut <label> <dir>  MS1 to MS9, MT1 to MT8, one set each
  ;   mode full          judge the mutants
  ;
  ; A set directory holds witness.blob (tools/test/samples/e355/pb-widths.chiral
  ; resolved over a lib/), source.chiral (lib/protocol/shrednet/parcel.chiral)
  ; and budget.md (docs/banks/wire.md). The format read is the bank's "Shard 6,
  ; the parcel budget tables": the two tables and the grammar beneath them.
  ;
  ;   B1  both tables found once with their separators, a field row and a
  ;       profile row with a pair, every row under the grammar, the source's
  ;       (data ParcelField ...) form found once with an arm. Red: B2-B8 skip.
  ;   B2  every source arm named by exactly one field row
  ;   B3  every arm a field row names is a source arm
  ;   B4  the witness compiles and runs, one pair line per handed pair in order,
  ;       a width line for every source arm and no other at each pair; each
  ;       width of an arm whose row admits a fixed set inside it. A red report
  ;       skips B5-B8; a red width does not.
  ;   B5  each pair row: medium yes, H = h, payload = n, every `medium` arm n wide
  ;   B6  length = pair + h x (link id + key + check) + payload + tag, the witness's widths
  ;   B7  length at most a stated ceiling
  ;   B8  header = h x (link id + key + check), total = length
  ;   MX  the seventeen mutant labels handed in once each, in order
  ;   MS1-MS9, MT1-MT8  each set differs from the base in a file, its whole red
  ;       set pinned (gpb-pinned, SPEC §4); a miss prints each red row's
  ;       observation beneath it.
  ;
  ; The witness is compiled `/bin/sh -c '"$0" <"$1" >"$2" && chmod +x "$2"'
  ; <cc> <blob> <elf>` and run `/bin/sh -c 'exec "$0" <"$1"' <elf> <pairs>`: a
  ; gj-run child inherits the judge's stdin, already read to EOF. A set whose
  ; blob equals the base set's runs the base ELF. The judge declares no extern
  ; and no porttype, and imports no typing/ or protocol/ module
  ; (records/author-calls.md:545).

  (import "prelude/prelude")
  (import "prelude/list")
  (import "prelude/string")
  (import "ports/ports")
  (import "runtime/proc")
  (import "evidence/expect")
  (import "evidence/gate-judge")
  (import "evidence/pin-text")

  ; ---- small helpers ---------------------------------------------------------

  (def gpb-c3 (-> Str Str Str Str) (lam (a b c) (str-cat a (str-cat b c))))

  (declare gpb-nth (-> I64 (List Str) Str))
  (def gpb-nth
    (lam (i ls)
      (case ls
        (nil "")
        ((cons l r) (case (=i i 0) (true l) (false (gpb-nth (- i 1) r)))))))

  (declare gpb-last (-> (List Str) Str))
  (def gpb-last
    (lam (ls)
      (case ls
        (nil "")
        ((cons l r) (case r (nil l) (_ (gpb-last r)))))))

  (declare gpb-init (-> (List Str) (List Str)))
  (def gpb-init
    (lam (ls)
      (case ls
        (nil ls)
        ((cons l r) (case r (nil (the (List Str) nil)) (_ (cons l (gpb-init r))))))))

  (declare gpb-trims (-> (List Str) (List Str)))
  (def gpb-trims
    (lam (ls)
      (case ls
        (nil ls)
        ((cons l r) (cons (str-trim l) (gpb-trims r))))))

  (def gpb-words (-> Str (List Str)) (lam (s) (gj-drop-empty (str-split " " s))))

  (def gpb-ends? (-> Str Str Bool) (lam (suffix s) (str-eq (gpb-last (str-split suffix s)) "")))

  ; a numeral: the word i64->str gives back, at least 0
  (def gpb-num? (-> Str Bool)
    (lam (w) (and (str-eq (i64->str (str->i64 w)) w) (<=i 0 (str->i64 w)))))

  (def gpb-get (-> Str (List Str) Str)
    (lam (key ls)
      (case ls
        (nil "")
        ((cons l r)
          (case (str-starts-with (str-cat key " ") l)
            (true (str-strip-prefix (str-cat key " ") l))
            (false (gpb-get key r)))))))

  (def gpb-all (-> Str (List Str) (List Str))
    (lam (key ls)
      (case ls
        (nil (the (List Str) nil))
        ((cons l r)
          (case (str-starts-with (str-cat key " ") l)
            (true (cons (str-strip-prefix (str-cat key " ") l) (gpb-all key r)))
            (false (gpb-all key r)))))))

  (def gpb-read (=> Str Bytes)
    (lam (p)
      (case (=i (str-len p) 0)
        (true (str->bytes ""))
        (false (case (gj-read-path p) ((gj-read-ok b) b) ((gj-read-err q n) (str->bytes "")))))))

  (def gpb-lines (-> Bytes (List Str)) (lam (b) (case (pin-lines b) ((pin-lines-of n ls) ls))))

  (declare gpb-count-eq (-> Str (List Str) I64))
  (def gpb-count-eq
    (lam (s ls)
      (case ls
        (nil 0)
        ((cons l r) (+ (case (str-eq l s) (true 1) (false 0)) (gpb-count-eq s r))))))

  (declare gpb-member? (-> Str (List Str) Bool))
  (def gpb-member?
    (lam (s ls)
      (case ls
        (nil false)
        ((cons l r) (case (str-eq l s) (true true) (false (gpb-member? s r)))))))

  ; ---- the bank's tables (Shard 6, the parcel budget tables) -----------------

  (def gpb-fhdr Str "| field | parcel field | admits | line |")
  (def gpb-fsep Str "|---|---|---|---|")
  (def gpb-phdr Str "| profile | pair | H | payload | ceiling | header | total |")
  (def gpb-psep Str "|---|---|---|---|---|---|---|")

  (declare gpb-after (-> Str (List Str) (List Str)))
  (def gpb-after
    (lam (s ls)
      (case ls
        (nil ls)
        ((cons l r) (case (str-eq l s) (true r) (false (gpb-after s r)))))))

  ; the lines that begin "|", up to the first that does not
  (declare gpb-rows (-> (List Str) (List Str)))
  (def gpb-rows
    (lam (ls)
      (case ls
        (nil ls)
        ((cons l r) (case (str-starts-with "|" l) (true (cons l (gpb-rows r))) (false (the (List Str) nil)))))))

  (data GpbT () (gpb-t (rows (List Str))) (gpb-t-bad (why Str)))

  ; a table: its header a whole line exactly once, its separator the next line
  (def gpb-table (-> Str Str (List Str) GpbT)
    (lam (hdr sep ls)
      (let (k (gpb-count-eq hdr ls))
        (case (=i k 1)
          (false (gpb-t-bad (gpb-c3 "header line found " (i64->str k) (str-cat " times: " hdr))))
          (true
            (case (gpb-after hdr ls)
              (nil (gpb-t-bad (str-cat "no line under " hdr)))
              ((cons s r)
                (case (str-eq s sep)
                  (false (gpb-t-bad (str-cat "the line under the header is not its separator: " s)))
                  (true (gpb-t (gpb-rows r)))))))))))

  (data GpbCells () (gpb-cells (cs (List Str))) (gpb-cells-bad))

  ; a row's cells: str-split "|" less an empty first and last piece, trimmed
  (def gpb-cells-of (-> Str GpbCells)
    (lam (l)
      (case (str-split "|" l)
        (nil gpb-cells-bad)
        ((cons a r)
          (case (and (str-eq a "") (str-eq (gpb-last r) ""))
            (true (gpb-cells (gpb-trims (gpb-init r))))
            (false gpb-cells-bad))))))

  ; the text between the backticks of a cell that is exactly `x`, else ""
  (def gpb-tick-inner (-> Str Str)
    (lam (c)
      (let (ps (str-split "`" c))
        (case (and (=i (length Str ps) 3) (and (str-eq (gpb-nth 0 ps) "") (str-eq (gpb-nth 2 ps) "")))
          (true (gpb-nth 1 ps))
          (false "")))))

  (def gpb-none? (-> Str Bool) (lam (c) (and (str-starts-with "none (" c) (gpb-ends? ")" c))))

  ; `<k> B`, its k; -1 otherwise
  (def gpb-bytes (-> Str I64)
    (lam (c)
      (let (ws (str-split " " c))
        (case (and (=i (length Str ws) 2) (and (gpb-num? (gpb-nth 0 ws)) (str-eq (gpb-nth 1 ws) "B")))
          (true (str->i64 (gpb-nth 0 ws)))
          (false (- 0 1))))))

  (data GpbAdm ()
    (adm-medium)
    (adm-set (vs (List I64)))
    (adm-range (lo I64) (hi I64))
    (adm-unread)
    (adm-bad))

  (def gpb-adm (-> Str GpbAdm)
    (lam (c)
      (let (ws (str-split " " c))
        (let (k (length Str ws))
          (let (a (gpb-nth 0 ws))
            (let (b (gpb-nth 2 ws))
              (cond ((and (=i k 1) (str-eq a "medium")) adm-medium)
                    ((and (=i k 2) (and (gpb-num? a) (str-eq (gpb-nth 1 ws) "B")))
                      (adm-set (cons (str->i64 a) (the (List I64) nil))))
                    ((and (=i k 4) (and (gpb-num? a) (and (gpb-num? b) (str-eq (gpb-nth 3 ws) "B"))))
                      (cond ((str-eq (gpb-nth 1 ws) "to") (adm-range (str->i64 a) (str->i64 b)))
                            ((str-eq (gpb-nth 1 ws) "or") (adm-set (cons (str->i64 a) (cons (str->i64 b) (the (List I64) nil)))))
                            (else adm-bad)))
                    (else adm-bad))))))))

  (declare gpb-in-set? (-> I64 (List I64) Bool))
  (def gpb-in-set?
    (lam (w vs)
      (case vs
        (nil false)
        ((cons v r) (case (=i v w) (true true) (false (gpb-in-set? w r)))))))

  ; a field row: the arm it names ("" on a none row) and what it admits
  (data GpbF () (gpb-f (arm Str) (adm GpbAdm)))
  (data GpbFR () (gpb-f-ok (r GpbF)) (gpb-f-bad (why Str)))

  (def gpb-frow (-> Str GpbFR)
    (lam (l)
      (case (gpb-cells-of l)
        (gpb-cells-bad (gpb-f-bad (str-cat "a field row that does not open and close with |: " l)))
        ((gpb-cells cs)
          (case (=i (length Str cs) 4)
            (false (gpb-f-bad (str-cat "a field row without four cells: " l)))
            (true
              (let (pf (gpb-nth 1 cs))
                (let (arm (gpb-tick-inner pf))
                  (case (or (=i (str-len arm) 0) (str-contains arm " "))
                    (true
                      (case (gpb-none? pf)
                        (true (gpb-f-ok (gpb-f "" adm-unread)))
                        (false (gpb-f-bad (str-cat "a parcel field cell neither one backticked arm nor none (<owner>): " l)))))
                    (false
                      (let (ad (gpb-adm (gpb-nth 2 cs)))
                        (case ad
                          (adm-bad (gpb-f-bad (str-cat "an admits cell outside the grammar: " l)))
                          (_ (gpb-f-ok (gpb-f arm ad)))))))))))))))

  (data GpbFs () (gpb-fs-ok (rs (List GpbF))) (gpb-fs-bad (why Str)))

  (declare gpb-frows (-> (List Str) GpbFs))
  (def gpb-frows
    (lam (ls)
      (case ls
        (nil (gpb-fs-ok (the (List GpbF) nil)))
        ((cons l r)
          (case (gpb-frow l)
            ((gpb-f-bad w) (gpb-fs-bad w))
            ((gpb-f-ok f)
              (case (gpb-frows r)
                ((gpb-fs-bad w) (gpb-fs-bad w))
                ((gpb-fs-ok fs) (gpb-fs-ok (cons f fs))))))))))

  ; a profile row with a pair; ceil -1 when the row states none
  (data GpbP () (gpb-p (n I64) (h I64) (hh I64) (pay I64) (ceil I64) (hdr I64) (tot I64)))
  (data GpbPR () (gpb-p-row (r GpbP)) (gpb-p-none) (gpb-p-bad (why Str)))
  (data GpbPair () (gpb-pair (n I64) (h I64)) (gpb-pair-none) (gpb-pair-bad))

  ; `(<n> <h>)`, the cell equal to its re-rendering, or none (<reason>)
  (def gpb-pair-of (-> Str GpbPair)
    (lam (c)
      (let (ws (str-split " " (str-replace (str-replace (gpb-tick-inner c) "(" "") ")" "")))
        (let (n (gpb-nth 0 ws))
          (let (h (gpb-nth 1 ws))
            (case (and (=i (length Str ws) 2)
                    (and (gpb-num? n) (and (gpb-num? h) (str-eq c (str-cat "`(" (str-cat n (str-cat " " (str-cat h ")`"))))))))
              (true (gpb-pair (str->i64 n) (str->i64 h)))
              (false (case (gpb-none? c) (true gpb-pair-none) (false gpb-pair-bad)))))))))

  (def gpb-ceil (-> Str I64)
    (lam (c)
      (case (str-eq c "none")
        (true (- 0 1))
        (false (let (k (gpb-bytes c)) (case (<i k 0) (true (- 0 2)) (false k)))))))

  (def gpb-prow (-> Str GpbPR)
    (lam (l)
      (case (gpb-cells-of l)
        (gpb-cells-bad (gpb-p-bad (str-cat "a profile row that does not open and close with |: " l)))
        ((gpb-cells cs)
          (case (=i (length Str cs) 7)
            (false (gpb-p-bad (str-cat "a profile row without seven cells: " l)))
            (true
              (case (gpb-pair-of (gpb-nth 1 cs))
                (gpb-pair-bad (gpb-p-bad (str-cat "a pair cell neither `(<n> <h>)` nor none (<reason>): " l)))
                (gpb-pair-none gpb-p-none)
                ((gpb-pair n h)
                  (let (hc (gpb-nth 2 cs))
                    (let (hh (case (gpb-num? hc) (true (str->i64 hc)) (false (- 0 1))))
                      (let (pay (gpb-bytes (gpb-nth 3 cs)))
                        (let (ceil (gpb-ceil (gpb-nth 4 cs)))
                          (let (hdr (gpb-bytes (gpb-nth 5 cs)))
                            (let (tot (gpb-bytes (gpb-nth 6 cs)))
                              (case (and (<=i 0 hh) (and (<=i 0 pay) (and (<=i (- 0 1) ceil) (and (<=i 0 hdr) (<=i 0 tot)))))
                                (true (gpb-p-row (gpb-p n h hh pay ceil hdr tot)))
                                (false (gpb-p-bad (str-cat "a pair row's H, payload, ceiling, header or total outside the grammar: " l))))))))))))))))))

  (data GpbPs () (gpb-ps-ok (rs (List GpbP))) (gpb-ps-bad (why Str)))

  (declare gpb-prows (-> (List Str) GpbPs))
  (def gpb-prows
    (lam (ls)
      (case ls
        (nil (gpb-ps-ok (the (List GpbP) nil)))
        ((cons l r)
          (case (gpb-prow l)
            ((gpb-p-bad w) (gpb-ps-bad w))
            (gpb-p-none (gpb-prows r))
            ((gpb-p-row p)
              (case (gpb-prows r)
                ((gpb-ps-bad w) (gpb-ps-bad w))
                ((gpb-ps-ok ps) (gpb-ps-ok (cons p ps))))))))))

  ; ---- the source's arms: a token walk over (data ParcelField ...) -----------

  (def gpb-code (-> Str Str) (lam (l) (gpb-nth 0 (str-split ";" l))))
  (def gpb-pad (-> Str Str)
    (lam (s) (str-replace (str-replace (str-replace s "\t" " ") "(" " ( ") ")" " ) ")))

  (declare gpb-toks (-> (List Str) (List Str)))
  (def gpb-toks
    (lam (ls)
      (case ls
        (nil ls)
        ((cons l r) (append Str (gpb-words (gpb-pad (gpb-code l))) (gpb-toks r))))))

  (def gpb-at-form? (-> (List Str) Bool)
    (lam (ts) (and (str-eq (gpb-nth 0 ts) "(") (and (str-eq (gpb-nth 1 ts) "data") (str-eq (gpb-nth 2 ts) "ParcelField")))))

  (declare gpb-runs (-> (List Str) I64))
  (def gpb-runs
    (lam (ts)
      (case ts
        (nil 0)
        ((cons t r) (+ (case (gpb-at-form? ts) (true 1) (false 0)) (gpb-runs r))))))

  (declare gpb-to-form (-> (List Str) (List Str)))
  (def gpb-to-form
    (lam (ts)
      (case ts
        (nil ts)
        ((cons t r) (case (gpb-at-form? ts) (true (ms-drop Str 3 ts)) (false (gpb-to-form r)))))))

  ; the tokens after the group that closes at depth d
  (declare gpb-skip (-> I64 (List Str) (List Str)))
  (def gpb-skip
    (lam (d ts)
      (case ts
        (nil ts)
        ((cons t r)
          (cond ((str-eq t "(") (gpb-skip (+ d 1) r))
                ((str-eq t ")") (case (=i d 1) (true r) (false (gpb-skip (- d 1) r))))
                (else (gpb-skip d r)))))))

  (data GpbArms () (gpb-arms (arms (List Str))) (gpb-arms-bad (why Str)))

  ; the head token of every group at depth 1, until the form closes
  (declare gpb-arms-go (-> (List Str) GpbArms))
  (def gpb-arms-go
    (lam (ts)
      (case ts
        (nil (gpb-arms-bad "the (data ParcelField ...) form does not close"))
        ((cons t r)
          (cond ((str-eq t ")") (gpb-arms (the (List Str) nil)))
                ((str-eq t "(")
                  (case r
                    (nil (gpb-arms-bad "the (data ParcelField ...) form does not close"))
                    ((cons a q)
                      (case (or (str-eq a "(") (str-eq a ")"))
                        (true (gpb-arms-bad "an arm of (data ParcelField ...) with no head word"))
                        (false
                          (case (gpb-arms-go (gpb-skip 1 q))
                            ((gpb-arms more) (gpb-arms (cons a more)))
                            ((gpb-arms-bad w) (gpb-arms-bad w))))))))
                (else (gpb-arms-go r)))))))

  (def gpb-source-arms (-> Bytes GpbArms)
    (lam (src)
      (let (ts (gpb-toks (gpb-lines src)))
        (let (k (gpb-runs ts))
          (case (=i k 1)
            (false (gpb-arms-bad (gpb-c3 "(data ParcelField found " (i64->str k) " times in the source")))
            (true
              (let (fs (gpb-to-form ts))
                (case (str-eq (gpb-nth 0 fs) "(")
                  (false (gpb-arms-bad "(data ParcelField has no parameter list"))
                  (true (gpb-arms-go (gpb-skip 0 fs)))))))))))

  ; ---- the witness ------------------------------------------------------------

  (def gpb-cdl Deadline (dl-ms 300000))
  (def gpb-rdl Deadline (dl-ms 60000))

  (def gpb-compile (=> Str Str Str GjRunR)
    (lam (cc blob elf)
      (gj-run-argv (cons "/bin/sh" (cons "-c" (cons "\"$0\" <\"$1\" >\"$2\" && chmod +x \"$2\""
        (cons cc (cons blob (cons elf nil)))))) gpb-cdl gr-none)))

  (def gpb-exec (=> Str Str GjRunR)
    (lam (elf pairs)
      (gj-run-argv (cons "/bin/sh" (cons "-c" (cons "exec \"$0\" <\"$1\"" (cons elf (cons pairs nil))))) gpb-rdl gr-none)))

  (declare gpb-pairs-text (-> (List GpbP) Str))
  (def gpb-pairs-text
    (lam (ps)
      (case ps
        (nil "")
        ((cons p r)
          (case p
            ((gpb-p n h hh pay ceil hdr tot)
              (str-cat (gpb-c3 (i64->str n) " " (str-cat (i64->str h) "\n")) (gpb-pairs-text r))))))))

  ; the report: a pair line and the width lines under it
  (data GpbW () (gpb-w (arm Str) (w I64)))
  (data GpbPL () (gpb-pl (n I64) (h I64) (med Bool) (len I64) (ws (List GpbW))))
  (data GpbRep () (gpb-rep (ps (List GpbPL))) (gpb-rep-bad (why Str)))
  (data GpbWs () (gpb-ws (ws (List GpbW)) (rest (List Str))) (gpb-ws-bad (why Str)))

  (declare gpb-widths (-> I64 I64 (List Str) GpbWs))
  (def gpb-widths
    (lam (n h ls)
      (case ls
        (nil (gpb-ws (the (List GpbW) nil) ls))
        ((cons l r)
          (let (ws (str-split " " l))
            (case (str-eq (gpb-nth 0 ws) "width")
              (false (gpb-ws (the (List GpbW) nil) ls))
              (true
                (case (and (=i (length Str ws) 5)
                        (and (str-eq (gpb-nth 1 ws) (i64->str n)) (and (str-eq (gpb-nth 2 ws) (i64->str h)) (gpb-num? (gpb-nth 4 ws)))))
                  (false (gpb-ws-bad (str-cat "a width line outside the format: " l)))
                  (true
                    (case (gpb-widths n h r)
                      ((gpb-ws-bad w) (gpb-ws-bad w))
                      ((gpb-ws more rest) (gpb-ws (cons (gpb-w (gpb-nth 3 ws) (str->i64 (gpb-nth 4 ws))) more) rest))))))))))))

  (declare gpb-rep-go (-> (List Str) GpbRep))
  (def gpb-rep-go
    (lam (ls)
      (case ls
        (nil (gpb-rep-bad "the report has no end line"))
        ((cons l r)
          (let (ws (str-split " " l))
            (cond ((str-eq l "end")
                    (case r (nil (gpb-rep (the (List GpbPL) nil))) (_ (gpb-rep-bad "a line after end"))))
                  ((and (=i (length Str ws) 7)
                     (and (str-eq (gpb-nth 0 ws) "pair")
                     (and (gpb-num? (gpb-nth 1 ws)) (and (gpb-num? (gpb-nth 2 ws))
                     (and (str-eq (gpb-nth 3 ws) "medium")
                     (and (or (str-eq (gpb-nth 4 ws) "yes") (str-eq (gpb-nth 4 ws) "no"))
                     (and (str-eq (gpb-nth 5 ws) "length") (gpb-num? (gpb-nth 6 ws)))))))))
                    (let (n (str->i64 (gpb-nth 1 ws)))
                      (let (h (str->i64 (gpb-nth 2 ws)))
                        (case (gpb-widths n h r)
                          ((gpb-ws-bad w) (gpb-rep-bad w))
                          ((gpb-ws wl rest)
                            (case (gpb-rep-go rest)
                              ((gpb-rep-bad w) (gpb-rep-bad w))
                              ((gpb-rep more)
                                (gpb-rep (cons (gpb-pl n h (str-eq (gpb-nth 4 ws) "yes") (str->i64 (gpb-nth 6 ws)) wl) more)))))))))
                  (else (gpb-rep-bad (str-cat "a line outside the format: " l)))))))))

  (declare gpb-wof (-> Str (List GpbW) I64))
  (def gpb-wof
    (lam (arm ws)
      (case ws
        (nil (- 0 1))
        ((cons w r) (case w ((gpb-w a v) (case (str-eq a arm) (true v) (false (gpb-wof arm r)))))))))

  (declare gpb-wcount (-> Str (List GpbW) I64))
  (def gpb-wcount
    (lam (arm ws)
      (case ws
        (nil 0)
        ((cons w r) (case w ((gpb-w a v) (+ (case (str-eq a arm) (true 1) (false 0)) (gpb-wcount arm r))))))))

  ; the pairs handed, in order, against the pair lines
  (declare gpb-pairs-match (-> (List GpbP) (List GpbPL) Str))
  (def gpb-pairs-match
    (lam (ps pls)
      (case ps
        (nil (case pls (nil "") (_ "more pair lines than pairs handed")))
        ((cons p r)
          (case pls
            (nil "fewer pair lines than pairs handed")
            ((cons q s)
              (case p
                ((gpb-p n h hh pay ceil hdr tot)
                  (case q
                    ((gpb-pl qn qh med len ws)
                      (case (and (=i n qn) (=i h qh))
                        (false (gpb-c3 "pair line " (i64->str qn) (gpb-c3 " " (i64->str qh) (gpb-c3 " where " (i64->str n) (str-cat " " (i64->str h))))))
                        (true (gpb-pairs-match r s)))))))))))))

  ; at one pair: each source arm once, no other arm
  (declare gpb-arms-once (-> (List Str) (List GpbW) Str))
  (def gpb-arms-once
    (lam (arms ws)
      (case arms
        (nil "")
        ((cons a r)
          (case (=i (gpb-wcount a ws) 1)
            (false (gpb-c3 a " reported " (str-cat (i64->str (gpb-wcount a ws)) " times")))
            (true (gpb-arms-once r ws)))))))

  (declare gpb-no-other (-> (List Str) (List GpbW) Str))
  (def gpb-no-other
    (lam (arms ws)
      (case ws
        (nil "")
        ((cons w r)
          (case w
            ((gpb-w a v)
              (case (gpb-member? a arms)
                (false (str-cat a " reported, not a source arm"))
                (true (gpb-no-other arms r)))))))))

  (declare gpb-arms-each (-> (List Str) (List GpbPL) Str))
  (def gpb-arms-each
    (lam (arms pls)
      (case pls
        (nil "")
        ((cons q r)
          (case q
            ((gpb-pl n h med len ws)
              (let (a (gpb-arms-once arms ws))
                (let (b (gpb-no-other arms ws))
                  (cond ((<i 0 (str-len a)) (gpb-c3 (gpb-c3 "at (" (i64->str n) (gpb-c3 " " (i64->str h) ") ")) a ""))
                        ((<i 0 (str-len b)) (gpb-c3 (gpb-c3 "at (" (i64->str n) (gpb-c3 " " (i64->str h) ") ")) b ""))
                        (else (gpb-arms-each arms r)))))))))))

  ; ---- the rows ----------------------------------------------------------------

  (data GpbR () (r-ok) (r-fail (why Str)) (r-skip (why Str)))

  (def gpb-r (-> Str GpbR) (lam (why) (case (=i (str-len why) 0) (true r-ok) (false (r-fail why)))))

  (def gpb-at (-> I64 I64 Str) (lam (n h) (gpb-c3 "at (" (i64->str n) (gpb-c3 " " (i64->str h) ") "))))

  ; B2: every source arm named by exactly one field row
  (declare gpb-named (-> Str (List GpbF) I64))
  (def gpb-named
    (lam (arm fs)
      (case fs
        (nil 0)
        ((cons f r) (case f ((gpb-f a ad) (+ (case (str-eq a arm) (true 1) (false 0)) (gpb-named arm r))))))))

  (declare gpb-b2 (-> (List Str) (List GpbF) Str))
  (def gpb-b2
    (lam (arms fs)
      (case arms
        (nil "")
        ((cons a r)
          (case (=i (gpb-named a fs) 1)
            (false (gpb-c3 a " named by " (str-cat (i64->str (gpb-named a fs)) " field rows")))
            (true (gpb-b2 r fs)))))))

  ; B3: every arm a field row names is a source arm
  (declare gpb-b3 (-> (List Str) (List GpbF) Str))
  (def gpb-b3
    (lam (arms fs)
      (case fs
        (nil "")
        ((cons f r)
          (case f
            ((gpb-f a ad)
              (case (or (=i (str-len a) 0) (gpb-member? a arms))
                (true (gpb-b3 arms r))
                (false (str-cat a " has a field row and is not a source arm")))))))))

  ; B4's widths: each width of an arm whose row admits a fixed set lies in it
  (def gpb-admits? (-> GpbAdm I64 Bool)
    (lam (ad w)
      (case ad
        ((adm-set vs) (gpb-in-set? w vs))
        ((adm-range lo hi) (and (<=i lo w) (<=i w hi)))
        (_ true))))

  (declare gpb-w-rows (-> GpbW (List GpbF) Bool))
  (def gpb-w-rows
    (lam (w fs)
      (case fs
        (nil true)
        ((cons f r)
          (case f
            ((gpb-f a ad)
              (case w
                ((gpb-w arm v)
                  (case (and (str-eq a arm) (not (gpb-admits? ad v)))
                    (true false)
                    (false (gpb-w-rows w r)))))))))))

  (declare gpb-w-each (-> I64 I64 (List GpbW) (List GpbF) Str))
  (def gpb-w-each
    (lam (n h ws fs)
      (case ws
        (nil "")
        ((cons w r)
          (case (gpb-w-rows w fs)
            (true (gpb-w-each n h r fs))
            (false (case w ((gpb-w a v) (gpb-c3 (gpb-at n h) a (str-cat " width " (str-cat (i64->str v) " outside its row")))))))))))

  (declare gpb-b4w (-> (List GpbPL) (List GpbF) Str))
  (def gpb-b4w
    (lam (pls fs)
      (case pls
        (nil "")
        ((cons q r)
          (case q
            ((gpb-pl n h med len ws)
              (let (e (gpb-w-each n h ws fs))
                (case (=i (str-len e) 0) (true (gpb-b4w r fs)) (false e)))))))))

  ; B5: medium yes, H = h, payload = n, every `medium` arm n wide
  (declare gpb-medium-arms (-> I64 I64 (List GpbW) (List GpbF) Str))
  (def gpb-medium-arms
    (lam (n h ws fs)
      (case fs
        (nil "")
        ((cons f r)
          (case f
            ((gpb-f a ad)
              (let (w (gpb-wof a ws))
                (case (and (case ad (adm-medium true) (_ false)) (and (<=i 0 w) (not (=i w n))))
                  (true (gpb-c3 (gpb-at n h) a (gpb-c3 " width " (i64->str w) (str-cat ", payload " (i64->str n)))))
                  (false (gpb-medium-arms n h ws r))))))))))

  (declare gpb-b5 (-> (List GpbP) (List GpbPL) (List GpbF) Str))
  (def gpb-b5
    (lam (ps pls fs)
      (case ps
        (nil "")
        ((cons p r)
          (case pls
            (nil "")
            ((cons q s)
              (case p
                ((gpb-p n h hh pay ceil hdr tot)
                  (case q
                    ((gpb-pl qn qh med len ws)
                      (cond ((not med) (str-cat (gpb-at n h) "medium-pair? answers no"))
                            ((not (=i hh h)) (gpb-c3 (gpb-at n h) "H " (i64->str hh)))
                            ((not (=i pay n)) (gpb-c3 (gpb-at n h) "payload " (str-cat (i64->str pay) " B")))
                            (else
                              (let (e (gpb-medium-arms n h ws fs))
                                (case (=i (str-len e) 0) (true (gpb-b5 r s fs)) (false e)))))))))))))))

  ; the slot width at a pair, h x (link id + key + check); "" or the arm missing
  (def gpb-missing (-> (List GpbW) Str)
    (lam (ws)
      (cond ((<i (gpb-wof "pf-link-id" ws) 0) "pf-link-id")
            ((<i (gpb-wof "pf-key" ws) 0) "pf-key")
            ((<i (gpb-wof "pf-check" ws) 0) "pf-check")
            ((<i (gpb-wof "pf-payload" ws) 0) "pf-payload")
            ((<i (gpb-wof "pf-tag" ws) 0) "pf-tag") ((<i (gpb-wof "pf-pair" ws) 0) "pf-pair")
            (else ""))))

  (def gpb-header (-> I64 (List GpbW) I64)
    (lam (h ws) (* h (+ (gpb-wof "pf-link-id" ws) (+ (gpb-wof "pf-key" ws) (gpb-wof "pf-check" ws))))))

  (def gpb-sum (-> I64 (List GpbW) I64)
    (lam (h ws) (+ (gpb-wof "pf-pair" ws) (+ (gpb-header h ws) (+ (gpb-wof "pf-payload" ws) (gpb-wof "pf-tag" ws))))))

  ; B6: length = the sum of the witness's widths
  (declare gpb-b6 (-> (List GpbPL) Str))
  (def gpb-b6
    (lam (pls)
      (case pls
        (nil "")
        ((cons q r)
          (case q
            ((gpb-pl n h med len ws)
              (let (m (gpb-missing ws))
                (cond ((<i 0 (str-len m)) (gpb-c3 (gpb-at n h) "no width for " m))
                      ((not (=i len (gpb-sum h ws))) (gpb-c3 (gpb-at n h) "length " (gpb-c3 (i64->str len) ", the widths sum to " (i64->str (gpb-sum h ws)))))
                      (else (gpb-b6 r))))))))))

  ; B7: length at most a stated ceiling
  (declare gpb-b7 (-> (List GpbP) (List GpbPL) Str))
  (def gpb-b7
    (lam (ps pls)
      (case ps
        (nil "")
        ((cons p r)
          (case pls
            (nil "")
            ((cons q s)
              (case p
                ((gpb-p n h hh pay ceil hdr tot)
                  (case q
                    ((gpb-pl qn qh med len ws)
                      (case (and (<=i 0 ceil) (<i ceil len))
                        (true (gpb-c3 (gpb-at n h) "length " (gpb-c3 (i64->str len) " over the ceiling " (i64->str ceil))))
                        (false (gpb-b7 r s)))))))))))))

  ; B8: header = h x (link id + key + check), total = length
  (declare gpb-b8 (-> (List GpbP) (List GpbPL) Str))
  (def gpb-b8
    (lam (ps pls)
      (case ps
        (nil "")
        ((cons p r)
          (case pls
            (nil "")
            ((cons q s)
              (case p
                ((gpb-p n h hh pay ceil hdr tot)
                  (case q
                    ((gpb-pl qn qh med len ws)
                      (let (m (gpb-missing ws))
                        (cond ((<i 0 (str-len m)) (gpb-c3 (gpb-at n h) "no width for " m))
                              ((not (=i hdr (gpb-header h ws))) (gpb-c3 (gpb-at n h) "header " (gpb-c3 (i64->str hdr) " B, the slots take " (i64->str (gpb-header h ws)))))
                              ((not (=i tot len)) (gpb-c3 (gpb-at n h) "total " (gpb-c3 (i64->str tot) " B, length " (i64->str len))))
                              (else (gpb-b8 r s))))))))))))))

  (declare gpb-skips (-> I64 Str (List GpbR)))
  (def gpb-skips
    (lam (k why) (case (=i k 0) (true (the (List GpbR) nil)) (false (cons (r-skip why) (gpb-skips (- k 1) why))))))

  (def gpb-ran-ok? (-> GjRunR Bool)
    (lam (r) (case r ((gj-ran x o e) (str-eq (obs-show x) "exit 0")) (_ false))))

  (def gpb-err-of (-> GjRunR Str)
    (lam (r) (case r ((gj-ran x o e) (gj-obs-text e)) (_ ""))))

  (def gpb-out-of (-> GjRunR Str)
    (lam (r) (case r ((gj-ran x o e) (gj-obs-text o)) (_ ""))))

  (def gpb-show (-> GjRunR Str)
    (lam (r) (case r ((gj-ran x o e) (str-cat "ran " (obs-show x))) (_ (gj-run-show r)))))

  ; B4 to B8 over a witness run: the report, or why not
  (def gpb-b4-on (=> Str Str (List Str) (List GpbF) (List GpbP) (List GpbR))
    (lam (elf pairs arms fs ps)
      (let (r (gpb-exec elf pairs))
        (let (rep (gpb-rep-go (gj-drop-empty (str-split "\n" (gpb-out-of r)))))
          (cond ((not (gpb-ran-ok? r))
                  (cons (r-fail (gpb-c3 "the witness " (gpb-show r) (str-cat ": " (gpb-err-of r)))) (gpb-skips 4 "B4's report is red")))
                ((<i 0 (str-len (gpb-err-of r)))
                  (cons (r-fail (str-cat "the witness wrote stderr: " (gpb-err-of r))) (gpb-skips 4 "B4's report is red")))
                (else
                  (case rep
                    ((gpb-rep-bad w) (cons (r-fail w) (gpb-skips 4 "B4's report is red")))
                    ((gpb-rep pls)
                      (let (m (gpb-pairs-match ps pls))
                        (let (a (gpb-arms-each arms pls))
                          (cond ((<i 0 (str-len m)) (cons (r-fail m) (gpb-skips 4 "B4's report is red")))
                                ((<i 0 (str-len a)) (cons (r-fail a) (gpb-skips 4 "B4's report is red")))
                                (else
                                  (cons (gpb-r (gpb-b4w pls fs))
                                  (cons (gpb-r (gpb-b5 ps pls fs))
                                  (cons (gpb-r (gpb-b6 pls))
                                  (cons (gpb-r (gpb-b7 ps pls))
                                  (cons (gpb-r (gpb-b8 ps pls)) (the (List GpbR) nil))))))))))))))))))

  (def gpb-path (-> Str Str Str Str) (lam (dir label ext) (gpb-c3 dir "/" (str-cat label ext))))

  ; the witness ELF for a set: the base's when the blob is byte-equal, else compiled
  (data GpbElf () (gpb-elf-ok (path Str)) (gpb-elf-bad (why Str)))

  (def gpb-witness (=> Str Str Str Str Bytes Bytes Str GpbElf)
    (lam (cc scratch label dir blob bblob belf)
      (case (and (<i 0 (blen bblob)) (str-eq (bytes->str blob) (bytes->str bblob)))
        (true (gpb-elf-ok belf))
        (false
          (let (elf (gpb-path scratch label ".elf"))
            (let (c (gpb-compile cc (gpb-path dir "witness" ".blob") elf))
              (case (gpb-ran-ok? c)
                (false (gpb-elf-bad (gpb-c3 "the witness did not compile: " (gpb-show c) (str-cat ", " (gpb-err-of c)))))
                (true
                  (case (<i 0 (blen (gpb-read elf)))
                    (true (gpb-elf-ok elf))
                    (false (gpb-elf-bad "the witness compiled to an empty ELF")))))))))))

  (def gpb-b1 (-> GpbFs GpbPs GpbArms Str)
    (lam (fs ps arms)
      (case fs
        ((gpb-fs-bad w) (str-cat "the field table: " w))
        ((gpb-fs-ok frs)
          (case ps
            ((gpb-ps-bad w) (str-cat "the profile table: " w))
            ((gpb-ps-ok prs)
              (case arms
                ((gpb-arms-bad w) w)
                ((gpb-arms as)
                  (cond ((=i (length GpbF frs) 0) "the field table has no row")
                        ((=i (length GpbP prs) 0) "the profile table has no row with a pair")
                        ((=i (length Str as) 0) "(data ParcelField ...) has no arm")
                        (else ""))))))))))

  ; every row of one set, B1 to B8 in order
  (def gpb-judge-set (=> Str Str Str Str Bytes Str (List GpbR))
    (lam (cc scratch label dir bblob belf)
      (let (lines (gpb-lines (gpb-read (gpb-path dir "budget" ".md"))))
        (let (ft (gpb-table gpb-fhdr gpb-fsep lines))
          (let (pt (gpb-table gpb-phdr gpb-psep lines))
            (let (fs (case ft ((gpb-t rs) (gpb-frows rs)) ((gpb-t-bad w) (gpb-fs-bad w))))
              (let (ps (case pt ((gpb-t rs) (gpb-prows rs)) ((gpb-t-bad w) (gpb-ps-bad w))))
                (let (arms (gpb-source-arms (gpb-read (gpb-path dir "source" ".chiral"))))
                  (let (b1 (gpb-b1 fs ps arms))
                    (case (<i 0 (str-len b1))
                      (true (cons (r-fail b1) (gpb-skips 7 "B1 is red")))
                      (false
                        (case fs
                          ((gpb-fs-bad w) (cons (r-fail w) (gpb-skips 7 "B1 is red")))
                          ((gpb-fs-ok frs)
                            (case ps
                              ((gpb-ps-bad w) (cons (r-fail w) (gpb-skips 7 "B1 is red")))
                              ((gpb-ps-ok prs)
                                (case arms
                                  ((gpb-arms-bad w) (cons (r-fail w) (gpb-skips 7 "B1 is red")))
                                  ((gpb-arms as)
                                    (let (pairs (gpb-path scratch label ".pairs"))
                                      (let (wr (gj-write-path pairs (gpb-pairs-text prs)))
                                        (let (blob (gpb-read (gpb-path dir "witness" ".blob")))
                                          (let (elf (gpb-witness cc scratch label dir blob bblob belf))
                                            (cons r-ok
                                            (cons (gpb-r (gpb-b2 as frs))
                                            (cons (gpb-r (gpb-b3 as frs))
                                              (case (=i wr 0)
                                                (false (cons (r-fail (str-cat "the pairs file was not written: " (i64->str wr))) (gpb-skips 4 "B4's report is red")))
                                                (true
                                                  (case elf
                                                    ((gpb-elf-ok path) (gpb-b4-on path pairs as frs prs))
                                                    ((gpb-elf-bad w) (cons (r-fail w) (gpb-skips 4 "B4's report is red"))))))))))))))))))))))))))))))

  ; ---- printing, the mutants, the tally -----------------------------------------

  (def gpb-title (-> I64 Str)
    (lam (k)
      (cond ((=i k 1) "B1 both tables found once with their separators, a field row and a pair row, every row under the grammar, (data ParcelField ...) found once with an arm")
            ((=i k 2) "B2 every source arm named by exactly one field row")
            ((=i k 3) "B3 every arm a field row names is a source arm")
            ((=i k 4) "B4 the witness reports every source arm at every pair, each fixed-set width inside its row")
            ((=i k 5) "B5 each pair row: medium-pair? yes, H = h, payload = n, every medium arm n wide")
            ((=i k 6) "B6 length = pair + h x (link id + key + check) + payload + tag, at every pair")
            ((=i k 7) "B7 length at most the ceiling a row states")
            (else "B8 header = h x (link id + key + check), total = length"))))

  (declare gpb-print (=> GjCount I64 (List GpbR) GjCount))
  (def gpb-print
    (lam (c k rs)
      (case rs
        (nil c)
        ((cons r q)
          (gpb-print
            (case r
              (r-ok (gj-ok c (gpb-title k)))
              ((r-fail w) (gj-fail c (gpb-title k) w))
              ((r-skip w) (gj-fail c (gpb-title k) (str-cat "skipped: " w))))
            (+ k 1) q)))))

  ; the rows printing FAIL, `B<k> ` each; a skip is neither
  (declare gpb-reds (-> I64 (List GpbR) Str))
  (def gpb-reds
    (lam (k rs)
      (case rs
        (nil "")
        ((cons r q)
          (case r
            ((r-fail w) (gpb-c3 "B" (i64->str k) (str-cat " " (gpb-reds (+ k 1) q))))
            (_ (gpb-reds (+ k 1) q)))))))

  (declare gpb-why-each (=> I64 (List GpbR) Unit))
  (def gpb-why-each
    (lam (k rs)
      (case rs
        (nil unit)
        ((cons r q)
          (do (case r
                ((r-fail w) (put (gpb-c3 "        B" (i64->str k) (gpb-c3 ": " w "\n"))))
                (_ unit))
              (gpb-why-each (+ k 1) q))))))

  ; SPEC §4's red sets, measured 2026-11-19
  (def gpb-pinned (-> Str Str)
    (lam (label)
      (cond ((str-eq label "MS1") "B4 B8 ")
            ((str-eq label "MS2") "B4 B8 ")
            ((str-eq label "MS3") "B4 B8 ")
            ((str-eq label "MS4") "B4 B8 ")
            ((str-eq label "MS5") "B2 ")
            ((str-eq label "MS6") "B2 B4 ")
            ((str-eq label "MS7") "B6 B8 ")
            ((str-eq label "MS8") "B5 B8 ")
            ((str-eq label "MS9") "B1 ")
            ((str-eq label "MT1") "B2 ")
            ((str-eq label "MT2") "B4 ")
            ((str-eq label "MT3") "B7 ")
            ((str-eq label "MT4") "B8 ")
            ((str-eq label "MT5") "B1 ")
            ((str-eq label "MT6") "B3 ")
            ((str-eq label "MT7") "B5 ")
            ((str-eq label "MT8") "B5 ")
            (else "?"))))

  (def gpb-what (-> Str Str)
    (lam (label)
      (cond ((str-eq label "MS1") "pf-key answers 33")
            ((str-eq label "MS2") "pf-check answers 12")
            ((str-eq label "MS3") "pf-tag answers 8")
            ((str-eq label "MS4") "pf-link-id answers 3")
            ((str-eq label "MS5") "an arm pf-extra of width 4, outside parcel-length, the MS5 witness")
            ((str-eq label "MS6") "the same arm, the committed witness")
            ((str-eq label "MS7") "pf-key 16 and parcel-length the pair plus the literal 42 h + n + 16")
            ((str-eq label "MS8") "pf-payload answers n + 1")
            ((str-eq label "MS9") "the source copy's form renamed ParcelFields")
            ((str-eq label "MT1") "the pf-tag row dropped")
            ((str-eq label "MT2") "the key row narrowed to 16 B")
            ((str-eq label "MT3") "radio's ceiling 390 B")
            ((str-eq label "MT4") "the pool row's header 304 B")
            ((str-eq label "MT5") "the field table's header renamed")
            ((str-eq label "MT6") "a row naming pf-gone")
            ((str-eq label "MT7") "the tether row at (1000 8), payload 1000 B, total 1356 B")
            ((str-eq label "MT8") "the tether row's H written 9")
            (else "an unknown mutant"))))

  (def gpb-mut-names Str "MS1 MS2 MS3 MS4 MS5 MS6 MS7 MS8 MS9 MT1 MT2 MT3 MT4 MT5 MT6 MT7 MT8 ")

  (declare gpb-labels (-> (List Str) Str))
  (def gpb-labels
    (lam (ms) (case ms (nil "") ((cons m r) (str-cat (gpb-nth 0 (gpb-words m)) (str-cat " " (gpb-labels r)))))))

  (def gpb-same (=> Str Str Str Bool)
    (lam (a b f)
      (str-eq (bytes->str (gpb-read (str-cat a f))) (bytes->str (gpb-read (str-cat b f))))))

  (def gpb-mut (=> GjCount Str Str Str Bytes Str Str GjCount)
    (lam (c cc scratch base bblob belf line)
      (let (w (gpb-words line))
        (let (label (gpb-nth 0 w))
          (let (dir (gpb-nth 1 w))
            (let (lab (gpb-c3 label " " (gpb-what label)))
              (case (and (gpb-same base dir "/witness.blob") (and (gpb-same base dir "/source.chiral") (gpb-same base dir "/budget.md")))
                (true (gj-fail c lab "unapplied: its three files equal the base set's"))
                (false
                  (let (rs (gpb-judge-set cc scratch label dir bblob belf))
                    (let (reds (gpb-reds 1 rs))
                      (case (str-eq reds (gpb-pinned label))
                        (true (gj-ok c (gpb-c3 lab ": RUN, red set [" (str-cat reds "]"))))
                        (false
                          (let (c2 (gj-fail c lab (gpb-c3 "red set [" reds (gpb-c3 "], pinned [" (gpb-pinned label) "]"))))
                            (do (gpb-why-each 1 rs) c2))))))))))))))

  (declare gpb-muts (=> GjCount Str Str Str Bytes Str (List Str) GjCount))
  (def gpb-muts
    (lam (c cc scratch base bblob belf ms)
      (case ms
        (nil c)
        ((cons m r) (gpb-muts (gpb-mut c cc scratch base bblob belf m) cc scratch base bblob belf r)))))

  (def gate-parcel-budget-main (=> I64 I64)
    (lam (n)
      (let (ls (gj-stdin-lines unit))
        (let (cc (gpb-get "cc" ls))
          (let (scratch (gpb-get "scratch" ls))
            (let (base (gpb-get "set base" ls))
              (let (rs (gpb-judge-set cc scratch "base" base (str->bytes "") ""))
                (let (c1 (gpb-print gj-zero 1 rs))
                  (let (c2 (case (str-eq (gpb-get "mode" ls) "full")
                             (true
                               (let (ms (gpb-all "mut" ls))
                                 (let (cx (case (str-eq (gpb-labels ms) gpb-mut-names)
                                            (true (gj-ok c1 "MX the seventeen mutant labels, MS1 to MS9 and MT1 to MT8, handed in once each, in order"))
                                            (false (gj-fail c1 "MX the seventeen mutant labels, MS1 to MS9 and MT1 to MT8, handed in once each, in order" (str-cat "handed: " (gpb-labels ms))))))
                                   (gpb-muts cx cc scratch base (gpb-read (gpb-path base "witness" ".blob")) (gpb-path scratch "base" ".elf") ms))))
                             (false c1)))
                    (gj-tally "parcel-budget" c2))))))))))
  ```
- **Size:** L, one new file of 984 lines; one commit.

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
  set's files so the judge reads that mutant red as unapplied: `mutant_m`
  over a scratch `lib/` (MS1 to MS8), `mutant_s` on the source copy alone
  (MS9), `mutant_b` on the bank copy (MT1 to MT8). The judge is built with
  `judge_build` and run last under `ulimit -s unlimited`. No `timeout` and no
  stderr file (`records/author-calls.md:546`, `:547`). This text, measured in
  §2:

  ```
  #!/usr/bin/env bash
  # parcel-budget.sh -- the parcel budget check: every parcel field held to its
  # line in the wire budget (E355), suite phase 153.
  #
  # The front end of a native gate: it builds and judges nothing itself. Every
  # verdict is a row of prog/gate-parcel-budget.chiral, built with the promoted
  # binary through tools/test/judge.sh's `judge_build` and run as this file's
  # last command, its inputs handed on stdin as lines. The rows and the mutants
  # are listed in the judge's header and in
  # docs/elements/specs/E355-parcel-budget-check-every-parcel-SPEC.md §4. What is
  # here:
  #
  #   - one set directory per set: witness.blob (a witness of
  #     tools/test/samples/e355/ resolved over a lib/), source.chiral (a copy of
  #     lib/protocol/shrednet/parcel.chiral), budget.md (a copy of
  #     docs/banks/wire.md);
  #   - the base set, over lib/;
  #   - MS1 to MS8, each over a scratch lib/ whose parcel.chiral carries the
  #     SPEC §4 edits; MS9, the base blob with an edited source copy; MT1 to
  #     MT8, the base blob and source with an edited bank copy. A refused edit
  #     hands in the base files, which the judge reads red as unapplied.
  #
  # Each edit is refused unless its needle occurs exactly once and the file
  # changed (tools/test/route.sh's `edit`); `drop` deletes the one line holding
  # its needle under the same refusals. No `timeout` and no stderr file: every
  # deadline is the judge's, through gj-run (records/author-calls.md:546, :547).
  set -uo pipefail

  HERE="$(cd "$(dirname "$0")" && pwd)"
  REPO="$(cd "$HERE/../.." && pwd)"

  CC="${CHIRALITY_COMPILE:-}"
  [ -n "$CC" ] || CC="$REPO/bin/chirality-bin"
  [ -x "$CC" ] || { echo "no compiler found (bin/chirality-bin)"; exit 2; }
  JB_REPO="$REPO"
  # shellcheck disable=SC1091
  . "$HERE/judge.sh"

  S="$(mktemp -d)"
  trap 'rm -rf "$S"' EXIT
  JUDGE="$REPO/prog/gate-parcel-budget.chiral"
  FX="$HERE/samples/e355"
  MOD=protocol/shrednet/parcel.chiral
  BANK="$REPO/docs/banks/wire.md"

  say() { echo "  build $1"; }

  # edit FILE NEEDLE REPLACEMENT -> 0 when the needle matched once and FILE changed
  edit() {
    local f="$1" n="$2" r="$3" k
    k="$(grep -cF -- "$n" "$f")"
    [ "$k" = 1 ] || { say "refused: needle matched $k time(s) in $f: $n"; return 1; }
    cp "$f" "$f.orig"
    NEEDLE="$n" REPL="$r" awk '{ i = index($0, ENVIRON["NEEDLE"]); if (i) $0 = substr($0, 1, i-1) ENVIRON["REPL"] substr($0, i + length(ENVIRON["NEEDLE"])); print }' "$f.orig" >"$f"
    if cmp -s "$f" "$f.orig"; then say "refused: the edit changed nothing in $f"; return 1; fi
    rm -f "$f.orig"
  }

  # drop FILE NEEDLE -> 0 when the needle matched once and its line is gone
  drop() {
    local f="$1" n="$2" k
    k="$(grep -cF -- "$n" "$f")"
    [ "$k" = 1 ] || { say "refused: needle matched $k time(s) in $f: $n"; return 1; }
    cp "$f" "$f.orig"
    NEEDLE="$n" awk 'index($0, ENVIRON["NEEDLE"]) == 0' "$f.orig" >"$f"
    if cmp -s "$f" "$f.orig"; then say "refused: the drop changed nothing in $f"; return 1; fi
    rm -f "$f.orig"
  }

  # set_of LIB DIR WITNESS SRC BANK -> WITNESS resolved over LIB into
  # DIR/witness.blob, SRC and BANK copied beside it
  set_of() {
    local lib="$1" dir="$2" w="$3" src="$4" bank="$5"
    mkdir -p "$dir"
    ( cd "$REPO" && chirality_blob_file "$lib:$REPO/prog" "$FX/$w" ) >"$dir/witness.blob" 2>/dev/null \
      || { : >"$dir/witness.blob"; say "$(basename "$dir"): witness $w did not resolve"; }
    cp "$src" "$dir/source.chiral"
    cp "$bank" "$dir/budget.md"
  }

  # a set's files from the base set, for the mutants that resolve nothing
  base_copy() {
    mkdir -p "$1"
    cp "$S/base/witness.blob" "$S/base/source.chiral" "$S/base/budget.md" "$1/"
  }

  LINES="$S/lines"
  mkdir -p "$S/elf"
  { echo "cc $CC"; echo "scratch $S/elf"; echo "set base $S/base"; } >"$LINES"
  set_of "$REPO/lib" "$S/base" pb-widths.chiral "$REPO/lib/$MOD" "$BANK"

  MUTS=""
  add_mut() { MUTS="${MUTS}mut $1 $S/$1
  "; }

  # mutant_m LABEL WITNESS NEEDLE REPL [NEEDLE REPL ...] -> a set over a scratch
  # lib/ with each edit applied to parcel.chiral in turn, WITNESS resolved over it
  mutant_m() {
    local name="$1" w="$2" L="$S/lib-$1" ok=1
    shift 2
    rm -rf "$L"; cp -a "$REPO/lib" "$L"
    [ -L "$L" ] && { say "$name: the scratch lib/ is a symlink"; return 1; }
    while [ "$#" -ge 2 ]; do
      edit "$L/$MOD" "$1" "$2" || { ok=0; break; }
      shift 2
    done
    if [ "$ok" = 1 ]; then
      set_of "$L" "$S/$name" "$w" "$L/$MOD" "$BANK"
    else
      base_copy "$S/$name"
    fi
    add_mut "$name"
    rm -rf "$L"
  }

  # mutant_s LABEL NEEDLE REPL -> the base set with its source copy edited
  mutant_s() {
    base_copy "$S/$1"
    edit "$S/$1/source.chiral" "$2" "$3" || base_copy "$S/$1"
    add_mut "$1"
  }

  # mutant_b LABEL edit NEEDLE REPL | mutant_b LABEL drop NEEDLE -> the base set
  # with its bank copy edited
  mutant_b() {
    local name="$1" op="$2"
    shift 2
    base_copy "$S/$name"
    "$op" "$S/$name/budget.md" "$@" || base_copy "$S/$name"
    add_mut "$name"
  }

  mutant_m MS1 pb-widths.chiral '(pf-key 32)' '(pf-key 33)'
  mutant_m MS2 pb-widths.chiral '(pf-check 8)' '(pf-check 12)'
  mutant_m MS3 pb-widths.chiral '(pf-tag 16) (pf-pair 4))))' '(pf-tag 8) (pf-pair 4))))'
  mutant_m MS4 pb-widths.chiral '(pf-link-id 2)' '(pf-link-id 3)'
  mutant_m MS5 pb-widths-extra.chiral \
    '(pf-link-id) (pf-key) (pf-check) (pf-payload) (pf-tag) (pf-pair))' '(pf-link-id) (pf-key) (pf-check) (pf-payload) (pf-tag) (pf-pair) (pf-extra))' \
    '(pf-tag 16) (pf-pair 4))))' '(pf-tag 16) (pf-pair 4) (pf-extra 4))))'
  mutant_m MS6 pb-widths.chiral \
    '(pf-link-id) (pf-key) (pf-check) (pf-payload) (pf-tag) (pf-pair))' '(pf-link-id) (pf-key) (pf-check) (pf-payload) (pf-tag) (pf-pair) (pf-extra))' \
    '(pf-tag 16) (pf-pair 4))))' '(pf-tag 16) (pf-pair 4) (pf-extra 4))))'
  mutant_m MS7 pb-widths.chiral '(pf-key 32)' '(pf-key 16)' \
    '(+ (* h parcel-slot-length) (+ (parcel-width n pf-payload) (parcel-width n pf-tag)))' '(+ (* h 42) (+ n 16))'
  mutant_m MS8 pb-widths.chiral '(pf-payload n)' '(pf-payload (+ n 1))'
  mutant_s MS9 '(data ParcelField ((f CryptoForm))' '(data ParcelFields ((f CryptoForm))'
  mutant_b MT1 drop '| the end-to-end tag | `pf-tag` |'
  mutant_b MT2 edit '| 16 to 32 B |' '| 16 B |'
  mutant_b MT3 edit '| 256 B | 500 B |' '| 256 B | 390 B |'
  mutant_b MT4 edit '| 2048 B | none | 336 B | 2404 B |' '| 2048 B | none | 304 B | 2404 B |'
  mutant_b MT5 edit '| field | parcel field | admits | line |' '| field | parcel arm | admits | line |'
  mutant_b MT6 edit '| the end-to-end tag | `pf-tag` |' $'| gone | `pf-gone` | 4 B | none |\n| the end-to-end tag | `pf-tag` |'
  mutant_b MT7 edit '| tether | `(1024 8)` | 8 | 1024 B | none | 336 B | 1380 B |' '| tether | `(1000 8)` | 8 | 1000 B | none | 336 B | 1356 B |'
  mutant_b MT8 edit '| tether | `(1024 8)` | 8 |' '| tether | `(1024 8)` | 9 |'

  # the judge, last
  judge_build "$JUDGE" gate-parcel-budget-main "$S/judge" \
    || { echo "  FAIL  the judge did not build"; echo "  parcel-budget: 0 passed, 1 failed"; exit 1; }
  { cat "$LINES"; printf 'mode full\n%s' "$MUTS"; } | ( ulimit -s unlimited; "$S/judge" )
  ```
- **Size:** M, one new file of 159 lines; one commit.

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
> as the one gate stage live (`docs/decisions/decision-dispatch-cadence.md:56-60`).

## 4. Conformance gate

- **Baseline:** no parcel budget check exists; Phase 153 is absent; the bank
  says the check is designed (`docs/banks/wire.md:268`).
- **Expected:** Phase 153 prints B1 to B8 and MX ok on the base set and each
  mutant's red set as pinned. Every set below is measured: the SPEC audit ran
  Steps 1 to 3's text over the overlay at `7bf1f7ab` (§2), and revisit SN-19 re-ran
  them at `9b71e67c` (§6), 26 passed and 0 failed each time; each red row's observation is the arithmetic in the third
  column. A first run on the built tree that differs returns the difference
  to the session.

  | mutant | edit (needle → replacement) | breaks, and why the set is what it is | red set |
  |---|---|---|---|
  | MS1 | `(pf-key 32)` → `(pf-key 33)` | 33 outside 16 to 32; header 8 × 43 = 344 ≠ 336, total 2412 ≠ 2404; radio 405 ≤ 500 | B4, B8 |
  | MS2 | `(pf-check 8)` → `(pf-check 12)` | 12 not 8 or 16; header 368, total 2436; radio 414 | B4, B8 |
  | MS3 | `(pf-tag 16) (pf-pair 4))))` → `(pf-tag 8) (pf-pair 4))))` | 8 not 16; total 2396 ≠ 2404 | B4, B8 |
  | MS4 | `(pf-link-id 2)` → `(pf-link-id 3)` | 3 outside 1 to 2; header 344 | B4, B8 |
  | MS5 | `(pf-link-id) (pf-key) (pf-check) (pf-payload) (pf-tag) (pf-pair))` → `(pf-link-id) (pf-key) (pf-check) (pf-payload) (pf-tag) (pf-pair) (pf-extra))`; `(pf-tag 16) (pf-pair 4))))` → `(pf-tag 16) (pf-pair 4) (pf-extra 4))))`; witness `pb-widths-extra.chiral` | `pf-extra` has no row; it is reported at every pair, has no set to sit in, and is outside `parcel-length` and B6's sum | B2 |
  | MS6 | MS5's two edits; committed witness | `pf-extra` has no row; the witness is refused `load: non-exhaustive case`, so B5 to B8 skip | B2, B4 |
  | MS7 | `(pf-key 32)` → `(pf-key 16)`; `(+ (* h parcel-slot-length) (+ (parcel-width n pf-payload) (parcel-width n pf-tag)))` → `(+ (* h 42) (+ n 16))` | 16 inside its range; `length` 2404 ≠ 4 + 8 × 26 + 2048 + 16 = 2276; header 208 ≠ 336, total 2404 equal | B6, B8 |
  | MS8 | `(pf-payload n)` → `(pf-payload (+ n 1))` | payload width 2049 ≠ 2048 (B4 skips a `medium` row); `length` 2405 still the sum; total 2405 ≠ 2404; radio 403 | B5, B8 |
  | MS9 | in the source copy only, `(data ParcelField ((f CryptoForm))` → `(data ParcelFields ((f CryptoForm))` | no `ParcelField` form; B2 to B8 skip | B1 |
  | MT1 | drop the line holding ``| the end-to-end tag | `pf-tag` |`` | `pf-tag` has no row; its width has no set | B2 |
  | MT2 | `| 16 to 32 B |` → `| 16 B |` | key 32 not 16 | B4 |
  | MT3 | `| 256 B | 500 B |` → `| 256 B | 390 B |` | radio 402 > 390 | B7 |
  | MT4 | `| 2048 B | none | 336 B | 2404 B |` → `| 2048 B | none | 304 B | 2404 B |` | pool header 304 ≠ 336 | B8 |
  | MT5 | `| field | parcel field | admits | line |` → `| field | parcel arm | admits | line |` | field table not found; B2 to B8 skip | B1 |
  | MT6 | ``| the end-to-end tag | `pf-tag` |`` → a line ``| gone | `pf-gone` | 4 B | none |``, a newline, then the needle | a row names an arm the source lacks | B3 |
  | MT7 | ``| tether | `(1024 8)` | 8 | 1024 B | none | 336 B | 1380 B |`` → ``| tether | `(1000 8)` | 8 | 1000 B | none | 336 B | 1356 B |`` | `medium-pair?` false at `(1000 8)` (measured `medium no length 1356`); H, payload, the payload width, the sum, header and total all agree | B5 |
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
  later row printing `FAIL` rather than `skip` mismatches its set. MX holds
  the mutant list itself: a `mut` line the front end failed to emit reds it
  (measured with five lines handed in, §2).
- **Build state:** no generation and no promotion; `git status --short bin/`
  empty at the commit. The phase reads the tracked bank, so a doc-tier edit
  to Shard 6's two tables or their headers reddens it by design (design
  Shape B costs, `:155-161`).
- **Done when:** `tools/test/run-tests.sh` prints Phase 153 green with B1 to
  B8 and MX ok on the base set and MS1 to MS9 and MT1 to MT8 each at its pinned red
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
  frame; a frame under 402 B is a revisit of `E351`'s radio pair, never of
  this row (design decision 7, §2). How deployed codecs hold a declared width
  to a stated budget (design §2). Both unpinned.
- **For the session, from this run:**
  1. Shard 6's older profile table (`docs/banks/wire.md:249-254`) restated
     the gated header and total figures; since `7bf1f7ab` its pair rows point
     at the parcel budget tables instead (`:251-253`). Closed.
  2. Two prose sentences under the gated tables restated widths no row read,
     `42 B a slot at E354's widths` and `the 16 B tag`. Since `790191e0` they read
     "at the slot widths `parcel-field-width` states" and "the tag"
     (`docs/banks/wire.md:850-851`), naming no figure, so a widening
     (`shrednet/SN36`) reds B8 and leaves no prose standing. Closed.
  3. The bank's grammar paragraph (`docs/banks/wire.md:859-867`) leaves four
     readings of the judge unstated, each met by the tables as printed: a
     header found once, the separator `|---` per column then `|` on the line
     under it, `H` a numeral, `payload` `<k> B`. Stating them there makes the
     paragraph the judge's whole grammar; a doc-tier edit, the bank's.
  4. Phase 153 was claimed twice: here (`2395fd19`) and in
     `docs/elements/specs/E358-audience-views-one-reader-parcels-SPEC.md`
     (committed `b0ea7552`). `E358`'s audit took Phase 154 (`d8416bb5`), and
     that SPEC names 153 since only as this element's. Closed.
  5. Shard 6's Build-state line (`docs/banks/wire.md:268`) reads "designed";
     the implement run restates it as built, Phase 153, and moves the ledger
     row (`docs/elements/ledger.md:608`) to its built rung, naming the
     witness directory `tools/test/samples/e355/` in place of `e<NN>`.
  6. Build order: `E342`, `E341`, `E351`, `E354`, then E355.
- **Follow-on:** implement after `E354` lands; `E358`'s phase number moved
  off 153 at its audit.
- **Related:** [[arcs/parts/shrednet-SN11]], [[arcs/parts/shrednet-SN10]],
  [[arcs/parts/shrednet-SN8]], [[arcs/parts/shrednet-SN41]],
  [[arcs/shrednet-arc]], [[banks/wire]], `E208`, `E341`, `E342`, `E351`,
  `E354`, `crypto-primitives/K77`, `shrednet/SN31`, `shrednet/SN36`,
  [[working-discipline]].

## 6. Revisit SN-19, 2026-11-22: the frame's pair field

⚑ This SPEC read `ParcelField` as five arms and `parcel-length` as
`42 h + n + 16`, so the frames were 2400, 1376 and 398 B, and it pinned MS3 on
`(pf-tag 16))))` and MS5 on
`(pf-link-id) (pf-key) (pf-check) (pf-payload) (pf-tag))`. The author ruled at
`records/author-calls.md:814`, option (b), that a route runs at its narrowest
pair padded inside wider frames, and `SN10`'s revisit gave the frame a 4 B
field naming the parcel's pair: `pf-pair`, the sixth arm of `ParcelField`,
counted once per frame by `parcel-length` (`records/shrednet.md` SN-16; E354
SPEC §7 and its Step 1 at `:178-179`, `:198-215`). The frames are now 2404,
1380 and 402 B, and over that module neither old needle occurs
(`records/shrednet.md` SN-18). Shape B, the three homes, rows B1 to B8, the
grammar, and the seventeen mutants with their red sets are unchanged. What
moved, each in place with its line count held so that `:18` and `:1513-1521`
stand: the status and date; in §2, the re-measure sentence, the subject's arm
count, the witness's widths and lengths, the mutant lengths, the judge's
observations and the bank's line numbers; Step 0's two needles; in Step 1,
`pbw-arms` and `pbw-name`, each gaining `pf-pair`, and the MS5 witness's arm
list; in Step 2, B6's term, the header comment, `gpb-missing`, `gpb-sum`, B6's
title and MS7's label; in Step 3, the MS3, MS5, MS6, MT4 and MT7 needles and
MT7's label; in §4, rows MS1 to MS3, MS5, MS7, MS8, MT3, MT4 and MT7, and the
expected line; in §5, the radio floor, now 402 B.

**The arm and its budget line.** `pf-pair` has a row in the bank's field
table admitting `4 B` (`docs/banks/wire.md:833`). Its line is
the reach model's last row of its §12 table, as the bank row's `line` cell
names it, placed at that file's end so that no line cited into §12 moves. B6 reads
`length = w pf-pair + h × (w pf-link-id + w pf-key + w pf-check) + w pf-payload + w pf-tag`.
The header is still the slots alone, 336, 336 and 126 B. The total is
`parcel-length`, 2404, 1380 and 402 B (`docs/banks/wire.md:845-847`). The
field table made room for its new row by dropping the blank line under Shard
6's heading. Its header now sits at `:831`, and every bank line cited from
outside this SPEC still holds what it held: the mark's digest row at `:841`
(`docs/arcs/parts/shrednet-SN39.md:77`) and the profile rows at `:845-847`
(E354 SPEC `:1005`). No mutant is added. B4 holds the pair row on every base
run, and every row keeps a mutant (§4).

**Measured.** Every run used the promoted `bin/chirality-bin` `7aa1941e` at
`9b71e67c`, over a scratch overlay built from `git archive` of `lib/`,
`prog/`, `bin/` and `tools/`. The overlay held the amended `docs/banks/wire.md`,
`E341`'s kind, `E351`'s Step 1, `E354`'s Step 1 as SN-16 amends it, and
Steps 1 to 3 here as amended. Each run went through `tools/contain/contain.sh`
under a 1024 MB cap.
- The front end ran whole: B1 to B8 and MX ok, all seventeen mutants at their
  pinned sets, `parcel-budget: 26 passed, 0 failed`, peak 61 MB.
- With every pin set to an impossible value, each mutant printed the
  observations in §2's judge row.
- The witness at `(2048 8)`, `(1024 8)`, `(256 3)` and `(1000 8)` printed the
  widths 2, 32, 8, n, 16, 4 and the lengths 2404, 1380, 402, 1356. Under the
  eight module mutants it printed §2's mutant row, with MS6 refused
  `load: non-exhaustive case`. Peak 36 MB.
- The same front end over the module with `E358`'s Step 1 appended below the
  anchor (E358 SPEC `:136-219`): 26 passed, 0 failed, peak 61 MB.
- Step 0's eight module needles each occur once over both texts. The old MS3
  and MS5 needles occur in neither.

**Residue.** The design's ⚑ (`docs/arcs/parts/shrednet-SN11.md` §8) records
the same change. A SPEC-level `pipeline-audit` reads this section before the
build. One stale quote lies outside this trigger and is left alone: §5 item
2 quotes `42 B a slot` and `the 16 B tag` at `docs/banks/wire.md:851-852`,
and the sentence it quoted now reads "at the slot widths `parcel-field-width`
states" and "the tag" (`:850-851`).

## 7. SPEC re-audit of revisit SN-19, 2026-11-22

**PASS** at `b68def1a` after FIX. No author-tier FLAG.

- **Citation truth.** `E354`'s re-audited Step 1 carries the six-arm form at
  `:178-179`, `(pf-tag 16) (pf-pair 4))))` at `:205` and `parcel-length`
  with the pair counted once at `:213-215`; the bank's field row for
  `pf-pair` is `docs/banks/wire.md:833` and the profile rows `:845-847` read
  2404, 1380 and 402 B. The arithmetic of §2's mutant row and §4 checks:
  4 + 8 × 43 + 2048 + 16 = 2412, 4 + 3 × 43 + 256 + 16 = 405, 4 + 3 × 46 +
  256 + 16 = 414, 4 + 8 × 26 + 2048 + 16 = 2276, 4 + 336 + 1000 + 16 = 1356;
  the design's largest in-range radio sum, 4 + 3 × 50 + 256 + 16, is 426 B
  (`docs/arcs/parts/shrednet-SN11.md:476`). FIX: §2's subject row quoted
  `parcel-length` without its pair term. FIX: MS5's row said the committed
  witness names five arms; it names six. FIX: §2's bank row and §5 item 2
  read two prose sentences as restating widths; since `790191e0`
  (2026-11-19) they name `parcel-field-width` and `the tag` with no figure
  (`docs/banks/wire.md:850-851`), so item 2 is closed. FIX, tier: §6 cited
  `.planning/REACH-MODEL.md:860`, the agent tier; it now names the reach
  model's row through the bank row's `line` cell.
- **Code-forces honesty.** No shape re-decided: Shape B, the homes, B1 to
  B8, the grammar and the seventeen red sets stand.
- **Plan sizing.** Unchanged, each step one commit.
- **Gate soundness.** Re-measured whole: a fresh overlay from `git archive`
  of HEAD's `lib/`, `prog/`, `bin/`, `tools/` and `docs/banks/wire.md`, with
  `E341`'s kind, `E351`'s Step 1, `E354`'s Step 1 and Steps 1 to 3 here
  extracted from the SPECs (the MS5 witness by Step 1's two edits), equal to
  SN-19's overlay files but for blank lines; the front end under
  `tools/contain/contain.sh -m 1024` on the promoted `bin/chirality-bin`
  `7aa1941e`: B1 to B8 and MX ok, every mutant at its pinned set,
  `parcel-budget: 26 passed, 0 failed`, peak 59 MB. The eight module needles
  of Step 0 each sit on one line once over `E354`'s Step 1 with `E358`'s
  Step 1 appended, and `E358`'s text spells none (counted by script); every
  bank needle edited, the run reading no mutant unapplied. FIX: Step 0's
  re-grep could not pass on the tracked tree, since `E358`'s SPEC names
  `Phase 153` and `run_phase 153` as this element's and the design and
  `records/shrednet.md` name `gpb-` and `pbw-`; it now greps the names
  under `lib/`, `prog/` and `tools/` and the phase as a claim. FIX: §2's
  phase row, §5 item 4 and the follow-on still waited on `E358`'s move off
  153, made at its audit (`d8416bb5`, 2026-11-19).
- **Residue.** Every `E#` named is minted.
- **Prior art.** The design's rows stand; deployed width-to-budget checks
  stay owed, unpinned (§2). Queries over `records/findings.md` this stage:
  `pair field`, none; `length field`, five rows, of which FD-94's Tor
  proposal 340 inner length (`:3610`) is the frame field `E354` carries and
  none checks a declared width against a written budget.
