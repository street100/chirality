#!/usr/bin/env bash
# guard-audit.sh -- the guard audit before E176's trap (E314), suite phase 116.
#
# The front end of a native gate: it builds and judges nothing itself. Every
# verdict is a row of prog/gate-guard-audit.chiral, built with the promoted
# binary through tools/test/judge.sh's `judge_build` and run as this file's
# last command, its inputs handed on stdin as lines. The rows and the mutants
# are listed in the judge's header. What is here:
#
#   - the subjects, tools/test/samples/e314/e314_*.prog, and prog/resolve.prog
#     and prog/shape-census.prog, each resolved over lib/, prog/ and
#     tools/test/census (judge_blob's roots) and built with $CC; shape's input
#     is two tracked modules whose heads are shorter than `-fail` (the whole
#     tree's readings outgrow the judge's arena under the 1024 MB cap). No subject reaches wl-path
#     (prog/demo/wl-client.chiral): its env-open extern lowers since E392, but
#     no row for wl-path is written, so R26 and M26 are absent (records/bounds-census.md);
#   - the mutants of docs/elements/specs/E314-guard-audit-SPEC.md §4, each a
#     scratch copy of one file with one def (two for M9) put back to its body
#     before E314: the needle is tools/test/samples/e314/mut/<M>.new, the
#     replacement <M>.old. The copy sits in an overlay root searched first, so
#     the subject resolves it in place of the tracked file;
#   - the census table, a copy of it with one extra C3 row (MC1), the record,
#     and what `git cat-file -t` prints for the two trees the table names.
#
# Each edit is refused unless its needle occurs exactly once and the file
# changed; a refused edit empties that mutant's source file, so its row fails
# at the source check. A failed build leaves no file, which the judge reads
# as not run. No `timeout`: every deadline is the judge's, through gj-run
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
export CHIRALITY_NO_CACHE=1

S="$(mktemp -d)"
trap 'rm -rf "$S"' EXIT
SM="$HERE/samples/e314"
ROOTS="$REPO/lib:$REPO/prog:$REPO/tools/test/census"

say() { echo "  build $1"; }

# bld ROOTS SRC OUT -> OUT, the ELF of SRC resolved over ROOTS
bld() {
  rm -f "$3"
  ( cd "$REPO" && chirality_blob_file "$1" "$2" ) >"$3.blob" 2>/dev/null && [ -s "$3.blob" ] \
    || { say "$2 did not resolve"; rm -f "$3.blob"; return 1; }
  ( ulimit -s unlimited; "$CC" <"$3.blob" >"$3" 2>/dev/null ) && [ -s "$3" ] && chmod +x "$3" \
    || { say "$2 did not build"; rm -f "$3"; }
  rm -f "$3.blob"
}

# src NAME -> the subject's source
src() {
  case "$1" in
    resolve) echo "$REPO/prog/resolve.prog" ;;
    shape)   echo "$REPO/prog/shape-census.prog" ;;
    *)       echo "$SM/e314_$1.prog" ;;
  esac
}

LINES="$S/lines"; : >"$LINES"
bld "$ROOTS" "$SM/e314_r0.prog" "$S/r0"
echo "r0 $S/r0" >>"$LINES"
for n in reg grc gi gtf gsr gsh gur gp apc wire eval pin resolve shape; do
  bld "$ROOTS" "$(src "$n")" "$S/base-$n"
  echo "subject $n $S/base-$n" >>"$LINES"
done
printf '%s\n' lib/prelude/prelude.chiral lib/protocol/wire.chiral >"$S/shape.list"
echo "shape-args $REPO $S/shape.list" >>"$LINES"

# edit FILE NEEDLE-FILE REPLACEMENT-FILE -> 0 when the needle matched once and FILE changed
edit() {
  local f="$1" n r c
  n="$(cat "$2"; echo x)"; n="${n%x}"
  r="$(cat "$3"; echo x)"; r="${r%x}"
  c="$(cat "$f"; echo x)"; c="${c%x}"
  [ -n "$n" ] && [[ "$c" == *"$n"* ]] && [[ "$c" != *"$n"*"$n"* ]] \
    || { say "refused: the needle $2 does not occur once in $f"; : >"$f.refused"; return 1; }
  printf '%s' "${c/"$n"/"$r"}" >"$f"
  cmp -s "$f" <(printf '%s' "$c") && { say "refused: the edit changed nothing in $f"; : >"$f.refused"; return 1; }
  return 0
}

# mutant M SUBJECT FILE PARTS... -> a `mut` line. FILE is repo-relative; a
# lib/ or prog/ module is overlaid at its key, a root program is copied whole.
mutant() {
  local m="$1" sub="$2" f="$3" ov="$S/ov-$1" key dst ok=1
  shift 3
  key="${f#lib/}"; key="${key#prog/}"
  dst="$ov/$key"
  mkdir -p "$(dirname "$dst")"
  cp "$REPO/$f" "$dst"
  for p in "$@"; do edit "$dst" "$SM/mut/$p.new" "$SM/mut/$p.old" || ok=0; done
  cp "$dst" "$S/$m.src"
  if [ "$ok" = 1 ] && ! [ -e "$dst.refused" ]; then
    case "$sub" in
      resolve|shape) bld "$ROOTS" "$dst" "$S/$m.elf" ;;
      *)             bld "$ov:$ROOTS" "$(src "$sub")" "$S/$m.elf" ;;
    esac
  else
    : >"$S/$m.src"
  fi
  echo "mut $m $sub $REPO/$f $S/$m.src $S/$m.elf" >>"$LINES"
}

# the gate modules a mutant copies are judges of their own phases; each is
# named once, in an assignment, and this file builds none of them
F_REG=prog/gate-registration.chiral
F_GRC=prog/gate-run-cgroup.chiral
F_GI=prog/gate-i64-str.chiral
F_GTF=prog/gate-test-floor.chiral
F_GSR=prog/gate-shamir-refresh.chiral
F_GSH=prog/gate-shamir.chiral
F_GUR=prog/gate-user-refusal.chiral
F_GP=prog/gate-pin.chiral
mutant M1  reg     "$F_REG"  M1
mutant M2  reg     "$F_REG"  M2
mutant M3  grc     "$F_GRC"  M3
mutant M4  gi      "$F_GI"   M4
mutant M5  gtf     "$F_GTF"  M5
mutant M6  gtf     "$F_GTF"  M6
mutant M7  gsr     "$F_GSR"  M7
mutant M8  gsh     "$F_GSH"  M8
mutant M9  gur     "$F_GUR"  M9a M9b
mutant M10 gp      "$F_GP"   M10
mutant M11 apc     lib/protocol/apc.chiral          M11
mutant M13 apc     lib/protocol/apc.chiral          M13
mutant M14 apc     lib/protocol/apc.chiral          M14
mutant M15 apc     lib/protocol/apc.chiral          M15
mutant M16 apc     lib/protocol/apc.chiral          M16
mutant M17 apc     lib/protocol/apc.chiral          M17
mutant M18 apc     lib/protocol/apc.chiral          M18
mutant M19 wire    lib/protocol/wire.chiral         M19
mutant M20 wire    lib/protocol/wire.chiral         M20
mutant M22 wire    lib/protocol/wire.chiral         M22
mutant M23 eval    lib/lowering/tal/eval.chiral     M23
mutant M24 pin     lib/evidence/pin-text.chiral     M24
mutant M25 resolve prog/resolve.prog                M25
mutant M27 shape   prog/shape-census.prog           M27

# the census rows: the table, MC1's copy, the record, the two trees
T="$REPO/tools/bounds-census/census.tsv"
cp "$T" "$S/mc1.tsv"
printf 'C3\tmc1\tnone\tgate\tstr-sub\tprog/e314-mc1.chiral\t1\tga-mc1\t1\thand\tMC1 planted\t(str-sub s 0 3)\n' >>"$S/mc1.tsv"
read -r _ _ _ _ _ lt _ pt _ < <(head -1 "$T" | tr -d ';')
{
  echo "census $T"
  echo "census-mc1 $S/mc1.tsv"
  echo "record $REPO/records/bounds-census.md"
  echo "trees $lt $pt $(git -C "$REPO" cat-file -t "$lt" 2>/dev/null || echo missing) $(git -C "$REPO" cat-file -t "$pt" 2>/dev/null || echo missing)"
} >>"$LINES"

judge_build "$REPO/prog/gate-guard-audit.chiral" gate-guard-audit-main "$S/judge" \
  || { echo "  FAIL  the judge did not build"; echo "  guard-audit: 0 passed, 1 failed"; exit 1; }
( ulimit -s unlimited; "$S/judge" <"$LINES" )
