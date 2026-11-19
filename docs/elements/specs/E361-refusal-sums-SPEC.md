---
element: E361
slug: refusal-sums
title: **Refusal-sum discovery**
design: arcs/parts/enforcement-N90.md
status: audited
updated: 2026-11-19
---

# E361 SPEC: **Refusal-sum discovery**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/enforcement-N90.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Measured 2026-11-19 at `9995d6ef`, over `git archive HEAD lib prog` (389
tracked `.chiral`, `.port` and `.prog` files), by a native probe: a scratch
`.chiral` in the session scratchpad (`e361/disc.chiral`, uncommitted) that
reads every file with `lib/surface/sexp.chiral`'s `read-all-forms`, applies
D, C and E as the design's text states them (`enforcement-N90.md:128-140`)
to a fixpoint, keys each sum by module and name, and resolves a field type
or a pattern's constructor through the referring module's import closure.
Built by `bin/chirality-bin` over its resolved blob and run once per input
through `tools/contain/contain.sh` under `ulimit -s unlimited`. Nothing under
`lib/`, `prog/` or `tools/` was edited. Rule E is the amended one
(`enforcement-N90.md:132`, `records/enforcement-arc.md:990`, EN-100): the probe
with that one arm filter (scratch, `n90r/discB.chiral`) re-ran at `9995d6ef` and again
at `dfd5cabc` over its 390 tracked files (`prog/gate-send-fd.chiral` added,
679 `data` forms). Both runs find the same 126 keys.

## 1. Deliverable

- **After this runs:** Phase 161 reads every tracked source under `lib/` and
  `prog/`, finds its refusal sums by D, C and E to a fixpoint, keys each
  `sum.<module-key>.<Name>`, and blocks unless each one is profiled or
  carries an `rs-e` (declared) or `rs-x` (excluded) line in
  `tools/test/census/refusal-sums.chiral` with a reason and an owner; a line
  whose sum is gone or no longer found blocks as stale. The three `sum.`
  entries `E210` holds move to that file, which becomes the one declared list.
- **Chosen shape:** Shape A, a discovery step inside `E210`'s library, judge,
  front end and Phase 161, against one declared list
  (`enforcement-N90.md:229-247`, called at `:294-301`). Not re-argued.
- **What lands, by file:**
  - `lib/evidence/gate-census.chiral` (`E210`'s, prefix `gc-`): `gc-discover`,
    the owner lookup by longest module prefix, and the discovered keys joining
    `gc-owe`.
  - `prog/gate-census.chiral` (`E210`'s judge): the `dsrc` and `dfx` input
    lines, rows X15 and L9, mutants MF15 to MF21 and MS9, MS5's new pin.
  - `tools/test/refusal-census.sh` (`E210`'s front end): `dsrc` per tracked
    source, `dfx` per discovery fixture file, the mutant needles.
  - `tools/test/census/refusal-sums.chiral` (new): the vocabulary, the owner
    map, and one `rs-e` or `rs-x` line per discovered unprofiled key.
  - `tools/test/census/refusal-sums-fx.chiral` (new): the fixture list X15
    reads.
  - `tools/test/samples/e361/lib/fx/` (new): four fixture sources.
  - `tools/test/census/refusal-kernel.chiral` (`E210`'s): its three `sum.`
    `rk-eo` lines leave.
  - `records/enforcement-arc.md`: one row, the first reading's classification.
  - `docs/definitions/status-ledger.md`: `E210`'s key extended.
- **Non-goals:**
  - A profile for any discovered sum. Each lands as an `rs-e` line under its
    owner; the profile is that row's work.
  - Widening `E201`'s vocabulary or moving `EV12`'s pins
    (`enforcement-N90.md:333-335`).
  - A printer cue as a rule (`:326-328`).
  - Refusals carried as bare `Str` (`:319-321`, `errors-as-values/EV12`,
    `EV17`).

## 2. What the code forces

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| the counts (`enforcement-N90.md:149-167`, re-measured at `:203`) | 114 sums outside the five by name, at least 121 by module and name, from a Python scratch reader | the native probe finds **126 keys**: D 108, C 9, E 7, profiled 2 (`typing.diag.Reason`, `typing.diag.Judg`). **121 sit outside the five** `E210` names. 118 distinct names (113 outside the five); seven names split across modules (`PR` 3, `BR`, `FR`, `LoadR`, `SR`, `SpawnRes`, `SpawnErr` 2 each). `lib/` holds 109 (104 outside), the compiler closure 52 (48 outside). 677 `data` forms at `9995d6ef` and 679 at `dfd5cabc`, 0 sources refused, 2 passes (the second confirms no change), 118 MB peak | **constrains**: the pins in §4 are the native figures. Recall holds: with `Judg` unprofiled the probe finds the same 126, `TckR` by D, `Judg` and `SkReason` by C, `TotalR` by E (`tot-holdout`, whose one match is `(fl-err …)`) |
| rule E's finds (`:132`, `:176-177`) | E, as amended by EN-100, finds `AsmR`, `DiffR`, `FldR`, `PortR`, `TblR`, `Verdict`, `TotalR`, and not `Surf` | the native E finds `DiffR` (`df-differ`), `FldR` (`fld-no`), `PortR` (`port-out`), `typing.totality.Verdict` (`not-total`), `TotalR`, `AsmR` (`asm-dup`) and `TblR` (`tbl-dup`, whose one match builds `asm-dup`, `lib/lowering/mach/asm-reloc.chiral:174`). Five `asm-dup` arms print or trace, each headed by `do` or a call and by no constructor: `prog/e266-tail-listing.prog:85`, `prog/e266-tail-stack.prog:238` and `:250`, `prog/e273-i64str-subject.chiral:54`, `prog/zero-subject.chiral:101`. The one constructor-headed match builds `elf-err` (`lib/lowering/compile-emit.chiral:477`). `Surf` is not found. Every find agrees with the design's list, name for name | **agrees**. The rule was first read as "every `case` arm in the tree", under which the five printing arms hid `AsmR` and `TblR` fell with it (124 keys). The revisit EN-100 settled the reading at the design (`:132`, ⚑ `:203`); an arm headed by no constructor counts neither way. Step 1 builds that filter and MF21 pins it |
| the false positives (`:178-200`) | each goes out as an `rs-x` line, or the rules tighten | known false finds at HEAD: `typing.diag.Decl`, `Subject`, `Relay` (C, `Reason`'s evidence vocabulary), `protocol.http.StreamMode` (C, seen only inside the one-arm `ChatStream`), `runtime.poll.Cond` (D, `c-err` a readiness flag). Tightening C against the first mechanism drops `Judg`, which reaches a failing arm the same way (`r-judged`), and against the second drops `SkReason`, seen only inside `SkRec` (`lib/lowering/skip-diag.chiral:16`) | **decided: exclusions, rules unchanged.** Each candidate tightening loses one of the four recall sums. Each false find is one `rs-x` line with its reason and owner, the convenient handling `decision-census-gates.md:26-30` asks for |
| name resolution (`:162-167`) | the scratch reader pooled a name's forms | `module/loader.chiral:751` and `:773` refuse a redeclared `data` name inside one closure (the probe's own first build failed on `data redeclared: St`) | **constrains**: a field type or pattern constructor named in module M resolves to the form M defines, else to the one form in M's import closure. A name with two candidates in a closure, or none, contributes nothing; builtins and type variables resolve to none |
| `E210`'s `GcProfile` (`E210-gate-census-SPEC.md:216-224`) | profiled sums come from the profile records | `vocab` is already a field name, the module holding the profile's sums | **constrains**: the failing vocabulary is `rs-vocab`, data in `refusal-sums.chiral`; the profiled keys are `sum.<vocab>.<sum>` and `sum.<vocab>.<inner>` of each profile in the run |
| `E210`'s `gc-owe` and `gj-residue` (`:288-296`, `:103`) | discovered unprofiled keys join the owed list, `rs-x` keys included | `gj-residue` reports an owed key with no entry and an entry whose key is not owed (stale) | **agrees**. A key profiled and listed reads stale, which is right. `rs-e` and `rs-x` both build `GjEntry`; the kind shows only in the view |
| `E210`'s residue owners (`:104`, re-audit `97eff16b`) | the three moved entries keep their `rk-owners` lines | the three are `(rk-eo <key> <why> <owner>)` lines; `rk-owners` maps arms only | **constrains**: the three `rk-eo` lines leave `refusal-kernel.chiral`; `rk-owners` loses nothing. The module-prefix map holds `lowering.skip-diag` (`lowering-and-emit/LE70`), `lowering.tal.check` (`errors-as-values/EV7`) and `typing.totality-check` (`checker-core/CK21`), and an entry's owner is its longest matching prefix, since a bare `lowering` cannot own both |
| `E210`'s `src` lines (`:323-325`, `:462`, `:489`) | `src` stays on the profile's modules (`enforcement-N90.md:398-400`) | `E210`'s L2, MS3 and MS5 need `src` over every `lib/` module | **constrains**: this element does not narrow `src`. `dsrc` covers every tracked source under `lib/` and `prog/`; the judge reads a path both lines name once |
| the source set | "every source under `lib/` and `prog/`" | the working tree holds untracked files from other lanes (`prog/demo/passman-min`, `prog/gate-peel-index.chiral`, `prog/gate-send-fd.chiral` at this run) | **constrains**: the front end hands `git ls-files lib prog` narrowed to the three extensions, as `tools/test/shape-census.sh:52` does. An uncommitted file in another lane's hands never reddens this phase; a sum is seen when its file is tracked |
| module keys across roots | `E210`'s key form (`:112`, `:226-227`) | at `9995d6ef` no key is held by both `lib/` and `prog/`, and no path holds two extensions of one key. The longest discovered key is `sum.prapanca.core.types.CombinerOutcome`, 39 bytes; every key fits `[A-Za-z0-9._-]` | **constrains**: two `data` forms yielding one key (a root collision) is a finding, and a key outside the alphabet or over 64 bytes is a finding and is not printed raw |
| `E210`'s mutant routes (`:477-499`) | MS9 runs over a scratch `lib/` | an `mlib` mutant re-walks a scratch copy of `lib/` in the judge's process | **constrains**: under an `mlib` mutant every `dsrc` rooted at `lib` reads from the mutant's root. MS5 (an unclosed form in `qtt.chiral`) then refuses one discovery source: the probe skipped `qtt.chiral` (`unclosed ( at 80:21`), read 676 forms and still found 126, so a refused source must be a finding, and MS5's pin becomes L0 and L9. MS9 measured: one more key, `sum.typing.qtt.Zz`, by D |
| memory | none named | the probe peaks at 123 MB for one discovery. Phase 161 runs 11 (the base, M1, MS1 to MS9) in one process, and the arena never frees (`records/author-calls.md:749`) | **constrains**: the step measures Phase 161's contained peak. Over 2048 MB, the `mlib` mutants move into a child judge each, by `E210`'s `mjudge` line |
| the phase (`enforcement-N90.md:314`) | shares Phase 161 | the comparison is against `gc-owe`, `E210`'s owed list, through `gj-residue`; a phase of its own carries Shape B's second list (`:260-268`) | **agrees**: Phase 161, no second phase |
| fixture sources and registration (`E210-gate-census-SPEC.md:105-106`) | X15 runs over planted sums | the live discovery reads every tracked source, so fixture sums on `dsrc` would reach L9 | **constrains**: fixture sources ride their own line, `dfx <root> <path>`, read by X15 alone. They import nothing of the floor; the fixture list imports `evidence/gate-judge` and lives in `tools/test/census/`, outside registration's scan, as `E210`'s does. The library's path stays on an assignment line |

- **Constraints carried into §3:**
  - The native pins: 126 keys, 121 outside the five, D 108, C 9, E 7.
  - Rule E as amended (EN-100): an arm headed by no constructor counts
    neither way; `AsmR` and `TblR` found.
  - Five known exclusions, rules unchanged.
  - Resolution through the referring module's import closure.
  - `rs-vocab` beside `GcProfile`'s `vocab`.
  - Owners by longest module prefix; the three moved `rk-eo` lines leave.
  - `src` untouched; `dsrc` over `git ls-files lib prog`; `dfx` for X15.
  - A refused source, a root collision and an out-of-alphabet key are
    findings; MS5's pin is L0 and L9.
  - Phase 161's peak measured, the child route past 2048 MB.
- **Refusals:** none. `status: draft`.

### Prior art

- **The method.** rustc's tidy check lists the error codes used in the
  compiler source and checks each against the registry, with exemptions as
  named lists (FD-28, `records/findings.md:417`, the row heading, §6 at `:431`; pinned on
  the mint row and in `E210-gate-census-SPEC.md:143-148`). Discovery against a
  declared list, with an exemption list, is that check. Rust keys on an
  explicit code; this tree has none, so the key is module and name and the
  discovery is by shape and by use.
- **Name-shape discovery.** Go linters that check error types by name (the
  `errname` and `errcheck` family) are the nearest published form of rule D.
  `grep -n -i 'errname\|errcheck\|must_use' records/findings.md` finds
  nothing, so they are unpinned and owed research; no conclusion here rests on
  them. `errcheck`'s reading of an error passed to a call as handled is the
  nearest published form of EN-100's neutral arm, and is owed with them.
  Rust's `std::error::Error`, the nominal mark of Shape D, stays owed as
  the design left it.
- **The gate log.** FD-220 (`docs/banks/attack-position.md:351`, "Shard 3,
  the gate log"); the class table is the design's (`enforcement-N90.md:349-367`)
  and is carried whole in §4.

## 3. Change plan (ordered, commit-sized)

**The closure check at every step**, as `E210`'s (`E210-gate-census-SPEC.md:168-176`):
resolve `prog/compiler.prog`'s blob before and after, check it non-empty,
`cmp` it with the first. No step touches compiler source. A differing blob
stops the step and owes [[working-discipline]]'s recipe to `C4`. Every judge
is built by `judge_build` with the promoted binary (`records/author-calls.md:545-547`).
One lib-touching build in flight at a time.

### Step 0: re-checks, no commit
- **Target:** the tree, after `E210`'s step 4.
- **Change:** none. Record in the step's report:
  - `E210` built: Phase 161 reads 48 passed, `CR-refusal-1` exists.
  - The library's names as built: `GcProfile`, `GcSrc`, `gc-owe`,
    `gc-residue-findings`, `gc-vis`, `gc-tokens`, the `rk-eo` form, the
    `mlib` route, and the judge's input lines. A moved name is carried into
    steps 1 to 3.
  - `(def gc-discover`, `(def rs-` and `(data Rs` occur nowhere in `lib`,
    `prog` or `tools`.
  - The figures of §2 re-taken at HEAD with the probe's method; a moved
    figure is written in the report and carried into step 3's pins.
  - The owner rows still on their rosters: `lowering-and-emit/LE70`
    (`docs/arcs/lowering-and-emit-arc.md:711`), `errors-as-values/EV7`
    (`docs/arcs/errors-as-values-arc.md:203`), `checker-core/CK21` (`docs/arcs/checker-core-arc.md:221`),
    `diagnostics/V11` (`docs/arcs/diagnostics-arc.md:312`).
  - Phase 161's contained peak, the baseline for step 3's bound.
- **Size:** S.

### Step 1: the library
- **Target:** `lib/evidence/gate-census.chiral`.
- **Change:**
  - **Input.** `GcVocab (suffixes exact)`; the profiled keys from the run's
    profiles; `(List GcSrc)` with each source's root.
  - **The forms.** Every `data` form of every source: module key, name,
    whether its parameter list is empty, and each arm's constructor, field
    count and the symbols of each field's type (the last element of the field
    form, so a multiplicity is skipped and `List`, `Maybe` and `Pair` are
    transparent). Every `(import "…")`, `/` written `.`.
  - **Resolution** `gc-resolve`: a name in module M is M's own form, else the
    one form in M's import closure; two or none resolve to nothing.
  - **Occurrences**: each resolved field type, as (target, holder, arm,
    holder's arity). **Case arms**: inside every `def`, each `case` arm whose
    pattern is a list headed by a constructor, resolved, with its body's head
    when the body is one list headed by a symbol, resolved as a constructor,
    else none.
  - **The rules** to a fixpoint, seeded by D and the profiled keys alone:
    - D: an arm whose name ends in a vocabulary suffix or equals an exact
      head.
    - failing arm: a vocabulary arm, any arm of a profiled or C-found sum, or
      an E-found sum's translated arm.
    - C: a sum with no parameters and two or more arms, every occurrence of
      which in a sum of two or more arms is a failing arm, and which reaches a
      failing arm through one-arm forms.
    - E: a sum with no parameters and two or more arms with a field-carrying
      constructor that has one or more `case` arms in the tree whose body is
      headed by a constructor, each such arm headed by a failing arm's
      constructor; that constructor alone joins the failing set. An arm whose
      body head is none (a print, a trace, a call, a literal) is skipped and
      counts neither way (`enforcement-N90.md:132`, EN-100).
  - **Output** `GcDiscR`: per sum `GcSum (key rule module name evidence)`,
    `evidence` the arm, the occurrence path or the translated constructor, for
    the view; findings for a source `read-all-forms` refuses, two forms on one
    key, and a key outside the alphabet or over 64 bytes (not counted).
  - **The owed list.** `gc-owe` gains every discovered key not profiled, and
    loses `E210`'s declared-sum item (`E210-gate-census-SPEC.md:293`).
  - **Owners.** `gc-owner (-> (List (Pair Str Str)) Str Str)`, the longest
    prefix of the key's module that the map holds, `""` when none. A prefix
    matches whole segments only: it equals the module key or is followed in
    it by `.`, so a `typing.totality` line could not claim
    `typing.totality-check`. A map line
    no entry uses is a finding (stale).
- **Gate:** none; the module builds inside step 2's judge.
- **Size:** M to L, about 220 native lines (the probe is 330 with its I/O).

### Step 2: the fixture half
- **Target:** `prog/gate-census.chiral`; `tools/test/refusal-census.sh`;
  `tools/test/census/refusal-sums-fx.chiral` (new);
  `tools/test/samples/e361/lib/fx/` (new).
- **Change:**
  - **Fixtures**, four files: `d.chiral`, a D sum, a parametric container
    with a vocabulary-free arm, a `Cond`-shaped sum (the planted exclusion);
    `c.chiral`, a C sum seen only inside a record that also rides in a success
    arm, and a sum riding in a non-failing arm (not found); `e.chiral`, an E
    sum with one match that translates its arm into a failing one and one
    that only prints (`(do (trace l) 1)`, as `prog/zero-subject.chiral:101`),
    an input sum refused in some arms only, its other arms each building a
    non-failing constructor (not found), and a sum whose matches build the E
    sum's untranslated arm (not found, the cascade stop);
    `dup.chiral`, a same-name pair of `d.chiral`'s D sum.
  - **The fixture list**: a fixture profile pair, the vocabulary, an owner map
    with a `fx` prefix and an unused prefix, an `rs-e` per found sum but one
    (unlisted), an `rs-x` for the planted exclusion, an `rs-e` for the
    record-free sum C must not find (stale, since an entry seeds nothing), and
    one with no reason.
  - **Input:** `dfx <root> <path>` per fixture file.
  - **X15**, fixture mode: the found keys are exactly the pinned list, the two
    same-name keys apart; each not-found sum is absent; the findings are
    exactly: one unlisted, one stale, one unreasoned, one unused prefix.
  - **Mutants**, each an edit of `evidence/gate-census.chiral` in a scratch
    `lib/` built with `JB_LIB`, red set pinned:
    - MF15 the vocabulary emptied: X15.
    - MF16 one-arm transparency dropped, the C sum missed: X15.
    - MF17 E's every arm weakened to some arm, the input sum found: X15.
    - MF18 keyed by name alone, the pair merged: X15.
    - MF19 entries seed the fixpoint, the stale entry found: X15.
    - MF20 an E-found sum contributes every arm, the cascade sum found: X15.
    - MF21 an arm headed by no constructor counted as a non-failing arm (rule
      E as first read), the E sum with the printing match missed: X15.
      Measured on a two-sum probe fixture: the first-reading probe
      (`e361/disc.chiral`) misses the E sum, the amended one finds it.
  - The status-ledger key gains `X15 MF15 … MF21`.
- **Gate:** Phase 161 reads 56 passed: `E210`'s 48, X15, and the seven MF rows
  each killed on its pin. Registration passes. The closure blob is unchanged.
- **Size:** M. About 30 judge lines, 10 shell lines, four fixture files, 40
  lines of fixture list.

### Step 3: the live half, the move, the first reading's classification
- **Target:** `tools/test/census/refusal-sums.chiral` (new);
  `tools/test/census/refusal-kernel.chiral`; `prog/gate-census.chiral`;
  `tools/test/refusal-census.sh`; `records/enforcement-arc.md`; the owning
  arcs' rosters; `docs/definitions/status-ledger.md`.
- **Change:**
  - **The front end** hands `dsrc <root> <path>` for each path of `git
    ls-files lib prog` ending `.chiral`, `.port` or `.prog`.
  - **`refusal-sums.chiral`**, on `gate-reach.chiral:1-30`'s model, owners
    cited at `file:line` in the header:
    - `rs-vocab`: `-err`, `-bad`, `-fail`, `-refused`, `-error`, `-reject`,
      and `bad!` (`enforcement-N90.md:308`);
    - `rs-owners`, prefix to row, longest wins: the three moved owners on
      their own modules, `typing.diag` under `diagnostics/V11` (the key line
      that tags `Reason`, `Judg` and `Subject`, `E210-gate-census-SPEC.md:79-80`),
      and one prefix per module tree holding a find, each mapped to the row
      that will profile that tree's sums. A tree whose arc has no such row
      gets one opened at this step (`enforcement-N90.md:312`). At HEAD the
      finds sit in 16 trees: `lib/protocol` 31, `lib/lowering` 19,
      `lib/typing` 15, `lib/evidence` 10, `lib/surface` 9, `lib/ports` 9,
      `lib/module` 8, `prog/scriba` 6, `lib/runtime` 5, `prog/shilpa` 4,
      `prog/prapanca` 4, `lib/crypto` 2, and one each in `lib/memory`,
      `prog/gate-route`, `prog/gate-user-refusal`, `prog/optimizer-census`;
    - one line per discovered unprofiled key, 124 at HEAD: `rs-e` for a
      refusal sum, `rs-x` for a false find, each read at its `data` form. The
      three moved keys keep their `E210` keys and reasons. The five known
      false finds are `rs-x`: `Decl`, `Subject`, `Relay` (*"`Reason`'s
      evidence vocabulary, riding only in a profiled sum's arms"*),
      `StreamMode` (*"a parse state seen only inside a one-arm record"*),
      `Cond` (*"a readiness flag; `c-err` names a poll condition"*).
      `lowering.mach.asm-reloc`'s `AsmR` and `TblR`, found since EN-100, are
      `rs-e` under the `lowering` prefix's row, neither moved owner's
      prefix matching them.
  - **The move.** The three `sum.` `rk-eo` lines leave
    `refusal-kernel.chiral` (`E210-gate-census-SPEC.md:449-457`).
  - **L9**, full mode: `gc-discover` over `dsrc` returns no finding, at least
    one source is read, and `gc-residue-findings` holds no `sum.` key. Each
    blocking item prints through the tree view as `E210`'s do, key checked
    against the alphabet before printing, reason through `gc-vis`.
  - **MS9**: `(data Zz () (zz-ok) (zz-err (m Str)))` appended to
    `lib/typing/qtt.chiral` in a scratch `lib/`: L9.
  - **MS5's pin** becomes L0 and L9. MS1 to MS4 and MS6 to MS8 keep their
    pins; each pin is re-measured, and a moved pin is written in the step's
    report with the cause.
  - **The record row**, six fields, element `E361`: the module-keyed count,
    the declared and excluded split, and the precision of the classification
    beside the design's sample (82% unweighted, near 93% weighted after
    EN-100, `enforcement-N90.md:178`, `:203`).
  - The status-ledger key gains `L9 MS9`.
- **Gate:** Phase 161 reads 58 passed, 25 base rows and 33 mutant rows, every
  mutant killed on its pin. Registration passes. The closure blob is
  unchanged. The contained peak is recorded beside step 0's; over 2048 MB the
  `mlib` mutants move into child judges before the step lands.
- **Size:** M. About 15 judge lines, 5 shell lines, a census module of about
  160 lines (124 entries, about 20 owner lines, the vocabulary, the header),
  rows opened in the owning arcs, one record row.

### Step 4: the reading tokens and the element's rows
- **Target:** `lib/evidence/gate-census.chiral` (`gc-tokens`);
  `records/census-readings.md`; the roster row, `docs/elements/ledger.md`,
  `docs/elements/catalog.md`, `docs/definitions/status-ledger.md`.
- **Change:** `gc-tokens` appends `sums=<n> profiled=<n> declared=<n>
  excluded=<n>`. `refusal-census.sh --record` writes `CR-refusal-<n+1>`
  through `E210`'s route. The roster row `enforcement/N90` moves to `built`
  with the date and the figures; the ledger row's state moves on the rung
  reached.
- **Gate:** X13 holds with MF11 killed. The new reading carries the four
  tokens. A plain run leaves `git status` clean.
- **Size:** S.

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]]: build-new, test, promote, generations from the same
> blob until two consecutive agree, a non-empty check before every `cmp`, a stop
> at `C4`. A comment-only edit counts. Here the library and the judge sit outside
> the compiler's closure, so the blob check above stands in for generations
> unless it differs.

## 4. Conformance gate

- **Baseline:** Phase 161 at `E210`'s step 4, 48 passed. It owes a key only
  for the three declared sums; 121 refusal-sum keys outside the five sit
  outside it.
- **Expected:** Phase 161 at 58 passed: X15 and L9 green, MF15 to MF21 and MS9
  each `RUN, killed` on its pin, MS5 killed on L0 and L9, M1 and M0 green.
  The reading carries `sums=126 profiled=2 declared=<d> excluded=<x>` with
  `d + x = 124` at `9995d6ef`'s and `dfd5cabc`'s trees.
- **Named phase:** 161, `tools/test/refusal-census.sh`.
- **Mutant:** MS9 appends an undeclared result sum to a live module and L9
  goes red on `sum.typing.qtt.Zz`, measured found by D. MF15 to MF21 each break
  one clause of the rules and redden X15. Each runs on every suite run, and
  one that matches nothing, fails to build, or leaves every row green fails its
  own row through `gj-mut`.
- **The gate log** (FD-220, `docs/banks/attack-position.md:351`), carried from
  `enforcement-N90.md:349-367`:

| class | CWE | held by |
|---|---|---|
| a forged result line, spelled in a sum or arm name | 117 | a printed key is checked against `[A-Za-z0-9._-]` and 64 bytes first; a key holds no space. Reasons go through `gc-vis` (`E210-gate-census-SPEC.md:305-310`) |
| a forged host stop | 117 | inherited; discovery runs no child |
| one line read as two | 117, 93 | an out-of-alphabet key blocks unprinted; `gc-vis` escapes control bytes |
| a separator inside a field, or a field missing or extra | 1286 | `E213`'s fixed-field trace line; L9 prints one key per item |
| two lines for one key | 1288 | a duplicate key in `refusal-sums.chiral` blocks; two forms on one key block |
| a truncated or interleaved line | 1286 | `E213`'s one writer per trace file |
| a line naming a sum that no longer exists | 20 | the stale finding on `rs-e` and `rs-x` |
| no trace read as no failure | 20 | `E213`'s W4 and W5; L9 fails closed on no source read and on a refused source |
| a flood | 400 | the trace file stands apart from subject output; keys are at most 64 bytes |

- **Done when:** a suite run shows Phase 161 at 58 passed with every mutant
  killed on its pin, `refusal-sums.chiral` holds every discovered unprofiled
  key with a reason and an owner, `refusal-kernel.chiral` holds no `sum.` line,
  and the new `CR-refusal-<n>` carries the `sums=` tokens.

## 5. Residue and links

- **Deliberately unbuilt:**
  - Profiles for the 121 discovered sums: the rows `rs-owners` names, opened at
    step 3 where absent.
  - Recall on unknown sums: 4 of 4 on the known ones proves no more
    (`enforcement-N90.md:322-325`). A refusal sum every match of which only
    prints is unfound under EN-100's neutral arm; that is the same limit.
  - The printer cue (`:326-328`) and `Str`-carried refusals (`:319-321`,
    `errors-as-values/EV12`, `EV17`).
  - Vocabulary drift from `E201`'s: an `E201` revisit may share one function
    (`:333-335`).
  - The reader is shared with the compiler (`E210-gate-census-SPEC.md:602-604`).
  - A sum in an untracked file is unseen until tracked.
  - Owed research, unpinned: the Go `errname` and `errcheck` linters
    (`errcheck`'s passed-to-a-call rule, EN-100's prior art); Rust's
    `std::error::Error`. One `research` run each before any conclusion leans on
    them.
- **Follow-on:** `E210`, minted, SPEC re-audited (`97eff16b`), builds first.
  `E201`, built, untouched.
- **NEEDS-AUTHOR:** none. Every fork follows from the design's calls, the
  rulings it cites and the live code; the exclusions-or-tighten choice is
  decided in §2 by the recall test.
- **Related:** [[arcs/parts/enforcement-N90]]; [[arcs/parts/enforcement-N48]];
  [[decisions/decision-census-gates]]; [[banks/attack-position]] Shard 3, the
  gate log (FD-220); `records/findings.md` FD-28;
  `records/author-calls.md:545-547`;
  `docs/elements/specs/E210-gate-census-SPEC.md`;
  `docs/elements/specs/E213-gate-witness-SPEC.md`.
