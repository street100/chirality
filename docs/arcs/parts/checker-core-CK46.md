---
row: checker-core/CK46
arc: checker-core
title: a data type's universe bounds its fields
kind: law
origin: new
req: 3, 1, 6
status: audited
updated: 2026-11-08
---

# checker-core/CK46: a data type's universe bounds its fields

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** a data declaration whose constructor field has a type living above
  the data type's own universe is refused at load. Every data type is `Type 0`
  (`lib/typing/kernel.chiral:1267-1273`), so the rule reads: a field type must
  infer at `Type 0`. Parameters do not count.
- **Serves:** requirement 3 of [[arcs/checker-core-arc]] (`docs/arcs/checker-core-arc.md:155-157`),
  "A rule the tree records as refusing refuses every case it claims to refuse":
  `docs/definitions/status-ledger.md:224` records `subtype` as "universe cumulativity",
  and the hierarchy it orders is broken at level 0. The refusal is a new judgment
  arm, so requirement 1 (its message read by an assertion) and requirement 6 (a
  root and a dispatched phase) come with it.
- **Goal:** [[goals/self-hosting]], condition 5, through the arc
  (`docs/arcs/checker-core-arc.md:11`).
- **Position sweep:** not applicable. The row is a kernel law at data install; it
  builds, formats, parses, frees, indexes and crosses nothing.

## 2. What the tree holds

Measured 2026-11-08 at `a142fd80` plus the working tree.

- **Bank:** none. `docs/arcs/checker-core-arc.md:68` records that "No bank holds a
  refraction of the judgment itself", and [[banks/INDEX]] still holds none. The
  shards below are the census in its place.

| what exists | where | rung | reached by |
|---|---|---|---|
| a universe carries a level: `v-type (n I64)` | `lib/typing/kernel.chiral:26` | IMPLEMENTED | every type |
| `(type l)` infers `(type l+1)` | `infer`, `lib/typing/kernel.chiral:952` | IMPLEMENTED | every type |
| a Pi lives at the max of its domain's and codomain's levels | `infer-pi2`, `lib/typing/kernel.chiral:1062-1074`, the max at `:1071` | IMPLEMENTED | every arrow |
| cumulativity: `(type a) <: (type b)` iff `a <= b` | `subtype`, `lib/typing/kernel.chiral:919-920` | IMPLEMENTED | `subsume` |
| an applied data type infers `(type 0)` whatever its fields; checked against a want, it is `(type 0)` below the want | `infer` `t-tcon` arm `lib/typing/kernel.chiral:963`; `finish-tcon` `:1267-1273` | IMPLEMENTED | every data type |
| a data parameter's kind must be a type at any level, kept nowhere | `check-dparams`, `lib/module/loader.chiral:682-691`, `(v-type l)` at `:690` | IMPLEMENTED | `load-data`, `grp-check-go` |
| **a field's type is inferred, its level bound as `l` and dropped**; strict positivity runs next on the same field | `check-dfields`, `lib/module/loader.chiral:693-711`: `(v-type l)` at `:701`, `walk` at `:702` | IMPLEMENTED | `load-data` `:742`, `grp-check-go` `:771` (every data group, `load-data-group` `:786`) |
| strict positivity, the neighbouring check in the same loop (`E7`) | `lib/surface/data.chiral:181-515`; refusal at `lib/module/loader.chiral:703` | ENFORCED, Phase 81 (`tools/test/run-tests.sh:421`) | every data group |
| the data carrier holds no universe | `DataDecl`, `lib/surface/data.chiral:34`; `Field` `:32` | IMPLEMENTED | 32 `(data-decl ` pattern sites in 9 files under `lib/` and `prog/` (`git grep`, 2026-11-08) |
| `data` is hoisted ahead of every `def`, so a type alias cannot reach a field | `lib/surface/parse.chiral:1365-1368`; probe u9 below refuses at `unknown name T` | IMPLEMENTED | every source |
| no `Judg` arm for a field above its data type's universe; the field arms are `jg-not-positive`, `jg-linear-field-decl`, `jg-field-nontype` | `lib/typing/diag.chiral:117`, renders `:474`, `:475`, `:486` | absent | |
| `CK35` (blocked on `records/author-calls.md:756`) gives the universe a quantity, `(type n q)`, and has `check-dfields` keep it | `docs/arcs/parts/checker-core-CK35.md:287-305`, size note `:373-377` | DESIGNED | none yet |
| the self-verification route assumes a hierarchy in which level n+1 proves level n's normalization, "Treat as unresearched" | `docs/decisions/decision-self-verification.md:357-360` | open | |

**Probes**, `bin/chirality check`, 2026-11-08, each under 1 s and 15 MB. Sources in
full:

| id | source | today |
|---|---|---|
| u1 | `(data V () (mk (t (type 0))))` `(def v V (mk V))` `(def proj (-> V (type 0)) (lam (x) (case x ((mk t) t))))` | OK |
| u2 | `(data W () (mkw (f (-> (type 0) I64))))` `(def w W (mkw (lam (t) 0)))` | OK |
| u4 | `(data B ((A (type 1))) (mkb (x A)))` `(def bb (B (type 0)) (mkb I64))` | OK |
| u5 | u1's `V` and `(def ty0 (type 0) V)` | OK |
| u6 | `(data U () (mku (t (type 1))))` `(def ty0 (type 0) U)` | OK |
| u7 | `(data P () (mkp (f (the (type 1) I64))))` `(def p P (mkp 3))` | OK |
| u8 | `(data Ph ((A (type 1))) (mkph (x I64)))` `(def ph (Ph (type 0)) (mkph 3))` | OK |
| u9 | `(def T (type 1) (type 0))` `(data Q () (mkq (t T)))` | FAILED, `load: data-group: unknown name T` |
| u3 | `(data Ex () (mk (0 t (type 0)) (x t)))` | FAILED, `load: data-group: unknown name t`: no field dependence (`docs/arcs/checker-core-arc.md` G4, `E48`) |
| ctl | `(data L ((A (type 0))) (nl) (cs (h A) (t (L A))))` `(def n (L I64) (nl))` | OK |

u1, u2, u4, u5 and u6 are the hole: u1 is PRB-163's case (`records/lenses/problems.md:2266-2277`),
u2 a function out of a universe as a field, u4 a large parameter used as a field
and instantiated at `(type 0)`, u6 a field two levels up in `Type 0`. u7 and u8
are the controls §4 reads.

**Census: what in the tree breaks if the rule lands.** A reader over every tracked
`.chiral`, `.prog`, `.port` and `.manifest` file (the three extensions `MAP.md:9-11`
names plus `.manifest`) found **1,054 `(data …)` forms**. A field was flagged
when its type held a `(type …)` form or named a parameter whose kind is not
`(type 0)`. **35 flags, none a large field**:

| flags | files | why it is small |
|---|---|---|
| 20 | `tools/test/samples/e276/*.chiral`, `Box ((n I64))` | `n` is a value parameter at `I64`; the field is a refinement of `I64` |
| 9 | `lib/memory/mem-region.chiral:23`, `:31`, `:54`, `:65`; `lib/ports/pool.port:15`, `:19`; `lib/protocol/grid.chiral:28`; `lib/protocol/vt-parser.chiral:47`; `prog/scriba/samples/t4_grid.prog:16` | the same value parameter `(n I64)` indexing `Pool` or `Grid` |
| 6 | `tools/test/samples/e7/a_a4.chiral`, `r_a1`, `r_a2`, `r_a3`; `tools/test/samples/e7_reject_positivity_the_annotation.prog`, `e7_reject_positivity_the_in_param.prog` | `(the (type 0) (-> …))`, an arrow annotated at `Type 0` |

A second pass listed every symbol in any field type that is no data or porttype
name and no parameter: `Bytes`, `I64`, `Str` (prim types), `Former`, `Rules`,
`VHook` (each `(declare X (type 0))`, `lib/typing/reflect-floor.chiral:21-23`),
`w` (a quantity), and the type formers `->`, `=>`, `refine`, `the`, `type` with
the comparison heads. `(type N)` with `N` above 0 occurs in **no tracked source
file**. The one inline source in a gate script, `tools/test/arity.sh:271`, is
`(data Box ((P (type 0))) (mk (v P)))`, small. The untracked
`tools/test/samples/e243/` (another session's) writes `(type 1)` only inside
parameter kinds, which the rule does not read. **The rule breaks nothing in the
tree.**

**Prior art.** [[records/findings]] FD-180 (`records/findings.md:5669`), nine pins:

| system | rule | pin |
|---|---|---|
| Lean 4 kernel | each non-parameter field's sort at or below the inductive's, `Prop` excepted; parameters compared by conversion only; checked in the same loop as positivity; a mutual block in one universe | FD-180 §1 |
| Lean 4 front end | the level inferred, least that fits, when unwritten | FD-180 §2 |
| Rocq | "for each (non parameter) constructor argument"; a failed comparison refuses the declaration | FD-180 §3 |
| Agda | refused against the written `Set`; `--type-in-type` "makes Agda inconsistent"; a large list is a second declaration, `List₁` | FD-180 §4 |
| Idris 2 | `Type : Type`, unchecked | FD-180 §5 |
| Hurkens, as Rocq mechanizes it | a universe with a retraction into one of its own elements is a sufficient context | FD-180 §6 |
| cumulativity | per-instance subtyping exists only for universe-polymorphic inductives; a monomorphic one takes part through its universe alone | FD-180 §7 |

FD-152 (`records/findings.md:5045`) rows 31 to 33 pin the positivity neighbour.

## 3. The delta

One comparison and one refusal. `check-dfields` already infers each field's
universe and binds its level at `lib/module/loader.chiral:701`; it discards it.
What is missing:

1. the comparison of that level against the data type's universe, `0`, at the
   one site both install paths share (`load-data` `:742` and `grp-check-go` `:771`
   both call `check-dctors`, which calls `check-dfields`);
2. a `Judg` arm naming the refusal, and its rendered message
   (`lib/typing/diag.chiral:99-117`, `:486`);
3. a gate that reads the message, with admit controls and mutants
   (requirements 1 and 6).

The kernel, `finish-tcon` and the `DataDecl` carrier stay as they are: every data
type remains `Type 0`, and the rule makes that answer true.

**Verdict:** a real delta, small.

## 4. The shapes

### Shape A: the fixed universe, checked
- **Form:** every data type is `Type 0`, as today. `check-dfields` refuses a field
  whose type infers at `(type l)` with `l > 0`, before the positivity walk, the
  order of FD-180 §1. The refusal names its field, `(subj-field fname)`, as the
  positivity refusal at `lib/module/loader.chiral:703` does. The check reads fields only. This is Agda's rule against a
  written `Set` (FD-180 §4), with the universe fixed instead of written.
- **Costs:** about 6 lines in `lib/module/loader.chiral`, 2 in `lib/typing/diag.chiral`,
  and the gate. The carrier, the kernel and the surface syntax stay unchanged.
- **Forbids:** every large data type: u1, u2, u4, u6 refuse. A data type cannot
  hold a type, a type family or a function out of a universe. A field written
  `(the (type 1) I64)` (u7) also refuses, because `infer-ann2` reports the
  annotation's universe as the field's (`infer-ann2`, `lib/typing/kernel.chiral:1133-1141`);
  the census holds no such field. Wanted: the census finds no consumer of a
  large data type.

### Shape B: the level inferred from the fields
- **Form:** a data type's universe is the max of its fields' levels, the Lean 4
  front end's inference (FD-180 §2). A mutual group takes one level, the max
  over every member's fields (FD-180 §1, `UVLEANIND:282`); installing members at
  `0` while the group level is computed gives the exact answer in one pass,
  since every level is a max of constants and member levels. `finish-tcon`
  answers the stored level.
- **Costs:** a level stored per data type, either a `DataDecl` field (32 pattern
  sites in 9 files) or a `Sig` field (33 `mk-sig ` sites under `lib/` and `prog/`,
  `git grep` 2026-11-08); `finish-tcon` and its check-mode subtype read it; the
  group pass computes it before `grp-check-go` judges. On the order of 80 lines
  over 10 files, before the gate.
- **Forbids:** nothing u1 to u6 write; `V` becomes `Type 1`. `(List V)` then
  refuses at `check-tparams` (`lib/typing/kernel.chiral:1255-1266`), since `List`'s
  parameter kind is `(type 0)`, which is Agda's `List₁` problem (FD-180 §4) and
  asks for universe-polymorphic data next. The census holds no program that
  would use any of it.

### Shape C: a declared universe, defaulting to `Type 0`
- **Form:** an optional universe slot on the `data` form, as Agda and an explicit
  Lean 4 declaration write it; unwritten, `Type 0`, which is Shape A. A written
  `(type n)` bounds the fields at `n` and `finish-tcon` answers it.
- **Costs:** Shape B's storage, plus `elab-data-decl` (`lib/surface/parse.chiral:1444-1463`)
  and the printer, plus a surface spelling, which is an author call.
- **Forbids:** what A forbids, unless the slot is written.

Every program Shape A accepts, B and C accept at the same types. B and C are
extensions of A, and A carries the whole soundness obligation.

## 5. The call

- **Chosen:** Shape A. It closes PRB-163's route, a large field: a data type at
  `Type 0` with only small fields is the predicative rule FD-180 §1 to §4 pin.
  The parameter exemption (question 1) rests on every type argument meeting its
  parameter's kind; `check-tparams` enforces that for every written type, and a
  constructor's solved type arguments escape it (§7, question 10), a separate hole
  this row does not close. B and C add large data types, which no program in the
  tree uses (§2 census, 0 of 1,054), and either one lands later without changing
  a verdict A gives on an accepted program. `docs/decisions/decision-primitive-with-consumer.md`
  schedules a primitive with the thing that uses it, and `PRINCIPLES.md:35-36`
  counts "gated shut" as gateable.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Do parameters count toward the data type's universe? | RESOLVED: no | Lean 4 and Rocq exempt them (FD-180 §1, §3). Chirality's parameters are uniform: `con-check` returns `(v-tcon dn targs)` at the targs it was given (`con-check`, `lib/typing/kernel.chiral:1302-1311`), so no index exists to count. A field is judged with each parameter a variable of its kind (`params-ctx`, `lib/module/loader.chiral:677-680`), so a field naming a parameter of kind `(type 1)` infers at `(type 1)` and refuses (u4, q7, q8 in §7). The exemption is sound where a type argument meets its kind: `check-tparams` checks each written one (`lib/typing/kernel.chiral:1263`), and q1, t1 and q6 refuse there. u8 stays accepted |
| 2 | Where the check sits | RESOLVED: `check-dfields`, the `(v-type l)` arm at `lib/module/loader.chiral:701`, before `walk` at `:702` | the one site both install paths reach (§3); Lean 4 checks the universe and then positivity in one loop (FD-180 §1) |
| 3 | Is a universe-polymorphic data declaration needed? | RESOLVED: out of scope | no field in the tree is large and `(type N>0)` is written in no tracked source (§2). Polymorphism over levels is wanted only once a large data type exists, Shape B or C, and neither has a consumer. Rocq's per-instance cumulativity is a property of polymorphic inductives only (FD-180 §7), so it has nothing to act on here |
| 4 | Cumulativity's interaction with data | RESOLVED: none beyond `subtype` | a data type at `Type 0` is below every `Type n` by `lib/typing/kernel.chiral:919-920`; argument spines stay invariant (`conv-spine`, `:806-807`). FD-180 §7 |
| 5 | Large data types (Shape B or C) | RESOLVED: not built, no row opened | no consumer (§2). A row opens when a program needs a data type that holds a type, and C keeps every A verdict |
| 6 | `CK35`'s `(type n q)` | RESOLVED: composes | the comparison reads the level and ignores the quantity; whichever of `CK35` and this row lands second re-bases its edit to the arm at `loader.chiral:701` |
| 7 | The order behind `E276` to `E287` | RESOLVED: kept | this row shares one file with those elements, `lib/typing/diag.chiral`, where each adds `Judg` arms (`E276`'s `jg-let-escapes` at `:104`); no semantic dependence, so the order is the queue's merge order |
| 8 | A field written `(the (type 1) I64)` | RESOLVED: refused, a named limit | the universe read is the one `infer` returns; the census holds no annotated field above `(type 0)`. Lean 4's kernel reads the inferred sort the same way (FD-180 §1) |
| 9 | Is a divergent closed term shown? | RESOLVED: not needed | Rocq's `TypeNeqSmallType` names u1's context sufficient (FD-180 §6); CK14 §7 found the retraction did not reduce in a type here (`docs/arcs/parts/checker-core-CK14.md:442-447`). The rule removes the context, so the term's existence decides nothing |
| 10 | A constructor's type arguments solved from its arguments meet no kind check | RESOLVED: outside this row, reported as its own hole | `con-with-targs` solves them through `solve-con-params` (`lib/typing/kernel.chiral:1299`) and hands them to `con-check` unchecked; `docs/arcs/parts/checker-core-CK35.md:244-246` records the same. So `(mk V)` over `(data Bx ((A (type 0))) (mk (v A)))` is accepted at `Bx (type 0)` (t4 in §7), a value at a type argument above its parameter's kind. It is the constructor-application judgment, a different site from this row's declaration rule, and under Shape A the type it builds cannot be written: `(Bx (type 0))` refuses at `check-tparams` as a def's type, a Pi's domain, or a function's result (r2, r4 in §7), so u1's projection cannot be rebuilt through it. `check-tparams`' own comment records the rule it escapes (`lib/typing/kernel.chiral:1244-1246`), which makes it a requirement 3 case of its own |

**PRB-163's owner text**, for the session that holds `records/lenses/problems.md`:
`checker-core/CK46`, designed 2026-11-08 (`docs/arcs/parts/checker-core-CK46.md`):
a field whose type infers above `Type 0` refused in `check-dfields`
(`lib/module/loader.chiral:701`), parameters exempt; FD-180. Its `E#` replaces the
row id at mint.

## 6. The mint packet

- **Elements:** one. The comparison, the arm and the gate constrain each other
  and form one rule.
- **Band:** `UNASSIGNED`. The arc reserves no block (`docs/arcs/checker-core-arc.md`,
  reserved element block: none).
- **Catalog row:**
  `| E<NN> | **A data type's universe bounds its fields**: every data type is Type 0, and check-dfields in lib/module/loader.chiral refuses a constructor field whose type infers at (type l) with l above 0, before the positivity walk, at the one site load-data and grp-check-go share; parameters are not read, so a parameter of kind (type 1) that no field names outside another data type's application stays accepted. Refuses PRB-163's (data V () (mk (t (type 0)))), a field (-> (type 0) I64), and a parameter of kind (type 1) used as a field; a new Judg arm names the refusal | law | Lean 4 kernel check_constructors, Rocq indTyping, Agda's universe check (FD-180) | PAPER | PRB-163: a data type holding a type sits in its own universe, the context Hurkens's paradox needs (checker-core/CK14 §7) | SH |`
- **Ledger row:**
  `| E<NN> | kernel | design | A data type's universe bounds its fields: check-dfields (lib/module/loader.chiral:701) compares the field type's level against 0 before walk (:702) and refuses with a new Judg arm (lib/typing/diag.chiral:117, render beside :486). Check: refusals u1 (data V () (mk (t (type 0)))), u2 a field (-> (type 0) I64), u4 a parameter of kind (type 1) as a field, a mutual pair whose second member holds (type 0) (q9), a field (F 3) under a parameter F of kind (-> I64 (type 1)) (q5); admits L over (A (type 0)), a phantom parameter of kind (type 1) (u8), an e7 field (the (type 0) (-> I64 A)), (def k (type 1) (L I64)) by cumulativity; the named limit (the (type 1) I64) as a field refused (u7); mutants the comparison removed, the bound at 1, parameters read | checker-core/CK46 | SH |`
- **Size:** about 16 files and 300 lines. The rule is about 6 lines in
  `lib/module/loader.chiral` (one case arm around the walk at `:702`) and 2 in
  `lib/typing/diag.chiral` (the arm and its render). The rest is the gate,
  modelled on Phase 81: `prog/gate-positivity.chiral` is 261 lines over 25 rows
  and 9 mutants and `tools/test/positivity.sh` is 101, so a judge of about 150
  lines over ten rows and three mutants, a driver of about 80, ten sample
  sources of two or three lines, and one `run_phase` line. `docs/definitions/bug-classes.md`
  holds no row for a type that holds its own universe; the build adds one beside
  `:83`.
- **Related:** [[arcs/checker-core-arc]] `CK14` (`E7`), `CK16`, `CK35`;
  `records/lenses/problems.md` PRB-163; [[records/findings]] FD-180.

## 7. Design audit, 2026-11-08

At `HEAD` `6790af7b`. `lib/` and `bin/` there are byte-identical to `a142fd80`, where §2
measured (`git diff --stat a142fd80 HEAD -- lib bin` is empty, and neither has a working-tree
change); `bin/chirality-bin` sha256 `05e5a73390ca9ce6…`. Each probe is one `bin/chirality check`,
contained at 1024 MB; every one finished under 1 s with a peak under 17 MB. No compiler was
built and nothing compiled was run.

**The probes.** u1 to u9, u3 and ctl re-read as §2 says. The new ones:

| id | source | today | under Shape A |
|---|---|---|---|
| q1 | `(data Bx ((A (type 0))) (mk (v A)))` `(def b (Bx (type 0)) (mk I64))` | FAILED, `type mismatch` at `check-tparams` | the same |
| q3 | `(data Ph ((A (type 1))) (mkph (x I64)))` `(data D ((A (type 1))) (mkd (y (Ph A))))` `(def d (D (type 0)) (mkd (mkph 3)))` | OK | OK: `(Ph A)` is `Type 0` and `Ph`'s own field is small |
| q4 | `(data D ((A (type 2)) (a A)) (mkd (x a)))` | FAILED, `field type is not a type` | the same |
| q5 | `(data D ((F (-> I64 (type 1)))) (mkd (x (F 3))))` | OK | refused: `(F 3)` infers at `(type 1)` |
| q6 | `(data D ((F (-> (type 1) (type 0)))) (mkd (x (F (type 0)))))` `(def d (D (lam (t) t)) (mkd 3))` | FAILED, `type mismatch` at the argument | the same |
| q7 | `(data D ((A (type 1))) (mkd (x (-> A I64))))` | OK | refused: `infer-pi2` takes the max |
| q8 | `(data E ((A (type 1))) (mke (x (-> I64 A))))` `(def e (E (type 0)) (mke (lam (n) I64)))` | OK | refused |
| q9 | `(data M1 () (m1 (x M2)))` `(data M2 () (m2 (t (type 0))) (m0))` | OK | refused at `M2`'s field |
| q11 | `(data Bx ((A (type 0))) (mk (v A)))` `(data V () (mkv (t (type 0))))` `(def b (Bx V) (mk (mkv I64)))` | OK | refused at `V`'s field |
| q12 | `(data D ((A (type 1))) (mkd (x (the (type 0) A))))` | FAILED, `type mismatch` | the same: an annotation cannot lower a level |
| q2 | `(declare T (type 1))` `(data Q () (mkq (t T)))` | FAILED, `unknown name T` | the same: a `declare` reaches no field |
| t1 | `Bx` and `(data D ((A (type 1))) (mkd (x (Bx A))))` | FAILED, `type mismatch` at `check-tparams` | the same |
| t3 | `(data Bo () (tt) (ff))` `(data D ((b Bo)) (mkd (x (case b ((tt) (type 0)) ((ff) (type 0))))))` `(def d (D (tt)) (mkd I64))` | OK | refused: the `case` infers at `(type 1)` before any substitution |
| t4 | `Bx`, `(data V () (vv))`, `(def z I64 (case (mk V) ((mk t) 0)))` | OK | OK: the hole of question 10 |
| r1 | `Bx` and `(def z I64 (case (mk (type 0)) ((mk v) 0)))` | OK | OK: the same hole, solved at `Bx (type 1)` |
| r2 | `Bx` and `(def z (-> (Bx (type 0)) I64) (lam (b) 0))` | FAILED, `type mismatch` | the same |
| r4 | `Bx`, `(def g (-> (type 0) (type 0)) (lam (T) (Bx T)))` `(def z (g (type 0)) (mk I64))` | FAILED, `type mismatch` | the same |
| c1 | `ctl`'s `L` and `(def k (type 1) (L I64))` | OK | OK, by cumulativity |
| c2 | `L` and `(data P () (mkp (f (the (type 1) (L I64)))))` | OK | refused: the named limit of question 8 |
| c3 | `(data N () (mkn (f (-> N (type 0)))))` | FAILED, `not strictly positive: f` | refused at the universe, the message changes |

**Hard test 1, the parameter exemption.** A field naming a large parameter refuses (u4, q7,
q8), since `params-ctx` binds each parameter at its kind (`lib/module/loader.chiral:677-680`).
A family parameter whose application lands above `Type 0` refuses (q5). A field whose type
reaches a universe only after substitution infers at that universe before it, because each
branch or result is already a universe's element (t3); a type that is small under a variable
stays small under any argument that meets the variable's kind, and `check-tparams` checks every
written argument (q1, t1, q6, r2, r4). Chirality has no index: the data form writes no return
type, and an indexed porttype installs with no constructors (`lib/surface/parse.chiral:791`),
so no field reads its parameters. One route instantiates a parameter without its kind check:
the hole of question 10, t4 and r1.

**Hard test 2, every route through `check-dfields`.** The top-level heads are `def`, `declare`,
`data`, `extern`, `porttype`, `target`, `profile`, `module`, `end-module` and `import`
(`lib/surface/parse.chiral:1363-1390`); no `record` head exists. `load-source` and
`load-source-batched` install every `data` of the blob as one group through `load-data-group`
(`lib/surface/parse.chiral:1533`, `lib/module/load-batch.chiral:112`), `.port` and `.prog` files
included, so a hand-written port data and a mutual block under `E7` reach `grp-check-go`, which
judges each member's constructors (q9). The indexed porttype goes through `load-data` with no
constructors (`lib/surface/parse.chiral:791`). `load-items` reaches `load-data` and has no caller
outside the loader. The one data built by the compiler, `$clo` (`lib/lowering/upper/closconv-driver.chiral:258`),
is made after the judgment by lowering and is never checked as a type, so the rule does not
reach it and no source can write it.

**Hard test 3, the order.** The new comparison sits inside the `(v-type l)` arm at
`lib/module/loader.chiral:701`, ahead of `walk` at `:702`, on the same `fty`, and a field it
admits continues to `walk` unchanged. The order moves a message only for a field both large and
non-positive (c3). Every field in an `E7` refusal sample infers at `Type 0`
(`tools/test/samples/e7/r_*.chiral` and the two `e7_reject_*` samples hold `(type 0)` only as a
parameter kind or as `(the (type 0) …)`), so no Phase 81 row moves.

**Hard test 4, `(mk V)` and the projection.** Under Shape A, u1's `V` fails to install, the
whole group with it, so neither `(mk V)` nor `proj` can be written; neither needs its own rule.
The one constructor application that packs a type into a `Type 0` data without a large field is
question 10's.

**Hard test 5, the extension claim.** Every program A accepts has every field at level 0, so
Shape B computes level 0 for every data type and `finish-tcon` answers what it answers today;
Shape C unwritten is A. Neither refuses anything A accepts. The claim holds for accepted programs,
which is how §4 and §5 scope it.

**Prior art.** FD-180 (`records/findings.md:5669`) carries every system the call leans on; the
exemption's reliance on kind-checked arguments is the substitution property, and no new outside
claim is made.

**FIXes made in place.**

- §2: the extensions are named at `MAP.md:9-11`; the design cited `:20`, which names none.
- §4 Shape A: the refusal names its field, as the positivity refusal at `:703` does.
- §5 the call and question 1: the exemption is stated with its premise, `check-tparams` at
  `lib/typing/kernel.chiral:1263`, and "closes PRB-163 completely" narrowed to the large-field
  route. Question 10 records the solved-argument hole outside the row.
- §6 catalog row: "used only as an index" named a construct chirality lacks; it now reads as a
  parameter no field names outside another data type's application.
- §6 ledger row: the admit `(the (type 1) (L I64))` refuses under the rule (c2, question 8);
  replaced by `(def k (type 1) (L I64))` (c1), the named limit added as a refusal, and q5 and q9
  added. The size moves to ten rows and about 16 files.

**Charter.** Citation truth holds after the fixes. No phantom feature: no `Judg` arm or
comparison reads the level today (`lib/module/loader.chiral:701`, `lib/typing/diag.chiral:117`).
The three shapes differ in storage and surface, and §4's extension relation is checked above.
Every RESOLVED cites its ground, and no NEEDS-AUTHOR is open. §6 holds both rows, no band (pack's
rule takes the next free number), and names no unminted `E#`. The position sweep is not
applicable. **PASS.**
