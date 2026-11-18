---
element: E269
slug: default-arm
title: **A default arm is judged as the named arms it stands for**
design: arcs/parts/checker-core-CK32.md
status: audited
updated: 2026-11-18
---

# E269 SPEC: **A default arm is judged as the named arms it stands for**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/checker-core-CK32.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

## 1. Deliverable

- **After this runs:** when a `case` writes `_`, the checker walks the declaration's
  constructors outside the covered set, in declaration order and before the default body is
  judged, and runs on each the two field judgments a named arm runs: `ctor-field-types` under
  the reversed type arguments, then an audit of every field at observed usage `q0`. A covered
  constructor with a quantity-1 field refuses the case as
  `(r-usage (subj-default-arm cn) (q1) (q0))`, printed
  `load: default arm leaves a field of <cn> unused`; an ω field at a linear type argument
  refuses it as `jg-linear-field`, printed `load: linear field <name>`. Both PRB-130 fixtures
  are refused under Phase 12's reject group on their own `; want:` lines, and Phase 67 asserts
  the rule with four refusals, a named-arm control, three admits and three run mutants.
- **Chosen shape:** Shape B, the named arm's judgments per covered constructor (design §5,
  "Chosen"), with the rule as design §5 states it and the dispositions of its questions 1 to 6.
- **Non-goals:** a refusal of a default that covers nothing (P8 stays admitted, design §5
  question 5, `checker-core/CK13`'s by a `revisit`); a linearity for a parametric type applied
  to a linear argument and written only as a type (`checker-core/CK35`); any change to the
  default body's own check, to the usage join across arms (`CK18`, `E159`), to the elaborator
  (`lib/surface/surface.chiral:355-375`) or to emission.

## 2. What the code forces

Read at HEAD `e6043318`. `lib/typing/kernel.chiral`, `lib/typing/diag.chiral`,
`lib/typing/qtt.chiral`, `lib/surface/data.chiral`, `prog/gate-test-floor.chiral`,
`tools/test/test-floor.sh`, `tools/test/arity.sh` and `tools/test/samples/punch/` carry no
working-tree edit there (`git status` at session start). `tools/test/run-tests.sh` carries
another session's working-tree edit; its line numbers below are the working tree's.

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| the type arguments, `check-case`, `lib/typing/kernel.chiral:1503-1516` | `targs` threads from `check-case` into `finish-case` (design §3 item 1) | `targs` is bound by the `(v-tcon dname targs)` arm (`:1509`) and is in scope at the call `(finish-case sig c amb decl dflt us st)` (`:1515`); `finish-case`'s declare is `:522` | agrees: `finish-case` gains `(List Value)` after `DataDecl`, at `:522`, `:1515` and `:1518` |
| the walk's site, `finish-case`, `:1517-1526` | the walk runs when a default is written, before the body | the `((some d) (case-with-default sig c amb rty joined us d))` arm (`:1521`) is the one place a default reaches the checker; `covered` is bound by `(cst rty joined covered)` (`:1519`) | agrees: the walk wraps that arm, so `case-with-default` (`:1527-1535`) is not edited |
| the constructors, `DataDecl`, `lib/surface/data.chiral:32-34` | a fold over the declaration's constructors | `(data-decl dname params ctors)`, each `(ctor cname fields)`, each `(field q fname fty)`. The kernel declares no accessor for the constructor list (`decl-params` at `kernel.chiral:1210` reads `ps` alone) | constrains: `finish-case` opens `decl` with `(data-decl dn ps cs)` and hands `cs` to the walk |
| the first judgment, `ctor-field-types`, `:1216-1227` | reused as `proc-branch` calls it at `:1472` | `(ctor-field-types sig (rev-vals targs) fields)` returns `FtR` (`:430`), `ft-ok` holding `(pair (i->qty q) ftyv)` per field; its refusal is `(r-judged (subj-field fname) (jg-linear-field))` at `:1223-1224`, printed `load: linear field val` for `Maybe`'s field (P9, below) | agrees |
| the second judgment, `check-binders`, `:1373-1381` | the audit at observed `q0`, as `check-binders` does against `uzero` | `check-binders` reads observed usage by `nth-qty` (`:1365-1366`), which answers `q0` past the vector's end, so `(check-binders nil 0 0 fts)` audits at `q0`; it builds `(subj-field-binder)` at `:1380` | constrains: `check-binders` keeps its text and the walk carries its own audit, `dflt-audit`, building `(subj-default-arm kn)` (design question 3). The fit is `(qfits (q0) q)`, `qfits` taking the observed quantity first (`lib/typing/qtt.chiral:40-45`) |
| the covered set's test, `name-in`, `lib/surface/data.chiral:64` | none | `case-branches` spells `(name-in cn covered)` (`kernel.chiral:1465`) | constrains: the walk binds `kn` and `cov`, so the needle mutant M3 patches, `(name-in kn cov)`, occurs once |
| the result sum | none | `UR`, `(u-ok (u (List Qty)))` and `(u-err (why Reason))` (`:431`), is what `check-binders` returns; no kernel line spells `((ft-err m) (u-err m))` (`grep -c` 0 at `e6043318`) | agrees: the walk returns `UR`, and M2's needle is new and unique |
| the Subject, `lib/typing/diag.chiral:80-92` | one arm and its rows in seven tables (design §6) | seven exhaustive tables end in `(subj-field-binder)`: `:180`, `:197`, `:359`, `:371`, `:397`, `:428`, `:503`. The payload arms are spelled `(subj-ctor   n)`, so `(subj-default-arm n)` takes a name, as design question 4 resolved | agrees: `(subj-default-arm (n Str))`, `dg-subject-name` answering `n`, `dg-usage-msg` building the sentence from `n` |
| the refusal's text | `(r-usage (subj-default-arm cn) q (q0))` | `dg-msg`'s `r-usage` arm renders `(dg-usage-msg w)` and nothing else (`diag.chiral:336`); the compile path prefixes `load: ` (`lib/lowering/compile-front.chiral:514`); `dg-doc`'s `r-usage` arm adds the subject tag and both quantities (`diag.chiral:621-635`) | agrees: `dg-usage-msg` gains `((subj-default-arm n) (str-cat "default arm leaves a field of " (str-cat n " unused")))`, so R1 reads `load: default arm leaves a field of sp-ok unused` and `dg-doc` reads `... (default-arm)` over `declared 1` and `used 0` |
| Phase 24's Subject census, `tools/test/samples/e182_arity.prog:57-71`, `tools/test/arity.sh:240-264`, `:491-517` | "the subject list in Phase 24's M10 loop, about 2" (design §6) | `ar-nouns` lists all twelve arms (`e182_arity.prog:59-70`), `G3_WANT` holds twelve nouns (`arity.sh:264`), and M10 flips each `dg-arity-noun` arm in turn, its head built by `printf '(%-20s' "$spec"` "PADDED to column 21" (`:494-501`), its count asserted at 11 (`:515-516`). `(subj-default-arm n)` is 20 characters, so the padded head carries no space before the noun | constrains: the fixture gains the arm, `G3_WANT` a thirteenth `arguments,`, M10's list the spec, and M10's head one space after a spec of 20 characters or more; the count reads 12 and the four `TWELVE`/`twelve` comments (`:240`, `:242`, `:253`, `:491`) read thirteen. Were `E260` built first, its `subj-lam-capture` is the thirteenth and this the fourteenth (step 0) |
| Phase 12's groups, `tools/test/test-floor.sh:41-44` | design §6: "the two punch fixtures given `; want:` lines and moved into Phase 12's reject group, their gtf-ka rows ... removed and mutant MK retargeted" | the reject group is `find tools/test/samples -type f -name '*_reject_*.prog'` (`:43`), the punch group `ls tools/test/samples/punch/reject_*.prog` (`:44`). `-name` matches the basename, so `punch/reject_wildcard_arm_drops_linear.prog` holds no `_reject_` and is read by the punch group alone. The punch row `gtf-acc-row` (`prog/gate-test-floor.chiral:327-341`) never reads a `; want:` line: a punch file with no `gtf-ka` row is red, "unlisted" (`:331`), and a listed one refused is red, "refused now" (`:341`) | constrains: a `; want:` line on a file left in `punch/` with its row removed reddens Phase 12. Each fixture is renamed out of `punch/` to `tools/test/samples/e269_reject_wildcard_arm_drops_linear.prog` and `e269_reject_wildcard_arm_drops_pool.prog`, inside the reject glob and outside the punch and run globs (`:41-42` read `e168_*` and `e170_*`), the precedent `E260`'s SPEC §3 step 3 sets for its fixture. Phase 44 also reads every `tools/test/samples/*.prog` as a live root by its blob (`tools/test/user-refusal.sh:62`), beside the `e170_reject_*` fixtures already there, and pins no count of roots; step 1's suite comparison reads it |
| the two `gtf-ka` rows, `prog/gate-test-floor.chiral:236-237` | removed | the list closes on `(the (List GtfKnown) nil)` and eleven parentheses at `:238`; `gj-residue` reddens an entry whose site is gone (header `:34-36`) | constrains: both rows go and `:238` loses two parentheses, in the commit whose promotion makes the fixtures refuse, since the base row reddens the moment they are refused |
| mutant MK, `prog/gate-test-floor.chiral:463-466`, header `:55-56` | retargeted to a punch row still accepted | MK's base is the linear fixture, its needle `(_ 0)`, its pin `refused now (exit 1: load:`. Of the seven punch rejects left, `reject_partial_app_bound_omega` is `E260`'s, the two `unbound_linear_*` are `CK35`'s (named in `docs/arcs/parts/checker-core-CK20.md` and `-CK35.md`), `uninhabitable_refinement` is `CK34`'s (`E271`), and `refine_lt_int_min` is `checker-core/CK10`'s (`E9`), deferred there by `docs/arcs/parts/checker-core-CK34.md:226` and kept in `punch/` by `E271`'s SPEC (`docs/elements/specs/E271-refine-empty-SPEC.md:33-34`). ⚑ *This cell gave `refine_lt_int_min` to `CK34` until 2026-11-07.* `reject_positivity_the_annotation.prog` (PRB-134, owner `checker-core/CK14`) is named by no design or SPEC, and holds `(lam (n) 0)` once | constrains: MK's base is `reject_unbound_linear_used_twice.prog` (PRB-101's no-closure half, `checker-core/CK35`, which waits on the open call at `records/author-calls.md:756`), its needle `(adopt-fd 5)) 0)` to `(adopt-fd 5)) "x")`, its pin unchanged. The edited text answers `load: type mismatch` at exit 1 (probe below). ⚑ *This cell put MK on `reject_positivity_the_annotation.prog` until 2026-11-18: `E7` (`df2fb833`) moved both positivity fixtures out of `punch/` and both are now refused* |
| the gate's form, `records/author-calls.md:546` | "Phase 6 rows" in `tools/test/linear-mint.sh` (design §6, the ledger row) | Phase 6 is a shell gate that judges in shell (`tools/test/linear-mint.sh:1-60`, its `mut_row`s at `:489-498`). `:546` rules every gate chirality and strikes the clause that let a new gate land in shell: "No new gate is written in shell", and gates already in shell port under `enforcement/N39`. Eleven rows and three mutants added to Phase 6 would grow the shell tier `:546` freezes. The native pair `tools/test/linear-record.sh` over `prog/gate-linear-record.chiral` (Phase 45, `E242`) judges the same kind of load refusal | constrains: the rows land as a new phase with a native judge after Phase 45's form, and Phase 6 is not edited. Design §1's citation of Phase 6 row E is the usage merge it leaves alone. The judge's import closure holds neither `typing/kernel` nor `typing/diag` (`:545`'s condition) |
| the phase number, `tools/test/run-tests.sh:406-413` | none | `run_phase` lines read to 61; 59 `E257`, 62 `E262`, 63 `E82`, 64 `E260`, 65 `E263` (`E260`'s SPEC §2), 66 `E266` (`docs/elements/specs/E266-tail-call-past-argument-registers-SPEC.md:212`). `grep -rn 'Phase 67'` over `docs`, `records`, `tools`, `.planning`, `lib` and `prog` finds nothing; `tools/test/default-arm.sh` and `prog/gate-default-arm.chiral` do not exist | constrains: Phase 67. `E270`'s SPEC takes 68 and leaves 67 to this element (`docs/elements/specs/E270-entry-type-SPEC.md:120`, `:189`), and `E271`'s takes 69 (`docs/elements/specs/E271-refine-empty-SPEC.md:160`); no other file claims 67. Step 0 re-takes it. ⚑ *This cell read `E270`'s SPEC as unfilled and its number open until 2026-11-07.* |
| unreached defs | refusals read at load | the loader judges every def and lowering drops one `compile-main` does not reach (`E260`'s SPEC §2); `bin/chirality check` refused P9's unreached `f` (probe below) | constrains: each new sample holds its judged def off `compile-main`'s reach, so a refusal is the loader's and an admit reads `compiled` with nothing lowered from the def |
| the census's dynamic re-take | "the build's compile of every gated root is the dynamic re-take" (design §2) | the census counted the first leg only and no `.chiral` reader types a default-only case over a call (design §2, §3) | constrains: step 1 runs a check census over every `.chiral` and `.prog` under `lib/`, `prog/` and `tools/test/samples/`, base binary against candidate, and stops on any mover outside the two fixtures |

**Probes, re-run 2026-11-07 at `e6043318`** with `(ulimit -s unlimited; bin/chirality check FILE)`
on the tree's `bin/chirality-bin`, sha256 prefix `17a6769dc042`, the binary design §2 names,
from sources written afresh in the session scratchpad, each importing `prelude/prelude` and
`ports/ports` (P11 the prelude alone). P1, P2, P5, P7, P8, P10 and P11 print OK at exit 0; P3
refuses with `load: field binder usage mismatch` and P9 with `load: linear field val`, each at
exit 1, as design §2. MK's retargeted text,
`reject_unbound_linear_used_twice.prog` with `(adopt-fd 5)) "x")`, refuses with
`load: type mismatch` at exit 1 (re-probed 2026-11-18 at `bbdb7fdb`, binary `b86dbacf`).

- **Constraints carried into §3:** `targs` on `finish-case` at three lines; `decl` opened for
  `cs`; the walk returns `UR` and carries its own audit, `check-binders` unedited; the walk's
  binders `kn` and `cov`; `(subj-default-arm (n Str))` in seven tables and Phase 24's fixture,
  want, M10 list and head padding; the fixtures renamed to `e269_reject_*` under
  `tools/test/samples/`, their rows and two parentheses gone, MK on `reject_unbound_linear_used_twice.prog`, all
  in the promotion's commit; the rows in Phase 67 with a native judge, Phase 6 untouched; the
  judged defs off `compile-main`'s reach; a check census over every source.
- **Refusals:** none. Every target admits Shape B. The gate's phase is the SPEC's to place,
  and `records/author-calls.md:546` places it outside Phase 6.

### Prior art

Linear Haskell states the rule the default arm breaks: "to consume a value of an algebraic
datatype exactly once, pattern-match on it," "and consume all its linear components exactly
once" (`LINHASKTEX:717-718`, FD-51). Idris 2 says it of a quantity-1 constructor argument,
"If ``MkLin x`` is used once, then ``x`` is used once" (`IDRISQTT:158`, FD-26). The same
hole shipped in a sibling checker: Pony's `match` on an `iso` field bound an alias never
consumed, fixed as a soundness bug (PONYI4579:11, PONYPR4588:11), row 15 of FD-152
(`records/findings.md:5067`), which maps it onto C-F1 and PRB-130. Shape B is that fix's
form: the pattern that does not name a field is charged as the one that does. Queries run: a
grep of `records/findings.md` for `wildcard` finds Rust's mandated catch-all on exhaustiveness
(`:308`), Java and Scala's wildcard bounds (`:5095`) and the punch summary (`:5110`); none
judges `_` over a linear constructor. **Pinned since, FD-161** (`records/findings.md:5283`): GHC
refuses a `_` in a linear position outright, Idris 2 refuses it at clause level and charges
nothing in a `case` arm, Rust drops the field with its owner; none charges the uncovered
constructors' fields, so this element's rule has no counterpart. The tree's own
claim at `records/lenses/problems.md:1827` decides the row without them.

## 3. Change plan (ordered, commit-sized)

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]] (`docs/definitions/working-discipline.md:15-50`): build-new, test,
> promote, generations from the same blob until two consecutive agree, a non-empty check
> before every `cmp`, a stop at `C4`. A comment-only edit counts. Step 1 touches no emission,
> so its promotion should converge at `C1 == C2`; a `C2 == C3` agreement is correct and is
> reported with sizes and the first differing char.

### Step 0: the preconditions and the baseline
- **Target:** none in the tree.
- **Check:**
  - Re-take every site of §2 at the base: the kernel lines `:522`, `:1515`, `:1517-1526`; the
    seven Subject tables and the Subject sum's arm count; Phase 24's list, `G3_WANT` and M10's
    count; Phase 12's selectors, the two `gtf-ka` rows, `:238`'s parentheses and MK; the
    `run_phase` lines.
  - If `E260` has landed, its `subj-lam-capture` is the thirteenth arm: this arm is the
    fourteenth, `G3_WANT` gains a fourteenth noun, M10's count reads 13, and its removal of
    `reject_partial_app_bound_omega`'s row has moved `gtf-ka`'s lines and parentheses.
  - If `E271` has landed, its removal of `reject_uninhabitable_refinement`'s row
    (`prog/gate-test-floor.chiral:235`) has moved the two rows and `:238`'s parentheses too.
  - If `E270` or another element has registered or claimed Phase 67, take the next number
    free in `run-tests.sh`, `docs/`, `records/` and `.planning/`, and use it wherever this file
    says 67.
  - MK's base, `reject_unbound_linear_used_twice.prog`, checks OK and its needle
    `(adopt-fd 5)) 0)` occurs once; if not, stop and report.
    ⚑ *Until 2026-11-18 this read the CK14 positivity fallback; E7 refused both.*
  - Save the `gate-check` baseline at the base commit.
  - Rerun P1 to P11 of design §2 on the base binary; each answers as §2 records.
  - Record the base check census: every `.chiral` and `.prog` under `lib/`, `prog/` and
    `tools/test/samples/`, less symlinks and `_wip/`, through `bin/chirality check` on the
    base binary, each file's exit and first diagnostic line, in the scratchpad.
- **Size:** 0 lines.

### Step 1: the walk, the subject, and the two gates it moves
- **Targets and change:**
  - `lib/typing/kernel.chiral`:
    - `:522`: `(declare finish-case (-> Sig Ctx Value DataDecl (List Value) (Maybe Term) (List Qty) CaseSt TcR))`;
      beside it `(declare dflt-walk (-> Sig (List Value) (List Ctor) (List Str) UR))` and
      `(declare dflt-audit (-> Str (List (Pair Qty Value)) UR))`.
    - `:1515`: `(finish-case sig c amb decl targs dflt us st)`.
    - `finish-case` (`:1517-1521`) takes `targs` after `decl`, and its default arm reads
      ```
      ((some d) (case (case decl ((data-decl dn ps cs) (dflt-walk sig (rev-vals targs) cs covered)))
                  ((u-err m) (tc-err m))
                  ((u-ok x) (case-with-default sig c amb rty joined us d))))
      ```
      The `none` arm is unchanged.
    - after `check-binders` (`:1381`), the walk and its audit:
      ```
      ; E269: a default arm stands for every constructor the named arms leave
      ; uncovered, each judged as a named arm binding every field and using none.
      (def dflt-walk
        (lam (sig env ks cov)
          (case ks
            (nil (u-ok nil))
            ((cons k rest)
              (case k ((ctor kn fs)
                (case (name-in kn cov)
                  (true (dflt-walk sig env rest cov))
                  (false (case (ctor-field-types sig env fs)
                           ((ft-err m) (u-err m))
                           ((ft-ok fts) (case (dflt-audit kn fts)
                                          ((u-err m) (u-err m))
                                          ((u-ok x) (dflt-walk sig env rest cov)))))))))))))
      (def dflt-audit
        (lam (kn fts)
          (case fts
            (nil (u-ok nil))
            ((cons ft rest)
              (case ft ((pair q ty)
                (case (qfits (q0) q)
                  (false (u-err (r-usage (subj-default-arm kn) q (q0))))
                  (true  (dflt-audit kn rest)))))))))
      ```
      Each of the three mutant needles of §4 occurs once in the file.
  - `lib/typing/diag.chiral`: `(subj-default-arm (n Str))` after `(subj-field-binder)` in the
    Subject sum (`:92`), with its comment, "a default arm, named by a constructor it covers";
    rows `((subj-default-arm n) n)` in `dg-subject-name` (`:180`),
    `"default-arm"` in `dg-subject-tag` (`:197`), `"redeclared"` (`:359`), the sentence of §2
    in `dg-usage-msg` (`:371`), `(str-cat "linear value bound at quantity " (dg-qty-name q))`
    in `dg-linear-msg` (beside `:397`), `"unknown name"` (`:428`) and
    `((subj-default-arm n) "arguments")` in `dg-arity-noun` (`:503`). The two comments that
    count the subjects, "nine of its twelve subjects" and "all twelve" (`:538-539`) and "nine
    of its twelve subjects" (`:618-619`), read thirteen; the new arm has a sentence of its own,
    so nine stays nine.
  - Phase 24: `tools/test/samples/e182_arity.prog` gains `(cons (ar-say (subj-default-arm "X"))`
    after `:70` and one parenthesis at `:71`; `tools/test/arity.sh:264`'s `G3_WANT` ends in one
    more `arguments,`; M10's list (`:498-500`) gains `"(subj-default-arm n)"`; its head line
    (`:501`) appends one space when `${#spec}` is 20 or more; its count (`:515`) reads 12 and
    its line (`:516`) "all thirteen ... (12 here + the extern pin above)"; the comments at
    `:240`, `:242`, `:253` and `:491` read thirteen.
  - Phase 12, in this commit for §2's reason:
    - `tools/test/samples/punch/reject_wildcard_arm_drops_linear.prog` moves to
      `tools/test/samples/e269_reject_wildcard_arm_drops_linear.prog`, gaining the first line
      ``; want: exit 1, `load: default arm leaves a field of sp-ok unused` ``;
    - `tools/test/samples/punch/reject_wildcard_arm_drops_pool.prog` moves to
      `tools/test/samples/e269_reject_wildcard_arm_drops_pool.prog`, gaining
      ``; want: exit 1, `load: default arm leaves a field of pool-r unused` ``;
    - `prog/gate-test-floor.chiral`: the rows at `:236-237` go and `:238` loses two
      parentheses; MK (`:463-466`) reads base `(str-cat gtf-pd "reject_unbound_linear_used_twice.prog")`,
      what "the known-accept made ill-typed, its compile-main returning a Str", from
      `(adopt-fd 5)) 0)`, to `(adopt-fd 5)) "x")`, pin `refused now (exit 1: load:`; the header's MK
      lines (`:55-56`) name that fixture. `tools/test/samples/punch/README.md` names neither
      moved fixture, so it is not edited.
- **Check:** promotion, `C1 == C2`. The byte census, after `E260`'s SPEC §3: every root
  `run-tests.sh` Phase 7 reads (`^(def compile-main` under `lib/` and `prog/`, less symlinks)
  compiled under the promoted binary and the candidate; every root agrees byte for byte,
  except a root whose blob holds `typing/kernel` or `typing/diag`, which keeps its verdict.
  The check census of step 0 re-run under the candidate: every file keeps its exit and first
  diagnostic, except the two fixtures, read at their base text, which move from OK to
  `default arm leaves a field of sp-ok unused` and `... of pool-r unused`. Any other mover
  stops the build and is reported with its first diagnostic; the design's census bounds the
  first leg at none (design §2) and does not bound the second (design §3). Phases 12, 13 and
  24 green, Phase 12 reading both fixtures refused on their `; want:` lines and MK killed on
  its new base; the suite matches step 0's baseline elsewhere.
- **Size:** M. Compiler source about 37 lines in 2 files (`kernel` about 28, `diag` about 9);
  tests about 16 lines over 4 files and two renames. Commit 1, the one promotion.

### Step 2: Phase 67
- **Targets and change:**
  - `tools/test/default-arm.sh`, the front end, after `tools/test/linear-record.sh`: resolves
    the six samples of `tools/test/samples/e269/` under `lib:prog` and appends
    `(def compile-main (=> I64 I64) (lam (n) 0))` to each; resolves the two moved fixtures and
    appends nothing, since each defines its own `compile-main`; builds M0 to M3 of §4, each a
    compiler from `prog/compiler.prog` over a scratch `lib/` with one edit to
    `typing/kernel.chiral`, the edit refused unless its needle occurs once and the file
    changed (`linear-record.sh:49-57`); builds the judge by `judge_build` with the promoted
    binary and runs it last, every input a line on stdin.
  - `prog/gate-default-arm.chiral`, the judge, entry `gate-default-arm-main`, importing the
    preludes, `runtime/proc`, `evidence/expect` and `evidence/gate-judge`, and neither
    `typing/kernel` nor `typing/diag`. It compiles each blob under `cc` and under each mutant
    as a child through `gj-run` and reads exit and stderr.
  - `tools/test/samples/e269/`: `r3.chiral` (P5), `r4.chiral` (P10), `c1.chiral` (P3),
    `a1.chiral` (P7), `a2.chiral` (P8), `a3.chiral` (P11), each holding its case in a def named
    for its row, of type `(=> Unit I64)` (`r4`'s `f` as P10 writes it), off `compile-main`'s
    reach. None is named `*_reject_*`, since Phase 12's reject group reads every such file
    under `tools/test/samples/` (`test-floor.sh:43`).
  - `tools/test/run-tests.sh`: after `:413`,
    `run_phase 67 "a default arm judged as the named arms it stands for (E269)" default-arm.sh`.
- **Builds:** no compiler source changes, so no promotion; the judge and the mutants are built
  by the promoted binary of step 1.
- **Check:** Phase 67 green with M0 to M3 pinned, each red set as §4 predicts or reported with
  each row's cause before it is pinned; the registration witness green (`tools/test/registration.sh`,
  every script dispatched); the suite matches step 1's result elsewhere.
- **Size:** M, about 80 lines of front end, about 220 of judge, about 30 over six samples, one
  dispatch line. Commit 2.

### Step 3: the tree reads the change
- **Target:** `docs/elements/ledger.md:522` to `built`, its check rewritten from "Phase 6 rows"
  to Phase 67's rows and mutants and Phase 12's move as built; the roster row
  `checker-core/CK32` (`docs/arcs/checker-core-arc.md:232`) to `built`, its two
  `punch/reject_wildcard_arm_drops_*` paths repointed to the `e269_reject_*` paths in the same
  edit; the catalog row's two `punch/` paths (`docs/elements/catalog.md:700`) repointed;
  `docs/definitions/status-ledger.md`, which holds claim rows and no E269 row, gains one in
  the section E269's rung names, as E242's at `:210`; PRB-130's `state:` and `evidence:` lines
  (`records/lenses/problems.md:1822`, `:1829`) edited in place with no line added, naming E269
  and the two `e269_reject_*` paths; a row appended at the end of `records/checker-core.md`
  with the two censuses' counts.
- **Size:** S, docs only. Commit 3.

**Totals:** three commits, one promotion. Compiler source about 37 lines over 2 files; gate
about 300 lines over 2 new files and 6 samples; tests edited in 4 files, 2 fixtures moved.
Against design §6's 6 files and 90 lines: the native phase in place of Phase 6 rows is the
growth, forced by `records/author-calls.md:546` (§2).

## 4. Conformance gate

- **Baseline:** the `gate-check` baseline saved at step 0. Phase 12 green with both fixtures
  `KNOWN_ACCEPT` under PRB-130 and MK on the linear fixture. Phase 24 at twelve Subject arms.
  `tools/test/default-arm.sh` and `prog/gate-default-arm.chiral` absent.
- **Expected:** Phase 67 green on one line, every row `ok`, every mutant's red set as pinned.
  Phase 12 green with `e269_reject_wildcard_arm_drops_linear.prog` and
  `e269_reject_wildcard_arm_drops_pool.prog` in its reject group on their `; want:` lines, no
  PRB-130 row in `KNOWN_ACCEPT`, MK killed on `reject_unbound_linear_used_twice.prog`. Phase 24
  at thirteen arms. Every other phase as the baseline.
- **Named phase:** 67,
  `run_phase 67 "a default arm judged as the named arms it stands for (E269)" default-arm.sh`.
- **Form:** every verdict is a row of `prog/gate-default-arm.chiral`, built by `judge_build`
  with the promoted binary and run as the front end's last command
  (`records/author-calls.md:546`). A refused row reads the compiler's exit nonzero and its
  needle on stderr; an admitted row reads exit 0 and a non-empty ELF. Each of the six samples'
  judged def sits off `compile-main`'s reach (§2), so a mutant that loses a refusal turns its
  row to `compiled`, and an admit asserts the loader alone. R1 and R2 judge the fixtures' own
  `compile-main`, so a lost refusal there compiles and lowers the case, as Phase 12's
  `known-accept` rows measure it at the base.

| row | form | verdict |
|---|---|---|
| R1 | `tools/test/samples/e269_reject_wildcard_arm_drops_linear.prog`: `(1 r (socketpair unit))` cased `((sp-err m) 1) (_ 0)` | refused, `load: default arm leaves a field of sp-ok unused` |
| R2 | `tools/test/samples/e269_reject_wildcard_arm_drops_pool.prog`: `(case (pool-create 4096) (_ 0))` | refused, `load: default arm leaves a field of pool-r unused` |
| R3 | P5: `(1 r (socketpair unit))` cased `(_ 0)` alone, no named arm | refused, `load: default arm leaves a field of sp-ok unused` (the walk meets `sp-ok` first, `lib/ports/sock.port:38-39`) |
| R4 | P10: `(def f (-> (1 m (Maybe Fd)) I64) (lam (m) (case m ((none) 0) (_ 1))))` | refused, `load: linear field val` (`ctor-field-types` at `some`'s ω field under `Fd`) |
| C1 | P3: R1 with `(_ 0)` written `((sp-ok a b) 0)` | refused, `load: field binder usage mismatch` (the named-arm path, which no mutant here reaches) |
| A1 | P7: `((sp-ok a b) …)` closing both `Sock`s, then `(_ 1)` standing for `sp-err` alone | compiles: `sp-err`'s field is `(msg Str)` at ω |
| A2 | P8: both named arms, then `(_ 7)`, a default that covers nothing | compiles (design question 5) |
| A3 | P11: `(case (the (Maybe I64) (some 5)) ((none) 0) (_ 1))`, prelude only | compiles: `some`'s ω field at `I64` |

**The mutants.** Each is a literal patch to a scratch `lib/typing/kernel.chiral`, a compiler
built from `prog/compiler.prog` over it, and run over every row. The judge asserts each
mutant's source differs from the base, runs M0 green on every row, and pins each mutant's
FULL red set. The first green run records each set; a recorded set that differs from the
prediction is reported with each row's cause before it is pinned. A mutant whose red set is
empty fails the phase.

| mutant | what it breaks | patch | predicted red set |
|---|---|---|---|
| M0 | the base | none: a compiler built by M1's path over an unedited scratch `lib/` | empty |
| M1 | the walk | `(dflt-walk sig (rev-vals targs) cs covered)` in `finish-case` to `(u-ok nil)` | R1, R2, R3, R4: each loads. R4's refusal is the walk's own `ctor-field-types` on `some`, so skipping the walk loses it too. ⚑ *This cell and design §6 read R1 to R3 alone until 2026-11-07* |
| M2 | the field rule in the walk | `((ft-err m) (u-err m))` in `dflt-walk` to `((ft-err m) (dflt-walk sig env rest cov))` | R4: `some` is skipped and `f` loads |
| M3 | the covered set | `(name-in kn cov)` to `false`, so the walk judges every constructor | A1 and A2: each refused at `sp-ok`. Design §6 predicted A1 alone; A2's named `sp-ok` arm is covered, and with the covered set ignored the walk reaches it |

- **Done when:** Phase 67 is green with M0 to M3 pinned and each red set as predicted or
  reported, Phase 12 reads both moved fixtures refused on their `; want:` lines with MK killed
  on its new base, Phase 24 reads thirteen arms, the registration witness is green, the suite
  matches the step 0 baseline elsewhere, and step 1's byte and check censuses agree on every
  file outside the two fixtures.

## 5. Residue and links

- **Deliberately unbuilt:** a refusal of a default that covers nothing, held admitted by A2,
  reaching `checker-core/CK13` (`E6`, built) only by a `revisit` of that row (design question
  5). A parametric type applied to a linear argument and written only as a type is
  `checker-core/CK35`'s R7; once it builds, `(Maybe Fd)` is refused at the parameter's check
  and R4's text moves to `CK35`'s, which re-pins R4 and M2 in `CK35`'s commit (design
  question 6). MK sits on a PRB-101 fixture that `checker-core/CK35` owns; the commit that
  makes it refuse retargets MK, as this one does.
- **Owed outside this SPEC:** the `doc-audit`
  of `docs/definitions/bug-classes.md:75`, the handle-leak row's owner cell, citing E269, and
  of `:51`, which names both fixtures by their `punch/` basenames; the
  `doc-audit` of [[banks/capability]] shard B's sentence at `docs/banks/capability.md:149-150`,
  which `CK35`'s §6 already names.
- **Follow-on:** `checker-core/CK13` by `revisit`, `checker-core/CK35`.
- **Related:** [[arcs/parts/checker-core-CK32]], [[arcs/checker-core-arc]],
  `records/lenses/problems.md` PRB-130 and PRB-134, [[records/author-calls]] `:545`, `:546`,
  [[records/findings]] FD-26, FD-51 and FD-152, `E6`, `E159`, `E242`, `E260`, `E270`,
  [[working-discipline]].
