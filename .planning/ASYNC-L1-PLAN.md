# ASYNC-L1-PLAN: the lesson plan for the await seam

Written 2026-11-06 for a session and for the author, who builds this lesson
themselves. This is the plan for the lesson, not the lesson. The lesson is
`.planning/ASYNC-PLAN.md` L1. Everything it rests on was measured today in
`records/concurrency.md` CN-01 to CN-06 and runs under the tracked compiler at
`9bb5f96c`: the seam type checks, lowers and runs (`cn-seam.prog`, exit 42).

## Objective

At the end the author has written, by hand, one tracked module
`lib/runtime/susp.chiral` holding the seam as data, one program written
against it, and one native judge that goes red under three mutants. No
scheduler exists yet. The module is the frozen base every later scheduler
conforms to.

## Prerequisites, with where to read them

| what | where | why |
|---|---|---|
| quantities and the binder rule | `lib/typing/qtt.chiral:14-40`; `lib/typing/kernel.chiral:671-677`, `:1023-1037` | a continuation is linear because its field is `(1 k …)`; the app rule scales usage |
| a data group | `lib/module/loader.chiral:1406-1411` | every `data` form in one file is one group, so `Susp` and `Step` may refer to each other with no forward declaration |
| the result-wrapper idiom | `lib/capability/lincoll.chiral:33-47`; CN-03 | a linear consumer's result is wrapped in data and cased, never fed to an ω position |
| closures at the floor | `docs/elements/specs/E256-closure-dispatch-one-closure-sum-SPEC.md` §1 to §2 | why a stored lambda is ascribed (CN-05) and why a continuation returns the next one through a def (CN-06) |
| the judge pattern | `prog/gate-linear-record.chiral`; `tools/test/judge.sh`; `lib/evidence/gate-judge.chiral` | the gate is a chirality program with a shell front end |
| the settled design | `docs/decisions/decision-effect-facets.md:57-64`; `docs/banks/port.md:270-286` | a continuation is one linear closure graded by capture; async is that closure moved |

## What exists and what the author writes

Exists: `Cond` and `poll-fds` (`lib/runtime/poll.chiral`), the linear
`Sock` and its result sums (`lib/ports/sock.port`), `Reap` and `ExitStatus`
(`lib/runtime/proc.chiral`), closures that lower, and the probe
`tools/test/samples/_wip/cn-seam.prog` as a worked reference.

The author writes:

1. `lib/runtime/susp.chiral`: `Woke`, `Susp`, `Step`, and the pure helpers a
   conformer needs, each returning the table through a data wrapper.
2. `prog/samples/susp_reader.prog`: a program against the seam, read then
   wait then done, exit 42, swept by Phase 2.
3. `prog/gate-susp.chiral` and `tools/test/susp.sh`: the judge and its phase.

## Steps, each with its checkpoint

1. **Write the four types.** `Woke` carries the readiness and the handle it
   woke; `Susp` has one constructor per wait kind, `susp-read (1 s Sock) (1 k
   (=> (1 w Woke) Step))` and `susp-time (at I64) (1 k (=> I64 Step))`;
   `Step` is `s-done`, `s-next (1 s Susp)`, `s-fork (1 a Susp) (1 b Susp)`.
   Checkpoint: `chirality check lib/runtime/susp.chiral` OK. Decide here
   whether `w-child (1 r Reap)` is in the first cut; the plan says no, it is
   the scheduler's first extension.
2. **Witness the three refusals before writing anything that runs.** A
   `Susp` dropped in a case arm; a continuation applied twice; a linear
   `Sock` domain written bare. Checkpoint: three one-line refusals, each
   pinned in the judge later. These are the invariants the type carries.
3. **Write `discharge`.** `(=> (1 s Susp) I64 Step)`: wake one suspension
   with what it asked for. This is the inner step of any conformer and the
   only place a `Woke` is built. Checkpoint: it checks.
4. **Write the reader program.** Store the continuation ascribed with `the`;
   return the next continuation from a def. Checkpoint: `chirality run` exits
   42. Then remove the ascription and watch `higher-order application`; then
   inline the second lambda and watch `lambda stays upper`. Both are PRB rows,
   not the author's mistakes.
5. **Write the judge.** Rows: R1 the reader exits 42; R2 to R4 the three
   refusals, each matched on its judgment line; R5 a `Step` chain of three
   links completes; R6 `s-fork` into two suspensions both discharged.
   Mutants: M1 the dropped-handle arm admitted (edit the probe, expect R2
   green and that is the kill); M2 `discharge` wakes `susp-read` with the
   wrong handle, which the type forbids, so the mutant is a type refusal and
   the row pins its text; M3 `s-done` counted twice. Checkpoint: `tools/test/
   susp.sh` prints its rows and the mutants' red lines, and `run-tests.sh`
   dispatches it.
6. **Record it.** A `CN` row for the module, a roster row in
   `docs/arcs/concurrency-arc.md` once `records/author-calls.md:752` is
   ruled, and the two PRB rows this lesson walks past cited from the module
   header.

## Done means

- `lib/runtime/susp.chiral` imported by the reader program and the judge.
- The judge runs in a dispatched phase, three mutants killed, pinned lines.
- The ledger has a row at GATED, UNPROVEN or ENFORCED with the mutant count.
- Nothing in the module names a scheduler, a poll, or a clock.

## Pitfalls measured today, in the order the author will meet them

1. `(+ 1 (consume x))` refuses. Wrap the result in data or pass it on at q1
   (CN-03). Or rule `:753` and build the relaxation first.
2. A lambda in a field needs `the` (CN-05, PRB-137).
3. A continuation that builds the next one inline stays upper; return it
   from a def (CN-06, PRB-138).
4. A linear domain in a stored arrow must be `(1 x T)`; the loader refuses a
   bare one, which is correct.
5. An arity-two continuation taking the handle as its own parameter refused
   at its application; carry the handle inside `Woke` instead.
6. The entry is `compile-main : (=> I64 I64)`; a sample's whole result is its
   exit code, so a wrapper sum is cased at the very end.

## Decisions embedded in this lesson

Taken by the plan, reversible at step 1: the handle rides inside `Wait` and
`Woke`, which is `records/author-calls.md:755` option (b); the seam is pure
data with no crossing, so it belongs to `lib/runtime/` and crosses nothing.
Not taken: where the scheduler lives (`:752`), which this lesson does not need.

## Size

Four data types, three helpers, one sixty-line program, one judge of about
two hundred lines on the `gate-linear-record` pattern, one shell phase. One
sitting for the module and program, one for the judge.
