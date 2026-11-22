---
element: E406
slug: socket-write-that-neither-blocks
title: **A socket write that neither blocks nor signals**
design: arcs/parts/lowering-and-emit-LE84.md
status: audited
updated: 2026-11-22
---

# E406 SPEC: **A socket write that neither blocks nor signals**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/lowering-and-emit-LE84.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

## 1. Deliverable

- **After this runs:** a program calling `sock-try-send` compiles, emits and
  runs: a payload above 2240 B answers `(ts-err 90 s)` with no syscall and
  nothing written; any other payload goes out in one
  `sendto(fd, ptr, len, MSG_DONTWAIT | MSG_NOSIGNAL, NULL, 0)` (nr 44), split
  five ways into `TrySendR`, each arm handing the `Sock` back: `ts-sent`,
  `ts-full` (`EAGAIN`, nothing queued), `ts-cut` (unreachable under the bound),
  `ts-hup` (`EPIPE`, `ECONNRESET`) and `ts-err` (the positive errno). A native
  judge in Phase 190 runs it over a socketpair with sixteen run mutant
  compilers and one staged compiler. Separately, e278's fixtures `a1`, `a2`,
  `a4` carry no extern, with Phase 75's verdicts and red sets unchanged.
- **Chosen shape:** element 3 as rescoped at LE-41 and re-audited PASS
  (design `:409`, `:549-557`, `:618-659`): a crossing row `sock-try-send` to
  `nb-sock-try-send` in `sys.chiral`, one `sys-row` at 44, `TrySendR` and the
  extern on `sock.port` beside `sock-send`, tags in declaration order, the 2240
  B bound (the smallest `AF_UNIX` stream buffer, design `:341`, measured `:199-213`)
  tested before the call, no arm closing the descriptor. Decision 10 for the
  fixtures (`:376`), under the constraint §2 records.
- **Non-goals:** no edit to `lib/runtime/supervisor.chiral`, no deletion of
  `notify`, no alarm frame, no rung for any arm: the delivery, the frame, the
  address, the alarm in flight and the ladder are `alarm-response/AR1`, `AR3`
  and `AR4`'s (design `:341-347`), and nothing here reads or presumes `AR4`'s
  design. No `setsockopt` crossing, so no fixture stages the 4608 B
  `SO_SNDBUF` floor. No change to `sock-send` (its sendall and PRB-228's
  `send-err` stay `sys-face/SF15`'s), to `sock-send-fd` or to the `sock.port`
  header. No seqpacket or `AF_INET` socket. Elements 1 and 2 of the design
  (`E392`, `E393`) are their own SPECs.

## 2. What the code forces

Read 2026-11-22 at `e6e5bdb9`, and again at `9f7add21`, where `lib/`, `prog/`,
`bin/` and `tools/` are unchanged. `bin/chirality-bin` is `91c41919`
(2,232,703 B, `E339`'s promotion, `3e3f3f2c`). A prototype of step 2 was built
on shredtower through `tools/contain/remote.sh -m 3072` on a clean clone (kernel
7.3.5, `wmem_default` 212992, peak 642 MB), with step 1's fixtures and every
mutant of §4 run against it; sources and logs, no ELF, in
`records/probes/session-5ac3cc62-e406-spec.tar.xz` (`run2.log`). The table cites
that run as "the probe".

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| the wrapper's syscall, on `nb-sock-send-rest-t` (`lib/lowering/tal/sys.chiral:1049-1072`) | one `sendto`, nr 44, `ptr` and `len` from `ti-bptr` and `ti-blen` (design `:409`) | a six-argument `ti-sys 44` with `NULL, 0` passed as one zero register twice (`:1060`); `nb-sock-send-t` takes `ti-bptr` and `ti-blen` of the payload (`:995-1003`) | agrees: flags 16448 in place of 16384, no allocation between `ti-bptr` and the call |
| the five-way split | `r = len` sent, `-11` full, `0 <= r < len` cut, `-32` or `-104` hup, else err (`:409`) | a `ti-tcase` arm has no join; every arm runs to its own `ti-ret` (`nb-sock-recv-t`, `:1009-1036`). Comparisons answer `Bool`, true at tag 0 (`:969`) | **constrains:** `r = len` is tested first, so an empty payload (`r = 0 = len`) is `ts-sent` before the cut test reads `0 <= r`; `ts-hup` is built in two arms, one per errno; seven nested tests in one def of 26 registers, no helper. The probe's prototype parsed, its `t-seq`, `ti-tcase`, `cons`, `pair`, `ti-cona` and `ti-sys` arities checked by a script (`sx.py`) |
| the sum and extern, `lib/ports/sock.port` | `TrySendR` and `(extern sock-try-send (=> (1 s Sock) Bytes TrySendR))` beside `sock-send` | `SendR` at `:50-52`, `sock-send` at `:95`; the header says each sum's own comment states which arms return what (`:3-11`) | agrees: the sum before `SendR` with its own comment, the extern after `sock-send`'s line, the header untouched |
| the names | `TrySendR`, `ts-sent` … `ts-err`, `sock-try-send`, `nb-sock-try-send` | none occurs under `lib/`, `prog/` or `tools/` | agrees |
| `sys-lib`, `sys.chiral:3380-3428` | one entry | `(cons nb-sock-send-fd-t` at `:3411`; the closing run on `:3428` | agrees: the entry after it, the run gaining one `)` |
| the E76 permit, `lib/lowering/tal/target-linux.manifest:20-77` | `nb-sock-try-send 44`, as `nb-sock-send-rest` has (design `:409`) | `nb-sock-send-rest 44` at `:49`; H7 refuses an unregistered `ti-sys` in any image (`tools/test/syscall-manifest.sh:13`) | agrees: one row after `:49`, the run on `:77` gaining one `)` |
| the table, `lib/lowering/tal/crossing-wraps.chiral:22-71` | one row | `"sock-send-fd"` at `:48`; the run on `:71` | agrees: one row after `:48`, one `)` |
| the entry stub and extern honesty | not in the design | `cw-entry-fn` forwards the first call's argument count (`lib/lowering/compile-emit.chiral:247-251`); a pure spine on a routed name is refused (`lib/typing/diag.chiral:514`) | agrees: two arguments, `=>` |
| the hand map, `tools/syscall-map/syscall-map.py:143-155` | not in the design | `"sock-recv-fd": ["recvmsg"],` alone on `:153`; `docs/definitions/syscall-map.md:74` reads row 44 `FACED` through `sock-send sock-send-fd` | **constrains:** a new line after `:153`, the doc regenerated with `--md` |
| the image | not in the design | `sys-lib` is linked whole into every image (design `:303`); the entry goes mid-list | **constrains:** every root's bytes move. The probe: `C1` 2,249,087 B, `C1 != C2`, `C2 == C3`. Phase 25's `E185_BASE_REV` (`tools/test/apply-word.sh:147`), Phase 61's `@Q@` (`prog/gate-region-buffer.chiral:331`) and Phase 58's corpus (`tools/test/effect-row.sh --record`) moved under `E339` for the same cause (`3e3f3f2c`) and are re-read here |
| the baseline refusal | not in the design | the shipped binary over step 2's `sock.port` refuses each fixture with *"no emitted label for entry compile-main \| skip chain for compile-main: compile-main: extern does not lower: socketpair"* (the probe) | **constrains:** the record names `socketpair`, the first crossing in the def, where `sock-try-send` is the op with no row: the forward scan omits crossings (design `:72-73`), `lowering-and-emit/LE43`'s (`E303`). M1's red set reads the same text |
| a fixture's socket | a socketpair filled to `ts-full` (design `:556`) | `socketpair` is `AF_UNIX`, `SOCK_STREAM` (`sock.port:89-91`); no crossing sets a socket option | **constrains:** every row runs at the host's default send buffer, where the stream cut bound is 36544 B, not 2240 B (design `:210`). FILL2240 can never be cut there whatever the routine does; the bound is gated by OVER and FILL2240 from both sides, the cut arm by a staged compiler (§4). No fixture reaches the floor another way: `wmem_default` is one host-wide value, and a write to it from a fresh network namespace is refused (the SPEC audit's probe, `records/probes/session-5ac3cc62-e406-audit.tar.xz`, `floor.log`). Under the bound no buffer size reaches `ts-cut`: at the floor 2240 B was never cut over every prefill offset and 2241 B was cut 2239 times in 2240 (the same probe, as design `:210` measured) |
| the floor under `wmem_default` (owed to this step, design `:654`) | the smallest buffer is 4608 B | `wmem_default` is a `proc_dointvec_minmax` sysctl with `.extra1 = &min_sndbuf`, `min_sndbuf = SOCK_MIN_SNDBUF` (`net/core/sysctl_net_core.c:33`, `:692-698` at v6.12.109, fetched from a mirror, unpinned) | agrees: no host setting lowers a stream buffer below the floor `LXSOCKCOREC:1328` names. The pin is owed (§5) |
| e278's fixtures, decision 10 (`:376`) | `e`, `g`, `h` become defs at their declared types; where the type has no closed inhabitant (`a4`'s `g`), the declaration gains the argument that supplies one | `(def e (-> (w b Bool) (case b (true I64) (false Str))) (lam (b) (case b (true 0) (false ""))))` and its `a2`, `a4` siblings are refused at load, *"load: type mismatch"* (the probe, `run1.log` part A), as `LE85`'s probe p9 measured (`docs/arcs/parts/lowering-and-emit-LE85.md:153-157`): the checker refines no expected type by a case on a variable, so `a1`'s `e` and `a2`'s `g` have no closed inhabitant either | **constrains:** decision 10's own rule applies to all three producers: each gains a parameter `(w v <the case>)` and returns it, and each caller passes one (`d`, `t` gain the parameter; `t`'s reduced call passes `5`). The probe ran Phase 75 over those texts on the shipped binary: 30 passed, 0 failed, MC1 to MC4 and the five witness mutants each on their pinned red set, MC4's `[A4]` included. The design's "at their declared types" is false for `a1` and `a2`, owed to its next revisit (§5) |
| `E389` (`LE85`) | the fixtures after it (design `:463`) | `E389` is `specced` (`docs/arcs/lowering-and-emit-arc.md:726`); under the shipped binary the three roots compile with their case-typed defs skipped under C3 | agrees: step 4 waits for `E389` built, the order the design took; the code does not force it, the check step 4 reads (no skip record in the three roots) does |
| `E359`, `E360`, `E262`, `E366`, `E300` | whichever lands second carries the rows (design `:414-417`) | none is built: no `seal-safe-crossings`, `adm-excluded` or `known-externs` under `lib/` | agrees: nothing to carry now. Each one's step 0 recounts `crossing-wraps` (`docs/elements/specs/E359-unchecked-code-runs-only-under-SPEC.md:228-229`; `E360`'s *"A crossing added later is out until a commit classifies it"*, its SPEC `:113`) and meets this row: nameable at syscall 44, which `nb-sock-send-rest` already issues; seal-safe, since it sets no id, attaches no tracer and maps nothing; its `E262` text the extern verbatim, family `kf-cross` |
| `AR4` | nothing here presumes its design (task, design `:462`) | `supervisor.chiral` is not a target; no fixture imports `runtime/supervisor` | agrees |
| the gate's phase | a phase of its own | `run_phase` lines reach 165 (`tools/test/run-tests.sh:442`); SPECs claim through 189 (`E405`); `Phase 190`, `phase 190` and `run_phase 190` occur nowhere under `docs/`, `records/`, `.planning/`, `tools/`, `lib/` or `prog/`, working tree included | **constrains:** Phase 190, re-grepped at step 0 |
| the gate's form | a phase whose rows fill, read, refuse and hang up (design `:556`) | `E199`'s gate is the template: judge `prog/gate-send-fd.chiral` on `lib/evidence/gate-judge.chiral`'s `gj-run` (`:163`), front end `tools/test/send-fd.sh` with `edit_def` (one line in one def's span) and the row rename for a table mutant (`:16-24`); Phase 7 sweeps only `lib/` and `prog/` (`run-tests.sh:183-184`) | agrees: judge `prog/gate-try-send.chiral`, front end `tools/test/try-send.sh`, fixtures `tools/test/samples/e406/` |

- **Constraints carried into §3:** `r = len` tested first and `ts-hup` built
  twice; insertion points named and closing runs counted on HEAD; the hand-map
  line and the regenerated doc; the image re-pins (Phases 25, 58, 61) and the
  first agreement at `C2 == C3`; the baseline refusal names `socketpair`; the
  gate at the default buffer with a staged compiler for the cut arm; e278's
  producers as identities over a supplied value, callers passing one; step 4
  after `E389`; Phase 190.
- **Refusals:** one, of decision 10's letter and not its shape: *"defs at
  their declared types"* is refused at load for `a1`'s `e` and `a2`'s `g` as
  for `a4`'s `g`. The decision's own no-inhabitant rule covers all three, and
  `LE85` names an identity as the one producer besides an extern
  (`docs/arcs/parts/lowering-and-emit-LE85.md:153-157`). Reported to the
  design's next revisit (§5). Every other target admits the chosen shape.

### Prior art

The one-attempt write in an event loop is libwayland's flush,
`MSG_NOSIGNAL | MSG_DONTWAIT` on every send (`WLCONNC:495`, FD-206,
`records/findings.md:6055`); the kernel raises `SIGPIPE` only when nothing was
sent and the flag is clear (`LXAFUNIXC:2390`, FD-206); one-way delivery of a
fired timer with the owner re-arming is FD-244 (`records/findings.md:6879`).
The design re-audit queried `records/findings.md` for `MSG_DONTWAIT`, `EAGAIN`,
`non-blocking send`, `short write`, `partial write`, `sndbuf` and `SO_SNDBUF`
(design `:262-265`, `:650-654`); this run queried `wmem_default` and
`min_sndbuf` (no row) and read the sysctl's clamp from source, unpinned. What
libwayland does with `EAGAIN` stays owed to `AR4` (design `:265`). FD-206's
sentence that a payload under half the send buffer is one buffer omits the
`:2317` cap (design `:652-654`), owed a correction by the findings' holder.

## 3. Change plan (ordered, commit-sized)

Every build and every gate run goes to shredtower through
`tools/contain/remote.sh` (default cap 3072 MB): the VM builds nothing. A run
that lands is made from a git worktree of HEAD carrying only this element's
edits, shipped with `remote.sh -w`, so no other lane's uncommitted hunk travels;
a binary comes back with `-o` and its sha256 is checked against the hash the
remote run printed before it is promoted.

### Step 0: re-measure (writes nothing)
- **Phase number:** grep `tools/test/run-tests.sh` (HEAD and working copy),
  `docs/`, `records/`, `.planning/`, `lib/`, `prog/` and `tools/test/*.sh` for
  `run_phase 190`, `Phase 190`, `phase 190`. A `run_phase 190` line, or a claim
  committed before this SPEC's, moves the gate to the next free number and §4
  follows it.
- **Anchors:** `sock-try-send`, `nb-sock-try-send`, `TrySendR` and the five
  constructor names name nothing in `lib/`, `prog/` or `tools/`;
  `(cons nb-sock-send-fd-t` occurs once in `sys-lib`; the manifest's
  `nb-sock-send-rest` row, the table's `"sock-send-fd"` row and the hand map's
  `"sock-recv-fd"` line occur once each. A line number above is the reading at
  `9f7add21`; step 2 moves line numbers only.
- **Landed since:** record whether `E359`, `E360`, `E262`, `E366` or `E300`
  has landed. Each that has gets its row for this crossing in step 2's commit,
  as §2's row states (nameable at 44, seal-safe, `kf-cross` text, a named
  constructor in place of `ti-cona`'s literal tag under `E300`). Record whether
  `E389` is built, for step 4.
- **Baseline reading:** step 1's six fixtures, built by the shipped binary over
  a `lib/` holding step 2's `sock.port` edit alone, each refuse with the text §2
  records. This is §4's baseline.
- **Size:** S.

### Step 1: the six fixtures
- **Target:** `tools/test/samples/e406/fill24.prog`, `fill2240.prog`,
  `over.prog`, `big.prog`, `hup.prog`, `empty.prog`. Outside
  `prog/compiler.prog`'s closure: no build rule.
- **Change:** the probe's texts (`fx/` in the archive), each importing
  `prelude/prelude` and `ports/ports`, with a header naming its row of §4, what
  it observes and its exit codes. Each defines `FillR` (`fill-r k why s`, why 0
  `ts-full`, 1 `ts-cut`, 2 `ts-hup`, 100 plus the errno `ts-err`, 99 a cap of
  1,000,000 sends) and `DrainR`, a `fill` that sends one payload until an arm
  other than `ts-sent`, and a `drain` that reads to end of stream summing bytes.
  - `fill24`, `fill2240`: a socketpair; payload `(brepeat (str->bytes "x") N)`;
    `fill` to `ts-full` after k > 0 sends; one frame read on `b`; one more
    `sock-try-send` on the returned `Sock`, `ts-sent`; `a` closed, `b` drained
    to `(k + 1) * N` bytes. 42, else `10 + why` or a named code.
  - `over`, `big`: 2241 B and 400,000 B. 42 when the first send is `ts-err 90`,
    a 24 B send on the returned `Sock` is `ts-sent` and `b` drains 24 bytes, so
    the refused payload wrote nothing. 43 when the first send is `ts-cut n` with
    0 < n < the payload and `b` drains exactly n, which only a compiler with the
    bound lifted reaches.
  - `hup`: `b` closed, no `signal` call, so `SIGPIPE` keeps its default
    disposition; two sends on the threaded `Sock`, `ts-hup` each. 42; 10 when
    the second reads `EBADF` (the descriptor closed by an arm).
  - `empty`: a zero-byte payload is `ts-sent` to an open peer and, after `b`
    closes, `ts-hup` (design `:409`, measured `:212`). 42.
- **Size:** S, about 330 lines of fixture.

### Step 2: the crossing (compiler source)
- **Target:** `lib/lowering/tal/sys.chiral`,
  `lib/lowering/tal/target-linux.manifest`,
  `lib/lowering/tal/crossing-wraps.chiral`, `lib/ports/sock.port`,
  `tools/syscall-map/syscall-map.py` with `docs/definitions/syscall-map.md`
  regenerated, one commit.
- **Change, `sys.chiral`:** before the comment `; E339 -- sock-recv-fd: one
  recvmsg (47)` (after `nb-sock-send-fd-t`), a header comment and one def; the
  registers, constants and shape are the contract, as built and run by the
  probe (`apply.py` in the archive):

  ```
  ; E406 -- nb-sock-try-send(sock, bytes): the write AR4's delivery issues under
  ; records/author-calls.md:816 (d). One sendto(fd, ptr, len, MSG_DONTWAIT |
  ; MSG_NOSIGNAL, NULL, 0), nr 44, of a payload no longer than 2240 B, the
  ; smallest AF_UNIX stream buffer (LXAFUNIXC:2313-2317 at the SO_SNDBUF floor,
  ; LXSOCKCOREC:1328), so a send is one buffer, queued whole or refused. Above
  ; it, ts-err 90 (EMSGSIZE, seqpacket's own answer) with no call. r = len is
  ; tested first, so an empty payload to an open peer is ts-sent. ts-cut is
  ; unreachable under the bound and kept so the split is total. EINTR cannot
  ; come back under MSG_DONTWAIT (LXSOCKCOREC:2923-2927) and would be ts-err.
  ; No arm closes the descriptor: the kernel leaves it valid on every return.
  ; Issues ti-sys 44 -> its own E76 row (nb-sock-try-send->44). TrySendR tags:
  ; ts-sent 0, ts-full 1, ts-cut 2, ts-hup 3, ts-err 4.
  (def nb-sock-try-send-t TIFn
    (ti-fn "nb-sock-try-send" 2 26
      (t-seq (ti-bptr 2 1)                                ; ptr
      (t-seq (ti-blen 3 1)                                ; len
      (t-seq (ti-const 4 2240)                            ; the bound
      (t-seq (ti-prim 5 (op-lti) 4 3)                     ; 2240 < len ?  (true=tag0=REFUSE)
        (ti-tcase 5 false
          (cons (pair (pair 0 nil)                         ; tag0: above the bound, no call
            (t-seq (ti-const 6 90)                        ; EMSGSIZE
            (t-seq (ti-cona 7 4 (cons 6 (cons 0 nil)))    ; (ts-err 90 sock)  tag4
              (ti-ret 7))))
          (cons (pair (pair 1 nil)                         ; tag1: one buffer at most
            (t-seq (ti-const 8 16448)                     ; MSG_DONTWAIT|MSG_NOSIGNAL
            (t-seq (ti-const 9 0)
            (t-seq (ti-sys 10 44 (cons 0 (cons 2 (cons 3 (cons 8 (cons 9 (cons 9 nil)))))))  ; sendto(fd, ptr, len, flags, NULL, 0)
            (t-seq (ti-prim 11 (op-eqi) 10 3)             ; r = len ?  (true=tag0=SENT)
              (ti-tcase 11 false
                (cons (pair (pair 0 nil)
                  (t-seq (ti-cona 12 0 (cons 0 nil))      ; (ts-sent sock)  tag0
                    (ti-ret 12)))
                (cons (pair (pair 1 nil)
                  (t-seq (ti-prim 13 (op-lei) 9 10)       ; 0 <= r ?  (true=tag0=CUT)
                    (ti-tcase 13 false
                      (cons (pair (pair 0 nil)
                        (t-seq (ti-cona 14 2 (cons 10 (cons 0 nil)))   ; (ts-cut r sock)  tag2
                          (ti-ret 14)))
                      (cons (pair (pair 1 nil)
                        (t-seq (ti-const 15 -11)
                        (t-seq (ti-prim 16 (op-eqi) 10 15)              ; EAGAIN ?
                          (ti-tcase 16 false
                            (cons (pair (pair 0 nil)
                              (t-seq (ti-cona 17 1 (cons 0 nil))        ; (ts-full sock)  tag1
                                (ti-ret 17)))
                            (cons (pair (pair 1 nil)
                              (t-seq (ti-const 18 -32)
                              (t-seq (ti-prim 19 (op-eqi) 10 18)        ; EPIPE ?
                                (ti-tcase 19 false
                                  (cons (pair (pair 0 nil)
                                    (t-seq (ti-cona 20 3 (cons 0 nil))  ; (ts-hup sock)  tag3
                                      (ti-ret 20)))
                                  (cons (pair (pair 1 nil)
                                    (t-seq (ti-const 21 -104)
                                    (t-seq (ti-prim 22 (op-eqi) 10 21)  ; ECONNRESET ?
                                      (ti-tcase 22 false
                                        (cons (pair (pair 0 nil)
                                          (t-seq (ti-cona 23 3 (cons 0 nil))   ; (ts-hup sock)  tag3
                                            (ti-ret 23)))
                                        (cons (pair (pair 1 nil)
                                          (t-seq (ti-prim 24 (op-sub) 9 10)    ; errno = 0 - r
                                          (t-seq (ti-cona 25 4 (cons 24 (cons 0 nil)))   ; (ts-err errno sock)  tag4
                                            (ti-ret 25))))
                                        nil))
                                        none))))
                                  nil))
                                  none))))
                            nil))
                            none))))
                      nil))
                      none)))
                nil))
                none))))))
          nil))
          none)))))))
  ```

  and `(cons nb-sock-try-send-t` on its own line after `(cons nb-sock-send-fd-t`
  in `sys-lib`, the closing run gaining one `)`.
- **Change, the manifest:** `(cons (sys-row "nb-sock-try-send"     44)   ; E406:
  sock-try-send, sendto MSG_DONTWAIT|MSG_NOSIGNAL` after the `nb-sock-send-rest`
  row; the closing run gains one `)`.
- **Change, the table:** `(cons (pair "sock-try-send" "nb-sock-try-send") ;
  E406  one sendto, no wait, no signal, 5-way` after the `"sock-send-fd"` row;
  the closing run gains one `)`.
- **Change, `sock.port`:** before `(data SendR ()`,

  ```
  ; a write that neither blocks nor signals (E406): one sendto under
  ; MSG_DONTWAIT and MSG_NOSIGNAL of at most 2240 B, the smallest stream
  ; buffer, so it is queued whole or refused. Every arm returns the Sock: the
  ; kernel leaves the descriptor valid on each. ts-sent: all of it queued (an
  ; empty payload to an open peer too). ts-full: EAGAIN, nothing queued.
  ; ts-cut: unreachable under the bound; if it comes, the stream's framing is
  ; lost, so close the Sock (sfd-cut's rule). ts-hup: EPIPE or ECONNRESET, the
  ; peer is gone. ts-err: the positive errno; 90 (EMSGSIZE) for a payload above
  ; 2240 B, with nothing written. Tags in declaration order: ts-sent 0,
  ; ts-full 1, ts-cut 2, ts-hup 3, ts-err 4.
  (data TrySendR ()
    (ts-sent (1 s Sock))
    (ts-full (1 s Sock))
    (ts-cut  (n I64) (1 s Sock))
    (ts-hup  (1 s Sock))
    (ts-err  (errno I64) (1 s Sock)))
  ```

  and `(extern sock-try-send (=> (1 s Sock) Bytes TrySendR))` after the
  `sock-send` extern. The header is untouched.
- **Change, the hand map:** `    "sock-try-send": ["sendto"],` on a line of its
  own after `"sock-recv-fd"`'s; `docs/definitions/syscall-map.md` regenerated
  with `--md` from HEAD, row 44 reading the three faces.
- **Build rule:** `sys.chiral`, the manifest, the table and `sock.port` are in
  `prog/compiler.prog`'s closure, so `build-new → test → promote` per
  `docs/definitions/working-discipline.md`: generations from one blob until two
  consecutive are byte-identical, each under `ulimit -s unlimited` and inside
  `contain.sh` on shredtower through `remote.sh -w -m 3072`, a non-empty check
  before each `cmp`, a stop at `C4`. The change adds a routine the emitter links
  into every image, so the first agreement lands at `C2 == C3`; the probe read
  `C1 != C2`, `C2 == C3` at 2,249,087 B, each generation about 2 s. One
  lib-touching build in flight across the tree (the queue's lock); a build on
  an older base is re-run on HEAD before it lands.
- **Land checks, same commit:** the six fixtures built by `C(n)` and run: 42
  each. Phase 5 (`syscall-manifest.sh`) and Phase 37 (`extern-honesty.sh`)
  green.
- **Re-pins for the image move, same commit:** read Phase 61 (its `@Q@`) and
  Phase 58 (its corpus) under `C(n)`; each that moved is re-pinned as `E339`
  did (`3e3f3f2c`: `@Q@` by hand, the corpus with `effect-row.sh --record`),
  green at base and red only under the new binary. Phase 25's `E185_BASE_REV`
  moves to this landing commit in the next commit, as `E199` and `E339` did.
  The full suite runs once on shredtower against the saved baseline, by the one
  agent on the gate.
- **Size:** M, about 95 lines of `lib/` (the def and comment 75, the sum 16,
  three rows, one extern), 1 line of `tools/`, the regenerated doc, and the
  fixpoint.

### Step 3: the gate, Phase 190 (a later commit)
- **Target:** `prog/gate-try-send.chiral` (the judge, entry
  `gate-try-send-main`), `tools/test/try-send.sh` (the front end), one
  `run_phase 190 "a socket write that neither blocks nor signals (E406)" try-send.sh`
  line in `tools/test/run-tests.sh`.
- **Change:** the front end copies `tools/test/send-fd.sh`'s shape
  (`:33-146`): resolve the six fixtures under `lib:prog`; build them with `$CC`
  (the base rows); build the staged compiler SB and the mutants M1 to M16 of §4,
  each a compiler from `prog/compiler.prog` over a fresh scratch copy of
  `lib/` (M10, M11 and M16 over SB's) holding one `edit_def` (one line inside
  `nb-sock-try-send-t`'s span) or, for M1, the row rename; rebuild every fixture
  with each; hand the judge its inputs on stdin as lines and run it last. A
  refused edit hands in the base as its own mutant source, which the judge
  reads red. The judge runs each ELF through `gj-run` under a 20 s deadline and
  reads `gj-ran (ob-exit 42)` (BIG under SB: 43). A `gj-signaled` run is red
  and names its signal; a `gj-timed-out` run is red and says the send blocked;
  a fixture with no ELF is compiled once by the judge to show why. Its header
  lists rows, the stage and the mutants with their red sets as
  `prog/gate-send-fd.chiral:1-55` does. The judge declares no `extern` and no
  `porttype` (`records/author-calls.md:698`).
- `tools/test/run-tests.sh` may carry another lane's uncommitted hunks. The
  `run_phase` line lands on HEAD's copy (a worktree, or `git apply --cached` of
  the one hunk), never by sweeping theirs.
- **Run:** on shredtower, `remote.sh -w -- bash tools/test/try-send.sh`, then
  the suite once by the agent on the gate.
- **Size:** M, about 300 lines of judge, 160 of front end, 1 suite line.

### Step 4: e278's fixtures without an extern (after `E389` is built)
- **Target:** `tools/test/samples/e278/a1.chiral`, `a2.chiral`, `a4.chiral`.
  Outside the compiler's closure: no build rule.
- **Change:** the probe's texts (`e278/` in the archive). Each producer becomes
  an identity over a supplied value at its case type, and each caller passes
  one:
  - `a1`: `(def e (-> (w b Bool) (w v (case b (true I64) (false Str))) (case b (true I64) (false Str))) (lam (b v) v))`;
    `d` gains `(w v (case b …))` and calls `(e b v)`.
  - `a2`: `g` as `a1`'s `e`; `h` a def `(lam (b y) 0)` at its declared type;
    `t` gains `(w v (case x (true I64) (false Str)))` and computes
    `(+ (h x (g x v)) (h true (g true 5)))`.
  - `a4`: `g` gains `(w v (case b (true A) (false I64)))` after `b` and returns
    it; `h` gains the same after its `b` and calls `(g A b v)`, `c` still
    between `A` and `b`, so MC4 still reads the arm in the wrong environment.
- **Checks:** Phase 75 (`stuck-case.sh`) on shredtower: 30 passed, every red set
  as pinned, as the probe read on the shipped binary. Under the promoted binary
  with `E389` built, each of the three roots compiles with no skip record, read
  from the compiler's stderr (and from `E388`'s report if built), where today
  `d`, `t`, `h` are dropped under C3 and, once `E389` lands with the externs,
  would meet *"prim not in native subset"* (`E389` SPEC §5).
- **Size:** S, six lines changed.

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]]: build-new, test, promote, generations from the same
> blob until two consecutive agree, a non-empty check before every `cmp`, a stop
> at `C4`. A comment-only edit counts. Steps 1 and 4 and step 3's judge are
> outside `prog/compiler.prog`'s closure and move no promoted binary.

## 4. Conformance gate

- **Baseline:** no root calls `sock-try-send`; it is undeclared, and no phase
  observes a send that cannot block. With step 2's `sock.port` alone the
  shipped binary refuses every fixture (§2's text).
- **Expected:** every row holds, every mutant on its pinned red set.

| row | fixture, compiler | observes | expected |
|---|---|---|---|
| FILL24 | `fill24`, `$CC` | 24 B frames to `ts-full`, one read, one send, drain | 42: `ts-full` after k > 0 `ts-sent`, no other arm, `ts-sent` after the read, `(k + 1) * 24` drained, so the refused frame queued nothing and none was cut |
| FILL2240 | `fill2240`, `$CC` | the same at 2240 B, the bound | 42 |
| OVER | `over`, `$CC` | 2241 B | 42: `ts-err 90`, then 24 B `ts-sent` on the returned `Sock`, 24 drained |
| BIG | `big`, `$CC` | 400,000 B | 42, as OVER |
| HUP | `hup`, `$CC` | the peer closed, default `SIGPIPE` | 42: `ts-hup` twice on the threaded `Sock`; the run is `gj-ran`, not `gj-signaled 13` |
| EMPTY | `empty`, `$CC` | 0 B to an open, then a closed peer | 42: `ts-sent`, then `ts-hup` |
| CUT | `big`, SB | the bound lifted, 400,000 B into an empty default buffer | 43: `ts-cut n`, 0 < n < 400,000, n drained (the probe: the kernel's 219,264 class, design `:210`) |
| M0 | | each of M1 to M16 handed in once | sixteen `mut` lines |

- **The stage, SB:** in `nb-sock-try-send-t`, `(ti-const 4 2240)` made
  `(ti-const 4 1000000000)`. It is CUT's peer, not a mutant. Every other row
  rebuilt by it reads as under `$CC` but OVER, which reads 1 (`ts-sent`): the
  probe.
- **Mutants, each run** (each a compiler build, `records/author-calls.md:549`).
  M1 to M9 and M12 to M15 are built over `lib/` and rebuild the six fixtures;
  M10, M11 and M16 over SB's `lib/` and rebuild `big` for CUT. Every red set
  below was measured against the prototype, every other rebuilt row green: M1
  to M11 by the probe (`run2.log`, which prints M4's exit 200 as `sig72`, its
  runner reading any code above 128 as a signal), M4 again and M12 to M16 by
  the SPEC audit (`records/probes/session-5ac3cc62-e406-audit.tar.xz`,
  `audit-run.log`, exits and signals told apart). M12 to M16 put a register
  that holds no descriptor in each reachable arm's `Sock` field; a row reads
  the handed-back `Sock` by sending on it, or by closing it, which is what ends
  `b`'s stream for the drain.

| mutant | edit in `nb-sock-try-send-t` unless named | rebuilds | pinned red set |
|---|---|---|---|
| M1 | the table row's key renamed `"sock-try-send-M1"` (`send-fd.sh:16-22`'s reason: a deleted line unbalances the run) | the six | [FILL24 FILL2240 OVER BIG HUP EMPTY]: no fixture builds, the baseline's text |
| M2 | `(ti-const 8 16448)` made `(ti-const 8 16384)`, `MSG_DONTWAIT` dropped | the six | [FILL24 FILL2240]: the send blocks on the full buffer, timed out |
| M3 | `(ti-const 8 16448)` made `(ti-const 8 64)`, `MSG_NOSIGNAL` dropped | the six | [HUP EMPTY]: `gj-signaled 13` |
| M4 | `(ti-prim 5 (op-lti) 4 3)` made `(ti-prim 5 (op-lei) 4 3)` | the six | [FILL2240]: 2240 B refused, k = 0, exit 200 (`10 + 190`) |
| M5 | `(ti-const 4 2240)` made `(ti-const 4 2241)` | the six | [OVER]: 2241 B sent, exit 1 |
| M6 | `(ti-const 15 -11)` made `(ti-const 15 -12)` | the six | [FILL24 FILL2240]: `EAGAIN` read as `ts-err 11`, exit 121 |
| M7 | `(ti-const 18 -32)` made `(ti-const 18 -33)` | the six | [HUP EMPTY]: `EPIPE` read as `ts-err 32`, exits 3 and 11 |
| M8 | `(ti-prim 11 (op-eqi) 10 3)` made `(ti-prim 11 (op-eqi) 10 9)`, a whole send read against 0 | the six | [FILL24 FILL2240 OVER BIG]: every non-empty send reads `ts-cut`, exits 11, 11, 21, 21; EMPTY and HUP green |
| M9 | `(ti-cona 17 1 (cons 0 nil))` made `(ti-cona 17 0 (cons 0 nil))`, `ts-full` built at `ts-sent`'s tag | the six | [FILL24 FILL2240]: the fill never stops, the cap, exit 109 |
| M10 | over SB: `(ti-cona 14 2 (cons 10 (cons 0 nil)))` made `(ti-cona 14 2 (cons 9 (cons 0 nil)))`, the cut's count 0 | `big` | [CUT]: exit 45 |
| M11 | over SB: `(ti-prim 13 (op-lei) 9 10)` made `(ti-prim 13 (op-lti) 9 9)`, the cut arm never taken | `big` | [CUT]: a negative errno, exit 2 |
| M12 | `(ti-cona 12 0 (cons 0 nil))` made `(ti-cona 12 0 (cons 10 nil))`, `ts-sent`'s `Sock` the count | the six | [FILL24 FILL2240 OVER BIG EMPTY]: the next send `EBADF`, exits 119, 119; OVER and BIG timed out, the drain waiting on the descriptor never closed; EMPTY's `Sock` fd 0, exit 11 |
| M13 | `(ti-cona 17 1 (cons 0 nil))` made `(ti-cona 17 1 (cons 10 nil))`, `ts-full`'s `Sock` the errno | the six | [FILL24 FILL2240]: the send after the read `ts-err`, exit 23 |
| M14 | `(ti-cona 20 3 (cons 0 nil))` made `(ti-cona 20 3 (cons 10 nil))`, `ts-hup`'s `Sock` the errno | the six | [HUP]: the second send `EBADF`, exit 10; EMPTY's second send is its last and green |
| M15 | `(ti-cona 7 4 (cons 6 (cons 0 nil)))` made `(ti-cona 7 4 (cons 6 (cons 6 nil)))`, the refusal's `Sock` the errno | the six | [OVER BIG]: the 24 B send `EBADF`, exit 23 |
| M16 | over SB: `(ti-cona 14 2 (cons 10 (cons 0 nil)))` made `(ti-cona 14 2 (cons 10 (cons 10 nil)))`, the cut's `Sock` the count | `big` | [CUT]: timed out, the drain waiting on the descriptor never closed |

- **No mutant, by impossibility** (`:549` admits impossibility alone):
  - the second `ts-hup` arm (`ECONNRESET`): never returned by an `AF_UNIX` send
    on either measured kernel (design `:212`, `:644-645`); kept as the design's
    harmless mapping.
  - `ts-err` with a kernel errno (`0 - r`): a `Sock` is minted only by a
    crossing over a live socket (`sock.port:20`, a porttype with no
    constructor) and threaded linearly, so no fixture holds a closed or
    non-socket descriptor behind one; `EINTR` cannot come back under
    `MSG_DONTWAIT` (design `:213`). M11 reaches the arm's errno arithmetic over
    SB.
- **Every arm is reached:** `ts-sent` (every row), `ts-full` (FILL24,
  FILL2240), `ts-cut` (CUT under SB), `ts-hup` (HUP, EMPTY), `ts-err 90` (OVER,
  BIG). A tag written wrong reads as another arm in the row that reaches it
  (M9), until `E300` names constructors.
- **Census rule:** the gate holds no count; `docs/decisions/decision-census-gates.md`
  does not reach it.
- **Named phase:** Phase 190, `try-send.sh`. Seventeen compiler builds (SB, M1
  to M16), about 2 s each on shredtower, and five runs to the 20 s deadline
  (M2's two, M12's two, M16's one); run through `tools/contain/remote.sh`.
- **Phase 75:** after step 4, `stuck-case.sh` 30 passed, its nine mutants on
  their pinned sets, the reading the probe took on the shipped binary.
- **Stated bound:** the gate shows the crossing lowers and runs, never blocks on
  a full buffer, never raises `SIGPIPE`, queues a payload up to 2240 B whole and
  refuses 2241 B and above with nothing written, hands the `Sock` back on every
  reachable arm (usable on `ts-sent`, `ts-full`, `ts-err 90` and `ts-hup`, the
  live descriptor on `ts-cut`, M12 to M16), and that the cut arm carries the
  count the kernel queued when the bound is lifted. The second `ts-hup` arm and
  `ts-err` with a kernel errno are unreached, so their `Sock` is read by the
  type of `TrySendR` alone. One process holds both ends of an
  `AF_UNIX` stream socketpair at the host's default buffer. That 2240 B is
  never cut at the 4608 B floor rests on the design re-audit's measurement
  (design `:210`, 4481 sends at every prefill offset on two kernels) and the
  pinned source, since no crossing sets `SO_SNDBUF`; seqpacket and `AF_INET`
  are not reached.
- **Done when:** this SPEC passes SPEC audit, step 2 lands at a named fixpoint
  (`C2 == C3` expected) with its land checks and re-pins green, step 3 lands
  Phase 190 with every row green and SB, M1 to M16 each run on its pinned red
  set, and step 4 lands after `E389` with Phase 75 at 30 and no skip record in
  the three roots.

## 5. Residue and links

- **Design residue, owed to its next revisit (none changes the shape):**
  decision 10's *"e, g, h become defs at their declared types"* (`:376`) is
  refused at load for `a1`'s `e` and `a2`'s `g` as for `a4`'s `g`, `LE85`'s p9
  (§2); the fixtures follow the decision's own no-inhabitant rule, with callers
  gaining the supplied value. The design's check names a fill that "counts no
  ts-cut" at 2240 B (`:556`); at the default buffer no 2240 B send can be cut,
  so the gate carries the bound by OVER and FILL2240 and the cut arm by SB (§2).
- **Deliberately unbuilt:**
  - the supervisor's write, `notify`'s deletion, the alarm frame, the address,
    the in-flight state and each arm's rung: `alarm-response/AR4` (with `AR1`,
    `AR3`), whose element builds after this one (design `:462`). `notify`'s
    records (P 4, M 2 and the cascades) clear there, not here.
  - a frame above 2240 B: refused whole; fitting the frame is `AR1`'s.
  - a socket option crossing, so the floor is unstaged: no row owns one;
    `sock.port` has none.
  - tags written as literals: `E300` (`lowering-and-emit/LE41`).
  - the crossing's rows in `E359`, `E360`, `E262`, `E366`: each that lands
    after this element carries them at its step 0 (§2).
  - `sock-send`'s blocking sendall and `send-err`'s dropped `Sock`: PRB-228,
    PRB-229, `sys-face/SF15`.
- **Owed, the orchestrator's:** the roster row `lowering-and-emit/LE84`
  reads `specced` for `E406` (this run wrote with `--no-index`, the arc file
  being held); a pin of `net/core/sysctl_net_core.c` at the tree's kernel tag
  for `wmem_default`'s clamp (`:33`, `:692-698`), an `FD` row; FD-206's
  correction (design `:652-654`); the class *"a short write that leaves a
  stream mid-frame"* for [[banks/attack-position]] Shard 7 (design `:502`).
- **Records the land moves:** `E406` to `built` in `docs/elements/catalog.md`
  and `docs/elements/ledger.md`; LE-33's C3 leaves for `e278/a1`, `a2`, `a4`
  close with step 4.
- **Follow-on:** the build, from step 0; `E389` before step 4; `alarm-response/AR4`.
- **Related:** [[arcs/lowering-and-emit-arc]] requirement 8,
  [[arcs/parts/lowering-and-emit-LE84]], [[arcs/alarm-response-arc]],
  `docs/elements/specs/E199-sock-send-fd-lowers-tal-SPEC.md` (the gate form),
  `docs/elements/specs/E339-sock-recv-fd-lowers-one-SPEC.md` (the image re-pins),
  `docs/elements/specs/E389-type-level-content-lowers-by-SPEC.md`, [[banks/port]],
  [[banks/attack-position]] Shard 7, `records/author-calls.md:816`, `:821`.

## 6. SPEC audit, 2026-11-22

**AUDITED**, no FLAG. Seven FIXes. Read at `dc62a91e`, where `lib/`, `prog/`,
`bin/` and `tools/test/run-tests.sh` equal `9f7add21`. Two probes on
shredtower through `tools/contain/remote.sh` (peaks 10 MB and 627 MB), the
SPEC probe's `apply.py` and `fx/` unchanged; sources and logs, no ELF, in
`records/probes/session-5ac3cc62-e406-audit.tar.xz` (`floor.log`,
`audit-run.log`).

- **Citation truth.** The design lines, `sock.port`, the manifest, the table,
  `sys-lib`'s run, `compile-emit`, `diag`, the hand map, the doc row, the
  three re-pin sites, `gate-judge`, `send-fd.sh`, `records/author-calls.md`
  `:549`, `:698`, `:816`, `:821`, FD-206 and FD-244 hold. §3's def body equals
  the probe's `apply.py` token for token outside comments. FIX: `ti-sys 44`
  in `nb-sock-send-rest-t` is at `sys.chiral:1060`, not `:1062`, and the def
  ends at `:1072`. FIX: `E360`'s quote opens with a capital (its SPEC `:113`).
- **Code-forces honesty.** FIX: §2 read *"Refusals: none"* while its e278 row
  reports decision 10's *"at their declared types"* false for `a1` and `a2`;
  it now names that refusal of the letter. The e278 change is fixture-only and
  keeps every red set meaningful. Each row still compares the case it was
  written for: `a1`'s `d` against `e`'s codomain at `b`; `a2`'s `h` domain
  against `g`'s codomain substituted at `x`, and the reduced call at `true`;
  `a4`'s arm text with `c` between `A` and `b`. The supplied value adds one
  more conversion of the same shape at each call, and removes none. A1 to A4
  are admit rows, and only a stricter conversion turns them red. MC4 still
  turns A4 (`run2.log`). `LE85` measured that a body at such a type can be
  written only over an extern or an identity (`LE85.md:153-157`), so the
  identity is the one producer left once the extern goes, and no other root,
  script or judge reads these three files.
- **Gate soundness.** FIX: §1 counted twelve run mutants where §4 ran eleven.
  FIX: no mutant aimed at the claim that every arm hands the `Sock` back. M12
  to M16 (one per reachable arm, M16 over SB) put a register that holds no
  descriptor in the arm's `Sock` field. Each was run and seen red where §4 now
  pins it, every other row green. The rows already read the returned `Sock`,
  by sending on it, or by closing it to end the drain. The fixtures are
  unchanged. FIX: M4's exit 200 shows as `sig72` in `run2.log`, from the
  runner's reading of codes above 128. Re-run with exits and signals told
  apart, it is exit 200. CUT under SB reads 43, and M10 and M11 turn it to 45
  and 2 (`run2.log`). FIX, the floor: no fixture reaches the 4608 B floor
  without a crossing, since `wmem_default` is host-wide and refuses a write
  from a fresh network namespace. Under the bound no buffer reaches `ts-cut`:
  at the floor, 2240 B was never cut at any prefill offset, and 2241 B was cut
  2239 times in 2240. So the cut arm is reached only with the bound lifted, and
  SB is the only route. Written into §2 and the stated bound. Phase 190 is
  free: no `run_phase 190` in `run-tests.sh` (HEAD or working copy), and no
  claim under `docs/`, `records/` or `.planning/`, the queue included.
- **Plan sizing.** Unchanged. Step 2 is one commit under the build rule,
  step 3 one commit at seventeen compiler builds.
- **Residue.** Every `E#` named is minted.
- **Prior art.** §2's stands. No query added. The floor's clamp pin stays owed
  (§5).

Next step: step 0 of the build, with step 4 after `E389` is built.
