#!/usr/bin/env python3
# scriba-puffer-smoke — PTY smoke for scriba's puffers, dirty guard and keybind sheet.
#
# Python is a HARNESS here: it drives a terminal. It compiles nothing (BUILD RULE).
# Usage:  python3 tools/scriba-edit-smoke/scriba-puffer-smoke.py <scriba-elf> <frames-out>
#
# PTY scaffolding (pty.fork / TIOCSWINSZ / one-byte-at-a-time send / drain) is
# copied from scriba-edit-smoke.py beside it. The session: open two files, :ls
# lists both, :bn switches, modify one, :q is refused with the reason in the
# status row, M-h opens the sheet (two or more section headers), /save filters
# it to rows containing "save", q closes it, :wq writes the modified file.
#
# <frames-out> gets one decoded frame per step (screen rows rebuilt from the
# cursor-goto sequences); <frames-out>.raw/ keeps every step's raw bytes. The
# exit code is the number of failed checks.

import pty, os, sys, time, select, re, struct, fcntl, termios, signal

if len(sys.argv) < 3:
    print("usage: python3 tools/scriba-edit-smoke/scriba-puffer-smoke.py <scriba-elf> <frames-out>",
          file=sys.stderr)
    print("  builds nothing: hand it a scriba ELF built with bin/chirality compile.", file=sys.stderr)
    sys.exit(2)
ELF = os.path.abspath(sys.argv[1])
OUT = sys.argv[2]
RAW = OUT + ".raw"
HOME = "/tmp/scriba-puffer-smoke-home"
ROWS, COLS = 24, 120

os.makedirs(HOME, exist_ok=True)
for f in os.listdir(HOME):
    os.unlink(os.path.join(HOME, f))
os.makedirs(RAW, exist_ok=True)
with open(os.path.join(HOME, "a.txt"), "w") as f:
    f.write("alpha\n")
with open(os.path.join(HOME, "b.txt"), "w") as f:
    f.write("beta\n")

pid, fd = pty.fork()
if pid == 0:
    os.environ["TERM"] = "xterm-256color"
    os.environ["HOME"] = HOME
    os.execv("/bin/bash", ["bash", "-c", "cd %s && exec %s" % (HOME, ELF)])
fcntl.ioctl(fd, termios.TIOCSWINSZ, struct.pack("HHHH", ROWS, COLS, 0, 0))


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


def send(s, per=0.1, whole=False):
    if whole:                      # M-h: ESC and h in one write, inside the 80 ms ESC window
        os.write(fd, s)
        return
    for ch in s:
        try:
            os.write(fd, bytes([ch]))
        except OSError:
            return
        time.sleep(per)


GOTO = re.compile(rb"\x1b\[(\d+);(\d+)H")
CSI = re.compile(rb"\x1b\[[0-9;?]*[ -/]*[@-~]")


def screen(raw, screen_rows):
    """Replay raw bytes onto a row map: ESC[2J clears, ESC[r;cH moves, ESC[K
    clears to end of line, text overwrites from the cursor. Enough for scriba,
    which positions every segment it draws."""
    rows = dict(screen_rows)
    r, c = 1, 1
    i = 0
    while i < len(raw):
        if raw.startswith(b"\x1b[2J", i):
            rows = {}
            i += 4
            continue
        m = GOTO.match(raw, i)
        if m:
            r, c = int(m.group(1)), int(m.group(2))
            i = m.end()
            continue
        if raw.startswith(b"\x1b[K", i):
            line = rows.get(r, "")
            rows[r] = line[:c - 1]
            i += 3
            continue
        m = CSI.match(raw, i)
        if m:
            i = m.end()
            continue
        if raw[i] == 0x1b:
            i += 1
            continue
        j = i
        while j < len(raw) and raw[j] != 0x1b:
            j += 1
        text = raw[i:j].decode("utf-8", "replace").replace("\r", "").replace("\n", "").replace("\x07", "")
        line = rows.get(r, "")
        if len(line) < c - 1:
            line = line + " " * (c - 1 - len(line))
        rows[r] = line[:c - 1] + text + line[c - 1 + len(text):]
        c += len(text)
        i = j
    return rows


frames = []
state = {}


def step(label, keys, wait=0.6, whole=False):
    global state
    if keys is not None:
        send(keys, whole=whole)
        time.sleep(wait)
    raw = drain()
    with open(os.path.join(RAW, label + ".bin"), "wb") as f:
        f.write(raw)
    state = screen(raw, state)
    frames.append((label, dict(state)))
    return state


def status(rows):
    return rows.get(ROWS, "")


checks = []


def check(name, ok, detail=""):
    checks.append((name, bool(ok), detail))


step("00-init", None)
step("01-open-a", b":e a.txt\r")
s = step("02-open-b", b":e b.txt\r")
check("b.txt shown as puffer 2/2", "b.txt (2/2)" in status(s), status(s).strip())
s = step("03-ls", b":ls\r")
body = "\n".join(s.get(r, "") for r in range(1, ROWS))
check(":ls lists a.txt and b.txt", "a.txt" in body and "b.txt" in body and ":ls" in body)
step("04-ls-dismiss", b" ")
s = step("05-bn", b":bn\r")
check(":bn switches to a.txt (1/2)", "a.txt (1/2)" in status(s), status(s).strip())
s = step("06-modify", b"iZZ\x1b")
check("a.txt marked modified", "modified" in status(s), status(s).strip())
s = step("07-q-refused", b":q\r", 1.0)
check(":q refused with the reason in the status row",
      "unsaved changes" in status(s) and "a.txt" in status(s), status(s).strip())
HEADS = ("Normal", "Insert", "Visual", "Command", "Emacs chords")


def heads_in(rows):
    return [rows.get(r, "").strip() for r in range(1, ROWS) if rows.get(r, "").strip() in HEADS]


s = step("08-sheet", b"\x1bh", 1.0, whole=True)
check("M-h opens the sheet at the Normal header", heads_in(s)[:1] == ["Normal"], str(heads_in(s)))
# Page to the end with SPC; the sheet is longer than the window, so the headers
# arrive by scrolling. Each page is one frame.
seen = list(heads_in(s))
for i in range(8):
    s = step("08-sheet-page%d" % (i + 1), b" ", 0.6)
    seen += [h for h in heads_in(s) if h not in seen]
check("paging the sheet reaches every section header", seen == list(HEADS), str(seen))
check("the last page footer reaches the last row",
      re.search(r"keys \d+-(\d+) of \1", status(s)) is not None, status(s).strip())
step("09-sheet-top", b"g", 0.6)
step("09-sheet-filter", b"/save", 0.8)
s = step("10-sheet-filter-keep", b"\r", 0.8)
bind_rows = [s.get(r, "") for r in range(1, ROWS)
             if s.get(r, "").startswith("  ") and s.get(r, "").strip()]
check("/save leaves only rows containing save",
      bind_rows and all("save" in b.lower() for b in bind_rows),
      "%d rows" % len(bind_rows))
check("the filtered sheet shows two or more section headers on one screen",
      len(heads_in(s)) >= 2, str(heads_in(s)))
check("/save footer names the filter", "filter: save" in status(s), status(s).strip())
s = step("11-sheet-close", b"q", 0.8)
check("q restores the puffer", "a.txt (1/2)" in status(s) and s.get(1, "").startswith("ZZalpha"),
      status(s).strip())
step("12-wq", b":wq\r", 1.2)

time.sleep(0.8)
tail = drain(1.0)
if tail:
    with open(os.path.join(RAW, "13-tail.bin"), "wb") as f:
        f.write(tail)

status_line = None
for _ in range(20):
    try:
        w, st = os.waitpid(pid, os.WNOHANG)
    except ChildProcessError:
        status_line = "reaped-elsewhere"
        break
    if w == pid:
        status_line = "exited rc=%d" % (st >> 8) if os.WIFEXITED(st) else "signalled %r" % st
        break
    time.sleep(0.2)
if status_line is None:
    status_line = "STILL RUNNING after :wq -- killed"
    os.kill(pid, signal.SIGKILL)
    try:
        os.waitpid(pid, 0)
    except ChildProcessError:
        pass
try:
    os.close(fd)
except OSError:
    pass

a_txt = open(os.path.join(HOME, "a.txt")).read()
b_txt = open(os.path.join(HOME, "b.txt")).read()
check(":wq exits rc=0", status_line == "exited rc=0", status_line)
check(":wq wrote a.txt", a_txt == "ZZalpha\n", repr(a_txt))
check("b.txt untouched", b_txt == "beta\n", repr(b_txt))

with open(OUT, "w") as f:
    for label, rows in frames:
        f.write("===== %s =====\n" % label)
        for r in range(1, ROWS + 1):
            f.write("%2d|%s\n" % (r, rows.get(r, "").rstrip()))
    f.write("===== checks =====\n")
    for name, ok, detail in checks:
        f.write("%s  %s  %s\n" % ("PASS" if ok else "FAIL", name, detail))
    f.write("===== status =====\n%s\n" % status_line)

failed = [c for c in checks if not c[1]]
for name, ok, detail in checks:
    print("%s  %s  %s" % ("PASS" if ok else "FAIL", name, detail))
print("wrote", OUT, "| raw frames in", RAW, "|", status_line, "|", len(failed), "failed")
sys.exit(len(failed))
