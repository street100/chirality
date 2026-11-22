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
derivation. Each condition below is a part of a condition a standing goal
already states, so it claims nothing [[goals/self-hosting]],
[[goals/emitted-speed]], [[goals/local-ai]] and [[goals/enforcement]] do not
claim, and it carries no observation of its own.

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
conditions. Three consequences, each checkable.

1. **Every condition cites one parent condition at file and line, and the arc
   whose goals line carries it.** Observed by opening both citations.
2. **A condition's observation is its parent's, scoped to the rows it names.**
   No condition states a test in its own words. An amendment to a parent
   condition moves the condition here with it, and is a `revisit` trigger for
   this file.
3. **A track row whose requirement no parent condition carries is counted under
   §Honest limits.** It enters no condition.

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

## Arcs

[[arcs/memory-discipline-arc]], [[arcs/emitted-speed-arc]],
[[arcs/checker-core-arc]] and [[arcs/lowering-and-emit-arc]]. Each serves this
goal through the parent conditions its own goals line names, cited per condition
above. None of the four names this goal, and the anchor each one holds is the
parent condition.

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

## Honest limits

- **Track rows that no parent condition carries.** Checker-core requirement 3
  holds 22 track rows (`CK36` to `CK49`, `CK53` to `CK60`), and the arc names
  condition 4 for requirements 1, 2 and 6 alone
  (`docs/arcs/checker-core-arc.md:11-14`). `CK41` reaches a parent through
  `docs/definitions/bug-classes.md:449`. The other 21, four of them built
  (`E275`, `E276`, `E278`, `E279`), each claim that a rule refuses every case it
  claims, and no parent condition carries that claim. Queue line MO51
  (`.planning/DISPATCH-QUEUE.md:1053`) recorded the mismatch.
- **Lowering requirement 4 holds 17 track rows** (`LE51`, `LE52`, `LE54` to
  `LE56`, `LE58`, `LE59`, `LE64` to `LE66`, `LE68`, `LE71`, `LE72`, `LE75` to
  `LE78`): the placement and bounds work. The arc's goals lines name no
  condition for requirement 4 (`docs/arcs/lowering-and-emit-arc.md:11-41`).
- **Emitted-speed requirements 2, 4 and 7 hold 11 track rows with no other
  requirement** (`X4`, `X6`, `X10`, `X11`, `X12`, `X15` to `X18`, `X21`,
  `X22`): pass grading, the residual tracer, inlining, sharing, join points and
  contification. Neither the arc's goals line nor the parent's conditions
  assign those requirements to a condition. The nearest parent is
  [[goals/emitted-speed]] condition 3, the nine enablers, unopened
  (`docs/goals/emitted-speed.md:79-91`).
- **Track rows outside the four arcs sit outside this goal.**
  `enforcement/N30` (`E38`), `N56`, `N68` (`E257`, built), `N72` (`E285`),
  `errors-as-values/EV19`, and `text-tools/P2` to `P8` with `A2` from `:653`'s
  items (`.planning/DISPATCH-QUEUE.md:1191`).
- **No ratio and no budget exist to reach.** Condition 3's parent owes its
  ratio (`docs/goals/emitted-speed.md:61-63`) and condition 5's owes its budget
  (`:99-102`), so the 69.7x is a measurement against nothing.
- **Summaries that disagree with the tree.** Roster cells `CK42` and `CK43`
  read `specced` (`docs/arcs/checker-core-arc.md:660-661`) while `E278` and
  `E279` read `built` (`docs/elements/ledger.md:531-532`).
  `docs/arcs/memory-discipline-arc.md:16-17` cites [[bug-classes]] `:45`, `:66`
  and `:48`, which now fall outside the memory rows listed in condition 8. The
  parent's State says a `gcc -O2` ChaCha20 run was never made
  (`docs/goals/emitted-speed.md:237`), which
  `docs/benchmarks/chacha20-gcc-control.md` measured 2026-11-08.
