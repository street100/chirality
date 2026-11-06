---
node: records-tool-authority
layer: navigation
related: [records/README, arcs/tool-authority-arc, goals/coding-agent, goals/enforcement, bug-classes, status-ledger, index]
status: current
updated: 2026-10-05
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
- evidence: .planning/DISPATCH-QUEUE.md:118; docs/definitions/bug-classes.md:56, :58, :66, :104, :105, :393, :394, :395; docs/arcs/enforcement-arc.md:693; docs/arcs/parts/enforcement-N10.md:353; docs/arcs/checker-core-arc.md resume entry 2026-10-01 items 12, 14; lib/ports/fd.port:25-36; lib/ports/file.port:9-15; lib/module/loader.chiral:295, :484-491; lib/runtime/proc.chiral:32-33, :133-148; prog/shape-census.prog:58; prog/shilpa/tools-fs.chiral:32; prog/scriba/file-io.chiral:37
- checked:  2026-10-01
- element:  `tool-authority/TA13` to `TA16`, state `open`, `unminted`. The next stage is `element-design` on `TA14`

### TA-02 the `E240` mint names the read-only open `open-ro`, so the arc's "nothing under `lib/lowering/` moves" fails, and `:731`'s containment clause opens as `TA17`

- state:    FIXED
- claim:    `docs/arcs/tool-authority-arc.md`'s `TA1` row read `openat` placed in `lib/ports/file.port` under its own name, with *"nothing under `lib/lowering/` moves"* drawn from the routing at `lib/lowering/tal/crossing-wraps.chiral:20`. Requirement 1 counted six files and omitted `prog/shape-census.prog:58`; `TA3`, `TA4`, `TA9`, `TA13`, requirement 2 and the G1 and G2 rows named the crossing `openat` or `nb-sys-openat`; `TA4` counted five call sites. No row held the containment clause of `records/author-calls.md:731`
- measured: **AMEND**, the arc's side moved. Trigger: the `E240` mint (`c03033c`) and its design's Q2 (`docs/arcs/parts/tool-authority-TA1.md` §5), which chose `open-ro` with wrapper `nb-sys-open-ro`. That rename moves `crossing-wraps.chiral:20`, `sys.chiral:30-31`, `:648` and `:1343`, and `target-linux.manifest:46` (SPEC step 1), so the row's inference held under the old name only. The flag constant at `sys.chiral:34` and `AT_FDCWD` at `:33` stay. `grep -rln 'extern openat\|extern raw-proc-spawn' lib prog tools` returns eight files, six `openat` and two `raw-proc-spawn` (`lib/runtime/proc.chiral:110`, `prog/shilpa/turn.chiral:46`). The read-only open has 11 call sites in 8 files (SPEC `:70`). Corrected in place, each marked `⚑`: `TA1`'s cell, requirement 1's grep and list, requirement 2, `TA3`, `TA4`, `TA9`, `TA13`, the G1 and G2 rows; `TA2`'s name is untouched. Second item, from [[records/enforcement-arc]] EN-56: `:731`'s second clause, a child's process tree as a linear resource the runner owns, fits requirement 4, a child's reach stated at the call (`:172-175`), and serves no other arc's requirement better (EN-56 read enforcement's seven and concurrency's requirement 3). It opens as `TA17`, G4, kind `primitive`, origin `new`, req 4, state `open`, `unminted`, consumer `enforcement/N52`'s `cgroup.kill`. Prior art: FD-124 pins the naming fork (Go `os.Open`, Rust `File::open`, CPython `os.open`, WASI `path_open`, Capsicum), and no pinned source bounds authority by which open a module names; the tree's own ground is `lib/ports/file.port:3-7`. For `TA17`, FD-100 and FD-114 pin the Linux mechanisms, and FreeBSD `pdfork(2)` and the Windows job object stay unpinned, a `research` run owed before its design. Prose-lint: 8 hits before and 8 after on the arc, 0 before and 0 after on this file
- evidence: docs/arcs/parts/tool-authority-TA1.md §5 Q2; docs/elements/specs/E240-read-only-open-declared-floor-SPEC.md:70, :119-144; docs/elements/catalog.md:671; lib/lowering/tal/crossing-wraps.chiral:20; lib/lowering/tal/sys.chiral:27-36, :648, :700, :1343; lib/lowering/tal/target-linux.manifest:46; lib/module/resolve.chiral:49, :201; lib/runtime/proc.chiral:25-28, :110; prog/shape-census.prog:58; prog/shilpa/turn.chiral:46; records/author-calls.md:731; records/enforcement-arc.md EN-56; docs/arcs/enforcement-arc.md:606; records/findings.md FD-100, FD-114, FD-124
- checked:  2026-10-05
- element:  `tool-authority/TA1` (`E240`) stays `specced`, and its SPEC's Step 0 is met. `tool-authority/TA17` opens `open`, `unminted`. Nothing under `lib/`, `prog/` or `tools/` changed. **Owed elsewhere:** research pinning `pdfork(2)` and the Windows job object before `TA17`'s design. **Next**: `E240`'s implement
