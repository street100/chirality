---
row: shrednet/SN5
arc: shrednet
title: the two-process gate: a suite phase that spawns two compiled programs started independently, links them through the destination's socket, a listening address (`E29`), passes a typed value, and a pool its one writer fallocated and sealed (`SN4`, one writer per pool), mapped read-only by the receiver as a `PoolView`, by fd (`E199`, `SN3`, `SN4`), and asserts both round trips byte-equal; a second run does the same across a tether to a loopback listener once `native-protocol/N3` lands
kind: tool
origin: new
req: 1
status: draft
updated: 2026-11-22
---

# shrednet/SN5: the two-process gate

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

**Verdict: closed.** The row's first run is already specified by two audited
SPECs whose elements own the parts it crosses, and its second run belongs to the
tether row. Nothing mints. Text-level design: no build or probe ran
(builds and probes on hold, 2026-11-22).

## 1. The obligation

- **The row:** two compiled programs, each started on its own and meeting only
  through a listening address, carry a typed value and a pool's bytes from one
  to the other, and a suite phase reads both arrivals byte-equal; a second run
  does the same over a tether to a loopback listener.
- **Serves:** requirement 1 of [[arcs/shrednet-arc]], *"Two independently
  started programs exchange a typed value through a connection on one machine,
  and two devices exchange one over IP. Observed: `SN5`'s phase passes both
  runs, and a census over `lib/` finds one connection type above the `Sock` and
  `LSock` porttypes"* (`docs/arcs/shrednet-arc.md:138-141`).
- **Goal:** [[goals/own-web]], condition 3.

## 2. What the tree holds

Measured 2026-11-22 at `90b70eff`, text only.

- **Bank:** the concept is a suite phase, so its bank is [[banks/verification]];
  no shard of it, of [[banks/wire]] or of [[banks/port]] names a gate over two
  processes (grep of the three for `two processes`, `two programs`,
  `multi-process`, `concurrent`: one hit, `docs/banks/wire.md:786`, a crypto
  condition's wording). The parts the row crosses are port shards: `Sock` and
  `LSock` as one wire in two protocol states (`lib/ports/sock.port:16-17`), and
  the `Pool` region (`lib/ports/pool.port:13-31`).

### The crossings the row names

| what exists | where | rung | reached by |
|---|---|---|---|
| `E29`, the socket face and result sums | `docs/elements/ledger.md:193` | built | every socket row |
| `E338`, `sock-listen` and `sock-accept` lowered | `docs/elements/ledger.md:591`; Phase 135, `tools/test/run-tests.sh:433` | built | its fixture holds both ends in one process (`tools/test/samples/e338/listen-ok.prog:27`) |
| `E199`, `sock-send-fd` lowered | `docs/elements/ledger.md:218`; Phase 132, `tools/test/run-tests.sh:432` | built | its fixture sends a memfd over a `socketpair` in one process (`tools/test/samples/e199/send-ok.prog:4`, `:23`) |
| `E339` (`SN3`), `sock-recv-fd` | ledger `design` (`docs/elements/ledger.md:592`); SPEC `audited`; coded and unbuilt on branch `worktree-agent-a11b31680cadd0d87` at `3d5b1e77` | specced | its SPEC leaves two processes to this row (`docs/elements/specs/E339-sock-recv-fd-lowers-one-SPEC.md:39`, `:675`) |
| `E349` (`SN4`), `pool-map`, one writer per pool | ledger `design` (`docs/elements/ledger.md:602`); SPEC `audited` | specced | its SPEC leaves two processes to this row (`docs/elements/specs/E349-pool-map-one-writer-per-SPEC.md:48`, `:1056-1057`) |

### The multi-process rows already specified

| row | processes | what crosses between them | where | waits on |
|---|---|---|---|---|
| `E357`'s bus pair, rows B1 to B5 | two, `ht-bus-writer` and `ht-bus-reader` | joined over a pathname listener (`sock-listen`, `sock-accept`, `E338`), started together by the front end under one deadline (`docs/elements/specs/E357-connection-type-over-hop-table-SPEC.md:240`, `:254-256`); the bus pool's `Fd` sent by `bus-offer` over `sock-send-fd` (`:232`) and mapped read-only by the peer; B1 a frame written by one member heard by the other as its `Heard`, B2 every kept frame byte-equal to its pattern (`:381-383`) | SPEC `audited` (`:6`), Phase 159 (`:290`), ledger `design` (`docs/elements/ledger.md:610`) | `E339`, `E349`, `E356` (`docs/elements/ledger.md:610`, its dependency column) |
| `E397`'s ring, row R1 | three, A to B to C to A | each listens on its own pathname socket and links over `E379`'s `stream-link-listen`, `stream-link-accept`, `stream-link-connect`, a parcel put at A forwarded by B and C and delivered at A (`docs/elements/specs/E397-forwarding-heard-hop-sent-on-SPEC.md:211-226`); R1 pins each log, A's `delivered` with `fnv1a` of the payload it put (`:324-326`) | SPEC `audited`, Phase 179 (`:250`), ledger `design` (`docs/elements/ledger.md:650`) | `E379`, whose SPEC is `blocked` behind `syscall-custody/SC10` (`docs/elements/specs/E379-shrednet-protocols-four-profile-forms-SPEC.md:16-23`; `E397` SPEC §2 row L, `:78`) |

The other two elements the brief names hold no multi-process row. `E379`'s
establishment row R1 listens and connects in one root
(`docs/elements/specs/E379-shrednet-protocols-four-profile-forms-SPEC.md:74`).
`E391`'s socketpair and relay run inside one subject process each
(`docs/elements/specs/E391-verbs-destinations-payload-reads-ask-SPEC.md:406-407`).

`SN19`'s design dropped this row as a prerequisite: a ring of streams uses
neither the pool nor `E199`, so `E397`'s front end spawns its programs itself
(`docs/arcs/parts/shrednet-SN19.md:238`, audit fix `:387-394`). `SN7`'s design
already places this gate over its operations: *"the two-process gate runs over
`hop-table-step` on each side, or `pool-bus-step` for a bus"*
(`docs/arcs/parts/shrednet-SN7.md:420`).

### What the harness does with more than one program

| fact | where |
|---|---|
| no suite phase starts two programs at once: a grep of `tools/test/*.sh` for a backgrounding `&` or a `wait` builtin returns none | measured 2026-11-22 |
| the judge's run is spawn then wait, one child at a time | `gj-run-argv`, `lib/evidence/gate-judge.chiral:164-185` |
| the spawn itself runs the child to its end: `raw-proc-spawn` returns a `Child` with stdout and stderr already captured, and the bounded core forks and calls `wait4` inside | `lib/runtime/proc.chiral:185-193`, `:208`; `lib/lowering/tal/sys.chiral:3003-3011`, its parent half `nb-rb-parent` (`:2891`) calling `wait4` at `:2951` |
| so two `gj-run` calls never overlap, and programs that must run together run inside one bounded child | follows from the two rows above |
| a judge already runs its fixture through `/bin/sh -c` inside that one child | `prog/gate-sock-listen.chiral:135-139`, `:153` |
| the run owns a cgroup, and the deadline sends SIGTERM, waits the grace, then `cgroup.kill`, which reaches every descendant | `lib/runtime/proc.chiral:72-74`, `:189` |
| `E357` and `E397` each specify their own launcher in their front end: *"one `gj-run-argv` of the front end's pair runner"* and *"the front end's ring runner, which starts the three roots together and gathers their logs"* | `E357` SPEC `:279`; `E397` SPEC `:239-241` |
| the transport phase reaches an external server it does not spawn | `tools/test/transport.sh:44-47` |

### The second run

The tether medium is `SN29`, roster state `designed`, its artifact an unfilled
scaffold (`docs/arcs/parts/shrednet-SN29.md:19`). Its listen side is
`native-protocol/N3`, `open` and not started
(`docs/arcs/native-protocol-arc.md:62`). `SN29`'s row text names no gate over
two processes (`docs/arcs/shrednet-arc.md:197`).

### Prior art

`records/findings.md` holds no row on how a test harness bounds a server and a
client run together: a grep for `socketpair`, `multi-process`, `two processes`
and `spawn` hits only the bounded spawn's own rows (`records/findings.md:3718`,
`:4010-4042`, pipe order and `pidfd`). No shape is chosen here that needs one,
since §4 finds the launcher settled by the tree. Research is owed only if a
native launcher of several children is ever rostered (§5, question 4).

## 3. The delta

Subtract §2 from §1.

1. **The first run's pool half** is `E357`'s bus pair: two programs started on
   their own, joined over `E338`'s listener, the pool's `Fd` crossing by
   `E199` and `E339`, mapped read-only through `E349`, frames read byte-equal
   (B1, B2). Every part the row names is there, in the element that owns the
   connection.
2. **The first run's typed value over a stream** between processes is `E397`'s
   R1, three programs over listening addresses, a parcel delivered and checked
   at A. It waits on `E379`.
3. **The second run** has no home yet. It belongs in `SN29`'s gate, since the
   tether arm and `N3`'s listener are that row's parts and this row holds none
   of them.
4. **The launcher** is specified twice, once per front end, and §2 shows its
   shape is forced: one bounded child running the roots together, the run's
   cgroup bounding all of them.

What remains once those owners are counted is gate coverage inside their own
SPECs, listed as residue in §5. No crossing, type, module or phase is left for
an element of this row's own.

**Verdict:** `closed`. The row closes into `E357` (the pool and the bus frame
across two processes), `E397` (a parcel across processes over stream links) and
`shrednet/SN29` (the tether run).

## 4. The shapes

`closed by §3`. The three readings weighed, for the record:

### Shape A: the row as written, its own element and phase
- **Form:** two roots over `E357`'s connection, a stream link and a bus link
  between them, a phase and a judge of its own.
- **Costs:** a third copy of the launcher; a phase re-asserting B1 and B2 and
  R1's delivery over the same modules.
- **Forbids:** nothing the owners' rows leave open. Rejected: it mints a gate for
  coverage already specified.

### Shape B: the row as the shared launcher
- **Form:** one launcher every multi-process row calls, either as shell sourced
  from `tools/test/judge.sh` or as a native spawn of several children.
- **Costs:** the shell form is the launcher both SPECs already write, so as an
  element it carries no part of its own. The native form splits
  `raw-proc-spawn`'s start from its wait, a change to the bounded spawn's
  single fork site (`lib/runtime/proc.chiral:190`) in `enforcement/N52`'s home,
  with `concurrency/CC6`'s pipe order over several children.
- **Forbids:** the native form forbids the shell. Nothing in §2 needs that: the
  cgroup already bounds every descendant under one deadline.

### Shape C: closed into the owners
- **Form:** run 1 is `E357`'s bus pair and `E397`'s R1; run 2 is `SN29`'s;
  requirement 1's observation names those phases.
- **Costs:** three revisits, each in its owner's file (§5).
- **Forbids:** an arc-level gate apart from the elements' gates.

## 5. The call

- **Chosen:** `closed by §3`, Shape C, because every part the row crosses has an
  owner whose audited SPEC already runs it across processes, and an element
  built to re-run those rows is what the design stage exists to stop
  (`.claude/skills/element-design/SKILL.md`, §3 can close the row).

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Is `SN5` still needed as its own element? | RESOLVED: no | §3 items 1 and 2; `SN19`'s audit reached the same reading for the ring (`docs/arcs/parts/shrednet-SN19.md:387-394`) |
| 2 | Does it reduce to a shared harness for `E379`, `E391` and `E397`? | RESOLVED: no | `E379` and `E391` hold no multi-process row (§2); the launcher's shape is forced by the bounded spawn (§2, the harness table), so a shared copy is a refactor between two front ends and carries no part |
| 3 | Requirement 1's observation names `SN5`'s phase | DEFERRED(`shrednet/SN5`'s closing step in the arc, a `revisit` of [[arcs/shrednet-arc]]) | the observation repointed to Phase 159's bus pair, Phase 179's R1 and `SN29`'s phase; the arc's blocker line `docs/arcs/shrednet-arc.md:255-256` and edge `:133` drop `SN5` with it |
| 4 | One launcher or one per front end | DEFERRED(`E397`) | `E357` builds first (`E397` depends on it, `docs/elements/ledger.md:650`); `E397`'s implement step may source `E357`'s launcher from `tools/test/judge.sh` in place of a second copy. A native launcher is unrostered and stays so until a row needs per-child deadlines |
| 5 | "Exchange" in requirement 1 reads both ways; B1 to B5 run writer to reader only (`E357` SPEC `:381-390`) | DEFERRED(`E357`) | a `revisit` of `E357`'s SPEC against requirement 1: the reader writes a frame on its own pool and the writer hears it, one row; `SN4` already gives each peer its own pool (`docs/arcs/shrednet-arc.md:172`) |
| 6 | A stream parcel across two processes before `E379` lands | DEFERRED(`E357`) | the same revisit may add a stream link between the bus pair's two programs over the listener they already share, through `E357`'s own makers, which take any `Sock`; otherwise requirement 1's stream half is observed only when `E397`'s R1 passes, behind `SC10` |
| 7 | R1 checks A's delivery by `fnv1a` of the payload, a hash compare where the row asks byte-equal | DEFERRED(`E397`) | a `revisit` of `E397`'s SPEC may have A print the payload's bytes; FNV-1a-64 is no collision-resistant check (`docs/arcs/parts/shrednet-SN19.md:236`) |
| 8 | The second run, two programs over a loopback tether | DEFERRED(`shrednet/SN29`) | its design carries the run as its gate, over `E129`'s client and `N3`'s listener |
| 9 | A loopback run is one machine, and requirement 1 asks two devices over IP | DEFERRED(`shrednet/SN29`) | a loopback run gates the tether arm in the suite; two devices is a run across the mesh outside it. `SN29`'s design states both observations and which one the suite holds |
| 10 | `E338`, `E339` and `E349`'s SPECs say two processes meet at `SN5` | DEFERRED(`shrednet/SN5`'s closing step) | three lines repointed to `E357`'s bus pair (`E338` SPEC `:539`, `:585`; `E339` SPEC `:39`, `:675`; `E349` SPEC `:48`, `:1057`) |

No NEEDS-AUTHOR. Questions 3 and 10 are clerical once the audit passes this
closure; 5 to 9 are revisit triggers for their owners, handed to the
orchestrating session.

**Position sweep.** Not applicable. The row designs a suite phase and no
primitive that builds, formats, parses, frees, indexes or crosses; the
crossings it would run are swept in their own designs (`SN3`, `SN4`).

## 6. The mint packet

- **Elements:** none. The row closes.
- **Band:** none drawn.
- **Catalog row:** none.
- **Ledger row:** none.
- **Roster:** `shrednet/SN5` moves from `designed` to `closed` once the design
  audit passes, its element cell `unminted`, with the closing note: run 1 in
  `E357` (B1 to B5) and `E397` (R1), run 2 in `shrednet/SN29`.
- **Size:** zero files under `lib/` and `prog/`. The revisits of §5 touch the
  arc file and three SPECs, each a few lines; `E357`'s, if questions 5 and 6
  are taken, adds one or two rows to its bus pair.
- **Related:** [[arcs/shrednet-arc]] requirement 1; `E357`, `E397`, `E379`,
  `E339`, `E349`, `E338`, `E199`; `shrednet/SN29`, `native-protocol/N3`.
