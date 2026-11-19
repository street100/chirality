#!/usr/bin/env bash
# default-arm.sh -- a default arm is judged as the named arms it stands for
# (E269), suite phase 67.
#
# The front end of a native gate: it builds and judges nothing itself. Every
# verdict is a row of prog/gate-default-arm.chiral, built with the promoted
# binary through tools/test/judge.sh's `judge_build` and run as this file's
# last command, its inputs handed on stdin as lines. The rows and the mutants
# are listed in the judge's header and in
# docs/elements/specs/E269-default-arm-SPEC.md §4. What is here:
#
#   - the six samples tools/test/samples/e269/*.chiral (R3 R4 C1 A1 A2 A3),
#     resolved under lib:prog with a `compile-main` appended, each judged def
#     off its reach (SPEC §2, unreached defs);
#   - the two moved Phase 12 fixtures
#     tools/test/samples/e269_reject_wildcard_arm_drops_{linear,pool}.prog
#     (R1 R2), resolved and NOT appended: each defines its own compile-main;
#   - M0 to M3: M0 a compiler built from prog/compiler.prog over an unedited
#     scratch lib/, M1-M3 the same over a scratch lib/ with one edit to
#     typing/kernel. The samples import only prelude and ports and a mutant
#     edits only the compiler, so one set of blobs serves the base and every
#     mutant.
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
FX="$HERE/samples/e269"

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

LINES="$S/lines"
mkdir -p "$S/elf"
{ echo "cc $CC"; echo "scratch $S/elf"; } >"$LINES"
# row ID SRC APPEND -> an `fx` line; APPEND 1 adds a compile-main
row() {
  local id="$1" src="$2" app="$3"
  blob "$REPO/lib" "$src" "$S/$id.blob" 2>/dev/null || { : >"$S/$id.blob"; say "sample $id did not resolve"; }
  [ "$app" = 1 ] && printf '(def compile-main (=> I64 I64) (lam (n) 0))\n' >>"$S/$id.blob"
  echo "fx $id $S/$id.blob" >>"$LINES"
}
row R1 "$HERE/samples/e269_reject_wildcard_arm_drops_linear.prog" 0
row R2 "$HERE/samples/e269_reject_wildcard_arm_drops_pool.prog" 0
row R3 "$FX/r3.chiral" 1
row R4 "$FX/r4.chiral" 1
row C1 "$FX/c1.chiral" 1
row A1 "$FX/a1.chiral" 1
row A2 "$FX/a2.chiral" 1
row A3 "$FX/a3.chiral" 1

# mutant LABEL [NEEDLE REPLACEMENT] -> a `mut` line: a compiler built from
# prog/compiler.prog over a scratch lib/, with the edit to typing/kernel unless
# LABEL is M0, the base source, and a copy of the source it was built from. A
# refused edit hands in the base as its own mutant source, which the judge
# reads red.
K=typing/kernel.chiral
MUTS=""
mutant() {
  local name="$1" L="$S/lib-$1" ok=1
  rm -rf "$L"; cp -a "$REPO/lib" "$L"
  [ -L "$L" ] && { say "$name: the scratch lib/ is a symlink"; return 1; }
  rm -f "$S/$name"
  if [ "$name" != M0 ]; then edit "$L/$K" "$2" "$3" || ok=0; fi
  if [ "$ok" = 1 ]; then
    cp "$L/$K" "$S/$name.src"
    ( cd "$REPO" && chirality_blob_file "$L:$REPO/prog" prog/compiler.prog ) >"$S/$name.cblob" \
      && ( ulimit -s unlimited; "$CC" <"$S/$name.cblob" >"$S/$name" ) && [ -s "$S/$name" ] && chmod +x "$S/$name" \
      || { rm -f "$S/$name"; say "$name did not build"; }
  else
    cp "$REPO/lib/$K" "$S/$name.src"
  fi
  MUTS="${MUTS}mut $name $S/$name $REPO/lib/$K $S/$name.src
"
  rm -rf "$L" "$S/$name.cblob"
}

mutant M0
mutant M1 '(dflt-walk sig (rev-vals targs) cs covered)' '(u-ok nil)'
mutant M2 '((ft-err m) (u-err m))' '((ft-err m) (dflt-walk sig env rest cov))'
mutant M3 '(name-in kn cov)' 'false'

# the judge, last
judge_build "$REPO/prog/gate-default-arm.chiral" gate-default-arm-main "$S/judge" \
  || { echo "  FAIL  the judge did not build"; echo "  default-arm: 0 passed, 1 failed"; exit 1; }
{ cat "$LINES"; printf 'mode full\n%s' "$MUTS"; } | ( ulimit -s unlimited; "$S/judge" )
