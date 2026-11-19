#!/usr/bin/env bash
# entry-type.sh -- the entry's type against the stub's contract (E270), suite
# phase 68.
#
# The front end of a native gate: it builds and judges nothing itself. Every
# verdict is a row of prog/gate-entry-type.chiral, built with the promoted
# binary through tools/test/judge.sh's `judge_build` and run as this file's
# last command, its inputs handed on stdin as lines. The rows and the mutants
# are listed in the judge's header and in
# docs/elements/specs/E270-entry-type-SPEC.md §4. What is here:
#
#   - the moved Phase 12 fixture
#     tools/test/samples/e270_reject_entry_refinement_trusted.prog (R1) and
#     the fourteen roots under tools/test/samples/e270/, each resolved once
#     under lib:prog and handed in as an `fx` line. Each defines its own
#     compile-main. They import prelude/prelude, ports/stdio and ports/fd,
#     which no mutant edits, so one set of blobs serves every compiler;
#   - prog/e270-entry-probe.prog, resolved over lib/ and again over each
#     mutant's scratch lib/: it imports lowering/compile-front, which the
#     mutants edit;
#   - ME1 to ME6, each a compiler built from prog/compiler.prog over a scratch
#     lib/ with one edit to lowering/compile-front or lowering/compile-all.
#
# Each edit is refused unless its needle occurs exactly once and the file
# changed. A refused edit hands in the base source as the mutant's own, which
# the judge reads red. No `timeout` and no stderr file: every deadline is the
# judge's, through gj-run (records/author-calls.md:546, :547).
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
FX="$HERE/samples/e270"
PROBE="$REPO/prog/e270-entry-probe.prog"
CF=lowering/compile-front.chiral
CA=lowering/compile-all.chiral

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
blob "$REPO/lib" "$HERE/samples/e270_reject_entry_refinement_trusted.prog" "$S/R1.blob" 2>/dev/null \
  || { : >"$S/R1.blob"; say "R1 did not resolve"; }
echo "fx R1 $S/R1.blob" >>"$LINES"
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

m ME1 "$CF" '(subtype 0 (v-primty "I64") d)' 'true'
m ME2 "$CF" '(subtype 1 (clos-apply c (fresh 0)) (v-primty "I64"))' 'true'
m ME3 "$CF" '(conv 0 d (v-tcon "Unit" nil))' 'false'
m ME4 "$CF" '(_ (entry-refused e))' '(_ (fl-ok sig))'
m ME5 "$CA" '(entry-gate sig0 entry)' '(fl-ok sig0)'
m ME6 "$CF" '(entry-gate sig0 name)' '(fl-ok sig0)'

# the judge, last
judge_build "$REPO/prog/gate-entry-type.chiral" gate-entry-type-main "$S/judge" \
  || { echo "  FAIL  the judge did not build"; echo "  entry-type: 0 passed, 1 failed"; exit 1; }
{ cat "$LINES" "$MUTS"; } | ( ulimit -s unlimited; "$S/judge" )
