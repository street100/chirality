# punch fixtures, 2026-11-06

Probes from the rule-punching session at `b2386127`. Not swept by Phase 7
(the sweep greps `lib` and `prog` only). Names say the expected verdict:
`reject_*` should be refused at `chirality check` and is accepted today;
`runs_*` compiles and misbehaves at run time; `control_*` is a passing twin.
Run one with `(ulimit -s unlimited; bin/chirality check FILE)` or `run FILE`.
Each has a PRB row in `records/lenses/problems.md` and a roster row named there.
