#!/usr/bin/env bash
# shamir.sh -- Shamir over GF(256) (E220), suite phase 42.
#
# The front end of a native gate: it builds and judges nothing itself. Every
# verdict is a row of prog/gate-shamir.chiral, built with the promoted binary
# through tools/test/judge.sh's `judge_build` and run as this file's last
# command, its inputs handed on stdin as `<key> <value>` lines. The rows and the
# mutants are listed in the judge's header. What is here:
#
#   - the fixture tools/test/samples/e220_shamir_fixture.chiral, built with $CC
#     against lib/: it imports crypto/prim and crypto/shamir, prints, and
#     asserts nothing;
#   - the six module mutants of docs/elements/specs/E220-shamir-over-gf-256-held-SPEC.md
#     §4, each the fixture built over a scratch lib/ with one edit, handed in
#     with the base source and the edited source, so the judge refuses a
#     mutant whose edit changed nothing;
#   - the pins the judge reads in place, and the pin lines it reads them at.
#
# Each edit is refused unless its needle occurs exactly once and the file
# changed (tools/test/gate-judge.sh's `edit`). No `timeout` and no stderr file:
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
FIX="$HERE/samples/e220_shamir_fixture.chiral"
SRC="$REPO/.planning/sources"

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

# fixture LIB OUT -> the fixture ELF built with $CC over LIB
fixture() {
  rm -f "$2"
  ( cd "$REPO" && chirality_blob_file "$1:$REPO/prog" "$FIX" ) >"$S/f.blob" || return 1
  ( ulimit -s unlimited; "$CC" <"$S/f.blob" >"$2" ) || { rm -f "$2"; return 1; }
  [ -s "$2" ] && chmod +x "$2"
}

fixture "$REPO/lib" "$S/fixture" || say "the fixture did not build"

# mutant LABEL FILE NEEDLE REPLACEMENT -> a `mut` line: the fixture built over a
# scratch lib/ with one edit, the base source, and a copy of the edited source.
# A refused edit hands in the base as its own mutant source, which the judge
# reads red.
MUTS=""
mutant() {
  local name="$1" file="$2"
  rm -rf "$S/lib-$name"; cp -a "$REPO/lib" "$S/lib-$name"
  [ -L "$S/lib-$name" ] && { say "$name: the scratch lib/ is a symlink"; return 1; }
  if edit "$S/lib-$name/$file" "$3" "$4"; then
    cp "$S/lib-$name/$file" "$S/$name.src"
    fixture "$S/lib-$name" "$S/$name" || say "$name did not build"
  else
    cp "$REPO/lib/$file" "$S/$name.src"
  fi
  MUTS="${MUTS}mut $name $S/$name $REPO/lib/$file $S/$name.src
"
  rm -rf "$S/lib-$name"
}

mutant M-11D crypto/prim.chiral '(def R283 I64 283)' '(def R283 I64 285)'
mutant M-101 crypto/prim.chiral '(def R283 I64 283)' '(def R283 I64 257)'
mutant M3    crypto/prim.chiral '(def R283 I64 283)' '(def R283 I64 27)'
mutant M-X0  crypto/shamir.chiral '(sh-split-go secret t n coefs 1 (the' '(sh-split-go secret t n coefs 0 (the'
mutant M-K1  crypto/shamir.chiral '(let (ts (sh-take t shares))' '(let (ts (sh-take (- t 1) shares))'
mutant M-DUP crypto/shamir.chiral '(true (px-dup x))' '(true (px-clean))'

# the judge, last
judge_build "$REPO/prog/gate-shamir.chiral" gate-shamir-main "$S/judge" \
  || { echo "  FAIL  the judge did not build"; echo "  shamir: 0 passed, 1 failed"; exit 1; }
printf 'fixture %s\ntss %s\ntss-meta %s\nfips %s\nfips-meta %s\ntss-line secret 1093\ntss-line share1 1097\ntss-line share2 1099\nfips-line 453\nfips-line 496\nmode full\n%s' \
  "$S/fixture" "$SRC/TSSDRAFT.txt" "$SRC/TSSDRAFT.meta" "$SRC/FIPS197.txt" "$SRC/FIPS197.meta" "$MUTS" \
  | ( ulimit -s unlimited; "$S/judge" )
