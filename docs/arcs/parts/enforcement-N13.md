---
row: enforcement/N13
arc: enforcement
title: the preserve-check's T1 rung: `lib/evidence/interp.chiral` (109 L) and `lib/lowering/tal/eval.chiral` (187 L), both at zero importers, reach a call site and are required to agree **over the definitions that lower**, **22,395** of the 22,742 globals the peel accepts once the 347 skipped at `lib/lowering/compile-back.chiral:270-271` have left, because T0's claim is target well-typedness and says nothing about which value a well-typed body returns. ⚑ **Re-scoped 2026-09-09 by [[records/enforcement-arc]] EN-27.** This row read `so ttype's (none) routes to detection instead of the definition leaving the artifact`, and that router has nothing to route: `ttype` has zero call sites and `term->ntalty` refuses 0 of 22,742. The 347 term-level skips leave this row's reach, having no tal image to run. The convicting case is unchanged, EN-20 sitting inside the lowered set. `docs/decisions/decision-preserve-check.md` settled 2026-09-08 that a preserve-check is two rungs and was amended 2026-09-09 so the rungs stack over one program rather than partitioning it; GAP-22 is the gap this row closes; FD-20 measured every published route to a preservation claim as a function of two programs, and measured these two evaluators as the independent writers `PRINCIPLES.md` §5's rung table requires before N copies buy anything. EN-20 is the case T1 convicts and `ck-prog` accepted. ⚑ `docs/elements/catalog.md:484` E169 half (a) already describes this instrument, is minted at ledger state `design`, and no arc names it (UNS-45), so whether this row adopts E169 or mints is the design stage's
kind: tool
origin: connect
req: 2, 3
status: audited
updated: 2026-11-19
---

# enforcement/N13: the preserve-check's T1 rung

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** a source evaluator and a target evaluator run the same program
  and a gate reddens when they disagree, over the definitions that lower. The
  case the rung exists to convict is EN-20's: a well-typed target body that
  returns `0` where the source returns `30`.
- **Serves:** requirement 3 of [[arcs/enforcement-arc]], "**The check agrees
  with the compiler it checks.**", in its second half, "Agreement runs both
  ways, and [[records/enforcement-arc]] EN-20 measures a case where the check
  agrees with a compiler that is wrong" (`docs/arcs/enforcement-arc.md`,
  requirement 3). The row also lists requirement 2, whose own text says the
  floor reaching the shipping path "buys type preservation, which
  `docs/decisions/decision-preserve-check.md` already fixes as T0". T1 is the
  rung that requirement leaves uncarried.
- **Goal:** [[goals/enforcement]], condition 2, a claim the compiler makes about
  its own work carried as a value with evidence (`docs/goals/enforcement.md:29`).
  Condition 3's "running in the shipping compile" (`:34`) is touched only
  through the placement call in §5.

## 2. What the tree holds (⚑ re-taken at `b8161ab1` in §7.3)

Measured 2026-09-29 at `eaacba2`, working tree as the author left it. ⚑ Re-taken 2026-11-18 at `b8161ab1`: §7.2 carries what settled or was built since, §7.3 every citation that moved.

- **Bank:** [[banks/verification]]. Shard 9 (`docs/banks/verification.md:468`)
  is this instrument, "upper→tal behavioural coverage", DESIGN, `E169`, pairing
  `interp.chiral` with `eval.chiral`. Shard 2 (`:126-135`) is T0's side and
  reads "BUILT and ENFORCED", which `ck-prog`'s zero call sites contradict
  (residue, drift). [[banks/evidence-and-split]] adds no shard here.
- **Settled texts.** `docs/decisions/decision-preserve-check.md:16-29` settles
  two rungs over one program; `:66-70` names EN-20 as the case "T1 convicts";
  `:77-82` names the two files as the independent writers; `:119-123` sets the
  population as the definitions that reach the artifact.
  `docs/decisions/decision-self-verification.md:171-177` puts translation
  validation below L0, "per compilation".

| what exists | where | rung | reached by |
|---|---|---|---|
| the source evaluator: a trampolined big-step evaluator over its own nameless `Term` of seven constructors, `e-var`, `e-lit`, `e-lam`, `e-app`, `e-let`, `e-con` by `I64` tag, `e-case` with no default arm | `lib/evidence/interp.chiral:31-38`, driver `:75-105` | SEEDED | zero importers: `grep -rln 'evidence/interp"' lib prog tools` returns nothing |
| its op coverage: **zero**. No prim, no global, no string literal. Its header defers the whole extern face, "`e-global`/`e-prim` … the DEFERRED bridge connector (decision #2)" | `interp.chiral:17-20`; `docs/elements/specs/E15-reference-interpreter-SPEC.md:83` resolves decision 2 as a separate bridge module owned by "the bridge module + E51" | absent | nothing |
| its answer on anything it cannot run: the sentinel `(v-lit -1)`, from an out-of-range index, an unmatched case tag and every `step-stuck` | `interp.chiral:52`, `:58`, `:105` (stuck sites `:87-88`, `:92-93`) | SEEDED | nothing |
| its effect: `=>`, may diverge, no fuel | `interp.chiral:8-11`, `:68-71` | SEEDED | nothing |
| the target evaluator: fuel-bounded and total, `(-> I64 Prog Store TFn (List Val) RunR)` | `lib/lowering/tal/eval.chiral:98`, `:111-187`, fuel `:6-8` | SEEDED | zero importers, same grep |
| its op coverage: `eval-prim` defines `+ - * / %` and answers `(v-i64 0)` for every other op or operand shape | `eval.chiral:86-95`, fallbacks `:88`, `:95` | SEEDED | `eval-instr`'s `i-prim` arm, `:132-134` |
| the op names a lowered `i-prim` may carry: 16 parsed by `op-parse` and 24 byte-library rows, 40 in all, so 35 fall to the fallback | `lib/lowering/tal/erase.chiral:91-108`, `:112-142` | IMPLEMENTED | `lowerable-prim?`, `lib/lowering/compile-back.chiral:280-290` |
| `eval-instr` reads every `i-const` as `v-i64`, a `tt-str` literal's table index included, and the evaluator's entry takes no literal table | `eval.chiral:131`; the entry's signature at `:98` | SEEDED | nothing |
| a non-constructor scrutinee refuses: `r-err "case: scrutinee is not a constructor"`, so a comparison reaching `tt-case` refuses | `eval.chiral:180` | SEEDED | nothing |
| no sysface | `eval.chiral:11` | absent | the gap is empty on the lowered set, per `docs/arcs/parts/enforcement-N23.md` §2 |
| the source program: the checked `Sig`, then `specialize-singletons`, then `closconv-sig`, then the peel into `NDef` with `NCore` bodies | `lib/lowering/compile-front.chiral:369-373`; `NCore` at `lib/lowering/lowspec.chiral:38-50` | ENFORCED | every compile |
| the target program: `compile-fn` over each `NDef`, then `fold` through `opt-tfns`, before erase | `lib/lowering/compile-back.chiral:246-250`, `:253-272` | ENFORCED | every compile |
| the driver shape: a `prog/` root outside the closure that runs `compile-front` and replays `lower-defs`' loop | `prog/optimizer-census.prog:48-53`, `:154-162`, `:204-225` | ENFORCED as a gate | `tools/test/opt-census.sh` |
| EN-20's defect: `closconv`'s `arm-body` emitted `(c-lit-i 0)`; FIXED by E188, whose gate carries it as a mutant over a fixture that prints `30` against `0` | `records/enforcement-arc.md:250-258`; `lib/lowering/upper/closconv.chiral:1129`; `tools/test/samples/e188_apply_spine.prog:1-8`; `tools/test/apply-spine.sh:306-311` (M1) | ENFORCED (E188) | `apply-spine.sh`, outside dispatch |
| the kernel's own evaluator: NbE, globals and prims stuck | `lib/typing/kernel.chiral:672-690`, `:682-683` | ENFORCED as a type-checker | the kernel |
| `E169`, half (a) of which is this instrument, homed at `lowering-and-emit/LE20`; `E15`'s row is `LE19` | `docs/elements/catalog.md:489`; `docs/elements/ledger.md:155`; `docs/arcs/lowering-and-emit-arc.md:219-220` | DESIGN | nothing |

**Four readings the design turns on.**

1. **The literal EN-20 measured is born upstream of `NCore`.** `closconv-sig`
   runs before the peel: the import comment at `compile-front.chiral:21` and the
   composition at `:373`. And `arm-body` returns a `Core` (`closconv.chiral:1129`). So under
   E188's M1 the `0` is already in the `NCore` body, and a source side read at
   `NCore` evaluates it to `0` on both sides and agrees. A T1 cut at `NCore`
   cannot convict the case `decision-preserve-check.md:66-70` says T1 convicts.
   Read from source. No T1 driver exists to run the mutant under.
2. **The source evaluator can run no definition in the tree.** Its `Term` has
   no global, no prim and no string (`interp.chiral:31-38`). A body that calls
   another definition or any primitive has no image in it. Whether any of the
   22,395 lowered bodies avoids all three is unmeasured; `+` alone is a prim.
3. **Both evaluators manufacture values.** The target's `(v-i64 0)` is
   N23's measurement. The source's `(v-lit -1)` is the same shape: a stuck
   evaluation reads as a legitimate `-1`, and agrees with a target that returns
   `-1`. Across the two sides the sentinels differ, so the more likely failure
   is a false disagreement, and an unstuck source beside a `0`-fabricating
   target can agree on `0` by accident.
4. **The pair collides on names.** `v-con` is declared at `interp.chiral:28`,
   `eval.chiral:28` and `kernel.chiral:30`. `interp.chiral` also shares
   `arm-body` with `closconv.chiral:1129`, `Value` with `kernel.chiral:24`,
   `Term` with `lib/surface/syntax.chiral:18` and `eval-args` with
   `kernel.chiral:654`. Any root that imports `lowering/compile-front` and
   `evidence/interp` carries both. Measured by grep; the load or emit refusal
   is unmeasured. `lowering-and-emit/LE18` reproduces the label refusal for a
   private `helper` (`docs/arcs/lowering-and-emit-arc.md:218`).

## 3. The delta (⚑ 2026-11-18: §7.1 adds the input generator, the argument transport and the cast-site read)

What is missing once §2 is subtracted.

1. **A source evaluator that can run the source program.** Globals by lookup,
   prims by dispatch, string literals, constructors by name, a case default,
   stuck made observable as a closed result, and fuel so it terminates. None
   of it is this row's: E15's SPEC deferred the extern face and no roster row
   holds it (residue table).
2. **A target evaluator that can run the target program.** Owned by
   `enforcement/N35` (`E218`; ⚑ audit 2026-11-19, this cited the agent tier's queue until then): `eval-prim` coverage, `r-err`
   on an unknown op, a literal table. This row restates the dependency and
   claims none of it.
3. **The bridge from the source program to the source evaluator.** A total
   translation from kernel `Term` into the evaluator's term language, with the
   type-level constructors (`t-type`, `t-pi`, `t-primty`, `t-tcon`, `t-refine`)
   mapped to one inert value. This row's.
4. **A value relation across the two value languages.** Source `Value` against
   target `Val`: an integer against `v-i64`, a constructor against `v-con` by
   constructor name with fields related pointwise, a string against a `v-str`,
   and a closure related to nothing, so an entry returning a function is
   `vacuous`. This row's. The target-side read of a `v-cell` through its
   `Store` is N23's §3 item 2 and this row imports it.
5. **A verdict and a gate.** The verdict is N23's three-way sum, `agree`,
   `disagree` with the first differing entry, `vacuous` when either side is
   stuck or the result is higher-order. The gate's falsifier is E188's M1
   re-applied under the T1 driver: the gate must redden. A control row: the
   unmutated tree agrees over the corpus. A vacuity row: the count of lowered
   definitions the corpus reaches, printed and pinned.
6. **A consumer for the verdict**, which is the placement call.

**Verdict:** a real delta. Items 3 to 5 are this row's; items 1 and 2 are
preconditions owned elsewhere; item 6 is the author's. ⚑ Item 6 ruled 2026-09-29 (`records/author-calls.md:117`): the gate is this row's; §7.1 adds three items of this row's, the generator, the transport and the cast-site read.

## 4. The shapes

Three axes differ in the tree and a fourth is the author's.

### Axis 1: where the source side is read

**Shape N, at `NCore`.** The source is `fr-ok`'s `NDef` list
(`prog/optimizer-census.prog:210`), the same value `compile-back` reads.
- **Costs:** least. `NCore` has eleven constructors, first-order after
  `closconv`, and every driver already has it.
- **Forbids:** convicting EN-20 (§2 reading 1). The rung would cover
  `compile-fn` and `fold` only, and `closconv`, `specialize-singletons` and the
  peel would sit on the source side of the comparison, trusted.

**Shape K, at the checked `Sig`.** The source is the `Sig` `tot-gate` accepts,
before `specialize-singletons` (`compile-front.chiral:369-373`).
- **Costs:** the source evaluator meets higher-order values, which
  `interp.chiral` was written for (`v-clo`, `:27`). The translator of §3 item 3
  covers sixteen kernel constructors (`kernel.chiral:675-690`) against eleven.
  The driver must obtain the `Sig` and the `TFn`s from one run: today it would
  replay `compile-front`'s chain, which is the stale-copy hazard N12 measured
  for the pre-erase program.
- **Forbids:** nothing the row wants. Definitions `closconv` invents, the
  `$apply` dispatchers, have no source image and are checked only through the
  entries that call them.

**Shape NK, both cuts.** Evaluate at `Sig`, at `NCore` and at `TFn`, and
compare pairwise, so a disagreement names the stage.
- **Costs:** two translators and a third comparison.
- **Forbids:** nothing; it is K with blame localized.

### Axis 2: how the source evaluator reaches kernel terms

**Shape T, translate into its own `Term`.** `interp.chiral` keeps its term
language and imports only the prelude; a bridge module translates kernel
`Term` into it.
- **Costs:** a third writer, the translator, which can itself be wrong. Its
  error shows as a disagreement and is localized by Shape NK.
- **Forbids:** nothing. The evaluator stays independent of the compiler's data
  types, which is the independence `decision-preserve-check.md:77-82` names.

**Shape D, evaluate kernel `Term` directly.** `interp.chiral` imports
`surface/syntax` and walks the compiler's own `Term`.
- **Costs:** a rewrite of E15's module around the kernel image, and every
  change to `Term` in `lib/surface/syntax.chiral` becomes an edit here.
- **Forbids:** the name split of §2 reading 4 as a cheap fix, since the module
  then shares the kernel's namespace.

**Shape R, reuse the kernel's NbE.** Extend `eval-term` (`kernel.chiral:680`)
to unfold globals and reduce prims.
- **Costs:** an edit inside the type-checker and the closure, on the BUILD
  RULE.
- **Forbids:** the independence the decision requires: the source writer
  becomes the type-checker's evaluator, and `interp.chiral` stays unreached.

### Axis 3: where the arguments come from (⚑ ruled 2026-10-03 at `records/author-calls.md:552`: P, with W for the inputs programs produce; §7.1)

**Shape W, named entries.** A corpus of programs, each with an entry and
argument tuples, the shape `docs/arcs/parts/enforcement-N23.md` §5 chose.
- **Costs:** coverage is by reach; the vacuity row reports it.
- **Forbids:** checking a definition no entry reaches.

**Shape P, per definition.** Each lowered definition with first-order
parameters evaluated alone on arguments drawn from its type.
- **Costs:** a generator over types, and inputs no program produces.
- **Forbids:** nothing, and it is the only shape that ranges over every
  definition the decision names.

### Axis 4: where the verdict is consumed, the author's (⚑ ruled 2026-09-29 at `records/author-calls.md:117`: Arm B as this row, Arm A as `enforcement/N43`; §7.1)

**Arm A, every compile.** The source `Sig` travels into the back, the
translator, both evaluators and the verdict enter `prog/compiler.prog`'s
closure, `interp.chiral` must become `->` to be called from `opt-tfns`'s pure
path (`compile-back.chiral:246`), and the four name collisions of §2 reading 4
must be gone first. Every later edit to either evaluator owes the BUILD RULE.
Time is unmeasured; FD-55 prices a validator at 1.1x to 4x of a pass's own
time.

**Arm B, a gate outside the closure.** A root in `optimizer-census.prog`'s
shape runs the corpus. No `lib/` file inside the closure changes. A
miscompile ships in any build that skips the gate.

## 5. The call (⚑ §7.1 carries the call as ruled)

- **Chosen, Axis 1: Shape K.** Derived from the settled decision:
  `decision-preserve-check.md:66-70` says T1 convicts EN-20, and §2 reading 1
  measures that a cut at `NCore` cannot. Shape NK is deferred to a measured
  need: the first disagreement whose stage K cannot name.
- **Chosen, Axis 2: Shape T.** It keeps the source writer independent of the
  compiler's data types, which is the criterion the decision cites, and it
  leaves E15's pure core intact. D and R are refused on that criterion.
- **Chosen, Axis 3: Shape W, with the reach counted.** It is the shape N23
  chose, so one corpus serves both rows, and E188's fixture is a member by
  construction. P is deferred behind question 3 below. ⚑ Read so until 2026-11-18: `records/author-calls.md:552` ruled P over every first-order definition that lowers, and W stays for the inputs programs produce (§7.1).
- **Axis 4: Arm B, the gate.** ⚑ Read "carried, NEEDS-AUTHOR" until 2026-11-18: `records/author-calls.md:117` ruled both placements, the gate as this row and the check inside every compile as `enforcement/N43`.

**What N23 and N13 share, and what each keeps.** One corpus format and one
fixture directory, `tools/test/samples/`. One verdict sum, `agree`,
`disagree`, `vacuous`, which N23 §3 item 2 defines first. One target-side
precondition, the evaluator repair, `E218`. One target-side value read
through a `Store`, N23's. N23 keeps the target-against-target comparison per
rewrite and `M-dead`. N13 keeps the source evaluator's reach, the translator,
the cross-language value relation, and the E188 mutant as its falsifier. Two
gates, because the falsifiers differ and a gate that reddens for either reason
cannot say which. T1 compares against the folded `TFn`, which is what ships
(`compile-back.chiral:272`), so a `fold` defect reddens T1 as well; the
attribution is N23's and N24's. ⚑ 2026-11-18: the folded TFn is the TFn half of `prune-fix`'s kept pairs (`lib/lowering/compile-back.chiral:277-281`), and the attribution is `E343`'s and `E333`'s.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Where the T1 verdict is consumed: every compile, or a gate outside the closure | **RESOLVED → Arm B** | The same fork as `records/author-calls.md:116`, whose words name "a rewrite's value check". PRB-70 (`records/lenses/problems.md:986`) points out; `docs/decisions/decision-self-verification.md:175` and `docs/goals/enforcement.md:34` point in. Arm A costs more here than for N23: the source `Sig` and a now-total `interp` both enter the closure. This run leaves row 116 as written ⚑ This read NEEDS-AUTHOR until 2026-11-18. Ruled 2026-09-29 at `records/author-calls.md:117` (`:116` here, one row off since an insertion above it): the gate now, as this row, and the check inside every compile, as `enforcement/N43`, whose process `:558` places in the type checker's |
| 2 | Whether `decision-preserve-check`'s tier line moves off `ttype` | **RESOLVED → dissolved** | `records/author-calls.md:83`, `unreviewed`. The decision's text was amended 2026-09-09 (`docs/decisions/decision-preserve-check.md:31-56`) and row 83 still quotes the pre-amendment wording. This design builds against the amended text: two rungs over one program, population the lowered definitions ⚑ This read NEEDS-AUTHOR until 2026-11-18. The row stands at `records/author-calls.md:84` (`:83` now holds an unrelated row), dissolved 2026-10-03 into [[decisions/decision-preserve-check-line]]: both rungs range over the definitions that lower, the text this design builds against |
| 3 | Does T1 claim agreement over every definition that lowers, or over the definitions a named corpus reaches, with the reach counted | **RESOLVED → P, every first-order definition** | `docs/decisions/decision-preserve-check.md:21-22` reads "value agreement, over the same definitions". An evaluator needs arguments; Shape W reaches a counted subset and Shape P reaches every first-order definition at the price of inputs no program produces. A session may not narrow a settled decision's words ⚑ This read NEEDS-AUTHOR until 2026-11-18. Ruled 2026-10-03 at `records/author-calls.md:552`, verbatim *"1-5 are good"*: every first-order definition that lowers, with inputs drawn from the types where no program produces them (§7.1) |
| 4 | Adopt `E169` or mint | **RESOLVED → mint one element, which carries `E169` half (a)** | `docs/goals/README.md:32` sits an element in every arc that claims it; `docs/arcs/lowering-and-emit-arc.md:220` states that `N13` adopting it "is no competition". Half (b), the Rocq ladder, stays `LE20`'s ⚑ This read adopt `E169` until 2026-11-18. `pack.py --mint` reads two E<NN> rows from §6 and allocates a number (`tools/pack/pack.py:1386-1392`), so `--mint` has no adoption route; and the element now holds the input generator and the cast-site read, which `E169`'s text does not. §6 carries the line the minting session appends to `E169`'s rows by hand, since `--mint` appends only the two new rows (`tools/pack/pack.py:1395-1398`) ⚑ audit 2026-11-19: read "the line the mint appends" until then |
| 5 | Who extends `interp.chiral` with the extern face, observable stuck and fuel | **RESOLVED → homed** | E15's SPEC deferred it (`docs/elements/specs/E15-reference-interpreter-SPEC.md:83`); `LE19`'s "Wanted" names the header and a reach only (`docs/arcs/lowering-and-emit-arc.md:219`). Residue table ⚑ This read NEEDS A ROW until 2026-11-18: the extern face is `lowering-and-emit/LE32`, open, and fuel with a closed result is `LE19`'s widening (`docs/arcs/lowering-and-emit-arc.md:296`, `:309`); `interp.chiral` is unchanged at HEAD |
| 6 | Who repairs `eval-prim` and adds the literal table | **DEFERRED → `enforcement/N35` (`E218`)** | Minted, design audited, SPEC in progress: a halt beside `r-err`, a `v-bytes` value, the literal table as a `tal-eval` parameter (`docs/arcs/parts/enforcement-N35.md` §5, Axes 1 to 3). Not re-claimed here. ⚑ This read "the queue's E4 fold-in", citing the agent tier, until 2026-11-18 |
| 7 | Whether the name collisions block a driver | **DEFERRED → `lowering-and-emit/LE18`** | Label mangling is `E154`'s. Until it lands, a prefix rename in `interp.chiral` is the cost every root importing both pays, the `tck-` precedent at `5b4fb71` ⚑ 2026-11-18: `E343` step 1 renames `eval.chiral`'s colliding four, `r-ok`, `r-err`, `r-oot` and `v-con` (`docs/elements/specs/E343-rewrite-check-SPEC.md:139-148`); `interp.chiral`'s collisions stand (§7.3) ⚑ audit 2026-11-19, measured: a root importing `evidence/interp` beside `typing/kernel` refuses at load, `data redeclared: Value`, and beside `surface/syntax`, `data redeclared: Term`. The bridge imports both by Shape T, so this element prefixes `interp.chiral`'s five colliding names first, `E343` step 1's precedent, unless `E154`, `LE19` or `LE32` has done it (§8) |
| 8 | Whether the gate takes a suite phase number | **RESOLVED → a phase number, a native judge** | A green gate takes the first free phase number (`records/author-calls.md:73`; `:117`'s derivation, option 5); every gate is chirality (`:546`), a judge `.chiral` with `.port` crossings (`:698`); `opt-census.sh` retires under `E344`. ⚑ This read `not-a-phase:` on `opt-census.sh`'s route until 2026-11-18 |
| 9 | Whether T1 reaches below tal | **RESOLVED → no** | `tal-eval` runs the pre-erase `TFn`; erase and emit are outside this rung, which `docs/decisions/decision-self-verification.md:172-173` calls the single trusted drop |

Decisions 1 and 3 set `status: blocked`. Items 3 to 5 of §3 are designable
before either ruling; the vacuity row's meaning waits on decision 3 and the
consumer on decision 1. ⚑ Both ruled; since 2026-11-18 nothing blocks and the design stands `draft`.

## 6. The mint packet (⚑ rewritten 2026-11-18 at its old length; it read "Elements: none minted. The row adopts `E169`, half (a)")

- **Elements: one.** The translator, the generator, the value relation, the cast-site
  read, the verdict and the gate constrain each other: the generator draws what the
  relation can transport, the relation decides which runs are `vacuous`, the cast arm
  blames a site the verdict reads as `disagree`, and the E188 mutant and the cast
  mutants decide whether any of it convicts. It carries `E169` half (a); the minting session appends by hand, `--mint` writing only the two rows below,
  to `E169`'s rationale cell at `docs/elements/catalog.md:489` and its ledger row at `docs/elements/ledger.md:156`: "Half (a) is
  carried by the T1 rung's element (enforcement/N13). Half (b) stays LE20's." The
  evaluator repairs stay separate rows, each with other consumers: `N35` (`E218`) on
  the target side, `LE19` and `LE32` on the source side.
- **Band:** none; bands are advisory (`docs/decisions/decision-lane-split.md:40-49`),
  so `--mint` takes the next number free tree-wide.
- **Catalog row:**
  `| E<NN> | **The preserve-check's T1 rung: the source program and the program the compiler ships agree in value over every first-order definition that lowers, and every written cast is read at its site.** The source is read at the checked Sig and translated into interp's own Term; the target is the TFn half of prune-fix's kept pairs, run by tal-eval (lower-eval once E330 lands); arguments are drawn from each parameter's type where no program produces them and taken from a named corpus where one does; a value relation across the two value languages answers agree, disagree with the first differing input, or vacuous by named class and owner; tal-eval's i-cast arm tests each cast's value against its target and blames the site. A native judge on E208's floor, with a phase number and a residue file, reddens on a disagreement, a cast blame or an unlisted vacuous run; E188's M1 and two cast mutants must redden it. Carries E169 half (a). Rests on E218, E345, E343 step 1, LE19, LE32 and LE33, the Sig accessor | Not built. No lib/ file inside the compiler closure changes | OURS (lib/evidence/interp.chiral E15, lib/lowering/tal/eval.chiral E18, prog/optimizer-census.prog and the round root E344's prog/tfn-census.prog replaces it with); the preservation routes and translation validation (FD-20, FD-55); blame at a cast (FD-17) | SH |`
- **Ledger row:**
  `| E<NN> | t1-agree | design | Preserve-check T1 rung: translator from the checked Sig into interp, value relation, generator over first-order types beside a named corpus, i-cast site read in tal-eval, interp's five load-colliding names prefixed, native judge with phase and residue; carries E169 half (a); in-compile half is enforcement/N43 | enforcement/N13 | SH |`
- **Size and closure.** Basis: `prog/optimizer-census.prog`, 225 lines for a root of this
  shape, and `E344`'s round root, 107 lines (`docs/elements/specs/E343-rewrite-check-SPEC.md:233`); `interp.chiral`, 109 lines for seven term forms; `E343`'s SPEC for the gate's form.

  | file | change | lines | inside `prog/compiler.prog`'s closure |
  |---|---|---|---|
  | `lib/evidence/t1-bridge.chiral` (new) | kernel `Term` to `interp`'s `Term`; the value relation, both directions; the generator over first-order kernel types | 250 to 350 | no |
  | `lib/lowering/tal/eval.chiral` and its consumers | the `i-cast` arm's test, the blame result in `RunR` and `ER`, and the data table beside `E218`'s literal table, after `E345`, `E218` and `E343` step 1; a blame arm and the table argument in each consumer, `prog/e263-n-ary-return.prog`, `tools/test/samples/e314/e314_eval.prog`, the `M23.old` and `M23.new` needle, `E218`'s probe and `E343`'s run module, the form `E218`'s SPEC Step 2 gives `ev-halt` | 50 to 90 | no; two importers, both outside |
  | `prog/t1-agree.prog` (new) | the subject: follows `ca-round`'s rounds, runs both sides per definition and per corpus entry, prints each run | 200 to 280 | no |
  | `prog/gate-t1-agree.chiral` and its front end `tools/test/t1-agree.sh` (new) | the native judge on `E208`'s floor, a phase number, a residue file in `E332`'s form, its build front end in `E343`'s form | 150 to 250 | no |
  | `tools/test/samples/t1/` (new) | the corpus beside `e188_apply_spine.prog`, and the cast mutants' fixtures | 2 to 5 files | no |
  | `lib/evidence/interp.chiral` | its five names that collide at load prefixed (§5 question 7), unless `E154`, `LE19` or `LE32` has done it first; `LE19` and `LE32` make every other edit | 10 to 20 | no; zero importers |
  | `lib/lowering/compile-front.chiral` | none from this element; the residue row at `:311` exposes the Sig before `specialize-singletons` | 0 | **yes**, that row owes the BUILD RULE |
  | `lib/lowering/compile-back.chiral` | none; Arm A is `enforcement/N43`'s | 0 | yes, untouched |

  No file inside the closure changes, and this element owes no BUILD RULE cycle.
- **Related:** [[banks/verification]] shards 2 and 9 · [[decisions/decision-preserve-check]] ·
  [[decisions/decision-preserve-check-line]] · [[records/findings]] FD-17, FD-20, FD-55, FD-186 ·
  [[records/enforcement-arc]] EN-20, EN-27, EN-89 · GAP-22 · UNS-45 · PRB-70 · `enforcement/N8`,
  `N14`, `N15`, `N23`, `N24`, `N35`, `N43`, `N86` · `lowering-and-emit/LE18`, `LE19`, `LE20`, `LE32`, `LE33` · [[decisions/decision-census-gates]] ·
  E15, E18, E154, E169, E188, E208, E218, E256, E263, E264, E330, E332, E333, E343, E344, E345

Every `E#` named here is minted; `E<NN>` is the number `pack.py --mint` allocates.

## Residue

### Needed and unrostered

Grepped 2026-09-29 over `docs/arcs/*-arc.md` for `interp`, `interp.chiral`,
`reference interpreter`, `bridge connector` and `Sig`. The rows naming the
source evaluator are `lowering-and-emit/LE19`, `LE20` and `enforcement/N8`,
`N13`; none holds its extension. `E218` holds the target
evaluator repair and `lowering-and-emit/LE33` N12's pre-erase program function; neither is repeated.

| needed | evidence | arc it belongs to |
|---|---|---|
| `interp.chiral` gains the extern face: globals by lookup, prims by a pure dispatch, string literals, constructors by name, a case default | `lib/evidence/interp.chiral:17-20`, `:31-38`; `docs/elements/specs/E15-reference-interpreter-SPEC.md:83` defers it to "the bridge module + E51", and E51 is the sys path | lowering-and-emit, beside `LE19` (E15's row) ⚑ 2026-11-18: rostered as `lowering-and-emit/LE32`, open (`docs/arcs/lowering-and-emit-arc.md:309`) |
| `interp.chiral` answers a closed result where it answers `(v-lit -1)` today, and carries fuel so it is `->` and total | `interp.chiral:52`, `:58`, `:105`; `=>` at `:68-71`; the target side's fuel shape at `lib/lowering/tal/eval.chiral:6-8` | lowering-and-emit, the same row ⚑ 2026-11-18: rostered as `LE19`'s widening (`docs/arcs/lowering-and-emit-arc.md:296`), unbuilt; `interp.chiral` is unchanged since `c6e2c5da` |
| one compiler function returning the checked `Sig` beside the program it lowers to, so a T1 driver reads both from one run | `lib/lowering/compile-front.chiral:369-373` returns only the bridged `FR`; extends N12's pre-erase item, rostered with it as `lowering-and-emit/LE33`, open (`docs/arcs/lowering-and-emit-arc.md:310`) | lowering-and-emit, inside the closure ⚑ 2026-11-18, narrowed: `E256`'s split gives `front-load` (`lib/lowering/compile-front.chiral:519-529`), answering the Sig after `specialize-singletons` and `seal-erase`, and `front-round` (`:557-558`) the program from it, so one load yields both; the Sig `port-gate` accepted, before `specialize-singletons`, stays local to `front-load` and is what this row still owes |

### Drift against the brief and the row

- The row cites E169 at `docs/elements/catalog.md:484`. It sits at `:489` in
  the working tree; `:484` is `E153`.
- The row reads "no arc names it (UNS-45)". UNS-45 is `ruled` since
  2026-09-18 and `E169` is homed at `lowering-and-emit/LE20`
  (`records/lenses/unspoken.md:619-631`).
- The row reads "The convicting case is unchanged, EN-20 sitting inside the
  lowered set". EN-20 is `FIXED` by E188 (`records/enforcement-arc.md:252`);
  what survives is E188's M1 mutant. And the literal sits upstream of `NCore`
  (§2 reading 1), so it convicts only a cut at the `Sig`.
- `decision-preserve-check.md:79` reads "`interp.chiral` evaluates `Core`". It
  evaluates its own seven-constructor `Term` (`interp.chiral:31-38`), which
  holds no global and no prim.
- `records/author-calls.md:83` quotes the decision's pre-amendment text; the
  decision carries the correction at `:31-56`.
- [[banks/verification]] shard 2 reads "BUILT and ENFORCED" for
  `preserve-check` (`docs/banks/verification.md:130`); `ck-prog` has zero call
  sites since PRB-70. A `doc-audit` item. ⚑ Settled by 2026-11-18: the shard reads "BUILT, UNADOPTED" (`docs/banks/verification.md:126`).
- The brief's item 3 asks what `interp.chiral` does on an unknown op. It has no
  op dispatch to be unknown to; every unrunnable shape becomes the `-1`
  sentinel (§2 reading 3).
- This run took the row's 22,395 as given; `enforcement/N14` owns the
  instrument that would.

### Unmeasured

- How many of the 22,395 lowered bodies call a prim, a global or a string, so
  how much of the lowered set the source evaluator reaches before its repair.
- Whether the four name collisions refuse at load or at emit. ⚑ Measured 2026-11-19: at load (§5 question 7, §8).
- E188's M1 run under a T1 driver: §2 reading 1 is read from source.
- The wall and memory cost of either placement.

## 7. As ruled, and the tree at `b8161ab1`

The rulings, each read for its own subject. `records/author-calls.md:117`, ruled
2026-09-29, verbatim *"Gate now plus a check inside every compile *on the map
queued* obviously."* Its subject is where a value-agreement check runs: the gate
is this row's, and the check inside every compile is `enforcement/N43`'s
(`docs/arcs/enforcement-arc.md:597`), whose process `records/author-calls.md:558` places in the type
checker's and whose T1 half it leaves unplaced. `:552`, ruled 2026-10-03,
verbatim *"1-5 are good"*, is T1's population: every first-order definition that
lowers, inputs drawn from the types where no program produces them. `:84`,
dissolved 2026-10-03 into [[decisions/decision-preserve-check-line]]: both rungs
range over the definitions that lower. `:73`, `:546` and `:698`: a gate takes a
phase number, and its judge is chirality, written as `.chiral` with `.port`
crossings. §5 cites `:116` and `:83`; an insertion above them moved each one row
down, and `:83` now holds an unrelated row.

The obligation beside the rulings: `E345` (`enforcement/N15`, minted at
`b8161ab1`) writes an `i-cast` at every argument-list narrowing and every
word-to-data case, lowers it in `eval` to the identity, and leaves this row the
read at each cast site (`docs/arcs/parts/enforcement-N15.md:259`, `:267`, `:314`,
`:338-343`).

### 7.1 The call as ruled

1. **Axis 1, Shape K.** Unchanged. `E256` split the front:
   `front-load` (`lib/lowering/compile-front.chiral:519-529`) answers the Sig after
   `specialize-singletons` and `seal-erase`, and `front-round` (`:557-558`) the
   program from it, round by round under `ca-round`
   (`lib/lowering/compile-all.chiral:33-69`). The driver follows those rounds,
   as `E344`'s census does. The cut stays before `specialize-singletons`, at the
   Sig `port-gate` accepted, which `front-load` keeps local. The residue row at
   `:311` owes it. A cut at `front-load`'s Sig would put two more passes on the
   source side, trusted, and is refused as a stand-in.
2. **Axis 2, Shape T.** Unchanged. The kernel `Term` has seventeen constructors
   (`lib/surface/syntax.chiral:22-39`); `t-row` joins the type-level forms the
   translator maps to one inert value.
3. **Axis 3, P with W.** Every first-order definition that lowers runs on
   arguments drawn from its parameter types at the checked Sig. A definition with
   a function-typed parameter falls outside the ruling's words and is checked
   through the corpus entries that reach it, counted.
   - **The draw** is a fixed enumeration, so the verdict is a function of the
     tree: the integers 0, 1, -1 and the two `I64` extremes; the empty and a
     one-character `Str`; the empty and a one-byte `Bytes`; each data type's
     constructors to a bounded depth over those. A porttype parameter draws its
     carrier (`lib/lowering/compile-front.chiral:96-97`).
   - **A refined parameter** draws only what its atoms admit, judged by the source
     evaluator; a refinement it cannot decide leaves the definition `unreached`,
     named in the residue.
   - **The transport** turns a drawn source value into the target argument by §3
     item 4's relation read constructively: an integer to `v-i64`, a string to
     `v-str`, bytes to `v-bytes`, a constructor to `v-con` by name, fields mapped.
   - **W stays** for the inputs programs produce, in `E343`'s corpus form
     (`docs/elements/specs/E343-rewrite-check-SPEC.md:236-269`), with E188's
     fixture a member.
   - **What a disagreement means.** The source semantics defines a value for every
     input its type admits, so a target that differs on a drawn input breaks the
     agreement `docs/decisions/decision-preserve-check.md:21-22` requires, whether
     or not a program produces that input.
4. **Axis 4, Arm B.** The gate, as this row. The in-compile half, with the
   preconditions §4 Arm A lists, is `N43`'s.
5. **The cast site, from `E345`.** `tal-eval`'s `i-cast` arm tests the value in
   the source register against the cast's target before binding the destination.
   `tt-i64` takes a `v-i64`, `tt-str` a `v-str`, `tt-bytes` a `v-bytes` (`E218`,
   `docs/arcs/parts/enforcement-N35.md` §5 Axis 2), `tt-data` a `v-con` naming one
   of that type's constructors. For each argument the target makes present where
   the source's was absent or a word, the fields at that parameter's positions are
   tested the same way, recursively; `tt-word` at any depth takes any value. The
   cast's claim is the deep one, `(List word)` to `(List i64)` being one cast
   ([[decisions/decision-tal-word-top]] §0), so the test reads all of it.
   - **The failure** answers a blame result naming the TFn, the destination
     register and the target, kept apart from `r-err`. The claim is the producer's
     and the blame lands at the cast (FD-17 item 6); `J9`'s statement over `r-err`
     (`docs/arcs/parts/enforcement-N35.md:67`, `:150`) keeps its subject. T1 reads
     a blame on the target side as `disagree` whatever the source returned, so a
     wrong cast convicts where no later value differs.
   - **What the test needs**: a constructor set per data name and each field's
     parameter position. `Val`'s `v-con` carries no data name
     (`lib/lowering/tal/eval.chiral:32`, `:183-185`), and the back's `DData`
     erases a field typed by a parameter to the word
     (`lib/lowering/compile-front.chiral:100`). The table is built from the checked
     Sig's data declarations, which Shape K's driver holds, and passed to
     `tal-eval` beside `E218`'s literal table, `N35`'s Shape L1 precedent, with no
     closure edit. Every caller passes it; `E343`'s subject holds the same Sig
     through `front-round`, and its SPEC owes the argument and an arm for the blame.
     ⚑ Audit 2026-11-19: the table comes from the data declarations of the Sig each round lowers, the `ccout` Sig `bridge-sig` peels (`lib/lowering/compile-front.chiral:482-487`), and not from the checked Sig. `closconv` adds the closure sum `$clo` (`lib/lowering/upper/closconv-driver.chiral:258`); a dispatcher takes its closure as a word, so the cast before its case names `$clo`, which the checked Sig lacks. The `ccout` Sig keeps each user type's parameters and field types. `front-round` builds it inside one call (`compile-front.chiral:557-558`), so the driver and `E343`'s subject read it from `LE33`'s entry, which owes it beside the checked Sig (§8).
   - **Order.** After `E345` (the constructor and its identity arm), `E218`
     (`v-str` literals, `v-bytes`, the halt) and `E343` step 1 (the renames).
     `eval.chiral` has two importers, `prog/e263-n-ary-return.prog` and
     `tools/test/samples/e314/e314_eval.prog`, neither in the compiler closure.
   - **Falsifiers**, each pinned to the cast row alone. `M-cast-target`: `E345`'s
     lowering writes one word-to-data cast to another data type's name.
     `M-cast-id`: the arm reverted to the identity.
     ⚑ Audit 2026-11-19: `M-cast-id` reddens only a run whose cast fails, and the unmutated lowering writes no failing cast, so the cast row carries a negative fixture: TFns built in the fixture whose `i-cast` names a data type the value's constructor is not in, and a scalar target the value misses, each run under `tal-eval` and required to answer the blame. `M-cast-id` turns both into values and the row reddens; `M-cast-target` reddens it through the corpus.
   - **`fold`** copies the source's constant through a cast
     (`docs/arcs/parts/enforcement-N15.md:314`), and T1 runs the folded TFn, so a
     `fold` that drops or retargets a cast meets this arm.
6. **The relation's arms beyond §3 item 4**, the seam `N35`'s audit named
   (`docs/arcs/parts/enforcement-N35.md:170`). A source halt against `r-halt`
   agrees when both name the same trap; the source's halt comes from `LE32`'s
   prim dispatch. `v-bytes` meets the source's bytes value. A target cast blame is
   `disagree`. Source stuck, source fuel out or `r-oot` is `vacuous`, class
   `exhausted`. An op `E218` lacks is `vacuous-op`, owner `N35`; a crossing is
   `vacuous-crossing`, owner `N86` (`docs/arcs/enforcement-arc.md:1693`). The
   classes are `E343`'s (`docs/elements/specs/E343-rewrite-check-SPEC.md:263-269`),
   so one residue form serves both gates. `E263`'s n results: the lowering
   produces lists of one (`docs/elements/specs/E263-n-ary-return-call-hands-SPEC.md:253`);
   when `E264` builds, the arm relating n words to the source product it unboxes
   is owed here.
   ⚑ Audit 2026-11-19, names: `E218`'s SPEC draft names the target halt `ev-halt` beside `v-bytes`, after `E343`'s renames (its Step 2); the relation reads the names `E218` lands with. Owners: the form is `E343`'s, the owner per class is each gate's own; here `exhausted` and `unreached` (a function-typed parameter no corpus entry reaches, a refinement the source evaluator cannot decide) are this row's.
   ⚑ Audit 2026-11-19, two holes on the source side. The source's halt has no owner yet: `LE19`'s closed result names out-of-fuel and stuck and no halt, and `LE32`'s pure dispatch names none (`docs/arcs/lowering-and-emit-arc.md:296`, `:309`). The source evaluator's crossing model has no row: `LE32` is pure by its own words and `N86` models `tal-eval` alone (`docs/arcs/enforcement-arc.md:1693`), so an effectful definition stays `vacuous-crossing` after `N86` lands. Both are needed and unrostered (§8).
7. **The gate.** A native judge on `E208`'s floor, a phase number, a residue file
   in `E332`'s form. Rows: the control, the unmutated tree agreeing; the reach,
   first-order definitions run against lowered definitions in all, both printed
   and the unreached named; E188's M1 (`tools/test/apply-spine.sh:306-311`)
   re-applied under this driver, which must redden; the cast row, with
   `M-cast-target` and `M-cast-id`.
   ⚑ Audit 2026-11-19: the residue follows [[decisions/decision-census-gates]], so a stale or unowned entry blocks as an unlisted vacuous run does. The front end is shell in `E343`'s form (`tools/test/rewrite-check.sh`), building only; the judgment is the native judge's (`records/author-calls.md:545-547`).

### 7.2 What settled or was built since 2026-09-29

- `E256` built the front split above and `lower-pool`, `filter-erasable` and
  `prune-fix` (`lib/lowering/compile-back.chiral:256-280`). The program that
  ships is the TFn half of `prune-fix`'s kept pairs; the pool passes `E264`,
  `E296` and `E318` are unbuilt, and when built T1's target is what follows them.
- `E263` and `E259` built: `TFn` returns a list (`lib/lowering/tal/ssa.chiral:43`),
  `RunR`'s `r-ok` carries one (`eval.chiral:34`), and the slot face models
  `i-sget` and `i-sput` (`:212-231`). `eval.chiral` is 247 lines.
- `N35` minted as `E218`, design audited, SPEC in progress. `eval-prim2` still
  answers `(v-i64 0)` for 46 of 54 op names (`eval.chiral:99`, `:106`; measured
  in `docs/elements/specs/E343-rewrite-check-SPEC.md:64`).
- `E343` (`N23`), `E344` (`N12`), `E333` (`N24`) and `E345` (`N15`) minted, none
  built. `E344` gives `ck-prog` its first call site, T0's gate, so each rung of
  `docs/decisions/decision-preserve-check.md:16-29` gets one.
- `E330` renames `lib/lowering/tal/` to `lib/lowering/lower/` and `tal-eval` to
  `lower-eval` (`docs/elements/specs/E330-chirality-lower-defined-built-SPEC.md:418-421`);
  whichever lands first, the other follows its names.
  ⚑ Audit 2026-11-19: the move is Step 3 (`E330-chirality-lower-defined-built-SPEC.md:376-378`), `tal-eval` to `lower-eval` sits in Step 5 at `:418-422`, and Step 4 (`:403-411`) turns `lower-pool` and `lower-defs`, which this design names, into `lowering-pool` and `lowering-defs`.
- `enforcement/N86` holds the evaluator's crossing model, `N43` the in-compile half.
- `LE19` widened to fuel and a closed result and `LE32` opened for the extern
  face; `interp.chiral` is unchanged since `c6e2c5da`.
- [[goals/enforcement]] condition 3 now names this row and reads "the folder, the
  reference interpreter and native code computing one value"
  (`docs/goals/enforcement.md:46-51`).

### 7.3 Citations re-taken at `b8161ab1`

| as cited | at HEAD |
|---|---|
| `lib/lowering/tal/eval.chiral` 187 L, zero importers | 247 L; two importers, both outside the closure (§7.1 item 5) |
| `eval.chiral:98` (`tal-eval`), `:111-187` | `:130`, `:147-247` |
| `eval.chiral:86-95`, fallbacks `:88`, `:95` | `:89-106`, fallbacks `:99`, `:106`; the seal exits at `:91-96` |
| `eval.chiral:132-134` (`i-prim`), `:131` (`i-const`), `:180` (scrutinee) | `:168-170`, `:167`, `:240` |
| `eval.chiral:28` (`v-con`) | `:32`; `:6-8` and `:11` hold |
| `lib/lowering/tal/erase.chiral:91-108`, `:112-142`; 40 op names, 35 to the fallback | `op-parse` `:136-156`, `prim2lib-table` `:157-202`; 54 names, 46 to the fallback |
| `lib/lowering/compile-back.chiral:246-250`, `:253-272` | `opt-tfns` `:250-254`; `lower-pool` `:259-275`, `compile-fn` at `:267`; `lower-defs` `:277-281` (⚑ audit 2026-11-19: read `:268` and `:277-280`) |
| `compile-back.chiral:270-271`, `:272`, `:280-290`, `:246` | `:273-274` (the `le-skip` arm; ⚑ audit 2026-11-19: read `:272-273`), `:275`, `:289-298`, `:250-251` |
| `lib/lowering/compile-front.chiral:369-373` | `front-load` `:519-529`, `front-round` `:557-558`, `compile-front` `:559-563`; `:21` holds |
| `lib/lowering/upper/closconv.chiral:1129` (`arm-body`) | `:1063` |
| `lib/typing/kernel.chiral:24`, `:30`, `:654` | `Value` `:25`, `v-con` `:32`, `eval-args` `:753-754` |
| `kernel.chiral:672-690`, `:675-690`, `:680`, `:682-683` | `eval-term` `:775-798`, globals and prims stuck at `:785-786` |
| `lib/surface/syntax.chiral:18` | `Term` `:22-39` |
| `prog/optimizer-census.prog:48-53` | `:49-55`; `:154-162`, `:204-225`, `:210` hold |
| `docs/goals/enforcement.md:29`, `:34` | condition 2 `:40-45`, condition 3 `:46-51` |
| `docs/elements/ledger.md:155` | `:156`; `docs/elements/catalog.md:489` holds |
| `docs/arcs/lowering-and-emit-arc.md:218`, `:219`, `:220` | `LE18` `:295`, `LE19` `:296`, `LE20` `:297`; `LE32` `:309` |
| `records/author-calls.md:83`, `:116` | `:84`, `:117` |
| `docs/banks/verification.md:130` | the shard heading at `:126` reads "BUILT, UNADOPTED" |

Held at HEAD: `lib/evidence/interp.chiral` (every line cited), `lib/lowering/lowspec.chiral:38-50`,
`tools/test/apply-spine.sh:306-311`, `records/lenses/problems.md:986`,
`records/enforcement-arc.md:250-258`, `docs/decisions/decision-preserve-check.md` (each
line cited), `docs/elements/specs/E15-reference-interpreter-SPEC.md:83`.
The name collisions of §2 reading 4 at HEAD: `v-con` at `interp.chiral:28`,
`eval.chiral:32`, `kernel.chiral:32`; `arm-body` at `interp.chiral:55-59`,
`closconv.chiral:1063`; `Value` at `interp.chiral:25`, `kernel.chiral:25`; `Term` at
`interp.chiral:31`, `syntax.chiral:22`; `eval-args` at `interp.chiral:71`,
`kernel.chiral:753`.

### 7.4 Residue

- **Prior art.** Pinned: FD-20 (preservation routes), FD-55 §1 and §4 (validators
  beside a compile, corpus-bound checks outside it), FD-17 item 6 (blame at a cast),
  FD-186 (regalloc2's checker run on every generated fuzz case), FD-175 §4
  (`TNIQUICK`, QuickCheck against a noninterference property). **Owed research**:
  type-directed input generation and inputs outside a precondition, QuickCheck's
  per-type generators and conditional properties and SmallCheck's exhaustive small
  values. `records/findings.md` grepped for QuickCheck, SmallCheck, LeanCheck and
  Hypothesis: two hits, neither pinning a generator's design.
- **Owed elsewhere.** The Sig before `specialize-singletons` (residue row `:311`,
  narrowed), inside the closure, a lowering-and-emit row. `E343`'s SPEC owes the
  data-table argument and an arm for the cast blame. `E264`'s n-word arm is owed
  here when `E264` builds.
- **Unmeasured.** The first-order share of the lowered definitions; the cost of a
  full P run over every compile root, which is slice-measured before the gate
  runs whole; the refinements the source evaluator can decide.

## 8. DESIGN audit, 2026-11-19

Verdict **PASS**, at the tree of `c519768c` with the working tree as other sessions leave it. Every fix is in place, on the line it corrects or on a ⚑ line of its own below line 311, so no cited line moved (`enforcement-N13.md:8-9`, `:245`, `:309-311` are the ones the tree cites).

- **Citation truth.** The §7.3 re-take holds at HEAD except three `compile-back.chiral` lines, fixed in its table. Fixed elsewhere: §7's `:558` resolved into `enforcement-arc.md`, where it is `N4`; it is `records/author-calls.md:558`. §5 question 4 and §6 said the mint appends to `E169`'s row, and `--mint` appends only the two new rows (`tools/pack/pack.py:1395-1398`). The `E330` citation named Step 5 alone (§7.2 note).
- **Tier.** §3 item 2, §5's shared paragraph and the residue rows `:304-305` and `:311` pointed at the agent tier's queue. They now name `E218` and `lowering-and-emit/LE33`, which already held those items.
- **Measured.** A root importing `evidence/interp` beside `typing/kernel` refuses at load with `data redeclared: Value`, and beside `surface/syntax` with `data redeclared: Term` (`bin/chirality check` through `tools/contain/contain.sh`, peak 14 MB). Shape T's bridge imports both, so the prefix rename of `interp.chiral`'s five colliding names is this element's first edit, `E343` step 1's precedent. §6's size table read zero lines for `interp.chiral`.
- **The cast arm.** The data table comes from the Sig each round lowers, since `$clo` exists only there (§7.1 item 5 note). The cast row gains a negative fixture, without which `M-cast-id` could not redden.
- **Packet.** One section; both rows on their own lines, in backticks, each starting `| E<NN> |`. The size table now lists the consumers the blame arm touches, the gate's front end and the rename. The catalog row names `LE33` and `E343` step 1 among what it rests on.
- **Position sweep.** It does not apply. The element is a gate outside the closure, run on values the compiler built; it parses no outside input, and nothing it builds reaches an artifact.
- **Prior art.** FD-17 item 6, FD-20, FD-55 §1 and §4, FD-175 §4, FD-186. Research still owed: type-directed input generation (QuickCheck's per-type generators and conditional properties, SmallCheck's exhaustive small values). Grepped `records/findings.md` for QuickCheck, SmallCheck, LeanCheck, Hypothesis and property-based: nothing pins a generator's design. A `revisit` follows if that research moves §7.1 item 3's draw.
- **Needed and unrostered.** A source-side halt in `LE19`'s closed result or `LE32`'s dispatch. A source-side crossing model, which neither `LE32` (pure) nor `N86` (`tal-eval` only) holds. `LE33` returning the round's `ccout` Sig beside the checked Sig.
- **Owed after the mint, by hand.** The `E169` line of §6 goes to `docs/elements/catalog.md:489` and `docs/elements/ledger.md:156`. `LE20`'s "Wanted: half (a)" (`docs/arcs/lowering-and-emit-arc.md:297`) is then carried by this element, and [[banks/verification]] shard 9 (`:468`) names it.
