#!/usr/bin/env bash
# remote.sh -- run one contained command on shredtower, on a committed tree.
#
#   tools/contain/remote.sh [-m MB] [-t SECONDS] [-n NAME] [-c REF | -w] [-S run|dry-run] [-o PATH]... -- COMMAND [ARGS...]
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
#
# -S run routes Phase 158 (the seal's gate, E360) through the root helper
# tools/contain/shredtower-seal-root.sh installs (records/author-calls.md:839):
# COMMAND, if given, runs first as above (the build the phase needs), and
# only on its exit 0 does `sudo -n chirality-seal-root run NAME SHA` run the
# pinned tools/test/placement.sh from a snapshot of that commit (its git
# objects, plus the checkout's untracked build outputs) as real
# root in fresh mount and pid namespaces. -S dry-run ships this tree's copy of
# the helper and runs its dry run as shea: every check, the plan, no root.
# With -S, COMMAND may be omitted.
# -o PATH copies PATH (relative to the checkout) back
# into the local directory given by CHIRALITY_REMOTE_OUT (default
# ./remote-out/NAME), once per -o.

set -u
usage() {
  cat >&2 <<'U'
usage: tools/contain/remote.sh [-m MB] [-t SECONDS] [-n NAME] [-c REF | -w] [-S run|dry-run] [-o PATH]... [-- COMMAND [ARGS...]]
  -m MB       contain.sh's memory cap          (default CHIRALITY_CONTAIN_MB, else 3072)
  -t SECONDS  kill the run after this long   (default none)
  -n NAME     checkout name on shredtower    (default the REF's short hash)
  -c REF      committed tree to run          (default HEAD)
  -w          run the working tree as it is on disk, uncommitted edits included
  -S MODE     then Phase 158 through the root seal helper: run, or dry-run (COMMAND optional)
  -o PATH     copy PATH back after the run; repeatable
U
  exit 2
}
HOST="${CHIRALITY_REMOTE_HOST:-shea@100.64.0.5}"
MEM="${CHIRALITY_CONTAIN_MB:-3072}"; TMO=""; NAME=""; REF="HEAD"; WT=""; SEAL=""; OUTS=()
while getopts "m:t:n:c:wS:o:" o; do
  case "$o" in m) MEM="$OPTARG" ;; t) TMO="$OPTARG" ;; n) NAME="$OPTARG" ;; c) REF="$OPTARG" ;; w) WT=1 ;; S) SEAL="$OPTARG" ;; o) OUTS+=("$OPTARG") ;; *) usage ;; esac
done
shift $((OPTIND-1))
[ "${1:-}" = "--" ] && shift
case "$SEAL" in ""|run|dry-run) ;; *) echo "remote.sh: -S takes run or dry-run" >&2; exit 2 ;; esac
[ $# -ge 1 ] || [ -n "$SEAL" ] || usage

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
if [ "$SEAL" = dry-run ]; then
  "${SSH[@]}" 'cat > chirality-builds/seal-root.sh' < "$(dirname "$0")/shredtower-seal-root.sh" \
    || { echo "remote.sh: cannot ship shredtower-seal-root.sh" >&2; exit 125; }
fi

# The command, quoted once for the remote shell.
CMD=""; [ $# -eq 0 ] || CMD=$(printf '%q ' "$@")
"${SSH[@]}" bash -s -- "$NAME" "$SHA" "$MEM" "$#" "${SEAL:--}" "${TMO:-}" <<REMOTE
set -u
# ssh joins the words into one line, so an empty one vanishes: the optional tmo goes last
name=\$1 sha=\$2 mem=\$3 ncmd=\$4 seal=\$5 tmo=\${6:-}
[ "\$seal" = - ] && seal=""
top=\$HOME/chirality-builds dir=\$HOME/chirality-builds/\$name
rm -rf "\$dir" || exit 125
git clone -q --shared --no-checkout "\$top/repo.git" "\$dir" && git -C "\$dir" checkout -q --detach "\$sha" || exit 125
cp "\$top/contain.sh" "\$dir/tools/contain/contain.sh" || exit 125
cd "\$dir"
if [ "\$ncmd" -gt 0 ]; then
sudo -n /usr/local/sbin/chirality-cgroup-enter -- bash -c '
  B=/sys/fs/cgroup/chirality
  for l in "\$B"/leaf-*; do rmdir "\$l" 2>/dev/null; done
  L="\$B/leaf-\$\$"; mkdir "\$L" && echo \$\$ > "\$L/cgroup.procs" || { echo "remote.sh: no leaf in \$B" >&2; exit 125; }
  top=\$1 mem=\$2 tmo=\$3; shift 3
  exec unshare -Ur env HOME="\${top%/chirality-builds}" CHIRALITY_CONTAIN_CGROUP="\$B" \
    bash "\$top/contain.sh" -m "\$mem" \${tmo:+-t "\$tmo"} -- "\$@"
' _ "\$top" "\$mem" "\$tmo" $CMD
rc=\$?
[ -n "\$seal" ] || exit \$rc
[ \$rc -eq 0 ] || { echo "remote.sh: COMMAND exited \$rc; the seal step did not run" >&2; exit \$rc; }
fi
case "\$seal" in
  run) exec sudo -n /usr/local/sbin/chirality-seal-root run "\$name" "\$sha" ;;
  dry-run) exec sh "\$top/seal-root.sh" dry-run "\$name" "\$sha" ;;
esac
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
