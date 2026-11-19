---
row: enforcement/N79
arc: enforcement
title: Phase 7's excluded roots are one residue the run re-checks; each entry names the root's path, the refusal text the run must print, why it stands and its owning row, a native judge blocks on an unlisted refusal, a stale entry, a refusal of another text and an unowned entry, the negative fixtures join as pinned refusals, and two roots whose stated reasons were false are repaired
kind: tool
origin: new
req: 6
status: audited
updated: 2026-11-19
---

# enforcement/N79: Phase 7's excluded roots, one residue re-checked by a run

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** every root Phase 7 excludes from its sweep is excluded in one
  place, with a reason a run checks: the root fails, and fails for the stated
  cause. No second statement of the list exists to drift from the first.
- **Serves:** requirement 6 of [[arcs/enforcement-arc]], widened 2026-10-01 so
  that "a declared-out script states a true reason"
  (`docs/arcs/enforcement-arc.md:376-380`). An excluded root is the same object
  one level down: a site the gate declares out, whose reason is today unchecked.
- **Goal:** [[goals/enforcement]], condition 4 (the gates themselves are gated),
  the source of requirement 6's widening.

## 2. What the tree holds

Measured 2026-11-19 at HEAD `6bcf8e12`, the audit's additions at `03060aa0`. Line numbers in `tools/test/run-tests.sh`
are the committed file's (`git show HEAD:tools/test/run-tests.sh`); the working
copy carries another lane's uncommitted hunks, none in Phase 7. PRB-91 and
PRB-92 cite the 2026-09-15 numbering (`:173` there is `:182` here).

- **Bank:** [[banks/verification]] Shard 3, the native behavioural suite
  (`docs/banks/verification.md:137-169`), holds Phase 7 as part of the gating
  suite and says nothing of its exclusion list. [[banks/render]] cites the list
  once (`docs/banks/render.md:264-266`: `t5_utf8.prog` is one of three names in
  `KNOWN_FAIL`). The census discipline is a decision, not a bank:
  [[decisions/decision-census-gates]]. No bank is missing for this row; it is a
  tool over an existing gate.
- **Position sweep:** not applicable. The row designs a gate's judgment, not a
  primitive in an exposed position.

| what exists | where | rung | reached by |
|---|---|---|---|
| Phase 7, the sweep: every non-symlink file defining `compile-main` under `lib` and `prog`, compiled, run never | `tools/test/run-tests.sh:181-202` | IMPLEMENTED, gating in shell | the suite |
| the contract: known-failing roots "listed by name and reason", a known one that passes is reported "so the list cannot rot silently" | `run-tests.sh:162-164` | comment | nothing reads it |
| the comment's list: five roots and their reasons | `run-tests.sh:166-175` | comment | nothing reads it |
| a third statement: "**One** root is known-failing", `t5_utf8` alone, with the E174 departures | `tools/test/MIGRATION-NOTES.md:170-190` | doc | nothing reads it |
| Phase 15's control: `t5_utf8.prog` must stay red on `unknown name Unit`, proof that G1 reads E174's repair and not a tree-wide state | `tools/test/row.sh:353-359` | IMPLEMENTED | Phase 15 (`run-tests.sh:245`) |
| `KNOWN_FAIL`, three basenames, no cause field | `run-tests.sh:182` | shell variable | the `case` at `:192-201` |
| strictness: a listed root that compiles prints `NEWPASS` and fails the run | `run-tests.sh:194-196`, `:205` | IMPLEMENTED | the loop |
| the negative skip: any basename matching `*_reject_*` is counted and never compiled | `run-tests.sh:188` | IMPLEMENTED | the loop |
| compiles are not tallied into the headline, a ruled correction of 2026-08-31 | `run-tests.sh:207-216` | comment, honoured | the suite |
| the residue accounting: `GjEntry` (site, why, owner) and `gj-residue`, blocking on unlisted, stale, unreasoned and unowned | `lib/evidence/gate-judge.chiral:289-351` | IMPLEMENTED | `tools/test/census/gate-reach.chiral` (G9 of `registration.sh`) |
| the judge floor: `judge_build`, the census root on the resolve path | `tools/test/judge.sh:45-58` | IMPLEMENTED (`E208`) | every native gate |
| the input pattern: a front end writes typed lines, the judge reads stdin | `tools/test/registration.sh:69-88` | IMPLEMENTED | `prog/gate-registration.chiral` |

**The census, run 2026-11-19.** `git grep -l '^(def compile-main' HEAD -- lib prog`
returns 115 files, 8 of them named `*_reject_*`. Each excluded root and each
negative was compiled once through Phase 7's own route (`chirality_blob_file
lib:prog <root>` piped into `bin/chirality-bin` under `ulimit -s unlimited`,
`run-tests.sh:190-191`), under `tools/contain/contain.sh`:

| root | in `KNOWN_FAIL` | in the comment | run | the stated reason |
|---|---|---|---|---|
| `prog/scriba/samples/t5_vt_parser.prog` | no | yes | **compiles** | stale |
| `prog/scriba/samples/t6_apc_roundtrip.prog` | no | yes | **compiles** | stale |
| `prog/scriba/samples/t5_utf8.prog` | yes | yes | `load: unknown name Unit` | **false**, see below |
| `prog/demo/_recurse-ceiling.prog` | yes | yes | `load: arrow needs at least a domain and codomain` | **false** (PRB-91) |
| `prog/samples/e42_supervisor_accept.prog` | yes | yes | `no emitted label for entry compile-main \| skip chain for compile-main: compile-main: extern does not lower: sock-connect` | **false in its cause**, see below |

- **`t5_vt_parser` and `t6_apc_roundtrip` left the variable and stayed in the
  comment, at a merge.** `5856c853` (E174 commit 3, "the tree goes green", on
  branch `e158-doc`) cut `KNOWN_FAIL` to `t5_utf8.prog` alone **and** rewrote the
  comment to match, giving `t5_utf8` its real reason. Master meanwhile held five
  names, `_recurse-ceiling` and `e42_supervisor_accept` having joined at
  `58f4f7c4` (migrate slice 8). The merge `bc321a8e` (2026-08-31, master into
  `e158-doc`) kept the cut variable and master's comment, so the correction was
  lost there. PRB-92's two lines are one fact: the second statement drifted from
  the first, the defect `CLAUDE.md` names for the doc tier. A third statement,
  `tools/test/MIGRATION-NOTES.md:170-190`, still reads one root. Both roots
  compile today, so the comment, not the variable, is wrong.
- **`t5_utf8` is not "TUI breakage"**, as `5856c853` already said before the
  merge dropped it. It has no `import` line; its header at
  `:3` reads `Build: prelude + TUI/vt-core/utf8.chiral + this file -> B1 -> ELF`,
  the old tree's concatenating build. `Unit` is `lib/prelude/prelude.chiral:17`
  and `utf8-decode1`, called at `:17`, is `lib/protocol/utf8.chiral:46`. A
  scratch copy with `(import
  "prelude/prelude")` and `(import "protocol/utf8")` added compiles and **runs to
  42**, the pass code its header at `:2` states. No roster row in any arc names
  `t5_utf8` (`git grep` over `docs/arcs/`), so no other row holds its repair.
  Its red is load-bearing once: Phase 15's control (`tools/test/row.sh:353-359`)
  asserts it still refuses on `unknown name Unit`, as a root red for a reason no
  `enc` fix touches. The repair turns that row red, so the control moves with it
  to a root that is red permanently.
- **`_recurse-ceiling` is not a ceiling probe that breaks.** `:15` declares
  `(def compile-main (-> I64)`, one type, and the loader refuses the arrow
  (PRB-91). 103 roots declare `(=> I64 I64)` (`git grep` at HEAD). A scratch
  copy with that arrow
  compiles and **runs to 245**, which is `recurse-n 500` = 501 mod 256. Its own
  header at `:3-4` says to increment N until the compiler or the ELF breaks,
  which reads the committed N as a working probe; `run-tests.sh:168-171`'s "a
  diagnostic that is SUPPOSED to fail" misreads it. **Repaired, it probes no
  ceiling in any gate:** Phase 7 compiles and never runs, and at N = 500 under
  `ulimit -s unlimited` nothing is near a limit. The ceiling is
  `substrate-floor/SU18`'s, which wants "that root repaired into the positive
  fixture, a negative beside it, both named by a phase, and the mutant", blocked
  on `SU17` (`docs/arcs/substrate-floor-arc.md:202`, measured there with
  `(-> I64 I64)` at depth 1,000 exiting 233). The arrow is the first line of that
  work; the fixture, the negative, the phase and the mutant stay `SU18`'s. Its
  `:8-9` is an equal-typed declare and def of `recurse-n`, which `E328`
  (`checker-core/CK28`) admits under its question 1 default
  (`docs/arcs/parts/checker-core-CK28.md:268`); were that ruled refused, the
  repaired root would refuse at load and this row's R1 would name it.
- **`e42_supervisor_accept`'s exclusion holds and its stated cause is wrong.**
  `run-tests.sh:172-175` blames `sock-connect` as E127 DEFERRED. Under the same
  binary `prog/samples/e127_sock_connect_err.prog` compiles, and a probe root
  with e42's four imports calling `sock-connect` and `sock-close` compiles. The
  same probe with e42's two local stubs added, `(extern clock-open (=> Unit
  Clock))` and `(extern clock-close (=> (1 c Clock) Unit))` (`e42:27-28`), fails
  with e42's exact text. So the stubs suffice, and the blame naming `sock-connect`
  is PRB-88's misattribution (`records/lenses/problems.md:1239-1251`, owner
  `enforcement/N1`). Sufficient is not necessary: whether `time-mono` and
  `notify` also refuse once the stubs lower is unmeasured, because no `Clock`
  can be obtained to try. `lib/ports/clock.port` declares `time-mono` at `:32`
  and an ambient `env-open` at `:39`, and no `clock-open`; how a `Clock` is
  obtained is `records/author-calls.md:754`, unreviewed, which blocks
  `clock/TI1`, `TI2` and `TI12` (`docs/arcs/clock-arc.md:181`). `lib/lowering/tal/crossing-wraps.chiral` has no row for
  `clock-open`, `clock-close`, `time-mono` or `notify`; it has `sock-recv` at
  `:47`. The sample's own header gives its purpose: it "PASSES the linear +
  effect checker but does NOT emit native", and reaching emit is the evidence
  that the checker accepted (`e42:10-14`, `:24-26`). `clock/TI2` routes the
  supervisor's monotonic read to its floor (`docs/arcs/clock-arc.md:147`);
  `notify` is a stub `E39`'s row-tag crossing replaces
  (`lib/runtime/supervisor.chiral:76-78`).
- **The eight negatives refuse today, and five are graded by nothing.** Run
  through the same route: `e124_reject_{double_close,drop,use_after_move}` print
  `load: linear binder usage mismatch`; `e126_reject_{double_close,drop}` print
  `load: field binder usage mismatch`; `e204_reject_pure_exit` and
  `e204_reject_pure_print` print `load: extern declared pure routes to a crossing
  (use => not ->): exit` and `... print`; `e42_reject_pure_as_process` prints
  `load: type mismatch`. `grep -l` over `tools/test/*.sh` names the `e204` pair
  (`extern-honesty.sh`) and `e42_reject_pure_as_process` (`effect-row.sh`,
  `membrane.sh`); the five `e124`/`e126` roots appear in no script. Phase 7's
  skip at `:188` is the only place they are touched, and it does not compile them.
- **Two silences in the loop besides the reasons.** A listed basename whose root
  is gone from the tree matches nothing and reports nothing. Matching is by
  basename (`:187`, `:193`), so two roots sharing one would both be excused.

**Prior art.** FD-32 (`records/findings.md:505-512`) surveyed fourteen harnesses
against this very variable and named three conditions the external record
attaches to a strict expected failure: (i) strictness, met by `NEWPASS`; (ii) a
narrowed tolerance, unmet, where pytest's `raises` and lit's `XFAIL:` expression
change the verdict so an expectation does not absorb a failure of another shape;
(iii) a cause a tool checks, unmet, where Chromium's linter checks a bug
identifier is present and GDB's `KFAIL` makes a bug number mandatory. FD-32 also
keeps the inverted assertion (CTest `WILL_FAIL`, Jest `test.failing`) apart as a
different object: failing is the pass criterion, so it records no defect. It
leaves unsettled whether any tool resolves the identifier to a live bug. No new
query was run; the row's fork is the one FD-32 was written for.

## 3. The delta

Subtracting §2:

1. **The list and its reasons are two statements, and one drifted.** One
   statement is owed, read by the gate, with the comment gone.
2. **No reason is checked.** Every entry absorbs any failure (FD-32 (ii)), so all
   three of today's live reasons are wrong in some part and the gate stays green.
   Each entry needs the refusal text the run must contain.
3. **No entry names an owner.** [[decisions/decision-census-gates]] requires a
   reason and the roster row that owns the fix, and blocks on either missing.
4. **Two entries should not be entries.** `t5_utf8` and `_recurse-ceiling` are
   repaired by two- and one-line source edits, measured to compile and run to
   their stated values. The census rule is "fixed or listed", and the fix is
   available.
5. **The gone entry and the basename collision are unseen.** The census rule's
   stale entry covers a root that is gone as well as one that compiles.
6. **The negatives are excluded by name and never run.** Five are reached by no
   other gate. Each needs its refusal pinned, so that one compiling, or refusing
   for another cause, blocks.
7. **The judgment is new, so it is native.** `records/author-calls.md:546`
   ruled every gate chirality and refused a transitional shell clause. The
   floor's `gj-residue` already does item 3 and item 5's gone entry; keying by
   path closes the collision; items 2 and 6 are the new judgment.
8. **Two consumers move with the list.** Phase 15's control reads `t5_utf8`
   red (`row.sh:353-359`), and `native-window/W6`, designed and unminted,
   carries its non-lowering demo roots "in `KNOWN_FAIL` beside its blocking
   condition" and keeps `_recurse-ceiling` listed
   (`docs/arcs/parts/native-window-W6.md:419`, its question 6 at `:340`).

**Verdict:** a real delta. The accounting machinery exists; the entry form, the
text check, the negatives and the two repairs do not.

## 4. The shapes

### Shape A: correct the comment, extend the shell `case`
- **Form:** the comment cut to three names with measured reasons; `KNOWN_FAIL`
  entries widened to `path:needle`; the loop greps the error for the needle.
- **Costs:** about 20 shell lines.
- **Forbids:** nothing new. It writes new gate judgment in shell, which
  `records/author-calls.md:546` refuses, and it keeps the comment as a second
  statement.

### Shape B: a native judge over one residue module, the entry carrying its refusal text
- **Form:** the sweep's compiles stay in shell as the build half
  (`enforcement/N40`'s) and write one input line per root: its path, and either
  `ok` or `refused` with its stderr. A judge on `E208`'s floor reads the lines
  and a residue data module under `tools/test/census/`. The module's entries
  carry four fields: path, the refusal text the run must contain, why it
  stands, owner. The judge maps them to `GjEntry` for `gj-residue` (unlisted,
  stale, unreasoned, unowned) and adds one finding, a refusal that lacks its
  entry's text. The negatives are a second list in the same module with the
  same form, the owner being the element whose rule the fixture witnesses: a
  negative that compiles, refuses with another text, or is missing blocks, and a
  `*_reject_*` root with no entry is unlisted. `KNOWN_FAIL`, the comment's list
  and the name skip are deleted. `t5_utf8` and `_recurse-ceiling` are repaired
  and never enter the module; Phase 15's control (`row.sh:353-359`) moves off
  `t5_utf8` to a pinned negative, red by construction.
- **Costs:** a judge of about 200 lines, a module of about 45, a front end; one
  judge build per suite run, as every native gate pays.
- **Forbids:** an excluded root with no stated refusal, no owner, or a reason the
  run contradicts; a root excused by sharing a basename; a negative fixture no
  run reaches.

### Shape C: Shape B with the refusal text added to `GjEntry` in `lib/evidence/gate-judge.chiral`
- **Form:** `GjEntry` gains a fourth field, or a second constructor, and
  `gj-residue` checks it.
- **Costs:** every residue (`gate-reach.chiral`'s 40-odd entries) rewritten or a
  second code path; the judge closure every gate imports changes, which
  `registration.sh`'s C1/C2 closure rows read.
- **Forbids:** the same as B, for every census gate. No second consumer wants a
  refusal text today.

## 5. The call

- **Chosen:** Shape B. A is refused by `records/author-calls.md:546`. C buys
  generality nobody consumes at the cost of touching every gate's closure; the
  local four-field entry folds into `GjEntry` when a second census gate needs a
  narrowed tolerance, and the floor's section 5 stays as it is.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Is the new check shell or native | RESOLVED | native: `records/author-calls.md:546`, every new gate is chirality; the sweep's compiles are the build half, `enforcement/N40` (`docs/arcs/enforcement-arc.md:594`). The judge cannot run them: blob resolution is the shell resolver (`tools/test/judge.sh:42`, `:47`), and `gj-run` hands its child the judge's stdin already read to EOF (`lib/evidence/gate-judge.chiral:137-139`), so no blob reaches the compiler from a judge |
| 2 | Are `t5_utf8` and `_recurse-ceiling` repaired or listed | RESOLVED, repaired | [[decisions/decision-census-gates]]: every site is fixed or listed, and a fix makes its entry stale. Measured: both compile and run to their stated values (42 and 245). `t5_utf8` gains `(import "prelude/prelude")`, `(import "protocol/utf8")` and a corrected `Build:` line at `:3`; `_recurse-ceiling:15` becomes `(def compile-main (=> I64 I64)`. No row in any arc holds `t5_utf8`; `substrate-floor/SU18` wants `_recurse-ceiling` repaired into its stack fixture (`docs/arcs/substrate-floor-arc.md:202`) and keeps the fixture, its negative, its phase and its mutant, so this row takes only the one-line arrow that SU18's work starts from. Listing it instead would excuse a refusal whose fix is in hand behind a row blocked on `SU17`. Phase 15's control on `t5_utf8` (`tools/test/row.sh:353-359`) needs any root red for a reason no `enc` fix reaches, and moves to one of the pinned negatives, which are red by construction |
| 3 | Is a site keyed by path or basename | RESOLVED, path | the census rule's entry "names its `file:line`"; PRB-92's measured basename match at `:187` and `:193` |
| 4 | Do the `*_reject_*` roots come in | RESOLVED, yes | the row's "each excluded root's reason is re-checked by a run", and the census rule's "every site". Kept as a second list, apart from the residue, after FD-32's split of the inverted assertion from the expected failure: a negative is permanent and its owner is the element whose rule it witnesses (`E124`, `E126`, `E204`, `E42`), not a row that fixes it |
| 5 | Who owns `e42_supervisor_accept`'s entry | RESOLVED, `clock/TI2` | measured in §2: the local `clock-open`/`clock-close` stubs suffice to produce the refusal. No row owns a `clock-open`: acquisition is `records/author-calls.md:754`, unreviewed, and it blocks `TI2` (`docs/arcs/clock-arc.md:181`); TI2 is the row on that chain that routes the supervisor's monotonic read to its floor (`docs/arcs/clock-arc.md:147`), so it is the first row whose landing can move this entry, and the entry goes stale only once e42 also trades its local stubs for the acquisition `:754` settles. `enforcement/N1` fixes the blame and not the failure. The reason names `:754`, `notify` (`E39`'s row-tag crossing, `lib/runtime/supervisor.chiral:77`) and PRB-88's misblame (`enforcement/N1`). The pinned text is `no emitted label for entry compile-main`, the emit-stage refusal the header predicts, so `N1`'s fix of the blame does not move this entry |
| 6 | Is the phase tallied | RESOLVED | the judge's own rows (entry and mutant judgments, each with an expected value) print `passed, failed`; the per-root compile count stays on its own line in its own units, never tallied, per `run-tests.sh:207-216` (HEAD) |
| 7 | Where the front end lives | RESOLVED, `tools/test/roots.sh` dispatched as phase 7 | `enforcement/N39`'s port protocol keeps a phase number (`docs/arcs/enforcement-arc.md:593`); a judge's source mutants are built in its front end, as `registration.sh:80-81` builds its lib mutants and `:86` its judge; `run-tests.sh` stays the table |
| 8 | Does the judge resolve an owner into a live roster row | RESOLVED, presence only | the census rule blocks "an entry with no reason or no owning row", which `gj-residue` reads as presence (`gate-judge.chiral:328-341`), the same as G9. Resolving the id is unasked; FD-32 finds no surveyed tool that does it. A named limit |

No NEEDS-AUTHOR.

## 6. The mint packet

- **Elements:** one. The residue, the text check, the negatives and the two
  repairs constrain each other: a repair is proved by its entry never existing,
  the negatives share the module and the judge, and deleting the comment is safe
  only once the module is the one statement.
- **Band:** `E184-E189` is the arc's block and all six are minted.
  **UNASSIGNED**: the next free number tree-wide
  (`docs/decisions/decision-lane-split.md:39-48`).
- **Blocking condition:** none. The floor (`E208`) and `gj-residue` are built.
- **Gate (sketch for the SPEC):** phase 7, `tools/test/roots.sh` with
  `prog/gate-roots.chiral`. R1 every refused root has an entry; R2 every entry's
  root is refused (one that compiles or is gone is stale); R3 every entry carries
  a reason and an owner; R4 each refusal contains its entry's text; R5 each of
  the eight negatives is refused with its pinned text, and a `*_reject_*` root
  with no entry blocks; R6 the compile line, untallied. Mutants over the judge's
  input: M1 e42 fed as `ok` (R2 red); M2 e42's refusal fed as `load: x` (R4 red);
  M3 a refused root with no entry (R1 red); M4 a negative fed as `ok` (R5 red).
  In memory, over the judge's own copy of the entries: M5 e42's owner emptied
  (R3 red), on `prog/gate-registration.chiral:1255-1290`'s M12 to M16, since
  `judge.sh:47` fixes the census root and a scratch module would need a second
  tree. Over the judge: M6 the text comparison answering true (M2 lives, so
  R4's own falsifier), a second judge build.
  The SPEC derives the minimal set under `enforcement/N49`.
- **Catalog row:**
  `| E<NN> | **Phase 7's excluded roots are one residue the run re-checks**: KNOWN_FAIL, the comment's five-name list and the *_reject_* name skip give way to one residue module under tools/test/census/ whose entries carry the root's path, the refusal text the run must print, why it stands and the owning row; a native judge on E208's floor (prog/gate-roots.chiral, front end tools/test/roots.sh, phase 7) blocks on an unlisted refusal, a stale entry (the root compiles or is gone), a refusal lacking its text and an entry with no reason or owner; the eight negatives are pinned refusals in the same module; t5_utf8 gains its imports and runs to 42, _recurse-ceiling's arrow is repaired and runs to 245; e42_supervisor_accept stays listed, its text the emit refusal, owner clock/TI2 | tool | FD-32: pytest's xfail raises and lit's XFAIL narrow the tolerance, Chromium's bug-identifier lint and GDB's KFAIL demand the cause; decision-census-gates | published-pattern | requirement 6: a declared-out site states a true reason; the comment and the variable drifted at the merge bc321a8e, three of three live reasons are false in some part, five negatives are run by nothing (PRB-91, PRB-92) | SH |`
- **Ledger row** (`docs/elements/ledger.md`, the section with a Cites column):
  `| E<NN> | root-residue | design | Phase 7's excluded roots as one residue: path, refusal text, reason, owner; native judge over gj-residue plus the text check; eight negatives pinned; t5_utf8 and _recurse-ceiling repaired; KNOWN_FAIL, its comment and the name skip deleted; R1 to R6, M1 to M6 | enforcement/N79, PRB-91, PRB-92, FD-32, E208, enforcement/N37, clock/TI2 | SH |`
- **Size:** about 10 files and 380 lines. `prog/gate-roots.chiral` ~200 L
  (against `prog/gate-open-ro.chiral` 285 and `prog/gate-duplicate-label.chiral`
  278); `tools/test/census/roots.chiral` ~45 L (one residue entry, eight
  negatives, the header `gate-reach.chiral:1-26` sets as form);
  `tools/test/roots.sh` ~90 L (the sweep moved from `run-tests.sh:181-205`, the
  input lines, the judge build, M1 to M4 as altered input to the one judge, M6's
  build); `run-tests.sh` -59 L +1 (`:158-216`, the Phase 7 block, its comment and
  the untallied note, out; one `run_phase 7` line in; the header row at `:17`);
  `tools/test/row.sh` about 4 L changed (the control at `:353-359`);
  `prog/scriba/samples/t5_utf8.prog` +2 L, 1 changed; `prog/demo/_recurse-ceiling.prog`
  1 changed. Docs at landing: `docs/definitions/bug-classes.md:57`'s stack row
  (it cites `_recurse-ceiling` as KNOWN_FAIL), `docs/banks/render.md:264-266`,
  the `tools/test/row.sh:60` comment, `tools/test/MIGRATION-NOTES.md:170-190`,
  `substrate-floor/SU18`'s roster text (`substrate-floor-arc.md:202`, "KNOWN_FAIL
  at `run-tests.sh:173`"), a revisit of `native-window/W6` against this row (its
  `KNOWN_FAIL` carrier at `native-window-W6.md:419` becomes the residue module,
  its question 6 at `:340` the repair), and PRB-91 and PRB-92 closed.
- **Related:** [[arcs/enforcement-arc]], `enforcement/N37` (the same discipline
  over declared-out scripts, independent of this row), `enforcement/N39`,
  `enforcement/N40`, `enforcement/N49`, `enforcement/N1` (PRB-88), `clock/TI2`,
  `enforcement/N45` (a falsifier per counted row no mutant reddens; this judge's
  rows carry their mutants at birth and the compile line is uncounted, so no
  overlap), `substrate-floor/SU18`, `native-window/W6`, `E328`,
  `records/author-calls.md:754`, `E208`, `E39`, `E174` (Phase 15),
  [[decisions/decision-census-gates]], FD-32.

### NEEDS-AUTHOR, carried out of the run

None.
