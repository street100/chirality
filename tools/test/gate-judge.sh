#!/usr/bin/env bash
# gate-judge.sh -- the judge floor's own phase (E208 step 3), suite phase 41.
#
# The front end of a native gate: it builds and judges nothing itself. Every
# verdict is a row of tools/test/samples/e208_floor_judge.chiral, built with
# the promoted binary through tools/test/judge.sh's `judge_build` and run as
# this file's last command, its inputs handed on stdin as `<key> <path>` lines.
# The rows and the mutants are listed in the judge's header. What is here:
#
#   - the probes, built with $CC as every probe is: e208_probe.prog, a copy
#     printing one byte more (F3), a copy exiting 8 (F4), e208_probe_streams.prog;
#   - G-P: the judge built through judge_build with the three compiler
#     variables poisoned, and M-P: the same call against a judge.sh copy whose
#     compiler line reads the candidate variable, which must build nothing;
#   - E208 step 4's table rows D1-D5: the fixture table samples/e208_table.txt
#     and the live run-tests.sh, handed in as `table-fixture` and `table`;
#   - the mutant judges M-F, M-S, M-H, M-E, M-D and M-D2, each built from a scratch lib/
#     with one edit, and M-T, a scratch copy of the judge whose F6 deadline is
#     dl-unbounded. A mutant judge cannot read stdin (its parent read it to
#     EOF), so each is a copy of the judge with the probe lines written into its
#     `e208-baked` constant.
#
# Each edit is refused unless its needle occurs exactly once and the file
# changed (tools/test/keccak-p.sh:30-33). No `timeout` and no stderr file: every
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

S="$(mktemp -d)"
trap 'rm -rf "$S"' EXIT
JUDGE="$HERE/samples/e208_floor_judge.chiral"
ENTRY="e208_floor_judge-main"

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

# probe SRC OUT -> a probe ELF built with $CC
probe() {
  rm -f "$2"
  ( cd "$REPO" && chirality_blob_file "$REPO/lib:$REPO/prog" "$1" ) >"$S/p.blob" || return 1
  ( ulimit -s unlimited; "$CC" <"$S/p.blob" >"$2" ) || { rm -f "$2"; return 1; }
  [ -s "$2" ] && chmod +x "$2"
}

cp "$HERE/samples/e208_probe.prog" "$S/probe_long.prog"
cp "$HERE/samples/e208_probe.prog" "$S/probe_code.prog"
probe "$HERE/samples/e208_probe.prog" "$S/probe" || say "e208_probe.prog did not build"
edit "$S/probe_long.prog" '(put "e208 probe\n")' '(put "e208 probe!\n")' \
  && { probe "$S/probe_long.prog" "$S/probe_long" || say "the one-byte-longer probe did not build"; }
edit "$S/probe_code.prog" '"e208 probe\n") 7)' '"e208 probe\n") 8)' \
  && { probe "$S/probe_code.prog" "$S/probe_code" || say "the exit-8 probe did not build"; }
probe "$HERE/samples/e208_probe_streams.prog" "$S/streams" || say "e208_probe_streams.prog did not build"

# the lines every judge reads; a missing ELF is handed in as a path that fails
LINES="probe $S/probe
probe-long $S/probe_long
probe-code $S/probe_code
streams $S/streams
table-fixture $HERE/samples/e208_table.txt
table $HERE/run-tests.sh"
BAKED="${LINES//$'\n'/\\n}"

# baked NAME -> a copy of the judge reading LINES and its own scratch path
baked() {
  cp "$JUDGE" "$S/$1.chiral"
  edit "$S/$1.chiral" '(def e208-baked Str "")' "(def e208-baked Str \"$BAKED\\nscratch $S/$1.e6\\n\")"
}

# mutlib NAME FILE NEEDLE REPLACEMENT -> a scratch lib/ with one edit, and the
# baked judge built over it
mutlib() {
  local name="$1"
  rm -rf "$S/lib-$name"; cp -a "$REPO/lib" "$S/lib-$name"
  [ -L "$S/lib-$name" ] && { say "$name: the scratch lib/ is a symlink"; return 1; }
  edit "$S/lib-$name/$2" "$3" "$4" || return 1
  baked "$name" || return 1
  JB_LIB="$S/lib-$name" judge_build "$S/$name.chiral" "$ENTRY" "$S/$name" || say "$name did not build"
  rm -rf "$S/lib-$name"
}

# G-P and M-P: the compiler variables poisoned around judge_build
baked gp && ( export CHIRALITY_COMPILE=/bin/false CHIRALITY_MUTANT_BASE=/bin/false CC=/bin/false
  judge_build "$S/gp.chiral" "$ENTRY" "$S/gp" ) || say "G-P did not build"
# M-P's path is handed in only when its edit applied, so a refused edit reads
# red and never as a build that failed.
MP=""
cp "$HERE/judge.sh" "$S/judge-mp.sh"
edit "$S/judge-mp.sh" '"$JB_REPO/bin/chirality-bin" >"$out.new"' '"${CHIRALITY_COMPILE:-$JB_REPO/bin/chirality-bin}" >"$out.new"' \
  && { MP="$S/mp"
       ( export CHIRALITY_COMPILE=/bin/false CHIRALITY_MUTANT_BASE=/bin/false CC=/bin/false JB_REPO="$REPO"
         . "$S/judge-mp.sh"; judge_build "$S/gp.chiral" "$ENTRY" "$MP" ) && say "M-P built an ELF"; }

mutlib mut-f evidence/expect.chiral \
  '((ob-stdout w) (case got ((ob-stdout g) (case (bytes=? w g) (true (ck-pass)) (false (ck-fail got want))))' \
  '((ob-stdout w) (case got ((ob-stdout g) (ck-pass))'
mutlib mut-s evidence/gate-judge.chiral \
  '(gj-ran (ob-exit code) (ob-stdout out) (ob-stderr err))' \
  '(gj-ran (ob-exit code) (ob-stdout err) (ob-stderr out))'
mutlib mut-h evidence/expect.chiral \
  '(false (ck-fail got (ob-bytes needle)))' '(false (ck-pass))'
mutlib mut-e evidence/gate-judge.chiral \
  '(false (ed-repeated needle k))' \
  '(false (gj-edit-go (str-replace text needle repl) rest))'
mutlib mut-d evidence/dispatch-table.chiral '(case (=i rp 0)' '(case (<=i 0 rp)'
mutlib mut-d2 evidence/dispatch-table.chiral '(case (=i dk 0)' '(case (<=i 0 dk)'
baked mut-t && edit "$S/mut-t.chiral" '(def e208-f6-deadline Deadline (dl-ms 500))' '(def e208-f6-deadline Deadline dl-unbounded)' \
  && { judge_build "$S/mut-t.chiral" "$ENTRY" "$S/mut-t" || say "mut-t did not build"; }

# the judge, last
judge_build "$JUDGE" "$ENTRY" "$S/judge" || { echo "  FAIL  the fixture judge did not build"; echo "  gate-judge: 0 passed, 1 failed"; exit 1; }
printf '%s\nscratch %s\nmode full\ngp %s\nmp %s\nmut-f %s\nmut-t %s\nmut-s %s\nmut-h %s\nmut-e %s\nmut-d %s\nmut-d2 %s\n' \
  "$LINES" "$S/e6" "$S/gp" "$MP" "$S/mut-f" "$S/mut-t" "$S/mut-s" "$S/mut-h" "$S/mut-e" "$S/mut-d" "$S/mut-d2" \
  | ( ulimit -s unlimited; "$S/judge" )
