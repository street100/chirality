# wip-2026-11-23: shrednet and geometry lanes, paused by the author

Paused 2026-11-23 on the author's word ("pause work sub running low").

| file | what it is | resume by |
|---|---|---|
| `e357-admit-partial.diff` | the stopped E357 SPEC revisit, in-place edits only (50 lines), carrying SN-79 (DialedSock arms), `records/author-calls.md:836` (a) (AcceptedSock) and `:838` (a) (bus view cap, per-uid share, silent-view timeout); its §21/§22 were not yet written | re-dispatch the revisit from E357's SPEC at HEAD; this diff is a reference, not a patch to apply blind |

Not here because it is safe elsewhere:
- E418 is built and committed on branch `e418-build` (worktree `.claude/worktrees/e418-build`, rebased onto master `2ebd1aab`); its suite at that head was stopped before it finished. Landing: re-run the suite there through `tools/contain/remote.sh`, then cherry-pick onto master.
- The GE3 DESIGN audit was stopped before any edit; re-dispatch it on `docs/arcs/parts/geometry-GE3.md` (committed `d3e43899`), including the owed PRB-95 amendment.
