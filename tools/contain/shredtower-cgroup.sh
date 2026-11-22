#!/bin/sh
# shredtower-cgroup.sh -- root setup on shredtower: a cgroup subtree the
# unprivileged build user owns, so contain.sh and the gate judges run there
# with the kernel's memory cap.
#
#   sudo sh tools/contain/shredtower-cgroup.sh install   # once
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
#   - /etc/sudoers.d/chirality-cgroup, one rule: shea may run
#     `tee /sys/fs/cgroup/chirality/cgroup.procs` as root and nothing else,
#     which moves a pid into the subtree. checked with visudo -c before it
#     stays.
set -eu
U="${CHIRALITY_BUILD_USER:-shea}"
CG=/sys/fs/cgroup
D=$CG/chirality
SELF=/usr/local/sbin/chirality-cgroup

make_group() {
  mkdir -p "$D"
  for c in memory pids; do
    grep -qw "$c" "$CG/cgroup.subtree_control" || echo "+$c" > "$CG/cgroup.subtree_control"
  done
  chown "$U:$U" "$D" "$D/cgroup.procs" "$D/cgroup.subtree_control" "$D/cgroup.threads"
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
    T=$(mktemp)
    echo "$U ALL=(root) NOPASSWD: /usr/bin/tee $D/cgroup.procs" > "$T"
    visudo -cf "$T" >/dev/null
    install -m 0440 "$T" /etc/sudoers.d/chirality-cgroup
    rm -f "$T"
    echo "chirality-cgroup: $D owned by $U; boot service and sudoers rule installed"
    ;;
  remove)
    dinitctl disable chirality-cgroup 2>/dev/null || true
    rm -f /etc/dinit.d/chirality-cgroup /etc/sudoers.d/chirality-cgroup "$SELF"
    rmdir "$D" 2>/dev/null || echo "chirality-cgroup: $D still holds groups; left in place"
    ;;
  *) echo "usage: $0 install | make | remove" >&2; exit 2 ;;
esac
