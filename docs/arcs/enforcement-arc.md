---
node: arc-enforcement
layer: navigation
related: [arcs/README, goals/enforcement, status-ledger, arcs/diagnostics-arc, records/enforcement-arc, decisions/decision-erased-word-level, decisions/decision-def-partition, index]
status: current
updated: 2026-09-30
---

# Arc: enforcement

- goal: [[goals/enforcement]]
- reserved element block: `E184-E189`, shared with [[arcs/diagnostics-arc]] (`docs/decisions/decision-lane-split.md`, Lane A)
- checklist: [[records/enforcement-arc]]
- build-state authority: [[status-ledger]]

**This file is TRACKED for the same reason [[diagnostics-arc]] is.** ⚑ **The
reason stated here until 2026-09-04 was false twice over:** the catalog and the
ledger are tracked at `docs/elements/`, and `.gitignore:12` is `.claude/*`, so
`.planning/` was never the exclusion this paragraph named. `.planning/` has been
tracked since 2026-09-01 (`docs/decisions/decision-ai-tier.md`). What survives is
the real reason, which `docs/arcs/README.md` states: two sessions minted `E173`
independently and nothing caught it until a merge put both INDEX rows side by
side. An element fact anyone else needs lives here.

The arc's subject is enforcement: a claim the compiler makes about its own work,
carried as a value, with evidence, and refused when it does not hold. E184,
E185, E186, E187 and E188 are minted for it, and six older catalog rows belong
to it: E16, E17, E18, E70, E39 and E171.

`.planning/` stays the working detail (change plans, decision tables, SPECs).
This is the part that survives a fresh clone.

Build-state authority for the suite as a whole: [[status-ledger]].
Measurements this arc rests on: [[records/enforcement-arc]].
Lane division and what enforces it: `docs/decisions/decision-lane-split.md`. Lane A resume: `records/lane-a-record.md`.

## REQUIREMENTS

Done when all seven hold. Each is checkable, and the state beside it is measured
2026-09-02. ⚑ **Six until 2026-09-29.** Requirement 7 came in from
[[records/findings]] FD-55, [[records/enforcement-arc]] EN-36.

1. **A capability sits at ENFORCED, or its ledger row says why it does not.**
   ⚑ **Widened 2026-10-01 with [[goals/enforcement]] condition 1**, under
   [[decisions/decision-full-enforcement]]: every class in [[bug-classes]] whose
   `owner` cell names this arc counts too, read on the cascade cells R, C, P, N
   and G. ⚑ *2026-10-03: and M. An unmutated gate reads GATED, UNPROVEN, per the ruling at `records/author-calls.md:549` and [[goals/enforcement]] condition 1 (`70a780b`).* Inherited verbatim from [[goals/enforcement]]. The row-says-why half carries
   the weight and is the open part. Measured 2026-09-05: `docs/elements/ledger.md`
   holds **66 rows at `design`**, and a `design` row states what an element would
   do rather than why the capability is not at ENFORCED. Filling that half is
   mechanical, row by row, and needs no author call. E70's row is the shape to
   copy: it keeps `design` and says in the row why.
2. **The typed-assembly floor runs on the shipping path.** Open, and **materially
   smaller than this requirement claimed until 2026-09-05.** ⚑ **The stated
   blocker is gone and was gone before it was stated.** The eleven E154
   collisions were resolved at `5b4fb71` and never reverted:
   `lib/lowering/tal/check.chiral:47` declares `TckR`/`tck-ok`/`tck-err`, and
   `(import "lowering/compile-all") (import "lowering/tal/check")` answers `OK`.
   The "duplicate label refusal at load" and the "seven sha256-pinned gate
   scripts" cascade are both pre-`5b4fb71` readings. **E185 is built** and so are
   E186, E187 and E188, so the `$apply` dispatchers no longer gate this either;
   EN-15 is answered by [[decisions/decision-erased-word-level]] and EN-17 is
   ruled `concrete` by E186.

   **The remaining gap is measured, and it is one class.** Requirement 4's
   wiring put a re-check on every compile, so the floor's judgment now runs on
   the shipping path in `optimize`'s form. Over the compiler's own blob:
   **1,582 TFns, 1,550 `chk-ok`, 32 `chk-err`**, and every one of the 32 is
   `call: unknown tal function` ([[records/enforcement-arc]] EN-24).

   ⚑ **The figure is reproducible as of 2026-09-05, and the class behind it is
   not what this requirement said it was.** `prog/optimizer-census.prog`
   (`7a62965`) re-derives the census over the compiler's own blob and prints
   `census tfns=1582 ok=1550 err=32 defs=1551 skipped=10 unfolded-ok=1550`, so
   all three numbers hold and `tools/test/opt-census.sh` R2 pins them. **The
   attribution does not.** This paragraph read that the 32 sit on port externs
   the tal function table does not carry, first instance `bput-u8`. Measured:
   `bput-u8` is the name of the *refused TFn*, it is an ordinary def at
   `lib/lowering/tal/bytes.chiral:610`, and no port extern appears in the set.
   All 32 are missing the SAME callee shape, `<name>$0`, which is the TFn's own
   outlined block: `outline` (`lib/lowering/upper/lower.chiral:311-319`)
   extracts a non-tail `case` as `<name>$<n>` and adds its signature to `St`'s
   fn list, `compile-fn` (`:420`) returns `le-ok main extra` and discards
   `st-fns`, and the program-wide `CEnv` `lower-defs` builds from `def-sigs`
   never carries it. **So what stands between here and `ck-prog` on the shipping
   path is a `CEnv`-plumbing gap at the re-check call site.** The extern table
   is a different subject and this set says nothing about it.
   [[records/enforcement-arc]] EN-25 carries the measurement and
   `tools/test/opt-census.sh` R3 asserts the shape positively, with M5 as its
   falsifier.

   ⚑ **THE SHIPPING-PATH HALF EXPIRED 2026-09-08 AND THE CENSUS DID NOT.** The
   author ruled that `lowering/tal/check` stays OUTSIDE the compiler closure
   (`records/lenses/problems.md` PRB-70) and `b613a8f` cut the wiring, so **no
   judgment of the floor runs on the shipping path**: `opt-tfns` adopts
   `(fold t)` with nothing to consult. The census moved out with it and still
   runs, against the same checker, from `prog/optimizer-census.prog`. Re-measured
   at `38ecdba` over the blob the ruling left behind:
   `census tfns=1548 ok=1517 err=31 defs=1518 skipped=10 unfolded-ok=1517`. Every
   proportion above holds. One class, `call: unknown tal function`, first
   instance `bput-u8`, and all 31 callees the refused TFn's own `<name>$0` block.
   The 33 fewer defs are `check.chiral` leaving the blob. The `CEnv`-plumbing gap
   is unchanged and is still what stands between here and `ck-prog`.

   E16's title names the preserve-check and three of its four deliverables are
   built; E18's checker and reference interpreter exist unreached.

   ⚑ **THIS REQUIREMENT CAN CLOSE WHOLE AND A MEMORY-SAFETY HOLE STILL SHIPS.**
   Trigger: `docs/arcs/parts/diagnostics-L5.md` (`a14b298`, 2026-09-10), the
   design of `diagnostics/L5`. `nb-bslice-t` (`lib/lowering/tal/bytes.chiral:147`)
   is a hand-written `TIFn`, so unlike the two spans `enforcement/N17` names it
   **is** inside the region `ck-prog` would read. It would be accepted.
   `Instr`'s byte forms carry no relation between an index and a buffer:
   `(i-bget (dst I64) (ptr I64) (idx I64))` at `lib/lowering/tal/ssa.chiral:31`,
   typed `(tt-bytes) (tt-i64) -> (tt-i64)` by `ck-instr` at
   `lib/lowering/tal/check.chiral:216`, and `i-bput` and `i-bnew` the same at
   `:215` and `:217`. So the floor's judgment is target well-typedness and an
   out-of-range copy is well-typed. Measured the same day, against the committed
   `bin/chirality-bin` under `(ulimit -s unlimited; …)`:
   `(blen (bslice (str->bytes "abc") 0 99))` returns **99**, exit 0, a `Bytes` of
   99 over a 3-byte buffer, and `(bget (str->bytes "abc") 999999999)` is
   **SIGSEGV, exit 139**. Both run through instructions `ck-prog` types without
   complaint. The floor reaching the shipping path buys type preservation, which
   `docs/decisions/decision-preserve-check.md` already fixes as T0, and buys
   nothing here. `enforcement/N19` is the row.
3. **The check agrees with the compiler it checks.** **Root-caused 2026-09-03**,
   `records/enforcement-arc.md` EN-08 to EN-13. Re-measured on that day's blob:
   1,481 TFns, 727 accept, **754 reject, 50.9%** (the move from 1,504/743/761 is
   E182 at `65bec90`, `d26d7a1`). **The checker is wrong in 99.2% of it**, through
   two defects: an erased type-argument list that `tal-ty=?` refuses and no other
   rule reads, and a `tt-word` scrutinee `ck-term`'s case arm has no arm for,
   which contradicts `tal-ty=?`'s own first arm. Relaxing both, 1,475 of 1,481
   accept. **Both checker defects are repaired at `ddfbc27`** and Phase 22
   (`tools/test/tal-check.sh`) pins that the repaired check still refuses, with
   nine REJECT rows and three live mutants. Of the six survivors, the
   erased-binder register is **fixed at `40e8726`** (EN-14) and the probe reads
   **1,477 of 1,481**. ⚑ The four `$apply` dispatchers remain, and EN-15 is
   **answered 2026-09-04**: [[decisions/decision-erased-word-level]] settles the
   level. Their spelling is **E185**, minted the same day and unbuilt.

   ⚑ **The requirement has a second half nothing measured until 2026-09-04.**
   Agreement runs both ways, and [[records/enforcement-arc]] EN-20 measures a
   case where the check agrees with a compiler that is wrong. `arm-body`'s
   `(none)` arm emits the literal `0` as a whole function body; when the
   family's codomain is ground, `const 0` matches the declared return, `ck-prog`
   accepts, and the wrong code passes. The two instances in the compiler's own
   blob redden only because their codomain is `(List Asm)`. So the 1,477-of-1,481
   figure above measures the checker agreeing with the compiler and says nothing
   about either being right. **E188** owns that defect, and E188 is **built**.

   ⚑ **THE EVIDENCE GATE IS RED, AND THE CLAIM THAT NOTHING TECHNICAL IS LEFT
   WAS FALSE WHEN IT WAS WRITTEN.** The evidence for this requirement is Phase
   22, `tools/test/tal-check.sh`, which `tools/test/registration.sh` prints as
   `PEND  tal-check.sh -- it claims 22, which is inside Lane B's reserved 21-23
   band.` Run by hand at HEAD on 2026-09-05 it **exits 1** and reads
   **`20 ok, 1 FAIL`**. The failing row is
   `FAIL  G18 'def ck-prog' appears 1 time(s) in the compiler blob`. G18 asserts
   that `lowering/tal/check` stays OUTSIDE the compiler's closure, and
   requirement 4's wiring at `5b7478f` put it inside:
   `lib/lowering/compile-back.chiral:16` imports `lowering/upper/optimize` and
   `lib/lowering/upper/optimize.chiral:17` imports `lowering/tal/check`. G18 is
   therefore falsified correctly by the tree it measures.

   ⚑ **THE REDNESS WAS PRE-REGISTERED AND THE FOLLOW-THROUGH WAS NOT.**
   `tools/test/tal-check.sh:79-81`, written at `5b4fb71` two days before the
   wiring, says the row "goes red the day one of them is wired, and on that day
   the red row is a REMINDER to retire this gate. It reports no defect." That
   note rules out a compiler defect. It leaves the absent check exactly where it
   was, and it was never acted on: the wiring shipped and no file under
   `tools/test/` was touched ([[records/enforcement-arc]] EN-25). **What is left
   here includes technical work.** G18's fate is an author call and carrying it
   out edits a gate script, so this requirement waits on more than a number.

   ⚑ **G18 IS GREEN SINCE 2026-09-08, AND THE TREE MOVED RATHER THAN THE GATE.**
   The author ruled that `lowering/tal/check` stays OUTSIDE the compiler closure
   and that the wiring is the defect (`records/lenses/problems.md` PRB-70). G18
   keeps its polarity: it was neither inverted nor retired. `b613a8f` repointed
   the two importers at `lowering/tal/ssa`, where the typed IR they cited is
   actually declared, and cut `re-check`. Measured at that commit,
   `bash tools/test/tal-check.sh` exits 0 at **`21 ok, 0 FAIL`**, the row reading
   `G18 lowering/tal/check is OUTSIDE the compiler blob (840440 bytes, 0
   occurrences of 'def ck-prog')`. The two paragraphs above are the record of the
   red period and stand as written. What is still open in this requirement is the
   `$apply` work E185 owns and the author call below.

   The suite-phase-number author call is separate and still open: 21 through 23,
   contested across four documents ([[records/author-calls]]), and a session is
   barred from making it. Phase 22 sits outside `run-tests.sh`'s dispatch table
   under either answer, so the suite line does not carry it today.
4. **The optimizer's re-check runs, or E17 says why it does not.**
   **REOPENED 2026-09-08 by the author's ruling**, `records/lenses/problems.md`
   PRB-70 and commit `b613a8f`, stated in full in the last block of this
   requirement. It read **CLOSED 2026-09-05 on the first branch**,
   [[records/enforcement-arc]] EN-24, and ⚑ **the closure was short of its own
   evidence**, two paragraphs down. Everything between here and that last block
   is the record of the closure and stands as written.
   `lib/lowering/compile-back.chiral:16` imports `lowering/upper/optimize` and
   `lower-defs` hands every emitted TFn to `re-check`, adopting the residual
   only through `chk-ok`, which ck-fn has to form. Measured on the promoted
   binary: **1,582 TFns per self-compile, 1,550 `chk-ok`, 32 `chk-err`**, and
   the un-folded baseline accepts the same 1,550, so the fold costs no
   acceptance. The 32 are `call: unknown tal function` on port externs and are
   requirement 2's. Fixpoint `F2 == F3 == F4` at 1,241,464 bytes,
   `391 passed, 0 failed`, `91 roots built, 0 failed`, gate PASSED on the day of
   promotion. Re-run at HEAD 2026-09-05: `391 passed, 0 failed`,
   **`92 roots built, 0 failed`**, gate PASSED, exit 0. The extra root is
   `prog/e197-recording-sweep.prog`, added by E197 at `a2130c5`. Re-run again
   after this requirement's own gate landed: `391 passed, 0 failed`,
   **`93 roots built, 0 failed`**, gate PASSED, exit 0. That extra root is
   `prog/optimizer-census.prog`.

   ⚑ **THE CLOSURE SHIPPED NO GATE, LEFT ONE RED, AND RESTS ON A PROBE THAT IS
   NOT IN THE TREE.** [[records/enforcement-arc]] EN-25 measures all three.
   `git show --stat 5b7478f` touches `bin/chirality-bin`,
   `lib/lowering/compile-back.chiral` and `lib/lowering/upper/optimize.chiral`,
   and **zero files under `tools/test/`**; `e7c27e7` seven minutes later is
   documentation. Every other element that landed this week shipped a gate in
   its own step commit: E186 `capture-fields.sh` (`f1d86b7`), E188
   `apply-spine.sh` (`bd367bf`), E187 `defunc-blame.sh` (`7a0b3fd`), E196
   `encoding.sh` (`799bf06`), E197 `recording.sh` (`a2130c5`). Grep over
   `tools/test/` for `compile-back`, `optimize`, `opt-tfns` and `chk-ok` finds
   no assertion about the wiring, so **cutting the wiring would leave the suite
   at `391 passed, 0 failed`**. The one gate over the module the wiring pulled
   into the closure, Phase 22, is red at HEAD and sits outside the dispatch
   table, so nothing runs it. And the `1,582 / 1,550 / 32` figure the closure
   rests on came from a probe outside `lib/` and `prog/` that was never
   committed: nothing under `prog/` or `tools/` mentions `opt-tfns`, and nothing
   in the tree reproduces `1,582`.

   **What is built, what is unverified, what is owed.** Built: the import,
   `opt-tfns` on `lower-defs`' `le-ok` arm, the `chk-ok` adoption, and a fixpoint
   at 1,241,464 bytes under a green suite. Unverified: that the re-check runs on
   a shipping compile at all, because no gate reads it and the suite is
   indifferent to its removal. Owed: a gate that reddens when the wiring is cut,
   and a committed form of the probe behind `1,582 / 1,550 / 32`, which is also
   requirement 2's scope statement. That owed gate has no element.
   **Whether this requirement reopens is the author's call and this file does
   not make it.**

   ⚑ **BOTH OWED ITEMS SHIPPED 2026-09-05, AND NEITHER CHANGES THE `CLOSED`
   MARKER, WHICH IS THE AUTHOR'S.** `prog/optimizer-census.prog` (`7a62965`) is
   the committed probe and reproduces all three numbers exactly.
   `tools/test/opt-census.sh` (`d7ccad8`) is the gate: six rows, six mutants,
   **`opt-census: 12 passed, 0 failed`**, out of dispatch by a `not-a-phase:`
   declaration on the route eight sibling gates take. It reddens on each of the
   three cuts this requirement was closed without: **M1** comments out the
   import at `lib/lowering/compile-back.chiral:16` and reverts `opt-tfns` to the
   identity, which is the tree exactly as it stood before `5b7478f`, and R5 and
   R6 both go red; **M2** keeps the call to `re-check` and adopts the residual
   without `chk-ok`, and R5 alone convicts it; **M3** regresses the accept count
   from 1,550 to 358, and R2 and R3 go red. Every row carries a falsifier that
   was built and run, so no row here is one of requirement 6's.

   ⚑ **AND THE GUARD IS INERT ON THE COMPILER'S OWN BLOB.** A compiler with
   `re-check` forced to answer `chk-ok` emits **byte-identical** output for
   `prog/compiler.prog`'s blob against the guarded one, 1,241,464 bytes each.
   None of the 32 refused TFns carry foldable work outside the block that
   outlined, so the residual the check refuses and the fallback it adopts emit
   the same code. The check runs on every compile and, on this blob, refuses 32
   residuals that would have cost nothing. R5 is therefore measured on
   `tools/test/samples/opt_census_outline.prog`, the smallest program where the
   refusal is observable, beside a control that must not move. What the wiring
   buys today is the shape of a guarantee rather than a change to what ships.

   ⚑ **THE COLLISIONS THIS REQUIREMENT WAS WAITING ON WERE ALREADY GONE.** The
   eleven E154 names were prefixed `tck-` at `5b4fb71` and `lowering/tal/check`
   loads beside the compiler's whole blob today, measured by loading it. What
   `optimize` still owed was two homonyms of its own, `cenv-get` against
   `lowering/mach/emit-core` and `two-srcs` against `lowering/tal/erase`, both
   in a module nothing imported. EN-16 stays open on its own subject, the five
   duplicated defs, and no longer blocks this requirement or requirement 2.

   ⚑ **THE REWRITE IS `fold` ALONE, AND E17's DCE IS A LIVE MISCOMPILE.**
   `optimize` is `re-check ce (dead (fold fn))`. Wired whole it reaches a
   fixpoint and the compiler miscompiles itself: `293 passed, 98 failed` with
   `91 roots built, 0 failed`, so every program still compiles and many compute
   the wrong value. Attributed over `tools/test/row.sh` by two single-generation
   builds: `fold` alone `42 passed, 0 failed`, `dead` alone
   `33 passed, 9 failed`. **`re-check` accepts the dead residual**, which is
   EN-19's shape a second time: the `Checked` sum proves ck-fn ran and says
   nothing about meaning. Repairing `dead` is E17's remaining work and it is
   not this requirement's.

   ⚑ **REOPENED 2026-09-08: THE WIRING THIS REQUIREMENT CLOSED ON IS CUT.** The
   author ruled that `lowering/tal/check` stays OUTSIDE the compiler closure and
   that the wiring is the defect (`records/lenses/problems.md` PRB-70). Three
   measurements are named in the ruling. The wiring put `ck-fn` in the blob and
   never `ck-prog`, so requirement 2's subject still has zero call sites. A
   compiler with `re-check` forced to answer `chk-ok` emits a byte-identical blob
   at 1,241,464 bytes, so the wiring bought no shipped byte. And keeping it
   charged the BUILD RULE on every edit of `check.chiral` and cost
   `tools/test/tal-check.sh` the scratch-`lib/` mutant harness G18 exists to
   license.

   Carried out at `b613a8f`. `lib/lowering/upper/eff-lower.chiral:20` and
   `lib/lowering/upper/optimize.chiral:17` both cited `lowering/tal/check` for a
   typed IR declared at `lib/lowering/tal/ssa.chiral:21-40`, and both are
   repointed there. `re-check`, `Checked`, `chk-ok` and `chk-err` moved whole to
   `prog/optimizer-census.prog`; `lower-defs`' `opt-tfns` adopts `(fold t)` with
   no verdict to consult. The compiler rebuilt to `C1 == C2` at **1,220,984
   bytes**, 20,480 fewer than the 1,241,464 above, which is `check.chiral`
   leaving the blob; the blob itself is 840,440 bytes against 855,545 and holds
   zero `def ck-prog`. `tools/test/run-tests.sh` reads **`412 passed, 0 failed`**,
   `93 roots built, 0 failed`, gate PASSED, matching a pre-change baseline taken
   in a clean worktree at HEAD. `tools/test/tal-check.sh` reads `21 ok, 0 FAIL`.

   **What the requirement now needs.** The first branch is gone: no re-check runs
   on the shipping path. The second branch is open and unwritten, because E17's
   ledger row does not yet say why it does not run. The census survives as the
   measurement it always was, taken from outside the closure:
   `tools/test/opt-census.sh` at `38ecdba` reads **`opt-census: 8 passed, 0
   failed`** over `census tfns=1548 ok=1517 err=31 defs=1518 skipped=10
   unfolded-ok=1517`, four rows and four mutants, 7s wall against 49s. R5, R6 and
   mutants M1 and M2 asserted the wiring and retired with it, and the fixtures
   `tools/test/samples/opt_census_outline.prog` and `opt_census_control.prog`
   were R5's subject and its control and are removed.
   [[records/enforcement-arc]] EN-26 carries the measurement.

5. **Chirality's own tooling is chirality's.** Measured 2026-09-05 at `67d3d54`:
   **12,671 lines outside the language** against **782 native**, every `.prog`
   file:
   `prose-lint` 256, `paren-audit` 244, `test-runner` 134, `resolve` 104,
   `wield` 44. The **390** this requirement carried until 2026-09-04 was
   `test-runner` plus `prose-lint` and omitted the other three. ⚑ **The 12,450
   this requirement carried until 2026-09-05 is behind.** Four falsifier commits
   after `acc70d6` took the gate tier to 7,136 lines;
   [[records/tooling-classification]] TC-13 measures the corrected 12,671 and
   confirms the gate-tier four-tool count reproduces at **240** site for site.

   ⚑ **782 is the worse reading. 390 was the flattering one.** The two entries
   the 390 counted are the two entries anything reaches. `grep -rIn` over
   `tools/` and `bin/` finds no shell file, gate phase or CLI subcommand
   invoking `paren-audit.prog`, `resolve.prog` or `wield.prog`, so **392 of the
   782 sits at SEEDED**. TC-03 and TC-04 in [[records/tooling-classification]]
   carry the two whose replaced predecessor is still live beside them.

   The surface is the gate tier at 6,915 lines of shell,
   `tools/prose-lint/prose-lint.sh` at 223 with awk doing the matching, nine
   Python tools at 4,786, and `bin/chirality` plus `bin/chirality-resolve.sh` at
   526. Within the gate tier alone `grep`, `sed`, `sort` and `awk` run as **240
   invocations**, of which **30 are ones where `docs/arcs/text-tools-arc.md`
   records a built chirality composition**. The other 210 are judgments and wait
   on [[arcs/independent-judgment-arc]] J1, the distinctness criterion, which is
   rowed there as not started (TC-12).

   ⚑ **Every gate-tier line figure in this requirement is behind by at least
   `recording.sh`.** They were taken at `67d3d54` (2026-09-04 11:52). E197's
   gate, `tools/test/recording.sh` at **414 lines**, landed at `a2130c5`
   (2026-09-05 15:41), and E196's `tools/test/encoding.sh` at 306 landed at
   `799bf06` the same day. No corrected total is written here because none was
   measured.

   ⚑ **The 352 this requirement carried until 2026-09-04 was a word-occurrence
   count, presented as a call count with a composition behind every one.**
   `grep -ohE '\bgrep\b' tools/test/*.sh` and its three siblings return 149,
   100, 22 and 81, summing to exactly 352 at `acc70d6`. The occurrences include
   comments, the scratch filenames `g5.awk` and `g9.awk`, and the prose in
   `tools/test/matcher.sh` naming the tool the native matcher is graded against.
   TC-02.

   `lib/text/matcher.chiral` has one consumer.

   ⚑ **Some of it is correct and stays.** A comparator holding constants cannot
   be fooled by a mutated compiler, which is why `crypto.sh` prints from the
   fixture and compares in bash, and why `mutant.sh` substitutes in pure
   parameter expansion. Over-claiming that bucket replaces a safety property
   with a dependency. What is owed is the work a composition already covers.

   ⚑ **The reason is the OS rung rather than the gate.** Every classic tool
   that becomes a composition is one fewer thing an operating system written in
   this language has to trust, and a resolver and a text tool are needed long
   before a test harness is. Taking the ground now is cheaper than migrating a
   coreutils dependency later. `records/gate-audit.md` holds the measurement;
   `docs/arcs/text-tools-arc.md` holds the coverage table.

6. **Every gate row names a mutant that is actually run.** ⚑ **Widened
   2026-10-01 with [[goals/enforcement]] condition 4**: the gates themselves are
   gated, so a phase's tally reaches the headline, its verdict holds at any
   checkout depth, and a declared-out script states a true reason. Inherited from
   [[goals/enforcement]] and from `docs/definitions/testing-floors.md:261`. E173
   found two rows that could not fail; both were repaired at `e882568`.

   ⚑ **Widened 2026-10-03 from [[records/findings]] FD-73 and the author's
   ruling at `records/author-calls.md:549`.** Until then it read as one named
   mutant per gate row that exists. The rows and the mutants are now derived
   per element on every run: the gates the element's rules require (`N48`) and
   the minimal mutant set its code requires (`N49`), with every unfixtured
   premise and every live mutant a listed residue entry with a reason. A gate
   with no run mutant is the basic layer and reads gated, unproven; a gate reads
   as enforced only when its derived mutants ran and were killed. Cost decides
   which tier runs a mutant (`N44`) and exempts none.

   **Two halves, and they part company.** ⚑ *Registration.* Measured at HEAD
   2026-09-05: `ls tools/test/*.sh` lists **26** scripts, `run-tests.sh`
   dispatches **thirteen**, and **thirteen sit outside the dispatch table**:
   `run-tests.sh` itself, `apply-spine.sh`, `apply-word.sh`,
   `capture-fields.sh`, `crypto.sh`, `defunc-blame.sh`, `encoding.sh`,
   `map-integrity.sh`, `mutant.sh`, `opt-census.sh`, `recording.sh`,
   `registration.sh` and `tal-check.sh`. `registration.sh` prints the same split
   as `13 of 26 scripts are outside the dispatch table by their own
   declaration.` and reads `9 passed, 0 failed` with G1 to G6 ok. The
   twenty-five and twelve this paragraph carried predate `opt-census.sh`,
   requirement 4's gate, added at `d7ccad8`; the twenty-four and eleven before
   them predate `recording.sh` at `a2130c5`. Every one carries a `not-a-phase:`
   declaration with a reason in its own header, which `registration.sh` G2 and
   G4 enforce, so no row is undeclared and that half survives each recount.

   ⚑ **ALL THIRTEEN WERE RUN BY HAND AT HEAD ON 2026-09-05. ELEVEN ARE GREEN AND
   TWO ARE RED.** The "built, runs green by hand" this paragraph carried was
   measured false for one and unmeasured for the rest; both halves are closed
   here.

   | gate | exit | reads |
   |---|---|---|
   | `apply-word.sh` | 0 | `11 ok, 0 FAIL` |
   | `apply-spine.sh` | 0 | `11 ok, 0 FAIL` |
   | `capture-fields.sh` | 0 | `9 ok, 0 FAIL` |
   | `crypto.sh` | 0 | `8 ok, 0 FAIL` |
   | `defunc-blame.sh` | 0 | `11 ok, 0 FAIL` |
   | `encoding.sh` | 0 | `9 passed, 0 failed` |
   | `mutant.sh` | 0 | the matrix, `fixpoint=C1==C2` on every row |
   | `opt-census.sh` | 0 | `12 passed, 0 failed` |
   | `recording.sh` | 0 | `12 passed, 0 failed` |
   | `registration.sh` | 0 | `9 passed, 0 failed` |
   | `run-tests.sh` | 0 | `391 passed, 0 failed`, `93 roots built, 0 failed`, gate PASSED |
   | `tal-check.sh` | **1** | `20 ok, 1 FAIL` on G18 |
   | `map-integrity.sh` | **1** | `869 rows, 176 stale` |

   ⚑ **THREE OF THE THIRTEEN MOVED BY 2026-09-08 AND THE TABLE ABOVE IS THE
   2026-09-05 READING.** Re-measured at `38ecdba`:

   | gate | exit | reads |
   |---|---|---|
   | `tal-check.sh` | 0 | `21 ok, 0 FAIL` |
   | `opt-census.sh` | 0 | `8 passed, 0 failed` |
   | `run-tests.sh` | 0 | `412 passed, 0 failed`, `93 roots built, 0 failed`, gate PASSED |

   `tal-check.sh`'s red was requirement 3's: G18 asserts `lowering/tal/check`
   stays outside the compiler closure and requirement 4's wiring put it inside,
   so the row was falsified correctly. The author ruled on 2026-09-08 that the
   wiring is the defect (`records/lenses/problems.md` PRB-70), `b613a8f` cut it,
   and G18 is green with its polarity unchanged. `opt-census.sh` lost the two
   rows and two mutants that asserted that wiring and kept the four that measure
   the census, so twelve checks became eight. `run-tests.sh`'s figure grew with
   the gates added between the two dates.
   `map-integrity.sh`'s red is a separate defect dated 2026-08-31: 176 of its
   869 `.planning/MIGRATION-MAP.tsv` rows point at paths the migration moved. It
   is not this requirement's subject and it is not fixed here. Whether any
   of the thirteen *should* be dispatched is the suite-phase-number author call,
   the same one requirement 3 waits on ([[records/gate-audit]] GA-10, still OPEN
   for that reason).

   ⚑ *Rows nothing can move.* Two rows in [[records/gate-audit]] stay OPEN with
   stated reasons. **GA-04**: `ba62549` took `profile-target.sh` from 1 of 31
   rows reddened to 23 of 34, but twenty of the twenty-three come from one
   coarse mutant, and **eleven rows are reddened by nothing** — `target with one
   requirement`, `target with several requirements`, `profile with one clause`,
   `profile name is not a symbol`, and seven `top_target` refusals. Left open on
   measured churn: eleven message-rename mutants and eleven compiler builds on a
   phase that already went from 2 s to 27 s. **GA-08**: the `(memory ...)` rows
   are quantified over an empty set of consumers. `mk-profile`'s `me` field is
   read by nothing in `lib/`, and no mutant of the discipline's *meaning* can
   exist until something consumes it, which is a compiler change and an author
   call about what a memory discipline is for. GA-01 and GA-10 are the other two
   open rows.

   ⚑ **THIS REQUIREMENT QUANTIFIES OVER ROWS THAT EXIST, SO A CLASS WITH NO ROW
   IS INVISIBLE TO IT.** Trigger: `docs/arcs/parts/diagnostics-L5.md`
   (`a14b298`, 2026-09-10). Its §3 item 5 measures that no phase of
   `tools/test/run-tests.sh` exercises an out-of-range slice. Re-verified here
   at `0ffa1ae`: `grep -rn 'str-sub\|bslice' tools/test/` returns nine files and
   **every hit is in range**. Seven are `(bslice (pack-u32 c) 0 1)`, a one-byte
   slice of a four-byte buffer; `crypto.sh:217` slices to `(blen sealed)`;
   `doc.sh:280` is a mutant that *adds* a clamp. `pretty.sh:35` G11b asserts
   that **neither `str-sub` nor `str-starts-with` is called**. So the gate tier's
   entire contact with the tree's two most-called primitives is safe by
   accident, and requirement 6 is satisfied throughout: every row that exists
   does have a mutant. A suite can read `412 passed, 0 failed` while a primitive
   reads before and after its buffer under two names. What this requirement
   cannot see is a bug class with **zero** rows, and
   `docs/definitions/bug-classes.md` carries eleven of them at state `none`,
   including *"buffer overread and overwrite | bounds on indexing | none.
   `str-sub` reads past its buffer today"* with a blank element cell.
   `enforcement/N21` is the row. Whether the requirement itself widens from
   row-quality to class-coverage is an author call, below.

7. **Every rewrite the optimizer adopts, and every translation that changes emitted code, carries evidence that its output means
   what its input meant, and a rewrite or translation without that evidence is refused.** An
   optimization is a rewrite, and a rewrite is a claim the compiler makes about
   its own work, which is [[goals/enforcement]] condition 2's subject
   (`docs/goals/enforcement.md:29`). Requirement 4 asks whether the re-check
   runs, and the re-check it names is `ck-fn`, which judges the residual's
   shape: [[records/enforcement-arc]] EN-24 measured it accepting `dead`'s
   residual while `dead` alone grades `tools/test/row.sh` at `33 passed, 9
   failed`. So requirement 4 can close with a miscompiling pass inside it, and
   this requirement is the half it leaves open. ⚑ **Widened to translations by the author's ruling of 2026-10-03, `records/author-calls.md:556`.** Until then it named optimizer rewrites alone. It covers every pass that changes emitted code, translations such as closure conversion as well as rewrites, and a translation carries its own value-agreement evidence beside the whole-pipeline T1 and the typed T0, checked by something other than the pass that produced it. The author's reason, verbatim: *"Nothing should ever check itself. And there should never be one source of truth or one axis of verification"*. `enforcement/N50` is the translation half.

   Observed in two halves. First, a value check over a named corpus that
   reddens on `dead` today and stays green on `fold`, so the defect this arc
   already carries is the check's standing falsifier (`enforcement/N23`).
   Second, each arm of `fold-prim` and `fold-cmp` checked once against the
   operation the backend emits for it, over a boundary operand table, with a
   mutant arm the table convicts (`enforcement/N24`).

   State 2026-09-29: open, and nothing runs. `fold` is adopted unjudged at
   `lib/lowering/compile-back.chiral:250`. The target evaluator the check would
   use sits at zero importers and does not define three of the eight operations
   `fold` rewrites: `eval-prim` (`lib/lowering/tal/eval.chiral:86-95`) carries
   `+`, `-`, `*`, `/` and `%` and answers `(v-i64 0)` for anything else, while
   `fold-cmp` (`lib/lowering/upper/optimize.chiral:68-73`) folds `=i`, `<i` and
   `<=i`, which the lowering emits as `i-prim` (`lib/lowering/tal/erase.chiral:97-99`).
   Read 2026-09-29 and never run.

   ⚑ **Where the check runs is an author call.** PRB-70 ruled the checker
   outside the compiler closure (`records/lenses/problems.md:986`),
   `docs/decisions/decision-self-verification.md:175` names translation
   validation *"per compilation"*, and goal condition 3
   (`docs/goals/enforcement.md:34`) wants the re-check *"running in the shipping
   compile"*. FD-55 prices a validator beside every compile at 1.1x to 4x of a
   pass's own time, and no goal condition holds the compiler's own time. Either
   placement satisfies this requirement, and `N23` records which one the author
   takes. What a rewrite buys in emitted code belongs to [[goals/emitted-speed]],
   and FD-55's `element:` field sorts each surveyed design into its two halves. ⚑ **Ruled.** `records/author-calls.md:117` took both placements on 2026-09-29, the gate now (`N23`) and the check inside every compile scheduled (`N43`). The in-compile half's process was placed 2026-10-03 at `:558` by the session's derivation, open to veto: the type checker's process, outside the compiler, the compiler emitting each rewrite as a before-and-after pair and the checker judging each one. The author ruled the one fork, verbatim *"a"*: a failed rewrite refuses the compile, naming the rewrite.

⚑ Requirement 3 is the one that gates the rest. E16's scope and E18's both
stop short of it as written, so no element owns it.

## Roster

Sixty-one rows. ⚑ *Fifty-five until 2026-11-01: `N56` to `N61` came from the author's question on the effect row ([[records/enforcement-arc]] EN-60).* ⚑ *Fifty-four until 2026-10-08: `N55` came from `E208` step 7's reach census, which found `prog/wield.prog` unreached and owned by no row ([[records/enforcement-arc]] EN-59).* ⚑ *Fifty-two until 2026-10-06: `N53` and `N54` came from the author's ruling of that day at `records/author-calls.md:708` ([[records/enforcement-arc]] EN-57).* ⚑ *Fifty-one until 2026-10-04: `N52` came from the author's rulings of that day at `records/author-calls.md:703`, `:730` and `:731` ([[records/enforcement-arc]] EN-56).* ⚑ *Forty-nine until 2026-10-04: `N50` and `N51` came from the author's rulings of 2026-10-03 at `records/author-calls.md:556` and `:557` ([[records/enforcement-arc]] EN-53).* ⚑ *Forty-seven until 2026-10-03: `N48` and `N49` came from [[records/findings]] FD-73 and the author's direction of that day ([[records/enforcement-arc]] EN-44).* ⚑ *Forty-five until 2026-10-02: `N46` and `N47` came from the raw-layer ruling of [[decisions/decision-program-kinds]] ([[records/enforcement-arc]] EN-43).* ⚑ *This read twenty-six and missed `N27`, opened 2026-09-30 from the `N26` audit; `N28` to `N38` came from [[decisions/decision-full-enforcement]] on 2026-10-01 ([[records/enforcement-arc]] EN-39), and `N39` to `N45` from the design parts' residue the same day (EN-40).* Five are the minted `E184-E188` band, four are older catalog
rows this arc owns, three came from the 2026-09-06 native-tests ruling, five
came from the TAL conformance findings on 2026-09-08, four came from the
`diagnostics/L5` design on 2026-09-10, `N22` came from `PRB-82` on
2026-09-10, `N23` and `N24` came from FD-55 on 2026-09-29, and `N25` and `N26`
came from the author's 2026-09-30 ruling homing `E39` here. Groups: `attribution` is
what the compiler states about its own work, `floor` is the typed-assembly floor
and its adoption, and `tooling` is the gate tier owning itself.

⚑ **A fourth group, `safety`, added 2026-09-10.** What the compiler refuses
about a program's own memory access. The three standing groups are the
compiler's account of its own work, the floor it lowers to, and the tier that
gates it, and none of them holds a rule that refuses an out-of-range index.
`N18`, `N20` and `N22` are its rows. That the arc had no such group until a design run
on another arc measured the hole is itself the finding
([[records/enforcement-arc]] EN-31).

⚑ **A fifth group, `effect`, added 2026-09-30.** What the checker refuses about
what a program crosses. `N9` lowers an effect claim and sits in `floor`; no
group held the claim itself until [[records/author-calls]] homed `E39` on this
arc, and `E171`, the refusal at the call, came with it
([[records/enforcement-arc]] EN-37). `N25` and `N26` are its rows.

| row | what | group | kind | origin | req | state | element |
|---|---|---|---|---|---|---|---|
| `enforcement/N1` | attribution: every def's fate is stated by the compiler, with evidence, and checked ⚑ **E184's R1 is the tree's def partition, established 2026-09-09 by [[decisions/decision-def-partition]]** and by [[records/enforcement-arc]] EN-28. That document is the outline the author asked for when ruling the 84-line `lower.chiral` partition neither retired nor repaired, and it lands entirely on R1 through R7, so **no second element is minted for the partition**. Three findings it owes this row's SPEC stage: **R2's three skipped classes are the wrong set** (it names `type-does-not-peel`, measured at 0 of 22,742 on definitions with no record produced; it omits `body-does-not-lower`, measured at 182 of the 347 refusals; and E187 added a fourth `SkReason` constructor after E184 minted); `lib/lowering/compile-back.chiral:271` files all 182 term-level failures as `(sk-extern er)`, which `lib/lowering/skip-diag.chiral:28` renders as the tag `"extern"`, and that is the mechanical cause of the five misattributed citations; and no committed instrument re-derives any def-level count, which `enforcement/N14` is now scoped to fix first. The 84 dead lines are retired inside this element's build cycle ⚑ **A fourth finding, 2026-09-10: R1's domain is amended and the SPEC stage is barred from spelling it.** R1, R6 and R7 each carry a ⚑ dated 2026-09-10 under `#### The seven requirements`, and [[records/enforcement-arc]] EN-29 is the run. The domain of the fate function stays the author's, priced at two options by [[records/findings]] FD-21 ⚑ **That bar is LIFTED 2026-09-10: the domain is ruled.** [[records/author-calls]] carries the row at `ruled` (`0ffa1ae`) and the ruling is `docs/examples/E184-def-fate-sum.md` §6 decision 1: the domain is the pre-pass def set plus what the pass created, and deletion is never a fate. [[records/enforcement-arc]] EN-30 is the run. R1, R6 and R7 each gain a second ⚑ under `#### The seven requirements`; R6 survives on one restated clause, the two-stage domain's construction at the pass boundary; the SPEC stage may now spell `FateRec`'s domain. What stays the author's is two arm-count sub-questions ⚑ **2026-11-19, from `lowering-and-emit/LE70`'s design, registered from 5ac3cc62:** `E184`'s SPEC (draft, 2026-09-11) is stale against `SkReason` today: it reads three arms (`E184` SPEC `:82`) and its step 4 targets `st-pois-defunc`'s two literals, which no live site builds; a `revisit` of `E184` against `LE70` is owed before it builds, and once `LE70` lands `E184` moves the profile in its own commit ⚑ **2026-11-19, from `E362`'s build, registered from 5ac3cc62:** `E184`'s catalog and ledger rows cite `gs-refs` in `prune-live`; `E362` deleted it (`291543b2`), and the prune now reads `sp-refd`'s set, so `E184`'s revisit re-aims those cites | attribution | law | new | 1 | open | `E184` |
| `enforcement/N2` | how the `$apply` dispatcher's erased domains are spelled at the lowering type level. ⚑ *The state read `open` until 2026-10-01 while `E185` was built and gated by Phase 25 (`docs/elements/ledger.md:329`)* | attribution | primitive | new | 3 | built | `E185` |
| `enforcement/N3` | the `$k<i>_<j>` capture constructor's field types: concrete, or the erased word | attribution | primitive | new | 3 | built | `E186` |
| `enforcement/N4` | the `sk-defunc` blame channel: `closconv` states why it dropped a family | attribution | law | new | 1 | built | `E187` |
| `enforcement/N5` | `arm-body`'s unreachable arm is reached, and an `$apply` arm returns a literal `0` | attribution | law | new | 3 | built | `E188` |
| `enforcement/N6` | lowering: pure to tal, register and slot allocation, non-tail case outlining, preserve-check ⚑ **The title's fourth deliverable has a definition since 2026-09-08 and its second is measured absent.** `docs/decisions/decision-preserve-check.md` settles preserve-check as two rungs, T0 and T1, split by `ttype`'s `Maybe`, so the fourth deliverable is `N13` and `N14` together and giving `ck-prog` a call site does not discharge it: FD-20 and PRB-77 measured `ck-prog` as `(-> CEnv Prog TckR)` with both arguments target-level, which witnesses target well-typedness alone. LIM-19 measured the second: there is no register allocator, `nregs` (`lib/lowering/tal/ssa.chiral:40`) is a fresh-register high-water mark and `lib/lowering/mach/emit-core.chiral:533` hands it to `(mach-pro m)` for one stack slot per SSA register, so slot allocation is what is built | floor | primitive | new | 2 | open | `E16` |
| `enforcement/N7` | the optimizer's re-check runs, or the element says why it does not ⚑ **2026-09-29: `dead`'s repair is re-admitted only under `enforcement/N23`.** EN-24 measured `ck-fn` accepting the miscompiling residual, so the re-check this row names cannot refuse it, and a repair re-admitted on that re-check alone is graded by an instrument already shown blind to the defect. `specialize` also runs it: its body ends in `(dead (fold ...))` at `lib/lowering/upper/optimize.chiral:256`, so adopting that pass, `emitted-speed/X10`, ships `dead` with it | floor | tool | connect | 4 | open | `E17` |
| `enforcement/N8` | the typed-assembly checker and reference tal interpreter reach the shipping path ⚑ **The interpreter half is now named and it is half of a pair this row does not hold.** FD-20 and `docs/decisions/decision-preserve-check.md` place `lib/lowering/tal/eval.chiral` (187 L, zero importers) as T1's target evaluator; its source-side counterpart `lib/evidence/interp.chiral` (109 L, zero importers) is E15's and sits outside E18, and T1 buys nothing until both are required to agree. `N13` carries the pair. What stays here is the call site `ck-prog` has never had, PRB-15 | floor | tool | connect | 2 | open | `E18` |
| `enforcement/N9` | effectful lowering: the effect row's tal shadow plus a preserve-check over the effect claim ⚑ **The phrase in this title is defined since 2026-09-08 and the effect side is unpriced.** `docs/decisions/decision-preserve-check.md` settles preserve-check as two rungs for E70 as well as E16, so this row owes an effect-side T0 and an effect-side T1. R7 of `.planning/TAL-CONFORMANCE-QUEUE.md`, the slice that asks what carries an effect claim at the target level, reads UNRUN, so no finding prices either rung and the row stays gated on `decision-effect-facets`. PRB-70's ruling repointed `lib/lowering/upper/eff-lower.chiral:20` at `lowering/tal/ssa` at `b613a8f`, so the module no longer carries the checker into the closure with it | floor | law | new | 2 | open | `E70` |
| `enforcement/N10` | the gate tier becomes chirality: 10,719 lines of shell in `tools/test/` against 1,775 native, on the `prose-lint` precedent where the checks moved into a `.prog` and the shell kept only the front end. ⚑ **BUILT 2026-10-08** (`E208`, steps 1 to 8, last `8558982`): the judge floor `lib/evidence/gate-judge.chiral` with its own phase 41 (`gate-judge: 28 passed`), the registration witness native in `prog/gate-registration.chiral` (`registration: 25 passed`, G1 to G9, C1 and C2, M1 to M16, MC1 and MC2), the reach census at `records/census-readings.md` CR-reach-1, `shell=12930 native=4461 reached=3398`; suite 540 passed, 96 roots, gate PASSED, compiler blob 897,657 B `cmp` identical at every step. Owed: G8 passes a line that reads a judge-naming variable and is no `judge_build` call ([[records/enforcement-arc]] EN-59) | tooling | tool | new | 5 | built | `E208` |
| `enforcement/N11` | every gate row names a mutant that is actually run, checked mechanically rather than per gate by hand ⚑ **Widened 2026-10-03 from [[records/findings]] FD-73 and the ruling at `records/author-calls.md:549`.** The witness reads `N48`'s and `N49`'s derived sets beside the run's traces and blocks on a required gate absent, a required mutant unrun, and a live mutant holding neither an owed fixture nor an equivalent entry, on [[decisions/decision-census-gates]]'s rule. A counted row no run mutant reddens prints gated, unproven and never reads as enforced; a `no-mutant:` line explains a row and exempts none, and cost picks the tier only, which answers the part's question 6. [[arcs/parts/enforcement-N11]] predates the widening and owes a revisit | tooling | tool | new | 6 | specced | `E213` |
| `enforcement/N12` | the TFn census as a gate: fold `ck-prog` over every emitted TFn and report accept, reject and the four reject classes. Three record rows rest on this number. The instrument that still cannot be re-run is `ck-prog`, which has zero call sites anywhere under `lib/` or `prog/`, so the four reject classes stay un-taken. The `ck-fn` half does re-run: `prog/optimizer-census.prog` under `tools/test/opt-census.sh` reads `census tfns=1548 ok=1517 err=31`, measured 2026-09-08 at `38ecdba`. It reads 1582/1550/32 before that date, over a blob that still carried `check.chiral`; PRB-70's ruling took the module out of the compiler closure and the probe imports it directly now. ⚑ It became buildable when E154's eleven collisions were prefixed away: measured 2026-09-06, **zero** names in `lowering/tal/check` collide with any module under `lib/`, so a probe imports the real checker instead of keeping a copy | tooling | tool | connect | 3 | specced | `E344` |
| `enforcement/N13` | the preserve-check's T1 rung: `lib/evidence/interp.chiral` (109 L) and `lib/lowering/tal/eval.chiral` (187 L), both at zero importers, reach a call site and are required to agree **over the definitions that lower**, **22,395** of the 22,742 globals the peel accepts once the 347 skipped at `lib/lowering/compile-back.chiral:270-271` have left, because T0's claim is target well-typedness and says nothing about which value a well-typed body returns. ⚑ **Re-scoped 2026-09-09 by [[records/enforcement-arc]] EN-27.** This row read `so ttype's (none) routes to detection instead of the definition leaving the artifact`, and that router has nothing to route: `ttype` has zero call sites and `term->ntalty` refuses 0 of 22,742. The 347 term-level skips leave this row's reach, having no tal image to run. The convicting case is unchanged, EN-20 sitting inside the lowered set. `docs/decisions/decision-preserve-check.md` settled 2026-09-08 that a preserve-check is two rungs and was amended 2026-09-09 so the rungs stack over one program rather than partitioning it; GAP-22 is the gap this row closes; FD-20 measured every published route to a preservation claim as a function of two programs, and measured these two evaluators as the independent writers `PRINCIPLES.md` §5's rung table requires before N copies buy anything. EN-20 is the case T1 convicts and `ck-prog` accepted. ⚑ `docs/elements/catalog.md:484` E169 half (a) already describes this instrument, is minted at ledger state `design`, and no arc names it (UNS-45), so whether this row adopts E169 or mints is the design stage's ⚑ **Question 3 ruled 2026-10-03 at `records/author-calls.md:552`, on the session's derivation, verbatim *"1-5 are good"*.** T1 claims agreement over every first-order definition that lowers, with inputs drawn from the types where no program produces them; a named corpus's reach would be narrower: `docs/decisions/decision-preserve-check.md:21-22` reads T1 *"over the same definitions"* as T0, and a narrowing would amend that decision. The 22,395 above counts every definition that lowers; the first-order share of it is unmeasured | floor | tool | connect | 2, 3 | specced | `E348` |
| `enforcement/N14` | `ttype` (`lib/lowering/upper/lower.chiral:35`, `(-> UT (Maybe TalTy))`) becomes total over the region a preservation lemma is stated on, or the skip at `lib/lowering/compile-back.chiral:268-270` is stated as a costed choice naming the region it excludes. FD-15 measured the published theorem as five lemmas each stated against a TOTAL function on types, so a lemma of that shape cannot be written over a partial non-injective `ttype`, and measured the divergence as starting in `lower.chiral` upstream of `tal-ty=?`. FD-16 surveyed seven production compilers and found every translation total on its input or aborting the whole compilation, with the drop-one-definition position unoccupied; the one production partiality, a HotSpot C2 bailout, keeps the refused method running from an already-verified class file. FD-20 measured the total type translation as a precondition of writing a typed preservation claim down at all ⚑ **Re-scoped 2026-09-09 by [[records/enforcement-arc]] EN-28.** The first branch is struck. The author ruled the 84-line partition **neither retired nor repaired** ([[records/author-calls]]) and asked for the partition the tree should actually have, outlined and documented; that is [[decisions/decision-def-partition]], which measures the proper partition as **E184's R1** and mints nothing. So `ttype` becoming total leaves this row, and the fifteen dead names (`lib/lowering/upper/lower.chiral:22-105`, zero consumers re-verified at `d3ee8ad`) go out inside E184's build cycle rather than on their own. **What stays here is the second branch alone**: the region the live translation excludes, re-derived by a committed instrument and stated with the number behind it. Measured 2026-09-09: 0 refusals over 22,742 globals, 153 over 4,902 extern signatures all `(t-primty "Pty")` and owned by E107, 347 skip records in three channels of which 182 are term-level. Nothing in the tree re-derives any of it, which is what the row now buys. The `kind` cell moves from `primitive` to `tool`: the deliverable is an instrument and a statement | floor | tool | new | 2 | specced | `E332` |
| `enforcement/N15` | `tal-ty=?` stops standing in for type equality while failing to be an equivalence, or the collapse is discharged at a site the producer writes into the artifact. PRB-74 measured the failure from the relation's own arms (`lib/lowering/tal/check.chiral:68-77`): `(tal-ty=? tt-i64 tt-word)` and `(tal-ty=? tt-word tt-str)` are both `true` while `(tal-ty=? tt-i64 tt-str)` is `false`, and `docs/decisions/decision-erased-word-level.md:44` is the argument for why transitivity is what would collapse the source type system. FD-17 surveyed five published discharges, the checked downcast, specialization, type passing, term-level type representations and a coercion calculus, and none of them lands inside a checker's equality relation, which is where this one lands; four of the five need an instruction naming the type it moves to. FD-16 measured GHC's `weak_eq`, the nearest shipping analogue, as an equivalence over three classes that runs only in the lint ⚑ **2026-11-19, from `lowering-and-emit/LE71`'s design, registered from 5ac3cc62:** `E345`'s cast order has no arm for `E346`'s `tt-rng`, `tt-ix` or `tt-ghost`, so an `i-cast` to a target holding one would forge a range, capacity or ghost fact; whichever of `E345` and `E346`/`E363` lands second refuses it | floor | law | new | 3 | specced | `E345` |
| `enforcement/N16` | `shape-eq` (`lib/lowering/upper/closconv.chiral:343-350`) splits domains the way defunctionalization's published criterion does, or the coarsening is stated as a costed choice. FD-18 measured the tree as on route one, whose criterion is equality of the source arrow type, and priced the repair at zero new `TalTy` constructors, zero new `Instr` forms and zero change to `tal-ty=?`, because `tt-data`, `i-con` and `tt-case` already are the closed sum, its injections and its dispatch, with the whole-program charge paid by `closconv-sig` over one `Sig`. PRB-76 measured the asymmetry `shape-eq` introduces: it answers `true` for any two non-arrows while `cod-key-eq` at `:365-376` sends ground codomains through `core-eq` exactly, so a family merges over its domains and splits over its codomain. `N2` and `N3` are two symptoms of that criterion and this row is the criterion | attribution | primitive | new | 3 | designed | `unminted` |
| `enforcement/N17` | `i-bnew`, `i-bget` and `i-blen` carry a result type, or they leave the checked IR. PRB-75 measured three of `Instr`'s eight constructors (`lib/lowering/tal/ssa.chiral:26-33`) binding a `dst` with no `ty` while `ssa.chiral:24-25` claims every value-defining form carries its annotation so the checker re-verifies independently of the kernel, and measured the checker supplying `(tt-bytes)`, `(tt-i64)` and `(tt-i64)` from its own constants at `lib/lowering/tal/check.chiral:215-218`, which is inventing the answer. FD-19 measured the tree on the type-per-definition route whose closure is that every value's type sits in the artifact, three annotations short of it, and measured `compile-fn` as the producer that would owe them and as owing nothing today because no pass in the typed SSA path originates a byte-cell instruction. FD-17 measured the JVM's `checkcast` and WebAssembly's `ref.cast` at exactly this heap-read position. The real byte cells are hand-written below the check at `lib/lowering/tal/bytes.chiral:54-67` and `lib/lowering/tal/sys-linkage.chiral:44-61`, which `ck-prog` never sees ⚑ **The boundary moved 2026-09-10 and the row's property does not reach the defect next door.** `nb-bslice-t` (`lib/lowering/tal/bytes.chiral:147-160`) and `nb-copy-t` (`:59-77`) are hand-written `TIFn`s in the same file, and unlike the two spans above they are typed IR that `ck-prog` **would** read and **would** accept: their instructions are well-typed and their indices are out of range. So this row's deliverable, a result-type annotation on `i-bnew` / `i-bget` / `i-blen`, closes the invented-answer defect PRB-75 measures and closes nothing about the operand relation. The bounds half is `enforcement/N19` and is not this row's | floor | primitive | new | 2, 3 | open | `unminted` |
| `enforcement/N18` | the byte/string floor reaches the refinement discipline the memory bank already built, or the judgment vocabulary gains a way to say a bound at all. **This is not a phantom feature.** [[banks/memory]] shard 3 is `mem-put-checked` (`lib/memory/mem-linear.chiral:26-28`), `(-> (0 n I64) (=> (1 p (Pool n)) (refine I64 (>= 0) (< n)) Bytes (Pool n)))`, CONFORMS as scoped, and E9's decision procedure is **built** at `lib/typing/refine.chiral` (168 L), imported by `lib/typing/kernel.chiral:18` and so inside the blob (`docs/elements/catalog.md:100`). The mechanism exists and the byte floor does not reach it: `Str` is `t-primty` (`lib/surface/syntax.chiral:29`), a bare primitive type with no index for a bound to reference, which `docs/arcs/parts/diagnostics-L5.md` §2 measured by four probes — `(refine I64 (<= (str-len s)))` is `load: unknown name s`, while the same bound against an erased index loads and refuses a bad call. [[banks/text]] shard A is the built floor and its own limits line names the defect. **The pair**: the primitive is the indexed carrier plus a `Judg` arm for bounds, `lib/typing/diag.chiral:97-110` holding 38 constructors and `docs/definitions/bug-classes.md` measuring that none of them says bounds; the consumer is the 250 calls through `nb-bslice` plus `bget`'s, which is what makes the bound worth carrying. Its language half is `text-tools/L6`, owed by `diagnostics-L5` §5 question 4 and **not opened by that run or this one** | safety | primitive | pair | 1 | designed | `unminted` |
| `enforcement/N19` | the checked IR's byte instructions carry a relation between an index and the buffer it indexes, or the floor states that memory safety is outside its claim. `(i-bget (dst I64) (ptr I64) (idx I64))` and `(i-bput (ptr I64) (idx I64) (val I64))` (`lib/lowering/tal/ssa.chiral:31-32`) name a pointer and an index with nothing between them, and `ck-instr` types them from its own constants at `lib/lowering/tal/check.chiral:215-217`. Measured 2026-09-10 against the committed binary: `(blen (bslice (str->bytes "abc") 0 99))` is **99** at exit 0 and `(bget (str->bytes "abc") 999999999)` is **SIGSEGV**, both through instructions the checker accepts. `lib/lowering/tal/ssa.chiral:24-25` claims every value-defining form carries its annotation *"so the checker re-verifies independently of the kernel"*, and an index with no bound is that closure one step short in a second direction from `N17`'s. FD-17 measured five published discharges and placed the JVM's `checkcast` and WebAssembly's `ref.cast` at exactly this heap-read position. **The pair**: the primitive is the instruction form; the consumers are the hand-written `nb-bslice-t` and `nb-copy-t` that would have to discharge it ⚑ **2026-11-19, from `lowering-and-emit/LE68`'s design, registered from 5ac3cc62:** once `bbuf-used` lowers a `Bbuf`'s length word, a trap that compares an index against that word would trap writes the type allows up to the capacity; the trap compares against the capacity the carried `tt-ix` names ⚑ **2026-11-19, from `lowering-and-emit/LE72`'s design, registered from 5ac3cc62:** `nb-copy`'s byte accesses, under both `nb-bslice` and the check-free `nb-bslice-in`, need `soff + n <= len(src)`, a sum outside `E346`'s domain, so once this row traps open accesses the check-free entry still pays a trap per byte unless `E41`'s sum reaches the lower walk (`LE72` R5) | floor | law | pair | 2, 3 | open | `unminted` |
| `enforcement/N20` | the census: which of the prelude's externs lower to a routine that reads or writes memory at a caller-supplied index, and which of those clamp. Committed, re-runnable, not a session probe. `docs/arcs/parts/diagnostics-L5.md` measured one entry of this population and named it `str-sub`; `lib/lowering/tal/erase.chiral:115` maps `str-sub` and `bslice` to the one routine `nb-bslice`, so the entry is two surface names. Measured here 2026-09-10, a **second** entry nothing in the tree records: `bget` (`lib/prelude/prelude.chiral:97`, `(-> Bytes I64 I64)`) reads at an unchecked index in both directions — `(bget (str->bytes "abc") 99)` returns 0 at exit 0, `(bget (str->bytes "abc") (- 0 999999))` is SIGSEGV. `bcat`, `brepeat`, `str-find-from` and the `nb-copy` callers are unmeasured. The row buys the size of the class rather than a repair: `E176` owns `nb-bslice`'s trap, `diagnostics/L7` `bget`'s, `E302` `str-find-from`'s negative start, `diagnostics/L8` the rest, and `E314` the pair's call sites, and without a number nobody can say whether `diagnostics/L5` closes the class or one of it | safety | tool | new | 1 | specced | `E198` |
| `enforcement/N21` | every class in `docs/definitions/bug-classes.md` at state `none` or `partial` names either a gate that reddens or the reason none can exist, checked mechanically. The document is `status: draft`, holds 28 classes across six categories, and its own note says *"adding a class with no element is expected"*, so the state column is prose that nothing re-derives. Requirement 6 as written quantifies over gate rows that exist and cannot see a class with zero rows, which is how a primitive that reads before and after its buffer under two names sits at `412 passed, 0 failed`. GA-08 in [[records/gate-audit]] is the precedent for the second branch: a row left OPEN with the reason that no mutant of the discipline's meaning can exist until something consumes it. **This is not `diagnostics/L5`'s gate.** That run's §6 already sizes a phase over the three range cases in both surface names inside `E176`; what this row buys is that the next class at `none` cannot be silent the same way ⚑ *Requirement 6 until 2026-10-01: [[records/author-calls]] ruled condition 4 counts gate rows and the class census is condition 1's.* ⚑ **Widened 2026-10-03 from FD-73.** A class's G and M cells roll up from `N48`'s premise census and `N49`'s kill matrix over the arms that say the class, and the census prints each class's rung: enforced when its derived mutants ran and were killed, gated and unproven when its gate has none run, or the first missing cell. It prints the share of classes at enforced. That share is the observable the author's aim reads against, *"like 60% of cases"* (`.planning/DISPATCH-QUEUE.md:225`); FD-73 §8 found no external measure of it, and no document states it as met before this census prints it | tooling | tool | new | 1 | open | `unminted` |
| `enforcement/N22` | a refinement atom names a value the program already has: `operand-ok?` (`lib/typing/kernel.chiral:1830-1834`) admits a saturated application of a total, `I64`-returning primitive over in-scope variables, and a `=>` value binder is visible to the refinement atoms of the seats that follow it. Today that function admits two value forms, `(v-lit-i k)` and a `(v-ne h sp)` whose spine is `nil` and whose head is `(n-var lvl)`, so `(refine I64 (<= (str-len s)))` is refused on two independent grounds: `load: unknown name s` from the binder scope, and `jg-refine-opnd-form` (`:1419`) on the operand's form whatever `s` is bound to. Both reproduce at HEAD, [[records/findings]] FD-26 item 1 and `docs/arcs/parts/enforcement-N18.md` §2. **`E41` is the wrong owner and its own SPEC is the measurement.** `docs/elements/specs/E41-region-types-SPEC.md` §1 scopes that element's arithmetic to a linear sum of atoms against an atom, `(<= (+ o s) cap)`, and lists *"the general/nonlinear refinement solver"* in its non-goals; §3 decision 2 resolves that E41 owns that sum and states the consumers it owns it for, regions and `E22`'s cursor and `E25`'s byte-cell faces. A saturated application falls outside that sum, and the binder scope carries no arithmetic at all, so `lib/typing/refine.chiral:7`'s arrow lands short of this row in both halves. That comment is compiler source inside the blob and is left standing: `PRB-79` and `PRB-82` carry the repoint and this row owns it. **The pair**: the primitive is the widened operand admission plus the binder scope, together with the term-keyed fact `Constraint` needs, its symbolic bounds being keyed by operand level today (`lib/typing/refine.chiral:14-19`); the consumer is `mem-put-checked` off its `(Pool n)` producer, which [[banks/memory]] §5 residue 3 calls *"the enabling sub-capability"* shared by two memory residues (`docs/banks/memory.md:362-366`), and the bound `enforcement/N18` §4 Shape 3 calls *"the enabling change, and it is what every other shape terminates at"*. FD-26 measured four of ten surveyed systems refusing this exact call on this one capability with no type-level index anywhere ⚑ **2026-11-19, from `lowering-and-emit/LE72`'s design, registered from 5ac3cc62:** a carried fact naming `(str-len s)` keys to no lowered position and is dropped by `E363`'s T1, so an upper proof resting on a length atom reaches `LE72`'s S.6 rewrite only where the caller re-derives it (`LE72` R8) | safety | primitive | pair | 1 | open | `unminted` |
| `enforcement/N23` | the per-rewrite value check: every rewrite the shipping path adopts, in `opt-tfns` and in the pool passes `X10`, `X11` and `E264` alike, runs under `lib/lowering/tal/eval.chiral` (`tal-eval`, `:130`) on its input and its output over a named corpus of TFns and arguments, and a disagreement refuses the rewrite and keeps the input. [[records/findings]] FD-55 §1 (`records/findings.md:1485`) measured this as nanopass's evaluable-language check and as `N13`'s T1 run per pass, cheaper than `N13` because both sides are the same IR. **Its standing falsifier exists**: `dead` alone grades `tools/test/row.sh` at `33 passed, 9 failed` and `ck-fn` accepts its residual (EN-24), so a check that stays green on `dead` measures nothing. **It quantifies over every pass the shipping path adopts, in `opt-tfns` or on the typed pool**, so the passes [[arcs/emitted-speed-arc]] schedules enter under it: an inlining step (`emitted-speed/X11`) owes its residual equal to the `let` it replaces under the evaluator (FD-55 §2, `:1493`), and a `specialize` call site (`emitted-speed/X10`) owes the Lambdamix shape, the residual equal to the original with its static inputs supplied (§3, `:1507`). Their effort and size counters are emitted-speed's and carry no correctness weight, because an aborted attempt keeps the call. **Two preconditions, read 2026-09-29 and not run.** `eval-prim` (`eval.chiral:86-95`) defines five of the eight operations `fold` rewrites and answers `(v-i64 0)` for `=i`, `<i` and `<=i`, which the lowering emits (`lib/lowering/tal/erase.chiral:97-99`), so the check would disagree with every comparison `fold` makes; that repair is E18's interpreter half, `N8`, and `N13` rests on the same evaluator. The evaluator omits the sysface (`eval.chiral:11`), so the corpus is pure TFns. **Where it runs is the author's**: on every self-compile inside the closure, or as a gate over the census the way `prog/optimizer-census.prog` runs `ck-fn` outside it. [[records/author-calls]] carries the call ⚑ **Ruled: both.** `records/author-calls.md:117` (2026-09-29) took the gate now and the check inside every compile scheduled; this row carries the gate half and `N43` the in-compile half, which `:558` (2026-10-03) places in the type checker's process, one rewrite at a time, a failed rewrite refusing the compile | floor | tool | connect | 7 | specced | `E343` |
| `enforcement/N24` | `fold`'s rules checked once: each arm of `fold-prim` (`lib/lowering/upper/optimize.chiral:60-67`, `+ - * / %`) and `fold-cmp` (`:68-73`, `=i <i <=i`) run against the operation the backend emits for the unfolded instruction, over a boundary operand table (0, 1, -1, the `I64` minimum and maximum, and their pairs), with a mutant arm the table convicts. This is Alive's route (FD-55 §4, `records/findings.md:1521`): a rule checked at its definition and re-run when the rule changes, at no cost per compile. `fold` is the one rewrite on the shipping path (`lib/lowering/compile-back.chiral:250`) and has been adopted unjudged since PRB-70 cut `re-check` on 2026-09-08. **The comparison is against the emitted instruction, because against `eval-prim` it agrees by construction**: both reach the same host operator per arm (`optimize.chiral:62-66`, `lib/lowering/tal/eval.chiral:90-94`), so an evaluator comparison can fail only on the guards, `fold-prim` refusing `b = 0` at `:65-66` where `eval-prim` divides unguarded at `:93`, and on the three comparison arms `eval-prim` does not define. The native side needs one arm folded and the same arm unfolded in one build: operands passed through a call are invisible to the fold, since a call kills the constant environment (`docs/benchmarks/OPT-CANDIDATES-2026-09.md:80-81`) | floor | tool | new | 7 | specced | `E333` |
| `enforcement/N25` | ⚑ **RESCOPED 2026-11-06 on the author's direction, [[records/enforcement-arc]] EN-62.** The first build is the set of `docs/arcs/parts/enforcement-N25.md` §8 question 2: the row form, `top`, region entries under their own `Region` kind, row variables, the order, join, the `subtype` arm, the membrane's widening and the projection, with K1 to K7 and `N61`'s gate. A bare `=>` covers the regions in scope (`records/author-calls.md:745`), and `row` is a term head everywhere (`:747`). Crossing entries and removal, described below, move to `N62`. The text below is the row as drawn. the effect row on the Pi: the seat `docs/decisions/decision-effect-facets.md:77-86` reserves beside the grade seats, holding a row of entries where `lib/surface/syntax.chiral:12` holds one bit, `(data Seat () (s-pure) (s-proc))`, plus the reserved row-variable seat, plus the algebra over both: join for sequencing, subsumption at application with contravariant domains, and removal of named entries. An entry is a crossing name or a label naming a type-level variable, so a row can name a region `s` an enclosing binder bound. The one bit becomes the row's empty or nonempty projection. `lib/typing/effects.chiral` (46 L) models join and subsumption over `(List Str)`, closed names and no variable, and nothing in the compiler blob imports it (`docs/elements/ledger.md:113`); the earlier build of this row was in the evicted oracle (`.planning/archive/handoffs/LANE-1-effect-row.md:1`). A trusted-core edit, reviewed as one (`decision-effect-facets.md:84-86`). **Scope against the catalog**: E39's title adds alarms and counter-effects (`docs/elements/catalog.md:169`). An alarm is a crossing carried in the row (`decision-effect-facets.md:72-76`), so this row types it; the handler that answers it and the continuation's resume-or-cancel offering are `E26`'s (`docs/examples/E26-alarm-control-flow.md:30-31`, `:134-139`), homed at [[arcs/diagnostics-arc]] (`records/homing-triage.md:105`), so no second row opens here. ⚑ **Entry removal moves here from `E26`.** That example rode row subtraction on `E26`. Removal is algebra and two consumers discharge entries, `E26`'s handler and `memory-discipline/M9`'s seal, so the operation is this row's and each consumer keeps the rule saying when a removal is sound. **Consumers**: `memory-discipline/M9`, which adds region entries and the seal's discharge over this row ([[records/findings]] FD-62); `E26`'s typed alarm, gated on `E39` (`docs/elements/ledger.md:114`); `N9`, which lowers this row to tal; `N26`, whose bit becomes this row's projection | effect | primitive | new | 1 | built | `E39` |
| `enforcement/N26` | the `->`/`=>` membrane refused at the call: a `->` body that reaches a crossing, transitively, is refused by the compiler that compiles everything. The bit is carried in the Pi (`lib/surface/syntax.chiral:12`) and refused nowhere: the three seams lived only in the evicted Python oracle, `lib/typing/kernel.chiral:898` and `:1001` say the native checker threads none of them, and the model's rules at `lib/typing/effects.chiral:34-46` are reached by nothing in the blob (`docs/elements/ledger.md:113`). Measured at `4f64d91` (`docs/elements/ledger.md:121`): a `(-> Str I64)` def calling a `=>` def prints and exits 7. P2 and P3 fix the direction (`docs/elements/catalog.md:491`); blast radius, granularity against `E160`/`E161`'s module-level port set, and inferring the obligation against annotating it are the design stage's. **Complete on the bit**: it needs no row, and once `N25` lands the bit is the row's projection, so the refusal becomes subsumption against the empty row and its corpus carries over. **Consumer**: `memory-discipline/M9`, whose sealed block is `->` and is pure only if this refusal exists (`docs/arcs/memory-discipline-arc.md:102`) | effect | law | new | 1 | built | `E171` |
| `enforcement/N27` | extern honesty: every extern declared `->` issues no syscall, so the membrane `N26` enforces rests on declared types that are true. `N26` reads a callee's written arrow as the trust root (`docs/arcs/parts/enforcement-N26.md` §5 row 10), and nothing checks an extern's arrow against what its lowering does. Measured 2026-09-30: 44 lines under `lib/` and `prog/` match `(extern NAME (->`. Opened by the orchestrator from the `N26` design audit's FLAG, EN-38 | effect | law | new | 1 | built | `E204` |
| `enforcement/N28` | extern signature agreement: an extern's declared signature is checked against the primitive it names, so a re-typed prim is refused. Measured 2026-10-01: `(extern str-len (-> I64 I64))` then `(str-len 0)` compiles and exits 139, and an extra argument is accepted ([[bug-classes]], null deref and FFI rows). Beside `N27`, which checks the arrow kind only | effect | law | new | 1 | open | `unminted` |
| `enforcement/N29` | no ambient crossing: `print`, `put`, `trace`, `env-get`, `time-mono` and `sleep-ms` become porttypes the profile hands to `main`, and an extern crossing with no capability parameter is refused (`docs/decisions/decision-effect-facets.md:20-24`, `:41-49`; [[bug-classes]], ambient authority) | effect | law | new | 1 | open | `unminted` |
| `enforcement/N30` | the cost grades: usage, time and space as grades of the kernel semiring, and a term whose cost exceeds its grade refused ([[decisions/decision-graded-kernel]]; [[bug-classes]], unbounded allocation and fuel). `E38` was held by no arc (`records/lenses/unspoken.md` UNS-05) and no goal condition named the grade (GAP-21) until condition 1 widened | effect | primitive | bind | 1 | designed | `E38` |
| `enforcement/N31` | arithmetic refusal: a division whose divisor may be zero and an `I64` operation that may overflow are refused, or carry a refinement that discharges them. Today `/` is declared bare (`lib/prelude/prelude.chiral:62`), a zero divisor traps at run time and overflow wraps silently ([[bug-classes]], integer overflow) | safety | law | new | 1 | open | `unminted` |
| `enforcement/N32` | compile-time evaluation reads totality: `fold`, `specialize` and pregeneration evaluate a subterm early only when the classifier proves it total (`docs/decisions/decision-graded-kernel.md:61-64`). Both halves are built and nothing in `lib/lowering/upper/optimize.chiral` reads the verdict. ⚑ 2026-11-07, `emitted-speed/X12` §7 R2: duplicating, dropping or precomputing an execution also needs the callee's effect row empty, so the early evaluation reads the row beside the verdict, and the verdict waits on `checker-core/CK22` (PRB-143) | floor | law | connect | 7 | open | `unminted` |
| `enforcement/N33` | the mediator's budget: the compiler's and the checker's own time and memory carry a stated bound, and a compile over it is refused (`PRINCIPLES.md:66-69`; [[bug-classes]], the mediator runs over budget) | attribution | law | new | 1 | open | `unminted` |
| `enforcement/N34` | the false-reject tax: each conservative checker's rejections of safe code are measured, and the sacrifice it takes is stated as a costed choice (`PRINCIPLES.md:137-142`). Measured today for `ck-prog` alone, through `N12` | floor | tool | new | 3 | open | `unminted` |
| `enforcement/N35` | the reference interpreter's comparison arms: `eval-prim` computes `=i`, `<i` and `<=i` as `fold-cmp` does. Today it answers 0 for all three (`lib/lowering/tal/eval.chiral:86-95`). The first precondition `N23` names, and `N13`'s target needs it ⚑ **Widened 2026-10-01 to the evaluator's whole residue from `N23`** (`docs/arcs/parts/enforcement-N23.md:290-291`, [[records/enforcement-arc]] EN-40). `eval-prim` also defines the ops on `dead`'s failing path and answers `r-err` for an op it lacks, where `:88` and `:95` answer `(v-i64 0)`; and `tal-eval` carries the literal table, so a `(i-const d (tt-str) ix)` evaluates to its string where `:131` reads every `i-const` as `v-i64`. One function and one table in one module make one row. `docs/definitions/bug-classes.md:95` reads the repair as unrostered | floor | primitive | new | 3 | specced | `E218` |
| `enforcement/N36` | a phase's verdict holds at any checkout depth: the R6 base binaries of Phases 25, 27 and 28 resolve by a hash pinned in the tree, and a phase whose base is missing fails with a named reason. Measured 2026-09-30 in a 50-commit clone: all three read `nobase`, fail, and skip 15 mutants ⚑ *Read "resolve by pinned hash, or the phase fails with a named reason" until 2026-10-04.* **Ruled 2026-10-03 at `records/author-calls.md:553`, on the session's derivation, verbatim *"1-5 are good"*: a gate's verdict may not depend on git history**, from [[goals/enforcement]] condition 4 (`docs/goals/enforcement.md:54-55`). The pin and the named failure both hold, and neither stands in for the other. A commit hash still needs the history it names, so whether the pin names a binary held where a shallow clone reaches it is the design's | tooling | tool | new | 6 | open | `unminted` |
| `enforcement/N37` | the registration witness reads its reasons: a declared-out script cites an open register row, the unported band is guarded, and a dispatched script's banner cannot call itself unregistered. Measured 2026-10-01: `tal-check.sh` is out on EN-25, which EN-26 fixed, and `mutant.sh` cites GA-01, which is retired | tooling | tool | new | 6 | open | `unminted` |
| `enforcement/N38` | the ledger checked against the dispatch table: a [[status-ledger]] row filed ENFORCED names a phase `tools/test/run-tests.sh` dispatches, and every element a dispatched phase names has a row. Measured 2026-10-03: ten built elements a dispatched phase names sit on no rung row, and Phases 1 and 31 are accounted by none (`docs/arcs/parts/enforcement-N38.md:118-120`) ⚑ *Read "until 2026-10-01 five built elements had none" until 2026-10-04.* ⚑ **Widened 2026-10-03 under the ruling at `records/author-calls.md:549`.** A row filed ENFORCED also names a mutant its gate's phase ran and that turned the gate red; a row whose gate no mutant reddens reads gated, unproven. The rung split this check reads landed at `70a780b` (`docs/definitions/status-ledger.md:153-168`) ⚑ *Read "[[status-ledger]]'s rung definitions owe that split" until 2026-10-04.* ⚑ *`req` read 1 until 2026-10-04 (the design audit's FLAG A, `0c4c956`): [[goals/enforcement]] condition 4 names this check (`docs/goals/enforcement.md:57-58`) and requirement 6 inherits that condition, so the row serves 1 and 6* | tooling | tool | new | 1, 6 | specced | `E209` |
| `enforcement/N39` | the gate ports: each script the suite dispatches, and each declared-out script that judges, becomes a native judge on `N10`'s floor under `N10`'s port protocol, keeps its phase number, and reads `direct` once ported. Measured 2026-09-29: 29 scripts under `tools/test/`, 12,183 lines, 22 dispatch lines. From `docs/arcs/parts/enforcement-N10.md:349`, whose §5 question 4 reads *"one element now, two rows owed"* (`:274`). A port keeps per-row coverage only once `E168`'s `Gate` carries a `MutRun` per row; `Gate`, declared at `lib/evidence/test-floor.chiral:534`, holds one per gate in its `adequacy` field, and that change is `E168`'s, rostered at `lowering-and-emit/LE22`. Waits on `N10`'s element, `E208` ⚑ *Also read "and on `N10` question 5, a native judge before `independent-judgment/J1` is ruled" until 2026-10-04. Ruled 2026-10-03 at `records/author-calls.md:545`: every gate ports to chirality and the ports wait on no independence rule ([[records/enforcement-arc]] EN-47)* | tooling | tool | new | 5 | open | `unminted` |
| `enforcement/N40` | the build half native: blob resolution, the `$CC` invocation and the mutant compilers run without a shell, so a ported gate builds its own candidate. From `docs/arcs/parts/enforcement-N10.md:350`: `mutant.sh:146` pipes a blob into the compiler, `run-filter` drops the input it takes (`lib/runtime/proc.chiral:133-148`), and `lib/ports/file.port:15` is the only creating extern, with no `mkdir` under `lib/ports/`. Its enablers sit on other arcs: the `mkdir` and `unlink` crossings beside `zero-python/Z5`, and `run-filter` feeding its input beside `tool-authority/TA8` | tooling | tool | new | 5 | open | `unminted` |
| `enforcement/N41` | each TFn's own signature checked equal to its source signature: `prog-fns` (`lib/lowering/tal/check.chiral:293-298`) builds the program's signature table from each `TFn`'s own `params` and `ret`, and nothing compares that against the signature `def-sigs` derives from the source definition of the same name (`lib/lowering/compile-back.chiral:77-80`). Unmeasured. From `docs/arcs/parts/enforcement-N12.md:248` | floor | law | new | 2 | open | `unminted` |
| `enforcement/N42` | fold's static case dispatch checked once at the rule level: a `tt-case` on a known constructor selects the matching nullary branch or the default (`lib/lowering/upper/optimize.chiral:124-136`, named fold's third rule at `:57`), and a mutant that picks the wrong branch reddens. Requirement 7 quantifies over every rewrite, and `N24` names `fold-prim` and `fold-cmp` alone. From `docs/arcs/parts/enforcement-N24.md:261` | floor | tool | new | 7 | open | `unminted` |
| `enforcement/N43` | the value checks inside every compile: `N23`'s per-rewrite check and `N13`'s T1 agreement also run on each compile, over inputs drawn from each function's type. [[records/author-calls]] ruled both placements on 2026-09-29, the gate now and the check inside every compile scheduled (`records/author-calls.md:117`); `N23` and `N13` carry the gate half, and `docs/definitions/verification-coverage.md` §8 places this half at L1. Four preconditions: the evaluators reach the type checker's process, outside the compiler, where PRB-70's ruling keeps the checker (`records/lenses/problems.md:982`); a compile budget, `N33`; type-drawn inputs counted as evidence, which `N13` question 3 grants; and `lib/evidence/interp.chiral:68` made total, owed at `lowering-and-emit/LE19`. From `.planning/DISPATCH-QUEUE.md:98` ⚑ *The first precondition read "reach the compile or a checker process", and the third "`N13` question 3", until 2026-10-04.* **The first was placed 2026-10-03 at `records/author-calls.md:558`** by the session's derivation, open to veto: a value check inside the compiler judges its own rewrites, so the check runs in the checker's process, the compiler emitting each rewrite as a before-and-after pair the checker judges one at a time. The one fork, ruled verbatim *"a"*: a failed rewrite refuses the compile, naming the rewrite. The ruling places the rewrites' check, and where `N13`'s in-compile T1 half runs it leaves unstated. **The third was ruled 2026-10-03 at `:552`**, on the session's derivation, verbatim *"1-5 are good"*: T1 draws its inputs from the types, where no program produces them | floor | tool | connect | 2, 7 | open | `unminted` |
| `enforcement/N44` | `mutant.sh`'s matrix runs where the suite reaches it: under a phase, at promotion, or on `N11`'s witness route. PRB-55 (`records/lenses/problems.md:770`, `owner: none`) measured `tools/test/mutant.sh` as the run-the-mutant rule made mechanical and run by hand, named by no dispatch line. `docs/definitions/verification-coverage.md` §8 puts a mutant too costly for every change at L2 beside this matrix. From `docs/arcs/parts/enforcement-N11.md:310` ⚑ **Widened 2026-10-03 to FD-73 §7 C1.** On a change, `N49`'s generation, filter and kill matrix run over the changed lines only, at most one mutant a line; the element's full derived set runs at promotion. Cost picks the tier and exempts no mutant (`records/author-calls.md:549`) | tooling | tool | connect | 6 | open | `unminted` |
| `enforcement/N45` | a run falsifier for each counted gate row no mutant reddens: `profile-target.sh`'s eleven (PRB-56, `records/lenses/problems.md:784`) and `linear-mint.sh`'s 22, where GA-07 reads `FIXED` over ten of 32 (`records/gate-audit.md:174`). `N11`'s witness declares these rows, each `no-mutant:` line with its reason and owning row, and reads them gated, unproven ([[records/enforcement-arc]] EN-49, EN-51); this row brings that count to zero ⚑ *Read "`N11`'s witness prints these rows `OWED`", and "whether cost may exempt a row is `N11` question 6, owed a register row by queue row FE10", until 2026-10-04.* From `docs/arcs/parts/enforcement-N11.md:311-312` ⚑ **Ruled 2026-10-03 at `records/author-calls.md:549`: cost exempts no row.** Each of the 33 owes a run mutant, an expensive one runs at `N44`'s promotion tier, and until it runs the row reads gated, unproven. The mutants this row writes by hand are the first rows `N49` derives for these two gates, and its derived set replaces the hand count once it runs ⚑ 2026-11-19: `N85` (`E370`) takes the eleven rows of sections B and C that judge `linear-binder-bad` (linear-mint.sh:173-243); this row keeps section A, the four E and F admit controls (:316, :334, :386, :389) and profile-target.sh. | tooling | tool | new | 6 | open | `unminted` |
| `enforcement/N46` | the raw layer's content rule, refused at load: a `.port` that holds a `def` or a `lam`, or declares no `extern` or `porttype`, is refused, and so is a `.chiral` that holds an `extern` or a `porttype` (`docs/decisions/decision-program-kinds.md:137-140`). The same judgment runs on every higher view's output before that output lowers, because every view is a parser that verifies its input lowers to this layer (`:142-144`); a `.prog` lowers by identity today, so its forms meet the `.chiral` arm. It owes a `Judg` arm the vocabulary can say, a registered gate, and a run mutant per arm. `cat-fenced` (`lib/module/loader.chiral:295-300`) is the precedent: a load-time refusal of a module whose content its coordinate forbids. Whether the rule is a refusal over read forms or a carrier per shape that cannot hold a forbidden form is the design's. Measured 2026-10-02 at `b377572` with the sexp mirror of `.planning/FORM-INVENTORY.md:28-35`: the nine `lib/ports/*.port` sheets hold 0 `def`, 0 `lam` and 51 externs, so the `.port` arm accepts every sheet today; 80 externs sit in 24 files elsewhere, 10 `.chiral` and 14 `.prog`, and 8 `porttype`s in 8 of those files; nothing checks either half (`.planning/FORM-INVENTORY.md:840`). **A question the design owes**: 18 `data` forms sit in five of the nine sheets and every sheet imports, while `:128-129` keeps `data` in `.chiral` and the table forbids only `def` and `lam`. Both arms and the views' check are one judgment over a module's toplevel forms keyed by its shape, so the splitting law makes them one row. **Blocking condition**: for the `.port` arm, none measured. The `.chiral` arm, with a `.prog` read by identity, refuses 24 files today and turns on at zero, so it waits on `enforcement/N47` for the prelude's 35 externs and on `tool-authority/TA15` for the other 45 and the 8 `porttype`s. Each view's call is its own arc's: `surface-syntax/SY3` for the coder front end, `file-types/K6` for `.prog`'s content ⚑ *2026-10-02, ruled: a `.port` may also hold `import` and a `data` one of its own crossings names; any other `data` is refused ([[decisions/decision-program-kinds]]).* | effect | law | new | 1 | specced | `E335` |
| `enforcement/N47` | the prelude's primitives move into a `.port`: the 35 `->` externs at `lib/prelude/prelude.chiral:59-104` and `:130`, each bound at link time like any crossing (`docs/decisions/decision-program-kinds.md:129-132`), leave the prelude, which keeps its `data` and `def` forms and uses the port by import. Compiler source, so it owes the build rule (`docs/definitions/working-discipline.md:15-40`) and a fixpoint. It reaches every importer of `prelude/prelude`, 344 files by a toplevel-import grep at `b377572`, unless the prelude carries the port's names to them. Three things the design settles. The port's coordinate: the prelude is `(cat A)` with its crossings empty by derivation (`lib/prelude/prelude.chiral:7-11`, `:15`), and `cat-fenced` refuses a `(cat A)` module that binds a crossing. The blob order: the prelude has no imports and opens the blob (`:12`). And whether an import carries a port's names onward. `enforcement/N27` keeps each moved `->` extern honest by its name at `load-extern`, wherever it sits (`docs/elements/catalog.md:653`), so it moves with no change. Citations that move when this builds: `N20`'s `:97`, `N31`'s `:62`, and `E198`'s census. **Blocking condition**: none measured. `N46`'s `.chiral` arm waits on this row | effect | primitive | new | 1 | specced | `E337` |
| `enforcement/N48` | the gate derivation, per element and on every run ([[records/findings]] FD-73 §7, G1 to G4). The element's rules, read as data, give its obligation list: every `Judg` arm it can return and every premise whose failure reaches that arm. Each premise owes one negative fixture refused with the expected arm, each rule one positive fixture, and each compound guard inside a rule n+1 cases, one per condition varied alone. A census accounts every premise as fixtured or as a residue entry with a reason and an owning row, on [[decisions/decision-census-gates]]'s rule, and every fixture's phase as dispatched. The row computes the required set and the census; each fixture is written by the element's own row (`checker-core/CK8`, `CK13`, `CK21` and kin). Measured 2026-10-03 at `82a803e`: the 38 arms of `Judg` (`lib/typing/diag.chiral:99-113`) are built at 42 sites in `lib/typing/kernel.chiral` and `lib/module/loader.chiral`, beside 18 lines building the other `Reason` arms, and 5 of the 38 have a refusal fixture in a dispatched phase ([[status-ledger]], the QTT core row). The premises sit as code at those sites, so whether the sites give G1 its list or the rules first owe a data form a generator reads is this row's design question. FD-73 §8: whether a premise list states the intent is undecidable, so a premise the rules omit stays a listed residue entry ⚑ **2026-11-19, from `lowering-and-emit/LE70`'s design, registered from 5ac3cc62:** the lowering's positive set, one lowered fixture per arm of `term->ncore` or `compile-fn`, has no row; this row's or `N49`'s next revisit decides whether the derivation owes it | tooling | tool | new | 1 | specced | `E210` |
| `enforcement/N49` | the mutant derivation, per element and on every run (FD-73 §7, M1 to M5). Candidates: one rule-disable mutant per refusal site, the premise negated, plus ROR, LCR, AOR, UOI and arm select, the statement-deletion analog at the element's decisions. A mutant whose built probe is byte-identical to the base's is dropped as equivalent or duplicate, the comparison `mutant_differs` already makes (`tools/test/mutant.sh:160`). The survivors run against `N48`'s gate set into a kill matrix, and the matrix's dynamically subsuming mutants are the element's required set, recomputed each run because the suite moves it. Every live mutant is a fixture `N48` owes or a residue entry marked equivalent with its reason. The element reports killed over generated minus listed-equivalent, printed beside the required set's size. `checker-core/CK26`'s rule mutant per judgment arm is this row's rule-disable half over the kernel. No source FD-73 read measures a score, an equivalence rate or a subsumption shrink on a type checker's refusal code (§8); the Siemens shrink to about 1.2% and the 7% and 21% the compiler comparison discards come from C and Java application code. This row's first run over `lib/typing/kernel.chiral` is that measurement | tooling | tool | new | 6 | specced | `E211` |
| `enforcement/N50` | the per-translation value check: every pass outside the optimizer that changes emitted code carries value-agreement evidence for its own output, checked by something other than the pass that produced it. Closure conversion first (`lib/lowering/upper/closconv.chiral`), then the drive `lib/lowering/compile-back.chiral:7` names, `NDef -> lower.LCore + TalTys -> compile-fn (SSA) -> erase-fn (neutral NFn)`. Requirement 7 widened to it by the author's ruling of 2026-10-03 at `records/author-calls.md:556`; the item came from the `N16` design's residue (`docs/arcs/parts/enforcement-N16.md:208`) and E4 item 50. **Beside `N13` and `N23`, inside neither**: `N13`'s T1 compares the source with the final tal image across every pass at once and names no pass, and `N23` compares one IR with itself under `tal-eval`. A translation's two sides are different IRs, so each owes a semantics on both sides, and which evaluators exist between the passes is unmeasured. `docs/decisions/decision-self-verification.md:175` names translation validation *"per compilation"*. Where the check runs is the design's, with `:558`'s placement of the rewrites' check, outside the compiler in the checker's process, as its nearest precedent | floor | tool | new | 7 | open | `unminted` |
| `enforcement/N51` | the promotion and commit gate: promoting a candidate compiler runs L2 and refuses on a red row, a commit runs L3, and a change to a test requirement lands only with the typed capability the ruling at `records/author-calls.md:625` requires. **Ruled 2026-10-03 at `records/author-calls.md:557`, on the session's derivation, verbatim *"1-5 are good"***: gated mechanically, because under `:625` a change to a test requirement is gated by a typed capability from a ceremony, and the commit is where such a change lands; which arc owns the row is clerical and goes with the integration pass, and queue row CI4 rosters it here. Today both run by hand under the build rule (`docs/definitions/working-discipline.md:19-21`): `bin/chirality:211-215` dispatches `compile`, `run`, `check`, `test` and `help` and no promote, and no hook or CI is measured (`docs/definitions/verification-coverage.md` §7 U3). Self-hosting conditions 1 to 3 carry no arc by design (`docs/goals/self-hosting.md:86-90`), so the build rule stays the procedure and this row is the gate on it. Consumers: `N44`'s promotion tier, where `N49`'s full derived set runs, and the L2 rows of `docs/definitions/verification-coverage.md` §3 ⚑ 2026-11-07: the commit half also owns the shared-tree land rule, a build made in a worktree and committed into the shared tree only when its base is an ancestor of the tip read once and the new commit's parent is that tip (PRB-150, PRB-151); `E271` and `E275` each write their own copy today. | tooling | tool | new | 6 | open | `unminted` |
| `enforcement/N52` | the bounded spawn: `nb-run-cmd` (`lib/lowering/tal/sys.chiral:1142`) changed in place so every child it starts runs under a deadline, seated here as option (B) by the ruling at `records/author-calls.md:703`. When the deadline passes the runner sends a gentle first signal, waits a grace, then kills the child's cgroup. **The grace is typed** (`:730`): a child the tree shows holds no handler for the first signal gets none, a child typed as cleaning up gets one, and a child the tree cannot type, an external ELF among them, takes the grace as a parameter of the run whose default is the strongest common published default, which the design derives from [[records/findings]] FD-114 §5 (five runners, 0 to 90 s) and states. **The kill is cgroup v2 `cgroup.kill`** (`:731`): each child runs in a cgroup of its own, so a descendant that called `setsid` dies with it (FD-114 §2, `LXCGROUPV2:1055-1059`). On a host with no writable cgroup v2 hierarchy the run is a refusal naming the missing hierarchy, and nothing falls back to a group kill, under `:553`. Timed out is its own outcome beside exited and signaled, and one `poll` loop drains stdout and stderr together and returns them apart (FD-100). Today the child redirects fd 1 only (`sys.chiral:1224`), the parent drains stdout to EOF before a `wait4` with options 0 (`:437`), and `nb-sys-poll` (`:302`) has no caller on this path. **Origin `new`, consumers named.** Under [[decisions/decision-primitive-with-consumer]] a `pair` row carries both halves as its own work (`:84-87`); here each consumer half is another row's, so this row's work is the primitive alone, and naming its consumers meets the decision's one rejection, a primitive with none (`:100-102`). **Consumers**: `E208`'s `gj-run`, whose timed-out arm and stderr observation are that SPEC's step 3 (`docs/elements/specs/E208-gate-judge-floor-adopted-native-SPEC.md:466-468`), and `concurrency/CC6`'s fixture child, which completes under a timeout (`docs/arcs/concurrency-arc.md:152`). **Open for the design**: (1) whether the bound reaches `nb-run-elf` (`sys.chiral:440-452`), which forks and reaps unbounded, the test floor running every ELF through it (`lib/evidence/test-floor.chiral:85`, `:120`); (2) whether the inherited stack limit is kept, the E208 SPEC measuring `RLIMIT_STACK` inherited and the spawn path setting none (`:531-542`); (3) the syscalls owed to `syscall-custody/SC1`: `kill` 62 on every branch, `mkdirat` 258 and the cleanup's `rmdir` 84 or `unlinkat` 263 for the cgroup, `setpgid` 109 optional since `setsid` is registered (`lib/lowering/tal/target-linux.manifest:58`), and `waitid` 247 with `pidfd_open` 434 as one branch of FD-100 §7's choice (`LXSYSTBL64:74`, `:96`, `:121`, `:270`, `:275`, `:361`); (4) whether any program the tree compiles ever sets SIGCHLD to `SIG_IGN`, the case in which `pidfd_open` after `fork` loses its race-free guarantee (FD-114 §4); the one disposition set today ignores SIGHUP (`prog/scriba/scriba-main.prog:20`); (5) where the type `:730` reads is carried, a program's port set or `nb-signal`'s handlers; (6) whether an unbounded run stays expressible ([[decisions/decision-child-run-deadline]] §8); (7) the cgroup's placement, by a write to `cgroup.procs` or by `clone3`'s `CLONE_INTO_CGROUP` (FD-114 §2), and whether v2's no-internal-process rule (`LXCGROUPV2:507-518`) reaches the runner's own cgroup. The author's second clause of `:731`, containment carried by the type system, is owed to `tool-authority`'s revisit ([[records/enforcement-arc]] EN-56) ⚑ **2026-11-19, from `E363`'s DESIGN audit (`lowering-and-emit/LE68`), registered from 5ac3cc62 for the enforcement lane:** `ExitStatus`'s `signaled` field is refined `(> 0) (< 64)` (`lib/runtime/proc.chiral:79`), but the hand-written `nb-wait-end` builds it as the wait status mod 128 (`lib/lowering/tal/sys.chiral:3113-3114` at HEAD), and Linux's `SIGRTMAX` is 64, so a child killed by signal 64 yields a value its type says cannot exist; either the refinement widens to `(<= 64)` or the builder proves its interval. `E363` trusts no field interval a hand builder reaches until then | tooling | primitive | new | 5, 6 | built (2026-11-08: steps 1 to 3 `34af25cc`, 2026-10-05; step 4 Phase 100, `tools/test/run-bounded.sh` judged by `prog/gate-run-bounded.chiral`, R1 to R8 and M0 green, eight mutants each killed on its pinned red set) | `E241` |
| `enforcement/N53` | a name its module neither defines nor imports is refused at load. `records/lenses/problems.md` PRB-112. `import` installs nothing (`lib/surface/parse.chiral:1295-1301`): the blob inlines every module once in dependency order, so a name is in scope for every form after its declaration, whatever that form's module imports. Measured 2026-10-03: `lk/b`, importing only `prelude/prelude`, calls `secret-a` from `lk/a`; with `lk/a` first in the blob the root compiles and exits 42, with `lk/b` first it is refused `load: unknown name secret-a`. The `N47` design measured the transitive and sibling cases the same way (`docs/arcs/parts/enforcement-N47.md:88-92`). The naming boundary `records/lenses/limits.md` LIM-03 accepts and `docs/arcs/tool-authority-arc.md:90` files IMPLEMENTED holds by blob order alone. The loader already knows each extent: the provider writes `(end-module "<key>")` after every module (`bin/chirality-resolve.sh:257`), the loader closes the coordinate there (`lib/module/loader.chiral:119-137`), and `N46`'s Shape K1 adds the kind to the same marker (`docs/arcs/parts/enforcement-N46.md:236-238`). **Wanted**: each extent's import set read at load, a name resolved only from its own extent or an extent it imports, a `Judg` arm naming the module, the name and the name's owner, a registered gate with PRB-112's two orders as its refusal and its admit, and a run mutant. **Open for the design**: (1) whether an import carries the imported module's names onward, the question `N47` owes for the prelude's port, which the transitive probe admits today (`enforcement-N47.md:90`); (2) how many modules the refusal reddens the day it turns on, unmeasured, the prelude alone reaching 344 files by import; (3) whether the import set rides the end marker or is read from the extent's `import` forms. **Consumers**: `N54`, whose kept constructor reaches every later extent without this row; `crypto-primitives/K55`'s one-time key carrier, both options at `records/author-calls.md:704` waiting on PRB-112; `crypto-primitives/K57`'s callable internals, the named limit `:708` closes with GAP-28; `E206`'s `start` (`docs/arcs/parts/crypto-primitives-K4.md:245`) and `crypto-primitives/K44`'s snapshot (`docs/arcs/parts/crypto-primitives-K44.md:109`, `:211-214`); `E219`'s census, which puts PRB-112's refusal out of its scope (`docs/elements/specs/E219-user-naming-refusal-no-crypto-SPEC.md:81`, `:356`) and keeps a PRB-112 blob as its row G4 (`:297`), a blob this row refuses at load once it lands. Rostered by `records/author-calls.md:708`, ruled 2026-10-06, first in its dependency order. **Blocking condition**: none measured | effect | law | new | 1 | specced | `E331` |
| `enforcement/N54` | a module exports a type and keeps its constructors: an importer names the type, and only the defining module builds a value of it or cases one open. `records/lenses/gaps.md` GAP-28. `exports-of` (`lib/module/loader.chiral:207-212`) maps every charged head through `def->export` (`:198-206`), which gives each `def` and `data` an export and no visibility, so every def and every constructor leaves its module. A `porttype` is opaque and holds no pure value, and `docs/decisions/decision-program-kinds.md:137-140` keeps it out of a `.chiral` file; `docs/banks/module.md:356-358` reads "private" as "not a port", which leaves pure data open. Measured by the `K55` design: an importer builds `(otk (pl-zeros 32))` and spends it, exit 16 (`docs/arcs/parts/crypto-primitives-K55.md:99`); by the `K57` design: an importer calls `rounds`, chains `dround` to 6, 8 or 12 rounds, and wraps 4 bytes in a key record (`records/author-calls.md:708`). Prior art: Haskell 2010 names a type in an export list without its constructors, *"The form T names the type but not the constructors or field names"*, its one way to build an abstract type; unpinned, owed research. **Wanted**: a module states which of its constructors and defs leave it, a kept constructor or a case on one from another extent refused at load with a `Judg` arm, a registered gate refusing `K55`'s forged key, and a run mutant. **Open for the design**: (1) the form: an export list on `(module ...)`, a mark per declaration, or a type exported bare; (2) whether a kept def is the same control, which `K57`'s `rounds` needs; (3) whether the default stays export-all, so no module reddens the day it lands. **Consumers**: `E206`'s `start` (`docs/arcs/parts/crypto-primitives-K4.md:245`); `crypto-primitives/K44`'s snapshot, its constructor kept to the duplex module (`docs/arcs/parts/crypto-primitives-K44.md:211-214`); `crypto-primitives/K55`'s one-time key carrier (`records/author-calls.md:704`); `crypto-primitives/K57`, whose callable internals are the named limit `:708` closes when this lands. `checker-core/CK31` follows it in `:708`'s order. Rostered by `records/author-calls.md:708`, ruled 2026-10-06, second in its dependency order. **Blocking condition**: `N53`. A kept constructor still reaches every later extent while names scope by blob order, GAP-28's own measured line ⚑ **2026-11-18, consumer `checker-core/CK54`** (`docs/arcs/parts/checker-core-CK54.md`): it needs a kept constructor on a parameterised data type (`Tagged`) and fully abstract types (`StampCounter`, `Origin`) that no importer may case open, since a read-only private form would let code recover the counter's token and restart it. ⚑ **2026-11-19, consumer registered from 5ac3cc62:** `E359` (admission of unchecked code) step 4 waits on this row: its four linear stage types keep their constructors in `runtime/admission`, so a forged stage needs module-private constructors; `N89`'s membrane forwarder needs the same (EN-96). **Consumer registered 2026-11-22 by the crypto track:** `E414` (the nonce cell, `docs/arcs/parts/crypto-primitives-K30.md` §8): its token is a linear record indexed by `KeyIx`, and rebuilding a token at another index loads until this row keeps the constructor | effect | primitive | new | 1 | open | `unminted` |
| `enforcement/N55` | the native wielder reached or retired: `prog/wield.prog` (44 lines) compiles a source file by path with no shell resolver, and no script, phase or CLI subcommand runs it. Measured 2026-10-08 by `E208`'s reach census (`records/census-readings.md` CR-reach-1): it is one of four unreached `prog/*.prog`, and a grep of every arc roster found no row naming it (`docs/elements/specs/E208-gate-judge-floor-adopted-native-SPEC.md` §3 step 7). Its header calls multi-module import resolution *"the next step"* (`prog/wield.prog:9-10`), which `lib/module/resolve.chiral` and `prog/resolve.prog` now carry under `lowering-and-emit/LE16`. The row is either a dispatched phase that runs it, or its deletion with the residue entry going stale; which is the design's. Registered 2026-10-08 by `E208`'s implement run, which the SPEC let register a row and forbade inventing an owner ([[records/enforcement-arc]] EN-59) | tooling | tool | connect | 5 | open | `unminted` |
| `enforcement/N56` | the grade signature decision, queue row `GS2` (`.planning/DISPATCH-QUEUE.md:350-351`), homed here on 2026-11-01. The author ruled at `records/author-calls.md:603` that a new decision settling the signature, the law checker, the lax refinement map and the witness rule replaces `docs/decisions/decision-grade-factors.md` and the freeze in `docs/decisions/decision-graded-kernel.md`. No note exists. `N25`'s design cites neither `GS2` nor `.planning/SEMIRING-MODELS-DISCUSSION.md`, and `.planning/CAPABILITY-USER-MODEL.md:124` says the Pi's seat count moves with it. **Order:** ahead of `N30` and of `N29`. EN-61 finds `N25` stands first, as the set in `docs/arcs/parts/enforcement-N25.md` §8, so `N56` does not gate it, and what a crossing entry names waits on `N56`. It may land as a decision note with no element number | effect | law | new | 1 | designed | `unminted` |
| `enforcement/N57` | whether an effect is a thing a program defines, one definition per effect: its name, a kind from a closed set the kernel holds, what must be held to use it, whether a bare `=>` includes it, and what discharges it. The author's question of 2026-11-01, unresearched as a design, and it can come back no: does this beat a plain row with one exception for regions (`N25` FLAG 1)? The kinds stay closed because removal is trust: a program able to declare its own discharge could wash an effect off, and the seal is a trusted primitive (FD-143). It holds a fix for `N25` Shape B's `(rent (label Str) …)`, where a grep of `N25`, this arc and `docs/decisions/decision-effect-facets.md` finds no rule that a label is declared. It owes an answer on multi-shot handlers against a region freed once (`docs/decisions/decision-effect-facets.md:60`; Yarrow, arXiv 2607.15876, abstract only, unpinned). **Order:** after `N56`, `N29` and crossing entries. EN-61 answers no for the kernel and for `M9` and `M8`, and leaves this open at two kinds for `E26`'s typed alarm and `N60` | effect | law | new | 1 | designed | `unminted` |
| `enforcement/N58` | named row bundles, the layer that condenses: one name for a set of effects, written where a row goes, expanded before the kernel compares. Tests whether a def at kind `Row` already does this under `N25` Shape B with no new form, untested. Precedent read: Koka `alias pure = <div,exn>` (`KOKABOOK:2806`), and Hack contexts as named capability sets, `AUGHACKAVAIL:138`. Owes an answer to laundering, every arrow at the largest bundle, and to one edit widening every user. A bundle at module level cannot name a block's `s`, so it holds no region. **Order:** after `N25` and `N57` | effect | law | new | 1 | open | `unminted` |
| `enforcement/N59` | whether the meaning of a bare `=>` is configurable, set by a profile with canonical the most hardened, a reading of `docs/decisions/decision-ceremony.md:64` applied here and open to the author. The default today is one value, the top row, ruled at `records/author-calls.md:539`. Owes the count of arrows a narrower canonical default moves, unmeasured against 225 `(=> ` in `lib/` and 638 in `prog/` by grep, and an answer to `docs/arcs/parts/enforcement-N25.md:244`, which settled on no second form for a bound, and to `docs/definitions/design-principles.md:115`, since one spelling then reads by where it sits. Removing top outright is the author's reversal of `:539` and is not assumed. **Order:** after `N29`, `N57` and `N58` | effect | law | new | 1 | open | `unminted` |
| `enforcement/N60` | whether an effect's definition and the user model's tag are one name. A research question, and it can come back no. The author's direction at `records/author-calls.md:735` has modules and programs provide tags that access keys off, and `:614` makes a user a typed verifier beside possession. If `N57` holds, its name may be that tag, so the row and the user model share one thing. **Order:** after `N56` and `N57`, beside the model profiles of `.planning/CAPABILITY-USER-MODEL.md` piece 6 | effect | law | new | 1 | designed | `unminted` |
| `enforcement/N61` | the forward path of what is built first. The author's direction of 2026-11-01 for the effect row: what is built now has to change easily into what is wanted in the end. A gate over a corpus of programs that write rows, recorded against the first `E39` build, and rerun at `N56`, `N57`, `N58` and `N59`: each program keeps its acceptance and its emitted bytes, or the row landing says which moved and why. **Order:** ships with `N25`'s build and stays live through the rest | effect | law | new | 1 | open | `unminted` |
| `enforcement/N62` | the effect row's second landing, cut from `N25` on 2026-11-06 (EN-62): crossing entries, a row naming `put` or another crossing, resolved against K4's label table, and removal of named entries. A crossing entry has nothing to check against until externs write rows, and what it names, a crossing or a capability, is `N56`'s (`docs/arcs/parts/enforcement-N25.md` §8 question 1). Removal has no caller until `E26`'s typed alarm, since `memory-discipline/M9`'s seal states it in its own type. Adds rows to K4's table and arms under K3, so `N61` reruns and every program it holds keeps its verdict. It also gives the first build's refused safe form its spelling: a closure inside a sealed block that crosses and never reads `s` has no inline row until a crossing entry can be written, so today it goes unannotated or takes a type written outside the block (`docs/arcs/parts/enforcement-N25.md` §11). **Order:** after `N25`, `N56` and `N29`; removal with `E26`'s typed alarm; ahead of `N57` | effect | primitive | new | 1 | open | `unminted` |
| `enforcement/N63` | how a closure is represented and dispatched, so a compiled program calls the function its source applies or the compiler refuses it. Today closures are grouped into families by arrow shape and dispatched by a tag inside the family; a closure reaching another family through a variable keeps its old tag and runs the wrong function with no refusal. Two ways in are measured: `E39`'s pure function at an effectful slot, and `PRB-124`, a ground codomain reaching a polymorphic one, live today with no row (`records/lenses/problems.md:1741`). The fork at `records/author-calls.md:746`, (a) and (g), leaves wrong answers on the curried route and the route hidden in a `List` under both (`docs/decisions/decision-closure-family-key.md` §5), so this row designs the representation before any option is chosen. Opened 2026-11-06 from that row. **Order:** ahead of `E39`'s mint, which waits on `:746`; `N61`'s byte baseline is recorded after it lands | attribution | law | new | 7 | built | `E256` |
| `enforcement/N64` | a closure whose own body applies an arrow it received through a dispatcher runs right. Under `E256` as prototyped the argument arrives at the erased word and the arm leaves the application unrewritten, so d4 (an arrow passed where a type variable stands) and `foldl` with a function accumulator refuse with `higher-order application` under `$applyn1` (`docs/arcs/parts/enforcement-N63.md` §4, *Forbids*). Both are safe programs: d4 reads 4 where 45 is right on today's compiler and `foldl`'s case refuses today, so `E256` adds no refusal, and this row lifts the two it keeps. Under F every arrow is the one `$clo`, so an arm can read such an argument as `$clo`; stored fields at the site's own types (N63 §5 row 4) reach the `foldl` case and not d4. Unbuilt and unmeasured. Opened 2026-11-06 from N63's DESIGN audit. **Order:** after `E256` is built | attribution | law | new | 7 | open | `unminted` |
| `enforcement/N65` | a def whose lambda chain is shallower than its type lowers: f5, `(pick (-> I64 I64) add2)` with `pick` typed 3-ary over a 2-deep lambda, 11 where right, is refused today (`family arity disagrees`) and under `E256` (`partial application`), stays out of the closure sum, and is refused by name (`docs/arcs/parts/enforcement-N63.md:111`, `:241`). A safe program refused. Wanted: the def's arity read from its type with the missing arguments taken by arity adaptation, or a stated reason it cannot be. Opened 2026-11-06 from N63's DESIGN audit. Precedent, FD-149: OCaml and GHC treat such a def as an ordinary closure of its manifest arity and let over-application take the rest (`MPJCURRYJFP:283`), so lowering at the lambda depth has published form. **Order:** after `E256` is built | attribution | law | new | 7 | open | `unminted` |
| `enforcement/N66` | a closure applied at more arguments than any closure in the program takes runs right: h1, 4 where right, is refused with `ground: higher-order application` today and under `E256`, since dispatchers stop at the largest kept arity and a variable applied above it finds no entry (`docs/elements/specs/E256-closure-dispatch-one-closure-sum-SPEC.md:41`, `:106`). A safe program refused. Wanted: a dispatcher above the largest arity that applies through `$apply_1` one argument at a time, or a stated reason it cannot be. Opened 2026-11-06 from `E256`'s SPEC. **Order:** after `E256` is built | attribution | law | new | 7 | open | `unminted` |
| `enforcement/N69` | a partial application called with exactly its remaining arguments takes an exact arm: under `E256` the dispatcher `$applyn<n>`, `n > 1`, holds only constructors with no stored arguments (`docs/elements/specs/E256-closure-dispatch-one-closure-sum-SPEC.md:305-307`), so a partial application `(s, t)` with `m - t = n >= 2` takes the default and allocates `n - 1` partial applications before the call. The answer is right and the cost is not the published one: OCaml up to `max_arity_optimized = 15` and GHC call it directly (FD-149, `records/findings.md`). Wanted: arms for `m - t = n` in `$applyn<n>`, measured on `E256`'s step-7 bench. Opened 2026-11-07 from FD-149. **Order:** after `E256`'s step 7 measures the slow path | attribution | law | new | 7 | open | `unminted` |
| `enforcement/N67` | a bare `=>` lowers its region rule where a binder's kind shows only after evaluation: `E39`'s first build reads kind shapes off written types with no evaluation, so a lambda parameter typed by a type-level `case`, or by a type variable instantiated at an arrow, gets no shape, and a bare `=>` in its scope is refused by name. The refusal fails closed (a row missing `st s` cannot touch `s`), and writing `(row top (st s))` passes the same kernel check, so it is a safe program refused and no escape hatch. 0 sites in `lib/` or `prog/` reach it today (`docs/arcs/parts/enforcement-N25.md` §10.1, §11 test 1). Wanted: the shape read through evaluation where the elaborator can, or a stated reason it cannot be. Opened 2026-11-06 from N25's DESIGN re-audit. **Order:** after `E39` is built | effect | law | new | 1 | open | `unminted` |
| `enforcement/N68` | a run's cgroup is removed on every path, and a phase reads red only for a fault in what it tests (`records/lenses/problems.md` PRB-126, GAP-33). A killed mutant judge leaves its inner `/sys/fs/cgroup/chirality-run-<pid>` behind, and a later spawn whose pid wraps onto that name takes errno 17 and reads red for a host reason; on 2026-11-06 it reached `E256`'s Phase 57. The repair's shape as PRB-126 states it, not yet designed: remove the subtree depth first on every path and check `rmdir`, which needs `getdents64`, not in the manifest; on EEXIST take a bounded next name; and a third verdict, not run for a host reason, never ok and never green, that voids a mutant's red-set comparison. Extends `N52`'s bounded spawn, `E241` (`lib/lowering/tal/sys.chiral:1982`), so it is compiler source. **Order:** ahead of any build whose gate spawns under a cgroup; now | tooling | law | new | 5, 6 | built | `E257` |
| `enforcement/N70` | one table of every compiler-known extern's type, checked at load: a name the compiler lowers by its spelling (16 operators, 24 byte-library keys, 44 crossings) is admitted only at the type the tree fixes for it, and every data type or indexed porttype that type names must match the tree's declaration too. Owns `records/lenses/problems.md` PRB-123: `(extern bget (-> I64 I64 I64))` with no import exits 139, a false `backend-open`/`be-base` pair turns a pointer into an `I64`, `be-peek` at its canonical text over a program's own `BePeekR` prints an address, and a crossing at the wrong arity compiles (`docs/arcs/parts/memory-discipline-M2.md` §8.1, Q1 to Q4). Today only `erase-prim`'s operand count checks any of it. Shape T1 of `memory-discipline-M2.md` §8.2: one row per name, the fixed declaration as surface text elaborated at load and compared by `conv` in `load-extern`, a totality check that every lowering key has a row and every row a key, and `E258`'s refusal text `"<name> must be declared at its fixed type, <text>: <name>"`. `E82`, `E258` and `E259` each add rows; `E258`'s seal check becomes one row if built first. Opened 2026-11-07 from MD-09. **Order:** ahead of `E82`'s build, whose fence is false until it holds | safety | law | new | 1 | specced | `E262` |
| `enforcement/N71` | extern honesty keyed on what a crossing is, so a port extern with no `crossing-wraps` row is judged too. `records/lenses/problems.md` PRB-136. `load-extern-honest` (`lib/module/loader.chiral:467-474`) refuses a pure spine only when `cw-lookup crossing-wraps` finds the name, so an extern without a row passes declared `->`. Counted 2026-11-06: of the 52 externs `lib/ports/*.port` declares, 13 carry no row in `lib/lowering/tal/crossing-wraps.chiral`: `adopt-fd`, `adopt-pty`, `env-close`, `env-open`, `env-view`, `poll2`, `pty-close`, `pty-read`, `sleep-ms`, `sock-accept`, `sock-listen`, `sock-send-fd` and `time-mono`. `adopt-fd` lowers to `nb-id` (`lib/lowering/tal/erase.chiral:120`) and issues no syscall; none of the other twelve appears as a quoted name in any `lib/` `.chiral` file, so a `->` redeclaration of one, `time-mono` in the punch run, passes extern honesty and stops only at `extern does not lower`. **Wanted**: the honesty judgment taken over every extern a `.port` declares, a `->` `time-mono` refused as a row of E262's Phase 62 judge, Phase 37 kept at its pinned text (EN-74). **Blocking condition**: none measured. `N70`'s one table of compiler-known names is a candidate carrier, and the choice is the design's | effect | law | connect | 1 | specced | `E274` |

### Coverage

**Every requirement is served.** 1 by N1, N4, N18, N20, N21, N22, N25, N26, N27, N28, N29, N30, N31, N33, N38, N46, N47, N48, N53, N54, N56, N57, N58, N59, N60, N61, N62, N67, N70 and N71; 2 by N6, N8, N9, N12,
N13, N14, N17, N19, N41 and N43; 3 by N2, N3, N5, N13, N15, N16, N17, N19, N34 and N35; 4 by
N7; **5 by N10** with N39, N40, N52, N55 and N68, **and 6 by N11**, N36, N37, N38, N44, N45, N49, N51 and N52, the first two opened 2026-09-06 on the
author's ruling that tests and harnesses are
native. `GAP-02` and `GAP-03` enumerated those two holes while the arc's band was
spent and are closed by these rows. Every row serves one. `N7`, `N8` and `N13`
are `connect`: every subject they name is built and unadopted, which is the
defect this arc names. `N18`, `N19` and `N22` are `pair`, the fourth `origin`
value [[decisions/decision-primitive-with-consumer]] added on 2026-09-10: each
names the primitive and the consumer that exercises it, and neither half is
buildable alone. ⚑ **`docs/arcs/README.md:74` still lists only `new` · `bind` · `connect`.**
The decision added the value and the roster's own contract document was not
updated. `docs/arcs/parts/diagnostics-L5.md` §5 reported the same stale line on
the same day. Neither run edits that file; it is reported and owed.

⚑ **2026-10-03: `N48` serves requirement 1 and `N49` requirement 6**, from
[[records/findings]] FD-73 ([[records/enforcement-arc]] EN-44). `N48` derives
the gates a class's G and N cells need; `N49` derives the mutants a gate owes.

⚑ **7 by N23 and N24**, opened 2026-09-29 from [[records/findings]] FD-55
([[records/enforcement-arc]] EN-36), and by N42 and N43. ⚑ *2026-10-04: and by `N50`, the translation half, on the ruling at `records/author-calls.md:556`; `N51`, the promotion and commit gate, serves 6, on the ruling at `:557`; `N38` counts under 6 as well as 1, its `req` cell from the design audit at `0c4c956` ([[records/enforcement-arc]] EN-53).* ⚑ *2026-11-06: and by `N63`, closure dispatch, with `N64`, `N65` and `N66` for the refusals it keeps and `N69` for its partial-application cost, opened from `records/author-calls.md:746` ([[records/enforcement-arc]] EN-62).*

⚑ **2026-10-04: `N52` serves requirements 5 and 6**, on the ruling at
`records/author-calls.md:703` ([[records/enforcement-arc]] EN-56). The bounded
spawn is what a native judge needs to judge a child that hangs (5) and to run a
mutant that loops as killed (6). No requirement here holds a child's process
tree as a typed resource, so the containment row `:731` asks for is owed to
[[arcs/tool-authority-arc]], whose requirement 4 states a child's reach at the
call (`docs/arcs/tool-authority-arc.md:172-175`).

⚑ **2026-10-06: `N53` and `N54` serve requirement 1**, on the ruling at
`records/author-calls.md:708` ([[records/enforcement-arc]] EN-57). The
capability is the module boundary: the naming boundary LIM-03 accepts and
`docs/arcs/tool-authority-arc.md:90` files IMPLEMENTED, held today by blob order
and by an export of every name, so no rule refuses a name reached across it.
No [[bug-classes]] row names the class, and requirement 1 reads the capability
until one does. Both join the `effect` group beside `N46`, the load-time
refusal whose end marker `N53` reads.

⚑ **2026-10-01: `N21` counts under requirement 1.** Its cell moved 6 to 1 at
`67a92a9` on the ruling at `records/author-calls.md:99`, and this list still
read it under 6. `N39` to `N45` came from the design parts' residue
([[records/enforcement-arc]] EN-40).

**N13 through N17 came in on 2026-09-08 from the TAL conformance findings**,
FD-15 through FD-20 and `docs/decisions/decision-preserve-check.md`. They split
across the two requirements the property touches. Requirement 2 is coverage: a
definition `ttype` drops never reaches the artifact `ck-prog` reads (N14), a
`(none)` has no destination (N13), and the byte layer sits below the check
entirely (N17). Requirement 3 is agreement: the checker's stand-in for equality
fails transitivity (N15), the split criterion that forced the erased spelling
in N2 and N3 is coarser than the published one (N16), the checker invents the
types it should be reading (N17), and target well-typedness alone accepted EN-20's
wrong program (N13). `GAP-22` names N13 as its owner, and PRB-74, PRB-75 and
PRB-76 name N15, N17 and N16.

## Resume state

⚑ **2026-11-01: `N56` to `N61` open, the effect definition thread.** Trigger: the author's question on `records/author-calls.md:745` and the finding that `N25` never read the ruling at `:603`. `:745` is held until EN-60's revisit returns. Rows are pre-mint and the order is a session's proposal stated in each row. [[records/enforcement-arc]] EN-60 carries the run.

⚑ **2026-10-08: `N55` opens, the native wielder reached or retired.** Trigger:
`E208` step 7's reach census, whose residue needs an owner for every unreached
site; `prog/wield.prog` had none. Serves requirement 5, `open`, `unminted`; the
count line and coverage are corrected in place. [[records/enforcement-arc]]
EN-59 carries the run.

⚑ **2026-10-06: AMEND. PRB-112 takes `N53` and GAP-28 takes `N54`.** Trigger:
`records/author-calls.md:708`, `ruled` 2026-10-06, which rosters the language
primitives under the crypto rows bottom-up: PRB-112 on this arc beside `N46`,
GAP-28 after it, then `checker-core/CK31`. **`N53`** refuses at load a name its
module neither defines nor imports, reading the extents the end markers already
declare. **`N54`** exports a type with its constructors kept, after `N53`. Both
serve requirement 1, `open`, `unminted`; the count line and coverage are
corrected in place. [[records/enforcement-arc]] EN-57 carries the run.

**Owed elsewhere, none edited here.**

- A [[bug-classes]] row for a name reached across a module boundary, and for a
  value only its module may build, so requirement 1 reads a class beside the
  capability.
- `E219`'s SPEC: its non-goal and residue lines (`:81`, `:356`) read PRB-112 as
  having no row, and its G4 blob is refused at load once `N53` lands.
- Research pinning Haskell 2010's export rule (§5.2) and an ML signature's
  abstract type, before `N54`'s design.

**Next**: `element-design` on `N53`, then `N54`, then `checker-core/CK31`.

⚑ **2026-10-04: RESCOPE. The bounded spawn opens as `N52`; containment by type is owed to `tool-authority`.**
Trigger: the author's rulings of 2026-10-04 at `records/author-calls.md:703`
(option (B), the spawn row seated here), `:730` (the grace typed, a run
parameter with a strong common default where the child cannot be typed) and
`:731` (cgroup v2 `cgroup.kill` for escaped descendants, and *"real chirality
proper handling"* later). **`N52`** changes `nb-run-cmd` in place: a deadline,
a first signal and a typed grace, a kill of the child's own cgroup, a refusal
naming the host where no cgroup is writable, timed out as its own outcome, and
one `poll` loop over stdout and stderr. Its seven open questions sit in its
cell. **`:731`'s second clause** asks that a child's process tree be a linear
resource the runner owns, so escape is refused by type and the kernel
mechanism sits under a named primitive (`docs/definitions/working-discipline.md`
§A capability the substrate lacks is a finding). No requirement of this arc
names it and no [[bug-classes]] row names an escaped descendant, so this run
writes no row for it and `N53` stays unspent. It is owed to
[[arcs/tool-authority-arc]]'s revisit, which seats it beside `TA8`'s child
over the `Reap` custody (`lib/runtime/proc.chiral:25-28`).
[[records/enforcement-arc]] EN-56 carries the run.

**Owed elsewhere, none edited here.**

- `concurrency/CC6` restated over the poll loop: its mutant names the
  drain-then-`wait4` order (`docs/arcs/concurrency-arc.md:152`), which `N52`
  replaces. A concurrency revisit.
- `syscall-custody/SC1`'s rows for `kill`, `mkdirat`, `rmdir` or `unlinkat`,
  and the pidfd branch's `waitid` and `pidfd_open` once the design picks it.
- `tool-authority`: the containment row above, and `TA8`'s supplied set
  including fd 2 ([[decisions/decision-child-run-deadline]] §8).

**Next**: `element-design` on `N52`. `E208`'s step 3 waits on it.

⚑ **2026-10-04: RESCOPE. Requirement 7 covers translations, and `N50` and `N51` open.**
Trigger: the author's rulings of 2026-10-03 at `records/author-calls.md:552`,
`:553` and `:556` to `:558` (queue CI4). `:556` widens requirement 7 to every
pass that changes emitted code, and `N50` holds the translation half beside
`N23`'s rewrites. `:557` gates promotion and commit mechanically, and `N51`
holds that gate under requirement 6. `:558` places `N43`'s rewrite check in the
type checker's process, one rewrite at a time, a failure refusing the compile;
where `N13`'s in-compile half runs it leaves open. `:552` gives `N13`'s T1
every first-order definition that lowers, with inputs drawn from the types.
`:553` keeps both halves of `N36`, the pinned base and the named failure.
[[records/enforcement-arc]] EN-53 carries the run. **Next**: `N35` mints, which
waited on this run; `N50` and `N51` are open for `element-design`.

⚑ **2026-10-03: RESCOPE. Each element's gates and mutants are derived, and `N48` and `N49` open.**
Trigger: a finding, [[records/findings]] FD-73 (`5e8b9e7`), with the author's
direction at `.planning/DISPATCH-QUEUE.md:215-230` (queue DT2) and the ruling at
`records/author-calls.md:549`. FD-73 §7 gives a recipe the sources support, per
element and on every run: G1 to G4 derive the gates from the rules' premises,
M1 to M5 derive the mutant set from fixed operators plus rule-disable mutants
filtered by compiled output and reduced by dynamic subsumption, and C1 tiers it,
changed lines per change and the full matrix at promotion. The ruling: a gate
with no run mutant is the basic layer and reads gated, unproven; only a gate
with a run mutant reads as enforced; every gate owes one; cost decides the tier.

The cut follows the splitting law. **`N48` is the gate derivation**: it reads
rules and counts premises. **`N49` is the mutant derivation**: it builds and
runs compilers. The two meet at the kill matrix, where `N49` runs `N48`'s
gates. **Widened, one ⚑ each:** `N11`'s witness checks both derived sets on
every run and its question 6 is answered; `N21`'s class census rolls up from
both and prints each class's rung and the enforced share; `N38` reads a row
filed ENFORCED against a run, killed mutant; `N44` takes C1's two tiers; `N45`
records the ruling over its 33 rows. Requirement 6's text moves, marked ⚑.
`N36`, `N24` and `N42` hold: a mutant skipped at shallow depth is unrun, and
`N24`'s and `N42`'s rule mutants are rows `N49` will derive.

**The 60% figure** is the author's aim, *"like 60% of cases"*
(`.planning/DISPATCH-QUEUE.md:225`). `N21`'s census measures the share of
classes at enforced; no document states the aim as met before it prints.
**FD-73 leaves one thing unmeasured that this arc can measure:** no source
reports a mutation score, an equivalence rate or a subsumption shrink on a type
checker's refusal code. `N49`'s first run over `lib/typing/kernel.chiral` is
that measurement.

**Owed elsewhere, none edited here.**
- [[status-ledger]] §The four rungs: ENFORCED reads *"breaking it turns
  something red"*, and without a run mutant that is the gate's claim. The rung
  owes the split, gated and unproven against enforced, and its ENFORCED rows
  owe a reading; the QTT core row has a rule mutant for 2 of 38 arms, and the
  syscall chokepoint row says no mutant targets `ck-tiprog`.
- [[bug-classes]] §How to read a row: *"G over N ENFORCED; full enforcement
  adds J and M"* files a gate with no mutant as ENFORCED. Under the ruling M is
  part of ENFORCED, and the M cell reads as `N49`'s required set killed with
  its residue listed, as FD-73's element line puts it. Rows now at ENFORCED with
  M at `no` or `part`, non-exhaustive branches among them, owe a reading.
- [[goals/enforcement]] condition 1 observes cells R, C, P, N and G, and
  condition 4 one named mutant per gate row. Requirement 1 here inherits
  condition 1 verbatim, so its cell list moves after the goal's.
- [[arcs/parts/enforcement-N11]]: question 6 is ruled and the row widened; a
  revisit of the part.
- `checker-core/CK26` is `N49`'s rule-disable half over the kernel, and its
  blocking condition, each arm's fixture first, is `N48`'s G2 over the same
  arms. A revisit of [[arcs/checker-core-arc]] once the `CK27` run there ends.

[[records/enforcement-arc]] EN-44 carries the run. **Next**: `element-design`
on `N48`, whose question is whether refusal sites give G1 its list or the rules
owe a data form; then `N49`, whose kill matrix runs `N48`'s gates; then the
revisit of `N11`'s part; then `N21`, `N44`, `N45` and `N38` in that order.

⚑ **2026-10-02: RESCOPE. The raw layer is two shapes, and `N46` and `N47` open.**
Trigger: a decision, [[decisions/decision-program-kinds]] §Amended 2026-10-02:
the raw layer is two shapes (`b377572`,
`docs/decisions/decision-program-kinds.md:124-151`), with the author's *"Need to
pre-mint these parts and home in enforcement"* (`:135`). A `.port` holds at
least one `extern` or `porttype` and no `def` or `lam`; a `.chiral` holds no
`extern` or `porttype`; the prelude's primitives move to a `.port`; every higher
view verifies its input lowers to this layer. Re-measured at `b377572` with the
sexp mirror, and each count the decision states at `cdfc3d1` holds: 51 externs
in `lib/ports/*.port`, 80 in 24 files elsewhere, 35 of them the prelude's, and
`porttype` outside `lib/ports/` in `lib/capability/secret.chiral`,
`prog/prapanca/backend.chiral` and six samples and fixtures. The 24 split 10
`.chiral` and 14 `.prog`. The nine sheets hold 0 `def` and 0 `lam`.

The cut follows the splitting law. **`N46` is the judgment**: both content arms
and the check each view's parser runs on its output are one function over a
module's toplevel forms, keyed by shape, so they make one row. **`N47` is the
prelude's move**: compiler source under the build rule, a `(cat A)` floor, and
the blob's first module, a different type of work from the judgment and from the
other crossings' placement. **The other crossings stay `tool-authority/TA15`'s**:
placing a crossing in the `.port` that owns it is that row's work, and it is the
seam `N46`'s `.chiral` arm waits on. **No row opens for the lowering contract**:
the check is `N46`'s judgment, and calling it from a front end is each view's
arc's. `N27` holds: `load-extern` reads an extern's name, so a moved `->`
primitive stays honest in a `.port`. `N28` holds: the ruling leaves an extern's
signature where `N28` reads it. No requirement's text moves; both rows serve
requirement 1.

**Owed elsewhere, one revisit per arc against this trigger.**
- `tool-authority`: `TA15` loses its exemption branch, since the ruling leaves
  none; its design question, crossing or primitive, is answered, and the
  prelude's 35 leave it for `N47`; it widens to the 8 `porttype`s, which its
  text leaves out. `TA12`'s refusal is `N46`'s `.chiral` arm keyed
  by shape over every directory, and the exemption set it reads is empty.
- `file-types`: `K5` read `.port` as a coder view with a translation to raw;
  the ruling makes `.port` raw, so its check is `N46`'s `.port` arm and the
  translation clause has nothing to state. `K4` checks `M1`'s schema on a
  `.chiral` and names `N46`'s arm as its seam at the loader. `K6`'s `.prog`
  content check calls `N46` on the raw parts its `.prog` lowers to.
- `surface-syntax`: `SY3`'s coder front end is a parser that verifies its
  output with `N46` before lowering. `SY4`'s golden raw side is the two-shape
  layer, and its 198-file corpus counts the 10 `.chiral` files `N46` refuses
  until `N47` and `TA15` land.
- [[bug-classes]]: the class *a crossing declared outside its registry* names
  `TA12` and `TA15` as owner and states the refusal by directory
  (`docs/definitions/bug-classes.md:395`); under the ruling it is a refusal by
  shape, and the owner cell owes `N46` beside `TA15`.

[[records/enforcement-arc]] EN-43 carries the run. **Next**: `element-design`
on `N46`, then `N47`, whose port `N46`'s `.port` arm judges. The `data`
question in `N46`'s cell goes to the author through that design.

⚑ **2026-10-01: RESCOPE. The design residue folds in: `N39` to `N45` open and `N35` widens.**
Trigger: the "Needed and unrostered" tables of the eleven parts that carry one
(`N10`, `N11`, `N12`, `N13`, `N15`, `N16`, `N23`, `N24`, `N25`, `N26`, `N27`),
the standing list at `.planning/DISPATCH-QUEUE.md:98` (E4), and queue row R7
(`:152`). Each item below is settled one way: (a) a row here holds it, (b) a new
row here, (c) another arc or another stage owns it, (d) an author call. Seven
rows open: the gate ports and the build half from `N10` (requirement 5), each
TFn's signature against its source (2), fold's static case dispatch (7), the
value checks inside every compile that `records/author-calls.md:117` scheduled
(2 and 7), and `mutant.sh`'s matrix and the uncovered rows' falsifiers from `N11`
(6). `N35` widens to `N23`'s whole evaluator residue. **R7 is diagnostics'.**
`bget`'s read is the inlined `n-bget` that `erase-prim` emits
(`lib/lowering/tal/erase.chiral:160-166`); `nb-bget` at `:135` is a table row
nothing calls (`docs/arcs/parts/enforcement-N20.md:62-75`), so R7 and
`records/author-calls.md:96` name a dead routine. The trap lands at that inline
read, beside `E176`'s trap at `nb-bslice` under `diagnostics/L5`. `N20`'s census
(`E198`) measures and refuses nothing (`docs/arcs/parts/enforcement-N27.md:213`),
so it takes no repair; its gate is where every access path is shown to trap.
**Next**: `element-design` on `N42`, the one new row nothing blocks, beside
`N24`. [[records/enforcement-arc]] EN-40 carries the run.

| # | item | from | verdict | where |
|---|---|---|---|---|
| 1 | interprocedural constant fact for `X10` | E4, `OPT-CANDIDATES-2026-09.md:80-81` | c | [[goals/emitted-speed]] condition 3, which holds no arc file (`docs/goals/emitted-speed.md:79-90`); an `arc-open` |
| 2 | lift form for a quantity-0 value | E4 | d | ruled (a) never, `records/author-calls.md:118`; precomputation reaches `rounds` through `N32` |
| 3 | region profiler | E4, `records/findings.md:1527` | d | `records/author-calls.md:119`, which arc owns the region class, `unreviewed`; region rows at `memory-discipline/M2`, `M6`, `substrate-floor/SU15`, `SU16` |
| 4 | `eval-prim` covers fold's ops and `dead`'s path, `r-err` for an unknown op | `N23:290` | a | `N35`, widened |
| 5 | `tal-eval` carries the literal table | `N23:291` | a | `N35`, widened |
| 6 | a condition on the compiler's own time and memory | `N23:292` | a | `N33` |
| 7 | fold's static case dispatch checked at the rule level | `N24:261` | b | `N42` |
| 8 | U1, phases 29 and 30 judge the candidate | E4 | c | `baseline-alignment`, `AL1`'s class; queue FE12 sends the same subject to `unit-lane` |
| 9 | U2, check P repointed or VACUOUS | E4 | c | `baseline-alignment` requirement 4, BA-03 |
| 10 | U3, promotion and commit triggers | E4 | d | ruled 2026-10-03 at `records/author-calls.md:557`, `N51` ⚑ *read "none exists; `docs/definitions/verification-coverage.md` §9 question 6" until 2026-10-04* |
| 11 | U4, `prose-lint --regress` as an L3 gate | E4 | c | `presentability`, condition 1 |
| 12 | U5, totality by default | E4 | c | `checker-core`, `E47` on queue row FE4; `records/homing-triage.md:252-255` call B, no register row |
| 13 | U6, the membrane on every compile | E4 | a | `N26`, built at `E171` |
| 14 | U7, no `ck-ok` program evaluates to `r-err` | E4 | c | `independent-judgment`, beside `J3` |
| 15 | U8, `ddc-fold` over verdicts, `Prov` with formulation | E4 | c | `independent-judgment`, after `J1` |
| 16 | U9, the alignment register | E4 | c | `independent-judgment`; the goal text is the author's |
| 17 | U10, adequacy per ordered pair | E4 | c | `independent-judgment`, may fold into `J3` |
| 18 | the in-compile half of `N23` and `N13` | E4, `records/author-calls.md:117` | b | `N43` |
| 19 | precondition: PRB-70's reach over the evaluators | E4 | a | `N43`'s precondition; coverage §9 question 7 placed and its fork ruled at `records/author-calls.md:558` ⚑ *read "holds no register row" until 2026-10-04* |
| 20 | precondition: a compile budget | E4 | a | `N33` |
| 21 | precondition: type-drawn inputs as evidence | E4 | d | `N13` question 3, ruled at `records/author-calls.md:552` ⚑ *read "register row owed by FE10" until 2026-10-04* |
| 22 | `interp.chiral:68` made total | E4 | c | `lowering-and-emit/LE19` |
| 23 | the gate ports, one per script | `N10:349` | b | `N39` |
| 24 | the build half native | `N10:350` | b | `N40` |
| 25 | `prose-lint`'s switch to the native checks | `N10:351` | c | `text-tools` requirement 4, §Adoption; no row there |
| 26 | `mkdir` and `unlink` crossings | `N10:352` | c | `zero-python`, beside `Z5` |
| 27 | `run-filter` feeds its input | `N10:353` | c | `tool-authority`, beside `TA8` |
| 28 | `N10` questions 5 to 7 | `N10:275-277` | d | ruled at `records/author-calls.md:545` to `:547` (EN-47) ⚑ *read "no rows; queue FE10" until 2026-10-04* |
| 29 | the suite tally reads five phases | `N11:309` | a | `N11`, its element's first commit |
| 30 | `mutant.sh`'s matrix under a phase | `N11:310`, PRB-55 | b | `N44` |
| 31 | `profile-target.sh`'s eleven rows | `N11:311`, PRB-56 | b | `N45` |
| 32 | `linear-mint.sh`'s 22 rows | `N11:312`, GA-07 | b | `N45` |
| 33 | `shape-census.sh`'s mutants reach a run | `N11:313` | c | `errors-as-values/EV12` (`E201`), held on `E201`'s R2, register row owed by FE10 |
| 34 | `opt-census.sh`'s mutants reach a run | `N11:313` | a | `N12`, per `N12:241-243` |
| 35 | `tal-check.sh`'s mutants reach a run | `N11:313` | a | `N37`, whose measured case is that script's stale reason |
| 36 | `E168`'s `Gate` carries a `MutRun` per row | `N11:314` | c | `lowering-and-emit/LE22`, `E168`'s row; `N39` names it as a precondition |
| 37 | `N11` questions 5 to 7 | `N11:254-256` | d | ruled at `records/author-calls.md:548` to `:550` (EN-48, EN-49, EN-51) ⚑ *read "no rows; queue FE10" until 2026-10-04* |
| 38 | one function returning the pre-erase program | `N12:247` | c | `lowering-and-emit`, inside the closure |
| 39 | each TFn's signature against its source | `N12:248` | b | `N41` |
| 40 | `interp.chiral` gains the extern face | `N13:309` | c | `lowering-and-emit/LE19` |
| 41 | `interp.chiral` answers a closed result with fuel | `N13:310` | c | `lowering-and-emit/LE19` |
| 42 | the checked `Sig` beside the lowered program | `N13:311` | c | `lowering-and-emit`, inside the closure |
| 43 | register rows for `N15` Q1 and Q2 | `N15:299` | d | `records/author-calls.md:540`, `:541`, `unreviewed` |
| 44 | `decision-erased-word-level.md` and `ssa.chiral:16-20` | `N15:300` | c | a `revisit` of the decision once Q1 is ruled; the comment in `N15`'s build |
| 45 | [[banks/erasure]] shard F and §5 | `N15:301` | c | a `doc-audit` of the bank |
| 46 | a pin for the gradual-typing consistency relation | `N15:302` | c | a `research` run |
| 47 | `opt-census.sh` pins | `N15:303` | a | `N12`, owner of that gate |
| 48 | register row for `N16` Q1 | `N16:205` | d | `records/author-calls.md:542`, `unreviewed` |
| 49 | a `doc-audit` of [[banks/erasure]] | `N16:206` | c | the run in item 45 |
| 50 | whether requirement 7 covers translations | `N16:208` | d | ruled at `records/author-calls.md:556`, `N50` ⚑ *read "none exists", and `N16:207`, until 2026-10-04* |
| 51 | register rows for `N25`'s two calls | `N25:329` | d | `records/author-calls.md:538`, `:539`, both `ruled` |
| 52 | a pin for Pi subtyping with effect subsumption | `N25:330` | c | a `research` run |
| 53 | `memory-discipline/M9` reads `E39` homed by nobody | `N25:331` | c | a `revisit` of `memory-discipline/M9` |
| 54 | `CK20` question 3 rests on the seat's equality | `N25:332` | c | a `revisit` of `checker-core/CK20` |
| 55 | FD-62's reading of Koka's duplicates | `N25:333` | c | a `revisit` of FD-62 |
| 56 | every extern declared `->` issues no syscall | `N26:264` | a | `N27`, built at `E204` |
| 57 | `M9`'s seal: kernel rule or trusted extern | `N26:265` | c | `memory-discipline/M9`'s design |
| 58 | `prog/scriba/flook.chiral` cannot load | `N26:266` | c | a `revisit` of the scriba subtree |
| 59 | `lib/typing/effects.chiral:1-6` | `N26:267` | a | `N25`'s SPEC, or a `doc-audit` of the file |
| 60 | `E171`'s ledger citation and byte count | `N26:268` | c | clerical; already corrected, `docs/elements/ledger.md:121` carries neither |
| 61 | [[banks/port]] shard 3 | `N27:246` | c | a `doc-audit` of the bank |
| 62 | the substrate exclusion in comments only | `N27:247` | a | `N27`: `E204`'s catalog row states it (`docs/elements/catalog.md:653`) |
| 63 | `E198`'s catalog row counts 34 externs | `N27:248` | a | `N20`, `E198`'s SPEC stage |
| 64 | `bget` traps | R7, `records/author-calls.md:96` | c | `diagnostics`, beside `L5` |

⚑ **2026-10-01: RESCOPE. The goal's claim widened, and `N28` to `N38` open.**
Trigger: a decision, [[decisions/decision-full-enforcement]], amending
[[goals/enforcement]] to claim every obligation `PRINCIPLES.md` implies, with
[[bug-classes]] as the list it quantifies over. Requirements 1 and 6 widen with
goal conditions 1 and 4. Eleven obligations whose `owner` cell suggested this arc
became rows; `N2` moved to `built`, and the roster count picks up `N27`.
[[records/enforcement-arc]] EN-39 carries the run. ⚑ **`N1` reads `open` while
`E184` has a draft SPEC**; that move goes through `pack.py` and is left to the
SPEC audit. Obligations suggested for other arcs are queued in
`.planning/DISPATCH-QUEUE.md`, one revisit per arc. **Next is unchanged by this
run**: the wave in that queue, with `N24` the one designed row nothing blocks.

⚑ **2026-09-30: RESCOPE. `E39` and `E171` are homed here as `N25` and `N26`.**
Trigger: [[records/author-calls]], the `ruled` row homing `E39` on this arc
(`1b9961e`). `N25` is the effect row with its row variable and its algebra,
entry removal included; alarms type as crossings in it and their handler stays
`E26`'s. `N26` is the membrane at the call, complete on today's bit. Both are
`open` in a new `effect` group and serve requirement 1. Next stage is
`element-design`, `N25` first, because `memory-discipline/M9` waits on it
([[records/enforcement-arc]] EN-37).

⚑ **2026-09-29: RESCOPE. An optimization enters this arc as a checked rewrite,
and `N7`'s work divides.** Trigger: [[records/findings]] FD-55 (`3bf4fa7`), on
the author's direction of the same day to build what the goals need and to
optimize hard. Requirement 7 and rows `N23` and `N24` opened; `N7` amended so
`dead` re-enters only under `N23`. FD-55's eight candidates, tested against the
requirements and [[goals/enforcement]]: the per-pass value check is `N23`;
`dead`'s repair is a property of `N7`, E17's row; the rule-level check for
`fold` is `N24`; the inlining and specializer agreement obligations are `N23`
quantified over `emitted-speed/X11` and `X10`, with their counters, budgets and
the ancestor check staying there; the check's price is a placement call on
`N23` and opens no row; region soundness is `E41`'s and `E22`'s typing half,
rostered at `substrate-floor/SU15` and `SU16` and unseated; the lift is a
language decision. Three calls went to [[records/author-calls]]: where the value
check runs, whether a quantity-0 value may be lifted into emitted code, and
which arc owns the region class. ⚑ **`emitted-speed/X10` calls `specialize`
"meaning-preserving", and `specialize` ends in `dead`**
(`lib/lowering/upper/optimize.chiral:256`), the pass that grades `33 passed, 9
failed`. That arc lies outside this run's write surface, and the correction is owed there.
[[records/enforcement-arc]] EN-36 carries the run. **`N23` is the row to design
first**: its falsifier already exists and its first precondition is three
comparison arms missing from one function, `eval-prim`.

⚑ **2026-09-23: a seventeenth `Term` former is absorbed silently by four walks,
and no gate in this tier sees the class. No row opened.**
[[records/enforcement-arc]] `EN-35` carries the measurement and
`records/checker-core.md` `CK-02` carries the census behind it. `Term` has
sixteen formers (`lib/surface/syntax.chiral:18-34`) and ten `case` expressions
walk them; four carry every arm, so `jg-nonexhaustive`
(`lib/typing/kernel.chiral:1319`) refuses a new one at compile time, and six end
in a `_` that answers for it unseen. **Two of the six are already this arc's and
already ruled**: E184's decision 3 takes the `(_ (none))` arms at
`lib/lowering/compile-front.chiral:72` and `:134` out, recorded below. The four
the ruling does not reach are `tot-tr` (`lib/typing/totality-check.chiral:84`,
defaulting at `:103` to `(tot-glob "")`), `mentions?`
(`lib/surface/data.chiral:203`, defaulting at `:217` to `false`), `walk`
(`:258`, defaulting at `:282` to `(pos-ok)`) and `sp-rw`
(`lib/lowering/upper/specialize-singleton.chiral:124`, defaulting at `:158` to
its own argument). The
middle two are the strict-positivity judgment `docs/definitions/status-ledger.md:163`
records as verified for the direct case. **Why it is requirement 6's.** The
nearest instrument is E158's `G6` at `tools/test/doc.sh:509-545`, which censuses
a second **defining** occurrence of a `lib/prelude/doc.chiral` name and whose
`M6` proves it sees one; a new `Term` former defines nothing `G6` reads. The two
gate roots that do name a former, `tools/test/samples/e181_pretty.prog:88` and
`tools/test/samples/e170_infer_arms.prog:148`, exercise two of the four walks
that already refuse, and the second sits behind Phase 12 at NOT PORTED. This is
`enforcement/N21`'s shape, a class with zero gate rows that a row-quality check
cannot see, and `N21` does not reach it: that row quantifies over
`docs/definitions/bug-classes.md`'s 28 classes and that document carries no class
for a constructor absorbed by a catch-all, its nearest rows at `:73` and `:116`
being case coverage, which the compiler already refuses. **Whether this widens
`N21`, widens `checker-core/CK19`, or earns a row is a design question no run
has asked, and this note asks none of them.**

⚑ **2026-09-10: the refinement-atom widening has an owner, `enforcement/N22`.** `PRB-82` measured
the routing at `lib/typing/refine.chiral:7` as wrong and `enforcement/N18` §5 question 5 left the
row owed without coining an id. `E41`'s audited SPEC settles the boundary: that element owns the
linear sum `(<= (+ o s) cap)` and names the general solver a non-goal, so the application operand
and the `=>` binder scope fall outside it. `N22` is `open` and its next stage is `element-design`.
`PRB-79` and `PRB-82` now read `owner: enforcement/N22`. `GAP-23` is a sibling absence in the same
file with a different consumer set, value-range propagation for the optimizer, and it keeps
`owner: none`.

⚑ **2026-09-10, later: E184's LAST BLOCKING DECISION IS RULED AND THE SPEC STAGE IS OPEN.** Decision 3
is ruled **retype the producer**: `term->ntalty`, `term->ntalty-list` and `term->ncore` become result
sums, the `(_ (none))` arms at `lib/lowering/compile-front.chiral:72` and `:134` go, and
`lib/typing/kernel.chiral:1319` becomes the instrument. Decision 2 follows with no separate ruling,
because removing the `_` arms forces one arm per unnamed head, so `SkHead`'s width is settled by the
compiler rather than by a count. The cost is accepted and named: 12 enclosing functions in one blob
module, and 3 sinks that today drop a whole entity must say what they dropped. **All seven of the
worked example's decisions are now closed**, four by the tree's own text and three by the author.
[[records/author-calls]] carries each with its reason. **Next stage is `design-to-spec` on E184.**

⚑ **2026-09-10: E184 is paperwork-current and blocked on TWO author decisions, in that order.** The
domain was ruled 2026-09-10 ([[records/author-calls]], `ruled`) and EN-30 lifted the SPEC bar, so
what stands in front of E184's SPEC is decisions 2 and 3 of
`docs/examples/E184-def-fate-sum.md` §6. **Rule 3 first**: [[records/findings]] FD-25 measured that
ruling 3 collapses or restores 2 while ruling 2 first settles nothing. Four of the seven decisions
are already closed by the tree's own text, decisions 1 and 5 are ruled by the author, and the two
arm-count sub-questions hold their own register row. **Nothing else bars the SPEC.** Every text
carrying the falsified pre-pass domain or the rename reading was repointed 2026-09-10: the four
mint-row copies (`403aaed`), `docs/decisions/decision-def-partition.md` (EN-32, `49fc335`,
`fef80ac`) and `docs/examples/INDEX.md` (`9c767a1`). The research behind the two standing decisions
is FD-21 through FD-25, 66 pins.

⚑ **2026-09-10: RESCOPE. A primitive lies about its own bounds and no requirement here reached it.** Trigger: `docs/arcs/parts/diagnostics-L5.md` (`a14b298`), the design of `diagnostics/L5`. Before this run a grep over this file's 907 lines for *bounds*, *overread*, *memory safety*, *out-of-range*, `str-sub` and `bslice` returned **zero hits**, and no requirement cited [[bug-classes]]. That is the finding, and it is not a `str-sub` bug report: `E176` owns the routine's repair and this arc owns the class, the gate and the reach. Four rows opened, `N18` through `N21`, and a fourth group `safety` with them. Three rows amended in place: requirement 2's closure buys type preservation and would accept the out-of-range copy, requirement 6 is satisfied by a gate tier whose entire contact with the primitive is safe by accident, and `enforcement/N17`'s stated boundary excluded a hand-written `TIFn` two lines below the spans it names. **What this arc's own thesis makes of it.** Everything is a type carried from upper to lower before translation to machine code, and this defect passes every stage of that carriage: it type-checks at the surface (`(-> Str I64 I64 Str)` says nothing about range), it lowers to a well-typed `TIFn`, `ck-prog` would accept it, and it emits a read outside the buffer. `docs/goals/enforcement.md`'s State section already draws the line the rows are written against: *"A bug class comes off the list when it can be stated as a judgment and a gate fails when the judgment stops holding. Anything short of that is a bug the language happens to catch today."* [[records/enforcement-arc]] EN-31 carries the run.

⚑ **FIVE AUTHOR CALLS, RAISED 2026-09-10. ONE IS RULED AND FOUR STAND.** A revisit that resolves its own call has taken the author's decision. Each carries both sides. **Rows in [[records/author-calls]] were owed when this block was written, because this run's write surface did not include that file; all five hold rows there today at `:84-88`.** ⚑ **2026-09-18: item 2 is RULED and its paragraph carries the answer. Items 1, 3, 4 and 5 are still `unreviewed` and nothing under them is amended.**

1. **Does [[goals/enforcement]] need a sixth done-condition for memory safety?** *For:* its five conditions are about ledger rows, the tal floor, checker agreement, gate mutants and native tooling, and none observes whether a program can read outside a buffer. The goal's own State section names bounds among the five things the vocabulary cannot say, and `docs/definitions/bug-classes.md`'s *"buffer overread and overwrite"* row reads `none` with a blank element cell. *Against:* condition 1 is the general form and bounds is one capability among 28 classes; a condition per class turns a five-condition goal into a checklist, and `bug-classes.md` is `status: draft` and says adding a class with no element is expected. Authoring an ambition is the author's and this run wrote no condition.
2. **Which arc owns the bounds class?** *Enforcement:* the missing artifacts are a judgment and a gate, which are requirements 1 and 6's subjects. *Diagnostics:* `E176` and `diagnostics/L5` already own the routine, and splitting one defect across two arcs is the collision `arc-open` exists to catch. *Text-tools:* [[banks/text]] shard A owns the slice territory and `text-tools/L6`, the length-indexed `Str`, is already owed there. [[decisions/decision-primitive-with-consumer]] explicitly does not rule on which arc holds a pair whose halves sit in different arcs, and [[arcs/README]] allows many-to-many. `N18` is written here on the judgment-and-gate reading; if the call goes the other way the row moves whole and keeps its id. ⚑ **RULED 2026-09-18 by the author: BOTH, enforcement and diagnostics each own the class** (`records/author-calls.md:85`, `ruled`). The author's words: *"probably can give to enforcement and diagnostics its really part of both realistically"*. `N18` does not move and keeps its id. The text-tools branch was measured false before the call reached the author: `docs/arcs/text-tools-arc.md` rosters `P1` through `P4`, there is no `L6` and no length-indexed `Str`, and [[banks/text]] shard A is rostered by no arc at all, which the ruling does not close. ⚑ The division underneath, diagnostics owning the ROUTINE and enforcement the JUDGMENT AND THE GATE, is the register row's derivation from the two readings above and not the author's words, so a later pass tests it rather than inherits it. ⚑ **The ruling takes the bounds class only.** `records/homing-triage.md:259-261` widened the same question to the bounds and region class; the region half, `E22` and `E41`, is unseated and `substrate-floor/SU15` and `SU16` stay `open` on the narrowed condition.
3. **Is a clamp an enforcement outcome, or does it discharge the class by hiding it?** This is the sharpest one. `diagnostics/L5` §4 Shape A's own *Forbids* reads *"an out-of-range call can no longer be detected. Silent truncation replaces silent over-read."* *For the clamp:* it closes the memory-safety hole, and §2 measured the refinement route unconstructible over a `Str` with no index, so demanding a judgment blocks the repair behind a language element nobody has scheduled. *Against:* a clamp is a total runtime function that answers, not a rule that refuses, so the capability lands at IMPLEMENTED and never at ENFORCED, and `bug-classes.md`'s row would move from `none` to something the language still cannot say. The goal's State section calls that *"a bug the language happens to catch today."* The call decides what state that row is allowed to read after `E176` builds.
4. **Does the typed-assembly floor owe a bounds obligation, or is target well-typedness the whole claim?** *Whole claim:* [[decisions/decision-preserve-check]] fixes the floor as two rungs, T0 type preservation and T1 value agreement, and bounds is a third property belonging to a memory-safety rung nobody has drawn. *Owes it:* `lib/lowering/tal/ssa.chiral:24-25` claims the artifact carries what the checker needs to re-verify independently, PRB-75 and `N17` already measure three constructors short of that closure, and an index with no bound is the same argument in a second direction. FD-17 put `checkcast` and `ref.cast` at this exact position. `N19` is written with both branches in its `what` cell because the call is unmade.
5. **Does requirement 6 quantify over gate rows or over bug classes?** *Rows:* it is inherited verbatim from goal condition 4 and is a quality check on the gates that exist, checkable against [[records/gate-audit]]. *Classes:* as written it is satisfied by a suite that reads `412 passed, 0 failed` over a primitive that segfaults, because a class with no row cannot fail a row-quality check. Widening a goal condition is the author's; `N21` is scoped to the mechanical half either way.

**The `E176`-before-`E182` sequencing question is NOT this finding's author call.** It is carried on `docs/arcs/diagnostics-arc.md:88-96` and `records/author-calls.md:374-380`, it predates this run, and it is not restated here as though the trigger raised it.

⚑ **2026-09-08: the TAL conformance property has rows, five of them, and three older rows were amended where the findings redefined them.** The property is the author's, carried by `.planning/TAL-CONFORMANCE-QUEUE.md`: type the upper language and the lowering is fully and properly typed. Six research slices landed the same day as FD-15 through FD-20 and `docs/decisions/decision-preserve-check.md` settled the shape, two rungs split by `ttype`'s `Maybe`, and none of it had a roster row to be designed from. `N13` is the T1 rung, `N14` is `ttype`'s totality, `N15` is `tal-ty=?`, `N16` is `shape-eq`'s split criterion, `N17` is the three untyped heap forms. `N6`, `N8` and `N9` were amended: E16's fourth deliverable now has a definition and its second is measured absent (LIM-19), E18's reference interpreter is measurably one half of a pair E18 does not hold, and E70 carries the same two-rung phrase with its slice unrun. **`N13` is the row to design first.** It is the only new row whose origin is `connect`, both its halves are written and unimported at 187 and 109 lines, `docs/elements/catalog.md:484` E169 half (a) already describes the instrument with no arc naming it, and it is the one rung that convicts EN-20, the live case where `ck-prog` accepted a program returning `0` where the source returned `30`. `N14` is second, because FD-20 measured the total type translation as the precondition of writing the typed claim down at all. R7 of the queue is UNRUN and it is `N9`'s, so E70 cannot be designed against a finding yet.

⚑ **2026-09-08: requirement 4 is REOPENED and G18 is green.** The author ruled (`records/lenses/problems.md` PRB-70) that `lowering/tal/check` stays OUTSIDE the compiler closure and that the wiring is the defect. `b613a8f` repointed `eff-lower.chiral:20` and `optimize.chiral:17` at `lowering/tal/ssa`, where the typed IR they cited is declared, and cut `re-check`. The compiler is at `C1 == C2`, 1,220,984 bytes, blob 840,440. `tools/test/tal-check.sh` reads `21 ok, 0 FAIL`, `tools/test/run-tests.sh` reads `412 passed, 0 failed` with `93 roots built, 0 failed` and gate PASSED, unchanged from the pre-change baseline. `38ecdba` cut opt-census.sh's two wiring rows and two wiring mutants and kept the four census rows, re-pinned at `census tfns=1548 ok=1517 err=31 defs=1518 skipped=10 unfolded-ok=1517`, reading `8 passed, 0 failed`. **Requirement 4's second branch is what is owed next: E17's ledger row has to say why the re-check does not run, and nothing says it yet.** `N8` is no longer half-moved by the closure question; what it owes is the call site `ck-prog` has never had. EN-26 carries the measurement.
⚑ **2026-09-06: three rows opened and the arc now serves all six requirements.** `N10` and `N11` came from the native-tests ruling, closing `GAP-02` and `GAP-03`. `N12` is the TFn census, which became buildable when E154's eleven collisions were prefixed away: zero names in `lowering/tal/check` collide with any module under `lib/` today, so a probe imports the real checker instead of copying it. **Nine record rows rest on that census and none can be re-run until `N12` exists**, which makes it the highest-leverage row here. `PRB-70` also measured `check.chiral` inside the compiler closure with `ck-prog` called by nothing, so `N8` is half-moved.
**2026-09-05: resume from `.planning/archive/handoffs/HANDOFF-2026-09-05.md`.** It supersedes
`.planning/archive/handoffs/HANDOFF-2026-09-04-EVENING.md`, which is kept for its measurements.
That file carries the state, the six requirements in working order, the DCE
defect a fresh session must not rediscover, the open author calls and the rules
that bit.

**All four minted elements in this arc's band are built.** E185, E186, E187 and
E188 reached `built`; `E184` and `E189` are the two `design` rows left in the
band, and `E189` is the last free number. E184 needs the full pipeline and has
no pre-run.

⚑ **EN-20's live miscompile is E188's and E188 is built.** What EN-24 opened in
its place is a second live miscompile: **wiring `optimize` whole miscompiles the
compiler.** `fold` alone is `42 passed, 0 failed`; **`dead` alone is
`33 passed, 9 failed`**, and `re-check` accepts the dead residual. DCE is
excluded from the shipped wiring and named in requirement 4. No instrument in
the tree can refuse it, because `ck-fn` accepts it. Repairing `dead` and finding
an instrument that can refuse it are E17's remaining work.

**Requirement 5 is first priority by author direction** and
`.planning/archive/handoffs/HANDOFF-2026-09-04.md` carries the full queue. The gate tier reads
7,136 lines of shell against `prog/test-runner.prog` at 134 lines, the only
native part of that floor, with 240 invocations of the four classic tools across
it and a built composition behind 30 of them. The program of work is gated on
[[arcs/independent-judgment-arc]] J1, the distinctness criterion, rowed there as
not started (TC-12).

⚑ **REQUIREMENTS 3 AND 4 ARE NOT CLOSED ON CONTENT, AND THIS PARAGRAPH SAID
THEY WERE.** Requirement 3's evidence is Phase 22, `tools/test/tal-check.sh`,
which exits 1 at HEAD reading `20 ok, 1 FAIL` on G18. Requirement 4's closure
shipped no gate, left G18 unrun, and rests on an uncommitted probe
([[records/enforcement-arc]] EN-25). Requirement 2 is still the live one, and
what it has left is the 32 `call: unknown tal function` refusals on port
externs, first `bput-u8`. That figure comes from the same uncommitted probe and
cannot be re-derived from the tree.

**The eleven name collisions are resolved and block nothing.** They were prefixed
`tck-` at `5b4fb71`, and `lowering/tal/check` loads beside the compiler's whole
blob today. The census paragraph below is the pre-`5b4fb71` reading and is kept
for the collision census it carries, not for its conclusion. The refuse-or-carry
ruling in [[records/author-calls]] is a separate and still-open call. **EN-17 is
ruled**: E186 settled the `$kI_J` capture constructor's field types as
`concrete` on 2026-09-04, so requirement 2 no longer carries it.

**The enabling change LANDED at `5b4fb71`, and this paragraph is the census it
was measured from.** ⚑ Its opening sentence read "measured, then reverted" until
2026-09-05, when EN-24 loaded the module beside the blob and found it clean.
`lib/lowering/tal/check.chiral` declares **11 top-level names that already exist
in the compiler's blob** (`CkR`/`ck-ok`/`ck-err` against `lib/typing/kernel.chiral:411`,
`CovR`/`cov-ok` against `lib/surface/data.chiral:37`, `find-ctor`, and five
byte-identical duplicates of `lower.chiral:160-191`), so importing it is a
`duplicate label` refusal at load before any type-checking. That is E154's
fifth instance. `tools/test/diag.sh:250-256` already records the collision as
deliberate.

Resolving them plus inserting the call site reaches a fixpoint at `K2 == K3` and
the suite runs `320 passed, 1 failed`, the one failure being `diag.sh:256`
grepping for a renamed literal, and repointing that guard cascades through
**seven sha256-pinned gate scripts over two rounds**. ⚑ **This paragraph read
"which is why it was reverted rather than half-shipped" until 2026-09-05.** It
was not reverted. `5b4fb71` shipped the renames, and EN-24 measured the module
loading clean beside the blob.

The diagnosis slice for the four classes ran 2026-09-03, EN-08 to EN-13. What is
still owed before any of this lands is the refuse-or-carry ruling, which is the
author's.

[[arcs/display-calculus-arc]]'s resume state names a further item on this
requirement's surface: `tools/pack/pack.py`'s prefix gate has no adapter and
no `--mark` path for that arc's rows, so its pipeline has no deterministic
finish on a PASS.

## Open: minted, not built

### E184

| E184 | **Attribution: every def's fate is stated by the compiler, with evidence, and checked** | Not built. Minted 2026-09-01. Attribution is **not measurable today**: five mechanisms decide a def's fate, only three leave a record, and all of it is discarded on the success arm. Seven requirements. **R1, a total fate function** over every def in the compiler's closure, a closed sum with no `_` arm: `emitted <label>` · `specialized-into <names>` (because `specialize-singletons` rewrites rather than drops) · `erased-by-design` (the type-level defs `filter-erasable` is supposed to remove) · `skipped <reason>`. The `erased-by-design` arm is required rather than optional: a type-level def is not a failed lowering, and without that arm every ratio built on the fates is noise. **R2, reasons carry evidence, not strings.** `skipped`'s reason is itself a closed sum: extern-with-no-wrapper naming the op, type-does-not-peel naming which type and where, callee-cascade naming the chain. E157's rule applies unchanged, and a `str-cat`'d sentence here reintroduces what E157 removed. **R3, `peel-def` stops returning `(Maybe NDef)`** and becomes a result sum. `compile-front.chiral:203-210` drops a def by returning `(none)` and keeps no record at all, the only one of the five mechanisms that leaves no trace, so nothing downstream can recover it. **R4, the record survives success.** `compile-all.chiral:34-38` discards the `skips` list on the `elf-ok` arm, so it surfaces only on an emit failure. **R5, the cascade is rooted.** `prune-fix` (`compile-back.chiral:210`) is transitive, and the cascade record is built at `compile-back.chiral:210`, in `prune-pass`, so "dropped because callee X was dropped" is a pointer rather than an attribution; every chain must resolve to a non-cascade root, and `skip-diag.chiral` already carries E97's blame chain as the existing shape, which is why it is the right home. **R6, fates survive a renaming, and this is the design fork.** `specialize-singletons` (`compile-front.chiral:20`) runs before peel and changes a def's identity: `x64` becomes `x64$0`, `x64$1` and so on. Fates are therefore a relation across a renaming, and the rename mapping has to be produced by the pass that performs it and carried the rest of the way. Get it wrong and monomorphized singletons read as failures, which is exactly the misreading that made the earlier measurement worthless. **R7, conservation checked inside the compile, plus an exit.** The fates partition the closure's def set, exactly one per def, and folding them reproduces the emitted set; a def with no fate, or with two, fails the compile. That is the line between attribution and logging. `bin/chirality` has compile / run / check / test and no exit for the report, so one is owed, and the gate that reads it is a chirality program on E168's test floor rather than a shell script. **Cost:** roughly 150 to 250 LOC across five modules, three signature changes (`peel-def`, `specialize-singletons` emitting its rename relation, `compile-all` threading fates), plus build-new → test → promote with the fixpoint verified and the Step-0 precondition checked first. **Needs the full pipeline** (worked example → audit → SPEC → audit → implement): the fate taxonomy is a taxonomy and R6 is a genuine fork. The pre-run may recommend splitting R6 into its own element; if it does, that split mints its rows in the same change. ⚑ **The one read-only probe is gone.** Compiling through the E166 `Mach`→C leg and joining mangled C symbol names back to def names died with that leg (`d8bcec5`, `d0c5dd5`), and was never legitimate anyway: it shared `compile-front` and `compile-back` whole and differed only at emit, which is one formulation with two emitters, the shape `docs/decisions/decision-self-verification.md` §0 explicitly rules out. ⚑ **Measured 2026-09-01:** `skip-reason` (`lib/lowering/upper/lower.chiral:83-93`) together with `eligible?`, `lower-all`, `lower-def` and `LowRes` has **no caller outside its own file**; the live path imports `lower` for `compile-fn` only (`compile-back.chiral:15`), so the four exclusions those functions name (dependent type, effectful, quantified binder, type does not lower) are **never produced by a real compile**. Full requirement text: `docs/arcs/enforcement-arc.md`. ⚑ **This is the row as minted 2026-09-01, and R1, R6 and R7 were amended twice since, 2026-09-09 and 2026-09-10.** `#### The seven requirements` in this section carries the live text with the ⚑ blocks that made it, and `#### Cost` carries the two struck cost clauses; the runs are [[records/enforcement-arc]] EN-29 and EN-30. Struck in this cell: the domain as the pre-pass def set, `specialize-singletons`' *renaming* and its standing as the design fork, and the fold over the closure's def set. | `OURS`; ←E97, ←E157, ←E168 |

| E184 | lowering | design | **Attribution: every def's fate is stated by the compiler, with evidence, and checked.** A total fate function over every def in the compiler's closure, a closed sum with no `_` arm: `emitted <label>` / `specialized-into <names>` / `erased-by-design` / `skipped <reason>`, with `skipped`'s reason itself a closed sum carrying evidence (extern-with-no-wrapper, type-does-not-peel, callee-cascade), so E157's rule applies unchanged. `peel-def` stops returning `(Maybe NDef)`: `compile-front.chiral:203-210` drops a def with no record at all. `compile-all.chiral:34-38` stops discarding `skips` on the `elf-ok` arm. `prune-fix`'s transitive cascade (`compile-back.chiral:210`, record built at `compile-back.chiral:210` in `prune-pass`) resolves to a non-cascade root, in `skip-diag.chiral` beside E97's blame chain. Fates survive `specialize-singletons`' renaming (`compile-front.chiral:20`, `x64` becomes `x64$0`), which is the design fork: get it wrong and monomorphized singletons read as failures. Conservation is checked inside the compile, one fate per def, folding to the emitted set, with a report exit `bin/chirality` does not have and a gate on E168's floor. **Attribution is not measurable today:** five mechanisms decide a fate, three leave a record, all of it discarded on success. The one read-only probe died with the E166 C leg (`d8bcec5`, `d0c5dd5`) and was never legitimate, one formulation with two emitters. Measured 2026-09-01: `skip-reason` (`lib/lowering/upper/lower.chiral:83-93`) with `eligible?`/`lower-all`/`lower-def`/`LowRes` has no caller outside its own file, so its four exclusions never occur in a real compile. ~150-250 LOC, five modules, three signature changes, full BUILD RULE. **Pipeline: yes.** Minted 2026-09-01; full text in `docs/arcs/enforcement-arc.md`. ⚑ **This is the row as minted 2026-09-01, and R1, R6 and R7 were amended twice since, 2026-09-09 and 2026-09-10.** `#### The seven requirements` in this section carries the live text with the ⚑ blocks that made it, and `#### Cost` carries the two struck cost clauses; the runs are [[records/enforcement-arc]] EN-29 and EN-30. Struck in this cell: the domain as the pre-pass def set, `specialize-singletons`' *renaming* and its standing as the design fork, and the fold over the closure's def set. | ←E97, ←E157, ←E168 |


#### The seven requirements

**R1. A total fate function.** Every def in the compiler's closure maps to exactly
one fate. Closed sum, no `_` arm. Arms: `emitted <label>`; `specialized-into
<names>`, because `specialize-singletons` rewrites rather than drops;
`erased-by-design`, for the type-level defs `filter-erasable` is supposed to
remove; `skipped <reason>`. The `erased-by-design` arm is required rather than
optional: a type-level def is not a failed lowering, and without that arm every
ratio built on the fates is noise.

⚑ **THE DOMAIN IS FALSIFIED AND THE CLOSED SUM IS CONFIRMED, MEASURED 2026-09-09
BY [[records/findings]] FD-21.** Ten pinned sources. Six systems read at their own
sources: DWARF 5, ECMA-426 source maps, LLVM's debug-info rules, LLVM's machine
outliner, GHC's cost centres, AutoFDO, plus Graf and Peyton Jones on selective
lambda lifting.

**What this requirement fixes as the domain.** *Every def in the compiler's
closure*, which R6 below and [[decisions/decision-def-partition]] §1 both read as
the set standing before `specialize-singletons`.

**The artifact carries names that set does not contain.** `lift-lifted`
(`lib/lowering/upper/specialize-singleton.chiral:195`) builds a new global
`<gname>$<i>` out of a field body, **13 of them on `prog/compiler.prog`**, and
`outline` (`lib/lowering/upper/lower.chiral:311-319`) builds `<name>$<ncase>`,
which `lib/lowering/compile-back.chiral:272` adopts whole as `(cons main extra)`,
**40 outlined extras across 1,509 lowered defs** (`docs/examples/E184-def-fate-sum.md` §1 M-A
and M-D). A function whose domain is the pre-pass set cannot claim a label the
emitted program carries.

**`PRINCIPLES.md` §1 names this shape and its example is the argument.** *"A
seccomp filter is only as complete as the syscall table it enumerates. The fix is
never a longer denylist; it is a model that covers the whole surface, so 'deny by
default' actually means everything."* The pre-pass def set is the enumerated
table and the artifact's name set is the surface. An arm added to the sum while
the domain stays fixed closes nothing, because a created name sits outside the
function before any arm is reached. A fifth arm **over a widened domain** is the
other move and it is DWARF's: a created entity enters with its own identity and a
typed field naming its origin (DWARF5:6070), and an entity with no pre-pass
existence carries no origin field at all (DWARF5:6148-6154). One sum spends two
of its arms on the two levels, so what stays open is which set the function ranges
over.

**One clause survives with an occupant.** *Closed sum, no `_` arm* is shipped by
LLVM, which annotates every instruction that has no source location with one of
four named values, compiler-generated, dropped, unknown and temporary, and detects
an unannotated absence in a coverage-tracking build (LLVMDBGUP:166-194). That is
this clause with a checker behind it, at instruction granularity.

**What this requirement stops asserting: the domain.** FD-21 finds **no occupant**
for the pre-pass set alone as the domain of a total per-definition sum, and prices
the two occupied shapes: the pre-pass set plus what the pass created, which is
DWARF's, and the post-pass set, which is the one system shipping the clause above.
That is decision 1 in `docs/examples/E184-def-fate-sum.md` §6 and it stays the
author's. Spelling `FateRec`'s domain is barred to the SPEC stage until it is
ruled.

**And *exactly one fate* is contingent on the same ruling.** `alloc-growing` is
the source of a `specialized-into` relation and is skipped at `compile-fn` (M-D),
so it takes two arms under the pre-pass domain and one under the post-pass domain.
FD-21 records that nothing surveyed decides whether a definition that survives a
pass and is also the origin of a created one takes one arm or two, because DWARF's
abstract instance root sits in a different sum from the arms a concrete instance
carries.

⚑ **THE DOMAIN IS RULED 2026-09-10 AND THE BAR ON THE SPEC STAGE LIFTS.**
[[records/author-calls]] carries the row *"The domain of E184's fate function, and
whether a deleted definition keeps a fate"* at `ruled` (`0ffa1ae`), and the ruling
with its measurements is `docs/examples/E184-def-fate-sum.md` §6 decision 1.

**The domain is option (ii): the pre-pass def set plus what the pass created**,
computed in two stages. Option (iii) is refused because `x64` and `mach-galo`
having no fate once the pass deleted them is the ungoverned departure
`PRINCIPLES.md` §1 forbids. Option (i) was already dead at [[records/findings]]
FD-21, with no occupant in six systems.

**Deletion is never a fate.** A definition that leaves the globals list leaves
through `ft-specialized` naming its successors, and there is no other exit. Read
at HEAD `0ffa1ae` for this run rather than carried from the ruling: `process-mk`
(`lib/lowering/upper/specialize-singleton.chiral:202`) builds the prune list as
`(cons gname (projs->names ps))`, the singleton global plus its projectors, and
`prune-live` (`:227`) hands `drop-pruned` only the names `sp-refd-gs` finds no
surviving reference for. A name is deleted **because** its content was lifted
into `$i` globals and its projections rewritten onto them, so every departure
from the globals list is already a specialization consequence and the ruling
costs no new machinery. The two back-end deleters are already inside the fate
system: `prune-pass` files `(mk-skrec (tfn-nm f) (sk-callee cn))` at
`lib/lowering/compile-back.chiral:204-211`, and `filter-erasable` files
`(mk-skrec (tfn-nm f) (sk-extern op))` at `:191` on its `(some op)` arm. Its
silent `none` arm at `:189` still drops with no record, which is M-C's finding
and R3's obligation rather than a second exit from the globals list.

**The arm list grows to five and the sum stays closed.** Option (ii) carries
`ft-created (by Str)` for a name with no pre-pass existence, which is DWARF's
published shape: a concrete instance tree may hold entries with no counterpart in
the abstract instance tree, and those carry no `DW_AT_abstract_origin`
(DWARF5:6148-6154). Closure survives a growing compiler because **a new
specialization is a new instance in `ft-specialized`'s `(List Str)` and never a
new arm**. So *closed sum, no `_` arm* stops being a promise to keep editing the
sum as passes are added. FD-23 measured CakeML doing this shape, a name map
threaded through the backend and unioned with four later passes' own stubs, which
is the modular and reproducible recheck the ruling names.

**What the SPEC stage may now do.** Spell `FateRec`'s domain. The bar EN-29 put
on it is lifted.

**What stays the author's, and it is two arm-count questions rather than the
domain.** Both are the 2026-09-09 sub-question ⚑ in
`docs/examples/E184-def-fate-sum.md` §6 decision 1 and neither is ruled.
(a) Whether `specialize-singletons`' creations and `outline`'s creations take one
arm or two: `outline` extracts one case from one definition and so has exactly one
origin, DWARF's out-of-line-instance construct (DWARF5:6188-6214), while LLVM's
machine outliner merges N candidate sites into one function and sets no origin
field (LLVMOUTLINER:950, :1002-1020). (b) Whether a definition that survives the
pass and is also the origin of a created one takes one arm or two. The ruling
narrows (b) without closing it: `ft-specialized` is stated as the exit of a
**departure**, and `alloc-growing` does not depart, because `prune-live` keeps it
wherever `sp-refd-gs` finds a reference and E188's example measures it reaching
`compile-fn` and being skipped there (M-D). Reading that as *one arm, `skipped`*
is the author's act and this run does not take it.

**R2. Reasons carry evidence, not strings.** `skipped`'s reason is itself a closed
sum: extern-with-no-wrapper naming the op; type-does-not-peel naming which type and
where; callee-cascade naming the chain. E157's rule applies unchanged, and a
`str-cat`'d sentence here reintroduces what E157 removed.

**R3. `peel-def` stops returning `(Maybe NDef)`.** `compile-front.chiral:203-210`
drops a def by returning `(none)` and keeps no record at all. It becomes a result
sum. This is the only one of the five mechanisms that leaves no trace, so nothing
downstream can recover it.

**R4. The record survives success.** `compile-all.chiral:34-38` discards the
`skips` list on the `elf-ok` arm, so it surfaces only on an emit failure. Fates
must return on success.

**R5. The cascade is rooted.** `prune-fix` (`compile-back.chiral:210`) is
transitive, and the cascade record is built at `compile-back.chiral:210`, in
`prune-pass`. "Dropped because callee X was dropped" is a pointer rather than an
attribution. Every chain resolves to a non-cascade root. `skip-diag.chiral`
already carries E97's blame chain as the existing shape, which is why it is the
right home.

**R6. Fates survive a renaming.** `specialize-singletons`
(`compile-front.chiral:20`) runs before peel and changes a def's identity: `x64`
becomes `x64$0`, `x64$1` and so on. Fates are therefore a relation across a
renaming, and the rename mapping has to be produced by the pass that performs it
and carried the rest of the way. This is the design fork in the element. Get it
wrong and monomorphized singletons read as failures, which is exactly the
misreading that made the earlier measurement worthless. The pre-run may recommend
splitting R6 into its own element; if it does, that split mints its rows in the
same change.

⚑ **THE RENAMING THIS REQUIREMENT IS BUILT ON IS NOT WHAT THE PASS DOES,
MEASURED TWICE ON 2026-09-09.** [[records/findings]] FD-21 and
`docs/examples/E184-def-fate-sum.md` §1 M-D.

**In the tree.** `lift-lifted`
(`lib/lowering/upper/specialize-singleton.chiral:195`) lifts a field body into a
NEW global named `<gname>$<i>`, and `prune-live` (`:227`) deletes the singleton
and its projectors only where `sp-refd-gs` finds no surviving reference. `x64` stands
beside `x64$0` whenever anything still refers to it, so the pass performs a create
and a delete. On `prog/compiler.prog` it creates **13** names and offers **44**
for pruning.

**In the published survey.** No surveyed pass renames and no surveyed system
carries a rename mapping. DWARF, LLVM and GHC each give a created definition its
own identity in the artifact's namespace and relate it to its origin through a
field or a tag, and DWARF keeps the original entry even where zero copies of it
survive (DWARF5:6056-6060). The one source matching this requirement's
prescription is Graf and Peyton Jones' selective lambda lifting, which threads an
expander mapping through the pass (SELLAM:1071); the object it lifts is a LOCAL
binding the transformation consumes (SELLAM:353), so the original has no separate
fate to keep. `lift-lifted` lifts out of a global that survives, which is the case
lambda lifting does not have.

**What stands.** The pass produces a relation and something has to carry it, and
the failure this requirement names is real: get the relation wrong and
monomorphized singletons read as failures. One clause was verified at HEAD and
stands as written, the ordering. `lib/lowering/compile-front.chiral:373` composes
`(bridge-sig (closconv-sig (specialize-singletons sig)) name)`, and the peel it
reaches at `:349` is `peel-globals`
(`lib/lowering/compile-front.chiral:226-233`), so the pass does run before
peel.

**What goes.** The word *renaming*, the *rename mapping* this requirement asked
the pass to emit, and its standing as the element's design fork. FD-21's occupied
shape is a relation across a creation with the created entity in the domain, which
makes the fork R1's domain question above. `docs/examples/E184-def-fate-sum.md` §6
keeps this requirement inside E184 for that reason, so the split flagged at mint
is closed and no element is minted for it.

⚑ **R6 SURVIVES ON ONE CLAUSE, AND THAT CLAUSE IS RESTATED. 2026-09-10.** The
domain question that took R6's standing as the design fork is ruled (R1's ⚑
above), so what is left of this requirement is testable, and it was tested rather
than kept.

**What the ruling absorbs into R1.** The relation and its carrier: a departing
definition's successors ride `ft-specialized` and a created name's origin rides
`ft-created`. The failure mode this requirement named, monomorphized singletons
reading as failures, is the failure `ft-specialized` exists to prevent and R1
states it. The word *renaming*, the rename mapping this requirement asked the
pass to emit, and the fork standing all went at [[records/enforcement-arc]] EN-29.

**What is R6's own, stated by no other requirement.** Option (ii)'s priced cost is
*a domain the compiler has to compute in two stages*, and neither R1 nor R7 says
where the two stages come from. They come from a pass boundary, and this is the
requirement that fixes it. Stage one is `sig-globals` as `specialize-singletons`
receives it. Stage two is the set of names a creating pass added, together with
each name's origin, which only the pass that added them holds. So the original
prescription's **shape** stands with its object replaced: produced by the pass
that performs the creation, and carried the rest of the way. The object is the
created-name-and-origin relation where it was a rename mapping.

**Two creators sit on that obligation, in two halves of the compiler.**
`lift-lifted` (`lib/lowering/upper/specialize-singleton.chiral:195`) creates
`<gname>$<i>` in the front, **13** on `prog/compiler.prog`. `outline`
(`lib/lowering/upper/lower.chiral:311-319`) creates `<name>$<ncase>` in the back
and `lib/lowering/compile-back.chiral:272` adopts it whole as
`(cons main extra)`, **40** outlined extras across 1,509 lowered defs (M-A, M-D).
The carry therefore crosses peel and the whole lowering, and it is what makes the
domain two-stage in fact and not only in name.

**The ordering clause is what makes stage one readable, and it was verified
again at HEAD `0ffa1ae`.** `lib/lowering/compile-front.chiral:373` composes
`(bridge-sig (closconv-sig (specialize-singletons sig)) name)`, and the peel it
reaches at `:349` is `peel-globals`
(`lib/lowering/compile-front.chiral:226-233`). Under a pre-pass domain that
ordering fixed nothing the fate function reads. Under the ruled domain it fixes
the seam: everything `specialize-singletons` receives is stage one, and
everything downstream of it that invents a name is stage two.

**R7. Conservation, checked inside the compile, plus an exit.** The fates
partition the closure's def set: exactly one per def, and folding them reproduces
the emitted set. A def with no fate, or with two, fails the compile. That is the
line between attribution and logging. `bin/chirality` has compile / run / check /
test and no exit for the report, so one is owed, and the gate that reads it is a
chirality program on E168's test floor rather than a shell script.

⚑ **THE FOLD CARRIES R1's DOMAIN AND MOVES WITH IT, AND THE FAIL-THE-COMPILE
HALF HAS NO OCCUPANT. MEASURED 2026-09-09 BY [[records/findings]] FD-21.** *The
closure's def set* is R1's set, so R1's ⚑ reaches this sentence unedited: the
emitted set this requirement folds to carries the 40 outlined labels and the 13
created globals, and no pre-pass def is named by any of them.

Nothing in the ten pinned sources states a conservation obligation of this shape.
LLVM's coverage-tracking mode is the nearest, and it detects a missing annotation
while the compilation succeeds (LLVMDBGUP:190-194). Nothing surveyed prices
computing the domain in two stages, which is what decision 1's option (ii) costs.
So conservation is this tree's own requirement and it stands unpriced against
prior art.

What stands: conservation is the line between attribution and logging, and the
report exit is owed.

⚑ **THE FOLD IS RE-TESTED AGAINST THE RULED TWO-STAGE DOMAIN, 2026-09-10. ONE
PHRASE IS WRONG, THE SHAPE HOLDS, AND ONE COST IS NEW.**

**Wrong: *the closure's def set*.** R1's 2026-09-09 ⚑ fixed that phrase as the
set standing before `specialize-singletons`, and this requirement inherited it
unedited. The ruled domain is the pre-pass set plus what the pass created, so the
set these fates partition is the two-stage domain of R1's ⚑ above and this
sentence should say so.

**Right and unchanged: the fold is a flat set compare.** Decision 1 prices option
(ii) that way, and the tree agrees on both halves. Every emitted label is inside
the domain, because the 40 outlined extras enter at stage two through
`lib/lowering/compile-back.chiral:272` (M-A) and the 13 created globals enter at
stage one through `lib/lowering/upper/specialize-singleton.chiral:195` (M-D).
Every departure from the domain already carries a fate: the specializer's
deletions take `ft-specialized` (`:202`, `:227`), `prune-pass` files
`(mk-skrec (tfn-nm f) (sk-callee cn))` at `lib/lowering/compile-back.chiral:204-211`,
and `filter-erasable` files `(mk-skrec (tfn-nm f) (sk-extern op))` at `:191`. So
`fold` compares two sets and walks no tree, which is what option (i) would have
cost. The one hole is `filter-erasable`'s silent `none` arm at `:189`, which drops
with no record; §6 decision 5 measures that arm firing **zero** times on
`prog/compiler.prog` (`1549 - 1547 = 2`, both cascade), and it is the departure
this fold is built to catch rather than a counter-example to it.

**New, and this requirement is where it lands: the fold has a seat, and the seat
moved.** Stage two closes only after `outline` has run, which is inside
`lower-defs` in the back. *Checked inside the compile* therefore means after the
back end has assembled both stages, so no front-end seat can carry it. EN-29's
reading stands unchanged: nothing in the ten pins prices computing a domain in
two stages, and this cost is this tree's own.

**Still open, and the SPEC stage owns it rather than the author.** Whether *a def
with no fate, or with two, fails the compile* is spelled as a checked fold or as
a linear obligation. The author names E33's process spawn as the same shape:
`lib/runtime/proc.chiral:25-33` declares `(data Reap ())` with
`(child (1 reap Reap) (io Bytes))` under the comment *a linear obligation to wait
on a child. Dropping it is a type error*. A fold detects an unaccounted departure
after the fact; a linear `ft-specialized` makes it unrepresentable, which is the
same reason [[records/findings]] FD-22 found GCC's nearest equivalent partial by
construction. Two things the SPEC must face, from §6 decision 1's fifth ⚑: a
`Reap` is consumed by one waiter while `ft-specialized` names N successors, so it
is a fan-out; and linearity inside the compiler's own source is a commitment
about how those passes are written. This run leaves the choice open and takes
neither side.

**Unchanged: *exactly one per def*.** It carries R1's two remaining arm-count
sub-questions and nothing else.

#### Cost

Roughly 150 to 250 LOC across five modules. Three signature changes: `peel-def`,
`specialize-singletons` emitting its rename relation, and `compile-all` threading
fates. Plus build-new → test → promote with the fixpoint verified and the Step-0
precondition checked first. **Needs the full pipeline** (worked example → audit →
SPEC → audit → implement): the fate taxonomy is a taxonomy, and R6 is a genuine
fork.

⚑ **TWO CLAUSES HERE ARE FALSIFIED, AND THE ESTIMATE IS LEFT STANDING BESIDE ITS
MEASUREMENT. 2026-09-10.** `specialize-singletons` **emitting its rename relation**
is struck: the pass creates and deletes and emits no rename ([[records/enforcement-arc]]
EN-29, M-D). The signature it owes is the created-name-and-origin relation of R6's
second ⚑, and `outline` owes the same relation in the back. **R6 is a genuine fork**
is struck: the fork was the domain and the domain is ruled (R1's second ⚑). The
element still needs the full pipeline, because the taxonomy is a taxonomy and two
arm-count sub-questions are the author's. The **150 to 250 LOC across five modules**
estimate stays as written and is the prediction it was; `docs/examples/E184-def-fate-sum.md`
§6 measures the spelling at **nine blob modules and eleven signature or data changes**,
**380 to 520 LOC**, and the delta between the two is calibration data the SPEC stage
records rather than overwrites.

#### Why the element exists

Attribution is not measurable today. Five mechanisms determine a def's fate and
only three leave a record, all of it discarded on success.

The one read-only probe, compiling through the E166 `Mach`→C leg and joining
mangled C symbol names back to def names, is gone with that leg (`d8bcec5`,
`d0c5dd5`), and was never legitimate anyway: it shared `compile-front` and
`compile-back` whole and differed only at emit, which is one formulation with two
emitters, the shape `docs/decisions/decision-self-verification.md` §0 explicitly
rules out.

Also recorded, measured 2026-09-01: `skip-reason`
(`lib/lowering/upper/lower.chiral:83-93`) together with `eligible?`, `lower-all`,
`lower-def` and `LowRes` have **no caller outside their own file**. The live path
imports `lower` for `compile-fn` only (`compile-back.chiral:15`). So the four
exclusions those functions name (dependent type, effectful, quantified binder,
type does not lower) are **never produced by a real compile**.

### E185

| E185 | **How the `$apply` dispatcher's erased domains are spelled at the lowering type level** | Not built. Minted 2026-09-04. The level is settled and the spelling is open. [[decisions/decision-erased-word-level]] rules that the erased-word type lives strictly at the lowering type level, that `Core` gains no word spelling, and that the kernel's `conv` relation is left alone. What stays open is the SHAPE of the erased position, and [[records/enforcement-arc]] EN-15 is the measurement that stops without it: `apply-ty` spells the dispatcher's domains with one defunctionalization family member's concrete `Core` types (`lib/lowering/upper/closconv.chiral:1081-1083`), reached from `lib/lowering/upper/closconv-driver.chiral:175`, so four dispatchers carry a tal type their own arms contradict and `ck-prog` is right to refuse them. **Two candidates, and `.planning/RESEARCH-EN15-prior-art.md` §6 measures the prior art as split between them.** **(a) A quantified type variable**, with the concrete types on the constructor: Pottier and Gauthier's specialized `apply`, TAL's abstract `α` in a register-file type, TALx86's `∀α:T4`. **(b) A coarse word type of the lower language**, related by subtyping: Java's `Object`, the JVM verifier's `oneWord`, MLton's `RepType` with `isSubtype`. The tree already reaches `tt-word` from a type variable, because `term->ntalty` maps `(t-var i)` to `(nt-word)` at `lib/lowering/compile-front.chiral:70` under the comment *"B1: an erased type variable in a KEPT position"*. That is an observation about machinery that exists, and it settles nothing. **What it touches:** `apply-ty` and its one call site, plus the peel in `lib/lowering/compile-front.chiral`. All of it is compiler source inside the blob, so the full BUILD RULE applies: `build-new → test → promote` with the fixpoint verified and the Step-0 precondition checked first. **Needs the full pipeline** (worked example → audit → SPEC → audit → implement), because the spelling is a genuine choice between shapes the codebase does not settle. **What it closes.** The arc's requirement 2, wiring `ck-prog` onto the shipping path, is what EN-15 blocks today, and this element is what unblocks it. **What it leaves.** [[records/enforcement-arc]] EN-17, the `$kI_J` capture constructor's field types, is a separate author call and stays open: research §7 shows the prior art keeping constructor fields concrete, so the two instances may take different answers. ⚑ **The scope of that sentence is corrected 2026-09-04 by [[records/enforcement-arc]] EN-20.** What EN-15 measured is no miscompile: every one of these values is one word at runtime, the emitted code is correct, and the defect is the type the IR carries. What the sentence over-claimed is the rest of the pass. `arm-body` (`lib/lowering/upper/closconv.chiral:1051-1058`) has one arm for a site whose `def-ctx` fails, and that arm emits the literal `0` as a whole function body. EN-20 demonstrates the wrong value end to end on today's binary, and the arm is reached twice in the compiler's own blob. That defect is **E188** and it leaves E185's spelling question untouched. | `OURS`; ←E16, ←E18 ⛑ **The line citations in this row are stale by the same +67 drift, corrected 2026-09-05 by E187's re-scope run.** `apply-ty` is at `lib/lowering/upper/closconv.chiral:1163-1165` at HEAD and its one call site at `lib/lowering/upper/closconv-driver.chiral:206`; `arm-body` is at `lib/lowering/upper/closconv.chiral:1109-1126`. E188 landed nine commits into `lib/lowering/upper/` after this row was written. `ledger-lint` check R lands a citation on its symbol and does not catch a span that has drifted past it, which is why the class keeps recurring. |

| E185 | lowering | design | **How the `$apply` dispatcher's erased domains are spelled at the lowering type level.** The level is settled by [[decisions/decision-erased-word-level]]: the erased-word type lives strictly at the lowering type level, `Core` gains no word spelling, and the kernel's `conv` relation is left alone. The spelling is open, and the prior art splits (`.planning/RESEARCH-EN15-prior-art.md` §6): a quantified type variable with the concrete types on the constructor (Pottier and Gauthier, TAL's abstract `α`, TALx86's `∀α:T4`), against a coarse word type of the lower language related by subtyping (Java's `Object`, the JVM verifier's `oneWord`, MLton's `RepType`). `term->ntalty` already maps `(t-var i)` to `(nt-word)` at `lib/lowering/compile-front.chiral:70`, which is an observation and not a decision. Touches `apply-ty` (`lib/lowering/upper/closconv.chiral:1081-1083`), its call site (`lib/lowering/upper/closconv-driver.chiral:175`) and the peel, all compiler source, so the full BUILD RULE applies with the fixpoint verified. **Pipeline: yes.** Closing it unblocks the arc's requirement 2, `ck-prog` on the shipping path. It leaves EN-17, the `$kI_J` capture constructor's field types, which is a separate author call. Minted 2026-09-04; full text in `docs/arcs/enforcement-arc.md`. | ←E16, ←E18 ⛑ **The `apply-ty` citations in this row are stale by the same +67 drift, corrected 2026-09-05 by E187's re-scope run.** `apply-ty` is at `lib/lowering/upper/closconv.chiral:1163-1165` at HEAD and its one call site at `lib/lowering/upper/closconv-driver.chiral:206`. E188 landed nine commits into `lib/lowering/upper/` after this row was written. `ledger-lint` check R lands a citation on its symbol and does not catch a span that has drifted past it. |

### E186

| E186 | **The `$k<i>_<j>` capture constructor's field types: concrete, or the erased word** | **BUILT 2026-09-04**, and it RESOLVES rather than builds: the ruling is **`concrete`** and no compiler source moved. The capture constructor's field types stay at the capture's own source type, and the erased word is reached only where that source type has no ground spelling, which is what `site-fields->term` (`lib/lowering/upper/closconv-driver.chiral:153-163`) already writes. The ruling is in [[decisions/decision-erased-word-level]] (`0d87b27`); the measurement is [[records/enforcement-arc]] EN-21 (`13e4a78`); the gate is `tools/test/capture-fields.sh` (`f1d86b7`) over `prog/e186-capture-fields.prog` (`50693c6`) and `tools/test/samples/e186_capture_fields.prog` (`ab18600`), running **`9 ok, 0 FAIL`**: base `ok ok ok ok`, then M1 `ok bad bad ok`, M2 `ok bad ok bad`, M3 `ok ok bad ok`, M4 `bad absent absent absent`, and **M5 `ok ok ok bad`, reddening R4 alone** on the fourth fixture site no golden pins. ⚑ **No file under `lib/` is touched**, so the blob is byte-identical by construction and there is no `build-new → test → promote` and no fixpoint in this element; what `tools/test/run-tests.sh` witnesses is one thing, Phase 7's root census moving **88 → 89**. ⚑ **The gate takes no suite phase number** and declares itself out with a reason, so `registration.sh` G2 and G4 stay green: it is the eighth `PEND` and the fourth script waiting on the standing call in [[records/author-calls]]. ⚑ **That row stays OPEN and carries a pointer**; closing it is the author's own edit. Minted 2026-09-04 by E185's SPEC run, from [[records/enforcement-arc]] EN-17, and the author call EN-17 holds is what this element carries. [[decisions/decision-erased-word-level]] settles where the erased-word type lives and reaches the `$apply` dispatcher's domains only; the capture constructor's fields are a second instance and the prior art answers them the other way. `.planning/RESEARCH-EN15-prior-art.md` §7: Pottier and Gauthier's `succ : Arrow int int` carries concrete field types beside concrete arrow indices, Minamide, Morrisett and Harper hide a heterogeneous environment behind `∃` with the fields concrete inside the pack, and Huang and Yallop's label-context entry keeps the captures at their source types. The structural reason the two instances differ: a capture constructor, spelled by `ctor-name` (`lib/lowering/upper/closconv.chiral:1201`), is applied at exactly one site, its own definition site, so nothing forces its field types to merge, while the shared dispatcher's argument position is constrained by every member of the family at once. ⚑ **E185 does not decide this and does not wait on it.** E185 states the dispatcher's parameter types as the erased word, which makes `$apply7`'s field check in `ck-con` (`lib/lowering/tal/check.chiral:183-196`) pass on the parameter side while the constructor's declared fields stay concrete, so the four dispatchers go green with this question still open. What stays open is whether the fields themselves erase. **The author call comes first** and the pipeline follows it, which is why the element is minted rather than scheduled. ⚑ **The scope of that sentence is corrected 2026-09-04 by [[records/enforcement-arc]] EN-20.** The field-type defect this row carries is no miscompile, for EN-15's reason: every one of these values is one word at runtime and the emitted code is correct. The wider reading, that the `$apply` machinery emits correct code, is false. `arm-body`'s unreachable arm is reached and emits the literal `0` as a whole function body (`lib/lowering/upper/closconv.chiral:1051-1058`), which is **E188**. | `OURS`; ←E185, ←E18 |

| E186 | lowering | built | **The `$k<i>_<j>` capture constructor's field types: concrete, or the erased word.** EN-17 turned from an author call into an element by E185's SPEC run. The 2026-09-04 ruling settles the dispatcher's domains and does not reach the capture constructor, and `.planning/RESEARCH-EN15-prior-art.md` §7 finds both published answers keeping constructor fields CONCRETE. The structural reason: a capture constructor (`ctor-name`, `lib/lowering/upper/closconv.chiral:1201`) is applied at one site, so nothing forces its fields to merge, while the dispatcher's argument position is constrained by the whole family. E185 goes green without this: stating the dispatcher's parameters as the erased word makes `$apply7`'s `ck-con` field check pass on the parameter side with the fields left concrete. **The author call comes first.** Minted 2026-09-04; full text in `docs/arcs/enforcement-arc.md`. ⚑ **BUILT 2026-09-04**: the ruling is **`concrete`**, written in [[decisions/decision-erased-word-level]] (`0d87b27`), measured as [[records/enforcement-arc]] EN-21 (`13e4a78`), and gated by `tools/test/capture-fields.sh` (`f1d86b7`) at `9 ok, 0 FAIL` over four rows and five mutants, M5 reddening R4 alone. No compiler source moved, so there is no fixpoint; Phase 7's root census moves 88 → 89 for `prog/e186-capture-fields.prog`. The gate takes no phase number and the author's row stays open. | ←E185, ←E18 |

#### Why it is separate from E185

One ruling covering both instances would prejudge the second. The dispatcher's
argument position is constrained by every member of its family at once, so it is
the varying side and the erased word is the honest spelling. A capture
constructor is applied at one site only, so it is the concrete side, and every
system in `.planning/RESEARCH-EN15-prior-art.md` §7 keeps it concrete. The
measured `$apply7` rejection is the opposite arrangement to that reading, which
is exactly why the question is open rather than settled by analogy.

#### What it does not block

E185. Stating a dispatcher's parameter types as the erased word makes the
parameter side of `ck-con`'s field check pass, because `tal-ty=?`
(`lib/lowering/tal/check.chiral:68-70`) has the erased word matching everything.
The constructor's declared fields are untouched by E185 and stay concrete. So the
four dispatchers accept with EN-17 still open, and what EN-17 blocks is the
question of whether the fields are honest, not whether the dispatchers are.

### E187

| E187 | **The `sk-defunc` blame channel: `closconv` states why it dropped a family** | **BUILT 2026-09-05.** Steps 1 to 8 at `8f688be`, `ef40238`, `6ce142d`, `926b8f8`, `4ce44ae`, `21e1b28`, `7a0b3fd` and `8d4009d`, promoted at `8d4009d`, with a citation repoint at `0d7ebb5`. **The fork closed as TWO LISTS**: `CState` is `(cstate fams ho pois dsk)` and `keep-fams` still filters on `pois` alone. `st-pois-defunc` constructs `sk-defunc` from `st-add-gsite`'s two refusing arms, and `dsk` rides `CCOut`, `fr-ok` and `back-program`'s seed parameter to the message, so the breaker now answers `... | defunctionalization refused: e188-plus: family arity disagrees with the global's`. **Fixpoint** `C1 == C2` at 1,188,216 B on a blob of 820,959 B, agreeing at the FIRST comparison and well inside the `C4` bound; the byte-identity behind that reading was checked rather than assumed, 90 of 90 roots identical, 0 differing, 9 skipped, and 0 cause clauses anywhere in the self-compile. Gate `tools/test/defunc-blame.sh` reads `11 ok, 0 FAIL`, six rows on one verdict line and five mutants all built and run, with R2, R3 and R4 measuring `bad` before this element. Suite `373 passed, 0 failed`, 90 roots built, 0 failed, gate PASSED. **Two SPEC pins were measured false**, M4's seventh field on a three-record filter and M5's whole line, and **R1 is reddened by no mutant**, a measured GA-22 shortfall whose falsifier is owed to a fixture that lowers. All three are in [[records/enforcement-arc]] EN-23. ⚑ **The symptom string in the minted prose below is wrong, and the SPEC's M-A measured it so**: the breaker's pre-change refusal reads `extern does not lower: reference stays upper: e188-plus`. ⚑ **The `docs/examples/INDEX.md` row is OWED**, unwritten at this flip because that file held the author's in-flight work. ⚑ **RE-SCOPED IN PLACE 2026-09-05 by author call**, on the finding of E187's own pre-run and the EXAMPLE-level audit that confirmed it (`1069c10`). **What E187 was.** Minted 2026-09-04 by E185's SPEC run as *`closconv` states the lowering-level type of every name it invents*, over the three families the pass mints, `$clo<i>`, `$apply<i>` and `$k<i>_<j>`, and retiring E185's `apply-ty` residue. **Why that subject is spent.** The row treated three invented names as three instances of one job, and only one of them is a global. `$apply<i>` is a global, so `peel-def` consults E185's stated map through `sp-get`, and **E185 built that**. `$clo<i>` is minted as `(data-decl dname nil ctors)` (`lib/lowering/upper/closconv-driver.chiral:186`) with NO type parameters, so it carries no content of its own: `apply-ptys` (`lib/lowering/upper/closconv-driver.chiral:131-133`) writes `(nt-data (clo-name i) nil)` at the one position the name is not recoverable, and `term->ntalty`'s `t-tcon` arm (`lib/lowering/compile-front.chiral:68`) derives the identical value everywhere else with no channel. `$k<i>_<j>` is that data's constructors, and **E186 ruled their fields `concrete`**, so a second stated channel would transport a value identical to the one `field-tys->n` already peels. E185's named residue closes by ruling rather than by build: `apply-ty`'s domain CONTENT is read by nothing, because `peel-def` reaches `ty-kept-doms` only in its `(none)` branch and `sp-get` hits, and `ty-erased` returns nil since every `mk-pi` binder is `q=2`; [[decisions/decision-erased-word-level]] forbids the only honest replacement. The type-statement clauses are struck. ⚑ **`E189` stays free and nothing is minted.** Option (ii), retiring E187 and giving the survivor a fresh number, would have spent the LAST free number in Lane A's `E184-E189` band, which is shared with [[arcs/diagnostics-arc]], and spending a scarce contested number is what produced the two-`E173` collision this tree records. Re-scoping cost four row titles and is reversible. **What E187 is now.** `SkReason` gained `sk-defunc` in E188 (`lib/lowering/skip-diag.chiral:15`, accessors `skwhy-name` at `:25-26` and `skwhy-tag` at `:28-29`) and **no caller constructs it**. `st-add-gsite` (`lib/lowering/upper/closconv.chiral:720-726`) holds both facts the blame needs, the global's name `g` and which of two conditions fired, an untyped global or a family/global arity mismatch, and discards both in its own two refusing arms: each calls `st-add-pois` (`lib/lowering/upper/closconv.chiral:684-686`), typed `(-> CState Core CState)`, which appends the family KEY alone to `CState`'s `pois`, a `(List Core)` (`lib/lowering/upper/closconv.chiral:626`). So `keep-fams` (`lib/lowering/upper/closconv-driver.chiral:96-106`) drops the family, the source def is left unrewritten, and `compile-fn` refuses it with `body is not a lambda chain`, the SYMPTOM rather than the cause; [[records/enforcement-arc]] EN-22 measured that string on E188's own control fixture. This element routes the reason to the user. **What it touches**, priced with every arity measured by the audit: `CState` has three fields (`lib/lowering/upper/closconv.chiral:626`) and gains a fourth; `CCOut` has two (`lib/lowering/upper/closconv-driver.chiral:145`) and gains a **third**, which is where E188's own residue note says *fourth* and is wrong; `fr-ok` has four (`lib/lowering/compile-front.chiral:319-320`) and gains a fifth; `back-program` (`lib/lowering/compile-back.chiral:300-304`) gains a seed `SkRec` parameter whose seat `lower-defs` already has as `nil nil`; and one pattern line at `prog/e186-capture-fields.prog:287`, which must land in the same commit as the `CCOut` widening or that probe stops compiling. Six files, all inside the blob, so the full BUILD RULE applies: `build-new → test → promote` with the fixpoint verified and the Step-0 precondition checked first. **The observable** is `tools/test/samples/e188_slot_break.prog`, which already reaches the guard and today answers the symptom. ⚑ **The emitted code must be BYTE-IDENTICAL over `lib/` and `prog/`**: E188 measured a guard-off rebuild identical there, so no family in this tree is poisoned and no blame should appear. **Needs the full pipeline**, because one genuine shape fork is left for the SPEC stage: `pois` and `dsk` as two lists against one list of pairs. `keep-fams` filters on `key-in? pois key`, so merging makes every membership test project a pair, and only two of `st-add-pois`'s three call sites carry a name, so one list of pairs needs a `Maybe Str` or a fourth `SkReason` arm. | `OURS`; ←E185, ←E186, ←E188 |

| E187 | lowering | built | **The `sk-defunc` blame channel: `closconv` states why it dropped a family.** E188 minted `sk-defunc` (`lib/lowering/skip-diag.chiral:15`) and no caller constructs it. `st-add-gsite` (`lib/lowering/upper/closconv.chiral:720-726`) knows the global's name and which of two conditions fired, an untyped global or a family/global arity mismatch, and drops both into `st-add-pois` (`:684-686`), whose `(-> CState Core CState)` has a seat for the family key alone. So a poisoned family reaches the user as `body is not a lambda chain`, the symptom. Priced: `CState` three fields to four, `CCOut` two to three, `fr-ok` four to five, a seed parameter on `back-program` whose seat `lower-defs` already has, and one pattern line in `prog/e186-capture-fields.prog`. Six files inside the blob, full BUILD RULE with the fixpoint, observable on `tools/test/samples/e188_slot_break.prog`. **Pipeline: yes**, on one shape fork the SPEC stage owes: `pois` and `dsk` as two lists against one list of pairs. Minted 2026-09-04; full text in `docs/arcs/enforcement-arc.md`. ⚑ **RE-SCOPED IN PLACE 2026-09-05 by author call**, on the finding of E187's own pre-run and the EXAMPLE-level audit that confirmed it (`1069c10`). **What E187 was.** Minted 2026-09-04 by E185's SPEC run as *`closconv` states the lowering-level type of every name it invents*, over the three families the pass mints, `$clo<i>`, `$apply<i>` and `$k<i>_<j>`, and retiring E185's `apply-ty` residue. **Why that subject is spent.** The row treated three invented names as three instances of one job, and only one of them is a global. `$apply<i>` is a global, so `peel-def` consults E185's stated map through `sp-get`, and **E185 built that**. `$clo<i>` is minted as `(data-decl dname nil ctors)` (`lib/lowering/upper/closconv-driver.chiral:186`) with NO type parameters, so it carries no content of its own: `apply-ptys` (`lib/lowering/upper/closconv-driver.chiral:131-133`) writes `(nt-data (clo-name i) nil)` at the one position the name is not recoverable, and `term->ntalty`'s `t-tcon` arm (`lib/lowering/compile-front.chiral:68`) derives the identical value everywhere else with no channel. `$k<i>_<j>` is that data's constructors, and **E186 ruled their fields `concrete`**, so a second stated channel would transport a value identical to the one `field-tys->n` already peels. E185's named residue closes by ruling rather than by build: `apply-ty`'s domain CONTENT is read by nothing, because `peel-def` reaches `ty-kept-doms` only in its `(none)` branch and `sp-get` hits, and `ty-erased` returns nil since every `mk-pi` binder is `q=2`; [[decisions/decision-erased-word-level]] forbids the only honest replacement. The type-statement clauses are struck. ⚑ **`E189` stays free and nothing is minted.** Option (ii), retiring E187 and giving the survivor a fresh number, would have spent the LAST free number in Lane A's `E184-E189` band, which is shared with [[arcs/diagnostics-arc]], and spending a scarce contested number is what produced the two-`E173` collision this tree records. Re-scoping cost four row titles and is reversible. **BUILT 2026-09-05**, promoted at `8d4009d`. The fork closed as TWO LISTS: `CState` is `(cstate fams ho pois dsk)` and `keep-fams` still filters on `pois` alone. `st-pois-defunc` constructs `sk-defunc` from `st-add-gsite`'s two refusing arms and `dsk` rides `CCOut`, `fr-ok` and `back-program`'s seed to the message. Fixpoint `C1 == C2` at 1,188,216 B, blob 820,959 B, first comparison, with 90 of 90 roots byte-identical and 0 cause clauses in the self-compile. Gate `tools/test/defunc-blame.sh` `11 ok, 0 FAIL`, five mutants built and run. Suite `373 passed, 0 failed`, gate PASSED. Two SPEC pins were measured false and R1 is reddened by no mutant; all three are in [[records/enforcement-arc]] EN-23. ⚑ The symptom string above is wrong, as the SPEC's M-A measured: the pre-change refusal reads `extern does not lower: reference stays upper: e188-plus`. ⚑ The `docs/examples/INDEX.md` row is OWED. | ←E185, ←E186, ←E188 |

#### Why it is separate from E188, which minted `sk-defunc` and left it unreached

⚑ **This subsection is rewritten 2026-09-05 for the re-scoped subject.** It used
to argue E187 apart from E185 on the ground that E187 states the type of the two
invented names E185's channel does not reach. That ground is gone: E185 and E186
between them consumed it, and the element's row records the measurement.

E188 built the guard. `st-add-gsite` refuses a defunctionalization site whose
global is untyped or whose family arity disagrees with the global's, `keep-fams`
drops the family, and `arm-body`'s spine replaced the literal `0`. E188 also
minted `SkReason`'s third arm, `sk-defunc`, and left it with **no caller**,
because reaching the user costs a field on four data types plus a pattern line in
a probe. E188's own row names that as residue. **E188 stops at the refusal and
E187 carries it to the reader.**

The cut is the fixpoint. E188's change moved 8,192 bytes and settled at
generation three; widening `CState`, `CCOut` and `fr-ok` is a second blob move
with its own fixpoint to verify and its own byte-identity claim to make over
`lib/` and `prog/`. Folding the channel into E188 would also have put a shape
fork the codebase does not settle, `pois` and `dsk` as two lists against one list
of pairs, inside the element that repairs a live miscompile.

### E188

| E188 | **`arm-body`'s unreachable arm is reached, and an `$apply` arm returns a literal `0` as a whole function body** | **BUILT 2026-09-04.** Minted 2026-09-04 from [[records/enforcement-arc]] EN-20, and it is the first live wrong-code defect this arc has measured in the shipping compiler. **The defect.** `def-ctx` (`lib/lowering/upper/closconv.chiral:582-596`) returns `(none)` for a defunctionalization site whose `peel-lam-exact` fails, which is any curried projector whose type peels deeper than its body is `lam`s. `arm-body` (`:1051-1058`) has exactly one arm for that case, the `(none)` arm at `:1057` carrying the comment `unreachable: g always has a def-ctx`, and it emits `(c-lit-i 0)` as the arm's whole body. It is reached twice in the compiler's own blob, at `mach-galo` and `mach-gbnw` (`lib/lowering/mach/mach.chiral:134-137`), which `alloc-growing` (`lib/memory/alloc-growing.chiral:18-24`) puts in value position: `$apply5`'s `$k5_8` arm and `$apply6`'s `$k6_3` arm are each two instructions, `const 0` then `ret`. **The demonstration.** EN-20 built a fixture of that shape outside `lib/` and `prog/`, compiled and ran it with today's binary, and got three lines: `direct box-f: 30`, `via $apply: 0`, `via $apply2: -10`. The same global is correct called directly and returns `0` through the dispatcher. **Three candidate fix shapes, and EN-20 picks none.** (a) `arm-body` builds the call spine `(g cap0..capk-1 arg0..argd-1)` from the site, which is correct without reading the body at all. (b) `def-ctx` eta-expands a body shallower than its type before peeling. (c) `collect` poisons the family when `def-ctx` fails, the mechanism `keep-fams` (`lib/lowering/upper/closconv-driver.chiral:96-106`) already runs for an unsaturated higher-order use, which turns wrong code into a named skip. ⚑ **Erasing the codomain would HIDE this defect.** `tal-ty=?`'s first arm makes `tt-word` match everything (`lib/lowering/tal/check.chiral:68-70`), so a `tt-word` return accepts `const 0` and the two red rows go green with the wrong code still emitted. That is the one repair shape ruled out in advance. ⚑ **`ck-prog` does not detect the general case, and the gate is the interesting part of this element.** The `ret` refusal reddens the compiler's two instances only because their family codomain happens to be `(List Asm)`. EN-20's fixture has an `I64` codomain, `const 0` matches the declared return, `ck-prog` accepts, and nothing anywhere reddens. A gate for E188 must therefore catch a body that returns a LITERAL where it should return a COMPUTATION, which is a value-level assertion the existing type-level check demonstrably cannot make. This row states that requirement and does not design the gate. ⚑ **Blast radius in this tree is zero today, and nothing measures that on purpose.** `compile-fn` skips `alloc-growing` and `mach-galo`, so no `$clo5` or `$clo6` con reaches any of the 1,484 TFns and the two dead dispatchers ride into the ELF uncalled. The same two sites appear in `prog/test-runner.prog`, `prog/wield.prog`, `prog/prose-lint.prog` and `prog/paren-audit.prog`. The suite's green line and the byte fixpoint witness none of it. **What it touches:** `arm-body`, `def-ctx` or `collect` depending on the shape chosen, all compiler source inside the blob, so the full BUILD RULE applies: `build-new → test → promote` with the fixpoint verified and the Step-0 precondition checked first. **Needs the full pipeline** (worked example → audit → SPEC → audit → implement), because three candidate shapes is a choice the codebase does not settle.  ⚑ **The ground for shape (a) is CORRECTED 2026-09-04 by the SPEC run** (`docs/elements/specs/E188-unreachable-arm-reached-SPEC.md` §3.0). (a) is **not** saturated by construction. `d` is `(cc-llen (peel-pi-doms key))` of the FAMILY key (`lib/lowering/upper/closconv-driver.chiral:204`, `:207`), and `fv-site` (`lib/lowering/upper/closconv.chiral:852-862`) keys a site by the CALLEE'S PARAMETER SLOT, which `peel-pi-doms` (`:304-309`) stops peeling at a type variable. A census over `lib/` and `prog/` finds **66 such sites and 0 mismatches**, so `d = arity - k` holds today by MEASUREMENT and nothing in the pass enforces it; a fixture built outside `lib/` and `prog/` breaks it and today's binary answers `$apply0: extern does not lower: unbound var`, a NAMED REFUSAL rather than a second wrong value, because `env-get` (`lib/lowering/upper/lower.chiral:198`) indexes `len-1-ix` so a negative index can never alias a live binder. So (a) is correct only underneath a guard, and the SPEC puts the guard at the site builder where the poison channel already runs, which makes `(+ k d)` the arity reading and makes `saturated by construction` a CONSEQUENCE of the guard instead of an assumption. ⚑ **BUILT 2026-09-04**, in nine commits `959d04c` through the record slice. Both candidates landed: **(c)** as `st-add-gsite` at `collect`, one helper called by the three `cs-g` site builders (`lib/lowering/upper/closconv.chiral:830`, `:848`, `:858`), routing a family/global arity mismatch or an untyped global to `st-add-pois`; and **(a)** as the arm, `(cspine (c-global g) (spine-args 0 0 fields (+ k d) k m d))` run through `rw`. `SkReason` gained `sk-defunc` and NO CALLER REACHES IT: the blame channel is unbuilt and named as residue, because surfacing it costs a fourth `CCOut` field that `prog/e186-capture-fields.prog:287` pattern-matches, plus an `FR` field and a `compile-back` edit. Gated by `tools/test/apply-spine.sh` at **11 ok, 0 FAIL**, base `ok ok ok ok ok ok apply=30`, over `tools/test/samples/e188_apply_spine.prog`, `tools/test/samples/e188_slot_break.prog` and `prog/e188-apply-spine.prog`. All five mutants BUILT AND RUN: M1 `ok bad ok ok ok bad apply=0`, M2 `absent absent absent bad bad bad apply=absent`, M3 `ok ok ok ok bad ok apply=30`, M4 `ok bad ok ok ok bad apply=40`, M5 `ok ok bad ok ok ok apply=30`; two pins differ from the SPEC's table and both corrections are measurements ([[records/enforcement-arc]] EN-22). Fixpoint at **generation THREE, not two**: 1,192,312 → 1,192,312 → 1,184,120 → 1,184,120 bytes, sha256 `cadc5bb9`. The whole 8,192-byte move is step 4's arm, and a guard-off rebuild emits BYTE-IDENTICAL output over the compiler's own blob, so no family in `lib/` or `prog/` is newly poisoned. Suite `373 passed, 0 failed, 90 roots built, 0 failed, gate PASSED`, the root census up one for the probe. ⚑ **The SPEC's §1 claim that EN-20's own fixture prints `30` on both lines is REFUTED.** A body genuinely shallower than its type does not lower either (`rewrite-one`, `closconv-driver.chiral:251-253`), so the spine there CALLS an unlowerable def and the compile is refused by name -- §3.3's argument made literal, and better than a silent `0`, but a refusal and not a value. The value row rides on the ANNOTATION shape instead, where `strip-lams` skips an ann and `peel-lam-exact` does not. [[records/enforcement-arc]] EN-20 is `FIXED`; EN-22 carries the run. | `OURS`; ←E185, ←E16 |

| E188 | lowering | built | **`arm-body`'s unreachable arm is reached, and an `$apply` arm returns a literal `0` as a whole function body.** Minted 2026-09-04 from [[records/enforcement-arc]] EN-20, the arc's first measured wrong-code defect in the shipping compiler. `def-ctx` (`lib/lowering/upper/closconv.chiral:582-596`) refuses a curried projector whose type peels deeper than its body, and `arm-body` (`:1051-1058`) answers that with `(c-lit-i 0)` under a comment reading `unreachable: g always has a def-ctx`. Reached twice in the compiler's own blob, `mach-galo` and `mach-gbnw`. EN-20's fixture on today's binary: `direct box-f: 30` against `via $apply: 0`. Three candidate shapes and none picked: build the call spine from the site, eta-expand a shallow body, or poison the family through `keep-fams`. Erasing the codomain would HIDE it, because `tal-ty=?`'s `tt-word` arm matches everything, and `ck-prog` misses the general case whenever the family codomain is ground, so the gate must assert the VALUE. Compiler source, full BUILD RULE. **Pipeline: yes.** Minted 2026-09-04; full text in `docs/arcs/enforcement-arc.md`. ⚑ **BUILT 2026-09-04**, in nine commits `959d04c` through the record slice. Both candidates landed: **(c)** as `st-add-gsite` at `collect`, one helper called by the three `cs-g` site builders (`lib/lowering/upper/closconv.chiral:830`, `:848`, `:858`), routing a family/global arity mismatch or an untyped global to `st-add-pois`; and **(a)** as the arm, `(cspine (c-global g) (spine-args 0 0 fields (+ k d) k m d))` run through `rw`. `SkReason` gained `sk-defunc` and NO CALLER REACHES IT: the blame channel is unbuilt and named as residue, because surfacing it costs a fourth `CCOut` field that `prog/e186-capture-fields.prog:287` pattern-matches, plus an `FR` field and a `compile-back` edit. Gated by `tools/test/apply-spine.sh` at **11 ok, 0 FAIL**, base `ok ok ok ok ok ok apply=30`, over `tools/test/samples/e188_apply_spine.prog`, `tools/test/samples/e188_slot_break.prog` and `prog/e188-apply-spine.prog`. All five mutants BUILT AND RUN: M1 `ok bad ok ok ok bad apply=0`, M2 `absent absent absent bad bad bad apply=absent`, M3 `ok ok ok ok bad ok apply=30`, M4 `ok bad ok ok ok bad apply=40`, M5 `ok ok bad ok ok ok apply=30`; two pins differ from the SPEC's table and both corrections are measurements ([[records/enforcement-arc]] EN-22). Fixpoint at **generation THREE, not two**: 1,192,312 → 1,192,312 → 1,184,120 → 1,184,120 bytes, sha256 `cadc5bb9`. The whole 8,192-byte move is step 4's arm, and a guard-off rebuild emits BYTE-IDENTICAL output over the compiler's own blob, so no family in `lib/` or `prog/` is newly poisoned. Suite `373 passed, 0 failed, 90 roots built, 0 failed, gate PASSED`, the root census up one for the probe. ⚑ **The SPEC's §1 claim that EN-20's own fixture prints `30` on both lines is REFUTED.** A body genuinely shallower than its type does not lower either (`rewrite-one`, `closconv-driver.chiral:251-253`), so the spine there CALLS an unlowerable def and the compile is refused by name -- §3.3's argument made literal, and better than a silent `0`, but a refusal and not a value. The value row rides on the ANNOTATION shape instead, where `strip-lams` skips an ann and `peel-lam-exact` does not. [[records/enforcement-arc]] EN-20 is `FIXED`; EN-22 carries the run. | ←E185, ←E16 |

#### Why it is separate from E185, E186 and E187 as those were minted

E185 and E186 state a TYPE, and so did E187 until its 2026-09-05 re-scope.
E188 is a wrong VALUE. `apply-ty`'s domains, the
`$k<i>_<j>` fields and the invented names all carry an annotation the emitted
code contradicts, and repairing the annotation moves no byte, which
`docs/elements/specs/E185-type-preserving-upper-SPEC.md` R6 pins as a control.
`arm-body`'s `(none)` arm emits a different instruction stream from the one the
site calls for, so no statement of a type repairs it. [[records/enforcement-arc]]
EN-19 reached the same conclusion from the other side: `cod-key-eq` was suspected
of merging two families and was cleared, and the residue was the code.

#### The gate this element owes, and why the existing one is not it

`ck-prog`'s `ret` check refuses `$apply5`'s and `$apply6`'s arms today. That is
luck. The refusal fires because those two families return `(List Asm)`, so
`const 0 : i64` disagrees with the declared return. EN-20's fixture has an `I64`
codomain, `const 0` agrees with the declared return, `ck-prog` accepts, and the
wrong code ships silently. A gate for E188 must assert the VALUE the dispatcher
produces on a fixture of the shallow-body shape, because the type-level check is
absent for the whole class of families whose codomain is ground. The requirement
is stated here and the gate is designed in the pipeline.

#### What it does not touch

The blast radius in this tree is zero today. `compile-fn` skips `alloc-growing`
and `mach-galo`, so the two bad dispatchers are dead code inside every blob that
carries them, and the byte fixpoint is undisturbed by both the defect and its
repair. Requirement 2 is unaffected: E185 is what stands between `ck-prog` and
the shipping path, and E188 is a defect `ck-prog` on the shipping path would
still miss.

## The typed-assembly floor: built, and adopted at one point only

[[goals/enforcement]] states the gap in its own State list: the typed-assembly
floor is built and unadopted, and neither the floor checker nor the optimizer's
re-check runs in the shipping compile. **Half of it expired 2026-09-05 and came
back on 2026-09-08.** The optimizer's re-check ran on every compile from
`5b7478f` to `b613a8f`, EN-24; the author's PRB-70 ruling cut it, so neither
half runs today and the goal's sentence is true again as written. The floor
checker `ck-prog` has never had a call site, which is requirement 2. These four
elements are that sentence. Every count below was measured 2026-09-02 by
grepping `(import "<key>")` over `lib/` and `prog/` and by walking the transitive
import closure of `prog/compiler.prog`, which is 50 modules.

### E16

| E16 | **Lowering: pure→tal, register/slot alloc, non-tail case outlining, preserve-check** | Three of the four deliverables are built and the fourth never runs. `lib/lowering/upper/lower.chiral` (407 L) is inside the compiler's closure and `lib/lowering/compile-back.chiral` imports it for `compile-fn`, which makes E16 the one element of these four on the live path. The preserve-check has no call site: `ck-prog` lives in `lib/lowering/tal/check.chiral` and is called nowhere in `lib/` or `prog/`; `lower.chiral` imports `prelude/prelude` and `lowering/tal/ssa` and nothing further; `compile-back.chiral` imports `lowering/tal/check` at no line. The two comments that name the check (`lib/lowering/upper/lower.chiral:20`, `:115`) say an emitted `TFn` would reach `ck-prog` with no conversion. That is a fact about the IR and is no evidence of a call. The check stays in E16's scope as its remaining work. | `OURS`; SSA/reg-alloc (Cooper–Torczon) (`PAPER`) |

| E16 | lower | built | **Lowering: pure→tal, reg/slot alloc, preserve-check.** Three of four deliverables. The lowering runs on every compile; the preserve-check in the element's own title runs on nothing, because `ck-prog` has no caller and `compile-back.chiral` never imports the module that defines it. Building it is the enforcement content of this row, and E70 carries the effect-side twin. | ←E18, →E70 |

### E17

| E17 | **Optimizer: const-fold, DCE, specialize/partial-eval/pregen** | **Wired 2026-09-05, and the re-check was cut 2026-09-08.** `lib/lowering/compile-back.chiral:16` imports `lowering/upper/optimize`, and `lower-defs` const-folds every emitted TFn. From `5b7478f` to `b613a8f` it adopted the residual only through `chk-ok`, which `re-check` could not form without ck-fn judging it, at **1,582 TFns per self-compile, 1,550 `chk-ok`, 32 `chk-err`**, un-folded baseline 1,550. PRB-70's ruling took `lowering/tal/check` back out of the compiler closure, so the fold's residual is adopted unjudged and the census runs from `prog/optimizer-census.prog` instead, at 1,548/1,517/31. The 254 lines are on the live path. ⚑ **`dead` IS EXCLUDED BY MEASUREMENT.** Wired whole, `optimize` reaches a fixpoint and the compiler miscompiles itself, `293 passed, 98 failed` with `91 roots built, 0 failed`; `fold` alone grades `tools/test/row.sh` at `42 passed, 0 failed` and `dead` alone at `33 passed, 9 failed`. `re-check` accepts the dead residual. [[records/enforcement-arc]] EN-24 | partial evaluation (Jones–Gomard–Sestoft) (`PAPER`) |

| E17 | optimize | built | **Optimizer: const-fold, DCE, specialize/pregen.** 254 L, **imported by `compile-back.chiral:16` since 2026-09-05**, inside the compiler blob. `fold` runs on every compile. The re-check that guarded it ran from 2026-09-05 to 2026-09-08 and was cut by PRB-70's ruling, so the module no longer carries `lowering/tal/check` in with it. ⚑ The ledger's state cell files E17 `built`, and built here now means reached as well as present. What is left is the DCE pass, which miscompiles and which `re-check` accepted anyway, EN-24, and requirement 4's second branch, which is unwritten | ←E18 |

### E18

| E18 | **TAL checker + reference tal interpreter** | Split three ways, one part reached. `lib/lowering/tal/ir.chiral` (49 L) is built and inside the compiler's closure, with six importers: `lowering/mach/emit-core`, `lowering/tal/bytes`, `lowering/tal/reify`, `lowering/tal/sys-check`, `lowering/tal/sys-linkage`, `lowering/tal/sys`. The checker `lib/lowering/tal/check.chiral` (246 L) had two importers under `lib/`, `lowering/upper/optimize` and `lowering/upper/eff-lower`; PRB-70's ruling repointed both at `lowering/tal/ssa` on 2026-09-08, so it has **zero importers under `lib/`** and one under `prog/`, the census probe `prog/optimizer-census.prog`. The reference interpreter `lib/lowering/tal/eval.chiral` (187 L) has none. Everything except the IR is outside the compiler's closure. ⚑ The catalog's earlier wording said both importers of `check` were themselves unimported, and that is stale: `eff-lower` has an importer now, and the conclusion survives because that importer is itself dead. | Typed Assembly (Morrisett et al.) (`PAPER`) |

| E18 | tal | built | **TAL checker + reference tal interpreter.** The IR is reached (49 L, six importers, in the blob); the checker (246 L) and the reference interpreter (187 L) are outside the blob and run on nothing. Adopting the checker is what closes the goal's floor-is-unadopted bullet, and it is the same call site E16 owes. | →E16, ←E70 |

### E70

| E70 | **Effectful lowering: the effect row's tal shadow plus a preserve-check over the effect claim** | Design. Unbuilt, and gated on `decision-effect-facets` (edge 16). This is the second preserve-check in the arc and the harder one: E16's check is over types the lowering already carries, while this one is over the effect claim, which `lib/lowering/upper/eff-lower.chiral` (183 L) models and no module inside the compiler's closure reads. Making `=>` arrows lowerable is the precondition for self-hosting going native, because the compiler is itself effectful. | `OURS` (`lib/lowering/upper/lower.chiral`, `lib/lowering/upper/eff-lower.chiral`) plus the effect-facets decision |

| E70 | lower-reach | design | **Effectful lowering: effect-row tal shadow + preserve-check over the effect claim.** Gated on `decision-effect-facets` (edge 16). The effect-side twin of E16's unrun check. | ←E16, ←E12 |

## Numbering

E184 was the **first element minted for this arc** and **E185** is the second,
minted 2026-09-04. **E186 and E187** are the third and fourth, minted 2026-09-04
by E185's SPEC run, which is the stage that mints. **E188** is the fifth, minted
2026-09-04 from [[records/enforcement-arc]] EN-20. The highest previously minted
element was **E183**. Lane A mints in **E184–E189**, Lane B in **E190–E195**
(`docs/decisions/decision-lane-split.md`). **The next free number is `E189`**, the
last one in Lane A's band, and the band is shared with [[arcs/diagnostics-arc]].
⚑ **`E189` survived E187's 2026-09-05 re-scope and is still free.** E187's
pre-run measured the element as minted spent and the author took option (i), a
re-scope in place, precisely so the last contested number in the band stayed
unspent. Spending one is what produced the two-`E173` collision this tree
records.
A new element's row lands in `docs/examples/INDEX.md` **and here** in the same
change: those are the only two tracked places, and therefore the only collision
detectors that exist.

## Roster, rows added 2026-11-07

| row | what | group | kind | origin | req | state | element |
|---|---|---|---|---|---|---|---|
| `enforcement/N72` | the per-target timing model: each counted unit of `N30`'s cost grade (`E38`) mapped to time on one processor, kept in the target's `.profile` and calibrated by measuring known programs, ruled by the author 2026-10-03, option (a), inside CI17 (`.planning/DISPATCH-QUEUE.md:621`). Seconds never enter a type. Owed by `docs/arcs/parts/enforcement-N30.md` | effect | tool | new | 1 | specced | `E285` |

## Roster, rows added 2026-11-08

Opened from the author's ruling at `records/author-calls.md:758`, option (c): no def is unbounded; each carries one of four bound forms. Appended here so no cited line above moves.

| row | what | group | kind | origin | req | state | element |
|---|---|---|---|---|---|---|---|
| `enforcement/N73` | the per-step bound for a loop that runs forever: a def typed as a process that never returns proves a cost bound from each wait point (an input read, an event taken) to the next, and that each pass reaches its next wait point (productivity), so its grade reads "forever, each step at most B" in place of top. Precedent to pin: guarded corecursion and productivity checking (Agda, Coq), sized coinductive types, per-tick worst-case time in real-time systems. Consumers: scriba's command loop, shilpa's agent loop, any server. Builds on `N30`'s cost seat (`E38`) | grade | law | new | 1 | open | |
| `enforcement/N74` | cost over fuel for code whose cost is undecidable: an evaluator of arbitrary code takes a fuel count and returns an error value when it runs out, so its own grade is bounded in the fuel (about k times the fuel) and the watchdog is a typed result. The kernel already reserves the verdict (`v-fuel`, `lib/typing/kernel-core.chiral:18-43`); `interp` answering with fuel is noted at `:930` above (`lowering-and-emit/LE19`). Code run on fuel runs with an empty effect row; once it passes the checker with its own bound it runs at that bound and needs no fuel. An unbounded mark exists only if this and `N75` are judged strong enough, which the ruling expects of them as primitives | grade | law | new | 1 | open | |
| `enforcement/N75` | the gate battery for an unknown program: a program whose source is not trusted is run, under `N74`'s fuel and an empty or named effect row, against gates that answer everything one would want to know about a program one did not write: the effects and system calls it attempts, its peak memory and steps against fuel, whether it halts under fuel, determinism across runs, what its outputs reveal of its inputs (flow), whether its outputs parse at their declared types, and what it does at the edges of its input. Each answer is a recorded verdict, and a program that passes enough of them to be checked statically leaves the battery for its proven bound. Position sweep owed: an untrusted program is an exposed position (`docs/banks/attack-position.md`) | gate | law | new | 1 | open | |

`enforcement/N74` and `N75` are built in [[arcs/unknown-program-arc]]: `N74` by `unknown-program/UP1`, `UP2`, `UP13` and `UP22`; `N75` by `UP3` to `UP12`, `UP14` to `UP20` and `UP23`.

## Roster, rows added 2026-11-18

Two rows, from the author's direction of 2026-11-17 on traps (`records/author-calls.md:762`): a safety check is planned as a primitive, easy to produce, proved in one place, with safe handling of its failure. The guard set is six rows across four arcs: `enforcement/N76`, `N77`, `lowering-and-emit/LE49`, `diagnostics/L9`, `errors-as-values/EV20`, `EV21`.

| row | what | group | kind | origin | req | state | element |
|---|---|---|---|---|---|---|---|
| `enforcement/N76` | the guard primitive: one form that every run-time safety check is written in, a decidable predicate, the alarm a failure raises, and the guarded body, which the kernel types with the predicate as a refinement hypothesis so the guarded operation's precondition holds by construction there. Soundness is stated and proved once over the form: a guarded operation is reached only where its predicate held, and no handler resumes into it with the predicate false. Every use inherits the proof. Where refinement entailment (`operand-ok?`, `lib/typing/kernel.chiral:1390-1394`, `N22`) or the cost grade (`N30`) proves the predicate, the guard is discharged at compile time and emits nothing, the two properties of the bounds ruling (`records/author-calls.md:96`). Narrowing by a guard is `E312`'s, `checker-core`. Today each check is written by hand at its site: the bounds trap `E176` designs (`docs/arcs/parts/diagnostics-L5.md:756-764`), the arena alarm past `heapend` (`lib/lowering/x64/mach.chiral:464`, `:488-498`), `nb-arena-commit`'s honest fail (`lib/lowering/tal/sys.chiral:119-128`) and `memory-discipline/M13`'s capacity check (`records/author-calls.md:762`), its first consumer | judgment | law | new | 1 | designed | `unminted` |
| `enforcement/N77` | every run-time safety check goes through `N76`: a census of the hand-written checks in emitted code and the prelude, each moved onto the guard or listed in a residue with its reason and owning row under `docs/decisions/decision-census-gates.md`, and a gate whose mutant deletes one guard's check and reddens. **Blocking condition**: `N76` built | gate | law | new | 6 | specced | `E365` |
| `enforcement/N78` | a lambda literal lowers wherever it type-checks: bare in a constructor argument (PRB-49, re-run 2026-11-18: `extern does not lower: lambda stays upper`), bare in a constructor field with no ascription (PRB-137), and nested inside a stored lambda (PRB-138), the nesting the `await` elaboration of `.planning/ASYNC-PLAN.md` L8 would produce. Beside `N64` to `N66`, the closure dispatch rows. Owns PRB-49, PRB-137 and PRB-138; opened 2026-11-18 by the minor-hole triage | attribution | law | new | 7 | open | `unminted` |
| `enforcement/N79` | Phase 7's `KNOWN_FAIL` list agrees with its comment, and each excluded root's reason is re-checked by a run. The comment in `tools/test/run-tests.sh` names five excluded roots and `KNOWN_FAIL` holds three, `t5_vt_parser` and `t6_apc_roundtrip` missing (PRB-92); `_recurse-ceiling`'s stated reason is stale, since `prog/demo/_recurse-ceiling.prog:15` is refused at load on its arrow and the recursion is never reached (PRB-91). Beside `N37`, the registration witness. Owns PRB-91 and PRB-92; opened 2026-11-18 by the minor-hole triage | tooling | tool | new | 6 | specced | `E374` |
| `enforcement/N80` | a captured child stream accumulates in linear time and space: the capture loop writes into `memory-discipline/M8`'s buffer in place of one `bcat` per read. Today `nb-rb-stream` (`lib/lowering/tal/sys.chiral:1756-1781`, the `bcat` at `:1780`) `bcat`s the accumulator on every read of up to 4,096 bytes, for stdout and stderr from `nb-rb-loop` (`:1848`, `:1850`), and the arena never frees, so a 3.1 MB capture copies about n²/8 KB, near 1.2 GB, which matches the measured 1,224,348 KB, and the fourth child fails to fork; `nb-drain` (`:1550-1558`) holds the same form and has had no caller since `bdf3a44e`. Beside `N52`, the bounded run. Owns PRB-118; opened 2026-11-18 by the minor-hole triage | tooling | primitive | new | 5, 6 | specced | `E373` |
| `enforcement/N81` | the scaffolder re-specs a re-minted element: `tools/pack/pack.py --spec --start` bundles the design, retires the DEAD SPEC and its INDEX row, and flips from the live state. Today it cannot re-spec an element whose old example still exists, so the stage's writes are done by hand. Beside `N48` and `N49`. Owns PRB-128; opened 2026-11-18 by the minor-hole triage. Second fault, 2026-11-19, not pack's: N82's design run read `E365`'s SPEC bundle in place of its own because three concurrent stages redirected into one shared scratch file and `E365 --spec` overwrote it; `pack.py enforcement/N82 --start` printed the right bundle (re-run at `3caa8d08^`). The fix is a per-stage scratch folder in the dispatch protocol, clerical and outside this row (N81's design, §5 question 8) | tooling | tool | new | 6 | minted | `E376` |
| `enforcement/N82` | a synthesized case with no matching arm traps with a stated exit. Source cases are exhaustive by the kernel's check, so only a synthesized case can lack an arm; under `E256`'s mutant M10, which drops a dispatcher arm, R8, R9, R12, R13 and R23 each run on to another value and R28's refused fixture runs to 11. Reachable today only through a compiler fault, and the fall-through is that fault's silent face. Beside `N63` (`E256`). Owns PRB-129; opened 2026-11-18 by the minor-hole triage | attribution | law | new | 7 | specced | `E371` |
| `enforcement/N83` | a judge's deadline reads red only for its subject: under a sibling suite a fixture compile of about 4 s alone takes over 300 s and the judges read it red. The memory-cgroup refault is measured first (`memory.events`, `workingset_refault_file`), then the admission bounded; until then the wrapper admits one suite at a time. Beside `N68`. Owns PRB-199; opened 2026-11-18 by the minor-hole triage | tooling | law | new | 5, 6 | open | `unminted` |

## Roster, rows added 2026-11-18, second

One row, from the DESIGN audit of `emitted-speed/X12`, FLAG 2: the re-check `records/author-calls.md:760` requires after every pass had no row.

| row | what | group | kind | origin | req | state | element |
|---|---|---|---|---|---|---|---|
| `enforcement/N84` | `T0` for grades, requirement 7's typed rung carried to quantities: the typed pool carries the grades `emitted-speed/X12` delivers to `NDef` (`TFn` parameter grades, the per-TFn global map, `TalSig` argument grades, `DCtor` field grades, the linear data set), lowering and outlining write them, and a checker beside `ck-fn` re-derives them over every TFn at pool build and over every TFn a pass rewrote, on every compile, refusing on failure. Its standing falsifier is the doubling mutant of `docs/arcs/parts/emitted-speed-X12.md` P3, which pushes 38 of 51 quantity-1 parameters to many. It sits beside `N8` (`E18`) for its call site, `N14` and `N15` for the type half and `N23` for the value half. **Blocking condition**: `X12` minted, and `lowering-and-emit/LE50` built, since the self-compile fails the re-check while PRB-215 stands ⚑ **2026-11-18, from X12's revisit (ES-17): the carrier list also owes the let-binder register table; the grade is the kernel's usage alone (`docs/decisions/decision-global-grade-quantity.md`), and the `qfits` comparison against the lower level's re-derivation is this row's.** | judgment | law | new | 7 | open | `unminted` |
| `enforcement/N85` | a mutant of `linear-binder-bad`'s body (the kernel's linear-binder rule) is named and run in Phase 6, so the rule's gate row can fail: found by `checker-core/CK63`'s design, which removes the uncalled restatements in `typing/effects` and leans on the kernel's twin being falsified (Phase 36 M1 and M2 cover the seat and the row; nothing covers this body). Requirement 6. **Blocking condition**: none | gate | law | new | 6 | minted | `E370` |
| `enforcement/N86` | the reference evaluator models a crossing, so a rewrite of an effectful TFn is checked and not read vacuous. `opt-tfns` runs before `filter-erasable` (`lib/lowering/compile-back.chiral:275`, `:182-189`) and a crossing erases to a call into its entry (`lib/lowering/tal/erase.chiral:343`), so effectful TFns are rewritten and shipped; `lib/lowering/tal/eval.chiral` has no crossing model, so `N23`'s per-rewrite gate reads each such rewrite `vacuous` (records/enforcement-arc.md EN-87, PRB-231). **Wanted**: a crossing model in the evaluator, a trace of crossings compared as part of the value, beside `N35`'s comparison arms, or each effectful rewrite named in `N23`'s residue with this row as owner. The same row owns the eleven region-buffer allocators (`buf-`, `hbuf-`, `bbuf-` new, grow, snapshot, from-arr; `lib/lowering/tal/erase.chiral:194-199`), which sit outside `E218`'s census and which the evaluator models none of (the `N23` audit, 2026-11-18). | gate | law | new | 6 | specced | `E352`, `E353` |
| `enforcement/N87` | process rights as graded capabilities: observing a process (ptrace, `/proc/<pid>/mem`, perf), signalling it, and spawning it are capabilities in the capability and user model (`records/author-calls.md:735`, `:614`; `.planning/CAPABILITY-USER-MODEL.md`), each carried with a grade on the semiring (`N56`): grade 0 the right erased (sealed, proved before the program runs), 1 one named holder once, ω open. A spawn's type states which rights the parent keeps over the child. On rung 1 the Linux realization is `lowering-and-emit/LE58`'s seal with `records/author-calls.md:790` (f) and (g) as the floor; the native kernel enforces it in phase 2. From the author, 2026-11-19, verbatim: *"Oh shit wait we need capability and user model in phase 1"*, after the session read the seal as a Linux workaround for this capability. **Blocking condition**: `N56` (the grade signature), `N57` | effect | law | new | 1 | open | `unminted` |
| `enforcement/N88` | the capability and user model engines, and their agreement with the judgment core (`docs/decisions/decision-capability-model.md` items 3 and 4): the user model holding grants (`records/author-calls.md:735`'s manifest view, `:614`'s typed verifier), the mint registry where each component registers the capability kinds it owns, and the witness recorder for what was exercised (the semiring discussion's grades with witnesses). Because these engines read grants, mints and witnesses and never the types, they are blind where the core sees and see where the core is blind, so their answers are required to agree with the core's, and the disagreement classes are named and gated: a reach never granted (refused), a grant never used (over-grant), a witness on a grade-0 right (checker defect or code below the judgment), an exercised capability never minted (forgery or leak). **Scope, the author 2026-11-19:** this is not the independent-judgment quorum, a second proof core in a different formulation (`independent-judgment/J2` to `J4`), which stays postponed. Beside `decision-split-checker` and `records/author-calls.md:117`'s agreement pattern. **Blocking condition**: `N56`, `N57` ⚑ **2026-11-19, EN-96 (the decision's revisit against FD-221), registered from 5ac3cc62 for the enforcement lane:** (i) independence is measured, not assumed (Knight and Leveson 1986): a mutant set each half must catch, coincident failures counted; (ii) a shared-input class: the mints are item 2's types and the grants item 3's grades, which the core reads too, so a wrong grant or mint passes both halves and comparison cannot find it; (iii) authority one holder exercises for another trips no class, since a witness records use, kind, principal and holder (`.planning/CAPABILITY-USER-MODEL.md:185`, `:272-282`) and the core misses it too (FD-71). The design chooses among: the witness also records on whose request the holder acted (the revisit's recommendation, kept in the model's half), the core analyses holder behaviour (Miller), or a named limit ⚑ **2026-11-19, FD-222, registered from 5ac3cc62:** the independence measurement is the dependency factor D = Pab/(Pa·Pb) per fault pair with confidence bands, over two mutant sets (defects in programs the gate must refuse; defects seeded in each judgment, singly and in pairs), every defect later found in either half replayed against the other; grant and mint mutants are their own stratum; D is measured per disagreement class as well as on the final verdict (masking, Bishop); no multiplied reduction is claimed (measured gains for diverse versions run about 2x to 60x) | effect | law | new | 1 | open | `unminted` |
| `enforcement/N89` | the revocable capability: a capability minted revocable carries a revoker its minter holds, the holder's uses go through a forwarder the revoker can cut (the caretaker pattern), linear so the revocable copy cannot be duplicated past the cut; revoking reaches every facet narrowed from it. Joins the existing revocation plans: user revocation (`key-custody/KC91`, `records/author-calls.md:636`, `docs/decisions/decision-ceremony.md:260`), the broker's dynamic revoke (`docs/decisions/decision-brokers.md`), a wire grant revoked by the endpoint (`shrednet/SN26`), and the audit trail (`key-custody/KC74`). From `docs/decisions/decision-capability-model.md` item 2; the author on 2026-11-19: revocation "def needs rounding". **Blocking condition**: `N57`, `N54` ⚑ **2026-11-19, EN-96, registered from 5ac3cc62 for the enforcement lane:** the forwarder is a membrane: any capability a crossing returns through it is wrapped under the same revoker (`sock-accept` hands back a new `Sock`, `lib/ports/sock.port:33-34`, `:70`, so a forwarder over the target alone leaves accepted connections live after a revoke); no holder reaches past it once `N54` keeps the forwarder's constructors private to the minter's module, so the forwarder graph is the derivation record; only revocable capabilities pay the per-use call (Redell, FD-221) ⚑ **2026-11-19, consumer registered from 5ac3cc62:** `E359` step 8 wraps every capability or token output at the run cell's port under the admission's revoker, the membrane this row owes | effect | primitive | new | 1 | open | `unminted` |
| `enforcement/N90` | a refusal sum the declared list omits is found mechanically: `E210`'s census sees only the sums a profile or an entry names, so a new refusal sum added without a profile is silently outside it. **Wanted**: a discovery pass over the tree's data declarations that flags every sum used as a refusal (constructed on a failing path, matched by a refusal printer) and not listed, as a census entry with no owner. Beside `N12`. | gate | law | new | 1 | specced | `E361` |
| `enforcement/N91` | a module names its importers, and a module outside that list that imports it is refused at load. Three crypto designs need it and no row held it: `crypto-primitives/K19`'s core beneath the duplex entries (`docs/arcs/parts/crypto-primitives-K19.md:248`), `K72`'s inverses, and `K4`'s root state (`docs/arcs/parts/crypto-primitives-K4.md` §7, question 17: the sponge's gate reaches the unlabelled root, which KATSHAKE256 needs and `start` never yields, only through a root module whose importers are the sponge module and the gate's fixture roots). `N53` scopes what a module sees and `N54` keeps its constructors; neither stops a third module importing the root module itself. **Consumers**: `E206`, `E244`, `E249`, and `E246` (the one-time key's kernel reaches named importers only, `docs/arcs/parts/crypto-primitives-K55.md` §8), and `E253` (ChaCha20's block at counter 0 sits in a core module whose importers are `crypto/chacha`, `crypto/otk` and two gate identities, `docs/arcs/parts/crypto-primitives-K57.md` §8; an import must not carry the core's names onward). **Waits on** `N53` (`E331`) and `N54`. ⚑ *From the `E206` SPEC audit, 2026-11-22: a root has no module key and every root loads as `<root>` (`E331` SPEC `:60`, `lib/evidence/blob-owner.chiral:52`), so a list that admits "fixture roots" admits every product root. The list names a module identity and never `<root>`; how a gate's fixture gets one is this row's design. From the `E244` SPEC re-audit, the same day: a fixture MODULE named in the list is a door, since any module importing the fixture reaches the core through the fixture's exported defs, and a list on the fixture itself would admit every `<root>`. The design gives one of two forms: (a) roots get an identity, or (b) a samples key is refused outside a gate. `E206`'s core has the same door. From the `E206` SPEC re-audit: neither form can be built as stated, since the loader never sees a search path (`bin/chirality-resolve.sh:5-8`) and a root's identity has the same gap; the design owes whatever tells a gate run from a product run.* Opened 2026-11-22 from `K4`'s DESIGN re-audit by the crypto track; the design and its dispatch are this lane's. **Consumer registered 2026-11-22:** `E414` (the nonce cell): its epoch open takes 16 drawn bytes as an argument, so only the one caller that draws may import it (`docs/arcs/parts/crypto-primitives-K30.md` §8) | effect | law | new | 1 | open | `unminted` |
| `enforcement/N92` | one reader of a module's imports: the resolver lists imports with a grep (`chirality_imports`, `bin/chirality-resolve.sh:108`) and the loader reads them with the parser, and they disagree on an `(import …)` split over two lines and on `E331`'s `carry` form (`records/lenses/problems.md` PRB-236, probe Q4 of the `E215` SPEC audit). A module the resolver does not list as imported is still loaded by a root that names it, so a gate reading the resolver's edges misses it. **Wanted**: the resolver's edges come from the same reader the loader uses, or the loader refuses an import the resolver did not list. **Consumers**: every gate that reads import edges; `E215` law 2, `E331`. Opened 2026-11-22 by the crypto track; the design and its dispatch are this lane's | effect | law | new | 1 | open | `unminted` |
| `enforcement/N93` | a refinement atom that one index divides another: `display-calculus/R10`'s exact rescale from `d1` to `d2` holds only when `d1` divides `d2`, and the five `SymOp`s (`lib/typing/refine.chiral:10`) have no spelling for it, so the exactness lives in the routine (`records/findings.md` FD-252). Opened 2026-11-22 | safety | primitive | new | 1 | open | `unminted` |
