# OS-TOOLS-PLAN: the programs the author writes after the async lessons

Written 2026-11-07 on the author's direction in session. The async lessons in
`.planning/ASYNC-PLAN.md` L1 to L8 are the first sequence of programs the
author writes by hand, led step by step in session, to learn the language.
This file names the second sequence: OS tools for the author's own machine,
an HP Elite Dragonfly Chromebook running Artix with dinit. Each tool is one
program against the tracked floor, taught the same way: the session leads,
the author writes, the compiler judges, the answer key stays closed.

Nothing here is a roster row. A tool that needs a new crossing opens one
through the ordinary pipeline; the tool itself lives in `prog/` and is swept
by the sample phase like any program.

## Why these come after async, and why they need none of it

Every tool below is one descriptor and one blocking poll, or a one-shot
write at boot. The floor already lowers what they need: `open-ro`,
`open-rw` (`lib/ports/file.port:14-16`), `read`, `write-fd`
(`lib/ports/fd.port:34-35`), `poll-fds` with a timeout in ms
(`lib/runtime/poll.chiral:82`), `bget` and `bslice` on `Bytes`, `signal`
(`lib/ports/process.port:18`), fork, execve, wait4 and pipe2
(`lib/lowering/tal/target-linux.manifest:52-55`). They are sequenced after
async only because the author chose the order, and because the lid daemon is
the better first real program once the seam is understood: it exercises the
file, poll and fork surface and nothing unbuilt.

## Tool 1: the lid daemon

The author's machine today: closing the lid suspends; opening it does not
wake; a key wakes it, it suspends again at once, a second key wakes it; after
that the audio stack or connman, or both, lose their hardware until a reboot.
Read as one chain:

1. The lid switch is not armed as a wake source. One sysfs write at boot
   (`power/wakeup` on the ACPI button device or the cros_ec platform device).
   A dinit service line, not a program.
2. The lid handler re-fires on stale state after resume: the kernel replays
   a closed state, or the pre-suspend closed event is still in the evdev
   buffer, and the handler writes `mem` again. Kernel side,
   `button.lid_init_state=open`. Handler side, what the daemon does and the
   shell scripts do not: after the suspend write returns, drain the fd, wait,
   re-read the switch state, and suspend again only if the lid is really
   closed.
3. The lost audio and wifi are most likely the second suspend entering while
   SOF and iwlwifi are mid-resume. Fix 2 first and re-measure. If it persists
   on a clean single resume, the daemon unloads and reloads those modules
   around suspend through fork and exec.

Diagnosis before any code, on the machine, outputs kept beside this file:

```
cat /proc/acpi/wakeup
grep . /sys/bus/acpi/devices/PNP0C0D*/power/wakeup /sys/bus/platform/devices/GOOG*/power/wakeup
pgrep -a elogind; pgrep -a acpid; ls /etc/acpi/events
cat /sys/power/mem_sleep
cat /proc/bus/input/devices
dmesg | grep -iE 'sof|iwlwifi|resume|wakeup' | tail -40
```

The program, about sixty lines: find the lid's event node from
`/proc/bus/input/devices`, `open-ro` it, `poll-fds` with timeout -1 so the
loop allocates only when the lid moves (the arena never frees,
`records/author-calls.md:749`), `read` 24 bytes, `bget` the type at offset
16, the code at 18, the value at 20, and on `SW_LID` value 1 `write-fd`
`mem` to `/sys/power/state` opened `open-rw`. Foreground under dinit as a
process service; SIGTERM's default action ends it.

The one addition: the switch-state re-read is `ioctl(fd, EVIOCGSW(len),
buf)`. No generic ioctl exists and none should; the tree's rule is one
crossing per request family (`lib/ports/tty.port:3`). It is a TAL wrapper of
about four lines beside `nb-sys-tiocsctty-t` in `lib/lowering/tal/sys.chiral`,
a manifest row, a `crossing-wraps` row and an extern in a port, the same
shape as `nb-sys-dup2`. Which port holds an evdev crossing is the first
design question of the tool and is the author's to answer when they reach it.
Until then `/proc/acpi/button/lid/LID0/state` is the re-read, text, nothing
new.

Gate: a sample that runs against a socketpair standing in for the event
node, fed a forged 24-byte closed event, and exits with the bytes it would
have written. The suspend write itself is not exercised by the suite.

## Tools after it

Named now so the sequence has a shape; each is scoped when reached.

2. The suspend hook runner: pre and post commands around the write, the
   module reload of chain step 3 as its first use.
3. A dinit service watcher: poll a set of pipes from spawned children,
   restart on exit, the supervisor v1 surface against real services. This
   is where the L4 scheduler earns a second conformer.
4. Whatever the machine turns up next. The rule for admission: one program,
   one new crossing at most, nothing the floor cannot lower today.

## What this sequence does not reach

Kernel drivers and firmware. Chirality emits userspace ELF against Linux
syscalls (`docs/decisions/decision-scope.md`). A wake that the kernel never
delivers, or a device that s2idle wedges on a clean single resume, is
reported here as measured and not fixed here.
