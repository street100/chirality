---
row: memory-discipline/M16
arc: memory-discipline
title: a buffer the kernel writes is a mutable cell type, never `Bytes`: `nb-poll`, `nb-sys-getdents64` and `nb-sys-wait4` let the kernel write into a caller's cell typed as immutable `Bytes`, and literals are interned, so passing the literal `"00000000"` to `nb-poll` and printing it again reads `000000 \0` (PRB-195, measured by `emitted-speed/X16`'s design). An immutable value mutated through a shared copy; it blocks `X16`'s sharing. `PRB-177` covers only the overrun of the same calls; `enforcement/N70`'s extern table carries the types
kind: law
origin: new
req: 5, 6
status: draft
updated: 2026-11-08
---

# memory-discipline/M16: a buffer the kernel writes is a mutable cell type, never `Bytes`

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

Measured 2026-11-08 at `HEAD` `78c14bf4` plus `3bbfc7bd` (Shard 7). Probes q1 to q4
are under the session scratchpad's `m16/`, each one `bin/chirality run` contained at
1024 MB, every one under 20 MB peak and done inside 60 s.

## 1. The obligation

- **The row:** every cell the kernel writes is either the crossing's own fresh cell or a
  region buffer whose size is in its type, and a `Bytes` value cannot stand at a seat the
  kernel writes. The length the kernel writes is read off that cell. It is never a
  separate argument, which closes PRB-177 in the same stroke.
- **Serves:** requirement 5 of [[arcs/memory-discipline-arc]] (`docs/arcs/memory-discipline-arc.md:80`),
  "One mechanism gives an indexed write that mutates in place": the kernel becomes one
  more writer of `M8`'s buffer. Requirement 6 (`:89`) for the block that holds it: the
  poll buffer is allocated, written by the kernel, read and dropped inside one seal.
- **Goal:** [[goals/local-ai]], condition 1. The supervisor's multiplex polls through
  this seat (`lib/runtime/supervisor.chiral:120`).
- **Unblocks:** `emitted-speed/X16`'s sharing. A pure computation numbered once or a
  constant cell placed in the image is sound only if no crossing writes a `Bytes`
  (`docs/arcs/parts/emitted-speed-X16.md:150-160`).

## 2. What the tree holds

- **Bank:** [[banks/memory]] (the buffer supply) and [[banks/attack-position]]: Shard 7
  is the crossing (`docs/banks/attack-position.md:224`, swept 2026-11-08, FD-185) and
  Shard 1 the byte buffer (`:60`). Both tables are copied and answered in §5a and §5b.
  [[banks/port]] holds the crossing as a typed membrane value.

### 2.1 The census: every crossing that hands the kernel a cell to write

Read off `lib/lowering/tal/sys.chiral` (every `ti-bptr` whose register reaches a
syscall argument the kernel writes) and the declarations in `lib/ports/*.port`.

**Caller-cell wrappers.** The wrapper takes the cell as a parameter and the kernel
writes it in place.

| wrapper | syscall, written argument | bound on the write | surface name that reaches it | cell passed today |
|---|---|---|---|---|
| `nb-sys-poll` (`sys.chiral:308-312`) | poll 7, `fds` (`revents` at bytes 6 and 7 of each entry) | `nfds` from the caller, unrelated to the cell (PRB-177) | `nb-poll` at `(=> Bytes I64 I64 I64)` (`lib/ports/sock.port:74`), and the key `poll` (`lib/lowering/tal/crossing-wraps.chiral:23-24`), which no port declares and a program may declare itself | any `Bytes`: a literal in probe q2 |
| `nb-sys-getdents64` (`:642-647`) | getdents64 217, the listing | the cell's own length (`ti-blen 3 1`, `:645`) | none: q1 declares it and reads `extern does not lower: nb-sys-getdents64` | a fresh 4,096 B cell, `ti-bnew 106 105` in `nb-cg-remove` (`:2411-2413`), passed down through `nb-cgw-pass` to `nb-cgw-scan` (`:2021`) |
| `nb-sys-wait4` (`:470-476`) | wait4 61, `*status` (4 B) | the syscall's fixed 4 B | none (no `crossing-wraps` or `prim2lib` key) | a fresh 4 B cell at both sites, `nb-rb-parent` (`:2701-2702`, `:2737-2738`) |
| `nb-sys-clock-gettime` (`:223-227`) | clock_gettime 228, the timespec (16 B) | fixed 16 B | none | a fresh 16 B cell in `nb-now-ms` (`:1380-1384`) |
| `nb-sys-pipe` (`:1355-1359`) | pipe2 293, two `int` (8 B) | fixed 8 B | none | a fresh 8 B cell in `nb-rb-pipe` (`:1611-1613`) |
| `nb-sys-nanosleep` (`:232-237`) | nanosleep 35, `rem` (16 B) | fixed 16 B | none | no call site in the tree |
| `nb-sys-poll` inside `nb-rb-loop` (`:1588-1589`) | as row one | the constant 3 | none | `nb-pollfd3-fill`'s fresh 24 B cell (`:372-375`) |

**Alloc-inside wrappers.** The wrapper allocates the cell, the kernel writes it, and the
cell first becomes a program value at the return. This is a seal in miniature and needs
no change of type. Its only open bound is the requested size.

| wrapper | surface name and type | size of the fresh cell |
|---|---|---|
| `nb-sys-read` (`:39-57`) | `read` at `(=> I64 I64 Bytes)` (`lib/ports/fd.port:34`) | the count, **unrefined** |
| `nb-read-key` (`:570-590`) | `read-key` at `(=> I64 I64 Bytes)` (`lib/ports/tty.port:25`) | the count, **unrefined** |
| `nb-sock-recv` (`:993-1021`) | `sock-recv` at `(refine I64 (> 0))` (`lib/ports/sock.port:69`) | the count, refined: the precedent |
| `nb-sys-winsz`, `nb-sys-tcgets`, `nb-sys-ptsno` (`:502-521`, `:524-543`, `:759-777`) | `nb-winsz-raw`, `nb-tcgets-raw`, `nb-ptsno-raw` (`tty.port:26-27`, `pty.port:41`) | fixed 8, 60, 4 B |
| `nb-sys-socketpair` (`:908-938`), `nb-sys-fstat-ino` (`:697-708`), `nb-sys-fstatfs-type` (`:711-722`) | `socketpair`; none; none | fixed 8, 144, 120 B |

**Read-only seats.** The kernel only reads: `write-fd`, `nb-tcsets`, `nb-winszw-raw`,
`nb-ptunlock`, `sock-send`, `sock-send-fd`, `spawn-in-pty`, the `open-*` paths
(`fd.port:35`, `tty.port:28-29`, `pty.port:42`, `:47`, `sock.port:67-68`,
`file.port:14-16`). `Bytes` is the right type there. `pool-read` and `pool-write` copy
with `nb-copy` and issue no syscall on the buffer (`:1229-1263`), so they belong to
Shard 6 and `memory-discipline/M15`, outside this row's position.

**What the census corrects.** PRB-195 names `nb-sys-getdents64` and `nb-sys-wait4`
beside `nb-poll`, following `emitted-speed-X16.md:150-154`. Both wrappers do take a
caller's cell, but no surface name reaches either (q1), and every call site in the tree
hands them a cell allocated in the same hand-TAL chain. The routes from a program's
`Bytes` to a kernel write are two: `nb-poll` and the undeclared key `poll`.

The census is closed under the call graph. A program extern lowers only through a
routing key: a `crossing-wraps` row (`lib/lowering/tal/crossing-wraps.chiral:13-58`), a
`prim2lib-table` row (`lib/lowering/tal/erase.chiral:112-156`) or a native operator,
and every other name reads `extern does not lower` (probe a1, the wrapper name
`nb-sys-poll` itself). The scratchpad's `m16/census.py` walks every `ti-fn` under
`lib/lowering/tal/` and marks each parameter a routine hands to a `ti-bput`, a
`ti-sput` or a pointer argument of a `ti-sys`, directly or through a callee. Of the
keys' targets, only `nb-sys-poll` hands a parameter to a syscall that writes it. The
rest pass a parameter to `write` 1, `openat` 257 or a setting `ioctl` 16 (`TCSETS`,
`TIOCSWINSZ`, `TIOCSPTLCK`, `tty.port:28-29`, `pty.port:42`), which the kernel only
reads, and no `prim2lib-table` target writes a parameter cell.

Two more poll seats are outside the reach of a program value. `nb-rb-loop`'s timeout
comes from `nb-rb-tmo`, capped at 60000 (`sys.chiral:1480-1484`). `poll2`
(`sock.port:71`) has no routing key, and its cell would be `nb-pollfd-fill`'s fresh
16 B (`sys.chiral:316-317`).

### 2.2 Probes

| probe | text | result |
|---|---|---|
| X16's `p/alias1` | the literal `"00000000"` to `nb-poll`, the literal printed again | `000000 \0` (`emitted-speed-X16.md:146`) |
| q1 | `(extern nb-sys-getdents64 (=> I64 Bytes I64))` called on a literal | `extern does not lower: nb-sys-getdents64`, rc 1 |
| q2 | `(extern poll (=> Bytes I64 I64 I64))` declared by the program, called on `"00000000"`, the literal printed | `000000 ^@`, rc 0: the undeclared key rewrites a literal as `nb-poll` does |
| q3 | Shape A on today's floor: `nb-poll` declared at `(=> (0 s Region) (0 n I64) (Bbuf s n) I64 I64 I64)`, an 8 B `Bbuf` filled with fd 0 and POLLIN inside `(seal I64 (row top) …)` in a `=>` def, `revents` read with `bbuf-get` | `r=1001` under `< /dev/null`: one fd ready, POLLIN read back. The quantity-0 binders erase, so `nb-sys-poll` received `(cell, 1, ms)` unchanged |
| q4 | `(read 0 -16)` in a checked program | SIGSEGV, rc 139, with 200 B of stdin and with `/dev/null` alike: the crash is the fresh cell's negative length, before any byte arrives |
| q5 | q4 at a count of 2^58 and of 2^40 | rc 1 with no output, each: the arena refuses the allocation, the named limit `bbuf-new`'s ceiling leaves |
| a1 | `(extern nb-sys-poll (=> Bytes I64 I64 I64))`, the wrapper's own name, called on a literal | `extern does not lower: nb-sys-poll`, rc 1 |
| f1 | `memory/buf` imported, then `(data Bbuf ((s Region) (n I64)) (mkbb (b Bytes)))` | `load: data redeclared: Bbuf`, rc 1 |
| f2 | no `memory/buf`: the program's own `Bbuf` with the constructor `mkbb`, its own `nb-poll` at Shape A's text, called in a seal on `(mkbb literal)` at `n` 1000 | loads and runs, rc 0, the literal intact: the kernel wrote into the constructor's cell. A forged buffer reaches the seat through a program's own declaration |

Re-measured 2026-11-08 at `689ffaa6` by the audit (q2, q3, q4, q5, a1, f1, f2, each
under 20 MB and 1 s).

q3 and f2 are instances of the hole `enforcement/N70` owns: a program declares a
compiler-known name at a type of its choosing, and it loads.

### 2.3 The pieces this row composes

| what exists | where | rung | reached by |
|---|---|---|---|
| the byte region buffer `(Bbuf s n)`, no constructor, the size in the type, every index refined `(< n)` | `lib/memory/buf.chiral:35`, `:59-64`; `E259` | ENFORCED (Phase 61) | `prog/gate-region-buffer.chiral`; nothing on the crossing path |
| the seal at any row `e`, so a block at `(row top)` in a `=>` def may call a crossing | `lib/memory/seal.chiral:17`; `E258`, control K5a (`tools/test/samples/e258/k5_top_eff.prog`) | ENFORCED (Phase 60) | q3 |
| the buffer names as trust roots, a redeclaration at another type refused | `buf.chiral:27-30`, `load-extern-buf` | ENFORCED | every import of `memory/buf` |
| one table of compiler-known extern types, `poll` cut, `nb-poll` pinned at its port text | `E262`, SPEC `docs/elements/specs/E262-one-table-every-compiler-known-SPEC.md:62`, step 1 (`:146`) | DESIGNED (specced, `docs/elements/ledger.md:515`) | nothing yet |
| the sized byte builder, `bbuf-put` narrowed to a byte | `E84`, `docs/elements/ledger.md:175` | DESIGNED (SPEC audited) | nothing yet |
| `nb-poll`'s callers | `lib/runtime/poll.chiral:82-91` (`poll-fds`, reading the cell after the crossing as if the pure `scan-ready` saw the kernel's write), `prog/scriba/command-loop.chiral:168-172` (`stdin-readable`) | IMPLEMENTED | `lib/runtime/supervisor.chiral:120`; scriba's ESC timeout (`command-loop.chiral:181`) |
| `wait`'s callers, `runtime/proc` and shilpa | `lib/runtime/proc.chiral:201`, `:238`; `prog/shilpa/turn.chiral:64`, `:85` | IMPLEMENTED | pass a `Reap` and no cell; `nb-wait` (`sys.chiral:2894-2905`) decodes a word the bounded core stored |

### 2.4 Prior art

Two published systems met this fork, both in the shape §5 takes.

- OCaml 4.06 made `string` immutable by default and in-place modification goes through
  `bytes`. `Unix.read` is `file_descr -> bytes -> int -> int -> int`, so a `string`
  buffer stopped compiling. The Xen port of 4.06 shows the trap this tree is in today:
  a patch that read into `Bytes.of_string buf` left `buf` unchanged and a later parse saw
  only NULs. `poll.chiral` relies on the opposite, a write the type says cannot happen.
- Rust's `nix::poll::poll` takes `fds: &mut [PollFd]` and a timeout. No `nfds` parameter
  exists, so the count is the slice's length.

Unpinned: the OCaml manual's `Unix` page, the 4.06.0 release notes
(https://ocaml.org/releases/4.06.0), the Xen thread
(https://lists.xen.org/archives/html/xen-devel/2018-01/msg02778.html) and
https://docs.rs/nix/latest/nix/poll/fn.poll.html, each read 2026-11-08. They are owed
to an `FD` row with `tools/xlat/xlat.sh` pins. FD-185 covers the classes and leaves this
fork out.

The kernel limits §5 leans on are unpinned too. Linux v6.12 `fs/select.c` declares
`SYSCALL_DEFINE3(poll, struct pollfd __user *, ufds, unsigned int, nfds, int,
timeout_msecs)` (`:1068-1069`), refuses `nfds > rlimit(RLIMIT_NOFILE)` (`:987`) and
treats every negative timeout as none (`:1074`). `fs/read_write.c` takes `read`'s
count as `size_t` (`:720`) and caps it at `MAX_RW_COUNT`, `INT_MAX & PAGE_MASK`
(`include/linux/fs.h:2681`). Each was fetched from the `v6.12` tag on 2026-11-08 into
the session scratchpad's `m16src/`, and the same `FD` row owes their pins.

## 3. The delta

1. `nb-poll` takes a `Bytes` and a count. It needs a buffer type at the seat and a count
   read off the cell.
2. The key `poll` reaches the same wrapper under any declaration. `E262` step 1 cuts it,
   and until then it is live (q2).
3. `read` and `read-key` take an unrefined count, so a negative one crashes a checked
   program (q4). This is the alloc-inside half of Shard 7's first class.
4. Nothing pins the floor seats as unreachable. The six caller-cell wrappers other than
   `nb-poll`'s are safe because every call site in `sys.chiral` hands a fresh cell and no
   routing key reaches them (§2.1's census). No gate reddens if a key is added.
5. `nb-poll`'s timeout goes to the kernel's `int` with nothing checking its width
   (Shard 7 class 5).
6. `poll-fds` and `stdin-readable` are rewritten onto the buffer. Shilpa and
   `runtime/proc` pass no cell (§2.3), and they change nothing.

**Verdict:** a real delta, small. The mechanism exists (`E259`, `E258`, q3). The work is
one extern's type, one wrapper, two refinements, two callers and a gate.

## 4. The shapes

### Shape A: the out-buffer is a region buffer, the count read off it

- **Form:** `(extern nb-poll (=> (0 s Region) (0 n I64) (Bbuf s n) I64 I64))`, with
  arguments region, size, buffer and timeout, returning the ready count or `-errno`.
  `nb-sys-poll` computes `nfds` as the cell's length word divided by 8 and takes two
  run-time arguments, the cell and the timeout. A caller fills the entries with
  `bbuf-put` inside a seal, calls `nb-poll`, reads `revents` with `bbuf-get` and leaves
  the block with a value that names no `s`.
- **Costs:** callers move into a seal and their scan becomes `=>` over `(st s)`. A length
  computed at run time takes the two guards `buf.chiral:17-18` names. Each call allocates
  `8n` bytes of fresh buffer, as `build-pollfds` does today.
- **Forbids:** a `Bytes` at the seat, since `Bbuf` has no constructor (`buf.chiral:9-10`)
  and its names are trust roots. A count past the cell, since no count argument exists.
  The buffer outliving the block, through `E258`'s escape check. A pure `->` caller,
  through K5b.

### Shape B: alloc-inside, value in and a fresh copy out

- **Form:** `nb-poll` takes the entries as a read-only `Bytes`, copies them into a fresh
  cell of `8 * (blen / 8)` bytes, polls the copy and returns a boxed `(pollraw rc
  cell)`. This is the `nb-sock-recv` and `nb-sys-socketpair` form (`sys.chiral:908-938`,
  `:993-1021`).
- **Costs:** a copy of `8n` bytes and a boxed pair per call, and a new result data type.
  The poll path keeps the copy the arc's requirement 5 removes.
- **Forbids:** a kernel write into any program value. A count past the cell. Leaves
  `poll.chiral`'s scan pure over `Bytes`.

### Shape C: a linear carrier per kernel struct

- **Form:** a porttype `(PollSet n)` threaded linearly in and out, as
  `pool-write : (=> (1 p (Pool n)) I64 Bytes (Pool n))` threads its pool
  (`lib/ports/pool.port:27`).
- **Costs:** one carrier, constructor-free type and pin per kernel struct, and a pair
  cell per call. A read that hands the buffer back in a fresh cell is what the author's
  seal ruling replaced in `M8` (`docs/arcs/memory-discipline-arc.md:85-88`).
- **Forbids:** aliasing, by linearity.

## 5. The call

- **Chosen: Shape A.** The tree settles most of it. Requirement 5 asks for one mechanism
  of in-place writes, and `E259` is that mechanism. The seal admits a crossing inside a
  block at `(row top)` (K5a). q3 runs the shape on today's floor with no lowering change.
  Shape B is the form the alloc-inside wrappers already have, and they keep it: a cell
  the program never held needs no buffer type. Shape B at `nb-poll` would add a copy
  where the arc removes one. Shape C is the linear handle the seal ruling replaced.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | The count: refined against the size, or derived from the cell? | RESOLVED: derived | A refinement on a computed count is refused when the kernel cannot prove it, with no run-time fallback (`lib/typing/kernel.chiral:1636-1648`, cited at `docs/arcs/memory-discipline-arc.md:238`). `poll-fds` computes its count. Derived is construction, `nix`'s form. `nfds` reads the length word, which is the used length after `bbuf-used` (`buf.chiral:7-8`) and never above `n` |
| 2 | The key `poll` | RESOLVED: cut | `E262` step 1 already cuts it (`E262-…-SPEC.md:62`). If `M16` builds first it makes the cut, and `E261`'s P4-4 fixture reads `extern does not lower` as `E262`'s SPEC records |
| 3 | The caller-cell floor wrappers other than poll's | RESOLVED: kept, pinned unreachable | The TAL floor carries no `Bytes`/`Bbuf` distinction to type. Every call site hands a fresh cell (§2.1), so the hold is reach: a judge row reads `crossing-wraps` and `prim2lib-table` and walks each key's wrapper through the TAL call graph, as `census.py` does (§2.1). It refuses a key whose wrapper hands one of its own parameters to the written seat of `nb-sys-getdents64`, `nb-sys-wait4`, `nb-sys-clock-gettime`, `nb-sys-pipe` or `nb-sys-nanosleep`, or to a `ti-bput` or `ti-sput`, and any key other than `nb-poll` that reaches `nb-sys-poll` with a parameter. A direct-route check alone misses a routed composite that passes its parameter down, the shape of `nb-cgw-pass` (`sys.chiral:2413`, §2.1) |
| 4 | `read` and `read-key`'s count | RESOLVED: refined `(refine I64 (> 0) (< 576460752303423488))` | `sock-recv`'s precedent (`sock.port:69`), with `bbuf-new`'s ceiling (`buf.chiral:59`). Every call site in `lib/` and `prog/` passes a literal: 65536 at 15 sites (`lib/lowering/compile-all.chiral:74` and `prog/shilpa/tools-fs.chiral:39` among them), 32 at 3, 1 at 2, so no caller changes. q4 is the hole it closes |
| 5 | The timeout's width | RESOLVED: refused before the call | Shard 7 class 5 (`docs/banks/attack-position.md`, "Shard 7, the crossing") says "a value above refused before the call". `nb-sys-poll` returns `-22` for a timeout outside `[-1, 2147483647]` and issues no syscall. The kernel reads the low 32 bits as an `int` and treats any negative one as none (`fs/select.c:1068-1074`, §2.4), so 4294967296 would poll with no wait. The tree writes none as `-1` (`lib/runtime/supervisor.chiral:57`), and refusing the other negatives costs no caller. The check lives in the wrapper, so `nb-rb-loop` and a later `poll2` wrapper carry it too, and `nb-rb-tmo`'s cap of 60000 keeps it from firing in the bounded run (§2.1). `wait-ms` (`lib/runtime/supervisor.chiral:58-63`) can exceed the bound for an alarm 25 days out. Its fix is a clamp at the caller, which knows waking early is harmless, and the SPEC carries it |
| 6 | Order against `E262` | RESOLVED: either, one row moves | `E262`'s leaf pins `nb-poll` at its port text. Whichever builds second carries `M16`'s text in that row and its pinned fixture. Until `E262` builds, a program may redeclare `nb-poll` at `Bytes` (q3's form), or `read` and `read-key` unrefined, or declare its own constructor-bearing `Bbuf` with its own `nb-poll` (f2). `E262` step 1 pins all 43 crossing rows at their port texts and its B9 pins `E259`'s five carriers with no constructor (`docs/elements/specs/E262-one-table-every-compiler-known-SPEC.md:151-162`), which closes all three. PRB-195 and PRB-198 close for every program only once both have built; until then they close for every program that takes the names from `lib/ports/` |
| 7 | Order against `E84` | RESOLVED: independent | `E84`'s builder is append-only, a cursor in its type and each byte written once (`docs/banks/attack-position.md:72`). The kernel writes `revents` over entries the program wrote, so the builder cannot carry this seat. `E84` narrows `bbuf-put` to a byte. `M16`'s fill writes every byte masked `(band x 255)`, so either order checks. Whichever lands second re-checks `poll.chiral` |
| 8 | Order against `E83` | RESOLVED: independent | Shard 5 names PRB-177 as one overrun route into a freed cell (`docs/banks/attack-position.md:119`). `E83`'s side store holds without this row, so neither blocks the other. Landing `M16` first removes that route from `E83`'s residual |
| 9 | Order against `X16` | RESOLVED: `M16` first | `X16`'s sharing and constant cells assume no crossing writes a `Bytes` (`emitted-speed-X16.md:150-160`). Its preconditions name `M16` and `E274`'s extern honesty (`:402-403`), which is built on `E262`'s leaf, so question 6's redeclaration hole is closed before `E296` or `E297` builds. `stdin-readable`'s buffer is a literal-built value (`command-loop.chiral:170`) that a constant cell would place in the image |

No NEEDS-AUTHOR.

## 5a. Position sweep: Shard 7, the crossing

Copied from `docs/banks/attack-position.md`, "Shard 7, the crossing" (`3bbfc7bd`). Every
class is answered at `M16`'s seats.

| class | CWE | today at this row's seats | held by, in this row |
|---|---|---|---|
| the kernel writes past the cell it was handed | 787, 120 | live: `nb-poll` takes `nfds` unrelated to its cell (PRB-177, `sock.port:74`, `sys.chiral:308-312`). `read` and `read-key` crash on a negative size (q4) | construction for poll: `nfds` is the cell's length over 8, and no count argument exists. Type for the alloc-inside seats: the count refined `(> 0)` under `2^59` (question 4). The fixed-size floor seats write their syscall's fixed width into a cell of that width (§2.1) |
| the kernel writes into a cell the program holds as immutable, or into a shared copy | 471 | live: X16's `alias1`, q2 | type: the seat is `(Bbuf s n)`, with no constructor and its names trust roots, so a `Bytes` is refused at check. The `poll` key is cut. The floor wrappers are pinned unreachable (question 3) |
| an extern declared at a type that differs from what the routine does | 686, 843 | live: q3 and f2 load `nb-poll` at a program's own type | `E262`'s leaf row for `nb-poll` at this row's text, and for `read` and `read-key` at theirs (question 6). Not this row's mechanism |
| a value forged from an integer at a capability or handle type | 822, 843 | a `Bbuf` cannot be built from an integer: no constructor, `load-extern-buf` refuses a carrier with one (`buf.chiral:27-30`), and a program importing `memory/buf` cannot redeclare it (f1). Every `Bbuf` the operations make has a length word at or below its allocation: `nb-bbuf-new` and `nb-bbuf-grow` allocate exactly `n` and `m` (`lib/lowering/tal/bytes.chiral:924-929`, `:954-961`), and `bbuf-used` stores a value refined `(<= n)` (`buf.chiral:64`). `E84`'s `Bld` is its own carrier with no route to a `Bbuf`. Live: a program's own carrier named `Bbuf` with a constructor, beside its own `nb-poll` (f2) | type, kept. The forge through a program's own declaration is `E262`'s pins (question 6) |
| an argument truncated at the crossing | 197, 681 | live: `nb-poll`'s timeout reaches the kernel's `int` unchecked | gate: `nb-sys-poll` refuses a timeout outside `[-1, 2^31-1]` with `-22` before the call (question 5). `nfds` is `unsigned int` at the syscall (`fs/select.c:1068`, §2.4), so the kernel reads the low 32 bits of `blen / 8`, a count never above the cell's. A cell past 2^35 bytes would poll fewer entries than the scan walks, and the arena refuses that allocation first (q5). A count above `RLIMIT_NOFILE` is `-22` from the kernel (`:987`). An fd above 2^31 is a limit: the kernel never issues one under `RLIMIT_NOFILE` |
| a string passed without its terminator, or with an interior NUL | 170, 158 | none crosses at this row's seats. The path seats (`file.port:14-16`) take a path the caller must terminate (`sys.chiral:27-29`) | not this position's seats. Reported for a roster row: no row owns the path seats' terminator |
| a kernel error code read as a value, or one exit code carrying two meanings | 393, 252 | `nb-poll` returns `-errno` and `poll-fds` maps it to `poll-err` (`poll.chiral:87-91`) | errors as values, kept. The new `-22` refusal arrives as `poll-err 22`, the code the kernel gives for `EINVAL` |
| a value read from shared memory twice | 367 | no shared-memory crossing. poll is synchronous, so the kernel writes nothing after the call returns | limit: a crossing whose kernel write outlives the call (aio, io_uring) would outlive the seal, and the first design adding one sweeps it |
| a call the program's effect row did not grant | 862 | `nb-poll` is `=>` | the effect row, kept: inside the seal at `(row top)` in a `=>` def (K5a), refused from a `->` def (K5b) |

## 5b. Position sweep: Shard 1, the byte buffer

Copied from `docs/banks/attack-position.md:60-88`. The poll buffer is a byte buffer the
program writes and the kernel writes, read in place and never sealed into a `Bytes`.

| class | CWE | held by, in this row |
|---|---|---|
| size computed by wrapping arithmetic, then allocated | 680, 190, 131 | type: `bbuf-new`'s size is refined under `2^59` (`buf.chiral:59`). `8 * n` is computed once and guarded as a run-time length |
| write or read past either end, off by one | 787, 125, 786, 193 | type for the program's accesses, each refined `(< n)` (`buf.chiral:60-61`). Construction for the kernel's: `nfds` is read off the cell |
| a length taken from input and trusted | 130, 126 | construction: no supplied length reaches the kernel. The ready count bounds nothing: the scan walks `n / 8` entries |
| a byte nobody wrote | 908 | type: `bbuf-new` fills with 0, so `revents` reads 0 before the kernel writes it, and the zero contract (`E255`) holds the cell |
| a value truncated or sign-extended into a byte | 197, 194, 195, 191 | each byte written masked `(band x 255)`. The type is `E84`'s narrowed `bbuf-put` (question 7) |
| the handle used after the seal, or sealed twice | 416, 415 | type, kept: every operation names `(st s)` |
| the sealed bytes read at another type | 843 | no seal into `Bytes` here: the block returns a `PollR` or a `Bool` |
| unbounded growth, quadratic building | 407, 789, 1325 | today's fill is quadratic: `bput-u8` copies the cell per byte (`poll.chiral:52-53`). In place, each write is one store |
| a failed allocation | 789 | limit, unchanged: the arena traps. `E84`'s `no-room` is for `seal-bld`, and `errors-as-values/EV19` owns the rest |
| secret bytes left in released memory | 226, 244, 14 | not this seat: pollfd entries hold fds and flags. A `read` buffer that held a secret is `E82`'s reset and `crypto-primitives/K68`'s |
| the output's length or a write's timing reveals a secret | 203, 208 | not this seat: nothing secret is written |
| a speculated write or read past the check | 1342 | limit until `records/author-calls.md:656` is ruled |
| a stream's length read twice | 367 | not this seat: no stream |
| a NUL or a multi-byte unit split at a crossing | 170, 158, 135, 176 | not this seat: binary entries, no text |
| a builder appended into itself | none pinned | not this seat: no append |
| a size pass and a fill that disagree | none pinned | construction: the fill walks the list the length was taken from, and the kernel reads the length off the same cell |
| a linear handle dropped through a `(_ …)` arm | 404 | not this seat: `Bbuf` is unrestricted |
| a failed allocation anywhere else ends the process | 789 | limit, as the bank row: `errors-as-values/EV19` |
| a site that owes an exact length sealed short | none pinned | not this seat: nothing is sealed |
| a length read twice through an effectful term | 367, 787 | the block binds `8 * n` once and passes the binder to `bbuf-new` and every refinement, `checker-core/CK41`'s rule, as `M4` §11 binds its block's length |

No class here is missing from [[bug-classes]]. The truncation of a 64-bit argument at the
crossing is the bank's row, and the register's FFI row carries it.

## 6. The mint packet

- **Elements:** one. The seat type, the derived count, the wrapper and its two callers
  constrain each other: changing the extern without the wrapper re-opens PRB-177, and
  changing it without the callers breaks the build. `read`'s refinement rides in the
  same element because it is the same class at the alloc-inside seats, with the same
  gate.
- **Band:** `UNASSIGNED`. The arc's `E81-E85` are minted
  ([[decisions/decision-lane-split]]), so the next free number at mint.
- **Catalog row:**
  `| E<NN> | **A cell the kernel writes is a region buffer or the crossing's own.** nb-poll takes (Bbuf s n), the count read off the cell's length word in nb-sys-poll and the timeout refused outside [-1, 2^31-1] before the call; the poll key cut; read and read-key's count refined (> 0) under 2^59; poll-fds and scriba's stdin-readable filled and scanned in place inside a seal; a judge row pins the five other caller-cell floor wrappers unreachable from any routing key, directly or through the TAL call graph | law | OCaml 4.06 safe-string Unix.read over bytes; nix poll over &mut [PollFd] (unpinned, owed to an FD row) | shape | requirement 5 and 6 of the memory-discipline arc; PRB-195, PRB-177, PRB-198; Shard 7 classes 1, 2, 5 of attack-position; unblocks emitted-speed/X16 | SH |`
- **Ledger row:**
  `| E<NN> | kernel-out-buffer | design | Check: a native gate with rows: the literal of X16's alias1 passed to nb-poll refused at check, a Bytes at the seat refused, read and read-key each at 0 and at -16 refused, read at 65536 a control; an 8 B Bbuf beside a sentinel cell polled with every fd ready, the sentinel intact; a Bbuf after bbuf-used 0 polling no entry; poll-fds over three pipe ends returning today's ready list; stdin-readable under /dev/null true; a timeout of 4294967296 answering poll-err 22 with no syscall; the poll key reading extern does not lower; the reach row green over today's keys; mutants, each red: nfds read from an argument again, the timeout check dropped, the poll key restored, sock.port's nb-poll back at Bytes, read's refinement dropped, read-key's refinement dropped, a key routed to nb-sys-getdents64, a routed wrapper handing its parameter to nb-sys-wait4 through a callee; a program's own nb-poll at Bytes and its own constructor-bearing Bbuf (probes q3, f2) are E262's rows; BUILD RULE C1 == C2 | memory-discipline/M16, E259, E258, E262 | SH |`
- **Size:** 6 to 7 files. Measured basis: `lib/ports/sock.port` 2 lines, `:74` and an
  import of `memory/buf`, which the name `Bbuf` needs,
  `lib/ports/fd.port` 1 (`:34`), `lib/ports/tty.port` 1 (`:25`). `sys.chiral` about 15:
  `nb-sys-poll` grows from 5 lines (`:308-312`) by a length read, a divide and a two-arm
  range check, and `nb-rb-loop`'s call (`:1589`) drops its count argument.
  `crossing-wraps.chiral` 1 line if `E262` has not cut `poll`. `lib/runtime/poll.chiral`
  about 50 of its lines rewritten: `build-pollfds`, `fill-fds`, `scan-ready`, `scan-go`
  and `poll-fds` (`:43-91`). `prog/scriba/command-loop.chiral` about 6 (`:168-172`).
  `lib/runtime/supervisor.chiral` 2 to 4 for `wait-ms`'s clamp (`:58-63`). A gate phase:
  a front end and a judge on the Phase 61 pattern, about 200 lines, and about 8 fixtures.
  Any image linking `nb-sys-poll` moves. Whether the compiler's own image and the image
  pins (`tools/test/samples/e39/corpus.tsv`, Phase 25's base, Phase 61's `Q`) move is
  the SPEC's measurement, the PRB-178 lesson.
- **Related:** [[arcs/memory-discipline-arc]], [[banks/attack-position]],
  `docs/arcs/parts/memory-discipline-M8.md`, `docs/arcs/parts/emitted-speed-X16.md`,
  `docs/elements/specs/E262-one-table-every-compiler-known-SPEC.md`,
  `docs/elements/specs/E84-sized-byte-builder-formerly-alloc-SPEC.md`.

## 7. Design audit, 2026-11-08

`pipeline-audit` at DESIGN level, at `689ffaa6`. **Verdict: PASS.** Every §2 line
this design cites was re-opened at `689ffaa6`, and probes q2 to q5, a1, f1 and f2 were
run there (§2.2).

**What holds.** Check 1: the `sys.chiral` spans, the port lines, the callers and the
`buf.chiral` lines carry what §2 says, with the FIXes below. Check 2: no gate under
`tools/test/` or `prog/gate-*.chiral` names `nb-sys-getdents64` or `nb-sys-wait4`, no
timeout bound exists in `nb-sys-poll` (`sys.chiral:308-312`), and `read` is unrefined
(`fd.port:34`), so the delta is real. Check 3: Shapes A, B and C differ in seat, in
copy and in carrier. Check 4: each RESOLVED cites a settled doc or the live source,
and question 6 defers the redeclaration hole to `E262`, minted. Check 5: the band is
`UNASSIGNED` as the arc's spent `E81-E85` requires, both rows are complete, and they
name `E258`, `E259` and `E262`, each minted. Check 6: Shard 7's nine classes and
Shard 1's twenty are copied and each carries an answer.

**The five hard tests.**

1. **`Bytes` at a kernel-writing seat after the change.** None from `lib/ports/`.
   A program extern lowers only through a routing key (a1), and `census.py` finds
   `nb-sys-poll` the one key target that hands a parameter to a syscall that writes
   it. The five other caller-cell wrappers are reached by no key, directly or
   through a callee, and every hand-TAL `ti-bput` into a parameter (`nb-fill`,
   `nb-copy`, `nb-cell-put-i64` and their callers) is reached only with a fresh cell.
   The live route left is a program's own declaration: `nb-poll` at `Bytes` (q3's
   form), `read` unrefined, or its own `Bbuf` (f2). `E262` closes all three
   (question 6), and `X16`'s preconditions hold it closed before sharing builds
   (question 9).
2. **`Bbuf`'s length word at the crossing.** Trustworthy for every handle the
   operations make: allocation is exact at new and grow, and `bbuf-used` only lowers
   it (Shard 7 class 4). `E84`'s `bld-cut` stores its cursor into a `Bld`, and no
   operation turns a `Bld` into a `Bbuf`. f1 refuses a redeclared carrier beside
   `memory/buf`; f2 is the one forge, through `E262`'s hole.
3. **Kernel limits.** The timeout bound matches the kernel's `int` (question 5). The
   kernel reads `nfds` as `unsigned int`, which only shrinks the count (class 5). A
   `read` count under 2^59 and above `MAX_RW_COUNT` allocates its count and receives
   at most `MAX_RW_COUNT` bytes; at 2^40 and 2^58 the arena refuses with rc 1 (q5),
   the limit Shard 1 names.
4. **Repros as gate rows.** q2 is the `poll` key row, its mutant the key restored; q4
   is `read` and `read-key` at -16, their mutants the refinements dropped; alias1 is
   the seat row, its mutant `sock.port` back at `Bytes`; the reach row's mutants add a
   direct key to `nb-sys-getdents64` and a composite reaching `nb-sys-wait4`. q3 and
   f2 are `E262`'s rows and §6 says so.
5. **Order.** `E262` either way, one row moves; `E84` independent since `E275`
   proves `(band x 255)` a byte (`docs/elements/ledger.md:528`); `E83` independent;
   `X16` after both `M16` and `E262` (through `E274`).

**FIXes made here.**
- §1, §2.1, §2.2, question 9: `emitted-speed-X16.md` citations re-aimed after
  `f8b8ddd1` moved its lines (`:146`, `:150-154`, `:150-160`).
- §2.1: the census closed under the call graph, with `census.py`; `nb-rb-tmo`'s cap
  and `poll2`'s unwired seat added.
- §2.2: probes q5, a1, f1 and f2 added.
- §2.4: the Linux limits named as unpinned.
- Question 3: the reach row walks the call graph; a direct-route check missed a
  composite.
- Question 5: the kernel's own reading of the timeout stated.
- Question 6: `read`, `read-key` and the carrier forge added to `E262`'s hole.
- Shard 7, classes 3, 4 and 5: f2 and f1; the length word's bound; `nfds` corrected
  from `nfds_t` to the syscall's `unsigned int`.
- §6: PRB-198 in the catalog row; the reach row's call-graph clause; four mutants
  and the `E262` rows in the ledger row; `sock.port`'s import in the size.

**Prior art.** OCaml 4.06's `bytes` and `nix`'s `&mut [PollFd]` are stated in §2.4,
both unpinned, beside the Linux v6.12 sources fetched for the limits. No `FD` row pins
any of them; the row is owed (MO141).

**The roster id.** `d6fc0f4f` inserted a second `memory-discipline/M16` row (the
arena's page population) above this one at `docs/arcs/memory-discipline-arc.md:239`.
`pack.py`'s `roster_row` takes the first match, so the mint ran with its lookup bound to
this row's text, and the other row still needs its own id.
