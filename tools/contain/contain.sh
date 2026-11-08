#!/usr/bin/env bash
# contain.sh -- run one command where it cannot take the sandbox down.
#
#   tools/contain/contain.sh [-m MB] [-t SECONDS] -- COMMAND [ARGS...]
#
# The sandbox is an 8 GB microVM with no swap, and every process in it,
# Claude Code included, sits in the root cgroup and one pid namespace. Two
# things a test can do there end the session, and a session killed with
# SIGKILL leaves the author's terminal in the keyboard modes Claude Code had
# set (2026-11-06, twice on 2026-11-07):
#
#   1. Allocate past the VM's memory. The arena never frees
#      (records/author-calls.md:749), so a long loop grows until the kernel's
#      OOM killer picks the largest process, which is Claude Code.
#   2. Signal pid -1 or 0. As root, kill(-1) reaches every process in the VM.
#
# So COMMAND runs in a cgroup of its own under a memory cap (the OOM kill
# lands inside it), in a pid namespace of its own (kill(-1) reaches only its
# own tree), in a new session with no controlling terminal and stdin from
# /dev/null (nothing it runs can write modes to the author's tty). On exit the
# cgroup is killed and removed and one line reports the exit code, the peak,
# the cap and any OOM kill.
#
# The cap defaults to 3072 MB. The largest phase measured is Phase 61 at
# 2227 MB (2026-11-08, its native judge runs every row in one process and the
# arena never frees); 2048 MB killed it. A cap sized off the guest's free
# memory let G9 grow to about 6 GB on 2026-11-07 and the VM died with the
# session inside it, cap or no cap.
# Inside a contained run CHIRALITY_CONTAINED is set and a nested call execs
# COMMAND directly. The cap plus 1536 MB for the session must fit in what is
# available after every other contained run on the VM has grown to its own
# cap; otherwise the run is refused rather than queued, and the caller retries. Where the cgroup or namespace cannot be made, the run is
# refused; CHIRALITY_UNCONTAINED=1 runs it bare, on the caller's say-so.

set -u
usage() { echo "usage: tools/contain/contain.sh [-m MB] [-t SECONDS] -- COMMAND [ARGS...]" >&2; exit 2; }
MEM=""; TMO=""
while getopts "m:t:" o; do
  case "$o" in m) MEM="$OPTARG" ;; t) TMO="$OPTARG" ;; *) usage ;; esac
done
shift $((OPTIND-1))
[ "${1:-}" = "--" ] && shift
[ $# -ge 1 ] || usage

[ -n "${CHIRALITY_CONTAINED:-}" ] && exec "$@"

refuse() {
  if [ -n "${CHIRALITY_UNCONTAINED:-}" ]; then
    echo "contain.sh: $1; running UNCONTAINED on CHIRALITY_UNCONTAINED=1" >&2
    exec "$@"
  fi
  echo "contain.sh: $1; refusing to run uncontained (CHIRALITY_UNCONTAINED=1 overrides)" >&2
  exit 125
}

CG=/sys/fs/cgroup
grep -qw memory "$CG/cgroup.controllers" 2>/dev/null || refuse "no cgroup v2 memory controller at $CG"
command -v unshare >/dev/null && command -v setsid >/dev/null || refuse "unshare or setsid missing"
grep -qw memory "$CG/cgroup.subtree_control" || echo "+memory" > "$CG/cgroup.subtree_control" 2>/dev/null \
  || refuse "cannot enable the memory controller below $CG"
grep -qw pids "$CG/cgroup.controllers" && ! grep -qw pids "$CG/cgroup.subtree_control" \
  && echo "+pids" > "$CG/cgroup.subtree_control" 2>/dev/null

[ -z "$MEM" ] && MEM=3072
# The check runs for an explicit -m too, and it counts the other contained
# runs on this VM (other sessions included): each may still grow by its cap
# less its current use, and two 2048 MB runs that both passed a check taken
# at their own start can together take the 1536 MB the session needs.
avail=$(awk '/^MemAvailable:/{print int($2/1024)}' /proc/meminfo)
others=0
for o in "$CG"/chirality-contain-*; do
  [ -d "$o" ] || continue
  omax=$(cat "$o/memory.max" 2>/dev/null); ocur=$(cat "$o/memory.current" 2>/dev/null || echo 0)
  case "$omax" in ''|max) continue ;; esac
  room=$(( (omax - ocur) / 1048576 )); [ "$room" -gt 0 ] && others=$(( others + room ))
done
[ $(( avail - others )) -ge $(( MEM + 1536 )) ] || refuse "only ${avail} MB available with ${others} MB still claimable by other contained runs, under the ${MEM} MB cap plus 1536 MB for the session"

G="$CG/chirality-contain-$$"
mkdir "$G" 2>/dev/null || refuse "cannot make $G"
cleanup() {
  [ -f "$G/cgroup.kill" ] && echo 1 > "$G/cgroup.kill" 2>/dev/null
  for _ in 1 2 3 4 5 6 7 8 9 10; do
    grep -q '^populated 0' "$G/cgroup.events" 2>/dev/null && break
    sleep 0.2
  done
  # a gate's own runner may leave cgroups inside this one: deepest first
  find "$G" -mindepth 1 -depth -type d -exec rmdir {} + 2>/dev/null
  rmdir "$G" 2>/dev/null || echo "contain.sh: could not remove $G" >&2
}
trap cleanup EXIT
trap 'exit 130' INT TERM
echo "${MEM}M" > "$G/memory.max"
echo 0 > "$G/memory.swap.max" 2>/dev/null
[ -f "$G/pids.max" ] && echo 8192 > "$G/pids.max"

CHIRALITY_CONTAINED=1 bash -c 'echo $$ > "$1/cgroup.procs" || exit 125; shift; exec "$@"' _ "$G" \
  ${TMO:+timeout --kill-after=10 "$TMO"} \
  unshare --pid --fork --mount-proc --kill-child setsid --wait "$@" </dev/null
rc=$?

peak=$(( $(cat "$G/memory.peak" 2>/dev/null || echo 0) / 1048576 ))
oom=$(awk '/^oom_kill /{print $2}' "$G/memory.events" 2>/dev/null)
echo "contain.sh: rc=$rc peak=${peak}MB cap=${MEM}MB oom_kill=${oom:-0}" >&2
if [ "${oom:-0}" -gt 0 ]; then
  echo "contain.sh: the run hit its ${MEM} MB cap and the kernel killed inside it; the session was not touched" >&2
  exit 137
fi
exit "$rc"
