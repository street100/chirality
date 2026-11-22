#!/usr/bin/env bash
# remote.sh -- run one contained command on shredtower, on a committed tree.
#
#   tools/contain/remote.sh [-m MB] [-t SECONDS] [-n NAME] [-c REF] [-o PATH]... -- COMMAND [ARGS...]
#
# Builds do not run on the sandbox VM (author, 2026-11-22: "Dont build on the
# vm? wrap on shredtower"). The VM has 3.9 GB and contain.sh admits nothing
# at its 3072 MB cap there. shredtower (x86_64, 16 cores, 63 GB) is reached
# over tailnet SSH as the unprivileged user shea (/kb/systems/jump-host.md).
#
# What runs: the tree at REF (default HEAD), pushed to a bare repository on
# shredtower and checked out fresh under ~/chirality-builds/NAME. Only
# committed state travels, so commit (a WIP commit on a worktree branch is
# fine) before calling. COMMAND runs from the checkout's root.
#
# How it is contained. shea cannot make a cgroup on shredtower (its cgroup is
# root's), so contain.sh's cgroup cap is not available there. COMMAND gets:
#   - a user and pid namespace of its own (unshare -Urpf): kill(-1) reaches
#     only its own tree;
#   - a new session, stdin from /dev/null, no controlling terminal;
#   - a memory cap on the whole tree's resident set, held by a watchdog that
#     sums every descendant's RSS each 100 ms and kills the namespace past
#     the cap (exit 137). An address-space cap cannot serve: the runtime
#     reserves 64 GiB of PROT_NONE address at start
#     (lib/lowering/compile-emit.chiral:60), so RLIMIT_AS refuses every run;
#   - CHIRALITY_CONTAINED=1, so a nested contain.sh execs in place;
#   - the -t deadline, when given.
# The difference from contain.sh: the cap is polled, not the kernel's, so a
# run can pass it by what it allocates in 100 ms before the kill. shredtower
# has about 49 GB free and the session does not run there, so that lag cannot
# take the session or the host down; the cap catches the runaway.
#
# One line reports the exit code, the tree's resident peak as sampled, and the
# cap. -o PATH copies PATH (relative to the checkout) back
# into the local directory given by CHIRALITY_REMOTE_OUT (default
# ./remote-out/NAME), once per -o.

set -u
usage() {
  cat >&2 <<'U'
usage: tools/contain/remote.sh [-m MB] [-t SECONDS] [-n NAME] [-c REF] [-o PATH]... -- COMMAND [ARGS...]
  -m MB       resident cap on the whole run    (default CHIRALITY_CONTAIN_MB, else 3072)
  -t SECONDS  kill the run after this long   (default none)
  -n NAME     checkout name on shredtower    (default the REF's short hash)
  -c REF      committed tree to run          (default HEAD)
  -o PATH     copy PATH back after the run; repeatable
U
  exit 2
}
HOST="${CHIRALITY_REMOTE_HOST:-shea@100.64.0.5}"
MEM="${CHIRALITY_CONTAIN_MB:-3072}"; TMO=""; NAME=""; REF="HEAD"; OUTS=()
while getopts "m:t:n:c:o:" o; do
  case "$o" in m) MEM="$OPTARG" ;; t) TMO="$OPTARG" ;; n) NAME="$OPTARG" ;; c) REF="$OPTARG" ;; o) OUTS+=("$OPTARG") ;; *) usage ;; esac
done
shift $((OPTIND-1))
[ "${1:-}" = "--" ] && shift
[ $# -ge 1 ] || usage

SHA=$(git rev-parse --verify "$REF^{commit}") || { echo "remote.sh: no commit at $REF" >&2; exit 2; }
NAME="${NAME:-${SHA:0:8}}"
case "$NAME" in *[!A-Za-z0-9._-]*|"") echo "remote.sh: bad name $NAME" >&2; exit 2 ;; esac
SSH=(ssh -o BatchMode=yes -o ConnectTimeout=15 "$HOST")

"${SSH[@]}" 'mkdir -p chirality-builds && { [ -d chirality-builds/repo.git ] || git init -q --bare chirality-builds/repo.git; }' \
  || { echo "remote.sh: cannot reach $HOST" >&2; exit 125; }
git push -q --force "ssh://$HOST/~/chirality-builds/repo.git" "$SHA:refs/heads/run-$NAME" \
  || { echo "remote.sh: push of $SHA failed" >&2; exit 125; }

# The command, quoted once for the remote shell.
CMD=$(printf '%q ' "$@")
"${SSH[@]}" bash -s -- "$NAME" "$SHA" "$MEM" "${TMO:-0}" <<REMOTE
set -u
name=\$1 sha=\$2 mem=\$3 tmo=\$4
dir=~/chirality-builds/\$name
rm -rf "\$dir" && mkdir -p "\$dir" || exit 125
git -C ~/chirality-builds/repo.git archive "\$sha" | tar -xf - -C "\$dir" || exit 125
cd "\$dir"
python3 - "\$mem" "\$tmo" $CMD <<'PY'
import os, signal, subprocess, sys, time
mem, tmo, cmd = int(sys.argv[1]), int(sys.argv[2]), sys.argv[3:]
cap, page = mem * 1048576, os.sysconf("SC_PAGE_SIZE")
env = dict(os.environ, CHIRALITY_CONTAINED="1")
p = subprocess.Popen(["unshare", "-Urpf", "--mount-proc", "--kill-child"] + cmd,
                     stdin=subprocess.DEVNULL, env=env, start_new_session=True)
def tree_rss():
    kids, rss = {}, {}
    for d in os.listdir("/proc"):
        if not d.isdigit(): continue
        try:
            st = open(f"/proc/{d}/stat").read()
            kids.setdefault(int(st[st.rindex(")") + 2:].split()[1]), []).append(int(d))
            rss[int(d)] = int(open(f"/proc/{d}/statm").read().split()[1]) * page
        except (OSError, ValueError, IndexError):
            pass
    total, todo = 0, [p.pid]
    while todo:
        q = todo.pop(); total += rss.get(q, 0); todo += kids.get(q, [])
    return total
peak, why, t0 = 0, "", time.time()
while p.poll() is None:
    r = tree_rss(); peak = max(peak, r)
    if r > cap: why = "cap"
    elif tmo and time.time() - t0 > tmo: why = "deadline"
    if why:
        os.killpg(p.pid, signal.SIGKILL); p.wait(); break
    time.sleep(0.1)
rc = {"cap": 137, "deadline": 124}.get(why, p.returncode)
if rc < 0: rc = 128 - rc
print(f"remote.sh: rc={rc} peak={peak // 1048576}MB cap={mem}MB{' HIT, run killed' if why == 'cap' else ''}{' deadline' if why == 'deadline' else ''}, on shredtower", file=sys.stderr)
sys.exit(rc)
PY
REMOTE
rc=$?

if [ ${#OUTS[@]} -gt 0 ]; then
  out="${CHIRALITY_REMOTE_OUT:-./remote-out/$NAME}"
  mkdir -p "$out"
  for p in "${OUTS[@]}"; do
    "${SSH[@]}" "cat ~/chirality-builds/$NAME/$(printf '%q' "$p")" > "$out/$(basename "$p")" \
      || echo "remote.sh: could not copy back $p" >&2
  done
fi
exit "$rc"
