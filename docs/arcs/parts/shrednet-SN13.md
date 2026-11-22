---
row: shrednet/SN13
arc: shrednet
title: what a kind of sending narrows; three protocols and their union, the bus link's handles held outside the shared link sum
kind: decision
origin: new
req: 2
status: audited
updated: 2026-11-22
---

# shrednet/SN13: what a kind of sending narrows

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.
>
> Written without `pack.py --start`; the roster row reads `designed` at
> `docs/arcs/shrednet-arc.md:181`. Port lines are cited at `HEAD` (`git show
> HEAD:`), since `lib/ports/sock.port` and `lib/ports/fd.port` carry another
> lane's uncommitted edits; `shrednet-SN7.md` lines are cited at `2d7fa478`,
> which landed its revisit SN-09.
>
> DESIGN-level `pipeline-audit`, 2026-11-19: the call moved from Shape D to
> Shape F (§4), measured by probes F1 to F4; decisions 4, 8 to 10, 12 and 16
> amended, 17 and 18 added; stale and tier citations fixed.

## 1. The obligation

- **The row** (`docs/arcs/shrednet-arc.md:181`): decide what a kind of sending
  narrows. `E261` charges every crossing the whole loaded composite names
  (`lib/typing/port-gate.chiral:17-20`), so a protocol narrows only when each
  kind's operations live in modules naming its crossings alone, and two kinds
  reaching the same crossings are one protocol unless one gains a crossing of
  its own. The first set: stream, parcel, fd handoff, pool bus, ask and give,
  tether.
- **Serves:** requirement 2, a protocol is a narrowing
  (`docs/arcs/shrednet-arc.md:142`): each kind of sending a protocol narrowing
  the base connection, a program reaching an operation outside its protocol
  refused at check by `E261`, observed by a mutant per protocol and by the union
  of the protocols' sets equalling the base connection's.
- **The author's direction** (`docs/goals/own-web.md:117-119`, 2026-11-18):
  *"one fundamental to handle all specific protocols (which we can also further
  narrow without losing features)"*. Condition observation 2 names the gate:
  *"a protocol that reaches an operation outside its set fails to compile, by
  the same profile gate `canvas/G3` instantiates"* (`:136-138`).
- **Consumers:** `SN14` writes the modules and the `(profile …)` forms
  (`docs/arcs/shrednet-arc.md:182`); `SN15` gates them (`:183`); `SN46` waits on
  the kinds for its priority classes (`:214`); `SN27`'s rule names the protocol a
  value is served under (`:195`, the edge at `:131`).
- **Naming:** "protocol" is the kind of sending; `(profile …)` is the form's
  name only (`SN40`, `docs/arcs/shrednet-arc.md:208`). A protocol's form is
  spelled `<kind>-protocol` (`docs/arcs/parts/shrednet-SN41.md:217-218`).

## 2. What the tree holds

Measured 2026-11-19.

**The banks.** [[banks/profile]]: a profile is a name, a manifest of modules,
a frozen port set and a target (`docs/banks/profile.md:31-36`), the composite
being the loaded globals, `sig-globals` (`:94`). [[banks/port]] Shard 8 holds
`Sock` and `LSock` as one wire in two protocol states. [[banks/wire]] §1 lists
the wire as design (`docs/banks/wire.md:96`). [[banks/capability]] places fd
passing among capability's shards. No bank names a kind of sending; the concept
is the sum of `E261`'s gate and the modules below.

**The gate, `E261`.**

| fact | where |
|---|---|
| the charge: every `t-prim` whose extern crosses, in every stored def body; `t-global` is a leaf, so no call is followed and reachability is not consulted | `lib/typing/port-gate.chiral:17-20`, `:47-67` (`t-global` at `:56`, `t-prim` at `:57`), `:104-117` over `sig-globals` |
| several declared profiles meet at their intersection; a crossing outside any one is refused, naming that profile | `lib/lowering/compile-front.chiral:413-420`; `port-gate.chiral:22-25`, `:87-92`; Phase 4's intersect fixture, `tools/test/samples/punch/runs_profile_wrapper_alias_intersect.prog` |
| importing a `.port` charges nothing: `(ports put)` over `ports/stdio` is admitted though `print` and `trace` are declared there | `tools/test/profile-target.sh:147-151` |
| a profile needs a `(ports …)` clause and a `(target …)` naming a declared target, a target at least one `require` | `lib/surface/parse.chiral:1072-1083`; `tools/test/profile-target.sh:174-177`, `:200` |
| no clause carries values; clauses are `ports`, `target`, `memory`, `total` | `lib/surface/parse.chiral:822`, `:959-962` |

**This run's probes.** Sources under
`/tmp/claude-0/-workspace-chirality/74287982-7738-46f4-b880-89fe29afb9cc/scratchpad/sn13/`,
outside the repo, resolved by `chirality_blob_file` over an overlay root and
`lib/`, compiled by a copy of the working tree's `bin/chirality-bin` (sha256
prefix `68a8914b`) under `tools/contain/contain.sh -m 1024`. Every probe
imports only `prelude/prelude`, `ports/stdio` and `ports/pool`, none of them
edited in the working tree. **Measured, unpinned.**

| # | form | result |
|---|---|---|
| K1 | module `sn13p/kb` holds `kb-unused`, which calls `trace` and is called by nothing; the root imports it under `(profile P (ports put))` and calls only `put` | `profile (ports): def kb-unused names crossing trace outside the port set of profile P` |
| K2 | module `sn13p/ka` declares `(target …)` and `(profile ka-protocol (ports put))`; the root declares no profile and imports `ka` and `kb` | `def kb-unused names crossing trace outside the port set of profile ka-protocol`; the root importing `ka` alone compiles |
| K3 | a link sum `KLink` with an arm holding `(1 p (Pool 64))`; a def under `(ports put)` that cases the sum and ends that arm without a pool crossing | `load: field binder usage mismatch` |
| K4 | the same arm carrying the defs that serve and close it as fields at `(=> (1 q (Pool 64)) I64 (Pool 64))` and `(=> (1 q (Pool 64)) Unit)`; a step and a close casing the sum call them, so the step's module names `put` alone; also with each call's head under `(the …)` | loads and passes `E261` under `(ports put)`, then `no emitted label for entry compile-main`: `kstep: extern does not lower: higher-order application`, both forms |

K1 is the row's constraint observed at module grain: a def nobody calls, in a
module a program imports, is charged to the program. K2: a `(profile …)` form
in an imported module binds the importer and judges every sibling import. K3:
any def ending a link sum one of whose arms holds a pool handle names a pool
crossing. K4: a link arm cannot carry the defs that serve it, since the native
lowering does not lower an application whose head is a field-bound function
value (`lib/lowering/upper/lower.chiral:336`; `closconv.chiral:993-1003`
covers captured function values only).

**The audit's probes.** Same compiler copy, same harness, overlay modules
`sn13f/ftab` and `sn13f/fbus` beside K's. K1, K2 and K2's alone-import
reproduce as stated; K4's saved `kbus` names `str-bytes`, which the tree lacks,
and with `str->bytes` (`lib/prelude/prelude.chiral:91`) and the pool size
passed explicitly it reproduces K4's emit refusal. **Measured, unpinned.**

| # | form | result |
|---|---|---|
| F1 | `(data FTab ((B (type 0))) (ftab (n I64) (1 buses B)))` in `sn13f/ftab`, with a step and a close generic in `B` that name `put` alone and hand `buses` through untouched; the root under `(profile P (ports put))` runs them at `(FTab Unit)` | compiles, prints `step`, exits 7 |
| F2 | `sn13f/fbus` holds `FBus` over a linear `(Pool 64)`; its step calls the generic step at `FBus` then writes the pool, its close calls the generic close then `pool-close`; the root under `(ports put pool-create pool-write pool-close fd-close)` | compiles, prints `step`, exits 7 |
| F3 | F1's root importing `sn13f/fbus` beside it | `profile (ports): def fbus-close names crossing pool-close outside the port set of profile P` |
| F4 | a def at `(FTab FBusX)`, `FBusX` holding a linear `(Pool 64)`, whose close drops the `buses` binder | `load: field binder usage mismatch` |

F1 and F2: a table generic in the type of its linear bus field lowers, and a
stream program instantiates it with no handle at all. F3 is K1 again. F4
is K3's refusal through a generic field: ending a value holding a pool still
needs a pool crossing, so the field is threaded back and never dropped.

**What each designed module names.** Each row is a crossing a stored def body
names, read from the module's design or SPEC. Every pure module holds no
`extern` and names none: `E341` `crypto-form`
(`docs/elements/specs/E341-security-index-every-shrednet-values-SPEC.md:237`),
`E351` `payload` (`E351-parcel-size-h-per-medium-SPEC.md:242`), `E354` and
`E358` `parcel` (`E354-parcel-codec-every-parcel-header-SPEC.md:535`,
`E358-audience-views-one-reader-parcels-SPEC.md:392`), `E347` `beat`, `(cat
A)` (`E347-emission-discipline-connection-put-enqueues-SPEC.md:122`), `E350`
`prelude/route`, `(cat A)` (`lib/prelude/route.chiral:19`), and `E357`'s
`hop-table.chiral`, `(cat A)`
(`docs/elements/specs/E357-connection-type-over-hop-table-SPEC.md:77`).
Uses of a `(… (=> …))` generic def pass each erased argument explicitly, as
the tree's generic defs bind them (`lib/prelude/maybe.chiral:11-12`), which F1
and F2 follow.

| crossing | element | where declared | what calls it in `E357`'s `hop-table-io.chiral` (`E357` SPEC `:179-215`) |
|---|---|---|---|
| `sock-send-some`, `sock-recv-some`, `sock-poll` | `E356`, SPEC draft | `docs/elements/catalog.md:787` | a stream or tether link's write and read, and the wake's one poll over the `Sock`s and `LSock`s lent to it (`E357` SPEC §16); `sock-recv-some` also a bus peer's join `Sock`, and `sock-poll` the join `Sock`s `pool-bus-step` lends (decision 17). ⚑ *Said `sock-fd-number`, the poll entry, until 2026-11-22: `records/author-calls.md:755` ruled (b), and `E356` removed it for `sock-poll` over `PollSocks` and `PollLSocks` (SN-43, SN-44)* |
| `sock-close` | `E125` | `lib/ports/sock.port:75` | a hung-up stream or tether link; a join `Sock` |
| `nb-poll` | lowered | `sock.port:79`; reached through `runtime/poll`'s `poll-fds`, whose defs name no other crossing (`E357` SPEC `:83`) | none: `sock-link.chiral` imports no `runtime/poll` (`E357` SPEC §16, C2). ⚑ *Said "every wake" until 2026-11-22; the wake calls `sock-poll` (SN-44)* |
| `time-mono` today, or the read `clock/TI2` routes; the `Clock`'s acquisition, unruled | open | `lib/ports/clock.port:32`; `docs/arcs/clock-arc.md:147`; `SN7` decision 11 (`shrednet-SN7.md:380`); `records/author-calls.md:754` | every wake (`E357` SPEC row J) |
| `pool-create` | `E349` | `lib/ports/pool.port:26` | `node-link-bus` |
| `pool-write`, `pool-write-word` | built; `E356` | `pool.port:27`; `catalog.md:787` | a bus frame and its cursor |
| `pool-close` | built | `pool.port:31` | the bus close |
| `pool-map`, `pool-view-read`, `pool-view-close` | `E349` | `docs/elements/catalog.md:780` | a bus join, a view scan, a view's close |
| `pool-view-read-word` | `E356` | `catalog.md:787` | the cursor's two loads |
| `fd-dup` | `E356` | `catalog.md:787` | `bus-offer` |
| `fd-close` | built | `lib/ports/fd.port:22` | the bus close; the `Fd` `pool-map` hands back |
| `sock-send-fd` | `E199`, building | `sock.port:73`; `catalog.md:460` | `bus-offer` |
| `sock-recv-fd` | `E339` | `catalog.md:770` | a pending view's join |

Establishment, which `E357` leaves to its caller (decision 23,
`docs/arcs/parts/shrednet-SN7.md:392`): `sock-connect` over a pathname unix
address (`sock.port:59`), `sock-listen`, `sock-accept`, `lsock-close`
(`:69-71`, `E338` built, `docs/elements/catalog.md:769`), `socketpair`
(`:68`), the AF_INET client `nb-sock-connect-in` (`:65`, `E129`), and
`native-protocol/N3`'s listen side, unstarted
(`docs/arcs/native-protocol-arc.md:62`), whose tether sites `SN29` owns
(`docs/arcs/shrednet-arc.md:197`). `SN43`'s peer-credential crossing reads a
unix `Sock` alone (`:211`).

**The joined module.** `E357` puts every crossing above in one module,
`hop-table-io.chiral`, and its pure link sum `NodeLink` gives the bus arm three
linear handle fields, the writer's `(Pool 79332)`, its kept `Fd` and the peers'
views with their join `Sock`s (`docs/arcs/parts/shrednet-SN7.md:320-327`).
Decision 24 left the split to `SN14` (`:393`). By K1 and K3, under that face
every program holding a connection is charged all of them.

**What the first set names.** The six words come from the roster row alone;
`.planning/REACH-MODEL.md` names no stream kind, and its medium has *"two
operations and no more: put a parcel out, and hear parcels"* (`:136`; the
wire bank's statement, `docs/banks/wire.md:51-52`).

| word | what it is in the designed tree | where |
|---|---|---|
| stream | the local stream medium, `nl-stream` over a unix `Sock` | `shrednet-SN7.md:321` |
| parcel | the fixed unit every medium carries, `E354`'s codec | `catalog.md:785` |
| fd handoff | a descriptor crossing only at a bus join; no parcel carries one | `shrednet-SN7.md:390`, decision 21 |
| pool bus | `nl-bus`, a ring in its writer's `(Pool 79332)` read through peers' views | `:322`, `:381-385` |
| ask and give | the verbs as parcel kinds over a connection, unbuilt | `docs/arcs/shrednet-arc.md:185` |
| tether | `nl-tether` over an AF_INET `Sock` | `shrednet-SN7.md:324`; `docs/arcs/shrednet-arc.md:197` |

**Prior art.** OpenBSD's `pledge(2)` splits a process's system calls into named
promises, `unix` and `inet` separate, and descriptor passing as `sendfd` and
`recvfd`, each judged over the whole process: the closest published shape to a
protocol as a crossing set over a whole composite. Unpinned, owed research.
FD-71 (`records/findings.md:2667`) pins Capsicum's descriptor capabilities,
passed over UNIX sockets (`:2679`), where a held descriptor's rights narrow and
the call set does not. Queries over `records/findings.md`: `pledge`,
`seccomp`, `landlock`, `promise`; only Capsicum matched.

## 3. The delta

1. **The kinds by crossing set.** Which of the six reach distinct crossing
   sets, which collapse, and the set each names.
2. **The split.** Which modules hold which crossings, so a program narrowed
   by one protocol loads no def naming a crossing outside it. `E357`'s joined
   `hop-table-io.chiral` blocks it twice: by K1 the module charges every
   crossing it names, and by K3 the bus arm's handle fields charge pool and
   descriptor crossings to every def that ends a link, wherever that def lives.
3. **The base connection** as a protocol of its own, since declared profiles
   meet at their intersection and a program using every kind cannot declare
   them together.
4. **Where the forms live**, given K2.

## 4. The shapes

### Shape A: one protocol per word of the first set

- **Form:** six forms, `stream-protocol` to `tether-protocol`, six module groups.
- **Costs:** `parcel` and `ask and give` name no crossing (every module they
  live in is `(cat A)`), so their forms freeze an empty set or restate a
  medium's. `fd handoff`'s crossings are a subset of the bus's and no shrednet
  operation reaches them without a pool. Stream and tether share every link
  crossing.
- **Forbids:** nothing a crossing set can tell apart; four of the six differ
  only in name, against the row's own rule.

### Shape B: protocols by crossing set, the joined module and the link sum kept

- **Form:** stream, tether and pool bus told apart by establishment and the bus
  crossings, `E357`'s face unchanged.
- **Costs:** K3. Ending a link sum whose bus arm holds a `Pool`, an `Fd` and
  views names `pool-close`, `fd-close`, `pool-view-close` and, for the cursor's
  clear, `pool-write-word`, so every protocol carries them. Each is an
  eliminator of a handle no crossing left in a stream or tether set introduces,
  so it is inert there, and each later medium adds its eliminators to every
  protocol.
- **Forbids:** the bus's introducers, readers and the descriptor crossings in a
  stream or tether program; it leaves four bus eliminators in their sets.

### Shape C: the bus arm carries the defs that serve and close it

- **Form:** one step for every protocol; `nl-bus` holds its handles and two
  function fields set by the bus module.
- **Costs:** K4: does not lower today. No row owns lowering a field-bound
  function application.
- **Forbids:** unbuildable now.

### Shape D: protocols by crossing set; the bus link's handles held by the bus module, its wire state in the shared sum

- **Form:** `NodeLink` keeps its three arms and each arm's pair (`SN7`
  decision 2); `nl-bus` keeps its id, plan and wire state and holds no handle.
  The pool bus module holds each bus link's handles, its pool, kept `Fd` and
  peer views, keyed by link id, beside the hop table. The step that serves
  `Sock` links lives with the `Sock` link crossings; the step that serves every
  arm lives in the pool bus module.
- **Costs:** a revisit of `SN7`'s face (decision 1's holder, the bus arm's
  fields, decision 24's layout) before `E357` builds; two step defs over one
  pure wake; the bus module pairs its handles to `HopTable`'s bus arms by id.
  A second per-instance linear value holding media handles beside `HopTable`,
  which a bus program threads through every step and close beside the table.
  The ruling against a coined part names `HopTable` as the per-instance holder
  of a connection's media (`records/author-calls.md:798`), and REACH-MODEL's
  `Table` holds the *"buses it is on"* (`.planning/REACH-MODEL.md:288`); D's
  holder is a part that vocabulary lacks.
- **Forbids:** every crossing outside a protocol's set, with no residue: a
  stream program loads no def naming a pool or descriptor crossing.

### Shape E: the bus links wholly outside the hop table

- **Form:** the bus module owns a second link holder; `HopTable` holds `Sock`
  links alone.
- **Costs:** `hop-table-forward` reaches a bus link only through a second
  forward; `SN18`'s router reads two holders (`shrednet-SN7.md:402-409`
  types it over `HopTable` alone); REACH-MODEL's `Table` (`:288`) splits in
  two; a new medium is a holder and a forward each.
- **Forbids:** what D forbids, at the router's and the forwarder's cost.

### Shape F: protocols by crossing set; the bus handles in the hop table's own `buses` field, its type a parameter of the table

- **Form:** `NodeLink` keeps its three arms and each arm's pair (`SN7`
  decision 2); `nl-bus` keeps its id, plan and wire state and holds no handle.
  `HopTable` takes a type parameter for its linear `buses` field, REACH-MODEL's
  *"buses it is on"* (`.planning/REACH-MODEL.md:288`): a table with no bus is
  `(HopTable … Unit)`, and the pool bus module's type of each bus's handles
  (its pool, kept `Fd` and peer views, keyed by link id) is the other
  instance. Every pure def over the table is generic in it and hands `buses`
  through untouched; the `Sock` link module's step is typed at `Unit`, and
  the pool bus module's step, at its own type, runs the `Sock` links' service
  and then the bus arms'.
- **Costs:** the same revisit of `SN7`'s face as D. Every pure def over the
  table gains one erased type argument, passed at each call (F1, F2). A
  table's close answers `buses` back, so the module owning the handles ends
  them (F4).
- **Forbids:** what D forbids (F3), and a bus arm in a table at `Unit` has no
  handles to serve, so after `enforcement/N54` keeps the arm's maker the one
  introduction, a stream or tether program's table holds no bus arm by type.

## 5. The call

**Shape F.** It is the shape where each protocol names its own crossings and
nothing else, measured buildable (F1 to F3), with one per-instance holder.
B leaves bus eliminators in every protocol and grows with each medium; C does
not lower (K4); D buys F's narrowing with a second holder of media handles
beside `HopTable`, the part the ruling at `records/author-calls.md:798`
refuses to coin; E splits the table `SN18` and `SN19` read.

### The kinds

| protocol | the kinds it carries | why it is one protocol |
|---|---|---|
| `stream-protocol` | the local stream medium, and every parcel, ask and give over it | establishment over a pathname unix socket is its own |
| `tether-protocol` | the tether medium, and every parcel, ask and give over it | the AF_INET client and listener are its own; it shares every link crossing with the stream |
| `pool-bus-protocol` | the pool bus, its fd handoff at a join, and the local stream its join rides | the pool and descriptor crossings are its own |
| `connection-protocol` | every kind: the base connection | the union, which a program using every kind declares, since forms declared together meet |

**Collapsed.** `parcel` and `ask and give` name no crossing: the codec, the
views and the verbs hold no `extern`, and every protocol's connection carries
them, so neither narrows anything `E261` can see. `fd handoff` collapses into
`pool-bus-protocol`: its crossings are a subset of the bus's, a descriptor is
no parcel and a medium puts and hears parcels alone (`docs/banks/wire.md:51-52`),
and inside shrednet a descriptor crosses only at a bus join
(`shrednet-SN7.md:390`), since it rides only a unix socket's `SCM_RIGHTS`
message and so crosses no tether and no bus (the same decision, FD-206). A
descriptor handed to another process as a value of its own is a capability
leaving the process, `SN48`'s (`docs/arcs/shrednet-arc.md:217`).

The one send of a descriptor over a stream outside a bus join in the tree is
the Wayland client's: `prog/demo/wl-client.chiral:202` (at `HEAD`) hands its
shm pool to the compositor by `sock-send-fd` over the Wayland socket, and the
two demo profiles that list `sock-send-fd` are that client's
(`prog/demo/profile-node-render.chiral:14`, `prog/demo/profile-tomodachi.chiral:31`).
The compositor is no chirality program and no end of a connection, the
connection being what two chirality programs share (requirement 1,
`docs/arcs/shrednet-arc.md:138-141`), so that send is the window path's:
`E199` is `native-window/W5`'s (`docs/arcs/native-window-arc.md:57`), and no
shrednet protocol carries or loses it.

### The sets

| crossing | stream | tether | pool bus | connection |
|---|---|---|---|---|
| `sock-send-some`, `sock-recv-some`, `sock-poll`, `sock-close` ⚑ *said `sock-fd-number` until 2026-11-22 (SN-43)* | yes | yes | yes | yes |
| the monotonic read `clock/TI2` routes (`time-mono` today), and the `Clock`'s acquisition crossing if one is ruled (decision 17) ⚑ *Said `nb-poll` first until 2026-11-22: the wake polls by `sock-poll` and `sock-link.chiral` imports no `runtime/poll` (`E357` SPEC §16, SN-44)* | yes | yes | yes | yes |
| `sock-connect`, `sock-listen`, `sock-accept`, `lsock-close` ⚑ *2026-11-22, SN-44: a stream program lends its listener to the step in a `PollLSocks` and ends the vector handed back by `lsock-close`; `sock-link.chiral` names no `LSock` crossing, so `lsock-close` stays this row's and the stream establishment module's (`E357` SPEC §16)* | yes | | yes | yes |
| `SN29`'s connect start and finish (`E403`), `native-protocol/N3`'s listen-side crossings ⚑ *Said `nb-sock-connect-in` in the tether and connection columns until 2026-11-22: `SN29` decision 13 (`docs/arcs/parts/shrednet-SN29.md:305`) moves it into no column, `E129` staying the blocking HTTP client, and `E379` lists no crossing of this row until `E403` adds them (SN-39, SN-40)* | | yes | | yes |
| `pool-create`, `pool-write`, `pool-write-word`, `pool-close` | | | yes | yes |
| `pool-map`, `pool-view-read`, `pool-view-read-word`, `pool-view-close` | | | yes | yes |
| `fd-dup`, `fd-close`, `sock-send-fd`, `sock-recv-fd` | | | yes | yes |

Stream and tether reach the same link crossings and each gains a crossing of
its own, so they stay two by the row's rule. `N3`'s listener is unbuilt; if
it yields an `LSock` (the porttype names a listening socket of any family,
`lib/ports/sock.port:20`), `sock-accept` and `lsock-close` join the tether's
column, and the two stay apart by `sock-connect` and `sock-listen` against
`SN29`'s start and finish (⚑ *said `nb-sock-connect-in` until 2026-11-22, SN-40*). Pool bus contains the stream's set and gains twelve. `socketpair`, `sock-send`, `sock-recv`, `poll2`, `nb-poll` (⚑ *in every set until 2026-11-22, SN-44*),
`adopt-fd`, `read`, `write-fd` and `fcntl` are in no set.

### The split

| module | holds | names |
|---|---|---|
| `hop-table.chiral`, `(cat A)` | `E357`'s pure state, `HopTable` generic in the type of its linear `buses` field and every pure def generic in it; `nl-bus` with no handle field; the type of each bus's handles keyed by id (types alone, as the module imports the ports today, `E357` SPEC row C); the bus arm's maker at that type, taking the writer's `(Pool 79332)` and kept `Fd` and handing both back on refusal | nothing |
| the `Sock` link module | the per-link write, read and close of stream and tether links, the poll and the clock read, each generic in the table's `buses` type; the step a stream or tether program calls, at `Unit` | `sock-send-some`, `sock-recv-some`, `sock-poll`, `sock-close`, the monotonic read ⚑ *said `sock-fd-number` and `nb-poll` until 2026-11-22 (SN-43, SN-44)* |
| the stream establishment module | a link opened to a pathname unix socket, a listener and its accept | `sock-connect`, `sock-listen`, `sock-accept`, `lsock-close` |
| the tether establishment module, `SN29`'s | the AF_INET client and listener, each site greppable | `SN29`'s start and finish, `N3`'s ⚑ *Said `nb-sock-connect-in` until 2026-11-22 (`SN29` decision 13, SN-40)* |
| the pool bus module | `node-link-bus`'s crossings, `bus-offer`, the join, the ring, the close of the `buses` field the table's close answers, and the step at its `buses` type, serving the `Sock` links through the `Sock` link module and then the bus arms | its twelve, importing the `Sock` link and stream establishment modules |
| four protocol files | one `(profile …)` form each, with its target | nothing |

### Decisions

| # | decision | disposition | basis |
|---|---|---|---|
| 1 | a protocol is a crossing set: a kind of sending is a protocol only if the modules carrying it name a set no other kind's modules name | RESOLVED | the row (`docs/arcs/shrednet-arc.md:181`); requirement 2 (`:142`); `E261` judges crossings alone (`port-gate.chiral:1-9`) |
| 2 | the protocols are `stream-protocol`, `tether-protocol`, `pool-bus-protocol` and `connection-protocol`, at the sets above | RESOLVED | §2's module census; the names by `SN41`'s rule (`shrednet-SN41.md:217-218`), each `git grep -w` free over `.chiral`, `.prog`, `.port`, `.profile` and `.sh` files at `2d7fa478`, none holding a reserved component word or equal to a reserved bare word (`:270`); `SN41`'s list (`:229`) drops `parcel-protocol`, `fd-handoff-protocol` and `ask-give-protocol` and gains `connection-protocol`, the connection being the settled part (`:224`); every word is the roster's or a settled part's, no part coined (`records/author-calls.md:798`) |
| 3 | `parcel` and `ask and give` collapse into every protocol | RESOLVED | they name no crossing (§2); requirement 3 makes every parcel the unit of every medium (`docs/arcs/shrednet-arc.md:146-150`). ⚑ *2026-11-22, measured by `E379`'s SPEC (§2 row C): the codec names six region externs of `lib/memory/buf.chiral` (`seal-arr`, `seal-bytes`, `buf-new`, `buf-put`, `bbuf-new`, `bbuf-put`), and `E261` as built charges each as a crossing, so a column without them admitted no program loading the parcel. The decision holds: a region touch issues no syscall and carries no `crossing-wraps` row (`lib/lowering/tal/erase.chiral:189-200`), the row records crossings (`docs/decisions/decision-effect-facets.md:34-35`) and a region is its own kind of effect (`records/author-calls.md:745`, ruled (d)), so no column gains them; `E261`'s charge is what moves (`docs/arcs/parts/shrednet-SN14.md` decision 5, residue 4)* |
| 4 | `fd handoff` collapses into `pool-bus-protocol`; a descriptor as a program's own payload is no kind of sending; the Wayland client's descriptor send is the window path's | RESOLVED | a medium puts and hears parcels alone (`docs/banks/wire.md:51-52`); `SN7` decision 21 (`shrednet-SN7.md:390`): a descriptor rides only a unix socket's `SCM_RIGHTS` message, so it crosses no tether and no bus, and that decision leaves the kind beyond the join to this row; a capability leaving the process is `SN48`'s (`docs/arcs/shrednet-arc.md:217`); the tree's one send outside a join is `prog/demo/wl-client.chiral:202`, to a compositor that is no end of a connection (requirement 1, `docs/arcs/shrednet-arc.md:138-141`), owned by `native-window/W5` (`docs/arcs/native-window-arc.md:57`) |
| 5 | establishment belongs to the kind: a protocol's set holds the crossings that open its links | RESOLVED | a program narrowed by a protocol names nothing outside it, so a set without its opening crossings admits no program that connects; the socket is an address (`SN6`, `docs/arcs/shrednet-arc.md:174`), and opening a link to a socket is what tells a local medium from IP; `SN29` owns the tether's sites (`:197`) |
| 6 | `socketpair` is in no set | RESOLVED | a pair has no socket, and every connection has one (`SN40`, `docs/arcs/shrednet-arc.md:208`); gate fixtures that pair two ends declare no protocol |
| 7 | `pool-bus-protocol` holds the stream's whole set | RESOLVED | a bus join rides a connected unix `Sock` (`shrednet-SN7.md:387`), read by `sock-recv-some` for departure (`:386`); `sock-send-fd` already moves bytes over that `Sock`, so leaving `sock-send-some` out narrows nothing a program can reach |
| 8 | the bus link's handles leave the shared sum: `nl-bus` keeps its id, plan and wire state; `HopTable` takes a type parameter for its linear `buses` field, which holds each bus's pool, kept `Fd` and peer views by link id at the pool bus module's type and is `Unit` in a table with no bus; every pure def over the table is generic in it and hands it through; a table's close answers it back | DEFERRED(`E357`, by a revisit of `shrednet/SN7` with this design the trigger) | K3, F1 to F4; Shape F. One holder: `HopTable` is the per-instance holder of a connection's media (`records/author-calls.md:798`), REACH-MODEL's `Table` holding the buses it is on (`.planning/REACH-MODEL.md:288`), so `hop-table-forward` and `SN18`'s router read one table (`shrednet-SN7.md:402-409`), generic in the field's type; decision 2's arms and pairs stand. The handles' type and its vector are named in that revisit under `SN41`'s check, from the tree's words |
| 9 | the bus arm's maker in `hop-table.chiral` is typed at the pool bus module's `buses` type and takes the writer's `(Pool 79332)` and kept `Fd`, handing both back on refusal | RESOLVED, for the revisit to carry | a `Pool` comes only from `pool-create` (`pool.port:26`), so a program whose set lacks it makes no bus arm; a table at `Unit` has no field to hold the handles; after `enforcement/N54` the maker is the arm's one introduction (`docs/arcs/enforcement-arc.md:608`) |
| 10 | two steps over one pure wake: the step a stream or tether program calls is the `Sock` link module's, at `(HopTable … Unit)`, serving `nl-stream` and `nl-tether` and refusing a table holding a bus arm, answering it untouched; the pool bus module's step, at its `buses` type, runs the `Sock` links' service from the `Sock` link module, generic in the field's type, then serves the bus arms | RESOLVED | K4 rules out one step dispatching through the arm; F2 measures the bus step calling the generic service at its own type. A bus arm in a table at `Unit` carries no handle, so the refusal answers only an arm built by its open constructor, the named limit until `enforcement/N54` (decision 9) |
| 11 | the protocol forms live in four files of their own, imported only by a program that opts in; no kind module holds a `(profile …)` form | RESOLVED | K2: a form in an imported module binds every importer, so a form inside the stream module would refuse a program importing the tether module beside it |
| 12 | the base connection is `connection-protocol`, its set what every kind module's defs name; the union of the three protocols' sets equalling it is the observation | RESOLVED | declared forms meet (`compile-front.chiral:413-420`); requirement 2's union observation (`docs/arcs/shrednet-arc.md:142-145`) and `SN15`'s program importing every kind (`:183`) need one form holding every crossing; fixing the base by its modules' census, and never as the union itself, keeps the equality a check that a dropped crossing fails |
| 13 | a program adding its own crossings to a protocol's set declares its own form listing both | RESOLVED for this row; a form deriving one set from another is `canvas/G3`'s | no clause names another profile (`parse.chiral:959-962`), and a second declared form narrows (`compile-front.chiral:413-420`). `G3` nests port sets (`docs/arcs/canvas-arc.md:76`). Nothing here waits on it |
| 14 | the targets in the four forms, and the files' kind | DEFERRED(`shrednet/SN14`) | a form needs a target with one `require` (`parse.chiral:1076-1083`); the `.profile` extension is `canvas/G3`'s first instance (`docs/arcs/shrednet-arc.md:182`) |
| 15 | `SN43`'s peer-credential crossing, once built, joins `stream-protocol` and `pool-bus-protocol` and never `tether-protocol` | RESOLVED | it reads a unix `Sock` alone and a tether has no kernel credential (`docs/arcs/shrednet-arc.md:211`) |
| 16 | narrowing by operation over the same crossings, such as a program that asks and never gives | out of this row | `E261` refuses crossings alone; no gate in the tree refuses a call to a def a program loads, so such a narrowing is no protocol under requirement 2. A def a program does not load is an unknown name at load, so a narrowing by import is `SN17`'s module layout to offer (`docs/arcs/shrednet-arc.md:185`) |
| 17 | the clock read joins every set; the `Clock`'s acquisition joins every set if it is a crossing | DEFERRED(`clock/TI2`) for the read's name; the acquisition is `records/author-calls.md:754`, unreviewed | every protocol's step reads the clock (`SN7` decision 11, `shrednet-SN7.md:380`); by decision 5's reasoning a set without the crossing that hands its program the `Clock` admits no program that steps: under `:754`'s option (a), a `clock-open` on `env-open`'s pattern (`lib/ports/clock.port:39`), that crossing is in every column; under (b), the entry hands the capability in and no column changes |
| 18 | a form lists only declared crossings, so each protocol file imports the `.port` files its column names, and a column's unbuilt crossings (`N3`'s listener, `SN43`'s credential read, `TI2`'s routed read) join its form when they land | RESOLVED | `mf-check-ports` refuses a port name the loaded signature lacks or one that does not cross (`lib/surface/parse.chiral:1012-1026`); importing a `.port` charges nothing (`tools/test/profile-target.sh:147-151`) |

### What the call fixes for other rows

1. **`SN7`, `E357`:** a revisit, this design the trigger: decisions 8 to 10
   and the split table replace decision 24, move the bus arm's handle fields
   into `HopTable`'s `buses` field at a type parameter, make every pure def
   over the table generic in it (`hop-table-forward` and `SN18`'s router
   among them), and move `node-link-bus`'s crossings, `bus-offer`, the join,
   the ring and the close of the handles into the pool bus module. Decision
   21's revisit landed as SN-09 (`2d7fa478`), and `E357`'s SPEC still reads
   blocked on it (`E357` SPEC `:16-26`) until its next `design-to-spec`; this
   revisit lands before that run, so the SPEC is written once. Building
   `hop-table-io.chiral` joined and splitting it after is two builds of one
   file.
2. **`SN14`:** builds the stream establishment module and the four forms, each
   `(ports …)` clause the table's column; its row's *"one module per kind"*
   reads as the split table, which a revisit of its wording settles.
3. **`SN15`:** per protocol, a mutant reaching one crossing its column lacks
   (stream reaching `nb-sock-connect-in`, tether reaching `sock-connect`, stream
   reaching `pool-create`, pool bus reaching `nb-sock-connect-in`), each refused
   at check; a stream program applying the bus arm's maker to its table at
   `Unit`, refused at load; `connection-protocol` admitting a program
   importing every module;
   a census that each form's list equals what its modules' defs name, that the
   union of the three equals `connection-protocol`'s, and that no kind module
   declares a form.
4. **`SN29`:** its establishment module names the tether's crossings alone and
   imports the `Sock` link module.
5. **`SN46`:** a link carries one medium, so every source on one link's beat
   is one protocol; a priority class per protocol has nothing to pick between
   inside a link, and the distinction its pick needs is that row's to find.
6. **`SN27`:** a way's medium fixes its protocol, so a rule's protocol and the
   ways it answers on name one fact twice; that row decides whether a rule
   carries both.

## The position

This row adds no crossing, parser, index or decoder. It decides which
module names each crossing, which holds [[banks/attack-position]] Shard 7's
class *"a call the program's effect row did not grant"*, CWE 862
(`docs/banks/attack-position.md:238`), per protocol by `E261`, with no residue
in any set under decision 8. No class the bank lacks.

## 6. The mint packet

- **Elements:** none. The row is a decision. Its record is this design; the
  build is `SN14`'s element and `SN15`'s gate, and the bus arm's move lands
  through the revisit of `shrednet/SN7` into `E357`. After the design audit
  passes, the roster row's state is `closed`, its element `unminted`.
- **Band:** none drawn.
- **Catalog and ledger rows:** none.
- **Size of the work handed on**, for the consumers' estimates: four protocol
  files of about 12 lines each; a stream establishment module of about 80
  lines over `E338`'s and `E126`'s crossings; in `E357`, a third module with
  no new lines of logic, `nl-bus` losing three fields, `HopTable` gaining a
  type parameter and its `buses` field with every pure def an erased argument,
  the handles' type keyed by id, and the `Sock` step's refusal arm; `SN15`'s
  rows on Phase 4's `check` form (`tools/test/profile-target.sh:48-60`).

Every `E#` named is minted: `E125`, `E126`, `E129`, `E199`, `E261`, `E338`,
`E339`, `E341`, `E347`, `E349`, `E350`, `E351`, `E354`, `E356`, `E357`, `E358`.
Every roster row named exists at the line cited.

### Residue for the orchestrating session

This run writes only this file.

1. **The revisit of `shrednet/SN7`** against this design (decisions 8 to 10
   and the call's item 1), before `E357`'s next `design-to-spec`.
2. **The roster row's state** reads `designed` at
   `docs/arcs/shrednet-arc.md:181`; the audit passed, so moving it to `closed`
   with its element `unminted` is clerical, and the audit left the arc
   unedited.
3. **`SN14`'s wording** (*"one module per kind"*) and **`SN41`'s list** of six
   names (`shrednet-SN41.md:229`) read against decision 2; each is clerical.
4. **Owed research:** `pledge(2)`'s promises (`unix`, `inet`, `sendfd`,
   `recvfd`) as the published precedent for a crossing set judged over a whole
   process, unpinned.
5. **Lowering a field-bound function application** (K4) has no row; it is
   named here as a fact, and this call does not need it.
6. **`records/author-calls.md:754`**, how a `Clock` is obtained, gains a
   consumer: its answer sets whether every protocol's column holds an
   acquisition crossing (decision 17).
7. **Tier:** the `Table` field and §2's reading of the reach model cite
   `.planning/REACH-MODEL.md`, as the shrednet arc does throughout; a human
   tier home for `:288` would let decision 8 cite it.

## 7. Revisit SN-47, 2026-11-22: `sock-poll` in the columns, and `lsock-close` after the step

⚑ The columns listed `E356`'s `sock-fd-number` and the lowered `nb-poll` in
every set, `nb-poll` reached through `runtime/poll`'s `poll-fds` (§2 `:135`,
`:137`; the sets `:331-332`; the split `:352`). `records/author-calls.md:755`,
ruled (b) on 2026-11-22, keeps every descriptor integer at the TAL floor;
`E356`'s revisit SN-43 removes `sock-fd-number` and builds `sock-poll (=> (1 v
PollSocks) (1 w PollLSocks) I64 SockPollR)` (E356 SPEC `:695`, §6), and
`E357`'s revisit SN-44 has the wake call it once over the lent handles, with
`sock-link.chiral` importing no `runtime/poll` (E357 SPEC §16, C2). Every
decision holds; the sets move by one spelling and one removal.

**What moved, in place with line counts held:** front matter `updated`;
§2 `:135` and `:137`; the sets `:331`, `:332` and `:333`; the paragraph after
them `:344`; the split `:352`.

- Every column lists `sock-poll` where it listed `sock-fd-number`, and no
  column lists `nb-poll`, which joins the crossings in no set. Decision 12
  takes a set as what its kind modules' defs name, and after SN-44 no kind
  module names `nb-poll`. The stream column counts nine, the tether five, pool
  bus and connection twenty-one each, before `E403`, `N3`, `SN43` and `TI2`.
- `lsock-close` stays in the stream, pool bus and connection columns by the
  establishment row (`:333`). Under SN-44 `hop-table-step` lends the
  `PollLSocks` its caller hands it and answers it back, so a stream program
  holding a listener ends that vector by `lsock-close`; `sock-link.chiral`
  names no `LSock` crossing, and the split's `Sock` link module gains none.
  The tether's `lsock-close` arrives with `N3`'s listener at `E403`'s build,
  as before.

**Prior art.** SN-43's: nix builds a `PollFd` from a `BorrowedFd`, never from
an integer the caller holds (NIXPOLL:18-21, :38-48, FD-192 at
`records/findings.md:5829`). No new fork; `pledge(2)` stays owed.

**Residue.** `E379`'s clauses and NC1's count read these columns (its §9).
The design's status stays `audited`: no decision moved, as SN-40's re-spelling
of the tether column left it.
