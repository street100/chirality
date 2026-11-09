---
row: checker-core/CK48
arc: checker-core
title: an inferred `case` takes the join of its arms' types, and a constructor's type parameter the same join over its arguments; an arm or argument the running type refuses widens a refinement to the least refinement holding both, or to its base
kind: law
origin: new
req: 3
status: audited
updated: 2026-11-09
---

# checker-core/CK48: an inferred `case` takes the join of its arms' types

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

Measured at `HEAD` `cc854a79`, `bin/chirality-bin` sha256 `c455d4ad46b474a3…`, with the
working tree's `lib/` and `bin/` equal to `HEAD`'s (`git diff --quiet HEAD -- bin/chirality-bin lib`).
`lib/typing/kernel.chiral` and `lib/typing/refine.chiral` last changed at `51641795` (`E276` step 1).
Every probe is one `bin/chirality check`, run one at a time under the automatic 1024 MB
containment; sources and verdicts sit beside each other as `.chiral` and `.out` under
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/ck48/p/`
(rows `j`, `k`) and `…/ck48/t/` (the two in-tree workarounds). Nothing was built and no compiled
program was run.

## 1. The obligation

- **The row:** when `infer` meets a `case`, its type is the join of its arms' types. Today it is
  the first arm's type, and a later arm that type refuses refuses the whole case (PRB-48,
  `records/lenses/problems.md:669`). After this row a later arm or default arm that checks against
  the running type `J` leaves `J` as it is, which is today's step unchanged. An arm `J` refuses,
  when `J` is a refinement `(v-refine I64 c1)` and the arm infers `(v-refine I64 c2)` or `I64`,
  widens `J` to `c1 ⊔ c2`, the least constraint `entails` reads both `c1` and `c2` below up to
  the gap §5 question 4 names, or to `I64` where that join keeps no bound. Any other refused arm refuses as today, with today's
  message. A `case` checked against a want from outside never widens.
- **The slot half, folded from `checker-core/CK58`:** a constructor's type parameter solved in
  infer mode takes the same join over the arguments at its bare fields. Today `solve-slots` fixes
  the slot at the first argument whose type infers and skips every later one
  (`lib/typing/kernel.chiral:1351`), so `(mk x 50)` with `x : (refine I64 (>= 0) (<= 9))` is
  refused (PRB-210, `records/lenses/problems.md:2810`, j13). After this row a later argument at a
  slot holding a refinement is checked against it first, today's verdict where it passes; one it
  refuses is inferred and the slot widens by the join the `case` uses. The case half alone turns
  j12, which checks today, into a refusal; with the slot half it checks (§2, census).
- **Boundary:** non-refined arm types keep today's rule: a later arm is checked against the first
  arm's type through `subsume` and `subtype` (`lib/typing/kernel.chiral:1175-1184`, `:916-942`). A
  literal stays `I64` to `infer` (`:961`), as `checker-core/CK36` §5 question 2
  (`docs/arcs/parts/checker-core-CK36.md:246`) and `checker-core/CK39` §5 question 2
  (`docs/arcs/parts/checker-core-CK39.md:228`) settled. A checked `case` at a refined want is
  `E286`'s (`checker-core/CK39`).
- **Serves:** requirement 3 of [[arcs/checker-core-arc]], "A rule the tree records as refusing
  refuses every case it claims to refuse" (`docs/arcs/checker-core-arc.md:155-156`), through the
  refusal half: the join is an upper bound of every arm and holds no fact an arm lacks, so a
  consumer one arm can violate still refuses (R1 to R4, R7, R8 in §6), and a `case` checked against
  a want keeps refusing an arm outside it (R5, the mode guard). The admitting half closes PRB-48
  and the claim `docs/definitions/status-ledger.md:229` makes for the refinement row, that "a
  comparison-guarded branch learns the bound it proves", which PRB-29
  (`records/lenses/problems.md:398`) convicts through the same mechanism.
- **Goal:** [[goals/self-hosting]], condition 4, through requirement 3.
- **Consumers:** two workarounds whose comments name this defect: `pa-min` at
  `prog/paren-audit.prog:103-109`, called at `:161`, and the route through prelude `max` at
  `tools/test/samples/e173_matcher.prog:100-105`. The roster row `checker-core/CK58`
  (`docs/arcs/checker-core-arc.md:676`) names this row's join as its operation and closes by this
  row's mint. No element waits on the row.

## 2. What the tree holds

- **Bank:** none. The arc records that "No bank holds a refraction of the judgment itself"
  (`docs/arcs/checker-core-arc.md:68`), as `checker-core/CK39` §2 read it. [[banks/erasure]]
  shard C erases a refinement at the type peel, so the joined type is checked nowhere at run time.
  A checker rule in no exposed position: no position sweep.

| what exists | where | rung | reached by |
|---|---|---|---|
| `infer` sends a `case` to `check-case` with no expected type | `lib/typing/kernel.chiral:965` | IMPLEMENTED | a `let` value (`:1101-1105`, `:1189-1193`), a function head, a scrutinee (`:1551`), a constructor argument while its type parameter is solved (`solve-slots` `:1352`) |
| `check-body` sends a `case` to `check-case` with the want | `:1171` | IMPLEMENTED | every checked `case`; after `E286`, refined wants too |
| the running type rides in `CaseSt`'s `rty`, the want in check mode and the first arm's type in infer mode, with no field telling the two apart | `CaseSt` `:433`, seeded `(cst expected none nil)` at `:1559` | IMPLEMENTED | `case-branches` `:1504`, `branch-finish` `:1547`, `finish-case` `:1565` |
| the first arm infers in the guard-narrowed, field-bound context, and its type moves to the outer context through `ensure-escapes`, refused as `jg-esc-binders` when it names a field | `proc-branch2` `:1529-1536`; `ensure-escapes` `:1492-1503` in `E276`'s four-argument form | IMPLEMENTED | the first named arm |
| every later arm is checked against the running type, and its refusal is the case's refusal | `:1537-1538` | IMPLEMENTED | PRB-48's refusal site |
| the default arm is checked against the running type, or inferred when no named arm came first | `case-with-default` `:1579-1580`, `:1576-1578` | IMPLEMENTED | `finish-case` `:1567` |
| `subtype`: a refinement below a refinement by base conversion and `entails`; a refinement below its base by forgetting; a base below a refinement only at top | `:916-942`, `c-is-top` `:1629-1631` | IMPLEMENTED | `subsume` `:1180` |
| `check-against` reads a bare literal at its point (`unann-lit` `:1676-1677`, `satisfies` `refine.chiral:127-132`) and rescues a bitwise term by `E275`'s walk | `:1678-1691` | IMPLEMENTED | `check` at a refined want |
| `Constraint`: a floor, a ceiling, holes, and symbolic facts keyed by operand level | `lib/typing/refine.chiral:13-18` | IMPLEMENTED | every refinement |
| `entails`: emptiness first, then floor, ceiling, each hole of the right outside the left's range or punched by it, the right's facts a subset of the left's | `refine.chiral:93-102`; `lo-ok` `:35`, `hi-ok` `:39`, `holes-ok` `:45-55`, `is-empty` `:63-72`, `sym-subset` `:86-89` | IMPLEMENTED | `subtype` `:924` |
| refinements are over `I64` only | `check-refine` `:1645-1657`, refused as `jg-refine-i64` | IMPLEMENTED | every written refinement |
| `base-cns` reads `I64` as `c-top` and a refinement as its constraint | `:1744-1748`; `c-top` `refine.chiral:107` | IMPLEMENTED | narrowing, `E275` |
| two sites swallow an inference refusal: `solve-slots` skips an argument whose `infer` refuses and solves its slot from a later argument; `bt-leaf` reads a refused `infer` as no range | `:1353`; `:1709` | IMPLEMENTED | constructor applications in infer mode; `E275`'s walk |
| a join of two constraints | `grep -n -i 'join\|meet\|lub\|hull' lib/typing/refine.chiral` returns nothing; the kernel's one lub is over effect rows, `row-lub` (`lib/typing/effect-row.chiral:64`, called at `kernel.chiral:758`) | absent | |

**PRB-48 reproduces at `HEAD`.** PRB-48's evidence line, verbatim, as `prb48.chiral`:
`load: cannot prove refinement`, exit 1. The mechanism, read: the scrutinee `(<i a b)` narrows both
operands (`narrow-branch` `:1787`), so the true arm's `a` infers `(refine I64 (< b))`, a symbolic
fact on `b`'s level; the false arm's `b` is narrowed to `(<= a)` and checked against the first
arm's type at `:1537`; `check-against` finds `entails` false (`sym-subset` of `(< b)` in `(<= a)`),
`b` no literal, and `E275`'s walk no ceiling, so `jg-refine-unproved` returns as the case's
refusal. FD-02's four conditions (`records/findings.md:37`) are this: a `case`, in an inferred
position, whose scrutinee narrows, whose first arm is a narrowed variable.

**Probes.** `N` is `(refine I64 (>= 0))`, `Y` is `(refine I64 (>= 5) (<= 20))`, `B` the byte
`(refine I64 (>= 0) (< 256))`. A *model* measures the join on today's binary: the first arm is
written `(the J arm)` with `J` the join §4's Shape A computes, so `infer-ann` gives the case `J`
(`:1128-1140`) and every later arm is checked against `J` exactly as Shape A leaves it.

| # | probe | today | model |
|---|---|---|---|
| j01 | PRB-48: `(let (m (case (<i a b) (true a) (false b))) m)` at `I64` | refused | **OK**, `J = I64` (facts `(< b)` and `(<= a)` share nothing) |
| j02 | j01 with the arms swapped | refused | **OK** |
| j03 | PRB-29's `mx`, `(let ((hi2 (case (<i hi sz) (true sz) (false hi)))) hi2)` | refused | **OK** |
| j04 | `x : N`, `(case (<i x 10) (true x) (false 5))`, then `need-b` | **OK** | unchanged: `5` fits `[0, 9]`, `J` stays |
| j05 | `x : N`, `y : Y`, `(case (<i x 10) (true x) (false y))`, then `need-b` | refused | **OK**, `J = [0, 20]` |
| j06 | j05 into `need-lt10 : (refine I64 (< 10))` | refused | **refused** |
| j07 | `x : N`, `z : I64`, `(case (<i x 10) (true x) (false z))` at `I64`; `j07b` into `need-b` | refused; refused | **OK**, `J = I64`; **refused** |
| j08 | `x : (<> 0) (<= 100)`, `y : (<> 0) (>= -5)`, `(case g (true x) (false y))` into `need-nz`; `j08b` into `need-lt10` | refused; refused | **OK**, `J = (<> 0)`; **refused** |
| j09 | `x : (< n) (<= 10)`, `y : (< n) (>= 0)`, `(case g …)` into `need-lt n`; `j09b` into `need-b` | refused; refused | **OK**, `J = (< n)`; **refused** |
| j10 | `(case mb ((some v) x) (_ z))`, `x : N`, `z : I64`, the default arm | refused | **OK**, `J = I64` |
| j11 | `(let (m (case g (true (cons 1 nil)) (false nil))) 0)`; `j11b` `(let (m nil) 0)` | **OK**; refused `cannot infer type parameters of nil` | j11 unchanged: the later `nil` is checked against `J` first |
| j12 | `(data P ((A (type 0))) (mk (l A) (r A)))`, `(mk (case (<i x 10) (true x) (false y)) 50)` inferred | **OK** | **refused**: `A` is solved at `J = [0, 20]` and `50` refused against it |
| j13 | `x : (>= 0) (<= 9)`, `(mk x 50)` inferred | refused | unchanged: today's rule for a refined first argument, which j12 meets |
| j14 | `x : [0, 9]`, `(case g (true x) (false (case h (true y) (false z))))`, `z : [30, 40]`, into `need-b` | refused | **OK**, `J = [0, 40]`: the outer widen infers the inner case, which widens to `[5, 40]` |
| j15 | `x : N`, `(case (<i x 0) (true x) (false 7))` at `I64`; the true arm's `[0, -1]` is empty | refused | **OK**, `J = I64` |
| j16 | `x : N`, `(case (<i x 10) (true 0) (false x))` into `need-b` | refused | **refused**: the literal first arm fixes `J = I64` |
| j17 | `(case (<i a b) (true a) (false b))` returned at `I64`, `a, b : N` | **OK** | unchanged: checked |
| j18 | j17 returned at `N` | refused | **OK**: at `HEAD` `check-against` infers the whole case (`:1683`) and the join gives `N` |
| j19 | `(mk 50 (case …))`, the case second | **OK** | unchanged: `50` solves the slot first |
| k01 | `x : N`, `(case (<i x 10) (true x) (false "s"))` inferred | refused `type mismatch` | refused `type mismatch`: `Str` joins nothing, today's refusal returns |
| k02 | `x : (<= 10)`, `y : N`, the join is top, `(let (l (cons m nil)) (len1 l))`, `len1 : (-> (List I64) I64)` | refused | **OK** at `J = I64`; at `J = (refine I64)`, top kept, refused `type mismatch` (`k02m`) |
| k03 | `x : N`, `y : Y`, `(case (<i x 0) (true x) (false y))` into `need-ge5` | refused | **OK** at `J = [5, 20]`; at the hull taken without the emptiness test, `[0, 20]`, refused (`k03p`) |
| k04 | `x : (< n)`, `y : N`, `(case g …)` into `need-lt n` | refused | **refused**, `J = I64` |
| k05 | `x : (<> 0) (<= 100)`, `y : (>= -5)`, into `need-nz` | refused | **refused**, `J = I64` |
| k06 | `(case (=i c 110) (true 10) (false 300))` returned at `B` | refused | unchanged: checked; after `E286` pushed, and a widen there would admit it |

**Census over the tree.** An s-expression walk over every `.chiral`, `.prog` and `.port` under
`lib/`, `prog/` and `tools/test/` (845 files), classing each `case` and `cond` by position and
carrying inferred-ness into a `let` body, a case's first arm and a `do`'s last step, finds **285
inferred cases**: 194 `let` values and non-final `do` steps (`elab-do` binds each by `c-let`,
`lib/surface/surface.chiral:378-396`), 63 constructor arguments, 24 nested in an inferred body or
first arm, 4 scrutinees. The rest are checked. An inferred case's type can be a refinement only when its first
arm is: a variable narrowed by an enclosing guard naming it, a variable of declared refined type, an
application whose result is refined, or a `the` at a refinement. The walk finds **zero** first arms
of the first kind and four bare-variable first arms in files holding `(refine `
(`lib/surface/parse.chiral:265`, `prog/scriba/command-loop.chiral:598`, `:1445`,
`prog/prapanca/core/flow.chiral:692`), each read: a list, a buffer, a list, a string. No def returns
a refinement and no `the` names one outside `tools/test/samples/e259/t2_carried.prog:10`, an
application at a checked position (`checker-core/CK39` §7, its 694-file walk). The gate scripts'
embedded sources holding `(refine ` are `tools/test/pretty.sh` and `tools/test/recording.sh`;
neither binds a `case` in an inferred position. So:

- **Refused today, checks after:** no root in the tree. The two workarounds would: the inline
  spellings their comments describe are refused today and check under the model, `pa_inline.prog`
  (`(let (m1 (case (<i d1 mind) (true d1) (false mind))) …)` at `prog/paren-audit.prog:161`) and
  `e173_inline.prog` (`max` at `tools/test/samples/e173_matcher.prog:110` spelled inline), each
  `load: cannot prove refinement` today and `OK` as modelled (`…/ck48/t/`).
- **Checks today, refused after:** none on today's kernel, in the tree or out of it, once the
  slot half is in. The case half alone has a class, j12: a constructor argument at a bare
  type-parameter field, inferred, whose `case` refuses today at a later arm and whose join is a
  refinement, ahead of the argument that solves the slot today. `solve-slots` (`:1353`) skips the
  refused `infer` today and solves the slot from `50` at `I64`; under the case half alone it
  solves it at the join `[0, 20]` and `con-check` refuses `50`. The slot half checks `50` against
  `[0, 20]`, is refused, infers `I64` and widens the slot to `I64`, today's slot: modelled as
  `(mk (the I64 (case …)) 50)`, `OK` (`…/ck48/a/s2m`). On today's kernel the class is then empty:
  where today's slot came from a later argument `z`, today's `con-check` checks the `case` against
  `z`'s type, and at a refined `z` that is `check-against`'s whole-term `infer` (`:1683`), which
  refuses today, so today's program passes only at a plain `z`, where the widened slot is `I64`
  again. After `E286` a residual opens, §5 question 4. The walk's 63 constructor arguments hold no
  first arm that can carry a refinement.

## 3. The delta

1. **The widen.** `proc-branch2`'s checked arm (`:1537-1538`) and `case-with-default`'s
   (`:1579-1580`) return the refusal. In infer mode, where `J` is a refinement, a refused arm instead
   infers in its own context, moves to the outer context by `ensure-escapes`, and replaces `J` by
   the join, or returns today's refusal when the arm's type joins nothing.
2. **The mode.** `CaseSt` cannot say whether `rty` is a want or a first arm's type (`:433`, `:1559`),
   and a widen in check mode is unsound: `check-body` drops the case's type (`tcr->ckr`, `:1171`),
   so a widened want would admit an arm outside it. After `E286` a refined want reaches `check-case`
   (k06), so the guard is load-bearing.
3. **The join over `Constraint`.** Nothing computes one (§2, last row). `entails` fixes the order it
   must be least in.
4. **Drop to the base.** A join with no bound is `I64` itself: `(v-refine I64 c-top)` converts to
   no `I64` under a data parameter (k02m), so a top join kept as a refinement refuses programs the
   base admits.
5. **No program that checks today changes** on today's kernel (§2, census): the widen runs only
   where today's step refused that arm, and that refusal is today's refusal of the whole inference;
   §5.1 carries the argument and the two swallowing sites.
6. **The slot join.** `solve-slots` skips a later argument at a solved slot (`:1351`), and
   `con-check` checks it at the first argument's type (`:1309`), so a refinement seated first
   refuses a later argument outside it (j13, PRB-210). The case half moves j12 into that class. A
   later argument at a slot holding a refinement is checked against it; on refusal it is inferred
   and the slot widens by item 3's join, or stays, so that `con-check` returns today's refusal.

**Verdict:** a real delta: one join in `refine.chiral`, the widen at two `case` sites and one
`solve-slots` site, a mode bit in `CaseSt`, and the gate that pins them.

## 4. The shapes

### Shape A: widen on refusal, in infer mode
- **Form:** `J` starts at the first arm's type, as today. Each later arm, and the default arm, is
  checked against `J`, as today. On a refusal in infer mode with `J = (v-refine I64 c1)`: infer the
  arm in `ctx2` (the default in `c`), run `ensure-escapes` with `jg-esc-binders`; an arm type
  `(v-refine b2 c2)` with `b2` converting to `I64` gives `c1 ⊔ c2`, a plain `I64` gives `I64`; a
  join that `c-is-top` reads top gives `I64`. Any failure of these steps returns the refusal the
  check produced. `c1 ⊔ c2`: if `is-empty c1` then `c2`, if `is-empty c2` then `c1`; else the floor
  the lower of two floors (none if either is none), the ceiling the higher, the holes those of
  either that the other also excludes (a hole of its own, or outside its range), the facts those in
  both (`fact-mem`, `refine.chiral:82-84`).
  The slot: in `solve-slots`, a later argument at a bare field whose slot holds
  `(v-refine I64 c1)` is checked against it at the field's seat; on refusal it is inferred and
  the slot becomes the same widen of `c1` by the argument's type, or stays where that infer
  refuses or yields a type outside `I64`. A slot holding anything else is skipped, as today. The
  arguments share one context, so no escape check runs.
- **Costs:** about 85 lines in two files (§6). A widened arm runs twice, a check then an `infer`; a
  `cond` chain that widens at every level costs work quadratic in its depth, since each level's
  check walks the levels below. A later argument at a refined slot is checked twice, in
  `solve-slots` and in `con-check`. Only a program refused today reaches a widen. `J` depends on the
  order of arms in two ways. A first arm that is a literal or plain `I64` fixes `J = I64` (j16),
  where the same literal later keeps a refinement through its point (j04). And the join loses
  associativity across a gap, question 4: with `a : [0, 0]`, `b : [10, 10]`, `c : [4, 6]` holing 5,
  arms in the order `a b c` give `[0, 10]`, since `c` checks against it, and `c a b` give `[0, 10]`
  holing 5, since `c ⊔ a` keeps 5 and `b` excludes it by range: into `need-ne5`, the first model
  refuses and the second checks (`…/ck48/a/o1m`, `o2m`; both refused today, `o1t`, `o2t`). Both
  orders are sound; they differ in precision.
- **Forbids:** every consumer an arm can violate (j06, j07b, j08b, j09b, k04, k05), an arm whose
  type lies outside `I64` (k01, today's message), and any widen of a want (k06 after `E286`). At
  the slot: a consumer of a field the arguments' join exceeds (`(mk x y)`, `x : [0, 9]`,
  `y : [5, 20]`, the field into `need-lt10`, modelled refused, `…/ck48/a/s4m`), and a later
  argument outside `I64` (`(mk x "s")`, today's `type mismatch`, `s5t`).

### Shape B: infer every arm, fold the join
- **Form:** each arm infers; `J` is the fold of the join over the arms' types, symmetric in their
  order.
- **Costs:** a later arm that can only be checked refuses: `nil` takes its type parameter from `J`
  today (j11 `OK`) and alone refuses (j11b), and a lambda arm refuses at `jg-infer-lam` (`:954`). A
  later arm that passes today by `check-against`'s literal point or `E275`'s rescue widens `J` to
  `I64` under B, so the inferred type of a program that checks today changes (j04's `5`), and §5.1's
  additivity is lost.
- **Forbids:** what A forbids; and programs that check today.

### Shape C: literals at their points, then the join
- **Form:** B with a literal arm read as `[k, k]` (`checker-core/CK39` Shape C).
- **Costs:** every case of literal arms in an inferred position infers a range where it infers `I64`
  today: of the 285, every `cond` of literals bound by `let` or passed to a constructor. A range
  solved into a type parameter refuses a later argument outside it (j12, j13's rule), and a range
  under a data parameter converts to no `I64` (k02m). `checker-core/CK36` §5 question 2 and
  `checker-core/CK39` §5 question 2 refused point-typed literals at `infer` for this reason.
- **Forbids:** what A forbids, plus programs that check today, unbounded in the tree.

### Shape D: widen to the base only
- **Form:** A with every widen giving `I64`.
- **Costs:** j05, j08, j09 and j14 stay refused at their refined consumers though every arm fits the
  join: whenever the arms share a bound, D answers an upper bound above the least one. It closes
  PRB-48's repro (j01) and is a stand-in for the join the row names.
- **Forbids:** what A forbids, plus j05, j08, j09, j14.

### Shape E: no kernel change
- **Form:** annotate the first arm, `(the I64 a)` (j01m), or route through a call, as
  `prog/paren-audit.prog:103-109` and prelude `max` (`lib/prelude/prelude.chiral:179-180`) do.
- **Costs:** the defect stays, every site carries its annotation, and `status-ledger.md:229`'s claim
  stays false.

**The tree does not settle the shape on its own:** A, B, D and E are each buildable on today's
kernel. It settles the order the join is least in, `entails` (`refine.chiral:93-102`), and the place
an arm's type enters the outer context, `ensure-escapes` (`:1492-1503`).

### Prior art

`records/findings.md` FD-195, pinned for this row:

- **Liquid Types** joins no types explicitly. Its `[LT-IF]` forces "the then and else expressions to
  be sub-" "types of a fresh liquid type, instead of an explicit “join” operator as" in dataflow
  analysis (CKJLIQ:410-411), and avoids the join because with function types "input type
  contravariance would" introduce disjunctions (CKJLIQ:413). The template's solution is "the
  strongest conjunction of qualifiers" (CKJLIQ:100) valid in every branch, reached by weakening
  (CKJLIQ:521); `liquid-fixpoint`'s `refineC` keeps, per constraint, the candidates `filterValid`
  proves (CKJLFSOLVE:266). Over one qualifier set that is the facts both branches carry, Shape A's
  intersection. Liquid's own `max` reaches "x ≤ ν ∧ y ≤ ν" (CKJLIQ:145) through a prover and the
  value's own equality; this domain holds no fact `ν = a`, so PRB-48's `min` joins to `I64` (j01), a
  named limit (§5, question 5). Shape A joins only `I64` refinements and leaves arrows and data to
  conversion, where Liquid's reason for avoiding a join lives.
- **Interval abstract interpretation** joins by the hull with bottom as identity: Apron's
  `itv_join` (CKJAPITV:146, "Assign a with the union of b and c") returns the other operand when one
  is bottom and otherwise takes `bound_max` of both ends (CKJAPITV:481-482), the lower end stored
  negated (CKJAPITV:24). The box join applies it per dimension (CKJAPBOX:49, :76). Shape A's
  emptiness test is that bottom case, and k03 measures what dropping it costs.
- **Bidirectional checking.** Dunfield and Krishnaswami's recipe "allows for two rules: one
  checking, one synthesizing" for case (CKJBIDIR:352), and names the synthesizing one hard: arm
  types must be compared while "the context is different in each branch" (CKJBIDIR:1429), which is
  why "dependent type theories like Coq end up requiring case expressions to be annotated"
  (CKJBIDIR:1430). The tree has both rules (`:965`, `:1171`) and meets the differing contexts with
  `ensure-escapes`. Java's conditional is the closest fit to the split: "a poly expression if it
  appears" "in an assignment context or an invocation context" (CKJJLS15:11987-11988), typed by its
  target (CKJJLS15:12004), and otherwise standalone (CKJJLS15:12008), typed by capture conversion
  "to lub(" its operands' types (CKJJLS15:12035). Shape A is the standalone rule over refinements,
  with `E286` the poly one.

## 5. The call

- **Chosen:** Shape A. It is the join the row names, least under `entails` up to one named gap
  (question 4); with the slot half it reaches only programs refused today on today's kernel; every
  program still refused keeps today's message; and its three guards, the mode bit, the drop to the
  base and the slot's check before its widen, are each measured necessary (k06, k02m, s6a). B and
  C refuse programs that check today, D is a stand-in, E leaves the defect.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | check first or infer first | RESOLVED: check first | §4 B's costs: infer first changes the type of j04 and refuses j11; check first is today's step, so the widen runs only on today's refusals (§5.1) |
| 2 | a literal arm in the widen: its point or `I64` | RESOLVED: `I64`, as `infer` reads it | `checker-core/CK36` §5 question 2 (`docs/arcs/parts/checker-core-CK36.md:246`) and `checker-core/CK39` §5 question 2 (`docs/arcs/parts/checker-core-CK39.md:228`) keep a literal at `I64` to `infer`. A literal that fits `J` keeps `J` through `check-against`'s point reading, today's step |
| 3 | the error when a widen fails | RESOLVED: the check's own refusal | every program refused today and still refused reports today's message, so no gate pinned on a message moves; k01 |
| 4 | punch the gap between two ranges | RESOLVED: no | the join is the hull, as Apron's (CKJAPITV:481-482); the domain holds holes only as written (`c-atom`'s `s-ne`, `refine.chiral:121`) and `is-empty` counts them under a size guard (`:70-72`). The gap is the one way the join fails to be least: `[0, 0] ⊔ [2, 2]` is `[0, 2]`, where `[0, 2]` with hole 1 also sits above both. Two costs follow, each a limit row in §6. The join loses associativity across a gap (§4 A, `o1m`, `o2m`). And after `E286`, a constructor whose earlier argument is such a `case` and whose later argument `z : [0, 2]` holing 1 solved the slot changes type: under `E286` alone the case is pushed at `z` and the field reads `z`; after this row the slot is the case's `[0, 2]`, `z` checks against it, and the field into `need-ne1` refuses (modelled, `…/ck48/a/g1m` refused, `g1e` at the `E286`-era type `OK`; refused at `HEAD`, `g1t`, by `check-against`'s whole-term `infer`). Punching gaps up to a size cap narrows both to gaps past the cap and leaves both standing, since the domain holds holes only as a finite list; a later argument whose declared type holds a gap hole is the trigger, and the tree holds none (§2's walk) |
| 5 | facts a value holds about itself (`ν = a`), Liquid's route to `min` and `max` | RESOLVED: not this row | it changes the inferred type of every variable occurrence, the change `checker-core/CK36` §5 question 2 refused for literals; PRB-48 needs only `I64` (j01) |
| 6 | a widened arm whose type names its own field | RESOLVED: refused, through today's refusal | the first arm refuses it as `jg-esc-binders` (`:1534`) and `E276` chose refusal for the `let` (`jg-let-escapes`, `lib/typing/diag.chiral:449`); Liquid's `[LT-LET]` drops the binder instead (CKJLIQ:417-418), a shape this tree has not taken; with no field dependence (`checker-core/CK17`) no probe reaches it |
| 7 | j12's class, a program that checks today refused after | RESOLVED: folded, the slot half | `checker-core/CK58` (`docs/arcs/checker-core-arc.md:676`) names this row's join as its operation and says this row "builds with or after" it; one join serves both, so the row carries both and `CK58` closes at the mint. The slot is checked before it widens, as an arm is, so a program whose later arguments check today keeps today's slot: `(mk x 5)` keeps `[0, 9]` and its field into `need-lt10` checks (`s6t`), where a slot always joined to `5`'s `I64` refuses it (`s6a`). Solving every refined slot at its base would change that slot's type for every such program, which question 1's rationale refuses for arms |
| 8 | the mode bit's form | DEFERRED to the SPEC | a field on `CaseSt` (`:433`, four sites) or a second constructor; either is one rule |
| 9 | the gate's home and phase | DEFERRED to the SPEC | as `checker-core/CK39` §5 question 6 |
| 10 | does `J` depend on the order of arms | RESOLVED: yes, in precision only, two named limits | check first (question 1) reads a later literal at its point and a first literal at `I64` (j16, L1), and the hull without gap holes (question 4) loses associativity (L2). Every order yields an upper bound of every arm, §5.1. Order-free shapes, B and C, refuse programs that check today (§4) |

No question here is the author's.

### 5.1 Soundness, and what checks today still checks

**Sound.** The case's value is the value of the arm that ran. An arm checked against `J` has a value
in `J`. A widened arm's type `t2` was moved to the outer context by `ensure-escapes`, so its facts
name outer levels, as `J`'s do; `c1 ⊔ c2` holds every value either holds: the floor and ceiling by
the hull, a kept hole because both exclude it, a kept fact because both carry it. And `entails` reads
both below the join under the same procedure, so every arm checked against an earlier `J` stays
below the widened one: `lo-ok` and `hi-ok` by the hull, `holes-ok` because each kept hole is
excluded by each side, `sym-subset` because the kept facts are a subset of each side's, and an empty
side by `is-empty` first. Usage is unchanged in kind: a widened arm contributes its `infer` usage,
joined as `branch-finish` joins any arm's (`:1545-1547`).

**Least.** For any `k` both sides entail: `k`'s floor sits at or below both floors, so below their
minimum, and is none if either is none; the ceiling likewise; `k`'s facts are in both, so in the
intersection. A hole of `k` is a hole or out of range on each side; when it is a hole of either, the
join keeps it. When both exclude it by range alone it lies in the gap between them, question 4.

**What checks today still checks, with the same types.** The widen is reached only where the check
of a later or default arm refused, in infer mode. Today that refusal returns from `check-case` as the
inference's refusal (`:1538`, `:1560`, `:1580`). So an inference that succeeds today takes no widen
and yields today's type, and everything built on it is unchanged. An inference that fails today can
change an enclosing verdict only where the failure is swallowed, two sites (§2): `bt-leaf` (`:1709`)
reads a failure as no range, and a range only lets `E275`'s walk admit more (`bt-band`, `bt-bor`,
`bt-shr` each answer a ceiling at most their no-range answer, `refine.chiral:191-202`); `solve-slots`
(`:1353`) solves the slot from the case where it solved it from a later argument, j12's class. The
mode bit keeps every checked case on today's path.

**The slot half.** A later argument at a refined slot is checked against the slot in the context
and at the seat `con-check` checks it in (`check-con-args`, `:1321`). Where today's application
checks, every such check passes, no slot widens, and the type is today's. Where the case half
moved the seat to an earlier `case` (j12's class), today's program passes only at a plain later
slot, since at a refined one today's `con-check` reaches `check-against`'s whole-term `infer` of the
case, which refuses (`:1683`); the plain argument refuses against the refined join, infers `I64`,
and the slot is `I64`, today's. After `E286` pushes a refined want into the case, the gap residual
of question 4 is the one way the slot's type moves. **Sound:** `con-check` checks every argument
at the final slot, as built; a widened slot is an upper bound of the slot before it, so every
argument checked before still fits.

## 6. The mint packet

- **Elements:** one. The join, the widen at its two `case` sites, the slot widen and the mode bit
  constrain each other: the widen without the bit is unsound (k06 after `E286`), the join without
  the drop to the base refuses k02, and the case widen without the slot widen refuses j12, which
  checks today. `checker-core/CK58` folds in and closes at this mint.
- **Not `direct`.** Shapes differ and the tree chooses none; questions 8 and 9 go to the SPEC.
- **Band:** `UNASSIGNED`. The arc reserves no block (`docs/arcs/checker-core-arc.md:25-31`).
- **Kernel order.** The SPEC builds after `E276` (built), `E277` (landing after the promotion lock;
  `docs/elements/ledger.md:530` reads `design` at `HEAD`), `E278` and `E279`, `E286`, `E291`, `E289`, `E290`, `E292`, `E293` and `E295`, re-taking each
  target by text. What each re-takes:

| element | what this row re-takes |
|---|---|
| `E276` | the widen calls `ensure-escapes` in `E276`'s four-argument form with `jg-esc-binders`, as the first arm does (`:1534`). No Phase 73 row moves: `tools/test/samples/e276/`'s `lt-of` puts its case at a refined want, and its later arm `(lt-of n (- n 1))` passes the check (§2's walk; no inferred case in the directory) |
| `E277` | none beyond line numbers: it changes `infer-app2`'s seat, a checked position, and its rows hold no inferred `case` (its SPEC has none) |
| `E278`, `E279` | an arm or a `J` that evaluates to `E278`'s `unresolved` (`E279`'s dropped operand) is no refinement and no `I64`, so the widen returns today's refusal, as the check does. No row of theirs holds an inferred `case` |
| `E286` | the gate's R5 needs `E286` in the base, since only its push sends a refined want to `check-case`. `E286`'s Phase 83 re-pin: MT5's red set loses A7 (`docs/elements/specs/E286-refined-want-pushed-through-case-SPEC.md` §4), since under MT5 the whole case goes to `check-against`'s `infer`, which the join answers `N` (j18). MT4's set holds: A2's and A8's bodies infer `I64` from literal arms. M0 and MT1 to MT3 hold: every row is pushed |
| `E291` | the arity comparison moves ahead of `solve-con-params` in `con-with-targs`, the function `solve-slots` serves; this row edits `solve-slots`'s solved-slot arm (`:1351`), which `E291` leaves, so both compose by text |
| `E289` | none: a failed widen returns the check's refusal, `subsume`'s `r-mismatch` among them, as built |
| `E290` | `solve-slots` keeps an argument's refusal at an empty slot (its `tc-err` arm, `:1353`); this row's edit is the solved-slot arm beside it (`:1351`), taken by text after it. An inferred case refused today only at a later arm now infers its join, so no refusal is kept for it and the slot is solved (j12). A later argument the slot widen cannot join leaves the slot as it is, so `con-check` reports the refusal `E290` does not touch. No `E290` row holds a `case` argument |
| `E292`, `E293`, `E295` | none: read-back budget, data universes, refusal text |

- **Catalog row:**
  `| E<NN> | **An inferred case takes the join of its arms' types**: a later or default arm that checks against the running type keeps it; one it refuses, in infer mode with a refinement running, infers in its own context, crosses ensure-escapes and widens the type to the join (hull of floors and ceilings, holes both sides exclude, facts both sides carry, an empty side the identity) or to I64 where the join is top; a refused widen returns the check's refusal; a checked case never widens; a constructor's type parameter takes the same join over its arguments, a later argument at a refined slot checked first and the slot widened on its refusal | law | the join of a conditional's branch types: Liquid Types' strongest common qualifiers, the interval hull, Java's standalone conditional at lub; FD-195 | internal | an inferred case took its first arm's type and refused a later arm outside it, so a let over a min of two variables could not check (PRB-48, PRB-29); prog/paren-audit.prog and e173_matcher route around it; a constructor's slot fixed at its first argument's refinement refused a later argument outside it (PRB-210) | SH |`
- **Ledger row:**
  `| E<NN> | kernel | design | An inferred case takes the join of its arms' types: refine.chiral gains c-join; proc-branch2's checked arm and case-with-default widen in infer mode; CaseSt carries the mode; solve-slots checks a later argument at a slot holding a refinement and widens the slot by c-join on refusal (checker-core/CK58 folded in). Check: admits A1 PRB-48's repro, A2 its arms swapped, A3 PRB-29's mx, A4 a [0, 20] join into a byte consumer, A5 a (<> 0) join into need-nz, A6 a (< n) join into need-lt n, A7 a default arm joined to I64, A8 a nested case widened twice, A9 an empty first arm joined to I64, A10 the e173 inline spelling, A11 an empty first arm the identity of the join into a (>= 5) consumer (k03), A12 a top join dropped to I64 under a List parameter (k02), A13 the case ahead of 50 at one slot (j12), A14 (mk x 50) with x at [0, 9] (j13), A15 (mk x y) with x at [0, 9] and y at [5, 20], its field into a byte consumer; refusals R1 the [0, 20] join into (< 10), R2 a join to I64 into byte, R3 the holes join into (< 10), R4 the facts join into byte, R5 a case pushed at byte with an arm at 300 (needs E286), R6 a Str arm against a refined first arm with today's type mismatch, R7 facts on one side only, R8 a hole on one side only, R9 A15's field into (< 10), R10 (mk x "s") with today's type mismatch; limits L1 a literal first arm fixes I64, L2 three arms across a gap join to [0, 10] in one order and [0, 10] holing 5 in another, pinned into need-ne5 (o1m, o2m), L3 a slot solved at a gap join keeps it where a later argument holding the gap hole solved it under E286 alone (g1m); controls C1 the case after the solving argument, C2 a later nil still checked, C3 a fitting literal keeps the refinement, C4 (mk x 5) keeps [0, 9] and its field into (< 10) checks (s6t); mutants, each red, sets predicted by reading: MJ1 the case widen off (A1 to A12), MJ2 the widen in check mode (R5), MJ3 floor and ceiling meet for hull (R1, R4), MJ4 facts united (R7), MJ5 holes united (R8), MJ6 the emptiness test off (A11), MJ7 top kept as a refinement (A12), MJ8 the slot widen off (A13, A14, A15), MJ9 the slot joined without its check (C4); E286's MT5 set without A7; the census of roots that check, before equal to after; gate home settled in the SPEC; BUILD RULE C1 == C2 | checker-core/CK48 | SH |`
- **Size:** 2 compiler files. `lib/typing/refine.chiral`, `c-join` and its four part-joins, about 28
  lines; `lib/typing/kernel.chiral`, the widen (`infer`, `ensure-escapes`, the join or the base,
  about 16 lines) called from `proc-branch2`'s checked arm and `case-with-default`'s (about 10), the
  mode on `CaseSt` at its four sites (about 6), the slot widen in `solve-slots`'s solved-slot arm
  (`:1351`; the check, the `infer`, the shared widen, about 14), declares (about 5): about 83
  lines. The gate after `E286`'s (`docs/elements/specs/E286-refined-want-pushed-through-case-SPEC.md`
  §3 step 1): about 400 lines over about 33 row sources and nine mutants, plus `E286`'s MT5 re-pin.
  Basis: §4 A's form against `:1338-1354`, `:1527-1583` and `refine.chiral:13-132`. Both files are inside the closure, so the
  BUILD RULE runs; the compiler's own source holds no inferred case that widens (§2's census), so
  expect `C1 == C2`.
- **Related:** [[arcs/checker-core-arc]], `checker-core/CK10` (`E9`), `checker-core/CK36` (`E275`),
  `checker-core/CK39` (`E286`), `checker-core/CK40` (`E276`), `checker-core/CK17` (`E48`),
  `checker-core/CK58` (folded in, closed at this mint), `records/lenses/problems.md` PRB-29,
  PRB-48, PRB-210, `records/findings.md` FD-02, FD-195.

### Needed and unrostered

| what | why | where it would go |
|---|---|---|
| the two workarounds, deleted and inlined once this row is built | their comments ask for it (`prog/paren-audit.prog:103-108`, `tools/test/samples/e173_matcher.prog:100-105`); the paren-audit inline spelling checks at a 636 MB peak (`…/ck48/t/pa_inline_m.out`), too heavy for a gate row | the SPEC's last step, or a follow-on edit |

## 7. Design audit, 2026-11-09

`pipeline-audit` at DESIGN level, at `2691573d`. **Verdict: PASS, minted `E307`.**
`checker-core/CK58` folds in and its roster row reads `closed`, `E307`. No blocking FLAG.
`git log cc854a79..HEAD -- lib bin` is empty, so every `lib/` line §2 read still holds on the
binary §2 probed. The arc holds no band, so the mint took the next number free tree-wide.

**What holds.** Every §2 citation was opened and says what §2 says: `infer`'s `t-case` at `:965`,
`check-body`'s at `:1171`; `CaseSt` at `:433`, seeded at `:1559`; `proc-branch2` at `:1527`, its
`ensure-escapes` at `:1534` and its checked arm at `:1537-1538`; `case-with-default` at
`:1573-1580`; `subsume` `:1175-1184`; `infer-ann` `:1128-1140`; `check-against` and `unann-lit`
`:1676-1691`; `check-refine` `:1645-1657`; `c-is-top` `:1629-1631`; `base-cns` `:1744-1748`;
`solve-slots`'s skip at `:1351`, its swallowed refusal at `:1353`; `bt-leaf`'s at `:1709`; every
`refine.chiral` span; PRB-48 at `problems.md:669`, PRB-29 at `:398`, FD-02 at `findings.md:37`,
requirement 3 at `checker-core-arc.md:155-156`. Not phantom: `grep -n -i 'join\|meet\|lub\|hull'`
over `refine.chiral` returns nothing and the kernel holds no `c-join` or widen; no bank the arc
names builds a join of refinements.

**FIXes, in place.** (1) `pa-min` sits at `prog/paren-audit.prog:103-109`, line 102 being blank.
(2) The slot half, `CK58`, folded: §1, §3 item 6, §4 A's form, costs and forbids, §5 questions 7
and 10, §5.1, and §6's elements, `E290` and `E291` rows, both rows, size and related; the
unrostered row it replaces is gone. (3) §4 A said `J` depends on arm order only at a literal first
arm. The hull without gap holes also loses associativity, measured (`o1m` refused, `o2m` `OK`),
now L2. (4) After `E286` the slot keeps a gap join where a later argument holding the gap hole
solved it, measured by model (`g1m` refused, `g1e` `OK`), now question 4's second cost and L3.
(5) The ledger row: j12 moves from limit to admit, A13, and leaves MJ1's set, since with the case
widen off its slot comes from `50` as today; MJ8 and MJ9 pin the slot half.

**The fold, decided.** The case half alone refuses j12, which checks today. Waiting on `CK58`
would leave one join written twice, and `CK58`'s row names this row's join as its operation
(`checker-core-arc.md:676`). Folded, the slot is checked before it widens, the arm's rule: models
`s1m` (j13) and `s2m` (j12) `OK`, `s3m` `OK` into a byte consumer and `s4m` refused into `(< 10)`,
`s5t` keeps today's `type mismatch`, `s6t` keeps `[0, 9]` where a slot joined without its check
refuses (`s6a`). On today's kernel no program that checks changes (§5.1).

**Soundness, hunted.** The join over-approximates both sides part by part, and each way it could
claim a bound neither side proves is a pinned row: floor and ceiling met for hull (MJ3, R1, R4),
facts united (MJ4, R7), holes united (MJ5, R8). A field fact cannot reach the join: `J`'s facts
crossed `ensure-escapes` at the first arm, the join's facts are a subset of `J`'s matched by
level, and a field sits at a level past the outer context. `ensure-escapes` refuses a field fact
at the first arm, `e1`, `case branch type mentions branch binders`; a widened arm naming a field,
`e2`, returns today's `cannot prove refinement`, the refusal Shape A keeps.

**`E286`.** MT5's red set loses A7 and keeps the rest: under MT5 A1, A3 to A6 and A8's body each
open on a literal arm, so `J` is `I64` and no widen runs; A7's arms join to `N` (j18). MT1 to MT4
act on checked cases, which the mode bit keeps off the widen. **`E276`.** The widen calls the
four-argument `ensure-escapes` as the first arm does; a `let` inside a widened arm that leaks its
binder refuses inside the arm's `infer`, which returns the check's refusal.

**Probes,** one `bin/chirality check` each, sources and verdicts as `.chiral` and `.out` under
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/ck48/a/`:
`o1t`, `o2t`, `o1m`, `g1t`, `g1m`, `s3t`, `s4m`, `s6a`, `e2` refused `cannot prove refinement`;
`s5t` refused `type mismatch`; `e1` refused `case branch type mentions branch binders`; `o2m`,
`g1e`, `s1m`, `s2m`, `s3m`, `s6t`, `e0` `OK`. Nothing was built and no compiled program was run.

**Owed outside this run.** PRB-210's `owner` names `checker-core/CK58`, which now reads `closed`
into `E307`. Next pipeline step: `design-to-spec` on `E307`.
