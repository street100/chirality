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
#   compiler-closure / judge-closure   the (end-module "<key>") keys of
#            prog/compiler.prog's blob and of the judge's (C1, C2; step 6)
#   mut-c1-closure / mut-c2-closure    `compiler <key>` and `judge <key>` from
#            a scratch lib/ with one import added (MC1, MC2). Resolves only.
#   repo / readings    the tree root and records/census-readings.md, for G9's
#            reach census (step 7). The residue is tools/test/census/
#            gate-reach.chiral, compiled into the judge.
#   record / date / commit    only under `--record`: the judge appends the
#            next CR-reach-<n> row to the readings file and retires the last.
#            A plain run only reads it, so the tree stays clean.
#
# The rows are the judge's, listed in its header: G1-G6 (every script is
# dispatched or declares itself out with a reason), G7 reach, G8 builder,
# M1-M7 in memory pinned on the six-token line with M1's count asserted,
# M8-M11, C1-C2 with MC1-MC2, G9 the reach census with M12-M16 in memory,
# and the leak row.  The shell verdict this file held until then and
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
J="$REPO/prog/gate-registration.chiral"

keys() { sed -n 's/^(end-module "\([^"]*\)")$/\1/p'; }
# closures LIB: the compiler blob's keys and the judge blob's, over LIB.
closures() {
  ( chirality_blob_file "$1:$REPO/prog" "$REPO/prog/compiler.prog" ) | keys | sed 's/^/compiler /'
  ( JB_LIB="$1" judge_blob "$J" gate-registration-main ) | keys | sed 's/^/judge /'
}
# mutant N FILE AFTER LINE: a scratch lib/ whose FILE gains LINE after AFTER.
mutant() {
  local d="$S/mc$1"; cp -r "$REPO/lib" "$d"
  awk -v a="$3" -v l="$4" '{print} $0==a{print l; n++} END{exit n!=1}' "$REPO/lib/$2" >"$d/$2" \
    || { echo "mut-c$1-closure refused"; return; }
  closures "$d" | sed "s/^/mut-c$1-closure /"
}

inputs() {
  echo "repo $REPO"
  echo "readings $REPO/records/census-readings.md"
  if [ "${1:-}" = --record ]; then
    echo "record yes"; echo "date $(date +%F)"; echo "commit $(git -C "$REPO" rev-parse --short HEAD)"
  fi
  echo "table $HERE/run-tests.sh"
  for f in "$HERE"/*.sh; do [ -f "$f" ] && echo "script $f"; done
  find "$REPO/prog" "$HERE/samples" -type f \( -name '*.chiral' -o -name '*.prog' \) | LC_ALL=C sort | sed 's/^/prog /'
  echo "builder $HERE/judge.sh"
  closures "$REPO/lib" | sed 's/^\([a-z]*\) /\1-closure /'
  mutant 1 lowering/compile-all.chiral '(import "lowering/compile-front")' '(import "evidence/gate-judge")'
  mutant 2 evidence/gate-judge.chiral '(import "prelude/prelude")' '(import "lowering/compile-all")'
}
inputs "${1:-}" >"$S/inputs"

# the judge, last
judge_build "$REPO/prog/gate-registration.chiral" gate-registration-main "$S/judge" \
  || { echo "  FAIL  the registration judge did not build"; echo "registration: 0 passed, 1 failed"; exit 1; }
( ulimit -s unlimited; "$S/judge" <"$S/inputs" )
