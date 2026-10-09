#!/usr/bin/env bash
# user-refusal.sh -- the user-naming refusal (E219), suite phase 44.
#
# The front end of a native gate: it builds and judges nothing itself. Every
# verdict is a row of prog/gate-user-refusal.chiral, built with the promoted
# binary through tools/test/judge.sh's `judge_build` and run as this file's
# last command, its inputs handed on stdin as lines. The rows and the mutants
# are listed in the judge's header. What is here:
#
#   - the live run set (docs/elements/specs/E219-user-naming-refusal-no-crypto-SPEC.md
#     §2): every root under prog/*.prog, prog/samples/*.prog,
#     tools/test/samples/*.prog and tools/test/samples/*.chiral, and each
#     lib/crypto/ module as a root, resolved under lib:prog into scratch blobs;
#   - the twelve fixture roots tools/test/samples/e219-roots/r-*.chiral,
#     resolved under tools/test/samples/e219:lib:prog, and each built with $CC
#     with a `compile-main` appended, so a fixture that does not load is seen;
#   - the ten judge mutants MU1-MU10 of SPEC §4, each the judge built over a
#     scratch lib/ with one defect in evidence/blob-owner or
#     evidence/user-refusal, its inputs baked as the path of the line file
#     (a gj-run child inherits stdin already read to EOF, and gj-run takes no
#     stdin file: lib/runtime/proc.chiral's proc-spawn takes an argv only).
#
# Each edit is refused unless its needle occurs exactly once and the file
# changed (tools/test/shamir-refresh.sh's `edit`). No `timeout` and no stderr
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
JUDGE="$REPO/prog/gate-user-refusal.chiral"
ENTRY=gate-user-refusal-main
FX="$HERE/samples/e219"
FR="$HERE/samples/e219-roots"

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

# the live run set, resolved in this shell so the resolver's module cache holds
LINES="$S/lines"; : >"$LINES"
cd "$REPO" || exit 2
i=0
for f in prog/*.prog prog/samples/*.prog tools/test/samples/*.prog tools/test/samples/*.chiral lib/crypto/*.chiral; do
  [ -f "$f" ] || continue
  i=$((i+1))
  chirality_blob_file "$REPO/lib:$REPO/prog" "$f" >"$S/live-$i.blob" 2>/dev/null || : >"$S/live-$i.blob"
  echo "live $f $S/live-$i.blob" >>"$LINES"
done

# the fixture roots, in the judge's row order
for row in G1:sig G2:field G3:body G4:noimp G5:hoist G6:decl G7:port W1:principal W2:holder A1:ok A2:sec A3:bind; do
  r="${row%%:*}"; n="${row#*:}"
  chirality_blob_file "$FX:$REPO/lib:$REPO/prog" "$FR/r-$n.chiral" >"$S/fx-$r.blob" 2>/dev/null || : >"$S/fx-$r.blob"
  { cat "$S/fx-$r.blob"; printf '(def compile-main (=> I64 I64) (lam (n) 0))\n'; } >"$S/fx-$r.cblob"
  rm -f "$S/fx-$r.elf"
  ( ulimit -s unlimited; "$CC" <"$S/fx-$r.cblob" >"$S/fx-$r.elf" ) 2>/dev/null || { rm -f "$S/fx-$r.elf"; say "fixture $r did not load"; }
  echo "fixture $r $S/fx-$r.blob $S/fx-$r.elf" >>"$LINES"
done

# mutant LABEL FILE NEEDLE REPLACEMENT [NEEDLE2 REPLACEMENT2] -> a `mut` line:
# the judge over a scratch lib/ with the edit(s) to evidence/FILE, its inputs
# baked, and the base and edited sources. A refused edit hands in the base as
# its own mutant source, which the judge reads red.
MUTS=""
mutant() {
  local name="$1" mod="evidence/$2" L="$S/lib-$1" ok=1
  rm -rf "$L"; cp -a "$REPO/lib" "$L"
  [ -L "$L" ] && { say "$name: the scratch lib/ is a symlink"; return 1; }
  edit "$L/$mod" "$3" "$4" || ok=0
  [ "$ok" = 1 ] && [ $# -ge 6 ] && { edit "$L/$mod" "$5" "$6" || ok=0; }
  if [ "$ok" = 1 ]; then
    cp "$L/$mod" "$S/$name.src"
    cp "$JUDGE" "$S/$name.chiral"
    edit "$S/$name.chiral" '(def gur-baked Str "")' "(def gur-baked Str \"$LINES\")" \
      && { JB_LIB="$L" judge_build "$S/$name.chiral" "$ENTRY" "$S/$name" || say "$name did not build"; }
  else
    cp "$REPO/lib/$mod" "$S/$name.src"
  fi
  MUTS="${MUTS}mut $name $S/$name $REPO/lib/$mod $S/$name.src
"
  rm -rf "$L"
}

mutant MU1 blob-owner.chiral \
  '(true (append Str (bo-w (bo-nth 2 is) bo-none) (bo-w (bo-nth 3 is) bo-none)))' '(true (bo-w (bo-nth 3 is) bo-none))' \
  '((str-eq h "data") (bo-data-refs f))' '((str-eq h "data") bo-none)'
mutant MU2 user-refusal.chiral '(str-eq k "capability/secret")' 'true'
mutant MU3 user-refusal.chiral \
  '(and (not (ur-allowed o)) (not (bo-mem s seen)))' '(and (not (ur-allowed o)) (and (bo-mem o (bo-imports e)) (not (bo-mem s seen))))'
mutant MU4 user-refusal.chiral '(ur-words-of k (bo-forms e))' '(the (List UrRefusal) nil)'
mutant MU5 user-refusal.chiral '(lam (k) (or (str-starts-with "crypto/" k) (bo-mem k ur-ports))))' '(lam (k) (str-starts-with "crypto/" k)))'
mutant MU6 user-refusal.chiral '(lam (g w) (str-eq g w)))' '(lam (g w) (str-contains g w)))'
mutant MU7 blob-owner.chiral '(lam (h) (or (str-eq h "def")' '(lam (h) (or (or (str-eq h "declare") (str-eq h "def"))'
mutant MU8 user-refusal.chiral '(ur-foreign-syms e (bo-owners exts)' '(ur-foreign-syms e (bo-owners (bo-before k exts))'
mutant MU9 blob-owner.chiral '((s-sym n) (case (bo-mem n env) (true bo-none) (false (cons n bo-none))))' '((s-sym n) (cons n bo-none))'
mutant MU10 user-refusal.chiral \
  '(lam (c) (or (=i c 45) (=i c 95))))' '(lam (c) (=i c 45)))' \
  '((and (ur-upper? c) (and (<i 0 i) (ur-lower? (bget b (- i 1)))))' '((and false (and (<i 0 i) (ur-lower? (bget b (- i 1)))))'

# the judge, last
judge_build "$JUDGE" "$ENTRY" "$S/judge" \
  || { echo "  FAIL  the judge did not build"; echo "  user-refusal: 0 passed, 1 failed"; exit 1; }
{ cat "$LINES"; printf 'mode full\n%s' "$MUTS"; } | ( ulimit -s unlimited; "$S/judge" )
