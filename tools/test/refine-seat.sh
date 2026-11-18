#!/usr/bin/env bash
# refine-seat.sh -- a refined seat's fact is never dropped (E279), suite
# phase 77.
#
# The front end of a native gate: it builds and judges nothing itself. Every
# verdict is a row of prog/gate-refine-seat.chiral, built with the promoted
# binary through tools/test/judge.sh's `judge_build` and run as this file's
# last command, its inputs handed on stdin as lines. The rows and the mutants
# are listed in the judge's header. What is here:
#
#   - the eighteen row sources tools/test/samples/e279/*.chiral, resolved
#     under lib:prog and NOT appended: each holds its own compile-main. None
#     imports typing/kernel, which every mutant edits, so one set of blobs
#     serves the base and every mutant;
#   - the four mutants MK1-MK4 (SPEC §4), each a compiler built from
#     prog/compiler.prog over a scratch lib/ with its patches to
#     typing/kernel applied in order, built one after another.
#
# Each patch is refused unless its needle occurs exactly once and the file
# changed (tools/test/linear-record.sh's `edit`). No `timeout` and no stderr
# file: every deadline is the judge's, through gj-run (records/author-calls.md:546, :547).
# Nothing a row builds is run: R11 overruns a buffer when run.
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
FX="$HERE/samples/e279"
MOD="typing/kernel.chiral"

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
mkdir -p "$S/out"
{ echo "cc $CC"; echo "tmp $S/out"; } >"$LINES"
for r in R1:r01 R2:r02 R3:r03 R4:r04 R5:r05 R6:r06 R7:r07 R8:r08 R9:r09 R10:r10 R11:r11 R12:r12 \
         A1:a01 A2:a02 A3:a03 A4:a04 A5:a05 A7:a07; do
  id="${r%%:*}"; f="$FX/${r#*:}.chiral"
  blob "$REPO/lib" "$f" "$S/$id.blob" 2>/dev/null || { : >"$S/$id.blob"; say "source $id did not resolve"; }
  echo "fx $id $S/$id.blob" >>"$LINES"
done

# mutant LABEL NEEDLE REPLACEMENT [NEEDLE REPLACEMENT ...] -> a `mut` line: a
# compiler built from prog/compiler.prog over a scratch lib/ with the patches
# to typing/kernel applied in order, the base source and a copy of the edited
# source. A refused patch hands in the base as its own mutant source, which
# the judge reads red.
MUTS=""
mutant() {
  local name="$1" L="$S/lib-$1" ok=1
  shift
  rm -rf "$L"; cp -a "$REPO/lib" "$L"
  [ -L "$L" ] && { say "$name: the scratch lib/ is a symlink"; return 1; }
  rm -f "$S/$name"
  while [ "$#" -ge 2 ]; do
    edit "$L/$MOD" "$1" "$2" || { ok=0; break; }
    shift 2
  done
  if [ "$ok" = 1 ]; then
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

N1='(_ none)))  ; E279: a bare head, no binder'
N2='(_ none)))  ; E279: a spine'
N3='(_ none))))))))  ; E279: any other value'
N4='((n-var lvl) (fold-atoms env (c-sym-atom c op lvl) rest))'
N5='(case (seat-check sig c amb q a dom)'
P1='(_ (fold-atoms env c rest))))  ; E279: a bare head, no binder'
P2='(_ (fold-atoms env c rest))))  ; E279: a spine'
P3='(_ (fold-atoms env c rest)))))))))  ; E279: any other value'
P5='(case (case (case a ((t-var i) false) ((t-lit-i k) false) (_ (case (obase-i64? dom) (true (clos-uses0 cod)) (false false)))) (true (ck-err (r-judged (subj-none) (jg-refine-opnd-bind)))) (false (check sig c (seat-at q amb) a dom)))'

mutant MK1 "$N1" "$P1" "$N2" "$P2" "$N3" "$P3"
mutant MK2 "$N1" "$P1"
mutant MK3 "$N1" "$P1" "$N2" "$P2" "$N3" "$P3" "$N5" "$P5"
mutant MK4 "$N4" '((n-var lvl) none)'

# the judge, last
judge_build "$REPO/prog/gate-refine-seat.chiral" gate-refine-seat-main "$S/judge" \
  || { echo "  FAIL  the judge did not build"; echo "  refine-seat: 0 passed, 1 failed"; exit 1; }
{ cat "$LINES"; printf 'mode full\n%s' "$MUTS"; } | ( ulimit -s unlimited; "$S/judge" )
