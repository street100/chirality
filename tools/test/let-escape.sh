#!/usr/bin/env bash
# let-escape.sh -- a let's inferred type does not outlive its binder (E276),
# suite phase 73.
#
# The front end of a native gate: it builds and judges nothing itself. Every
# verdict is a row of prog/gate-let-escape.chiral, built with the promoted
# binary through tools/test/judge.sh's `judge_build` and run as this file's
# last command, its inputs handed on stdin as lines. The rows and the mutants
# are listed in the judge's header. What is here:
#
#   - the twenty-one row sources tools/test/samples/e276/{r,a,l}*.chiral,
#     resolved under lib:prog and NOT appended: each defines its own
#     compile-main, and a second one fails `duplicate label`. They import
#     prelude/prelude (r14 also memory/buf and memory/seal), which no mutant
#     edits, so one set of blobs serves the base and every mutant;
#   - the witness tools/test/samples/e276/w.chiral, which imports typing/diag
#     and typing/kernel and calls ensure-escapes directly. Every mutant edits
#     the kernel, so it is blobbed over each variant's lib/ (the base's is
#     lib/) and built by $CC into that variant's `wit` ELF;
#   - the five mutants MT1-MT5 (SPEC §4), each a compiler built from
#     prog/compiler.prog over a scratch lib/ with one edit to typing/kernel,
#     its witness built before the scratch lib/ is removed.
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
FX="$HERE/samples/e276"
MOD="typing/kernel.chiral"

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
for r in R1 R2 R3 R4 R5 R6 R7 R8 R9 R10 R11 R12 R13 R14 R15 A1 A2 A3 A4 A5 L1; do
  f="$FX/$(echo "$r" | tr 'ALR' 'alr').chiral"
  blob "$REPO/lib" "$f" "$S/$r.blob" 2>/dev/null || { : >"$S/$r.blob"; say "source $r did not resolve"; }
  echo "fx $r $S/$r.blob" >>"$LINES"
done
witness cc "$REPO/lib" >>"$LINES"

# mutant LABEL NEEDLE REPLACEMENT -> a `mut` line and a `wit` line: a compiler
# built from prog/compiler.prog over a scratch lib/ with the edit to
# typing/kernel, the base source, a copy of the edited source, and the witness
# over that lib/. A refused edit hands in the base as its own mutant source,
# which the judge reads red.
MUTS=""
mutant() {
  local name="$1" L="$S/lib-$1"
  rm -rf "$L"; cp -a "$REPO/lib" "$L"
  [ -L "$L" ] && { say "$name: the scratch lib/ is a symlink"; return 1; }
  rm -f "$S/$name"
  if edit "$L/$MOD" "$2" "$3"; then
    cp "$L/$MOD" "$S/$name.src"
    ( cd "$REPO" && chirality_blob_file "$L:$REPO/prog" prog/compiler.prog ) >"$S/$name.cblob" \
      && ( ulimit -s unlimited; "$CC" <"$S/$name.cblob" >"$S/$name" ) && [ -s "$S/$name" ] && chmod +x "$S/$name" \
      || { rm -f "$S/$name"; say "$name did not build"; }
  else
    cp "$REPO/lib/$MOD" "$S/$name.src"
  fi
  witness "$name" "$L" >>"$LINES"
  MUTS="${MUTS}mut $name $S/$name $REPO/lib/$MOD $S/$name.src
"
  rm -rf "$L" "$S/$name.cblob"
}

mutant MT1 '(case (ensure-escapes c (ctx-bind q vty c) bty (jg-let-escapes))' '(case (esc-ok bty)'
mutant MT2 '(case (ub-at nb 0 term)' \
  '(case (ub-at nb 0 (case term ((t-refine tb tats) (t-refine (t-primty "I64") tats)) (_ (t-primty "I64"))))'
mutant MT3 '(let (top (max-lvl (ctx-len inner) (val-top tyv)))' '(let (top (ctx-len inner))'
mutant MT4 'bty (jg-let-escapes))' 'bty (jg-esc-binders))'
mutant MT5 '(esc-err (r-judged (subj-none) (jg-esc-dangling)))' '(esc-err (r-judged (subj-none) why))'

# the judge, last
judge_build "$REPO/prog/gate-let-escape.chiral" gate-let-escape-main "$S/judge" \
  || { echo "  FAIL  the judge did not build"; echo "  let-escape: 0 passed, 1 failed"; exit 1; }
{ cat "$LINES"; printf 'mode full\n%s' "$MUTS"; } | ( ulimit -s unlimited; "$S/judge" )
