#!/bin/sh
# shredtower-cgroup.sh -- root setup on shredtower: a cgroup subtree the
# unprivileged build user owns, so contain.sh and the gate judges run there
# with the kernel's memory cap.
#
#   sudo sh tools/contain/shredtower-cgroup.sh install   # once, and again after an edit here
#   sudo sh tools/contain/shredtower-cgroup.sh make      # what boot runs
#   sudo sh tools/contain/shredtower-cgroup.sh remove
#
# Why root is needed. cgroup v2 moves a process between two groups only for a
# writer of the cgroup.procs of their common ancestor. shea's login sits in a
# root-owned group (/sys/fs/cgroup/cN), so its common ancestor with any group
# is the root, and only root may move it. The gate judges make a group per
# run (lib/lowering/tal/sys.chiral:2000), so without a writable subtree every
# judged phase reports HOST ("no cgroup of its own, errno 13").
#
# What install does:
#   - make: /sys/fs/cgroup/chirality, memory and pids enabled at the root,
#     the group's control files owned by shea (delegation per the kernel's
#     cgroup-v2.rst, "Delegation Containment");
#   - /etc/dinit.d/chirality-cgroup, a scripted service running make at boot
#     (/sys/fs/cgroup is rebuilt every boot), enabled;
#   - /usr/local/sbin/chirality-cgroup-enter, run by sudo: it writes its OWN
#     pid into the subtree's landing leaf $D/enter, drops back to the
#     calling user (setpriv, uid, gid and groups from SUDO_UID/SUDO_GID) and
#     execs the command. No caller
#     names a pid, so no process but the caller's own new one can be moved
#     under limits the caller controls;
#   - /etc/sudoers.d/chirality-cgroup: shea may run that wrapper as root, and
#     the installed copy of this script with the one argument `make`, which
#     only recreates the groups. Checked with visudo -c before it stays.
#     Nothing lets shea run install or remove, or any file shea can write:
#     either would hand shea root. A change to the root half is the root
#     user's to install; the root half is kept to the landing and the drop so
#     it does not need to change.
#
# Use, as shea: sudo -n chirality-cgroup-enter -- COMMAND [ARGS...]
set -eu
U="${CHIRALITY_BUILD_USER:-shea}"
CG=/sys/fs/cgroup
D=$CG/chirality
SELF=/usr/local/sbin/chirality-cgroup
ENTER=/usr/local/sbin/chirality-cgroup-enter

make_group() {
  mkdir -p "$D"
  for c in memory pids; do
    grep -qw "$c" "$CG/cgroup.subtree_control" || echo "+$c" > "$CG/cgroup.subtree_control"
  done
  chown "$U:$U" "$D" "$D/cgroup.procs" "$D/cgroup.subtree_control" "$D/cgroup.threads"
  # the wrapper's landing group. Once a run enables a controller in $D, cgroup
  # v2 forbids a process in $D itself ("no internal processes"), so the
  # wrapper lands in this leaf and the run moves on to a leaf of its own.
  mkdir -p "$D/enter"
  chown "$U:$U" "$D/enter" "$D/enter/cgroup.procs" "$D/enter/cgroup.threads"
}

case "${1:-}" in
  make) make_group ;;
  install)
    install -m 0755 "$0" "$SELF"
    make_group
    cat > /etc/dinit.d/chirality-cgroup <<EOF
type = scripted
command = $SELF make
EOF
    dinitctl enable chirality-cgroup 2>/dev/null || dinitctl reload chirality-cgroup || true
    cat > "$ENTER" <<EOF
#!/bin/sh
# moves itself, never a named pid, into $D/enter, then drops to the sudo caller
set -eu
[ "\$(id -u)" = 0 ] && [ -n "\${SUDO_UID:-}" ] && [ "\$SUDO_UID" != 0 ] || { echo "run through sudo, as the build user" >&2; exit 2; }
[ "\${1:-}" = "--" ] && shift
[ \$# -ge 1 ] || { echo "usage: chirality-cgroup-enter -- COMMAND [ARGS...]" >&2; exit 2; }
echo \$\$ > $D/enter/cgroup.procs
exec /usr/bin/setpriv --reuid="\$SUDO_UID" --regid="\$SUDO_GID" --init-groups -- "\$@"
EOF
    chown root:root "$ENTER"; chmod 0755 "$ENTER"
    T=$(mktemp)
    echo "$U ALL=(root) NOPASSWD: $ENTER, $SELF make" > "$T"
    visudo -cf "$T" >/dev/null
    install -m 0440 "$T" /etc/sudoers.d/chirality-cgroup
    rm -f "$T"
    echo "chirality-cgroup: $D owned by $U; boot service and sudoers rule installed"
    ;;
  remove)
    dinitctl disable chirality-cgroup 2>/dev/null || true
    rm -f /etc/dinit.d/chirality-cgroup /etc/sudoers.d/chirality-cgroup "$SELF" "$ENTER"
    for g in "$D"/*/; do rmdir "$g" 2>/dev/null; done
    rmdir "$D" 2>/dev/null || echo "chirality-cgroup: $D still holds groups; left in place"
    ;;
  *) echo "usage: $0 install | make | remove" >&2; exit 2 ;;
esac
