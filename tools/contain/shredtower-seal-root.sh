#!/bin/sh
# shredtower-seal-root.sh -- the narrow root helper on shredtower that runs
# Phase 158 (tools/test/placement.sh, the seal's gate, E360) and nothing else,
# as real root in the initial user namespace, inside fresh mount and pid
# namespaces on a scratch tmpfs. records/author-calls.md:839, ruled (a).
#
#   sudo sh tools/contain/shredtower-seal-root.sh install COMMIT   # once per change to a pinned file
#   sudo sh tools/contain/shredtower-seal-root.sh remove
#   sudo -n chirality-seal-root run NAME COMMIT       # what remote.sh -S run calls, as shea
#   sudo -n chirality-seal-root dry-run NAME COMMIT   # every check, then the plan; runs nothing
#   sh tools/contain/shredtower-seal-root.sh dry-run NAME COMMIT   # the same, uninstalled, as shea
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
# The frozen source. Root never reads code from a tree shea can write. Every
# tree this helper examines (install, dry run, run) is extracted by
# `git archive COMMIT` from a scratch bare repository made in a fresh 0700
# directory: made with no template (no hooks), its own config empty, and
# objects/info/alternates naming ~shea/chirality-builds/repo.git/objects, so
# shea's repository supplies object bytes and nothing else (its config, hooks,
# info/attributes and refs are never read). git runs under env -i with
# GIT_CONFIG_NOSYSTEM=1, GIT_CONFIG_GLOBAL=/dev/null, GIT_ATTR_NOSYSTEM=1, HOME
# an empty directory beside the scratch repository, safe.directory scoped to
# it, core.hooksPath=/dev/null, core.fsmonitor=false and
# core.attributesFile=/dev/null. No filter driver is defined in any config git
# reads, so a .gitattributes in the tree can name one and nothing runs. Git
# checks each object against its id; the helper checks every pinned path's
# sha256 after extraction.
#
# The pin set. PINNED below is the closure of placement.sh: every file a
# pinned file sources, `.`-includes, runs through bash, sh or python3, execs
# or imports, recursively. The closure scan (SCAN_PY, constant code run under
# python3 -I, reading the files as data) checks it over the extracted tree at
# install, in a dry run and in every run. Each of these refuses: a reach to a
# path outside PINNED; an absolute path outside /usr, /bin, /sbin and /lib;
# python by an absolute path; a word left with $ or ` after the fixed
# substitutions VARS and the reviewed forms MAPS; a Python import that is
# relative or outside the standard library; __import__, importlib or runpy; an
# assignment to a VARS name outside the file that owns it.
#
# What install does:
#   - extracts COMMIT as above into a root-owned scratch directory; refuses a
#     COMMIT without tools/test/placement.sh, a pinned path that is not a
#     regular file there, a failed closure scan, or a .py beside a pinned file
#     that is not itself pinned;
#   - /usr/local/sbin/chirality-seal-root, root:root 0755: this file at COMMIT,
#     so the helper and its pins come from one reviewed commit;
#   - /etc/chirality-seal-root.conf, root:root 0644: the user, uid, gid, builds
#     directory (realpath), the caps, COMMIT, and one "pin SHA256 PATH" line per
#     PINNED path ("-" where the path is absent at COMMIT, which then must be
#     absent at run time too);
#   - /var/lib/chirality-seal-root, root:root 0755, the mountpoint of a run's
#     own tmpfs (mounted only inside the run's namespace);
#   - /etc/sudoers.d/chirality-seal-root: shea may run the installed helper as
#     root with first argument run or dry-run. Checked with visudo -c. Nothing
#     lets shea run install or remove, or any file shea can write.
# A run's COMMIT must equal or descend from the installed commit, and every
# pinned file in it must be byte-identical to its pin: a later change to a
# pinned file refuses the run until the author installs again at a commit
# holding it. That is the cost of a pin: a sha256 the run's own commit states
# is written by shea, so it constrains nothing, and was not taken.
#
# What run NAME COMMIT does, as root:
#   1. refuses unless: uid 0; SUDO_UID is the installed uid; the conf is a
#      root-owned regular file not group- or world-writable; NAME matches
#      [A-Za-z0-9._-]{1,64}, does not start with "." or "-", is not repo.git;
#      COMMIT is 40 hex; the builds directory's realpath is the installed one
#      and owned by shea; ~/chirality-builds/NAME is a directory whose realpath
#      is itself, owned by shea, whose .git/HEAD names COMMIT;
#      fs.protected_hardlinks is 1; every entry outside .git is owned by shea,
#      none is a fifo, socket or device or has a newline in its name, and no
#      symlink resolves outside the checkout;
#   2. takes /run/chirality-seal-root.lock (one run at a time), kills and
#      removes any leaf a killed earlier run left, makes the root-owned group
#      /sys/fs/cgroup/chirality-seal/run-PID with memory.max, memory.swap.max 0
#      and pids.max from the conf;
#   3. a child moves itself, never a named pid, into that leaf and execs
#        timeout -s KILL SECS unshare --mount --propagation private --pid
#          --fork --kill-child --mount-proc -- chirality-seal-root _inner NAME COMMIT
#      _inner refuses unless it is pid 1 of its pid namespace and uid 0, so
#      sudo cannot reach it (sudo's child is never pid 1);
#   4. _inner, in the private mount namespace: mounts a tmpfs over /tmp and a
#      root-only tmpfs over /var/lib/chirality-seal-root holding bin/ (the
#      python shims) and snap/ (a nosuid,nodev,noexec tmpfs of its own);
#      re-runs every check of step 1; checks COMMIT against the installed
#      commit; extracts COMMIT into snap/ from the frozen source; overlays from
#      the checkout only the entries COMMIT does not hold (the build's outputs;
#      never a tracked path, never through a symlinked parent; files come out
#      root-owned); re-runs the special-file and symlink checks on snap/;
#      checks each pin's sha256 there; refuses a .py beside a pinned file that
#      is not pinned; runs the closure scan; mounts an empty read-only tmpfs
#      over the builds directory, shea's home, /var/tmp, /dev/shm and
#      /run/user/UID; then runs, from snap/,
#        env -i PATH=/var/lib/chirality-seal-root/bin:/usr/sbin:/usr/bin:/sbin:/bin
#          HOME=/tmp TMPDIR=/tmp LANG=C.UTF-8 LC_ALL=C.UTF-8 CHIRALITY_SEAL_ROOT=1
#          bash --noprofile --norc ./tools/test/placement.sh </dev/null
#      with no arguments, the way run-tests.sh's run_phase calls a phase;
#   5. on any exit of the parent the trap writes cgroup.kill on the leaf,
#      reports one line (rc, seconds, peak, cap, oom kills) and removes it.
#
# Python. python, python3 and every python3.N on the run's PATH is a shim in
# the root-only bin/ that execs the real interpreter, resolved by the helper
# under its fixed PATH, with -I: no script directory on sys.path, no user
# site, no PYTHON* variable. The scan refuses python by an absolute path,
# which would pass the shim by.
#
# The contract this sets on placement.sh (E360 step 0 builds against it): the
# compiler, the probe images and the mutant copies are built beforehand, as
# shea, by remote.sh's contained COMMAND; under this helper the phase finds
# them in the tree (the overlay) and builds nothing. The tree carries no .git.
# The snapshot is noexec, so nothing in it is executed directly: images are
# staged into the phase's own /mnt tmpfs (E360 SPEC §4) and started through
# setpriv at 65534. Its closure must be static: mutant.sh's
# `bash "$MUT_HERE/$2"` (mutant_red) is a form the scan cannot resolve, so
# while mutant.sh is pinned, install refuses until that form leaves it or a
# reviewed MAPS entry resolves it.
#
# Escalation paths closed:
#   - an arbitrary command, shell or path: the helper takes run or dry-run, one
#     NAME checked by character class and one 40-hex COMMIT; no argument
#     reaches placement.sh;
#   - a substituted script: every pinned path is read from COMMIT's objects,
#     never from the checkout, and its sha256 checked after extraction against
#     the pin taken at install from a named commit; absent pins held absent;
#   - a file the pinned code reaches outside the pin: the closure scan, at
#     install and in every run, refuses any reach past PINNED and any word it
#     cannot resolve;
#   - the live tree changing under the copy: code comes from git objects,
#     whose bytes are their id, so shea cannot change them in place; the
#     overlay never replaces a path COMMIT holds;
#   - shea's repository as code: none of its hooks, config, attributes,
#     fsmonitor or filters is read; only its objects, through alternates;
#   - Python module hijack: -I through the shims; an unpinned .py beside a
#     pinned file refuses the run; a non-stdlib import refuses at the scan;
#   - code pointed back at shea's tree (JB_REPO, an absolute path): env -i
#     clears every variable; the scan refuses absolute paths and assignments
#     to VARS names outside their owner; the builds directory, shea's home,
#     /var/tmp, /dev/shm and /run/user/UID are covered by empty read-only
#     mounts before placement.sh starts;
#   - path tricks: realpath equality for the builds directory and the
#     checkout; ownership by shea; the overlay refuses a symlinked parent; a
#     symlink resolving outside the tree is refused before and after the copy;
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
#     in it, and the mount namespace and every tmpfs go with the last process;
#     the parent's trap writes cgroup.kill; a stale leaf is reaped by the next
#     run;
#   - writes to a persistent filesystem: the snapshot, /tmp and placement.sh's
#     own /mnt tmpfs live only in the run's mount namespace;
#   - two runs at once: flock;
#   - install-time code: git runs as root only in the scratch repository, and
#     only reads objects; the sudoers file is checked by visudo before it stays.
#
# Escalation paths left open:
#   - the pinned files themselves run as root with every capability: what
#     placement.sh and the scripts it sources do is root's act. The pin moves
#     the trust to the author's review at install: it must show that root
#     executes no file built in the checkout (the compiler, an image, a
#     mutant) and starts every subject through setpriv at 65534 with groups
#     cleared. The scan sees only the source, ., bash, sh, python3, exec and
#     import forms, never a command run by a variable path (judge.sh's
#     "$JB_REPO/bin/chirality-bin") or a pinned Python file's subprocess;
#   - the scan reads shell statically and over-approximates: a form inside
#     eval, or a command word assembled at run time, is not seen; the review
#     must refuse such code in a pinned file;
#   - unpinned files are data root reads: images, samples, prog files and the
#     overlay's build outputs are shea's bytes, parsed by bash and python3 as
#     root inside the pinned code; the overlay copies them from the live tree,
#     so they may change during the copy;
#   - host paths shea can write outside the builds directory, its home, /tmp,
#     /var/tmp, /dev/shm and /run/user/UID stay visible in the run's mount
#     namespace; only the scan's refusal of absolute paths keeps pinned code
#     off them;
#   - uid 65534 and gid 4242 in the initial user namespace: subjects run as the
#     host's nobody uid, and the mount namespace is a copy of the host's, so a
#     host file owned by 65534 or group 4242 is reachable to them (E360's
#     host-stop refuses 4242 in /etc/group or a subgid range, not on files);
#   - the kernel's unprivileged surface, reached without a user-namespace
#     barrier: shea already holds it as a local user;
#   - git's object and pack parsers and tar run as root over shea's bytes;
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
SHIM=$VARD/bin
CG=/sys/fs/cgroup
SG=$CG/chirality-seal
LOCK=/run/chirality-seal-root.lock
SCRIPT=tools/test/placement.sh
HELPER=tools/contain/shredtower-seal-root.sh
# The closure of placement.sh (see "The pin set"): judge.sh sources
# bin/chirality-resolve.sh, mutant.sh sources judge.sh and the resolver.
PINNED="tools/test/placement.sh tools/test/mutant.sh tools/test/judge.sh bin/chirality-resolve.sh tools/test/samples/e360/observe.py tools/bench/step-count.py"
ENVRUN="PATH=$SHIM:/usr/sbin:/usr/bin:/sbin:/bin HOME=/tmp TMPDIR=/tmp LANG=C.UTF-8 LC_ALL=C.UTF-8 CHIRALITY_SEAL_ROOT=1"
DEF_MB=4096 DEF_SECS=1800 DEF_SNAPMB=2048 DEF_PIDS=4096

# The closure scan: argv ROOT PIN...; prints "reach FILE TARGET" per resolved
# form, one refusal line per finding on stderr; exit 1 on any finding.
# VARS: a variable, the path it names (relative to the tree), its owning file.
# MAPS: a reviewed (file, word) form and the pinned path it reaches.
# shellcheck disable=SC2016 # Python code, not shell expansions
SCAN_PY='
import os, re, shlex, sys
root, pins = sys.argv[1], sys.argv[2:]
pinset = set(pins)
VARS = {"JB_REPO": (".", "tools/test/judge.sh"), "MUT_REPO": (".", "tools/test/mutant.sh"),
        "MUT_HERE": ("tools/test", "tools/test/mutant.sh")}
MAPS = {("tools/test/mutant.sh", "$tree/bin/chirality-resolve.sh"): "bin/chirality-resolve.sh"}
SYSD = ("/usr/", "/bin/", "/sbin/", "/lib/", "/lib64/")
POS = (r"(?:^|[;&|({`!\x22\x27]|\$\(|\b(?:then|do|else|elif|if|while|until|exec|command|builtin|time|nice|xargs"
       r"|env(?:\s+-\S+)*(?:\s+\w+=\S*)*|timeout(?:\s+-[sk]\s+\S+|\s+--?[\w-]+)*\s+\S+))\s*")
WORD = r"((?:/\S*/)?(?:source|bash|sh|dash)|\.|(?:/\S*/)?python[\d.]*|exec)(?=\s|$)"
FORM = re.compile(r"(?=(" + POS + ")" + WORD + r")")
SHELLS = ("source", "bash", "sh", "dash", ".")
bad = []
cur = ["", 0]
def refuse(why):
    bad.append("%s:%d: %s" % (cur[0], cur[1], why))
def toks(rest):
    try:
        lx = shlex.shlex(rest, posix=True, punctuation_chars=";&|()<>")
        lx.whitespace_split = True
        out = list(lx)
    except ValueError:
        out = rest.split()
    for i, t in enumerate(out):
        if t and set(t) <= set(";&|()"):
            return out[:i]
    return out
def redirect(t):
    return bool(t) and (t[0][:1] in "<>" or (t[0].isdigit() and len(t) > 1 and t[1][:1] in "<>"))
def resolve(tok, cmd=False):
    f = cur[0]
    if (f, tok) in MAPS:
        tgt = MAPS[(f, tok)]
    else:
        x = re.sub(r"\$\(\s*dirname\s+\$\{?(?:BASH_SOURCE(?:\[0\])?(?::-\$0)?|0)\}?\s*\)", os.path.dirname(f) or ".", tok)
        x = re.sub(r"\$\{?(\w+)\}?", lambda m: VARS[m.group(1)][0] if m.group(1) in VARS else m.group(0), x)
        if "$" in x or "`" in x or x.startswith("~"):
            return refuse("cannot resolve %s" % tok)
        if cmd and "/" not in x:
            return
        if x.startswith("/"):
            if x.startswith(SYSD):
                return
            return refuse("absolute path outside the system directories: %s" % tok)
        tgt = os.path.normpath(x)
        if tgt == "." or tgt.startswith(".."):
            return refuse("leaves the tree: %s" % tok)
    fp = os.path.join(root, tgt)
    if os.path.islink(fp) or not os.path.isfile(fp):
        return refuse("reaches %s, not a regular file in the tree" % tgt)
    if tgt not in pinset:
        return refuse("reaches %s, which is not pinned" % tgt)
    print("reach", f, tgt)
def form(word, t):
    base = word.rsplit("/", 1)[-1]
    if base.startswith("python"):
        if "/" in word:
            return refuse("python by an absolute path passes the -I shim by: %s" % word)
        while t and t[0].startswith("-") and t[0] != "-":
            o = t.pop(0)
            if o == "-c":
                return
            if o == "-m":
                m = t[0] if t else ""
                if m.split(".")[0] not in sys.stdlib_module_names:
                    refuse("python -m outside the standard library: %s" % m)
                return
            if o in ("-W", "-X") and t:
                t.pop(0)
        if not t or redirect(t) or t[0] == "-":
            return refuse("python reads code it cannot name")
        return resolve(t[0])
    if base == "exec":
        if not t or redirect(t) or t[0].rsplit("/", 1)[-1] in SHELLS or t[0].rsplit("/", 1)[-1].startswith("python"):
            return
        if t[0].startswith("-"):
            return refuse("exec with an option")
        return resolve(t[0], cmd=True)
    while t and t[0][:1] in "-+" and base != "." and base != "source":
        o = t.pop(0)
        if not o.startswith("--") and "c" in o[1:]:
            return
        if o in ("-o", "+o", "-O", "+O") and t:
            t.pop(0)
    if not t or redirect(t):
        return refuse("%s reads code it cannot name" % base)
    resolve(t[0])
def scan_sh(f, text):
    lines = text.split("\n")
    i = 0
    while i < len(lines):
        n, L = i + 1, lines[i]
        while L.endswith("\\") and i + 1 < len(lines):
            i += 1
            L = L[:-1] + " " + lines[i]
        i += 1
        cur[1] = n
        if L.lstrip().startswith("#"):
            continue
        for v, (val, owner) in VARS.items():
            if f != owner and re.search(r"(?:^|[\s;&|(])" + v + "=", L):
                refuse("assigns %s, which only %s may set" % (v, owner))
        seen = set()
        for m in FORM.finditer(L):
            if m.start(2) in seen:
                continue
            seen.add(m.start(2))
            form(m.group(2), toks(L[m.end(2):]))
def scan_py(f, text):
    for n, L in enumerate(text.split("\n"), 1):
        cur[1] = n
        s = L.strip()
        if s.startswith("#"):
            continue
        if re.search(r"\b(?:__import__|importlib|runpy)\b", s):
            refuse("dynamic import")
        m = re.match(r"(?:from\s+(\S+)\s+import\b|import\s+(.+))", s)
        if not m:
            continue
        names = [m.group(1)] if m.group(1) else [x.split()[0] for x in m.group(2).split(",") if x.split()]
        for x in names:
            x = x.strip("()\\")
            if x.startswith("."):
                refuse("relative import %s" % x)
            elif x.split(".")[0] not in sys.stdlib_module_names:
                refuse("import outside the standard library: %s" % x)
for f in pins:
    cur[:] = [f, 0]
    fp = os.path.join(root, f)
    if not os.path.lexists(fp):
        continue
    if os.path.islink(fp) or not os.path.isfile(fp):
        refuse("not a regular file")
        continue
    with open(fp, encoding="utf-8", errors="replace") as h:
        (scan_py if f.endswith(".py") else scan_sh)(f, h.read())
for b in bad:
    print("seal-root: refused: closure: " + b, file=sys.stderr)
sys.exit(1 if bad else 0)
'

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
  C_HOME=$(getent passwd "$C_USER" | cut -d: -f6)
  return 0
}

# defaults for an uninstalled dry run: the calling user, the default caps.
default_conf() {
  if [ "$(id -u)" = 0 ]; then C_USER=${CHIRALITY_BUILD_USER:-shea}; else C_USER=$(id -un); fi
  C_UID=$(id -u "$C_USER") && C_GID=$(id -g "$C_USER") || die "no user $C_USER"
  C_HOME=$(getent passwd "$C_USER" | cut -d: -f6)
  C_BUILDS=$(realpath -e "$C_HOME/chirality-builds") || die "no $C_HOME/chirality-builds"
  C_MB=$DEF_MB C_SECS=$DEF_SECS C_SNAPMB=$DEF_SNAPMB C_PIDS=$DEF_PIDS C_COMMIT=none C_PINS=""
}

check_commit() {
  printf '%s' "$1" | grep -qx '[0-9a-f]\{40\}' || die "bad commit '$1' (40 hex)"
}

# check_checkout NAME COMMIT: sets DIR, or refuses.
check_checkout() {
  name=$1
  case "$name" in ''|.*|-*|*[!A-Za-z0-9._-]*|repo.git) die "bad name '$name'" ;; esac
  [ ${#name} -le 64 ] || die "name longer than 64"
  check_commit "$2"
  [ "$(realpath -e "$C_BUILDS" 2>/dev/null)" = "$C_BUILDS" ] || die "$C_BUILDS is not its own realpath"
  [ "$(stat -c %u "$C_BUILDS")" = "$C_UID" ] || die "$C_BUILDS not owned by $C_USER"
  DIR=$C_BUILDS/$name
  [ -d "$DIR" ] && [ ! -L "$DIR" ] || die "no checkout $DIR"
  [ "$(realpath -e "$DIR")" = "$DIR" ] || die "$DIR is not its own realpath"
  [ "$(stat -c %u "$DIR")" = "$C_UID" ] || die "$DIR not owned by $C_USER"
  [ -f "$DIR/.git/HEAD" ] && [ ! -L "$DIR/.git/HEAD" ] && [ "$(head -c 41 "$DIR/.git/HEAD")" = "$2" ] \
    || die "$DIR is not checked out at $2"
}

# check_tree ROOT [owner]: no special file, no newline in a name, no escaping
# symlink, and with owner, every entry outside .git owned by C_UID.
check_tree() {
  r=$1
  [ "$(cat /proc/sys/fs/protected_hardlinks)" = 1 ] || die "fs.protected_hardlinks is not 1"
  if [ "${2:-}" = owner ]; then
    b=$(find "$r" -path "$r/.git" -prune -o ! -user "$C_UID" -print -quit)
    [ -z "$b" ] || die "not owned by $C_USER: ${b#"$r"/}"
  fi
  b=$(find "$r" -path "$r/.git" -prune -o -name '*
*' -print -quit)
  [ -z "$b" ] || die "a name holds a newline under $r"
  b=$(find "$r" -path "$r/.git" -prune -o ! -type f ! -type d ! -type l -print -quit)
  [ -z "$b" ] || die "special file: ${b#"$r"/}"
  find "$r" -path "$r/.git" -prune -o -type l -exec sh -c '
    for l; do t=$(realpath -m -- "$l"); case "$t" in "$0"/*) ;; *) echo "seal-root: refused: symlink leaves the tree: ${l#"$0"/}" >&2; exit 1 ;; esac; done
  ' "$r" {} + || exit 2
}

# gitr ARGS: git as the caller over the scratch repository $G only.
gitr() {
  env -i PATH=/usr/bin:/bin HOME="$G/home" GIT_CONFIG_NOSYSTEM=1 GIT_CONFIG_GLOBAL=/dev/null \
    GIT_ATTR_NOSYSTEM=1 GIT_TERMINAL_PROMPT=0 GIT_PAGER=cat \
    git -c safe.directory="$G/repo.git" -c core.hooksPath=/dev/null -c core.fsmonitor=false \
      -c core.attributesFile=/dev/null --git-dir="$G/repo.git" "$@"
}

# frozen COMMIT DEST: COMMIT's tree, from repo.git's objects only, into DEST;
# refuses a COMMIT that neither equals nor descends from the installed one.
frozen() {
  repo=$C_BUILDS/repo.git
  [ -d "$repo/objects" ] && [ ! -L "$repo" ] || die "no $repo"
  G=$(mktemp -d "${TMPDIR:-/tmp}/seal-git.XXXXXX") || fail "no scratch directory for git"
  mkdir "$G/home" "$G/repo.git"
  gitr init -q --bare --template= "$G/repo.git" >/dev/null || fail "git init of the scratch repository"
  mkdir -p "$G/repo.git/objects/info"
  printf '%s\n' "$repo/objects" > "$G/repo.git/objects/info/alternates"
  gitr cat-file -e "$1^{commit}" 2>/dev/null || die "$1 is not a commit in $repo"
  if [ "$C_COMMIT" != none ]; then
    gitr merge-base --is-ancestor "$C_COMMIT" "$1" 2>/dev/null \
      || die "$1 neither equals nor descends from the installed commit $C_COMMIT"
  fi
  gitr archive --format=tar "$1" > "$G/tree.tar" || fail "git archive of $1"
  tar -x --no-same-owner --no-same-permissions -C "$2" -f "$G/tree.tar" || fail "extracting $1"
  rm -rf "$G"; G=''
}

# overlay FROM TO: every entry of FROM (outside .git) that TO lacks, copied
# without following a symlink; never a path TO holds, never through a parent
# that is not a real directory of TO.
overlay() {
  ( cd "$1" && find . -path ./.git -prune -o -print ) | while IFS= read -r p; do
    p=${p#./}; [ "$p" != . ] || continue
    t=$2/$p
    if [ -e "$t" ] || [ -L "$t" ]; then continue; fi
    par=$(dirname "$t")
    [ -d "$par" ] && [ ! -L "$par" ] && [ "$(realpath -e "$par")" = "$par" ] || die "overlay: parent of $p is not a directory of the snapshot"
    if [ -d "$1/$p" ] && [ ! -L "$1/$p" ]; then mkdir "$t"; else cp -P -- "$1/$p" "$t"; fi || fail "overlay: copy of $p"
  done || exit $?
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

# check_beside ROOT: no unpinned .py (or package) beside a pinned file.
check_beside() {
  r=$1
  for d in $(for p in $PINNED; do dirname "$p"; done | sort -u); do
    [ -d "$r/$d" ] || continue
    for f in $(find "$r/$d" -maxdepth 1 -name '*.py'; find "$r/$d" -mindepth 2 -maxdepth 2 -name __init__.py); do
      rel=${f#"$r"/}
      case " $PINNED " in *" $rel "*) ;; *) die "unpinned $rel beside a pinned file" ;; esac
    done
  done
}

# check_closure ROOT: the scan over ROOT; quiet unless it refuses.
check_closure() {
  # shellcheck disable=SC2086 # PINNED is the fixed list, split on purpose
  python3 -I -c "$SCAN_PY" "$1" $PINNED >/dev/null || die "a pinned file reaches past the pin set"
}

plan() {
  cat <<EOF
seal-root plan for $DIR at $COMMIT (conf commit $C_COMMIT)
  lock     $LOCK
  cgroup   $SG/run-PID  memory.max ${C_MB}M  memory.swap.max 0  pids.max $C_PIDS
  deadline timeout -s KILL $C_SECS
  ns       unshare --mount --propagation private --pid --fork --kill-child --mount-proc -- $SELF _inner $name $COMMIT
  tmpfs    /tmp (1777, nosuid, nodev); $VARD (0755, root, nosuid, nodev): bin/ shims, snap/ (size ${C_SNAPMB}m, nosuid, nodev, noexec)
  source   git archive $COMMIT from $C_BUILDS/repo.git objects into $SNAP, then the checkout's untracked entries
  python   $SHIM/python3 -> $(realpath -e "$(command -v python3)") -I
  hide     $C_BUILDS $C_HOME /var/tmp /dev/shm /run/user/$C_UID (empty read-only tmpfs)
  exec     cd $SNAP && env -i $ENVRUN bash --noprofile --norc ./$SCRIPT </dev/null
EOF
}

# build_snapshot DEST: the frozen tree, the overlay, then every check on DEST.
build_snapshot() {
  frozen "$COMMIT" "$1"
  overlay "$DIR" "$1"
  check_tree "$1"
  check_pins "$1" >&2 || { PINS_BAD=1; [ "$MODE" = dry ] || die "pins do not match (conf commit $C_COMMIT)"; }
  check_beside "$1"
  check_closure "$1"
}

dry_run() {
  [ $# -eq 2 ] || die "usage: dry-run NAME COMMIT"
  if load_conf; then src=installed; else default_conf; src="not installed"; fi
  check_checkout "$1" "$2"; COMMIT=$2
  check_tree "$DIR" owner
  D=$(mktemp -d "${TMPDIR:-/tmp}/seal-dry.XXXXXX") || fail "no scratch directory"
  trap 'rm -rf "$D" ${G:+"$G"}' EXIT
  MODE=dry PINS_BAD=0
  build_snapshot "$D"
  plan
  [ "$PINS_BAD" = 0 ] || { echo "seal-root: dry run: would refuse: pins do not match ($src)"; exit 2; }
  [ "$src" = installed ] || { echo "seal-root: dry run: would refuse: helper not installed"; exit 2; }
  echo "seal-root: dry run: would run"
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
  [ $# -eq 2 ] || die "usage: run NAME COMMIT"
  [ "$(id -u)" = 0 ] || die "run is root's, through sudo"
  load_conf || fail "not installed ($CONF absent)"
  [ "${SUDO_UID:-}" = "$C_UID" ] || die "run through sudo, as $C_USER"
  check_checkout "$1" "$2"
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
    "$SELF" _inner "$name" "$2" </dev/null 9>&-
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

# shims: python, python3 and each python3.N in the fixed PATH, as -I wrappers.
shims() {
  real=$(realpath -e "$(command -v python3)") || fail "no python3"
  for n in python python3 $(for d in /usr/bin /bin; do ls "$d" 2>/dev/null; done | grep -x 'python3\.[0-9]*' | sort -u); do
    printf '#!/bin/sh\nexec %s -I "$@"\n' "$real" > "$SHIM/$n"
    chmod 0755 "$SHIM/$n"
  done
}

inner() {
  [ $# -eq 2 ] || die "usage: _inner NAME COMMIT"
  [ "$$" = 1 ] && [ "$(id -u)" = 0 ] || die "_inner runs only as a seal run's namespace init"
  load_conf || fail "not installed"
  check_checkout "$1" "$2"; COMMIT=$2 MODE=run
  mount -t tmpfs -o mode=1777,nosuid,nodev,size=1024m chirality-seal-tmp /tmp || fail "no tmpfs over /tmp"
  mount -t tmpfs -o mode=0755,uid=0,gid=0,nosuid,nodev,size=16m chirality-seal-var "$VARD" || fail "no tmpfs on $VARD"
  mkdir -m 0755 "$SNAP" "$SHIM"
  mount -t tmpfs -o "mode=0755,uid=0,gid=0,nosuid,nodev,noexec,size=${C_SNAPMB}m" chirality-seal-snap "$SNAP" \
    || fail "no tmpfs on $SNAP"
  shims
  check_tree "$DIR" owner
  umask 022
  build_snapshot "$SNAP"
  cd "$SNAP"
  for d in "$C_BUILDS" "$C_HOME" /var/tmp /dev/shm "/run/user/$C_UID"; do
    [ -d "$d" ] || continue
    mount -t tmpfs -o ro,mode=0555,size=4k,nosuid,nodev,noexec chirality-seal-hide "$d" || fail "cannot hide $d"
  done
  # shellcheck disable=SC2086 # ENVRUN is the fixed allow-list, split on purpose
  env -i $ENVRUN bash --noprofile --norc "./$SCRIPT" </dev/null
  exit $?
}

install_() {
  [ "$(id -u)" = 0 ] || die "install is root's"
  [ $# -eq 1 ] || die "usage: install COMMIT (40 hex)"
  check_commit "$1"
  commit=$1
  C_USER=${CHIRALITY_BUILD_USER:-shea}
  C_UID=$(id -u "$C_USER") && C_GID=$(id -g "$C_USER") || die "no user $C_USER"
  h=$(getent passwd "$C_USER" | cut -d: -f6)
  C_BUILDS=$(realpath -e "$h/chirality-builds") || die "no $h/chirality-builds"
  [ "$(stat -c %u "$C_BUILDS")" = "$C_UID" ] || die "$C_BUILDS not owned by $C_USER"
  C_COMMIT=none
  X=$(mktemp -d) || fail "no scratch directory"
  trap 'rm -rf "$X" ${G:+"$G"}' EXIT
  mkdir "$X/tree"
  frozen "$commit" "$X/tree"
  T=$X/conf H=$X/tree/$HELPER
  {
    echo "user $C_USER"; echo "uid $C_UID"; echo "gid $C_GID"; echo "builds $C_BUILDS"
    echo "mb ${CHIRALITY_SEAL_MB:-$DEF_MB}"; echo "secs ${CHIRALITY_SEAL_SECONDS:-$DEF_SECS}"
    echo "snap_mb $DEF_SNAPMB"; echo "pids $DEF_PIDS"; echo "commit $commit"
    for p in $PINNED; do
      f=$X/tree/$p
      if [ -e "$f" ] || [ -L "$f" ]; then
        [ -f "$f" ] && [ ! -L "$f" ] || die "$p at $commit is not a regular file"
        echo "pin $(sha256sum < "$f" | cut -d' ' -f1) $p"
      else echo "pin - $p"; fi
    done
  } > "$T"
  grep -q "^pin [0-9a-f]\{64\} $SCRIPT\$" "$T" || die "$commit has no $SCRIPT"
  [ -f "$H" ] && [ ! -L "$H" ] || die "$commit has no $HELPER"
  check_beside "$X/tree"
  check_closure "$X/tree"
  sh -n "$H" || die "$HELPER at $commit does not parse"
  install -m 0755 -o root -g root "$H" "$SELF"
  install -m 0644 -o root -g root "$T" "$CONF"
  install -d -m 0755 -o root -g root "$VARD"
  echo "$C_USER ALL=(root) NOPASSWD: $SELF run *, $SELF dry-run *" > "$X/sudoers"
  visudo -cf "$X/sudoers" >/dev/null || die "sudoers rule does not check"
  install -m 0440 -o root -g root "$X/sudoers" "$SUDOERS"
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
  *) echo "usage: $0 install COMMIT | remove | run NAME COMMIT | dry-run NAME COMMIT" >&2; exit 2 ;;
esac
