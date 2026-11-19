#!/usr/bin/env bash
# arm-own-type.sh -- a case arm resolved inside its scrutinee's own data type
# (E322), suite phase 122.
#
# The front end of a native gate: it builds and judges nothing itself. Every
# verdict is a row of prog/gate-arm-own-type.chiral, built with the promoted
# binary through tools/test/judge.sh's `judge_build` and run as this file's
# last command, its inputs handed on stdin as lines. The rows and the mutants
# are listed in the judge's header and in
# docs/elements/specs/E322-case-arm-resolved-inside-scrutinees-SPEC.md §4. What
# is here:
#
#   - the fixtures tools/test/samples/le42/s*.prog, each resolved once under
#     lib:prog. They load no module under lowering/, and every mutant edits
#     one file there, so one blob set serves the promoted compiler and every
#     mutant;
#   - tools/test/samples/le42/proj-unit.prog (row PU), resolved over lib/;
#   - MN, MC, MT: each a compiler built from prog/compiler.prog over a scratch
#     lib/ with one edit to lib/lowering/upper/closconv.chiral; MS: the
#     promoted compiler with proj-unit.prog resolved over a scratch lib/ whose
#     find-projs-add drops the domain test.
#
# Each edit is refused unless its needle occurs exactly once and the file
# changed (tools/test/linear-record.sh's `edit`). A refused edit hands in the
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

S="$(mktemp -d)"
trap 'rm -rf "$S"' EXIT
FX="$HERE/samples/le42"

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
{ echo "cc $CC"; echo "scratch $S/elf"; } >"$LINES"
for id in s1 s2 s2c s4 s4l s5 s6 s7; do
  blob "$REPO/lib" "$FX/$id.prog" "$S/$id.blob" 2>/dev/null || { : >"$S/$id.blob"; say "fixture $id did not resolve"; }
  echo "fx $id $S/$id.blob" >>"$LINES"
done
blob "$REPO/lib" "$FX/proj-unit.prog" "$S/PU.blob" 2>/dev/null || { : >"$S/PU.blob"; say "proj-unit.prog did not resolve"; }
echo "fx PU $S/PU.blob" >>"$LINES"

# mutant LABEL FILE NEEDLE REPLACEMENT -> a `mut` line: a compiler built from
# prog/compiler.prog over a scratch lib/ with the edit to FILE, the base FILE, a
# copy of the edited one, and the base PU blob.
MUTS=""
mutant() {
  local name="$1" mod="$2" L="$S/lib-$1" ok=1
  rm -rf "$L"; cp -a "$REPO/lib" "$L"
  [ -L "$L" ] && { say "$name: the scratch lib/ is a symlink"; return 1; }
  rm -f "$S/$name"
  edit "$L/$mod" "$3" "$4" || ok=0
  if [ "$ok" = 1 ]; then
    cp "$L/$mod" "$S/$name.src"
    ( cd "$REPO" && chirality_blob_file "$L:$REPO/prog" prog/compiler.prog ) >"$S/$name.cblob" \
      && ( ulimit -s unlimited; "$CC" <"$S/$name.cblob" >"$S/$name" ) && [ -s "$S/$name" ] && chmod +x "$S/$name" \
      || { rm -f "$S/$name"; say "$name did not build"; }
  else
    cp "$REPO/lib/$mod" "$S/$name.src"
  fi
  MUTS="${MUTS}mut $name $S/$name $REPO/lib/$mod $S/$name.src $S/PU.blob
"
  rm -rf "$L" "$S/$name.cblob"
}

# MS, a library mutant: the promoted compiler, proj-unit.prog over the scratch lib/
mutant_lib() {
  local name="$1" mod="$2" L="$S/lib-$1"
  rm -rf "$L"; cp -a "$REPO/lib" "$L"
  if edit "$L/$mod" "$3" "$4"; then cp "$L/$mod" "$S/$name.src"; else cp "$REPO/lib/$mod" "$S/$name.src"; fi
  blob "$L" "$FX/proj-unit.prog" "$S/$name.pu.blob" 2>/dev/null || : >"$S/$name.pu.blob"
  MUTS="${MUTS}mut $name $CC $REPO/lib/$mod $S/$name.src $S/$name.pu.blob
"
  rm -rf "$L"
}

C=lowering/upper/closconv.chiral
mutant MN "$C" '(case rdn' \
  '(case (the (Maybe Str) (case (m-lookup Str (List (Pair Str (List Core))) str-cmp c cm) ((none) none) ((some ps) (case ps ((nil) none) ((cons p r) (case p ((pair dn fs) (some dn))))))))'
mutant MC "$C" '((some fs) (case (=i (cc-llen fs) (slen vs))' '((some fs) (case true'
mutant MT "$C" '(case (arm-mem h sv) (true (some h)) (false (arm-one sv)))' '(arm-one sv)'
mutant_lib MS lowering/upper/specialize-singleton.chiral \
  '((some idx) (case ty ((t-pi q s dom cod m) (case dom ((t-tcon tn as) (case (str-eq tn dname) (true (cons (pair nm idx) rest)) (false rest))) (_ rest))) (_ rest)))' \
  '((some idx) (cons (pair nm idx) rest))'

# the judge, last
judge_build "$REPO/prog/gate-arm-own-type.chiral" gate-arm-own-type-main "$S/judge" \
  || { echo "  FAIL  the judge did not build"; echo "  arm-own-type: 0 passed, 1 failed"; exit 1; }
{ cat "$LINES"; printf 'mode full\n%s' "$MUTS"; } | ( ulimit -s unlimited; "$S/judge" )
