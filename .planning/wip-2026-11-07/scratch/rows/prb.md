
### PRB-130 a wildcard arm over a linear sum drops the fields of the constructors it covers, and it checks

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    element
- about:    `case-with-default`, `lib/typing/kernel.chiral:1527-1536` at `3c373a40` (`:1476` at `b2386127`), called from `:1521`
- claim:    A value of a linear type is consumed exactly once, and a case discharges a linear scrutinee only by binding every linear field of the constructor that matched.
- measured: **2026-11-06**, found by the rule probes at `b2386127` as C-F1 and re-run at `3c373a40` under the compiler promoted at `5fb30345` (`bin/chirality-bin`, sha256 `ee5f9269…`). `reject_wildcard_arm_drops_linear.prog` binds `(1 r (socketpair unit))` and cases it as `((sp-err m) 1) (_ 0)`. `bin/chirality check` prints OK at exit 0, and the two `Sock`s that `sp-ok` carries are dropped unclosed. `reject_wildcard_arm_drops_pool.prog`, `(case (pool-create 4096) (_ 0))`, prints OK at exit 0. `case-with-default` infers or checks the default body and joins its usage (`kernel.chiral:1527-1536`). The fields of the constructors the default covers are never bound, so nothing counts them. A named pattern that leaves a field unused is refused with `field binder usage mismatch`, so the hole is the default arm alone.
- evidence: `tools/test/samples/punch/reject_wildcard_arm_drops_linear.prog`, `tools/test/samples/punch/reject_wildcard_arm_drops_pool.prog`; `lib/typing/kernel.chiral:1521`, `:1527-1536`
- checked:  2026-11-06
- owner:    `checker-core/CK32`
- from:     the 2026-11-06 rule probes, finding C-F1

### PRB-131 a user def named `heapptr` compiles, and the program prints nothing and exits 1

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    element
- about:    the duplicate-label gate `first-dup-go`, `lib/lowering/compile-emit.chiral:177-184`, against the heap cell label read at `:369` and by `lib/lowering/x64/mach.chiral:487`, `:503`
- claim:    A compiled program computes what its checked source means, or stops. A def whose name collides with a runtime label is refused, as `nb-i64s` and `nb-sys-exit-group` are.
- measured: **2026-11-06**, found by the rule probes as E-F5 and re-run at `3c373a40`. `runs_def_named_heapptr.prog` defines `(def heapptr (-> I64 I64) …)` and puts `alloc 42`. `bin/chirality run` prints nothing and exits 1. `control_def_renamed_heapptr.prog` is the same program with the def renamed `hp-ctl`, and it prints `alloc 42` and exits 20. `first-dup-go` compares object fns against linked `TIFn` names only (`compile-emit.chiral:177-184`). `heapptr` is an assembler data cell: `compile-emit.chiral:369` looks it up and `x64/mach.chiral:487` and `:503` load and store through it. The probes infer that the allocator's cell resolves to the def's code label and did not trace it. They also found `heapbase`, `heapend` and `heapreserve` behave normally as def names, which was not re-run here.
- evidence: `tools/test/samples/punch/runs_def_named_heapptr.prog`, `tools/test/samples/punch/control_def_renamed_heapptr.prog`; `lib/lowering/compile-emit.chiral:177-184`, `:369`; `lib/lowering/x64/mach.chiral:487`, `:503`
- checked:  2026-11-06
- owner:    `lowering-and-emit/LE36`
- from:     the 2026-11-06 rule probes, finding E-F5

### PRB-132 the entry's refined parameter is trusted, so `compile-main` runs with a value its type excludes

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    element
- about:    the program boundary: the value `bin/chirality run` passes to `compile-main` against its declared refinement
- claim:    A value of a refinement type satisfies its refinement.
- measured: **2026-11-06**, found by the rule probes as E-F7 and re-run at `3c373a40`. A `compile-main` typed `(=> (refine I64 (> 100)) I64)` that prints its argument and returns 9 checks clean. `bin/chirality run` prints `entry got 0` and exits 9. The named fixture `tools/test/samples/punch/runs_entry_refinement_trusted.prog` was absent from the tree when this row was written, so the run used the probe the fixture is taken from, `r09_entry_refined.chiral`, whose program is the one above. No check stood between the runtime's 0 and a body that assumes `(> 100)`. The neighbouring trust boundary, an extern declared with a refined result (E-F8), is not measured here.
- evidence: `tools/test/samples/punch/runs_entry_refinement_trusted.prog`, to be added; the probe source at `/tmp/claude-0/-workspace-chirality/294b32ac-ed81-436c-ae2b-3410918ebd27/scratchpad/emit/p/r09_entry_refined.chiral`
- checked:  2026-11-06
- owner:    `checker-core/CK33`
- from:     the 2026-11-06 rule probes, finding E-F7

### PRB-133 an uninhabitable refinement is accepted as a type, and a binder of it entails every refinement

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    element
- about:    `lib/typing/refine.chiral:62-72` (`is-empty`), `:92-102` (`entails`)
- claim:    PRB-17's claim reads "a refinement that cannot be inhabited is refused." (`records/lenses/problems.md:235`), and its measurement covers only the bound that wraps at the I64 maximum.
- measured: **2026-11-06**, found by the rule probes as E-F9 and re-run at `3c373a40`. A `compile-main` typed `(=> (refine I64 (>= 0) (<= 0) (<> 0)) I64)` passes its argument to `p : (=> (refine I64 (> 0)) I64)`. It checks clean, and `bin/chirality run` prints `p got 0` and exits 7. The constraint is lo 0, hi 0 with a hole at 0, which `is-empty` reports empty (`refine.chiral:62-72`). `is-empty`'s one reader is `entails` (`:97`), where an empty left side entails anything, so the empty binder proves `(> 0)`. Nothing refuses the empty type where it is written. The named fixture `tools/test/samples/punch/reject_uninhabitable_refinement.prog` was absent from the tree when this row was written, so the run used its probe `r20_empty_entry.chiral`, the program above.
- evidence: `tools/test/samples/punch/reject_uninhabitable_refinement.prog`, to be added; the probe source at `/tmp/claude-0/-workspace-chirality/294b32ac-ed81-436c-ae2b-3410918ebd27/scratchpad/emit/p/r20_empty_entry.chiral`; `lib/typing/refine.chiral:62-72`, `:97`; PRB-17
- checked:  2026-11-06
- owner:    `checker-core/CK34`
- from:     the 2026-11-06 rule probes, finding E-F9

### PRB-134 strict positivity passes a field type written under `the`, a second miss beside PRB-16

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    source
- about:    lib/surface/data.chiral:283, the walk's last arm
- claim:    Strict positivity is enforced, the claim PRB-16 measures against (`records/lenses/problems.md:221`).
- measured: **2026-11-06**, found by the rule probes as E-F10 and E-F11 and re-run at `3c373a40`. `(data Bad () (mk (f (the (type 0) (-> Bad I64)))))` checks clean at exit 0. `(data W ((A (type 0))) (w (f (the (type 0) (-> A I64)))))` with `(data Bad () (mk (x (W Bad))))` checks clean at exit 0, and the probes found the same `W` written without `the` refused. The walk's last arm `(_ (pos-ok))` at `data.chiral:283` takes `t-ann` along with the inert leaves, so the arrow under `the` is never walked. `mentions?` does look inside `t-ann` (`:217`), and the walk calls it only from the arms above `:283`. The probes found the first type fails at lowering once a program builds a self-application from it (`con: unknown data`), which was not re-run here. The named fixtures `tools/test/samples/punch/reject_positivity_the_annotation.prog` and `reject_positivity_the_in_param.prog` were absent from the tree when this row was written, so the runs used their probes `n06_via_ann.chiral` and `n10_param_via_ann.chiral`, the two programs above.
- evidence: `tools/test/samples/punch/reject_positivity_the_annotation.prog`, `tools/test/samples/punch/reject_positivity_the_in_param.prog`, both to be added; the probe sources at `/tmp/claude-0/-workspace-chirality/294b32ac-ed81-436c-ae2b-3410918ebd27/scratchpad/emit/p/n06_via_ann.chiral`, `n10_param_via_ann.chiral`; `lib/surface/data.chiral:217`, `:283`; PRB-16
- checked:  2026-11-06
- owner:    `checker-core/CK14`, widened to hold this miss beside PRB-16's
- from:     the 2026-11-06 rule probes, findings E-F10 and E-F11

### PRB-135 the profile port set is keyed on the wrapper, so a grant of one crossing grants every crossing that shares its wrapper

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    element
- about:    H8: `lib/lowering/compile-emit.chiral:224-237` (`ports->wrappers`, `xw-instr`), `:217-219` (`cw-extern-of`); `lib/lowering/tal/crossing-wraps.chiral:21`, `:23-24`, `:42-44`
- claim:    H8 refuses a program that calls a crossing outside its profile's port set, and its refusal names the crossing the program called.
- measured: **2026-11-06**, found by the rule probes as E-F1 to E-F4 and C-F3 and re-run at `3c373a40`. `ports->wrappers` turns the granted ports into wrapper names (`compile-emit.chiral:224-229`) and `xw-instr` tests each call's wrapper against them (`:231-237`). `crossing-wraps.chiral` maps `close` (`:21`), `sock-close`, `lsock-close` and `fd-close` (`:42-44`) all to `nb-sys-close`, and maps `poll` and `nb-poll` (`:23-24`) to `nb-sys-poll`. `runs_profile_wrapper_alias_close.prog` grants `(ports sock-close put)` and calls `(fd-close (adopt-fd 1))`: it runs to exit 16, and its `put "still here\n"` after the close prints nothing, so stdout was closed. `runs_profile_wrapper_alias_intersect.prog` declares two profiles whose port sets meet at `sock-close` and calls `fd-close`: it runs to exit 19. `runs_profile_wrapper_alias_poll.prog` grants `(ports nb-poll)` and calls its own `(extern poll …)`: it runs to exit 0. The refusal names the first key whose wrapper matches (`cw-extern-of`, `:217-219`). A probe granting `(ports put)` and calling `fd-close` is refused with `E76 profile REFUSED emit: crossing close (nb-sys-close) is outside the declared profile port set`, which names `close`, a crossing the program never called.
- evidence: `tools/test/samples/punch/runs_profile_wrapper_alias_close.prog`, `runs_profile_wrapper_alias_intersect.prog`, `runs_profile_wrapper_alias_poll.prog`; the message probe at `/tmp/claude-0/-workspace-chirality/294b32ac-ed81-436c-ae2b-3410918ebd27/scratchpad/rows/msg_fdclose.prog`, exit 1; `lib/lowering/compile-emit.chiral:217-237`; `lib/lowering/tal/crossing-wraps.chiral:21-24`, `:42-44`
- checked:  2026-11-06
- owner:    `syscall-custody/SC7`
- from:     the 2026-11-06 rule probes, findings E-F1 to E-F4 and C-F3

### PRB-136 thirteen port externs have no `crossing-wraps` row, so E204's extern honesty never sees them

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    element
- about:    `load-extern-honest`, `lib/module/loader.chiral:461-474`; `lib/ports/*.port` against `lib/lowering/tal/crossing-wraps.chiral:13-58`
- claim:    E204: an extern whose name is a crossing and whose spine never crosses is refused, so no `->` def performs a crossing unseen (`lib/module/loader.chiral:461-465`).
- measured: **2026-11-06** at `3c373a40`. `grep -ho '(extern [^ ()]*' lib/ports/*.port` gives 52 distinct names, and the `(pair "…"` keys of `crossing-wraps.chiral:13-58` give 44. Thirteen port externs have no key: `adopt-fd`, `adopt-pty`, `env-close`, `env-open`, `env-view`, `poll2`, `pty-close`, `pty-read`, `sleep-ms`, `sock-accept`, `sock-listen`, `sock-send-fd` and `time-mono`. `load-extern-honest` refuses a pure spine only when `cw-lookup crossing-wraps` finds the name (`loader.chiral:472-474`), so each of the thirteen passes when a program declares it `->`. The probe `eff29_extern_time_mono_pure.chiral`, `(extern time-mono (-> I64 I64))`, checks OK at exit 0. The rule probes counted twelve. The thirteenth, `adopt-fd`, lowers through the `prim2lib` row `"adopt-fd"` to `nb-id` (`lib/lowering/tal/erase.chiral:120`) and sits outside E204's lookup the same way. The other twelve are the port half of GAP-36's sixteen. GAP-36's other four, `secret-seal`, `secret-reveal`, `secret-wipe` and `notify`, are declared outside `lib/ports/` (`lib/capability/secret.chiral`, `lib/runtime/supervisor.chiral`) and carry no key either.
- evidence: `lib/module/loader.chiral:461-474`; `lib/lowering/tal/crossing-wraps.chiral:13-58`; `lib/lowering/tal/erase.chiral:120`; `lib/ports/clock.port:32-40`, `lib/ports/sock.port:64-71`, `lib/ports/pty.port:36-38`, `lib/ports/fd.port:32`; the probe at `/tmp/claude-0/-workspace-chirality/294b32ac-ed81-436c-ae2b-3410918ebd27/scratchpad/checker/probes/eff29_extern_time_mono_pure.chiral`; GAP-36; `records/concurrency.md` CN-04
- checked:  2026-11-06
- owner:    `enforcement/N71`
- from:     the 2026-11-06 rule probes, their refused-for-the-wrong-reason list
