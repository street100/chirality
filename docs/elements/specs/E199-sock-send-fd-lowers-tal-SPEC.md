---
element: E199
slug: sock-send-fd-lowers-tal
title: "`sock-send-fd` lowers: the TAL wrapper joining `nb-sys-send-fd` to `SendFdR`, plus its `crossing-wraps` row"
design: arcs/parts/native-window-W5.md
status: draft
updated: 2026-11-18
---

# E199 SPEC: `sock-send-fd` lowers: the TAL wrapper joining `nb-sys-send-fd` to `SendFdR`, plus its `crossing-wraps` row

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/native-window-W5.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

## 1. Deliverable

- **After this runs:** a program calling `sock-send-fd` compiles, emits and
  runs: one `sendmsg` carrying one `SCM_RIGHTS` descriptor, its result
  returned as `SendFdR` with the `Sock` threaded back on both arms and the
  `Fd` returned on the error arm, gated by a native judge in its own phase.
- **Chosen shape:** Shape A, one `sendmsg` per call and a two-arm `ti-cona`
  sum, on the E125/E126/E127 wrapper family (design §5, `:301-310`). Shape B
  is closed by erase's Unit arm and Shape C was costed out (design §4, §5 Q1,
  Q2). One element: the wrapper and its table row constrain each other and
  land in one commit (design §6, `:384-389`).
- **Non-goals:** no `sendall` retry loop; no flags argument and no
  `MSG_NOSIGNAL` (the floor crossing keeps flags 0); no change to
  `nb-sys-send-fd-t`; no receive-fd crossing; `sock-listen`, `sock-accept` and
  `bind` stay out (design §5 Q4); no gate over `prog/demo/` (W6); no fix to
  the skip-chain blame (PRB-88) or to erase's refusal record (PRB-219). One
  addition the design deferred and the tree has since homed here:
  `crossing-wraps.chiral`'s header comment (PRB-87, owner `native-window/W5`
  since 2026-11-18, `records/lenses/problems.md:1236`), which rides this
  element's fixpoint as the design allowed (`:210`).

## 2. What the code forces

Re-read 2026-11-18 at `aedf2266`. The design measured 2026-09-14; the tree has
moved since, and most of its line citations have shifted with no change of
substance.

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| the floor crossing, `lib/lowering/tal/sys.chiral:396-452` | `nb-sys-send-fd-t` at `:359-366`, 3 params (sockfd, payload cell, fd int), returns bytes sent or `-errno`, flags hardwired 0 | at `:403-452` now: `(ti-fn "nb-sys-send-fd" 3 50 …)`, header `:396-402` states the same register contract; `(ti-const 48 0)` feeds `(ti-sys 49 46 (cons 0 (cons 47 (cons 48 nil))))` at `:450-451` | agrees |
| its listing, `sys.chiral:2907` | in `sys-lib` (`:1308`, `:1338`) | `sys-lib` is at `:2907`; `(cons nb-sys-send-fd-t` at `:2937`; the siblings at `:2928-2931` | agrees; the new entry goes after `(cons nb-sock-recv-t` at `:2930` and the closing run of parens at `:2942` gains one `)` |
| the E76 permit, `lib/lowering/tal/target-linux.manifest:40` | `nb-sys-send-fd -> 46` | `(cons (sys-row "nb-sys-send-fd" 46)` at `:40` | agrees; the wrapper issues no `ti-sys` and owes no row (design Q6), as `nb-sock-send`, `nb-sock-connect` and `nb-pool-create` carry none (`sys.chiral:976-978`, `:1073-1074`, `:1158-1162`) |
| the wrapper family, `sys.chiral:908`, `:993`, `:1078` | `nb-sys-socketpair-t` `:749`, `nb-sock-recv-t` `:834-861`, `nb-sock-connect-t` `:919` | moved to `:908-933`, `:993-1020`, `:1078-1110`. Each splits on `(ti-prim k (op-lti) r zero)` and reads tag 0 as the error arm, *"true=tag0=ERROR"* (`:918`, `:999`, `:1085`); each builds its sum with `ti-cona` in declaration-order tags and fields | agrees; constrains the wrapper's tag reading (§3 step 2) |
| the result sum, `lib/ports/sock.port:50-52` | `sfd-ok (1 s Sock)` tag 0, `sfd-err (errno I64) (1 s Sock) (1 f Fd)` tag 1 | as assumed; the comment at `:47-49` states the custody law | agrees. **Constrains:** `sfd-ok` carries no count, so the design's success-arm clause *"the reported count matches"* (`:322`) has nothing to read. The success row reads the payload's bytes at the peer instead (§4 row 1) |
| `errno I64` | *"carrying the errno register"* (`:225`), sign unstated | no lowered wrapper fills an `errno I64` field: the three other sums that declare one, `TimeR`, `SleepR` (`lib/ports/clock.port:21-27`) and `pty-err-c` (`lib/ports/pty.port:21`), have no `crossing-wraps` row. Every lowered sibling folds its error into an empty `Str` | **constrains:** the SPEC pins the field as the positive errno, `0 - r`, one `op-sub` (`a - b`, the `nb-sock-send-go-t` reading at `:952`). The field is named `errno` and a positive value is what the name says; rows 2 and 3 read 9 and 32 |
| the class of `SendFdR`, `lib/lowering/tal/erase.chiral:93-98` | a boxed sum | two constructors, both with fields: `dc-cell`. E265's transparent class needs one constructor of one field | agrees |
| erase's crossing arm, `erase.chiral:342-348` | the value arm at `:221` keeps the wrapper's cell in `dst` | E261 moved it to `:342-348`: erase now calls `cw-entry op`, the crossing's entry, and keeps the result in `dst` when the type is not `Unit` | agrees |
| the entry stub, `lib/lowering/tal/sys-linkage.chiral:95-106` | not in the design (E261 postdates it) | `cw-entry-fn c w k` builds `"<crossing> entry"` with k params forwarded to the wrapper as a tail call, k read off the first call's argument count (`lib/lowering/compile-emit.chiral:233-240`) | agrees: k = 3, and the wrapper takes `(sock, payload, fd)` in that order, the extern's own (`sock.port:68`) |
| the single authority, `sys-linkage.chiral:87-93` | `sys-bindings` derived from `crossing-wraps` | as assumed | agrees; one table edit, no second (design Q3) |
| H8, `compile-emit.chiral:262-323` | `ports->wrappers` drops a port with no row (`:223-228`) | now `ports->keys` at `:268-274`, same silent drop. Once the row lands, `sock-send-fd` in `prog/demo/profile-tomodachi.chiral:31` and `profile-node-render.chiral:14` permits its entry | agrees. The wrapper's own `ti-call` to `nb-sys-send-fd` is library code, outside the object scan (`:217-222`) |
| the table, `lib/lowering/tal/crossing-wraps.chiral:22-67` | 44 routing rows (the arc's corrected count, `docs/arcs/native-window-arc.md:89-92`) | 44 lines match `^  (cons (pair `; `"sock-send"` at `:46`, `"sock-recv"` at `:47`; the `nil` chain at `:67` | agrees; the row goes after `:47` and `:67` gains one `)` |
| the header, `crossing-wraps.chiral:1-10` | cites `lib/sys-linkage.chiral` and `native.py`, neither present (design `:91-101`) | unchanged, and it also cites `tests/test_effectful_lowering` and `test_e76`, Python oracles the tree cut | **constrains:** rewritten in step 2 (PRB-87, now this row's) |
| extern honesty, `lib/module/loader.chiral:472-474` (E204) | not in the design | refuses a pure-spined extern only when `cw-lookup crossing-wraps` finds its name (PRB-136, `records/lenses/problems.md:1913`) | agrees. Every in-tree declaration of `sock-send-fd` is `=>` (`sock.port:68`), so the new row refuses nothing live; a `->` redeclaration starts being refused, which is E204's intent |
| the compiler closure, `prog/compiler.prog` | `sys.chiral` and `crossing-wraps.chiral` inside it, via `erase.chiral:26` and `compile-emit.chiral:17` | both imports present at those lines | agrees: the build rule is owed (§3 step 2) |
| the gate's phase, design `:417` | Phase 33, under the first-free rule at `records/author-calls.md:63` | the rule is now `records/author-calls.md:73`. `run_phase 33` is E200's `span-over.sh` (`tools/test/run-tests.sh:387`). `run_phase` lines and SPEC claims run to 129 (E332, E334); 21-23 stay Lane B's and 8-12 the unported old-tree phases | **constrains:** Phase 130, re-grepped at step 0 |
| the gate's form, design `:315-328` | a Phase-20-shaped shell runner (`transport.sh`) over two roots under `prog/samples/` | since 2026-10-03 every gate is chirality and every gate row owes a run mutant (`records/author-calls.md:545`, `:546`, `:549`); a judge is a raw `.chiral` module holding no `extern` (`:698`), built by the promoted binary through `tools/test/judge.sh:51-58`, on E208's floor (`lib/evidence/gate-judge.chiral`). E240's gate is the crossing precedent: `prog/gate-open-ro.chiral`, `tools/test/open-ro.sh`, fixtures in `tools/test/samples/e240/` | **constrains:** the judgment moves into `prog/gate-send-fd.chiral`; the compile-run-judge shape is unchanged. Fixtures go under `tools/test/samples/e199/` on E240's precedent, so Phase 7 does not sweep them; the phase builds and runs them itself |
| the error trigger, design `:330-343` | owed by the SPEC: a closed peer may raise `SIGPIPE` before `sfd-err` | measured 2026-11-18 on this sandbox's kernel (6.12.109) with CPython's `socket.sendmsg` over a `socketpair`, the same syscall and cmsg: an fd of -1 or 999 returns `EBADF` (9) with no signal and leaves the peer's queue empty; a closed peer under `SIG_IGN` returns `EPIPE` (32); a closed peer under the default disposition kills the process, exit 141 (128 + `SIGPIPE`) | **constrains:** the error row's trigger is an unopened descriptor, `(adopt-fd -1)`, which raises no signal (the design's first way out). `adopt-fd` lowers to `nb-id` (`erase.chiral:166`) and runs (`tools/test/linear-mint.sh:253-262`). The closed-peer case is kept as two further rows that measure the hazard (§4 rows 3, 4) |
| the read side, design `:145-148` | `sock-recv` reads the payload back | measured the same way: `read(2)` on the receiving half returns the 16 payload bytes and the kernel drops the attached descriptor without installing it | agrees: the success row reads its payload with `sock-recv` (`nb-sock-recv-t`, one `read`) |

- **Constraints carried into §3:** tag 0 of the `op-lti` split is the error
  arm; `errno` is stored positive; the success row reads bytes, there is no
  count to read; the sys-lib entry goes after `:2930`, the table row after
  `:47`, each closing paren run gains one `)`; the header comment is rewritten
  in the same build; the gate is native at Phase 130 with fixtures under
  `tools/test/samples/e199/`.
- **Refusals:** none. Every target admits Shape A.

### Prior art

`records/findings.md` holds no row on `SCM_RIGHTS`, `sendmsg`, `EBADF`,
`SIGPIPE` or `MSG_NOSIGNAL` (`grep -n` for each, 2026-11-18). One published
system was read in this run, unpinned:

- **libwayland**, `src/connection.c` at
  `https://gitlab.freedesktop.org/wayland/wayland/-/raw/main/src/connection.c`
  (fetched 2026-11-18, `main`), `wl_connection_flush` at `:494-501`: one
  `sendmsg(connection->fd, &msg, MSG_NOSIGNAL | MSG_DONTWAIT)` carrying the
  cmsg; on any `len >= 0` it closes the queued fds (`close_fds`) and advances
  the byte tail by `len`, so a later iteration resends the remainder with no
  control message. That is Shape A's reading of a successful `sendmsg`: the
  descriptors moved, whatever the byte count. It also passes `MSG_NOSIGNAL`,
  the flag this crossing omits, so the Wayland client this row serves faces
  row 4's death when the compositor goes away.
- Its remainder loop bears on the design's §4 reading that a resent `msghdr`
  duplicates the descriptor: libwayland avoids the question by dropping the
  cmsg after the first success. The design's call does not rest on that
  reading (`:308-310`), so nothing here moves Shape A.

Owed research, one `FD` row: pin libwayland's `connection.c` and the Linux
`net/core/scm.c` path that returns `EBADF` for an unopened fd, so row 2's
expected value and the paragraph above stand on pinned text. The row rests on
this run's measurement until then.

## 3. Change plan (ordered, commit-sized)

### Step 0: re-measure (writes nothing)
- **Phase number:** grep `tools/test/run-tests.sh` (HEAD and working copy),
  `docs/elements/specs/` and `tools/test/*.sh` for `run_phase 130` and
  `Phase 130`. A claim found moves this gate to the next free number, and §4
  follows it.
- **Anchors:** `crossing-wraps.chiral` still holds no `sock-send-fd` row and
  44 routing rows; `nb-sock-send-fd` names nothing in `lib/` or `prog/`;
  `(ti-const 48 0)` occurs once inside `nb-sys-send-fd-t`'s span.
- **Base reading:** the four fixtures of step 1 compiled with today's
  `bin/chirality-bin` (2,118,008 bytes) each refuse with
  `no emitted label for entry compile-main`; record the blame text (it names
  a different extern, PRB-88). This is M1's red set observed on the shipped
  binary.
- **Size:** S.

### Step 1: the four fixtures
- **Target:** `tools/test/samples/e199/`, four roots, each
  `(import "prelude/prelude") (import "ports/ports")` and a
  `(def compile-main (=> I64 I64) …)`, every arm discharging every live cap
  (the `prog/samples/e125_send_recv_roundtrip.prog` discipline):
  - `send-ok.prog`: `socketpair` → `pool-create 4096` → `sock-send-fd a
    <16-byte payload> fd` → on `sfd-ok a2`, `sock-recv b 16` → `recv-r bs b3`
    with `bs` equal to the payload. Exit 42; 1 `sp-err`, 2 `sfd-err`,
    3 `recv-err`, 4 `recv-closed`, 5 mismatch. The pool closes with
    `pool-close 4096 pl`.
  - `send-badfd.prog`: `socketpair` → `sock-send-fd a <payload>
    (adopt-fd -1)` → on `sfd-err e a2 f2`, exit 42 when `e` is 9, else 2;
    `sfd-ok` exits 1. `f2` is discharged with `fd-close` (a `close(-1)`,
    harmless) and both halves with `sock-close`.
  - `send-closed-ign.prog`: `(signal 13 1)` (`SIG_IGN`, the built crossing at
    `lib/ports/process.port:18`, row `crossing-wraps.chiral:65`) →
    `socketpair` → `sock-close b` → `pool-create 4096` → `sock-send-fd a
    <payload> fd` → `sfd-err e …` exits 42 when `e` is 32, else 2; `sfd-ok`
    exits 1.
  - `send-closed-dfl.prog`: the same body with no `signal` call. Expected to
    die by `SIGPIPE` before any arm runs; its arms exit as the previous
    root's, so a run that returns is red.
  - Each header states its exit codes and why it discriminates, as
    `e127_sock_connect_err.prog:1-14` does.
- **Size:** S, ~100 lines.

### Step 2: the wrapper, its row, the header (compiler source)
- **Target:** `lib/lowering/tal/sys.chiral` and
  `lib/lowering/tal/crossing-wraps.chiral`, one commit.
- **Change, `sys.chiral`:** after `nb-sock-recv-t` (ending `:1020`), a header
  comment and

  ```
  (def nb-sock-send-fd-t TIFn
    (ti-fn "nb-sock-send-fd" 3 8
      (t-seq (ti-call 3 "nb-sys-send-fd" (cons 0 (cons 1 (cons 2 nil)))) ; r = sendmsg
      (t-seq (ti-const 4 0)
      (t-seq (ti-prim 5 (op-lti) 3 4)                 ; r < 0 ?  (true=tag0=ERROR)
        (ti-tcase 5 false
          (cons (pair (pair 0 nil)                     ; tag0 = sendmsg failed
            (t-seq (ti-prim 6 (op-sub) 4 3)            ; errno = 0 - r
            (t-seq (ti-cona 7 1 (cons 6 (cons 0 (cons 2 nil))))  ; (sfd-err errno sock fd)  tag1
              (ti-ret 7))))
          (cons (pair (pair 1 nil)                     ; tag1 = r >= 0: the fd moved
            (t-seq (ti-cona 6 0 (cons 0 nil))          ; (sfd-ok sock)  tag0
              (ti-ret 6)))
          nil))
          none))))))
  ```

  The header states: r0 sock, r1 payload cell, r2 fd; no `ti-sys`, so no E76
  row (the `:976-978` reason); any `r >= 0` is `sfd-ok`, a short count
  included, because `SendFdR` carries no count and the descriptor moved with
  the first byte (the libwayland reading, §2); flags stay 0, so a closed peer
  raises `SIGPIPE` and a caller that can meet one ignores it first (row 4).
  Then `(cons nb-sock-send-fd-t` after `:2930`, and one `)` added to `:2942`.
- **Change, `crossing-wraps.chiral`:** after `:47`,
  `(cons (pair "sock-send-fd"  "nb-sock-send-fd")  ; E199  one sendmsg + SCM_RIGHTS, 2-way`,
  and one `)` added to `:67`. Lines `:1-10` rewritten to the live shape:
  erase routes each crossing to its entry (the E261 paragraph already at
  `:12-19` stays); `sys-bindings` is derived from this table at
  `lib/lowering/tal/sys-linkage.chiral:87-93`, so a row added here owes no
  second edit; the erase image imports `tal-ssa` and so cannot import
  `sys-linkage`, which is why the table is a prelude-only leaf. No mention of
  `native.py` or the Python tests. Closes PRB-87.
- **Build rule:** both files sit in `prog/compiler.prog`'s closure, so
  `build-new → test → promote` per `docs/definitions/working-discipline.md:15-49`:
  generations from one blob until two consecutive are byte-identical, each
  under `ulimit -s unlimited`, a non-empty check before each `cmp`, stop at
  `C4`. The edit changes the routing table and adds a library function the
  emitter links, so the first agreement may land at `C2 == C3` (`:35-40`).
  Each generation runs through `tools/contain/contain.sh` at its 3072 MB
  default. One lib-touching build in flight across the tree at a time; a build
  on an older base is re-run on HEAD before it lands.
- **Land checks, same commit:** the four fixtures of step 1 built by `C(n)`
  and run by hand: 42, 42, 42, and a `SIGPIPE` death; Phase 5
  (`syscall-manifest.sh`) and Phase 37 (`extern-honesty.sh`) green;
  `prog/demo/wl-client.chiral` resolved under `lib:prog` with a stub
  `compile-main` that calls into it no longer refuses on `sock-send-fd`
  (recorded, not gated: `env-open` and others still refuse there, PRB-89).
- **Size:** M, ~35 lines of `lib/` plus the fixpoint.

### Step 3: the gate, Phase 130 (a later commit)
- **Target:** `prog/gate-send-fd.chiral` (the judge, entry
  `gate-send-fd-main`), `tools/test/send-fd.sh` (the front end), one
  `run_phase 130 "sock-send-fd lowers and runs (E199)" send-fd.sh` line in
  `tools/test/run-tests.sh`.
- **Change:** the front end copies `open-ro.sh`'s shape
  (`tools/test/open-ro.sh:33-148`): resolve each fixture under `lib:prog`,
  build it with `$CC`, build each mutant compiler over a scratch `lib/` with
  the def-span-anchored `edit_def` or `drop_line` (refused unless one line
  changed), rebuild the fixtures with it, then hand the judge its inputs on
  stdin as lines and run it last. The judge runs each fixture ELF through
  `gj-run` under its deadline and reads `gj-ran (ob-exit 42)` for rows 1 to 3
  and `gj-signaled 13` for row 4; a fixture with no ELF is compiled once by
  the judge to show why. Header lists rows and mutants as
  `prog/gate-open-ro.chiral:1-41` does. The judge declares no `extern` and no
  `porttype` (`records/author-calls.md:698`).
- `tools/test/run-tests.sh` carries another lane's uncommitted hunks today.
  The `run_phase` line lands on HEAD's copy (a worktree, or `git apply
  --cached` of the one hunk), never by sweeping theirs.
- **Size:** M, ~250 lines of judge, ~140 of front end, 1 suite line.

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]]: build-new, test, promote, generations from the same
> blob until two consecutive agree, a non-empty check before every `cmp`, a stop
> at `C4`. A comment-only edit counts. Step 3's judge is under `prog/` outside
> `prog/compiler.prog`'s closure and is built by `judge_build`; it moves no
> promoted binary.

## 4. Conformance gate

- **Baseline:** no fixture calls `sock-send-fd`; the shipped compiler refuses
  any root that does (step 0 records the text). No phase observes the
  crossing.
- **Expected:** the judge's rows hold.

| row | observes | expected |
|---|---|---|
| 1 | `send-ok`: `sendmsg` with a live memfd over a `socketpair`, payload read back by `sock-recv` | exit 42: `sfd-ok`, 16 bytes byte-identical at the peer |
| 2 | `send-badfd`: the descriptor is `(adopt-fd -1)` | exit 42: `sfd-err` with `errno` 9 (`EBADF`), both caps returned and discharged |
| 3 | `send-closed-ign`: peer closed, `SIGPIPE` ignored | exit 42: `sfd-err` with `errno` 32 (`EPIPE`) |
| 4 | `send-closed-dfl`: peer closed, default disposition | `gj-signaled 13`: the crossing does not mask `SIGPIPE`, the bound §1 states |
| M0 | each mutant below handed in once | four `mut` lines |

- **Mutants, each run** (all four expensive, a compiler build each,
  `records/author-calls.md:549`):

| mutant | edit, in a scratch `lib/` | pinned red set |
|---|---|---|
| M1 | the `"sock-send-fd"` row deleted from `crossing-wraps.chiral` (`drop_line`) | [1 2 3 4]: no fixture builds, the shipped refusal |
| M2 | inside `nb-sock-send-fd-t`, `(ti-prim 5 (op-lti) 3 4)` made `(ti-prim 5 (op-lti) 4 3)` | [1 2 3]: a success reads as `sfd-err`, a failure as `sfd-ok`; row 4 dies before the split |
| M3 | inside `nb-sock-send-fd-t`, `(ti-prim 6 (op-sub) 4 3)` made `(ti-prim 6 (op-sub) 3 4)` | [2 3]: `errno` reads -9 and -32 |
| M4 | inside `nb-sys-send-fd-t`, `(ti-const 48 0)` made `(ti-const 48 16384)` (`MSG_NOSIGNAL`) | [4]: the closed-peer send returns `EPIPE` instead of dying; rows 1 to 3 hold |

  M4 edits the floor crossing this element leaves alone. It is there because
  row 4 needs a mutant, and it shows the flags cell is the one lever between
  row 3's world and row 4's.

- **Census rule:** the gate holds no count;
  `docs/decisions/decision-census-gates.md` does not reach it.
- **Named phase:** Phase 130, `send-fd.sh`. Run standalone through
  `tools/contain/contain.sh -- bash tools/test/send-fd.sh`.
- **Stated bound:** the gate shows the crossing lowers, runs, reports each arm
  correctly and moves its payload. It does not show the descriptor arrived:
  nothing in the tree receives one (design `:145-154`).
- **Done when:** step 2 lands at a named fixpoint with its land checks green,
  and step 3 lands Phase 130 with rows 1 to 4 green and M1 to M4 each run on
  their pinned red sets.

## 5. Residue and links

- **Deliberately unbuilt:**
  - a short `sendmsg` reported as `sfd-ok` with the tail of the payload
    unsent: `SendFdR` has no count to carry it. A blocking stream send of 16
    bytes does not split, and the `ti-cona` arm is what the type admits. Owed a
    `PRB-` row naming `lib/ports/sock.port:50-52`; no owner holds it today.
  - `MSG_NOSIGNAL`: the crossing's flags stay 0 and row 4 pins the
    consequence. `prog/demo/wl-client.chiral` and any caller that meets a
    vanished peer owe a `(signal 13 1)` first, or a flags change to the floor
    crossing. Owed a `PRB-` row; no owner holds it today.
  - the server half, `sock-listen`, `sock-accept` and a `bind` extern: the
    design's proposed `native-window/W7` (`:207`) was never opened. GAP-36
    (`records/lenses/gaps.md:503`) names `native-protocol` to claim listen and
    accept.
  - receiving a descriptor: no `recvmsg` crossing, so the `st_ino` round trip
    of `docs/examples/E30-fd-passing.md:207-209` stays unreachable. The design's
    owed `GAP-` row (`:208`) is not in `records/lenses/gaps.md` today.
  - the skip-chain blame naming the wrong crossing: PRB-88, owner
    `enforcement/N1`; erase's refusal record: PRB-219, owner
    `baseline-alignment/AL12`.
  - a gate over `prog/demo/`: `native-window/W6`.
- **Records the land moves:** PRB-71 closes (owner `native-window/W5`,
  `records/lenses/problems.md:997`); PRB-87 closes with step 2's header;
  PRB-136's thirteen unrouted port externs become twelve (owner
  `enforcement/N71`); GAP-36's sixteen become fifteen. The `FD` row owed in §2
  goes through `research`.
- **Follow-on:** `native-window/W6`; W1 to W4 ride this crossing.
- **Related:** [[arcs/native-window-arc]] requirement 1, [[goals/native-stack]]
  condition 2, [[arcs/parts/native-window-W5]],
  `docs/examples/E30-fd-passing.md`, `docs/examples/E125-sock-use.md`,
  `docs/examples/E126-socketpair.md`,
  `docs/elements/specs/E240-read-only-open-declared-floor-SPEC.md` (the
  native crossing gate this one copies), [[banks/port]],
  [[banks/capability]].
