#!/usr/bin/env bash
# transparent.sh -- the transparent one-field type (E265), suite phase 90.
#
# The front end of a native gate: it builds and judges nothing itself. Every
# verdict is a row of prog/gate-transparent.chiral, built with the promoted
# binary through tools/test/judge.sh's `judge_build` and run as this file's
# last command, its inputs handed on stdin as lines. The rows and the mutants
# are listed in the judge's header and in
# docs/elements/specs/E265-transparent-one-field-type-single-SPEC.md §4. What is
# here:
#
#   - the R subjects tools/test/samples/e265/*.prog, each resolved once under
#     lib:prog; the judge compiles each with the compiler under test, the
#     candidate when CHIRALITY_COMPILE names one, else the promoted binary, and
#     runs it under `ulimit -s 8192`. Every subject imports only prelude/ and
#     ports/, which no mutant edits;
#   - the generator prog/e265-transparent.prog, resolved through `judge_blob`
#     with e265-transparent-main as compile-main, over lib/ and again over each
#     mutant's scratch lib/, since it imports what a mutant edits; the judge
#     compiles it with the compiler under test and reads its lines;
#   - the ten mutants MW to MD of SPEC §4, each one edit to lowering/tal/erase.
#
# Each edit is refused unless its needle occurs exactly once and the file
# changed (tools/test/region-buffer.sh's `edit`). A refused edit hands in the
# base source as the mutant's own, which the judge reads red. No `timeout` and
# no stderr file: every deadline is the judge's, through gj-run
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
FX="$HERE/samples/e265"
GEN="$REPO/prog/e265-transparent.prog"
ERA=lowering/tal/erase.chiral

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
# genblob LIB OUT -> the generator over LIB, e265-transparent-main as compile-main
genblob() { JB_LIB="$1" judge_blob "$GEN" e265-transparent-main >"$2"; }

LINES="$S/lines"
mkdir -p "$S/elf"
{ echo "cc $CC"; echo "tmp $S/elf"; } >"$LINES"

# every R subject, by row; one that does not resolve hands in an empty blob,
# which the judge reads red
for f in "$FX"/r*.prog; do
  n="$(basename "$f" .prog)"; id="$(echo "${n%%_*}" | tr r R)"
  blob "$REPO/lib" "$f" "$S/$id.blob" 2>/dev/null || { : >"$S/$id.blob"; say "$id did not resolve"; }
  echo "fx $id $S/$id.blob" >>"$LINES"
done
genblob "$REPO/lib" "$S/gen.base" 2>/dev/null || { : >"$S/gen.base"; say "the generator did not resolve"; }
echo "gen base $S/gen.base" >>"$LINES"

# m LABEL NEEDLE REPLACEMENT -> a `mut` line: the generator over a scratch lib/
# with one edit to $ERA, the base source, and the edited copy
MUTS="$S/muts"; : >"$MUTS"
m() {
  local name="$1" L="$S/lib-$1"
  rm -rf "$L"; cp -a "$REPO/lib" "$L"
  [ ! -L "$L" ] || { say "$name: the scratch lib/ is a symlink"; exit 2; }
  if edit "$L/$ERA" "$2" "$3"; then
    cp "$L/$ERA" "$S/$name.src"
    genblob "$L" "$S/$name.gen" 2>/dev/null || { : >"$S/$name.gen"; say "$name's generator did not resolve"; }
  else
    cp "$REPO/lib/$ERA" "$S/$name.src"; : >"$S/$name.gen"
  fi
  echo "mut $name $S/$name.gen $REPO/lib/$ERA $S/$name.src" >>"$MUTS"
  rm -rf "$L"
}

m MW '((cons f more) (case more (nil true) (_ false)))' \
     '((cons f more) (case more (nil true) ((cons g more2) (case more2 (nil true) (_ false)))))'
m MR '(nil (tp-pair d src acc))' '(nil acc)'
m MT '(nil (dc-carrier))' '(nil (dc-transparent))'
m MN '(nil (dc-carrier))' '(nil (dc-enum))'
m MC '((cons c r) (case r (nil (dctor-one-field c)) (_ false)))' '((cons c r) (dctor-one-field c))'
m MS '(true (some op))' '(true (none))'
m MF '(def field-word-rows (List Str) (cons "bover" nil))' '(def field-word-rows (List Str) nil)'
m MQ '(none (case (cw-lookup crossing-wraps op) ((some w) true) (none false)))' '(none false)'
m MX '(case (and (seam-lowered? op) (not (str-mem op field-word-rows)))' '(case (not (str-mem op field-word-rows))'
m MD '(case (<i 1 (tp-count k ds 0)) (true (some k)) (false (tp-twice r ds)))' '(case false (true (some k)) (false (tp-twice r ds)))'

# the judge, last
judge_build "$REPO/prog/gate-transparent.chiral" gate-transparent-main "$S/judge" \
  || { echo "  FAIL  the judge did not build"; echo "  transparent: 0 passed, 1 failed"; exit 1; }
{ cat "$LINES" "$MUTS"; } | ( ulimit -s unlimited; "$S/judge" )
