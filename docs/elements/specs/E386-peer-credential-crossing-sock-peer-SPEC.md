---
element: E386
slug: peer-credential-crossing-sock-peer
title: "**The peer-credential crossing: sock-peer-cred reads the family through getsockname, then SO_PEERPIDFD and SO_PEERCRED, on any Sock**"
design: arcs/parts/shrednet-SN43.md
status: audited
updated: 2026-11-22
---

# E386 SPEC: **The peer-credential crossing: sock-peer-cred reads the family through getsockname, then SO_PEERPIDFD and SO_PEERCRED, on any Sock**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/shrednet-SN43.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

## 1. Deliverable

- **After this runs:** a program holding any `Sock` (from `sock-connect`,
  `sock-accept`, `socketpair` or `nb-sock-connect-in`) calls
  `sock-peer-cred s` and gets a `PeerCredR` with the `Sock` on every arm:
  `pcr-r pid ino uid gid` for a unix peer whose process was not yet reaped,
  `pcr-gone uid gid` for one whose tasks are gone, `pcr-no-peer` for the
  kernel's no-peer answer, `pcr-not-unix family` for any socket that is not
  `AF_UNIX`, `pcr-len len` for a returned length the body did not ask for, and
  `pcr-err errno`. The body reads the family through `getsockname` (51), then
  `getsockopt(SOL_SOCKET, SO_PEERPIDFD)` (55, option 77), takes the pidfd's
  pidfs inode through `E257`'s helpers and closes it on every path, then
  `getsockopt(SOL_SOCKET, SO_PEERCRED)` (option 17). A native judge in Phase
  175 runs it across a socketpair, two processes over a pathname, a reaped and
  an unreaped peer, a full descriptor table and a tether, with nine compiler
  builds on pinned red sets and two census mutants.
- **Chosen shape:** Shape B with Shape D2 (design §5,
  `docs/arcs/parts/shrednet-SN43.md:199-205`): the family read first in the
  body, the pidfd's inode carried as a value beside the pid, the pidfd closed
  before the crossing returns. The sum and extern are §5's (`:207-218`); the
  four steps are `:232-252`; the constants `:254-255`; the arms' meanings, for
  the extern's comment, `:221-230`. One element (`:346-349`).
- **Non-goals:** no `setsockopt` crossing and no `SO_PASSCRED` (Q9, `:267`);
  no pidfd returned (Q13, `:271`); no `SN1` index on `PeerCredR` (Q10,
  `:268`); no carrier of the credential into a connection (`shrednet/SN40`,
  Q11); no split of `Sock` by family (Shape C, refused at `:159-170`); no
  change to `AccR`, `ConnR` or `SockPairR` (Q1, `:259`); no errno in any
  message; no `SCM_PIDFD` path. No crossing is renamed.

## 2. What the code forces

Re-read 2026-11-22 at `e7d1d20f`. `lib/`, `prog/` and
`tools/test/run-tests.sh` are clean against HEAD (`git diff --stat HEAD`
empty for them), so every line below is HEAD's.

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| the sum and extern, `lib/ports/sock.port:58-61` (`SendFdR`), `:63-83` (externs) | `PeerCredR` beside the other sums, the extern beside the other crossings, spellings `-r`/`-err` | sums at `:25-61`, externs at `:63-83`; `sock-accept` is `(=> (1 l LSock) AccR)` at `:74`, the form the new extern copies | agrees: `PeerCredR` after `SendFdR`'s last line `:61`, the extern after `sock-close` `:79` |
| the custody law, `sock.port:3-11` | states the Sock on every arm | the header names `acc-err` as its instance and says "Each sum's own comment states which of its arms return what" (`:10`) | agrees: `PeerCredR`'s own comment states it; the header is not edited |
| the class of `PeerCredR`, `lib/lowering/tal/erase.chiral:93-98` | a boxed sum | six constructors, each with a field: neither all-nullary nor one-ctor-one-field, so `dc-cell` | agrees: `ti-cona` with tags 0 to 5 in declaration order |
| the carrier, `lib/lowering/compile-front.chiral:43-45` | `Sock` peels to a word | `(str-eq n "Sock")` is the first case of `porttype-word?` | agrees: the `Sock` field is the fd word |
| the entry stub, `lib/lowering/compile-emit.chiral:251` | not in the design | `cw-entry-fn c w (length I64 args)` | agrees: k = 1 |
| the floor helpers, on `nb-sys-accept4-t` (`lib/lowering/tal/sys.chiral:1286-1291`) | two value-in, rax-out helpers for 51 and 55 | `nb-sys-accept4-t` is a 4-argument `ti-sys`; `nb-sock-send-rest-t` issues a 6-argument one (`:1060`) | agrees: `getsockname` 3 arguments, `getsockopt` 5 |
| fresh out-cells, `lib/lowering/tal/bytes.chiral:772-775` | each cell zeroed by the body | "ti-bnew does not zero its payload" | **constrains:** every cell, the length cells included, is written with `nb-put-u32` before its address is taken |
| the writer and reader, `bytes.chiral:534` (`nb-put-u32 cell off val`, returns the cell), `:225` (`nb-unpack32 cell off`, unsigned) | as named | as named: `nb-unpack32` composes four `ti-bget`s, so 0xffffffff reads 4294967295 | agrees: the sentinel compare is against the constant 4294967295 |
| the address and the call, `nb-sock-send-fd-t`'s comment (`sys.chiral:1083-1084`) | not in the design | "The payload address is taken after both calls, so nothing allocates between it and the tail's sendto" | **constrains:** each body takes its `ti-bptr`s after its last `ti-bnew` and calls the helper next |
| the inode read, `nb-sys-fstatfs-type-t` (`:727-737`), `nb-sys-fstat-ino-t` (`:713-723`), `nb-sys-close-t` (`:206-209`) | reused as `E257` uses them | each takes the fd in register 0 and returns the value or `-errno`; `E257` compares f_type to 1346978886 (`:2066`) and answers 95 off pidfs (comment `:2008-2011`, body `:2182`) | agrees. The design's `:2009-2012` is the comment, which holds |
| step 2's request, FD-237 (`LXSOCKCOREC:1869`) and the probe below | a request of 4 returns 4 | the kernel cuts a larger request to 4 and copies a smaller one as given, installing the pidfd either way: a request of 2 returned 0, length 2, and a descriptor (measured) | **constrains:** a mutant requesting 2 reaches `pcr-len` with a live pidfd, so the close before `pcr-len` is observable (environment build E2, §4) |
| step 4's request, FD-237 (`LXSOCKCOREC:1851-1858`) | a request of 8 returns 8 | measured: 0, length 8 | agrees: environment build E1 reaches `pcr-len 8` |
| `getsockname`'s returned length, FD-206 (`LXSOCKETC:274-298`) | not checked | measured on an accepted socket of a bound listener: 0, length 107, family 1; a socketpair end: length 2; a TCP client: length 16, family 2 | agrees: the body reads the family and checks no length, as the design's step 1 says |
| the full table, design residue 3 (`:415-416`) | `pcr-err 24` | measured at the limit: `getsockname` succeeds, `SO_PEERPIDFD` returns `EMFILE`, `SO_PEERCRED` succeeds | agrees: F1 answers `pcr-err 24` from step 2 |
| the table, `lib/lowering/tal/crossing-wraps.chiral:22-70` | one row | `"sock-accept"` at `:52`, the `nil` run at `:70` | agrees: the row goes after `:52`; `:70` gains one `)` |
| the E76 permit, `lib/lowering/tal/target-linux.manifest:20-76` | rows 51, 55 | `nb-sys-accept4` 288 at `:55`, the `(nil)` run at `:76`; numbers at LXSYSTBL64:63 (getsockname, 51) and `:67` (getsockopt, 55), the pin and lines the design cites and the manifest's own comments name | agrees: two rows after `:55`, `:76` gains two `)`. The four composite defs issue no `ti-sys` and owe no row (`sys.chiral:1115-1122`, the E127 reason) |
| `sys-lib`, `sys.chiral:3156-3199` | six entries | `(cons nb-sys-accept4-t` at `:3182` | agrees: six entries after `:3182`, the closing run gains six `)` |
| extern honesty, `lib/module/loader.chiral:467-474` (E204) | not in the design | refuses a pure-spined extern whose name has a row | agrees: the extern is `=>` |
| the extern table, `enforcement/N70` (`docs/arcs/enforcement-arc.md:624`) | "takes the new row" | unbuilt: no table in `lib/` names `sock-accept` besides `crossing-wraps` | **constrains:** nothing to edit; residue (§5) |
| the protocol columns, design Q12 (`:270`) | the name lands with whichever of this element and `E379` builds second | `lib/protocol/shrednet/` does not exist; `E379`'s SPEC lists `SN43`'s crossing as residue (`docs/elements/specs/E379-shrednet-protocols-four-profile-forms-SPEC.md:49`, `:361`) | **constrains:** step 0 checks; if `E379` has landed, step 2 adds `sock-peer-cred` to the three columns' `(ports …)` clauses, else `E379`'s build owes it (§5) |
| the syscall map, `tools/syscall-map/syscall-map.py:143-155`, `docs/definitions/syscall-map.md:81`, `:85` | not in the design | rows 51 and 55 read `-`. The generator's crossing regex matches `TFn` and every def is `TIFn` (PRB-232, `records/lenses/problems.md:3059`), so a regeneration rewrites about 44 rows. `E199` hand-edited its row and added to `FACE_TO_SYSCALL` (`docs/elements/specs/E199-sock-send-fd-lowers-tal-SPEC.md:421-422`) | **constrains:** the same two moves here, the map's rows 51 and 55 by hand, PRB-232's owner left to fix the regex |
| other units on the same files | not in the design | `E339` (SPEC audited, unbuilt) adds `RecvFdR`, a `recvmsg` row, a table row and `sys-lib` entries to the same four files; `E356` is designed | **constrains:** the build-order rules in §3 |
| the land re-pins, `c0cdbb64` (E338's build) | not in the design | six routines joining `sys-lib` moved `prog/gate-region-buffer.chiral`'s `@Q@` pin (`:331`) and `tools/test/samples/e39/corpus.tsv` | **constrains:** both re-pinned at land, with a dated comment as E338 left at `prog/gate-region-buffer.chiral:569-573` |
| the gate's phase | number unpicked | `run_phase` lines reach 165; SPECs claim through 174 (173 `E379`, 174 `E385` at `docs/elements/specs/E385-insecure-mark-values-address-typed-SPEC.md:27`); nothing names 175 (grep of `docs/`, `records/`, `tools/`, `.planning/`, `prog/`, 2026-11-22) | **constrains:** Phase 175, re-grepped at step 0 |
| the gate's form, `records/author-calls.md:546` | a judge and fixtures | every gate is chirality; a judge is a raw `.chiral` module with no `extern` (`:698`), built by `tools/test/judge.sh`; E338's gate is the socket precedent (`prog/gate-sock-listen.chiral`, `tools/test/sock-listen.sh`, `tools/test/samples/e338/`), each fixture run through `gj-run-argv` (`lib/evidence/gate-judge.chiral:168`) | **constrains:** `prog/gate-peer-cred.chiral`, `tools/test/peer-cred.sh`, fixtures in `tools/test/samples/e386/` |
| one-line mutants, `tools/test/sock-listen.sh:55-78` | the design's five mutants | `edit_def` refuses unless exactly one line changes; a row deleted from the table unbalances it, so E338's M1 renames the key (`:17-22`). The swap and the "check removed" mutants each change two lines. Every front end carries its own `mutant` and `edit_def` (`sock-listen.sh:56`, `tools/test/send-fd.sh:58`, `tools/test/open-ro.sh:59`), and a list of edits applied in order to one scratch file is E182's `mutlib` (`tools/test/arity.sh:152-166`), whose loop checks only that the file changed. The judge reads a `mut` line's two sources and counts no changed lines (`prog/gate-sock-listen.chiral:17`, `:115-119`) | **constrains:** `peer-cred.sh`'s own `mutant` takes a list of edits, applied in order, each an `edit_def` refused unless it changes one line; a step 3 edit inside this element's new front end, with `tools/test/judge.sh` and every other front end untouched. Each needle names its register, so the first edit of a pair leaves the second's needle unique |
| a run whose uid differs from its gid, design build note (`:364-367`) | named by the SPEC | the sandbox runs as uid 0, gid 0; `/usr/bin/setpriv --regid 1 --clear-groups` gives uid 0, gid 1 (measured: `SO_PEERCRED` on a socketpair reads 1, 0, 1 under it) | **constrains:** the socketpair fixture runs under `setpriv` when the front end's uid is 0, and row P1 reads that the ids differ |
| the truth a fixture compares against | the program's own pid, uid and gid | no extern returns the pid or ids; `open-ro` (`lib/ports/file.port:16`), `read` (`lib/ports/fd.port:35`), `str-split` (`lib/prelude/string.chiral:47`) and `str->i64` (`lib/prelude/prelude.chiral:150`) exist; under `tools/contain/contain.sh` `/proc/self/status` reads the namespace's own pid (measured: `Pid: 1` in a fresh pid namespace, `Gid: 1 1 1 1` under `setpriv`) | **constrains:** a fixture takes its truth from `/proc/self/status`, `Pid:` field 1, `Uid:` and `Gid:` field 2 (effective) |
| two processes, a reaped peer, an unreaped peer | S2, G1 and the optional unreaped row | no extern forks or waits on a process by number (design `:62`) | **constrains:** the judge's `/bin/sh -c` scripts start the processes, sequenced by socket paths and a FIFO (§3 step 3, measured below) |
| a tether, design gate row R1 (the mint packet, design `:355`) | "the harness's loopback listener" | the tree has none: no `AF_INET` listen crossing (`native-protocol/N3`, `docs/arcs/native-protocol-arc.md:62`, open), and no gate starts one (grep of `tools/test/` for `127.0.0.1`, one refused-connect row in `transport.sh:167`). No gate runs `python3` today (grep of `tools/test/*.sh`: one comment, `check-cli.sh:4`), and `docs/arcs/zero-python-arc.md` removes it from the tree, so a listener in Python is a new dependency against `goals/self-tooling`. bash's `/dev/tcp` only connects; the sandbox has no `nc`, `socat` or `busybox`; a C or Perl listener is another toolchain in a gate. A listener is not needed: a TCP socket that connects to its own port is connected to itself, and `sock-connect-in`'s blocking connect to `127.0.0.1:P` lands there whenever the kernel picks `P` as the source port. Loopback works under `contain.sh` (measured) | **constrains:** R1 has no listener and no peer process. `tether.prog` packs `127.0.0.1:P` once (`parse-quad`, `pack-sa-in`, `lib/protocol/inet.chiral:99`, `:36`) and dials it with `nb-sock-connect-in` (`lib/ports/sock.port:69`) in a tail-recursive loop until `conn-r`, a bounded count of tries; `P` has the parity of the range's low end (`connect` tries that parity first, FD-239) and is inside `/proc/sys/net/ipv4/ip_local_port_range`, picked per run by the script. A tail call is a jump (`docs/banks/unboxed-products.md:173`, a mutant at 1M iterations under 8 MB). `prog/samples/e129_sock_connect_in_refused.prog:25`, `:29` is the import and the dial |

**Measured 2026-11-22**, kernel 6.12.115 in this sandbox, Python `ctypes` over
raw `getsockopt` and `getsockname`, each run through `tools/contain/contain.sh`
(caps 64 to 256 MB, peaks 4 to 21 MB, exit 0). The audit's probe (design §7)
measured the inode, zombie and reaped readings; these add what the gate's
shape rests on.

- `getsockname` with a 4-byte cell and a requested length of 2: a socketpair
  end returns 0, length 2, family 1; an accepted end of a bound listener 0,
  length 107, family 1; a loopback TCP client 0, length 16, family 2.
- On the TCP client `SO_PEERPIDFD` is `ENODATA` (61), which mutant MF's R1
  reading rests on.
- A loopback TCP self-connect, no listener, by bash's `/dev/tcp` in a loop
  (the audit's probe, 2026-11-22): even ports 40000, 40002, 51234 connected
  to themselves after 40,557, 2,512 and 21,586 refused tries, about 11 µs a
  try, `/proc/net/tcp` showing `0100007F:P 0100007F:P` established and a line
  written read back; the odd port 40001 never did in 150,000 tries. On a
  self-connected socket (port 40004, 444 tries): `getsockname`'s family is 2,
  `SO_PEERPIDFD` is `ENODATA` (61), `SO_PEERCRED` returns 0, -1, -1.
- `SO_PEERCRED` with a request of 8: 0, length 8. `SO_PEERPIDFD` with a
  request of 2: 0, length 2, a pidfd installed; with 8: 0, length 4.
- `RLIMIT_NOFILE` set to the next free descriptor: `getsockname` 0;
  `SO_PEERPIDFD` -1, `EMFILE`; `SO_PEERCRED` 0, length 12.
- G1's script (below), with Python stand-ins for the two fixtures: the dial
  connects, closes and is reaped by the shell before the FIFO opens;
  `SO_PEERPIDFD` is `EINVAL` and `SO_PEERCRED` still reports the dial's pid.
- The unreaped script: the dial is a child of the process that `exec`s into the
  reader, a watcher writes the FIFO once `/proc/<dial>/status` reads `State: Z`;
  `SO_PEERPIDFD` succeeds and `SO_PEERCRED` reports the pid the shell's `$!`
  gave.

- **Constraints carried into §3:** zero every cell with `nb-put-u32`; `ti-bptr`
  after the last `ti-bnew`; each constant a mutant edits on its own line, the
  request and the checked length in separate registers; insertion points and
  closing counts above; the syscall map by hand; Phase 175; fixtures that read
  `/proc/self/status`; `setpriv` on the socketpair run; shell-sequenced
  processes; a self-connected loopback TCP `Sock` in R1, a port of the low end's
  parity per run, no listener; a multi-edit `mutant` in this element's front end.
- **Refusals:** none. Every target admits Shape B with D2.

### Prior art

Carried from the design (`:95-110`), each pinned: libwayland's
`wl_client_get_credentials` returns pid, uid and gid from `SO_PEERCRED` and
warns that a pid is racy and a socketpair's credentials are its creator's
(WLSERVERC:646-655, FD-206); OpenSSH's `ssh-agent` gates on the peer's euid
and reads no pid (SSHAGENTC:1995-2004, FD-208); systemd names a process by its
pidfd's inode and refuses without pidfs (SDPIDFDUTIL:288-300, FD-150), which
`E257` follows and step 3 reuses. FD-237 pins every kernel reading the body
rests on: the constants (LXASMSOCKETH:9, `:30`, `:136`), the ucred layout
(LXSOCKETH:183-187), effective ids per reader namespace (LXSOCKCOREC:1665-1671),
the no-peer answer, the length rules (LXSOCKCOREC:1851-1858, `:1869`),
`ENODATA` and `EINVAL` from `SO_PEERPIDFD` (LXSOCKCOREC:1876,
LXFORKC109:2097-2098), close-on-exec (LXFORKC109:2048). This SPEC's
measurements above add the request-2 and `EMFILE` readings on 6.12.115.

Still owed, none blocking (design §7): R3 (`bpf-cgroup.h`'s getsockopt
macro), R4 (systemd's peer-pidfd reader and the D-Bus `ProcessFD` key,
unpinned prior art for the inode beside the pid), R5's source reading in
`kernel/exit.c` (the zombie answer is measured, the source unread). The
request-2 behavior of `SO_PEERPIDFD` is measured here and not read in the
pinned `LXSOCKCOREC`; it belongs with R5's `FD` row.

## 3. Change plan (ordered, commit-sized)

### Build order against E339 and E356

`E339` (SPEC audited) and `E356` (designed) edit `sys.chiral`, the manifest,
the table and `sock.port`. No def, row or comment is edited by two of them;
they share three closing runs and the line numbers. Order is free, on E338's
rules (`docs/elements/specs/E338-socket-server-half-lowers-SPEC.md` §3):
anchors are names (`nb-sock-accept-t`, `(cons nb-sys-accept4-t`, the
`nb-sys-accept4` row, the `"sock-accept"` row, `SendFdR`, `sock-close`), and
whichever lands second re-reads them at step 0; each closing run gains this
element's own count over HEAD's; builds are serial, one lib-touching build in
flight across the tree, a fixpoint on an older base re-run on HEAD before it
lands; the gate reads no other unit's crossing.

### Step 0: re-measure (writes nothing)
- **Phase number:** grep `tools/test/run-tests.sh`, `docs/`, `records/`,
  `.planning/`, `prog/` and `tools/test/*.sh` for `run_phase 175` and
  `Phase 175`. A claim moves the gate to the next free number, and §4 follows.
- **Anchors:** no `sock-peer-cred`, `PeerCredR`, `nb-sock-peer-cred`,
  `nb-pcr-`, `nb-sys-getsockname` or `nb-sys-getsockopt` in `lib/` or `prog/`;
  the manifest holds no row for 51, 54 or 55. Record whether `E339`, `E356`
  or `E379` has landed; for each that has, re-read every anchor by name.
- **Base reading:** the seven fixtures of step 1 compiled with today's
  `bin/chirality-bin` each refuse; record the text (an unknown extern). This
  is M1's red set on the shipped binary.
- **Tools:** `setpriv`, `mkfifo`, `awk`, `sleep`, `od` and `env --default-signal=CHLD`
  resolve under `PATH=/usr/bin:/bin`; `/proc/sys/net/ipv4/ip_local_port_range` reads;
  no step names `python3`; one fixture build's wall time, so the front end's cost
  (ten builds of seven fixtures) is known before step 3.
- **Size:** S.

### Step 1: the seven fixtures
- **Target:** `tools/test/samples/e386/`, each root
  `(import "prelude/prelude") (import "ports/ports")` (the tether adds
  `(import "protocol/inet")`) and a `(def compile-main (=> I64 I64) …)`
  returning 0, every arm discharging every live handle. Each prints, per
  crossing read, `<row> got <arm> <fields…>` with the arm's name and its
  integer fields in declaration order, and per row `<row> ok` or
  `<row> red <n>`, `n` naming what failed. Truth, where a row needs it, is
  read from `/proc/self/status` through `open-ro` and `read` (§2): `Pid:`
  field 1, `Uid:` and `Gid:` field 2. Each header states its rows, codes and
  why each discriminates, as `tools/test/samples/e338/listen-ok.prog:1-27` does.
  - `pair.prog`, rows P1, S1, I1, D1: truth first; P1 is ok when uid and gid
    differ. `socketpair` gives `a`, `b`. The lowest free descriptor `k0` by
    `(fcntl 1 0 0)`, closed through `adopt-fd` and `fd-close`; `sock-peer-cred
    a`, printed as `S1 got …`; `k1`; `sock-peer-cred b`, printed as `I1 got
    …`; `k2`. S1: `a`'s arm is `pcr-r` with pid, uid and gid equal to the
    truth. I1: both arms `pcr-r`, the two inodes equal and above 0. D1:
    `k0 = k1 = k2`. Both `Sock`s closed.
  - `emfile.prog`, rows P0, F1, run under `ulimit -n 5`: `socketpair` takes 3
    and 4; P0: `(fcntl 1 0 0)` is -24, so no descriptor is free. F1:
    `sock-peer-cred a` is `pcr-err 24` with `a'`; one byte sent on `a'` is
    read on `b`, so the returned `Sock` is live. Closes.
  - `tether.prog`, row R1: reads the decimal port `P` from `./port`, packs
    `127.0.0.1:P` once with `parse-quad` and `pack-sa-in`, and dials it with
    `nb-sock-connect-in` in a tail-recursive loop, a `conn-err` trying again,
    until `conn-r` or 1,000,000 tries; it prints `R1 tries <n>`. R1:
    `sock-peer-cred s` is `pcr-not-unix 2`. The bound spent prints `R1 red`
    with its own code. The `Sock` is connected to itself, so no peer process
    exists and none is read.
  - `s2-server.prog`, row S2a: its own pid and inode from a `socketpair` read
    (I1 shows that read names its creator, and the design audit measured it
    equal to `pidfd_open`'s inode on the same process, §7); `sock-listen
    "s2.skt"`; `sock-accept`; `sock-peer-cred` on the accepted `Sock`; one
    `sock-recv` of up to 64 bytes, the client's report `"<pid> <ino>\n"`;
    S2a: the arm is `pcr-r` and its pid and inode equal the report. Then it
    sends its own report and closes.
  - Every path a fixture opens, `./port` and the FIFO `go` included, goes to
    `open-ro` NUL-terminated, which returns an `I64` (`lib/ports/file.port:16`),
    as `tools/test/samples/e241/common.chiral:49` builds one.
  - `s2-client.prog`, row S2b: its own pid and inode the same way;
    `sock-connect "s2.skt"`; `sock-peer-cred` (it names the listener, as of
    `listen`, LXAFUNIXC:812, `:1694`); sends its report; receives the
    server's; S2b: `pcr-r` with that pid and inode.
  - `late.prog`, rows G1 and Z1: truth; `sock-listen "p.skt"`; `open-ro
    "go"` (a FIFO: the open blocks until a writer opens it), `read` up to 32
    bytes, the dial's pid in decimal; `sock-accept`; `sock-peer-cred`. G1 is
    ok on `pcr-gone` with uid and gid equal to the truth; Z1 on `pcr-r` with
    pid equal to the FIFO's, the inode above 0, uid and gid equal to the
    truth. It prints both verdicts; the judge reads G1 in the reaped run and
    Z1 in the unreaped run.
  - `dial.prog`: `sock-connect "p.skt"`, `sock-close`, exit 0. No row.
- **Size:** M, about 420 lines (the design's 240 for three samples, plus the
  unreaped row and the S2 pair).

### Step 2: the sum, the floor, the rows (compiler source)
- **Target:** `lib/ports/sock.port`, `lib/lowering/tal/sys.chiral`,
  `lib/lowering/tal/target-linux.manifest`,
  `lib/lowering/tal/crossing-wraps.chiral`, one commit; with them
  `tools/syscall-map/syscall-map.py` and `docs/definitions/syscall-map.md`.
- **Change, `sock.port`:** after `:61`, the design's sum with its comment:
  each arm's meaning as design `:221-230` gives it (the connect-time value; a
  passed or inherited socket keeps the connector's; a client's names who
  called `listen`; a socketpair's names its creator; effective ids in the
  reader's user namespace, an unmapped id reading as the overflow id and
  indistinguishable from a real one; the pid in the reader's pid namespace, 0
  when the peer has none there, a report; the inode the name for the boot;
  `pcr-gone` carries no pid; no peer named below Linux 6.9; nothing returned
  grants authority over the peer), the `Sock` on every arm, tags in
  declaration order `pcr-r`=0 … `pcr-err`=5.

  ```
  (data PeerCredR ()
    (pcr-r        (pid I64) (ino I64) (uid I64) (gid I64) (1 s Sock))
    (pcr-gone     (uid I64) (gid I64) (1 s Sock))
    (pcr-no-peer  (1 s Sock))
    (pcr-not-unix (family I64) (1 s Sock))
    (pcr-len      (len I64) (1 s Sock))
    (pcr-err      (errno I64) (1 s Sock)))
  ```

  After `:79`: `(extern sock-peer-cred (=> (1 s Sock) PeerCredR))`.
- **Change, `sys.chiral`:** after `nb-sock-accept-t` (ending `:1402`), a
  header comment (E386; the two helpers each own an E76 row; the four
  composites issue no `ti-sys`, the `:1115-1122` reason; every kernel-written
  cell the body's own and written before its address is taken; the pidfd
  closed on every path) and six defs. The shapes, registers and constants are
  the contract; the implementer checks every closing run against the reader.
  Each constant a mutant edits sits on its own line.

  ```
  (def nb-sys-getsockname-t TIFn              ; getsockname(fd, addr, lenp), nr 51
    (ti-fn "nb-sys-getsockname" 3 4
      (t-seq (ti-sys 3 51 (cons 0 (cons 1 (cons 2 nil))))
        (ti-ret 3))))

  (def nb-sys-getsockopt-t TIFn               ; getsockopt(fd, level, name, val, lenp), nr 55
    (ti-fn "nb-sys-getsockopt" 5 6
      (t-seq (ti-sys 5 55 (cons 0 (cons 1 (cons 2 (cons 3 (cons 4 nil))))))
        (ti-ret 5))))

  ; nb-pcr-ino(pidfd) -> st_ino, or -errno, or -95 off pidfs. Closes the
  ; pidfd on every path.
  (def nb-pcr-ino-t TIFn
    (ti-fn "nb-pcr-ino" 1 8
      (t-seq (ti-call 1 "nb-sys-fstatfs-type" (cons 0 nil))
      (t-seq (ti-const 2 0)
      (t-seq (ti-prim 3 (op-lti) 1 2)                 ; f_type < 0 ?  (true=tag0)
        (ti-tcase 3 false
          (cons (pair (pair 0 nil)
            (t-seq (ti-call 4 "nb-sys-close" (cons 0 nil))
              (ti-ret 1)))
          (cons (pair (pair 1 nil)
            (t-seq (ti-const 4 1346978886)             ; PID_FS_MAGIC 0x50494446
            (t-seq (ti-prim 5 (op-eqi) 1 4)            ; on pidfs ?  (true=tag0)
              (ti-tcase 5 false
                (cons (pair (pair 0 nil)
                  (t-seq (ti-call 6 "nb-sys-fstat-ino" (cons 0 nil))
                  (t-seq (ti-call 7 "nb-sys-close" (cons 0 nil))
                    (ti-ret 6))))
                (cons (pair (pair 1 nil)
                  (t-seq (ti-call 6 "nb-sys-close" (cons 0 nil))
                  (t-seq (ti-const 7 -95)
                    (ti-ret 7))))
                nil))
                none))))
          nil))
          none)))))

  ; nb-pcr-ucred(fd, ino, live) -> PeerCredR: step 4. live 1 after a pidfd,
  ; 0 after EINVAL.
  (def nb-pcr-ucred-t TIFn
    (ti-fn "nb-pcr-ucred" 3 32
      (t-seq (ti-const 3 12)                         ; the request (E1 edits it)
      (t-seq (ti-const 4 0)
      (t-seq (ti-const 5 4)
      (t-seq (ti-const 6 8)
      (t-seq (ti-const 7 12)                         ; the cell's size
      (t-seq (ti-bnew 8 7)
      (t-seq (ti-call 9 "nb-put-u32" (cons 8 (cons 4 (cons 4 nil))))
      (t-seq (ti-call 10 "nb-put-u32" (cons 9 (cons 5 (cons 4 nil))))
      (t-seq (ti-call 11 "nb-put-u32" (cons 10 (cons 6 (cons 4 nil))))
      (t-seq (ti-bnew 12 5)                          ; the length cell
      (t-seq (ti-call 13 "nb-put-u32" (cons 12 (cons 4 (cons 3 nil))))
      (t-seq (ti-const 14 1)                         ; SOL_SOCKET
      (t-seq (ti-const 15 17)                        ; SO_PEERCRED
      (t-seq (ti-bptr 16 11)
      (t-seq (ti-bptr 17 13)
      (t-seq (ti-call 18 "nb-sys-getsockopt" (cons 0 (cons 14 (cons 15 (cons 16 (cons 17 nil))))))
      (t-seq (ti-prim 19 (op-lti) 18 4)              ; r < 0 ?
        (ti-tcase 19 false
          (cons (pair (pair 0 nil)
            (t-seq (ti-prim 20 (op-sub) 4 18)
            (t-seq (ti-cona 21 5 (cons 20 (cons 0 nil)))           ; (pcr-err errno s)
              (ti-ret 21))))
          (cons (pair (pair 1 nil)
            (t-seq (ti-call 20 "nb-unpack32" (cons 13 (cons 4 nil)))   ; the returned length
            (t-seq (ti-const 21 12)                    ; the length the check wants
            (t-seq (ti-prim 22 (op-eqi) 20 21)         ; MR2c edits this line
              (ti-tcase 22 false
                (cons (pair (pair 0 nil)
                  (t-seq (ti-call 23 "nb-unpack32" (cons 11 (cons 4 nil)))   ; pid
                  (t-seq (ti-call 24 "nb-unpack32" (cons 11 (cons 5 nil)))   ; uid
                  (t-seq (ti-call 25 "nb-unpack32" (cons 11 (cons 6 nil)))   ; gid
                  (t-seq (ti-const 26 4294967295)       ; no cred stored
                  (t-seq (ti-prim 27 (op-eqi) 24 26)
                    (ti-tcase 27 false
                      (cons (pair (pair 0 nil)
                        (t-seq (ti-cona 28 2 (cons 0 nil))   ; (pcr-no-peer s)
                          (ti-ret 28)))
                      (cons (pair (pair 1 nil)
                        (t-seq (ti-prim 28 (op-eqi) 25 26)
                          (ti-tcase 28 false
                            (cons (pair (pair 0 nil)
                              (t-seq (ti-cona 29 2 (cons 0 nil))
                                (ti-ret 29)))
                            (cons (pair (pair 1 nil)
                              (t-seq (ti-const 29 1)
                              (t-seq (ti-prim 30 (op-eqi) 2 29)   ; live ?
                                (ti-tcase 30 false
                                  (cons (pair (pair 0 nil)
                                    (t-seq (ti-cona 31 0 (cons 23 (cons 1 (cons 24 (cons 25 (cons 0 nil))))))  ; (pcr-r pid ino uid gid s)
                                      (ti-ret 31)))
                                  (cons (pair (pair 1 nil)
                                    (t-seq (ti-cona 31 1 (cons 24 (cons 25 (cons 0 nil))))   ; (pcr-gone uid gid s)
                                      (ti-ret 31)))
                                  nil))
                                  none))))
                            nil))
                            none)))
                      nil))
                      none)))))))
                (cons (pair (pair 1 nil)
                  (t-seq (ti-cona 23 4 (cons 20 (cons 0 nil)))   ; (pcr-len len s)
                    (ti-ret 23)))
                nil))
                none)))))
          nil))
          none))))))))))))))))))

  ; nb-pcr-pidfd(fd) -> PeerCredR: steps 2 and 3, then step 4.
  (def nb-pcr-pidfd-t TIFn
    (ti-fn "nb-pcr-pidfd" 1 22
      (t-seq (ti-const 1 0)
      (t-seq (ti-const 2 4)
      (t-seq (ti-bnew 3 2)                           ; the pidfd cell
      (t-seq (ti-call 4 "nb-put-u32" (cons 3 (cons 1 (cons 1 nil))))
      (t-seq (ti-bnew 5 2)                           ; the length cell
      (t-seq (ti-const 6 4)                          ; the request (E2 edits it)
      (t-seq (ti-call 7 "nb-put-u32" (cons 5 (cons 1 (cons 6 nil))))
      (t-seq (ti-const 8 1)                          ; SOL_SOCKET
      (t-seq (ti-const 9 77)                         ; SO_PEERPIDFD
      (t-seq (ti-bptr 10 4)
      (t-seq (ti-bptr 11 7)
      (t-seq (ti-call 12 "nb-sys-getsockopt" (cons 0 (cons 8 (cons 9 (cons 10 (cons 11 nil))))))
      (t-seq (ti-prim 13 (op-lti) 12 1)              ; r < 0 ?
        (ti-tcase 13 false
          (cons (pair (pair 0 nil)                    ; refused, nothing installed
            (t-seq (ti-prim 14 (op-sub) 1 12)
            (t-seq (ti-const 15 61)                   ; ENODATA
            (t-seq (ti-prim 16 (op-eqi) 14 15)
              (ti-tcase 16 false
                (cons (pair (pair 0 nil)
                  (t-seq (ti-cona 17 2 (cons 0 nil))  ; (pcr-no-peer s)
                    (ti-ret 17)))
                (cons (pair (pair 1 nil)
                  (t-seq (ti-const 17 22)             ; EINVAL: no task left (MG edits it)
                  (t-seq (ti-prim 18 (op-eqi) 14 17)
                    (ti-tcase 18 false
                      (cons (pair (pair 0 nil)
                        (t-seq (ti-const 19 0)
                        (t-seq (ti-call 20 "nb-pcr-ucred" (cons 0 (cons 19 (cons 19 nil))))
                          (ti-ret 20))))
                      (cons (pair (pair 1 nil)
                        (t-seq (ti-cona 19 5 (cons 14 (cons 0 nil)))   ; (pcr-err errno s)
                          (ti-ret 19)))
                      nil))
                      none))))
                nil))
                none)))))
          (cons (pair (pair 1 nil)                    ; a pidfd is installed
            (t-seq (ti-call 14 "nb-unpack32" (cons 4 (cons 1 nil)))    ; the pidfd
            (t-seq (ti-call 15 "nb-unpack32" (cons 7 (cons 1 nil)))    ; the returned length
            (t-seq (ti-const 16 4)
            (t-seq (ti-prim 17 (op-eqi) 15 16)
              (ti-tcase 17 false
                (cons (pair (pair 0 nil)
                  (t-seq (ti-call 18 "nb-pcr-ino" (cons 14 nil))       ; inode, pidfd closed
                  (t-seq (ti-prim 19 (op-lti) 18 1)
                    (ti-tcase 19 false
                      (cons (pair (pair 0 nil)
                        (t-seq (ti-prim 20 (op-sub) 1 18)
                        (t-seq (ti-cona 21 5 (cons 20 (cons 0 nil)))   ; (pcr-err errno s)
                          (ti-ret 21))))
                      (cons (pair (pair 1 nil)
                        (t-seq (ti-const 20 1)
                        (t-seq (ti-call 21 "nb-pcr-ucred" (cons 0 (cons 18 (cons 20 nil))))
                          (ti-ret 21))))
                      nil))
                      none))))
                (cons (pair (pair 1 nil)
                  (t-seq (ti-call 18 "nb-sys-close" (cons 14 nil))     ; close, then pcr-len
                  (t-seq (ti-cona 19 4 (cons 15 (cons 0 nil)))         ; (pcr-len len s)
                    (ti-ret 19))))
                nil))
                none))))))
          nil))
          none))))))))))))))

  ; nb-sock-peer-cred(sock) -> PeerCredR: step 1, the family; then
  ; nb-pcr-pidfd. Tags pcr-r=0 pcr-gone=1 pcr-no-peer=2 pcr-not-unix=3
  ; pcr-len=4 pcr-err=5; the Sock on every arm.
  (def nb-sock-peer-cred-t TIFn
    (ti-fn "nb-sock-peer-cred" 1 16
      (t-seq (ti-const 1 0)
      (t-seq (ti-const 2 4)
      (t-seq (ti-bnew 3 2)                           ; the family cell
      (t-seq (ti-call 4 "nb-put-u32" (cons 3 (cons 1 (cons 1 nil))))
      (t-seq (ti-bnew 5 2)                           ; the length cell
      (t-seq (ti-const 6 2)                          ; sizeof(sa_family_t)
      (t-seq (ti-call 7 "nb-put-u32" (cons 5 (cons 1 (cons 6 nil))))
      (t-seq (ti-bptr 8 4)
      (t-seq (ti-bptr 9 7)
      (t-seq (ti-call 10 "nb-sys-getsockname" (cons 0 (cons 8 (cons 9 nil))))
      (t-seq (ti-prim 11 (op-lti) 10 1)
        (ti-tcase 11 false
          (cons (pair (pair 0 nil)
            (t-seq (ti-prim 12 (op-sub) 1 10)
            (t-seq (ti-cona 13 5 (cons 12 (cons 0 nil)))   ; (pcr-err errno s)
              (ti-ret 13))))
          (cons (pair (pair 1 nil)
            (t-seq (ti-call 12 "nb-unpack32" (cons 4 (cons 1 nil)))   ; the family (MF edits it)
            (t-seq (ti-const 13 1)                     ; AF_UNIX
            (t-seq (ti-prim 14 (op-eqi) 12 13)
              (ti-tcase 14 false
                (cons (pair (pair 0 nil)
                  (t-seq (ti-call 15 "nb-pcr-pidfd" (cons 0 nil))
                    (ti-ret 15)))
                (cons (pair (pair 1 nil)
                  (t-seq (ti-cona 15 3 (cons 12 (cons 0 nil)))   ; (pcr-not-unix family s)
                    (ti-ret 15)))
                nil))
                none)))))
          nil))
          none))))))))))))
  ```

  No comment in the six defs spells the other socket-option syscall, so K2's
  census reads only the manifest.
- **Change, `sys-lib`:** after `(cons nb-sys-accept4-t` at `:3182`, six lines
  `(cons nb-sock-peer-cred-t`, `(cons nb-pcr-pidfd-t`, `(cons nb-pcr-ucred-t`,
  `(cons nb-pcr-ino-t`, `(cons nb-sys-getsockname-t`,
  `(cons nb-sys-getsockopt-t`; the closing run gains six `)`.
- **Change, the manifest:** after `:55`,
  `(cons (sys-row "nb-sys-getsockname"   51)   ; E386: getsockname(fd, cell, lenp), the family (LXSYSTBL64:63)`,
  `(cons (sys-row "nb-sys-getsockopt"    55)   ; E386: getsockopt(fd, SOL_SOCKET, SO_PEERPIDFD | SO_PEERCRED) (LXSYSTBL64:67)`;
  `:76` gains two `)`.
- **Change, the table:** after `:52`,
  `(cons (pair "sock-peer-cred" "nb-sock-peer-cred")  ; E386  family, pidfd inode, ucred; the Sock on every arm`;
  `:70` gains one `)`.
- **Change, the protocol columns, only if `E379` has landed (step 0):**
  `sock-peer-cred` added to the `(ports …)` clauses of `stream-protocol`,
  `pool-bus-protocol` and `connection-protocol`, never `tether-protocol`
  (design Q12: `docs/arcs/parts/shrednet-SN13.md:376` names stream and pool
  bus, `docs/arcs/parts/shrednet-SN14.md:305` adds connection).
- **Change, the syscall map:** `tools/syscall-map/syscall-map.py`'s
  `FACE_TO_SYSCALL` gains `"sock-peer-cred": ["getsockname", "getsockopt",
  "fstatfs", "fstat", "close"]`; `docs/definitions/syscall-map.md:81` and
  `:85` read `FACED` with `sock-peer-cred`, and `:45`'s face column gains it,
  by hand, as E199 left its row. No regeneration while PRB-232 is open.
- **Build rule:** `sys.chiral`, the manifest, the table and `sock.port` are in
  `prog/compiler.prog`'s closure, so `build-new → test → promote` per
  `docs/definitions/working-discipline.md`: generations from one blob until two
  consecutive are byte-identical, each under `ulimit -s unlimited` and through
  `tools/contain/contain.sh` at its 3072 MB default, a non-empty check before
  each `cmp`, stop at `C4`. The edit adds library functions the emitter links
  and a row erase reads, so the first agreement may land at `C2 == C3`. One
  lib-touching build in flight across the tree; a build on an older base is
  re-run on HEAD before it lands.
- **Land checks, same commit:** the seven fixtures built by `C(n)` and run by
  hand through the step 3 scripts: every row `ok`. Phase 5
  (`syscall-manifest.sh`) and Phase 37 (`extern-honesty.sh`) green. The
  re-pins `c0cdbb64` needed: `prog/gate-region-buffer.chiral`'s `@Q@` with a
  dated comment, and `tools/test/samples/e39/corpus.tsv`, names and
  observations unchanged; any other moved pin is reported, never re-pinned
  silently.
- **Size:** M, about 200 lines of `lib/`, 3 of the tool and the map, and the
  fixpoint.

### Step 3: the gate, Phase 175 (a later commit)
- **Target:** `prog/gate-peer-cred.chiral` (the judge, entry
  `gate-peer-cred-main`), `tools/test/peer-cred.sh` (the front end), one
  `run_phase 175 "the peer-credential crossing lowers and runs (E386)" peer-cred.sh`
  line in `tools/test/run-tests.sh`.
- **The front end** copies `tools/test/sock-listen.sh`'s shape: resolve each
  fixture under `lib:prog`, build it with `$CC`; for each build below, a
  compiler over a scratch `lib/` holding its edits (this file's `mutant` takes
  a list, each `edit_def` refused unless it changes one line, applied in
  order, as `tools/test/arity.sh:152-166` applies a list; a refused edit hands
  in the base, which the judge reads red, as `sock-listen.sh:27-28` does) with
  the seven fixtures rebuilt by it; one fresh directory per run; for the two
  census mutants, a scratch copy of the one file with one edit, handed to the
  judge as a path and built by no one; the base `uid`, and the `pair` prefix
  (`/usr/bin/setpriv --regid 1 --clear-groups` when `id -u` is 0 and `id -g`
  is 0, empty otherwise); the judge last, its inputs on stdin as lines.
- **The judge** runs each script through `gj-run-argv` under its deadline,
  each beginning `PATH=/usr/bin:/bin;` and `cd` into the run's directory:
  - pair: `exec <prefix> "$0"`.
  - emfile: `ulimit -n 5 && exec "$0"`.
  - tether: `read lo hi </proc/sys/net/ipv4/ip_local_port_range;
    r=$(od -An -N2 -tu2 /dev/urandom); p=$(( lo + ((r % (hi - lo)) & ~1) ));
    echo $p >port; exec "$0"`. The port has `lo`'s parity and lies in `lo` to
    `hi - 1`, since `connect` tries the low end's parity first (FD-239;
    measured under both, §6), and is new each run (`/dev/urandom`: dash has no
    `RANDOM`), so no run meets an earlier run's connection on the same port.
    The judge's deadline for this run is 60 s:
    the bound of 1,000,000 tries is about 11 s at the measured rate, and the
    most a measured run took was 40,557.
  - S2: `"$0" &` (server), the bounded wait until `s2.skt` is a socket,
    `"$1"` (client), `wait`.
  - G1: `mkfifo go`, `"$0" &` (late), the bounded wait for `p.skt`, `"$1" &`
    (dial), `d=$!; wait $d; echo $d > go; wait`. The dial is reaped before
    the FIFO opens.
  - Z1: `mkfifo go`; `( <bounded wait for p.skt>; exec "$1" ) & d=$!`;
    `( <until awk reads State: Z in /proc/$d/status, bounded>; echo $d > go ) &`;
    `exec env --default-signal=CHLD "$0"`. The dial's parent is the late
    fixture, which never waits, its `SIGCHLD` at the default (§4's bound).

  Each row is `ex-has "<row> ok"` over the run's `ob-stdout`
  (`lib/evidence/expect.chiral`); R2 and R3 read `got` lines. A signaled
  or timed-out run is red for its rows and names the cause. P0 red stops F1
  counting either way; P1 red stops MS and MR2c counting. The census rows read
  sources through `gj-read-path`. The header lists rows and builds as
  `prog/gate-sock-listen.chiral`'s does. No `extern`, no `porttype`.
- `tools/test/run-tests.sh` may carry another lane's hunks at land; the
  `run_phase` line lands on HEAD's copy, never by sweeping theirs.
- **Size:** L, about 330 lines of judge, 200 of front end, 1 suite line.

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]]: build-new, test, promote, generations from the same
> blob until two consecutive agree, a non-empty check before every `cmp`, a stop
> at `C4`. A comment-only edit counts. Step 1's fixtures and step 3's judge are
> outside `prog/compiler.prog`'s closure and move no promoted binary.

## 4. Conformance gate

- **Baseline:** no root calls `sock-peer-cred`; the shipped compiler refuses
  any that does (step 0 records the text); the manifest has no row for 51 or
  55; no phase reads a peer credential.
- **Expected:** every row holds on the base build.

| row | run | observes | expected |
|---|---|---|---|
| P1 | pair | the truth's uid and gid | they differ (precondition for MS) |
| S1 | pair | `sock-peer-cred` on one socketpair end | `pcr-r`, pid, uid, gid equal to `/proc/self/status` |
| I1 | pair | both ends | `pcr-r` both, inodes equal and above 0 |
| D1 | pair | the lowest free descriptor before, between and after the reads | unchanged |
| P0 | emfile | `F_DUPFD` with 3 and 4 taken under `ulimit -n 5` | -24 |
| F1 | emfile | `sock-peer-cred` at the limit, then one byte through the returned `Sock` | `pcr-err 24`; the byte arrives |
| R1 | tether | `sock-peer-cred` on a loopback TCP `Sock` connected to its own port, of the range's low end's parity | `pcr-not-unix 2` |
| S2a | S2 | the accepting side's read of the connector | `pcr-r` with the client's own pid and inode |
| S2b | S2 | the connecting side's read of the listener | `pcr-r` with the server's own pid and inode |
| G1 | G1 | a peer connected, closed, exited and reaped before the read | `pcr-gone`, uid and gid equal to the truth |
| Z1 | Z1 | a peer exited and unreaped at the read, the reader's `SIGCHLD` at its default | `pcr-r`, pid the dial's, inode above 0, ids the truth |
| R2 | pair under E1 | step 4 requesting 8 | `S1 got pcr-len 8` |
| R3 | pair under E2 | step 2 requesting 2 | `S1 got pcr-len 2` and `D1 ok` |
| K1 | census | every `ti-call` to `"nb-sys-getsockopt"` in `lib/lowering/tal/*.chiral`, and every row naming `nb-sock-peer-cred` in the table | the sites are `nb-pcr-pidfd-t` and `nb-pcr-ucred-t`, and the one `"sock-peer-cred"` row |
| K2 | census | the manifest | no row numbered 54 |
| M0 | | each build and census mutant below handed in once | eleven `mut` lines |

- **Builds, each run** (each a compiler, `records/author-calls.md:549`). E1 and
  E2 are environments whose rows must be green; the rest are mutants. Red sets
  are against the base expectations.

| build | edits, in a scratch `lib/` | pinned red set |
|---|---|---|
| M1 | the table's `(pair "sock-peer-cred" "nb-sock-peer-cred")` key renamed `"sock-peer-cred-M1"` | every behavioral row: no fixture builds; K1, K2 green (they read the repo's sources) |
| MF | in `nb-sock-peer-cred-t`, `(ti-call 12 "nb-unpack32" (cons 4 (cons 1 nil)))` made `(ti-const 12 1)`, the family read removed | [R1]: `R1 got pcr-no-peer` (measured `ENODATA`, §2) |
| MG | in `nb-pcr-pidfd-t`, `(ti-const 17 22)` made `(ti-const 17 -1)`, the EINVAL decode removed | [G1]: `pcr-err 22` |
| MC | in `nb-pcr-ino-t`, `(ti-call 7 "nb-sys-close" (cons 0 nil))` made `(ti-const 7 0)`, the pidfd close removed | [D1] |
| MS | in `nb-pcr-ucred-t`, `(ti-call 24 "nb-unpack32" (cons 11 (cons 5 nil)))` made `(ti-call 24 "nb-unpack32" (cons 11 (cons 6 nil)))`, then `(ti-call 25 "nb-unpack32" (cons 11 (cons 6 nil)))` made `(ti-call 25 "nb-unpack32" (cons 11 (cons 5 nil)))`, two edits (a bare `(cons 11 (cons 6 nil))` second needle would match twice after the first edit) | [S1], under P1 |
| E1 | in `nb-pcr-ucred-t`, `(ti-const 3 12)` made `(ti-const 3 8)` | [S1 I1 S2a S2b G1 Z1]; R2 green |
| MR2c | E1's edit, then `(ti-prim 22 (op-eqi) 20 21)` made `(ti-prim 22 (op-eqi) 21 21)`, the length check removed | [S1 R2], under P1: `pcr-r` with gid 0, which S1 tells from the truth's gid 1 |
| E2 | in `nb-pcr-pidfd-t`, `(ti-const 6 4)` made `(ti-const 6 2)` | [S1 I1 S2a S2b Z1]; R3 green; G1 green (`EINVAL` comes first) |
| MR3c | E2's edit, then `(ti-call 18 "nb-sys-close" (cons 14 nil))` made `(ti-const 18 0)`, the close before `pcr-len` removed | [S1 I1 D1 S2a S2b Z1 R3] |
| MK1 | a copy of `sys.chiral` with `nb-sys-getsockname-t`'s `(ti-sys 3 51` line made a `ti-call` to `"nb-sys-getsockopt"`; no build | [K1], naming the unlisted site |
| MK2 | a copy of the manifest with the `nb-sys-getsockopt` row's 55 made 54; no build | [K2] |

- **No mutant, by impossibility** (`:549` admits impossibility alone): the
  95 arm off pidfs (every 6.9+ kernel with pidfs has `PID_FS_MAGIC`, and the
  gate's kernel is 6.12.115); `pcr-no-peer` from the uid or gid sentinel (a
  stored peer always has its `cred`, LXAFUNIXC:762-763, and a `Sock` is minted
  connected, design Q14); `pcr-err` from `getsockname` and from the two
  `fstat` calls (the body's own valid descriptors and cells). Each is a
  reading with no unprivileged fixture to reach it, as E338's failed-listen
  close was.
- **Census rule** (`docs/decisions/decision-census-gates.md`): K1 accounts
  for every site. The listed sites are the element's own; an unlisted site
  blocks and the judge prints its `file:line`, its def, and the fix (route the
  call through `sock-peer-cred`, or open a row that owns a second reader); a
  listed site gone is stale and blocks too. No residue file: no site stands as
  an exception.
- **Named phase:** Phase 175, `peer-cred.sh`. Run standalone through
  `tools/contain/contain.sh -- bash tools/test/peer-cred.sh`.
- **Stated bound:** the inode has no source in chirality independent of the
  crossing (no `pidfd_open` extern), so I1, S2a and S2b check it by agreement
  across a socketpair and across two processes' connect-time reads; its
  equality with `pidfd_open`'s is the design audit's measurement (§7). R1's
  `Sock` is a TCP self-connect: the tries are random in count (444 to 40,557
  measured), bounded at 1,000,000, and a spent bound is a named red with the
  count, never a pass. It rests on `connect` trying source ports of the
  range's low end's parity first (FD-239), so the script picks that parity
  (measured under both, §6). It needs no listener, so R1 does not wait on
  `native-protocol/N3`. P1 needs `setpriv` with `CAP_SETGID`, or a front end
  whose uid and gid already differ; otherwise P1 is red and MS and MR2c do
  not count. The S2 reports cross in one `sock-recv` each, which holds for a
  message under a page on a unix stream. Z1 relies on the late fixture never
  waiting on a child, which holds for a root with no `wait` extern, and on its
  `SIGCHLD` at the default: an ignored disposition survives `exec` (FD-223 §4,
  `records/findings.md:6483`) and the parent's ignore autoreaps the dial at
  exit (FD-239), so Z1 would read `pcr-gone`. dash resets `SIGCHLD` at start
  and bash keeps an inherited ignore (§6), so the script sets it with `env`.
- **Done when:** step 2 lands at a named fixpoint with its land checks green,
  and step 3 lands Phase 175 with every row green on the base, E1 and E2
  green on R2 and R3, and every build and census mutant on its pinned red set.

## 5. Residue and links

- **Deliberately unbuilt:**
  - the credential carried into a connection beside the party's mark:
    `shrednet/SN40` (design Q11).
  - `sock-peer-cred` in the three protocol columns, if `E379` lands after
    this element: `E379`'s build, whose SPEC reads the crossing as `SN43`'s
    and unbuilt (`docs/elements/specs/E379-shrednet-protocols-four-profile-forms-SPEC.md:49`, `:361`).
  - the extern's row in the compiler-known extern table: `enforcement/N70`,
    unbuilt.
  - tags written as literals in the six `ti-cona`s: `E300`
    (`lowering-and-emit/LE41`), PRB-190; the rows reach every arm but the
    three named impossible.
  - the syscall map's regeneration: PRB-232, owner `sys-face/SF1`; rows 51
    and 55 are hand-edited until then.
- **Owed research:** R3 and R4 (design §7). R5's `kernel/exit.c` reading, the
  request-2 behavior of `SO_PEERPIDFD` measured in §2, and the source-port
  parity R1's self-connect rests on are FD-239 (`records/findings.md:6783`).
  dash's reset of `SIGCHLD` at start (§6) is measured and not read in a
  pinned source.
- **Records the land moves:** E386 to `built` in `docs/elements/catalog.md`
  and `docs/elements/ledger.md`; PRB-136's and GAP-36's unrouted counts,
  re-counted at land. Owed a `doc-audit`: `docs/banks/attack-position.md`'s
  "Shard 7, continued" section for the sentinel-id and installed-descriptor
  classes (design residue 1, `:409-413`), and `docs/arcs/parts/sys-face-SF5.md:164`,
  `:399`, which read the crossing unrostered.
- **Follow-on:** `shrednet/SN40`; `E379` (the columns).
- **Related:** [[arcs/shrednet-arc]] requirement 4, [[goals/own-web]]
  condition 3, [[arcs/parts/shrednet-SN43]],
  `docs/elements/specs/E338-socket-server-half-lowers-SPEC.md` and
  `docs/elements/specs/E199-sock-send-fd-lowers-tal-SPEC.md` (the wrapper
  family and the gate form), `docs/elements/specs/E257-runs-cgroup-removed-on-every-SPEC.md`
  (the pidfd inode), [[banks/port]], [[banks/attack-position]] Shard 7.

## 6. ⚑ Corrected against FD-239, 2026-11-22

- ⚑ **R1's port parity.** The SPEC picked `p` even, `(lo + 1 + RANDOM %
  (hi - lo - 1)) & ~1`, on the reading that an odd port never connects to
  itself. FD-239 (`records/findings.md:6783`) reads `__inet_hash_connect`
  trying ports of `ip_local_port_range`'s low end's parity first, so even is
  right only while `lo` is even. The rule is now `p = lo + ((r % (hi - lo)) &
  ~1)`, `lo`'s parity, inside `lo` to `hi - 1`, with `r` two bytes of
  `/dev/urandom` read by `od`: the judge's `/bin/sh` is dash, where `RANDOM`
  is unset and reads 0, so FD-239's `RANDOM` form, and the SPEC's, gave
  `p = lo` every run. Under dash, 2,000 picks per range gave no wrong parity,
  1,845 and 1,850 distinct, spans 32768 to 60976 and 32771 to 60997
  (contained, peak 6 MB). Measured 2026-11-22 in a
  fresh network namespace under `tools/contain/contain.sh` (256 MB cap, peak
  18 MB), bash's `/dev/tcp` dialing in a loop: under `32768 60999` the rule
  picked 50952 and 55908, self-connected after 3,559 and 8,319 tries, one
  `/proc/net/tcp` line `0100007F:P 0100007F:P 01` each, and odd 33857 spent
  150,000; under `32769 61000` it picked 51327 and 56731, self-connected after
  6,591 and 25,184, and even 59336 spent 150,000.
- ⚑ **Z1's `SIGCHLD`.** The SPEC rested Z1 on the late fixture never waiting.
  A parent that ignores `SIGCHLD` has its child released at exit (FD-239, `do_notify_parent`),
  and an ignored disposition survives `exec` (FD-223 §4), so Z1 also needs the
  late fixture's `SIGCHLD` at its default; the script now ends `exec env
  --default-signal=CHLD "$0"`. Measured 2026-11-22 under `contain.sh`
  (256 MB cap, peak 26 MB), Python stand-ins for `late` and `dial` behind the
  row's script, the stand-in reading `SigIgn:` and `SO_PEERPIDFD`: with the
  spawner's `SIGCHLD` at default, `pidfd` ok and Z1 ok; with the spawner
  ignoring it, `/bin/sh` (dash) reset it and Z1 was ok with or without
  `trap - CHLD` or `env`; `bash -c` kept the ignore, the watcher never saw
  `State: Z`, `SO_PEERPIDFD` was `EINVAL` (22) and Z1 red, and with `env
  --default-signal=CHLD` Z1 ok; `env --ignore-signal=CHLD` under dash gave
  `EINVAL` and Z1 red. `env` is GNU coreutils 9.1 here.
