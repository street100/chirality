#!/usr/bin/env bash
# closure-dispatch.sh -- closure dispatch, one sum (E256, E384, E395), suite phase 57.
#
# The front end of a native gate: it builds and judges nothing itself. Every
# verdict is a row of prog/gate-closure-dispatch.chiral, built with the promoted
# binary through tools/test/judge.sh's `judge_build` and run as this file's
# last command, its inputs handed on stdin as lines. The rows and the mutants
# are listed in the judge's header, in
# docs/elements/specs/E256-closure-dispatch-one-closure-sum-SPEC.md §4, in
# docs/elements/specs/E384-every-arrow-typed-head-applies-SPEC.md §4 and in
# docs/elements/specs/E395-dispatcher-arm-types-arguments-dispatcher-SPEC.md §4.
# What is here:
#
#   - the fixtures tools/test/samples/e256_*.prog, e384_*.prog and
#     e395_*.prog, and e364 from tools/test/samples/e364/le73-probe.chiral,
#     each resolved once under lib:prog. They import only modules under
#     prelude/, ports/stdio and prog/samples/e315/e256-callee-sh, and no
#     mutant edits any of them, so one blob set serves the promoted compiler,
#     the base revision's and every mutant;
#   - the probe prog/e256-closure-dispatch.prog, resolved over lib/ and over
#     each mutant's scratch lib/; the judge compiles it with the promoted
#     binary and runs it over the e256_stored_fields blob (row R20);
#   - E384's skip probe prog/e384-skips.prog, resolved the same way; the judge
#     compiles it with the promoted binary and runs it over a fixture's blob
#     (rows R30 and R31);
#   - the base revision's binary, `git show $E256_BASE_REV:bin/chirality-bin`,
#     E256_BASE_REV defaulting to 1a1734eb, the commit before E256 step 3;
#     E256_BASE_CC names a binary instead. An unreadable one hands in an empty
#     path, which the judge reads as R21 red, never skipped;
#   - the nineteen mutants M1 to M12 and M14 to M20, each a compiler built
#     from prog/compiler.prog over a scratch lib/ with one edit
#     (records/gate-audit.md GA-18, GA-19; M16 to M19 are E384's, its SPEC §3
#     step 3; M20 is E395's, its SPEC §3 step 2; M13 retired with R27 there).
#
# Each edit is refused unless its needle occurs exactly once and the file
# changed (tools/test/linear-record.sh's `edit`); M5's needle is a whole line,
# since its text also stands inside a longer line of collect's. A refused edit
# hands in the base source as the mutant's own, which the judge reads red. No
# `timeout` and no stderr file: every deadline is the judge's, through gj-run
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
FX="$HERE/samples"
PROBE="$REPO/prog/e256-closure-dispatch.prog"
SKP="$REPO/prog/e384-skips.prog"
LOW=lowering/upper/lower.chiral
CLOS=lowering/upper/closconv.chiral
DRV=lowering/upper/closconv-driver.chiral
BACK=lowering/compile-back.chiral
ALL=lowering/compile-all.chiral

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

# edit_line FILE LINE REPLACEMENT -> the same, the needle a whole line
edit_line() {
  local f="$1" n="$2" r="$3" k
  k="$(grep -cxF -- "$n" "$f")"
  [ "$k" = 1 ] || { say "refused: line matched $k time(s) in $f: $n"; return 1; }
  cp "$f" "$f.orig"
  NEEDLE="$n" REPL="$r" awk '{ if ($0 == ENVIRON["NEEDLE"]) $0 = ENVIRON["REPL"]; print }' "$f.orig" >"$f"
  if cmp -s "$f" "$f.orig"; then say "refused: the edit changed nothing in $f"; return 1; fi
  rm -f "$f.orig"
}

# blob LIB SRC OUT -> SRC resolved over LIB
blob() { ( cd "$REPO" && chirality_blob_file "$1:$REPO/prog" "$2" ) >"$3"; }

LINES="$S/lines"
mkdir -p "$S/elf"
echo "cc $CC" >"$LINES"
echo "tmp $S/elf" >>"$LINES"

BASE_CC="${E256_BASE_CC:-}"
BASE_REV="${E256_BASE_REV:-1a1734eb}"
if [ -z "$BASE_CC" ] && [ -n "$BASE_REV" ]; then
  BASE_CC="$S/base-cc"
  if ( cd "$REPO" && git show "$BASE_REV:bin/chirality-bin" ) >"$BASE_CC" 2>/dev/null && [ -s "$BASE_CC" ]; then
    chmod +x "$BASE_CC"
  else
    say "the base revision $BASE_REV's binary is unreadable"; BASE_CC=""
  fi
fi
echo "base $BASE_CC" >>"$LINES"

for f in e256_prb124 e256_list e256_field e256_curried e256_curried_list e256_curried_pap \
         e256_curried_cap e256_over_applied e256_under_applied e256_effect e256_order \
         e256_map_fns e256_memberless e256_foldl e256_unreached_arm e256_dispatch_args \
         e256_short_chain e256_above_max e256_erased_arg e256_stored_fields \
         e256_lam_names_refused e256_triple e256_callee_fails e256_through_disp e256_shared \
         e256_chain_blame e256_erased_unused \
         e384_list e384_map e384_ann_var e384_ann_global e384_ann_above \
         e395_apply_two e395_data_arg e395_own_site; do
  blob "$REPO/lib" "$FX/$f.prog" "$S/$f.blob" 2>/dev/null || { : >"$S/$f.blob"; say "fixture $f did not resolve"; }
  echo "fx $f $S/$f.blob" >>"$LINES"
done
blob "$REPO/lib" "$FX/e364/le73-probe.chiral" "$S/e364.blob" 2>/dev/null || { : >"$S/e364.blob"; say "fixture e364 did not resolve"; }
echo "fx e364 $S/e364.blob" >>"$LINES"
blob "$REPO/lib" "$PROBE" "$S/base.probe" 2>/dev/null || { : >"$S/base.probe"; say "the probe did not resolve"; }
echo "probe base $S/base.probe" >>"$LINES"
blob "$REPO/lib" "$SKP" "$S/base.skp" 2>/dev/null || { : >"$S/base.skp"; say "the skip probe did not resolve"; }
echo "skp base $S/base.skp" >>"$LINES"

# mutant LABEL MOD STATUS -> `mut`, `probe` and `skp` lines; the caller has edited
# $S/lib-LABEL/MOD, STATUS 0, or had the edit refused
mutant() {
  local name="$1" mod="$2" ok="$3" L="$S/lib-$1"
  rm -f "$S/$name"
  if [ "$ok" = 0 ]; then
    cp "$L/$mod" "$S/$name.src"
    ( cd "$REPO" && chirality_blob_file "$L:$REPO/prog" prog/compiler.prog ) >"$S/$name.cblob" \
      && ( ulimit -s unlimited; "$CC" <"$S/$name.cblob" >"$S/$name" ) && [ -s "$S/$name" ] && chmod +x "$S/$name" \
      || { rm -f "$S/$name"; say "$name did not build"; }
  else
    cp "$REPO/lib/$mod" "$S/$name.src"
  fi
  blob "$L" "$PROBE" "$S/$name.probe" 2>/dev/null || { : >"$S/$name.probe"; say "the probe did not resolve over $name's lib/"; }
  echo "probe $name $S/$name.probe" >>"$LINES"
  blob "$L" "$SKP" "$S/$name.skp" 2>/dev/null || { : >"$S/$name.skp"; say "the skip probe did not resolve over $name's lib/"; }
  echo "skp $name $S/$name.skp" >>"$LINES"
  echo "mut $name $S/$name $REPO/lib/$mod $S/$name.src" >>"$MUTS"
  rm -rf "$L" "$S/$name.cblob"
}
# scratch LABEL -> a fresh copy of lib/ at $S/lib-LABEL, never a symlink
scratch() {
  rm -rf "$S/lib-$1"; cp -a "$REPO/lib" "$S/lib-$1"
  [ ! -L "$S/lib-$1" ] || { say "$1: the scratch lib/ is a symlink"; exit 2; }
}
MUTS="$S/muts"; : >"$MUTS"
# m LABEL MOD NEEDLE REPLACEMENT
m() { scratch "$1"; edit "$S/lib-$1/$2" "$3" "$4"; mutant "$1" "$2" "$?"; }

m M1 "$CLOS" '(false (- (- (+ c (+ tk n)) 1) (- q t)))))' '(false (+ (+ c tk) (- q t)))))'
m M2 "$CLOS" '(capp (u-stvars 0 tk) (u-avars' '(capp (u-avars ds 0 t tk (+ c (+ tk n))) (u-avars'
m M3 "$CLOS" '(c-app (c-app (c-global (u-apply-name 1)) x) (c-var (- (- n 1) q)))' '(c-app (c-app (c-global (u-apply-name 1)) x) (c-var q))'
m M4 "$CLOS" '(def u-onebyone (lam (q n x) (case (<i q n) (false x)' '(def u-onebyone (lam (q n x) (case (<i q 1) (false x)'
scratch M5
edit_line "$S/lib-M5/$CLOS" '                        (true (case (<=i (cc-llen(app-args t nil)) (cc-llen(peel-pi-doms hty)))' \
                            '                        (true (case (=i (cc-llen(app-args t nil)) (cc-llen(peel-pi-doms hty)))'
mutant M5 "$CLOS" "$?"
m M6 "$ALL" '(case (=i (exn-count ex2) (exn-count ex))' '(case (=i (exn-count ex) (exn-count ex))'
m M7 "$DRV" '(cons (mk-skrec g (sk-defunc g why)) acc)' '(cons (mk-skrec g (sk-defunc why why)) acc)'
m M8 "$DRV" '(str-cat "cap" (i64->str n)) (core->term d))' '(str-cat "cap" (i64->str n)) (t-var 0))'
m M9 "$CLOS" '(=i (ak-len (peel-pi-doms a)) (ak-len (peel-pi-doms b)))))' '(and (=i (ak-len (peel-pi-doms a)) (ak-len (peel-pi-doms b))) (core-eq (peel-pi-cod a) (peel-pi-cod b)))))'
m M10 "$CLOS" '(lam (gc n) (case (=i n 1) (true true)' '(lam (gc n) (case (=i n 1) (true (case gc ((gctor s m i j t) (=i t 0))))'
m M11 "$BACK" '(prune-fix (app-str (prim-names prims) (disp-names defs))' '(prune-fix (prim-names prims)'
m M12 "$BACK" '(true (probe-pruned kept recs r acc))' '(true (probe-pruned kept recs r (cons (pair cn (pair n "its arm lowers")) acc)))'
m M14 "$BACK" '((some s) (str-cat "its arm calls " (join-arrows (blame-chain recs (skwhy-name (skrec-why s)) 100))))' '((some s) (str-cat "its arm calls " (str-cat (skwhy-name (skrec-why s)) ", which does not lower")))'
m M15 "$DRV" '((cons p r) (case (field-erased? p)' '((cons p r) (case false'
m M16 "$DRV" '(let (mx (u-maxar fams ma))' '(let (mx (u-maxar fams 0))'
m M17 "$DRV" '(and (case kept (nil true) (_ false)) (<=i ma 0))' '(case kept (nil true) (_ false))'
m M18 "$CLOS" '(def app-head-x (-> Core Core) (lam (t) (skip-ann (app-head t))))' '(def app-head-x (-> Core Core) (lam (t) (app-head t)))'
m M19 "$LOW" '(case (strip-ann head)' '(case head'
m M20 "$CLOS" '(arm-body sig s m c ka (u-tl 0 m (dspec-doms ds)))' '(arm-body sig s m c ka (ctx-onto (u-tl 0 (- m t) nil) (u-tl 0 t (dspec-doms ds))))'

# the judge, last
judge_build "$REPO/prog/gate-closure-dispatch.chiral" gate-closure-dispatch-main "$S/judge" \
  || { echo "  FAIL  the judge did not build"; echo "  closure-dispatch: 0 passed, 1 failed"; exit 1; }
{ cat "$LINES" "$MUTS"; } | ( ulimit -s unlimited; "$S/judge" )
