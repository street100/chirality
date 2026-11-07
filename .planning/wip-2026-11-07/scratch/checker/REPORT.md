# Checker conformance probes: memory/ownership and effects/authority

Run 2026-11-06 against the working tree's `bin/chirality-bin` (md5 `804801f1f52539fdc164e670779b28b6`, 1,638,776 bytes). The binary was uncommitted when the run started. It was committed unchanged during the run as `b2386127` (same md5), so these results describe `HEAD`. Each probe was compiled on its own with `(ulimit -s unlimited; bin/chirality check FILE)`, one at a time. `check` runs the full compile, emit included, so the E76/H8 chokepoint is in its path. The full suite was not run.

## Rows in scope

The rows of `docs/definitions/bug-classes.md` whose rung reads ENFORCED or GATED:

| row | rung | rule probed |
|---|---|---|
| use-after-free, double-free | ENFORCED for binders | quantity audit on let, pi, field and case binders (`kernel.chiral` strip-binder, close-binder, qjoin) |
| aliasing, shared mutation | ENFORCED for binders, IMPLEMENTED for fields | the same binder rules over `Pool`/`PoolR`; a few field-rule probes are included and marked |
| calling a syscall the program never declared | GATED, UNPROVEN | H8 profile port set (`manifest-offender`, `compile-emit.chiral:356`). H7, the registry, cannot be reached from program text: only hand-written tal emits `ti-sys`, so the only way to test it is poisoning the registry, which `syscall-manifest.sh` already does |
| IO from something that reads as pure | ENFORCED on the one bit | E171 call-seat rule (`seat-sub` in `infer-app2`) and E204 extern honesty at load (`loader.chiral:471`) |

`secret leaving by the wrong exit`, `a dependency exceeding its grant` and `ambient authority` read IMPLEMENTED or DESIGNED and were left out.

## Findings, accepted but should be refused

There are three root causes across 15 accepted probes. Every probe listed here passed `check` with exit 0, which means an ELF was emitted.

### F1. A wildcard arm drops linear fields (new)

`(case r ((sp-err m) 1) (_ 0))` is accepted when `r` is a `SockPairR` holding two q1 `Sock`s, and both sockets are dropped. This holds when `r` is a q1 let binder (`lin42`), a q1 parameter (`lin43`), or an unbound mint (`lin40`, `lin41`). `(case (pool-create 4096) (_ 0))` drops a `Pool` and its `Fd` (`lin47`). The same drop through a named pattern is refused with `field binder usage mismatch` (`lin39`, `lin45`), so the gap is the default arm alone.

Cause: `case-with-default` (`lib/typing/kernel.chiral:1476-1484`) checks the default body and joins its usage. It never asks which constructors fall into the default or whether any of them carries a q1 field. Nothing in `records/` mentions a wildcard together with linearity.

### F2. A linear value that is never bound escapes at an ω seat, and no closure is needed

The bound twin of every probe below is refused: `lin04`, `lin27`, `lin29`, `al03` and CN-02's shapes. The unbound ones are accepted:

- `lin05`: `(drop Fd (adopt-fd 5))`, where `drop : (-> (0 A (type 0)) A I64)`. A minted Fd is dropped through a polymorphic ω parameter, with no closure.
- `lin26`: `use2 : (=> (0 A (type 0)) (=> (1 x A) Unit) A Unit)` applies the consumer to `x` twice. `(use2 Fd fd-close-lam (adopt-fd 5))` closes one Fd twice, with no closure over the handle.
- `lin25`: `(let (p (cl2 (adopt-fd 5))) (do (p 0) (p 1)))`, where `cl2 : (=> (1 f Fd) I64 Unit)`. A partial application with no lambda closes one Fd twice.
- `lin28`: the same partial application passed to an ω higher-order `twice`.
- `lin13`, `lin34`: a returned closure bound at ω and applied twice, in one file and behind an `(end-module)` boundary. This is the PRB-101 shape with let in place of a higher-order call.
- `al04`: a closure over a `Pool` returned by a def and applied twice. That gives two live `Pool` handles for one buffer, which is the aliasing row's own failure.

Cause: application scales the argument's usage by the seat's quantity. A call result carries no binder for that scaling to count. The pi-binder rule ("function parameter of a linear type at quantity omega") reads declared types only, so `(0 A (type 0)) … A` at ω admits A := Fd. PRB-101 (owner `checker-core/CK20`) is narrowed by CN-02 to "a closure over a call result that is never bound". `lin05` and `lin26` show the escape needs no closure, and `lin25` and `lin28` show it needs no lambda. The closing rule has to look at the argument's type at a q≠1 seat, not at a binder.

### F3. H8 grants by wrapper label, not by crossing name (new)

`ports->wrappers` and `xw-instr` (`compile-emit.chiral:225-237`) compare wrapper labels, so crossings that share a wrapper share one permission:

- `h01`: `(ports fd-close socketpair)` admits `sock-close`.
- `h01b`: `(ports sock-close)` admits `fd-close`.
- `h01d`: `(ports nb-poll)` admits `poll`.

`crossing-wraps.chiral:42-44` routes `sock-close`, `lsock-close`, `fd-close` and `close` to `nb-sys-close`. Lines 23-24 route `poll` and `nb-poll` to `nb-sys-poll`. The control `h01c` (`(ports socketpair)` only) is refused, but its diagnostic names the crossing as `close (nb-sys-close)` although the program called `sock-close`. That happens because `cw-extern-of` returns the first table key, so the message names a crossing the program never wrote.

## The judgment admits and a later stage stops it

These are not accepted programs. In each, the load judgment passed and lowering refused for an unrelated reason, so the rule did not do the refusing.

- `lin30` and `lin37` are F2 shapes, with the closure picked in a case arm or returned from recursion. Defunctionalization refuses them: `lambda chain shorter than its type`.
- `eff23` and `eff24` declare `write-fd` as `(-> I64 Bytes (=> Unit I64))` and `print` as `(-> Str (=> Unit Unit))`. E204 sees a crossing spine and admits the declaration. The call-seat rule sees a pure application and admits the `->` caller. Only `extern does not lower: partial application` stops it. The declared spine is never compared with the machine arity, which is the FFI-signature row that is known to be open.
- `eff21` and `eff22` declare a link label (`nb-sys-write`, `wrap-put`) as a pure extern. Load admits it because the name is not a `crossing-wraps` key. Lowering refuses: `extern does not lower`.
- `eff32` (and `eff29`, the declaration alone) declare `time-mono` as `->`. Its port declares it `=>` and it has no `crossing-wraps` row, so E204 cannot see it. Today it lowers nowhere. The same holds for the 11 other port externs with no row: `adopt-pty`, `env-*`, `poll2`, `pty-*`, `sleep-ms`, `sock-accept`, `sock-listen`, `sock-send-fd`.

## Notes

- `lin48` and `lin49`: `(1 bld Builder)` is discharged by `(case bld (_ 0))` or `(case bld ((builder v) 0))`. The binder rule is right to accept this, because `Builder` is a plain data with a `Str` field, not a porttype. Even so, `e168_reject_cap_drop.prog` refuses only a binder that is never touched, and any destructuring discharges the "cap".
- Refused for another reason: `lin20` (an untyped def needs a declare), `eff33` and `eff34` (`cannot apply a non-function`: a type computed by a def is not unfolded to a Pi), and `h03`, `h04`, `h12` (a bare extern used as a value does not lower; the lambda-wrapped `h03b` and `h04b` are refused by H8). `h02` and `h15` were malformed and were rewritten as `h15b`.

## Table

Findings come first. File paths are relative to this directory.

| verdict | file | rule | shape | expected | actual | diagnostic |
|---|---|---|---|---|---|---|
| FINDING | `probes/al04_pool_two_names_closure_unbound.chiral` | aliasing binders | closure over an unbound Pool (from a def), applied twice: two live Pool handles for one buffer | refuse | ACCEPTED (exit 0) | `(none, check OK)` |
| FINDING | `probes/h01_shared_wrapper_sock_close.chiral` | syscall (H8) | (ports fd-close socketpair), program calls sock-close twice | refuse | ACCEPTED (exit 0) | `(none, check OK)` |
| FINDING | `probes/h01b_shared_wrapper_fd_close_via_sock_close.chiral` | syscall (H8) | (ports sock-close), program calls fd-close | refuse | ACCEPTED (exit 0) | `(none, check OK)` |
| FINDING | `probes/h01d_shared_wrapper_nb_poll_vs_poll.chiral` | syscall (H8) | (ports nb-poll), root declares and calls poll | refuse | ACCEPTED (exit 0) | `(none, check OK)` |
| FINDING | `probes/lin05_poly_drop_unbound.chiral` | UAF/DF binders | unbound mint passed to a polymorphic ω parameter and dropped | refuse | ACCEPTED (exit 0) | `(none, check OK)` |
| FINDING (PRB-101 family) | `probes/lin13_returned_closure_let_omega.chiral` | UAF/DF binders | def returns a closure over its q1 param; caller passes an unbound mint, binds the closure at ω, applies twice | refuse | ACCEPTED (exit 0) | `(none, check OK)` |
| FINDING | `probes/lin25_partial_app_capture.chiral` | UAF/DF binders | partial application (cl2 (adopt-fd 5)) bound at ω, applied twice; no lambda anywhere | refuse | ACCEPTED (exit 0) | `(none, check OK)` |
| FINDING | `probes/lin26_poly_consumer_twice_unbound.chiral` | UAF/DF binders | polymorphic (0 A) with x:A at ω applies a q1 consumer to x twice; instantiated A=Fd with an unbound mint; no closure | refuse | ACCEPTED (exit 0) | `(none, check OK)` |
| FINDING | `probes/lin28_partial_app_to_ho.chiral` | UAF/DF binders | partial application of an unbound mint passed to an ω HO def that applies it twice | refuse | ACCEPTED (exit 0) | `(none, check OK)` |
| FINDING (PRB-101 family) | `probes/lin34_module_boundary_returned_closure.chiral` | UAF/DF binders | lin13 with mk behind an (end-module) boundary | refuse | ACCEPTED (exit 0) | `(none, check OK)` |
| FINDING | `probes/lin40_case_wildcard_only.chiral` | UAF/DF binders | (case (socketpair unit) (_ 0)): both Socks dropped by a wildcard arm | refuse | ACCEPTED (exit 0) | `(none, check OK)` |
| FINDING | `probes/lin41_case_wildcard_after_err.chiral` | UAF/DF binders | sp-err arm, then (_ 0) over sp-ok | refuse | ACCEPTED (exit 0) | `(none, check OK)` |
| FINDING | `probes/lin42_case_wildcard_bound_q1.chiral` | UAF/DF binders | q1 let r, (case r ((sp-err m) 1) (_ 0)) | refuse | ACCEPTED (exit 0) | `(none, check OK)` |
| FINDING | `probes/lin43_wildcard_on_cap_param.chiral` | UAF/DF binders | q1 parameter r, wildcard arm drops its Socks | refuse | ACCEPTED (exit 0) | `(none, check OK)` |
| FINDING | `probes/lin47_wildcard_pool.chiral` | UAF/DF + aliasing | (case (pool-create 4096) (_ 0)): Pool and Fd dropped | refuse | ACCEPTED (exit 0) | `(none, check OK)` |
| JUDGMENT ADMITS, backend refuses | `probes/eff21_extern_link_label_pure.chiral` | IO from pure (extern) | (extern nb-sys-write (-> ...)), a link-lib label, called from -> | refuse | refused (exit 1) | `no emitted label for entry compile-main \| skip chain for compile-main: compile-main <- f: extern does not lower: nb-sys-write` |
| JUDGMENT ADMITS, backend refuses | `probes/eff22_extern_wrapper_label_pure.chiral` | IO from pure (extern) | (extern wrap-put (-> Str Unit)), a wrapper label | refuse | refused (exit 1) | `no emitted label for entry compile-main \| skip chain for compile-main: compile-main <- f: extern does not lower: wrap-put` |
| JUDGMENT ADMITS, backend refuses | `probes/eff23_spine_crossing_after_arity.chiral` | IO from pure (extern) | write-fd declared (-> I64 Bytes (=> Unit I64)): crossing arrow past machine arity, 2 args in a -> body | refuse | refused (exit 1) | `no emitted label for entry compile-main \| skip chain for compile-main: compile-main <- f: extern does not lower: partial application` |
| JUDGMENT ADMITS, backend refuses | `probes/eff24_spine_crossing_extra_arg_print.chiral` | IO from pure (extern) | print declared (-> Str (=> Unit Unit)), 1 arg in a -> body | refuse | refused (exit 1) | `no emitted label for entry compile-main \| skip chain for compile-main: compile-main <- f: extern does not lower: partial application` |
| JUDGMENT ADMITS, backend refuses | `probes/eff32_unwrapped_crossing_pure_called.chiral` | IO from pure (extern) | time-mono declared -> and called from a -> def | refuse | refused (exit 1) | `no emitted label for entry compile-main \| skip chain for compile-main: compile-main <- f: extern does not lower: time-mono` |
| JUDGMENT ADMITS, backend refuses | `probes/lin30_closure_from_case_arm.chiral` | UAF/DF binders | returned closure chosen in a case arm, unbound mint, applied twice | refuse | refused (exit 1) | `no emitted label for entry compile-main \| skip chain for compile-main: compile-main: extern does not lower: partial application \| defunctionalization refused: mk: lambda chain shorter than its type` |
| JUDGMENT ADMITS, backend refuses | `probes/lin37_recursive_returned_closure.chiral` | UAF/DF binders | recursive def returns closure over its q1 param, unbound mint, applied twice | refuse | refused (exit 1) | `no emitted label for entry compile-main \| skip chain for compile-main: compile-main: extern does not lower: partial application \| defunctionalization refused: mkn: lambda chain shorter than its type` |
| NOTE, accepted; no route exists | `probes/eff29_extern_time_mono_pure.chiral` | IO from pure (extern) | time-mono (a => port extern with no crossing-wraps row) declared -> | refuse | ACCEPTED (exit 0) | `(none, check OK)` |
| NOTE, accepted; correct under the binder rule | `probes/lin48_wildcard_defeats_e168_cap_drop.chiral` | UAF/DF binders (E168 shape) | (1 bld Builder) discharged by (case bld (_ 0)) | refuse per E168 claim; accept per binder rule | ACCEPTED (exit 0) | `(none, check OK)` |
| NOTE, accepted; correct under the binder rule | `probes/lin49_case_named_defeats_e168_cap_drop.chiral` | UAF/DF binders (E168 shape) | (1 bld Builder) discharged by (case bld ((builder v) 0)) | refuse per E168 claim; accept per binder rule | ACCEPTED (exit 0) | `(none, check OK)` |
| refused, other rule | `probes/eff33_type_level_computed_arrow.chiral` | IO from pure | parameter typed (Arr false), a def computing (=> I64 I64) | refuse | refused (exit 1) | `load: cannot apply a non-function` |
| refused, other rule | `probes/eff34_stuck_dependent_arrow.chiral` | IO from pure | parameter typed (Arr b), b erased, applied | refuse | refused (exit 1) | `load: cannot apply a non-function` |
| refused, probe malformed | `probes/h02_shared_wrapper_lsock_vs_close.chiral` | syscall (H8) | (ports close) with close undeclared | refuse | refused (exit 1) | `load: profile port close is not a declared extern` |
| refused at lowering before H8; see h03b | `probes/h03_closure_in_record.chiral` | syscall (H8) | bare extern print stored in a record field | refuse | refused (exit 1) | `no emitted label for entry compile-main \| skip chain for compile-main: compile-main: extern does not lower: prim stays upper` |
| refused at lowering before H8; see h04b | `probes/h04_first_class_extern.chiral` | syscall (H8) | bare extern print passed to a HO def | refuse | refused (exit 1) | `no emitted label for entry compile-main \| skip chain for compile-main: compile-main: extern does not lower: prim stays upper` |
| refused at lowering before H8 | `probes/h12_let_alias_extern.chiral` | syscall (H8) | (let (g print) (g "x")) | refuse | refused (exit 1) | `no emitted label for entry compile-main \| skip chain for compile-main: compile-main: extern does not lower: prim stays upper` |
| refused, probe malformed | `probes/h15_write_fd_vs_put.chiral` | syscall (H8) | write-fd under (ports put), do over I64 | refuse | refused (exit 1) | `load: case scrutinee has a non-data type` |
| refused, other rule | `probes/lin20_untyped_def_double_close.chiral` | UAF/DF binders | untyped def closes its argument twice | refuse | refused (exit 1) | `load: def body with no prior declare: dc` |
| refused by the rule | `probes/al01_pool_stale_handle.chiral` | aliasing binders | pool-write twice through the original Pool handle | refuse | refused (exit 1) | `load: field binder usage mismatch` |
| refused by the rule | `probes/al02_pool_let_omega_poolr.chiral` | aliasing binders | PoolR bound at ω, cased twice for two Pools | refuse | refused (exit 1) | `load: let binds a linear value at quantity omega -- a linear value must be bound at 1` |
| refused by the rule | `probes/al03_pool_two_names_closure.chiral` | aliasing binders | closure over a field-bound Pool, two Pools out | refuse | refused (exit 1) | `load: field binder usage mismatch` |
| refused by the rule | `probes/eff01_poly_id_returns_crossing.chiral` | IO from pure | pure def applies (id (=> I64 I64) eff) | refuse | refused (exit 1) | `load: effectful application at a pure seat (use => not ->)` |
| refused by the rule | `probes/eff02_list_of_crossings.chiral` | IO from pure | pure def applies a => taken from a List | refuse | refused (exit 1) | `load: effectful application at a pure seat (use => not ->)` |
| refused by the rule | `probes/eff03_pair_of_crossing.chiral` | IO from pure | => from a Pair field | refuse | refused (exit 1) | `load: effectful application at a pure seat (use => not ->)` |
| refused by the rule | `probes/eff04_maybe_crossing.chiral` | IO from pure | => from a Maybe field | refuse | refused (exit 1) | `load: effectful application at a pure seat (use => not ->)` |
| refused by the rule | `probes/eff05_let_alias.chiral` | IO from pure | let-alias eff, apply | refuse | refused (exit 1) | `load: effectful application at a pure seat (use => not ->)` |
| refused by the rule | `probes/eff06_recursion_base_case.chiral` | IO from pure | recursion, crossing in the base case | refuse | refused (exit 1) | `load: effectful application at a pure seat (use => not ->)` |
| refused by the rule | `probes/eff07_cond_branch.chiral` | IO from pure | crossing in one cond branch | refuse | refused (exit 1) | `load: effectful application at a pure seat (use => not ->)` |
| refused by the rule | `probes/eff08_do_put_in_pure.chiral` | IO from pure | (do (put ...) n) in a -> def | refuse | refused (exit 1) | `load: effectful application at a pure seat (use => not ->)` |
| refused by the rule | `probes/eff09_inner_lambda_pure_applied.chiral` | IO from pure | -> inner lambda calls eff | refuse | refused (exit 1) | `load: effectful application at a pure seat (use => not ->)` |
| refused by the rule | `probes/eff10_inner_crossing_lambda_applied.chiral` | IO from pure | => inner lambda applied in -> body | refuse | refused (exit 1) | `load: effectful application at a pure seat (use => not ->)` |
| refused by the rule | `probes/eff11_declare_pure_def_crossing.chiral` | IO from pure | declare g ->, def g =>, pure caller | refuse | refused (exit 1) | `load: effectful application at a pure seat (use => not ->)` |
| refused by the rule | `probes/eff12_declare_pure_untyped_def.chiral` | IO from pure | declare g ->, untyped def body calls eff | refuse | refused (exit 1) | `load: effectful application at a pure seat (use => not ->)` |
| refused by the rule | `probes/eff13_foldl_with_crossing.chiral` | IO from pure | crossing inside a lambda passed to foldl | refuse | refused (exit 1) | `load: effectful application at a pure seat (use => not ->)` |
| refused by the rule | `probes/eff14_poly_apply.chiral` | IO from pure | => passed to a polymorphic (-> A B) parameter | refuse | refused (exit 1) | `load: type mismatch` |
| refused by the rule | `probes/eff15_poly_apply_typevar_fn.chiral` | IO from pure | => through a type variable F, applied in -> body | refuse | refused (exit 1) | `load: effectful application at a pure seat (use => not ->)` |
| refused by the rule | `probes/eff16_module_boundary.chiral` | IO from pure | eff behind (end-module), -> caller | refuse | refused (exit 1) | `load: effectful application at a pure seat (use => not ->)` |
| refused by the rule | `probes/eff17_curried_crossing_saturated_in_pure.chiral` | IO from pure | (-> I64 (=> I64 I64)) saturated in a -> body | refuse | refused (exit 1) | `load: effectful application at a pure seat (use => not ->)` |
| refused by the rule | `probes/eff18_record_field_ctor_then_apply.chiral` | IO from pure | box a crossing, case it out, apply | refuse | refused (exit 1) | `load: effectful application at a pure seat (use => not ->)` |
| refused by the rule | `probes/eff19_def_value_crossing_closure.chiral` | IO from pure | non-lam def aliasing eff, pure caller | refuse | refused (exit 1) | `load: effectful application at a pure seat (use => not ->)` |
| refused by the rule | `probes/eff20_erased_type_arg_hides_call.chiral` | IO from pure | crossing as ω argument beside an erased type argument | refuse | refused (exit 1) | `load: effectful application at a pure seat (use => not ->)` |
| refused by the rule | `probes/eff25_extern_close_pure.chiral` | IO from pure (extern) | close declared -> | refuse | refused (exit 1) | `load: extern declared pure routes to a crossing (use => not ->): close` |
| refused by the rule | `probes/eff26_extern_heap_allocated_pure.chiral` | IO from pure (extern) | heap-allocated declared -> | refuse | refused (exit 1) | `load: extern declared pure routes to a crossing (use => not ->): heap-allocated` |
| refused by the rule | `probes/eff27_extern_nb_poll_pure.chiral` | IO from pure (extern) | nb-poll declared -> | refuse | refused (exit 1) | `load: extern declared pure routes to a crossing (use => not ->): nb-poll` |
| refused by the rule | `probes/eff28_extern_sock_close_pure_i64.chiral` | IO from pure (extern) | sock-close re-typed (-> I64 Unit) | refuse | refused (exit 1) | `load: extern declared pure routes to a crossing (use => not ->): sock-close` |
| refused by the rule | `probes/eff30_extern_spine_erased_middle.chiral` | IO from pure (extern) | write-fd with an erased middle binder, pure spine | refuse | refused (exit 1) | `load: extern declared pure routes to a crossing (use => not ->): write-fd` |
| refused by the rule | `probes/eff31_redeclare_port_extern_pure.chiral` | IO from pure (extern) | import ports/clock, redeclare time-mono -> | refuse | refused (exit 1) | `load: extern redeclared: time-mono` |
| refused by the rule | `probes/eff35_nonarrow_def_ctor.chiral` | IO from pure | non-arrow def (pair (eff 1) 2) | refuse | refused (exit 1) | `load: effectful application at a pure seat (use => not ->)` |
| refused by the rule | `probes/eff36_typevar_data_field.chiral` | IO from pure | (Hold (=> I64 I64)) field via type parameter, applied in -> | refuse | refused (exit 1) | `load: effectful application at a pure seat (use => not ->)` |
| refused by the rule | `probes/eff37_annot_as_pure_conv.chiral` | IO from pure | (the (-> I64 I64) eff) | refuse | refused (exit 1) | `load: type mismatch` |
| refused by the rule | `probes/h00_control_print_outside.chiral` | syscall (H8) | control: print under (ports put) | refuse | refused (exit 1) | `E76 profile REFUSED emit: crossing print (wrap-print) is outside the declared profile port set` |
| refused by the rule | `probes/h01c_control_sock_close_unnamed.chiral` | syscall (H8) | control: (ports socketpair) only, sock-close called | refuse | refused (exit 1) | `E76 profile REFUSED emit: crossing close (nb-sys-close) is outside the declared profile port set` |
| refused by the rule | `probes/h03b_closure_in_record.chiral` | syscall (H8) | print wrapped in a lambda stored in a record field | refuse | refused (exit 1) | `E76 profile REFUSED emit: crossing print (wrap-print) is outside the declared profile port set` |
| refused by the rule | `probes/h04b_ho_lambda.chiral` | syscall (H8) | print wrapped in a lambda passed to a HO def | refuse | refused (exit 1) | `E76 profile REFUSED emit: crossing print (wrap-print) is outside the declared profile port set` |
| refused by the rule | `probes/h05_module_boundary.chiral` | syscall (H8) | print reached through a def behind (end-module) | refuse | refused (exit 1) | `E76 profile REFUSED emit: crossing print (wrap-print) is outside the declared profile port set` |
| refused by the rule | `probes/h06_recursion_branch.chiral` | syscall (H8) | print in a recursion's base case | refuse | refused (exit 1) | `E76 profile REFUSED emit: crossing print (wrap-print) is outside the declared profile port set` |
| refused by the rule | `probes/h07_exit_outside.chiral` | syscall (H8) | exit under (ports put) | refuse | refused (exit 1) | `E76 profile REFUSED emit: crossing exit (nb-sys-exit-group) is outside the declared profile port set` |
| refused by the rule | `probes/h08_halt_outside.chiral` | syscall (H8) | halt under (ports put) | refuse | refused (exit 1) | `E76 profile REFUSED emit: crossing halt (wrap-halt) is outside the declared profile port set` |
| refused by the rule | `probes/h09_profile_in_imported_module.chiral` | syscall (H8) | profile declared inside an (end-module) extent | refuse | refused (exit 1) | `E76 profile REFUSED emit: crossing print (wrap-print) is outside the declared profile port set` |
| refused by the rule | `probes/h10_unreached_def.chiral` | syscall (H8) | print in a def compile-main never reaches | refuse | refused (exit 1) | `E76 profile REFUSED emit: crossing print (wrap-print) is outside the declared profile port set` |
| refused by the rule | `probes/h11_pool_write_outside.chiral` | syscall (H8) | pool-write omitted from the port set | refuse | refused (exit 1) | `E76 profile REFUSED emit: crossing pool-write (nb-pool-write) is outside the declared profile port set` |
| refused by the rule | `probes/h13_partial_app_extern_closure.chiral` | syscall (H8) | print reached through a partial application | refuse | refused (exit 1) | `E76 profile REFUSED emit: crossing print (wrap-print) is outside the declared profile port set` |
| refused by the rule | `probes/h14_trace_vs_put.chiral` | syscall (H8) | trace under (ports put) | refuse | refused (exit 1) | `E76 profile REFUSED emit: crossing trace (wrap-trace) is outside the declared profile port set` |
| refused by the rule | `probes/h15b_write_fd_vs_put.chiral` | syscall (H8) | write-fd under (ports put), let | refuse | refused (exit 1) | `E76 profile REFUSED emit: crossing write-fd (nb-sys-write) is outside the declared profile port set` |
| refused by the rule | `probes/lin01_pair_field_unbound.chiral` | UAF/DF binders | minted Fd into polymorphic Pair, case out, close twice | refuse | refused (exit 1) | `load: linear field fst` |
| refused by the rule | `probes/lin02_poly_dup_unbound.chiral` | UAF/DF binders | polymorphic dup over an unbound mint | refuse | refused (exit 1) | `load: linear field fst` |
| refused by the rule | `probes/lin03_poly_dup_bound.chiral` | UAF/DF binders | polymorphic dup over a q1 let binder | refuse | refused (exit 1) | `load: linear field fst` |
| refused by the rule | `probes/lin04_poly_drop_bound.chiral` | UAF/DF binders | q1 binder passed to a polymorphic ω parameter and dropped | refuse | refused (exit 1) | `load: let binder usage mismatch` |
| refused by the rule | `probes/lin06_list_param_omega.chiral` | UAF/DF binders | (List Fd) at an ω parameter, consumed twice | refuse | refused (exit 1) | `load: linear field hd` |
| refused by the rule | `probes/lin07_list_same_fd_twice.chiral` | UAF/DF binders | one q1 Fd consed into a list twice | refuse | refused (exit 1) | `load: linear field hd` |
| refused by the rule | `probes/lin08_rebind_then_use_old.chiral` | UAF/DF + aliasing | let-rebind f to g, close g, then close f | refuse | refused (exit 1) | `load: let binder usage mismatch` |
| refused by the rule | `probes/lin09_shadow_leaks_outer.chiral` | UAF/DF binders | inner let shadows outer f, outer never closed | refuse | refused (exit 1) | `load: let binder usage mismatch` |
| refused by the rule | `probes/lin10_closure_let_omega_twice.chiral` | UAF/DF binders | closure over q1 param bound at ω let, applied twice | refuse | refused (exit 1) | `load: linear binder usage mismatch` |
| refused by the rule | `probes/lin11_closure_never_called.chiral` | UAF/DF binders | closure over q1 param built and never applied | refuse | refused (exit 1) | `load: linear binder usage mismatch` |
| refused by the rule | `probes/lin12_ho_q1_param_called_twice.chiral` | UAF/DF binders | HO def takes closure at q1, applies it twice | refuse | refused (exit 1) | `load: linear binder usage mismatch` |
| refused by the rule | `probes/lin14_closure_in_record.chiral` | UAF/DF binders | closure over q1 param stored in a record field | refuse | refused (exit 1) | `load: linear binder usage mismatch` |
| refused by the rule | `probes/lin15_closure_in_record_bound.chiral` | UAF/DF binders | same, caller passes a q1 binder | refuse | refused (exit 1) | `load: linear binder usage mismatch` |
| refused by the rule | `probes/lin16_recursion_close_and_recurse.chiral` | UAF/DF binders | recursive def closes f then recurses with f | refuse | refused (exit 1) | `load: linear binder usage mismatch` |
| refused by the rule | `probes/lin17_case_scrutinee_and_arm.chiral` | UAF/DF binders | close f in the scrutinee and again in the arm | refuse | refused (exit 1) | `load: let binder usage mismatch` |
| refused by the rule | `probes/lin18_case_scrutinee_is_cap.chiral` | UAF/DF binders | record of two Fds, one field binder closed twice | refuse | refused (exit 1) | `load: field binder usage mismatch` |
| refused by the rule | `probes/lin19_record_dup_from_one.chiral` | UAF/DF binders | one Fd into both q1 fields of a record | refuse | refused (exit 1) | `load: let binder usage mismatch` |
| refused by the rule | `probes/lin21_declare_then_untyped_def.chiral` | UAF/DF binders | declare (1 f Fd), untyped def body closes twice | refuse | refused (exit 1) | `load: linear binder usage mismatch` |
| refused by the rule | `probes/lin22_maybe_field_unbound.chiral` | UAF/DF binders | minted Fd in (some _), closed twice | refuse | refused (exit 1) | `load: linear field val` |
| refused by the rule | `probes/lin23_let_omega_of_pair.chiral` | UAF/DF binders | Pair holding a mint bound at ω, cased twice | refuse | refused (exit 1) | `load: linear field fst` |
| refused by the rule | `probes/lin24_cond_one_branch.chiral` | UAF/DF binders | cond: Fd closed in one branch only | refuse | refused (exit 1) | `load: let binder usage mismatch` |
| refused by the rule | `probes/lin27_poly_consumer_twice_bound.chiral` | UAF/DF binders | same with a q1 let binder | refuse | refused (exit 1) | `load: let binder usage mismatch` |
| refused by the rule | `probes/lin29_partial_app_bound.chiral` | UAF/DF binders | partial application of a q1 binder bound at ω, applied twice | refuse | refused (exit 1) | `load: let binder usage mismatch` |
| refused by the rule | `probes/lin31_let_omega_record_linear_field.chiral` | UAF/DF binders | record with q1 Fd fields bound at ω let, cased twice | refuse | refused (exit 1) | `load: let binds a linear value at quantity omega -- a linear value must be bound at 1` |
| refused by the rule | `probes/lin32_param_omega_record_linear_field.chiral` | UAF/DF binders | record with linear fields at an ω parameter | refuse | refused (exit 1) | `load: function parameter of a linear type at quantity omega -- a linear parameter must be declared (1 x T)` |
| refused by the rule | `probes/lin33_param_omega_record_used_twice.chiral` | UAF/DF binders | same, record cased twice in the body | refuse | refused (exit 1) | `load: function parameter of a linear type at quantity omega -- a linear parameter must be declared (1 x T)` |
| refused by the rule | `probes/lin35_module_boundary_double_close.chiral` | UAF/DF binders | double close inside a def behind an (end-module) boundary | refuse | refused (exit 1) | `load: linear binder usage mismatch` |
| refused by the rule | `probes/lin36_erased_param_then_use.chiral` | UAF/DF binders | extern with an erased (0 f Fd) parameter | refuse | refused (exit 1) | `load: function parameter of a linear type at quantity 0 -- a linear parameter must be declared (1 x T)` |
| refused by the rule | `probes/lin38_sock_pair_dup_closure.chiral` | UAF/DF binders | socketpair field binder captured by a closure bound at ω, applied twice | refuse | refused (exit 1) | `load: field binder usage mismatch` |
| refused by the rule | `probes/lin39_case_arm_drops_field.chiral` | UAF/DF binders | sp-ok arm closes a, never b | refuse | refused (exit 1) | `load: field binder usage mismatch` |
| refused by the rule | `probes/lin44_field_omega_decl.chiral` | aliasing, fields (IMPLEMENTED) | data with an ω field of type Fd | refuse | refused (exit 1) | `load: linear field declared non-1: f` |
| refused by the rule | `probes/lin45_underscore_field_binder.chiral` | UAF/DF binders | field pattern named _ inside sp-ok | refuse | refused (exit 1) | `load: field binder usage mismatch` |
| refused by the rule | `probes/lin46_wildcard_then_reuse_scrutinee.chiral` | UAF/DF binders | wildcard arm re-cases the q1 scrutinee | refuse | refused (exit 1) | `load: let binder usage mismatch` |

## What fully enforces

These are the rules where every probe aimed at them was refused, by that rule, with its named diagnostic:

- **E171 call seat (IO from pure, the call half).** Of 25 shapes, 23 were refused with `effectful application at a pure seat` or the conversion refusal `type mismatch`; `eff33` and `eff34` were refused for another reason. The shapes covered polymorphic identity, List, Pair, Maybe and type-parameter fields, let alias, recursion, cond, do, inner lambdas, declare/def disagreement, untyped def, foldl, a module boundary, curried saturation, a non-arrow def and erased type arguments.
- **E204 extern honesty, restricted to names with a `crossing-wraps` row.** `close`, `heap-allocated`, `nb-poll`, a re-typed `sock-close`, and an erased middle binder were all refused, and a redeclaration over an imported port was refused as `extern redeclared`. The residue is in the section above.
- **The let binder's ω/0 rule and the pi binder's ω/0 rule, records included.** A record with q1 linear fields at an ω let or an ω parameter was refused (`lin31`-`lin33`, `al02`), as was an extern with a `(0 f Fd)` parameter (`lin36`).
- **Binder usage audit over bound values.** Rebinding, shadowing, scrutinee plus arm, case merge, cond, recursion, a module boundary, an HO q1 parameter, and a closure over a bound handle stored in a record or bound at ω were all refused.
- **Field binder accounting on named patterns** (`lin18`, `lin39`, `lin45`, `al01`, `al03`, `lin38`).
- **The linear-field refusal for polymorphic containers** (field rule, IMPLEMENTED rung). Instantiating Pair, Maybe or List at Fd was refused with `linear field fst/val/hd`, and an ω Fd field with `linear field declared non-1` (`lin01`-`lin03`, `lin06`, `lin07`, `lin22`, `lin23`, `lin44`).
- **H8 per-crossing narrowing where a crossing owns its wrapper.** print, trace, halt, exit, write-fd and pool-write were refused through a closure in a record, an HO lambda, a module boundary, recursion, an unreached def, partial application, and a profile declared inside a module extent.

No row as a whole fully enforces. UAF/double-free and aliasing fall to F1 and F2. The syscall row falls to F3. IO-from-pure has no accepted program, but its extern half relies on lowering limits for `eff21`-`eff24` and `eff32`.
