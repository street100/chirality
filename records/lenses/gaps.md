# gaps

One row per entry. The schema, the states and the two axes are in `README.md`.

### GAP-01 bridge-arc requirement 3 has no roster row

- state:    open
- author:   unreviewed
- note:     none
- level:    arc
- about:    bridge/req3
- claim:    docs/arcs/bridge-arc.md REQUIREMENTS 3: "Each has a mutant that is actually run. A check aimed at a guess passes by looking at nothing."
- measured: converting the arc's roster to the 8-column schema on 2026-09-05 showed requirement 3 served by none of C1 to C5. Folding the mutant into C1 and C2 would make the requirement unobservable on its own, so whether it takes its own row is an author call.
- evidence: docs/arcs/bridge-arc.md
- checked:  2026-09-05
- owner:    none
- from:     none

### GAP-02 enforcement-arc requirement 5 has no roster row

- state:    closed
- author:   ruled 2026-09-06
- note:     "native tests and harnesses". The gate tier becomes chirality, not only the Python tools.
- level:    arc
- about:    enforcement/req5
- claim:    docs/arcs/enforcement-arc.md REQUIREMENTS 5: "Chirality's own tooling is chirality's."
- measured: RULED 2026-09-06 and measured the same day: **10,719 lines of shell in `tools/test/` against 1,775 native `.prog` lines.** The ruling widens this beyond zero-python, which covers the nine `.py` tools and not the shell gate tier. `prog/prose-lint.prog` and `prog/test-runner.prog` are the worked precedents: the checks moved into chirality and the shell kept only the front end. converting the arc to the 8-column roster on 2026-09-05 showed requirement 5 served by none of N1 to N9. Every row is a compiler-side element and the requirement is about the gate tier, so it needs rows this arc has not written.
- evidence: tools/test/ (10,719 lines), prog/prose-lint.prog, prog/test-runner.prog, docs/goals/enforcement.md requirement 5, docs/arcs/zero-python-arc.md
- checked:  2026-09-06
- owner:    enforcement/N10
- from:     none

### GAP-03 enforcement-arc requirement 6 has no roster row

- state:    closed
- author:   ruled 2026-09-06
- note:     "native tests and harnesses". Carried with GAP-02: a native harness is what makes a mutant checkable mechanically.
- level:    arc
- about:    enforcement/req6
- claim:    docs/arcs/enforcement-arc.md REQUIREMENTS 6: "Every gate row names a mutant that is actually run."
- measured: converting the arc to the 8-column roster on 2026-09-05 showed requirement 6 served by none of N1 to N9. It is a property every gate must carry rather than a deliverable, so whether it takes its own row is an author call.
- evidence: docs/arcs/enforcement-arc.md
- checked:  2026-09-06
- owner:    enforcement/N11
- from:     none

### GAP-04 file-types-arc requirement 3 has no roster row

- state:    open
- author:   unreviewed
- note:     none
- level:    arc
- about:    file-types/req3
- claim:    docs/arcs/file-types-arc.md REQUIREMENTS 3: "Codecs are derived from the declared form rather than hand-written."
- measured: ⚑ **Superseded 2026-09-23. The 2026-09-05 diagnosis reads:** *"converting the arc to the 8-column roster on 2026-09-05 showed requirement 3 served by none of K1, K2, K3 or E1. It is a property each declared kind must carry rather than a deliverable of its own."* That is why no row was drawn, and it names the wrong reason. **Measured 2026-09-23: the requirement is unserved because the substrate a codec would be derived through does not exist.** Requirement 3 at `docs/arcs/file-types-arc.md:97-99` asks that codecs be *"derived from the declared form"*, and `.planning/MANIFEST-DESIGN-MAP.md:238` carries the mechanism that would do the deriving, *"Schema-consulting printer over `Sig`"*, in its `new` column beside `:237`'s *"Type-directed elaboration"*. The schema it would consult is built: `sig-data` at `lib/typing/kernel.chiral:401`, `ctor-fields` declared at `:460` and defined at `:1013`. All seven of their call sites judge rather than derive, five in the kernel's own checking and two in `lib/module/loader.chiral` at `:550` and `:571`. `records/file-types.md` `FT-06` is the measurement in full. **A property three rows each carry and a mechanism no row builds are different gaps**, and the second is the one that keeps requirement 3 unreachable however many kinds are scheduled.
- evidence: docs/arcs/file-types-arc.md:97-99, :169-172; .planning/MANIFEST-DESIGN-MAP.md:237, :238; lib/typing/kernel.chiral:401, :460, :1013; lib/module/loader.chiral:550, :571; records/file-types.md FT-06
- checked:  2026-09-23
- owner:    none
- from:     none

### GAP-05 file-types-arc requirement 4 has no roster row

- state:    open
- author:   unreviewed
- note:     none
- level:    arc
- about:    file-types/req4
- claim:    docs/arcs/file-types-arc.md REQUIREMENTS 4: "Each kind has a round-trip gate with a named mutant that is actually run."
- measured: ⚑ **Superseded 2026-09-23. The 2026-09-05 diagnosis reads:** *"same conversion, same measurement: a property every kind carries rather than a row, so whether it takes one is an author call."* **Measured 2026-09-23: a round trip is stated over a codec, and `GAP-04` records that the codec has nothing to be derived through.** So this requirement is unserved one layer down from where the 2026-09-05 reading put it: the gate cannot be written for a kind whose reader and printer do not exist yet, and every kind in the roster is in that state. The arc already carries one stated exemption of its own, at `docs/arcs/file-types-arc.md:104-111`, where [[records/author-calls]] the grammar-split ruling makes requirement 4 unsatisfiable for `K3`'s above-floor position because the grammar is the referent. That exemption is about a referent and this gap is about a mechanism, and the two do not overlap. `records/file-types.md` `FT-06` carries the substrate measurement and `FT-07` prices what requirement 5 costs without it.
- evidence: docs/arcs/file-types-arc.md:100-118, :104-111, :169-172; records/file-types.md FT-06, FT-07; records/lenses/gaps.md GAP-04
- checked:  2026-09-23
- owner:    none
- from:     none

### GAP-06 independent-judgment-arc requirement 4 has no roster row

- state:    scheduled
- author:   unreviewed
- note:     none
- level:    arc
- about:    independent-judgment/req4
- claim:    docs/arcs/independent-judgment-arc.md REQUIREMENTS 4: "`status-ledger` stops saying every rung is enforcement against error."
- measured: converting the arc to the 8-column roster on 2026-09-05 showed requirement 4 served by none of J1 to J5. It is a correction to docs/definitions/status-ledger.md rather than an element, so whether it takes a row is an author call. ⚑ 2026-10-01: `independent-judgment/J8` (`fc6375e`) serves requirement 4: the ledger tells enforcement against error from enforcement against an adversary.
- evidence: docs/arcs/independent-judgment-arc.md
- checked:  2026-10-01
- owner:    `independent-judgment/J8`
- from:     none

### GAP-07 module-split-arc requirement 3 has no roster row

- state:    open
- author:   unreviewed
- note:     none
- level:    arc
- about:    module-split/req3
- claim:    docs/arcs/module-split-arc.md REQUIREMENTS 3: "A cut module rejoins through a typed connector rather than by a shared header."
- measured: converting the arc to the 8-column roster on 2026-09-05 showed requirement 3 served by none of S1 to S4. It is a property the S1 cut must satisfy rather than a deliverable of its own.
- evidence: docs/arcs/module-split-arc.md
- checked:  2026-09-05
- owner:    none
- from:     none

### GAP-08 ownership-and-trust-arc requirement 3 has no roster row

- state:    open
- author:   unreviewed
- note:     none
- level:    arc
- about:    ownership-and-trust/req3
- claim:    docs/arcs/ownership-and-trust-arc.md REQUIREMENTS 3: "The reference semantics is reached."
- measured: converting the arc to the 8-column roster on 2026-09-05 showed requirement 3 served by none of O1 to O3. It is adoption of a built thing rather than a deliverable, and the whole arc is deferred by author call, so nothing schedules it.
- evidence: docs/arcs/ownership-and-trust-arc.md
- checked:  2026-09-05
- owner:    none
- from:     none

### GAP-09 presentability-arc requirement 1 has no roster row

- state:    open
- author:   unreviewed
- note:     none
- level:    arc
- about:    presentability/req1
- claim:    docs/arcs/presentability-arc.md REQUIREMENTS 1: "Fresh-clone build. The BUILD RULE runs end to end."
- measured: RE-MEASURED 2026-09-06: **unchanged in shape. The arc doubled its roster on 2026-09-06 and requirement 1 still has no row.** `docs/arcs/presentability-arc.md` went from three roster rows to six at `23cd212`, which added `D4`, `D5` and `D6`, and all three carry `req` **2**. The `req` column over all six rows reads **2, 5, 4, 2, 2, 2**, so the served set is **{2, 4, 5}** and requirement 1 is absent from it. The Coverage paragraph at `:66-69` still names this row for requirement 1 and `GAP-10` for requirement 3. Requirement 1 now sits at `:33-34`. A grep for `presentability/req1` over `docs/`, `records/` and `.planning/` returns one line, this row's own `about:` field, so no sibling arc delegates it the way `docs/arcs/binary-split-arc.md:115` takes requirement 6 through `binary-split/B5`. `B5` does exercise the BUILD RULE, over the split binaries, and its `req` cell names `presentability/req6` alone. `docs/goals/presentability.md:38-41` draws the same split: done-condition 2 cites this arc's requirement 1 for the clean-clone build and `B5` for the split binaries. The 2026-09-05 reading holds. Requirement 1 is a standing property of the tree that running the build observes, and it has no deliverable behind it. ⚑ One citation inside the arc has drifted, in a document this row may edit nothing of. Requirement 1 reads "The BUILD RULE in `CLAUDE.md`", and the root `CLAUDE.md` carries the rule nowhere: its table at `:14` routes it to `docs/definitions/working-discipline.md`, where it is the section at `:15`. Reported and left standing. RE-VERIFIED 2026-09-07 after `CLAUDE.md` gained rows for the translation tier: `grep -n 'build rule' CLAUDE.md` still returns 14 and `:14` still routes to `docs/definitions/working-discipline.md`. The rows added are in the harness and orientation tables below it. Substance unchanged.
- evidence: re-runnable: `awk -F'|' '$2 ~ /presentability/' docs/arcs/presentability-arc.md | wc -l` returns 6, and the same awk printing field 7 through `sort -u` returns 2, 4 and 5. `grep -n 'Fresh-clone build' docs/arcs/presentability-arc.md` returns 33. `grep -rn 'presentability/req1' docs/ records/ .planning/ | wc -l` returns 1. `grep -n 'build rule' CLAUDE.md` returns 14 and `grep -n '## The build rule' docs/definitions/working-discipline.md` returns 15. `docs/arcs/presentability-arc.md:33-34`, `:57-62`, `:66-69`; `docs/arcs/binary-split-arc.md:115`; `docs/goals/presentability.md:38-41`; commit `23cd212`
- checked:  2026-09-07
- owner:    none
- from:     none

### GAP-10 presentability-arc requirement 3 has no roster row

- state:    open
- author:   unreviewed
- note:     none
- level:    arc
- about:    presentability/req3
- claim:    docs/arcs/presentability-arc.md REQUIREMENTS 3: "Every number in the spine is current or dated."
- measured: RE-MEASURED 2026-09-07: **unchanged in shape. Requirement 3 still has no roster row, and this row's own evidence command has stopped measuring what it was written for.** The roster is still six rows and the served set is still **{2, 4, 5}**; requirement 3 sits at `docs/arcs/presentability-arc.md:39-40` and the Coverage flag at `:66-69` still names this row. ⚑ **`grep -rn 'presentability/req3' docs/ records/ .planning/ | wc -l` now returns 3 where this row recorded 1, and all three hits are this row's own block**, `records/lenses/gaps.md:137`, `:139` and `:140`. The 2026-09-06 re-measurement wrote the string into `measured:` and `evidence:`, so the command counts its own prose. The measurement it was for is `grep -rn 'presentability/req3' docs/ .planning/ | wc -l`, which returns **0** and says the same thing without the self-reference. **The mechanical coverage is unchanged and the lint reporting it moved.** `--only AA` still finds 0 issues and now prints a second line, `ledger-lint: clean`, which is `e3ecd85`'s summary verdict; `check_aa` drifted from `:2174` to `:2250`. The check set now runs A through **AK**: `d5b8fad` added AK, which reads `records/author-calls.md` for unruled forks and observes nothing about a figure in the spine, so nothing in A to AK observes the requirement as the arc states it. `docs/goals/presentability.md:32-52` still states five done-conditions and none of them is this one, so the requirement rests at the arc tier alone. ⚑ That goal's first condition at `:36` is observed by ``ledger-lint`` exiting 0, and `e3ecd85` put exit 0 out of reach while an author call stands `unreviewed`; the tree reads exit 2 today. That sits in a document this row may not edit and is reported.
- evidence: re-runnable: `awk -F'|' '$2 ~ /presentability/ {gsub(/ /,"",$7); print $7}' docs/arcs/presentability-arc.md | sort -u` returns 2, 4 and 5. `grep -n 'Every number in the spine' docs/arcs/presentability-arc.md` returns 39. `grep -rn 'presentability/req3' docs/ .planning/ | wc -l` returns 0, and adding `records/` returns 3, all three inside this row. `python3 tools/ledger-lint/ledger-lint.py --only AA` prints `[ok] AA superseded figures (0 issue(s))` and then `ledger-lint: clean`, at exit 0. `docs/arcs/presentability-arc.md:39-40`, `:57-62`, `:66-69`; `docs/goals/presentability.md:32-52`, `:36`; `tools/ledger-lint/ledger-lint.py:2250`; commits `23cd212`, `d5b8fad`, `e3ecd85`
- checked:  2026-09-07
- owner:    none
- from:     none

### GAP-11 text-tools-arc requirement 1 has no roster row

- state:    open
- author:   unreviewed
- note:     none
- level:    arc
- about:    text-tools/req1
- claim:    docs/arcs/text-tools-arc.md REQUIREMENTS 1: "Every primitive is total."
- measured: converting the arc to the 8-column roster on 2026-09-05 showed requirement 1 served by none of P1 to P4. It is a property each primitive carries rather than a deliverable, which is why the arc states it once instead of four times.
- evidence: docs/arcs/text-tools-arc.md
- checked:  2026-09-05
- owner:    none
- from:     none

### GAP-12 text-tools-arc requirement 2 has no roster row

- state:    open
- author:   unreviewed
- note:     none
- level:    arc
- about:    text-tools/req2
- claim:    docs/arcs/text-tools-arc.md REQUIREMENTS 2: "Every primitive is pure `->`. None reads a file or a directory."
- measured: same conversion, same measurement: a per-primitive property rather than a row.
- evidence: docs/arcs/text-tools-arc.md
- checked:  2026-09-05
- owner:    none
- from:     none

### GAP-13 text-tools-arc requirement 4 has no roster row

- state:    open
- author:   unreviewed
- note:     none
- level:    arc
- about:    text-tools/req4
- claim:    docs/arcs/text-tools-arc.md REQUIREMENTS 4: "Each replacement is verified against the tool it replaces on the same input."
- measured: same conversion, same measurement: a differential obligation each primitive owes rather than a deliverable of its own.
- evidence: docs/arcs/text-tools-arc.md
- checked:  2026-09-05
- owner:    none
- from:     none

### GAP-14 tuning-arc requirement 1 has no roster row

- state:    closed
- author:   ruled 2026-09-06
- note:     "no fucking python in the language". Author call A ruled: Python is outside the tree, a spawned external process reached through a typed port.
- level:    arc
- about:    tuning/req1
- claim:    docs/arcs/tuning-arc.md REQUIREMENTS 1: "Chirality holds a typed port for each verb the criterion names."
- measured: CLOSED 2026-09-06 by the roster tuning-arc could not write while the call was open. the arc carries zero rows on purpose. Its opening proposal measured that the two readings of author call A share no first row, so any row written now prejudges the call. Blocked whole in records/author-calls.md.
- evidence: docs/arcs/tuning-arc.md, records/author-calls.md
- checked:  2026-09-06
- owner:    tuning/U1 through tuning/U5
- from:     none

### GAP-15 tuning-arc requirement 2 has no roster row

- state:    closed
- author:   ruled 2026-09-06
- note:     "no fucking python in the language". Author call A ruled: Python is outside the tree, a spawned external process reached through a typed port.
- level:    arc
- about:    tuning/req2
- claim:    docs/arcs/tuning-arc.md REQUIREMENTS 2: "The external side is reaped under linear obligation."
- measured: CLOSED 2026-09-06 by the roster tuning-arc could not write while the call was open. the arc carries zero rows on purpose. Its opening proposal measured that the two readings of author call A share no first row, so any row written now prejudges the call. Blocked whole in records/author-calls.md.
- evidence: docs/arcs/tuning-arc.md, records/author-calls.md
- checked:  2026-09-06
- owner:    tuning/U1 through tuning/U5
- from:     none

### GAP-16 tuning-arc requirement 3 has no roster row

- state:    closed
- author:   ruled 2026-09-06
- note:     "no fucking python in the language". Author call A ruled: Python is outside the tree, a spawned external process reached through a typed port.
- level:    arc
- about:    tuning/req3
- claim:    docs/arcs/tuning-arc.md REQUIREMENTS 3: "Swapping ollama for llama.cpp changes a declared value."
- measured: CLOSED 2026-09-06 by the roster tuning-arc could not write while the call was open. the arc carries zero rows on purpose. Its opening proposal measured that the two readings of author call A share no first row, so any row written now prejudges the call. Blocked whole in records/author-calls.md.
- evidence: docs/arcs/tuning-arc.md, records/author-calls.md
- checked:  2026-09-06
- owner:    tuning/U1 through tuning/U5
- from:     none

### GAP-17 tuning-arc requirement 4 has no roster row

- state:    closed
- author:   ruled 2026-09-06
- note:     "no fucking python in the language". Author call A ruled: Python is outside the tree, a spawned external process reached through a typed port.
- level:    arc
- about:    tuning/req4
- claim:    docs/arcs/tuning-arc.md REQUIREMENTS 4: "The done condition of goals/self-tooling is still true."
- measured: CLOSED 2026-09-06 by the roster tuning-arc could not write while the call was open. the arc carries zero rows on purpose. Its opening proposal measured that the two readings of author call A share no first row, so any row written now prejudges the call. Blocked whole in records/author-calls.md.
- evidence: docs/arcs/tuning-arc.md, records/author-calls.md
- checked:  2026-09-06
- owner:    tuning/U1 through tuning/U5
- from:     none

### GAP-18 zero-python-arc requirement 4 has no roster row

- state:    open
- author:   unreviewed
- note:     none
- level:    arc
- about:    zero-python/req4
- claim:    docs/arcs/zero-python-arc.md REQUIREMENTS 4: "Every replacement runs on the tree's own test floor."
- measured: converting the arc to the 8-column roster on 2026-09-05 showed requirement 4 served by none of Z1 to Z9. It is a property each ported tool carries rather than a deliverable of its own.
- evidence: docs/arcs/zero-python-arc.md
- checked:  2026-09-05
- owner:    none
- from:     none

### GAP-19 the live environment names itself a goal and no goal file holds it

- state:    open
- author:   unreviewed
- note:     none
- level:    goal
- about:    docs/definitions/live-environment.md
- claim:    docs/definitions/live-environment.md:11-14 "The first large application planned on chirality is a live, self-modifying environment used for everything a personal computing environment is used for, opened first as a flexible AI-orchestration layer. This is the hub note for that goal." Its two invariants at :23-29 are residential, the environment is the program and extends in its own language live with no edit-compile-run seam, and mesh, the substrate is isolated typed processes over ports.
- measured: swept 2026-09-08 by grep over docs/goals/ and docs/arcs/*.md for live-environment, residential and self-modif. Zero hits in either tier. Fourteen goal files exist and the nearest two carry a slice each: docs/goals/local-ai.md:56 condition 2 puts scriba over the parts of one run, and docs/goals/own-web.md:51 condition 5 puts a canvas inside the environment. Neither states the residential invariant, so a hub note points at a goal tier that holds nothing for it. Four settled decisions lean on the note by name: decision-user-layer-extensibility, decision-reflective-floor, decision-brokers and decision-deployment-custody.
- evidence: docs/definitions/live-environment.md:11-14, :23-29; docs/goals/local-ai.md:56; docs/goals/own-web.md:51; docs/decisions/decision-user-layer-extensibility.md
- checked:  2026-09-08
- owner:    none
- from:     none

### GAP-20 the user layer carries 53 rows of work and no goal covers it

- state:    open
- author:   unreviewed
- note:     none
- level:    goal
- about:    .planning/USER-LAYER-TRACKER.md
- claim:    docs/decisions/decision-scope.md:80-84, under Honest limit: "The scope sentence names two clauses, in-scope and deferred, and some real work falls in neither. The user layer is the known instance: `docs/decisions/` legitimates it, no `U#` row exists in the catalog or ledger, and work on it stopped mid-audit on 2026-08-30." The same paragraph closes by separating an unclassified body of work from a deferred one and puts the user layer outside what that decision covers.
- measured: three tracked planning documents carry the work and no goal file names any of them. USER-LAYER-GAP.md:4 mints the outline on 2026-08-30, USER-LAYER-TRACKER.md:7 counts 53 rows in its own lane, and USER-LAYER-PIPELINE-PLAN.md sorts every row into a track with a serial queue. The tracker holds a live NOW section whose last dispatched position dates to 2026-08-30, and decision-user-layer-extensibility.md is the settled decision the whole body rests on. This is the shape docs/benchmarks/OPTIMIZATIONS-TODO.md held for five weeks before docs/goals/emitted-speed.md opened: a resumption document with a named entry point and nothing in the goal tier above it. `tools/lens/lens.py overview` walks goals that exist and reports UNOPENED per condition, so it reaches none of this.
- evidence: docs/decisions/decision-scope.md:80-84; .planning/USER-LAYER-GAP.md:4-10; .planning/USER-LAYER-TRACKER.md:3-11; docs/decisions/decision-user-layer-extensibility.md:9-11
- checked:  2026-09-08
- owner:    none
- from:     none

### GAP-21 cost carried in the type is a principle and no goal condition owns it

- state:    open
- author:   unreviewed
- note:     none
- level:    goal
- about:    PRINCIPLES.md:51
- claim:    PRINCIPLES.md:51 heads principle 2, "Everything is a process, and the type is the whole cost", and :60-64 states that every effect and every unit of fuel shows up in the type. docs/definitions/thesis.md:22 restates it as the second application of the thesis. README.md carries "cost is in the type" as a row of its claims table.
- measured: swept 2026-09-08 across the fourteen goal files. No done-condition names the grade structure. docs/definitions/status-ledger.md, item 3 under the heading "Sharpest designed-vs-real gaps", reads "Cost is settled-on-paper, unbuilt. `lib/typing/qtt.chiral` still carries only 0/1/ω; the typed-cost thesis has no grade structure yet." Cover exists at two tiers below a goal and neither claims the project is doing the work: UNS-05 records that E38 is unbuilt and no arc names it, and docs/goals/emitted-speed.md:201 bounds it as an honest limit of a different claim, which is what the compiled artifact costs. docs/goals/enforcement.md:25 condition 1 reaches the ledger row for a capability and stops short of building one.
- evidence: PRINCIPLES.md:51-74; docs/definitions/thesis.md:22; docs/definitions/status-ledger.md, heading "Sharpest designed-vs-real gaps" item 3; docs/elements/catalog.md:165; records/lenses/unspoken.md:59-72; docs/goals/emitted-speed.md:201-205
- checked:  2026-09-08
- owner:    none
- from:     none

### GAP-22 the T1 rung that ttype's none arm routes to is not built

- state:    scheduled
- author:   unreviewed
- note:     none
- level:    source
- about:    lib/lowering/upper/lower.chiral
- claim:    `docs/decisions/decision-preserve-check.md`, settled 2026-09-08 and amended 2026-09-09: a preserve-check is two rungs that stack over one program. **T0** is the typed route, carrying type preservation over every definition that lowers. **T1** is the semantic route, carrying value agreement over the same definitions, by a source evaluator and a target evaluator required to agree. ⚑ **Repointed 2026-09-09 by [[records/enforcement-arc]] EN-27.** This field read `a preserve-check is two rungs, and ttype's Maybe is PRINCIPLES.md §5's tier line`, with a `(some t)` as T0's region and a `(none)` as T1's. The decision no longer says that, and the `measured` field below carries why.
- measured: **T1 is not built, and what it is owed is value agreement over the definitions that LOWER.** ⚑ **Corrected 2026-09-09 by [[records/enforcement-arc]] EN-27.** This field opened `T1 is not built, so today a (none) drops the definition instead of routing it`, naming `ttype` (`lib/lowering/upper/lower.chiral:35`, `(-> UT (Maybe TalTy))`) as the router. That router never fires: `ttype` has **zero call sites** anywhere in `lib/`, `prog/` or `tools/`, and the live translation `term->ntalty` (`lib/lowering/compile-front.chiral:58`) refuses **0 of 22,742 globals**, its only refusals being 153 of 4,902 extern signatures, every one the leaf `(t-primty "Pty")`. ⚑ **Definitions DO leave the artifact, term-level and by a different channel.** 347 of 22,742, 1.53%, through the `le-skip` at `lib/lowering/compile-back.chiral:270-271` in three classes at `lower.chiral:283`, `:251` and `:417`, plus `filter-erasable` and the `prune-pass` cascade. Those 347 leave this row's reach: with no tal image there is nothing for `lib/lowering/tal/eval.chiral` to run, so no agreement can be formed over them. `docs/decisions/decision-preserve-check.md` was amended the same day: the two rungs stack over one program rather than partitioning it, T0 carrying type preservation and T1 value agreement over the same definitions. [[records/findings]] FD-16 measured no production compiler occupying that position: every surveyed translation is total on its input or aborts wholesale, and the one production partiality, a HotSpot C2 bailout, keeps the refused method running from an already-verified class file. Here the definition leaves the artifact `ck-prog` reads, and `lib/lowering/compile-back.chiral:268-269` already records the cost, `a reachable skipped def surfaces as a missing label at emit`. ⚑ **Both halves of T1 exist and neither is reached.** FD-20 measured `lib/lowering/tal/eval.chiral` (187 lines, the target evaluator) and `lib/evidence/interp.chiral` (109 lines, the source evaluator), each with zero importers, as the two independent writers §5's rung table requires for T1 to buy anything. ⚑ **This is coverage owed rather than a defect to fix in `ttype`.** The arm is the right shape and its header already half-names the routing, `or none (stays upper)`. What is missing is the destination. FD-20 also measured that the claim T1 would carry cannot be stated as FD-15's typed lemma, since that puts `[[τ]]` in its own conclusion and needs the total translation T0 covers.
- evidence: `lib/lowering/upper/lower.chiral:35`, `:251`, `:283`, `:417`, `lib/lowering/compile-front.chiral:58-79`, `lib/lowering/compile-back.chiral:24`, `:268-269`, `:270-271`, `lib/lowering/tal/eval.chiral`, `lib/evidence/interp.chiral`, [[decisions/decision-preserve-check]], [[records/enforcement-arc]] EN-27, [[records/findings]] FD-16, [[records/findings]] FD-20
- checked:  2026-09-09
- owner:    enforcement/N13
- from:     FD-20

### GAP-23 the refinement domain has transfer functions only for `band`, `bor`, `bxor` and `shr` by a literal, so no arithmetic operation moves a value through it

- state:    open
- author:   unreviewed
- note:     none
- level:    source
- about:    lib/typing/refine.chiral
- claim:    `lib/typing/refine.chiral:1-7` states what `E9` built: interval-with-holes plus symbolic `(op,level)` facts, emptiness decided first so vacuous truth is structural, pure and total, providing `entails` and `Constraint` to `E10`. `Constraint` (`:13-18`) carries an inclusive floor, an inclusive ceiling, a hole list and symbolic bounds keyed by operand level, which is an interval-with-holes domain in the abstract-interpretation sense.
- measured: **2026-11-08: four bitwise operations move a range through the domain, and `+ - * / %` still move none.** `E275`, built at `45e285fd`, gives `band`, `bor`, `bxor` and `shr` by a literal count 1 to 63 one transfer rule each at `lib/typing/refine.chiral:169-203`, every answer `[0, h]` with `h >= 0`, and the walk `bt-rng` at `lib/typing/kernel.chiral:1654-1680` reads them only on `check-against`'s refused branch (`:1648`), so a range is derived where a refinement is checked and no inferred type carries it. Single `bin/chirality check` runs on `bin/chirality-bin` `c529ea96…` at `ae69ecc3`: `(band v 255)` with `v` a bare `I64` checks against `[0, 256)`; `(shr x 18)` with `x` in `[0, 2^26)` checks against `[0, 256)`; the same `band` bound by `let` and its binder passed at the byte range refuses with `load: cannot prove refinement`, the let-bound intermediate losing its range as the E275 SPEC's non-goals state. The arithmetic half of the 2026-09-09 measurement holds. Given `a` and `b` in `[0, 2^26)` the tree still cannot derive `a + b` in `[0, 2^27)`, and that probe refuses; `a * b` against `[0, 2^52)` refuses; `(+ (band a 127) (band b 127))` against `[0, 256)` refuses, so a bitwise range dies at the first arithmetic step. `+` is still `(extern + (-> I64 I64 I64))` at `lib/prelude/prelude.chiral:59`, carrying no index over the domain, and `bt-op` at `kernel.chiral:1669-1677` holds no arithmetic rule and hands every other operator to `bt-leaf`. The missing piece for `+ - * / %` is the transfer function, one per operation. `docs/benchmarks/OPT-CANDIDATES-2026-09.md:112` still records `A13`, value range propagation, as absent: E275 is a checker rule, and no range it derives reaches lowering. `docs/goals/emitted-speed.md:79-90` condition 3 still states the obligation over the nine enablers this seat belongs to, unopened and holding no arc file. ⚑ 2026-11-08: this line said *the domain is built and nothing propagates through it*; measured, `band`, `bor`, `bxor` and `shr` by a literal propagate through it and `+ - * / %` do not.
- evidence: `lib/typing/refine.chiral:1-7`, `lib/typing/refine.chiral:13-18`, `lib/prelude/prelude.chiral:59`, `docs/benchmarks/OPT-CANDIDATES-2026-09.md:112`, `lib/crypto/poly1305.chiral:11-14`
- checked:  2026-11-08
- owner:    none. ⚑ 2026-11-07: the bitwise part (`band`, `bor`, `bxor`, `shr` by a literal) is `checker-core/CK36`'s (`docs/arcs/parts/checker-core-CK36.md`); ⚑ 2026-11-08: that part is built by `E275` at `45e285fd` (`lib/typing/refine.chiral:169-203`, `lib/typing/kernel.chiral:1648-1680`, Phase 72); `+ - * / %` stay open under `E41` ⚑ *2026-11-09: a closed term-level sum checked against a refinement, `(+ 1 2)` at `(< 4)`, is refused (probe `t1` under the session scratchpad's `ck37/`, found by `CK37`'s design); `E308` folds closed arithmetic in types only, so this stays here under `E41`.* ⚑ *2026-11-22: `+ - * shl` (`shl` by a literal 1 to 62) built by `E411` (`checker-core/CK71`, `lib/typing/refine.chiral:192-254`, Phase 201); `/` and `%` open, no owner.*
- from:     none

### GAP-24 `B9` has two exact seats, nine candidates want it, and no roster holds it

- state:    open
- author:   unreviewed
- note:     none
- level:    source
- about:    lib/lowering/compile-front.chiral
- claim:    `docs/benchmarks/OPT-CANDIDATES-2026-09.md:278` states `B9`, fact-carrying lowering, as carrying refinement and quantity facts through the peel into tal, absent with two exact seats, wanted by `A13`, `A14`, `F7` to `F10` and `F15` to `F21`. `:543` and `:653-654` restate the two seats with their consumer lists, and `:664` states that `B9` climbs a tier.
- measured: **2026-09-09: both seats read as described, and the facts are discarded before any pass below could spend them.** `lib/lowering/compile-front.chiral:69` is `((t-refine base atoms) (term->ntalty base))`: it binds `atoms` and lowers the refinement to its base, its own comment giving the reason as `E125`, that a refinement is proof-irrelevant and erased at runtime. `:85` is `((t-pi q s dom cod) (case (peel-pi cod) ((peeled ps c) (peeled (cons dom ps) c))))`: it binds the quantity `q` and the multiplicity `s` and keeps only `dom`. So every source-derived range fact and every source-derived quantity dies at the erasure seam. Nothing schedules the repair, and the tree already knows it. `docs/goals/emitted-speed.md:79-90` is condition 3, each of the nine enablers built or carrying a recorded refusal, and it names `the refinement and quantity drops at the peel` as one of the nine, closing with `Unopened, and it holds no arc file.` A search of `docs/arcs/` and `records/` for `B9` returns no row, and `docs/arcs/emitted-speed-arc.md:215-265` observes allocation, per-pass grading, an outside control, instrumentation, three-set agreement and operation names across its six requirements, since that arc opened on conditions 1, 2 and 6. None of the six would observe a fact-carrying lowering. `GAP-23` is the typing half of the same absence and this is the lowering half.
- evidence: `lib/lowering/compile-front.chiral:69`, `lib/lowering/compile-front.chiral:85`, `docs/benchmarks/OPT-CANDIDATES-2026-09.md:278`, `docs/benchmarks/OPT-CANDIDATES-2026-09.md:653-654`, `docs/arcs/emitted-speed-arc.md:215-265`
- checked:  2026-09-09
- owner:    none
- from:     none

### GAP-25 nothing refuses an out-of-bounds `ti-bput`, so an over-extent is invisible to every output-based gate

- state:    open
- author:   unreviewed
- note:     none
- level:    source
- about:    lib/lowering/tal/ir.chiral
- claim:    `lib/lowering/tal/ir.chiral:28` declares `(ti-bput (ptr I64) (idx I64) (val I64))` as "initialization write into a fresh cell", and `:19-34` gives the twelve-constructor `TInstr` sum in which it sits. The byte-cell floor it belongs to is described at `:14-18` as the vocabulary the chirality-authored byte library uses.
- measured: **2026-09-18, by `E200`'s implementation run: the instruction carries no bound and neither does anything under it.** `lib/lowering/x64/mach.chiral:713` is the whole of `x-bpt`: load the pointer, load the index, load the value, store the byte. There is no comparison against the cell's length word and no trap, where `x-alo` (`:483`) and `x-bnw` (`:657`) both compare the bump against `heapend` and emit `x-trap`. The length lives in the cell (`ti-blen` reads it, `x-bln`), so the information a check needs is present and unread. `lib/lowering/tal/sys-check.chiral:48-57` walks every instruction of every hand-authored routine for the syscall chokepoint and looks at no index. Consequence, measured rather than argued: `E200`'s gate built the SPEC's own `n + 1` mutant, ran it, and it moved none of five probe rows, because `nb-bover` composites `[0, 4n)` and then copies `[4n, ld)` through, so an over-run lands either inside the copied remainder or past the output cell, and a write past the cell is neither refused nor printed (`tools/test/span-over.sh`, the ungraded over-extent block; `records/gate-audit.md` GA-26). So an off-by-one in hand-authored TAL is silently a heap write into the next allocation. What is absent is a refusal, at any of three seats: a bound in the type (`lib/typing/refine.chiral:11`, `:13-18` admit five `SymOp`s over a constant or an operand level and cannot relate an index to a cell's length), a check in the checker (`lib/lowering/tal/check.chiral` types the register file and not the index), or a trap in the emitter beside the two that already exist. **`E198`** (`docs/elements/catalog.md:649`) is the census over the prelude's unclamped byte-cell seats and is the nearest owner, but its subject is the surface externs' length arguments and this is the TAL instruction underneath them, so the seat is named here and claimed by nothing.
- evidence: `lib/lowering/tal/ir.chiral:28`, `lib/lowering/x64/mach.chiral:713`, `lib/lowering/x64/mach.chiral:483`, `lib/lowering/x64/mach.chiral:657`, `lib/lowering/tal/sys-check.chiral:48-57`, `lib/typing/refine.chiral:11`, `tools/test/span-over.sh`, `records/gate-audit.md` GA-26
- checked:  2026-09-18
- owner:    none
- from:     none

### GAP-26 own-web condition 3, reach, has no arc, so the reach model's defects have no owner

- state:    scheduled
- author:   unreviewed
- note:     none
- level:    goal
- about:    [[goals/own-web]] condition 3
- claim:    `docs/goals/own-web.md:43-45` states condition 3 as one instance getting a value from another with no global namespace and no authority, and marks it *"Unopened, and it holds no arc file."* Its design is `.planning/REACH-MODEL.md`, 852 lines, opened 2026-09-05 from a design session with the author.
- measured: **2026-09-29: no arc covers reach.** `docs/arcs/` holds no reach arc file, and `grep -l REACH-MODEL docs/arcs/*.md` returns `docs/arcs/crypto-primitives-arc.md` alone, whose rows read from the model and claim none of its prose. Two open problem rows name defects in that prose, and both read `owner: none` for this reason. PRB-96 at `records/lenses/problems.md:1350` finds the anonymity claim at `.planning/REACH-MODEL.md:115-117` resting on a precedent its own pinned source refutes. PRB-97 at `:1364` finds a signature priced on one side of the fetch path while the model says it never touches that path. Their owner lines at `:1361` and `:1375` both say no roster row takes the document. The work can be scheduled today. `docs/decisions/decision-scope.md:67-68` splits `build-deferred` from `plan-deferred` and defers the build alone, so an arc, its roster and its designs are open to this condition while the build stays held. `docs/goals/own-web.md:84-87` records that hold as the scope ruling keeping condition 3 out of reach. **2026-11-18: scheduled.** [[arcs/shrednet-arc]] opened on condition 3, which now reads *"Shrednet, the reach"* and names the arc; its rows build `.planning/REACH-MODEL.md`'s parts in the insecure form first.
- evidence: `docs/goals/own-web.md:43-45`, `:84-87`, `.planning/REACH-MODEL.md:1-10`, `records/lenses/problems.md:1350-1362`, `:1364-1376`, `docs/decisions/decision-scope.md:67-68`
- checked:  2026-11-18
- owner:    [[arcs/shrednet-arc]]. PRB-96 and PRB-97 bear on its `SN31` and `SN33` upgrade rows
- from:     none

### GAP-27 the B3 test class quantifies over configurations, and no closed sum of profiles exists to quantify over

- state:    open
- author:   unreviewed
- note:     none
- level:    source
- about:    docs/definitions/testing-floors.md:463, lib/typing/kernel.chiral:60-61
- claim:    `docs/definitions/testing-floors.md:463` reads *"B3 = 0 before this."* and treats B3 as a refusal-universality test, with `e170_refine_top` the first. `.planning/archive/handoffs/HANDOFF-VERIFICATION-ARC.md:210-215` corrected that labelling on 2026-08-26: B3 is quantification over a family of configurations, it is still 0, and its sibling gap is a profile axis with no negative coverage until a closed sum of profiles exists to quantify over. `docs/elements/ledger.md:156` carries the same reading in `E170`'s cell, which records B3 untouched and still 0 because a family of ports and a family of configurations are two axes.
- measured: **2026-09-29: the cited line holds no profile, and the correction never reached it.** `docs/definitions/testing-floors.md` has no occurrence of `profile`, and `:463-469` still gives B3 the refusal-universality reading the handoff retired. The correction's own citation is gone: it names `RUNG1-CHECKLIST.md:310`, and `.planning/RUNG1-CHECKLIST.md` is 262 lines and holds no `B3`. The one profile type in the tree is a record. `lib/typing/kernel.chiral:60-61` declares `Profile` with the single constructor `mk-profile` over open fields, so any file can declare a new profile and the family is never closed. A sweep of every roster under `docs/arcs/`, the four lenses and `records/author-calls.md` for `B3`, `closed sum` and a configuration family found no owner. `binary-split/B3` at `docs/arcs/binary-split-arc.md:113` shares the spelling and concerns a front-end root. `binary-split/B4` at `:114` gives `.profile` an instance and a consumer and does not close the set.
- evidence: `docs/definitions/testing-floors.md:463-469`, `.planning/archive/handoffs/HANDOFF-VERIFICATION-ARC.md:196-199`, `:210-215`, `docs/elements/ledger.md:156`, `lib/typing/kernel.chiral:60-61`, `docs/arcs/binary-split-arc.md:113-114`, `.planning/RUNG1-CHECKLIST.md`
- checked:  2026-09-29
- owner:    none
- from:     none

### GAP-28 a module cannot export a type while keeping its constructors, so no pure value has a guarantee only its own module can make

- state:    open
- author:   unreviewed
- note:     none
- level:    arc
- about:    lib/module/loader.chiral export
- claim:    `docs/translations/keccak-sponge.md:261` lists an opaque pure state type as unbuilt, and the E206 design's `start` row (`docs/arcs/parts/crypto-primitives-K4.md:245`) needs one: a sponge state that only the module's `start` can build, so no caller skips the use label or reads the lanes. `docs/banks/module.md:356-358` and `docs/banks/port.md:398-400` read "private" as "not a port", which covers crossings and leaves pure data constructors exported.
- measured: **2026-10-03.** A module exports every def and every data constructor (`lib/module/loader.chiral:198-206`, measured by the E206 SPEC run, `0911f65`). A `porttype` is opaque but is backed by an extern with no pure value, `docs/decisions/decision-program-kinds.md:137-140` keeps it out of a `.chiral` file, and `enforcement/N46` is rostered to refuse one there (CP-16 run, `3c4e73d`). Name scope by blob order (PRB-112) means a hidden constructor would still reach a module that sits later in the blob.
- evidence: `lib/module/loader.chiral:198-206`; `docs/translations/keccak-sponge.md:261`; `docs/elements/specs/E206-keccak-sponge-SPEC.md` §2; `records/crypto-primitives.md` CP-16.
- checked:  2026-10-03
- owner:    none. Suggested: the language lane, an export control that exports a type and keeps its constructors, after PRB-112's import scope. E206's `start` row and K44's keyed state wait on it. ⚑ **Rostered 2026-10-06 as `enforcement/N54`** (`docs/arcs/enforcement-arc.md`, state `open`, `unminted`, after `N53`), under `records/author-calls.md:708`; record `records/enforcement-arc.md` EN-57.
- from:     none

### GAP-29 a def whose signature names a concrete type index, a value or a constructor over an erased variable, does not lower

- state:    open
- author:   unreviewed
- note:     none
- level:    arc
- about:    lib/lowering/compile-front.chiral:60-72 ⚑ *2026-10-07: this read `lib/lowering/upper/lower.chiral:45-49`, `ttype`'s `u-tcon` arm in that file's partition, whose callers `types-lower?` and `eligible?` (`:77-94`) have none outside it (grep over `lib/` and `prog/`). The drop site is `term->ntalty`: a `t-tcon` argument that is a global, a literal or a constructor falls to `(_ (none))` at `:72`, `peel-def` (`:211-223`) returns `none`, `peel-globals` (`:226-233`) drops the def, and the caller is reported at `lib/lowering/upper/lower.chiral:281`.*
- claim:    The output-length design (E212, `docs/arcs/parts/crypto-primitives-K27.md`) carries a tag's length in its type so a site requiring 128 bits refuses a 64-bit tag, and the round count (`records/author-calls.md:671`) and the key-and-context index (`crypto-primitives/K36`) rest on the same kind of index. The checker accepts such an index and refuses a mismatch at it.
- measured: **2026-10-04, by the K27 design and its audit (`e4349f8`, `6020c59`).** `(Tag t128)` handed `(Tag t64)` is refused `load: type mismatch`. A def generic over a bare index `(0 t TagLen)`, or over a whole label, lowers and runs. A def whose signature names a concrete index, `I64` or a data term, loads and fails `call target not lowered` at `lib/lowering/upper/lower.chiral:45-49`, repeating display-calculus R10's probe 5 (`docs/arcs/parts/display-calculus-R10.md`). A def generic over a constructor applied to an erased variable, `(Tag (x-tag t))`, does not lower either. A record field cannot name a data-term index (`load: data-group: unknown name t128`). Added by the K36 design and audit (`511b1ea`, `089cb76`): a record field indexed by its own record's parameter, a variable, loads and lowers (exit 5); and under two opened root brands, an inner root's callback that uses the outer root's output loads and fails to lower, as a partial application of a def generic in the outer brand (`con: unknown data`) and as an inline closure (`lambda stays upper`), while an inline closure under one root lowers (exit 4). **2026-10-14, the K55 audit (E246's design, §7).** O21, `(Otk s-chacha0 n)` with each generator naming its concrete class, and O23, the MAC's strict `(Otk s-chacha0 32)` site called directly, lower and run (exit 16) on the promoted binary `e81a295`, which carries E243's steps 1 and 2, ahead of E243's gate (`docs/arcs/parts/crypto-primitives-K55.md:120`, `:454-457`).
- evidence: the probes in `docs/arcs/parts/crypto-primitives-K27.md` §2; `lib/lowering/compile-front.chiral:60-72`, `:211-233`; `lib/lowering/upper/lower.chiral:281`; `docs/arcs/parts/display-calculus-R10.md`. ⚑ *2026-10-07: this cited `lib/lowering/upper/lower.chiral:45-49`, corrected with `about`. The `measured` line's "at `lib/lowering/upper/lower.chiral:45-49`" is the same wrong span, kept as written; the message is raised at `:281`.* Re-run 2026-10-07 on `bin/chirality run`: `(def need (=> (Tag t128) I64) …)` called from `compile-main` fails `skip chain for compile-main: … call target not lowered: need`; its twin generic over `(0 i TagLen)` exits 4.
- checked:  2026-10-07
- owner:    `lowering-and-emit/LE34` (`docs/arcs/lowering-and-emit-arc.md`, requirement 8, state `open`, `unminted`), under `records/author-calls.md:708`, ruled 2026-10-06 and extended 2026-10-07; record `records/lowering-and-emit.md` LE-05. ⚑ *2026-10-07: this read:* none. Suggested: the lowering arc, lowering at a concrete index and at a constructor over an erased variable. Every strict site in E212 waits on it, and `docs/arcs/parts/crypto-primitives-K23.md:67` owes a correction: the data-term index checks today, and what is unbuilt is its lowering and any use in `lib/`.
- from:     none

### GAP-30 a module holding `ports/file` reads the kernel's entropy by path, so "no module draws entropy directly" can be refused only for crypto modules, by import

- state:    open
- author:   unreviewed
- note:     none
- level:    arc
- about:    lib/ports/, native-protocol/N2
- claim:    The randomness discipline (`docs/arcs/parts/crypto-primitives-K18.md`, `6f6c283`) routes every draw through one linear `Entropy` cap crossing to the kernel's generator, and its law part 2 refuses a crypto module importing the entropy registry or `ports/file`.
- measured: **2026-10-04, K18 probe P1.** A program reads `/dev/urandom` through `open-rw` and `read` and exits 32, a raw `I64` and plain `Bytes`, with no cap. `native-protocol/N2`, the entropy crossing, is "not started" (`docs/arcs/native-protocol-arc.md:61`), and `getrandom` does not lower (P2, `extern does not lower`). So any module that may open a file may draw entropy, and the import refusal reaches only the modules it names.
- evidence: K18 §2 probes P1 and P2; `docs/arcs/native-protocol-arc.md:61`; `lib/ports/clock.port:35-38`, the profile handing out caps, which is the form that would close it everywhere.
- checked:  2026-10-04
- owner:    none. Suggested: `native-protocol/N2` with the profile handing out the entropy cap, as `clock.port` does for time.
- from:     none

### GAP-31 custody's `Secret` does not lower natively, so no drawn secret has a carrier that runs

- state:    open
- author:   unreviewed
- note:     none
- level:    arc
- about:    key-custody/KC17, the `Secret` carrier
- claim:    K18's law part 4 returns a secret draw only inside custody's linear carrier (`key-custody/KC17`), and E214 (`crypto-primitives/K36`) takes a root key from KC17.
- measured: **2026-10-04, K18 probe P5.** A program using custody's `Secret` fails `extern does not lower: secret-seal`. PRB-113 adds that a record holding a `Secret` in a quantity-1 field is duplicable.
- evidence: K18 §2 probe P5; `records/lenses/problems.md` PRB-113.
- checked:  2026-10-04
- owner:    `key-custody/KC17` (`docs/arcs/key-custody-arc.md:298`), by `records/author-calls.md:708`, the lowering itself under `custody-executes/CU1` to `CU7` and the quantity-1 field under `checker-core/CK31`. ⚑ *2026-10-06: this read "none. Suggested: `key-custody/KC17`."*
- from:     none

### GAP-32 a callback generic in `(type 0)` and applied at a concrete type does not lower, so a type held abstract by a callback is enforced at load and never runs

- state:    open
- author:   unreviewed
- note:     none
- level:    arc
- about:    lib/lowering/compile-front.chiral:120-121, :134 ⚑ *2026-10-07: this read `lib/lowering/upper/lower.chiral, type-generic callbacks`, the file that reports the skip (`:281`), not the one that drops the def.*
- claim:    The keyed snapshot's second carrier (`docs/arcs/parts/crypto-primitives-K44.md`, `records/author-calls.md:687` option (b)) holds a type abstract by handing it to a callback generic in it, at quantity 1, so a caller can neither copy, drop, read nor leak it.
- measured: **2026-10-04, K44 probes P1 to P8 (`b31f420`).** The checker refuses a copy (P2), a drop (P3), reading the lanes (P4, `case scrutinee has a non-data type`) and an escape into a copyable record (P5) at load. A callback generic in `(type 0)` applied at a concrete type fails `call target not lowered` (P1, P6, P8), while E214's callback generic over a `KeyIx` index lowers; a continuation that captures its context fails `lambda stays upper` (P7). Neighbour of GAP-29, which covers a concrete data-term index.
- evidence: `docs/arcs/parts/crypto-primitives-K44.md` §2 probes P1 to P8; `lib/lowering/compile-front.chiral:116-134`; `lib/lowering/upper/lower.chiral:281`; `records/lenses/gaps.md` GAP-29. ⚑ *2026-10-07: this cited `lib/lowering/upper/lower.chiral:45-49`, GAP-29's wrong span.* Re-run 2026-10-07 on `bin/chirality run`: `(def go (=> (-> (0 a (type 0)) (-> a a)) I64) (lam (cb) (cb I64 4)))` called with a global `id1` fails `skip chain for compile-main: … call target not lowered: go`.
- checked:  2026-10-07
- owner:    `lowering-and-emit/LE35` (`docs/arcs/lowering-and-emit-arc.md`, requirement 8, state `open`, `unminted`), under `records/author-calls.md:708`, extended 2026-10-07; record `records/lowering-and-emit.md` LE-05. The measured site: `term->ncore`'s `t-app` arm reads erased positions only when the head is a `t-global` or `t-prim` (`lib/lowering/compile-front.chiral:120-121`), so a local head keeps its type argument, which has no `ncore` form and falls to `(_ (none))` at `:134`; `(cb I64 4)` fails `call target not lowered` at its caller. ⚑ *2026-10-07: this read:* none. Suggested: the lowering arc, beside GAP-29.
- from:     none

### GAP-33 a bounded run whose runner is killed between `mkdirat` and `rmdir` leaves its `chirality-run-<pid>` cgroup behind, and nothing sweeps it

- state:    closed
- author:   unreviewed
- note:     none
- level:    arc
- about:    lib/lowering/tal/sys.chiral, the bounded core's cgroup lifecycle
- claim:    E241's SPEC names it: "the cgroup a runner leaves when it is killed between `mkdirat` and `rmdir`. It is reported as a refusal and not swept: a later run whose pid is the dead runner's child's, reused, meets `EEXIST` and reads `se-nocgroup`. No roster row owns a sweep and this SPEC schedules none." (`docs/elements/specs/E241-bounded-run-one-core-sys-SPEC.md:370-373`)
- measured: **2026-10-06, E241 step 2 cgroup probe (`fff4526`, binary from `526cab9`).** Four runs through `proc-spawn` were all cleaned up. A normal child gave `exited 3` with stdout `out\n` and stderr `err\n` kept apart in 0.05 s. `sleep 1000` under `dl-ms 500` gave `timed-out` in 0.53 s. A `setsid` grandchild was killed by `cgroup.kill`: its marker was still absent 5 s later, while the same line under `timeout 1` with no cgroup wrote it. A TERM-trapping child under `gr-cleans 2000` wrote its marker. After those runs no `chirality-run-*` was left under `/sys/fs/cgroup` and no `sleep` was still running. The crash path itself was not exercised: the probe never killed a runner part-way through.
- evidence: `docs/elements/specs/E241-bounded-run-one-core-sys-SPEC.md:177-182`, `:370-376`; `lib/lowering/tal/sys.chiral:1660` (the `mkdirat` of `<root><own>/chirality-run-<pid>`); `records/findings.md` FD-125.
- checked:  2026-10-06
- owner:    none. Suggested: the arc that next owns `lib/runtime/proc.chiral`, as a sweep of dead-pid `chirality-run-*` directories. ⚑ *2026-11-08: closed by `E257` (`enforcement/N68`), with no sweep (its design §4 1B rejects one): a killed runner's directory is removed by the runner above it, which survives, leaf first (Phase 59 C1), and a run is named `chirality-run-p<pid>-i<ino>`, so a stale directory is never met by a later run (C2). The outermost runner's own death leaves its directory, `tool-authority/TA17`.*
- from:     none

### GAP-34 register custody's atomic section leaves the NMI, the SMI and a crash dump open, and no rule keeps a key word out of a general-purpose register

- state:    open
- author:   unreviewed
- note:     Surfaced 2026-10-14 by research `KL2` (FD-131).
- level:    design
- about:    key-custody/KC62; crypto-primitives/K54, K68; UNS-54
- claim:    `key-custody/KC62` holds the first key of one unlock and the permutation state in registers only, inside an atomic section with interrupts off, overwritten at once (`docs/arcs/key-custody-arc.md`, the KC62 row).
- measured: **2026-10-14, from pinned sources.** The atomic section closes the context switch, the maskable-interrupt frame and preemption, and swap does not reach kernel memory; suspend loses the key rather than leaking it. It leaves open: the NMI, which IF does not mask (NISDM3:12465) and which a stock Linux kernel raises every `watchdog_thresh` seconds, 10 by default (KLLXLOCKUP:42); the crash NMI, by which kdump stops every other core and copies its saved register frame into the crash notes (KLLXCRASH:55, :57; KLLXCRCORE:438, :448); the SMI, nonmaskable, saving state into SMRAM (NISDM3:70097); a hypervisor reading guest registers (NITRESOR:616); other kernel code reading DR0 to DR3 (NITRESOR:594); and speculative register-file reads (FD-91). Published closures: Loop-Amnesia's scrubbing NMI handler (KLAMNESIA:544), which cannot support suspend (:515-516); Mimosa's aborting transaction (CSMIMOSA:796, :799). FD-131's reading, owed a check: a rule that no key word sits in a general-purpose register at any instant would leave the NMI frame nothing to carry, and is checkable on the emitted section by `key-custody/KC63`.
- evidence: `records/findings.md:4340` (FD-131); FD-87, FD-88, FD-91
- checked:  2026-10-14
- owner:    `key-custody/KC62`, by a `revisit` against FD-131.
- from:     none

### GAP-35 no entropy source: every key and Shamir coefficient is caller-supplied

- state:    open
- author:   unreviewed
- note:     none
- level:    arc
- about:    lib/crypto, lib/ports, the permitted syscall set
- claim:    `docs/goals/own-web.md` condition 4 claims every layer's crypto is chirality's own. `lib/crypto/chacha.chiral` and `lib/crypto/shamir.chiral` take their key, nonce and coefficients as arguments
- measured: 2026-11-06. No `getrandom` row in `lib/lowering/tal/target-linux.manifest`, no TAL wrapper names it in `lib/lowering/tal/sys.chiral`, and nothing under `lib/` opens `/dev/urandom`. The AEAD, Shamir and refresh are deterministic libraries with no way to draw a fresh value inside the language
- evidence: lib/lowering/tal/target-linux.manifest:22-66; lib/lowering/tal/sys.chiral; lib/crypto/shamir.chiral; lib/crypto/chacha.chiral:1-14
- checked:  2026-11-06
- owner:    none. `arcs/crypto-primitives-arc` rosters no entropy row; a four-piece crossing on the `nb-sys-dup2-t` pattern
- from:     none

### GAP-36 sixteen declared crossings have no lowering, and three capabilities have no constructor

- state:    open
- author:   unreviewed
- note:     none
- level:    arc
- about:    lib/ports/*.port against lib/lowering/tal/crossing-wraps.chiral
- claim:    `MAP.md` says a `.port` file mints the capability types a program crosses through, and `README.md` lists nine registries as the closed set of crossings
- measured: 2026-11-06. `sock-listen`, `sock-accept`, `poll2`, `sock-send-fd`, `time-mono`, `sleep-ms`, `env-open`, `env-view`, `env-close`, `adopt-pty`, `pty-read`, `pty-close`, `secret-seal`, `secret-reveal`, `secret-wipe` and `notify` have no row in the crossing table and no `prim2lib` row; a caller of `sock-listen` or `env-open` refuses with `extern does not lower`. `Clock`, `Timer` and `Env` have no constructor. The demos that use them (`prog/demo/tomodachi.chiral`, `duo`, `node-*`) have never run, and `e42_supervisor_accept.prog` sits in KNOWN_FAIL. `records/concurrency.md` CN-04 carries the measurement
- evidence: lib/lowering/tal/crossing-wraps.chiral:14-57; lib/lowering/tal/erase.chiral:111-125; lib/ports/clock.port:17-32; lib/ports/sock.port; lib/ports/pty.port; tools/test/run-tests.sh:163-173
- checked:  2026-11-06
- owner:    none. The clock is `records/author-calls.md:754`; listen and accept are `native-protocol`'s to claim; the `Secret` exits are `custody-executes`'s
- from:     none

### GAP-37 no probe splices one build's lowered output onto another build's source, the shape by which a Rocq checker trusted a serialized artifact

- state:    open
- author:   unreviewed
- note:     none
- level:    arc
- about:    the self-host fixpoint compare and what the seal (`E258`) carries; `docs/definitions/bug-classes.md:359` (M.d), `:372` (M.q)
- claim:    M.d: each artifact carries a derivation the trusted core re-checks step by step (`docs/definitions/bug-classes.md:359`). M.q: `ck-prog` runs on every shipping compile, and output is withheld on `tck-err` (`:372`).
- measured: **2026-11-06, unprobed.** Row 26 of `/tmp/claude-0/-workspace-chirality/294b32ac-ed81-436c-ae2b-3410918ebd27/scratchpad/research/REPORT.md`: `rocqchk` trusted a serialized VM bytecode segment, and a proof of `False` passed with no axioms (Rocq `dev/doc/critical-bugs.md#L1307` at `c85a4ab0`). The chirality shape is build X's lowered output spliced onto build Y's source, which a sound pipeline recompiles and refuses. The 2026-11-06 rule probes ranked it first among the shapes they did not run.
- evidence: `/tmp/claude-0/-workspace-chirality/294b32ac-ed81-436c-ae2b-3410918ebd27/scratchpad/research/REPORT.md` row 26; `records/findings.md` FD-152
- checked:  2026-11-06
- owner:    none
- from:     none

### GAP-38 no inventory of the content-addressed keys in the checker and the pin tooling, the surface by which F* proved `False` through a hash collision

- state:    open
- author:   unreviewed
- note:     none
- level:    arc
- about:    every equality the checker or the tooling decides by content hash; `tools/xlat/xlat.sh:97`, `:113`
- claim:    An equality by content hash holds only where the two contents are equal. `tools/xlat/xlat.sh:113` decides a pin current by comparing a source's `sha256` with its `.meta` line.
- measured: **2026-11-06, unprobed.** Row 22 of `/tmp/claude-0/-workspace-chirality/294b32ac-ed81-436c-ae2b-3410918ebd27/scratchpad/research/REPORT.md`: MD5 and syntax-hash collisions made distinct terms equal, and F* proved `False` (FStarLang/FStar #4585, #4562). The chirality shape is two distinct terms or sources with equal keys at each content-addressed site. Which sites exist in the checker was not enumerated. The pin tooling's one found here is `sha256` (`tools/xlat/xlat.sh:97`, `:113`).
- evidence: `/tmp/claude-0/-workspace-chirality/294b32ac-ed81-436c-ae2b-3410918ebd27/scratchpad/research/REPORT.md` row 22; `records/findings.md` FD-152; `tools/xlat/xlat.sh:97`, `:113`
- checked:  2026-11-06
- owner:    none
- from:     none

### GAP-39 nothing scans the emitted image at every byte offset for `0f 05`, and no built filter denies io_uring

- state:    open
- author:   unreviewed
- note:     none
- level:    arc
- about:    `manifest-offender`, `lib/lowering/compile-emit.chiral:260-264`; `ck-tiprog`, `:353`; `E77` (`docs/elements/ledger.md:200`); `docs/definitions/syscall-map.md:216-218`
- claim:    P1.b: on rung 1 the OS refuses any syscall the permitted set does not name (`docs/definitions/bug-classes.md:275`).
- measured: **2026-11-06, unprobed.** Row 39 of `/tmp/claude-0/-workspace-chirality/294b32ac-ed81-436c-ae2b-3410918ebd27/scratchpad/research/REPORT.md`: the NaCl validator allowed a call through memory that reached an embedded `syscall`. Row 56: io_uring performs file, network and exec work with no per-operation syscall. H8's `manifest-offender` reads the program's `TIFn` list (`compile-emit.chiral:260-264`) and H7's `ck-tiprog` reads the TAL image (`:353`). A grep of `lib/` and `tools/` for a byte-level `0f 05` scan found only the emitter's own comments in `compile-emit.chiral:74-125`. `E77`, the rung-1 seccomp filter, is `design` (`docs/elements/ledger.md:200`), so no built filter denies `io_uring_setup`, `io_uring_enter` or `io_uring_register` (425 to 427, `docs/definitions/syscall-map.md:216-218`).
- evidence: `/tmp/claude-0/-workspace-chirality/294b32ac-ed81-436c-ae2b-3410918ebd27/scratchpad/research/REPORT.md` rows 39 and 56; `records/findings.md` FD-152; `lib/lowering/compile-emit.chiral:260-264`, `:353`; `docs/elements/ledger.md:200`
- checked:  2026-11-06
- owner:    none. `syscall-custody/SC3` (`E77`) is the candidate for the filter
- from:     none

### GAP-40 a linear `Fd` live across a call that traps is unprobed, and no rule says a linear value is consumed on every exit

- state:    open
- author:   unreviewed
- note:     none
- level:    arc
- about:    the kernel's quantity check against the run-time trap paths: the divide guard's `ud2`, exit 132
- claim:    A value of a linear type is consumed exactly once.
- measured: **2026-11-06, unprobed.** Row 9 of `/tmp/claude-0/-workspace-chirality/294b32ac-ed81-436c-ae2b-3410918ebd27/scratchpad/research/REPORT.md`: an exception raised before a linear resource's consumer bypasses its release (Tweag, 2020-02-19; Borretti, linear types and exceptions). Division and modulo by zero check and trap at run time with exit 132, `(total)` included (the 2026-11-06 rule probes, E-F15 to E-F17). The chirality shape is an `Fd` held at 1 across a `/` whose divisor is 0, with the handle's close after it. No probe has run it.
- evidence: `/tmp/claude-0/-workspace-chirality/294b32ac-ed81-436c-ae2b-3410918ebd27/scratchpad/research/REPORT.md` row 9; `records/findings.md` FD-152
- checked:  2026-11-06
- owner:    none
- from:     none

### GAP-41 no probe sends each refusal fixture through every compile entry, the shape by which F* reported success on one path and failure on another

- state:    open
- author:   unreviewed
- note:     none
- level:    arc
- about:    the compile entries `bin/chirality check`, `compile`, `run` and the batch loader; `docs/definitions/bug-classes.md:373` (M.r)
- claim:    M.r: every compile, run, check and build generation goes through one checked entry (`docs/definitions/bug-classes.md:373`).
- measured: **2026-11-06, unprobed.** Row 23 of `/tmp/claude-0/-workspace-chirality/294b32ac-ed81-436c-ae2b-3410918ebd27/scratchpad/research/REPORT.md`: F* with `--n_cores > 1` reported success on a file that fails single-core (FStarLang/FStar #1538). The chirality shape is every `*_reject_*` fixture through `check`, `compile`, `run` and the batch loader, with the four verdicts compared.
- evidence: `/tmp/claude-0/-workspace-chirality/294b32ac-ed81-436c-ae2b-3410918ebd27/scratchpad/research/REPORT.md` row 23; `records/findings.md` FD-152
- checked:  2026-11-06
- owner:    none
- from:     none
