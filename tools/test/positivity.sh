#!/usr/bin/env bash
# positivity.sh -- strict positivity over each data declaration's strongly
# connected component (E7), suite phase 81.
#
# The front end of a native gate: it builds and judges nothing itself. Every
# verdict is a row of prog/gate-positivity.chiral, built with the promoted
# binary through tools/test/judge.sh's `judge_build` and run as this file's
# last command, its inputs handed on stdin as lines. The rows and the mutants
# are listed in the judge's header. What is here:
#
#   - the twenty-five row sources tools/test/samples/e7/*.chiral, resolved
#     under lib:prog with nothing appended: each holds its own compile-main;
#   - the nine mutants MK1-MK9 of
#     docs/elements/specs/E07-strict-positivity-over-components-SPEC.md §4,
#     each a compiler built from prog/compiler.prog over a scratch lib/ with
#     one edit to surface/data. The rows import at most prelude/prelude and
#     the mutants edit only the compiler, so one set of blobs serves the base
#     and every mutant. The nine build serially.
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
FX="$HERE/samples/e7"
MOD="surface/data.chiral"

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

LINES="$S/lines"
echo "cc $CC" >"$LINES"
for f in r_c1 r_m1 r_m2 r_m3 r_m4 r_m5 r_a1 r_a2 r_a3 r_s1 r_s4 r_n1 r_n2 r_n3 \
         a_c2 a_c3 a_c4 a_a4 a_v1 a_v2 a_o1 a_o2 a_o3 a_n3c a_buf; do
  r="$(echo "$f" | tr 'a-z_' 'A-Z-' | sed 's/^\(.\)-\(.*\)$/\1-\L\2/')"
  blob "$REPO/lib" "$FX/$f.chiral" "$S/$f.blob" 2>/dev/null || { : >"$S/$f.blob"; say "row $r did not resolve"; }
  echo "fx $r $S/$f.blob" >>"$LINES"
done

# mutant LABEL NEEDLE REPLACEMENT -> a `mut` line: a compiler built from
# prog/compiler.prog over a scratch lib/ with the edit to surface/data, the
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

mutant MK1 '(true c) (false (pos-comp-in r dn))' '(true (cons dn nil)) (false (pos-comp-in r dn))'
mutant MK2 '((pt-name ds) (case t ((t-tcon n as) (name-in n ds)) (_ false)))' '((pt-name ds) (case t ((t-tcon n as) true) (_ false)))'
mutant MK3 '(false (walk sig tgt depth tm))' '(false (pos-ok))'
mutant MK4 '(cons (pair dn (compute-sp tbl d)) (sp-round r tbl base))' '(cons (pair dn (compute-sp (cons (pair dn (sp-yeses (llen Term ps))) tbl) d)) (sp-round r tbl base))'
mutant MK5 '(false (sp-fix ms k nxt base))' '(false nxt)'
mutant MK6 '((tj-st n stk ix lo out) (scc-rev out nil))' '((tj-st n stk ix lo out) out)'
mutant MK7 '(false (sp-fix ms k nxt base))' '(false (sp-round ms nxt base))'
mutant MK8 '((t-ann tm ty)      (refs-of tm (refs-of ty acc)))' '((t-ann tm ty)      acc)'
mutant MK9 '(true (cons (sp-yes) (sp-yeses (- k 1))))' '(true (cons (sp-no) (sp-yeses (- k 1))))'

# the judge, last
judge_build "$REPO/prog/gate-positivity.chiral" gate-positivity-main "$S/judge" \
  || { echo "  FAIL  the judge did not build"; echo "  positivity: 0 passed, 1 failed"; exit 1; }
{ cat "$LINES"; printf 'mode full\n%s' "$MUTS"; } | ( ulimit -s unlimited; "$S/judge" )
