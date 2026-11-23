#!/usr/bin/env bash
# host-routines.sh -- the clock, socket and environment routines (E392), suite
# phase 191.
#
# The front end of a native gate: it builds and judges nothing itself. Every
# verdict is a row of prog/gate-host-routines.chiral, built with the promoted
# binary through tools/test/judge.sh's `judge_build` and run as this file's last
# command, its inputs handed on stdin as lines. The rows and the mutants are
# listed in the judge's header. What is here:
#
#   - the two fixtures, tools/test/samples/e392_poll2.prog and e392_env.prog,
#     handed on by path, and $CC as the `compiler` line; the judge builds each
#     through bin/chirality with CHIRALITY_COMPILE set to it;
#   - the subject, prog/e392-host-subject.chiral: a generator built with $CC
#     over a lib/, run to emit an ELF of hand-written TAL that links whatever
#     sys-lib, x-fin and entry stub that lib/ holds (tools/test/i64-str.sh's
#     `subject`);
#   - the nineteen subject mutants of
#     docs/elements/specs/E392-every-extern-tree-calls-on-SPEC.md §4, each a
#     scratch lib/ with one edit (two for MS4 and MP1) to lowering/tal/sys.chiral,
#     lowering/compile-emit.chiral or lowering/x64/mach.chiral, the subject
#     rebuilt over it by $CC; no compiler is built;
#   - X1, the compiler before E392: bin/chirality-bin at X1_REV, read from git.
#
# Each edit is refused unless its needle occurs exactly once and the file
# changed. A refused edit empties that mutant's source file, so its row fails
# at the source check. A failed build step leaves no file, which the judge reads
# as not run. No `timeout` and no stderr file: every deadline is the judge's,
# through gj-run (records/author-calls.md:546, :547).
set -uo pipefail

HERE="$(cd "$(dirname "$0")" && pwd)"
# a bare run contains itself, as run-tests.sh does; inside the suite this does nothing
[ -n "${CHIRALITY_CONTAINED:-}" ] || exec "$HERE/../contain/contain.sh" -- bash "$HERE/host-routines.sh" "$@"
REPO="$(cd "$HERE/../.." && pwd)"

CC="${CHIRALITY_COMPILE:-}"
[ -n "$CC" ] || CC="$REPO/bin/chirality-bin"
[ -x "$CC" ] || { echo "no compiler found (bin/chirality-bin)"; exit 2; }
JB_REPO="$REPO"
# shellcheck disable=SC1091
. "$HERE/judge.sh"
# each mutant is a mutated tree (bin/chirality-resolve.sh:80-82)
export CHIRALITY_NO_CACHE=1

S="$(mktemp -d)"
trap 'rm -rf "$S"' EXIT
GEN="$REPO/prog/e392-host-subject.chiral"
ENTRY=e392-host-subject
SYS=lowering/tal/sys.chiral
CEM=lowering/compile-emit.chiral
X64=lowering/x64/mach.chiral
# the tree E392 was built on: its compiler has no routine for the six crossings
X1_REV=7cb15956

say() { echo "  build $1"; }

# edit FILE NEEDLE REPLACEMENT -> 0 when the needle matched once and FILE changed
edit() {
  local f="$1" n="$2" r="$3" k
  k="$(grep -cF -- "$n" "$f")"
  [ "$k" = 1 ] || { say "refused: needle matched $k time(s) in $f: $n"; : >"$f.refused"; return 1; }
  cp "$f" "$f.orig"
  NEEDLE="$n" REPL="$r" awk '{ i = index($0, ENVIRON["NEEDLE"]); if (i) $0 = substr($0, 1, i-1) ENVIRON["REPL"] substr($0, i + length(ENVIRON["NEEDLE"])); print }' "$f.orig" >"$f"
  if cmp -s "$f" "$f.orig"; then say "refused: the edit changed nothing in $f"; : >"$f.refused"; return 1; fi
  rm -f "$f.orig"
}

# subject LIB OUT -> the ELF the generator emits over LIB
subject() {
  rm -f "$2" "$2.gen"
  ( JB_LIB="$1" judge_blob "$GEN" "$ENTRY" ) >"$2.blob" || { say "$2 did not resolve"; return 1; }
  ( ulimit -s unlimited; "$CC" <"$2.blob" >"$2.gen" ) && [ -s "$2.gen" ] && chmod +x "$2.gen" \
    || { say "$2's generator did not build"; rm -f "$2.gen"; return 1; }
  ( ulimit -s unlimited; "$2.gen" >"$2" ) && [ -s "$2" ] && chmod +x "$2" \
    || { say "$2 was not emitted"; rm -f "$2"; }
  rm -f "$2.gen" "$2.blob"
}

LINES="$S/lines"; : >"$LINES"
{
  echo "chirality $REPO/bin/chirality"
  echo "compiler $CC"
  echo "scratch $S"
  echo "fixture POLL $HERE/samples/e392_poll2.prog"
  echo "fixture ENV $HERE/samples/e392_env.prog"
} >>"$LINES"
subject "$REPO/lib" "$S/base"
echo "subject base $S/base" >>"$LINES"

# mutant NAME MODULE -> a `mut` line; the caller has changed $S/lib-NAME/MODULE
mutant() {
  local name="$1" mod="$2" L="$S/lib-$1"
  cp "$L/$mod" "$S/$name.src"
  if [ -e "$L/$mod.refused" ]; then : >"$S/$name.src"; else subject "$L" "$S/$name.elf"; fi
  echo "mut $name $REPO/lib/$mod $S/$name.src $S/$name.elf" >>"$LINES"
  rm -rf "$L"
}
fresh() { rm -rf "$S/lib-$1"; cp -a "$REPO/lib" "$S/lib-$1"; }
# m NAME MODULE NEEDLE REPLACEMENT: one edit
m() { fresh "$1"; edit "$S/lib-$1/$2" "$3" "$4"; mutant "$1" "$2"; }

m MT1 "$SYS" '(ti-const 3 1)                                ; E392' '(ti-const 3 0)                                ; E392'
m MT2 "$SYS" '(ti-const 16 1000000)' '(ti-const 16 1000)'
m MS1 "$SYS" '(ti-prim 9 (op-mul) 7 8)' '(ti-const 9 0)'
m MS2 "$SYS" '(ti-cona 24 2 ' '(ti-cona 24 0 '
m MS3 "$SYS" '(ti-const 17 -4)' '(ti-const 17 -5)'
fresh MS4
edit "$S/lib-MS4/$SYS" '(cons 4 (cons 10 nil)))   ; E392' '(cons 3 (cons 10 nil)))   ; E392' \
  && edit "$S/lib-MS4/$SYS" '(cons 4 (cons 12 nil)))   ; E392' '(cons 3 (cons 12 nil)))   ; E392'
mutant MS4 "$SYS"
m MT3 "$SYS" '(ti-const 5 0)                                ; E392' '(ti-const 5 -100)                             ; E392'
fresh MP1
edit "$S/lib-MP1/$SYS" '(ti-const 15 6)' '(ti-const 15 14)' \
  && edit "$S/lib-MP1/$SYS" '(ti-const 17 7)' '(ti-const 17 15)'
mutant MP1 "$SYS"
m MP2 "$SYS" '(ti-const 6 0)                                ; E392' '(ti-const 6 -100)                             ; E392'
m MP3 "$SYS" '(ti-const 13 -1)' '(ti-const 13 0)'
m ME1 "$CEM" '(bc3 (b1 72) (b1 137) (b1 224))' '(bc3 (b1 72) (b1 49) (b1 192))'
m ME2 "$SYS" '(ti-const 3 2)                                ; E392' '(ti-const 3 1)                                ; E392'
m ME3 "$SYS" '(ti-prim 7 (op-eqi) 5 6)' '(ti-prim 7 (op-eqi) 6 6)'
m ME4 "$SYS" '(ti-prim 16 (op-eqi) 11 15)' '(ti-prim 16 (op-eqi) 12 15)'
m ME5 "$SYS" '(t-seq (ti-cona 6 1 (cons 0 nil)) (ti-ret 6))' '(t-seq (ti-bnew 18 4) (t-seq (ti-cona 6 0 (cons 18 (cons 0 nil))) (ti-ret 6)))'
m MR1 "$X64" '(def x-rload-byte Bytes (bcat (bc3 (b1 72) (b1 15) (b1 182)) (bcat (b1 4) (b1 8))))' \
             '(def x-rload-byte Bytes (bcat (bcat (b1 72) (b1 139)) (bcat (b1 4) (b1 200))))'
m MR2 "$CEM" '(+ entry-stub-len startsp-off)' '(+ entry-stub-len heapptr-off)'
m MR3 "$X64" '(def x-sstore-byte Bytes (bcat (bcat (b1 136) (b1 84)) (bcat (b1 8) (b1 8))))' \
             '(def x-sstore-byte Bytes (bcat (bc3 (b1 102) (b1 137) (b1 84)) (bcat (b1 72) (b1 8))))'
m MR4 "$X64" '(def x-sload-byte Bytes (bcat (bc3 (b1 72) (b1 15) (b1 182)) (bc3 (b1 68) (b1 8) (b1 8))))' \
             '(def x-sload-byte Bytes (bc3 (bc3 (b1 72) (b1 15) (b1 183)) (bcat (b1 68) (b1 72)) (b1 8)))'

# X1: the compiler before E392, from git; an empty file when the revision is absent
( cd "$REPO" && git show "$X1_REV:bin/chirality-bin" ) >"$S/x1" 2>/dev/null && [ -s "$S/x1" ] && chmod +x "$S/x1" \
  || { say "X1: no bin/chirality-bin at $X1_REV"; : >"$S/x1"; }
echo "x1 $S/x1" >>"$LINES"
echo "mode full" >>"$LINES"

judge_build "$REPO/prog/gate-host-routines.chiral" gate-host-routines-main "$S/judge" \
  || { echo "  FAIL  the judge did not build"; echo "  host-routines: 0 passed, 1 failed"; exit 1; }
( ulimit -s unlimited; "$S/judge" <"$LINES" )
