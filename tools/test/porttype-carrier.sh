#!/usr/bin/env bash
# porttype-carrier.sh -- every porttype is carried as its own name (E383), suite
# phase 177.
#
# The front end of a native gate: it builds and judges nothing itself. Every
# verdict is a row of prog/gate-porttype-carrier.chiral, built with the promoted
# binary through tools/test/judge.sh's `judge_build` and run as this file's last
# command, its inputs handed on stdin as lines. The rows and the mutants are
# listed in the judge's header and in
# docs/elements/specs/E383-every-porttype-carried-own-name-SPEC.md §4. What is
# here:
#
#   - the generator prog/e383-porttype-carrier.prog, resolved through
#     `judge_blob` over lib/ itself; the judge compiles it with the compiler
#     under test, the candidate when CHIRALITY_COMPILE names one, else the
#     promoted binary, and runs it over each fixture blob below;
#   - the fixture tools/test/samples/e383/carrier.chiral and the seven
#     shared-name fixtures n1.chiral to n7.chiral, each resolved under lib/ and
#     prog/; n2 and n4 a second time with a trivial compile-main appended, the
#     composition `chirality check` makes (bin/chirality cmd_check), for N8;
#   - prog/samples/e123_porttype_carrier.prog and
#     prog/scriba/samples/t7_pty_cap.prog resolved, for S1 and S2;
#   - the eight mutants of SPEC §4, MN MK MD MI MB each one edit to
#     lib/lowering/compile-front.chiral and MG ML MA each one edit to
#     lib/module/loader.chiral, and the same generator over that edited lib/.
#
# Each edit is refused unless its needle occurs exactly once and the file
# changed (tools/test/n-ary-return.sh's `edit`). A refused edit hands in the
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
# each lib/ here is a scratch tree (bin/chirality-resolve.sh:80-82)
export CHIRALITY_NO_CACHE=1

S="$(mktemp -d)"
trap 'rm -rf "$S"' EXIT
GP="$REPO/prog/e383-porttype-carrier.prog"
FX="$HERE/samples/e383"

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

# blob FILE OUT -> OUT: FILE resolved under lib/ and prog/
blob() { ( cd "$REPO" && chirality_blob_file "$REPO/lib:$REPO/prog" "$1" ) >"$2" 2>/dev/null || { : >"$2"; say "$1 did not resolve"; }; }

# gen LIB OUT -> OUT: the generator over LIB
gen() {
  JB_LIB="$1" judge_blob "$GP" e383-porttype-carrier-main >"$2" 2>/dev/null || { : >"$2"; say "the generator over $1 did not resolve"; }
}

LINES="$S/lines"
mkdir -p "$S/run"
{ echo "cc $CC"; echo "tmp $S/run"; } >"$LINES"
blob "$FX/carrier.chiral" "$S/fix.blob"; echo "fix $S/fix.blob" >>"$LINES"
for k in 1 2 3 4 5 6 7; do
  blob "$FX/n$k.chiral" "$S/n$k.blob"; echo "n$k $S/n$k.blob" >>"$LINES"
done
for k in 2 4; do
  cp "$S/n$k.blob" "$S/n${k}c.blob"
  printf '(def compile-main (=> I64 I64) (lam (chirality-check-arg) 0))\n' >>"$S/n${k}c.blob"
  echo "n${k}c $S/n${k}c.blob" >>"$LINES"
done
blob "$REPO/prog/samples/e123_porttype_carrier.prog" "$S/s1.blob"; echo "s1 $S/s1.blob" >>"$LINES"
blob "$REPO/prog/scriba/samples/t7_pty_cap.prog" "$S/s2.blob"; echo "s2 $S/s2.blob" >>"$LINES"
L="$S/lib-base"; rm -rf "$L"; cp -a "$REPO/lib" "$L"
[ ! -L "$L" ] || { say "the scratch lib/ is a symlink"; exit 2; }
gen "$L" "$S/gen.blob"
rm -rf "$L"
echo "gen $S/gen.blob" >>"$LINES"

# m LABEL FILE NEEDLE REPLACEMENT -> a `mut` line: the generator over a scratch
# lib/ with one edit to FILE, the base source, and the edited copy
MUTS="$S/muts"; : >"$MUTS"
m() {
  local name="$1" f="$2" L="$S/lib-$1"
  rm -rf "$L"; cp -a "$REPO/lib" "$L"
  [ ! -L "$L" ] || { say "$name: the scratch lib/ is a symlink"; exit 2; }
  if edit "$L/$f" "$3" "$4"; then
    cp "$L/$f" "$S/$name.src"
    gen "$L" "$S/$name.blob"
  else
    cp "$REPO/lib/$f" "$S/$name.src"; : >"$S/$name.blob"
  fi
  echo "mut $name $REPO/lib/$f $S/$name.src $S/$name.blob" >>"$MUTS"
  rm -rf "$L"
}

CF=lowering/compile-front.chiral
LD=module/loader.chiral
m MN "$CF" '(true (some (nt-data n nil)))' '(true (none))'
m MK "$CF" '(let (km (kmap-of-sig sig))' '(let (km (kmap-of (sig-datas sig)))'
m MD "$CF" '(datas->n-k (kmap-of-sig s) (sig-datas s))' '(datas->n-k (kmap-of (sig-datas s)) (sig-datas s))'
m MI "$CF" '(true (some (nt-data n nil)))' '(true (some (nt-i64)))'
m MB "$CF" '(true (some (nt-data n nil)))' '(true (some (nt-bytes)))'
m MG "$LD" '(true  (ld-err (r-redeclared (subj-data dn) (dc-none) (dc-data d))))' '(true  (grp-add (sig-add-data s d) rest))'
m ML "$LD" '(true (ld-err (r-redeclared (subj-data dn) (dc-none) (dc-data decl))))' '(true (ld-ok s))'
m MA "$LD" '((some d) (ld-err (r-redeclared (subj-atom name) (dc-data d) (dc-none))))' '((some d) (ld-ok (sig-add-atom s name)))'

# the judge, last
judge_build "$REPO/prog/gate-porttype-carrier.chiral" gate-porttype-carrier-main "$S/judge" \
  || { echo "  FAIL  the judge did not build"; echo "  porttype-carrier: 0 passed, 1 failed"; exit 1; }
{ cat "$LINES" "$MUTS"; } | ( ulimit -s unlimited; "$S/judge" )
