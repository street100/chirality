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
# A nested call execs COMMAND in place, on either of two signals:
# CHIRALITY_CONTAINED is set, or the caller's own cgroup, the 0:: line of
# /proc/self/cgroup, lies under a chirality-contain-* group. The second covers
# a child spawned with an empty environment, as E241's bounded run spawns a
# judge's children. The nested path exports the variable for its descendants.
# It is charged to the parent's cap and has no cap, admission, deadline or exit
# line of its own: no domain controller can be enabled below a group that
# holds a process (cgroup v2), so a suite's compiles are not counted twice.
#
# Several lanes run contained at once. Admission is a budget: this run's cap,
# plus what every other live contained group on the VM may still grow by (its
# cap less its current use), plus a reserve for the session, must fit in
# MemAvailable. When it does not, the run waits for another to end, up to -w
# seconds, then is refused with exit 125. A finished run's empty group is
# removed, never counted. Each lane sets its own cap, reserve and wait once in
# its environment (CHIRALITY_CONTAIN_MB, CHIRALITY_CONTAIN_RESERVE_MB,
# CHIRALITY_CONTAIN_WAIT) or per call; nothing here is reconfigured per lane.
# On the 8 GB VM (about 6.8 GB available) the 1024 MB reserve admits one suite
# at the 3072 default beside 1024 MB compiles, and that is intended: the
# judges' compile deadlines (gate-test-floor's 300 s) are calibrated for a
# machine running one suite. The 300 s reds of 2026-11-08 and PRB-223 were
# not compute time, since one fixture compile takes about 2.8 s: each child
# compile of a judge reached this script with an empty environment, lost the
# variable, and waited here for admission inside the judge's deadline. The
# cgroup signal above closes that.
# Where the cgroup or namespace cannot be made, the run is refused;
# CHIRALITY_UNCONTAINED=1 runs it bare, on the caller's say-so.

set -u
usage() {
  cat >&2 <<'U'
usage: tools/contain/contain.sh [-m MB] [-t SECONDS] [-r MB] [-w SECONDS] -- COMMAND [ARGS...]
  -m MB       memory cap for this run         (default CHIRALITY_CONTAIN_MB, else 3072)
  -t SECONDS  kill the run after this long    (default none)
  -r MB       reserve kept free for the session, outside every cap
                                              (default CHIRALITY_CONTAIN_RESERVE_MB, else 1024)
  -w SECONDS  wait this long for the cap to fit beside the other contained runs
              before refusing with exit 125   (default CHIRALITY_CONTAIN_WAIT, else 1800)
U
  exit 2
}
MEM="${CHIRALITY_CONTAIN_MB:-}"; TMO=""
RESERVE="${CHIRALITY_CONTAIN_RESERVE_MB:-1024}"; WAIT="${CHIRALITY_CONTAIN_WAIT:-1800}"
while getopts "m:t:r:w:" o; do
  case "$o" in m) MEM="$OPTARG" ;; t) TMO="$OPTARG" ;; r) RESERVE="$OPTARG" ;; w) WAIT="$OPTARG" ;; *) usage ;; esac
done
shift $((OPTIND-1))
[ "${1:-}" = "--" ] && shift
[ $# -ge 1 ] || usage

[ -n "${CHIRALITY_CONTAINED:-}" ] && exec "$@"
case "$(sed -n 's/^0:://p' /proc/self/cgroup 2>/dev/null)" in */chirality-contain-*) export CHIRALITY_CONTAINED=1; exec "$@" ;; esac

refuse() {
  if [ -n "${CHIRALITY_UNCONTAINED:-}" ]; then
    echo "contain.sh: $1; running UNCONTAINED on CHIRALITY_UNCONTAINED=1" >&2
    exec "$@"
  fi
  echo "contain.sh: $1; refusing to run uncontained (CHIRALITY_UNCONTAINED=1 overrides)" >&2
  exit 125
}

# The groups go under the cgroup root, or under CHIRALITY_CONTAIN_CGROUP: a
# subtree delegated to an unprivileged user, as on shredtower
# (tools/contain/shredtower-cgroup.sh, used by tools/contain/remote.sh).
CG="${CHIRALITY_CONTAIN_CGROUP:-/sys/fs/cgroup}"
grep -qw memory "$CG/cgroup.controllers" 2>/dev/null || refuse "no cgroup v2 memory controller at $CG"
command -v unshare >/dev/null && command -v setsid >/dev/null || refuse "unshare or setsid missing"
grep -qw memory "$CG/cgroup.subtree_control" || echo "+memory" > "$CG/cgroup.subtree_control" 2>/dev/null \
  || refuse "cannot enable the memory controller below $CG"
grep -qw pids "$CG/cgroup.controllers" && ! grep -qw pids "$CG/cgroup.subtree_control" \
  && echo "+pids" > "$CG/cgroup.subtree_control" 2>/dev/null

[ -z "$MEM" ] && MEM=3072
# Admission: the budget described in the header, waited for, then refused.
headroom() {
  local avail others o omax ocur room
  avail=$(awk '/^MemAvailable:/{print int($2/1024)}' /proc/meminfo)
  others=0
  for o in "$CG"/chirality-contain-*; do
    [ -d "$o" ] || continue
    if grep -q '^populated 0' "$o/cgroup.events" 2>/dev/null; then
      find "$o" -mindepth 1 -depth -type d -exec rmdir {} + 2>/dev/null; rmdir "$o" 2>/dev/null; continue
    fi
    omax=$(cat "$o/memory.max" 2>/dev/null); ocur=$(cat "$o/memory.current" 2>/dev/null || echo 0)
    case "$omax" in ''|max) continue ;; esac
    room=$(( (omax - ocur) / 1048576 )); [ "$room" -gt 0 ] && others=$(( others + room ))
  done
  echo "$(( avail - others )) $avail $others"
}
waited=0
while :; do
  read -r fit avail others <<<"$(headroom)"
  [ "$fit" -ge $(( MEM + RESERVE )) ] && break
  [ "$waited" -lt "$WAIT" ] || refuse "only ${avail} MB available with ${others} MB still claimable by other contained runs, under the ${MEM} MB cap plus the ${RESERVE} MB reserve, after waiting ${waited}s"
  [ "$waited" -eq 0 ] && echo "contain.sh: waiting for ${MEM} MB to fit beside other contained runs (${others} MB claimable, ${avail} MB available), up to ${WAIT}s" >&2
  sleep 15; waited=$(( waited + 15 ))
done

G="$CG/chirality-contain-$$"
mkdir "$G" 2>/dev/null || refuse "cannot make $G"
cleanup() {
  [ -f "$G/cgroup.kill" ] && echo 1 > "$G/cgroup.kill" 2>/dev/null
  for _ in $(seq 1 50); do
    grep -q '^populated 0' "$G/cgroup.events" 2>/dev/null && break
    sleep 0.2
  done
  # a gate's own runner may leave cgroups inside this one: deepest first
  find "$G" -mindepth 1 -depth -type d -exec rmdir {} + 2>/dev/null
  rmdir "$G" 2>/dev/null || echo "contain.sh: could not remove $G; the next run removes it once empty" >&2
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
