#!/usr/bin/env bash
# i64-str.sh -- i64->str over the unsigned magnitude (E273), suite phase 71.
#
# The front end of a native gate: it builds and judges nothing itself. Every
# verdict is a row of prog/gate-i64-str.chiral, built with the promoted binary
# through tools/test/judge.sh's `judge_build` and run as this file's last
# command, its inputs handed on stdin as lines. The rows and the mutants are
# listed in the judge's header. What is here:
#
#   - the three fixtures, tools/test/samples/e273_i64str_*.prog, handed on by
#     path, and $CC as the `compiler` line; the judge builds each through
#     bin/chirality with CHIRALITY_COMPILE set to it, since a child of gj-run
#     inherits no environment;
#   - the subject, prog/e273-i64str-subject.chiral: a generator built with $CC
#     over a lib/, run to emit an ELF of hand-written TAL that links whatever
#     native-lib that lib/ holds (tools/test/zero-contract.sh's `subject`);
#   - the three mutants of docs/elements/specs/E273-i64-str-magnitude-SPEC.md
#     §4, each a scratch lib/ with one edit to lowering/tal/bytes.chiral: MM
#     and MS by named edits, MA by splicing
#     tools/test/samples/e273/nb-i64s-today.chiral over the three routines.
#
# Each edit is refused unless its needle occurs exactly once and the file
# changed; the splice is refused unless each anchor occurs once as a whole
# line. A refused edit empties that mutant's source file, so its row fails at
# the source check. A failed build step leaves no file, which the judge reads
# as se-noexec. No `timeout` and no stderr file: every deadline is the
# judge's, through gj-run (records/author-calls.md:546, :547).
set -uo pipefail

HERE="$(cd "$(dirname "$0")" && pwd)"
# a bare run contains itself, as run-tests.sh does; inside the suite this does nothing
[ -n "${CHIRALITY_CONTAINED:-}" ] || exec "$HERE/../contain/contain.sh" -- bash "$HERE/i64-str.sh" "$@"
REPO="$(cd "$HERE/../.." && pwd)"

CC="${CHIRALITY_COMPILE:-}"
[ -n "$CC" ] || CC="$REPO/bin/chirality-bin"
[ -x "$CC" ] || { echo "no compiler found (bin/chirality-bin)"; exit 2; }
JB_REPO="$REPO"
# shellcheck disable=SC1091
. "$HERE/judge.sh"
# each mutant is a mutated tree (bin/chirality-resolve.sh:80-82)
export CHIRALITY_NO_CACHE=1

S="$(mktemp -d)"
trap 'rm -rf "$S"' EXIT
GEN="$REPO/prog/e273-i64str-subject.chiral"
ENTRY=e273-i64str-subject
BY=lowering/tal/bytes.chiral
OV="$HERE/samples/e273/nb-i64s-today.chiral"
A1='(def nb-digits-t TIFn'
A2='; substring search: match at each offset from start, else -1'
M='-3689348814741910323'

say() { echo "  build $1"; }

# edit FILE NEEDLE REPLACEMENT -> 0 when the needle matched once and FILE changed
edit() {
  local f="$1" n="$2" r="$3" k
  k="$(grep -cF -- "$n" "$f")"
  [ "$k" = 1 ] || { say "refused: needle matched $k time(s) in $f: $n"; : >"$f.refused"; return 1; }
  cp "$f" "$f.orig"
  NEEDLE="$n" REPL="$r" awk '{ i = index($0, ENVIRON["NEEDLE"]); if (i) $0 = substr($0, 1, i-1) ENVIRON["REPL"] substr($0, i + length(ENVIRON["NEEDLE"])); print }' "$f.orig" >"$f"
  if cmp -s "$f" "$f.orig"; then say "refused: the edit changed nothing in $f"; : >"$f.refused"; return 1; fi
  rm -f "$f.orig"
}

# splice FILE OVERLAY -> 0 when the span from the line A1 to the line before A2
# was replaced by OVERLAY, each anchor a whole line occurring once
splice() {
  local f="$1" o="$2" a b
  a="$(grep -cxF -- "$A1" "$f")"; b="$(grep -cxF -- "$A2" "$f")"
  { [ "$a" = 1 ] && [ "$b" = 1 ] && [ -s "$o" ]; } \
    || { say "refused: the anchors matched $a and $b time(s) in $f"; : >"$f.refused"; return 1; }
  cp "$f" "$f.orig"
  A1="$A1" A2="$A2" OV="$o" awk '
    $0 == ENVIRON["A1"] { while ((getline l < ENVIRON["OV"]) > 0) print l; print ""; skip = 1; next }
    $0 == ENVIRON["A2"] { skip = 0 }
    !skip { print }' "$f.orig" >"$f"
  if cmp -s "$f" "$f.orig"; then say "refused: the splice changed nothing in $f"; : >"$f.refused"; return 1; fi
  rm -f "$f.orig"
}

# subject LIB OUT -> the ELF the generator emits over LIB
subject() {
  rm -f "$2" "$2.gen"
  ( JB_LIB="$1" judge_blob "$GEN" "$ENTRY" ) >"$2.blob" || { say "$2 did not resolve"; return 1; }
  ( ulimit -s unlimited; "$CC" <"$2.blob" >"$2.gen" ) && [ -s "$2.gen" ] && chmod +x "$2.gen" \
    || { say "$2's generator did not build"; rm -f "$2.gen"; return 1; }
  ( ulimit -s unlimited; "$2.gen" >"$2" ) && [ -s "$2" ] && chmod +x "$2" \
    || { say "$2 was not emitted"; rm -f "$2"; }
  rm -f "$2.gen" "$2.blob"
}

LINES="$S/lines"; : >"$LINES"
{
  echo "chirality $REPO/bin/chirality"
  echo "compiler $CC"
  echo "scratch $S"
  echo "fixture R1 $HERE/samples/e273_i64str_int_min.prog"
  echo "fixture EDGES $HERE/samples/e273_i64str_edges.prog"
  echo "fixture R6 $HERE/samples/e273_i64str_parse_wrap.prog"
} >>"$LINES"
subject "$REPO/lib" "$S/base"
echo "subject base $S/base" >>"$LINES"

# mutant NAME -> a `mut` line; the caller has changed $S/lib-NAME/$BY
mutant() {
  local name="$1" L="$S/lib-$1"
  cp "$L/$BY" "$S/$name.src"
  if [ -e "$L/$BY.refused" ]; then : >"$S/$name.src"; else subject "$L" "$S/$name.elf"; fi
  echo "mut $name $REPO/lib/$BY $S/$name.src $S/$name.elf" >>"$LINES"
  rm -rf "$L"
}
fresh() { rm -rf "$S/lib-$1"; cp -a "$REPO/lib" "$S/lib-$1"; }

fresh MM
edit "$S/lib-MM/$BY" "(ti-const 1 $M)" "(ti-const 1 -3689348814741910324)" \
  && edit "$S/lib-MM/$BY" "(ti-const 3 $M)" "(ti-const 3 -3689348814741910324)"
mutant MM
fresh MS
edit "$S/lib-MS/$BY" '(ti-const 3 3) (t-seq (ti-prim 4 (op-shr) 2 3)' '(ti-const 3 4) (t-seq (ti-prim 4 (op-shr) 2 3)' \
  && edit "$S/lib-MS/$BY" '(ti-const 5 3) (t-seq (ti-prim 6 (op-shr) 4 5)' '(ti-const 5 4) (t-seq (ti-prim 6 (op-shr) 4 5)'
mutant MS
fresh MA
splice "$S/lib-MA/$BY" "$OV"
mutant MA
echo "mode full" >>"$LINES"

judge_build "$REPO/prog/gate-i64-str.chiral" gate-i64-str-main "$S/judge" \
  || { echo "  FAIL  the judge did not build"; echo "  i64-str: 0 passed, 1 failed"; exit 1; }
( ulimit -s unlimited; "$S/judge" <"$LINES" )
