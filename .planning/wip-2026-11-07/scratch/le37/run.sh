#!/usr/bin/env bash
set -uo pipefail
REPO=/workspace/chirality
W="$(cd "$(dirname "$0")" && pwd)"
. "$REPO/bin/chirality-resolve.sh"
export CHIRALITY_NO_CACHE=1
CC="$REPO/bin/chirality-bin"
sha256sum "$CC" | cut -c1-12
ed() { local f="$1" n="$2" r="$3"; k="$(grep -cF -- "$n" "$f")"; [ "$k" = 1 ] || { echo "needle x$k in $f"; exit 3; }
  NEEDLE="$n" REPL="$r" awk '{ i = index($0, ENVIRON["NEEDLE"]); if (i) $0 = substr($0, 1, i-1) ENVIRON["REPL"] substr($0, i + length(ENVIRON["NEEDLE"])); print }' "$f" >"$f.new" && mv "$f.new" "$f"; }
MS2N='(true (t-var (- i 2)))'; MS2R='(true (t-var i))'
FXN='(case (<=i i 0) (true (some h)) (false (lnth A t (- i 1))))'
FXR='(case (<i i 0) (true (none)) (false (case (=i i 0) (true (some h)) (false (lnth A t (- i 1))))))'
for c in base ms2 fix ms2fix; do
  rm -rf "$W/lib-$c"; cp -a "$REPO/lib" "$W/lib-$c"
  case $c in ms2|ms2fix) ed "$W/lib-$c/lowering/upper/seal-erase.chiral" "$MS2N" "$MS2R";; esac
  case $c in fix|ms2fix) ed "$W/lib-$c/lowering/upper/lower.chiral" "$FXN" "$FXR";; esac
  ( cd "$REPO" && chirality_blob_file "$W/lib-$c:$REPO/prog" prog/compiler.prog ) >"$W/$c.cblob" || { echo "$c blob failed"; continue; }
  ( ulimit -s unlimited; "$CC" <"$W/$c.cblob" >"$W/$c" ) && chmod +x "$W/$c" && echo "$c built $(stat -c %s "$W/$c") B" || echo "$c build failed"
  rm -rf "$W/lib-$c"
done
