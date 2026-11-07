# ASYNC-PLAN: the cooperative scheduler, measured and proposed

Written 2026-11-06 for a session. The measurements are `records/concurrency.md`
CN-01 to CN-04 and the probes `tools/test/samples/_wip/cn-*.prog`. The calls
are `records/author-calls.md:752-755`. This file is the relay: the lesson
order the author asked for, to build it themselves, and nothing here is
settled until a call is ruled and a roster row opens in
`docs/arcs/concurrency-arc.md`.

## What the tree already decided

`docs/definitions/open-edges.md` edge 14 and `docs/banks/port.md` §2: sync
versus async is continuation placement. A continuation is one linear closure
over the `KontMsg` sum, graded by what it captures (`decision-effect-facets`).
Sync resumes it in place. Async moves it to the handler and a scheduler
resumes it later. Both poles were ruled legal machinery; the unbuilt part was
named as "a runtime scheduler for moved continuations". `banks/effect-and-alarm`
rules out a handler primitive and a monadic IO: the algebra rides ports, rows
and ordinary closures. `concurrency-arc` CC1 pins that no thread crossing
exists, so async here is cooperative by construction: one poll, one unit of
work per tick, no preemption.

E256 (this month) is what made this buildable: closures now lower, so a
continuation is a first-class value at the native floor.

## What ran today, with the tracked compiler

`tools/test/samples/_wip/cn-sched.prog`, 60 lines, no new crossing, exit 42: a `Tasks`
table of `(fd, (1 k (=> Cond TaskR)))`, one `poll-fds` over the held fds, the
ready task detached, applied once, finishing or re-registering. Two reader
tasks over two socketpairs both completed.

Capture probes:

| probe | shape | result |
|---|---|---|
| p_cap | `(let (1 k (the (=> I64 Unit) (lam (m) (sock-close a)))) (k 0))` | runs |
| p_cap_field | same closure in a `(1 k ...)` data field, cased out, applied once | runs |
| p_once1 | `mk` returns a closure over a q1 Sock, bound `(let (1 k (mk a)))` | runs |
| p_twice1 | `(twice (mk a))` with `twice` taking the closure at ω | refused, field binder usage mismatch |
| p_once | `(let (k (mk a)))` at ω, applied once | refused: the ω let scales `a` |

So capture is graded by binder accounting and holds whenever the handle has a
name. PRB-101's residue is narrower than its text: only a closure over an
unnamed linear result (a call's return never bound) escapes. CK20 stays open
for that case.

The ergonomic wall, measured in t2a to t2f: a call that consumes a linear value
cannot have its result used in an ω position. `(+ 1 (run rest))` refuses,
`(let (1 c (run rest)) (+ 1 c))` refuses, `(let (c (run rest)) ...)` refuses.
The accepted idiom is the one `lincoll.chiral` uses: return a data wrapper and
case on it, or pass the result on at a q1 parameter. This is strict QTT and a
one-rule kernel relaxation is the natural lesson 0.

## The lessons, each one unit, each ending in a gate

L0, kernel, one rule. The ω-let on a non-linear result type checks its value
at q1 rather than scaling by ω. Where: `check-let` and `uscale` in
`lib/typing/kernel.chiral` (:671-677 is the let fold), `is-linear` to decide
the type. Judg already has `r-usage`. Gate: a positive fixture of
`(let (c (run rest)) (+ 1 c))`, the negative of a linear-typed c, a mutant that
removes the `is-linear` test, in Phase 6. What you learn: usage vectors,
`qfits`, how a kernel rule is argued sound (a non-linear value may be
duplicated; the resources inside the value's computation were spent once).

L1, the seam, pure data. Its lesson plan is `.planning/ASYNC-L1-PLAN.md`, the
lesson itself `.planning/ASYNC-L1-LESSON.md` with its answer key under
`.planning/lessons/async-L1/` (CN-07),
and the seam ran today as `tools/test/samples/_wip/cn-seam.prog` (CN-06). `await` as a type before any scheduler: the author's
ruling that the holder of the suspended position is the frozen base and a
scheduler is a conformer (principle 4). `Wait` is the closed sum of what a
suspension waits on, with the handle inside it; `Woke` is exactly what resumes
it; `Susp` is one wake condition and one linear continuation `(=> Woke Step)`;
`Step` is done, next, or a fork into two. Lives at `lib/runtime/susp.chiral`,
no crossing. Gate: a suspension dropped refuses, applied twice refuses, a
`Woke` of the wrong arm refuses. What you learn: pushing the invariant into
the type so every later piece conforms rather than configures.

L2, crossing, four pieces. `time-mono` to `clock_gettime(CLOCK_MONOTONIC)`.
TAL wrapper in `lib/lowering/tal/sys.chiral` (copy the call `nb-now-ms-t`
already makes), manifest row in `target-linux.manifest`, crossing row in
`crossing-wraps.chiral`, carrier already in `porttype-word?`. Then the mint:
`Clock` has no constructor, so `clock-open (=> Unit Clock)` like `env-open`,
or the entry receives it. Gate: `supervisor.chiral` lowers for the first time
and `e42_supervisor_accept` leaves KNOWN_FAIL. What you learn: the whole
crossing pattern, and capability provenance as a design question.

L3, surface plus one TAL arm. Nonblocking readiness: `fcntl` lowers, so
`F_SETFL O_NONBLOCK` is a surface call. `sock-recv`'s TAL splits read into
error, zero and data; EAGAIN (-11) lands in `recv-err` with text. Add a
`recv-again (1 s Sock)` arm so a would-block returns the handle. What you
learn: adding an arm to a crossing's result sum through the TAL `ti-tcase`.

L4, surface. The scheduler proper, the seam's first conformer: `cn-sched.prog`
merged with `supervisor.chiral`, over `Susp`. The table replaces `SockVec`, closure application replaces
the `notify` stub, `AlarmSet` and `wait-ms` fold deadlines into the poll
timeout as they already do. A task is `(=> Cond TaskR)` and `TaskR` gains a
`t-sleep (ms) (1 k ...)` arm. Lives at `lib/runtime/sched.chiral`. What you
learn: the linear-table idioms, and why the loop is productive rather than
total.

L5, design call, then surface. Poll needs fds and `Sock` is opaque. Either a
`sock-fd` projection (an `I64` escapes, aliasable) or the table is keyed by the
handle and builds the pollfd cell during its own walk, as `lincoll` intended.
Recommend the second: nothing unlinear leaves the table. What you learn: where
a convenience would open an aliasing hole, and how the type closes it.

L6, gate. A native judge on `lib/evidence/gate-judge.chiral`, the
`prog/gate-*.chiral` pattern, rows: two tasks complete; a task dropping its
handle refuses; a task applied twice refuses; a stale fd detaches; a deadline
fires with no fd ready. Mutants on detach, on the done count, on the scaling
rule from L0. A `run_phase` line. What you learn: `judge.sh`, the registration
witness, what a killed mutant proves.

L7, discipline. The concurrency arc has eleven rows about races, regions and
deadlock and none for the scheduler. Open the roster row, run `element-design`
on it, audit, mint, then spec. Move open-edges edge 14 and the port bank's
build-state from DESIGNED to built, and give the deadlock row in bug-classes
an owner. What you learn: the pipeline as its author.

Parallelism is not in this list on purpose. It is `proc-spawn` and pipes,
already built; a task that wraps a child's pipe fd is an L3 task.

## The calls only the author makes, `records/author-calls.md:752-755`

1. L0's relaxation: accept the rule, or keep strict QTT and the wrapper idiom.
2. Clock provenance: minted from `Unit` like `env-open`, or handed to the entry.
3. `sock-fd` projection, or handle-keyed table (recommended).
4. One scheduler module replacing supervisor v1, or beside it.

L8, syntax, last. `await` as the elaboration: handler surface syntax that
CPS-elaborates to the `Susp` closures of L1, zero kernel forms
(`decision-effect-facets`). Needs the effect row to carry named entries, E39
steps 3 to 5 and N62, so the awaited crossing has a label. Gate: the
hand-written scheduler program of L4 and its elaborated form emit the same
bytes.

Order amended 2026-11-06 on the author's ruling in session: the seam is
named first and the scheduler conforms to it; the syntax is last.

After L8, the author's second sequence of hand-written programs is
`.planning/OS-TOOLS-PLAN.md`: OS tools for the author's own machine, the
lid daemon first. None of them needs async; they follow it because the author
chose the order (2026-11-07).
