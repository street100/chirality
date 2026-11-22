---
row: lowering-and-emit/LE84
arc: lowering-and-emit
title: every extern the tree declares and calls has a native routine, each fixture-only extern is fixed in its fixture, and the one stub whose meaning is unsettled goes to the author
kind: form
origin: new
req: 8
status: audited
needs-author: []
updated: 2026-11-22
---

# lowering-and-emit/LE84: every extern the tree uses has a native routine

Read at HEAD `68888a50`, 2026-11-22. `git log 8e65fe1e..HEAD -- lib prog/compiler.prog
bin/chirality-bin` is empty, `lib/` holds no uncommitted edit, and `bin/chirality-bin`
hashes `7aa1941e622d7ab194d0beb8…`, so the 2026-11-22 lowering inventory
(`records/lowering-and-emit.md` LE-33, taken at `8e65fe1e` with that binary) stands
unchanged. The inventory archive was extracted into this run's scratch folder and its
per-root output (`out/pop/`, `out/mod/`, still on disk beside it) was read record by
record. One probe was run, through `tools/contain/contain.sh -m 64 -t 10` (§2.6). Nothing
in the tree was built or edited. The arc file is held by the orchestrating session, so
this run printed the bundle without `--start`, and the roster row's state is the
orchestrator's to move.

## 1. The obligation

Requirement 8 (`docs/arcs/lowering-and-emit-arc.md:245`) under the direction of
2026-11-22 (`:732-736`): every def that loads lowers, and a refusal is left only for a form
with no meaning below the type check. Three things become true.

1. **Every extern the tree declares under `lib/` or `prog/` and calls from a def that
   loads reaches a native routine**, through a `crossing-wraps` row or a `prim2lib-table`
   row (`lib/lowering/tal/crossing-wraps.chiral:22-70`, `lib/lowering/tal/erase.chiral:158-202`),
   so `erase-prim`'s *"prim not in native subset"* (`erase.chiral:282`) is never met by a
   tree extern. An extern on a port sheet the tree imports is in scope when no def calls it
   yet, since any def may (§2.3, `sleep-ms`).
2. **An extern that no routine anywhere implements and that only a fixture declares (C8x)
   is fixed in its fixture**: the fixture calls a real routine or defines the name. The row
   text names `k` in e277; §2.4 finds the others that reach lowering.
3. **A stub extern that stands for something with no routine is replaced by the thing it
   stands for**, or deleted where it stands for nothing. Two exist: `notify`
   (`lib/runtime/supervisor.chiral:78`) and `port` / `port-close`
   (`prog/scriba/puffer.chiral:19-20`).

## 2. What the tree holds

### 2.1 The banks

- [[banks/port]]: a port is a typed crossing in the membrane; its registries are the
  `.port` sheets under `lib/ports/` and the routing table. `sys-face`'s G3 table measured
  12 of 51 declared port externs reaching no lowering on 2026-09-17, by name
  (`docs/arcs/sys-face-arc.md:80`): `time-mono`, `sleep-ms`, `env-open`, `env-view`,
  `env-close`, `poll2`, `adopt-pty`, `pty-read`, `pty-close`, `sock-listen`, `sock-accept`,
  `sock-send-fd`. The last three have rows since (`crossing-wraps.chiral:48`, `:51-52`, E199,
  E338). Nine remain, all in this design.
- [[banks/attack-position]] Shard 7, the crossing, swept 2026-11-08
  (`docs/banks/attack-position.md:224-264`); Shard 10 continued holds the environment
  class for a sealed image (`:401`). §5d carries the sweep.
- [[banks/capability]] Shard B: a porttype has no constructor, so only a host-bound extern
  yields one (`docs/banks/capability.md:135-140`). [[banks/effect-and-alarm]] Shard 3: the
  alarm as a typed effect is `E26`, gated on `E39`, and what is live is the supervisor's
  *"an alarm is a CROSSING"* (`docs/banks/effect-and-alarm.md:154-172`).

### 2.2 The refusal, and why two records name the wrong op

| fact | where |
|---|---|
| `erase-prim` tries `op-parse`, then `bget`, `blen`, `str-len`, then `prim2lib`; otherwise *"prim not in native subset: "* | `lib/lowering/tal/erase.chiral:266-282` |
| a crossing is routed before `erase-prim`, in `erase-instr-onto` | `:338-350` |
| `erase-instrs` erases the tail first, so the error that surfaces is the **last** failing instruction of a block | `:364-369` |
| `filter-erasable` names the def's op with `first-nonlowering-op`, which scans **forward** and calls `lowerable-prim?` | `lib/lowering/compile-back.chiral:188-198`, `:330-332` |
| `lowerable-prim?` omits the crossing table | `:290-299` |

So in a def holding two failing ops the message names the last and the record the first,
and a crossing that lowers can be named when it precedes the failure. Measured in the
inventory output: `main | env-open | prim not in native subset: env-close` (node-sensor and
eight more roots) and `compile-main | sock-connect | … clock-close`
(`e42_supervisor_accept`). `env-open` fails too; it is the first failing op and `env-close`
the last. `sock-connect` lowers (`crossing-wraps.chiral:50`) and masks `clock-open` and
`clock-close`, both failing. `lowering-and-emit/LE43` (`E303`) owns the record's truth; this
row owns the ops.

### 2.3 Every extern the tree declares with no routine

Census, 2026-11-22: every `(extern name …)` in `git ls-files lib prog tools` (`.chiral`,
`.prog`, `.port`; 1,004 files, 155 distinct names) against `op-parse`, `prim2lib-table`,
`crossing-wraps` and the names `lib/lowering/` special-cases by spelling (E259's buffer
reads and writes, `seal`). 47 names have no route: the script files 46 as unrouted and
`k` among the special-cased spellings, but the only `"k"` under `lib/lowering/` is a label
prefix (`lib/lowering/label.chiral:13`), so `k` is unrouted too. 17 are declared under
`lib/` or `prog/` outside a judge's quoted text; the other 30 are fixtures (§2.4). Script
and output in the scratch folder (`scripts/externs.py`, `externs.txt`). Re-run by the
DESIGN audit at `26bfd24c` over the same 1,004 files: identical output, and no commit
since `68888a50` touches `lib`, `prog` or `tools`.

**The seven ops the C8 records name** (7 P records, 33 M records; every record listed in
§2.7):

| op | declaration | calls | a routine under another name | what a native routine needs |
|---|---|---|---|---|
| `time-mono` | `(extern time-mono (=> (1 c Clock) TimeR))`, `lib/ports/clock.port:32`; `TimeR` = `(time-r ms c)` \| `(time-err errno c)`, `:21-23` | `lib/runtime/supervisor.chiral:117` | `nb-now-ms-t`, CLOCK_MONOTONIC in ms (`lib/lowering/tal/sys.chiral:1626-1645`) over `nb-sys-clock-gettime-t`, nr 228 (`:219-226`), registered (`lib/lowering/tal/target-linux.manifest:42`) | a syscall (`clock_gettime(1, cell)`), the arithmetic `nb-now-ms` does, a sign test, and a two-field cell per arm with the cap word threaded back |
| `notify` | `(extern notify (=> I64 KontMsg))`, `supervisor.chiral:78`; *"a STUB extern: it stands for the handler port"* (`:20-23`) | `:95`, in `fire-earliest` | none; no resident transport exists | undefined: an `I64` names no port the program holds. §4.2, Q1 |
| `port-close` | `(extern port-close (=> Unit Unit))`, `prog/scriba/puffer.chiral:20`, under *"Effect row stubs (bare =>, membrane tracks via extern name)"* (`:18`) | `:154`, in `puffer-close` | none needed: the puffer's handle is `(data Port () (port))` (`lib/ports/ports.chiral:63`), which holds nothing to release | nothing. The stub marks an effect and does no work |
| `env-close` | `(extern env-close (=> (1 e Env) Unit))`, `clock.port:40`, *"INTERIM ambient acquisition/disposal"* (`:35-38`) | 21 sites, `prog/demo/` | none | discharge the cap word: no instruction beyond erase's Unit arm (`erase.chiral:343-346`) |
| `clock-close` | `(extern clock-close (=> (1 c Clock) Unit))`, `prog/samples/e42_supervisor_accept.prog:28`, sample-local | `:44` | none | waits on how a `Clock` is obtained, `records/author-calls.md:754` (§5) |
| `poll2` | `(extern poll2 (=> (1 a Sock) (1 b Sock) I64 Poll2R))`, `lib/ports/sock.port:80`; `Poll2R` = `(poll2-r idx a b)` only, `:30` | `prog/demo/node-render.chiral:43`, `prog/demo/tomodachi.chiral:59` | `nb-pollfd-fill-t` builds the two-entry array with `POLLIN` (`sys.chiral:313-364`); `nb-sys-poll-t`, nr 7 (`:305-311`), registered (`target-linux.manifest:38`) | the fill, one syscall, a read of each entry's `revents`, and a result cell. The callers read `idx` as -1 timeout, 0 `a`, otherwise `b` (`tomodachi.chiral:61`, `node-render.chiral:45`); `Poll2R` has no arm for `poll`'s error (§4.4) |
| `bld-put` | `tools/test/samples/e277/mods/e277-a2.chiral:9`, `e277-a3.chiral:9`: the text of `E84`'s design verbatim (`docs/arcs/parts/memory-discipline-M4.md:597`) | `fill` in each | `E84` (`memory-discipline/M4`, specced) lowers it to `i-bput` (`M4.md:614`) | `E84`'s build. A fixture copy of a minted element's extern, so §5 defers it to `E84` |

**Masked in the same defs** (each fails today; the record names another op, §2.2):

| op | declaration | what a native routine needs |
|---|---|---|
| `env-open` | `(extern env-open (=> Unit Env))`, `clock.port:39` | an `Env` word that reaches the process environment. The image keeps nothing of the initial stack today: the entry stub reserves the tail area, maps the arena and calls the entry with a zero argument (`lib/lowering/compile-emit.chiral:22-29`, `:70-80`); no hand form reads a raw address (`lib/lowering/tal/ir.chiral:22-39`). §4.1 |
| `env-view` | `(extern env-view (=> (1 e Env) Str EnvR))`, `clock.port:34`; `EnvR` = `(env-r v e)` \| `(env-none e)`, `:28-30` | a walk of the environment vector, a key comparison, and a copy of the value into a fresh `Str` cell |
| `clock-open` | `(extern clock-open (=> Unit Clock))`, `e42_supervisor_accept.prog:27` | waits on `:754` |

**Hidden behind cause C1** (`lowering-and-emit/LE80`, minted `E383`): `prims->n` drops them
today because their porttype has no carrier, so they never reach erase
(`PRIMDROP adopt-pty`, `pty-read`, `pty-close` in 307 roots; `secret-seal`, `-reveal`,
`-wipe` in 5). `E383` gives `Pty` and `Secret` a carrier, and its design hands every routine
behind them to this row (`docs/arcs/parts/lowering-and-emit-LE80.md:241-243`, `:378`).

| op | declaration | a routine under another name | what a native routine needs |
|---|---|---|---|
| `adopt-pty` | `(extern adopt-pty (=> I64 Pty))`, `lib/ports/pty.port:36`; *"used ONLY inside acquisition, never re-exported"* (`:30-32`) | `adopt-fd`'s identity peel, `nb-id` (`erase.chiral:166`) | none beyond the peel: the `Pty` word is the master fd |
| `pty-read` | `(extern pty-read (=> (1 p Pty) I64 PtyReadR))`, `:37`; `PtyReadR` = `pty-bytes bs p` \| `pty-hup p` \| `pty-rerr msg`, *"One-for-one with RecvR"* (`:22-27`) | `nb-sock-recv-t`, the same three tags at the same positions (`sys.chiral:1003-1036`) | one `read`, and a three-way split. It differs from `nb-sock-recv` in two places: a pty master answers `EIO` once the slave side is closed (§2.6), which is `pty-hup`; and the corpse arm consumes the cap, so it closes the fd (Shard 7's handle-leak class) |
| `pty-close` | `(extern pty-close (=> (1 p Pty) Unit))`, `:38` | `nb-sys-close`, shared by `sock-close`, `lsock-close`, `fd-close` (`crossing-wraps.chiral:54-56`) | none beyond the shared wrapper. `terminal/TM1` (`docs/arcs/terminal-arc.md:191`) and `sys-face/SF11` (`docs/arcs/sys-face-arc.md:188`) name this row |
| `secret-seal` | `(extern secret-seal (=> Bytes Secret))`, `lib/capability/secret.chiral:36` | `nb-copy` (used by `nb-sock-recv-t`, `sys.chiral:1027`) | a fresh cell and a copy; the carrier is that cell (`LE80.md:390-400`). `custody-executes/CU5` gives the semantics (`docs/arcs/custody-executes-arc.md:167`) |
| `secret-reveal` | `(extern secret-reveal (=> (1 s Secret) RevealR))`, `:41`; `RevealR` = `(reveal-r bs)`, `:31` | `be-peek`'s two-field build inside a peel (`erase.chiral:170-180`), the shape `CU5` cites | one one-field cell holding the carrier's cell |
| `secret-wipe` | `(extern secret-wipe (=> (1 s Secret) Unit))`, `:45` | `nb-pool-zero-t` (`sys.chiral:1517-1530`), the body `CU4` names (`custody-executes-arc.md:166`) | a zero-fill of the carrier's payload, no syscall |

**Declared on an imported sheet, called by no def**: `sleep-ms`
(`(extern sleep-ms (=> (1 t Timer) I64 SleepR))`, `clock.port:33`; `SleepR` = `slept t` \|
`interrupted remaining-ms t` \| `sleep-err errno t`, `:24-27`). `nb-sys-nanosleep-t`, nr 35,
is built and registered (`sys.chiral:229-238`, `target-linux.manifest:39`). `clock/TI2`
routes both clock floors (`docs/arcs/clock-arc.md:147`). No program can hold a `Timer` yet
(`:754` covers its acquisition with `Clock`'s).

**Dead stub**: `port` (`(extern port (=> Unit Unit))`, `puffer.chiral:19`). Every `(port)`
in scriba is the nullary constructor of `Port` (`prog/scriba/file-io.chiral:202`, `:259`,
`prog/scriba/command-loop.chiral:2463`, `:2990`, `prog/scriba/flook.chiral:79`), since
`puffer-new` takes a `Port` (`puffer.chiral:144`). No def applies the extern.

### 2.4 Fixture-only externs (C8x)

The census's other 30 names are declared only under `tools/test/samples/` or inside a
judge's quoted program text. Those in a fixture that loads and whose def reaches lowering:

| name | fixture | why it reaches lowering | today |
|---|---|---|---|
| `k` | `tools/test/samples/e277/mods/e277-p1.chiral:7`, a pure `(-> (w n I64) (Tok n) I64)` | `f` and `g` call it 40 deep; checked as its own root | C8x, 4 records |
| `bld-put`, `bld-done`, `seal-bld2` | `e277-a2.chiral:9-12`, `e277-a3.chiral:9-15` | `fill`, `ok` | C8 by the inventory; copies of `E84`'s texts (§2.3) |
| `burn` | `tools/test/samples/e242/mods/e242-a1.chiral:7`, `e242-a3`; `(=> (1 c Cap) Unit)` over a fixture `(porttype Cap)` | `once` | dropped under C1 (`PRIMDROP burn`, 4 roots); `LE80.md:378` names it C8x once `E383` lands |
| `e`, `g`, `h` | `tools/test/samples/e278/a1.chiral:2`, `a2.chiral:2-3`, `a4.chiral:2`; codomain a type-level `case` | `d`, `t`, `h` | dropped under C3 (`lowering-and-emit/LE85`), `LOWER t \| extern does not lower: h` |

The rest never reach lowering: e276's `ltp`, `ltp0`, `ltp1`, `mk-box`, `need1` are called only
from load-refused rows (`r4` to `r10`); e277's `mint`, `stamp`, `use`, `mk`, `use2`, `mk-arr`,
`mk-harr`, `two`, `with-bbuf` sit in rows refused at load (24 roots *"effectful argument at a
dependent seat"*, the inventory's `out/mod/` first lines); e278's `pick` in `r6` (refused,
type mismatch); e219's `fx-draw` is never called; `x-dep`, `mint`, `e`, `name` and the rest
inside `prog/gate-*.chiral` and `lib/surface/parse.chiral` are quoted program text. A
declaration no loading def calls is no def that fails to lower.

### 2.5 What a routine is joined through today, and what is designed to replace it

| layer | today | designed, unbuilt |
|---|---|---|
| the route | `crossing-wraps` (49 rows) and `prim2lib-table` (49 rows); erase routes a crossing to its entry (`erase.chiral:338-346`) | `E262` (design): one leaf `known-externs.chiral`, each row `(name, text, family)`, the two tables its projections, a declaration loading only when `conv`-equal to the row's text (`docs/elements/specs/E262-one-table-every-compiler-known-SPEC.md:17-28`). `E366` (`LE69`, design): `crossing-route` replaces `cw-lookup` |
| the syscall | each `ti-sys` label needs a `sys-row` (`target-linux.manifest:20-76`); a wrapper that only calls a floor needs none (`sys.chiral:993-995`) | `E359` (design) derives `SC3`'s filter from an admission's floor of crossing names, and its census L7 turns red on a crossing in neither the nameable set nor `adm-excluded` (`docs/elements/specs/E359-unchecked-code-runs-only-under-SPEC.md:111`, `:310-311`) |
| the body | 162 hand functions in `sys.chiral`, `bytes.chiral`, `sys-linkage.chiral`, untyped, constructor tags as literals (`ti-cona`, `sys.chiral:923`) | `LE56` (designed, blocked on `records/author-calls.md:788`): each a typed `LowerBlock` under admission rules B1 to B9 and the connector J (`docs/arcs/parts/lowering-and-emit-LE56.md:377-442`), with `tt-raw` and `i-rget` / `ti-rget`, a load at a raw address plus an offset (`:382-399`). `E300` (design): hand routines name their constructors |
| the skip count | none | `E367` (design, reopened as the skip ratchet, LE-32) with `E388` (`LE87`, minted) as its ledger-1 reader |

Which table a routine joins, as the tree settles it: a `prim2lib` row for an identity peel
or a pure computation over cells (`adopt-fd`, `backend-open`, `be-peek`, `bover`,
`erase.chiral:166-187`, whose comments give the rule: *"it issues no syscall and carries no
crossing-wraps row"*); a crossing row for a routine that issues a syscall or reads what the
host supplied (`heap-allocated`, the arena cursor read out with no syscall,
`crossing-wraps.chiral:69`). A profile names crossings as its ports
(`prog/demo/profile-headless.chiral:13` lists `env-open env-view env-close`), and the profile
gate reads only crossing rows (`lib/lowering/compile-emit.chiral:278-283`).

### 2.6 Probe

`pe1`: open a pty pair, write two bytes on the slave, read them on the master, close the
slave, read the master again. Kernel 6.12.115, run through `tools/contain/contain.sh -m 64
-t 10`: the first read returns `hi`, the second fails `errno 5 EIO`, peak 11 MB. A pty
master reports the far side's close as `EIO`, where a socket reports it as a zero read. The
probe source is `scripts/ptyeio.py` in this run's scratch folder.

The DESIGN audit ran four `bin/chirality check` probes through `tools/contain/contain.sh -m
1024 -t 60`, sources and log in its scratch folder's `probes/` (`n1.log`), each importing
`runtime/supervisor`: n1a, a lam capturing a `Sock` returned at `(=> I64 KontMsg)`, refused,
*"a closure captures a linear value into an arrow at quantity omega -- an arrow that holds
one is written ->1 or =>1"*; n1a1, the same at `(=>1 I64 KontMsg)`, OK; n1b, a `(=>1 I64
KontMsg)` handler applied twice, refused, *"linear binder usage mismatch"*; n1c, a handler
`(=> (1 s Sock) I64 HR)` threading its `Sock` through `HR`, applied twice, OK. Peak 55 MB.

Element 3's DESIGN re-audit ran the send the revisit could not, on shredtower through
`tools/contain/remote.sh -m 256` (kernel 7.3.5, `wmem_default` 212992, peak 12 MB), and
the bound check again on this VM through `tools/contain/contain.sh -m 64` (kernel 6.12.115,
peak 21 MB). Each send is a raw `sendto(fd, buf, len, MSG_DONTWAIT | MSG_NOSIGNAL, 0, 0)`,
the call `nb-sock-try-send` issues. Sources and logs in
`records/probes/session-5ac3cc62-le84-reaudit.tar.xz` (`trysend.py`, `trysend2.py`).

| arm | measured |
|---|---|
| success | every frame up to the cut bound below queues whole, on a stream socket and on seqpacket |
| `EAGAIN` | the fill of every size ends in `EAGAIN`; a full buffer queues nothing of the next frame up to the bound |
| short write, stream | a frame above one buffer is cut. The buffer is `min(sk_sndbuf / 2 - 64, SKB_MAX_HEAD(0) + UNIX_SKB_FRAGS_SZ)` (`LXAFUNIXC:2313-2317`): 36544 B at the default buffer, 2240 B at the floor `SO_SNDBUF` clamps to, 4608 (`LXSOCKCOREC:1328`). Over every prefill offset, 2240 B frames at the floor and 36544 B at the default were never cut (4481 and 18896 sends); 2241 B cut 2239 times at 2240 and 36545 B 2812 times at 36544. A 400000 B frame into an empty default buffer returned 219264. Identical on both kernels |
| short write, seqpacket | never: a frame above the buffer answers `EMSGSIZE` with nothing queued |
| `EPIPE` | a closed peer answers `EPIPE` for 24 B and for 0 B, for a peer that closed holding unread data, and on seqpacket; the process lives. `ECONNRESET` was never returned by a send. `write(2)` under the default disposition dies by signal 13 (PRB-229) |
| `EINTR` | unreachable under `MSG_DONTWAIT`: 600000 sends under a 20 us timer with no `SA_RESTART` (97707 signals handled) answered `EAGAIN` or success, never `EINTR`. The control, one blocking `sendto` on a full buffer under one alarm, answered `EINTR`. The pin agrees: with no wait time the allocator sets `EAGAIN` and leaves before it tests for a signal (`LXSOCKCOREC:2923-2927`) |

### 2.7 The records, every one

C8, from `out/pop/` and `out/mod/` (`grep 'native subset'`, less `seal`, which is C10):

| population | root | def, op the message names |
|---|---|---|
| P | `prog/samples/e42_supervisor_control.prog` | `supervise-step` `time-mono`; `fire-earliest` `notify` |
| P | `prog/samples/e42_supervisor_accept.prog` | `supervise-step` `time-mono`; `fire-earliest` `notify`; `compile-main` `clock-close` |
| P | `prog/scriba/scriba-main.prog`, `scriba-test-b1.prog` | `puffer-close` `port-close`, one each |
| M | `lib/runtime/supervisor.chiral` | `supervise-step` `time-mono`; `fire-earliest` `notify` |
| M | `prog/demo/` `node-sensor`, `node-render`, `tomodachi`, `headless`, `wl-client`, `profile-headless`, `profile-tomodachi`, `profile-node-sensor`, `profile-node-render` | 13 records `env-close` on `main`, `init`, `wl-path`; 4 records `poll2` on `rloop`, `loop` |
| M | ten `prog/scriba/*.chiral` | `puffer-close` `port-close`, one each |
| M | `tools/test/samples/e277/` `a2_fill`, `a3_t8`, `mods/e277-a2`, `mods/e277-a3` | `fill` `bld-put`, one each |

C8x: `f`, `g` on `k` in `mods/e277-p1` and `p1_chain`, 4 records. Cascades whose leaf is a
C8 def (`CALLEE` lines naming one): P, `supervise | supervise-step` in both e42 roots; M,
`supervise | supervise-step`, and `node-main | rloop`, `wl-init | wl-path`, `main | init`
across six demo roots, 10 in all. The counts agree with LE-33's 7 / 33, 0 / 4 and 2 / 10.

### 2.8 Prior art

- **The monotonic read.** `clock_gettime` on `CLOCK_MONOTONIC` is the deadline clock the
  tree already reads (`nb-now-ms-t`, citing FD-114 §3; `records/findings.md:4021`,
  `LXTIMERFD:107`). The vDSO answers `clock_gettime` without entering the kernel; that a
  seccomp filter cannot see a vDSO call is a claim this design rests on (§4.3) and its
  source, vdso(7), is unpinned: owed research.
- **The environment.** The kernel writes `argc`, the `argv` pointers, a zero word, the
  `envp` pointers and a zero word at the new stack pointer (`LXBINFMTELFC:311-343`, pinned
  under FD-210). How Go's runtime and musl find `envp` (at `argv + argc + 1`) is unpinned,
  owed. `/proc/pid/environ` (shape E2) has no pin in the tree; queried
  `.planning/sources/LXPROCFS5.txt` for `environ`, which holds only an unrelated line
  (`:444`).
- **poll.** `revents` carries `POLLHUP` and `POLLERR` though never requested
  (`LXPOLL:114-121`), and `poll` fails `EINTR` when a signal arrives first (`:268`); both
  pinned under FD-100.
- **The handler as a value.** Koka's evidence translation passes each effect's handler as an
  explicit run-time value on the arrow (`EVIDENTLY20:725-726`, pinned under FD-144). It is the
  published lowering of the algebraic effects `E26` names as its reference class
  (`docs/elements/catalog.md`, `E26`'s row).
- **The pty end.** Measured (§2.6); no pinned source. pty(7) and `drivers/tty/n_tty.c` are
  owed research.
- Queried `records/findings.md` for `environ`, `auxv`, `AT_SYSINFO`, `vDSO`, `vdso`, `envp`,
  `EIO`, `evidence passing`: no row treats an environment read, a vDSO read or a pty hang-up.
- **The alarm's delivery and its write** (added by the revisit against `:816`). FD-244
  (`records/findings.md:6879`): Erlang, seL4 with Microkit, E and Linux deliver a fired
  timer one way and let the owner re-arm; none has the firing side wait. The one-attempt
  write in an event loop is libwayland's flush, which sends under `MSG_NOSIGNAL |
  MSG_DONTWAIT` (`WLCONNC:495`, FD-206, `records/findings.md:6055`). Queried
  `records/findings.md` for `MSG_DONTWAIT` (FD-206 alone), `EAGAIN` (FD-97's entropy
  call and FD-125's cgroup limits, neither a socket) and `non-blocking send` (none). What
  libwayland does with `EAGAIN` beyond that line is unpinned, owed to `AR4`.

## 3. The delta

Subtracting §2:

1. **Routing alone, the body exists:** `adopt-pty` (a `prim2lib` row to `nb-id`),
   `pty-close` (a crossing row to `nb-sys-close`), `env-close` (a crossing row to a
   one-instruction body; erase's Unit arm discards the result).
2. **A wrapper over a built floor:** `time-mono` over `nb-sys-clock-gettime`, `sleep-ms`
   over `nb-sys-nanosleep`, `poll2` over `nb-pollfd-fill` and `nb-sys-poll`, `pty-read`
   beside `nb-sock-recv`, `secret-seal` over `nb-copy`, `secret-reveal`, `secret-wipe` over
   `nb-pool-zero`.
3. **A declared result that cannot say what the routine sees:** `Poll2R` has no error arm.
4. **A substrate the image lacks:** the environment. Nothing keeps the initial stack
   pointer and no hand form reads a raw address.
5. **Stubs:** `notify` (deleted under Q1's ruling, (d); what replaces it is
   `alarm-response/AR4`'s, and the one crossing it needs below the check is element 3's,
   §4.2), `port` and `port-close` (nothing to do).
6. **Fixtures:** `k`, `burn`, `e`, `g`, `h` fixed in place; the e277 `Bld` texts follow
   `E84`.
7. **Waiting on an author call already open:** `clock-open` and `clock-close` (`:754`).

## 4. The shapes

Four places where the tree leaves a choice. Every other routine's shape is settled by its
precedent in §2.3 and §2.5, and §5a states it.

### 4.1 What backs the environment (`env-open`, `env-view`)

`sys-face/SF4` asks for this decision (`docs/arcs/sys-face-arc.md:181`).

| shape | how | costs | forbids |
|---|---|---|---|
| **E1, the initial stack** | the entry stub's first instruction, ahead of E266's `sub rsp`, stores `rsp` to one new image cell beside the arena's (`x-fin`, `lib/lowering/x64/mach.chiral:550-608`, the cells at `:590-606`); a conformer-written label `nb-start-sp` reads it out, on `nb-heap-allocated`'s pattern (`:572-588`); `env-open` returns `start + 8 * (argc + 2)`, the `envp` vector's address (`LXBINFMTELFC:311-343`); `env-view` walks it with `ti-rget`, `LE56`'s raw load at its spelling (`LE56.md:390-397`) | the stub grows 13 B (`48 89 e0` `mov rax, rsp`, then `48 a3` and an absolute address, the store the stub already uses for the arena cells, `compile-emit.chiral:56`, `:90`), `entry-stub-len` goes from 231 to 244 and the `call` displacement from `entry-off - 165` to `entry-off - 178`; the stub's two short failure jumps and its `lea` are relative and keep their bytes, as they did when E266 put `sub rsp` in front (`compile-emit.chiral:50-55`); a new hand form `ti-rget` across `ir.chiral`, the hand encoder (`lib/lowering/mach/emit-core.chiral`) and the Mach record, about 45 lines; `eval.chiral` refuses it, since the reference evaluator has no process memory | a program reading an environment the kernel did not hand it; a read that depends on a file system |
| **E2, `/proc/self/environ`** | `env-open` opens, reads to end and closes the file into a cell (`nb-sys-open-ro`, `nb-sys-read`, `nb-sys-close`, all registered); the `Env` word is that cell; `env-view` scans it with `ti-bget` | no new form and no stub change; three syscalls per `env-open`; an admission's floor and `E359` step 5's path rules must admit one more path | an environment read where `/proc` is absent, as in a cell with its own pid namespace and no proc mount (`unknown-program/UP2`, `docs/arcs/unknown-program-arc.md:164`). `EnvR` has no error arm (`clock.port:28-30`), so an unreadable environment answers `env-none` for every key, and absent and unreadable read alike |
| **E3, recover the start from the frame chain** | no cell: every hand and compiled function opens with `push rbp; mov rbp, rsp` (`mach.chiral:69-71`), so a routine could walk saved `rbp` words up to the outermost frame and add the stub's fixed offset (`8 + 8 + frame(area)`) | a walk per `env-open`; the same `ti-rget`; it holds only while no frame omits the `rbp` link and the kernel enters with `rbp` zero, a fact with no pin here; `LE65` opens `rsp` and `rbp` to a convention's register universe (`docs/arcs/lowering-and-emit-arc.md:706`) | a frame that does not link `rbp`, which `LE65`'s context switch would write |

**What moves the bytes.** `native-lib` and `link-lib`, `sys-lib` inside it, are linked whole
into every image (`compile-emit.chiral:418-422`, `:453`). Element 1 adds six routines to
`sys-lib` under any of the three shapes, so every image's bytes move with or without the
stub's 13 B. The cell adds no class of move. The tree has moved every root this way before:
`E200`, `E241`'s three steps, `E257`, `E273`, `E338` and `E266`, the last by changing this
stub (`tools/test/apply-word.sh:38-45`). Phase 25 (`apply-word.sh`, R6) re-pins
`E185_BASE_REV` to this element's promotion, as at each of those. The phases that build
against a baseline binary (`closure-dispatch.sh`, `apply-spine.sh`, `defunc-blame.sh`) are
re-read at the SPEC's step 0, and Phase 34's shape census moves with any new def, data or
arm (`tools/test/shape-census.sh:89-91`). The stub is a pure function of the image, so the
compiler reaches C1 == C2 as it did after E266. A routine linked on use, `buf-lib`'s rule
(`compile-emit.chiral:418-422`), would keep unrelated images' bytes, and with it the stub
would be the only mover. The tree has taken both routes, and the SPEC picks one.

### 4.2 What `notify` means

`notify` is declared `(=> I64 KontMsg)`: an integer in, a continuation message out. The
header says it *"stands for the handler port"* (`supervisor.chiral:20-23`, `:76-77`) and
that `E26` will make it a row-tag crossing; the same file says an alarm *"notifies the
resident at the other end of its port"* (`:8-9`).

| shape | how | costs | forbids |
|---|---|---|---|
| **N0, a routine at the declared type** | a wrapper that reaches *"the resident"* named by an `I64` | the routine would mint authority from an integer, the class Shard 7 holds with the atom pin (`attack-position.md:233`) and the capability model forbids (`docs/decisions/decision-capability-model.md:21-24`) | unconstructible under the capability model; listed for completeness |
| **N1, the handler is a value the caller passes** | `notify` is deleted; `fire-earliest`, `supervise-step` and `supervise` take a parameter `(=> I64 KontMsg)` and apply it; Koka's evidence passing is this shape (`EVIDENTLY20:725-726`) | the supervisor's three signatures and their callers (`prog/samples/e42_supervisor_accept.prog`, `e42_supervisor_control.prog`, `e42_reject_*`); the application of a parameter of arrow type is cause C6a in a root with no closure of that arrow, so the module checked as its own root lowers after `E384` (`LE79`) | a handler that answers over a channel it holds. `E260` makes a closure over a linear value linear: a lam capturing a `Sock` into an unmarked arrow refuses at load (probe n1a, *"a closure captures a linear value into an arrow at quantity omega"*), and one marked `=>1` checks but applies once (n1b, *"linear binder usage mismatch"*), where the supervisor applies its handler at every alarm. The handler cannot see the `SockVec` the alarm's `rid` indexes, since the supervisor holds it linearly (`supervisor.chiral:100`, `:114`). Another process is reachable only through an ambient acquisition inside the handler, a `sock-connect` by path per alarm (`sock.port:63`), which reaches a listener and never the resident the alarm names |
| **N1t, the handler threads the caps** | as N1, with the handler `(=> (1 caps SockVec) I64 HandR)` over `(data HandR () (hand-r (m KontMsg) (1 caps SockVec)))`; the supervisor passes its `SockVec` in and takes it back, as it threads the `Clock` | N1's costs, and `fire-earliest` threads the `SockVec`, so `supervise-step`'s `poll-timeout` arm passes `caps` through it | nothing N2 allows: the handler picks the resident's `Sock` by `rid`, writes what it likes and threads it back, so the wire format is the caller's; a handler that answers in place ignores `caps`. Probe n1c, a handler threading the `Sock` it answers on, applied twice, checks |
| **N2, the resident is a socket and the alarm a frame** | `notify` takes the resident's `Sock` from the `SockVec` and returns it, writes an alarm frame and reads a `KontMsg` frame | a wire format for the alarm and the message, decided here for a protocol `E26` has not designed (the typed alarm is unbuilt, ledger `E26`; its gate `E39` is built); `notify`'s signature threads a cap | an in-process handler |
| **N2d, the alarm written with no wait** (ruled, `records/author-calls.md:816` (d)) | `notify` is deleted; `fire-earliest` detaches the resident's `Sock` from the `SockVec` (`sv-detach-at`, `lib/capability/lincoll.chiral:53-63`), writes `E26`'s typed alarm on it in one attempt that can neither block nor raise a signal, reattaches it and returns to the loop; the answer is read in `supervise-step`'s ready arm like any readable socket, and `apply-kont` (`supervisor.chiral:84-88`) re-arms from its arrival | one crossing the tree lacks: `sock-send` is a sendall over `write(2)` (`lib/lowering/tal/sys.chiral:955-1001`), which blocks while the peer's buffer is full, raises SIGPIPE at a closed peer (PRB-229) and drops the `Sock` on `send-err` (PRB-228, `sock.port:11`); `fire-earliest`, `supervise-step` and `dispatch-one` thread the `SockVec` and the `AlarmSet` both | a supervisor that waits on a resident, and an in-process handler. FD-244: Erlang, seL4 with Microkit, E and Linux all deliver a fired timer one way and let the owner re-arm; none has the firing side wait |

⚑ *2026-11-22, revisit against `:816` (d): this section listed N0, N1, N1t and N2 under an open question; the author ruled (d), the row N2d above, which none of the four was.*

**What N2d needs, and whose each part is.** The ruling names the owner: *"The delivery is
`alarm-response/AR4`; `lowering-and-emit/LE84` element 3 lowers it"* (`:816`). Below the
type check the delivery needs one thing the tree lacks, the write. Everything else is a
protocol over defs that lower today.

| part | what it is | whose |
|---|---|---|
| the write | one `sendto(fd, ptr, len, MSG_DONTWAIT \| MSG_NOSIGNAL)`, nr 44: a full buffer answers `EAGAIN` and queues nothing (`LXSEND2:167-172`), a closed peer answers `EPIPE` and raises no signal (`:214-217`); every outcome an arm that threads the `Sock` back, so no arm drops an open descriptor (PRB-228's class). A stream send is cut into buffers of `min(sk_sndbuf / 2 - 64, SKB_MAX_HEAD(0) + UNIX_SKB_FRAGS_SZ)` bytes (`LXAFUNIXC:2313-2317`), each admitted while the queue is under the send buffer (`LXSOCKCOREC:2918`), and the call returns the count sent or the error (`LXAFUNIXC:2395`): a frame of one buffer is queued whole or not at all, and a longer one can be cut, leaving the stream mid-frame. The smallest buffer is 2240 B, at the floor `SO_SNDBUF` clamps to (`LXSOCKCOREC:1328`). Measured by the DESIGN re-audit on two kernels (§2.6): 2240 B never cut at the floor, 2241 B cut. So the routine refuses a payload above 2240 B before the call, and no frame it sends can be cut (§5a) | element 3: `sock-try-send` and `nb-sock-try-send` (§5a) |
| the frame | the typed alarm's bytes and the answer's; `KontMsg`'s two arms (`supervisor.chiral:34`) are what the answer carries | `alarm-response/AR1`, `E26` completed, which waits on `enforcement/N62` |
| the address | `rid` must name the resident's `Sock` in the `SockVec`. `fd->index` is identity (`supervisor.chiral:104`), and `mux-step` reattaches a serviced cap at the head (`sv-push`, `lincoll.chiral:31-32`, `:87`), so a positional `rid` names another resident after the first service | `alarm-response/AR3` |
| the alarm in flight | a fired alarm must leave `earliest`'s scan, or `wait-ms` answers 0 at every tick until the answer comes (`supervisor.chiral:59-64`); each fired alarm carries an answer deadline, and its expiry is silence | `AR4` |
| the answer | the ready arm services the resident's fd with the supervisor's own step, since `mux-step` discards the bytes it reads (`lincoll.chiral:87`); it decodes the answer, reads `time-mono` after `poll` returns (the tick's `now` is read before the block, `supervisor.chiral:117-120`, so a re-arm from it lands early by the block's length, which *"from the answer's arrival"* rules out) and applies `apply-kont` | `AR4`; `time-mono`'s routine is element 1's |
| bad input | `ts-full` (the resident is not reading), `ts-hup` and `recv-closed` (hangup), an answer that fails decode or arrives with no alarm in flight (garbage), the answer deadline (silence) | `AR4` places each on the ladder (`AR15`), under `AR16`'s rule that no rung blocks the loop |
| the code | `supervisor.chiral` rewritten: `notify` deleted, `fire-earliest`'s write, the in-flight state, the ready arm's answer | the element `AR4`'s design mints. It composes defs with no record in §2.7 (`sv-detach-at`, `sv-push`, `sock-recv`, `poll-fds`, `apply-kont`) with element 1's `time-mono` and element 3's routine, so `notify`'s records clear at that build; a form `AR1` or `AR4` brings that does not lower is measured there with `E388`'s report and homed in this arc |

### 4.3 Which read backs `time-mono`

| shape | costs | forbids |
|---|---|---|
| **T1, the syscall** (`nb-sys-clock-gettime`) | about 100 ns a read; the floor and its registry row are built | nothing the tree needs |
| **T2, the vDSO** | the auxiliary vector's `AT_SYSINFO_EHDR` (on the initial stack after `envp`, so E1's cell), an ELF symbol lookup in the mapped vDSO, and an indirect call: a loader the tree does not have | a cell that answers time reads itself: `UP2` gives the run cell *"a fixed clock"* (`unknown-program-arc.md:164`), and `E359`'s supervisor answers what the filter routes to it; a vDSO read never reaches the filter (vdso(7), unpinned, §2.8) |

### 4.4 What `poll2` answers when `poll` fails

| shape | how | costs | forbids |
|---|---|---|---|
| **P1, an error arm** | `Poll2R` gains `(poll2-err (errno I64) (1 a Sock) (1 b Sock))`, both caps threaded back as in `SendFdR`'s `sfd-err` (`sock.port:58-60`); the two callers gain the arm | one constructor in `sock.port` and one arm at `node-render.chiral:43`, `tomodachi.chiral:59` | nothing |
| **P2, encode it in `idx`** | a negative `idx` below -1 carries `-errno` | none in the sheet | an honest reading by today's callers: both treat every `idx` other than -1 and 0 as *"`b` is readable"* (`tomodachi.chiral:61-71`), so `EINTR` would read the peer and block |

## 5. The call

| # | decision | disposition |
|---|---|---|
| 1 | Env backing | **RESOLVED, E1.** The kernel's own vector is the environment (`LXBINFMTELFC:330-343`); E2 makes an environment read depend on a file system and a path rule, and conflates absent with unreadable under a result sum that has no third arm (`clock.port:28-30`). E3 rests on every frame linking `rbp`, which `LE65` would end. The raw load is the form `LE56` already specifies (`LE56.md:390-397`); this row lands `ti-rget` at that spelling, untyped as every hand form is today, so the env slice does not wait on `:788`. `LE56` as designed does not yet type the walk: `i-rget`'s result is `tt-i64`, *"so no load mints an address"* (`LE56.md:396-397`), and `tt-raw` comes only from a syscall row or a parameter (`:456`), so `env-view`'s load through an `envp` entry and `nb-start-sp`'s result have no `tt-raw` source there. The routines join `LE56`'s census untyped, and `LE56` owes the rule for a word loaded from the kernel's vector (§5b). Principle 5 of the operating instructions (the invariant in the substrate) |
| 2 | `notify` | **RULED by the author, (d)**, N2d (`records/author-calls.md:816`, 2026-11-22): the typed alarm written on the resident's own socket with no wait, the answer through `poll`, silence, garbage and hangup bad input on the response ladder. `notify` is deleted. Below the check the delivery needs one crossing the tree lacks, a write that neither blocks nor signals: element 3's `sock-try-send` (§5a). The frame, the address, the alarm in flight, the answer and the ladder are `alarm-response/AR1`, `AR3` and `AR4`'s, and the supervisor's rewrite is the element `AR4` mints (§4.2's split) |
| 3 | the clock read | **RESOLVED, T1.** The floor is built, and `UP2`'s fixed clock needs the read to reach the filter |
| 4 | `poll2`'s error | **RESOLVED, P1.** The registry's own rule: *"every cap linear and every error in the result sum"* (`docs/arcs/shrednet-arc.md:60`); `SendFdR` and `AccR` return the handle on error |
| 5 | `Secret`'s route (the first fork of `custody-executes/CU1`, `docs/arcs/custody-executes-arc.md:163`) | **RESOLVED, three `prim2lib` rows over a copying seal.** The identity peel would make the `Secret` the caller's own `Bytes`, which stays unrestricted in the caller's hands, so the single exit `secret.chiral:3-7` claims would not hold, and `secret-wipe` would zero a cell another holder reads as an immutable value. The routines issue no syscall, so the table is `prim2lib` by §2.5's rule (`be-peek`'s precedent, which `CU5` cites). A `prim2lib` target must be a member of `native-lib` or `buf-lib`, and `native-lib` may call nothing outside itself (`E204`, `compile-emit.chiral:362-369`, `:455`), so the three routines sit in `bytes.chiral`, appended last to `native-lib` (`E145`'s rule, `bytes.chiral:811-815`), and `nb-pool-zero` moves from `sys-lib` into `native-lib`: it holds no `ti-sys` (`sys.chiral:1514-1530`), and `nb-pool-close` in `sys-lib` still calls it. `CU1`'s second fork is `E383`'s (`LE80.md:378`) |
| 6 | `port`, `port-close` | **RESOLVED, deleted.** `Port` holds nothing (`ports.chiral:63`) and no def applies `port`; `puffer-close` returns `unit`. `tool-authority/TA15` (`docs/arcs/tool-authority-arc.md:219`) listed `puffer.chiral`'s externs to place or exempt; deleting them answers it for this file |
| 7 | `bld-put` and the e277 `Bld` copies | **DEFERRED(`E84`).** `E84`'s build lowers `bld-put` to `i-bput` (`M4.md:614`) under its own spelling; the fixture's texts equal `E84`'s (`e277-a2.chiral:9` against `M4.md:597`), so under `E262` they load at the fixed type, or the fixture imports `E84`'s module if `E262`'s data pin refuses its local `(porttype Bld …)` |
| 8 | `clock-open`, `clock-close` | waits on `records/author-calls.md:754`, open and unreviewed, which decides how any program holds a `Clock`. Under (a) or (c) the mint joins `clock.port` on `env-open`'s pattern with `env-open`'s routine shape, and the sample imports it; under (b) the stub hands the entry its caps from the initial stack E1 keeps. No new question |
| 9 | `sleep-ms` | **RESOLVED, in scope.** The sheet is imported by every root through `ports/ports`, the floor is built, and a def that calls it would meet the refusal; reachable once `:754` gives a `Timer` |
| 10 | C8x fixtures | **RESOLVED, fixed in place**, each keeping its gate row's verdict: `k` becomes a def at its declared type (body `n`); `burn` re-points the fixture to `ports/fd`'s `Fd` and `fd-close`, a porttype with a real close; `e`, `g`, `h` become defs at their declared types, and where the type has no closed inhabitant (`e278/a4`'s `g`, at an erased `A`), the declaration gains the argument that supplies one. Each fixture is the subject of `E242`, `E277` or `E278`'s gate; the SPEC re-runs those gates before and after. `E277`'s P1 asks that `k` applied 40 deep compile inside the deadline (`tools/test/samples/e277/p1_chain.chiral:1`); a def can unfold at conversion where an extern cannot, so the SPEC reads P1's time as well as its verdict, and the arguments stay non-values at their seats either way |

### Q1, ruled

**In plain words.** The supervisor's alarm called `notify` with a number and expected an
answer: re-arm in so many milliseconds, or cancel. Nothing implemented `notify`, and a
number cannot reach anything without forging a capability. The author ruled on
2026-11-22 for (d) (`records/author-calls.md:816`): the supervisor writes the typed alarm
on the resident's own socket and keeps looping; the answer arrives through `poll` like any
readable socket, `apply-kont` re-arms from its arrival, and silence, garbage and hangup
are bad input on the response ladder. Delivery and answer are `alarm-response/AR4`'s.
What this row keeps is the write itself, one attempt that neither blocks nor raises a
signal, and that is element 3. Elements 1 and 2 do not depend on it.

### 5a. The routines, specified

Tags below are each declaration's constructor order; under `E300` the wrapper names them.

| upper name | table, entry | body |
|---|---|---|
| `time-mono` | crossing, `nb-time-mono` | a 16-byte cell; `nb-sys-clock-gettime(1, cell)`; `r < 0`: `(time-err (0 - r) c)`, tag 1; else `ms = sec * 1000 + nsec / 1000000` as `nb-now-ms` computes it, `(time-r ms c)`, tag 0. `c` is the parameter word, threaded back |
| `sleep-ms` | crossing, `nb-sleep-ms` | a request cell `(n / 1000, (n % 1000) * 1000000)` and a remainder cell; `nb-sys-nanosleep(req, rem)`; `0`: `(slept t)`; `-4` (`EINTR`): `(interrupted ms t)` with `ms` from the remainder cell; other: `(sleep-err (0 - r) t)`. A negative `n` reaches the kernel and answers `sleep-err 22` |
| `poll2` | crossing, `nb-poll2` | `cell = nb-pollfd-fill(a, b)`; `r = nb-sys-poll(cell, 2, timeout)`; `r < 0`: `(poll2-err (0 - r) a b)`; `r = 0`: `(poll2-r -1 a b)`; else `idx` 0 when entry 0's `revents` (bytes 6 and 7) is nonzero, otherwise 1; `(poll2-r idx a b)`. `POLLHUP` and `POLLERR` count as ready (`LXPOLL:114-121`), so the caller's `sock-recv` sees the close |
| `env-open` | crossing, `nb-env-open` | `s = nb-start-sp()`; `argc = ti-rget(s, 0)`; returns `s + 8 * (argc + 2)` as the `Env` word |
| `env-view` | crossing, `nb-env-view` | walk the vector by `ti-rget(e, 8 * i)` until a zero word; at each entry compare the key's bytes then `=`, by `ti-rget` at byte width; on a match measure the value to its zero byte, `ti-bnew` that length, copy with `ti-rget` and `ti-bput`, `(env-r v e)`; at the vector's end `(env-none e)`. A key holding a zero byte or `=` matches no entry, since the kernel stores each entry as one zero-terminated `KEY=VALUE` (`LXBINFMTELFC:332-339`) |
| `env-close` | crossing, `nb-env-close` | `ti-ret` of a constant; erase writes the Unit tag (`erase.chiral:343-346`) |
| `adopt-pty` | `prim2lib`, `nb-id` | the identity peel, `adopt-fd`'s row (`erase.chiral:166`) |
| `pty-close` | crossing, `nb-sys-close` | the shared close (`crossing-wraps.chiral:54-56`) |
| `pty-read` | crossing, `nb-pty-read` | `nb-sock-recv`'s cell and `read` (`sys.chiral:1009-1015`), its own `sys-row` at nr 0 as `nb-sock-recv` has (`target-linux.manifest:48`); `r > 0`: `(pty-bytes bs p)`; `r = 0` or `r = -5` (`EIO`, §2.6): `(pty-hup p)`; other `r < 0`: `nb-sys-close(p)`, then `(pty-rerr msg)` |
| `secret-seal` | `prim2lib`, `nb-secret-seal` in `bytes.chiral` | `ti-bnew` the plaintext's length, `nb-copy` into it, return the new cell |
| `secret-reveal` | `prim2lib`, `nb-secret-reveal` in `bytes.chiral` | `(reveal-r s)`, the carrier's own cell moved out, tag 0; no copy, so no second plaintext cell is made |
| `secret-wipe` | `prim2lib`, `nb-secret-wipe` in `bytes.chiral` | `nb-pool-zero(s, 0, blen(s))`, with `nb-pool-zero` moved into `native-lib` (decision 5) |
| `nb-start-sp` | conformer label in `x-fin` | reads the cell the entry stub wrote; listed with `x64-self-calls`' neighbours as a label the conformer writes (`mach.chiral:612-618`) |
| `sock-try-send` (element 3) | crossing, `nb-sock-try-send` | declared `(extern sock-try-send (=> (1 s Sock) Bytes TrySendR))` on `sock.port` beside `sock-send`, `TrySendR` = `(ts-sent (1 s Sock))` \| `(ts-full (1 s Sock))` \| `(ts-cut (n I64) (1 s Sock))` \| `(ts-hup (1 s Sock))` \| `(ts-err (errno I64) (1 s Sock))`. Body: `ti-bptr` and `ti-blen` of the payload; `len > 2240`: `(ts-err 90 s)` (`EMSGSIZE`, seqpacket's own answer to an oversize frame, §2.6) with no syscall and nothing written; else `r = sendto(s, ptr, len, 16448, 0, 0)`, nr 44 (`MSG_DONTWAIT` 0x40 plus `MSG_NOSIGNAL` 0x4000), its own `sys-row` as `nb-sock-send-rest` has (`target-linux.manifest:49`); `r = len`: `ts-sent`, tag 0 (an empty payload to an open peer lands here; to a closed one it answers `EPIPE`, §2.6); `r = -11` (`EAGAIN`): `ts-full`, tag 1, nothing queued; `0 <= r < len`: `(ts-cut r s)`, tag 2; `r = -32` (`EPIPE`) or `-104` (`ECONNRESET`): `ts-hup`, tag 3; other: `(ts-err (0 - r) s)`, tag 4. The bound is the smallest stream buffer (§4.2's write row), so a payload the routine sends is one buffer, queued whole or refused, and `ts-cut` is unreachable on the pinned and the measured kernels; it stays so the split is total, and its `Sock` is mid-frame. Its comment on the sheet states `sfd-cut`'s rule (`sock.port:55-56`): the stream's framing is lost, so close the `Sock`; no rung writes on it again, which is `records/author-calls.md:821`'s reset to safe applied to the channel. `EINTR` falls to `ts-err` and is unreachable under `MSG_DONTWAIT` (§2.6). No arm closes the descriptor: the kernel leaves it valid on every return, so it comes back, the custody law `sock.port:4-10` states, and the caller decides |

Every new `sys.chiral` entry joins `sys-lib`'s list (`sys.chiral:3156-3199`); the three
secret routines join `native-lib`'s tail (`bytes.chiral:804-815`).

Element 3's crossing meets §5b as the eight do: one `sys-row`, one `E262` row, `=>` for
`E274`, nameable under `E359` with syscall 44, which `nb-sock-send-rest` already issues,
and classified into `E360`'s `seal-safe-crossings`, since it sets no id, attaches no
tracer and maps nothing. Against Shard 7 (§5d) it threads the `Sock` back on every arm,
so no error arm drops an open descriptor, and `ts-err` carries the errno as a value. The
2240 B bound is the kernel's, read from its source and measured; a frame `AR1` designs above
it is refused whole by this routine, never cut, and the frame's size is `AR1`'s to fit.

**What the secret routines leave, the spill ceiling `CU4` asks for.** Hand code keeps every
register in a stack slot, `[rbp - 8*(r+1)]` (`mach.chiral:43`), and is on no allocator
(`LE56`, blocked on `records/author-calls.md:788`). So `nb-copy` leaves the last plaintext
byte in a dead slot of its frame below the stack pointer and in the encoder's scratch
register; earlier bytes are overwritten in place, since its recursion is a tail call
(`bytes.chiral:60-75`, `mach.chiral:1079-1090`). The seal's source is the caller's ordinary
`Bytes`, which the seal cannot zero. `secret-reveal` hands the carrier's cell out as ordinary
`Bytes`, never zeroed afterwards. These routines keep custody, the single exit
`secret.chiral:3-7` claims. They do not keep placement: `E336`'s registers-only rule reads
labelled values in compiled code and leaves hand-written blocks holding secrets to `LE56`
(`E336 SPEC:46`), and a `Secret` handle carries no label (`LE80.md:401-405`). The secretmem
page `E360`'s seal holds inhibits hibernation and stores nothing, and a `Secret`'s cell in
the arena is `mem` content, `key-custody/KC89`'s (`E360 SPEC:63`). Element 2 restates the
limit at the code, as `CU5` asks: the comment at `secret.chiral:40` names a host binding
that zeroes its copy, and the tree has none.

### 5b. What a new hand routine must satisfy

Whichever of these lands first, the routine meets it; the ones already in the tree are met
at write time, the rest by that element's own census when it builds.

| authority | requirement | state |
|---|---|---|
| `E76`, `target-linux.manifest` | a label issuing `ti-sys` has a `sys-row`; a wrapper calling a floor has none | built; one row added, `nb-pty-read 0` |
| `E262` (`enforcement/N70`) | each routed name is one row of `known-externs.chiral`, its text the declaration verbatim and its family `kf-cross` or `kf-lib` (`E262 SPEC:59-65`); a declaration loads only `conv`-equal to the text | design; if `E262` builds first, the rows land there and the two tables follow as projections; if after, `E262`'s step 0 recounts both tables and picks them up |
| `E274` | a crossing declared `=>` | every declaration in §5a is `=>` |
| `E366` (`LE69`) | a crossing row reads through `crossing-route` | design; the rows are data either way |
| `E300` | the wrapper names each constructor it builds; a literal tag is refused | design; until it builds, `ti-cona` with the declaration's order, which `E300`'s census converts |
| `E204` | a `prim2lib` target is a member of `native-lib` or `buf-lib`, and neither calls outside the two (`compile-emit.chiral:362-369`, `:455`) | built; the three secret routines and `nb-pool-zero` in `native-lib` (decision 5) |
| `E359` | every crossing row is nameable or in `adm-excluded`; the census L7 is red otherwise (`E359 SPEC:310-311`) | design; eight new crossings, each nameable: `time-mono`, `sleep-ms`, `poll2`, `env-open`, `env-view`, `env-close`, `pty-read`, `pty-close`. An admission whose floor names one gets its syscalls (228, 35, 7, 0, 3) on `SC3`'s allow-list by derivation; the `env-*` three issue none. Two calls are new to any crossing: `nanosleep` (35), which nothing calls today, and `clock_gettime` (228), reached today only inside the bounded run's core (`sys.chiral:1746`, `:2868`), so only a floor naming `raw-proc-spawn` or `run-elf` admits it now. `E359`'s step 0 recounts the table (`:228-229`) |
| `E360` | a sealed image reaches only crossings in `seal-safe-crossings` and hand-code rows in `seal-safe-rows`; *"A crossing added later is out until a commit classifies it"* (`E360 SPEC:113`, `:114`) | design; the eight crossings classified in: none sets dumpable, changes an id, attaches a tracer, or maps or unmaps memory, the class `E360` keeps out. `nb-pty-read`'s new row joins `seal-safe-rows`. Under the seal the launcher's `[NULL]` envp leaves the vector empty, so `env-view` answers `env-none` (§5d). Whichever of `E360` and this element lands second carries the rows |
| `LE56` (blocked on `:788`) | each routine a `LowerBlock`: J equates the upper type's lowered form with the block's signature (`LE56.md:419-431`); B3 puts `ti-sys`, `ti-bptr`, `ti-rget` and byte forms in a `(cat B)` module, which `sys.chiral` is; B4 types each syscall argument by kind: the timespec cells `out-cell`, `ti-rget`'s base `raw`; B6 lists `nb-start-sp` among the conformer's labels; B7 holds, none is reachable from `nb-arena-grow`; B8 single assignment | designed; the routines add to its census of 162, written in today's form, and `nb-pollfd-fill`'s count argument (two entries in a 16-byte cell) is the `cell` kind's length rule stated per entry, PRB-177's class. Owed to `LE56`: its `i-rget` answers `tt-i64` and `tt-raw` comes only from a syscall row or a parameter (`LE56.md:396-397`, `:456`), so `env-view`'s load through an `envp` entry and `nb-start-sp`'s result have no typing there; `LE56` states a `tt-raw` source for a word read from the kernel's initial stack, or the routines stay in its census untyped |
| `LE64` (`E346`) | a block holding a raw address is category B | `ti-rget` is B by construction |

### 5c. The order

| against | order | why |
|---|---|---|
| `E383` (`LE80`) | element 2 after | `Pty` and `Secret` reach erase only with a carrier; routines landed before are reached by nothing and gated by nothing |
| `E384` (`LE79`) | independent | under (d) the supervisor applies no parameter of arrow type; the order stood for N1 and N1t |
| `alarm-response/AR4` | element 3 mints before `AR4`'s design and builds before the element `AR4` mints | the routine's shape is fixed by (d)'s no-wait and the registry's rule, *"every cap linear and every error in the result sum"* (`docs/arcs/shrednet-arc.md:60`); which rung each arm takes is `AR4`'s. `notify`'s records clear at `AR4`'s build |
| `LE85` | element 3's `e`, `g`, `h` after | they drop under C3 first |
| `E84` | the four `bld-put` records clear with `E84` | decision 7 |
| `LE56` | independent; written before it, the routines join its census; after it, they are blocks | §5b |
| `E262`, `E366`, `E300` | independent | §5b |
| `E359` | independent; whichever lands second carries the classification rows | §5b |
| `E367` / `E388` | independent; if the ratchet's ledger exists when an element lands, that commit lowers the entries it clears, which the ledger's shrink-only rule requires; until then those entries are owned by this row | LE-32 |
| `:754` | `clock-open` and `clock-close` after the ruling | decision 8 |
| one lib-touching build at a time | element 1 first (no dependency), then 2 after `E383`, then 3 after `LE85` | the tree's serial build rule |

### 5d. Position sweep: Shard 7, the crossing

Each class of `attack-position.md:228-264` that a routine here reaches.

| class | CWE | state for these routines | held by |
|---|---|---|---|
| the kernel writes past the cell it was handed | 787, 120 | `clock_gettime` and `nanosleep` write 16 B into 16 B cells the routine made; `poll` writes `revents` inside the 16 B the fill made for two entries | construction: each cell made in the routine at the kernel's size; `LE56` B4 `out-cell` once typed |
| the kernel writes into a cell the program holds as immutable | 471 | every out-cell is fresh, made by `ti-bnew` in the routine | construction |
| an extern declared at a type that differs from what the routine does | 686, 843 | eight crossings and four `prim2lib` rows added | `E262`'s fixed text; `LE56`'s J |
| a value forged from an integer at a handle type | 822, 843 | `adopt-pty` mints a `Pty` from an `I64`, as `adopt-fd` mints an `Fd`; N0 would mint a resident | named limit, the existing one: `pty.port:30-32` confines the mint to acquisition, and `E262`'s atom pin and `tool-authority/TA12` hold where it may be declared. N0 is refused by Q1's framing |
| an argument truncated at the crossing | 197, 681 | `pollfd.fd` is 32 bits (`nb-pollfd-fill` writes four bytes) | holds: an `Fd` or `Sock` word is a kernel descriptor, below 2^31 |
| a string without its terminator, or with an interior NUL | 170, 158 | `env-view`'s key is a counted `Str` compared byte by byte; a zero byte in it matches no entry | construction (§5a) |
| a kernel error code read as a value | 393, 252 | `time-err`, `sleep-err`, `poll2-err`, `pty-rerr` carry it; P2 would have carried it in `idx` | errors as values; decision 4 |
| a routine builds its result at the wrong tag or field order | 843 | every wrapper builds a sum | `E300`; until it builds, each gate row reads every arm |
| an error arm that consumes a handle without closing it | 772, 775 | `pty-rerr` consumes the `Pty` | construction: `nb-pty-read` closes before building it. `sock-recv`'s `recv-err` keeps PRB-228's open leak (`attack-position.md:243`), `sys-face/SF15`'s |
| a value read from shared memory twice | 367 | the environment is in the process's own stack, private after `execve`; read once per `env-view` | holds |
| a call the program's effect row did not grant | 862 | eight new crossings | `E39`; `E359`'s classification for code nobody trusted |
| **the environment steers a privileged program** (Shard 10 continued, `attack-position.md:401`) | 454, 15, 427 | that row holds the class by construction: *"a chirality program reads no environment variable, the launcher passes a `[NULL]` envp"*. After element 1 a program reads one; the sealed image still gets an empty vector, so every `env-view` there answers `env-none` | the launcher's `[NULL]` envp (`E360`). The row's first clause stops being true and is owed a restatement by the session that holds the bank |
| **an environment value taken as trusted** | 807 | `env-view` returns an ordinary `Str` | type: the value is input like any read; named here because Shard 7's table lacks the class, reported for the register |

Element 3's `sock-try-send`, added by its DESIGN re-audit. The rows above that it reaches:
an extern declared at a type that differs from the routine (`E262`'s fixed text, `LE56`'s
J); a kernel error code read as a value (`ts-err` carries it); a result at the wrong tag
(`E300`; until then the gate row reads every arm); an error arm that consumes a handle (none
does: every arm returns the `Sock`, §5a); a call the effect row did not grant (`E39`,
`E359`). `len` is the payload's own `blen`, so no width is truncated. Three classes the
sweep adds:

| class | CWE | state for this routine | held by |
|---|---|---|---|
| **a short write that leaves a stream mid-frame**, so the peer reads the next frame from inside this one | 130, 436 | a stream send above one buffer is cut (§2.6) | construction: a payload above 2240 B is refused before the call, so every send is one buffer, whole or refused; the unreachable `ts-cut` closes per `sfd-cut`'s rule (§5a). Named here because Shard 7's table lacks the class, reported for the register |
| a sender that blocks on a peer that stops reading | 400, 833 | `sock-send` blocks on a full buffer (`sys.chiral:955-1001`) | construction: `MSG_DONTWAIT`; a full buffer is `ts-full`, measured |
| a signal that kills the sender at a closed peer | 400 | `write(2)` dies by signal 13 (§2.6, PRB-229) | construction: `MSG_NOSIGNAL`; `EPIPE` is `ts-hup`, measured with the process alive |

### 5e. Position sweep: Shard 9, a secret's placement, for element 2

Added by the DESIGN audit. The secret routines build, copy and free the cell that holds a
`Secret`'s plaintext, so each class of `attack-position.md:265-289` they reach is answered.
Shard 9 is swept for labelled values (`E336`), and a `Secret` carries no label
(`LE80.md:401-405`), so most answers are the named limit §5a states: custody, not placement.

| class | CWE | state for these routines | held by |
|---|---|---|---|
| the compiler spills a secret to the stack | 316, 226 | hand code keeps every register in a slot (`mach.chiral:43`); `nb-copy` leaves the last byte in one | named limit: hand blocks holding secrets are `LE56`'s (`E336 SPEC:46`); a label on `Secret` would be `LE80`'s decision 5 reopened |
| the program writes a register secret into a heap cell | 316, 212 | the seal writes the plaintext into a fresh arena cell by design, as did its source | named limit: the plaintext's home is the cell (`LE80.md:390-400`); `mem` content is `key-custody/KC89`'s (`E360 SPEC:63`) |
| a callee saves a caller's secret in its frame | 316 | `nb-copy`'s frame holds the byte it moves | as the spill row |
| secret bits left in a register or the flags at return | 226, 212 | the encoder's scratch registers hold the last byte after `nb-copy` returns | named limit, as the spill row; `E336`'s V5 zero step reaches compiled labelled code only |
| a secret handed to code that stores it: hand TAL, an extern | 212 | the three routines are that code | construction for custody: the routines are the single exit (`secret.chiral:3-7`, `LE80.md:394-400`); placement as the spill row |
| a released heap secret read later | 226, 244 | `secret-wipe` zeroes the payload before the handle is consumed; `secret-reveal` hands the cell out unzeroed | construction for wipe; named limit for reveal, `secret.chiral:9-13`, restated at `:40` by element 2 |
| the compiler removes the clearing code | 14 | `nb-pool-zero` is a hand routine no optimizer reads | construction: hand TAL passes no peephole; element 2's seal-and-wipe gate row reads the zeroed bytes |
| the kernel copies the registers at a syscall | 316 | the three routines issue none | holds |
| a forked child holds a second copy | 669 | a `Secret`'s cell is in the arena, which `fork` copies | named limit, `E336`'s V4 reaches labelled values only; `ownership-and-trust/O14` |
| the remaining classes (the grow stub, ALU scratch, speculation, timing of the zeroing, the physical register file, vector registers, an unlabelled secret-derived value, flags, the signal frame) | 316, 1342, 208, 1421, 226, 200, 1239, 212 | no labelled value reaches these routines; the seal allocates before it copies, so the grow stub pushes no plaintext byte, and ALU scratch is the register row above | Shard 9's own answers hold or do not apply; the unlabelled-value class is the named limit above |

## 6. The mint packet

Three elements. They split by what each waits on; within each, the parts share files and a
gate.

**Element 1: the host routines the tree calls today, and the stubs that do nothing.**
`time-mono`, `sleep-ms`, `poll2` with `Poll2R`'s error arm, the environment (E1: the stub's
cell, `nb-start-sp`, `ti-rget`, `env-open`, `env-view`, `env-close`), `port` and
`port-close` deleted, `k`'s fixture.

- band: `UNASSIGNED`, the next free number tree-wide (`docs/decisions/decision-lane-split.md:40-60`)
- catalog: `| E<NN> | **Every extern the tree calls on the clock, socket and environment sheets reaches a routine**: time-mono and sleep-ms as wrappers over the built clock_gettime and nanosleep floors, poll2 over nb-pollfd-fill and nb-sys-poll with Poll2R's poll2-err arm and both callers' arm, the environment from the initial stack (the entry stub stores rsp to an x-fin cell read by nb-start-sp, LE56's ti-rget at its spelling, env-open, env-view, env-close); puffer.chiral's port and port-close stubs deleted; e277-p1's k a def | law | the kernel's initial stack (LXBINFMTELFC:311-343, FD-210); poll's revents (LXPOLL:114-121, FD-100) | IMPL | requirement 8 under the 2026-11-22 direction: C8's 2 P and 27 M records on port-close, env-close and poll2, C8x's 4, and the masked env-open, env-view; LE-33. Designed by lowering-and-emit/LE84 | SH |`
- ledger: `| E<NN> | lowering | design | the clock, socket and environment routines: nb-time-mono, nb-sleep-ms, nb-poll2, nb-env-open, nb-env-view, nb-env-close in sys.chiral with six crossing-wraps rows; Poll2R's poll2-err; the stub's rsp cell, nb-start-sp and ti-rget in ir, emit-core, the Mach and x64; port and port-close deleted; e277-p1's k a def. Check: a phase whose rows run time-mono twice and read a nondecreasing value, sleep-ms 10 and read slept, poll2 on a socketpair with one side written and read idx, then timeout -1, env-view of a set and an unset key under env -i, the 13 env and 4 poll2 M records and the 12 port-close records gone from E388's report | lowering-and-emit/LE84, sys-face/SF3, SF4, clock/TI2 | SH |`
- size: about 15 files, 450 to 550 lines: `sys.chiral` +220 (six wrappers on `nb-now-ms-t`'s and `nb-sock-recv-t`'s scale), `crossing-wraps.chiral` +6, `ir.chiral`, `emit-core.chiral`, the Mach record and `x64/mach.chiral` +45 for `ti-rget` and the cell, `compile-emit.chiral` +12 for the stub and its displacement, `sock.port` +1, two demos +12, `puffer.chiral` -3, one fixture +2, a judge and its front end about 150. Every image's bytes move, by the six sys-lib routines and the stub alike (§4.1); Phase 25 re-pins E185_BASE_REV; the compiler reaches a new fixed point

**Element 2: the routines behind `E383`'s new carriers.** `adopt-pty`, `pty-read`,
`pty-close`, `secret-seal`, `secret-reveal`, `secret-wipe`; e242's `burn` fixtures on `Fd`.

- band: `UNASSIGNED`
- catalog: `| E<NN> | **Pty and Secret externs reach routines**: adopt-pty the nb-id peel, pty-close the shared nb-sys-close, pty-read a nb-sock-recv sibling answering EIO as pty-hup and closing the fd before pty-rerr; secret-seal a copy into a fresh cell, secret-reveal the cell moved into RevealR, secret-wipe nb-pool-zero over it, three prim2lib rows into native-lib, nb-pool-zero moved there; secret.chiral's host-binding claim restated as the limit; e242's burn fixtures on Fd and fd-close | law | a pty master's EIO at the slave's close (measured, LE84 §2.6) | IMPL | requirement 8: the externs E383's carriers bring to erase (LE80.md:241-243, :378); custody-executes/CU3 to CU5 and terminal/TM1 give the semantics. Designed by lowering-and-emit/LE84 | SH |`
- ledger: `| E<NN> | lowering | design | nb-pty-read in sys.chiral; nb-secret-seal, nb-secret-reveal, nb-secret-wipe appended to native-lib in bytes.chiral with nb-pool-zero moved from sys-lib; crossing rows pty-read, pty-close; prim2lib rows adopt-pty, secret-seal, secret-reveal, secret-wipe; one sys-row; the eight new crossings in E360's seal-safe-crossings and the row in seal-safe-rows if E360 has landed; e242-a1, e242-a3 on Fd. Check: rows opening a pty, reading its echo, closing the slave and reading pty-hup; seal, reveal and compare bytes; seal, wipe; prog/compiler.prog's E332 count unchanged; E242's gate verdicts unchanged | lowering-and-emit/LE84, custody-executes/CU3, CU4, CU5, terminal/TM1 | SH |`
- size: about 10 files, 250 to 300 lines. Built after `E383`

**Element 3: the write the alarm delivery needs, and the C3 fixtures.** `sock-try-send`,
one `sendto` under `MSG_DONTWAIT | MSG_NOSIGNAL` of a payload no longer than the smallest
stream buffer, 2240 B, whose every outcome threads the `Sock` back; `e`, `g`, `h` fixed in their fixtures. `notify`'s deletion and the supervisor's
rewrite are `alarm-response/AR4`'s (§4.2), on the author's ruling (d) (`:816`).

- band: `UNASSIGNED`
- catalog: `| E<NN> | **A socket write that neither blocks nor signals**: sock-try-send on sock.port, one sendto(fd, ptr, len, MSG_DONTWAIT plus MSG_NOSIGNAL) in nb-sock-try-send of a payload refused above 2240 B (ts-err 90, nothing written) so no send is cut, TrySendR's five arms ts-sent, ts-full (EAGAIN, nothing queued), ts-cut (unreachable under the bound; framing lost, close the Sock), ts-hup (EPIPE, ECONNRESET), ts-err, each threading the Sock back: the write alarm-response/AR4's delivery issues under records/author-calls.md:816 (d); e278's e, g, h defs at their declared types | law | send(2)'s MSG_DONTWAIT and MSG_NOSIGNAL (LXSEND2:167-172, :214-217, pinned under FD-206); af_unix's stream send split at min(sk_sndbuf/2-64, SKB_MAX_HEAD(0)+UNIX_SKB_FRAGS_SZ) and its sent-or-error return (LXAFUNIXC:2313-2317, :2395), the 4608 B SO_SNDBUF floor (LXSOCKCOREC:1328), the no-wait EAGAIN before any signal test (LXSOCKCOREC:2923-2927); measured, LE84 §2.6 | IMPL | requirement 8: the one crossing (d) needs below the type check, so notify's records (P 4, M 2 with supervise-step's, and the supervise cascades) clear at AR4's build; C3's e, g, h after LE85. Designed by lowering-and-emit/LE84 | SH |`
- ledger: `| E<NN> | lowering | design | nb-sock-try-send in sys.chiral with its sys-row nb-sock-try-send 44 and a crossing-wraps row; sock-try-send and TrySendR in sock.port; the crossing in E359's nameable set and E360's seal-safe-crossings where those have landed; e278 a1, a2, a4. Check: a phase whose rows fill a socketpair with 24-byte and with 2240-byte frames until ts-full and count no ts-cut, read one frame on the far end and read ts-sent, send 2241 bytes and read ts-err 90 with the far end reading nothing, close the far end and read ts-hup with the process exiting by its own code and not by SIGPIPE; E278's gate verdicts unchanged | lowering-and-emit/LE84, alarm-response/AR4, E42, E26 | SH |`
- size: about 7 files, 110 to 160 lines: `sys.chiral` +50 (the length test, one `sendto` and a five-way split, on `nb-sock-send-rest-t`'s scale), `sock.port` +8, `crossing-wraps.chiral` +1, `target-linux.manifest` +1, the judge and its rows about 50, three fixtures +6. Built after `LE85` (the fixtures); the routine waits on nothing, mints before `AR4`'s design and builds before `AR4`'s element

**What clears, by element** (§2.7's records; a def that lowers may then meet another cause,
which the build measures with `E388`'s report):

| records | element |
|---|---|
| P 2, M 10: `puffer-close` / `port-close` | 1 |
| M 13: `env-close` (with `env-open`, `env-view` masked); M 4: `poll2`; M 9 cascades (`node-main`, `wl-init`, `main`) | 1 |
| C8x 4: `k` | 1 |
| P 4, M 2: `supervise-step` / `time-mono` and `fire-earliest` / `notify`; P 2, M 1: `supervise` cascades | 1 and the element `alarm-response/AR4` mints over element 3's routine (`supervise-step` calls `fire-earliest`, so it cascades until then) |
| P 1: `e42_supervisor_accept`'s `compile-main` / `clock-close` | `:754` |
| M 4: `fill` / `bld-put` | `E84` |
| after `E383`: `adopt-pty`, `pty-read`, `pty-close` in 307 roots, `secret-*` in 5, `burn` in 4, each a C8 record once carried | 2 |
| after `LE85`: `e`, `g`, `h` in 3 roots | 3 |

**Named, owed to the session that holds the arc and the bank** (none written here): the
roster row's state; `sys-face/SF3`, `SF4`, `SF11`, `terminal/TM1`, `clock/TI2` and
`custody-executes/CU3` to `CU5` each read the routine designed here; Shard 10 continued's
first clause restated (§5d); the class *"an environment value taken as trusted"* for
[[bug-classes]]; owed research: vdso(7), pty(7) and `n_tty.c`, how Go and musl find `envp`.

⚑ *2026-11-22, Q1 settled by principle and precedent at the reconcile stage, not an author ruling: N1. The caller passes the supervisor a handler function, so `notify` answers through code the caller already holds and no routine forges a capability (`docs/decisions/decision-capability-model.md` item 1); Koka compiles effect handlers this way. N2 would fix a wire format ahead of `E26`. The author may overrule.*

⚑ *2026-11-22, DESIGN audit: the settlement above is withdrawn and Q1 is back with the author. It rested on N1 covering N2's case through a handler that crosses on a `Sock` it closes over, and the checker refuses that handler (`E260`; probes n1a and n1b, §2.6): at the declared type `(=> I64 KontMsg)` a handler holds no channel and cannot reach the resident the alarm's `rid` names. N1t (§4.2), a handler threading the supervisor's `SockVec`, keeps N1's reasons and reaches the resident (probe n1c). §5 row 2 and Q1 are restated; elements 1 and 2 do not wait on it.*

## 7. DESIGN audit, 2026-11-22

Verdict **BLOCKED** on Q1, for element 3 alone. Elements 1 and 2 pass and do not depend on
it. Read at `26bfd24c`; probes in §2.6. Fixes made in place:

1. §2.3, §2.4: 47 unrouted names, not 46 (`k` matched a label prefix), and 30 fixtures;
   the census re-run, identical.
2. `clock.port` spans: `EnvR` `:28-30`, `SleepR` `:24-27`; `x-fin` `:550-608`;
   `x64-self-calls` `:612-618`.
3. §4.1: element 1 moves every image whichever shape is chosen, since `sys-lib` is linked
   whole; the cost was charged to E1 alone. The re-pins (Phase 25's `E185_BASE_REV`, the
   baseline-binary phases, Phase 34) and C1 == C2 are stated.
4. §4.1: E3, the frame-chain walk, added and refused.
5. §5 row 1, §5b: `LE56` as designed does not type `env-view`'s load through an `envp`
   entry or `nb-start-sp`'s result (`LE56.md:396-397`, `:456`); recorded as owed to `LE56`.
6. Decision 5, §5a, §5b, §6: the secret routines cannot sit in `sys.chiral` as `prim2lib`
   targets (`E204`); they join `native-lib` and `nb-pool-zero` moves there.
7. §5b: `E360`'s `seal-safe-crossings` and `seal-safe-rows` classification, which a new
   crossing needs (`E360 SPEC:113`), and the two calls new to any crossing for `E359`.
8. §5a: the spill ceiling `CU4` asks for and the limit `CU5` asks to restate.
9. §5e: Shard 9's position sweep for element 2.
10. §4.2, §5 row 2, Q1, §6 element 3: N1's forbids column was false (probes n1a, n1b);
    N1t added; Q1 reopened; N2's `E39` wording.
11. §6: the catalog kind is `law`, as `E383`, `E384`, `E387` and `E388` carry.
12. The reconcile ⚑ cited `.planning/`, a tier violation; the path is dropped.
13. Decision 10: P1 is read for its time as well as its verdict.

**FLAG, Q1 (author):** the alarm handler is N1 (answers in place, or connects by name per
alarm; reaches no held resident), N1t (the handler threads the supervisor's `SockVec`), or
N2 (the supervisor writes a fixed alarm frame to the resident). Recommendation N1t.

⚑ *2026-11-22: Q1 ruled by the author, in session, choosing (d) (`records/author-calls.md:816`): the typed alarm is written to the resident's own socket with no wait, the answer arrives through `poll`, and silence, garbage and hangup are bad input on the response ladder ([[arcs/alarm-response-arc]]). The delivery is `alarm-response/AR4`; element 3 above is written for N1t and is owed a revisit against (d) before its mint. Elements 1 and 2 do not change.*

⚑ *2026-11-22, revisit against `records/author-calls.md:816` (d), RESCOPE (`records/lowering-and-emit.md` LE-41): element 3 said `notify` became a handler parameter of `fire-earliest`, `supervise-step` and `supervise` threading the `SockVec` (N1t), built after Q1 and `E384`. Under (d) `notify` is deleted and the supervisor writes the typed alarm itself, so the rewrite of `supervisor.chiral` is the element `alarm-response/AR4` mints, and element 3 keeps the one crossing (d) needs below the type check, `sock-try-send`, with e278's fixtures (§4.2's split, §5a, §6). Element 3 no longer waits on Q1 or `E384`; it mints before `AR4`'s design and builds after `LE85` and before `AR4`'s element. Elements 1 and 2 do not change.*

## 8. DESIGN re-audit of element 3, 2026-11-22

Verdict **PASS** for element 3 as rescoped by LE-41 against `records/author-calls.md:816`
(d). Elements 1 and 2 were not re-read. Read at `581ad949`, with `1f57e9ba` touching no
`lib/` file or pinned source since (its `shrednet/SN50` designs a non-blocking connect, no
send); probes in §2.6, run on
shredtower through `tools/contain/remote.sh` and on this VM. Fixes made in place:

1. §4.2's write row, §6's catalog law: the one-buffer bound cited `LXAFUNIXC:2314` alone; a
   stream buffer is also capped at `SKB_MAX_HEAD(0) + UNIX_SKB_FRAGS_SZ` (`:2317`), 36544 B,
   so at the default buffer a 36545 B frame is cut though it is far below `sk_sndbuf / 2 -
   64` (measured). The floor `SO_SNDBUF` clamps to (`LXSOCKCOREC:1328`) gives the smallest
   buffer, 2240 B.
2. §4.2, §5a, §6: the probe owed to the SPEC's step 0 is run (§2.6). A short write on a
   stream is real above one buffer and leaves the stream mid-frame, the desync `:821`'s
   reset to safe forbids the ladder to inherit; seqpacket never cuts. The routine now
   refuses a payload above 2240 B before the call (`ts-err 90`, nothing written), so every
   send is one buffer, whole or refused, and `ts-cut` is unreachable, kept for totality
   under `sfd-cut`'s rule (`sock.port:55-56`): framing lost, close the `Sock`.
3. §5a: `EINTR` is unreachable under `MSG_DONTWAIT` (`LXSOCKCOREC:2923-2927`, measured),
   stated; the empty payload's arm at a closed peer is `ts-hup`, measured.
4. §5d: element 3's position sweep, with the class *"a short write that leaves a stream
   mid-frame"*, which Shard 7's table lacks.
5. §6: the ledger check gains the 2240 B fill and the 2241 B refusal; the size gains the
   length test.

Checked and holding: every arm hands the linear `Sock` back (§5a); `EAGAIN`, `EPIPE` and
success map as designed, measured; `ECONNRESET` was never returned by a send and maps to
`ts-hup` harmlessly; no non-blocking send exists in the tree (no `MSG_DONTWAIT`, `16448` or
`O_NONBLOCK` under `lib/`), so the delta is no phantom; nothing element 3 lands presumes
`AR4`'s design: which rung each arm takes stays `AR4`'s, and the 2240 B bound is the
kernel's, a size `AR1`'s frame must fit. Prior art as §2.8 (FD-206, FD-244); queried
`records/findings.md` for `short write`, `partial write`, `sndbuf`, `SO_SNDBUF`: FD-206
alone (`records/findings.md:6053`), whose sentence that *"a payload under half the send
buffer is one buffer"* omits the `:2317` cap, measured false at 36545 B, owed a correction
by the session holding the findings. Unpinned, owed to the SPEC's step 0: that the
`wmem_default` sysctl is clamped to the same 4608 B floor (`net/core/sysctl_net_core.c`).

**Owed to the session holding the arc** (none written here): `pack.py --mint` refuses this
row, already minted as `E392`, `E393`, so element 3's number, catalog and ledger rows are
allocated by hand from §6 and the roster row's elements cell gains it; Shard 7's new class
for the bank; FD-206's correction.

⚑ *2026-11-22: element 3 minted `E406` (catalog, ledger, roster cell), after the DESIGN re-audit PASS.*
