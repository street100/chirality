---
row: shrednet/SN4
arc: shrednet
title: "`pool-map`: a received descriptor mapped `MAP_SHARED` as `(Pool n)` only when it names a tmpfs memfd sealed against shrinking whose size is `n`, read seals first; the creator's pool sealed at birth so a pool the tree makes is one the tree can map"
kind: port
origin: new
req: 1
status: draft
updated: 2026-11-18
---

# shrednet/SN4: `pool-map`

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

This file was written by hand from the bundle `python3 tools/pack/pack.py
shrednet/SN4` prints. `--start` was not run, because it moves the roster row's
state cell in `docs/arcs/shrednet-arc.md` and this run does not edit the arc.
The row still reads `open` (`docs/arcs/shrednet-arc.md:172`); the orchestrator
flips it.

## 1. The obligation

- **The row** (`docs/arcs/shrednet-arc.md:172`): a program holding a received
  `Fd` maps it as a `(Pool n)` it can read and write, shared with the sender, and
  the map is made only when the kernel guarantees that every byte of `[0, n)`
  stays backed for the life of the mapping. Any other descriptor comes back to the
  caller unharmed.
- **Serves:** requirement 1, *"One connection. Two independently started
  programs exchange a typed value through a connection on one machine"*
  (`docs/arcs/shrednet-arc.md:138-141`). `SN5`'s gate passes *"a pool whose memfd
  is sealed against shrinking, by fd"* and names this row (`:173`); `SN7`'s
  local bus is a `(Pool n)` both ends hold (`:175`).
- **Closes** `SN3`'s deferred question 11, the kind of a received descriptor
  (`docs/arcs/parts/shrednet-SN3.md:325`, `:364`), and the Shard 7 row that
  names this row as its holder (`docs/banks/attack-position.md:250`).
- **Goal:** [[goals/own-web]] condition 3, Shrednet, the reach.

## 2. What the tree holds

Measured in the working tree 2026-11-18 at `5ef2a4c5` unless a line dates
itself otherwise.

**Banks.** [[banks/memory]] carries `(Pool n)` as space with its capacity in the
type (`docs/banks/memory.md:45`). [[banks/port]] Shard 8 holds the socket registry the descriptor arrives
through. [[banks/capability]] carries the fd-passing crossing as the cross-node
half of moving authority (`docs/banks/capability.md:216`). [[banks/attack-position]]
Shard 7 (`docs/banks/attack-position.md:224-251`) is the position this primitive
occupies, swept 2026-11-08 and widened by `SN3`; its double-fetch row names
`pool-create`'s `MAP_SHARED` mapping as an open shared-memory crossing (`:237`)
and its kind row names this row (`:250`). No bank names memfd sealing; the
concept is one crossing's check and the region bank holds the region, so no new
bank is owed.

| what exists | where | rung |
|---|---|---|
| the region: `(porttype Pool (n I64))`, `PoolR` carrying the pool and its memfd as two linear fields | `lib/ports/pool.port:13`, `:15` | IMPLEMENTED (`substrate-floor/SU10`, `E122`) |
| the four crossings, the bound erased on three | `lib/ports/pool.port:26-31`; rows `lib/lowering/tal/crossing-wraps.chiral:59-62` | IMPLEMENTED (`SU10`, `SU11`, `E122`, `E120`) |
| `nb-pool-create`: `memfd_create` with **flags 0**, `ftruncate(n)`, `mmap(0, n, PROT_READ\|PROT_WRITE, MAP_SHARED, fd, 0)`, a 16-byte `[base\|size]` witness cell, `size <= 0` and every syscall failure to `nb-arena-fail` | `lib/lowering/tal/sys.chiral:1170-1224`, the flags at `:1183` | BUILT |
| the witness readers and the bounded copies: `nb-pool-write` and `nb-pool-read`, each one `nb-copy` between the mapping and a fresh or caller cell | `lib/lowering/tal/sys.chiral:1226-1258`, `:1260-1263` | BUILT; the length and wrap checks are PRB-180 and PRB-181 (`records/lenses/problems.md:2495`, `:2509`), owned by `E267` (`docs/elements/ledger.md:520`, `design`) |
| `nb-pool-close`: zeroes `[base, base+n)` byte by byte, then `munmap` | `lib/lowering/tal/sys.chiral:1268-1300` | BUILT |
| the floor helpers this body composes: `nb-sys-memfd` (319), `nb-sys-ftruncate` (77), `nb-sys-mmap` (9), `nb-sys-fcntl` (72), `nb-sys-fstat-ino` (5, `st_ino` at byte 8 of a fresh 144-byte cell), `nb-sys-fstatfs-type` (138, `f_type` at byte 0 of a fresh 120-byte cell) | `lib/lowering/tal/sys.chiral:75-83`, `:88-91`, `:99-102`, `:214-217`, `:697-707`, `:711-721`; manifest `lib/lowering/tal/target-linux.manifest:25`, `:27`, `:41`, `:44`, `:70`, `:71` | BUILT (`E28`, `E121`, `E257`) |
| the program-level `fcntl`, raw integers in and out | `lib/ports/fd.port:36`; row `crossing-wraps.chiral:54` | BUILT (`E121`) |
| `E298`'s closed command table at `nb-sys-fcntl`: `F_GETFD` and `F_SETFD` alone, every other command `-22` with no syscall, the fd bounded to `[0, 2147483647]` | `docs/elements/specs/E298-cell-kernel-writes-region-buffer-SPEC.md:46-48`, `:112`, the body at `:242-265` | SPEC audited (`:6`), unbuilt |
| `E298`'s reach rule: a key passes when every parameter it hands to a kernel pointer seat is in a closed table; `pool-create` reaches `mmap` with a `ti-const 0` address | the same SPEC `:393-422` | SPEC audited, unbuilt |
| the descriptor's arrival: `sock-recv-fd`, `MSG_CMSG_CLOEXEC` on every receive, one `Fd` per message, its kind unchecked | `docs/arcs/parts/shrednet-SN3.md:184-226`, question 11 at `:325`; `E339`, `docs/elements/catalog.md:770` | SPEC (`docs/elements/specs/E339-sock-recv-fd-lowers-one-SPEC.md`, untracked) |
| the descriptor's departure: `sock-send-fd` | `lib/ports/sock.port:68`; `E199` | SEEDED |
| close-on-exec at memfd: `sys-face/SF5`'s §2 states `MFD_CLOEXEC` on memfd since `E110` | `docs/arcs/parts/sys-face-SF5.md:67` | **contradicted**: both memfd callers pass flags 0 (`sys.chiral:279`, `:1183`) |
| filesystem magics, pinned | `LXMAGIC612109:18` `TMPFS_MAGIC 0x01021994`, `:19` `HUGETLBFS_MAGIC 0x958458f6`, `:87` `PIPEFS_MAGIC`, `:89` `SOCKFS_MAGIC`, `:104` `SECRETMEM_MAGIC` (FD-150's pin, `records/findings.md:5005`) | reference, pinned |
| `mmap(2)`, pinned | `KEMMAP2:106-108` (`MAP_SHARED` visible to every process mapping the file), `:459-460` (closing the fd does not unmap), `:494-505` (`EACCES` for `MAP_SHARED` with `PROT_WRITE` on an fd not open `O_RDWR`), `:610-613` (`EPERM`, *"prevented by a file seal"*), `:640-642` (`SIGBUS` on a page beyond the end of the file) (FD-147's pin, `records/findings.md:4905`) | reference, pinned |
| syscall numbers | `LXSYSTBL64:17` fstat 5, `:21` mmap 9, `:84` fcntl 72, `:150` fstatfs 138, `:297` fallocate 285, `:331` memfd_create 319 | reference, pinned |
| a map of a received descriptor | `grep -rn 'pool-map\|F_GET_SEALS\|F_SEAL\|MFD_ALLOW_SEALING' lib/ prog/ tools/` returns nothing | none |

### What the kernel does, measured

FD-206 (`records/findings.md:6049`) pins the unix-socket ABI and covers none of
this row's: memfd sealing, `fstat`, `fstatfs` on a memfd, and the fault path of
a shared mapping are outside it. The readings below were measured on this
sandbox's kernel (6.12.109, the version FD-206 pins) through CPython `ctypes`
raw syscalls, the same numbers and layouts the TAL body will issue; probe
sources sit in the session scratchpad, outside the repo. Each is **measured,
unpinned**, and the pins are owed (end of §5).

| # | probe | result |
|---|---|---|
| S1 | `memfd_create` flags 0, then `F_GET_SEALS` (1034) and `F_ADD_SEALS` (1033) `F_SEAL_SHRINK` | `1` (`F_SEAL_SEAL` alone), then `EPERM`. **Today's `pool-create` makes a memfd nothing can seal** |
| S2 | flags `MFD_ALLOW_SEALING` (2), `ftruncate 4096`, add `SHRINK\|GROW\|SEAL` (7) | seals read `0`, then `7`; `ftruncate` smaller `EPERM`, larger `EPERM`; adding `F_SEAL_WRITE` `EPERM` |
| S3 | `SHRINK` alone | growth succeeds, a shrink to the old size fails `EPERM`: seals only add |
| S4 | unsealed memfd mapped 8192, a child shrinks it to 0 and touches page 2 | **`SIGBUS`** (signal 7), `KEMMAP2:640-642` |
| S5 | the same with `SHRINK` sealed | the shrink fails `EPERM`, the touch reads |
| S6 | `F_GET_SEALS` on a pipe, a socket, a file on the scratch filesystem, `/dev/null`, a directory, `memfd_secret` | `EINVAL` each; fd 9999 `EBADF` |
| S7 | `fstatfs` `f_type` on the same | pipe `0x50495045`, socket `0x534f434b`, scratch file `0x65735546`, `memfd_secret` `0x5345434d`; **`/dev/null` and `/dev/shm` read `0x01021994`, `TMPFS_MAGIC`** (devtmpfs); a plain memfd `0x01021994`; a hugetlb memfd `0x958458f6` |
| S8 | a file created under `/dev/shm` | seals `1`, adding `SHRINK` `EPERM`: a tmpfs file is born sealed against sealing |
| S9 | `fstat` raw into a 144-byte cell | `st_size` at byte 48 equals `os.fstat`'s, 64 bits read |
| S10 | `F_SEAL_WRITE` added with no mapping, then `mmap` `MAP_SHARED` `PROT_READ\|PROT_WRITE` | `EPERM`; `PROT_READ` alone maps (`KEMMAP2:610-613`) |
| S11 | a writable shared map held, then add `F_SEAL_WRITE`, then `F_SEAL_FUTURE_WRITE` | `EBUSY`, then `0`; a new writable shared map `EPERM`; the old map stays writable |
| S12 | the sealed memfd reopened `O_RDONLY` through `/proc/self/fd` | seals readable (`2`); writable shared `mmap` `EACCES` (`KEMMAP2:494-505`) |
| S13 | `fallocate(PUNCH_HOLE\|KEEP_SIZE)` on a tmpfs memfd sealed 7 and mapped | allowed; the punched page reads zeros through the map, the next page keeps its bytes; no fault |
| S14 | **a hugetlb memfd sealed 7 and mapped `MAP_SHARED`, the sender punches the page, another mapping takes the freed huge page, the receiver touches** | **`SIGBUS`** (signal 7). One huge page reserved for the probe, released after |
| S15 | a hugetlb memfd with no huge pages, `mmap` | `ENOMEM` at the map |
| S16 | `fstat` first (8192), the file shrunk to 4096, then `SHRINK` added and read | seals `2`, size now 4096: **a size read before the seals is stale**, and a map of 8192 would fault on page 2 (S4) |
| S17 | seals and size of a sealed memfd passed over `SCM_RIGHTS` | the receiver reads the sender's seals and size: one open file |
| S18 | a 100-byte sealed memfd mapped 100 bytes | maps; bytes past 100 in the same page read zero |

Three conclusions bound the design:

- **`SHRINK` is not enough by itself.** On hugetlbfs a hole punched under every
  seal but `WRITE` refaults from the shared huge-page pool and dies of `SIGBUS`
  when the pool is empty (S14). On tmpfs the same punch refaults a zero page
  (S13). So the check needs the file system as well as the seal.
- **Neither test alone names the kind.** `f_type` admits `/dev/null` as tmpfs
  (S7), and `F_GET_SEALS` admits a hugetlb memfd (S2 on hugetlbfs, S14). Their
  conjunction admits a memfd on shmem and nothing else measured: a tmpfs file is
  born `F_SEAL_SEAL` and can never gain `SHRINK` (S8).
- **Seals before size.** Seals only add (S3), so `SHRINK` read at time t holds
  for every later time, and a size read after it can only grow. A size read
  before it is stale (S16).

### Prior art

`records/findings.md` holds no row on memfd sealing, `F_GET_SEALS`, `SIGBUS` on
a shared mapping, or hugetlbfs (`grep -n -i 'memfd\|SIGBUS\|F_SEAL\|hugetlb'`,
2026-11-18: one hit, FD-150, on `fstatfs` for pidfs). Three published designs
meet this fork, read from memory and **unpinned**:

- **Sealing as the receiver's precondition.** The memfd interface was added so
  a receiver can map a descriptor from an untrusted peer without trapping
  `SIGBUS` (`memfd_create(2)` and `fcntl(2)`'s file-sealing section). systemd's
  journald accepts a client's memfd over its native socket only when it is
  sealed, checks the size, then maps it (`src/journal/journald-native.c`, with
  `memfd_get_sealed` in `src/basic/memfd-util.c`).
- **Trapping the fault.** libwayland's `wl_shm` takes unsealed pools and
  installs a `SIGBUS` handler that maps anonymous zero pages over a pool the
  client shrank (`src/wayland-shm.c`, `wl_shm_buffer_begin_access`).
- **The hugetlbfs case** (S14) was found by this design's probes; no published
  check against it was located.

## 3. The delta

1. **No face.** `lib/ports/pool.port` declares no map of a held descriptor and no
   result sum for one (`:13-31`).
2. **No body.** Nothing reads a descriptor's seals, its file system's magic, or
   its size, and nothing maps a descriptor the program did not create.
3. **No route, no permits.** `crossing-wraps.chiral` has no `pool-map` row
   (`:59-62`), and the manifest has no row for a seal read, a seal add, or an
   `fstat` that answers the size (`target-linux.manifest:25`, `:70`).
4. **No pool the tree makes can pass the check.** `nb-pool-create` passes flags
   0 to `memfd_create` (`sys.chiral:1183`), so every pool the tree mints is born
   `F_SEAL_SEAL` and can never be sealed (S1). A map that demands `SHRINK` then
   accepts nothing the tree produces, and `SN5`'s sealed pool has no producer.
5. **No gate.** No phase observes a pool's seals or a second view of one file.
6. **No map entry.** `tools/syscall-map/syscall-map.py`'s hand map has no
   `pool-map` face and lists `pool-create` without `fcntl` (`:145-146`).

The roster row's sketch needs four corrections that §2 measured:

- **The seal read takes its own floor helper.** The row reads `F_GET_SEALS`
  *"through the existing `fcntl` crossing (`lib/ports/fd.port:36`)"*. That
  crossing takes a raw `I64`, which a linear `Fd` does not give, and `E298`
  closes `nb-sys-fcntl` to `F_GETFD` and `F_SETFD`, answering `-22` to command
  1034 with no syscall (`E298` SPEC `:46-48`, `:112`). A helper issuing its own
  `ti-sys 72` at constant command 1034 passes `E298`'s reach rule, since its
  only parameter is the fd at a non-pointer seat (`:393-402`).
- **`SHRINK` and the size are not sufficient.** S14: the file system must be
  tmpfs as well.
- **The order is part of the contract**: kind, then seals, then size, then map
  (S16).
- **"Their four crossings are untouched" cannot hold for `pool-create`'s flag
  word** (delta item 4). The row's phrase is a session sketch; no author quote
  carries it (`docs/arcs/shrednet-arc.md:172`). The other three bodies and all
  four declarations stay untouched.

**Verdict:** a real delta, one element wide.

## 4. The shapes

Three axes are open: what the receiver demands before it maps, what the result
sum holds, and where a sealed pool comes from.

### Shape A: kind, seals, size, then map; five arms; every pool sealed at birth

- **Face.**

  ```
  (data PoolMapR ((n I64))
    (pm-r        (seals I64) (1 pool (Pool n)) (1 fd Fd))   ; mapped; the seal word read
    (pm-kind     (1 fd Fd))                                 ; not a memfd on shmem
    (pm-unsealed (seals I64) (1 fd Fd))                     ; F_SEAL_SHRINK clear
    (pm-size     (size I64) (1 fd Fd))                      ; st_size other than n
    (pm-err      (errno I64) (1 fd Fd)))                    ; a syscall failed; errno positive
  (extern pool-map (=> (w n I64) (1 f Fd) (PoolMapR n)))
  ```

  Tags in declaration order, 0 to 4: the success arm first as in `PoolR`,
  `RecvFdR` and `SendFdR`, the refusals in the order the body tests them, the
  error arm last as in `RecvFdR` (`docs/arcs/parts/shrednet-SN3.md:190-199`).
  Every arm returns the `Fd`.

- **Body**, `nb-pool-map (n, fd)`, issuing no `ti-sys` of its own; each syscall
  is a `ti-call` to a one-number helper, the E127 rule `nb-pool-create` follows
  (`sys.chiral:1159-1162`):

  | step | test | arm |
  |---|---|---|
  | 0 | `n <= 0` | `pm-err 22`, no syscall |
  | 1 | `t = nb-sys-fstatfs-type fd`; `t < 0` | `pm-err (0 - t)` |
  | 1 | `t` other than `0x01021994` | `pm-kind` (hugetlbfs S14, pipe, socket, disk file S7) |
  | 2 | `s = nb-sys-get-seals fd`; `s = -22` | `pm-kind` (a tmpfs inode that is no shmem file: `/dev/null`, S6, S7) |
  | 2 | `s < 0` otherwise | `pm-err (0 - s)` |
  | 2 | `s & 2 = 0`, the `F_SEAL_SHRINK` bit tested alone | `pm-unsealed s` (a tmpfs file S8; a memfd made without `MFD_ALLOW_SEALING` S1) |
  | 3 | `z = nb-sys-fstat-size fd`; `z < 0` | `pm-err (0 - z)` |
  | 3 | `z` other than `n` | `pm-size z` |
  | 4 | `b = nb-sys-mmap 0 n 3 1 fd 0`; `b < 0` | `pm-err (0 - b)`: `EPERM` for a write seal (S10, S11), `EACCES` for an fd not open read-write (S12), `ENOMEM` (S15) |
  | 5 | a fresh `[base\|size]` cell, `nb-pool-create`'s witness (`sys.chiral:1209-1216`) | `pm-r s cell fd` |

  Three new helpers, each owning one manifest row: `nb-sys-get-seals (fd)`
  issues `ti-sys 72` with `ti-const 1034` and `ti-const 0`;
  `nb-sys-add-seals (fd)` issues `ti-sys 72` with `ti-const 1033` and
  `ti-const 7`; `nb-sys-fstat-size (fd)` is `nb-sys-fstat-ino` reading byte 48
  (S9). Each answers `-9` with no syscall for an fd outside `[0, 2147483647]`,
  the bound `E298` gives `nb-sys-fcntl` (SPEC `:46-48`). `nb-sys-fstatfs-type`
  is reused as built.

- **Sender.** `nb-pool-create`'s flag word goes from 0 to
  `MFD_CLOEXEC | MFD_ALLOW_SEALING` = 3, and after `ftruncate(n)` succeeds it
  calls `nb-sys-add-seals`, a failure taking the `nb-arena-fail` path its other
  syscalls take (`sys.chiral:1191-1196`). Every pool is then sealed
  `SHRINK | GROW | SEAL` before it is mapped: its size is `n` for the file's life,
  which `(Pool n)` already states, and no holder can add a seal later.

- **Costs.** One sum, one extern, four TAL functions (three helpers of about 12
  lines, the wrapper about 80), a two-line change and one call in
  `nb-pool-create`, three manifest rows, one table row. One more syscall per
  `pool-create`. Every caller of `pool-map` cases five arms.
- **Forbids.** A map of a pool whose size the sender may still shrink or whose
  pages the sender can withdraw: a tmpfs file, an unsealed memfd, a hugetlbfs
  memfd. A map at a size the peer chose: `n` is the receiver's argument and the
  peer's size is only compared. A future pool resize: `GROW` is sealed at birth,
  so a resize crossing would need a creator of its own, which the fixed `n` in
  `(Pool n)` already requires.

### Shape B: Shape A with two arms

- **Form.** `pm-r` and `pm-err (code I64) (1 fd Fd)`, the refusals encoded as
  chosen errno values (`EINVAL` for a wrong kind, `EPERM` for missing seals,
  `EMSGSIZE` for the size).
- **Forbids nothing A allows, and conflates.** `EPERM` is also what `mmap`
  returns for a write seal (S10), and `EINVAL` what `F_GET_SEALS` returns, so one
  value carries two meanings: Shard 7's class at `docs/banks/attack-position.md:236`.

### Shape C: map unchecked, trap the fault

- **Form.** libwayland's (§2 prior art): map any descriptor, and survive a
  shrinking sender by a `SIGBUS` handler that maps zero pages over the hole.
- **The tree forbids it.** No handler other than `SIG_DFL` or `SIG_IGN` has a
  sound form here, since the runtime installs signals with `sa_flags` 0, and
  `E298` stores the handler from a constant for that reason (`E298` SPEC `:114`).

### Shape D: demand `F_SEAL_WRITE`, map read-only

- **Form.** The receiver requires `WRITE` as well, maps `PROT_READ`, and returns
  a read-only region type; the bytes cannot change after the check, so no read
  of them can race a write, and a hole cannot be punched.
- **Costs.** A new porttype beside `Pool`, with no `pool-write`. The sender must
  unmap before it can seal `WRITE` (S11's `EBUSY`), so it gives up its own view.
- **Forbids the bus.** `SN7`'s local bus is a region both ends write
  (`docs/arcs/shrednet-arc.md:175`), and `SN5` passes a pool *"sealed against
  shrinking"* (`:173`). This is a different obligation, a one-shot immutable
  hand-off, and no row asks for it.

### Shape E: Shape A, the sender half apart

- **Form.** Leave `nb-pool-create` alone and add a fifth crossing,
  `pool-create-sealed`, the only maker of mappable pools.
- **Costs.** A second copy of `nb-pool-create`'s 55 lines, and two kinds of
  `(Pool n)` a reader cannot tell apart, one of which `pool-map` refuses.
- **Forbids nothing A allows.**

The tree does not settle the shape: no map of a held descriptor exists, and the
sender's flag word is measured wrong for the purpose (S1). This row takes a SPEC.

## 5. The call

- **Chosen: Shape A.** The kind test is the conjunction S6, S7 and S14 force;
  the order is S16's; the five arms are `SN3`'s pattern, each refusal one
  meaning and the `Fd` returned on every arm. Shape B conflates two `EPERM`s,
  Shape C is unconstructible here, Shape D forbids the bus the arc needs, and
  Shape E duplicates the creator to keep a flag word the arc's own gate needs
  changed. Sealing every pool at birth puts `(Pool n)`'s fixed size into the
  kernel, where every holder of the descriptor is bound by it.

- **The gate.** Native, on `SN3`'s form: fixtures built by the compiler under
  test, a judge declaring no `extern`. One process suffices, because `pool-map`
  reads the descriptor and not its history: a pool's own `Fd` mapped a second
  time is a second view of one file, which is what a receiver holds. The
  two-process path stays `SN5`'s. Descriptor numbers are predicted and checked
  free first, as `SN3`'s gate does.
  - **ok.** `pool-create 4096`, 16 bytes written, `pool-map 4096` on its `Fd`:
    `pm-r` with seals 7; the 16 bytes read through the second view; a byte
    written through the second view read through the first, and the reverse.
    `fd-cloexec?` (`lib/protocol/term.chiral:188`, `F_GETFD`, which `E298`
    keeps) on the created descriptor's slot reads 1.
  - **size.** `pool-map 8192` and `pool-map 2048` on a 4096 pool: `pm-size 4096`
    each. `pool-map 0`: `pm-err 22`.
  - **kind.** `adopt-fd` over `open-ro "/proc/self/exe"`: `pm-kind` by `f_type`.
    `adopt-fd` over `open-rw "/dev/null"`: `pm-kind` by the seal read (S7's
    tmpfs magic, S6's `EINVAL`).
  - **unsealed.** `adopt-fd` over `open-create` of a file under `/dev/shm`:
    `pm-unsealed 1` (S8). The front end removes the file.
  - **read-only.** `adopt-fd` over `open-ro` of `/proc/self/fd/<k>`, `k` the
    pool's slot: `pm-err 13` (S12).
  - **write-sealed.** A mutant creator adding `F_SEAL_FUTURE_WRITE` (seal word
    23): `pm-err 1` (S11).
  - **Mutants.** The `SHRINK` test dropped (unsealed row maps); the seal word
    compared whole against 7 (a mutant creator sealing 2 reads `pm-unsealed`);
    the size compare made `>=` (the 8192-on-4096 row maps, then faults); the seal
    read's `-22` sent to `pm-err` (the `/dev/null` row reads `pm-err 22`);
    `MFD_ALLOW_SEALING` dropped from the creator (ok reads `pm-unsealed 1`);
    `MFD_CLOEXEC` dropped (ok's cloexec row); the seal word added as 2 (ok's seals
    field reads 2). The SPEC pins the red sets and slots.
  - **Parts no row reaches.** The hugetlbfs refusal: no extern makes a hugetlb
    memfd and a host without reserved huge pages cannot stage S14; dropping the
    `f_type` test reddens no row, since every other kind the gate can stage also
    fails the seal read. The seals-before-size order: a single-threaded fixture
    cannot interleave a shrink between the two reads. Both are held by
    construction and by S14 and S16, re-run by the SPEC on its HEAD.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | What the receiver demands | RESOLVED: tmpfs `f_type`, a successful seal read with `F_SEAL_SHRINK`, `st_size = n` | S4, S5 (`SHRINK` stops the shrink fault); S14 (hugetlbfs faults under every seal but `WRITE`); S7, S6 (each test alone admits a wrong kind) |
| 2 | Order of the tests | RESOLVED: kind, seals, size, map | S3 (seals only add), S16 (a size read first is stale) |
| 3 | Does `WRITE` matter | RESOLVED: not demanded; a write-sealed fd is refused by `mmap` as `pm-err 1` | memory safety needs `SHRINK` on tmpfs alone (S5, S13); `WRITE` and `FUTURE_WRITE` forbid the writable shared map `(Pool n)` needs (S10, S11; `KEMMAP2:610-613`), and demanding them forbids the bus (Shape D). The double fetch they would remove is held by the copy (the position table) |
| 4 | Are `GROW` and `SEAL` demanded | RESOLVED: no, read and returned in `pm-r` | growth leaves `[0, n)` backed (S3); a foreign sender sealing `SHRINK` alone is safe to map. The creator writes both so the size is final and no holder adds `FUTURE_WRITE` later to refuse a third party's map (S11) |
| 5 | `st_size = n` or `>= n` | RESOLVED: equal | `n` is the protocol's size in the type; a sender whose file differs disagrees with the protocol, and a later growth stays harmless (S3) |
| 6 | Is the sender's flag word part of this element | RESOLVED: yes | delta item 4; the gate's ok row needs a mappable pool, so the creator and the check constrain each other (one element, `.claude/skills/element-design/SKILL.md` §6) |
| 7 | `MFD_CLOEXEC` on the pool's memfd | RESOLVED: set, in the same word | `SF5`'s §2 states it holds since `E110` (`docs/arcs/parts/sys-face-SF5.md:67`) and the code contradicts it (`sys.chiral:1183`); a pool's memfd now crosses processes; the received copy already carries it (`SN3` question 7); CWE-403 (`CVCWECSV:348`) |
| 8 | Does the ok arm keep the `Fd` | RESOLVED: yes | `PoolR`'s shape (`lib/ports/pool.port:15`); closing it does not unmap (`KEMMAP2:459-460`), and a holder forwarding the bus needs it |
| 9 | `n` refined `> 0` at the type | RESOLVED: plain `(w n I64)`, `n <= 0` answered `pm-err 22` | `pool-create`'s precedent (`lib/ports/pool.port:26`); `E267`'s SPEC audit found a refinement on a raw extern refuses every computed length the kernel cannot prove, with no run-time fallback (`docs/arcs/memory-discipline-arc.md:238`) |
| 10 | Does `PoolMapR` carry `SN1`'s index | RESOLVED: no | `SN1`'s index rides shrednet types (`docs/arcs/shrednet-arc.md:169`); `PoolMapR` is a substrate sum beside `PoolR`, as `SN3` question 8 rules for `RecvFdR` |
| 11 | `pool-close` on a shared pool zeroes the bytes every holder sees (`sys.chiral:1268-1300`) | DEFERRED: `shrednet/SN7` | grants no new power: the holder could write the zeros through `pool-write`. Which end closes last is the bus's protocol, `SN7`'s (`docs/arcs/shrednet-arc.md:175`); this element's gate reads each view before it closes |
| 12 | A peer-written length driving a fatal bounds check: `nb-pool-read` exits `-22` on an out-of-range offset (`sys.chiral:1260-1263`) | DEFERRED: `memory-discipline/M15` | the refined surface over the raw reads (`docs/arcs/memory-discipline-arc.md:238`); the raw arms' length and wrap checks are `E267`'s (PRB-180, PRB-181) |
| 13 | Tags written as literals in the new `ti-cona` bodies | DEFERRED: `E300` (`lowering-and-emit/LE41`) | PRB-190; `SN3` question 9 takes the same deferral |
| 14 | Pins for S1 to S18 | owed research, below | FD-206 covers none of them (§2) |

No NEEDS-AUTHOR. `records/author-calls.md` earns no row.

**Owed research**, to one `FD` row with `tools/xlat/xlat.sh` pins, none of it
this run's: `memfd_create(2)` and `fcntl(2)`'s file-sealing section at
`man-pages-6.20`; at `v6.12.109`, `mm/memfd.c` (`memfd_fcntl`, `F_GET_SEALS`
returning `-EINVAL` off shmem and hugetlbfs, the `F_SEAL_SEAL` default),
`mm/shmem.c` (the seal checks on `ftruncate` and punch, `shmem_statfs`'s
`TMPFS_MAGIC`, the fault on a hole), `mm/hugetlb.c` and `fs/hugetlbfs/inode.c`
(reservation at `mmap`, the punch that drops it, the fault that returns
`VM_FAULT_SIGBUS`), and `arch/x86/include/uapi/asm/stat.h` for `st_size` at 48;
the prior art in systemd's `journald-native.c` and `memfd-util.c` and
libwayland's `wayland-shm.c`. One question left open by the probes: whether a
tmpfs hole refaulted under the receiver's memory limit can fault a signal or
only charges the receiver's cgroup.

## The position: the crossing

[[banks/attack-position]] Shard 7 (`docs/banks/attack-position.md:224-251`),
each class against this element, then the classes this design found.

| class | CWE | today | held by |
|---|---|---|---|
| the kernel writes past the cell it was handed | 787, 120 | no map crossing exists | construction: the one cell a syscall writes is `nb-sys-fstat-size`'s fresh 144-byte cell, `struct stat`'s size (S9), as `nb-sys-fstat-ino` does (`sys.chiral:697-707`) |
| the kernel writes into an immutable or shared cell | 471 | | construction: no caller `Bytes` reaches a written seat; the witness cell is `ti-bnew` inside the wrapper |
| an extern declared at a type that differs from the routine | 686, 843 | | the wrapper builds exactly `PoolMapR`, and the gate reaches every arm; `enforcement/N70` for the extern table |
| a handle forged from an integer | 822, 843 | `adopt-fd` mints an `Fd` from any `I64` (`lib/ports/fd.port:32`) | the `Fd` is the argument threaded back; a forged one reaches the kind test and is refused unless it names a sealed memfd, the gate's `adopt-fd` rows; `E262` for the mint |
| an argument truncated at the crossing | 197, 681 | PRB-202's fd truncation at `fcntl` | the three helpers bound the fd to `[0, 2147483647]` with no syscall outside it; commands and seal words are constants; `st_size` is read as 64 bits (S9) and compared whole to the 64-bit `n` |
| a string without its terminator | 170, 158 | | not reached: no string crosses |
| a kernel error read as a value, one code two meanings | 393, 252 | | five arms, each refusal one meaning; `F_GET_SEALS`'s `EINVAL` is `pm-kind` and every other errno `pm-err` (Shape B rejected) |
| **a value read from shared memory twice, changed between the reads (double fetch)** | 367 | the mapping is shared and the sender writes it at will (S11: an existing writable map survives every seal) | construction at the primitive: the pool's base never leaves the witness cell, and every read is one `nb-copy` into a fresh `Bytes` (`sys.chiral:1260-1263`), so a byte is fetched once per call and a decision taken on the copy cannot be changed under it. A caller that reads a header, checks it, and reads the pool again for the same field has fetched twice; the protocol rule, one read per parcel and decode from the copy, is `SN7`'s bus and `SN10`'s total decode, and the compile-time offset check is `memory-discipline/M15`'s. A copy torn by a concurrent write is a private value, checked like any peer bytes |
| a call the effect row did not grant | 862 | | the port gate `E261`: a profile names `pool-map`, or its program is refused at check |
| a far-side routine builds its result at the wrong tag or field order | 843 | PRB-190 | `E300` (question 13); the gate reaches every arm |
| an error arm that consumes a handle without closing it | 772, 775 | PRB-228 | type: every refusal returns the `Fd` |
| a socket file left on disk, an abstract name, one failed accept ending a listener | 459, 284, 400 | | not reached: no socket |
| the `SN3` receive-side rows (truncated control, extra descriptors, descriptors with no data, inherited across `exec`, flags compared whole, a foreign control) | 772, 775, 770, 403, 393 | | `SN3`'s; the received `Fd` is one descriptor with `FD_CLOEXEC` set before it reaches this crossing |
| **a received descriptor of an unexpected kind** (`:250`) | 843 | named limit in `SN3` | **closed here**: the `f_type` and seal-read conjunction admits a memfd on shmem alone (S6, S7, S8, S14). Gate: the kind and unsealed rows |
| the sender's descriptor left open | 775 | | `E199`'s |

**Classes this design found.** Shard 7 carries none of them;
`docs/definitions/bug-classes.md` carries none.

| class | CWE | held by |
|---|---|---|
| a shared file the sender shrinks after the receiver maps it, the receiver's next touch dying of `SIGBUS` | 367, 400 | the `SHRINK` bit read before the size (S4, S5, S16); `pm-unsealed` otherwise. Gate: the unsealed row and the `SHRINK`-dropped mutant |
| a size read before the guarantee that holds it (check before seal) | 367 | the order kind, seals, size, map (question 2). Named: no single-threaded row interleaves the shrink |
| pages a sealed sender withdraws by punching a hole, refaulted from an exhausted pool (hugetlbfs) | 400 | the `f_type` test refuses every file system but tmpfs (S14). Named: no row stages it without reserved huge pages |
| the mapped size chosen by the peer | 770 | `n` is the receiver's argument; the peer's `st_size` is compared and never used as a length |
| a peer adding a seal after the hand-off to refuse a third party's map | 400 | the creator seals `SEAL` at birth, so no holder adds `FUTURE_WRITE` (S11); a foreign pool without `SEAL` that later gains a write seal is refused by `mmap` as `pm-err 1`, safely |
| a pool's memfd inherited across `exec` | 403 | `MFD_CLOEXEC` at creation (question 7). Gate: ok's cloexec row |
| a peer-written offset driving a fatal bounds check, so any peer can end the receiver | 617, 400 | named and deferred: `memory-discipline/M15` (question 12); the raw arms exit by design today (`sys.chiral:1165-1168`) |

## 6. The mint packet

- **Elements:** **one.** The sum, the extern, the four TAL functions, the
  creator's flag word and seal call, the manifest and table rows constrain each
  other: the wrapper's tags are the sum's order, the check's `SHRINK` bit is the
  bit the creator writes, and the gate's ok row exists only when both halves do.
- **Band:** `UNASSIGNED`. [[arcs/shrednet-arc]] reserves none
  (`docs/arcs/shrednet-arc.md:16-19`); `docs/decisions/decision-lane-split.md:60-61`
  takes the next free number. Measured 2026-11-18, the highest in the catalog
  and ledger is **E341**.
- **Mechanics.** The row reads `open` (`docs/arcs/shrednet-arc.md:172`); after
  the orchestrator moves it to `designed` and the audit passes,
  `pack.py shrednet/SN4 --mint` writes the two rows below.
- **Catalog row** (beside `E122` at `docs/elements/catalog.md:452`, columns
  `| E# | Element | State / location | Reference (class) | Track |`):

  `| E<NN> | `pool-map`: a held `Fd` mapped `MAP_SHARED` read-write as `(Pool n)` only when `fstatfs` reads `TMPFS_MAGIC`, `F_GET_SEALS` succeeds with `F_SEAL_SHRINK` set, and `fstat`'s `st_size` equals `n`, tested in that order; `PoolMapR` (`pm-r` seals, pool and `Fd`; `pm-kind`; `pm-unsealed` seals; `pm-size` size; `pm-err` positive errno), the `Fd` returned on every arm. `pool-create` makes its memfd `MFD_CLOEXEC \| MFD_ALLOW_SEALING` and seals it `SHRINK \| GROW \| SEAL` before mapping, so every pool the tree mints is mappable | Not built: no map of a held descriptor, no seal read or add, `nb-pool-create` passes memfd flags 0. Design `docs/arcs/parts/shrednet-SN4.md` | `memfd_create(2)`, `fcntl(2)` file sealing, `mmap(2)`, `fstatfs(2)` (`SPEC`) | SH |`

- **Ledger row** (`MEM · Memory & substrate floor`, beside `E122` at
  `docs/elements/ledger.md:184`, columns `| E# | Module | State | Title | Cites | Track |`):

  `| E<NN> | pool | design | `pool-map`: `nb-pool-map` refuses `n <= 0`, then calls `nb-sys-fstatfs-type` (138), `nb-sys-get-seals` (72, command 1034), `nb-sys-fstat-size` (5, byte 48), `nb-sys-mmap` (9), testing the tmpfs magic, the seal read's `-22`, the `F_SEAL_SHRINK` bit alone and `st_size = n`, and assembles the five-arm `PoolMapR` via `ti-cona` with the `Fd` on every arm; `nb-pool-create`'s memfd flags 3 and `nb-sys-add-seals` (72, command 1033, word 7) after `ftruncate`; manifest rows for the three helpers, each bounding its fd; `crossing-wraps` row. Gate, one process: ok (seals 7, two views of one file, cloexec), size, kind by `f_type` and by the seal read, unsealed (`/dev/shm`), read-only reopen, write-sealed from a mutant creator | →`shrednet/SN4` | SH |`

- **Size.** Seven files and one generated doc, the fixpoint dominating.

  | file | change | lines | basis |
  |---|---|---|---|
  | `lib/ports/pool.port` | `PoolMapR` with a comment stating its tags and the order of the tests; the extern after `pool-close` (`:31`); the header (`:1-8`) names the map and the seals | about 20 | `PoolR` and `PoolReadR` with their comments are 7 lines (`:15-19`) |
  | `lib/lowering/tal/sys.chiral` | `nb-sys-get-seals-t`, `nb-sys-add-seals-t`, `nb-sys-fstat-size-t`, `nb-pool-map-t` with header comments; `nb-pool-create-t`'s flag constant and one guarded call; four `sys-lib` entries | about 135 | a helper with the fd bound is about 12 (`E298`'s `nb-sys-fcntl` body, SPEC `:242-265`, is 24 for two commands); `nb-sys-fstat-ino` is 11 (`:697-707`); the wrapper is `nb-pool-create`'s 55 lines (`:1173-1224`) with three more tests |
  | `lib/lowering/tal/target-linux.manifest` | `nb-sys-get-seals -> 72`, `nb-sys-add-seals -> 72`, `nb-sys-fstat-size -> 5` | 3 | `nb-sys-fstat-ino -> 5` beside `nb-sys-fcntl -> 72` is the precedent for a second name on one number (`:25`, `:70`) |
  | `lib/lowering/tal/crossing-wraps.chiral` | `(pair "pool-map" "nb-pool-map")` after `pool-close` (`:62`) | 1 | |
  | `tools/syscall-map/syscall-map.py`, and `docs/definitions/syscall-map.md` regenerated with `--md` | `"pool-map": ["fstatfs", "fcntl", "fstat", "mmap"]`; `"pool-create"` gains `"fcntl"` (`:146`) | 2, and the generated doc | `E199`'s and `E339`'s entry edits |
  | gate | fixtures under `tools/test/samples/e<NN>/`, judge `prog/gate-pool-map.chiral`, front end `tools/test/pool-map.sh`, one `run_phase` line at the next free phase | about 450 | `SN3`'s gate estimate is 520 with a mutant sender (`docs/arcs/parts/shrednet-SN3.md:399`); this one needs no socket and one mutant creator |

  `sys.chiral`, the manifest, the table and `pool.port` sit in
  `prog/compiler.prog`'s closure, so the build rule runs: generations from one
  blob until two consecutive agree, each through `tools/contain/contain.sh`, a
  stop at `C4`. One lib-touching build in flight at a time.

  **Build order.** No dependency on `E199` or `E339`: the gate maps a pool's own
  descriptor. Shared text, rebased by whichever lands second: with `E298`, the
  `sys-lib` run and its reach row's key count (`R`'s want, SPEC `:479`), which
  `pool-map` raises by one, and its pointer-position table, which must list 138
  argument 1 and 5 argument 1 as the helpers' fresh cells; with `E267`, the
  pool bodies' neighbourhood in `sys.chiral` (`nb-pool-read` and `nb-pool-write`,
  which this element does not edit); with `E339`, `syscall-map.py`'s hand map. A
  build on an older base is re-run on HEAD before it lands.

- **Related:** [[arcs/shrednet-arc]] requirement 1; `shrednet/SN3` (`E339`),
  `SN5`, `SN7`, `SN10`, `SN41`; `substrate-floor/SU10` (`E122`), `SU11` (`E120`);
  `memory-discipline/M15`, `M16` (`E298`); `E267`; `lowering-and-emit/LE41`
  (`E300`); `sys-face/SF5`; [[banks/attack-position]] Shard 7; [[banks/memory]];
  [[banks/port]].

**Owed by the orchestrator, none of it this run's:**

- the owed research above, to one `FD` row;
- the seven found classes to Shard 7 and `docs/definitions/bug-classes.md`, and
  Shard 7's kind row (`docs/banks/attack-position.md:250`) and double-fetch row
  (`:237`) restated against this design;
- `docs/arcs/parts/sys-face-SF5.md:67`, which states `MFD_CLOEXEC` on memfd
  since `E110` while both memfd callers pass 0 (`sys.chiral:279`, `:1183`); this
  element fixes `pool-create`'s, and the memfd-exec path at `:279` stays open
  for its owner;
- `SN41`'s name check gains a fourth meaning of *seal*, the kernel's file seal
  that this element reads, beside the three it lists
  (`docs/arcs/shrednet-arc.md:209`, the `SN41` row);
- `docs/arcs/substrate-floor-arc.md:194-195` cite `nb-pool-create` at `:1015`
  and its siblings at `:1071`, `:1104`, `:1130`; they now sit at `:1173`,
  `:1229`, `:1263`, `:1288`;
- an immutable one-shot hand-off (Shape D) has no row; if a protocol asks for
  one, it is a new row with its own read-only region type.

⚑ *2026-11-18: reopened to `open`, record SN-02 (`records/shrednet.md`).* The
design said `F_SEAL_SHRINK` on tmpfs keeps every byte of `[0, n)` backed (§5
question 3, S13) and that creator flags 3 read seals 7 (S1, the gate's ok row).
FD-209 (`records/findings.md:6132`) measured both false off the default
sysctls: under `vm.overcommit_memory = 2` a receiver touching any hole of
`[0, n)`, punched or never written, dies of `SIGBUS`, and only a write seal
stops a punch, which forbids the receiver's writable map; flags 3 read 39 at
`vm.memfd_noexec = 1` and fail `EACCES` at 2. Shape A's receiver cannot be both
writable and safe from its peer. SN-02 carries the settled seal set and checks
the re-run starts from: one writer per pool, the creator allocating and sealing
`FUTURE_WRITE`, the receiver allocating `[0, n)` itself and mapping read-only.
