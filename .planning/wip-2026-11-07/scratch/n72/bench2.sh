#!/usr/bin/env bash
# bench2.sh <runs> <elf>... : interleaved rounds, raw lines "<name> <real> <user>" to stdout
R=$1; shift; TIMEFORMAT='%R %U'
for e in "$@"; do (ulimit -s unlimited; "$e" >/dev/null 2>&1); done
for i in $(seq 1 $R); do for e in "$@"; do t=$( { time (ulimit -s unlimited; "$e" >/dev/null 2>&1); } 2>&1 ); echo "$(basename $e) $t"; done; done
