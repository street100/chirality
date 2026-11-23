#!/usr/bin/env bash
# try-send.sh -- a socket write that neither blocks nor signals (E406), suite
# phase 190.
#
# The front end of a native gate: it builds and judges nothing itself. Every
# verdict is a row of prog/gate-try-send.chiral, built with the promoted binary
# through tools/test/judge.sh's `judge_build` and run as this file's last
# command, its inputs handed on stdin as lines. The rows, the stage and the
# mutants are listed in the judge's header and in
# docs/elements/specs/E406-socket-write-that-neither-blocks-SPEC.md §4. What is
# here:
#
#   - the six fixtures under tools/test/samples/e406/ (fill24, fill2240, over,
#     big, hup, empty), resolved under lib:prog and built with $CC;
#   - the stage SB: a compiler built from prog/compiler.prog over a scratch
#     lib/ whose nb-sock-try-send-t bound (ti-const 4 2240) reads
#     (ti-const 4 1000000000), and big rebuilt by it for CUT;
#   - mutants M1 to M16: each a compiler built over a scratch lib/ holding one
#     edit, then the fixtures rebuilt by it, the six for M1 to M9 and M12 to
#     M15, big alone for M10, M11 and M16, whose scratch lib/ is SB's. M1
#     takes the "sock-try-send" row out of
#     lib/lowering/tal/crossing-wraps.chiral by renaming its key to
#     "sock-try-send-M1", so no crossing finds it; deleting the row's line
#     would leave the table's closing run one `)` long, a compiler that does
#     not parse (tools/test/send-fd.sh says the same of E199's M1). M2 to M16
#     edit nb-sock-try-send-t in lib/lowering/tal/sys.chiral. Each edit is
#     inside one def's span, from its `(def <name> ` line to the next `(def `
#     (`edit_def`, refused unless the needle occurs once in that span and
#     exactly one line of the file changed).
#
# A refused edit hands in the base as its own mutant source, which the judge
# reads red. No `timeout` and no stderr file: every deadline is the judge's,
# through gj-run (records/author-calls.md:546, :547). A fixture build's stderr
# is dropped here; the judge compiles the blob again to read a refusal.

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
FX="$HERE/samples/e406"
FIXTURES="fill24 fill2240 over big hup empty"
SYS="lowering/tal/sys.chiral"
WRAPS="lowering/tal/crossing-wraps.chiral"
D="nb-sock-try-send-t"

say() { echo "  build $1"; }

# nlines FILE -> its line count
nlines() { wc -l <"$1" | tr -d ' '; }

# edit_def FILE DEF NEEDLE REPLACEMENT -> 0 when NEEDLE occurs once inside
# DEF's span and exactly one line of FILE changed
edit_def() {
  local f="$1" d="$2" n="$3" r="$4" k ch
  k="$(DEF="(def $d " NEEDLE="$n" awk '
    index($0, ENVIRON["DEF"]) == 1 { in_def = 1; print_it = 1 }
    in_def && !print_it && index($0, "(def ") == 1 { in_def = 0 }
    { print_it = 0 }
    in_def { s = $0; while ((i = index(s, ENVIRON["NEEDLE"])) > 0) { c++; s = substr(s, i + length(ENVIRON["NEEDLE"])) } }
    END { print c + 0 }' "$f")"
  [ "$k" = 1 ] || { say "refused: needle matched $k time(s) inside $d in $f: $n"; return 1; }
  cp "$f" "$f.orig"
  DEF="(def $d " NEEDLE="$n" REPL="$r" awk '
    index($0, ENVIRON["DEF"]) == 1 { in_def = 1; first = 1 }
    in_def && !first && index($0, "(def ") == 1 { in_def = 0 }
    { first = 0 }
    in_def && (i = index($0, ENVIRON["NEEDLE"])) { $0 = substr($0, 1, i-1) ENVIRON["REPL"] substr($0, i + length(ENVIRON["NEEDLE"])) }
    { print }' "$f.orig" >"$f"
  ch="$(awk 'NR == FNR { a[FNR] = $0; next } a[FNR] != $0 { c++ } END { print c + 0 }' "$f.orig" "$f")"
  if [ "$ch" != 1 ] || [ "$(nlines "$f")" != "$(nlines "$f.orig")" ]; then
    say "refused: the edit changed $ch line(s) in $f"; return 1
  fi
  rm -f "$f.orig"
}

# build CC BLOB OUT -> the ELF CC builds from BLOB; OUT absent when it fails
build() {
  rm -f "$3"
  ( ulimit -s unlimited; "$1" <"$2" >"$3" ) 2>/dev/null || { rm -f "$3"; return 1; }
  [ -s "$3" ] && chmod +x "$3"
}

# fixtures CC TAG LIST -> one ELF path per fixture of LIST, built by CC; an ELF
# that did not build is named all the same and is absent, which the judge reads
fixtures() {
  local cc="$1" tag="$2" f out=""
  for f in $3; do
    build "$cc" "$S/$f.blob" "$S/$f-$tag" || say "$tag: $f did not build" >&2
    out="$out $S/$f-$tag"
  done
  printf '%s' "$out"
}

# compiler LIB OUT -> a compiler built by $CC from prog/compiler.prog over LIB
compiler() {
  ( cd "$REPO" && chirality_blob_file "$1:$REPO/prog" prog/compiler.prog ) >"$2.cblob" 2>/dev/null \
    && build "$CC" "$2.cblob" "$2"
  local rc=$?
  rm -f "$2.cblob"
  return $rc
}

LINES="$S/lines"
: >"$LINES"
echo "cc $CC" >>"$LINES"
for f in $FIXTURES; do
  ( cd "$REPO" && chirality_blob_file "$REPO/lib:$REPO/prog" "$FX/$f.prog" ) >"$S/$f.blob" 2>/dev/null \
    || { : >"$S/$f.blob"; say "$f did not resolve"; }
  echo "blob $f $S/$f.blob" >>"$LINES"
done
echo "base$(fixtures "$CC" base "$FIXTURES")" >>"$LINES"

# the stage SB: the bound lifted; its lib/ is kept for M10, M11 and M16
SBL="$S/lib-SB"; cp -a "$REPO/lib" "$SBL"
if edit_def "$SBL/$SYS" "$D" '(ti-const 4 2240)' '(ti-const 4 1000000000)'; then
  compiler "$SBL" "$S/cc-SB" || say "SB: the staged compiler did not build"
fi
cp "$SBL/$SYS" "$S/SB.src"
echo "stage $S/cc-SB $REPO/lib/$SYS $S/SB.src$(fixtures "$S/cc-SB" SB big)" >>"$LINES"

MUTS=""
# mutant LABEL FROM-LIB LIST FILE def DEF NEEDLE REPLACEMENT -> a compiler over
# a scratch copy of FROM-LIB with one edit, LIST rebuilt by it, and its `mut`
# line, whose base source is FROM-LIB's copy of FILE
mutant() {
  local label="$1" from="$2" list="$3" rel="$4" L ok=1 mcc
  shift 5
  L="$S/lib-$label"; cp -a "$from" "$L"
  mcc="$S/cc-$label"
  cp "$from/$rel" "$S/$label.base"
  if [ -L "$L" ]; then say "$label: the scratch lib/ is a symlink"; ok=0
  else edit_def "$L/$rel" "$1" "$2" "$3" || ok=0
  fi
  if [ "$ok" = 1 ]; then
    cp "$L/$rel" "$S/$label.src"
    compiler "$L" "$mcc" || say "$label: the mutant compiler did not build"
  else
    cp "$from/$rel" "$S/$label.src"
  fi
  rm -rf "$L"
  MUTS="${MUTS}mut $label $mcc $S/$label.base $S/$label.src$(fixtures "$mcc" "$label" "$list")
"
}

L0="$REPO/lib"
mutant M1  "$L0" "$FIXTURES" "$WRAPS" def crossing-wraps '(pair "sock-try-send" "nb-sock-try-send")' '(pair "sock-try-send-M1" "nb-sock-try-send")'
mutant M2  "$L0" "$FIXTURES" "$SYS" def "$D" '(ti-const 8 16448)' '(ti-const 8 16384)'
mutant M3  "$L0" "$FIXTURES" "$SYS" def "$D" '(ti-const 8 16448)' '(ti-const 8 64)'
mutant M4  "$L0" "$FIXTURES" "$SYS" def "$D" '(ti-prim 5 (op-lti) 4 3)' '(ti-prim 5 (op-lei) 4 3)'
mutant M5  "$L0" "$FIXTURES" "$SYS" def "$D" '(ti-const 4 2240)' '(ti-const 4 2241)'
mutant M6  "$L0" "$FIXTURES" "$SYS" def "$D" '(ti-const 15 -11)' '(ti-const 15 -12)'
mutant M7  "$L0" "$FIXTURES" "$SYS" def "$D" '(ti-const 18 -32)' '(ti-const 18 -33)'
mutant M8  "$L0" "$FIXTURES" "$SYS" def "$D" '(ti-prim 11 (op-eqi) 10 3)' '(ti-prim 11 (op-eqi) 10 9)'
mutant M9  "$L0" "$FIXTURES" "$SYS" def "$D" '(ti-cona 17 1 (cons 0 nil))' '(ti-cona 17 0 (cons 0 nil))'
mutant M10 "$SBL" big "$SYS" def "$D" '(ti-cona 14 2 (cons 10 (cons 0 nil)))' '(ti-cona 14 2 (cons 9 (cons 0 nil)))'
mutant M11 "$SBL" big "$SYS" def "$D" '(ti-prim 13 (op-lei) 9 10)' '(ti-prim 13 (op-lti) 9 9)'
mutant M12 "$L0" "$FIXTURES" "$SYS" def "$D" '(ti-cona 12 0 (cons 0 nil))' '(ti-cona 12 0 (cons 10 nil))'
mutant M13 "$L0" "$FIXTURES" "$SYS" def "$D" '(ti-cona 17 1 (cons 0 nil))' '(ti-cona 17 1 (cons 10 nil))'
mutant M14 "$L0" "$FIXTURES" "$SYS" def "$D" '(ti-cona 20 3 (cons 0 nil))' '(ti-cona 20 3 (cons 10 nil))'
mutant M15 "$L0" "$FIXTURES" "$SYS" def "$D" '(ti-cona 7 4 (cons 6 (cons 0 nil)))' '(ti-cona 7 4 (cons 6 (cons 6 nil)))'
mutant M16 "$SBL" big "$SYS" def "$D" '(ti-cona 14 2 (cons 10 (cons 0 nil)))' '(ti-cona 14 2 (cons 10 (cons 10 nil)))'
rm -rf "$SBL"

# the judge, last
judge_build "$REPO/prog/gate-try-send.chiral" gate-try-send-main "$S/judge" \
  || { echo "  FAIL  the judge did not build"; echo "  try-send: 0 passed, 1 failed"; exit 1; }
{ cat "$LINES"; printf 'mode full\n%s' "$MUTS"; } | ( ulimit -s unlimited; "$S/judge" )
