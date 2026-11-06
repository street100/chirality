---
node: records-zero-python
layer: navigation
related: [records/README, arcs/zero-python-arc, goals/self-tooling, arcs/enforcement-arc, arcs/tool-authority-arc, index]
status: current
updated: 2026-10-01
---

# Zero Python arc

Every row is a claim [[arcs/zero-python-arc]] makes, beside what was measured
against it. The prefix is `ZP`. [[records/README]] fixes the six fields and the
rule that a row whose `checked:` date predates the last change to the files it
cites is unverified.

### ZP-01 the enablers hold no crossing that makes or clears a directory, and three of the arc's own ports need one

- state:    FIXED
- claim:    `docs/arcs/zero-python-arc.md` read nine rows with five enablers, `Z6` as three tools buildable today, `Z8` as behind `E148`, `E150` and `E173` only, and no row for a `mkdir` or `unlink` crossing
- measured: only the arc moves. Re-grepped 2026-10-01: no `extern` for `mkdir`, `unlink`, `mkdirat` or `unlinkat` under `lib/` or `prog/`, and no lowering under `lib/lowering/tal/` issues syscall 83, 87, 258 or 263. `prog/scriba/command-loop.chiral:1114-1122` records the absence as a known limitation. `scriba-edit-smoke.py` calls `os.makedirs`, `os.listdir` and `os.unlink`; `pack.py` and `capture.py` call `os.makedirs` twice each. Against item 26 of the enforcement arc's 2026-10-01 resume entry. RESCOPE: `Z10` opens at `open`, `unminted`, seated at `lib/ports/file.port` under `tool-authority/TA15`; `Z6` and `Z8` widen ⚑ to name it; coverage reads requirement 1 served by `Z2` to `Z8` and `Z10`
- evidence: docs/arcs/parts/enforcement-N10.md:352; docs/arcs/enforcement-arc.md:693; lib/ports/file.port:14-15; lib/lowering/tal/crossing-wraps.chiral:35; lib/lowering/tal/sys.chiral:663-671; prog/scriba/command-loop.chiral:1114-1122; tools/scriba-edit-smoke/scriba-edit-smoke.py:27-29; tools/pack/pack.py:875, :1218; tools/capture/capture.py:454, :594; docs/arcs/tool-authority-arc.md TA15 row
- checked:  2026-10-01
- element:  `zero-python/Z10`, state `open`, `unminted`. The next stage is `element-design` on `Z10`
