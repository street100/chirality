#!/usr/bin/env bash
# route.sh -- the route primitive: one value, at least one step, refusal none
# (E350), suite phase 147.
#
# The front end of a native gate: it builds and judges nothing itself. Every
# verdict is a row of prog/gate-route.chiral, built with the promoted binary
# through tools/test/judge.sh's `judge_build` and run as this file's last
# command, its inputs handed on stdin as lines. The rows and the mutants are
# listed in the judge's header and in
# docs/elements/specs/E350-route-routers-decision-one-value-SPEC.md §4. What is
# here:
#
#   - the five samples tools/test/samples/e350/*.chiral, resolved under
#     <lib>:prog into one set directory per lib/, the four that are not walk
#     with a compile-main appended, beside a copy of the prelude/route.chiral
#     that set was resolved over;
#   - the base set, over lib/;
#   - M1 to M7, each a set over a scratch lib/ whose prelude/route.chiral
#     carries the SPEC §4 edits. A refused edit hands in the base source, which
#     the judge reads red as unapplied.
#
# Each edit is refused unless its needle occurs exactly once and the file
# changed (tools/test/shamir.sh's `edit`). No `timeout` and no stderr file:
# every deadline is the judge's, through gj-run (records/author-calls.md:546, :547).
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
JUDGE="$REPO/prog/gate-route.chiral"
FX="$HERE/samples/e350"
MOD=prelude/route.chiral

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

# set LIB DIR SRC -> the five samples resolved over LIB into DIR, SRC copied
# beside them as route.chiral
set_of() {
  local lib="$1" dir="$2" src="$3" id f
  mkdir -p "$dir"
  for p in walk:walk r4:r4_empty r5d:r5_drop r5w:r5_whole r6:r6_total; do
    id="${p%%:*}"; f="${p#*:}"
    ( cd "$REPO" && chirality_blob_file "$lib:$REPO/prog" "$FX/$f.chiral" ) >"$dir/$id.blob" 2>/dev/null \
      || { : >"$dir/$id.blob"; say "$(basename "$dir"): sample $f did not resolve"; }
    [ "$id" = walk ] || printf '(def compile-main (=> I64 I64) (lam (n) 0))\n' >>"$dir/$id.blob"
  done
  cp "$src" "$dir/route.chiral"
}

LINES="$S/lines"
mkdir -p "$S/elf"
{ echo "cc $CC"; echo "scratch $S/elf"; echo "set base $S/base"; } >"$LINES"
set_of "$REPO/lib" "$S/base" "$REPO/lib/$MOD"

# mutant LABEL NEEDLE REPL [NEEDLE REPL ...] -> a `mut` line: a set over a
# scratch lib/ with each edit applied to prelude/route.chiral in turn
MUTS=""
mutant() {
  local name="$1" L="$S/lib-$1" ok=1
  shift
  rm -rf "$L"; cp -a "$REPO/lib" "$L"
  [ -L "$L" ] && { say "$name: the scratch lib/ is a symlink"; return 1; }
  while [ "$#" -ge 2 ]; do
    edit "$L/$MOD" "$1" "$2" || { ok=0; break; }
    shift 2
  done
  if [ "$ok" = 1 ]; then
    set_of "$L" "$S/$name" "$L/$MOD"
  else
    set_of "$REPO/lib" "$S/$name" "$REPO/lib/$MOD"
  fi
  MUTS="${MUTS}mut $name $S/$name
"
  rm -rf "$L"
}

mutant M1 '(rn-step a (route-of b more))' '(rn-step a (route-of a more))'
mutant M2 '((cons b more) (rn-step a (route-of b more)))' '((cons b more) (rn-last a))'
mutant M3 '((cons b more) (rn-step a (route-of b more)))' '((cons b more) (case more (nil (rn-step a (route-of b nil))) ((cons c tail) (rn-step a (route-of c (cons b tail))))))'
mutant M4 '  (route-of (first S) (rest (List S))))' '  (route-of (rest (List S))))' \
          '  (rn-last (step S))' '  (rn-end) (rn-last (step S))' \
          '((route-of a rs)' '((route-of rs)' \
          '(nil (rn-last a))' '(nil (rn-end))' \
          '((cons b more) (rn-step a (route-of b more)))' '((cons a more) (case more (nil (rn-last a)) ((cons b tail) (rn-step a (route-of more)))))'
mutant M5 '(rn-step a (route-of b more))' '(route-next S (route-of b more))'
mutant M6 '(import "prelude/prelude")' $'(import "prelude/prelude")\n(import "prelude/list")'
mutant M7 '(module prelude/route (cat A) (alt upper))' $'(module prelude/route (cat A) (alt upper))\n(extern rtf-cross (=> I64 I64))'

# the judge, last
judge_build "$JUDGE" gate-route-main "$S/judge" \
  || { echo "  FAIL  the judge did not build"; echo "  route: 0 passed, 1 failed"; exit 1; }
{ cat "$LINES"; printf 'mode full\n%s' "$MUTS"; } | ( ulimit -s unlimited; "$S/judge" )
