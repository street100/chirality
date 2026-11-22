---
element: E339
slug: sock-recv-fd-lowers-one
title: "`sock-recv-fd` lowers: one `recvmsg` (47) with a 24-byte `SCM_RIGHTS` control and `MSG_CMSG_CLOEXEC`, decoded into `RecvFdR` (`rfd-r` …"
design: arcs/parts/shrednet-SN3.md
status: audited
updated: 2026-11-18
---

# E339 SPEC: `sock-recv-fd` lowers: one `recvmsg` (47) with a 24-byte `SCM_RIGHTS` control and `MSG_CMSG_CLOEXEC`, decoded into `RecvFdR` (`rfd-r` …

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/shrednet-SN3.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

## 1. Deliverable

- **After this runs:** a program calling `sock-recv-fd` compiles, emits and
  runs: one `recvmsg` (47) under `MSG_CMSG_CLOEXEC` into a fresh n-byte cell
  and a 24-byte control, decoded into a five-arm `RecvFdR` that returns the
  `Sock` on every arm: `rfd-r` (the bytes and exactly one close-on-exec `Fd`),
  `rfd-bare` (bytes, no descriptor), `rfd-closed`, `rfd-refused` (the bytes
  kept, every installed `SCM_RIGHTS` descriptor closed) and `rfd-err` (the
  positive errno). A native judge in Phase 136 runs it over `E199`'s sender,
  with nine mutants.
- **Chosen shape:** Shape A with the 24-byte buffer (design §5,
  `docs/arcs/parts/shrednet-SN3.md:271-278`): a floor helper
  `nb-sys-recvmsg` owning the one `ti-sys 47`, a wrapper `nb-sock-recv-fd` that
  builds the cells and decodes, tags in declaration order `rfd-r` 0 to
  `rfd-err` 4 (`:198-205`), `MSG_CTRUNC` tested as the bit of value 8 (K9,
  `:225`), k read from `cmsg_len` only off an `SCM_RIGHTS` header and 0 when
  `msg_controllen` comes back 0 (`:211-214`), the close path two straight-line
  closes (`:230-234`). One element (`:369-373`).
- **Non-goals:** no flags argument; no descriptor queue (Shape B); no
  non-blocking receive or readiness (`shrednet/SN7`, question 10); no check of
  the received descriptor's kind, size or seals (`shrednet/SN4`, question 11);
  no `setsockopt` crossing, so no foreign control is staged; no change to
  `E199`'s crossing, to `sock-recv` (`RecvR`'s `recv-err` stays PRB-228's) or
  to `sock.port`'s header; no gate over two processes here (`E357`'s bus pair, rows B1 to B5).

## 2. What the code forces

Re-read 2026-11-18 at `10971c82`; re-checked by the SPEC audit at `89dcdbda`,
where `lib/`, `prog/` and `tools/` are unchanged since `10971c82` but for
`tools/test/run-tests.sh`'s working copy. `E199` and `E338` are unbuilt at this
HEAD, and both SPECs are audited (`E199` at `43a8a3cb`, re-lined at `8b638c16`);
rows that lean on their landed text cite their SPECs by section, since their
line numbers move when they land.

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| the floor helper, on `nb-sys-fcntl-t` (`lib/lowering/tal/sys.chiral:214-217`) | `nb-sys-recvmsg (fd, msghdr-ptr, flags) -> r`, one `ti-sys 47` (`:207-208`) | a 3-argument value-in, rax-out `ti-sys` body is built there and in `nb-sys-connect-t` (`:1041-1044`) | agrees |
| pointers across a `ti-call` | the wrapper takes each cell's `ti-bptr` and calls the helper (`:208-211`) | `nb-sys-exec-elf-t` takes its `ti-bptr`s in the driver and `ti-call`s `nb-sys-execveat` (`sys.chiral:277-301`), *"the nb-sys-send-fd-t precedent: assembly and syscall share one frame"* (`:271-272`); `nb-sock-connect-t` hands a `ti-bptr`'d address to `nb-sys-connect` (`:1093-1096`) | agrees: every cell stays live in the wrapper's frame across the call |
| the cells' contents | not in the design | *"ti-bnew does not zero its payload"* (`lib/lowering/tal/bytes.chiral:772`); `nb-sys-openat2-t` writes every word of its struct for that reason (`sys.chiral:649-651`) | **constrains:** the wrapper writes every word of the iovec and the msghdr, and zeroes the control's 24 bytes before the call, so a decode that reads the control off a mutant reads zeros. It reads the control only when `msg_controllen` comes back nonzero, the case where the kernel wrote a header (design `:99-105`) |
| the out-cell readers, `nb-unpack32` and `nb-get-u64` (`bytes.chiral:225-244`, `:483-524`) | readers for the returned words (`:64`) | `nb-unpack32 (cell, off)` reads four bytes unsigned; `nb-get-u64` is declared with arity 3 and every caller passes two, `(cell, off)` (`sys.chiral:1232`, `:1234`, `:1291`) | agrees: `msg_flags` and the fds through `nb-unpack32`, `msg_controllen` and `cmsg_len` through `nb-get-u64` with two arguments |
| the bit test | `MSG_CTRUNC` tested alone (K9) | `op-band` is a prelude op (`lib/prelude/prelude.chiral:38`) used in a TAL body at `sys.chiral:194` | agrees |
| the decode's arms | the wrapper about 80 lines, `nb-sock-recv-t`'s two levels grown to four (`:227-229`) | a `ti-tcase` arm has no join: every arm runs to its own `ti-ret` (`nb-sock-recv-t`, `sys.chiral:993-1020`; `nb-sys-socketpair-t`, `:908-933`). The refused arm is reached from four conditions, so written inline it is written four times | **constrains:** the decode is factored into three pure helpers, `nb-rfd-count` (k), `nb-rfd-class` (the arm's tag) and `nb-rfd-drop` (the closes), each issuing no `ti-sys` and owing no E76 row (the `:1022-1029` reason). The wrapper writes the refused arm once. The design costed two TAL functions; this is five, the same decode |
| the truncation of the data cell, `nb-sock-recv-t` (`:1009-1011`) | the data truncated to r | `ti-bnew` of r then `nb-copy`; `nb-copy` with a count of 0 returns its destination (`bytes.chiral:60-64`) | agrees: one copy serves r = 0 (the refused and closed arms) and r > 0 |
| the sum, `lib/ports/sock.port:47-52` | `RecvFdR` after `SendFdR` as `E199` leaves it, with `sfd-cut` (`:394`) | `SendFdR` holds two arms at this HEAD; `E199`'s §3 step 2 appends `sfd-cut` and restates the comment. Five constructors, each with a field: `dc-cell` (`lib/lowering/tal/erase.chiral:98`) | agrees: `RecvFdR` and its comment go after `SendFdR`'s last constructor |
| the extern, `sock.port:68-69` | `(=> (1 s Sock) (refine I64 (> 0)) RecvFdR)` after `sock-send-fd` | `sock-send-fd` at `:68`, `sock-recv` at `:69` with the same refined count | agrees: one line after `:68` |
| the header, `sock.port:3-8` | `rfd-err` and `rfd-refused` named in the header's list of error arms (`:394`) | `E338`'s SPEC rewrites the header to name no sum's arms (its build-order rule 3, `docs/elements/specs/E338-socket-server-half-lowers-SPEC.md:169-173`), *"true … with `RecvFdR` absent or present, so neither E199's amendment nor SN3 owes it an edit"* | **constrains:** no header edit. `RecvFdR`'s own comment states which arms return what. If `E338` has not landed at step 0, the header still goes untouched: its old text is false for `sfd-err` already, and `E338` replaces it |
| the dependency note, `sock.port:10-11` | `sock-recv-fd` beside `sock-send-fd` | *"sock-send-fd moves a descriptor across the wire"* | agrees: reworded to name both |
| `sys-lib`, `sys.chiral:2907-2942` | two entries | `(cons nb-sock-recv-t` at `:2930`; `E199` inserts its two after it (its SPEC §3 step 2) | **constrains:** five entries after `E199`'s `(cons nb-sock-send-fd-t`; the closing run gains five `)`, counted on HEAD |
| the E76 permit, `lib/lowering/tal/target-linux.manifest:20-72` | `nb-sys-recvmsg -> 47` | no row for 47; `nb-sock-recv` at `:48`; `E199` adds `nb-sock-send-rest 44` after it. `recvmsg` is 47 at `LXSYSTBL64:59` and `docs/examples/refs/ref-fdpass.md:14` | agrees: one row after `E199`'s `nb-sock-send-rest` row, the closing run gaining one `)`. H7 refuses an unregistered `ti-sys` (`tools/test/syscall-manifest.sh:13-16`) |
| the table, `lib/lowering/tal/crossing-wraps.chiral:22-67` | one row naming the wrapper | `"sock-recv"` at `:47`; `E199`'s `"sock-send-fd"` row goes after it | agrees: one row after `E199`'s, the closing run at `:67` gaining one `)` |
| the entry stub, `lib/lowering/tal/sys-linkage.chiral:95-106` | not in the design | `cw-entry-fn` forwards k parameters, k from the first call's argument count (`lib/lowering/compile-emit.chiral:233-240`) | agrees: k = 2, `(sock, n)`, the extern's order |
| extern honesty, `lib/module/loader.chiral:472-474` (E204); H8, `compile-emit.chiral:262-274` | not in the design | E204 refuses a `->` spine on a routed name; H8 drops a port with no row | agrees: the extern is `=>`; the row lets a root's call reach its entry |
| the hand map, `tools/syscall-map/syscall-map.py:143-155` | `"sock-recv-fd": ["recvmsg"]` | `"sock-send-fd": ["sendmsg"]` shares line 152 with `"poll2"`, and `E199` edits that line | **constrains:** the entry goes on a line of its own after it, so neither element edits the other's text; `docs/definitions/syscall-map.md:77` (47, `-`) reads the crossing after `--md` |
| the sender | `E199`'s built crossing (`:287-288`) | `sock-send-fd` has no row and no wrapper at this HEAD | **constrains:** a hard predecessor, `E199`'s step 2 and nothing else of it. The gate leans on four things that step lands: the crossing and its row (every fd-sending row), `iov_len` 1 (OK's one byte and MERGED's five), the close of the sender's copy on `sfd-ok` (every slot prediction), and `SendFdR`'s `sfd-cut` (every fixture's case); the staged senders lean on `nb-sys-send-fd-t`'s landed body. `E199`'s Phase 132 is not a predecessor. Step 0 refuses to start until step 2 has landed |
| the staged senders, design `:302-306` | a mutant compiler whose `nb-sys-send-fd-t` writes the fd twice (`cmsg_len` 24) or three times into a 32-byte control (`cmsg_len` 28) | `edit_def` in `tools/test/open-ro.sh:57-81` refuses unless the needle occurs once in the def's span and exactly one line changed | **constrains:** each staged sender is a sequence of `edit_def` calls, each one line: the extra stores ride the fd store's line as further `t-seq`s, and their closing parens ride the `(ti-ret 49)` line (§3 step 3). A staged sender is the fixture's peer, so it is not counted among the mutants, and a wrong stage reads red (a receive that is not `rfd-refused`), never green |
| one descriptor repeated | two or three fds sent (K1, K2) | measured 2026-11-18, CPython `socket.recvmsg(16, 24, MSG_CMSG_CLOEXEC)` over a `socketpair`, kernel 6.12.109: the same memfd sent twice installs two slots with `MSG_CTRUNC` clear and `cmsg_len` 24; thrice, two slots with `MSG_CTRUNC` set; each slot reads `FD_CLOEXEC` 1 | agrees: the staged senders repeat the one descriptor `E199` already writes |
| the bit's mutant | the design's rows: refused-two and refused-three (`:302-306`) | refused-three is refused by the bit and by the count alike (k = 2, K2), so no design row turns red when the bit test goes. Measured 2026-11-18 the same way: two fds sent to a receiver with one free slot install one, `MSG_CTRUNC` set, `cmsg_len` 20, the case the design reads from `LXSCMC:347-351`, `:371` (design `:106-109`) and names unstaged (`:358`) | **constrains:** a row FULL, `E199`'s sender staged to two fds and a receiver run under `ulimit -n` with one slot free: k = 1, the count passes, the bit refuses. It carries the bit's mutant (§4 M7) |
| the error row, design `:300-301` (K11) | data sent, the peer closed unread, receive | measured 2026-11-18: `a` sends, `b` closes unread, `a`'s `recvmsg` is errno 104; with `b` the sender, `a` reads the bytes | **constrains:** the fixture sends on the half it then receives on |
| the echo, K9 | `msg_flags` carries `0x40000000` on every return | re-measured 2026-11-18 on a bare receive: `msg_flags` 1073741824 | agrees: the whole-compare mutant (M3) reads every non-error arm refused |
| slot prediction, design `:280-287` (K13) | each fixture checks the slot it predicts is free first | `F_DUPFD` of stdout, `(fcntl 1 0 0)`, returns the lowest free number, closed through `(fd-close (adopt-fd …))` (`E199` SPEC §3 step 1; `E338` SPEC §2, the close-on-exec row); `E199` closes the sender's copy on `sfd-ok` (its §1) | **constrains:** each fixture probes before it opens anything predicted, and reads `F_GETFD` -9 on every predicted slot before the receive |
| the gate's phase | the next free after `E199` 132 and `E338` 133 (`:399`) | `run_phase` lines reach 122 at HEAD and in the working copy; SPECs claim through 135: 132 `E199`, 133 `E333`, 134 `E335` (`docs/elements/specs/E335-raw-shape-SPEC.md:76`, `:336`, moved there from 135 during this run), 135 `E338` (its SPEC `:67`). This SPEC claimed 136 at `ee3188b8` (22:30), when no file under `docs/`, `records/`, `.planning/`, `tools/` or `prog/` named it. The audit's re-grep at `89dcdbda`, working tree included, finds one later claim: `docs/elements/specs/E340-hashed-keyed-map-with-seat-SPEC.md:29`, `:257`, untracked, written after that commit (22:31), whose own step 0 re-greps 136 (`:158`) | **constrains:** Phase 136, the earlier claim; `E340`'s step 0 meets this committed claim and moves. Re-grepped at step 0 by the rule there |
| the gate's form | native, on `E199`'s SPEC form (`:280-281`) | a judge is a raw `.chiral` module with no `extern` (`records/author-calls.md:698`), built by `tools/test/judge.sh:51-58` on `lib/evidence/gate-judge.chiral`, whose `gj-run` and `gj-run-argv` (`:165-170`) run an ELF or an argv; `E338`'s FULL-shaped row runs `/bin/sh -c '… ulimit -n 5 && exec "$0"'` (its §3 step 3) | agrees: judge `prog/gate-recv-fd.chiral`, front end `tools/test/recv-fd.sh`, fixtures under `tools/test/samples/e339/` (Phase 7 does not sweep them) |

- **Constraints carried into §3:** the control zeroed and every msghdr and
  iovec word written; the control read only off a nonzero returned
  `msg_controllen`; three pure helpers and the refused arm written once; no
  `sock.port` header edit; the hand-map entry on its own line; `E199` landed
  first; each insertion point named and each closing run counted on HEAD;
  staged senders as one-line `edit_def` sequences; row FULL; the error row's
  direction; slot probes before the receive; Phase 136.
- **Refusals:** none. Every target admits Shape A.

### Prior art

FD-206 (`records/findings.md:6049-6076`) pins the receive ABI: the control's
capacity (`LXSCMC:327`), truncation only at `LXSCMC:371`, `MSG_CMSG_CLOEXEC`
(`LXRECV2:95`, `LXSCMC:334`) and its echo (`LXRECV2:390`, `:419`), and the
stream barrier (`LXUNIX7:541`, `:561`; `LXAFUNIXC:2944`). It pins libwayland
at `f2ecaa61`: `wl_os_recvmsg_cloexec` passes `MSG_CMSG_CLOEXEC` on every
receive (`WLOSC:224`), `wl_connection_read` takes up to 28 fds into a ring
apart from the bytes (`WLCONNC:414-444`), skips a foreign control
(`WLCONNC:422-424`) and never reads `MSG_CTRUNC`. This element takes the flag
on every receive and departs from the rest on purpose, by the design's call:
one fd per receive, the bit read, a foreign control refused. `grep` of
`records/findings.md` for `recvmsg`, `SCM_RIGHTS` and `MSG_CTRUNC` finds FD-206
alone. No new source is owed by this SPEC; the design's owed pins, `fs/file.c`'s
lowest-free-slot rule and the errno values, stay the orchestrator's (design
`:421-424`), and the gate checks each predicted slot free rather than resting on
the rule.

## 3. Change plan (ordered, commit-sized)

### Build order against E199 and E338

| file | E339 | E199 (Shape D) | E338 |
|---|---|---|---|
| `lib/lowering/tal/sys.chiral` | five defs after `nb-sock-send-fd-t`; five `sys-lib` entries after `(cons nb-sock-send-fd-t` | `nb-sys-send-fd-t`'s head, `iov_len` and flags; `nb-sock-send-rest-t` and `nb-sock-send-fd-t` after `nb-sock-recv-t`; two entries after `(cons nb-sock-recv-t` | six defs after `nb-sock-connect-in-t`; `nb-sock-connect-t` wrapped; the comment above `nb-sa-un-pack-t`; six entries after `(cons nb-sa-un-len-t` |
| `lib/lowering/tal/target-linux.manifest` | `nb-sys-recvmsg` 47 after the `nb-sock-send-rest` row | `nb-sock-send-rest` 44 after the `nb-sock-recv` row | 49, 50, 288 after the `nb-sys-connect` row |
| `lib/lowering/tal/crossing-wraps.chiral` | one row after `"sock-send-fd"` | one row after `"sock-recv"`; the header `:1-10` | two rows after `"sock-connect"` |
| `lib/ports/sock.port` | `RecvFdR` and its comment after `SendFdR`; the extern after `sock-send-fd`; the note at `:10-11` | `SendFdR`'s comment and `sfd-cut` | the header `:3-8`; `acc-err` |
| `tools/syscall-map/syscall-map.py`, `docs/definitions/syscall-map.md` | one new line after the `"sock-send-fd":` line; regenerated | that line's entry; regenerated | none |

No def, row, line or comment is edited by two of them. The rules, `E338`'s
five carried:

1. **Anchors are names.** Every insertion point in step 2 is a named def,
   entry, row or line; a line number is the reading at `10971c82`. Step 0
   re-reads each anchor on HEAD and moves line numbers only. The four anchors
   shared with `E199` are the def, entry, row and table row `E199` adds, so
   E339 is the second to land by construction and inserts directly after them,
   as `E199`'s rule 1 provides. `E338`'s table describes SN3 by the design's
   two defs and two entries; the five here touch no anchor of `E338`'s.
2. **Closing runs are counted on HEAD.** `sys-lib` gains five `)`, the
   manifest list one, the table one, over whatever HEAD's runs hold, matched
   `(cons` for `)` against the reader. Rows are found by name (`sys-check`'s
   `row-find`); no two units add the same name or number.
3. **The `sock.port` header names no other unit's arm.** E339 edits no line
   of `:3-8`; `RecvFdR`'s custody lives in its own comment.
4. **Builds are serial.** One lib-touching build in flight across the tree;
   a fixpoint reached on a base another unit has since landed on is re-run on
   HEAD before it lands. `E199` lands before E339 starts; `E338` may land on
   either side.
5. **The gate reads `E199`'s crossing and not `E338`'s.** E339's fixtures call
   `socketpair`, `pool-create`, `pool-write`, `pool-close`, `sock-send`,
   `sock-send-fd`, `sock-recv-fd`, `sock-close`, `fcntl`, `read`, `adopt-fd`
   and `fd-close`. `E338` changes none of them, so its landing moves no pinned
   red set. Every mutant is anchored on an E339 def span or row; the staged
   senders are anchored on `nb-sys-send-fd-t` as `E199` leaves it. The other
   way, E339 adds a sum, an extern, five defs and three rows and edits no body
   that `E199`'s or `E338`'s fixtures call, so its landing moves neither's red
   sets.

### Step 0: re-measure (writes nothing)
- **Predecessor:** `E199`'s step 2 has landed: `crossing-wraps.chiral` holds a
  `"sock-send-fd"` row, `sys.chiral` holds `nb-sock-send-fd-t` and
  `nb-sock-send-rest-t`, the manifest holds `nb-sock-send-rest` 44,
  `SendFdR` holds `sfd-cut`, `nb-sock-send-fd-t` calls `nb-sys-close` on its
  non-negative arm, and `nb-sys-send-fd-t`'s span holds
  `(t-seq (ti-const 22 1)`, the one-byte `iov_len` that OK's and MERGED's
  byte counts read. Otherwise stop and report. `E199`'s step 3 need not have
  landed.
- **Staged-sender anchors:** inside `nb-sys-send-fd-t`'s span, each of
  `(ti-fn "nb-sys-send-fd" 3 54`, `(t-seq (ti-const 3 24)`,
  `(t-seq (ti-const 6 20)`,
  `(t-seq (ti-call 15 "nb-put-u32" (cons 13 (cons 14 (cons 2 nil))))`,
  `(t-seq (ti-const 42 24)` and `(ti-ret 49)` occurs once, the frame reads 54
  and registers 54 to 57 are unused. A different landed body re-derives step
  3's stage edits from it by the same rule (the extra stores on the fd store's
  line, the closes on the return's line) and records the change here.
- **Phase number:** grep `tools/test/run-tests.sh` (HEAD and working copy),
  `docs/`, `records/`, `.planning/`, `prog/` and `tools/test/*.sh` for
  `run_phase 136` and `Phase 136`. A `run_phase 136` line, or a claim
  committed before this SPEC's at `ee3188b8`, moves the gate to the next free
  number, and §4 follows it. A later claim is its own SPEC's to move (`E340`'s
  at the audit, §2).
- **Anchors:** `sock-recv-fd`, `nb-sock-recv-fd`, `nb-sys-recvmsg`,
  `nb-rfd-count`, `nb-rfd-class`, `nb-rfd-drop` and `RecvFdR` name nothing in
  `lib/`, `prog/` or `tools/`; the manifest holds no row for 47. Record
  whether `E338` has landed; if so, re-read each line number by its anchor.
- **Baseline reading:** the six fixtures of step 1 compiled with today's
  `bin/chirality-bin` over today's `lib/` each refuse, `sock-recv-fd` being
  undeclared; record the text. This is §4's baseline. M1's red set is a
  different refusal, a declared extern with no row, and is read in step 2.
- **Size:** S.

### Step 1: the six fixtures
- **Target:** `tools/test/samples/e339/`, six roots, each
  `(import "prelude/prelude") (import "ports/ports")` and a
  `(def compile-main (=> I64 I64) …)`, every arm of every case present and
  every live handle discharged (`prog/samples/e125_send_recv_roundtrip.prog`'s
  discipline). Bytes compare with `str-eq` over `bytes->str`
  (`e125_send_recv_roundtrip.prog:41`). The payload is
  `(str->bytes "fd-pass e339 ok!")`, 16 bytes; the pool's contents
  `(str->bytes "pool bytes e339!")`, 16 bytes. A probe is `(fcntl 1 0 0)`,
  closed with `(fd-close (adopt-fd p))`; a slot check is `(fcntl p 1 0)`
  (`F_GETFD`). Exit 42 is green; every other code names the first thing that
  failed.
  - `recv-ok.prog`, row OK: `socketpair` → `a b`; probe `p`, closed;
    `pool-create 4096` → `pl fd` (the memfd takes `p`); `pool-write` the
    pool's contents at 0; `sock-send-fd a <payload> fd` → `sfd-ok a2`; slot
    `p` reads -9 (`E199` closed the sender's copy) → `sock-recv-fd b 16` →
    `rfd-r bs f b2` with `bs` equal to `"f"`, `(fcntl p 1 0)` equal to 1, and
    `(read p 16)` equal to the pool's contents (the same open file);
    `fd-close f` → `sock-recv-fd b2 16` → `rfd-bare bs2 b3` with `bs2` equal
    to `"d-pass e339 ok!"`. Codes: 1 `sp-err`, 2 `sfd-err`, 3 `sfd-cut`, 4
    slot `p` not free before the receive; the first receive 10 `rfd-bare`, 11
    `rfd-closed`, 12 `rfd-refused`, 13 `rfd-err`, 14 bytes not `"f"`, 15
    `F_GETFD` not 1, 16 `read` not the contents; the second 20 `rfd-r` (its
    `Fd` closed), 21 `rfd-closed`, 22 `rfd-refused`, 23 `rfd-err`, 24 bytes
    not the 15. The pool closes with `pool-close 4096`, both halves with
    `sock-close`. Both receives request 16, so a descriptor that rode all 16
    bytes, or a tail merged into the first read, reads longer.
  - `recv-merged.prog`, row MERGED: as OK to the probe and the pool, then
    `sock-send a (str->bytes "abcd")` → `send-r a2`, then `sock-send-fd a2
    <payload> fd` → `sfd-ok a3`; slot `p` -9 → `sock-recv-fd b 16` →
    `rfd-r bs f b2` with `bs` equal to `"abcdf"` (K5) and `(fcntl p 1 0)`
    non-negative. Codes: 1 `sp-err`, 2 `send-err`, 3 `sfd-err`, 4 `sfd-cut`, 5
    slot `p` not free; 10 to 13 the other arms as in OK; 14 bytes not
    `"abcdf"`, 15 slot `p` empty after `rfd-r`. Close-on-exec is read in OK
    alone, so M2's red set is one row.
  - `recv-closed.prog`, row CLOSED: `socketpair` → `sock-close a` →
    `sock-recv-fd b 16` → `rfd-closed b2`. Codes: 1 `sp-err`, 10 `rfd-r` (its
    `Fd` closed), 11 `rfd-bare`, 12 `rfd-refused`, 13 `rfd-err`.
  - `recv-err.prog`, row ERR: `socketpair` → `sock-send a (str->bytes
    "unread")` → `send-r a2` → `sock-close b` → `sock-recv-fd a2 16` →
    `rfd-err e a3` with `e` equal to 104, then `sock-close a3`. Codes: 1
    `sp-err`, 2 `send-err`, 10 `rfd-r`, 11 `rfd-bare`, 12 `rfd-closed`, 13
    `rfd-refused`, 14 `e` not 104.
  - `recv-refused.prog`, rows TWO and THREE (one source, built by the staged
    compilers S2 and S3 of step 3): `socketpair`; probes `p1 < p2`, the
    second taken while the first is open, then both closed;
    `pool-create 4096` (takes `p1`); `sock-send-fd a <payload> fd` →
    `sfd-ok a2`; slots `p1` and `p2` read -9 → `sock-recv-fd b 16` →
    `rfd-refused bs b2` with `bs` equal to `"f"`, then slots `p1` and `p2`
    each read -9 (K1, K2: the two installed fds took `p1` and `p2`, and both
    were closed). Codes: 1 `sp-err`, 2 `sfd-err`, 3 `sfd-cut`, 4 a slot not
    free before the receive; 10 `rfd-r` (its `Fd` closed), 11 `rfd-bare`, 12
    `rfd-closed`, 13 `rfd-err`; 14 bytes not `"f"`; 15 `p1` open after; 16
    `p2` open after.
  - `recv-full.prog`, row FULL (built by S2, run under `ulimit -n 6`):
    precondition P, three probes `q1 < q2 < q3` succeed and a fourth returns
    -24 (`EMFILE`), so exactly three slots are free; the three closed.
    `socketpair` (takes `q1 q2`); `pool-create 4096` (takes `q3`);
    `sock-send-fd a <payload> fd` → `sfd-ok a2`; slot `q3` reads -9 →
    `sock-recv-fd b 16` → `rfd-refused bs b2` with `bs` equal to `"f"`, then
    slot `q3` reads -9 (the one installed fd closed). Codes: 7 a probe below
    the limit failed, 8 the fourth probe did not fail (the limit did not
    hold), both preconditions; 1 `sp-err`, 2 `sfd-err`, 3 `sfd-cut`, 4 `q3`
    not free before the receive; 10 `rfd-r` (its `Fd` closed), 11
    `rfd-bare`, 12 `rfd-closed`, 13 `rfd-err`; 14 bytes not `"f"`; 15 `q3`
    open after.
  - Each header states its rows, codes and why each discriminates, as
    `prog/samples/e127_sock_connect_err.prog:1-14` does.
- **Size:** S, about 220 lines.

### Step 2: the helper, the decode, the wrapper, the rows, the sum (compiler source)
- **Target:** `lib/lowering/tal/sys.chiral`,
  `lib/lowering/tal/target-linux.manifest`,
  `lib/lowering/tal/crossing-wraps.chiral`, `lib/ports/sock.port`, and
  `tools/syscall-map/syscall-map.py` with `docs/definitions/syscall-map.md`
  regenerated, one commit.
- **Change, `sys.chiral`:** after `nb-sock-send-fd-t` (`E199`'s), a header
  comment (E339; `recvmsg` with one `SCM_RIGHTS` slot and
  `MSG_CMSG_CLOEXEC`; the helper owns the one `ti-sys` and its E76 row; the
  wrapper and the three decode helpers issue none, the `:1022-1029` reason;
  every cell word written since `ti-bnew` does not zero; the control read only
  off a nonzero returned `msg_controllen`; `MSG_CTRUNC` tested as the bit of
  value 8 because the kernel echoes `MSG_CMSG_CLOEXEC` into `msg_flags`; at
  most two fds installed, so two closes cover every `SCM_RIGHTS` refusal; a
  control of another level or type refused without a close, the named limit;
  `RecvFdR` tags)
  and five defs. The registers, constants, frames and shapes are the
  contract; each def's closing runs were balanced and its `t-seq`,
  `ti-tcase`, `cons` and `pair` arities checked by a script over this text,
  and the implementer still checks them against the reader.

  ```
  ; recvmsg(fd, msghdr, flags) -> bytes | -errno, nr 47 (LXSYSTBL64:59).
  (def nb-sys-recvmsg-t TIFn
    (ti-fn "nb-sys-recvmsg" 3 4
      (t-seq (ti-sys 3 47 (cons 0 (cons 1 (cons 2 nil))))
        (ti-ret 3))))

  ; nb-rfd-count(ctl, clen) -> k: 0 when no header was written, -1 for a
  ; header of another level or type, else (cmsg_len - 16) / 4.
  (def nb-rfd-count-t TIFn
    (ti-fn "nb-rfd-count" 2 16
      (t-seq (ti-const 2 0)
      (t-seq (ti-prim 3 (op-eqi) 1 2)                     ; returned msg_controllen 0 ?  (true=tag0=no header)
        (ti-tcase 3 false
          (cons (pair (pair 0 nil)
            (ti-ret 2))                                   ; k = 0
          (cons (pair (pair 1 nil)
            (t-seq (ti-const 4 8)
            (t-seq (ti-call 5 "nb-unpack32" (cons 0 (cons 4 nil)))   ; cmsg_level @8
            (t-seq (ti-const 6 12)
            (t-seq (ti-call 7 "nb-unpack32" (cons 0 (cons 6 nil)))   ; cmsg_type @12
            (t-seq (ti-const 8 1)
            (t-seq (ti-prim 9 (op-eqi) 5 8)               ; level == SOL_SOCKET ?  (true=tag0)
              (ti-tcase 9 false
                (cons (pair (pair 0 nil)
                  (t-seq (ti-prim 10 (op-eqi) 7 8)        ; type == SCM_RIGHTS ?  (true=tag0)
                    (ti-tcase 10 false
                      (cons (pair (pair 0 nil)
                        (t-seq (ti-call 11 "nb-get-u64" (cons 0 (cons 2 nil)))   ; cmsg_len @0
                        (t-seq (ti-const 12 16)
                        (t-seq (ti-prim 13 (op-sub) 11 12)
                        (t-seq (ti-const 14 4)
                        (t-seq (ti-prim 15 (op-div) 13 14)   ; k = (cmsg_len - 16) / 4
                          (ti-ret 15)))))))
                      (cons (pair (pair 1 nil)
                        (t-seq (ti-const 11 -1)             ; a foreign type
                          (ti-ret 11)))
                      nil))
                      none)))
                (cons (pair (pair 1 nil)
                  (t-seq (ti-const 10 -1)                 ; a foreign level
                    (ti-ret 10)))
                nil))
                none))))))))
          nil))
          none)))))

  ; nb-rfd-class(trunc, k, r) -> RecvFdR's tag: 3 refused when MSG_CTRUNC is
  ; set, k is neither 0 nor 1, or k = 1 with r = 0; else 2 closed (r = 0),
  ; 1 bare (k = 0), 0 rfd-r (k = 1).
  (def nb-rfd-class-t TIFn
    (ti-fn "nb-rfd-class" 3 10
      (t-seq (ti-const 3 0)
      (t-seq (ti-const 4 3)                               ; rfd-refused's tag
      (t-seq (ti-prim 5 (op-eqi) 0 3)                     ; MSG_CTRUNC clear ?  (true=tag0)
        (ti-tcase 5 false
          (cons (pair (pair 0 nil)
            (t-seq (ti-prim 6 (op-eqi) 1 3)               ; k == 0 ?  (true=tag0)
              (ti-tcase 6 false
                (cons (pair (pair 0 nil)
                  (t-seq (ti-prim 7 (op-eqi) 2 3)         ; r == 0 ?  (true=tag0=closed)
                    (ti-tcase 7 false
                      (cons (pair (pair 0 nil)
                        (t-seq (ti-const 8 2) (ti-ret 8)))   ; rfd-closed
                      (cons (pair (pair 1 nil)
                        (t-seq (ti-const 8 1) (ti-ret 8)))   ; rfd-bare
                      nil))
                      none)))
                (cons (pair (pair 1 nil)
                  (t-seq (ti-const 7 1)
                  (t-seq (ti-prim 8 (op-eqi) 1 7)         ; k == 1 ?  (true=tag0)
                    (ti-tcase 8 false
                      (cons (pair (pair 0 nil)
                        (t-seq (ti-prim 9 (op-eqi) 2 3)   ; r == 0 ?  (true=tag0=an fd with no data)
                          (ti-tcase 9 false
                            (cons (pair (pair 0 nil)
                              (ti-ret 4))                 ; rfd-refused
                            (cons (pair (pair 1 nil)
                              (ti-ret 3))                 ; rfd-r
                            nil))
                            none)))
                      (cons (pair (pair 1 nil)
                        (ti-ret 4))                       ; k is 2, or -1: rfd-refused
                      nil))
                      none))))
                nil))
                none)))
          (cons (pair (pair 1 nil)
            (ti-ret 4))                                   ; truncated: rfd-refused
          nil))
          none))))))

  ; nb-rfd-drop(ctl, k) -> 0: close the fd @16 when k >= 1 and the fd @20 when
  ; k >= 2. A 24-byte control installs at most two (LXSCMC:327).
  (def nb-rfd-drop-t TIFn
    (ti-fn "nb-rfd-drop" 2 13
      (t-seq (ti-const 2 0)
      (t-seq (ti-const 3 1)
      (t-seq (ti-prim 4 (op-lti) 1 3)                     ; k < 1 ?  (true=tag0=nothing installed)
        (ti-tcase 4 false
          (cons (pair (pair 0 nil)
            (ti-ret 2))
          (cons (pair (pair 1 nil)
            (t-seq (ti-const 5 16)
            (t-seq (ti-call 6 "nb-unpack32" (cons 0 (cons 5 nil)))   ; the first fd @16
            (t-seq (ti-call 7 "nb-sys-close" (cons 6 nil))
            (t-seq (ti-const 8 2)
            (t-seq (ti-prim 9 (op-lti) 1 8)               ; k < 2 ?  (true=tag0=done)
              (ti-tcase 9 false
                (cons (pair (pair 0 nil)
                  (ti-ret 2))
                (cons (pair (pair 1 nil)
                  (t-seq (ti-const 10 20)
                  (t-seq (ti-call 11 "nb-unpack32" (cons 0 (cons 10 nil)))   ; the second fd @20
                  (t-seq (ti-call 12 "nb-sys-close" (cons 11 nil))
                    (ti-ret 2)))))
                nil))
                none)))))))
          nil))
          none))))))

  ; nb-sock-recv-fd(sock, n) -> RecvFdR. rfd-r=0 (bs f sock), rfd-bare=1
  ; (bs sock), rfd-closed=2 (sock), rfd-refused=3 (bs sock), rfd-err=4
  ; (errno sock). The Sock comes back on every arm.
  (def nb-sock-recv-fd-t TIFn
    (ti-fn "nb-sock-recv-fd" 2 51
      (t-seq (ti-bnew 2 1)                                ; data cell, n bytes
      (t-seq (ti-const 3 16)
      (t-seq (ti-bnew 4 3)                                ; iovec
      (t-seq (ti-const 5 24)
      (t-seq (ti-bnew 6 5)                                ; control, CMSG_SPACE(4)
      (t-seq (ti-const 7 56)
      (t-seq (ti-bnew 8 7)                                ; msghdr
      (t-seq (ti-const 9 0)
      (t-seq (ti-bptr 10 2)
      (t-seq (ti-call 11 "nb-put-ptr" (cons 4 (cons 9 (cons 10 nil))))     ; iov_base @0
      (t-seq (ti-const 12 8)
      (t-seq (ti-call 13 "nb-put-u64" (cons 11 (cons 12 (cons 1 nil))))    ; iov_len = n @8
      (t-seq (ti-call 14 "nb-put-u64" (cons 8 (cons 9 (cons 9 nil))))      ; msg_name NULL @0
      (t-seq (ti-call 15 "nb-put-u64" (cons 14 (cons 12 (cons 9 nil))))    ; msg_namelen 0 and pad @8
      (t-seq (ti-const 16 16)
      (t-seq (ti-call 48 "nb-put-u64" (cons 6 (cons 9 (cons 9 nil))))      ; control: cmsg_len 0 @0
      (t-seq (ti-call 49 "nb-put-u64" (cons 48 (cons 12 (cons 9 nil))))    ; cmsg_level, cmsg_type 0 @8
      (t-seq (ti-call 50 "nb-put-u64" (cons 49 (cons 16 (cons 9 nil))))    ; both fd slots 0 @16
      (t-seq (ti-bptr 17 13)
      (t-seq (ti-call 18 "nb-put-ptr" (cons 15 (cons 16 (cons 17 nil))))   ; msg_iov @16
      (t-seq (ti-const 19 24)
      (t-seq (ti-const 20 1)
      (t-seq (ti-call 21 "nb-put-u64" (cons 18 (cons 19 (cons 20 nil))))   ; msg_iovlen 1 @24
      (t-seq (ti-const 22 32)
      (t-seq (ti-bptr 23 50)
      (t-seq (ti-call 24 "nb-put-ptr" (cons 21 (cons 22 (cons 23 nil))))   ; msg_control @32
      (t-seq (ti-const 25 40)
      (t-seq (ti-call 26 "nb-put-u64" (cons 24 (cons 25 (cons 5 nil))))    ; msg_controllen 24 @40
      (t-seq (ti-const 27 48)
      (t-seq (ti-call 28 "nb-put-u64" (cons 26 (cons 27 (cons 9 nil))))    ; msg_flags 0 and pad @48
      (t-seq (ti-bptr 29 28)
      (t-seq (ti-const 30 1073741824)                     ; MSG_CMSG_CLOEXEC
      (t-seq (ti-call 31 "nb-sys-recvmsg" (cons 0 (cons 29 (cons 30 nil))))   ; r = bytes | -errno
      (t-seq (ti-prim 32 (op-lti) 31 9)                   ; r < 0 ?  (true=tag0=ERROR)
        (ti-tcase 32 false
          (cons (pair (pair 0 nil)                        ; nothing copied, so no fd installed
            (t-seq (ti-prim 33 (op-sub) 9 31)             ; errno = 0 - r
            (t-seq (ti-cona 34 4 (cons 33 (cons 0 nil)))  ; (rfd-err errno sock)  tag4
              (ti-ret 34))))
          (cons (pair (pair 1 nil)
            (t-seq (ti-call 33 "nb-unpack32" (cons 28 (cons 27 nil)))   ; msg_flags @48, as returned
            (t-seq (ti-const 34 8)
            (t-seq (ti-prim 35 (op-band) 33 34)           ; MSG_CTRUNC alone (K9)
            (t-seq (ti-call 36 "nb-get-u64" (cons 28 (cons 25 nil)))    ; msg_controllen @40, as returned
            (t-seq (ti-call 37 "nb-rfd-count" (cons 50 (cons 36 nil)))  ; k
            (t-seq (ti-bnew 38 31)                        ; fresh r-length cell
            (t-seq (ti-call 39 "nb-copy" (cons 38 (cons 2 (cons 9 (cons 9 (cons 31 nil))))))  ; the data truncated to r
            (t-seq (ti-call 40 "nb-rfd-class" (cons 35 (cons 37 (cons 31 nil))))   ; the arm's tag
            (t-seq (ti-const 41 1)
            (t-seq (ti-prim 42 (op-lti) 40 41)            ; tag 0 ?  (true=tag0=rfd-r)
              (ti-tcase 42 false
                (cons (pair (pair 0 nil)
                  (t-seq (ti-const 43 16)
                  (t-seq (ti-call 44 "nb-unpack32" (cons 50 (cons 43 nil)))  ; the one fd @16
                  (t-seq (ti-cona 45 0 (cons 39 (cons 44 (cons 0 nil))))     ; (rfd-r bs f sock)  tag0
                    (ti-ret 45)))))
                (cons (pair (pair 1 nil)
                  (t-seq (ti-prim 43 (op-eqi) 40 41)      ; tag 1 ?  (true=tag0=rfd-bare)
                    (ti-tcase 43 false
                      (cons (pair (pair 0 nil)
                        (t-seq (ti-cona 44 1 (cons 39 (cons 0 nil)))  ; (rfd-bare bs sock)  tag1
                          (ti-ret 44)))
                      (cons (pair (pair 1 nil)
                        (t-seq (ti-const 44 2)
                        (t-seq (ti-prim 45 (op-eqi) 40 44)   ; tag 2 ?  (true=tag0=rfd-closed)
                          (ti-tcase 45 false
                            (cons (pair (pair 0 nil)
                              (t-seq (ti-cona 46 2 (cons 0 nil))   ; (rfd-closed sock)  tag2
                                (ti-ret 46)))
                            (cons (pair (pair 1 nil)      ; tag 3: refused
                              (t-seq (ti-call 46 "nb-rfd-drop" (cons 50 (cons 37 nil)))   ; close each installed fd
                              (t-seq (ti-cona 47 3 (cons 39 (cons 0 nil)))   ; (rfd-refused bs sock)  tag3
                                (ti-ret 47))))
                            nil))
                            none))))
                      nil))
                      none)))
                nil))
                none))))))))))))
          nil))
          none)))))))))))))))))))))))))))))))))))))
  ```

  The decode reads the arm off `nb-rfd-class`'s tag, which is `RecvFdR`'s own
  numbering, so the refused arm's `nb-rfd-drop` call and `ti-cona` are written
  once. `nb-rfd-drop` on k = -1 closes nothing (a foreign header, the named
  limit). The lines `(ti-const 30 1073741824)`, `(ti-prim 33 (op-sub) 9 31)`
  and `(ti-prim 35 (op-band) 33 34)` in the wrapper, `(ti-prim 3 (op-eqi) 1 2)`
  in `nb-rfd-count`, `(ti-prim 8 (op-eqi) 1 7)` in `nb-rfd-class`, and
  `(ti-prim 4 (op-lti) 1 3)` and `(ti-prim 9 (op-lti) 1 8)` in `nb-rfd-drop`
  each occur once in their span, so §4's mutants replace exactly them.
- **Change, `sys-lib`:** after `(cons nb-sock-send-fd-t`, five lines
  `(cons nb-sys-recvmsg-t`, `(cons nb-sock-recv-fd-t`, `(cons nb-rfd-count-t`,
  `(cons nb-rfd-class-t`, `(cons nb-rfd-drop-t`; the closing run gains five
  `)`.
- **Change, the manifest:** after the `nb-sock-send-rest` row,
  `(cons (sys-row "nb-sys-recvmsg"      47)   ; E339: recvmsg, one SCM_RIGHTS slot, MSG_CMSG_CLOEXEC (LXSYSTBL64:59)`;
  the closing run gains one `)`.
- **Change, the table:** after the `"sock-send-fd"` row,
  `(cons (pair "sock-recv-fd"  "nb-sock-recv-fd")  ; E339  recvmsg, one fd, 5-way`;
  the closing run gains one `)`.
- **Change, `sock.port`:** after `SendFdR`'s last constructor,

  ```
  ; fd-receiving (E339): one recvmsg with a one-descriptor SCM_RIGHTS slot and
  ; MSG_CMSG_CLOEXEC. Every arm returns the Sock. rfd-r carries the bytes and
  ; exactly one received Fd, close-on-exec, yours to discharge. rfd-bare is
  ; bytes with no descriptor: on a stream the descriptor rides the read that
  ; takes its first byte, so the rest of its message arrives bare. rfd-closed
  ; is end of stream. rfd-refused is a control outside one descriptor
  ; (truncated, two installed, another level or type, a descriptor with no
  ; data): the bytes are kept and every SCM_RIGHTS descriptor it installed is
  ; already closed. A control of another level or type is refused without a
  ; close; it reaches a socket only after a setsockopt the tree has no
  ; crossing for. rfd-err is the positive errno. Tags in declaration order:
  ; rfd-r 0, rfd-bare 1, rfd-closed 2, rfd-refused 3, rfd-err 4.
  (data RecvFdR ()
    (rfd-r       (bs Bytes) (1 f Fd) (1 s Sock))
    (rfd-bare    (bs Bytes) (1 s Sock))
    (rfd-closed  (1 s Sock))
    (rfd-refused (bs Bytes) (1 s Sock))
    (rfd-err     (errno I64) (1 s Sock)))
  ```

  after `(extern sock-send-fd …)`,
  `(extern sock-recv-fd (=> (1 s Sock) (refine I64 (> 0)) RecvFdR))`; and the
  note at `:10-11` reads *"Depends on ports/fd for the Fd cap: sock-send-fd
  and sock-recv-fd move a descriptor across the wire, so the fd-passing shapes
  cannot be stated without it."* The header `:3-8` is untouched (build-order
  rule 3).
- **Change, `tools/syscall-map/syscall-map.py`:** a new line
  `    "sock-recv-fd": ["recvmsg"],` after the line holding `"sock-send-fd":`;
  `docs/definitions/syscall-map.md` regenerated with `--md` from HEAD, so
  row 47 reads `FACED` through `sock-recv-fd` and `E199`'s rows stay as it
  left them.
- **Build rule:** `sys.chiral`, the manifest, the table and `sock.port` are in
  `prog/compiler.prog`'s closure (`erase.chiral:26`, `compile-emit.chiral:17`),
  so `build-new → test → promote` per
  `docs/definitions/working-discipline.md`: generations from one blob until two
  consecutive are byte-identical, each under `ulimit -s unlimited` and through
  `tools/contain/contain.sh` at its 3072 MB default, a non-empty check before
  each `cmp`, a stop at `C4`. The edit adds library functions the emitter
  links and a row erase reads, so the first agreement may land at `C2 == C3`.
  One lib-touching build in flight across the tree; a build on an older base is
  re-run on HEAD before it lands.
- **Base reading, before `C1`:** once this step's `sock.port` edit is in the
  working tree, the six fixtures built by the shipped `bin/chirality-bin` over
  that `lib/` each refuse, since the shipped binary carries no
  `"sock-recv-fd"` row; record the binary's size and the refusal text (it may
  name a different extern, PRB-88). This is M1's red set observed on the
  shipped binary, `E199`'s step 2 reading on the same mechanism.
- **Land checks, same commit:** OK, MERGED, CLOSED and ERR built by `C(n)` and
  run by hand: 42 each. S2 built from the landed `lib/` with step 3's stage
  edits, TWO built by it and run, and FULL built by it and run as
  `/bin/sh -c 'ulimit -n 6 && exec "$0"' <elf>`: 42 each, so the refusal path
  runs before the commit. Phase 5 (`syscall-manifest.sh`) and Phase 37
  (`extern-honesty.sh`) green. THREE waits for step 3.
- **Re-pins for the image move, same commit** (⚑ added at the build,
  2026-11-22): five routines join `sys-lib`, which every image carries, so
  every root's image grows a page (the e39 roots 74,111 B to 78,207 B). Phase
  61's Q at `prog/gate-region-buffer.chiral:331` moves 12d7ad15 to 7af26ef7;
  Phase 58's corpus is re-recorded with `tools/test/effect-row.sh --record`
  (every compiling row's ELF; c19_mem_region and prose-lint also their blob,
  since their closures reach `sock.port`); Phase 25's `E185_BASE_REV` moves to
  the landing commit in the next commit, as E199's did (`9ab51bad`). A
  compiler built from this `lib/` with only the five `sys-lib` entries removed
  emits the e39 roots byte-identical to base, so the routines are the whole
  move. Each pin was green at base and red only under `C2`.
- **Size:** M, about 200 lines of `lib/`, 1 of `tools/`, the regenerated doc,
  and the fixpoint.

### Step 3: the gate, Phase 136 (a later commit)
- **Target:** `prog/gate-recv-fd.chiral` (the judge, entry
  `gate-recv-fd-main`), `tools/test/recv-fd.sh` (the front end), one
  `run_phase 136 "sock-recv-fd lowers and runs (E339)" recv-fd.sh` line in
  `tools/test/run-tests.sh`.
- **The staged senders**, each a scratch `lib/` with `edit_def` calls on
  `nb-sys-send-fd-t` in `lib/lowering/tal/sys.chiral`, every call refused
  unless its needle occurs once in the span and one line changed:
  - S2, two copies of the descriptor in the 24-byte control, `cmsg_len` 24:
    `(ti-fn "nb-sys-send-fd" 3 54` to `(ti-fn "nb-sys-send-fd" 3 56`;
    `(t-seq (ti-const 6 20)` to `(t-seq (ti-const 6 24)`;
    `(t-seq (ti-call 15 "nb-put-u32" (cons 13 (cons 14 (cons 2 nil))))` to
    that text followed on the same line by
    `(t-seq (ti-const 54 20) (t-seq (ti-call 55 "nb-put-u32" (cons 15 (cons 54 (cons 2 nil))))`;
    `(ti-ret 49)` to `(ti-ret 49)))`, two `)` added.
  - S3, three copies in a 32-byte control, `cmsg_len` 28,
    `msg_controllen` 32: the frame to 58; `(t-seq (ti-const 3 24)` to
    `(t-seq (ti-const 3 32)`; `(t-seq (ti-const 6 20)` to
    `(t-seq (ti-const 6 28)`; the fd store's line followed by
    `(t-seq (ti-const 54 20) (t-seq (ti-call 55 "nb-put-u32" (cons 15 (cons 54 (cons 2 nil)))) (t-seq (ti-const 56 24) (t-seq (ti-call 57 "nb-put-u32" (cons 15 (cons 56 (cons 2 nil))))`;
    `(t-seq (ti-const 42 24)` to `(t-seq (ti-const 42 32)`; `(ti-ret 49)`
    to `(ti-ret 49)))))`, four `)` added.
  - `nb-put-u32` stores in place and returns its cell, so registers 15, 55 and
    57 name one cell and the later `(ti-bptr 39 15)` still points at it.
- **Change:** the front end copies `open-ro.sh`'s shape
  (`tools/test/open-ro.sh:33-148`): resolve each fixture under `lib:prog`;
  build OK, MERGED, CLOSED and ERR with `$CC`; build S2 and S3 as compilers
  from `prog/compiler.prog` over their scratch `lib/`s, then TWO and FULL
  with S2 and THREE with S3; for each mutant, apply its one `edit_def` or
  `drop_line` over a fresh copy of `lib/` (M1 to M5), of S2's `lib/` (M6 to
  M8) or of S3's `lib/` (M9), build the compiler, and rebuild the rows §4
  names for it; hand the judge
  its inputs on stdin as lines and run it last. The judge runs each fixture ELF
  through `gj-run` under its deadline, FULL through `gj-run-argv` as
  `/bin/sh -c 'ulimit -n 6 && exec "$0"' <elf>`, and reads `gj-ran
  (ob-exit 42)` for each row; FULL's codes 7 and 8 are a named precondition,
  and P red stops FULL from counting either way. A `gj-signaled` outcome is red
  and names its signal; a `gj-timed-out` outcome is red and says the receive
  blocked; a fixture with no ELF is compiled once by the judge to show why. The
  header lists rows, stages and mutants as `prog/gate-open-ro.chiral:1-41`
  does. The judge declares no `extern` and no `porttype`
  (`records/author-calls.md:698`).
- `tools/test/run-tests.sh` carries another lane's uncommitted hunks today.
  The `run_phase` line lands on HEAD's copy (a worktree, or `git apply
  --cached` of the one hunk), never by sweeping theirs.
- **Size:** M, about 330 lines of judge, 220 of front end, 1 suite line.

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]]: build-new, test, promote, generations from the same
> blob until two consecutive agree, a non-empty check before every `cmp`, a stop
> at `C4`. A comment-only edit counts. Step 1's fixtures and step 3's judge are
> outside `prog/compiler.prog`'s closure and move no promoted binary.

## 4. Conformance gate

- **Baseline:** no root calls `sock-recv-fd`; it is undeclared, and the
  shipped compiler refuses any root that names it (step 0 records the text).
  No phase observes a received descriptor; `E199`'s gate states that bound
  (its §4).
- **Expected:** every row holds.

| row | fixture, compiler | observes | expected |
|---|---|---|---|
| OK | `recv-ok`, `$CC` | the pool's memfd sent with 16 bytes, two receives | `rfd-r` with `"f"` and the fd at the predicted slot, `FD_CLOEXEC` 1, `read` returning the pool's 16 bytes; then `rfd-bare` with the other 15 |
| MERGED | `recv-merged`, `$CC` | 4 bare bytes, then the fd send, one receive | `rfd-r` with 5 bytes, `"abcdf"` (K5); the slot open |
| CLOSED | `recv-closed`, `$CC` | the peer closed | `rfd-closed` |
| ERR | `recv-err`, `$CC` | data sent, the peer closed unread (K11) | `rfd-err` 104, the `Sock` back and closed |
| TWO | `recv-refused`, S2 | two copies, untruncated (K1) | `rfd-refused` with `"f"`; both predicted slots -9 after |
| THREE | `recv-refused`, S3 | three copies, two installed, `MSG_CTRUNC` (K2) | `rfd-refused` with `"f"`; both predicted slots -9 after |
| FULL | `recv-full`, S2, `ulimit -n 6` | two copies, one slot free: one installed, `MSG_CTRUNC` | P holds; `rfd-refused` with `"f"`; the slot -9 after |
| M0 | | each mutant below handed in once | nine `mut` lines |

- **Mutants, each run** (each a compiler build, `records/author-calls.md:549`).
  M1 to M5 are built over `lib/` and rebuild OK, MERGED, CLOSED and ERR; M6 to
  M8 are built over S2's `lib/` and rebuild TWO and FULL; M9 is built over
  S3's `lib/` and rebuilds THREE, so every row has a mutant that turns it red.
  THREE's control is refused by the bit and by the count alike, so neither
  guard's mutant reaches it; what it alone gates is the close of the two
  descriptors installed before a truncation (the design's truncated-control
  class), which M9 breaks. A pinned red set names the rows that turn red among
  the rows its mutant rebuilds; every other rebuilt row stays green.

| mutant | edit, in a scratch `lib/` | rebuilds | pinned red set |
|---|---|---|---|
| M1 | the `"sock-recv-fd"` row deleted from `crossing-wraps.chiral` (`drop_line`) | OK MERGED CLOSED ERR | [OK MERGED CLOSED ERR]: no fixture builds, the shipped refusal |
| M2 | in `nb-sock-recv-fd-t`, `(ti-const 30 1073741824)` made `(ti-const 30 0)` | OK MERGED CLOSED ERR | [OK]: `F_GETFD` reads 0, exit 15 (K8) |
| M3 | in `nb-sock-recv-fd-t`, `(ti-prim 35 (op-band) 33 34)` made `(ti-prim 35 (op-add) 33 9)`, `msg_flags` compared whole | OK MERGED CLOSED ERR | [OK MERGED CLOSED]: the echoed `MSG_CMSG_CLOEXEC` reads as a truncation (K9), exit 12 each; ERR stays green on the `r < 0` arm |
| M4 | in `nb-sock-recv-fd-t`, `(ti-prim 33 (op-sub) 9 31)` made `(ti-prim 33 (op-sub) 31 9)` | OK MERGED CLOSED ERR | [ERR]: `errno` reads -104, exit 14 |
| M5 | in `nb-rfd-count-t`, `(ti-prim 3 (op-eqi) 1 2)` made `(ti-prim 3 (op-lti) 1 2)`, the header read when none was written | OK MERGED CLOSED ERR | [OK CLOSED]: the zeroed control reads as a foreign level, so the bare receive and the end of stream read `rfd-refused`, exits 22 and 12 |
| M6 | in `nb-rfd-class-t`, `(ti-prim 8 (op-eqi) 1 7)` made `(ti-prim 8 (op-eqi) 7 7)`, the count test dropped | TWO FULL | [TWO]: k = 2 reads `rfd-r`, exit 10, the second fd left open; FULL stays green on the bit |
| M7 | in `nb-sock-recv-fd-t`, `(ti-prim 35 (op-band) 33 34)` made `(ti-prim 35 (op-band) 33 9)`, the bit never read | TWO FULL | [FULL]: k = 1 with the truncation unread reads `rfd-r`, exit 10; TWO stays green on the count |
| M8 | in `nb-rfd-drop-t`, `(ti-prim 4 (op-lti) 1 3)` made `(ti-prim 4 (op-lei) 3 3)`, no close | TWO FULL | [TWO FULL]: the first installed fd stays open, exit 15 each |
| M9 | in `nb-rfd-drop-t`, `(ti-prim 9 (op-lti) 1 8)` made `(ti-prim 9 (op-lei) 8 8)`, the second close dropped, over S3's `lib/` | THREE | [THREE]: of the two fds installed before the truncation, `p2` stays open, exit 16 |

- **No mutant, by impossibility** (`:549` admits impossibility alone):
  - the refusal of an fd with no data (`r = 0`, k = 1, `nb-rfd-class`'s
    `(ti-prim 9 (op-eqi) 2 3)`). A zero-byte stream `sendmsg` queues nothing
    and carries no control (K4, `LXAFUNIXC:2305`), so no sender on an
    `AF_UNIX` stream can produce it.
  - the foreign-header arms of `nb-rfd-count`. A control of another level or
    type reaches a receiver only after it sets `SO_PASSCRED` or
    `SO_PASSPIDFD` on its socket (design, the receive-side class table), and
    no crossing in the tree sets a socket option on the receiving end.
- **Every arm is reached:** `rfd-r` (OK, MERGED), `rfd-bare` (OK),
  `rfd-closed` (CLOSED), `rfd-refused` (TWO, THREE, FULL), `rfd-err` (ERR). A
  tag written wrong in a `ti-cona` reads as another arm in the row that reaches
  it (question 9's deferral to `E300` holds).
- **Census rule:** the gate holds no count;
  `docs/decisions/decision-census-gates.md` does not reach it.
- **Named phase:** Phase 136, `recv-fd.sh`. Eleven compiler builds (S2, S3,
  M1 to M9); run standalone through
  `tools/contain/contain.sh -- bash tools/test/recv-fd.sh`.
- **Stated bound:** the gate shows the crossing lowers and runs, delivers one
  descriptor with the read that carries its byte and the rest bare, sets
  close-on-exec, keeps bytes queued before the descriptor, reports end of
  stream and the errno, refuses two descriptors, a truncation and a full table
  with every installed descriptor closed, and returns the `Sock` on every arm.
  One process holds both ends; two processes meet in `E357`'s bus pair (rows B1 to B5).
  Close-on-exec is read with `F_GETFD`, and no `exec` runs. The slot checks
  assume nothing opens a descriptor between a probe and the receive, which
  holds for a single-threaded root whose runtime maps memory anonymously, and
  that nothing below a predicted slot closes before the receive, so each
  fixture keeps the sending half open until the receive returns (closed
  first, its lower slot takes the descriptor: the first run, 2026-11-22, read
  OK and MERGED exit 15 and FULL two installed). Each predicted slot is
  checked free first, so a wrong prediction reads red. FULL
  assumes the judge leaves the child three descriptors, which P checks.
- **Done when:** this SPEC passes SPEC audit, step 2 lands at a named fixpoint
  with its land checks green, and step 3 lands Phase 136 with every row green
  and M1 to M9 each run on its pinned red set.

## 5. Residue and links

- **Design residue:** the design's file plan names a `sock.port` header edit
  and costs two TAL functions (`:394-395`). This SPEC leaves the header to
  `E338`'s rule 3 and factors the decode into three pure helpers (§2). Both
  owed to the design's next revisit; neither changes the shape.
- **Deliberately unbuilt:**
  - a control of another level or type is refused without a close: a named
    limit. A row that adds a `setsockopt` crossing on a receiving socket
    reopens it; none is rostered (`shrednet/SN43` reads credentials and sets
    nothing).
  - tags written as literals in the new `ti-cona` bodies: `E300`
    (`lowering-and-emit/LE41`), PRB-190.
  - readiness and a non-blocking receive: `shrednet/SN7`.
  - the received descriptor's kind, size and seals: `shrednet/SN4`.
  - `recv-err` dropping the `Sock` in `RecvR`: PRB-228, owner `sys-face/SF15`.
- **Owed, the orchestrator's (design `:421-424`):** the receive-side classes
  to `docs/definitions/bug-classes.md`; the full-table row to
  [[banks/attack-position]] Shard 7, which FULL now gates; the pins of
  `fs/file.c`'s lowest-free-slot rule and the errno values.
- **Records the land moves:** E339 to `built` in `docs/elements/catalog.md`
  and `docs/elements/ledger.md`; `E199`'s stated bound (*"It does not show the
  descriptor arrived"*, its §4) is met by OK; `docs/examples/E30-fd-passing.md`
  `:207-209`'s `st_ino` round trip becomes reachable, owed a `doc-audit`;
  Shard 7's receive-side rows (`docs/banks/attack-position.md:244-251`) gain
  their gate rows.
- **Follow-on:** the build, from step 0, once `E199`'s step 2 has landed;
  `shrednet/SN4`, `SN7`, and `E357`'s bus pair for two processes.
- **Related:** [[arcs/shrednet-arc]] requirement 1, [[goals/own-web]]
  condition 3, [[arcs/parts/shrednet-SN3]],
  `docs/elements/specs/E199-sock-send-fd-lowers-tal-SPEC.md` (the sender and
  the gate form), `docs/elements/specs/E338-socket-server-half-lowers-SPEC.md`
  (the build-order rules), `docs/elements/specs/E240-read-only-open-declared-floor-SPEC.md`,
  `docs/examples/refs/ref-fdpass.md`, [[banks/port]], [[banks/capability]],
  [[banks/attack-position]] Shard 7.
