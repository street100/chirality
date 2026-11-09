---
row: checker-core/CK46
arc: checker-core
title: a data type's universe bounds its fields
kind: law
origin: new
req: 3, 1, 6
status: draft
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
`.chiral`, `.prog`, `.port` and `.manifest` file (the three extensions `MAP.md:20`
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
  order of FD-180 §1. The check reads fields only. This is Agda's rule against a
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

- **Chosen:** Shape A. It closes PRB-163 completely: a data type at `Type 0` with
  only small fields is the predicative rule FD-180 §1 to §4 pin, with nothing
  deferred for soundness. B and C add large data types, which no program in the
  tree uses (§2 census, 0 of 1,054), and either one lands later without changing
  a verdict A gives on an accepted program. `docs/decisions/decision-primitive-with-consumer.md`
  schedules a primitive with the thing that uses it, and `PRINCIPLES.md:35-36`
  counts "gated shut" as gateable.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Do parameters count toward the data type's universe? | RESOLVED: no | Lean 4 and Rocq exempt them (FD-180 §1, §3). Chirality's parameters are uniform: `con-check` returns `(v-tcon dn targs)` at the targs it was given (`con-check`, `lib/typing/kernel.chiral:1302-1311`), so no index exists to count. u8 stays accepted |
| 2 | Where the check sits | RESOLVED: `check-dfields`, the `(v-type l)` arm at `lib/module/loader.chiral:701`, before `walk` at `:702` | the one site both install paths reach (§3); Lean 4 checks the universe and then positivity in one loop (FD-180 §1) |
| 3 | Is a universe-polymorphic data declaration needed? | RESOLVED: out of scope | no field in the tree is large and `(type N>0)` is written in no tracked source (§2). Polymorphism over levels is wanted only once a large data type exists, Shape B or C, and neither has a consumer. Rocq's per-instance cumulativity is a property of polymorphic inductives only (FD-180 §7), so it has nothing to act on here |
| 4 | Cumulativity's interaction with data | RESOLVED: none beyond `subtype` | a data type at `Type 0` is below every `Type n` by `lib/typing/kernel.chiral:919-920`; argument spines stay invariant (`conv-spine`, `:806-807`). FD-180 §7 |
| 5 | Large data types (Shape B or C) | RESOLVED: not built, no row opened | no consumer (§2). A row opens when a program needs a data type that holds a type, and C keeps every A verdict |
| 6 | `CK35`'s `(type n q)` | RESOLVED: composes | the comparison reads the level and ignores the quantity; whichever of `CK35` and this row lands second re-bases its edit to the arm at `loader.chiral:701` |
| 7 | The order behind `E276` to `E287` | RESOLVED: kept | this row shares one file with those elements, `lib/typing/diag.chiral`, where each adds `Judg` arms (`E276`'s `jg-let-escapes` at `:104`); no semantic dependence, so the order is the queue's merge order |
| 8 | A field written `(the (type 1) I64)` | RESOLVED: refused, a named limit | the universe read is the one `infer` returns; the census holds no annotated field above `(type 0)`. Lean 4's kernel reads the inferred sort the same way (FD-180 §1) |
| 9 | Is a divergent closed term shown? | RESOLVED: not needed | Rocq's `TypeNeqSmallType` names u1's context sufficient (FD-180 §6); CK14 §7 found the retraction did not reduce in a type here (`docs/arcs/parts/checker-core-CK14.md:442-447`). The rule removes the context, so the term's existence decides nothing |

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
  `| E<NN> | **A data type's universe bounds its fields**: every data type is Type 0, and check-dfields in lib/module/loader.chiral refuses a constructor field whose type infers at (type l) with l above 0, before the positivity walk, at the one site load-data and grp-check-go share; parameters are not read, so a parameter of kind (type 1) used only as an index stays accepted. Refuses PRB-163's (data V () (mk (t (type 0)))), a field (-> (type 0) I64), and a parameter of kind (type 1) used as a field; a new Judg arm names the refusal | law | Lean 4 kernel check_constructors, Rocq indTyping, Agda's universe check (FD-180) | PAPER | PRB-163: a data type holding a type sits in its own universe, the context Hurkens's paradox needs (checker-core/CK14 §7) | SH |`
- **Ledger row:**
  `| E<NN> | kernel | design | A data type's universe bounds its fields: check-dfields (lib/module/loader.chiral:701) compares the field type's level against 0 before walk (:702) and refuses with a new Judg arm (lib/typing/diag.chiral:117, render beside :486). Check: refusals u1 (data V () (mk (t (type 0)))), u2 a field (-> (type 0) I64), u4 a parameter of kind (type 1) as a field, a mutual pair whose second member holds (type 0); admits L over (A (type 0)), a phantom parameter of kind (type 1) (u8), an e7 field (the (type 0) (-> I64 A)), (the (type 1) (L I64)) by cumulativity; mutants the comparison removed, the bound at 1, parameters read | checker-core/CK46 | SH |`
- **Size:** about 10 files and 300 lines. The rule is about 6 lines in
  `lib/module/loader.chiral` (one case arm around the walk at `:702`) and 2 in
  `lib/typing/diag.chiral` (the arm and its render). The rest is the gate,
  modelled on Phase 81: `prog/gate-positivity.chiral` is 261 lines over 25 rows
  and 9 mutants and `tools/test/positivity.sh` is 101, so a judge of about 150
  lines over eight rows and three mutants, a driver of about 80, eight sample
  sources of two or three lines, and one `run_phase` line. `docs/definitions/bug-classes.md`
  holds no row for a type that holds its own universe; the build adds one beside
  `:83`.
- **Related:** [[arcs/checker-core-arc]] `CK14` (`E7`), `CK16`, `CK35`;
  `records/lenses/problems.md` PRB-163; [[records/findings]] FD-180.
