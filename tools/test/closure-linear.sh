#!/usr/bin/env bash
# closure-linear.sh -- a closure over a linear value is linear (E260), suite
# phase 64.
#
# The front end of a native gate: it builds and judges nothing itself. Every
# verdict is a row of prog/gate-closure-linear.chiral, built with the promoted
# binary through tools/test/judge.sh's `judge_build` and run as this file's
# last command, its inputs handed on stdin as lines. The rows and the mutants
# are listed in the judge's header and in
# docs/elements/specs/E260-closure-linear-SPEC.md §4. What is here:
#
#   - the samples tools/test/samples/e260/*.prog, the moved Phase 12 fixture
#     tools/test/samples/e260_reject_partial_app_bound_omega.prog (R3) and
#     tools/test/samples/e258/k4_linear.prog (A3), each resolved under lib:prog;
#     the refused rows hold no compile-main, so one is appended and their judged
#     defs stay off its reach (SPEC §2, unreached defs);
#   - pp.prog (row PP), resolved over lib/;
#   - M0 to M10: M0 a compiler built from prog/compiler.prog over an unedited
#     scratch lib/, M1-M5 and M7-M10 the same over a scratch lib/ with one edit,
#     M6 the base compiler with pp.prog resolved over a scratch lib/ whose
#     printer ignores the mark. The samples' blobs are resolved once over lib/;
#     a compiler mutant edits only the compiler, so one set serves them all.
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
FX="$HERE/samples/e260"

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
# row SRC APPEND: resolve SRC; APPEND=1 adds the compile-main a refused row lacks
row() {
  local id="$1" src="$2" app="$3"
  blob "$REPO/lib" "$src" "$S/$id.blob" 2>/dev/null || { : >"$S/$id.blob"; say "sample $id did not resolve"; }
  [ "$app" = 1 ] && printf '(def compile-main (=> I64 I64) (lam (n) 0))\n' >>"$S/$id.blob"
  echo "fx $id $S/$id.blob" >>"$LINES"
}
row R1 "$FX/r1_prb101.prog" 1
row R2 "$FX/r2_mk2.prog" 1
row R3 "$HERE/samples/e260_reject_partial_app_bound_omega.prog" 0
row R4 "$FX/r4_param.prog" 1
row R5 "$FX/r5_conv_mark.prog" 1
row R6 "$FX/r6_partial.prog" 1
row A1 "$FX/a1_marked_param.prog" 0
row A2 "$FX/a2_spine.prog" 0
row A3 "$HERE/samples/e258/k4_linear.prog" 0
row A4 "$FX/a4_written_mark.prog" 0
row A5 "$FX/a5_three_binder.prog" 0
blob "$REPO/lib" "$FX/pp.prog" "$S/pp.blob" 2>/dev/null || { : >"$S/pp.blob"; say "pp.prog did not resolve"; }
echo "pp $S/pp.blob" >>"$LINES"

# mutant LABEL FILE NEEDLE REPLACEMENT -> a `mut` line: a compiler built from
# prog/compiler.prog over a scratch lib/ with the edit to FILE (none for M0), the
# base FILE, a copy of the edited one, and pp.prog resolved over the scratch
# lib/. A refused edit hands in the base as its own mutant source, which the
# judge reads red.
MUTS=""
mutant() {
  local name="$1" mod="$2" L="$S/lib-$1" ok=1
  rm -rf "$L"; cp -a "$REPO/lib" "$L"
  [ -L "$L" ] && { say "$name: the scratch lib/ is a symlink"; return 1; }
  rm -f "$S/$name"
  if [ "$name" != M0 ]; then edit "$L/$mod" "$3" "$4" || ok=0; fi
  if [ "$ok" = 1 ]; then
    cp "$L/$mod" "$S/$name.src"
    ( cd "$REPO" && chirality_blob_file "$L:$REPO/prog" prog/compiler.prog ) >"$S/$name.cblob" \
      && ( ulimit -s unlimited; "$CC" <"$S/$name.cblob" >"$S/$name" ) && [ -s "$S/$name" ] && chmod +x "$S/$name" \
      || { rm -f "$S/$name"; say "$name did not build"; }
  else
    cp "$REPO/lib/$mod" "$S/$name.src"
  fi
  blob "$L" "$FX/pp.prog" "$S/$name.pp.blob" 2>/dev/null || : >"$S/$name.pp.blob"
  MUTS="${MUTS}mut $name $S/$name $REPO/lib/$mod $S/$name.src $S/$name.pp.blob
"
  rm -rf "$L" "$S/$name.cblob"
}

# M6, a library mutant: the base compiler, pp.prog over the scratch lib/
mutant_lib() {
  local name="$1" mod="$2" L="$S/lib-$1"
  rm -rf "$L"; cp -a "$REPO/lib" "$L"
  if edit "$L/$mod" "$3" "$4"; then cp "$L/$mod" "$S/$name.src"; else cp "$REPO/lib/$mod" "$S/$name.src"; fi
  blob "$L" "$FX/pp.prog" "$S/$name.pp.blob" 2>/dev/null || : >"$S/$name.pp.blob"
  MUTS="${MUTS}mut $name $CC $REPO/lib/$mod $S/$name.src $S/$name.pp.blob
"
  rm -rf "$L"
}

K=typing/kernel.chiral
U=surface/surface.chiral
mutant M0 "$K"
mutant M1 "$K" '(lam (sig c u) (captures-linear-go sig c (qty-rev u nil))))' '(lam (sig c u) false))'
mutant M2 "$K" '((v-pi q sp d c m) (case m ((q1) true) (_ false)))' ''
mutant M3 "$U" '(lk-at lin ty)' '2'
mutant M4 "$K" '(and (qeq ma mb)' '(and true'
mutant M5 "$K" '(and (qeq m m2)' '(and true'
mutant_lib M6 surface/pretty.chiral '(pp-form (pp-head s m)' '(pp-form (pp-seat s)'
mutant M7 module/loader.chiral "(q1))                                  ; E260: the block's Region Pi" "(qw))                                  ; E260: the block's Region Pi"
mutant M8 module/loader.chiral "(q1))                                ; E260: the block's Unit Pi" "(qw))                                ; E260: the block's Unit Pi"
mutant M9 "$U" 'rest cod row hd (lk-next' 'rest cod row 2 (lk-next'
mutant M10 "$U" '(lk-next lk (lk-at lin ty))' '(lk-at lin ty)'

# the judge, last
judge_build "$REPO/prog/gate-closure-linear.chiral" gate-closure-linear-main "$S/judge" \
  || { echo "  FAIL  the judge did not build"; echo "  closure-linear: 0 passed, 1 failed"; exit 1; }
{ cat "$LINES"; printf 'mode full\n%s' "$MUTS"; } | ( ulimit -s unlimited; "$S/judge" )
