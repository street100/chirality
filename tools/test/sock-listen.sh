#!/usr/bin/env bash
# sock-listen.sh -- the socket server half lowers and runs (E338), suite phase 135.
#
# The front end of a native gate: it builds and judges nothing itself. Every
# verdict is a row of prog/gate-sock-listen.chiral, built with the promoted
# binary through tools/test/judge.sh's `judge_build` and run as this file's
# last command, its inputs handed on stdin as lines. The rows and the mutants
# are listed in the judge's header and in
# docs/elements/specs/E338-socket-server-half-lowers-SPEC.md §4. What is here:
#
#   - the three fixtures under tools/test/samples/e338/ (listen-ok, refuse,
#     accept-emfile), resolved under lib:prog and built with $CC; one fresh
#     directory per fixture run, made here, so every relative socket path a
#     fixture binds is new;
#   - mutants M1 to M9: each a compiler built from prog/compiler.prog over a
#     scratch lib/ holding one edit, then the three fixtures rebuilt by it.
#     M1 takes the "sock-listen" row out of lib/lowering/tal/crossing-wraps.chiral
#     by renaming its key to "sock-listen-M1", so no crossing finds it. SPEC
#     §4 reads `drop_line`, but deleting the row's line removes its `(cons`
#     and leaves the table's closing run one `)` long, a compiler that does
#     not parse (measured 2026-11-18); the rename is the same absence in one
#     balanced line. M2 to M9 edit lib/lowering/tal/sys.chiral. Each edit is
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
FX="$HERE/samples/e338"
FIXTURES="listen-ok refuse accept-emfile"
SYS="lowering/tal/sys.chiral"
WRAPS="lowering/tal/crossing-wraps.chiral"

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

# fixtures CC TAG -> one `<elf> <dir>` pair per fixture, built by CC, each with
# a fresh directory; an ELF that did not build is named all the same and is
# absent, which the judge reads
fixtures() {
  local cc="$1" tag="$2" f out=""
  for f in $FIXTURES; do
    build "$cc" "$S/$f.blob" "$S/$f-$tag" || say "$tag: $f did not build" >&2
    mkdir -p "$S/run/$tag-$f"
    out="$out $S/$f-$tag $S/run/$tag-$f"
  done
  printf '%s' "$out"
}

LINES="$S/lines"
: >"$LINES"
echo "cc $CC" >>"$LINES"
for f in $FIXTURES; do
  ( cd "$REPO" && chirality_blob_file "$REPO/lib:$REPO/prog" "$FX/$f.prog" ) >"$S/$f.blob" 2>/dev/null \
    || { : >"$S/$f.blob"; say "$f did not resolve"; }
  echo "blob $f $S/$f.blob" >>"$LINES"
done
echo "base$(fixtures "$CC" base)" >>"$LINES"

MUTS=""
# mutant LABEL FILE def DEF NEEDLE REPLACEMENT -> a compiler over a scratch
# lib/ with one edit, the fixtures rebuilt by it, and its `mut` line
mutant() {
  local label="$1" rel="$2" L ok=1 mcc
  shift 3
  L="$S/lib-$label"; cp -a "$REPO/lib" "$L"
  mcc="$S/cc-$label"
  if [ -L "$L" ]; then say "$label: the scratch lib/ is a symlink"; ok=0
  else edit_def "$L/$rel" "$1" "$2" "$3" || ok=0
  fi
  if [ "$ok" = 1 ]; then
    cp "$L/$rel" "$S/$label.src"
    ( cd "$REPO" && chirality_blob_file "$L:$REPO/prog" prog/compiler.prog ) >"$S/$label.cblob" 2>/dev/null \
      && build "$CC" "$S/$label.cblob" "$mcc" || say "$label: the mutant compiler did not build"
  else
    cp "$REPO/lib/$rel" "$S/$label.src"
  fi
  rm -rf "$L" "$S/$label.cblob"
  MUTS="${MUTS}mut $label $mcc $REPO/lib/$rel $S/$label.src$(fixtures "$mcc" "$label")
"
}

mutant M1 "$WRAPS" def crossing-wraps '(pair "sock-listen"   "nb-sock-listen")' '(pair "sock-listen-M1" "nb-sock-listen")'
mutant M2 "$SYS" def nb-sock-listen-t  '(ti-call 1 "nb-sa-un-ok" (cons 0 nil))' '(ti-const 1 1)'
mutant M3 "$SYS" def nb-sock-connect-t '(ti-call 17 "nb-sa-un-ok" (cons 0 nil))' '(ti-const 17 1)'
mutant M4 "$SYS" def nb-sa-un-ok-t     '(ti-const 4 108)' '(ti-const 4 107)'
mutant M5 "$SYS" def nb-sock-listen-t  '(ti-call 14 "nb-sys-close" (cons 7 nil))' '(ti-const 14 0)'
mutant M6 "$SYS" def nb-sock-accept-t  '(ti-const 5 0)' '(ti-call 5 "nb-sys-close" (cons 0 nil))'
mutant M7 "$SYS" def nb-sock-listen-t  '(ti-const 5 524289)' '(ti-const 5 1)'
mutant M8 "$SYS" def nb-sock-accept-t  '(ti-const 2 524288)' '(ti-const 2 0)'
mutant M9 "$SYS" def nb-sock-listen-t  '(ti-cona 10 1 (cons 9 nil))' '(ti-cona 10 0 (cons 9 nil))'

# the judge, last
judge_build "$REPO/prog/gate-sock-listen.chiral" gate-sock-listen-main "$S/judge" \
  || { echo "  FAIL  the judge did not build"; echo "  sock-listen: 0 passed, 1 failed"; exit 1; }
{ cat "$LINES"; printf 'mode full\n%s' "$MUTS"; } | ( ulimit -s unlimited; "$S/judge" )
