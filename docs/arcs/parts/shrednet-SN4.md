---
row: shrednet/SN4
arc: shrednet
title: "`pool-map`, one writer per pool: a received descriptor mapped `PROT_READ` `MAP_SHARED` as a read-only `(PoolView n)` only when it names a tmpfs memfd sealed against shrinking and against writes, whose size is `n`, and whose `[0, n)` the receiver's own `fallocate` has allocated; the pool's kind carried in `(Pool n k)`: `pool-create` makes the kind a receiver maps, allocated, mapped and sealed against writes, and `pool-create-rw` the kind a compositor maps read-write"
kind: port
origin: new
req: 1
status: blocked
updated: 2026-11-19
---

# shrednet/SN4: `pool-map`

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

This file was rewritten in place by hand from record SN-02 (`records/shrednet.md:26-33`) and FD-209
(`records/findings.md:6132`); Shape A of `f9d03cf0`, a writable `(Pool n)`, fell by SN-02. §4 to §6 were
re-run 2026-11-18 from `docs/decisions/decision-pool-seal-kind.md`. `pack.py --start` was not run; the
orchestrator moved the row to `designed` (`docs/arcs/shrednet-arc.md:172`).

## 1. The obligation

- **The row** (`docs/arcs/shrednet-arc.md:172`): a program holding a received
  `Fd` maps it as a region it can read, shared with the one process that writes
  it, and the map is made only when no act of any peer can make a touch of
  `[0, n)` raise a signal in the receiver. Any other descriptor comes back to the
  caller unharmed. The creator writes, every receiver reads: one writer per pool.
- **Serves:** requirement 1, *"One connection. Two independently started
  programs exchange a typed value through a connection on one machine"*
  (`docs/arcs/shrednet-arc.md:138-141`). `SN5`'s gate passes a pool by fd and
  names this row (`:173`); `SN7`'s local bus is pools both ends hold (`:175`),
  one lane per writer after SN-02.
- **Closes** `SN3`'s deferred question 11, the kind of a received descriptor
  (`docs/arcs/parts/shrednet-SN3.md:325`, `:364`), and the Shard 7 row that
  names this row as its holder (`docs/banks/attack-position.md:250`).
- **Goal:** [[goals/own-web]] condition 3, Shrednet, the reach.

## 2. What the tree holds

Measured in the working tree 2026-11-18 at `956f018a`, the pool's kind at HEAD
`8e06ce12`, unless a line dates itself otherwise.

**Banks.** [[banks/memory]] carries `(Pool n)` as space with its capacity in the
type (`docs/banks/memory.md:45`). [[banks/port]] Shard 8 holds the socket
registry the descriptor arrives through. [[banks/capability]] carries the
fd-passing crossing as the cross-node half of moving authority
(`docs/banks/capability.md:216`). [[banks/attack-position]] Shard 7
(`docs/banks/attack-position.md:224-251`) is the position this primitive
occupies; its double-fetch row names `pool-create`'s `MAP_SHARED` mapping as an
open shared-memory crossing (`:237`), its kind row names this row (`:250`), and
seven rows the previous design found sit at `:313-319`, written against the
fallen shape. No bank names memfd sealing; the concept is one crossing's check
and the region bank holds the region, so no new bank is owed.

| what exists | where | rung |
|---|---|---|
| the region: `(porttype Pool (n I64))`, `PoolR` carrying the pool and its memfd as two linear fields, `PoolReadR` the read's pair | `lib/ports/pool.port:13`, `:15`, `:19` | IMPLEMENTED (`substrate-floor/SU10`, `E122`) |
| the four crossings, the bound erased on three | `lib/ports/pool.port:26-31`; rows `lib/lowering/tal/crossing-wraps.chiral:59-62` | IMPLEMENTED (`SU10`, `SU11`, `E122`, `E120`; `docs/arcs/substrate-floor-arc.md:194-195`) |
| several crossings sharing one wrapper: `sock-close`, `lsock-close`, `fd-close` all route to `nb-sys-close` | `lib/lowering/tal/crossing-wraps.chiral:15-16`, `:51-53` | BUILT (`E107`, `E261`) |
| `nb-pool-create`: `memfd_create` with **flags 0**, `ftruncate(n)`, `mmap(0, n, PROT_READ\|PROT_WRITE, MAP_SHARED, fd, 0)`, a 16-byte `[base\|size]` witness cell, `size <= 0` and every syscall failure to `nb-arena-fail` | `lib/lowering/tal/sys.chiral:1173-1224`, the flags at `:1183` | BUILT |
| the bounded copies: `nb-pool-write` and `nb-pool-read`, each one `nb-copy` between the mapping and a fresh or caller cell, reading base and size out of the witness | `lib/lowering/tal/sys.chiral:1229-1258`, `:1263` | BUILT; the length and wrap checks are PRB-180 and PRB-181 (`records/lenses/problems.md:2495`, `:2509`), owned by `E267` (`docs/elements/ledger.md:520`, `design`) |
| `nb-pool-close`: zeroes `[base, base+n)` byte by byte through `nb-pool-zero`, then `munmap` | `lib/lowering/tal/sys.chiral:1268-1282`, `:1288-1300` | BUILT |
| the floor helpers this body composes: `nb-sys-memfd` (319), `nb-sys-ftruncate` (77), `nb-sys-mmap` (9), `nb-sys-munmap` (11), `nb-sys-fstat-ino` (5, `st_ino` at byte 8 of a fresh 144-byte cell), `nb-sys-fstatfs-type` (138, `f_type` at byte 0 of a fresh 120-byte cell) | `lib/lowering/tal/sys.chiral:75-83`, `:88-91`, `:99-102`, `:106-109`, `:697-707`, `:711-721`; manifest `lib/lowering/tal/target-linux.manifest:27`, `:29`, `:41`, `:44`, `:70`, `:71` | BUILT (`E28`, `E257`) |
| the program-level `fcntl`, raw integers in and out | `lib/ports/fd.port:36`; row `crossing-wraps.chiral:54`; body `sys.chiral:214-217` | BUILT (`E121`) |
| `E298`'s closed command table at `nb-sys-fcntl`: `F_GETFD` and `F_SETFD` alone, every other command `-22` with no syscall, the fd bounded to `[0, 2147483647]` | `docs/elements/specs/E298-cell-kernel-writes-region-buffer-SPEC.md:46-48`, `:112` | SPEC audited (`:6`), unbuilt |
| `E298`'s reach rule: a key passes when every parameter it hands to a kernel pointer seat is in a closed table; `pool-write` and `pool-close` alone admitted for the `Pool`'s own mapping (`ti-bput`, `munmap` argument 0), by key, so a second key routed to an admitted routine is refused | the same SPEC `:393-402` | SPEC audited, unbuilt |
| the descriptor's arrival: `sock-recv-fd`, `MSG_CMSG_CLOEXEC` on every receive, one `Fd` per message, its kind unchecked | `docs/arcs/parts/shrednet-SN3.md:184-226`, question 11 at `:325`; `E339`, `docs/elements/catalog.md:770` | SPEC |
| the descriptor's departure: `sock-send-fd` | `lib/ports/sock.port:68`; `E199` | SEEDED |
| a handle from an integer: `adopt-fd` | `lib/ports/fd.port:32` | BUILT |
| close-on-exec at memfd: `sys-face/SF5`'s §2 records both memfd callers passing flags 0, PRB-230 | `docs/arcs/parts/sys-face-SF5.md:67`; `sys.chiral:279`, `:1183`; `records/lenses/problems.md:3011-3023` | open, `pool-create`'s half owned here |
| a map of a received descriptor, a seal read or add, an `fallocate` | `grep -rn 'pool-map\|F_GET_SEALS\|F_SEAL\|MFD_ALLOW_SEALING\|fallocate\|PoolView\|pool-view' lib/ prog/ tools/` returns nothing | none |
| the pool's kind, settled: each pool's seal set chosen at creation and carried in its type; the kind a shrednet receiver maps sealed 23 after the creator's map, SN-02's order; the kind a compositor maps neither write bit nor `GROW`. Probes Q1 to Q4, C1, C2: a writable map made before a later seal keeps writing; `SHRINK\|SEAL` reads 35, takes a read-write shared map and a grow, and refuses a later `FUTURE_WRITE` | `docs/decisions/decision-pool-seal-kind.md` §1, §5, §7; `records/author-calls.md:794` | settled 2026-11-18, adversarial check holds; the form, the window kind's word, the `Fd` and the callers left here (its §6) |
| an indexed porttype: an empty `data` of its parameters, marked linear (`lib/surface/parse.chiral:801-810`), installed in phase 1 before the data group (`:1496`, `:1551-1555`; `lib/module/load-batch.chiral:103`), so a parameter's kind can name no `data`; a constructor of a kind at a `data` index lowering and running in a signature and as an erased argument (`docs/arcs/parts/shrednet-SN1.md` §2 V1, V4) | as cited; the audit's probes A1 to A6 (end of file) | BUILT for `data`; at a porttype a data kind is refused, `load: unknown name PoolShare` (A1) |
| a typestate on `Pool` rostered: lent at commit, writable after release; its design question "a typestate index on `Pool` or a separate lent porttype" | `docs/arcs/concurrency-arc.md:151` (`concurrency/CC4`) | open |
| the pool's callers, at HEAD `8e06ce12`: `pool-create` at `prog/demo/wl-client.chiral:200`, its `Fd` sent to a compositor (`:201-202`) and its pool held by `tomodachi.chiral:19`, `node-render.chiral:13`, `sprites.chiral:66`; at `grid-new` (`lib/protocol/grid.chiral:157`), the `Fd` closed at once (`:159`), so its pool reaches no peer; at `tools/bench/neuron-loop.sh:43`, `tools/test/samples/e120_pool_roundtrip.prog:23`, `prog/gate-default-arm.chiral:143`; unbuilt, `E199`'s fixtures (SPEC `:227`, `:247`, `:260`) and `E339`'s (SPEC `:194`, `:227`, `:238`). 38 sites name `(Pool`, `(PoolR` or `(PoolReadR` and 45 calls pass the bound to `pool-write`, `pool-read`, `pool-close`, `mem-put`, `mem-put-checked`, `mem-drop` or `region-open`, over 18 files: `pool.port`, `lib/memory/mem-linear.chiral`, `mem-region.chiral`, `lib/protocol/grid.chiral`, six under `prog/demo/`, two under `prog/scriba/samples/`, `tools/bench/neuron-loop.sh`, three `e170_` samples, `e120_pool_roundtrip.prog`, `e277/r06_c4.chiral`. `E277`'s census counts twelve dependent `w` seats, `pool-create`'s `n` its C11 | `git grep` at `8e06ce12`, comments and `_wip/` excluded; `prog/gate-dep-seat.chiral:41-43`, `:452`, `:471`; `tools/test/dep-seat.sh:62` | BUILT callers; the SPEC fixtures unbuilt |

### What the kernel guarantees, pinned

FD-209 (`records/findings.md:6132-6164`) pins the previous design's readings
S1 to S18 and holds sixteen of them; SN-02 (`records/shrednet.md:26-33`) adds
probes P1 to P12 and the source reading this shape rests on. The facts the shape
uses, each at its pin:

- **Kind.** The seal word exists only on shmem and hugetlbfs files
  (`LXMEMFDC:202`, `:206`, `:210`); a read on any other file is `-EINVAL`
  (`LXMEMFDC:306`). Every shmem inode is born `F_SEAL_SEAL` (`LXSHMEMC:2903`) and
  only `memfd_create` clears it (`LXMEMFDC:470-484`). A device node on a
  shmem-backed `/dev` reads `TMPFS_MAGIC` from `statfs` (`LXSHMEMC:3624`) and
  `-EINVAL` from the seal read. So `f_type = TMPFS_MAGIC` with a seal read that
  succeeds and holds `F_SEAL_SHRINK` admits a shmem memfd alone.
- **Seals only add**, per inode (`LXFGETSEALS:45`, `:48`; `LXMEMFDC:294`), so a
  bit read at one time holds at every later time, and a descriptor received over
  `SCM_RIGHTS` reads the sender's seals and size (S17).
- **Size.** `SHRINK` and `GROW` refuse a size change (`LXSHMEMC:1263-1264`).
- **Punch.** Only a write seal refuses a hole punch (`LXSHMEMC:3485`).
- **Write seals and maps.** `F_SEAL_WRITE` and `F_SEAL_FUTURE_WRITE` refuse a new
  writable shared map (`LXMEMFDC:375-376`) and strip `VM_MAYWRITE` from a
  read-only shared one (`LXMEMFDC:382`); `FUTURE_WRITE` spares writable maps made
  before it (`LXFGETSEALS:166`); `F_SEAL_WRITE` fails `EBUSY` while one exists
  (`LXFGETSEALS:155`).
- **Holes.** A memfd is accounted page by page at first touch to the toucher
  (`LXMEMFDC:462`, `LXSHMEMC:196`); a strict-overcommit refusal is `-ENOSPC`, so
  that the fault gives `SIGBUS` (`LXSHMEMC:198-199`). A memory-cgroup limit
  reclaims, OOM-kills or retries, never `SIGBUS` (`LXMEMCGC:2271`,
  `LXX86FAULTC:1436`).
- **Allocation.** `fallocate` mode 0 inside the size finds or allocates every
  page and undoes what it added on failure (`LXSHMEMC:3561-3573`); a write seal
  does not refuse it (`LXSHMEMC:3512-3518` test only the size limit and `GROW`);
  a later fault finds the folio (`LXSHMEMC:2379-2383`) or swaps it in with no new
  accounting (`LXSHMEMC:2358`, `:2290`), and allocation is reached only past both
  lookups (`LXSHMEMC:2399`). Reclaim moves a page to swap and keeps it counted
  (`LXSHMEMC:438`).
- **`vm.memfd_noexec`.** With neither exec flag the kernel adds
  `MFD_NOEXEC_SEAL` at level 1 and refuses at level 2 (`LXMEMFDC:338-351`);
  `MFD_NOEXEC_SEAL` clears `SEAL` and sets `EXEC` (`LXMEMFDC:476-477`). systemd's
  word carries it (`SDMEMFDUTIL:68`).
- **`st_size` at byte 48** of the 144-byte x86-64 `struct stat`, signed 64 bits
  (`LXSTATH:92-93`, `:103`).

**`fs/open.c`'s `vfs_fallocate`, pinned as `LXFSOPENC`** (`v6.12.109`, 1661
lines, sha256 `1a0806dbd9e83abe4a4e0e2b222af1c081d37a92b829cf8b0cd7109a1470cd5f`,
pinned by the audit 2026-11-18, the hash this design's reading recorded).
The function is `LXFSOPENC:246-347`: `offset < 0 || len <= 0` returns `-EINVAL`
(`:252-253`); mode 0 is `FALLOC_FL_ALLOCATE_RANGE` (`:265-266`); a file not open
for writing returns `-EBADF` (`:283-284`); an immutable inode `-EPERM`
(`:292-293`); a non-regular, non-block file `-ENODEV` (`:319-320`);
`offset + len` overflowing or past `s_maxbytes` `-EFBIG` (`:322-327`); then the
file system's own `fallocate` (`:333`). No seal test sits in this function: the
seals are `shmem_fallocate`'s (`LXSHMEMC:3485`, `:3517-3518`). Its other test,
`inode_newsize_ok(inode, offset + len)` (`LXSHMEMC:3512-3515`, *"We need to check
rlimit even when FALLOC_FL_KEEP_SIZE"*), checks `RLIMIT_FSIZE` and raises
`SIGXFSZ` only when `offset + len` passes `i_size`: measured by the audit, a memfd
of 16384 under `RLIMIT_FSIZE` 4096 takes `fallocate(0, 16384)` with 0 and
`fallocate(0, 32768)` with `EFBIG`, `SIGXFSZ` ignored (`fs/attr.c` unpinned,
owed, end of §5).

### This run's probes

Measured on this sandbox's kernel (6.12.109, `vm.memfd_noexec` 0, `vm.overcommit_memory` 0) through
CPython `ctypes` raw syscalls at the numbers and layouts the TAL bodies issue; source
`/tmp/claude-0/-workspace-chirality/74287982-7738-46f4-b880-89fe29afb9cc/scratchpad/sn4r/probe.py`,
outside the repo. **Measured, unpinned.**

| # | probe | result |
|---|---|---|
| T1 | the creator: flags 11, `ftruncate 16384`, `fallocate(fd,0,0,16384)`, map read-write shared, add 23 | seals at birth 32; each call 0; seals 55; `st_blocks` read through `/proc/<pid>/fd/<k>` 32, `n / 512` |
| T2 | the receiver on a second descriptor of T1's file: `f_type`, seals, size, `fallocate(fd,0,0,n)`, map `PROT_READ` | `0x01021994`, 55, 16384, 0; maps and reads the creator's bytes; a byte the creator writes afterwards is read through the view |
| T3 | the receiver tries to write: map read-write, `mprotect` the view to read-write, punch, `pwrite`, shrink, `fallocate(fd,0,0,2n)` | `EPERM`, `EACCES`, `EPERM`, `EPERM`, `EPERM`, `EPERM` |
| T4 | T1's file reopened `O_RDONLY` through `/proc/self/fd` | seals 55, `fallocate` **`EBADF`**, a `PROT_READ` map succeeds |
| T5 | a sparse creator, `fallocate` skipped, sealed 23 | `st_blocks` 0; the receiver's `fallocate` 0; `st_blocks` 32 |
| T6 | a creator sealing 7 with flags 11 | seals 39: no write bit |
| T7 | a creator sealing 23 before its map | its read-write map `EPERM` |
| T8 | `/dev/null`; a file under `/dev/shm` | `0x01021994`, seals `EINVAL`, `fallocate` `ENODEV`; seals 1 |
| T9 | flags 3 at this sysctl | seals at birth 0 (FD-209: 32 at level 1, `EACCES` at 2) |

Two conclusions bound the design, both SN-02's:

- **A receiver that maps writable cannot be safe from its peer.** Only a write
  seal stops a punch, a write seal refuses every new writable shared map, and
  under strict overcommit a hole refaulted by the receiver kills it. So the
  receiver's region is read-only and the creator is its pool's one writer.
- **Allocation is proved only by allocating.** `st_blocks` and `SEEK_HOLE`
  each misreport (P1, P2). The receiver's own `fallocate`, after the write seal
  is read, makes every page present for the life of the file, and fails with an
  errno where it cannot.

### Prior art

From FD-209's and SN-02's pins. systemd's `memfd_new_and_seal` writes every byte,
then seals `SEAL|SHRINK|GROW|WRITE` (`SDMEMFDUTIL:126-147`, `:92`); journald
demands that write seal before it maps (`SDMEMFDUTIL:104`) and maps `PROT_READ`
`MAP_PRIVATE` (`SDJNATIVE:453`), reading unsealed files by `pread`
(`SDJNATIVE:488`). libwayland reads `F_SEAL_SHRINK`, then `st_size >= size`, and
maps `PROT_READ|PROT_WRITE` `MAP_SHARED` (`WLSHMC:382-400`), keeping a `SIGBUS`
trap for unsealed pools (`WLSHMC:665`). No published receiver tests the file
system type, and none allocates before mapping (FD-209 NOT FOUND, SN-02).
journald's is the nearest shape: allocate, write-seal, map read-only. It uses
`WRITE` because its sender is done writing; this design's creator keeps writing,
so it seals `FUTURE_WRITE`.

## 3. The delta

1. **No read-only region.** `lib/ports/pool.port` holds one porttype, whose
   `pool-write` and `pool-close` both store into the mapping (`:27`, `:31`;
   `sys.chiral:1229-1258`, `:1268-1300`). A store into a `PROT_READ` map is the
   receiver killing itself, so a received map cannot be a `(Pool n)`.
2. **No face.** No map of a held descriptor and no result sum for one
   (`pool.port:13-31`).
3. **No body.** Nothing reads a descriptor's seals, its file system's magic or
   its size, nothing allocates a file, and nothing maps a descriptor the program
   did not create.
4. **No route, no permits.** `crossing-wraps.chiral` has no `pool-map` row
   (`:59-62`), and the manifest has no row for a seal read, a seal add, an
   `fstat` that answers the size, or `fallocate` (`target-linux.manifest:25`,
   `:70`).
5. **No pool the tree makes can pass the check, and one kind is all it makes.** `nb-pool-create`
   passes flags 0 (`sys.chiral:1183`), so at `vm.memfd_noexec = 0` every pool is born `F_SEAL_SEAL`
   and can never be sealed (S1), leaves `[0, n)` a hole until written, and carries no write seal.
   `Pool` has one index and one creator, so no type tells the decision's two kinds apart (its §0, §5).
6. **No gate.** No phase observes a pool's seals, its allocation, or a second
   view of one file.
7. **No map entry.** `tools/syscall-map/syscall-map.py`'s hand map has no
   `pool-map` face and lists `pool-create` as `memfd_create`, `ftruncate`,
   `mmap` (`:146`).

**Verdict:** a real delta, one element wide.

## 4. The shapes

SN-02 settled the seal set and the order; it closed the writable receiver
(Shape A of `f9d03cf0`), the region sealed after every writer maps (its Q), the
map-free `pread` and `pwrite` path (its R), and verification by reading `st_blocks` or
`SEEK_HOLE` (P1, P2). The decision settled two pool kinds fixed at creation. Two axes stay open:
how the read-only region is typed beside the pool (Shapes A to D), and how the pool carries its kind (K1 to K3).

### Shape A: a porttype of its own, two crossings, the read body shared

- **Face**, in `lib/ports/pool.port` after `pool-close`:

  ```
  (porttype PoolView (n I64))
  (data PoolMapR ((n I64))
    (pm-r        (seals I64) (1 view (PoolView n)) (1 fd Fd))  ; mapped; the seal word read
    (pm-kind     (1 fd Fd))                                    ; not a memfd on shmem
    (pm-unsealed (seals I64) (1 fd Fd))                        ; SHRINK or both write bits clear
    (pm-size     (size I64) (1 fd Fd))                         ; st_size other than n
    (pm-err      (errno I64) (1 fd Fd)))                       ; a syscall failed; errno positive
  (data PoolViewReadR ((n I64)) (pvr-r (bs Bytes) (1 v (PoolView n))))
  (extern pool-map (=> (w n I64) (1 f Fd) (PoolMapR n)))
  (extern pool-view-read (-> (0 n I64) (=> (1 v (PoolView n)) I64 I64 (PoolViewReadR n))))
  (extern pool-view-close (-> (0 n I64) (=> (1 v (PoolView n)) Unit)))
  ```

  Tags in declaration order, 0 to 4: the success arm first as in `PoolR`,
  `RecvFdR` and `SendFdR`, the refusals in the order the body tests them, the
  error arm last as in `RecvFdR` (`docs/arcs/parts/shrednet-SN3.md:190-199`).
  Every arm returns the `Fd`. No crossing writes a `PoolView`.

- **Witness.** The `[base|size]` cell `nb-pool-create` builds
  (`sys.chiral:1209-1216`), so the view's read is `nb-pool-read` itself, routed
  by a second crossing row as `fd-close` shares `nb-sys-close`
  (`crossing-wraps.chiral:51-53`). `pvr-r` is `pr-r`'s layout, tag 0, the copy
  then the region. The body loads base and size from the cell and stores only
  into the `Bytes` it allocates, the mapping being `nb-copy`'s source
  (`sys.chiral:1263`), so a `PROT_READ` map is all it needs. `E267`'s length
  and wrap checks on `nb-pool-read` reach the view unchanged; `E267`'s
  threaded-result table needs a row of the view's own (§6, build order).
- **Close.** `nb-pool-unmap (cell)`: base and size from the witness, then
  `nb-sys-munmap`. It zeroes nothing: `nb-pool-close`'s zero loop is a store into
  the mapping, a fault on a `PROT_READ` view and a write over the creator's bytes.
- **Receiver body**, `nb-pool-map (n, fd)`, issuing no `ti-sys` of its own; each
  syscall is a `ti-call` to a one-number helper, the E127 rule `nb-pool-create`
  follows (`sys.chiral:1158-1161`):

  | step | test | arm |
  |---|---|---|
  | 0 | `n <= 0` | `pm-err 22`, no syscall |
  | 1 | `t = nb-sys-fstatfs-type fd`; `t < 0` | `pm-err (0 - t)` |
  | 1 | `t` other than `0x01021994` | `pm-kind` (hugetlbfs, pipe, socket, disk file; S7) |
  | 2 | `s = nb-sys-get-seals fd`; `s = -22` | `pm-kind` (a tmpfs inode that is no shmem file, `/dev/null`; T8) |
  | 2 | `s < 0` otherwise | `pm-err (0 - s)` |
  | 2 | `s & 2 = 0`, or `s & 24 = 0` | `pm-unsealed s` (a tmpfs file, T8; a memfd sealed 7, T6) |
  | 3 | `z = nb-sys-fstat-size fd`; `z < 0` | `pm-err (0 - z)` |
  | 3 | `z` other than `n` | `pm-size z` |
  | 4 | `a = nb-sys-fallocate fd n`; `a < 0` | `pm-err (0 - a)`: `EBADF` for an fd not open for writing (T4, `LXFSOPENC:283-284`), `ENOSPC` where strict overcommit refuses a page |
  | 5 | `b = nb-sys-mmap 0 n 1 1 fd 0`; `b < 0` | `pm-err (0 - b)` |
  | 6 | a fresh `[base\|size]` cell | `pm-r s cell fd` |

- **Helpers.** Four, each owning one manifest row and each answering `-9` with
  no syscall for an fd outside `[0, 2147483647]`, the bound `E298` gives
  `nb-sys-fcntl` (SPEC `:46-48`): `nb-sys-get-seals (fd)`, `ti-sys 72` at
  `ti-const 1034` and `ti-const 0`; `nb-sys-add-seals (fd, word)`, `ti-sys 72` at
  `ti-const 1033` and the word, a constant at each caller (K1); `nb-sys-fstat-size (fd)`,
  `nb-sys-fstat-ino`'s body reading byte 48 (S9, `LXSTATH:93`);
  `nb-sys-fallocate (fd, n)`, `ti-sys 285` at `ti-const 0` mode and
  `ti-const 0` offset with `n` at the length seat (`LXSYSTBL64:297`).
  `nb-sys-fstatfs-type` and `nb-sys-mmap` are reused as built.
- **Creator**, for `pool-create`'s kind, the one a receiver maps: the memfd's flag word goes
  from 0 to 11, `MFD_CLOEXEC | MFD_ALLOW_SEALING | MFD_NOEXEC_SEAL`; after `ftruncate(n)` the
  body calls `nb-sys-fallocate fd n`; after `mmap` it calls `nb-sys-add-seals` at 23. Each
  failure takes the `nb-arena-fail` path its other syscalls take
  (`sys.chiral:1191-1196`). The order is forced: the seal follows the map
  because `FUTURE_WRITE` refuses later writable maps (T7, `LXFGETSEALS:166`),
  and the allocation precedes it so no receiver's map of a tree pool charges or
  allocates anything. The second kind and the pool's type are §4's K shapes.
- **Costs.** One porttype, two sums, three externs, six TAL functions (four
  helpers of about 12 lines, the map body about 100, the unmap about 12), three
  added calls and a constant in `nb-pool-create`, four manifest rows, three table
  rows. Two more syscalls per `pool-create`, one of them allocating `n` bytes at
  once.
- **Forbids.** A receiver's write to a pool it did not create, by type: no
  crossing takes a `PoolView` to a store. A map of any file the peer can shrink,
  punch or leave sparse. A map at a size the peer chose: `n` is the receiver's
  and the peer's size is only compared. A resize of `pool-create`'s kind, `GROW` sealed.

### Shape B: the check of Shape A, the result typed `(Pool n)`

- **Form.** `pm-r` carries a `(Pool n)` over the read-only map.
- **Forbids nothing, and lies.** `pool-write` on it is a store into a
  `PROT_READ` page and `pool-close` zeroes it first: either kills the receiver
  with `SIGSEGV`. The type would admit the one act the map forbids.

### Shape C: one porttype indexed by its access

- **Form.** `(Pool n a)`, `pool-write` and `pool-close` demanding the writer's
  index, `pool-read` taking either.
- **Costs.** Under K1 the pool already carries its kind, so access is a third value of that
  index or a second index: one index lets `pool-write` take both creator kinds and refuse a view only
  by a declaration per kind, and a second re-types K1's sites again. Shape A's view is one extern line.
- **Forbids nothing A allows.**

### Shape D: the creator half apart

- **Form.** Leave `nb-pool-create` alone and add `pool-create-sealed`, the only
  maker of mappable pools.
- **Costs.** A second copy of `nb-pool-create`'s 55 lines, and two kinds of
  `(Pool n)` a reader cannot tell apart, one of which `pool-map` refuses; the
  flags-0 creator keeps PRB-230's inherited memfd.
- **Forbids nothing A allows.**
- **Weighed again under the decision.** Two creators over one type is the
  defect its §2 (P2) quotes from `:318`. The second creator survives as
  K1's `pool-create-rw`, its kind in the type; the kept flags-0 creator does not.

### The pool's kind

The decision fixes what each kind is (its §5): the kind a shrednet receiver
maps carries 23, written after the creator's map, SN-02's order; the kind a
compositor maps carries neither write bit and no `GROW`. It leaves the form
open (its §6). Two facts bound every shape. Both kinds take one body but for the
seal word. And `PoolR`'s `Fd` is a plain linear field (`pool.port:15`) that
`sock-send-fd`, `fd-close` and `adopt-fd` take whatever file it names
(`lib/ports/sock.port:68`, `lib/ports/fd.port:22`, `:32`).

Prior art, from the decision's §4 and FD-209's pins: systemd chooses the seal
set by which constructor runs and seals before the descriptor leaves it
(`SDMEMFDUTIL:37`, `:126-147`), the kind held in the caller's head since C has
no type for it; libwayland's read-write map is a fixed peer's (`WLSHMC:398-404`).
No surveyed system adds a write seal after the descriptor leaves its creator.

#### Shape K1: an index on `Pool`

- **Face**, in `lib/ports/pool.port`, the kind declared before the porttype:

  ```
  (data PoolShare () (share-ro) (share-rw))   ; peers map it read-only | read-write
  (porttype Pool (n I64) (k PoolShare))
  (data PoolR ((n I64) (k PoolShare)) (pool-r (1 pool (Pool n k)) (1 fd Fd)))
  (data PoolReadR ((n I64) (k PoolShare)) (pr-r (bs Bytes) (1 p (Pool n k))))
  (extern pool-create    (=> (w n I64) (PoolR n share-ro)))
  (extern pool-create-rw (=> (w n I64) (PoolR n share-rw)))
  (extern pool-write (-> (0 n I64) (0 k PoolShare) (=> (1 p (Pool n k)) I64 Bytes (Pool n k))))
  (extern pool-read  (-> (0 n I64) (0 k PoolShare) (=> (1 p (Pool n k)) I64 I64 (PoolReadR n k))))
  (extern pool-close (-> (0 n I64) (0 k PoolShare) (=> (1 p (Pool n k)) Unit)))
  ```

- **Body.** `nb-pool-create`'s body becomes `nb-pool-make (n, word)`, the seal
  word handed to `nb-sys-add-seals (fd, word)`. Two wrappers, each one
  `ti-const` and one `ti-call`: `nb-pool-create` at 23 and `nb-pool-create-rw`
  at 3, `SHRINK | SEAL`. Both keep flag word 11, the allocation and the order,
  so the kind a compositor maps is allocated at creation too: libwayland skips
  its `SIGBUS` trap for a pool sealed `SHRINK` (`WLSHMC:386-387`, `:736-737`),
  and a hole would kill the compositor under strict overcommit
  (`LXSHMEMC:198-199`; the decision §6). `SEAL` in both words fixes each kind
  for the file's life: no holder adds a seal afterward (Q2, a later
  `FUTURE_WRITE` `EPERM`). `pool-write`, `pool-read` and `pool-close` keep their
  bodies and rows; the index is erased.
- **Costs.** One kind, one index on the porttype and its two sums, one extern,
  one crossing row, a wrapper of about 8 lines. Every site that names the type
  or passes the bound names the kind: §2's 38 type sites and 45 calls over 18
  files, one token each. `mem-linear`'s and `mem-region`'s defs become generic
  in `k`; `grid` takes `share-ro`. `E277`'s census gains a thirteenth `w` seat,
  `pool-create-rw`'s `n`.
- **Forbids.** A def naming one kind refuses a pool of the other at check:
  `SN7`'s bus at `share-ro`, `native-window/W3`'s resize at `share-rw`. Not a
  misrouted `Fd`, which fails closed at the peer (question 23).
- **Against `concurrency/CC4`.** Its design question is "a typestate index on
  `Pool` or a separate lent porttype" (`docs/arcs/concurrency-arc.md:151`). K1
  leaves one porttype for it: a state index joins `n` and `k`, and `CC4` covers
  both kinds by being generic in `k` or one kind by naming it. Tables keyed by
  crossing name keep their keys (`E298`'s admission, SPEC `:393-402`; `E267`'s
  threaded results, SPEC `:229-247`).

#### Shape K2: a second porttype

- **Form.** `(porttype PoolRw (n I64))` with `PoolRwR` and `PoolRwReadR`, and
  `pool-create-rw`, `pool-rw-write`, `pool-rw-read`, `pool-rw-close`, the last
  three routed to the built bodies as `fd-close` shares `nb-sys-close`
  (`crossing-wraps.chiral:51-53`). `(Pool n)` stays the kind a receiver maps.
- **Costs.** Four externs, two sums, four table rows, the wrapper. Of §2's
  sites only the window path's change, six files under `prog/demo/`; `lib/`,
  the samples and the bench keep `(Pool n)`. Three more crossing keys:
  `E298`'s admission, by key, must admit `pool-rw-write` for `ti-bput` and
  `pool-rw-close` for `munmap` beside `pool-write` and `pool-close`, and
  `E267`'s threaded-result table needs a row for `pool-rw-read`. A def over both
  kinds is written twice.
- **Forbids.** What K1 forbids.
- **Against `concurrency/CC4`.** `CC4`'s motivating caller
  (`prog/demo/wl-client.chiral:52`) would hold a `PoolRw`, so its typestate
  lands on a porttype its row does not name, or on both, a declaration each.

#### Shape K3: K1 with one creator taking the kind

- **Form.** `(extern pool-create (=> (w k PoolShare) (w n I64) (PoolR n k)))`,
  the body reading the kind at run time and choosing the word.
- **Costs.** The seal word becomes a value the wrapper decodes from a
  constructor at run time, where K1 has a constant in each wrapper, so one
  mutated branch seals any word; every built call of `pool-create` gains an
  argument.
- **Forbids.** What K1 forbids. systemd chooses the seal set by which
  constructor runs (`SDMEMFDUTIL:37`, `:126-147`), K1's structure.

The tree does not settle either axis: no read-only region exists, the sender's
flag word is measured wrong for the purpose (delta item 5), and the decision
leaves the kind's form open (its §6). This row takes a SPEC.

## 5. The call

- **Chosen: Shape A with K1.** SN-02's seal set and order for `pool-create`'s
  kind, a region type that carries no write, the read body shared under the
  precedent that already routes four crossings to one wrapper, and the pool's
  kind an erased index fixed by which creator ran. Shape B types a store the
  map forbids; Shape C's access index cannot sit beside the kind without a
  declaration per kind; Shape D keeps two kinds a reader cannot tell apart. K1
  over K2: crossings whose act does not depend on the kind stay one declaration
  generic in `k`, which is P3's line (the decision §2), `CC4` gets one porttype
  to index, and no table keyed by crossing name grows. K2 saves the one-token
  site edits off the window path, the cost the decision weighed for an index that forbids
  something (its §2, P4). K1 over K3: a constant in each wrapper.

- **The gate.** Native, on `SN3`'s form: fixtures built by the compiler under
  test, a judge declaring no `extern`, a front end in bash. One process
  suffices, because `pool-map` reads the descriptor and not its history: a
  pool's own `Fd` mapped is a second view of one file, which is what a receiver
  holds (S17). The two-process path stays `SN5`'s. Descriptor numbers are
  predicted and checked free first, as `SN3`'s gate does.
  - **ok.** `pool-create 4096`, 16 bytes written, `pool-map 4096` on its `Fd`:
    `pm-r` with seals 55 (flags 11 read 55 at every `memfd_noexec` level, P10,
    P11); the 16 bytes read through the view by `pool-view-read`; a byte written
    through the pool after the map read through the view; `pool-view-close`, then
    the pool's 16 bytes read intact. `fd-cloexec?` (`lib/protocol/term.chiral:188`,
    `F_GETFD`, which `E298` keeps) on the created slot reads 1. The fixture
    prints its slot and blocks twice on `read` of its stdin, before `pool-map`
    and after it; at each the front end reads `st_blocks` of
    `/proc/<pid>/fd/<slot>` (T1), `n / 512` both times, then releases it.
  - **staged creators**, on `E339`'s staged senders
    (`docs/elements/specs/E339-sock-recv-fd-lowers-one-SPEC.md:563-580`): each a
    fixture of ok's shape built by a compiler from a scratch `lib/` whose
    `nb-pool-create-t` or `nb-pool-make-t` alone is edited, so the receiver under test is the base
    one. Sealing 17, no `SHRINK`: `pm-unsealed 49`. Sealing 7, no write bit:
    `pm-unsealed 39` (T6). Sealing 18, `SHRINK` and `FUTURE_WRITE` alone:
    `pm-r` with seals 50 and the view reading the 16 bytes. Sparse, the creator's
    `fallocate` dropped and sealed 23: `st_blocks` 0 before `pool-map` and
    `n / 512` after it (T5), the receiver's own allocation observed. Seal words
    49, 39 and 50 measured by the audit with flags 11 on this kernel.
  - **size.** `pool-map 8192` and `pool-map 2048` on a 4096 pool: `pm-size 4096`
    each. `pool-map 0`: `pm-err 22`.
  - **kind.** `adopt-fd 0` with the front end's pipe on stdin: `pm-kind` by
    `f_type`. `adopt-fd` over `open-rw "/dev/null"`: `pm-kind`; where the front
    end reads `/dev`'s magic as `0x01021994` (`stat -f`), by the seal read (T8),
    and the SPEC pins which.
  - **unsealed.** `adopt-fd` over `open-create` of a file under `/dev/shm`,
    which the front end checks is tmpfs first and removes after: `pm-unsealed 1`
    (T8).
  - **not writable.** `adopt-fd` over `open-ro` of `/proc/self/fd/<k>`, `k` the
    pool's slot: `pm-err 9` (T4).
  - **no write by type.** Two fixtures, one applying `pool-write` and one
    `pool-close` to a `(PoolView n)`, each refused at check, the diagnostics
    pinned: the type is what keeps `nb-pool-close`'s zero loop off a view.
  - **kinds, the creator's half.** Two fixtures of ok's shape, each printing
    its pool's predicted slot and blocking once on `read` of its stdin while the
    front end acts on `/proc/<pid>/fd/<slot>`. `share-ro`: `pool-create 4096`;
    the raw `mmap 0 4096 3 1 <slot> 0` (`lib/ports/process.port:16`, lowered at
    `crossing-wraps.chiral:35`; `PROT_READ|PROT_WRITE` `MAP_SHARED`, the map a
    compositor makes, `WLSHMC:398-400`) answers -1; the front end's `truncate -s
    8192` fails. `share-rw`: `pool-create-rw 4096`, 16 bytes written;
    `st_blocks` reads `n / 512`; the raw map answers a base; `truncate -s 8192`
    succeeds and `truncate -s 2048` fails (`GROW` clear, `SHRINK` set); a byte
    the front end writes through the path with `dd conv=notrunc` is read back
    by `pool-read`, since no write seal stops a peer; then `pool-map 4096` on
    its `Fd` answers `pm-unsealed 35`, the misroute refused at the receiver at
    Q2's word.
  - **kind by type.** Two fixtures refused at check, the diagnostics pinned: a
    def taking `(Pool 4096 share-ro)` applied to `pool-create-rw`'s pool, and
    one taking `(Pool 4096 share-rw)` applied to `pool-create`'s.
  - **seat.** `E277`'s phase over thirteen `w` seats: fixture `c13` puts an
    effectful argument at `pool-create-rw`'s `n`, refused with `E277`'s message
    as `c11` is for `pool-create`'s.
  - **Mutants.** In the receiver: the `SHRINK` test dropped (the staged 17 row
    maps); the write-bit test dropped (the staged 7 row maps); the write bits
    tested as both (`s & 24 = 24`: ok reads `pm-unsealed 55`); the seal word
    compared whole against 55 (the staged 18 row reads `pm-unsealed 50`); the
    size compare made `st_size >= n` (the 2048-on-4096 row maps); the seal
    read's `-22` sent to `pm-err` (the `/dev/null` row, where it reaches the
    seal read); the `fallocate` error ignored (the not-writable row maps); the
    receiver's `fallocate` dropped (the sparse row's second read stays 0, and
    the not-writable row maps); the map made `PROT_READ|PROT_WRITE` (ok reads
    `pm-err 1`, T3); `pool-view-close` routed to `nb-pool-close` (ok dies of
    signal 11). In the creator: `MFD_NOEXEC_SEAL` dropped (ok's seals read 23
    at level 0); `MFD_CLOEXEC` dropped (ok's cloexec row); the seal word 7 (ok
    reads `pm-unsealed 39`); the seal before the map (`pool-create` fails, T7);
    the creator's `fallocate` dropped (ok's first `st_blocks` read is 0). The
    SPEC pins the red sets and slots.
  - **Kind mutants.** `pool-create-rw` at word 23 (the `share-rw` raw map
    answers -1 and its `pool-map` reads `pm-r`); at word 7, `GROW` set (the
    front end's grow fails, `pm-unsealed 39`); at word 2, `SEAL` dropped
    (`pm-unsealed 34`); `pool-create` routed to `nb-pool-create-rw` (ok reads
    `pm-unsealed 35`); `pool-create-rw` routed to `nb-pool-create` (the
    `share-rw` raw map answers -1). The creator mutants above edit the one
    body, so each reaches both kinds; the `fallocate` one also turns the
    `share-rw` row's `st_blocks` read to 0. The SPEC pins the red sets.
  - **What `st_blocks` is here.** The gate's observer of allocation, never the
    receiver's check: P2 shows a sender can make it over-count with a
    `KEEP_SIZE` allocation past the end, and no fixture here allocates past
    `n`, since every `fallocate` the gate makes is mode 0 inside the size with
    `GROW` sealed. It shows that pages were allocated. It does not show that a
    hole would have killed the receiver.
  - **Parts no row reaches.** The hugetlbfs refusal: no extern makes a hugetlb
    memfd, so dropping the `f_type` test reddens no row; every other kind the
    gate stages also fails the seal read. The seals-before-size order: a
    single-threaded fixture cannot interleave a shrink between two reads.
    **Strict overcommit is not staged at all.** `vm.overcommit_memory` is one
    value for the whole machine, this sandbox reads 0, and a suite phase that
    set it to 2 would change every other process's allocation. So no row
    observes the `SIGBUS` a hole raises under it, the `fallocate` that prevents
    that `SIGBUS`, or the `pm-err 28` refusal it answers when the pages are not
    there. The `fallocate` error arm is reached by the not-writable row's
    `EBADF`, so `ENOSPC` crosses the same arm unrun. That a fault after a
    successful `fallocate` allocates nothing, and so cannot become `SIGBUS`, is
    read from source (`LXSHMEMC:2379-2383`, `:2399`, `:198-199`), as FD-209
    states, and is not run. The `SIGXFSZ` branch the order keeps out (question
    2) is held by the size rows and its source, not run under a small
    `RLIMIT_FSIZE`. Each is held by construction and by its pin.
  - **Parts no row reaches, the kinds.** A compositor: the raw map is the call
    libwayland makes (`WLSHMC:398-400`), and a window on a real compositor is
    `native-window`'s. A peer's punch of a `share-rw` pool under strict
    overcommit, unstaged for the reason above.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | What the receiver demands | RESOLVED: tmpfs `f_type`; a successful seal read with `F_SEAL_SHRINK` and a write bit, `F_SEAL_WRITE` or `F_SEAL_FUTURE_WRITE`; `st_size = n`; its own `fallocate(fd, 0, 0, n)` succeeding | SN-02: `SHRINK` stops truncation (`LXSHMEMC:1263`), only a write seal stops a punch (`:3485`), the receiver's allocation makes every page present for the file's life (`:3561-3573`, `:2379-2383`, `:2399`); the kind conjunction from `LXMEMFDC:202-210`, `:306`, `LXSHMEMC:2903`, `:3624` |
| 2 | Order of the tests | RESOLVED: `n`, kind, seals, size, `fallocate`, map | seals before size: S3, S16. `fallocate` after the write seal, so no punch can follow it, and after the size, so `offset + len = i_size`, which `GROW` permits (`LXSHMEMC:3517`; T3's `2n` refused). The same order keeps the receiver out of `inode_newsize_ok`'s `SIGXFSZ` branch (`LXSHMEMC:3512-3515`, §2): with `SHRINK` read at step 2 and `st_size = n` at step 3, `i_size` stays at least `n` at step 4, so `offset + len` never passes it under any `RLIMIT_FSIZE` and the peer cannot turn the receiver's own allocation into a signal. The map last, after every refusal |
| 3 | Which write seal | RESOLVED: either bit admitted; the creator writes `FUTURE_WRITE` | the creator keeps its pre-seal writable map under `FUTURE_WRITE` (`LXFGETSEALS:166`; P11, P12) and fails `EBUSY` under `WRITE` while it holds one (`LXFGETSEALS:155`); a foreign pool sealed `WRITE`, journald's word (`SDMEMFDUTIL:104`), is equally safe to map |
| 4 | Are `GROW` and `SEAL` demanded | RESOLVED: no, read and returned in `pm-r`; the creator writes both | growth leaves `[0, n)` present (S3); the creator seals `GROW` so the size is `(Pool n)`'s for the file's life, and `SEAL` so no holder adds a seal later |
| 5 | `st_size = n` or `>= n` | RESOLVED: equal | `n` is the protocol's size in the type; a sender whose file differs disagrees with the protocol; libwayland's `>=` (`WLSHMC:387`) serves a resizable pool, which `GROW` sealed rules out |
| 6 | Is the creator's change part of this element | RESOLVED: yes | delta item 5; the ok row needs a mappable pool, so the creator and the check constrain each other: one element, §6; under the decision both kinds are `pool-create`'s, so both change here (its §3) |
| 7 | `MFD_CLOEXEC` on the pool's memfd | RESOLVED: set, in word 11 | PRB-230 (`records/lenses/problems.md:3011-3023`, `pool-create`'s half owned here); a pool's memfd now crosses processes; the received copy already carries it (`SN3` question 7); CWE-403 (`CVCWECSV:348`). The exec path at `sys.chiral:279` stays `sys-face/SF12`'s |
| 8 | Does the ok arm keep the `Fd` | RESOLVED: yes | `PoolR`'s shape (`lib/ports/pool.port:15`); closing it does not unmap (`KEMMAP2:459-460`), and a holder forwarding the pool needs it |
| 9 | `n` refined `> 0` at the type | RESOLVED: plain `(w n I64)`, `n <= 0` answered `pm-err 22` | `pool-create`'s precedent (`lib/ports/pool.port:26`); a refinement on a raw extern refuses every computed length the kernel cannot prove, with no run-time fallback (`docs/arcs/memory-discipline-arc.md:238`) |
| 10 | Does `PoolMapR` carry `SN1`'s index | RESOLVED: no | `SN1`'s index rides shrednet types (`docs/arcs/shrednet-arc.md:169`); `PoolMapR` is a substrate sum beside `PoolR`, as `SN3` question 8 rules for `RecvFdR` |
| 11 | `pool-close` by the creator zeroes the bytes every reader sees (`sys.chiral:1268-1300`) | DEFERRED: `shrednet/SN7` | grants no new power: the creator could write the zeros through `pool-write`. A reader keeps its view and reads zeros, never a fault. Which end closes when is the bus's protocol (`docs/arcs/shrednet-arc.md:175`) |
| 12 | A peer-written length driving a fatal bounds check: `nb-pool-read`, and so `pool-view-read`, exits `-22` on an out-of-range offset (`sys.chiral:1263`) | DEFERRED: `memory-discipline/M15` | the refined surface over the raw reads (`docs/arcs/memory-discipline-arc.md:238`) gains `pool-view-read` beside `pool-read`; the raw arms' length and wrap checks are `E267`'s (PRB-180, PRB-181) and reach the view through the shared body |
| 13 | Tags written as literals in the new `ti-cona` bodies | DEFERRED: `E300` (`lowering-and-emit/LE41`) | PRB-190; `SN3` question 9 takes the same deferral |
| 14 | How the read-only region is typed | RESOLVED: `(porttype PoolView (n I64))`, Shape A | §4. Named under `SN41`'s rulings: a compound program-level name (ruling 1), its bare component `View` render's (`docs/arcs/parts/shrednet-SN41.md:241`); exact-free today by the §2 grep. The SPEC lists `PoolView`, `PoolViewReadR`, `pvr-r`, `pool-view-read`, `pool-view-close`, `nb-pool-unmap`, `nb-sys-fallocate`, `nb-sys-fstat-size` in the name gate's outside file (`SN41` question 5); `nb-sys-get-seals`, `nb-sys-add-seals` and `pm-unsealed` keep `SN41`'s `kernel-seal` mark (question 7) |
| 15 | `MAP_SHARED` or journald's `MAP_PRIVATE` | RESOLVED: shared | the creator's later writes must reach the reader (`KEMMAP2:106-108`); journald's parcel is final when sent. A private map of a file the creator still writes leaves later visibility unstated by the page |
| 16 | The receiver's `fallocate` charges it for a foreign sparse pool | RESOLVED: a named limit | at most `n` bytes per call, `n` the receiver's own argument; a memory-cgroup limit answers by error or the cgroup's OOM killer, never `SIGBUS` (FD-209); a tree pool is allocated by its creator and charges the receiver nothing (T1, T2) |
| 17 | A kernel before 6.3 refuses flags 11 | RESOLVED: no fallback; `pool-create` fails through `nb-arena-fail` | systemd falls back without the exec flags (`SDMEMFDUTIL:22-34`); a fallback word re-admits the `memfd_noexec` variance FD-209 measured (T9). The target kernel is FD-206's `v6.12.109` |
| 18 | Pins | owed research, below | S1 to S18 and the shape's source pinned by FD-209 and SN-02; `vfs_fallocate` pinned as `LXFSOPENC` by the audit; T1 to T9 and `inode_newsize_ok` unpinned |
| 19 | Every tree pool write-sealed, against the compositors the tree's Wayland path hands pools to | DISSOLVED: (c), the seal set chosen at creation and carried in the pool's type; only the receiver-mapped kind carries the write seal, the window kind neither write bit nor `GROW`. `records/author-calls.md:794`, `docs/decisions/decision-pool-seal-kind.md`; the author keeps a veto; the adversarial check holds (the note's §7) | reconcile 2026-11-18: (a) refused as an improper split, (b) and the send-time seal fall to P1 (a writable map made before a later seal survives it, measured Q3), the run-time argument to P2. What the note leaves open (its §6) is questions 20 to 27. History: found by the audit, 2026-11-18. The creator change then sealed every pool `FUTURE_WRITE`, and a write seal refuses every new writable shared map (`LXMEMFDC:375-376`). libwayland's server maps a client's `wl_shm` pool `PROT_READ\|PROT_WRITE` `MAP_SHARED` with no fallback and posts `WL_SHM_ERROR_INVALID_FD` when the map fails (`WLSHMC:398-404`); Smithay, under niri, maps the same way (`src/wayland/shm/pool.rs:262-268` at `7ff0ede4`, fetched by the audit, unpinned). So no compositor of either kind could map a pool `prog/demo/wl-client.chiral:200-203` sends, and the `native-window` arc's pool path (`docs/arcs/native-window-arc.md:30-31`) would end at the compositor. The sealed `GROW` also refuses the client-side `ftruncate` that `wl_shm_pool.resize` needs, which `native-window/W3` (`:55`) may want. Shape D was rejected without weighing this; it is weighed again in §4 |
| 20 | How the pool's type carries its kind | **BLOCKED, back to design** (the audit, 2026-11-19): K1 does not load. `(porttype Pool (n I64) (k PoolShare))` answers `load: unknown name PoolShare`, and a prelude kind `(k Bool)` answers `unknown name Bool`: porttypes install before any `data` (§2; probes A1, A2, end of file). The kernel admits K2 (A3) and an `I64` code at the index (A4), which is no closed kind; K1 and K3 need a loader element first. Was: RESOLVED: K1, `(porttype Pool (n I64) (k PoolShare))` over `(data PoolShare () (share-ro) (share-rw))` | §4 and the call; the decision §6's first item. The in-tree precedent for a guarantee fixed at creation is an index (`SN1`'s `CryptoForm`, `docs/arcs/shrednet-arc.md:169`; `E212`'s `TagLen`, `docs/elements/ledger.md:483`). `n` then `k`, so every `(Pool n …)` reads as it does. Named under `SN41`'s rulings: compound program-level names, and `share`, `ro`, `rw` sit on neither reserved list (`docs/arcs/parts/shrednet-SN41.md:270`); `PoolShare`, `share-ro`, `share-rw`, `pool-create-rw`, `nb-pool-make`, `nb-pool-create-rw` are exact-free at `8e06ce12` by `git grep -w`. The SPEC lists them in the name gate's outside file beside question 14's (`SN41` question 5). A constructor index at a porttype is read from source and measured only at a `data` (§2): the SPEC's first probe loads and lowers `(Pool 4096 share-ro)` in a signature and as an erased argument, and a refusal returns this row to design |
| 21 | Which creator keeps the name | RESOLVED: `pool-create` makes `share-ro`; `pool-create-rw` makes `share-rw` | canonical carries the most hardened handling (`records/author-calls.md:605`, `:612`), the decision §3's per-kind reading; `-rw` after `open-rw` beside `open-ro` (`lib/ports/file.port:14`, `:16`). So the only caller whose crossing name changes is the window path's (question 24) |
| 22 | `share-rw`'s seal set and allocation | RESOLVED: word 3, `SHRINK \| SEAL`, after the creator's map, by the one body; `fallocate(fd, 0, 0, n)` kept; read 35 at every `memfd_noexec` level the creator admits | the write bits forced clear (`WLSHMC:398-404`) and `GROW` clear for `W3`'s resize (`WLSHMC:326-347`); `SHRINK` and `SEAL` admitted (Q2) and the most hardened, `SEAL` keeping any holder from sealing the compositor out later, the `:317` class restated for this kind; the allocation because libwayland trusts a `SHRINK`-sealed pool past its `SIGBUS` trap (`WLSHMC:386-387`, `:736-737`; `LXSHMEMC:198-199`). With no write bit the order is free, and one body keeps it uniform |
| 23 | Does the `Fd` carry the kind | RESOLVED: no; `PoolR`'s `fd` stays `Fd` | P3 types the crossings whose kernel act depends on the kind (the decision §2), and the `Fd`'s do not: `sendmsg`, `close` and `read` act alike on either file, and no holder of the `Fd` changes the kind, both words carrying `SEAL` (Q2) and `E298` closing the program's `fcntl` to two commands. A typed hand-off would need the send to know the message it rides, and `wl_shm`'s `create_pool` is the program's own bytes (`prog/demo/wl-client.chiral:201-202`); a kinded `Fd` converted back to `Fd` for `sock-send-fd` re-admits the misroute. The misroute fails closed at the peer: `pool-map` answers `pm-unsealed 35` (gate, the `share-rw` row), and a compositor posts `WL_SHM_ERROR_INVALID_FD` on a sealed pool (`WLSHMC:400-404`) |
| 24 | Where each built caller lands | RESOLVED: by its peer | the table below |
| 25 | `concurrency/CC4`'s typestate | DEFERRED: `concurrency/CC4` | K1 answers the first half of its design question: the state is a further index on the one `Pool`. Which kinds it covers is its own, since lending is the release protocol of whoever maps the pool (`docs/arcs/concurrency-arc.md:151`) |
| 26 | Resizing `share-rw`, and a grown region's allocation | DEFERRED: `native-window/W3` | the kind leaves `GROW` clear for it (`docs/arcs/native-window-arc.md:55`); the crossing, `(Pool n share-rw)` to `(Pool m share-rw)`, and the allocation of `[n, m)` are its (the decision §6) |
| 27 | Does `PoolView` carry the kind | RESOLVED: no | the receiver's check makes a view from any file sealed `SHRINK` and a write bit, a foreign pool's included (question 1); the creator's type never reaches the receiver (the decision §2, P5) |

**Question 24, the callers** (§2's census at `8e06ce12`):

| caller | its pool's peer | kind | change |
|---|---|---|---|
| `prog/demo/wl-client.chiral:200` | a compositor, by `sock-send-fd` (`:201-202`) | `share-rw` | `pool-create-rw 16384`; each `(Pool 16384)` and each erased bound gains `share-rw` |
| `prog/demo/tomodachi.chiral`, `node-render.chiral`, `sprites.chiral`, `profile-tomodachi.chiral`, `profile-node-render.chiral` | hold wl-client's pool | `share-rw` | types and calls gain `share-rw`; `sprites`' `draw` and the profiles' `require draw` at `share-rw`; each profile's frozen `(ports …)` names `pool-create-rw` in place of `pool-create` (`profile-tomodachi.chiral:32`, `profile-node-render.chiral:15`), since the composite no longer calls `pool-create` |
| `grid-new`, `lib/protocol/grid.chiral:157` | none: the `Fd` closed at once (`:159`) | `share-ro` | the name kept; `Grid`'s field (`:30`) and `fill-blank` (`:130`) at `share-ro`, and its five pool calls pass it. Either kind serves (the decision §7). `share-ro` is the hardened one and costs it nothing: `FUTURE_WRITE` spares the creator's map that `pool-write` copies into, and `fill-blank` writes all `n` bytes at once (`:148`, `:160`), so the creator's allocation takes no page `fill-blank` would not |
| `lib/memory/mem-linear.chiral`, `mem-region.chiral` | none | generic | `(0 k PoolShare)` beside `(0 n I64)` |
| `tools/bench/neuron-loop.sh:43`, `tools/test/samples/e120_pool_roundtrip.prog:23`, `prog/scriba/samples/t4_grid.prog`, `t4_minimal.prog` | none | `share-ro` | the name kept; types and calls gain `share-ro` |
| `tools/test/samples/e269_reject_wildcard_arm_drops_pool.prog:5` (the label at `prog/gate-default-arm.chiral:143` names it), `tools/test/samples/e277/c11.chiral:11` | none | `share-ro` | none: `(case (pool-create …) (_ 0))` names no type |
| `tools/test/samples/e170_port_twin.prog`, `e170_port_zeros.prog`, `e170_reject_pool_size.prog`, `e277/r06_c4.chiral` | none, type fixtures | `share-ro` | each `(Pool …)` and `(PoolR …)` gains `share-ro`; the size refusal stays a size refusal |
| `E199`'s fixtures (SPEC `:227`, `:247`, `:260`), `E339`'s (SPEC `:194`, `:227`, `:238`) | a socket peer that holds or reads the `Fd` | `share-ro` | the name kept; their pool calls gain `share-ro`, rebased by whichever lands second (§6) |

**FLAG, for the author, answered.** *Which pools carry the write seal?* Raised
by the audit 2026-11-18 with options (a), (b), (c); dissolved 2026-11-18 by
derivation to (c), its adversarial check holding: `records/author-calls.md:794`,
`docs/decisions/decision-pool-seal-kind.md`. The author keeps a veto. Questions
20 to 27 take what the decision left open (its §6).

**Owed research**, to one `FD` row, none of it this run's: `fs/attr.c`'s
`inode_newsize_ok` at `v6.12.109`, the `SIGXFSZ` branch question 2 leans on;
Smithay's `src/wayland/shm/pool.rs` at `7ff0ede4`, question 19;
T1 to T9, and the decision's Q1 to Q4, C1 and C2, re-run by the SPEC on its
HEAD; the SPEC's first probe, a constructor index at a porttype (question 20).
Unread and not leaned on: hugetlbfs's fault and `fallocate` paths under a write
seal (`fs/hugetlbfs/inode.c` beyond `LXHUGETLBFSC:760`), which is why the
`f_type` test admits only the file system whose guarantee SN-02 read from source.

## The position: the crossing

[[banks/attack-position]] Shard 7 (`docs/banks/attack-position.md:224-251`),
each class against this element, then the rows the previous design found
(`:313-319`) restated, then the classes this shape adds.

| class | CWE | today | held by |
|---|---|---|---|
| the kernel writes past the cell it was handed | 787, 120 | no map crossing exists | construction: the cells a syscall writes are `nb-sys-fstat-size`'s fresh 144-byte cell (`LXSTATH:103`) and `nb-sys-fstatfs-type`'s fresh 120-byte cell, as `nb-sys-fstat-ino` does (`sys.chiral:697-707`) |
| the kernel writes into an immutable or shared cell | 471 | | construction: no caller `Bytes` reaches a written seat; the witness cell is `ti-bnew` inside the wrapper; the mapping is `PROT_READ` |
| an extern declared at a type that differs from the routine | 686, 843 | | the wrapper builds exactly `PoolMapR`, `pool-view-read`'s body is `pool-read`'s at `pr-r`'s layout, and the gate reaches every arm; `enforcement/N70` for the extern table |
| a handle forged from an integer | 822, 843 | `adopt-fd` mints an `Fd` from any `I64` (`lib/ports/fd.port:32`) | the `Fd` is the argument threaded back; a forged one reaches the kind test and is refused unless it names a sealed memfd, the gate's `adopt-fd` rows; `E262` for the mint |
| an argument truncated at the crossing | 197, 681 | PRB-202's fd truncation at `fcntl` | the four new helpers bound the fd to `[0, 2147483647]` with no syscall outside it. The reused `nb-sys-fstatfs-type` does not bound it (`sys.chiral:711-721`), so step 1's `fstatfs` can run on the fd's low 32 bits; it writes only its own fresh cell, and step 2's seal read answers `-9` for that fd, so the body returns `pm-err 9` before `fallocate` or `mmap` sees it; commands, modes, offsets and seal words are constants; `st_size` is read as 64 bits and compared whole to the 64-bit `n`, which is also the `fallocate` length |
| a string without its terminator | 170, 158 | | not reached: no string crosses |
| a kernel error read as a value, one code two meanings | 393, 252 | | five arms, each refusal one meaning; `F_GET_SEALS`'s `EINVAL` is `pm-kind` and every other errno `pm-err` |
| **a value read from shared memory twice, changed between the reads (double fetch)** | 367 | the creator writes its pool at will through its pre-seal map (`LXFGETSEALS:166`) | construction at the primitive: the view's base never leaves the witness cell, and every read is one `nb-copy` into a fresh `Bytes` (`sys.chiral:1263`), so a byte is fetched once per call and a decision taken on the copy cannot be changed under it. A caller that reads a header, checks it, and reads again for the same field has fetched twice; one read per parcel and decode from the copy is `SN7`'s bus and `SN10`'s total decode, and the compile-time offset check is `memory-discipline/M15`'s. A copy torn by a concurrent write is a private value, checked like any peer bytes |
| a call the effect row did not grant | 862 | | the port gate `E261`: a profile names `pool-map`, or its program is refused at check |
| a far-side routine builds its result at the wrong tag or field order | 843 | PRB-190 | `E300` (question 13); the gate reaches every arm |
| an error arm that consumes a handle without closing it | 772, 775 | PRB-228 | type: every refusal returns the `Fd` |
| a socket file left on disk, an abstract name, one failed accept ending a listener | 459, 284, 400 | | not reached: no socket |
| the `SN3` receive-side rows | 772, 775, 770, 403, 393 | | `SN3`'s; the received `Fd` is one descriptor with `FD_CLOEXEC` set before it reaches this crossing |
| **a received descriptor of an unexpected kind** (`:250`) | 843 | named limit in `SN3` | **closed here**: the `f_type` and seal-read conjunction admits a shmem memfd alone (`LXMEMFDC:202-210`, `:306`, `LXSHMEMC:2903`). Gate: the kind and unsealed rows |
| the sender's descriptor left open | 775 | | `E199`'s |
| a shared file the sender shrinks after the receiver maps it (`:313`) | 367, 400 | | `F_SEAL_SHRINK` read before the size; `pm-unsealed` otherwise. Gate: the unsealed row, the `SHRINK`-dropped mutant |
| a size read before the guarantee that holds it (`:314`) | 367 | | the order of question 2. Named: no single-threaded row interleaves the shrink |
| pages a sealed sender withdraws by punching a hole (`:315`) | 400 | S14 on hugetlbfs; on tmpfs a punched page refaults, and under strict overcommit dies of `SIGBUS` (FD-209) | **changed**: a write bit demanded, which refuses every punch on both file systems (`LXSHMEMC:3485`, `LXHUGETLBFSC:760`), and the `f_type` test kept for hugetlbfs's unread paths. Gate: the write-bit mutant |
| the mapped size chosen by the peer (`:316`) | 770 | | `n` is the receiver's argument; the peer's `st_size` is compared and never used as a length |
| a peer adding a seal after the hand-off to refuse a third party's map (`:317`) | 400 | | **changed**: a later write seal no longer refuses a reader, whose map is `PROT_READ`. The creator seals `SEAL` (23) all the same, fixing the word |
| a pool's memfd inherited across `exec` (`:318`) | 403 | PRB-230 | `MFD_CLOEXEC` in word 11 (question 7). Gate: ok's cloexec row |
| a peer-written offset driving a fatal bounds check (`:319`) | 617, 400 | | named and deferred: `memory-discipline/M15` (question 12) |

**Classes this shape adds.** Shard 7 carries none of them;
`docs/definitions/bug-classes.md` carries none.

| class | CWE | held by |
|---|---|---|
| a hole in a sealed pool refaulted by the receiver under strict overcommit, the receiver dying of `SIGBUS` | 400 | the receiver's own `fallocate` after the write seal and the size (`LXSHMEMC:3561-3573`, `:2399`), refused as `pm-err 28` where it cannot allocate. Gate: the sparse staged row and the receiver-`fallocate` mutant observe the allocation; strict overcommit itself is unstaged ("Parts no row reaches") |
| allocation verified by reading `st_blocks` or `SEEK_HOLE`, which a sender can make lie | 345 | not done: only the receiver's `fallocate` counts (P1, P2) |
| a receiver writing a pool it did not create, by store or by upgrading its map | 732, 284 | type: `PoolView` has no store crossing; the kernel: a writable map `EPERM` and `mprotect` `EACCES` under a write seal (`LXMEMFDC:375-382`, T3) |
| a reader's close zeroing the mapping, a store into `PROT_READ` | 843, 400 | type: `pool-close` takes `(Pool n)` alone, and `pool-view-close` is `nb-pool-unmap`, no zero loop. Gate: the `pool-close`-on-a-view fixture refused at check; the routing mutant dies of signal 11 |
| the receiver's own `fallocate` raising `SIGXFSZ`, `offset + len` past `i_size` under a small `RLIMIT_FSIZE` | 400 | the order of question 2: `SHRINK` read, then `st_size = n`, so `offset + len = n` never passes `i_size` (`LXSHMEMC:3512-3515`; the audit's probe). Gate: the size rows; the branch itself named in "Parts no row reaches" |
| a receiver made to allocate memory by a sparse foreign pool | 400 | named limit (question 16): at most `n`, the receiver's own; cgroup answers never `SIGBUS` |
| the creator's flag word refused or reshaped by `vm.memfd_noexec` | 1188 | `MFD_NOEXEC_SEAL` in word 11 (`LXMEMFDC:338-351`, `:476-477`); seal bits tested as bits. Gate: the `MFD_NOEXEC_SEAL`-dropped mutant |
| a `share-rw` pool's creator killed by its peer's punch, the refault under strict overcommit raising `SIGBUS` | 400 | named limit, forced: only a write seal stops a punch (`LXSHMEMC:3485`), and a write seal refuses the compositor's read-write map (`LXMEMFDC:375-376`, `WLSHMC:398-404`). The creator's own allocation covers creation, and no crossing of the tree punches. Unstaged ("Parts no row reaches, the kinds") |
| a pool handed to the peer of the other kind | 843 | type, where a def names the kind (the kind-by-type rows); otherwise at the peer: `pm-unsealed 35` (the `share-rw` row), `WL_SHM_ERROR_INVALID_FD` (`WLSHMC:400-404`). Question 23 |
| a kind claimed by a forged declaration, an extern redeclared to return the other kind | 686, 843 | at the peer as the row above, since the receiver re-reads the seals (the decision §2, P5); the extern table is `enforcement/N70`'s, as in the extern-type row of the first table |
| a holder changing a kind after creation: a write seal or `GROW` added to a `share-rw` pool, refusing the compositor's map or the resize | 400 | `SEAL` in both words (Q2: a later `FUTURE_WRITE` `EPERM`); `E298` closes the program's `fcntl`. Gate: the word-2 mutant |
| a `share-rw` pool's bytes changed by its peer between two reads by the creator | 367 | as the double-fetch row: one `nb-copy` per read into a fresh `Bytes`, decisions taken on the copy |

**Residue, not peer-reachable** (SN-02): a swap read error or a poisoned page
can still raise `SIGBUS`; a swap-in under memory pressure can call the OOM
killer, which chooses its victim by size, not by who mapped what; a kernel before 6.3 fails `pool-create` and `pool-create-rw` (question 17).

## 6. The mint packet

- **Elements:** **one.** The kind, the index, both creators, the porttype, the
  sums, the externs, the TAL functions, the manifest and table rows and the
  re-typed callers constrain each other: the receiver's bits are the bits
  `pool-create`'s word writes, `pool-create-rw`'s word is what the misroute row
  reads as `pm-unsealed 35`, both creators are one body, the index re-types the
  faces both creators return, the view's read is the pool's body at the pool's
  witness, and the gate's ok row exists only when both halves do. The decision
  places both kinds in this element (its §3, question 6).
- **Band:** `UNASSIGNED`. [[arcs/shrednet-arc]] reserves none
  (`docs/arcs/shrednet-arc.md:16-19`); `docs/decisions/decision-lane-split.md:60-61`
  takes the next free number. Measured 2026-11-18 in the working tree, the
  highest in the catalog and ledger is **E347** (`8f7b86f2`, the audit 2026-11-19).
- **Mechanics.** The row reads `designed` (`docs/arcs/shrednet-arc.md:172`);
  once the audit passes, `pack.py shrednet/SN4 --mint` writes the two rows
  below.
- **Catalog row** (beside `E122` at `docs/elements/catalog.md:452`, columns
  `| E# | Element | State / location | Reference (class) | Track |`):

  `| E<NN> | `pool-map`, one writer per pool, and the pool's kind in its type: `(porttype Pool (n I64) (k PoolShare))` over `(data PoolShare () (share-ro) (share-rw))`; `pool-create` makes `share-ro`, its memfd `MFD_CLOEXEC \| MFD_ALLOW_SEALING \| MFD_NOEXEC_SEAL`, `[0, n)` allocated, mapped, then sealed `SHRINK \| GROW \| FUTURE_WRITE \| SEAL`, so its creator is its one writer; `pool-create-rw` makes `share-rw` by the same body sealed `SHRINK \| SEAL`, the kind a compositor maps read-write and a resize can grow; `pool-write`, `pool-read` and `pool-close` generic in the kind. A held `Fd` mapped `PROT_READ` `MAP_SHARED` as a read-only `(PoolView n)` only when `fstatfs` reads `TMPFS_MAGIC`, `F_GET_SEALS` succeeds with `F_SEAL_SHRINK` and a write seal set, `fstat`'s `st_size` equals `n`, and the receiver's own `fallocate(fd, 0, 0, n)` succeeds, in that order; `PoolMapR` (`pm-r` seals, view and `Fd`; `pm-kind`; `pm-unsealed` seals; `pm-size` size; `pm-err` positive errno), the `Fd` returned on every arm; `pool-view-read` on `pool-read`'s body, `pool-view-close` an unmap with no zeroing | Not built: one pool kind and one creator, no read-only region, no map of a held descriptor, no seal read or add, no `fallocate`, `nb-pool-create` passes memfd flags 0. Design `docs/arcs/parts/shrednet-SN4.md`; decision `docs/decisions/decision-pool-seal-kind.md` | `memfd_create(2)`, `F_GET_SEALS(2const)`, `fallocate(2)`, `mmap(2)`, `fstatfs(2)`; libwayland `wl_shm` (`SPEC`) | SH |`

- **Ledger row** (`MEM · Memory & substrate floor`, beside `E122` at
  `docs/elements/ledger.md:184`, columns `| E# | Module | State | Title | Cites | Track |`):

  `| E<NN> | pool | design | `pool-map` and the pool's kind: `(data PoolShare () (share-ro) (share-rw))`, `(porttype Pool (n I64) (k PoolShare))`, `PoolR` and `PoolReadR` indexed, `pool-write`, `pool-read`, `pool-close` generic in `k`; `nb-pool-create`'s body becomes `nb-pool-make (n, word)` with memfd flags 11, `nb-sys-fallocate` after `ftruncate`, `nb-sys-add-seals` (72, command 1033, the word) after `mmap`; wrappers `nb-pool-create` (23, `share-ro`) and `nb-pool-create-rw` (3, `share-rw`); `(porttype PoolView (n I64))`, `PoolMapR` and `PoolViewReadR` in `pool.port`; `nb-pool-map` refuses `n <= 0`, then calls `nb-sys-fstatfs-type` (138), `nb-sys-get-seals` (72, command 1034), `nb-sys-fstat-size` (5, byte 48), `nb-sys-fallocate` (285, mode 0, offset 0), `nb-sys-mmap` (9, `PROT_READ`), testing the tmpfs magic, the seal read's `-22`, the `SHRINK` bit and the write bits as bits, `st_size = n` and the allocation, and assembles the five-arm sum via `ti-cona` with the `Fd` on every arm; `pool-view-read` routed to `nb-pool-read`, `pool-view-close` to `nb-pool-unmap`; four manifest rows, each helper bounding its fd; four `crossing-wraps` rows; the 18 caller files re-typed by kind; `E277`'s census at thirteen seats. Gate, one process: ok (seals 55, the view reads the creator's later write, close leaves the pool intact, cloexec, `st_blocks` before and after the map), staged creators from scratch `lib/`s (sealed 17, 7, 18; sparse, the receiver's allocation observed), size, kind by `f_type` and by the seal read, unsealed (`/dev/shm`), not writable (`pm-err 9`), `pool-write` and `pool-close` on a view refused at check; the kinds (`share-ro` refuses a read-write map and a grow; `share-rw` takes both, refuses a shrink, takes a peer's write, and `pool-map` answers `pm-unsealed 35`), each kind refused at the other's seat at check, seat `c13`; creator, receiver and kind mutants | →`shrednet/SN4` | SH |`

- **Size.** Five `lib/` and tool files, a sixth where `E267` lands first, 17
  caller files beyond `pool.port`, `E277`'s three, the gate's fixtures and one
  generated doc; the fixpoint dominating.

  | file | change | lines | basis |
  |---|---|---|---|
  | `lib/ports/pool.port` | `PoolShare`; the index on `Pool`, `PoolR`, `PoolReadR`; `pool-create` re-typed and `pool-create-rw` added; `pool-write`, `pool-read`, `pool-close` gain `(0 k PoolShare)`; `PoolView`, `PoolMapR`, `PoolViewReadR` and three externs after `pool-close` (`:31`), with comments stating the kinds, the tags, the order of the tests and the one-writer rule; the header (`:1-8`) names both kinds, the view and the seals | about 45 | `PoolR` and `PoolReadR` with their comments are 7 lines (`:15-19`); the kind and its two creators about 12 |
  | `lib/lowering/tal/sys.chiral` | `nb-sys-get-seals-t`, `nb-sys-add-seals-t` (its word an argument), `nb-sys-fstat-size-t`, `nb-sys-fallocate-t`, `nb-pool-map-t`, `nb-pool-unmap-t`; `nb-pool-create-t`'s body moved to `nb-pool-make-t` with the flag constant and two guarded calls; the wrappers `nb-pool-create-t` and `nb-pool-create-rw-t`; eight `sys-lib` entries (`:2917-2921` at HEAD) | about 210 | a helper with the fd bound is about 12 (`E298`'s `nb-sys-fcntl`, SPEC `:242-265`, is 24 for two commands); `nb-sys-fstat-ino` is 11 (`:697-707`); `nb-pool-close` is 13 (`:1288-1300`); the map body is `nb-pool-create`'s 52 lines (`:1173-1224`) with four more tests; each guarded call in the creator about 8; each wrapper about 8 |
  | `lib/lowering/tal/target-linux.manifest` | `nb-sys-get-seals -> 72`, `nb-sys-add-seals -> 72`, `nb-sys-fstat-size -> 5`, `nb-sys-fallocate -> 285` | 4 | `nb-sys-fstat-ino -> 5` beside `nb-sys-fcntl -> 72` is the precedent for a second name on one number (`:25`, `:70`) |
  | `lib/lowering/tal/crossing-wraps.chiral` | `(pair "pool-create-rw" "nb-pool-create-rw")`, `(pair "pool-map" "nb-pool-map")`, `(pair "pool-view-read" "nb-pool-read")`, `(pair "pool-view-close" "nb-pool-unmap")` after `pool-close` (`:62`) | 4 | the shared-wrapper rows `:51-53` |
  | `tools/syscall-map/syscall-map.py`, and `docs/definitions/syscall-map.md` regenerated with `--md` | `"pool-map": ["fstatfs", "fcntl", "fstat", "fallocate", "mmap"]`, `"pool-view-read": []`, `"pool-view-close": ["munmap"]`, `"pool-create-rw"` as `"pool-create"`; `"pool-create"` gains `"fallocate"` and `"fcntl"` (`:146`) | 4, and the generated doc | `E199`'s and `E339`'s entry edits |
  | the 18 caller files of §2 less `pool.port`: `lib/memory/mem-linear.chiral`, `mem-region.chiral`, `lib/protocol/grid.chiral`, six under `prog/demo/`, two under `prog/scriba/samples/`, `tools/bench/neuron-loop.sh`, four under `tools/test/samples/`, `e277/r06_c4.chiral` | each type site and each erased bound gains the kind, placed by question 24; `wl-client.chiral:200` calls `pool-create-rw` | about 75 lines touched, 77 sites | §2's census: 38 type sites, 6 of them `pool.port`'s, and 45 calls |
  | `E277`: `prog/gate-dep-seat.chiral`, `tools/test/samples/e277/c13.chiral`, `tools/test/dep-seat.sh` | a C13 row (`:258`), its seat in the seat map (`:452`) and the census string (`:471`), the header's seat list (`:41-43`); the fixture; `C13:c13` in the row list (`:62`) | about 16 | `c11.chiral` is 12 lines; C11's three lines in the judge |
  | gate | fixtures under `tools/test/samples/e<NN>/`, four check-refusal fixtures, judge `prog/gate-pool-map.chiral`, front end `tools/test/pool-map.sh` holding the `/proc` reads and acts and building the four staged creators' compilers, one `run_phase` line in `tools/test/run-tests.sh` at the next free phase | about 740 | the audited estimate of 620 (`SN3`'s gate is 520 with a mutant sender, `docs/arcs/parts/shrednet-SN3.md:399`), plus two kind fixtures with one `/proc` block each, two check refusals and six kind mutants |
  | `lib/lowering/upper/lower.chiral`, only where `E267` lands first | `(thr-row "pool-view-read" "PoolViewReadR" "pvr-r" (tt-bytes) 1 0)` in `thr-rows` | 1 | `E267`'s one row (SPEC `:231-234`) |

  `sys.chiral`, the manifest, the table, `pool.port`, `mem-linear` and
  `mem-region` sit in `prog/compiler.prog`'s closure where the compiler
  imports them, so the build rule runs: generations from one blob until two
  consecutive agree, each through `tools/contain/contain.sh`, a stop at `C4`.
  One lib-touching build in flight at a time.

  **Build order.** No dependency on `E199` or `E339`: the gate maps a pool's own
  descriptor. Shared text, rebased by whichever lands second: with `E298`, the
  `sys-lib` run, its reach row's key count (`R`'s want, SPEC `:479`), which this
  element raises by four (`pool-create-rw`, `pool-map`, `pool-view-read`,
  `pool-view-close`), and its admission table (`:393-402`), which must admit
  the key `pool-view-close` for `munmap` 11 argument 0 from the view's own
  witness, as it admits `pool-close`, and its pointer-position table (SPEC
  `:388-392`), which must list `fallocate` 285 with no pointer seat: a number
  absent from that table counts every argument as a pointer, so `n` at
  `fallocate`'s length seat would refuse both `pool-map` and both creators. The
  seal word reaches `fcntl` 72 argument 2, a pointer position in that table,
  from a `ti-const` in each wrapper and never from a key's parameter, so neither
  creator key needs admitting; the SPEC confirms it against `R`'s run.
  With `E267`, more than neighbouring text: it makes `nb-pool-read` return the
  `Bytes` alone and has the lowering build `PoolReadR` from a one-row
  threaded-result table keyed by the crossing's name (SPEC `:229-247`), so a
  second key on `nb-pool-read` needs its own row. Whichever lands second adds
  `pool-view-read`'s row (size table); without it the view's read returns a
  bare `Bytes` word where the program reads a `PoolViewReadR` cell, and ok's
  `pool-view-read` row reddens. The index is erased, so `pool-read`'s own row
  is unchanged. With `E199` and `E339`, `syscall-map.py`'s hand map and their
  SPEC fixtures' pool calls, which gain `share-ro` (question 24). A build on an
  older base is re-run on HEAD before it lands.

- **Related:** [[arcs/shrednet-arc]] requirement 1; `shrednet/SN3` (`E339`),
  `SN5`, `SN7`, `SN10`, `SN41`; `substrate-floor/SU10` (`E122`), `SU11` (`E120`);
  `memory-discipline/M15`, `M16` (`E298`); `E267`; `E277`;
  `lowering-and-emit/LE41` (`E300`); `sys-face/SF5`, `SF12`;
  `concurrency/CC4`; `native-window/W3`, `W5` (`E199`);
  `docs/decisions/decision-pool-seal-kind.md`; [[banks/attack-position]]
  Shard 7; [[banks/memory]]; [[banks/port]].

**Owed by the orchestrator, none of it this run's:**

- the owed research above, to one `FD` row;
- Shard 7's rows at `docs/banks/attack-position.md:250` and `:313-319` restated
  against this design (`:315` and `:317` changed), its double-fetch row (`:237`)
  pointed here, and the twelve added classes to Shard 7 and
  `docs/definitions/bug-classes.md`;
- `SN41`'s naming table (`docs/arcs/parts/shrednet-SN41.md:259-260`) gaining
  question 14's and question 20's names, and its question 7 citations into this
  file (`:270`), which name lines of `f9d03cf0`; `pool-create-sealed` is now a
  rejected shape's name (Shape D);
- the roster rows restated for the kinds: `SN4` (`docs/arcs/shrednet-arc.md:172`)
  naming `pool-create-rw` and `(Pool n k)`, `SN7` (`:175`) its bus over
  `(Pool n share-ro)`; `native-window/W3` and `W5`
  (`docs/arcs/native-window-arc.md:55`, `:57`) naming `share-rw`;
  `concurrency/CC4` (`docs/arcs/concurrency-arc.md:151`) its index joining `k`;
- `E342`'s SPEC cites this file at `:306` and `:520-523`
  (`docs/elements/specs/E342-shrednet-name-check-every-name-SPEC.md:55`, `:72`,
  `:300`), lines of `1b548795`.

Done since the design was written, measured by the audit 2026-11-18:
`memory-discipline/M15` names `pool-view-read` beside `pool-read`
(`docs/arcs/memory-discipline-arc.md:238`), and the roster rows `SN5` and `SN7`
read one writer per pool (`docs/arcs/shrednet-arc.md:173`, `:175`).

⚑ *2026-11-18: re-run from `open` after revisit SN-02 (`records/shrednet.md:26`),
which reopened the previous design on FD-209 (`records/findings.md:6132`).
Citations into this file by line from before the re-run (`records/shrednet.md:31`,
`records/findings.md:6135`, `docs/arcs/parts/shrednet-SN41.md:270`) name lines
of `f9d03cf0`.*

⚑ *2026-11-18: §4 to §6 re-run from `docs/decisions/decision-pool-seal-kind.md`
(question 19 dissolved to (c)); status back to `draft` for re-audit. Lines 1
to 320 keep their count, so the decision's `:318` still names Shape D's line;
the lines after it moved. The audit's date, written 2026-11-19 here, is
corrected to 2026-11-18, its commit's date (`954c2f44`).*

## The audit, 2026-11-19: BLOCKED, the pool's kind does not load

DESIGN level, re-run on the re-drawn §4 to §6. The named risk (question 20) was
settled first, by probe on the promoted binary: `bin/chirality-bin` at HEAD
`4ee08fba`, `6b355a06`, 2,122,104 B (`25b0c242`), over `lib/` and `prog/`
extracted from that commit with only `lib/ports/pool.port` edited, each run
through `bin/chirality` under `tools/contain/contain.sh`. **Measured, unpinned.**

| # | `pool.port` carries | the program | result |
|---|---|---|---|
| A0 | HEAD's text | `pool-create 4096`, write, read, close, `fd-close` | exit 42 |
| A1 | §4 K1's face verbatim | A0 at `share-ro`; a def generic in `(0 k PoolShare)`; a holder at `(Pool 4096 share-ro)`; each kind at the other's seat; the pool dropped | every one `load: unknown name PoolShare` |
| A2 | HEAD's, the porttype `(Pool (n I64) (k Bool))` | A0 | `load: unknown name Bool` |
| A3 | HEAD's plus K2's `(porttype PoolRw (n I64))` | A0; a def at `(PoolRw 4096)`; a `(Pool 4096)` handed to it; a `PoolRw` dropped | exit 42; loads; `load: type mismatch`; `load: linear binder usage mismatch`. The `pool-rw-*` crossings have no row in this binary, so their lowering is unprobed |
| A4 | the kind as an `I64` code, `(k I64)`, `pool-create` at 0 | A1's programs with `0` and `1` | exit 42; a code-1 seat handed a code-0 pool `load: type mismatch` |
| A5 | `(porttype ShareRo)`, then `(porttype Pool (n I64) (k Type))` | A0 | `load: unknown name Type` |

The cause is the loader's order, not the module: `load-source` installs every
porttype in the blob first and the data group after (`lib/surface/parse.chiral:1551-1555`,
whose reason is `:1496`, data may name a porttype), and `load-source-batched` does the
same (`lib/module/load-batch.chiral:103`). An indexed porttype's parameters are
elaborated in that first phase (`parse.chiral:801-810`), where no `data` name
resolves, so A2's prelude kind fails as A1's own kind does.

**What the kernel admits.** K2, a second `I64`-indexed porttype: it loads, stays
linear, and refuses the other porttype at its seat (A3). An `I64` code at a
second index loads, lowers and refuses a mismatched code (A4), but any integer
names a kind no creator makes, so it is no closed kind and not a proper carrier.
A `Type`-kinded phantom index is refused (A5). K1 and K3 need a loader element
first: a porttype whose parameter kinds name a `data` installed after that
`data`, porttype names registered ahead of the group so `PoolR`'s field still
resolves. That is a surface change with its own gate, outside this row.

**Back to design.** The re-run chooses between K2 now and K1 behind that loader
element, which the session homes. The decision left the form open (its §6), so
this is a design call, not an author call. Question 25 (`CC4` on one porttype)
and the "K1 over K2" reasons in §5 hold only on the second branch.

**What holds, whichever form is chosen:**

- **The receiver half**, unchanged from the previous audit.
- **`share-rw`'s word 3, `SHRINK | SEAL`.** libwayland maps `PROT_READ|PROT_WRITE`
  `MAP_SHARED` (`WLSHMC:398-400`) and refuses a shrinking resize itself
  (`WLSHMC:331-335`), so `SHRINK` costs it nothing and `GROW` clear serves its
  resize (`:326-347`). Smithay at `7ff0ede4`, fetched again by this audit
  (`src/wayland/shm/pool.rs`, 368 lines, sha256
  `b66f4cff73ce3520bb338fc5194f025263c38b454078df377a4f905410d54153`, still
  unpinned), maps `READ | WRITE` `SHARED` (`:259-271`) and keeps a `SIGBUS` guard
  (`:295-331`). So no write bit is right for both. For the creator, `SEAL` fixes
  the kind (Q2), and a peer's punch under strict overcommit is the named limit
  the position table already carries.
- **`E298`.** The four new keys, `pool-view-close`'s `munmap` admission and
  `fallocate` 285 in the position table are complete for K1. The seal word is a
  `ti-const` in each wrapper, so no creator key needs admitting. K2's extra keys
  are the ones §4 K2 already lists.
- **`E277`.** Complete: C13, its seat-map line, the census string, the header and
  the row list. The census def is named `gds-twelve` (`prog/gate-dep-seat.chiral:471`),
  so the SPEC renames it once it holds thirteen.
- **The callers.** All of them are placed once these fixes are in.

**Fixes made in place, no line moved:** status `blocked`; §2's indexed-porttype
row now reports the measurement; question 20 is blocked; question 24's
`gate-default-arm` row named a judge's label, and now names the caller it
labels, `e269_reject_wildcard_arm_drops_pool.prog:5`, beside `e277/c11.chiral:11`;
question 24's window row adds the two profiles' frozen port lists, which have to
name `pool-create-rw`; §6's highest element is E347.
