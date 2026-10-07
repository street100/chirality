#!/usr/bin/env bash
# judge.sh -- builds a native judge with the promoted binary (E208 §1).
#
# not-a-phase: a sourceable library: builds a native judge with the promoted binary, and judges nothing
#
# A judge is a raw entry module: a .chiral whose source imports
# evidence/gate-judge and whose entry is a def named <basename>-main
# (records/author-calls.md:698). Every judge in the tree is built through
# `judge_build` below, so the builder rule has one site.
#
#   judge_blob <root.chiral> <entry>
#     the root resolved under lib, prog and tools/test/census, then the alias
#     that names <entry> as compile-main, the composition bin/chirality makes
#     for `--entry` (bin/chirality:91-97).
#
#   judge_build <root.chiral> <entry> <out>
#     that blob piped into the promoted binary, bin/chirality-bin, under
#     `ulimit -s unlimited`; <out> is written only when the ELF is non-empty,
#     and is removed first, so a failed build leaves no file behind.
#
# It calls the promoted binary directly and never the bin/chirality front end,
# whose :56 compiles with the candidate compiler whenever that variable is set:
# a judge built through `chirality compile` inside a mutant run would be built
# by the mutant. Neither function reads the candidate-compiler variable, the
# mutant-base variable or the suite's compiler variable.
#
# JB_REPO is the tree (default: two directories up from this file). JB_LIB
# replaces the lib root, for a judge built over a scratch lib/ copy (a floor
# mutant, tools/test/gate-judge.sh).

JB_REPO="${JB_REPO:-$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)}"
# shellcheck disable=SC1091
. "$JB_REPO/bin/chirality-resolve.sh"

judge_blob() {
  local root="$1" entry="$2"
  ( cd "$JB_REPO" && chirality_blob_file "${JB_LIB:-$JB_REPO/lib}:$JB_REPO/prog:$JB_REPO/tools/test/census" "$root" ) || return 1
  printf '(def compile-main (=> I64 I64) (lam (chirality-entry-arg) (%s chirality-entry-arg)))\n' "$entry"
}

judge_build() {
  local root="$1" entry="$2" out="$3" st
  rm -f "$out" "$out.new"
  judge_blob "$root" "$entry" | ( ulimit -s unlimited; "$JB_REPO/bin/chirality-bin" >"$out.new" )
  st="${PIPESTATUS[0]}${PIPESTATUS[1]}"
  [ "$st" = "00" ] && [ -s "$out.new" ] || { rm -f "$out.new"; return 1; }
  chmod +x "$out.new" && mv -f "$out.new" "$out"
}
