#!/usr/bin/env bash
# effect-row.sh -- the effect row on the Pi, first build (E39), suite phase 58.
#
# The front end of a native gate: it builds and judges nothing itself. Every
# verdict is a row of prog/gate-effect-row.chiral, built with the promoted
# binary through tools/test/judge.sh's `judge_build` and run as this file's
# last command, its inputs handed on stdin as lines. The rows and the mutants
# are listed in the judge's header and in
# docs/elements/specs/E39-effect-row-SPEC.md §4. What is here:
#
#   - the roots tools/test/samples/e39/*.prog, the E42 sample
#     prog/samples/e42_reject_pure_as_process.prog and prog/prose-lint.prog
#     (C24), each resolved once under lib:prog; the judge compiles each with
#     the compiler under test, the candidate when CHIRALITY_COMPILE names one,
#     else the promoted binary. Every root but laws and holds imports only
#     prelude/, ports/ and memory/ modules, which no mutant edits, so one blob
#     serves every compiler;
#   - laws (typing/effect-row) and holds (the compiler's front end) resolved
#     again over each mutant's scratch lib/, since a mutant edits what they
#     import;
#   - the nine mutants MA to MI of SPEC §4, each a compiler built from
#     prog/compiler.prog over a scratch lib/ with one edit;
#   - tools/test/samples/e39/corpus.tsv, N61's record, compared on every run.
#     `effect-row.sh --record` has the judge write it instead, from the
#     compiler under test; the commit that moves a row re-records it.
#
# Each edit is refused unless its needle occurs exactly once and the file
# changed (tools/test/closure-dispatch.sh's `edit`); ME's needle is a whole
# line, since its text also starts conv-struct's line. A refused edit hands in
# the base source as the mutant's own, which the judge reads red. No `timeout`
# and no stderr file: every deadline is the judge's, through gj-run
# (records/author-calls.md:546, :547).
set -uo pipefail

HERE="$(cd "$(dirname "$0")" && pwd)"
REPO="$(cd "$HERE/../.." && pwd)"

RECORD=""
[ "${1:-}" = "--record" ] && RECORD=1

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
FX="$HERE/samples/e39"
ROW=typing/effect-row.chiral
KER=typing/kernel.chiral
SUR=surface/surface.chiral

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

# edit_line FILE LINE REPLACEMENT -> the same, the needle a whole line
edit_line() {
  local f="$1" n="$2" r="$3" k
  k="$(grep -cxF -- "$n" "$f")"
  [ "$k" = 1 ] || { say "refused: line matched $k time(s) in $f: $n"; return 1; }
  cp "$f" "$f.orig"
  NEEDLE="$n" REPL="$r" awk '{ if ($0 == ENVIRON["NEEDLE"]) $0 = ENVIRON["REPL"]; print }' "$f.orig" >"$f"
  if cmp -s "$f" "$f.orig"; then say "refused: the edit changed nothing in $f"; return 1; fi
  rm -f "$f.orig"
}

# blob LIB SRC OUT -> SRC resolved over LIB
blob() { ( cd "$REPO" && chirality_blob_file "$1:$REPO/prog" "$2" ) >"$3"; }

LINES="$S/lines"
mkdir -p "$S/elf"
echo "cc $CC" >"$LINES"
echo "tmp $S/elf" >>"$LINES"
if [ -n "$RECORD" ]; then echo "record $FX/corpus.tsv" >>"$LINES"
else echo "corpus $FX/corpus.tsv" >>"$LINES"; fi

# fx NAME SRC -> `fx` and `src` lines; a root that does not resolve hands in
# an empty blob, which the judge reads red
fx() {
  blob "$REPO/tools/test/samples/e39/mods:$REPO/lib" "$2" "$S/$1.blob" 2>/dev/null || { : >"$S/$1.blob"; say "$1 did not resolve"; }
  echo "fx $1 $S/$1.blob" >>"$LINES"
  echo "src $1 ${2#"$REPO"/}" >>"$LINES"
}
fx laws "$FX/laws.prog"
fx s1 "$FX/s1_hof.prog"
fx s2 "$FX/s2_field.prog"
fx s3 "$REPO/prog/samples/e42_reject_pure_as_process.prog"
for f in "$FX"/c[0-9][0-9]_*.prog; do
  n="$(basename "$f" .prog)"; fx "$n" "$f"
done
fx holds "$FX/holds.prog"
fx prose-lint "$REPO/prog/prose-lint.prog"

# mutant LABEL MOD STATUS -> `mut` and `mfx` lines; the caller has edited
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
  for r in laws holds; do
    blob "$REPO/tools/test/samples/e39/mods:$L" "$FX/$r.prog" "$S/$name.$r.blob" 2>/dev/null || { : >"$S/$name.$r.blob"; say "$r did not resolve over $name's lib/"; }
    echo "mfx $name $r $S/$name.$r.blob" >>"$LINES"
  done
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

m MA "$ROW" '(and (or yt (not xt)) (and (set-sub E eqe xe ye) (set-sub V eqv xv yv)))' \
            '(or yt (and (or yt (not xt)) (and (set-sub E eqe xe ye) (set-sub V eqv xv yv))))'
m MB "$KER" '(case (trow-top-holds c tp es)' '(case true'
m MC "$SUR" '((ri-top) (p-ok (crow-regions (crow-top acc) ctx 0)))' '((ri-top) (p-ok (crow-top acc)))'
m MD "$KER" '(lam (q v) (case q ((q0) false) (_ (not (=i (str-len (erased-kind-name v)) 0))))))' '(lam (q v) false))'
scratch ME
edit_line "$S/lib-ME/$KER" '                          (and (qeq q q2)' '                          (and (conv lvl a b)'
mutant ME "$KER" "$?"
m MF "$ROW" '(lam (l) (label-find-in label-table l)))' '(lam (l) (some (label-def l (ek-region) 1))))'
m MG "$KER" '(lam (lvl callee amb) (row-vle lvl callee amb)))' \
            '(lam (lvl callee amb) (case (vrow-crosses callee) (false true) (true (vrow-crosses amb)))))'
m MH "$KER" '((v-row tp es vs) (row-veq lvl (v-ne h sp) b))' '((v-row tp es vs) false)'
m MI "$KER" '(or (ub-at b depth d) (or (ub-at b (+ depth 1) (seat-row s)) (ub-at b (+ depth 1) c))))' \
            '(or (ub-at b depth d) (ub-at b (+ depth 1) c)))'

# the judge, last
judge_build "$REPO/prog/gate-effect-row.chiral" gate-effect-row-main "$S/judge" \
  || { echo "  FAIL  the judge did not build"; echo "  effect-row: 0 passed, 1 failed"; exit 1; }
{ cat "$LINES" "$MUTS"; } | ( ulimit -s unlimited; "$S/judge" )
