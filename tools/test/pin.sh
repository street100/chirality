#!/usr/bin/env bash
# pin.sh -- the pin reader and its SHA-256 (E248), suite phase 50.
#
# The front end of a native gate: it builds and judges nothing itself. Every
# verdict is a row of prog/gate-pin.chiral, built with the promoted binary
# through tools/test/judge.sh's `judge_build` and run as this file's last
# command, its inputs handed on stdin as `<key> <value>` lines. The rows and the
# mutants are listed in the judge's header
# (docs/elements/specs/E248-pin-reader-sha-256-that-SPEC.md §3 step 1, §4).
# What is here:
#
#   - the probe tools/test/samples/e248_text_probe.chiral, a scratch copy with
#     the pin directory written into its `e248-src` def (a child gets no argv),
#     built with $CC against lib/: it imports evidence/pin-text, prints, and
#     asserts nothing;
#   - the eight module mutants of SPEC §3 step 1, each the probe built over a
#     scratch lib/ with one edit, handed in with the base source and the edited
#     source, so the judge refuses a mutant whose edit changed nothing.
#
# The probe builder resolves ${JB_LIB:-$REPO/lib}, where phase 41's `probe`
# hard-codes $REPO/lib (tools/test/gate-judge.sh:59), so a mutant probe reads
# its scratch tree, and every mutant resolve runs with CHIRALITY_NO_CACHE=1,
# since the resolve cache is per shell and stale once a tree is mutated
# (bin/chirality-resolve.sh:80-82). Each edit is refused unless its needle
# occurs exactly once and the file changed (tools/test/gate-judge.sh's `edit`).
# No `timeout`, no stderr file and no sha256sum: every deadline is the judge's,
# through gj-run (records/author-calls.md:546, :547).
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
PROBE="$HERE/samples/e248_text_probe.chiral"
SRC="$REPO/.planning/sources"
MOD=evidence/pin-text.chiral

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

# the probe source with the pin directory written in
cp "$PROBE" "$S/probe-src.chiral"
edit "$S/probe-src.chiral" '(def e248-src Str "")' "(def e248-src Str \"$SRC\")" || say "the probe's pin directory could not be written"

# probe OUT -> the probe ELF built with $CC over ${JB_LIB:-$REPO/lib}, its
# record file OUT.recs written into its source, which the judge reads after
# running it
probe() {
  rm -f "$1" "$1.recs"
  cp "$S/probe-src.chiral" "$1.chiral"
  edit "$1.chiral" '(def e248-out Str "")' "(def e248-out Str \"$1.recs\")" || return 1
  ( cd "$REPO" && chirality_blob_file "${JB_LIB:-$REPO/lib}:$REPO/prog" "$1.chiral" ) >"$S/p.blob" || return 1
  ( ulimit -s unlimited; "$CC" <"$S/p.blob" >"$1" ) || { rm -f "$1"; return 1; }
  [ -s "$1" ] && chmod +x "$1"
}

probe "$S/probe" || say "the probe did not build"

# mutant LABEL NEEDLE REPLACEMENT -> a `mut` line: the probe built over a scratch
# lib/ whose evidence/pin-text.chiral carries one edit, the base source, and a
# copy of the edited source. A refused edit hands in the base as its own mutant
# source, which the judge reads red.
MUTS=""
mutant() {
  local name="$1"
  rm -rf "$S/lib-$name"; cp -a "$REPO/lib" "$S/lib-$name"
  [ -L "$S/lib-$name" ] && { say "$name: the scratch lib/ is a symlink"; return 1; }
  if edit "$S/lib-$name/$MOD" "$2" "$3"; then
    cp "$S/lib-$name/$MOD" "$S/$name.src"
    JB_LIB="$S/lib-$name" CHIRALITY_NO_CACHE=1 probe "$S/$name" || say "$name did not build"
  else
    cp "$REPO/lib/$MOD" "$S/$name.src"
  fi
  MUTS="${MUTS}mut $name $S/$name $REPO/lib/$MOD $S/$name.src
"
  rm -rf "$S/lib-$name"
}

mutant M-CR    '(true (- j 1)) (false j)'            '(true j) (false j)'
mutant M-HEX   '(- d 87)'                            '(- d 97)'
mutant M-KIV   '(pt-strided b k 0 3 32 m)'           '(pt-strided b k 0 4 32 m)'
mutant M-DUMP  '(pt-strided b k 5 3 32 m)'           '(pt-strided b k 6 3 32 m)'
mutant M-COLON '(pt-strided b k 0 3 58'              '(pt-strided b k 0 2 58'
mutant M-TICK  '(pt-run-go b (+ p 1) q'              '(pt-run-go b (+ p 2) q'
mutant M-REC   '(str-sub m 6 (str-len m))'           '(str-sub m 7 (str-len m))'
mutant M-ESC   '(pt-esc-ok b (+ i 4) q)'             '(pt-esc-ok b (+ i 5) q)'

# the judge, last
judge_build "$REPO/prog/gate-pin.chiral" gate-pin-main "$S/judge" \
  || { echo "  FAIL  the judge did not build"; echo "  pin: 0 passed, 1 failed"; exit 1; }
printf 'probe %s\nsrc %s\nmode full\n%s' "$S/probe" "$SRC" "$MUTS" \
  | ( ulimit -s unlimited; "$S/judge" )
