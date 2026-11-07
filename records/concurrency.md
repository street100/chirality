---
node: records-concurrency
layer: navigation
related: [records/README, arcs/concurrency-arc, goals/enforcement, banks/port, banks/effect-and-alarm, definitions/open-edges, records/checker-core, index]
status: current
updated: 2026-11-06
---

# Concurrency arc

Every row is a claim [[arcs/concurrency-arc]] or the documents it rests on
make, beside what was measured against it. The prefix is `CN`.
[[records/README]] fixes the six fields and the rule that a row whose
`checked:` date predates the last change to the files it cites is unverified.

Every probe below is under `tools/test/samples/_wip/cn-*.prog`, run with the
tracked `bin/chirality-bin` at `9bb5f96c` (E39 step 2 promoted), `chirality run
<probe> --entry compile-main`. No phase dispatches them.

### CN-01 a cooperative scheduler is expressible today with no new crossing

- state:    MEASURED
- claim:    `docs/definitions/open-edges.md:368-375` and `docs/banks/port.md:270-286` shape async as continuation placement: a continuation is one linear closure, moved to the handler and resumed later, and name the unbuilt part as "a runtime scheduler for moved continuations". `docs/banks/effect-and-alarm.md:334-342` rules that the algebra rides ports and ordinary closures, with no handler primitive
- measured: `cn-sched.prog`, 60 lines, exits 42. A `Tasks` table of `(fd, (1 k (=> Cond TaskR)))` entries, `fds-of` and `detach` threading the table back as q1 fields, one `poll-fds` (`lib/runtime/poll.chiral`) over the held fds, the ready task detached and applied once, finishing with `t-done` or re-registering with `t-again`. Two reader tasks over two socketpairs both completed. Everything it reaches lowers: `socketpair`, `sock-send`, `sock-recv`, `sock-close`, `nb-poll`, and closures through E256's one sum. The fds are assumed (4 and 6 on a fresh process) because `Sock` has no projection to its descriptor; CN-04
- evidence: tools/test/samples/_wip/cn-sched.prog; lib/runtime/poll.chiral:75-88; lib/runtime/supervisor.chiral:103-140; docs/definitions/open-edges.md:368-375; docs/banks/port.md:270-286
- checked:  2026-11-06
- element:  none. No roster row of [[arcs/concurrency-arc]] names the scheduler; `.planning/ASYNC-PLAN.md` proposes one

### CN-02 a closure over a linear handle is graded by binder accounting, and PRB-101 is narrower than its text

- state:    MEASURED
- claim:    `records/lenses/problems.md` PRB-101: "a closure returned across a def boundary drops its captured linear value to ω", owner `checker-core/CK20`. `docs/decisions/decision-effect-facets.md:57-64`: a continuation capturing a linear port is one-shot at q=1 by usage accounting
- measured: five probes. `cn-cap-let1` binds `(the (=> I64 Unit) (lam (m) (sock-close a)))` with `(let (1 k …))` and applies it once: runs, 42. `cn-cap-field1` stores the same closure in a `(1 k …)` data field, cases it out, applies once: runs, 42. `cn-cap-def-let1` has `mk : (=> (1 s Sock) (=> I64 Unit))` return `(lam (n) (sock-close s))`, bound `(let (1 k (mk a)))`, applied once: runs, 42. `cn-cap-twice`, PRB-101's own shape, `(twice (mk a))` with `twice` taking the closure at ω and applying it twice: refused, `field binder usage mismatch`, because `a` is a field binder of `sp-ok` and the ω parameter scales its usage. `cn-cap-def-letw`, the same closure bound at an ω let and applied once: refused the same way. So the grade holds whenever the captured handle is a binder in scope. PRB-101's measurement captured `(backend-open "…")`, a call result never bound, which no binder accounts for; that is the residue CK20 owns **2026-11-06, later: the narrowing is falsified.** `tools/test/samples/punch/reject_unbound_linear_drop_at_omega.prog`, `reject_unbound_linear_used_twice.prog` and `reject_partial_app_bound_omega.prog` each check OK at exit 0 at `3c373a40`, and they escape with no returned closure: the first two build none and the third is a partial application bound at an ω let. The shape is any never-bound call result at an ω seat, including a type variable instantiated at a linear type. `records/lenses/problems.md` PRB-101 carries the three programs.
- evidence: tools/test/samples/_wip/cn-cap-let1.prog, cn-cap-field1.prog, cn-cap-def-let1.prog, cn-cap-twice.prog, cn-cap-def-letw.prog; lib/typing/kernel.chiral:1023-1037 (`infer-app2`, `uscale q au`); records/lenses/problems.md PRB-101; records/checker-core.md CK-05
- checked:  2026-11-06
- element:  `checker-core/CK20` keeps the unnamed-result case; nothing else opens

### CN-03 a linear consumer's unrestricted result cannot be used in an ω position

- state:    MEASURED
- claim:    `docs/goals/readable-surface.md` condition 2: the convenient way is the safe way. `lib/capability/lincoll.chiral:33-47` already works around this by returning `CountR` instead of a bare count
- measured: three probes, each a `run : (=> (1 t Tasks) I64)` whose result feeds `+`. `cn-omega-arg`, `(+ 1 (run rest))`: refused, `field binder usage mismatch`, since `+`'s parameter is ω and `infer-app2` scales the argument's usage by it. `cn-omega-let1`, `(let (1 c (run rest)) (+ 1 c))`: refused, `let binder usage mismatch`, the q1 binder `c : I64` used at an ω position. `cn-omega-letw`, `(let (c (run rest)) (+ 1 c))`: refused, the ω let scales the value's usage. The accepted forms are a data wrapper cased on (`cn-sched`'s `FdsR`, `DetR`), or passing the result on at a q1 parameter (`cn-sched`'s `(sched rest (+ done 1))`). This is strict QTT at the let; whether a binder of non-linear type may be bound at ω from a value checked once is `records/author-calls.md:753`
- evidence: tools/test/samples/_wip/cn-omega-arg.prog, cn-omega-let1.prog, cn-omega-letw.prog; lib/typing/kernel.chiral:671-677, :1023-1037; lib/capability/lincoll.chiral:33-47
- checked:  2026-11-06
- element:  none. `records/author-calls.md:753` decides whether a `checker-core` row opens

### CN-04 the scheduler's remaining inputs are one crossing and one projection

- state:    MEASURED
- claim:    `lib/runtime/supervisor.chiral:103-116` reads `time-mono` and folds the nearest alarm into the poll timeout; `tools/test/run-tests.sh:163-166` keeps `e42_supervisor_accept.prog` in KNOWN_FAIL for `sock-connect`
- measured: `time-mono`, `sleep-ms`, `poll2`, `sock-listen`, `sock-accept`, `sock-send-fd`, `env-open`, `env-view`, `env-close`, `adopt-pty`, `pty-read`, `pty-close`, `secret-seal`, `secret-reveal`, `secret-wipe` and `notify` have no row in `lib/lowering/tal/crossing-wraps.chiral:14-57` and no `prim2lib` row in `lib/lowering/tal/erase.chiral`; a caller of `sock-listen` or `env-open` refuses at compile with `extern does not lower`. `Clock`, `Timer` and `Env` have no constructor, so no program obtains one. `nb-now-ms-t` already calls `clock_gettime(228, CLOCK_MONOTONIC)` inside the bounded run (`sys.chiral:1290-1297`), so the clock wrapper is the surface row alone. `Sock` is word-carried (`compile-front.chiral:40-45`) and has no projection to its fd, so `poll-fds` is fed assumed numbers in `cn-sched`
- evidence: lib/lowering/tal/crossing-wraps.chiral:14-57; lib/lowering/tal/erase.chiral:100-125; lib/lowering/tal/sys.chiral:1286-1297; lib/ports/clock.port:17-32; lib/lowering/compile-front.chiral:40-45; tools/test/run-tests.sh:163-173
- checked:  2026-11-06
- element:  none. `records/author-calls.md:754` and `:755` decide the clock's provenance and the projection

### CN-05 a lambda stored in a field lowers only when ascribed

- state:    MEASURED
- claim:    `docs/elements/specs/E256-closure-dispatch-one-closure-sum-SPEC.md` §2: every lambda site is in one closure sum, admission read from the lowering
- measured: `cn-field-lam-bare.prog` stores `(lam (c) …)` bare in a `(1 k (=> Cond Step))` field, type-checks, and refuses at the application with `higher-order application`. `cn-field-lam-the.prog`, the same with `(the (=> Cond Step) (lam …))`, runs to 42. `cn-sched.prog` and `cn-seam.prog` ascribe every stored lambda for this reason. `records/lenses/problems.md` PRB-137
- evidence: tools/test/samples/_wip/cn-field-lam-bare.prog; tools/test/samples/_wip/cn-field-lam-the.prog; lib/lowering/upper/closconv.chiral:993-1000; lib/lowering/upper/lower.chiral:283
- checked:  2026-11-06
- element:  none. PRB-137, beside `enforcement/N64` to `N66`

### CN-06 a continuation cannot create the next continuation inline

- state:    MEASURED
- claim:    the seam of `.planning/ASYNC-PLAN.md` L1: a `Susp` holds one linear continuation `(=> Woke Step)` and `Step` may carry the next `Susp`
- measured: `cn-seam.prog` runs to 42 with the seam as four data types in one group (`Woke`, `Susp`, `Step`, `Done`, mutually recursive by adjacency in one file), a `reader` program written against it, and `discharge` as a conformer's inner step. Two shapes were needed. The continuation takes one argument, a `Woke` record carrying the readiness and the handle, since an arity-two `(=> Cond (1 s2 Sock) Step)` refused at its application (`cn-cap-twice`-style probes `v_a`, not kept). The next continuation is returned by a def, `after`, since a lambda literal inside the stored lambda stays upper: `cn-nested-lam-bare.prog` refuses, `cn-nested-lam-hoisted.prog` runs. PRB-138. A linear parameter in a stored arrow must be written `(1 x T)`; a bare `Sock` domain is refused at load, correctly
- evidence: tools/test/samples/_wip/cn-seam.prog; tools/test/samples/_wip/cn-nested-lam-bare.prog; tools/test/samples/_wip/cn-nested-lam-hoisted.prog; lib/lowering/upper/closconv-driver.chiral:200-202; lib/module/loader.chiral:1406-1411
- checked:  2026-11-06
- element:  none. PRB-138; the `await` elaboration (L8) produces this nesting and so depends on it

### CN-07 the seam module, two programs against it and a native judge run green with four killed mutants

- state:    MEASURED
- claim:    `.planning/ASYNC-L1-PLAN.md` §Done: a module `lib/runtime/susp.chiral` imported by a sample and a judge, the judge in a phase with killed mutants
- measured: 2026-11-07, built as the lesson's answer key under `.planning/lessons/async-L1/`, mirroring the shipping paths, and run from those paths with the tracked compiler at `9bb5f96c` before being moved out of the tree. `tools/test/susp.sh` prints `susp: 10 passed, 0 failed` in 7 s: P1 a dropped suspension, P2 a continuation applied twice, P3 a bare linear domain, each refused on its needle; R1 `susp_reader.prog` and R2 `susp_fork.prog` exit 42; M0 and four module mutants each killed on a pinned red set. M1, `discharge` wakes a time wait with 0, red [R1 R2]. M2, `discharge` wakes a read with `c-hup`, red [R1] only, since the fork sample never branches on the condition. M3, the time continuation's field at ω, red [P2]. M4, the read continuation's field at ω, red [R2] and not P1 or P2: P1 is still refused through `Susp`'s own `(1 s Sock)` field, P2 applies a time continuation, and R2 is refused because a stored continuation at ω may no longer capture the second socket, `linear binder usage mismatch`. The first P2 was refused for a drop in its own arms rather than for the second application, found because M3 survived it; a refusal fixture must have exactly one fault. Nothing in the module names a scheduler, a poll or a clock
- evidence: .planning/lessons/async-L1/lib/runtime/susp.chiral; .planning/lessons/async-L1/prog/gate-susp.chiral; .planning/lessons/async-L1/tools/test/susp.sh; .planning/lessons/async-L1/tools/test/samples/susp/P2.chiral; .planning/ASYNC-L1-LESSON.md
- checked:  2026-11-07
- element:  none. The author adopts it by writing it at the shipping paths and registering the phase, `.planning/ASYNC-L1-LESSON.md` step 7; the roster row waits on `records/author-calls.md:752`
