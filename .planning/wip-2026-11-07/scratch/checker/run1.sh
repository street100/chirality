#!/usr/bin/env bash
# run1.sh FILE -> prints exit code and diagnostic, one compile
f="$1"
out="$(cd /workspace/chirality && (ulimit -s unlimited; timeout 300 bin/chirality check "$f") 2>&1)"; rc=$?
printf '%s\t%s\t%s\n' "$(basename "$f")" "$rc" "$(printf '%s' "$out" | tr '\n' ' ' | head -c 400)"
