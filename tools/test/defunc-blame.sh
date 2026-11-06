#!/usr/bin/env bash
# defunc-blame.sh -- the E187 gate: `closconv` STATES why it dropped a family.
#
# suite phase: registered 2026-09-06 under the native-tests ruling; run-tests.sh is the authority for the number.
#   records/author-calls.md:30 -- four documents disagree about 21-23.
#
# ⚑ UNREGISTERED, AND IT CARRIES NO ROW SAYING SO.  `records/gate-audit.md`
# GA-24 measures why: a row naming its own `run_phase` line cannot fire, because
# deleting that line stops the script that holds the row.  So this gate is run
# by hand, exactly as `apply-spine.sh`, `apply-word.sh`, `tal-check.sh`,
# `crypto.sh` and `capture-fields.sh` are.  `registration.sh` reads it as the
# tenth of twenty-three scripts outside the dispatch table.
#
# ─── THE SUBJECT ────────────────────────────────────────────────────────────
# E187 gave `sk-defunc` (skip-diag.chiral:15) its first caller, E188's guard,
# which knew the global's name and why it refused the site.  E256 retired that
# guard: a function-value global keys by its own type, so the mismatch cannot
# arise.  The channel's caller is now closure dispatch's synthesis
# (closconv-driver's `u-dsk`), which states one cause per cs-g site it leaves
# out of the one sum.  This gate reads the structural cause, design row 6.
#
# ─── THE SIX ROWS ───────────────────────────────────────────────────────────
# All six are judged on ONE run of the compiler over
# `tools/test/samples/e256_short_chain.prog`, the E256 design's f5, and
# reported on ONE line: `records/gate-audit.md` GA-21 and GA-22 both convict a
# gate that names one row per mutant, because a mutant reddening a row outside
# its own pin is then invisible.
#
#   R1  the compile is REFUSED -- no ELF is emitted
#   R2  the message carries a CAUSE CLAUSE: `defunctionalization refused:`
#   R3  the cause NAMES THE GLOBAL at the refused site: `pick` is in the
#       CAUSE SEGMENT
#   R4  the cause names the RIGHT DISCRIMINANT: `lambda chain shorter than its
#       type` is in the cause segment and `its arm` is not
#   R5  the SYMPTOM CLAUSE IS UNCHANGED, verbatim         <- the non-regression
#   R6  the PRE-CHANGE binary's cause names `add2` with `family arity disagrees
#       with the global's`, and this one's does not
#
# ⚑ R1 IS NOT THE DELIVERABLE.  The pre-change binary refuses this fixture too,
# with a cause naming `add2`.  R1 exists so that ABSENCE is a graded cell
# rather than a silent one.  R3 and R4 are the deliverable: before E256 they
# measure `bad`, and R6 is the control that says so.
#
# ─── THE CAUSE SEGMENT, AND WHY IT IS NOT CUT ON THE LAST PIPE ──────────────
# ⚑ E187's pre-change message, on E188's fixture, was
#
#   no emitted label for entry compile-main | skip chain for compile-main:
#   compile-main: extern does not lower: reference stays upper: e188-plus
#
# so it carries EXACTLY ONE `|` and `e188-plus` sits in the text after it.  A
# cause segment cut at the last separator would therefore make R3 green before
# any work was done, which is the trap the SPEC audit caught.
#
# THE CUT: the cause segment is the text following the FIRST
# `defunctionalization refused: ` in the stderr, and it is the EMPTY string when
# the refusal carries no such marker.  A row asserting a substring of an empty
# segment grades `bad`.  `absent` is reserved for a run with NO REFUSAL to read,
# which no mutant here produces.
#
# ─── THE SEVENTH FIELD IS NOT A ROW ─────────────────────────────────────────
# `cause=<v>` is the cause segment with its leading `<name>: ` cut at the FIRST
# `: `, normalised to [a-z0-9_] (spaces to `_`, everything else dropped), or
# `absent` when the segment is empty or there was no refusal.  That cut is what
# `defunc-lines` writes.  ⚑ M2 AND M5 REDDEN THE IDENTICAL SIX CELLS and only
# this value separates them: M2 spells the structural cause as an arm's, M5
# admits the site, and closure dispatch's next round takes its arm out with the
# arm's own cause.  A gate pinning six cells would grade them the same string
# and one of the two would be falsifying nothing.
# kind of field for the same reason.
#
# ⚑ A SKIPPED OR ABSENT MEASUREMENT GRADES `absent`, NEVER `ok` -- the
# convention `apply-word.sh` spells (:60, :275) and `capture-fields.sh` uses
# (:243).
#
# ─── R6 NEEDS A BASELINE BINARY ─────────────────────────────────────────────
# `bin/chirality-bin` is tracked, so the pre-change compiler is recoverable from
# git.  E187_BASE_REV names the revision and defaults to `1a1734eb`, E256's
# step 2 commit, the last whose tracked binary predates E256's step 3; it was
# `21e1b28`, E187's step 6, until step 3 moved the subject.  E187_BASE_CC
# overrides it with a path.  With neither, R6 scores `nobase` and this script
# exits 1: an unscored control is not a passing one.
# ⚑ THE DEFAULT REVISION IS PINNED ON PURPOSE AND IT WILL AGE.  R6 asks whether
# THIS change moved the cause, so its baseline is THIS change's predecessor.  A
# stale pin is repaired by a fresh E187_BASE_REV, never by widening the
# comparison.
#
# ─── THE MUTANTS, AND ALL FIVE ARE SUBSTITUTIONS ────────────────────────────
# `records/gate-audit.md` GA-19: deleting an arm makes the module
# non-exhaustive, the compiler refuses the mutated tree, and the row is graded
# on a compile refusal instead of on the property it names.  Nothing below
# removes an arm or changes an arity.  Each substitution declares its occurrence
# count, the count is enforced at exactly 1, the mutated file is `cmp -s`'d
# against the base before it is built, and the scratch lib/ is checked not to be
# a symlink (the `pretty.sh` arc, nineteen phantom failures).
#
# ⚑ R2 IS REDDENED BY M1, R3 BY M1, M3 AND M4, R4 BY M1, M2, M4 AND M5.  ⚑ R1,
# R5 AND R6 ARE REDDENED BY NOTHING, A MEASURED SHORTFALL AGAINST
# `records/gate-audit.md` GA-22, STATED RATHER THAN HIDDEN.  R1: the fixture
# refuses under every substitution here, since `pick` has no arm to build and
# its partial application stays upper.  R5: the E256 SPEC assigned it to M5,
# reading "every dispatcher refuses"; measured 2026-11-06, closure dispatch's
# rounds take the admitted arm out again, the symptom clause is unchanged, and
# M5 reddens R4 instead.  R6 is a control on the pre-change binary, and no
# substitution in this lib/ reaches that binary.  R1 is kept because it is
# the cell that routes R2 to R4 to `absent` rather than to a silent `ok` should
# a later change ever emit one, and because a gate whose refusal is UNGRADED
# cannot tell "the cause is right" from "there was nothing to say".  Their
# falsifiers are owed to a fixture that lowers and a mutant that reverts the
# symptom; E256's Phase 57 judges the routes that lower.
#
#
# ⚑ NO PIN BELOW IS EVIDENCE UNTIL ITS MUTANT HAS BEEN BUILT AND RUN.  EN-21
# corrected E186's M5 for exactly that gap, `apply-word.sh:59-67` records the
# same correction being forced on E185, and E188's own SPEC had two of five pins
# corrected by measurement.  Every pin here was MEASURED on 2026-11-06; the
# divergences from the SPEC's table are stated at their mutants.
#
# Wall clock is printed and sets no bar (the 2026-09-01 ruling,
# docs/benchmarks/README.md:29).  Zero Python.
set -uo pipefail
T0=$SECONDS

HERE="$(cd "$(dirname "$0")" && pwd)"
REPO="$(cd "$HERE/../.." && pwd)"

CC="${CHIRALITY_COMPILE:-}"
[ -n "$CC" ] || CC="$REPO/bin/chirality-bin"
[ -x "$CC" ] || { echo "no compiler found (bin/chirality-bin)"; exit 2; }
# shellcheck disable=SC1091
. "$REPO/bin/chirality-resolve.sh"

BREAKER="$REPO/tools/test/samples/e256_short_chain.prog"
CC_SRC="$REPO/lib/lowering/upper/closconv.chiral"
SK_SRC="$REPO/lib/lowering/skip-diag.chiral"
for f in "$BREAKER" "$CC_SRC" "$SK_SRC"; do
  [ -f "$f" ] || { echo "  FAIL  $f missing -- a gate without its subject cannot fail"; exit 2; }
done

TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
pass=0; fail=0
ok()  { echo "  ok    $1"; pass=$((pass+1)); }
bad() { echo "  FAIL  $1"; fail=$((fail+1)); }

MARKER='defunctionalization refused: '
SYMPTOM='skip chain for compile-main: compile-main: extern does not lower: partial application'
D_SHORT='lambda chain shorter than its type'; D_ARM='its arm'
D_BASE="add2: family arity disagrees with the global's"

# ─── the baseline compiler for R6 ───────────────────────────────────────────
BASE_CC="${E187_BASE_CC:-}"
BASE_REV="${E187_BASE_REV:-1a1734eb}"
if [ -z "$BASE_CC" ] && [ -n "$BASE_REV" ]; then
  BASE_CC="$TMP/base-cc"
  if ! ( cd "$REPO" && git show "$BASE_REV:bin/chirality-bin" ) >"$BASE_CC" 2>/dev/null || [ ! -s "$BASE_CC" ]; then
    BASE_CC=""
  else
    chmod +x "$BASE_CC"
  fi
fi

# ─── helpers ────────────────────────────────────────────────────────────────
# blob_of LIBDIR SRC OUT
blob_of() {
  ( cd "$REPO" && chirality_blob_file "$1:$REPO/prog" "$2" ) >"$3" 2>/dev/null && [ -s "$3" ]
}

# build_cc LIBDIR OUT -> OUT is a compiler binary built from LIBDIR's sources
build_cc() {
  local lib="$1" out="$2" blob="$TMP/cc.blob"
  blob_of "$lib" "$REPO/prog/compiler.prog" "$blob" || return 1
  ( ulimit -s unlimited; "$CC" <"$blob" >"$out" 2>/dev/null ) || return 1
  [ -s "$out" ] || return 1
  chmod +x "$out"
}

# refusal_of CCPATH BRKBLOB ERRFILE -> 0 when the compile was REFUSED (no ELF)
refusal_of() {
  local cc="$1" bb="$2" err="$3" elf="$TMP/rf.elf"
  rm -f "$elf"
  ( ulimit -s unlimited; "$cc" <"$bb" >"$elf" 2>"$err" )
  [ -s "$elf" ] && return 1
  return 0
}

# segment_of ERRFILE -> the text after the FIRST marker, empty when there is none
segment_of() {
  awk -v m="$MARKER" '{ i = index($0, m); if (i > 0) { print substr($0, i + length(m)); exit } }' "$1"
}

# cause_of SEGMENT -> the seventh field's value
cause_of() {
  local seg="$1"
  [ -n "$seg" ] || { printf 'absent'; return; }
  printf '%s' "${seg#*: }" | tr ' ' '_' | tr -cd 'a-z0-9_'
}

# ─── the six rows, measured against one compiler ────────────────────────────
# measure CCPATH BRKBLOB -> echoes "R1 R2 R3 R4 R5 R6 cause=V"
measure() {
  local cc="$1" bb="$2"
  local b="$TMP/m.blame" seg cv refused
  local r1 r2 r3 r4 r5 r6

  if refusal_of "$cc" "$bb" "$b"; then refused=yes; else refused=no; fi
  [ "$refused" = yes ] && r1=ok || r1=bad

  if [ "$refused" = yes ]; then
    seg="$(segment_of "$b")"
    grep -qF -- "$MARKER" "$b" && r2=ok || r2=bad
    case "$seg" in *pick*) r3=ok ;; *) r3=bad ;; esac
    r4=bad
    case "$seg" in *"$D_SHORT"*) case "$seg" in *"$D_ARM"*) r4=bad ;; *) r4=ok ;; esac ;; esac
  else
    # no refusal to read: R2 to R4 measured nothing at all
    seg=""; r2=absent; r3=absent; r4=absent
  fi

  grep -qF -- "$SYMPTOM" "$b" && r5=ok || r5=bad

  # R6: the pre-change binary refuses this fixture with the cause `add2: family
  # arity disagrees with the global's`; this one's cause does not read it.
  if [ -n "$BASE_CC" ] && [ -x "$BASE_CC" ]; then
    local be="$TMP/m.base.err"
    if refusal_of "$BASE_CC" "$bb" "$be" && segment_of "$be" | grep -qF -- "$D_BASE"; then
      if ! printf '%s' "$seg" | grep -qF -- "$D_BASE"; then r6=ok; else r6=bad; fi
    else
      r6=bad
    fi
  else
    r6=nobase
  fi

  cv="$(cause_of "$seg")"
  echo "$r1 $r2 $r3 $r4 $r5 $r6 cause=$cv"
}

# ─── the base run ───────────────────────────────────────────────────────────
echo "=== E187 (UNREGISTERED): closconv states WHY it dropped a family ==="
BB="$TMP/brk.blob"
blob_of "$REPO/lib" "$BREAKER" "$BB" || { echo "  FAIL  the breaker blob did not assemble"; exit 1; }

VERDICT="$(measure "$CC" "$BB")"
echo "  line  $VERDICT"
if [ -z "$BASE_CC" ]; then
  echo "        R6: nobase -- E187_BASE_REV / E187_BASE_CC unset or unreadable"
fi

r()  { echo "$VERDICT" | cut -d' ' -f"$1"; }
row() { local got; got="$(r "$1")"
  if [ "$got" = "$3" ]; then ok "R$1 $2"; else bad "R$1 $2 -- got '$got', want '$3'"; fi
}
row 1 "the compile is refused -- no ELF"                          ok
row 2 "the message carries a cause clause"                        ok
row 3 "the cause names pick IN THE CAUSE SEGMENT"                 ok
row 4 "the cause is the short chain and not an arm's"             ok
row 5 "the symptom clause is unchanged, verbatim"                 ok
row 6 "the pre-change binary's cause names add2 and this one's does not" ok

ALLOK="ok ok ok ok ok ok cause=lambda_chain_shorter_than_its_type"
if [ "$VERDICT" != "$ALLOK" ]; then
  echo
  echo "  the base line is not ALLOK; the mutants are NOT run (silent failure 4:"
  echo "  a mutant graded against an already-red base measures nothing)."
  echo
  echo "  defunc-blame.sh: $pass ok, $fail FAIL, $((SECONDS - T0))s wall (records, sets no bar)"
  exit 1
fi

# ─── the mutant harness ─────────────────────────────────────────────────────
# ⚑ THE SCRATCH lib/ MUST BE A REAL DIRECTORY, NEVER A SYMLINK.  cp -a copies a
# symlink AS a symlink and every sed -i then writes THROUGH it into the tree
# under test (the pretty.sh arc, nineteen phantom failures).
MUTLIB=""
sub() {  # sub NAME RELPATH NEEDLE REPLACEMENT  -- one enforced substitution
  local name="$1" rel="$2" needle="$3" repl="$4"
  local tgt="$MUTLIB/$rel" n
  n="$(grep -cF -- "$needle" "$tgt")"
  if [ "$n" -ne 1 ]; then
    bad "$name -- needle matched $n time(s), not 1 (stale pattern; the mutation would be a lie)"
    return 1
  fi
  sed -i "s|$needle|$repl|" "$tgt"
  if cmp -s "$tgt" "$REPO/lib/$rel"; then
    bad "$name -- the mutation did not change lib/$rel (stale pattern)"
    return 1
  fi
  return 0
}

mutate() {  # mutate NAME REL NEEDLE REPL [REL2 NEEDLE2 REPL2]
  local name="$1"; shift
  MUTLIB="$TMP/mutlib-$name"
  rm -rf "$MUTLIB"; cp -a "$REPO/lib" "$MUTLIB"
  if [ -L "$MUTLIB" ]; then
    bad "$name -- the scratch lib/ is a SYMLINK; sed would write into the tree under test"
    return 1
  fi
  while [ "$#" -ge 3 ]; do
    sub "$name" "$1" "$2" "$3" || return 1
    shift 3
  done
  return 0
}

run_mutant() {  # run_mutant NAME PIN DESC   (MUTLIB already set by mutate)
  local name="$1" pin="$2" desc="$3"
  local mbb="$TMP/$name.brk.blob" mcc="$TMP/$name.cc"
  if ! blob_of "$MUTLIB" "$BREAKER" "$mbb"; then
    bad "$name -- BUILD:fail, the breaker blob did not assemble under the mutant lib"; return
  fi
  if ! build_cc "$MUTLIB" "$mcc"; then
    bad "$name -- BUILD:fail, the mutant compiler did not build; UNBUILT measures nothing"; return
  fi
  local line; line="$(measure "$mcc" "$mbb")"
  if [ "$line" = "$pin" ]; then
    ok "$name $desc -- RUN: '$line'"
  else
    bad "$name $desc -- RUN: '$line', pinned '$pin'"
  fi
}

# M1: synthesis appends no per-site record, so the site leaves the sum and
# nothing says why.  The element's own falsifier for R2, R3 and R4.
if mutate M1 "lowering/upper/closconv-driver.chiral" \
   '(cons (mk-skrec g (sk-defunc g why)) acc)' 'acc'; then
  run_mutant M1 "ok bad bad bad ok ok cause=absent" "the per-site record goes unappended"
fi

# M2: the short-chain cause is spelled as an arm's.  R4's falsifier.
if mutate M2 "lowering/upper/closconv-driver.chiral" \
   '(some "lambda chain shorter than its type")' '(some "its arm does not lower: ")'; then
  run_mutant M2 "ok ok ok bad ok ok cause=its_arm_does_not_lower_" "the short-chain cause spelled as an arm's"
fi

# M3: the record is built as `(sk-defunc why why)` -- the right discriminant
# with no name.  R3's falsifier, and the reason R3 reads the CAUSE SEGMENT and
# never the whole stderr.
if mutate M3 "lowering/upper/closconv-driver.chiral" \
   '(mk-skrec g (sk-defunc g why))' '(mk-skrec g (sk-defunc why why))'; then
  run_mutant M3 "ok ok bad ok ok ok cause=lambda_chain_shorter_than_its_type" "the cause carries no name"
fi

# M4: `defunc-lines` filters on "extern" instead of "defunc".  A cause clause
# exists and reports the WRONG RECORD: `pick`'s extern skip, `body is not a
# lambda chain`, and `compile-main`'s, `partial application`, each line
# rendering its op twice through `skwhy-name` and `skwhy-detail`.
if mutate M4 "lowering/skip-diag.chiral" \
   '(str-eq (skwhy-tag w) "defunc")' '(str-eq (skwhy-tag w) "extern")'; then
  run_mutant M4 "ok ok bad bad ok ok cause=body_is_not_a_lambda_chain_defunctionalization_refused_partial_application_partial_application" "the filter selects the wrong record"
fi

# M5: the short-chain site is admitted to the sum.
# ⚑ MEASURED DIVERGENCE FROM THE SPEC, which pinned it as R5's falsifier on the
# reading that every dispatcher then refuses.  Step 3(f) re-runs the closure
# pass: `pick`'s arm is lowered alone, blamed for calling `pick`, and taken out,
# so the refusal is the same and only the cause moves, to the arm's.
if mutate M5 "lowering/upper/closconv-driver.chiral" \
   '(false (some "lambda chain shorter than its type"))' '(false (ex-site ex i j 0 m))'; then
  run_mutant M5 "ok ok ok bad ok ok cause=its_arm_calls_pick_extern_does_not_lower_body_is_not_a_lambda_chain" "the short-chain site admitted"
fi

echo
echo "  defunc-blame.sh: $pass ok, $fail FAIL, $((SECONDS - T0))s wall (records, sets no bar)"
[ "$fail" -eq 0 ] || exit 1
exit 0
