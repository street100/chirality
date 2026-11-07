---
element: E260
slug: closure-linear
title: **A closure over a linear value is linear**
design: arcs/parts/checker-core-CK20.md
status: audited
updated: 2026-11-07
---

# E260 SPEC: **A closure over a linear value is linear**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/checker-core-CK20.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

⚑ *This SPEC was `blocked` on one author call, the seal under a linear arrow, from its audit
of 2026-11-07 until the call dissolved the same day: [[decisions/decision-seal-block-mark]],
option (f), `settled` after its check (`records/author-calls.md:757`, FD-158). Rule 3 is now the
mark formed with the arrow (design §5), the seal keeps one form whose block is marked on both
its Pis, and K2, K4, C8 and C10 keep their text and verdicts. Step 3 carries it.*

## 1. Deliverable

- **After this runs:** the Pi carries a multiplicity `m`, written `->1` or `=>1` on the
  arrow head; a lam whose captured usage touches a linear binder checks only against an arrow
  at `m = 1`; `is-linear` answers true for such an arrow; `conv` and `subtype` compare `m`;
  and a Pi formed between two written binders after a linear one, or inside an arrow written
  `->1` or `=>1`, is marked with the arrow, while a codomain written as its own arrow keeps its
  written mark. ⚑ *This read "the codomain arrow after a linear argument, or after a marked
  arrow, is marked where `check-body` and `infer-app2` instantiate it" until 2026-11-07.*
  PRB-101's own probe, CK-05's `mk2`,
  `reject_partial_app_bound_omega.prog` and the parameter case are refused at load, each on
  its own text, under Phase 64; the in-body single use through a `=>1` parameter, a curried
  spine over a linear first parameter, and E258's sealed block over a linear value compile
  and run.
- **Chosen shape:** Shape A, a multiplicity on the arrow (design §5, "Chosen"), with the four
  rules of design §5, rule 3 as [[decisions/decision-seal-block-mark]] amended it, and the spelling ruled at `records/author-calls.md:538`, *"(a) ->1 and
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
its mutants ME and M1 (`:114-116`); step 0 takes it.* ⚑ *At the re-audit (2026-11-07, HEAD
`818fea6c`) `E259` step 1 is committed (`4171db0c`) and every `lib/` file cited here is clean
in the working tree, so every `loader.chiral`, `diag.chiral` and `seal-erase.chiral` line below
is HEAD's and was re-read there. Phase 12 and its punch fixtures are committed (`a5915f04`). `peel-index.sh`
is still untracked and its `run_phase 46` is still a working-tree line of `run-tests.sh`.*

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| the Pi census, design §4 and §6: 48 lines over 13 files, 41 `(t-pi ` and 9 `(v-pi ` | every line is a pattern or constructor of the one `Term` and the one `Value` | the 48 lines reproduce at HEAD. Three are `lib/surface/terms.chiral:19`, `:34`, `:59`, which declare and walk a second, two-field `Term` of E13's (`terms.chiral:15-20`) that no file imports; `lib/surface/syntax.chiral:8` is a comment; `lib/typing/kernel.chiral:27` declares `v-pi` | constrains: 44 lines over 12 files change, `terms.chiral` keeps its own `t-pi` |
| Core's Pi, `c-pi`, `lib/surface/surface.chiral:61` | the spelling is "about 15 lines in `parse-arrow` and the elaborator" (design §6) | the elaborator builds Core, and Core's Pi `(c-pi (q I64) (eff Core) (bname Str) (dom Core) (cod Core))` has no room for `m`; `core->term` builds `t-pi` from it (`lib/module/loader.chiral:40`). `(c-pi ` is written on 20 code lines over 4 files: `surface.chiral:61`, `:149-150`, `:161`; `loader.chiral:40`; `lib/lowering/upper/closconv-driver.chiral:48`, `:282`; `lib/lowering/upper/closconv.chiral:72`, `:158`, `:220-221`, `:314`, `:321`, `:331`, `:337`, `:459`, `:483`, `:510`, `:1097-1098` | constrains: `c-pi` gains `(m I64)`, 20 lines in 4 files, two of them (`surface.chiral`, `closconv.chiral`) outside the design's 13 |
| the surface arrow, `s-arr`, `surface.chiral:37` | `parse-arrow` reads the head | `s-arr` carries `proc I64` and a row; `parse-arrow`, `parse-arrow2` and `parse-arrow-go` thread `proc` (`lib/surface/parse.chiral:148-149`, `:425-451`), and `parse-list` dispatches `->` and `=>` by name (`:183-184`). The reader lexes `->1` as one symbol, since only `-?[0-9]+` is an integer (`lib/surface/sexp.chiral:117-124`); the live binary answers `load: unknown name =>1` for it (probe below) | constrains: two heads, and `s-arr` gains `(lin I64)` threaded through the three functions, 3 `s-arr` lines and about 8 in `parse` |
| which Pi of a multi-binder arrow carries `m` | the quantity sits "on the arrow head" (design ruling 4) | `build-pis` puts the row on the innermost Pi and the empty row on the others (`surface.chiral:144-150`). The value an arrow types is its outermost Pi | constrains: `->1` and `=>1` set `m` on every Pi of the chain `build-pis` builds, and every Pi it builds after a linear binder takes `q1`, each later one as well as the next (design §5, rule 3). `open-stream : (=> (1 s Sock) Str Str I64 Str Bytes ChatStream)` (`lib/protocol/http.chiral:761`) is filled by one six-binder lam whose innermost body uses `s`, so each of its five inner Pis must be marked or rule 1 refuses it; a partial application past the second argument still holds `s`. A codomain written as its own arrow keeps its own head's mark. `(=> (1 b Backend) (=>1 I64 Unit))` and `(=> (1 b Backend) I64 Unit)` carry one mark on their inner Pi and differ, as before this element, by where the row sits. ⚑ *This cell read "`->1` and `=>1` set `m` on the outermost Pi of the chain; rule 3 carries it inward at introduction and elimination. A written `=>1` on a codomain that rule 3 would mark anyway makes a type `conv` tells apart from the bare one" until 2026-11-07, [[decisions/decision-seal-block-mark]]* |
| rule 3's site, `build-pis`, `lib/surface/surface.chiral:145-150` | a Pi formed after a linear binder is marked with the arrow, the linear names handed to the elaborator (rule 3) | `elab-arr` hands `build-pis` the binders, the codomain and the row, and its `sig` is an `SEnv` (`surface.chiral:307-315`) whose six tables say nothing of linearity (`:90-96`). `is-linear` reads `sig-latoms` and `sig-ldatas` of the kernel's `Sig` (`kernel.chiral:247-248`, `:338-339`), and `ty-result-linear` reads the same two off syntax (`:384-389`). The driver threads the `Sig` beside the `SEnv` (`SrcSt`, `lib/surface/parse.chiral:499`). `conv` and `subtype` take no `Sig` (`kernel.chiral:767-771`, `:906`) | constrains: `SEnv` gains a seventh table, the linear names; `core-linear`, the Core twin of `is-linear`, answers true for a `c-primty` or `c-tcon` named there and for a `c-pi` at `m` = 1, and false for a variable and anything else. One merged list reads as the two do, since the elaborator resolves a name in the atoms table before the data table (`surface.chiral:186-190`), so a registered atom never elaborates to `c-tcon`. The 13 `(senv ` lines over `surface.chiral` and `parse.chiral` take the slot. **When the table is filled.** `load-source` installs every porttype first, then the whole data group, then walks the other forms in order (`parse.chiral:1524-1547`). The three sites that register a linear name are in the first two phases: `load-atom` (`loader.chiral:670`, from `handle-porttype`, `parse.chiral:784`), the indexed porttype (`parse.chiral:794`) and `grp-register` (`loader.chiral:746`, inside `load-data-group`). So a data type or porttype declared below a def in the same source is registered before that def's arrow forms, and the table is constant through the third phase: it is set once there, from `sig1` at `:1547`. The data group's own field types are elaborated by `elab-all-data` (`:1530`) before `load-data-group` runs `grp-register`, so a field arrow over a binder of a data type that is linear by a `1` field would form unmarked, and one spelling would be two types, marked in a def and unmarked in a field. The driver closes that: it elaborates the group once, takes the names `dctors-q1?` accepts (`loader.chiral:738`, `grp-register`'s own test), and elaborates again with the table set to `sigpt`'s `sig-latoms` and `sig-ldatas` and those names. No data field in `lib/` or `prog/` writes an arrow with a `1` binder (audit scan, 2026-11-07), so the second pass moves no root. The mark is in the type, so rule 4 compares it and nothing is set at instantiation. ⚑ *This cell read "set from the `Sig` after each form loads … A name the `Sig` registers after the form that writes it reads unmarked, and rule 1 refuses the lam at that Pi, so it fails closed" until the re-audit of 2026-11-07, which found no such name for a def and the field case above.* ⚑ *This row read "rule 3 inside `conv` and `subtype` … agrees: rule 3 sits at the two sites the design names and in neither comparison. `mk`'s declared `(=> (1 b Backend) (=> I64 Unit))` stays one type with itself" until 2026-11-07, [[decisions/decision-seal-block-mark]]. `mk` is now refused at its own lam (§4, R1)* |
| rule 1's site, `check-body`, `kernel.chiral:1138-1145` | after `strip-binder`, read the captured usage against the binders' types | the arm returns `(strip-binder ub qp)` (`:1143`), whose `ck-ok` holds the usage over `c`, oldest first (`:671-674`, the `u-one` convention at `:621-624`); `c` holds each binder's type (`Ctx`, `:421`). Phase 36's M3 patches the literal prefix `(case (check sig (ctx-bind qp dom c) (clos-apply (vseat-row s) (fresh (ctx-len c))) b` (`tools/test/membrane.sh:247-249`) | constrains: a helper walks `c` beside the usage; the rule runs after `strip-binder` succeeds, so every binder-audit refusal keeps its text; the line Phase 36's M3 patches is not edited. ⚑ *This read "the new codomain text goes after ` b` and that prefix stays byte-identical" until 2026-11-07; rule 3 no longer edits `check-body`* |
| the codomain at `infer-app2`, `kernel.chiral:1074-1086` | the codomain's mark read off its instance | `(tc-ok (clos-apply cod av) …)` at `:1084` | agrees, with no edit: the instance carries the mark its Pi was formed with. ⚑ *This row named `infer-app2` rule 3's elimination site until 2026-11-07. Deriving the mark there for a type variable's domain is that half under another name and is `checker-core/CK35`'s (design §5, Scope)* |
| `is-linear`, `kernel.chiral:335-340` | a `v-pi` arm reading `m` | `_ false` ends the case (`:340`); `linear-binder-bad` (`:370-371`), `ctor-field-types` (`:1223`) and the loader's `linear-bad?` (`lib/module/loader.chiral:674`) all call it | agrees: one arm reaches all four |
| rule 4's two sites, `kernel.chiral:779`, `:918` | `qeq` beside `q` in both | `conv-struct`'s arm at `:777-787`, `subtype`'s at `:916-927`; `subsume` reaches only `subtype` (`:1160-1170`) | agrees |
| the Subject, `lib/typing/diag.chiral:80-92` | one arm and seven table rows (design §6) | seven exhaustive tables end in `(subj-field-binder)`: `:180`, `:197`, `:359`, `:371`, `:397`, `:428`, `:503`. Phase 24 enumerates "ALL TWELVE `Subject` arms" in `tools/test/samples/e182_arity.prog:59-70` and `tools/test/arity.sh:240-264`, its want at `:264`, and its M10 loop over eleven arm heads at `:491-516` | constrains: the thirteenth arm owes a sentence in the fixture, an entry in `G3_WANT`, and an arm head in M10's loop, in the commit that adds it |
| the refusal's text | `(r-linear (subj-lam-capture) m)` | `dg-linear-msg` renders `r-linear` by subject (`diag.chiral:385-407`, reached from `dg-msg`'s `r-linear` arm at `:337`), and the compile path prints `load: ` and `dg-msg` (`lib/lowering/compile-front.chiral:514`) | agrees: the text is the new arm of `dg-linear-msg` |
| the printer, `lib/surface/pretty.chiral:247-248`, `:301-308` | one case | `pp-seat` picks `->` or `=>` and `pp-term`'s `t-pi` arm prints it as the form head | agrees: the head gains `1` when `m` is `q1`. `load: type mismatch` prints no type (`compile-front.chiral:514`), so the printer is read by a row of its own (§4, PP) |
| `core-eq`, `closconv.chiral:220-223` | none | E256's one closure sum keys capture instances by `core-eq`, which compares `q` and the row's projection | constrains: `core-eq` does not compare `m`. A mark has no runtime content, and a family split by it would put a marked and an unmarked closure of one representation in two sums, the dispatch mismatch E39's SPEC §2 records for rows |
| the sealed block, `lib/memory/seal.chiral:18`, `loader.chiral:484-492` | "a seal over a marked arrow is the composition FD-62 names, and it falls to this row's SPEC" (design §5, Soundness) | the seal's type is pinned by `conv` against `seal-fixed-ty` (`loader.chiral:631`); its block is `(1 k (=> (row (st s) e) (0 s Region) Unit A))`, unmarked. Phase 60's K4 compiles a block that captures a linear `Lin` and runs to 5 (`tools/test/samples/e258/k4_linear.prog:10`, `prog/gate-seal.chiral:178`), and M9 resolved the block at quantity 1 because "a run holding a linear `Fd` needs it" (`docs/arcs/parts/memory-discipline-M9.md:201`). Under rule 1 that block is the parameter case: K4 is refused | constrains: the seal's fixed type marks both block Pis, the `Region` one (`loader.chiral:488`) and the `Unit` one (`:489`), and the declaration spells the block `(1 k (=>1 (row (st s) e) (0 s Region) Unit A))`, whose head marks both (rule 3). K4's block `(lam (s u) …)` is two nested lams (`surface.chiral:135`) and each captures `l`, so rule 1 needs each Pi marked. The block runs once (`seal-erase` places the body once, M9 question 6), so the mark states what the block already is, and K4 keeps its verdict. A block that captures nothing linear checks at the marked arrow too, since rule 1 refuses only a capture into an unmarked one. Twelve other sites spell the seal's type and move with it: `seal.chiral:18`, the `jg-seal-type` sentence, Phase 60's pin of it and nine test declarations (step 3). ⚑ *This cell marked the outermost Pi alone, with rule 3 carrying the mark inward, and was held on an author call by the SPEC audit of 2026-11-07, until [[decisions/decision-seal-block-mark]] settled option (f) the same day with this correction, its note's first* |
| the seal's result | none | the seal's last binder is `k` and its result is `A` (`seal.chiral:18`) | agrees: `A` is the caller's, with no mark from the block, the shape of Alms's `Thread.fork` (ALMSLONG:912-914) and Rust's `std::thread::scope` (RUSTSCOPE:1-2) under FD-158. No Pi of the seal's spine follows `k`, so rule 3 marks nothing in `A`. Phase 60's K2 hands `(seal (=> I64 I64) …)` to `app : (=> (=> I64 I64) I64 I64)` and exits 42 (`tools/test/samples/e258/k2_closure_leaves.prog:9-10`, `prog/gate-seal.chiral:176`). Phase 58's C8 and C10 return an unmarked `(=> I64 I64)` into an unmarked `A`, so the row alone refuses them (`prog/gate-effect-row.chiral:233`, `:235`) and E39's MA and MC keep their pinned sets (`:480`, `:482`). A block that returns a closure over the linear value it captured needs `A` written `=>1`. No root under `lib/` or `prog/` calls `seal` (`git grep '(seal '` at `416850ec`: the pass and two judges). ⚑ *This cell read that rule 3 marks every arrow a seal returns, and the SPEC audit of 2026-11-07 found K2 refused by rule 4 and C8 and C10 out of MA's and MC's sets under it, until [[decisions/decision-seal-block-mark]] replaced rule 3 the same day* |
| the test roots | none | `tools/test/samples/e170_conv_eta.prog:167`, `e170_infer_arms.prog` (13 lines from `:103` to `:598`), `e181_pretty.prog:69-70` and `prog/e186-capture-fields.prog:90`, `:108`, `:226` build or match `t-pi` and `v-pi` at four fields; Phase 12 builds the two `e170` roots (`tools/test/test-floor.sh:41-42`, working tree), Phase 18 the third (`tools/test/pretty.sh:64`). `tools/test/capture-fields.sh:233-234` patches the text `((t-pi _ _ _ _) (some (nt-word)))` of `compile-front.chiral:100` | constrains: step 1 edits all five, and the `capture-fields.sh` needle moves with the line it patches |
| the gate's form, `records/author-calls.md:546` | a phase script and a native judge, after `tools/test/linear-record.sh` over `prog/gate-linear-record.chiral` | that pair: the front end builds blobs and mutant compilers and hands paths on stdin, the judge runs each through `gj-run` and reads exit and stderr (`tools/test/linear-record.sh:1-26`, `:90-114`; `prog/gate-linear-record.chiral:1-30`) | agrees |
| unreached defs | refusals read at load | a def `compile-main` never calls is judged by the loader and dropped by lowering: `mk2`, which the live `check` refuses at lowering when reached (`records/checker-core.md:63`), checks OK when unreached (probe below) | constrains: refused rows hold their judged defs off `compile-main`'s reach, so a rule's mutant flips the row to `compiled` |
| the phase number, `tools/test/run-tests.sh:406-413` | a new phase | 59 is `E257`'s, 60 `E258`'s, 61 `E259`'s, 62 `E262`'s, 63 `E82`'s, 65 `E263`'s (their SPECs; 60 and 61 are registered, at `:412-413`); `grep -rn 'Phase 64'` over `docs`, `records`, `tools`, `.planning`, `lib` and `prog` finds nothing | constrains: Phase 64, `tools/test/closure-linear.sh` and `prog/gate-closure-linear.chiral`, both names free |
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
  `c-pi`'s field over 20 lines in 4 files and `s-arr`'s over 3; the mark on every Pi of a
  marked chain and on every Pi after a linear binder; rule 3 at `build-pis`, with the linear names
  in `SEnv`; rule 1 after `strip-binder`, the line Phase 36's M3 patches unedited; the
  Subject's thirteenth arm in Phase 24's fixture, want and M10 loop; `core-eq` blind to `m`;
  the seal's two block Pis marked, with its twelve spellings; `mux-step`'s codomain written
  `=>1` (design §2, census of 2026-11-07); the four test roots and the `capture-fields.sh`
  needle; refused rows off `compile-main`'s reach; Phase 64; Phase 12 landed first and moved
  in step 3. ⚑ *This read "the mark on the outermost Pi; rule 3 at the two named sites only"
  and the seal's block "held on the author call below" until 2026-11-07.*
- **Refusals:** none. Every target admits Shape A. The seal's mark is the composition design
  §5 hands to this SPEC. ⚑ *The SPEC audit of 2026-11-07 found it did not resolve under rule 3
  as first designed: marked, K2 was refused and Phase 58's MA and MC thinned; unmarked, rule 1
  refused K4. It went to the author with options (a) to (c), kept at
  `records/author-calls.md:757`, and dissolved the same day to
  [[decisions/decision-seal-block-mark]] (f): rule 3 replaced by the mark formed with the arrow,
  and one seal whose block is marked on both its Pis. K2, K4, C8 and C10 keep their text and
  verdicts.*

### Prior art

Linear Haskell meets the closure fork with the grade and no kind: its arrow binder carries the
multiplicity, a linear arrow promises its argument is consumed once when its result is
(`LINHASKTEX:707-708`), and the app rule scales the argument's usage by the arrow's
multiplicity (`LINHASKTEX:1607-1612`), both pinned under
[[records/findings]] FD-51. That is the tree's `uscale` at `kernel.chiral:1084`, the
mechanism that holds inside one body and is lost across a return because the tree's
linearity is a kind (`kernel.chiral:330`). Its answer to the return, a linear value minted
only through a continuation, is design Shape E, refused there. The containment rule this
SPEC builds is pinned under FD-158 (`records/findings.md:5226-5245`): Walker's T-Abs
(WALKERSUB:319), F°'s T-LAM (FDEGTLDI:361-364) and Alms's T-Abs (ALMSLONG:1107-1110) refuse an
unrestricted closure over a linear variable, which is rule 1, and Alms reads a curried arrow's
qualifier off what its inner closure captures (`K`, ALMSLONG:517-518; T-Abs_alg,
ALMSLONG:1246), which is rule 3. No surveyed system marks a codomain for its domain's sake
(`records/findings.md:5240`, 6(d)). The scoped block that consumes a linear value and returns
the caller's type is Alms's `Thread.fork` (ALMSLONG:912-914) and Rust's `std::thread::scope`
(RUSTSCOPE:1-2), each with a one-use block and a result the block does not qualify.
**Owed research, none blocking:** the composition of the mark with QTT grades and with the
seal, which FD-62 names unproved (design §5, Soundness) and FD-158 finds in no source it read
(`records/findings.md:5242`, NOT SETTLED (vi)). ⚑ *This paragraph named the containment rule
and `thread::scope` unpinned and owed until FD-158, 2026-11-07.*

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
new text under the new one; a root whose blob holds an edited `lib/` file is such a root.
The record goes in the scratchpad, its counts in the commit message.

**The check census**, used at step 3: every `.chiral` file under `lib/` and `prog/` and every
root above, through `bin/chirality check`, the base commit's text under the promoted binary
before and the step's text under the candidate after. The promoted binary refuses the step's
`=>1` seal, so running both binaries over one text would measure the seal's spelling alone.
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
    working-tree only. Until they land, stop and report, with nothing written. ⚑ *Met at
    `a5915f04` (re-audit, 2026-11-07): both files tracked, `run_phase 12` at `run-tests.sh:153`.*
  - Re-take every site list of §2 by grep at the base: `(t-pi `, `(v-pi `, `(c-pi `,
    `s-arr`, the seven Subject tables, Phase 24's twelve arms, and every declaration whose
    type the loader pins by `conv` or that takes a block `(1 k (=> …))`. `E259` adds three
    such blocks (`seal-arr`, `seal-bytes`, `seal-harr`, `lib/memory/buf.chiral:67-69`) and
    its loader builds `t-pi` at five more lines (`lxb-p0`, `lxb-pw`, `lxb-ps`,
    `loader.chiral:534-536`; `lxb-block`, `:548`; `lxb-k`, `:551`), so the census reads 49
    changing lines over 12 files at HEAD `818fea6c`. ⚑ *`E259` step 1 landed at `4171db0c`, so
    the clause that read "if `E259` has landed" is live: its blocks and fixtures are step 3's
    by name, and Phase 61 runs green with MB1 to MB14 on their pins (step 3).*
  - `E262` (audited, unbuilt at `818fea6c`) moves `seal-fixed-ty` and the buffer literals
    into one table of row texts elaborated by the program's own `parse` and `elab`, and its
    `seal` row is `jg-seal-type`'s quoted type character for character
    (`docs/elements/specs/E262-one-table-every-compiler-known-SPEC.md:72`). If `E262` has
    landed, the seal's two marks are one `=>1` in a row text and M7 and M8 have no Term
    needle: stop and report, so a `revisit` re-aims step 3's seal edits and M7 and M8.
  - Phase 12's fixtures are tracked: `tools/test/samples/punch/`, untracked at `416850ec`,
    holds R3's fixture and the reject twins Phase 12 reads. ⚑ *Met at `a5915f04`.*
  - Re-take the needles too: every `tools/test/*.sh` text that spells `(t-pi `, `(v-pi `,
    `(c-pi ` or `s-arr`. At the audit that is `capture-fields.sh:233-234` and, if E243's Phase
    46 has landed, `peel-index.sh:114-116`, whose ME and M1 replacement texts take the fifth
    slot in step 1 (§2, the audit's note).
  - Re-take design §2's census of 2026-11-07: an arrow with a `1` binder of linear type before
    a codomain written as its own unmarked arrow. At `80a32377` it is `mux-step`
    (`lib/capability/lincoll.chiral:80`) and CN-02's three `_wip` probes; any other site joins
    step 3's respellings or its named movers. Rule 1 reaches further than that census: any
    lam over a linear value checked at a written unmarked arrow, an annotation, a field or a
    parameter. Rerun the `_wip` probes step 3 names as movers on the base binary; each answers
    as step 3 records it.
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
    `lib/lowering/upper/seal-erase.chiral:50`, `:137`;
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
    the `m` of every `c-pi` it builds, 1 under `->1` and `=>1` and 2 otherwise, rule 3's second
    arm. ⚑ *This read "as the outermost `c-pi`'s `m` and 2 on every inner one" until
    2026-11-07.*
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
    - no line for rule 3. `check-body`'s `t-lam` arm and `infer-app2` keep their codomain
      text (`:1135-1143`, `:1074-1086`), and the instance carries the mark its Pi was formed
      with.
      ⚑ *Rule 3 was `mark-pi` and `spine-mark sig dom m v` here, applied at both sites, until
      2026-11-07 ([[decisions/decision-seal-block-mark]]); M3's needle was `spine-mark`'s body.*
    - rule 1: `captures-linear? sig c u`, true when some binder of `c` at index `ix` has
      `is-linear` of its type and a non-`q0` usage at position `len - 1 - ix` of `u`.
      `check-body`'s arm takes `strip-binder`'s `ck-ok u`, and when `m` is not `q1` and
      `captures-linear?` holds, answers `(ck-err (r-linear (subj-lam-capture) m))`.
  - `lib/surface/surface.chiral` and `lib/surface/parse.chiral`: rule 3's first arm. `SEnv`
    (`surface.chiral:90-96`) gains `(lin (List Str))` and the 13 `(senv ` lines take its slot.
    `load-source` sets it at two lines (§2, rule 3's site): the data group is elaborated
    (`parse.chiral:1530`), the names `dctors-q1?` accepts are taken from that result, and the
    group is elaborated again under `envd` with `lin` set to `sigpt`'s `sig-latoms` and
    `sig-ldatas` and those names; the third phase's `SrcSt` (`:1547`) takes `lin` from `sig1`'s
    two lists, and no later form changes it. ⚑ *This read "each time it threads a loaded `Sig`
    into the next `SrcSt` (`parse.chiral:499`)" until the re-audit of 2026-11-07.*
    `core-linear lin ty` answers true for a `c-primty` or a `c-tcon` named in `lin` and for a
    `c-pi` at `m` = 1, and false otherwise. `build-pis` (`:145-150`) carries two marks down the
    chain: `hd`, step 2's written head, passed unchanged, and `lk`, which turns 1 at the first
    binder whose type `core-linear` accepts and stays 1 for every later Pi of the chain. Each
    Pi it builds takes 1 when either is 1. Written so the needles of M3 (`lk`'s update),
    M9 (`hd` passed down) and M10 (`lk` kept past the next Pi) each occur once in the file.
    ⚑ *This read "writes 1 on the Pi after a binder whose type `core-linear` accepts" until the
    re-audit of 2026-11-07, which read the next Pi alone into it; `open-stream` (§2) needs
    every later one.*
  - `lib/capability/lincoll.chiral:80`: `mux-step` declares
    `(=> (1 v SockVec) (=>1 I64 SockVec))`, the capture its inner lam holds written on its
    codomain (design §2, census of 2026-11-07).
  - `lib/typing/diag.chiral`: `(subj-lam-capture)` after `(subj-lam-binder)` in `Subject`,
    a row in each of the seven tables (name `""`, tag `"lam-capture"`, and the rows of
    `subj-lam-binder` elsewhere, each head padded as its table pads them, since M10 builds
    its needle at column 21, `tools/test/arity.sh:495`, `:501`), and `dg-linear-msg`'s arm: `a closure captures a linear
    value into an arrow at quantity <q> -- an arrow that holds one is written ->1 or =>1`.
    The `jg-seal-type` sentence (`:478`) spells the block `(1 k (=>1 …))`.
  - Phase 24: `tools/test/samples/e182_arity.prog` gains `(ar-say (subj-lam-capture))`,
    `tools/test/arity.sh` gains a thirteenth `arguments,` in `G3_WANT` (`:264`) and
    `"(subj-lam-capture)"` in M10's loop (`:498-500`), its counts and comments to thirteen.
  - The seal's mark: `loader.chiral`'s `seal-fixed-ty` sets `(q1)` on both block Pis, the
    `Region` one (`:488`) and the `Unit` one (`:489`), and, `E259` having landed (step 0),
    `lxb-block`'s two (`:545-548`): its `Unit` Pi (`:548`) and its `Region` Pi, which today is
    built by the shared `lxb-p0` (`:547`, `:534`) and takes a marked twin so the other buffer
    rows keep `qw`. `seal-arr`, `seal-bytes` and `seal-harr` are written `=>1`
    (`lib/memory/buf.chiral:67-69`), and so are the three Phase 61 fixtures that spell an arm's
    block: `tools/test/samples/e259/u2_unit_field_seal.prog:10`, which declares `seal-arr` at
    its fixed type and must stay refused by `jg-buf-unit` alone (MB3's pin, "U U2",
    `prog/gate-region-buffer.chiral:460`), and `l21_seal_arr.prog:11` and
    `l22_seal_bytes.prog:11`, each keeping the one lie it tests. `l23_seal_harr.prog:11` keeps
    its text: its lie is `(w k …)`, and written `(w k (=>1 …))` it would be refused by rule 2 at
    formation, ahead of `jg-buf-type`, and leave MB1's pinned set
    (`prog/gate-region-buffer.chiral:458`); unmarked, `conv` still refuses it. ⚑ *This read
    "on the block's outermost Pi, the `Region` one" at `loader.chiral:488` until 2026-11-07, the
    decision's first correction, and named `E259`'s blocks under a clause until the re-audit of
    the same day found `E259` landed.*
    `lib/memory/seal.chiral:18` and the nine test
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
  - Phase 64's remaining rows R1 to R4, R6 and A1 to A5, and mutants M1 to M4 and M7 to M10
    of §4, with their samples under `tools/test/samples/e260/`, none named `*_reject_*`, since
    Phase 12's reject group is every such file under `tools/test/samples`
    (`tools/test/test-floor.sh:43`). Each needle of M1 to M3 and M7 to M10 occurs once in its
    file, as step 2 writes M4's and M5's; M7's and M8's are the two block Pis' `m` in
    `seal-fixed-ty`, M3's, M9's and M10's `build-pis`'s three.
  - ⚑ *Held by the SPEC audit on §2's author call until [[decisions/decision-seal-block-mark]]
    settled (f), 2026-11-07: K2, C8 and C10 are not edited, and Phase 58's MA and MC keep their
    pins.*
- **This is the last build step, and Phase 12's move rides in it.** The promotion that makes
  the fixture refuse is the one that reddens its `KNOWN_ACCEPT` row
  (`prog/gate-test-floor.chiral:340-341`), so a later commit would leave the suite red between
  two commits.
- **Check:** promotion, `C1 == C2`. The byte census agrees on every root except the movers it
  names: the moved fixture, compiled before and refused after; the twelve edited seal and
  seal-arm samples and every root whose blob holds `lib/capability/lincoll.chiral`,
  `lib/memory/seal.chiral` or `lib/memory/buf.chiral`, compared old text under old compiler
  against new text under new, each with its verdict and ELF kept, since the base's unmarked
  `seal.chiral:18` under the candidate is refused at `jg-seal-type`; and these `_wip` probes:
  - compiled before, refused after by rule 1: `tools/test/samples/_wip/cn-cap-def-let1.prog`
    at `mk`'s lam; `cn-cap-let1.prog`, its `(the (=> I64 Unit) (lam (m) (sock-close a)))`;
    `cn-cap-field1.prog`, the same lam checked at `Box`'s field `(1 k (=> I64 Unit))`;
    `cn-field-lam-the.prog`, `mk`'s `(the (=> Cond Step) …)` over `b`; `cn-sched.prog`,
    `pair-task`'s `(the (=> Cond TaskR) (lam (c) (reader b c)))` (`:53`);
  - refused before and after, the text moving to rule 1's: `cn-cap-def-letw.prog` and
    `cn-cap-twice.prog`, from `field binder usage mismatch`; `cn-field-lam-bare.prog`, from
    lowering's `extern does not lower: higher-order application` to the load refusal at `mk`.
  The check census moves the fixture and the five probes compiled before, and compares the base's text under
  the promoted binary with the step's text under the candidate. `cn-omega-arg`, `-let1` and
  `-letw` capture `a` into an unmarked field too, and do not move: each is refused first at
  `run`, a def above `compile-main` (audit probe, `compile-main` replaced: the same text).
  Each mover is a closure over a linear `Sock` held at a written arrow whose mark is not `q1`,
  the λ F°'s T-LAM refuses (FDEGTLDI:361-364, [[decisions/decision-seal-block-mark]] §1), and
  the decision's P2 test reads "a closure's capture is in its type"; binder accounting kept
  `cn-cap-let1` and `cn-cap-field1` sound at one use, and the type now says it. Each is spelled
  correctly with `=>1` on the annotation or the field, which makes `Box` linear at its `1`
  field (E242). ⚑ *The audit's addition of K2, C8 and C10 to the movers is void under
  [[decisions/decision-seal-block-mark]] (f), 2026-11-07: they keep their verdicts.* ⚑ *Until the
  re-audit of 2026-11-07 this list held three probes, and a flag read that rule 1 also refuses
  `cn-cap-let1.prog` and `cn-cap-field1.prog` (`records/concurrency.md:33`), unnamed. The
  re-audit ran all fourteen `cn-*` probes at `818fea6c` (`bin/chirality-bin` sha256
  `17a6769dc042…`) and read each against rules 1 and 3: the five above under rule 1 joined; the
  others check as before or are refused first elsewhere.* Phases 12, 24, 36, 58, 60 and 61
  green, Phase 60's K4 and V rows on their pins, Phase 61's MB1 to MB14 on theirs; Phase 64
  green with all ten mutants pinned.
- **Size:** L, about 90 lines of compiler source in 8 files (`kernel` about 37, `diag` about
  15, `surface` and `parse` about 30, `loader` about 5, `seal` 1, `buf` 3, `lincoll` 1), about
  30 lines over 18 test files, and about 160 of gate. One commit, for the reason above.
  Commit 3.

### Step 4: the tree reads the change
- **Target:** `docs/elements/ledger.md:513` to `built`, Phase 64 named, its check rewritten
  to §4's rows and ten mutants; the roster row `checker-core/CK20`
  (`docs/arcs/checker-core-arc.md:220`) to `built`; `docs/definitions/status-ledger.md`,
  E260's rung; PRB-101's `state:` and `owner:` lines in `records/lenses/problems.md`, edited
  in place with no line added, naming E260 for the closure half and `checker-core/CK35` for
  the rest; a row appended at the end of `records/checker-core.md` with the three censuses'
  counts.
- **Size:** S, docs only. Commit 4.

**Totals:** four commits, three promotions. Compiler source: about 190 lines over 19 files,
the 12 of the design's 13 that hold the Pi (`terms.chiral` out), `surface.chiral`,
`closconv.chiral`, `diag.chiral`, `lib/memory/seal.chiral`, `lib/memory/buf.chiral`,
`lib/capability/lincoll.chiral` and the judge
`prog/gate-closure-linear.chiral`. Tests: `closure-linear.sh` and `run-tests.sh` new and
edited, `capture-fields.sh`, `arity.sh` and `prog/gate-seal.chiral`'s pin moved,
`prog/gate-test-floor.chiral`'s row removed, 17 samples edited or moved and about 11 new.
Against design §6's 14 files and 230 lines: Core's `c-pi`, the seal's mark and the pins
it moves, Phase 24's thirteenth arm and the four Pi-building test roots are what the
outlines did not show (§2).

## 4. Conformance gate

- **Baseline:** the `gate-check` baseline saved at step 0, Phase 12 green with the fixture
  `KNOWN_ACCEPT`. `tools/test/closure-linear.sh` and `prog/gate-closure-linear.chiral`
  absent.
- **Expected:** Phase 64 green on one line, every row `ok`, every mutant's red set as pinned.
  Phase 12 green with `e260_reject_partial_app_bound_omega.prog` in its reject group on its
  `; want:` line. Phase 24 at thirteen Subject arms. Phases 18, 36, 58, 60 and 61 green, Phase
  60's K4 at exit 5, Phase 61's MB1 to MB14 on their pins. Every other phase as the baseline.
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
| R1 | PRB-101's own: `mk : (=> (1 b Backend) (=> I64 Unit))` returning `(lam (x) (backend-close b))`; `twice : (=> (=> I64 Unit) I64)` applying its argument twice; a def running `(twice (mk (backend-open "http://h:1")))` | refused, `load: a closure captures a linear value` (rule 1 at `mk`'s lam: its codomain `(=> I64 Unit)` is written unmarked and the lam captures `b`). The text is the head of step 3's `dg-linear-msg` arm for `(subj-lam-capture)`, rendered under the existing `r-linear` Reason (`lib/typing/diag.chiral:134`, `dg-msg`'s arm at `:337`) and prefixed `load: ` (`compile-front.chiral:514`); no Reason arm is added. ⚑ *`load: type mismatch` by rule 4 at `twice` until 2026-11-07* |
| R2 | CK-05's `mk2 : (=> I64 (=> I64 Unit))`, `(lam (n) (let ((1 b (backend-open "x"))) (lam (x) (backend-close b))))` | refused, `load: a closure captures a linear value` (rule 1) |
| R3 | `tools/test/samples/e260_reject_partial_app_bound_omega.prog`, `(cl2 (adopt-fd 5))` bound at an ω let and applied twice | refused, `load: let binds a linear value at quantity omega` (rule 3 marks the Pi after `(1 f Fd)` when `cl2`'s arrow is formed, so the partial application is `(=>1 I64 Unit)`, and rule 2 refuses the ω binder) |
| R4 | the parameter case: `call1 : (=> (1 f (=> I64 Unit)) Unit)`; `(def r4 (=> (1 b Backend) Unit) (lam (b) (call1 (lam (x) (backend-close b)))))` | refused, `load: a closure captures a linear value` (rule 1) |
| R5 | `(data Tag ((A (type 0))) (tag))`; `(def r5 (-> (Tag (->1 I64 I64)) (Tag (-> I64 I64))) (lam (t) t))` | refused, `load: type mismatch` (rule 4 at `conv-struct`, reached through `conv-spine`) |
| R6 | a partial application at an unmarked seat: `cl : (=> (1 b Backend) I64 Unit)`, `(lam (b n) (backend-close b))`; `twice` as R1; a def running `(twice (cl (backend-open "x")))` | refused, `load: type mismatch` (rule 3 marks the Pi after `b`, so `(cl …)` is `(=>1 I64 Unit)`, and rule 4 refuses it at `subtype` against `twice`'s unmarked seat). R1 held this rule until 2026-11-07 |
| A1 | the in-body single use through a marked parameter: `(data Lin () (lin (1 v I64)))`; `call1 : (=> (1 f (=>1 I64 I64)) I64)`, `(lam (f) (f 41))`; `compile-main` running `(let ((1 l (lin 1))) (call1 (lam (x) (case l ((lin v) (+ x v))))))` | compiles, runs, exits 42 |
| A2 | a curried spine over a linear first parameter: `cl : (=> (1 l Lin) I64 I64)`, `(lam (l n) (case l ((lin v) (+ v n))))`; `compile-main` running `(cl (lin 2) 40)` | compiles, runs, exits 42 (rule 3 marks the Pi after `(1 l Lin)` when the arrow is formed, so the inner lam's capture of `l` passes rule 1) |
| A3 | `tools/test/samples/e258/k4_linear.prog`, a sealed block capturing a linear `Lin` | compiles, runs, exits 5 (each of the block's two lams checks against a marked Pi) |
| A4 | a written marked codomain, `mux-step`'s spelling: `(data Lin () (lin (1 v I64)))`; `ap : (=> (1 l Lin) (=>1 I64 I64))`, `(lam (l n) (case l ((lin v) (+ v n))))`; `compile-main` running `(ap (lin 2) 40)` | compiles, runs, exits 42 (the written `=>1` holds the inner lam's capture) |
| A5 | a three-binder spine over a linear first parameter, `open-stream`'s shape (§2): `cl3 : (=> (1 l Lin) I64 I64 I64)`, `(lam (l a b) (case l ((lin v) (+ v (+ a b)))))`; `compile-main` running `(cl3 (lin 2) 20 20)` | compiles, runs, exits 42 (rule 3 marks both Pis after `(1 l Lin)`, so the `b` lam's capture of `l` passes rule 1) |
| PP | `tools/test/samples/e260/pp.prog`, importing `surface/pretty`, prints three terms at width 10^6 by `pp-term-doc`: `(t-pi (q1) (seat (t-row false nil nil)) (t-primty "I64") (t-primty "Str") (q1))`, the same at `(qw)`, and `(t-pi (qw) (seat (t-row true nil nil)) (t-primty "I64") (t-var 0) (q1))` | stdout `(->1 (1 x0 I64) Str)`, `(-> (1 x0 I64) Str)`, `(=>1 (w x0 I64) x0)`, one per line, hand-derived from Phase 18's goldens `w6-03` and `w6-04` (`tools/test/pretty.sh:169-170`) |

**The mutants.** Each is a literal patch to a scratch `lib/`, its edit refused unless the
needle occurs once and the file changed (`tools/test/linear-record.sh:49-57`). M1 to M5 and
M7 to M10 are compilers built from `prog/compiler.prog` over the scratch `lib/` and run over every
row; M6 is a library mutant, `pp.prog` resolved over the scratch `lib/` and built with the
base compiler, so it reaches row PP alone. The judge asserts each mutant's source differs from
the base, runs M0 of the table, built by the mutants' own path, green on every row, and pins each mutant's FULL red set.
The first green run records each set; a recorded set that differs from the prediction below
is reported with each row's cause before it is pinned. A mutant whose red set is empty fails
the phase.

| mutant | rule | patch | predicted red set |
|---|---|---|---|
| M0 | the base | none: a compiler built from `prog/compiler.prog` over an unedited scratch `lib/` by M1's path, and `pp.prog` resolved over the same scratch `lib/` | empty: every row on its verdict, and each of M1 to M10 handed in once |
| M1 | 1 | `captures-linear?`'s body answers `false` | R1, R2, R4: each compiles. R1 joined 2026-11-07, when it moved to rule 1 |
| M2 | 2 | `is-linear`'s `v-pi` arm removed | R3: compiles |
| M3 | 3 | `lk`'s update in `build-pis` removed: no Pi after a linear binder is marked | A2, A5: refused at the capture. R3, R6: `cl2`'s and `cl`'s bodies refused at the capture, so their needles go missing. ⚑ *Until 2026-11-07 M3 was `spine-mark`'s body answering `v`, red R1, R3, A2 and A3. R1's codomain is written and A3's marks are the seal's, so neither is reached now* |
| M4 | 4 | `(qeq m m2)` removed from `subtype`'s `v-pi` arm | R6: compiles. ⚑ *R1 until 2026-11-07* |
| M5 | 4 | `(qeq m m2)` removed from `conv-struct`'s `v-pi` arm | R5: compiles |
| M6 | printer | `pp-term`'s `t-pi` head ignores `m` | PP: the first and third lines lose their `1` |
| M7 | the seal | `seal-fixed-ty`'s `Region` block Pi back to `(qw)` | A3: `load: seal must be declared at its fixed type` |
| M8 | the seal | `seal-fixed-ty`'s `Unit` block Pi back to `(qw)` | A3: `load: seal must be declared at its fixed type`, since the declared `=>1` marks both Pis |
| M9 | 3 | `build-pis` passes 2 for `hd` below the outermost Pi, so a `->1` or `=>1` chain marks only that Pi | A3: `load: seal must be declared at its fixed type`, since `seal.chiral:18`'s `Unit` Pi is then unmarked |
| M10 | 3 | `build-pis` passes on `lk` from the current binder alone, so a linear binder marks the next Pi and no later one | A5: the `b` lam refused at the capture. ⚑ *Added by the re-audit of 2026-11-07, with A5: nothing else in the gate tells the next Pi from every later one* |

- **Done when:** Phase 64 is green with M0 to M10 pinned and each red set as predicted or
  reported, Phase 12 reads the moved fixture refused on its `; want:` line, Phase 24 reads
  thirteen arms, Phases 18, 36, 58, 60 and 61 are green, the registration witness is green, the
  suite matches the step 0 baseline elsewhere, and steps 1 to 3 each recorded a byte census
  that agrees on every root outside its named movers.

## 5. Residue and links

- **Deliberately unbuilt:** a linearity for the type variable, so the two no-closure punch
  fixtures, `mk` dropping `(gen unit)`, a capture of an `A`-typed variable inside the body
  that binds `A`, and a marked closure dropped through `drop`, `checker-core/CK35`
  (`docs/arcs/checker-core-arc.md:235`, its default the open call at
  `records/author-calls.md:756`). Their two `KNOWN_ACCEPT` rows keep naming PRB-101
  (`prog/gate-test-floor.chiral:233-234`), whose no-closure half `CK35` holds with PRB-127;
  `CK35`'s design re-attributes them. A codomain written as its own arrow is marked only as
  written, so `(=> (1 b Backend) (=> I64 Unit))` over a capture of `b` is refused at its lam
  and is written `(=>1 I64 Unit)`, as `mux-step` is in step 3. ⚑ *This read that a written
  `=>1` on such a codomain is a type `conv` tells apart from the bare spelling and no site
  writes it, until 2026-11-07.* ⚑ *A line here read that marked arrows in `E259`'s buffer
  blocks are `E259`'s if it lands after this build; it landed first (`4171db0c`), and step 3
  carries them.*
- **Owed outside this SPEC:** a `revisit` of `E82`'s SPEC, whose `scope` takes its block at
  quantity 1 (`docs/elements/specs/E82-alloc-region-named-scope-reset-SPEC.md`, the design's
  §10 AMEND) and refuses a block over a linear value under rule 1 unless its type is marked;
  `doc-audit`s of [[banks/capability]] shard B.3, whose sentence at `docs/banks/capability.md:150`
  holds through a returned closure once this builds and through a type variable once `CK35`
  does; of `docs/examples/E39-effect-row.md:157-159`, whose `handle-div` parameter is the
  parameter case and takes `=>1`; and of the seal's spelled type in `E258`'s SPEC; a `revisit` of
  `memory-discipline/M9` for the block's mark, which [[decisions/decision-seal-block-mark]] §4
  owes, in place of a doc-audit of `docs/arcs/parts/memory-discipline-M9.md`; the catalog and
  ledger rows of E260, whose text names the spine rule (design §6).
  ⚑ *The `research` run for the containment rule's pin was owed here until FD-158,
  2026-11-07.*
- **Follow-on:** `checker-core/CK35`.
- **Related:** [[arcs/parts/checker-core-CK20]], [[arcs/checker-core-arc]],
  [[records/checker-core]] CK-05 and CK-11, `records/lenses/problems.md` PRB-101 and PRB-127,
  [[records/author-calls]] `:538`, `:546`, `:756`, `:757`, [[records/findings]] FD-51, FD-62
  and FD-158, [[decisions/decision-seal-block-mark]],
  `E159`, `E242`, `E39`, `E256`, `E258`, `E259`, `E82`, [[working-discipline]].
