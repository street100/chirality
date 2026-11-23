---
element: E408
slug: stream-dial-deployments-declared-unix
title: "**The stream dial: a deployment's declared unix dials opened, kept open across drops and relinked, over a nonblocking AF_UNIX connect**"
design: arcs/parts/shrednet-SN50.md
status: audited
updated: 2026-11-22
---

# E408 SPEC: **The stream dial: a deployment's declared unix dials opened, kept open across drops and relinked, over a nonblocking AF_UNIX connect**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/shrednet-SN50.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Written at `HEAD` `3311df06`. No compiler ran. Three probe scripts ran on shredtower
through `tools/contain/remote.sh` (kernel 7.3.5, Python's `socket` module over
raw syscalls), and their readings are the measured block in §2; their sources
and outputs are `records/probes/session-74287982-e408spec.tar.xz`. Every other
row reads SPEC text: `lib/protocol/shrednet/` does not exist, and `E386`'s
crossing is not in `lib/ports/sock.port`.

The design carries the author's ruling at `records/author-calls.md:827`: each
dial row declares the peer's uid, and every connect, the first included, must
match it, a mismatch refused as `df-wrong-uid` (SN-72). Every predecessor SPEC
has been brought to SN50: `E357` (SN-75), `E403` (SN-74), `E381` (SN-77),
`E379` and `E397` (SN-76).

## 1. Deliverable

- **After this runs:** a program declares its unix dials as a
  `(List (StreamDial stream-dial-crypto-form))` of literals, each a path, a
  declared id at or below 0 and distinct across rows, and the uid the peer
  holds at `listen`. `stream-dial-open`, given the node's own `E385` party,
  turns them into a held vector, refusing by index a path the guard refuses,
  a repeated declared id, or a uid above 4294967295. Each `stream-dial-step`
  at `now` dials every due row once with `sock-connect-now`, a nonblocking
  `AF_UNIX` connect that completes inside the call or answers its errno. A
  connected `Sock` goes to `sock-peer-cred`, and only `pcr-r` or `pcr-gone`
  carrying the row's uid passes, the first connect included; another uid is
  `df-wrong-uid` with the uid seen, any other arm `df-no-cred`, each with the
  `Sock` closed. A passing `Sock` goes to `node-link-stream`, at
  `stream-origin-dial` (slot range) for the row's first open and
  `stream-origin-redial` (local range) for every later one, and
  `hop-table-relink (hop-peer prev) id` rewrites the joined routes. A drop
  read through `hop-table-link` paces the next try on `SN29` question 7's rule
  at the local beat. Phase 198 judges it.
- **Chosen shape:** H3, C2, R-local, A2, P3 (design §5,
  `docs/arcs/parts/shrednet-SN50.md:226-232`): a new module in the stream
  column (Fork H, `:137-142`); one nonblocking call (Fork C, `:148-153`);
  the first open in the slot range and every relink in the local range
  (Fork R, `:167-180`); the link's own record that this node dialed it,
  which `E357` and `E381` now carry (Fork A, `:189-196`); a uid declared in
  the row, ruled by the author (Fork P, `:216-222`; §7 `:384-500`). The
  sketch is `:234-271`, the questions `:273-289`.
- **Non-goals:** `E127`'s blocking client, which keeps its callers and whose
  two classes are `sys-face/SF17`'s (question 14, `:288`); a silence bound
  on `nl-stream` (question 11, `E357`); an onward step through a relinked id
  (question 12, decision 11's named limit); a check of the socket directory
  (§7, `sys-face/SF5`); a trust-on-first-use row form (§7, withdrawn); a
  response ladder over `df-wrong-uid` (`docs/arcs/alarm-response-arc.md`);
  an identity finer than a uid (`shrednet/SN33`); a record of failed ways
  that follows a relink (residue 5, `SN18`'s); the stream column's
  `(ports …)` clauses, settled by `E379`'s revisit SN-78 (question 15,
  E379 SPEC §13) and applied here as it states (step 4).

## 2. What the code forces

`E357`, `E381`, `E403`, `E379`, `E386`, `E356`, `E347`, `E385` and `E341`
are SPECs with nothing built. Their rows read the SPEC text at `3311df06`.

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| the sum and extern, `lib/ports/sock.port:39-41` (`ConnR`), `:61-64` (`SendFdR`), `:77-82` (`RecvFdR`), `:84` (`sock-connect`) | `ConnNowR` with `cn-sock` and `cn-err`, the errno positive as `SendFdR`'s; `sock-connect-now (=> Str ConnNowR)` (question 2) | `SendFdR` carries `(errno I64)` (`:63`); the sums end at `:82`, the externs start at `:84` | agrees: `ConnNowR` after `:82`, the extern after `:84`. Two constructors of one field each, so a boxed sum as `ConnR` is, tags in declaration order (`E386` SPEC row on `erase.chiral:93-98`) |
| the client floor, `lib/lowering/tal/sys.chiral:1350-1363` (`nb-sys-socket-t`, `nb-sys-connect-t`), `:1365-1371` (`nb-sa-un-len-t`), `:1377-1388` (`nb-sa-un-pack-t`), `:1398-1442` (`nb-sock-connect-t`) | one fused body over 41 and 42, the guard first, the socket closed on every error | `nb-sock-connect-t` is ti-call only (`:1340-1346` gives the reason), the guard in registers 17 to 21, `socket(1, 1, 0)` at `:1409-1412`, an empty `Str` on every error arm | agrees: `nb-sock-connect-now-t` on its shape, the type word 526337 and the errno on `cn-err`; no `ti-sys`, so no manifest row |
| the type word, design question 2 | `SOCK_STREAM \| SOCK_NONBLOCK \| SOCK_CLOEXEC` = 526337 | measured K0: 1, 2048 and 524288 on shredtower; E403 SPEC `:363` spells the same word | agrees. The pins stay owed (below) |
| the address cell, `nb-sa-un-pack-t` `:1377-1388` | the trailing NUL from a fresh cell | the comment leans on a zero-filled `ti-bnew`; `bytes.chiral:772-775` says `ti-bnew` stores no zeros, and `E255` pins the zero contract for exactly this cell (`docs/elements/catalog.md:686`, phase 56) | agrees |
| the address's ordering, `nb-sock-send-fd-t`'s comment and E386 SPEC `:61` | not in the design | a `ti-bptr` is taken after the body's last allocation | **constrains:** the body calls `nb-sa-un-len` before `nb-sa-un-pack`, then takes the address and connects. `nb-sock-connect-t` takes the address before the length call, which allocates nothing; the new body does not lean on that |
| the guard, `nb-sa-un-ok-t` `:1521-1549` | refused before a socket opens, `cn-err 22` | 1 or 0 by length and NUL; E338's fixture records that a 108-byte path reads `EINVAL` from the kernel without the guard (`tools/test/samples/e338/refuse.prog:15-17`), and that an interior NUL with a listener at the prefix connects there (`:29-31`) | **constrains:** the guard-removed mutant MA is read on F3's interior NUL; the 108-byte row stays green under it |
| the crossing table, `lib/lowering/tal/crossing-wraps.chiral:51`, `:77` | one row | `"sock-connect"` at `:51`, the closing run at `:77` | agrees: the row after `:51`, `:77` one `)` longer |
| the E76 permit, `lib/lowering/tal/target-linux.manifest:52-53` | no row | rows 41 and 42 present | agrees |
| `sys-lib`, `sys.chiral:3657-3707` | not in the design | `(cons nb-sock-connect-t` at `:3672` | agrees: one entry after `:3672`, the closing run one `)` longer |
| the syscall map, `docs/definitions/syscall-map.md:71-72` | not in the design | rows 41 and 42 list their faces by hand; the generator misses every `TIFn` (PRB-232) | **constrains:** `sock-connect-now` added to both rows by hand, as `E386` and `E403` do |
| other units on the same files | not in the design | `E386`, `E403`, `E356` and `E339`'s successors add sums, externs, table rows and `sys-lib` entries to the same four files | **constrains:** builds may run in parallel on shredtower and landing is one at a time, a build on an older base rebuilt and its suite re-run on `HEAD` (`records/author-calls.md:828`); each closing run gains this element's count over `HEAD`'s |
| the land re-pins, E386 SPEC `:75` | not in the design | routines joining `sys-lib` move `prog/gate-region-buffer.chiral`'s `@Q@` pin and `tools/test/samples/e39/corpus.tsv` | **constrains:** both re-pinned at land with a dated comment |
| the credential, E386 SPEC `:249-258` | `sock-peer-cred` on a client names the listener's uid | `PeerCredR`'s six arms, the `Sock` on each; `pcr-r pid ino uid gid` and `pcr-gone uid gid` carry the uid; a pid outside the reader's pid namespace reads 0 and an unmapped uid reads as the overflow id (`:240-244`). Not landed: `sock.port` names no `sock-peer-cred` | **constrains:** step 0 stops unless `E386` landed. The step cases two arms for the uid and four for `df-no-cred`, so the comparison is one def, `stream-dial-uid-pass`, called from both |
| the maker, E357 SPEC `:186`, `:193` | the first open at a dial origin, a relink at a redial origin | `StreamOrigin` has three nullary arms; at `stream-origin-dial` the slot range, refused with the `Sock` outside 1 to 65534; at `stream-origin-redial` the local range; both record `dialed` `true`; `node-link-refused (1 back H) (1 t …)` hands the `Sock` back (`:192`) | agrees: one def, `stream-dial-origin`, chooses the arm from `prev` and the declared id, so the census of §4 pins one def in this file |
| the record's truth, E357 SPEC `:1753-1761` | not in the design | the maker cannot tell a connected `Sock` from an accepted one; a census of the files naming the two dial origins is owed to this SPEC | **constrains:** C2 in §4, pinned per def, as E379 SPEC `:895-903` asks |
| the reader, E357 SPEC `:198` | a drop read as the link's absence | `hop-table-link` answers `hop-table-link-none` for an absent id | agrees |
| the table's boundary, E357 SPEC `:1094-1097` (C3) | the module reads the table through calls | only `hop-table.chiral`, `sock-link.chiral` and `pool-bus.chiral` name the constructor `hop-table` | agrees: `stream-dial.chiral` calls `node-link-stream`, `hop-table-link` and `hop-table-relink` and never cases the table |
| the relink, E403 SPEC `:533-536`, §15 `:1219-1330` | keyed by arm and id (question 5) | `hop-table-relink` takes `(old (Hop r)) (new I64)` and the table and answers the table; a first hop of `old`'s arm and id takes `new` | agrees: `hop-table-relink (hop-peer prev) id`. `E403`'s step 3 lands it, so `E403` builds first |
| the pacing, E403 SPEC `:526` | the helpers in `hop-table.chiral` under link names, the share over `\|declared\|` | `node-link-backoff-cap` 1024, `node-link-wait-after w j`, `node-link-share-of p d` over `(max d (- 0 d))`, `node-link-put-off w share`, each `->` | agrees. E403 §15 leaves two halves to this gate: a `hop-peer` relink leaving a tether route, and a share at a negative declared id against a mutant dropping `\|d\|` (`:1319-1323`). S1 and S2 carry them |
| the routes, E381 SPEC `:165-166`, `:202-206`, `:229-234` | a joined route's first hop `hop-peer` at the declared id, passed by the read (question 4) | `hop-route-check` refuses a held hop, a bus hop not last and a long route, and reads no link id; `hop-table-read` inserts by the party's digest | agrees: a route at `hop-peer 0` reads in; `w-peer` names a party, so no way list is rewritten |
| the hear, E381 SPEC `:239-240` | a party heard on a relinked stream admitted | the dialed test is `hop-table-dialed L` answering `true` (SN-77) | agrees: S5 reads it through a link this module made |
| the beat, E347 SPEC `:154`; the local plan, E357 SPEC `:185` | the local plan's span, 4 ms | `beat-span k` is `shl 1` of `k` clamped to 0 to 10; `node-link-plan-local` is built from `beat-canon-local`, `beat-fixed 2` | **constrains:** `s` is `beat-span` of the local plan's `k`, read through the landed accessor's spelling at step 0 |
| the wake, E357 SPEC `:214` | the program hands the wake the least instant (question 13) | the wake takes one `(Maybe I64)` beside `PollSocks` and `PollLSocks` and closes a link on `rs-closed`, `ss-closed` or an error | agrees: `stream-dial-step` answers its `next`; the gate's subjects call the wake to see a drop |
| the stream column, E379 SPEC `:74` (R1's clause), row C `:88`, status `blocked` | `stream-protocol` and `connection-protocol` gain `sock-connect-now` and `sock-peer-cred`, `stream-dial.chiral` joining their imports (question 15, DEFERRED to `E379`) | E379's SPEC named neither crossing at `3311df06`. ⚑ *Audit 2026-11-22:* its revisit SN-78 (E379 SPEC §13) settles the column at this element's build: both crossings in `stream-protocol` and `connection-protocol`, `stream-dial` in both files' imports, `pool-bus-protocol` gaining neither; and the build edits E379's gate: C3's two import rows and NC3's module list in `prog/gate-shrednet-protocol.chiral`, F3's call `stream-dial-uid-pass 0 0` in `tools/test/samples/e379/spt-connection.chiral`, M16 in `tools/test/shrednet-protocol.sh`; NC1 reads four rows more from the clauses, 60 in all. `port-gate` judges every global a composite loads | **constrains:** step 4 applies E379 SPEC §13 as stated, over the five files |
| the census site in E379, E379 SPEC `:193`, `:895-903` | `stream-link-connect` the one dial site outside this module | one `stream-origin-dial`, no redial, pinned per def so it also reds E379's M9 and M15 | agrees: C2's pin set |
| the module's form, E403 SPEC step 4 | not in the design | a module naming a crossing carries no `(module …)` form | agrees: `stream-dial.chiral` names `sock-connect-now`, `sock-peer-cred` and `sock-close` |
| names, `E342` (E342 SPEC `:18-25`; the reserved lists, `docs/arcs/parts/shrednet-SN41.md:270`) | every new name free | `git grep -lw` over `.chiral`, `.prog`, `.port`, `.sh`, `.manifest`, `.profile` at `3311df06` finds no site for any name in §3, nor a `cn-` or `df-` top-level name; no component is reserved and no whole name is a reserved bare word (`df-link` has the component `link`, reserved only as a whole name). `tools/test/census/name-outside.chiral` does not exist | agrees. The names outside `lib/protocol/shrednet/` (the sum, its arms, the extern, the `nb-` body) join `E342`'s outside file at step 2 if `E342` has landed, else `E342`'s build takes them |
| the phase, `tools/test/run-tests.sh:445` | number unpicked | `run_phase` lines reach 191; claims above it: 192 `E214` (`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:363`), 193 `E398`, 194 `E393`, 195 `E216`, 196 `E399`, 197 `E409`; nothing names 198 (grep of `docs/`, `records/`, `tools/`, `.planning/`, `prog/`, any case) | **constrains:** Phase 198, re-grepped at step 0 |
| the gate's form, `records/author-calls.md:546`; E386 SPEC `:78`; E403 SPEC §2 | a judge and fixtures | a judge is a raw `.chiral` module with no `extern`, built by `tools/test/judge.sh`; the socket precedents are `E338`'s gate and the front ends E386 and E403 specify, each mutant a list of edits, each edit refused unless its needle occurs once in its def | **constrains:** `prog/gate-stream-dial.chiral`, `tools/test/stream-dial.sh`, fixtures in `tools/test/samples/e408/` |
| two programs, E386 SPEC `:81` | the peer restarts | no extern forks a program; E386's rows sequence processes from `/bin/sh -c` scripts and FIFOs | **constrains:** the front end starts and stops each listener, sequenced by FIFOs |
| a second uid, design probe K5 | root in the VM and `setpriv` | the suite runs on shredtower inside `remote.sh`'s user namespace, `unshare -Ur` (`tools/contain/remote.sh:98`), one uid mapped. Measured K5: `setpriv --reuid 1` fails `setresuid` with `EINVAL`; a nested `unshare` with shea's subordinate range fails to write `uid_map` (`EPERM`); the host's `/run/dbus/system_bus_socket` (mode 777) reads `SO_PEERCRED` uid 65534 and pid 0, also through a symlink at a path the run owns, and `SO_PEERPIDFD` succeeds on it, so `E386`'s body answers `pcr-r 0 ino 65534 65534` | **constrains:** S4's foreign listener is chosen in order: a listener under `setpriv --reuid U+1` when that call succeeds (root in the VM, or a run whose namespace maps more than one uid); else the first of `/run/dbus/system_bus_socket` and `/var/run/dbus/system_bus_socket` whose uid, read by K5r, is not `U`, reached through a symlink at the row's path; else K5r, S4 (b) and S4 (c) read red with the reason. Never skipped. ⚑ *Audit 2026-11-22:* the `setpriv` listener binds in a directory the run makes writable to `U+1`. The host socket is only connected, its credential read and the `Sock` closed: a link's making writes nothing, the wake writes frames, `hop-table-close` writes nothing (E357 SPEC `:186`, `:214`, `:216`), so S4's subject calls no `hop-table-wake` after its first dial of a foreign path and a mutant that links the squatter (MU, MP) still sends it no byte. S4 (d) refuses the run's own listener under a declared uid it does not hold, hermetic, so MU and MP read red on a host with no foreign listener. Phase 20's DEFER (`tools/test/run-tests.sh:329-331`, on `prog/samples/e130_http_get.prog:8-9`) covers a confirming call to a service the phase does not own, beside hermetic rows on the same path; S4 (c) is the one row that reads a connect after the first refused, so a DEFER would leave that half of `records/author-calls.md:827` ungated wherever a second uid is missing, the gate that cannot fail (`docs/definitions/working-discipline.md` §Reporting) |
| the clock, `records/author-calls.md:754` (unreviewed) | `stream-dial-step` at `now` | how a `Clock` is obtained is unruled; the step and the wake take `now` as an `I64` | agrees: the subjects pass synthetic instants |
| a subject's output, E379 SPEC row I (`:94`) | not in the design | a root under a protocol form prints nothing | **constrains:** the subjects import the modules with no protocol form |
| `tools/test/run-tests.sh` | one phase line | other lanes' hunks may sit in the working copy and the index (E342 SPEC §2) | **constrains:** the line goes after `run_phase 191`, found by name, its patch cut against the index's copy and staged by `git apply --cached` |

- **Constraints carried into §3:** the length before the pack; MA read on the
  interior NUL; one table row, one `sys-lib` entry, no manifest row; the
  syscall map by hand; landing one at a time; the land re-pins; `E386`,
  `E357`, `E381`, `E403`, `E379`, `E356`, `E347`, `E385` and `E341` landed
  before step 3; `stream-dial-uid-pass` and `stream-dial-origin` as defs; the
  span through the landed accessor; the stream column and E379's gate edits
  as E379 SPEC §13 states; Phase 198; FIFO-sequenced programs; S4's foreign listener in the
  stated order; synthetic instants; subjects outside any protocol form.
- **Refusals:** none. The code admits every shape the design chose.

### Measure-first

**Measured 2026-11-22** on shredtower, kernel `7.3.5-2-cachyos`, inside
`tools/contain/remote.sh -n e408spec` at `3311df06` (`uid_map` `0 1001 1`),
Python's `socket` module over raw syscalls, each run under `contain.sh`
(peaks 2 to 11 MB, exit 0). The pin is `v6.12.109`; each reading agrees with
the pinned line it names.

| probe | reads | measured | pin | feeds |
|---|---|---|---|---|
| K0 | the constants | `SOCK_STREAM` 1, `SOCK_NONBLOCK` 2048, `SOCK_CLOEXEC` 524288, so 526337; `ENOENT` 2, `ECONNREFUSED` 111, `EAGAIN` 11, `EINVAL` 22; `SO_PEERCRED` 17, `SOL_SOCKET` 1 | owed (below) | the body; F2, F5 |
| K1 | a nonblocking connect to a listening path | 0 in 0.004 ms; one byte sent and read at the accept | `LXAFUNIXC:1694-1697` | F1 |
| K2 | a missing path; a closed listener's file; a bound socket never listening | `ENOENT`; `ECONNREFUSED`; `ECONNREFUSED` | `:1614-1618` | F2 |
| K3 | a listener at `listen(4)` and `listen(128)`, never accepting | 5 and 129 connects answer 0, the next `EAGAIN`, every call under 0.004 ms | `:299-302`, `:1620-1622` | F5, S3 |
| K4 | the connected socket's `F_GETFD` and `F_GETFL` | 1 and 2050 (`O_RDWR \| O_NONBLOCK`) | `LXASMFCNTLH:39`, `:63` | F4 |
| K5 | a second kernel uid inside the run | `setpriv --reuid 1`: `setresuid failed: Invalid argument`; nested `unshare --map-users=1:165536:1`: `failed to write uid_map: Operation not permitted`; `/run/dbus/system_bus_socket`: connect 0, `SO_PEERCRED` (0, 65534, 65534), the same through a symlink | `LXUNIX7:325`; `E386` SPEC `:240-244` | S4's foreign listener |
| K5c | `SO_PEERPIDFD` (77) on that listener and on the run's own | a pidfd on both; `SO_PEERCRED` (1, 0, 0) on the run's own | E386 SPEC `:21-30` | `pcr-r` on both, so S4 reads `df-wrong-uid 65534` |
| K6 | `SO_PEERCRED` on the client end, the listener in another process, before and after it exits | the listener's pid, uid 0, gid 0, unchanged after the exit | `LXAFUNIXC:812`, `:1694` | S4a |

**Owed before step 2:** the errno values `ENOENT` 2, `EAGAIN` 11, `EINVAL`
22 (`include/uapi/asm-generic/errno-base.h`) and `ECONNREFUSED` 111
(`errno.h`), and `SOCK_NONBLOCK` equal to `O_NONBLOCK`
(`include/linux/net.h`), each at `v6.12.109`, by a `research` run writing an
`FD` row. The values above come from shredtower's headers through Python and
are not a pin. **After step 4:** K7, S3's missed count under a full queue;
K8, S1's relinked way; K9, S2's intervals; each recorded here as a dated
block. A reading that differs from the expectation stops the build and
returns to the session.

### Prior art

The fork's authority is the kernel, pinned: `LXAFUNIXC` and `LXUNIX7` at
`v6.12.109` (design §2, SN-63's re-read). The peer check is FD-251
(`records/findings.md:6971`): PostgreSQL's `requirepeer` checks a declared
server uid on a unix socket after the connect (PGLIBPQ:2137-2146), for a
spoof listener while the real one is down (PGRUNTIME:1975-1980), which is
this row's attack; go-libp2p checks a peer id named before the dial
(GOP2PUPG:23). The pacing is FD-248 and FD-250 (`:6932`, `:6958`), the
joined entry standing FD-247 (`:6920`), and the caller-given direction on a
connection go-libp2p's (LP2PSWARM:367, `:378`, FD-248), E357 §17's pins. How
published event loops treat a unix connect's `EAGAIN` (Go's poller, libuv's
pipe connect) is pinned nowhere: a grep of `records/findings.md` for
`EAGAIN` finds FD-97 (`getrandom`) and FD-125 (`mkdirat`, `:4201`); for
`nonblocking connect` and `libuv`, FD-248, which names libuv and Go's poller
as not consulted (`:6941`, `:6943`); for `unix connect` and `uv_pipe`
nothing. None pins a unix connect's `EAGAIN`. That survey is owed
`research`; no row here leans on it, since the kernel's own completion
inside the call (`LXAFUNIXC:1620-1622`, `:1694-1697`, K1, K3) decides the
shape.

## 3. Change plan (ordered, commit-sized)

Step 2 is the floor, compiler source. Step 3 is the module, outside
`prog/compiler.prog`'s closure. Step 4 is the column, step 5 the gate,
step 6 the land.

### Step 0: re-read and measure (writes nothing)
- **Phase:** grep `tools/test/run-tests.sh`, `docs/`, `records/`,
  `.planning/`, `prog/` and `tools/test/*.sh` for `198`; a claim moves the
  gate to the next free number and §4 follows.
- **Landed:** `E386` (`sock-peer-cred`, `PeerCredR`), `E357` with SN-75
  (`StreamOrigin`, `nl-stream`'s `dialed`, `hop-table-dialed`), `E381` with
  SN-77 (`Hop`, `Way`, `hop-table-read`, `hop-table-route`,
  `hop-table-hear-peer`), `E403`'s step 3 with SN-74 (`hop-table-relink`
  over `(Hop r)`, `node-link-backoff-cap`, `node-link-wait-after`,
  `node-link-share-of`, `node-link-put-off`), `E379` with SN-76 and SN-78
  (`stream-link-connect` at `stream-origin-dial`; C3, NC3, F3 and M16 as
  E379 SPEC §13 leaves them), `E356` (`sock-poll`,
  `PollSocks`, `PollLSocks`), `E347` (`beat-span`, `beat-canon-local`),
  `E385` (`Party`, `party-crypto-form`) and `E341` (`CryptoForm`,
  `insecure`). Stop on any missing. From each, read by name: the heads of
  `node-link-stream`, `hop-table-link`, `hop-table-relink`, `hop-table-wake`
  and the four pacing defs; `node-link-plan-local`'s beat and the span
  accessor's spelling; `NodeLinkMade`'s two arms; `hop-table-dialed`'s arm;
  the defs under `lib/` and `prog/` naming `stream-origin-dial` or
  `stream-origin-redial` outside comments and judges, with their counts,
  C2's base set.
- **Anchors:** no site for any name of step 2 or step 3 in `lib/` or
  `prog/`; `E342`'s outside file re-read if it has landed.
- **Base reading:** each floor fixture of step 1 compiled with today's
  `bin/chirality-bin` refuses with an unknown extern; record the text. This
  is M0's red set.
- **Pins:** the owed errno and flag pins (§2), before step 2.
- **Size:** S.

### Step 1: the floor fixtures
- **Target:** `tools/test/samples/e408/`, each a root importing
  `prelude/prelude` and `ports/ports`, `(def compile-main (=> I64 I64) …)`
  returning 0, every arm discharging every live handle, printing
  `<row> got <arm> <fields…>` per crossing read and `<row> ok` or
  `<row> red <n>` per row, each header stating its rows and why each
  discriminates (`tools/test/samples/e338/refuse.prog:1-32`). The lowest
  free descriptor is read as E386's fixtures read it, `(fcntl 1 0 0)` closed
  through `adopt-fd` and `fd-close`. NUL is
  `(bytes->str (bslice (pack-u16 0) 0 1))` (`refuse.prog:9`).
  - `conn.prog`, rows F1, F2, F3, F4 and its D1: `sock-listen` on
    `f1.skt`, then `sock-connect-now "f1.skt"` answers `cn-sock`;
    `sock-accept`; one byte each way; both closed (F1). `sock-connect-now`
    of `missing.skt` answers `cn-err 2`; `sock-listen` of `f2.skt`,
    `lsock-close`, then `sock-connect-now "f2.skt"` answers `cn-err 111`
    (F2). `cn-err 22` with the lowest free descriptor unchanged for the
    empty path, NUL `"e408-f3"`, and `"f3.skt"` NUL `"x"` while a listener
    lives on `f3.skt`, and for 104 `"a"` then `".skt"` (F3). After a
    `cn-sock` to `f1.skt`'s listener taken at descriptor `k`,
    `(fcntl k 1 0)` reads 1 and `(fcntl k 3 0)` has bit 2048 set (F4).
    The lowest free descriptor equal before and after (D1).
  - `queue.prog`, row F5 and its D1: `sock-listen` on `f5.skt`
    (`listen(128)`, `sys.chiral` `nb-sock-listen-t`); 129
    `sock-connect-now "f5.skt"` answer `cn-sock`, held in a list; the 130th
    answers `cn-err 11`; every `Sock` and the listener closed; D1.
  - `cred.prog`, row K5r: `sock-connect-now` of the path in `./foreign`,
    then `sock-peer-cred`, printing `K5r got <arm> <uid>`; the judge reads
    the uid as `V` and requires `V` unequal to `U`, the front end's
    `id -u` written to `./uid`.
- **Size:** M, about 200 lines.

### Step 2: the floor (compiler source, one commit)
- **Target:** `lib/ports/sock.port`, `lib/lowering/tal/sys.chiral`,
  `lib/lowering/tal/crossing-wraps.chiral`, with
  `docs/definitions/syscall-map.md` and `E342`'s outside file if it landed.
- **Change, `sock.port`:** after `:82`, a comment (one nonblocking connect
  to a pathname socket, completing inside the call or failing; `cn-sock`:
  the fd word now a connected, nonblocking, close-on-exec `Sock`; `cn-err`:
  the positive errno, nothing left open, a guarded path `cn-err 22`; tags in
  declaration order):

  ```
  (data ConnNowR ()
    (cn-sock (1 s Sock))
    (cn-err  (errno I64)))
  ```

  After `:84`: `(extern sock-connect-now (=> Str ConnNowR))`.
- **Change, `crossing-wraps.chiral`:** after `:51`,
  `(cons (pair "sock-connect-now" "nb-sock-connect-now")` with an `E408`
  comment; `:77` gains one `)`.
- **Change, `sys.chiral`:** after `nb-sock-connect-t` (`:1442`), a header
  comment (E408; no `ti-sys`, the `:1340-1346` reason; the length taken
  before the pack and the address after the pack; every error arm after the
  socket closes it) and one def. The shape, registers and constants are the
  contract; no compiler checked them, and the implementer checks every
  closing run against the reader. Each constant a mutant edits sits on its
  own line.

  ```
  ; nb-sock-connect-now(path) -> ConnNowR. cn-sock=0, cn-err=1.
  ;   reg0 = the path bytes cell; guard, socket(1, 526337, 0), one connect.
  (def nb-sock-connect-now-t TIFn
    (ti-fn "nb-sock-connect-now" 1 22
      (t-seq (ti-call 17 "nb-sa-un-ok" (cons 0 nil))       ; path guard
      (t-seq (ti-const 18 0)                               ; the refused value (MA)
      (t-seq (ti-prim 19 (op-eqi) 17 18)                   ; refused ?  (true=tag0)
        (ti-tcase 19 false
          (cons (pair (pair 0 nil)                         ; nothing opened
            (t-seq (ti-const 20 22)                        ; EINVAL
            (t-seq (ti-cona 21 1 (cons 20 nil))            ; (cn-err 22)
              (ti-ret 21))))
          (cons (pair (pair 1 nil)
            (t-seq (ti-const 1 1)                          ; AF_UNIX
            (t-seq (ti-const 2 526337)                     ; SOCK_STREAM | SOCK_NONBLOCK | SOCK_CLOEXEC (MN, MC)
            (t-seq (ti-const 3 0)                          ; protocol
            (t-seq (ti-call 4 "nb-sys-socket" (cons 1 (cons 2 (cons 3 nil))))
            (t-seq (ti-const 5 0)
            (t-seq (ti-prim 6 (op-lti) 4 5)                ; fd < 0 ?  (true=tag0)
              (ti-tcase 6 false
                (cons (pair (pair 0 nil)                   ; socket failed, nothing to close
                  (t-seq (ti-prim 7 (op-sub) 5 4)          ; errno = 0 - r
                  (t-seq (ti-cona 8 1 (cons 7 nil))        ; (cn-err errno)
                    (ti-ret 8))))
                (cons (pair (pair 1 nil)
                  (t-seq (ti-call 7 "nb-sa-un-len" (cons 0 nil))    ; 2 + strlen + 1, allocates nothing
                  (t-seq (ti-call 8 "nb-sa-un-pack" (cons 0 nil))   ; the sockaddr_un cell
                  (t-seq (ti-bptr 9 8)                     ; &sa, after the last allocation
                  (t-seq (ti-call 10 "nb-sys-connect" (cons 4 (cons 9 (cons 7 nil))))
                  (t-seq (ti-prim 11 (op-lti) 10 5)        ; r < 0 ?  (true=tag0)
                    (ti-tcase 11 false
                      (cons (pair (pair 0 nil)             ; close, then cn-err
                        (t-seq (ti-call 12 "nb-sys-close" (cons 4 nil))   ; (MX)
                        (t-seq (ti-prim 13 (op-sub) 5 10)
                        (t-seq (ti-cona 14 1 (cons 13 nil))   ; (cn-err errno)
                          (ti-ret 14)))))
                      (cons (pair (pair 1 nil)             ; connected inside the call
                        (t-seq (ti-cona 12 0 (cons 4 nil)) ; (cn-sock s): the fd word IS a Sock
                          (ti-ret 12)))
                      nil))
                      none)))))))
                nil))
                none))))))))
          nil))
          none))))))
  ```

  `sys-lib` gains `nb-sock-connect-now-t` after `:3672`.
- **Change, syscall map:** `sock-connect-now` added to rows 41 and 42 by
  hand.
- **Build:** `prog/compiler.prog`'s closure, so `build-new → test → promote`
  per `docs/definitions/working-discipline.md`: generations from one blob
  until two consecutive are byte-identical, a non-empty check before each
  `cmp`, a stop at `C4`. The edit adds a library function the emitter
  links, so the first agreement may land at `C2 == C3`. Phase 135 (`E338`)
  and Phase 175 (`E386`) stay green.
- **Check:** M0's fixtures now build; F1 to F5 and D1 read ok by hand on
  shredtower.
- **Size:** M, about 70 lines of compiler source.

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]]: build-new, test, promote, generations from the same
> blob until two consecutive agree, a non-empty check before every `cmp`, a stop
> at `C4`. A comment-only edit counts. Steps 3 and 4 touch
> `lib/protocol/shrednet/`, outside `prog/compiler.prog`'s closure, and move no
> promoted binary; steps 1 and 5 are outside it too.

### Step 3: the stream-dial module
- **Target:** `lib/protocol/shrednet/stream-dial.chiral`, new; `MAP.md`, the
  shrednet modules' line gains it.
- **Change:** a header naming the element, the design, questions 1 to 10
  and 13, §7, and §2's constraints; imports `prelude/prelude`,
  `prelude/list`, `ports/sock`, `protocol/shrednet/crypto-form`,
  `protocol/shrednet/beat`, `protocol/shrednet/hop-table`,
  `protocol/shrednet/mark` (for `Party` and `party-crypto-form`); no
  `(module …)` form, since it crosses. The forms, every name free at
  `3311df06`, `t` the dial part, every def over the table generic in
  `B r v k g`:
  - `(def stream-dial-crypto-form CryptoForm insecure)`.
  - `StreamDial ((t CryptoForm))`: `(stream-dial (path Str) (declared
    (refine I64 (<= 0))) (peer-uid (refine I64 (>= 0))))`, `peer-uid` the
    uid the peer holds at `listen` (§7).
  - `DialFail ((t CryptoForm))`: `(df-errno (errno I64))`, the connect's
    errno; `(df-wrong-uid (seen I64))`, a listener under another uid and the
    uid it showed; `(df-no-cred)`, `sock-peer-cred` on any arm but `pcr-r`
    and `pcr-gone`; `(df-link)`, `node-link-stream` refused.
  - `StreamDialState ((t CryptoForm))`: `(stream-dial-down (prev I64)
    (next-try I64) (wait I64) (last (Maybe (DialFail t))))`,
    `(stream-dial-up (link I64) (since I64) (wait I64))`, each `wait` in
    beats, 0 before the first failure, `last` `none` before the first try.
  - `StreamDialHeld ((t CryptoForm))`: `(stream-dial-held (index I64)
    (path Str) (declared I64) (peer-uid I64) (share I64) (state
    (StreamDialState t)))`, `share` in 0 to 255 from `node-link-share-of`.
    `StreamDialVec ((t CryptoForm))`: `stream-dial-nil`,
    `(stream-dial-cons (1 hd (StreamDialHeld t)) (1 tl (StreamDialVec t)))`,
    linear so one copy of the dial state steps.
  - `StreamDialOpenR ((t CryptoForm))`: `(stream-dial-opened (1 v
    (StreamDialVec t)) (next (Maybe I64)))`, `(stream-dial-open-refused
    (index I64))`. `StreamDialTryR`, generic in the table's parameters:
    `(stream-dial-tried-up (link I64) (uid I64) (1 t …))`, `uid` the one
    the passing credential carried, which the step drops and MP's third
    edit holds, `(stream-dial-tried-down
    (fail (DialFail t)) (1 t …))`. `StreamDialStepR`, the same parameters:
    `(stream-dial-stepped (1 v (StreamDialVec t)) (next (Maybe I64)) (1 t
    …))`.
  - `stream-dial-path-ok (-> Str Bool)`: 1 to 107 bytes and no 0 byte,
    `nb-sa-un-ok`'s rule, by `bget` over `str->bytes` with the bounds held
    by the loop (no `str-sub` or `bslice`, `records/bounds-census.md`).
  - `stream-dial-uid-pass (-> I64 I64 Bool)`: `want` and `seen` equal.
  - `stream-dial-origin (-> I64 I64 (StreamOrigin node-link-crypto-form))`:
    `prev` equal to `declared` answers `stream-origin-dial`, else
    `stream-origin-redial`. The only def in the file naming either origin.
  - `stream-dial-next`: over a vector, the least `next-try` of a down entry
    as `(Maybe I64)`.
  - `stream-dial-open (-> (Party party-crypto-form) (List (StreamDial t))
    (StreamDialOpenR t))`, the party the node's own: rows in order, index
    from 0; a path `stream-dial-path-ok` refuses, a declared id already
    seen, or a `peer-uid` above 4294967295 answers
    `stream-dial-open-refused` with its index; else each row becomes
    `stream-dial-down` at `prev` its declared id, `next-try` 0, `wait` 0,
    `last` `none`, with `peer-uid` as declared and `share`
    `node-link-share-of p declared`. `next` is `some 0` when a row exists,
    else `none`. Nothing opens.
  - `stream-dial-try (=> … Str I64 I64 I64 (1 t (HopTable …))
    (StreamDialTryR …))`, the path, `prev`, the declared id and `want`, the
    table: `sock-connect-now path`; `cn-err e` answers
    `stream-dial-tried-down (df-errno e)`. `cn-sock s` to `sock-peer-cred s`:
    on `pcr-r pid ino uid gid s` and `pcr-gone uid gid s`,
    `stream-dial-uid-pass want uid` false closes `s` by `sock-close` and
    answers `df-wrong-uid uid`; true goes on; every other arm closes `s` and
    answers `df-no-cred`. A passing `s` goes to `node-link-stream
    (stream-dial-origin prev declared) s node-link-plan-local t`;
    `node-link-made id t` answers `stream-dial-tried-up id uid` with
    `hop-table-relink (hop-peer prev) id t` (MR's needle);
    `node-link-refused s t` closes `s` and answers `df-link`.
  - `stream-dial-step (=> … I64 (1 v (StreamDialVec t)) (1 t (HopTable …))
    (StreamDialStepR …))`, each entry in order at `now`, `s` the local
    plan's span:
    - down, `now >= next-try`: `stream-dial-try path prev declared
      peer-uid t`. Up: the entry goes up at `link` with `since now`, its
      `wait` kept, rebuilt with `peer-uid` as held (MP's third needle).
      Down: a failure, `last` the `DialFail`, `prev` unchanged, `wait' =
      node-link-wait-after(wait, 0)`, `next-try now +
      node-link-put-off(wait', share) · s`.
    - down, not due: unchanged.
    - up: `hop-table-link link` answering `hop-table-link-none` goes down
      with `prev link`, `last` unchanged, `wait' = node-link-wait-after(wait,
      (now - since) / (node-link-backoff-cap · s))`, `next-try now +
      node-link-put-off(wait', share) · s`; any other arm unchanged.
    - `next` from `stream-dial-next` over the vector after the step.
  - `stream-dial-close (-> (1 v (StreamDialVec t)) Unit)`: the vector
    consumed; up links stay the table's, closed by `hop-table-close`.
  Every linear value threads every arm; a `Unit` result is sequenced by
  `case` (E379 SPEC row E).
- **Check:** the S-row subjects of step 5 load over the base `lib/`.
- **Size:** L, about 200 lines.

### Step 4: the stream column
- **Target:** `lib/protocol/shrednet/stream-protocol.chiral`,
  `connection-protocol.chiral`; `E379`'s gate: `prog/gate-shrednet-protocol.chiral`,
  `tools/test/samples/e379/spt-connection.chiral`,
  `tools/test/shrednet-protocol.sh`.
- **Change:** as `E379`'s revisit SN-78 settles it (question 15, E379 SPEC
  §13): `sock-connect-now` and `sock-peer-cred` in each `(ports …)`
  clause, `stream-dial.chiral` joined to both files' imports;
  `pool-bus-protocol` unchanged. In the gate: `stream-dial` in C3's import
  rows for both files and in NC3's module list (the judge); F3's subject
  gains the call `stream-dial-uid-pass 0 0`; the front end gains M16, a
  `lib` copy whose `connection-protocol.chiral` drops its `stream-dial`
  import, run through `JB_LIB` as M13 is, its needle the import line.
- **Check:** `E379`'s Phase 173 by hand green, NC1 at 60 rows, and M16 red
  at exactly its pin (NC1's two `connection-protocol` rows for the two
  crossings, F3 and its NG6 and NG7 twins, C3).
- **Size:** M, about 30 lines over five files.

### Step 5: the gate
- **Target:** `tools/test/samples/e408/` (the S-row subjects and the
  listener fixture), `prog/gate-stream-dial.chiral`,
  `tools/test/stream-dial.sh`, `tools/test/run-tests.sh`.
- **Change:**
  - `listen.prog`: `sock-listen` on the path in `./lpath`, accepting and
    holding each connection until its FIFO reads, then closing all.
  - the subjects of §4's S rows, each importing `hop-table`, `sock-link`
    and `stream-dial` with no protocol form, driving `stream-dial-step` and
    `hop-table-wake` with synthetic instants, reading `./uid` and
    `./foreign`, signalling and waiting on FIFOs, printing its rows; every
    S4 row declares an id unequal to `U` (S1's declared 0 equals `U` inside
    `remote.sh`), so a check reading the id in place of the uid is red at
    S4 (a). S4's subject calls no `hop-table-wake` after its first dial of
    a foreign path (§2's K5 row): a row it finds up on a foreign path is
    printed and the table closed. The subjects may name `sock-connect-now` and
    `node-link-stream` directly, outside the census's walk.
  - the front end on the E386 and E403 front ends' pattern with a
    list-of-edits `mutant`, each edit refused unless its needle occurs once
    in its def and the file changed: writes `./uid` from `id -u`; picks the
    foreign listener in §2's order and writes its path to `./foreign`;
    starts and stops `listen.prog` for S1, S2 and S4, removing the path
    before each start and swapping in the symlink for S4 (b) and (c); bounds
    every program run with a deadline, a killed run reading red with no
    `ok` line; builds the floor mutants' compilers from a scratch copy and
    the module mutants over a scratch `lib/`; `run_phase 198 "the stream
    dial (E408)" stream-dial.sh`, the patch cut against the index's copy.
  - the judge reads every fixture's lines through `gj-run-argv`
    (`lib/evidence/gate-judge.chiral:168`) and the census lists the front
    end passes, and pins each mutant's red set.
  - the censuses: the front end passes the judge `git grep -n -w` hits over
    the tracked `.chiral` and `.prog` sources under `lib/` and `prog/`, each
    with the top-level def it falls in (the nearest line above it opening a
    top-level form). A hit inside a `;` comment is dropped, and the
    `prog/gate-*.chiral` judges, which hold expectations as data and call
    nothing, are outside the walk; a module header naming an origin would
    otherwise move C2's per-def pins.
- **Measure:** K7, K8 and K9, recorded in §2.
- **Size:** L, about 450 lines.

### Step 6: land
- **Change:** the re-pins of §2 (`prog/gate-region-buffer.chiral`'s `@Q@`,
  `tools/test/samples/e39/corpus.tsv`), the ledger row's rung, the roster
  row's state.
- **Size:** S.

## 4. Conformance gate

- **Baseline:** no Phase 198; none of §3's names exists; every floor
  fixture refuses at load with an unknown extern on today's binary (M0).
- **Named phase:** Phase 198, `tools/test/stream-dial.sh`, judge
  `prog/gate-stream-dial.chiral`.
- **Rows.** `U` is the front end's uid (0 inside `remote.sh`), `V` the
  foreign listener's (65534 on shredtower, K5). Instants are synthetic, in
  ms; a beat is 4 ms.

| row | reads | expected |
|---|---|---|
| F1 | `sock-connect-now` to a listening path | `cn-sock`; a byte each way |
| F2 | to a missing path; to a closed listener's file | `cn-err 2`; `cn-err 111` |
| F3 | the empty path, a leading NUL, an interior NUL with a listener at the prefix, 108 bytes | `cn-err 22` each, the lowest free descriptor unchanged |
| F4 | the `cn-sock` descriptor through `F_GETFD` and `F_GETFL` | 1; bit 2048 set |
| F5 | 130 connects to a `listen(128)` listener that never accepts | 129 `cn-sock`, then `cn-err 11` |
| D1 | each floor fixture's lowest free descriptor before and after | equal |
| K5r | `sock-peer-cred` on a connect to `./foreign` | `pcr-r` or `pcr-gone` with a uid `V` unequal to `U` |
| S1 | party P joined on `(route-of (hop-peer 0) nil)` and party T on `(route-of (hop-tether 1) nil)` (1 a tether's declared id); one row at declared 0 and uid `U`; mark A by `mark-of`. (a) a step at 0 with `listen.prog` up; (b) the listener stopped, the wake closing link 1, steps until the row redials a restarted listener; (c) a stream over a socketpair made at `stream-origin-dial`; (d) a tether over a socketpair made at `slot` `false`, then `hop-table-relink (hop-tether 1) <its id>` | (a) up at 1, `hop-table-route` of `[w-peer P]` for A `(route-of (hop-peer 1) nil)`; (b) up at 65535, `[w-peer P]` `(route-of (hop-peer 65535) nil)`, `hop-table-link 1` none; (c) id 2, so `next-link` unmoved and 1 never issued again; (d) id 65536, `[w-peer T]` `(route-of (hop-tether 65536) nil)` |
| S2 | rows to a missing path under party P91, whose digest's byte 0 is 91 (found at step 0 by `node-link-share-of`): declared -129 (share 0) and declared -1 (share 128), each try `df-errno 2`; then the share-0 row at wait 1024 with `listen.prog` up, linked and dropped after three cap spans up, after eleven, and at once | share 0: next tries 1, 2, 4 … 1024, 1024 beats on; share 128: 1, 2, 4, 9, 18, 36, 72, 144, 288, 576, 1152, 1152; the three-span drop 256 beats on, the eleven-span drop 1 beat on, the drop at once 2 beats on |
| S3 | a stream over a socketpair beating under the wake while the subject fills its own `listen(128)` listener with 129 `sock-connect-now` and a row dials it | the step returns; the row down with `last` `df-errno 11`; the link's missed count unchanged at the next wake one beat on |
| S4 | one subject, run in the order (a), (c), (b), (d), no `hop-table-wake` after (c)'s redial: (a) a row declared -2 at uid `U`, `listen.prog` at its path; (c) row (a) after its listener stops, the wake closing link 1, and its path becomes a symlink to `./foreign`, then the listener restored; (b) a row declared -3 at uid `U`, opened after (c) as its own vector, its path a symlink to `./foreign`; (d) a row declared -4 at uid `U + 1`, opened after (b) as its own vector, at (a)'s path | (a) up at 1; (c) down with `df-wrong-uid V` at the redial, then up at 65535, so no local id was spent; (b) down, `last` `df-wrong-uid V`, then a socketpair stream at `stream-origin-dial` takes 2, so the refusal spent no id; (d) down, `last` `df-wrong-uid U`, hermetic |
| S5 | a row relinked as in S1 at L = 65535; an accepted stream (`sock-listen`, `sock-accept`, `node-link-stream` at `stream-origin-accept`) at L'; parties W and X | `hop-table-dialed L` `true`, `hop-table-dialed L'` `false`; `hop-table-hear-peer W L` `hop-table-heard`, `hop-table-hear-peer X L'` `hop-table-hear-refused` |
| S6 | `stream-dial-open` on `[ok, 108 bytes]`, `[ok, ""]`, `[NUL "x"]`, `[-3, -3]` (declared ids), `[uid 4294967296]`, `[uid 4294967295]` | refused at 1, 1, 0, 1, 0; the last opened |
| D2 | each S subject's lowest free descriptor before and after `stream-dial-close` and `hop-table-close` | equal |
| C1 | census: defs naming `sock-connect-now` over `lib/` and `prog/` outside `lib/ports/` and `lib/lowering/` | `stream-dial.chiral`'s `stream-dial-try` alone |
| C2 | census: defs naming `stream-origin-dial` or `stream-origin-redial` over `lib/` and `prog/`, comments and judges outside it | step 0's base set, expected `hop-table.chiral`'s `StreamOrigin` and `node-link-stream`, with its counts; `stream-link.chiral`'s `stream-link-connect`, one dial; `stream-dial.chiral`'s `stream-dial-origin`, one dial and one redial; nothing else |

- **Mutants**, each run, each with a pinned red set:

| mutant | edit | breaks |
|---|---|---|
| M0 | today's binary, before step 2 | F1 to F5, K5r (unknown extern) |
| MA | `(ti-const 18 0)` to `(ti-const 18 2)` in `nb-sock-connect-now-t` | F3 (the interior NUL answers `cn-sock` at the prefix); the other three paths' readings recorded at build |
| MN | `526337` to `524289` | F4 (bit 2048 clear); F5 (the 130th connect blocks, killed at the deadline, `queue.prog`'s D1 absent); S3 (the step blocks) |
| MC | `526337` to `2049` | F4 (`F_GETFD` 0) |
| MX | `(ti-call 12 "nb-sys-close" (cons 4 nil))` to `(ti-const 12 0)` | D1 of `conn.prog` (F2's two failures each leave a descriptor) |
| MR | `stream-dial-try`'s `hop-table-relink` call replaced by the table it takes | S1 (`[w-peer P]` answers `none` after (a) and (b)) |
| MI | `stream-dial-origin`'s `stream-origin-redial` made `stream-origin-dial` | S1 (the relink at 2, the socketpair at 3); S4 (c) (the relink at 2, a slot id; (b)'s socketpair then at 3); C2 (two dials, no redial) |
| MK | `hop-table-relink`'s arm test removed (E403 SPEC §15's MK edit, `hop-table.chiral`) | S1 (d) (`[w-peer T]` answers `none`: the stream relink moved T's route to `hop-tether 65535`) |
| MB | the up arm's `node-link-wait-after` passed 0 spans | S2 (the three-span drop 1024 beats on, the eleven-span and the at-once drops 1024) |
| MJ | `node-link-put-off` answering `w` (`hop-table.chiral`) | S2 (share 128's tries at 8, 16 … beats) |
| MV | `node-link-share-of`'s `(max d (- 0 d))` made `d` (`hop-table.chiral`) | S2 (declared -1 at share 54, 8 beats at the fourth try; declared -129 at share -74 under `%` (`prelude.chiral:63`) keeping the dividend's sign and `/` (`:62`) truncating, 15 at the fifth; both pinned at build) |
| MU | `stream-dial-uid-pass` answering `true` | S4 (c) up at 65535 at the squatter's connect; (b) up at 2, the socketpair then at 3; (d) up at 4; (d) reads up on any host, a foreign listener or none |
| MP | the check made against the first connect's uid, three edits: `stream-dial-open` holding `peer-uid` -1; `stream-dial-uid-pass` answering `true` when `want` is below 0, else the equality; the step's up rebuild holding `stream-dial-tried-up`'s `uid` in place of `peer-uid` | S4 (b) up at 2, the squatter recorded; (d) up at 4; (d) reads up on any host, a foreign listener or none |
| MO1 | `E381`'s M48, the hear's slot-range and stream-arm test restored | S5 (W refused) |
| MO2 | `node-link-stream` recording `true` at `stream-origin-accept` (`hop-table.chiral`) | S5 (`hop-table-dialed L'` `true`, X heard) |
| MG | `stream-dial-path-ok` answering `true` | S6 (the three path rows open) |
| MQ | `stream-dial-open`'s repeat test answering false | S6 (`[-3, -3]` opens) |
| MW | `stream-dial-open`'s uid bound removed | S6 (`[uid 4294967296]` opens) |
| MC1 | a scratch def in `stream-link.chiral` naming `sock-connect-now` (source only) | C1 |
| MC2 | `E379`'s M15, `stream-link-accept` passing `stream-origin-redial` (source only) | C2 |

- **Done when:** Phase 198 reads every row green on the promoted binary and
  every mutant red at exactly its pinned set, with K7 to K9 recorded in §2.

## 5. Residue and links

- **Deliberately unbuilt:** `E127`'s blocking connect and missing
  `SOCK_CLOEXEC` (`sys-face/SF17`, question 14); a silence bound on a
  stalled stream (`E357`, question 11); an onward step through a relinked id
  (`shrednet/SN22`, question 12); the socket directory's check at bind
  (`sys-face/SF5`, §7); the response to a mismatch
  (`docs/arcs/alarm-response-arc.md`); a party's identity finer than a uid
  (`shrednet/SN33`); the open constructor (`enforcement/N54`); `SN-60`'s
  record across a relink (`SN18`, residue 5); the event-loop survey and the
  errno and flag pins (a `research` run); the syscall map's regeneration
  (PRB-232, `sys-face/SF1`).
- **For the session, from this run:**
  - ⚑ *Said until the audit of 2026-11-22: E379's revisit of its stream
    clause owed and not run.* SN-78 ran it (E379 SPEC §13); step 4 carries
    what it settles.
  - S4's foreign listener on shredtower is the host's D-Bus socket, a
    connect and close with no byte sent, under every mutant too, since S4's
    subject calls no wake after its first foreign dial. A cleaner second uid inside
    `remote.sh` is `newuidmap` with shea's subordinate range
    (`/etc/subuid` `165536:65536`, `newuidmap` present, both read again on
    shredtower by the audit) where `remote.sh:98` maps one uid; that is a
    change to `tools/contain/remote.sh`, outside this element.
  - The design's question 15 and §6 still read `E379` as owed. The build
    order is `E386`, `E357`, `E381`, `E379`, `E403` (its step 0 stops
    unless `E379`, `clock/TI2` and `native-protocol/N3` have landed, E403
    SPEC `:225-227`), then this element. `E379` is `blocked`, so this
    element waits on `E379`'s block and on `clock/TI2` and
    `native-protocol/N3` through `E403`. ⚑ *Said until the audit of
    2026-11-22: `E403`'s step 3 before `E379`, against E379 SPEC row O and
    E403 SPEC `:225-227`.*
- **Follow-on:** `E386`, `E357`, `E381`, `E403`, `E379`, `E356`, `E347`,
  `E385`, `E341`, `E342`; roster rows `sys-face/SF17`, `sys-face/SF5`,
  `shrednet/SN22`, `shrednet/SN33`.
- **Related:** [[arcs/shrednet-arc]], [[banks/wire]], [[banks/port]],
  [[banks/attack-position]], [[working-discipline]],
  `docs/arcs/parts/shrednet-SN18.md`, `docs/arcs/parts/shrednet-SN29.md`,
  `docs/arcs/parts/shrednet-SN43.md`.

## 6. SPEC audit, 2026-11-22

`pipeline-audit` at SPEC level over the `pack.py E408 --audit spec` bundle,
the probe archive `records/probes/session-74287982-e408spec.tar.xz` and
`E379`'s revisit SN-78 (E379 SPEC §13, §14). One re-read on shredtower
through `tools/contain/remote.sh -n e408audit`: `/etc/subuid` and
`newuidmap`. Nothing compiled.

- **Citation truth.** Every number §2 states matches the archive: K0's
  constants, K1 at 0.004 ms, K2's three errnos, K3's 5 and 129 then
  `EAGAIN`, K4's 1 and 2050, K5's `setpriv` and nested `unshare` failures,
  the D-Bus socket at (0, 65534, 65534) direct and through a symlink, K5c's
  pidfd on both listeners, K6's pid 4 unchanged after the exit. S2's and
  the mutants' arithmetic recomputed from E403 SPEC `:526`: shares 0 and
  128 from byte 91, the two try series, the drops at 256, 1 and 2 beats
  taken in sequence, MV's 54 and -74. FIX: `%` is `prelude.chiral:63`,
  `:62` is `/`. FIX: the findings query matched FD-125 and FD-248 besides
  FD-97 (SN-78's finding).
- **Code-forces honesty.** No shape re-decided. FIX: the stream column row,
  §1's non-goal and §5 read E379's revisit as unrun; SN-78 settled it, now
  carried. FIX: §5's build order put `E403`'s step 3 before `E379`, against
  E379 SPEC row O and E403 SPEC `:225-227`; `E403`'s own wait on `clock/TI2`
  and `native-protocol/N3` now stated.
- **Plan sizing.** FIX: step 4 named two files; E379 SPEC §13 adds C3, NC3,
  F3's call and M16 in three gate files. One commit, size M.
- **Gate soundness.** FIX: MP's third edit read a uid the step never sees;
  `stream-dial-tried-up` carries it. FIX: under MU and MP a squatter link to
  the host's D-Bus socket would have taken the wake's frames; S4 now runs
  (a), (c), (b), (d) with no wake after the first foreign dial, MI's S4
  numbers restated. FIX: MU and MP depended on the host alone; S4 (d) reds
  both hermetically. FIX: "every row declares an id unequal to `U`" was
  false for S1. FIX: C1 and C2 counted comment and judge hits, which a
  header naming an origin moves; both dropped, C2's base set read at step
  0. "Red, never skipped" holds against Phase 20's DEFER, reason in §2's K5
  row. DialFail's arms pass `E342`'s lists: no reserved component, no whole
  bare word, field binders outside the check (E342 SPEC `:126`); every new
  name free at `cceb4b9d`.
- **Residue.** Every `E#` named is minted; `clock/TI2` and
  `native-protocol/N3` are roster rows.

Verdict: PASS, 10 fixes.
