---
row: checker-core/CK38
arc: checker-core
title: a guard under `and` narrows each conjunct: `(and (<i 0 n) (<i n 4096))` true proves both bounds, where today only nested guards do. Measured by probe P7 (`docs/arcs/parts/memory-discipline-M4.md` §10) and by §8's G5 (`:369`)
kind: law
origin: new
req: 3
status: draft
updated: 2026-11-09
---

# checker-core/CK38: a guard under `and` narrows each conjunct

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** a `case` whose scrutinee is a boolean built from comparisons by a
  connective proves, in each branch the connective decides, every fact the
  nested guards would prove there. `(case (and (<=i 0 k) (<i k 4096)) (true (need k)) …)`
  checks where `need` asks `(refine I64 (>= 0) (< 4096))`, and the false branch
  of `or` and either branch of `not` read the same way.
- **Serves:** requirement 3 of [[arcs/checker-core-arc]], the row's own `req`
  cell (`docs/arcs/checker-core-arc.md:656`): the refinement rule refuses a
  program whose guard proves the bound, the refusal-set defect requirement 3
  names, here on the side of refusing too much.
- **Goal:** [[goals/self-hosting]], condition 5, through the arc.

## 2. What the tree holds

Measured 2026-11-09 at `190e1bfe`, every probe through `tools/contain/contain.sh -m 1024 -t 60`
against `bin/chirality check`, each probe root importing `prelude/prelude`. Probe sources
sit in the session scratchpad and are restated in §6's gate.

- **Bank:** [[banks/verification]] carries the refinement layer; no bank names
  occurrence typing or narrowing as its own concept. The shards are two, both
  below, and the arc's census has them (`docs/arcs/checker-core-arc.md:88`).

| what exists | where | rung | reached by |
|---|---|---|---|
| the live narrow hook: on a `true`/`false` branch whose scrutinee is `t-app (t-app (t-prim op) a0) a1` with `op` one of `<i`, `<=i`, `=i`, both operands a literal or a bare variable, tighten the variable's `v-refine` in the branch context | `narrow-branch` `lib/typing/kernel.chiral:1820-1832`, `narrow-2` `:1815-1819`, `narrow-side` `:1806-1814`, `is-cmp-op` `:1762`, `oper-of` `:1764-1768` | IMPLEMENTED | `proc-branch2` `:1560-1562`, every `case` arm, in infer and check mode |
| narrowing composes by nesting: `narrow-side` reads the variable's current type through `ctx-ty` (`:1809`), so an inner guard adds atoms to the outer guard's | `:1809-1813` | IMPLEMENTED | probe `nest`: nested `(<=i 0 k)` true, `(<i k 4096)` true, then `(need k)`: OK |
| a symbolic bound keyed by the other operand's level | `apply-ops` `:1797-1805` | IMPLEMENTED | probe `sym`: nested guards to `(need2 n k)` at `(refine I64 (>= 0) (< n))`: OK |
| the stand-in atom layer, `Guard`/`Atom`/`narrow`, whose comment calls "the comparison-spine unwinder" a follow-on | `lib/typing/refine.chiral:134-138`, `:163-169` | SEEDED | nothing; `checker-core/CK11` records it observed by nothing |
| `and`, `or`, `not` are prelude functions, `if` too, each a `case` on its first Bool argument | `lib/prelude/prelude.chiral:166-177` | IMPLEMENTED | every caller; `docs/arcs/parts/checker-core-CK44.md:45-49` measured no elaborator or lowering arm for them |
| a global's body is in the signature at check time: `load-def` adds the body before it checks the next def | `lib/module/loader.chiral:392-404`, `sig-add-global` `:79-80`, `sig-global-body` `lib/typing/kernel.chiral:400-401` | IMPLEMENTED | nothing in narrowing |
| the core term a guard is: `t-app`, `t-global`, `t-case` with `KArm (cn nvars body)`, `t-con` | `lib/surface/syntax.chiral:21-40` | IMPLEMENTED | the kernel |

The row's defect, reproduced. `need` is `(-> (refine I64 (>= 0) (< 4096)) I64)`.

| probe | guard | at HEAD |
|---|---|---|
| `and` (P7, `docs/arcs/parts/memory-discipline-M4.md:577`) | `(case (and (<=i 0 k) (<i k 4096)) (true (need k)) (false 0))` | `cannot prove refinement` |
| `andrev` | the same, arms swapped | `cannot prove refinement` |
| `or` | `(case (or (<i k 0) (<=i 4096 k)) (true 0) (false (need k)))` | `cannot prove refinement` |
| `orn` | the same as two nested guards, both false | OK |
| `not` | `(case (not (<i k 0)) (true (case (<i k 4096) (true (need k)) …)) …)` | `cannot prove refinement` |
| `cc` | the conjunction written inline: `(case (case (<=i 0 k) (true (<i k 4096)) (false false)) (true (need k)) …)` | `cannot prove refinement` |
| `if1` | `(if I64 (<=i 0 k) (case (<i k 4096) (true (need k)) (false 0)) 0)` | `cannot prove refinement` |

`narrow-branch` reads the scrutinee's head and returns the context unchanged for
anything but a primitive comparison (`:1824-1832`), so `(and …)`, a `t-app` spine
over `t-global "and"`, falls to `(_ c)` at `:1830`.

**Narrowing exposes PRB-48.** `j1`, `(let (r (case (<=i 0 k) (true k) (false m))) r)`,
is refused at HEAD (`cannot prove refinement`): the inferred case takes its
first arm's narrowed type and the plain `m` fails it. `j2`, the same under
`(and (<=i 0 k) (<i k 9))`, checks today only because `and` narrows nothing.
`E307` (`docs/elements/catalog.md`, `checker-core/CK48`) is the join that
admits `j1`; its SPEC edits `proc-branch2`'s checked arm
(`docs/elements/specs/E307-inferred-case-takes-join-arms-SPEC.md:70`).

**The census.** A parse of every `.chiral`, `.prog` and `.port` under `lib/` and
`prog/` (comments and strings removed), counting a `case` whose scrutinee is
`(and C1 C2)` or `(or C1 C2)` with both `C` two-operand comparisons, and a
comparison `case` directly in an arm of another on a shared variable:

| shape | count | relies on narrowing today |
|---|---|---|
| `(case (and C1 C2) …)` | 62 in 29 files, 31 with a shared variable. The audit's recount over the same files reads 60 in 29 with any operand, and 44 in 22 with every operand a literal or a bare name | none: all check today. The 44 gain a fact from each conjunct in their true branches; a conjunct with a computed operand gains nothing (`oper-of` `lib/typing/kernel.chiral:1764-1768`), so the rest gain at most one. None is refused once `E307` stands |
| `(case (or C1 C2) …)` | 35, 18 with a shared variable. Recount: 35 in 19 files with any operand, 19 in 10 with atom operands | none, the same, false branches |
| nested comparison guards giving a lower and an upper bound on one variable | 20 paths in 12 files | one carries a refined seat: `bbuf-fill-from` (`lib/memory/buf.chiral:79-88`) nests `(<i i 0)` false inside-out to `(<i i n)` true to reach `bbuf-put`'s index `(refine I64 (>= 0) (< n))` (`:60`). The other 19 clamp a value (`lib/protocol/vt-parser.chiral:321-322`) or order two values; no refined seat sits under them |

So the tree holds one caller written around the gap, and the memory arc's G5
(`docs/arcs/parts/memory-discipline-M4.md:369`) is the use that asks for the
flat form. The scan sees only a comparison case directly in an arm and a
two-comparison connective; a guard bound by `let` or built from a helper is
outside it.

**Prior art.** No `FD` row in `records/findings.md` pins occurrence typing; a
grep for `occurrence typing`, `Typed Racket`, `Tobin-Hochstadt`, `andalso` and
`Liquid Haskell` over it finds only FD-82 and FD-164, neither on narrowing.
Owed research, unpinned: how Typed Racket propagates a proposition through
`and` (a macro over `if`), how TypeScript narrows on `&&`/`||`, and whether
either narrows a disjunction's false side by intersection. The call in §5
does not rest on it.

## 3. The delta

1. `narrow-branch` learns from one comparison. A connective over comparisons,
   a prelude function call, teaches nothing in either branch.
2. The connectives are functions in the prelude. A narrowing that knows them
   must know what they compute; the kernel holds their bodies in the
   signature (`lib/module/loader.chiral:401`) and reads none.
3. Narrowing more sites makes PRB-48 reachable at those sites; `E307` closes
   it, and this row lands after `E307`.

What the delta does not take. The true branch of `or` and the false branch of
`and` each mean one of two things; the constraint domain is an interval with
point holes (`lib/typing/refine.chiral:13-18`) and cannot hold `k < 0 or k > 9`,
so those branches learn nothing. Narrowing inside the guard, the second
conjunct read under the first, is unsound for the prelude's `and`, which
evaluates both arguments (`lib/prelude/prelude.chiral:169-170`): `(and (<=i 0 k) (need-b k))`
calls `need-b` with a negative `k`. The same holds for `if`'s arms, so `if1`
stays refused, and that refusal is right.

**Verdict:** a real delta, one function's reach in `lib/typing/kernel.chiral`.

## 4. The shapes

### Shape A: the names

`narrow-branch` matches `t-global "and"`, `"or"`, `"not"` applied to the right
count of arguments and recurses on the conjuncts.

- **Costs:** about 15 lines; no signature argument.
- **Forbids:** nothing it should. It trusts a name. The signature resolves a
  name to the newest def (`sig-add-global` conses at `lib/module/loader.chiral:80`),
  and a program that defines its own `and` over the prelude's passes the kernel:
  probe `shadow`, `(def and (-> Bool Bool Bool) (lam (x y) true))` after
  importing the prelude, fails only at the link, as `duplicate label (an object
  def collides with the linked runtime): and`. A module checked without a link,
  or one whose own Bool connective is named `and`, would narrow by a meaning
  its definition does not have.

### Shape B: the definition read

`narrow-branch` gains `sig` and becomes `narrow-guard`, one recursion over the
scrutinee term with three arms:

| scrutinee | reading |
|---|---|
| a primitive comparison | today's `narrow-2`, unchanged |
| a spine `(g a1 … an)` over `t-global g` whose body is exactly `n` lambdas around a `t-case` on one parameter, no default, every arm a Bool constructor with no fields whose result is a parameter or a Bool literal | the case below, with each parameter read as its argument term |
| an inline `t-case` meeting the same arm condition, results any term | the case below |

The case rule, for branch `cn`: an arm whose result is the Bool literal opposite
to `cn` cannot have produced it. If exactly one arm survives, its constructor
is what the case's scrutinee was, so recurse on that scrutinee under that
constructor; and if the arm's result is a term (a parameter's argument, or an
inline arm's body), recurse on it under `cn`. If two arms survive, learn
nothing. Each recursion is on a strict subterm of the guard, since a body's
results are parameters or literals, so it terminates without fuel.

**Each argument is read at most once.** A surviving arm whose result is the
same parameter its case scrutinizes, `(lam (x) (case x (true x) (false false)))`,
would send two recursions into one argument, and a guard nesting that
connective `d` deep would cost `2^d` reads: the checker-bomb class of
[[banks/attack-position]] Shard 8 (`docs/banks/attack-position.md:162`). The
rule recurses once there. The two readings name one fact when the arm's
constructor is the branch's, and when it is the other the branch is dead and
either reading is vacuous. Distinct parameters bind distinct argument
positions and an inline case's scrutinee and arm body are disjoint, so the
work is linear in the guard's size, plus one `sig-global-body` lookup per
spine (`lib/typing/kernel.chiral:400-401`), the same lookup the spine's
inference already pays for its type.

**Which body is read.** The body bound to the name when the use is checked,
the newest `sig-add-global` entry (`lib/module/loader.chiral:79-80`). Three
cases read nothing and narrow nothing:

| head | why nothing |
|---|---|
| a forward-declared global between its `declare` and its `def` | its stored body is the placeholder `(t-type 0)` (`lib/module/loader.chiral:415-428`), no lambda |
| a connective bound to a variable, `(let (f and) (case (f a b) …))`, or a partial application bound by `let` | the head is a `t-var`, outside the spine arm |
| a body whose arm result is a call, a recursive or effectful connective | outside the arm condition |

The body that runs is the one read, because `bin/chirality check` links: probe
`dup`, a def `myand` with the prelude `and`'s body, a use, then a second
`myand` whose body is `true`, is refused as `duplicate label (an object def
collides with the linked runtime): myand`, the refusal at
`lib/lowering/compile-emit.chiral:391-392`. So a program with two bodies under
one name never checks, and the earlier use narrowed by the first body is never
run against the second. The kernel itself admits the redefinition; a refusal
there is `records/author-calls.md:740`'s open question and PRB-196's route,
outside this row.

The prelude's bodies give: `and` true, one arm (`true`, result `y`): both
conjuncts true. `or` false, one arm (`false`, result `y`): both false. `not`
either branch: its one arm, the operand at the opposite constructor. `and`
false and `or` true: two arms, nothing. A user's `(lam (x y) true)` named `and`:
a body with no case, nothing. Nesting, `(and C1 (and C2 C3))`, recurses.

- **Costs:** about 40 lines in `lib/typing/kernel.chiral`; `narrow-branch`'s
  arity grows by `sig`, one call site (`proc-branch2`, `:1562`); a signature
  lookup per Bool `case` whose scrutinee is a global spine.
- **Forbids:** a fact the definition does not compute. The case `cc` is
  admitted by the same rule with no global in it.

### Shape C: special forms

The surface turns `(and a b)` into `(case a (true b) (false false))`, and
narrowing reads case-of-case.

- **Costs:** every `and` and `or` in the tree changes from strict to
  short-circuit, a different program: `checker-core/CK44` keeps the prelude's
  strict `and` and rewrites only the eighteen kernel sites where order matters
  (`docs/arcs/parts/checker-core-CK44.md:45-49`, `docs/elements/catalog.md`
  `E287`). Narrowing still needs Shape B's case rule for the result.
- **Forbids:** a user `and` with another meaning, by reserving the name.

## 5. The call

**Shape B.** RESOLVED on requirement 3 and on what the tree measures: Shape A
admits a fact from a name the signature can bind to another body (probe
`shadow`), and Shape C changes the meaning of 97 connective guards to obtain a
rule Shape B gives without changing any. Shape B derives each fact from the
body the kernel already holds.

| decision | disposition |
|---|---|
| the false branch of `or`, either branch of `not` | RESOLVED: the same rule gives them (§4 Shape B) |
| the true branch of `or`, the false branch of `and` | RESOLVED: nothing learned. The domain holds no disjunction (`lib/typing/refine.chiral:13-18`); a hull of the two would be sound and is top for the census's shapes |
| narrowing the second conjunct under the first | RESOLVED: no. The prelude's `and` is strict (`lib/prelude/prelude.chiral:169-170`) |
| a conjunct whose operand is a computed term, `(<i (+ k 1) n)` | RESOLVED: nothing, as today (`oper-of` `:1764-1768` gives `o-nope`) |
| an arm with fields, or a default, in a body or inline case | RESOLVED: not read. A field arm shifts the context the arm's result lives in |
| PRB-48 at newly narrowed sites (`j2`) | DEFERRED to `E307`, which lands first in the kernel order |

**Composition with `E287`.** `E287` rewrites eighteen comparison sites in
`conv-struct`, `conv-neut`, `vent-eq`, `conv-spine`, `subtype`, `regions-held`,
`ents-hold-st` and two in `lib/typing/effect-row.chiral` from the prelude's
strict `and` to nested `case` (`docs/elements/catalog.md` `E287`). It edits the
kernel's own code; user `and` stays the prelude function, which is what this
row reads. None of its sites is in `narrow-branch` or `proc-branch2`. This
row's new tests are first-order term matches and follow `E287`'s rule: no
strict `and` with a costly right side.

**Kernel order.** The SPEC builds after `E278`/`E279`, `E308`, `E286`, `E307`,
`E291`, `E289`, `E290`, `E287`, re-taking each target by text:

| element | what this row re-takes |
|---|---|
| `E278`, `E279` | none: narrowing reads terms, and a dropped seat operand is a seat matter |
| `E308` | none: a closed arithmetic operand still reads `o-nope` here; `vapp` folding is evaluation |
| `E286` | its MT2 mutant quotes `(narrow-branch c scrut …)` inside `proc-branch2` (`docs/elements/specs/E286-refined-want-pushed-through-case-SPEC.md:399`); `sig` joins that call, so MT2's text is re-taken |
| `E307` | its widen sits in `proc-branch2`'s checked arm (`docs/elements/specs/E307-inferred-case-takes-join-arms-SPEC.md:70`); this row edits only the `narrow-branch` call on the `let` line, so both compose by text. `j1` must check before this row lands |
| `E291`, `E289`, `E290` | none: constructor arity, refusal read-back, slot refusals |
| `E287` | none beyond line numbers |

## 6. The mint packet

- **Elements:** one. The recognizer, the case rule and the arity change to
  `narrow-branch` constrain each other: the rule without the definition read
  is Shape A, and the read without the one-surviving-arm test is unsound.
- **Not `direct`.** Three shapes differ and the tree chose none.
- **Band:** `UNASSIGNED`. The arc reserves no block (`docs/arcs/checker-core-arc.md:25-31`).
- **Gate,** for the SPEC to fix: accept rows A1 `and`, A2 `andrev`, A3 `or`,
  A4 `not`, A5 `cc`, A6 `(and (<=i 0 k) (and (<i k 4096) (<i 0 m)))`, A7 a
  symbolic bound `(and (<=i 0 k) (<i k n))` to `need2`, A8 a user `myand` with
  the prelude's body, A9 an asymmetric connective `imp`, `(lam (x y) (case x (true y) (false true)))`,
  whose false branch gives `(<=i 0 k)` true and `(<i k 4096)` false and reaches
  a seat refined `(>= 4096)`, A10 `not`'s false branch, `(case (not (<i k 4096)) (true 0) (false …))`
  reaching a seat refined `(>= 4096)`; refuse rows R1 `and`'s false branch calling `need`, R2
  `or`'s true branch calling `need`, R3 a user Bool function whose body is
  `true` used as the connective, R4 `if1`, R5 an inline case with a default,
  R6 `imp`'s false branch calling a seat refined `(< 0)`, which the reversed
  reading would prove; bound row B1 a guard nesting `(lam (x) (case x (true x) (false false)))`
  40 deep checks under `tools/contain/contain.sh -m 1024 -t 60`;
  non-regression N1 `j2` checks (after `E307`), N2 `nest` and `orn` check, N3
  the compiler and every suite root check as before, which carries the
  census's 97 connective guards.
  Mutants: the spine arm returning `c` reddens A1 to A10; counting every arm as
  surviving reddens A1; ignoring which arm survived (narrowing by every arm's
  constructor) admits R1; reading the parameters in reverse admits R6 and
  reddens A9; a surviving arm with a literal result skipping its scrutinee
  reddens A4 and A10; recursing twice into a self-result argument exceeds
  B1's cap.
- **Catalog row:**
  `| E<NN> | **A guard built by a connective narrows by what the connective computes**: narrow-branch in lib/typing/kernel.chiral takes sig and reads a Bool case scrutinee that is a global spine whose body is lambdas around a case on one parameter (Bool arms, no fields, no default, results a parameter or a Bool literal), or an inline case meeting the same arm condition; an arm whose literal result is the other constructor cannot have produced the branch, and when one arm survives its scrutinee is narrowed at its constructor and its result at the branch, recursively, each argument read at most once; two survivors teach nothing. The prelude's and narrows both conjuncts when true, and or narrows both disjuncts when false | law | occurrence typing through connectives: Typed Racket's propositions through and (a macro over if), TypeScript's narrowing on && and ||; research owed, unpinned | internal | a guard under and narrowed nothing, so (and (<=i 0 k) (<i k 4096)) true could not reach a seat refined to [0, 4096) and callers nested two guards instead (probe P7, docs/arcs/parts/memory-discipline-M4.md §10; lib/memory/buf.chiral:79-88) | SH |`
- **Ledger row:**
  `| E<NN> | kernel | design | A guard built by a connective narrows by what the connective computes: narrow-branch takes sig and reads a global's body or an inline case by the one-surviving-arm rule. Check: admits A1 to A10, refuses R1 to R6, B1 a 40-deep guard under the 1024 MB cap, N1 j2 after E307 | checker-core/CK38 | SH |`
- **Size:** one compiler file, `lib/typing/kernel.chiral`: the body recognizer
  (about 14 lines), `narrow-guard`'s three arms and the case rule (about 20),
  declarations and the `proc-branch2` call (about 4). One gate script and about
  19 sample roots under `tools/test/samples/`, about 80 lines, and one
  `run_phase` line in `tools/test/run-tests.sh`. The basis is `narrow-2` and
  `narrow-branch` at 18 lines (`:1815-1832`) for one comparison form.
- **Follow-on:** `lib/memory/buf.chiral:79-88` can flatten to one `and` once
  built; that is a build-time edit for the memory lane and mints nothing.
