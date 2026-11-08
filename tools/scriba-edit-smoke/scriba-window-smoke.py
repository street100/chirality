#!/usr/bin/env python3
# scriba-window-smoke — PTY check of the split screen: C-w s j k w o c, :sp :only :close :q.
#
# Python is a HARNESS here: it drives a terminal. It compiles nothing (BUILD RULE).
# Usage:  python3 tools/scriba-edit-smoke/scriba-window-smoke.py <scriba-elf> <frames-out>
#
# PTY scaffolding copied from scriba-edit-smoke.py in this directory. Each step
# asserts the scroll region the active window is drawn in, read off the raw
# bytes: on 40 rows, two windows are rows 1-20 and 21-40, three are 13 each.
# Exit 0 when every assertion holds.

import pty, os, sys, time, select, re, struct, fcntl, termios, signal, hashlib

if len(sys.argv) < 3:
    print("usage: python3 tools/scriba-edit-smoke/scriba-window-smoke.py <scriba-elf> <frames-out>",
          file=sys.stderr)
    print("  builds nothing: hand it a scriba ELF built with bin/chirality compile.", file=sys.stderr)
    sys.exit(2)
ELF = sys.argv[1]
OUT = sys.argv[2]
HOME = "/tmp/scriba-window-smoke-home"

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


def step(label, keys, want=None, wait=0.5, line_has=None, line_lacks=None, raw_has=None, raw_lacks=None):
    send(keys)
    time.sleep(wait)
    raw = drain()
    rawok = (raw_has is None or raw_has in raw) and (raw_lacks is None or raw_lacks not in raw)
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
    if not rawok:
        ok = False
        why.append("raw bytes: wanted %r, refused %r" % (raw_has, raw_lacks))
    frames.append((label, text, got))
    checks.append((label, ok, "; ".join(why) or ("cursor %s" % got)))


drain()                                              # startup frame
CW = b"\x17"
step("01-text", b"iaaa\rbbb\rccc\x1b", want="3:4")
step("02-split", b":sp\r", wait=1.0, raw_has=b"\x1b[1;20r\x1b[?6h")
step("03-down", CW + b"j", wait=1.0, raw_has=b"\x1b[21;40r\x1b[?6h")
step("04-up", CW + b"k", wait=1.0, raw_has=b"\x1b[1;20r\x1b[?6h")
step("05-next", CW + b"w", wait=1.0, raw_has=b"\x1b[21;40r\x1b[?6h")
step("06-next-wraps", CW + b"w", wait=1.0, raw_has=b"\x1b[1;20r\x1b[?6h")
step("07-split-3", CW + b"s", wait=1.0, raw_has=b"\x1b[1;13r\x1b[?6h")
step("08-bottom", CW + b"j" + CW + b"j", wait=1.5, raw_has=b"\x1b[27;40r\x1b[?6h")
step("09-edit-shows", b"ggiZZ\x1b", wait=1.0, line_has="ZZaaa")
step("10-close", CW + b"c", wait=1.0, raw_has=b"\x1b[21;40r\x1b[?6h")  # two left, the bottom one active
step("11-only", b":only\r", wait=1.0, raw_has=b"\x1b[?6l", raw_lacks=b"\x1b[?6h")
step("12-close-alone", CW + b"c", wait=1.0, line_has="the only window")
step("13-sp", b":sp\r", wait=1.0, raw_has=b"\x1b[1;20r\x1b[?6h")
step("13-q-closes", b":q\r", wait=1.0, raw_has=b"\x1b[?6l", raw_lacks=b"\x1b[?6h")  # :q closes the window, not scriba
step("14-quit", b":q!\r", wait=1.0)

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
