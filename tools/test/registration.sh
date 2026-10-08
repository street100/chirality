#!/usr/bin/env bash
# registration.sh -- the witness for run-tests.sh's dispatch table.
#
# not-a-phase: the witness for the dispatch table, and it holds no number itself.
#
# NO PHASE NUMBER, deliberately and by author call.  21-23 are Lane B's and
# 8-12 are names still owed to unported old-tree phases (run-tests.sh:332,
# docs/decisions/decision-lane-split.md:30, records/author-calls.md).  It runs
# because run-tests.sh runs (:414-419), and pretty.sh G8(e) asserts it does.
# records/gate-audit.md GA-24 is why: a row asserting its own `run_phase` line
# cannot fire, so the table is graded from a file no deleted line silences.
#
# ⚑ THE FRONT END OF A NATIVE GATE (E208 step 5,
# docs/elements/specs/E208-gate-judge-floor-adopted-native-SPEC.md §3).  It
# judges nothing.  It lists its inputs, builds the judge
# prog/gate-registration.chiral with tools/test/judge.sh's `judge_build` (the
# promoted binary, whatever the candidate-compiler variable says), and runs it
# last with the inputs on stdin as `<key> <path>` lines:
#
#   table    run-tests.sh, the dispatch table
#   script   every tools/test/*.sh
#   prog     every .chiral and .prog under prog/ and tools/test/samples/
#   builder  tools/test/judge.sh
#
# The rows are the judge's, listed in its header: G1-G6 (every script is
# dispatched or declares itself out with a reason), G7 reach, G8 builder,
# M1-M7 in memory pinned on the six-token line with M1's count asserted,
# M8-M11, and the leak row.  The shell verdict this file held until then and
# the native one were run side by side on the base tree and N + 7 mutated
# trees before the switch (records/enforcement-arc.md, the E208 step 5 row).
set -uo pipefail

HERE="$(cd "$(dirname "$0")" && pwd)"
REPO="$(cd "$HERE/../.." && pwd)"
JB_REPO="$REPO"
# shellcheck disable=SC1091
. "$REPO/bin/chirality-resolve.sh"
# shellcheck disable=SC1091
. "$HERE/judge.sh"

S="$(mktemp -d)"; trap 'rm -rf "$S"' EXIT

inputs() {
  echo "table $HERE/run-tests.sh"
  for f in "$HERE"/*.sh; do [ -f "$f" ] && echo "script $f"; done
  find "$REPO/prog" "$HERE/samples" -type f \( -name '*.chiral' -o -name '*.prog' \) | LC_ALL=C sort | sed 's/^/prog /'
  echo "builder $HERE/judge.sh"
}
inputs >"$S/inputs"

# the judge, last
judge_build "$REPO/prog/gate-registration.chiral" gate-registration-main "$S/judge" \
  || { echo "  FAIL  the registration judge did not build"; echo "registration: 0 passed, 1 failed"; exit 1; }
( ulimit -s unlimited; "$S/judge" <"$S/inputs" )
