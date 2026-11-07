#!/usr/bin/env bash
# seal.sh -- the sandboxed seal (E258), suite phase 60.
#
# The front end of a native gate: it builds and judges nothing itself. Every
# verdict is a row of prog/gate-seal.chiral, built with the promoted binary
# through tools/test/judge.sh's `judge_build` and run as this file's last
# command, its inputs handed on stdin as lines. The rows and the mutants are
# listed in the judge's header and in
# docs/elements/specs/E258-sandboxed-seal-SPEC.md §4. What is here:
#
#   - the roots tools/test/samples/e258/*.prog, each resolved once under
#     lib:prog; the judge compiles each with the compiler under test, the
#     candidate when CHIRALITY_COMPILE names one, else the promoted binary.
#     Every root imports only prelude/ and memory/seal, which no mutant
#     edits, so one blob serves every compiler;
#   - prog/e258-seal-probe.prog, resolved over lib/ and again over each
#     mutant's scratch lib/, since it imports the front end a mutant edits;
#   - the five mutants MS1 to MS5 of SPEC §4, each a compiler built from
#     prog/compiler.prog over a scratch lib/ with its edit.
#
# Each edit is refused unless its needle occurs exactly once and the file
# changed (tools/test/closure-dispatch.sh's `edit`). A refused edit hands in
# the base source as the mutant's own, which the judge reads red. No
# `timeout` and no stderr file: every deadline is the judge's, through gj-run
# (records/author-calls.md:546, :547).
set -uo pipefail

HERE="$(cd "$(dirname "$0")" && pwd)"
REPO="$(cd "$HERE/../.." && pwd)"

CC="${CHIRALITY_COMPILE:-}"
[ -n "$CC" ] || CC="$REPO/bin/chirality-bin"
[ -x "$CC" ] || { echo "no compiler found (bin/chirality-bin)"; exit 2; }
JB_REPO="$REPO"
# shellcheck disable=SC1091
. "$HERE/judge.sh"
# each mutant's lib/ is a scratch tree (bin/chirality-resolve.sh:80-82)
export CHIRALITY_NO_CACHE=1

S="$(mktemp -d)"
trap 'rm -rf "$S"' EXIT
FX="$HERE/samples/e258"
PROBE="$REPO/prog/e258-seal-probe.prog"
SLE=lowering/upper/seal-erase.chiral
LDR=module/loader.chiral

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
echo "cc $CC" >"$LINES"
echo "tmp $S/elf" >>"$LINES"

# every root, by name; a root that does not resolve hands in an empty blob,
# which the judge reads red
for f in "$FX"/*.prog; do
  n="$(basename "$f" .prog)"
  blob "$REPO/lib" "$f" "$S/$n.blob" 2>/dev/null || { : >"$S/$n.blob"; say "$n did not resolve"; }
  echo "fx $n $S/$n.blob" >>"$LINES"
done
blob "$REPO/lib" "$PROBE" "$S/base.probe" 2>/dev/null || { : >"$S/base.probe"; say "the probe did not resolve"; }
echo "probe base $S/base.probe" >>"$LINES"

# mutant LABEL MOD STATUS -> `mut` and `probe` lines; the caller has edited
# $S/lib-LABEL/MOD, STATUS 0, or had the edit refused
mutant() {
  local name="$1" mod="$2" ok="$3" L="$S/lib-$1"
  rm -f "$S/$name"
  if [ "$ok" = 0 ]; then
    cp "$L/$mod" "$S/$name.src"
    ( cd "$REPO" && chirality_blob_file "$L:$REPO/prog" prog/compiler.prog ) >"$S/$name.cblob" \
      && ( ulimit -s unlimited; "$CC" <"$S/$name.cblob" >"$S/$name" ) && [ -s "$S/$name" ] && chmod +x "$S/$name" \
      || { rm -f "$S/$name"; say "$name did not build"; }
  else
    cp "$REPO/lib/$mod" "$S/$name.src"
  fi
  blob "$L" "$PROBE" "$S/$name.probe" 2>/dev/null || { : >"$S/$name.probe"; say "the probe did not resolve over $name's lib/"; }
  echo "probe $name $S/$name.probe" >>"$LINES"
  echo "mut $name $S/$name $REPO/lib/$mod $S/$name.src" >>"$MUTS"
  rm -rf "$L" "$S/$name.cblob"
}
# scratch LABEL -> a fresh copy of lib/ at $S/lib-LABEL, never a symlink
scratch() {
  rm -rf "$S/lib-$1"; cp -a "$REPO/lib" "$S/lib-$1"
  [ ! -L "$S/lib-$1" ] || { say "$1: the scratch lib/ is a symlink"; exit 2; }
}
MUTS="$S/muts"; : >"$MUTS"
# m LABEL MOD NEEDLE REPLACEMENT
m() { scratch "$1"; edit "$S/lib-$1/$2" "$3" "$4"; mutant "$1" "$2" "$?"; }

m MS1 "$SLE" '(str-eq n "seal")' 'false'
m MS2 "$SLE" '(true (t-var (- i 2)))' '(true (t-var i))'
m MS3 "$LDR" '(case (conv 0 (eval-term nil tyt) (eval-term nil seal-fixed-ty))' '(case true'
m MS4 "$LDR" '(lam (s) (seal-unit-decl? (sig-data s "Unit"))))' '(lam (s) true))'
m MS5 "$SLE" '(lam (b) (case b (true (t-con "Unit" "unit" nil)) (false (t-tcon "Unit" nil)))))' \
             '(lam (b) (case b (true (t-tcon "Unit" nil)) (false (t-con "Unit" "unit" nil)))))'

# the judge, last
judge_build "$REPO/prog/gate-seal.chiral" gate-seal-main "$S/judge" \
  || { echo "  FAIL  the judge did not build"; echo "  seal: 0 passed, 1 failed"; exit 1; }
{ cat "$LINES" "$MUTS"; } | ( ulimit -s unlimited; "$S/judge" )
