#!/usr/bin/env bash
# effect-row.sh -- the effect row on the Pi, first build (E39), suite phase 58.
#
# The front end of a native gate: it builds and judges nothing itself. Every
# verdict is a row of prog/gate-effect-row.chiral, built with the promoted
# binary through tools/test/judge.sh's `judge_build` and run as this file's
# last command, its inputs handed on stdin as lines. The rows are listed in the
# judge's header and in docs/elements/specs/E39-effect-row-SPEC.md §4. What is
# here:
#
#   - the roots tools/test/samples/e39/*.prog and the E42 sample
#     prog/samples/e42_reject_pure_as_process.prog, each resolved once under
#     lib:prog; the judge compiles each with the compiler under test, the
#     candidate when CHIRALITY_COMPILE names one, else the promoted binary.
#
# Step 2 of the SPEC hands in the laws root and the S rows. The corpus rows and
# the mutants are step 4's. No `timeout` and no stderr file: every deadline is
# the judge's, through gj-run (records/author-calls.md:546, :547).
set -uo pipefail

HERE="$(cd "$(dirname "$0")" && pwd)"
REPO="$(cd "$HERE/../.." && pwd)"

CC="${CHIRALITY_COMPILE:-}"
[ -n "$CC" ] || CC="$REPO/bin/chirality-bin"
[ -x "$CC" ] || { echo "no compiler found (bin/chirality-bin)"; exit 2; }
JB_REPO="$REPO"
# shellcheck disable=SC1091
. "$HERE/judge.sh"

S="$(mktemp -d)"
trap 'rm -rf "$S"' EXIT
FX="$HERE/samples/e39"

say() { echo "  build $1"; }

# blob SRC OUT -> SRC resolved under lib:prog
blob() { ( cd "$REPO" && chirality_blob_file "$REPO/lib:$REPO/prog" "$1" ) >"$2"; }

LINES="$S/lines"
mkdir -p "$S/elf"
echo "cc $CC" >"$LINES"
echo "tmp $S/elf" >>"$LINES"

# fx NAME SRC -> an `fx` line; a root that does not resolve hands in an empty
# blob, which the judge reads red
fx() {
  blob "$2" "$S/$1.blob" 2>/dev/null || { : >"$S/$1.blob"; say "$1 did not resolve"; }
  echo "fx $1 $S/$1.blob" >>"$LINES"
}
fx laws "$FX/laws.prog"
fx s1 "$FX/s1_hof.prog"
fx s2 "$FX/s2_field.prog"
fx s3 "$REPO/prog/samples/e42_reject_pure_as_process.prog"

# the judge, last
judge_build "$REPO/prog/gate-effect-row.chiral" gate-effect-row-main "$S/judge" \
  || { echo "  FAIL  the judge did not build"; echo "  effect-row: 0 passed, 1 failed"; exit 1; }
( ulimit -s unlimited; "$S/judge" <"$LINES" )
