---
node: decision-child-run-deadline
layer: decision
related: [records/author-calls, arcs/enforcement-arc, arcs/concurrency-arc, arcs/tool-authority-arc, arcs/zero-python-arc, arcs/sys-face-arc, decisions/decision-primitive-with-consumer, decisions/decision-lane-split, decisions/decision-work-ids, records/findings, working-discipline, index]
status: narrowed
updated: 2026-10-04
---

# Decision: a child run under a deadline, with stderr apart, is built in `nb-run-cmd` itself, under a new enforcement pair row

Derived 2026-10-04 under `.planning/protocol/reconcile.md`, verdict `DISSOLVED`.
It is `draft` until the check run that follows every dissolution has tried to
revive an eliminated option. The author keeps a veto ([[records/author-calls]],
the row *"Where a child run under a deadline, with stderr captured apart, is
built, and which roster row owns it"*).

## 0. The fork

Two questions in one call. **Which roster row builds** a child run that holds a
wall deadline, kills the child when it passes, keeps timed out apart from exited
and signaled, and returns stderr apart from stdout. **Where in the code** it
goes: in the one native spawn routine, `nb-run-cmd`
(`lib/lowering/tal/sys.chiral:1142`), or in a second routine beside it.

The gap, re-read at its lines on 2026-10-04 at `383173a`:

- `nb-cmd-child` dup2s onto fd 1 only (`sys.chiral:1224`), so the child writes
  stderr to the parent's fd 2.
- The parent drains stdout to EOF with `nb-drain` (`:1201`) and then calls
  `nb-sys-wait4` (`:1205`), whose options word is the constant 0
  (`:428-437`). It blocks with no bound.
- `nb-sys-poll` is built (`:302`) and `nb-run-cmd` never calls it.
- `Child` holds one `io Bytes`, the stdout (`lib/runtime/proc.chiral:32-33`).
- `raw-proc-spawn` routes to `nb-run-cmd` at
  `lib/lowering/tal/crossing-wraps.chiral:54`. The comments at
  `proc.chiral:108-109` and `:116` still say a Python binding backs it.

**The answer.** Option B, in place. A new `pair` row on
[[arcs/enforcement-arc]] builds the primitive, and E208's `gj-run` is its
consumer (`docs/elements/specs/E208-gate-judge-floor-adopted-native-SPEC.md:48-51`).
The next free id is `enforcement/N52`, read 2026-10-04. The primitive is
`nb-run-cmd` changed where it stands: a deadline the caller passes, the child in
a group of its own, the group killed when the deadline passes, a second pipe on
fd 2, both pipes and the exit drained in one `poll` loop, and a result that
keeps timed out apart from exited and signaled, with stdout and stderr as two
byte strings. The row runs its own pipeline and lands before E208's step 3,
whose fixture judge is `gj-run`'s first caller
(`.planning/E208-UNBLOCK-ROADMAP.md`, wave 1b).

## 1. The options

| # | option | shape |
|---|---|---|
| A | E208's SPEC gains a step that changes `nb-run-cmd`, and E208 owes the build rule | proper |
| B | a new `pair` row on the enforcement arc, the primitive with `gj-run` as consumer, its own pipeline, landing before E208's step 3 | proper |
| C1 | `concurrency/CC6` widened from the drain-order law to the primitive | proper |
| C2 | a new concurrency row for the primitive, with E208 as consumer | proper |
| D | `tool-authority/TA8` or `TA16` widened to carry it | proper |
| H | `zero-python/Z4`, E33's `built` row, re-opened to carry it | proper |
| I | a `sys-face` row | proper |
| N | the gates go without the deadline and without stderr | not at all |
| W | a shell `timeout` around the child, and `2>file` read by the judge | improper split |

Every option that builds forks once more:

| sub-option | shape |
|---|---|
| in place | `nb-run-cmd` changed; one routine, the deadline a parameter |
| beside (E) | a second TAL routine and a second extern beside `nb-run-cmd`, which stays as it is |

H, I and the sub-fork are the options no document wrote down.

## 2. Refused at step 1

**W.** The inventory names both halves as interims
(`.scratch/E208-crypto-gate-inventory.md:88`, `:97-98`). Under W the kill stays
in shell, which `records/author-calls.md:546` refuses for a gate, and a native
primitive replaces it later. That is the stand-in §Proper or not at all refuses
before any test, and the roadmap refused it on the same grounds.

## 3. Eliminated

| option | removed by |
|---|---|
| N | `records/author-calls.md:546`, every gate is chirality, and `:549`, every gate owes a run mutant. E207's stop mutant never returns (`.planning/DISPATCH-QUEUE.md:764`). With no deadline its gate either drops a mutant `:549` requires or runs it in shell, which `:546` refuses. Scope is no ground: [[goals/enforcement]] is in scope |
| A | `docs/decisions/decision-primitive-with-consumer.md:89-91`: a pair mints as one element only where its halves are unbuildable apart. These halves build apart. E208's step 2 writes `gj-run`'s three-armed sum over today's spawn (SPEC `:227-244`). The primitive's own fixture runs through `proc-spawn` the way `prog/samples/a5_proc_spawn.prog:11` does. A also breaks the design E208 minted on: Shape J puts the floor outside the compiler's closure *"so no BUILD RULE cycle"* (`docs/arcs/parts/enforcement-N10.md:217-218`), and the SPEC stops any step whose blob changes (SPEC `:191-198`) |
| C1, C2 | `docs/arcs/README.md:98`: a row serving none of its arc's requirements is out of scope. The deadline half serves concurrency's requirement 3, whose gate completes *"under a timeout"* (`docs/arcs/concurrency-arc.md:116-121`). The stderr half serves none of the six (`:103-139`). The two halves are one routine: a second pipe forces a drain of both at once, or the child blocks on a full stderr while the parent waits on stdout's EOF (FD-100 §1; inventory `:93`). So any concurrency row carries a half its arc does not require. C1 also changes `CC6`'s kind, `law` (`:152`), into a primitive |
| D | `docs/arcs/README.md:98`. Tool-authority's six requirements (`docs/arcs/tool-authority-arc.md:150-189`) are naming, flags, giving a descriptor, the constructed child, the ask, and the placement check. Neither a deadline nor a captured stderr serves one. `TA8` also turns on author call 1 (`:206`), a dependency the gate floor does not have. `TA16` is the stdin feed (`:214`) |
| H | `docs/arcs/README.md:98`. `Z4` is `built` (`docs/arcs/zero-python-arc.md:72`), and its arc's four requirements (`:30-36`) are no `.py`, `tools/` deleted, each replacement verified, each on the tree's floor. The deadline serves none |
| I | sys-face rosters built crossing elements for [[goals/self-hosting]] condition 5 (`docs/arcs/sys-face-arc.md:11-19`). A new primitive is no built element, and requirement 6 (`:163-168`) is about declared stubs with no body |
| E | P4 and two measurements, below |

**B is served at both halves.** [[arcs/enforcement-arc]] requirement 5, the
tooling is chirality's (`docs/arcs/enforcement-arc.md:319`), and requirement 6,
every gate row names a mutant that is run (`:376`). The stop mutant needs the
deadline. E207's rows N1 and N2 and mutant M8 read the compiler's refusal on
stderr (`.planning/DISPATCH-QUEUE.md:764`).

**E, the second routine.**

- **P4** (`PRINCIPLES.md:123-130`): the well-behaved shape is the default and
  the risky one is opted into loudly. Under E today's routine stays the cheaper
  call for every caller, unbounded and dropping stderr. One of those callers is
  `ag-bash`, which hands a model's string to `/bin/sh -c`
  (`prog/shilpa/turn.chiral:61-63`). In place, the bounded run is the only
  routine. An unbounded run, if a caller is owed one, is a value that caller
  writes.
- **Measured, fork sites.** `nb-sys-fork` is called at three sites
  (`sys.chiral:452`, `:696`, `:1183`), each one `concurrency/CC2` must confine
  (`concurrency-arc.md:148`). E adds a fourth, and a second drain order for
  `CC6` to gate.
- **Measured, the cost of in place.** `raw-proc-spawn` is declared twice
  (`proc.chiral:110`, `prog/shilpa/turn.chiral:46`) and called at two sites
  (`proc.chiral:129`, `turn.chiral:63`). `proc-spawn` is called at two
  (`lib/evidence/harness.chiral:12`, which E208's step 8 deletes, and
  `prog/samples/a5_proc_spawn.prog:11`). `run-filter` is called nowhere.
  `Child` is declared twice with one layout (`proc.chiral:32-33`,
  `turn.chiral:35-36`). Changing the routine where it stands touches four
  declarations and three live call sites.
- **Sources** (§6): every pinned library holds one routine with the deadline as
  a parameter. None keeps an unbounded twin beside it.

**The splitting law reaches the sub-fork by analogy only.**
`docs/definitions/splitting-law.md:15-26` cuts modules by typeability category.
`nb-run-cmd` is one TAL body in a substrate module, and a deadline keeps it in
its category. Read as an analogy, a bounded and an unbounded run differ only in
the deadline's value, so a split between them would be the spurious kind.
[[decisions/decision-created-def-origin]] `:142-147` recorded the same limit,
and no elimination here rests on the law.

## 4. The survivor against the principles

| principle | predicate | B in place |
|---|---|---|
| P1 (`PRINCIPLES.md:26-32`) | everything the substrate does is named and so gateable | a child that runs forever is the path a gate cannot bound today. The deadline names it, and the kill closes it |
| P2 (`:51-64`) | the cost is in the type | timed out becomes a constructor of the run's result, so every caller cases on it. Today a hang has no constructor |
| P3 (`:87-90`) | non-termination sits on the membrane | the parent holds the deadline at the crossing. The judge's interior never times anything |
| P4 (`:123-130`) | the safe shape is the cheap default | §3, E |
| P5 (`:149`) | where proof runs out, independent copies agree | no option splits a truth, so P5 does not reach this fork |

## 5. Constraints read at their words

- **`records/author-calls.md:546` and `:547`.** The mechanism is native TAL and
  the policy lives in `lib/evidence/gate-judge.chiral`. Nothing in B runs in
  shell.
- **`:698`.** Judges are raw `.chiral` with `.port` files. The floor imports
  `runtime/proc`, which B changes and keeps outside the closure (E208 SPEC
  `:161`).
- **[[decisions/decision-lane-split]] `:40-62`.** Bands are advisory and an arc
  mints the next number free tree-wide. Enforcement's share `E184-E189` is spent
  (`:33-36`) and blocks nothing. Concurrency holds no band either
  (`concurrency-arc.md:16-20`). The lane rule does not tell B from C.
- **[[decisions/decision-work-ids]].** The row carries an arc-local id until its
  design audit passes. A revisit of the enforcement arc writes it.
- **[[working-discipline]] `:15-50`.** `sys.chiral`, `crossing-wraps.chiral`
  and `target-linux.manifest` are compiler source. B owes the build rule up to
  `C4`, and each of A to I owed the same, so the rule eliminates nothing.
- **[[decisions/decision-primitive-with-consumer]].** `origin` is `pair`, and
  both halves sit in one arc, the case that decision rules on. Its open question,
  which arc holds a pair split across two (`:126-128`), does not arise.
- **§Proper or not at all.** B is complete for its consumers: deadline, group
  kill, timed out kept apart, both pipes drained together. It leaves the stdin
  feed to `TA16` and the supplied descriptor set to `TA8`, and nothing in B
  stands in for either.

## 6. Sources

[[records/findings]] FD-100, its pins under `.planning/sources/`.

| system | its answer | what it bakes in | transfers |
|---|---|---|---|
| CPython `subprocess` | `run`, `call` and `check_output` all run one `Popen` (`PYSUBPSRC:510`, `:669`) and hand `timeout` to `communicate` (`:671`), which polls both pipes on Linux (`:249`, `:2427-2429`) and waits on the exit through a pidfd (`:2242`) | `timeout=None` by default (`:628`), the kill left to the caller (`PYSUBPDOC:856`) | the one routine and the single-threaded `poll` loop. The unbounded default does not transfer, under P4 |
| Go `os/exec` | one `Cmd`, a goroutine per pipe (`GOEXEC:222`), `Cancel` and `WaitDelay` on the same struct (`:287`, `:314`) | threads, and pipes read to EOF when `WaitDelay` is zero, the default (`:311`) | the one object. Threads do not: the permitted set holds no `clone`, `clone3` or `futex` (`lib/lowering/tal/target-linux.manifest:22-61`) |
| LLVM lit | the runner calls `communicate` (`LITUTIL:307`) and kills from a timer thread (`:304`) | threads | the split: the library owns the run, the runner consumes it |
| coreutils `timeout` | a separate process between caller and child (`CUTIMEOUTC:124`, `:567`) | a shell between the judge and its child | none: option W |

Every pinned library owns the deadline, the kill and the drain in its spawn
routine, and its test runner is a consumer. That is B's primitive and
consumer, and it is the in-place branch. The sources place code and say nothing
of rosters, so the row choice among A, B and C rests on §3.

## 7. Measured

All on 2026-10-04 at `383173a`.

| what | command | result |
|---|---|---|
| callers of the spawn | `grep -rn --include='*.chiral' --include='*.prog' --include='*.port' -E '\b(raw-proc-spawn\|proc-spawn\|run-filter)\b' lib prog tools` | §3, E |
| fork sites | `grep -n '"nb-sys-fork"' lib/lowering/tal/sys.chiral` | the body at `:424` and three calls, `:452`, `:696`, `:1183` |
| the routine in the closure | `chirality_blob_file "lib:prog" prog/compiler.prog`, then grep its `end-module` keys | `lowering/tal/sys`, `lowering/tal/crossing-wraps`, `lowering/tal/sys-check` and `lowering/tal/target-linux` present. 63 distinct keys |
| syscalls registered | `target-linux.manifest:22-61` | `poll` 7, `fork` 57, `wait4` 61, `setsid` 112 present. `kill` 62, `setpgid` 109, `waitid` 247 and `pidfd_open` 434 absent |
| kernel | `uname -r` in the sandbox | `6.12.109`. `pidfd_open` needs 5.3 and `P_PIDFD` 5.4 (FD-100 §4) |
| the next id | `grep -rn 'enforcement/N52'` over the tree | none. The roster ends at `N51` (`docs/arcs/enforcement-arc.md:605`) |
| a phase running the spawn | `grep -rn 'a5_proc_spawn\|prog/shilpa' tools/test/*.sh` | none |

## 8. What it leaves open

Each item is work the survivor queues. None is a reason to build less.

- **The row.** A `revisit` of [[arcs/enforcement-arc]] writes the `pair` row,
  kind `primitive`, requirements 5 and 6, consumer `gj-run`. It then runs
  `element-design`, its audit, the mint, `design-to-spec`, its audit, and
  implement under the build rule.
- **E208's SPEC** (the roadmap's wave 2): `gj-run`'s sum gains a timed-out arm
  and a stderr observation, and step 3 waits on the new row.
- **The mechanism.** FD-100 §7 leaves three choices unsettled: a `poll` timeout
  or a `timerfd`; a pidfd from `clone3` with `CLONE_PIDFD` or from `pidfd_open`
  after `fork`; and the grace between the first signal and `SIGKILL`. The design
  picks each or names the research it owes. The grace is a number that sets a
  bar, so the design states its reason or it goes to the author.
- **Whether an unbounded run stays expressible**, and how a caller writes one.
  The bounded run is the default.
- **The registry.** Four numbers enter the permitted set, and those rows are
  `syscall-custody/SC1`'s. `concurrency/CC1`'s census reads them, and
  `concurrency/CC2`'s child-arm check meets a child that calls `setpgid` and
  `dup2` on fd 2 before its exec.
- **`concurrency/CC6`.** Its mutant names the drain-then-`wait4` order
  (`concurrency-arc.md:152`), which B replaces with one `poll` loop. `CC6`
  stays the law on the order and owes a revisit to restate it.
- **`TA16` and `TA8`.** The feed joins the same loop when it lands, as CPython
  registers stdin in the same selector (`PYSUBPSRC:2425`). `TA8`'s supplied set
  includes fd 2.
- **Stale comments.** `proc.chiral:3-7`, `:108-109` and `:116` name a Python
  binding and `lib/sys-tal.chiral`. B's implement corrects them in the file it
  edits.
- **`turn.chiral`'s copy** of `Child` and of the extern. B changes it with the
  layout, unless `tool-authority/TA2` has retired it first.

## 9. The check

Run 2026-10-04 under `.planning/protocol/reconcile.md` §What keeps a
dissolution honest, against this note and the register row at
`records/author-calls.md:703`. **Result: `C2` revived, so the verdict reads
`NARROWED`, with `B` and `C2` left.** Both build the same code in place. What
remains is which arc seats the row.

**`C2` comes back.** §3 removes it by `docs/arcs/README.md:98`, whose predicate
is *"A row serving none is out of scope"*. A concurrency row for the primitive
serves requirement 3, whose gate completes *"under a timeout"*
(`docs/arcs/concurrency-arc.md:116-121`), so the predicate is false of it. That
the same row also carries a stderr half no concurrency requirement names is
nowhere a ground in `README.md:96-99`. The same requirement makes `CC6` a second
consumer of the deadline: under `:546` its gate is chirality, and its fixture
child must complete under a timeout (`concurrency-arc.md:152`). §5's seat
argument rests on [[decisions/decision-primitive-with-consumer]] `:126-128`
leaving a cross-arc pair unruled. `records/lenses/problems.md` PRB-85 records
that those lines argue from a one-arc rule the author struck, and an unruled
case removes no option. `records/author-calls.md:557` called the seat of a
gate row *"clerical"* once. Whether that reaches this row is the author's.

| attacked | result |
|---|---|
| `N` | holds. `:546` and `:549` read as quoted, and E207's stop mutant needs the bound (`.planning/DISPATCH-QUEUE.md:764`) |
| `W` | holds. The inventory names both halves interims that do not close the gap (`.scratch/E208-crypto-gate-inventory.md:88`, `:97-98`) |
| `A` | holds on `decision-primitive-with-consumer.md:89-91`. Its second ground is read too strongly: E208 SPEC `:191-198` stops a step whose blob differs and then puts it under the full recipe to `C4`, and `enforcement-N10.md:217-218` places the floor module outside the closure. Neither forbids a step from changing the closure |
| `C1` | holds. `CC6`'s kind is `law` (`concurrency-arc.md:152`) |
| `C2` | revived, above |
| `D` | holds. Requirement 4 asks for a descriptor set the caller supplies (`tool-authority-arc.md:172-175`). A stderr pipe fixed by the routine is no such value |
| `H` | holds. `Z4` is `built` (`zero-python-arc.md:72`), and requirements 1 to 4 (`:30-36`) name no spawn behaviour |
| `I` | holds. Requirement 6 is about declare-only stubs (`sys-face-arc.md:163-168`), and the new numbers are `syscall-custody/SC1`'s |
| `E` | holds, on a narrower reading. §3 says that in place *"the bounded run is the only routine"*. `nb-run-elf` forks and calls `wait4` unbounded (`lib/lowering/tal/sys.chiral:440-452`), and the test floor runs every ELF through it (`lib/evidence/test-floor.chiral:192`, `:227`). P4 still separates in place from beside, because `E` leaves `nb-run-cmd` itself unbounded. Whether the bound reaches `nb-run-elf` is unlisted and belongs in §8 |
| a source assumption | none found. FD-100's pins (`PYSUBPSRC`, `GOEXEC`, `LITUTIL`, `CUTIMEOUTC`) place code and say nothing of rosters, as §6 states |
| `B`'s `req` cells | match. Requirement 5 is at `enforcement-arc.md:319` and 6 at `:376` |
| `B`'s `origin` | `pair` fits only loosely. `README.md:74` makes a `pair` row name both halves as its work, and here the consumer half, `gj-run`'s timed-out arm and stderr observation, is E208's SPEC revision (§8). The row reads as `new` with its consumer named, or as `pair` with that dependency stated |
| the group kill | safe if the kill precedes the reap. An unreaped child keeps its pid, so the kernel cannot hand its group id to another process. A grandchild that calls `setsid`, as `nb-spawn-in-pty` does (`sys.chiral:700`), leaves the group and escapes the kill. That limit goes in the design |
| the four syscalls | overclaimed. In the child, `setsid` (manifest `:58`) also makes a new group led by the child's pid, so `setpgid` is optional. `waitid` and `pidfd_open` are one branch of FD-100 §7's open choice, and §4 of that row gives `WNOHANG` beside a `poll` timeout as the other. Only `kill` is required whichever branch the design picks. The register row's *"Four syscalls the run needs"* should read that way |
| §7's measurements | re-read and they hold: `nb-sys-fork`'s body at `:424` and calls at `:452`, `:696`, `:1183`; manifest `poll` 7 `:38`, `fork` 57 `:52`, `wait4` 61 `:53`, `setsid` 112 `:58`; no row for 62, 109, 247 or 434; no `enforcement/N52` in the tree |

Owed research, for the design and not for this verdict: `setpgid.2` and
`setsid.2` pinned, as FD-100's evidence line left `setpgid.2` fetched and
unpinned. The choice between them needs a pin.
