---
row: lowering-and-emit/LE93
arc: lowering-and-emit
title: an application floats into a let body or into every case arm at any argument, the head still evaluated first, an annotation over the let or case moved inward with it, reached from every let or case head the source writes
kind: form
origin: new
req: 8
status: draft
updated: 2026-11-22
---

# lowering-and-emit/LE93: an annotated let or case at an application's head over a non-variable argument lowers

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

Measured at HEAD `d8c29efd`, citations re-read at `489f2c3b`, 2026-11-22. `git status --short lib/
prog/compiler.prog` was empty, and `lib/` did not move between the two, so no file this design cites
under `lib/` differs from HEAD. `E323`'s SPEC is cited at `489f2c3b`, which carries `LE92`'s fold
(`8fc79ee7`). Every probe ran through `tools/contain/contain.sh -m 1280`, one job at
a time. Sources and logs are in
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/le93/`, archived in
`records/probes/session-5ac3cc62-le93.tar.xz` (`le93/`). The scaffold was written by hand:
`pack.py --start` moves the roster row's state in the arc file, which this run does not edit.
The DESIGN audit of 2026-11-22 added probes x1 to x10, hb and el on the same `sbF` C1, under
`tools/contain/contain.sh -m 1280`, peak 83 MB. Their sources and logs are in
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/le93-audit/probes/`,
archived for `records/probes/session-5ac3cc62-le93-audit.tar.xz`.

## 1. The obligation

An application whose head is a `let` or a `case` lowers, whatever its arguments are, with or without a
type annotation over that head, and with the source's evaluation order kept. Today every such
application reaches `expr-app`'s `_` arm, `(er-skip "higher-order application")`
(`lib/lowering/upper/lower.chiral:336`), because `spine` stops at whatever is not an application
(`:214`) and a let or a case is neither a primitive nor a global.

It serves requirement 8 (`docs/arcs/lowering-and-emit-arc.md:245`) under the direction at the end of the
arc, *"Make everything lower properly dont leave it for more enforcement work"* (`:738`): a let or a case
at a head has a meaning below the type check, so a refusal does not answer it. The row comes from
`LE92`'s probe k1 (`docs/arcs/parts/lowering-and-emit-LE92.md:113`) and its residue (`:309-313`).

The row names an annotated head at a non-variable argument. The class measured here is the whole of it:
a let head and a case head, annotated or bare, at a variable, a literal, a compound argument or several,
nested one inside the other.

## 2. What the tree holds

**The bank.** [[banks/erasure]] holds no shard on an application's head: `LE92` found none on an
annotation at a head (`lowering-and-emit-LE92.md:47`), and none names a let or a case at one. No phantom: the rule exists in an unbuilt element, restricted,
measured below.

**`E323`'s R2 and R3, and their restriction.** `E323` (`LE57`, ledger `docs/elements/ledger.md:576`,
design) carries an application normaliser *"which never leaves a lambda, a let, a case or an annotation
at a head it can move"* (`docs/arcs/parts/lowering-and-emit-LE57.md:185-186`). R2 floats an application
into a let body and R3 pushes it into every case arm, *"both only when every argument is a variable"*
(`:188-190`). The design's Shape A states what that forbids: *"an application whose head is a let or a
case over a non-variable argument stays where it is and keeps today's refusal"* (`:329-330`). The SPEC
carries it as a non-goal (E323 SPEC `:72-74`), as the subject of the re-pointed rows (`:118-121`), and as
residue that names this row (`:637-639`).

In the prototype the SPEC's step 1 ships (`le57a/libPW/lowering/upper/eta-def.chiral`, pinned in
`records/probes/session-5ac3cc62-le57.tar.xz`):

- R2 and R3 test `etd-vars?` and fall to `etd-spine`, which rebuilds the application as it stands
  (`:88-93`). The shift they use, `etd-sh-args`, shifts any term, not only a variable (`:50-52`), so the
  test is not there for the shift.
- `etd-rw-spine` hands a spine to `etd-app` only under an annotated lambda head (`:114-120`); `LE92`'s
  fold widens that to every annotated head. A bare let or case head written in source never reaches R2
  or R3: the SPEC audit records that they *"fire only inside an R1 rewrite or `etd-def`'s output"* (E323
  SPEC `:675`; `lowering-and-emit-LE91.md:139` states it, citing the SPEC's older `:512-513`).
- R4 at a non-variable spine drops an annotation only over an application, a global or a variable
  (`:80-84`), and `LE92` adds a primitive and a nested annotation. A let or case under the annotation
  keeps it (E323 SPEC `:452-454`, Phase 123 R32 `ann-let`, R33 `ann-let-bare`).
- The change set: `etd-head-lam?` answers true for a lambda head only (`:169-173`); `LE92` widens its
  `t-ann` arm.

**The source's evaluation order.** The head is evaluated before the argument:

- The tree's reference interpreter evaluates the function, then the argument
  (`lib/evidence/interp.chiral:84-86`), and a let's value before its body (`:82-83`), as `runtime.py`'s
  `apply1` did (`:3`).
- HEAD's compiled code agrees where a compound head lowers today: `((add (exit I64 3)) (exit I64 4))`
  exits 3 (probe o1), and `(let (k (exit I64 3)) (+ k (exit I64 4)))` exits 3 (o2).
- No document under `docs/definitions/` or `docs/decisions/` states the order: a grep for *evaluation
  order*, *left to right* and *call-by-value* finds only `bug-classes.md:411`, which names *"the
  program's own evaluation order"* without stating it.

**`E400` (`LE91`)**, design (`ledger.md:653`), blocked on `E323`: `seal-erase`'s `t-app` arm hands an
annotated lambda head, *"or a let over one"*, to `etd-app`, where R2 pushes each further argument
(`lowering-and-emit-LE91.md:133-141`). It calls the same normaliser, so whatever R2 and R3 admit, it
admits.

**Probes.** On HEAD's `bin/chirality` and on scratch compilers built from HEAD's `lib/` by
`bin/chirality-bin` (C1 only), each adding `eta-def.chiral` and calling it in `front-load` on
`specialize-singletons`' result with `etd-recheck` over `etd-changed` before `seal-erase`, the seat E323's
SPEC fixes (LE-36):

- `sbE` is `E323` as its SPEC carries it plus `LE92`'s three edits: `libPW/`'s module with the Pi's fifth
  field (`E260`) and without the projector hold-out.
- `sbF` is `sbE` with Shape P below (`src/eta-def.F.chiral`, 8 lines changed and 3 added against
  `sbE`'s).
- `sbMa` and `sbMb` are `sbF` with one edit each, named under the table.

| probe | the form | HEAD | `sbE` | `sbF` |
|---|---|---|---|---|
| a1 | `LE92`'s a1, the control that `sbE` carries `LE92` | `higher-order application` | exit 7 | exit 7 |
| k1 | `((the (-> I64 I64) (let (k 1) (the (-> I64 I64) (lam (x) (+ x k))))) 6)`, the row's probe | `higher-order application` | the same | exit 7, bytes equal s1's |
| k2 | k1 with the inner lambda bare, checkable only under the outer annotation | the same | the same | exit 7 |
| ku | k1 with no outer annotation | the same | the same | exit 7 |
| kv | ku at the variable `n`, a bare let head written in source | the same | the same | exit 7 |
| kn | ku at `(+ n 6)`, a compound argument over a local | the same | the same | exit 7 |
| m1 | a let head over a two-binder lambda at `2 4` | the same | the same | exit 7 |
| c1 | `((the (-> I64 I64) (case (=i n 0) (true (the … (lam (x) (+ x 1)))) (false …))) 6)` | the same | the same | exit 7, bytes equal s2's |
| c2 | c1 with bare lambdas in the arms | the same | the same | exit 7 |
| cu | c1 with no outer annotation | the same | the same | exit 7 |
| cv | cu at the variable `n` | the same | the same | exit 7 |
| cd | cu with a default arm `_` | the same | the same | exit 7 |
| cb | a case over `(some 5)` whose arm binds `v`, at `(+ n 2)`: the argument shifted past the arm's binder | the same | the same | exit 7 |
| cb2 | cb under an outer annotation with bare arms | the same | the same | exit 7 |
| lc | a case head inside a let head | the same | the same | exit 7 |
| g2 | E323's surviving-refusal body, `((let (w a) (the … (lam (y) (+ y w)))) (+ b 1))`, in the global `sh` | `compile-main <- sh: … higher-order application` | the same | exit 7 |
| e1 | a let head whose value runs `(exit I64 3)`, at `(exit I64 4)` | `higher-order application` | the same | **exit 3** |
| e2 | a case head whose scrutinee runs `(exit Bool 3)`, at `(exit I64 4)` | the same | the same | **exit 3** |
| e2c | e2 with the argument let-bound before the case, the form Shape B writes | the same | the same | **exit 4** |
| ln1 | a case head at `(lid x)`, `x` a linear binder, the arms linear in their domain | the same | | exit 7, bytes equal ln2's |
| s1, s2, ln2 | k1, c1 and ln1 as the rules leave them, written by hand | exit 7 | exit 7 | exit 7, bytes equal HEAD's |
| hb | a case head whose arms are lets running `(exit I64 3)` before an annotated lambda, at `(exit I64 4)` (audit) | | | **exit 3** |
| el | `((let (k (+ 1 (exit I64 3))) (the … (lam (x) (+ x k)))) (+ 1 (exit I64 4)))`, a let head at a compound argument (audit) | | | **exit 3** |
| x*d* | *d* two-arm case heads, annotated lambda arms, nested in argument position: x1 is `((case (=i n 1) …) n)`, x*d* is `((case (=i n d) …) x(d-1))` (audit) | | | compiles, see below |

The x*d* ELF sizes under `sbF`, in bytes: x1 to x3 74,111 (one page); x4 78,207; x5 82,303; x6 86,399;
x7 102,783; x8 131,455; x9 188,799; x10 299,391. From x7 the step doubles at each level, 28,672, 57,344,
110,592, while the source grows by one case per level. Each compile took under 200 ms.

The mutants, one edit each:

- `sbMa`: R3 left variable-only. cu and cb are refused, `higher-order application`. c1 and c2 stay at
  exit 7 through R4's moved annotation, and cv stays at exit 7 because its argument is a variable.
- `sbMb`: an annotation over a let at a non-variable spine dropped, not moved. k2 is refused by the
  re-check, `eta-expansion broke a checked def: compile-main: cannot infer an un-annotated lambda`, and
  k1 stays at exit 7 because its inner lambda is annotated.

What this measures:

- **The restriction is the only obstacle.** With `etd-vars?` removed from R2 and R3 and the spine
  reaching `etd-app`, every form lowers: each scratch C1 peaked at 612 MB and each probe at 28 MB. The
  output is the program a hand would write: k1 is byte-identical to s1, c1 to s2 and ln1 to ln2.
- **The order is kept.** Under `sbF`, e1 and e2 exit 3, the head first, as the source orders it (o1, o2;
  `interp.chiral:84-86`). The let-first form exits 4 (e2c): it runs the argument before the scrutinee.
- **The annotation must move, not drop.** k2's lambda is checkable only under the outer annotation
  (`LE92`'s k2s, `lowering-and-emit-LE92.md:115`). Dropping it leaves a bare lambda that the re-check
  refuses (`sbMb`). Moving it into the let body, or into each arm shifted by the arm's binders, lets R1
  fire inside and the re-check accept.
- **Copying the argument into every arm is checkable at its quantities.** ln1 copies `(lid x)`, with
  `x` linear, into two arms; the re-check accepts it, since each arm uses `x` once.
- **Copying grows the code exponentially in nesting depth.** The argument is copied once per arm of
  the head it meets, and an argument that is itself a case-headed application is copied before it is
  pushed, so each copy pushes its own argument again. x*d* writes 2^*d* copies of the innermost
  argument: the code doubles per level (x7 to x10) while the source grows linearly. The bound is the
  product, over the case heads nested in argument position, of their arm counts.
- **Binding the argument once after the scrutinee keeps the order only when every arm is a value.**
  The source runs the scrutinee, then the chosen arm, then the argument. hb's arms run an effect
  before they yield a lambda, and it exits 3 under `sbF`; a form that binds the argument between the
  scrutinee and the case (Shape D) would run the argument before the arm and exit 4. Where every arm
  is a lambda, a variable, a global or a primitive, an arm runs nothing, and Shape D keeps the order.
- **A let head keeps its order at a compound argument.** el exits 3: R2's `(let k e (f a))` runs `e`
  before `a`, as the source does.
- **The compiler's own code does not move.** The `sbF` blob was compiled by `sbE`'s C1 and by `sbF`'s
  C1, with `E323`'s two prototype measurement devices (the projector hold-out and `etd-keep`, neither
  shipped, E323 SPEC non-goals) in both. C2 under `sbE` equals C2 under `sbF`, and both equal `sbF`'s C1
  at 2,208,127 B, so no let or case head in the compiler is rewritten. Without the devices both C1s
  refuse the blob alike, at `mach-gbnw: linear binder usage mismatch`, which is the input-side refusal
  `E316` owns (E323 SPEC follow-on).

**The ledger rung.** `E323` design (`ledger.md:576`), blocked on `E328` and `E316`; `E400` design
(`:653`), blocked on `E323`.

### Prior art

- **Linear Core** (POPL 2026, `LINCOREPOPL`, pinned by `FD-200`) validates *"Commuting let-app"*,
  `LINCOREPOPL:1000 "((let 𝑣 = 𝑒 in 𝑏)𝑎)=⇒let 𝑣 = 𝑒 in 𝑏𝑎"`, at any argument, by re-typing the output
  (`:1008`, `:1011`). That is R2 without the restriction, under the same re-check stance `E323` takes.
- **GHC's simplifier** carries an application as a continuation,
  `GHCSIMPUTIL:178 "(ApplyToVal arg K)[e] = K[ e arg ]"`, and pushes it into case alternatives only when
  it is small: `:231 "data DupFlag = NoDup     -- Too big (or unknown) to dup"`. Otherwise `mkDupableCont`
  *"make[s] the argument small"* by binding it (`:262-264`). GHC is lazy, so binding the argument first
  does not run it first. Here the binding is strict and runs it before the scrutinee (e2c), so Shape B's
  binding, GHC's form, is not available.
- **The query.** `records/findings.md` for *let-float*, *float in*, *commuting conversion*,
  *case-of-case*, *join point* and *evaluation order*, re-run 2026-11-22: `FD-200` (`:5925`) holds the
  Linear Core figure, and the join-point row (`:5718-5732`) concerns branches rejoining, not an
  application's head. No row covers a strict language's case-app commuting conversion. The claim that
  OCaml's Flambda or MLton's simplifier copies the argument into the arms is unpinned and owed to a
  `research` run. The shape does not rest on it, since the probes measure the order directly.

## 3. The delta

1. **R2 and R3 refuse a non-variable argument.** The restriction keeps k1, kn, m1, c1, cb, lc, e1, e2
   and g2 refused, though the shift they need is already total (`eta-def.chiral:50-52`).
2. **A bare let or case head written in source never reaches R2 or R3.** `etd-rw-spine` hands only an
   annotated head to `etd-app`, so kv and cv, at a variable, are refused too.
3. **R4 keeps an annotation over a let or a case at a non-variable spine.** k1 and c1 stay refused, and
   dropping it is not an answer for k2, c2 or cb2 (`sbMb`).
4. **The change set does not name a global holding a let- or case-headed application.**
   `etd-head-lam?` is lambda-only, so a global rewritten by R2 or R3 alone escapes `etd-recheck`, the
   class E323's audit closed for R1 (E323 SPEC `:675-677`).
5. **Nothing else.** The lowering, the closure pass and `seal-erase` need no line. The scratch C1s
   change only `eta-def.chiral` and `front-load`'s call to it.

## 4. The shapes

### Shape P: R2 and R3 at any argument, the annotation moved inward, reached from source

Four edits to the module `E323`'s SPEC ships, `eta-def.chiral`, on top of `LE92`'s:

1. R2 and R3 lose `etd-vars?`. `((let q v b) as)` becomes `(let q v (b as↑1))` and
   `((case s arms df) as)` becomes `(case s (p (bᵢ as↑nvᵢ)) … (df as))`, and each result goes back
   through `etd-app`, so R1 binds each argument at its domain's quantity once a lambda is reached.
2. R4 at a non-variable spine moves an annotation over a let or a case inward rather than keeping it:
   `((the T (let q v b)) as)` becomes `(let q v ((the T↑1 b) as↑1))`, and over a case
   `(case s (p ((the T↑nv bᵢ) as↑nv)) …)`, through a new walker `etd-arms-ann` of 3 lines.
3. `etd-rw-spine` hands a `t-let` or `t-case` head to `etd-app`, as `LE92` makes it hand every annotated
   head.
4. `etd-head-lam?` answers true for a `t-let` or `t-case` head, so every global R2 or R3 changes is
   re-checked.

- **Order.** The head runs first and the argument after it, in every arm. That is the source's order
  (e1, e2). The argument is copied into each arm, and only one arm runs, so it runs once.
- **Costs.** About 10 lines in a module not yet built, inside a SPEC under revisit, so it lands as a
  further `revisit` AMEND and the SPEC re-audit. An argument at a case head of `k` arms is written `k`
  times, and the copies compound: case heads nested in argument position multiply their arm counts,
  so the code grows exponentially in that depth (x*d*, 2^*d* copies), while the run time does not. The
  compiler's own code holds no such site (its C2 is unchanged). A global holding a let or case head is
  re-checked once more at load.
- **Covers.** Every probe above, every head nesting of let, case and annotation, and `E400`'s seat with
  no line there.
- **Forbids.** Nothing written. It retires the surviving refusal E323's moved rows read (§5,
  decision 6).

### Shape B: let-bind the argument, then push a variable

`((case s …) a)` becomes `(let y a (case s↑ … (bᵢ y)))`, and R3 stays variable-only.

- **Costs.** It needs a quantity for `y`, which a bare case head does not state (`etd-qs` reads it off an
  annotation, `eta-def.chiral:61-65`).
- **Forbids.** The source's order: the argument runs before the scrutinee, so e2c exits 4 where the
  source exits 3. A program with an effect in both changes its behaviour.

### Shape D: bind the scrutinee and then the argument, when every arm is a value

`(let z s (let y a↑ (case z (p (bᵢ↑2 y)))))`, used when each arm is a lambda, a variable, a global or a
primitive. Shape P is the fallback for any other arm.

- **Costs.** Two bindings that each need a quantity, a syntactic-value test, and two forms for one rule.
  The fallback is still Shape P. Neither binding's quantity is measured: a bare case head states none
  for `y` (`etd-qs`, `eta-def.chiral:61-65`), and `z`'s must admit what the arms do with the fields.
- **Forbids.** Nothing in order where every arm is a value. Used at a non-value arm it runs the
  argument before the arm (hb), so the restriction is load-bearing. It writes the argument once, so
  x*d* stays linear in *d*; the copies Shape P writes compound only through non-value arms.

### Shape L: a lowering rule in `expr-app`

`expr-app` lowers a let head by lowering the binding and then the application in its body, and a case
head by a branch per arm.

- **Costs.** One rule in `lower.chiral` and a second in the closure pass, which sees the head first.
  Neither seat is re-checked.
- **Forbids.** Nothing, but it puts one law in two passes beside the normaliser that already states it
  (`LE57.md:185-186`).

The tree half-settles the shape: R2 and R3 are written, and the normaliser's stated invariant covers
them. The open choice is the treatment of a non-variable argument, and the source's order decides it
against Shape B.

## 5. The call

**Shape P, folded into `E323`.**

- **Why Shape P.** It is `E323`'s own R2 and R3 with the restriction lifted. The restriction guards
  nothing: the shift is total, the order is kept, and the re-check judges the output. It runs at the
  seat that already holds the normaliser, before every pass that reads a head.
- **Against the others.** Shape B reverses the source's order (e2c). Shape L splits one law across two
  unchecked seats. Shape D bounds the code size Shape P compounds (x*d*), at value arms only (hb), with
  two quantities nobody has measured; whether Shape P alone ships with its exponential bound stated,
  or with Shape D at value arms, is decision 4, open.
- **Linear Core.** It validates the same let-app conversion by the same re-typing stance (`FD-200`).

**Fold, not a new element, and into `E323`, not `E400`.**

- **Why `E323`.** The edits are four, all inside the `eta-def.chiral` that E323's SPEC step 1 carries,
  to rules E323 names. `E323` is unbuilt. The order settles every shape choice but decision 4's, which
picks between two forms inside the same rules and leaves the seat where it is.
- **Why not `E400`.** `E400` is `seal-erase`'s seat and only calls `etd-app`, so it gains the widened
  rules with no line of its own.
- **How it lands.** As with `LE92`, the fold runs as a `revisit` of E323's SPEC against this row
  (verdict AMEND), then the SPEC re-audit, then `E323`'s build as queued. `LE92`'s revisit landed at
  `8fc79ee7`; this one runs once no other stage holds the file (one writer per file).

### Decisions

| # | decision | disposition | basis |
|---|---|---|---|
| 1 | the seat | RESOLVED: `E323`'s `etd-app`, R2, R3 and R4, reached from every let or case head | §4; `LE57.md:185-190`; `sbF` |
| 2 | new element or fold | RESOLVED: fold into `E323` by `revisit` AMEND, on the SPEC as `8fc79ee7` left it | four edits inside E323 SPEC step 1's module; `E400` calls the same normaliser |
| 3 | the source's evaluation order | RESOLVED: the head before the argument, a let's value before its body | `interp.chiral:82-86`; o1, o2 on HEAD; e1, e2 under `sbF` |
| 4 | a non-variable argument at a case head | NEEDS-AUTHOR, below. Settled: not bound before the case (Shape B), since that runs it before the scrutinee (e2c) | Shape P copies it into every arm, where R1 binds it, so it runs once and in order (e1, e2, hb), and the code doubles per case head nested in argument position (x*d*). Binding it once after the scrutinee keeps the order only at value arms (hb) |
| 5 | an annotation over a let or case at a non-variable spine | RESOLVED: moved into the let body or each arm, shifted, not dropped | k2, c2, cb2 lower; dropping is refused by the re-check (`sbMb`) |
| 6 | E323's rows that read the let-headed refusal | DEFERRED to `E323`'s revisit that carries this fold | Phase 27's breaker `e323_arm_refused` (`g2`) with the rows that read it, R1 to R5 (E323 SPEC `:112`), and its mutants M2 and M5, re-aimed at the arm cause (`:509-516`); Phase 57's R17, R24, R28 on `e323_arm_refused`, `e323_callee_fails`, `e323_chain_blame` (E323 SPEC `:501-520`) lower under this fold (g2 exits 7), so a row asserting their refusal could not fail (`working-discipline.md:97-101`). The revisit re-points each at a cause that still stands after `E323`'s whole amended build, chosen from LE-33's census (`records/lowering-and-emit.md:304`) and naming the row that retires it, or retires the row with its reason, as `E395`'s ledger row does for its own (`ledger.md:648`) |
| 7 | the re-check set | RESOLVED: every global holding a let- or case-headed application joins `etd-changed` | E323 SPEC `:675-677`: every global the pass changes is re-checked |
| 8 | the evaluation order stated nowhere in doctrine | DEFERRED to the orchestrating session as residue | §2: only the interpreter and the compiled code carry it |

**Decision 4, NEEDS-AUTHOR.** Copying the argument into every case arm keeps the source's order, and
the code doubles for each case head nested in argument position (x1 to x10, 2^*d* copies). The
compiler's own code holds no such site. Binding the argument once after the scrutinee (Shape D) writes
it once, but keeps the order only when every arm is a lambda, a variable, a global or a primitive (hb),
and its two quantities are unmeasured. The question: *does `E323` ship Shape P alone, its code size
bounded by the product of the arm counts of the case heads nested in argument position and stated as a
named limit, or Shape P with Shape D at value arms, which keeps the copies only where an arm runs
something, once Shape D's quantities are measured?* The audit's lean is the second, since the first
leaves an exponential reachable from ordinary nested calls.

### Order against the siblings

- **`E384` (`LE79`)**: independent. Its strips read an annotated atom head, never a let or a case.
- **`E400` (`LE91`)**: gains the widened R2 and R3 through `etd-app` with no change. Its r5, a further
  argument pushed into a let, no longer depends on that argument being a variable.
- **`E390` (`LE81`)**: independent. Its over-application split let-binds non-atom arguments in source
  order at a dispatcher, after this pass.
- **`E395` (`LE83`)**: its re-pointing of Phase 57 rows to a standing cause is the same exercise
  decision 6 asks of E323's revisit. The two touch disjoint rows.

## 6. The mint packet

- **Elements:** none. The row folds into `E323` (`lowering-and-emit/LE57`), beside `LE92`. The roster
  row's element field reads `E323` and its state follows `E323`'s.
- **Mode:** `revisit` of `docs/elements/specs/E323-every-def-lowers-at-types-SPEC.md` against
  `lowering-and-emit/LE93`, verdict AMEND, once no other stage holds that file, then the SPEC re-audit. Not
  `direct`, since `E323` has a SPEC.
- **Band:** none drawn.
- **What the amendment writes into `E323`'s SPEC.**
  - The header: R2 and R3 at any argument, the head evaluated first; an annotation over a let or case
    moved inward; R2 and R3 reached from every let or case head. The non-goal at `:72-74`, the
    surviving-refusals account at `:118-121` and the residue at `:637-639` are removed or re-read.
  - Step 1: the four edits of Shape P (`src/eta-def.F.chiral` against `src/eta-def.E.chiral` in the
    archive).
  - Step 2, Phase 123:
    - R32 `ann-let` (k1) and R33 `ann-let-bare` (k2) flip from refused to exit 7. k1's ELF is equal to
      the control s1's.
    - New rows: ku, kv, kn, m1, c1 (ELF equal to s2's), c2, cu, cv, cd, cb, cb2, lc and ln1 (ELF equal to
      ln2's), each exit 7. e1, e2, el and hb exit 3, the order rows. x8 and x10, the size rows,
      pinned at the bound decision 4 settles.
    - Mutants: Ma, R3 left variable-only, reddens cu and cb. Mb, the annotation over a let dropped
      rather than moved, reddens R33 by the re-check, `cannot infer an un-annotated lambda`; this is
      today's M14, re-read. Mc, `etd-rw-spine` not handing a bare let or case head, reddens ku, kv, kn,
      cu, cv, cd, cb and lc. Md, `etd-head-lam?` lambda-only beside Mb's edit, leaves k2 refused at
      lowering and not by the re-check, the falsifier of decision 7.
    - Ma and Mb are measured here. Mc and Md are expected and pinned from the built mutant, as every
      pin in that SPEC is.
  - Step 3: decision 6's re-pointing of Phase 27 R1 to R5 with mutants M2 and M5, and Phase 57 R17,
    R24, R28. `g2`, `g1` and `g3`
    stay as admission rows at their values. `g2` exits 7 here, and `g1` and `g3` are re-measured.
  - The catalog and ledger rows of `E323` (`LE57.md:425`, `ledger.md:576`) read *"an application moves
    through a let or into case arms at any argument, the head first, an annotation over either moved
    inward"* in place of *"when every argument is a variable"*.
- **Size:** in `lib/`, about 10 lines in the new `eta-def.chiral`: R2 and R3 lose 4 lines, R4 gains 2,
  `etd-arms-ann` 3, `etd-rw-spine` 2 and `etd-head-lam?` 2 (the archive's `sbF` against `sbE`). Gate
  about 80 lines: thirteen fixtures, four order rows, two size rows and two controls of 3 to 5 lines
  with their rows, and four mutants. Shape D at value arms, if decision 4 takes it, adds its own lines
  and rows, unmeasured here. Step 3's re-pointing is sized by the revisit. Basis: the scratch modules and the
  probes, which fix every fixture's text and value.
- **Blocking condition:** `E323`'s own (`E328`, then `E316`).
- **Related:** [[arcs/parts/lowering-and-emit-LE57]], [[arcs/parts/lowering-and-emit-LE91]],
  [[arcs/parts/lowering-and-emit-LE92]], [[banks/erasure]], `FD-200`.
- **Residue for the orchestrating session.**
  - Decision 4 is open (§5): the fold's revisit of `E323` waits on it, and Shape D's two quantities are
    measured before it if the answer takes Shape D.
  - The source's evaluation order is carried by `lib/evidence/interp.chiral:82-86`, an instrument with
    zero importers, and by the compiled code. No definition or decision states it. A shard in
    [[banks/erasure]] or a line in a definition is owed, since this fold rests on it.
  - The OCaml and MLton claims in Prior art are unpinned, owed to a `research` run.
  - Decision 6 leaves E323's revisit to choose standing causes for five Phase 27 rows and three Phase 57
    rows. Under the 2026-11-22 direction every such cause is itself debt, so each re-pointing moves
    again at the build that retires its cause.
