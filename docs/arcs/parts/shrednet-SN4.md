---
row: shrednet/SN4
arc: shrednet
title: "`pool-map`, one writer per pool: a received descriptor mapped `PROT_READ` `MAP_SHARED` as a read-only `(PoolView n)` only when it names a tmpfs memfd sealed against shrinking and against writes, whose size is `n`, and whose `[0, n)` the receiver's own `fallocate` has allocated; the pool's kind carried by its porttype: `pool-create` makes the `(Pool n)` a receiver maps, allocated, mapped and sealed against writes, and `pool-rw-create` the `(PoolRw n)` a compositor maps read-write"
kind: port
origin: new
req: 1
status: audited
updated: 2026-11-19
---

# shrednet/SN4: `pool-map`

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

This file was rewritten in place by hand from record SN-02 (`records/shrednet.md:26-33`) and FD-209
(`records/findings.md:6132`); Shape A of `f9d03cf0`, a writable `(Pool n)`, fell by SN-02. §4 to §6 were
re-run 2026-11-18 from `docs/decisions/decision-pool-seal-kind.md`, and again 2026-11-19 on the audit's
probes A0 to A5 (end of file), K2 taken. `pack.py --start` was not run (`docs/arcs/shrednet-arc.md:172`).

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
`8e06ce12`, the porttype's form and the window path re-measured 2026-11-19 at HEAD `fca4c3f8`, unless a line dates itself otherwise; lines into `sys.chiral`, the manifest, `crossing-wraps.chiral` and `sock.port` re-measured by the audit at HEAD `bd99aa28`, after `E338` landed (`c0cdbb64`).

**Banks.** [[banks/memory]] carries `(Pool n)` as space with its capacity in the
type (`docs/banks/memory.md:45`). [[banks/port]] Shard 8 holds the socket
registry the descriptor arrives through. [[banks/capability]] carries the
fd-passing crossing as the cross-node half of moving authority
(`docs/banks/capability.md:216`). [[banks/attack-position]] Shard 7
(`docs/banks/attack-position.md:224-258`) is the position this primitive
occupies; its double-fetch row names `pool-create`'s `MAP_SHARED` mapping as an
open shared-memory crossing (`:237`), its kind row names this row (`:250`), and
seven rows the previous design found sit at `:313-319`, written against the
fallen shape. No bank names memfd sealing; the concept is one crossing's check
and the region bank holds the region, so no new bank is owed.

| what exists | where | rung |
|---|---|---|
| the region: `(porttype Pool (n I64))`, `PoolR` carrying the pool and its memfd as two linear fields, `PoolReadR` the read's pair | `lib/ports/pool.port:13`, `:15`, `:19` | IMPLEMENTED (`substrate-floor/SU10`, `E122`) |
| the four crossings, the bound erased on three | `lib/ports/pool.port:26-31`; rows `lib/lowering/tal/crossing-wraps.chiral:61-64` | IMPLEMENTED (`SU10`, `SU11`, `E122`, `E120`; `docs/arcs/substrate-floor-arc.md:194-195`) |
| several crossings sharing one wrapper: `sock-close`, `lsock-close`, `fd-close` all route to `nb-sys-close` | `lib/lowering/tal/crossing-wraps.chiral:15-16`, `:53-55` | BUILT (`E107`, `E261`) |
| `nb-pool-create`: `memfd_create` with **flags 0**, `ftruncate(n)`, `mmap(0, n, PROT_READ\|PROT_WRITE, MAP_SHARED, fd, 0)`, a 16-byte `[base\|size]` witness cell, `size <= 0` and every syscall failure to `nb-arena-fail` | `lib/lowering/tal/sys.chiral:1329-1380`, the flags at `:1339` | BUILT |
| the bounded copies: `nb-pool-write` and `nb-pool-read`, each one `nb-copy` between the mapping and a fresh or caller cell, reading base and size out of the witness | `lib/lowering/tal/sys.chiral:1385-1414`, `:1419` | BUILT; the length and wrap checks are PRB-180 and PRB-181 (`records/lenses/problems.md:2495`, `:2509`), owned by `E267` (`docs/elements/ledger.md:520`, `design`) |
| `nb-pool-close`: zeroes `[base, base+n)` byte by byte through `nb-pool-zero`, then `munmap` | `lib/lowering/tal/sys.chiral:1424-1438`, `:1444-1456` | BUILT |
| the floor helpers this body composes: `nb-sys-memfd` (319), `nb-sys-ftruncate` (77), `nb-sys-mmap` (9), `nb-sys-munmap` (11), `nb-sys-fstat-ino` (5, `st_ino` at byte 8 of a fresh 144-byte cell), `nb-sys-fstatfs-type` (138, `f_type` at byte 0 of a fresh 120-byte cell) | `lib/lowering/tal/sys.chiral:75-83`, `:88-91`, `:99-102`, `:106-109`, `:697-707`, `:711-721`; manifest `lib/lowering/tal/target-linux.manifest:27`, `:29`, `:41`, `:44`, `:73`, `:74` | BUILT (`E28`, `E257`) |
| the program-level `fcntl`, raw integers in and out | `lib/ports/fd.port:36`; row `crossing-wraps.chiral:56`; body `sys.chiral:214-217` | BUILT (`E121`) |
| `E298`'s closed command table at `nb-sys-fcntl`: `F_GETFD` and `F_SETFD` alone, every other command `-22` with no syscall, the fd bounded to `[0, 2147483647]` | `docs/elements/specs/E298-cell-kernel-writes-region-buffer-SPEC.md:46-48`, `:112` | SPEC audited (`:6`), unbuilt |
| `E298`'s reach rule: a key passes when every parameter it hands to a kernel pointer seat is in a closed table; `pool-write` and `pool-close` alone admitted for the `Pool`'s own mapping (`ti-bput`, `munmap` argument 0), by key, so a second key routed to an admitted routine is refused | the same SPEC `:393-402` | SPEC audited, unbuilt |
| the descriptor's arrival: `sock-recv-fd`, `MSG_CMSG_CLOEXEC` on every receive, one `Fd` per message, its kind unchecked | `docs/arcs/parts/shrednet-SN3.md:184-226`, question 11 at `:325`; `E339`, `docs/elements/catalog.md:770` | SPEC |
| the descriptor's departure: `sock-send-fd` | `lib/ports/sock.port:73`; `E199` | SEEDED |
| a handle from an integer: `adopt-fd` | `lib/ports/fd.port:32` | BUILT |
| close-on-exec at memfd: both memfd callers pass flags 0, PRB-230. `sys-face/SF5`'s §2 row reads `MFD_CLOEXEC` on memfd again at `bd99aa28`: the correction `b0e7c11e` made was overwritten by `25b0c242` | `sys.chiral:279`, `:1339`; `records/lenses/problems.md:3011-3023`; `docs/arcs/parts/sys-face-SF5.md:67` | open, `pool-create`'s half owned here |
| a map of a received descriptor, a seal read or add, an `fallocate` | `grep -rn 'pool-map\|F_GET_SEALS\|F_SEAL\|MFD_ALLOW_SEALING\|fallocate\|PoolView\|pool-view' lib/ prog/ tools/` returns nothing | none |
| the pool's kind, settled: each pool's seal set chosen at creation and carried in its type; the kind a shrednet receiver maps sealed 23 after the creator's map, SN-02's order; the kind a compositor maps neither write bit nor `GROW`. Probes Q1 to Q4, C1, C2: a writable map made before a later seal keeps writing; `SHRINK\|SEAL` reads 35, takes a read-write shared map and a grow, and refuses a later `FUTURE_WRITE` | `docs/decisions/decision-pool-seal-kind.md` §1, §5, §7; `records/author-calls.md:794` | settled 2026-11-18, adversarial check holds; the form, the window kind's word, the `Fd` and the callers left here (its §6) |
| an indexed porttype: an empty `data` of its parameters, marked linear (`lib/surface/parse.chiral:801-810`), installed in phase 1 before the data group (`:1496`, `:1551-1555`; `lib/module/load-batch.chiral:103`), so a parameter's kind can name no `data`; a constructor of a kind at a `data` index lowering and running in a signature and as an erased argument (`docs/arcs/parts/shrednet-SN1.md` §2 V1, V4) | as cited; the audit's probes A0 to A5 (end of file) | BUILT for `data`; at a porttype a data kind is refused, `load: unknown name PoolShare` (A1), and a prelude one, `unknown name Bool` (A2); a second `I64`-indexed porttype beside `Pool` loads, stays linear and is refused at `Pool`'s seat (A3) |
| a typestate on `Pool` rostered: lent at commit, writable after release; its design question "a typestate index on `Pool` or a separate lent porttype" | `docs/arcs/concurrency-arc.md:151` (`concurrency/CC4`); its motivating caller, `prog/demo/wl-client.chiral:52`, is the window path | open |
| the pool's callers, at HEAD `8e06ce12`: `pool-create` at `prog/demo/wl-client.chiral:200`, its `Fd` sent to a compositor (`:201-202`) and its pool held by `tomodachi.chiral:19`, `node-render.chiral:13`, `sprites.chiral:66`; at `grid-new` (`lib/protocol/grid.chiral:157`), the `Fd` closed at once (`:159`), so its pool reaches no peer; at `tools/bench/neuron-loop.sh:43`, `tools/test/samples/e120_pool_roundtrip.prog:23`, `prog/gate-default-arm.chiral:143`; unbuilt, `E199`'s fixtures (SPEC `:227`, `:247`, `:260`) and `E339`'s (SPEC `:194`, `:227`, `:238`). 38 sites name `(Pool`, `(PoolR` or `(PoolReadR` and 45 calls pass the bound to `pool-write`, `pool-read`, `pool-close`, `mem-put`, `mem-put-checked`, `mem-drop` or `region-open`, over 18 files: `pool.port`, `lib/memory/mem-linear.chiral`, `mem-region.chiral`, `lib/protocol/grid.chiral`, six under `prog/demo/`, two under `prog/scriba/samples/`, `tools/bench/neuron-loop.sh`, three `e170_` samples, `e120_pool_roundtrip.prog`, `e277/r06_c4.chiral`. `E277`'s census counts twelve dependent `w` seats, `pool-create`'s `n` its C11 | `git grep` at `8e06ce12`, comments and `_wip/` excluded; `prog/gate-dep-seat.chiral:45-49`, `:67-70`, `:452`, `:471`; `tools/test/dep-seat.sh:62`. The window path alone, 2026-11-19 at `fca4c3f8`, comments excluded: six files under `prog/demo/`, 22 type sites naming `(Pool` or `(PoolR` (`wl-client` 5, `tomodachi` 5, `node-render` 4, `sprites` 4, `profile-tomodachi` 2, `profile-node-render` 2), 23 crossing names (`pool-close` 17, `pool-create` 3, `pool-write` 3, no `pool-read`), one `pool-r` pattern (`wl-client.chiral:201`); no `mem-` call reaches a window pool | BUILT callers; the SPEC fixtures unbuilt |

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
   `sys.chiral:1385-1414`, `:1424-1456`). A store into a `PROT_READ` map is the
   receiver killing itself, so a received map cannot be a `(Pool n)`.
2. **No face.** No map of a held descriptor and no result sum for one
   (`pool.port:13-31`).
3. **No body.** Nothing reads a descriptor's seals, its file system's magic or
   its size, nothing allocates a file, and nothing maps a descriptor the program
   did not create.
4. **No route, no permits.** `crossing-wraps.chiral` has no `pool-map` row
   (`:61-64`), and the manifest has no row for a seal read, a seal add, an
   `fstat` that answers the size, or `fallocate` (`target-linux.manifest:25`,
   `:73`).
5. **No pool the tree makes can pass the check, and one kind is all it makes.** `nb-pool-create`
   passes flags 0 (`sys.chiral:1339`), so at `vm.memfd_noexec = 0` every pool is born `F_SEAL_SEAL`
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
  (`sys.chiral:1365-1372`), so the view's read is `nb-pool-read` itself, routed
  by a second crossing row as `fd-close` shares `nb-sys-close`
  (`crossing-wraps.chiral:53-55`). `pvr-r` is `pr-r`'s layout, tag 0, the copy
  then the region. The body loads base and size from the cell and stores only
  into the `Bytes` it allocates, the mapping being `nb-copy`'s source
  (`sys.chiral:1419`), so a `PROT_READ` map is all it needs. `E267`'s length
  and wrap checks on `nb-pool-read` reach the view unchanged; `E267`'s
  threaded-result table needs a row of the view's own (§6, build order).
- **Close.** `nb-pool-unmap (cell)`: base and size from the witness, then
  `nb-sys-munmap`. It zeroes nothing: `nb-pool-close`'s zero loop is a store into
  the mapping, a fault on a `PROT_READ` view and a write over the creator's bytes.
- **Receiver body**, `nb-pool-map (n, fd)`, issuing no `ti-sys` of its own; each
  syscall is a `ti-call` to a one-number helper, the E127 rule `nb-pool-create`
  follows (`sys.chiral:1314-1317`):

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
  `ti-const 1033` and the word, a constant in each creator wrapper (§4, K2); `nb-sys-fstat-size (fd)`,
  `nb-sys-fstat-ino`'s body reading byte 48 (S9, `LXSTATH:93`);
  `nb-sys-fallocate (fd, n)`, `ti-sys 285` at `ti-const 0` mode and
  `ti-const 0` offset with `n` at the length seat (`LXSYSTBL64:297`).
  `nb-sys-fstatfs-type` and `nb-sys-mmap` are reused as built.
- **Creator**, for `pool-create`'s kind, the one a receiver maps: the memfd's flag word goes
  from 0 to 11, `MFD_CLOEXEC | MFD_ALLOW_SEALING | MFD_NOEXEC_SEAL`; after `ftruncate(n)` the
  body calls `nb-sys-fallocate fd n`; after `mmap` it calls `nb-sys-add-seals` at 23. Each
  failure takes the `nb-arena-fail` path its other syscalls take
  (`sys.chiral:1347-1352`). The order is forced: the seal follows the map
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
- **Costs.** An access index is a `data` kind at a porttype, which does not load (A1, A2, end of
  file); an `I64` code there names no closed set (A4). Under K2 the view is one more porttype beside
  `Pool` and `PoolRw`, which is Shape A: one porttype line and three externs, no site re-typed.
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
  K2's `pool-rw-create`, its kind its porttype; the kept flags-0 creator does not.

### The pool's kind

The decision fixes what each kind is (its §5): the kind a shrednet receiver
maps carries 23, written after the creator's map, SN-02's order; the kind a
compositor maps carries neither write bit and no `GROW`. It leaves the form
open (its §6). Three facts bound every shape. Both kinds take one body but for
the seal word. `PoolR`'s `Fd` is a plain linear field (`pool.port:15`) that
`sock-send-fd`, `fd-close` and `adopt-fd` take whatever file it names
(`lib/ports/sock.port:73`, `lib/ports/fd.port:22`, `:32`). And a porttype's
index can name no `data`: porttypes install before the data group
(`lib/surface/parse.chiral:1551-1555`, its reason `:1496`;
`lib/module/load-batch.chiral:103`), measured by the audit's A0 to A5 (end of
file).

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

  The face the audit probed verbatim (A1).

- **Does not load.** Every program over that face answers `load: unknown name
  PoolShare`, and a prelude kind, `(k Bool)`, `unknown name Bool` (A1, A2): an
  indexed porttype's parameters are elaborated in the loader's first phase
  (`parse.chiral:801-810`), where no `data` name resolves. A `Type`-kinded
  phantom is refused (A5). An `I64` code at the index loads, lowers and refuses
  a mismatched code (A4), but any integer names a kind no creator makes, so it
  carries no closed kind.
- **Costs, were it loadable.** A loader element first, a porttype whose
  parameter kinds name a `data` installed after that `data`; then one kind, one
  index on the porttype and its two sums, one extern, one crossing row, and a
  token at every site that names the type or passes the bound: §2's 38 type
  sites and 45 calls over 18 files.
- **Forbids.** A def naming one kind refuses the other at check.

#### Shape K2: a second porttype

- **Face**, in `lib/ports/pool.port` after `pool-close` (`:31`), ahead of
  Shape A's view:

  ```
  ; the kind a compositor maps read-write: sealed SHRINK|SEAL, no write bit, GROW clear
  (porttype PoolRw (n I64))
  (data PoolRwR ((n I64)) (pool-rw-r (1 pool (PoolRw n)) (1 fd Fd)))
  (data PoolRwReadR ((n I64)) (prwr-r (bs Bytes) (1 p (PoolRw n))))
  (extern pool-rw-create (=> (w n I64) (PoolRwR n)))
  (extern pool-rw-write (-> (0 n I64) (=> (1 p (PoolRw n)) I64 Bytes (PoolRw n))))
  (extern pool-rw-read  (-> (0 n I64) (=> (1 p (PoolRw n)) I64 I64 (PoolRwReadR n))))
  (extern pool-rw-close (-> (0 n I64) (=> (1 p (PoolRw n)) Unit)))
  ```

  `Pool`, `PoolR`, `PoolReadR` and their four externs keep their text
  (`pool.port:13-31`), and `pool-create` makes the kind a receiver maps. Each
  new sum is one constructor at tag 0, `PoolR`'s and `PoolReadR`'s layouts field
  for field, so the built bodies build them unchanged.
- **Body.** `nb-pool-create`'s body becomes `nb-pool-make (n, word)`, the seal
  word handed to `nb-sys-add-seals (fd, word)`. Two wrappers, each one
  `ti-const` and one `ti-call`: `nb-pool-create` at 23 and `nb-pool-rw-create`
  at 3, `SHRINK | SEAL`. Both keep flag word 11, the allocation and the order,
  so the window kind is allocated at creation too: libwayland skips its
  `SIGBUS` trap for a pool sealed `SHRINK` (`WLSHMC:386-387`, `:736-737`), and a
  hole would kill the compositor under strict overcommit (`LXSHMEMC:198-199`;
  the decision §6). `SEAL` in both words fixes each kind for the file's life:
  no holder adds a seal afterward (Q2, a later `FUTURE_WRITE` `EPERM`).
  `pool-rw-write`, `pool-rw-read` and `pool-rw-close` are routed to
  `nb-pool-write`, `nb-pool-read` and `nb-pool-close`, whose witness cell is
  one layout for both kinds. Three porttypes already route to one body this
  way: `sock-close` on `Sock`, `lsock-close` on `LSock` and `fd-close` on `Fd`
  (`lib/ports/sock.port:75`, `:71`, `lib/ports/fd.port:22`;
  `crossing-wraps.chiral:53-55`).
- **Measured**, the audit's A3 and B0 to B8 (end of file): K2's face beside
  `Pool` loads on `efb42830`; a `Pool` at a `PoolRw` seat and a `PoolRw` at a
  `Pool` seat are each `load: type mismatch`, as are `pool-write` on a `PoolRw`
  and `pool-rw-write` on a `Pool`; a dropped `PoolRw` is refused. Given rows
  routed to the built bodies in a compiler built from `efb42830`, the four
  `pool-rw-*` keys lower and a program over both kinds runs to its value (B8).
- **Costs.** One porttype, two sums, four externs, four crossing rows, one
  wrapper of about 8 lines. Of §2's census only the window path changes, six
  files under `prog/demo/`: 22 type sites renamed, 23 crossing names moved to
  the `pool-rw-` family, one `pool-r` pattern (§2, measured 2026-11-19). `lib/`,
  the samples, the bench and `E199`'s and `E339`'s fixtures keep `(Pool n)` and
  `pool-create`. Four more crossing keys than K1, so the tables keyed by
  crossing name grow: `E298`'s admission, by key, must admit `pool-rw-write`
  and `pool-rw-close` for the mapping beside `pool-write` and `pool-close`;
  `E267`'s threaded-result table needs a row for `pool-rw-read`; `E277`'s
  census gains `pool-rw-create`'s `n`. A def over both kinds is written once
  per porttype. None exists today: no `mem-` call reaches a window pool, and
  the window path calls `pool-write` and `pool-close` itself (§2).
- **Forbids.** What K1 would: a seat naming one porttype refuses the other at
  check (A3), so `SN7`'s bus over `(Pool n)` and `native-window/W3`'s resize
  over `(PoolRw n)` each refuse the other kind, and a write crossing refuses
  the wrong kind (`pool-write` on a `PoolRw`, `pool-rw-write` on a `Pool`). Not
  a misrouted `Fd`, which fails closed at the peer (question 23).

#### Shape K3: K1 with one creator taking the kind

- **Form.** `(extern pool-create (=> (w k PoolShare) (w n I64) (PoolR n k)))`,
  the body reading the kind at run time and choosing the word.
- **Does not load**, for K1's reason: `(PoolR n k)` is K1's index.
- **Costs.** Beyond K1's loader element, the seal word becomes a value the
  wrapper decodes from a constructor at run time, where K1 and K2 have a
  constant in each wrapper, so one mutated branch seals any word; every built
  call of `pool-create` gains an argument.
- **Forbids.** What K1 forbids. systemd chooses the seal set by which
  constructor runs (`SDMEMFDUTIL:37`, `:126-147`), the structure of K1 and K2.

The tree does not settle either axis: no read-only region exists, the sender's
flag word is measured wrong for the purpose (delta item 5), the decision
leaves the kind's form open (its §6), and A3 and B0 to B8 measure K2's typing
and its routed keys' lowering, the creators' words unbuilt. This row takes a SPEC.

## 5. The call

- **Chosen: Shape A with K2.** SN-02's seal set and order for `pool-create`'s
  kind, a region type that carries no write, the read body shared under the
  precedent that already routes four crossings to one wrapper, and the pool's
  kind its porttype, fixed by which creator ran. Shape B types a store the map
  forbids; Shape C's access index is a `data` kind at a porttype, which does
  not load; Shape D keeps two kinds a reader cannot tell apart. K2 is the form
  of the kind the kernel enforces today: it loads, stays linear, and refuses
  the other porttype at its seat (A3), and it forbids what K1 would. K1 and K3
  do not load (A1, A2), and an `I64` code is no closed kind (A4). **No loader
  element for K1 is owed: K2 is a complete shape the kernel enforces today.**
  What K1 would have saved, one declaration for each kind-blind crossing and
  one porttype for `CC4`, is declaration text and no guarantee: each kind-blind
  crossing stays one body routed from two keys, and P3's line (the decision
  §2) holds, since the crossings whose act depends on the kind, the two
  creators and later `W3`'s resize, are typed by it. K2 re-types six files
  where K1 re-typed eighteen. `Pool` stays the hardened kind, the receiver's,
  which answers the decision §6's "which kind is unmarked": canonical carries
  the most hardened handling (`records/author-calls.md:605`, `:612`), so only
  the window path changes type (question 24).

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
    `nb-pool-make-t` alone is edited, so the receiver under test is the base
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
    front end acts on `/proc/<pid>/fd/<slot>`. `Pool`: `pool-create 4096`; the
    front end's one-byte `dd conv=notrunc` write through the path fails with
    `EPERM`, the write seal tested by the same mask in `shmem_write_begin`
    (`LXSHMEMC:3120-3123`) as at a new writable shared map (`LXMEMFDC:359`,
    `:375-376`; T3's `pwrite`, T10); its `truncate -s 8192` fails. `PoolRw`:
    `pool-rw-create 4096`, 16 bytes written by `pool-rw-write`; `st_blocks` reads
    `n / 512`; `truncate -s 8192` succeeds and `truncate -s 2048` fails (`GROW`
    clear, `SHRINK` set); the front end's write through the path succeeds and its
    byte is read back by `pool-rw-read`, since no write seal stops a peer; then
    `pool-map 4096` on its `Fd` answers `pm-unsealed 35`, the misroute refused at
    the receiver at Q2's word; `pool-rw-close`. No fixture calls `mmap`: `E298`
    cuts the key and its extern (SPEC `:113`, its M1 row `:485`), and the write
    reaches the kernel's own test of the seal bits a compositor's map meets.
  - **kind by type.** Five fixtures refused at check, the diagnostics pinned,
    A3's two refusals among them: a def taking `(Pool 4096)` applied to
    `pool-rw-create`'s pool; one taking `(PoolRw 4096)` applied to
    `pool-create`'s; `pool-write` applied to a `PoolRw`; `pool-rw-write` applied
    to a `Pool`; a def dropping its `(PoolRw 4096)` parameter (`load: linear
    binder usage mismatch`, B7; dropped from a `pool-rw-r` pattern it reads
    `load: field binder usage mismatch`, B5, so the SPEC pins the parameter form).
  - **seat.** `E277`'s phase over fourteen `w` seats: fixture `c13` puts an
    effectful argument at `pool-rw-create`'s `n` and `c14` at `pool-map`'s,
    each refused with `E277`'s message as `c11` is for `pool-create`'s.
    `pool-map`'s `(w n I64)` is named in its result `(PoolMapR n)`, so the
    census finds it; the previous packet counted thirteen and missed it.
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
  - **Kind mutants.** `nb-pool-rw-create` at word 23 (the `PoolRw` row's write
    through the path and its grow fail, and its `pool-map` reads `pm-r`); at
    word 7, `GROW` set (the front end's grow fails, `pm-unsealed 39`); at word 2,
    `SEAL` dropped (`pm-unsealed 34`); `pool-create` routed to `nb-pool-rw-create`
    (ok reads `pm-unsealed 35`, and the `Pool` row's write succeeds);
    `pool-rw-create` routed to `nb-pool-create` (the `PoolRw` row's write
    fails). The creator mutants above edit the one
    body, so each reaches both kinds; the `fallocate` one also turns the
    `PoolRw` row's `st_blocks` read to 0. Where `E267` has landed,
    `pool-rw-read`'s threaded-result row dropped (the `PoolRw` row's read
    reddens). The SPEC pins the red sets.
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
  - **Parts no row reaches, the kinds.** A compositor: no fixture makes
    libwayland's read-write shared map (`WLSHMC:398-400`), since `E298` cuts the
    program's `mmap`; the write through the path meets the same seal mask (T10),
    and a window on a real compositor is `native-window`'s. A peer's punch of a
    `PoolRw` pool under strict overcommit, unstaged for the reason above.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | What the receiver demands | RESOLVED: tmpfs `f_type`; a successful seal read with `F_SEAL_SHRINK` and a write bit, `F_SEAL_WRITE` or `F_SEAL_FUTURE_WRITE`; `st_size = n`; its own `fallocate(fd, 0, 0, n)` succeeding | SN-02: `SHRINK` stops truncation (`LXSHMEMC:1263`), only a write seal stops a punch (`:3485`), the receiver's allocation makes every page present for the file's life (`:3561-3573`, `:2379-2383`, `:2399`); the kind conjunction from `LXMEMFDC:202-210`, `:306`, `LXSHMEMC:2903`, `:3624` |
| 2 | Order of the tests | RESOLVED: `n`, kind, seals, size, `fallocate`, map | seals before size: S3, S16. `fallocate` after the write seal, so no punch can follow it, and after the size, so `offset + len = i_size`, which `GROW` permits (`LXSHMEMC:3517`; T3's `2n` refused). The same order keeps the receiver out of `inode_newsize_ok`'s `SIGXFSZ` branch (`LXSHMEMC:3512-3515`, §2): with `SHRINK` read at step 2 and `st_size = n` at step 3, `i_size` stays at least `n` at step 4, so `offset + len` never passes it under any `RLIMIT_FSIZE` and the peer cannot turn the receiver's own allocation into a signal. The map last, after every refusal |
| 3 | Which write seal | RESOLVED: either bit admitted; the creator writes `FUTURE_WRITE` | the creator keeps its pre-seal writable map under `FUTURE_WRITE` (`LXFGETSEALS:166`; P11, P12) and fails `EBUSY` under `WRITE` while it holds one (`LXFGETSEALS:155`); a foreign pool sealed `WRITE`, journald's word (`SDMEMFDUTIL:104`), is equally safe to map |
| 4 | Are `GROW` and `SEAL` demanded | RESOLVED: no, read and returned in `pm-r`; the creator writes both | growth leaves `[0, n)` present (S3); the creator seals `GROW` so the size is `(Pool n)`'s for the file's life, and `SEAL` so no holder adds a seal later |
| 5 | `st_size = n` or `>= n` | RESOLVED: equal | `n` is the protocol's size in the type; a sender whose file differs disagrees with the protocol; libwayland's `>=` (`WLSHMC:387`) serves a resizable pool, which `GROW` sealed rules out |
| 6 | Is the creator's change part of this element | RESOLVED: yes | delta item 5; the ok row needs a mappable pool, so the creator and the check constrain each other: one element, §6; under the decision both kinds are made here (its §3), so both creators change here |
| 7 | `MFD_CLOEXEC` on the pool's memfd | RESOLVED: set, in word 11 | PRB-230 (`records/lenses/problems.md:3011-3023`, `pool-create`'s half owned here); a pool's memfd now crosses processes; the received copy already carries it (`SN3` question 7); CWE-403 (`CVCWECSV:348`). The exec path at `sys.chiral:279` stays `sys-face/SF12`'s |
| 8 | Does the ok arm keep the `Fd` | RESOLVED: yes | `PoolR`'s shape (`lib/ports/pool.port:15`); closing it does not unmap (`KEMMAP2:459-460`), and a holder forwarding the pool needs it |
| 9 | `n` refined `> 0` at the type | RESOLVED: plain `(w n I64)`, `n <= 0` answered `pm-err 22` | `pool-create`'s precedent (`lib/ports/pool.port:26`); a refinement on a raw extern refuses every computed length the kernel cannot prove, with no run-time fallback (`docs/arcs/memory-discipline-arc.md:238`) |
| 10 | Does `PoolMapR` carry `SN1`'s index | RESOLVED: no | `SN1`'s index rides shrednet types (`docs/arcs/shrednet-arc.md:169`); `PoolMapR` is a substrate sum beside `PoolR`, as `SN3` question 8 rules for `RecvFdR` |
| 11 | `pool-close` by the creator zeroes the bytes every reader sees (`sys.chiral:1424-1456`) | DEFERRED: `shrednet/SN7` | grants no new power: the creator could write the zeros through `pool-write`. A reader keeps its view and reads zeros, never a fault. Which end closes when is the bus's protocol (`docs/arcs/shrednet-arc.md:175`) |
| 12 | A peer-written length driving a fatal bounds check: `nb-pool-read`, and so `pool-view-read` and `pool-rw-read`, exits `-22` on an out-of-range offset (`sys.chiral:1419`) | DEFERRED: `memory-discipline/M15` | the refined surface over the raw reads (`docs/arcs/memory-discipline-arc.md:238`) gains `pool-view-read` beside `pool-read`; the raw arms' length and wrap checks are `E267`'s (PRB-180, PRB-181) and reach both routed keys through the shared body |
| 13 | Tags written as literals in the new `ti-cona` bodies | DEFERRED: `E300` (`lowering-and-emit/LE41`) | PRB-190; `SN3` question 9 takes the same deferral |
| 14 | How the read-only region is typed | RESOLVED: `(porttype PoolView (n I64))`, Shape A | §4. Named under `SN41`'s rulings: a compound program-level name (ruling 1), its bare component `View` render's (`docs/arcs/parts/shrednet-SN41.md:241`); exact-free today by the §2 grep, and every name of both halves exact-free at `bd99aa28` by the audit, working tree included. The SPEC lists every definition site this half adds in the name gate's outside file (`SN41` question 5): `pool-map`, `PoolMapR`, `pm-r`, `pm-kind`, `pm-size`, `pm-err`, `PoolView`, `PoolViewReadR`, `pvr-r`, `pool-view-read`, `pool-view-close`, and the `-t` defs of `nb-pool-map`, `nb-pool-unmap`, `nb-sys-fallocate`, `nb-sys-fstat-size`, whose labels are strings and no site; `nb-sys-get-seals`, `nb-sys-add-seals`, their `-t` defs, and `pm-unsealed` keep `SN41`'s `kernel-seal` mark (question 7) |
| 15 | `MAP_SHARED` or journald's `MAP_PRIVATE` | RESOLVED: shared | the creator's later writes must reach the reader (`KEMMAP2:106-108`); journald's parcel is final when sent. A private map of a file the creator still writes leaves later visibility unstated by the page |
| 16 | The receiver's `fallocate` charges it for a foreign sparse pool | RESOLVED: a named limit | at most `n` bytes per call, `n` the receiver's own argument; a memory-cgroup limit answers by error or the cgroup's OOM killer, never `SIGBUS` (FD-209); a tree pool is allocated by its creator and charges the receiver nothing (T1, T2) |
| 17 | A kernel before 6.3 refuses flags 11 | RESOLVED: no fallback; `pool-create` and `pool-rw-create` fail through `nb-arena-fail` | systemd falls back without the exec flags (`SDMEMFDUTIL:22-34`); a fallback word re-admits the `memfd_noexec` variance FD-209 measured (T9). The target kernel is FD-206's `v6.12.109` |
| 18 | Pins | owed research, below | S1 to S18 and the shape's source pinned by FD-209 and SN-02; `vfs_fallocate` pinned as `LXFSOPENC` by the audit; T1 to T9, A0 to A5 and `inode_newsize_ok` unpinned |
| 19 | Every tree pool write-sealed, against the compositors the tree's Wayland path hands pools to | DISSOLVED: (c), the seal set chosen at creation and carried in the pool's type; only the receiver-mapped kind carries the write seal, the window kind neither write bit nor `GROW`. `records/author-calls.md:794`, `docs/decisions/decision-pool-seal-kind.md`; the author keeps a veto; the adversarial check holds (the note's §7) | reconcile 2026-11-18: (a) refused as an improper split, (b) and the send-time seal fall to P1 (a writable map made before a later seal survives it, measured Q3), the run-time argument to P2. What the note leaves open (its §6) is questions 20 to 27. History: found by the audit, 2026-11-18. The creator change then sealed every pool `FUTURE_WRITE`, and a write seal refuses every new writable shared map (`LXMEMFDC:375-376`). libwayland's server maps a client's `wl_shm` pool `PROT_READ\|PROT_WRITE` `MAP_SHARED` with no fallback and posts `WL_SHM_ERROR_INVALID_FD` when the map fails (`WLSHMC:398-404`); Smithay, under niri, maps the same way (`src/wayland/shm/pool.rs:262-268` at `7ff0ede4`, fetched by the audit, unpinned). So no compositor of either kind could map a pool `prog/demo/wl-client.chiral:200-203` sends, and the `native-window` arc's pool path (`docs/arcs/native-window-arc.md:30-31`) would end at the compositor. The sealed `GROW` also refuses the client-side `ftruncate` that `wl_shm_pool.resize` needs, which `native-window/W3` (`:55`) may want. Shape D was rejected without weighing this; it is weighed again in §4 |
| 20 | How the pool's type carries its kind | RESOLVED: K2, a second porttype. `(Pool n)` is the kind a receiver maps; `(porttype PoolRw (n I64))`, with `PoolRwR` (`pool-rw-r`) and `PoolRwReadR` (`prwr-r`), the kind a compositor maps. No loader element for K1 is owed: K2 is a complete shape the kernel enforces today. History: K1 chosen 2026-11-18, blocked by the audit 2026-11-19 (A1, A2: porttypes install before any `data`) | §4 and the call; the decision §6's first item. A3: K2 loads, stays linear and refuses the other porttype at its seat. Named under `SN41`'s rulings: compound program-level names (ruling 1), `Pool`'s bare word kept by the built primitive it already names (`E122`); `rw` is the tree's own spelling (`open-rw`, `lib/ports/file.port:14`), so no old name attaches (ruling 3); no component is a reserved component word and no name is a reserved bare word (`docs/arcs/parts/shrednet-SN41.md:270`). `PoolRw`, `PoolRwR`, `pool-rw-r`, `PoolRwReadR`, `prwr-r`, `pool-rw-create`, `pool-rw-write`, `pool-rw-read`, `pool-rw-close`, `nb-pool-make`, `nb-pool-make-t`, `nb-pool-rw-create`, `nb-pool-rw-create-t` are exact-free at `fca4c3f8` by `git grep -w` over `lib/`, `prog/`, `tools/`, as are question 14's names. The constructors follow the built pattern: `pool-r` for `PoolR`, `pr-r` for `PoolReadR`, `pvr-r` for `PoolViewReadR`. The SPEC lists them in the name gate's outside file beside question 14's (`SN41` question 5). The audit loaded K2's face on `efb42830` and lowered the four routed rows in a compiler built from it (B0 to B8, end of file); the SPEC re-runs both on its HEAD, and a refusal returns this row to design |
| 21 | Which creator keeps the name | RESOLVED: `pool-create` makes `(Pool n)`; `pool-rw-create` makes `(PoolRw n)` | canonical carries the most hardened handling (`records/author-calls.md:605`, `:612`), the decision §3's per-kind reading, so the only caller whose crossings change is the window path's (question 24). The previous run spelled the second creator `pool-create-rw`, after `open-rw` beside `open-ro` (`lib/ports/file.port:14`, `:16`), where one type `Fd` takes two modes; here the kind is a porttype, and a porttype's crossings carry its prefix, as `PoolView`'s are `pool-view-read` and `pool-view-close`: regularity (`docs/definitions/design-principles.md:21-27`) |
| 22 | `PoolRw`'s seal set and allocation | RESOLVED: word 3, `SHRINK \| SEAL`, after the creator's map, by the one body; `fallocate(fd, 0, 0, n)` kept; read 35 at every `memfd_noexec` level the creator admits | the write bits forced clear (`WLSHMC:398-404`) and `GROW` clear for `W3`'s resize (`WLSHMC:326-347`); `SHRINK` and `SEAL` admitted (Q2) and the most hardened, `SEAL` keeping any holder from sealing the compositor out later, the `:317` class restated for this kind; the allocation because libwayland trusts a `SHRINK`-sealed pool past its `SIGBUS` trap (`WLSHMC:386-387`, `:736-737`; `LXSHMEMC:198-199`). With no write bit the order is free, and one body keeps it uniform. The audit re-read both compositors: libwayland refuses a shrinking resize itself (`WLSHMC:331-335`), Smithay maps `READ \| WRITE` `SHARED` (end of file) |
| 23 | Does the `Fd` carry the kind | RESOLVED: no; `PoolR`'s and `PoolRwR`'s `fd` stay `Fd` | P3 types the crossings whose kernel act depends on the kind (the decision §2), and the `Fd`'s do not: `sendmsg`, `close` and `read` act alike on either file, and no holder of the `Fd` changes the kind, both words carrying `SEAL` (Q2) and `E298` closing the program's `fcntl` to two commands. A typed hand-off would need the send to know the message it rides, and `wl_shm`'s `create_pool` is the program's own bytes (`prog/demo/wl-client.chiral:201-202`); a kinded `Fd` converted back to `Fd` for `sock-send-fd` re-admits the misroute. The misroute fails closed at the peer: `pool-map` answers `pm-unsealed 35` (gate, the `PoolRw` row), and a compositor posts `WL_SHM_ERROR_INVALID_FD` on a sealed pool (`WLSHMC:400-404`) |
| 24 | Where each built caller lands | RESOLVED: by its peer | the table below |
| 25 | `concurrency/CC4`'s typestate, across both porttypes | DEFERRED: `concurrency/CC4`, with what K2 fixes for it | `CC4` asks "a typestate index on `Pool` or a separate lent porttype" (`docs/arcs/concurrency-arc.md:151`). A1 and A2 bind its first branch too: a lent state is a `data` kind, and a porttype's index cannot name one on today's loader, so a typestate on either porttype is a porttype per state, its transitions crossings, the structure K2 itself measured (A3). Both porttypes have a writer a peer can race: `Pool`'s creator writes through its pre-seal map while receivers read, and `PoolRw`'s creator and compositor both reach the bytes. `CC4`'s motivating caller (`prog/demo/wl-client.chiral:52`) holds a `PoolRw`, so `CC4` covers `PoolRw` and decides `Pool` with `SN7`, whose bus protocol says when a parcel is final (question 11). Each covered porttype gains its own lent porttype, since one lent porttype for both would lose which kind its release returns, with read and no crossing that stores: its close, if it has one, an unmap with no zeroing as `pool-view-close` is, since `nb-pool-close`'s zero loop is a store the peer sees (question 11). It is entered by a commit crossing that takes the pool, since the `Fd` is untyped (question 23), and left by the release crossing `W5` decodes. No crossing of this element reads a lent state, so nothing here forecloses it |
| 26 | Resizing `PoolRw`, and a grown region's allocation | DEFERRED: `native-window/W3` | the kind leaves `GROW` clear for it (`docs/arcs/native-window-arc.md:55`); the crossing, `(PoolRw n)` to `(PoolRw m)`, and the allocation of `[n, m)` are its (the decision §6). `(Pool n)` has `GROW` sealed and takes no resize |
| 27 | Does `PoolView` carry the kind | RESOLVED: no | the receiver's check makes a view from any file sealed `SHRINK` and a write bit, a foreign pool's included (question 1); the creator's type never reaches the receiver (the decision §2, P5) |

**Question 24, the callers** (§2's census; the window path measured 2026-11-19
at `fca4c3f8`):

| caller | its pool's peer | porttype | change |
|---|---|---|---|
| `prog/demo/wl-client.chiral:200` | a compositor, by `sock-send-fd` (`:201-202`) | `PoolRw` | `pool-rw-create 16384` and the pattern `(pool-rw-r pl fd)` (`:201`); five type sites (`:18`, `:20`, `:35`, `:37`, `:160`) at `(PoolRw 16384)`; six `pool-close` calls `pool-rw-close` |
| `prog/demo/tomodachi.chiral`, `node-render.chiral` | hold wl-client's pool | `PoolRw` | five and four type sites at `(PoolRw 16384)`; six and three `pool-close` calls `pool-rw-close` |
| `prog/demo/sprites.chiral:66`, `:75` | draw into wl-client's pool | `PoolRw` | `draw-rows` and `draw` at `(PoolRw n)`, four type sites; `pool-write` at `:71` calls `pool-rw-write` |
| `prog/demo/profile-tomodachi.chiral`, `profile-node-render.chiral` | the composites over the above | `PoolRw` | `require draw` at `(PoolRw n)` (`:22`, `:10`); each frozen `(ports …)` names `pool-rw-create pool-rw-write pool-rw-close` in place of `pool-create pool-write pool-close` (`:32`, `:15`), since the port gate `E261` refuses a crossing the list omits and the composite no longer calls the old three; the comments naming `(Pool 16384)` and `(Pool n)` (`profile-tomodachi.chiral:24`, `:37`) restated. `(memory linear)` stays: the clause names a discipline by symbol (`lib/surface/parse.chiral:1054`), not a porttype |
| `grid-new`, `lib/protocol/grid.chiral:157` | none: the `Fd` closed at once (`:159`) | `Pool` | none. Either kind serves (the decision §7). `Pool` is the hardened one and costs it nothing: `FUTURE_WRITE` spares the creator's map that `pool-write` copies into, and `fill-blank` writes all `n` bytes at once (`:148`, `:160`), so the creator's allocation takes no page `fill-blank` would not |
| `lib/memory/mem-linear.chiral`, `mem-region.chiral` | none | `Pool` | none: no window pool reaches them (§2) |
| `tools/bench/neuron-loop.sh:43`, `tools/test/samples/e120_pool_roundtrip.prog:23`, `prog/scriba/samples/t4_grid.prog`, `t4_minimal.prog`, `tools/test/samples/e269_reject_wildcard_arm_drops_pool.prog:5`, `e277/c11.chiral:11`, `e170_port_twin.prog`, `e170_port_zeros.prog`, `e170_reject_pool_size.prog`, `e277/r06_c4.chiral` | none, or type fixtures | `Pool` | none |
| `E199`'s fixtures (SPEC `:227`, `:247`, `:260`), `E339`'s (SPEC `:194`, `:227`, `:238`) | a socket peer that holds or reads the `Fd` | `Pool` | none: no rebase between this element and either |
| comments: `lib/ports/ports.chiral:18`, `lib/module/loader.chiral:456`, `lib/typing/kernel.chiral:354` | | | `ports.chiral:18`'s module line names `PoolRw` and `PoolView` beside `(Pool n)`; the other two cite `pool-write`'s type as an example and stay |

**FLAG, for the author, answered.** *Which pools carry the write seal?* Raised
by the audit 2026-11-18 with options (a), (b), (c); dissolved 2026-11-18 by
derivation to (c), its adversarial check holding: `records/author-calls.md:794`,
`docs/decisions/decision-pool-seal-kind.md`. The author keeps a veto. Questions
20 to 27 take what the decision left open (its §6). The form, question 20, is a
design call (the audit's "Back to design"), taken here as K2.

**Owed research**, to one `FD` row, none of it this run's: `fs/attr.c`'s
`inode_newsize_ok` at `v6.12.109`, the `SIGXFSZ` branch question 2 leans on;
Smithay's `src/wayland/shm/pool.rs` at `7ff0ede4`, questions 19 and 22;
T1 to T9, the decision's Q1 to Q4, C1 and C2, and the audit's A0 to A5, re-run
by the SPEC on its HEAD; the audit's B0 to B8 and T10, re-run by the SPEC on
its HEAD (question 20).
Unread and not leaned on: hugetlbfs's fault and `fallocate` paths under a write
seal (`fs/hugetlbfs/inode.c` beyond `LXHUGETLBFSC:760`), which is why the
`f_type` test admits only the file system whose guarantee SN-02 read from source.

## The position: the crossing

[[banks/attack-position]] Shard 7 (`docs/banks/attack-position.md:224-258`),
each class against this element, then the rows the previous design found
(`:313-319`) restated, then the classes this shape adds.

| class | CWE | today | held by |
|---|---|---|---|
| the kernel writes past the cell it was handed | 787, 120 | no map crossing exists | construction: the cells a syscall writes are `nb-sys-fstat-size`'s fresh 144-byte cell (`LXSTATH:103`) and `nb-sys-fstatfs-type`'s fresh 120-byte cell, as `nb-sys-fstat-ino` does (`sys.chiral:697-707`) |
| the kernel writes into an immutable or shared cell | 471 | | construction: no caller `Bytes` reaches a written seat; the witness cell is `ti-bnew` inside the wrapper; the mapping is `PROT_READ` |
| an extern declared at a type that differs from the routine | 686, 843 | | the wrapper builds exactly `PoolMapR`; `pool-view-read`'s and `pool-rw-read`'s body is `pool-read`'s at `pr-r`'s layout, which `pvr-r` and `prwr-r` copy field for field; `pool-rw-create`'s is `pool-create`'s at `pool-r`'s, which `pool-rw-r` copies; the gate reaches every arm; `enforcement/N70` for the extern table |
| a handle forged from an integer | 822, 843 | `adopt-fd` mints an `Fd` from any `I64` (`lib/ports/fd.port:32`) | the `Fd` is the argument threaded back; a forged one reaches the kind test and is refused unless it names a sealed memfd, the gate's `adopt-fd` rows; `E262` for the mint |
| an argument truncated at the crossing | 197, 681 | PRB-202's fd truncation at `fcntl` | the four new helpers bound the fd to `[0, 2147483647]` with no syscall outside it. The reused `nb-sys-fstatfs-type` does not bound it (`sys.chiral:711-721`), so step 1's `fstatfs` can run on the fd's low 32 bits; it writes only its own fresh cell, and step 2's seal read answers `-9` for that fd, so the body returns `pm-err 9` before `fallocate` or `mmap` sees it; commands, modes, offsets and seal words are constants; `st_size` is read as 64 bits and compared whole to the 64-bit `n`, which is also the `fallocate` length |
| a string without its terminator | 170, 158 | | not reached: no string crosses |
| a kernel error read as a value, one code two meanings | 393, 252 | | five arms, each refusal one meaning; `F_GET_SEALS`'s `EINVAL` is `pm-kind` and every other errno `pm-err` |
| **a value read from shared memory twice, changed between the reads (double fetch)** | 367 | the creator writes its pool at will through its pre-seal map (`LXFGETSEALS:166`) | construction at the primitive: the view's base never leaves the witness cell, and every read is one `nb-copy` into a fresh `Bytes` (`sys.chiral:1419`), so a byte is fetched once per call and a decision taken on the copy cannot be changed under it. A caller that reads a header, checks it, and reads again for the same field has fetched twice; one read per parcel and decode from the copy is `SN7`'s bus and `SN10`'s total decode, and the compile-time offset check is `memory-discipline/M15`'s. A copy torn by a concurrent write is a private value, checked like any peer bytes |
| a call the effect row did not grant | 862 | | the port gate `E261`: a profile names `pool-map`, or `pool-rw-create`, or its program is refused at check; the two demo profiles' lists move with their crossings (question 24) |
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
| a reader's close zeroing the mapping, a store into `PROT_READ` | 843, 400 | type: `pool-close` takes `(Pool n)` alone and `pool-rw-close` `(PoolRw n)` alone, and `pool-view-close` is `nb-pool-unmap`, no zero loop. Gate: the `pool-close`-on-a-view fixture refused at check; the routing mutant dies of signal 11 |
| the receiver's own `fallocate` raising `SIGXFSZ`, `offset + len` past `i_size` under a small `RLIMIT_FSIZE` | 400 | the order of question 2: `SHRINK` read, then `st_size = n`, so `offset + len = n` never passes `i_size` (`LXSHMEMC:3512-3515`; the audit's probe). Gate: the size rows; the branch itself named in "Parts no row reaches" |
| a receiver made to allocate memory by a sparse foreign pool | 400 | named limit (question 16): at most `n`, the receiver's own; cgroup answers never `SIGBUS` |
| the creator's flag word refused or reshaped by `vm.memfd_noexec` | 1188 | `MFD_NOEXEC_SEAL` in word 11 (`LXMEMFDC:338-351`, `:476-477`); seal bits tested as bits. Gate: the `MFD_NOEXEC_SEAL`-dropped mutant |
| a `PoolRw` pool's creator killed by its peer's punch, the refault under strict overcommit raising `SIGBUS` | 400 | named limit, forced: only a write seal stops a punch (`LXSHMEMC:3485`), and a write seal refuses the compositor's read-write map (`LXMEMFDC:375-376`, `WLSHMC:398-404`). The creator's own allocation covers creation, and no crossing of the tree punches. Unstaged ("Parts no row reaches, the kinds") |
| a pool handed to the peer of the other kind | 843 | type, where a seat names the porttype (the kind-by-type rows, A3); otherwise at the peer: `pm-unsealed 35` (the `PoolRw` row), `WL_SHM_ERROR_INVALID_FD` (`WLSHMC:400-404`). Question 23 |
| a kind claimed by a forged declaration, an extern redeclared to return the other porttype | 686, 843 | at the peer as the row above, since the receiver re-reads the seals (the decision §2, P5); the extern table is `enforcement/N70`'s, as in the extern-type row of the first table |
| a holder changing a kind after creation: a write seal or `GROW` added to a `PoolRw` pool, refusing the compositor's map or the resize | 400 | `SEAL` in both words (Q2: a later `FUTURE_WRITE` `EPERM`); `E298` closes the program's `fcntl`. Gate: the word-2 mutant |
| a `PoolRw` pool's bytes changed by its peer between two reads by the creator | 367 | as the double-fetch row: one `nb-copy` per read into a fresh `Bytes`, decisions taken on the copy |

**Residue, not peer-reachable** (SN-02): a swap read error or a poisoned page
can still raise `SIGBUS`; a swap-in under memory pressure can call the OOM
killer, which chooses its victim by size, not by who mapped what; a kernel before 6.3 fails `pool-create` and `pool-rw-create` (question 17).

## 6. The mint packet

- **Elements:** **one.** The second porttype, both creators, the view, the
  sums, the externs, the TAL functions, the manifest and table rows and the
  re-typed window path constrain each other: the receiver's bits are the bits
  `pool-create`'s word writes, `pool-rw-create`'s word is what the misroute row
  reads as `pm-unsealed 35`, both creators are one body, the view's read and
  `PoolRw`'s three crossings are the pool's bodies at the pool's witness, and
  the gate's ok row exists only when both halves do. The decision places both
  kinds in this element (its §3, question 6). No loader element is minted or
  rostered (question 20).
- **Band:** `UNASSIGNED`. [[arcs/shrednet-arc]] reserves none
  (`docs/arcs/shrednet-arc.md:16-19`); `docs/decisions/decision-lane-split.md:60-61`
  takes the next free number. Measured 2026-11-19 at `fca4c3f8`, the highest
  in the catalog and ledger is **E348** (`docs/elements/catalog.md:779`).
- **Mechanics.** The row reads `designed` (`docs/arcs/shrednet-arc.md:172`);
  once the audit passes, `pack.py shrednet/SN4 --mint` writes the two rows
  below.
- **Catalog row** (beside `E122` at `docs/elements/catalog.md:452`, columns
  `| E# | Element | State / location | Reference (class) | Track |`):

  `| E<NN> | `pool-map`, one writer per pool, and the pool's kind in its porttype: `pool-create` makes `(Pool n)`, its memfd `MFD_CLOEXEC \| MFD_ALLOW_SEALING \| MFD_NOEXEC_SEAL`, `[0, n)` allocated, mapped, then sealed `SHRINK \| GROW \| FUTURE_WRITE \| SEAL`, so its creator is its one writer; `(porttype PoolRw (n I64))`, made by `pool-rw-create` by the same body sealed `SHRINK \| SEAL`, the kind a compositor maps read-write and a resize can grow, with `PoolRwR`, `PoolRwReadR` and `pool-rw-write`, `pool-rw-read`, `pool-rw-close` on the built bodies, so each kind is refused at the other's seat. A held `Fd` mapped `PROT_READ` `MAP_SHARED` as a read-only `(PoolView n)` only when `fstatfs` reads `TMPFS_MAGIC`, `F_GET_SEALS` succeeds with `F_SEAL_SHRINK` and a write seal set, `fstat`'s `st_size` equals `n`, and the receiver's own `fallocate(fd, 0, 0, n)` succeeds, in that order; `PoolMapR` (`pm-r` seals, view and `Fd`; `pm-kind`; `pm-unsealed` seals; `pm-size` size; `pm-err` positive errno), the `Fd` returned on every arm; `pool-view-read` on `pool-read`'s body, `pool-view-close` an unmap with no zeroing | Not built: one pool kind and one creator, no read-only region, no map of a held descriptor, no seal read or add, no `fallocate`, `nb-pool-create` passes memfd flags 0. Design `docs/arcs/parts/shrednet-SN4.md`; decision `docs/decisions/decision-pool-seal-kind.md` | `memfd_create(2)`, `F_GET_SEALS(2const)`, `fallocate(2)`, `mmap(2)`, `fstatfs(2)`; libwayland `wl_shm` (`SPEC`) | SH |`

- **Ledger row** (`MEM · Memory & substrate floor`, beside `E122` at
  `docs/elements/ledger.md:184`, columns `| E# | Module | State | Title | Cites | Track |`):

  `| E<NN> | pool | design | `pool-map` and the pool's kind by porttype: `(porttype PoolRw (n I64))`, `PoolRwR` (`pool-rw-r`), `PoolRwReadR` (`prwr-r`), `pool-rw-create`, and `pool-rw-write`, `pool-rw-read`, `pool-rw-close` routed to `nb-pool-write`, `nb-pool-read`, `nb-pool-close`; `Pool` and its four externs unchanged in text; `nb-pool-create`'s body becomes `nb-pool-make (n, word)` with memfd flags 11, `nb-sys-fallocate` after `ftruncate`, `nb-sys-add-seals` (72, command 1033, the word) after `mmap`; wrappers `nb-pool-create` (23) and `nb-pool-rw-create` (3); `(porttype PoolView (n I64))`, `PoolMapR` and `PoolViewReadR` in `pool.port`; `nb-pool-map` refuses `n <= 0`, then calls `nb-sys-fstatfs-type` (138), `nb-sys-get-seals` (72, command 1034), `nb-sys-fstat-size` (5, byte 48), `nb-sys-fallocate` (285, mode 0, offset 0), `nb-sys-mmap` (9, `PROT_READ`), testing the tmpfs magic, the seal read's `-22`, the `SHRINK` bit and the write bits as bits, `st_size = n` and the allocation, and assembles the five-arm sum via `ti-cona` with the `Fd` on every arm; `pool-view-read` routed to `nb-pool-read`, `pool-view-close` to `nb-pool-unmap`; four manifest rows, each helper bounding its fd; seven `crossing-wraps` rows; the window path's six `prog/demo/` files on `PoolRw`, the two profiles' port lists with them; `E277`'s census at fourteen seats. Gate, one process: ok (seals 55, the view reads the creator's later write, close leaves the pool intact, cloexec, `st_blocks` before and after the map), staged creators from scratch `lib/`s (sealed 17, 7, 18; sparse, the receiver's allocation observed), size, kind by `f_type` and by the seal read, unsealed (`/dev/shm`), not writable (`pm-err 9`), `pool-write` and `pool-close` on a view refused at check; the kinds (`Pool` refuses a peer's write through its path and a grow; `PoolRw` takes both, refuses a shrink, reads the peer's byte back, and `pool-map` answers `pm-unsealed 35`), five kind-by-type refusals at check, seats `c13` and `c14`; creator, receiver and kind mutants | →`shrednet/SN4` | SH |`

- **Size.** Six `lib/` and tool files and a comment line, a seventh where
  `E267` lands first, six caller files under `prog/demo/`, `E277`'s four, the
  gate's fixtures and one generated doc; the fixpoint dominating.

  | file | change | lines | basis |
  |---|---|---|---|
  | `lib/ports/pool.port` | after `pool-close` (`:31`): `PoolRw`, `PoolRwR`, `PoolRwReadR` and four externs; `PoolView`, `PoolMapR`, `PoolViewReadR` and three externs; comments stating the kinds and their seal words, the tags, the order of the tests and the one-writer rule; the header (`:1-8`) names both kinds, the view and the seals | about 40 | `PoolR` and `PoolReadR` with their comments are 7 lines (`:15-19`); K2's face is 8 lines and its comments about 6 |
  | `lib/lowering/tal/sys.chiral` | `nb-sys-get-seals-t`, `nb-sys-add-seals-t` (its word an argument), `nb-sys-fstat-size-t`, `nb-sys-fallocate-t`, `nb-pool-map-t`, `nb-pool-unmap-t`; `nb-pool-create-t`'s body moved to `nb-pool-make-t` with the flag constant and two guarded calls; the wrappers `nb-pool-create-t` and `nb-pool-rw-create-t`; eight `sys-lib` entries (`:3073-3077` at `bd99aa28`) | about 210 | a helper with the fd bound is about 12 (`E298`'s `nb-sys-fcntl`, SPEC `:242-265`, is 24 for two commands); `nb-sys-fstat-ino` is 11 (`:697-707`); `nb-pool-close` is 13 (`:1444-1456`); the map body is `nb-pool-create`'s 52 lines (`:1329-1380`) with four more tests; each guarded call in the creator about 8; each wrapper about 8 |
  | `lib/lowering/tal/target-linux.manifest` | `nb-sys-get-seals -> 72`, `nb-sys-add-seals -> 72`, `nb-sys-fstat-size -> 5`, `nb-sys-fallocate -> 285` | 4 | `nb-sys-fstat-ino -> 5` beside `nb-sys-fcntl -> 72` is the precedent for a second name on one number (`:25`, `:73`) |
  | `lib/lowering/tal/crossing-wraps.chiral` | `(pair "pool-rw-create" "nb-pool-rw-create")`, `(pair "pool-rw-write" "nb-pool-write")`, `(pair "pool-rw-read" "nb-pool-read")`, `(pair "pool-rw-close" "nb-pool-close")`, `(pair "pool-map" "nb-pool-map")`, `(pair "pool-view-read" "nb-pool-read")`, `(pair "pool-view-close" "nb-pool-unmap")` after `pool-close` (`:64` at `bd99aa28`, `E338`'s two `sock-` rows landed) | 7 | the shared-wrapper rows `:53-55` |
  | `lib/ports/ports.chiral:18` | the module comment names `PoolRw` and `PoolView` | 1 | comment |
  | `tools/syscall-map/syscall-map.py`, and `docs/definitions/syscall-map.md` regenerated with `--md` | `"pool-map": ["fstatfs", "fcntl", "fstat", "fallocate", "mmap"]`, `"pool-view-read": []`, `"pool-view-close": ["munmap"]`; `"pool-rw-create"`, `"pool-rw-write"`, `"pool-rw-close"` as their `Pool` twins; `"pool-create"` gains `"fallocate"` and `"fcntl"` (`:145-147`) | 6, and the generated doc | `E199`'s and `E339`'s entry edits |
  | the window path: `prog/demo/wl-client.chiral`, `tomodachi.chiral`, `node-render.chiral`, `sprites.chiral`, `profile-tomodachi.chiral`, `profile-node-render.chiral` | 22 type sites to `PoolRw`/`PoolRwR`, 23 crossing names to the `pool-rw-` family, the `pool-r` pattern to `pool-rw-r`, two profile comments, placed by question 24 | about 45 lines touched, 46 sites | §2's window-path count, measured 2026-11-19 |
  | `E277`: `prog/gate-dep-seat.chiral`, `tools/test/samples/e277/c13.chiral`, `c14.chiral`, `tools/test/dep-seat.sh` | C13 and C14 rows after C12 (`:259`); their seats in the seat map (`:452-453`) and the census string (`:471`, whose def `gds-twelve` the SPEC renames, its count no longer twelve); `gds-every-c` (`:526`), so MK1's red set holds both; the header's C range (`:37`), census count (`:47`), C0a's and C0b's counts (`:51`, `:53`) and MK1's row (`:57`); the census-seat comment (`:67-70`); C0's row text (`:507`) and C0a's and C0b's pinned outputs, `"15 true"` and `"13 false"` (`:513-519`); the two fixtures; `C13:c13 C14:c14` in the row list (`:62`) | about 34 | `c11.chiral` is 12 lines; C11's lines in the judge: a row, a seat-map arm, a census entry |
  | gate | fixtures under `tools/test/samples/e<NN>/`, seven check-refusal fixtures (two on a view, five on the kinds), judge `prog/gate-pool-map.chiral`, front end `tools/test/pool-map.sh` holding the `/proc` reads and acts and building the four staged creators' compilers, one `run_phase` line in `tools/test/run-tests.sh` at the next free phase | about 770 | the audited estimate of 740, plus three more check-refusal fixtures of about 10 lines each |
  | `lib/lowering/upper/lower.chiral`, only where `E267` lands first | `(thr-row "pool-view-read" "PoolViewReadR" "pvr-r" (tt-bytes) 1 0)` and `(thr-row "pool-rw-read" "PoolRwReadR" "prwr-r" (tt-bytes) 1 0)` in `thr-rows` | 2 | `E267`'s one row (SPEC `:231-234`) |

  `sys.chiral`, the manifest, the table, `pool.port` and `ports.chiral` sit in
  `prog/compiler.prog`'s closure where the compiler imports them, so the build
  rule runs: generations from one blob until two consecutive agree, each
  through `tools/contain/contain.sh`, a stop at `C4`. One lib-touching build in
  flight at a time.

  **Build order.** No dependency on `E199` or `E339`: the gate maps a pool's own
  descriptor, and neither's fixtures change (question 24). Shared text, rebased
  by whichever lands second: with `E298`, the `sys-lib` run, its reach row's key
  count (`R`'s want, SPEC `:479`), which this element raises by seven
  (`pool-rw-create`, `pool-rw-write`, `pool-rw-read`, `pool-rw-close`,
  `pool-map`, `pool-view-read`, `pool-view-close`), and its admission table
  (`:393-402`), which must admit the keys `pool-rw-write` and `pool-rw-close`
  for the mapping (`ti-bput`, and `munmap` 11 argument 0) as it admits
  `pool-write` and `pool-close`, and the key `pool-view-close` for `munmap` 11
  argument 0 from the view's own witness; admission is by key, so a routed key
  left out is refused (MX6). Its pointer-position table (SPEC `:388-392`) must
  list `fallocate` 285 with no pointer seat: a number absent from that table
  counts every argument as a pointer, so `n` at `fallocate`'s length seat would
  refuse `pool-map` and both creators. The seal word reaches `fcntl` 72
  argument 2, a pointer position in that table, from a `ti-const` in each
  wrapper and never from a key's parameter, so neither creator key needs
  admitting; the SPEC confirms it against `R`'s run. `pool-view-read` and
  `pool-rw-read` write only the fresh `Bytes`, as `pool-read` does, and need no
  admission. With `E267`, more than neighbouring text: it makes `nb-pool-read`
  return the `Bytes` alone and has the lowering build `PoolReadR` from a
  one-row threaded-result table keyed by the crossing's name (SPEC `:229-247`),
  so each second key on `nb-pool-read` needs its own row. Whichever lands
  second adds `pool-view-read`'s and `pool-rw-read`'s rows (size table);
  without them each returns a bare `Bytes` word where the program reads a
  result cell, and ok's `pool-view-read` row and the `PoolRw` row's read
  redden. With `E199` and `E339`, `syscall-map.py`'s hand map alone. With
  `E262`, more than neighbouring text: it turns `crossing-wraps`' literal into a
  projection of its `known-externs` leaf (SPEC `:163-165`), each row a declared
  type text and each type a row names a pin (`:68`), so whichever lands second
  carries the seven keys as `kx-typed` cross rows at §4's face texts, pins for
  `PoolRw`, `PoolRwR`, `PoolRwReadR`, `PoolView`, `PoolMapR` and `PoolViewReadR`,
  and `E262`'s row and pin counts (B0, `:150-152`). `E298` also cuts the `mmap`
  and `mprotect` keys and their externs (SPEC `:113`), which the gate never
  calls (the kinds rows). `E338` has landed (`c0cdbb64`), and the rows' place is
  measured at `bd99aa28`. A build on an older base is
  re-run on HEAD before it lands.

- **Related:** [[arcs/shrednet-arc]] requirement 1; `shrednet/SN3` (`E339`),
  `SN5`, `SN7`, `SN10`, `SN41`; `substrate-floor/SU10` (`E122`), `SU11` (`E120`);
  `memory-discipline/M15`, `M16` (`E298`); `E267`; `E277`; `E261`;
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
  rejected shape's name (Shape D), and `PoolShare`, `share-ro`, `share-rw`,
  `pool-create-rw` an unloadable shape's (K1);
- the roster rows restated for the kinds: `SN4` (`docs/arcs/shrednet-arc.md:172`)
  naming `pool-rw-create` and `(PoolRw n)`, `SN7` (`:175`) its bus over
  `(Pool n)`; `native-window/W3` and `W5` (`docs/arcs/native-window-arc.md:55`,
  `:57`) naming `(PoolRw n)`; `concurrency/CC4`
  (`docs/arcs/concurrency-arc.md:151`) naming `PoolRw` as its motivating
  caller's porttype and question 25's finding that a state index does not load;
- the decision note's §6 first item answered by question 20, if the note
  records its answers;
- `E342`'s SPEC cites this file at `:306` and `:520-523`
  (`docs/elements/specs/E342-shrednet-name-check-every-name-SPEC.md:55`, `:72`,
  `:300`), lines of `1b548795`.
- `sys-face/SF5`'s §2 row (`docs/arcs/parts/sys-face-SF5.md:67`) re-corrected to
  `b0e7c11e`'s text, which `25b0c242` overwrote; another lane's working tree
  carries the correction uncommitted, measured 2026-11-19.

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

⚑ *2026-11-19: §4 to §6 re-run on the audit's probes A0 to A5: K1 does not load, K2 taken, a
second porttype `(porttype PoolRw (n I64))` beside `(Pool n)`, the decision and the receiver
half kept as audited. Names, question 24's callers, `CC4` (question 25), `E298`'s keys, `E277`'s
census (fourteen seats: `pool-map`'s `n` was missed), the profiles' port lists, the gate and the
packet redone. Lines 1 to 320 keep their count, so the decision's `:318` still names Shape D's
line; the lines after it moved. Status `draft` for re-audit.*

## The audit, 2026-11-19: PASS, K2

DESIGN level, re-run on the K2 re-draw. The named risk was settled first, by probe
on the promoted binary: `bin/chirality-bin` at HEAD `bd99aa28`, `efb42830`,
2,150,776 B (`c0cdbb64`), over `lib/` and `prog/` from `git archive HEAD` with
only `lib/ports/pool.port` edited, §4 K2's face and Shape A's appended verbatim,
each compile through `bin/chirality` under `tools/contain/contain.sh`.
**Measured, unpinned.**

| # | the program | result |
|---|---|---|
| B0 | A0 (`pool-create 4096`, write, read, close, `fd-close`) beside K2's face | exit 42 |
| B1 | defs writing and closing a `(PoolRw 4096)`; a def reading and closing a `(PoolView 4096)` | each `check OK` |
| B2 | a `Pool` handed to a `(PoolRw 4096)` seat; a `PoolRw` from `pool-rw-create` handed to a `(Pool 4096)` seat | `load: type mismatch` each |
| B3 | `pool-write` on a `PoolRw`; `pool-rw-write` on a `Pool` | `load: type mismatch` each |
| B4 | `pool-write` on a `PoolView`; `pool-close` on a `PoolView` | `load: type mismatch` each |
| B5 | a `PoolRw` bound by `pool-rw-r` and dropped | `load: field binder usage mismatch` |
| B6 | `pool-rw-create`'s result matched by `pool-r` | `load: branch names a non-constructor` |
| B7 | a def dropping its `(PoolRw 4096)` parameter | `load: linear binder usage mismatch` |
| B8 | create, write, read and close on a `PoolRw`, and the same over one `Pool` and one `PoolRw` in one program | loads and stops at lowering on `efb42830`, `extern does not lower`; on a compiler built from `efb42830` over a scratch `lib/` whose `crossing-wraps` adds four rows, `pool-rw-create` to `nb-pool-create` and the other three to `nb-pool-write`, `nb-pool-read`, `nb-pool-close` (673 MB peak, 2,154,872 B), both exit 42 and A0 still exits 42 |
| T10 | Python `ctypes` at the TAL numbers: flags 11, `ftruncate`, `fallocate`, a read-write shared map, then seal 23 or 3; `dd conv=notrunc` of one byte and `truncate -s 8192` through `/proc/<pid>/fd/<k>` | 23: seals 55, the write `EPERM`, the grow fails; 3: seals 35, both succeed |

B8's routing stands in for the `nb-pool-rw-create` wrapper, which does not exist
yet: it shows the routed keys lowering on the built bodies and the two kinds
sharing them in one program, not the seal word.

**Judged.** The receiver half holds as audited. Every caller is placed: the six
window files alone move, 22 type sites, 23 crossing names and one pattern,
counted at `bd99aa28`; `lib/`, the samples, the bench, the gate judges' labels
and `E199`'s and `E339`'s fixtures stay on `Pool`, and the remaining `(Pool`
text outside them is comments. `E298`: the seven keys raise `R`'s count by seven;
the admissions owed are `pool-rw-write` and `pool-rw-close` for the mapping and
`pool-view-close` for `munmap`, and `fallocate` 285 joins the position table;
every other new seat takes a constant or a fresh cell. `E267`: the two
threaded-result rows are `pr-r`'s layout, field 1 the crossing's argument 0.
`E277`: the census reads every `1` or `w` binder named later in its arrow, so
`pool-rw-create`'s and `pool-map`'s `n` are the two new seats, and no `1` binder of
the new externs is named later; fourteen, with C0a and C0b at 15 and 13. `CC4`:
one lent porttype per covered porttype holds, since a data-kinded state does not
load (A1, A2) and a shared lent porttype would lose the kind its release
returns. `SN41`: no component of a new name is a reserved component word
(`seals` in the two `kernel-seal` names aside), none is a reserved bare word, and
every name is exact-free. The packet: one element, band `UNASSIGNED`, highest
E348 (`docs/elements/catalog.md:779`), both rows complete.

**Fixes made in place, lines 1 to 320 keeping their count:** status `audited`;
the citations into `sys.chiral` (+156 from `:1158`), the manifest (`:70`, `:71`
to `:73`, `:74`), `crossing-wraps.chiral` (+2 from `:51`) and `sock.port`, which
`E338`'s landing moved; §2's close-on-exec row, since `SF5:67` at `bd99aa28`
again says `MFD_CLOEXEC` on memfd; `E277`'s census lines `:41-43` to `:45-49`,
`:67-70`, and the census-seat comment added to its edits; the window path's 24
type sites to 22, 48 sites to 46; the kinds rows, kind mutants and ledger row
off the raw `mmap`, which `E298` cuts (SPEC `:113`), onto a write through the
path (T10); the dropped-`PoolRw` fixture's form pinned (B5, B7); question 14's
outside-file list completed with the receiver's arms and `-t` defs; question 25's
lent porttype has no zeroing close; question 20 and §4 record B0 to B8; `E262`
added to the build order, whose leaf takes the seven keys and six pins.

⚑ *2026-11-19: audited PASS on K2. Not minted: the session mints.*
