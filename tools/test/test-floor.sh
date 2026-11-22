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
#   - `scratch`: the directory the judge writes ELFs and mutant copies to;
#   - `compiler`: $CC, the compiler under test ($CHIRALITY_COMPILE, else
#     bin/chirality-bin). A child of gj-run inherits no environment, so the
#     judge writes it into each child's command as CHIRALITY_COMPILE
#     (PRB-175, the form of tools/test/i64-str.sh);
#   - `stub`: a two-line script exiting 1, the compiler of rows S1 and S2;
#   - `mutant-env`: M-ENV, the judge built from a copy whose two child
#     commands lack the CHIRALITY_COMPILE prefix, wrapped to run on its own
#     inputs in `mode stub`. The line is empty when an edit was refused or the
#     build failed, which the judge reads red;
#   - `contain`: tools/contain/contain.sh, which the judge's group 4 runs from
#     a child in its bounded group;
#   - `mutant-nest`, `mutant-all`: M-NEST and M-ALL, copies of it whose cgroup
#     arm does nothing and whose cgroup pattern matches every path. Each line
#     is empty when its edit was refused or the copy failed.
#
# Each fixture is built through bin/chirality with the compiler line named in
# the child's command, while the judge itself stays built by the promoted
# binary. No `timeout` and no stderr file: every deadline is the judge's,
# through gj-run (records/author-calls.md:546, :547).
set -uo pipefail

HERE="$(cd "$(dirname "$0")" && pwd)"
# a bare run contains itself, as run-tests.sh does; inside the suite this does nothing
[ -n "${CHIRALITY_CONTAINED:-}" ] || exec "$HERE/../contain/contain.sh" -- bash "$HERE/test-floor.sh" "$@"
REPO="$(cd "$HERE/../.." && pwd)"
[ -x "$REPO/bin/chirality-bin" ] || { echo "no compiler found (bin/chirality-bin)"; exit 2; }
CC="${CHIRALITY_COMPILE:-}"
[ -n "$CC" ] || CC="$REPO/bin/chirality-bin"
[ -x "$CC" ] || { echo "no compiler found ($CC)"; exit 2; }
JB_REPO="$REPO"
# shellcheck disable=SC1091
. "$HERE/judge.sh"

JUDGE="$REPO/prog/gate-test-floor.chiral"
S="$(mktemp -d)"
trap 'rm -rf "$S"' EXIT

printf '#!/bin/sh\nexit 1\n' >"$S/stub" && chmod +x "$S/stub"

# edit LABEL FILE NEEDLE REPLACEMENT -> 0 when the needle matched once and FILE changed
edit() {
  local l="$1" f="$2" n="$3" r="$4" k
  k="$(grep -cF -- "$n" "$f")"
  [ "$k" = 1 ] || { echo "  build $l refused: needle matched $k time(s) in $f: $n"; return 1; }
  cp "$f" "$f.orig"
  NEEDLE="$n" REPL="$r" awk '{ i = index($0, ENVIRON["NEEDLE"]); if (i) $0 = substr($0, 1, i-1) ENVIRON["REPL"] substr($0, i + length(ENVIRON["NEEDLE"])); print }' "$f.orig" >"$f"
  if cmp -s "$f" "$f.orig"; then echo "  build $l refused: the edit changed nothing in $f"; return 1; fi
  rm -f "$f.orig"
}

# M-ENV: the judge without the compiler named in its two child commands
MENV=""
cp "$JUDGE" "$S/menv.chiral"
if edit M-ENV "$S/menv.chiral" 'CHIRALITY_COMPILE=\"$3\" exec \"$0\" compile' 'exec \"$0\" compile' \
  && edit M-ENV "$S/menv.chiral" 'CHIRALITY_COMPILE=\"$2\" exec \"$0\" check' 'exec \"$0\" check'; then
  if judge_build "$S/menv.chiral" gate-test-floor-main "$S/menv"; then
    mkdir -p "$S/menv.d"
    printf 'chirality %s\ncompiler %s\nstub %s\nscratch %s\nmode stub\n' \
      "$REPO/bin/chirality" "$CC" "$S/stub" "$S/menv.d" >"$S/menv.in"
    printf '#!/bin/sh\nexec "%s" <"%s"\n' "$S/menv" "$S/menv.in" >"$S/menv.run" && chmod +x "$S/menv.run" \
      && MENV="$S/menv.run"
  else
    echo "  build M-ENV did not build"
  fi
fi

# M-NEST and M-ALL: contain.sh with its cgroup arm doing nothing, and with its
# cgroup pattern matching every path (the judge's group 4)
CONTAIN="$REPO/tools/contain/contain.sh"
MNEST=""
cp "$CONTAIN" "$S/contain-nest.sh" && chmod +x "$S/contain-nest.sh" \
  && edit M-NEST "$S/contain-nest.sh" 'export CHIRALITY_CONTAINED=1; exec "$@" ;;' ';;' \
  && MNEST="$S/contain-nest.sh"
MALL=""
cp "$CONTAIN" "$S/contain-all.sh" && chmod +x "$S/contain-all.sh" \
  && edit M-ALL "$S/contain-all.sh" 'in */chirality-contain-*)' 'in *)' \
  && MALL="$S/contain-all.sh"

{
  echo "chirality $REPO/bin/chirality"
  echo "compiler $CC"
  echo "stub $S/stub"
  echo "mutant-env $MENV"
  echo "contain $CONTAIN"
  echo "mutant-nest $MNEST"
  echo "mutant-all $MALL"
  echo "scratch $S"
  ( cd "$REPO" && ls tools/test/samples/e168_*.prog tools/test/samples/e170_*.prog ) \
    | grep -v '_reject_' | LC_ALL=C sort | sed 's/^/run /'
  ( cd "$REPO" && find tools/test/samples -type f -name '*_reject_*.prog' ) | LC_ALL=C sort | sed 's/^/reject /'
  ( cd "$REPO" && ls tools/test/samples/punch/reject_*.prog ) | LC_ALL=C sort | sed 's/^/punch /'
  echo "mode full"
} >"$S/inputs"

# the judge, last
judge_build "$JUDGE" gate-test-floor-main "$S/judge" \
  || { echo "  FAIL  the judge did not build"; echo "test-floor: 0 passed, 1 failed"; exit 1; }
cd "$REPO" && ( ulimit -s unlimited; "$S/judge" <"$S/inputs" )
