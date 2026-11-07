#!/usr/bin/env bash
# bench.sh <elf> : 2 warm-ups, 11 timed runs; prints min med max real, and min user, min sys
e=$1; TIMEFORMAT='%R %U %S'
for _ in 1 2; do (ulimit -s unlimited; "$e" >/dev/null 2>&1); done
for _ in $(seq 1 11); do { time (ulimit -s unlimited; "$e" >/dev/null 2>&1); } 2>&1; done | sort -g | awk '{r[NR]=$1; u[NR]=$2; s[NR]=$3} END{printf "real %.3f/%.3f/%.3f\n", r[1], r[6], r[11]}'
