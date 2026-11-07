#!/usr/bin/env bash
# susp.sh -- the await seam (lib/runtime/susp.chiral): a suspended position as
# data, with a linear continuation that cannot be dropped or run twice.
#
# The front end of a native gate: it builds and judges nothing itself. Every
# verdict is a row of prog/gate-susp.chiral, built with the promoted binary
# through tools/test/judge.sh's `judge_build` and run as this file's last
# command, its inputs handed on stdin as lines. The rows and the mutants are
# listed in the judge's header. What is here:
#
#   - the three fixtures tools/test/samples/susp/P*.chiral, each importing
#     runtime/susp, resolved under lib:prog with a `compile-main` appended;
#   - the two samples prog/samples/susp_reader.prog and susp_fork.prog, built
#     to ELFs with $CC (R1, R2);
#   - four module mutants M1-M4, each a scratch lib/ with one edit to
#     runtime/susp.chiral, over which every fixture and sample is rebuilt and
#     handed to the judge under the mutant's label.
#
# Each edit is refused unless its needle occurs exactly once and the file
# changed (tools/test/shamir-refresh.sh's `edit`). No `timeout` and no stderr
# file: every deadline is the judge's, through gj-run.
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
FX="$HERE/samples/susp"
MOD="runtime/susp.chiral"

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

# fixture LIB SRC OUT -> the ELF built with $CC over LIB
fixture() {
  rm -f "$3"
  blob "$1" "$2" "$S/f.blob" || return 1
  ( ulimit -s unlimited; "$CC" <"$S/f.blob" >"$3" ) || { rm -f "$3"; return 1; }
  [ -s "$3" ] && chmod +x "$3"
}

# rows LIB PREFIX -> the fx and elf lines for every row, built over LIB
rows() {
  local L="$1" pre="$2" r
  for r in P1 P2 P3; do
    blob "$L" "$FX/$r.chiral" "$S/$pre$r.blob" 2>/dev/null || { : >"$S/$pre$r.blob"; say "${pre}fixture $r did not resolve"; }
    printf '(def compile-main (=> I64 I64) (lam (n) 0))\n' >>"$S/$pre$r.blob"
    echo "${pre}fx $r $S/$pre$r.blob"
  done
  fixture "$L" "$REPO/prog/samples/susp_reader.prog" "$S/${pre}R1" || say "${pre}susp_reader did not build"
  fixture "$L" "$REPO/prog/samples/susp_fork.prog"   "$S/${pre}R2" || say "${pre}susp_fork did not build"
  echo "${pre}elf R1 $S/${pre}R1"
  echo "${pre}elf R2 $S/${pre}R2"
}

LINES="$S/lines"
echo "cc $CC" >"$LINES"
rows "$REPO/lib" "" >>"$LINES"

# mutant LABEL NEEDLE REPLACEMENT -> a `mut` line and the rows rebuilt over a
# scratch lib/ with the edit to runtime/susp. A refused edit hands in the base
# as its own mutant source, which the judge reads red.
mutant() {
  local name="$1" L="$S/lib-$1"
  rm -rf "$L"; cp -a "$REPO/lib" "$L"
  [ -L "$L" ] && { say "$name: the scratch lib/ is a symlink"; return 1; }
  if edit "$L/$MOD" "$2" "$3"; then
    cp "$L/$MOD" "$S/$name.src"
    rows "$L" "$name" >>"$LINES"
  else
    cp "$REPO/lib/$MOD" "$S/$name.src"
  fi
  echo "mut $name $REPO/lib/$MOD $S/$name.src" >>"$LINES"
  rm -rf "$L"
}

mutant M1 '((susp-time at k) (k now))' '((susp-time at k) (k 0))'
mutant M2 '((susp-read sk k) (k (woke cond sk)))' '((susp-read sk k) (k (woke (c-hup) sk)))'
mutant M3 '(susp-time (at I64)   (1 k (=> I64 Step)))' '(susp-time (at I64)   (k (=> I64 Step)))'
mutant M4 '(susp-read (1 s Sock) (1 k (=> (1 w Woke) Step)))' '(susp-read (1 s Sock) (k (=> (1 w Woke) Step)))'

# the judge, last
judge_build "$REPO/prog/gate-susp.chiral" gate-susp-main "$S/judge" \
  || { echo "  FAIL  the judge did not build"; echo "  susp: 0 passed, 1 failed"; exit 1; }
{ cat "$LINES"; printf 'mode full\n'; } | ( ulimit -s unlimited; "$S/judge" )
