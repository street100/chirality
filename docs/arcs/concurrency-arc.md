---
node: arc-concurrency
layer: navigation
related: [arcs/README, goals/enforcement, bug-classes, open-edges, banks/port, banks/capability, arcs/tool-authority-arc, arcs/memory-discipline-arc, arcs/native-window-arc, arcs/syscall-custody-arc, arcs/zero-python-arc, arcs/errors-as-values-arc, status-ledger, decisions/decision-work-ids, index]
status: current
updated: 2026-10-01
---

# Arc: concurrency

- goals: [[goals/enforcement]], condition 1: "Every class in [[bug-classes]] and
  every capability in [[status-ledger]] sits at ENFORCED, or its row says why it
  does not," through the four rows of [[bug-classes]] `## Concurrency`
  (`docs/definitions/bug-classes.md:98-107`), each `owner` cell reading
  `unrostered`. Queue row FE9 (`.planning/DISPATCH-QUEUE.md:121`).
- reserved element block: **none**. Rows carry arc-local ids per
  [[decisions/decision-work-ids]] spelling `CC`, for concurrency class:
  `concurrency/CC1` upward. A grep for `CC` followed by a digit over `docs/`,
  `records/` and `.planning/` returns only lines of the pinned source
  `.planning/sources/NECTHESIS.txt`, none of them an id, measured 2026-10-01.
- build-state authority: [[status-ledger]]
- checklist: [[records/concurrency]], prefix `CN`, opened 2026-11-06 by a
  session that ran a cooperative scheduler as a probe

## Why this arc exists

Condition 1 counts an `unrostered` owner as a hole, and four classes carry one:
data races, deadlock, time-of-check to time-of-use, and memory ordering. Each
reads `no` in every cell from J to M and `next` J. The paragraph at
`bug-classes.md:100` states the premise this arc tests: *"Live ports are
move-only (`open-edges.md:368-371`), which rules races out only while no thread
crossing exists."* Three revisits on 2026-10-01 declined the classes and sent
them here: `tool-authority` (`056b993`, its resume item 6) for deadlock and
time-of-check, `memory-discipline` (`2f4f1bb`, items 9 and 10) for races and
ordering. Both left their nearest rows unwidened.

To hold, each class needs a row that names its missing cell. Two halves of the
work differ in kind. Races and ordering inside one process hold by construction
today, so their rows are the gate that pins the construction and the fixture
that fails when it breaks. Cross-process shared memory, blocking topology and
path naming hold by nothing, so their rows are laws with a refusal.

## What the tree already holds

Measured 2026-10-01 at `e728d62`. [[banks/port]] states the move-only premise
(`docs/banks/port.md:270-286`) and records the session-typing question as
undecided: *"do not assert session-typed."* [[banks/capability]] places the
descriptor as the held authority. Neither is re-derived below.

| group | what exists today | where | rung |
|---|---|---|---|
| G1 the construction | no thread-creating or futex crossing. The permitted set holds 40 rows and none carries `clone`, `clone3`, `vfork` or `futex` | `lib/lowering/tal/target-linux.manifest:22-61` | ENFORCED as data |
| G1 | the chokepoint refuses a `ti-sys` whose number has no row, default-deny by absence, gated by Phase 5's poison mutants. No phase asserts that a thread crossing is absent; the absence is a property of the file | `lib/lowering/tal/sys-check.chiral:21`, `:35-37`; `tools/test/syscall-manifest.sh`; ledger `status-ledger.md:177` | ENFORCED |
| G1 | `fork` is reached by three TAL bodies, and each child arm ends in an exec or `exit_group`: `nb-run-elf`, `nb-spawn-in-pty`, `nb-run-cmd` through `nb-cmd-child` | `lib/lowering/tal/sys.chiral:452`, `:696`, `:1183`, `:1221` | IMPLEMENTED |
| G1 | the surface comment locks fork to fork plus exec, in one Category B primitive. Three bodies hold it, so the count in the comment is stale | `lib/runtime/proc.chiral:3-7`, `:101-110` | SEEDED (ledger `status-ledger.md:205`, Broker) |
| G1 | `signal` sets a disposition from an `I64` written as `sa_handler`. The one caller passes `1`, SIG_IGN. The type admits any word, so an address is expressible and nothing names one | `lib/ports/process.port:18`; `lib/lowering/tal/sys.chiral` `nb-signal-t`; `prog/scriba/scriba-main.prog:20` | IMPLEMENTED |
| G2 the shared region | `pool-create` maps a memfd with `MAP_SHARED` and returns a linear `Pool` and a linear `Fd` for the same region | `lib/lowering/tal/sys.chiral:1041`; `lib/ports/pool.port:15`, `:26` | built (E122) |
| G2 | `sock-send-fd` moves the `Fd` to a peer while the sender keeps the `Pool`. The surface types it; the lowering is absent, so the region reaches no other process today | `lib/ports/sock.port:68`; no entry in `lib/lowering/tal/crossing-wraps.chiral`; E199 `design` at `docs/elements/ledger.md:218`; `native-window/W5` | DESIGNED |
| G2 | ⚑ **the one program that shares a region writes it after commit.** `draw-commit` draws into the pool and sends attach, damage and commit; a configure redraws into the same pool. No `release` appears in the file, so once `W5` lowers, the client writes while the compositor may read | `prog/demo/wl-client.chiral:19-31`, `:52`, `:199-215` | SEEDED, no gate reads `prog/demo/` |
| G2 | the raw `mmap` takes `flags` and `fd` as `I64`, so `MAP_SHARED` over any descriptor is expressible. The one caller maps `MAP_PRIVATE` anonymous | `lib/ports/process.port:16`; `lib/memory/arena.chiral:30` | IMPLEMENTED |
| G3 blocking topology | `nb-run-cmd` drains the child's stdout to EOF before `wait4`, the order that keeps a full pipe from holding the reap. Unjudged and ungated | `lib/lowering/tal/sys.chiral:1201`, `:1205` | IMPLEMENTED |
| G3 | `run-filter` takes `input` and never feeds it; stdin is unwired. `tool-authority/TA16` owns the feed | `lib/runtime/proc.chiral:136-148` | SEEDED |
| G3 | the child's descriptor set as a caller-supplied value is `tool-authority/TA8`; the linear `Fd` from every open is `TA13` | `docs/arcs/tool-authority-arc.md:206`, `:211` | DESIGNED |
| G3 | `Reap` is a linear obligation, so a child is waited on exactly once | `lib/runtime/proc.chiral:25-28` | SEEDED |
| G3 | `poll2` waits on two linear sockets; `sock-recv` hands back the same `Sock`. Nothing rules out two processes each receiving first | `lib/ports/sock.port:71`; `docs/banks/port.md:266-267` | IMPLEMENTED |
| G3 | the sync and async question is shaped as continuation placement and left open; session typing is undecided | `docs/definitions/open-edges.md:368-375`; `docs/banks/port.md:270-286` | DESIGNED |
| G4 path naming | three naming crossings, all at `AT_FDCWD`. `open-create` sets `O_CREAT\|O_TRUNC` with neither `O_EXCL` nor `O_NOFOLLOW`, and no crossing sets `O_NOFOLLOW` | `lib/ports/file.port:14-15`; `lib/lowering/tal/sys.chiral:33`, `:655-671` | IMPLEMENTED |
| G4 | no check crossing on the path namespace: no `stat`, `access`, `rename`, `mkdir` or `unlink` row. `zero-python/Z10` adds `mkdir` and `unlink` | `lib/lowering/tal/target-linux.manifest:22-61`; `docs/arcs/zero-python-arc.md:78` | absent |
| G4 | ⚑ **a measured check-then-use pair.** The pty slave is named twice: `TIOCGPTN` reads the number from the master, then `open-rw` reopens `/dev/pts/<n>` by path | `lib/capability/session.chiral:41-43`; `lib/protocol/term.chiral:207-209` | IMPLEMENTED |
| G4 | the editor saves by the name it loaded, opening the path a second time at save | `prog/scriba/file-io.chiral:56`, `:179` | IMPLEMENTED |
| G4 | dirfd-relative naming is `tool-authority/TA9`, which reads `AT_FDCWD` hardcoded at `sys.chiral:33` | `docs/arcs/tool-authority-arc.md:207` | DESIGNED |
| G5 vocabulary | no `Judg` or `Reason` constructor names any of the four classes | `lib/typing/diag.chiral:99-113`, `:123-143` | absent |

Three facts govern the roster. **Inside one process the construction holds**:
no thread crossing, no handler, and every forked child execs. **The premise has
a breaker already designed**: E199 lowers `sock-send-fd`, after which two
processes map one region and move-only stops meaning exclusive. **Deadlock and
time-of-check have live instances** today or one row away: the pts reopen, and
the feed `TA16` will add beside a drain.

## What is missing, and its structure

| group | owns |
|---|---|
| G1 the construction pinned | the in-process absence of threads, handlers and post-fork code stated as a gate with a mutant, and each breaker named |
| G2 the shared region | one writer at a time over a region two processes map, by type: a `Pool` lent at commit and returned at release, and the raw `mmap` flags closed |
| G3 blocking topology | spawn and pipes that cannot wait on each other, and a stated discipline or limit for request and reply over sockets |
| G4 path naming | a path resolved once, the object held as an `Fd` after, and the open's link and create semantics stated |
| G5 vocabulary | the judgment each refusal speaks, and each class row's cells pointing at this arc |

### The edges that run against the order

| edge | direction | what crosses |
|---|---|---|
| G2 to G1 | against | G1's construction claim reads "no shared memory" and is true only while `sock-send-fd` has no lowering. `native-window/W5` (E199) removes that. A G1 gate pinned before G2's law exists pins a premise one row from false, so G1's census must list G2's crossing as the named breaker |
| G3 to `tool-authority/TA16` | against, outside the arc | the feed `TA16` builds is the half that creates the two-pipe hazard: a parent writing all input before draining blocks once the child fills its output pipe. The discipline has to bind the feed when it lands, so G3 runs ahead of a row in another arc |
| G4 to `tool-authority/TA13` | against, outside the arc | "the object is the `Fd` after the open" holds only once every open returns a linear `Fd`. Until `TA13`, G4's census can count path pairs and cannot refuse one |
| G5 to G1-G4 | against | every class reads `next` J, which reads as vocabulary first. A constructor for a class held by construction has nothing to refuse until G1 says which existing verdict refuses its breaker. G5 follows the laws it names |

## REQUIREMENTS

Six, each with the observation beside it, measured 2026-10-01.

1. **Inside one process, races and memory ordering hold by construction, and
   the construction is gated.** Observed as a dispatched phase that goes red
   when the permitted set gains `clone`, `clone3`, `vfork` or `futex`, when a
   `fork` call site's child arm reaches code other than crossings ending in an
   exec or `exit_group`, or when `signal` admits a handler other than SIG_DFL or
   SIG_IGN, each with a named mutant. Today no phase asserts any of the three.

2. **A region two processes map has one writer at a time, by type.** Observed
   as a negative fixture writing a `Pool` between its commit and its release,
   refused with a judgment, and a `MAP_SHARED` request outside `pool-create`
   refused. Today `wl-client.chiral:52` redraws after commit and
   `process.port:16` takes `flags` as `I64`.

3. **A spawn over pipes cannot block on capacity or on a retained write end.**
   Observed as a dispatched phase running a child that writes beyond the pipe's
   capacity, a filter child fed input larger than that capacity, and a parent
   that hands a write end away, each completing under a timeout, with a mutant
   that reorders drain and reap and goes red. Today the order at
   `sys.chiral:1201`, `:1205` is right and nothing gates it.

4. **Blocking over sockets carries a discipline, or the deadlock row says why
   it does not.** Observed as a decision file naming the discipline for request
   and reply over linear sockets, with a negative fixture of two parties each
   receiving first, or the `bug-classes.md:105` row's `owner` cell naming the
   limit and the row that states it. Today edge 14 leaves session typing
   undecided.

5. **A path is resolved once.** Observed as a census over `lib/` and `prog/`
   counting two naming crossings on one path value, at zero or each pair named
   in the census, and a fixture where a link planted at an `open-create` path is
   refused. Today the census would count two pts pairs and the scriba
   load-and-save pair, and no crossing sets `O_NOFOLLOW`.

6. **Each class speaks a judgment and its row names this arc.** Observed as
   `bug-classes.md:104-107` reading an `owner` row of this arc in all four, and
   cell J reading `yes` or naming the existing verdict that refuses the class.
   Today four `unrostered` owners and four `no` J cells.

## Roster

Eleven rows, none minted. **This arc allocates no number.**

| row | what | group | kind | origin | req | state | element |
|---|---|---|---|---|---|---|---|
| `concurrency/CC1` | the construction census: a phase that reads `target-linux.manifest` and fails on a row for `clone`, `clone3`, `vfork` or `futex`, with a mutant adding one. Phase 5 (`tools/test/syscall-manifest.sh`) already refuses an unregistered number; this row states which numbers the race and ordering claims rest on and names `sock-send-fd`'s lowering (`native-window/W5`, E199) as the breaker the census lists. **Seam**: `syscall-custody/SC1` owns the registry's rows and this row reads them. **Blocking condition**: none measured | G1 | tool | connect | 1 | open | `unminted` |
| `concurrency/CC2` | fork's child arm confined: a check over the TAL image that every `nb-sys-fork` call site's child arm reaches only crossings ending in `execve`, `execveat` or `exit_group`. Three sites today (`lib/lowering/tal/sys.chiral:452`, `:696`, `:1183` through `nb-cmd-child` at `:1221`); the comment at `lib/runtime/proc.chiral:4` claims one. **Design question**: whether the check rides `ck-tiprog` beside the number check or stands as its own pass. **Blocking condition**: none measured | G1 | law | bind | 1 | open | `unminted` |
| `concurrency/CC3` | `signal`'s handler closed to SIG_DFL and SIG_IGN, as a sum or an `I64` refinement, so no asynchronous handler is expressible. `lib/ports/process.port:18` takes a word, `nb-signal` writes it as `sa_handler` (`lib/lowering/tal/sys.chiral` `nb-signal-t`), and the one caller passes `1` (`prog/scriba/scriba-main.prog:20`). **Blocking condition**: none measured | G1 | port | bind | 1 | open | `unminted` |
| `concurrency/CC4` | the lent region: a `Pool` whose `Fd` has moved to a peer is lent at commit and writable again only after the peer's release, so writing a lent pool is refused. `pool-create` returns two linear capabilities on one `MAP_SHARED` region (`lib/ports/pool.port:15`, `lib/lowering/tal/sys.chiral:1041`); `prog/demo/wl-client.chiral:52` redraws after commit with no release. **Design question**: a typestate index on `Pool` or a separate lent porttype, and where the release event is decoded. **Seam**: `native-window/W5` lowers the send and `W3` negotiates sizes; this row takes neither. **Blocking condition**: research question R3 | G2 | law | new | 2 | open | `unminted` |
| `concurrency/CC5` | the raw `mmap`'s `flags` closed, so `MAP_SHARED` is reachable only through `pool-create`. `lib/ports/process.port:16` takes six `I64`s; the one caller maps `MAP_PRIVATE` anonymous (`lib/memory/arena.chiral:30`). **Seam**: [[arcs/memory-discipline-arc]] owns the arena's discipline; this row takes the flags argument only. **Blocking condition**: none measured | G2 | port | bind | 2 | open | `unminted` |
| `concurrency/CC6` | the spawn pipe order gated: a fixture child writing beyond the pipe's capacity through `raw-proc-spawn`, completing under a timeout, and a mutant reordering `nb-drain` and `wait4` (`lib/lowering/tal/sys.chiral:1201`, `:1205`) that hangs and goes red. The same discipline binds the feed: input larger than the capacity, written and drained without both blocking. **Seam**: `tool-authority/TA16` builds the feed and this row states the order it must keep and leaves `TA16` as written. **Blocking condition**: none for the drain half; the feed half waits on `TA16` | G3 | law | connect | 3 | open | `unminted` |
| `concurrency/CC7` | the retained write end: a pipe end placed in a child's supplied set moves out of the parent, so the child reads EOF. A fixture whose parent would keep a copy, refused by linearity. **Seam**: `tool-authority/TA8` supplies the set and `TA13` makes the open's `Fd` linear; this row is the negative fixture over both and builds neither. **Blocking condition**: `TA8` and `TA13` | G3 | tool | connect | 3 | open | `unminted` |
| `concurrency/CC8` | the socket blocking discipline: whether request and reply over linear sockets carry a duality discipline that rules out a cycle of receivers, a priority order, or a stated limit in the deadlock row. Edge 14 (`docs/definitions/open-edges.md:368-375`) and `docs/banks/port.md:270-286` leave session typing undecided. **Blocking condition**: research question R1, and the answer may be an author call on edge 14 | G3 | decision | new | 4 | open | `unminted` |
| `concurrency/CC9` | the path census: two naming crossings on one path value counted over `lib/` and `prog/`, each pair refused or named. The measured pairs are the pts reopen (`lib/capability/session.chiral:41-43`, `lib/protocol/term.chiral:207-209`) and scriba's load and save by name (`prog/scriba/file-io.chiral:56`, `:179`). `zero-python/Z10`'s `mkdir` and `unlink` join the counted set when they land. **Blocking condition**: `tool-authority/TA13` for refusal; counting needs nothing | G4 | tool | new | 5 | open | `unminted` |
| `concurrency/CC10` | the open's semantics stated: whether each naming crossing follows a final link and whether `open-create` may replace an existing file, as a closed set of flags with a planted-link fixture. `open-create` sets `O_CREAT\|O_TRUNC` with no `O_EXCL` or `O_NOFOLLOW` (`lib/lowering/tal/sys.chiral:663-671`). **Seam**: `tool-authority/TA9` owns dirfd-relative naming and `TA4` the inheritance default; this row takes the link and create bits only. **Blocking condition**: research question R2 | G4 | port | bind | 5 | open | `unminted` |
| `concurrency/CC11` | the judgments: a `Judg` or `Reason` constructor for each refusal `CC2`, `CC4`, `CC7` and `CC9` make, or for each class the existing verdict that refuses it named, and `bug-classes.md:104-107` `owner` cells pointed at this arc's rows. Text verdicts on the emit path stay `errors-as-values/EV17`'s. **Blocking condition**: the rows whose refusals it names | G5 | law | new | 6 | open | `unminted` |

### Coverage

Run 2026-10-01 against the table above.

- **Every requirement is served.** 1 by `CC1`, `CC2`, `CC3`; 2 by `CC4`, `CC5`;
  3 by `CC6`, `CC7`; 4 by `CC8`; 5 by `CC9`, `CC10`; 6 by `CC11`. None is
  unscheduled.
- **Every row serves a requirement.** All eleven name one. None is out of
  scope.
- **Every `origin` is defensible from the measurement.**
  - `CC1` is `connect`: the chokepoint and Phase 5 are ENFORCED and the
    manifest's absence of thread numbers is measured. The missing piece is the
    assertion joining them to the race claim.
  - `CC2`, `CC3`, `CC5`, `CC10` are `bind`: each crossing exists and works, and
    what it lacks is a surface that states its limit. The three fork sites, the
    `signal` word, the `mmap` flags and the open flags are all cited in G1, G2
    and G4.
  - `CC4` is `new`: `Pool` and `Fd` are built and linear, and no state of either
    says the region is lent. A grep for `release` over `prog/demo/wl-client.chiral`
    returns nothing.
  - `CC6` is `connect`: the drain-then-reap order is built at `sys.chiral:1201`,
    `:1205` and no fixture exercises it.
  - `CC7` is `connect`: `TA8` and `TA13` build the two halves and this row is
    the fixture over their join.
  - `CC8` is `new`: no discipline exists and the bank says not to assert one.
  - `CC9` is `new`: no census counts naming pairs.
  - `CC11` is `new`: `diag.chiral:99-113` has no constructor for any class.

### Which classes hold by construction

| class | held by | today |
|---|---|---|
| data races, in one process | construction: no thread crossing, no handler, children exec | `CC1`, `CC2`, `CC3` pin it |
| data races, across processes | nothing once E199 lowers. Today the send has no lowering | judgment, `CC4`, `CC5` |
| memory ordering | construction in one process, by the same absence. Across a shared region it rides the commit and release messages | `CC1` pins the first; `CC4` with R4 the second |
| deadlock over pipes | construction in `nb-run-cmd`'s order, unjudged, and open once `TA16` feeds stdin | `CC6`, `CC7` |
| deadlock over sockets | nothing | `CC8`, a decision |
| time-of-check to time-of-use | nothing. `TA13` makes the descriptor the object, which closes the use half | judgment, `CC9`, `CC10` |

### Research questions

Named for a `research` run. None was run here.

- **R1.** Which published disciplines give deadlock freedom for linear,
  move-only channels between processes, and what topology each forbids:
  propositions as sessions over classical linear logic, usage types with
  obligations and capabilities, and priority-based session types. Feeds `CC8`.
- **R2.** What Linux `O_NOFOLLOW`, `O_EXCL` and `openat2`'s `RESOLVE_*` flags
  each close against a path swapped between check and use, from which kernel
  version, and whether `TIOCGPTPEER` replaces the pts reopen. Feeds `CC9`,
  `CC10`.
- **R3.** What the Wayland `wl_shm` and `wl_buffer` protocol states about when
  a client may write a buffer after attach and commit, and what the release
  event guarantees. Feeds `CC4`.
- **R4.** What the x86-64 memory model and the kernel guarantee about writes to
  a shared mapping ordered before a socket send, as seen by the receiver after
  its receive. Feeds `CC4`'s ordering half.

## What this arc does not take

- **Spawn shape, the supplied descriptor set, dirfd naming, the feed, and the
  linear open.** `tool-authority/TA7`, `TA8`, `TA9`, `TA16` and `TA13` keep all
  five. Its resume item 6 (`docs/arcs/tool-authority-arc.md:338`) sent the two
  classes here and widened none of them; this arc edits none of them.
- **The sealed region.** `memory-discipline/M9` seals a region inside one
  process and stays that arc's. Its items 9 and 10
  (`docs/arcs/memory-discipline-arc.md:141-142`) sent races and ordering here.
- **The fd-passing lowering.** `native-window/W5` (E199) owns it. `CC4` is the
  law the lowered crossing must meet.
- **The registry.** `syscall-custody/SC1` owns the permitted set's rows. `CC1`
  reads them and adds none.
- **Text verdicts.** `errors-as-values/EV17` owns J for the emit path's text.

## Resume state

**2026-10-01: opened** from queue row FE9 (`.planning/DISPATCH-QUEUE.md:121`).
Eleven rows, six requirements, all `open` and `unminted`.

**Design `CC1` first.** It has no blocking condition, every input is measured
above, and it fixes the census the other G1 rows and G2's breaker are stated
against.

Measured drift on opening, outside this file's write surface:

- `lib/runtime/proc.chiral:4` says fork lives in one Category B primitive;
  three TAL bodies call `nb-sys-fork` (`sys.chiral:452`, `:696`, `:1183`).
  `:7` names `lib/sys-tal.chiral`, which does not exist, and `:108` says
  `raw-proc-spawn` is backed by a Python binding while
  `crossing-wraps.chiral:54` maps it to native `nb-run-cmd`.
- `bug-classes.md:107` reads "no shared-memory threads exist." True for
  threads; `pool-create` already maps `MAP_SHARED`, and E199 is the step that
  hands the region to a second process.
- The enforcement revisit `c150aa6` carries no line on deadlock, time-of-check
  or ordering. The two revisits that sent the classes here are `056b993` and
  `2f4f1bb`.

**2026-11-06: the scheduler measured, no row opened.** A cooperative scheduler
over moved linear continuations, the unbuilt half of open-edges edge 14, ran
as a probe with no new crossing: [[records/concurrency]] CN-01. Capture of a
linear handle by a closure holds by binder accounting (CN-02), a linear
consumer's result cannot feed an ω position (CN-03), and the scheduler's
remaining inputs are the clock crossing and a descriptor projection (CN-04).
Four author calls stand at `records/author-calls.md:752-755`; the roster row
for the scheduler opens once `:752` is ruled. `.planning/ASYNC-PLAN.md` holds
the proposed lesson order for the author to build it. `:755` ruled (b) 2026-11-22: the task table holds the `Sock` handles and builds its pollfd cell at the TAL floor, so no `sock-fd` projection exists.

## Roster, row added 2026-11-22

Registered by the lowering-and-emit session on the author's ruling at `records/author-calls.md:804` (a), for this lane to take.

| row | what | group | kind | origin | req | state | element |
|---|---|---|---|---|---|---|---|
| `concurrency/CC12` | a stackful task in the cooperative scheduler: a task pauses in the middle of a call chain and resumes later, on its own stack, through `lowering-and-emit/LE65`'s checked switch (a suspended context and a stack region, each used once, every fresh stack guarded by a gap sized to the image's largest frame). The switch's first consumer (`:804` ruled (a)); where the scheduler lives is still `:752` | scheduler | port | connect | 1 | open | `unminted` |
