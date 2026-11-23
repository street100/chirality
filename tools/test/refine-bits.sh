#!/usr/bin/env bash
# refine-bits.sh -- bitwise transfer functions over the refinement domain
# (E275), suite phase 72.
#
# The front end of a native gate: it builds and judges nothing itself. Every
# verdict is a row of prog/gate-refine-bits.chiral, built with the promoted
# binary through tools/test/judge.sh's `judge_build` and run as this file's
# last command, its inputs handed on stdin as lines. The rows and the mutants
# are listed in the judge's header. What is here:
#
#   - the fifteen sources tools/test/samples/e275/*.chiral, each importing
#     prelude/prelude only, resolved under lib:prog and NOT appended: each
#     defines its own compile-main, and a second one fails `duplicate label`;
#   - the six mutants MT1-MT5 and MT7 (SPEC §4's five and the SPEC audit's
#     MT7; MT1, MT4 and MT7 re-aimed by E411 at the interval rules' floor,
#     emptiness and ceiling tests, and MT6's re-aim moved to Phase 201,
#     docs/elements/specs/E411-arithmetic-transfer-functions-over-refinement-SPEC.md §4),
#     each a compiler built from prog/compiler.prog over a scratch lib/ with
#     one edit to typing/refine. The sources import only prelude and the
#     mutants edit only the compiler, so one set of blobs serves the base and
#     every mutant.
#
# Each edit is refused unless its needle occurs exactly once and the file
# changed (tools/test/linear-record.sh's `edit`). No `timeout` and no stderr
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
FX="$HERE/samples/e275"
MOD="typing/refine.chiral"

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
mkdir -p "$S/elf"
{ echo "cc $CC"; echo "tmp $S/elf"; } >"$LINES"
for r in A1 A2 A3 A4 A5 A6 R1 R2 R3 R4 R5 R6 R7 R8 I1; do
  f="$FX/$(echo "$r" | tr 'AIR' 'air').chiral"
  blob "$REPO/lib" "$f" "$S/$r.blob" 2>/dev/null || { : >"$S/$r.blob"; say "source $r did not resolve"; }
  echo "fx $r $S/$r.blob" >>"$LINES"
done

# mutant LABEL NEEDLE REPLACEMENT -> a `mut` line: a compiler built from
# prog/compiler.prog over a scratch lib/ with the edit to typing/refine, the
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

mutant MT1 '(case (<i l 0) (true none) (false (some h)))' '(some h)'
mutant MT2 '(case (and (<=i 1 s) (<=i s 63))' '(case (and (<=i 0 s) (<=i s 64))'
mutant MT3 '(case (and (bt-has a) (bt-has b))' '(case (or (bt-has a) (bt-has b))'
mutant MT4 '(case (<i h l) (true ar-word) (false (rng l h)))' '(rng l h)'
mutant MT5 '(bt-sm (bt-sm (bt-sm (bt-sm (bt-sm (bt-sm h 1) 2) 4) 8) 16) 32)' \
  '(bor h (bor (shr h 1) (bor (shr h 2) (bor (shr h 4) (bor (shr h 8) (bor (shr h 16) (shr h 32)))))))'
mutant MT7 '(constraint (some l) (some h) nil nil)' '(constraint (some l) (some (- h 1)) nil nil)'

# the judge, last
judge_build "$REPO/prog/gate-refine-bits.chiral" gate-refine-bits-main "$S/judge" \
  || { echo "  FAIL  the judge did not build"; echo "  refine-bits: 0 passed, 1 failed"; exit 1; }
{ cat "$LINES"; printf 'mode full\n%s' "$MUTS"; } | ( ulimit -s unlimited; "$S/judge" )
