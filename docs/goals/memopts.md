---
node: goal-memopts
layer: navigation
related: [goals/README, goals/self-hosting, goals/emitted-speed, goals/local-ai, goals/enforcement, arcs/memory-discipline-arc, arcs/emitted-speed-arc, arcs/checker-core-arc, arcs/lowering-and-emit-arc, benchmarks/chacha20-gcc-control, bug-classes, status-ledger, index]
status: current
updated: 2026-11-22
---

# Goal: the memopts track's share of four standing goals, built

## The claim, and where the project makes it

Opened 2026-11-22 at the author's request, in session, verbatim: *"create goal
memopts and list its reqs as these parts of those goals?"*. The goal is a
derivation. Conditions 1 to 9 are each a part of a condition a standing goal
already states, so they claim nothing [[goals/self-hosting]],
[[goals/emitted-speed]], [[goals/local-ai]] and [[goals/enforcement]] do not
claim, and carry no observation of their own. Conditions 10 to 12 are the
goal's own, ruled (a) by the author at `records/author-calls.md:824` on
2026-11-22: each scopes one arc requirement no parent condition carries to the
track's rows at it, and its observation is that requirement's own.
⚑ *This read "Each condition below is a part of a condition a standing goal
already states ... and it carries no observation of its own" until `:824`.*

- `.planning/DISPATCH-QUEUE.md:260`, the order within phase 1, refined by the
  author 2026-10-03, verbatim: *"also the order to clarify is gates assurance
  features devel and integrate, then bug classes, then raw form cleanup, then
  optimizations beyond what we placed directly in enforcement, then crypto, then
  phase 2 can be fleshed out"*. The memopts list at `:989` is drawn from that
  order's steps 2 and 4.
- `.planning/DISPATCH-QUEUE.md:1264`, the performance wave's six items, the
  author 2026-11-08, verbatim: *"pick 6 items total to build. idc from what.
  Whatever is going to do the highest value amount of optimization is all the
  concern. Our mem handling is most the reason we're 70x."* The figure measured
  that day is ChaCha20's block at 69.7x the `gcc -O2` block, band 60.2x to 73.9x
  (`docs/benchmarks/chacha20-gcc-control.md:22-24`).
- `records/author-calls.md:784`, ruled 2026-11-18 on whether shrednet waits on
  crypto, verbatim: *"crypto needs memopts and i need this stuff so we need to
  build what we can"*. [[goals/own-web]] carries the same words at `:120-121`.
- The queue's memopts blocks hold the track's rows: `.planning/DISPATCH-QUEUE.md:987`,
  `:1087`, `:1159`, `:1298`, `:1402`, `:1563` and `:1636`, with the performance
  wave at `:1262` and the claim blocks of session 294b32ac at `:1097`, `:1125`
  and `:1181`.

## The shape condition

The author's request fixes the shape: the conditions are parts of other goals'
conditions, save the memopts-only conditions the author's ruling at
`records/author-calls.md:824` admits for track work no parent condition
carries. Three consequences, each checkable.

1. **Every condition cites one parent condition at file and line, and the arc
   whose goals line carries it, or says it is memopts's own, ruled at `:824`,
   and cites the arc requirement it scopes at file and line.** Conditions 1 to
   9 take the first form and 10 to 12 the second. Observed by opening the
   citations.
2. **A condition's observation is its parent's, or for a memopts-only
   condition its arc requirement's own, scoped to the rows it names.** No
   condition states a test in its own words. An amendment to a parent condition
   or to a cited requirement moves the condition here with it, and is a
   `revisit` trigger for this file.
3. **A track row whose requirement neither a parent condition nor a
   memopts-only condition carries is counted under §Honest limits.** It enters
   no condition until a ruling places it. `:824` placed checker-core
   requirement 3, lowering-and-emit requirement 4 and emitted-speed
   requirements 2, 4 and 7, and no other.

⚑ *Consequence 3 read "A track row whose requirement no parent condition
carries is counted under §Honest limits. It enters no condition." until `:824`
ruled (a) on 2026-11-22.*

## What done means

**The track's rows.** A row belongs to the track when a memopts block or the
performance wave names it, or a design run under one opened it. Per arc:
[[arcs/memory-discipline-arc]] `M1` to `M17`; [[arcs/emitted-speed-arc]] `X1`
to `X24`; [[arcs/checker-core-arc]] `CK36` to `CK60`, `CK62` and `CK63`;
[[arcs/lowering-and-emit-arc]] `LE37` to `LE48`, `LE50` to `LE62`, `LE64` to
`LE68` and `LE70` to `LE78`. That is 107 rows carrying 77 elements, counted from
the four rosters 2026-11-22. Left out: `LE49` (the guard set, opened in the hole
track's block at `.planning/DISPATCH-QUEUE.md:1470`), `LE63` (retired), `LE69`
(opened from `shrednet/SN42`), `LE79` to `LE93` (the 2026-11-22 lowering
inventory under the direction at the end of [[arcs/lowering-and-emit-arc]]),
`M18`, and the punch track's `CK32` to `CK35` and `LE36`.

1. **[[goals/self-hosting]] condition 4 (`docs/goals/self-hosting.md:52-70`),
   over the track's checker-core and lowering rows at the requirements that
   carry it.** Checker-core requirements 1, 2 and 6
   (`docs/arcs/checker-core-arc.md:11-14`): `CK50`, `CK51`, `CK52`, `CK62`,
   `CK63`. Lowering-and-emit requirements 1, 2 and 3
   (`docs/arcs/lowering-and-emit-arc.md:11-14`): `LE40` to `LE48`, `LE70`,
   `LE74`. Observed by the parent's observations (a) and (b) over the modules
   and roots these rows' elements name. [[arcs/checker-core-arc]],
   [[arcs/lowering-and-emit-arc]].
2. **[[goals/self-hosting]] condition 5 (`docs/goals/self-hosting.md:71-83`),
   over the elements on the track's checker-core and lowering rows**, 19 and 28
   of them, the two arcs whose goals lines take the condition
   (`docs/arcs/checker-core-arc.md:11`, `docs/arcs/lowering-and-emit-arc.md:11`).
   Observed by the parent's lens rung, with none of the 47 among the unhomed.
   [[arcs/checker-core-arc]], [[arcs/lowering-and-emit-arc]].
3. **[[goals/emitted-speed]] condition 1 (`docs/goals/emitted-speed.md:52-63`),
   over the rows at the arc's requirement 3**: `X5` (`E281`) and `X19` (`E301`),
   the requirement the parent names for `X5` at `:60`. Observed by the
   parent's document, read for the figure `E281`'s mode writes.
   [[arcs/emitted-speed-arc]] (`docs/arcs/emitted-speed-arc.md:11-15`).
4. **[[goals/emitted-speed]] condition 2 (`docs/goals/emitted-speed.md:65-77`),
   over the product rows**: `X1`, which the parent names at `:76-77`; the
   requirement 1 rows `X2`, `X3`, `X13`, `X20`, `X23`, `X24`; and `X14` at
   requirement 8, whose text is condition 2's claim off the round subject
   (`docs/arcs/emitted-speed-arc.md:322`). Observed by the parent's
   `tools/bench/crypto-kernel.sh alloc` reading. [[arcs/emitted-speed-arc]].
5. **[[goals/emitted-speed]] condition 4 (`docs/goals/emitted-speed.md:92-104`),
   over the track's lowering rows at requirement 7**: `LE53` (`E340`) and
   `LE67` (`E362`), the share `docs/arcs/lowering-and-emit-arc.md:21-36` takes
   over `bin/chirality-bin`. Observed by the parent's gate row once its budget
   is stated (`:99-102`). [[arcs/lowering-and-emit-arc]].
6. **[[goals/emitted-speed]] condition 6 (`docs/goals/emitted-speed.md:115-153`),
   over `X7`, `X8` and `X9`**, the rows the parent names at `:144`. Observed by
   the parent's two halves. [[arcs/emitted-speed-arc]].
7. **[[goals/local-ai]] condition 1 (`docs/goals/local-ai.md:48-57`), over the
   allocation that run has to survive**, the share the parent gives
   [[arcs/memory-discipline-arc]] at `:56-57`: `M1` to `M17`. Observed by the
   parent's phase, read for the allocation half. [[arcs/memory-discipline-arc]]
   (`docs/arcs/memory-discipline-arc.md:11-13`).
8. **[[goals/enforcement]] condition 1 (`docs/goals/enforcement.md:27-39`),
   over the [[bug-classes]] rows whose owner cell names a track row**:
   `docs/definitions/bug-classes.md:53`, `:54`, `:56`, `:74`, `:115`, `:470`,
   `:472` and `:474` (memory-discipline rows), `:449` (`checker-core/CK41`), and
   `:473`, whose owner reads unrostered and suggests memory-discipline beside
   `M8`. Observed by the parent's reading of each row's cells, or of its `next`
   and `owner` cells. [[arcs/memory-discipline-arc]]
   (`docs/arcs/memory-discipline-arc.md:14-17`), [[arcs/checker-core-arc]]
   (`docs/arcs/checker-core-arc.md:18-20`).
9. **[[goals/enforcement]] condition 2 (`docs/goals/enforcement.md:40-45`),
   over the track's lowering rows at requirement 8**: `LE37`, `LE38`, `LE39`,
   `LE50`, `LE57`, `LE60`, `LE61`, `LE62`, `LE73`, the share
   `docs/arcs/lowering-and-emit-arc.md:37-41` takes. Observed by the parent's
   cell J over the refusals these rows' elements carry.
   [[arcs/lowering-and-emit-arc]].
10. **Every rule the track's checker-core rows at requirement 3 record as
    refusing refuses every case it claims to refuse.** Memopts's own, ruled at
    `records/author-calls.md:824`. It scopes checker-core requirement 3
    (`docs/arcs/checker-core-arc.md:155-159`) to 21 rows: `CK36` to `CK40`,
    `CK42` to `CK49` and `CK53` to `CK60`. `CK41` sits at the same requirement
    and is left to condition 8 through `docs/definitions/bug-classes.md:449`.
    Observed by the requirement's own observable, "running the case against
    `bin/chirality check`" (`:156`), over each case these rows' elements
    claim. [[arcs/checker-core-arc]].
11. **Every state claim over an element on the track's lowering rows at
    requirement 4 names code that says what the claim says.** Memopts's own,
    ruled at `records/author-calls.md:824`. It scopes lowering-and-emit
    requirement 4 (`docs/arcs/lowering-and-emit-arc.md:204-212`) to 17 rows,
    the placement and bounds work: `LE51`, `LE52`, `LE54` to `LE56`, `LE58`,
    `LE59`, `LE64` to `LE66`, `LE68`, `LE71`, `LE72` and `LE75` to `LE78`.
    Observed by the requirement's own observable, "opening each cited span and
    reading it" (`:205`), over the claims these rows' elements make.
    [[arcs/lowering-and-emit-arc]].
12. **Every track row on emitted-speed at requirements 2, 4 and 7 alone meets
    them: its transformation graded alone, what the work bought measured on
    this tree's terms, and what it did read out of the emitted code.**
    Memopts's own, ruled at
    `records/author-calls.md:824`. It scopes three requirements of
    [[arcs/emitted-speed-arc]] to 11 rows that carry no other requirement:
    requirement 2 (`docs/arcs/emitted-speed-arc.md:261-266`) over `X4`, `X10`,
    `X11`, `X16`, `X21` and `X22`; requirement 4 (`:274-280`) over `X6`; and
    requirement 7 (`:304-321`) over `X10`, `X11`, `X12`, `X15` to `X18` and
    `X22`. Observed by each requirement's own observable over its rows:
    requirement 2's grade, green suite, re-pinned census and fixpoint
    (`:262-266`); requirement 4's dated baseline and re-run (`:274-280`);
    requirement 7's two halves (`:306-312`), a measurement that "cannot say
    whether it passed" (`:321`). [[arcs/emitted-speed-arc]].

## Arcs

[[arcs/memory-discipline-arc]], [[arcs/emitted-speed-arc]],
[[arcs/checker-core-arc]] and [[arcs/lowering-and-emit-arc]]. Each serves this
goal through the parent conditions its own goals line names, cited per condition
above, and three of them through a requirement no parent condition carries:
[[arcs/checker-core-arc]] requirement 3 for condition 10,
[[arcs/lowering-and-emit-arc]] requirement 4 for condition 11 and
[[arcs/emitted-speed-arc]] requirements 2, 4 and 7 for condition 12. None of
the four names this goal. The anchor each holds for conditions 1 to 9 is the
parent condition, and for 10 to 12 the requirement itself, by
`records/author-calls.md:824`.

This section carries no element rows and no roster.

## State

Measured 2026-11-22. Of the 77 elements on the track's rows, 20 read `built` in
`docs/elements/ledger.md`, one is superseded (`E306`) and 56 are unbuilt:
memory-discipline 4 of 12, emitted-speed 7 of 18, checker-core 5 of 19,
lowering-and-emit 4 of 28.

| condition | built on its part | what its observation reads today |
|---|---|---|
| 1 | `E310` (Phase 112, `tools/test/run-tests.sh:440`), `E322` (Phase 122, `:431`); 11 elements unbuilt | (b) holds for both built roots. (a) is unmeasured in this pass |
| 2 | `E275`, `E276`, `E277`, `E278`, `E279`, `E310`, `E322`, `E362`, `E364` | each of the 47 was read off a roster row, so none is unhomed. The rung reads 344 of 376 tree-wide (`python3 tools/lens/lens.py chain`) |
| 3 | `E281` | `docs/benchmarks/chacha20-gcc-control.md` names binary `c529ea96`, 2,044,280 B, host and date 2026-11-08 (`:32-35`). The shipping binary is `91c41919`, 2,232,703 B, so the figure no longer names it. `X19` is specced |
| 4 | `E265`, `E263`, `E266` | not re-read since those landed. `Q4`'s cell is `E264`'s to remove (`.planning/DISPATCH-QUEUE.md:1269`), and `E264` is unbuilt |
| 5 | `E362` | the self-compile's peak fell from 683-686 MB to 595-597 MB (`.planning/DISPATCH-QUEUE.md:1847`). No gate row exists, since the budget is owed |
| 6 | `E189`, `E284` | the first half runs as Phase 79 (`tools/test/run-tests.sh:422`). `X8` is closed by `docs/decisions/decision-rotate-surface.md`. The second half's 38 bucket C rows are uncounted in this pass |
| 7 | `E81`, `E255`, `E258`, `E259` | no phase runs the pipeline: `prapanca`, `orchestr` and `RunManifest` occur in `tools/test/run-tests.sh` only in the comment at `:177-178`, so the half has nothing to read |
| 8 | `E277` for `:449` | `:53` is ENFORCED for binders and IMPLEMENTED for fields; `:54`, `:56` and `:115` read rung none; `:74` reads DESIGNED; `:473`'s unrostered owner is a hole by the parent's own rule |
| 9 | `E364` | `E283`, `E316`, `E323`, `E325`, `E327` specced; `LE38`, `LE39` open |
| 10 | `E275`, `E276`, `E278`, `E279` of 14 elements; `CK45`, `CK59`, `CK60` open, `CK55` to `CK57` designed, `CK58` closed | not re-run in this pass. The requirement's two failing probes date from 2026-09-18 (`docs/arcs/checker-core-arc.md:157-159`) |
| 11 | none of 11 elements; `LE56`, `LE65` designed, `LE75` open, `LE59`, `LE66` and `LE77` closed | no element is built, so no span these rows' claims cite names code yet |
| 12 | `E282` of 9 elements, `E306` superseded | requirement 2: no row under it is built, so no grade exists. Requirement 4: the baseline is `docs/benchmarks/crypto-kernel-allocation.md` §4 (`E282`, 2026-11-08); the re-run is owed while `E264` is unbuilt. Requirement 7: `lib/lowering/compile-back.chiral:254` still runs `fold` alone |

## Honest limits

- **Track rows outside the four arcs sit outside this goal.**
  `enforcement/N30` (`E38`), `N56`, `N68` (`E257`, built), `N72` (`E285`),
  `errors-as-values/EV19`, and `text-tools/P2` to `P8` with `A2` from `:653`'s
  items (`.planning/DISPATCH-QUEUE.md:1191`).
- **No ratio and no budget exist to reach.** Condition 3's parent owes its
  ratio (`docs/goals/emitted-speed.md:61-63`) and condition 5's owes its budget
  (`:99-102`), so the 69.7x is a measurement against nothing. Condition 12's
  requirement 7 half states no ratio either, so it reads a measurement that
  cannot pass or fail (`docs/arcs/emitted-speed-arc.md:313-321`).
- **Summaries that disagree with the tree.** Roster cells `CK42` and `CK43`
  read `specced` (`docs/arcs/checker-core-arc.md:660-661`) while `E278` and
  `E279` read `built` (`docs/elements/ledger.md:531-532`).
  `docs/arcs/memory-discipline-arc.md:16-17` cites [[bug-classes]] `:45`, `:66`
  and `:48`, which now fall outside the memory rows listed in condition 8. The
  parent's State says a `gcc -O2` ChaCha20 run was never made
  (`docs/goals/emitted-speed.md:237`), which
  `docs/benchmarks/chacha20-gcc-control.md` measured 2026-11-08.
