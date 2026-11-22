---
row: shrednet/SN5
arc: shrednet
title: the two-process gate: a suite phase that spawns two compiled programs started independently, links them through the destination's socket, a listening address (`E29`), passes a typed value, and a pool its one writer fallocated and sealed (`SN4`, one writer per pool), mapped read-only by the receiver as a `PoolView`, by fd (`E199`, `SN3`, `SN4`), and asserts both round trips byte-equal; a second run does the same across a tether to a loopback listener once `native-protocol/N3` lands
kind: tool
origin: new
req: 1
status: audited
updated: 2026-11-22
---

# shrednet/SN5: the two-process gate

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

**Verdict: closed.** The row's first run is already specified by two audited
SPECs whose elements own the parts it crosses, and its second run belongs to the
tether row. Nothing mints. Text-level design: no build or probe ran
(builds and probes on hold, 2026-11-22). Requirement 1 asks more than the
suite can observe: an exchange runs both ways and the second half asks two
devices, and the closure names both as limits in the arc's observation
(§5, questions 3, 5 and 9).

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

Measured 2026-11-22 at `90b70eff`, text only; re-read by the design audit
at `c900b05b` (§7).

- **Bank:** the concept is a suite phase, so its bank is [[banks/verification]];
  no shard of it, of [[banks/wire]] or of [[banks/port]] names a gate over two
  processes (grep of the three for `two processes`, `two programs`,
  `multi-process`, `concurrent`: two hits, `docs/banks/wire.md:786`, a crypto
  condition's wording, and `docs/banks/verification.md:270`, the two programs
  a mutant run builds). The parts the row crosses are port shards: `Sock` and
  `LSock` as one wire in two protocol states (`lib/ports/sock.port:3-4`,
  `:19-20`), and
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
| `E357`'s bus pair, rows B1 to B5 | two, `ht-bus-writer` and `ht-bus-reader` | joined over a pathname listener (`sock-listen`, `sock-accept`, `E338`), started together by the front end under one deadline (`docs/elements/specs/E357-connection-type-over-hop-table-SPEC.md:240`, `:254-256`); the bus pool's `Fd` sent by `bus-offer` over `sock-send-fd` (`:232`) and mapped read-only by the peer; B1 a frame written by one member heard by the other as its `Heard`, B2 every kept frame byte-equal to its pattern (`:381-383`) | SPEC `audited` (`:6`), Phase 159 (`:290`), ledger `design` (`docs/elements/ledger.md:610`) | `E339`, `E349` and "the hop table's crossings", which is `E356` (`docs/elements/ledger.md:610`, its dependency column; `E356` at `:609`) |
| `E397`'s ring, row R1 | three, A to B to C to A | each listens on its own pathname socket and links over `E379`'s `stream-link-listen`, `stream-link-accept`, `stream-link-connect`, a parcel put at A forwarded by B and C and delivered at A (`docs/elements/specs/E397-forwarding-heard-hop-sent-on-SPEC.md:211-226`); R1 pins each log, A's `delivered` with `fnv1a` of the payload it put (`:324-326`) | SPEC `audited`, Phase 179 (`:252`), ledger `design` (`docs/elements/ledger.md:650`) | `E379`, whose SPEC is `blocked` behind `syscall-custody/SC10` (`docs/elements/specs/E379-shrednet-protocols-four-profile-forms-SPEC.md:16-23`; `E397` SPEC §2 row L, `:78`) |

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
| the run ends only when the child's cgroup reads `populated 0`, so every descendant of the one child is waited for, and a launcher that starts its programs and exits early still holds the run open until the last of them exits or the deadline fires | `nb-rb-loop`, `lib/lowering/tal/sys.chiral:1806-1808` |
| so two `gj-run` calls never overlap, and programs that must run together run inside one bounded child | follows from the three rows above |
| a judge already runs its fixture through `/bin/sh -c` inside that one child | `prog/gate-sock-listen.chiral:135-139`, `:153` |
| the run owns a cgroup, and the deadline sends SIGTERM, waits the grace, then `cgroup.kill`, which reaches every descendant | `lib/runtime/proc.chiral:72-74`, `:189` |
| `E357` and `E397` each specify their own launcher in their front end: *"one `gj-run-argv` of the front end's pair runner"* and *"the front end's ring runner, which starts the three roots together and gathers their logs"* | `E357` SPEC `:279`; `E397` SPEC `:240-242` |
| the transport phase reaches an external server it does not spawn, at a mesh address on another device, and DEFERs those assertions when the server is silent, a DEFER counting as neither pass nor failure, by the author ruling *"golden-check deferral if the endpoint is unreachable — report honestly, do not gate on it"* | `tools/test/transport.sh:17-23`, `:44-47`; the ruling at `prog/samples/e130_http_get.prog:8-9` |
| so a suite phase starts programs on one host only: no harness surface starts a program on a second device | follows from the rows above |

### The second run

The tether medium is `SN29`, roster state `designed`, its design written at
`5d9148af`. Its gate carries this row's second run: *"two programs over a
loopback tether (after N3), a value byte-equal both ways"*
(`docs/arcs/parts/shrednet-SN29.md:336`, the catalog row), and it waits on
`N3`'s listen side (`:271`, question 5). `native-protocol/N3` is `open` and not
started (`docs/arcs/native-protocol-arc.md:62`). `SN29`'s design says it serves
*"the over-IP half"* of requirement 1 (`shrednet-SN29.md:35`), and its gate is
loopback on one machine: no run in it crosses two devices.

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
3. **The second run** belongs in `SN29`'s gate, since the tether arm and
   `N3`'s listener are that row's parts and this row holds none of them, and
   `SN29`'s design already carries it (§2, the second run). A loopback run is
   one machine: the two devices requirement 1 asks are observed by no run in
   the tree (§5, question 9).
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
  built to re-run those rows is what the design stage exists to stop: where
  the tree settles the shape the row closes without minting
  (`docs/decisions/decision-design-before-mint.md:92-93`;
  `docs/definitions/working-discipline.md:165`). The covering work is audited
  SPECs and not built code; `crypto-primitives/K16` closed the same way into
  `E205`'s audited SPEC (`docs/arcs/parts/crypto-primitives-K16.md:65`).

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Is `SN5` still needed as its own element? | RESOLVED: no | §3 items 1 and 2; `SN19`'s audit reached the same reading for the ring (`docs/arcs/parts/shrednet-SN19.md:387-394`) |
| 2 | Does it reduce to a shared harness for `E379`, `E391` and `E397`? | RESOLVED: no | `E379` and `E391` hold no multi-process row (§2); the launcher's shape is forced by the bounded spawn (§2, the harness table), so a shared copy is a refactor between two front ends and carries no part |
| 3 | Requirement 1's observation names `SN5`'s phase | DEFERRED(`shrednet/SN5`'s closing step in the arc, a `revisit` of [[arcs/shrednet-arc]]) | the observation (`docs/arcs/shrednet-arc.md:140-141`) repointed to Phase 159's bus pair, Phase 179's R1 and `SN29`'s phase, naming the two limits of questions 5 and 9 in the line itself (text in §7); the edge `:133`, the coverage note `:236-237` and the blocker line `:255-256` drop `SN5` with it |
| 4 | One launcher or one per front end | DEFERRED(`E397`) | `E357` builds first (`E397` depends on it, `docs/elements/ledger.md:650`); `E397`'s implement step may source `E357`'s launcher from `tools/test/judge.sh` in place of a second copy. A native launcher is unrostered and stays so until a row needs per-child deadlines |
| 5 | "Exchange" in requirement 1 reads both ways; B1 to B5 run writer to reader only (`E357` SPEC `:381-390`; the subjects are `ht-bus-writer` and `ht-bus-reader`, `:240`) | DEFERRED(`E357`) | a `revisit` of `E357`'s SPEC against requirement 1: the reader writes a frame on its own pool and the writer hears it, one row; `SN4` already gives each writer its own pool and `SN7` holds each peer's pool as the others' read-only view (`docs/arcs/shrednet-arc.md:172`, `:175`). Until that row lands, requirement 1's observation says the bus pair runs one way |
| 6 | A stream parcel across two processes before `E379` lands | DEFERRED(`E357`) | the same revisit may add a stream link between the bus pair's two programs over the listener they already share, through `E357`'s own makers, which take any `Sock`; otherwise requirement 1's stream half is observed only when `E397`'s R1 passes, behind `SC10` |
| 7 | R1 checks A's delivery by `fnv1a` of the payload, a hash compare where the row asks byte-equal | DEFERRED(`E397`) | a `revisit` of `E397`'s SPEC may have A print the payload's bytes; FNV-1a-64 is no collision-resistant check (`docs/arcs/parts/shrednet-SN19.md:236`) |
| 8 | The second run, two programs over a loopback tether | DEFERRED(`shrednet/SN29`) | its design carries the run as its gate, a value byte-equal both ways, over its two connect crossings and `N3`'s listener (`docs/arcs/parts/shrednet-SN29.md:336`) |
| 9 | A loopback run is one machine, and requirement 1 asks two devices over IP | a named limit, written into requirement 1's observation by question 3 | a loopback run gates the tether arm in the suite and observes no second device. It is not `SN29`'s to hold: that design's gate is loopback alone (`shrednet-SN29.md:336`), and no suite phase starts a program on a second device (§2, the harness table). The tree's one run across devices is Phase 20, which reaches a mesh server it does not start and DEFERs when it is silent, by the author's ruling (`prog/samples/e130_http_get.prog:8-9`); a two-device exchange needs the second program running on the far device, which that precedent does not supply. How the two-device half is observed is carried to the author (§7) and is not decided here ⚑ *Since 2026-11-22:* the author ruled `records/author-calls.md:818` (b); `SN29` §14 and `E403`'s step T12 add a recurring two-device step against `CHIRALITY_TETHER_FAR` that defers when the far host is unset, local or silent (SN-70) |
| 10 | `E338`, `E339` and `E349`'s SPECs say two processes meet at `SN5` | DEFERRED(`shrednet/SN5`'s closing step) | eight lines repointed to `E357`'s bus pair (`E338` SPEC `:539`, `:585`; `E339` SPEC `:39`, `:675`, `:712`; `E349` SPEC `:48`, `:1057`, `:1181`); the text is in §7 |

No NEEDS-AUTHOR on this row. Questions 3 and 10 are clerical once the audit
passes this closure; 5 to 8 are revisit triggers for their owners, handed to
the orchestrating session; 9 is a limit the arc's observation names, and how
its half is observed is the author's (§7).

**Position sweep.** Not applicable. The row designs a suite phase and no
primitive that builds, formats, parses, frees, indexes or crosses; the
crossings it would run are swept in their own designs (`SN3`, `SN4`).

## 6. The mint packet

- **Elements:** none. The row closes.
- **Band:** none drawn (UNASSIGNED: the arc holds no reserved band).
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

## 7. Design audit, 2026-11-22

**CLOSED, verified**, after fourteen FIXes, all here. No blocking FLAG; one
question for the author, on requirement 1 and not on this row. Read at
`c900b05b` against the pack bundle for `shrednet/SN5`, text only. The roster
row may move `designed` to `closed`, element `unminted`; that edit is the
arc's and this run does not write it.

- **The close, verified.** `E357` SPEC `:254-256` runs the bus pair as two
  processes over `E338`'s listener under one deadline, `:231-232` passes the
  pool's `Fd` by `bus-offer` and `sock-send-fd` and maps it read-only by
  `pool-map` on `sock-recv-fd`, and B1 to B5 (`:381-390`) assert the frames
  byte-equal. `E397` SPEC `:211-226` and R1 (`:324-326`) run three programs
  over stream links. `SN29`'s design carries the loopback run (`:336`). Every
  part of the row's first run has an owner whose audited SPEC runs it across
  processes, and the second run is `SN29`'s.
- **The harness claim, verified and strengthened.** `gj-run-argv` spawns then
  waits (`lib/evidence/gate-judge.chiral:168-185`); `raw-proc-spawn` returns
  with both streams captured (`lib/runtime/proc.chiral:187-193`); the bounded
  core's parent calls `wait4` (`lib/lowering/tal/sys.chiral:2951`) after a
  loop that ends only at `populated 0` (`:1806-1808`), so one bounded child
  holds every program it starts under one cgroup and one deadline, even a
  launcher that exits first. A grep of `tools/test/*.sh` for a backgrounding
  `&` or a `wait` builtin finds none.
- **Citation truth.** FIX: the bank grep has two hits, not one. FIX:
  `sock.port`'s one-wire statement is `:3-4` and `:19-20`; `:16-17` are its
  imports. FIX: `E357`'s dependency column names `E356` by its title, "the
  hop table's crossings". FIX: `E397`'s ring runner is `:240-242` and Phase
  179 is `:252`. FIX: the second run read `SN29` as an unfilled scaffold;
  its design landed at `5d9148af` and carries the run. FIX: the harness table
  gains the `populated 0` exit and Phase 20's mesh precedent. FIX: §3 item 3.
- **Tier.** FIX: §5 cited `.claude/skills/element-design/SKILL.md`, the agent
  tier; it now cites `docs/decisions/decision-design-before-mint.md:92-93`
  and `docs/definitions/working-discipline.md:165`, with `K16`'s close into
  an audited SPEC as precedent.
- **Phantom feature, shape honesty.** No delta is claimed, so nothing is
  phantom. Shapes A, B and C differ in what they build and what they forbid.
- **Decision discipline.** FIX: question 3 now names the observation line and
  the coverage note `:236-237`, and carries both limits into the observation.
  FIX: question 5 cites `SN7`'s row for each peer's pool and states the
  one-way limit until `E357`'s revisit. FIX: question 8 cites `SN29`'s gate.
  FIX: question 9 was handed to `SN29`, whose gate is loopback alone; a check
  handed to a row that does not take it is a check dropped. A loopback run
  observes no second device and no suite phase can start one, so it is a
  limit, and the arc's observation names it. FIX: question 10 missed two
  follow-on lines, `E339` SPEC `:712` and `E349` SPEC `:1181`.
- **Mint packet.** FIX: the band reads UNASSIGNED. Nothing mints.
- **Position sweep.** Not applicable, as §5 says: the row designs no primitive.
- **Prior art.** No `FD` row covers a harness bounding a server and a client
  together; none is owed, since the launcher's shape is forced by the bounded
  spawn and chosen nowhere here.

### The repoint text the close owes

Each line is outside this run's write surface; the session applies them with
the roster cell.

- **Requirement 1, `docs/arcs/shrednet-arc.md:140-141`.** In place of
  *"Observed: `SN5`'s phase passes both runs, and a census over `lib/` finds
  one connection type above the `Sock` and `LSock` porttypes."*:

  > Observed: Phase 159's bus pair (`E357`, rows B1 to B5), two programs
  > started on their own over a listening address with a pool passed by fd and
  > mapped read-only, and Phase 179's ring (`E397`, row R1), three programs
  > over stream links, pass; `SN29`'s phase passes two programs over a
  > loopback tether, a value byte-equal both ways; and a census over `lib/`
  > finds one connection type above the `Sock` and `LSock` porttypes. Two
  > limits stand: the bus pair carries frames one way until `E357`'s revisit
  > adds the reverse row, and every run is on one machine, so no suite phase
  > observes two devices over IP (`docs/arcs/parts/shrednet-SN5.md` §5,
  > questions 5 and 9).

- **`docs/arcs/shrednet-arc.md`, the other three.** `:133`, the edge row,
  drops: `E357`'s own dependency column carries what the bus pair waits on.
  `:236-237`, *"and requirement 1's on `E199` and `E29` through `SN5`"*,
  becomes *"and requirement 1's on `E339`, `E349` and `E356` through `E357`'s
  bus pair, and on `native-protocol/N3` through `SN29`"*. `:255-256`, *"`SN5`
  waits on `E199` and `E29`, whose owners `records/author-calls.md:81` ruled;
  `SN29` and `SN5`'s second run wait on `native-protocol/N3`;"*, becomes
  *"`SN29` waits on `native-protocol/N3`;"*.
- **`E338` SPEC.** `:539`, *"both ends (S1), which `shrednet/SN5` owes."*,
  becomes *"both ends (S1); two processes meet in `E357`'s bus pair (rows B1
  to B5)."* `:585`, *"`shrednet/SN5` (two processes over a listening
  address),"*, becomes *"`E357`'s bus pair (two processes over a listening
  address, rows B1 to B5),"*.
- **`E339` SPEC.** `:39`, *"no gate over two processes (`shrednet/SN5`)."*,
  becomes *"no gate over two processes (`E357`'s bus pair, rows B1 to B5)."*
  `:675`, *"two processes meet at `shrednet/SN5`."*, becomes *"two processes
  meet in `E357`'s bus pair (rows B1 to B5)."* `:712`, *"`shrednet/SN4`,
  `SN5`, `SN7`."*, becomes *"`shrednet/SN4`, `SN7`, and `E357`'s bus pair for
  two processes."*
- **`E349` SPEC.** `:48`, *"processes (`shrednet/SN5`);"*, becomes
  *"processes (`E357`'s bus pair, rows B1 to B5);"*. `:1057`, *"two processes
  meet at `shrednet/SN5`."*, becomes *"two processes meet in `E357`'s bus
  pair (rows B1 to B5)."* `:1181`, *"`shrednet/SN5`, `SN7`;"*, becomes
  *"`E357`'s bus pair, `shrednet/SN7`;"*.

### For the author

Requirement 1 asks that two devices exchange a typed value over IP. Every run
the tree holds or specifies is on one machine, and the suite starts programs
on one host only, so the loopback tether run proves the IP path on one box and
not the two devices. Phase 20 is the only suite run that reaches another
device: it calls a mesh server it does not start and defers when the server is
silent, by your ruling at `prog/samples/e130_http_get.prog:8-9`. A two-device
exchange also needs its second program running on the far device. How should
that half be observed: a run across the mesh, recorded in `records/`, with
`SN29`'s gate programs on each device; an arm of `SN29`'s phase that defers
when the far program is silent, on Phase 20's ruling, with that program kept
running on the other device; or another form?
