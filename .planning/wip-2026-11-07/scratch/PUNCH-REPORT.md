# Punch at the rules, 2026-11-06, HEAD b2386127

Two probe agents, 182 probes, 36 accepted that should be refused. Five of the
strongest re-run by hand at HEAD and all reproduce. Probe files:
`checker/probes/` (linearity, effects) and `emit/p/` (profile, refinement,
positivity, arithmetic). Full tables: `checker/REPORT.md`, `emit/REPORT.md`.

## What fully enforces (every probe aimed at the rule was refused by it)

| rule | row | evidence |
|---|---|---|
| E171 call-seat rule, pure `->` cannot call `=>` | IO from pure | 23 of 25 shapes refused by the rule, 2 by lowering |
| E204 extern honesty, for externs with a `crossing-wraps` row | IO from pure | all shapes refused |
| let and pi binder quantity rules over BOUND values, records included | use-after-free, aliasing | all shapes refused |
| field-binder accounting on NAMED patterns | aliasing | refused with `field binder usage mismatch` |
| linear-field refusal when Pair, Maybe, List is instantiated at Fd | aliasing (field rule, IMPLEMENTED rung) | all refused |
| H8 profile port set, for a crossing that owns its wrapper | undeclared syscall | own extern, late profile, mprotect, lib module, HOF, dead code all refused |
| duplicate-label check against runtime function names | emit | `nb-sys-exit-group`, `nb-i64s` refused |
| refinement checking inside a program (literals, guards, symbolic bounds, contravariance, fields, case arms, let-bound literals) | out-of-range values | all refused |
| strict positivity for one datatype with no `the` annotation | unsound recursive data | all refused |

No bug-classes row fully enforces as a whole. Each has a shape below.

## Findings, new

| id | shape | result | cause | row hit |
|---|---|---|---|---|
| C-F1 | `(case r ((sp-err m) 1) (_ 0))` on a linear `SpR` | accepted, two Socks dropped | `case-with-default` (`kernel.chiral:1476`) checks the default body and never the fields the covered constructors carry | use-after-free / fd leak |
| C-F2 | a never-bound call result at an ω seat: `(drop Fd (adopt-fd 5))`, `(use2 Fd k (adopt-fd 5))` closes once-minted Fd twice, partial application bound at ω applied twice | accepted, no closure needed | application scales usage by the seat quantity; a call result has no binder to count; a type variable at ω takes a linear type | use-after-free, double-free. PRB-101 is wider than CN-02 narrowed it |
| E-F1..4 / C-F3 | `(ports sock-close put)` admits `fd-close`; `(ports nb-poll)` admits `poll`; two profiles intersecting to `{sock-close}` still admit `fd-close` | accepted, runs, closes stdout | H8 compares WRAPPER labels (`compile-emit.chiral:224-237`); `close`, `fd-close`, `sock-close`, `lsock-close` share `nb-sys-close` | undeclared syscall (GATED row) |
| E-F5 | `(def heapptr ...)` | compiles, prints nothing, exit 1; renamed control exits 20 | user def collides with the allocator's cell label (`compile-emit.chiral:369`, `mach.chiral:487`); dup-label check misses data labels | miscompilation |
| E-F6 | `(< -9223372036854775808)` admits 0 | accepted | `refine.chiral:120` computes k-1 and wraps. PRB-17 at the other end | out-of-range |
| E-F7 | `compile-main` typed `(=> (refine I64 (> 100)) I64)` | accepted, runs with n=0 | entry argument is trusted | out-of-range, trust boundary |
| E-F8 | extern declared with a refined result | trusted; `write-fd` returns -9 into a `(> 0)` consumer | extern signatures compared with nothing | FFI signature agreement |
| E-F9 | uninhabitable refinement `(>= 0) (<= 0) (<> 0)` | accepted; body passes 0 to a `(> 0)` consumer | no satisfiability check | out-of-range |
| E-F10/11 | field written `(the (type 0) (-> Bad I64))` | positivity passes; fails at lowering only | `_ (pos-ok)` arm at `data.chiral:283` swallows `t-ann` | unsound recursive data |
| E-F12/13 | mutual cycle through an arrow, under `(total)` | checks clean, diverges, exit 124 | PRB-16 family | non-termination (GATED row) |
| E-F14 | `(i64->str -9223372036854775808)` | SIGSEGV 139 | `nb-i64s` (`bytes.chiral:294`): negating INT_MIN stays negative, digit count 1, `nb-fill` writes past a 2-byte cell. `str->i64 "9223372036854775808"` reaches the same crash | overread/overwrite, in the pure byte runtime |

## Findings, known classes confirmed with new shapes

- Division and modulo by zero accepted, trap 132 at run time, including under `(total)` and through a `(> max)` divisor that is 0.
- Overflow wraps silently: max*2 = -2, min/-1 = min.
- `str->i64` maps every junk shape to 0; `"18446744073709551617"` becomes 1, passes a `(> 0)` guard.
- `e168` cap-drop guard holds only for an untouched binder; `Builder` is plain data, any `case` discharges it.

## Refused for the wrong reason (the rule under test was not what stopped it)

- extern passed as a value, crossing inside a capturing lambda, `env-open`, `pty-close`: stopped by `extern does not lower`, not H8.
- `write-fd`/`print` declared with the crossing arrow after the machine arity, called from `->`: extern-honesty and call-seat pass; only `extern does not lower: partial application` stops it.
- `time-mono` declared `->`: no `crossing-wraps` row, so extern honesty cannot see it. 11 other port externs are in the same position.
- H7 `ck-tiprog` cannot be reached from source; no surface form produces `ti-sys`. Its only falsifier remains the registry poisons.

## Prior art, mapped (research/REPORT.md, 56 rows, pinned)

Where the probes above already landed, the literature has the same shape:

- **Wildcard arm drops linear fields (C-F1)** is Pony #4579 (match on an `iso` field binds an unconsumed alias) and Austral #437's family.
- **Never-bound linear result at ω (C-F2)** is GHC #18799 (multiplicity lost through a phantom role) and Pony 0.41.0's return-subtyping alias.
- **Profile grants by wrapper label (E-F1..4)** is the seccomp x32 lesson (man 2 seccomp, pinned): a filter keyed on the wrong identifier admits the aliased entry.
- **Positivity bypass through `the` (E-F10)** is Agda #8564 (an occurrence hidden under a type-level application) and Coquand-Paulin 1988.
- **Mutual cycle through an arrow under `(total)` (E-F12)** is Koka #263 and Liquid Haskell #159, the `Rec a = In (Rec a -> a)` Y combinator.
- **Refinement at INT_MIN (E-F6)** and the bounds class generally is eBPF CVE-2021-3490, an inverted interval held as proof.
- **Entry and extern trusted (E-F7, E-F8)** is Liquid Haskell #2410, an imported refinement nobody checks.

Not yet probed here, highest value first:
1. Rocq critical-bugs #L1307: trusting a serialized artifact over the source. Chirality analogue: the fixpoint compare and anything sealed by M9/E258. Splice build X's output onto build Y's source.
2. F* #4585/#4562: hash-collision proofs of False. Any content-addressed key in the checker or pin tooling is attack surface.
3. NaCl `0f 05` through memory and io_uring: `manifest-offender` decodes aligned only; the sealed image's filter should deny io_uring_*.
4. Tweag/Borretti: a linear `Fd` live at a trapping call. No arm says consumed-on-every-exit; division by zero already traps (E-F15).
5. F* #1538: different compile entries giving different verdicts. Every `*_reject_*` fixture through `check`, `compile`, `run` and the batch loader.
