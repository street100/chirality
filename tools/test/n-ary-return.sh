#!/usr/bin/env bash
# n-ary-return.sh -- the n-ary return (E263), suite phase 65.
#
# The front end of a native gate: it builds and judges nothing itself. Every
# verdict is a row of prog/gate-n-ary-return.chiral, built with the promoted
# binary through tools/test/judge.sh's `judge_build` and run as this file's
# last command, its inputs handed on stdin as lines. The rows and the mutants
# are listed in the judge's header and in
# docs/elements/specs/E263-n-ary-return-call-hands-SPEC.md §4. What is here:
#
#   - the generator prog/e263-n-ary-return.prog, resolved through `judge_blob`
#     with e263-n-ary-return-main as compile-main over three lib/s: lib/ itself,
#     the W2 fixture (native-lib gains a routine whose ti-calln names a routine
#     outside it) and the W3 fixture (buf-lib gains a leaf returning two words),
#     each a scratch copy edited in lowering/tal/bytes.chiral, as
#     tools/test/zero-contract.sh builds over its own fixture lib/; the judge
#     compiles each with the compiler under test, the candidate when
#     CHIRALITY_COMPILE names one, else the promoted binary, runs it in a
#     directory of its own, reads its lines and runs the subjects it wrote;
#   - the eleven mutants MN1 to MN11 of SPEC §4, each one edit to one lib/ file,
#     and the same three generators over that edited lib/.
#
# Each edit is refused unless its needle occurs exactly once and the file
# changed (tools/test/region-buffer.sh's `edit`). A refused edit hands in the
# base source as the mutant's own, which the judge reads red. No `timeout` and
# no stderr file: every deadline is the judge's, through gj-run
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
# each lib/ here is a scratch tree (bin/chirality-resolve.sh:80-82)
export CHIRALITY_NO_CACHE=1

S="$(mktemp -d)"
trap 'rm -rf "$S"' EXIT
GEN="$REPO/prog/e263-n-ary-return.prog"
BYT=lowering/tal/bytes.chiral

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

# the fixtures: native-lib and buf-lib renamed, each rebuilt at the file's end
# with one routine in front
fix_w2() {
  edit "$1/$BYT" '(def native-lib (List TIFn)' '(def native-lib0 (List TIFn)' || return 1
  cat >>"$1/$BYT" <<'W2'

; E263 phase 65's W2 fixture: a native-lib routine whose ti-calln names a routine outside it
(def e263-w2-t TIFn (ti-fn "e263-w2" 1 3 (t-seq (ti-calln (cons 1 (cons 2 nil)) "e263-nowhere" (cons 0 nil)) (ti-ret 1))))
(def native-lib (List TIFn) (cons e263-w2-t native-lib0))
W2
}
fix_w3() {
  edit "$1/$BYT" '(def buf-lib (List TIFn)' '(def buf-lib0 (List TIFn)' || return 1
  cat >>"$1/$BYT" <<'W3'

; E263 phase 65's W3 fixture: a buf-lib leaf returning (x, x + 1) in two words
(def e263-w3-leaf-t TIFn (ti-fn "e263-w3-leaf" 1 3 (t-seq (ti-const 1 1) (t-seq (ti-prim 2 (op-add) 0 1) (ti-retn (cons 0 (cons 2 nil)))))))
(def buf-lib (List TIFn) (cons e263-w3-leaf-t buf-lib0))
W3
}

# genblob LIB OUT -> the generator over LIB, e263-n-ary-return-main as compile-main
genblob() { JB_LIB="$1" judge_blob "$GEN" e263-n-ary-return-main >"$2" 2>/dev/null || { : >"$2"; say "the generator over $1 did not resolve"; }; }

# gens LIB NAME -> NAME.b, NAME.w2 and NAME.w3: the generator over LIB and its two fixtures
gens() {
  local L="$1" n="$2"
  genblob "$L" "$n.b"
  rm -rf "$L.w2" "$L.w3"; cp -a "$L" "$L.w2"; cp -a "$L" "$L.w3"
  if fix_w2 "$L.w2"; then genblob "$L.w2" "$n.w2"; else : >"$n.w2"; fi
  if fix_w3 "$L.w3"; then genblob "$L.w3" "$n.w3"; else : >"$n.w3"; fi
  rm -rf "$L.w2" "$L.w3"
}

LINES="$S/lines"
mkdir -p "$S/run"
{ echo "cc $CC"; echo "tmp $S/run"; } >"$LINES"
L="$S/lib-base"; rm -rf "$L"; cp -a "$REPO/lib" "$L"
[ ! -L "$L" ] || { say "the scratch lib/ is a symlink"; exit 2; }
gens "$L" "$S/gen"
rm -rf "$L"
{ echo "gen b $S/gen.b"; echo "gen w2 $S/gen.w2"; echo "gen w3 $S/gen.w3"; } >>"$LINES"

# m LABEL FILE NEEDLE REPLACEMENT -> a `mut` line: the generators over a scratch
# lib/ with one edit to FILE, the base source, and the edited copy
MUTS="$S/muts"; : >"$MUTS"
m() {
  local name="$1" f="$2" L="$S/lib-$1"
  rm -rf "$L"; cp -a "$REPO/lib" "$L"
  [ ! -L "$L" ] || { say "$name: the scratch lib/ is a symlink"; exit 2; }
  if edit "$L/$f" "$3" "$4"; then
    cp "$L/$f" "$S/$name.src"
    gens "$L" "$S/$name"
  else
    cp "$REPO/lib/$f" "$S/$name.src"; : >"$S/$name.b"; : >"$S/$name.w2"; : >"$S/$name.w3"
  fi
  echo "mut $name $REPO/lib/$f $S/$name.src $S/$name.b $S/$name.w2 $S/$name.w3" >>"$MUTS"
  rm -rf "$L"
}

X64=lowering/x64/mach.chiral
m MN1 "$X64" '(true (cons (a-bytes (x-load-arg (res-argreg k) r)) (x-retn-regs rest (+ k 1))))' \
  '(true (case (=i k 1) (true (x-retn-regs rest (+ k 1))) (false (cons (a-bytes (x-load-arg (res-argreg k) r)) (x-retn-regs rest (+ k 1))))))'
m MN2 "$X64" '(append Asm stores (wrap (x-add-rsp s)))' '(cons (a-bytes (x-add-rsp s)) stores)'
m MN3 "$X64" '(x-store-rax-rbp (+ 16 (* 8 (- k 7))))' '(x-store-rax-rbp (+ 24 (* 8 (- k 7))))'
m MN4 lowering/tal/ret-arity.chiral '(lam (image entry) (ra-offender (image-arities image) image entry)))' '(lam (image entry) (none)))'
m MN5 lowering/tal/ir.chiral '((ti-calln dsts fname args) (some fname))' '((ti-calln dsts fname args) (none))'
m MN6 lowering/tal/check.chiral '((t-ret srcs) (case (len=? srcs ret)' '((t-ret srcs) (case true'
m MN7 lowering/tal/check.chiral '(true (case (and (tys-len=? sigrets tys) (len=? dsts tys))' '(true (case true'
m MN8 lowering/mach/tail-area.chiral '(case (regs-eq? dsts srcs)' '(case false'
m MN9 lowering/tal/erase.chiral '(_ (xi-ok (n-calln dsts f srcs)))))))' '(_ (xi-ok (n-call d f srcs)))))))'
m MN10 lowering/mach/emit-core.chiral '((ti-calln dsts fname args) (cenv-del-all c dsts)))))' '((ti-calln dsts fname args) c))))'
m MN11 "$X64" '(x-load-arg (res-argreg k) r)' \
  '(x-load-arg (case (=i k 2) (true 1) (false (case (=i k 3) (true 0) (false (res-argreg k))))) r)'

# the judge, last
judge_build "$REPO/prog/gate-n-ary-return.chiral" gate-n-ary-return-main "$S/judge" \
  || { echo "  FAIL  the judge did not build"; echo "  n-ary-return: 0 passed, 1 failed"; exit 1; }
{ cat "$LINES" "$MUTS"; } | ( ulimit -s unlimited; "$S/judge" )
