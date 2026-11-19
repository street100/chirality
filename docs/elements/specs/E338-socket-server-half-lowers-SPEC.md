---
element: E338
slug: socket-server-half-lowers
title: The socket server half lowers
design: arcs/parts/sys-face-SF5.md
status: draft
updated: 2026-11-18
---

# E338 SPEC: The socket server half lowers

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/sys-face-SF5.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

## 1. Deliverable

- **After this runs:** a program calling `sock-listen` and `sock-accept`
  compiles, emits and runs: `sock-listen` takes a pathname of 1 to 107 bytes
  holding no NUL, opens a `SOCK_STREAM | SOCK_CLOEXEC` unix socket, binds and
  listens on it, and returns `lis-r` or `lis-err` with nothing left open;
  `sock-accept` runs `accept4` with `SOCK_CLOEXEC` and returns `acc-r` with the
  listener and the connection, or `acc-err` with the listener back;
  `sock-connect` refuses the same paths before it opens a socket. A native
  judge in Phase 133 runs it, with eight mutants.
- **Chosen shape:** Shape A (design §5, `docs/arcs/parts/sys-face-SF5.md:263-269`):
  the declared face, fused at the floor over single-syscall helpers, the path
  guard in the routine, the listener returned on accept error. Pathname only
  (`:271-286`); the corpse kept on `lis-err` (Q5, `:322`); `AccR`'s error arm
  gains `(1 l LSock)` (Q4, `:321`); close-on-exec on both descriptors (Q6,
  `:323`); one guard shared with connect (Q8, `:325`). One element (`:359-364`).
- **Non-goals:** no `bind` extern (Q2, `:319`); no abstract-namespace address;
  no removal of a stale socket path (`sys-face/SF19`, `E149`); no peer
  credentials (Q13); no listener polling (`shrednet/SN7`); no AF_INET listen
  (`native-protocol/N3`); no close-on-exec on the client crossings
  (`tool-authority/TA4`); no change to `send-err` and `recv-err` (PRB-228) or to
  `sock-send`'s `SIGPIPE` (PRB-229); no errno in any message; no socket-file
  mode. No crossing is renamed.

## 2. What the code forces

Re-read 2026-11-18 at `e418ac92`. The design measured the same day; its
citations hold to within a line.

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| the floor helpers, on `nb-sys-connect-t` (`lib/lowering/tal/sys.chiral:1041-1044`) | three value-in, rax-out helpers for nr 49, 50, 288 | `nb-sys-socket-t` (`:1033-1036`) and `nb-sys-connect-t` are 3-param `ti-sys` bodies; a 4-argument `ti-sys` is built, `nb-sys-socketpair-t` passes four (`:916`) | agrees |
| `socket`'s type, `nb-sys-socket-t` | `SOCK_STREAM \| SOCK_CLOEXEC` in a register | the type is the caller's register 1 (`:1035`); `SOCK_CLOEXEC` is `02000000`, so the constant is 524289 | agrees |
| the packer, `nb-sa-un-pack-t` and `nb-sa-un-len-t` (`:1048-1071`) | reused by bind | both pure, taking the path cell; the comment at `:1059` already names "the future sock-listen bind". The addrlen is 2 + length + 1, so a 107-byte path gives 110, the size of `sockaddr_un` | agrees |
| the NUL search, `nb-bfind` (`lib/lowering/tal/bytes.chiral:381-385`) | `nb-bfind(cell, byte)` | `(ti-fn "nb-bfind" 2 4 …)` seeds `nb-bfind-from` (`:354`), a substring search: its second argument is a needle **cell**, matched through `nb-match` (`:330`). `sys.chiral:1719` passes a 4-byte cell | **constrains:** the guard builds a one-byte zero-filled cell with `ti-bnew` and searches for it |
| the comparisons | `>= 1`, `<= 107` | `op-lti`, `op-lei` and `op-eqi` are built (86, 11 and 70 uses in `lib/lowering/tal/`); a true comparison is tag 0, *"true=tag0"* (`sys.chiral:918`, `:1085`) | agrees |
| the fused wrapper family, `nb-sock-connect-t` (`:1078-1112`) | `socket`, then the address, close on failure, `ti-cona` assembly | as assumed: `(ti-call 13 "nb-sys-close" (cons 4 nil))` on connect failure (`:1101`); `conn-err` is tag 1 with an empty `Str` from `ti-bnew` of a zero register | agrees |
| the guard inside `nb-sock-connect-t` | about 10 lines | the body uses registers 0 to 16 in a frame of 17 | **constrains:** the guard takes registers 17 to 21 and the frame grows to 22, so the existing body stays byte-for-byte under one new `ti-tcase` arm |
| the sums, `lib/ports/sock.port:28-30`, `:41-43` | `acc-r` tag 0, `acc-err` tag 1; `lis-r` tag 0, `lis-err` tag 1 | as assumed; `acc-err` holds `(msg Str)` alone | **constrains:** `acc-err` becomes `(acc-err (msg Str) (1 l LSock))`, so the error `ti-cona` takes the message first and the listener second |
| the custody law, `sock.port:3-8` | the header states accept as the arm where the operand survives | the header states every `*-err` arm a corpse, "the bridge/kernel is done with the fd" | **constrains:** rewritten in step 2 to the native law: no arm returns a handle the crossing never minted, the wrapper closes what it opened, and `acc-err` returns a listener the kernel left valid; `send-err` and `recv-err` named as PRB-228's |
| the class of `LisR` and `AccR` (`lib/lowering/tal/erase.chiral:93-98`) | boxed sums | two constructors, each with a field: `dc-cell` | agrees |
| the carrier, `lib/lowering/compile-front.chiral:44` | `LSock` peels to a word | `(str-eq n "LSock")` is in `porttype-word?` | agrees |
| erase's crossing arm, `erase.chiral:342-348` | a value crossing keeps the wrapper's cell | `cw-lookup` then `cw-entry op`; a non-`Unit` result stays in `dst` | agrees |
| the entry stub, `lib/lowering/tal/sys-linkage.chiral:102-104` | not in the design | `cw-entry-fn c w k`, k from the first call's argument count (`lib/lowering/compile-emit.chiral:233-238`) | agrees: k = 1 for both crossings |
| the table, `lib/lowering/tal/crossing-wraps.chiral:22-67` | two rows | `"sock-connect"` at `:49`, the `nil` run at `:67` | agrees: the rows go after `:49` and `:67` gains two `)` |
| the E76 permit, `lib/lowering/tal/target-linux.manifest:20-72` | three rows | `nb-sys-socket` 41 at `:50`, `nb-sys-connect` 42 at `:51`, the `(nil)` run at `:72`. Numbers at `.planning/sources/LXSYSTBL64.txt:61` (bind 49), `:62` (listen 50), `:300` (accept4 288) | agrees: rows after `:51`, `:72` gains three `)`. The two wrappers and the guard issue no `ti-sys` and owe no row (the `:1022-1029` reason) |
| `sys-lib`, `sys.chiral:2907-2942` | six entries | `(cons nb-sa-un-len-t` at `:2927`, the closing run at `:2942` | agrees: six entries after `:2927`, `:2942` gains six `)` |
| H8 and the port gate, `compile-emit.chiral:265-273` | the rows end `ports->keys`' silent drop | `prog/demo/profile-node-sensor.chiral:13-14` names `sock-listen`, `sock-accept`, `lsock-close` | agrees |
| extern honesty, `lib/module/loader.chiral:472-474` (E204) | not in the design | refuses a pure-spined extern whose name has a row; both externs are `=>` (`sock.port:64-65`) | agrees: refuses nothing live |
| the one caller, `prog/demo/node-sensor.chiral:26` | one arm | `((acc-err em) (halt Unit …))`; no phase compiles `prog/demo/` (no hit for `node-sensor` under `tools/`), and the root's `env-open` has no row, so it cannot emit | **constrains:** the arm discharges `l` with `lsock-close` before `halt`; observed only by a land-check compile that must refuse at emit and never at check (§3 step 2) |
| the gate's phase, design `:288` | Phase 20 shape, number unpicked | `run_phase` lines reach 122, HEAD and working copy alike; SPECs claim 123 (E323) through 132 (E199, `docs/elements/specs/E199-sock-send-fd-lowers-tal-SPEC.md:76`); no SPEC, part or queue names 133 (grep 2026-11-18) | **constrains:** Phase 133, re-grepped at step 0 |
| the gate's form, design `:288-291` | a Phase-20 shell runner over roots under `prog/samples/` | every gate is chirality and every row owes a run mutant (`records/author-calls.md:545`, `:546`, `:549`); a judge is a raw `.chiral` module with no `extern` (`:698`), built by `tools/test/judge.sh:51-58` on E208's floor (`lib/evidence/gate-judge.chiral`). E240's gate is the crossing precedent: `prog/gate-open-ro.chiral`, `tools/test/open-ro.sh`, fixtures in `tools/test/samples/e240/`. `gj-run-argv` (`gate-judge.chiral:168`) runs a whole argv, and E240 already runs `/bin/sh -c 'exec "$0" …'` through it (`prog/gate-open-ro.chiral:23-25`) | **constrains:** the judgment goes into `prog/gate-sock-listen.chiral`; fixtures under `tools/test/samples/e338/` (E199's reason: Phase 7 does not sweep them); each fixture run as `/bin/sh -c 'cd "$1" && exec "$0"' <elf> <fresh dir>`, S2's adding `ulimit -n 5 &&` |
| NUL in a fixture's path | not in the design | the reader's escapes are `\n \t \" \\` (`lib/surface/sexp.chiral:179`); no `\0` | **constrains:** a fixture builds a NUL as `(bytes->str (bslice (pack-u16 0) 0 1))`, and a long path with `brepeat` (`lib/prelude/prelude.chiral:98-103`) |
| close-on-exec, design's bound (`:312-314`) | set and unobserved: `fcntl` takes a raw integer and an `LSock` yields none | the kernel hands out the lowest free descriptor (measured below), and `(fcntl 1 0 0)`, `F_DUPFD` of stdout, returns the lowest free number (`lib/ports/fd.port:36`, row `crossing-wraps.chiral:54`) | **constrains:** observed. A fixture learns the numbers its sockets will take with `F_DUPFD` probes closed through `adopt-fd` and `fd-close`, then reads `F_GETFD` on them (rows X1 to X3) |

**Measured 2026-11-18**, kernel 6.12.109 in this sandbox, through `ctypes`
calls to `socket`, `bind`, `listen`, `connect`, `accept4` and `fcntl` with the
packer's exact address and length (2 + length + 1, zero-filled). These are the
readings design `:294-295` and `:306-308` left to the SPEC.

- `somaxconn` reads 4096. The first free descriptor is 3. A
  `SOCK_STREAM | SOCK_CLOEXEC` socket takes 3, its `F_GETFD` reads 1; bind and
  `listen(128)` return 0.
- A client socket takes 4 and its `connect` returns 0 before any accept: the
  kernel queues the connection on the backlog (S1's ordering holds). Five bytes
  written; `accept4(l, 0, 0, SOCK_CLOEXEC)` takes 5, `F_GETFD` 1, and reads them.
- With the guard absent (mutant M2's reading): a leading-NUL name binds, 0, in
  the abstract namespace; a path with an interior NUL binds, 0, at the prefix,
  and the prefix file appears; an empty path binds, 0. A 108-byte path is
  `EINVAL` (-22) from the kernel either way, and a 107-byte path binds.
- A second bind on a live path and a bind on a path left by a closed listener
  are each `EADDRINUSE` (-98).
- S2: listener 3, client 4 with bytes written, `RLIMIT_NOFILE` set to 5:
  `accept4` returns `EMFILE` (-24) and leaves the connection queued. The client
  closed, `accept4` returns 4 and reads the bytes. With the listener closed
  first (Shape D, mutant M6's reading), the second `accept4` is `EBADF` (-9).

**Backlog: 128.** The face carries none (Q7, `:324`). `listen(2)` truncates a
larger value to `somaxconn` silently. 128 is libwayland's `listen` constant and
CPython's default cap: both from memory, unpinned, owed to the research row
below. The gate needs a backlog of 1.

- **Constraints carried into §3:** a one-byte needle cell for `nb-bfind`;
  connect's guard in registers 17 to 21; the `acc-err` field order
  (message, listener); each insertion point and closing-paren count above;
  `sock.port`'s header rewritten in the same build; `node-sensor`'s arm; Phase
  133, fixtures in `tools/test/samples/e338/`, each run in a fresh directory
  with a relative path; NUL through `pack-u16`; close-on-exec observed through
  `F_DUPFD` probes.
- **Refusals:** none. Every target admits Shape A.

### Prior art

`records/findings.md` holds no row on `AF_UNIX`, `accept4`, `SOCK_CLOEXEC`,
`somaxconn`, `unix(7)` or `listen(2)` (grep 2026-11-18). The design's prior art
(`:131-139`) stands unpinned: libwayland locks a `.lock` file, removes a stale
path and binds; Go's `net.Listen("unix")` removes the path on `Close`; Rust's
`UnixListener::bind` and CPython's `socket.bind` leave it to the caller. This
element is the last of these, with removal at `sys-face/SF19`. Accepting with
close-on-exec atomically (`accept4` and `SOCK_CLOEXEC`) is the same move E110
made for `open`.

Owed research, one `FD` row (design Q9, widened): pin `unix(7)` (the 108-byte
`sun_path`, the abstract namespace, directory permissions, `SO_PEERCRED`),
`accept(2)` (pending errors handed to accept, `EMFILE`), `listen(2)` (the
`somaxconn` truncation), libwayland's `wayland-server.c` socket setup (lock,
unlink, `listen(…, 128)`), and Go's and Rust's unix listeners. The gate rests on
the measurements above, not on those pages.

## 3. Change plan (ordered, commit-sized)

### Step 0: re-measure (writes nothing)
- **Phase number:** grep `tools/test/run-tests.sh` (HEAD and working copy),
  `docs/elements/specs/`, `docs/arcs/parts/` and `tools/test/*.sh` for
  `run_phase 133` and `Phase 133`. A claim found moves the gate to the next
  free number, and §4 follows it.
- **Anchors:** `crossing-wraps.chiral` holds no `sock-listen` or
  `sock-accept` row; `nb-sock-listen`, `nb-sock-accept`, `nb-sa-un-ok`,
  `nb-sys-bind`, `nb-sys-listen` and `nb-sys-accept4` name nothing in `lib/` or
  `prog/`; the manifest holds no row for 43, 49, 50 or 288; E199's step 2 has
  not landed in `sys-lib` or the table (if it has, the insertion points move by
  its lines and nothing else changes).
- **Base reading:** the three fixtures of step 1 compiled with today's
  `bin/chirality-bin` each refuse; record the text (it may name a different
  extern, PRB-88). This is M1's red set on the shipped binary.
- **Size:** S.

### Step 1: the three fixtures
- **Target:** `tools/test/samples/e338/`, three roots, each
  `(import "prelude/prelude") (import "ports/ports")` and a
  `(def compile-main (=> I64 I64) …)` returning 0, every arm discharging every
  live handle. Each prints one line per row to stdout with `print`, `<row> ok`
  or `<row> red <n>`, `n` naming the arm reached, so a mutant's red set reads
  row by row. Paths are relative; the judge runs each fixture in a fresh
  directory. `NUL` below is `(bytes->str (bslice (pack-u16 0) 0 1))`.
  - `listen-ok.prog`, rows X1, S1, X2: three `(fcntl 1 0 0)` probes give the
    three lowest free numbers `a < b < c`, each closed with
    `(fd-close (adopt-fd …))`. `sock-listen "s1.skt"`; X1: `(fcntl a 1 0)` is
    1. `sock-connect "s1.skt"`, `sock-accept l`; X2: `(fcntl c 1 0)` is 1.
    S1: `sock-send` of 16 known bytes on the client, `sock-recv` 16 on the
    accepted end, bytes equal; three closes. E127's success arm runs here
    against a live peer.
  - `refuse.prog`, rows R1 to R6, X3, A1, C1, each its own `case`:
    - R1 `(str-cat NUL "e338-r1")`, R2 `(str-cat "r2.skt" (str-cat NUL "x"))`,
      R3 a 108-byte path (`brepeat` of `"a"` 104 times, then `".skt"`), R4
      `""`: each `lis-err` is ok; a `lis-r l` closes `l` and prints red.
    - R5 and X3: two `F_DUPFD` probes give `a < b`, closed. `sock-listen
      "r5.skt"` holds `l`; a second `sock-listen "r5.skt"` is `lis-err` (R5);
      X3: `(fcntl b 1 0)` is -9, the failed socket closed. `l` closed.
    - R6: `sock-listen "r6.skt"`, `lsock-close`, `sock-listen "r6.skt"` again
      is `lis-err`.
    - A1: a 107-byte path (103 `"a"`, then `".skt"`) is `lis-r`; closed.
    - C1: `sock-listen "c1.skt"` holds `l`; `sock-connect (str-cat "c1.skt"
      (str-cat NUL "x"))` is `conn-err`; a `conn-r s` closes `s` and prints
      red. `l` closed.
  - `accept-emfile.prog`, rows P0, S2, run under `ulimit -n 5`: P0: two
    `F_DUPFD` probes return 3 and 4 and a third returns -24, so exactly two
    descriptors are free and the limit holds; the two closed. `sock-listen
    "s2.skt"` (3), `sock-connect` (4), `sock-send` of 16 bytes; S2: the first
    `sock-accept` is `acc-err m l2`; `sock-close` on the client frees 4; a
    second `sock-accept l2` is `acc-r l3 s`; `sock-recv s 16` returns the
    bytes; closes. A first accept that succeeds prints `S2 red` with its own
    code: the limit did not bite.
  - Each header states its rows, codes and why each discriminates, as
    `prog/samples/e127_sock_connect_err.prog:1-14` does.
- **Size:** S, about 170 lines.

### Step 2: the floor, the wrappers, the rows, the sum (compiler source)
- **Target:** `lib/lowering/tal/sys.chiral`,
  `lib/lowering/tal/target-linux.manifest`,
  `lib/lowering/tal/crossing-wraps.chiral`, `lib/ports/sock.port`,
  `prog/demo/node-sensor.chiral`, one commit.
- **Change, `sys.chiral`:** after `nb-sock-connect-in-t` (ending `:1153`), a
  header comment (E338; the three helpers each own an E76 row; the guard and
  the wrappers issue no `ti-sys`, the `:1022-1029` reason; the custody law of
  the two arms) and six defs:

  ```
  (def nb-sys-bind-t TIFn                       ; bind(fd, sa, len), nr 49
    (ti-fn "nb-sys-bind" 3 4
      (t-seq (ti-sys 3 49 (cons 0 (cons 1 (cons 2 nil))))
        (ti-ret 3))))

  (def nb-sys-listen-t TIFn                     ; listen(fd, backlog), nr 50
    (ti-fn "nb-sys-listen" 2 3
      (t-seq (ti-sys 2 50 (cons 0 (cons 1 nil)))
        (ti-ret 2))))

  (def nb-sys-accept4-t TIFn                    ; accept4(fd, addr, len, flags), nr 288
    (ti-fn "nb-sys-accept4" 4 5
      (t-seq (ti-sys 4 288 (cons 0 (cons 1 (cons 2 (cons 3 nil)))))
        (ti-ret 4))))

  ; nb-sa-un-ok(path) -> 1 when 1 <= len <= 107 and no byte is 0, else 0.
  (def nb-sa-un-ok-t TIFn
    (ti-fn "nb-sa-un-ok" 1 11
      (t-seq (ti-blen 1 0)
      (t-seq (ti-const 2 1)
      (t-seq (ti-prim 3 (op-lti) 1 2)               ; len < 1 ?  (true=tag0=refuse)
        (ti-tcase 3 false
          (cons (pair (pair 0 nil)
            (t-seq (ti-const 4 0) (ti-ret 4)))
          (cons (pair (pair 1 nil)
            (t-seq (ti-const 4 108)
            (t-seq (ti-prim 5 (op-lti) 1 4)         ; len < 108 ?  (true=tag0=fits)
              (ti-tcase 5 false
                (cons (pair (pair 0 nil)
                  (t-seq (ti-const 6 1)
                  (t-seq (ti-bnew 7 6)              ; one zero byte, the needle
                  (t-seq (ti-call 8 "nb-bfind" (cons 0 (cons 7 nil)))
                  (t-seq (ti-const 9 0)
                  (t-seq (ti-prim 10 (op-lti) 8 9)  ; no NUL ?  (true=tag0=ok)
                    (ti-tcase 10 false
                      (cons (pair (pair 0 nil) (ti-ret 6))
                      (cons (pair (pair 1 nil) (ti-ret 9))
                      nil))
                      none)))))))
                (cons (pair (pair 1 nil)
                  (t-seq (ti-const 6 0) (ti-ret 6)))
                nil))
                none))))
          nil))
          none)))))

  ; nb-sock-listen(path) -> LisR. lis-r=0 (1 l LSock), lis-err=1 (msg Str).
  (def nb-sock-listen-t TIFn
    (ti-fn "nb-sock-listen" 1 20
      (t-seq (ti-call 1 "nb-sa-un-ok" (cons 0 nil))    ; path guard
      (t-seq (ti-const 2 0)
      (t-seq (ti-prim 3 (op-eqi) 1 2)                  ; refused ?  (true=tag0)
        (ti-tcase 3 false
          (cons (pair (pair 0 nil)
            (t-seq (ti-bnew 4 2)
            (t-seq (ti-cona 5 1 (cons 4 nil))          ; (lis-err msg)
              (ti-ret 5))))
          (cons (pair (pair 1 nil)
            (t-seq (ti-const 4 1)                      ; AF_UNIX
            (t-seq (ti-const 5 524289)                 ; SOCK_STREAM | SOCK_CLOEXEC
            (t-seq (ti-const 6 0)
            (t-seq (ti-call 7 "nb-sys-socket" (cons 4 (cons 5 (cons 6 nil))))
            (t-seq (ti-prim 8 (op-lti) 7 6)            ; fd < 0 ?
              (ti-tcase 8 false
                (cons (pair (pair 0 nil)               ; nothing opened
                  (t-seq (ti-bnew 9 6)
                  (t-seq (ti-cona 10 1 (cons 9 nil))
                    (ti-ret 10))))
                (cons (pair (pair 1 nil)
                  (t-seq (ti-call 9 "nb-sa-un-pack" (cons 0 nil))
                  (t-seq (ti-bptr 10 9)
                  (t-seq (ti-call 11 "nb-sa-un-len" (cons 0 nil))
                  (t-seq (ti-call 12 "nb-sys-bind" (cons 7 (cons 10 (cons 11 nil))))
                  (t-seq (ti-prim 13 (op-lti) 12 6)    ; bind < 0 ?
                    (ti-tcase 13 false
                      (cons (pair (pair 0 nil)         ; close, then lis-err
                        (t-seq (ti-call 14 "nb-sys-close" (cons 7 nil))
                        (t-seq (ti-bnew 15 6)
                        (t-seq (ti-cona 16 1 (cons 15 nil))
                          (ti-ret 16)))))
                      (cons (pair (pair 1 nil)
                        (t-seq (ti-const 14 128)       ; backlog
                        (t-seq (ti-call 15 "nb-sys-listen" (cons 7 (cons 14 nil)))
                        (t-seq (ti-prim 16 (op-lti) 15 6)   ; listen < 0 ?
                          (ti-tcase 16 false
                            (cons (pair (pair 0 nil)   ; close, then lis-err
                              (t-seq (ti-call 17 "nb-sys-close" (cons 7 nil))
                              (t-seq (ti-bnew 18 6)
                              (t-seq (ti-cona 19 1 (cons 18 nil))
                                (ti-ret 19)))))
                            (cons (pair (pair 1 nil)   ; the fd word IS an LSock
                              (t-seq (ti-cona 17 0 (cons 7 nil))   ; (lis-r fd)
                                (ti-ret 17)))
                            nil))
                            none)))))
                      nil))
                      none)))))))
                nil))
                none)))))))
          nil))
          none)))))

  ; nb-sock-accept(l) -> AccR. acc-r=0 (l, s), acc-err=1 (msg, l): the
  ; listener survives a failed accept (design Q4).
  (def nb-sock-accept-t TIFn
    (ti-fn "nb-sock-accept" 1 8
      (t-seq (ti-const 1 0)
      (t-seq (ti-const 2 524288)                       ; SOCK_CLOEXEC
      (t-seq (ti-call 3 "nb-sys-accept4" (cons 0 (cons 1 (cons 1 (cons 2 nil)))))
      (t-seq (ti-prim 4 (op-lti) 3 1)                  ; r < 0 ?  (true=tag0=ERROR)
        (ti-tcase 4 false
          (cons (pair (pair 0 nil)
            (t-seq (ti-const 5 0)
            (t-seq (ti-bnew 6 5)
            (t-seq (ti-cona 7 1 (cons 6 (cons 0 nil)))   ; (acc-err msg l)
              (ti-ret 7)))))
          (cons (pair (pair 1 nil)
            (t-seq (ti-cona 5 0 (cons 0 (cons 3 nil)))   ; (acc-r l s)
              (ti-ret 5)))
          nil))
          none))))))
  ```

  The implementer counts the closing parens against the reader; the shapes,
  registers and constants above are the contract. The error arm's
  `(ti-const 5 0)` is a line of its own so mutant M6 replaces exactly it.
- **Change, `sys.chiral`, connect's guard:** `nb-sock-connect-t`'s frame 17
  becomes 22 and its body is wrapped, the old body unchanged as arm 1:

  ```
  (ti-fn "nb-sock-connect" 1 22
    (t-seq (ti-call 17 "nb-sa-un-ok" (cons 0 nil))   ; path guard
    (t-seq (ti-const 18 0)
    (t-seq (ti-prim 19 (op-eqi) 17 18)               ; refused ?  (true=tag0)
      (ti-tcase 19 false
        (cons (pair (pair 0 nil)
          (t-seq (ti-bnew 20 18)
          (t-seq (ti-cona 21 1 (cons 20 nil))        ; (conn-err msg)
            (ti-ret 21))))
        (cons (pair (pair 1 nil)
          <the body from (t-seq (ti-const 1 1) … to its last none)>)
        nil))
        none))))
  ```

  Its header gains "refuses an empty path, 108 bytes or more, or any NUL
  (`nb-sa-un-ok`) before it opens a socket". The comment at `:1059` reads
  "Shared with `nb-sock-listen`".
- **Change, `sys-lib`:** after `(cons nb-sa-un-len-t` at `:2927`, six lines
  `(cons nb-sock-listen-t`, `(cons nb-sock-accept-t`, `(cons nb-sa-un-ok-t`,
  `(cons nb-sys-bind-t`, `(cons nb-sys-listen-t`, `(cons nb-sys-accept4-t`;
  `:2942` gains six `)`.
- **Change, the manifest:** after `:51`,
  `(cons (sys-row "nb-sys-bind"          49)   ; E338: bind(fd, sockaddr_un, len) (LXSYSTBL64:61)`,
  `(cons (sys-row "nb-sys-listen"        50)   ; E338: listen(fd, 128) (LXSYSTBL64:62)`,
  `(cons (sys-row "nb-sys-accept4"      288)   ; E338: accept4(fd, 0, 0, SOCK_CLOEXEC) (LXSYSTBL64:300)`;
  `:72` gains three `)`.
- **Change, the table:** after `:49`,
  `(cons (pair "sock-listen"   "nb-sock-listen")    ; E338  server acquisition: guard+socket+bind+listen`,
  `(cons (pair "sock-accept"   "nb-sock-accept")    ; E338  accept4, the listener returned on error`;
  `:67` gains two `)`.
- **Change, `sock.port`:** `:30` becomes `(acc-err (msg Str) (1 l LSock)))`;
  `:3-8` restated: every fallible op carries its error in its result sum
  (E29); an error arm returns no handle the crossing never minted, and the
  crossing closes what it opened (`sock-connect`, `sock-listen`); an operand
  the kernel leaves valid comes back on the error arm (`acc-err` the `LSock`,
  E338; `sfd-err` the `Sock` and the `Fd`); `send-err` and `recv-err` still
  drop the `Sock` with its descriptor open, PRB-228.
- **Change, `node-sensor.chiral:26`:** `((acc-err em l2) (do (lsock-close l2)
  (halt Unit (str-cat "sensor: accept failed: " em))))`.
- **Build rule:** `sys.chiral`, the manifest, the table and `sock.port` are in
  `prog/compiler.prog`'s closure (`erase.chiral:26`, `compile-emit.chiral:17`),
  so `build-new → test → promote` per `docs/definitions/working-discipline.md`:
  generations from one blob until two consecutive are byte-identical, each
  under `ulimit -s unlimited` and through `tools/contain/contain.sh` at its
  3072 MB default, a non-empty check before each `cmp`, stop at `C4`. The edit
  adds library functions the emitter links and table rows erase reads, so the
  first agreement may land at `C2 == C3`. One lib-touching build in flight
  across the tree; a build on an older base is re-run on HEAD before it lands.
  E199's step 2 touches the same `sys-lib` run and table; whichever lands
  second rebases onto the first.
- **Land checks, same commit:** the three fixtures built by `C(n)` and run by
  hand, each in a fresh directory (`accept-emfile` under `ulimit -n 5`): every
  row `ok`. Phase 5 (`syscall-manifest.sh`) and Phase 37
  (`extern-honesty.sh`) green. `prog/demo/node-sensor.chiral` resolved under
  `lib:prog` with a stub `compile-main` calling `main` refuses at emit on an
  unlowered crossing (`env-open`, PRB-89) and never at check: recorded, not
  gated (`native-window/W6` owns a demo gate).
- **Size:** M, about 150 lines of `lib/`, 2 of `prog/demo/`, and the fixpoint.

### Step 3: the gate, Phase 133 (a later commit)
- **Target:** `prog/gate-sock-listen.chiral` (the judge, entry
  `gate-sock-listen-main`), `tools/test/sock-listen.sh` (the front end), one
  `run_phase 133 "the socket server half lowers and runs (E338)" sock-listen.sh`
  line in `tools/test/run-tests.sh`.
- **Change:** the front end copies `open-ro.sh`'s shape
  (`tools/test/open-ro.sh:33-148`): resolve each fixture under `lib:prog`,
  build it with `$CC`; for each mutant, build a compiler over a scratch `lib/`
  with the def-span-anchored `edit_def` or `drop_line` (refused unless exactly
  one line changed) and rebuild the three fixtures with it; make one fresh
  directory per fixture run; hand the judge its inputs on stdin as lines and
  run it last. The judge runs each fixture through `gj-run-argv` as
  `/bin/sh -c 'cd "$1" && exec "$0"' <elf> <dir>`, `accept-emfile` as
  `/bin/sh -c 'cd "$1" && ulimit -n 5 && exec "$0"' <elf> <dir>`, and reads
  each row as `ex-has "<row> ok"` over `ob-stdout` (`lib/evidence/expect.chiral`).
  A `gj-signaled` outcome is red for every row of that fixture and names its
  signal. A fixture with no ELF is compiled once by the judge to show why.
  `P0` red stops S2 from counting either way, as a named precondition. The
  header lists rows and mutants as `prog/gate-open-ro.chiral:1-41` does. The
  judge declares no `extern` and no `porttype` (`records/author-calls.md:698`).
- `tools/test/run-tests.sh` carries another lane's uncommitted hunks today.
  The `run_phase` line lands on HEAD's copy (a worktree, or `git apply
  --cached` of the one hunk), never by sweeping theirs.
- **Size:** M, about 300 lines of judge, 200 of front end, 1 suite line.

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]]: build-new, test, promote, generations from the same
> blob until two consecutive agree, a non-empty check before every `cmp`, a stop
> at `C4`. A comment-only edit counts. Step 1's fixtures and step 3's judge are
> outside `prog/compiler.prog`'s closure and move no promoted binary.

## 4. Conformance gate

- **Baseline:** no root calls `sock-listen` or `sock-accept`; the shipped
  compiler refuses any that does (step 0 records the text); no phase observes
  either crossing, and none observes `sock-connect`'s success arm.
- **Expected:** every row holds.

| row | fixture | observes | expected |
|---|---|---|---|
| X1 | listen-ok | `F_GETFD` on the listener's descriptor | 1, close-on-exec |
| S1 | listen-ok | listen, connect, accept, 16 bytes client to accepted end | `lis-r`, `conn-r`, `acc-r`, bytes identical, three closes |
| X2 | listen-ok | `F_GETFD` on the accepted descriptor | 1 |
| R1 | refuse | a leading NUL | `lis-err` |
| R2 | refuse | an interior NUL | `lis-err` |
| R3 | refuse | a 108-byte path | `lis-err` |
| R4 | refuse | an empty path | `lis-err` |
| R5 | refuse | a second listen on a live path | `lis-err` |
| X3 | refuse | `F_GETFD` on the number R5's socket took | -9, closed |
| R6 | refuse | a listen on the path a closed listener left | `lis-err` |
| A1 | refuse | a 107-byte path | `lis-r` |
| C1 | refuse | connect to a live listener's path with `NUL "x"` appended | `conn-err` |
| P0 | accept-emfile | two probes 3 and 4, a third -24 | the limit holds, two free |
| S2 | accept-emfile | accept at the limit, client closed, accept again | `acc-err` with the listener, then `acc-r`, bytes identical |
| M0 | | each mutant below handed in once | eight `mut` lines |

- **Mutants, each run** (each a compiler build, `records/author-calls.md:549`):

| mutant | edit, in a scratch `lib/` | pinned red set |
|---|---|---|
| M1 | the `"sock-listen"` row deleted from `crossing-wraps.chiral` (`drop_line`) | every row: no fixture builds, the shipped refusal |
| M2 | in `nb-sock-listen-t`, `(ti-call 1 "nb-sa-un-ok" (cons 0 nil))` made `(ti-const 1 1)` | [R1 R2 R4]: each binds (measured, §2); R3 stays green, the kernel's `EINVAL` |
| M3 | in `nb-sock-connect-t`, `(ti-call 17 "nb-sa-un-ok" (cons 0 nil))` made `(ti-const 17 1)` | [C1]: the kernel reads the path to the NUL and connects |
| M4 | in `nb-sa-un-ok-t`, `(ti-const 4 108)` made `(ti-const 4 107)` | [A1] |
| M5 | in `nb-sock-listen-t`, `(ti-call 14 "nb-sys-close" (cons 7 nil))` made `(ti-const 14 0)` | [X3]: the failed socket stays open, `F_GETFD` reads 1 |
| M6 | in `nb-sock-accept-t`, `(ti-const 5 0)` made `(ti-call 5 "nb-sys-close" (cons 0 nil))`, Shape D's close | [S2]: the second accept is `EBADF` (measured, §2) |
| M7 | in `nb-sock-listen-t`, `(ti-const 5 524289)` made `(ti-const 5 1)` | [X1] |
| M8 | in `nb-sock-accept-t`, `(ti-const 2 524288)` made `(ti-const 2 0)` | [X2] |

- **No mutant, by impossibility** (`:549` admits impossibility alone): the
  close on a failed `listen`. `listen(2)` on a freshly bound unix stream socket
  fails only with `EBADF`, `ENOTSOCK` or `EOPNOTSUPP`, none constructible from a
  descriptor the wrapper just opened as `SOCK_STREAM`, so no fixture reaches
  that arm.
- **Census rule:** the gate holds no count;
  `docs/decisions/decision-census-gates.md` does not reach it.
- **Named phase:** Phase 133, `sock-listen.sh`. Run standalone through
  `tools/contain/contain.sh -- bash tools/test/sock-listen.sh`.
- **Stated bound:** the gate shows both crossings lower, run, refuse each path
  class, close what they open on failure, set close-on-exec, and keep a
  listener through a failed accept. Two processes never meet: one process holds
  both ends (S1), which `shrednet/SN5` owes. Close-on-exec is read with
  `F_GETFD`, and no `exec` is run. R1 under M2 binds an abstract name every
  process in the network namespace shares, so two concurrent M2 runs can
  collide and turn R1 green under the mutant; the real wrapper never binds one.
  P0 assumes nothing opens a descriptor between the probes and the sockets,
  which holds for a single-threaded root whose runtime maps memory anonymously.
- **Done when:** step 2 lands at a named fixpoint with its land checks green,
  and step 3 lands Phase 133 with every row green and M1 to M8 each run on its
  pinned red set.

## 5. Residue and links

- **Deliberately unbuilt:**
  - removing a stale socket path: `sys-face/SF19` (`E149`); until it builds, a
    server restarting over its own path gets `lis-err` (R6).
  - the peer-credential crossing on `Sock` (`SO_PEERCRED`, design Q13): owed a
    row, unrostered, homed where `shrednet/SN23` or `SN7` can consume it.
  - polling a listener: `shrednet/SN7`.
  - AF_INET listen: `native-protocol/N3`.
  - close-on-exec on the client crossings (`sys.chiral:1081-1083`, `:1123-1125`,
    socketpair `:910-912`): `tool-authority/TA4`.
  - `send-err` and `recv-err` dropping the `Sock` with its descriptor open:
    PRB-228, owner `sys-face/SF15`. `sock-send`'s `SIGPIPE`: PRB-229, same
    owner.
  - an errno in `lis-err` and `acc-err`: the empty-message precedent
    (`sock.port:35-36`); unrostered.
  - tags written as literals in the new `ti-cona` bodies: `E300`
    (`lowering-and-emit/LE41`), PRB-190; S1, S2 and the R rows reach every arm
    built.
  - the socket file's mode under the umask: unrostered (design `:177`).
- **Owed research:** the one `FD` row in §2, through `research`.
- **Records the land moves:** E338 to `built` in `docs/elements/catalog.md`
  and `docs/elements/ledger.md`; E127's ledger cell
  (`docs/elements/ledger.md:213`), whose success arm S1 runs against a live
  peer; PRB-136's and GAP-36's unrouted counts drop by two, re-counted at land;
  the design's owed re-measures of `docs/arcs/sys-face-arc.md:81-82`, `:168`,
  `:182` and `docs/goals/own-web.md:76`, `:170-171`, which read `bind` missing.
  Owed a `doc-audit`: `docs/examples/E29-sockets.md:158`, `:202` (the old
  `acc-err` and its "listener is dead"), and the headers of
  `prog/samples/e127_sock_connect_err.prog:9-12` and
  `prog/samples/e129_sock_connect_in_refused.prog:11-12`, which call the server
  half deferred.
- **Follow-on:** `shrednet/SN5` (two processes over a listening address),
  `shrednet/SN7`, `sys-face/SF19`.
- **Related:** [[arcs/sys-face-arc]] requirements 1 and 6,
  [[goals/self-hosting]] condition 5, [[arcs/parts/sys-face-SF5]],
  `docs/elements/specs/E127-sock-connect-SPEC.md` and `E199-sock-send-fd-lowers-tal-SPEC.md` (the
  wrapper family and the gate form), `docs/elements/specs/E240-read-only-open-declared-floor-SPEC.md`,
  [[banks/port]], [[banks/capability]], [[banks/attack-position]] Shard 7.
