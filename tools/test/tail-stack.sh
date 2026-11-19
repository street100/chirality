#!/usr/bin/env bash
# tail-stack.sh -- tail calls past the argument registers (E266), suite phase 66.
#
# The front end of a native gate: it builds and judges nothing itself. Every
# verdict is a row of prog/gate-tail-stack.chiral, built with the promoted
# binary through tools/test/judge.sh's `judge_build` and run as this file's
# last command, its inputs handed on stdin as lines. The rows and the mutants
# are listed in the judge's header and in
# docs/elements/specs/E266-tail-call-past-argument-registers-SPEC.md §4. What
# is here:
#
#   - the generator prog/e266-tail-stack.prog, resolved through `judge_blob`
#     with e266-tail-stack-main as compile-main over two lib/s: lib/ itself and
#     the G8 fixture (x64-self-calls also names g1-go), a scratch copy edited in
#     lowering/x64/mach.chiral;
#   - the listing generator prog/e266-tail-listing.prog (row G7) over lib/,
#     its own program because the x64 and the listing Mach values do not lower
#     side by side (prog/e259-region-buffer.prog);
#   - the S roots tools/test/samples/e266/t7v.prog and c7.prog, resolved once:
#     they import only prelude/ and ports/ modules, which no mutant edits. The
#     judge compiles every generator and root with the compiler under test, the
#     candidate when CHIRALITY_COMPILE names one, else the promoted binary;
#   - the seven mutants MD, MS, MA, MC, MZ, ME, MH of SPEC §4, each one edit to
#     one lib/ file and the three generators over that edited lib/; MD also
#     hands in prog/compiler.prog resolved over its lib/, which the judge builds
#     into a compiler and compiles the S roots with: the phase's one compiler
#     build. MH's edit only shows over the G8 fixture lib/.
#
# Each edit is refused unless its needle occurs exactly once and the file
# changed (tools/test/region-buffer.sh's `edit`). A refused edit hands in the
# base source as the mutant's own, which the judge reads red. Compiles run
# under `ulimit -s unlimited`; the judge runs every subject under `ulimit -s
# 8192` itself. No `timeout` and no stderr file: every deadline is the judge's,
# through gj-run (records/author-calls.md:546, :547).
set -uo pipefail

HERE="$(cd "$(dirname "$0")" && pwd)"
REPO="$(cd "$HERE/../.." && pwd)"

CC="${CHIRALITY_COMPILE:-}"
[ -n "$CC" ] || CC="$REPO/bin/chirality-bin"
[ -x "$CC" ] || { echo "no compiler found (bin/chirality-bin)"; exit 2; }
JB_REPO="$REPO"
# shellcheck disable=SC1091
. "$HERE/judge.sh"
# each lib/ here is a scratch tree (bin/chirality-resolve.sh:80-82)
export CHIRALITY_NO_CACHE=1

S="$(mktemp -d)"
trap 'rm -rf "$S"' EXIT
GEN="$REPO/prog/e266-tail-stack.prog"
LGEN="$REPO/prog/e266-tail-listing.prog"
X64=lowering/x64/mach.chiral
TA=lowering/mach/tail-area.chiral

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

# the G8 fixture: the conformer's self-call list also names G1's g1-go
fix_s() {
  edit "$1/$X64" '(def x64-self-calls (List Str) (cons "nb-arena-grow" nil))' \
    '(def x64-self-calls (List Str) (cons "nb-arena-grow" (cons "g1-go" nil)))'
}

# blob ROOT ENTRY LIB OUT -> ROOT over LIB, ENTRY as compile-main
blob() { JB_LIB="$3" judge_blob "$1" "$2" >"$4" 2>/dev/null || { : >"$4"; say "$1 over $3 did not resolve"; }; }

# gens LIB NAME -> NAME.b, NAME.s and NAME.l: the generator over LIB and the G8
# fixture, and the listing generator over LIB
gens() {
  local L="$1" n="$2"
  blob "$GEN" e266-tail-stack-main "$L" "$n.b"
  blob "$LGEN" e266-tail-listing-main "$L" "$n.l"
  rm -rf "$L.s"; cp -a "$L" "$L.s"
  if fix_s "$L.s"; then blob "$GEN" e266-tail-stack-main "$L.s" "$n.s"; else : >"$n.s"; fi
  rm -rf "$L.s"
}

LINES="$S/lines"
mkdir -p "$S/run"
{ echo "cc $CC"; echo "tmp $S/run"; } >"$LINES"
L="$S/lib-base"; rm -rf "$L"; cp -a "$REPO/lib" "$L"
[ ! -L "$L" ] || { say "the scratch lib/ is a symlink"; exit 2; }
gens "$L" "$S/gen"
rm -rf "$L"
{ echo "gen b $S/gen.b"; echo "gen s $S/gen.s"; echo "gen l $S/gen.l"; } >>"$LINES"
for r in t7v c7; do
  ( cd "$REPO" && chirality_blob_file "$REPO/lib:$REPO/prog" "tools/test/samples/e266/$r.prog" ) >"$S/$r.blob" 2>/dev/null \
    || { : >"$S/$r.blob"; say "the root $r did not resolve"; }
done
{ echo "root S1 $S/t7v.blob"; echo "root S2 $S/c7.blob"; } >>"$LINES"

# m LABEL FILE NEEDLE REPLACEMENT [cc] -> a `mut` line: the generators over a
# scratch lib/ with one edit to FILE, the base source, the edited copy, and,
# with `cc`, prog/compiler.prog over that lib/
MUTS="$S/muts"; : >"$MUTS"
m() {
  local name="$1" f="$2" L="$S/lib-$1" ccb="-"
  rm -rf "$L"; cp -a "$REPO/lib" "$L"
  [ ! -L "$L" ] || { say "$name: the scratch lib/ is a symlink"; exit 2; }
  if edit "$L/$f" "$3" "$4"; then
    cp "$L/$f" "$S/$name.src"
    gens "$L" "$S/$name"
    if [ "${5:-}" = cc ]; then
      ccb="$S/$name.cc.blob"
      ( cd "$REPO" && chirality_blob_file "$L:$REPO/prog" prog/compiler.prog ) >"$ccb" 2>/dev/null || { : >"$ccb"; say "$name: the compiler did not resolve"; }
    fi
  else
    cp "$REPO/lib/$f" "$S/$name.src"; : >"$S/$name.b"; : >"$S/$name.s"; : >"$S/$name.l"
    [ "${5:-}" = cc ] && { ccb="$S/$name.cc.blob"; : >"$ccb"; }
  fi
  echo "mut $name $REPO/lib/$f $S/$name.src $S/$name.b $S/$name.s $S/$name.l $ccb" >>"$MUTS"
  rm -rf "$L"
}

m MD "$TA" '(lam (f args) (some (pair f args))))' \
  '(lam (f args) (case (<=i (length I64 args) 6) (true (some (pair f args))) (false none))))' cc
m MS "$X64" '(x-store-rax-rbp (stk-arg-disp ap))' '(x-store-rsp (* 8 (- ap 6)))'
m MA "$TA" '(ta-rev fs (m-empty Str (List Str)))' '(m-empty Str (List Str))'
m MC lowering/mach/emit-core.chiral '(max (max 0 (- (length I64 args) 6)) (max (- k 7) (area-of ar fname)))))' \
  '(case (<=i (length I64 args) 6) (true 0) (false (max (max 0 (- (length I64 args) 6)) (max (- k 7) (area-of ar fname)))))))'
m MZ lowering/compile-emit.chiral '(x-sub-rsp (frame area))' '(x-sub-rsp 0)'
m ME "$TA" '(case (regs-eq? dsts srcs) (true (tp-hit fname args)) (false none)))' \
  '(case (regs-eq? dsts srcs) (true (case (<=i (length I64 args) 6) (true (tp-hit fname args)) (false none))) (false none)))'
m MH lowering/compile-emit.chiral '(case (self-call-offender am x64-self-calls)' '(case (the (Maybe Str) (none))'

# the judge, last
judge_build "$REPO/prog/gate-tail-stack.chiral" gate-tail-stack-main "$S/judge" \
  || { echo "  FAIL  the judge did not build"; echo "  tail-stack: 0 passed, 1 failed"; exit 1; }
{ cat "$LINES" "$MUTS"; } | ( ulimit -s unlimited; "$S/judge" )
