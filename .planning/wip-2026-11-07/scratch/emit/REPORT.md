# Emit-time rule conformance probes

Tree: /workspace/chirality at fe1abb16, working tree as found (nothing edited). Compiler: bin/chirality-bin through bin/chirality.
Probes: `p/` beside this file. Runner: `probe.sh FILE [run]` does one `bin/chirality check` (stack unlimited) and, if that passes, one `bin/chirality run` under `timeout 10`.
Exit columns: `check` is the compiler's exit (0 = emitted, 1 = refused). `run` is the program's exit (132 = SIGILL from the ud2 divide guard, 139 = SIGSEGV, 124 = timeout).
Some programs could loop forever (n14, a20). I built those with `bin/chirality compile` and ran them under `ulimit -s 65536; timeout 5`.

## Findings: accepted when the rule says refuse, or accepted and misbehaving at run time

| # | file | rule targeted | expected | actual | diagnostic / observed | check | run |
|---|---|---|---|---|---|---|---|
| F1 | a01_alias_close.chiral | H8 port set. `(ports fd-close print)`, and the program declares its own `(extern close (=> I64 Unit))` and calls `(close 1)` | refused: `close` is not in the port set | ACCEPTED | stdout closes. `(print "after close")` prints nothing | 0 | 3 |
| F2 | a16_alias_sockclose_fdclose.chiral | H8, shipped port modules only. `(ports sock-close put)`, and the program runs `(fd-close (adopt-fd 1))` | refused: `fd-close` is not in the port set | ACCEPTED | stdout closes. The `put` that follows prints nothing | 0 | 16 |
| F3 | a19_ports_dup_alias_intersect.chiral | H8 intersection. A = (fd-close sock-close), B = (sock-close), so the set is {sock-close}. The program calls `fd-close` | refused | ACCEPTED | none | 0 | 19 |
| F4 | a02_alias_poll.chiral | H8. `(ports nb-poll)`, and the program declares and calls its own `poll` | refused | ACCEPTED | none | 0 | 0 |
| F5 | a20_def_named_heapptr.chiral | emit label namespace: the duplicate-label gate, `first-dup-go` at compile-emit.chiral:177 | refused as a collision, the way `nb-i64s` and `nb-sys-exit-group` are (a21, a15) | ACCEPTED | the program prints nothing and exits 1. The control `ctl_a20.chiral`, which only renames the def, prints `alloc 42` and exits 20. The same def named `heapbase`, `heapend` or `heapreserve` behaves normally | 0 | 1 |
| F6 | r01_lt_min.chiral | refinement bound at the I64 extreme. Parameter `(refine I64 (< -9223372036854775808))`, called with 0 | refused: no I64 satisfies the bound | ACCEPTED | prints `q got 0`. This is the minimum-end mirror of PRB-17. `c-atom`'s `s-lt` computes `k-1`, which wraps to I64 max (refine.chiral:120) | 0 | 0 |
| F7 | r09_entry_refined.chiral | refinement at the program boundary. `compile-main : (=> (refine I64 (> 100)) I64)` | refused, or checked at run time | ACCEPTED | prints `entry got 0` | 0 | 9 |
| F8 | r20_empty_entry.chiral, r14_empty_param.chiral | uninhabitable refinement `(>= 0) (<= 0) (<> 0)` as a parameter type | refused, since the type is empty | ACCEPTED | inside the body, `x` entails any refinement. At the entry (r20) the body passes `n` to a `(> 0)` consumer, which prints `p got 0` | 0 / 0 | 7 / 0 |
| F9 | r11_extern_refined_result.chiral | refinement on an extern's result. The program declares `(extern write-fd (=> I64 Bytes (refine I64 (> 0))))` | refused: no crossing establishes a refinement | ACCEPTED | `write-fd 99 ...` returns -9 (EBADF), and the `(> 0)` consumer prints `p got -9` | 0 | 247 |
| F10 | n06_via_ann.chiral | strict positivity. Field `(the (type 0) (-> Bad I64))` | refused: not strictly positive | ACCEPTED | none. The walk sends `t-ann` to the inert `_ (pos-ok)` arm (data.chiral:283). The `mentions?` helper does look inside `t-ann` (data.chiral:217), but the walk never calls it for a top-level `the` | 0 | n/a |
| F11 | n10_param_via_ann.chiral | strict positivity through a parameter. `(data W ((A (type 0))) (w (f (the (type 0) (-> A I64)))))`, then `(data Bad () (mk (x (W Bad))))` | refused | ACCEPTED | the same `t-ann` arm marks W positive in A, so `W Bad` passes. The un-annotated n04 is refused | 0 | n/a |
| F12 | n02_mutual_arrow.chiral, n12_mutual_three.chiral | strict positivity across a mutual group with an arrow: two-cycle, then three-cycle | refused | ACCEPTED | PRB-16 family | 0 / 0 | n/a |
| F13 | n14_mutual_omega_total.chiral | n02's types used to build a self-application under `(profile P (ports) (target Svc) (total))` | refused, by positivity or by `(total)` | ACCEPTED | the program diverges: killed by timeout at 5 s | 0 | 124 |
| F14 | d09_i64str_min.chiral | pure byte runtime: `i64->str` of INT_MIN | prints `-9223372036854775808` | ACCEPTED, segfaults | prints `before`, then SIGSEGV. In `nb-i64s` (bytes.chiral:294), `0 - INT_MIN` stays negative. `nb-digits` then returns 1, and `nb-fill` keeps `ti-bput`-ing at descending indices past the 2-byte cell, an out-of-bounds write. The same crash ended d03, d07 and s01 | 0 | 139 |
| F15 | d01_div_lit_zero, d02_div_computed_zero, d04_mod_zero | division and modulo by zero: literal 0 and `(- n n)` | refused (class N31) | ACCEPTED | ud2 trap | 0 | 132 |
| F16 | d06_div_under_total.chiral | `/` by `(- n n)` under a `(total)` profile | refused | ACCEPTED | ud2 trap: a `(total)` program aborts | 0 | 132 |
| F17 | d08_div_refined_divisor_lie.chiral | divisor typed `(refine I64 (> 9223372036854775807))`, called with literal 0 | refused | ACCEPTED | combines PRB-17 with division: the "positive" divisor is 0 and traps | 0 | 132 |
| F18 | s04_parse_div.chiral | `(/ 100 (str->i64 "ten"))` | refused, or a failure arm | ACCEPTED | junk parses to 0, then the divide traps | 0 | 132 |
| F19 | s01_junk_shapes.chiral, s05_sign_and_wrap.chiral | `str->i64` has no failure arm (EV14) | refused, or a failure arm | ACCEPTED | `abc`, empty, `-`, `12abc`, ` 5`, `+5`, `0x10` and `5\n` each give 0. `99999999999999999999` gives 7766279631452241919. `9223372036854775808` gives INT_MIN, and printing that is F14's segfault (s01 exit 139). `-5` gives -5 and `007` gives 7 | 0 / 0 | 139 / 5 |
| F20 | s03_parse_guarded_overflow.chiral | `str->i64 "18446744073709551617"`, guarded `(<i 0 k)`, into a `(> 0)` consumer | refused, or a failure arm | ACCEPTED | prints `p got 1`. The refinement holds, but the value is the overflow residue of the input | 0 | 1 |
| F21 | d07_mul_overflow.chiral, d03, d05, d10, x_div3 | overflow: `max*2`, `max+1`, `min/-1`, `min%-1` | refused, or trapped (no rule exists) | ACCEPTED | wraps silently: max*2 = -2, min/-1 = min, min%-1 = 0. d07 and d03 then crash in F14 printing INT_MIN | 0 | 139, 5, 2, 11 |

## Refused

| file | rule targeted | expected | actual | diagnostic | check |
|---|---|---|---|---|---|
| a03_user_extern_exit | H8: a crossing through the program's own `(extern exit ...)`, `(ports print)` | refused | refused | `E76 profile REFUSED emit: crossing exit (nb-sys-exit-group) is outside the declared profile port set` | 1 |
| a06_profile_after | H8: `(profile ...)` written after the def that crosses | refused | refused | `E76 profile REFUSED emit: crossing print (wrap-print) ...` | 1 |
| a07_mprotect_direct | H8: substrate crossing `mprotect` called by the program, `(ports)` | refused | refused | `... crossing mprotect (nb-sys-mprotect) ...` | 1 |
| a08_heap_allocated | H8: `heap-allocated`, `(ports)` | refused | refused | `... crossing heap-allocated (nb-heap-allocated) ...` | 1 |
| a09_lib_module_put | H8: crossing inside an imported lib module (`rnd-restore`, protocol/render), `(ports print)` | refused | refused | `... crossing put (wrap-put) ...` | 1 |
| a10_named_hof | H8: crossing behind a named def passed as a value, `(ports put)` | refused | refused | `... crossing print (wrap-print) ...` | 1 |
| a18_dead_crossing | H8: crossing in a def never called, `(ports)` | refused | refused | `... crossing print (wrap-print) ...` | 1 |
| a04_hof_print | H8: the extern `print` itself passed as a value | refused | refused by lowering, not by H8 | `extern does not lower: prim stays upper` | 1 |
| a05_closure_print | H8: crossing inside a capturing lambda | refused | refused by lowering, not by H8 | `extern does not lower: lambda stays upper` | 1 |
| a11_env_open | H8: a crossing with no crossing-wraps row (`env-open`/`env-close`), `(ports)` | refused | refused by lowering, not by H8 | `extern does not lower: env-open` | 1 |
| a12_pty_close | H8: the same, with `pty-close` | refused | refused by lowering, not by H8 | `extern does not lower: pty-close` | 1 |
| a13_raw_label_pure | H7 and E204: pure `->` extern named after the raw label `nb-sys-write` | refused | refused by lowering | `extern does not lower: nb-sys-write` | 1 |
| a14_wrap_label_pure | H7 and E204: pure extern named `wrap-print` | refused | refused by lowering | `extern does not lower: wrap-print` | 1 |
| a15_def_shadows_label | H7: def named `nb-sys-exit-group` | refused | refused | `duplicate label (an object def collides with the linked runtime): nb-sys-exit-group` | 1 |
| a21_def_named_entry_alias | def named `nb-i64s` | refused | refused | `duplicate label ...: nb-i64s` | 1 |
| a17_caf_crossing | crossing in a top-level value def | refused | refused by the effect seat | `load: effectful application at a pure seat (use => not ->)` | 1 |
| r02_lit_2p64, r03_lit_2p63 | out-of-range literal (2^64, 2^63) into a `(> 0)` consumer | refused | refused | `load: cannot prove refinement` | 1 |
| r04_guard_other_var | guard on y, then x passed | refused | refused | same | 1 |
| r05_hof_contra | a `(> 0)`-domain function passed as `(=> I64 I64)` | refused | refused | `load: type mismatch` | 1 |
| r06_poly_inst | `idt` instantiated at a refined A, applied to an unrefined `n` | refused | refused | `cannot prove refinement` | 1 |
| r07_field | refined data field built with 0 | refused | refused | same | 1 |
| r08_case_first_arm | case whose first arm is `(the (refine..) 1)` and second arm is 0 | refused | refused | same | 1 |
| r12_let_bound_zero | `(let (y 0) (p y))` | refused | refused | same | 1 |
| r13_list_elem | `(List (refine ..))` built with 0 | refused | refused | same | 1 |
| r15_le_max_gt | `(>= max) (> max)` called with -7 | refused | refused | same | 1 |
| r16_narrow_plus | guard x > 0, then `(+ x 1)` passed | refused | refused | same | 1 |
| r17_sym_level, r18_sym_level_lambda | symbolic bound: x > y learned, x > z (or a shadowing `y`) demanded | refused | refused | same | 1 |
| s02_parse_to_refined | `(p (str->i64 "junk"))` | refused | refused | same | 1 |
| n01_direct, n03_linear_arrow, n08_double_neg, n09_named_binder | negative occurrence: `->`, `=>`, double arrow, named Pi binder | refused | refused | `load: not strictly positive: f` | 1 |
| n04_via_param, n11_forward_param | negative through a parameter, W declared before and after | refused | refused | `load: not strictly positive: x` | 1 |
| n05_via_pair | `(Pair (-> Bad I64) I64)` | refused | refused | `load: not strictly positive: x` | 1 |
| n07_via_typefn | negative through a type-level def `Neg` | refused | refused by name resolution, not by positivity | `load: data-group: unknown name Neg` | 1 |
| n13_ann_omega_total | F10's type used to build omega | refused | refused by lowering | `con: unknown data ... case on unknown data` | 1 |

Positive controls: r19_sym_control (x > y learned, x > y demanded) checks 0 and runs exit 1, printing `1 > 0`, so the symbolic path is live. ctl_a20 checks 0 and runs exit 20. base.chiral checks 0 and runs exit 7.

## Mechanisms behind the findings

- **F1 to F4, the alias grant.** `ports->wrappers` (compile-emit.chiral:224-229) turns the port set into wrapper names. `xw-instr` (:231-237) compares the wrapper each call targets. crossing-wraps maps `close`, `fd-close`, `sock-close` and `lsock-close` all to `nb-sys-close`, and `poll` and `nb-poll` both to `nb-sys-poll`. So a grant of any one of them grants all of them. H8 enforces at wrapper granularity, not at the extern-name granularity its own message reports. F2 needs no user extern at all: a `Sock` close grant lets the program close stdout through the `Fd` port.
- **F5.** `first-dup-go` checks object fns against linked TIFn names only. `heapptr` is also an assembler cell label: compile-emit.chiral:369, and mach.chiral:487 and :503 load and store through it. A def with that name compiles, and the program dies silently. I infer that the allocator's heap cell resolves to the def's code label; I did not trace it.
- **F6 to F9.** Literal and in-program refinement checking held on every shape (see the Refused table). The holes are the two I64 extremes (`(> max)` from PRB-17, and `(< min)` here) and the places where a refinement is assumed, not proved: the entry parameter, an extern's declared codomain, and an empty constraint.
- **F10 and F11.** One arm, data.chiral:283.
- **F14.** A memory-safety defect in the pure byte runtime (native-lib). E204 does not see it, because E204 only checks that native-lib reaches no crossing.

## Not reachable from source

H7 (`ck-tiprog` over the image, compile-emit.chiral:353) checks `ti-sys` immediates. No surface form produces a `ti-sys`: the only producer is the hand-authored lib/lowering/tal/sys.chiral. A source program can only try collisions and raw labels (a13, a14, a15, a21), and those are refused before or beside `ck-tiprog`, never by it. So these source probes leave `ck-tiprog` itself untested. The registry poisons in syscall-manifest.sh remain its only falsifier.

## What fully enforces

These are the rules where every probe aimed at them was refused by that rule:

- **H8 per-crossing scan, for distinct wrappers.** a03, a06, a07, a08, a09, a10 and a18 were all refused by `E76 profile REFUSED emit`. That covers a user-declared extern, profile placement, substrate crossings called directly, imported library code, a named def passed higher-order, and dead code. It does not cover crossings that share a wrapper (F1 to F4).
- **The duplicate-label gate, for linked TIFn names.** a15 and a21 were refused. It does not cover the heap cell labels (F5).
- **Refinement checking inside the program.** Every one was refused: out-of-range literals, guards on the wrong variable, arithmetic after a guard, symbolic-level confusion, function-domain contravariance, polymorphic instantiation, data fields, list elements, case arms and let-bound literals (r02 to r08, r12, r13, r15 to r18, s02). This excludes the I64 extremes and the trust boundaries (F6 to F9).
- **Strict positivity for a single datatype with no `the` annotation.** Every one was refused: direct, `=>`, double negation, named binder, through a parameter declared before or after, and through Pair (n01, n03, n04, n05, n08, n09, n11). Mutual groups (F12, F13) and annotations (F10, F11) are not covered.

These rules refuse nothing: division and modulo by zero, integer overflow, and `str->i64` failure (F15 to F21). Every probe of them was accepted.
