#!/usr/bin/env bash
# linear-record.sh -- a data type with a quantity-1 field is linear (E242),
# suite phase 45.
#
# The front end of a native gate: it builds and judges nothing itself. Every
# verdict is a row of prog/gate-linear-record.chiral, built with the promoted
# binary through tools/test/judge.sh's `judge_build` and run as this file's
# last command, its inputs handed on stdin as lines. The rows and the mutants
# are listed in the judge's header. What is here:
#
#   - the thirteen fixtures tools/test/samples/e242/*.chiral, each importing
#     prelude/prelude only, resolved under lib:prog with a `compile-main`
#     appended (a raw compile without one fails `no such def: compile-main`);
#   - tools/test/samples/e145_be_peek_roundtrip.prog (row A4c), resolved and
#     NOT appended: it defines its own compile-main, and a second one fails
#     `duplicate label`;
#   - the e145 and e137 ELFs (A4r, A5r), built with $CC;
#   - the four loader mutants M1-M4 of
#     docs/elements/specs/E242-data-type-with-quantity-1-SPEC.md §4, each a
#     compiler built from prog/compiler.prog over a scratch lib/ with one edit
#     to module/loader. The fixtures import only prelude and the mutants edit
#     only the compiler, so one set of blobs serves the base and every mutant.
#
# Each edit is refused unless its needle occurs exactly once and the file
# changed (tools/test/shamir-refresh.sh's `edit`). No `timeout` and no stderr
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
FX="$HERE/samples/e242"
E145="$HERE/samples/e145_be_peek_roundtrip.prog"
E137="$HERE/samples/e137_backend_linear.prog"
MOD="module/loader.chiral"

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

# fixture SRC OUT -> the ELF built with $CC against lib/
fixture() {
  rm -f "$2"
  blob "$REPO/lib" "$1" "$S/f.blob" || return 1
  ( ulimit -s unlimited; "$CC" <"$S/f.blob" >"$2" ) || { rm -f "$2"; return 1; }
  [ -s "$2" ] && chmod +x "$2"
}

LINES="$S/lines"
echo "cc $CC" >"$LINES"
for r in P0 P1 P4 P6 P7 P8 P9 P12 P12r P17 A1 A2 A3; do
  blob "$REPO/tools/test/samples/e242/mods:$REPO/lib" "$FX/$r.chiral" "$S/$r.blob" 2>/dev/null || { : >"$S/$r.blob"; say "fixture $r did not resolve"; }
  printf '(def compile-main (=> I64 I64) (lam (n) 0))\n' >>"$S/$r.blob"
  echo "fx $r $S/$r.blob" >>"$LINES"
done
blob "$REPO/lib" "$E145" "$S/A4c.blob" 2>/dev/null || { : >"$S/A4c.blob"; say "e145 did not resolve"; }
echo "fx A4c $S/A4c.blob" >>"$LINES"

fixture "$E145" "$S/A4r" || say "the e145 ELF did not build"
fixture "$E137" "$S/A5r" || say "the e137 ELF did not build"
echo "elf A4r $S/A4r" >>"$LINES"
echo "elf A5r $S/A5r" >>"$LINES"

# mutant LABEL NEEDLE REPLACEMENT -> a `mut` line: a compiler built from
# prog/compiler.prog over a scratch lib/ with the edit to module/loader, the
# base source, and a copy of the edited source. A refused edit hands in the
# base as its own mutant source, which the judge reads red.
MUTS=""
mutant() {
  local name="$1" L="$S/lib-$1"
  rm -rf "$L"; cp -a "$REPO/lib" "$L"
  [ -L "$L" ] && { say "$name: the scratch lib/ is a symlink"; return 1; }
  rm -f "$S/$name"
  if edit "$L/$MOD" "$2" "$3"; then
    cp "$L/$MOD" "$S/$name.src"
    ( cd "$REPO" && chirality_blob_file "$L:$REPO/prog" prog/compiler.prog ) >"$S/$name.cblob" \
      && ( ulimit -s unlimited; "$CC" <"$S/$name.cblob" >"$S/$name" ) && [ -s "$S/$name" ] && chmod +x "$S/$name" \
      || { rm -f "$S/$name"; say "$name did not build"; }
  else
    cp "$REPO/lib/$MOD" "$S/$name.src"
  fi
  MUTS="${MUTS}mut $name $S/$name $REPO/lib/$MOD $S/$name.src
"
  rm -rf "$L" "$S/$name.cblob"
}

mutant M1 '(let (s3 (grp-register s2 decls))' '(let (s3 s2)'
mutant M2 '(case (grp-check s3 decls)' '(case (grp-check s2 decls)'
mutant M3 '(case (dfields-q1? fs) (true true) (false (dctors-q1? rest)))' '(dfields-q1? fs)'
mutant M4 '(case (=i q 1) (true true) (false (dfields-q1? rest)))' 'true'

# the judge, last
judge_build "$REPO/prog/gate-linear-record.chiral" gate-linear-record-main "$S/judge" \
  || { echo "  FAIL  the judge did not build"; echo "  linear-record: 0 passed, 1 failed"; exit 1; }
{ cat "$LINES"; printf 'mode full\n%s' "$MUTS"; } | ( ulimit -s unlimited; "$S/judge" )
