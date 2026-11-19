#!/usr/bin/env bash
# prune-closed.sh -- the singleton prune keeps every global its returned Sig
# names (E364), suite phase 165.
#
# The front end of a native gate: it builds and judges nothing itself. Every
# verdict is a row of prog/gate-prune-closed.chiral, built with the promoted
# binary through tools/test/judge.sh's `judge_build` and run as this file's
# last command, its inputs handed on stdin as lines. The rows and the mutants
# are listed in the judge's header and in
# docs/elements/specs/E364-singleton-prune-keeps-every-global-SPEC.md §4. What
# is here:
#
#   - the generator prog/e364-prune-closed.prog, resolved through `judge_blob`
#     over lib/ itself; the judge compiles it with the compiler under test, the
#     candidate when CHIRALITY_COMPILE names one, else the promoted binary, and
#     reads its lines;
#   - the LE73 probe, tools/test/samples/e364/le73-probe.chiral, the
#     generator's stdin on every run;
#   - the nine mutants MK1 to MK9 of SPEC §4, each one edit to
#     lib/lowering/upper/specialize-singleton.chiral, and the same generator
#     over that edited lib/.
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
GP="$REPO/prog/e364-prune-closed.prog"
PROBE="$HERE/samples/e364/le73-probe.chiral"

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

# gen LIB OUT -> OUT: the generator over LIB
gen() {
  JB_LIB="$1" judge_blob "$GP" e364-prune-closed-main >"$2" 2>/dev/null || { : >"$2"; say "the generator over $1 did not resolve"; }
}

LINES="$S/lines"
mkdir -p "$S/run"
{ echo "cc $CC"; echo "tmp $S/run"; echo "probe $PROBE"; } >"$LINES"
L="$S/lib-base"; rm -rf "$L"; cp -a "$REPO/lib" "$L"
[ ! -L "$L" ] || { say "the scratch lib/ is a symlink"; exit 2; }
gen "$L" "$S/gen.blob"
rm -rf "$L"
echo "gen $S/gen.blob" >>"$LINES"

# m LABEL FILE NEEDLE REPLACEMENT -> a `mut` line: the generator over a scratch
# lib/ with one edit to FILE, the base source, and the edited copy
MUTS="$S/muts"; : >"$MUTS"
m() {
  local name="$1" f="$2" L="$S/lib-$1"
  rm -rf "$L"; cp -a "$REPO/lib" "$L"
  [ ! -L "$L" ] || { say "$name: the scratch lib/ is a symlink"; exit 2; }
  if edit "$L/$f" "$3" "$4"; then
    cp "$L/$f" "$S/$name.src"
    gen "$L" "$S/$name.blob"
  else
    cp "$REPO/lib/$f" "$S/$name.src"; : >"$S/$name.blob"
  fi
  echo "mut $name $REPO/lib/$f $S/$name.src $S/$name.blob" >>"$MUTS"
  rm -rf "$L"
}

SPS=lowering/upper/specialize-singleton.chiral
m MK1 "$SPS" '(sp-refd w (seat-row s) acc)' 'acc'
m MK2 "$SPS" '(sp-refd-r w as (sp-refd w b acc))' '(sp-refd-r w as acc)'
m MK3 "$SPS" '(sp-refd-r w r (sp-refd w o acc))' '(sp-refd-r w r acc)'
m MK4 "$SPS" '(sp-refd-e w r (sp-refd-l w xs acc))' '(sp-refd-e w r acc)'
m MK5 "$SPS" '(sp-refd-l w vs (sp-refd-e w es acc))' '(sp-refd-e w es acc)'
m MK6 "$SPS" '(sp-refd w body (sp-refd w ty acc))' '(sp-refd w body acc)'
m MK7 "$SPS" '(sp-refd-ps w ps (m-empty Str Unit))' '(m-empty Str Unit)'
m MK8 "$SPS" '(sp-refd-tg w r (sp-refd-ps w rq acc))' '(sp-refd-tg w r acc)'
m MK9 "$SPS" '(sp-refd-sig p tg (prune-live all prune))' 'nil'

# the judge, last
judge_build "$REPO/prog/gate-prune-closed.chiral" gate-prune-closed-main "$S/judge" \
  || { echo "  FAIL  the judge did not build"; echo "  prune-closed: 0 passed, 1 failed"; exit 1; }
{ cat "$LINES" "$MUTS"; } | ( ulimit -s unlimited; "$S/judge" )
