---
element: E260
slug: closure-linear
title: **A closure over a linear value is linear**
design: arcs/parts/checker-core-CK20.md
status: blocked
updated: 2026-11-07
---

# E260 SPEC: **A closure over a linear value is linear**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/checker-core-CK20.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

**This SPEC is blocked on one author call, the seal under a linear arrow (§2, the sealed
block).** The SPEC audit of 2026-11-07 found that marking E258's block costs more than §2
first stated. Rule 3 then marks every arrow a seal returns, so Phase 60's K2 is refused, and
rule 4 refuses Phase 58's C8 and C10 on its own, which takes them out of E39's mutant sets.
Leaving the block unmarked refuses K4 instead. Each choice moves an asserted row of another
track's built element. Steps 0 to 2 read nothing of the choice; step 3 carries it.

## 1. Deliverable

- **After this runs:** the Pi carries a multiplicity `m`, written `->1` or `=>1` on the
  arrow head; a lam whose captured usage touches a linear binder checks only against an arrow
  at `m = 1`; `is-linear` answers true for such an arrow; `conv` and `subtype` compare `m`;
  and the codomain arrow after a linear argument, or after a marked arrow, is marked where
  `check-body` and `infer-app2` instantiate it. PRB-101's own probe, CK-05's `mk2`,
  `reject_partial_app_bound_omega.prog` and the parameter case are refused at load, each on
  its own text, under Phase 64; the in-body single use through a `=>1` parameter, a curried
  spine over a linear first parameter, and E258's sealed block over a linear value compile
  and run.
- **Chosen shape:** Shape A, a multiplicity on the arrow (design §5, "Chosen"), with the four
  rules of design §5 and the spelling ruled at `records/author-calls.md:538`, *"(a) ->1 and
  =>1"*. The rules hold at seats no type variable opens (design §5, Scope).
- **Non-goals:** a linearity for a `(type 0)` variable, so `(drop Fd (adopt-fd 5))`,
  `use2`, `mk` dropping `(gen unit)` inside its body, a capture of a variable of type `A`
  inside the body that binds `A`, and `(drop (=>1 I64 Unit) (cl2 (adopt-fd 5)))` all keep
  checking OK; they are `checker-core/CK35`'s (`docs/arcs/checker-core-arc.md:235`). No
  subsumption between a marked and an unmarked arrow (design §5 question 3, eta is the
  coercion). No change to the usage algebra of `lib/typing/qtt.chiral`, to E159's mint rule
  (`ty-result`, `lib/typing/kernel.chiral:348-349`, design question 5), or to emission.

## 2. What the code forces

Read at `416850ec`. The kernel, `syntax`, `surface`, `parse`, `pretty`, `closconv` and the
seal sources are clean in the working tree at that commit; `lib/module/loader.chiral` and
`lib/typing/diag.chiral` carry another session's uncommitted `E259` edits (`git status` at
`416850ec`: 120 and 4 lines), so every line number below for those two files is HEAD's and
step 0 re-takes them. ⚑ *At the SPEC audit (2026-11-07, HEAD `f91daa76`, whose four commits
since `416850ec` touch no file cited here) three more cited files carry working-tree edits:
`lib/lowering/upper/seal-erase.chiral` holds E259's three arms (28 lines), so step 1's `:47`
and `:111` read `:50` and `:137` in the tree; `tools/test/arity.sh` holds E259's `Judg` count,
below every line cited here; `tools/test/run-tests.sh` holds Phase 12's and Phase 46's
dispatch lines, so `:397-405` reads `:398-408`. `tools/test/peel-index.sh`, untracked
(E243's Phase 46), spells four-field `t-pi` and `v-pi` patterns in the replacement texts of
its mutants ME and M1 (`:114-116`); step 0 takes it.*

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| the Pi census, design §4 and §6: 48 lines over 13 files, 41 `(t-pi ` and 9 `(v-pi ` | every line is a pattern or constructor of the one `Term` and the one `Value` | the 48 lines reproduce at HEAD. Three are `lib/surface/terms.chiral:19`, `:34`, `:59`, which declare and walk a second, two-field `Term` of E13's (`terms.chiral:15-20`) that no file imports; `lib/surface/syntax.chiral:8` is a comment; `lib/typing/kernel.chiral:27` declares `v-pi` | constrains: 44 lines over 12 files change, `terms.chiral` keeps its own `t-pi` |
| Core's Pi, `c-pi`, `lib/surface/surface.chiral:61` | the spelling is "about 15 lines in `parse-arrow` and the elaborator" (design §6) | the elaborator builds Core, and Core's Pi `(c-pi (q I64) (eff Core) (bname Str) (dom Core) (cod Core))` has no room for `m`; `core->term` builds `t-pi` from it (`lib/module/loader.chiral:40`). `(c-pi ` is written on 20 code lines over 4 files: `surface.chiral:61`, `:149-150`, `:161`; `loader.chiral:40`; `lib/lowering/upper/closconv-driver.chiral:48`, `:282`; `lib/lowering/upper/closconv.chiral:72`, `:158`, `:220-221`, `:314`, `:321`, `:331`, `:337`, `:459`, `:483`, `:510`, `:1097-1098` | constrains: `c-pi` gains `(m I64)`, 20 lines in 4 files, two of them (`surface.chiral`, `closconv.chiral`) outside the design's 13 |
| the surface arrow, `s-arr`, `surface.chiral:37` | `parse-arrow` reads the head | `s-arr` carries `proc I64` and a row; `parse-arrow`, `parse-arrow2` and `parse-arrow-go` thread `proc` (`lib/surface/parse.chiral:148-149`, `:425-451`), and `parse-list` dispatches `->` and `=>` by name (`:183-184`). The reader lexes `->1` as one symbol, since only `-?[0-9]+` is an integer (`lib/surface/sexp.chiral:117-124`); the live binary answers `load: unknown name =>1` for it (probe below) | constrains: two heads, and `s-arr` gains `(lin I64)` threaded through the three functions, 3 `s-arr` lines and about 8 in `parse` |
| which Pi of a multi-binder arrow carries `m` | the quantity sits "on the arrow head" (design ruling 4) | `build-pis` puts the row on the innermost Pi and the empty row on the others (`surface.chiral:144-150`). The value an arrow types is its outermost Pi | constrains: `->1` and `=>1` set `m` on the outermost Pi of the chain; rule 3 carries it inward at introduction and elimination. A written `=>1` on a codomain that rule 3 would mark anyway makes a type `conv` tells apart from the bare one (§5) |
| rule 3 inside `conv` and `subtype` | the mark is set "where `check-body` instantiates `cod` and where `infer-app2` does" (rule 3) | `conv` and `subtype` take a level and two values and no `Sig` (`kernel.chiral:767-771`, `:906`), and `is-linear` needs the `Sig` (`:335`) | agrees: rule 3 sits at the two sites the design names and in neither comparison. `mk`'s declared `(=> (1 b Backend) (=> I64 Unit))` stays one type with itself |
| rule 1's site, `check-body`, `kernel.chiral:1138-1145` | after `strip-binder`, read the captured usage against the binders' types | the arm returns `(strip-binder ub qp)` (`:1143`), whose `ck-ok` holds the usage over `c`, oldest first (`:671-674`, the `u-one` convention at `:621-624`); `c` holds each binder's type (`Ctx`, `:421`). Phase 36's M3 patches the literal prefix `(case (check sig (ctx-bind qp dom c) (clos-apply (vseat-row s) (fresh (ctx-len c))) b` (`tools/test/membrane.sh:247-249`) | constrains: a helper walks `c` beside the usage; the rule runs after `strip-binder` succeeds, so every binder-audit refusal keeps its text; the new codomain text goes after ` b` and that prefix stays byte-identical |
| rule 3's elimination site, `infer-app2`, `kernel.chiral:1074-1086` | the codomain instance at the argument | `(tc-ok (clos-apply cod av) …)` at `:1084` | agrees |
| `is-linear`, `kernel.chiral:335-340` | a `v-pi` arm reading `m` | `_ false` ends the case (`:340`); `linear-binder-bad` (`:370-371`), `ctor-field-types` (`:1223`) and the loader's `linear-bad?` (`lib/module/loader.chiral:556`) all call it | agrees: one arm reaches all four |
| rule 4's two sites, `kernel.chiral:779`, `:918` | `qeq` beside `q` in both | `conv-struct`'s arm at `:777-787`, `subtype`'s at `:916-927`; `subsume` reaches only `subtype` (`:1160-1170`) | agrees |
| the Subject, `lib/typing/diag.chiral:80-92` | one arm and seven table rows (design §6) | seven exhaustive tables end in `(subj-field-binder)`: `:179`, `:196`, `:358`, `:370`, `:396`, `:427`, `:499`. Phase 24 enumerates "ALL TWELVE `Subject` arms" in `tools/test/samples/e182_arity.prog:59-70` and `tools/test/arity.sh:240-264`, its want at `:264`, and its M10 loop over eleven arm heads at `:491-516` | constrains: the thirteenth arm owes a sentence in the fixture, an entry in `G3_WANT`, and an arm head in M10's loop, in the commit that adds it |
| the refusal's text | `(r-linear (subj-lam-capture) m)` | `dg-linear-msg` renders `r-linear` by subject (`diag.chiral:384-406`), and the compile path prints `load: ` and `dg-msg` (`lib/lowering/compile-front.chiral:514`) | agrees: the text is the new arm of `dg-linear-msg` |
| the printer, `lib/surface/pretty.chiral:247-248`, `:301-308` | one case | `pp-seat` picks `->` or `=>` and `pp-term`'s `t-pi` arm prints it as the form head | agrees: the head gains `1` when `m` is `q1`. `load: type mismatch` prints no type (`compile-front.chiral:514`), so the printer is read by a row of its own (§4, PP) |
| `core-eq`, `closconv.chiral:220-223` | none | E256's one closure sum keys capture instances by `core-eq`, which compares `q` and the row's projection | constrains: `core-eq` does not compare `m`. A mark has no runtime content, and a family split by it would put a marked and an unmarked closure of one representation in two sums, the dispatch mismatch E39's SPEC §2 records for rows |
| the sealed block, `lib/memory/seal.chiral:18`, `loader.chiral:484-494` | "a seal over a marked arrow is the composition FD-62 names, and it falls to this row's SPEC" (design §5, Soundness) | the seal's type is pinned by `conv` against `seal-fixed-ty` (`loader.chiral:513`); its block is `(1 k (=> (row (st s) e) (0 s Region) Unit A))`, unmarked. Phase 60's K4 compiles a block that captures a linear `Lin` and runs to 5 (`tools/test/samples/e258/k4_linear.prog:10`, `prog/gate-seal.chiral:178`), and M9 resolved the block at quantity 1 because "a run holding a linear `Fd` needs it" (`docs/arcs/parts/memory-discipline-M9.md:201`). Under rule 1 that block is the parameter case: K4 is refused | constrains: the seal's fixed type marks its block, `(1 k (=>1 (row (st s) e) (0 s Region) Unit A))`, on the outermost Pi. The block runs once (`seal-erase` places the body once, M9 question 6), so the mark states what the block already is, and K4 keeps its verdict. Twelve other sites spell the seal's type and move with it: `seal.chiral:18`, the `jg-seal-type` sentence, Phase 60's pin of it and nine test declarations (step 3). ⚑ **Held on an author call by the SPEC audit, 2026-11-07.** The mark has a second cost, the next row. The alternative, the block left at `(=> …)`, keeps every other row and refuses K4 under rule 1 (`load: a closure captures a linear value`): Phase 60's K4 inverts, and M9 question 6's reason for the block's quantity, a run holding a linear value, has no program that compiles |
| the seal's result | none | rule 3 marks the codomain after a linear domain, and a marked `k` is one, so `(seal (=> I64 I64) … blk)` returns `(=>1 I64 I64)` | agrees with rule 3: a sealed block may now return a closure over the linear value it captured. Applied in head position, as E39's C9 does (`tools/test/samples/e39/c09_seal_pure.prog:6`), it checks as before. No root under `lib/` or `prog/` calls `seal` (`git grep '(seal '` at `416850ec`: the pass and two judges). ⚑ **Constrains, found by the SPEC audit of 2026-11-07 in the corpus this cell did not open.** Under the mark every arrow a seal returns is marked, and inside the block rule 3 marks the `Unit` Pi and then `A`'s instance, so the block's result is checked against a marked arrow as well. Three asserted rows move. Phase 60's K2 hands `(seal (=> I64 I64) …)` to `app : (=> (=> I64 I64) I64 I64)` (`tools/test/samples/e258/k2_closure_leaves.prog:9-10`, pinned `exit 42` at `prog/gate-seal.chiral:176`) and is refused by rule 4 at `subtype`. Phase 58's C8 and C10 return an unmarked `(=> I64 I64)` into that marked `A` (`tools/test/samples/e39/c08_seal_escape.prog:7-9`, `c10_seal_annotated.prog:6`); rule 4 refuses them as well as the row does, so their `type mismatch` verdicts hold (`prog/gate-effect-row.chiral:233`, `:235`) and E39's mutant MA, which lets the row pass, no longer turns them: MA's pinned set `L5 L6 C8 C10` (`:480`) loses two rows, and MC's (`:482`) is predicted to lose them the same way. An eta at the use site does not recover K2, since `(lam (x) (f x))` captures the marked `f`, which is linear. Each repair edits another track's gate: K2's `app` taking `(=>1 I64 I64)`, `mk`'s result and C10's annotation written `=>1` |
| the test roots | none | `tools/test/samples/e170_conv_eta.prog:167`, `e170_infer_arms.prog` (13 lines from `:103` to `:598`), `e181_pretty.prog:69-70` and `prog/e186-capture-fields.prog:90`, `:108`, `:226` build or match `t-pi` and `v-pi` at four fields; Phase 12 builds the two `e170` roots (`tools/test/test-floor.sh:41-42`, working tree), Phase 18 the third (`tools/test/pretty.sh:64`). `tools/test/capture-fields.sh:233-234` patches the text `((t-pi _ _ _ _) (some (nt-word)))` of `compile-front.chiral:100` | constrains: step 1 edits all five, and the `capture-fields.sh` needle moves with the line it patches |
| the gate's form, `records/author-calls.md:546` | a phase script and a native judge, after `tools/test/linear-record.sh` over `prog/gate-linear-record.chiral` | that pair: the front end builds blobs and mutant compilers and hands paths on stdin, the judge runs each through `gj-run` and reads exit and stderr (`tools/test/linear-record.sh:1-26`, `:90-114`; `prog/gate-linear-record.chiral:1-30`) | agrees |
| unreached defs | refusals read at load | a def `compile-main` never calls is judged by the loader and dropped by lowering: `mk2`, which the live `check` refuses at lowering when reached (`records/checker-core.md:63`), checks OK when unreached (probe below) | constrains: refused rows hold their judged defs off `compile-main`'s reach, so a rule's mutant flips the row to `compiled` |
| the phase number, `tools/test/run-tests.sh:397-405` | a new phase | 59 is `E257`'s, 60 `E258`'s, 61 `E259`'s, 62 and 63 `E82`'s (their SPECs); `grep -rn 'Phase 64'` over `docs`, `records`, `tools`, `.planning`, `lib` and `prog` finds nothing | constrains: Phase 64, `tools/test/closure-linear.sh` and `prog/gate-closure-linear.chiral`, both names free |
| Phase 12, `prog/gate-test-floor.chiral:228-238`, `tools/test/test-floor.sh:43-44` | the fixture is `KNOWN_ACCEPT` under PRB-101 and goes red the day this builds | both files are untracked at `416850ec`, and `run_phase 12` is an uncommitted line of the working tree's `run-tests.sh`. The reject group is every `*_reject_*` file under `tools/test/samples` and the punch group every `punch/reject_*.prog` (`test-floor.sh:43-44`); a residue entry whose site is gone is red (`gate-test-floor.chiral:34-36`) | constrains: Phase 12 lands before this build (step 0); the move renames the fixture into the reject glob, gives it its `; want:` line and deletes its `KNOWN_ACCEPT` row, in the commit that makes it refuse |

**Probes, run 2026-11-07 at `416850ec`** with `(ulimit -s unlimited; bin/chirality check FILE)`
on the tree's `bin/chirality-bin`, each a prelude-only file holding the defs off
`compile-main`'s reach, `(porttype Backend)` with `backend-open : (=> Str Backend)` and
`backend-close : (=> (1 b Backend) Unit)`:

| probe | live result |
|---|---|
| PRB-101: `mk`, `twice`, `(twice (mk (backend-open "http://h:1")))` | OK, exit 0 |
| CK-05's `mk2 : (=> I64 (=> I64 Unit))` binding `(1 b (backend-open "x"))` and returning the closure | OK, exit 0 |
| the parameter case: `call1 : (=> (1 f (=> I64 Unit)) Unit)` given `(lam (x) (backend-close b))` | OK, exit 0 |
| `tools/test/samples/punch/reject_partial_app_bound_omega.prog` | OK, exit 0 |
| a curried spine `cl : (=> (1 b Backend) I64 Unit)`, `(lam (b n) (backend-close b))`, applied in full | OK, exit 0 |
| `call1` at `(1 f (=>1 I64 Unit))`; `(data Tag ((A (type 0))) (tag))` with `(Tag (=>1 I64 Unit))` | `load: unknown name =>1`, exit 1 |
| the in-body control, the closure passed to `twice` inside the body holding `b` | `load: linear binder usage mismatch`, exit 1 |

The last row's text moves to rule 1's under this build, since the inner lam is judged before
the outer binder's audit. No gate pins it: `grep -rn 'twice'` over `tools/test/*.sh` and
`tools/test/samples` finds no fixture of that shape, and the binder-audit refusals that are
pinned (`tools/test/check-cli.sh:69-75`, `tools/test/diag.sh:142-147`,
`tools/test/linear-mint.sh:238-241`, `tools/test/samples/e168_reject_port_twice.prog:12`)
fire at a lam's own binder, which `strip-binder` reaches before rule 1.

- **Constraints carried into §3:** 44 Pi lines over 12 files, `terms.chiral` untouched;
  `c-pi`'s field over 20 lines in 4 files and `s-arr`'s over 3; the mark on the outermost Pi;
  rule 3 at the two named sites only; rule 1 after `strip-binder` with Phase 36's M3 prefix
  kept; the Subject's thirteenth arm in Phase 24's fixture, want and M10 loop; `core-eq` blind
  to `m`; the seal's block marked, with its twelve spellings, held on the author call below; the four test roots and the
  `capture-fields.sh` needle; refused rows off `compile-main`'s reach; Phase 64; Phase 12
  landed first and moved in step 3.
- **Refusals:** none. Every target admits Shape A. The seal's mark is the composition design
  §5 hands to this SPEC, resolved by M9 question 6 and rule 1 together. ⚑ *The SPEC audit of
  2026-11-07: it does not resolve from those two. With rule 3 the mark refuses K2 and thins
  Phase 58's MA and MC; without it rule 1 refuses K4. Each is an asserted row of a built
  element of another track, `E258` and `E39`, so which one moves is put to the author:*
- **NEEDS-AUTHOR, the seal under a linear arrow.** Under this element's rules a sealed block
  cannot both consume a linear value bound outside it (E258's K4, M9 question 6) and hand back
  a closure its caller may use more than once (E258's K2).
  (a) Mark the block `(1 k (=>1 …))`, as step 3 writes. K4 keeps its verdict. Every arrow a
  seal returns is linear, so K2's `app` takes `(=>1 I64 I64)`, E39's C8 and C10 are respelled
  with marked arrows (`mk`'s result, C10's annotation) to stay witnesses of the row, and Phase
  58's MA and MC sets are re-pinned.
  (b) Leave the block unmarked. K2, C8 and C10 keep everything. K4 inverts to a refusal, and a
  sealed run over a linear value cannot be written until a second form of `seal` exists.
  (c) Revisit `checker-core/CK20`'s rule 3 so that a codomain which is a bound type
  variable's instance is not marked, and the result carries the mark of the `A` the caller
  writes. K2, K4, C8 and C10 all keep their verdicts, and the block's result is checked
  against `A` as written, so a closure over the captured value needs `A` written `=>1`. It is
  a design change, and it rests on the callee being parametric in `A`: a defined function
  cannot build an `A` out of its linear argument, and `seal` returns its block's result, as
  `seal-erase` places it. Argued here, proved nowhere.
  The audit recommends (c), the one option that refuses no program the tree asserts; (a) is the
  option that needs no revisit.

### Prior art

Linear Haskell meets the closure fork with the grade and no kind: its arrow binder carries the
multiplicity, a linear arrow promises its argument is consumed once when its result is
(`LINHASKTEX:707-708`), and the app rule scales the argument's usage by the arrow's
multiplicity (`LINHASKTEX:1607-1612`), both pinned under
[[records/findings]] FD-51. That is the tree's `uscale` at `kernel.chiral:1084`, the
mechanism that holds inside one body and is lost across a return because the tree's
linearity is a kind (`kernel.chiral:330`). Its answer to the return, a linear value minted
only through a continuation, is design Shape E, refused there. The containment rule this
SPEC builds (Walker, ATTAPL ch. 1; Alms, POPL 2011; System F°, TLDI 2010) is pinned nowhere
in the tree. No query was run in this stage. **Owed research, none blocking:** the published answer to
a scoped block that consumes a linear value and returns a value of the caller's type, the
shape of option (c) (§2): Rust's `std::thread::scope` takes its block as `FnOnce` and returns
the block's `T` with no qualifier taken from the block, unpinned and no query run at the
audit; the pin for
the containment rule and for a curried arrow inheriting its argument's qualifier, the
`research` run design §6 lists as needed and unrostered; and the composition of the mark with
the seal, which FD-62 names unproved (design §5, Soundness).

## 3. Change plan (ordered, commit-sized)

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]] (`docs/definitions/working-discipline.md:15-50`): build-new, test,
> promote, generations from the same blob until two consecutive agree, a non-empty check
> before every `cmp`, a stop at `C4`. A comment-only edit counts. No step touches emission:
> lowering reads no `m` and `core-eq` ignores it, so each promotion should converge at
> `C1 == C2`; a `C2 == C3` agreement is correct and is reported with sizes and the first
> differing char.

**The byte census**, used at steps 1 to 3, after E39's SPEC §3: every file under `lib/` and
`prog/` holding `^(def compile-main`, less symlinks, with the samples under `tools/test/samples/`
beside them. Each root's blob is cut once from the step's base commit and compiled under the
promoted binary before and the candidate after; a root's record is its size, its sha256 and a
refusal's first 300 characters. Every root agrees, except where a step names a mover. A root
whose source the step edits is compared from its old text under the old compiler against its
new text under the new one. The record goes in the scratchpad, its counts in the commit
message.

**The check census**, used at step 3: every `.chiral` file under `lib/` and `prog/` and every
root above, through `bin/chirality check` under the promoted binary and under the candidate.
Every target that answers OK before answers OK after, except the movers step 3 names. Any
other mover stops the build and is reported with its first diagnostic: the design's bound of 0
of 274 (design §2, census) was measured on 2026-09-30, before `E39`, `E256` and `E258`, and
K4 already falls outside it.

### Step 0: the preconditions and the baseline
- **Target:** none in the tree.
- **Check:**
  - Phase 12 is committed: `tools/test/test-floor.sh` and `prog/gate-test-floor.chiral`
    tracked, `run_phase 12` in `tools/test/run-tests.sh`, Phase 12 green with the
    `KNOWN_ACCEPT` row for `reject_partial_app_bound_omega.prog`. At `416850ec` all three are
    working-tree only. Until they land, stop and report, with nothing written.
  - Re-take every site list of §2 by grep at the base: `(t-pi `, `(v-pi `, `(c-pi `,
    `s-arr`, the seven Subject tables, Phase 24's twelve arms, and every declaration whose
    type the loader pins by `conv` or that takes a block `(1 k (=> …))`. `E259` adds three
    such blocks in the working tree (`seal-arr`, `seal-bytes`, `seal-harr`,
    `lib/memory/buf.chiral:67-69`, untracked at `416850ec`) and its loader builds `t-pi` at
    three more lines. If `E259` has landed, its blocks and their fixtures join step 3's seal
    edits on the same reasoning, and its Phase 61 rows join step 3's census movers by name.
  - Phase 12's fixtures are tracked: `tools/test/samples/punch/`, untracked at `416850ec`,
    holds R3's fixture and the reject twins Phase 12 reads.
  - Re-take the needles too: every `tools/test/*.sh` text that spells `(t-pi `, `(v-pi `,
    `(c-pi ` or `s-arr`. At the audit that is `capture-fields.sh:233-234` and, if E243's Phase
    46 has landed, `peel-index.sh:114-116`, whose ME and M1 replacement texts take the fifth
    slot in step 1 (§2, the audit's note).
  - Save the `gate-check` baseline at the base commit.
  - Rerun the seven probes of §2 on the base binary; each answers as recorded.
- **Size:** 0 lines.

### Step 1: the carrier
- **Targets and change:**
  - `lib/surface/syntax.chiral:25`: `(t-pi (q Qty) (s Seat) (dom Term) (cod Term) (m Qty))`.
  - `lib/typing/kernel.chiral:27`: `(v-pi (q Qty) (s VSeat) (dom Value) (cod Clos) (m Qty))`.
    `eval-term` (`:715`) carries `m`; `quote-val` (`:865-867`) carries it; `ub-at` (`:1389`)
    gains a slot and `sc-at` (`:1419`) carries it; the other ten kernel lines gain a pattern
    slot.
  - `lib/surface/surface.chiral`: `c-pi` gains `(m I64)` (`:61`); `build-pis` (`:144-150`)
    writes 2; `shape-of`'s pattern (`:161`); `s-arr` gains `(lin I64)` (`:37`) and `elab`'s
    arm (`:253`) passes it, unread.
  - `lib/surface/parse.chiral:451` builds `s-arr` with 0; `:537` gains a slot.
  - `lib/module/loader.chiral`: `core->term` (`:40`) maps `c-pi`'s `m` by `i->qty`;
    `seal-fixed-ty` (`:485-489`) writes `(qw)` on its five Pis; every other constructor the
    base holds writes `(qw)`.
  - `lib/lowering/upper/closconv-driver.chiral`: `term->core` (`:48`) maps `m` by
    `dqty->i`; `rewrite-ty` (`:282`) carries it. `lib/lowering/upper/closconv.chiral`: the
    thirteen `c-pi` code lines gain a slot (fourteen with the comment at `:307`), `mk-pi` (`:1097-1098`) writes 2, and `core-eq`
    (`:220-223`) leaves `m` out.
  - Pattern slots, or `m` carried where the line rebuilds a Pi:
    `lib/lowering/compile-front.chiral:100`, `:124`, `:201`, `:204`, `:208`;
    `lib/lowering/upper/seal-erase.chiral:47`, `:111`;
    `lib/lowering/upper/specialize-singleton.chiral:32`, `:53`, `:138`, `:157`, `:220`;
    `lib/surface/data.chiral:209`, `:268`; `lib/surface/pretty.chiral:122`, `:301`;
    `lib/typing/totality-check.chiral:98`; `prog/e186-capture-fields.prog:90`, `:108`,
    `:226`.
  - Test roots: `tools/test/samples/e170_conv_eta.prog:167`, the thirteen lines of
    `e170_infer_arms.prog`, and `e181_pretty.prog:69-70` write `(qw)` or gain a slot;
    `tools/test/capture-fields.sh:233-234` take the needle `((t-pi _ _ _ _ _) (some (nt-word)))`.
- **Reads `m`:** nothing. Every Pi is at `qw`.
- **Check:** promotion, `C1 == C2`; the byte census agrees on every root; the suite matches
  step 0's baseline.
- **Size:** M, about 70 lines over 14 files under `lib/` and `prog/`, and about 20 over 4
  test files. Commit 1.

### Step 2: the spelling, the printer and rule 4
- **Targets and change:**
  - `lib/surface/parse.chiral`: `parse-list` gains the heads `->1` and `=>1` beside `->` and
    `=>` (`:183-184`); `parse-arrow`, `parse-arrow2` and `parse-arrow-go` and their declares
    (`:148-149`) take `lin` and build `s-arr` with it (`:451`). `(->1 (row …) …)` answers the
    existing `-> takes no row item`.
  - `lib/surface/surface.chiral`: `elab-arr` passes `lin` to `build-pis`, which writes it as
    the outermost `c-pi`'s `m` and 2 on every inner one.
  - `lib/surface/pretty.chiral`: `pp-term`'s `t-pi` arm prints its head as `(pp-seat s)`
    followed by `1` when `m` is `q1`, so `(->1 (1 x0 I64) Str)` and `(=>1 (w x0 I64) x0)`;
    every unmarked arrow prints as today.
  - `lib/typing/kernel.chiral`: rule 4. `conv-struct`'s `v-pi` arm (`:777-787`) and
    `subtype`'s (`:916-927`) each add `(qeq m m2)` beside `(qeq q q2)`, written so each
    needle of §4's M4 and M5 occurs once in the file.
  - The gate's first rows: `prog/gate-closure-linear.chiral`, new, on
    `lib/evidence/gate-judge.chiral` after `prog/gate-linear-record.chiral`;
    `tools/test/closure-linear.sh`, new, its front end after `tools/test/linear-record.sh`;
    `tools/test/samples/e260/r5_conv_mark.prog` and `pp.prog`, new; rows R5 and PP and
    mutants M5 and M6 of §4. `tools/test/run-tests.sh` gains, after the last phase line,
    `run_phase 64 "a closure over a linear value is linear (E260)" closure-linear.sh`.
    `registration.sh` reads the new script, and a move of its reach census is recorded with
    `--record`.
- **Check:** promotion, `C1 == C2`; the byte census agrees on every root, since no root
  writes a mark; Phase 64 green with M5 and M6 pinned; the suite otherwise as the baseline.
- **Size:** M, about 30 lines of compiler source in 4 files, about 120 of gate. Commit 2.

### Step 3: the rules, the Subject, the seal's mark, Phase 12's move
- **Targets and change:**
  - `lib/typing/kernel.chiral`:
    - rule 2: `is-linear` (`:335-340`) gains `((v-pi q s d c m) (qeq m (q1)))` above `_`.
    - rule 3: `mark-pi`, a `v-pi` with its `m` set to `(q1)` and any other value as it is,
      and `spine-mark sig dom m v`, `mark-pi v` when `(or (qeq m (q1)) (is-linear sig dom))`
      and `v` otherwise. `check-body`'s `t-lam` arm checks the body against
      `(spine-mark sig dom m (clos-apply cod (fresh (ctx-len c))))`, the text after ` b` on
      the line Phase 36's M3 patches; `infer-app2` returns
      `(spine-mark sig dom m (clos-apply cod av))` at `:1084`.
    - rule 1: `captures-linear? sig c u`, true when some binder of `c` at index `ix` has
      `is-linear` of its type and a non-`q0` usage at position `len - 1 - ix` of `u`.
      `check-body`'s arm takes `strip-binder`'s `ck-ok u`, and when `m` is not `q1` and
      `captures-linear?` holds, answers `(ck-err (r-linear (subj-lam-capture) m))`.
  - `lib/typing/diag.chiral`: `(subj-lam-capture)` after `(subj-lam-binder)` in `Subject`,
    a row in each of the seven tables (name `""`, tag `"lam-capture"`, and the rows of
    `subj-lam-binder` elsewhere, each head padded as its table pads them, since M10 builds
    its needle at column 21, `tools/test/arity.sh:495`, `:501`), and `dg-linear-msg`'s arm: `a closure captures a linear
    value into an arrow at quantity <q> -- an arrow that holds one is written ->1 or =>1`.
    The `jg-seal-type` sentence (`:477`) spells the block `(1 k (=>1 …))`.
  - Phase 24: `tools/test/samples/e182_arity.prog` gains `(ar-say (subj-lam-capture))`,
    `tools/test/arity.sh` gains a thirteenth `arguments,` in `G3_WANT` (`:264`) and
    `"(subj-lam-capture)"` in M10's loop (`:498-500`), its counts and comments to thirteen.
  - The seal's mark: `loader.chiral`'s `seal-fixed-ty` sets `(q1)` on the block's outermost
    Pi, the `Region` one (`:488`); `lib/memory/seal.chiral:18` and the nine test
    declarations write `(1 k (=>1 (row (st s) e) (0 s Region) Unit A))`:
    `tools/test/samples/e258/d1_own_row.prog:5`, `d2_pure_arrow.prog:5`,
    `d3_type_binder.prog:5` (each keeping the one difference it tests), `u_unit_field.prog:5`,
    `v_variable_block.prog:6`'s `run`; `tools/test/samples/e39/c08_seal_escape.prog:8`,
    `c09_seal_pure.prog:5`, `c10_seal_annotated.prog:5`, and the string at `holds.prog:27`.
    `prog/gate-seal.chiral:157`'s `gsl-type` takes the new sentence. E39's corpus record
    re-records the four `e39` rows with `effect-row.sh --record`, whose blobs move with their
    verdicts kept, and the commit says so.
  - Phase 12: `tools/test/samples/punch/reject_partial_app_bound_omega.prog` moves to
    `tools/test/samples/e260_reject_partial_app_bound_omega.prog`, inside the reject glob and
    outside the punch one (`tools/test/test-floor.sh:43-44`), with the header line
    ``; want: exit 1, `load: let binds a linear value at quantity omega` ``; its
    `KNOWN_ACCEPT` row (`prog/gate-test-floor.chiral:229`) goes, and
    `tools/test/samples/punch/README.md`'s entry for it, if it lists one.
  - Phase 64's remaining rows R1 to R4 and A1 to A3, and mutants M1 to M4 and M7 of §4,
    with their samples under `tools/test/samples/e260/`. Each needle of M1 to M3 and M7
    occurs once in its file, as step 2 writes M4's and M5's; M7's is the block Pi's `m` in
    `seal-fixed-ty`.
  - ⚑ *Held by the SPEC audit, 2026-11-07:* the seal's mark and the rows it moves follow the
    author's answer to §2's NEEDS-AUTHOR. Under (a) this step also edits K2, C8 and C10 and
    re-pins Phase 58's MA and MC; under (b) it drops the seal's mark and inverts K4; under (c)
    a `revisit` of the design lands first and `spine-mark` changes with it.
- **This is the last build step, and Phase 12's move rides in it.** The promotion that makes
  the fixture refuse is the one that reddens its `KNOWN_ACCEPT` row
  (`prog/gate-test-floor.chiral:340-341`), so a later commit would leave the suite red between
  two commits.
- **Check:** promotion, `C1 == C2`. The byte census agrees on every root except the movers it
  names: the moved fixture, compiled before and refused after; the nine edited seal samples,
  compared old text under old compiler against new text under new, each with its verdict
  and ELF kept. The check census moves the fixture alone. ⚑ *The audit adds K2, C8 and C10
  to the movers to be named, as the author call settles them (§2).* Phases 12, 24, 36, 58 and 60 green,
  Phase 60's K4 and V rows on their pins; Phase 64 green with all seven mutants pinned.
- **Size:** L, about 95 lines of compiler source in 4 files (`kernel` about 45, `diag` about
  15, `loader` 1, `seal` 1), about 25 lines over 15 test files, and about 130 of gate.
  Commit 3.

### Step 4: the tree reads the change
- **Target:** `docs/elements/ledger.md:513` to `built`, Phase 64 named, its check rewritten
  to §4's rows and seven mutants; the roster row `checker-core/CK20`
  (`docs/arcs/checker-core-arc.md:220`) to `built`; `docs/definitions/status-ledger.md`,
  E260's rung; PRB-101's `state:` and `owner:` lines in `records/lenses/problems.md`, edited
  in place with no line added, naming E260 for the closure half and `checker-core/CK35` for
  the rest; a row appended at the end of `records/checker-core.md` with the three censuses'
  counts.
- **Size:** S, docs only. Commit 4.

**Totals:** four commits, three promotions. Compiler source: about 195 lines over 17 files,
the 12 of the design's 13 that hold the Pi (`terms.chiral` out), `surface.chiral`,
`closconv.chiral`, `diag.chiral`, `lib/memory/seal.chiral` and the judge
`prog/gate-closure-linear.chiral`. Tests: `closure-linear.sh` and `run-tests.sh` new and
edited, `capture-fields.sh`, `arity.sh` and `prog/gate-seal.chiral`'s pin moved,
`prog/gate-test-floor.chiral`'s row removed, 14 samples edited or moved and about 10 new.
Against design §6's 14 files and 230 lines: Core's `c-pi`, the seal's mark and the pins
it moves, Phase 24's thirteenth arm and the four Pi-building test roots are what the
outlines did not show (§2).

## 4. Conformance gate

- **Baseline:** the `gate-check` baseline saved at step 0, Phase 12 green with the fixture
  `KNOWN_ACCEPT`. `tools/test/closure-linear.sh` and `prog/gate-closure-linear.chiral`
  absent.
- **Expected:** Phase 64 green on one line, every row `ok`, every mutant's red set as pinned.
  Phase 12 green with `e260_reject_partial_app_bound_omega.prog` in its reject group on its
  `; want:` line. Phase 24 at thirteen Subject arms. Phases 18, 36, 58 and 60 green, Phase
  60's K4 at exit 5. Every other phase as the baseline.
- **Named phase:** 64,
  `run_phase 64 "a closure over a linear value is linear (E260)" closure-linear.sh`.
- **Form:** every verdict is a row of `prog/gate-closure-linear.chiral`, built by
  `judge_build` with the promoted binary and run as the front end's last command
  (`records/author-calls.md:546`). The front end resolves each sample into a blob, appends
  `(def compile-main (=> I64 I64) (lam (n) 0))` to those that hold none, builds the mutant
  compilers, and hands the judge their paths as lines. The judge compiles each blob as a
  child and reads exit and stderr, or runs the ELF and reads exit and stdout. A refused row
  holds its judged defs off `compile-main`'s reach (§2), so a mutant that loses the refusal
  turns it into `compiled`. The samples import `prelude/prelude` alone and declare
  `(porttype Backend)`, `backend-open` and `backend-close` locally, except R3, which imports
  `ports/ports` as the fixture does, and A3, which imports `memory/seal`.

| row | form | verdict |
|---|---|---|
| R1 | PRB-101's own: `mk : (=> (1 b Backend) (=> I64 Unit))` returning `(lam (x) (backend-close b))`; `twice : (=> (=> I64 Unit) I64)` applying its argument twice; a def running `(twice (mk (backend-open "http://h:1")))` | refused, `load: type mismatch` (rule 4 at `subtype`: the argument is `(=>1 I64 Unit)` by rule 3) |
| R2 | CK-05's `mk2 : (=> I64 (=> I64 Unit))`, `(lam (n) (let ((1 b (backend-open "x"))) (lam (x) (backend-close b))))` | refused, `load: a closure captures a linear value` (rule 1) |
| R3 | `tools/test/samples/e260_reject_partial_app_bound_omega.prog`, `(cl2 (adopt-fd 5))` bound at an ω let and applied twice | refused, `load: let binds a linear value at quantity omega` (rule 3 marks the partial application, rule 2 refuses the ω binder) |
| R4 | the parameter case: `call1 : (=> (1 f (=> I64 Unit)) Unit)`; `(def r4 (=> (1 b Backend) Unit) (lam (b) (call1 (lam (x) (backend-close b)))))` | refused, `load: a closure captures a linear value` (rule 1) |
| R5 | `(data Tag ((A (type 0))) (tag))`; `(def r5 (-> (Tag (->1 I64 I64)) (Tag (-> I64 I64))) (lam (t) t))` | refused, `load: type mismatch` (rule 4 at `conv-struct`, reached through `conv-spine`) |
| A1 | the in-body single use through a marked parameter: `(data Lin () (lin (1 v I64)))`; `call1 : (=> (1 f (=>1 I64 I64)) I64)`, `(lam (f) (f 41))`; `compile-main` running `(let ((1 l (lin 1))) (call1 (lam (x) (case l ((lin v) (+ x v))))))` | compiles, runs, exits 42 |
| A2 | a curried spine over a linear first parameter: `cl : (=> (1 l Lin) I64 I64)`, `(lam (l n) (case l ((lin v) (+ v n))))`; `compile-main` running `(cl (lin 2) 40)` | compiles, runs, exits 42 |
| A3 | `tools/test/samples/e258/k4_linear.prog`, a sealed block capturing a linear `Lin` | compiles, runs, exits 5 |
| PP | `tools/test/samples/e260/pp.prog`, importing `surface/pretty`, prints three terms at width 10^6 by `pp-term-doc`: `(t-pi (q1) (seat (t-row false nil nil)) (t-primty "I64") (t-primty "Str") (q1))`, the same at `(qw)`, and `(t-pi (qw) (seat (t-row true nil nil)) (t-primty "I64") (t-var 0) (q1))` | stdout `(->1 (1 x0 I64) Str)`, `(-> (1 x0 I64) Str)`, `(=>1 (w x0 I64) x0)`, one per line, hand-derived from Phase 18's goldens `w6-03` and `w6-04` (`tools/test/pretty.sh:169-170`) |

**The mutants.** Each is a literal patch to a scratch `lib/`, its edit refused unless the
needle occurs once and the file changed (`tools/test/linear-record.sh:49-57`). M1 to M5 and
M7 are compilers built from `prog/compiler.prog` over the scratch `lib/` and run over every
row; M6 is a library mutant, `pp.prog` resolved over the scratch `lib/` and built with the
base compiler, so it reaches row PP alone. The judge asserts each mutant's source differs from
the base, runs M0 of the table, built by the mutants' own path, green on every row, and pins each mutant's FULL red set.
The first green run records each set; a recorded set that differs from the prediction below
is reported with each row's cause before it is pinned. A mutant whose red set is empty fails
the phase.

| mutant | rule | patch | predicted red set |
|---|---|---|---|
| M0 | the base | none: a compiler built from `prog/compiler.prog` over an unedited scratch `lib/` by M1's path, and `pp.prog` resolved over the same scratch `lib/` | empty: every row on its verdict, and each of M1 to M7 handed in once |
| M1 | 1 | `captures-linear?`'s body answers `false` | R2, R4: each compiles |
| M2 | 2 | `is-linear`'s `v-pi` arm removed | R3: compiles |
| M3 | 3 | `spine-mark`'s body answers `v`, which removes the rule at both sites | A2: refused at the capture. R1, R3: `mk`'s and `cl2`'s bodies refused at the capture, so their needles go missing. A3: the block's inner lam checks against the unmarked `Unit` Pi and is refused at the capture |
| M4 | 4 | `(qeq m m2)` removed from `subtype`'s `v-pi` arm | R1: compiles |
| M5 | 4 | `(qeq m m2)` removed from `conv-struct`'s `v-pi` arm | R5: compiles |
| M6 | printer | `pp-term`'s `t-pi` head ignores `m` | PP: the first and third lines lose their `1` |
| M7 | the seal | `seal-fixed-ty`'s block Pi back to `(qw)` | A3: `load: seal must be declared at its fixed type` |

- **Done when:** Phase 64 is green with M0 to M7 pinned and each red set as predicted or
  reported, Phase 12 reads the moved fixture refused on its `; want:` line, Phase 24 reads
  thirteen arms, Phases 18, 36, 58 and 60 are green, the registration witness is green, the
  suite matches the step 0 baseline elsewhere, and steps 1 to 3 each recorded a byte census
  that agrees on every root outside its named movers.

## 5. Residue and links

- **Deliberately unbuilt:** a linearity for the type variable, so the two no-closure punch
  fixtures, `mk` dropping `(gen unit)`, a capture of an `A`-typed variable inside the body
  that binds `A`, and a marked closure dropped through `drop`, `checker-core/CK35`
  (`docs/arcs/checker-core-arc.md:235`, its default the open call at
  `records/author-calls.md:756`). Their two `KNOWN_ACCEPT` rows keep naming PRB-101
  (`prog/gate-test-floor.chiral:233-234`), whose no-closure half `CK35` holds with PRB-127;
  `CK35`'s design re-attributes them. A written `=>1` on a codomain rule 3 marks anyway, as
  `(=> (1 b Backend) (=>1 I64 Unit))`, is a type `conv` tells apart from the bare spelling
  (§2); it fails closed, no site writes it, and eta converts. Marked arrows in `E259`'s
  buffer blocks, if `E259` lands after this build, are `E259`'s (step 0).
- **Owed outside this SPEC:** a `revisit` of `E82`'s SPEC, whose `scope` takes its block at
  quantity 1 (`docs/elements/specs/E82-alloc-region-named-scope-reset-SPEC.md`, the design's
  §10 AMEND) and refuses a block over a linear value under rule 1 unless its type is marked;
  `doc-audit`s of [[banks/capability]] shard B.3, whose sentence at `docs/banks/capability.md:150`
  holds through a returned closure once this builds and through a type variable once `CK35`
  does; of `docs/examples/E39-effect-row.md:157-159`, whose `handle-div` parameter is the
  parameter case and takes `=>1`; and of the seal's spelled type in `E258`'s SPEC and
  `docs/arcs/parts/memory-discipline-M9.md`. The `research` run for the containment rule's pin
  (§2, prior art).
- **Follow-on:** `checker-core/CK35`.
- **Related:** [[arcs/parts/checker-core-CK20]], [[arcs/checker-core-arc]],
  [[records/checker-core]] CK-05 and CK-11, `records/lenses/problems.md` PRB-101 and PRB-127,
  [[records/author-calls]] `:538`, `:546`, `:756`, [[records/findings]] FD-51 and FD-62,
  `E159`, `E242`, `E39`, `E256`, `E258`, `E259`, `E82`, [[working-discipline]].
