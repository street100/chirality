# wip-2026-11-07: the enforcement punch and hole wave, session residue

Session-tier residue of the 2026-11-07 punch track (session chirality-9e), kept
so nothing the tracked rows lean on lives only in a `/tmp` scratchpad. The
tracked record is the rows: PRB-130 to PRB-136, PRB-139, PRB-140, PRB-144,
GAP-37 to GAP-41, FD-152, FD-154, FD-158, FD-161 to FD-166, the parts and SPECs
of E260, E261, E269 to E274, E280 to E284, and the resume blocks in
`.planning/DISPATCH-QUEUE.md`. This directory is what those rows measured with. The files live in `records/probes/session-294b32ac.tar.xz` (one file: `tar -xJOf records/probes/session-294b32ac.tar.xz ./<path>`); the paths below are paths inside that archive, and a doc citing `.planning/wip-2026-11-07/scratch/<path>` resolves to `<path>` there.

| path | what |
|---|---|
| `scratch/PUNCH-REPORT.md` | the consolidated punch report: every probe, its result, and the row that owns it |
| `scratch/research/REPORT.md` | the prior-art sweep, 56 exploit and escape patterns from other systems mapped onto the bug-class rows (FD-152) |
| `scratch/checker/`, `scratch/emit/`, `scratch/p/`, `scratch/probes/`, `scratch/probe/` | the punch probes, checker and emit side, as `.prog` and `.chiral` |
| `scratch/ck32*`, `ck33`, `ck34*`, `ck35`, `le36`, `le37`, `su19*`, `n71*`, `n72`, `x6`, `e26*`, `e27*`, `e28*` | each design's and audit's probes, models and scripts, by row or element |
| `scratch/x6/slotwin2.py` | E282's slot-window counter, the script its SPEC cites |
| `scratch/e273model.py`, `scratch/su19model/` | E273's Python model of the digit routines over 200,082 values |
| `scratch/census*.py` | the entry and default-arm censuses behind E269 and E270 |
| `scratch/fd/`, `scratch/fd152/`, `scratch/fd-*.md` | research rows as drafted before they were appended to `records/findings.md` |
| `scratch/lint-before.txt`, `lint-after.txt`, `lint-after2.txt`, `lens-*.txt`, `ak_*.txt` | ledger-lint and lens baselines: before the track (1113), after Phase 12 (1113 at `9f17b3f4`), at the wave's end (1533 at `d0d4fc60`) |
| `scratch/phase12-live.txt` | Phase 12's first live run |
| `scratch/*.patch`, `*.diff` | the hunk-staging patches used to commit single rows out of shared files |

Not copied: E282's probe ELFs `x6/e-s{B,I,D,A}-{1,3}` (binaries, rebuilt from the `x6/` sources); scratch tree copies and builds (`x4/`, `x9/`, `head*/`), pins
(already under `.planning/sources/`), pack.py bundles and audit bundles
(regenerable), binaries.

Where the tracked docs say "under the design session's scratchpad", the path
resolves here under `scratch/`.
