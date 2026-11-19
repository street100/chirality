---
row: enforcement/N76
arc: enforcement
title: the guard primitive, one form every run-time safety check is written in, typed once, discharged where proven, failing through one routine or into a written fallback
kind: primitive
origin: new
req: 1
status: blocked
updated: 2026-11-19
---

# enforcement/N76: the guard primitive

> One roster row worked up by the `element-design` run, before any element
> number exists. Measured at `9ce817d1`, 2026-11-19; `lib/` is unchanged
> from `4c7421e8` and clean in the working tree. Five probes, each one
> `bin/chirality check` under `tools/contain/contain.sh -m 1024 -t 300`, no
> generation and no suite. The roster row's `state` was left at `open`: the
> run was barred from touching any file but this one, so `pack.py --start` was
> not run and the flip to `designed` is the orchestrator's.

⚑ 2026-11-19, design audit: the roster row now reads `designed`, the flip made after this run. Its two questions are registered as `records/author-calls.md:809` (Q1) and `:810` (Q2), both `unreviewed`; the design stays blocked on them.

## 1. The obligation

What must become true: a run-time safety check is written in one form. The
form holds a decidable predicate, the guarded body, and what happens when the
predicate is false. The kernel types the body with the predicate as a
hypothesis, so the guarded operation's precondition holds there by
construction. Soundness is stated once over the form and every use inherits
it. Where the compiler proves the predicate, the check emits nothing. A
failure ends through the one fail routine of its alarm class, or, where the
program asked for it, runs a safe handling the program wrote.

The author's direction, `records/author-calls.md:762`, 2026-11-17, verbatim:
*"safety features need to be planned as primitives too these these traps need
to be easy to produce and be proved in one place, and also have the ability to
provide safe handlings for failure scenarios"*. Its subject is the traps the
ruling at the same line rests on: the run-time check that traps through the
bounds class's one fail routine, sits in a census residue with reason and
owner, and is discharged at compile time where proven.

It serves requirement 1 of [[arcs/enforcement-arc]] (the row's `req` cell):
a capability at ENFORCED or its ledger row saying why. The bounds class reads
as two properties (`records/author-calls.md:96`). *No access leaves its
buffer* is ENFORCED once every access path traps under a gate with a run
mutant; the guard is the one form those traps take, and `enforcement/N77` is
the census that makes "every" checkable.

## 2. What the tree holds

### The banks

- [[banks/effect-and-alarm]] Shard 3, the alarm as a typed effect: unbuilt,
  hard-gated on E39's row (`docs/banks/effect-and-alarm.md:154-172`). Shard 4,
  the counter-effect set: only `halt` exists, a bare extern
  `(extern halt (-> (0 A (type 0)) (=> Str A)))` at `lib/ports/process.port:14`
  (`effect-and-alarm.md:174-193`). Shard 5, recoverable or fatal by which
  `KontMsg` arms a handler is offered: design, rides E39 (`:195-211`;
  `docs/definitions/error-and-alarm.md:57-62`). Shard 6, partiality sits in
  the totality modality beside the row, unenforced (`:212-220`).
- [[banks/text]] and [[banks/memory]] carry the bounds floor and
  `mem-put-checked`'s refined signature, which [[arcs/enforcement-arc]] row
  `N18` cites. No bank names a guard, a check form or a fail routine as a
  concept. This design reads the guard as a sum of shards already in the
  tree, listed below, and builds no bank.

⚑ 2026-11-19, design audit: Shard 3's gate is the bank's statement (`effect-and-alarm.md:167`, "Hard-gated on E39"). The ledger now reads `E39` `built` (first build, `docs/elements/ledger.md:116`) and `E26` `built`, qualified partial (`:114`), so the bank's gate is stale; the alarm as a row entry is still unbuilt, which is what Q1 turns on.

### The typing rule exists for comparisons (measured)

The kernel narrows a context under a case on a comparison:
`narrow-branch` (`lib/typing/kernel.chiral:1987-1999`) reads a scrutinee
`(<i a b)`, `(<=i a b)` or `(=i a b)` (`is-cmp-op`, `:1929`) and refines each
`I64` operand in the `true` or `false` arm (`narrow-2`, `:1982-1986`). The
constraint language has `entails` and `is-empty` (`lib/typing/refine.chiral:93`,
`:63`); `refine-entails?` is at `kernel.chiral:1874-1875`, `operand-ok?` at
`:1830-1834`. ⚑ The roster row cites `operand-ok?` at `:1390-1394`; the live
line is `:1830`, owed to a doc audit of the arc row.

⚑ 2026-11-19, design audit: the same roster row cites the arena alarm at `mach.chiral:464`, `:488-498`; the live sites are `x-trap` at `:468` and its use at `:500`. Owed to the same doc audit.

Probes, 2026-11-19, with `need` typed `(-> (refine I64 (>= 0) (< 10)) I64)`:

| probe | body | result |
|---|---|---|
| g1 | `(case (<i x 10) (true (case (<=i 0 x) (true (need x)) (false 0))) (false 0))` | `OK` |
| g2 | `(case (<i x 10) (true (need x)) (false 0))` | `load: cannot prove refinement` |
| g3 | g1 with both `false` arms `(halt I64 "...")`, `g` typed `->` | `load: effectful application at a pure seat (use => not ->)` |
| g4 | g3 with `g` typed `=>`, `compile-main` left `->` | the same refusal, one def up |
| g5 | g4 with `compile-main` typed `=>` | `OK` |

⚑ 2026-11-19, design audit: g1, g2 and g3 re-run on the same binary, one contained `bin/chirality check` each, with the results above (g3 needs `(import "ports/process")` for `halt`). A control g0, `(need x)` with no case, is refused `cannot prove refinement`, so g1's `OK` is the narrowing and not a lax check.

So a guard's typing judgment, body checked under the predicate, is built
today for single comparisons over in-scope `I64` variables. A conjunction
narrows only by nesting (g1); narrowing through `and` is `E312`
(`docs/elements/ledger.md`, `design`). A bound over `str-len s` cannot be
stated: `operand-ok?` admits a literal or a bare variable, and `N22` owns the
operand form. And the one alarm the tree has, `halt`, turns every def on the
path to `main` effectful under the coarse `=>` bit (g3 to g5).

### The fail endings (three today)

| ending | site | status |
|---|---|---|
| `wrap-halt-t`, writes the message, exits | `lib/lowering/tal/sys-linkage.chiral:72-78` | `1` (`:76`) |
| `nb-arena-fail-t`, exits with its argument | `lib/lowering/tal/sys.chiral:118-123` | the caller's code: `1`, `2`, `-22` |
| inline `ud2` | `lib/lowering/x64/mach.chiral:468`, `:266` | SIGILL, 132 (`docs/definitions/bug-classes.md:86`) |

`docs/decisions/decision-bounds-trap-form.md` settled the bounds class's ending
(`records/author-calls.md:741`, dissolved to (a)): a guard jumps out of line to
the one fail routine `E176` builds, which writes one stderr line naming the
operation and the failed bound and exits under the class's own status, the
operation's name an argument. `E176` is at `design`
(`docs/elements/ledger.md`), so the routine is unbuilt. `diagnostics/L9`
(one declared sum of alarm classes, a status per class) and
`lowering-and-emit/LE49` (a guard lowers to a compare and an out-of-line jump;
a discharged guard emits nothing) are open rows, both written against this one.

### The hand-written checks (the census N77 will own, measured now)

Every site below decides a predicate at run time and ends the process, or
returns a refusal, on its failure.

| level | sites | where | class |
|---|---|---|---|
| x64 emitted | 3 | arena alarm in `x-alo` `mach.chiral:500`; arena alarm on the byte-allocation path `:685`; zero divisor `x-trap-if-zero` `:294`, shared by `op-div` and `op-mod` (`:374`, `:376`) | capacity, division |
| TAL, predicate guards | 6 | `nb-arena-commit` ceiling `sys.chiral:140`; `nb-pool-create` size ≤ 0 `:1429`; `nb-pool-write` two bounds `:1490`, `:1497`; `nb-pool-read` two bounds `:1512` | capacity, bounds |
| TAL, crossing result < 0 | 4 | `nb-arena-commit` mprotect `:152`; `nb-pool-create` memfd, ftruncate, mmap `:1438`, `:1445`, `:1456` | crossing refused |
| TAL, child setup | 12 | `nb-spawn-in-pty` and kin `sys.chiral:879`, `:884`, `:889`, `:895`, `:901`, `:907`, `:912`; `nb-cmd-child` `:2752`, `:2803`, `:2815`, `:2843`, `:2855` | ends a forked child |
| TAL, clamp | 1 | `nb-bslice`'s inverted range returns empty `lib/lowering/tal/bytes.chiral:149-151`; `E176` makes it a trap | bounds |
| TAL, value refusal | 1 | `nb-sys-send-fd` empty payload returns −22 `sys.chiral:413-416` | a value, no trap |
| source, `lib/` `halt` | 6 | capacity `lib/memory/mem-region.chiral:44`; compiler invariants `lib/lowering/mach/asm-reloc.chiral:88`, `:96`, `lib/lowering/mach/emit-core.chiral:388`, `:497`, `:498` | capacity, invariant |
| source, `prog/demo` `halt` | 34 | six demo files (wl-client 19, node-sensor 6, duo 3, tomodachi 3, node-render 2, sensor-core 1) | program error exits |
| primitive call sites, `str-sub`, `bslice` | 433 | `E314`'s census, `records/bounds-census.md:18-27`: C1 80 (structure), C2 327 (path guards, invariants), C3 26 (hand verdicts) | bounds |
| primitive call sites, `bget` | 268 | `(bget ` occurrences outside comments over the tracked `lib/` and `prog/` (225 in `.chiral`, 43 in `.prog`); unclassified, `diagnostics/L7` | bounds |

So 32 hand-written checks sit in emitted code and `lib/` (3 + 6 + 4 + 12 + 1
+ 6), plus one value refusal, 34 demo exits and 701 primitive call sites
whose check lives, or will live, inside three primitives.

⚑ 2026-11-19, design audit: recounted. The 32 reproduce site by site (10 `nb-arena-fail` calls in `sys.chiral`, two of them on `:1512`; 12 child exits; 6 `lib/` `halt`; 3 x64 traps), and the 34 demo exits reproduce. The `bget` figure was 230, the count of lines matching `(bget ` in tracked `lib/` and `prog/`, four of them comments; call sites are occurrences, 268, so the primitive total is 433 + 268 = 701, not 663. The 433 is `E314`'s tool over its own tree (`cff2cee5`), not re-derived here. Two consumers are
specced as their own externs with their own lowering chains: `E252`'s
`range-guard` (`docs/elements/ledger.md:505`: an `n-rguard` NInstr,
`ti-rguard`, a Mach field and an x64 four-compare chain) and `E250`'s load
guard, both waiting on `E176`'s routine
(`docs/decisions/decision-bounds-trap-form.md:141-149`).

### The rulings that bound the shape

- `:96`: two properties; a halting check enforces *no access leaves its
  buffer*; the compile-time refusal is cell J, owed to `N18`/`N22`.
- `:741`: one out-of-line fail routine per class; inline `ud2` eliminated.
- `:758`: no unbounded mark; fuel is a bound form (`N74`), and `:762` calls
  fuel "the same construct for steps".
- `:762`: unprovable means run-time check, census residue with reason and
  owner, discharge where proven, nothing refused outright.
- `:796`, `unreviewed`: for an unproven `str-sub`, `bslice` or `bget` call,
  refuse (a), residue (b), or residue then refuse at zero (c); recommended (b).
- `docs/decisions/decision-census-gates.md:32-46`: every site fixed or listed
  with `file:line`, reason and owning row; the gate blocks an unlisted site, a
  stale entry, an entry with no reason or owner.

### Prior art, pinned

- FD-63 (`records/findings.md:1995`): every surveyed source counts a halting
  bounds check as enforcing memory safety; SPARK credits the run-time check
  with the outcome and the proof (GNATprove, "absence of run-time errors")
  with keeping it once the check is removed (SPARKUSAGE:344-348). That is
  this form's discharge model: the check is the enforcement, the proof
  removes the check.
- FD-137 (`:4473`): Go and Rust call one out-of-line runtime routine the
  compiler targets at a bounds failure, naming the failure; Go's amd64
  `panicBounds` reads the site from a table at the return address.
- FD-26 (`:359`): the systems nearest this tree put the length on the value
  and let a refinement name the preceding binder (`N22`'s route).
- FD-17 (`:172`): published discharges charge at a site written into the
  artifact.
- Queries run over `records/findings.md` with no match:
  `slice::get|get_unchecked|checked_|exception handler|when Constraint`. **No
  pinned source covers the recoverable half**: a check whose failure a
  program handles (Ada's handlers for `Constraint_Error`, Rust's checked
  `get` beside the panicking index, an exception effect in a row as Koka
  types it beside panics outside the type as Rust leaves them). Owed as one
  `research` question, below.

## 3. The delta

Subtracting §2, five things are missing.

1. **A form.** The typing judgment exists (g1) and nothing names a check as a
   check. A guard spelled `case` plus `halt` is indistinguishable from any
   other case, so no census can see it and no lowering can treat it.
2. **An alarm a pure def can raise.** `halt` is the only alarm and it costs
   every caller `=>` (g3 to g5). The primitives' own checks (the bounds trap
   inside `str-sub` under `->`) diverge with no type saying so; a source-level
   guard has no equivalent.
3. **A discharge that reports.** The kernel can decide that a guard's false
   arm is unreachable (`is-empty` on the false-narrowed constraint), and
   nothing records that it did, so the lowering cannot drop the check and
   nothing can count kept against discharged.

⚑ 2026-11-19, design audit: narrower than item 3 reads. The kernel applies `is-empty` at one site, `kernel.chiral:1852`, the empty refinement type `E271` refuses; no case arm's narrowed constraint is tested. The decision procedure is built and the per-arm decision is not, so the discharge test itself is part of this delta, as §6's size already counts (the discharge test in the case rule).
4. **The safe handling.** Only `halt` exists. A program cannot say "on this
   check's failure, this value", counted as a handled check.
5. **One statement of soundness**, and the gate rows that falsify it.

The fail routine (`E176`, `L9`), the lowering of a kept guard (`LE49`), the
non-local handler (`EV20`, `EV21`), connective narrowing (`E312`), the operand
forms that let a bound name `str-len s` (`N22`), and moving the 32 sites
(`N77`) are each another row's. The delta is not empty.

## 4. The shapes

### Shape A: a surface form over `case`, with two class-indexed markers

`(guard class P BODY)` and `(guard class P BODY (else V))` elaborate to
`(case P (true BODY) (false (alarm S)))` and
`(case P (true BODY) (false (recover S V)))`. `alarm` and `recover` are two
compiler-known externs: `alarm : (-> (0 A (type 0)) Site A)` diverges through
the class's fail routine; `recover : (-> (0 A (type 0)) Site A A)` returns its
value. `Site` is `L9`'s sum, one arm per class carrying the operation and the
failed bound. The body is typed by the kernel's existing narrowing (g1). The
kernel, at a case one of whose arms is headed by `alarm` or `recover`,
records a verdict for the site: `discharged` when the arm's narrowed
constraint is empty, `kept` otherwise, `handled` when the marker is
`recover`. A hand-written `case` with an `alarm` arm is a guard; there is no
second way to write one.

- **Costs.** Surface sugar; two rows in `N70`'s extern table; a verdict hook
  in the case rule; the verdict list returned beside the check's result.
  Narrowing reach is the kernel's: single comparisons now, connectives with
  `E312`, `str-len` with `N22`.
- **Forbids.** A check that ends the process without naming a class and site;
  a fallback that is not counted (an ordinary `case` returning a default is
  code, and `recover` is the only way to count it as a handled check).

### Shape B: a kernel term former `t-guard`

`Term` gains `(t-guard (pred Term) (site Term) (body Term) (else (Maybe Term)))`
with its own rule: body under `narrow-branch c pred "true"`, else under
`"false"`, the verdict computed at the node.

- **Costs.** Every exhaustive match over `Term` gains an arm. Measured as a
  proxy, the latest-added formers: `t-refine` has 16 arms over 8 files,
  `t-row` 15 over 6 (`grep -c "((t-refine "`, `"((t-row "` over `lib/`).
  Evaluation, quotation, erasure, closure conversion and the printers each
  restate what `case` already does.
- **Forbids.** The same as A, and also a hand-written `case`-plus-alarm, which
  becomes residue for `N77`. It forbids nothing a program could do under A.

### Shape C: one extern per class, `E252`'s pattern

`(range-guard lim pos len)`, `(cap-guard cap used len)`, each a prelude extern
with its own lowering chain.

- **Costs.** One NInstr, TAL instruction, Mach field and x64 sequence per
  class (`E252`'s list). Each extern's soundness is argued separately.
- **Forbids.** A hypothesis in the body: the extern returns a value and the
  kernel learns nothing, so a refined call after it is still refused (g2's
  failure, at every use). This contradicts "proved in one place".

### Shape D: a TAL-level guard only

A `ti-guard` instruction and a builder for hand-written `TIFn`s, with no
source form.

- **Costs.** Smallest. **Forbids** source programs and `lib/` from writing a
  check at all; the 6 `lib/` `halt` sites and every consumer (`M13`, `N74`,
  `K74`) stay hand-written. It is half of what any shape needs, since 23 of
  the 32 sites are hand-written `TIFn`s and 3 are x64.

## 5. The call

**Shape A**, with D's builder as its TAL half.

- A over B: B restates `case` across 16 arms and forbids nothing A permits.
  The rule the guard needs is measured built (g1), so a new former would
  carry no rule `case` lacks. What constrains is the marker: a check ends
  only through `alarm` or recovers only through `recover`, each naming its
  class and site, and writing one is a single form, the cheap path
  `PRINCIPLES.md:124-131` asks the safe shape to be. **RESOLVED** by the
  measurement and that section.
- C is eliminated: it cannot carry the hypothesis, so it fails the row's own
  text. `E252` and `E250` are each one guard under A; a revisit of each
  against this design is owed when it mints (orchestrator to register, not
  opened here).
- D's half is needed under A: hand-written `TIFn`s (23 sites) cannot be
  written in source. A TAL builder `(tg-guard pred-reg site body)`, in
  `lib/lowering/tal/`, emits the compare, the `ti-tcase`, and the call to the
  fail routine; `LE49` lowers source guards into the same builder, so there
  is one TAL spelling. **RESOLVED**: `LE49`'s row already names one lowering.

### The decisions

1. **The source form.** `(guard class P BODY)`, `(guard class P BODY (else V))`. `P` is a
   comparison or (with `E312`) a conjunction of comparisons over `I64`
   operands the kernel admits. The site is written by the elaborator from the
   enclosing def, the operation the guard precedes and the bound that failed; the programmer names the class: `(guard bounds P BODY)`.
   **RESOLVED** by `:741`'s line content (operation and bound, no operand value, FD-130).
   ⚑ 2026-11-19, revisit against `enforcement/N77`'s census (EN-101): the test read `P`, a boolean predicate, alone until 2026-11-19; it is now `P` or a pattern test `(is e PAT)`, decision 10 below.

2. **Static discharge.** Two routes, both in the kernel's verdict:
   (i) refinement: the false arm's narrowed constraint `is-empty`
   (`refine.chiral:63`), which covers literals, refined parameters and
   enclosing guards; (ii) the cost grade (`N30`, `E38`, unbuilt) for capacity
   and fuel predicates, **DEFERRED** to `E38`. The optimizer's `fold` deciding
   a constant predicate is the same verdict reached later and adds nothing.
   A discharged guard elaborates to `BODY`. **RESOLVED**: `:96`, `:762`.

3. **The one fail routine.** `alarm` lowers to one out-of-line call to the
   class's fail routine, `E176`'s for bounds, rendered from `L9`'s sum, with
   a status per class. `nb-arena-fail` and `wrap-halt`'s status `1` and the
   inline `ud2` all retire onto it through `N77`. **RESOLVED** by `:741` and
   the `L9`, `LE49` rows. The build waits on `E176`'s routine commit, as
   `K67` and `K74` do.

4. **The verdict output is the census.** The check returns, beside its
   result, one row per guard site: def, ordinal, class, verdict
   (`kept`, `discharged`, `handled`). The lowering drops discharged guards
   from it, `LE49`'s read-back counts what it emitted against it, and `N77`
   reads it as the source half of the census. **RESOLVED**: the kernel decides
   discharge, so a second instrument re-deriving it would be a census aimed
   at a guess, which `docs/decisions/decision-census-gates.md` §Why rules out.

5. **Soundness, stated once** over the elaborated form, with `H` the false
   arm (`alarm S` or `recover S V`):
   - S1: `BODY` is evaluated only in an environment where `P` evaluated
     `true`, by case semantics and the soundness of `narrow-2`.
   - S2: `alarm S` never returns; the fail routine ends with `exit_group`,
     the `ti-ret` after it the checker's sentinel (`sys-linkage.chiral:66-71`).
   - S3: a handled guard's value replaces the guard's value: control resumes
     at the guard's continuation and never inside `BODY`. The guard's type is
     checked without `P` in the context and `V` is checked against it under
     `not P`, so no type downstream assumes `P`.
   - S4: removing a discharged guard preserves meaning, since its false arm's
     constraint is empty and S1's dual leaves no environment reaching it.
   Every use inherits S1 to S4 by typing. Their falsifiers are gate rows:
   a mutant of `narrow-2` that drops one side, a mutant of the discharge
   test that discharges a satisfiable arm, a mutant that lets `alarm` fall
   through, each red. `narrow-2`'s soundness has no gate row today; the
   SPEC owes the first one.

6. **NEEDS-AUTHOR, Q1: how an unhandled guard's alarm is typed.** Today the
   only alarm, `halt`, makes every def on the path to `main` effectful (g3 to
   g5). `EV20`'s row reads "a failed guard is a typed alarm on the effect
   row". (a) An unhandled alarm is a fatal divergence
   carried by the totality modality, as the primitives' own traps already
   are under `->`; a pure def stays pure, the census lists every kept guard,
   and the row entry appears only where a caller handles the alarm
   (`EV20`). (b) Every guard's alarm is a row entry, so every def that can reach
   an unhandled guard names it, and before E39's rows that is the coarse
   `=>` on most of the tree. **Recommended: (a).** It matches how the 701 primitive sites
   already diverge, keeps "easy to produce" true, and leaves the typed
   handler to `EV20`.

7. **NEEDS-AUTHOR, Q2: how far the written fallback reaches.** The author
   asked for "the ability to provide safe handlings for failure scenarios".
   `(else V)` is that handling at the guard. `:96` ruled the clamp out at
   `nb-bslice`, so a fallback hidden inside a primitive stays out. (a) Every
   class offers `(else V)` at a source guard, counted `handled` and shown
   separately in the census, and no primitive's own guard takes one. (b)
   Only classes `L9` declares recoverable offer it; bounds and invariant
   classes are fatal. **Recommended: (a)**: the fallback is written at the
   site and counted, which is what separates it from the clamp `:96` ruled
   out; the canonical profile's default handler stays the fail routine.

8. **`:796` sets one knob and changes no shape.** An undischarged guard on
   the canonical profile is kept and listed as census residue under (b),
   refused under (a), kept until the class's residue reaches zero under (c).
   The form is identical in all three; the answer sets what the kernel's
   `kept` verdict does per class. Measured against (a): the kernel today can
   discharge no end bound over a `Str` or `Bytes` length, since no
   refinement can name `str-len s` (`N22`), so (a) would refuse all 433
   `str-sub` and `bslice` sites and all 268 `bget` sites, the compiler's
   closure among them. The `:796` row stays the author's; this design
   follows its recommendation (b) and is consistent with `:762`. **Carried,
   not re-asked.**

9. **Owed research.** One `research` question: how published languages pair
   a run-time check with a recoverable failure path, and whether the check's
   failure appears in the type (Ada handlers for `Constraint_Error` and
   SPARK's treatment of a handled check under proof, Rust's checked `get`
   beside the panicking index, Swift's optional-returning lookups, Koka's
   `exn` effect, WebAssembly's uncatchable trap). It informs Q1 and Q2 and
   blocks neither recommendation.

⚑ 2026-11-19, design audit: Q1's options were lettered the other way round from the registered call; they now read as `records/author-calls.md:809` does, (a) out of the type, (b) in it, recommended (a). Q2's letters already match `:810`.

⚑ 2026-11-19, design audit, what each answer changes. The form `(guard class P BODY [else V])`, its elaboration, the verdict and the census are the same under every answer below.
- Q1 (a), out of the type: as written. `alarm` keeps the pure type Shape A gives it, `(-> (0 A (type 0)) Site A)`; no def's type changes; the census is the only record of a kept guard.
- Q1 (b), in the type: `alarm` takes an effect-row type, an `=>` type until `EV20`'s alarm entry exists; every def that can reach a kept, unhandled guard changes type, the 6 `lib/` and 34 demo sites included, and a discharged guard drops its entry. The build then waits on `EV20` as well as `E176`, the gate phase gains a mutant that drops the entry and must be refused, and §6's size grows by the retyping of every reaching def.
- Q2 (a), every class: as written. The elaborator admits `(else V)` for any class and counts it `handled`.
- Q2 (b), recoverable classes only: the elaborator refuses `(else V)` on a class `L9` declares fatal, so the build reads a recoverable flag from `L9`'s sum and waits on it; the gate phase gains a row refusing `else` on a fatal class. `recover` and S3 are unchanged.
- `:796` (a), (b) or (c): sets what a `kept` verdict does per class on the canonical profile (decision 8); the form, the verdict list and S1 to S4 do not move.

### Attack classes at the guard's position

The guard builds, formats, parses, frees, indexes and crosses nothing; it
gates operations that do, and each keeps its own position's sweep
([[banks/attack-position]] Shard 6, the index, swept; Shard 5, the
allocator, swept). Three classes reach the guard itself:

| class | today | how the shape holds it |
|---|---|---|
| an exceptional condition handled wrongly, CWE-755 (`docs/definitions/bug-classes.md:514`) | only `halt`; no handler | S3: a handler's value replaces the guard's value and cannot enter `BODY`; `V` typed under `not P` |
| division by zero (`bug-classes.md:86`) | `ud2`, exit 132, `mach.chiral:294` | a `division` class guard; `N77` moves the site, `LE49` lowers it |
| a reachable check that ends the process, a denial of service (`:96` cell J) | every trap | the census lists every kept guard; refusal is `:796`'s knob; not in [[bug-classes]] under its own name, named for the register |

⚑ 2026-11-19, design audit: decision 4 makes the verdict list the source half of a census a gate reads (`N77`, `LE49`'s read-back, `docs/decisions/decision-census-gates.md`), so where the list leaves the compiler as text it takes [[banks/attack-position]] "Shard 3, the gate log" (`docs/banks/attack-position.md:351-365`, FD-220). Each class, and what holds it here:

| class (Shard 3, the gate log) | held by |
|---|---|
| a forged verdict row: a program under check prints text that spells one | construction: the compiler writes the list as data to a file the runner names, never to the checked program's output; `LE49`'s read-back counts emitted guards from the binary, not from printed text |
| one row read as two: a newline or return inside a field | construction: every field is from a closed alphabet (a def name, an ordinal, a class from `L9`'s closed sum, one of three verdicts); the writer refuses a separator or control byte in a def name, the reader a line holding one |
| a separator inside a field, a field missing or extra | a fixed field count of four, the reader refusing any other |
| two rows for one (def, ordinal), or rows that disagree | the reader refuses a second row per key |
| a truncated or interleaved row | one writer per file, the compiler; a row without its terminator is refused |
| a row naming a site that no longer exists, or a site with no row | the census's stale and unlisted checks (`decision-census-gates.md:32-46`), `N77`'s gate |
| no list read as no kept guard | fail closed: a check that emits no list, or an empty list for a module holding a guard, reddens the gate phase |
| a list too large to read | the list is apart from program output, its size the compiler's; the reader bounds a row's length |

The file format and the reader are the SPEC's and `N77`'s to build; each row above is a gate row that SPEC owes.

### Decision 10: the pattern guard

⚑ 2026-11-19, revisit against `enforcement/N77`'s census (EN-101): the form carried one test, a boolean `P`, until 2026-11-19. `N77` found 33 hand-written checks, four of them `lib/` `halt`s that decide a constructor match (`docs/arcs/parts/enforcement-N77.md:119-121`), which `P` cannot carry because it binds nothing. `:762` asks that traps be "proved in one place", so the test widens before the mint and the four go through the one form.

Measured at `5bc06306`; `lib/` is unchanged since `bc5a1a94`. Five probes, each one
`bin/chirality check` under `tools/contain/contain.sh -m 1024 -t 300`, each
importing `prelude/prelude`:

| probe | body | result |
|---|---|---|
| p1 | `(case m ((some o) o) (none 0) (_ 7))`, `m : (Maybe I64)` | `OK`: a default arm after every constructor is covered is accepted, and nothing records that it is dead |
| p2 | `(case m ((some o) o))` | `load: non-exhaustive case` |
| p3 | `(case m ((some o) o) (_ (halt I64 "invariant: none")))`, `f` typed `=>` | `OK`: today's spelling of a pattern guard |
| p4 | `(case m ((some o) (case (<i o 10) (true (case (<=i 0 o) (true (need o)) (false 0))) (false 0))) (_ 0))`, `need` as g1's | `OK`: a bound field narrows under a nested comparison |
| p5 | `(case m ((some o) (case m ((some p) p))) (none 0))` | `load: non-exhaustive case`: the arm binds the fields and learns nothing about `m` |

⚑ 2026-11-19, design audit (scoped re-run, decision 10 and §6): five more probes at `aae5ed6f`, same harness, `lib/` unchanged. a1 `(case p ((pair a b) a) (_ (halt I64 "invariant: pair")))`, `p : (Pair I64 I64)`, `f` typed `=>`: `OK`, a default over an empty uncovered set is accepted and marked nowhere, p1's finding on a single-constructor type. a2 `(case p ((pair a b) a))`: `OK`, the discharged elaboration loads. p2 is the kept side: the same one-arm case over `Maybe` is refused, so a kept guard keeps its default. a3 `(case m ((some o) o) (_ o))`: `load: unknown name o`, the default sees no binder of `PAT`. a4 `(case m ((pair a b) a) (_ 0))`, `m : (Maybe I64)`: `load: branch names a non-constructor`. a5 `(case m ((some (pair a b)) a) (_ 0))`: `load: expected a symbol`, the arm parser already refuses a nested pattern. Item 4's refusal is gated today: `tools/test/samples/e269_reject_wildcard_arm_drops_linear.prog`, `(case r ((sp-err m) 1) (_ 0))` over a linear socketpair result, is a pattern guard on `sp-err` whose default covers `sp-ok`'s two linear fields.

1. **Syntax.** `(guard class (is e PAT) BODY)` and
   `(guard class (is e PAT) BODY (else V))`. `PAT` is `(C x1 … xn)` or a
   nullary `C`, flat as the kernel's arm is (`karm cn nvars body`,
   `lib/typing/kernel.chiral:1694`); a nested test is nested guards, each its
   own site. `is` is read in the guard's test seat with no binding consulted,
   as `row` is (`lib/surface/parse.chiral:194`), so it takes no name from
   programs: six `lib/` binders spell a local `is`
   (`lib/lowering/compile-back.chiral:158`, `lib/evidence/blob-owner.chiral:76`
   and kin) and none is affected, and a test seat headed `is` is always a
   pattern test. Any other test is `P`, as decision 1 reads.
2. **Elaboration.** `(case e (PAT BODY) (_ H))`, `H` being `(alarm S)` or
   `(recover S V)` as for `P` (Shape A). The kernel's case does the typing:
   `PAT`'s constructor must be one of `e`'s data type's (`case-branches`,
   `:1689`), its fields are bound at their declared types instantiated at the
   scrutinee's arguments and at their quantities (`bind-fields`, `:1533`;
   `:1519-1523`), and `BODY` is checked there (p3, p4). `H` and the guard's
   type are checked without `PAT`'s binders.
3. **Static discharge.** Two routes, one built as data.
   (i) *The default covers no constructor*: the scrutinee type's constructors
   less `PAT`'s is empty, which holds for a single-constructor type (`Pair`,
   `EmitR`). `finish-case` holds both sets (`:1748-1759`, `covered` and the
   declaration's constructors) and `dflt-walk` walks the uncovered set
   (`:1555-1567`), but nothing decides on it (p1). The per-arm test is this
   delta, the constructor twin of §3 item 3's `is-empty` test.
   (ii) *The scrutinee already decided*: unbuilt. The kernel narrows the
   fields, not the scrutinee (p5), so a re-test of a variable an enclosing
   match decided is kept. Carrying a constructor fact about a variable is
   dependent pattern matching; no row holds it, and one is owed in
   `checker-core` (the orchestrator to open). Refinement (`is-empty`) does not
   reach a data value. A discharged pattern guard elaborates to `BODY` under a
   case with the one arm, which `finish-case` accepts.
   ⚑ 2026-11-19, design audit: the decision on (i) is built and the verdict is not. `all-covered?` (`:1541-1542`) answers "do the named arms cover every constructor" and `finish-case` calls it only when there is no default (`:1755`); the delta calls it in the default branch and records the verdict. It reads `covered`, every named arm, so a hand-written case with several arms and an `alarm` default is judged the same way, as Shape A's last sentence makes it a guard. An `alarm` in a named constructor arm is kept on today's kernel, route (ii) being unbuilt. A wrong discharge drops the default and leaves a case the exhaustiveness refusal rejects at load (p2), so a mis-discharge cannot run.
   **Exhaustiveness.** The elaborated case is exhaustive by its default, so
   the refusal of p2 never fires on a guard. It still fires on every other
   case, so a partial match has exactly one spelling, a pattern guard, and a
   `halt` on a missing constructor is either a guard or `N77`'s residue.
4. **Linear fields.** The uncovered constructors pass `dflt-audit`
   (`:1568-1576`): one carrying a linear field cannot fall into `H`, and the
   guard is refused at load. `alarm` gets no exemption: `recover` resumes, and
   one rule over both markers is the narrower statement.
5. **Site, else, fail routine.** `S` names the def, the ordinal and the class,
   and, in place of the failed bound, the expected constructor and the
   scrutinee type's name, with no field value (decision 1's line content).
   `(else V)` and the one fail routine apply unchanged (decisions 3, 7). The
   verdict row keeps its four fields, the test kind not among them, so the
   Shard 3 table's fixed field count holds.
6. **Soundness.** Two cases join S1 and S4; S2 and S3 stand.
   - S1p: `BODY` is evaluated only where `e` evaluated to a `C` value, each
     `xi` bound to its field at the instantiated type, by case semantics
     (`eval-case`, `:766`, reached from `t-case` at `:792`) and `bind-fields`.
   - S4p: dropping a discharged pattern guard's default arm preserves
     meaning, since an empty uncovered set leaves no value of a closed sum
     reaching it; the one-arm case that remains is the discharged form (a2).
   - S3 for a pattern: no binder of `PAT` is in `V`'s context.
   Falsifiers, two mutants: the discharge test discharging a guard whose
   uncovered set is not empty (`Maybe`), and the elaborator binding `PAT`'s
   fields in the default, so a `V` naming one is accepted. Each is red.
7. **The four halts.** Each moves under the `invariant` class once
   `diagnostics/L9` declares it, under `N77`'s rule (its question 7); until
   then each is residue owned by `diagnostics/L9`. All four are kept on
   today's kernel.

   | site | as a guard | verdict | why kept |
   |---|---|---|---|
   | `lib/lowering/mach/asm-reloc.chiral:88` | `(guard invariant (is (m-lookup Str I64 str-cmp l offs) (some o)) o)` | kept | a label's membership in `offs` is no type |
   | `lib/lowering/mach/emit-core.chiral:388` | `(guard invariant (is labels (cons l lrest)) …)` | kept | `labels` is `mk-labels` over the codes' count (`:374-378`); two lists of equal length is no type |
   | `emit-core.chiral:497` | `(guard invariant (is rest (ti-tcase src boxed branches dflt)) …)` | kept | implied by `fused-of` answering `true` (`:406-420`), a `Bool`; route (ii) would not reach it, since the fact crosses a call |
   | `emit-core.chiral:498` | `(guard invariant (is i (ti-prim d op a b)) …)` | kept | the same |

   For the last two `N77`'s SPEC may instead have `fused-of` return the
   matched fields, which deletes both checks by construction; the census
   counts that a move. That is a choice about the code, and the form is the
   same either way. `:88`'s message names the label `l`, an operand value,
   which decision 1 drops; whether an `invariant` line may carry one is
   `L9`'s per-class line content, carried to `N77`'s SPEC beside its
   question 8.
8. **What `:809` and `:810` change.** Neither turns on the test kind, and
   both stay as registered.
   - `:809` (a), out of the type: no def's type changes. (b), in the type:
     every def reaching a kept pattern guard carries the entry, and a
     discharged one drops it, as for `P`. The defs holding the four sites
     are `=>` already (`resolve-label`, `asm-reloc.chiral:84`; `emit-code`,
     `emit-core.chiral:227`, holding `:497`, `:498`; `emit-jtb-bodies`, `:380`),
     so (b) retypes none of them today.
   - `:810` (a), every class: `(else V)` on either test. (b), recoverable
     classes only: the refusal reads the class and never the test kind; an
     `invariant` class declared fatal refuses `else` on the four, which
     carry none. Under either, a pattern guard with `(else V)` is a match
     with a default, counted `handled` because it is written as a guard; an
     ordinary case with a `_` arm stays code (Shape A's forbids), so the
     census counts what is written as a check.
9. **Lowering.** The 23 hand-written `TIFn` sites are predicate tests
   (`N77`'s rule T table, `enforcement-N77.md:97-104`), so `tg-guard` keeps
   its predicate register and gains no tag variant. A kept pattern guard
   erases to the case it elaborates to, and its `alarm` arm is the tag
   dispatch's default, which `LE49` lowers to the out-of-line call; `LE49`'s
   row reads "a compare and an out-of-line jump", and a tag dispatch's
   default is that jump. A line in `LE49`'s design naming it is owed (the
   orchestrator to register).
10. **Prior art.** Queries over `records/findings.md` for
    `let-else|let else|irrefutable|Match_failure|MatchError|pattern guard|incomplete-patterns`
    match nothing that pins a refutable binding whose failure is a check;
    FD-63 and FD-137 (§2) carry over to the pattern case unchanged, since a
    tag test is a comparison of the tag word. Owed as one `research`
    question, nothing resting on it: how published languages type a
    refutable binding that must not fall through (Rust's `let … else`,
    Swift's `guard case`), what a non-exhaustive match raises at run time
    (OCaml's `Match_failure`, GHC's pattern-match failure), and whether any
    counts those sites as checks a proof discharges.
    ⚑ 2026-11-19, design audit: the same query matches one row, FD-161 (`records/findings.md:5283`), on its "pattern guard" term. It pins item 4's precedent: GHC `LinearTypes` refuses every `_` checked at multiplicity `One`, and Idris 2 refuses a clause-level `_` over a linear argument. It pins nothing on a refutable binding's failure, so the owed question stands.

## 6. The mint packet

One element. The form, the verdict, the soundness statement and the TAL
builder constrain each other (the verdict is the census, the builder is the
lowering's target, S1 to S4 are stated over the form), so they mint together.

- **Band.** `E184-E189` is the arc's block and all six are minted
  (`docs/elements/catalog.md`). **UNASSIGNED**: the mint takes the next free
  number tree-wide (`docs/decisions/decision-lane-split.md:43-48`).
- **Blocking condition.** `E176`'s fail-routine commit
  (`docs/decisions/decision-bounds-trap-form.md:141-149`), and Q1 ruled.
- **Not in scope.** `L9` (the sum), `LE49` (the kept guard's x64 lowering and
  read-back), `EV20` and `EV21` (handlers in callers), `E312`, `N22`, `N77`
  (moving the 33 sites), `M13` (first consumer).
- ⚑ 2026-11-19, revisit against `N77` (EN-101): the packet minted a predicate-only guard until 2026-11-19; both rows below now carry the pattern test (decision 10), `N77` counts 33 sites, not 32, and the dependent-match route of decision 10 item 3 (ii) is out of scope, owed a `checker-core` row.

- **Catalog row** (`docs/elements/catalog.md`):
  `| E<NN> | **The guard: one form every run-time safety check is written in.** (guard class T BODY) and (guard class T BODY (else V)), T a boolean predicate P or a pattern test (is e (C x1 .. xn)), elaborate to a case on P whose false arm, or a case on e whose default arm, is (alarm S) or (recover S V), S the class's L9 site. The kernel types BODY under P by its existing narrowing, or with C's fields bound at their instantiated types, records one verdict per site (kept; discharged when the false arm's narrowed constraint is empty or the default covers no constructor; handled), returns the verdicts beside its result, and a discharged guard elaborates to BODY, a pattern guard to its one-arm case. A partial match has this one spelling. alarm ends through the class's one fail routine (E176 for bounds); tg-guard is the one TAL spelling for hand-written TIFns. Soundness S1 to S4, with S1p and S4p for the pattern test, stated once, each with a mutant | law | SPARK's run-time checks discharged by proof (SPARKUSAGE:344-348, FD-63); Go's and Rust's out-of-line bounds routine (FD-137) | PAPER | records/author-calls.md:762's direction: traps easy to produce, proved in one place, with safe handling; :96's two properties, :741's one routine, :762's discharge-or-residue | SH |`

- **Ledger row** (`docs/elements/ledger.md`, category CK, the section with a Cites column):
  `| E<NN> | guard | design | the guard: (guard class T BODY [else V]), T a predicate or a pattern test (is e PAT), over case with alarm and recover markers, per-site verdicts kept/discharged/handled returned by the check (a pattern discharged when its default covers no constructor), tg-guard for hand-written TIFns, S1 to S4, S1p, S4p with mutants | enforcement/N76, records/author-calls.md:762, :96, :741 | SH |`

**Size.** About 7 files and 350 lines: the surface sugar and site
elaboration (`lib/surface/`, ~40 L); two extern rows in the prelude and
`N70`'s table (~10 L); the verdict hook and discharge test in the case rule
(`lib/typing/kernel.chiral`, ~60 L); the verdict list through the check's
result (`kernel.chiral`, `lib/lowering/compile-front.chiral`, ~40 L);
discharged guards dropped and `recover` erased to its value
(`lib/lowering/tal/erase.chiral`, ~30 L); `tg-guard` (`lib/lowering/tal/`,
~25 L); one gate phase with its judge and the S1 to S4 mutants (~150 L). The
basis: `t-row`'s 15 arms over 6 files as the upper bound Shape B would pay,
and `E252`'s specced chain for one class as what A avoids.

⚑ 2026-11-19, revisit against `N77` (EN-101): the size read about 7 files and 350 lines until 2026-11-19. The pattern test adds about 85 lines in the same files: the `is` test seat and its elaboration (`lib/surface/`, ~20 L), the default-covers-nothing test at `finish-case` (`kernel.chiral`, ~15 L), the site's constructor and type name (~5 L), and in the gate phase three rows (a single-constructor guard discharged, a `Maybe` guard kept, a nested pattern refused) with the two decision 10 mutants (~45 L). About 7 files and 435 lines.

⚑ 2026-11-19, design audit (scoped re-run): the not-in-scope line read "moving the 32 sites"; it reads 33, as the revisit note above says. The catalog row read "a discharged guard elaborates to BODY" for both tests; a pattern guard's `BODY` needs `PAT`'s binders, so it elaborates to the one-arm case (decision 10 items 3 and 6, a2). The discharge test reuses `all-covered?`, so ~15 L for the verdict at `finish-case` is an upper bound. The band, the two rows' columns and the blocking condition are unchanged, and `:809` and `:810` stay open.

### NEEDS-AUTHOR, carried out of the run

- **Q1** (`records/author-calls.md:809`). When a guard's check fails and nothing handles it, is the failure
  (a) a fatal divergence the type does not carry, as the
  primitives' own traps already are, with a row entry only where a caller
  handles it, or (b) named in the type of every def that can reach it, as an effect-row
  entry? Recommended (a).
- **Q2** (`:810`). May every class of guard take a written fallback value at the
  guard, counted as handled in the census, with no fallback ever inside a
  primitive, or only the classes declared recoverable? Recommended: every
  class, at the guard.
- **`:796`**, already open: this design follows its recommendation (b) and
  works under any answer.

⚑ 2026-11-19, from `enforcement/N77`'s revisit (EN-102, `docs/arcs/parts/enforcement-N77.md:344`): `alarm`, this design's marker, already names a constructor, `(data Alarm () (alarm (deadline I64) (rid I64)))` at `lib/runtime/supervisor.chiral:39`, built at `:87`, matched at `:50`, `:72`, and used in `prog/samples/e42_supervisor_*.prog`. `E365`'s walk counts a marker only where it resolves to this row's through the import closure; the collision itself is this row's to settle before the build, by renaming one side or by resolution alone.
