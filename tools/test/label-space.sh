#!/usr/bin/env bash
# label-space.sh -- a label the lowering invents is one no source name spells
# (E310), suite phase 112.
#
# The front end of a native gate: it builds and judges nothing itself. Every
# verdict is a row of prog/gate-label-space.chiral, built with the promoted
# binary through tools/test/judge.sh's `judge_build` and run as this file's
# last command, its inputs handed on stdin as lines. The rows and the mutants
# are listed in the judge's header. What is here:
#
#   - the four row sources P1, P2, P4, P5 under tools/test/samples/e310/, each
#     resolved under lib:prog with nothing appended. Each names a source def or
#     data type in a spelling the lowering once invented for itself (f$0, g$0,
#     $applyn1, $clo) beside the program that made the lowering invent it;
#   - the five compilers M0-M4 of
#     docs/elements/specs/E310-every-label-lowering-invents-one-SPEC.md §3
#     step 2, each built from prog/compiler.prog over a scratch lib/: M0
#     unedited, M1-M4 one edit each to lowering/label, restoring one family's
#     old spelling. The rows import prelude/prelude and ports/stdio and the
#     mutants edit only the compiler, so one set of blobs serves the base and
#     every mutant.
#
# Each edit is refused unless its needle occurs exactly once and the file
# changed (tools/test/duplicate-label.sh's `edit`). No `timeout` and no stderr
# file: every deadline is the judge's, through gj-run (records/author-calls.md:546, :547).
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
FX="$HERE/samples/e310"
LBL="lowering/label.chiral"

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

# blob LIB SRC OUT -> SRC resolved over LIB
blob() { ( cd "$REPO" && chirality_blob_file "$1:$REPO/prog" "$2" ) >"$3"; }

mkdir -p "$S/elf"
LINES="$S/lines"
{ echo "cc $CC"; echo "tmp $S/elf"; } >"$LINES"
row() {
  blob "$REPO/lib" "$2" "$S/$1.blob" 2>/dev/null || { : >"$S/$1.blob"; say "row $1 did not resolve"; }
  echo "fx $1 $S/$1.blob" >>"$LINES"
}
row P1 "$FX/p1_outline.prog"
row P2 "$FX/p2_lift.prog"
row P4 "$FX/p4_applyn.prog"
row P5 "$FX/p5_clo.prog"

# mutant LABEL MODULE NEEDLE REPLACEMENT -> a `mut` line: a compiler built from
# prog/compiler.prog over a scratch lib/ with the edit to MODULE, the base
# source, and a copy of the edited source. A refused edit hands in the base as
# its own mutant source, which the judge reads red. M0 is called with an empty
# NEEDLE and makes no edit: the path alone.
MUTS=""
mutant() {
  local name="$1" mod="$2" L="$S/lib-$1"
  rm -rf "$L"; cp -a "$REPO/lib" "$L"
  [ -L "$L" ] && { say "$name: the scratch lib/ is a symlink"; return 1; }
  rm -f "$S/$name"
  if [ -z "$3" ] || edit "$L/$mod" "$3" "$4"; then
    cp "$L/$mod" "$S/$name.src"
    ( cd "$REPO" && chirality_blob_file "$L:$REPO/prog" prog/compiler.prog ) >"$S/$name.cblob" \
      && ( ulimit -s unlimited; "$CC" <"$S/$name.cblob" >"$S/$name" ) && [ -s "$S/$name" ] && chmod +x "$S/$name" \
      || { rm -f "$S/$name"; say "$name did not build"; }
  else
    cp "$REPO/lib/$mod" "$S/$name.src"
  fi
  MUTS="${MUTS}mut $name $S/$name $REPO/lib/$mod $S/$name.src
"
  rm -rf "$L" "$S/$name.cblob"
}

mutant M0 "$LBL" '' ''
mutant M1 "$LBL" '(lbl-shut "applyn" (i64->str n))' '(str-cat "$applyn" (i64->str n))'
mutant M2 "$LBL" '(def lbl-clo Str "#(clo)")' '(def lbl-clo Str "$clo")'
mutant M3 "$LBL" '(lbl-shut "case" (str-cat (lbl-i n) name))' '(str-cat (str-cat name "$") (i64->str n))'
mutant M4 "$LBL" '(lbl-shut "lift" (str-cat (lbl-i i) g))' '(str-cat (str-cat g "$") (i64->str i))'

# the judge, last
judge_build "$REPO/prog/gate-label-space.chiral" gate-label-space-main "$S/judge" \
  || { echo "  FAIL  the judge did not build"; echo "  label-space: 0 passed, 1 failed"; exit 1; }
{ cat "$LINES"; printf 'mode full\n%s' "$MUTS"; } | ( ulimit -s unlimited; "$S/judge" )
