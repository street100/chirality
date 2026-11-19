---
node: records-native-window
layer: navigation
related: [records/README, arcs/native-window-arc, arcs/parts/native-window-W5, goals/native-stack]
status: current
updated: 2026-11-18
---

# Native-window arc

Every row is a claim [[arcs/native-window-arc]] or one of its designs makes,
beside what was measured against it. The prefix is `NW`. [[records/README]]
fixes the six fields and the rule that a row whose `checked:` date predates the
last change to the files it cites is unverified.

### NW-01 W5's one-`sendmsg` call had no arm for a short send or an empty payload

- state:    FIXED
- claim:    `docs/arcs/parts/native-window-W5.md` §5 chose Shape A, one `sendmsg` per call and a two-arm `SendFdR` (`sfd-ok`, `sfd-err`), on cost against a `sendall` loop and a 16-byte payload, and left the duplication reading of `SCM_RIGHTS` unpinned. The E199 SPEC audit (`docs/elements/specs/E199-sock-send-fd-lowers-tal-SPEC.md:80`, its §5 blocking residue) refused it: a short `sendmsg` moves the descriptor with the first buffer and fits neither arm, and folding it into `sfd-err` makes the retry promise at `lib/ports/sock.port:47-49` send the descriptor twice. SN3's design added two inputs: an empty payload reads as `sfd-ok` with nothing sent, and the custody comments at `lib/ports/sock.port:47-49` and `lib/ports/fd.port:18-21` say sending consumes the descriptor.
- measured: the design side moved, verdict AMEND. Kernel 6.12.109, CPython over a `socketpair`, 2026-11-18: a 4 MiB send with one fd returns 219264 when the peer reads one byte and closes, the fd on the peer's first `recvmsg`, the bare rest `EPIPE`; with the sender `O_NONBLOCK` and nobody reading, 219264 and then `EAGAIN`; an empty payload with one fd returns 0 and delivers nothing; one byte with the fd then 15 bare reads back as 1 then 15. Linux v6.12 `net/unix/af_unix.c:2307` attaches fds to the first buffer only and `:2371` returns `sent ? : err`. The design now chooses Shape D: the floor crossing sends the fd with the payload's first byte under `MSG_NOSIGNAL` and refuses an empty payload with `-EINVAL`; a new worker `nb-sock-send-rest` sends the tail with `sendto` (44) under `MSG_NOSIGNAL`, own E76 row; `SendFdR` gains `(sfd-cut (errno I64) (1 s Sock))` at tag 2, the sender's copy closed on `sfd-ok` and `sfd-cut`. The custody comments are restated in the design and their edits left to the SPEC's plan. `sock-send`'s `SIGPIPE` fix stays out (Q9), its worker re-pointable onto `nb-sock-send-rest`. The SPEC's design citations re-lined. libwayland and Go read, unpinned.
- evidence: docs/arcs/parts/native-window-W5.md:231-235, :273-279, :281-363, :387-404, :440-450, :468, :476, :489-493, :534-540; docs/elements/specs/E199-sock-send-fd-lowers-tal-SPEC.md:31, :34, :64, :76-80, :316; lib/ports/sock.port:47-52; lib/ports/fd.port:18-21; lib/lowering/tal/sys.chiral:403-452, :949-974
- checked:  2026-11-18
- element:  native-window/W5 (E199). The SPEC is amended to Shape D and re-audited before step 2; the owed `FD` row goes through `research`; `sock-send`'s `SIGPIPE` is owed a `PRB-` row

### NW-02 E199's SPEC planned Shape A after its design moved to Shape D

- state:    FIXED
- claim:    `docs/elements/specs/E199-sock-send-fd-lowers-tal-SPEC.md` planned one `sendmsg` per call, the floor crossing's flag word as its only change there, a two-arm wrapper, four fixtures and five mutants, and held step 2 on the short-`sendmsg` refusal (its §2 last row, §5 blocking block). NW-01 moved `docs/arcs/parts/native-window-W5.md` to Shape D.
- measured: the SPEC side moved, verdict AMEND. The plan now carries Shape D: `nb-sys-send-fd-t` under an empty head returning `-22`, `iov_len` 1, flags 16384, frame 54; a worker `nb-sock-send-rest-t` over `ti-sys 44` with six arguments on `nb-sock-send-go-t`'s spine, row `nb-sock-send-rest -> 44` after `target-linux.manifest:48`; a wrapper splitting twice, the sender's copy closed before the tail, the payload pointer taken after both calls; `sfd-cut` appended to `SendFdR`; the custody comments at `lib/ports/sock.port:47-49` and `lib/ports/fd.port:18-21` restated; an `sfd-cut` arm in `prog/demo/wl-client.chiral`; `tools/syscall-map/syscall-map.py:152` gains `sendto`. Six fixtures (two new: empty payload `sfd-err 22` with the `Fd` open, and a 1 MiB send from a non-blocking pair, past the send buffer, `sfd-cut 11` with the descriptor closed), ten mutants. FD-206 cited for when the cut is reachable, the sender's fd staying open and `MSG_NOSIGNAL`. Phase 132 holds: no other file names it at `bed8a2a4` (E333 and E338 both claim 133). The design's Q6 row still reads Shape A's no-E76-row answer, recorded as design residue. Status `draft`, back to SPEC audit.
- evidence: docs/elements/specs/E199-sock-send-fd-lowers-tal-SPEC.md:16-20, :22-65, :77-111, :147-472, :473-524, :526-543 (re-lined after the audit at `43a8a3cb`); docs/arcs/parts/native-window-W5.md:281-363, :440-450, :473; records/findings.md:6049-6076; lib/lowering/tal/sys.chiral:403-452, :949-985, :2907-2942; lib/lowering/tal/target-linux.manifest:40, :48, :72
- checked:  2026-11-18
- element:  native-window/W5 (E199). The SPEC goes to `pipeline-audit` at SPEC level before step 2; the design's Q6 row is owed a correction at its next revisit
