---
node: records-tool-authority
layer: navigation
related: [records/README, arcs/tool-authority-arc, goals/coding-agent, goals/enforcement, bug-classes, status-ledger, index]
status: current
updated: 2026-10-01
---

# Tool authority arc

Every row is a claim [[arcs/tool-authority-arc]] makes, beside what was measured
against it. The prefix is `TA`. [[records/README]] fixes the six fields and the
rule that a row whose `checked:` date predates the last change to the files it
cites is unverified.

### TA-01 the full-enforcement cascade names a mint rule and a registry rule this roster held only in part

- state:    FIXED
- claim:    `docs/arcs/tool-authority-arc.md` read twelve rows serving [[goals/coding-agent]] condition 1 alone, `TA6` as the only row touching how an `Fd` is minted, `TA12` as a check over five naming crossings in 21 files of which 12 declare one, `TA1` as five out-of-floor `openat` declarations, and no row for `run-filter`
- measured: only the arc moves. Re-run 2026-10-01 with `bin/chirality check`: two `adopt-fd` over one `open-rw` result, each consumed by `fd-close`, checks OK, so one descriptor yields two linear `Fd`s and closes twice. 24 files outside `lib/ports/` declare an `extern`, 13 of them a naming crossing; 20 declare 67 crossings that name nothing, 35 in `lib/prelude/prelude.chiral`. `prog/shape-census.prog:58` is a sixth `openat` declaration, landed `4e9649f` 2026-09-29. `run-filter` (`lib/runtime/proc.chiral:133-148`) reads no `input`, its `child` carries no stdin (`:32-33`), and nothing calls it. Against queue row FE6's first half, [[bug-classes]] owner cells `:56`, `:58`, `:66`, `:104`, `:105`, `:393`, `:394` and `:395`, item 27 of the enforcement arc's 2026-10-01 resume entry and items 12 and 14 of the checker-core arc's, 13 items disposed one per line in the arc's resume entry. RESCOPE: rows `TA13` to `TA16` open, `TA12` widens to every crossing, `TA1` is corrected to six, the count line reads sixteen, and the goal line adds [[goals/enforcement]] condition 1. Requirements 1, 3 and 6 are owed text that reaches the new rows
- evidence: .planning/DISPATCH-QUEUE.md:118; docs/definitions/bug-classes.md:56, :58, :66, :104, :105, :393, :394, :395; docs/arcs/enforcement-arc.md:679; docs/arcs/parts/enforcement-N10.md:353; docs/arcs/checker-core-arc.md resume entry 2026-10-01 items 12, 14; lib/ports/fd.port:25-36; lib/ports/file.port:9-15; lib/module/loader.chiral:295, :484-491; lib/runtime/proc.chiral:32-33, :133-148; prog/shape-census.prog:58; prog/shilpa/tools-fs.chiral:32; prog/scriba/file-io.chiral:37
- checked:  2026-10-01
- element:  `tool-authority/TA13` to `TA16`, state `open`, `unminted`. The next stage is `element-design` on `TA14`
