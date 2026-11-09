#!/usr/bin/env bash
# open-ro.sh -- the read-only open opens read-only (E240), suite phase 95.
#
# The front end of a native gate: it builds and judges nothing itself. Every
# verdict is a row of prog/gate-open-ro.chiral, built with the promoted binary
# through tools/test/judge.sh's `judge_build` and run as this file's last
# command, its inputs handed on stdin as lines. The rows and the mutants are
# listed in the judge's header and in
# docs/elements/specs/E240-read-only-open-declared-floor-SPEC.md §4. What is here:
#
#   - tools/test/samples/e240/open-ro-probe.prog (rows 1 to 3), resolved under
#     lib:prog and built with $CC; the judge runs the ELF and reads its stdout;
#   - tools/test/samples/e240/redeclare.chiral (row 4), resolved under lib:prog
#     with a compile-main appended (it is a module and defines none); the judge
#     compiles it with $CC;
#   - mutant M1: a compiler built from prog/compiler.prog over a scratch lib/
#     whose lib/lowering/tal/sys.chiral has nb-sys-open-ro-t's flag constant
#     (ti-const 3 0) made (ti-const 3 2), O_RDWR. That line occurs 17 times in
#     the file, so the edit is anchored to the def's span, from its
#     `(def nb-sys-open-ro-t ` line to the next `(def `, and refused unless the
#     needle occurs once in that span and exactly one line of the file changed.
#     The probe is rebuilt by the mutant compiler;
#   - mutant M2: open-ro's line deleted from a scratch lib/ports/file.port,
#     refused unless its needle occurs once and exactly one line went; the
#     probe and row 4's fixture resolved over that lib/ and handed to the judge
#     with $CC. The judge itself stays built over lib/.
#
# A refused edit hands in the base as its own mutant source, which the judge
# reads red. No `timeout` and no stderr file: every deadline is the judge's,
# through gj-run (records/author-calls.md:546, :547). A probe build's stderr is
# dropped here; the judge compiles the blob again to read a refusal.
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
FX="$HERE/samples/e240"
PROBE="$FX/open-ro-probe.prog"
REDECL="$FX/redeclare.chiral"
SYS="lowering/tal/sys.chiral"
PORT="ports/file.port"

say() { echo "  build $1"; }

# nlines FILE -> its line count
nlines() { wc -l <"$1" | tr -d ' '; }

# edit-def FILE DEF NEEDLE REPLACEMENT -> 0 when NEEDLE occurs once inside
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

# drop-line FILE NEEDLE -> 0 when NEEDLE occurs once and exactly that line went
drop_line() {
  local f="$1" n="$2" k
  k="$(grep -cF -- "$n" "$f")"
  [ "$k" = 1 ] || { say "refused: needle matched $k time(s) in $f: $n"; return 1; }
  cp "$f" "$f.orig"
  grep -vF -- "$n" "$f.orig" >"$f"
  [ "$(nlines "$f")" = "$(( $(nlines "$f.orig") - 1 ))" ] || { say "refused: the deletion did not remove one line in $f"; return 1; }
  rm -f "$f.orig"
}

# blob LIB SRC OUT -> SRC resolved over LIB
blob() { ( cd "$REPO" && chirality_blob_file "$1:$REPO/prog" "$2" ) >"$3"; }

# build CC BLOB OUT -> the ELF CC builds from BLOB; OUT absent when it fails
build() {
  rm -f "$3"
  ( ulimit -s unlimited; "$1" <"$2" >"$3" ) 2>/dev/null || { rm -f "$3"; return 1; }
  [ -s "$3" ] && chmod +x "$3"
}

# inputs LIB TAG -> the probe blob and row 4's blob, resolved over LIB
inputs() {
  blob "$1" "$PROBE" "$S/probe-$2.blob" 2>/dev/null || { : >"$S/probe-$2.blob"; say "$2: the probe did not resolve"; }
  blob "$1" "$REDECL" "$S/fx4-$2.blob" 2>/dev/null || { : >"$S/fx4-$2.blob"; say "$2: row 4's fixture did not resolve"; }
  printf '(def compile-main (=> I64 I64) (lam (n) 0))\n' >>"$S/fx4-$2.blob"
}

LINES="$S/lines"
inputs "$REPO/lib" base
build "$CC" "$S/probe-base.blob" "$S/probe-base" || say "the probe did not build with \$CC"
{ echo "cc $CC"; echo "probe $S/probe-base"; echo "probe-blob $S/probe-base.blob"; echo "fx4 $S/fx4-base.blob"; } >"$LINES"

MUTS=""
# M1: a compiler from prog/compiler.prog over a scratch lib/ with the flag edit
L="$S/lib-M1"; cp -a "$REPO/lib" "$L"
if [ -L "$L" ]; then say "M1: the scratch lib/ is a symlink"; cp "$REPO/lib/$SYS" "$S/M1.src"
elif edit_def "$L/$SYS" nb-sys-open-ro-t '(ti-const 3 0)' '(ti-const 3 2)'; then
  cp "$L/$SYS" "$S/M1.src"
  ( cd "$REPO" && chirality_blob_file "$L:$REPO/prog" prog/compiler.prog ) >"$S/M1.cblob" \
    && build "$CC" "$S/M1.cblob" "$S/M1" || say "M1: the mutant compiler did not build"
  [ -s "$S/M1" ] && { build "$S/M1" "$S/probe-base.blob" "$S/probe-M1" || say "M1: the probe did not build with the mutant compiler"; }
else
  cp "$REPO/lib/$SYS" "$S/M1.src"
fi
rm -rf "$L" "$S/M1.cblob"
MUTS="${MUTS}mut M1 $S/M1 $S/probe-M1 $S/probe-base.blob $S/fx4-base.blob $REPO/lib/$SYS $S/M1.src
"

# M2: open-ro's declaration deleted; the probe and row 4 resolved over it, $CC
L="$S/lib-M2"; cp -a "$REPO/lib" "$L"
if [ -L "$L" ]; then say "M2: the scratch lib/ is a symlink"; cp "$REPO/lib/$PORT" "$S/M2.src"
elif drop_line "$L/$PORT" '(extern open-ro '; then
  cp "$L/$PORT" "$S/M2.src"
  inputs "$L" M2
  build "$CC" "$S/probe-M2.blob" "$S/probe-M2" && say "M2: the probe built over the scratch lib/"
else
  cp "$REPO/lib/$PORT" "$S/M2.src"
fi
rm -rf "$L"
MUTS="${MUTS}mut M2 $CC $S/probe-M2 $S/probe-M2.blob $S/fx4-M2.blob $REPO/lib/$PORT $S/M2.src
"

# the judge, last
judge_build "$REPO/prog/gate-open-ro.chiral" gate-open-ro-main "$S/judge" \
  || { echo "  FAIL  the judge did not build"; echo "  open-ro: 0 passed, 1 failed"; exit 1; }
{ cat "$LINES"; printf 'mode full\n%s' "$MUTS"; } | ( ulimit -s unlimited; "$S/judge" )
