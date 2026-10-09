#!/usr/bin/env bash
# shamir-refresh.sh -- shares refreshed and re-issued over E220 (E221), suite
# phase 43.
#
# The front end of a native gate: it builds and judges nothing itself. Every
# verdict is a row of prog/gate-shamir-refresh.chiral, built with the promoted
# binary through tools/test/judge.sh's `judge_build` and run as this file's
# last command, its inputs handed on stdin as `<key> <value>` lines. The rows
# and the mutants are listed in the judge's header. What is here:
#
#   - the fixture tools/test/samples/e221_refresh_fixture.chiral, built with $CC
#     against lib/: it imports crypto/shamir-refresh and crypto/shamir, prints,
#     and asserts nothing;
#   - the compile rows' sources e221_c1_once.chiral and e221_c2_twice.chiral,
#     RESOLVED here to blobs and compiled by the judge through gj-run;
#   - the eight module mutants of docs/elements/specs/E221-shares-refreshed-re-issued-over-SPEC.md
#     §4, each the fixture and the two blobs over a scratch lib/ with its edit,
#     and M-REUSE, a fixture copy with one edit; each handed in with the base
#     source and the edited source, so the judge refuses an edit that changed
#     nothing;
#   - the TSSDRAFT pin the judge reads EXP and LOG from in place.
#
# Each edit is refused unless its needle occurs exactly once and the file
# changed (tools/test/shamir.sh's `edit`). No `timeout` and no stderr file:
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
FIX="$HERE/samples/e221_refresh_fixture.chiral"
C1="$HERE/samples/e221_c1_once.chiral"
C2="$HERE/samples/e221_c2_twice.chiral"
MOD="crypto/shamir-refresh.chiral"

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

# fixture LIB SRC OUT -> the fixture ELF built with $CC over LIB
fixture() {
  rm -f "$3"
  blob "$1" "$2" "$S/f.blob" || return 1
  ( ulimit -s unlimited; "$CC" <"$S/f.blob" >"$3" ) || { rm -f "$3"; return 1; }
  [ -s "$3" ] && chmod +x "$3"
}

fixture "$REPO/lib" "$FIX" "$S/fixture" || say "the fixture did not build"
blob "$REPO/lib" "$C1" "$S/c1.blob" || say "e221_c1_once did not resolve"
blob "$REPO/lib" "$C2" "$S/c2.blob" || say "e221_c2_twice did not resolve"

# mutant LABEL NEEDLE REPLACEMENT [NEEDLE2 REPLACEMENT2] -> a `mut` line: the
# fixture and the two compile blobs over a scratch lib/ with the edit(s) to
# crypto/shamir-refresh, the base source, and a copy of the edited source. A
# refused edit hands in the base as its own mutant source, which the judge
# reads red.
MUTS=""
mutant() {
  local name="$1" L="$S/lib-$1" ok=1
  rm -rf "$L"; cp -a "$REPO/lib" "$L"
  [ -L "$L" ] && { say "$name: the scratch lib/ is a symlink"; return 1; }
  edit "$L/$MOD" "$2" "$3" || ok=0
  [ "$ok" = 1 ] && [ $# -ge 5 ] && { edit "$L/$MOD" "$4" "$5" || ok=0; }
  if [ "$ok" = 1 ]; then
    cp "$L/$MOD" "$S/$name.src"
    fixture "$L" "$FIX" "$S/$name" || say "$name did not build"
    blob "$L" "$C1" "$S/$name.c1" || say "$name: c1 did not resolve"
    blob "$L" "$C2" "$S/$name.c2" || say "$name: c2 did not resolve"
  else
    cp "$REPO/lib/$MOD" "$S/$name.src"
  fi
  MUTS="${MUTS}mut $name $S/$name $REPO/lib/$MOD $S/$name.src $S/$name.c1 $S/$name.c2
"
  rm -rf "$L"
}

mutant M-OLDIX '(rf-ok (sr-wrap nix ns))' '(rf-ok (sr-wrap six ns))'
mutant M-CLIMB '(case (<i cur nix)' '(case (not (=i cur nix))'
mutant M-WX    '(share x (sr-at x ss))' '(share x (sr-at (+ x 1) ss))'
mutant M-X0    '(case (=i x 0)' '(case (=i x 999)'
mutant M-MIX   '(false (ix-mixed i (sr-six s)))' '(false (sr-ix-go i r))'
mutant M-STALE '(case (=i six cur)' '(case true' '(case (=i cur six)' '(case true'
mutant M-KEEP  '(let (sp (sh-split s t n coefs))' '(let (sp (spl-ok (sr-at-all 1 n ss)))'
mutant M-LIN   '(declare sr-refresh (-> I64 I64 I64 Bytes I64 (1 l (List RShare)) RefreshR))' \
               '(declare sr-refresh (-> I64 I64 I64 Bytes I64 (List RShare) RefreshR))'

# M-REUSE: the fixture's rr section handed the old coefficient string as new
cp "$FIX" "$S/reuse.chiral"
if edit "$S/reuse.chiral" '(def fz-rr-new Bytes (fz-gen 4 31 0 16))' '(def fz-rr-new Bytes (fz-gen 3 29 0 16))'; then
  fixture "$REPO/lib" "$S/reuse.chiral" "$S/M-REUSE" || say "M-REUSE did not build"
else
  cp "$FIX" "$S/reuse.chiral"
fi
MUTS="${MUTS}mut M-REUSE $S/M-REUSE $FIX $S/reuse.chiral $S/c1.blob $S/c2.blob
"

# the judge, last
judge_build "$REPO/prog/gate-shamir-refresh.chiral" gate-shamir-refresh-main "$S/judge" \
  || { echo "  FAIL  the judge did not build"; echo "  shamir-refresh: 0 passed, 1 failed"; exit 1; }
printf 'fixture %s\ntss %s\ncc %s\nc1 %s\nc2 %s\nmode full\n%s' \
  "$S/fixture" "$REPO/.planning/sources/TSSDRAFT.txt" "$CC" "$S/c1.blob" "$S/c2.blob" "$MUTS" \
  | ( ulimit -s unlimited; "$S/judge" )
