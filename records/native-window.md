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
