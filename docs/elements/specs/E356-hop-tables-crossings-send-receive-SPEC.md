---
element: E356
slug: hop-tables-crossings-send-receive
title: "**The hop table's crossings: a send and a receive that never wait and keep the Sock on every arm, a poll built at the floor from handles, one aligned …"
design: arcs/parts/shrednet-SN7.md
status: audited
updated: 2026-11-22
---

# E356 SPEC: **The hop table's crossings: a send and a receive that never wait and keep the Sock on every arm, a poll built at the floor from handles, one aligned …

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/shrednet-SN7.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

## 1. Deliverable

- **After this runs:** six crossings compile, emit and run, each answering a
  sum that hands its handle back on every arm. `sock-send-some` is one
  `sendto` (44) under `MSG_DONTWAIT | MSG_NOSIGNAL` answering `SendSomeR`
  (`ss-sent` with the count the kernel queued, `ss-again`, `ss-closed` on
  `EPIPE` or `ECONNRESET` with no `SIGPIPE`, `ss-err` with the errno).
  `sock-recv-some` is one `recvfrom` (45) under `MSG_DONTWAIT` into a fresh
  cell of at most the asked count, answering `RecvSomeR` (`rs-bytes`,
  `rs-again`, `rs-closed` on end of stream or `ECONNRESET`, `rs-err`).
  `sock-poll` builds its pollfd cell from handles at the floor and answers `SockPollR`, every handle back with its ready mark (§6). ⚑ *Said until 2026-11-22: `sock-fd-number` answers `SockNumberR`, the number beside the `Sock`; `records/author-calls.md:755` refuses that projection.*
  `pool-write-word` on `(Pool n)` and `pool-view-read-word` on `(PoolView n)`
  (`PoolViewWordR`) are one aligned 8-byte store or load each, a `ti-sput` or
  `ti-sget` at `sw64`, at an offset checked `0 <= off`, `off + 8 <= n`,
  `off mod 8 = 0`. `fd-dup` is `fcntl(fd, F_DUPFD_CLOEXEC, 0)` in its own body,
  answering `FdDupR` (both `Fd`s, or the errno and the original). Every
  descriptor is bounded to `[0, 2^31 - 1]` before its syscall. A native judge
  in Phase 160 runs 23 rows, one staged compiler and 35 mutants (§6).
- **Chosen shape:** the design's element 1 (`docs/arcs/parts/shrednet-SN7.md`
  §6, `:506-516`), its crossings fixed by decisions 5, 7, 9, 14 and 19
  (`:374`, `:376`, `:378`, `:383`, `:388`), decision 14 as amended by revisit
  SN-04 (`records/shrednet.md:44-51`): the word bodies are one `ti-sput` or
  `ti-sget` at `sw64`, never `nb-put-u64` or `nb-get-u64`. SN-05
  (`records/shrednet.md:53-60`) moves `E357` alone and changes nothing here.
  Names are the catalog row's (`docs/elements/catalog.md`, `E356`), none coined.
- **Non-goals:** the hop table, its link sum, the bus ring and its protocol
  (`E357`); the wake's use of the poll (`E357`); `nb-poll` and `runtime/poll` (the hop table no
  longer calls them, design decision 9 as amended, §6); `SOCK_NONBLOCK` or `O_NONBLOCK`
  (decision 5's refusals); any change to `sock-send`, `sock-recv`, `RecvR`'s
  `recv-err` or `SendR`'s `send-err` (PRB-228 and PRB-229 stay
  `sys-face/SF15`'s, design constraint 8); a fence in the word bodies for a
  target with weaker ordering (decision 13, the target floor's); the `nb-poll`
  cell form (`E298`).

## 2. What the code forces

Re-read 2026-11-19 at HEAD `300baad5`. `lib/`, `prog/` and `bin/` are
unchanged since `2391cb34` (`git diff --stat` over them is empty, and again at `f0665dea` for the SPEC audit); the promoted
binary is `8f612321` (2,163,071 B), `E266`'s, landed at `df30ae8b`. `E199`,
`E339` and `E349` are audited and unbuilt at HEAD. The working tree holds
`E199`'s build in flight (uncommitted edits to `sys.chiral`, the manifest,
`crossing-wraps.chiral`, `sock.port`, `fd.port`), another lane's: every line
number below is HEAD's (`git show HEAD:`), and rows that lean on the three
predecessors' landed text cite their SPECs by anchor, since their lines move
when they land.

**This run's scratch build** (measured, unpinned; scratchpad
`/tmp/claude-0/-workspace-chirality/74287982-7738-46f4-b880-89fe29afb9cc/scratchpad/e356b/`):
`git archive HEAD lib prog`, §3 step 2's TAL applied verbatim before
`sys-lib`, its eight `sys-lib` entries, three manifest rows, five table rows
and the `sock.port` and `fd.port` faces; `pool-write-word` on `(Pool n)` as
step 2 states it; and, since `PoolView` is `E349`'s and unbuilt, a scratch-only
`pool-read-word` on `(Pool n)` routed to `nb-pool-view-read-word` (the view's
witness is the pool's `[base|size]` cell, `E349` SPEC `:620`). A compiler built
from `prog/compiler.prog` by `8f612321` through `tools/contain/contain.sh -m
3072` (C1, 2,220,415 B, 698 MB peak, 9.3 s), fixtures of step 1's shapes built
by it and run through `contain.sh`:

| # | the run | result |
|---|---|---|
| D1 | a 1 MiB `sock-send-some` to an unread socketpair half, a second send, the peer drained by `sock-recv-some 65536`, one more read | `ss-sent 219264`, `ss-again`, 219264 bytes drained, `rs-again`; exit 42 |
| D2 | the peer closed, `sock-send-some` then `sock-recv-some` | `ss-closed`, `rs-closed`, no signal; exit 42 |
| D3 | 6 bytes sent, the peer closed unread, two `sock-recv-some` | `rs-closed` (the kernel's `-104`), `rs-closed` (0); exit 42 |
| D4 | 10 bytes, `sock-recv-some 4` then `100` | `"0123"`, `"456789"` of length 6 |
| D5 | probe slot `p` by `open-ro`, a socketpair, both numbers; the first number closed by `fd-close (adopt-fd na)`, then send and receive on that `Sock` | `3 3 4`; `ss-err 9`, `rs-err 9` |
| D6 | `pool-write-word` at 0 with `7237970108939055973` (`"e356word"` little-endian), at 4088 with `-1`; reads at 0, 4088, 8; `pool-read` of bytes 0 to 8 | `7237970108939055973`, `-1`, `0`; the bytes read `e356word` |
| D7 | six out-of-range offsets, write and read: `-8`, `4096`, `4` (write), `12` (read) | exit 234 each, `nb-arena-fail(-22)` |
| D8 | probe slot `q`, `fd-dup` of a pool's memfd, `F_GETFD` on `q`, `read q 16`, the copy closed, `F_GETFD` again | `q` 4, `1`, the pool's 16 bytes, `-9` |
| D9 | `fd-dup (adopt-fd (p + 2^32))` and `(p - 2^32)`, `p` an open slot | `fd-dup-err 9` and slot `q` `-9`, both |
| D10 | `fd-dup` after `open-ro` filled the table, under `ulimit -n 16` | the fill ends at `-24`; `fd-dup-err 24` |
| D11 | the staged compiler SB (§4) and `sock-bound`'s shape | `ss-err 9`, `rs-err 9` |
| D12 | MB1 and MB2 over SB; MC1 over C1 and D6; MS1 over C1 and D2 | `ss-sent` (code 2); `rs-again` (code 12); D6 still exit 42 with every value right; rc 141, `SIGPIPE` |
| D13 | `(sock-recv-some s 0)` on C1; the same over a scratch `sock.port` whose count is a bare `I64` | `load: cannot prove refinement`; compiles, 78,207 B |

And the kernel, through CPython on this sandbox's 6.12.109 under `contain.sh
-m 256`, source `…/scratchpad/e356k/k.py`: `MSG_DONTWAIT | MSG_NOSIGNAL` is
16448; a 1 MiB send queues 219264 and the next `-11`; 49 whole 2400 B frames
fit before a send comes back short (P5's count); the closed peer `-32` on send,
`0` on recv; after a close with unread data, send `-32` and recv `-104` then
`0`; `sendto` and `recvfrom` at `fd + 2^32` and `fd - 2^32` reach `fd`; `fcntl`
`F_DUPFD_CLOEXEC` at `m + 2^32` and `m - 2^32` duplicates `m`.

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| the send body, on `nb-sock-send-go-t` (`lib/lowering/tal/sys.chiral:949-973`) and `E199`'s `nb-sock-send-rest-t` (its SPEC §3 step 2) | one `sendto` as `nb-sock-send-rest` issues it, once (decision 5, `:374`) | a six-argument `ti-sys 44` with `NULL, 0` in arguments 4 and 5 is `E199`'s worker's line; flags are a `ti-const` | agrees: `(ti-sys 8 44 (cons 0 (cons 1 (cons 2 (cons 5 (cons 3 (cons 3 nil)))))))` with register 5 holding 16448 (`LXSOCKETH:311`, `:319`) |
| one syscall per name, `sys.chiral:1022-1029` | six TAL bodies (design §6 size, `:512-513`) | *"a name maps to exactly ONE syscall number at the E76 chokepoint"*; a wrapper that only `ti-call`s owes no row (`:975-977`); `E339` and `E349` split each crossing into a floor helper owning the `ti-sys` and its bound and a wrapper building the sum (their SPECs, step 2) | **constrains:** eight defs. `nb-sys-send-some` and `nb-sys-recv-some` own `ti-sys 44` and `45`, their rows and the bound; `nb-sock-send-some` and `nb-sock-recv-some` build the sums. `nb-fd-dup` issues its `ti-sys 72` and builds `FdDupR` in one body, as decision 19 words it. The staged compiler SB (§4) moves a descriptor at the wrapper's call line, which only the split admits as a one-line edit |
| the receive body, `nb-sock-recv-t` (`sys.chiral:993-1020`) | a fresh cell of at most the count, the remainder kept by the caller (decision 7, `:376`) | `ti-bnew` of the count, `ti-bptr`, the syscall, then a fresh `r`-length cell by `nb-copy` (`:1009-1011`); `nb-copy` with count 0 returns its destination | agrees: the same shape on `recvfrom` 45 with flags 64 and `NULL, NULL` |
| the arms the errnos select | `EAGAIN` again, `EPIPE` and `ECONNRESET` closed, every other errno err, for the crossings together (§The position, Shard 7, the one-code-two-meanings row); decision 7 names `rs-closed` and no errno for it | measured: on a unix stream a send after a close with unread data reads `-32`, and the receive reads `-104` (FD-206, `LXAFUNIXC:717-718`) | **constrains:** `ss-closed` on `-32` or `-104`; `rs-closed` on `0` or `-104`, the position row read for the receive. The send's `-104` branch is reachable on an AF_INET `Sock` alone and has no row (§4, no mutant) |
| the read count | `(0, budget × L]` (§The position, the truncation row) | `sock-recv`'s count is `(refine I64 (> 0))` (`lib/ports/sock.port:74`); `budget × L` is the hop table's constant (decision 8) | **constrains:** the face refines `(> 0)` as `sock-recv`'s does, and row ZERO gates it (D13: a count of 0 reads 0, which is end of stream). The upper bound is `E357`'s argument |
| the descriptor bound, `E349`'s helpers (its SPEC `:511-560`) | `[0, 2^31 - 1]` before every syscall (catalog row) | measured: `sendto`, `recvfrom` and `fcntl` take the fd as 32 bits (`LXFSFCNTLC:573`), so `fd ± 2^32` reaches `fd` | agrees: each helper and `nb-fd-dup` answer `-9` (`fd-dup-err 9`) with no syscall outside the range, on `E349`'s text. No crossing mints a `Sock` from an integer, so the socket bounds are reached by the staged compiler SB alone; `adopt-fd` forges an `Fd`, so `fd-dup`'s are reached by fixtures |
| the word access, `lib/lowering/x64/mach.chiral:737-755`, `lib/lowering/tal/ir.chiral:33-34` | one `ti-sput` or `ti-sget` at `sw64`, one `mov`, slot `i` at `base + 8i` by the `base − 8` idiom (decision 14, `:383`; SN-04) | `x-sload-word` and `x-sstore-word` are `mov rax, [rax+rcx*8+8]` and `mov [rax+rcx*8+8], rdx` (`:742`, `:744`); the pool block passes `base - 8` as a cell so the `+8` lands on `base + off` (`sys.chiral:1319-1321`); `ti-sput (sw64)` already serves `nb-wfill` and `nb-wcopy` (`lib/lowering/tal/bytes.chiral:834`, `:875-876`) | agrees: slot `off / 8` of the cell `base - 8`. The pool's base is an `mmap` address, so `off mod 8 = 0` is an aligned quadword (NISDM3:18286, FD-219) |
| the pool witness, `nb-pool-create-t` (`sys.chiral:1365-1371`) | not in the design | a 16-byte cell `[base|size]` written by `nb-put-u64`; `nb-pool-read` reads it by `nb-get-u64` (`:1419`) | **constrains:** the word bodies read the witness by `ti-sget (sw64)` at slots 0 and 1, so neither body names `nb-get-u64` or `nb-put-u64` at all and the body check (rows CW, CR) is one rule: one access off a register other than the witness, no byte routine |
| the offset check, `nb-pool-read-t` (`sys.chiral:1419`) | `pool-read`'s exit on an out-of-range offset (decision 14) | `nb-arena-fail(-22)`, `exit_group`, so the run ends at status 234 (D7); the check is `off + len` against `size`, which wraps for `off` near `2^63` | **constrains:** the word bodies test `off < 0`, then `size - 8 < off`, then `off & 7`, the second written so it cannot wrap (Shard 6, the offset-plus-length row) |
| `optimize` and the word loads (decision 13 asks the SPEC to confirm) | no load or store moves across one on an effectful def | the shipping rewrite is `fold` alone (`lib/lowering/compile-back.chiral:229-237`, `opt-tfns` at `:251-254`); `fold-instr` keeps every `i-call` and pops its facts (`lib/lowering/upper/optimize.chiral:105`), folds only `+ - * / %` and three compares over two constant operands (`:60-73`, `:81-95`), and rewrites no order; a crossing reaches it as an `i-prim` of its name, which `fold-prim` answers `none`; the emitter caches no `ti-sget` (`lib/lowering/mach/emit-core.chiral:63`, `:136`); the native-lib bodies bypass `fold` | agrees: each `pool-view-read-word` call emits its own load, and the linear view orders the calls |
| the sums, `sock.port:55-57`, and `E339`'s `RecvFdR` (its SPEC §3 step 2) | three sums and three externs in `sock.port` | the header names no sum's arms (`:3-11`, `E338`'s rule 3); `E339` puts `RecvFdR` after `SendFdR` and `sock-recv-fd` after `sock-send-fd` | agrees: the three sums after `RecvFdR`'s last constructor, the three externs after `(extern sock-recv-fd …)`; no header edit |
| `pool.port`, `E349`'s view (its SPEC `:388-398`) | `pool-view-read-word` on `(PoolView n)`, `pool-write-word` on `(Pool n)` | `PoolView` and `pool-view-close` exist only once `E349` lands | **constrains:** `E349` is a hard predecessor; the block goes after `(extern pool-view-close …)`. Row VIEW-WRITE gates that no crossing writes a view |
| `fd.port:36` | `fd-dup` in `fd.port` | `fcntl` is the last line; `E298` edits `read` at `:34` alone (its SPEC `:177`) | agrees: the block after `(extern fcntl …)` |
| `sys-lib`, `sys.chiral:3063-3104` | eight entries | `E199` inserts after `(cons nb-sock-recv-t` (`:3092`), `E339` after `(cons nb-sock-send-fd-t`, `E349` after `(cons nb-pool-close-t` | agrees: eight entries after `E339`'s `(cons nb-rfd-drop-t`, the closing run gaining eight `)` |
| the E76 permits, `lib/lowering/tal/target-linux.manifest:20-75` | three rows | numbers recur by name already (0 at `:22`, `:48`; 1 at `:23`, `:47`; 257 at `:36`, `:37`, `:46`); `row-find` looks rows up by name (`lib/lowering/tal/sys-check.chiral:22-27`); `E199` adds `nb-sock-send-rest 44`, `E349` two rows at 72 | agrees: 44 and 72 beside theirs are sound, since no name repeats. `E338`'s rule 2 sentence that no two units add the same number described its three units; the lookup is by name |
| the table, `lib/lowering/tal/crossing-wraps.chiral:22-70` | six rows | `E339`'s `"sock-recv-fd"` row lands after `E199`'s `"sock-send-fd"` | agrees: six rows after `"sock-recv-fd"`, the closing run gaining six `)` |
| the entry stub (`lib/lowering/compile-emit.chiral:238-251`, `cw-entry-fn` at `lib/lowering/tal/sys-linkage.chiral:105`) | not in the design | `cw-entry-fn` forwards `k` parameters, `k` the first call's argument count (`compile-emit.chiral:251`); an erased `(0 n I64)` is no argument, as `pool-write`'s three show | agrees: `sock-send-some` 2, `sock-recv-some` 2, `sock-poll` 3 (§6), `pool-write-word` 3, `pool-view-read-word` 2, `fd-dup` 1 |
| extern honesty, `lib/module/loader.chiral:472-474` | not in the design | a routed name with a `->` spine is refused; `pool-write`'s `(-> (0 n I64) (=> …))` is admitted | agrees: every face's routed arrow is `=>` |
| `E277`'s dependent-seat walk (`prog/gate-dep-seat.chiral:471`) | not in the design | the walk counts `(w …)` seats (`:351-386`); `pool-write`'s `(0 n I64)` is none | agrees: the six faces add no seat, the census string unchanged |
| image bytes | not in the design | `sys-lib` is linked into every image (`E349` SPEC §2, the image row) | **constrains:** the first agreement is `C2 == C3`; step 2 re-pins Phase 58's corpus and Phase 61's `Q`; Phase 25's R6 base (`tools/test/apply-word.sh:147`, `df30ae8b`) moves in a commit of its own after step 2, as `7a115d08` did for `E266` |
| the hand map, `tools/syscall-map/syscall-map.py:143-155` | not in the design | `E199` edits the `"sock-send-fd":` line, `E339` adds a line after it, `E349` rewrites the `"pool-create":` line and adds one after it | **constrains:** one new line after the line holding `"spawn":`, which no other unit edits |
| names | every name `git grep -w` free (decision 27, `:396`) | `grep -rlw` over `lib/`, `prog/`, `tools/` at HEAD, working tree included, of the 31 definition sites (§5) and the eight routines' labels: none occurs; none carries a reserved component word or equals a reserved bare word (`E342` SPEC `:149-160`) | agrees |
| the phase number | the next free | re-grepped by the SPEC audit at `f0665dea`: `run_phase` lines reach 147 (HEAD and working copy); committed claims 148 `E349`, 149 `E352`, 150 `E209`, 151 `E351`, 152 `E354`, 153 `E355`, 154 `E358` (committed at its audit, `d8416bb5`), 155 `E213`, 156 `E359`, 157 `E198`; the working tree's untracked SPECs claim 158 (`E360`) and 159 (`E357`, its §2 row S), each before this audit; `Phase 160`, `phase 160` and `run_phase 160` occur nowhere under `docs/`, `records/`, `.planning/`, `prog/` or `tools/`, working tree included, nor in history (`git log -S`) | **constrains:** Phase 160, re-grepped at step 0 |
| the gate's form | native (dispatch; `E199` SPEC §2, the gate's form) | since 2026-10-03 every gate is chirality with a run mutant per row (`records/author-calls.md:545`, `:546`, `:549`); a judge is a raw `.chiral` module with no `extern` or `porttype` (`:698`), built by `tools/test/judge.sh:51-58` on `lib/evidence/gate-judge.chiral`; a judge reads a source file by `gj-read-path` and `read-all-str` (`prog/gate-dep-seat.chiral:117`, `:427`) | agrees: judge `prog/gate-hop-crossings.chiral`, front end `tools/test/hop-crossings.sh`, fixtures under `tools/test/samples/e356/` (Phase 7 does not sweep them). The body check reads `sys.chiral` with `surface/sexp` |
| `E298`, `E262`, `E267`, `E342` landing on either side | not in the design | each unbuilt (`docs/elements/ledger.md`); `E298`'s reach rule counts every argument of a syscall number absent from its position table as a pointer and admits the `Pool`'s own mapping by key (its SPEC `:388-402`); `E262`'s leaf carries a row and pins per routed extern (its SPEC `:61`, `:68`); `E267` rewrites `nb-pool-read` alone (its SPEC `:230-231`); `E342` seeds `E339`'s twelve and leaves each row's names to that row (its SPEC `:55`) | **constrains:** rule 6 of §3 and step 4 |

- **Constraints carried into §3:** eleven defs (§6), two of them floor helpers owning a syscall; the
  errno classes for both sums; the count refined `(> 0)`; the witness read by
  `ti-sget`; the overflow-free offset test; `E349` before this element; each
  insertion after an `E339` or `E349` anchor and each closing run counted on
  HEAD; the hand map's own line; `C2 == C3` and the three image pins; Phase 160;
  rule 6 for `E298`, `E262`, `E267`; step 4 for `E342`.
- **Refusals:** none. Every target admits element 1's shape.

### Prior art

FD-206 (`records/findings.md:6049-6076`) pins the send this element copies:
libwayland's flush sends under `MSG_NOSIGNAL | MSG_DONTWAIT` and advances by
the count returned (`WLCONNC:495`, `:503`), and the kernel raises `SIGPIPE` only
when the flag is absent (`LXAFUNIXC:2390`, `LXSEND2:214-217`); it pins the
unix peer's `ECONNRESET` on a close with unread data (`LXAFUNIXC:717-718`).
FD-219 (`:6393-6397`) pins the aligned quadword as one access (NISDM3:18286)
and the store and load order the ring rests on. The pins quoted here and in no
`FD` row yet, each under FD-206's or FD-209's evidence: `MSG_DONTWAIT` failing
`EAGAIN` per call (`LXSEND2:167-172`, `LXRECV2:105-111`), the flag values
(`LXSOCKETH:311`, `:319`), `F_DUPFD_CLOEXEC` as `f_dupfd(argi, filp,
O_CLOEXEC)` (`LXFSFCNTLC:458-459`) at 1030 (`LXFCNTLH:29`,
`LXASMFCNTLH:192`), and `fcntl`'s `unsigned int fd` (`LXFSFCNTLC:573`), the
reason for the bound. `grep` of `records/findings.md` for `F_DUPFD_CLOEXEC`
and `DUPFD` finds nothing, so a row quoting the `fcntl` lines is owed,
clerical, the orchestrator's. Published practice for a non-blocking partial
send is libwayland's, which this element follows; no published system was found
reading a shared cursor through a crossing rather than an inline load, and none
is needed: the crossing is one `mov` and a call boundary is a compiler barrier
(FD-219, `LXX86BARH:50`, `:55`).

## 3. Change plan (ordered, commit-sized)

### Build order against E199, E339, E349 and the units sharing text

| file | E356 | E199 | E339 | E349 |
|---|---|---|---|---|
| `lib/lowering/tal/sys.chiral` | eleven defs after `nb-sock-recv-fd-t` (§6); eleven entries after `(cons nb-rfd-drop-t` | `nb-sys-send-fd-t`'s head; two defs after `nb-sock-recv-t`; two entries after `(cons nb-sock-recv-t` | five defs after `nb-sock-send-fd-t`; five entries after `(cons nb-sock-send-fd-t` | the pool block; six defs after `nb-pool-close-t`; eight entries after `(cons nb-pool-close-t` |
| `lib/lowering/tal/target-linux.manifest` | three rows after the `nb-sys-recvmsg` row | `nb-sock-send-rest` after the `nb-sock-recv` row | `nb-sys-recvmsg` after `nb-sock-send-rest` | four rows after `nb-sys-fstatfs-type` |
| `lib/lowering/tal/crossing-wraps.chiral` | six rows after `"sock-recv-fd"` | one row after `"sock-recv"`; the header | one row after `"sock-send-fd"` | seven rows after `"pool-close"` |
| `lib/ports/sock.port` | five data after `RecvFdR` (§6); three externs after `sock-recv-fd` | `SendFdR` | `RecvFdR`, its extern, the note | none |
| `lib/ports/pool.port` | one block after `pool-view-close` | none | none | the header, two blocks, the façade line |
| `lib/ports/fd.port` | one block after `fcntl` | none | none | none |
| `tools/syscall-map/syscall-map.py` | one line after the `"spawn":` line | the `"sock-send-fd":` line | one line after it | the `"pool-create":` line, one after it |
| `docs/definitions/syscall-map.md` | regenerated | regenerated | regenerated | regenerated |

No def, row, line or comment is edited by two of them. They share the three
closing runs, the regenerated doc and line numbers. The rules, `E338`'s and
`E339`'s carried:

1. **Anchors are names.** Every insertion point in step 2 is a def, entry, row
   or extern `E339` or `E349` adds, so E356 lands after both by construction
   and inserts directly after them. A line number here is HEAD's at
   `300baad5`; step 0 re-reads each anchor and moves numbers only.
2. **Closing runs are counted on HEAD.** `sys-lib` gains eleven `)`, the
   manifest list three, the table six, over whatever HEAD's runs hold, matched
   `(cons` for `)` against the reader. Rows are found by name; no other unit
   adds these names.
3. **No header is edited.** `sock.port`'s header is `E338`'s and names no
   sum's arms; `pool.port`'s is `E349`'s. Each new sum carries its own comment.
4. **Builds are serial.** One lib-touching build in flight across the tree.
   The order is `E199`, `E339`, `E349`, then E356, then `E357`. A fixpoint
   reached on a base another unit has since landed on is re-run on HEAD before
   it lands. Between step 2's commit and the Phase 25 commit after it, Phase 25
   reads red at R6, so no other image-moving unit lands in that window.
5. **The gate reads its own crossings and the floor beneath.** E356's fixtures
   call `socketpair`, `sock-close`, `open-ro`, `adopt-fd`, `fd-close`, `fcntl`
   at `F_GETFD`, `read`, `pool-create`, `pool-write`, `pool-read`, `pool-close`, `pool-map`,
   `pool-view-close`, `print`, `sock-listen`, `sock-connect`, `sock-accept`, `lsock-close` (§6) and the six new
   crossings. No predecessor's mutant or fixture calls a new crossing, so
   E356's landing moves no pinned red set of theirs; every E356 mutant anchors
   on an E356 def span or `.port` line.
6. **Whichever lands second carries the shared text.** With `E298`: its reach
   probe's position table gains `recvfrom` 45 with pointer arguments 1, 4 and
   5 (`sendto` 44 with 1 and 4 comes with `E199`'s worker); the admitted table
   gains the key `pool-write-word` for the `Pool`'s own mapping (`ti-sput`)
   beside `pool-write` and `pool-close`; `sendto` 44 argument 1 for the key
   `sock-send-some` sits beside `write` 1 argument 1, as `E199`'s worker needs
   it for `sock-send-fd`; the key `sock-poll` at `poll` 7 argument 0, beside `nb-poll`'s (§6); row R's key count rises by six. With `E262`: the six
   keys go into the leaf as `kx-typed` rows at `kf-cross`, each text the
   extern's face text from step 2 and §6, with pins for `SendSomeR`, `RecvSomeR`,
   `SockPollR`, `PollSocks`, `PollLSocks`, `PoolViewWordR` and `FdDupR`; B0's row and pin counts rise
   by six and seven. With `E267`: none, since `nb-pool-view-read-word` builds
   its own `pvw-r` and `E267` rewrites `nb-pool-read` alone. Where E356 lands
   first, each of those SPECs owes the text, and §5 states it. `E342`'s file is
   step 4's.

### Step 0: re-measure (writes nothing)
- **Predecessors:** `E199`, `E339` and `E349` have landed step 2: `sys.chiral`
  holds `nb-sock-recv-fd-t` and `(cons nb-rfd-drop-t`; the manifest holds the
  `nb-sys-recvmsg` row; the table holds `"sock-recv-fd"`; `sock.port` holds
  `RecvFdR` and `(extern sock-recv-fd …)`; `pool.port` holds `PoolView`,
  `pool-map` and `(extern pool-view-close …)`; `pool-create` answers a pool
  whose memfd `pool-map` maps. Otherwise stop and report. Their gate steps
  need not have landed.
- **Anchors:** each of the above found once; in `fd.port`, `(extern fcntl `;
  in `syscall-map.py`, the line holding `"spawn":`. Line numbers move, nothing
  else.
- **States:** record whether `E298`, `E262`, `E267` and `E342` have landed, and
  take rule 6's branch for each and step 4's for `E342`.
- **Names:** the 41 names of §5 and the labels `nb-sys-send-some`,
  `nb-sock-send-some`, `nb-sys-recv-some`, `nb-sock-recv-some`, `nb-sock-poll`, `nb-sock-poll-n`,
  `nb-sock-poll-put`, `nb-sock-poll-back`, `nb-pool-write-word`, `nb-pool-view-read-word`,
  `nb-fd-dup` occur nowhere under `lib/`, `prog/` or `tools/` (`grep -rlw`).
- **Phase number:** grep `tools/test/run-tests.sh` (HEAD and working copy),
  `docs/`, `records/`, `.planning/`, `prog/` and `tools/test/*.sh` for
  `run_phase 160`, `Phase 160` and `phase 160`. A `run_phase 160` line, or a
  claim committed before this SPEC's, moves the gate to the next free number,
  and §4 follows it.
- **Baseline reading:** step 1's fixtures built by today's
  `bin/chirality-bin` over today's `lib/` each refuse (`load: unknown name`
  for the first new name each meets; record the text). This is §4's baseline.
- **Size:** S.

### Step 1: the fixtures
- **Target:** `tools/test/samples/e356/`, twenty-one roots (§6), each
  `(import "prelude/prelude") (import "ports/ports")` and a
  `(def compile-main (=> I64 I64) …)`, every arm of every case present and
  every live handle discharged; a value of a non-sum type such as `(Pool n)` is
  bound by `(let (1 x …) …)`, never by `case` (D6's first draft: `load: bad
  case branch`). Every pool call passes the erased `n` first, as `pool-close`'s
  callers do (`prog/scriba/samples/t4_minimal.prog:13`), so `pool-write-word
  pl 0 w` below reads `(pool-write-word 4096 pl 0 w)`. Bytes compare by
  `str-eq` over `bytes->str`. A probe is `p =
  (open-ro devnull)` closed by `(fd-close (adopt-fd p))`, `devnull` in
  `prog/samples/e106_drain_control.prog:21`'s form (`E349` SPEC §2, the slot
  probe row); a slot check is `(fcntl p 1 0)`. Exit 42 is green; every other
  code names the first thing that failed. Each header states its rows, codes
  and why each discriminates, as `prog/samples/e127_sock_connect_err.prog:1-14`
  does.
  - `send-some.prog`, row SEND: `socketpair` → `a b`;
    `sock-send-some a (brepeat (str->bytes "x") 1048576)` → `ss-sent k a2`
    with `0 < k < 1048576`; `sock-send-some a2
    (str->bytes "y")` → `ss-again a3`; a drain of
    `b` by `sock-recv-some b 65536` until `rs-again`, through a local `(data
    DrainR () (drain-r (n I64) (1 s Sock)) (drain-bad (code I64) (1 s Sock)))`,
    sums exactly `k`; then `sock-send-some a3 (str->bytes "z")` → `ss-sent 1`; then `sock-recv-some b 16` → `rs-bytes "z"`. Codes: 1
    `sp-err`; 2, 3, 4 the first send's `ss-again`, `ss-closed`, `ss-err`; 5
    `k` out of range; 10, 11, 12 the second
    send's `ss-sent`, `ss-closed`, `ss-err`; 13 `a3`'s send not `ss-sent 1`;
    14 the drained sum not `k`; 15 the drain met `rs-closed`, 16 `rs-err`; 17,
    18, 19 the last read's `rs-again`, `rs-closed`, `rs-err`, 20 its bytes not `"z"` (§6).
  - `send-closed.prog`, row CLOSED: `socketpair`; `sock-close b`;
    `sock-send-some a (str->bytes "q")` → `ss-closed a2`;
    `sock-recv-some a2 16` → `rs-closed`. Codes: 1 `sp-err`; 2, 3, 4
    `ss-sent`, `ss-again`, `ss-err`; 10, 11, 12 `rs-bytes`,
    `rs-again`, `rs-err` (code 5 unused, §6). A `SIGPIPE` ends the run by signal, which the judge
    reads as `gj-signaled`.
  - `recv-reset.prog`, row RESET: `socketpair`; `sock-send-some a (str->bytes
    "unread")` → `ss-sent 6 a2`; `sock-close b`; `sock-recv-some a2 16` →
    `rs-closed a3` (the kernel's `-104`); `sock-recv-some a3 16` → `rs-closed`
    (0). Codes: 1 `sp-err`; 2 the send not `ss-sent 6`; 10, 11, 12 the first
    read's `rs-bytes`, `rs-again`, `rs-err`; 20, 21, 22 the second read's.
  - `recv-bytes.prog`, row BYTES: `socketpair`; `sock-send-some b (str->bytes
    "0123456789")` → `ss-sent 10 b2`; `sock-recv-some a 4` → `rs-bytes "0123"`;
    `sock-recv-some a2 100` → `rs-bytes "456789"` of length 6. Codes: 1
    `sp-err`; 2 the send not `ss-sent 10`; 10 to 13 the first read's other arms
    and its bytes; 20 to 23 the second's.
  - `sock-ebadf.prog`, row EBADF: probe `p`; `socketpair`, `a` at slot `p`, the lowest free (`E349` SPEC §2, the slot probe row); `(fd-close
    (adopt-fd p))`; `sock-send-some a1 (str->bytes "x")` → `ss-err 9 a2`;
    `sock-recv-some a2 4` → `rs-err 9 a3`; `sock-close a3` (its close answers
    `-9`, discarded by `Unit`), `sock-close b`. Codes: 1 `sp-err`; 2, 3, 4
    `ss-sent`, `ss-again`, `ss-closed`; 5 the errno not 9; 10, 11, 12
    `rs-bytes`, `rs-again`, `rs-closed`; 13 the errno not 9.
  - `sock-poll.prog`, row POLL, and `poll-bound.prog`, row POLL-BOUND (built by SB
    alone): §6. ⚑ *Said until 2026-11-22: `sock-number.prog`, row NUMBER, the numbers
    of a socketpair read `p` and `p + 1`; retired with `sock-fd-number`.*
  - `sock-bound.prog`, row BOUND, built by SB alone: `socketpair`;
    `sock-send-some a (str->bytes "x")` → `ss-err 9 a2`;
    `sock-recv-some b 4` → `rs-err 9`. Codes: 1 `sp-err`; 2, 3, 4
    `ss-sent`, `ss-again`, `ss-closed`; 5 the errno; 10, 11, 12
    `rs-bytes`, `rs-again`, `rs-closed`; 13 the errno (code 6 unused, §6).
  - `pool-word.prog`, row WORD: `pool-create 4096` → `pl fd`; `pool-map 4096
    fd` → `pm-r s v f` (`pm-kind`, `pm-unsealed`, `pm-size`, `pm-err` codes 2
    to 5); `pool-write-word pl 0 7237970108939055973` (`"e356word"`
    little-endian, every byte nonzero); `pool-write-word pl2 4088 -1`;
    `pool-view-read-word v 0` → `7237970108939055973`; `pool-read pl3 0 8` →
    `"e356word"` (the word at `base + 0`, low byte first); `pool-view-read-word
    v2 4088` → `-1`; `pool-view-read-word v3 8` → `0`; `pool-view-close`, then
    `pool-close`, then `fd-close f` (the pool closed after the last view read,
    `E349` SPEC §2). Codes: 1 none (`pool-r` is one arm); 2 to 5 the map; 10
    the word at 0; 11 the bytes; 12 the word at 4088; 13 the word at 8.
  - `pool-word-oob-wneg.prog`, `-whigh`, `-wodd`, rows W-NEG, W-HIGH, W-ODD:
    `pool-create 4096`, then `pool-write-word` at `-8`, `4096`, `4`, then the
    pool and its `Fd` closed and exit 42. `pool-word-oob-rneg.prog`, `-rhigh`,
    `-rodd`, rows R-NEG, R-HIGH, R-ODD: `pool-create`, `pool-map`, then
    `pool-view-read-word` at `-8`, `4096`, `12`, then each handle closed and
    exit 42. Expected exit 234 for each: 42 means the access ran.
  - `fd-dup.prog`, row DUP: `pool-create 4096` → `pl fd`; probe `q`;
    `pool-write pl 0 (str->bytes "e356 dup bytes!!")`; `fd-dup fd` →
    `fd-dup-r f c`; `(fcntl q 1 0)` is 1 (the copy took `q`, close-on-exec);
    `(read q 16)` is the 16 bytes (one open file); `fd-close c`; `(fcntl q 1
    0)` is `-9`. Codes: 2 `fd-dup-err`; 3 `F_GETFD` not 1; 4 the bytes; 5 `q`
    open after the copy's close.
  - `fd-dup-forged-hi.prog`, `fd-dup-forged-lo.prog`, rows FORGED-HI,
    FORGED-LO: probe slot `p` kept open; probe `q` closed; `fd-dup (adopt-fd
    (+ p 4294967296))`, and `(- p 4294967296)`, → `fd-dup-err 9 f'`; `(fcntl q
    1 0)` is `-9` (no copy made); `fd-close f'`. Codes: 2 `fd-dup-r` (both
    `Fd`s closed); 3 the errno not 9; 4 `q` open.
  - `fd-dup-full.prog`, row FULL, run as `/bin/sh -c 'ulimit -n 16 && exec
    "$0"' <elf>`: `pool-create 4096` → `pl fd`; a recursive `fill` opening
    `devnull` until `open-ro` answers below 0, at most 64 times; `fd-dup fd` →
    `fd-dup-err 24 f`. Codes: 7 the fill met no `-24` (precondition); 2
    `fd-dup-r`; 3 the errno not 24.
  - `view-write.chiral`, row VIEW-WRITE: `(def w (=> (1 v (PoolView 4096))
    (PoolView 4096)) (lam (v) (pool-write-word 4096 v 0 1)))` and a
    `compile-main` answering 0. Refused at check.
  - `recv-zero.chiral`, row ZERO: `(def z (=> (1 s Sock) RecvSomeR) (lam (s)
    (sock-recv-some s 0)))` and a `compile-main` answering 0. Refused at check
    (D13).
- **Size:** M, about 430 lines (§6).

### Step 2: the helpers, the bodies, the rows, the sums (compiler source, one commit)
- **Target:** `lib/lowering/tal/sys.chiral`,
  `lib/lowering/tal/target-linux.manifest`,
  `lib/lowering/tal/crossing-wraps.chiral`, `lib/ports/sock.port`,
  `lib/ports/pool.port`, `lib/ports/fd.port`, and
  `tools/syscall-map/syscall-map.py` with `docs/definitions/syscall-map.md`
  regenerated.
- **Change, `sys.chiral`:** after `E339`'s `nb-sock-recv-fd-t` def, the block
  below. The registers, constants, frames and shapes are the contract. Every
  def's `t-seq`, `ti-tcase`, `cons`, `pair`, `ti-fn` and instruction arity was
  checked by a script over this text and the text compiled and ran in the
  scratch build (D1 to D12); the implementer still checks it against the
  reader. Each line a mutant in §4 names occurs once in its def's span.

  ```
  ; ── E356: the hop table's crossings (shrednet/SN7) ──
  ; Two floor helpers, nb-sys-send-some and nb-sys-recv-some, and nb-fd-dup each
  ; own one ti-sys and one E76 row, and answer -9 (nb-fd-dup: fd-dup-err 9) with
  ; no syscall for an fd outside [0, 2147483647], since the kernel takes the fd as
  ; 32 bits. nb-sock-send-some, nb-sock-recv-some, the four poll defs and the two
  ; pool word bodies issue no ti-sys (the E127 rule at nb-sock-connect-t's
  ; comment). The pool word bodies are one aligned 8-byte access each, a ti-sput
  ; or ti-sget at sw64 (one mov, x-sstore-word / x-sload-word), never nb-put-u64,
  ; nb-get-u64 or nb-copy, which move one byte at a time and so tear a word a
  ; concurrent writer moves.

  ; sendto(fd, ptr, len, MSG_DONTWAIT | MSG_NOSIGNAL, NULL, 0) -> bytes queued |
  ; -errno, nr 44 (LXSYSTBL64:56). Never waits; a vanished peer is -EPIPE, no SIGPIPE.
  (def nb-sys-send-some-t TIFn
    (ti-fn "nb-sys-send-some" 3 9
      (t-seq (ti-const 3 0)
      (t-seq (ti-prim 4 (op-lti) 0 3)                     ; fd < 0 ?  (true=tag0)
        (ti-tcase 4 false
          (cons (pair (pair 0 nil) (t-seq (ti-const 5 -9) (ti-ret 5)))
          (cons (pair (pair 1 nil)
            (t-seq (ti-const 6 2147483647)
            (t-seq (ti-prim 7 (op-lti) 6 0)               ; 2147483647 < fd ?  (true=tag0)
              (ti-tcase 7 false
                (cons (pair (pair 0 nil) (t-seq (ti-const 5 -9) (ti-ret 5)))
                (cons (pair (pair 1 nil)
                  (t-seq (ti-const 5 16448)               ; MSG_DONTWAIT 64 | MSG_NOSIGNAL 16384
                  (t-seq (ti-sys 8 44 (cons 0 (cons 1 (cons 2 (cons 5 (cons 3 (cons 3 nil)))))))
                    (ti-ret 8))))
                nil))
                none))))
          nil))
          none)))))

  ; nb-sock-send-some(sock, bytes) -> SendSomeR: one send of the whole payload
  ; through nb-sys-send-some. ss-sent=0 (count sock) on r >= 0, ss-again=1 (sock)
  ; on -11 EAGAIN, ss-closed=2 (sock) on -32 EPIPE or -104 ECONNRESET, ss-err=3
  ; (errno sock) otherwise. The Sock comes back on every arm.
  (def nb-sock-send-some-t TIFn
    (ti-fn "nb-sock-send-some" 2 15
      (t-seq (ti-bptr 2 1)                                ; payload address
      (t-seq (ti-blen 3 1)                                ; payload length
      (t-seq (ti-call 4 "nb-sys-send-some" (cons 0 (cons 2 (cons 3 nil))))   ; r = count | -errno
      (t-seq (ti-const 5 0)
      (t-seq (ti-prim 6 (op-lti) 4 5)                     ; r < 0 ?  (true=tag0)
        (ti-tcase 6 false
          (cons (pair (pair 0 nil)
            (t-seq (ti-prim 7 (op-sub) 5 4)               ; errno = 0 - r
            (t-seq (ti-const 8 11)
            (t-seq (ti-prim 9 (op-eqi) 7 8)               ; EAGAIN ?  (true=tag0)
              (ti-tcase 9 false
                (cons (pair (pair 0 nil)
                  (t-seq (ti-cona 10 1 (cons 0 nil))      ; (ss-again sock)  tag1
                    (ti-ret 10)))
                (cons (pair (pair 1 nil)
                  (t-seq (ti-const 10 32)
                  (t-seq (ti-prim 11 (op-eqi) 7 10)       ; EPIPE ?  (true=tag0)
                    (ti-tcase 11 false
                      (cons (pair (pair 0 nil)
                        (t-seq (ti-cona 12 2 (cons 0 nil))   ; (ss-closed sock)  tag2
                          (ti-ret 12)))
                      (cons (pair (pair 1 nil)
                        (t-seq (ti-const 12 104)
                        (t-seq (ti-prim 13 (op-eqi) 7 12) ; ECONNRESET ?  (true=tag0)
                          (ti-tcase 13 false
                            (cons (pair (pair 0 nil)
                              (t-seq (ti-cona 14 2 (cons 0 nil))   ; (ss-closed sock)  tag2, the reset
                                (ti-ret 14)))
                            (cons (pair (pair 1 nil)
                              (t-seq (ti-cona 14 3 (cons 7 (cons 0 nil)))   ; (ss-err errno sock)  tag3
                                (ti-ret 14)))
                            nil))
                            none))))
                      nil))
                      none))))
                nil))
                none)))))
          (cons (pair (pair 1 nil)
            (t-seq (ti-cona 7 0 (cons 4 (cons 0 nil)))    ; (ss-sent count sock)  tag0
              (ti-ret 7)))
          nil))
          none))))))))

  ; recvfrom(fd, ptr, n, MSG_DONTWAIT, NULL, NULL) -> bytes read | -errno, nr 45
  ; (LXSYSTBL64:57). Never waits; no control buffer, so nothing a peer attaches is
  ; installed.

  (def nb-sys-recv-some-t TIFn
    (ti-fn "nb-sys-recv-some" 3 9
      (t-seq (ti-const 3 0)
      (t-seq (ti-prim 4 (op-lti) 0 3)                     ; fd < 0 ?  (true=tag0)
        (ti-tcase 4 false
          (cons (pair (pair 0 nil) (t-seq (ti-const 5 -9) (ti-ret 5)))
          (cons (pair (pair 1 nil)
            (t-seq (ti-const 6 2147483647)
            (t-seq (ti-prim 7 (op-lti) 6 0)               ; 2147483647 < fd ?  (true=tag0)
              (ti-tcase 7 false
                (cons (pair (pair 0 nil) (t-seq (ti-const 5 -9) (ti-ret 5)))
                (cons (pair (pair 1 nil)
                  (t-seq (ti-const 5 64)                  ; MSG_DONTWAIT
                  (t-seq (ti-sys 8 45 (cons 0 (cons 1 (cons 2 (cons 5 (cons 3 (cons 3 nil)))))))
                    (ti-ret 8))))
                nil))
                none))))
          nil))
          none)))))

  ; nb-sock-recv-some(sock, n) -> RecvSomeR: one read of at most n bytes into a
  ; fresh n-byte cell through nb-sys-recv-some, truncated to r by nb-copy
  ; (nb-sock-recv-t's form). rs-bytes=0 (bs sock) on r > 0, rs-closed=2 (sock) on
  ; r = 0 or -104 ECONNRESET, rs-again=1 (sock) on -11 EAGAIN, rs-err=3 (errno
  ; sock) otherwise. The Sock comes back on every arm.
  (def nb-sock-recv-some-t TIFn
    (ti-fn "nb-sock-recv-some" 2 14
      (t-seq (ti-bnew 2 1)                                ; fresh n-byte cell
      (t-seq (ti-bptr 3 2)                                ; payload address for the kernel
      (t-seq (ti-call 4 "nb-sys-recv-some" (cons 0 (cons 3 (cons 1 nil))))   ; r = count | -errno
      (t-seq (ti-const 5 0)
      (t-seq (ti-prim 6 (op-lti) 5 4)                     ; 0 < r ?  (true=tag0=DATA)
        (ti-tcase 6 false
          (cons (pair (pair 0 nil)
            (t-seq (ti-bnew 7 4)                          ; fresh r-length cell
            (t-seq (ti-call 8 "nb-copy" (cons 7 (cons 2 (cons 5 (cons 5 (cons 4 nil))))))
            (t-seq (ti-cona 9 0 (cons 8 (cons 0 nil)))    ; (rs-bytes bs sock)  tag0
              (ti-ret 9)))))
          (cons (pair (pair 1 nil)
            (t-seq (ti-prim 7 (op-eqi) 4 5)               ; r == 0 ?  (true=tag0=end of stream)
              (ti-tcase 7 false
                (cons (pair (pair 0 nil)
                  (t-seq (ti-cona 8 2 (cons 0 nil))       ; (rs-closed sock)  tag2
                    (ti-ret 8)))
                (cons (pair (pair 1 nil)
                  (t-seq (ti-prim 8 (op-sub) 5 4)         ; errno = 0 - r
                  (t-seq (ti-const 9 11)
                  (t-seq (ti-prim 10 (op-eqi) 8 9)        ; EAGAIN ?  (true=tag0)
                    (ti-tcase 10 false
                      (cons (pair (pair 0 nil)
                        (t-seq (ti-cona 11 1 (cons 0 nil))   ; (rs-again sock)  tag1
                          (ti-ret 11)))
                      (cons (pair (pair 1 nil)
                        (t-seq (ti-const 11 104)
                        (t-seq (ti-prim 12 (op-eqi) 8 11) ; ECONNRESET ?  (true=tag0)
                          (ti-tcase 12 false
                            (cons (pair (pair 0 nil)
                              (t-seq (ti-cona 13 2 (cons 0 nil))   ; (rs-closed sock)  tag2, the reset
                                (ti-ret 13)))
                            (cons (pair (pair 1 nil)
                              (t-seq (ti-cona 13 3 (cons 8 (cons 0 nil)))   ; (rs-err errno sock)  tag3
                                (ti-ret 13)))
                            nil))
                            none))))
                      nil))
                      none)))))
                nil))
                none)))
          nil))
          none))))))))

  ; ⚑ nb-sock-fd-number-t, an identity body answering (sock-number-r number
  ; sock), stood here until 2026-11-22; records/author-calls.md:755 refuses a
  ; descriptor integer leaving the TAL floor, so it is removed (revisit SN-43).
  ; The poll over handles goes here: nb-sock-poll-n-t, nb-sock-poll-put-t,
  ; nb-sock-poll-back-t and nb-sock-poll-t, §6's contract, written at implement
  ; time against it; none issues a ti-sys, nb-sys-poll owning poll's one row.


  ; nb-pool-write-word(pool, off, word) -> (Pool n): [base + off] := word, one
  ; ti-sput at sw64. The witness [base|size] is read by ti-sget at sw64, slots 0
  ; and 1; the region is the cell base - 8 at slot off / 8 (the pool block's -8
  ; idiom).
  ; off < 0, size - 8 < off (off + 8 > size, written so it cannot wrap) or off & 7
  ; nonzero -> nb-arena-fail(-22), nb-pool-read's exit. Returns the pool cell.
  (def nb-pool-write-word-t TIFn
    (ti-fn "nb-pool-write-word" 3 18
      (t-seq (ti-const 3 0)
      (t-seq (ti-sget 4 (sw64) 0 3)                       ; base, witness slot 0
      (t-seq (ti-const 5 1)
      (t-seq (ti-sget 6 (sw64) 0 5)                       ; size, witness slot 1
      (t-seq (ti-prim 7 (op-lti) 1 3)                     ; off < 0 ?  (true=tag0)
        (ti-tcase 7 false
          (cons (pair (pair 0 nil) (t-seq (ti-const 8 -22) (t-seq (ti-call 9 "nb-arena-fail" (cons 8 nil)) (ti-ret 9))))
          (cons (pair (pair 1 nil)
            (t-seq (ti-const 8 8)
            (t-seq (ti-prim 9 (op-sub) 6 8)               ; size - 8
            (t-seq (ti-prim 10 (op-lti) 9 1)              ; size - 8 < off ?  (true=tag0)
              (ti-tcase 10 false
                (cons (pair (pair 0 nil) (t-seq (ti-const 11 -22) (t-seq (ti-call 12 "nb-arena-fail" (cons 11 nil)) (ti-ret 12))))
                (cons (pair (pair 1 nil)
                  (t-seq (ti-const 11 7)
                  (t-seq (ti-prim 12 (op-band) 1 11)      ; off & 7
                  (t-seq (ti-prim 13 (op-eqi) 12 3)       ; off & 7 == 0 ?  (true=tag0=aligned)
                    (ti-tcase 13 false
                      (cons (pair (pair 0 nil)
                        (t-seq (ti-prim 14 (op-sub) 4 8)  ; the cell base - 8
                        (t-seq (ti-prim 15 (op-div) 1 8)  ; slot off / 8
                        (t-seq (ti-sput (sw64) 14 15 2)   ; [base + off] := word, one mov
                          (ti-ret 0)))))                  ; the pool cell, threaded
                      (cons (pair (pair 1 nil) (t-seq (ti-const 16 -22) (t-seq (ti-call 17 "nb-arena-fail" (cons 16 nil)) (ti-ret 17))))
                      nil))
                      none)))))
                nil))
                none)))))
          nil))
          none))))))))

  ; nb-pool-view-read-word(view, off) -> PoolViewWordR: word := [base + off], one
  ; ti-sget at sw64, the same witness, bounds and exit as nb-pool-write-word.
  ; (pvw-r word view), tag 0.

  (def nb-pool-view-read-word-t TIFn
    (ti-fn "nb-pool-view-read-word" 2 18
      (t-seq (ti-const 3 0)
      (t-seq (ti-sget 4 (sw64) 0 3)                       ; base, witness slot 0
      (t-seq (ti-const 5 1)
      (t-seq (ti-sget 6 (sw64) 0 5)                       ; size, witness slot 1
      (t-seq (ti-prim 7 (op-lti) 1 3)                     ; off < 0 ?  (true=tag0)
        (ti-tcase 7 false
          (cons (pair (pair 0 nil) (t-seq (ti-const 8 -22) (t-seq (ti-call 9 "nb-arena-fail" (cons 8 nil)) (ti-ret 9))))
          (cons (pair (pair 1 nil)
            (t-seq (ti-const 8 8)
            (t-seq (ti-prim 9 (op-sub) 6 8)               ; size - 8
            (t-seq (ti-prim 10 (op-lti) 9 1)              ; size - 8 < off ?  (true=tag0)
              (ti-tcase 10 false
                (cons (pair (pair 0 nil) (t-seq (ti-const 11 -22) (t-seq (ti-call 12 "nb-arena-fail" (cons 11 nil)) (ti-ret 12))))
                (cons (pair (pair 1 nil)
                  (t-seq (ti-const 11 7)
                  (t-seq (ti-prim 12 (op-band) 1 11)      ; off & 7
                  (t-seq (ti-prim 13 (op-eqi) 12 3)       ; off & 7 == 0 ?  (true=tag0=aligned)
                    (ti-tcase 13 false
                      (cons (pair (pair 0 nil)
                        (t-seq (ti-prim 14 (op-sub) 4 8)  ; the cell base - 8
                        (t-seq (ti-prim 15 (op-div) 1 8)  ; slot off / 8
                        (t-seq (ti-sget 16 (sw64) 14 15)  ; word := [base + off], one mov
                        (t-seq (ti-cona 17 0 (cons 16 (cons 0 nil)))   ; (pvw-r word view)  tag0
                          (ti-ret 17))))))
                      (cons (pair (pair 1 nil) (t-seq (ti-const 16 -22) (t-seq (ti-call 17 "nb-arena-fail" (cons 16 nil)) (ti-ret 17))))
                      nil))
                      none)))))
                nil))
                none)))))
          nil))
          none))))))))

  ; nb-fd-dup(fd) -> FdDupR: fcntl(fd, F_DUPFD_CLOEXEC 1030, 0), nr 72
  ; (LXSYSTBL64:84), in its own body and outside nb-sys-fcntl: the lowest free
  ; descriptor, close-on-exec, one open file under two numbers. fd-dup-r=0 (fd
  ; copy), fd-dup-err=1 (errno fd), the original back on both.

  (def nb-fd-dup-t TIFn
    (ti-fn "nb-fd-dup" 1 10
      (t-seq (ti-const 1 0)
      (t-seq (ti-prim 2 (op-lti) 0 1)                     ; fd < 0 ?  (true=tag0)
        (ti-tcase 2 false
          (cons (pair (pair 0 nil)
            (t-seq (ti-const 3 9)
            (t-seq (ti-cona 4 1 (cons 3 (cons 0 nil)))    ; (fd-dup-err 9 fd)  tag1
              (ti-ret 4))))
          (cons (pair (pair 1 nil)
            (t-seq (ti-const 3 2147483647)
            (t-seq (ti-prim 4 (op-lti) 3 0)               ; 2147483647 < fd ?  (true=tag0)
              (ti-tcase 4 false
                (cons (pair (pair 0 nil)
                  (t-seq (ti-const 5 9)
                  (t-seq (ti-cona 6 1 (cons 5 (cons 0 nil)))   ; (fd-dup-err 9 fd)  tag1
                    (ti-ret 6))))
                (cons (pair (pair 1 nil)
                  (t-seq (ti-const 5 1030)                ; F_DUPFD_CLOEXEC
                  (t-seq (ti-sys 6 72 (cons 0 (cons 5 (cons 1 nil))))   ; the lowest free slot >= 0
                  (t-seq (ti-prim 7 (op-lti) 6 1)         ; r < 0 ?  (true=tag0)
                    (ti-tcase 7 false
                      (cons (pair (pair 0 nil)
                        (t-seq (ti-prim 8 (op-sub) 1 6)   ; errno = 0 - r
                        (t-seq (ti-cona 9 1 (cons 8 (cons 0 nil)))   ; (fd-dup-err errno fd)  tag1
                          (ti-ret 9))))
                      (cons (pair (pair 1 nil)
                        (t-seq (ti-cona 8 0 (cons 0 (cons 6 nil)))   ; (fd-dup-r fd copy)  tag0
                          (ti-ret 8)))
                      nil))
                      none)))))
                nil))
                none))))
          nil))
          none)))))
  ```

- **Change, `sys-lib`:** after `(cons nb-rfd-drop-t`, eleven lines `(cons
  nb-sys-send-some-t`, `(cons nb-sock-send-some-t`, `(cons
  nb-sys-recv-some-t`, `(cons nb-sock-recv-some-t`, `(cons nb-sock-poll-n-t`, `(cons nb-sock-poll-put-t`, `(cons
  nb-sock-poll-back-t`, `(cons nb-sock-poll-t`, `(cons nb-pool-write-word-t`, `(cons
  nb-pool-view-read-word-t`, `(cons nb-fd-dup-t`; the closing run gains eleven
  `)` (§6).
- **Change, the manifest:** after the `nb-sys-recvmsg` row,

  ```
      (cons (sys-row "nb-sys-send-some"     44)   ; E356: sendto MSG_DONTWAIT|MSG_NOSIGNAL, once (LXSYSTBL64:56)
      (cons (sys-row "nb-sys-recv-some"     45)   ; E356: recvfrom MSG_DONTWAIT, once (LXSYSTBL64:57)
      (cons (sys-row "nb-fd-dup"            72)   ; E356: fcntl F_DUPFD_CLOEXEC (LXSYSTBL64:84)
  ```

  the closing run gaining three `)`.
- **Change, the table:** after the `"sock-recv-fd"` row,

  ```
    (cons (pair "sock-send-some"      "nb-sock-send-some")      ; E356  one send, never waits, 4-way
    (cons (pair "sock-recv-some"      "nb-sock-recv-some")      ; E356  one recv, never waits, 4-way
    (cons (pair "sock-poll"           "nb-sock-poll")           ; E356  poll over handles, cell at the floor (§6)
    (cons (pair "pool-write-word"     "nb-pool-write-word")     ; E356  one aligned word store, ti-sput sw64
    (cons (pair "pool-view-read-word" "nb-pool-view-read-word") ; E356  one aligned word load, ti-sget sw64
    (cons (pair "fd-dup"              "nb-fd-dup")              ; E356  F_DUPFD_CLOEXEC, both Fds back
  ```

  the closing run gaining six `)`.
- **Change, `sock.port`:** after `RecvFdR`'s last constructor,

  ```
  ; never-waiting send and receive (E356): one send(2) under MSG_DONTWAIT and
  ; MSG_NOSIGNAL, one recv(2) under MSG_DONTWAIT, the Sock back on every arm.
  ; ss-sent is the count the kernel queued, possibly short of the payload, 0
  ; for an empty one; ss-again queued nothing; ss-closed is EPIPE or
  ; ECONNRESET, with no SIGPIPE; ss-err is any other errno, positive. rs-bytes
  ; holds 1 to n bytes; rs-again found none; rs-closed is end of stream or
  ; ECONNRESET; rs-err is any other errno. No control buffer rides the
  ; receive, so nothing a peer attaches is installed. The poll over handles,
  ; its two vectors and its sum are §6's block, after RecvSomeR; no
  ; descriptor number leaves the floor. Tags in declaration order: ss-sent 0 to
  ; ss-err 3, rs-bytes 0 to rs-err 3.
  (data SendSomeR ()
    (ss-sent   (count I64) (1 s Sock))
    (ss-again  (1 s Sock))
    (ss-closed (1 s Sock))
    (ss-err    (errno I64) (1 s Sock)))
  (data RecvSomeR ()
    (rs-bytes  (bs Bytes) (1 s Sock))
    (rs-again  (1 s Sock))
    (rs-closed (1 s Sock))
    (rs-err    (errno I64) (1 s Sock)))
  ; PollSocks, PollLSocks and SockPollR here, §6's block
  ```

  and after `(extern sock-recv-fd …)`,

  ```
  (extern sock-send-some (=> (1 s Sock) Bytes SendSomeR))
  (extern sock-recv-some (=> (1 s Sock) (refine I64 (> 0)) RecvSomeR))
  (extern sock-poll (=> (1 v PollSocks) (1 w PollLSocks) I64 SockPollR))
  ```

- **Change, `pool.port`:** after `(extern pool-view-close …)`,

  ```
  ; the aligned word (E356): one 8-byte store into a (Pool n) and one 8-byte
  ; load from a (PoolView n), each a single access, at an offset with
  ; 0 <= off, off + 8 <= n and off a multiple of 8; any other offset ends the
  ; run as pool-read's does. A shared word read byte by byte while its writer
  ; moves it can read a value it never held; these two read and write it whole.
  ; No crossing writes a view.
  (data PoolViewWordR ((n I64)) (pvw-r (word I64) (1 v (PoolView n))))
  (extern pool-write-word (-> (0 n I64) (=> (1 p (Pool n)) I64 I64 (Pool n))))
  (extern pool-view-read-word (-> (0 n I64) (=> (1 v (PoolView n)) I64 (PoolViewWordR n))))
  ```

- **Change, `fd.port`:** after `(extern fcntl …)`,

  ```
  ; fd-dup (E356): F_DUPFD_CLOEXEC, the lowest free descriptor as a second Fd
  ; for the same open file, close-on-exec. fd-dup-r hands back both;
  ; fd-dup-err hands back the original with the errno, positive.
  (data FdDupR ()
    (fd-dup-r   (1 f Fd) (1 copy Fd))
    (fd-dup-err (errno I64) (1 f Fd)))
  (extern fd-dup (=> (1 f Fd) FdDupR))
  ```

- **Change, `syscall-map.py`:** a new line after the line holding
  `"spawn":`, `    "sock-send-some": ["sendto"], "sock-recv-some":
  ["recvfrom"], "sock-poll": ["poll"], "pool-write-word": [],
  "pool-view-read-word": [], "fd-dup": ["fcntl"],`; `syscall-map.md`
  regenerated with `--md` on the base it lands on, never hand-merged.
- **Build rule:** every file above but the hand map is in
  `prog/compiler.prog`'s closure, so `build-new → test → promote` per
  `docs/definitions/working-discipline.md`: generations from one blob until two
  consecutive are byte-identical, each under `ulimit -s unlimited` and through
  `tools/contain/contain.sh` at its 3072 MB default (C1 peaked at 698 MB), a
  non-empty check before each `cmp`, a stop at `C4`. The edit adds library
  functions the emitter links into every image, so the first agreement lands at
  `C2 == C3`. Phase 58's corpus and Phase 61's `Q` are re-pinned in this
  commit; Phase 25's R6 base moves in the next (rule 4).
- **Base reading, before `C1`:** once this step's `.port` edits are in the
  working tree, step 1's fixtures built by the shipped `bin/chirality-bin`
  over that `lib/` each refuse, since the shipped binary carries none of the
  six rows; record the binary's size and the refusal text (it may name a
  different extern, PRB-88).
- **Land checks, same commit:** SEND, CLOSED, RESET, BYTES, EBADF, POLL,
  WORD, the six OOB rows, DUP, FORGED-HI, FORGED-LO and FULL built by `C(n)`
  and run by hand at their expected readings; SB built from the landed `lib/`
  with §4's stage edits and BOUND and POLL-BOUND built by it and run, `ss-err 9` and
  `rs-err 9`. Phase 5 (`syscall-manifest.sh`) and Phase 37
  (`extern-honesty.sh`) green.
- **Size:** M, about 410 lines of `lib/` (§6), 1 of `tools/`, the regenerated doc,
  the fixpoint and two re-pins.

### Step 3: the gate, Phase 160 (a later commit)
- **Target:** `prog/gate-hop-crossings.chiral` (the judge, entry
  `gate-hop-crossings-main`), `tools/test/hop-crossings.sh` (the front end),
  one `run_phase 160 "the hop table's crossings lower and run (E356)"
  hop-crossings.sh` line in `tools/test/run-tests.sh`.
- **The staged compiler SB**, a scratch `lib/` with nine `edit_def` calls (§6 adds three) on
  `lib/lowering/tal/sys.chiral`, each refused unless its needle occurs once in
  the def's span and one line changed (D11 ran them):
  - in `nb-sock-send-some-t`: `(ti-fn "nb-sock-send-some" 2 15` to `(ti-fn
    "nb-sock-send-some" 2 22`; `(t-seq (ti-call 4 "nb-sys-send-some" (cons 0
    (cons 2 (cons 3 nil))))` to `(t-seq (ti-const 20 4294967296) (t-seq
    (ti-prim 21 (op-add) 0 20) (t-seq (ti-call 4 "nb-sys-send-some" (cons 21
    (cons 2 (cons 3 nil))))`; the def's last line `        none))))))))` gains
    `))`.
  - in `nb-sock-recv-some-t`: the frame `2 14` to `2 22`; the call line the
    same with `(op-sub)` and `"nb-sys-recv-some" (cons 21 (cons 3 (cons 1
    nil)))`; the last line gains `))`.
  - The send reaches its helper at `fd + 2^32` and the receive at
    `fd - 2^32`, so BOUND exercises the send's upper bound and the receive's
    lower one; §6's three edits move the poll's word by `+ 2^32` for POLL-BOUND.
- **Change:** the front end copies `open-ro.sh`'s shape
  (`tools/test/open-ro.sh:33-148`) and `E339`'s staged builds: resolve each
  fixture under `lib:prog`; build the runnable fixtures with `$CC`; build SB as
  a compiler from `prog/compiler.prog` over its scratch `lib/`, then BOUND and POLL-BOUND with
  it; for each compiler mutant, apply its `edit_def` calls over a fresh copy of
  `lib/` (or of SB's `lib/` for MB1 and MB2), build the compiler, and rebuild
  the rows §4 names for it; for ML1 and ML2, resolve the type rows over a
  scratch `lib/` with the one `swap_line` and build them with `$CC`. It hands
  the judge, on stdin as lines, each row's ELF or blob, the path of the
  `sys.chiral` each compiler was built from (`$REPO/lib/…` for the base, the
  scratch copy for MC1 and MC2), and one `mut` line per mutant. The judge runs
  each ELF through `gj-run` under its deadline and FULL through `gj-run-argv`
  as `/bin/sh -c 'ulimit -n 16 && exec "$0"' <elf>`, reads `gj-ran (ob-exit
  42)` or `(ob-exit 234)` per row, compiles each type row once to read its
  refusal, and reads CW and CR off the named `sys.chiral` by `gj-read-path`,
  `read-all-str` and a walk of the two defs' forms. FULL's code 7 is a named
  precondition. A `gj-signaled` outcome is red and names its signal; a
  `gj-timed-out` outcome is red and says the call waited. The header lists
  rows, the stage and mutants as `prog/gate-open-ro.chiral:1-41` does. The
  judge declares no `extern` and no `porttype` (`records/author-calls.md:698`).
- `tools/test/run-tests.sh` carries another lane's uncommitted hunks today.
  The `run_phase` line lands on HEAD's copy (a worktree, or `git apply
  --cached` of the one hunk), never by sweeping theirs.
- **Size:** M, about 480 lines of judge (§6), 300 of front end, 1 suite line.

### Step 4: the outside names (its own commit, in either order against `E342`)
- **Target:** `tools/test/census/name-outside.chiral`, `name-outside-entries`
  (`E342` SPEC Step 3, `docs/elements/specs/E342-shrednet-name-check-every-name-SPEC.md:162-166`).
- **Change:** append §5's 41 entries at the end of the list, each
  `(no-name <name> "shrednet/SN7" "")`, so no other row's entry moves. Phase
  139 then reads its live row with these as subjects and no finding.
- **Order** (`E349` SPEC Step 4's form): the step needs step 2's sites at HEAD
  and `E342`'s file tracked at HEAD. `E342` landed first: this step lands
  after step 2, Phase 139 run once. E356 landed first: steps 0 to 3 land and
  this step stays open until `E342` is committed. It never runs while another
  unit's append to the same file is live
  (`docs/decisions/decision-dispatch-cadence.md:51`).
- **Size:** S, 41 lines.

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]]: build-new, test, promote, generations from the same
> blob until two consecutive agree, a non-empty check before every `cmp`, a stop
> at `C4`. A comment-only edit counts. Step 1's fixtures and step 3's judge are
> outside `prog/compiler.prog`'s closure and move no promoted binary.

## 4. Conformance gate

- **Baseline:** no crossing sends or receives without waiting, none keeps the
  `Sock` on a receive error, none polls handles with the cell built at the floor, none stores or
  loads a pool word in one access, and none duplicates an `Fd`. The shipped
  compiler refuses every fixture (step 0 records the text).
- **Expected:** every row holds.

| row | fixture, compiler | observes | expected |
|---|---|---|---|
| SEND | `send-some`, `$CC` | a 1 MiB send to an unread peer, a second send, the peer drained, one more read | `ss-sent k`, `0 < k < 1048576` (219264 here, D1); `ss-again`; the drain sums `k`; `a3`'s one-byte send read at `b` as `"z"` (§6) |
| CLOSED | `send-closed`, `$CC` | the peer closed | `ss-closed`, no signal; `rs-closed` |
| RESET | `recv-reset`, `$CC` | the peer closed with 6 bytes unread | `rs-closed` (`-104`), then `rs-closed` (0) |
| BYTES | `recv-bytes`, `$CC` | 10 bytes, reads of 4 and 100 | `ss-sent 10`; `"0123"`; `"456789"`, length 6 |
| EBADF | `sock-ebadf`, `$CC` | the descriptor closed under the `Sock` | `ss-err 9`, `rs-err 9`, the `Sock` back on both |
| POLL | `sock-poll`, `$CC` | two socketpairs and a listener polled as handles (§6) | each mark as §6's row reads it, every handle back in order |
| BOUND | `sock-bound`, SB | the descriptor handed over at `fd ± 2^32` | `ss-err 9`; `rs-err 9`; POLL-BOUND is §6's |
| WORD | `pool-word`, `$CC` | words stored through the pool, loaded through its view | `7237970108939055973` at 0, its bytes `e356word` from `base + 0`, `-1` at 4088, `0` at 8 |
| W-NEG, W-HIGH, W-ODD | `pool-word-oob-w*`, `$CC` | `pool-write-word` at `-8`, `4096`, `4` | exit 234 each |
| R-NEG, R-HIGH, R-ODD | `pool-word-oob-r*`, `$CC` | `pool-view-read-word` at `-8`, `4096`, `12` | exit 234 each |
| CW | `sys.chiral` under test | `nb-pool-write-word-t`'s form | exactly one `ti-sput`, at `(sw64)`, its pointer register other than 0; every `ti-sget` at `(sw64)` on register 0; no `ti-call` naming `nb-put-u64`, `nb-get-u64`, `nb-copy` or `nb-bover` |
| CR | `sys.chiral` under test | `nb-pool-view-read-word-t`'s form | no `ti-sput`; exactly one `ti-sget` whose pointer register is not 0, at `(sw64)`; the others at `(sw64)` on register 0; no such call |
| DUP | `fd-dup`, `$CC` | a pool's memfd duplicated after probe `q` | `fd-dup-r`; `q` reads `F_GETFD` 1 and the pool's 16 bytes; `-9` after the copy's close |
| FORGED-HI, FORGED-LO | `fd-dup-forged-*`, `$CC` | `fd-dup` of `adopt-fd (p ± 2^32)` | `fd-dup-err 9`; `q` still `-9` |
| FULL | `fd-dup-full`, `$CC`, `ulimit -n 16` | `fd-dup` with the table full | the fill ends at `-24`; `fd-dup-err 24` |
| VIEW-WRITE | `view-write`, `$CC` | a word written through a view | refused, `load: type mismatch` |
| ZERO | `recv-zero`, `$CC` | a receive of 0 bytes | refused, `load: cannot prove refinement` (D13) |
| M0 | | each mutant below handed in once | 35 `mut` lines |

- **Mutants, each run** (`records/author-calls.md:549`). Each names the rows
  it rebuilds; its pinned red set is the rows among those that turn red, and
  every other rebuilt row stays green. MS, MR, MP, MW, MRW, MD and MC are
  compiler builds over `lib/`; MB1, MB2 and MPB are compiler builds over SB's
  `lib/`; ML1 and ML2 are `.port` edits whose type rows `$CC` rebuilds. Every
  edit is an `edit_def` in the named def's span unless it names a `.port`
  line (`swap_line`).

| mutant | edit, in a scratch `lib/` | rebuilds | pinned red set |
|---|---|---|---|
| MS1 | `nb-sys-send-some-t`: `(t-seq (ti-const 5 16448)` → `(t-seq (ti-const 5 64)`, `MSG_NOSIGNAL` dropped | CLOSED | [CLOSED]: `gj-signaled 13` (A: rc 141) |
| MS2 | the same line → `(t-seq (ti-const 5 16384)`, `MSG_DONTWAIT` dropped | SEND | [SEND]: `gj-timed-out`, the 1 MiB send waits for a reader (A: killed at 10 s) |
| MS3 | `nb-sock-send-some-t`: `(t-seq (ti-cona 7 0 (cons 4 (cons 0 nil)))` → `(cons 3 (cons 0 nil)))`, the payload length as the count | SEND | [SEND]: `k` reads 1048576, exit 5 (A) |
| MS4 | `nb-sock-send-some-t`: `(t-seq (ti-const 8 11)` → `(t-seq (ti-const 8 35)` | SEND | [SEND]: the second send reads `ss-err 11`, exit 12 (A) |
| MS5 | `nb-sock-send-some-t`: `(t-seq (ti-const 10 32)` → `(t-seq (ti-const 10 33)` | CLOSED | [CLOSED]: `ss-err 32`, exit 4 (A) |
| MS6 | `nb-sock-send-some-t`: `(t-seq (ti-cona 14 3 (cons 7 (cons 0 nil)))` → `(cons 4 (cons 0 nil)))`, the raw return as the errno | EBADF | [EBADF]: `-9`, exit 5 (A) |
| MS7 | `nb-sock-send-some-t`: `(t-seq (ti-cona 10 1 (cons 0 nil))` → `(cons 7 nil))`, the errno in the `Sock`'s seat | SEND | [SEND]: `a3`'s one-byte send reads `ss-err 9`, exit 13 (derived; A read 13 on the retired number check, §6) |
| MR1 | `nb-sys-recv-some-t`: `(t-seq (ti-const 5 64)` → `(t-seq (ti-const 5 0)` | SEND | [SEND]: `gj-timed-out`, the drain's last read waits (A: killed at 10 s) |
| MR2 | `nb-sock-recv-some-t`: `(t-seq (ti-cona 9 0 (cons 8 (cons 0 nil)))` → `(cons 2 (cons 0 nil)))`, the untruncated cell | BYTES | [BYTES]: the second read is 100 bytes, exit 23 (A) |
| MR3 | `nb-sock-recv-some-t`: `(t-seq (ti-const 9 11)` → `(t-seq (ti-const 9 35)` | SEND | [SEND]: the drain meets `rs-err 11`, exit 16 (A) |
| MR4 | `nb-sock-recv-some-t`: `(t-seq (ti-cona 8 2 (cons 0 nil))` → `(t-seq (ti-cona 8 1 (cons 0 nil))`, end of stream read as again | CLOSED RESET | [CLOSED RESET]: `rs-again`, exits 11 and 21 (A) |
| MR5 | `nb-sock-recv-some-t`: `(t-seq (ti-const 11 104)` → `(t-seq (ti-const 11 105)` | RESET | [RESET]: `rs-err 104`, exit 12 (A) |
| MR6 | `nb-sock-recv-some-t`: `(t-seq (ti-cona 13 3 (cons 8 (cons 0 nil)))` → `(cons 4 (cons 0 nil)))` | EBADF | [EBADF]: `rs-err -9`, exit 13 (A) |
| MB1 | over SB, `nb-sys-send-some-t`: `(t-seq (ti-prim 7 (op-lti) 6 0)` → `(op-lti) 6 6)`, the upper bound dropped | BOUND | [BOUND]: `ss-sent`, exit 2 (A) |
| MB2 | over SB, `nb-sys-recv-some-t`: `(t-seq (ti-prim 4 (op-lti) 0 3)` → `(op-lti) 3 3)`, the lower bound dropped | BOUND | [BOUND]: `rs-again`, exit 11 (A) |
| MN1 | retired with `sock-fd-number` (§6): no def, no row | none | none |
| MW1 | `nb-pool-write-word-t`: `(t-seq (ti-prim 13 (op-eqi) 12 3)` → `(op-eqi) 3 3)`, alignment unchecked | W-ODD WORD | [W-ODD]: exit 42; WORD green (A) |
| MW2 | `nb-pool-write-word-t`: `(t-seq (ti-prim 7 (op-lti) 1 3)` → `(op-lti) 3 3)` and `(t-seq (ti-prim 10 (op-lti) 9 1)` → `(op-lti) 1 1)` | W-NEG W-HIGH WORD | [W-NEG W-HIGH]: any reading other than exit 234; measured `gj-signaled 11` on both, the store at `base - 8` and at `base + 4096` off the mapping; WORD green (A) |
| MW3 | `nb-pool-write-word-t`: `(t-seq (ti-prim 15 (op-div) 1 8)` → `(t-seq (ti-prim 15 (op-add) 1 3)`, the slot taken as the offset | WORD | [WORD]: any reading other than exit 42; measured `gj-signaled 11`, the word at 4088 stored at `base + 32704` (A) |
| MC1 | `nb-pool-write-word-t`: `(t-seq (ti-sput (sw64) 14 15 2)` → `(t-seq (ti-call 16 "nb-put-u64" (cons 14 (cons 1 (cons 2 nil))))`, the byte-wise store | WORD, CW | [CW]: no `ti-sput`, a `nb-put-u64` call; WORD green, so the round trip alone cannot see a torn word (A) |
| MRW1 | `nb-pool-view-read-word-t`: `(t-seq (ti-prim 13 (op-eqi) 12 3)` → `(op-eqi) 3 3)` | R-ODD WORD | [R-ODD]: exit 42; WORD green (A, stand-in) |
| MRW2 | `nb-pool-view-read-word-t`: the two bound lines as MW2 | R-NEG R-HIGH WORD | [R-NEG R-HIGH]: any reading other than exit 234; measured `gj-signaled 11` at `base - 8` and exit 42 at `base + 4096`, where the stand-in's load met a mapped page; WORD green (A, stand-in) |
| MRW3 | `nb-pool-view-read-word-t`: `(t-seq (ti-cona 17 0 (cons 16 (cons 0 nil)))` → `(cons 1 (cons 0 nil)))`, the offset as the word | WORD | [WORD]: the word at 0 reads 0, exit 10 (A, stand-in) |
| MC2 | `nb-pool-view-read-word-t`: `(t-seq (ti-sget 16 (sw64) 14 15)` → `(t-seq (ti-call 16 "nb-get-u64" (cons 14 (cons 1 nil)))`, the byte-wise load | WORD, CR | [CR]: the region read is a `nb-get-u64` call, no region `ti-sget`; WORD green (A, stand-in) |
| MD1 | `nb-fd-dup-t`: `(t-seq (ti-const 5 1030)` → `(t-seq (ti-const 5 0)`, `F_DUPFD` | DUP | [DUP]: `F_GETFD` 0, exit 3 (A) |
| MD2 | `nb-fd-dup-t`: `(t-seq (ti-prim 4 (op-lti) 3 0)` → `(op-lti) 3 3)` | FORGED-HI | [FORGED-HI]: a copy made, exit 2 (A) |
| MD3 | `nb-fd-dup-t`: `(t-seq (ti-prim 2 (op-lti) 0 1)` → `(op-lti) 1 1)` | FORGED-LO | [FORGED-LO]: a copy made, exit 2 (A) |
| MD4 | `nb-fd-dup-t`: `(t-seq (ti-prim 8 (op-sub) 1 6)` → `(op-sub) 6 1)` | FULL | [FULL]: `-24`, exit 3 (A) |
| MD5 | `nb-fd-dup-t`: `(t-seq (ti-cona 8 0 (cons 0 (cons 6 nil)))` → `(cons 0 (cons 0 nil)))`, the original as the copy | DUP | [DUP]: `q` open after the copy's close, exit 5 (A) |
| ML1 | `pool.port`, `swap_line`: `(1 p (Pool n)) I64 I64 (Pool n)` → `(1 p (PoolView n)) I64 I64 (PoolView n)` | VIEW-WRITE | [VIEW-WRITE]: compiles, and the root runs to 0 (A, against E349's `PoolView` line) |
| ML2 | `sock.port`, `swap_line`: `(1 s Sock) (refine I64 (> 0)) RecvSomeR` → `(1 s Sock) I64 RecvSomeR` | ZERO | [ZERO]: compiles, and the root runs to 0 (A) |

- **Measured by the SPEC audit (A)** (measured, unpinned; scratchpad
  `/tmp/claude-0/-workspace-chirality/74287982-7738-46f4-b880-89fe29afb9cc/scratchpad/e356a/`):
  `git archive` of HEAD `f0665dea`'s `lib` and `prog`, step 2's seven blocks
  extracted from this file by script and applied verbatim, at HEAD's list ends
  since the `E339` and `E349` anchors are unlanded; a compiler built from
  `prog/compiler.prog` by the promoted `8f612321` through
  `tools/contain/contain.sh -m 1024` (2,220,415 B, 698 MB peak; the 3072 MB
  default waited unadmitted beside another lane's contained suite, and the
  script's header names 1024 MB as the compile cap beside a suite); the twenty
  roots written to step 1's codes. On that compiler every runnable row read
  exit 42, each OOB row exit 234, CW and CR held over the applied text,
  VIEW-WRITE refused `load: type mismatch` and ZERO `load: cannot prove
  refinement`; SB built and BOUND read 42 on it. Each of the 31 mutants was
  then applied by `edit_def` (MB1 and MB2 over SB's `lib/`) or `swap_line`,
  its compiler built one at a time under the same cap (peak 796 MB), and the
  rows it names rebuilt and run under a 10 s deadline, CW and CR read by a
  script holding the two rules as written above. The pinned column above is
  that run's reading; every rebuilt row outside a red set stayed green.
- **Until `E349` lands** (`PoolView` and `pool-map` are its, unbuilt): A ran
  WORD, R-NEG, R-HIGH, R-ODD, CR and MRW1 to MRW3 and MC2 on a stand-in, and
  ML1 against a scratch copy of `E349`'s `(porttype PoolView (n I64))`
  (`E349` SPEC `:388`). The stand-in changes two lines of step 2: `PoolViewWordR`'s
  field and `pool-view-read-word`'s face take `(Pool n)` for `(PoolView n)`;
  the table row and `nb-pool-view-read-word-t` are step 2's text unchanged,
  and WORD's view reads go through the pool itself, so its codes 2 to 5 (the
  map's arms) do not occur. It is honest for the body: `E349`'s view witness
  is the pool's `[base|size]` cell (`E349` SPEC `:619-620`), so the same body
  reads the same layout and every red set above on the read body is the
  body's. What it cannot show is the load through a second, `PROT_READ`
  mapping of the memfd, and R-HIGH's reading past the end, which depends on
  what lies after that mapping (the stand-in met a mapped page and read 42;
  the row is red on any reading other than 234 either way). The gate never
  lands on the stand-in: step 0 stops until `E349`'s step 2 holds `PoolView`
  and `pool-map`, the fixtures are step 1's, and the land checks and Phase
  160's first run re-read WORD, the R rows, MRW1 to MRW3, MC2 and ML1 on the
  real view.
- **No row, by impossibility on this gate's floor:** the send's `-104` branch
  into `ss-closed` (`(t-seq (ti-const 12 104)` in `nb-sock-send-some-t`). On
  a unix stream a send after a reset answers `-32` (measured), so only an
  AF_INET `Sock` reaches it, and no crossing in the tree accepts an AF_INET
  connection (`native-protocol/N3`, unstarted). The send's lower bound and the
  receive's upper bound are each the mirrored half of a bound BOUND gates, and
  stage SB moves a descriptor one way per crossing; a second stage would add a
  build to reach the same text.
- **Every arm is reached:** `ss-sent` (SEND, BYTES, RESET), `ss-again`
  (SEND), `ss-closed` (CLOSED), `ss-err` (EBADF, BOUND); `rs-bytes` (SEND,
  BYTES), `rs-again` (SEND), `rs-closed` (CLOSED, RESET), `rs-err` (EBADF,
  BOUND); `sock-poll-r` (POLL, POLL-BOUND), `sock-poll-err` no row (§6); `pvw-r`
  (WORD); `fd-dup-r` (DUP); `fd-dup-err` (FORGED-HI, FORGED-LO, FULL), each
  with a mutant above. A tag written wrong in a `ti-cona` reads as another arm
  in the row that reaches it (`E300`, `lowering-and-emit/LE41`).
- **Census rule:** CW and CR read two named defs and count accesses within
  each; they hold no tree-wide count, so
  `docs/decisions/decision-census-gates.md` does not reach them.
- **Named phase:** Phase 160, `hop-crossings.sh`. 34 compiler builds (SB and
  33 mutants) at about 10 s and 700 MB each, one at a time; run standalone
  through `tools/contain/contain.sh -- bash tools/test/hop-crossings.sh`.
- **Stated bound:** the gate shows the six crossings lower and run; a send
  queues what the kernel takes and never waits, never raises `SIGPIPE`, and
  each errno class lands on its arm; a receive never waits, truncates to what
  arrived and reads end of stream and reset as closed; every arm hands back
  its handle; a poll over handles marks each entry ready in order, a descriptor outside 32 bits read ready, and hands every handle back (§6); a word stored through a
  pool is the word loaded through its view at the same offset, and every
  out-of-range offset ends the run; each word body is one access by the body
  check; `fd-dup` answers a close-on-exec copy at the lowest slot, refuses a
  descriptor outside 32 bits and reports the table full. One process holds
  both ends; a concurrent writer is `E357`'s gate (its bus rows), and the
  atomicity of one aligned `mov` rests on the SDM (FD-219), observed by the
  design's P8 in C and read here off the body. The slot checks assume nothing
  opens a descriptor between a probe and the call checked, which holds for a
  single-threaded root.
- **Done when:** this SPEC passes SPEC audit, step 2 lands at a named fixpoint
  with its land checks green, the Phase 25 pin follows, step 3 lands Phase 160
  with every row green and each of the 35 mutants run on its pinned red set,
  and step 4 lands once `E342` is committed.

## 5. Residue and links

- **Design residue** (owed to the design's next revisit; neither changes the
  shape): the design costed six TAL bodies (`:512-513`); this SPEC writes eight
  defs, two floor helpers on `E339`'s and `E349`'s split (§2). Decision 7 names
  no errno for `rs-closed`; this SPEC reads the position table's errno row for
  the receive, so `ECONNRESET` is closed on both crossings (§2).
- **Deliberately unbuilt:**
  - the send's `ECONNRESET` branch has no row until an AF_INET pair can be
    made in a fixture: `native-protocol/N3` (listen-side AF_INET) and
    `shrednet/SN29` (the tether's establishment).
  - a fence in each word body for a target whose loads may pass loads: the
    tree has only the x86-64 floor (`lib/lowering/x64/mach.chiral`) and no
    roster row opens another; decision 13 names it the target floor's.
  - the read count's upper bound, `budget × L`: `E357`'s argument.
  - `sock-send` and `sock-recv` re-pointed onto these bodies for PRB-228 and
    PRB-229: `sys-face/SF15` (design constraint 8).
  - tags written as literals in the new `ti-cona` bodies: `E300`
    (`lowering-and-emit/LE41`).
- **Rule 6's text, owed by whichever lands second:** to `E298`, `recvfrom` 45
  in the position table (pointer arguments 1, 4, 5), the key `pool-write-word`
  admitted for the `Pool`'s own mapping, the key `sock-send-some` at `sendto`
  44 argument 1, row R's count up six; to `E262`, six `kx-typed` rows and seven
  pins (`SendSomeR`, `RecvSomeR`, `SockPollR`, `PollSocks`, `PollLSocks`, `PoolViewWordR`, `FdDupR`; §6),
  B0 up six and seven; to `E267`, none.
- **The outside entries** (`SN41` question 5; design decision 27, `:396`),
  each `(no-name <name> "shrednet/SN7" "")`, step 4's 41: `sock-send-some`,
  `sock-recv-some`, `sock-poll`, `pool-write-word`,
  `pool-view-read-word`, `fd-dup`; `SendSomeR`, `ss-sent`, `ss-again`,
  `ss-closed`, `ss-err`; `RecvSomeR`, `rs-bytes`, `rs-again`, `rs-closed`,
  `rs-err`; `PollSocks`, `ps-nil`, `ps-cons`; `PollLSocks`, `pl-nil`, `pl-cons`; `SockPollR`, `sock-poll-r`, `sock-poll-err`; `PoolViewWordR`, `pvw-r`;
  `FdDupR`, `fd-dup-r`, `fd-dup-err`; `nb-sys-send-some-t`,
  `nb-sock-send-some-t`, `nb-sys-recv-some-t`, `nb-sock-recv-some-t`,
  `nb-sock-poll-n-t`, `nb-sock-poll-put-t`, `nb-sock-poll-back-t`, `nb-sock-poll-t`, `nb-pool-write-word-t`, `nb-pool-view-read-word-t`,
  `nb-fd-dup-t` (§6).
- **Owed, the orchestrator's:** an `FD` row quoting the `fcntl` and flag lines
  §2's prior art reads from the pins (clerical); the design's residues 1 and 2
  (the AMD manual, x86-TSO and Aeron unread; three classes for
  `docs/definitions/bug-classes.md`); Shard 7's rows for the six crossings
  (`docs/banks/attack-position.md:224-258`) gaining their gate rows.
- **Records the land moves:** E356 to `built` in `docs/elements/catalog.md`
  and `docs/elements/ledger.md`; `docs/definitions/syscall-map.md` regenerated.
- **Follow-on:** the build, from step 0, once `E349`'s step 2 has landed;
  then `E357`, the hop table, which consumes every arm here.
- **Related:** [[arcs/shrednet-arc]] requirement 1,
  [[arcs/parts/shrednet-SN7]], `records/shrednet.md` SN-04 and SN-05,
  `docs/elements/specs/E199-sock-send-fd-lowers-tal-SPEC.md` (the `sendto`
  worker and the gate form),
  `docs/elements/specs/E339-sock-recv-fd-lowers-one-SPEC.md` (the anchors and
  the staged builds), `docs/elements/specs/E349-pool-map-one-writer-per-SPEC.md`
  (the view, the bound helpers, the image pins),
  `docs/elements/specs/E338-socket-server-half-lowers-SPEC.md` (the build-order
  rules), [[banks/port]], [[banks/attack-position]] Shards 6 and 7.

## 6. ⚑ Revisit SN-43, 2026-11-22: the poll built from handles at the floor (`records/author-calls.md:755`)

⚑ The SPEC built `sock-fd-number`, `(=> (1 s Sock) SockNumberR)`, an identity
body handing a `Sock`'s descriptor number beside the handle (`:695`, the body
at `:509-515`, row NUMBER, mutant MN1), for `E357`'s wake to pack into
`nb-poll`'s cell (design decision 9). `records/author-calls.md:755`, ruled (b)
on 2026-11-22: *"the table holds the handles and no descriptor integer leaves
the TAL floor"*. The integer `sock-fd-number` answers is that projection, so
it leaves. In its place the poll takes the handles, builds its cell at the
floor where each handle's word is its descriptor, and hands every handle back
with a ready mark, the form of `poll2` (`lib/ports/sock.port:80`) and its
fill, `nb-pollfd-fill-t` (`lib/lowering/tal/sys.chiral:313-317`), widened
from two `Sock`s to two linear vectors. `poll2`'s own routine is unbuilt
(`lowering-and-emit/LE84`'s `nb-poll2`, `E392`; LE84 `:360` reads its
`revents`), so the precedent is its shape and the fill's layout, not a landed
body. The send, the receive, the two word crossings and `fd-dup` stand
unchanged with every row and mutant on them.

**What moved, in place with line counts held:** the frontmatter title, status
(`draft`) and date; the heading `:10`; §1 `:26`, `:33`, `:42-43`; §2's entry
stub row `:116`; the constraints `:126`; the build-order table `:162`, `:165`;
rule 2 `:179`; rule 5 `:190-196`; rule 6 `:203-207`; Step 0's names
`:225-228`; Step 1 `:240`, SEND `:255-266`, CLOSED `:267-272`, EBADF
`:283-288`, NUMBER's place `:289-291`, BOUND `:292-296`, the size `:335`; the
TAL comment `:356` and the removed body `:509-515`; `sys-lib` `:636-641`; the
table row `:656`; `sock.port`'s comment `:673-676`, its data line `:687` and
extern `:695`; the hand map `:726`; the land checks `:743`, `:746`, `:749`;
SB `:757`, `:769-771`, `:775`; the judge's size `:795`; Step 4 `:800`,
`:809`; §4's baseline `:820`, rows `:827`, `:828`, `:832`, `:833`, M0 `:844`,
the mutant intro `:848-849`, MS7 `:862`, MN1 `:871`, the arms `:935`, the
phase `:942-943`, the stated bound `:945-953`, done `:961`; §5's rule 6 text
`:986-988` and the outside entries `:990-998`. §2's measured rows D5 and
`:121` and A's paragraph (`:888-905`) are readings of their date and stand.

**The face, `sock.port`**, after `RecvSomeR`'s last constructor (the line at
`:687`), with `:695`'s extern after `sock-recv-some`'s:

```
; the poll over handles (E356): a linear vector of Socks and one of LSocks,
; each entry with its ready mark. sock-poll builds the pollfd cell at the
; floor from each handle's word, POLLIN on every entry, Socks first then
; LSocks, calls poll(2) once, and hands both vectors back in order, each mark
; true when the entry's revents is nonzero (POLLHUP and POLLERR count as
; ready) or its descriptor lies outside [0, 2^31 - 1], which the cell holds
; as -1. The marks handed in are not read. sock-poll-err is poll's errno,
; positive, both vectors back as handed in. No descriptor number leaves the
; floor (records/author-calls.md:755). Tags in declaration order.
(data PollSocks ()
  (ps-nil)
  (ps-cons  (1 s Sock) (ready Bool) (1 tl PollSocks)))
(data PollLSocks ()
  (pl-nil)
  (pl-cons  (1 l LSock) (ready Bool) (1 tl PollLSocks)))
(data SockPollR ()
  (sock-poll-r   (1 v PollSocks) (1 w PollLSocks))
  (sock-poll-err (errno I64) (1 v PollSocks) (1 w PollLSocks)))
(extern sock-poll (=> (1 v PollSocks) (1 w PollLSocks) I64 SockPollR))
```

Both vectors are linear by their `1` fields, as `lib/capability/lincoll.chiral:25-27`'s
`SockVec` is; they are declared here because `lincoll`'s module names
`sock-recv`, `sock-send` and `sock-close` in its defs, which `E261` would
charge to every shrednet protocol importing it (design decision 10's reason
for not importing the supervisor). `SockVec`'s name is `lincoll`'s, so these
take their own. Every name above was free by `git grep -w` over `.chiral`,
`.prog`, `.port`, `.sh` and `.md` at this revisit.

**The contract, `sys.chiral`**, four defs where `:509-515` stood. None issues
a `ti-sys`: `nb-sys-poll` (`sys.chiral:305-311`) owns nr 7 and its manifest
row, so the manifest gains nothing here (the one-syscall rule's wrapper case,
`:975-977`). The TAL text is written at implement time against this contract
and the reader, and run in the land checks; no build ran it at this revisit.

- `nb-sock-poll-n(vec, k)`: `k` plus the entries of a vector, by
  `ti-tcase` with fields (`true`, `nb-run-cmd-t`'s form) on tag 0 `nil` and
  tag 1 `cons`, calling itself on the tail (`nb-argv-fill-t`'s form). Both
  vectors share the layout: tag, handle, mark, tail.
- `nb-sock-poll-put(cell, vec, i)`: for each entry from index `i`, the
  handle's word `h`; `0 <= h <= 2147483647` writes `h`, otherwise `-1`, as
  `nb-pollfd3-fill-t` writes an fd (`sys.chiral:364-373`): biased by `2^32`
  and stored by `nb-put-u32` at `8i`, then `POLLIN` 1 by `ti-bput` at
  `8i + 4`; bytes `8i + 5` to `8i + 7` stay the fresh cell's zeroes. Answers
  the cell.
- `nb-sock-poll-back(cell, vec, i)`: rebuilds the vector from index `i` by
  `ti-cona` at the entry's tag with the same handle, its mark and the rebuilt
  tail: the mark is true where `put` wrote `-1` (byte `8i + 3` past `127`, no
  word in range has its top bit set), else the Bool `op-lti` answers for
  `0 < b6 + b7`, `b6` and `b7` the `revents` bytes at `8i + 6` and `8i + 7`,
  each by `ti-bget`; the word is bounded once, in `put`; `nil` answers itself.
- `nb-sock-poll(v, w, t)`: `nv` the Sock count, `n` the total; a fresh
  `8n`-byte cell; the Socks put from index 0, the LSocks from `nv`; the
  timeout clamped, below 0 to `-1` and above `2147483647` to `2147483647`,
  since the kernel takes it as `int` (LXSELECT:1069) and a negative waits
  without bound (`:1074`); `r = nb-sys-poll(cell, n, t')`; `r < 0` answers
  `(sock-poll-err (0 - r) v w)`, tag 1, the vectors as handed in; otherwise
  `(sock-poll-r (back cell v 0) (back cell w nv))`, tag 0. The cell never
  leaves the body.

`poll`'s `int fd` (LXPOLL:97) is why the word is bounded: `fd + 2^32` stored
as 32 bits reaches `fd`, the class the send and receive helpers bound. A
negative `fd` is skipped by the kernel with `revents` 0 (LXSELECT:862-863),
so the out-of-range entry's mark is the body's, read true so the caller's
next call on that handle meets its own bound (`rs-err 9`, BOUND's path) and
the wake closes the link. A closed descriptor reads `POLLNVAL` (`:864`),
nonzero, so ready.

**The rest of step 2:** the table row at `:656`; `sys-lib`'s eleven entries
at `:636-641`; the hand map's `"sock-poll": ["poll"]` at `:726`; the entry
stub forwards three arguments (`:116`); the face's arrow is `=>` (extern
honesty, `:117`) and holds no `(w …)` seat (`:118`).

**Step 1's fixtures**, two added, twenty-one roots:

- `sock-poll.prog`, row POLL: `socketpair` → `a b`; `socketpair` → `c d`;
  `sock-listen` of a pathname under the run's scratch directory → `l`
  (`E338`); `sock-send-some b (str->bytes "p")` → `ss-sent 1`; `sock-poll
  (ps-cons a false (ps-cons c false ps-nil)) (pl-cons l false pl-nil) 0` →
  marks `true false` and `false`; `sock-connect` to the path → `e`;
  `sock-poll … -1` over the handed-back vectors → the listener's mark `true`,
  `a` still `true`; `sock-close d`; `sock-poll … 0` → `c` `true`; then the
  handles read back in order: `sock-recv-some a 16` → `rs-bytes "p"`,
  `sock-recv-some c 16` → `rs-closed`, `sock-accept l` → `acc-r`; finally
  `sock-poll ps-nil pl-nil 0` → `sock-poll-r` with both empty; every handle
  closed. Codes: 1, 2 the pairs; 3 the listen; 4 the send; 10 to 13 the first
  poll's arm and three marks; 20 to 22 the second's arm, `a`'s and `l`'s
  marks; 30, 31 the third's arm and `c`'s mark; 40 to 42 the three reads;
  50 the empty poll.
- `poll-bound.prog`, row POLL-BOUND, built by SB alone: `socketpair` → `a b`,
  nothing written; `sock-poll (ps-cons b false ps-nil) pl-nil 0` → `b`'s mark
  `true` (the word moved past 32 bits, written `-1`, read ready);
  `sock-recv-some b 4` → `rs-err 9` (the receive's own bound under SB). Codes:
  2 the arm, 3 the mark, 10 to 12 the read's other arms.

**SB**, three more `edit_def` calls, in `nb-sock-poll-put-t`: the frame widened,
the handle's word moved by `+ 2^32` (an `op-add` of a `ti-const 4294967296`)
before the bound test, the last line gaining `))`; needles fixed with the TAL
text and each checked once in its span.

**§4's rows**, POLL at `:832`, and:

| row | fixture, compiler | observes | expected |
|---|---|---|---|
| POLL-BOUND | `poll-bound`, SB | a handle whose word lies past 32 bits | its mark `true`; `rs-err 9` |

**Mutants, each run**, needles fixed with the TAL text; pinned red sets
derived here, unmeasured, and read at the land:

| mutant | edit, in a scratch `lib/` | rebuilds | pinned red set |
|---|---|---|---|
| MP1 | `nb-sock-poll-put-t`: `POLLIN` written 0 | POLL | [POLL]: the first poll's `a` mark `false`, exit 11 |
| MP2 | `nb-sock-poll-back-t`: the mark read from byte `8i + 7` alone | POLL | [POLL]: `a` `false` (`POLLIN` sits in byte 6), exit 11 |
| MP3 | `nb-sock-poll-back-t`: every entry marked from entry 0's bytes | POLL | [POLL]: `c` read off `a`'s entry, `true`, exit 12 |
| MP4 | `nb-sock-poll-t`: the LSocks put and read back from index 0 | POLL | [POLL]: `l` written over `a`'s entry, so `a` reads `false`, exit 11 |
| MPB | over SB, `nb-sock-poll-put-t`: the upper bound dropped | POLL-BOUND | [POLL-BOUND]: the word stored as 32 bits reaches `b`, mark `false`, exit 3 |

MN1 retires with its def, so 31 less one plus five: 35 `mut` lines, 33
compiler builds over `lib/` and SB's.

**No row, by impossibility on this gate's floor:** `sock-poll-err`. `poll`
fails with `EINVAL` past `RLIMIT_NOFILE` entries (LXSELECT:987-988), which a
linear vector of distinct open handles cannot pass; `EFAULT` needs a bad cell,
which the body allocates; `EINTR` needs a caught signal, and no crossing
installs a handler; `ENOMEM` is not provoked by a fixture. The arm is the
`SendFdR` and `AccR` precedent, the handles back with the errno (LE84 decision
4's P1 for `poll2`). The timeout clamp has none either: below `-1` and at
`-1` the kernel waits without bound alike, and a timeout past `2^31 - 1`
differs from the clamp only after 24 days.

**Prior art.** nix builds each `PollFd` from a `BorrowedFd`, never from an
integer the caller holds, and its comment names the class `:755`'s option (a)
carries, a structure "referencing a closed file descriptor"
(NIXPOLL:18-21, :38-48), FD-192 (`records/findings.md:5829`); the kernel's
`int fd`, the skip of a negative one and the `int` timeout (LXPOLL:97,
LXSELECT:862-863, :1069, :1074) are pinned. Go's netpoller and tokio's
registration, which keep a descriptor inside a runtime object, are unpinned; a
grep of `records/findings.md` for `netpoll`, `pollDesc`, `mio` and `Registry`
found none, owed `research`. No decision leans on them.

**Probes owed**, none run (builds and probes are on hold on this VM): the four
defs' TAL text compiled with step 2 in a scratch build and POLL and
POLL-BOUND run at their codes; a fresh `0`-byte cell handed to `nb-sys-poll`
with `n` 0 (the empty poll); the Bool the prims answer stored as a `ti-cona`
field and read by a `case` in the fixture. Any other reading stops the run.

**Residue.**

1. `E357` calls `sock-poll` in its wake and lends the join `Sock`s and its
   caller's `LSock`s; its revisit is SN-44.
2. `E379`'s row J and `:573` name `sock-fd-number` in the column's crossings
   (`docs/elements/specs/E379-shrednet-protocols-four-profile-forms-SPEC.md:95`,
   `:573`); `SN13`'s sets table and its rows (`docs/arcs/parts/shrednet-SN13.md:135`,
   `:331`, `:352`) and `SN14` (`docs/arcs/parts/shrednet-SN14.md:140`) list
   it; `SN29` (`:71`) and `E403` (`:141`, `:722`, `:741-745`) cite it. Each
   reads `sock-poll` at its own revisit; outside this run's write set.
3. `E392`'s `nb-poll2` and this element's `nb-sock-poll` fill the same entry
   layout; whichever lands second may share the put helper, a refactor no row
   needs.
4. A `pipeline-audit` SPEC re-audit of this section and the lines it lists,
   and a DESIGN re-audit of `SN7` decision 9 (status `draft`).
