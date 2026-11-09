---
row: checker-core/CK56
arc: checker-core
title: a constructor's solved type parameters pass the check a written type passes
kind: law
origin: new
req: 3, 6
status: blocked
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

- **Chosen:** Shape A. The solved type passes the judgment the written type passes, which is the
  rule FD-181 finds in both pinned kernels (§2, §4: the application rule judges every argument,
  parameters among them). The read-back is forced, since `check-tparams` reads terms and the kernel
  holds no inference over a value (§2). B adds a check whose reach beyond A §2 found empty, at a cost
  on the common mode. C judges dependent kinds out of order, D states the judgment twice, and E
  builds an elaborator.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | where the check sits | RESOLVED: `con-with-targs`' solved arm, after `slots-all`, before `con-check` | `E290` moves `slots-all` into `con-with-targs` (`docs/elements/specs/E290-constructor-arguments-refusal-reaches-user-SPEC.md` §2, the `solve-con-params` row), so the solved list is in hand there; the result type is formed before it is used, the order check mode keeps by forming the want first |
| 2 | infer mode only, or both | RESOLVED: infer mode only, Shape A over B | §2: the check-mode want and the scrutinee's type are formed by `check-tcon` or by the path A closes (k9 under A refuses at its first arm) |
| 3 | the refusal's text | RESOLVED: `check-tparams`' own refusal, unwrapped; no new `Judg` arm | `checker-core/CK50` settled an argument's refusal reported as itself with no outer context (`docs/arcs/parts/checker-core-CK50.md:188`, `:210`); w1 and k1 then read one text. Phase 24's arm counts and Phase 13's container count (`tools/test/diag.sh:286-288`) stay untouched |
| 4 | `check-tcon` or `check-tparams` | RESOLVED: `check-tcon` | the solved list has the parameter count by construction (`slots-init np`, `lib/typing/kernel.chiral:1329`), so its count refusal is unreachable from this site and the site reads as a written type's, `finish-tcon` included |
| 5 | `quote-val`'s evaluation | RESOLVED: `quote-val`, as `ensure-escapes` uses it (`:1492`) | globals stay stuck (`:730`), so the read-back unfolds no definition. The unshared cost on a type built through nested `let`s is `checker-core/CK54`'s, DEFERRED there |
| 6 | the order with the specced elements | RESOLVED: after `E291`, `E289` and `E290`; `E292` and `E293` either side | the insertion point is `E290`'s text, and `E290` requires `E291` and `E289` first (its §3 order table). The table below states each re-take |
| 7 | E06's "the recheck is the proof" | RESOLVED: corrected by this element's doc step, beside `docs/elements/specs/E06-data-ctors-coverage-SPEC.md:46-48`, and the comment at `lib/surface/data.chiral:44` | requirement 5 of the arc (`docs/arcs/checker-core-arc.md:169`): a claim that names code saying otherwise |
| 8 | the bug-classes row | RESOLVED: extends the universe row `E293` adds beside `docs/definitions/bug-classes.md:83` (`docs/arcs/parts/checker-core-CK46.md` §6); whichever lands second extends the first's | one class, a type above the universe its position allows |
| 9 | the gate's form | RESOLVED: a native phase judged in chirality, rows compiled through `cc` | `records/author-calls.md:546`; `E291`'s Phase 85 is the frame (`docs/elements/specs/E291-constructors-argument-count-compared-before-SPEC.md` §2, the gate's form row). The number is taken at SPEC time; specs claim through 96 (`docs/elements/specs/E293-data-types-universe-bounds-fields-SPEC.md:59`) |

**The order on `lib/typing/kernel.chiral`.** Every element builds in series, one binary at a time,
and re-takes its lines by text at its step 0.

| element | edits | what this element re-takes after it |
|---|---|---|
| `E291` | wraps `con-with-targs`' body in the count's `true` arm, four columns right; moves the count out of `con-check` | the solved arm at its new indent; `con-check` two lines shorter |
| `E289` | `subsume`'s refusal onto a read-back twin of `quote-val` (`docs/elements/ledger.md:542`); Phase 88's S2 | the line shift only. `quote-val` stays and this element calls it. A `type mismatch` row in this gate prints `E289`'s read-back after it, so the gate reads the `load: type mismatch` prefix |
| `E290` | `solve-slots` gains the kept list; `solve-con-params` returns the pair; `slots-all` moves into `con-with-targs`' `none` arm (`E290` SPEC §2) | the `(some targs)` arm as `E290` writes it, where this element's call goes; `E290`'s gate rows move none, since each solved row (t3, t4, t7, t8) solves its parameter at a type of `(type 0)` |
| `E292` | `E289`'s twin gains a weight budget | text-disjoint; the line shift |
| `E293` | `lib/module/loader.chiral:701` and a `Judg` arm in `lib/typing/diag.chiral` | file-disjoint. Its Phase 96 holds t4 and r1 out (`E293` SPEC `:117`), and its admit rows are check-mode or parameterless, so none moves |
| `E277`, `E286`, `E287` | `infer-app2`; `check-case` and `check-let`; the comparison sites | untouched texts; `E287`'s needles on `con-with-targs`' `(case (str-eq dn dn2)` lines sit in the `(some e)` arm this element leaves alone |

No NEEDS-AUTHOR question. Question 3 changes no wording a user reads today, since every input it
reaches checks OK today.

## 6. The mint packet

- **Elements:** one. The check, its gate and the E06 correction state one rule.
- **Band:** `UNASSIGNED`. The arc reserves no block (`docs/arcs/checker-core-arc.md`, reserved
  element block: none).
- **Catalog row:**
  `| E<NN> | **A constructor's solved type parameters pass the check a written type passes**: con-with-targs in lib/typing/kernel.chiral reads the parameters solve-slots solved back to terms with quote-args and runs check-tcon over them before con-check, so (mk V) under (data Bx ((A (type 0))) (mk (v A))) is refused as (Bx (type 0)) written is; check mode keeps the want's parameters, which check-tcon or this path formed. No Judg arm; the refusal is check-tparams' own | law | Lean 4 kernel infer_app and Meta checkTypesAndAssign, Rocq typeops type_of_apply and evarsolve check_evar_instance (FD-181) | PAPER | PRB-189: (case (mk V) ((mk t) 0)) checks at Bx (type 0) and (mk (type 0)) at Bx (type 1), parameters solved and never compared with their kinds (checker-core/CK46 §7) | SH |`
- **Ledger row:**
  `| E<NN> | kernel | design | A constructor's solved type parameters pass the check a written type passes: con-with-targs' solved arm (lib/typing/kernel.chiral:1301 at 1014c315, E290's text) calls check-tcon (:1247) over quote-args (:868) of the solved list before con-check (:1302). Check: refusals k1 (mk V), k2 (mk (type 0)), k3 (mk I64), k4 (mk (-> I64 (type 0))), k5 a variable whose type has kind (type 1), k6 (mk T) with T : (type 1), k7 a second parameter of kind (type 1) solved at (type 1), k8 a let, k9 a case arm judged against an earlier arm's solved type; admits a1 (mk 3), a2 a function, a3 the second parameter at (type 0), a4 a variable whose type has kind (type 0), a5, a6 two arms at I64, a7 and a8 check mode; mutants the check removed, the check on the want only, the check over the first parameter only | checker-core/CK56 | SH |`
- **Size:** about 10 files and 300 lines. The rule is about 8 lines in `lib/typing/kernel.chiral`
  (one `case` around the `con-check` call in the solved arm, and its comment). The gate is modelled
  on Phase 81 and Phase 85: `prog/gate-positivity.chiral` is 261 lines over 25 rows and 9 mutants
  (`docs/arcs/parts/checker-core-CK46.md` §6), so a judge of about 150 lines over seventeen rows and
  three mutants, a driver of about 80, one sample per row, and one `run_phase` line. The E06
  correction and `lib/surface/data.chiral:44` are a line each; the bug-classes row a clause.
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
