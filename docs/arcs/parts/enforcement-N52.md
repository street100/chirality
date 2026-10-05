---
row: enforcement/N52
arc: enforcement
title: the bounded spawn: `nb-run-cmd` (`lib/lowering/tal/sys.chiral:1142`) changed in place so every child it starts runs under a deadline, seated here as option (B) by the ruling at `records/author-calls.md:703`. When the deadline passes the runner sends a gentle first signal, waits a grace, then kills the child's cgroup. **The grace is typed** (`:730`): a child the tree shows holds no handler for the first signal gets none, a child typed as cleaning up gets one, and a child the tree cannot type, an external ELF among them, takes the grace as a parameter of the run whose default is the strongest common published default, which the design derives from [[records/findings]] FD-114 §5 (five runners, 0 to 90 s) and states. **The kill is cgroup v2 `cgroup.kill`** (`:731`): each child runs in a cgroup of its own, so a descendant that called `setsid` dies with it (FD-114 §2, `LXCGROUPV2:1055-1059`). On a host with no writable cgroup v2 hierarchy the run is a refusal naming the missing hierarchy, and nothing falls back to a group kill, under `:553`. Timed out is its own outcome beside exited and signaled, and one `poll` loop drains stdout and stderr together and returns them apart (FD-100). Today the child redirects fd 1 only (`sys.chiral:1224`), the parent drains stdout to EOF before a `wait4` with options 0 (`:437`), and `nb-sys-poll` (`:302`) has no caller on this path. **Origin `new`, consumers named.** Under [[decisions/decision-primitive-with-consumer]] a `pair` row carries both halves as its own work (`:84-87`); here each consumer half is another row's, so this row's work is the primitive alone, and naming its consumers meets the decision's one rejection, a primitive with none (`:100-102`). **Consumers**: `E208`'s `gj-run`, whose timed-out arm and stderr observation are that SPEC's step 3 (`docs/elements/specs/E208-gate-judge-floor-adopted-native-SPEC.md:466-468`), and `concurrency/CC6`'s fixture child, which completes under a timeout (`docs/arcs/concurrency-arc.md:152`). **Open for the design**: (1) whether the bound reaches `nb-run-elf` (`sys.chiral:440-452`), which forks and reaps unbounded, the test floor running every ELF through it (`lib/evidence/test-floor.chiral:85`, `:120`); (2) whether the inherited stack limit is kept, the E208 SPEC measuring `RLIMIT_STACK` inherited and the spawn path setting none (`:531-542`); (3) the syscalls owed to `syscall-custody/SC1`: `kill` 62 on every branch, `mkdirat` 258 and the cleanup's `rmdir` 84 or `unlinkat` 263 for the cgroup, `setpgid` 109 optional since `setsid` is registered (`lib/lowering/tal/target-linux.manifest:58`), and `waitid` 247 with `pidfd_open` 434 as one branch of FD-100 §7's choice (`LXSYSTBL64:74`, `:96`, `:121`, `:270`, `:275`, `:361`); (4) whether any program the tree compiles ever sets SIGCHLD to `SIG_IGN`, the case in which `pidfd_open` after `fork` loses its race-free guarantee (FD-114 §4); the one disposition set today ignores SIGHUP (`prog/scriba/scriba-main.prog:20`); (5) where the type `:730` reads is carried, a program's port set or `nb-signal`'s handlers; (6) whether an unbounded run stays expressible ([[decisions/decision-child-run-deadline]] §8); (7) the cgroup's placement, by a write to `cgroup.procs` or by `clone3`'s `CLONE_INTO_CGROUP` (FD-114 §2), and whether v2's no-internal-process rule (`LXCGROUPV2:507-518`) reaches the runner's own cgroup. The author's second clause of `:731`, containment carried by the type system, is owed to `tool-authority`'s revisit ([[records/enforcement-arc]] EN-56)
kind: primitive | law | port | decision | tool
origin: new | bind | connect
req: <the numbered arc requirements this row serves>
status: draft
updated: 2026-10-04
---

# enforcement/N52: the bounded spawn: `nb-run-cmd` (`lib/lowering/tal/sys.chiral:1142`) changed in place so every child it starts runs under a deadline, seated here as option (B) by the ruling at `records/author-calls.md:703`. When the deadline passes the runner sends a gentle first signal, waits a grace, then kills the child's cgroup. **The grace is typed** (`:730`): a child the tree shows holds no handler for the first signal gets none, a child typed as cleaning up gets one, and a child the tree cannot type, an external ELF among them, takes the grace as a parameter of the run whose default is the strongest common published default, which the design derives from [[records/findings]] FD-114 §5 (five runners, 0 to 90 s) and states. **The kill is cgroup v2 `cgroup.kill`** (`:731`): each child runs in a cgroup of its own, so a descendant that called `setsid` dies with it (FD-114 §2, `LXCGROUPV2:1055-1059`). On a host with no writable cgroup v2 hierarchy the run is a refusal naming the missing hierarchy, and nothing falls back to a group kill, under `:553`. Timed out is its own outcome beside exited and signaled, and one `poll` loop drains stdout and stderr together and returns them apart (FD-100). Today the child redirects fd 1 only (`sys.chiral:1224`), the parent drains stdout to EOF before a `wait4` with options 0 (`:437`), and `nb-sys-poll` (`:302`) has no caller on this path. **Origin `new`, consumers named.** Under [[decisions/decision-primitive-with-consumer]] a `pair` row carries both halves as its own work (`:84-87`); here each consumer half is another row's, so this row's work is the primitive alone, and naming its consumers meets the decision's one rejection, a primitive with none (`:100-102`). **Consumers**: `E208`'s `gj-run`, whose timed-out arm and stderr observation are that SPEC's step 3 (`docs/elements/specs/E208-gate-judge-floor-adopted-native-SPEC.md:466-468`), and `concurrency/CC6`'s fixture child, which completes under a timeout (`docs/arcs/concurrency-arc.md:152`). **Open for the design**: (1) whether the bound reaches `nb-run-elf` (`sys.chiral:440-452`), which forks and reaps unbounded, the test floor running every ELF through it (`lib/evidence/test-floor.chiral:85`, `:120`); (2) whether the inherited stack limit is kept, the E208 SPEC measuring `RLIMIT_STACK` inherited and the spawn path setting none (`:531-542`); (3) the syscalls owed to `syscall-custody/SC1`: `kill` 62 on every branch, `mkdirat` 258 and the cleanup's `rmdir` 84 or `unlinkat` 263 for the cgroup, `setpgid` 109 optional since `setsid` is registered (`lib/lowering/tal/target-linux.manifest:58`), and `waitid` 247 with `pidfd_open` 434 as one branch of FD-100 §7's choice (`LXSYSTBL64:74`, `:96`, `:121`, `:270`, `:275`, `:361`); (4) whether any program the tree compiles ever sets SIGCHLD to `SIG_IGN`, the case in which `pidfd_open` after `fork` loses its race-free guarantee (FD-114 §4); the one disposition set today ignores SIGHUP (`prog/scriba/scriba-main.prog:20`); (5) where the type `:730` reads is carried, a program's port set or `nb-signal`'s handlers; (6) whether an unbounded run stays expressible ([[decisions/decision-child-run-deadline]] §8); (7) the cgroup's placement, by a write to `cgroup.procs` or by `clone3`'s `CLONE_INTO_CGROUP` (FD-114 §2), and whether v2's no-internal-process rule (`LXCGROUPV2:507-518`) reaches the runner's own cgroup. The author's second clause of `:731`, containment carried by the type system, is owed to `tool-authority`'s revisit ([[records/enforcement-arc]] EN-56)

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** <one line, what must become true>.
- **Serves:** requirement <N> of [[arcs/enforcement-arc]], "<the requirement, quoted>".
- **Goal:** [[goals/<name>]], condition <N>.

## 2. What the tree holds

Measured. The bank comes first: a feature that is one thing elsewhere is here a
sum of shards, each in its own home, usually mostly built.

- **Bank:** [[banks/<name>]], <the refraction, and which shards touch this row.
  If the concept has no bank, say so and build one before continuing>.

| what exists | where | rung | reached by |
|---|---|---|---|
| <shard> | `file:line` | DESIGNED / SEEDED / IMPLEMENTED / ENFORCED | <what calls it, or nothing> |

## 3. The delta

<What is missing once §2 is subtracted. Not a restatement of §1.>

**Verdict:** <a real delta, or `closed`>.

> An empty delta is a real result and the most valuable one this stage produces.
> If §2 finds the work built, say so here, write `closed by §3` into §4 and §5,
> mint nothing, and name the shards that cover it.

## 4. The shapes

<At least two candidate forms, unless the tree settles it.>

### Shape A: <name>
- **Form:** <what it looks like>
- **Costs:** <what it spends>
- **Forbids:** <what it makes impossible, and whether that is wanted>

### Shape B: <name>
- …

**Or, the tree settles it:** <the citation showing the shape is forced. The row
is `direct`: it mints and goes to implement with no SPEC, because the defect is
the blueprint.>

## 5. The call

- **Chosen:** <Shape X>, because <the reason>.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | <q> | RESOLVED / DEFERRED(row or minted E#) / NEEDS-AUTHOR | <the settled doc cited, the row it waits on, or the author call owed> |

RESOLVED cites a settled doc. DEFERRED points at something that already exists.
NEEDS-AUTHOR sets `status: blocked` and earns a row in [[records/author-calls]].

## 6. The mint packet

- **Elements:** <one, or several with the reason they split. Where two parts
  constrain each other, one element covers both>.
- **Band:** <`E<a>-E<b>` per [[decisions/decision-lane-split]], or `UNASSIGNED`>.
- **Catalog row:**
  `| E<NN> | <title> | <kind> | <ref> | <refclass> | <rationale> | <track> |`
- **Ledger row:**
  `| E<NN> | <category> | <module> | design | <track> |`
- **Size:** <files touched, lines, and the basis for the estimate>.
- **Related:** [[links]].

Every `E#` named here is already minted. Where one is owed, this names a roster
row instead.
