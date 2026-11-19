---
row: shrednet/SN4
arc: shrednet
title: "`pool-map`, one writer per pool: a received descriptor mapped `PROT_READ` `MAP_SHARED` as a read-only `(PoolView n)` only when it names a tmpfs memfd sealed against shrinking and against writes, whose size is `n`, and whose `[0, n)` the receiver's own `fallocate` has allocated; `pool-create` allocates, maps and seals its pool so every pool the tree makes is one a receiver can map"
kind: port
origin: new
req: 1
status: draft
updated: 2026-11-18
---

# shrednet/SN4: `pool-map`

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

This file was rewritten in place by hand, from the reopened row, record SN-02
(`records/shrednet.md:26-33`) and FD-209 (`records/findings.md:6132`). The
previous design, Shape A of a writable `(Pool n)` on `F_SEAL_SHRINK`, is at
`f9d03cf0` and SN-02 says why it fell. `pack.py --start` was not run, because it
moves the roster row's state cell in `docs/arcs/shrednet-arc.md` and this run
does not edit the arc. The row reads `open` (`docs/arcs/shrednet-arc.md:172`);
the orchestrator flips it.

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

Measured in the working tree 2026-11-18 at `956f018a` unless a line dates itself
otherwise.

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
| close-on-exec at memfd: `sys-face/SF5`'s §2 records both memfd callers passing flags 0, PRB-230 | `docs/arcs/parts/sys-face-SF5.md:67`; `sys.chiral:279`, `:1183`; `records/lenses/problems.md:3018-3023` | open, `pool-create`'s half owned here |
| a map of a received descriptor, a seal read or add, an `fallocate` | `grep -rn 'pool-map\|F_GET_SEALS\|F_SEAL\|MFD_ALLOW_SEALING\|fallocate\|PoolView\|pool-view' lib/ prog/ tools/` returns nothing | none |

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

**`fs/open.c`'s `vfs_fallocate`, read and unpinned.** Fetched 2026-11-18 by
`curl` from `git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/plain/fs/open.c?h=v6.12.109`,
HTTP 200, 1661 lines, sha256 `1a0806dbd9e83abe4a4e0e2b222af1c081d37a92b829cf8b0cd7109a1470cd5f`.
The function is `:246-347`: `offset < 0 || len <= 0` returns `-EINVAL`
(`:252-253`); mode 0 is `FALLOC_FL_ALLOCATE_RANGE` (`:266`); a file not open for
writing returns `-EBADF` (`:283-284`); an immutable inode `-EPERM` (`:292-293`);
a non-regular, non-block file `-ENODEV` (`:319-320`); `offset + len` overflowing
or past `s_maxbytes` `-EFBIG` (`:323-327`); then the file system's own
`fallocate` (`:333`). No seal test sits in this function: the seals are
`shmem_fallocate`'s (`LXSHMEMC:3485`, `:3512-3518`). The pin is owed (end of §5).

### This run's probes

Measured on this sandbox's kernel (6.12.109, `vm.memfd_noexec` 0,
`vm.overcommit_memory` 0) through CPython `ctypes` raw syscalls at the numbers
and layouts the TAL bodies issue; source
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
5. **No pool the tree makes can pass the check.** `nb-pool-create` passes flags
   0 (`sys.chiral:1183`), so at `vm.memfd_noexec = 0` every pool is born
   `F_SEAL_SEAL` and can never be sealed (S1), leaves `[0, n)` a hole until
   written, and carries no write seal.
6. **No gate.** No phase observes a pool's seals, its allocation, or a second
   view of one file.
7. **No map entry.** `tools/syscall-map/syscall-map.py`'s hand map has no
   `pool-map` face and lists `pool-create` as `memfd_create`, `ftruncate`,
   `mmap` (`:146`).

**Verdict:** a real delta, one element wide.

## 4. The shapes

SN-02 settled the seal set and the order; it closed the writable receiver
(Shape A of `f9d03cf0`), the region sealed after every writer maps (its Q), the
map-free `pread` and `pwrite` path (its R), and verification by reading
`st_blocks` or `SEEK_HOLE` (P1, P2). One axis stays open: how the read-only
region is typed beside `(Pool n)`.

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
  then the region. `E267`'s length and wrap checks on `nb-pool-read` reach the
  view unchanged.
- **Close.** `nb-pool-unmap (cell)`: base and size from the witness, then
  `nb-sys-munmap`. It zeroes nothing: `nb-pool-close`'s zero loop is a store into
  the mapping, a fault on a `PROT_READ` view and a write over the creator's bytes.
- **Receiver body**, `nb-pool-map (n, fd)`, issuing no `ti-sys` of its own; each
  syscall is a `ti-call` to a one-number helper, the E127 rule `nb-pool-create`
  follows (`sys.chiral:1159-1162`):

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
  | 4 | `a = nb-sys-fallocate fd n`; `a < 0` | `pm-err (0 - a)`: `EBADF` for an fd not open for writing (T4, `fs/open.c:283-284`), `ENOSPC` where strict overcommit refuses a page |
  | 5 | `b = nb-sys-mmap 0 n 1 1 fd 0`; `b < 0` | `pm-err (0 - b)` |
  | 6 | a fresh `[base\|size]` cell | `pm-r s cell fd` |

- **Helpers.** Four, each owning one manifest row and each answering `-9` with
  no syscall for an fd outside `[0, 2147483647]`, the bound `E298` gives
  `nb-sys-fcntl` (SPEC `:46-48`): `nb-sys-get-seals (fd)`, `ti-sys 72` at
  `ti-const 1034` and `ti-const 0`; `nb-sys-add-seals (fd)`, `ti-sys 72` at
  `ti-const 1033` and `ti-const 23`; `nb-sys-fstat-size (fd)`,
  `nb-sys-fstat-ino`'s body reading byte 48 (S9, `LXSTATH:93`);
  `nb-sys-fallocate (fd, n)`, `ti-sys 285` at `ti-const 0` mode and
  `ti-const 0` offset with `n` at the length seat (`LXSYSTBL64:297`).
  `nb-sys-fstatfs-type` and `nb-sys-mmap` are reused as built.
- **Creator.** `nb-pool-create`'s flag word goes from 0 to 11,
  `MFD_CLOEXEC | MFD_ALLOW_SEALING | MFD_NOEXEC_SEAL`; after `ftruncate(n)` it
  calls `nb-sys-fallocate fd n`; after `mmap` it calls `nb-sys-add-seals`. Each
  failure takes the `nb-arena-fail` path its other syscalls take
  (`sys.chiral:1191-1196`). The order is forced: the seal follows the map
  because `FUTURE_WRITE` refuses later writable maps (T7, `LXFGETSEALS:166`),
  and the allocation precedes it so no receiver's map of a tree pool charges or
  allocates anything. `PoolR` and the four crossings keep their types.
- **Costs.** One porttype, two sums, three externs, six TAL functions (four
  helpers of about 12 lines, the map body about 100, the unmap about 12), three
  added calls and a constant in `nb-pool-create`, four manifest rows, three table
  rows. Two more syscalls per `pool-create`, one of them allocating `n` bytes at
  once.
- **Forbids.** A receiver's write to a pool it did not create, by type: no
  crossing takes a `PoolView` to a store. A map of any file the peer can shrink,
  punch or leave sparse. A map at a size the peer chose: `n` is the receiver's
  and the peer's size is only compared. A pool resize, `GROW` being sealed.

### Shape B: the check of Shape A, the result typed `(Pool n)`

- **Form.** `pm-r` carries a `(Pool n)` over the read-only map.
- **Forbids nothing, and lies.** `pool-write` on it is a store into a
  `PROT_READ` page and `pool-close` zeroes it first: either kills the receiver
  with `SIGSEGV`. The type would admit the one act the map forbids.

### Shape C: one porttype indexed by its access

- **Form.** `(Pool n a)`, `pool-write` and `pool-close` demanding the writer's
  index, `pool-read` taking either.
- **Costs.** Every built declaration of `E120` and `E122` and every caller of
  `(Pool n)` changes for one shared `pool-read` declaration, which Shape A gets
  from the shared-wrapper precedent with one extern line and no body.
- **Forbids nothing A allows.**

### Shape D: the creator half apart

- **Form.** Leave `nb-pool-create` alone and add `pool-create-sealed`, the only
  maker of mappable pools.
- **Costs.** A second copy of `nb-pool-create`'s 55 lines, and two kinds of
  `(Pool n)` a reader cannot tell apart, one of which `pool-map` refuses; the
  flags-0 creator keeps PRB-230's inherited memfd.
- **Forbids nothing A allows.**

The tree does not settle the shape: no read-only region exists, and the
sender's flag word is measured wrong for the purpose (delta item 5). This row
takes a SPEC.

## 5. The call

- **Chosen: Shape A.** SN-02's seal set and order, a region type that carries no
  write, and the read body shared under the precedent that already routes four
  crossings to one wrapper. Shape B types a store the map forbids, Shape C
  rewrites two built elements' faces for one declaration, and Shape D duplicates
  the creator to keep a flag word the arc's own gate needs changed.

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
    prints its slot and blocks on `read` of its stdin; the front end reads
    `st_blocks` of `/proc/<pid>/fd/<slot>` (T1) as `n / 512` before the map, then
    releases it.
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
  - **no write by type.** A fixture applying `pool-write` to a `(PoolView n)`
    is refused at check, the diagnostic pinned.
  - **Mutants.** In the receiver: the `SHRINK` test dropped (a creator sealing
    17 maps); the write-bit test dropped (a creator sealing 7, T6, maps); the
    write bits tested as both (`s & 24 = 24`: ok reads `pm-unsealed 55`); the
    seal word compared whole against 55 (a creator sealing 18 reads unsealed);
    the size compare made `>=` (the 8192-on-4096 row maps); the seal read's `-22`
    sent to `pm-err`; the `fallocate` error ignored (the not-writable row maps);
    the map made `PROT_READ|PROT_WRITE` (ok reads `pm-err 1`, T3);
    `pool-view-close` routed to `nb-pool-close` (ok dies of signal 11). In the
    creator: `MFD_NOEXEC_SEAL` dropped (ok's seals read 23 at level 0);
    `MFD_CLOEXEC` dropped (ok's cloexec row); the seal word 7 (ok reads
    `pm-unsealed 39`); the seal before the map (`pool-create` fails, T7); the
    creator's `fallocate` dropped (ok's `st_blocks` row reads 0); and that
    mutant with the receiver's `fallocate` dropped as well (a second
    `st_blocks` read after `pool-map` stays 0, where with the receiver's call
    alone it reads `n / 512`, T5). The SPEC pins the red sets and slots.
  - **Parts no row reaches.** The hugetlbfs refusal: no extern makes a hugetlb
    memfd, so dropping the `f_type` test reddens no row; every other kind the
    gate stages also fails the seal read. The seals-before-size order: a
    single-threaded fixture cannot interleave a shrink between two reads. The
    strict-overcommit `SIGBUS` the receiver's `fallocate` prevents: this
    sandbox reads `vm.overcommit_memory` 0, and the `st_blocks` rows observe the
    allocation in its place. Each is held by construction and by its pin.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | What the receiver demands | RESOLVED: tmpfs `f_type`; a successful seal read with `F_SEAL_SHRINK` and a write bit, `F_SEAL_WRITE` or `F_SEAL_FUTURE_WRITE`; `st_size = n`; its own `fallocate(fd, 0, 0, n)` succeeding | SN-02: `SHRINK` stops truncation (`LXSHMEMC:1263`), only a write seal stops a punch (`:3485`), the receiver's allocation makes every page present for the file's life (`:3561-3573`, `:2379-2383`, `:2399`); the kind conjunction from `LXMEMFDC:202-210`, `:306`, `LXSHMEMC:2903`, `:3624` |
| 2 | Order of the tests | RESOLVED: `n`, kind, seals, size, `fallocate`, map | seals before size: S3, S16. `fallocate` after the write seal, so no punch can follow it, and after the size, so `offset + len = i_size`, which `GROW` permits (`LXSHMEMC:3517`; T3's `2n` refused). The map last, after every refusal |
| 3 | Which write seal | RESOLVED: either bit admitted; the creator writes `FUTURE_WRITE` | the creator keeps its pre-seal writable map under `FUTURE_WRITE` (`LXFGETSEALS:166`; P11, P12) and fails `EBUSY` under `WRITE` while it holds one (`LXFGETSEALS:155`); a foreign pool sealed `WRITE`, journald's word (`SDMEMFDUTIL:104`), is equally safe to map |
| 4 | Are `GROW` and `SEAL` demanded | RESOLVED: no, read and returned in `pm-r`; the creator writes both | growth leaves `[0, n)` present (S3); the creator seals `GROW` so the size is `(Pool n)`'s for the file's life, and `SEAL` so no holder adds a seal later |
| 5 | `st_size = n` or `>= n` | RESOLVED: equal | `n` is the protocol's size in the type; a sender whose file differs disagrees with the protocol; libwayland's `>=` (`WLSHMC:387`) serves a resizable pool, which `GROW` sealed rules out |
| 6 | Is the creator's change part of this element | RESOLVED: yes | delta item 5; the ok row needs a mappable pool, so the creator and the check constrain each other (one element, `.claude/skills/element-design/SKILL.md` §6) |
| 7 | `MFD_CLOEXEC` on the pool's memfd | RESOLVED: set, in word 11 | PRB-230 (`records/lenses/problems.md:3018-3023`, `pool-create`'s half owned here); a pool's memfd now crosses processes; the received copy already carries it (`SN3` question 7); CWE-403 (`CVCWECSV:348`). The exec path at `sys.chiral:279` stays `sys-face/SF12`'s |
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
| 18 | Pins | owed research, below | S1 to S18 and the shape's source pinned by FD-209 and SN-02; T1 to T9 and `vfs_fallocate` unpinned |

No NEEDS-AUTHOR. `records/author-calls.md` earns no row.

**Owed research**, to one `FD` row, none of it this run's: pin `fs/open.c` at
`v6.12.109` by `tools/xlat/xlat.sh` (the hash and lines in §2), which turns
`fs/open.c:252-253`, `:283-284`, `:319-320` and `:323-327` into pinned cites;
T1 to T9 re-run by the SPEC on its HEAD. Unread and not leaned on: hugetlbfs's
fault and `fallocate` paths under a write seal (`fs/hugetlbfs/inode.c` beyond
`LXHUGETLBFSC:760`), which is why the `f_type` test admits only the file system
whose guarantee SN-02 read from source.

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
| an argument truncated at the crossing | 197, 681 | PRB-202's fd truncation at `fcntl` | the four helpers bound the fd to `[0, 2147483647]` with no syscall outside it; commands, modes, offsets and seal words are constants; `st_size` is read as 64 bits and compared whole to the 64-bit `n`, which is also the `fallocate` length |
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
| a hole in a sealed pool refaulted by the receiver under strict overcommit, the receiver dying of `SIGBUS` | 400 | the receiver's own `fallocate` after the write seal and the size (`LXSHMEMC:3561-3573`, `:2399`), refused as `pm-err 28` where it cannot allocate. Gate: the two `st_blocks` rows and their mutants |
| allocation verified by reading `st_blocks` or `SEEK_HOLE`, which a sender can make lie | 345 | not done: only the receiver's `fallocate` counts (P1, P2) |
| a receiver writing a pool it did not create, by store or by upgrading its map | 732, 284 | type: `PoolView` has no store crossing; the kernel: a writable map `EPERM` and `mprotect` `EACCES` under a write seal (`LXMEMFDC:375-382`, T3) |
| a reader's close zeroing the mapping, a store into `PROT_READ` | 843, 400 | `pool-view-close` is `nb-pool-unmap`, no zero loop. Gate: the routing mutant dies of signal 11 |
| a receiver made to allocate memory by a sparse foreign pool | 400 | named limit (question 16): at most `n`, the receiver's own; cgroup answers never `SIGBUS` |
| the creator's flag word refused or reshaped by `vm.memfd_noexec` | 1188 | `MFD_NOEXEC_SEAL` in word 11 (`LXMEMFDC:338-351`, `:476-477`); seal bits tested as bits. Gate: the `MFD_NOEXEC_SEAL`-dropped mutant |

**Residue, not peer-reachable** (SN-02): a swap read error or a poisoned page
can still raise `SIGBUS`; a kernel before 6.3 fails `pool-create` (question 17).

## 6. The mint packet

- **Elements:** **one.** The porttype, the sums, the externs, the six TAL
  functions, the creator's flag word, allocation and seal call, the manifest and
  table rows constrain each other: the wrapper's tags are the sum's order, the
  check's bits are the bits the creator writes, the view's read is the pool's
  body at the pool's witness, and the gate's ok row exists only when both halves
  do.
- **Band:** `UNASSIGNED`. [[arcs/shrednet-arc]] reserves none
  (`docs/arcs/shrednet-arc.md:16-19`); `docs/decisions/decision-lane-split.md:60-61`
  takes the next free number. Measured 2026-11-18, the highest in the catalog
  and ledger is **E343**.
- **Mechanics.** The row reads `open` (`docs/arcs/shrednet-arc.md:172`); after
  the orchestrator moves it to `designed` and the audit passes,
  `pack.py shrednet/SN4 --mint` writes the two rows below.
- **Catalog row** (beside `E122` at `docs/elements/catalog.md:452`, columns
  `| E# | Element | State / location | Reference (class) | Track |`):

  `| E<NN> | `pool-map`, one writer per pool: a held `Fd` mapped `PROT_READ` `MAP_SHARED` as a read-only `(PoolView n)` only when `fstatfs` reads `TMPFS_MAGIC`, `F_GET_SEALS` succeeds with `F_SEAL_SHRINK` and a write seal set, `fstat`'s `st_size` equals `n`, and the receiver's own `fallocate(fd, 0, 0, n)` succeeds, in that order; `PoolMapR` (`pm-r` seals, view and `Fd`; `pm-kind`; `pm-unsealed` seals; `pm-size` size; `pm-err` positive errno), the `Fd` returned on every arm; `pool-view-read` on `pool-read`'s body, `pool-view-close` an unmap with no zeroing. `pool-create` makes its memfd `MFD_CLOEXEC \| MFD_ALLOW_SEALING \| MFD_NOEXEC_SEAL`, allocates `[0, n)`, maps, then seals `SHRINK \| GROW \| FUTURE_WRITE \| SEAL`, so every pool the tree mints is mappable and its creator its one writer | Not built: no read-only region, no map of a held descriptor, no seal read or add, no `fallocate`, `nb-pool-create` passes memfd flags 0. Design `docs/arcs/parts/shrednet-SN4.md` | `memfd_create(2)`, `F_GET_SEALS(2const)`, `fallocate(2)`, `mmap(2)`, `fstatfs(2)` (`SPEC`) | SH |`

- **Ledger row** (`MEM · Memory & substrate floor`, beside `E122` at
  `docs/elements/ledger.md:184`, columns `| E# | Module | State | Title | Cites | Track |`):

  `| E<NN> | pool | design | `pool-map`: `(porttype PoolView (n I64))`, `PoolMapR` and `PoolViewReadR` in `pool.port`; `nb-pool-map` refuses `n <= 0`, then calls `nb-sys-fstatfs-type` (138), `nb-sys-get-seals` (72, command 1034), `nb-sys-fstat-size` (5, byte 48), `nb-sys-fallocate` (285, mode 0, offset 0), `nb-sys-mmap` (9, `PROT_READ`), testing the tmpfs magic, the seal read's `-22`, the `SHRINK` bit and the write bits as bits, `st_size = n` and the allocation, and assembles the five-arm sum via `ti-cona` with the `Fd` on every arm; `pool-view-read` routed to `nb-pool-read`, `pool-view-close` to `nb-pool-unmap`; `nb-pool-create`'s memfd flags 11, `nb-sys-fallocate` after `ftruncate`, `nb-sys-add-seals` (72, command 1033, word 23) after `mmap`; four manifest rows, each helper bounding its fd; three `crossing-wraps` rows. Gate, one process: ok (seals 55, the view reads the creator's later write, close leaves the pool intact, cloexec, `st_blocks`), size, kind by `f_type` and by the seal read, unsealed (`/dev/shm`), not writable (`pm-err 9`), no write by type; creator and receiver mutants | →`shrednet/SN4` | SH |`

- **Size.** Seven files and one generated doc, the fixpoint dominating.

  | file | change | lines | basis |
  |---|---|---|---|
  | `lib/ports/pool.port` | `PoolView`, `PoolMapR`, `PoolViewReadR` with comments stating the tags, the order of the tests and the one-writer rule; three externs after `pool-close` (`:31`); the header (`:1-8`) names the view and the seals | about 28 | `PoolR` and `PoolReadR` with their comments are 7 lines (`:15-19`) |
  | `lib/lowering/tal/sys.chiral` | `nb-sys-get-seals-t`, `nb-sys-add-seals-t`, `nb-sys-fstat-size-t`, `nb-sys-fallocate-t`, `nb-pool-map-t`, `nb-pool-unmap-t` with header comments; `nb-pool-create-t`'s flag constant and two guarded calls; six `sys-lib` entries (`:2917-2921`) | about 190 | a helper with the fd bound is about 12 (`E298`'s `nb-sys-fcntl`, SPEC `:242-265`, is 24 for two commands); `nb-sys-fstat-ino` is 11 (`:697-707`); `nb-pool-close` is 13 (`:1288-1300`); the map body is `nb-pool-create`'s 52 lines (`:1173-1224`) with four more tests; each guarded call in the creator is about 8 |
  | `lib/lowering/tal/target-linux.manifest` | `nb-sys-get-seals -> 72`, `nb-sys-add-seals -> 72`, `nb-sys-fstat-size -> 5`, `nb-sys-fallocate -> 285` | 4 | `nb-sys-fstat-ino -> 5` beside `nb-sys-fcntl -> 72` is the precedent for a second name on one number (`:25`, `:70`) |
  | `lib/lowering/tal/crossing-wraps.chiral` | `(pair "pool-map" "nb-pool-map")`, `(pair "pool-view-read" "nb-pool-read")`, `(pair "pool-view-close" "nb-pool-unmap")` after `pool-close` (`:62`) | 3 | the shared-wrapper rows `:51-53` |
  | `tools/syscall-map/syscall-map.py`, and `docs/definitions/syscall-map.md` regenerated with `--md` | `"pool-map": ["fstatfs", "fcntl", "fstat", "fallocate", "mmap"]`, `"pool-view-read": []`, `"pool-view-close": ["munmap"]`; `"pool-create"` gains `"fallocate"` and `"fcntl"` (`:146`) | 3, and the generated doc | `E199`'s and `E339`'s entry edits |
  | gate | fixtures under `tools/test/samples/e<NN>/`, one check-refusal fixture, judge `prog/gate-pool-map.chiral`, front end `tools/test/pool-map.sh` holding the `st_blocks` reads, one `run_phase` line at the next free phase | about 560 | `SN3`'s gate estimate is 520 with a mutant sender (`docs/arcs/parts/shrednet-SN3.md:399`); this one needs no socket, adds a blocked fixture the front end reads through `/proc`, and carries creator and receiver mutants |

  `sys.chiral`, the manifest, the table and `pool.port` sit in
  `prog/compiler.prog`'s closure, so the build rule runs: generations from one
  blob until two consecutive agree, each through `tools/contain/contain.sh`, a
  stop at `C4`. One lib-touching build in flight at a time.

  **Build order.** No dependency on `E199` or `E339`: the gate maps a pool's own
  descriptor. Shared text, rebased by whichever lands second: with `E298`, the
  `sys-lib` run, its reach row's key count (`R`'s want, SPEC `:479`), which this
  element raises by three, and its admission table (`:393-402`), which must admit
  the key `pool-view-close` for `munmap` 11 argument 0 from the view's own
  witness, as it admits `pool-close`, and list `fstat` 5 argument 1 for
  `nb-sys-fstat-size`'s fresh cell; with `E267`, the pool bodies' neighbourhood
  in `sys.chiral` (`nb-pool-read`, which this element routes a second key to and
  does not edit); with `E339`, `syscall-map.py`'s hand map. A build on an older
  base is re-run on HEAD before it lands.

- **Related:** [[arcs/shrednet-arc]] requirement 1; `shrednet/SN3` (`E339`),
  `SN5`, `SN7`, `SN10`, `SN41`; `substrate-floor/SU10` (`E122`), `SU11` (`E120`);
  `memory-discipline/M15`, `M16` (`E298`); `E267`; `lowering-and-emit/LE41`
  (`E300`); `sys-face/SF5`, `SF12`; [[banks/attack-position]] Shard 7;
  [[banks/memory]]; [[banks/port]].

**Owed by the orchestrator, none of it this run's:**

- the owed research above, to one `FD` row;
- Shard 7's rows at `docs/banks/attack-position.md:250` and `:313-319` restated
  against this design (`:315` and `:317` changed), its double-fetch row (`:237`)
  pointed here, and the six added classes to Shard 7 and
  `docs/definitions/bug-classes.md`;
- `memory-discipline/M15`'s row (`docs/arcs/memory-discipline-arc.md:238`)
  naming `pool-view-read` beside `pool-read` (question 12);
- `SN41`'s naming table (`docs/arcs/parts/shrednet-SN41.md:259-260`) gaining
  question 14's names, and its question 7 citations into this file
  (`:270`), which name lines of `f9d03cf0`; `pool-create-sealed` is now a
  rejected shape's name (Shape D);
- the roster rows `SN5` (`docs/arcs/shrednet-arc.md:173`, *"sealed against
  shrinking"*) and `SN7` (`:175`, a bus over one `(Pool n)`) re-spelled to one
  lane per writer, as SN-02 hands on.

⚑ *2026-11-18: re-run from `open` after revisit SN-02 (`records/shrednet.md:26`),
which reopened the previous design on FD-209 (`records/findings.md:6132`).
Citations into this file by line from before the re-run (`records/shrednet.md:31`,
`records/findings.md:6135`, `docs/arcs/parts/shrednet-SN41.md:270`) name lines
of `f9d03cf0`.*
