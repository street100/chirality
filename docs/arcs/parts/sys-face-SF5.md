---
row: sys-face/SF5
arc: sys-face
title: "the socket server half lowers: `sock-listen` over pathname unix `socket`, `bind` and `listen`, `sock-accept` over `accept4`, each with its `crossing-wraps` row"
kind: port
origin: new
req: 1, 6
status: audited
updated: 2026-11-18
---

# sys-face/SF5: the socket server half lowers

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

The row already carries `E29`, filed `built`, so `pack.py --start` refuses it
(`tools/pack/pack.py:390`, `designed` only from `open`). The state cell was moved
`built -> designed` by `pack.py sys-face/SF5 --reopen designed`, the one backward
writer (`tools/pack/pack.py:1627-1630`), which touches the state cell alone.
This file was written from `docs/arcs/parts/_TEMPLATE.md` by hand.

## 1. The obligation

- **The row:** a program that calls `sock-listen` and `sock-accept` compiles,
  emits and runs: a listening unix stream socket bound to a filesystem path, and
  an accepted connection on it, each returned through its declared result sum.
- **Serves:** requirement 1 of [[arcs/sys-face-arc]], "The declared crossing
  surface and the lowered one are the same set" (`docs/arcs/sys-face-arc.md:130`),
  where `sock-listen` and `sock-accept` are two of the twelve unlowered externs;
  and requirement 6, "No crossing the tree's own code needs is undeclared"
  (`:163`), which names the absent `bind` at `:167-168`.
- **Goal:** [[goals/self-hosting]], condition 5, through the arc
  (`docs/arcs/sys-face-arc.md:11`). Downstream, [[goals/own-web]] §State
  2026-11-18 names these crossings as part of what keeps shrednet's local
  transport unbuilt (`docs/goals/own-web.md:169-173`), and `shrednet/SN5` links
  two programs "through the destination's socket, a listening address (`E29`)"
  (`docs/arcs/shrednet-arc.md:173`).
- **Ownership is ruled.** `records/author-calls.md:81`, 2026-11-18, applied as
  "`sock-listen`, `sock-accept` and `bind` with `sys-face/SF5` (`E29`); both on
  the build list".

## 2. What the tree holds

Measured in the working tree 2026-11-18.

- **Bank:** [[banks/port]], Shard 8 holds `Sock` and `LSock` as one wire in two
  protocol states (`docs/arcs/shrednet-arc.md:54-55` reads it so, against
  `lib/ports/sock.port:16-17`). [[banks/capability]] carries the linear handle as
  the authority. [[banks/attack-position]] Shard 7, the crossing, is swept
  (`docs/banks/attack-position.md:224-239`); its table is carried after §5. Of a
  socket server, the face and the result sums are built, the client floor is
  built, and the server floor is absent.

| what exists | where | rung | reached by |
|---|---|---|---|
| the face: `(extern sock-listen (=> Str LisR))`, `(extern sock-accept (=> (1 l LSock) AccR))`, `(extern lsock-close (=> (1 l LSock) Unit))` | `lib/ports/sock.port:64-66` | IMPLEMENTED (declared, checked) | `prog/demo/node-sensor.chiral:22-28`; `prog/demo/profile-node-sensor.chiral:14` names all three in a port set |
| the result sums, `LisR` (`lis-r (1 l LSock)` / `lis-err (msg Str)`) and `AccR` (`acc-r (1 l LSock) (1 s Sock)` / `acc-err (msg Str)`) | `lib/ports/sock.port:41-43`, `:28-30` | IMPLEMENTED | `prog/demo/node-sensor.chiral:23-27`, the only caller in the tree |
| the custody law the sums state: "a real error is a corpse -- the *-err arm drops the operand handle" | `lib/ports/sock.port:4-8` | written | E29 v1, `docs/elements/specs/E29-sockets-SPEC.md:86`, Decision 2 |
| `LSock` as a word carrier, so a crossing taking or returning one peels | `lib/lowering/compile-front.chiral:45` | BUILT (E123) | every compile through `porttype-word?` |
| the release: `lsock-close -> nb-sys-close` | `lib/lowering/tal/crossing-wraps.chiral:52` | ENFORCED | erase's `cw-lookup` at `lib/lowering/tal/erase.chiral:343` |
| `socket(2)` as a single-syscall helper, value in, rax out: `nb-sys-socket`, nr 41, its type argument a register | `lib/lowering/tal/sys.chiral:1033-1036`, row `lib/lowering/tal/target-linux.manifest:50` | BUILT | `nb-sock-connect-t` at `sys.chiral:1083`, `nb-sock-connect-in-t` at `:1125` |
| the `sockaddr_un` packer and its tight length, pure byte ops: `nb-sa-un-pack` (zero-filled cell, family 1 at offset 0, path at offset 2) and `nb-sa-un-len` (2 + strlen + 1). Its own comment: "Reusable by the future sock-listen bind" | `lib/lowering/tal/sys.chiral:1046-1071`, `:1059` | BUILT | `nb-sock-connect-t` at `:1093-1095` |
| the fused client acquisition this row mirrors: `socket` then `connect`, close-on-error, two-level `ti-tcase` and `ti-cona` assembling `ConnR` | `lib/lowering/tal/sys.chiral:1073-1111`, row `crossing-wraps.chiral:49` | BUILT (E127) | `prog/samples/e127_sock_connect_err.prog`, whose header at `:10` records the server side as deferred |
| the reason a fused body issues no `ti-sys`: "a name maps to exactly ONE syscall number at the E76 chokepoint" | `lib/lowering/tal/sys.chiral:1022-1029` | ENFORCED | `sys-check` row-find |
| a byte search returning an index or -1, callable cross-lib: `nb-bfind(cell, byte)` | `lib/lowering/tal/bytes.chiral:381-385` | BUILT | `lib/lowering/tal/sys.chiral:1719` |
| close-on-exec at every descriptor-creating open since E110: `O_CLOEXEC` on open-rw, open-create, open-wo | `lib/lowering/tal/sys.chiral:74`, `:789-795`, `:806-810`, `:822-827` | IMPLEMENTED for the three opens; both memfd callers pass flags 0 (`sys.chiral:279`, `:1183`; PRB-230, measured by `shrednet/SN4`'s design) | `docs/elements/catalog.md:446` (E110) |
| the client socket crossings set no close-on-exec: `nb-sock-connect-t` passes type 1 | `lib/lowering/tal/sys.chiral:1081-1083` | IMPLEMENTED as is | the inheritance class is `tool-authority/TA4`'s (`docs/definitions/bug-classes.md:75`) |
| the syscall numbers, pinned: accept 43, bind 49, listen 50, accept4 288 | `.planning/sources/LXSYSTBL64.txt:55`, `:61`, `:62`, `:300` | pinned 2026-10-04 | none: no manifest row for any of the four (`target-linux.manifest:20-72`) |
| what an unlowered crossing does today: the lookup misses, `prim2lib` refuses loud at emit ("prim not in native subset"), and the profile gate's `ports->keys` drops the port silently | `lib/lowering/tal/erase.chiral:343`, `:280-282`; `lib/lowering/compile-emit.chiral:265-273` | ENFORCED | the arc measured it at `docs/arcs/sys-face-arc.md:81-82`, whose spans (`erase.chiral:216-223`, `compile-emit.chiral:220-221`) predate E261's move |
| E29's own SPEC, CPython era: Decision 2 makes every error arm a corpse and DEFERS "does a self-hosted wrapper still need an explicit local close on the operand error path?" to the native socket element; Decision 5 calls the native crossings "a distinct later element" | `docs/elements/specs/E29-sockets-SPEC.md:86`, `:89`, residue `:194-202` | history | this design takes both |
| the catalog and ledger cells for E29 | `docs/elements/catalog.md:144`; `docs/elements/ledger.md:193`, `:452` | the catalog cell states the server half unlowered; the ledger reads `built` | |

**Three measurements beyond the row.**

**One.** The corpse law leaks a descriptor wherever the wrapper does not close.
`lib/ports/sock.port:4-8` gives the reason the operand is dropped on error as
"the bridge/kernel is done with the fd", and E29's Decision 2 grounded it in
"an `OSError` abandons the Python socket; GC closes the fd"
(`docs/elements/specs/E29-sockets-SPEC.md:86`). That referent is evicted. In the
native tree `nb-sock-send-go-t`'s error arm builds `(send-err msg)` at
`lib/lowering/tal/sys.chiral:965` and `nb-sock-recv-t`'s builds `(recv-err msg)`
at `:1003`; neither calls `nb-sys-close`, and the `Sock` is gone from the type.
The kernel fd stays open with no handle left to close it. The two client
acquisitions do close on failure (`:1100-1101`, `:1141-1142`), where no handle
was ever minted. For `sock-accept` this decides a shape (§4); for E125's two arms
it is residue (§3).

**Two.** The Wayland client path needs none of the three. The `E199` design
measured it at `docs/arcs/parts/native-window-W5.md:352`: `wl-client.chiral` is a
client whose acquisition is `sock-connect`. What `docs/goals/own-web.md:172`
attributes to Wayland holds only for a program that serves Wayland clients,
which nothing rosters. The rendezvous such a server binds is a pathname socket,
so the answer below covers it.

**Three.** The unix address ABI, read 2026-11-18 from man7.org `unix(7)` and
**unpinned** (owed research, §5 question 9): "On Linux, sun_path is 108 bytes
in size"; "an abstract socket address is distinguished (from a pathname socket)
by the fact that sun_path[0] is a null byte"; "Socket permissions have no meaning
for abstract sockets"; "On Linux, connecting to a stream socket object requires
write permission on that socket"; "Binding to a socket with a filename creates a
socket in the filesystem that must be deleted by the caller"; `EADDRINUSE`
"the filesystem socket object already exists". Re-read 2026-11-18 at audit, also
unpinned: "pathname sockets honor the permissions of the directory they are in";
"The socket file has all permissions enabled, other than those that are turned
off by the process umask(2)"; `SO_PEERCRED` "returns the credentials of the peer
process connected to this socket", "in effect at the time of the call to
connect(2), listen(2), or socketpair(2)", and is possible "only for connected
AF_UNIX stream sockets and for AF_UNIX stream and datagram socket pairs"; and of
`SO_PASSCRED`, "When this option is set and the socket is not yet connected, a
unique name in the abstract namespace will be generated automatically". From
man7.org `accept(2)`, unpinned: "Linux accept() (and accept4()) passes
already-pending network errors on the new socket as an error code from accept()",
and the application should "treat them like EAGAIN by retrying"; FD-206 (2026-11-18) pins that this covers TCP/IP only, and AF_UNIX's `unix_accept` passes no pending error, so question 4 rests on its other two grounds. `nb-sa-un-pack` checks none of
the first two: a `Str` of 108 bytes or more packs a cell longer than the
structure, and a `Str` whose first byte is 0 selects the abstract namespace with
no sign in the type (`lib/lowering/tal/sys.chiral:1061-1071`).

**Prior art.** `records/findings.md` holds no row on socket servers: a grep for
`socket`, `AF_UNIX`, `sockaddr`, `accept4` and `SOCK_CLOEXEC` returns only
FD-185's crossing classes (`:5760`) and unrelated hits. How published servers
meet the cleanup fork, from memory and unpinned: libwayland's server takes a
`flock` on a `.lock` file beside the socket, then removes a stale socket path and
binds; Go's `net.Listen("unix")` removes the path on `Close` for a listener it
created; Rust's `std::os::unix::net::UnixListener::bind` and CPython's
`socket.bind` leave the file to the caller. Each is owed a pin before a gate
rests on it (§5 question 9).

## 3. The delta

The face, the sums, the carrier, the release, `socket(2)` and the address packer
are built. Missing:

1. **No floor for `bind`, `listen` or `accept`.** No TAL body, no manifest row
   for nr 49, 50, 43 or 288.
2. **No wrapper for `sock-listen` and no row.** Nothing turns a path into a bound,
   listening descriptor and a `LisR`.
3. **No wrapper for `sock-accept` and no row.** Nothing turns a listening
   descriptor into an accepted one and an `AccR`.
4. **No path guard.** A path of 108 bytes or more, an empty path, or one holding
   a NUL anywhere reaches the kernel; a leading NUL silently means the abstract
   namespace. This is shared with `sock-connect` through `nb-sa-un-pack`.
5. **`AccR`'s error arm, as declared, leaks or kills.** A native wrapper either
   leaves the listener's fd open with its handle dropped (Measurement one), or
   closes it and ends the server on one transient accept failure.
6. **No gate.** No root calls `sock-listen`, and no phase runs one.

**There is no `bind` extern to add.** `sock-listen (=> Str LisR)` is declared as
socket, bind and listen in one crossing, which is what its CPython referent did
(`docs/elements/specs/E29-sockets-SPEC.md:64-65`, "`_socklisten` already does
`bind`+`listen(1)`"). The row's "a `bind` extern" is met by a `bind` floor
crossing behind the declared face; §4 Shape B weighs a separate extern and §5
declines it.

**Verdict:** a real delta, one element wide.

**Residue this row does not carry**, named so the mint does not absorb it:

| residue | owed as |
|---|---|
| `send-err` and `recv-err` drop the `Sock` and leave the fd open (`lib/lowering/tal/sys.chiral:965`, `:1003`), E125's arms, CWE-775 (`.planning/sources/CVCWECSV.txt:627`) | PRB-228 (`records/lenses/problems.md:2981`), opened 2026-11-18 after this design; `sys-face/SF15` homes E125 |
| removing a pathname socket after use | `sys-face/SF19` (`E149`, minted, `design`): unlink is filesystem mutation, "write authority is its own grant" (`docs/elements/catalog.md:469`) |
| polling a listener beside its connections: `nb-poll` takes a cell of raw fds and an `LSock` yields none | `shrednet/SN7`, whose connection reads readiness by `nb-poll` (`docs/arcs/shrednet-arc.md:175`) |
| the peer's credentials (`SO_PEERCRED`, nr 55 `getsockopt`, `.planning/sources/LXSYSTBL64.txt:67`) | a separate crossing on `Sock`, §5 question 13; owed a row, unrostered |
| the socket file's mode, which the process umask sets at bind (`unix(7)`, §2 Measurement three) | unrostered: the tree has no `umask` or `fchmodat` crossing. The access control this element relies on is the directory's, which the caller chooses |
| the client crossings' missing close-on-exec (`sys.chiral:1081-1083`, `:1123-1125`, socketpair at `:910-912`) | `tool-authority/TA4`, the inheritance default (`docs/definitions/bug-classes.md:75`) |
| listen-side AF_INET | `native-protocol/N3` (`docs/arcs/native-protocol-arc.md:62`) |
| `shrednet/SN6`'s ruling that `socket` names an endpoint's address, applied to shrednet's rows by `SN40` (`docs/arcs/shrednet-arc.md:15`) | a rename of the `sock-*` crossings, if one is wanted, is the orchestrator's to home; this element keeps the names the face declares |

## 4. The shapes

What genuinely differs: whether bind is its own crossing, where the path guard
sits, and what `sock-accept`'s error arm carries. The floor form (single-syscall
helpers under a fused body) is settled by `lib/lowering/tal/sys.chiral:1022-1029`
and is common to every shape.

### Shape A: the declared face, fused at the floor, guard in the routine, the listener returned on accept error

- **Form.** Three new single-syscall helpers, each with its own manifest row:
  `nb-sys-bind` (49), `nb-sys-listen` (50), `nb-sys-accept4` (288), on the
  `nb-sys-connect-t` shape (`sys.chiral:1041-1044`); `socket` reuses
  `nb-sys-socket` with type `SOCK_STREAM | SOCK_CLOEXEC`. One pure helper,
  `nb-sa-un-ok(path)`: 1 when the byte length is 1 to 107 and `nb-bfind(path, 0)`
  is -1, else 0. Two fused wrappers issuing no `ti-sys`:
  - `nb-sock-listen(path)`: guard, else `lis-err`; `socket`, else `lis-err`;
    pack and `bind`, else close and `lis-err`; `listen` with a constant backlog,
    else close and `lis-err`; `lis-r fd`.
  - `nb-sock-accept(lfd)`: `accept4(lfd, 0, 0, SOCK_CLOEXEC)`; `>= 0` builds
    `acc-r lfd sfd`; `< 0` builds `acc-err msg lfd`.
  `AccR`'s error arm gains the listener: `(acc-err (msg Str) (1 l LSock))`, and
  `sock.port`'s header states accept as the arm where the operand survives.
  `nb-sock-connect-t` calls the same guard before `socket`. Two rows,
  `sock-listen -> nb-sock-listen`, `sock-accept -> nb-sock-accept`.
- **Costs.** Six `TIFn`s (about 115 lines on `nb-sock-connect-t`'s 39), three
  manifest rows, two table rows, one sum field, one caller arm
  (`prog/demo/node-sensor.chiral:26`), about 10 lines in `nb-sock-connect-t`.
- **Forbids.** The abstract namespace, from either end: a leading NUL is the
  guard's refusal. A listener lost to a transient accept failure. A bound
  listener fd or an accepted fd inherited across exec. A socket existing unbound
  or bound and unlistening, since no such state has a handle. Client-side bind,
  which nothing in the tree asks for.

### Shape B: staged externs with a type per protocol state

- **Form.** `sock-open-un : (=> Unit USockR)`, `sock-bind : (=> (1 u USock) Str
  BindR)`, `sock-listen : (=> (1 b BSock) LisR)`, two new porttypes, each step its
  own wrapper and row.
- **Costs.** Two porttypes, each added to `porttype-word?`
  (`lib/lowering/compile-front.chiral:41-50`) and to the port registry; three
  sums, three wrappers, three rows; `sock-listen`'s declared signature changes,
  so every caller and the `node-sensor` profile change; every caller writes three
  cases where it wrote one.
- **Forbids.** Nothing Shape A permits, and it admits states nothing uses. Its one
  gain is a seat between socket and bind for options (`SO_PASSCRED`) and for a
  named client, and no row or caller wants either. The face as declared at
  `lib/ports/sock.port:64` is the fused one, and E29 v1 typed it so on purpose
  (`docs/elements/specs/E29-sockets-SPEC.md:109-116`).

### Shape C: Shape A with the path checked in the type

- **Form.** A pure surface constructor `un-path : (-> Str (Maybe UnPath))`
  refusing the same inputs, and `sock-listen` and `sock-connect` taking `UnPath`.
- **Costs.** A new data type and its module; both declared signatures change, with
  every caller of `sock-connect` (`prog/demo/wl-client.chiral`, the sensor
  demos, `prog/samples/e127_sock_connect_err.prog`) and of `sock-listen`
  rewritten; the floor still terminates the string.
- **Forbids.** An unchecked path at check time. The refusal reaches the program
  one step earlier and arrives in the same place, an error the caller must case.
  The bank's own holder for this class is "type: a path or name crosses as a
  counted string the routine terminates; interior NUL refused"
  (`docs/banks/attack-position.md:235`), which the routine-side guard meets.

### Shape D: Shape A keeping `AccR` as declared, close on error

- **Form.** `nb-sock-accept`'s error arm closes the listener, then `acc-err msg`.
- **Costs.** One `ti-call` fewer field; no caller changes.
- **Forbids.** A server surviving one failed accept. `accept4`'s failures on a
  live listener (an aborted handshake, a descriptor limit reached) leave the
  listener valid; under this shape any of them ends the server, and a peer that
  connects and resets is enough (CWE-400, `.planning/sources/CVCWECSV.txt:345`).
  The arm that keeps D's custody honest is the arm that makes it unusable for
  `shrednet/SN7`'s one connection value.

**The tree does not settle all of it.** The floor form is settled
(`sys.chiral:1022-1029`). The error-arm custody was deferred to this element by
its own SPEC (`docs/elements/specs/E29-sockets-SPEC.md:86`), so it is chosen here.
Not `direct`: the element takes a SPEC.

## 5. The call

- **Chosen:** **Shape A.** It keeps the declared face (`lib/ports/sock.port:64`)
  and the floor family unchanged (`nb-sock-connect-t`, `sys.chiral:1078`); its
  guard meets the bank's holder for the string class at the routine
  (`docs/banks/attack-position.md:235`) without rewriting every client; and its
  accept error arm follows the tree's newer custody precedent, `SendFdR`'s
  `sfd-err` returning the `Sock` and the `Fd` (`lib/ports/sock.port:47-52`),
  over a corpse law whose premise, a collector closing the fd, left with CPython.

- **Unix-domain bind, settled: pathname only.** The listener binds a filesystem
  path and refuses the abstract namespace. Pathname is what both named consumers
  need: `shrednet/SN5`'s "listening address" and `SN7`'s local stream over a
  unix `Sock` (`docs/arcs/shrednet-arc.md:173`, `:175`), and a Wayland server's
  rendezvous, which is a socket in the runtime directory (libwayland's practice,
  unpinned, §5 question 9). `SN6` rules a socket to be an endpoint's address
  "defined one way" (`docs/arcs/shrednet-arc.md:174`); one local address form
  keeps that. Pathname carries the access control unix sockets have: the
  directory's permissions, which the kernel honors on connect, and the file's
  mode, which the process umask sets at bind (`unix(7)`, §2 Measurement three).
  Abstract names carry none, so an abstract listener is reachable by every
  process in the network namespace, an unknown program included; it is the
  weaker rendezvous, nothing in the tree asks for it, and adding it later is one
  address arm. A stale path makes `sock-listen` return `lis-err` loudly;
  removing it is `sys-face/SF19`'s, so a Wayland server that restarts over its
  own stale socket needs `SF19` too, and this element does not claim one.

- **The gate**, in the Phase 20 shape (`tools/test/run-tests.sh:335`,
  `tools/test/transport.sh:164-171`): roots under `prog/samples/`, each run and
  judged by exit code, hermetic, one process, no network. The harness removes the
  socket path before and after each run, since no crossing can.
  - **S1, the round trip.** `sock-listen p`, `sock-connect p`, `sock-accept l`,
    `sock-send` on the client, `sock-recv` on the accepted end, bytes equal, three
    closes. The connect completes before the accept because the kernel queues it
    on the backlog: an unpinned reading the SPEC measures first. S1 also gives
    `E127`'s success arm the peer its ledger row calls missing
    (`docs/elements/ledger.md:213`).
  - **R1 to R6, the refusals, each `lis-err`.** A leading NUL (the abstract
    namespace); an interior NUL; 108 bytes; empty; a second `sock-listen` on a
    live path; a `sock-listen` on a path left by an earlier closed listener.
  - **S2, a failed accept leaves a listener.** The phase script runs the root
    under `ulimit -n` set so that, with the listener and one queued client
    open, no descriptor is free: `accept4` fails `EMFILE`, the root takes
    `acc-err` with the `LSock` back, frees one descriptor it holds, accepts
    again on the same listener and reads the client's bytes. The limit is the
    harness's, so no crossing is owed for it; the descriptors the runtime itself
    holds, and that `EMFILE` leaves the connection queued, are readings the
    SPEC measures before pinning the number.
  - **Mutants.** The guard removed: R1 and R2 must redden. The close on the bind
    failure removed: the SPEC names the observation. Shape D's close put back
    into the accept error path: S2 must redden.
  - **Bound.** Close-on-exec is set and not observed: the `fcntl` readback
    takes a raw integer (`lib/ports/fd.port:36`) and an `LSock` yields none.
    The SPEC names an observation or states it as a limit.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | E29 v2, or a new element | RESOLVED: a new element, homed on this row beside `E29` | E29's own SPEC calls the native socket crossings "a distinct later element" (`docs/elements/specs/E29-sockets-SPEC.md:89`); every native socket family since minted its own number: E125, E126 and E127 as separate elements over E29 (`docs/arcs/parts/native-window-W5.md:353`), E129 (`lib/ports/sock.port:55-60`) and E199 (W5's own). E29 v1, the typed sums, is built (`lib/ports/sock.port:22-46`), so its `built` cell is honest once its title stops claiming the floor. A row may carry two elements (`tools/pack/pack.py:220-227`, `bridge/C4`), so `E29` keeps its home under condition 5 |
| 2 | A `bind` extern, or bind behind `sock-listen` | RESOLVED: a floor crossing behind the declared face | `lib/ports/sock.port:64` declares listen as one crossing from a path; E29 v1 typed it so (`docs/elements/specs/E29-sockets-SPEC.md:111-117`); Shape B's staged types serve no caller: no `lib/` or `prog/` file binds a socket outside listen, by grep 2026-11-18. Requirement 6 is observed as no `declare`-only stub where a crossing belongs (`docs/arcs/sys-face-arc.md:163-164`), and none stands for bind; requirement 1's second half, every `sys-row` reachable from an extern (`:130-133`), holds with row 49 reached from `sock-listen`. The arc row's "no `bind` extern anywhere" (`:182`) and own-web's "`bind` [is] missing" (`docs/goals/own-web.md:76`, `:170-171`) measure the absent syscall crossing, which row 49 and `nb-sys-bind` supply; their cells are re-measured once this builds. The one seat Shape B adds, between socket and bind, holds only options no row wants, and the peer-credential row (question 13) needs no seat there |
| 3 | Pathname, abstract, or both | RESOLVED: pathname; a leading NUL refused | the consumers above (`docs/arcs/shrednet-arc.md:173`, `:175`); the bank's string class (`docs/banks/attack-position.md:235`) refuses the NUL that selects abstract |
| 4 | `sock-accept`'s error arm | RESOLVED: the listener threads back, `(acc-err (msg Str) (1 l LSock))` | Decision 2 resolved every error arm a corpse and deferred the native close question here (`docs/elements/specs/E29-sockets-SPEC.md:86`); its residue says the self-hosted wrapper "must close-on-error at the floor" (`:198-200`), which is Shape D for accept. This element departs from both for accept's operand alone, on three grounds. Decision 2's premise, that "the errored fd is not a *live* resource the caller still holds" (`:86`), is false for a listener: `accept(2)`'s failures leave the listening socket open, and Linux hands pending network errors to accept with the advice to retry (§2 Measurement three). The same SPEC's Decision 1 threads a durable authority back "through every arm, error arms included" (`:85`, `lib/ports/clock.port:21-27`), and a listener is reused across accepts as a `Clock` is across reads. And `decision-effect-facets.md:69-71` admits no implicit destructor, which a close inside the wrapper on a handle the program holds would be. `SendFdR` (`lib/ports/sock.port:47-52`) is the socket-side precedent. Decision 2 cites no author ruling, so the departure is the session's by principle. Close-on-error stands where no handle was minted, question 5. One caller changes, `prog/demo/node-sensor.chiral:26` |
| 5 | `sock-listen`'s error arm | RESOLVED: corpse kept, the wrapper closes what it opened | no handle exists before success, and `nb-sock-connect-t` closes on the same failures (`sys.chiral:1100-1101`) |
| 6 | Close-on-exec on the listener and the accepted fd | RESOLVED: `SOCK_CLOEXEC` on `socket`, `accept4` with `SOCK_CLOEXEC` | every descriptor-creating open since E110 sets it (`sys.chiral:74`, `:793`, `:806`, `:822`); `bug-classes.md:75` names inheritance as an unheld part of the leak class, CWE-403 (`.planning/sources/CVCWECSV.txt:348`) |
| 7 | Backlog | RESOLVED: a constant in the wrapper; the SPEC pins the value with its source | the declared face carries no backlog (`lib/ports/sock.port:64`), and no caller asks for one |
| 8 | Does the path guard also go into `sock-connect` | RESOLVED: yes, one helper both bodies call | the class is the same on both ends and the packer is shared (`sys.chiral:1046-1071`); leaving connect unguarded holds the class at one end |
| 9 | The `unix(7)` readings and the cleanup prior art | DEFERRED: a `research` run's `FD` row, owed before the SPEC's gate rests on them | `records/findings.md:23-24`: "A citation nobody can open is not evidence." Questions 4 and 13 cite them as corroboration beside in-tree grounds that decide alone; the gate's queueing and `EMFILE` readings (S1, S2) the SPEC measures first |
| 10 | Removing a stale socket path | DEFERRED: `sys-face/SF19` (`E149`) | filesystem mutation is its own grant (`docs/elements/catalog.md:469`) |
| 11 | Polling a listener | DEFERRED: roster row `shrednet/SN7`, open | the connection that reads readiness (`docs/arcs/shrednet-arc.md:175`) |
| 12 | Tags written as literals in the two new `ti-cona` bodies | DEFERRED: `E300` (`lowering-and-emit/LE41`, specced) | PRB-190; until it lands, S1, S2 and R1 to R6 reach each built arm |
| 13 | Does accept read the peer's credentials (`SO_PEERCRED`) | RESOLVED: no; a separate crossing on `Sock`, owed a row | `SO_PEERCRED` belongs to every connected unix stream socket and socket pair, captured at connect, listen or socketpair (`unix(7)`, §2 Measurement three), so it is one crossing on `Sock` that `sock-connect`'s, `sock-accept`'s and `socketpair`'s results all reach; folded into `AccR` it would serve one of three acquisitions and leave a client unable to ask who listens, which a stale or squatted path makes the question that matters. Its consumer is unsettled: `shrednet/SN23`'s insecure identity is "self-asserted bytes the party chooses" (`docs/arcs/shrednet-arc.md:191`), a seal that crosses a tether too, where no kernel credential exists; whether the local medium also checks a uid is `SN23`'s or `SN7`'s design. The crossing carries its own sweep: `getsockopt` writes a caller's cell (Shard 7, the first class), which this element's `accept4 (0, 0)` avoids, and the `ucred` pid is captured at connect and can name a reused process. It must read `SO_PEERCRED` and not `SO_PASSCRED`, which autobinds an abstract name. Accept without it returns exactly the declared `AccR` and nothing downstream reads a credential, so this element is complete without it, no stand-in for it |

No NEEDS-AUTHOR. `records/author-calls.md` earns no row.

## The position: the crossing

[[banks/attack-position]] Shard 7 (`docs/banks/attack-position.md:224-243`),
each class against this element. The last four rows were joined to the shard
from this design's sweep after it was written (`:240-243`).

| class | CWE | today | held by |
|---|---|---|---|
| the kernel writes past the cell it was handed | 787, 120 | no server crossing exists | construction: `accept4` is handed no address cell (0, 0); `bind` and `listen` write nothing back |
| the kernel writes into an immutable or shared cell | 471 | | construction: the one cell crossing is the `sockaddr_un`, which `bind` reads, freshly built by `nb-sa-un-pack` (`sys.chiral:1065`) |
| an extern declared at a type that differs from the routine | 686, 843 | `sock-listen` and `sock-accept` declared, unlowered | the wrappers build exactly `LisR` and `AccR`; S1 runs both success arms and S2 the accept error arm; `enforcement/N70` holds the extern table in general |
| a handle forged from an integer | 822, 843 | | `LSock` and `Sock` minted only from a kernel return inside the wrapper; the atom pin of `E262`; linear handles |
| an argument truncated at the crossing | 197, 681 | | construction: no program integer crosses; the path is the only input, and flags and backlog are constants |
| a string without its terminator, or with an interior NUL | 170, 158 | unheld at `nb-sa-un-pack` for `sock-connect` | gate in the routine: `nb-sa-un-ok` refuses an empty path, 108 bytes or more, and any NUL, which includes the leading NUL that means abstract; the terminator from the zero-filled cell (`sys.chiral:1065`); R1 to R4 and the guard mutant |
| a kernel error read as a value, one code two meanings | 393, 252 | | errors as values: `lis-err` and `acc-err` arms. Named limit: the message is empty and carries no errno, the precedent at `lib/ports/sock.port:36`, so `EADDRINUSE` and `EACCES` read alike. On accept it costs nothing a caller needs: the failures `accept(2)` lists that a live `LSock` can still meet (`EINTR`, `ECONNABORTED`, `EMFILE`, `ENFILE`, `ENOBUFS`, `ENOMEM`, `EPROTO`) are transient, and `EBADF`, `ENOTSOCK`, `EINVAL` and `EFAULT` are unconstructible with a minted listener and no address cell, so retry is the one response |
| a double fetch from shared memory | 367 | | not reached: no shared mapping crosses |
| a call the effect row did not grant | 862 | | the port gate, `E261`; `profile-node-sensor` names all three (`prog/demo/profile-node-sensor.chiral:14`), and the rows end `ports->keys`' silent drop (`compile-emit.chiral:265-273`) |
| a far-side routine builds its result at the wrong tag or field order | 843 | PRB-190 | `E300` (§5 question 12); S1, S2 and R1 to R6 reach every arm built |
| a socket file left on disk after its listener ends | 459 | | a stale path is `lis-err` (R6), never removed silently; removal is `sys-face/SF19` (`E149`) |
| a socket name with no access control (the abstract namespace) | 284 | | the path guard refuses a leading NUL (R1), so every listener is a pathname the directory's permission gates |
| one failed accept ends the listener | 400 | | `acc-err` returns the `LSock` (§5 question 4); S2 and the Shape D mutant |
| an error arm that consumes a handle without closing it | 772, 775 | PRB-228 | for this element's arms: `lis-err` mints no handle and the wrapper closes what it opened; `acc-err` returns the `LSock`. E125's two arms stay PRB-228's, owned by `sys-face/SF15` |

## 6. The mint packet

- **Elements:** **one.** The six bodies, the three manifest rows, the two table
  rows and `AccR`'s field constrain each other: a table row names a wrapper that
  must exist; each wrapper's `ti-call`s name helpers that must be in `sys-lib`
  and permitted; the accept wrapper's tag and field order is `AccR`'s
  declaration. The connect guard is the same helper. The gate rides inside, on
  the E125 and E127 precedent.
- **Mechanics.** `pack.py --mint` refuses a row that already carries an element
  (`tools/pack/pack.py:1343-1345`), so this mint is written by hand, as
  `checker-core/CK14` did for `E7` (`docs/arcs/parts/checker-core-CK14.md:296`):
  allocate the next free number, place the two rows below in their sections, set
  the roster row's element cell to `` `E29`, `E338` `` and its state to
  `minted`, and replace E29's two cells as given. `--spec --start E338` then
  finds this row by element.
- **Band:** `UNASSIGNED`. [[arcs/sys-face-arc]] reserves none
  (`docs/arcs/sys-face-arc.md:20`); `docs/decisions/decision-lane-split.md:60-61`
  takes the next free number. Measured 2026-11-18, the highest in the catalog and
  ledger is E337.
- **Catalog row** (section IV, `docs/elements/catalog.md:135`, columns `| E# | Element | State / location | Reference (class) | Track |`):

  `| E338 | The socket server half lowers: `sock-listen` as socket (SOCK_CLOEXEC), bind and listen on a pathname unix address, `sock-accept` as accept4 (SOCK_CLOEXEC), each a fused TAL wrapper over single-syscall helpers, with its `crossing-wraps` row; a path guard (1 to 107 bytes, no NUL, so never the abstract namespace) shared with `sock-connect`; `AccR`'s error arm returns the listener | Not built: the face is declared at `lib/ports/sock.port:64-66` and the sums at `:28-30`, `:41-43`; `nb-sys-socket` and `nb-sa-un-pack` are built (`lib/lowering/tal/sys.chiral:1033`, `:1061`); no body, manifest row or table row exists for bind (49), listen (50) or accept4 (288). Design `docs/arcs/parts/sys-face-SF5.md` | Linux socket ABI, `unix(7)` (`SPEC`); numbers pinned at `.planning/sources/LXSYSTBL64.txt:61`, `:62`, `:300` | SH |`

- **Ledger row** (`SYS` section, beside E29 at `docs/elements/ledger.md:193`, columns `| E# | Module | State | Title | Cites | Track |`):

  `| E338 | sys-net | design | Socket server half lowers: `nb-sock-listen` (guard, socket SOCK_CLOEXEC, bind, listen, close on each failure) and `nb-sock-accept` (accept4 SOCK_CLOEXEC, listener returned on error) over `nb-sys-bind`/`nb-sys-listen`/`nb-sys-accept4`, the `nb-sa-un-ok` path guard also called by `nb-sock-connect`; pathname unix only. Gate: round trip S1, accept-failure survival S2, refusals R1-R6 | →`sys-face/SF5` | SH |`

- **E29, by hand, replacing `docs/elements/catalog.md:144`:**

  `| E29 | Sockets: the typed face, `Sock`/`LSock` and every fallible op's error carried in its result sum | BUILT: the sums at `lib/ports/sock.port:22-46`, the externs at `:54-74`. Native lowering is other elements': the client acquisition E127 and E129, use E125, the pair E126, fd passing E199, the server half E338 | Linux socket ABI (`SPEC`) | SH |`

- **E29, by hand, `docs/elements/ledger.md:193`:** title cell to `Sockets: the typed face and result sums (lowering is E125-E127, E129, E199, E338)`, state `built`; and `:452`'s note to point at E338.

- **Size.** Five files in the element, the fixpoint dominating.

  | file | change | lines | basis |
  |---|---|---|---|
  | `lib/lowering/tal/sys.chiral` | three helpers, `nb-sa-un-ok`, two wrappers, six `sys-lib` entries, the guard into `nb-sock-connect-t` | about 125 | `nb-sys-connect-t` is 4 lines, `nb-sock-connect-t` 39 (`:1073-1111`) and the listen wrapper is one syscall longer; accept on `nb-sys-socketpair-t`'s two arms (`:908-933`) |
  | `lib/lowering/tal/target-linux.manifest` | rows 49, 50, 288 | 3 | one row each |
  | `lib/lowering/tal/crossing-wraps.chiral` | two rows | 2 | |
  | `lib/ports/sock.port` | `AccR`'s field and the header's accept sentence | about 4 | |
  | `prog/demo/node-sensor.chiral` | the `acc-err` arm discharges the listener | 1 to 2 | |
  | gate | roots S1, S2, R1 to R6 under `prog/samples/`, and a phase per the rule at `tools/test/run-tests.sh:358` | about 200 | Phase 20's script is the shape |

  `sys.chiral`, the manifest and the table are in the compiler's closure, so the
  build rule runs.

- **Related:** [[arcs/sys-face-arc]], `sys-face/SF1` (the twelve), `SF15`
  (`E125`), `SF17` (`E127`), `SF19` (`E149`), `native-window/W5` (`E199`),
  `shrednet/SN5`, `SN7`, `native-protocol/N3`, `tool-authority/TA4`,
  `lowering-and-emit/LE41` (`E300`), `records/author-calls.md:81`,
  [[banks/attack-position]] Shard 7.

**Owed by the orchestrator, none of it this run's:** a row for the peer-credential
crossing on `Sock` (§5 question 13), homed where `SN23` or `SN7` can consume it;
the `research` run of §5 question 9, which now also pins the `SO_PEERCRED`,
directory-permission and `accept(2)` readings of §2 Measurement three; and, once
this builds, the re-measure of `docs/arcs/sys-face-arc.md:81-82`, `:168`, `:182`
and `docs/goals/own-web.md:76`, `:170-171`, which state `bind` missing and cite
spans E261 moved.
