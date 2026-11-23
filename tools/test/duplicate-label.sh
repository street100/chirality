#!/usr/bin/env bash
# duplicate-label.sh -- every label the emitted image defines is defined once
# (E272), suite phase 70.
#
# The front end of a native gate: it builds and judges nothing itself. Every
# verdict is a row of prog/gate-duplicate-label.chiral, built with the promoted
# binary through tools/test/judge.sh's `judge_build` and run as this file's
# last command, its inputs handed on stdin as lines. The rows and the mutants
# are listed in the judge's header. What is here:
#
#   - the twelve row sources, R1 tools/test/samples/e272_reject_def_named_heapptr.prog
#     and R2-R10, C1, C2 under tools/test/samples/e272/, each resolved under
#     lib:prog with nothing appended: each defines its own compile-main, and a
#     second one fails `duplicate label` (tools/test/linear-record.sh:14-16);
#   - the six compilers M0-M5, M0-M3 of docs/elements/specs/E272-duplicate-label-SPEC.md
#     §4 and M4, M5 of E310's SPEC §3 step 1, each built from prog/compiler.prog
#     over a scratch lib/: M0 unedited, M1 and M3 one edit to lowering/mach/asm-reloc,
#     M2 one edit to lowering/compile-emit, M4 and M5 one edit to lowering/label.
#     The rows import prelude/prelude and ports/stdio and the mutants edit only
#     the compiler, so one set of blobs serves the base and every mutant.
#
# Each edit is refused unless its needle occurs exactly once and the file
# changed (tools/test/linear-record.sh's `edit`). No `timeout` and no stderr
# file: every deadline is the judge's, through gj-run (records/author-calls.md:546, :547).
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
FX="$HERE/samples/e272"
ASM="lowering/mach/asm-reloc.chiral"
CEM="lowering/compile-emit.chiral"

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

mkdir -p "$S/elf"
LINES="$S/lines"
{ echo "cc $CC"; echo "tmp $S/elf"; } >"$LINES"
row() {
  blob "$REPO/lib" "$2" "$S/$1.blob" 2>/dev/null || { : >"$S/$1.blob"; say "row $1 did not resolve"; }
  echo "fx $1 $S/$1.blob" >>"$LINES"
}
row R1 "$HERE/samples/e272_reject_def_named_heapptr.prog"
row R2 "$FX/r2_heapbase.prog"
row R3 "$FX/r3_heapend.prog"
row R4 "$FX/r4_heapreserve.prog"
row R5 "$FX/r5_arena_grow.prog"
row R6 "$FX/r6_nb_heap_allocated.prog"
row R9 "$FX/r9_startsp.prog"
row R10 "$FX/r10_nb_start_sp.prog"
row R7 "$FX/r7_lit0.prog"
row R8 "$FX/r8_b0.prog"
row C1 "$FX/c1_hp_ctl.prog"
row C2 "$FX/c2_nb_bcat.prog"

# mutant LABEL MODULE NEEDLE REPLACEMENT -> a `mut` line: a compiler built from
# prog/compiler.prog over a scratch lib/ with the edit to MODULE, the base
# source, and a copy of the edited source. A refused edit hands in the base as
# its own mutant source, which the judge reads red. M0 is called with an empty
# NEEDLE and makes no edit: the path alone.
MUTS=""
mutant() {
  local name="$1" mod="$2" L="$S/lib-$1"
  rm -rf "$L"; cp -a "$REPO/lib" "$L"
  [ -L "$L" ] && { say "$name: the scratch lib/ is a symlink"; return 1; }
  rm -f "$S/$name"
  if [ -z "$3" ] || edit "$L/$mod" "$3" "$4"; then
    cp "$L/$mod" "$S/$name.src"
    ( cd "$REPO" && chirality_blob_file "$L:$REPO/prog" prog/compiler.prog ) >"$S/$name.cblob" \
      && ( ulimit -s unlimited; "$CC" <"$S/$name.cblob" >"$S/$name" ) && [ -s "$S/$name" ] && chmod +x "$S/$name" \
      || { rm -f "$S/$name"; say "$name did not build"; }
  else
    cp "$REPO/lib/$mod" "$S/$name.src"
  fi
  MUTS="${MUTS}mut $name $S/$name $REPO/lib/$mod $S/$name.src
"
  rm -rf "$L" "$S/$name.cblob"
}

mutant M0 "$ASM" '' ''
mutant M1 "$ASM" '(case (m-insert-new Str I64 str-cmp l o acc)' '(case (some (m-insert Str I64 str-cmp l o acc))'
mutant M2 "$CEM" '(first-dup-go image nil)' '(first-dup-go nil nil)'
mutant M3 "$ASM" '((some t) (offs->tree rest t))' '((some t) (tbl-dup "e272-m3"))'
mutant M4 "lowering/label.chiral" '(lbl-shut "lit" (i64->str n))' '(str-cat "$lit" (i64->str n))'
mutant M5 "lowering/label.chiral" '(lbl-shut "b" (i64->str n))' '(str-cat "$b" (i64->str n))'

# the judge, last
judge_build "$REPO/prog/gate-duplicate-label.chiral" gate-duplicate-label-main "$S/judge" \
  || { echo "  FAIL  the judge did not build"; echo "  duplicate-label: 0 passed, 1 failed"; exit 1; }
{ cat "$LINES"; printf 'mode full\n%s' "$MUTS"; } | ( ulimit -s unlimited; "$S/judge" )
