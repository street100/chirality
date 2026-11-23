#!/usr/bin/env bash
# refine-arith.sh -- arithmetic transfer functions over the refinement domain
# (E411), suite phase 201.
#
# The front end of a native gate: it builds and judges nothing itself. Every
# verdict is a row of prog/gate-refine-arith.chiral, built with the promoted
# binary through tools/test/judge.sh's `judge_build` and run as this file's
# last command, its inputs handed on stdin as lines. The rows and the mutants
# are listed in the judge's header. What is here:
#
#   - the 93 roots: the 89 sources tools/test/samples/e411/*.chiral and the
#     four module roots L2, L2n, L3, L3n under tools/test/samples/e411/mods/e411/,
#     each resolved over tools/test/samples/e411/mods:lib:prog
#     (tools/test/dep-seat.sh's form). A blob holding no `(def compile-main`
#     has bin/chirality's check entry appended (bin/chirality:181), so each
#     sample stays the probe that was measured;
#   - the nine mutants M1-M6, MT1, MT6 and MT7 (E411 SPEC §4), each a compiler
#     built from prog/compiler.prog over a scratch lib/ with one edit to the
#     module the mutant names, typing/refine or typing/kernel. The roots
#     import no module a mutant edits, so one set of blobs serves the base and
#     every mutant.
#
# Each edit is refused unless its needle occurs exactly once and the file
# changed (tools/test/refine-bits.sh's `edit`). No `timeout` and no stderr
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
FX="$HERE/samples/e411"
MODS="$FX/mods"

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

# blob SRC OUT -> SRC resolved over the sample modules, lib and prog, with
# bin/chirality's check entry appended when the blob holds no compile-main
blob() {
  ( cd "$REPO" && chirality_blob_file "$MODS:$REPO/lib:$REPO/prog" "$1" ) >"$2" || return 1
  grep -q '(def compile-main' "$2" \
    || printf '(def compile-main (=> I64 I64) (lam (chirality-check-arg) 0))\n' >>"$2"
}

LINES="$S/lines"
mkdir -p "$S/elf"
{ echo "cc $CC"; echo "tmp $S/elf"; } >"$LINES"
ROWS="a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 h2 h3 l1 lc1 L2 L3
      c01 c02 c03 c04 c05 c06 c07 c08 c09 c10 i1
      r1 r2 r3 r4 r5 r6 r7 r8 r9 r10 r11 r12 h3n l1n-digit l1n-mul L2n L3n
      x01 x02 x03 x04 x05 x06 x07 x08 x09 x10 x11 x12 x13 x14 x15 x16 x17
      s01 s02 s03 s04 s05 s06 s07 s08 b01 b02 b03 b04 b05 b06 b07 b08
      y01 y02 y03 y04 y05 y06 y07 y08 y09 y10 y11 y12 y13 y14 y15"
for r in $ROWS; do
  case "$r" in
    L2)  f="$MODS/e411/shamir.chiral" ;;
    L2n) f="$MODS/e411/shamir-neg.chiral" ;;
    L3)  f="$MODS/e411/shamir-refresh.chiral" ;;
    L3n) f="$MODS/e411/shamir-refresh-neg.chiral" ;;
    *)   f="$FX/$r.chiral" ;;
  esac
  blob "$f" "$S/$r.blob" 2>/dev/null || { : >"$S/$r.blob"; say "source $r did not resolve"; }
  echo "fx $r $S/$r.blob" >>"$LINES"
done

# mutant LABEL MODULE NEEDLE REPLACEMENT -> a `mut` line: a compiler built
# from prog/compiler.prog over a scratch lib/ with the edit to MODULE, the
# base source, and a copy of the edited source. A refused edit hands in the
# base as its own mutant source, which the judge reads red.
MUTS=""
mutant() {
  local name="$1" mod="$2" L="$S/lib-$1"
  rm -rf "$L"; cp -a "$REPO/lib" "$L"
  [ -L "$L" ] && { say "$name: the scratch lib/ is a symlink"; return 1; }
  rm -f "$S/$name"
  if edit "$L/$mod" "$3" "$4"; then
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

R="typing/refine.chiral"
K="typing/kernel.chiral"
M3N='(case (and (and (ar-mul-ok a1 a2) (ar-mul-ok a1 b2)) (and (ar-mul-ok b1 a2) (ar-mul-ok b1 b2)))'
mutant M1 "$R" '(case (and (ar-add-ok a1 a2) (ar-add-ok b1 b2))' '(case true'
mutant M2 "$R" '(true (c-atom c (s-le) (- h 1)))' '(true (c-atom c (s-le) (- h 2)))'
mutant M3 "$R" "$M3N" '(case true'
mutant M4 "$R" '(rng (ar-mn (ar-mn p q) (ar-mn r s)) (ar-mx (ar-mx p q) (ar-mx r s)))' '(rng p s)'
mutant M5 "$R" "$M3N" '(case (and (ar-mul-ok a1 a2) (ar-mul-ok b1 b2))'
mutant M6 "$K" '(let (ix (- (- (ctx-len c) 1) lvl))' '(let (ix lvl)'
mutant MT1 "$R" '(case (<i l 0) (true none) (false (some h)))' '(some h)'
mutant MT6 "$R" '(h (case hi (none bt-top) ((some x) x)))' '(h (case hi (none 255) ((some x) x)))'
mutant MT7 "$R" '(constraint (some l) (some h) nil nil)' '(constraint (some l) (some (- h 1)) nil nil)'

# the judge, last
judge_build "$REPO/prog/gate-refine-arith.chiral" gate-refine-arith-main "$S/judge" \
  || { echo "  FAIL  the judge did not build"; echo "  refine-arith: 0 passed, 1 failed"; exit 1; }
{ cat "$LINES"; printf 'mode full\n%s' "$MUTS"; } | ( ulimit -s unlimited; "$S/judge" )
