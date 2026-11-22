#!/usr/bin/env bash
# remote.sh -- run one contained command on shredtower, on a committed tree.
#
#   tools/contain/remote.sh [-m MB] [-t SECONDS] [-n NAME] [-c REF | -w] [-o PATH]... -- COMMAND [ARGS...]
#
# Builds do not run on the sandbox VM (author, 2026-11-22: "Dont build on the
# vm? wrap on shredtower"). The VM has 3.9 GB and contain.sh admits nothing
# at its 3072 MB cap there. shredtower (x86_64, 16 cores, 63 GB) is reached
# over tailnet SSH as the unprivileged user shea (/kb/systems/jump-host.md).
#
# What runs: the tree at REF (default HEAD), pushed to a bare repository on
# shredtower and cloned fresh under ~/chirality-builds/NAME, history and all,
# since gates that compare against a pre-change binary read it from git. With -w,
# the working tree of the current directory's checkout travels instead,
# tracked and untracked files (ignored ones excluded) as they are on disk:
# it is written to a commit object through a scratch index, so no branch,
# index or stash of the checkout moves. COMMAND runs from the checkout's root.
#
# How it is contained: by contain.sh itself, the copy in this tree, shipped
# beside the checkout and copied over the checkout's own (the suite calls
# tools/contain/contain.sh from inside, and an older REF's copy knows nothing
# of the delegated subtree), so a run on any REF gets today's wrapper,
# under the subtree tools/contain/shredtower-cgroup.sh delegates to shea.
# The run enters /sys/fs/cgroup/chirality through the root wrapper
# chirality-cgroup-enter (it moves only itself, into the landing leaf
# chirality/enter, then drops back to shea), steps into a leaf of its own
# (cgroup v2 keeps processes out of a group whose controllers are enabled,
# so the subtree's top stays empty), and execs contain.sh
# inside a user namespace, where shea's files read as root's and contain.sh's
# pid namespace can be made. contain.sh then gives the kernel memory cap, the
# pid namespace, the session, the deadline and its one report line, as on the
# VM, and the gate judges make their per-run groups below it.
#
# contain.sh's line reports the exit code, the peak, the cap and any OOM kill.
# -o PATH copies PATH (relative to the checkout) back
# into the local directory given by CHIRALITY_REMOTE_OUT (default
# ./remote-out/NAME), once per -o.

set -u
usage() {
  cat >&2 <<'U'
usage: tools/contain/remote.sh [-m MB] [-t SECONDS] [-n NAME] [-c REF] [-o PATH]... -- COMMAND [ARGS...]
  -m MB       contain.sh's memory cap          (default CHIRALITY_CONTAIN_MB, else 3072)
  -t SECONDS  kill the run after this long   (default none)
  -n NAME     checkout name on shredtower    (default the REF's short hash)
  -c REF      committed tree to run          (default HEAD)
  -w          run the working tree as it is on disk, uncommitted edits included
  -o PATH     copy PATH back after the run; repeatable
U
  exit 2
}
HOST="${CHIRALITY_REMOTE_HOST:-shea@100.64.0.5}"
MEM="${CHIRALITY_CONTAIN_MB:-3072}"; TMO=""; NAME=""; REF="HEAD"; WT=""; OUTS=()
while getopts "m:t:n:c:wo:" o; do
  case "$o" in m) MEM="$OPTARG" ;; t) TMO="$OPTARG" ;; n) NAME="$OPTARG" ;; c) REF="$OPTARG" ;; w) WT=1 ;; o) OUTS+=("$OPTARG") ;; *) usage ;; esac
done
shift $((OPTIND-1))
[ "${1:-}" = "--" ] && shift
[ $# -ge 1 ] || usage

if [ -n "$WT" ]; then
  IDX=$(mktemp); trap 'rm -f "$IDX"' EXIT
  TOP=$(git rev-parse --show-toplevel) || exit 2
  ( cd "$TOP" && cp "$(git rev-parse --git-path index)" "$IDX" && GIT_INDEX_FILE="$IDX" git add -A . ) \
    || { echo "remote.sh: cannot snapshot the working tree" >&2; exit 2; }
  TREE=$(cd "$TOP" && GIT_INDEX_FILE="$IDX" git write-tree) || exit 2
  SHA=$(git commit-tree "$TREE" -p HEAD -m "remote.sh working-tree snapshot") || exit 2
else
  SHA=$(git rev-parse --verify "$REF^{commit}") || { echo "remote.sh: no commit at $REF" >&2; exit 2; }
fi
NAME="${NAME:-${SHA:0:8}}"
case "$NAME" in *[!A-Za-z0-9._-]*|"") echo "remote.sh: bad name $NAME" >&2; exit 2 ;; esac
SSH=(ssh -o BatchMode=yes -o ConnectTimeout=15 "$HOST")

"${SSH[@]}" 'mkdir -p chirality-builds && { [ -d chirality-builds/repo.git ] || git init -q --bare chirality-builds/repo.git; }' \
  || { echo "remote.sh: cannot reach $HOST" >&2; exit 125; }
git push -q --force "ssh://$HOST/~/chirality-builds/repo.git" "$SHA:refs/heads/run-$NAME" \
  || { echo "remote.sh: push of $SHA failed" >&2; exit 125; }

"${SSH[@]}" 'cat > chirality-builds/contain.sh' < "$(dirname "$0")/contain.sh" \
  || { echo "remote.sh: cannot ship contain.sh" >&2; exit 125; }

# The command, quoted once for the remote shell.
CMD=$(printf '%q ' "$@")
"${SSH[@]}" bash -s -- "$NAME" "$SHA" "$MEM" "${TMO:-}" <<REMOTE
set -u
name=\$1 sha=\$2 mem=\$3 tmo=\${4:-}
top=\$HOME/chirality-builds dir=\$HOME/chirality-builds/\$name
rm -rf "\$dir" || exit 125
git clone -q --shared --no-checkout "\$top/repo.git" "\$dir" && git -C "\$dir" checkout -q --detach "\$sha" || exit 125
cp "\$top/contain.sh" "\$dir/tools/contain/contain.sh" || exit 125
cd "\$dir"
exec sudo -n /usr/local/sbin/chirality-cgroup-enter -- bash -c '
  B=/sys/fs/cgroup/chirality
  for l in "\$B"/leaf-*; do rmdir "\$l" 2>/dev/null; done
  L="\$B/leaf-\$\$"; mkdir "\$L" && echo \$\$ > "\$L/cgroup.procs" || { echo "remote.sh: no leaf in \$B" >&2; exit 125; }
  top=\$1 mem=\$2 tmo=\$3; shift 3
  exec unshare -Ur env HOME="\${top%/chirality-builds}" CHIRALITY_CONTAIN_CGROUP="\$B" \
    bash "\$top/contain.sh" -m "\$mem" \${tmo:+-t "\$tmo"} -- "\$@"
' _ "\$top" "\$mem" "\$tmo" $CMD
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
