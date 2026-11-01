#!/usr/bin/env bash
# zero-contract.sh -- the zero contract pinned (E255), suite phase 56.
#
# The front end of a native gate: it builds and judges nothing itself. Every
# verdict is a row of prog/gate-zero-contract.chiral, built with the promoted
# binary through tools/test/judge.sh's `judge_build` and run as this file's
# last command, its inputs handed on stdin as lines. The rows and the mutants
# are listed in the judge's header. What is here:
#
#   - each subject, one entry of prog/zero-subject.chiral: a generator built
#     with $CC over a lib/, run to emit an ELF of hand-written TAL under
#     whatever lib/memory/alloc-growing.chiral that lib/ holds;
#   - the alloc-fixed policy, memory/alloc-fixed.chiral copied over that path
#     with its def renamed, since lowering/x64/emit.chiral:9-15 names
#     alloc-growing at all three entries;
#   - the seven mutants of docs/elements/specs/E255-zero-contract-pinned-SPEC.md
#     §3, each a scratch lib/ with an overlay of tools/test/samples/e255/ or
#     named edits.
#
# Each edit is refused unless its needle occurs exactly once and the file
# changed (tools/test/peel-index.sh's `edit`). A refused edit empties that
# mutant's source file, so its row fails at the source check. A failed build
# step leaves no file, which the judge reads as se-noexec. No `timeout` and no
# stderr file: every deadline is the judge's, through gj-run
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
# each policy is a mutated tree (bin/chirality-resolve.sh:80-82)
export CHIRALITY_NO_CACHE=1

S="$(mktemp -d)"
trap 'rm -rf "$S"' EXIT
GEN="$REPO/prog/zero-subject.chiral"
OV="$HERE/samples/e255"
AG=memory/alloc-growing.chiral
SYS=lowering/tal/sys.chiral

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

# subject LIB ENTRY OUT -> the ELF ENTRY emits under the Alloc in LIB
subject() {
  rm -f "$3" "$3.gen"
  ( JB_LIB="$1" judge_blob "$GEN" "$2" ) >"$3.blob" || { say "$3 did not resolve"; return 1; }
  ( ulimit -s unlimited; "$CC" <"$3.blob" >"$3.gen" ) && [ -s "$3.gen" ] && chmod +x "$3.gen" \
    || { say "$3's generator did not build"; rm -f "$3.gen"; return 1; }
  ( ulimit -s unlimited; "$3.gen" >"$3" ) && [ -s "$3" ] && chmod +x "$3" \
    || { say "$3 was not emitted"; rm -f "$3"; }
  rm -f "$3.gen" "$3.blob"
}

LINES="$S/lines"; : >"$LINES"
subject "$REPO/lib" zero-subject-full "$S/full"
subject "$REPO/lib" zero-subject-cons "$S/cons"
echo "full $S/full" >>"$LINES"
echo "cons $S/cons" >>"$LINES"

L="$S/lib-fixed"; rm -rf "$L"; cp -a "$REPO/lib" "$L"
cp "$L/memory/alloc-fixed.chiral" "$L/$AG"
edit "$L/$AG" '(def alloc-fixed Alloc' '(def alloc-growing Alloc'
subject "$L" zero-subject-inside "$S/fixed-inside"
subject "$L" zero-subject-full "$S/fixed-full"
echo "fixed-inside $S/fixed-inside" >>"$LINES"
echo "fixed-full $S/fixed-full" >>"$LINES"
rm -rf "$L"

# mutant LABEL MOD -> a `mut` line; the caller has changed $S/lib-$1/MOD
mutant() {
  local name="$1" mod="$2" L="$S/lib-$1"
  cp "$L/$mod" "$S/$name.src"; [ ! -e "$L/$mod.refused" ] || : >"$S/$name.src"
  subject "$L" zero-subject-full "$S/$name.full"
  subject "$L" zero-subject-cons "$S/$name.cons"
  echo "mut $name $REPO/lib/$mod $S/$name.src $S/$name.full $S/$name.cons" >>"$LINES"
  rm -rf "$L"
}
overlay() { rm -rf "$S/lib-$1"; cp -a "$REPO/lib" "$S/lib-$1"; cp "$OV/$2" "$S/lib-$1/$AG"; mutant "$1" "$AG"; }
overlay M-FILL alloc-fill.chiral
overlay M-PAST alloc-past.chiral
overlay M-REWIND alloc-rewind.chiral
overlay M-REWIND-ZERO alloc-rewind-zero.chiral
rm -rf "$S/lib-M-UNROUND"; cp -a "$REPO/lib" "$S/lib-M-UNROUND"
edit "$S/lib-M-UNROUND/$SYS" '(cons 5 (cons 13 (cons 1 (cons 3 nil))))' '(cons 5 (cons 8 (cons 1 (cons 3 nil))))'
mutant M-UNROUND "$SYS"

# the mutants of the second instance: their two ELFs are inside, then full
fixedmut() {
  local name="$1" L="$S/lib-$1"
  cp "$L/$AG" "$S/$name.src"; [ ! -e "$L/$AG.refused" ] || : >"$S/$name.src"
  subject "$L" zero-subject-inside "$S/$name.inside"
  subject "$L" zero-subject-full "$S/$name.full"
  echo "mut $name $REPO/lib/memory/alloc-fixed.chiral $S/$name.src $S/$name.inside $S/$name.full" >>"$LINES"
  rm -rf "$L"
}
L="$S/lib-M-FIXED-FILL"; rm -rf "$L"; cp -a "$REPO/lib" "$L"; cp "$OV/alloc-fill.chiral" "$L/$AG"
edit "$L/$AG" '(mach-gbnw m) dst len' '(mach-bnw m) dst len'
edit "$L/$AG" '(alloc mach-galo zm-bytes' '(alloc mach-alo zm-bytes'
fixedmut M-FIXED-FILL
L="$S/lib-M-FIXED-GROW"; rm -rf "$L"; cp -a "$REPO/lib" "$L"; cp "$L/memory/alloc-fixed.chiral" "$L/$AG"
edit "$L/$AG" '(def alloc-fixed Alloc' '(def alloc-growing Alloc'
edit "$L/$AG" '    mach-bnw' '    mach-gbnw'
fixedmut M-FIXED-GROW

judge_build "$REPO/prog/gate-zero-contract.chiral" gate-zero-contract-main "$S/judge" \
  || { echo "  FAIL  the judge did not build"; echo "  zero-contract: 0 passed, 1 failed"; exit 1; }
( ulimit -s unlimited; "$S/judge" <"$LINES" )
