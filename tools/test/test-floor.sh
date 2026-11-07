#!/usr/bin/env bash
# test-floor.sh -- the test floor's own phase (E168), suite phase 12
# (lowering-and-emit/LE22, docs/arcs/lowering-and-emit-arc.md).
#
# The front end of a native gate: it builds and judges nothing itself. Every
# verdict is a row of prog/gate-test-floor.chiral, built with the promoted
# binary through tools/test/judge.sh's `judge_build` and run as this file's
# last command, from the tree root, its inputs handed on stdin as lines. The
# rows, the two residue tables and the mutants are listed in the judge's
# header. What is here:
#
#   - `run`: every tools/test/samples/e168_*.prog and e170_*.prog that is not a
#     `_reject_` fixture, each built and run by the judge to the exit its own
#     header states;
#   - `reject`: every `*_reject_*` fixture under tools/test/samples/, skipped
#     by name in Phase 7 (run-tests.sh:179) and run by nothing else, each
#     refused by `chirality check` at its header's exit and diagnostic;
#   - `punch`: every tools/test/samples/punch/reject_*.prog, accepted today
#     and carried as KNOWN_ACCEPT rows with their PRB ids;
#   - `scratch`: the directory the judge writes ELFs and mutant copies to.
#
# Each fixture is built through bin/chirality, so CHIRALITY_COMPILE puts the
# compiler under test beneath every row while the judge itself stays built by
# the promoted binary. No `timeout` and no stderr file: every deadline is the
# judge's, through gj-run (records/author-calls.md:546, :547).
set -uo pipefail

HERE="$(cd "$(dirname "$0")" && pwd)"
REPO="$(cd "$HERE/../.." && pwd)"
[ -x "$REPO/bin/chirality-bin" ] || { echo "no compiler found (bin/chirality-bin)"; exit 2; }
JB_REPO="$REPO"
# shellcheck disable=SC1091
. "$HERE/judge.sh"

S="$(mktemp -d)"
trap 'rm -rf "$S"' EXIT

{
  echo "chirality $REPO/bin/chirality"
  echo "scratch $S"
  ( cd "$REPO" && ls tools/test/samples/e168_*.prog tools/test/samples/e170_*.prog ) \
    | grep -v '_reject_' | LC_ALL=C sort | sed 's/^/run /'
  ( cd "$REPO" && find tools/test/samples -type f -name '*_reject_*.prog' ) | LC_ALL=C sort | sed 's/^/reject /'
  ( cd "$REPO" && ls tools/test/samples/punch/reject_*.prog ) | LC_ALL=C sort | sed 's/^/punch /'
  echo "mode full"
} >"$S/inputs"

# the judge, last
judge_build "$REPO/prog/gate-test-floor.chiral" gate-test-floor-main "$S/judge" \
  || { echo "  FAIL  the judge did not build"; echo "test-floor: 0 passed, 1 failed"; exit 1; }
cd "$REPO" && ( ulimit -s unlimited; "$S/judge" <"$S/inputs" )
