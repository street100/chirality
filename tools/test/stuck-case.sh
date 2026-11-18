#!/usr/bin/env bash
# stuck-case.sh -- a stuck case is its own neutral, and an unresolved variable
# equals nothing (E278), suite phase 75.
#
# The front end of a native gate: it builds and judges nothing itself. Every
# verdict is a row of prog/gate-stuck-case.chiral, built with the promoted
# binary through tools/test/judge.sh's `judge_build` and run as this file's
# last command, its inputs handed on stdin as lines. The rows, the witness's
# bits and the mutants are listed in the judge's header. What is here:
#
#   - the twelve row sources tools/test/samples/e278/{r,a}*.chiral, resolved
#     under lib:prog and NOT appended: each defines its own compile-main.
#     They import prelude/prelude (r4 also memory/buf), which no mutant
#     edits, so one set of blobs serves the base and every mutant;
#   - the witness tools/test/samples/e278/w.chiral, which imports
#     typing/kernel and calls the kernel and the printer directly. Every
#     mutant edits a file it reaches, so it is blobbed over each variant's
#     lib/ (the base's is lib/) and built by $CC into that variant's `wit`
#     ELF, ten in all;
#   - the four compiler mutants MC1-MC4 (SPEC §4), each a compiler built from
#     prog/compiler.prog over a scratch lib/ with one edit to typing/kernel,
#     its witness built before the scratch lib/ is removed;
#   - the five witness-only mutants MD1-MD3, MQ1 and MP1, each one edit to
#     typing/kernel (MP1 to surface/pretty) that no R or A row's verdict
#     reads, so only its witness is built.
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
FX="$HERE/samples/e278"
KER="typing/kernel.chiral"
PRE="surface/pretty.chiral"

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

# witness LABEL LIB -> a `wit` line: w.chiral over LIB, built by $CC. An
# unbuilt witness hands in an empty path, which the judge reads red.
witness() {
  local out="$S/wit-$1"
  rm -f "$out"
  if blob "$2" "$FX/w.chiral" "$S/wit-$1.blob" 2>/dev/null \
     && ( ulimit -s unlimited; "$CC" <"$S/wit-$1.blob" >"$out" ) 2>/dev/null && [ -s "$out" ]; then
    chmod +x "$out"; echo "wit $1 $out"
  else
    rm -f "$out"; say "the $1 witness did not build"; echo "wit $1 "
  fi
  rm -f "$S/wit-$1.blob"
}

LINES="$S/lines"
mkdir -p "$S/elf"
{ echo "cc $CC"; echo "tmp $S/elf"; } >"$LINES"
for r in R1 R2 R3 R4 R5 R6 R7 R8 A1 A2 A3 A4; do
  f="$FX/$(echo "$r" | tr 'AR' 'ar').chiral"
  blob "$REPO/lib" "$f" "$S/$r.blob" 2>/dev/null || { : >"$S/$r.blob"; say "source $r did not resolve"; }
  echo "fx $r $S/$r.blob" >>"$LINES"
done
witness cc "$REPO/lib" >>"$LINES"

# mutant KIND LABEL MOD NEEDLE REPLACEMENT -> a `wit` line and, for KIND
# `mut`, a `mut` line: a compiler built from prog/compiler.prog over a scratch
# lib/ with the edit to MOD, the base source and a copy of the edited source;
# for KIND `wmut`, a `wmut` line with the two sources alone. A refused edit
# hands in the base as its own mutant source, which the judge reads red.
MUTS=""
WMUTS=""
mutant() {
  local kind="$1" name="$2" mod="$3" L="$S/lib-$2"
  rm -rf "$L"; cp -a "$REPO/lib" "$L"
  [ -L "$L" ] && { say "$name: the scratch lib/ is a symlink"; return 1; }
  rm -f "$S/$name"
  if edit "$L/$mod" "$4" "$5"; then
    cp "$L/$mod" "$S/$name.src"
    if [ "$kind" = mut ]; then
      ( cd "$REPO" && chirality_blob_file "$L:$REPO/prog" prog/compiler.prog ) >"$S/$name.cblob" \
        && ( ulimit -s unlimited; "$CC" <"$S/$name.cblob" >"$S/$name" ) && [ -s "$S/$name" ] && chmod +x "$S/$name" \
        || { rm -f "$S/$name"; say "$name did not build"; }
    fi
  else
    cp "$REPO/lib/$mod" "$S/$name.src"
  fi
  witness "$name" "$L" >>"$LINES"
  if [ "$kind" = mut ]; then
    MUTS="${MUTS}mut $name $S/$name $REPO/lib/$mod $S/$name.src
"
  else
    WMUTS="${WMUTS}wmut $name $REPO/lib/$mod $S/$name.src
"
  fi
  rm -rf "$L" "$S/$name.cblob"
}

mutant mut MC1 "$KER" '(_ (v-ne (n-kcase sv env arms dflt) nil))' '(_ (fresh 0))'
mutant mut MC2 "$KER" '(true (case (conv-arms lvl e ar e2 ar2)' '(true (case true'
mutant mut MC3 "$KER" '(case (conv lvl s s2)' '(case true'
mutant mut MC4 "$KER" '(eval-term (push-args e2 (fresh-from lvl nv)) b2))' \
  '(eval-term (push-args e (fresh-from lvl nv)) b2))'
mutant wmut MD1 "$KER" '((nil) unresolved)' '((nil) (fresh 0))'
mutant wmut MD2 "$KER" '((n-unresolved) false))))' \
  '((n-unresolved) (case h2 ((n-unresolved) true) (_ false))))))'
mutant wmut MD3 "$KER" '(_ none)))  ; E279: a bare head, no binder' \
  '(_ (fold-atoms env c rest))))  ; E279: a bare head, no binder'
mutant wmut MQ1 "$KER" '(karm cn nv (quote-val (+ lvl nv)' '(karm cn nv (quote-val lvl'
mutant wmut MP1 "$PRE" '(true "#unresolved")' '(true (str-cat "#" (i64->str i)))'

# the judge, last
judge_build "$REPO/prog/gate-stuck-case.chiral" gate-stuck-case-main "$S/judge" \
  || { echo "  FAIL  the judge did not build"; echo "  stuck-case: 0 passed, 1 failed"; exit 1; }
{ cat "$LINES"; printf 'mode full\n%s%s' "$MUTS" "$WMUTS"; } | ( ulimit -s unlimited; "$S/judge" )
