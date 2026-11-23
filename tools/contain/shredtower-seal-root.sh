#!/bin/sh
# shredtower-seal-root.sh -- the narrow root helper on shredtower that runs
# Phase 158 (tools/test/placement.sh, the seal's gate, E360) and nothing else,
# as real root in the initial user namespace, inside fresh mount and pid
# namespaces on a scratch tmpfs. records/author-calls.md:839, ruled (a).
#
#   sudo sh tools/contain/shredtower-seal-root.sh install COMMIT   # once per change to a pinned file
#   sudo sh tools/contain/shredtower-seal-root.sh remove
#   sudo -n chirality-seal-root run NAME          # what remote.sh -S run calls, as shea
#   sudo -n chirality-seal-root dry-run NAME      # every check, then the plan; runs nothing
#   sh tools/contain/shredtower-seal-root.sh dry-run NAME   # the same, uninstalled, as shea
#
# Why root is needed. Phase 158 installs a set-group-id launcher at root:4242
# and runs a canonical seal that refuses a non-initial user namespace
# (seal-userns, 84). remote.sh runs everything as shea inside a user
# namespace, where the seal exits 84 at its first step and gid 4242 is
# unmapped (E360 SPEC §9, the FLAG; §4, the host-stop).
#
# The install command, run by the author on shredtower from any copy of this
# file (what is installed comes from COMMIT, not from that copy):
#
#   sudo sh tools/contain/shredtower-seal-root.sh install <40-hex commit>
#
# COMMIT must be in ~shea/chirality-builds/repo.git (remote.sh pushes every run
# there). Review the pinned files at that commit first, on any clone:
#   git show COMMIT:tools/test/placement.sh   (and each path in PINNED below)
#
# What install does:
#   - reads, as shea through setpriv with an empty environment, the blobs of
#     every PINNED path at COMMIT and this helper's own blob at COMMIT; refuses
#     a COMMIT without tools/test/placement.sh, or a pinned path that is not a
#     regular file there;
#   - /usr/local/sbin/chirality-seal-root, root:root 0755: this file's blob at
#     COMMIT, so the helper and its pins come from one reviewed commit;
#   - /etc/chirality-seal-root.conf, root:root 0644: the user, uid, gid, builds
#     directory (realpath), the caps, COMMIT, and one "pin SHA256 PATH" line per
#     PINNED path ("-" where the path is absent at COMMIT, which then must be
#     absent at run time too);
#   - /var/lib/chirality-seal-root/snap, root:root 0755, the snapshot's
#     mountpoint (a tmpfs is mounted there only inside a run's own namespace);
#   - /etc/sudoers.d/chirality-seal-root: shea may run the installed helper as
#     root with first argument run or dry-run. Checked with visudo -c. Nothing
#     lets shea run install or remove, or any file shea can write.
# Any later change to a pinned file at the commit a run checks out refuses the
# run until the author installs again at a commit holding it. That is the cost
# of a pin: a sha256 the checkout's own commit states is written by shea, so it
# constrains nothing, and was not taken.
#
# What run NAME does, as root:
#   1. refuses unless: uid 0; SUDO_UID is the installed uid; the conf is a
#      root-owned regular file not group- or world-writable; NAME matches
#      [A-Za-z0-9._-]{1,64}, does not start with "." or "-", is not repo.git;
#      the builds directory's realpath is the installed one and owned by shea;
#      ~/chirality-builds/NAME is a directory whose realpath is itself, owned by
#      shea; tools/test/placement.sh in it is a regular file, realpath itself,
#      owned by shea; fs.protected_hardlinks is 1; every entry outside .git is
#      owned by shea, none is a fifo, socket or device, and no symlink resolves
#      outside the checkout;
#   2. takes /run/chirality-seal-root.lock (one run at a time), kills and
#      removes any leaf a killed earlier run left, makes the root-owned group
#      /sys/fs/cgroup/chirality-seal/run-PID with memory.max, memory.swap.max 0
#      and pids.max from the conf;
#   3. a child moves itself, never a named pid, into that leaf and execs
#        timeout -s KILL SECS unshare --mount --propagation private --pid
#          --fork --kill-child --mount-proc -- chirality-seal-root _inner NAME
#      _inner refuses unless it is pid 1 of its pid namespace and uid 0, so
#      sudo cannot reach it (sudo's child is never pid 1);
#   4. _inner, in the private mount namespace: mounts a tmpfs over /tmp and a
#      nosuid,nodev,noexec tmpfs on the snapshot mountpoint, re-runs every check
#      of step 1, cds into the checkout and confirms pwd -P and the owner (the
#      descriptor now pins the directory against a swap), copies everything but
#      .git into the snapshot (cp -R -P: symlinks are copied as symlinks, never
#      followed; files come out root-owned), re-runs the special-file and
#      symlink checks on the snapshot, checks each pinned path's sha256 in the
#      snapshot against the conf, then runs, from the snapshot,
#        env -i PATH=/usr/sbin:/usr/bin:/sbin:/bin HOME=/tmp TMPDIR=/tmp
#          LANG=C.UTF-8 LC_ALL=C.UTF-8 CHIRALITY_SEAL_ROOT=1
#          bash --noprofile --norc ./tools/test/placement.sh </dev/null
#      with no arguments, the way run-tests.sh's run_phase calls a phase;
#   5. on any exit of the parent the trap writes cgroup.kill on the leaf,
#      reports one line (rc, seconds, peak, cap, oom kills) and removes it.
#
# What runs is what was hashed: the hash is taken in the root-only snapshot,
# after the copy, and nothing outside the namespace can write there.
#
# The contract this sets on placement.sh (E360 step 0 builds against it): the
# compiler, the probe images and the mutant copies are built beforehand, as
# shea, by remote.sh's contained COMMAND; under this helper the phase finds
# them in the tree and builds nothing. The tree carries no .git. The snapshot
# is noexec, so nothing in it is executed directly: images are staged into the
# phase's own /mnt tmpfs (E360 SPEC §4) and started through setpriv at 65534.
#
# Escalation paths closed:
#   - an arbitrary command, shell or path: the helper takes run or dry-run and
#     one NAME, checked by character class; no argument reaches placement.sh;
#   - a substituted script: sha256 pinned at install from a named commit, every
#     PINNED path, the absent ones held absent; the hash is checked in the
#     snapshot, after the copy, so a swap after the check runs nothing;
#   - path tricks: realpath equality for the builds directory, the checkout and
#     the script; ownership by shea; the cwd held by descriptor through the copy;
#     cp never follows a symlink, and a symlink resolving outside the tree is
#     refused before and after the copy;
#   - hard links to root's files: fs.protected_hardlinks must be 1, and every
#     copied entry must be owned by shea;
#   - fifos, sockets, devices: refused; the snapshot is nodev, nosuid, noexec;
#   - executing a shea-built file as root straight from the tree: noexec;
#   - environment: sudo's env_reset, then env -i with the fixed allow-list;
#     PATH fixed at the helper's first line; bash without profile or rc; stdin
#     /dev/null; sudo closes descriptors above 2;
#   - escaping the cap: the leaf sits in a root-owned group beside, not under,
#     shea's delegated /sys/fs/cgroup/chirality: cgroup v2 migrates a process
#     only for a writer of the common ancestor's cgroup.procs, here root's, so
#     shea cannot move the run out of its leaf or raise its limits;
#   - outliving the run: timeout runs inside the leaf; unshare --kill-child ends
#     the pid namespace's init when unshare dies, the kernel kills every process
#     in it, and the mount namespace and both tmpfs go with the last process;
#     the parent's trap writes cgroup.kill; a stale leaf is reaped by the next
#     run;
#   - writes to a persistent filesystem: the snapshot, /tmp and placement.sh's
#     own /mnt tmpfs live only in the run's mount namespace;
#   - two runs at once: flock;
#   - install-time code: git runs as shea with an empty environment, and only
#     reads blobs; the sudoers file is checked by visudo before it stays.
#
# Escalation paths left open:
#   - the pinned files themselves run as root with every capability: what
#     placement.sh and the scripts it sources do is root's act. The pin moves
#     the trust to the author's review at install: it must show that root
#     executes no file built in the checkout (the compiler, an image, a mutant)
#     and starts every subject through setpriv at 65534 with groups cleared;
#     mutant.sh is pinned and sourced, so the review covers it too;
#   - unpinned files are data root reads: images, samples and prog files are
#     shea's bytes, parsed by bash and python3 as root inside the pinned code;
#   - uid 65534 and gid 4242 in the initial user namespace: subjects run as the
#     host's nobody uid, and the mount namespace is a copy of the host's, so a
#     host file owned by 65534 or group 4242 is reachable to them (E360's
#     host-stop refuses 4242 in /etc/group or a subgid range, not on files);
#   - the kernel's unprivileged surface, reached without a user-namespace
#     barrier: shea already holds it as a local user;
#   - a SIGKILL of the parent (root or the OOM killer only; shea cannot signal
#     a root process) skips its trap: the leaf stays until timeout's deadline
#     inside it, and the next run reaps it.
#
# Exit codes: placement.sh's own code; 2 a refusal; 125 a host failure.
# shellcheck disable=SC2015 # every A && B || die here means "refuse unless both"
set -eu
umask 077
PATH=/usr/sbin:/usr/bin:/sbin:/bin
export PATH
IFS='
 	'

SELF=/usr/local/sbin/chirality-seal-root
CONF=/etc/chirality-seal-root.conf
SUDOERS=/etc/sudoers.d/chirality-seal-root
VARD=/var/lib/chirality-seal-root
SNAP=$VARD/snap
CG=/sys/fs/cgroup
SG=$CG/chirality-seal
LOCK=/run/chirality-seal-root.lock
SCRIPT=tools/test/placement.sh
HELPER=tools/contain/shredtower-seal-root.sh
PINNED="tools/test/placement.sh tools/test/mutant.sh tools/test/judge.sh tools/test/samples/e360/observe.py tools/bench/step-count.py"
ENVRUN="PATH=/usr/sbin:/usr/bin:/sbin:/bin HOME=/tmp TMPDIR=/tmp LANG=C.UTF-8 LC_ALL=C.UTF-8 CHIRALITY_SEAL_ROOT=1"
DEF_MB=4096 DEF_SECS=1800 DEF_SNAPMB=2048 DEF_PIDS=4096

die() { echo "seal-root: refused: $*" >&2; exit 2; }
fail() { echo "seal-root: host: $*" >&2; exit 125; }

# load_conf: 1 when no conf; refuses a conf root does not hold alone.
load_conf() {
  [ -e "$CONF" ] || return 1
  [ -f "$CONF" ] && [ ! -L "$CONF" ] || die "$CONF is not a regular file"
  [ "$(stat -c %u "$CONF")" = 0 ] || die "$CONF not owned by root"
  [ $((0$(stat -c %a "$CONF") & 022)) -eq 0 ] || die "$CONF writable by group or other"
  C_USER='' C_UID='' C_GID='' C_BUILDS='' C_MB='' C_SECS='' C_SNAPMB='' C_PIDS='' C_COMMIT='' C_PINS=''
  while read -r k v w; do
    case "$k" in
      user) C_USER=$v ;; uid) C_UID=$v ;; gid) C_GID=$v ;; builds) C_BUILDS=$v ;;
      mb) C_MB=$v ;; secs) C_SECS=$v ;; snap_mb) C_SNAPMB=$v ;; pids) C_PIDS=$v ;;
      commit) C_COMMIT=$v ;;
      pin) C_PINS="$C_PINS$v $w
" ;;
      ''|'#'*) ;;
      *) die "unknown key $k in $CONF" ;;
    esac
  done < "$CONF"
  for n in "$C_UID" "$C_GID" "$C_MB" "$C_SECS" "$C_SNAPMB" "$C_PIDS"; do
    case "$n" in ''|*[!0-9]*) die "$CONF holds a bad number" ;; esac
  done
  [ -n "$C_USER" ] && [ -n "$C_BUILDS" ] && [ -n "$C_COMMIT" ] || die "$CONF is missing a key"
  return 0
}

# defaults for an uninstalled dry run: the calling user, the default caps.
default_conf() {
  if [ "$(id -u)" = 0 ]; then C_USER=${CHIRALITY_BUILD_USER:-shea}; else C_USER=$(id -un); fi
  C_UID=$(id -u "$C_USER") && C_GID=$(id -g "$C_USER") || die "no user $C_USER"
  h=$(getent passwd "$C_USER" | cut -d: -f6)
  C_BUILDS=$(realpath -e "$h/chirality-builds") || die "no $h/chirality-builds"
  C_MB=$DEF_MB C_SECS=$DEF_SECS C_SNAPMB=$DEF_SNAPMB C_PIDS=$DEF_PIDS C_COMMIT=none C_PINS=""
}

# check_checkout NAME: sets DIR, or refuses.
check_checkout() {
  name=$1
  case "$name" in ''|.*|-*|*[!A-Za-z0-9._-]*|repo.git) die "bad name '$name'" ;; esac
  [ ${#name} -le 64 ] || die "name longer than 64"
  [ "$(realpath -e "$C_BUILDS" 2>/dev/null)" = "$C_BUILDS" ] || die "$C_BUILDS is not its own realpath"
  [ "$(stat -c %u "$C_BUILDS")" = "$C_UID" ] || die "$C_BUILDS not owned by $C_USER"
  DIR=$C_BUILDS/$name
  [ -d "$DIR" ] && [ ! -L "$DIR" ] || die "no checkout $DIR"
  [ "$(realpath -e "$DIR")" = "$DIR" ] || die "$DIR is not its own realpath"
  [ "$(stat -c %u "$DIR")" = "$C_UID" ] || die "$DIR not owned by $C_USER"
  s=$DIR/$SCRIPT
  [ -f "$s" ] && [ ! -L "$s" ] || die "no $SCRIPT in $DIR"
  [ "$(realpath -e "$s")" = "$s" ] || die "$SCRIPT is not its own realpath"
  [ "$(stat -c %u "$s")" = "$C_UID" ] || die "$SCRIPT not owned by $C_USER"
}

# check_tree ROOT [owner]: no special file, no escaping symlink, and with
# owner, every entry outside .git owned by C_UID.
check_tree() {
  r=$1
  [ "$(cat /proc/sys/fs/protected_hardlinks)" = 1 ] || die "fs.protected_hardlinks is not 1"
  if [ "${2:-}" = owner ]; then
    b=$(find "$r" -path "$r/.git" -prune -o ! -user "$C_UID" -print -quit)
    [ -z "$b" ] || die "not owned by $C_USER: ${b#"$r"/}"
  fi
  b=$(find "$r" -path "$r/.git" -prune -o ! -type f ! -type d ! -type l -print -quit)
  [ -z "$b" ] || die "special file: ${b#"$r"/}"
  find "$r" -path "$r/.git" -prune -o -type l -exec sh -c '
    for l; do t=$(realpath -m -- "$l"); case "$t" in "$0"/*) ;; *) echo "seal-root: refused: symlink leaves the tree: ${l#"$0"/}" >&2; exit 1 ;; esac; done
  ' "$r" {} + || exit 2
}

# check_pins ROOT: each PINNED path against the conf. Prints one line per pin.
check_pins() {
  r=$1 bad=0
  for p in $PINNED; do
    want=$(printf '%s' "$C_PINS" | awk -v p="$p" '$2 == p { print $1 }')
    if [ -e "$r/$p" ] || [ -L "$r/$p" ]; then
      [ -f "$r/$p" ] && [ ! -L "$r/$p" ] || die "$p is not a regular file"
      have=$(sha256sum < "$r/$p" | cut -d' ' -f1)
    else
      have=-
    fi
    if [ -z "$want" ]; then echo "  pin $p: none installed, have $have"; bad=1
    elif [ "$want" = "$have" ]; then echo "  pin $p: $have ok"
    else echo "  pin $p: want $want, have $have"; bad=1
    fi
  done
  return $bad
}

plan() {
  cat <<EOF
seal-root plan for $DIR (conf commit $C_COMMIT)
  lock     $LOCK
  cgroup   $SG/run-PID  memory.max ${C_MB}M  memory.swap.max 0  pids.max $C_PIDS
  deadline timeout -s KILL $C_SECS
  ns       unshare --mount --propagation private --pid --fork --kill-child --mount-proc -- $SELF _inner $name
  tmpfs    /tmp (mode 1777, nosuid, nodev); $SNAP (size ${C_SNAPMB}m, mode 0755, nosuid, nodev, noexec)
  copy     cp -R -P of $DIR minus .git into $SNAP
  exec     cd $SNAP && env -i $ENVRUN bash --noprofile --norc ./$SCRIPT </dev/null
EOF
}

dry_run() {
  [ $# -eq 1 ] || die "usage: dry-run NAME"
  if load_conf; then src=installed; else default_conf; src="not installed"; fi
  check_checkout "$1"
  check_tree "$DIR" owner
  plan
  if check_pins "$DIR"; then
    [ "$src" = installed ] || { echo "seal-root: dry run: would refuse: helper not installed"; exit 2; }
    echo "seal-root: dry run: would run"
  else
    echo "seal-root: dry run: would refuse: pins do not match ($src)"; exit 2
  fi
}

enable_controllers() {
  for f in "$CG/cgroup.subtree_control" "$SG/cgroup.subtree_control"; do
    for c in memory pids; do grep -qw "$c" "$f" || echo "+$c" > "$f"; done
  done
}

reap() {
  for g in "$SG"/run-*; do
    [ -d "$g" ] || continue
    echo 1 > "$g/cgroup.kill" 2>/dev/null || true
    i=0; while ! rmdir "$g" 2>/dev/null; do i=$((i+1)); [ $i -lt 50 ] || fail "cannot remove stale $g"; sleep 0.1; done
  done
}

run() {
  [ $# -eq 1 ] || die "usage: run NAME"
  [ "$(id -u)" = 0 ] || die "run is root's, through sudo"
  load_conf || fail "not installed ($CONF absent)"
  [ "${SUDO_UID:-}" = "$C_UID" ] || die "run through sudo, as $C_USER"
  check_checkout "$1"
  check_tree "$DIR" owner
  exec 9>"$LOCK"
  flock -n 9 || die "another seal run holds $LOCK"
  mkdir -p "$SG" || fail "cannot make $SG"
  reap
  enable_controllers || fail "cannot enable memory and pids under $SG"
  L=$SG/run-$$
  mkdir "$L" || fail "cannot make $L"
  trap 'rc=$?; teardown; exit $rc' EXIT
  trap 'exit 143' HUP INT TERM
  echo "${C_MB}M" > "$L/memory.max"
  [ ! -f "$L/memory.swap.max" ] || echo 0 > "$L/memory.swap.max"
  echo "$C_PIDS" > "$L/pids.max"
  T0=$(date +%s)
  set +e
  sh -c 'echo $$ > "$1" || exit 125; shift; exec "$@"' sh "$L/cgroup.procs" \
    timeout -s KILL "$C_SECS" \
    unshare --mount --propagation private --pid --fork --kill-child --mount-proc -- \
    "$SELF" _inner "$name" </dev/null 9>&-
  rc=$?
  set -e
  exit "$rc"
}

teardown() {
  trap - EXIT HUP INT TERM
  [ -n "${L:-}" ] && [ -d "$L" ] || return 0
  secs=$(( $(date +%s) - ${T0:-0} ))
  peak=$(cat "$L/memory.peak" 2>/dev/null || echo 0)
  oom=$(awk '$1 == "oom_kill" { print $2 }' "$L/memory.events" 2>/dev/null || echo 0)
  echo 1 > "$L/cgroup.kill" 2>/dev/null || true
  i=0; while ! rmdir "$L" 2>/dev/null; do i=$((i+1)); [ $i -lt 50 ] || { echo "seal-root: $L left in place" >&2; break; }; sleep 0.1; done
  note=""; [ "$secs" -lt "$C_SECS" ] || note=" deadline"
  echo "seal-root: rc=$rc secs=$secs peak=$((peak/1048576))MB cap=${C_MB}MB oom_kill=${oom:-0}$note" >&2
}

inner() {
  [ $# -eq 1 ] || die "usage: _inner NAME"
  [ "$$" = 1 ] && [ "$(id -u)" = 0 ] || die "_inner runs only as a seal run's namespace init"
  load_conf || fail "not installed"
  check_checkout "$1"
  mount -t tmpfs -o mode=1777,nosuid,nodev,size=1024m chirality-seal-tmp /tmp || fail "no tmpfs over /tmp"
  mount -t tmpfs -o "mode=0755,uid=0,gid=0,nosuid,nodev,noexec,size=${C_SNAPMB}m" chirality-seal-snap "$SNAP" \
    || fail "no tmpfs on $SNAP"
  check_tree "$DIR" owner
  cd "$DIR" || die "cannot enter $DIR"
  [ "$(pwd -P)" = "$DIR" ] && [ "$(stat -c %u .)" = "$C_UID" ] || die "checkout moved"
  umask 022
  for e in .[!.]* ..?* *; do
    [ -e "$e" ] || [ -L "$e" ] || continue
    [ "$e" = .git ] && continue
    cp -R -P -- "$e" "$SNAP/" || fail "copy of $e into the snapshot"
  done
  check_tree "$SNAP"
  check_pins "$SNAP" >&2 || die "pins do not match (conf commit $C_COMMIT)"
  cd "$SNAP"
  # shellcheck disable=SC2086 # ENVRUN is the fixed allow-list, split on purpose
  env -i $ENVRUN bash --noprofile --norc "./$SCRIPT" </dev/null
  exit $?
}

install_() {
  [ "$(id -u)" = 0 ] || die "install is root's"
  [ $# -eq 1 ] && printf '%s' "$1" | grep -qx '[0-9a-f]\{40\}' || die "usage: install COMMIT (40 hex)"
  commit=$1
  C_USER=${CHIRALITY_BUILD_USER:-shea}
  C_UID=$(id -u "$C_USER") && C_GID=$(id -g "$C_USER") || die "no user $C_USER"
  h=$(getent passwd "$C_USER" | cut -d: -f6)
  C_BUILDS=$(realpath -e "$h/chirality-builds") || die "no $h/chirality-builds"
  [ "$(stat -c %u "$C_BUILDS")" = "$C_UID" ] || die "$C_BUILDS not owned by $C_USER"
  repo=$C_BUILDS/repo.git
  [ -d "$repo" ] || die "no $repo"
  asu() { setpriv --reuid="$C_UID" --regid="$C_GID" --init-groups -- \
    env -i PATH=/usr/bin:/bin HOME="$h" GIT_CONFIG_NOSYSTEM=1 GIT_PAGER=cat git --git-dir="$repo" "$@"; }
  asu cat-file -e "$commit^{commit}" 2>/dev/null || die "$commit is not a commit in $repo"
  blob() { # PATH: prints the blob's sha256, or "-" when absent; refuses a non-file
    m=$(asu ls-tree "$commit" -- "$1" | cut -d' ' -f1)
    case "$m" in '') echo - ;; 100644|100755) asu cat-file blob "$commit:$1" | sha256sum | cut -d' ' -f1 ;;
      *) die "$1 at $commit is not a regular file (mode $m)" ;; esac
  }
  T=$(mktemp); H=$(mktemp)
  {
    echo "user $C_USER"; echo "uid $C_UID"; echo "gid $C_GID"; echo "builds $C_BUILDS"
    echo "mb ${CHIRALITY_SEAL_MB:-$DEF_MB}"; echo "secs ${CHIRALITY_SEAL_SECONDS:-$DEF_SECS}"
    echo "snap_mb $DEF_SNAPMB"; echo "pids $DEF_PIDS"; echo "commit $commit"
    for p in $PINNED; do echo "pin $(blob "$p") $p"; done
  } > "$T"
  grep -q "^pin [0-9a-f]\{64\} $SCRIPT\$" "$T" || { rm -f "$T" "$H"; die "$commit has no $SCRIPT"; }
  [ "$(blob "$HELPER")" != - ] || { rm -f "$T" "$H"; die "$commit has no $HELPER"; }
  asu cat-file blob "$commit:$HELPER" > "$H"
  sh -n "$H" || { rm -f "$T" "$H"; die "$HELPER at $commit does not parse"; }
  install -m 0755 -o root -g root "$H" "$SELF"
  install -m 0644 -o root -g root "$T" "$CONF"
  install -d -m 0755 -o root -g root "$VARD" "$SNAP"
  echo "$C_USER ALL=(root) NOPASSWD: $SELF run *, $SELF dry-run *" > "$H"
  visudo -cf "$H" >/dev/null || { rm -f "$T" "$H"; die "sudoers rule does not check"; }
  install -m 0440 -o root -g root "$H" "$SUDOERS"
  rm -f "$T" "$H"
  echo "chirality-seal-root: installed from $commit; pins:"
  grep '^pin ' "$CONF" | sed 's/^/  /'
}

remove_() {
  [ "$(id -u)" = 0 ] || die "remove is root's"
  rm -f "$SUDOERS" "$SELF" "$CONF"
  if [ -d "$SG" ]; then reap; rmdir "$SG" 2>/dev/null || echo "chirality-seal-root: $SG left in place"; fi
  rmdir "$SNAP" "$VARD" 2>/dev/null || true
  echo "chirality-seal-root: removed"
}

cmd=${1:-}; [ $# -eq 0 ] || shift
case "$cmd" in
  run) run "$@" ;;
  dry-run) dry_run "$@" ;;
  _inner) inner "$@" ;;
  install) install_ "$@" ;;
  remove) remove_ ;;
  *) echo "usage: $0 install COMMIT | remove | run NAME | dry-run NAME" >&2; exit 2 ;;
esac
