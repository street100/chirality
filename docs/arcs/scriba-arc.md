---
node: arc-scriba
layer: navigation
related: [arcs/README, goals/local-ai, records/baseline-alignment, elements/ledger, status-ledger, index]
status: current
updated: 2026-09-02
---

# Arc: the scriba cockpit

- goals: [[goals/local-ai]]
- reserved element block: the `S` namespace, which
  `docs/elements/ledger.md` gives its own letter under Referencing. Rows carry
  `S#` and this arc mints nothing in the `E` bands.
- build-state authority: [[status-ledger]]
- serial order and gates: `.planning/SCRIBA-PRIMITIVE-CHECKLIST.md`

Opened 2026-09-02 from `.planning/LOCAL-AI-ARC-REALIGNMENT.md` section 3B. This
is the half of [[goals/local-ai]] that needs no author call: the S namespace
already exists, so its rows can be scheduled today.

## Why this arc exists

Criterion 2 of [[goals/local-ai]] asks that every part of a run be authored,
composed, fired, watched and revised from `prog/scriba/`, with no step that
requires leaving the editor. The editor is 26 `.chiral` modules and 6 roots. The
cockpit surfaces have worked examples and SPECs: `S14` author, `S15` run-view,
`S16` compose, `S17` token streaming.

The tracked home is what was owed. `.planning/SCRIBA-PRIMITIVE-CHECKLIST.md`
numbers `S18` through `S32` with gates and a serial order, and it is the agent
tier. `docs/arcs/README.md` requires the arc file, and this is it.

## What was measured, 2026-09-02

`S18`, the `Scriba` state record, is **built**. `prog/scriba/editor-state.chiral`
defines `data Scriba` and the checklist's own row records the landing on
2026-08-23 with its measurements: 78 signatures, 367 argument sites over 318
lines, and nine threading shapes where the SPEC predicted one 11-parameter
thread.

The owed table in [[goals/local-ai]] and
`.planning/LOCAL-AI-ARC-REALIGNMENT.md` both carry `S18` as specced and unbuilt.
Both are stale. That measurement is `BA-43` in [[records/baseline-alignment]],
and S1 below is the repair.

## REQUIREMENTS

Done when all four hold.

1. **A run is driven end to end from the editor.** Author, compose, fire, watch,
   revise, with no step that leaves `prog/scriba/`. Observed by the `S14`,
   `S15`, `S16` and `S17` gates running against a live endpoint.
2. **A new surface adds a field to `Scriba`.** The parameter thread `S18`
   retired stays retired. Observed by the next surface's diff touching one
   record and its accessors.
3. **Authoring a config can save it.** `S14`'s SPEC defers write-back to E146,
   which is unbuilt, so a config authored in scriba is read-only today.
   Observed by writing one and reading it back.
4. **Every row this arc holds has a state here.** The checklist is the agent
   tier and dies with a worktree copy; the states a second reader needs live in
   this file. Observed by comparing the two.

## Roster

The checklist holds the full order. This file holds the rows in flight and their
states.

| row | what | group | kind | origin | req | state | element |
|---|---|---|---|---|---|---|---|
| `scriba/S1` | correct the two documents that carry `S18` as unbuilt. not started. `BA-43` holds the measurement | record | decision | new | 4 | open | `S18` |
| `scriba/S2` | buffer list and switching, with the `chat` slot retiring into it. not started. Gated on D-S3 in the checklist | buffers | primitive | new | 2 | open | `S19` |
| `scriba/S3` | buffer-local state for an empty port set. not started. Gated on `S19` | buffers | primitive | new | 2 | open | `S20` |
| `scriba/S4` | split the orchestrator into its own node, so the editor stops holding network authority. not started. The checklist measures 87 network references in the editor's blob | authority | primitive | new | 1 | open | `S20b` |
| `scriba/S5` | the `:` command registry as data. not started. Gated on `S19` | commands | primitive | new | 2 | open | `S21` |
| `scriba/S6` | init-file load. blocked. `init-loader.chiral` returns a default stub, and the row is gated on E132, runtime dynamic loading, which is unbuilt | config | law | new | 3 | open | `S11` |
| `scriba/S7` | the puffer ring: open, list and switch puffers, the `pufs` field as `Scriba`'s twelfth. built 2026-11-07 ahead of design, under S2's scope; the `chat` slot has not retired into it, so S2 stays open | buffers | primitive | new | 2 | direct | unminted |
| `scriba/S8` | s-expression editing in `sexp.chiral`: form motions, enclosing-form selection, newline indent, electric close, reindent. built 2026-11-07 ahead of design; `va(`, `vi(` and the other Visual text objects added 2026-11-08 through `pending-textobj` | editing | primitive | new | 2 | direct | unminted |
| `scriba/S9` | the chirality mode's renderer and 256-colour faces in `chiral-mode.chiral` and `render.chiral`. built 2026-11-07 ahead of design. PRB-157 fixed 2026-11-08: each mode draws with its own face set. The dead demo renderer in `init-loader.chiral` was removed 2026-11-08 | rendering | primitive | new | 2 | direct | unminted |
| `scriba/S10` | the keybind sheet in `help.chiral`, and `:e`, `:saveas` with errno messages in `file-io.chiral`. built 2026-11-07 ahead of design | commands | primitive | new | 2 | direct | unminted |
| `scriba/S12` | vim motions filled in 2026-11-08: `{` `}` `D` `X` in Normal, `x` `%` `G` `{` `}` `o` in Visual, and charwise Visual's `y` `d` `x` `c` made inclusive as the region is drawn, which they were not. Gate: `tools/scriba-edit-smoke/scriba-motion-smoke.py`, 21 checks | editing | primitive | new | 2 | direct | unminted |
| `scriba/S11` | window splits, stacked: `C-w s j k w o c q`, `:sp`, `:only`, `:close`, and `:q` closing a window on a split screen. Built 2026-11-08 as `Scriba`'s thirteenth field, `wl`, a `WinLayout` of windows above and below the active one; sc-dims is the active window's share, and the terminal's scroll region with origin mode puts every row the editor addresses inside it. Gate: `tools/scriba-edit-smoke/scriba-window-smoke.py`, 15 checks. Owed: side-by-side `:vsplit`, which needs per-column clipping the tree walk does not do | buffers | primitive | new | 2 | direct | unminted |

The local id and the `S#` stay paired for the life of the row, which is the
invariant `docs/decisions/decision-work-ids.md` carries.

### Coverage

Every requirement is served: 1 by S4, 2 by S2, S3, S5, S7 to S12, 3 by S6, 4
by S1. Every row serves one, and every `origin` is `new`. `S6` is blocked on
E132, which its own cell records. S7 to S10 and S12 were built before any design, so
they hold no `S#` until a design run takes each one up. Their gates are the pty
smokes in `tools/scriba-edit-smoke/` and `prog/scriba/samples/sexp_test.prog`.

## Resume state

**Where a session picks up.** `scriba/S1`, the two stale documents, then
`scriba/S2`. S2 is the checklist's own next row and it is unblocked.

**What blocks the arc.** Requirement 1 needs a live endpoint, which is
[[arcs/transport-arc]]'s T2. The two arcs serve one goal and this dependency is
the seam between them. Requirement 3 waits on E146, which has no arc and no
schedule.

**A trap already recorded.** The `S18` gate walked about 12 of 79 defs and
touched none of the manas, catalog, runview or chat defs, because those need a
live endpoint. A green S-series gate is therefore a claim about the editor's own
state and says little about a run.

### Rows opened by the guard audit, 2026-11-18

`E314` step 5 read every producer of an offset the cursor slices read
(`docs/elements/specs/E314-guard-audit-SPEC.md` §3 step 5; the reading is in
`records/bounds-census.md`). Two producers break `0 <= off <= len text`, and the
one `prog/scriba` repair the SPEC names was held for this lane. The sites resting
on each stay C3 in `tools/bounds-census/census.tsv` with the row as owner, and
`E176` step 3 waits on all three. No `prog/scriba` file was edited.

| row | what | group | kind | origin | req | state | element |
|---|---|---|---|---|---|---|---|
| `scriba/S13` | `region-between` (`prog/scriba/mark-region.chiral:106-123`) slices the mark's snapshot text at point's offset in the current text. A mark set at offset 0 of an empty buffer, then `abc` inserted and the region taken, slices `""` from 0 to 3. Sites: `mark-region.chiral:115`, `:121` | marks | law | new | 2 | open | unminted |
| `scriba/S14` | the named-mark jump `` `{c} `` (`prog/scriba/command-loop.chiral:573-575`) puts the point at the offset `m{c}` stored (`:567`, `kill-ring.chiral:115-119`), which no edit moves. `ma` at offset 5 of `hello world`, `dd`, then `` `a `` leaves the point at 5 in an empty text, and the next insert slices `""` from 0 to 5. Every slice that reads the point's offset rests on it: the 20 other scriba cursor sites and `lib/protocol/render.chiral:712`, 21 C3 rows | marks | law | new | 2 | open | unminted |
| `scriba/S15` | `str-trunc` (`prog/scriba/command-loop.chiral:473-477`) slices `(str-sub s 0 n)` with `n = cols - 1`, so a terminal below one column reads `n < 0`. The repair `E314` specified, `(<i n 0)` answering `""` first, was held because `prog/scriba` carries another lane's uncommitted edits | render | law | new | 2 | open | unminted |
| `scriba/S16` | rename the editor's `Mark` (`prog/scriba/mark-region.chiral:20`, `mark-at`) and `MarkRing` to a name about the saved cursor position, since `mark` is shrednet's primitive (`docs/arcs/shrednet-arc.md` `SN41`) and the author ruled 2026-11-18 that a short name is reserved for a super primitive while program-level types take specific ones. Names ruled 2026-11-18 by the author: `CursorAnchor` and `CursorAnchorRing`. Ten references outside the file, in `prog/scriba/init-loader.chiral` and the file itself | marks | decision | connect | 4 | open | `unminted` |
| `scriba/S17` | scriba mints its capabilities under `docs/decisions/decision-capability-model.md`: canvas, region and document capabilities as types scriba's modules own, facets that narrow them (a region of a canvas, a read-only view of a document), and revocation through `enforcement/N89`. **Blocking condition**: `enforcement/N57` | marks | decision | new | 4 | open | `unminted` |
