#!/usr/bin/env bash
# run-bounded.sh -- the bounded run: deadline, grace, stderr apart, four
# outcomes, one core (E241), suite phase 100.
#
# The front end of a native gate: it builds and judges nothing itself. Every
# verdict is a row of prog/gate-run-bounded.chiral, built with the promoted
# binary through tools/test/judge.sh's `judge_build` and run as this file's
# last command, its inputs handed on stdin as lines. The rows and the mutants
# are listed in the judge's header and in
# docs/elements/specs/E241-bounded-run-one-core-sys-SPEC.md §4. What is here:
#
#   - the three children tools/test/samples/e241/{loop,ignore,div}.chiral,
#     built once by $CC into the scratch directory;
#   - the host probe tools/test/samples/e241/probe.chiral, built by $CC alone;
#   - the fixtures r1 to r7.chiral of tools/test/samples/e241/, each copied
#     per compiler with its directory baked into `e241-dir` (the e208-baked
#     form: a child reads no argv), resolved under lib:prog:tools/test/samples
#     with the alias naming its entry as compile-main, and built by $CC and by
#     every mutant compiler: E257's fixture form, so every row is observed
#     inside a fixture the compiler under test builds;
#   - the seven compiler mutants M1-M5, M7, M8, each a compiler built from
#     prog/compiler.prog over a scratch lib/ with one edit to
#     lowering/tal/sys.chiral, which carries the mutated native library into
#     every fixture it builds; and M6, a scratch lib/ with one edit to
#     runtime/proc.chiral, outside the compiler's closure, which every fixture
#     is resolved over and $CC builds.
#
# Each mutant edit is anchored to its def's span (the `(def NAME` line to the
# first blank line after it) and refused unless its needle occurs exactly once
# there and exactly one line of the file changed. No `timeout` and no stderr
# file: every deadline is the judge's, through gj-run-argv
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

S="$(mktemp -d)"
trap 'rm -rf "$S"' EXIT
FX="$HERE/samples/e241"
SYS="lowering/tal/sys.chiral"
PROC="runtime/proc.chiral"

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

# defedit FILE DEF NEEDLE REPLACEMENT -> 0 when the needle occurs once inside
# DEF's span and exactly one line of FILE changed
defedit() {
  local f="$1" d="$2" n="$3" r="$4" s e k
  k="$(grep -cE "^\(def ${d}( |\$)" "$f")"
  [ "$k" = 1 ] || { say "refused: (def $d matched $k time(s) in $f"; return 1; }
  s="$(grep -nE "^\(def ${d}( |\$)" "$f" | cut -d: -f1)"
  e="$(awk -v s="$s" 'NR > s && /^[[:space:]]*$/ { print NR - 1; exit }' "$f")"
  [ -n "$e" ] || e="$(wc -l <"$f")"
  k="$(sed -n "${s},${e}p" "$f" | grep -oF -- "$n" | wc -l)"
  [ "$k" = 1 ] || { say "refused: the needle occurs $k time(s) in $d (lines $s-$e): $n"; return 1; }
  cp "$f" "$f.orig"
  S0="$s" E0="$e" NEEDLE="$n" REPL="$r" awk 'NR >= ENVIRON["S0"] + 0 && NR <= ENVIRON["E0"] + 0 { i = index($0, ENVIRON["NEEDLE"]); if (i) $0 = substr($0, 1, i-1) ENVIRON["REPL"] substr($0, i + length(ENVIRON["NEEDLE"])) } { print }' "$f.orig" >"$f"
  k="$(diff "$f.orig" "$f" | grep -c '^>')"
  [ "$k" = 1 ] || { say "refused: the edit changed $k line(s) of $f"; cp "$f.orig" "$f"; rm -f "$f.orig"; return 1; }
  rm -f "$f.orig"
}

# blob LIB SRC OUT ENTRY -> SRC resolved over LIB, prog and the samples root,
# then the alias naming ENTRY as compile-main (judge.sh's `judge_blob` form)
blob() {
  ( cd "$REPO" && chirality_blob_file "$1:$REPO/prog:$HERE/samples" "$2" ) >"$3" || return 1
  printf '(def compile-main (=> I64 I64) (lam (chirality-entry-arg) (%s chirality-entry-arg)))\n' "$4" >>"$3"
}

# build CC BLOB OUT -> the ELF, written only when non-empty
build() {
  rm -f "$3"
  ( ulimit -s unlimited; "$1" <"$2" >"$3" ) 2>/dev/null && [ -s "$3" ] && chmod +x "$3" || { rm -f "$3"; return 1; }
}

LINES="$S/lines"
echo "cc $CC" >"$LINES"

for k in loop ignore div; do
  { blob "$REPO/lib" "$FX/$k.chiral" "$S/$k.blob" "e241-$k-main" && build "$CC" "$S/$k.blob" "$S/$k"; } \
    || say "the $k child did not build"
done
{ blob "$REPO/lib" "$FX/probe.chiral" "$S/probe.blob" e241-probe-main && build "$CC" "$S/probe.blob" "$S/probe"; } \
  || say "the host probe did not build"
echo "probe $S/probe" >>"$LINES"

# fixtures SET LIB COMPILER -> the `fx` lines of SET: r1 to r7 baked with
# $S/SET/, resolved over LIB and built by COMPILER
fixtures() {
  local set="$1" lib="$2" cc="$3" r R
  mkdir -p "$S/$set"
  for r in r1 r2 r3 r4 r5 r6 r7; do
    R="R${r#r}"
    cp "$FX/$r.chiral" "$S/$set/$r.chiral"
    if edit "$S/$set/$r.chiral" '(def e241-dir Str "")' "(def e241-dir Str \"$S/$set/\")"; then
      { blob "$lib" "$S/$set/$r.chiral" "$S/$set/$r.blob" "e241-$r-main" && build "$cc" "$S/$set/$r.blob" "$S/$set/$r.elf"; } \
        || say "$set: fixture $R did not build"
    else
      say "$set: fixture $R not baked"
    fi
    echo "fx $set $R $S/$set/$r.elf" >>"$LINES"
    rm -f "$S/$set/$r.blob"
  done
}

fixtures base "$REPO/lib" "$CC"

# mutant LABEL FILE DEF NEEDLE REPLACEMENT -> a `mut` line. FILE is lib-relative.
# sys.chiral: a compiler built from prog/compiler.prog over the scratch lib/,
# which builds every fixture over lib/. runtime/proc.chiral: every fixture
# resolved over the scratch lib/ and built by $CC. A refused edit hands in the
# base as its own mutant source, which the judge reads red.
MUTS=""
mutant() {
  local name="$1" mod="$2" L="$S/lib-$1" cc
  rm -rf "$L"; cp -a "$REPO/lib" "$L"
  [ -L "$L" ] && { say "$name: the scratch lib/ is a symlink"; return 1; }
  cc="$S/$name.cc"; rm -f "$cc"
  if defedit "$L/$mod" "$3" "$4" "$5"; then
    cp "$L/$mod" "$S/$name.src"
    if [ "$mod" = "$SYS" ]; then
      ( cd "$REPO" && chirality_blob_file "$L:$REPO/prog" prog/compiler.prog ) >"$S/$name.cblob" \
        && build "$CC" "$S/$name.cblob" "$cc" || say "$name did not build"
      rm -f "$S/$name.cblob"
      [ -s "$cc" ] && fixtures "$name" "$REPO/lib" "$cc"
    else
      cc="$CC"
      fixtures "$name" "$L" "$CC"
    fi
  else
    cp "$REPO/lib/$mod" "$S/$name.src"
  fi
  MUTS="${MUTS}mut $name $cc $REPO/lib/$mod $S/$name.src
"
  rm -rf "$L"
}

mutant M1 "$SYS" nb-rb-tmo-t \
  '(t-seq (ti-call 17 "nb-rb-fire" (cons 0 (cons 11 nil)))' \
  '(t-seq (ti-call 17 "nb-cell-put-i64" (cons 0 (cons 6 (cons 12 nil))))'
mutant M2 "$SYS" nb-cmd-child-t '(t-seq (ti-const 25 24)' '(t-seq (ti-const 25 8)'
mutant M3 "$SYS" nb-rb-killall-t '(t-seq (ti-const 6 49)' '(t-seq (ti-const 6 48)'
mutant M4 "$SYS" nb-rb-cg-t \
  '(t-seq (ti-cona 90 1 (cons 79 (cons 88 (cons 80 (cons 81 (cons 82 (cons 89 nil)))))))' \
  '(t-seq (ti-cona 90 0 (cons 80 (cons 81 (cons 82 nil))))'
mutant M5 "$SYS" nb-rb-fire-t '(t-seq (ti-prim 12 (op-lti) 11 10)' '(t-seq (ti-prim 12 (op-lti) 11 11)'
mutant M6 "$PROC" 'grace->ms' '((gr-none) 0)' '((gr-none) 10000)'
mutant M7 "$SYS" nb-wait-end-t '(t-seq (ti-prim 10 (op-eqi) 2 9)' '(t-seq (ti-prim 10 (op-eqi) 9 9)'
mutant M8 "$SYS" nb-rb-parent-t \
  '(t-seq (ti-call 92 "nb-cg-remove" (cons 54 (cons 108 (cons 109 (cons 111 nil)))))' \
  '(t-seq (ti-const 92 0)'

# the judge, last
judge_build "$REPO/prog/gate-run-bounded.chiral" gate-run-bounded-main "$S/judge" \
  || { echo "  FAIL  the judge did not build"; echo "  run-bounded: 0 passed, 1 failed"; exit 1; }
{ cat "$LINES"; printf 'mode full\n%s' "$MUTS"; } | ( ulimit -s unlimited; "$S/judge" )
