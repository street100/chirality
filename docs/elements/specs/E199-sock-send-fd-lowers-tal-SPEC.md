---
element: E199
slug: sock-send-fd-lowers-tal
title: "`sock-send-fd` lowers: the TAL wrapper joining `nb-sys-send-fd` to `SendFdR`, plus its `crossing-wraps` row"
design: arcs/parts/native-window-W5.md
status: audited
updated: 2026-11-18
---

# E199 SPEC: `sock-send-fd` lowers: the TAL wrapper joining `nb-sys-send-fd` to `SendFdR`, plus its `crossing-wraps` row

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/native-window-W5.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

> ⚑ *2026-11-18: this SPEC read Shape A, one `sendmsg` and a two-arm
> `SendFdR`, and its audit refused it on a short `sendmsg` (§2, the last
> row).* The design moved to Shape D (`records/native-window.md` NW-01, design
> §4 `:281-363`, §5 `:387-404`), and §1 to §5 below follow it. The SPEC
> returns to SPEC audit; step 2 does not start before that audit passes.

## 1. Deliverable

- **After this runs:** a program calling `sock-send-fd` compiles, emits and
  runs: the descriptor rides one `SCM_RIGHTS` `sendmsg` carrying the payload's
  first byte under `MSG_NOSIGNAL`, the rest goes bare through a `sendto` worker
  under `MSG_NOSIGNAL`, and the result comes back as a three-arm `SendFdR`:
  `sfd-ok` with the `Sock`, `sfd-err` with the errno, the `Sock` and the `Fd`
  when nothing was queued (an empty payload is `sfd-err 22`), and `sfd-cut`
  with the errno and the `Sock` when the tail fails after the descriptor
  moved. The sender's copy is closed on `sfd-ok` and `sfd-cut`. A native judge
  in its own phase gates it.
- **Chosen shape:** Shape D (design §4 `:281-363`, §5 `:387-404`): the floor
  crossing sends the cmsg with one byte and refuses an empty payload
  (`:305-313`), a new worker `nb-sock-send-rest` sends the tail over syscall
  44 (`:314-320`), and the wrapper `nb-sock-send-fd` splits twice (`:321-325`),
  on the E125/E126/E127 wrapper family. `SendFdR` gains `sfd-cut` at tag 2
  (`:326-330`). Shape B is closed by erase's Unit arm; Shapes A and C are
  closed by the short count (design §4, §5 Q1, Q2). One element: the wrapper,
  its worker, its table row and the worker's E76 row constrain each other and
  land in one commit (design §6, `:497-502`).
  ⚑ *2026-11-18: read Shape A, one `sendmsg` per call and a two-arm `ti-cona`
  sum.* A stream `sendmsg` can queue its first buffer, descriptor attached,
  and return short (`records/findings.md:6053`, FD-206).
- **Non-goals:** no flags argument (both flag words are fixed at
  `MSG_NOSIGNAL`); no receive-fd crossing; `sock-listen`, `sock-accept` and
  `bind` stay out (design §5 Q4); no gate over `prog/demo/` (W6); no fix to
  the skip-chain blame (PRB-88) or to erase's refusal record (PRB-219); no
  change to `sock-send`'s own `SIGPIPE` exposure (design Q9 `:476`, §5 here).
  Additions the design deferred and the tree has since homed here, or that
  Shape D carries:
  - `crossing-wraps.chiral`'s header comment (PRB-87, owner
    `native-window/W5` since 2026-11-18, `records/lenses/problems.md:1236`),
    which rides this element's fixpoint as the design allowed (`:198`);
  - `nb-sys-send-fd-t` changed three ways: its flag word `0` to `MSG_NOSIGNAL`
    (16384), its `iov_len` from the payload length to 1, and an empty payload
    returned as `-EINVAL` (22) with no syscall (§2);
  - the new worker `nb-sock-send-rest` and its E76 row
    `nb-sock-send-rest -> 44` in `lib/lowering/tal/target-linux.manifest`;
  - the `sfd-cut` constructor in `lib/ports/sock.port`, the custody comments at
    `lib/ports/sock.port:47-49` and `lib/ports/fd.port:18-21` restated per
    design `:331-338`, and the `sfd-cut` arm the checker forces at
    `prog/demo/wl-client.chiral:202-207`;
  - the hand map `FACE_TO_SYSCALL` at `tools/syscall-map/syscall-map.py:152`,
    whose `sock-send-fd` entry gains `sendto`.

## 2. What the code forces

Re-read 2026-11-18 at `aedf2266`, the rows Shape D reaches re-read at
`bed8a2a4`, and every live-source citation re-checked at `324cfb7b` by the SPEC
audit. The design measured 2026-09-14; the tree has moved since, and most of
its line citations have shifted with no change of substance.

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| the floor crossing, `lib/lowering/tal/sys.chiral:396-452` | `nb-sys-send-fd-t`, 3 params (sockfd, payload cell, fd int), returns bytes sent or `-errno`, flags hardwired 0 (Shape D: one byte, `MSG_NOSIGNAL`, empty refused, design `:305-313`) | at `:403-452`: `(ti-fn "nb-sys-send-fd" 3 50 …)`, header `:396-402` states the register contract; `iov_len` is `(ti-blen 22 1)` at `:424`, stored at iovec offset 8 by `:425`; `(ti-const 48 0)` at `:450` feeds `(ti-sys 49 46 (cons 0 (cons 47 (cons 48 nil))))` at `:451`. One straight-line chain, no branch. No other caller: `grep -rn nb-sys-send-fd lib/ prog/` finds its def, its `sys-lib` entry, its manifest row and two comments naming it as a precedent (`:257`, `:271`) | **constrains:** the empty check is a branch the chain lacks, so the body gains a `ti-tcase` head on `(ti-blen 50 1)` against 0 (`op-lei`, the `nb-sock-send-go-t` done test at `:953`), its empty arm returning `(ti-const 53 -22)` on the `nb-pool-read-t` precedent (`:1263`); `:424` becomes `(ti-const 22 1)` and `:450` `(ti-const 48 16384)`. The frame grows from 50 to 54 registers (§3 step 2) |
| its listing, `sys.chiral:2907` | in `sys-lib` (`:1308`, `:1338`) | `sys-lib` is at `:2907`; `(cons nb-sys-send-fd-t` at `:2937`; the siblings at `:2928-2931` | agrees; two new entries, `nb-sock-send-rest-t` and `nb-sock-send-fd-t`, go after `(cons nb-sock-recv-t` at `:2930` and the closing run of parens at `:2942` gains two `)` |
| the E76 permit, `lib/lowering/tal/target-linux.manifest:40` | `nb-sys-send-fd -> 46`; the wrapper issues no `ti-sys` (design Q6 `:473`) | `(cons (sys-row "nb-sys-send-fd" 46)` at `:40`; 50 rows; `nb-sock-recv` at `:48`; the closing run `(nil)))…` at `:72` | **constrains:** the wrapper still issues no `ti-sys` and owes no row, as `nb-sock-send`, `nb-sock-connect` and `nb-pool-create` carry none (`sys.chiral:976-978`, `:1073-1074`, `:1158-1162`); its `ti-call` to `nb-sys-close` rides that crossing's row at `:24`. The worker issues `ti-sys 44` and owes `nb-sock-send-rest -> 44` (design `:319-320`), placed after `:48`, with one `)` added to `:72`. H7 refuses to emit an image whose `ti-sys` names an unregistered function (`tools/test/syscall-manifest.sh:13-16`). The design's Q6 row (`:473`) reads Shape D's one row since `345074a5`, as `:319-320` does |
| the tail's spine, `sys.chiral:949-974` | `nb-sock-send-rest(fd, ptr, len, off)` on `nb-sock-send-go-t`'s spine, `sendto` with six arguments as `nb-sys-mmap` passes them (design `:314-320`) | `nb-sock-send-go-t` at `:949-974`: `rem = len - off` (`:952`), `rem <= 0` done (`:953`), `cur = ptr + off` (`:959`), `ti-sys 1` with three arguments, `off' = off + r` and self-`ti-call`; `nb-sys-mmap-t` passes six arguments in one `ti-sys` at `:101`. The termination note at `:945-948` assumes a stream send never returns 0 for a non-empty slice | agrees: the worker copies the spine, issues `(ti-sys 9 44 …)` with six arguments (fd, cur, rem, 16384, 0, 0), returns 0 when nothing remains and the raw `-errno` otherwise, and carries the same termination note. A non-blocking socket returns `-EAGAIN`, never 0, so the measure still decreases on every non-negative return |
| the wrapper family, `sys.chiral:908`, `:993`, `:1078` | `nb-sys-socketpair-t` `:749`, `nb-sock-recv-t` `:834-861`, `nb-sock-connect-t` `:919` | moved to `:908-933`, `:993-1020`, `:1078-1110`. Each splits on `(ti-prim k (op-lti) r zero)` and reads tag 0 as the error arm, *"true=tag0=ERROR"* (`:918`, `:999`, `:1085`); each builds its sum with `ti-cona` in declaration-order tags and fields. `nb-sock-connect-t` closes a descriptor from inside a wrapper with `(ti-call 13 "nb-sys-close" (cons 4 nil))` (`:1101`); `nb-sock-recv-t` nests a second split inside the first (`:1005-1016`) | agrees; constrains the wrapper's tag reading at both splits and gives the close and the nested split their precedents (§3 step 2) |
| the payload pointer across calls | not in the design | `nb-sock-send-t` takes `ti-bptr` and `ti-blen` and passes them straight to its worker with no allocation between (`:979-985`); the floor crossing allocates four cells with `ti-bnew` | **constrains:** the wrapper takes the payload's `ti-bptr` and `ti-blen` after its calls to `nb-sys-send-fd` and `nb-sys-close`, so nothing allocates between the pointer and the worker's `sendto` |
| the result sum, `lib/ports/sock.port:50-52` | `sfd-ok (1 s Sock)` tag 0, `sfd-err (errno I64) (1 s Sock) (1 f Fd)` tag 1; Shape D appends `(sfd-cut (errno I64) (1 s Sock))` at tag 2 (design `:326-330`) | as assumed for the two arms; the comment at `:47-49` states the custody law. `grep -rn 'sfd-ok\|sfd-err\|SendFdR' lib/ prog/ tools/` finds only `sock.port:50-52`, `:68` and `prog/demo/wl-client.chiral:204`, `:207` | **constrains:** `sfd-cut` is appended so the two existing tags hold. `sfd-ok` carries no count, so the design's success-arm clause *"the reported count matches"* has nothing to read; the success row reads the payload's bytes at the peer (§4 row 1). A case missing an arm fails the checker (`prog/samples/e127_sock_connect_err.prog:10-12`), so `wl-client.chiral`'s case and every fixture gain an `sfd-cut` arm |
| the sender's copy after the descriptor moves | `sfd-ok` consumes the linear `Fd`; the comment at `sock.port:47` reads *"the kernel moved it to the peer"* | measured 2026-11-18 (CPython `socket.sendmsg` over a `socketpair`, kernel 6.12.109): after a successful `SCM_RIGHTS` send the sender's descriptor still `fstat`s. FD-206 pins it: the kernel takes a new reference per send and nothing on the send path touches the sender's table (`records/findings.md:6053`). `prog/demo/wl-client.chiral:200-207` passes `pool-create`'s memfd and discharges nothing on `sfd-ok`; `pool-close` releases the mapping alone, as the error arm's separate `fd-close` there shows | **constrains:** consumption with no close leaks one descriptor per send. The wrapper closes the sender's copy once the floor crossing returns non-negative, before the tail, so `sfd-ok` and `sfd-cut` both find it closed (§4 rows 2, 6). `sock.port:47-49` and `fd.port:18-21` are restated to say so (design `:331-338`) |
| `errno I64` | *"carrying the errno register"* (`:213`), sign unstated | no lowered wrapper fills an `errno I64` field: the three other sums that declare one, `TimeR`, `SleepR` (`lib/ports/clock.port:21-27`) and `pty-err-c` (`lib/ports/pty.port:21`), have no `crossing-wraps` row. Every lowered sibling folds its error into an empty `Str` | **constrains:** the SPEC pins both `errno` fields as the positive errno, `0 - r` and `0 - t`, one `op-sub` each (`a - b`, the `nb-sock-send-go-t` reading at `:952`). Rows 3 to 6 read 9, 32, 22 and 11 |
| the class of `SendFdR`, `lib/lowering/tal/erase.chiral:93-98` | a boxed sum | three constructors, all with fields: `dc-cell`. E265's transparent class needs one constructor of one field | agrees |
| erase's crossing arm, `erase.chiral:342-348` | the value arm at `:221` keeps the wrapper's cell in `dst` | E261 moved it to `:342-348`: erase now calls `cw-entry op`, the crossing's entry, and keeps the result in `dst` when the type is not `Unit` | agrees |
| the entry stub, `lib/lowering/tal/sys-linkage.chiral:95-106` | not in the design (E261 postdates it) | `cw-entry-fn c w k` builds `"<crossing> entry"` with k params forwarded to the wrapper as a tail call, k read off the first call's argument count (`lib/lowering/compile-emit.chiral:233-240`) | agrees: k = 3, and the wrapper takes `(sock, payload, fd)` in that order, the extern's own (`sock.port:68`) |
| the single authority, `sys-linkage.chiral:87-93` | `sys-bindings` derived from `crossing-wraps` | as assumed | agrees; one table edit, no second (design Q3) |
| H8, `compile-emit.chiral:262-323` | `ports->wrappers` drops a port with no row (`:223-228`) | now `ports->keys` at `:268-274`, same silent drop. Once the row lands, `sock-send-fd` in `prog/demo/profile-tomodachi.chiral:31` and `profile-node-render.chiral:14` permits its entry | agrees. The wrapper's own `ti-call`s to `nb-sys-send-fd`, `nb-sys-close` and `nb-sock-send-rest` are library code, outside the object scan (`:217-222`) |
| the table, `lib/lowering/tal/crossing-wraps.chiral:22-67` | 44 routing rows (the arc's corrected count, `docs/arcs/native-window-arc.md:89-92`) | 44 lines match `^  (cons (pair `; `"sock-send"` at `:46`, `"sock-recv"` at `:47`; the `nil` chain at `:67` | agrees; the row goes after `:47` and `:67` gains one `)` |
| the header, `crossing-wraps.chiral:1-10` | cites `lib/sys-linkage.chiral` and `native.py`, neither present (design `:79-89`) | unchanged, and it also cites `tests/test_effectful_lowering` and `test_e76`, Python oracles the tree cut | **constrains:** rewritten in step 2 (PRB-87, now this row's) |
| extern honesty, `lib/module/loader.chiral:472-474` (E204) | not in the design | refuses a pure-spined extern only when `cw-lookup crossing-wraps` finds its name (PRB-136, `records/lenses/problems.md:1913`) | agrees. Every in-tree declaration of `sock-send-fd` is `=>` (`sock.port:68`), so the new row refuses nothing live; a `->` redeclaration starts being refused, which is E204's intent |
| the compiler closure, `prog/compiler.prog` | `sys.chiral` and `crossing-wraps.chiral` inside it, via `erase.chiral:26` and `compile-emit.chiral:17` | both imports present at those lines | agrees: the build rule is owed (§3 step 2) |
| the syscall map, `tools/syscall-map/syscall-map.py:143-155` | not in the design | a hand table: `"sock-send-fd": ["sendmsg"]` at `:152`; `docs/definitions/syscall-map.md:74` lists 44 `sendto` as `FACED` through `sock-send`, which issues `write(2)` | **constrains:** the entry becomes `["sendmsg", "sendto"]` in step 2 and the doc is regenerated with `--md`. Row 44's `sock-send` attribution is E125's and stays (§5) |
| the gate's phase, design `:530` | Phase 33, under the first-free rule at `records/author-calls.md:63` | the rule is now `records/author-calls.md:73`. `run_phase 33` is E200's `span-over.sh` (`tools/test/run-tests.sh:387`). `run_phase` lines reach 122, HEAD and working copy alike; SPECs claim 128 (E331), 129 (E334), 130 (E332, `docs/elements/specs/E332-peel-census-SPEC.md:370`), 131 (E336, `docs/elements/specs/E336-secret-stays-registers-leaves-none-SPEC.md:439`), 133 (E333) and 135 (E335 and E338 both, theirs to settle); 132 is named only by this SPEC and by E338 as this SPEC's (`docs/elements/specs/E338-socket-server-half-lowers-SPEC.md:181`, re-grepped `324cfb7b`); 21-23 stay Lane B's and 8-12 the unported old-tree phases | **constrains:** Phase 132, re-grepped at step 0 |
| the gate's form, design `:409-450` | a Phase-20-shaped shell runner (`transport.sh`) over roots under `prog/samples/` | since 2026-10-03 every gate is chirality and every gate row owes a run mutant (`records/author-calls.md:545`, `:546`, `:549`); a judge is a raw `.chiral` module holding no `extern` (`:698`), built by the promoted binary through `tools/test/judge.sh:51-58`, on E208's floor (`lib/evidence/gate-judge.chiral`), whose outcomes include `gj-ran`, `gj-signaled` and `gj-timed-out`. E240's gate is the crossing precedent: `prog/gate-open-ro.chiral`, `tools/test/open-ro.sh`, fixtures in `tools/test/samples/e240/` | **constrains:** the judgment moves into `prog/gate-send-fd.chiral`; the compile-run-judge shape is unchanged. Fixtures go under `tools/test/samples/e199/` on E240's precedent, so Phase 7 does not sweep them; the phase builds and runs them itself |
| the error trigger and the flag word, design `:424-437` | owed by the SPEC: a closed peer may raise `SIGPIPE` before `sfd-err`; three ways out, a flags argument among them | measured 2026-11-18 on this sandbox's kernel (6.12.109) with CPython's `socket.sendmsg` over a `socketpair`, the same syscall and cmsg: an fd of -1 or 999 returns `EBADF` (9) with no signal and leaves the peer's queue empty; a closed peer with flags 0 under `SIG_IGN` returns `EPIPE` (32), and under the default disposition kills the process, exit 141 (128 + `SIGPIPE`); a closed peer with `MSG_NOSIGNAL` (16384) under the default disposition returns `EPIPE` (32) and the process lives. FD-206 pins the flag's meaning and the kernel's raise only when nothing was sent (`records/findings.md:6055`) and the `EBADF` path (`:6053`) | **constrains:** with flags 0 the `sfd-err` arm `SendFdR` declares is unreachable for a vanished peer under the default disposition, the case the Wayland client meets when the compositor exits. Both flag words become `MSG_NOSIGNAL`, constants and no argument, so the element does not widen. The error rows are an unopened descriptor, `(adopt-fd -1)`, and a closed peer under the default disposition (§4 rows 3, 4). `adopt-fd` lowers to `nb-id` (`erase.chiral:166`) and runs (`tools/test/linear-mint.sh:253-262`) |
| the read side, design `:133-136` | `sock-recv` reads the payload back | measured the same way: `read(2)` on the receiving half returns the payload bytes and the kernel drops the attached descriptor without installing it; one byte with the fd then 15 bare reads back as 1 then 15, the fd's byte a read barrier (design `:298`) | **constrains:** the success row reads twice with `sock-recv` (`nb-sock-recv-t`, one `read` each): 1 byte, then 15. All sends finish before the first read in a one-process fixture, so both counts are fixed |
| when `sfd-cut` is reachable | the cut arm over a non-blocking sender, a payload over `SO_SNDBUF` and nobody reading (design `:440-445`) | FD-206: a stream send caps each buffer at half the send buffer less 64 bytes, so a payload under that is one buffer and returns whole or not at all (`records/findings.md:6053`). Under Shape D the floor crossing sends one byte, so the cut comes only from the tail: `sendto` queues up to the buffer and then returns `-EAGAIN` on a non-blocking sender, or `-EPIPE` when the peer goes between the byte and the tail. Measured 2026-11-18: 219264 bytes of a 4 MiB send queue before `EAGAIN` (design `:296`); `SO_SNDBUF` reads 212992 | **constrains:** row 6 sends 1 MiB, past the whole send buffer, with both halves `O_NONBLOCK`. The fixture learns the pair's numbers by `F_DUPFD` probing (design `:440-445`), and a wrong prediction leaves the sender blocking, which the judge reads as `gj-timed-out`: red, never a false green. A 1 MiB `Bytes` comes from `pool-read` over a fresh pool (`lib/ports/pool.port:30`) |
| **refusal, resolved:** a short `sendmsg`, design §5 Q1 (`:468`) | one `sendmsg` per call | an `AF_UNIX` stream `sendmsg` can return `0 <= r < len` with the descriptor gone (FD-206, `records/findings.md:6053`) | ⚑ *2026-11-18: this row refused Shape A and blocked step 2.* NW-01 moved the design to Shape D: the descriptor's `sendmsg` carries one byte and has no short count, and a cut tail is `sfd-cut`. Step 2 below is Shape D's |

- **Constraints carried into §3:** tag 0 of every `op-lti` split is the
  error arm; both `errno` fields are stored positive; the success row reads
  bytes, 1 then 15, there is no count to read; the wrapper closes the sender's
  descriptor once the floor crossing returns non-negative, before the tail;
  the payload pointer is taken after the wrapper's two calls; the floor
  crossing gains the empty head, `iov_len` 1 and `MSG_NOSIGNAL`; the worker's
  flags are `MSG_NOSIGNAL`; the sys-lib entries go after `:2930` and its
  closing run gains two `)`, the table row after `:47` and the manifest row
  after `:48`, each of those closing runs gaining one `)`; the header comment
  is rewritten in the same build; the gate is native at Phase 132 with
  fixtures under `tools/test/samples/e199/`.
- **Refusals:** none. Every target admits Shape D.

### Prior art

FD-206 (`records/findings.md:6049-6076`) pins the socket ABI this element
stands on: the new reference per send and the sender's descriptor left open,
the descriptors on the first buffer only, `sent ? : err`, the per-buffer cap
at half the send buffer, `unix(7)`'s one byte of real data for ancillary data
on a stream, `send(2)`'s `MSG_NOSIGNAL`, and the `EBADF` path (`:6053`,
`:6055`). It also pins libwayland at `f2ecaa61` (`:6069`):

- **libwayland**, `src/connection.c`, `wl_connection_flush`: one `sendmsg`
  under `MSG_NOSIGNAL | MSG_DONTWAIT` carrying the cmsg; on any `len >= 0` it
  closes the queued fds (`close_fds`) and advances the byte tail by `len`, so
  a later iteration resends the remainder with no control message; with 28 or
  more fds queued it sends a single byte with them.
  - This element takes `MSG_NOSIGNAL`, the single byte with the descriptor,
    the bare tail, and the close of the sender's descriptor once it has gone.
  - It leaves `MSG_DONTWAIT`. libwayland runs a non-blocking socket under its
    own poll loop and treats `EAGAIN` as "flush later"; this tree's sockets
    block, as `nb-sock-send-go-t`'s termination note assumes (`sys.chiral:945-948`),
    and `SendFdR` has no arm for "try again". A caller that makes its socket
    non-blocking meets `EAGAIN` as `sfd-err 11` before the descriptor moves
    and `sfd-cut 11` after (§4 row 6).
- **Go**, `syscall.SendmsgN` (`src/syscall/syscall_linux.go:815-829`,
  `master`, read by the design, `:360-363`), sends a dummy byte when a
  non-datagram payload is empty. This element refuses the empty send with
  `sfd-err 22` instead, so no byte the caller did not write reaches the peer.

Owed research, one `FD` row: pin Go's `syscall_linux.go:815-829`, and
`signal(7)` on when a blocking call returns `EINTR` with no handler installed
(the design's reason for leaving libwayland's `EINTR` retry, `:356-359`).
Neither is a gate's premise.

## 3. Change plan (ordered, commit-sized)

### Build order against E338 and SN3

`E338` (`sys-face/SF5`, `docs/elements/specs/E338-socket-server-half-lowers-SPEC.md`,
its §3 build order) and `shrednet/SN3` (`docs/arcs/parts/shrednet-SN3.md`,
designed) edit `sys.chiral`, the manifest, the table and `sock.port`. No def,
row or comment is edited by two of them; they share the three closing runs and
the line numbers. This plan lands cleanly in either order, on four rules:

1. **Anchors are names.** E199's insertion points are `nb-sys-send-fd-t`'s
   span; the end of `nb-sock-recv-t`'s def; `(cons nb-sock-recv-t` in
   `sys-lib`; the `nb-sock-recv` manifest row; the `"sock-recv"` table row and
   the table's header above its E261 paragraph; `SendFdR` and the comment over
   it. E338's are `nb-sock-connect-t`, `nb-sock-connect-in-t`,
   `(cons nb-sa-un-len-t`, the `nb-sys-connect` row, the `"sock-connect"` row
   and `sock.port`'s header and `AccR`. SN3's design names no insertion point;
   should its SPEC pick one of E199's, the second to land inserts directly
   after the shared anchor, which is sound because no list here is read by
   position. Line numbers here are readings at `324cfb7b`; whichever lands
   second re-reads them at step 0 and moves numbers only.
2. **Closing runs are counted on HEAD.** E199 adds two `)` to the `sys-lib`
   run, one to the manifest's and one to the table's, over whatever HEAD's run
   holds, matched `(cons` for `)` against the reader. Row order carries no
   meaning: rows are found by name (`sys.chiral:1022-1029`), and the three
   units add no shared name or syscall number (44 here; 43, 49, 50, 288 for
   E338; 47 for SN3).
3. **`sock.port`'s header is E338's.** `sock.port:3-8` calls every `*-err` arm
   a corpse, false at HEAD for `sfd-err` and false for `sfd-cut`. E338's step
   2 rewrites it to a law that leaves each sum's arms to that sum's own comment
   and names neither `SendFdR` nor `RecvFdR` (its build-order rule 3). E199
   edits `:47-52` alone, so the hunks never meet (§5).
4. **Builds are serial; gates are disjoint.** One lib-touching build in
   flight; a fixpoint reached on a base another unit has since landed on is
   re-run on HEAD. E199's fixtures call `socketpair`, `pool-create`,
   `pool-read`, `pool-close`, `sock-send-fd`, `sock-recv`, `sock-close`,
   `fcntl`, `adopt-fd` and `fd-close`; E338 changes none of those bodies, SN3
   adds a sum and an extern beside them, and every E199 mutant anchors on an
   E199 def span or table row, so neither order moves a pinned red set. SN3's
   gate sends through this crossing and so follows E199's build. Among the
   three, `syscall-map.py` is E199's alone; `docs/definitions/syscall-map.md`
   is generated from HEAD's `sys.chiral` (`tools/syscall-map/syscall-map.py:118`),
   so step 2 regenerates it on the base it lands on and never hand-merges it.
   Phase 132 is E199's, 135 E338's, and SN3 takes the first free after both.

### Step 0: re-measure (writes nothing)
- **Phase number:** grep `tools/test/run-tests.sh` (HEAD and working copy),
  `docs/elements/specs/` and `tools/test/*.sh` for `run_phase 132` and
  `Phase 132`. A claim found moves this gate to the next free number, and §4
  follows it.
- **Anchors:** `crossing-wraps.chiral` still holds no `sock-send-fd` row and
  44 routing rows; `nb-sock-send-fd` and `nb-sock-send-rest` name nothing in
  `lib/` or `prog/`; inside `nb-sys-send-fd-t`'s span `(ti-blen 22 1)` and
  `(ti-const 48 0)` each occur once; `nb-sys-send-fd` has no caller outside
  its def, `sys-lib` and the manifest; the manifest holds no row numbered 44;
  `SendFdR` has no `case` outside `prog/demo/wl-client.chiral`.
- **Other units:** record whether `E338`'s step 2 or `SN3`'s build has landed.
  For each that has, re-read every line number in §3 by its named anchor
  (the build order below); nothing else changes.
- **Base reading:** taken in step 2, not here. At HEAD `SendFdR` has two
  constructors, so step 1's fixtures refuse on their `sfd-cut` arm before any
  routing runs. Once step 2's `sock.port` edit is in the working tree and
  before its first generation, the six fixtures built by the shipped
  `bin/chirality-bin` over that `lib/` each refuse with `no emitted label for
  entry compile-main`, since the shipped binary carries the old routing table;
  record the binary's size and the blame text (it names a different extern,
  PRB-88). This is M1's red set observed on the shipped binary.
- **Size:** S.

### Step 1: the six fixtures
- **Target:** `tools/test/samples/e199/`, six roots, each
  `(import "prelude/prelude") (import "ports/ports")` and a
  `(def compile-main (=> I64 I64) …)`, every arm of every `SendFdR` case
  present (three) and discharging every live cap (the
  `prog/samples/e125_send_recv_roundtrip.prog` discipline). The 16-byte
  payload is `(str->bytes "fd-pass e199 ok!")`, compared with `str-eq` over
  `bytes->str` as `e125_send_recv_roundtrip.prog:41` does. A known
  descriptor number `n` is `(fcntl 1 0 0)` (`F_DUPFD` of stdout; `fcntl` is
  the built crossing at `lib/ports/fd.port:36`, row `crossing-wraps.chiral:54`),
  passed as `(adopt-fd n)`; exit 3 when `n < 0`.
  - `send-ok.prog`: `socketpair` → `pool-create 4096` → `sock-send-fd a
    <payload> fd` → on `sfd-ok a2`, `sock-recv b 16` → `recv-r bs1 b3` with
    `bs1` equal to `"f"` → `sock-recv b3 16` → `recv-r bs2 b4` with `bs2`
    equal to `"d-pass e199 ok!"`. Exit 42; 1 `sp-err`, 2 `sfd-err`, 3
    `sfd-cut`, 4 the first read errs or closes, 5 the first read is not
    `"f"`, 6 the second read errs or closes, 7 the second read is not the 15
    bytes. The pool closes with `pool-close 4096 pl`. Both reads request 16,
    so a payload sent whole with the descriptor, or a tail resent from byte 0,
    reads back longer.
  - `send-closes.prog`: `n` → `socketpair` → `sock-send-fd a <payload>
    (adopt-fd n)` → on `sfd-ok a2`, `(fcntl n 1 0)` (`F_GETFD`): exit 42
    when it is `-9` (the crossing closed the sender's copy), 6 when it is
    `>= 0` (leaked), 7 otherwise; 1 `sp-err`, 2 `sfd-err`, 4 `sfd-cut`.
    Nothing opens a descriptor between the send and the check, so `n` cannot
    be reused.
  - `send-badfd.prog`: `socketpair` → `sock-send-fd a <payload>
    (adopt-fd -1)` → on `sfd-err e a2 f2`, exit 42 when `e` is 9, else 2;
    `sfd-ok` exits 1, `sfd-cut` 3, `sp-err` 4. `f2` is discharged with `fd-close` (a
    `close(-1)`, harmless) and both halves with `sock-close`.
  - `send-closed.prog`: no `signal` call, the default disposition →
    `socketpair` → `sock-close b` → `pool-create 4096` → `sock-send-fd a
    <payload> fd` → `sfd-err e …` exits 42 when `e` is 32, else 2; `sfd-ok`
    exits 1, `sfd-cut` 3, `sp-err` 4. A run killed by `SIGPIPE` returns no exit code and
    is red.
  - `send-empty.prog`: `n` → `socketpair` → `sock-send-fd a (str->bytes "")
    (adopt-fd n)` → on `sfd-err e a2 f2`: exit 42 when `e` is 22 and
    `(fcntl n 1 0)` is `>= 0` (the `Fd` came back open), 2 when `e` is not
    22, 6 when `n` was closed; then `fd-close f2`. `sfd-ok` exits 1, `sfd-cut`
    4, `sp-err` 5.
  - `send-cut.prog`: `m1` = `(fcntl 1 0 0)`, `m2` = `(fcntl 1 0 0)`, both
    discharged with `fd-close (adopt-fd …)`, so `socketpair` takes `m1` and
    `m2` (design `:441-442`, measured) → `(fcntl m1 4 2048)` and `(fcntl m2 4
    2048)` (`F_SETFL` `O_NONBLOCK`, both halves, so the root need not know
    which is `a`) → `n` → `pool-create 1048576` → `pool-read pl 0 1048576` →
    `pr-r bs pl2` → `sock-send-fd a bs (adopt-fd n)` → on `sfd-cut e a2`:
    exit 42 when `e` is 11 and `(fcntl n 1 0)` is `-9`, 2 when `e` is not 11,
    6 when `n` is still open. `sfd-ok` exits 1, `sfd-err` 5, a failed
    `F_SETFL` 7, `sp-err` 4. The pool's own fd goes to `fd-close`, the pool to
    `pool-close 1048576 pl2`, both halves to `sock-close`. Nobody reads `b`,
    so the tail fills the send buffer and returns `-EAGAIN`.
  - Each header states its exit codes and why it discriminates, as
    `e127_sock_connect_err.prog:1-14` does.
- **Size:** S, ~180 lines.

### Step 2: the floor crossing, the worker, the wrapper, their rows, the sum and the comments (compiler source)
- **Target:** `lib/lowering/tal/sys.chiral`,
  `lib/lowering/tal/crossing-wraps.chiral`,
  `lib/lowering/tal/target-linux.manifest`, `lib/ports/sock.port`,
  `lib/ports/fd.port`, `prog/demo/wl-client.chiral`, and
  `tools/syscall-map/syscall-map.py` with `docs/definitions/syscall-map.md`
  regenerated, one commit.
  ⚑ *2026-11-18: read three files, the floor crossing's flag word and a
  two-arm wrapper.* Shape D adds the worker, its E76 row, the constructor,
  the second custody comment and the demo arm.
- **Change, `sys.chiral`, the floor crossing:** `nb-sys-send-fd-t`'s frame
  grows to 54 and its chain moves under an empty head:

  ```
  (def nb-sys-send-fd-t TIFn
    (ti-fn "nb-sys-send-fd" 3 54
      (t-seq (ti-blen 50 1)
      (t-seq (ti-const 51 0)
      (t-seq (ti-prim 52 (op-lei) 50 51)          ; len <= 0 ?  (true=tag0=EMPTY)
        (ti-tcase 52 false
          (cons (pair (pair 0 nil)                 ; tag0: refuse, no syscall
            (t-seq (ti-const 53 -22)               ; -EINVAL
              (ti-ret 53)))
          (cons (pair (pair 1 nil)                 ; tag1: one byte and the fd
            <the chain at :405-452, unchanged but for two lines:
             :424 (ti-blen 22 1) becomes (ti-const 22 1)       ; iov_len 1
             :450 (ti-const 48 0) becomes (ti-const 48 16384)> ; MSG_NOSIGNAL
          nil))
          none))))))
  ```

  The chain's own closing run at `:452` loses the two `)` that closed the
  `ti-fn` and the `def` and gains one for the arm's `pair`. The header
  (`:396-402`) is restated: the descriptor rides the payload's first byte,
  `iov_len` 1; flags `MSG_NOSIGNAL` (0x4000), so a vanished peer returns
  `-EPIPE` and raises no `SIGPIPE`; an empty payload returns `-EINVAL` with no
  syscall, since a zero-byte stream send carries no ancillary data
  (FD-206, `records/findings.md:6053`); returns 1 or `-errno`.
- **Change, `sys.chiral`, the worker:** after `nb-sock-recv-t` (ending
  `:1020`), a header comment and

  ```
  (def nb-sock-send-rest-t TIFn
    (ti-fn "nb-sock-send-rest" 4 13
      (t-seq (ti-const 4 0)
      (t-seq (ti-prim 5 (op-sub) 2 3)                  ; rem = len - off
      (t-seq (ti-prim 6 (op-lei) 5 4)                  ; rem <= 0 ?  (true=tag0=done)
        (ti-tcase 6 false
          (cons (pair (pair 0 nil)                      ; tag0: nothing remains
            (ti-ret 4))                                 ; 0
          (cons (pair (pair 1 nil)                      ; tag1: more to send
            (t-seq (ti-prim 7 (op-add) 1 3)             ; cur = ptr + off
            (t-seq (ti-const 8 16384)                   ; MSG_NOSIGNAL
            (t-seq (ti-sys 9 44 (cons 0 (cons 7 (cons 5 (cons 8 (cons 4 (cons 4 nil)))))))  ; sendto(fd, cur, rem, flags, NULL, 0)
            (t-seq (ti-prim 10 (op-lti) 9 4)            ; t < 0 ?  (true=tag0=ERROR)
              (ti-tcase 10 false
                (cons (pair (pair 0 nil)                ; tag0: -errno, raw
                  (ti-ret 9))
                (cons (pair (pair 1 nil)                ; tag1: advance and recurse
                  (t-seq (ti-prim 11 (op-add) 3 9)      ; off' = off + t
                  (t-seq (ti-call 12 "nb-sock-send-rest" (cons 0 (cons 1 (cons 2 (cons 11 nil)))))
                    (ti-ret 12))))
                nil))
                none))))))
          nil))
          none))))))
  ```

  The header states: r0 fd, r1 payload address, r2 length, r3 offset;
  returns 0 or `-errno`, a raw integer, so `sock-send`'s own fix can re-point
  onto it (design Q9); issues `ti-sys 44` and owes the E76 row below; the
  termination note of `:945-948`, with `-EAGAIN` named as the non-blocking
  return.
- **Change, `sys.chiral`, the wrapper:** after the worker, a header comment
  and

  ```
  (def nb-sock-send-fd-t TIFn
    (ti-fn "nb-sock-send-fd" 3 14
      (t-seq (ti-call 3 "nb-sys-send-fd" (cons 0 (cons 1 (cons 2 nil))))   ; r = 1 | -errno
      (t-seq (ti-const 4 0)
      (t-seq (ti-prim 5 (op-lti) 3 4)                  ; r < 0 ?  (true=tag0=ERROR)
        (ti-tcase 5 false
          (cons (pair (pair 0 nil)                      ; tag0: nothing queued
            (t-seq (ti-prim 6 (op-sub) 4 3)             ; errno = 0 - r
            (t-seq (ti-cona 7 1 (cons 6 (cons 0 (cons 2 nil))))   ; (sfd-err errno sock fd)  tag1
              (ti-ret 7))))
          (cons (pair (pair 1 nil)                      ; tag1: the fd and byte 0 are queued
            (t-seq (ti-call 6 "nb-sys-close" (cons 2 nil))        ; close the sender's copy
            (t-seq (ti-bptr 7 1)                        ; ptr, after both calls
            (t-seq (ti-blen 8 1)                        ; len
            (t-seq (ti-call 9 "nb-sock-send-rest" (cons 0 (cons 7 (cons 8 (cons 3 nil)))))  ; t, from off = r
            (t-seq (ti-prim 10 (op-lti) 9 4)            ; t < 0 ?  (true=tag0=CUT)
              (ti-tcase 10 false
                (cons (pair (pair 0 nil)                ; tag0: the tail failed
                  (t-seq (ti-prim 11 (op-sub) 4 9)      ; errno = 0 - t
                  (t-seq (ti-cona 12 2 (cons 11 (cons 0 nil)))   ; (sfd-cut errno sock)  tag2
                    (ti-ret 12))))
                (cons (pair (pair 1 nil)                ; tag1: the whole payload went
                  (t-seq (ti-cona 13 0 (cons 0 nil))    ; (sfd-ok sock)  tag0
                    (ti-ret 13)))
                nil))
                none)))))))
          nil))
          none))))))
  ```

  The header states: r0 sock, r1 payload cell, r2 fd; no `ti-sys`, so no E76
  row (the `:976-978` reason); `r < 0` means nothing was queued and the `Fd`
  comes back; on `r >= 0` the kernel has queued a reference for the peer and
  the wrapper closes the sender's, which is what consuming the linear `Fd`
  means (the `:1101` close precedent); the tail's failure is `sfd-cut`, with
  no `Fd`. Then `(cons nb-sock-send-rest-t` and `(cons nb-sock-send-fd-t`
  after `:2930`, and two `)` added to `:2942`.
- **Change, `target-linux.manifest`:** after `:48`,
  `(cons (sys-row "nb-sock-send-rest"     44)   ; E199: fd-pass tail, sendto MSG_NOSIGNAL`,
  and one `)` added to `:72`.
- **Change, `crossing-wraps.chiral`:** after `:47`,
  `(cons (pair "sock-send-fd"  "nb-sock-send-fd")  ; E199  fd on one byte, tail bare, 3-way`,
  and one `)` added to `:67`. Lines `:1-10` rewritten to the live shape:
  erase routes each crossing to its entry (the E261 paragraph already at
  `:12-19` stays); `sys-bindings` is derived from this table at
  `lib/lowering/tal/sys-linkage.chiral:87-93`, so a row added here owes no
  second edit; the erase image imports `tal-ssa` and so cannot import
  `sys-linkage`, which is why the table is a prelude-only leaf. No mention of
  `native.py` or the Python tests. Closes PRB-87.
- **Change, `sock.port:47-52`:** the comment restated and the constructor
  appended:

  ```
  ; fd-passing (E30, E199): the descriptor rides the payload's first byte. On
  ; sfd-ok and sfd-cut the peer holds a copy and the crossing has closed the
  ; sender's, so the Fd is consumed. sfd-cut is a tail that failed after the
  ; descriptor moved: the stream's framing is lost, so close the Sock. On
  ; sfd-err nothing was queued: the Sock AND the Fd come back, and a retry
  ; sends the descriptor once. An empty payload is sfd-err 22 (EINVAL).
  (data SendFdR ()
    (sfd-ok  (1 s Sock))
    (sfd-err (errno I64) (1 s Sock) (1 f Fd))
    (sfd-cut (errno I64) (1 s Sock)))
  ```
- **Change, `fd.port:18-21`:** restated: a pool kept local discharges its fd
  here; sending it with `sock-send-fd` discharges it too, since on `sfd-ok`
  and `sfd-cut` the peer holds a copy and the crossing closes the sender's,
  and on `sfd-err` the `Fd` comes back and is still the caller's to close;
  either way the linear `Fd` is consumed exactly once.
- **Change, `prog/demo/wl-client.chiral:202-207`:** a third arm,
  `((sfd-cut errno wl6) (do (sock-close wl6) (pool-close 16384 pl) (halt WlUp
  "wayland: pool fd-passing cut")))`, beside the `sfd-err` arm, which keeps
  its `fd-close`.
- **Change, `tools/syscall-map/syscall-map.py:152`:** `"sock-send-fd":
  ["sendmsg", "sendto"]`; `docs/definitions/syscall-map.md` regenerated with
  `--md`.
- **Build rule:** `sys.chiral`, `crossing-wraps.chiral` and the manifest sit
  in `prog/compiler.prog`'s closure and the two ports are under `lib/`, so
  `build-new → test → promote` per `docs/definitions/working-discipline.md:15-49`:
  generations from one blob until two consecutive are byte-identical, each
  under `ulimit -s unlimited`, a non-empty check before each `cmp`, stop at
  `C4`. The edit changes the routing table and adds library functions the
  emitter links, so the first agreement may land at `C2 == C3` (`:35-40`).
  Each generation runs through `tools/contain/contain.sh` at its 3072 MB
  default. One lib-touching build in flight across the tree at a time; a build
  on an older base is re-run on HEAD before it lands.
- **Base reading, before `C1`:** step 0's, over the edited `lib/` with the
  shipped binary.
- **Land checks, same commit:** the six fixtures of step 1 built by `C(n)`
  and run by hand: 42 each; Phase 5 (`syscall-manifest.sh`) and Phase 37
  (`extern-honesty.sh`) green; `prog/demo/wl-client.chiral` resolved under
  `lib:prog` with a stub `compile-main` that calls into it no longer refuses
  on `sock-send-fd` or on a missing `sfd-cut` arm (recorded, not gated:
  `env-open` and others still refuse there, PRB-89).
- **Size:** M, ~110 lines of `lib/` and `prog/demo/` plus the fixpoint.

### Step 3: the gate, Phase 132 (a later commit)
- **Target:** `prog/gate-send-fd.chiral` (the judge, entry
  `gate-send-fd-main`), `tools/test/send-fd.sh` (the front end), one
  `run_phase 132 "sock-send-fd lowers and runs (E199)" send-fd.sh` line in
  `tools/test/run-tests.sh`.
- **Change:** the front end copies `open-ro.sh`'s shape
  (`tools/test/open-ro.sh:33-148`): resolve each fixture under `lib:prog`,
  build it with `$CC`, build each mutant compiler over a scratch `lib/` with
  the def-span-anchored `edit_def` or `drop_line` (refused unless one line
  changed), rebuild the fixtures with it, then hand the judge its inputs on
  stdin as lines and run it last. The judge runs each fixture ELF through
  `gj-run` under its deadline and reads `gj-ran (ob-exit 42)` for rows 1 to
  6; a `gj-signaled` outcome is red and names its signal; a `gj-timed-out`
  outcome is red and says the send blocked; a fixture with no ELF is compiled
  once by the judge to show why. Header lists rows and mutants as
  `prog/gate-open-ro.chiral:1-41` does. The judge declares no `extern` and no
  `porttype` (`records/author-calls.md:698`).
- `tools/test/run-tests.sh` carries another lane's uncommitted hunks today.
  The `run_phase` line lands on HEAD's copy (a worktree, or `git apply
  --cached` of the one hunk), never by sweeping theirs.
- **Size:** M, ~320 lines of judge, ~170 of front end, 1 suite line.

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]]: build-new, test, promote, generations from the same
> blob until two consecutive agree, a non-empty check before every `cmp`, a stop
> at `C4`. A comment-only edit counts. Step 3's judge is under `prog/` outside
> `prog/compiler.prog`'s closure and is built by `judge_build`; it moves no
> promoted binary.

## 4. Conformance gate

- **Baseline:** no fixture calls `sock-send-fd`; the shipped compiler refuses
  any root that does (step 2 records the text, step 0's base reading). No phase observes the
  crossing.
- **Expected:** the judge's rows hold.

| row | observes | expected |
|---|---|---|
| 1 | `send-ok`: the descriptor with a live memfd and 16 bytes over a `socketpair`, read back by two `sock-recv`s | exit 42: `sfd-ok`; the first read is the 1 byte the descriptor rode, the second the 15 the tail sent, byte-identical |
| 2 | `send-closes`: the sender's descriptor after `sfd-ok` | exit 42: `F_GETFD` on it returns `-EBADF`, the crossing closed it |
| 3 | `send-badfd`: the descriptor is `(adopt-fd -1)` | exit 42: `sfd-err` with `errno` 9 (`EBADF`), both caps returned and discharged |
| 4 | `send-closed`: peer closed, default `SIGPIPE` disposition | exit 42: `sfd-err` with `errno` 32 (`EPIPE`), the process lives |
| 5 | `send-empty`: an empty payload | exit 42: `sfd-err` with `errno` 22 (`EINVAL`), the returned `Fd` still open |
| 6 | `send-cut`: 1 MiB from a non-blocking half, nobody reading | exit 42: `sfd-cut` with `errno` 11 (`EAGAIN`), the sender's descriptor closed |
| M0 | each mutant below handed in once | ten `mut` lines |

- **Mutants, each run** (all ten expensive, a compiler build each,
  `records/author-calls.md:549`):
  ⚑ *2026-11-18: read rows 1 to 4 and M1 to M5 over Shape A.* Rows 5 and 6
  and M6 to M10 are Shape D's; M3's and M5's red sets widen.

| mutant | edit, in a scratch `lib/` | pinned red set |
|---|---|---|
| M1 | the `"sock-send-fd"` row deleted from `crossing-wraps.chiral` (`drop_line`) | [1 2 3 4 5 6]: no fixture builds, the shipped refusal |
| M2 | inside `nb-sock-send-fd-t`, `(ti-prim 5 (op-lti) 3 4)` made `(ti-prim 5 (op-lti) 4 3)` | [1 2 3 4 5 6]: a queued descriptor reads as `sfd-err`; a refusal closes the descriptor and runs the tail from a negative offset, `sfd-ok` or `sfd-cut` |
| M3 | inside `nb-sock-send-fd-t`, `(ti-prim 6 (op-sub) 4 3)` made `(ti-prim 6 (op-sub) 3 4)` | [3 4 5]: `errno` reads -9, -32, -22 |
| M4 | inside `nb-sys-send-fd-t`, `(ti-const 48 16384)` made `(ti-const 48 0)` | [4]: the closed-peer send dies by signal 13 before any arm runs |
| M5 | inside `nb-sock-send-fd-t`, `(ti-call 6 "nb-sys-close" (cons 2 nil))` made `(ti-const 6 0)` | [2 6]: `F_GETFD` finds the descriptor open after `sfd-ok` and after `sfd-cut`, exit 6 |
| M6 | inside `nb-sys-send-fd-t`, `(ti-const 22 1)` made `(ti-blen 22 1)` | [1]: the descriptor rides all 16 bytes and the first read returns 16, exit 5; row 6 still cuts in the tail |
| M7 | inside `nb-sys-send-fd-t`, `(ti-prim 52 (op-lei) 50 51)` made `(ti-prim 52 (op-lti) 50 51)` | [5]: the empty payload's send goes out with the descriptor and one byte read past the empty cell, and reads as `sfd-ok`, exit 1 |
| M8 | inside `nb-sock-send-fd-t`, `(ti-prim 11 (op-sub) 4 9)` made `(ti-prim 11 (op-sub) 9 4)` | [6]: the cut's `errno` reads -11, exit 2 |
| M9 | inside `nb-sock-send-fd-t`, `(cons 0 (cons 7 (cons 8 (cons 3 nil))))` made `(cons 0 (cons 7 (cons 8 (cons 4 nil))))` | [1]: the tail starts at byte 0 and the second read returns 16, exit 7 |
| M10 | inside `nb-sock-send-rest-t`, `(ti-prim 11 (op-add) 3 9)` made `(ti-prim 11 (op-add) 3 4)` | [1 2]: the offset never advances, the blocking tail fills the buffer and the run is `gj-timed-out`; row 6's non-blocking tail still ends in `EAGAIN` |

- **Census rule:** the gate holds no count;
  `docs/decisions/decision-census-gates.md` does not reach it.
- **Named phase:** Phase 132, `send-fd.sh`. Run standalone through
  `tools/contain/contain.sh -- bash tools/test/send-fd.sh`.
- **Stated bound:** the gate shows the crossing lowers, runs, reports each of
  the three arms correctly, moves its payload with the descriptor on the
  first byte, closes the sender's copy on both arms where it moved, refuses an
  empty payload, and survives a vanished peer on the descriptor's send. It
  does not show the descriptor arrived: nothing in the tree receives one
  (design `:133-142`). It does not reach a peer that vanishes between the
  byte and the tail, the case the tail's `MSG_NOSIGNAL` serves: a
  one-process fixture has no second process (design `:446-450`), so the
  worker's flag word carries no mutant. `shrednet/SN5`'s two-process gate is
  where it becomes observable.
- **Done when:** this SPEC passes SPEC audit, step 2 lands at a named
  fixpoint with its land checks green, and step 3 lands Phase 132 with rows 1
  to 6 green and M1 to M10 each run on their pinned red sets.

## 5. Residue and links

- **Resolved, the short `sendmsg`.** ⚑ *2026-11-18: this block read the tail
  and the arm as blocking questions owed to `revisit` on
  `native-window/W5`.* NW-01 (`records/native-window.md`) settled both: the
  tail is `nb-sock-send-rest` over `sendto` under `MSG_NOSIGNAL`, and the arm
  is `sfd-cut` at tag 2 with the sender's copy closed.
- **Design residue, closed:** the design's Q6 row (`:473`) read Shape A's
  *"No"* to an E76 row of its own; `345074a5` set it to Shape D's
  `nb-sock-send-rest -> 44`, the row this SPEC plans (NW-02).
- **`sock.port`'s header until E338 lands:** `lib/ports/sock.port:3-8` says
  every `*-err` arm drops its operand and only success and `recv-closed`
  thread a live socket. `sfd-err` already returns both caps, and `sfd-cut`
  returns the `Sock`. E338's step 2 owns the rewrite (§3 build order, rule
  3); E199 leaves those lines to it.
- **Deliberately unbuilt:**
  - `sock-send`'s own `SIGPIPE`: `nb-sock-send-go-t` writes with `write(2)`
    (`sys.chiral:960`), which takes no flags, so a client that loses its peer
    still dies on its next `sock-send`. `prog/demo/wl-client.chiral` sends every
    other request that way. E199 leaves `sock-send` to E125's crossing: once
    `nb-sock-send-rest` lands, the fix re-points `nb-sock-send` onto it and
    retires `nb-sock-send-go`'s E76 row (`target-linux.manifest:47`), with no
    new floor crossing (design Q9 `:476`). `docs/definitions/syscall-map.md:74`
    attributes 44 to `sock-send` through the hand map and goes true when that
    fix lands. PRB-229 (`records/lenses/problems.md:2996`) holds it, owner
    `sys-face/SF15`.
  - the server half, `sock-listen`, `sock-accept` and a `bind` extern: owner
    `sys-face/SF5` (`docs/arcs/sys-face-arc.md:182`). The design's proposed
    `native-window/W7` (`:195`) was never opened, and SF5's row names it.
    GAP-36 (`records/lenses/gaps.md:503`) still names `native-protocol` for
    listen and accept.
  - receiving a descriptor: owner `shrednet/SN3`
    (`docs/arcs/shrednet-arc.md:171`), `sock-recv-fd` over `recvmsg(2)`,
    which leaves the send half to E199. The `st_ino` round trip of
    `docs/examples/E30-fd-passing.md:207-209` becomes reachable when SN3
    builds; `shrednet/SN5` is the two-process gate over both halves. SN3's
    row stands where the design's owed `GAP-` row (`:196`) would have.
  - the skip-chain blame naming the wrong crossing: PRB-88, owner
    `enforcement/N1`; erase's refusal record: PRB-219, owner
    `baseline-alignment/AL12`.
  - a gate over `prog/demo/`: `native-window/W6`.
- **Records the land moves:** PRB-71 closes (owner `native-window/W5`,
  `records/lenses/problems.md:997`); PRB-87 closes with step 2's header;
  PRB-136's thirteen unrouted port externs become twelve (owner
  `enforcement/N71`); GAP-36's sixteen become fifteen. E30's floor crossing
  changes behaviour (flags `MSG_NOSIGNAL`, `iov_len` 1, an empty payload
  refused); its example at `docs/examples/E30-fd-passing.md:151` and `:179`
  reads flags 0 and the whole payload, and is owed a `doc-audit`. The `FD`
  row owed in §2 goes through `research`.
- **Follow-on:** the build, from step 0; `native-window/W6`; W1 to W4 ride
  this crossing.
- **Related:** [[arcs/native-window-arc]] requirement 1, [[goals/native-stack]]
  condition 2, [[arcs/parts/native-window-W5]],
  `docs/examples/E30-fd-passing.md`, `docs/examples/E125-sock-use.md`,
  `docs/examples/E126-socketpair.md`,
  `docs/elements/specs/E240-read-only-open-declared-floor-SPEC.md` (the
  native crossing gate this one copies), [[banks/port]],
  [[banks/capability]].
