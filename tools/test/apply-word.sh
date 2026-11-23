#!/usr/bin/env bash
# apply-word.sh -- the E185 gate: the `$apply<i>` dispatcher's domains are the
# erased word at the lowering type level.
#
# suite phase: registered 2026-09-06 under the native-tests ruling; run-tests.sh is the authority for the number.
# ⚑ UNREGISTERED, AND IT CARRIES NO ROW SAYING SO.  No suite phase number is
# assigned: `tools/test/run-tests.sh:332` and `docs/decisions/decision-lane-split.md:30`
# reserve 21 through 23 for Lane B, `tools/test/tal-check.sh:5` claims 22, and
# `docs/definitions/testing-floors.md:69` reads 21 the other way.  Four documents
# disagree, the E185 SPEC files it NEEDS-AUTHOR (decision 5), and this run
# assigns nothing.  `records/gate-audit.md` GA-24 measures why there is also no
# registration ASSERTION here: a row naming its own `run_phase` line cannot
# fire, because deleting that line stops the script that holds the row.  So this
# gate is run by hand, exactly as `tal-check.sh` is, and what the suite witnesses
# of E185 is one thing only -- that `prog/e185-apply-word.prog` compiles as a
# Phase 7 root.  A DEBT, discharged when the author settles the number.
#
# ─── THE SIX ROWS ───────────────────────────────────────────────────────────
# R1 to R5 are judged by `prog/e185-apply-word.prog`, which stops at
# `compile-front` and imports nothing under `lowering/tal/` (E154's eleven
# collisions).  R6 is judged HERE, because it is the only leg holding two
# compiler binaries.  All six are reported on ONE line and every mutant pins the
# WHOLE line: GA-21 and GA-22 both convict a gate that names one row per mutant,
# because a mutant reddening a row outside its own pin is then invisible.
#
#   R1  #(applyn:1) is present in compile-front's NDef list
#   R2  every domain parameter of #(applyn:1) is nt-word           <- the deliverable
#   R3  the leading parameter is (nt-data lbl-clo nil)
#   R4  #(applyn:1)'s ret is the stated nt-word
#   R5  #(applyn:1)'s erased vector is empty
#   R6  the fixture's emitted ELF is byte-identical under the pre-change binary
#       and the promoted one
#
# ⚑ EVERY ROW READS WHAT A COMPILE PRODUCED.  The probe PRINTS and asserts
# nothing -- it always exits 0 -- and every comparison below is bash against a
# string constant held here.  The pretty.sh / tal-check.sh idiom.
#
# ─── R6 NEEDS A BASELINE BINARY ─────────────────────────────────────────────
# `bin/chirality-bin` is tracked, so the last promoted compiler is recoverable
# from git.  E185_BASE_REV names the revision and defaults to `df30ae8b`, E266
# step 2's promotion (the note at this file's end).  It was `ccff8e8`, the last commit
# before E185's own promotion, until E200 moved every root's bytes, then
# `30b288b`, E200's promotion, until E241 step 1 moved them, then `e299c0e` until
# step 2, `526cab9` until step 3, `34af25c` until M11, `e8607b9a` until E257 step 2,
# and `13238271`, E257 step 2's, until E273 moved them, then `c3c88e3b` until E338 and `c0cdbb64`, E338's, until E266, each the promotion of the change before.  E185_BASE_CC overrides it
# with a path.  With neither, R6 scores `nobase` and this script exits 1: an
# unscored control is not a passing one.
#
# ⚑ THE DEFAULT REVISION IS PINNED ON PURPOSE AND IT WILL AGE.  R6 asks whether
# THIS change moved a byte, so its baseline is THIS change's predecessor.  A
# later compiler change moves the fixture's bytes for its own reasons and R6
# goes red saying so; that red is a stale pin, and the fix is a fresh
# E185_BASE_REV, never a widened comparison.
#
# ⚑ E200 IS THE FIRST SUCH CHANGE AND THE PIN MOVED, NOT THE COMPARISON.
# `bover` added two routines to `native-lib`, which bytes.chiral:643-644 says is
# the runtime routines' address table, so every root's image grew by a page:
# under E200's compiler the fixture is 37,240 bytes where ccff8e8's binary emits
# 33,144.  Measured 2026-09-18.  R6 now asks whether anything has moved the
# fixture's bytes SINCE E200's promotion, which is the same question one pin
# later.  The mutant rows below are where it has teeth: each builds a compiler
# from a mutated lib/, and their pins say the $apply mutations leave the
# fixture's bytes alone.
#
# ⚑ E241 STEP 1 IS THE SECOND SUCH CHANGE, AND THE PIN MOVED AGAIN.  Five
# routines joined `native-lib` (nb-sys-kill, nb-sys-mkdirat, nb-sys-rmdir,
# nb-sys-open-wo, nb-pollfd3-fill), the compiler grew from 1,261,944 to
# 1,274,232 bytes, and the fixture's image moved without growing: 37,240 bytes
# under both, differing from char 275.  Measured 2026-10-05 before the move:
# 30b288b's binary and the one E241 replaced emit the fixture byte for byte, so
# R6 was green up to this change and red only for it, with R1 to R5 ok.  The
# default moves from `30b288b` to `e299c0e`, the commit holding the promoted
# binary (its sources were swept into `75a9ba8` a commit earlier).
#
# ⚑ E241 STEP 2 IS THE THIRD SUCH CHANGE, AND THE PIN MOVED AGAIN.  The
# bounded core joined `native-lib` as sixteen entries (native lib 800 to 1,495
# instructions), the compiler grew from 1,274,232 to 1,532,280 bytes, and the
# fixture grew from 37,240 to 57,720 bytes.  Measured 2026-10-05 before the
# move: `e299c0e`'s binary is byte-identical to the one E241 step 2 replaced and
# both emit the fixture at 37,240 bytes, so R6 was green up to this change and
# red only for it, with R1 to R5 ok.  The default moves from `e299c0e` to
# `526cab9`, the commit holding the promoted binary (its sources were swept into
# `bdf3a44` a commit earlier).
#
# ⚑ E241 STEP 3 IS THE FOURTH SUCH CHANGE, AND THE PIN MOVED AGAIN.
# `nb-run-elf` became the second wrapper over the bounded core, the compiler grew
# from 1,532,280 to 1,536,376 bytes, and the fixture's image moved without
# growing: 57,720 bytes under both, differing from char 275.  Measured
# 2026-10-06 before the move: `526cab9`'s binary is byte-identical to the one
# E241 step 3 replaced and both emit the fixture byte for byte, so R6 was green
# up to this change and red only for it.  The default moves from `526cab9` to
# `34af25c`, the commit holding the promoted binary (two of its sources were
# swept into `7bab21b` earlier).
#
# ─── THE MUTANTS, AND ALL FIVE ARE SUBSTITUTIONS ────────────────────────────
# `records/gate-audit.md` GA-19: deleting an arm makes the module non-exhaustive,
# the compiler refuses the mutated tree, and the row is graded on a compile
# refusal instead of on the property it names.  Nothing below removes an arm or
# changes an arity.  Each substitution declares its occurrence count, the count
# is enforced, and the mutated file is `cmp -s`'d against the base before it is
# built (GA-18).
#
# ⚑ M5 IS THIS RUN'S ADDITION AND THE REASON IS A MEASUREMENT.  The SPEC pins M2
# at `R1 bad, R2-R5 absent, R6 bad`, on the reading that a short stated list
# drops the dispatcher.  It does -- but in the BACK half (`lower.chiral`'s
# `expr` refusing an `lc-lam`), and the probe stops at `compile-front`, which
# still emits the `$apply0` NDef.  So M2 measures `R2 bad` and `R6 bad`, and R1
# would be a row no mutant reddens, which is GA-22's shape.  M5 is R1's
# falsifier: `peel-def`'s stated branch returns `(none)`, the dispatcher never
# reaches the NDef list, and R1 goes red where the probe can see it.
#
# The mutant harness is a scratch lib/ (`cp -a`, `sed -i`), not
# `tools/test/mutant.sh`: that one asserts a mutated COMPILER differs, and these
# mutants must be read through the probe's own front half as well as through a
# rebuilt compiler.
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

FIXTURE="$REPO/tools/test/samples/e185_apply_word.prog"
PROBE="$REPO/prog/e185-apply-word.prog"
DRIVER_SRC="$REPO/lib/lowering/upper/closconv-driver.chiral"
FRONT_SRC="$REPO/lib/lowering/compile-front.chiral"
for f in "$FIXTURE" "$PROBE" "$DRIVER_SRC" "$FRONT_SRC"; do
  [ -f "$f" ] || { echo "  FAIL  $f missing -- a gate without its subject cannot fail"; exit 2; }
done

TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
pass=0; fail=0
ok()  { echo "  ok    $1"; pass=$((pass+1)); }
bad() { echo "  FAIL  $1"; fail=$((fail+1)); }

# ─── the baseline compiler for R6 ───────────────────────────────────────────
BASE_CC="${E185_BASE_CC:-}"
BASE_REV="${E185_BASE_REV:-90c1c7ba}"
if [ -z "$BASE_CC" ] && [ -n "$BASE_REV" ]; then
  BASE_CC="$TMP/base-cc"
  if ! ( cd "$REPO" && git show "$BASE_REV:bin/chirality-bin" ) >"$BASE_CC" 2>/dev/null || [ ! -s "$BASE_CC" ]; then
    BASE_CC=""
  else
    chmod +x "$BASE_CC"
  fi
fi

# ─── helpers ────────────────────────────────────────────────────────────────
# fixture_blob LIBDIR OUT
fixture_blob() {
  ( cd "$REPO" && chirality_blob_file "$1:$REPO/prog" "$FIXTURE" ) >"$2" 2>/dev/null && [ -s "$2" ]
}

# probe_run LIBDIR FIXBLOB OUT -> OUT holds the probe's raw stdout
probe_run() {
  local lib="$1" fb="$2" out="$3" blob="$TMP/pr.blob" elf="$TMP/pr.elf"
  ( cd "$REPO" && chirality_blob_file "$lib:$REPO/prog" "$PROBE" ) >"$blob" 2>/dev/null || return 1
  [ -s "$blob" ] || return 1
  ( ulimit -s unlimited; "$CC" <"$blob" >"$elf" 2>/dev/null ) || return 1
  [ -s "$elf" ] || return 1
  chmod +x "$elf"
  ( ulimit -s unlimited; "$elf" <"$fb" >"$out" 2>/dev/null ) || return 1
  [ -s "$out" ]
}

# build_cc LIBDIR OUT -> OUT is a compiler binary built from LIBDIR's sources
build_cc() {
  local lib="$1" out="$2" blob="$TMP/cc.blob"
  ( cd "$REPO" && chirality_blob_file "$lib:$REPO/prog" "$REPO/prog/compiler.prog" ) >"$blob" 2>/dev/null || return 1
  [ -s "$blob" ] || return 1
  ( ulimit -s unlimited; "$CC" <"$blob" >"$out" 2>/dev/null ) || return 1
  [ -s "$out" ] || return 1
  chmod +x "$out"
}

# fix_elf CCPATH FIXBLOB OUT
fix_elf() {
  ( ulimit -s unlimited; "$1" <"$2" >"$3" 2>/dev/null ) || return 1
  [ -s "$3" ]
}

# five_tokens FILE -> the probe's five tokens
five_tokens() { sed -n 's/^==E185== //p' "$1" | head -1; }

# ─── the base run ───────────────────────────────────────────────────────────
echo "=== E185 (UNREGISTERED): the \$apply dispatcher's domains are the erased word ==="
BASEBLOB="$TMP/fix.blob"
if ! fixture_blob "$REPO/lib" "$BASEBLOB"; then
  echo "  FAIL  the fixture blob did not assemble"; exit 1
fi
BOUT="$TMP/base.out"
if ! probe_run "$REPO/lib" "$BASEBLOB" "$BOUT"; then
  echo "  FAIL  the probe did not build/run against the real lib/"; exit 1
fi
T15="$(five_tokens "$BOUT")"

# R6 on the shipping tree
R6="nobase"; R6WHY="E185_BASE_REV / E185_BASE_CC unset"
if [ -n "$BASE_CC" ] && [ -x "$BASE_CC" ]; then
  BE="$TMP/base.elf"; PE="$TMP/prom.elf"
  if fix_elf "$BASE_CC" "$BASEBLOB" "$BE" && fix_elf "$CC" "$BASEBLOB" "$PE"; then
    if cmp -s "$BE" "$PE"; then R6="ok"; R6WHY="$(wc -c <"$BE") bytes, identical"
    else R6="bad"; R6WHY="$(wc -c <"$BE") vs $(wc -c <"$PE") bytes, differ"; fi
  else
    R6="bad"; R6WHY="one of the two binaries did not emit the fixture's ELF"
  fi
fi
VERDICT="$T15 $R6"
echo "  line  $VERDICT"
echo "$(sed -n '2,4p' "$BOUT" | sed 's/^/        /')"
echo "        R6: $R6WHY"

r()  { echo "$VERDICT" | cut -d' ' -f"$1"; }
row() { # row N NAME WANT
  local got; got="$(r "$1")"
  if [ "$got" = "$3" ]; then ok "R$1 $2"; else bad "R$1 $2 -- got '$got', want '$3'"; fi
}
row 1 "#(applyn:1) is present in compile-front's NDef list"       ok
row 2 "every domain param of #(applyn:1) is nt-word"              ok
row 3 "the leading param is (nt-data lbl-clo nil)"            ok
row 4 "#(applyn:1)'s ret is the stated nt-word"                   ok
row 5 "#(applyn:1)'s erased vector is empty"                      ok
row 6 "the fixture's ELF is byte-identical under both binaries" ok

ALLOK="ok ok ok ok ok ok"
if [ "$VERDICT" != "$ALLOK" ]; then
  echo
  echo "  the base line is not ALLOK; the mutants are NOT run (silent failure 4:"
  echo "  a mutant graded against an already-red base measures nothing)."
  echo
  echo "  apply-word.sh: $pass ok, $fail FAIL, $((SECONDS - T0))s wall (records, sets no bar)"
  exit 1
fi

# ─── the mutant harness ─────────────────────────────────────────────────────
# ⚑ THE SCRATCH lib/ MUST BE A REAL DIRECTORY, NEVER A SYMLINK.  cp -a copies a
# symlink AS a symlink and every sed -i then writes THROUGH it into the tree
# under test (the pretty.sh arc, nineteen phantom failures).
MUTLIB=""
mutate() {  # mutate NAME RELPATH NEEDLE REPLACEMENT
  local name="$1" rel="$2" needle="$3" repl="$4"
  MUTLIB="$TMP/mutlib-$name"
  rm -rf "$MUTLIB"; cp -a "$REPO/lib" "$MUTLIB"
  if [ -L "$MUTLIB" ]; then
    bad "$name -- the scratch lib/ is a SYMLINK; sed would write into the tree under test"; return 1
  fi
  local tgt="$MUTLIB/$rel"
  local n; n="$(grep -cF -- "$needle" "$tgt")"
  if [ "$n" -ne 1 ]; then
    bad "$name -- needle matched $n time(s), not 1 (stale pattern; the mutation would be a lie)"; return 1
  fi
  sed -i "s|$needle|$repl|" "$tgt"
  if cmp -s "$tgt" "$REPO/$rel"; then
    bad "$name -- the mutation did not change $rel (stale pattern)"; return 1
  fi
  return 0
}

# run_mutant NAME PIN DESC  (MUTLIB already set by mutate)
run_mutant() {
  local name="$1" pin="$2" desc="$3"
  local fb="$TMP/$name.fix.blob" out="$TMP/$name.out" mcc="$TMP/$name.cc"
  local m15 m6 melf="$TMP/$name.elf"
  if ! fixture_blob "$MUTLIB" "$fb"; then
    bad "$name -- BUILD:fail, the fixture blob did not assemble under the mutant lib"; return
  fi
  if ! probe_run "$MUTLIB" "$fb" "$out"; then
    bad "$name -- BUILD:fail, the probe did not build/run under the mutant; UNBUILT measures nothing"; return
  fi
  m15="$(five_tokens "$out")"
  if ! build_cc "$MUTLIB" "$mcc"; then
    bad "$name -- BUILD:fail, the mutant compiler did not build; UNBUILT measures nothing"; return
  fi
  if fix_elf "$mcc" "$BASEBLOB" "$melf"; then
    if cmp -s "$TMP/base.elf" "$melf"; then m6="ok"; else m6="bad"; fi
  else
    m6="bad"   # a compiler that cannot emit the fixture certainly does not emit the base's bytes
  fi
  local line="$m15 $m6"
  if [ "$line" = "$pin" ]; then
    ok "$name $desc -- RUN: '$line'"
  else
    bad "$name $desc -- RUN: '$line', pinned '$pin'"
    sed -n '2,4p' "$out" | sed 's/^/        /'
  fi
}

# M1: sp-get's hit branch returns (none), so peel-def always falls to today's peel.
# ⚑ E256, MEASURED: the peel reads the dispatcher's `(t-type 0)` positions, which
# lower to nothing, so the dispatcher stays upper.  Was `ok bad ok ok ok ok`.
if mutate M1 "lowering/compile-front.chiral" '(true (some e))' '(true (none))'; then
  run_mutant M1 "bad absent absent absent absent bad" "the stated channel is ignored at the bridge"
fi

# M2: the driver's statement names one domain too few.
if mutate M2 "lowering/upper/closconv-driver.chiral" '(word-ptys n)' '(word-ptys (- n 1))'; then
  run_mutant M2 "ok bad ok ok ok bad" "the stated list is one short"
fi

# M3: the driver's statement erases the leading #(clo) argument too.
if mutate M3 "lowering/upper/closconv-driver.chiral" '(cons (nt-data lbl-clo nil) (word-ptys' '(cons (nt-word) (word-ptys'; then
  run_mutant M3 "ok ok bad ok ok ok" "the leading #(clo) argument erased as well"
fi

# M4: the driver's statement returns nt-i64 instead of the word.
if mutate M4 "lowering/upper/closconv-driver.chiral" '(some (nt-word))' '(some (nt-i64))'; then
  run_mutant M4 "ok ok ok bad ok ok" "the statement returns nt-i64"
fi

# M5: peel-def's stated branch drops the def instead of peeling it.  R1's falsifier.
if mutate M5 "lowering/compile-front.chiral" '(some (ndef name sptys ret (ty-erased ty 0) nb))' '(none)'; then
  run_mutant M5 "bad absent absent absent absent bad" "the dispatcher never reaches the NDef list"
fi

# M6: the driver states no return, which leaves the dispatcher's `(t-type 0)`
# codomain to the peel; it lowers to nothing, so the dispatcher stays upper.
# The falsifier of the claim that the statement is the only source.
if mutate M6 "lowering/upper/closconv-driver.chiral" '(some (nt-word))' '(none)'; then
  run_mutant M6 "bad absent absent absent absent bad" "the statement carries no return"
fi

echo
echo "  apply-word.sh: $pass ok, $fail FAIL, $((SECONDS - T0))s wall (records, sets no bar)"
[ "$fail" -eq 0 ] || exit 1
exit 0

# ⚑ memory-discipline/M11 IS THE FIFTH SUCH CHANGE, AND THE PIN MOVED AGAIN.
# `nb-arena-grow`'s need arm rounds its target to a page, four instructions in
# `native-lib`, the compiler grew from 1,544,568 to 1,548,664 bytes, and the
# fixture's image moved without growing: 57,720 bytes under both, differing from
# char 275.  Measured 2026-10-31 before the move: `34af25c`'s binary and the one
# M11 replaced emit the fixture byte for byte, so R6 was green up to this change
# and red only for it.  The default moves from `34af25c` to `e8607b9a`, the commit
# holding the promoted binary.  This note sits below the last command because
# the lines above it are cited by number.
#
# ⚑ E256 MOVED THE SUBJECT.  Closure dispatch is one sum `#(clo)` for the program
# and a dispatcher `#(applyn:n)` per application arity, so the fixture's two
# members are arms of `#(applyn:1)`.  The pass STATES the dispatcher's return
# beside its domains, the word, and spells every word position of its `Core`
# type `(t-type 0)`, which lowers to nothing, so the statement is the only
# source of its lowering types.  R1 to R5 read `#(applyn:1)`, R3 the one sum
# `(nt-data lbl-clo nil)`, and R4, which read "the ground codomain, not the
# word" off the type, reads "the stated word".  M1 to M5 were re-needled onto
# the driver's statement and `peel-def`'s stated branch, M4 is "the statement
# returns nt-i64", and M6, the statement carrying no return, joined them.  M1
# now reads as M5 and M6 do, because ignoring the statement leaves the
# `(t-type 0)` positions to the peel.  The fixture's image did NOT move:
# 57,720 bytes, byte-identical under `e8607b9a`'s binary and E256 step 3's,
# measured 2026-11-06, so R6 is green at its default and the pin stays.  This
# note sits below the last command because the lines above it are cited by
# number.
#
# ⚑ E257 STEP 2 IS THE SIXTH SUCH CHANGE, AND THE PIN MOVED AGAIN. The bounded
# core gained the cgroup walk, the pidfd name and their crossings in
# `sys-lib`, which every image carries, so every root's bytes moved (census:
# 100 of 100 emitted roots). The fixture's image under `e8607b9a`'s binary and
# under the step 2 candidate: 57,720 and 70,008 bytes. The default moves from `e8607b9a` to
# `13238271a092d33b8e50057288811cb9878702d3`, the commit holding the promoted binary. This note sits below the
# last command because the lines above it are cited by number.
#
# ⚑ E273 STEP 1 IS THE SEVENTH SUCH CHANGE, AND THE PIN MOVED AGAIN. `nb-digits`,
# `nb-fill` and `nb-i64s` were rewritten over the unsigned magnitude, the
# quotient by `mulhu` and `shr`, and they sit mid-chain in `native-lib`, which
# every image carries, so every later routine's address moved. The compiler
# kept its size, 2,044,280 bytes, and the fixture's image moved without
# growing: 70,008 bytes under `13238271`'s binary and under the step 1
# binary, differing from char 275. Measured 2026-11-08 before the move:
# `13238271`'s binary and the one E273 replaced emit the fixture byte for byte,
# so R6 was green up to this change and red only for it. The default moves
# from `13238271a092d33b8e50057288811cb9878702d3` to `c3c88e3b`, the
# commit holding the promoted binary. This note sits below the last command
# because the lines above it are cited by number.
# ⚑ E265 STEP 1 IS THE EIGHTH SUCH CHANGE, AND THE PIN MOVED AGAIN. `nb-bover-t`, the last routine of `native-lib`, lost its two Cover and Pix unwraps when a one-field type became its field's word. The fixture's image stays 70,008 bytes and differs from char 275 under `6d9fcd28`'s lineage (ff0f419d) and the E265 binary (c455d4ad). Measured 2026-11-08 before the move: R6 was green on the unmodified worktree and red only for this change, with R1 to R5 ok. The default moves from `6d9fcd28` to `<landing commit>`, the commit holding the promoted binary. This note sits below the last command because the lines above it are cited by number.
# ⚑ E338 IS THE NINTH SUCH CHANGE, AND THE PIN MOVES AGAIN. Six routines joined `sys-lib`, which every image carries (`nb-sock-listen`, `nb-sock-accept`, `nb-sa-un-ok` and the bind, listen and accept4 helpers), so the fixture's image grew a page: 70,008 bytes under `6b355a06`'s binary, 74,104 under E338's (`efb42830`). Measured 2026-11-19 before the move: `c3c88e3b`'s binary and `6b355a06`'s emit the fixture byte for byte (R6 green in the 1,430/0 suite at `6b355a06`), and R6 is red against `6b355a06` only for this change, with R1 to R5 ok. The default at :147 moves from `c3c88e3b` to E338's landing commit, the commit holding the promoted binary. This note sits below the last command because the lines above it are cited by number.
# ⚑ E266 STEP 2 IS THE TENTH SUCH CHANGE, AND THE PIN MOVES AGAIN. The entry stub's first instruction now reserves the entry's tail area, `sub rsp, imm32`, 7 B in every stub, so every image moves from the stub on: the fixture is 74,104 bytes under `c0cdbb64`'s binary (efb42830) and 74,111 under E266's (8f612321), differing from char 97. Measured 2026-11-19 before the move: R6 green against `c0cdbb64` with the promoted binary on an unmodified copy of HEAD (12 ok, 0 FAIL), and red against it only for this change with E266's candidate, R1 to R5 ok. The default at :147 moves from `c0cdbb64` to E266's landing commit, the commit holding the promoted binary. This note sits below the last command because the lines above it are cited by number.
# ⚑ E199 MOVES THE PIN AGAIN (2026-11-19). The fd send's wrapper and the sendto worker joined `sys-lib`, so the fixture keeps 74,111 bytes and its bytes move under E199's binary (`68a8914b`). The default at :147 moves to E199's landing commit `bc5a1a94`.
# ⚑ E339 MOVES THE PIN AGAIN (2026-11-22). Five routines joined `sys-lib` (the recv-fd helper, decode and wrapper), so the fixture grew a page: 74,111 bytes under E364's binary (`7aa1941e`), 78,207 under E339's (`91c41919`). Measured on shredtower before the move: R6 green at `9b71e67c` (12 ok) and red there only under E339's candidate, R1 to R5 ok. The default at :147 moves to E339's landing commit `3e3f3f2c`, the commit holding the promoted binary.
# ⚑ E392 MOVES THE PIN AGAIN (2026-11-22). Ten routines joined `sys-lib`, x-fin gained `nb-start-sp` and the `startsp` cell, and the entry stub opens with a 13-byte store of the kernel's rsp, so the fixture grew a page: 78,207 bytes under E339's binary (`91c41919`), 82,324 under E392's C2 (`1fedfb24`, rebuilt on `3a0fdd70`). Measured on shredtower: R6 green at `7cb15956` (12 ok) and red at `3e3f3f2c` only under E392's binary, R1 to R5 ok; with E185_BASE_REV set to a commit holding E392's binary, 12 ok. The default at :147 moves to E392's landing commit, the commit holding the promoted binary, written in that commit.
