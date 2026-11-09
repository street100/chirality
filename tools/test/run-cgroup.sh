#!/usr/bin/env bash
# run-cgroup.sh -- a run's cgroup removed on every path, and HOST its own
# verdict (E257), suite phase 59.
#
# The front end of a native gate: it judges nothing itself. Every verdict is a
# row of prog/gate-run-cgroup.chiral, built with the promoted binary through
# tools/test/judge.sh's `judge_build` and run as this file's last command, its
# inputs handed on stdin as lines. The rows and the mutants are listed in the
# judge's header and in docs/elements/specs/E257-runs-cgroup-removed-on-every-SPEC.md
# §4. What is here:
#
#   - its own cgroup: before anything is built it moves itself into
#     <own>/e257gate-<pid>, so every run the judge makes and every count it
#     reads is under that directory. The EXIT trap moves back, kills what is
#     left there, unmounts only a tmpfs whose source is `e257` under it, removes
#     the tree leaf first, and prints nothing, so a stop's line stays the last
#     line `run_phase` reads. A placement the host refuses ends here with the
#     reserved line and 99 (judge.sh `host_stopped`);
#   - the native fixtures tools/test/samples/e257/e257_f*.prog, each resolved
#     once under lib:prog:samples/e257, F1 with F1-inner's ELF path baked in,
#     F6 and F7 with H5's and H6's; no mutant edits a module a fixture imports;
#   - the judges H1 to H6, tools/test/samples/e257/e257_h*.chiral, built over
#     the live lib/ and again over each judge-floor mutant's scratch lib/, H4
#     with H1's path baked in. A judge whose blob over the scratch lib/ equals
#     its blob over the live one is the same program, so its live build stands;
#   - the base shell set: the live judge.sh, run-tests.sh and mutant.sh, and a
#     scratch dir with copies of judge.sh and mutant.sh beside C12's two phase
#     scripts, which mutant_red finds beside the mutant.sh it sources;
#   - the nineteen mutants (SPEC §4), each one edit: six compilers built from
#     prog/compiler.prog over a scratch lib/ whose native library carries it
#     (the promoted binary compiles that blob, and the compiler it emits carries
#     the edited library into every image it emits), nine scratch lib/ copies
#     whose judge floor carries it, and four shell files.
#
# Each edit is refused unless its needle occurs exactly once (in the named def,
# for the native library) and the file changed. A refused edit hands in the base
# source as the mutant's own, which the judge reads red. No `timeout`: every
# deadline is the judge's, through gj-run (records/author-calls.md:546, :547).
set -uo pipefail

HERE="$(cd "$(dirname "$0")" && pwd)"
REPO="$(cd "$HERE/../.." && pwd)"

CC="${CHIRALITY_COMPILE:-}"
[ -n "$CC" ] || CC="$REPO/bin/chirality-bin"
[ -x "$CC" ] || { echo "no compiler found (bin/chirality-bin)"; exit 2; }
JB_REPO="$REPO"
# shellcheck disable=SC1091
. "$HERE/judge.sh"

CGR=/sys/fs/cgroup
OWN="$(sed -n 's/^0:://p' /proc/self/cgroup)"; OWN="${OWN%/}"
GATE="$CGR$OWN/e257gate-$$"
S="$(mktemp -d)"
leave() {
  {
    echo $$ >"$CGR$OWN/cgroup.procs"
    [ -f "$GATE/cgroup.kill" ] && echo 1 >"$GATE/cgroup.kill"
    for _ in $(seq 1 50); do
      grep -q '^populated 0' "$GATE/cgroup.events" && break
      sleep 0.1
    done
    awk -v g="$GATE/" '$1 == "e257" && index($2, g) == 1 { print $2 }' /proc/self/mounts \
      | sort -r | while read -r m; do umount "$m"; done
    [ -d "$GATE" ] && find "$GATE" -depth -type d -exec rmdir {} +
    rm -rf "$S"
  } >/dev/null 2>&1
}
trap leave EXIT
trap 'exit 130' INT TERM
{ mkdir "$GATE" && echo $$ >"$GATE/cgroup.procs"; } 2>/dev/null \
  || { echo "${HOST_PREFIX}E257's gate could not make or join its own cgroup $GATE"; exit 99; }

FX="$HERE/samples/e257"
ROOTS="$REPO/lib:$REPO/prog:$FX"
SYS=lowering/tal/sys.chiral
GJ=evidence/gate-judge.chiral
HS=evidence/host-stop.chiral
TF=evidence/test-floor.chiral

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

# edit_in FILE DEF NEEDLE REPLACEMENT -> the same, the needle counted and
# replaced only between `(def DEF ` and the next blank line
edit_in() {
  local f="$1" d="$2" n="$3" r="$4" k
  k="$(DEF="(def $d " NEEDLE="$n" awk 'index($0, ENVIRON["DEF"]) == 1 { on = 1 } on && $0 == "" { on = 0 } on { s = $0; while ((i = index(s, ENVIRON["NEEDLE"])) > 0) { c++; s = substr(s, i + length(ENVIRON["NEEDLE"])) } } END { print c + 0 }' "$f")"
  [ "$k" = 1 ] || { say "refused: needle matched $k time(s) in $d of $f: $n"; return 1; }
  cp "$f" "$f.orig"
  DEF="(def $d " NEEDLE="$n" REPL="$r" awk 'index($0, ENVIRON["DEF"]) == 1 { on = 1 } on && $0 == "" { on = 0 } on { i = index($0, ENVIRON["NEEDLE"]); if (i) $0 = substr($0, 1, i-1) ENVIRON["REPL"] substr($0, i + length(ENVIRON["NEEDLE"])) } { print }' "$f.orig" >"$f"
  if cmp -s "$f" "$f.orig"; then say "refused: the edit changed nothing in $f"; return 1; fi
  rm -f "$f.orig"
}

# bake SRC OUT NEEDLE REPLACEMENT -> SRC copied to OUT with one constant set
bake() { cp "$1" "$2" && edit "$2" "$3" "$4"; }

# fxblob SRC OUT -> SRC resolved under lib:prog:samples/e257
fxblob() { ( cd "$REPO" && chirality_blob_file "$ROOTS" "$1" ) >"$2" 2>/dev/null || { : >"$2"; say "fixture $1 did not resolve"; }; }

LINES="$S/lines"
mkdir -p "$S/elf" "$S/logs"
{ echo "cc $CC"; echo "tmp $S/elf"; echo "repo $REPO"; } >"$LINES"

# ---- the native fixtures ---------------------------------------------------------
fxblob "$FX/e257_f1_inner.prog" "$S/f1-inner.blob"
echo "fx f1-inner $S/f1-inner.blob" >>"$LINES"
bake "$FX/e257_f1.prog" "$S/f1.prog" '(def e257-inner Str "")' "(def e257-inner Str \"$S/elf/f1-inner\")"
fxblob "$S/f1.prog" "$S/f1.blob"
echo "fx f1 $S/f1.blob" >>"$LINES"
for f in f2 f3 f4 f5 f8; do
  fxblob "$FX/e257_$f.prog" "$S/$f.blob"
  echo "fx $f $S/$f.blob" >>"$LINES"
done

# ---- C10's logs -----------------------------------------------------------------
printf 'a line before\n%se257 C10\n\n' "$HOST_PREFIX" >"$S/logs/last.log"
printf 'a line before\nexit 99 with no reserved line\n' >"$S/logs/none.log"
{ echo "log last $S/logs/last.log"; echo "log none $S/logs/none.log"; } >>"$LINES"

# ---- the judges H1 to H6 and the fixtures over them ------------------------------
H1SRC="$FX/e257_h1.chiral"
H2SRC="$FX/e257_h2.chiral"
H3SRC="$FX/e257_h3.chiral"
H4SRC="$FX/e257_h4.chiral"
H5SRC="$FX/e257_h5.chiral"
H6SRC="$FX/e257_h6.chiral"

# same LIB SRC ENTRY NAME -> 0 when SRC's blob over LIB equals the live build's
same() { [ "$1" != "$REPO/lib" ] && cmp -s <(JB_LIB="$1" judge_blob "$2" "$3" 2>/dev/null) "$S/j-base/$4.blob"; }
# keep LIB SRC ENTRY NAME -> the blob kept beside the live build, for `same`
keep() { [ "$1" = "$REPO/lib" ] && JB_LIB="$1" judge_blob "$2" "$3" >"$S/j-base/$4.blob" 2>/dev/null; return 0; }

# jset LABEL LIB -> the six fields of a jset line, built under $S/j-LABEL
jset() {
  local lab="$1" lib="$2" d="$S/j-$1"
  mkdir -p "$d"
  if same "$lib" "$H1SRC" e257_h1-main h1; then H1="$S/j-base/h1"; else H1="$d/h1"; keep "$lib" "$H1SRC" e257_h1-main h1
    JB_LIB="$lib" judge_build "$H1SRC" e257_h1-main "$H1" || say "$lab: H1 did not build"; fi
  if same "$lib" "$H2SRC" e257_h2-main h2; then H2="$S/j-base/h2"; else H2="$d/h2"; keep "$lib" "$H2SRC" e257_h2-main h2
    JB_LIB="$lib" judge_build "$H2SRC" e257_h2-main "$H2" || say "$lab: H2 did not build"; fi
  if same "$lib" "$H3SRC" e257_h3-main h3; then H3="$S/j-base/h3"; else H3="$d/h3"; keep "$lib" "$H3SRC" e257_h3-main h3
    JB_LIB="$lib" judge_build "$H3SRC" e257_h3-main "$H3" || say "$lab: H3 did not build"; fi
  H4B="$d/e257_h4.chiral"
  bake "$H4SRC" "$H4B" '(def e257-h1 Str "")' "(def e257-h1 Str \"$H1\")"
  if same "$lib" "$H4B" e257_h4-main h4; then H4="$S/j-base/h4"; else H4="$d/h4"; keep "$lib" "$H4B" e257_h4-main h4
    JB_LIB="$lib" judge_build "$H4B" e257_h4-main "$H4" || say "$lab: H4 did not build"; fi
  if same "$lib" "$H5SRC" e257_h5-main h5; then H5="$S/j-base/h5"; else H5="$d/h5"; keep "$lib" "$H5SRC" e257_h5-main h5
    JB_LIB="$lib" judge_build "$H5SRC" e257_h5-main "$H5" || say "$lab: H5 did not build"; fi
  if same "$lib" "$H6SRC" e257_h6-main h6; then H6="$S/j-base/h6"; else H6="$d/h6"; keep "$lib" "$H6SRC" e257_h6-main h6
    JB_LIB="$lib" judge_build "$H6SRC" e257_h6-main "$H6" || say "$lab: H6 did not build"; fi
  bake "$FX/e257_f6.prog" "$d/f6.prog" '(def e257-h5 Str "")' "(def e257-h5 Str \"$H5\")"
  fxblob "$d/f6.prog" "$d/f6.blob"
  bake "$FX/e257_f7.prog" "$d/f7.prog" '(def e257-h6 Str "")' "(def e257-h6 Str \"$H6\")"
  fxblob "$d/f7.prog" "$d/f7.blob"
  JSET="$H1 $H2 $H3 $H4 $d/f6.blob $d/f7.blob"
}
mkdir -p "$S/j-base"
jset base "$REPO/lib"
echo "jset base $JSET" >>"$LINES"

# ---- the shell sets ---------------------------------------------------------------
# shset LABEL JUDGE RUNTESTS MUTANT -> the four fields of a shset line
shset() {
  local d="$S/sh-$1"
  mkdir -p "$d/work"
  cp "$2" "$d/judge.sh"; cp "$4" "$d/mutant.sh"
  printf '%s\n' "echo '${HOST_PREFIX}e257 C12'" 'exit 99' >"$d/e257-host.sh"
  printf '%s\n' 'exit 1' >"$d/e257-red.sh"
  SHSET="$2 $3 $4 $d"
}
shset base "$HERE/judge.sh" "$HERE/run-tests.sh" "$HERE/mutant.sh"
echo "shset base $SHSET" >>"$LINES"

# ---- the mutants ------------------------------------------------------------------
MUTS="$S/muts"; : >"$MUTS"
# scratch LABEL -> a fresh copy of lib/ at $S/lib-LABEL, a directory of its own
scratch() {
  rm -rf "$S/lib-$1"; cp -a "$REPO/lib" "$S/lib-$1"
  [ ! -L "$S/lib-$1" ] || { say "$1: the scratch lib/ is a symlink"; exit 2; }
}
# cmut LABEL STATUS -> a compiler from prog/compiler.prog over $S/lib-LABEL
cmut() {
  local name="$1" ok="$2" L="$S/lib-$1"
  rm -f "$S/$name"
  if [ "$ok" = 0 ]; then
    cp "$L/$SYS" "$S/$name.src"
    ( cd "$REPO" && chirality_blob_file "$L:$REPO/prog" prog/compiler.prog ) >"$S/$name.cblob" \
      && ( ulimit -s unlimited; "$CC" <"$S/$name.cblob" >"$S/$name" ) && [ -s "$S/$name" ] && chmod +x "$S/$name" \
      || { rm -f "$S/$name"; say "$name did not build"; }
  else
    cp "$REPO/lib/$SYS" "$S/$name.src"
  fi
  echo "mut $name c $S/$name $REPO/lib/$SYS $S/$name.src" >>"$MUTS"
  rm -rf "$L" "$S/$name.cblob"
}
# c LABEL DEF NEEDLE REPLACEMENT -> one native-library edit, one compiler
c() { scratch "$1"; edit_in "$S/lib-$1/$SYS" "$2" "$3" "$4"; cmut "$1" "$?"; }
# jmut LABEL MOD STATUS -> the H judges and F6, F7 over $S/lib-LABEL
jmut() {
  local name="$1" mod="$2" ok="$3" L="$S/lib-$1"
  if [ "$ok" = 0 ]; then cp "$L/$mod" "$S/$name.src"; else cp "$REPO/lib/$mod" "$S/$name.src"; fi
  jset "$name" "$L"
  echo "mut $name j $JSET $REPO/lib/$mod $S/$name.src" >>"$MUTS"
  rm -rf "$L"
}
# j LABEL MOD NEEDLE REPLACEMENT -> one judge-floor edit
j() { scratch "$1"; edit "$S/lib-$1/$2" "$3" "$4"; jmut "$1" "$2" "$?"; }
# s LABEL FILE NEEDLE REPLACEMENT -> one shell-file edit, its set
s() {
  local name="$1" f="$2" m="$S/$1-$2"
  cp "$HERE/$f" "$m"; edit "$m" "$3" "$4" || cp "$HERE/$f" "$m"
  local js="$HERE/judge.sh" rt="$HERE/run-tests.sh" mt="$HERE/mutant.sh"
  case "$f" in judge.sh) js="$m";; run-tests.sh) rt="$m";; mutant.sh) mt="$m";; esac
  shset "$name" "$js" "$rt" "$mt"
  echo "mut $name s $SHSET $HERE/$f $m" >>"$MUTS"
}

c MW nb-cg-remove-t '(t-seq (ti-const 15 16)' '(t-seq (ti-const 15 4095)'
scratch MN
edit_in "$S/lib-MN/$SYS" nb-rb-cg-t '(t-seq (ti-const 56 15)' '(t-seq (ti-const 56 14)' \
  && edit_in "$S/lib-MN/$SYS" nb-rb-cg-t '(t-seq (ti-const 61 7)' '(t-seq (ti-const 61 6)' \
  && edit_in "$S/lib-MN/$SYS" nb-rb-cg-t '(t-seq (ti-const 62 8083238356905720180)' '(t-seq (ti-const 62 3273683112394585193)' \
  && edit_in "$S/lib-MN/$SYS" nb-rb-cg-t '(t-seq (ti-call 78 "nb-bcat" (cons 75 (cons 73 nil)))' '(t-seq (ti-call 78 "nb-bcat" (cons 75 (cons 64 nil)))' \
  && edit_in "$S/lib-MN/$SYS" nb-rb-cg-t '(t-seq (ti-call 82 "nb-bcat" (cons 73 (cons 5 nil)))' '(t-seq (ti-call 82 "nb-bcat" (cons 64 (cons 5 nil)))'
cmut MN "$?"
c MI nb-rb-cg-t '(t-seq (ti-call 72 "nb-i64s" (cons 46 nil))' '(t-seq (ti-call 72 "nb-i64s" (cons 6 nil))'
c ME nb-cg-remove-t '(ti-tcase 10 false (cons (pair (pair 0 nil) (t-seq (ti-const 11 0)' '(ti-tcase 10 false (cons (pair (pair 0 nil) (t-seq (ti-const 11 2)'
c MX nb-sys-openat2-t '(t-seq (ti-const 10 1)' '(t-seq (ti-const 10 0)'
scratch MD
edit_in "$S/lib-MD/$SYS" nb-cg-remove-t '(ti-fn "nb-cg-remove" 4 140' '(ti-fn "nb-cg-remove" 4 142' \
  && edit_in "$S/lib-MD/$SYS" nb-cg-remove-t '(cons (pair (pair 1 nil) (ti-ret 38)) nil))' '(cons (pair (pair 1 nil) (t-seq (ti-const 140 8192) (t-seq (ti-prim 141 (op-add) 38 140) (ti-ret 141)))) nil))'
cmut MD "$?"
j MF "$GJ" '((some why) (host-stop GjRunR why))' '((some why) (gj-spawn-err e))'
j MP "$HS" '(exit A host-code)' '(exit A 0)'
j MO "$TF" '((some why) (case bld ((builder via) (host-stop ObsR why))))' '((some why) (ob-ended (re-refused e) bld))'
j MB "$GJ" '((exited code)   (gj-ran (ob-exit code) (ob-stdout out) (ob-stderr err)))' \
  '((exited code) (case (host-stopped? code out) (true (host-stop GjRunR (host-stopped-cause out))) (false (gj-ran (ob-exit code) (ob-stdout out) (ob-stderr err)))))'
j MH "$HS" '((se-noexec n)     (the (Maybe Str) none))' '((se-noexec n)     (the (Maybe Str) (some "e257 MH: se-noexec read as the host'"'"'s")))'
j MV "$GJ" '(true (host-stop GjRunR (host-stopped-cause b)))' '(true r)'
s MS1 judge.sh '  [ "$rc" = 99 ] || return 1' '  [ "$rc" = 99 ] || return 1; return 0'
s MS2 judge.sh '  local fail="$1" host="$2"' '  local fail="$1" host=0'
s MR run-tests.sh '    if host_stopped "$rc" "$log"; then host=$((host+1)); return 0; fi' '    :'
s MM mutant.sh '  elif host_stopped "$rc" "$log"; then printf '"'"'VOID'"'"'' '  elif false; then printf '"'"'VOID'"'"''
j MK "$GJ" '((ck-run f)  (gj-cg-fault f end out err))' \
  '((ck-run f)  (case end ((exited c2) (gj-ran (ob-exit c2) (ob-stdout out) (ob-stderr err))) ((signaled s2) (gj-signaled s2 out err)) (_ (gj-timed-out out err))))'
j MA "$GJ" '((ck-run f)  (gj-cg-fault f end out err))' '((ck-run f)  (host-stop GjRunR (str-cat "cgroup not removed: " (cg-fault-show f))))'
j MC "$GJ" '((ck-host n) (host-stop GjRunR (host-kept-cause n end)))' '((ck-host n) (gj-cg-fault (cf-errno n) end out err))'

# the judge, last
judge_build "$REPO/prog/gate-run-cgroup.chiral" gate-run-cgroup-main "$S/judge" \
  || { echo "  FAIL  the judge did not build"; echo "  run-cgroup: 0 passed, 1 failed"; exit 1; }
{ cat "$LINES" "$MUTS"; } | ( ulimit -s unlimited; "$S/judge" )
