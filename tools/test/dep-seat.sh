#!/usr/bin/env bash
# dep-seat.sh -- a dependent seat is a pure seat (E277), suite phase 74.
#
# The front end of a native gate: it builds and judges nothing itself. Every
# verdict is a row of prog/gate-dep-seat.chiral, built with the promoted
# binary through tools/test/judge.sh's `judge_build` and run as this file's
# last command, its inputs handed on stdin as lines. The rows, the census
# seats and the mutants are listed in the judge's header. What is here:
#
#   - the thirty-six row sources tools/test/samples/e277/*.chiral, resolved
#     under lib:prog and NOT appended: each holds its own compile-main. None
#     imports typing/kernel, which every mutant edits, so one set of blobs
#     serves the base and every mutant;
#   - the census's files, `git ls-files lib prog` narrowed to .chiral, .port
#     and .prog, as tools/test/shape-census.sh reads them, so an untracked
#     file never counts;
#   - the eight mutants MK1-MK8 (SPEC §4), each a compiler built from
#     prog/compiler.prog over a scratch lib/ with one edit to typing/kernel.
#
# Each edit is refused unless its needle occurs exactly once and the file
# changed (tools/test/linear-record.sh's `edit`). No `timeout` and no stderr
# file: every deadline is the judge's, through gj-run (records/author-calls.md:546, :547).
# Nothing an R or C row builds is run; the judge runs A1's ELF alone.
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
FX="$HERE/samples/e277"
MOD="typing/kernel.chiral"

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
mkdir -p "$S/out"
{ echo "cc $CC"; echo "tmp $S/out"; } >"$LINES"
for r in R1:r01_t7 R2:r02_m4a R3:r03_c1 R4:r04_c2 R5:r05_c3 R6:r06_c4 R7:r07_a5 R8:r08_m4b \
         R9:r09_d1 R10:r10_d2 R11:r11_w2 R12:r12_w3 \
         C01:c01 C02:c02 C03:c03 C04:c04 C05:c05 C06:c06 C07:c07 C08:c08 C09:c09 C10:c10 C11:c11 C12:c12 \
         C13:c13 C14:c14 C15:c15 C16:c16 C17:c17 C18:c18 C19:c19 \
         A1:a1_c6 A2:a2_fill A3:a3_t8 A4:a4_nested P1:p1_chain; do
  id="${r%%:*}"; f="$FX/${r#*:}.chiral"
  blob "$REPO/tools/test/samples/e277/mods:$REPO/lib" "$f" "$S/$id.blob" 2>/dev/null || { : >"$S/$id.blob"; say "source $id did not resolve"; }
  echo "fx $id $S/$id.blob" >>"$LINES"
done
git -C "$REPO" ls-files lib prog | grep -E '\.(chiral|port|prog)$' | sed "s|^|src $REPO/|" >>"$LINES"

# mutant LABEL NEEDLE REPLACEMENT -> a `mut` line: a compiler built from
# prog/compiler.prog over a scratch lib/ with the edit to typing/kernel, the
# base source and a copy of the edited source. A refused edit hands in the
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

DEP='(or (clos-uses0 cod) (clos-uses0 (vseat-row s)))'
mutant MK1 "$DEP" 'false'
mutant MK2 "$DEP" 'true'
mutant MK3 '(qeq q (q0))' '(or (qeq q (q0)) (qeq q (q1)))'
mutant MK4 '(or (ub-at b depth d) (or (ub-at b (+ depth 1) (seat-row s)) (ub-at b (+ depth 1) c))))' \
  '(or (ub-at b (+ depth 1) (seat-row s)) (ub-at b (+ depth 1) c)))'
mutant MK5 '(or (ub-at b depth sc) (or (ub-arms b depth arms) (ub-mb b depth df)))' 'false'
mutant MK6 "$DEP" '(clos-uses0 cod)'
mutant MK7 '((t-prim n) true)' '((t-prim n) true) ((t-con dn cn as) true)'
mutant MK8 '(case (row-vle lvl amb seat-none)' '(case false'

# the judge, last
judge_build "$REPO/prog/gate-dep-seat.chiral" gate-dep-seat-main "$S/judge" \
  || { echo "  FAIL  the judge did not build"; echo "  dep-seat: 0 passed, 1 failed"; exit 1; }
{ cat "$LINES"; printf 'mode full\n%s' "$MUTS"; } | ( ulimit -s unlimited; "$S/judge" )
