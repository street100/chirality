---
row: checker-core/CK20
arc: checker-core
title: the captured quantity of a closure
kind: law
origin: new
req: 3, 1
status: draft
updated: 2026-11-07
---

# checker-core/CK20: the captured quantity of a closure

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** a closure that captures a value of a linear type is itself used
  exactly once, on every path, including the path where it leaves the body that
  holds the value through a return. PRB-101's probe is refused at load, and the
  refusal is read by an assertion with an admit control beside it.
- **Boundary:** the closure half of PRB-101. The row refuses PRB-101's own
  probe, CK-05's `mk2` and
  `tools/test/samples/punch/reject_partial_app_bound_omega.prog`, each a closure
  over a linear value. A fresh linear value at an ω seat that a type variable
  opens, `reject_unbound_linear_drop_at_omega.prog` and
  `reject_unbound_linear_used_twice.prog` in the same directory, builds no
  closure. It is PRB-127's case (`records/lenses/problems.md:1781`); §3 states
  why the arrow mark cannot reach it and §5 where it goes.
  ⚑ *The row read as all of PRB-101 until 2026-11-07, when those three fixtures
  checked OK at exit 0 and two of them held no closure (`records/checker-core.md`
  CK-11).*
- **Serves:** requirement 3 of [[arcs/checker-core-arc]], "A rule the tree
  records as refusing refuses every case it claims to refuse". The rule is
  E159's binder rule, which [[banks/capability]] shard B.3 records as the reason
  "A held port cannot be *copied* into two authorities"
  (`docs/banks/capability.md:145-150`). Requirement 1 is served by the new
  refusal's assertion.
- **Goal:** [[goals/self-hosting]], condition 4, through requirements 1 and 3.

## 2. What the tree holds

- **Bank:** [[banks/capability]] shard B names q1 linearity as one of four
  mechanisms where "pulling any one leaks" (`docs/banks/capability.md:131-134`)
  and places it at `is-linear` and `linear-binder-bad`
  (`docs/banks/capability.md:145-150`). The bank says nothing of closures. No
  bank holds a refraction of the judgment itself, as the arc records.

| what exists | where | rung | reached by |
|---|---|---|---|
| linearity judged on the type: a registered porttype atom or a linear data, and `_ false` for everything else, `v-pi` and a type variable included | `lib/typing/kernel.chiral:335-340` | IMPLEMENTED | `linear-binder-bad`, the loader's field rule |
| the binder rule: a linear type binds at `1` only | `lib/typing/kernel.chiral:370-371`, called at the Pi binder `:1044-1051` and the let binders `infer-let2` and `check-let2` | ENFORCED, Phase 6 at `tools/test/run-tests.sh:147` | every compile |
| the data-field twin of the same rule, on the same `is-linear` | `linear-bad?`, `lib/module/loader.chiral:556-557` | IMPLEMENTED, asserted nowhere (`CK15`) | data install |
| the Pi carries a binder quantity and a seat, and nothing for its closure; the seat is a one-field record over the arrow's effect row since `E39` | `t-pi` at `lib/surface/syntax.chiral:25`, `Seat` at `:12-14`; `v-pi` at `lib/typing/kernel.chiral:27`, `VSeat` at `:39` | IMPLEMENTED | every arrow |
| conversion compares the binder quantity by `qeq` and the rows by mutual inclusion | `conv-struct`, `lib/typing/kernel.chiral:773-786`, `qeq` at `:779` | IMPLEMENTED | `conv` |
| `subtype` has a `v-pi` arm: the binder quantity by `qeq`, the row by inclusion, the domain contravariant and the codomain covariant, so a `->` value passes where a `=>` is wanted. Two arrows never reach `conv-struct` from `subsume` | `lib/typing/kernel.chiral:906-930`, the arm at `:916-927`, `qeq` at `:918`; added by `9bb5f96c` (`E39` step 2, 2026-11-06) | IMPLEMENTED | `subsume` |
| lam introduction audits its own binder and returns the captured usage once | `check-body`'s `t-lam` arm, `lib/typing/kernel.chiral:1138-1144`, through `strip-binder` at `:671-674` | IMPLEMENTED | every lam |
| application scales the argument's usage by the binder quantity, the QTT app rule | `infer-app2`, `lib/typing/kernel.chiral:1074-1085`, the scale at `:1084` | IMPLEMENTED | every application |
| the instantiated field rule: each field type is evaluated under the constructor's type arguments, and a linear one at a quantity other than 1 is refused, at every constructor use | `ctor-field-types`, `lib/typing/kernel.chiral:1216-1227`, the refusal at `:1222-1224` | IMPLEMENTED | every constructor |
| the Pi binder rule judges the declared domain once, at formation, so `(ω _ A)` over a `(type 0)` variable forms, and `infer-app2` checks the argument against the instantiated domain and scales its usage without asking `linear-binder-bad` | `infer-pi-lin`, `lib/typing/kernel.chiral:1044-1051`; `infer-app2`, `:1074-1085` | IMPLEMENTED | every polymorphic def |
| the surface arrow: a head of `->` or `=>`, an optional leading row item on `=>`, and a list of binders `(q name ty)` | `lib/surface/parse.chiral:183-184`, `parse-arrow` at `:433-453`, `parse-binder` at `:489-493` | IMPLEMENTED | every signature |
| one written arrow is a chain of Pis and one multi-binder lam a chain of lams: `build-pis` builds a Pi between each pair of written binders, the row on the innermost, and `wrap-lams` nests the lams. A codomain written as its own arrow is a separate `s-arr`. The elaborator's six tables name atoms, constructors, data, globals, prims and shapes, and none says which type is linear | `build-pis`, `lib/surface/surface.chiral:145-150`; `wrap-lams`, `:135`; `s-arr` built at `lib/surface/parse.chiral:451`; `SEnv`, `surface.chiral:90-96` | IMPLEMENTED | every signature, every lam |
| a design that relies on a captured linear value forcing single use | `docs/examples/E39-effect-row.md:157-159` | DESIGNED | nothing |

**Probes, run 2026-09-30.** Each is a file fed to `bin/chirality check`. The
live binary is `bin/chirality-bin`. Three instrumented compilers were built
from a scratch copy of `lib/` and `prog/` with one edit each to
`lib/typing/kernel.chiral`, through the resolver and the live binary as
`bin/chirality:68-70` prints, and selected with `CHIRALITY_COMPILE`. Nothing
under `lib/` or `prog/` in the tree was touched.

- **P1** refuses a lam whose captured usage, after `strip-binder`, is non-zero
  at a binder whose type `is-linear` accepts.
- **P2** is P1 with a lam that is the direct body of a lam exempted, which is a
  curried spine `(lam (a b) …)`.
- **P3** is P2 plus a refusal of an application, outside head position, whose
  result is a `v-pi` and whose applied spine took an argument of linear type.

| source | live | P1 | P2 | P3 |
|---|---|---|---|---|
| PRB-101: `mk` of `(=> (1 b Backend) (=> I64 Unit))` returning `(lam (x) (backend-close b))`, then `(twice (mk (backend-open …)))` | OK | refused | OK | refused, partial application |
| CK-05's `mk2`: the handle bound at `1` in a let and the same closure returned | kernel OK, then `body is not a lambda chain` at lowering | refused at load | refused at load | refused at load |
| control: the closure passed to `twice` inside the body that holds `b` | `linear binder usage mismatch` | refused | refused | refused |
| the closure over `b` passed to a `(1 f (=> I64 Unit))` parameter and called once | OK | refused | refused | refused |

**Census, same day.** 303 check targets: the 198 `.chiral` files under `lib/`
and `prog/`, and the 105 files carrying `^(def compile-main` there. On the live
binary 274 check OK and 29 fail on refusals unrelated to this row; each probe
leaves the 29 as they are.

- P1 reddens **113 of 274**: 52 of 178 modules, 61 of 96 roots, among them
  `prog/prapanca/backend.chiral`, `lib/capability/session.chiral` and
  `lib/runtime/supervisor.chiral`.
- P2 reddens **0 of 274**. Every capture of a linear value in the tree is a
  multi-binder lam over a linear first parameter.
- P3 reddens **0 of 274**. No program in the tree applies such a spine partially
  and keeps the result.

**Census, 2026-11-07, of a codomain written as its own arrow.** A textual scan of
every `.chiral`, `.prog` and `.port` file under `lib/`, `prog/` and
`tools/test/samples/`, symlinks left out, for an arrow whose binder list holds a
`1` binder and whose codomain is a written unmarked arrow, at any position in any
form. The script is not in the tree. It finds four, and the same four whether or not
the binder's type is required to be one of the 95 linear names that the porttypes
and the data with a `1` field register:

- `mux-step : (=> (1 v SockVec) (=> I64 SockVec))`
  (`lib/capability/lincoll.chiral:80`), filled by `(lam (v ready) …)` (`:81-82`),
  whose inner lam captures `v`. Its callers apply it in full
  (`lib/runtime/supervisor.chiral:112`).
- CN-02's three `mk : (=> (1 s Sock) (=> I64 Unit))` probes under
  `tools/test/samples/_wip/`. With `(ulimit -s unlimited; bin/chirality check FILE)`
  at `80a32377` (`bin/chirality-bin` sha256 `17a6769dc042…`), `cn-cap-def-let1.prog`
  checks OK at exit 0, and `cn-cap-def-letw.prog` and `cn-cap-twice.prog` are refused
  with `load: field binder usage mismatch`, exit 1.

No extern has the shape. Every other capture of a linear binder in the tree sits
inside one written spine.

**Probes, run 2026-11-07 at `770550e7`.** Each with `(ulimit -s unlimited;
bin/chirality check FILE)` on the working tree's `bin/chirality-bin` (sha256
`de80e2bae703…`). The last three are one `compile-main` each over
`prelude/prelude` and `ports/ports`, their text in the row.

| source | result |
|---|---|
| `tools/test/samples/punch/reject_unbound_linear_drop_at_omega.prog`: `drop : (-> (0 A (type 0)) A I64)`, applied `(drop Fd (adopt-fd 5))` | OK, exit 0 |
| `reject_unbound_linear_used_twice.prog`: `use2 : (=> (0 A (type 0)) (=> (1 x A) Unit) A Unit)` applies `k` twice to one `(adopt-fd 5)` | OK, exit 0 |
| `reject_partial_app_bound_omega.prog`: `cl2 : (=> (1 f Fd) I64 Unit)`, `(cl2 (adopt-fd 5))` bound at an ω let and applied twice | OK, exit 0 |
| `reject_wildcard_arm_drops_linear.prog`: a `_` arm drops the fields of `sp-ok` | OK, exit 0. `checker-core/CK32`, outside this row |
| `(case (the (Maybe Fd) (some (adopt-fd 5))) ((none) 1) ((some f) 0))` | `load: linear field val`, exit 1 |
| the same with the handle bound first, `(let ((1 g (adopt-fd 5))) …)` | `load: linear field val`, exit 1 |
| `mk : (=> (0 A (type 0)) (=> Unit A) I64)` with body `(drop A (gen unit))`, `drop` as above, called `(mk Fd (the (=> Unit Fd) (lam (v) (adopt-fd 5))))` | OK, exit 0 |

## 3. The delta

The kernel judges linearity by kind and quantity by grade, and the two meet at
binders only. A closure is the one value whose type is formed without looking at
what it holds, so a linear value captured by a lam is carried on an arrow the
kind judgment calls unrestricted. The grade survives only while the captured
variable stays in the context being scaled (`:1084`); a return moves the closure
out of that context. Missing:

1. a place on the arrow that says the closure is used once;
2. a lam rule that refuses a linear capture into an arrow not so marked;
3. `is-linear` answering true for a marked arrow, which puts every existing
   binder rule (Pi, let, data field) in force over closures with no new site;
4. a Pi formed between two binders of one written arrow being marked when the
   arrow is formed, after a linear binder or inside a marked arrow, or P1's 113
   targets redden and PRB-101 still checks through partial application;
   ⚑ *This item read "an arrow after a linear argument in a curried spine being
   marked, at introduction and elimination alike" until 2026-11-07,
   [[decisions/decision-seal-block-mark]] option (f).*
5. a written form for the mark, for the positions no derivation reaches: a
   parameter that takes a linear closure, an annotation, a declared result;
6. the refusal asserted with its control.

**What the arrow mark cannot reach.** Usage is counted on binders. `infer-app2`
adds `uscale q au` to the callee's usage (`lib/typing/kernel.chiral:1084`), and
`au` is the argument's usage over the variables in context, so a call result
such as `(adopt-fd 5)` contributes zero and no audit counts it. What can hold a
fresh linear value is the type judgment where it comes to rest. The tree makes
it at Pi formation on the declared domain (`:1047`), at both let binders, and at
a constructor field under its type arguments (`:1222-1224`), which is why
`(some (adopt-fd 5))` at `Maybe Fd` is refused. It makes none where a Pi binder
is instantiated: `(ω _ A)` forms because `is-linear` answers `_ false` for a type
variable (`:335-340`), and `infer-app2` checks the argument against the
instantiated `Fd` without asking `linear-binder-bad` (`:1074-1085`). The first
two fixtures form no arrow over the handle, so a mark on the arrow has nothing
to sit on. Re-judging the instantiated seat does not close it either: `mk` drops
its fresh value inside the polymorphic body, at `drop A`, where the domain is
still the variable, and `mk`'s own instantiated type `(=> (=> Unit Fd) I64)`
holds no ω seat at `Fd`. The missing judgment is a linearity for the type
variable inside the body that binds it. Shape A meets the same gap: rule 2 makes
a marked arrow linear through `is-linear`, and the binder rule it feeds is the
one a type variable slips, so `(drop (=>1 I64 Unit) (cl2 (adopt-fd 5)))` would
drop a marked closure the way the first fixture drops a handle.
⚑ *This section read the closure crossing a return as the whole of PRB-101 until
2026-11-07; the measurement is §2's second probe table.*

**Verdict:** a real delta, in two parts. Items 1 to 6 are the closure's and stay
this row's. The type variable's linearity is a second delta, shaped in §4 as F
to H and homed in §5.

## 4. The shapes

### Shape A: a multiplicity on the arrow
- **Form:** `t-pi` and `v-pi` gain a field `m` of type `Qty`, `q1` for a closure
  used once and `qw` for an unrestricted one. The lam arm refuses a linear
  capture unless `m` is `q1`. `is-linear` gains a `v-pi` arm reading `m`.
  `conv-struct` and `subtype`'s `v-pi` arm compare `m` beside `q`. The
  elaborator marks, when it forms the arrow, a Pi between two written binders
  after a linear one, and every Pi of an arrow written `->1` or `=>1`. The
  precedent is Walker's containment rule for qualified types (ATTAPL, 2005,
  ch. 1), Alms's arrow qualifier (Tov and Pucella, POPL 2011), and System F°'s
  kinded arrow (Mazurak, Zhao and Zdancewic, TLDI 2010), where a closure's
  qualifier bounds the qualifiers of what it captures (WALKERSUB:319,
  ALMSLONG:1107-1110, FDEGTLDI:361-364) and a curried arrow's qualifier is what
  its inner closure captures (Alms's `K`, ALMSLONG:517-518), all pinned under
  [[records/findings]] FD-158.
  ⚑ *This read "The spine rule sets `m` to `q1` on a codomain arrow whose
  binder's domain is linear or whose own `m` is `q1`, both in `check-body` and in
  `infer-app2`" and "a curried arrow after a linear argument inherits it. None of
  the three is pinned in this tree" until 2026-11-07. FD-158 finds that rule in
  none of them (`records/findings.md:5240`, 6(d)), and
  [[decisions/decision-seal-block-mark]] replaced it.*
- **Costs:** a field on the Pi, so every pattern over `t-pi` or `v-pi` changes
  arity: 48 lines over 13 files under `lib/` and `prog/`, 41 carrying `(t-pi `
  and 9 `(v-pi `, measured 2026-11-07 (40 over 10 on 2026-09-30). A new
  `Subject` arm with its renderings in `lib/typing/diag.chiral`.
  A printer case in `lib/surface/pretty.chiral`, or a `type mismatch` between a
  marked and an unmarked arrow prints two identical types. A surface spelling.
  The elaborator learns which types are linear, which none of its tables holds
  (`lib/surface/surface.chiral:90-96`).
- **Forbids:** returning, duplicating or dropping a closure over a linear value;
  passing it where an unrestricted arrow is expected. Wanted, each of them.
  Through a seat a type variable opens, the drop passes until §3's second part
  is closed (§5). Rule 1 has the same gap: inside a body that binds
  `(0 A (type 0))`, a capture of a variable of type `A` reads as unrestricted,
  so the body can drop or return an unmarked closure over a value that is
  linear at instantiation. Both rules ask `is-linear`, which answers `_ false`
  for a type variable (`lib/typing/kernel.chiral:335-340`). ⚑ *This line read
  without that limit until 2026-11-07, `records/checker-core.md` CK-11; the rule 1
  half was added by the DESIGN audit the same day.*

### Shape B: a capture annotation on the lam
- **Form:** the lam records the set of linear variables it captured, and the
  checker consults it at the binder where the closure comes to rest.
- **Costs:** the set names variables of the body that built the closure. After a
  return those variables are out of scope, and the caller holds a type only.
  Carrying the set across the return means summarising it into the type, which
  is Shape A.
- **Forbids:** nothing across a return, which is the defect.

### Shape C: no linear capture at all
- **Form:** P1 as the rule. A lam may not capture a value of linear type.
- **Costs:** P1 measured 113 of 274 passing targets red, every one a curried
  spine. With the spine exempted (P2), it still refuses the in-body pattern that
  checks today and that `docs/examples/E39-effect-row.md:157-159` builds its
  one-shot continuation on.
- **Forbids:** every continuation over a linear value. Unwanted.

### Shape D: fold the mark into the seat
- **Form:** `Seat` is a one-field record over the arrow's effect row since `E39`
  (`lib/surface/syntax.chiral:12-14`; `VSeat` at `lib/typing/kernel.chiral:39`).
  It gains `m` as a second field, and rules 1 to 4 read it there. This is A's
  rule set on another carrier; the two differ in carrier and cost only.
- **Costs:** 16 lines over 5 files carry `(seat ` or `(vseat `, against A's 48
  over 13. Every reader of the seat is an effect judgment: `seat-sub` at
  application (`lib/typing/kernel.chiral:1082`), `row-veq` in `conv-struct`
  (`:780-782`) and `row-vle` in `subtype` (`:919-921`). Each would carry a field
  that is no effect, and `is-linear` would read the effect seat to answer a kind
  question.
- **Forbids:** what A forbids. Unwanted for the carrier: the seat holds what a
  call does, and the mark says how often the closure may be held, which is the
  kind side §5 keeps it on.
  ⚑ *This shape read "`Seat` grows from two points to four" and was refused for
  tying the row to `M9` until 2026-11-07. `E39` step 2 (`9bb5f96c`) made the seat
  a record over the row, and `M9` is built as `E258`.*

### Shape E: linear values only through continuations
- **Form:** the Linear Haskell reading, where the multiplicity sits on the
  binder and a linear value is never returned by a function, so every extern
  that mints one takes a continuation.
- **Costs:** every extern whose result is a linear porttype changes shape, and
  E159's rule that such a mint crosses as `=>` is rebuilt around a different
  discipline.
- **Forbids:** the tree's kind-based linearity (`lib/typing/kernel.chiral:330`,
  "linearity is a property of the type"). Unwanted.

**Shapes for §3's second part.** F, G and H answer the type variable's delta.
None is this row's work; they are kept here so the row that takes it starts
from them.

### Shape F: re-judge the binder rule at the instantiated seat
- **Form:** `infer-app2` asks `linear-binder-bad sig q dom` of the instantiated
  domain before it scales, the Pi seat's twin of `ctor-field-types`
  (`lib/typing/kernel.chiral:1222-1224`). It counts on the value's type at the
  seat, which a call result carries with no binder.
- **Costs:** one arm and a `Subject` for the seat. A bound linear value passed
  at such a seat changes refusal, from `binder usage mismatch` to the new one,
  and Phase 6's assertions read the old text.
- **Forbids:** the first two fixtures. It misses `mk`, whose drop sits at a seat
  whose domain is the variable, and whose instantiated type shows no ω seat at a
  linear type. Incomplete alone.

### Shape G: a linearity for the type variable
- **Form:** a type binder states whether its variable may stand for a linear
  type. One that may not refuses a linear type argument at its `0` seat, which
  refuses `(drop Fd …)` at `Fd`. One that may answers true to `is-linear` inside
  its body, so the existing binder rule refuses `(ω _ A)` at formation and
  `(drop A …)` inside `mk`. `is-linear` reads the context to learn a neutral's
  kind. The precedent is System F°'s two kinds, the unrestricted one below the
  linear one (Mazurak, Zhao and Zdancewic, TLDI 2010), Alms's qualifier-bounded
  type variables (Tov and Pucella, POPL 2011), and Rust, where a generic `T`
  moves unless it is bounded `Copy`. None is pinned in this tree.
- **Costs:** a spelling for the linear-capable binder, which is an author call,
  and a default: `(type 0)` unrestricted with a linear-capable form opted into,
  or the reverse as Rust has it. `is-linear` takes a context at every caller.
  Data parameters are type binders too, so `(Maybe Fd)` as a type falls under
  the default. The census of polymorphic defs and data the tree instantiates at
  a linear type is unmeasured.
- **Forbids:** the three no-closure probes, and a marked closure dropped through
  `drop`. Wanted.

### Shape H: bind every call result
- **Form:** the elaborator binds each argument that is a call at a quantity its
  type sets, before the application, so `uscale` has a variable to count.
- **Costs:** a rewrite at every application. In `mk` the binder's type is the
  variable `A`, so it binds at ω and the drop passes.
- **Forbids:** what F forbids, by a longer road, and it misses what F misses.

## 5. The call

- **Chosen:** Shape A. B reduces to A at the return, C refuses the one capture
  that is sound, D puts a kind on the effect seat, and E replaces the rule E159 and the
  capability bank rest on. A keeps the kind judgment and the grade judgment
  separate and adds the mark to the kind side, where `is-linear` already sits.
- ⚑ **Re-called 2026-11-07 against PRB-101 re-widened (`records/checker-core.md`
  CK-11): Shape A stays chosen for the closure half, and the row is rescoped.**
  A refuses every case §1's boundary keeps, and none of F, G or H reaches a
  closure. A does not reach the type variable. Of F, G and H, G alone reaches
  `mk`. G is a kind judgment with its own spelling call and census, and it
  closes the no-closure cases with A or without it, so it takes a roster row of
  its own homing PRB-127 and the no-closure half of PRB-101,
  `checker-core/CK35` (`docs/arcs/checker-core-arc.md:235`). Rules 1 and 2 both
  ask `is-linear`, so their guarantee through a type variable waits on that row.

**The rules, as the SPEC will state them.**

1. **Lam.** Checking `(t-lam b)` against `v-pi qp s dom cod m`: after
   `strip-binder`, if the captured usage is non-zero at any binder whose type is
   linear and `m` is not `q1`, refuse with `(r-linear (subj-lam-capture) m)`.
2. **Linear arrow.** `is-linear` answers true for `v-pi` with `m` at `q1`, so
   `linear-binder-bad` and `linear-bad?` refuse it at `0` and ω.
3. **Formation.** A Pi that `build-pis` forms between two binders of one written
   arrow (`lib/surface/surface.chiral:145-150`) is marked `q1` once any binder
   before it is linear (every Pi after the first linear binder, since each inner
   λ of the chain holds it; ⚑ read "when the binder before it is linear" until
   the 2026-11-07 SPEC re-audit, whose `open-stream` case at
   `lib/protocol/http.chiral:761` shows next-Pi-only would refuse falsely), and
   every Pi of an arrow written `->1` or `=>1` is marked.
   A partial application at such a Pi holds the binder's value or the one-shot
   closure, and the inner lam of every inhabitant holds it too, since a
   multi-binder lam is nested (`wrap-lams`, `:135`) and a binder at `1` is used in
   the innermost body. So the formed mark is what the inhabitant captures, Alms's
   `K` (ALMSLONG:517-518) and T-Abs_alg (ALMSLONG:1246). A codomain written as its
   own arrow keeps its written mark, and rule 1 checks the lam that fills it
   (F°'s T-LAM, FDEGTLDI:361-364; Walker's T-Abs, WALKERSUB:319). The mark is in
   the type: `conv` and `subtype` compare it by rule 4, `infer-app2` reads it off
   the codomain's instance, and nothing is set at `check-body` or at
   `infer-app2`. `build-pis` has no `Sig`, so the elaborator is handed the names
   `is-linear` reads (`sig-latoms`, `sig-ldatas`, `lib/typing/kernel.chiral:338-339`)
   and judges a binder's written type off the syntax, as `ty-result-linear` does
   (`:384-389`): a registered atom, a linear data, or a marked arrow. A type that is
   a variable marks nothing (Scope).
   ⚑ *This rule read "**Spine.** The codomain instance of a `v-pi` whose domain is
   linear, or whose `m` is `q1`, has its `m` set to `q1` if it is a `v-pi`. Applied
   where `check-body` instantiates `cod` and where `infer-app2` does" until
   2026-11-07. [[decisions/decision-seal-block-mark]] option (f) replaced it,
   `records/author-calls.md:757` with FD-158. The one-spine signatures keep their
   text. A codomain written as its own arrow over a capture of the linear binder
   writes `=>1`, one site in the tree (`mux-step`, §2's census of 2026-11-07).*
4. **Conversion and subtyping.** `conv-struct` and `subtype`'s `v-pi` arm
   compare `m` by `qeq` beside `q` (`lib/typing/kernel.chiral:779`, `:918`).
   `subsume` sends two arrows to `subtype`'s arm and never to `conv-struct`, so a
   comparison in `conv-struct` alone lets a marked arrow pass where an unmarked
   one is wanted, and a partial application of `cl : (=> (1 b Backend) I64 Unit)`
   passed to `twice` checks. An unmarked function passes where a marked one is
   wanted by eta, `(lam (x) (g x))`, which checks against either.
   ⚑ *This rule named `conv-struct` alone until the DESIGN audit of 2026-11-07;
   `subtype` gained its `v-pi` arm at `9bb5f96c` (`E39` step 2, 2026-11-06).*
   ⚑ *Its example was PRB-101's `(twice (mk …))` until 2026-11-07. Under rule 3
   as it now reads, `mk`'s written codomain is unmarked and rule 1 refuses `mk`'s
   lam.*

**Scope.** Rules 1 and 2 ask `is-linear`, which answers `_ false` for a type
variable (`lib/typing/kernel.chiral:335-340`). Inside a body that binds
`(0 A (type 0))`, a capture of a variable of type `A` makes no closure linear,
and a marked closure passed at an ω seat that `A` opens,
`(drop (=>1 I64 Unit) (cl2 (adopt-fd 5)))`, is dropped. Both close with
`checker-core/CK35`, and this row's gate asserts neither. Rule 3 reads a binder's
written type, so after `(1 a A)` it marks nothing: a partial application there, a
field of arrow type, and a written codomain arrow over `a` are unmarked, and the
class closes with `checker-core/CK35` as well. Deriving the mark at `infer-app2`
from the applied argument's instance is the elimination half of the rule 3 that
was replaced, under another name, and it is not taken
([[decisions/decision-seal-block-mark]], its settling note's second correction).

**Soundness.** The rule rests on the containment rule of the qualified-type
literature in Shape A: a closure is at least as restricted as what it captures,
and a restricted value is used once. That literature proves it over calculi
with qualifiers and no grades. The composition with QTT grades on binders is
argued here and proved nowhere: rule 1 reads the grade only to learn whether a
captured variable is used, rule 2 feeds the result into the existing binder
rule, and the usage algebra of `lib/typing/qtt.chiral` is untouched. FD-62
records that the one mechanised seal proof covers a non-substructural calculus;
this row adds no seal and does not lean on FD-62. `M9` is built as `E258`
(`docs/arcs/memory-discipline-arc.md:108`) over arrows that carry no `m`, and
its design names no linear arrow; a seal over a marked arrow is the composition
FD-62 names, and it falls to this row's SPEC. ⚑ *This read "Once `M9` lands …
`M9`'s design owes it" until 2026-11-07.*

**The seal.** The author's 2026-09-30 ruling on E159 ([[records/author-calls]],
the `ruled` row) makes the buffer effectful and the seal its own item, and
`memory-discipline/M8` now carries an unrestricted, region-tagged handle
(`docs/arcs/memory-discipline-arc.md:107`). `M9` closes an escaping closure by
the region in its effect (`docs/arcs/memory-discipline-arc.md:108`). This row
closes it by the linearity of what it captured. The two sit on different fields
of the arrow and each refuses its own case without the other. The seal keeps one
form: its block is `(1 k (=>1 (row (st s) e) (0 s Region) Unit A))`, marked on both
its Pis, and its result is `A` as the caller writes it
([[decisions/decision-seal-block-mark]] (f); the SPEC's step 3).

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Is the mark keyed to the captured value's kind, or to any `1` binder it captures? | RESOLVED: the kind | `lib/typing/kernel.chiral:330`: "linearity is a property of the type"; E159's rule reads `is-linear` (`:370-371`). A `1` binder over `I64` stays an audit and makes no closure linear |
| 2 | Exactly once, or at most once? | RESOLVED: exactly once | `strip-binder` audits by `qfits` against `q1` (`lib/typing/kernel.chiral:671-674`); a dropped closure drops the handle it holds |
| 3 | Subsumption from unmarked to marked, or equality? | RESOLVED: equality, eta as the coercion | the binder quantity is compared by `qeq` in `conv-struct` and in `subtype`'s `v-pi` arm (`lib/typing/kernel.chiral:779`, `:918`), and `m` is a quantity on the same Pi. The row is compared by inclusion in `subtype` (`:919-921`), so a `qw` below `q1` there is the one-comparison alternative; the tree orders no Pi quantity, and the equality follows `q`. ⚑ *This cell cited the seat's equality until 2026-11-07; `9bb5f96c` made the seat subsume, and `q`'s `qeq` carries the resolution alone* |
| 4 | The surface spelling of a marked arrow | ⚑ **RULED 2026-10-01: (a), `->1` and `=>1`** | `records/author-calls.md:538`, `ruled` with `enforcement/N25`'s row. The author's words: *"(a) ->1 and =>1"*. Below |
| 5 | The mint rule of E159 for a def returning a linear closure | RESOLVED: unchanged | a closure is built from values already in the linear context; nothing crosses. `ty-result` walks past every arrow (`lib/typing/kernel.chiral:348-349`) and stays as it is |
| 6 | Does the arrow mark close a fresh linear value at an ω seat a type variable opens? | ⚑ RESCOPED 2026-11-07: it does not; `checker-core/CK35` takes it | §3's second part and Shape G; PRB-127 (`records/lenses/problems.md:1781`); the no-closure probes of §2; the roster row at `docs/arcs/checker-core-arc.md:235`. G's default is that row's open call (`records/author-calls.md:756`) |

### Ruled 4: how a linear arrow is written

⚑ **RULED 2026-10-01 by the author, option (a), as recommended:** *"(a) ->1
and =>1"* (`records/author-calls.md:538`). A marked arrow takes the head `->1`
or `=>1`: the quantity on the arrow head as `(1 b T)` writes it on a binder,
and the seat stays on the head where it is. The same row rules
`enforcement/N25`'s row as *"(a) Leading (row ...) item"*, so a linear
effectful arrow with a row reads `(=>1 (row put) (1 h Fd) I64)`: the quantity
on the head, the row first among the items. This section was NEEDS-AUTHOR 4 and
kept the frontmatter at `blocked`; the question as put to the author follows.

**In plain words.** Rule 3's derivation covers every curried spine written as
one arrow, which is every site the tree has but one (P2 and P3, 0 of 274; §2's
census of 2026-11-07). A written mark is needed only where no derivation reaches:
a parameter that takes a linear closure, as in the fourth probe row, an
annotation `(the T (lam …))`, a declared result that returns a closure over a
handle bound inside the body, as `mk2`, and a codomain written as its own arrow
over a capture of the linear binder, as `mux-step`. One site in the tree needs it
today, `mux-step`. Every new program that passes a one-shot continuation over a
handle needs it, `E39`'s `handle-div` among them.
⚑ *This read "Rule 3's derivation covers every curried spine, which is every site
the tree has" and "Zero sites in the tree need it today" until 2026-11-07, when
rule 3 became the mark formed with the arrow.*

**Measurement.** Quantities are written as a leading numeral on a binder,
`(1 b Backend)` (`try-qbinder`, `lib/surface/parse.chiral:58-80`, which takes
exactly three items), and any other item gets `2` as an unnamed binder (`:493`).
A two-item `(1 T)` in a binder list therefore reads as the binder `(ω _ (1 T))`,
so the numeral-prefix form collides with it and the options below leave it out.

**Options.** (a) two new heads `->1` and `=>1`, the quantity written on the
arrow the way it is written on a binder; (b) the lollipop heads `-o` and `=o`;
(c) a wrapper `(once T)` legal only around an arrow.

**Recommendation, taken:** (a). It spells the field it sets, reuses the numeral the
binder already uses, and leaves the seat on the head where it is.

## 6. The mint packet

- **Elements:** one. The mark, the lam rule, the `is-linear` arm and the
  formation rule constrain each other: without rule 3, rule 1 reddens 113
  targets; without rule 1, rule 2 has nothing to judge.
  ⚑ *This read "the spine rule" until 2026-11-07. The catalog and ledger rows
  below are E260's as minted; `docs/elements/catalog.md` and
  `docs/elements/ledger.md` still carry the spine rule's text and owe the
  amended wording given here.*
- **Band:** `UNASSIGNED`. The arc reserves no block.
- **Catalog row:**
  `| E<NN> | **A closure over a linear value is linear**: the Pi carries a multiplicity `m`; a lam whose captured usage touches a linear binder checks only against an arrow at `m = 1`; `is-linear` answers true for such an arrow, so E159's binder rules and the loader's field rule hold over closures outside a seat a type variable opens (`checker-core/CK35`); `conv` and `subtype` compare `m`; a Pi formed after a linear binder, or inside an arrow written `->1` or `=>1`, is marked with the arrow, and a codomain written as its own arrow keeps its written mark. Refuses PRB-101's closure cases, its own probe and `reject_partial_app_bound_omega.prog`, and CK-05's `mk2`; the 2026-09-30 probe kernels for the lam and spine rules reddened none of 274 passing targets, and one site, `mux-step`, writes its codomain `=>1` | design; `lib/surface/syntax.chiral`, `lib/typing/kernel.chiral`, `lib/typing/diag.chiral`, `lib/surface/surface.chiral`, `lib/surface/parse.chiral`, `lib/surface/pretty.chiral` | qualified types with closure containment, Walker ATTAPL ch. 1, Alms, System F° (law) | SH |`
- **Ledger row:**
  `| E<NN> | kernel | design | A closure over a linear value is linear: the Pi's multiplicity, the lam capture rule, `is-linear` over arrows, the mark formed with the arrow. Check: a gate phase with PRB-101, `mk2`, `reject_partial_app_bound_omega.prog`, the parameter case and a partial application passed to an unmarked seat refused, and the in-body single use, a curried spine over a linear first parameter and a written `=>1` codomain admitted; four mutants run against it, each with its pinned red set: rule 1's capture test removed (PRB-101, `mk2` and the parameter case lose their refusal), rule 2's `v-pi` arm removed (the partial-application probe checks), rule 3's mark after a linear binder removed (the curried-spine control is refused), `m` left out of `subtype`'s comparison (the partial application passed to `twice` checks); BUILD RULE `C1 == C2` | `checker-core/CK20` | SH |`
- **Size:** about 14 files and 230 lines. The field is 48 pattern lines over 13
  files (`grep -rn '(t-pi \|(v-pi '` over `lib/` and `prog/`, 2026-11-07; 40
  over 10 on 2026-09-30), about one line each, and the `subtype` comparison one. The probe kernels put rules 1 and 3 at about 45 lines;
  the `Subject` arm about 8 lines, one in the sum at
  `lib/typing/diag.chiral:80-92` and one in each table that lists
  `subj-lam-binder` (`:176`, `:193`, `:355`, `:368`, `:393`, `:424`, `:496`); the spelling about 15
  lines in `parse-arrow` and the elaborator; the printer about 5; a gate script
  with four probes, two controls and the ledger row's four mutants about 90,
  plus one `run_phase` line. ⚑ *This read "five probes and two controls" against
  a ledger row naming four and one, and named no mutant, until the DESIGN audit
  of 2026-11-07.*
- **Related:** [[arcs/checker-core-arc]], `checker-core/CK18`,
  `checker-core/CK15`, `checker-core/CK35`, `memory-discipline/M9`, [[records/findings]] FD-62,
  `records/lenses/problems.md` PRB-101 and PRB-127, `records/checker-core.md`
  CK-05 and CK-11.

### Needed and unrostered

| what | why this row needs it | where it would go |
|---|---|---|
| a pinned source for the containment rule | §5's soundness names Walker, Alms and System F°. Shape G leans on F°'s kinds, Alms's bounded type variables and Rust's `Copy` | ⚑ held: pinned 2026-11-07 under FD-158 (`records/findings.md:5226-5245`), Walker, Alms, F°, and Rust's closure traits and `thread::scope`. This cell read "no pin in the tree carries any of them" until then |
| a roster row for the type variable's linearity | §3's second part and Shape G. PRB-127's owner line names it (`records/lenses/problems.md:1791`) | ⚑ held: rostered 2026-11-07 as `checker-core/CK35` (`docs/arcs/checker-core-arc.md:235`), its default the open call at `records/author-calls.md:756`; that row's `element-design` puts G's spelling to the author |
| E39's one-shot continuation typed with a marked arrow | `docs/examples/E39-effect-row.md:157-159` passes a capture of `s2` to `handle-div`; under this row that parameter must be a linear arrow or the lam is refused | `E39`'s design, homed on the enforcement arc |
| the capability bank's shard B.3 sentence | "A held port cannot be *copied* into two authorities" (`docs/banks/capability.md:150`) is false through a returned closure until this row builds, and through a seat a type variable opens until `checker-core/CK35` builds | a `doc-audit` of [[banks/capability]] |
| the author-call row for NEEDS-AUTHOR 4 | the rule that a NEEDS-AUTHOR earns a row | ⚑ held: registered and ruled 2026-10-01 at `records/author-calls.md:538` |
