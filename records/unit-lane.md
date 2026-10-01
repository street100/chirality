---
node: records-unit-lane
layer: navigation
related: [records/README, arcs/unit-lane-arc, arcs/baseline-alignment-arc, goals/local-ai, verification-coverage, index]
status: current
updated: 2026-10-01
---

# Unit lane arc

Every row is a claim [[arcs/unit-lane-arc]] makes, beside what was measured
against it. The prefix is `UL`. [[records/README]] fixes the six fields and the
rule that a row whose `checked:` date predates the last change to the files it
cites is unverified.

### UL-01 phases 29 and 30 grade the shipped binary under a candidate

- state:    FIXED
- claim:    the arc's resume state reads `tools/test/encoding.sh` at `9 passed, 0 failed` for E196 and `tools/test/recording.sh` at `12 passed, 0 failed` for E197, the gates of built rows `unit-lane/N8`, `N9`, `N10` and `N43`. `docs/definitions/working-discipline.md:19-21` says the suite tests the candidate
- measured: re-read 2026-10-01. `tools/test/run-tests.sh:45-46` sets `CC` from `CHIRALITY_COMPILE` and exports nothing. `encoding.sh:77-78` and `recording.sh:109-110` read `CC`, and they are the only two `run_phase` scripts that never name `CHIRALITY_COMPILE`. With a stub candidate both report green and never call it, per [[verification-coverage]] §3. LE27 and LE28 passed both phases with `CC` exported by hand. The pass counts hold as measurements on the binary of their day. Against queue FE12 and coverage-map U1, revisit verdict HOLDS: no row of this arc serves the repair, and the arc's roster stays at 43. The repair belongs to the harness's honesty class ⚑ 2026-10-01: repaired at `948b64f`; both scripts read `CHIRALITY_COMPILE`, pass on the shipped binary (9 and 12) and go red under a stub candidate.
- evidence: .planning/DISPATCH-QUEUE.md:124, :275, :279; docs/definitions/verification-coverage.md:132, :319; tools/test/run-tests.sh:45-46, :365-366; tools/test/encoding.sh:77-78; tools/test/recording.sh:109-110; docs/arcs/baseline-alignment-arc.md:86
- checked:  2026-10-01
- element:  `baseline-alignment/AL1`, state `open`, `unminted`
