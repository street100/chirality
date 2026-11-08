#!/usr/bin/env bash
# op-agree.sh -- the operation sets agree (E284), suite phase 79.
#
# The front end of a native gate: it builds and judges nothing itself. Every
# verdict is a row of prog/gate-op-agree.chiral, built with the promoted binary
# through tools/test/judge.sh's `judge_build` and run as this file's last
# command, its inputs handed on stdin as lines. The rows and the mutants are
# listed in the judge's header. What is here:
#
#   - the probe tools/test/samples/e284/op-probe.prog and its subject
#     tools/test/samples/e284/subject.prog, each resolved over one scratch copy
#     of lib/ per leg (the base, then each mutant), so a mutant reaches both the
#     probe's own closure and the subject's prelude. The judge compiles the
#     probe with $CC and runs it; nothing is compiled here;
#   - the eight mutants of docs/elements/specs/E284-op-roundtrip-SPEC.md §4,
#     each a scratch lib/ with named edits to prelude/prelude, lowering/tal/erase
#     and lowering/x64/mach. For each, the base copies of the files it edits are
#     concatenated in §4's order to <label>.base and the edited copies to
#     <label>.src; a refused edit empties <label>.src, which the judge reads red.
#
# Each edit is refused unless its needle occurs exactly once and the file
# changed (tools/test/zero-contract.sh's `edit`). A failed resolve leaves an
# empty blob. No compiler is built: every mutant edits sources the probe's blob
# carries. No `timeout` and no stderr file: every deadline is the judge's,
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
# each leg is a mutated tree (bin/chirality-resolve.sh:80-82)
export CHIRALITY_NO_CACHE=1

S="$(mktemp -d)"
trap 'rm -rf "$S"' EXIT
PROBE="$HERE/samples/e284/op-probe.prog"
SUBJ="$HERE/samples/e284/subject.prog"
P=prelude/prelude.chiral
E=lowering/tal/erase.chiral
M=lowering/x64/mach.chiral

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

# fresh LABEL -> a scratch copy of lib/ at $S/lib-LABEL
fresh() { rm -rf "$S/lib-$1"; cp -a "$REPO/lib" "$S/lib-$1"; }

# blobs LABEL -> the probe and the subject resolved over $S/lib-LABEL
blobs() {
  local L="$S/lib-$1"
  ( cd "$REPO" && chirality_blob_file "$L:$REPO/prog" "$PROBE" ) >"$S/$1.pblob" 2>/dev/null \
    || { : >"$S/$1.pblob"; say "$1: the probe did not resolve"; }
  ( cd "$REPO" && chirality_blob_file "$L:$REPO/prog" "$SUBJ" ) >"$S/$1.sblob" 2>/dev/null \
    || { : >"$S/$1.sblob"; say "$1: the subject did not resolve"; }
}

LINES="$S/lines"
{ echo "cc $CC"; echo "tmp $S"; } >"$LINES"
fresh base; blobs base; rm -rf "$S/lib-base"
echo "leg base $S/base.pblob $S/base.sblob" >>"$LINES"

# mutant LABEL MOD... -> a `mut` line; the caller has edited $S/lib-LABEL
mutant() {
  local name="$1" L="$S/lib-$1" f refused=0; shift
  : >"$S/$name.base"; : >"$S/$name.src"
  for f in "$@"; do
    cat "$REPO/lib/$f" >>"$S/$name.base"; cat "$L/$f" >>"$S/$name.src"
    [ ! -e "$L/$f.refused" ] || refused=1
  done
  [ "$refused" = 0 ] || : >"$S/$name.src"
  blobs "$name"
  echo "mut $name $S/$name.base $S/$name.src $S/$name.pblob $S/$name.sblob" >>"$LINES"
  rm -rf "$L"
}

fresh MU1
edit "$S/lib-MU1/$P" '(extern mulhu (-> I64 I64 I64))' ''
mutant MU1 "$P"

fresh MU2
edit "$S/lib-MU2/$E" '(true (some (op-bor)))' '(true (some (op-bxor)))'
mutant MU2 "$E"

fresh MU3
edit "$S/lib-MU3/$P" '(op-bor) (op-bxor) (op-shl))' '(op-bor) (op-bxor) (op-shl) (op-rotl))'
edit "$S/lib-MU3/$P" '((op-shl) "shl"))))' '((op-shl) "shl") ((op-rotl) "rotl"))))'
edit "$S/lib-MU3/$M" '((op-shl)   x-shl-cl))))' '((op-shl)   x-shl-cl) ((op-rotl) x-shl-cl))))'
edit "$S/lib-MU3/$M" '((op-mulhi) (bcat (x-mov-rcx-imm imm) (op-bytes op))))))' \
  '((op-mulhi) (bcat (x-mov-rcx-imm imm) (op-bytes op))) ((op-rotl) (bcat (x-mov-rcx-imm imm) (op-bytes op))))))'
mutant MU3 "$P" "$M"

fresh MU4
edit "$S/lib-MU4/$P" '(op-bor) (op-bxor) (op-shl))' '(op-bor) (op-bxor) (op-shl) (op-rotl))'
edit "$S/lib-MU4/$P" '((op-shl) "shl"))))' '((op-shl) "shl") ((op-rotl) "rotl"))))'
edit "$S/lib-MU4/$M" '((op-mulhi) (bcat (x-mov-rcx-imm imm) (op-bytes op))))))' \
  '((op-mulhi) (bcat (x-mov-rcx-imm imm) (op-bytes op))) ((op-rotl) (bcat (x-mov-rcx-imm imm) (op-bytes op))))))'
mutant MU4 "$P" "$M"

fresh MU5
edit "$S/lib-MU5/$P" '(extern mulhu (-> I64 I64 I64))' '(extern mulhu (-> I64 I64 Bool))'
mutant MU5 "$P"

fresh MU6
edit "$S/lib-MU6/$P" '((op-bxor) "bxor")' '((op-bxor) "bxr")'
mutant MU6 "$P"

fresh MU7
edit "$S/lib-MU7/$P" '((op-lei) true) ' ''
mutant MU7 "$P"

# the last line of op-parse: `(false (none` and 35 `)`
PARSE_END="(false (none$(printf ')%.0s' $(seq 35))"
fresh MU8
edit "$S/lib-MU8/$P" '(op-bor) (op-bxor) (op-shl))' '(op-bor) (op-bxor) (op-shl) (op-bits (w I64)))'
edit "$S/lib-MU8/$P" '((op-shl) "shl"))))' '((op-shl) "shl") ((op-bits w) "bits"))))'
edit "$S/lib-MU8/$P" '(extern mulhu (-> I64 I64 I64))' '(extern mulhu (-> I64 I64 I64)) (extern bits (-> I64 I64 I64))'
edit "$S/lib-MU8/$E" '(true (some (op-shl)))' '(true (some (op-shl))) (false (case (str-eq op "bits") (true (some (op-bits 0)))'
edit "$S/lib-MU8/$E" "$PARSE_END" "$PARSE_END))"
edit "$S/lib-MU8/$M" '((op-shl)   x-shl-cl))))' '((op-shl)   x-shl-cl) ((op-bits w) x-shl-cl))))'
edit "$S/lib-MU8/$M" '((op-mulhi) (bcat (x-mov-rcx-imm imm) (op-bytes op))))))' \
  '((op-mulhi) (bcat (x-mov-rcx-imm imm) (op-bytes op))) ((op-bits w) (bcat (x-mov-rcx-imm imm) (op-bytes op))))))'
mutant MU8 "$P" "$E" "$M"

# the judge, last
judge_build "$REPO/prog/gate-op-agree.chiral" gate-op-agree-main "$S/judge" \
  || { echo "  FAIL  the judge did not build"; echo "  op-agree: 0 passed, 1 failed"; exit 1; }
( ulimit -s unlimited; "$S/judge" <"$LINES" )
