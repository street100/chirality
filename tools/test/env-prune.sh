#!/usr/bin/env bash
# env-prune.sh -- the lowering's constant envs copy only on a hit, and the
# singleton prune walks once (E362), suite phase 163.
#
# The front end of a native gate: it builds and judges nothing itself. Every
# verdict is a row of prog/gate-env-prune.chiral, built with the promoted
# binary through tools/test/judge.sh's `judge_build` and run as this file's
# last command, its inputs handed on stdin as lines. The rows and the mutants
# are listed in the judge's header and in
# docs/elements/specs/E362-lowerings-constant-envs-copy-only-SPEC.md §4. What is
# here:
#
#   - the generators prog/e362-env-prune.prog and prog/e362-env-listing.prog,
#     resolved through `judge_blob` over lib/ itself; the judge compiles each
#     with the compiler under test, the candidate when CHIRALITY_COMPILE names
#     one, else the promoted binary, and reads their lines;
#   - the blob of prog/compiler.prog resolved over lib/, the input K3b loads,
#     the same for every run;
#   - the six mutants M1 to M5 of SPEC §4 (M4 is two), each one edit to one
#     lib/ file, and the same two generators over that edited lib/.
#
# Each edit is refused unless its needle occurs exactly once and the file
# changed (tools/test/n-ary-return.sh's `edit`). A refused edit hands in the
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
GP="$REPO/prog/e362-env-prune.prog"
GL="$REPO/prog/e362-env-listing.prog"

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

# gens LIB NAME -> NAME.p and NAME.l: the two generators over LIB
gens() {
  JB_LIB="$1" judge_blob "$GP" e362-env-prune-main >"$2.p" 2>/dev/null || { : >"$2.p"; say "the prune generator over $1 did not resolve"; }
  JB_LIB="$1" judge_blob "$GL" e362-env-listing-main >"$2.l" 2>/dev/null || { : >"$2.l"; say "the listing generator over $1 did not resolve"; }
}

LINES="$S/lines"
mkdir -p "$S/run"
{ echo "cc $CC"; echo "tmp $S/run"; } >"$LINES"
( cd "$REPO" && chirality_blob_file "$REPO/lib:$REPO/prog" prog/compiler.prog ) >"$S/compiler.blob" 2>/dev/null \
  || { : >"$S/compiler.blob"; say "prog/compiler.prog did not resolve"; }
echo "cblob $S/compiler.blob" >>"$LINES"
L="$S/lib-base"; rm -rf "$L"; cp -a "$REPO/lib" "$L"
[ ! -L "$L" ] || { say "the scratch lib/ is a symlink"; exit 2; }
gens "$L" "$S/gen"
rm -rf "$L"
echo "gen $S/gen.p $S/gen.l" >>"$LINES"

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
    cp "$REPO/lib/$f" "$S/$name.src"; : >"$S/$name.p"; : >"$S/$name.l"
  fi
  echo "mut $name $REPO/lib/$f $S/$name.src $S/$name.p $S/$name.l" >>"$MUTS"
  rm -rf "$L"
}

OPT=lowering/upper/optimize.chiral
EMC=lowering/mach/emit-core.chiral
SPS=lowering/upper/specialize-singleton.chiral
m M1 "$OPT" '((some v0) (cenv-pop-go cenv r))' '((some v0) cenv)'
m M2 "$EMC" '((some v0) (cenv-del-go c r))' '((some v0) c)'
m M3 "$SPS" '((t-case sc arms df) (case df (none (sp-refd-a w arms (sp-refd w sc acc))) ((some dd) (sp-refd w dd (sp-refd-a w arms (sp-refd w sc acc))))))' \
  '((t-case sc arms df) (sp-refd w sc acc))'
m M4a "$OPT" '(none cenv)' '(none (cenv-pop-go cenv r))'
m M4b "$EMC" '(none c)' '(none (cenv-del-go c r))'
m M5 "$SPS" '(m-lookup Str Unit str-cmp nm k)' '(m-lookup Str Unit str-cmp "" (m-empty Str Unit))'

# the judge, last
judge_build "$REPO/prog/gate-env-prune.chiral" gate-env-prune-main "$S/judge" \
  || { echo "  FAIL  the judge did not build"; echo "  env-prune: 0 passed, 1 failed"; exit 1; }
{ cat "$LINES" "$MUTS"; } | ( ulimit -s unlimited; "$S/judge" )
