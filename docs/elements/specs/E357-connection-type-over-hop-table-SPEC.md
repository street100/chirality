---
element: E357
slug: connection-type-over-hop-table
title: "**The connection type over the hop table: one linear connection naming its first link, REACH-MODEL's Table as HopTable owning every link's …"
design: arcs/parts/shrednet-SN7.md
status: blocked
updated: 2026-11-19
---

# E357 SPEC: **The connection type over the hop table: one linear connection naming its first link, REACH-MODEL's Table as HopTable owning every link's …

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/shrednet-SN7.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

> **Blocked, 2026-11-19.** §2 row F: `hop-table-forward` as the design writes
> it (`docs/arcs/parts/shrednet-SN7.md:354`, decision 21 at `:390`) puts an
> onward typed at the view's generic pair `(n h)` on an outbox typed at the
> arm's literal pair, and the checker refuses that put (probe Q2,
> `load: type mismatch`). No bridge exists: `payload-make` re-makes a payload
> at a literal pair from its bytes, and nothing re-makes an `OnwardParcel`,
> whose one eliminator is `enc-onward` (`E358` decision 17). That is a
> `revisit` of the design with this run as the trigger. Every other target
> admits Shape B; §3 and §4 are written for them and hold the forward's step,
> rows and mutants until the revisit settles its face.

## 1. Deliverable

- **After this runs:** `lib/protocol/shrednet/hop-table.chiral`, a `(cat A)`
  module, holds the link sum, the hop table, the linear connection, the heard
  queue of views and the pure transitions over them, and
  `lib/protocol/shrednet/hop-table-io.chiral` holds the one-wake step and every
  call of a crossing. Two programs over a socketpair exchange parcels through
  `connection-put`, `hop-table-step` and `connection-hear`, each frame written
  at a due beat, a short write finished at the next, every decoded frame read
  once by `parcel-audience`, and two members of a bus hear each other through
  the ring. Phase 159 (`tools/test/hop-table.sh`, native judge
  `prog/gate-hop-table.chiral`) reads its rows green and each run mutant at
  its pinned red set.
- **Chosen shape:** Shape B (design §5, `docs/arcs/parts/shrednet-SN7.md:302-305`):
  one closed link sum whose arms fix their pair, the hop table holding every
  link in one monomorphic linear vector, and a linear connection naming its
  first link. The face is the design's sketch (`:312-335`) and prose
  (`:337-364`), as revised by SN-04 and SN-05 (`records/shrednet.md`), with the
  constraints of §2. The decisions are the design's table (`:370-396`).
- **Non-goals:** the six crossings (`E356`); the codec and the audience views
  (`E354`, `E358`); the beat and the outbox (`E347`); the router, its `Way` and
  the fields `SN18` adds to `HopTable`; whether to forward a heard hop and its
  replay cache (`SN19`); the tether's establishment (`SN29`); the connection's
  other parts and printed form (`SN40`); the module split per kind of sending
  (`SN14`); `time-mono`'s routing (`clock/TI2`). No `lib/typing/` change, no
  compiler generation: both modules are leaves.

## 2. What the code forces

Read 2026-11-19 at `c622aedc`. Three probes ran on the promoted
`bin/chirality-bin` (sha256 prefix `8f612321`) under
`tools/contain/contain.sh -m 1024`, sources in
`/tmp/claude-0/-workspace-chirality/74287982-7738-46f4-b880-89fe29afb9cc/scratchpad/e357p/`,
outside the tree, resolved by `chirality_blob_file "<overlay>:lib:prog"` over an
overlay holding `E341`'s kind, `E351`'s module, `E354`'s and `E358`'s Step 1
text (the overlay `E358`'s SPEC run measured with), a stand-in for `E347`'s
`beat.chiral` at its SPEC's signatures with a flat list body, and a probe-sized
`hop-table.chiral`. **Measured, unpinned.**

| # | form | result |
|---|---|---|
| Q1a | the design's face as sketched: `LinkWire`'s outbox field and `Heard`'s arms naming `parcel-crypto-form` | `load: data-group: unknown name parcel-crypto-form`; with that fixed, a driver data naming `node-link-crypto-form` fails the same way |
| Q1 | every data indexed per part, `(l CryptoForm)` and `(p CryptoForm)`, the defs instantiating `node-link-crypto-form` and `parcel-crypto-form`; `(module protocol/shrednet/hop-table (cat A) (alt upper))` importing `ports/sock`, `ports/pool`, `ports/fd`; a stream, a bus over `(Pool 79200)` and a tether link in one linear `NodeLinkVec` inside a linear `HopTable`; a 2048 B payload put by a generic `connection-put` on a `(2048 8)` connection to the stream link (queued) and to the tether link (refused by the re-make, `connection-gone`); the stream's frame built from `beat-fill` and `enc-parcel`, written by `sock-send`, read at the peer, decoded by `dec-parcel` and read by `parcel-audience` as `pa-destination`, queued as `heard-local-destination`; every handle closed once | loads and runs, **exit 25** (4000 + 111 + 1 + 2 + 7 mod 256: the destination arm, the three closes, both sources released, byte 5 of the payload), peak 34 MB |
| Q1f | Q1's module with `(extern ht-fence-x (=> I64 I64))` appended | `load: module protocol/shrednet/hop-table declared (cat A) -- correctness by proof -- but reaches the crossing ht-fence-x (a crossing is an admitted hole; this module is B or C)` |
| Q2 | a def generic in `(w n I64) (w h I64)` putting `(ob-onward o)`, `o : (Onward k n h)`, on a `(List (Entry k 2048 8))` after the test `(and (=i n 2048) (=i h 8))` | `load: type mismatch` |

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| A. the data's indices, design face `:312-335`, `Heard` at `:353` | `LinkWire`'s outbox `(Outbox l (OutboxParcel parcel-crypto-form n h))`, `Heard`'s arms at `parcel-crypto-form`, one `(l CryptoForm)` per data | a data field naming a global constant fails in the data group (Q1a): data are elaborated before any `def`. `SN1` decision 6 already rules the form, *"one `CryptoForm` parameter per part, fields indexed by those parameters"*, and *"a field naming a concrete index does not"* (`docs/arcs/parts/shrednet-SN1.md:258`) | **constrains:** every data holding a parcel, a payload, a view or the table takes `(l CryptoForm)` for the link part and `(p CryptoForm)` for the parcel part; `Connection` keeps its own `(l CryptoForm) (n I64) (h I64)`; each result sum carrying the table takes the link and parcel parts beside the connection's. Every def instantiates `node-link-crypto-form` and `parcel-crypto-form`. Q1 loads and runs in this form |
| B. the link part's constant, decision 25 (`:394`) | `hop-table.chiral` owns one constant for the link part | `E341`'s rule: a constant is the four-item `(def <part>-crypto-form CryptoForm insecure)`, its `<part>` the part's spelling as `SN41` rules it (`docs/arcs/parts/shrednet-SN1.md:254`; `E341` SPEC `:140-151`); `SN41` spells the link type `NodeLink` | **constrains:** `(def node-link-crypto-form CryptoForm insecure)`, the module's one `insecure` |
| C. the `(cat A)` fence, `lib/module/loader.chiral:283-303` | the pure module crosses nothing; `hop-table-io.chiral` holds every crossing (`:308`) | the fence refuses a `(cat A)` module that binds a crossing (`sh-cat-crosses`, *"the module binds x"*); importing a `.port` binds nothing in the importer (Q1 loads), and a bound extern is refused (Q1f). No `(cat A)` module in `lib/` imports a port today | agrees: `hop-table.chiral` imports `ports/sock`, `ports/pool`, `ports/fd` for the types alone; the fence row F1 holds it, as `E347`'s does |
| D. `E347`'s face, its SPEC step 1 (`docs/elements/specs/E347-emission-discipline-connection-put-enqueues-SPEC.md:115-162`) | the outbox at `OutboxParcel` (SN-07) | `beat-fill` answers `fill-parcel (parcel P) box` with no source (`:131`, `:145-149`), and `outbox-drain` answers a source's list (`:150-153`) | **constrains:** `ob-parcel` carries its source, `(ob-parcel (source I64) (p (Parcel p n h)))`, so a built frame knows its source for `connection-close` and for the step's close of a hung-up link. `ob-onward` carries none; it is under source 0 by construction. The heard queue is `E347`'s two-list FIFO, through `outbox-fifo-push`, `outbox-fifo-pop`, `outbox-fifo-count` and `outbox-fifo-list` (`:133-138`), generic in `A`; no helper data here |
| E. `E358`'s face, its SPEC step 1 (`docs/elements/specs/E358-audience-views-one-reader-parcels-SPEC.md:127-226`) | `parcel-audience` at `(w n) (w h)`, the views, `enc-onward`; the onward read by casing the view until `N54` (decision 21's named gap) | `parcel-audience` is the one reader of slot 0 and answers the four arms (`:178-200`); SN-06 adds `hop-view-onward`, the view's eliminator for its onward (`:212-213`, `records/shrednet.md` SN-06) | agrees, and the named gap is closed: no def here cases `HopView` or `OnwardParcel` |
| **F. `hop-table-forward`**, design `:354`, decision 21 (`:390`) | pure; a `(HopView parcel-crypto-form n h)` and the table; the view's onward put as `ob-onward` on the outbox of the link `hop-view-next` names, *"after checking that link's arm against `(n, h)`"* | each arm's outbox is typed at its literal pair (Shape B, decision 2 at `:371`), and an onward at the generic `(n h)` does not inhabit `OutboxParcel p 2048 8` after a run-time test of `n` and `h` (Q2). `connection-put` crosses the same gap by re-making the payload from its bytes through `payload-make` (decision 4 at `:373`, P1), but no def re-makes an `OnwardParcel` at a literal pair: `onward-parcel` is its constructor, open only until `enforcement/N54`, and `enc-onward` its one eliminator (`E358` decision 17, `docs/arcs/parts/shrednet-SN12.md:263`). Holding `enc-onward`'s bytes instead is the design's refused Shape C (decision 21) | **refuses.** A revisit of `docs/arcs/parts/shrednet-SN7.md` decision 21 and its face, this run the trigger. The forms the revisit weighs are its to choose: the forward taking the view at a literal pair (a `Heard` hop arm, or one def per pair), or a re-make at a literal pair inside `parcel.chiral` (`E358`'s module, which keeps the constructor after `N54`), which would also be a revisit of `shrednet/SN12`. §3 and §4 hold the forward's step, rows and mutants until then |
| G. `connection-close` and the unsent parcels, `:347-350`, `HopTable`'s `unsent` field (`:333`) | answers the unsent parcels *"in an arm per pair"* | an outbox drains at its arm's literal pair; a link closed by the step leaves no arm to read its pair from | **constrains:** `HopTable` holds two fields, `(unsent-local (List (Pair I64 (Parcel p 2048 8))))` and `(unsent-tether (List (Pair I64 (Parcel p 1024 8))))`, field binders and no new name; `ConnectionCloseR` has `connection-closed-local` and `connection-closed-tether`, chosen by the link's arm when it is in the vector, else by which field holds the source, else `connection-closed-local` with `nil` |
| H. the links' entry into the table | *"this row's link constructor"* reads `E347`'s canonical values (`E347` SPEC `:67`); the design names `node-link-bus` alone (`:359`, catalog row) | `nl-stream` and `nl-tether` take a `Sock` and an id, and ids come from `next-link` | **constrains:** two pure defs beside `node-link-bus`, `node-link-stream` and `node-link-tether`, each taking a `Sock`, a plan and the table and answering `node-link-made` with the new id; the names follow `node-link-bus` and the arm words, none coined |
| I. the poll, decision 9 (`:378`); `lib/runtime/poll.chiral:43-92` | the numbers packed into `nb-poll`'s cell in the pure builder's form, `POLLIN` alone | `poll-fds` builds the cell, calls `nb-poll` and scans it (`:81-92`); `decode-revents` answers `c-err` over `c-hup` over `c-in` (`:32-38`); the module imports `ports/sock` and `lowering/tal/bytes`, whose defs name no crossing but `nb-poll`, and `E261` charges the crossings stored defs name (`lib/typing/port-gate.chiral:1-20`) | **constrains:** `hop-table-io.chiral` imports `runtime/poll` and calls `poll-fds`; `c-hup` and `c-err` are read as ready, so the read answers `rs-closed` or the error and the step closes the link. `E298`'s region-buffer cell is unbuilt; the raw cell stands, with its cell defect `memory-discipline/M16`'s |
| J. the clock, decision 11 (`:380`); `lib/ports/clock.port:17-32`; `docs/arcs/clock-arc.md:147` | the monotonic read `clock/TI2` routes, through the porttype that row names | `time-mono` on `Clock` answers `TimeR` (`time-r ms`, `time-err errno`, the `Clock` on both) and is routed to no floor; `clock/TI2` is open and unminted, and names `Timer` for the supervisor's reads | **constrains:** `hop-table-step` takes the handle and the read `TI2` lands, converts to milliseconds once, and hands `now` to `hop-table-wake`, a def this SPEC adds so the gate drives the wake at chosen instants (SN9's *"one wake"*); a `time-err` answers `hop-table-clock-err` with the table and the handle. Step 0 stops unless `TI2` has landed |
| K. the write and read crossings, `E356` (`docs/elements/specs/E356-hop-tables-crossings-send-receive-SPEC.md:18-33`, in draft) | decisions 5, 7, 9, 14, 19 | `SendSomeR` (`ss-sent`, `ss-again`, `ss-closed`, `ss-err`), `RecvSomeR` (`rs-bytes`, `rs-again`, `rs-closed`, `rs-err`), `SockNumberR`, `PoolViewWordR`, `FdDupR`, the handle on every arm | agrees, against the draft; step 0 reads the landed face and takes its spellings |
| L. the bus crossings, `E349` SPEC `:386-398`, `E199` SPEC `:407-410`, `E339` SPEC `:514-523` | decisions 12, 18 | `pool-create` answers `pool-r` with the `Pool` and `Fd`; `pool-map` five arms, the `Fd` on each; `pool-view-read` and `pool-view-close`; `SendFdR` (`sfd-ok`, `sfd-err` with both handles, `sfd-cut`); `RecvFdR` five arms, the `Sock` on each | agrees |
| M. the cursor's two loads, decision 13 (`:382`) | *"the SPEC confirms `optimize` moves no load or store across one on an effectful def"* | `optimize` is `dead` after `fold` (`lib/lowering/upper/optimize.chiral:273`); `droppable?` drops only a const, a prim, a `blen`, a `bget` and a nullary constructor whose result is unused (`:174-181`), never an `i-call`; no pass reorders or merges instructions, and the header rules out reordered I/O (`:1-9`) | agrees: each `pool-view-read-word` is a call kept in program order |
| N. the frame lengths, `E354` SPEC `:213-215`, decision 12 (`:381`) | 2400 B local, 1376 B tether, 33 slots of 2400 B in `(Pool 79200)` | `parcel-length n h` is `h · parcel-slot-length + n + 16` | agrees: the module reads every length from `parcel-length` and spells only the ring's slot count |
| O. the linear forms, P1b, P3c (design `:151`, `:155`) | `NodeLinkVec` and `PeerViewVec` closed by threading one-field result sums | Q1 needed the same: a `let` binding an expression that consumes a linear field binder fails `field binder usage mismatch`; a constructor needs its indices from an expected type (`cannot infer type parameters of hop-table` until ascribed) | **constrains:** every close and every count threads a result sum; constructors are written under an expected type |
| P. names, `E342` (`docs/arcs/parts/shrednet-SN41.md:269-270`) | the design's names free (decision 27, `:396`) | re-grepped at `c622aedc` with `git grep -w` over `.chiral`, `.prog`, `.port`, `.sh`: the design's names and this SPEC's (`node-link-crypto-form`, `node-link-stream`, `node-link-tether`, `NodeLinkMade`, `node-link-made`, `hop-table-wake`, `BuiltFrame`, `built-none`, `built-frame`, `PeerViewVec`, `peer-view-nil`, `peer-view-cons`, `node-link-nil`, `node-link-cons`, every result sum and arm of step 1) have no site; `Connection` and `connection` occur only in comments and strings. No component is a component word and no whole name a bare word; field binders bind no top-level name | agrees. Subject prefix `hts-`, judge prefix `ght-`, both free |
| Q. `E341`'s live walk (its C9) | none | a constant naming `insecure` outside `lib/protocol/shrednet/` is a site (`E347` SPEC `:72`) | **constrains:** subjects and fixtures under `tools/test/samples/e357/`, each naming its index through the modules' constants; none spells `insecure` |
| R. the bounds census, `records/bounds-census.md:3-8` | none | every `str-sub` and `bslice` carries a verdict | **constrains:** the stream tail is cut by `parcel-copy` (`E354`), so no new `bslice` in either module, the subjects or the judge |
| S. the phase number | none | claims re-grepped at `c622aedc` over `docs/`, `records/`, `tools/`, `.planning/`, committed and working tree: 154 `E358` and also `E356`'s draft (a collision for those two), 155 `E213`, 156 `E359`, 157 `E198`, 158 `E360` (untracked). `Phase 159` occurs nowhere | **constrains:** Phase 159, re-grepped at step 0 |
| T. the build order, design `:500-504` | after the crossings, `E341`, `E342`, `E347`, `E350`, `E351`, `E354`, `E358`, `E349`, `E199`, `E339`, `clock/TI2` | `E350` built (`docs/elements/ledger.md:603`); `E199` building; `E339`, `E341`, `E342`, `E347`, `E349`, `E351`, `E354`, `E356`, `E358` SPECs, unbuilt; `clock/TI2` open and unminted. `E356` builds after `E199`, `E339`, `E349` (its step 0, `:212-219`); `E358` after `E354` after `E351` after `E341` after `E342` | **constrains:** `E342`, `E341`, `E351`, `E354`, `E358`; `E347`; `E199`, `E339`, `E349`, `E356`; `clock/TI2`; then this element. Step 0 checks each |

- **Constraints carried into §3:** per-part indices on every data; the one
  constant; the port imports under `(cat A)` and the fence row; `ob-parcel`'s
  source; `E347`'s FIFO for the heard queue; `hop-view-onward`, no casing; the
  two unsent fields and the close's arm choice; `node-link-stream` and
  `node-link-tether`; `poll-fds`, hang-up read as ready; `hop-table-wake`
  under `hop-table-step`; lengths from `parcel-length`; result sums threaded;
  `hts-` and `ght-`; samples under `tools/test/samples/e357/`; no `bslice`;
  Phase 159; the order of row T.
- **Refusals:** row F. `hop-table-forward` waits on a revisit of
  `docs/arcs/parts/shrednet-SN7.md` decision 21, and possibly of
  `shrednet/SN12`; the status is `blocked`.

**Prior art.** The design's rows stand at the pins it cites: libwayland's
non-blocking flush keeping its remainder (FD-206, `records/findings.md:6069`),
the fixed-interval send through `E347` (FD-94, `:3600`), and the seqlock's
second load with the SDM's order at 325384-093US (FD-219, `:6393-6397`). This
stage's fork is the forward's typing, a value at a run-time-checked index put
where a literal index is required. The tree's answer is a re-make from bytes
through a smart constructor (`payload-make`, `E351`); the published answer is
an equality witness or a singleton index (dependent pattern matching, as in
Agda's `Dec` and Idris's `DecEq`), which the language lacks. Queries over
`records/findings.md` this stage: `singleton`, `DecEq`, `equality witness`,
`smart constructor`; none matched. Owed research, unpinned: how Idris 2 or
Agda programs carry a run-time-checked length into a length-indexed buffer,
for the revisit to weigh.

## 3. Change plan (ordered, commit-sized)

### Step 0: the base check (writes nothing)

- **Change:** at the build's HEAD confirm, each by a named anchor:
  `lib/protocol/shrednet/crypto-form.chiral`, `payload.chiral`,
  `parcel.chiral` with `E358`'s text including `hop-view-onward`, and
  `beat.chiral` with `outbox-fifo-push`, `outbox-fifo-pop`, `outbox-fifo-count`,
  `outbox-fifo-list`, `outbox-drain`, `beat-due`, `beat-span`,
  `beat-canon-local`, `beat-canon-tether`, `outbox-canon`; `run_phase 138`,
  `139`, `144`, `151`, `152`, `154` in `tools/test/run-tests.sh`; in
  `lib/ports/`: `sock-send-some`, `sock-recv-some`, `sock-fd-number`,
  `sock-send-fd`, `sock-recv-fd`, `pool-map`, `pool-view-read`,
  `pool-view-close`, `pool-write-word`, `pool-view-read-word`, `fd-dup`, each
  lowered (its `crossing-wraps` row present); `clock/TI2` landed, its routed
  monotonic read named with its porttype and unit. Take every result arm's
  spelling from the landed `.port` files. Re-grep `Phase 159` and
  `run_phase 159`, the names of row P, and `hts-` and `ght-`. Confirm the
  revisit of row F has settled `hop-table-forward`'s face and this SPEC's
  step 1 and §4 carry it. Any miss stops the run and returns to the session.
- **Size:** none.

### Step 1: the pure module

- **Target:** `lib/protocol/shrednet/hop-table.chiral`, new.
- **Change:** a header naming the element, the design, decisions 1 to 4, 8,
  20 to 22, 25; that the module crosses nothing and the fence holds it; that
  each data takes the link part and the parcel part per `SN1` decision 6.
  Imports `prelude/prelude`, `prelude/list`, `prelude/maybe`, `ports/sock`,
  `ports/pool`, `ports/fd`, `protocol/shrednet/crypto-form`, `payload`,
  `parcel`, `beat`; then `(module protocol/shrednet/hop-table (cat A) (alt upper))`.
  The forms (`k` the link part, `p` the parcel part, both `CryptoForm`):
  - `(def node-link-crypto-form CryptoForm insecure)`.
  - `OutboxParcel ((f CryptoForm) (n I64) (h I64))`: `(ob-parcel (source I64) (parcel (Parcel f n h)))`, `(ob-onward (onward (OnwardParcel f n h)))`.
  - `BuiltFrame ((k CryptoForm) (p CryptoForm) (n I64) (h I64))`: `(built-none)`, `(built-frame (entry (Maybe (OutboxParcel p n h))) (bytes Bytes) (sent I64))`, the entry `none` for the idle frame.
  - `LinkWire ((k CryptoForm) (p CryptoForm) (n I64) (h I64))`: `(link-wire (box (Outbox k (OutboxParcel p n h))) (built (BuiltFrame k p n h)) (idle Bytes) (tail Bytes) (t0 I64) (last I64) (missed I64) (refused I64) (lapped I64) (dropped I64) (unopened I64))`; `idle` the idle frame encoded once at the link's making, `last` the index of the last beat written, -1 before the first.
  - `NodeLinkPlan ((k CryptoForm))`: `(node-link-plan (beat (Beat k)) (depth I64) (room I64) (budget I64) (heard-room I64))`; `node-link-plan-local` and `node-link-plan-tether`, `(NodeLinkPlan node-link-crypto-form)`, from `beat-canon-local` and `beat-canon-tether`, depth 16 and room 256 as `outbox-canon` holds them, budget 8, heard room 256.
  - `PeerView ((k CryptoForm))`: `(pv-pending (id I64) (1 s Sock))`, `(pv-live (id I64) (seen I64) (1 s Sock) (1 view (PoolView 79200)))`; `PeerViewVec ((k CryptoForm))`: `peer-view-nil`, `(peer-view-cons (1 hd (PeerView k)) (1 tl (PeerViewVec k)))`.
  - `NodeLink ((k CryptoForm) (p CryptoForm))`: `(nl-stream (id I64) (plan (NodeLinkPlan k)) (1 s Sock) (wire (LinkWire k p 2048 8)))`, `(nl-bus (id I64) (plan (NodeLinkPlan k)) (1 own (Pool 79200)) (1 fd Fd) (cursor I64) (1 peers (PeerViewVec k)) (wire (LinkWire k p 2048 8)))`, `(nl-tether (id I64) (plan (NodeLinkPlan k)) (1 s Sock) (wire (LinkWire k p 1024 8)))`; `cursor` the writer's next frame number `j` (decision 12). `NodeLinkVec ((k CryptoForm) (p CryptoForm))`: `node-link-nil`, `(node-link-cons (1 hd (NodeLink k p)) (1 tl (NodeLinkVec k p)))`.
  - `Heard ((k CryptoForm) (p CryptoForm))`: `heard-local-hop`, `heard-local-destination`, `heard-tether-hop`, `heard-tether-destination`, each `(link I64) (peer I64)` then `(view (HopView p 2048 8))`, `(body (Payload p 2048 8))`, and the same at `1024 8` (design `:353`); `peer` the bus view's id, 0 on a stream or tether.
  - `Connection ((l CryptoForm) (n I64) (h I64))`: `(connection (link I64) (source I64) (onward (List (refine I64 (>= 1) (<= 65534)))) (1 live Unit))`.
  - `HopTable ((k CryptoForm) (p CryptoForm))`: `(hop-table (1 links (NodeLinkVec k p)) (heard (Pair (List (Heard k p)) (List (Heard k p)))) (unsent-local (List (Pair I64 (Parcel p 2048 8)))) (unsent-tether (List (Pair I64 (Parcel p 1024 8)))) (next-link I64) (next-source I64))`; `next-source` starts at 1, so source 0 is never a connection's.
  - Result sums, each threading the table on every arm and every linear value given: `NodeLinkMade` (`node-link-made (id I64) (1 t …)`); `ConnectionOpenR ((l) (k) (p) (n) (h))` (`connection-opened (1 c …) (1 t …)`, `connection-open-no-link`, `connection-open-pair (n I64) (h I64)`, `connection-open-onward (id I64)`, `connection-open-long (len I64)`, each refusal with the table); `ConnectionPutR` (`connection-queued`, `connection-full (body (Payload p n h))`, `connection-gone (body …)`, each with the connection and the table); `ConnectionCloseR ((k) (p))` (`connection-closed-local (parcels (List (Parcel p 2048 8))) (1 t …)`, `connection-closed-tether (parcels (List (Parcel p 1024 8))) (1 t …)`); `ConnectionHearR ((k) (p))` (`connection-heard (entry (Heard k p)) (1 t …)`, `connection-heard-none (1 t …)`).
  - `node-link-stream`, `node-link-tether`: a `Sock`, a plan, the table; the link at `next-link`, its wire empty (`outbox-new` at the plan's depth and room, `built-none`, `idle` from `parcel-idle` and `enc-parcel` at the arm's pair, `last` -1, `t0` 0 until the first wake sets it), consed onto the vector; `node-link-made` with the id.
  - `connection-open` `(0 l) (w n) (w h)`, a `(Route I64)` and the table (decision description at `:337-341`): `route-next` gives the first link and the onward ids; refuses an absent link, an arm whose pair is not `(n, h)`, an onward id outside 1 to 65534 (each id passed through the refinement only behind its two guards), more than `h - 1` onward steps; else `connection-opened` with source `next-source`, and `next-source + 1`.
  - `connection-put` (`:342-346`, decision 4): finds the link; re-makes the payload at the arm's literal pair by `payload-make` over `payload-bytes`; `parcel-make` with the stored onward ids; `outbox-put` under the source as `ob-parcel`; a refused re-make or `parcel-make` answers `connection-gone`, `outbox-full` answers `connection-full`, an absent link `connection-gone`.
  - `connection-close` (`:347-350`): cases `live`; `outbox-drain` of its source on its link, dropping and counting in `dropped` any `ob-onward` met; the built frame when its entry is this source's `ob-parcel` and `sent` is 0 (`built-none` left behind); the source's entries in `unsent-local` or `unsent-tether`; the arm per row G.
  - `connection-hear`: `outbox-fifo-pop` of `heard`.
  - the pure parts of the step, written here so the gate reads them without a socket: `hop-table-due` (for each link, whether a beat is due at `now`, the beats missed, the next instant), `node-link-frame` (the next frame from `beat-fill`: `ob-parcel` by `enc-parcel`, `ob-onward` by `enc-onward`, idle by the stored `idle`, `fill-none` nothing), `node-link-hear` (a decoded parcel read once by `parcel-audience` at the arm's literal pair into the heard queue: `pa-idle` dropped, `pa-unopened` dropped and counted in `unopened`, a hop or a destination queued as its `Heard` arm when the link's share is under `heard-room`, else dropped and counted in `dropped`; a `dec-parcel` refusal counted in `refused`), and `node-link-tail` (bytes joined to the tail, whole frames of `parcel-length` cut by `parcel-copy`, at most `budget`). Each name is grepped at implement time against row P's rules.
  - `hop-table-forward`: **held for the revisit of row F.**
- **Check:** a scratch root importing the module over the base `lib/`
  reproduces Q1's sequence and exits 25; Phases 138 and 139 run by hand green
  with the module counted.
- **Size:** L, about 600 lines. A leaf; no generation.

### Step 2: the io module

- **Target:** `lib/protocol/shrednet/hop-table-io.chiral`, new.
- **Change:** a header naming decisions 5 to 19 and 24; imports step 1's
  module, `runtime/poll`, the ports; no `(module …)` form (it crosses).
  - `hop-table-wake` `(=> I64 (1 t …) …)`: one wake at `now` (decision 10):
    for each link whose beat is due, finish the remainder or write the built
    frame with `sock-send-some` (a stream or tether) or, on a bus, copy frame
    `cursor` with `pool-write` into slot `1 + cursor mod 32` at offset
    `2400 · (1 + cursor mod 32)` and then store `cursor + 1` at offset 0 by
    `pool-write-word`; `ss-sent` short of the frame keeps the rest (decision
    5), `ss-again` keeps it whole, `ss-closed` closes the link; count missed
    beats (`hop-table-due`), build the next frame (`node-link-frame`), and a
    link with `built-none` builds one at any wake (`:349`). Then `poll-fds`
    over every stream and tether `Sock`'s and every bus peer's join `Sock`'s
    number (`sock-fd-number`), the timeout the earliest next instant less
    `now`, 0 when a frame is late; read each ready link with `sock-recv-some`
    for at most `budget · parcel-length` bytes when its heard share is under
    `heard-room` (decision 8), then `node-link-tail` and `node-link-hear`;
    scan every live view by decision 13: `pool-view-read-word` at 0 as `c1`;
    `c1 < 0` or `c1 < seen` closes the view; `start = max(seen, c1 - 31)`,
    frames `start` up to `min(c1, start + budget)` each by one
    `pool-view-read`, then `pool-view-read-word` as `c2`; `c2 < c1` discards
    the batch and closes the view; a frame `j` with `c2 >= j + 32` is
    discarded and counted in `lapped`, as are frames below `start`; the rest
    `dec-parcel` then `node-link-hear`; `seen` the batch's end. A pending
    view whose join `Sock` reads ready runs `sock-recv-fd` for 8 bytes, checks
    the header (`pack-u32 79200` then `pack-u32 0`), `pool-map`s at 79200,
    closes the `Fd` `pool-map` hands back, and becomes `pv-live` with `seen` 0;
    every refusal closes what it received and the `Sock` and is counted in
    `refused` (decision 18). A live view's join `Sock` reading bytes or
    `rs-closed` closes the view and the `Sock` (decision 17). A stream or
    tether link reading `rs-closed` or an error is closed inside the wake:
    its `Sock` closed, its outbox drained, its built frame's `ob-parcel`
    (whole or partly written, since a hung-up peer reads none of it) and its
    drained `ob-parcel`s moved to `unsent-local` or `unsent-tether` by source,
    its `ob-onward`s discarded and counted in the table's
    count of discarded forwards (decision 10's close, `SN9` decision 17). The
    first wake sets each link's `t0`.
  - `hop-table-step` `(=> (1 c <TI2's porttype>) (1 t …) …)`: one read of the
    monotonic clock, converted to milliseconds, then `hop-table-wake`;
    `time-err` answers `hop-table-clock-err` with both handles.
  - `node-link-bus`: `pool-create 79200`, the cursor word stored 0, the link
    at `next-link` with `peer-view-nil`, `cursor` 0.
  - `bus-offer` (decision 18): `fd-dup` of the bus link's kept `Fd`, the copy
    sent over the given `Sock` by `sock-send-fd` with the 8-byte header; on
    `sfd-ok` a `pv-pending` with the `Sock`; `sfd-err` closes the copy and
    answers the `Sock` back; `sfd-cut` closes the `Sock`; `fd-dup-err` answers
    the `Sock` back.
  - `hop-table-close` (`:359-364`): every link drained, every handle closed
    (the bus: `pool-write-word` of 0 at offset 0, then `pool-close`, then
    `fd-close`; each view by `pool-view-close` and its `Sock` by
    `sock-close`), the unsent parcels returned by pair.
  - Result sums (`HopTableWakeR` folded into `HopTableStepR`, `BusOfferR`,
    `HopTableClosed`), names grepped at implement time against row P.
- **Size:** L, about 380 lines. A leaf; no generation.

### Step 3: the subjects and fixtures

- **Target:** `tools/test/samples/e357/`, new: `ht-pure-subject.chiral`,
  `ht-wire-subject.chiral`, `ht-bus-writer.chiral`, `ht-bus-reader.chiral`,
  `ht-clock-subject.chiral`, and load fixtures `l1-pair.chiral`,
  `l1-pair-ok.chiral`, `l2-drop.chiral`, `l2-drop-ok.chiral`.
- **Change:** every def `hts-`; no `extern`; no `insecure`. Each subject
  prints one line per reading, then `done`, and judges nothing (`E347`'s
  subject form, `E347` SPEC `:169-215`). The pure subject drives the
  transitions of step 1 with no socket (links made over a socketpair it opens
  and closes, since `node-link-stream` takes a `Sock`); the wire subject drives
  `hop-table-wake` at chosen `now` values over socketpairs; the bus pair runs
  as two processes joined over a pathname unix socket (`sock-listen`,
  `sock-accept`, `E338`), started together by the front end under one
  deadline; the clock subject drives `hop-table-step` over the real clock.
  The load fixtures are `E354`'s accept-twin pattern: `l1-pair` hands a
  `(Payload parcel-crypto-form 1024 8)` to `connection-put` on a
  `(Connection l 2048 8)`; `l2-drop` drops a connection; each twin runs to
  exit 42.
- **Size:** L, about 520 lines.

### Step 4: the judge, the front end, Phase 159 (one commit)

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
- **Check:** measure first, under `tools/contain/contain.sh` at the 3072 MB
  cap: one base build of each subject, wall clock and peak recorded; and the
  bus pair under the base and under M4, which must keep a torn frame within
  the deadline before M4's pin is written. Stop and report if the full mutant
  set would pass 300 s, or if M4 keeps no torn frame in 20 s.
- **Size:** L. Judge about 480 lines, front end about 180, one line.

### Step 5: the ledger

- **Target:** `docs/elements/ledger.md`, the E357 row at `:610`.
- **Change:** state `built`, naming Phase 159, its rows, its run mutants and
  step 4's measured cost.
- **Size:** S.

> A step touching `lib/` or `prog/` is compiler source and owes the build rule
> in [[working-discipline]]: build-new, test, promote, generations from the
> same blob until two consecutive agree, a non-empty check before every `cmp`,
> a stop at `C4`. A comment-only edit counts. Steps 1, 2 and 4 touch only
> leaves: nothing the compiler imports reaches `protocol/shrednet/`, so they
> are built and run and owe no generation
> (`docs/definitions/working-discipline.md:23`, `:72`). Nothing is promoted.

## 4. Conformance gate

- **Baseline:** no `hop-table.chiral`, no `hop-table-io.chiral`, no subject,
  no judge, no Phase 159.
- **Expected:** Phase 159 green on these rows, each line pinned whole at
  implement time from the subject's arithmetic, kernel-dependent counts pinned
  as the inequalities named:
  - **L1** every subject ran, exit 0, last line `done`.
  - **P1** open: a known link at its pair opens; an absent link, another pair,
    an onward id 0 and 65535, and `h` onward steps each refused with the table.
  - **P2** put: queued on a `(2048 8)` stream link; `connection-full` at depth
    and at room with the payload byte-equal; `connection-gone` on a link the
    step closed.
  - **P3** close: the outbox's parcels of the source oldest first, a built
    frame with `sent` 0 taken back, a partly written frame left and finished
    at the next due beat (W3), the unsent entries of a hung-up link returned in
    the arm of its pair.
  - **P4** hear: a delivered parcel heard as `heard-local-destination` with
    its payload byte-equal; a hop as `heard-local-hop` with `hop-view-next`
    the route's next id; `pa-idle` never heard; a parcel built by the open
    constructor with a nonzero key byte, handed to `node-link-hear`, dropped
    and counted in `unopened` (`dec-parcel` refuses those bytes first in the
    insecure form, design `:379`).
  - **P5** heard room: a stream link at its share not read that wake; a bus
    frame past the share dropped and counted in `dropped`.
  - **W1** wire rate: `hop-table-wake` at `t0 + 4i`, `i` 0 to 63, a peer
    reading every wake: 64 frames at the peer, each decoding, idle where the
    outbox was empty; a late wake at `t0 + 40` after `t0` writes once and
    counts 9 missed.
  - **W2** budget: a peer that wrote 20 frames; one wake hears at most 8.
  - **W3** remainder: a peer that stops reading until `ss-again` or a short
    count occurs, then reads again: at least one short write, every byte at the
    peer decoding into whole frames, missed beats at least the covered ones.
  - **W4** hang-up: the peer closed; the link closed inside the wake, its
    parcels in `unsent-local` by source, its forwarded entries discarded and
    counted.
  - **B1** a frame written by one member heard by the other as its `Heard`.
  - **B2** a reader lapped (the writer 40 frames ahead) counts lapped frames
    and decodes none torn; every kept frame byte-equal to its pattern.
  - **B3** a reader more than `budget` behind the window advances every wake.
  - **B4** the writer's close mid-batch: the cursor read through the peer's
    view between the word store of 0 and `pool-close` is 0 and read as the
    close; the batch discarded.
  - **B5** a join `Sock`'s hang-up closes the view; a join with a wrong header
    closes what it received and counts it.
  - **K1** the clock subject: over 50 steps of `hop-table-step`, frames
    written plus beats missed equal the beats elapsed within one.
  - **C1** `Heard`'s arms name no `Parcel`, `ParcelSlot` or `Route` (census
    over the module source).
  - **S1** the module form `(module protocol/shrednet/hop-table (cat A) …)`;
    **F1** the fence line of Q1f.
  - **X1**, **X2** `l1-pair` and `l2-drop` refused at load
    (`load: type mismatch`, `load: linear binder usage mismatch`), each twin
    exit 42.
  - **Held for the revisit:** the forward rows of the ledger row
    (`docs/elements/ledger.md:610`): a heard hop forwarded and read at the
    next link's peer as the route's next slot; refused on an unknown link,
    another pair, a full forwarder source.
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
  | M10 | the window bounded from `seen` | the behind reader stalls (P7) | B3 |
  | M11 | `heard-room` ignored | the queue grows past its share | P5 |
  | M12 | `pa-unopened` queued as heard | an unopened parcel heard | P4 |
  | M13 | open skips the pair check | a tether link opened at `(2048 8)` | P1 |
  | M14 | a hung-up link's parcels dropped | a closing connection loses them | W4, P3 |
  | M15 | `Heard` gains a `Parcel` arm (source only) | a parcel held past one step | C1 |
  | M16 | the module form `(cat B)` (source, and F1's blob) | a crossing loads here | S1, F1 |
  | M17 | a join with a wrong header accepted | a foreign pool mapped | B5 |
  | M18 | the step reads the clock twice per wake | the beat drifts | K1 |

  The design's three forward mutants (the onward on the arriving link, an
  `ob-onward` written as idle, a forward under a connection's source) are
  held with the forward rows. X1 and X2 rest on the kernel and carry no
  mutant here; `E351`'s KC1 holds the pair mismatch. A red outside a pin is a
  finding, never a re-pin without a reason written beside it.
- **Done when:** after the revisit lands the forward, `tools/test/run-tests.sh`
  prints Phase 159 green with every mutant at its pinned red set, Phases 138,
  139, 144, 152, 154 green, and the ledger row reads `built`.

## 5. Residue and links

- **The refusal:** `hop-table-forward` (§2 row F), a revisit of
  `docs/arcs/parts/shrednet-SN7.md` decision 21 and its face with this run as
  trigger; the forms it weighs reach `shrednet/SN12` (`E358`) if the re-make
  lands in `parcel.chiral`.
- **Deliberately unbuilt:** the router and the fields `shrednet/SN18` adds;
  whether to forward, the replay cache, a refused view (`shrednet/SN19`); the
  tether's making (`shrednet/SN29`); the connection's other parts
  (`shrednet/SN40`); the module split (`shrednet/SN14`); the region-buffer
  poll cell (`E298`); the raw cell's defect (`memory-discipline/M16`); a
  forged view or connection (`enforcement/N54`); `sock-send` and `sock-recv`
  re-pointed (`sys-face/SF15`).
- **For the session:** `E356`'s draft and `E358` both claim Phase 154 (§2 row
  S). Row A's per-part indices are `SN1` decision 6 applied, not a new call;
  the design's face named the parcel constant in fields, and a revisit may
  record the correction beside row F's.
- **Owed research:** row F's prior art, unpinned; the design's residue 1
  (the AMD manual, x86-TSO, Aeron) unchanged.
- **Follow-on:** the revisit, then this SPEC's forward step and rows, then
  `pipeline-audit` at SPEC level.
- **Related:** [[arcs/parts/shrednet-SN7]], [[arcs/parts/shrednet-SN9]],
  [[arcs/parts/shrednet-SN12]], [[arcs/shrednet-arc]], `E199`, `E261`,
  `E298`, `E338`, `E339`, `E341`, `E342`, `E347`, `E349`, `E350`, `E351`,
  `E354`, `E356`, `E358`, `clock/TI2`, `enforcement/N54`.
