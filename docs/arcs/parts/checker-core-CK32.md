---
row: checker-core/CK32
arc: checker-core
title: a default arm judged as the named arms it stands for
kind: law
origin: connect
req: 3, 1
status: audited
updated: 2026-11-07
---

# checker-core/CK32: a default arm judged as the named arms it stands for

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** a `case`'s `_` arm stands for every constructor the named arms
  leave uncovered, and the checker judges each of those constructors as a named
  arm that binds every field and uses none. Each field type is instantiated under
  the scrutinee's type arguments by the constructor field rule, and each field is
  audited at usage 0 against its declared quantity. A covered constructor with a
  quantity-1 field, or with an ω field at a linear type argument, refuses the
  case. Both punch fixtures are refused under an assertion that names the default
  arm, beside the named-arm control and two admits.
- **Boundary:** PRB-130 (`records/lenses/problems.md:1820-1832`). The field rule
  at declaration is `checker-core/CK15`'s. Registering a data type linear is
  `E242`'s (`checker-core/CK31`). A data type applied to a linear type and
  written only as a type is `checker-core/CK35`'s, its R7. The usage merge across
  arms is `CK18`'s, asserted as Phase 6 row E (`tools/test/linear-mint.sh:266-347`).
- **Serves:** requirement 3 of [[arcs/checker-core-arc]], "A rule the tree
  records as refusing refuses every case it claims to refuse"
  (`docs/arcs/checker-core-arc.md:155`). The rule is the one PRB-130's claim line
  states, "a case discharges a linear scrutinee only by binding every linear field
  of the constructor that matched" (`records/lenses/problems.md:1827`).
  Requirement 1 (`docs/arcs/checker-core-arc.md:142`) is served by the new
  refusal's assertion.
- **Goal:** [[goals/self-hosting]], condition 4 (`docs/goals/self-hosting.md:52`),
  through requirements 1 and 3. [[goals/enforcement]] through the bug class
  "handle and fd leaks", which `docs/definitions/bug-classes.md:75` marks
  "ENFORCED for capabilities" while a `_` arm drops two `Sock`s.

## 2. What the tree holds

- **Bank:** [[banks/capability]] shard B names q1 linearity as one of four
  mechanisms where "pulling any one leaks" (`docs/banks/capability.md:131-134`)
  and states its consequence as "A held port cannot be *copied* into two
  authorities" (`:149-150`). The shard counts binders only. No bank holds a
  refraction of the case rule, as the arc records
  (`docs/arcs/checker-core-arc.md:68`, under *What the tree already holds*, "No
  bank holds a refraction of the judgment itself").

Every `lib/` citation below is at HEAD `30818cf3`. `lib/typing/kernel.chiral`,
`lib/typing/diag.chiral` and `lib/typing/qtt.chiral` carry no working-tree edit.

| what exists | where | rung | reached by |
|---|---|---|---|
| a named arm's two field judgments. `proc-branch` runs `ctor-field-types` under the reversed type arguments, then checks the pattern's arity | `lib/typing/kernel.chiral:1470-1477` | IMPLEMENTED | `case-branches`, `:1458-1469`, once per named arm |
| the constructor field rule: each field type evaluated under the type arguments, and an ω field holding a linear value refused as `jg-linear-field` | `ctor-field-types`, `:1216-1227`, the refusal at `:1223-1224` | IMPLEMENTED | `proc-branch` at `:1472`, and every constructor application |
| the fields bound into the arm's context, then the body inferred or checked there | `proc-branch2`, `:1481-1493`; `bind-fields`, `:1363-1364` | IMPLEMENTED | every named arm |
| the field-binder audit: each field's observed usage must fit its declared quantity, refused as `(r-usage (subj-field-binder) q observed)` | `check-binders`, `:1373-1381`, called by `branch-finish` at `:1496` | IMPLEMENTED | every named arm |
| the quantity fit: a declared `q1` admits only an observed `q1`, so a field used 0 times is refused; `q0` admits only `q0`; `qw` admits anything | `qfits`, `lib/typing/qtt.chiral:40-45` | IMPLEMENTED | `check-binders` |
| a zero usage vector of a given length | `uzero`, `lib/typing/qtt.chiral:50-53`, imported into the kernel at `lib/typing/kernel.chiral:17` | IMPLEMENTED | the kernel's usage start |
| the covered set: each named arm adds its constructor | `branch-finish`, `:1501`; `all-covered?`, `:1371-1372` | IMPLEMENTED | `finish-case` when no default is written |
| the default arm: its body inferred or checked in the outer context and its usage joined. No step names the constructors it covers, and their fields are never instantiated or audited | `finish-case`, `:1517-1526`, the call at `:1521`; `case-with-default`, `:1527-1535` | IMPLEMENTED, the hole | every case with a `_` |
| `finish-case` takes the declaration and the covered set and not the type arguments, which `check-case` holds at `:1509` | `check-case`, `:1503-1516`, the call at `:1515` | IMPLEMENTED | `infer` at `:955`, `check` at `:1156` |
| the elaborator gives a default arm no binder and no constructor: it elaborates the scrutinee without its type and the default body in the outer context | `elab-case`, `lib/surface/surface.chiral:355-362`; `elab-dflt`, `:372-375` | IMPLEMENTED | every case |
| the usage refusal's evidence shape and the subject that names a field binder, rendered `field binder usage mismatch` | `r-usage`, `lib/typing/diag.chiral:132`; `subj-field-binder`, `:92`; `dg-usage-msg`, `:366-371` | IMPLEMENTED | `check-binders` |
| the named-arm refusal asserted: `e170_reject_cap_reuse.prog` wants `load: field binder usage mismatch`, read by Phase 12's reject group | `tools/test/samples/e170_reject_cap_reuse.prog:22`; `prog/gate-test-floor.chiral:15`, `:25-28`; `tools/test/run-tests.sh:153` | ENFORCED | Phase 12 |
| both punch fixtures held as accepted on purpose, each a `gtf-ka` row naming PRB-130, "RED the day it is refused", and mutant MK built from the first | `prog/gate-test-floor.chiral:29-31`, the rows at `:236-237`, MK at `:55-56` and `:463-464` | IMPLEMENTED | Phase 12 |
| the two linear sums the fixtures case over: `sp-ok (1 a Sock) (1 b Sock)` beside `sp-err (msg Str)`, and `pool-r (1 pool (Pool n)) (1 fd Fd)` | `lib/ports/sock.port:38-40`; `lib/ports/pool.port:15`, `pool-create` at `:26` | IMPLEMENTED | `ports/ports` |

**Probes, run 2026-11-07 at `30818cf3`.** Each with `(ulimit -s unlimited;
bin/chirality check FILE)` on the working tree's `bin/chirality-bin`, sha256
`17a6769dc042…`, a later promotion than PRB-130's `ee5f9269…`. Every probe
imports `prelude/prelude` and `ports/ports`. The probe files sit in the session
scratchpad, untracked; each source is given here in full or as the
fixture it edits.

| # | source | result |
|---|---|---|
| P1 | `tools/test/samples/punch/reject_wildcard_arm_drops_linear.prog`, `(case r ((sp-err m) 1) (_ 0))` with `r` bound at `1` | OK, exit 0 |
| P2 | `tools/test/samples/punch/reject_wildcard_arm_drops_pool.prog`, `(case (pool-create 4096) (_ 0))` | OK, exit 0 |
| P3 | P1 with `(_ 0)` written `((sp-ok a b) 0)` | `load: field binder usage mismatch`, exit 1 |
| P4 | P2 with `(_ 0)` written `((pool-r p f) 0)` | `load: field binder usage mismatch`, exit 1 |
| P5 | `(case r (_ 0))`, `r` bound at `1` over `(socketpair unit)` | OK, exit 0 |
| P6 | `(case r ((sp-err m) 1) ((sp-ok a b) (case (sock-close a) (unit (case (sock-close b) (unit 0))))))` | OK, exit 0 |
| P7 | P6's `sp-ok` arm, then `(_ 1)` standing for `sp-err` alone | OK, exit 0 |
| P8 | P6 with `(_ 7)` after both named arms, a default that covers nothing | OK, exit 0 |
| P9 | `(def f (-> (1 m (Maybe Fd)) I64) (lam (m) (case m ((none) 0) ((some x) 1))))` | `load: linear field val`, exit 1 |
| P10 | P9 with `((some x) 1)` written `(_ 1)` | OK, exit 0 |
| P11 | `(case (the (Maybe I64) (some 5)) ((none) 0) (_ 1))`, prelude only | OK, exit 0 |

P3, P4 and P9 refuse where P1, P2 and P10 accept, and each pair differs only by
writing the covered constructor's arm. The default drops what the named arm
would audit on two legs: a quantity-1 field (P1, P2, P5) through `check-binders`,
and an ω field at a linear type argument (P10) through `ctor-field-types`. P5 is
a third shape of the same hole with no named arm at all.

**The census, 2026-11-07.** Method: a reader over the surface s-expressions of
every tracked `.chiral`, `.prog`, `.port` and `.manifest` under `lib/`, `prog/`
and `tools/test/samples/` (695 files, read from the working tree). A data type is
counted linear when a constructor declares a field `(1 f T)`, the rule
`grp-register` applies; there are 84. A case with a `_` arm and at least one
named arm resolves to the data types holding every named constructor. A
default-only case cannot be typed by syntax and was opened by hand. Script and
output sit in the session scratchpad, untracked.

| measured | figure |
|---|---|
| default arms | **831** |
| default arms beside named arms over a linear data type whose uncovered constructors hold a quantity-1 field | **1**, the P1 fixture. The reader resolves its `sp-ok` to `SockPairR` and also to `SpawnRes`, which spells the same two constructor names |
| default-only cases | **19**: P2's fixture; five `burn` calls in `tools/test/samples/e242/` (`A3`, `P0`, `P1`, `P17`, `P4`), each returning `Unit`; thirteen in `tools/test/samples/e259/` over `Buf`, `Hbuf`, `Bbuf` and `Arr`, each declared with no constructor (`lib/memory/buf.chiral:34-36`), so the default covers nothing |
| unresolved or ambiguous | **14**: three `I64` literal cases in `prog/scriba/window.chiral` (`:216`, `:256`, `:258`) and eleven over name pairs (`Qty`/`Qtt`, `Value`/`Val`) where neither type is linear |

A static reader cannot see a case whose arms name no constructor of a linear
type and whose scrutinee is a call; the build's compile of every gated root is
the dynamic re-take.

**Prior art.** Linear Haskell states the rule as a definition:
`LINHASKTEX:716` "\item To consume a pair exactly once, pattern-match on it, and
consume each component exactly once." and `LINHASKTEX:717` "\item In general, to
consume a value of an algebraic datatype exactly once, pattern-match on it," with
`LINHASKTEX:718` "and consume all its linear components exactly once" (pinned
under FD-51). Idris 2 says the same of a quantity-1 constructor argument:
`IDRISQTT:158` "If ``MkLin x`` is used once, then ``x`` is used once. But if
``MkUnr x`` is" used once, nothing is promised about `x` (pinned under FD-26).
Neither pinned text speaks of a wildcard pattern; a grep of both pins for
`wildcard` returns nothing. How GHC's `LinearTypes` and Idris 2 judge `_` over a
linear sum, and how Rust's affine `_` arm drops instead, is pinned at FD-161
(`records/findings.md:5283`, 2026-11-07): GHC refuses the wildcard outright, Idris 2
refuses it at clause level and charges nothing in a `case` arm (its issue #440 open),
Rust drops the field with its owner; none charges the uncovered constructors'
fields, so Shape B has no counterpart. The tree's own claim at
`records/lenses/problems.md:1827` decides this row without it.

## 3. The delta

Both judgments the default arm owes exist and run for every named arm:
`ctor-field-types` (`kernel.chiral:1216-1227`) and `check-binders`
(`:1373-1381`). What is missing is the join:

1. `finish-case` walking the declaration's constructors outside the covered
   set when a default is written, which needs the type arguments threaded from
   `check-case` (`:1509`, `:1515`) into `finish-case` (`:1517-1518`);
2. for each such constructor, `ctor-field-types` under the reversed type
   arguments, and the field audit at observed usage `q0` for every field;
3. a refusal that names the default arm and the constructor it dropped;
4. the assertion: the two fixtures refused with that needle, P5 and P10
   refused, P7, P8 and P11 admitted, and a mutant per leg.

Nothing in the tree carries items 1 to 3. The census in §2 finds no tracked
program outside the punch fixtures that the join would refuse on the first leg.
The second leg, an ω field at a linear type argument, it did not count; `CK35`'s
census finds one parametric data type applied to a linear type, `(List Env)` in a
rejection sample, and no `(Maybe Fd)` (`docs/arcs/parts/checker-core-CK35.md:127`).

**Verdict:** a real delta, a connection between two built judgments and the arm
that skips them.

## 4. The shapes

### Shape A: refuse by declared quantity
- **Form:** `finish-case` refuses a default when a covered constructor declares a
  field at quantity 1, read off the `Field` records.
- **Costs:** a walk over the constructors and a refusal arm, with no type
  arguments threaded.
- **Forbids:** P1, P2 and P5. It admits P10, so a default accepts an `(some x)`
  holding an `Fd` that the named arm refuses as `linear field val` (P9). The
  default and the named arm would still disagree on one leg.

### Shape B: the named arm's judgments per covered constructor
- **Form:** for each constructor the default covers, `finish-case` runs
  `ctor-field-types` under the reversed type arguments, as `proc-branch` does at
  `:1472`, then audits each field at observed `q0`, as `check-binders` does at
  `:1496` against `uzero` (`qtt.chiral:50-53`). The type arguments thread from
  `check-case` into `finish-case`.
- **Costs:** one fold over the constructors, the type arguments on one more
  signature, and a refusal subject. The default body's own check does not move,
  and lowering does not change.
- **Forbids:** P1, P2, P5 and P10, the same set the named arms refuse once
  written (P3, P4, P9). Admits P7, P8 and P11. Wanted: a default and the arms it
  stands for are judged alike on both legs.

### Shape C: expand the default at elaboration
- **Form:** the elaborator rewrites `_` into one named arm per uncovered
  constructor with every field bound and unused, and the named-arm path refuses
  as it already does.
- **Costs:** the elaborator learns the scrutinee's type, which it does not infer
  (`surface.chiral:355-362`); the body is duplicated per covered constructor, in
  the term every later stage reads and in the emitted code.
- **Forbids:** P1 and P10, where a named arm names the sum. P2 and P5 carry no
  named arm, so the elaborator cannot pick the sum without the kernel's
  inference, and both stay accepted unless the kernel's type reaches the
  elaborator. Incomplete as stated.

### Shape D: refuse every default over a linear scrutinee type
- **Form:** `check-case` refuses a `_` arm when `is-linear sig sty`
  (`kernel.chiral:335-340`) holds of the scrutinee's type.
- **Costs:** one test.
- **Forbids:** P1, P2 and P5, and P7, which the row's *Wanted* admits: a default
  standing for `sp-err` alone drops a `Str`. It admits P10, since `Maybe` is in
  no registry. Wrong on both sides of the row.

## 5. The call

- **Chosen:** Shape B. A, C and D each leave one of P2, P5 or P10 accepted or
  refuse P7. B is the only shape whose refused set equals the named arms' refused
  set, and it reaches that set by calling the two functions the named arm already
  calls (`kernel.chiral:1472`, `:1496`), so a later change to either judgment
  reaches the default with no second edit.

**The rule, as the SPEC will state it.** Let `cs` be the declaration's
constructors outside the covered set. When a default is written, for each `cn`
in `cs`, in declaration order and before the default body is judged:
`ctor-field-types sig (rev-vals targs) fields` refuses as it does for a named
arm; then each field `(pair q ty)` with `(qfits (q0) q)` false refuses as
`(r-usage (subj-default-arm cn) q (q0))`. An empty `cs` judges nothing, so P8
stands.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Carrier: per covered constructor in the kernel, by declared quantity, at elaboration, or by scrutinee linearity | RESOLVED: Shape B | §4. P2, P5, P7 and P10 separate the four shapes |
| 2 | Run the walk before or after the default body | RESOLVED: before | `proc-branch` runs `ctor-field-types` before the body (`kernel.chiral:1472`, then `:1483-1493`). The default body never sees the fields, so the answer is the same either way and the order only fixes which refusal prints first |
| 3 | Reuse `subj-field-binder` or a dedicated subject | RESOLVED: a dedicated `Subject` arm under the existing `r-usage` shape | `lib/typing/diag.chiral:125-132` gives one `Reason` constructor per evidence shape, and a usage disagreement is `r-usage`; the `Subject` sum (`:80-92`) names which binder, one arm per binding form. A default arm binds nothing the source wrote, so the field-binder text points at a binder that does not exist. Phase 12 asserts why a fixture is refused, and its mutant MN reddens a needle swapped for another diagnostic (`prog/gate-test-floor.chiral:53-54`) |
| 4 | The subject's payload | RESOLVED: the constructor's name | the program's repair is to write that constructor's arm. A field name would need `Field` records threaded where `check-binders` holds only `(pair q ty)` (`kernel.chiral:1373-1381`) |
| 5 | Refuse a default that covers nothing (P8) | DEFERRED to `checker-core/CK13` | a redundant arm drops nothing; coverage arms are `CK13`'s, whose row lists the constructor and coverage judgments. `CK13` is minted as `E6` and `built`, and its *Wanted* is the eleven judgment arms asserted (`docs/arcs/checker-core-arc.md:213`), so a refusal of P8 reaches it only through a `revisit` of that row. Until then this row's A2 holds P8 admitted |
| 6 | The ω-field-at-linear-argument leg once `CK35` builds | RESOLVED: kept | `CK35`'s rules 5 and 6 refuse `(Maybe Fd)` at its parameter's check: rule 5 checks each type argument against the parameter's universe and rule 6 is the refusal (`docs/arcs/parts/checker-core-CK35.md:300-305`), after which P10 refuses earlier and this leg stands behind it. It costs nothing, since the call is the named arm's own |

## 6. The mint packet

- **Elements:** one. The type arguments, the walk, the two judgments and the
  subject constrain each other: without the type arguments the first leg cannot
  run, and without the subject the refusal names a binder the source did not
  write.
- **Band:** `UNASSIGNED`. The arc reserves no block
  (`docs/arcs/checker-core-arc.md`, *reserved element block: none*).
- **Catalog row:**
  `| E<NN> | **A default arm is judged as the named arms it stands for**: when a case writes `_`, each constructor outside the covered set runs the named arm's two field judgments, `ctor-field-types` under the scrutinee's type arguments and the field audit at observed usage 0, so a covered quantity-1 field or an ω field at a linear type argument refuses the case as `(r-usage (subj-default-arm cn) q (q0))` or `jg-linear-field`. Refuses PRB-130 (`punch/reject_wildcard_arm_drops_linear.prog`, `punch/reject_wildcard_arm_drops_pool.prog`) | design; `lib/typing/kernel.chiral`, `lib/typing/diag.chiral` | linear case analysis, Linear Haskell's consume-exactly-once over an algebraic datatype (law) | SH |`
- **Ledger row:**
  `| E<NN> | kernel | design | A default arm is judged as the named arms it stands for: type arguments threaded into finish-case, a walk over uncovered constructors, ctor-field-types and the field audit at q0, the subj-default-arm subject. Check: Phase 6 rows R1 the socketpair fixture, R2 the pool fixture, R3 a default-only case over a bound socketpair result (P5), each wanting the subj-default-arm needle, R4 P10 wanting `linear field val`; C1 the named-arm control P3 wanting `field binder usage mismatch`; A1 P7, A2 P8, A3 P11, each admitted; three mutants, each with its pinned red set: the walk skipped (R1, R2, R3 check), ctor-field-types dropped from the walk (R4 checks), the walk over every constructor with the covered set ignored (A1 refused); the two punch fixtures given `; want:` lines and moved into Phase 12's reject group, their gtf-ka rows at prog/gate-test-floor.chiral:236-237 removed and mutant MK (:463-464) retargeted to a punch row still accepted; the compile of every gated root unchanged; BUILD RULE `C1 == C2` | `checker-core/CK32` | SH |`
- **Size:** about 6 files and 90 lines. The kernel: the walk with its two
  calls, about 12 lines, and `targs` on `finish-case`'s signature and its call
  (`kernel.chiral:1515`, `:1518`), 2. The `Subject` arm and its rows in the seven
  `diag.chiral` tables that match `subj-field-binder` (`:180`, `:197`, `:359`,
  `:371`, `:397`, `:428`, `:503`), about 9. The subject list in Phase 24's M10 loop
  (`tools/test/arity.sh:498-500`), about 2. Phase 6 rows, four refusals, three
  admits, a control and three mutants, about 60 by the size of the case-merge
  section (`tools/test/linear-mint.sh:266-347`). The two fixtures' `; want:`
  lines and the `gate-test-floor.chiral` rows and MK, about 6. Basis: the line
  counts of the calls the walk reuses and of the existing sections it extends.
- **Related:** [[arcs/checker-core-arc]], `checker-core/CK13`,
  `checker-core/CK15`, `checker-core/CK18` (`E159`), `checker-core/CK31`
  (`E242`), `checker-core/CK35`, `records/lenses/problems.md` PRB-130,
  [[records/findings]] FD-26, FD-51.

### Needed and unrostered

| what | why this row needs it | where it would go |
|---|---|---|
| pinned sources for GHC `LinearTypes` and Idris 2 on a wildcard over a linear sum, and Rust's affine `_` arm | §2's prior art reaches the rule's definition and no pin speaks of the wildcard | a `research` run, an `FD` row |
| the bug-class row's owner cell | `docs/definitions/bug-classes.md:75` reads "ENFORCED for capabilities" and names `checker-core/CK20` and `tool-authority` rows, while PRB-130 leaks two `Sock`s through `_` | the `doc-audit` of [[bug-classes]], citing this row |
| the capability bank's shard B sentence | "A held port cannot be *copied* into two authorities" (`docs/banks/capability.md:149-150`) counts binders, and a dropped field is the unconsumed half the shard does not state | the `doc-audit` of [[banks/capability]] `CK35` §6 already names |

## 7. Design audit, 2026-11-07

`pipeline-audit` at DESIGN level, at `b4ee8042`. **Verdict: PASS.** No blocking
FLAG. The mint is the session's: this run does not write the arc, the catalog
or the ledger, so `python3 tools/pack/pack.py checker-core/CK32 --mint` is
owed, and it allocates the next number free tree-wide, since the arc holds no
band. `lib/typing/kernel.chiral`, `lib/typing/diag.chiral`,
`lib/typing/qtt.chiral` and `lib/surface/surface.chiral` carry no working-tree
edit, and every `lib/` citation in §2 was re-opened in the working tree.

**What holds.** Every §2 citation says what §2 says, apart from the FIXes below:
`proc-branch` `:1470-1477`, `proc-branch2` `:1481-1493`, `branch-finish`
`:1494-1501`, `check-case` `:1503-1516`, `finish-case` `:1517-1526`,
`case-with-default` `:1527-1535`, `check-binders` `:1373-1381`, `qfits` and
`uzero`, `elab-case` and `elab-dflt`, the `Subject` and `Reason` sums,
`dg-usage-msg`, the two `gtf-ka` rows and MK, PRB-130 at
`records/lenses/problems.md:1820-1832`, the two port sums, and the two pinned
quotes, `LINHASKTEX:716-718` under FD-51 and `IDRISQTT:158` under FD-26. Neither
pin holds the word `wildcard`. Check 2: no step in `lib/typing/` walks the
constructors a default covers; the default appears only in `eval-case`
(`kernel.chiral:702-707`), `check-case` and the totality translation. Check 3:
the four shapes are distinct and P2, P5, P7 and P10 separate them, re-run below.
Check 6 does not apply: the row is a checking rule and designs no primitive in
a position [[banks/attack-position]] lists.

**Probes re-run** on `bin/chirality-bin`, sha256 prefix `17a6769dc042`, the
binary §2 names, by `(ulimit -s unlimited; bin/chirality check FILE)`, from
sources written afresh in the session scratchpad. P1, P2, P5, P7, P8, P10 and
P11 print OK. P3 and P4 refuse with `load: field binder usage mismatch`, P9
with `load: linear field val`. Each as §2. P6 was not run alone; P8 holds its
two named arms and checks.

**Census, sampled.** The five `burn` defaults under `tools/test/samples/e242/`
(`A3`, `P0`, `P1`, `P17`, `P4`) are each a default-only case over the `Unit`
that `burn` returns (`P0.chiral:5`). The thirteen `e259` files holding a
default number thirteen, and `Buf`, `Bbuf`, `Hbuf` and `Arr` declare no
constructor (`lib/memory/buf.chiral:34-37`). `SpawnRes` spells `sp-ok` and
`sp-err` (`lib/runtime/proc.chiral:67-69`), and the only default beside an
`sp-err` arm in `lib/`, `prog/` and `tools/test/samples/` is the P1 fixture. The
three `window.chiral` lines are `I64` cases. The 831 and 695 figures were not
re-taken; a raw count of `(_ ` over the same extensions, comments included,
reads 1,129 over 694 files once this session's untracked additions are left out.

**FIXes made here.**
- `ctor-field-types`'s refusal is at `:1223-1224`, not `:1222-1223`.
- The capability bank's quoted sentence spans `:149-150`, in §2 and in
  *Needed and unrostered*.
- The arc's "No bank holds a refraction of the judgment itself" is at
  `docs/arcs/checker-core-arc.md:68`, under *What the tree already holds*, not §3.
- Phase 6 row E is `tools/test/linear-mint.sh:266-347`; `:349` opens row F.
  Both citations, §1 and §6.
- Question 6: `CK35`'s rule 5 checks the type argument and rule 6 refuses it;
  the citation is `:300-305`.
- §6 size: `diag.chiral` has seven tables matching `subj-field-binder`, the
  seventh at `:503`; about 9 lines there, not 8.
- §3's census sentence covered the first leg only. It now says so and cites
  `CK35`'s count for the second (`docs/arcs/parts/checker-core-CK35.md:127`).
- Question 5: `CK13` is minted as `E6` and `built`, and its *Wanted* does not
  list a redundant-default refusal (`docs/arcs/checker-core-arc.md:213`). The
  disposition now says the refusal reaches it only by a `revisit`, with A2
  holding P8 admitted until then.

**Residue for the session, none blocking.**
- **R1.** The prior art on `_` over a linear sum, GHC `LinearTypes`, Idris 2 and
  Rust's affine `_` arm, was unpinned at audit time; FD-161 pins it (2026-11-07).
- **R2.** §2's "at HEAD `30818cf3`" was not checked against history, since this
  run does not run git. The spans were re-opened in the working tree at
  `b4ee8042` instead.

**Next.** The session runs `pack.py checker-core/CK32 --mint`, then
`design-to-spec` on the minted element.
