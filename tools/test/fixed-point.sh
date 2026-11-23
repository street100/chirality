#!/usr/bin/env bash
# fixed-point.sh -- the fixed-point coordinate: the denominator and the affine
# kind ride the type (E409), suite phase 197.
#
# The front end of a native gate: it builds and judges nothing itself. Every
# verdict is a row of prog/gate-fixed-point.chiral, built with the promoted
# binary through tools/test/judge.sh's `judge_build` and run as this file's last
# command, its inputs handed on stdin as lines. The rows and the mutants are
# listed in the judge's header and in
# docs/elements/specs/E409-fixed-point-coordinate-denominator-affine-SPEC.md §4.
# What is here:
#
#   - the eighteen samples tools/test/samples/e409/*.prog and the root
#     prog/samples/e409-fixed-sprite.prog (as sprite), resolved under
#     <lib>:prog into one set directory per lib/, beside a copy of the
#     prelude/fixed.chiral that set was resolved over and closure.txt, the
#     `end-module` keys of prog/compiler.prog's blob under that lib/ (the form
#     of tools/test/closure-dispatch.sh:133; the key form `prog/compiler` is no
#     module, since .prog is no import extension);
#   - the base set, over lib/;
#   - M1 to M23, each a set over a scratch lib/ carrying one SPEC §4 edit: M1
#     to M22 of prelude/fixed.chiral, M23 of lowering/compile-front.chiral. A
#     refused edit hands in the base set, which the judge reads red as
#     unapplied.
#
# Each edit is refused unless its needle occurs exactly once and the file
# changed (tools/test/route.sh's `edit`). No `timeout` and no stderr file:
# every deadline is the judge's, through gj-run (records/author-calls.md:546, :547).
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
JUDGE="$REPO/prog/gate-fixed-point.chiral"
FX="$HERE/samples/e409"
ROOT="$REPO/prog/samples/e409-fixed-sprite.prog"
MOD=prelude/fixed.chiral

say() { echo "  build $1"; }

# edit FILE NEEDLE REPLACEMENT -> 0 when the needle matched once and FILE changed
edit() {
  local f="$1" n="$2" r="$3" k
  k="$(grep -cF -- "$n" "$f")"
  [ "$k" = 1 ] || { say "refused: needle matched $k time(s) in $f: $n"; return 1; }
  cp "$f" "$f.orig"
  NEEDLE="$n" REPL="$r" awk '{ i = index($0, ENVIRON["NEEDLE"]); if (i) $0 = substr($0, 1, i-1) ENVIRON["REPL"] substr($0, i + length(ENVIRON["NEEDLE"])); print }' "$f.orig" >"$f"
  if cmp -s "$f" "$f.orig"; then say "refused: the edit changed nothing in $f"; return 1; fi
  rm -f "$f.orig"
}

# set_of LIB DIR -> every sample and the root resolved over LIB into DIR, with
# LIB's prelude/fixed.chiral and the compiler closure's keys beside them
set_of() {
  local lib="$1" dir="$2" f id
  mkdir -p "$dir"
  for f in "$FX"/*.prog "$ROOT"; do
    id="$(basename "$f" .prog)"
    [ "$f" = "$ROOT" ] && id=sprite
    ( cd "$REPO" && chirality_blob_file "$lib:$REPO/prog" "$f" ) >"$dir/$id.blob" 2>/dev/null \
      || { : >"$dir/$id.blob"; say "$(basename "$dir"): $id did not resolve"; }
  done
  cp "$lib/$MOD" "$dir/fixed.chiral"
  ( cd "$REPO" && chirality_blob_file "$lib:$REPO/prog" prog/compiler.prog ) 2>/dev/null \
    | sed -n 's/^(end-module "\(.*\)")$/\1/p' >"$dir/closure.txt"
  [ -s "$dir/closure.txt" ] || say "$(basename "$dir"): the compiler's closure did not resolve"
}

LINES="$S/lines"
mkdir -p "$S/elf"
{ echo "cc $CC"; echo "scratch $S/elf"; echo "set base $S/base"; } >"$LINES"
set_of "$REPO/lib" "$S/base"

# mutant LABEL FILE NEEDLE REPL [NEEDLE REPL ...] -> a `mut` line: a set over a
# scratch lib/ with each edit applied to FILE (a lib-relative path) in turn
MUTS=""
mutant() {
  local name="$1" file="$2" L="$S/lib-$1" ok=1
  shift 2
  rm -rf "$L"; cp -a "$REPO/lib" "$L"
  [ -L "$L" ] && { say "$name: the scratch lib/ is a symlink"; return 1; }
  while [ "$#" -ge 2 ]; do
    edit "$L/$file" "$1" "$2" || { ok=0; break; }
    shift 2
  done
  if [ "$ok" = 1 ]; then
    set_of "$L" "$S/$name"
  else
    set_of "$REPO/lib" "$S/$name"
  fi
  MUTS="${MUTS}mut $name $S/$name
"
  rm -rf "$L"
}

RND='(/ (+ v (/ (- d (case (<i v 0) (true 1) (false 0))) 2)) d)'
ADD='(def fix-add (-> (0 d (refine I64 (> 0))) (Fix fdisp d) (Fix fdisp d)'
CNT='(Fix fdisp d) (refine I64 (> 0)) (Pair'
PSUB='(Fix fpos d) (Fix fpos d) (Fix fdisp d))'
mutant M1 "$MOD" "$RND" '(/ (+ v (/ d 2)) d)'
mutant M2 "$MOD" "$RND" '(/ (+ v (- (/ d 2) (case (<i v 0) (true 1) (false 0)))) d)'
mutant M3 "$MOD" "$RND" '(/ v d)'
mutant M4 "$MOD" '((fix v) (/ v d))' '((fix v) (/ (+ v (- d 1)) d))'
mutant M5 "$MOD" '(fix (* n d))' '(fix n)'
mutant M6 "$MOD" '(fix (/ (* v d2) d1))' '(fix (/ (* v d1) d2))'
mutant M7 "$MOD" '(fix (/ (+ p (/ (- d1 (case (<i p 0) (true 1) (false 0))) 2)) d1))' '(fix (/ p d1))'
mutant M8 "$MOD" '(def fix-lt (-> (0 k Affine) (0 d (refine I64 (> 0))) (Fix k d) (Fix k d) Bool)' \
                 '(def fix-lt (-> (0 k Affine) (0 d (refine I64 (> 0))) (Fix k d) (Fix fdisp d) Bool)'
mutant M9 "$MOD" "$ADD" '(def fix-add (-> (0 d (refine I64 (> 0))) (Fix fpos d) (Fix fpos d)'
mutant M10 "$MOD" "$ADD" '(def fix-add (-> (0 d (refine I64 (> 0))) (Fix fdisp d) (Fix fdisp 256)'
mutant M11 "$MOD" '(def fix-neg (-> (0 d (refine I64 (> 0))) (Fix fdisp d)' '(def fix-neg (-> (0 d (refine I64 (> 0))) (Fix fpos d)'
mutant M12 "$MOD" '(def fix-scale (-> (0 d (refine I64 (> 0))) (Fix fdisp d)' '(def fix-scale (-> (0 d (refine I64 (> 0))) (Fix fpos d)'
mutant M13 "$MOD" '(def fix-divmod (-> (0 d (refine I64 (> 0))) (Fix fdisp d)' '(def fix-divmod (-> (0 d (refine I64 (> 0))) (Fix fpos d)'
mutant M14 "$MOD" "$CNT" '(Fix fdisp d) I64 (Pair'
mutant M15 "$MOD" "$CNT" '(Fix fdisp d) (refine I64 (> 1)) (Pair'
mutant M16 "$MOD" '(fix (/ x n))' '(fix (/ (+ x (- n 1)) n))'
mutant M17 "$MOD" '(fix (% x n))' '(fix 0)'
mutant M18 "$MOD" '(Fix fpos d) (Fix fdisp d) (Fix fpos d))' '(Fix fpos d) (Fix fpos d) (Fix fpos d))'
mutant M19 "$MOD" "$PSUB" '(Fix fpos d) (Fix fpos d) (Fix fpos d))'
mutant M20 "$MOD" "$PSUB" '(Fix fdisp d) (Fix fpos d) (Fix fdisp d))'
mutant M21 "$MOD" '(data Fix ((k Affine) (d (refine I64 (> 0)))) (fix (v I64)))' '(data Fix ((k Affine) (d I64)) (fix (v I64)))'
mutant M22 "$MOD" '(import "prelude/prelude")' $'(import "prelude/prelude")\n(import "prelude/list")'
mutant M23 lowering/compile-front.chiral '(import "surface/parse")' $'(import "surface/parse")\n(import "prelude/fixed")'

# the judge, last
judge_build "$JUDGE" gate-fixed-point-main "$S/judge" \
  || { echo "  FAIL  the judge did not build"; echo "  fixed-point: 0 passed, 1 failed"; exit 1; }
{ cat "$LINES"; printf 'mode full\n%s' "$MUTS"; } | ( ulimit -s unlimited; "$S/judge" )
