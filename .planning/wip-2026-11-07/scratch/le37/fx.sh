#!/usr/bin/env bash
set -uo pipefail
REPO=/workspace/chirality
W="$(cd "$(dirname "$0")" && pwd)"
. "$REPO/bin/chirality-resolve.sh"
export CHIRALITY_NO_CACHE=1
FX=$REPO/tools/test/samples/e258
for f in $FX/k1_pure_caller.prog $FX/k3_outer_binders.prog $FX/k4_linear.prog $FX/k5_top_eff.prog $FX/k6_nested.prog $W/u1.prog; do
  n=$(basename $f .prog)
  ( cd "$REPO" && chirality_blob_file "$REPO/lib:$REPO/prog" "$f" ) >"$W/$n.blob" || { echo "$n: no blob"; continue; }
  for c in base ms2 fix ms2fix; do
    rm -f "$W/$n.$c.elf"
    ( ulimit -s unlimited; "$W/$c" <"$W/$n.blob" >"$W/$n.$c.elf" 2>"$W/$n.$c.err" )
    st=$?
    if [ $st = 0 ] && [ -s "$W/$n.$c.elf" ]; then chmod +x "$W/$n.$c.elf"; ( ulimit -s unlimited; "$W/$n.$c.elf" >/dev/null 2>&1 ); r=$?; echo "$n $c: exit $r stderr=[$(head -c 200 "$W/$n.$c.err" | tr '\n' ' ')]"
    else echo "$n $c: REFUSED st=$st [$(head -c 300 "$W/$n.$c.err" | tr '\n' ' ')]"; fi
  done
done
