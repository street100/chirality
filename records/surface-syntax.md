---
node: records-surface-syntax
layer: navigation
related: [records/README, arcs/surface-syntax-arc, goals/readable-surface, goals/enforcement, bug-classes, status-ledger, index]
status: current
updated: 2026-10-01
---

# Surface syntax arc

Every row is a claim [[arcs/surface-syntax-arc]] makes, beside what was
measured against it. The prefix is `SS`. [[records/README]] fixes the six fields
and the rule that a row whose `checked:` date predates the last change to the
files it cites is unverified.

### SS-01 the stage-4 fork is ruled and the reader rules, source classes and five probes had no row

- state:    FIXED
- claim:    `docs/arcs/surface-syntax-arc.md` read four rows, `SY1` as an open fork blocked on `E38` and `E39`, `SY4` with its s-expression side golden until the author retires it, five requirements, and [[goals/readable-surface]] alone on its goal line
- measured: only the arc moves. The author ruled the fork 2026-10-01 at `records/author-calls.md:543`: raw s-expressions stay and a coder surface translates to raw and back. `.planning/SYNTAX-REWORK.md:213-267` reads FD-66 to FD-70 into eleven reader rules, none of which a row held. The eight source rows at `docs/definitions/bug-classes.md:429-436` name this arc as owner. Re-read at their sites: `MAX-DEPTH` at `lib/surface/sexp.chiral:44` is the only hit of `grep -n MAX-DEPTH -r lib`; `digits->i64` folds with no bound under the comment at `:128`; `esc-char` maps any unknown `\X` to `X` at `:179-186`; `paren-fix` at `:290-315` has no caller. 28 items disposed one per line in the arc's resume entry. RESCOPE: rows `SY5` to `SY12` open, `SY1` to `SY4` re-read, requirements 6 and 7 added, the count line reads twelve, and the goal line adds [[goals/enforcement]] condition 1. Two author calls hold no register row: the typed-text shape, which blocks `SY8`, and the required fields per kind of program, which gate `SY3`'s slots
- evidence: records/author-calls.md:543; .planning/SYNTAX-REWORK.md:213-267, :286-380; docs/definitions/bug-classes.md:429-436; records/lenses/problems.md PRB-102, PRB-103, PRB-104, PRB-108, PRB-109; records/findings.md FD-66 to FD-70; lib/surface/sexp.chiral:12-16, :44, :74-78, :118-133, :179-186, :194, :205, :220, :228, :240, :286, :290-315; docs/arcs/checker-core-arc.md:196-198; .planning/FILE-KIND-STRUCTURES.md:407-472; .planning/FORM-INVENTORY.md header
- checked:  2026-10-01
- element:  `surface-syntax/SY5` to `SY12`, state `open`, all `unminted`. `SY1` stays `open` and builds direct. The next stage is `element-design` on `SY2`, then `SY5`
