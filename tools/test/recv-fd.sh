#!/usr/bin/env bash
# recv-fd.sh -- sock-recv-fd lowers and runs (E339), suite phase 136.
#
# The front end of a native gate: it builds and judges nothing itself. Every
# verdict is a row of prog/gate-recv-fd.chiral, built with the promoted binary
# through tools/test/judge.sh's `judge_build` and run as this file's last
# command, its inputs handed on stdin as lines. The rows and the mutants are
# listed in the judge's header and in
# docs/elements/specs/E339-sock-recv-fd-lowers-one-SPEC.md §4. What is here:
#
#   - the six fixtures under tools/test/samples/e339/, resolved under
#     lib:prog; recv-ok, recv-merged, recv-closed and recv-err built with $CC;
#   - the staged senders S2 and S3: each a compiler built from
#     prog/compiler.prog over a scratch lib/ whose nb-sys-send-fd-t (E199's)
#     writes the descriptor twice into the 24-byte control (S2, cmsg_len 24)
#     or three times into a 32-byte control (S3, cmsg_len 28), every stage a
#     sequence of one-line `edit_def` calls; recv-refused and recv-full built
#     with S2, recv-refused with S3. A staged sender is a fixture's peer, not a
#     mutant, and a wrong stage reads red, never green;
#   - mutants M1 to M9: each a compiler built over a fresh copy of lib/ (M1 to
#     M5), of S2's lib/ (M6 to M8) or of S3's lib/ (M9) holding one edit, then
#     the rows of its group rebuilt by it. M1 takes the "sock-recv-fd" row out
#     of lib/lowering/tal/crossing-wraps.chiral by renaming its key to
#     "sock-recv-fd-M1", so no crossing finds it. SPEC §4 reads `drop_line`,
#     but deleting the row's line removes its `(cons` and leaves the table's
#     closing run one `)` long, a compiler that does not parse (E338 measured
#     it on the same table, tools/test/sock-listen.sh); the rename is the same
#     absence in one balanced line. M2 to M9 edit
#     lib/lowering/tal/sys.chiral. Each edit is inside one def's span, from
#     its `(def <name> ` line to the next `(def ` (`edit_def`, refused unless
#     the needle occurs once in that span and exactly one line of the file
#     changed).
#
# A refused edit hands in the base as its own mutant source, which the judge
# reads red; a refused stage leaves its compiler unbuilt, which the judge
# reads red on every row it owns. No `timeout` and no stderr file: every
# deadline is the judge's, through gj-run (records/author-calls.md:546,
# :547). A fixture build's stderr is dropped here; the judge compiles the blob
# again to read a refusal. Eleven compiler builds; run standalone through
# `tools/contain/contain.sh -- bash tools/test/recv-fd.sh`.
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
FX="$HERE/samples/e339"
FIXTURES="recv-ok recv-merged recv-closed recv-err recv-refused recv-full"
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

# compiler LIB OUT -> a compiler built by $CC from prog/compiler.prog over LIB
compiler() {
  ( cd "$REPO" && chirality_blob_file "$1:$REPO/prog" prog/compiler.prog ) >"$2.cblob" 2>/dev/null \
    && build "$CC" "$2.cblob" "$2"
  local st=$?
  rm -f "$2.cblob"
  return $st
}

# fixtures CC TAG F... -> one ELF path per fixture F, built by CC; an ELF that
# did not build is named all the same and is absent, which the judge reads
fixtures() {
  local cc="$1" tag="$2" f out=""
  shift 2
  for f in "$@"; do
    build "$cc" "$S/$f.blob" "$S/$f-$tag" || say "$tag: $f did not build" >&2
    out="$out $S/$f-$tag"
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
echo "base$(fixtures "$CC" base recv-ok recv-merged recv-closed recv-err)" >>"$LINES"

# ---- the staged senders (SPEC §3 step 3), on nb-sys-send-fd-t as E199 left it
FDSTORE='(t-seq (ti-call 15 "nb-put-u32" (cons 13 (cons 14 (cons 2 nil))))'
L2="$S/lib-S2"; cp -a "$REPO/lib" "$L2"
ok2=1
edit_def "$L2/$SYS" nb-sys-send-fd-t '(ti-fn "nb-sys-send-fd" 3 54' '(ti-fn "nb-sys-send-fd" 3 56' || ok2=0
edit_def "$L2/$SYS" nb-sys-send-fd-t '(t-seq (ti-const 6 20)' '(t-seq (ti-const 6 24)' || ok2=0
edit_def "$L2/$SYS" nb-sys-send-fd-t "$FDSTORE" "$FDSTORE"' (t-seq (ti-const 54 20) (t-seq (ti-call 55 "nb-put-u32" (cons 15 (cons 54 (cons 2 nil))))' || ok2=0
edit_def "$L2/$SYS" nb-sys-send-fd-t '(ti-ret 49)' '(ti-ret 49)))' || ok2=0
if [ "$ok2" = 1 ]; then compiler "$L2" "$S/cc-S2" || say "S2: the staged compiler did not build"
else say "S2: a stage edit was refused"; fi
echo "s2 $S/cc-S2$(fixtures "$S/cc-S2" S2 recv-refused recv-full)" >>"$LINES"

L3="$S/lib-S3"; cp -a "$REPO/lib" "$L3"
ok3=1
edit_def "$L3/$SYS" nb-sys-send-fd-t '(ti-fn "nb-sys-send-fd" 3 54' '(ti-fn "nb-sys-send-fd" 3 58' || ok3=0
edit_def "$L3/$SYS" nb-sys-send-fd-t '(t-seq (ti-const 3 24)' '(t-seq (ti-const 3 32)' || ok3=0
edit_def "$L3/$SYS" nb-sys-send-fd-t '(t-seq (ti-const 6 20)' '(t-seq (ti-const 6 28)' || ok3=0
edit_def "$L3/$SYS" nb-sys-send-fd-t "$FDSTORE" "$FDSTORE"' (t-seq (ti-const 54 20) (t-seq (ti-call 55 "nb-put-u32" (cons 15 (cons 54 (cons 2 nil)))) (t-seq (ti-const 56 24) (t-seq (ti-call 57 "nb-put-u32" (cons 15 (cons 56 (cons 2 nil))))' || ok3=0
edit_def "$L3/$SYS" nb-sys-send-fd-t '(t-seq (ti-const 42 24)' '(t-seq (ti-const 42 32)' || ok3=0
edit_def "$L3/$SYS" nb-sys-send-fd-t '(ti-ret 49)' '(ti-ret 49)))))' || ok3=0
if [ "$ok3" = 1 ]; then compiler "$L3" "$S/cc-S3" || say "S3: the staged compiler did not build"
else say "S3: a stage edit was refused"; fi
echo "s3 $S/cc-S3$(fixtures "$S/cc-S3" S3 recv-refused)" >>"$LINES"

MUTS=""
# mutant LABEL BASELIB GROUP FILE def DEF NEEDLE REPLACEMENT -> a compiler over
# a copy of BASELIB with one edit, the group's fixtures rebuilt by it, and its
# `mut` line
mutant() {
  local label="$1" base="$2" group="$3" rel="$4" L ok=1 mcc fx
  shift 5
  L="$S/lib-$label"; cp -a "$base" "$L"
  mcc="$S/cc-$label"
  if [ -L "$L" ]; then say "$label: the scratch lib/ is a symlink"; ok=0
  else edit_def "$L/$rel" "$1" "$2" "$3" || ok=0
  fi
  if [ "$ok" = 1 ]; then
    cp "$L/$rel" "$S/$label.src"
    compiler "$L" "$mcc" || say "$label: the mutant compiler did not build"
  else
    cp "$base/$rel" "$S/$label.src"
  fi
  rm -rf "$L"
  case "$group" in
    a)  fx="recv-ok recv-merged recv-closed recv-err";;
    s2) fx="recv-refused recv-full";;
    s3) fx="recv-refused";;
  esac
  # shellcheck disable=SC2086
  MUTS="${MUTS}mut $label $mcc $base/$rel $S/$label.src $group$(fixtures "$mcc" "$label" $fx)
"
}

mutant M1 "$REPO/lib" a "$WRAPS" def crossing-wraps '(pair "sock-recv-fd"  "nb-sock-recv-fd")' '(pair "sock-recv-fd-M1" "nb-sock-recv-fd")'
mutant M2 "$REPO/lib" a "$SYS" def nb-sock-recv-fd-t '(ti-const 30 1073741824)' '(ti-const 30 0)'
mutant M3 "$REPO/lib" a "$SYS" def nb-sock-recv-fd-t '(ti-prim 35 (op-band) 33 34)' '(ti-prim 35 (op-add) 33 9)'
mutant M4 "$REPO/lib" a "$SYS" def nb-sock-recv-fd-t '(ti-prim 33 (op-sub) 9 31)' '(ti-prim 33 (op-sub) 31 9)'
mutant M5 "$REPO/lib" a "$SYS" def nb-rfd-count-t '(ti-prim 3 (op-eqi) 1 2)' '(ti-prim 3 (op-lti) 1 2)'
mutant M6 "$L2" s2 "$SYS" def nb-rfd-class-t '(ti-prim 8 (op-eqi) 1 7)' '(ti-prim 8 (op-eqi) 7 7)'
mutant M7 "$L2" s2 "$SYS" def nb-sock-recv-fd-t '(ti-prim 35 (op-band) 33 34)' '(ti-prim 35 (op-band) 33 9)'
mutant M8 "$L2" s2 "$SYS" def nb-rfd-drop-t '(ti-prim 4 (op-lti) 1 3)' '(ti-prim 4 (op-lei) 3 3)'
mutant M9 "$L3" s3 "$SYS" def nb-rfd-drop-t '(ti-prim 9 (op-lti) 1 8)' '(ti-prim 9 (op-lei) 8 8)'

# the judge, last
judge_build "$REPO/prog/gate-recv-fd.chiral" gate-recv-fd-main "$S/judge" \
  || { echo "  FAIL  the judge did not build"; echo "  recv-fd: 0 passed, 1 failed"; exit 1; }
{ cat "$LINES"; printf 'mode full\n%s' "$MUTS"; } | ( ulimit -s unlimited; "$S/judge" )
