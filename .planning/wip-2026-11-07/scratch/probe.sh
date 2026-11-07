#!/usr/bin/env bash
# probe.sh FILE... : compile each root, run it if it compiled, print one line each
CHIR=/workspace/chirality/bin/chirality
for f in "$@"; do
  d="$(dirname "$f")"; b="$(basename "$f" .chiral)"
  out="$(ORIG_DIR="$d" "$CHIR" compile "$f" -o "$d/$b.elf" 2>&1)"; rc=$?
  if [ $rc -ne 0 ]; then
    printf '%-28s REFUSED(%s): %s\n' "$b" "$rc" "$(printf '%s' "$out" | grep -v '^chirality compile: failed' | tr '\n' ' ' | head -c 220)"
  else
    po="$(cd "$d" && timeout 10 "$d/$b.elf" 2>&1 | head -c 200 | tr '\n' ' ')"; pr=${PIPESTATUS[0]}
    pr=$(cd "$d"; timeout 10 "$d/$b.elf" >/dev/null 2>&1; echo $?)
    printf '%-28s ADMITTED run-exit=%s out=[%s]\n' "$b" "$pr" "$po"
  fi
done
