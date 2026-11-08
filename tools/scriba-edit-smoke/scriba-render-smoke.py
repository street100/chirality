#!/usr/bin/env python3
# scriba-render-smoke: PTY smoke for the chiral mode renderer.
#
# Python is a HARNESS here: it drives a terminal. It compiles nothing (BUILD RULE).
# Usage:  python3 tools/scriba-edit-smoke/scriba-render-smoke.py <scriba-elf> <frame-out>
#
# Opens prog/scriba/samples/render-fixture.chiral with :e, keeps the frame's raw
# SGR bytes, and asserts on them. PTY scaffolding is copied from
# tools/scriba-edit-smoke/scriba-edit-smoke.py. Exit status 0 is the gate.

import pty, os, sys, time, select, re, struct, fcntl, termios, signal

if len(sys.argv) < 3:
    print("usage: python3 tools/scriba-edit-smoke/scriba-render-smoke.py <scriba-elf> <frame-out>",
          file=sys.stderr)
    sys.exit(2)
ELF = os.path.abspath(sys.argv[1])
OUT = sys.argv[2]
ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), "..", ".."))
FIXTURE = os.path.join(ROOT, "prog", "scriba", "samples", "render-fixture.chiral")
HOME = "/tmp/scriba-render-smoke-home"
ESC = "\x1b"

os.makedirs(HOME, exist_ok=True)

pid, fd = pty.fork()
if pid == 0:
    os.environ["TERM"] = "xterm-256color"
    os.environ["HOME"] = HOME
    os.execv("/bin/bash", ["bash", "-c", "cd %s && exec %s" % (HOME, ELF)])
fcntl.ioctl(fd, termios.TIOCSWINSZ, struct.pack("HHHH", 40, 120, 0, 0))


def drain(timeout=1.5):
    out = b""
    while True:
        r, _, _ = select.select([fd], [], [], timeout)
        if not r:
            break
        try:
            d = os.read(fd, 65536)
        except OSError:
            break
        if not d:
            break
        out += d
        timeout = 0.4
    return out


def send(s, per=0.03):
    for ch in s:
        try:
            os.write(fd, bytes([ch]))
        except OSError:
            return
        time.sleep(per)


drain()
send((":e %s\r" % FIXTURE).encode(), 0.03)
time.sleep(0.8)
frame = drain().decode("utf-8", "replace")
send(b":q!\r")
time.sleep(0.8)
drain(1.0)
for _ in range(20):
    try:
        w, st = os.waitpid(pid, os.WNOHANG)
    except ChildProcessError:
        break
    if w == pid:
        break
    time.sleep(0.2)
else:
    os.kill(pid, signal.SIGKILL)
try:
    os.close(fd)
except OSError:
    pass

# The last full repaint: everything after the final clear-screen.
clear = ESC + "[2J"
if clear in frame:
    frame = frame[frame.rindex(clear):]

# Replay the repaint into a cell map: (row, col) -> (char, attrs). SGR state
# persists across cursor moves, the way a terminal holds it, so a face opened
# before a segment's goto still paints that segment.
def sgr_apply(st, params):
    ps = [int(x) if x else 0 for x in params.split(";")] if params else [0]
    k = 0
    while k < len(ps):
        c = ps[k]
        if c == 0:
            st = {}
        elif c in (1, 3, 4, 7):
            st = dict(st, **{{1: "bold", 3: "italic", 4: "underline", 7: "reverse"}[c]: True})
        elif 30 <= c <= 37:
            st = dict(st, fg=c - 30)
        elif 40 <= c <= 47:
            st = dict(st, bg=c - 40)
        elif c in (38, 48) and k + 2 < len(ps) and ps[k + 1] == 5:
            st = dict(st, **{("fg" if c == 38 else "bg"): ps[k + 2]})
            k += 2
        k += 1
    return st


cells = {}
st, row, col = {}, 1, 1
for m in re.finditer(r"\x1b\[([0-9;?]*)([ -/]*[@-~])|([^\x1b])", frame, re.S):
    if m.group(3) is not None:
        ch = m.group(3)
        if ch in "\r\n":
            continue
        cells[(row, col)] = (ch, tuple(sorted(st.items())))
        col += 1
    elif m.group(2) == "H":
        a = (m.group(1) or "1;1").split(";")
        row, col = int(a[0] or 1), int(a[1] or 1) if len(a) > 1 else 1
    elif m.group(2) == "m":
        st = sgr_apply(st, m.group(1))


def row_text(r):
    cs = [c for (rr, c) in cells if rr == r]
    return "".join(cells.get((r, c), (" ", ()))[0] for c in range(1, max(cs) + 1)) if cs else ""


def attrs_at(r, needle):
    # The attributes on the first cell of `needle` on row r.
    k = row_text(r).find(needle)
    if k < 0:
        return None
    return dict(cells[(r, k + 1)][1])


def row_raw(r):
    out, last = [], None
    for c in range(1, len(row_text(r)) + 1):
        ch, a = cells.get((r, c), (" ", ()))
        if a != last:
            out.append("{%s}" % ",".join("%s=%s" % kv for kv in a))
            last = a
        out.append(ch)
    return "".join(out)


checks = []


def check(name, ok, detail):
    checks.append((name, bool(ok), detail))


lines = open(FIXTURE).read().split("\n")
# 1. a comment line carries the comment face: 256-colour fg 245, italic. Row 1 is the
#    cursor row, so it also carries the cur-line background (render.chiral cur-line face).
com = attrs_at(1, "; render fixture")
check("comment face", com is not None and com.get("fg") == 245 and com.get("italic") is True, "row 1 %r" % (com,))
# 2. a paren at depth 2 differs from one at depth 1. Row 3 is "  (lam (n) ...":
#    "(lam" opens depth 1, "(n)" opens depth 2.
p1 = attrs_at(3, "(lam")
p2 = attrs_at(3, "(n)")
check("paren depth", p1 is not None and p2 is not None and p1 != p2,
      "depth1 %r depth2 %r" % (p1, p2))
# 3. the gutter shows line numbers.
gut = [row_text(r) for r in range(1, len(lines))]
check("gutter numbers", all(re.match(r"\s*%d " % (i + 1), g) for i, g in enumerate(gut)),
      "rows %r" % (gut[:3],))
# 4. a keyword, a string holding a ;, a number and a quantity each carry a face.
kw = attrs_at(2, "def")
check("keyword face", kw and kw.get("fg") is not None, "def %r" % (kw,))
sa = attrs_at(5, '"hi; not a comment"')
sb = attrs_at(5, 'not a comment"')
check("string not comment", sa and sa == sb and sa != com, "string %r" % (sa,))
nm = attrs_at(6, "-12")
check("number face", nm and nm.get("fg") is not None, "-12 %r" % (nm,))
qt = attrs_at(4, "1 k")
check("quantity face", qt and qt.get("fg") is not None and qt != nm, "1 %r" % (qt,))

with open(OUT, "w") as f:
    f.write("===== rows ({attrs} where they change) =====\n")
    for r in range(1, len(lines) + 1):
        f.write("%2d | %s\n" % (r, row_raw(r)))
    f.write("===== rows (text) =====\n")
    for r in range(1, len(lines) + 1):
        f.write("%2d | %s\n" % (r, row_text(r)))
    f.write("===== checks =====\n")
    for name, ok, detail in checks:
        f.write("%s %s: %s\n" % ("PASS" if ok else "FAIL", name, detail))

bad = [c for c in checks if not c[1]]
print("wrote", OUT, "|", len(checks) - len(bad), "of", len(checks), "checks pass")
sys.exit(1 if bad else 0)
