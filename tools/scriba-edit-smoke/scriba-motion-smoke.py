#!/usr/bin/env python3
# scriba-motion-smoke — PTY check of { } D X in Normal and x % G { } o in Visual.
#
# Python is a HARNESS here: it drives a terminal. It compiles nothing (BUILD RULE).
# Usage:  python3 tools/scriba-edit-smoke/scriba-motion-smoke.py <scriba-elf> <frames-out>
#
# PTY scaffolding copied from scriba-edit-smoke.py in this directory. Each step
# asserts the cursor's row:col on the status line (1-indexed), and the edits
# assert the frame text. Exit 0 when every assertion holds.

import pty, os, sys, time, select, re, struct, fcntl, termios, signal, hashlib

if len(sys.argv) < 3:
    print("usage: python3 tools/scriba-edit-smoke/scriba-motion-smoke.py <scriba-elf> <frames-out>",
          file=sys.stderr)
    print("  builds nothing: hand it a scriba ELF built with bin/chirality compile.", file=sys.stderr)
    sys.exit(2)
ELF = sys.argv[1]
OUT = sys.argv[2]
HOME = "/tmp/scriba-motion-smoke-home"

os.makedirs(HOME, exist_ok=True)
for f in os.listdir(HOME):
    os.unlink(os.path.join(HOME, f))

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


def send(s, per=0.12):
    for ch in s:
        try:
            os.write(fd, bytes([ch]))
        except OSError:
            return
        time.sleep(per)


def strip(b):
    t = re.sub(rb"\x1b\[[0-9;?]*[ -/]*[@-~]", b"", b)
    return t.replace(b"\x1b", b"").decode("utf-8", "replace")



frames = []
checks = []
STATUS = re.compile(r"\[[A-Za-z]+\] (\d+):(\d+)")


def step(label, keys, want=None, wait=0.5, line_has=None, line_lacks=None):
    send(keys)
    time.sleep(wait)
    raw = drain()
    text = strip(raw)
    pos = STATUS.findall(text)
    got = "%s:%s" % pos[-1] if pos else None
    ok = True
    why = []
    if want is not None and got != want:
        ok = False
        why.append("cursor %s, wanted %s" % (got, want))
    if line_has is not None and line_has not in text:
        ok = False
        why.append("frame lacks %r" % line_has)
    if line_lacks is not None and line_lacks in text:
        ok = False
        why.append("frame holds %r" % line_lacks)
    frames.append((label, text, got))
    checks.append((label, ok, "; ".join(why) or ("cursor %s" % got)))


drain()                                              # startup frame
step("01-insert", b"i")
step("02-text", b"aaa\rbbb\r\rccc\rddd", want="5:4")   # line 3 is blank
step("03-normal", b"\x1b")
step("04-top", b"gg", want="1:1")
step("05-para-fwd", b"}", want="3:1")                # the blank line
step("06-para-fwd-end", b"}", want="5:4")            # no blank below: end of text
step("07-para-back", b"{", want="3:1")
step("08-para-back-top", b"{", want="1:1")           # no blank above: start of text
step("09-D", b"D", want="1:1", line_lacks="aaa")
step("10-jl", b"jl", want="2:2")
step("10-X", b"X", want="2:1", wait=1.0, line_lacks="bbb", line_has="bb")
step("11-visual", b"vl", want="2:2")
step("12-o", b"o", want="2:1")                       # point to the mark
step("13-o-back", b"o", want="2:2")
step("14-visual-x", b"x", wait=1.0, line_has="cccddd", line_lacks="b")  # both chars: inclusive
step("15-visual-G", b"ggvG", want="5:1")
step("16-off", b"\x1b")
step("17-sexp", b"o(f (g x) y)\x1b", want="6:12")
step("18-va(", b"Fxva(", want="6:8")                 # the (g x) span: mark 6:4, point on its )
step("19-vi(-d", b"\x1bFxvi(d", wait=1.0, line_has="(f () y)")
step("20-quit", b":q!\r", wait=1.0)

time.sleep(0.5)
status = None
for _ in range(20):
    try:
        w, st = os.waitpid(pid, os.WNOHANG)
    except ChildProcessError:
        status = "reaped-elsewhere"
        break
    if w == pid:
        status = "exited rc=%d" % (st >> 8) if os.WIFEXITED(st) else "signalled %r" % st
        break
    time.sleep(0.2)
if status is None:
    status = "STILL RUNNING after :q! -- killed"
    os.kill(pid, signal.SIGKILL)
    try:
        os.waitpid(pid, 0)
    except ChildProcessError:
        pass
try:
    os.close(fd)
except OSError:
    pass

failed = [c for c in checks if not c[1]]
with open(OUT, "w") as f:
    for label, text, got in frames:
        f.write("===== %s (status %s) =====\n" % (label, got))
        f.write(text)
        if not text.endswith("\n"):
            f.write("\n")
    f.write("===== checks =====\n")
    for label, ok, why in checks:
        f.write("%s %s  %s\n" % ("PASS" if ok else "FAIL", label, why))
    f.write("===== status =====\n%s\n" % status)

for label, ok, why in checks:
    if not ok:
        print("FAIL", label, why)
print("wrote", OUT, "| checks:", len(checks) - len(failed), "pass,", len(failed), "fail |", status)
sys.exit(1 if failed or not status.startswith("exited") else 0)
