---
row: shrednet/SN13
arc: shrednet
title: what a kind of sending narrows; three protocols and their union, the bus link's handles held outside the shared link sum
kind: decision
origin: new
req: 2
status: draft
updated: 2026-11-19
---

# shrednet/SN13: what a kind of sending narrows

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.
>
> Written without `pack.py --start`, which would move the roster row in
> `docs/arcs/shrednet-arc.md:181` from `open` to `designed`; the arc is left
> unedited. Port lines are cited at `HEAD` `ba3ce26d` (`git show HEAD:`), since
> `lib/ports/sock.port` and `lib/ports/fd.port` carry another lane's
> uncommitted edits.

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

**What each designed module names.** Each row is a crossing a stored def body
names, read from the module's design or SPEC. Every pure module is `(cat A)`
and names none: `E341` `crypto-form`, `E351` `payload`, `E354` and `E358`
`parcel` (`docs/elements/catalog.md:785`, `:789`), `E347` `beat` (`:778`),
`E350` `prelude/route` (`:781`), and `E357`'s `hop-table.chiral`
(`docs/elements/specs/E357-connection-type-over-hop-table-SPEC.md:77`).

| crossing | element | where declared | what calls it in `E357`'s `hop-table-io.chiral` (`E357` SPEC `:179-215`) |
|---|---|---|---|
| `sock-send-some`, `sock-recv-some`, `sock-fd-number` | `E356`, SPEC audited | `docs/elements/catalog.md:787` | a stream or tether link's write, read and poll entry; `sock-recv-some` and `sock-fd-number` also a bus peer's join `Sock` (decision 17) |
| `sock-close` | `E125` | `lib/ports/sock.port:75` | a hung-up stream or tether link; a join `Sock` |
| `nb-poll` | lowered | `sock.port:79`; reached through `runtime/poll`'s `poll-fds`, whose defs name no other crossing (`E357` SPEC `:83`) | every wake |
| `time-mono`, or the read `clock/TI2` routes | open | `lib/ports/clock.port:32`; `docs/arcs/clock-arc.md:147` | every wake (`E357` SPEC row J) |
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
linear handle fields, the writer's `(Pool 79200)`, its kept `Fd` and the peers'
views with their join `Sock`s (`docs/arcs/parts/shrednet-SN7.md:320-327`).
Decision 24 left the split to `SN14` (`:393`). By K1 and K3, under that face
every program holding a connection is charged all of them.

**What the first set names.** The six words come from the roster row alone;
`.planning/REACH-MODEL.md` names no stream kind, and its medium has *"two
operations and no more: put a parcel out, and hear parcels"* (`:136`).

| word | what it is in the designed tree | where |
|---|---|---|
| stream | the local stream medium, `nl-stream` over a unix `Sock` | `shrednet-SN7.md:321` |
| parcel | the fixed unit every medium carries, `E354`'s codec | `catalog.md:785` |
| fd handoff | a descriptor crossing only at a bus join; no parcel carries one | `shrednet-SN7.md:390`, decision 21 |
| pool bus | `nl-bus`, a ring in its writer's `(Pool 79200)` read through peers' views | `:322`, `:381-385` |
| ask and give | the verbs as parcel kinds over a connection, unbuilt | `docs/arcs/shrednet-arc.md:185` |
| tether | `nl-tether` over an AF_INET `Sock` | `shrednet-SN7.md:324`; `:197` |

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

## 5. The call

**Shape D.** It is the one shape where each protocol names its own crossings
and nothing else, buildable today. B leaves bus eliminators in every protocol
and grows with each medium; C does not lower (K4); E buys nothing D lacks and
splits the table `SN18` and `SN19` read.

### The kinds

| protocol | the kinds it carries | why it is one protocol |
|---|---|---|
| `stream-protocol` | the local stream medium, and every parcel, ask and give over it | establishment over a pathname unix socket is its own |
| `tether-protocol` | the tether medium, and every parcel, ask and give over it | the AF_INET client and listener are its own; it shares every link crossing with the stream |
| `pool-bus-protocol` | the pool bus, its fd handoff at a join, and the local stream its join rides | the pool and descriptor crossings are its own |
| `connection-protocol` | every kind: the base connection | the union, which a program using every kind declares, since forms declared together meet |

**Collapsed.** `parcel` and `ask and give` name no crossing: the codec, the
views and the verbs are `(cat A)`, and every protocol's connection carries
them, so neither narrows anything `E261` can see. `fd handoff` collapses into
`pool-bus-protocol`: its crossings are a subset of the bus's, a descriptor is
no parcel and no medium carries one (`.planning/REACH-MODEL.md:136`), and
inside shrednet a descriptor crosses only at a bus join
(`shrednet-SN7.md:390`). A descriptor handed to another process as a value of
its own is a capability leaving the process, `SN48`'s
(`docs/arcs/shrednet-arc.md:217`); outside shrednet, `E199`'s caller in
`native-window/W5` keeps it.

### The sets

| crossing | stream | tether | pool bus | connection |
|---|---|---|---|---|
| `sock-send-some`, `sock-recv-some`, `sock-fd-number`, `sock-close` | yes | yes | yes | yes |
| `nb-poll`, the monotonic read `clock/TI2` routes | yes | yes | yes | yes |
| `sock-connect`, `sock-listen`, `sock-accept`, `lsock-close` | yes | | yes | yes |
| `nb-sock-connect-in`, `native-protocol/N3`'s listen-side crossings | | yes | | yes |
| `pool-create`, `pool-write`, `pool-write-word`, `pool-close` | | | yes | yes |
| `pool-map`, `pool-view-read`, `pool-view-read-word`, `pool-view-close` | | | yes | yes |
| `fd-dup`, `fd-close`, `sock-send-fd`, `sock-recv-fd` | | | yes | yes |

Stream and tether reach the same link crossings and each gains a crossing of
its own, so they stay two by the row's rule. Pool bus contains the stream's
set and gains twelve. `socketpair`, `sock-send`, `sock-recv`, `poll2`,
`adopt-fd`, `read`, `write-fd` and `fcntl` are in no set.

### The split

| module | holds | names |
|---|---|---|
| `hop-table.chiral`, `(cat A)` | `E357`'s pure state; `nl-bus` with no handle field; the bus arm's maker takes the writer's `(Pool 79200)` and hands it back | nothing |
| the `Sock` link module | the per-link write, read and close of stream and tether links, the poll, the clock read, and the step serving `Sock` links | `sock-send-some`, `sock-recv-some`, `sock-fd-number`, `sock-close`, `nb-poll`, the monotonic read |
| the stream establishment module | a link opened to a pathname unix socket, a listener and its accept | `sock-connect`, `sock-listen`, `sock-accept`, `lsock-close` |
| the tether establishment module, `SN29`'s | the AF_INET client and listener, each site greppable | `nb-sock-connect-in`, `N3`'s |
| the pool bus module | each bus link's handles keyed by id, the bus link's making, `bus-offer`, the join, the ring, the close of handles, and the step serving every arm | its twelve, importing the `Sock` link and stream establishment modules |
| four protocol files | one `(profile …)` form each, with its target | nothing |

### Decisions

| # | decision | disposition | basis |
|---|---|---|---|
| 1 | a protocol is a crossing set: a kind of sending is a protocol only if the modules carrying it name a set no other kind's modules name | RESOLVED | the row (`docs/arcs/shrednet-arc.md:181`); requirement 2 (`:142`); `E261` judges crossings alone (`port-gate.chiral:1-9`) |
| 2 | the protocols are `stream-protocol`, `tether-protocol`, `pool-bus-protocol` and `connection-protocol`, at the sets above | RESOLVED | §2's module census; the names by `SN41`'s rule (`shrednet-SN41.md:217-218`), each `git grep -w` free over `.chiral`, `.prog`, `.port` and `.profile` files at `ba3ce26d`; `SN41`'s list (`:229`) drops `parcel-protocol`, `fd-handoff-protocol` and `ask-give-protocol` and gains `connection-protocol`, the connection being the settled part (`:224`) |
| 3 | `parcel` and `ask and give` collapse into every protocol | RESOLVED | they name no crossing (§2); requirement 3 makes every parcel the unit of every medium (`docs/arcs/shrednet-arc.md:146-150`) |
| 4 | `fd handoff` collapses into `pool-bus-protocol`; a descriptor as a program's own payload is no kind of sending | RESOLVED | a medium puts and hears parcels alone (`.planning/REACH-MODEL.md:136`); `SN7` decision 21 (`shrednet-SN7.md:390`), which left this to the row; a capability leaving the process is `SN48`'s (`docs/arcs/shrednet-arc.md:217`) |
| 5 | establishment belongs to the kind: a protocol's set holds the crossings that open its links | RESOLVED | a program narrowed by a protocol names nothing outside it, so a set without its opening crossings admits no program that connects; the socket is an address (`SN6`, `docs/arcs/shrednet-arc.md:174`), and opening a link to a socket is what tells a local medium from IP; `SN29` owns the tether's sites (`:197`) |
| 6 | `socketpair` is in no set | RESOLVED | a pair has no socket, and every connection has one (`SN40`, `docs/arcs/shrednet-arc.md:208`); gate fixtures that pair two ends declare no protocol |
| 7 | `pool-bus-protocol` holds the stream's whole set | RESOLVED | a bus join rides a connected unix `Sock` (`shrednet-SN7.md:387`), read by `sock-recv-some` for departure (`:386`); `sock-send-fd` already moves bytes over that `Sock`, so leaving `sock-send-some` out narrows nothing a program can reach |
| 8 | the bus link's handles leave the shared sum: `nl-bus` keeps its id, plan and wire state; the pool bus module holds its pool, kept `Fd` and peer views by link id | DEFERRED(`E357`, by a revisit of `shrednet/SN7` with this design the trigger) | K3; Shape D. `HopTable` keeps every link's outbox, so `hop-table-forward` and `SN18`'s router read one table (`shrednet-SN7.md:402-409`); decision 2's arms and pairs stand |
| 9 | the bus arm's maker in `hop-table.chiral` takes the writer's `(Pool 79200)` and hands it back | RESOLVED, for the revisit to carry | a `Pool` comes only from `pool-create` (`pool.port:26`), so a program whose set lacks it makes no bus arm; after `enforcement/N54` the maker is the arm's one introduction (`docs/arcs/enforcement-arc.md:608`) |
| 10 | two steps over one pure wake: the `Sock` link module's step serves `nl-stream` and `nl-tether` and refuses a table holding a bus arm, answering it untouched; the pool bus module's step serves every arm | RESOLVED | K4 rules out one step dispatching through the arm; a step reached by a program that composed a bus link would otherwise leave its frames unwritten with no sign. Under `stream-protocol` and `tether-protocol` the refusal is unreachable by decision 9 |
| 11 | the protocol forms live in four files of their own, imported only by a program that opts in; no kind module holds a `(profile …)` form | RESOLVED | K2: a form in an imported module binds every importer, so a form inside the stream module would refuse a program importing the tether module beside it |
| 12 | the base connection is `connection-protocol`, the union of the three | RESOLVED | declared forms meet (`compile-front.chiral:413-420`); requirement 2's union observation and `SN15`'s program importing every kind (`docs/arcs/shrednet-arc.md:183`) need one form holding the union |
| 13 | a program adding its own crossings to a protocol's set declares its own form listing both | RESOLVED for this row; a form deriving one set from another is `canvas/G3`'s | no clause names another profile (`parse.chiral:959-962`), and a second declared form narrows (`compile-front.chiral:413-420`). `G3` nests port sets (`docs/arcs/canvas-arc.md:76`). Nothing here waits on it |
| 14 | the targets in the four forms, and the files' kind | DEFERRED(`shrednet/SN14`) | a form needs a target with one `require` (`parse.chiral:1076-1083`); the `.profile` extension is `canvas/G3`'s first instance (`docs/arcs/shrednet-arc.md:182`) |
| 15 | `SN43`'s peer-credential crossing, once built, joins `stream-protocol` and `pool-bus-protocol` and never `tether-protocol` | RESOLVED | it reads a unix `Sock` alone and a tether has no kernel credential (`docs/arcs/shrednet-arc.md:211`) |
| 16 | narrowing by operation over the same crossings, such as a program that asks and never gives | out of this row | `E261` refuses crossings alone; no gate in the tree refuses a call to a def a program loads, so such a narrowing is no protocol under requirement 2 |

### What the call fixes for other rows

1. **`SN7`, `E357`:** a revisit, this design the trigger: decisions 8 to 10
   and the split table replace decision 24 and move the bus arm's handle fields,
   `PeerView`, `node-link-bus`'s crossings, `bus-offer`, the join, the ring and
   the bus close into the pool bus module. `E357`'s SPEC is already blocked on a
   revisit of decision 21 (`E357` SPEC `:16-26`), so the two can land as one;
   building `hop-table-io.chiral` joined and splitting it after is two builds of
   one file.
2. **`SN14`:** builds the stream establishment module and the four forms, each
   `(ports …)` clause the table's column; its row's *"one module per kind"*
   reads as the split table, which a revisit of its wording settles.
3. **`SN15`:** per protocol, a mutant reaching one crossing its column lacks
   (stream reaching `nb-sock-connect-in`, tether reaching `sock-connect`, stream
   reaching `pool-create`, pool bus reaching `nb-sock-connect-in`), each refused
   at check; `connection-protocol` admitting a program importing every module;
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
  no new lines of logic, `nl-bus` losing three fields, the bus module gaining
  a holder of handles keyed by id, and the `Sock` step's refusal arm; `SN15`'s
  rows on Phase 4's `check` form (`tools/test/profile-target.sh:48-60`).

Every `E#` named is minted: `E125`, `E126`, `E129`, `E199`, `E261`, `E338`,
`E339`, `E341`, `E347`, `E349`, `E350`, `E351`, `E354`, `E356`, `E357`, `E358`.
Every roster row named exists at the line cited.

### Residue for the orchestrating session

This run writes only this file.

1. **The revisit of `shrednet/SN7`** against this design (decision 8 and the
   call's item 1), with the open revisit of decision 21.
2. **The roster row's state** stays `open` in `docs/arcs/shrednet-arc.md:181`,
   since `pack.py --start` was skipped; moving it to `designed` is clerical.
3. **`SN14`'s wording** (*"one module per kind"*) and **`SN41`'s list** of six
   names (`shrednet-SN41.md:229`) read against decision 2; each is clerical.
4. **Owed research:** `pledge(2)`'s promises (`unix`, `inet`, `sendfd`,
   `recvfd`) as the published precedent for a crossing set judged over a whole
   process, unpinned.
5. **Lowering a field-bound function application** (K4) has no row; it is
   named here as a fact, and this call does not need it.
