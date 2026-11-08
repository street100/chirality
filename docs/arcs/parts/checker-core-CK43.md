---
row: checker-core/CK43
arc: checker-core
title: a refined seat whose operand is neither a literal nor a variable makes its refinement unresolved, so the fact is never dropped
kind: law
origin: new
req: 3
status: audited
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
| a refinement's atoms are folded into a `Constraint` when the type is evaluated: a literal is a constant bound, a bare `n-var` a symbolic bound keyed by level, and anything else is dropped: a bare head that is no variable (a global, a primitive; after `E278` an `n-case` or `n-unresolved`, since `stuck` is `n-var 0` today and folds as level 0, k6) at `:1555`, a neutral with a spine at `:1556`, any other value at `:1557` | `fold-atoms`, `lib/typing/kernel.chiral:1547-1557`; called from `eval-term`'s `t-refine` arm `:728` | IMPLEMENTED | every evaluation of a refined type, so every instantiation of a Pi codomain, a data field or a type argument |
| a written refinement is formed only over a literal or a bare variable | `check-refine` `:1599-1611`, `check-ratoms` `:1612-1624`, `operand-ok?` `:1594-1598`; refusal `jg-refine-opnd-form`, `lib/typing/diag.chiral:106`, rendered `:458` | IMPLEMENTED | type formation only. An instantiated operand never passes through it |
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

**Verdict:** a real delta: `fold-atoms` made fail-closed (its drop arms return `none`) and read
in `eval-term`'s `t-refine` arm, one refusal arm, and a gate.

## 4. The shapes

Every shape must refuse c01, c03, c04, c05, c08, d01, d03, e01, e03 and k6 after `E278`, and admit
c09, a02 to a05 and the 87 census sites.

### Shape A: an unrepresentable operand makes the refinement unresolved

- **Form:** `fold-atoms` returns `(Maybe Constraint)`. It folds exactly `operand-ok?`'s cases
  (`:1594-1598`: a literal, or an `n-var` with an empty spine) as today, and its three arms that
  drop today (`:1555-1557`) return `none`, which `eval-term`'s `t-refine` arm reads as `E278`'s `unresolved`. This generalizes `E278`'s own clause, "a
  refinement with an unresolved operand is unresolved", since an `n-unresolved` head reaches
  the `:1555` arm: one rule covers both rows. The arms cannot be deleted, because a `case` that
  misses a constructor is refused as `non-exhaustive case` (audit probe x01), so they become the poison and no silent drop remains in the text. At `infer-app2`'s argument
  check (`:1078`), a seat whose domain is `unresolved` refuses with a new arm that names the fix
  (§5 question 4). Elsewhere the refusal reads as today's `type mismatch` or `cannot prove refinement`.
- **Costs:** about 8 lines in `lib/typing/kernel.chiral` (§6 size) and 2 in `lib/typing/diag.chiral`.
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
  with one rule, the fold's own arms over `operand-ok?`'s cases, where B splits one field into two
  meanings and still needs `E278`'s quote. It refuses no census site. The two sound programs it
  refuses, c06 and c07, have the `let` spelling (c09), and E would admit c07 once `N22` builds.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | refuse, or represent the term | RESOLVED: refuse (A) | representing a term is `enforcement/N22`'s term-keyed fact (`docs/arcs/enforcement-arc.md:576`; PRB-79, PRB-82) and the linear sum `E41`'s; `CK10`'s row puts the widening outside this arc (`docs/arcs/checker-core-arc.md:210`) |
| 2 | poison both polarities, or only wants | RESOLVED: both | §3 item 2: no `Constraint` value is safe as "unknown" in both, and a quote round trip already loses B's distinction; census 0 got-only sites (§2) |
| 3 | the order with `E277` and `E278` | RESOLVED: after `E277`, in one build with `E278` | `E277`'s SPEC orders this row after it (`docs/elements/specs/E277-dependent-seat-pure-seat-SPEC.md:67`); A's poison value is `E278`'s `n-unresolved`, and `E278` alone admits k6 and v2c (CK42 §5 question 4). The row's roster text already reads "with or before"; "before" would need a second fail-closed neutral (§3 item 3) |
| 4 | a new arm, or today's messages | RESOLVED: a new arm, `jg-refine-opnd-bind`, "a refinement in this seat's type names an earlier argument that is neither a literal nor a variable (bind it with let first)", read at `infer-app2`'s argument check (`:1078`) when the domain is `unresolved` | the message must name the `let` fix, as `CK41` §5 question 4 ruled for its arm; after `E276` and `E278` no other measured producer leaves an unresolved domain at a seat (CK42 §3 item 2). The constructor and higher-order routes keep `type mismatch` and `cannot prove refinement` |
| 5 | closed operands, c03, c04, d03 | RESOLVED: not this row. Closed arithmetic's owner is the rostered `checker-core/CK37` (`docs/arcs/checker-core-arc.md:655`). Unfolding a constant global is a named limit, L1 | Shape D is completeness. Census: 0 sites pass a global at a refined seat; the `let` spelling checks |
| 6 | `fold-atoms`' drop arms | RESOLVED: each returns `none`, read by the `t-refine` arm as `unresolved`. Deleting them is refused by the language: a `case` missing a constructor fails as `non-exhaustive case` (audit probe x01; `CK42` §3 item 4 rests on the same check) | a silent drop is the defect; a fail-closed arm is no drop, and an unreachable placeholder would invite a future caller |
| 7 | the gate's home | DEFERRED to this element's SPEC | as `CK41` §5 question 7 and `CK42` question 7 |

No question here is the author's.

**Limit L1.** A global constant at a refined seat refuses (c03, d03) until a row unfolds constant
globals in `eval-term`. No row holds that today. `CK42` §5 question 6 names the same limit for a
case on a global.

**Composition.** *With `E278`.* The fold's `none` arms replace its `t-refine` clause, so its MD3 is the `:1555` arm folding on. Its R4 (k4c, a case
operand at `harr-get`) is unchanged, since a written case operand still fails formation.
*With `E277`.* Its D2 test reads a binder in a refinement atom as dependent, so an effectful
argument there refuses first as `jg-dep-effectful`, and a pure one reaches this rule.
*With `E276`.* It quotes at `top` and lets an index below 0 re-evaluate. A poisoned type quotes
to `t-var -1` through `E278`, so it stays poisoned across the escape check. *With `E275`.* Its
transfer functions run on `check-against`'s refusal branch over a want that is a `v-refine`. A
poisoned want is no `v-refine`, so they never see one, and a poisoned leaf is refused by `check-against`'s base check (`:1634`) before they run. *With `E84`.* The planned `bld-put` takes
the cursor at `(w c (refine I64 (< n)))` and steps it as `(+ c 1)` into a type index `(Bld s n
(+ c 1))`, not into a refinement atom (`docs/arcs/parts/memory-discipline-M4.md:597`). A does
not touch that step.

**The mutants that must redden.** **MK1**, the three `none` arms fold on (today's drop): R1 to R12
admitted. **MK2**, the bare-head arm `:1555` folds on, so only a spine poisons: R2 (`lo`), R6 (`lo` at a data
index) and R8 (the case, under `E278`) admitted. **MK3**, a syntactic rule at `infer-app2` alone (Shape C
as a stand-in): R5, R6 and R12 admitted, A7 refused. **MK4**, the `n-var` arm returns `none`: A1, A2, A3 and A5
refused, and the census sites with it.

## 6. The mint packet

- **Elements:** one. The poison, the fail-closed fold and the seat's arm constrain each other: the
  arm reads the poison, and the fold's former drop arms are the poison's source.
  It lands in one build with `E278`.
- **Not `direct`.** Five shapes were weighed and the gate's home is open (question 7), so it goes
  to `design-to-spec` after the mint.
- **Band:** `UNASSIGNED`. The checker-core arc reserves no block
  (`docs/arcs/checker-core-arc.md`, *reserved element block*).
- **Catalog row:**
  `| E<NN> | **A refined seat's fact is never dropped**: fold-atoms returns a Maybe and folds an operand only when it evaluates to a literal or a bare variable (operand-ok?'s cases); its three drop arms return none, which eval-term's t-refine arm reads as E278's unresolved, generalizing E278's poison clause; infer-app2's argument check refuses a seat whose domain is unresolved as jg-refine-opnd-bind | law | refinement operands restricted to a decidable index language, as DML's index objects (FD-26, DMLPOPL99:223, :228); the term-keyed alternative is F*'s (FSTARSEQ:32) and enforcement/N22's; research owed on Liquid Types' A-normal arguments | internal | fold-atoms dropped any operand that was not a literal or a bare variable, so a pure argument at a refined seat weakened the want: (need-lt (+ u 1) 99999) checked, a global and a 0 seat did the same, a data index under an annotation and a function argument's codomain too, and c7 reached an E259 overrun at exit 65 (PRB-149) | SH |`
- **Ledger row:**
  `| E<NN> | kernel | design | A refined seat's fact is never dropped: fold-atoms (lib/typing/kernel.chiral:1547, declare :545) returns Maybe Constraint, folding operand-ok?'s cases (:1594-1598); its drop arms :1555-1557 return none, which t-refine at :728 reads as unresolved; jg-refine-opnd-bind at infer-app2 :1078. Lands with E278, after E277. Check: refusals R1 (need-lt (+ u 1) 99999) as jg-refine-opnd-bind, R2 the global lo, R3 (+ 3 1), R4 a 0 seat, R5 (the (Lt (+ u 1)) (mk-lt 99999)), R6 (Lt lo), R7 (hof (+ u 1) g9), R8 a case operand, R9 (need-lt (+ u 1) (ltof (+ u 2) 5)), R10 an unrefined I64 codomain at hof, R11 CK41's c7 by check alone, R12 a type-level beta step (the ((the (-> I64 (type 0)) (lam (n) (refine I64 (< n)))) (+ u 1)) 99999); admits A1 the let spelling (let (n (+ u 1)) (need-lt n (ltof n 5))), A2 (need-lt u (ltof u 5)), A3 (+ (ltof u 5) 1), A4 (need-lt 5 3), A5 (need0 u (ltof u 5)), A6 the 87 census sites before equal to after, A7 an operand that evaluates to a literal (need-lt (let (z 3) z) 2); mutants MK1 the none arms fold on, MK2 the bare-head arm folds on, MK3 a syntactic rule at infer-app2 only, MK4 the n-var arm returns none, each red; limit L1 a constant global refuses | SH |`
- **Size:** `lib/typing/kernel.chiral`: `fold-atoms`' declare (`:545`), its `nil` arm and its three drop
  arms edited in place, 0 net; the `t-refine` arm's `none` read about 3, where `E278`'s clause would have taken
  about 6 (CK42 §6), so none net beside `E278`; the seat check in `infer-app2` about 4. `lib/typing/diag.chiral`:
  one `Judg` arm and its render, 2. `tools/test/arity.sh`'s arm counts if `E276`'s edit is the
  precedent (`E277` SPEC `:67`). The gate: 12 refusals, 7 admits, 4 mutants, about 100 to 130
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
| PRB-149 reaches three routes its text does not name: a data index under an annotation (d01, d03), a function argument's codomain (e01, e03), and two different terms both dropped (c08) | §2 probes | recorded at `HEAD` `b889fc47` as PRB-149's fourth ⚑ on its `owner:` line |
| a well-typed root that `declare`s a function, defines it, and passes another function as a value fails at emit with `duplicate label (an object def collides with the linked runtime): ltof`; the same root without the `declare` checks | `/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/ck43/p/e05.chiral` against `/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/ck43/p/e08.chiral`; the kernel accepted both | recorded at `b889fc47` as PRB-152, owner `lowering-and-emit/LE38`; not this arc |
| unfolding a constant global in `eval-term` | limit L1 | a roster row if a site appears; none today |

## 7. DESIGN audit, 2026-11-07

Measured at `HEAD` `b889fc47`; `lib/`, `bin/` and `prog/` are unchanged from `a0a5b0ef` through `7bd3bf73`, and
`bin/chirality-bin` is sha256 `17a6769d…`. Every probe is one `bin/chirality check` over a
`git archive` of `HEAD` in
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/ck43a/`,
verdict only, nothing run.

**Verdict: PASS.** No author-tier FLAG. Every FIX below keeps the line it edits, so no citation
into this file moves.

| # | check | finding |
|---|---|---|
| 1 | Citation truth | every `file:line` in §1, §2 and §5 opened at `HEAD`. Three FIXes: §2 listed `stuck` among the heads `:1555` drops, while `stuck` is `n-var 0` and folds as level 0 (the design's own k6 row); `check-ratoms` ends at `:1624`; the unrostered table predated `b889fc47`, which recorded both rows |
| 2 | Phantom feature | no bank refracts the judgment. At `HEAD` the kernel holds no `n-unresolved` and no fail-closed arm, and `E275` to `E278` add no line to `lib/` yet. The delta is real |
| 3 | Shape honesty | five distinct shapes. Shape A's form was unbuildable as written: deleting `fold-atoms`' `_` arms leaves a `case` that misses constructors, and the checker refuses one as `non-exhaustive case` (x01, x03; x02 with `_` checks). FIX: the fold returns `(Maybe Constraint)` and the three arms return `none`. The shape is unchanged, a refinement with a non-operand is `unresolved` whole, and the form is now one walk with no separate predicate to disagree with it |
| 4 | Decision discipline | question 5 deferred to `checker-core/CK37`, an open row: restated as resolved to a rostered owner, as `CK42`'s audit restated its question 4. Question 6 rewritten to the buildable form. Question 7 defers to the SPEC as `CK41` and `CK42` did |
| 5 | Mint packet | band `UNASSIGNED` matches the arc. Every `E#` named is minted (`E9`, `E41`, `E84`, `E259`, `E275` to `E278`). Both rows, the split reason and the size re-taken for the fold's form; R12 and A7 added from this run's probes |
| 6 | Position sweep | a checker rule over no primitive; not applicable |

**Probes re-run.** All 24 of §2 reproduce at this binary: c01, c03, c04, c05, c06, c07, c08,
c09, d01, d03, e01, e03, a02 to a05 `OK`; c02, c04b, c10, d01b, k6 `cannot prove refinement`;
e02, e03b `type mismatch`; h01 `OK`.

**Routes hunted outside `:728`.** `v-refine` is built at two places, `:728` and narrowing's
`:1701`. Narrowing reads operands by syntax through `oper-of` (`:1653-1657`) and learns nothing
from `o-nope` (`:1694`, `:1706-1707`), so it only adds a fact to a got and drops none. The
loader's `lxb-ref` (`lib/module/loader.chiral:528-533`) builds `t-refine` over `t-var` and
literals to compare `E259`'s declarations by `conv 0`; `seal-erase`
(`lib/lowering/upper/seal-erase.chiral:63`, `:150`) rewrites atoms after the checker. Both reach a
verdict only through `:728`. `E259`'s refined externs are written in `lib/memory/buf.chiral` and
evaluated through `:728`. `E275`'s transfer functions sit on `check-against`'s refusal branch,
which a non-`v-refine` want never enters (`check`, `:1128-1130`). No route found that Shape A
does not see.

| # | route | BODY | today | after A |
|---|---|---|---|---|
| f01 | a beta step inside a type, no refined seat at all | `(the ((the (-> I64 (type 0)) (lam (n) (refine I64 (< n)))) (+ u 1)) 99999)` | **OK** | refused at `:728`; Shape C and MK3 miss it, so R12 |
| f01b, f01c | controls | the same at `u`; at `5` | `cannot prove refinement` | |
| f03 | an annotated lambda as callee | `((the (=> (w a I64) (refine I64 (< a)) I64) (lam (a b) b)) (+ u 1) 99999)` | **OK** | refused |
| f04 | a let-bound alias | `(let (f need-lt) (f (+ u 1) 99999))` | **OK** | refused |
| f05 | partial application | `((need-lt (+ u 1)) 99999)` | **OK** | refused |
| f11 | an annotated term | `(need-lt (the I64 (+ u 1)) 99999)` | **OK** | refused |
| f07, f09 | an operand that evaluates to a literal | `(need-lt (let (z 3) z) 2)`; `(need-lt (case true (true 3) (false 4)) 2)` | OK, sound | admitted; a syntactic rule refuses them, so A7 |
| f07b, f09b | controls | the same at `3` | `cannot prove refinement` | |

**An `unresolved` want admits nothing.** `check` sends a non-`v-refine` want to `check-body`:
a `lam` refuses at `:1140`, a constructor at `:1279`, a type former at `:1256`, a `case` checks
each arm against the want and an empty case refuses (`:1525`), and every other form reaches
`subsume` and `subtype` (`:906-930`), whose every arm ends in `conv` against a `v-ne` want
(`subtype-into` first needs `subtype a bb`). `conv-struct`'s neutral arm is `head-eq` and the
spine (`:788`, `:813-818`), and `E278` makes `head-eq` false on `n-unresolved`, itself included
(its MD2). `unresolved` is no `Constraint`, so `entails` and `satisfies` never meet it, and no
empty or unresolved interval reaches them; a got-side empty interval is PRB-133's, unmoved by
this row. Narrowing skips a binder whose type is not I64 or refined I64 (`base-cns`,
`:1666-1670`).

**Census.** `census.py` re-run at `HEAD`: 12,637 forms, 17 names, 20 seats, 87 sites, 69
literal and 18 local, 0 other, 0 `data`. A supplement, `scripts/census2.py` beside the probes,
walks what `census.py` does not: 0 refined-seat functions named other than at a call's head
(f04, f05's route), 0 refined seats on an arrow outside a top-level type (f03's), 0 constructors
with a field named in a later refined field, 1 written refinement with a non-atomic operand
(`tools/test/samples/e259/t8_sum_bound.prog`, a refusal fixture), and 24 refinements under a
`lam`, each a term-level annotation over a literal or the lambda's own binder, so f01's route has
no site. c06 and c07 have 0 sites: no seat, the one got seat `mem-put-checked` included,
receives a non-operand.

**Composition re-checked.** `E277`'s SPEC orders this row after it (`:40`, `:67`). `CK42` names
this row the owner of a case operand (§5 question 4) and splits the neighbourhood, its
`t-refine` arm and this row's operand handling (`docs/arcs/parts/checker-core-CK42.md:282-284`);
one build writes both, so the fold's `none` arms are the one poison rule. `E276`'s quote carries
the poison as `t-var -1`, which re-evaluates to `unresolved`.

**Prior art.** FD-26's quotes resolve: `DMLPOPL99:223`, `:228`, `FSTARSEQ:32`. `records/findings.md`
at `HEAD` holds no row for "Rondon", "A-normal" or "Liquid Types" on arguments; §4's owed
`research` run stands.

**Holes for a row.** PRB-149 reaches a refinement instantiated by a beta step inside a type
annotation, at no refined seat (f01): an amendment to PRB-149's `measured:` line, owner `CK43`.

**Next step.** `python3 tools/pack/pack.py checker-core/CK43 --mint`, then `design-to-spec`.

⚑ **2026-11-07, `E279`'s SPEC** (`docs/elements/specs/E279-refined-seats-fact-never-dropped-SPEC.md`): MK4's red set is wider than written here (the headers' own defs refuse, so A4 and A7 join, and R1 to R4, R8, R9 read `type mismatch` first); MK3 needs an `I64`-domain test; the phase is 77. ⚑ *`E279`'s SPEC audit adds R11 to MK4's set: under MK4 the loader's `buf-put` type check compares two `unresolved` values, so `memory/buf` refuses at load.*
