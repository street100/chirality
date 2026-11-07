---
row: checker-core/CK43
arc: checker-core
title: a refined seat whose operand is neither a literal nor a variable makes its refinement unresolved, so the fact is never dropped
kind: law
origin: new
req: 3
status: draft
updated: 2026-11-07
---

# checker-core/CK43: a refined seat whose operand is neither a literal nor a variable makes its refinement unresolved

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

Measured at `HEAD` `a0a5b0ef` (`lib/`, `bin/` and `prog/` unchanged since `90c57f2a`, when the
run began). Every `lib/` line is read with `git show HEAD:`. `bin/chirality-bin` is sha256
`17a6769d…`, 1,757,560 B, the binary `CK41` and `CK42` probed. Each probe is one
`bin/chirality check` of a small source over a `git archive` of `bin`, `lib` and `prog` in
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/ck43/`, verdict only, nothing run.

## 1. The obligation

- **The row:** a fact a refined seat states about an earlier argument is either checked or the
  call is refused. No argument form makes the checker drop it in want polarity.
- **Serves:** requirement 3 of [[arcs/checker-core-arc]], "A rule the tree records as refusing
  refuses every case it claims to refuse". `docs/definitions/status-ledger.md:224` records
  refinement types as sound in their symbolic part, and PRB-149's claim is "A refinement on a
  parameter is checked at every call" (`records/lenses/problems.md:2086`).
- **Goal:** [[goals/self-hosting]], condition 4, through requirement 3; [[goals/enforcement]]
  through the bounds class `E259` holds by type: c7 below reaches a CWE-787 overrun.

## 2. What the tree holds

- **Bank:** none refracts the judgment (`docs/arcs/checker-core-arc.md` §3). [[banks/attack-position]]
  Shard 1 carries the bounds class at `E259`'s seats (`docs/banks/attack-position.md:88`, the
  neighbouring row `CK41` answers); this row is the same class through a pure operand. A checker
  rule, so no position sweep.

| what exists | where | rung | reached by |
|---|---|---|---|
| a refinement's atoms are folded into a `Constraint` when the type is evaluated: a literal is a constant bound, a bare `n-var` a symbolic bound keyed by level, and anything else is dropped: a bare head that is no variable (a global, a primitive, `stuck`) at `:1555`, a neutral with a spine at `:1556`, any other value at `:1557` | `fold-atoms`, `lib/typing/kernel.chiral:1547-1557`; called from `eval-term`'s `t-refine` arm `:728` | IMPLEMENTED | every evaluation of a refined type, so every instantiation of a Pi codomain, a data field or a type argument |
| a written refinement is formed only over a literal or a bare variable | `check-refine` `:1599-1611`, `check-ratoms` `:1612-1626`, `operand-ok?` `:1594-1598`; refusal `jg-refine-opnd-form`, `lib/typing/diag.chiral:106`, rendered `:458` | IMPLEMENTED | type formation only. An instantiated operand never passes through it |
| an application substitutes the evaluated argument into the rest of the Pi | `infer-app2` `:1074-1085`, the substitution `:1084` | IMPLEMENTED | the route for C01, c03 to c05, c08, e01 |
| a want refinement is met by an inferred refinement that entails it, or by a literal that satisfies it | `check-against` `:1632-1644`; `entails`, `satisfies`, `lib/typing/refine.chiral:93`, `:127` | IMPLEMENTED | a dropped atom leaves a weaker want, so the literal `99999` satisfies it |
| `a <: {b \| c}` holds only when `c` is top | `subtype-into` `:931` | IMPLEMENTED | an unrefined `I64` meets a want whose atoms all dropped (e03) |
| a global evaluates to a stuck neutral and is never unfolded | `eval-term` `:720`, "slice 3: unfold via Sig" | IMPLEMENTED | a global constant at a refined seat is a non-operand (c03) |
| `stuck` is `n-var 0` | `:575`; `eval-case`'s fallback `:702-708` | IMPLEMENTED | a case operand today aliases the outermost binder (k6). `E278` replaces it with `n-case` and `n-unresolved`, and its `t-refine` arm poisons on an unresolved operand (`docs/arcs/parts/checker-core-CK42.md` §4 Shape A); after it a case operand is dropped like an application (CK42 v2c) |
| an effectful argument at a dependent seat refuses as `jg-dep-effectful` | `E277`, specced (`docs/elements/specs/E277-dependent-seat-pure-seat-SPEC.md:40`, `:67`) | DESIGNED | after it, every operand a refined seat takes from an earlier binder is pure, so representing or refusing it cannot reopen PRB-147. Its SPEC orders this row after it |

**Probes.** Header: `ltof : (=> (w n I64) I64 (refine I64 (< n)))`, `need-lt : (=> (w a I64)
(refine I64 (< a)) I64)`, `need0` the same with a `0` seat, `(def lo I64 5)`,
`(data Lt ((n I64)) (mk-lt (v (refine I64 (< n)))))`, `hof : (=> (w a I64) (=> I64 (refine I64
(< a))) I64)`, `g9 : (=> I64 (refine I64 (< 99999)))`, then `(def t (=> I64 I64) (lam (u) BODY))`.
The header alone checks (h01).

| # | route | BODY | today | means |
|---|---|---|---|---|
| c01 | application at a `w` seat | `(need-lt (+ u 1) 99999)` | **OK** | PRB-149's repro |
| c02 | control | `(need-lt u 99999)` | `cannot prove refinement` | |
| c03 | a global constant | `(need-lt lo 99999)` | **OK** | `:1555`, CK41's c7b |
| c04 | closed arithmetic | `(need-lt (+ 3 1) 99999)` | **OK** | a literal-only term is still no literal |
| c04b | control | `(need-lt 4 99999)` | `cannot prove refinement` | |
| c05 | a `0` seat | `(need0 (+ u 1) 99999)` | **OK** | erasure does not help; c7's seat |
| c08 | two different terms | `(need-lt (+ u 1) (ltof (+ u 2) 5))` | **OK** | both sides dropped: `x < u+2` accepted as `x < u+1` |
| c10 | the `let` form | `(let (n (+ u 1)) (need-lt n 99999))` | `cannot prove refinement` | binding the operand is the sound spelling today |
| d01 | a data index under an annotation | `(case (the (Lt (+ u 1)) (mk-lt 99999)) ((mk-lt v) v))` | **OK** | no application seat: the field's domain is evaluated with `n := (+ u 1)` |
| d01b | control | the same at `(Lt 5)` | `cannot prove refinement` | |
| d03 | a global at a data index | d01 at `(Lt lo)` | **OK** | |
| e01 | a codomain of a function argument | `(hof (+ u 1) g9)` | **OK** | `hof`'s body assumes `g` returns below `a`; `g9` returns up to 99998 |
| e02 | control | `(hof u g9)` | `type mismatch` | |
| e03 | an unrefined codomain | `(hof (+ u 1) (the (=> I64 I64) (lam (x) x)))` | **OK** | the want is `{I64 \| top}` and `subtype-into` takes it (`:931`) |
| e03b | control | the same at `u` | `type mismatch` | |
| k6 | a case operand | `(need-lt (case (<i u 3) (true 5) (false 7)) 99999)` | `cannot prove refinement` | refused only through the alias to `u`; admitted once `E278` lands (CK42 §5 question 4) |
| c06 | got polarity only | `(+ (ltof (+ u 1) 5) 1)` | OK | sound: the dropped fact weakens a result |
| c07 | the same term on both sides | `(need-lt (+ u 1) (ltof (+ u 1) 5))` | OK | sound, by the luck of both sides dropping alike; c08 shows the luck |
| c09, a02, a03, a04, a05 | admits that must stay | `(let (n (+ u 1)) (need-lt n (ltof n 5)))`; `(need-lt u (ltof u 5))`; `(+ (ltof u 5) 1)`; `(need-lt 5 3)`; `(need0 u (ltof u 5))` | OK, all five | |
| c7, c7b | memory, from `CK41` | `bbuf-new s (clamp 0) 0` then `bbuf-put s (clamp 0) bb 16 65`; the same with `lo` | **exit 65**, both | measured by `docs/arcs/parts/checker-core-CK41.md:109-110`, not re-run |

**The census.** An s-expression scan of every `.chiral`, `.prog` and `.port` under `lib/`, `prog/`
and `tools/test/` at `HEAD` (12,637 top-level forms; `/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/ck43/scripts/census.py`) reads
every `def`, `declare` and `extern` whose type is an arrow and marks a `0`, `1` or `w` binder named
inside a later `(refine …)` atom, at any depth. **17 function names, 20 refined seats**, 13 of
the names in `lib/memory/buf.chiral` and `lib/memory/mem-linear.chiral`, the rest `E259` fixtures.
They are applied at **87 sites: 1 in `lib/` (`lib/memory/buf.chiral:87`), 0 in `prog/`, 86 in
`tools/test/`. 69 pass a literal and 18 a local variable. 0 pass anything else**: no
application, no global, no case. **0 `data` declarations** name a parameter inside a refined
field, so the d-route has no site. `CK42`'s census found 0 type-level `case` (`docs/arcs/parts/checker-core-CK42.md` §3 item 5).

## 3. The delta

1. **The drop is in the evaluator, so it reaches every route.** C01 and c03 to c08 go through
   `infer-app2`'s substitution (`:1084`), d01 and d03 through a data field's domain, e01 and e03
   through a function argument's codomain. Each ends at `fold-atoms`' `_` arms (`:1555-1557`).
   A rule placed at one route leaves the others.
2. **Polarity is invisible where the drop happens.** `eval-term` builds the same value for a got
   and a want. A dropped atom weakens a got, which is sound (c06), and weakens a want, which is
   the hole (c01). No `Constraint` can mean "unknown" safely in both: an empty constraint as a
   got entails every want (`entails`, `refine.chiral:93-97`, PRB-133).
3. **No fail-closed value exists today.** A neutral built from `n-var` converts with itself, so
   two poisoned refinements would convert (c08's pattern). `E278`'s `n-unresolved` is equal to
   nothing, itself included, and its `t-refine` arm already poisons on one operand form.
4. **`CK42` widens the hole when it lands** (k6, CK42 v2c), so this rule must be in the tree no
   later than `E278`.
5. **No call site moves** (§2 census).

**Verdict:** a real delta: one predicate in `eval-term`'s `t-refine` arm, the drop arms of
`fold-atoms` retired, one refusal arm, and a gate.

## 4. The shapes

Every shape must refuse c01, c03, c04, c05, c08, d01, d03, e01, e03 and k6 after `E278`, and admit
c09, a02 to a05 and the 87 census sites.

### Shape A: an unrepresentable operand makes the refinement unresolved

- **Form:** `eval-term`'s `t-refine` arm evaluates every operand first. If each one passes
  `operand-ok?` (`:1594-1598`: a literal, or an `n-var` with an empty spine), it folds as today.
  Otherwise the type is `E278`'s `unresolved`. This generalizes `E278`'s own clause, "a
  refinement with an unresolved operand is unresolved", since `n-unresolved` fails
  `operand-ok?`: one predicate covers both rows. `fold-atoms`' three drop arms become
  unreachable and are deleted, so no silent drop remains in the text. At `infer-app2`'s argument
  check (`:1078`), a seat whose domain is `unresolved` refuses with a new arm that names the fix
  (§5 question 4). Elsewhere the refusal reads as today's `type mismatch` or `cannot prove refinement`.
- **Costs:** about 15 lines in `lib/typing/kernel.chiral` and 2 in `lib/typing/diag.chiral`.
  It also refuses the two sound probes c06 and c07, since a poisoned got is unusable too. The
  census finds 0 sites of either shape. It needs `n-unresolved`, so it builds with `E278`.
- **Forbids:** every route in §2, in both polarities, through every instantiation site. A future
  instantiation site is covered with no edit.

### Shape B: a sentinel atom that weakens a got and blocks a want

- **Form:** `fold-atoms` records an unrepresentable operand as a symbolic atom on a reserved level
  (`-1`). `entails` ignores it on the antecedent side and never proves it on the consequent side;
  `satisfies` fails on it; `c-eq` and `fact-subset` treat it as unequal to itself.
- **Costs:** a second meaning inside `Constraint`'s `sym` field that every reader must honour:
  `entails`, `satisfies`, `c-sym-atom`, `fact-mem` in `lib/typing/refine.chiral`, `c-eq`,
  `fact-subset` and `sym-atoms` in the kernel, about 25 lines over two files. `sym-atoms` quotes
  level `-1` as `t-var lvl`, one past the end, which re-evaluates to `stuck`, an alias of level 0
  today. So B needs `E278`'s `t-var -1` quote as well, after which a quote round trip
  (`ensure-escapes`, `E276`'s check) turns the got into `unresolved` anyway. A missed reader is
  a silent hole.
- **Forbids:** what A forbids in want polarity. It admits c06, which no site needs.

### Shape C: refuse at the application site by syntax

- **Form:** in `infer-app2`, an argument that is neither a literal nor a bare local variable,
  at a seat whose binder occurs in a later refinement atom (`ub-ratoms`, `:1403`), refuses.
  This is A-normal form at refined seats, the Liquid Types discipline.
- **Costs:** about the same lines as A, plus a second check at type-argument formation for d01
  and d03, which have no application seat. Every future instantiation site needs its own copy.
- **Forbids:** C01, c03 to c05, c08, e01, e03, k6. **Admits d01 and d03** unless the second
  check is written. The invariant sits beside the evaluator rather than in it.

### Shape D: evaluate a closed pure operand to a value

- **Form:** unfold a constant global through the signature, and fold a primitive over literals,
  so `lo` reads `5` and `(+ 3 1)` reads `4`.
- **Costs:** `eval-term` holds no `Sig` (`:720`); closed arithmetic is `checker-core/CK37`'s row.
- **Forbids:** nothing open: `(+ u 1)` stays a non-operand. A completeness layer over A or B
  that turns c03, c04 and d03 into checked facts. Not a soundness shape.

### Shape E: a fact keyed by the operand term

- **Form:** `Constraint` keeps `(op, Value)` facts for a pure non-operand and entails them by
  `conv`. F* admits any pure term in a refinement and hands it to its solver (FD-26, FSTARSEQ:32).
- **Costs:** the term-keyed fact and the widened operand are `enforcement/N22`'s, settled by
  PRB-79 and PRB-82 (`docs/arcs/enforcement-arc.md:576`); the linear sum is `E41`'s. `CK10`'s
  row puts the widening outside this arc (`docs/arcs/checker-core-arc.md:210`).
- **Forbids:** c01, c08; admits c07. Another arc's row.

**The tree does not settle the shape alone.** A, B and C are buildable. It does settle where a
type judgment's invariant goes: every refined type is built in one arm (`:728`), and `E278`
already chose that arm for its poison.

**Prior art.** FD-26 pins two families. DML keeps index objects pure and in a restricted language
of their own, tied to run-time values by singleton types (DMLPOPL99:223, :228); a term outside
that language does not reach an index. That is A and C. F* lets a refinement name a preceding
binder and apply a pure function to it (FSTARSEQ:32), decided by its solver. That is E.
Liquid Types' A-normal form for C is unpinned (`CK40` found no `Rondon` row,
`docs/arcs/parts/checker-core-CK40.md:440-444`). Owed to a `research` run: Rondon, Kawaguchi
and Jhala (PLDI 2008) on A-normalized arguments, and Xi and Pfenning on what DML does with a
non-index argument at an index seat.

## 5. The call

- **Chosen:** Shape A. It puts the rule where every refined type is built, so d01, d03 and e01
  are covered with no route-by-route copy, which C needs. It fails closed in both polarities
  with one predicate the kernel already holds (`operand-ok?`), where B splits one field into two
  meanings and still needs `E278`'s quote. It refuses no census site. The two sound programs it
  refuses, c06 and c07, have the `let` spelling (c09), and E would admit c07 once `N22` builds.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | refuse, or represent the term | RESOLVED: refuse (A) | representing a term is `enforcement/N22`'s term-keyed fact (`docs/arcs/enforcement-arc.md:576`; PRB-79, PRB-82) and the linear sum `E41`'s; `CK10`'s row puts the widening outside this arc (`docs/arcs/checker-core-arc.md:210`) |
| 2 | poison both polarities, or only wants | RESOLVED: both | §3 item 2: no `Constraint` value is safe as "unknown" in both, and a quote round trip already loses B's distinction; census 0 got-only sites (§2) |
| 3 | the order with `E277` and `E278` | RESOLVED: after `E277`, in one build with `E278` | `E277`'s SPEC orders this row after it (`docs/elements/specs/E277-dependent-seat-pure-seat-SPEC.md:67`); A's poison value is `E278`'s `n-unresolved`, and `E278` alone admits k6 and v2c (CK42 §5 question 4). The row's roster text already reads "with or before"; "before" would need a second fail-closed neutral (§3 item 3) |
| 4 | a new arm, or today's messages | RESOLVED: a new arm, `jg-refine-opnd-bind`, "a refinement in this seat's type names an earlier argument that is neither a literal nor a variable (bind it with let first)", read at `infer-app2`'s argument check (`:1078`) when the domain is `unresolved` | the message must name the `let` fix, as `CK41` §5 question 4 ruled for its arm; after `E276` and `E278` no other measured producer leaves an unresolved domain at a seat (CK42 §3 item 2). The constructor and higher-order routes keep `type mismatch` and `cannot prove refinement` |
| 5 | closed operands, c03, c04, d03 | DEFERRED to `checker-core/CK37` for closed arithmetic. Unfolding a constant global is a named limit, L1 | Shape D is completeness. Census: 0 sites pass a global at a refined seat; the `let` spelling checks |
| 6 | `fold-atoms`' drop arms | RESOLVED: deleted once the poison precedes them | a silent drop is the defect; unreachable arms left in place invite a future caller |
| 7 | the gate's home | DEFERRED to this element's SPEC | as `CK41` §5 question 7 and `CK42` question 7 |

No question here is the author's.

**Limit L1.** A global constant at a refined seat refuses (c03, d03) until a row unfolds constant
globals in `eval-term`. No row holds that today. `CK42` §5 question 6 names the same limit for a
case on a global.

**Composition.** *With `E278`.* One predicate replaces its `t-refine` clause. Its R4 (k4c, a case
operand at `harr-get`) is unchanged, since a written case operand still fails formation.
*With `E277`.* Its D2 test reads a binder in a refinement atom as dependent, so an effectful
argument there refuses first as `jg-dep-effectful`, and a pure one reaches this rule.
*With `E276`.* It quotes at `top` and lets an index below 0 re-evaluate. A poisoned type quotes
to `t-var -1` through `E278`, so it stays poisoned across the escape check. *With `E275`.* Its
transfer functions run on `check-against`'s refusal branch over a want that is a `v-refine`. A
poisoned want is no `v-refine`, so they never see one. *With `E84`.* The planned `bld-put` takes
the cursor at `(w c (refine I64 (< n)))` and steps it as `(+ c 1)` into a type index `(Bld s n
(+ c 1))`, not into a refinement atom (`docs/arcs/parts/memory-discipline-M4.md:597`). A does
not touch that step.

**The mutants that must redden.** **MK1**, the predicate always true (today's drop): R1 to R11
admitted. **MK2**, poison only on a neutral with a non-empty spine: R2 (`lo`), R6 (`lo` at a data
index) and R8 (the case, under `E278`) admitted. **MK3**, the rule at `infer-app2` alone (Shape C
as a stand-in): R5 and R6 admitted. **MK4**, the poison also on a bare variable: A1, A2, A3 and A5
refused, and the census sites with it.

## 6. The mint packet

- **Elements:** one. The poison, the retired drop arms and the seat's arm constrain each other: the
  arm reads the poison, and deleting the drop arms is safe only once the poison precedes them.
  It lands in one build with `E278`.
- **Not `direct`.** Five shapes were weighed and the gate's home is open (question 7), so it goes
  to `design-to-spec` after the mint.
- **Band:** `UNASSIGNED`. The checker-core arc reserves no block
  (`docs/arcs/checker-core-arc.md`, *reserved element block*).
- **Catalog row:**
  `| E<NN> | **A refined seat's fact is never dropped**: eval-term's t-refine arm folds the atoms only when every operand evaluates to a literal or a bare variable (operand-ok?), and otherwise yields E278's unresolved, generalizing E278's poison clause; fold-atoms' three drop arms are deleted; infer-app2's argument check refuses a seat whose domain is unresolved as jg-refine-opnd-bind | law | refinement operands restricted to a decidable index language, as DML's index objects (FD-26, DMLPOPL99:223, :228); the term-keyed alternative is F*'s (FSTARSEQ:32) and enforcement/N22's; research owed on Liquid Types' A-normal arguments | internal | fold-atoms dropped any operand that was not a literal or a bare variable, so a pure argument at a refined seat weakened the want: (need-lt (+ u 1) 99999) checked, a global and a 0 seat did the same, a data index under an annotation and a function argument's codomain too, and c7 reached an E259 overrun at exit 65 (PRB-149) | SH |`
- **Ledger row:**
  `| E<NN> | kernel | design | A refined seat's fact is never dropped: t-refine at lib/typing/kernel.chiral:728 yields unresolved unless every operand passes operand-ok? (:1594-1598); fold-atoms' drop arms :1555-1557 deleted; jg-refine-opnd-bind at infer-app2 :1078. Lands with E278, after E277. Check: refusals R1 (need-lt (+ u 1) 99999) as jg-refine-opnd-bind, R2 the global lo, R3 (+ 3 1), R4 a 0 seat, R5 (the (Lt (+ u 1)) (mk-lt 99999)), R6 (Lt lo), R7 (hof (+ u 1) g9), R8 a case operand, R9 (need-lt (+ u 1) (ltof (+ u 2) 5)), R10 an unrefined I64 codomain at hof, R11 CK41's c7 by check alone; admits A1 the let spelling (let (n (+ u 1)) (need-lt n (ltof n 5))), A2 (need-lt u (ltof u 5)), A3 (+ (ltof u 5) 1), A4 (need-lt 5 3), A5 (need0 u (ltof u 5)), A6 the 87 census sites before equal to after; mutants MK1 predicate always true, MK2 spine only, MK3 at infer-app2 only, MK4 a bare variable poisoned, each red; limit L1 a constant global refuses | SH |`
- **Size:** `lib/typing/kernel.chiral`: the `t-refine` predicate and a `ratoms-ok?` helper about 7
  lines with its declare, where `E278`'s clause would have taken about 6 (CK42 §6), so about 2 net
  beside `E278`; `fold-atoms` minus 3; the seat check in `infer-app2` about 4. `lib/typing/diag.chiral`:
  one `Judg` arm and its render, 2. `tools/test/arity.sh`'s arm counts if `E276`'s edit is the
  precedent (`E277` SPEC `:67`). The gate: 11 refusals, 6 admits, 4 mutants, about 100 to 130
  lines wherever question 7 puts it. Basis: §4's form, `CK41` §6's gate for 12 rows and four
  mutants. The kernel is inside the closure, so the BUILD RULE runs.
- **Roster cell:** the scaffolder moved `docs/arcs/checker-core-arc.md:661` from `open` to `designed`.
- **Related:** [[arcs/checker-core-arc]], `checker-core/CK41` (`E277`), `checker-core/CK42`
  (`E278`), `checker-core/CK40` (`E276`), `checker-core/CK36` (`E275`), `checker-core/CK10`
  (`E9`), `checker-core/CK37`, `enforcement/N22`, `E41`, `E259`, `E84`,
  `records/lenses/problems.md` PRB-149, PRB-147, PRB-148, PRB-133, PRB-79, PRB-82,
  [[records/findings]] FD-26.

**Unrostered, found by this run.**

| hole | measured | owed |
|---|---|---|
| PRB-149 reaches three routes its text does not name: a data index under an annotation (d01, d03), a function argument's codomain (e01, e03), and two different terms both dropped (c08) | §2 probes | an amendment to PRB-149's `measured:` line, owner `CK43` |
| a well-typed root that `declare`s a function, defines it, and passes another function as a value fails at emit with `duplicate label (an object def collides with the linked runtime): ltof`; the same root without the `declare` checks | `/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/ck43/p/e05.chiral` against `/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/ck43/p/e08.chiral`; the kernel accepted both | a PRB row, lowering level, owner none; not this arc |
| unfolding a constant global in `eval-term` | limit L1 | a roster row if a site appears; none today |
