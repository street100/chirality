---
row: lowering-and-emit/LE92
arc: lowering-and-emit
title: an annotation over a non-lambda head is dropped by E323's normaliser, reached from every annotated head, so the spine under it is the unannotated program's
kind: form
origin: new
req: 8
status: draft
updated: 2026-11-22
---

# lowering-and-emit/LE92: an annotated primitive at an application's head lowers

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

Measured at HEAD `ae9c3229`, citations re-read at `96fb855b`, 2026-11-22. `git status --short lib/ prog/compiler.prog`
was empty, and `lib/` did not move between the two, so no file this design cites under `lib/` differs from HEAD. Every probe
ran through `tools/contain/contain.sh`, one job at a time. Sources and logs are in
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/le92/`,
archived in `records/probes/session-5ac3cc62-le92.tar.xz` (`le92/`). The scaffold
was written by hand: `pack.py --start` moves the roster row's state in the arc
file, which this run does not edit.

## 1. The obligation

An application whose head is a type annotation lowers as the same application
without it, for every head kind the kernel admits under an annotation. Today
`((the (-> I64 I64 I64) +) 3 4)` reaches `expr-app`'s `_` arm,
`(er-skip "higher-order application")` (`lib/lowering/upper/lower.chiral:336`),
because `spine` stops at `lc-ann` (`:214`) and the head it hands back is the
annotation, not the primitive.

It serves requirement 8 (`docs/arcs/lowering-and-emit-arc.md:245`) under the
direction at the end of the arc, *"Make everything lower properly dont leave it
for more enforcement work"* (`:737`). An annotation has no run-time meaning:
`expr`'s `lc-ann` arm lowers straight through it (`lower.chiral:305`). So a
refusal does not answer it. The row comes from the `LE89`-`LE91` DESIGN audit's
probe a1 (`docs/arcs/parts/lowering-and-emit-LE90.md:323-327`, residue).

The row names a primitive head. The orchestrating session asked for the class
whole: a global head, a variable head, a lambda head, a constructor head, and the
form `E384` leaves as its residue 3, an annotation over an application at a head.

## 2. What the tree holds

**The bank.** [[banks/erasure]] holds no shard on a type annotation at a head.
`E384`'s SPEC ran the outward query and found no `FD` row on erasing an
ascription at an application head (`docs/elements/specs/E384-every-arrow-typed-head-applies-SPEC.md:156-158`).
No phantom: the strip exists in three unbuilt elements, each over part of the
class, measured below.

**The three seats that read an annotated head.**

| element | rung | what it strips, and where | heads it reaches |
|---|---|---|---|
| `E384` (`LE79`), specced, SPEC under audit | `docs/elements/ledger.md:637` | `app-head-x`, `(skip-ann (app-head t))`, in `cwalk-app-head` and `rw-app-disp`; `expr-app` reads `(case (strip-ann head)` after `spine` (E384 SPEC `:32-34`, `:75-78`, `:283`) | an atom under one or more annotations: variable, global and, at `expr-app`, primitive. It stops at an atom in all three places (`:77`): `((the T (g 1)) 2)` is its residue 3, no row (`:436-439`) |
| `E399` (`LE90`), minted | `ledger.md:652` | none: `prim-wrap`'s spine read looks through an annotation at the head only to count a1's `+` as saturated, and a1 keeps today's refusal (`lowering-and-emit-LE90.md:223-224`) | none |
| `E323` (`LE57`), specced, SPEC audited PASS three times | `ledger.md:576` | R4 of `etd-app`: *"an annotated non-lambda head drops the annotation and reads the quantities off its Pi"* (`docs/arcs/parts/lowering-and-emit-LE57.md:190-191`). The normaliser is designed to *"never leave a lambda, a let, a case or an annotation at a head it can move"* (`:185-186`) | only inside an R1 rewrite or `etd-def`'s output (E323 SPEC `:512-513`) |

**E323's R4 as the SPEC ships it.** Step 1 carries the module from the
prototype `le57a/libPW/` (E323 SPEC `:244-253`), pinned in
`records/probes/session-5ac3cc62-le57.tar.xz`. Its `etd-rw-spine` hands a spine to
`etd-app` only when the head is an annotated lambda; any other annotated head is
rebuilt as it stands (`libPW/lowering/upper/eta-def.chiral:114-120`):

```
((t-ann tm ty) (case tm
  ((t-lam e) (etd-app (t-ann (t-lam (etd-rw e)) ty) as))
  (_ (etd-spine (etd-rw f) as))))
```

Inside `etd-app`, R4 drops the annotation over a non-lambda head when every
argument is a variable, reading each quantity off the annotation's Pi; otherwise
only when the head under it is `t-app`, `t-global` or `t-var` (`:78-84`). `t-prim`
is not in that list, so a1, whose arguments are literals, would keep its
annotation even if R4 were reached. The change set marks a global for the
re-check when its body holds a lambda-headed application, `etd-head-lam?`, whose
`t-ann` arm answers true only over a lambda (`:168-175`).

**A constructor head.** A constructor is checked only against a data type:
`con-with-targs` answers `jg-ctor-nondata` for any other expected type
(`lib/typing/kernel.chiral:1441-1450`), printed `mk checked against a non-data
type` (`lib/typing/diag.chiral:500`). An annotated constructor head is refused at
load (c1) and never reaches a pass, so the class has no constructor member.

**A lambda head.** `E323`'s R1 rewrites a source-written annotated lambda head
into a let (`lowering-and-emit-LE91.md:66-67`, `:76`, probe r2), and `E400`
(`LE91`) hands the one `seal-erase` exposes to `etd-app` (`:133-141`).

**A let or case head under an annotation.** R4 drops the annotation when every
argument is a variable, and R2 or R3 pushes them in. Over a non-variable argument
`E323` leaves *"today's refusal"* (E323 SPEC `:483-484`).

**Probes.** On HEAD's `bin/chirality`, and on two scratch compilers built from
HEAD's `lib/` by `bin/chirality-bin` (C1 only): `sb1` carries `E384`'s one-token
`expr-app` strip, `(case (strip-ann head)` at `lower.chiral:329`, and nothing else
of `E384`; `sb2` drops, in `seal-erase`'s `t-app` arm, an annotation over any
non-lambda head and re-joins the spine (`sle-annh`), a stand-in for R4 reached
from every annotated head at a Term seat with no re-check.

| probe | the form | HEAD | `sb1` (`E384`'s `expr-app` strip) | `sb2` (the Term drop) |
|---|---|---|---|---|
| a1 | `((the (-> I64 I64 I64) +) 3 4)`, the row's probe | `higher-order application` | exit 7 | exit 7 |
| a2 | `((the (=> I64 I64) (exit I64)) 9)`, a primitive over its type argument | `higher-order application` | exit 9 | exit 9 |
| a3 | `((the (-> I64 I64) (+ 3)) 4)`, a primitive applied under the annotation | `higher-order application` | `higher-order application` | exit 7 |
| g1 | `((the (-> I64 I64) inc) 6)`, a global | `higher-order application` | exit 7 | exit 7 |
| g2 | `((the (-> I64 I64) (add 3)) 4)`, `E384`'s residue 3 | `higher-order application` | `higher-order application` | exit 7 |
| v1 | `((the (-> I64 I64) f) 6)` in `ap`, a variable | `compile-main <- ap: … higher-order application` | the same (the closure half of `E384` is not in `sb1`) | exit 7 |
| l1 | `((the (-> I64 I64) (lam (x) (+ x 1))) 6)`, `LE91`'s r2 | `higher-order application` | the same | the same (`sle-annh` skips a lambda) |
| c1 | `(unbox ((the (-> I64 Box) mk) 7))`, a constructor | `load: mk checked against a non-data type` | the same | the same |
| c2 | `(unbox (mk 7))`, c1's control | exit 7 | exit 7, bytes equal HEAD's | exit 7, bytes equal HEAD's |
| k1 | `((the (-> I64 I64) (let (k 1) (the (-> I64 I64) (lam (x) (+ x k))))) 6)`, a let head at a literal | `higher-order application` | | `higher-order application` |
| k2 | k1 with the inner lambda bare, checkable only under the outer annotation | `higher-order application` | | |
| k2s | k2 with the outer annotation dropped | `load: cannot infer an un-annotated lambda` | | |
| s1 to s4 | a1, a2, g2 and v1 written without the annotation | exit 7, 9, 7, 7 | | |

Every lowered probe's ELF is byte-identical to its unannotated control on HEAD:
a1 and a3 under `sb2` and a1 under `sb1` to s1, a2 under both to s2, g2 under
`sb2` to s3, v1 under `sb2` to s4 (`cmp`, in the archive's logs). Dropping the
annotation yields the program the source would have written without it, which
`lower.chiral:305` already says it means. Each scratch C1 was built from HEAD's
`lib/` with one edit (`sb1/sb1.diff`, `sb2/sb2.diff`), peak 602 MB; probes 21 MB.

What this measures:

- **`E384` covers a primitive head.** Its `expr-app` strip reads the head after
  `spine`, whatever atom it is, so `lc-prim` reaches the primitive arm (a1), and
  also when the annotation sat over a type application, which erasure has already
  dropped by `lower.chiral` (a2). Its two closure-pass strips need no primitive
  arm: a primitive head forms no site in `cwalk-app-head` and is rebuilt as it
  stands by `rw-app-disp`'s `_` arm (`lib/lowering/upper/closconv.chiral:791-810`,
  `:1284`). The row as named clears under `E384` as specced, with no line added.
- **`E384` does not cover an annotation over an application.** a3 and g2 stay
  refused under its strip, since `spine` stops at the annotation and what the
  strip uncovers is an `lc-app`. `E384`'s SPEC stops the strip at an atom on
  purpose: in the closure pass, stripping through an application means
  `app-head`, `app-args` and the partial-application site `collect` registers for
  the inner spine all agree (E384 SPEC `:77`, `:436-439`).
- **A drop on the Term, before the closure pass, covers every head kind the
  kernel admits.** `sb2` lowers a1, a2, a3, g1, g2 and v1, with no change to the
  closure pass or the lowering. v1 lowers under it even without `E384`'s closure
  half, because `(f 6)` under a family `(ap inc)` builds is a head the closure pass
  already dispatches.
- **What no annotation drop answers.** A lambda head is `E323`'s R1 (l1); a let
  head at a non-variable argument is `E323`'s stated refusal (k1, E323 SPEC
  `:483-484`), which is a let-head form and not an annotation one.

**The ledger rung.** `E323` design (`ledger.md:576`), blocked on `E328` and
`E316` (E323 SPEC §5 follow-on); `E384` design (`:637`); `E399` design (`:652`);
`E400` design (`:653`), blocked on `E323`.

### Prior art

- **The query.** `records/findings.md` for `ascription` and `type annotation`,
  re-run 2026-11-22: one `ascription` hit, `:743`, a row on type parameters, and no
  row on erasing an ascription at an application head, as `E384`'s query found
  (E384 SPEC `:156-158`).
- **GHC**: a type signature on an expression (`ExprWithTySig`) is gone after
  desugaring to Core, which carries no ascription node, only casts. Unpinned in
  this tree; owed to a `research` run. The shape here does not rest on it: the
  tree's own `lc-ann` arm already treats an annotation as the identity on meaning
  (`lower.chiral:305`).

## 3. The delta

1. **An annotation over an application at a head never lowers.** a3, g2, and
   with them a primitive written under its annotation at fewer arguments than it
   takes. No element reaches it: `E384` stops at an atom by design, `E399` keeps
   the annotation, and `E323`'s R4 is reached only inside an R1 rewrite.
2. **`E323`'s R4 is not reached from a source-written annotated head, and its
   head list lacks `t-prim`.** So the tree's normaliser, whose stated job covers
   an annotation at a head (`LE57.md:185-186`), leaves a1, a3 and g2 as written.
3. **Nothing else.** A primitive, global or variable atom under an annotation
   clears under `E384` as specced (a1, a2, g1; v1 is its R33). A constructor head
   is refused at load (c1). A lambda head is `E323`'s R1 and `E400`'s. A let or
   case head at a non-variable argument is a let-head form, residue below.

## 4. The shapes

### Shape R: `E323`'s R4 reached from every annotated head

Three edits to the module `E323`'s SPEC already ships, `eta-def.chiral`:

1. `etd-rw-spine`'s `t-ann` arm hands every annotated head to `etd-app`, not
   only an annotated lambda: `(_ (etd-app (t-ann (etd-rw tm) ty) as))` in place of
   `(_ (etd-spine (etd-rw f) as))` (`libPW/…/eta-def.chiral:117-119`).
2. R4's arm for a spine that is not all variables drops the annotation over
   `t-prim` and over a nested `t-ann`, beside today's `t-app`, `t-global` and
   `t-var` (`:80-84`). Each is a head the kernel infers, so the dropped form is
   checkable (s1 to s4). A let, case or lambda under the annotation keeps it.
3. The change set: `etd-head-lam?`'s `t-ann` arm answers true for any annotated
   head (`:172`), so every global R4 changes is in `etd-recheck`'s set, the rule
   E323's audit holds (E323 SPEC `:512-516`).

- **Costs.** About 4 lines in a module not yet built, inside a SPEC already
  audited, so the SPEC goes back through a `revisit` and a re-audit. A def holding
  an annotated head is re-checked once more at load.
- **Covers.** Every head kind under an annotation the kernel admits: an atom
  (a1, a2, g1, v1), an application (a3, g2), a nested annotation; a lambda by R1
  as today. It runs before `seal-erase`, `E399`'s `prim-wrap` and the closure pass,
  so none of them sees an annotated head.
- **Forbids.** Nothing written. It makes `E384`'s three strips unreachable from
  source once both are built (§5, decision 5).

### Shape C: `E384`'s strip widened through an application

`app-head` and `app-args` look through `c-ann` in all six callers, and
`expr-app`'s strip re-spines.

- **Costs.** `ty-of` and `fob` move for every program (E384 SPEC `:75`), and the
  partial-application site `collect` registers for the inner spine has to be
  withdrawn when the outer spine saturates it (`:77`). Edits a SPEC another
  agent is auditing.
- **Forbids.** Nothing; but it reaches no head the closure pass does not see, so
  a lambda head stays `E323`'s and two mechanisms answer one class.

### Shape W: `E399`'s `prim-wrap` drops the annotation

The walk already reads a spine through an annotation at its head
(`LE90.md:223-224`); it could drop it and re-join the spine.

- **Costs.** About 6 lines in an unbuilt element with no SPEC. Its seat is after
  the re-check, so the dropped form is never judged.
- **Forbids.** Nothing; but a primitive-value pass would then own globals and
  variables under annotations, which are not primitive values.

The tree does not wholly settle it: R4 states the invariant, and `E384` and
`E399` each touch part of the class.

## 5. The call

**Shape R, folded into `E323`.** It is the one seat that closes every head kind,
it puts the annotation's removal in the normaliser whose design already names
it (`LE57.md:185-191`), it runs before every pass that reads a head, and what it
writes is checked by `etd-recheck`. `sb2` measures the effect at a Term seat:
six probes lower, each byte-identical to its unannotated control. Shape C reaches
only what the closure pass sees and pays in `ty-of` for every program; Shape W
puts globals and variables in a primitive pass and skips the re-check.

**Fold, not a new element.** The amendment is three edits to code `E323`'s SPEC
already carries, with no shape left open, and `E323` is unbuilt. It is not a
`direct` row in the sense of [[working-discipline]], since `E323` has a SPEC: the
fold runs as a `revisit` of `E323`'s SPEC against this row (verdict AMEND), then
the SPEC re-audit, then `E323`'s build as queued.

### Decisions

| # | decision | disposition | basis |
|---|---|---|---|
| 1 | the seat | RESOLVED: `E323`'s R4, reached from every annotated head | §4; `LE57.md:185-191` states the invariant; `sb2` |
| 2 | new element or fold | RESOLVED: fold into `E323` by `revisit` AMEND | three edits inside `eta-def.chiral` as E323 SPEC step 1 ships it; no shape choice remains |
| 3 | which heads R4 drops over at a non-variable argument | RESOLVED: variable, global, primitive, application, annotation | each is inferred by the kernel, so the re-check reads a checkable form (s1 to s4); a lambda, let or case under the annotation is not inferable once bare (E323 SPEC p1, `:179`; k2s below) |
| 4 | the re-check | RESOLVED: every global R4 changes joins `etd-changed` | E323 SPEC `:512-516`, every global the pass changes is in the set |
| 5 | `E384`'s three strips once `E323` is built | DEFERRED to `E323`'s amended build | `E384` builds first (E323 waits on `E328` and `E316`, E323 SPEC `:495`), so its strips lower a1, a2 and g1 until then. After `E323` no annotated atom head reaches the closure pass or `expr-app`, so M18 and M19 redden nothing: a gate that cannot fail (`working-discipline.md:97-101`). `E323`'s build retires the strips and both mutants, R32 to R34 staying green through R4 |
| 6 | the constructor head | RESOLVED: no member of the class | refused at load, `kernel.chiral:1441-1450` (c1) |
| 7 | `E399`'s look-through clause | RESOLVED: unchanged | with `E323` first no annotated head reaches `prim-wrap`; with `E399` first a1 keeps `E399`'s stated behaviour until `E384` or `E323` lands |

No NEEDS-AUTHOR.

### Order against the siblings

- **`E384` (`LE79`)**: builds first and keeps its SPEC as written; this row
  edits nothing of it. Decision 5 retires its strips in `E323`'s build.
- **`E400` (`LE91`)**: hands an annotated lambda head to `etd-app` after
  `seal-erase`; R4 is the same rule there, so nothing changes.
- **`E399` (`LE90`)**: independent (decision 7).
- **`E387` (`LE82`)**: independent; an annotated lambda at a head is already a
  let by R1 before it lifts.

## 6. The mint packet

- **Elements:** none. The row folds into `E323` (`lowering-and-emit/LE57`). The
  roster row's element field reads `E323` and its state follows `E323`'s.
- **Mode:** `revisit` of `docs/elements/specs/E323-every-def-lowers-at-types-SPEC.md`
  against `lowering-and-emit/LE92`, verdict AMEND, then the SPEC re-audit. Not
  `direct`, since `E323` has a SPEC.
- **Band:** none drawn.
- **What the amendment writes into `E323`'s SPEC.**
  - Step 1: the three edits of Shape R, and in the header the sentence that R4
    is reached from every annotated head.
  - Step 1 also retires `E384`'s strips if `E384` is built by then: `app-head-x`
    back to `app-head` in `cwalk-app-head` and `rw-app-disp`, `head-ty`'s
    fallback, and `expr-app`'s `(case (strip-ann head)` back to `(case head`;
    Phase 57's M18 and M19 retired, R32 to R34 re-read as lowering through R4.
  - Step 2, Phase 123: fixtures a1 (exit 7), a2 (exit 9), a3 (exit 7), g2
    (exit 7), v1 (exit 7), each byte-identical to its unannotated control s1 to s4
    under the candidate; k1 and k2 pinned at today's `higher-order application`;
    c1 at its load refusal. Mutants: the trigger left lambda-only (a3 and g2 refuse);
    `t-prim` dropped from R4's list (a1 refuses once the strips are retired);
    R4's list widened to `t-let` (k2's re-check refuses, `eta-expansion broke a
    checked` def, naming `compile-main`, since k2s does not load) and, with it,
    `etd-head-lam?` left lambda-only (k2 is not re-checked and refuses at
    lowering instead), which falsifies decision 4.
  - The catalog and ledger rows of `E323` gain one clause: *an annotation over a
    variable, global, primitive or application head is dropped by R4 wherever it
    stands, and every global it changes is re-checked*.
- **Size:** in `lib/`, about 4 lines changed in the new `eta-def.chiral`; the
  retirement about 8 lines across `closconv.chiral` and `lower.chiral`. Gate about
  60 lines: eight fixtures and four controls of 3 to 5 lines and their rows, four
  mutants. Basis:
  the prototype's arms (`libPW/…/eta-def.chiral:78-84`, `:114-120`, `:168-175`)
  and the probes, which fix every fixture's text and value.
- **Blocking condition:** `E323`'s own (`E328`, then `E316`).
- **Related:** [[arcs/parts/lowering-and-emit-LE57]],
  [[arcs/parts/lowering-and-emit-LE79]], [[arcs/parts/lowering-and-emit-LE90]],
  [[arcs/parts/lowering-and-emit-LE91]], [[banks/erasure]].
- **Residue for the orchestrating session.**
  - A let or case head at a non-variable argument, k1, is refused at
    `expr-app`'s `_` arm whether or not it is annotated (`lower.chiral:336`), and
    `E323` leaves it as *"today's refusal"* (E323 SPEC `:483-484`). No row in this arc holds it; under the 2026-11-22 direction one
    is owed.
  - `E384`'s residue 3 (`E384` SPEC `:436-439`) is answered by this fold; its
    text can point here at the next touch of that SPEC.
  - The GHC claim in Prior art is unpinned, owed to a `research` run.
  - [[banks/erasure]] has no shard on an annotation at a head; a `doc-audit`
    after `E323`'s build.

⚑ *2026-11-22, from `E323`'s revisit (LE-38): decision 5's retirement of `E384`'s strips is refuted; `seal-erase` places an annotated head after `E323`'s pass (probes se4, se6 in `records/probes/session-5ac3cc62-e323-rev3.tar.xz`), so the strips stay, re-pinned to Phase 57 rows R40 and R41, and `E323` builds after `E384`.*
