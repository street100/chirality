---
row: checker-core/CK56
arc: checker-core
title: a constructor's solved type parameters pass the check a written type passes
kind: law
origin: new
req: 3, 6
status: draft
updated: 2026-11-08
---

# checker-core/CK56: a constructor's solved type parameters pass the check a written type passes

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** a constructor applied in infer mode, whose data type's parameters are solved from
  its arguments' types, is refused when a solved parameter falls outside the kind its declaration
  gives it, by the judgment that refuses the same parameter written as `(Bx …)`. Today
  `(case (mk V) ((mk t) 0))` checks at `Bx (type 0)` while `(Bx (type 0))` written anywhere is
  refused (PRB-189, `records/lenses/problems.md:2620`).
- **Serves:** requirement 3 of [[arcs/checker-core-arc]] (`docs/arcs/checker-core-arc.md:155`),
  "A rule the tree records as refusing refuses every case it claims to refuse": `check-tparams`
  refuses an ill-kinded parameter (`lib/typing/kernel.chiral:1244-1266`, its banner "Each param arg
  checks against that param's KIND") and the solved route reaches no such check. Requirement 6
  (`:178`) comes with it: a root and a dispatched phase for the rule.
- **Goal:** [[goals/self-hosting]], condition 5, through the arc (`docs/arcs/checker-core-arc.md:11`).

## 2. What the tree holds

Measured 2026-11-08 at `HEAD` `1014c315`; `lib/` and `bin/` carry no working-tree change
(`git diff --stat HEAD -- lib bin` is empty) and `bin/chirality-bin` is sha256
`05e5a73390ca9ce6…`. Each probe is one `bin/chirality check`, contained at 1024 MB; every one
finished under 1 s with a peak under 17 MB. Sources are kept at the session scratchpad `ck56/`.

- **Bank:** none. `docs/arcs/checker-core-arc.md:68` records that "No bank holds a refraction of
  the judgment itself", as `checker-core/CK46` found (`docs/arcs/parts/checker-core-CK46.md` §2).
  The census of the paths below stands in its place.

**Every path that fills a data type's parameters.** A `v-tcon` value has two producers in the
kernel: `eval-term`'s `t-tcon` arm (`lib/typing/kernel.chiral:736`) and `con-check`'s result
(`:1311`). The `Term` sum has sixteen arms (`lib/surface/syntax.chiral:23-39`) and none is a
projection, so a field is read only by `case`.

| path | where | compares the kind? | rung |
|---|---|---|---|
| a type written `(Bx …)`, infer and check mode | `infer`'s arm `:963` and `check`'s `:1169` call `check-tcon` (`:1247-1254`), which counts and then runs `check-tparams` (`:1255-1266`): each argument checks against its parameter's kind evaluated in the environment of the arguments before it (`:1262-1265`); `finish-tcon` answers `Type 0` (`:1267-1273`) | yes | IMPLEMENTED |
| the written type's sites | a def's type, `the`, an extern's type (`lib/module/loader.chiral:646`), a data field (`check-dfields` infers it, `:693-702`), a parameter's kind (`check-dparams` infers it, `:682-691`; `params-ctx`, `:678-680`, only binds it) | each through `check-tcon` | IMPLEMENTED |
| a constructor in check mode | `con-with-targs`' `(some e)` arm takes the parameters off the want's `v-tcon` (`lib/typing/kernel.chiral:1287-1295`) | no own comparison; the want was formed by a path in this table | IMPLEMENTED |
| a constructor in infer mode, one or more parameters | `con-with-targs`' `none` arm (`:1296-1301`) calls `solve-con-params` (`:1327-1329`); `solve-slots` (`:1338-1354`) infers the argument at each bare-parameter field and stores its type in the slot (`:1351-1354`); `slots-all` (`:1355`) hands the list to `con-check`, which builds `(v-tcon dn targs)` at `:1311` | **no**. PRB-189 | IMPLEMENTED, unsound |
| a constructor with no parameter | `con-check` with `nil` (`:1298`) | nothing to compare | IMPLEMENTED |
| a case scrutinee | `check-case` infers the scrutinee and reads `targs` off its `v-tcon` (`:1549-1560`); `case-branches` (`:1504`) instantiates the fields at them through `ctor-field-types` (`:1231`) | fills nothing; the scrutinee's type came from a path above | IMPLEMENTED |
| a projection | no `Term` arm; a field is a `case` binder | none exists | absent |

**The claim the tree makes about the solved route.** `docs/elements/specs/E06-data-ctors-coverage-SPEC.md:46-48`
says of the solver's candidate that "the recheck is the proof". The recheck is
`con-check`'s: every argument checked against its field's type instantiated at the solved
parameters (`lib/typing/kernel.chiral:1302-1311`). That proves each argument fits its field and
reaches no parameter's kind. The ported solver in `lib/surface/data.chiral` carries the same claim
in a comment, `sv-solved` "a CANDIDATE -- check-con rechecks it" (`:44`), and its entry
`infer-ctor-params` (`:175`) has no caller under `lib/`, `prog/` or `tools/test/`.

**What the kernel offers a fix.** `check-tparams` reads `Term`s (`:1255-1266`), and the kernel holds
no inference over a `Value`. `quote-args` (`:868-869`) reads a value list back at a level through
`quote-val` (`:871-884`), which applies each closure to a fresh variable (`:874-877`); a global
stays stuck in evaluation (`:730`), so the read-back unfolds no definition. `ensure-escapes`
(`:1492`) already quotes an inferred type to judge it. A bare-parameter field's parameter has a
universe for its kind: a field's type must infer at `(v-type l)` (`lib/module/loader.chiral:701`)
or the load refuses `jg-field-nontype` (`:711`), and a parameter whose kind is an earlier parameter
fails there (k16).

**The probes.** The header is `(data Bx ((A (type 0))) (mk (v A)))`, `(data V () (vv))`,
`(data Bo () (tt) (ff))`. Today's column is measured; the last column is reasoned over §5's call.

| id | source | today | under §5 |
|---|---|---|---|
| k1 | `(def z I64 (case (mk V) ((mk t) 0)))`, PRB-189's t4 | OK, at `Bx (type 0)` | `load: type mismatch` |
| k2 | `(def z I64 (case (mk (type 0)) ((mk t) 0)))`, r1 | OK, at `Bx (type 1)` | refused, the same |
| k3 | `(def z I64 (case (mk I64) ((mk t) 0)))` | OK | refused |
| k4 | `(def z I64 (case (mk (-> I64 (type 0))) ((mk t) 0)))` | OK | refused |
| k5 | `(def f (-> (0 T (type 1)) T I64) (lam (T x) (case (mk x) ((mk t) 0))))` | OK, at `Bx T` with `T : (type 1)` | refused |
| k6 | `(def f (-> (type 1) I64) (lam (T) (case (mk T) ((mk t) 0))))` | OK | refused |
| k7 | `(data D2 ((A (type 0)) (B (type 1))) (mk2 (a A) (b B)))` `(def z I64 (case (mk2 3 (type 0)) ((mk2 a b) 0)))`, the second parameter | OK | refused |
| k8 | `(def z I64 (let (x (mk V)) 0))` | OK | refused |
| k9 | `(def z I64 (case (case (tt) ((tt) (mk V)) ((ff) (mk I64))) ((mk t) 0)))` | OK: the second arm checks against the first arm's `Bx (type 0)` | refused at the first arm |
| a1 | `(def z I64 (case (mk 3) ((mk t) t)))` | OK | OK |
| a2 | `(def g (-> I64 I64) (lam (n) n))` `(def z I64 (case (mk g) ((mk t) 0)))` | OK | OK |
| a3 | `D2` and `(def z I64 (case (mk2 3 I64) ((mk2 a b) 0)))` | OK | OK |
| a4 | `(def f (-> (0 T (type 0)) T I64) (lam (T x) (case (mk x) ((mk t) 0))))` | OK | OK |
| a5 | `(def f (-> (type 0) (-> I64 I64)) (lam (T) (lam (n) (case (mk n) ((mk t) t)))))` | OK | OK |
| a6 | `(def z I64 (case (case (tt) ((tt) (mk 3)) ((ff) (mk 4))) ((mk t) t)))` | OK | OK |
| a7 | `(def z (Bx I64) (mk 3))`, check mode | OK | OK |
| a8 | `(def z (Bx V) (mk vv))`, check mode | OK | OK |
| w1 | `(def z (Bx (type 0)) (mk V))`, k1 written | `load: type mismatch` | the same |
| w2 | `(def f (-> (0 T (type 1)) (Bx T)) (lam (T) (mk T)))`, k5 written | `load: type mismatch` | the same |
| k16 | `(data Dk ((A (type 1)) (B A)) (mkk (b B)))` | `load: field type is not a type` | the same |

k5 and k9 are PRB-189 reached by other doors. k5 solves a parameter at a variable, and its written
twin w2 is refused. k9 is the check-mode path inheriting a solved want: the second arm is judged
against the first arm's ill-kinded type and passes. Neither is a separate root, since each starts at
`solve-slots`.

**Prior art.** [[records/findings]] FD-181, pinned this run: in Lean 4 and Rocq a constructor's
parameters are its leading Pi binders (FD-180, `UVLEANIND:461`), an implicit one is a metavariable
at the binder's type whose candidate's type is compared before assignment (FD-181 §1, §3), and each
kernel's application rule compares every argument's type with the domain (§2, §4). Both check a
solved parameter by the rule a written one passes. Neither solves from an argument's type without a
metavariable as `solve-slots` does (FD-181, NOT SETTLED).

## 3. The delta

One comparison is missing, on one path: after `solve-slots` fills every slot and before
`con-check` builds `(v-tcon dn targs)`, the solved list passes no judgment. The check-mode and
scrutinee paths fill nothing themselves (§2), and k9 shows they carry an ill-kinded type only when
an infer-mode constructor made one. The rest is the gate requirement 6 asks for, and E06's claim at
`docs/elements/specs/E06-data-ctors-coverage-SPEC.md:46-48` corrected.

**Verdict:** a real delta.

## 4. The shapes

### Shape A: the solved type formed by `check-tcon`, infer mode only
- **Form:** in `con-with-targs`' solved arm, read `targs` back at `(ctx-len c)` with `quote-args`
  and call `check-tcon sig c dn <those terms> none`; a `tc-err` is the refusal, a `tc-ok` goes on
  to `con-check` unchanged. The solved type passes the judgment a written `(Bx …)` passes, term for
  term.
- **Costs:** about 8 lines in `lib/typing/kernel.chiral`. A read-back and a check per infer-mode
  constructor application with a parameter; for `(cons x xs)` that is one quoted type of `x`
  checked against `(type 0)`. The read-back of a type built through nested `let`s is unshared and
  held in memory: `2^N` term nodes for a type `N` lets deep, then `check-tparams` checks that term
  and evaluates it again (`lib/typing/kernel.chiral:1262-1265`). `con-check` pays `2^N` in time on
  the same input when `conv` compares the argument with its field, in constant memory (§7, h20 to
  h24 at 15 MB), so the read-back is a new memory cost on an accepted path (§7, the blocking hole).
- **Forbids:** a solved parameter outside its kind (k1 to k9). It forbids nothing a written type
  admits, since the judgment is the same one.

### Shape B: the same call in `con-check`, both modes
- **Form:** A's call placed in `con-check`, so a want's parameters are re-checked as well.
- **Costs:** A's cost plus a read-back and a check on every check-mode constructor application with
  a parameter, such as each `cons` under a declared `List` type. Its reach beyond A is the want,
  which §2 found formed by `check-tcon` or by the solved path A closes; no probe found a third
  source.
- **Forbids:** what A forbids.

### Shape C: a check per slot inside `solve-slots`
- **Form:** compare each slot's type with its parameter's kind where `slot-set` runs (`:1354`).
- **Costs:** the kind of parameter `p` is evaluated in the environment of parameters `0` to `p-1`
  (`check-tparams`, `:1265`), and field order can solve a later slot first (`E290`'s t13, field `x`
  at slot 1 ahead of slot 0, `docs/elements/specs/E290-constructor-arguments-refusal-reaches-user-SPEC.md`
  §4), so a dependent kind would be judged before its environment exists. A kind refusal would also
  enter `E290`'s kept list, or bypass it, which that list's rules do not say.
- **Forbids:** what A forbids, plus a dependent kind solved out of field order.

### Shape D: a sort function over values
- **Form:** `sort-of : Value -> I64`, the level a type value lives at, compared with the kind's
  level.
- **Costs:** a second inference beside `infer`: a `v-pi` needs its closure instantiated, a `v-ne`
  needs the context's types, a spine needs its head's type. Two statements of one judgment drift,
  the regularity defect `docs/definitions/design-principles.md:19-22` makes the load-bearing test.
- **Forbids:** what A forbids, by a second rule.

### Shape E: parameters as metavariables, Lean 4's and Rocq's form
- **Form:** each parameter an unknown at its kind; each argument checked against its field with
  unification that compares a candidate's type with the unknown's before assigning (FD-181 §1, §3).
- **Costs:** a metavariable store and a unifier the kernel does not hold; it rewrites `solve-slots`,
  which `E290` and `E291` are specced against.
- **Forbids:** what A forbids.

## 5. The call

- **Chosen:** Shape D, worked out in §8: a walk over each solved value that decides whether the
  type lives in its parameter's declared universe, reading no `v-tcon`'s arguments and reading
  nothing back. Shape A was the first call, and §7 measured its read-back turning h22 and h24 into
  kills at the cap. B carries A's read-back into check mode, C judges dependent kinds out of order,
  and E builds an elaborator. D's one cost, a second statement of the universe level, is held by a
  gate that pairs each of its arms with a written twin (§8.4). §8.3 proves the bound.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | where the check sits | RESOLVED: `con-with-targs`' solved arm, after `slots-all`, before `con-check` | `E290` moves `slots-all` into `con-with-targs` (`docs/elements/specs/E290-constructor-arguments-refusal-reaches-user-SPEC.md` §2, the `solve-con-params` row), so the solved list is in hand there; the result type is formed before it is used, the order check mode keeps by forming the want first |
| 2 | infer mode only, or both | RESOLVED: infer mode only, Shape A over B | §2: the check-mode want and the scrutinee's type are formed by `check-tcon` or by the path A closes (k9 under A refuses at its first arm) |
| 3 | the refusal's text | RESOLVED, superseded by §8.5: a new `Judg` arm, `jg-ctor-param-kind`, naming the constructor, the parameter's position, its data type and its declared kind | §7 FLAG 2: a reused `type mismatch` names neither, and `CK50`'s precedent (`docs/arcs/parts/checker-core-CK50.md:188`) reaches an argument the user wrote. Phase 24's two counts rise by one (§8.5) |
| 4 | `check-tcon` or `check-tparams` | RESOLVED, superseded by §8.2: neither. `check-solved-tparams` walks the declared kinds as `check-tparams` walks them (`lib/typing/kernel.chiral:1255-1266`) and asks `fits-in` where `check-tparams` infers | both read `Term`s and a solved parameter is a `Value`; reading it back is §7's hole |
| 5 | `quote-val`'s evaluation | RESOLVED, superseded by §8.2: the check reads nothing back | the walk reads values, so `CK54`'s read-back class does not reach it (§8.3) |
| 6 | the order with the specced elements | RESOLVED: after `E291`, `E289` and `E290`; `E292` and `E293` either side | the insertion point is `E290`'s text, and `E290` requires `E291` and `E289` first (its §3 order table). The table below states each re-take |
| 7 | E06's "the recheck is the proof" | RESOLVED: corrected by this element's doc step, beside `docs/elements/specs/E06-data-ctors-coverage-SPEC.md:46-48`, and the comment at `lib/surface/data.chiral:44` | requirement 5 of the arc (`docs/arcs/checker-core-arc.md:169`): a claim that names code saying otherwise |
| 8 | the bug-classes row | RESOLVED: extends the universe row `E293` adds beside `docs/definitions/bug-classes.md:83` (`docs/arcs/parts/checker-core-CK46.md` §6); whichever lands second extends the first's | one class, a type above the universe its position allows |
| 9 | the gate's form | RESOLVED: a native phase judged in chirality, rows compiled through `cc` | `records/author-calls.md:546`; `E291`'s Phase 85 is the frame (`docs/elements/specs/E291-constructors-argument-count-compared-before-SPEC.md` §2, the gate's form row). The number is taken at SPEC time; specs claim through 96 (`docs/elements/specs/E293-data-types-universe-bounds-fields-SPEC.md:59`) |

**The order on `lib/typing/kernel.chiral`.** Every element builds in series, one binary at a time,
and re-takes its lines by text at its step 0.

| element | edits | what this element re-takes after it |
|---|---|---|
| `E291` | wraps `con-with-targs`' body in the count's `true` arm, four columns right; moves the count out of `con-check` | the solved arm at its new indent; `con-check` two lines shorter |
| `E289` | `subsume`'s refusal onto a read-back twin of `quote-val` (`docs/elements/ledger.md:542`); Phase 88's S2 | the line shift only. This element calls neither `quote-val` nor `E289`'s twin, and its refusal is its own arm, so no row of its gate prints a read-back |
| `E290` | `solve-slots` gains the kept list; `solve-con-params` returns the pair; `slots-all` moves into `con-with-targs`' `none` arm (`E290` SPEC §2) | the `(some targs)` arm as `E290` writes it, where this element's call goes; `E290`'s gate rows move none, since each solved row (t3, t4, t7, t8) solves its parameter at a type of `(type 0)` |
| `E292` | `E289`'s twin gains a weight budget | text-disjoint; the line shift |
| `E293` | `lib/module/loader.chiral:701` and `jg-field-large` in `lib/typing/diag.chiral` | text-disjoint: the two `Judg` arms sit at different anchors and Phase 24's counts rise by one per element (§8.5). Its Phase 96 holds t4 and r1 out (`E293` SPEC `:117`), and its admit rows are check-mode or parameterless, so none moves |
| `E277`, `E279`, `E286`, `E287` | `infer-app2` (`E277`, `E279`); `check-case` and `check-let`; the comparison sites | untouched kernel texts. `E277` and `E279` each add a `Judg` arm, composed in §8.5. `E287`'s needles on `con-with-targs`' `(case (str-eq dn dn2)` lines sit in the `(some e)` arm this element leaves alone |

No NEEDS-AUTHOR question. Question 3's arm changes no wording a user reads today, since every
input it reaches checks OK today (§2, k1 to k9; §8.1, k10 to k13).

## 6. The mint packet

- **Elements:** one. The walk, the check, its arm, its gate and the E06 correction state one rule.
- **Band:** `UNASSIGNED`. The arc reserves no block (`docs/arcs/checker-core-arc.md`, reserved
  element block: none).
- **Catalog row:**
  `| E<NN> | **A constructor's solved type parameters pass the check a written type passes**: con-with-targs in lib/typing/kernel.chiral runs check-solved-tparams over the parameters solve-slots solved, before con-check; each declared kind is evaluated as check-tparams evaluates it, and fits-in decides on the solved value whether it lives in that universe, reading no v-tcon's arguments and quoting nothing. So (mk V) under (data Bx ((A (type 0))) (mk (v A))) is refused as (Bx (type 0)) written is, and PRB-183's shared (T a24) checks at today's 15 MB. The refusal is a new Judg arm, jg-ctor-param-kind, naming the constructor, the parameter, its data type and its kind; check mode keeps the want's parameters | law | Rocq evarsolve check_evar_instance over Retyping.get_type_of and get_sort_of, Lean 4 Meta checkTypesAndAssign over inferType, each kernel's application rule (FD-181) | PAPER | PRB-189: (case (mk V) ((mk t) 0)) checks at Bx (type 0) and (mk (type 0)) at Bx (type 1), parameters solved and never compared with their kinds (checker-core/CK46 §7) | SH |`
- **Ledger row:**
  `| E<NN> | kernel | design | A constructor's solved type parameters pass the check a written type passes: con-with-targs' solved arm (lib/typing/kernel.chiral:1301 at 1014c315, E290's text) calls check-solved-tparams, whose fits-in reads each solved value's universe off the value with no read-back, before con-check (:1302); jg-ctor-param-kind in lib/typing/diag.chiral. Check: refusals k1 to k13 (§2, §8.1), each naming its constructor, parameter, data type and declared kind; admits a1 to a11; written twins w1 to w7, each with its solved pair's verdict; h22 and h24 OK within 10 s at a peak under 64 MB; hp18 OK under 256 MB; k16 unchanged; mutants M1 to M9 (§8.6) | checker-core/CK56 | SH |`
- **Size:** about 12 files and 550 lines, and 35 samples. The rule is about 45 lines in
  `lib/typing/kernel.chiral` (§8.2: three walk functions, the check, four declares, the arm's
  `case` and comments); `lib/typing/diag.chiral` 2 lines and `tools/test/arity.sh` 4 edited (§8.5).
  The gate follows Phase 81 (`prog/gate-positivity.chiral`, 261 lines over 25 rows and 9 mutants):
  a judge of about 300 lines over 35 rows and 9 mutants, a driver of about 100, one `run_phase` line.
  The E06 correction and `lib/surface/data.chiral:44` are a line each; the bug-classes row a clause.
- **Related:** [[arcs/checker-core-arc]] `CK46` (`E293`), `CK50` (`E290`), `CK52` (`E291`),
  `CK49` (`E289`), `CK51` (`E292`), `CK54`; `records/lenses/problems.md` PRB-189; [[records/findings]]
  FD-180, FD-181.

## 7. Design audit, 2026-11-08

`pipeline-audit` at DESIGN level, at `HEAD` `796dc275`; `git diff --stat HEAD -- lib bin` is empty
and `bin/chirality-bin` is sha256 `05e5a73390ca9ce6…`, the binary §2 probed. Each probe is one
`bin/chirality check` under its automatic 1024 MB containment, sources at the session scratchpad
`ck56a/`. Nothing was compiled. **Verdict: BLOCKED.** Nothing was minted, and the roster row stays
`designed`.

**What holds.**

- Every §2 citation into `lib/typing/kernel.chiral`, `lib/module/loader.chiral`,
  `lib/surface/syntax.chiral`, `lib/surface/data.chiral`, the arc and PRB-189 was opened and says
  what §2 says, apart from the FIX below. `infer-ctor-params` (`lib/surface/data.chiral:175`) has
  no caller under `lib/`, `prog/` or `tools/test/`.
- **Check mode and the scrutinee are covered.** Every want a constructor meets in check mode is a
  written type or a type an inferred term carries. Each written site refuses an ill-kinded
  parameter today: c1 `(the (Bx (type 0)) (mk V))`, c2 `(the (Bx X) (mk x))` under
  `X : (type 1)`, c3 an annotated first arm, c4 a function's domain, c5 a domain under a binder of
  kind `(type 1)`, c6 a `declare`, c7 an extern, c8 a data field `(Bx A)` with `A : (type 1)`, each
  `load: type mismatch`. A type an inferred term carries is built by evaluation from checked terms,
  and the one producer of a `v-tcon` outside `eval-term` is `con-check` (`:1311`), whose infer-mode
  input is the path this row closes; k9 is that path seen from the second arm. §5 question 2 holds.
- **The E06 claim is wrong, and the doc step is this element's.** `docs/elements/specs/E06-data-ctors-coverage-SPEC.md:46-48`
  calls the recheck the proof. `con-check` checks each argument against its field instantiated at
  the solved list (`lib/typing/kernel.chiral:1302-1311`), and for a bare-parameter field that
  type is the solved value itself, so the recheck compares the argument's type with itself and
  reaches no kind. k1 to k9 check `OK` today with the recheck in place (k1, k5, k9 re-run).
- **The insertion point exists.** `E290`'s SPEC keeps `((some targs) (con-check …))` under
  `(case (slots-all slots)` (`docs/elements/specs/E290-constructor-arguments-refusal-reaches-user-SPEC.md:173-177`).
- `quote-args` terminates: `quote-val` recurses on the value's structure and applies each closure
  once (`lib/typing/kernel.chiral:871-884`), and globals stay stuck (`:730`).

**FIX.**

- §2's table cited `params-ctx` (`lib/module/loader.chiral:678-680`) for a parameter's kind.
  `params-ctx` binds the kind; `check-dparams` (`:682-691`) infers it.
- §4 Shape A's costs said `con-check` already pays the read-back's cost on the same input. It
  pays the time and none of the memory; the line now says so.

**The hole: Shape A turns an accepted program into a kill at the cap.** h`N` is PRB-183's type
under §2's header: `(data Tr () (lf) (nd (l Tr) (r Tr)))`, `(data T ((p Tr)) (mk-t (v I64)))`,
`(extern e (T aN))` with `aN` from `(let (a1 (nd a0 a0)) …)` nested `N` deep, and
`(def z I64 (case (mk e) ((mk t) 0)))`.

| probe | today | under §5's shape |
|---|---|---|
| h20 | `OK`, 0.46 s, peak 16 MB | the read-back of `(T a20)` |
| h22 | `OK`, 0.94 s, peak 15 MB | killed at 1024 MB |
| h24 | `OK`, 2.25 s, peak 15 MB | killed at 1024 MB |
| `checker-core/CK54`'s es20 | `OK`, peak 400 MB, re-run here | `ensure-escapes`' `quote-val` of the same `(T a20)` |

The last column is read from source and from es: es20 and h20 differ in the read-back alone, and
`CK54` measured es22 killed at the cap (`docs/arcs/parts/checker-core-CK54.md:340`). Under Shape A
`quote-args` of the solved `(T aN)` is that read-back, then `check-tparams` checks `aN`'s `2^N`
term against `Tr` and evaluates it again into an unshared value (`lib/typing/kernel.chiral:1262-1265`),
though `finish-tcon` answers `Type 0` for any formed `v-tcon` (`:1267-1273`). `CK54`'s shape
memoizes `conv` and `subtype` and drops `ensure-escapes`' read-back (its §6 catalog row,
`docs/arcs/parts/checker-core-CK54.md:269`); it holds no sharing read-back, so it would not reach
a new `quote-val` site. The class is [[banks/attack-position]] Shard 8's checker bomb
(`docs/banks/attack-position.md:162`), and §4 carries no position table for it (charter check 6).

**FLAG 1, blocking.** *The shape call is reopened on cost. Shape A as written regresses h22 and
h24 from 15 MB to the cap. Which form does the check take: (a) Shape D, a sort over values, which
answers `Type 0` for a `v-tcon` without reading its arguments and states the universe judgment a
second time (`docs/definitions/design-principles.md:19-22`); (b) Shape A over a read-back that
keeps sharing, which needs cell identity and so waits on `CK54`'s open author call (its §5
question 1); or (c) another form that reads no `v-tcon`'s arguments? Whichever is chosen, §4
carries the Shard 8 class table, and the gate carries h22 and h24 as `OK` rows under the cap.*
This goes back to an `element-design` rework of §4 and §5; it reaches the author only if the answer
is (b) or rests on the regularity trade in (a).

**FLAG 2, non-blocking.** *The reused refusal names neither the constructor nor the parameter, and states no kind.
Under Shape A, k1 refuses with `subsume`'s `r-mismatch (subj-none)` over want `(type 0)` and got
`(type 1)` (`lib/typing/kernel.chiral:1182-1184`), a term the user never wrote: the source reads
`(mk V)`. `checker-core/CK50`'s precedent (`docs/arcs/parts/checker-core-CK50.md:188`, `:210`)
reports a refused argument the user wrote. Does a solved parameter's refusal need a subject
naming the constructor and the parameter, as `jg-ctor-infer-params` names `cn`?* §5 question 3
cites a settled doc for a case that doc does not reach.

**Gate residue, for the rework.** k1, k2 (PRB-189's pair), k5 and k9 each hold a row in §6, and
the mutant "the check removed" reddens all four. None of §6's three mutants separates k5 or k9
from k1. Owed beside them: a mutant that skips a neutral solved value (reddens k5 and k6 alone);
a mutant that reads back at level 0 in place of `(ctx-len c)` (reddens a4 and a5, whose solved
types are variables); and h22, h24 as admit rows with a peak bound. Not measured here: whether any
infer-mode constructor under `lib/` or `prog/` solves a parameter outside its kind, which the
SPEC's census owes.

## 8. Rework after §7: Shape D over the solved values

`element-design` rerun against §7, 2026-11-08, at `HEAD` `8b0963cc`. `git diff --stat HEAD -- lib bin`
is empty and `bin/chirality-bin` is sha256 `05e5a73390ca9ce6…`, the binary §2 and §7 probed. Each
probe is one `bin/chirality check` under its automatic 1024 MB containment, sources at the session
scratchpad `ck56d/` (h22 and h24 are §7's `ck56a/` files). Nothing was compiled. FLAG 1 is answered
by §8.2 and §8.3, FLAG 2 by §8.5, the gate residue by §8.6, and charter check 6 by §8.7.

### 8.1 What the rework measured

The header adds `(data B1 ((A (type 1))) (mk1 (v A)))` to §2's. Today's column is measured; the
last column is reasoned over §8.2.

| id | source | today | under §8.2 |
|---|---|---|---|
| k10 | `(extern h (-> (type 0) I64))` `(def z I64 (case (mk h) ((mk t) 0)))`, a Pi with a large domain | OK | refused |
| k11 | `(extern h (-> I64 (type 0)))` and `(mk h)`, a large codomain | OK | refused |
| k12 | `(extern h (-> (0 T (type 0)) T))` and `(mk h)` | OK | refused |
| k13 | `(extern g (-> I64 (type 1)))` `(extern y (g 3))` and `(mk y)`, a neutral with a spine | OK | refused |
| a9 | k12's `h` and `(mk1 h)`, the binder `T` in the codomain | OK | OK |
| a10 | `(extern f (-> I64 (type 0)))` `(extern y (f 3))` and `(mk y)` | OK | OK |
| a11 | `(extern h (-> (0 T (type 0)) (-> T T)))` and `(mk1 h)` | OK | OK |
| w3 | `(def z (Bx (-> (type 0) I64)) (mk (the (-> (type 0) I64) (lam (T) 0))))`, k10 written | `load: type mismatch` | the same |
| w4 | k13's `g` and `(def z (Bx (g 3)) (mk (the (g 3) (vv))))` | `load: type mismatch` | the same |
| w5 | k12's `h` and `(def z (B1 (-> (0 T (type 0)) T)) (mk1 h))`, a9 written | OK | OK |
| w6 | a10's `f`, `y` and `(def z (Bx (f 3)) (mk y))` | OK | OK |
| w7 | k12's `h` and `(def z (Bx (-> (0 T (type 0)) T)) (mk h))`, k12 written | `load: type mismatch` | the same |
| h22 | §7's h22 | OK, 0.79 s, peak 15 MB | the same |
| h24 | §7's h24 | OK, 1.85 s, peak 15 MB | the same |

**A second sharing shape, and whose cost it is.** hp`N` replaces h's tree by a Pi type shared
through `let`: `(extern e (let (p0 I64) (let (p1 (-> p0 p0)) … pN)))` and
`(def z I64 (case (mk e) ((mk t) 0)))`, with §2's `Bx`.

| probe | today |
|---|---|
| hp16 | OK, peak 41 MB |
| hp18 | OK, peak 121 MB |
| hp20 | OK, 0.60 s, peak 433 MB |
| hp21 | OK, 1.45 s, peak 847 MB |
| hp22 | killed at 1024 MB |
| hp18 with `(def z I64 (let (x e) 0))` | OK, peak 16 MB |
| hp18 with `(def z I64 (case (mk 3) ((mk t) 0)))` | OK, peak 17 MB |

The constructor is what costs. `con-check` checks `e` against the type solved from `e` itself, so
`subsume` compares the shared Pi with its twin, and `subtype`'s `v-pi` arm applies four closures to
fresh variables at every node it visits (`lib/typing/kernel.chiral:926-935`), once per path. The peak
grows fourfold for every two levels, so those applications stay live to the end of the check. h
walks as many paths through `conv-spine` (`:860-866`), which allocates nothing, and holds at 15 MB.
hp is today's, of `checker-core/CK54`'s class (a walk once per path through a shared value), and
§8.3 bounds what this element adds to it. A `let` is one route to the shared skeleton. A lambda
applied in a type is another: b`N` writes `((the (-> (type 0) (type 0)) (lam (p) (-> p p))) …)`
nested `N` deep over `I64`, and b16 and b18 check `OK` at peaks of 43 MB and 121 MB, hp's figures,
while b18 under `(let (x e) 0)` peaks at 17 MB (§9's probes).

### 8.2 The form

The comparison `check-tparams` makes for a written argument is `subsume`'s: infer the argument, here
a type, getting `(v-type s)`, then `subtype (v-type s) kind` (`lib/typing/kernel.chiral:1263`,
`:1180`), which for a universe kind `(v-type l)` is `s <= l` (`:919-920`). The solved route keeps the
kind's evaluation and the comparison and replaces one step: `s` comes off the solved value, which
is a type the checker already formed, since `solve-slots` stores the type `infer` returned for an
accepted argument (`:1352-1354`).

```
; a formed type value v lives in (type l) or below. Each arm is infer's level for
; the arm's term, read off the value: (type n) at n+1 (:952), a prim type, a data
; type and a refinement at 0 (:960, finish-tcon :1267-1273, check-ratoms :1661),
; a Pi at the larger of its parts (:1071), a neutral at its head's type after the
; spine (ctx-lookup :658, :1027, :1032, infer-app2 :1094). A data type's arguments
; and a spine's arguments are never read. A neutral whose head the walk bound
; passes: its kind is that binder's domain, which lives at least one level higher.
(def fits-in
  (lam (sig c l lvl v)
    (case v
      ((v-type n)      (<=i (+ n 1) l))
      ((v-primty n)    true)
      ((v-tcon dn a)   true)
      ((v-refine b k)  true)
      ((v-pi q s d k)  (and (fits-in sig c l lvl d)
                            (fits-in sig c l (+ lvl 1) (clos-apply k (fresh lvl)))))
      ((v-ne h sp)     (fits-in-head sig c l h sp))
      (_ false))))
(def fits-in-head
  (lam (sig c l h sp)
    (case h
      ((n-var k)    (case (<i k (ctx-len c))
                      (true  (fits-in-spine l (ctx-ty c (- (- (ctx-len c) 1) k)) sp))
                      (false true)))
      ((n-global n) (case (sig-global-ty sig n) (none false) ((some t) (fits-in-spine l (eval-term nil t) sp))))
      ((n-prim n)   (case (sig-prim-ty sig n)   (none false) ((some t) (fits-in-spine l (eval-term nil t) sp)))))))
(def fits-in-spine
  (lam (l ty sp)
    (case sp
      (nil        (case ty ((v-type n) (<=i n l)) (_ false)))
      ((cons a r) (case ty ((v-pi q s d k) (fits-in-spine l (clos-apply k a) r)) (_ false))))))

; the solved parameters judged as check-tparams judges written ones (:1255-1266):
; each kind evaluated in the environment of the parameters before it, and each
; solved value compared with it. A kind that is not a universe cannot be solved.
(def check-solved-tparams
  (lam (sig c cn dn params targs env p)
    (case params
      (nil none)
      ((cons pk prest)
        (case targs
          (nil none)
          ((cons t trest)
            (case (eval-term env pk)
              ((v-type l)
                (case (fits-in sig c l (ctx-len c) t)
                  (true  (check-solved-tparams sig c cn dn prest trest (cons t env) (+ p 1)))
                  (false (some (r-judged (subj-ctor cn) (jg-ctor-param-kind dn p l))))))
              (_ (some (r-judged (subj-ctor cn) (jg-ctor-infer-params)))))))))))
```

In `con-with-targs`, `E290`'s `((some targs) (con-check …))` arm (`docs/elements/specs/E290-constructor-arguments-refusal-reaches-user-SPEC.md:173-177`)
becomes `(case (check-solved-tparams sig c cn dn (decl-params decl) targs nil 1) ((some m) (tc-err m)) (none (con-check …)))`.
The walk's arms on the rows: k1, k2, k6 and k4 meet `v-type` (k4's argument
`(-> I64 (type 0))` infers at `(v-type 1)` by `:1071`); k5 a context variable of kind `(type 1)`;
k10 and k12 a Pi's domain; k11 its codomain; k13 a prim head after one argument; a9 and a11 the
walk's own binder; h22 and h24 `v-tcon`.

**Why each piece is this one.**

- *A decision, returning `Bool`.* The message needs the declared kind and no solved level (§8.5),
  so the walk answers `s <= l` and builds no `some` per node. `conv-spine` returns a `Bool` across
  h24's paths at 15 MB (§8.1).
- *The binder rule.* Under `(v-pi q s d k)` the walk binds a fresh variable of type `d`. A neutral
  headed by it is a type only if `d`'s spine ends in some `(type m)`, so it lives at `m` while `d`
  lives at `m + 1` or above (the `v-type` arm, then the `v-pi` arm's conjunction), and `d` is
  already judged. So the walk keeps no types for its binders, and `fits-in-head` tells them from
  context variables by level, `k >= (ctx-len c)`. w5 confirms the arithmetic against the written
  judgment: a9's type, written, checks at `B1`.
- *Spines instantiate.* A head's codomain can return a type built from an argument, as `T` is in
  k12's `h`, so the level at the end of a spine is read after `clos-apply`, as `infer-app2` reads
  it (`:1094`). Bounding it by the head's own level instead would refuse a valid program.
- *A non-type fails closed.* An argument's inferred type is a type, so `v-lam`, `v-con`, the
  literals and `v-row` are unreachable, and `false` refuses them. A kind that evaluates to a
  non-universe is unreachable too: a bare-parameter field's type must infer at `(v-type l)` or the
  load refuses (`lib/module/loader.chiral:701`, `:711`), and it refuses here as
  `jg-ctor-infer-params`, the solver's own refusal.
- *What it inherits.* `eval-case` answers `stuck` for a neutral scrutinee (`lib/typing/kernel.chiral:718`),
  and `stuck` is variable 0 (`:585`), so it reads as context variable 0 here as it does in `conv`.
  That residue is every judgment's; this element neither widens nor closes it.

### 8.3 The bound

Write `S(v)` for the Pi skeleton of a formed type value `v`: `v` itself if `v` is no `v-pi`, and
otherwise `v` with `S(d)` and `S(k @ fresh)` beneath it. `fits-in` visits `S(v)` as a tree, once per
path, and does at each node:

| node | work | allocation |
|---|---|---|
| `v-type`, `v-primty`, `v-tcon`, `v-refine`, any non-type | one comparison | none |
| `v-pi` | recursion on `d`, then one `clos-apply` of the codomain at a fresh variable | one fresh variable and one closure body evaluated, sharing the closure's environment (`:774-775`, `:720-739`) |
| `v-ne`, a walk binder | one comparison | none |
| `v-ne`, a context, global or prim head | `ctx-ty` (`:649-653`), or one evaluation of the head's declared type term; one `clos-apply` per spine argument | the evaluated head type and each codomain body, the arguments shared |

No arm reads a `v-tcon`'s or a `v-con`'s arguments, a spine argument beyond handing its pointer to
`clos-apply`, or a row, and none quotes. Each evaluated term is a closure body or a declared type
term: source the program wrote, evaluated with shared environments. Kinds are evaluated once per
parameter, as `check-tparams` evaluates them.

1. **Every value outside a shared Pi skeleton: linear in the shared graph.** When no Pi node is
   reached by two paths of `S(v)`, the tree is the graph, and the walk's cost is its node count
   times a constant per node plus the program's own spine and type-term sizes at the leaves. A
   `v-tcon` is one node however large its arguments: h22 and h24 solve `A` at `(T aN)`, one
   comparison each, so both stay at today's 15 MB and today's time (§8.1). Shape A's read-back of the
   same value is what §7 found killed at the cap.
2. **A shared Pi skeleton: per path, beneath the recheck already there.** hp's `S(v)` has `2^N`
   paths. On every input the walk's nodes are among those `subtype` visits when `con-check` re-checks
   the solving argument against its own solved value through `subsume` (`:1175-1184`, `:926-935`;
   an argument that is a `let` or a `case` reaches `subsume` through its body or arms). Per Pi node
   the walk applies one closure where `subtype` applies four. At a leaf with a context, global or
   prim head the walk also evaluates the head's type and one codomain per spine argument, where
   `conv-neut` allocates nothing (`:823-828`), so leaves with long spines raise the walk's share by
   their spine's length. Its node count stays the recheck's, so this element never sets the order
   of any input's cost. Reasoned, for the SPEC to measure: hp20's peak rises by at most a quarter of
   the recheck's share, to about 540 MB, and hp21's 847 MB reaches the cap, so the last passing N on
   this class moves from 21 to 20.
3. **Why no identity-free form does better on 2.** The answer is a maximum over `S(v)`'s leaves.
   A walk that skips a path cannot tell whether its pointer leads to a node already judged, which
   needs cell identity, or to a structurally different node whose leaf raises the level; comparing
   the two structurally is itself a walk per path (`conv`, `:777-828`). Linear time there takes
   `CK54`'s memo keyed on cell identity (`records/author-calls.md:773`, option (a)), with `fits-in`
   in its memo set beside `conv` and `subtype`; keyed on the codomain `Clos`, the `v-pi` arm's fresh
   application is the memo's miss and the closure its hit. Until `CK54` builds, 2 holds; after it
   builds without `fits-in`, this walk becomes the per-path term on hp. That residue is `CK54`'s
   row's (§8.8).

Shape A against the same table: `quote-args` copies `S(v)` and every `v-tcon` argument out as terms,
then `check-tparams` evaluates the copy again (§7). Its cost on h is the unshared tree of `aN`; the
walk's is 1.

### 8.4 The second statement, held

`docs/definitions/design-principles.md:19-22` names two statements of one thing the worst defect,
and §4 Shape D's cost was that. Four things hold it here.

- `fits-in` states one fact, the level, and only for a formed value. Formation stays `infer`'s
  alone: a Pi's row at `Row` (`:1069`), its linear and erased binders (`:1056-1061`), a refinement's
  base (`:1645-1657`). The walk re-judges none of them.
- Each arm cites the `infer` arm it reads (§8.2's comment), so an edit to one shows the other.
- The gate pairs each arm with a written twin and wants the same verdict from both: `v-type` k1 and
  w1; a context variable k5 and w2; a Pi's domain k10 and w3; a dependent Pi k12 and w7; a spine k13
  and w4, a10 and w6; the binder rule a9 and w5. A drift in either statement reddens a pair.
- Prior art keeps two such functions: Rocq's evar check types the instance with
  `Retyping.get_type_of` (FD-181 §3, `KPROCQEVAR:903`) and takes sorts with `Retyping.get_sort_of`
  (`KPROCQEVAR:862`, `:880`), a module beside the kernel's `typeops.ml` (`KPROCQAPP`); Lean 4's
  `checkTypesAndAssign` takes the candidate's type with `Meta`'s `inferType`
  (`KPLEANDEFEQ:694`), beside the kernel's `type_checker.cpp` (`KPLEANTC`). Owed research, unpinned:
  whether `Retyping` assumes its input well typed (`pretyping/retyping.mli`), and how Lean's
  `inferType` caches on shared expressions (`src/Lean/Meta/InferType.lean`).

The trade is held by construction and a gate. §7 sent the call to the author only if it rested on
the regularity trade, so §5 carries no NEEDS-AUTHOR, and the audit can reopen that.

### 8.5 The refusal's arm, and how it composes

`lib/typing/diag.chiral` gains `(jg-ctor-param-kind (dn Str) (param I64) (kind I64))` on a new line
after `:110`, the line holding `jg-ctor-infer-params`, and one renderer line after `:468`:

```
        ((jg-ctor-param-kind d p k) (str-cat n (str-cat ": the arguments solve type parameter " (str-cat (i64->str p) (str-cat " of " (str-cat d (str-cat " above its declared kind (type " (str-cat (i64->str k) ")"))))))))
```

k1 then reads `mk: the arguments solve type parameter 1 of Bx above its declared kind (type 0)`,
and k7 `mk2: the arguments solve type parameter 2 of D2 above its declared kind (type 1)`. The
subject is `subj-ctor cn`, rendered as its name (`:172`), as `jg-ctor-infer-params` renders it
(`:468`). The parameter is a position counted from 1, since `DataDecl` keeps each parameter's kind
and drops its name (`lib/surface/data.chiral:34`). The text carries two names and two integers and
no term, so a refused hostile type prints in constant size, where Shape A's would have printed
`subsume`'s read-back (`lib/typing/kernel.chiral:1182-1184`). The message holds no apostrophe, so a
shell needle on it sits in single quotes. Its wording is open to the author's veto, as `E276`'s,
`E279`'s and `E293`'s are.

| element | its arm and anchor | composes |
|---|---|---|
| `E277` | `jg-dep-effectful`, a new line after `jg-row-exceeds`' line (today `:114`), renderer after its message (today `:478`) (`docs/elements/specs/E277-dependent-seat-pure-seat-SPEC.md:62`, `:248-252`) | text-disjoint anchors |
| `E279` | `jg-refine-opnd-bind`, after `jg-refine-opnd-form`'s line (today `:107`), renderer after its message (today `:461`) (`docs/elements/specs/E279-refined-seats-fact-never-dropped-SPEC.md:69`, `:236-238`) | text-disjoint anchors |
| `E293` | `jg-field-large`, a new line before `:117`, renderer before `:486` (`docs/elements/specs/E293-data-types-universe-bounds-fields-SPEC.md:52-53`) | text-disjoint anchors |
| Phase 24 | `judg_arms` counts every `(jg-` head inside `(data Judg ()` (`tools/test/arity.sh:537-546`); `:548` wants 48 and M7 `:571` wants 49 at `HEAD`. M7 patches `:117`'s text verbatim (`:567`) | `:117` and `:486` stay byte-identical. Each of the four raises both counts by one, so after the four alone they read 52 and 53. `E245`, `E270` and `E271` add arms to the same sum (`docs/elements/specs/E245-spelled-width-family-bits-n-SPEC.md:286`, `docs/elements/specs/E270-entry-type-SPEC.md:59`, `docs/elements/specs/E271-refine-empty-SPEC.md:53`), so the end value is 48 and 49 plus one per arm landed first; whichever lands later re-takes both counts and its anchors by text. `arity.sh` is a third file of this build |
| Phase 13 | eight `(why Reason)` containers (`tools/test/diag.sh:286-288`); every `diag.chiral` name defined once (`:304-327`) | `check-solved-tparams` returns `(Maybe Reason)`, a container of no new data type. `jg-ctor-param-kind`, `fits-in`, `fits-in-head`, `fits-in-spine` and `check-solved-tparams` have no hit under `lib`, `prog` or `tools` (`git grep -w`, 2026-11-08) |

No needle under `tools/test/` sits on `con-with-targs`' `none` arm: `slots-all`, `some targs` and
`con-check sig c amb` have no hit there or under `prog/`. The arity needles at `arity.sh:427` and
`:436` sit on `con-check`'s and `check-tcon`'s `r-arity` lines, which this element does not edit.

### 8.6 The gate

A native phase judged in chirality, as §5 question 9 holds. The driver records each row's verdict,
its refusal text, its wall time and `contain.sh`'s peak; the judge compares.

| rows | want |
|---|---|
| k1 to k13 | refused, each with its `jg-ctor-param-kind` text naming its constructor, parameter, data type and kind |
| a1 to a11 | OK |
| w1 to w7 | §8.4's pairs: each twin's verdict equals its solved row's |
| h22, h24 | OK within 10 s at a peak under 64 MB (today 1.85 s and 15 MB at h24) |
| hp18 | OK at a peak under 256 MB (today 121 MB) |
| k16 | `load: field type is not a type`, unchanged |

| mutant | change | reddens |
|---|---|---|
| M1 | the check removed | k1 to k13 |
| M2 | the `v-pi` arm skips its domain | k10, k12 |
| M3 | the `v-pi` arm skips its codomain | k11 |
| M4 | the `v-ne` arm answers `true` | k5, k13 |
| M5 | the `v-type` arm compares `n` with `l` | k1, k3, k8, k9, each a solved `(v-type 0)` |
| M6 | a walk binder looked up in the context | a9, a11 |
| M7 | the check stops after the first parameter | k7 |
| M8 | Shape A's `quote-args` and `check-tcon` in place of the walk | h22 and h24 killed at the cap or past 10 s; k1 to k13's texts |
| M9 | `jg-ctor-infer-params` in place of the new arm | k1 to k13's texts |

§7's residue: M4 separates k5 from k1, and k9 is held by k1's mechanism seen from its second arm.
The level-0 read-back mutant §7 asked for has no target, since nothing is read back. Owed to the
SPEC: hp20 and hp21 measured on the built binary against §8.3's prediction, and the census of
infer-mode constructors under `lib/` and `prog/` that §7 left open.

### 8.7 The position: Shard 8, a program nobody trusted

The checker's input is source nobody trusted ([[banks/attack-position]] Shard 8,
`docs/banks/attack-position.md:142-173`, swept 2026-11-08). The classes that reach a judgment the
checker makes on that source:

| class | today | how this element holds it |
|---|---|---|
| a construct that triggers an open soundness hole (`:161`) | PRB-189: k1 to k13 check OK (`lib/typing/kernel.chiral:1296-1301`) | construction: `check-solved-tparams` before `con-check`; gate rows k1 to k13 with their twins |
| a checker bomb, a type that doubles under normalization (`:162`) | h22 and h24 OK at 15 MB; hp22 killed at the cap by the recheck (§8.1); `E289`'s S0 to S2 in the refusal's quote | §8.3: no read-back and no `v-tcon` argument read, gate rows h22 and h24 with mutant M8. Limit: a Pi skeleton shared through an environment (a `let`, a lambda applied) is walked per path, as the recheck walks it today; `CK54` |
| cost that grows faster than its input (`:149`) | as the row above, for the checker | the same bound and the same limit |
| a run that never halts, or exhausts the host (`:148`) | the checker runs under `contain.sh`'s cap; its own fuel `v-fuel` is reserved and unwired (`lib/typing/kernel-core.chiral:18-22`, `:43`) | the walk terminates: it descends a formed value's Pi skeleton, applies each closure once per visit, and globals stay stuck (`lib/typing/kernel.chiral:730`). Limit: no fuel; `enforcement/N74` |
| an output bomb (`:163`) | Shape A's refusal would print a read-back | construction: the refusal carries two names and two integers (§8.5) |
| source written to read differently than it compiles (`:165`) | the reader's (PRB-102) | not this position |

The remaining classes, B authority (`:150-152`), C flow (`:153-156`), D behaviour (`:157-160`), the
escape, the dormant trigger and the observed run (`:164`, `:166-167`), F physical (`:168-172`) and
the residue (`:173`), are classes of a program's run. The checker evaluates the program's terms
only inside types, purely, with globals stuck (`:730`), so none reaches this element.
`docs/definitions/bug-classes.md` holds no row for the checker bomb (no hit for `bomb` or
`exponential`, 2026-11-08); named for the register.

### 8.8 What stays open

- **The shared Pi skeleton.** §8.3 item 2 and 3: per path, beneath today's recheck, hp21 predicted
  to reach the cap. It closes with `checker-core/CK54`'s memo taking `fits-in` into its set, which
  waits on `CK54`'s author call (`records/author-calls.md:773`). This element does not wait on it.
- **Order.** After `E291`, `E289` and `E290`, as §5 question 6 holds; `E277`, `E279` and `E293` in
  any order, by §8.5.

## 9. Design audit of §8, 2026-11-08

`pipeline-audit` at DESIGN level over §8 and the rewritten §5 and §6, at `HEAD` `00da84dd`;
`git diff --stat HEAD -- lib bin` is empty and `bin/chirality-bin` is sha256 `05e5a73390ca9ce6…`,
the binary §2, §7 and §8 probed. Each probe is one `bin/chirality check` under its automatic
1024 MB containment, sources at the session scratchpad `ck56e/`; the longest ran 5.7 s. Nothing was
compiled. **Verdict: BLOCKED.** Nothing was minted, and the roster row stays `designed`.

**What holds.**

- §8.2's level arms read `infer`'s: `(type n)` at `n + 1` (`lib/typing/kernel.chiral:952`), a prim
  type at 0 (`:960`), a data type at 0 whatever its arguments (`finish-tcon`, `:1267-1273`), a
  refinement only over `I64` (`check-refine`, `:1645-1657`), a Pi at the larger of its parts
  (`:1071`), a spine's level read after its codomain is applied (`:1094`). The language holds no
  universe variable: `v-type` carries an `I64` (`:26`) and `t-type` a literal.
- **Skipping a `v-tcon`'s arguments is sound** (hardest test 3). `finish-tcon` answers `(v-type 0)`
  for every formed data type (`:1267-1273`), so `fits-in`'s `true` is `infer`'s answer with or
  without the arguments. Their kinds are checked where the value is made. A `v-tcon` has two
  producers: `eval-term`'s `t-tcon` arm (`:736`), over a term that passed `check-tcon` in `infer`
  (`:963`), in `check` (`:1169`) or at a loader site (§2's table); and `con-check` (`:1311`), whose
  list is a formed want's (§7, check mode) or this element's solved list. A value reaches a formed
  `t-tcon`'s argument through a binder whose argument was checked against its domain
  (`infer-app2`, `:1088`) or through `ctor-field-types` over a formed scrutinee's list (`:1231`,
  `check-case` `:1549-1560`). An inner `(mk V)` inside `(mk (mk V))` is inferred by `solve-slots`
  (`:1352`) before the outer list exists, so its refusal comes first.
- **The arm's anchors hold** (hardest test 4). `lib/typing/diag.chiral:107`, `:110`, `:114`, `:117`,
  `:461`, `:468`, `:478` and `:486` read as §8.5 says. `tools/test/arity.sh:548` wants 48 and `:571`
  wants 49, and M7's needle at `:567` is `:117`'s text. `E291` writes no `diag.chiral` line and
  edits `arity.sh` in place at `:16-17`, `:418` and `:424` (`docs/elements/specs/E293-data-types-universe-bounds-fields-SPEC.md:94`);
  `E290` and `E278` leave `diag.chiral` untouched (`:93`, `:90`). A `Judg` arm whose field `kind`
  is an `I64` beside `jg-kind-not-erased`'s `Str` field of the same name loads (probe fld). Phase
  73's R11 (`prog/gate-let-escape.chiral:132`) wants `jg-ctor-infer-params` from an unsolved slot,
  which never reaches the new check.
- **Rows and mutants** (hardest test 5). k1, k2, k5, k9, h22 and h24 each hold a row in §8.6. k1
  and k2 redden under M1 (k1 under M5 and M9 as well), k5 under M1 and M4, k9 under M1 and M5 (FIX
  below), h22 and h24 under M8.
- The binder rule holds for every binder the walk itself makes: a neutral headed by one is a type
  only when the binder's domain ends in a universe, and that domain is judged in the same
  conjunction (§8.2).

**FIX.**

- §8.5's Phase 24 row said the counts end at 52 and 53. That is the value after the four checker
  elements alone; `E245`, `E270` and `E271` add `Judg` arms too, and the row now says so.
- §8.6's M5 listed k1 alone. Every row whose solved value is `(v-type 0)` reddens: k1, k3, k8, k9.
- §8.1 and §8.7 named only `let` as the route to a shared Pi skeleton. A lambda applied in a type
  is a second (probes b16, b18 at hp's 43 MB and 121 MB); §8.3 item 2 already states the bound over
  the skeleton, whatever built it.

**Hole 1: `fits-in` misjudges a stuck case in both directions** (hardest test 1). `eval-case`
returns `stuck`, `(v-ne (n-var 0) nil)`, for any scrutinee that is no constructor
(`lib/typing/kernel.chiral:718`, `:585`). The written route infers the term and decides it;
`fits-in` reads the value. The header is §2's with `(extern e Bo)`.

| probe | source | today | under §8.2, read from source |
|---|---|---|---|
| s1 | `(extern y (case e ((tt) (type 0)) ((ff) (type 0))))` `(def z I64 (case (mk y) ((mk t) 0)))` | OK | OK: at `ctx-len` 0, `n-var 0` passes as a walk binder |
| s1w | s1's `y`, `(def z (Bx (case e ((tt) (type 0)) ((ff) (type 0)))) (mk y))` | `load: type mismatch` | the same |
| s3 | `(extern h (-> (0 b Bo) (case b ((tt) (type 0)) ((ff) (type 0)))))` and `(mk h)` | OK | OK: the codomain at `fresh 0` is `stuck`, read as the walk binder `b` |
| s3w | s3's `h`, `(def z (Bx (-> (0 b Bo) (case b ((tt) (type 0)) ((ff) (type 0))))) (mk h))` | `load: type mismatch` | the same |
| s2 | `(extern y (case e ((tt) I64) ((ff) I64)))` `(def f (-> I64 I64) (lam (n) (case (mk y) ((mk t) 0))))` | OK | refused, `jg-ctor-param-kind`: `n-var 0` is `n`, whose type `I64` is no universe |
| s2wl | s2's `y`, `(lam (n) (let (q (the (Bx (case e ((tt) I64) ((ff) I64))) (mk y))) 0))` | OK | OK |

s1 and s3 solve a type of `(type 1)` into a `(type 0)` parameter and pass, each beside a refused
written twin. s2 checks today beside a twin that checks, and is refused. §8.2's "What it inherits"
holds that this element neither widens nor closes the residue; the written judgment decides all
six correctly, so `fits-in` widens it. `E278` (`docs/elements/ledger.md:531`, design) replaces
`stuck` with `n-kcase` and `n-unresolved`, and `fits-in-head`'s `case` over three `Neut` arms then
fails to load, as `E278`'s P4 measured for `neut-top` (`docs/elements/specs/E278-stuck-case-own-neutral-unresolved-SPEC.md:114`).
An `n-kcase` holds its scrutinee, environment and arms and no type (`:293`), so the walk has no
level to read off it. §5's order table does not name `E278`.

**FLAG 3, blocking.** *What does `fits-in` answer for a stuck case? Before `E278` a stuck case is
`n-var 0` and no walk over values can tell it from a variable, so the element orders after `E278`
whatever the answer. Then: (a) `n-kcase` and `n-unresolved` fail closed, which refuses s2, a
program that checks today beside a written twin that checks, and breaks §8.4's pairing; (b)
`n-kcase` carries the case's type, an amendment to `E278` through `revisit`, so the walk reads its
level; or (c) another form.* Prior art, owed research and unpinned: Rocq's `Case` term carries its
return predicate, and Lean 4's `casesOn` takes its motive as an argument, so in both a stuck
eliminator carries what its type is computed from (`pretyping/retyping.ml`,
`src/Lean/Meta/InferType.lean`), which is (b)'s shape.

**Hole 2: a shared neutral leaf, walked once per visit** (hardest test 2). Formation applies a
head's codomain once per written occurrence (`infer-app2`, `:1094`); `fits-in-head` applies it once
per visit. In r`L`,`M`, `g : (-> I64 (let (q (refine I64 (< 1) … (< M))) (type 0)))`; the shared
form is `(extern e (let (X (g 3)) (-> X (-> X … I64))))`, `L` domains, and
`(def z I64 (case (mk e) ((mk t) 0)))`; the written form spells each domain `(g 3)`. `S(v)` is a
chain with no Pi node reached twice, §8.3 item 1's regime. On the shared form the walk evaluates
`g`'s type and applies its codomain at every domain, `L × M` atoms folded, where the recheck's
`conv-neut` compares `(g 3)` with itself in constant work per domain (`:823-828`, `:860-866`). The
written form makes today's checker do the same `L × M` at formation, so it is the measured stand-in.

| L, M | shared, today | written, today (`L × M` codomain applications) |
|---|---|---|
| 300, 20000 | OK, 0.41 s, peak 47 MB | OK, 0.72 s, peak 464 MB |
| 300, 80000 | OK, 0.53 s, peak 118 MB | killed at 1024 MB |

A 792 KB source that checks today at 118 MB is predicted killed at the cap under §8.2. §8.3 item 1
calls this regime linear in the shared graph, and item 2's "never sets the order of any input's
cost" fails on it. The class is Shard 8's checker bomb (`docs/banks/attack-position.md:162`).

**FLAG 4, blocking.** *How is a neutral leaf's work bounded? The level at a spine's end must be read
after its codomain is applied where it depends on an argument (k12's `T`, §8.2), and an
identity-free walk re-derives it per visit. Options: (a) a memo on the leaf by cell identity, which
waits on `CK54`'s author call (`records/author-calls.md:773`); (b) a form whose work per leaf does not
grow with the head's codomain term, such as each head's end level computed once per check where
its codomain does not mention its binder; (c) another.* Whichever is chosen, the gate carries r300,80000 as an `OK` row under a peak bound.

**Not measured.** The census of infer-mode constructors under `lib/` and `prog/` stays owed to the
SPEC; after Hole 1 it also looks for a solved value that is a stuck case.

**Next step.** An `element-design` rework of §5 and §8 against FLAG 3 and FLAG 4. It reaches the
author only if FLAG 3 lands on (b), which reopens `E278`, or FLAG 4 on (a), which waits on `CK54`.
