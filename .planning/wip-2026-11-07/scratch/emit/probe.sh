#!/usr/bin/env bash
# probe.sh FILE [run]: one check, then optionally one run
f="$(readlink -f "$1")"; R=/workspace/chirality
out="$(cd $R; ulimit -s unlimited; bin/chirality check "$f" 2>&1)"; rc=$?
echo "== $(basename $f) check exit $rc: $(printf '%s' "$out" | tr '\n' ' ' | sed 's/  */ /g' | head -c 400)"
if [ "$rc" = 0 ] && [ "${2:-}" = run ]; then
  o2="$(cd $R; ulimit -s unlimited; timeout 10 bin/chirality run "$f" 2>&1)"; r2=$?
  echo "   run exit $r2: $(printf '%s' "$o2" | tr '\n' ' ' | head -c 300)"
fi
