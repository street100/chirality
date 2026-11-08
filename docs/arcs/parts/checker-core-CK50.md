---
row: checker-core/CK50
arc: checker-core
title: a constructor argument's refusal reaches the user as itself
kind: law
origin: new
req: 1, 6
status: draft
updated: 2026-11-08
---

# checker-core/CK50: a constructor argument's refusal reaches the user as itself

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** when a constructor's type parameters stay unsolved because an argument at a
  parameter's bare field was refused, the user reads that argument's refusal. The checker's
  verdict, accept or refuse, does not change on any program.
- **Serves:** requirement 1 of [[arcs/checker-core-arc]], "Every refusal a rule of this arc can
  produce is read by an assertion": `jg-ctor-infer-params` and `jg-infer-lam` gain a reader in
  this row's gate. Requirement 6, "Every rule this arc's elements ship has a root that exercises
  it and a phase that dispatches that root".
- **Goal:** [[goals/self-hosting]], condition 5, as `checker-core/CK49` §1 cites it.
- **Claim it closes:** `records/lenses/problems.md` PRB-170, "A refusal names the cause".

## 2. What the tree holds

Measured 2026-11-08 at `HEAD` `aebc337b`, every source read through `git show HEAD:`.

- **Bank:** none names the checker's refusal path. [[banks/verification]] is the nearest
  (the arc names it) and holds no shard on refusal wording. This is a one-function defect in
  the kernel, so no bank is built for it; the census below is the shard count.

**The route.** A constructor in infer mode (`lib/typing/kernel.chiral:954`), or in check mode
against a want that is not the constructor's own `v-tcon` (`:1155`, `:1271-1279`), reaches
`solve-con-params` (`:1284`). `solve-slots` (`:1323-1339`) walks fields and arguments together;
for a field that is a bare parameter whose slot is still empty it infers the argument
(`:1337`). On `tc-ok` the slot is set (`:1339`); on `tc-err m` the reason `m` is dropped and the
walk moves on (`:1338`). `slots-all` (`:1340-1345`) turns any empty slot into `none`, and
`con-with-targs` reports `(r-judged (subj-ctor cn) (jg-ctor-infer-params))` (`:1285`), rendered
`cannot infer type parameters of <ctor>` (`lib/typing/diag.chiral:465`). When every slot is
solved, `con-check` (`:1287-1296`) re-checks every argument with `check` against the
instantiated field type (`check-con-args`, `:1297-1310`) and propagates the first refusal in
argument order (`:1307`).

**Census of catch-and-rewrap sites.** Every `((<x>-err v) body)` arm under `lib/` and `prog/`
at `HEAD` whose body does not mention `v` (scan script in the scratchpad,
`ck50/files.txt`). On the checker's path there is one.

| site | inner reason | outer reason | inner is the true cause? |
|---|---|---|---|
| `lib/typing/kernel.chiral:1338`, `solve-slots` | the argument's own `infer` refusal | `jg-ctor-infer-params` at `:1285`, when that slot stays empty | **yes** when the slot stays empty (probes t0, t2, t5, t12 below); when a later field solves the slot the inner one is not the cause, and `con-check` re-checks the argument in check mode and reports what check finds (t3, t4, t7) |
| `lib/surface/surface.chiral:476`, `row-var` | `ctx-find`'s not-found | `unknown row item <x>` | same cause, worded for the row position; outside the kernel |
| `lib/surface/surface.chiral:236`, `pr-shape` | a lowering refusal | `ks-other`, a shape class | not a refusal path: it classifies, and the refusal is reported where it arises |

Every other judgment `case` in the kernel passes its reason through unchanged:
`:968-969`, `:976-977`, `:986-987`, `:1059-1060`, `:1248-1249`, `:1473`, `:1486-1497`,
`:1514`, `:1601-1602`, `:1617-1618`, `:1634-1638`. The remaining `_` arms over judgment
results (`:1039`, `:1062`, `:1085`, `:1125`, `:1144`, `:1280`, `:1516`, `:1610-1611`) are
case-on-shape arms that originate a refusal; none discards one.

**`Reason` cannot carry a cause today.** Its ten arms (`lib/typing/diag.chiral:126-146`)
hold subjects, terms, quantities, integers, `r-skipped`'s `SkRec` chain (`:139-140`) and
`r-relayed`'s text (`:143-144`); no arm holds a `Reason`. Eight exhaustive `case`s over it,
all in `diag.chiral` (`:163`, `:212`, `:229`, `:244`, `:281`, `:296`, `:343`, `:715`), and
two gates enumerate its arms (`tools/test/arity.sh:197-232`, G1 "all ten Reason arms";
`tools/test/doc.sh:7`, `:303`). [[arcs/errors-as-values-arc]] states no rule on a cause
chain: `Reason` is "evidence-bearing arms ... each exhaustive with no `_` arm"
(`docs/arcs/errors-as-values-arc.md:118`), and the sum is [[arcs/diagnostics-arc]]'s (`:314`).

**Probes.** `bin`, `lib`, `prog` from `git archive HEAD` under
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/ck50/tree/`,
`bin/chirality-bin` sha256 `2de4de90b5a1519b…`, the binary `CK49` probed. Each is one
`bin/chirality check` under `timeout 20` and `CK49`'s 600 MB watchdog (`ck50/scripts/`);
sources in `ck50/p/`. Nothing compiled was run. Every probe opens with `CK49`'s header plus
`(data P2 ((a (type 0))) (p2 (x a) (y a)))`, `(data B2 ((a (type 0))) (b2 (x a) (y I64)))`,
`(extern e (-> (w x I64) (Tag (lam (z) 1))))` and `(def h2 (-> (w y I64) I64) (lam (y) y))`;
each constructor sits in a `case` scrutinee, so it is inferred.

| # | constructor | verdict today | the cause |
|---|---|---|---|
| t0 | `(bx (h2 e))` (`CK49` s2c) | `cannot infer type parameters of bx` | **wrong**: `e`'s type against `h2`'s `I64` domain, a mismatch |
| t2 | `(bx (lam (z) z))` | `cannot infer type parameters of bx` | **wrong**: the lambda is un-annotated, `jg-infer-lam` |
| t5 | `(bx nil)` | `cannot infer type parameters of bx` | **wrong subject**: `nil`'s parameter, `of nil` |
| t12 | `(p2 (lam (z) z) (h2 e))` | `cannot infer type parameters of p2` | **wrong**: both arguments refused, the first is `jg-infer-lam` |
| t1 | `(b2 1 "s")` | `type mismatch` | right: slot solved, `con-check` reports |
| t4 | `(p2 (h2 e) 3)` | `type mismatch` | right: slot solved by `y`, `con-check` re-checks `x` |
| t3 | `(p2 (lam (z) z) h2)` | `OK` | accepted: the lambda's infer refusal is dropped, `h2` solves the slot, check mode passes the lambda |
| t7 | `(p2 h2 (lam (z) z))` | `OK` | accepted, the other order |
| t8 | `(bx 7)` | `OK` | control |
| t11 | `(ph 1)`, `(data Ph ((a (type 0))) (ph (x I64)))` | `cannot infer type parameters of ph` | right: no field mentions `a` |
| t6 | `(bx zz)` | `unknown name zz` | right: refused before the kernel |
| t9 | `(bx)` | `cannot infer type parameters of bx` | **wrong, another defect**: an arity refusal, see §3 H1 |
| t10 | `(b2 h2)` | `b2 wrong number of arguments (expected 2, actual 1)` | right: slot solved, `con-check` reports arity |

Every verdict ran under 0.5 s and 14 MB.

**Goldens.** `git grep` over `HEAD` for `cannot infer type parameters`, `infer-params` and
`ctor-infer` under `tools/`: no hit. The string appears in `lib/typing/diag.chiral:465` and
in `docs/elements/specs/C1C2-style-round-trip-SPEC.md:285`, over `(let ((l0 nil)))`, where
`nil` has no field and so no argument refusal: that wording stays. **No gate golden or
refusal fixture under `tools/test/` pins today's wording; none moves under §5's shape.**

**Composition.** `E275` to `E279` and `E286` are specced against `kernel.chiral`; `E287` and
`E289` are minted and unspecced (`docs/elements/ledger.md`, both `design`). None edits
`solve-slots`, `slots-all`, `con-with-targs` or `con-check` (`:1271-1345`): `E277` edits
`infer-app2` (`:1074-1085`) and cites `:1385-1412`; `E278` adds `n-kcase`; `E286` works
`check-case`; `E287` the comparison sites (`:770-930`); `E289` `subsume` (`:1160-1169`) and
a read-back twin. `E277`'s SPEC reads this site once
(`docs/elements/specs/E277-dependent-seat-pure-seat-SPEC.md:809`): a field's swallowed refusal
"surfaces as a different error at `seat-none`, which the arm reports as `jg-dep-effectful`,
still the right cause". That reading keys on pass or fail, which §5's shape leaves fixed.
`E286` orders itself after `E276` and `E278` and lists the others as re-taking line numbers
at step 0 (`docs/elements/specs/E286-refined-want-pushed-through-case-SPEC.md:121`, `:431-435`).

**Prior art.** No `FD` row pins how a published checker reports an argument's failure during
implicit-argument inference. Query: `records/findings.md` headings for diagnos, refusal,
inference, bidirection; the nearest is FD-14 (a checker whose environment the check produces
stops at its first refusal, `records/findings.md:142`), which this row keeps: one refusal is
reported. Owed research, not blocking: how GHC, Lean and Agda word an argument failure inside
implicit-argument solving, and whether they wrap it in the outer context.

## 3. The delta

Two things are missing at `:1338` and `:1285`.

1. **The refusal is not kept.** `solve-slots` drops `m` at `:1338`, so when the slot stays
   empty, nothing remains to report but `jg-ctor-infer-params`.
2. **The choice is not made.** A refusal at a slot that a later field solves must still be
   dropped (t3, t7 are accepted and stay accepted); one at a slot that stays empty is the
   cause (t0, t2, t5, t12). Today nothing distinguishes the two.

The `OK`/refused verdict is right on every probe. Only the reason is wrong, on four.

**Hole found, outside this row (H1).** `con-with-targs` solves slots (`:1284`) before
`con-check` compares the argument count with the field count (`:1292`). A constructor applied
to too few arguments, with a parameter's bare field among the missing ones, reports
`cannot infer type parameters` where the cause is arity (t9; t10 shows the arity refusal when
the slot is solved). No argument was refused, so this row's shape leaves t9's wording as it is.
A roster row is owed: arity compared before slots are solved.

**Verdict:** a real delta.

## 4. The shapes

### Shape A: propagate at once
- **Form:** `:1338` returns `m`, so `solve-slots` stops at the first refused argument.
- **Costs:** about 5 lines; `solve-slots` returns a result instead of a slot list.
- **Forbids:** t3 and t7. An un-annotated lambda at a bare field whose slot a later field
  solves is accepted today and would be refused. It changes which programs check, which this
  row does not own. Rejected.

### Shape B: wrap the inner refusal in the outer one
- **Form:** an eleventh `Reason` arm holding a `Reason`, built at `:1285` from the refusal kept
  at `:1338`; rendered as `cannot infer type parameters of bx: type mismatch`.
- **Costs:** the kernel change of shape C, plus a recursive arm in a sum
  [[arcs/diagnostics-arc]] owns, eight exhaustive `case`s in `diag.chiral` (§2), and the two
  gates that enumerate every arm (`arity.sh` G1, `doc.sh`), which move. A cause-chain carrier
  for a census of one site.
- **Forbids:** nothing on verdicts. It never shows the inner reason alone.

### Shape C: keep the refusal, report it when its slot stays empty
- **Form:** `solve-slots` keeps the first refusal per slot, by field order, beside the slots.
  A later `tc-ok` at the same slot solves it and the kept refusal is forgotten. When every
  slot is solved, nothing changes: `con-check` re-checks every argument as today. When a slot
  stays empty, `con-with-targs` reports the kept refusal of the first empty slot that has one,
  and `jg-ctor-infer-params` only for an empty slot no argument was refused at (t11, t9, and
  `nil` with no fields). `diag.chiral` is untouched.
- **Costs:** about 20 to 30 lines in `kernel.chiral` (`:498`'s declare, `solve-slots`,
  `slots-all` or a sibling, `con-with-targs`). The kept `Reason` is a value already built at
  `:1337`; nothing new is evaluated, and `E289` makes the build cheap.
- **Forbids:** reporting the outer context with the inner reason. A user reading `type
  mismatch` from t0 is not told that the mismatch was found while inferring `bx`'s
  parameter; `dg-msg` prints the mismatch arm's subject alone today
  (`lib/typing/diag.chiral:335`), the same as every other mismatch.

Under C, t0 reads `type mismatch`, t2 `cannot infer an un-annotated lambda`
(`diag.chiral:439`), t5 `cannot infer type parameters of nil`, t12 `cannot infer an
un-annotated lambda`; every other probe reads as today.

## 5. The call

- **Chosen:** Shape C. The row says the refusal "reaches the user as itself"
  (`docs/arcs/checker-core-arc.md:668`), which C does and B does not. A leaves the
  verdict set and is out. C changes the reason on exactly the inputs that report
  `jg-ctor-infer-params` with a refused argument, moves no golden, and touches one file.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | propagate, wrap, or keep-and-select | RESOLVED: keep-and-select | the row's text, `docs/arcs/checker-core-arc.md:668`; A refuses t3 and t7, which check today; B adds an arm to a sum another arc owns, for one site (§2 census) |
| 2 | which refusal, when several arguments at one empty slot were refused | RESOLVED: the first by field order | `check-con-args` reports the first refusal in argument order (`kernel.chiral:1297-1310`); one order for both paths. t12 pins it |
| 3 | whether verdicts change | RESOLVED: no | a slot's kept refusal is reported only where `:1285` refuses today; t3, t7 stay `OK`. `E277`'s reading at its SPEC `:809` keys on pass or fail and holds |
| 4 | the arity-before-slots defect, t9 | DEFERRED to a new roster row (§3 H1) | it involves no refused argument; the orchestrating session opens the row |
| 5 | a cause chain in `Reason` | DEFERRED to a second rewrap site, if one appears | none exists on the checker's path at `HEAD` (§2); `r-skipped`'s chain (`diag.chiral:139-140`) is the precedent a future row would read |
| 6 | sequencing among `kernel.chiral`'s queued elements | RESOLVED: no semantic dependency; build after `E289`, re-taking lines by text at step 0 | text-disjoint from `E275`-`E279`, `E286`, `E287`, `E289` (§2 *Composition*); last in the queue so its lines are taken once |

No NEEDS-AUTHOR.

## 6. The mint packet

- **Elements:** one. Keeping the refusal and choosing when to report it constrain each
  other.
- **Not `direct`:** the defect does not fix the storage of the kept refusal (a three-state
  slot or a parallel list), and the gate is new. `design-to-spec` follows the mint.
- **Band:** `UNASSIGNED`. The checker-core arc reserves no block
  (`docs/arcs/checker-core-arc.md:25`). Next free tree-wide at `HEAD`: `E290`.
- **Catalog row:**
  `| E<NN> | **A constructor argument's refusal reaches the user as itself**: solve-slots in lib/typing/kernel.chiral keeps the first refusal of an argument at a type parameter's bare field, by field order, and con-with-targs reports it when that parameter stays unsolved, in place of jg-ctor-infer-params; a refusal at a slot a later field solves is dropped as today, and jg-ctor-infer-params stays for an unsolved parameter no argument was refused at. No verdict changes and diag is unchanged | law | how a bidirectional checker reports an argument's failure during implicit-argument inference (research owed, §2) | type-checker diagnostics | PRB-170: (bx (h2 e)) reports cannot infer type parameters of bx where the cause is a type mismatch in the argument (checker-core/CK49 s2c) | SH |`
- **Ledger row:**
  `| E<NN> | kernel | design | A constructor argument's refusal reaches the user as itself: solve-slots (lib/typing/kernel.chiral:1323-1339) keeps the refusal it drops at :1338, and con-with-targs (:1284-1285) reports it when the slot stays empty, about 20 to 30 lines | checker-core/CK50 | SH |`
- **Size:** 1 source file beside the gate. `lib/typing/kernel.chiral` about 20 to 30 lines
  changed and added; basis: `solve-slots` is 17 lines, `slots-all` 6, the `none` arm at
  `:1285` one, and the declare at `:498` one. Inside the compiler's closure, so the build rule
  runs.
- **The gate:** a check-verdict phase on `tools/test/arity.sh`'s pattern (it reads `load:`
  lines from `bin/chirality check`), one fixture per row, no compiled program run. Rows: t0
  reads `load: type mismatch`; t2 and t12 read `load: cannot infer an un-annotated lambda`;
  t5 reads `load: cannot infer type parameters of nil`; t11 reads `load: cannot infer type
  parameters of ph`; t4 reads `load: type mismatch`; t3, t7 and t8 read `OK`.
- **The mutants that must redden:** M1, today's `:1338`, the kept refusal dropped, reddens
  t0, t2, t5 and t12. M2, shape A, return the refusal at once, reddens t3 and t7. M3, keep
  the last refusal at a slot instead of the first, reddens t12 (it would read `type
  mismatch`). M4, report a kept refusal even when its slot was later solved, reddens t3 and
  t7 (a lambda's refusal where check mode passes it).
- **Related:** [[arcs/parts/checker-core-CK49]] (§5 question 6 opened this row),
  `records/lenses/problems.md` PRB-170, `E277`, `E289`.

Every `E#` named here is already minted. The arity defect (§3 H1) is owed a roster row.
