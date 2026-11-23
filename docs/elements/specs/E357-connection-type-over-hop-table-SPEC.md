---
element: E357
slug: connection-type-over-hop-table
title: "**The connection type over the hop table: one linear connection naming its first link, REACH-MODEL's Table as HopTable owning every link's …"
design: arcs/parts/shrednet-SN7.md
status: audited
updated: 2026-11-23
---

# E357 SPEC: **The connection type over the hop table: one linear connection naming its first link, REACH-MODEL's Table as HopTable owning every link's …

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/shrednet-SN7.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

> **Re-run 2026-11-22, unblocked.** The run of 2026-11-19 stopped at §2 row F:
> `hop-table-forward` put an onward typed at the view's generic pair on an
> outbox typed at the arm's literal pair, and the checker refused it. The
> design was revisited twice since: SN-09 (`records/shrednet.md`) has the
> forward re-make the onward by `E358`'s `onward-make` and count a `none` in
> the link's `pair-refused`, and gives every data a `(p CryptoForm)` for the
> parcel part; SN-10 moves the bus handles into `HopTable`'s own `buses` field,
> typed by a parameter `B`, and splits the element into `hop-table.chiral`,
> `sock-link.chiral` and `pool-bus.chiral` along `shrednet/SN13`'s protocols.
> Row F re-probed on the live checker admits the forward (Q3), and refuses it
> without the re-make (Q3b). The table form SN-10 left for this SPEC to probe,
> two `CryptoForm` indices then `B`, loads and runs at `Unit` and at a bus
> handle vector (Q3, Q4, Q4b). No row refuses the shape.

## 1. Deliverable

- **After this runs:** `lib/protocol/shrednet/hop-table.chiral`, a `(cat A)`
  module, holds the link sum, the hop table generic in its `buses` type, the
  linear connection, the heard queue of views, the forward and every pure
  transition; `lib/protocol/shrednet/sock-link.chiral` holds the one wake over
  the `Sock` links, the step at `Unit` and the close; and
  `lib/protocol/shrednet/pool-bus.chiral` holds the bus's open, step, join and
  close. Two programs over a socketpair exchange parcels through
  `connection-put`, `hop-table-step` and `connection-hear`, each frame written
  at a due beat, a short write finished at the next, every decoded frame read
  once by `parcel-audience`; a heard hop is forwarded by `hop-table-forward`
  through `onward-make` and read at the next link's peer; two members of a bus
  hear each other through the ring. Phase 159 (`tools/test/hop-table.sh`,
  native judge `prog/gate-hop-table.chiral`) reads its rows green and each run
  mutant at its pinned red set.
- **Chosen shape:** Shape B (design §5, `docs/arcs/parts/shrednet-SN7.md:302-305`):
  one closed link sum whose arms fix their pair, the hop table holding every
  link in one monomorphic linear vector and each bus's handles in its `buses`
  field, and a linear connection naming its first link. The face is the
  design's sketch (`:312-335`) and prose (`:337-364`), as revised by SN-04,
  SN-05, SN-09, SN-10, SN-17, SN-22, SN-23, SN-27, SN-31, SN-33, SN-44, SN-75 and SN-81 (`records/shrednet.md`), with the constraints of §2 and §6.
  The decisions are the design's table (`:370-396`) and its decisions 28 to 33 at its end.
- **Non-goals:** the six crossings (`E356`); the codec and the audience views
  (`E354`, `E358`); the beat and the outbox (`E347`); the router, its `Way` and
  the fields `SN18` adds to `HopTable`; whether to forward a heard hop and its
  replay cache (`SN19`); the stream establishment module and the four protocol
  forms (`SN14`); the tether's establishment (`SN29`); the connection skeleton
  record and its printed form (`E394`, `SN40`; §8); `time-mono`'s routing (`clock/TI2`). No
  `lib/typing/` change, no compiler generation: the three modules are leaves.

## 2. What the code forces

Read 2026-11-22 at `ebada698`. Probes ran on the promoted `bin/chirality-bin`
(sha256 prefix `7aa1941e`) under `tools/contain/contain.sh -m 1024`, sources
in `/tmp/claude-0/-workspace-chirality/74287982-7738-46f4-b880-89fe29afb9cc/scratchpad/e357-spec/`,
outside the tree, each blob resolved by `chirality_blob_file "<overlay>:lib:prog"`
over an overlay holding `E341`'s kind (`(data CryptoForm () (insecure))`),
`E351`'s Step 1 text, `E354`'s Step 1 text with `E358`'s Step 1 text and its
re-make appended (each extracted from its SPEC's code block), a stand-in for
`E347`'s `beat.chiral` at its SPEC's signatures with a flat list body, and a
probe-sized `hop-table.chiral` (`OutboxParcel`; a `LinkWire` holding the
outbox and `pair-refused` alone; `NodeLink`, `NodeLinkVec`, `PeerView` with
its pending arm, `BusHandles`, `BusHandlesVec`, `HopTable` with `B`; the
forward, the three makers and a frame reader). **Measured, unpinned.**

| # | form | result |
|---|---|---|
| Q0 | the overlay; a 2048 B payload `parcel-make`d at `(2048 8)` with route `(1 5)`, read by `parcel-audience`, its onward re-made by `onward-make` at `(2048 8)` | loads and runs, exit 41 (40 + `hop-view-next` 1), peak 29 MB |
| Q1a | `LinkWire`'s outbox field naming `parcel-crypto-form` | `load: data-group: unknown name parcel-crypto-form`, as on 2026-11-19 |
| Q1f | the probe module with `(extern ht-fence-x (=> I64 I64))` appended | `load: module protocol/shrednet/hop-table declared (cat A) -- correctness by proof -- but reaches the crossing ht-fence-x (a crossing is an admitted hole; this module is B or C)` |
| Q3 | `hop-table-forward`, `(0 B (type 0)) (w n I64) (w h I64)`, a `(HopView parcel-crypto-form n h)` and `(1 t (HopTable node-link-crypto-form parcel-crypto-form B))`, as SN-09 writes it: the link `hop-view-next` names found by a walk over the vector, the onward taken by `hop-view-onward`, re-made by `onward-make` at `(2048 8)` on `nl-stream` and `nl-bus` and at `(1024 8)` on `nl-tether`, put as `ob-onward` under source 0 by `outbox-put`; a `none` counted in that link's `pair-refused`. Driven at `B` = `Unit` over a socketpair: `node-link-stream` (id 1), `node-link-tether` (id 2); a `(2048 8)` view routed `(1 5)`, a `(2048 8)` view routed `(2 5)`, a `(1024 8)` view routed `(1 5)`, a view routed `(9 5)` | prints queued; link 1's next frame by `beat-fill` then `enc-onward` byte-equal to `enc-onward` of the view's onward, 2400 B; the pair refusal toward link 2 and toward link 1, `pair-refused` 1 on each; no such link for 9; link 1's frame after that idle (outbox empty); two `Sock`s closed; `buses` ended by one `case` at `unit`. Runs, exit 5 (`write-fd`'s count of `done\n`), peak 35 MB |
| Q3b | Q3 with the re-make replaced by the run-time test `(and (=i n 2048) (=i h 8))` and the view's onward put as it is | `load: type mismatch` (row F of 2026-11-19, Q2, and `E358`'s Q13b) |
| Q4 | Q3's module at `B` = `(BusHandlesVec node-link-crypto-form)`: `pool-create 79200`'s `PoolR` handed to `node-link-bus`, which adds `nl-bus` (id 2) to the links and `bus-handles` to `buses`; a `(2048 8)` view toward link 2 queued and its frame byte-equal as in Q3; a `(1024 8)` view toward link 2 the pair refusal; a close generic in `B` closing every `Sock` and answering `buses`, then `pool-close` and `fd-close` per `BusHandles` | runs, every line as named, peak 36 MB |
| Q4b | a def generic in `B` that cases the table and drops the `buses` binder | `load: field binder usage mismatch` (`SN13` F4 at this table form) |
| Q5 | Q4 with `next-link` 65534 at the start: the stream link made at 65534, then `node-link-bus` at 65535 | `node-link-refused` with the `PoolR` back; the pool and `Fd` closed by the caller. Runs |
| Q6 | a recursive close written `(+ 1 (f tl))`, `f` consuming the linear field binder `tl` | `load: field binder usage mismatch`; written with an accumulator, `(f tl (+ k 1))`, it loads (Q3's close) |

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| A. the data's indices, decision 25 (`:394`), the face (`:308-335`) | every data holding a parcel, a payload or a view takes `(p CryptoForm)` beside `(l CryptoForm)`; the defs instantiate `parcel-crypto-form` (SN-09) | a data field naming a global constant fails in the data group (Q1a); per-part indices load and run (Q3, Q4) | agrees: the design took the form this SPEC's first run measured. Every def instantiates `node-link-crypto-form` for `l` and `parcel-crypto-form` for `p`; `Connection` takes its own `(l CryptoForm) (k CryptoForm) (s CryptoForm) (n I64) (h I64)`, the party and socket parts by SN-22 (§8), and holds no parcel |
| B. the link part's constant, decision 25 | `hop-table.chiral` owns one constant for the link part | `E341`'s rule: a constant is the four-item `(def <part>-crypto-form CryptoForm insecure)` (`docs/elements/specs/E341-security-index-every-shrednet-values-SPEC.md:147-149`), its `<part>` the part's spelling as `SN41` rules it (`docs/arcs/parts/shrednet-SN1.md:254`); `SN41` spells the link type `NodeLink` | **constrains:** `(def node-link-crypto-form CryptoForm insecure)`, the module's one `insecure` |
| C. the `(cat A)` fence, `lib/module/loader.chiral:283-303`; the split, decision 24 (`:393`) | `hop-table.chiral` crosses nothing; `sock-link.chiral` and `pool-bus.chiral` hold every crossing | the fence refuses a `(cat A)` module that binds a crossing (Q1f); importing a `.port` binds nothing in the importer (Q3 loads with `ports/sock`, `ports/pool`, `ports/fd` imported) | agrees: `hop-table.chiral` imports the three ports for the types alone (`BusHandles` names `Pool` and `Fd`, the arms `Sock`), and the fence row F1 holds it; `sock-link.chiral` and `pool-bus.chiral` carry no `(module …)` form, since they cross |
| D. `E347`'s face, its SPEC step 1 (`docs/elements/specs/E347-emission-discipline-connection-put-enqueues-SPEC.md:115-162`) | the outbox at `OutboxParcel` (SN-07) | `beat-fill` answers `fill-parcel (parcel P) box` with no source (`:131`, `:145-149`), and `outbox-drain` answers a source's list (`:150-153`) | **constrains:** each `ob-parcel` arm carries its source, `(ob-parcel-local (source I64) (parcel (Parcel f 2048 8)))` and the same at the other rows (§6), so a built frame knows its source for `connection-close` and for the close of a hung-up link. The `ob-onward` arms carry none; each is under the source `(- 0 inbound)` of the link it was heard on (row F, §10), below 0, so no connection's close drains one. The heard queue is `E347`'s two-list FIFO through `outbox-fifo-push`, `outbox-fifo-pop`, `outbox-fifo-count` and `outbox-fifo-list` (`:133-138`), generic in `A` |
| E. `E358`'s face, its SPEC step 1 (`docs/elements/specs/E358-audience-views-one-reader-parcels-SPEC.md:136-265`) | `parcel-audience`, the views, `hop-view-onward`, `enc-onward`, and `onward-make` (SN-06, SN-08) | `hop-view-onward` at `:214`, `enc-onward` at `:217`, and `onward-make`, `(-> (w n I64) (w h I64) (w m I64) (w g I64) (OnwardParcel parcel-crypto-form n h) (Maybe (OnwardParcel parcel-crypto-form m g)))`, at `:250`; Q0 runs the four together | agrees: no def here cases `HopView` or `OnwardParcel` |
| **F. `hop-table-forward`**, the face (`:354`), decision 21 (`:390`) | the view's onward tested to fit the pair of the link `hop-view-next` names, retyped by `onward-make` at its own row and put as that row's `ob-onward` arm under the inbound link's source `(- 0 inbound)` (SN-23, §10); a wider onward or a `none` the view back with the pair refused, counted in that link's `pair-refused` (SN-17; SN-09 re-made at the link's pair) | Q3 loads and runs that form at every outcome; Q3b, the run-time test without the re-make, is refused. A published system carries the compared fact into the branch (FD-235's DML `bool(m < n)`); this checker does not, so the re-make rebuilds at the target, as Idris's `fromList` computes the index from the value (FD-26 §4) | agrees; Q3 measured the re-make at the link's pair, and §6's Q7 the retype at the onward's own row. **Constrains:** the fit test against the next link's pair first, then the put written once per row, a def each at `(2048 8)`, `(1024 8)` and `(256 3)`, each casing `onward-make`'s answer at its row and then `outbox-put`'s; the walk over the vector threads a one-field result sum per outcome (row O), and the forward rebuilds the table on each arm of `HopTableForwardR` (§3 step 1). `pair-refused` is a `LinkWire` field beside `refused`, `dropped` and `unopened` |
| G. `connection-close` and the unsent parcels (`:347-353`), `HopTable`'s `unsent` field (`:333`) | answers the unsent parcels *"in the arm of the connection's row"* (SN-17; *"in an arm per pair"* before); a hung-up link's forwarded entries *"discarded and counted"* (`:358-359`) | an outbox drains its entries each at its row's literal pair; a link closed by the step leaves the vector, with its `LinkWire` counts | **constrains:** `HopTable` holds `(unsent-local (List (Pair I64 (Parcel p 2048 8))))`, `(unsent-tether (List (Pair I64 (Parcel p 1024 8))))` and `(unsent-radio (List (Pair I64 (Parcel p 256 3))))`, and `(dropped I64)` for the `ob-onward` arms of the links the step closed; field binders. `ConnectionCloseR` has `connection-closed-local`, `connection-closed-tether` and `connection-closed-radio`, chosen by the connection's `(n, h)`, a connection's parcels all sitting at its row; a drained entry of the source at another row, reachable only by an open-built entry until `enforcement/N54`, is dropped and counted in the link's `dropped`; a pair that is no row answers `connection-closed-local` with `nil` |
| H. the links' entry into the table | `node-link-bus`, the bus arm's maker in `hop-table.chiral`, *"handing both back on refusal"* (decision 24); the stream and tether makers unnamed; ids from two ranges, the maker taking the range from its caller (decision 29, SN-32) | the design names no refusal condition for the slot range. A link id is reachable as an onward step or a hop's next only inside `(refine I64 (>= 1) (<= 65534))` (`Connection`'s `onward` at `:329-330`; `hop-view-next`, `E358` SPEC `:205`), so a link at 65535 or above is never named as one; a connection's first link and a `Heard`'s `link` are `I64` | **constrains:** three makers, `node-link-stream` (a `(StreamOrigin node-link-crypto-form)`, §17, a `Sock`, a plan, the table), `node-link-tether` (a `(slot Bool)`, a `Sock`, a plan, the table) and `node-link-bus` (`pool-create`'s `(PoolR 79332)`, a plan, the table at `(BusHandlesVec node-link-crypto-form)`), each answering `NodeLinkMade` generic in the handed-back type: `node-link-made (id I64) (1 t …)` or `node-link-refused (1 back H) (1 t …)`, `H` the `Sock` or the `PoolR`. `slot` `true`, `stream-origin-dial` and the bus maker take the slot range, `next-link`, refusing when it is outside 1 to 65534; `slot` `false`, `stream-origin-redial` and `stream-origin-accept` take the local range, `next-local`, refusing only when it is `I64`'s largest value, so no add passes the top (§15); the stream maker records `dialed` `true` at a dial or a redial, `false` at an accept (§17). Q5 measured the bus maker's refusal, the probe's sum at `H` = `PoolR` alone; the stream and tether makers' refusal is the same arm at `H` = `Sock`, unmeasured, and P6, M29 and §15's M52 to M54 gate all three. Names from the arm words and the wire's `refused`, none coined; `next-local` is the counter's name the design leaves to the SPEC (design `:334`) ⚑ *Said until 2026-11-22: each maker refusing when `next-link` is outside 1 to 65534, one counter for every link; then, until SN-75, `node-link-stream` taking the `(slot Bool)` `node-link-tether` takes, and no stream recording that this node dialed it* |
| I. the poll, decision 9 (`:378`); `lib/runtime/poll.chiral:43-92` | ⚑ *said until 2026-11-22: the numbers packed into `nb-poll`'s cell, `POLLIN` alone; one `nb-poll` per wake over every `Sock` and the join numbers; now one `E356` `sock-poll` per wake over the handles, cell built at the floor, `records/author-calls.md:755` and §16* | `poll-fds` builds the cell, calls `nb-poll` and scans it (`:81-92`); `decode-revents` answers `c-err` over `c-hup` over `c-in` (`:32-38`); the module names no crossing but `nb-poll`, and `E261` charges the crossings stored defs name (`lib/typing/port-gate.chiral:1-20`) | **constrains:** `poll-fds` packs integers that left the floor, the projection `records/author-calls.md:755` refuses, so `sock-link.chiral` no longer imports `runtime/poll`; it calls `E356`'s `sock-poll` once per wake over its links' `Sock`s lent ahead of the caller's join `Sock`s, and the caller's `LSock`s, the cell built at the floor; a nonzero `revents` (hang-up and error among them) reads as a true mark, so the read answers `rs-closed` or the error and the wake closes the link; `hop-table-wake` answers the caller's two vectors with their marks (§16). `E298`'s cell and `memory-discipline/M16`'s defect stay `nb-poll`'s, which no module here calls ⚑ *said until 2026-11-22: `poll-fds` over the links' numbers and the caller's `(List I64)`* |
| J. the clock, decision 11 (`:380`); `lib/ports/clock.port:17-32`; `docs/arcs/clock-arc.md:147` | the monotonic read `clock/TI2` routes, threaded through `hop-table-step` or `pool-bus-step` | `time-mono` on `Clock` answers `TimeR` and is routed to no floor; `clock/TI2` is open and unminted | **constrains:** `hop-table-wake` takes `now` in milliseconds from its caller, so the gate drives it at chosen instants; `hop-table-step` and `pool-bus-step` each read the clock once per wake through the porttype `TI2` lands; a read error answers the table and the handle. Step 0 stops unless `TI2` has landed |
| K. the write and read crossings, `E356` (`docs/elements/specs/E356-hop-tables-crossings-send-receive-SPEC.md:18-33`, audited) | decisions 5, 7, 9, 14, 19 | `SendSomeR`, `RecvSomeR`, `SockPollR` with `PollSocks` and `PollLSocks` (E356 §6, `sock-fd-number` and `SockNumberR` removed), `PoolViewWordR`, `FdDupR`, the handle on every arm | agrees; step 0 reads the landed face and takes its spellings |
| L. the bus crossings, `E349` SPEC `:386-398`, `E199` SPEC `:407-410`, `E339` SPEC `:514-523` | decisions 12, 16, 18 | `pool-create` answers `pool-r` with the `Pool` and `Fd` (`lib/ports/pool.port:15`, `:26`); `pool-map` five arms, the `Fd` on each; `pool-view-read` and `pool-view-close`; `SendFdR` (`lib/ports/sock.port:58-61`); `RecvFdR` five arms | agrees |
| M. the cursor's two loads, decision 13 (`:382`) | `optimize` moves no load or store across one on an effectful def | `optimize` is `dead` after `fold` (`lib/lowering/upper/optimize.chiral:273`); `droppable?` drops a const, a prim, a `blen`, a `bget` and a nullary constructor whose result is unused (`:174-181`), never an `i-call`; no pass reorders instructions (`:1-9`) | agrees: each `pool-view-read-word` is a call kept in program order |
| N. the frame lengths, `E354` SPEC `:213-215` and §7, decision 12 | 2404 B local, 1380 B tether, 33 slots of 2404 B in `(Pool 79332)` (SN-17; 2400 B, 1376 B and `(Pool 79200)` before SN-16) | `parcel-length n h` is `4 + h · parcel-slot-length + n + 16` under SN-16; Q3's frame was 2400 B before it, Q7's are 2404 and 1380 B | agrees: every length from `parcel-length` at the link's pair; the ring's slot count spelled once |
| O. the linear forms, P1b, P3c (design `:151`, `:155`) | `NodeLinkVec`, `PeerViewVec` and `BusHandlesVec` closed by threading result sums | a linear parameter must be declared `(1 x T)`; a `let` binding an expression that consumes a linear field binder fails, and so does a value computed from one passed at an ω seat, `+`'s operand or an ω constructor field (Q6); a constructor takes its indices from an expected type | **constrains:** every walk threads a result sum carrying the vector; every count is an accumulator argument; a close answers its count inside the sum that carries `buses`; constructors are written under an expected type |
| P. names, `E342` (`docs/arcs/parts/shrednet-SN41.md:269-270`) | the design's names free (decision 27, `:396`) | re-grepped at `ebada698` with `git grep -w` over `.chiral`, `.prog`, `.port`, `.sh`: the design's names (with SN-09's `pair-refused` and SN-10's `BusHandles`, `bus-handles`, `BusHandlesVec`, `bus-handles-nil`, `bus-handles-cons`, `buses`, `hop-table-wake`, `pool-bus-open`, `pool-bus-step`, `pool-bus-close`, `sock-link`, `pool-bus`) and this SPEC's (`node-link-crypto-form`, `node-link-stream`, `node-link-tether`, `NodeLinkMade`, `node-link-made`, `node-link-refused`, `HopTableForwardR`, `hop-table-forward-queued`, `hop-table-forward-no-link`, `hop-table-forward-pair`, `hop-table-forward-full`, `BuiltFrame`, `built-none`, `built-frame`, `PeerViewVec`, `peer-view-nil`, `peer-view-cons`, `node-link-nil`, `node-link-cons`) have no site; SN-22's `connection-skeleton-of`, `ConnectionSkeletonR` and `connection-skeleton-read` have none at `bfe1ff2c` (§8). No whole name is a reserved bare word and no component a reserved component word | agrees. Subject prefix `hts-`, judge prefix `ght-`, both free. The forward's arms follow `connection-open-no-link` and `connection-open-pair` (`:337-341`), the makers' refusal the wire's `refused`. SN-27's `hop-table-link`, `HopTableLinkR`, `hop-table-link-stream`, `hop-table-link-tether`, `hop-table-link-bus`, `hop-table-link-none` and the mutant file stem `hts-case` have no site at `bcc9521c` (§11); SN-75's `StreamOrigin`, `stream-origin-dial`, `stream-origin-redial`, `stream-origin-accept`, `hop-table-dialed`, `HopTableDialedR`, `hop-table-dialed-read` and the stem `hts-origin` none at `9469e0a5` (§17); SN-81's `hop-table-view-live`, `HopTableViewLiveR`, `hop-table-view-live-read`, `live-views`, `join-wait`, `join-last`, `node-link-backoff-cap`, `node-link-wait-after` and the subject `ht-join-subject` none at `122a6957` over `.chiral`, `.prog`, `.port`, `.sh` (§19), the two helpers named in `E403`'s and `E408`'s SPECs alone |
| Q. `E341`'s live walk (its C9) and Phase 138's census | none | a constant naming `insecure` outside `lib/protocol/shrednet/` is a site (`E347` SPEC `:72`); every data under `lib/protocol/shrednet/` takes `CryptoForm` as its first parameter (`docs/elements/specs/E341-security-index-every-shrednet-values-SPEC.md:30-31`), and the probe's close sum `HopTableClosed ((B (type 0)))` would fail it | **constrains:** subjects and fixtures under `tools/test/samples/e357/` name their indices through the modules' constants, the table's `v` and `k` at `E385`'s `mark-crypto-form` and `party-crypto-form` (`SN18` §9); `r` and `g` have no constant before `E381` and `SN25` (decision 31), so each root names its own `(def hts-… CryptoForm insecure)` for each, as `E347`'s subject does under a directory neither walk reads (`E347` SPEC `:72`), its names grepped against row P, and spells `insecure` nowhere else. Every data in the three modules, the sums named at implement time among them, takes `(l CryptoForm)` first |
| R. the bounds census, `records/bounds-census.md:3-8` | none | every `str-sub` and `bslice` carries a verdict | **constrains:** the stream tail is cut by `parcel-copy` (`E354`); no new `bslice` in the three modules, the subjects or the judge |
| S. the phase number | none | `tools/test/run-tests.sh` runs phases to 165 (`:440-441`); claims re-grepped at `ebada698` over `docs/`, `records/`, `tools/`, `.planning/`: `E356` now claims 160 and `E358` 154, so the collision of the first run is gone; `Phase 159` occurs only in this SPEC | **constrains:** Phase 159, re-grepped at step 0 |
| T. the build order, design `:500-504` | after the crossings, `E341`, `E342`, `E347`, `E350`, `E351`, `E354`, `E358`, `E349`, `E199`, `E339`, `clock/TI2` | `E350` and `E199` built (`docs/elements/ledger.md:603`, `:218`); `E339`, `E341`, `E342`, `E347`, `E349`, `E351`, `E354`, `E356`, `E358`, `E385` SPECs audited, unbuilt; `E394` minted, its SPEC unwritten (§8); `clock/TI2` open and unminted; `syscall-custody/SC10` open and unminted, its row naming X5 among what it blocks (`docs/arcs/syscall-custody-arc.md:185`; `records/shrednet.md` SN-12) | **constrains:** `E342`, `E341`, `E351`, `E354`, `E358`; `E385`, `E394`; `E347`; `E339`, `E349`, `E356`; `clock/TI2`; `syscall-custody/SC10`; then this element. Step 0 checks each |
| U. the table's parameters, decision 24 (`:393`), *"a table indexed by two `CryptoForm`s first and `B` after is the SPEC's to probe"* | `(data HopTable ((l CryptoForm) (p CryptoForm) (B (type 0))) … (1 buses B))`, every pure def generic in `B` and handing `buses` through | Q3 runs it at `Unit`, Q4 at `(BusHandlesVec node-link-crypto-form)` with a live pool, the forward generic in `B` at both; a close dropping `buses` is refused (Q4b) | agrees. Every result sum carrying the table takes `B`, and after it `r v k g`, declared by SN-27 for `E381`'s fields and named by no field here (§11); the seven-parameter form is unmeasured, Q16 owed |
| V. the split's service, decisions 10 and 24 (`:379`, `:393`) | `hop-table-wake` generic in `B` over the `Sock` links; `hop-table-step` at `Unit` refusing a table holding an `nl-bus` arm; `pool-bus-step` writing the bus arms' beats and scanning their views before it calls the wake | `SN13`'s F2 (`docs/arcs/parts/shrednet-SN13.md:109`) compiles a bus step calling the generic step at its own type; F3 (`:110`) refuses a stream root importing the bus module under its profile | agrees. **Constrains:** `pool-bus-step` lends the join `Sock`s to `hop-table-wake` in a `PollSocks` and puts each back from the vector it answers, then runs the joins and departures whose marks read ready (§16) ⚑ *said until 2026-11-22: read their numbers by `sock-fd-number` and handed them as a `(List I64)`* |

- **Constraints carried into §3:** per-part indices on every data; the one
  constant; the port imports under `(cat A)` and the fence row; `ob-parcel`'s
  source; `E347`'s FIFO for the heard queue; `hop-view-onward` and
  `onward-make`, no casing; the forward's fit test, three puts under `(- 0 inbound)` and `pair-refused`; the three
  unsent fields, the table's `dropped` and the close's arm choice; three makers
  refusing by range with the handle back (§15), the stream maker's range and `nl-stream`'s `dialed` from its `StreamOrigin` (§17); one `sock-poll` over the
  links' `Sock`s and the caller's lent handles, hang-up read as ready; `now` and the caller's instant handed to `hop-table-wake` (§16);
  lengths from `parcel-length`; linear parameters declared, result sums
  threaded, counts as accumulators; `B`, then `r v k g`, on every sum carrying the table; `hop-table-link`, `hop-table-dialed` and `hop-table-view-live` the outside readers (§11, §17, §19); a bus view's id from the local take, joins paced per bus, `nl-bus`'s `live-views` written once per `pool-bus-step` (§19);
  `hts-` and `ght-`; samples under `tools/test/samples/e357/`; no `bslice`;
  Phase 159; the order of row T; §8's connection parts.
- **Refusals:** none.

**Prior art.** The design's rows stand at the pins it cites: libwayland's
non-blocking flush keeping its remainder (FD-206, `records/findings.md:6069`),
the fixed-interval send through `E347` (FD-94, `:3600`), and the seqlock's
second load with the SDM's order at 325384-093US (FD-219, `:6393-6397`). This
stage's fork was the forward's typing, a value at a run-time-checked index put
where a literal index is required. Two published answers are pinned: DML types
a comparison as `bool(m < n)` and its `case` adds the index equation to each
branch (FD-235, `:6709-6713`), which this checker lacks, hence Q3b; and Idris
reaches a length index at a boundary by computing it from the value,
`fromList : (xs : List elem) -> Vect (length xs) elem` (FD-26 §4, `:369`),
the form `onward-make` takes over `payload-make` (`E351`), the checked downcast
of FD-17 (`:172`) rebuilt at the target. The pair refusal has the shape of an
IPv6 router answering Packet Too Big (RFC 8200 §5, RFC 4443 §3.2), and the
table generic in an absent part's type the shape of Rust's `HashSet<T>` over
`HashMap<T, ()>`; queries of `records/findings.md` for `Packet Too Big`,
`RFC4443`, `HashSet` and `unit type` matched nothing, so both stay unpinned
and owed, as SN-09 and SN-10 state.

## 3. Change plan (ordered, commit-sized)

### Step 0: the base check (writes nothing)

- **Change:** at the build's HEAD confirm, each by a named anchor:
  `lib/protocol/shrednet/crypto-form.chiral`, `payload.chiral`,
  `parcel.chiral` with `E358`'s text including `hop-view-onward` and
  `onward-make`, and `beat.chiral` with `outbox-fifo-push`, `outbox-fifo-pop`,
  `outbox-fifo-count`, `outbox-fifo-list`, `outbox-drain`, `beat-due`,
  `beat-span`, `beat-canon-local`, `beat-canon-tether`, `outbox-canon`; `mark.chiral` with `Party`, `Socket`, `socket-crypto-form` and `socket-of`, and `skeleton.chiral` with `Protocol`, `SkeletonField` and `ConnectionSkeleton` (`E385`, `E394`);
  `run_phase 138`, `139`, `144`, `151`, `152`, `154`, `160`, `174` (`E385`) and `E394`'s in
  `tools/test/run-tests.sh`; in `lib/ports/`: `sock-send-some`,
  `sock-recv-some`, `sock-poll`, `sock-send-fd`, `sock-recv-fd`,
  `pool-map`, `pool-view-read`, `pool-view-close`, `pool-write-word`,
  `pool-view-read-word`, `fd-dup`, each lowered (its `crossing-wraps` row
  present); `syscall-custody/SC10` landed, `E261` charging no crossing for the codec's six region externs (X5's accepted form loads the codec under the stream column); `clock/TI2` landed, its routed monotonic read named with its
  porttype and unit. Take every result arm's spelling from the landed `.port`
  files. Re-grep `Phase 159` and `run_phase 159`, the names of row P, and
  `hts-` and `ght-`; confirm `lib/protocol/shrednet/hop-table.chiral`,
  `sock-link.chiral`, `pool-bus.chiral`, `tools/test/samples/e357/`,
  `prog/gate-hop-table.chiral` and `tools/test/hop-table.sh` absent. Any miss
  stops the run and returns to the session.
- **Size:** none.

### Step 1: the pure module

- **Target:** `lib/protocol/shrednet/hop-table.chiral`, new; `MAP.md`, one
  line for the three modules under the tree contract's module key.
- **Change:** a header naming the element, the design, decisions 1 to 4, 8,
  20 to 22, 24 to 26, 28 to 31; that the module crosses nothing and the fence holds it;
  that each data takes the link part and the parcel part per `SN1` decision 6;
  that `HopTable` is generic in its `buses` type and every def here hands it
  through. Imports `prelude/prelude`, `prelude/list`, `prelude/maybe`, `prelude/route` (`connection-open`'s `Route` and `route-next`; the codec modules import none),
  `ports/sock`, `ports/pool`, `ports/fd`, `protocol/shrednet/crypto-form`,
  `payload`, `parcel`, `beat`, `mark`, `skeleton` (never `skeleton-print`, §8); then
  `(module protocol/shrednet/hop-table (cat A) (alt upper))`. The forms (`l`
  the link part, `p` the parcel part, both `CryptoForm`; `B` the buses type):
  - `(def node-link-crypto-form CryptoForm insecure)`. Beside it, the join pace's two helpers at `E403`'s text (E403 SPEC `:526`), here at this build (§19): `(def node-link-backoff-cap I64 1024)` and `node-link-wait-after`, a wait `w` and a count `j` of whole cap spans, `(min node-link-backoff-cap (max 1 (* 2 (shr w (min j 62)))))`, typed `->`, crossing nothing.
  - `OutboxParcel ((f CryptoForm))`, an arm per kind and row (design decision 28): `(ob-parcel-local (source I64) (parcel (Parcel f 2048 8)))`, `(ob-parcel-tether (source I64) (parcel (Parcel f 1024 8)))`, `(ob-parcel-radio (source I64) (parcel (Parcel f 256 3)))`, `(ob-onward-local (onward (OnwardParcel f 2048 8)))`, `(ob-onward-tether (onward (OnwardParcel f 1024 8)))`, `(ob-onward-radio (onward (OnwardParcel f 256 3)))`.
  - `BuiltFrame ((l CryptoForm) (p CryptoForm) (n I64) (h I64))`, `(n h)` the link's pair, so a frame built for one link's length rides only a wire at that pair: `(built-none)`, `(built-frame (entry (Maybe (OutboxParcel p))) (bytes Bytes) (sent I64))`, the entry `none` for the idle frame.
  - `LinkWire ((l CryptoForm) (p CryptoForm) (n I64) (h I64))`, `(n h)` the link's pair: `(link-wire (box (Outbox l (OutboxParcel p))) (built (BuiltFrame l p n h)) (idle Bytes) (tail Bytes) (t0 I64) (last I64) (missed I64) (refused I64) (lapped I64) (dropped I64) (unopened I64) (pair-refused I64))`; `idle` the idle frame encoded once at the link's making, `enc-parcel` at `(n h n h)`, `last` the index of the last beat written, -1 before the first.
  - `NodeLinkPlan ((l CryptoForm))`: `(node-link-plan (beat (Beat l)) (depth I64) (room I64) (budget I64) (heard-room I64))`; `node-link-plan-local` and `node-link-plan-tether`, `(NodeLinkPlan node-link-crypto-form)`, from `beat-canon-local` and `beat-canon-tether`, depth 16 and room 256 as `outbox-canon` holds them, budget 8, heard room 256.
  - `NodeLink ((l CryptoForm) (p CryptoForm))`: `(nl-stream (id I64) (dialed Bool) (plan (NodeLinkPlan l)) (1 s Sock) (wire (LinkWire l p 2048 8)))`, `(nl-bus (id I64) (plan (NodeLinkPlan l)) (cursor I64) (live-views (List I64)) (wire (LinkWire l p 2048 8)))`, `(nl-tether (id I64) (plan (NodeLinkPlan l)) (1 s Sock) (wire (LinkWire l p 1024 8)))`; `cursor` the writer's next frame number `j` (decision 12); `live-views` the ids of that bus's `pv-live` views, written by `pool-bus-step` alone and read by `hop-table-view-live` alone (§19; ⚑ *said until SN-81: no `live-views`*); `dialed` `true` when this node dialed the stream, its first open or a relink, `false` when it accepted it, set by the maker from its origin and read only by `hop-table-dialed` (§17). `NodeLinkVec ((l CryptoForm) (p CryptoForm))`: `node-link-nil`, `(node-link-cons (1 hd (NodeLink l p)) (1 tl (NodeLinkVec l p)))`. `StreamOrigin ((l CryptoForm))`: `(stream-origin-dial)`, `(stream-origin-redial)`, `(stream-origin-accept)`, the stream maker's one argument for its range and its `dialed` (§17). ⚑ *Said until SN-75: `nl-stream` held no `dialed`, and no `StreamOrigin` existed.*
  - `PeerView ((l CryptoForm))`: `(pv-pending (id I64) (1 s Sock))`, `(pv-live (id I64) (seen I64) (1 s Sock) (1 view (PoolView 79332)))`; `PeerViewVec ((l CryptoForm))`: `peer-view-nil`, `(peer-view-cons (1 hd (PeerView l)) (1 tl (PeerViewVec l)))`. A view's `id` is issued by `bus-offer` from the local range's take, the counter local links take, so no id is issued twice in the table's life and none equals a link's (§19; ⚑ *said until SN-81: no issue rule*).
  - `BusHandles ((l CryptoForm))`: `(bus-handles (id I64) (join-wait I64) (join-last I64) (1 own (Pool 79332)) (1 fd Fd) (1 peers (PeerViewVec l)))`, keyed by its bus link's id, `join-wait` the join pace's wait in beats and `join-last` the instant of the last join admitted, -1 before the first (§19); `BusHandlesVec ((l CryptoForm))`: `bus-handles-nil`, `(bus-handles-cons (1 hd (BusHandles l)) (1 tl (BusHandlesVec l)))`. Types alone here; no def in this module cases them but `node-link-bus`'s cons.
  - `Heard ((l CryptoForm) (p CryptoForm))`: `heard-local-hop`, `heard-local-destination`, `heard-tether-hop`, `heard-tether-destination`, `heard-radio-hop`, `heard-radio-destination`, each `(link I64) (peer I64)` then `(view (HopView p 2048 8))`, `(body (Payload p 2048 8))`, and the same at `1024 8` and at `256 3` (design `:353`), the arm the row its frame's field named, whatever the arriving link; `peer` the bus view's id, 0 on a stream or tether.
  - `Connection ((l CryptoForm) (k CryptoForm) (s CryptoForm) (n I64) (h I64))`, `k` the party part and `s` the socket part (§8): `(connection (link I64) (source I64) (onward (List (refine I64 (>= 1) (<= 65534)))) (client (SkeletonField l (Party k))) (destination (SkeletonField l (Party k))) (socket (SkeletonField l (Socket s))) (protocol (Protocol l)) (1 live Unit))`.
  - `HopTable ((l CryptoForm) (p CryptoForm) (B (type 0)) (r CryptoForm) (v CryptoForm) (k CryptoForm) (g CryptoForm))`: `(hop-table (1 links (NodeLinkVec l p)) (heard (Pair (List (Heard l p)) (List (Heard l p)))) (unsent-local (List (Pair I64 (Parcel p 2048 8)))) (unsent-tether (List (Pair I64 (Parcel p 1024 8)))) (unsent-radio (List (Pair I64 (Parcel p 256 3)))) (dropped I64) (next-link I64) (next-local I64) (next-source I64) (1 buses B))`, the last four parameters by SN-27 (§11): `r v k g` the route, mark, party and grant parts `E381`'s fields take, named by no field here, every def over the table in the three modules generic in them and every type naming the table in this SPEC carrying them after `B`; `next-link` and `next-source` start at 1 and `next-local`, the local range's counter, at 65535 (design decision 29, §15), which also issues every bus view's id (§19), so no connection's source is 0 or below, and a forward's, `(- 0 inbound)`, is below 0 (§10).
  - Result sums, each carrying the table at `B` on every arm and every linear value given: `NodeLinkMade ((l) (p) (B) (r) (v) (k) (g) (H (type 0)))` (`node-link-made (id I64) (1 t …)`, `node-link-refused (1 back H) (1 t …)`); `ConnectionOpenR ((l) (p) (B) (r) (v) (k) (g) (c CryptoForm) (s CryptoForm) (n) (h))`, `k` the connection's party part (§11) (`connection-opened (1 c …) (1 t …)`, `connection-open-no-link`, `connection-open-pair (n I64) (h I64)` (no row, or not fitting the first link's arm), `connection-open-onward (id I64)`, `connection-open-long (len I64)`, each refusal with the table); `ConnectionPutR`, taking `s` after the table's `r v k g`, `k` the connection's party part (§8, §11) (`connection-queued`, `connection-full (body (Payload p n h))`, `connection-gone (body …)`, each with the connection and the table); `ConnectionCloseR ((l) (p) (B) (r) (v) (k) (g))` (`connection-closed-local (parcels (List (Parcel p 2048 8))) (1 t …)`, `connection-closed-tether (parcels (List (Parcel p 1024 8))) (1 t …)`, `connection-closed-radio (parcels (List (Parcel p 256 3))) (1 t …)`); `ConnectionHearR ((l) (p) (B) (r) (v) (k) (g))` (`connection-heard (entry (Heard l p)) (1 t …)`, `connection-heard-none (1 t …)`); `HopTableForwardR ((l) (p) (B) (r) (v) (k) (g) (n I64) (h I64))` (`hop-table-forward-queued (1 t …)`, `hop-table-forward-no-link (view (HopView p n h)) (1 t …)`, `hop-table-forward-pair (view …) (1 t …)`, `hop-table-forward-full (view …) (1 t …)`); `ConnectionSkeletonR ((l) (k) (s) (n) (h))` (`connection-skeleton-read (skeleton (ConnectionSkeleton l k s)) (1 c …)`, §8). The walks' one-field sums over the vector are named at implement time against row P, each taking `(l CryptoForm)` first (row Q). `HopTableLinkR ((l) (p) (B) (r) (v) (k) (g))` (`hop-table-link-stream (plan (NodeLinkPlan l)) (1 t …)`, `hop-table-link-tether (plan …) (1 t …)`, `hop-table-link-bus (plan …) (1 t …)`, `hop-table-link-none (1 t …)`, §11). `HopTableDialedR ((l) (p) (B) (r) (v) (k) (g))` (`hop-table-dialed-read (dialed Bool) (1 t …)`, one arm, `ConnectionSkeletonR`'s form, §17). `HopTableViewLiveR ((l) (p) (B) (r) (v) (k) (g))` (`hop-table-view-live-read (live Bool) (1 t …)`, one arm, the same form, §19). Every sum carrying the table takes `r v k g` after `B`; one carrying a connection beside it binds the connection's party part as that `k`.
  - `node-link-stream`, `node-link-tether`, generic in `B r v k g`: the stream maker a `(StreamOrigin node-link-crypto-form)` and the tether maker a `(slot Bool)`, then a `(1 s Sock)`, a plan, the table; at `slot` `true` or `stream-origin-dial`, a link another node may name as an onward step (one this node dials), refused with the `Sock` when `next-link` is outside 1 to 65534, else the link at `next-link` and `next-link + 1`; at `slot` `false`, `stream-origin-redial` or `stream-origin-accept`, every other link, an accepted one always and a relinked one always, refused with the `Sock` when `next-local` is `I64`'s largest value, else the link at `next-local` and `next-local + 1`, the local range's take written once and called by both makers; `nl-stream`'s `dialed` `true` at `stream-origin-dial` and `stream-origin-redial`, `false` at `stream-origin-accept` (§17; ⚑ *said until SN-75: both makers a `(slot Bool)`*); the link's wire empty (`outbox-new` at the plan's depth and room, `built-none`, `idle` from `parcel-idle` and `enc-parcel` at the arm's pair as link and parcel pair both, `last` -1, `t0` 0 until the first wake sets it), consed onto the vector. Neither range issues a closed link's id again (§15).
  - `node-link-bus`, at `(HopTable node-link-crypto-form parcel-crypto-form (BusHandlesVec node-link-crypto-form) r v k g)`, generic in `r v k g`: a `(1 q (PoolR 79332))`, a plan, the table; refused with the `PoolR` under the slot range's rule, a bus it opens being nameable (design decision 29); else `nl-bus` at `next-link` with `cursor` 0, `live-views` `nil` and an empty wire, and `(bus-handles id 0 -1 own fd peer-view-nil)` consed onto `buses` (Q4, Q5; ⚑ *without `live-views`, `join-wait` and `join-last` until SN-81, §19*). The cursor word's store of 0 is `pool-bus-open`'s, before this call.
  - `connection-open` generic in `B r v k g`, `k` the ends' party part (§11), `(0 c CryptoForm) (w n) (w h)`, a `(Route I64)`, the client and the destination each a `(SkeletonField c (Party k))`, the service a `(Maybe Bytes)`, and the table (`:337-341`; §8): `route-next` gives the first link and the onward ids; refuses an absent link, `(n, h)` no row by `medium-pair?` or not fitting inside the arm's pair (`n <= m`, `h <= g`), an onward id outside 1 to 65534 (each id passed through the refinement only behind its two guards), more than `h - 1` onward steps; else `connection-opened` with source `next-source`, the ends as passed, the socket and the protocol by §8, the result's `s` at `socket-crypto-form`, and `next-source + 1`.
  - `connection-put` (`:342-346`, decision 4): finds the link; tests that `(n, h)` fits its arm's pair; retypes the payload at its own row, the row chosen by comparing `(n, h)` with each row's literals, by `payload-make` over `payload-bytes`, never at the arm's pair; `parcel-make` at that row with the stored onward ids; `outbox-put` under the source as that row's `ob-parcel` arm; a refused fit test, retype or `parcel-make` answers `connection-gone`, `outbox-full` answers `connection-full`, an absent link `connection-gone`.
  - `connection-close` (`:347-353`): cases `live`; `outbox-drain` of its source on its link, dropping and counting in the link's `dropped` any `ob-onward` met; the built frame when its entry is this source's `ob-parcel` and `sent` is 0 (`built-none` left behind); the source's entries in the `unsent` field of its row; the arm per row G.
  - `connection-hear`: `outbox-fifo-pop` of `heard`. `connection-skeleton-of`, generic in `l k s` with `(w n) (w h)`, cases the connection with every field named and answers `ConnectionSkeletonR` (§8). `hop-table-link`, generic in `B r v k g`, a link id and the table: the vector's walk, a one-field result sum per step (row O), answering the live link of that id as its arm's `HopTableLinkR` arm with its plan, or `hop-table-link-none`, the table rebuilt on every arm; with `hop-table-dialed`, a reader of a link for a module outside the three (§11). `hop-table-dialed`, generic in `B r v k g`, a link id and the table: the same walk, answering `hop-table-dialed-read` with `dialed` `true` only for a live `nl-stream` of that id whose `dialed` is `true`, and `false` for one whose `dialed` is `false`, for a tether or bus link, and for no such link (an id 0 or below, or one the wake closed), the table rebuilt; it reads no id's range (§17). ⚑ *Said until SN-75: `hop-table-link` the one reader.* `hop-table-view-live`, generic in `B r v k g`, a bus link id, a view id and the table: the same walk, answering `hop-table-view-live-read` with `live` `true` only for a live `nl-bus` of that id whose `live-views` holds the view id, and `false` for a pending or closed view, a view of another bus, view 0, a stream or tether link and no such link, the table rebuilt; `E381`'s `hop-table-fail` and its drop call it (§19).
  - `hop-table-forward` (`:354`, decision 21), generic in `B r v k g`, `(w n I64) (w h I64)`, `(inbound I64)` the id of the link the view was heard on, a `(HopView parcel-crypto-form n h)` and the table: `inbound` found live by the vector's walk, else `hop-table-forward-no-link` with the view; the link `hop-view-next` names found by the same walk; `(n, h)` tested to fit its arm's pair, `(2048 8)` on `nl-stream` and `nl-bus` and `(1024 8)` on `nl-tether`; the onward from `hop-view-onward` retyped at its own row by `onward-make n h 2048 8`, `onward-make n h 1024 8` or `onward-make n h 256 3`, the row chosen by comparing `(n, h)` with each row's literals; `some` put by `outbox-put` under source `(- 0 inbound)` as that row's `ob-onward` arm, answering `hop-table-forward-queued`, or `hop-table-forward-full` with the view when `outbox-full`, that source at the plan's depth or the link at its room; an onward wider than the link, `(n, h)` no row, or `none` answers `hop-table-forward-pair` with the view and that link's `pair-refused` plus one, its outbox unchanged; no link of that id answers `hop-table-forward-no-link` with the view. Never a throw; never a `none` uncounted. The put is three defs, one per row (row F); the forward cases neither `HopView` nor `OnwardParcel`.
  - the pure parts of the wake, written here so the gate reads them without a socket, each generic in `B r v k g`: `hop-table-due` (for each `Sock` link and bus link, whether a beat is due at `now`, the beats missed, the next instant), `node-link-frame` (the next frame from `beat-fill`: an `ob-parcel` arm by `enc-parcel`, an `ob-onward` arm by `enc-onward`, each at the link's pair then the arm's row, idle by the stored `idle`, `fill-none` nothing; an encode refusal, reachable only by an open-built entry, drops the entry, counts it in `refused` and writes the idle frame), `node-link-hear` (a frame decoded by `dec-parcel` at the arm's pair as link and parcel pair, and on `parcel-dec-pair pn ph` again at the row `(pn ph)` names, chosen by comparing it with each row fitting the arm and called at that row's literals; the decoded parcel read once by `parcel-audience` at its row into the heard queue as that row's arm: `pa-idle` dropped, `pa-unopened` dropped and counted in `unopened`, a hop or a destination queued as its `Heard` arm when the link's share is under `heard-room`, else dropped and counted in `dropped`; every other `dec-parcel` refusal, `parcel-dec-wide` and `parcel-dec-pad` among them, counted in `refused`), and `node-link-tail` (bytes joined to the tail, whole frames of `parcel-length` at the arm's pair, 2404 or 1380 B, cut by `parcel-copy`, at most `budget`). Each name is grepped at implement time against row P.
- **Check:** §8's Q9 to Q12, §10's Q13 and Q14 and §11's Q15 and Q16 first; then a scratch root importing the module over the base `lib/`
  reproduces Q3's (its `(1024 8)` view toward the stream link now queued, §6's FW5), Q5's at `(PoolR 79332)` (§7's Q5r) and §6's Q7's sequences with the full forms and prints their
  lines; Phases 138 and 139 run by hand green with the module counted.
- **Size:** L, about 600 lines. A leaf; no generation.

### Step 2: the `Sock` link module

- **Target:** `lib/protocol/shrednet/sock-link.chiral`, new.
- **Change:** a header naming decisions 5 to 11, 24 and `SN13`'s `Sock` link
  column; imports step 1's module, `ports/sock`,
  `ports/clock` (or the porttype `TI2` lands); no `(module …)` form. It names
  `sock-send-some`, `sock-recv-some`, `sock-poll`, `sock-close`
  and the monotonic read, and no other crossing (§16).
  - `hop-table-wake`, generic in `B r v k g`, `(=> (0 B (type 0)) (0 r CryptoForm) (0 v CryptoForm) (0 k CryptoForm) (0 g CryptoForm) I64 (Maybe I64) (1 j PollSocks) (1 c PollLSocks) (1 t (HopTable … B r v k g)) …)` (§16): one wake at `now` (decision 10) over `nl-stream` and `nl-tether`, passing over `nl-bus`: for each due link finish the remainder or write the built frame with `sock-send-some`; `ss-sent` short of the frame keeps the rest (decision 5), `ss-again` keeps it whole, `ss-closed` closes the link; count missed beats (`hop-table-due`), build the next frame (`node-link-frame`), and a link with `built-none` builds one at any wake (`:349`). Then one `sock-poll` over every `nl-stream` and `nl-tether` arm's `Sock`, lent in link order ahead of the caller's join `Sock`s, and the caller's `LSock`s, each `Sock` put back in its arm from the vector handed back, the last lent first, the timeout the least of the links' next beats and the caller's instant less `now`, 0 when a frame is late or the instant past, -1 when neither exists (§16); read each link whose mark is true with `sock-recv-some` for at most `budget · parcel-length` bytes when its heard share is under `heard-room` (decision 8), then `node-link-tail` and `node-link-hear`. A link reading `rs-closed` or an error is closed inside the wake: its `Sock` closed, its outbox drained, its built frame's `ob-parcel` arm (whole or partly written, since a hung-up peer reads none of it) and its drained `ob-parcel` arms moved to the `unsent` field of their row by source, its `ob-onward` arms discarded and counted in the table's `dropped` (`SN9` decision 17), and source `(- 0 id)` drained from every other link's outbox by `outbox-drain`, the closed link's forwards, each discarded and counted there too (§10). The first wake sets each link's `t0`. Answers the caller's two vectors with their marks, and the table (§16).
  - `hop-table-step`, at `(HopTable node-link-crypto-form parcel-crypto-form Unit r v k g)`, generic in `r v k g`, `(=> (1 c <TI2's porttype>) (1 t …) …)`: a table holding an `nl-bus` arm answered untouched with the handle (only the open constructor builds one at `Unit` until `enforcement/N54`); else one read of the monotonic clock, converted to milliseconds, then `hop-table-wake` with `none`, `ps-nil` and the `PollLSocks` its own caller lends, answered back with their marks (§16); a read error answers both handles.
  - `hop-table-close`, generic in `B r v k g`: every link drained, every `Sock` closed, the unsent parcels returned by pair, `buses` answered back (`SN13` F4); a table at `Unit` then ends by one `case`.
  - Result sums (the wake's, the step's three arms, the close's), names grepped at implement time against row P, each taking `(l CryptoForm)` first (row Q).
- **Size:** M, about 190 lines. A leaf; no generation.

### Step 3: the pool bus module

- **Target:** `lib/protocol/shrednet/pool-bus.chiral`, new.
- **Change:** a header naming decisions 12 to 19, 24 and `SN13`'s pool bus
  column; imports step 1's and step 2's modules, `ports/pool`, `ports/fd`,
  `ports/sock`; no `(module …)` form. It names the pool bus's twelve
  (`pool-create`, `pool-write`, `pool-write-word`, `pool-close`, `pool-map`,
  `pool-view-read`, `pool-view-read-word`, `pool-view-close`, `fd-dup`,
  `fd-close`, `sock-send-fd`, `sock-recv-fd`) beside the `Sock` crossings.
  Every def is at `(HopTable node-link-crypto-form parcel-crypto-form (BusHandlesVec node-link-crypto-form) r v k g)`, generic in `r v k g`.
  - `pool-bus-open`: `pool-create 79332`, the cursor word at offset 0 stored 0 by `pool-write-word`, then `node-link-bus`; a refusal closes the pool and `Fd` it hands back.
  - `pool-bus-step`: one read of the clock; for each `nl-bus` arm whose beat is due, copy frame `cursor` with `pool-write` into slot `1 + cursor mod 32` at offset `2404 · (1 + cursor mod 32)`, `parcel-length 2048 8` per slot, then store `cursor + 1` at offset 0 by `pool-write-word`, with missed beats counted and the next frame built as in step 2; scan every live view by decision 13: `pool-view-read-word` at 0 as `c1`; `c1 < 0` or `c1 < seen` closes the view; `start = max(seen, c1 - 31)`, frames `start` up to `min(c1, start + budget)` each by one `pool-view-read`, then `pool-view-read-word` as `c2`; `c2 < c1` discards the batch and closes the view; a frame `j` with `c2 >= j + 32` is discarded and counted in `lapped`, as are frames below `start`; the rest `dec-parcel` then `node-link-hear`; `seen` the batch's end. Then `hop-table-wake` with `none`, the `PollLSocks` its own caller lends (answered back with their marks) and every view's join `Sock` lent in a `PollSocks` (the table's `buses` held aside and `bus-handles-nil` in its place for the call, §16), so one `sock-poll` covers both; then each join `Sock` put back in its view, the last lent first, and, for each whose mark the wake answers true: a pending view runs `sock-recv-fd` for 8 bytes, checks the header (`pack-u32 79332` then `pack-u32 0`), `pool-map`s at 79332, closes the `Fd` `pool-map` hands back, and becomes `pv-live` with `seen` 0, every refusal closing what it received and the `Sock` and counted in `refused` (decision 18); a live view's join `Sock` reading bytes or `rs-closed` closes the view and the `Sock` (decision 17). Last, each `nl-bus` arm's `live-views` is rewritten whole from the `pv-live` views of its `BusHandles`, in view order, the field's one write (§19).
  - `bus-offer` (decision 18): `fd-dup` of the bus link's kept `Fd`, the copy sent over the given `Sock` by `sock-send-fd` with the 8-byte header; on `sfd-ok` a `pv-pending` with the `Sock` in that bus's `BusHandles`; `sfd-err` closes the copy and answers the `Sock` back; `sfd-cut` closes the `Sock`; `fd-dup-err` answers the `Sock` back. ⚑ Since SN-81 (§19) it takes the caller's `now` in milliseconds beside the bus link's id, the `Sock` and the table, and two tests run first: the join pace, `now` below `join-last + join-wait · s` (`join-last` 0 or above, `s` the bus link's plan span) answering a paced arm with the `Sock` and that instant; then the view's id from the local range's take, its top refusal answering the `Sock` back with nothing sent. The `pv-pending` takes that id, the success arm carries it, and on `sfd-ok` alone the pace moves: `join-wait` to `node-link-wait-after join-wait j`, `j` the whole cap spans since `join-last` or 62 at the first join, and `join-last` to `now`. An id once taken is spent on every arm.
  - `pool-bus-close` (`:359-362`): `hop-table-close`, then for each `BusHandles` one `pool-write-word` of 0 at offset 0, then `pool-close`, then `fd-close`, each view by `pool-view-close` and its `Sock` by `sock-close`; the unsent parcels returned by pair.
  - Result sums (`BusOfferR`, the step's, the close's), names grepped at implement time against row P, each taking `(l CryptoForm)` first (row Q).
- **Size:** M, about 190 lines. A leaf; no generation.

### Step 4: the subjects and fixtures

- **Target:** `tools/test/samples/e357/`, new: `ht-pure-subject.chiral`,
  `ht-wire-subject.chiral`, `ht-bus-writer.chiral`, `ht-bus-reader.chiral`, `ht-join-subject.chiral` (B8 to B10, one process, §19),
  `ht-clock-subject.chiral`, and load fixtures with accept twins
  `l1-pair`, `l2-drop`, `l3-forward`, `l4-buses`, `l5-stream`, `l6-parts` (§8) (each `.chiral`
  and `-ok.chiral`).
- **Change:** every def `hts-`; no `extern`; no `insecure` but each root's two constants for `r` and `g` (row Q). Each subject
  prints one line per reading, then `done`, and judges nothing (`E347`'s
  subject form, `E347` SPEC `:169-215`). The pure subject drives step 1's
  transitions at `Unit` with no wake (links made over a socketpair it opens
  and closes, since the makers take a `Sock`), including the forward's four
  outcomes and the open-built onward; the makers' refusal from a table at
  `(BusHandlesVec node-link-crypto-form)` started at `next-link` 65534 (P6, both ranges, §15), the three stream origins and `hop-table-dialed` (P10, §17), its `PoolR` from
  `pool-create 79332` (Q5 ran at 79200, §7's Q5r at 79332); and, importing step 2's module,
  `hop-table-step`'s refusal of an open-built `nl-bus`; the wire
  subject drives `hop-table-wake` at chosen `now` values over socketpairs,
  with a forwarding middle node; the bus pair runs as two processes joined
  over a pathname unix socket (the writer by `sock-listen` and `sock-accept`, `E338`, the reader by `sock-connect`), each member joining the other's pool (§13), started
  together by the front end under one deadline; the clock subject drives
  `hop-table-step` over the real clock. The load fixtures are `E354`'s
  accept-twin pattern: `l1-pair` hands a `(Payload parcel-crypto-form 1024 8)`
  to `connection-put` on a `(Connection l k s 2048 8)`; `l2-drop` drops a
  connection; `l3-forward` is Q3b, a forward putting the view's onward on a
  `(2048 8)` outbox behind the run-time test; `l4-buses` is Q4b, a close
  generic in `B` dropping `buses`; `l5-stream` is a stream root over
  `hop-table.chiral` and `sock-link.chiral` at `Unit` under
  `(profile P (ports sock-send-some sock-recv-some sock-poll sock-close lsock-close <TI2's read>))`,
  `SN13`'s stream column, whose refused form imports `pool-bus.chiral`
  beside it (`SN13` F3). Each twin runs to exit 42.
- **Size:** L, about 260 lines.

### Step 5: the judge, the front end, Phase 159 (one commit)

- **Target:** `prog/gate-hop-table.chiral` (entry `gate-hop-table-main`),
  `tools/test/hop-table.sh`, `tools/test/run-tests.sh` one line.
- **Judge:** `E347`'s form (its SPEC `:221-247`): a raw entry module
  importing the preludes, `surface/sexp`, `evidence/expect`,
  `evidence/gate-judge`; no `extern`, no `bslice`, no `str-sub`; names
  `ght-`. Inputs on stdin: `cc`, `scratch`, `source` per module, `subject`
  per ELF, `fx` per fixture and fence blob, `mut <M> <src> <elf|->` per
  mutant, `mode full`. Subjects run through `gj-run-argv` at a 20 s deadline;
  the bus pair through one `gj-run-argv` of the front end's pair runner.
  Census rows read source by `read-all-str`. Under `mode full` each mutant's
  source is first checked to differ from the base, then its rows run, its
  whole red set compared with §4's pin. Tally by `gj-tally`.
- **Front end:** `tools/test/beat.sh`'s pattern (`E347` SPEC `:248-266`):
  contains itself, sources `tools/test/judge.sh`, `CHIRALITY_NO_CACHE=1`,
  builds each subject over `lib/` by `judge_build` and each mutant's over a
  scratch `lib/` through `JB_LIB`, every edit refused unless its needle occurs
  once and the file changed; the F1 blob from a scratch `hop-table.chiral`
  with `(extern ht-fence-x (=> I64 I64))` appended; one `JUDGE=` line; no
  `timeout`.
- **`run-tests.sh`:** `run_phase 159 "the connection type over the hop table (E357)" hop-table.sh`,
  the patch cut against the index's copy, staged by `git apply --cached`,
  committed with no pathspec only when the index holds this step's paths
  alone (`E354` SPEC step 6).
- **Check:** measure first (§8's Q9 to Q12 and §10's and §11's Q13 to Q16 ran at step 1), under `tools/contain/contain.sh` at the 3072 MB
  cap: one base build of each subject, wall clock and peak recorded; and the
  bus pair under the base and under M4, which must keep a torn frame within
  the deadline before M4's pin is written, under M51, whose writer must hear no reply in B6's window before M51's pin is written (§13), and under M28, whose writer call
  count must pass W5's bound before M28's pin is written. Stop and report if
  the full mutant set would pass 300 s, if M4 keeps no torn frame in 20 s, if M51's writer hears the reply in B6's window, or
  if M28 stays within W5's bound.
- **Size:** L. Judge about 520 lines, front end about 150, one line.

### Step 6: the ledger

- **Target:** `docs/elements/ledger.md`, the E357 row at `:610`.
- **Change:** state `built`, naming Phase 159, its rows, its run mutants and
  step 5's measured cost.
- **Size:** S.

> A step touching `lib/` or `prog/` is compiler source and owes the build rule
> in [[working-discipline]]: build-new, test, promote, generations from the
> same blob until two consecutive agree, a non-empty check before every `cmp`,
> a stop at `C4`. A comment-only edit counts. Steps 1, 2, 3 and 5 touch only
> leaves: nothing the compiler imports reaches `protocol/shrednet/`, so they
> are built and run and owe no generation
> (`docs/definitions/working-discipline.md:23`, `:72`). Nothing is promoted.

## 4. Conformance gate

- **Baseline:** no `hop-table.chiral`, `sock-link.chiral` or
  `pool-bus.chiral`, no subject, no judge, no Phase 159.
- **Expected:** Phase 159 green on these rows, each line pinned whole at
  implement time from the subject's arithmetic, kernel-dependent counts pinned
  as the inequalities named:
  - **L1** every subject ran, exit 0, last line `done`.
  - **P1** open: a known link at its pair opens; an absent link, a pair wider than
    the arm's or no row, an onward id 0 and 65535, and `h` onward steps each refused with the table.
  - **P2** put: queued on a `(2048 8)` stream link; `connection-full` at depth
    and at room with the payload byte-equal; `connection-gone` on a link the
    wake closed.
  - **P3** close: the outbox's parcels of the source oldest first, a built
    frame with `sent` 0 taken back, a partly written frame left and finished
    at the next due beat (W3), the unsent entries of a hung-up link returned in
    the arm of the connection's row.
  - **P4** hear: a delivered parcel heard as `heard-local-destination` with
    its payload byte-equal; a hop as `heard-local-hop` with `hop-view-next`
    the route's next id; `pa-idle` never heard; a parcel built by the open
    constructor with a nonzero key byte, handed to `node-link-hear`, dropped
    and counted in `unopened` (`dec-parcel` refuses those bytes first in the
    insecure form, design `:379`).
  - **P5** heard room: a stream link at its share not read that wake; a bus
    frame past the share dropped and counted in `dropped`.
  - **P6** makers: from a table at `next-link` 65534 and `next-local` 65535, a stream link at `stream-origin-accept` made at 65535 with `next-link` still 65534, then one at `stream-origin-dial` made at
    65534 (⚑ *at `slot` `false` and `true` until SN-75*), then `node-link-tether` at `slot` `true` refused with its `Sock`, `node-link-bus`
    refused with its `PoolR` and `node-link-tether` at `slot` `false` made at 65536; from a table at `next-local` 9223372036854775807, `node-link-tether` at `slot` `false` refused with its `Sock`; each handle closed by the subject (Q5).
  - **P7** the `Unit` step: `hop-table-step` handed a table holding an
    open-built `nl-bus` arm answers it untouched; a table at `Unit` closed by
    `hop-table-close` and one `case`.
  - **FW1** forward: a heard `(2048 8)` hop forwarded by `hop-table-forward`
    toward a stream link answers queued; that link's frame at its next due
    beat is byte-equal to `enc-onward` of the view's onward, and its peer's
    `parcel-audience` reads the route's next slot (Q3's sequence, then over
    the wire).
  - **FW2** the pair refusal: a `(2048 8)` view toward a tether link, wider than
    it, answered `hop-table-forward-pair` with the view, that link's
    `pair-refused` one, its outbox count unchanged (a narrower view queues,
    §6's FW5).
  - **FW3** an open-built onward whose body does not fit its pair, forwarded
    toward a link at that pair: `hop-table-forward-pair`, counted, until
    `enforcement/N54`.
  - **FW4** no such link and full: a view toward an absent id answered
    `hop-table-forward-no-link`; forwards from one inbound link toward one link past depth 16
    answered `hop-table-forward-full` with the view; no forwarded entry under
    a connection's source, forwarded with `inbound` equal to it (a `connection-close` on that link returns none and
    counts none).
  - **W1** wire rate: `hop-table-wake` at `t0 + 4i`, `i` 0 to 63, a peer
    reading every wake: 64 frames at the peer, each decoding, idle where the
    outbox was empty; a late wake at `t0 + 40` after `t0` writes once and
    counts 9 missed. **W5** the same over a bus link through `pool-bus-step`,
    the reader member counting 64 frames; the writer, holding the bus link
    alone, makes at most frames written plus 2 calls of `pool-bus-step`, since
    each call polls after its writes until the next due instant.
  - **W2** budget: a peer that wrote 20 frames; one wake hears at most 8.
  - **W3** remainder: a peer that stops reading until `ss-again` or a short
    count occurs, then reads again: at least one short write, every byte at
    the peer decoding into whole frames, missed beats at least the covered
    ones.
  - **W4** hang-up: the peer closed; the link closed inside the wake, its
    parcels in `unsent-local` by source, its forwarded entries discarded and
    counted in the table's `dropped`, with every other link's forwards from it (§10's FW6).
  - **B1** a frame the writer member puts heard by the reader as its `Heard`; B6 the reverse, B7 a stream link between the two (§13); B8 to B10 the view ids, the join pace and the reader of a view's life, in `ht-join-subject` (§19).
  - **B2** a reader lapped (the writer 40 frames ahead) counts lapped frames
    and decodes none torn; every kept frame byte-equal to its pattern.
  - **B3** a reader more than `budget` behind the window advances every wake.
  - **B4** the writer's close mid-batch: the cursor read through the peer's
    view between the word store of 0 and `pool-close` is 0 and read as the
    close; the batch discarded.
  - **B5** a join `Sock`'s hang-up, found ready by `hop-table-wake`'s one
    `sock-poll`, closes the view; a join with a wrong header closes what it
    received and counts it; both joins sit in one step's views (M57's two).
  - **K1** the clock subject: over 50 steps of `hop-table-step`, frames
    written plus beats missed equal the beats elapsed within one.
  - **C1** `Heard`'s arms name no `Parcel`, `ParcelSlot` or `Route` (census
    over the module source).
  - **C2** crossings by module (census over the three sources): `hop-table.chiral`
    names none; `sock-link.chiral` names `sock-send-some`, `sock-recv-some`,
    `sock-poll`, `sock-close` and the
    monotonic read alone; `pool-bus.chiral` adds only the pool bus's twelve.
  - **S1** the module form `(module protocol/shrednet/hop-table (cat A) …)`;
    **F1** the fence line of Q1f.
  - **X1**, **X2** `l1-pair` and `l2-drop` refused at load
    (`load: type mismatch`, `load: linear binder usage mismatch`); **X3**
    `l3-forward` refused `load: type mismatch`; **X4** `l4-buses` refused
    `load: field binder usage mismatch`; **X5** `l5-stream` compiles and runs
    under the stream column once `syscall-custody/SC10` lands (until then `E261` charges the codec's six region externs and the column admits no program loading the codec, `E379` SPEC §2 row C, probes R1 to R1c), and its refused form is refused naming a pool
    crossing outside the profile's port set; each twin exit 42.
  - Phases 138, 139, 144, 152, 154 green with the modules counted.
- **Named phase:** Phase 159, `tools/test/hop-table.sh`, judge
  `prog/gate-hop-table.chiral`, subjects under `tools/test/samples/e357/`.
- **Mutants, each run** (the design's at `:524-532`, then this SPEC's):

  | # | edit | breaks | red set |
  |---|---|---|---|
  | M1 | a short write drops its remainder | the peer misframes | W3 |
  | M2 | the read ignores `budget` | one wake decodes a flood | W2 |
  | M3 | `pa-idle` queued as heard | idle reaches a reader | P4 |
  | M4 | the second cursor load skipped | a torn frame decodes | B2 |
  | M5 | the close's word store of 0 skipped | the close reads the last live cursor | B4 |
  | M6 | a cursor below `seen` read as live | a closed writer read on | B4 |
  | M7 | `connection-close` leaves the unwritten built frame | a parcel lost | P3 |
  | M8 | `connection-close` takes a partly written frame | the peer misframes | P3, W3 |
  | M9 | a late wake writes once per missed beat | a burst after a stall | W1 |
  | M10 | the window bounded from `seen` | the behind reader stalls (P7 of the design) | B3 |
  | M11 | `heard-room` ignored | the queue grows past its share | P5 |
  | M12 | `pa-unopened` queued as heard | an unopened parcel heard | P4 |
  | M13 | open skips the fit test | a tether link opened at `(2048 8)` | P1 |
  | M14 | a hung-up link's parcels dropped | a closing connection loses them | W4, P3 |
  | M15 | `Heard` gains a `Parcel` arm (source only) | a parcel held past one step | C1 |
  | M16 | the module form `(cat B)` (source, and F1's blob) | a crossing loads here | S1, F1 |
  | M17 | a join with a wrong header accepted | a foreign pool mapped | B5 |
  | M18 | the step reads the clock twice per wake | the beat drifts | K1 |
  | M19 | the forward puts the onward on the arriving link | the next link's peer hears nothing | FW1 |
  | M20 | `ob-onward` written as the idle frame | the next link's peer reads `pa-idle` | FW1 |
  | M21 | the forward puts under `inbound` itself, a connection's source space | the close returns or counts a forwarded entry | FW4 |
  | M22 | `onward-make`'s `none` answered without the count | `pair-refused` stays 0 | FW3 (FW2's wider view is refused by the fit test before `onward-make` runs; §7's M37) |
  | M23 | `none` answered as queued | queued with the outbox unchanged | FW3 |
  | M24 | `none` answered as full | full on the pair line | FW3 |
  | M25 | `sock-link.chiral` names `pool-close` in a def | a pool crossing in the stream column | C2, X5 |
  | M26 | `hop-table-step` serves an `nl-bus` arm at `Unit` | the refusal skipped | P7 |
  | M27 | `pool-bus-step` leaves the join `Sock`s out of the vector it lends the wake | a hang-up never found | B5 |
  | M28 | `pool-bus-step` writes the bus beats after the wake | the wake sees the bus beat due and polls at timeout 0, so the writer spends two calls per frame | W5 |
  | M29 | the makers' slot-range id check cut | a dialled link at 65535 made | P6 |
  | M30 | the wake discards a hung-up link's `ob-onward`s uncounted | the table's `dropped` stays 0 | W4 |

  X1 to X4 rest on the kernel and carry no mutant here; `E351`'s KC1 holds
  the pair mismatch, and Q3b and Q4b are their measured forms. X5's refused
  form rests on the profile check, its accepted form on the split, which M25
  reddens. A red outside a pin is a finding, never a re-pin without a reason
  written beside it.
- **Done when:** `tools/test/run-tests.sh` prints Phase 159 green with every
  mutant at its pinned red set, Phases 138, 139, 144, 152, 154 green, and the
  ledger row reads `built`.

## 5. Residue and links

- **Deliberately unbuilt:** the router and the fields `shrednet/SN18` adds;
  whether to forward, the replay cache, a refused view (`shrednet/SN19`); the
  stream establishment module and the four protocol forms (`shrednet/SN14`);
  the tether's making (`shrednet/SN29`); the skeleton record and its printer
  (`E394`) and a destination's knowledge of the socket and client (`SN40` decision 10's limit); the region-buffer form of `nb-poll`'s cell (`E298`), which the wake no longer calls (§16); the raw cell's
  defect (`memory-discipline/M16`); a forged view, connection or bus arm at
  `Unit` (`enforcement/N54`); `sock-send` and `sock-recv` re-pointed
  (`sys-face/SF15`).
- **For the session:** the SPEC audit of 2026-11-22 holds both constraints
  the design left unstated as SPEC-level, and no revisit is owed. Row H's
  slot-range refusal, a link id outside 1 to 65534, is forced by the design's own types:
  an onward step and a hop's next are refined to that range (`:329-330`,
  `:337-341`; `E358` SPEC `:205`), so a link made outside it could never be
  named as one, and the refusal with the handle back is decision 24's *"handing both
  back on refusal"* given its condition. It carries a named limit:
  `next-link` only rises, so a table that has made 65534 slot-range links refuses every
  later dialled one for its life, closed links counted; an accepted link takes `next-local` from 65535 and never spends it (§15). ⚑ *Said until 2026-11-22: a table that has made 65534 links refuses every later one.* Reusing a closed link's id
  would let a stale route or view reach a new link; `shrednet/SN18` decision 11
  settles it, no id is reused in either range (design decision 29; §6's P8 and M35, §15's M53). Row G's table `dropped`
  gives the design's *"discarded and counted"* (`:358-359`) a home that
  outlives the closed link, in a sketch the design left *"for the SPEC to
  fix"* (`:310`), beside the two `unsent` fields that fill its placeholder
  (`:333`); M30 kills an uncounted discard.
- **Owed research:** RFC 8200 §5 and RFC 4443 §3.2 for the pair refusal's
  precedent (SN-09); Rust's `HashSet` over `HashMap<T, ()>` and OpenBSD's
  `pledge(2)` for the table generic in its buses type (SN-10); the design's
  residue 1 (the AMD manual, x86-TSO, Aeron) unchanged; RFC 8201 beside RFC 8200 (SN-17); virtio's split virtqueue beside io_uring's ring pair (SN-31). The first run's owed
  Idris question is met by FD-26 §4 and FD-235.
- **Follow-on:** implement after row T, `syscall-custody/SC10` among it; §7's SPEC re-audit read SN-17's amendment; §8's revisit SN-22 returns the SPEC to draft for a re-audit; §9 re-audited it, Q9 to Q12 owed; §10's revisit SN-23 returns it to draft for a re-audit, Q13 and Q14 owed. §11's revisit SN-27 adds `hop-table-link` and the table's four parameters and keeps it at draft for a re-audit, Q15 and Q16 owed; §12 re-audited §10 and §11, Q13 to Q16 owed. §13's revisit SN-31 adds B6, B7 and M51 to the bus pair, no def of the three modules moving, and returns it to draft for a re-audit; §14 re-audited it. §15's revisit SN-33 gives link ids two ranges, `next-local` beside `next-link` and the stream and tether makers taking the range from their caller, and returns it to draft for a re-audit. §16's revisit SN-44 lends the wake's handles to `E356`'s `sock-poll` and gives the wake its caller's instant, and keeps it at draft for a re-audit, Q17 to Q19 owed. §17's revisit SN-75 gives `nl-stream` its `dialed` record, the stream maker a `StreamOrigin` of three arms and the table the `hop-table-dialed` query, for `E408`'s relinks; §18 re-audited it, Q20 owed. §19's revisit SN-81 issues a bus view's id from the local counter, paces joins per bus, and gives `nl-bus` its live views and the table the `hop-table-view-live` query, for `E381`'s bus record (`records/author-calls.md:833`); §20 re-audited it, Q21 and Q22 owed.
- **Related:** [[arcs/parts/shrednet-SN7]], [[arcs/parts/shrednet-SN9]],
  [[arcs/parts/shrednet-SN12]], [[arcs/parts/shrednet-SN13]],
  [[arcs/shrednet-arc]], `E199`, `E261`, `E298`, `E338`, `E339`, `E341`,
  `E342`, `E347`, `E349`, `E350`, `E351`, `E354`, `E356`, `E358`, `E379`, `E381`, `E385`, `E391`, `E394`, `E397`, `E408`,
  `clock/TI2`, `enforcement/N54`.

## 6. Revisit SN-17, 2026-11-22: a route at its narrowest pair

⚑ This SPEC held every parcel on a link at the link's literal pair: each
arm's `OutboxParcel` at `(n h)`, the forward re-making the onward at the next
link's pair by `onward-make n h 2048 8` or `onward-make n h 1024 8` and
refusing every other pair, `connection-put` re-making the payload at the arm's
pair, `connection-open` refusing an arm whose pair was not `(n, h)`, two
`unsent` fields and two close arms, frames of 2400 and 1376 B and a bus of
`(Pool 79200)`. The author ruled at `records/author-calls.md:814`, option (b),
that a route runs at its narrowest pair padded inside wider frames; `SN8`'s
revisit settled that no hop re-makes (`records/shrednet.md` SN-13), `SN10`'s
gave the frame its pair field, zero padding and the link's pair first on both
codec calls (SN-16, E354 SPEC §7), and `SN18` reuses no link id
(`docs/arcs/parts/shrednet-SN18.md:378`). The design's revisit, SN-17, adds
decisions 28 and 29 at its end and amends decisions 2, 4, 7, 8, 10, 12, 21 and
27 in place. Shape B, the module split, the generic `buses` field, the ring
protocol, the crossings and every refusal at load hold. What moved here, each
in place with line counts held: the frontmatter status, now `draft` for a
re-audit; §1's revision list; §2 rows D, F, G, H and N; the constraints
paragraph; Step 1's `OutboxParcel`, `BuiltFrame`, `LinkWire`, `PeerView`,
`BusHandles`, `Heard`, `HopTable`, result sums, makers, `connection-open`,
`connection-put`, `connection-close`, `hop-table-forward`, `node-link-frame`,
`node-link-hear` and `node-link-tail` and its check; Step 2's hung-up close;
Step 3's pool size, slot offset and join header; Step 4's maker fixture; §4's
P1, FW2 and M13; §5's reuse sentence, owed research and follow-on.

**The forms.** A parcel rides at its own row, any row fitting inside its
link's pair `(m g)`: `n <= m` and `h <= g`, the pair a row by `medium-pair?`.
`OutboxParcel` takes `(f CryptoForm)` alone, with six arms, three
`ob-parcel-<row>` carrying a source and three `ob-onward-<row>`, at
`(2048 8)`, `(1024 8)` and `(256 3)`, named `local`, `tether` and `radio`;
`Heard` has six arms by audience and row, the row the frame's field named,
whatever the arriving link; `HopTable` holds `unsent-local`, `unsent-tether`
and `unsent-radio`, and `ConnectionCloseR` the three matching arms, chosen by
the connection's pair. `LinkWire` and `BuiltFrame` keep `(n h)` as the link's
pair, the length of every frame they hold. A value at a pair read at run time
reaches its row by comparing the pair with each row's literals, then:
`connection-put` retypes the payload by `payload-make` over `payload-bytes` at
that row and `parcel-make`s there; `hop-table-forward` retypes the onward by
`onward-make n h R` at that row `R`; the hear calls `dec-parcel m g R` again at
that row on `parcel-dec-pair`. No typed parcel sits at a pair read at run time
and no length changes. The frame writer encodes at `(m g)` then the entry's
row, so a `(1024 8)` parcel on a stream link is a 2404 B frame naming
`(1024 8)`. `E358`'s `onward-make` keeps its face and body: the forward calls
it at the onward's own row, never at the next link's pair; its `none` now
arises only for a view at a pair that is no row or, until `enforcement/N54`,
an open-built onward whose body does not fit. Without it the forward's put
does not load (Q3b).

**Measured.** Probe Q7, on the promoted `bin/chirality-bin` (sha256 prefix
`7aa1941e`) at `2a1e7793`, through `tools/contain/contain.sh -m 1024`, peak
31 MB, over a scratch overlay holding `E351`'s Step 1 text, `E354`'s Step 1
text as SN-16 amends it, and `E358`'s Step 1 text and re-make with
`enc-onward` taking the link's pair first; source in
`/tmp/claude-0/-workspace-chirality/74287982-7738-46f4-b880-89fe29afb9cc/scratchpad/sn7-revisit/`,
outside the tree. **Measured, unpinned.**

| # | form | result |
|---|---|---|
| Q7 | the six-arm `OutboxParcel` and `Heard`; a put generic in `(w n) (w h)` and the link's `(w m) (w g)` (the fit test, the comparison with each row, `payload-make` and `parcel-make` at the row); the frame writer `enc-parcel m g R` and `enc-onward m g R`; the hear `dec-parcel 2048 8 2048 8` or `dec-parcel 1024 8 1024 8`, then on `parcel-dec-pair` `dec-parcel m g R` at the named row and `parcel-audience` there; a forward over a `(HopView parcel-crypto-form n h)` (the fit test, then `onward-make n h R`); each payload made at a pair computed at run time | loads and runs, exit 5. `(1024 8)` on `(2048 8)`: `entry parcel-tether frame 2404 heard tether-hop next 2`; `(256 3)` on `(1024 8)`: `entry parcel-radio frame 1380 heard radio-hop next 3`; `(256 3)` on `(2048 8)`: `frame 2404`, `radio-hop next 4`; `(2048 8)` on `(2048 8)`: `entry parcel-local frame 2404 heard local-hop next 3`; `(2048 8)` on `(1024 8)`: `pair`; the heard `(1024 8)` hop forwarded toward a `(1024 8)` link: `entry onward-tether`, its frame 1380 B heard at the next peer as `tether-hop next 5`; toward a `(256 3)` link `pair`, toward a `(2048 8)` link `entry onward-tether` |

Not re-run here: Q3, Q4 and Q5 measured the re-make at the link's pair and a pool
of 79200 B; §7 re-ran Q4 and Q5 at 79332 B and measured the ring's 2404 B slots on the landed pool crossings (Q8), and step 5's
measure-first check still runs W5 and B1 to B5 at it, over the reader's unlanded crossings, before their pins are written.
§2's other rows stand as measured.

**Names.** `ob-parcel-local`, `ob-parcel-tether`, `ob-parcel-radio`,
`ob-onward-local`, `ob-onward-tether`, `ob-onward-radio`, `heard-radio-hop`,
`heard-radio-destination`, `connection-closed-radio` and the field binder
`unsent-radio`: `git grep -w` over tracked `.chiral`, `.prog`, `.port`, `.sh`,
`.profile` and `.manifest` files on 2026-11-22 finds no site; no component is a
reserved word (`docs/arcs/parts/shrednet-SN41.md:270`). `radio` is the
`(256 3)` row's name in the wire bank's row table,
`docs/banks/wire.md:253`; no part is coined. The bare `ob-parcel` and
`ob-onward` retire; §4's M20, M21 and the design's mutants name them as the
arms of their kind.

**Rows SN-17 adds** to §4, each pinned whole at implement time:

- **N1** narrower parcels, over socketpairs: a `(1024 8)` and a `(256 3)`
  connection open on a stream link and a `(256 3)` one on a tether link; each
  put queues its row's `ob-parcel` arm; each frame written is 2404, 2404 and
  1380 B, its first 4 bytes `pack-u16 n` then `pack-u16 h` of the parcel's
  row; the peer's wake decodes each twice and queues `heard-tether-destination`
  or `heard-radio-destination` with the payload byte-equal; `connection-close`
  of a connection whose put is unwritten returns it in
  `connection-closed-tether` or `connection-closed-radio`.
- **N2** decode refusals counted: on a tether link a 1380 B frame whose field
  is poked to `(2048 8)` (`parcel-dec-wide`), and a narrower frame on a stream
  link with one padding byte set (`parcel-dec-pad`), each adds one to the
  link's `refused` and is never heard.
- **FW5** the narrower forward: a heard `(1024 8)` hop toward a stream link
  and a heard `(256 3)` hop toward a tether link each answer
  `hop-table-forward-queued`; the next due frames are 2404 and 1380 B naming
  the onward's row, and the next peer's `parcel-audience` reads the route's
  next slot at that row.
- **P8** no id issued twice: from a table holding links 1 and 2 and 65535, made by the makers from 1 and 65535, link 1's peer
  hangs up and the wake closes it; `node-link-stream` at `stream-origin-dial` then answers id 3;
  `connection-open` over a route whose first step is 1 answers
  `connection-open-no-link`, and `hop-table-forward` of a view naming 1
  answers `hop-table-forward-no-link`; link 65535's peer hangs up, the wake closes it, `node-link-stream` at `stream-origin-accept` answers 65536 and `connection-open` over a route whose first step is 65535 answers `connection-open-no-link` (§15; ⚑ *the makers at `slot` `true` and `false` until SN-75, §17*).
- W5 and B1 to B5 run at `(Pool 79332)`; B5's wrong header includes one
  naming 79200.

| # | edit | breaks | red set |
|---|---|---|---|
| M31 | open's fit test written as equality, `(and (=i n m) (=i h g))` | a narrower connection refused | N1 |
| M32 | the forward's fit test written as equality | a narrower onward refused and counted | FW5 |
| M33 | `node-link-hear` counts `parcel-dec-pair` in `refused` with no second decode | a narrower parcel never heard | N1, FW5 |
| M34 | `node-link-frame` encodes an entry at its row as the link's pair, `enc-parcel n h n h` | a narrower frame short; the peer refuses its length | N1, FW5 |
| M35 | a closed slot-range id issued again by the next maker | a stale route reaches a new link | P8 |
| M36 | `parcel-dec-wide` and `parcel-dec-pad` dropped uncounted | a refused frame leaves no count | N2 |

M31 to M36 are mutants of `hop-table.chiral` and `sock-link.chiral`; each
needle is fixed at implement time and checked once by the front end, as §3
step 5 requires. A full-width route reads the same under M31, M32 and M34,
so their reds are the narrower rows alone.

**Size.** Step 1 grows by about 60 lines (the six-arm sums, the forward's
third put, the hear's second decode, the close's third arm), Step 4 by about
40 and the judge by about 50.

**Prior art.** FD-26 §4 pins the dependent pair as the published form for a
value whose index is not known in advance, and Idris's `fromList`, which
computes the index from the value (`records/findings.md:369`); this loader
refuses a constructor naming an earlier field (`SN10`'s Q1), and over the
three rows a sum with an arm per row is exactly that pair, the retype
`fromList`'s move at a row known by comparison. FD-94 pins Tor's fixed cell
carrying a shorter message with a length field (`records/findings.md:3600`).
IPv6 sizes a packet once, at the source, to its path's smallest link (RFC
8200 §5, RFC 8201), unpinned and owed (`SN18` residue 7). Queries of
`records/findings.md` for `8201`, `Packet Too Big` and `path MTU` matched
nothing.

**Residue.**

1. `shrednet/SN12` (`E358`): met by its revisit SN-18 (`records/shrednet.md`).
   `onward-make`'s comment now *"re-makes an onward at its own row named as
   literals"* (E358 SPEC `:231`), and the design *"re-made at its own row's
   literals by `onward-make`, never at the link's pair"*
   (`docs/arcs/parts/shrednet-SN12.md:306`); face and body unchanged, `enc-onward`
   the link's pair first (E358 SPEC `:217`), as this SPEC's forms call them.
2. The session: the catalog and ledger rows for `E357`
   (`docs/elements/catalog.md`, `docs/elements/ledger.md:610`) and `SN13`'s
   `(Pool 79200)` take the amended size and rows.
3. `shrednet/SN18` (`E381`): `hop-route-pair` reads the arm pairs from design
   decision 2; `connection-open`'s fit test admits every pair it answers for a
   route whose first hop is the link.
4. The SPEC re-audit of 2026-11-22 read this amendment, §7.

## 7. SPEC re-audit, 2026-11-22: SN-17's amendment

Read at `ba2ebe84` against the `pack.py E357 --audit spec` bundle. The design's
cited ranges hold their lines through SN-17. Of the files this SPEC cites,
those changed since the audit at `ca639953` (`SN13`, `SN18`, the ledger, the
`E354` and `E358` SPECs, `records/author-calls.md`, `records/findings.md`)
were re-read at every cited line and hold; `lib/` and `tools/test/run-tests.sh`
are unchanged. `SN12`'s revisit SN-18 has landed, so §6 residue 1 is met.

**Measured.** On the promoted `bin/chirality-bin` (sha256 prefix `7aa1941e`)
through `tools/contain/contain.sh -m 1024`, over an overlay holding `E354`'s
Step 1 text and `E358`'s Step 1 text and re-make as extracted from their SPECs
at this commit, `E351`'s text, the `beat.chiral` stand-in and §2's probe
module, its pool at 79332 and its codec calls taking the link's pair first;
sources in `/tmp/claude-0/-workspace-chirality/74287982-7738-46f4-b880-89fe29afb9cc/scratchpad/e357-reaudit/`,
outside the tree. **Measured, unpinned.**

| # | form | result |
|---|---|---|
| Q4r | Q4 at `pool-create 79332`, `(Pool 79332)` in `BusHandles` and the close | runs, exit 5, peak 37 MB: bus link id 2; a `(2048 8)` view toward it queued and its frame byte-equal to `enc-onward 2048 8 2048 8` of the onward; sockets and buses closed. Its `(1024 8)` view answers the pair refusal under the probe module's pre-SN-17 forward; Q7 measured the amended forward |
| Q5r | Q5 at 79332: the stream link made at 65534, `node-link-bus` at 65535 | `node-link-refused` with the `PoolR`; the pool and `Fd` closed by the caller; exit 5, peak 37 MB |
| Q8 | the ring on the landed pool crossings: `pool-create 79332`; 64 frames of 2404 B, frame `j` written by `pool-write` at `2404 · (1 + j mod 32)` and the cursor `j + 1` stored after it at offset 0 (an 8 B `pool-write`, `pool-write-word` being unlanded); then by `pool-read` `c1`, `start = max(0, c1 - 31)`, frames `start` to `c1 - 1`, `c2`; the close's store of 0, `pool-close`, `fd-close` | exit 0, peak 21 MB: `79332 mod 2404` 0, the last slot ending at 79332; `c1` 64, `start` 33, 31 frames read whole (2404 B, first and last words `j`), `c2` 64 |
| Q8b | Q8 at `pool-create 79200` | exit 234 at slot 32's write, `nb-pool-write`'s bound check failing through `nb-arena-fail` (-22, `lib/lowering/tal/sys.chiral:1475`); 33 slots of 2404 B fit 79332 B and not 79200 |

The reader's crossings (`pool-map`, `pool-view-read`, `pool-view-read-word`,
`pool-write-word`, `fd-dup`) are unlanded, so the torn frame under M4 and
W5's bound under M28 stay with step 5's measure-first check.

**Fixes**, each in place with every line number held:

1. Step 1 imports `prelude/route`: `connection-open` takes a `(Route I64)`
   and calls `route-next` (`lib/prelude/route.chiral:21`, `:28`), and none of
   the codec modules imports it (`E379` SPEC §2 row B).
2. `syscall-custody/SC10` joins row T, step 0, X5 and §5's follow-on. X5's
   accepted form is a stream root under the stream column, which loads the
   codec; `E261` as built charges its six region externs as crossings, so the
   column admits no such program (`E379` SPEC §2 row C, R1 to R1c), and SN-12
   (`records/shrednet.md`) settled that no column gains them and the charge
   changes, the row that blocks X5 (`docs/arcs/syscall-custody-arc.md:185`).
3. M22 to M24 redden FW3 alone. Under SN-17 the forward's fit test refuses
   FW2's wider view before `onward-make` runs, so its `none` arm is reached
   only by FW3's open-built onward. M37 below takes FW2.
4. P3 returns a hung-up link's entries in the arm of the connection's row.
5. Step 1's check: Q3's `(1024 8)` view toward the stream link now queues
   (FW5), and Q5 runs at `(PoolR 79332)`.
6. Step 4 names Q5r beside Q5.
7. §6 cited the agent tier for the `(256 3)` row's name; the wire bank's row
   carries it alone.
8. §6's not-re-run paragraph names what this section measured.
9. §6 residue 1, met by SN-18, cites `E358` as it now reads.
10. §6 residue 4 and §5's follow-on name this re-audit.

| # | edit | breaks | red set |
|---|---|---|---|
| M37 | the forward's fit refusal answered without the count | `pair-refused` stays 0 on the wider view | FW2 |

M37 is a mutant of `hop-table.chiral`, its needle fixed at implement time and
checked once by the front end.

**Prior art.** The forks are SN-17's, and §6 states their pins: FD-26 §4
(`records/findings.md:369`) for the row sum as the dependent pair, FD-94
(`:3600`) for the fixed cell carrying a shorter message, and FD-219
(`:6393-6397`) for the ring's single-writer publication, which Q8's geometry
does not change. A re-query of `records/findings.md` for `8201`,
`Packet Too Big` and `path MTU` matched nothing, so RFC 8200 §5 and RFC 8201
stay owed.

**Verdict.** PASS, no author-tier flag. The build waits on row T.

## 8. Revisit SN-22, 2026-11-22: the connection's parts (`SN40`, `E394`)

⚑ This SPEC held the connection as link, source, onward ids and a token,
`Connection ((l CryptoForm) (n I64) (h I64))`, and left its other parts and
printed form to `SN40` (§1, §5). `SN40`'s audited design, minted `E394`
(`docs/arcs/parts/shrednet-SN40.md`: decision 1 at `:326`, decisions 4 and 5
at `:329-330`, the face at `:304-320`, residue 1 at `:410-419`), settled K1:
the connection gains the parts it lacks, each end and the socket held or
opaque as the opener knows them, and the skeleton is read from it. The
design's revisit SN-22 amends decision 26 and constraint 6
(`docs/arcs/parts/shrednet-SN7.md:395`, `:421-422`, and the ⚑ section at its
end). Shape B, the split, the table, the arms, the ring, the crossings and
every earlier row hold. What moved here, each in place with line counts held:
the frontmatter status, now `draft` for a re-audit; §1's revision list and
non-goals; §2 rows A, P and T and the constraints paragraph; Step 0's
anchors; Step 1's imports, `Connection`, result sums, `connection-open`,
`connection-hear`'s line and check; Step 4's fixture list and `l1-pair`;
Step 5's check; §5's unbuilt list, follow-on and related list.

**The forms.**

- `Connection ((l CryptoForm) (k CryptoForm) (s CryptoForm) (n I64) (h I64))`,
  `k` the party part and `s` the socket part (`SN40` decision 11, `:336`):
  `client` and `destination` `(SkeletonField l (Party k))`, `socket`
  `(SkeletonField l (Socket s))` and `protocol` `(Protocol l)`, between
  `onward` and `live`. No field names a constant (Q1a). `Party` and `Socket`
  are `E385`'s; `SkeletonField` and `Protocol` are `E394`'s.
- `connection-open`, once its checks pass: `socket` is
  `(sf-held (socket-of k d v))` when the destination is `(sf-held d)` and the
  service `(some v)`, else `sf-opaque`; `protocol` is `pr-stream` on
  `nl-stream`, `pr-tether` on `nl-tether` and `pr-pool-bus` on `nl-bus`, read
  from the arm the fit test already found. Its result is
  `(ConnectionOpenR l p B c k socket-crypto-form n h)`, `socket-of`'s
  codomain fixing `s`. The ends and the service are unrestricted, so no
  refusal arm hands them back. A caller naming no party passes `sf-opaque`,
  `sf-opaque` and `none`.
- `ConnectionPutR` carries the connection and takes `k` and `s`.
  `ConnectionCloseR` holds no connection, since close consumes it, and takes
  neither; `SN40`'s residue 1 lists it among the sums gaining `k` and `s`,
  and a parameter no field reads would be the one place this SPEC follows
  that list against its own types. `connection-close` is generic in `k` and
  `s`.
- `connection-skeleton-of`, `(-> (0 l CryptoForm) (0 k CryptoForm) (0 s CryptoForm) (w n I64) (w h I64) (1 c (Connection l k s n h)) (ConnectionSkeletonR l k s n h))`:
  one `case` naming every field (`SN40`'s position row for a dropped linear
  handle, `checker-core/CK32`), answering `connection-skeleton-read` of
  `(connection-skeleton client destination socket (sf-held (route-of link onward)) (sf-held protocol))`
  and the connection rebuilt from its fields, under expected types (row O).
  `SN40`'s P2 read `(route-of 3 (cons 5 (cons 7 nil)))` from link 3 and the
  refined onward `(5 7)`. It takes no table.
- `hop-table.chiral` imports `protocol/shrednet/mark` and
  `protocol/shrednet/skeleton`, never `skeleton-print`, so a connection
  program that never prints loads no surface module (`SN40` decision 9,
  `:334`).

**Probes owed, the measure-first step.** Not run by this revisit. Each runs
through `tools/contain/contain.sh` over an overlay holding `E341`'s kind,
`E385`'s Step 1 and Step 2 text, `E394`'s `skeleton.chiral` as its SPEC
writes it (`SN40`'s §5 face until that SPEC exists) and §2's probe module
with the forms above. Each expected reading is a prediction; any other stops
the run and returns to the session.

| # | form | expected |
|---|---|---|
| Q9 | `SN40`'s P2 at the `SkeletonField` form: the four fields in `Connection`, a connection opened, read by `connection-skeleton-of`, then put and closed | loads and runs: the refined onward `(5 7)` passes into `(Route I64)`'s rest as P2 read it, the route reads `(route-of <link> (cons 5 (cons 7 nil)))`, and the connection handed back puts and closes (SK1); a linear-binder refusal at the rebuild stops the run |
| Q9b | Q9 with the destination party placed at the connection's socket field | `load: type mismatch` (`SN40` P2b), its twin exiting 42 (X6) |
| Q10 | `connection-open` over a table holding a stream, a tether and a bus link, at each combination of a held or opaque destination and a present or absent service | the socket held in the one combination, its mark equal to `socket-of` computed directly and differing from the client's; each protocol its arm's; the opened arm loads at `s` = `socket-crypto-form` (SK2, SK3) |
| Q11 | `l5-stream`'s accepted form with `hop-table.chiral` importing `mark` and `skeleton`, under `SN13`'s stream column; its refused twin | until `syscall-custody/SC10` lands, refused naming a codec region extern alone, as `E379`'s R1 (`seal-arr`), never a def of `mark` or `skeleton`; with R1c's six added to the column it compiles and runs, so the two modules add no crossing (P4 measured them alone under an empty port set); after `SC10`, the column as declared compiles (X5); the twin refused naming a pool crossing |
| Q12 | the form `E379` and `E391` call: `sf-opaque`, `sf-opaque`, `none` | opens; the skeleton holds the ends and the socket opaque, the route and the protocol held (SK4) |

**Names.** `connection-skeleton-of`, `ConnectionSkeletonR`,
`connection-skeleton-read` and the fixture stem `l6-parts`: `git grep -w`
over tracked `.chiral`, `.prog`, `.port`, `.sh`, `.profile` and `.manifest`
files at `bfe1ff2c` finds no site. The field binders `client`,
`destination`, `socket` and `protocol` make no global; `socket` loads beside
`E385`'s constructor (`SN40` P1). No part is coined.

**Rows SN-22 adds** to §4, each pinned whole at implement time:

- **SK1** the route: a connection opened over a stream link with onward
  `(5 7)` reads `(sf-held (route-of <link> (cons 5 (cons 7 nil))))`; the
  connection handed back puts and closes as P2 and P3 read.
- **SK2** the protocol: connections on a stream, a tether and a bus link read
  `(sf-held pr-stream)`, `(sf-held pr-tether)`, `(sf-held pr-pool-bus)`, the
  bus link made by `node-link-bus` in a pure-subject table at P6's type
  started at 1, its `PoolR` from `pool-create 79332` (P6's table refuses it).
- **SK3** the socket: a held destination and service `canvas` read
  `(sf-held …)` whose mark equals `socket-of` of the two computed directly
  and differs from `socket-of` of the client over `canvas`; a held
  destination with `none`, and an opaque destination with `(some canvas)`,
  each read `sf-opaque`.
- **SK4** the ends: a held client with an opaque destination, and the
  reverse, read back as passed; Q12's form reads both ends and the socket
  opaque, the route and the protocol held.
- **X6** `l6-parts`, Q9b's form, `SN40`'s K1 (P2b) at the connection, refused
  `load: type mismatch`; its twin exits 42; it rests on the kernel and carries
  no mutant. `SN40`'s K2, a part at another index, is not this fixture's (residue 2).

Every subject that opens a connection passes the three new arguments
(`sf-opaque`, `sf-opaque`, `none` where its row names no party), and
`l1-pair` and `l2-drop` name `(Connection l k s n h)`.

| # | edit | breaks | red set |
|---|---|---|---|
| M38 | `connection-open` builds the socket from the client | the socket names the wrong end | SK3 |
| M39 | the protocol fixed at `pr-stream` | a tether or bus connection reads stream | SK2 |
| M40 | `connection-skeleton-of`'s route from the link alone, onward `nil` | the route loses its steps | SK1 |
| M41 | a `none` service read as the empty one, `socket-of` over `""` | an opaque socket reads held | SK3 |
| M42 | `connection-skeleton-of` answers the socket `sf-opaque` always | a held socket hidden | SK3 |
| M43 | `connection-open` stores the destination at `client` and the client at `destination` | the ends swap | SK4 |

M38 to M43 are mutants of `hop-table.chiral`, each needle fixed at implement
time and checked once by the front end.

**Size.** Step 1 grows by about 35 lines (four fields, the socket and the
protocol at open, `connection-skeleton-of` and its sum), Step 4 by about 40
(the SK rows in the pure subject, `l6-parts` and its twin), the judge by
about 40.

**Prior art.** `SN40`'s, unchanged: FD-118 (`records/findings.md:4087`,
`:4091`) for the socket as the mark of (party, service). RFC 9293's socket
pair, the record a TCP connection holds its ends in, stays owed; queries of
`records/findings.md` for `control block`, `getpeername` and `RFC 9293`
matched nothing.

**Residue.**

1. `SN40`'s residue 6, the new arguments at `E379`'s and `E391`'s call sites,
   is theirs; the design's ⚑ section at its end lists each site.
2. `E394`'s SPEC: `SN40`'s K2 names `E357`'s `Connection`, which lands after `E394` (`SN40` decision 14). X6 is K1's form, a kind at the wrong field;
   K2, a part at another index, is refused only until `checker-core/CK64` unfolds an index constant (E341 SPEC `:42`, `:384-385`), and its home is the session's to place.
3. The session: `E357`'s catalog row names the connection's fields as
   amended; its ledger row (`docs/elements/ledger.md:610`) names no field and
   was left. The catalog row's `connection-put` still reads *"re-make at the
   arm's pair"*, SN-17's residue 2, not this trigger's.
4. A `pipeline-audit` SPEC re-audit of this amendment: §9.

## 9. SPEC re-audit, 2026-11-22: SN-22's amendment

Read at `9cfe2db8` against the `pack.py E357 --audit spec` bundle, text only:
builds and probes are on hold, so nothing was run and no row moved to measured.
`SN40`'s cited lines (`:304-320`, `:326`, `:329-330`, `:334`, `:336`,
`:410-419`) and `SN7`'s (`:328-330`, `:337-342`, `:395`, `:421-422`) say what
§8 says; `SN7`'s ⚑ section settles `ConnectionCloseR` taking neither `k` nor
`s`, so §8 follows its design there and re-decides nothing. `E385`'s SPEC is
`audited` and defines `socket-crypto-form` in `mark.chiral` (its `:191`), with
no `extern` (`:143`); `E394` has no SPEC yet, as row T says.
`route-of` is `prelude/route`'s constructor, `(first S) (rest (List S))`
(`lib/prelude/route.chiral:21-22`). The names of §8 have no site in tracked
`.chiral`, `.prog`, `.port`, `.sh`, `.profile` or `.manifest` files at
`9cfe2db8`. §6 and §7's fixes hold: the `prelude/route` import, `SC10` in
row T, step 0, X5 and §5, M22 to M24 on FW3 with M37 on FW2, P3's arm of the
connection's row, Step 1's check and Step 4's Q5r, the wire bank's `radio`
(`docs/banks/wire.md:253`), and the lines `SN40` cites into this SPEC
(`:190`, `:195`, `:196`, `:471`, `:474`) still carry their claims.

**Fixes**, each in place with every line number held:

1. Q11's expected reading. The stream column loads the codec, so until
   `syscall-custody/SC10` lands it refuses naming a codec region extern, as
   `E379`'s R1; what Q11 shows today is that refusal naming nothing of `mark`
   or `skeleton`, and the form compiling with R1c's six added.
2. Q9, Q9b, Q10 and Q12 name the row each one's reading feeds and, for Q9,
   the reading that stops the run.
3. SK2's bus link: P6's table, started at 65534, refuses `node-link-bus`; the
   row makes its bus link in a table at P6's type started at 1.
4. X6 is `SN40`'s K1 (P2b) at the connection, a kind at the wrong field, and
   rests on the kernel with no mutant, as X1 to X4.
5. Residue 2: X6 does not hold `SN40`'s K2, a part at another index. While
   `checker-core/CK64` is unbuilt two distinct index constants are distinct
   types, so K2 refuses today and loads once `CK64` unfolds them (E341 SPEC
   `:42`, `:384-385`).
6. Step 0 confirms `E385`'s Phase 174 and `E394`'s phase line beside their
   modules.
7. §8 residue 4 and §5's follow-on name this re-audit.

**Probes owed**, run at the measure-first step through
`tools/contain/contain.sh` before Step 1's other checks. Each stops the run on
any other reading:

| # | must show | gates |
|---|---|---|
| Q9 | the `SkeletonField` connection loads; `connection-skeleton-of` rebuilds it with `live` linear and every field named; a refined onward enters `(Route I64)` | SK1, `connection-skeleton-of`'s form |
| Q9b | a destination party at the socket field is `load: type mismatch`, its twin 42 | X6 |
| Q10 | the socket held only for a held destination with `(some v)`, equal to `socket-of k d v` and differing from the client's; the protocol each arm's; the opened arm at `socket-crypto-form` | SK2, SK3, M38, M39, M41 |
| Q11 | `mark` and `skeleton` add no crossing to the stream column; the pool twin refused | X5's accepted form, C2 |
| Q12 | `sf-opaque`, `sf-opaque`, `none` opens and reads both ends and the socket opaque | SK4, `E379`'s and `E391`'s call form |

**Prior art.** §8's: FD-118 (`records/findings.md:4087`, `:4091`) for the
socket as a mark of (party, service). RFC 9293's socket pair stays owed. No
new fork arose here.

**For the session.** `SN7`'s ⚑ residue 2 reads X6 as K2's connection form;
it is K1's. K2 at the connection has no home: `E394`'s SPEC lands before
`E357`, and its refusal holds only until `CK64`.

**Verdict.** PASS, audited with Q9 to Q12 owed, no author-tier flag. The build
waits on row T and on those probes.

## 10. Revisit SN-23, 2026-11-22: a source per inbound link (`SN9` decision 6)

⚑ This SPEC put every forwarded onward under source 0 (§2 rows D and F,
Step 1's `HopTable` and `hop-table-forward`). `SN9` decision 6 gives each
source its depth, a source being a local connection or an inbound link
forwarding through this one (`docs/arcs/parts/shrednet-SN9.md:309`), served
round robin by decision 7 (`:310`). Under one source a neighbour on a 4 ms
stream forwarding toward a 64 ms tether held source 0 at depth 16, and every
other inbound link's forward toward that tether answered
`hop-table-forward-full`. `SN19`'s design audit found it
(`docs/arcs/parts/shrednet-SN19.md:259`, residue 4 at `:339-344`, its probe
P8 at `:321-323`). The design's revisit SN-23 settles it in its ⚑ section at
its end (`docs/arcs/parts/shrednet-SN7.md:853-934`) and amends `:350`,
`:354`, `:359`, `:390`, `:479`, `:521`, `:523` and `:532` in place. Shape B,
`OutboxParcel` and its six arms, the walk, every refusal at load and every
earlier row hold. What moved here, in place with line counts held: the
frontmatter status, now `draft` for a re-audit; §1 `:51`; §2 rows D and F
(`:93`, `:95`); Step 1's `HopTable` (`:191`) and `hop-table-forward`
(`:199`); Step 2's hung-up close (`:214`); §4's FW4 (`:362-364`), W4
(`:380`) and M21 (`:434`); §5's follow-on (`:484`).

**The forms.**

- `hop-table-forward` takes `(inbound I64)` after `(w n I64) (w h I64)` and
  before the view: the id of the link the view was heard on, the `link` of
  the `Heard` hop arm it came from. The walk finds `inbound` live and the
  link `hop-view-next` names; an `inbound` naming no live link answers
  `hop-table-forward-no-link` with the view, its count nowhere, as an absent
  next link answers now. The put is `outbox-put` at source `(- 0 inbound)`.
  Link ids are 1 or above (1 to 65534, then 65535 up, §15) and `next-source` counts up from 1, so a forward's
  source is below 0 and a connection's is 1 or above; source 0 is no one's.
  No map from inbound link to source is kept: `E347`'s sources are `E27` map
  keys under `i64-cmp`, any `I64` (E347 SPEC `:48`, `:64`).
- The per-source bound is unchanged: `outbox-put` refuses at the plan's
  depth per source, 16 canonical, or the link's room, 256 (E347 SPEC
  `:140-143`), for a forwarding source as for a connection. `full` from a
  forward now names that inbound link's share of one next link, or the room.
- The hung-up close in `hop-table-wake`: after the closed link's own outbox
  is drained, `outbox-drain` of `(- 0 id)` on each remaining link's outbox,
  `nl-bus` arms included, every entry discarded and counted in the table's
  `dropped`. A frame a remaining link already built from such an entry is
  written at its beat: an `ob-onward` arm carries no source, and that parcel
  is sent, not lost (design SN-23 item 4).
- Every subject call of `hop-table-forward`, Q3's sequence in Step 1's check
  (`:202`) and FW1 to FW5 included, passes an `inbound` naming a live link
  other than the next one, so M19's put on the arriving link stays visible.

**Names.** `inbound` is a binder and makes no global; `git grep -w inbound`
over tracked `.chiral` files finds one comment
(`lib/lowering/tal/sys-linkage.chiral:12`) and no binding. It is no reserved
word (`docs/arcs/parts/shrednet-SN41.md:270`). FW6 and M44 to M47 are this
SPEC's next free labels. No part is coined.

**Rows SN-23 adds** to §4, each pinned whole at implement time:

- **FW6** the outbound queue, `SN19`'s P8, over socketpairs at the canonical
  plans: stream links 1 and 2 and tether link 3. Seventeen `(1024 8)` views
  with `inbound` 1 toward link 3: sixteen `hop-table-forward-queued`, the
  seventeenth `hop-table-forward-full` with the view byte-equal. One
  `(1024 8)` view with `inbound` 2 toward link 3: queued; link 3's held count
  17. Wakes at link 3's due beats until its peer has read two frames that are
  not idle: the first carries `enc-onward` of inbound 1's first view, the
  second inbound 2's (`SN9` decision 7's turn). Link 1's peer closes; a wake
  at an instant where link 3 is not due closes link 1, and the table's
  `dropped` rises by exactly link 3's held count read before that wake, after
  which link 3 holds none. A view with `inbound` 1, then one with `inbound`
  0, toward link 3 each answer `hop-table-forward-no-link`, link 3 still
  holding none.

| # | edit | breaks | red set |
|---|---|---|---|
| M44 | the forward puts under source 0 | one inbound link at depth refuses every other's forward toward its next link | FW6 |
| M45 | the hung-up close skips the other links' drain of `(- 0 id)` | a closed link's forwards stay queued | FW6 |
| M46 | the other links' drained forwards discarded uncounted | the table's `dropped` stays | FW6 |
| M47 | the forward skips the live test of `inbound` | a closed link's heard entry remakes its source | FW6 |

M44 to M47 are mutants of `hop-table.chiral` and `sock-link.chiral`; each
needle is fixed at implement time and checked once by the front end, as §3
step 5 requires. M21 now reads the forward putting under `inbound` itself:
with FW4's `inbound` equal to a connection's source, its close returns or
counts the forwarded entry.

**Probes owed, the measure-first step.** Not run by this revisit: builds and
probes are on hold on this VM. Each runs through `tools/contain/contain.sh`
over the overlay §8 names. Any other reading stops the run.

| # | form | expected |
|---|---|---|
| Q13 | `hop-table-forward` with `(inbound I64)`, the walk finding both links, `outbox-put` at `(- 0 inbound)`, over Q3's driver with stream links 1 and 2 and tether link 3 | loads; sixteen queued from `inbound` 1 and the seventeenth full, `inbound` 2's queued; `beat-fill` on link 3 answers inbound 1's then inbound 2's onward; `outbox-drain` of `-1` answers the rest oldest first, so `E347`'s map and ring take negative keys (FW6, M44, M47) |
| Q14 | the hung-up close draining `(- 0 id)` from each remaining arm inside the vector's walk, every entry counted into `dropped` | loads under the linear vector's walk with row O's one-field result sums, the closed link leaving the vector and every remaining arm rebuilt (FW6, W4, M45, M46) |

`SN19`'s P8 is FW6 run on the built module.

**Size.** Step 1 grows by about 20 lines (the argument, the live test in the
walk, the source), Step 2 by about 25 (the drain over the remaining arms),
Step 4 by about 40 and the judge by about 40.

**Prior art.** `SN9` decision 7's DRR per flow (`WPDRFC8290:409`, FD-94 at
`records/findings.md:3614`) and its starvation guard (`WPDRFC8290:567-571`);
a flow here is an inbound link. Tor's relay scheduling of circuits onto a
channel stays owed, unpinned; queries of `records/findings.md` for
`circuitmux`, `EWMA` and `per-circuit` matched nothing on scheduling,
`EWMA` hitting only `newMArray` (`records/findings.md:4632`).

**Residue.**

1. `SN19` (`E397`): `forwarding-heard` passes the hop arm's `link` as
   `inbound`; its position row at `shrednet-SN19.md:259` and decision 12's
   sentence on source 0 (`:236`) retire when this lands. Its SPEC owns
   counting `hop-table-forward-full` and `-no-link` per inbound link.
2. The session: `E357`'s catalog row (`docs/elements/catalog.md:788`) and
   ledger row (`docs/elements/ledger.md:610`) still read *"the forwarder
   source"*; the design's `:521` and `:523` carry the amended wording.
3. A `pipeline-audit` SPEC re-audit of this amendment, Q13 and Q14 owed: §12.

## 11. Revisit SN-27, 2026-11-22: a link read through one query, and the table's parameters (`E397`, `SN18`)

⚑ This SPEC exported no query of a link: `hop-table.chiral`'s faces were the
makers, the connection's five defs, `hop-table-forward` and the wake's pure
parts (Step 1, `:193-200`), so a module outside the three that needed a link's
arm or plan cased `hop-table`. `E397`'s SPEC audit
(`docs/elements/specs/E397-forwarding-heard-hop-sent-on-SPEC.md:72`,
`:429-437`, `:478-481`) found `forwarding.chiral`'s one walk naming every
`HopTable` field for the share's inputs and the bus test, so `E381`'s four
fields and `SN20`'s pending `summaries` would each edit that element's file
after it lands. ⚑ This SPEC typed the table `((l) (p) (B))` (`:191`), and
`SN18`'s re-audit binds `r`, `v`, `k` and `g` on it for `E381`'s fields
(`docs/arcs/parts/shrednet-SN18.md:308`, `:313-318`, §9 residue 1), so
`E381`'s build would re-type every def naming the table. The design's revisit
SN-27 adds decisions 30 and 31 in its ⚑ section at its end. Shape B, the
fields, row O's walks, every refusal and every earlier row hold. What moved
here, in place with line counts held: §1 `:51`; §2 rows P and U (`:105`,
`:110`); Step 1's `HopTable` (`:191`), result sums (`:192`), `node-link-bus`'s
`PoolR` binder, now `q` (`:194`), and `hop-table-link` (`:198`); §5's
follow-on (`:484`).

**The forms.**

- `hop-table-link`, `(-> (0 B (type 0)) (0 r CryptoForm) (0 v CryptoForm) (0 k CryptoForm) (0 g CryptoForm) (id I64) (1 t (HopTable node-link-crypto-form parcel-crypto-form B r v k g)) (HopTableLinkR node-link-crypto-form parcel-crypto-form B r v k g))`:
  the vector's walk finds the link whose `id` is the argument; `nl-stream`
  answers `hop-table-link-stream`, `nl-tether` `hop-table-link-tether`,
  `nl-bus` `hop-table-link-bus`, each with that link's `plan` as stored; no
  such link, `id` 0 or below or one the wake closed, answers
  `hop-table-link-none`. The table is rebuilt under its expected type on every
  arm, `links` in its order, every other field as it was. It reads no wire
  state and no count.
- `HopTableLinkR`'s fields are fixed: a case binds every field, so an added
  field breaks every consumer as a table field would. A consumer needing more
  of a link takes a new query in `hop-table.chiral`.
- The parameters: every def over the table in the three modules is generic in
  `(0 r CryptoForm) (0 v CryptoForm) (0 k CryptoForm) (0 g CryptoForm)` beside
  `B`, `node-link-bus`, the step at `Unit` and the bus defs included, and
  instantiates none. A sum carrying a connection beside the table
  (`ConnectionOpenR`, `ConnectionPutR`) binds the connection's party part as
  the table's `k`, giving `((l) (p) (B) (r) (v) (k) (g) (c) (s) (n) (h))` for
  `ConnectionOpenR`. A value binder spelled as a type parameter of its def, `r`, `v`, `k`, `g`, `c` or `s`,
  `connection-open`'s service `v` and an arm's `Sock` binder `s` in a def generic in `s` among them, takes another
  name at implement time.
- The boundary: no module under `lib/protocol/shrednet/` outside
  `hop-table.chiral`, `sock-link.chiral` and `pool-bus.chiral` names the
  constructor `hop-table`. The two crossing modules case the table for the
  wake, the step, the close and the bus step (Steps 2 and 3).

**Names.** `hop-table-link`, `HopTableLinkR`, `hop-table-link-stream`,
`hop-table-link-tether`, `hop-table-link-bus`, `hop-table-link-none` and the
stem `hts-case`: `git grep -w` over tracked `.chiral`, `.prog`, `.port`,
`.sh`, `.profile` and `.manifest` files at `bcc9521c` finds no site, and
`grep -rw` of the untracked tree under `lib/`, `prog/`, `tools/`, `docs/`,
`records/`, `.planning/` none. No component is a reserved component word and
no whole name a reserved bare word (`docs/arcs/parts/shrednet-SN41.md:270`);
`link` is a component here, failing only as a whole name. The arm words are
`NodeLink`'s, the stem `HopTable`'s. P9, C3, M48 to M50, Q15 and Q16 are this
SPEC's next free labels. No part is coined.

**Rows SN-27 adds** to §4, each pinned whole at implement time:

- **P9** the query, in the pure subject, from a table at
  `(BusHandlesVec node-link-crypto-form)` started at 1, as SK2's: stream link 1
  under `node-link-plan-local`, tether link 2 under `node-link-plan-tether`,
  bus link 3 under `(node-link-plan (beat-fixed 10) 16 256 8 0)`, its `PoolR`
  from `pool-create 79332`. `hop-table-link` of 1, 2 and 3 answers the stream,
  tether and bus arm, each plan's five fields equal to the plan its link was
  made with; of 4 and of 0, `hop-table-link-none`. The table handed back:
  `node-link-stream` next answers id 4, and a `(1024 8)` view with `inbound` 1
  toward link 2 answers `hop-table-forward-queued`. On P8's table, in the subject running P8's wake, after the
  wake closes link 1, `hop-table-link` of 1 answers `hop-table-link-none`.
- **C3** census over every `.chiral` under `lib/protocol/shrednet/`, each
  passed as a `source` line by the front end: the token `hop-table`, whole, as a constructor or a case arm (an import path such as `protocol/shrednet/hop-table` is one token and never counts),
  occurs in `hop-table.chiral`, `sock-link.chiral` and `pool-bus.chiral` and
  in no other file.

| # | edit | breaks | red set |
|---|---|---|---|
| M48 | `hop-table-link` answers an `nl-bus` arm as `hop-table-link-stream` | a forwarder's bus test misses its bus link | P9 |
| M49 | `hop-table-link` answers the vector's first link whatever its id | link 1 reads bus link 3's plan | P9 |
| M50 | a scratch `lib/protocol/shrednet/hts-case.chiral` casing `hop-table` added to the mutant's `lib/` (source only) | a fourth module couples to the table's fields | C3 |

M48 and M49 are mutants of `hop-table.chiral`, each needle fixed at implement
time and checked once by the front end, as §3 step 5 requires; M50 adds a file,
and the front end checks it absent from the base and present in the mutant's
`lib/`.

**Probes owed, the measure-first step.** Not run: builds and probes are on
hold on this VM. Each runs through `tools/contain/contain.sh` over the overlay
§8 names. Any other reading stops the run.

| # | form | expected |
|---|---|---|
| Q15 | `hop-table-link` at `B` = `Unit` and at `(BusHandlesVec node-link-crypto-form)`, its walk a one-field result sum per step; a def in a second module casing each of the four arms, reading the plan, handing the table on | loads; P9's readings; the second module names no `hop-table` (P9, C3, M48, M49) |
| Q16 | Q3's module with `HopTable` at seven parameters, `r v k g` named by no field, every def generic in them, the forward and a close at `Unit` | loads and runs as Q3, exit 5; a constructor of the table built under its expected type at each of the seven (row O), its root instantiating `v` and `k` at `mark-crypto-form` and `party-crypto-form` and `r` and `g` at its own constants (row Q) |

**Size.** Step 1 grows by about 30 lines (the sum, the query and its walk, the
four parameters on each signature), Step 4 by about 25 (P9, the C3 source
list), the judge by about 30.

**Prior art.** `E358`'s views, read only through their own module's queries,
are the tree's precedent (design decision 21's basis;
`docs/arcs/parts/shrednet-SN12.md:263`). Parnas's information hiding and an
abstract type whose constructors a module does not export stay unpinned and
owed; queries of `records/findings.md` for `abstract data`,
`smart constructor`, `information hiding`, `Parnas`, `accessor` and
`opaque type` matched nothing.

**Residue.**

1. `E397`: §2 row F's walk is replaced by `hop-table-link` of the hop arm's
   `link`, `hop-table-link-none` the `no-link` drop, `hop-table-link-bus` the
   bus drop, a stream or tether arm `forwarding-share` of its plan; P2's
   field-binder form and row F's and row P's reason to build steps 2 to 4
   after `E381` retire, W1 still after `E391`; every type naming the table
   gains `r v k g`. Under C3 its module as audited reds Phase 159. Its SPEC's
   revisit, not this run's.
2. `E381`: its fields join `HopTable` at the parameters declared here;
   `hop-table-link`'s walk and every case in the three modules gain their
   binders in its build, and no other element's file moves. `SN20`'s
   `summaries`, once ruled, the same.
3. `E379` and `E391`: every type naming the table, `E379`'s rows at
   `(HopTable node-link-crypto-form parcel-crypto-form B)` among them
   (`docs/elements/specs/E379-shrednet-protocols-four-profile-forms-SPEC.md:71`),
   gains `r v k g` in their SPECs' text before their builds.
4. The session: the direction read literally, every case of the table in
   `hop-table.chiral` alone, reaches this element's two crossing modules; held
   there it moves the wake's and the bus step's handling of the table into the
   `(cat A)` module, a change to design decision 24 beyond this trigger.
5. The catalog and ledger rows name `hop-table-link` and the parameters.
6. A `pipeline-audit` SPEC re-audit of this amendment, Q15 and Q16 owed: §12.

## 12. SPEC re-audit, 2026-11-22: SN-23's and SN-27's amendments

Read at `acc354b9` against the `pack.py E357 --audit spec` bundle, text only:
builds and probes are on hold, so nothing was run and no row moved to
measured. `SN7`'s decisions 28 to 31 (`docs/arcs/parts/shrednet-SN7.md:661-662`,
`:957-958`), its face (`:308-364`) and the ⚑ sections SN-23 and SN-27
(`:853-934`, `:936-999`) say what §10 and §11 say. `SN9` decision 6
(`docs/arcs/parts/shrednet-SN9.md:309`) gives each inbound link its own
source and decision 7 (`:310`) serves them in turn; `E347`'s ring pushes a
source on its back at its first parcel and `beat-fill` pops the front
(E347 SPEC `:140-149`), so FW6's order, inbound 1 then inbound 2, follows,
and its depth 16 and room 256 (`:162`) are the plan's (`:185` here). `SN9`
decision 17 (`:320`) holds at the closed link and at every other link's
drain of `(- 0 id)`; a remaining link's frame already built from such an
entry is written, SN-23 item 4's reading, since an `ob-onward` arm carries no
source. `SN18`'s re-audit (`docs/arcs/parts/shrednet-SN18.md:664-749`)
settles two indices, `v` the mark part and `k` the party part, and puts its
four fields (`:308-312`) and its router in `hop-table.chiral` (`:291`), so
C3's boundary holds them and `hop-table-link`'s answer, the arm and the plan,
carries none of them. §6 to §9's fixes hold at their lines: the
`prelude/route` import, `SC10` in row T, step 0 and X5, M22 to M24 on FW3
with M37 on FW2, P3's arm of the connection's row, Step 4's Q5r, Q11's
reading, SK2's table started at 1, X6 as K1, and Step 0's Phase 174. The
names of §10 and §11 have no site in tracked `.chiral`, `.prog`, `.port`,
`.sh`, `.profile` or `.manifest` files at `acc354b9`.

**Fixes**, each in place with every line number held:

1. §1 names the design's decisions 28 to 31, not 28 and 29.
2. Row Q: the subjects instantiate `v` and `k` at `mark-crypto-form` and
   `party-crypto-form`; `r` and `g`, which no module defines before `E381`
   and `SN25`, at a constant each root names under `tools/test/samples/`,
   `E347`'s form (E347 SPEC `:72`); Step 4 admits those two.
3. Row U names the seven-parameter form unmeasured, Q16 owed.
4. The constraints paragraph carries the forward's `(- 0 inbound)`, `r v k g`
   after `B`, and `hop-table-link`.
5. Step 1's header names decisions 24 to 26 and 28 to 31.
6. `HopTable`'s declaration in Step 1 carries all seven parameters; it read
   three, with the seven in a later clause.
7. Every def over the table, and not every def in the three modules, is
   generic in `r v k g` (decision 31).
8. The result sums' parameter lists carry `r v k g` after `B`;
   `ConnectionOpenR` bound `k` twice beside them, and now takes the table's
   `k` as the connection's party part, as §11 spells it.
9. The makers, `connection-open`, `hop-table-forward`, the pure wake parts,
   `hop-table-wake`, `hop-table-step`, `hop-table-close` and the bus defs
   name `r v k g`; `node-link-bus`, the step and the bus defs spelled the
   table at three parameters.
10. Step 1's and Step 5's checks run Q13 to Q16 beside Q9 to Q12.
11. §11 cited `SN18` `:307`, a `Way` arm; the parameters are bound at `:308`.
12. §11's binder rule covers every type parameter of the def, `s` beside a
    `Sock` binder and `c` among them.
13. P9's last reading runs where P8's wake runs.
14. Q16's root instantiates the parameters as row Q says.
15. §5's related list names `E381` and `E397`; §5's follow-on, §10 residue 3
    and §11 residue 6 name this re-audit.

**Probes owed**, run at the measure-first step through
`tools/contain/contain.sh` before Step 1's other checks. Each stops the run on
any other reading:

| # | must show | gates |
|---|---|---|
| Q13 | the forward with `(inbound I64)` loads; `outbox-put` at `(- 0 inbound)` holds sixteen per inbound link and refuses the seventeenth; `beat-fill` serves inbound 1 then inbound 2; `outbox-drain` of a negative source answers its entries oldest first | FW6, M44, M47 |
| Q14 | the hung-up close drains `(- 0 id)` from every remaining arm inside the vector's walk, each entry counted into `dropped`, the closed link leaving the vector | FW6, W4, M45, M46 |
| Q15 | `hop-table-link` loads at `Unit` and at a bus vector; a second module cases its four arms with no `hop-table` named | P9, C3, M48, M49 |
| Q16 | `HopTable` at seven parameters, four named by no field, loads and runs Q3's sequence; each constructor of the table built under its expected type | row U, every signature of Step 1 to 3 |

**Prior art.** §10's and §11's: `SN9` decision 7's DRR per flow
(`WPDRFC8290:409`, FD-94 at `records/findings.md:3614`) for the source per
inbound link; `E358`'s views read through their own module's queries for
`hop-table-link`. Tor's circuit scheduling, Parnas's information hiding and
an abstract type whose constructors a module does not export stay owed. No
new fork arose here.

**For the session.** `SN7`'s ⚑ SN-27 section cites `shrednet-SN18.md:307`
(`:947`), a `Way` arm; the parameters are bound at `:308`.

**Verdict.** PASS, audited with Q13 to Q16 owed beside Q9 to Q12, no
author-tier flag. The build waits on row T and on those probes.

## 13. Revisit SN-31, 2026-11-22: the bus pair both ways, and a stream link between its two programs (`SN5`)

⚑ The bus pair's rows read one direction: B1 a frame written by one member
and heard by the other, B2 to B5 the reader's lapping, window, close and join,
the subjects `ht-bus-writer` and `ht-bus-reader` (`:240`, `:381-390`).
`shrednet/SN5`'s closure (`docs/arcs/parts/shrednet-SN5.md` §5 question 5 at
`:193`, its audit §7 at `:224-333`, commit `74c21b13`) found requirement 1
asks an exchange (`docs/arcs/shrednet-arc.md:138-141`) and handed this SPEC a
reverse row, with question 6 (`:194`): whether a stream parcel crosses two
processes before `E379` lands. The design's revisit SN-31 settles both in
decisions 32 and 33 in its ⚑ section at its end. Shape B, every def of the
three modules, every earlier row and every mutant pin hold. What moved here,
in place with line counts held: the frontmatter status, now `draft` for a
re-audit; §1 `:51`; Step 4's bus pair `:255`; Step 5's check `:297`; B1
`:381`; §5's follow-on `:484`.

**The join is mutual already.** A view enters a table only as `bus-offer`'s
`pv-pending` (`:187`, `:232`), and `bus-offer` sends the offering member's own
copy, `fd-dup` of its bus link's kept `Fd`, over the join `Sock`; that
`pv-pending` turns live when the same `Sock` reads ready and `pool-bus-step`
takes the peer's copy by `sock-recv-fd` and maps it by `pool-map` (`:231`;
design decision 18). So each member of the pair holds a bus link over a
`(Pool 79332)` it created, its one writer (`E349` SPEC `:20-21`), and a view
of the other's mapped `PROT_READ` `MAP_SHARED` (`:24`): the reader's pool is
already mapped read-only by the writer. Each side sends one copy and receives
one over one connected `Sock`; `E199` closes the sender's copy on `sfd-ok`
(its SPEC `:31`), and `sock-recv-fd` answers the received `Fd` on `rfd-r`
(`E339` SPEC `:514-523`). What B1 to B5 lack is a reading of the reader's
frames at the writer. No crossing, def, field or name is added.

**Rows SN-31 adds** to §4, each pinned whole at implement time:

- **B6** the reverse, in the bus pair's run after B1's frame is heard and
  before B2: the reader opens a connection whose route is its own bus link
  alone and puts a `(2048 8)` payload whose pattern differs from every frame
  the writer puts; its `pool-bus-step` writes the parcel into the reader's own
  pool at a due beat. The writer keeps its own bus link's outbox holding a
  parcel from the beat that writes B1's frame through the window, so every frame it writes there is not idle, and
  hears the reader's parcel within 64 of its own beats after that beat, in its `pool-bus-step`,
  as `heard-local-destination` with `link` its bus link's id and `peer` its
  view of the reader's pool, the payload's bytes printed whole and equal to
  the reader's pattern. With B1's line at the reader, one run carries a frame
  each way, each compared byte for byte with the pattern the other put, by no
  hash (`SN5` question 7's point, `shrednet-SN5.md:195`).
- **B7** a stream link between the same two programs, made after W5's count is
  read, since W5 holds the bus link alone, and after B2 and B3, before B4's
  close: once the reader's view of the writer's pool is live and before B1, the reader opens
  a second connection to the writer's listening address by `sock-connect` and holds it unread, the connection waiting in the listener's backlog of 128 (`lib/lowering/tal/sys.chiral:1328`),
  and the writer, its first `sock-accept` already returned for the join, takes
  it after B3 by a second `sock-accept` (`E338`), which returns at once, where an accept before the connect would stall the writer's loop, `accept4` running with `SOCK_CLOEXEC` alone, so blocking (E338 SPEC `:22`); each side hands its `Sock` to
  `node-link-stream` in its own table at `(BusHandlesVec node-link-crypto-form)`, the writer's accepted `Sock` at `stream-origin-accept` and the reader's dialled one at `stream-origin-dial` (§15, §17; ⚑ *at `slot` `false` and `true` until SN-75*),
  beside its bus link, the form Q4 loads (`:83`). The reader puts a
  `(2048 8)` payload on a connection over that stream link; the writer hears it
  through `pool-bus-step`'s call into `hop-table-wake` as
  `heard-local-destination` with `link` its stream link's id and `peer` 0,
  the bytes equal; the writer then puts one back on its own stream link and the
  reader hears it the same way. The writer's `pool-bus-close` at B4 closes its stream `Sock` by `hop-table-close`;
  the reader's next wake reads `rs-closed` and closes its stream link inside the wake (W4's path), after the scan B4 reads. The join `Sock` carries no stream: bytes after the join
  close the view (decision 17), so the stream link takes its own connection.

| # | edit | breaks | red set |
|---|---|---|---|
| M51 | `pool-bus-step` skips the view scan on a wake whose bus beat wrote a frame that is not idle | a member hears nothing while it sends, the bus half duplex | B6 |

M51 is a mutant of `pool-bus.chiral`, its needle fixed at implement time and
checked once by the front end, as §3 step 5 requires. Every other row stays green
under it: the reader puts nothing before B1's frame is heard, and after its one
put its frames are idle, so its scans run on every wake that reads B1 to B5 or W5; no other row reads a frame through the writer's scan, and B7's frames are heard by the wake.
B7 carries no mutant of its own: the makers and the wake are generic in `B`
and read only a `Sock` (design decisions 23 and 24), so no def of the three modules
tells a `Sock` from `sock-accept` apart from a socketpair's, and the wire under
it is W1 to W4's, which M1, M2, M9 and M14 redden. B7 adds the process
boundary and a stream link in a table at a bus vector.

**Question 6, answered yes.** B7 carries a stream parcel across two processes
when this element builds, behind row T (`syscall-custody/SC10` and
`clock/TI2` among it) and waiting on neither `E379` nor `E397`. Its subjects
open the stream link's `Sock` from `E338`'s crossings as the bus pair's join
already does (`:254-256`), a gate fixture; `E379`'s establishment defs, which
wrap the same crossings (`docs/elements/specs/E379-shrednet-protocols-four-profile-forms-SPEC.md:74`),
stay the library's opener, and design decision 23 stands. The bus subjects run
under no protocol profile, so X5's wait on `SC10` for the stream column does
not reach them.

**Measured at Step 5, not run here.** Builds and probes are on hold on this
VM. B6, B7 and M51 run in the bus pair under `tools/contain/contain.sh` at
Step 5's check: the base run reads B6 and B7 green, and M51's run keeps the
writer hearing no reply within B6's window before M51's pin is written; any
other reading stops the run. No new probe form: Q4 loads a stream link and a
bus link in one table at a bus vector, and every def B6 and B7 call is Step 1
to 3's.

**Size.** Steps 1 to 3 unchanged. Step 4 grows by about 45 lines (the reader's
put and the writer's held outbox and heard line for B6, the second connection
and a stream link on each side for B7), the judge by about 25 (B6, B7, M51's
pin).

**Prior art.** io_uring's *"submission and completion ring pairs"*
(`LXIOURINGC:3-4`, pinned by FD-219 at `records/findings.md:6393`): a ring per
direction, each with one producer, the application storing the SQ tail and the
kernel the CQ tail (`LXIOURINGC:9-11`, `:18-19`). The bus takes the same split,
a pool per writer, with no reader writing back: io_uring's application stores
the CQ head (`:12-13`), where a view here is read-only and the writer laps
(design decision 13). Virtio's split virtqueue stays unpinned and owed.
Queries of `records/findings.md` for `half duplex`, `half-duplex`,
`full-duplex`, `SPSC`, `single-producer` and `virtqueue` matched nothing;
`full duplex` hit BuFLO's padding (`:3606`), off the question.

**Residue.**

1. The arc: met. Requirement 1's one-way limit (`docs/arcs/shrednet-arc.md:141`)
   is retired and `:140` reads *"rows B1 to B7"*, SN-31's
   replacement text applied in `c88673d3`.
2. `E397`: requirement 1's stream half no longer waits on its R1, whose
   three-program ring stays its own row.
3. The session: the ledger row (`docs/elements/ledger.md:610`) reads the bus as *"frames heard by a second
   member"*; the catalog row (`docs/elements/catalog.md:788`) names no gate reading;
   a re-spell of the ledger row naming both ways and the stream link is the session's.
4. A `pipeline-audit` SPEC re-audit of this amendment: §14.

## 14. SPEC re-audit, 2026-11-22: SN-31's amendment

Read at `c88673d3` against the `pack.py E357 --audit spec` bundle, text only:
builds and probes are on hold, so nothing was run and no row moved to
measured. `SN7`'s decisions 32 and 33 and its ⚑ SN-31 section
(`docs/arcs/parts/shrednet-SN7.md:1001-1064`) say what §13 says: B6 is
decision 32's frame each way, the writer's frames not idle through the window,
the payload compared byte for byte by no hash, one wake writing and scanning;
B7 is decision 33's second connection to the same listening address, a stream
link made by `node-link-stream` in each member's table at a bus vector, the
join `Sock` carrying no stream, decision 23 standing; M51 is the mutant the
design's *"For the SPEC"* names. `SN5`'s questions 5 to 7
(`docs/arcs/parts/shrednet-SN5.md:193-195`) and its audit (`:224-333`), the arc's
requirement 1 (`docs/arcs/shrednet-arc.md:138-141`), `E349`'s single writer and
read-only view (its SPEC `:20-21`, `:24`), `E199`'s close of the sent copy (`:31`),
`RecvFdR` (`E339` SPEC `:514-523`), `E379`'s establishment defs over the same
crossings (its SPEC `:74`), and this SPEC's `:83`, `:187`, `:231`, `:232`,
`:240`, `:254-256` and `:381-390` carry what §13 cites them for. The join is
mutual as text: `bus-offer` sends the member's own copy and adds `pv-pending`
(`:232`), and `pool-bus-step` maps the peer's copy when that `Sock` reads ready
(`:231`). FD-219 (`records/findings.md:6393`) pins `LXIOURINGC`, whose `:3-4`,
`:12-13` and `:18-19` say what §13 quotes. §6 to §12's fixes hold at their lines:
the `prelude/route` import, `SC10` in row T, step 0 and X5, M22 to M24 on FW3
with M37 on FW2, P3's arm of the connection's row, Step 4's Q5r, Q11's
reading, SK2's table started at 1, X6 as K1, Step 0's Phase 174, the seven
parameters on every signature of Steps 1 to 3, `(- 0 inbound)` and
`hop-table-link` in the constraints paragraph, and C3's import-path token.

**B7 and a mutant.** B7 needs none of its own. `pool-bus-step`'s wake is
`hop-table-wake`, one def generic in `B` that W1 to W4 drive at `Unit`; the
wake lends every `Sock` link's handle itself (Step 2, §16), so `pool-bus-step`
hands nothing per stream link, and the makers read a `Sock` and nothing of its
origin. A defect reddening B7 alone would sit in a subject, not in the three
modules; M27 and M28 already hold `pool-bus-step`'s call into the wake. B7 is
requirement 1's observation across two processes, a row that compares real
bytes each way, as L1 and X1 to X4 carry no mutant.

**Fixes**, each in place with every line number held:

1. §1 names the design's decisions 28 to 33.
2. Step 4 names the roles at the join: the writer listens by `sock-listen` and
   `sock-accept`, the reader connects by `sock-connect`, so B7's *"the
   writer's listening address"* has a referent.
3. B6's window has a start: the writer's outbox is held from the beat that
   writes B1's frame, and the 64 beats count from that beat.
4. B7's order: the reader connects before B1 and holds the `Sock` unread in
   the listener's backlog of 128 (`lib/lowering/tal/sys.chiral:1328`); the
   writer's second `sock-accept`, blocking under `SOCK_CLOEXEC` alone (E338
   SPEC `:22`), runs after B3 and returns at once. Placed before the connect,
   it would stall the writer's loop on the reader's progress.
5. B7's close: the writer's `pool-bus-close` at B4 closes its own stream
   `Sock`; the reader's stream link is closed by its next wake on that hang-up
   (W4's path), after the scan B4 reads, and not by the reader's own close.
6. M51's green claim covers every other row: W5 at the reader, no row reading
   a frame through the writer's scan, and B7's frames heard by the wake.
7. B7's no-mutant reason cites decision 24 for the defs generic in `B`, beside
   decision 23 for the arm reading only a `Sock`.
8. io_uring's kernel store of the CQ tail is `LXIOURINGC:9-11`; the
   `smp_wmb()` before that store is on `:10-11`.
9. Step 5's check stops the run if M51's writer hears the reply in B6's window.
10. §5's owed research names virtio's split virtqueue (SN-31).
11. §13 residue 1 is met: the arc's `:140-141` carry SN-31's text since
    `c88673d3`.
12. §13 residue 3: the ledger row alone reads the bus one way; the catalog row
    names no gate reading.
13. §5's follow-on and §13 residue 4 name this re-audit.

**Probes owed.** No new form. B6, B7 and M51 run in the bus pair at Step 5's
measure-first check, as §13 states, beside Q9 to Q16 at Step 1.

**Prior art.** §13's: io_uring's ring pair, one producer per direction
(`LXIOURINGC:3-4`, FD-219). Virtio's split virtqueue stays owed. No new fork
arose here.

**For the session.**

1. The design's ⚑ SN-31 section cites `LXIOURINGC:9-10` for the kernel's CQ
   tail store; it is `:9-11`.
2. The link-id revisit in flight (`SN18` decision 11 in the working tree, not
   committed) gives an accepted link an id from a second range starting at
   65535. If it lands, B7's writer-side stream link is an accepted link and
   takes that range; B7 names no id, so its text holds, and row H, P6, P8,
   M29, M35 and §5's limit paragraph move with that revisit, not this audit.

**Verdict.** PASS, audited with Q9 to Q16 owed and B6, B7 and M51 measured at
Step 5, no author-tier flag. The build waits on row T and on those probes.

## 15. Revisit SN-33, 2026-11-22: link ids in two ranges (`SN18` decision 11, `SN29` question 19)

⚑ The table held one counter, `next-link`, for every link, and each maker
refused outside 1 to 65534 (row H, `:97`; Step 1 `:191`, `:193`), so a table
that had made 65534 links of any origin made no more for its life (§5
`:471-472`). `SN29`'s design audit found a stranger connecting and closing on
a tether listener drains that in about 70 minutes at the 64 ms beat
(`docs/arcs/parts/shrednet-SN29.md:311`). `SN18`'s revisit SN-32 settles it in
decision 11 (`docs/arcs/parts/shrednet-SN18.md:378`) and its §12
(`:913-1054`), and the design's decision 29 follows it
(`docs/arcs/parts/shrednet-SN7.md:662`): no id is ever reused; the slot range,
`next-link`, 1 to 65534, holds only a link another node may name as an onward
step, a stream this node dials or a bus it opens; every other link, an
accepted one always, takes an id from a second counter starting at 65535
that only rises; the maker takes the range from its caller. This section
takes `SN18` §12's residue 1 (`:1013-1022`). Shape B, every def of the three
modules but the two stream and tether makers, every field but the one added,
and every earlier row's reading hold.

**What moved, in place with line counts held:** the frontmatter status, now
`draft` for a re-audit; §1 `:51`; row H `:97`; the constraints `:118`;
`HopTable` `:191`; the makers `:193-194`; Step 4 `:250`; P6 `:343-345`; M29
`:442`; §5's limit paragraph `:466-474` and follow-on `:484`; P8 `:587-591`;
M35 `:601`; the sources sentence `:937`; B7 `:1286`.

**The face.** `HopTable` gains `(next-local I64)` after `next-link`, starting
at 65535; the design leaves its name to the SPEC (`shrednet-SN7.md:334`),
and it is free by `git grep -w` over `.chiral`, `.prog`, `.port` and `.sh`
at this revisit. `node-link-stream` and `node-link-tether` take a
`(slot Bool)` first, `Bool` the prelude's (`lib/prelude/prelude.chiral:18`):
`true` the slot range, the caller dialling a link another node may name;
`false` the local range. `node-link-bus` takes no range: a bus this node opens
is always the slot range's (decision 29). The design's one rule, *"The maker
takes the range from its caller"*, is the one argument; no sum, maker or
name beyond the counter is added.

**The top of the local range.** The local maker refuses when `next-local` is
`I64`'s largest value, 9223372036854775807, so the counter never takes an add
past the top, whose result no gate here measures, and a counter that wrapped
would issue ids below 65535. The range then issues 65535 to one below the top,
9,223,372,036,854,710,272 ids, one fewer than SN-32's count of every value
from 65535 to the top; at one accept per 4 ms wake that is still about 1.17
billion years.

**Every earlier maker call takes the slot range.** Q3, Q4, SK2, P9 and every
row over socketpairs pass `slot` `true`, so each id they pin (1, 2, 3, 4) is
the one they pinned. The local range enters P6, P8 and B7 alone: B7's writer
makes its stream link from its second `sock-accept` at `slot` `false`, and the
reader's, from its `sock-connect`, at `slot` `true` (`SN18` §12 residue 1,
design decision 33). B7 names no id, so its readings hold.

**Rows**, amended in place: P6 makes an accepted link at 65535 while
`next-link` stays at 65534, then a dialled link at 65534, then refuses the
dialled tether and the bus, then makes a local tether at 65536, and a table
at `next-local` 9223372036854775807 refuses a local maker; P8 closes the
local link 65535 and the next local maker answers 65536, never 65535, and
`connection-open` over a route whose first step is 65535 answers
`connection-open-no-link`. M29 is now the slot range's check, M35 the slot
counter's reuse.

**Mutants SN-33 adds** to §4:

| # | edit | breaks | red set |
|---|---|---|---|
| M52 | a maker at `slot` `false` takes `next-link` | an accepted link spends the slot range, and a stranger cycling a listener ends the dialled links | P6, P8 |
| M53 | the local maker leaves `next-local` where it was | a closed local id issued again, a connection's put reaching a stranger's link | P6, P8 |
| M54 | the local maker's top check cut | a local link made at `I64`'s largest value, the next add wrapping below 65535 | P6 |

M52 to M54 are mutants of `hop-table.chiral`, each needle fixed at implement
time and checked once by the front end, as §3 step 5 requires. Every other
row stays green under each: no other row calls a maker at `slot` `false`.

**Probes owed**, none run (builds and probes are on hold on this VM): Q5's
form with the counter added, at Step 1's check, a table at `next-link` 65534
and `next-local` 65535 making a local stream link at 65535 and a dialled one
at 65534, then refusing a dialled tether, beside a table at `next-local`
9223372036854775807 refusing a local one; any other reading stops the run.

**Size.** Step 1 grows by about 10 lines (the field, the argument, the second
test), Step 4 by about 15 and the judge by about 10 (P6's and P8's added
readings, three pins).

**Prior art.** `SN18` §12's: Tor splits a channel's circuit ids by who opened
it (`TORCREATE:77`), QUIC issues connection ids in one rising sequence
(`RFC9000:1345`), both FD-53's (`records/findings.md:1403`); FD-237's reused
pid is the failure a recycled range repeats (`records/findings.md:6755`). TCP
TIME-WAIT and POSIX descriptor reuse stay unpinned and owed. No new fork arose
here.

**Residue.**

1. `E397`: its replay cache's per-link maps bounded by live links and R1's
   ids `(1 1 1)` (`SN18` §12 residue 4), its own revisit.
2. `E379`: `stream-link-accept` calls `node-link-stream` at `slot` `false`
   (`SN18` §12 residue 5), its own revisit.
3. `SN29`: a tether open calls `node-link-tether` at `slot` `false`
   (`SN18` §12 residue 6), its re-audit.
4. The ledger row (`docs/elements/ledger.md:610`) names the local range's rows
   and reads the bus both ways, SN-31's re-spell taken with this one.
5. A `pipeline-audit` SPEC re-audit of this amendment.

## 16. Revisit SN-44, 2026-11-22: the wake's poll over handles, and its caller's instant (`records/author-calls.md:755`, SN-41)

⚑ The wake packed every `Sock` link's number from `E356`'s `sock-fd-number`
and its caller's `(List I64)` into `nb-poll`'s cell through `poll-fds` (row I
`:98`, Step 2 `:214`), and `pool-bus-step` read its join `Sock`s' numbers the
same way (row V `:111`, Step 3 `:231`). `records/author-calls.md:755`, ruled
(b) on 2026-11-22, keeps every descriptor integer at the TAL floor, and
`E356`'s revisit SN-43 removes `sock-fd-number` and builds `sock-poll`
(`docs/elements/specs/E356-hop-tables-crossings-send-receive-SPEC.md` §6):
two linear vectors, `PollSocks` and `PollLSocks`, the cell built from the
handles' words, each handle back with a ready mark. SN-41's follow-ons for
this SPEC (`docs/arcs/parts/shrednet-SN29.md:612-621`) are taken here: (a) the
wake's poll over handles, the caller's `LSock`s in a linear vector; (b) the
caller's next instant as a wake argument. Shape B, the three modules, every
data, every pure def of Step 1 and every row and mutant not named below hold.

**What moved, in place with line counts held:** §1 `:51`; row I `:98`; row K
`:100`; row V `:111`; the constraints `:118-119`; Step 0 `:156`; Step 2's
imports and names `:210-213`, the wake `:214`, the step `:215`; Step 3's
`pool-bus-step` `:231`; Step 4's `l5-stream` profile `:264`; B5 `:389`; C2
`:397`; M27 `:440`; §5 `:460`; §14's B7 note `:1386`.

**The wake's face**, generic in `B r v k g`:
`(=> (0 B (type 0)) (0 r CryptoForm) (0 v CryptoForm) (0 k CryptoForm) (0 g CryptoForm) I64 (Maybe I64) (1 j PollSocks) (1 c PollLSocks) (1 t (HopTable … B r v k g)) …)`:
`now`, the caller's next instant, the caller's lent `Sock`s and `LSock`s, the
table. Its result sum, named at implement time against row P and taking
`(l CryptoForm)` first (row Q), answers `j` and `c` with their marks and the
table on its one arm.

**The lending, (a).** After the due writes, the wake moves each `nl-stream`
and `nl-tether` arm's `Sock` onto the front of `j` in link order, holding the
arm's other fields, all unrestricted (`:186`), across the call; calls
`sock-poll` once with that vector, `c` and the timeout; and puts each `Sock`
back in its arm from the vector handed back, popping from its front, so the
last link lent is the first restored and what remains is the caller's `j`
with its marks. A recursive walk does this: down the vector, write and lend;
at its foot, the poll; on the way back, restore, then read each link whose
mark is true within its budget and heard share (decision 8) and close one
that reads `rs-closed` or an error, as before. The cross-link drain of a
closed link's forwards (§10) runs after the walk over the rebuilt vector.
An entry missing where a link expects its `Sock`, or a `sock-poll-err`, cannot
come from `sock-poll`'s contract; the walk still types it: a missing entry
closes that link by the hung-up path with no `Sock` to close, and
`sock-poll-err` restores every `Sock` from the vectors it hands back, all
marks false, and counts nothing.

**The timeout, (b).** The least of every link's next beat (`hop-table-due`)
and the caller's instant when `some`, less `now`; 0 when a frame is late or
either is past; -1, a wait without bound (LXSELECT:1074), when there is no
link due instant and the instant is `none`. `E356`'s body clamps the rest.

**`hop-table-step`** passes `none` and `ps-nil` and lends the `PollLSocks` its
own caller hands it, answering that vector back with its marks beside the
table on each of its arms. A stream program holding a listener (`SN14`'s
accept) lends it there, and the program ends the vector, with `lsock-close`
in its column (`docs/arcs/parts/shrednet-SN13.md:333`). The `PollSocks` the
wake hands back to the step is `ps-nil`; its `ps-cons` arm, which `sock-poll`
never answers here, closes each `Sock` by `sock-close`, already the module's.
So `sock-link.chiral` names no `LSock` crossing and C2's list is
`sock-send-some`, `sock-recv-some`, `sock-poll`, `sock-close` and the
monotonic read.

**`pool-bus-step`** passes `none` for the instant (SN-41) and threads its
caller's `PollLSocks` the same way. The join `Sock`s sit in `pv-pending` and
`pv-live` inside `BusHandles` inside the table's `buses`, so the step cases
the table, holds `buses` aside, rebuilds the table with `bus-handles-nil` in
its place (the wake passes `buses` through and reads none of it, decision 24;
`pool-bus.chiral` is one of the three modules that name the constructor,
§11), lends every view's join `Sock` in view order into a `PollSocks` by a
walk that holds each view's other fields, its `(PoolView 79332)` among them,
across the wake, calls the wake at the foot, restores each `Sock` to its view
from the vector handed back, and puts `buses` back. A pending view whose mark
is true runs the join as Step 3 states, a live view whose mark is true reads
the join `Sock` and closes on bytes or `rs-closed`; a missing entry closes its
view by `pool-view-close` and counts it in `refused`; an entry left over
closes by `sock-close`. Both are unreachable under `E356`'s contract.

**Rows added to §4**, each pinned whole at implement time:

- **W6** the caller's instant: `hop-table-wake` over a table holding no link,
  `ps-nil`, `pl-nil` and `some (now + 20)` returns within the 20 s deadline
  with the table; with `some (now - 5)` it returns at once.
- **W7** a lent listener: a `PollLSocks` holding one listener from
  `sock-listen` on a scratch path, handed to `hop-table-wake` over a table
  with one stream link and `some now`; the mark `false`; a peer connected by
  `sock-connect`, the next wake answers it `true`, and the subject's
  `sock-accept` on the handed-back listener answers `acc-r`.
- **C2** reads `sock-poll` where it read `sock-fd-number` and `nb-poll`, and
  `sock-link.chiral` imports no `runtime/poll`.

| # | edit | breaks | red set |
|---|---|---|---|
| M55 | the wake's timeout drops the caller's instant | a node with no link waits without bound | W6 (timed out) |
| M56 | the wake polls `pl-nil` in place of the caller's `PollLSocks` | a listener never read ready | W7 |
| M57 | `pool-bus-step` restores the join `Sock`s in the order lent, not the reverse | each view takes another's join `Sock` and its mark | B5 |

M55 and M56 are mutants of `sock-link.chiral`, M57 of `pool-bus.chiral`, each
needle fixed at implement time and checked once by the front end (§3 step 5).
W1 to W5, B1 to B7 and K1 call the wake with `none` or a past instant and lend
no listener, so they stay green under M55 and M56; M57 is red only where a
step holds two views or more, B5's join set, and W5 holds one bus link and
one view, so it stays green.

**Step 0** also confirms `sock-poll`, `PollSocks`, `PollLSocks` and
`SockPollR` in `lib/ports/sock.port`, lowered, and that no `sock-fd-number`
remains.

**Probes owed**, none run (builds and probes are on hold on this VM):
Q17, a wake over a table at `Unit` with two stream links over socketpairs and
one lent listener, loading and running with each `Sock` back in its arm and
the marks read; Q18, `pool-bus-step`'s `buses` held aside with
`bus-handles-nil` around the wake and two views restored; Q19, a stream root
under `l5-stream`'s profile casing the step's returned `PollLSocks`. Each at
Step 1's check, before its def is written; any other reading stops the run.

**Size.** Step 2 grows by about 45 lines (the lending walk, the timeout, the
step's vector), Step 3 by about 35, Step 4 by about 25 (W6, W7), the judge by
about 20.

**Prior art.** SN-43's: nix's `PollFd` from a `BorrowedFd`, never from an
integer the caller holds (NIXPOLL:18-21, :38-48, FD-192 at
`records/findings.md:5829`); SN-41's for the timeout, a deadline recomputed
per wake (FD-114 §3, `:4021`) and a negative timeout unbounded (FD-192
`:5833`). An event loop's timeout as the least over its timers (libuv, Go's
poller, tokio) stays unpinned and owed, as SN-41 records.

**Residue.**

1. `E403`'s `lent` and `marks` (its step 4, `:564-617`) take `PollLSocks`
   with its in-entry marks, and its `tether-step` reads them from the
   vector the wake hands back; `E403`'s revisit.
2. `E379`'s row J and `:573` (`sock-fd-number` in the column),
   `SN13`'s sets table (`:331-332`, `nb-poll` and `sock-fd-number` in every
   column) and `SN14` (`:140`) read `sock-poll`; their revisits.
3. The ledger row (`docs/elements/ledger.md:610`) re-spelled with this
   section: `sock-poll` in the split's census, W6 and W7.
4. A `pipeline-audit` SPEC re-audit of this section and the lines it lists,
   and a DESIGN re-audit of `SN7` decisions 9, 10 and 24 and the face.

## 17. Revisit SN-75, 2026-11-22: a stream records that this node dialed it (`E408`, `SN50` question 6)

⚑ `nl-stream` held an id, a plan, a `Sock` and a wire, and `node-link-stream`
took the `(slot Bool)` `node-link-tether` takes (Step 1 `:186`, `:193`, §15).
Whether this node dialed a stream was readable only from its id's range, and
`SN18` §17 tests it that way (`docs/arcs/parts/shrednet-SN18.md:348`,
`:1417-1422`; E381 SPEC `:240`, `:973-977`). `E408`, minted from
`docs/arcs/parts/shrednet-SN50.md` (SN-61, SN-63, SN-72; `9469e0a5`), moves
that ground. A row's first open takes the slot range and every relink the
local range (question 3, `:277`; the step's sketch `:255-256`), so the range
test refuses a party heard on a stream this node redialed (§3 item 4,
`:108-110`). SN50 chose A2 (Fork A `:182-196`, question 6 `:280`):
*"`nl-stream` records whether this node dialed it; `node-link-stream` takes an
origin of three arms (dial: slot range, dialed; redial: local range, dialed;
accept: local range, not dialed); the hear's dialed test reads the record and
the arm, the slot-range test retired"*, the revisit of this SPEC owed as
*"the field and the origin, E357 SPEC `:193`"* (question 6, residue 1
`:370-371`). Verdict **AMEND**: Shape B, the three modules, every other data,
def, field, row and mutant hold. The status returns to `draft` for §18's
re-audit.

**What moved, in place with line counts held:** §1 `:51`; row H `:97`; row P
`:105`; the constraints `:118`, `:121`; Step 1's `NodeLink` and `StreamOrigin`
`:186`, result sums `:192`, makers `:193`, `hop-table-dialed` `:198`; Step 4
`:250`; P6 `:343-345`; P8 `:588`, `:591`; §5's follow-on and links `:484`,
`:488`; B7 `:1286`.

**The face.**

- `nl-stream` gains `(dialed Bool)` after `id`, `Bool` the prelude's
  (`lib/prelude/prelude.chiral:18`), unrestricted like `id` and `plan`, so the
  wake's lending walk holds it across the poll with the arm's other fields
  (§16 `:1573-1577`).
- `StreamOrigin ((l CryptoForm))`: `stream-origin-dial`,
  `stream-origin-redial`, `stream-origin-accept`, nullary, `CryptoForm`-first
  by row Q, built under the maker's expected type as row O measured for
  constructors (`:104`), the nullary `node-link-nil` among them in Q3's probe
  module (`:72-73`). `node-link-stream` takes it first, at
  `node-link-crypto-form`, in place of `slot`. Dial takes `next-link` and
  records `true`; redial takes `next-local` and records `true`; accept takes
  `next-local` and records `false`. The fourth pairing, a slot-range id on an
  accepted stream, has no arm, so the drain M52 guards and a dialed record on
  an accept are both unconstructible (Fork A's *"Forbids"*, `:195-196`); two
  `Bool`s would admit both.
- `node-link-tether` keeps `(slot Bool)`. SN50 widens the stream maker alone
  (`:193-194`); a tether's relink is `SN29`'s, and the hear refuses a tether on
  its arm, so no tether reading needs the record.
- The local range's take is written once and both makers call it, so M52 and
  M53 have one needle each.
- `hop-table-dialed`, a link id and the table, answers `HopTableDialedR`'s one
  arm, `hop-table-dialed-read (dialed Bool) (1 t …)`, `ConnectionSkeletonR`'s
  one-arm form: `true` only for a live `nl-stream` of that id recording
  `true`; `false` for an accepted stream, a tether, a bus, an id 0 or below
  and a link the wake closed. It reads no id's range. A query, because §11
  fixes `HopTableLinkR`'s fields (`:1054-1056`): a field on
  `hop-table-link-stream` would break `E397`'s audited case of it.

**Who sets it.** No module outside the three names the constructor
`hop-table` (C3), so none reaches a `NodeLinkVec` to build or case an
`nl-stream`, and the record is set only through the maker's origin.

| caller | origin | id | `dialed` | owner |
|---|---|---|---|---|
| `stream-link-connect` (E379 SPEC `:193`) | `stream-origin-dial` | slot range | `true` | `E379`'s revisit |
| `stream-link-accept` (E379 SPEC `:188`) | `stream-origin-accept` | local range | `false` | `E379`'s revisit |
| `stream-dial-step`, a row's first open, `prev` still its declared id (SN50 `:255-256`) | `stream-origin-dial` | slot range | `true` | `E408`'s SPEC |
| `stream-dial-step`, a relink | `stream-origin-redial` | local range | `true` | `E408`'s SPEC |
| this SPEC's subjects: Q3, Q4, SK2, P9 and every row over socketpairs | `stream-origin-dial` | 1 to 4 as pinned | `true` | here |
| P6, P8, B7 as amended; P10 | each origin | as pinned | as made | here |

The maker cannot tell a `Sock` from `sock-connect` from one from
`sock-accept`, one type in `lib/ports/sock.port`, so the record is as true as
the origin its caller passes. That is a named limit. `E379`'s M9, re-read at
`stream-origin-dial` by its revisit, reddens an accept passed as a dial, and `E408`'s catalog gate reads a party on
a relinked stream admitted and one on an accepted stream refused
(`docs/elements/catalog.md:839`). A census of the files under
`lib/protocol/shrednet/` that name `stream-origin-dial` or
`stream-origin-redial` (here, `E379`'s `stream-link.chiral`, `E408`'s
`stream-dial.chiral`) is owed to `E408`'s SPEC, the last of the three to build.

**Consumers of `nl-stream` it touches.** In the three modules, every case of
`nl-stream` binds `dialed` and rebuilds the arm with it unchanged: the walks of
`hop-table-link`, `hop-table-dialed` and `hop-table-forward`, the finds of
`connection-open`, `connection-put` and `connection-close`, the pure wake parts,
the wake's lending walk, `hop-table-close`, `hop-table-step`'s bus test and
`pool-bus-step`'s walk. Only `hop-table-dialed` reads it. Outside them, the
maker's callers change their argument and the hear its test:

1. `E381` (the router), not edited here. Its hear's **dialed only** test
   (E381 SPEC `:240`) reads `hop-table-dialed L` answering `true`, in place of
   `L` within 1 to 65534 and `hop-table-link L` answering the stream arm; §13's
   reason (`:973-977`) cites this section. G9 (`:350`) gains a party heard on a
   stream made at `stream-origin-redial`, its id from the local range,
   admitted, beside X on the accepted stream refused. Its subject (`:262`)
   makes its dialed streams at `stream-origin-dial`, the accepted one at
   `stream-origin-accept`, and one at `stream-origin-redial`. A mutant, the
   dialed test read as the slot range again, reddens that reading; M32 (the
   test dropped) holds. `:1077`'s citation follows.
2. `SN18`, before `E381`: `:348`'s *"a present `nl-stream` in the slot range"*
   and §17's test 1 (`:1417-1422`) read the record; decision 11 (`:378`) says a
   relinked dialed stream takes the local range.
3. `E379`: its two calls take the origins of the table above, and its M9 reads
   `stream-link-accept` passing `stream-origin-dial`.
4. `E397`: its subjects' stream links, made at `slot` `true`, are made at
   `stream-origin-dial`, and F10's stream link 65535, made at `slot` `false`
   (E397 SPEC `:697-700`), at `stream-origin-accept`; its ids hold.
5. `E408`: its SPEC calls the maker at the two dial origins and carries the
   census above.
6. The catalog row names the record and the query (in place, this revisit);
   the ledger row (`docs/elements/ledger.md:610`) re-spelled with P10 and
   M58 to M63 at the next ledger pass.

**Rows added to §4**, pinned whole at implement time:

- **P10** the dialed record, in the pure subject, from a table at
  `(BusHandlesVec node-link-crypto-form)` at `next-link` 1 and `next-local`
  65535: `node-link-stream` at `stream-origin-dial` answers 1, at
  `stream-origin-redial` 65535, at `stream-origin-accept` 65536, at
  `stream-origin-dial` again 2, so the redial left `next-link` unmoved;
  `node-link-tether` at `slot` `true` answers 3, `node-link-bus` 4, its `PoolR`
  from `pool-create 79332`. `hop-table-dialed` of 1, 65535 and 2 answers
  `true`; of 65536, 3, 4, 0 and 5 `false`. The table handed back: the next
  `stream-origin-dial` answers 5. On P8's table, in the subject running P8's
  wake, link 1 made at `stream-origin-dial`: after the wake closes it,
  `hop-table-dialed` of 1 answers `false`. Each handle closed by the subject.

| # | edit | breaks | red set |
|---|---|---|---|
| M58 | `stream-origin-redial` takes `next-link` | each relink spends the slot range, SN50's 75-hour drain | P10 |
| M59 | `stream-origin-redial` records `false` | a party on a relinked stream refused at the hear | P10 |
| M60 | `stream-origin-accept` records `true` | a stranger's accepted stream enters `peers-heard` | P10 |
| M61 | `hop-table-dialed` answers `true` for every live `nl-stream` | the record ignored, an accepted stream read as dialed | P10 |
| M62 | `hop-table-dialed` answers by the id's range and the stream arm | a relinked stream read as undialed | P10 |
| M63 | `hop-table-dialed` answers the vector's first stream's record whatever its id | stream 65536 reads stream 2's, the last stream made and the first at the vector's front | P10 |

M58 to M63 are mutants of `hop-table.chiral`, each needle fixed at implement
time and checked once by the front end (§3 step 5). No other row makes a
stream at `stream-origin-redial` or calls `hop-table-dialed`, so every other
row stays green under each. With the local take written once, M52 and M53 also
redden P10 (the redial at 2, and the accept at 65535 again): their red sets
are P6, P8, P10. M54 has no table at the top in P10, and stays P6.

**Probes owed**, none run (builds and probes are on hold on this VM): Q20,
`StreamOrigin` at `node-link-crypto-form` built under the maker's expected
type in a second module, the maker's three-arm case choosing the counter and
`dialed`, and `hop-table-dialed`'s one-arm sum carrying a `Bool` beside the
table at `Unit` and at `(BusHandlesVec node-link-crypto-form)`, at Step 1's
check; loads and runs P10's sequence. Any other reading stops the run.

**Size.** Step 1 grows by about 25 lines (the field at each `nl-stream` case,
the sum, the maker's case, the query, its walk and sum), Step 4 by about 15
(P10), the judge by about 15.

**Prior art.** go-libp2p stores each connection's direction on the connection
when the swarm adds it, taken from the caller that made it: `addConn` takes
`dir` and sets `stat.Direction` (LP2PSWARM:367, :378), the dial path passing
`network.DirOutbound` (LP2PSWDIAL:616), both under FD-248; the upgrader takes
the direction as an argument and branches on it (GOP2PUPG:146-147, :168,
FD-251). Its DHT then admits to the routing table only peers it queried
(KADDHTGO:608-609, FD-247), the rule `SN18` §17 cites. A2 is that shape: the
maker takes the origin from its caller and the link keeps it. Queries of
`records/findings.md` for `initiated` and `direction` matched nothing further;
Tor's per-channel record of which side opened it stays unpinned and owed.

## 18. SPEC re-audit, 2026-11-22: SN-75's amendment

Text-level over §17 and the lines it lists. No probe, no `pack.py` bundle.

- **Citation truth.** Each in-place line carries the change §17 names: `:51`,
  `:97`, `:105`, `:118`, `:121`, `:186`, `:192`, `:193`, `:198`, `:250`,
  `:343-345`, `:484`, `:488`, `:588`, `:591`, `:1286`. These read in place:
  SN50's §3 item 4 `:108-110`, Fork A `:182-196`, the sketch `:255-256`,
  questions 3 and 6 `:277`, `:280`, residue 1 `:370-371`; `SN18` `:348`,
  `:378`, `:1417-1422`; E381 SPEC `:240`, `:262`, `:350`, `:973-977`, `:1077`;
  E379 SPEC `:188`, `:193`, `:457`; E397 SPEC `:697-700`; §11's fixed fields
  `:1054-1056`; §16's lending `:1573-1577`; `Bool` at
  `lib/prelude/prelude.chiral:18`; the E408 catalog row `:839`; the pins
  LP2PSWARM:367, :378, LP2PSWDIAL:616, GOP2PUPG:146-147, :168,
  KADDHTGO:608-609. FIXes: Fork A's span was `:182-195`, *"Forbids"*
  `:194-195`, and the widening `:192-194`; they are now `:182-196`, `:195-196`
  and `:193-194`.
- **Code-forces honesty.** No shape was re-decided. A2, its three arms, and
  the stream maker widened alone are SN50's (`:189-196`, `:280`). The query in
  place of a field follows §11's rule. FIX: row O's measured constructor form
  is now cited, `node-link-nil` in Q3's probe module (`:72-73`), and the rest
  is Q20, owed. FIX: "no module outside the three cases `nl-stream`" now
  states its reason, C3's boundary on the constructor `hop-table`.
- **Plan sizing.** Step 1 grows by about 25 lines and stays one commit, a leaf
  with no generation; the build rule note holds.
- **Gate soundness.** P10's readings follow from the makers' counters at
  `next-link` 1 and `next-local` 65535, the vector consed at its front. Each of
  M58 to M63 changes one P10 reading. M52 and M53 change the redial's or the
  accept's id once the take is shared, and M54 none. FIX: M63's breaking
  reading named stream 1, but the first stream at the vector's front is
  stream 2. FIX: E379's M9 reddens a misused origin only after its own
  revisit, and that is now said.
- **Residue.** `E379`, `E381`, `E397` and `E408` are minted. FIXes: E397's
  dial-made subject links are named, and the ledger re-spell joins the
  residue.

Nine FIXes, no FLAG. **AUDITED**; the frontmatter stays `audited`.
Q20 is owed before Step 1's defs, with Q9 to Q19.

## 19. ⚑ Revisit SN-81, 2026-11-23: view ids never issued twice, joins paced, and a reader of a view's life (`records/author-calls.md:833`, SN-80)

**AMEND.** Trigger: the ruling at `records/author-calls.md:833`, *"Do
everything we can to kill the lie and let system run normal but take no
shortcuts to not leave holes"*, read as (b) carried in full, as SN-80
(`records/shrednet.md`) carries it: `SN18` §23
(`docs/arcs/parts/shrednet-SN18.md:1982-2195`) and its re-audit §24
(`:2197-2239`), `E381`'s SPEC §19 and §20 (`:1479-1649`), and FD-258
(`records/findings.md:7076`). A bus record is keyed by the bus link's id and
the answering view's id and ends when that view closes. `SN18` §23's owed
item 1 (`:2108-2117`) names three things this SPEC owes: (a) no view id
issued twice in the table's life, (b) a pace on `bus-offer`'s joins, (c) a
reader `hop-table-view-live` at any `B`. `E381`'s Step 0 stops until (a) and
(c) are here (E381 SPEC `:1523-1530`). This section carries all three. Shape
B, the three modules, every row and mutant not named below hold, and
`HopTable` gains no field.

**What moved, in place with line counts held:** the frontmatter `:7`; §1
`:51`; row P `:105`; the constraints `:121`; Step 1's constants `:181`,
`NodeLink` `:186`, `PeerView` `:187`, `BusHandles` `:188`, `HopTable` `:191`,
result sums `:192`, `node-link-bus` `:194`, the readers `:198`; Step 3's
`pool-bus-step` `:231` and `bus-offer` `:232`; Step 4's subjects `:240`; B1's
line `:381`; §5's follow-on `:484`. The catalog row
(`docs/elements/catalog.md:788`) names the view id, the pace and the reader.

### (a) The view id

- `bus-offer` takes the view's id from `next-local` through the local range's
  take both makers call (Step 1 `:193`, §17), after the pace and before
  `fd-dup`. One counter then issues every id local to the table, a local
  link's or a bus view's, each once for the table's life, and no view id
  equals a link id or another view's. The take refuses when `next-local` is
  `I64`'s largest value (§15), and `bus-offer` answers the `Sock` back with
  nothing sent. An id once taken is spent: a send that fails leaves a gap,
  and a gap names nothing.
- **Why the local counter.** The design asks *"one rising counter"*
  (`docs/arcs/parts/shrednet-SN18.md:2110`), and decision 11 is the rule for
  link ids (`:378`). A view id rides in no frame: this table fills `Heard`'s
  `peer` (`:189`), so no other node names it, which is what the local range
  holds. A count per bus would issue view 1 on every bus, and a consumer
  comparing `peer` alone across links, as an asker joining parts per view
  may (`SN18` §23 owed item 2, `:2118-2127`), would read two members as one.
  A new `HopTable` counter would add an eleventh field to every `hop-table`
  pattern in the three modules and in `E381`'s and `E403`'s defs (E403 SPEC
  `:536`, `:1015`) for a counter the table already holds. Decision 29
  (`docs/arcs/parts/shrednet-SN7.md:662`) and `SN18` decision 11 (`:378`)
  name links alone; each gains *"and a bus view's id"* at its next revisit
  (residue 4). No link id is reissued by a view taking from the counter.
- **Exhaustion.** 65535 to one below the top, shared with local links: §15's
  1.17 billion years at one id per 4 ms wake.
- **Pinned local ids.** A local id pinned in a table that joined a view counts
  the view. P6, P8, P10, `E381`'s G9 and `E397`'s F10 join none. B7's writer
  joins the reader's view before its second accept, so its accepted stream
  takes 65536; B7 names no id, and its readings hold.

### (b) The join pace

- **The helpers fit in part.** SN-74 put four pacing helpers in
  `hop-table.chiral` under link names (E403 SPEC `:526`, §15 `:1219`), the
  form of `SN29` decision 7's relink pace
  (`docs/arcs/parts/shrednet-SN29.md:299`): `node-link-backoff-cap` 1024,
  `node-link-wait-after` (a wait doubled per try within a cap span and halved
  once per whole cap span calm), `node-link-share-of` and
  `node-link-put-off`. The first two are the pace a join needs: a member that
  leaves and rejoins at once doubles the bus's wait, and a calm bus forgets
  it. The last two spread this node's own retries across its rows, keyed by a
  party and a declared id. A joiner has neither before it joins, and the
  receiving table needs no spread, since every joiner waits for the one
  instant the bus holds. They stay `E403`'s.
- **Build order.** `E403`'s step 3 adds the four to `hop-table.chiral` after
  this element builds (row T; E403 SPEC `:520-526`). The first two now land
  at Step 1 here (`:181`), at `E403`'s text; `E403`'s step 3 confirms them
  and adds the other two, owed to its revisit (residue 2).
- **The rule.** `BusHandles` gains `(join-wait I64)` and `(join-last I64)`, 0
  and -1 at `node-link-bus`'s cons (`:188`, `:194`). `bus-offer` takes `now`
  in milliseconds from its caller, as `hop-table-wake` does (row J, `:99`),
  and reads `s`, the bus link's plan span (`beat-span` of its beat, 4 ms at
  `node-link-plan-local`, E347 SPEC `:154`, `:160`), by the walk
  `hop-table-link` makes. When `join-last` is 0 or above and `now` is below
  `join-last + join-wait · s`, it answers a paced arm with the `Sock` and that
  instant, nothing taken, sent or moved. Otherwise the take, `fd-dup` and the
  send run as `:232` states. On `sfd-ok` alone the pace moves: `join-wait`
  becomes `node-link-wait-after join-wait j`, `j` the whole cap spans since
  the last join, `(now - join-last) / (node-link-backoff-cap · s)`, or 62 at
  the first, and `join-last` becomes `now`. The paced arm, the take's
  refusal, `fd-dup-err`, `sfd-err` and `sfd-cut` move neither field.
- **What it bounds.** On the local plan a burst's first eleven joins are
  admitted within 1023 beats, 4,092 ms, at gaps of 1, 2, 4 and on to 512
  beats, then one per 1024 beats, 4,096 ms, while joins keep coming; two calm
  cap spans halve the wait. A member that lies, leaves and rejoins gains one
  fresh view per 4,096 ms after its first eleven, each lie one retry for the
  asker (`SN18` §23 item 6 (ii), `:2072-2078`). A record that follows a
  member across views stays `SN33`'s (`docs/arcs/shrednet-arc.md:201`).
- **Order.** The paced arm names its instant, and the program holding the
  join listener (`pool-bus-protocol`'s column; no library def accepts a join,
  `docs/arcs/parts/shrednet-SN14.md:248`) accepts at it: it lends the
  listener to the wake with that instant as its caller's instant (§16) and
  calls `sock-accept` once the instant is reached and the mark is true. The
  kernel queues a connect at the tail of the listener's queue
  (`LXAFUNIXC:1707`, in `unix_stream_connect` from `:1546`) and
  `unix_accept` takes the head (`:1776`), so joiners are admitted in arrival
  order and a member that reconnects waits behind every joiner already
  queued. A program that accepts early gets the paced arm and its `Sock`
  back; the pace still holds, and only the order is lost. The bus subjects
  accept at the instant.
- **Named limits.** An honest burst is paced with the liar: a bus whose
  members start together admits its eleventh about 4.1 s after its first,
  then one per 4.1 s. A joiner that fills the listener's queue past its
  backlog makes later connects wait or answer `EAGAIN` (`LXAFUNIXC:1620-1625`,
  the bound `:301`), and the pace lets that queue grow while it holds. A
  share per joiner needs an identity before the view, and the peer's uid is
  shared by honest programs of one user (FD-258 §4); `SN33`'s key upgrades
  both in place.

### (c) The reader

- `nl-bus` gains `(live-views (List I64))` after `cursor`, `nil` at
  `node-link-bus` (`:186`, `:194`). `pool-bus-step` rewrites it whole once per
  step, after the scan's closes (decision 13), the joins that turn `pv-live`
  and the departures (decisions 17 and 18), from the `pv-live` views of that
  bus's `BusHandles`, in view order (`:231`). That is its one write, and a
  `pv-pending` view is never in it. `hop-table.chiral` cases no `buses`
  (`:188`), so the copy on the arm is how a def generic in `B` reads a view's
  life. Its length is the bus's live views, and no room bounds it (residue 3).
- `hop-table-view-live`, generic in `B r v k g`, a bus link id, a view id and
  the table: the vector's walk, as `hop-table-dialed`'s (`:198`), answering
  `HopTableViewLiveR`'s one arm, `hop-table-view-live-read (live Bool) (1 t
  …)`, `true` only for a live `nl-bus` of that id whose `live-views` holds the
  view id, and `false` for a pending or closed view, a view of another bus,
  view 0, a stream or tether link and no such link; the table rebuilt. The
  one-arm form is `HopTableDialedR`'s (`:192`). This is `SN18` §23 owed (c)
  (`:2113-2117`), the reader `E381`'s `hop-table-fail` tests at step 2b and
  threads its drop through (E381 SPEC `:1506-1515`).
- Every `nl-bus` case in the three modules binds `live-views` and rebuilds the
  arm with it unchanged, as §17 has every `nl-stream` case bind `dialed`.
  Only `pool-bus-step` writes it and only `hop-table-view-live` reads it. A
  query, as §17's: `HopTableLinkR`'s fields stay fixed (`:1054-1056`).

### Consumers, re-checked against a view id never reissued and a paced join

1. `E381`. Step 0 finds (a) and (c) here (E381 SPEC `:1523-1530`), and the
   reader takes the bus link id, the view id and the table, as design §23's
   face calls it (`docs/arcs/parts/shrednet-SN18.md:2093-2100`). Its P10 and
   T26 (`:1531-1542`) join V and V2 by `bus-offer`, which now takes `now`:
   the second join on one bus comes one bus beat, 4 ms, after the first, and
   the success arm carries each view's id beside the `Heard`'s `peer`. Owed
   to its revisit: those calls read with `now`.
2. `E391` and `E402`. A part's view is unique in the table for its life, so
   an asker joining parts per view may compare `peer` alone. Nothing breaks.
3. `E397`. Its subjects make `nl-bus` by `node-link-bus` (E397 SPEC `:206`)
   and join no view; its replay cache is per link. Nothing breaks.
4. `E403`. The two helpers land here; its step 3 (`:526`) confirms them and
   adds `node-link-share-of` and `node-link-put-off`. `hop-table-relink`'s
   binders (`:536`) and `:1015`'s ten fields hold, since `HopTable` gains no
   field. Owed to its revisit.
5. `E408`. Its pacing row (E408 SPEC `:92`) reads the two helpers from this
   SPEC and the other two from `E403`'s; it builds after both. A citation,
   owed to its revisit.
6. `E379` and `SN14`. No library def accepts a join (`shrednet-SN14.md:248`);
   the program that does accepts at the paced instant. No crossing moves:
   `bus-offer` names `fd-dup` and `sock-send-fd` as before, and C2 holds.
7. This SPEC's bus subjects. Every `bus-offer` call takes `now`. B5's two
   joins on one bus come one bus beat apart; W5 and B1 to B7 make one join
   per bus, admitted at once.

**SN-79, not carried here.** `SN50` §8 (`docs/arcs/parts/shrednet-SN50.md:601-606`)
gives `StreamOrigin`'s dial arms a `DialedSock`, moves `node-link-stream` to
`sock-link.chiral` and keeps the local range's take in `hop-table.chiral`,
*"called by both makers"*. Its revisit of this SPEC is another stage's.
Collisions: it edits `:186` and `:193`; this section edits `:186` in
`nl-bus`'s arm alone and leaves `:193`. The take gains a third caller,
`bus-offer` in `pool-bus.chiral`, which reaches `hop-table.chiral`'s defs as
the moved maker will. SN-79 moves P10's fixtures to a dialed listener
(`:689-692`); no row added here makes a stream at a dial origin.

### Rows added to §4

Each pinned whole at implement time, in `ht-join-subject` (Step 4 `:240`),
one process, its tables joined over socketpairs as `E381`'s P10 measures (E381
SPEC `:1531-1538`), `T` an instant the subject chooses and `s` 4:

- **B8** view ids. A table S at `(BusHandlesVec node-link-crypto-form)` from
  `next-link` 1 and `next-local` 65535, its bus link 1 by `pool-bus-open`, and
  two member tables, each `pool-bus-open`ed, joined to it both ways:
  `bus-offer` of V's `Sock` at `T` answers sent with view 65535; V2's at
  `T + 3` answers paced with `T + 4` and its `Sock`, and at `T + 4` sent with
  65536; `node-link-stream` at `stream-origin-accept` answers 65537; a `Sock`
  J whose far end stays silent, offered at `T + 12`, sent with 65538. After
  V's member closes its join `Sock` and S runs one `pool-bus-step`, a `Sock`
  offered at `T + 28` answers sent with 65539. A table at `next-local`
  9223372036854775807 with its bus open answers a `bus-offer` with its
  `Sock` back and nothing sent.
- **B9** the pace, on a table S2 with one bus open, every `Sock` a socketpair
  end whose far end the subject holds silent: a join at `T` sent; one at
  `T + 3` paced with `T + 4`; a `Sock` whose far end the subject closed first,
  offered at `T + 4`, the send's refusal with its `Sock` back; the held one
  at `T + 4` sent. Then eleven joins, each offered 1 ms before the instant the
  pace names, answered paced with that instant, then offered at it and sent:
  the twelve admitted gaps from the first read 1, 2, 4, 8, 16, 32, 64, 128,
  256, 512, 1024 and 1024 beats. A join 8192 ms after the last is sent; one
  2047 ms after that answers paced with the instant 2048 ms after it, and at
  that instant is sent.
- **B10** the reader, on S of B8 after J is sent and before V's member
  closes: `hop-table-view-live` of (1, 65535) and (1, 65536) `true`; of
  (1, 65538), J pending, `false`; of (1, 0) `false`; of (65537, 65535), the
  stream link, `false`; of (9, 65535) `false`. A frame V's member writes is
  heard at S with `link` 1 and `peer` 65535. After V's member closes its join
  `Sock` and S runs one `pool-bus-step` (decision 17, `:231`), (1, 65535)
  `false` and (1, 65536) `true`.

| # | edit | breaks | red set |
|---|---|---|---|
| M64 | `bus-offer` takes the view id from a count kept per bus from 1, in place of the local take | a view id issued once per bus, two members read as one by `peer` | B1, B6, B8 |
| M65 | `bus-offer` reissues the id of the last view closed on its bus | a departed member's record falls on a newcomer | B8 |
| M66 | the pace test dropped | a liar rejoins at once, one lie per join | B8, B9 |
| M67 | `join-wait` held at one beat | the pace never grows under churn | B9 |
| M68 | a paced arm or a refused send moves `join-last` | an early offer pushes the next join back | B8, B9 |
| M69 | `hop-table-view-live` ignores `live-views`, `true` for any view of a live bus | a closed or pending view recorded | B10 |
| M70 | `pool-bus-step` rewrites `live-views` before the joins and departures | a closed view reads live for a step | B10 |
| M71 | the rewrite takes `pv-pending` views too | a view that never mapped reads live | B10 |
| M72 | `hop-table-view-live` ignores the link id, `true` when any bus holds the view | a view read live on another link | B10 |
| M73 | `j` taken as 0 at every join, so the wait never decays | a calm bus keeps a churn's wait for its life | B9 |

Each traced: M64 turns V's id to 1 and the stream's to 65535, and the
`peer` B1's and B6's pinned lines print from 65535 to 1; M65 turns the
last join to 65535; M66 sends V2 at `T + 3` (B8) and every early offer (B9);
M67 sends the early offers from B9's second gap on; M68 has V2's paced offer
at `T + 3` push the join at `T + 4` back (B8), and B9's refused send push the
held one back; M69 turns (1, 65538) and (1, 0) `true`; M70 leaves (1, 65535)
`true` after the closing step; M71 turns (1, 65538) `true`; M72 turns
(65537, 65535) and (9, 65535) `true`; M73 has the paced answer after the
calm join name 4096 ms in place of 2048. Each is a mutant of `pool-bus.chiral`
(M64 to M68, M70, M71, M73) or `hop-table.chiral` (M69, M72), its needle fixed at
implement time and checked once by the front end (§3 step 5). Earlier pins
that move, since the take is shared and the subject holds three views: M53
(the take leaves `next-local`) also turns V2's id to 65535, and M54 (its top
check cut) sends at the top, so their red sets are P6, P8, P10, B8 and P6,
B8; M27 (the join `Sock`s left out of the wake's vector) leaves V never live,
B5, B10; M57 (the join `Sock`s restored in lent order) closes another view
than V at B10's last step, B5, B10. M52 is the makers' choice of take and
holds at P6, P8, P10. Every other row stays green under M64 to M73, B1 and B6
under M64 aside: no other row prints a view id, calls `bus-offer` twice on one
bus within its wait or reads `hop-table-view-live`.

**Step 0** adds nothing outside this SPEC: the two helpers are Step 1's.

**Probes owed**, none run (builds and probes are on hold on this VM): Q21,
`E381`'s P10 form (one process, member tables over socketpairs joined both
ways, both views live, a frame heard with its `peer`), with `bus-offer`
taking `now` and its success arm carrying the id; one measurement serves
both SPECs. Q22, `hop-table-view-live`'s walk over an `nl-bus` holding a
`(List I64)` field, at `Unit` and at `(BusHandlesVec node-link-crypto-form)`,
and `pool-bus-step`'s rewrite of it from `buses`. Each at Step 1's check; a
refusal stops the run, and Q21's fallback is the two-process pair (Step 4
`:254-256`) with a second reader, weighed by a revisit with this SPEC as
trigger.

**Size.** Step 1 grows by about 30 lines (the two helpers, the field at each
`nl-bus` case, the query, its walk and sum), Step 3 by about 40 (the pace, the
id, the rewrite), Step 4 by about 70 (`ht-join-subject`), the judge by about
25 (B8 to B10, ten pins).

### Position

For the session to append to [[banks/attack-position]]; this run edits this
SPEC and `records/shrednet.md` alone.

| class | CWE | held by |
|---|---|---|
| a departed member's record or frame falling on a newcomer under a reissued view id | 672 | construction: one counter for every local id, never reissued (B8; M53, M64, M65) |
| one view id naming members of two buses | 694 | construction: the counter is the table's; the reader reads the link id (B10; M64, M72) |
| a liar rejoining at once under fresh views | 799 | construction: the pace, one view per 4,096 ms after the first eleven (B9; M66 to M68, M73); a record across views is `SN33`'s |
| a liar taking the paced instant ahead of waiting joiners | 362 | the kernel's queue, in arrival order, when the program accepts at the instant; named limit for a program that accepts early |
| a joiner filling the join listener's queue while joins are paced | 400 | named limit: the kernel's backlog bound; `SN33`'s key upgrades it |
| a closed view's records filling `E381`'s room | 770 | construction with `E381`: the reader answers a closed view `false`, so the drop removes it (B10; M69, M70) |
| a joiner holding many views, each a `Sock` and a mapping | 770 | owed: residue 3 |

### Residue

1. `E381`: P10's and T26's `bus-offer` calls take `now`, the second join on a
   bus one beat after the first; its Step 0 finds (a) and (c).
2. `E403`: its step 3 confirms `node-link-backoff-cap` and
   `node-link-wait-after` and adds the other two. `E408`: its pacing row's
   citation.
3. A joiner holding views. No room bounds a bus's views and no deadline ends
   a pending one (`SN7` decision 18, `docs/arcs/parts/shrednet-SN7.md:387`).
   The pace bounds their growth to one view per 4,096 ms on the local plan,
   each holding a `Sock` and, once live, a 79,332-byte mapping, so a node at
   a 1024-descriptor limit runs out in about 70 minutes; and one member's live
   views, each lying once, can fill `E381`'s room of 256 records. A room
   bounds both and a joiner can fill it; a deadline ends a silent pending
   view and leaves live ones. A fork with costs either way, for the session
   to register in `records/author-calls.md`, then a revisit of this SPEC with
   `SN7` decision 18 as trigger.
4. Design texts: `SN7` decision 29 (`:662`) and `SN18` decision 11 (`:378`)
   gain *"and a bus view's id"*; `SN7` decision 18 (`:387`) gains the pace and
   the paced arm. Their revisits.
5. The ledger row (`docs/elements/ledger.md:610`) re-spelled with B8 to B10
   and M64 to M73 at the next ledger pass.
6. The position classes above, appended to the bank by the session.
7. A `pipeline-audit` SPEC re-audit: §20.

**Prior art.** The reissued id: seL4 makes badge reuse a named step that
cancels sends in flight under the old holder (SEL4MAN:3929-3930, FD-258 §1);
QUIC issues connection ids in one rising sequence (RFC9000:1345, FD-53 at
`records/findings.md:1348`); FD-237 (`:6741`) names a pid's reuse window,
which `SO_PEERPIDFD` closes. The rejoin: gossipsub keeps a score across a
disconnect so a peer cannot reset it by leaving (GOSSIPSUB11:212-213), and
Bitcoin Core states that discouragement does not stop a peer reconnecting
from another address (BTCBANMAN29:47-50), both FD-258; the pace is `SN29`
decision 7's for a relink, applied at the receiving table. Queries of
`records/findings.md` for `accept queue`, `listen queue` and `join rate`
matched nothing; `token bucket` hit FQ-CoDel's scheduler (`:3614`), and
`backlog`, `churn`, `admission` and `rate limit` hit rows off the question.
A listener's connection-rate limit in a published system (Tor's DoS
mitigation, a web server's per-client limit) stays unpinned and owed.

## 20. SPEC re-audit, 2026-11-23, after SN-81

**PASS, text-level.** No author-tier FLAG; status `:6` stays `audited`. Read
against `SN18` §23 and §24 and `E381`'s SPEC §19 and §20; no probe, no
compiler, no `contain.sh`, no `pack.py` bundle. Lines 1 to 1884 keep their
count, so every citation into them holds its line.

- **Citation truth.** §19 reads in place: `records/author-calls.md:833` (the
  ruling, quoted verbatim); `records/findings.md:7076` (FD-258), `:1348`
  (RFC9000:1345 under FD-53), `:6741` (FD-237), `:3614`; `SN18` `:378`,
  `:1982-2195`, `:2072-2078`, `:2093-2100`, `:2108-2117` with `:2110` and
  `:2113-2117`, `:2118-2127`, `:2197-2239`; E381 SPEC `:1479-1649`,
  `:1506-1515`, `:1523-1530`, `:1531-1538`, `:1531-1542`; E403 SPEC
  `:520-526`, `:536`, `:1015`, §15 at `:1219`; E408 SPEC `:92`; E397 SPEC
  `:206`; E347 SPEC `:154`, `:160`; `SN7` `:387`, `:662`; `SN29` `:299`;
  `SN14` `:248`; `SN50` `:601-606`, `:689-692`; the arc's `:201`; this SPEC's
  `:99`, `:181`, `:186` to `:198`, `:231`, `:232`, `:240`, `:254-256`,
  `:1054-1056`; LXAFUNIXC:301, :1546, :1620-1625, :1707, :1776;
  SEL4MAN:3929-3930, GOSSIPSUB11:212-213, BTCBANMAN29:47-50, each in its pin.
  Each in-place line §19 names carries its change, and the catalog row names
  the view id, the pace and the reader. FIX: `E381`'s P10 and T26 were cited
  to `:1545`; G26 opens at `:1543`, so `:1531-1542`.
- **Code-forces honesty.** No shape the design settled was re-decided. The
  key, the reader's face and the owed items are `SN18` §23's; the counter's
  home is the SPEC's under *"one rising counter"* (`:2110`), its reason
  stated beside the two forms refused, and the design texts that name links
  alone are named owed (residue 4). The pace's rate is the SPEC's to fix
  (`:2111-2113`). Every target opened: `SendFdR`'s three arms
  (`lib/ports/sock.port:61-64`), `beat-span` (E347 SPEC `:154`), the helpers
  at E403 SPEC `:526`, the kernel's queue in its pin. What no probe measured,
  a `(List I64)` field on `nl-bus` and the one-process join, is Q21 and Q22,
  owed.
- **Plan sizing.** Steps 1, 3 and 4 grow and stay one commit each, every
  `lib/` and `prog/` step a leaf under the build rule.
- **Gate soundness.** Every B8 to B10 reading class has a mutant: B8's ids
  M64, M65, M53, its paced reading M66 and M68, its top M54; B9's early
  offers M66, the ramp M67, a refused offer M68, the calm decay M73; B10's
  pending and zero readings M69 and M71, the close M70, the link M72. FIX:
  the calm decay had no mutant; M73 added. FIX: M64 also turns the `peer` B1
  and B6 print, so its red set is B1, B6, B8 and the green claim says so.
  FIX: M67's first changed reading is B9's second gap. FIX: the burst limit
  named the twelfth join at 4.1 s; the eleventh is admitted at 1023 beats and
  the twelfth at 2047. M27 and M57 re-pinned to B5, B10, and M53 and M54
  gain B8, each traced.
- **Residue.** Every `E#` named is minted: `E347`, `E379`, `E381`, `E391`,
  `E397`, `E402`, `E403`, `E408`. `SN7`, `SN14`, `SN18`, `SN29`, `SN33` and
  `SN50` are designs or roster rows. Residue 3 is a fork with costs either
  way, put to the session to register; it binds no reading here.
- **Prior art.** §19's: seL4's badge reuse, QUIC's rising ids, gossipsub's
  retained score, Bitcoin Core's stated limit, `SN29`'s relink pace, the
  kernel's accept order. A listener's connection-rate limit stays owed.

Five FIXes, no FLAG. **AUDITED**; the frontmatter stays `audited`. Q21 and
Q22 are owed before Step 1's defs, with Q9 to Q20. `E381`'s Step 0 now finds
(a) and (c) here.
