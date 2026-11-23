#!/usr/bin/env bash
# test-syscall-manifest.sh -- E76 (H7/H8): the syscall manifest is LOAD-BEARING.
#
# E76 closed the syscall surface by default-deny at ONE enforced chokepoint
# (docs/decision-syscall-governance.md). The chokepoint itself (lib/sys-check.chiral)
# was built, but its verdict was computed and thrown away: `checked-sys-lib` had one
# definition site and zero uses, and its only enforcement was a Python test the
# build never runs. H7 moved the REFUSAL into the emit gate (compile-emit.chiral's
# `emit-elf-m`); H8 narrowed it per-program against the profile's frozen port set.
#
# Two bindings, tested here as they are enforced:
#
#   H7 (registry, every program).  Every `ti-sys` in the WHOLE emitted image must
#   name a function registered in the swappable target registry (lib/target-linux.chiral)
#   with a MATCHING number. Tested by POISONING the registry -- in the compiler's own
#   blob, never in the tree -- and showing the compiler built from it refuses to emit.
#
#   H8 (profile, per-program).  A program declaring `(profile ...)` may only call
#   the crossings its frozen port set names. Two profiles over the same body give
#   two verdicts; that is the whole point of a manifest. Since E261 a call is to
#   the crossing's own entry label, so crossings sharing a wrapper are told apart,
#   and the check-time gate (lib/typing/port-gate.chiral) refuses first; the H8
#   refusals are reached by a compiler built with that gate switched off.
#
# ⚑ THE RED LOG, as profile-target.sh keeps it. Every FAIL appends its
# DESCRIPTION; a mutant leg re-runs this whole file under a mutated compiler and
# reads the log, so each mutant pins its FULL red set.
#
# Zero Python. Zero golden captures: every expectation is what the form MEANS.
set -uo pipefail

HERE="$(cd "$(dirname "$0")" && pwd)"
REPO="$(cd "$HERE/../.." && pwd)"
CHIR="$REPO/bin/chirality"
# CHIRALITY_COMPILE overrides both -- one exported variable must put a chosen compiler
# under the WHOLE suite, not just run-native.sh's own inline phases. E166's
# admission gate (G3) exports it; until 2026-08-25 this script ignored it and
# silently ran under B1 while the gate reported it as chirality-bin-c coverage. Same
# resolution order as run-native.sh -- keep the two in step.
CC="${CHIRALITY_COMPILE:-}"
if [ -z "$CC" ]; then
  for c in "$REPO/bin/chirality-bin"; do
    [ -x "$c" ] && { CC="$c"; break; }
  done
fi
[ -n "$CC" ] || { echo "no compiler found (bin/chirality-bin)"; exit 2; }
. "$REPO/bin/chirality-resolve.sh"; . "$REPO/bin/chirality-elf.sh"

pass=0; fail=0
T="$(mktemp -d)"; trap 'rm -rf "$T"' EXIT
ulimit -s unlimited
SELF="${BASH_SOURCE[0]:-$0}"
RED_LOG="${CHIRALITY_RED_LOG:-$T/reds}"
: >"$RED_LOG"
red() { echo "  FAIL  $1 -- $2"; printf '%s\n' "$1" >>"$RED_LOG"; fail=$((fail+1)); }

# ---- H8 harness: compile a source with `chirality compile`, then RUN the result ---
# want-exit is the COMPILER's exit (0 = emitted, 1 = refused); want-run, when
# given, is what the emitted program must exit with.
prof() {
  local desc="$1" want="$2" want_msg="$3" want_run="$4" src="$5"
  local n=$((pass+fail)); local f="$T/p$n.chiral" out got
  printf '%s' "$src" > "$f"
  out="$(CHIRALITY_COMPILE="${PROF_CC:-${CHIRALITY_COMPILE:-}}" ORIG_DIR="$T" "$CHIR" compile "$f" -o "$T/p$n.elf" 2>&1)"; got=$?
  if [ "$got" != "$want" ]; then
    red "$desc" "compiler exit $got, want $want: $(printf '%s' "$out" | tr '\n' ' ' | head -c 200)"; return
  fi
  if [ -n "$want_msg" ] && ! printf '%s' "$out" | grep -q -- "$want_msg"; then
    red "$desc" "exit $got ok but message lacks '$want_msg': $(printf '%s' "$out" | tr '\n' ' ' | head -c 200)"; return
  fi
  if [ -n "$want_run" ]; then
    "$T/p$n.elf" >/dev/null 2>&1; local rr=$?
    if [ "$rr" != "$want_run" ]; then
      red "$desc" "emitted program exit $rr, want $want_run"; return
    fi
  fi
  echo "  ok    $desc (compiler exit $got${want_run:+, program exit $want_run})"; pass=$((pass+1))
}

# ---- H7 harness: poison the compiler's OWN blob, rebuild, watch it refuse -----
# The tree is never edited. `chirality_blob` writes the compiler's source; a sed over
# THAT stream is the registry swap (lib/target-linux.chiral is the one artifact a
# backend replaces -- WATCH-2/WATCH-3), so this exercises exactly the swappable
# surface without leaving a poisoned byte behind.
BASE_BLOB="$T/base.blob"
( cd "$REPO" && chirality_blob_file "lib:prog" prog/compiler.prog ) > "$BASE_BLOB" || exit 2

poison() {
  local desc="$1" sed_expr="$2" want="$3" want_msg="$4"
  local n=$((pass+fail)); local blob="$T/x$n.blob" cc="$T/x$n.cc" out got why
  sed "$sed_expr" "$BASE_BLOB" > "$blob"
  if cmp -s "$blob" "$BASE_BLOB" && [ -n "$sed_expr" ] && [ "$sed_expr" != "p;d" ]; then
    red "$desc" "the poison matched nothing (registry text moved?)"; return
  fi
  if ! "$CC" < "$blob" > "$cc" 2>"$T/x$n.berr" || ! chirality_elf_check "$cc" >>"$T/x$n.berr"; then
    red "$desc" "could not build the poisoned compiler: $(head -c 200 "$T/x$n.berr")"; return
  fi
  chmod +x "$cc"; LAST_CC="$cc"
  out="$(printf '%s' '(def compile-main (-> I64 I64) (lam (n) 42))' | "$cc" 2>&1 >"$T/x$n.elf")"; got=$?; [ "$got" != 0 ] || why="$(chirality_elf_check "$T/x$n.elf")" || { got="0 with no ELF"; out="$why"; }
  if [ "$got" != "$want" ]; then
    red "$desc" "poisoned compiler exit $got, want $want: $(printf '%s' "$out" | tr '\n' ' ' | head -c 200)"; return
  fi
  if [ -n "$want_msg" ] && ! printf '%s' "$out" | grep -q -- "$want_msg"; then
    red "$desc" "exit $got ok but message lacks '$want_msg': $(printf '%s' "$out" | tr '\n' ' ' | head -c 200)"; return
  fi
  echo "  ok    $desc (exit $got)"; pass=$((pass+1))
}

# ---- E261: a compiler built from the base blob under a list of sed expressions
# blob_cc NAME SED... -> the compiler's path, or FAIL:<why>. Each expression
# must change the blob: one that matches nothing is a stale needle, and the
# compiler it would build is the base one under another name.
blob_cc() {
  local name="$1"; shift
  local blob="$T/b-$name.blob" cc="$T/b-$name.cc" e
  cp "$BASE_BLOB" "$blob" || { echo "FAIL:copy"; return; }
  for e in "$@"; do
    sed "$e" "$blob" > "$blob.n" || { echo "FAIL:sed($e)"; return; }
    if cmp -s "$blob.n" "$blob"; then echo "FAIL:no-match($e)"; return; fi
    mv -f "$blob.n" "$blob"
  done
  ( ulimit -s unlimited; "$CC" < "$blob" > "$cc" 2>"$T/b-$name.err" ) \
    || { echo "FAIL:compile($(head -c 200 "$T/b-$name.err" | tr '\n' ' '))"; return; }
  [ -s "$cc" ] || { echo "FAIL:empty"; return; }
  chmod +x "$cc"; printf '%s' "$cc"
}

# THE GATE-OFF COMPILER. E261 refuses a def naming a crossing outside the port
# set at check (lib/typing/port-gate.chiral), before H8 sees the object program.
# The H8 refusals below are reached only by a compiler whose check-time gate is
# switched off, built from this same base blob. A caller may hand one in.
GATE_OFF='s|(pg-defs sig (sig-profiles sig) (sig-globals sig))|(port-ok)|'
# prof_off: prof under the gate-off compiler
prof_off() {
  case "$OFF_CC" in
    FAIL:*|"") red "$1" "no gate-off compiler ($OFF_CC)"; return;;
  esac
  PROF_CC="$OFF_CC" prof "$@"
}

# the shared preamble: one declared target, and the stdio crossings.
HDR='(import "ports/stdio")
(target Svc (require run (-> I64 I64)))
'

echo
echo "=== H7: the chokepoint verdict REFUSES the emit (registry, every program) ==="

# positive control FIRST: an unpoisoned rebuild of the same blob emits fine, so a
# refusal below is the poison and not the harness.
poison "control: the clean blob still compiles" \
  "p;d" 0 ""
CTRL_CC="${LAST_CC:-}"
poison "re-pointed number: write's row renumbered 1 -> 999" \
  's/(sys-row "nb-sys-write"         1)/(sys-row "nb-sys-write"       999)/' \
  1 "ti-sys number does not match registered number"
poison "unregistered crossing: write's row renamed away" \
  's/(sys-row "nb-sys-write" /(sys-row "nb-sys-write-gone" /' \
  1 "crossing not in permitted registry (default-deny"
poison "re-pointed number: exit_group renumbered 231 -> 60" \
  's/(sys-row "nb-sys-exit-group"   231)/(sys-row "nb-sys-exit-group"    60)/' \
  1 "ti-sys number does not match registered number"

echo
echo "=== E261: the gate-off compiler, for the H8 rows the check-time gate would take ==="
OFF_CC="${CHIRALITY_GATE_OFF_COMPILE:-}"
[ -n "$OFF_CC" ] || OFF_CC="$(blob_cc gate-off "$GATE_OFF")"
GDESC="gate-off: the check-time gate switched off in the base blob builds"
case "$OFF_CC" in
  FAIL:*) red "$GDESC" "$OFF_CC";;
  *) if [ ! -s "$OFF_CC" ]; then red "$GDESC" "empty"
     elif [ -z "$CTRL_CC" ] || [ ! -s "$CTRL_CC" ]; then
       red "$GDESC" "no clean-blob control build to compare against"
     elif cmp -s "$OFF_CC" "$CTRL_CC"; then
       red "$GDESC" "byte-identical to the clean-blob build"
     else echo "  ok    $GDESC (differs from the clean-blob build)"; pass=$((pass+1)); fi;;
esac

echo
echo "=== H8: the profile's frozen port set narrows PER PROGRAM ==="

# the DEFAULT: no profile declared -> no narrowing (H7 still governs). This is the
# whole existing tree, the compiler included, and it must keep working.
prof "no profile: a crossing still emits and runs" 0 "" 42 \
  '(import "ports/stdio")
(def compile-main (=> I64 I64) (lam (n) (do (print "no profile") 42)))'

# the SAME body under two different manifests -> two different verdicts.
prof "profile names the crossing it uses" 0 "" 42 \
  "$HDR(profile Talker (ports print) (target Svc))
(def compile-main (=> I64 I64) (lam (n) (do (print \"talker\") 42)))"
prof_off "profile names a DIFFERENT crossing -> REFUSED" 1 \
  "E76 profile REFUSED emit: crossing print (in [^)]*) is outside the declared profile port set" "" \
  "$HDR(profile Muted (ports put) (target Svc))
(def compile-main (=> I64 I64) (lam (n) (do (print \"muted\") 42)))"
prof_off "empty port set + a crossing -> REFUSED" 1 \
  "E76 profile REFUSED emit: crossing print (in [^)]*) is outside the declared profile port set" "" \
  "$HDR(profile Sealed (ports) (target Svc))
(def compile-main (=> I64 I64) (lam (n) (do (print \"sealed\") 42)))"
# an empty port set is not a broken program: a composite that crosses nothing
# satisfies it, which is what makes the refusal above about the CROSSING.
prof "empty port set + no crossing -> emits" 0 "" 42 \
  "$HDR(profile Sealed (ports) (target Svc))
(def compile-main (-> I64 I64) (lam (n) 42))"
prof "the port set is per-CROSSING, not per-module" 0 "" 42 \
  "$HDR(profile Putter (ports put) (target Svc))
(def compile-main (=> I64 I64) (lam (n) (do (put \"putter\") 42)))"

# several profiles = several manifests, all of which must hold: the effective set
# is their INTERSECTION, so a second declaration can only NARROW.
prof "two profiles: intersection still permits" 0 "" 42 \
  "$HDR(profile A (ports print put) (target Svc))
(profile B (ports print) (target Svc))
(def compile-main (=> I64 I64) (lam (n) (do (print \"both\") 42)))"
prof_off "two profiles: intersection narrows -> REFUSED" 1 \
  "E76 profile REFUSED emit: crossing print (in [^)]*) is outside the declared profile port set" "" \
  "$HDR(profile A (ports print put) (target Svc))
(profile B (ports put) (target Svc))
(def compile-main (=> I64 I64) (lam (n) (do (print \"narrowed\") 42)))"

# E261: PRB-135's three wrapper aliases. Each called a crossing outside its set
# through a wrapper the set's own crossing shares, and compiled. H8 now keys on
# the entry, so with the check-time gate off H8 refuses each, naming the
# crossing called.
prof_off "H8: wrapper alias close is REFUSED at emit" 1 \
  "crossing fd-close (in compile-main) is outside the declared profile port set" "" \
  "$(cat "$HERE/samples/punch/runs_profile_wrapper_alias_close.prog")"
prof_off "H8: wrapper alias intersect is REFUSED at emit" 1 \
  "crossing fd-close (in [^)]*) is outside the declared profile port set" "" \
  "$(cat "$HERE/samples/punch/runs_profile_wrapper_alias_intersect.prog")"
prof_off "H8: wrapper alias poll is REFUSED at emit" 1 \
  "crossing poll (in [^)]*) is outside the declared profile port set" "" \
  "$(cat "$HERE/samples/punch/runs_profile_wrapper_alias_poll.prog")"

# ============================================================================
# THE MUTANTS (E261). Each is one more sed over BASE_BLOB: the expression alone
# gives the mutant compiler, the expression with GATE_OFF its gate-off twin, so
# one mutant reaches both compilers. A leg re-runs this whole file with both
# handed in and reads the red log; each mutant pins its FULL red set. A mutant
# that did not build, or is byte-identical to the clean-blob build, convicts
# nothing. The base red set is asserted EMPTY first.
if [ -z "${CHIRALITY_RED_LOG:-}" ] && [ -z "${CHIRALITY_NO_MUTANTS:-}" ]; then
  echo
  echo "=== E261 M: the mutants -- each pins the FULL set of rows it reddens ==="
  if [ ! -s "$RED_LOG" ]; then
    echo "  ok    the base red set is EMPTY -- no mutant below is scored against a red base"; pass=$((pass+1))
  else
    echo "  FAIL  the base is ALREADY RED; every mutant below would score as convicted:"
    sed 's/^/          /' "$RED_LOG"; fail=$((fail+1))
  fi

  # leg LABEL CC OFF_CC -> the description of every row that goes red
  leg() {
    local log="$T/red-$1" out="$T/out-$1"
    : >"$log"
    CHIRALITY_RED_LOG="$log" CHIRALITY_COMPILE="$2" CHIRALITY_GATE_OFF_COMPILE="$3" \
      bash "$SELF" >"$out" 2>&1
    grep -q " passed, " "$out" || { echo "LEG-DID-NOT-FINISH"; return; }
    cat "$log"
  }
  # mut_blob LABEL SED WANT-RED-SET
  mut_blob() {
    local label="$1" ex="$2" want="$3" mcc moff got
    mcc="$(blob_cc "m-$label" "$ex")"
    case "$mcc" in FAIL:*) echo "  FAIL  $label BUILD:fail ($mcc) -- an unbuilt mutant convicts nothing"; fail=$((fail+1)); return;; esac
    moff="$(blob_cc "m-$label-off" "$ex" "$GATE_OFF")"
    case "$moff" in FAIL:*) echo "  FAIL  $label BUILD:fail gate-off twin ($moff)"; fail=$((fail+1)); return;; esac
    if [ -z "$CTRL_CC" ] || cmp -s "$mcc" "$CTRL_CC"; then
      echo "  FAIL  $label INERT -- byte-identical to the clean-blob build"; fail=$((fail+1)); return
    fi
    got="$(leg "$label" "$mcc" "$moff")"
    if [ "$got" = "$want" ]; then
      echo "  ok    $label reddens exactly [$(printf '%s' "$got" | tr '\n' '|')]"; pass=$((pass+1))
    else
      echo "  FAIL  $label red set disagrees
          want [$(printf '%s' "$want" | tr '\n' '|')]
          got  [$(printf '%s' "$got" | tr '\n' '|')]"; fail=$((fail+1))
    fi
  }

  # M6 -- H8 keyed on the wrapper again (PRB-135). The three alias rows compile;
  # the moved rows stay red-free: wrap-print is outside {wrap-put} and outside the
  # empty set, and the text still names print.
  mut_blob h8-keyed-on-wrapper \
    's|(def h8-key (-> Str Str) (lam (c) (cw-entry c)))|(def h8-key (-> Str Str) (lam (c) (case (cw-lookup crossing-wraps c) (none c) ((some w) w))))|' \
    'H8: wrapper alias close is REFUSED at emit
H8: wrapper alias intersect is REFUSED at emit
H8: wrapper alias poll is REFUSED at emit'

  # M7 -- erase calls the wrapper, not the entry. Every profiled program with a
  # crossing is refused as reached around its entry: the three profiled
  # positives, and the six gate-off rows, whose around text carries no "is
  # outside the declared profile port set". The two rows with no profile or no
  # crossing stay green.
  mut_blob erase-calls-wrapper \
    's|(let (tgt (cw-entry op))|(let (tgt wrapper)|' \
    'profile names the crossing it uses
profile names a DIFFERENT crossing -> REFUSED
empty port set + a crossing -> REFUSED
the port set is per-CROSSING, not per-module
two profiles: intersection still permits
two profiles: intersection narrows -> REFUSED
H8: wrapper alias close is REFUSED at emit
H8: wrapper alias intersect is REFUSED at emit
H8: wrapper alias poll is REFUSED at emit'
fi

echo
echo "syscall manifest (E76 H7/H8): $pass passed, $fail failed"
[ "$fail" -eq 0 ]
