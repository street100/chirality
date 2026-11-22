---
row: lowering-and-emit/LE85
arc: lowering-and-emit
title: type-level content erases where it should and type computation lowers
kind: law
origin: new
req: 8
status: draft
updated: 2026-11-22
---

# lowering-and-emit/LE85: type-level content erases where it should and type computation lowers

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

Measured at HEAD `a8f70a0c`, 2026-11-22. `git status --short lib` is empty, so
every `lib/` line below reads as committed. The scaffold was not run: `pack.py
--start` writes the arc file, which the orchestrating session holds. The roster
row's move from `open` to `designed` is that session's.

Every probe below ran under `tools/contain/contain.sh`, one at a time. Two
instruments: the inventory's census probe `skip-census` as archived in
`records/probes/session-5ac3cc62-lowering-inventory.tar.xz` (built at `8e65fe1e`;
`lib/lowering/` is unchanged since), and the same probe rebuilt over a scratch
copy of `lib/` carrying §5's prototype, beside a compiler `C1` built from that
copy by the committed binary. The prototype diff and the probe sources are
archived in `records/probes/session-5ac3cc62-le85.tar.xz` (`le85/proto/proto.diff`,
`le85/run/p*.prog`). The DESIGN audit's probes (`a*`, `b*`, `d*`), its two variant
diffs and its logs are archived in `records/probes/session-5ac3cc62-le85-audit.tar.xz`.

## 1. The obligation

- **The row:** a type that appears where a value is kept lowers to the erased
  word and the program runs; a type computed by a type-level `case` lowers, to
  the arm's carrier where the scrutinee is a known constructor and to the
  erased word otherwise; and an erased-kind type (`Region`, `Row`) standing as a
  type lowers to the erased word. None of the three is reported as a skip.
- **Serves:** requirement 8 of [[arcs/lowering-and-emit-arc]], "Every def that
  loads lowers, or the refusal names why", read under the direction at the
  arc's end (2026-11-22), where the refusal clause covers only a form with no
  meaning below the type check and every other skip is debt `LE79` to `LE88`
  pay (`docs/arcs/lowering-and-emit-arc.md:245`, `:731-737`).
- **Goal:** [[goals/enforcement]], condition 2, which requirement 8 serves
  (`records/author-calls.md:708`).

## 2. What the tree holds

- **Bank:** [[banks/erasure]]. Shard A (`docs/banks/erasure.md:78`) is quantity
  erasure, built in the kernel, erased less by the lowering; shard D (`:81`)
  drops a type-kinded closure capture; shard F (`:83`) is the uniform erased
  word, `nt-word` to `tt-word`, matching any one-word type; shard G (`:84`) is
  the peel's kept domains, `(t-var i)` to `nt-word`, with erased arguments
  dropped at global and primitive heads only; shard H (`:85`, the note at
  `:88-97`) is type-level def removal, whose deliberate exit files the same
  `sk-peel` record as a failure. None of the shards places a type term in a
  kept body position, a type-level `case` in a signature, or an erased-kind type
  as a type argument. The bank's residue item 6 (`:251-257`) is `LE60`, which
  does not reach any of the three either (below).

### The census, re-read

`records/lowering-and-emit.md` LE-33 and the archived `INVENTORY.md` file the
three causes from one classifier, `scripts/classify.py:6-9` in the archive: a
peel record whose reason holds `Region` is C2, one holding `(case` is C3, and
**any** other peel record whose reason begins `body` is C4. Re-running the
archived probe on every root the inventory names for C4 splits C4 in two.

| def | root | the archived probe prints | what it is |
|---|---|---|---|
| `usep` | `tools/test/samples/e256_erased_arg.prog`, `prog/samples/e315/e256-erased-unused.chiral` | `REC peel usep \| body: I64` | a type term, `I64`, kept at a local head: `(f I64 7)` with `f : (-> (0 A (type 0)) A A)` (GAP-32, `records/lenses/gaps.md:439`) |
| `lt-of` | `tools/test/samples/e276/a1.chiral` (and `a2`, `a5`) | `REC peel lt-of \| body: (type 0)` | the loader's placeholder: `(declare lt-of …)` then a four-item `(def lt-of TYPE BODY)` conses a second entry, and the declare's stored body is `(t-type 0)` (`lib/module/loader.chiral:420-428`); the peel walks both (PRB-217) |
| `pr-recs-go` | `tools/test/samples/e248_text_probe.chiral:110` | `REC peel pr-recs-go \| body: (type 0)` | a declare with no def anywhere in the file: the placeholder again |
| `command-loop-inner` | `prog/scriba/dispatch.chiral:55`, checked as its own root | `REC peel command-loop-inner \| body: (type 0)` | declared there, defined in `prog/scriba/command-loop.chiral:2797`, which the module alone does not import: the placeholder again |

A minimal pair confirms the second class: `(declare f (-> I64 I64 I64))` followed
by `(def f (-> I64 I64 I64) (lam (n k) k))` prints `REC peel f | body: (type 0)`
(probe `m4`), and the same def with no declare prints nothing (`m2`). So three
of C4's five defs are not type-level content at all. They are owned and
designed already: `E315` step b passes a shadowed entry with no record
(`docs/elements/specs/E315-def-refused-unlowerable-SPEC.md:164-185`), and `E328`
completes a pending declare in place and refuses one never defined as
`declared and never defined: n` (`docs/elements/specs/E328-global-installs-once-SPEC.md:20-24`,
`:64`). Both are audited and unbuilt; `peel-globals` has no seen list at HEAD
(`lib/lowering/compile-front.chiral:362-369`).

### C4 proper: a type term in a kept position

`term->ncore` (`compile-front.chiral:147-174`) converts a body. Its arms cover
variables, globals, primitives, literals, annotations, lambdas, applications,
lets, constructors and cases; the six type formers of `Term`
(`lib/surface/syntax.chiral:22-39`: `t-type`, `t-pi`, `t-primty`, `t-tcon`,
`t-refine`, `t-row`) fall to `(_ (none))` at `:174`, and the def is dropped at
`:368`. An application drops an argument only at a position `emap` names, and
`emap` answers only for a `t-global` or `t-prim` head (`:161-162`), from the
callee's `q0` binders (`ty-erased`, `:207-211`). Probes over the archived
probe, each refused on the committed binary:

| probe | form | committed binary |
|---|---|---|
| `p1` (`LE60`'s `tw`) | `(cb I64 4)`, `cb : (-> (w a (type 0)) (-> a a))` | `REC peel go \| body: I64`; `REC peel idp \| parameter 1: (type 0) has no runtime carrier` |
| `p2` | `(idw I64 7)` at a global, `idw : (-> (w a (type 0)) a a)` | `body: I64` on the caller, `parameter 1: (type 0)` on `idw` |
| `p3` | `(let (0 T I64) x)` | `REC peel f \| body: I64` |
| `p4` | `(let (w T I64) x)` | the same |
| `p6` | `(let (0 T (case b (true I64) (false Str))) 3)` | the same |
| `p7` | `(def MyT (type 0) I64)`, a type-level def | `REC peel MyT \| codomain: (type 0) has no runtime carrier` |
| `p5` (control) | `(let (0 y 5) x)` | lowers |

`LE60` (`E325`, SPEC audited, unbuilt) blanks an argument at a `q0` domain of a
local head and drops `q0` constructor fields
(`docs/elements/specs/E325-lowering-erases-every-position-kernel-SPEC.md:27-41`),
so it clears `usep` (its Phase 57 row R19, `prog/gate-closure-dispatch.chiral:194`,
re-recorded to exit 7 by its step 3). It keys on quantity, so it leaves a type at
a quantity-ω domain refused by name (`tw`, its non-goals `:43-47`;
`docs/arcs/parts/lowering-and-emit-LE60.md:96-99`, `:274`), and it does not touch a
`let` binding a type or a type-level def.

**A type value is unobservable at run time.** `check-case` types a scrutinee
only when it is a data type and refuses any other with `jg-scrut-nondata`
(`lib/typing/kernel.chiral:1734-1747`), so no `case` inspects a type; every
primitive that names a type takes it at `q0` (`lib/memory/seal.chiral:18`,
`lib/memory/buf.chiral:41-43`; the audit's grep of all 120 `extern` lines in
`lib/` finds no binder of universe type at `1` or `w`). A type cannot reach a
polymorphic primitive as a value either: `(type l)` has type `(type l+1)`
(`kernel.chiral:1063`), so an argument at a `(0 A (type 0))` binder is never itself
a type. A type held at `w` is therefore a value no lowered
instruction reads. The floor already writes a placeholder word for a position
that carries nothing: an erased position gets `(i-const d (tt-word) 0)`
(`lib/lowering/upper/lower.chiral:439-461`).

### C3: a type computed by a type-level `case`

`term->ntalty` (`compile-front.chiral:90-102`) reads primitive types, applied data
types, refinements, type variables and arrows; a `t-case` falls to `(_ (none))` at
`:102`. The same function serves a def's signature (`peel-def`, `:265-277`), a
data field (`field-tys->n`, `:375`) and an extern's signature (`prims->n`,
`:473`), so the extern drops with no record. The archived probe over the four
fixtures of `E278`'s Phase 75 (`tools/test/stuck-case.sh:11`):

| fixture | form | prints |
|---|---|---|
| `tools/test/samples/e278/a1.chiral` | `d : (-> (w b Bool) (case b (true I64) (false Str)))`, body `(e b)` over a fixture extern | `REC peel d \| codomain: (case`; `PRIMDROP e` |
| `a2` | two fixture externs over the same type | `PRIMDROP h`, `PRIMDROP g` |
| `a3` | `(-> (w y (case true (true I64) (false Str))) I64)` | `REC peel k \| parameter 1: (case` |
| `a4` | `(case b (true A) (false I64))` with `A` erased | `REC peel h \| codomain: (case`; `PRIMDROP g` |

The kernel holds such a case as its own neutral when the scrutinee is stuck
(`E278`, `kernel.chiral:761-764`), and reduces it when the scrutinee is a
constructor. With a nil environment `eval-term` answers `unresolved` for a
variable (`kernel.chiral:605`, `:611-614`), so `eval-term nil` of a scrutinee is a
constructor value exactly when the scrutinee is closed and reduces to one. Every
`NTalTy` is one word (`lib/lowering/lowspec.chiral:30-33`), and `tal-ty=?`
makes `tt-word` match every one-word type in both directions
(`lib/lowering/tal/check.chiral:65-77`). A body over such a type cannot be
written without an extern or an identity: `(def d (-> (w b Bool) (case b (true I64) (false Str))) (lam (b) (case b (true 7) (false "x"))))`
is refused at load with `type mismatch` (probe `p9`), so the values flow in from a
producer typed by the same case.

### C2: an erased-kind type as a type argument

`term->ntalty-targs` (`compile-front.chiral:111-118`) reads each argument of a data
type by the kind map's flag. `E243` (`LE34`, step 1 built at `aff047bc`, its gate
step 3 in another session's working tree) built the map (`:63-86`): a parameter
whose kind evaluates to a value type is an index and lowers to `nt-word`; a
parameter whose kind is a universe is a type argument and must lower or refuse.
`tools/test/samples/e39/mods/e39-c22.chiral` declares `(data Box ((A (type 0))) (box (0 x A)))`
and takes `(Box Region)`; `Region` reaches the `t-primty` arm, is neither
`I64`, `Str`, `Bytes` nor on either STOPGAP list (`:42-60`), and answers `(none)`
(`:92-97`): `REC peel c22 | parameter 1: type argument 1 of Box: Region`. The
kernel names `Region` and `Row` as the kinds admitted at `q0` alone
(`erased-kind-name`, `kernel.chiral:381-387`), so no value of either type exists
at run time. A `Region`-kinded **parameter** is already an index, as `Buf`'s `s`
is (`lib/memory/buf.chiral:34`); only `Region` used as a type is refused.
`E332`'s census found the second instance, a closure field `$p0_0_1.cap0` typed
`Region` in `e258/v_variable_block.prog`
(`docs/elements/specs/E332-peel-census-SPEC.md:102`). `LE80` (`E383`) defers
`Region` and `Row` to this row by name
(`docs/arcs/parts/lowering-and-emit-LE80.md:374`).

### Two more from `LE48`: an erased universe field, an annotated type

`LE48`'s census (`docs/arcs/parts/lowering-and-emit-LE48.md:69`, `:73`) names two
data drops its question 4 left without a row (`:192`; `LE87`'s residue 9,
`docs/arcs/parts/lowering-and-emit-LE87.md:600-603`). Both are type-level content.

- **S2, a `q0` field of universe type.** `field-tys->n` (`compile-front.chiral:375`)
  reads every field's type whatever its quantity, and `(type 0)` has no arm, so the
  data type drops (`datas->n-k`, `:391`). Probe `s2`, `(data Px () (px (0 t (type 0)) (v I64)))`
  built at `(px I64 7)`: `DATADROP Px` and `REC peel compile-main | body: I64`, the
  constructor's type argument being C4 again. `E325`'s field walk lowers only
  fields of non-zero quantity (`E325` SPEC `:36-40`), which elides S2's field.
- **S5, an annotation in a type.** `term->ntalty` has no `t-ann` arm, while
  `kind-univ?` evaluates through one (`:78`) and the kernel's `eval-term` erases it
  (`kernel.chiral:784`). Probe `s5`, a field typed `(the (type 0) I64)`: `DATADROP A`.

### The other holders

| holder | state | what it does with C2, C3, C4 |
|---|---|---|
| `E243`, `lowering-and-emit/LE34` | step 1 built; gate step 3 in progress elsewhere | built the kind map and the `sk-peel` text; its Phase 46 pins `Q9` (`(=> (type 0) I64)`), `A6`, `K4`, `N9` (`SecT`, a type-level alias) as refusals (`docs/elements/specs/E243-lowering-at-concrete-type-index-SPEC.md:306-311`) |
| `E332`, `enforcement/N14` | SPEC audited | counts the region: `(type 0)` and `SecT` 7 sites, `Region` 2, body `I64` 3 (`E332-peel-census-SPEC.md:101-103`); lowers nothing; read here, not edited |
| `E315`, `baseline-alignment/AL12` | steps a1 to a6 built (`13055c97`) | refuses a root def whose leaf is `sk-peel` unless the leaf is type-level (`E315 SPEC:221-225`); its a4 and a5 moved `usep` and `c22` into module files so neither is a root def |
| `E325`, `LE60` | SPEC audited | clears `usep` by quantity, above |
| `E384`, `LE79` | minted | every arrow-typed head through a dispatcher; disjoint from all three |
| `E383`, `LE80` | minted | rewrites the `t-primty` arm (`:93-97`) and the kind map (`:81-86`); leaves `Region`, `Row` to this row |
| `E184`, `enforcement/N1` | design | an `erased-by-design` fate for a type-level def (bank shard H, `erasure.md:94-97`) |

**Ledger rung.** No rung in [[status-ledger]] names any of the three; requirement
8's own observation (`docs/arcs/lowering-and-emit-arc.md:245-262`) is the reading.

### Prior art

Agda's GHC backend, pinned under FD-231 (`records/findings.md:6646`), compiles a
type in term position to a unit placeholder: `AGDAMALONZO:928-929`, *"Erased
arguments are extracted as @()@. Types are extracted as @()@."*, and pads a
data type's missing type parameters with its any-type (`AGDAMALONZO:799`,
`mazAnyType`). FD-64 (`records/findings.md:2037`) records that no surveyed erasure
discipline lets erased data reach run-time code. How Idris 2's compiled form
carries a value whose type is computed by large elimination stays unpinned and
is owed to `research`; nothing below leans on it.

## 3. The delta

Subtracting `E315` b and `E328` (the placeholder defs) and `E325` (`usep` by
quantity):

1. **Type formers in a body.** `term->ncore` has no arm for the six type formers,
   so a type kept at a `w` domain (global or local head), bound by a `let` at any
   quantity, or returned by a type-level def, drops its def. Probes `p1` to `p4`,
   `p6`, `p7`.
2. **A type held at a kept domain.** `term->ntalty` has no arm for `t-type`, so a
   def taking `(w a (type 0))` drops (`p1`'s `idp`, `p2`'s `idw`, `E243`'s `Q9`), and a
   type-level def's codomain does not lower (`p7`).
3. **A type-level `case` in a signature, a field or an extern.** No arm for
   `t-case` (C3: `d`, `h`, `k` and three silent extern drops).
4. **A stuck type in a signature.** No arm for a `t-global` or `t-app` standing as a
   type. The kernel does not unfold a global (`eval-term`'s stuck arm,
   `kernel.chiral:785`; Phase 58's `C20`, `prog/gate-effect-row.chiral:253`), so an
   alias such as `SecT` is an opaque type to the check (`E243`'s `A6`, `K4`, `N9`).
5. **An erased-kind type.** No arm for `Region` or `Row` in `t-primty` (C2).
6. **An annotated type and an erased universe field.** No `t-ann` arm (S5); S2 is
   item 2 met at a `q0` field.
7. **An arrow behind an annotation, a `let` or a closed type-level `case`.** The
   peel splits a signature into domains and codomain by syntax alone: `ty-kept-doms`,
   `ty-cod` and `ty-erased` (`compile-front.chiral:198-211`) stop at the first node
   that is not a `t-pi`. The kernel checks a `lam` against the evaluated type, and
   `eval-term` erases an annotation (`kernel.chiral:784`), reduces a `let` (`:783`)
   and selects a closed case's arm (`:761-764`), so `(def h (the (type 0) (-> I64 I64)) (lam (x) …))`
   loads with arity 1 and peels with arity 0. Items 3 and 6's arms alone turn such
   a def's refusal from `codomain: … has no runtime carrier` into `over-application`
   at every call (audit probes `a1` to `a4`, §5). The closure pass reads the same
   signature's `Core` form by syntax too (`peel-pi-doms`, `peel-pi-cod`,
   `lib/lowering/upper/closconv.chiral:311-322`), so the same global used as a value
   or applied partially stays refused (`reference stays upper`, `partial
   application`; probes `d1`, `d2`) even when the peel's readers see through.

`term->ncore` then answers on every `Term` constructor, so `ncore-blame` and its
three helpers (`compile-front.chiral:309-344`), which exist to name the subterm
it refused, have nothing left to name.

**Verdict:** a real delta, one function pair and one signature normalization at
the load, in one file.

## 4. The shapes

### Shape K: by kind, at the peel

A type is lowered by what the kernel says it is, wherever it stands.

- **Form.** `term->ntalty` gains arms for `Region` and `Row`, `t-case` and `t-ann`,
  and its default turns from `(none)` to `nt-word`. A `t-primty` name that is
  neither a primitive, a carried porttype nor an erased kind still answers `(none)`
  inside its own arm, which is C1 and `E383`'s. `Region` and `Row`
  answer `nt-word`, read through `erased-kind-name`, so the kernel's one list is
  the lowering's. A `t-case` answers the carrier of the arm `eval-term nil` of its
  scrutinee selects when that is a constructor value; otherwise the carrier all
  arms (and the default) share; otherwise `nt-word`. Every other type the peel
  meets (`t-type`, a stuck `t-global` or `t-app`, the residual forms) answers
  `nt-word`, as `(t-var i)` and `t-pi` already do (`:100-101`): a type the
  lowering cannot name precisely is carried as the one word every type has. An
  annotation `(the K T)` answers `T`'s carrier, as `eval-term` reads it.
  `term->ncore` answers `(nc-lit-i 0)` for each of the six type formers, at any
  position, and its default arm goes, since the arms then cover `Term`.
  `ncore-blame` and its helpers are deleted. A type-level def is an ordinary def
  under these rules: its codomain is `nt-word`, its body's type formers are `0`.
  A global's or an extern's signature whose arrow spine meets a `t-ann`, a `t-let`
  or a `t-case` is normalized once, in `front-load` (`compile-front.chiral:519-529`),
  before `specialize-singletons` and the closure pass: its type becomes the
  kernel's `quote-val 0 (eval-term nil ty)` (`kernel.chiral:968`), the form the
  kernel checked the body against, with the annotation erased, the `let`
  substituted and a closed case reduced. A signature is closed, so the nil
  environment loses nothing, and a global inside it stays the stuck neutral the
  check held (`kernel.chiral:785`). Every reader after the load, the peel's
  `ty-kept-doms`, `ty-cod` and `ty-erased` and the closure pass's `peel-pi-doms`
  alike, then sees the checked arity. A signature whose spine meets none of the
  three keeps its `Term` unchanged.
- **Costs.** About 61 lines added in `compile-front.chiral` and about 35 deleted.
  No file outside `compile-front.chiral` moves; the closure pass reads the
  normalized signature unedited. Measured on the prototype (§5): the compiler's
  own source emits byte-identical bytes under the base, under `C1` and under
  `C1n`, and the BUILD RULE converges on both.
- **Forbids.** A precise floor type for a type-level case over differing carriers
  or for an opaque alias: both travel as `tt-word`, the limit `LE80` already
  states for `tt-word` (`docs/arcs/parts/lowering-and-emit-LE80.md:391-393`) and the
  same carriage a type variable gets today. It never forbids a program the
  kernel accepts.

### Shape Q: by quantity and position, extending `LE60`

Erase the positions themselves: drop a domain whose type is a universe from the
lowered signature at every quantity (extending `ty-kept-doms`, `:199-203`), drop the
argument at every head that reaches such a domain (the `emap` for globals,
`E325`'s `hty` read at `rw-app-disp` for local heads), drop a `let` whose bound
term is a type, and erase a type-level def as a fate with no record.

- **Costs.** A second rewrite at `closconv.chiral`'s local-head arm beside
  `E325`'s, keyed by the domain's type instead of its quantity; an arity change
  for every closure with a universe domain, so `$applyn`'s arity and the direct
  callers must agree, which is the agreement `E325` declined to build twice
  (`E325` SPEC non-goals: dispatchers keyed by an erased mask rejected,
  `:43-47`); a set of type-level names threaded through `term->ncore` so a
  kept reference to one becomes a placeholder; and a third term in `E332`'s
  identity (globals equal lowered plus records, `E332-peel-census-SPEC.md:90-91`),
  which is another lane's file.
- **Forbids.** Nothing more than Shape K; it saves one word per `w` type argument.
  C3 is not a position, so this shape still needs Shape K's `t-case` arm.

### Shape U: head-shape extension

Add a local-head and a lambda-head arm to the `emap` lookup (`:161-162`), as
`LE35` first proposed. Covers `usep` only, keys on head shape, which the row
asks to leave, and is `E325`'s ground. Listed for completeness and rejected.

## 5. The call

- **Chosen: Shape K.** It keys on kind (a type former, a universe, an erased
  kind) and holds at every position and every head, so `p1` to `p4`, `p6`, `p7`
  and `usep` clear by one rule; it needs no second closure rewrite and no arity
  agreement; it changes no emitted byte of a program without a type-level form.
  Shape Q spends a closure rewrite to save a word per `w` type argument, a form
  with no tracked root.

**The prototype.** The scratch `lib/` carries Shape K's arms, the annotation arm and
the `nt-word` fallback (`proto/proto.diff`, 45 lines added in that diff's count;
`ncore-blame` left in place). Measured 2026-11-22:

| reading | result |
|---|---|
| BUILD RULE | the committed binary builds `C1` from the scratch `lib/`, `C1` builds `C2`, `C1 == C2` at 2,187,647 B (the committed image 2,183,551 B) |
| the compiler's own source | `prog/compiler.prog` over HEAD's `lib/`, compiled by the committed binary and by `C1`: byte-identical, 2,183,551 B, and equal to `bin/chirality-bin` |
| corpus | the 186 roots defining `compile-main` under `prog/samples/`, `tools/test/samples/` and `prog/` (top level), compiled by the committed binary and by `C1`: 145 byte-identical, 39 refused by both, `e256_erased_unused` moved (`usep` and `unused` now lower; exit 21 under both), `e256_erased_arg` refused by the base and compiled by `C1` |
| census, rebuilt probe | `usep`, `c22`, `d`, `h`, `k`, `keep`, `useB` (`SecT`), the `$clo` `Region` field and every `p` probe: no record. `A6`, `K4`, `N9` keep only `Secret` records (C1, `E383`'s); `X5` keeps `type argument 2 of D: Secret` (the same) |
| run, committed binary against `C1` | `e256_erased_arg` refused against **exit 7**; `p1` (`tw`) refused against **exit 4**; `p2` refused against **exit 7**; `p3`, `p4` refused against **7**; `p6` against **3**; `p8` (`a3`'s closed case) against **7**; `E243`'s `q9_kepttype` refused against **exit 4**; `p7` 7 and 7; `e256_erased_unused` 21 and 21; `e278/a1` to `a4` 0 and 0; `c22_written` 0 and 0 |
| roots unchanged | `e123_porttype_carrier` 42, `e100_poly_ho` 0, `e256_foldl` 13: byte-identical |
| `LE48`'s S2 and S5 | `s2` refused against **exit 7**; `s5` refused (`con: unknown data`) against **exit 7**; `s5b`, the annotated field holding an arrow and applied, now keeps its data type and stops at `higher-order application` (C6a, `E384`'s) |
| the DESIGN audit's re-run, 2026-11-22 | `C1` rebuilt from the archived diff over HEAD's `lib/` at 2,187,647 B; `C1 == C2`; HEAD's compiler source under `C1` equal to `bin/chirality-bin`; `p1` 4, `p2` 7, `p6` 3, `p8` 7, `s2` 7, `e256_erased_arg` 7, `q9_kepttype` 4, as above |
| the audit's spine probes, `C1` | an arrow signature behind a closed case (`a1`, and `a4` at the codomain of a one-domain arrow), behind `the` (`a2`) and behind a `let` (`a3`), each applied at its arity: refused by the base (`codomain: … has no runtime carrier`) and by `C1` (`over-application`); `a5`, a domain typed `(the (type 0) I64)`, refused against **exit 7** |
| the audit's per-reader variant, `C1s` (rejected) | `C1` plus a spine helper on the peel's `ty-kept-doms`, `ty-cod` and `ty-erased` alone (11 lines): `a1` to `a5` exit **7**, `d3` (a closed case over a polymorphic arrow, applied) 7; but `d1` (the annotated global passed as a value) stays `reference stays upper: h3` and `d2` (an annotated two-domain global applied partially) `partial application`, where the same programs with a plain arrow (`d1c`, `d2c`) exit 7. The closure pass's own reader is the second seam; `C1s == C2s`; corpus as `C1`'s |
| the audit's chosen form, `C1n` | `C1` plus §4's one normalization in `front-load` (16 lines): `a1` to `a5`, `d1`, `d2`, `d3`, `d1c` exit **7**; `p1` 4, `p8` 7; `e278/a1`, `a3`, `a4` 0 as under `C1`; `C1n == C2n` at 2,191,743 B; HEAD's compiler source under `C1n` equal to `bin/chirality-bin`; corpus over the same 186 roots, root for root as `C1`'s: 145 byte-identical, 39 refused by both, `e256_erased_unused` moved, `e256_erased_arg` compiled |

**What the prototype found that bounds the build.** With Shape K and no `E328`,
the placeholder `(t-type 0)` of a declared, never-defined global peels as
`(nc-lit-i 0)`: `lt-of` and `pr-recs-go` move from a peel record to `body is not
a lambda chain`, and a declared non-arrow global with no def lowers to the
constant `0`, a miscompile. The audit measured both non-arrow cases on `C1`:
`(declare k I64)` with no def and a body `(+ k 9)` (probe `b1`) is refused by the
base and **exits 9** under `C1`; `(declare k I64)` then `(def k I64 5)` and `(+ k 2)`
(probe `b2`) exits 7 on the base and is refused under `C1` with `duplicate label …: k`,
since both entries now lower. The arrow-typed pair (`b4`) exits 7 under both, the
placeholder entry stopping at `body is not a lambda chain`. `E328` removes the
placeholder: a pending declare holds no `Term` body, completes in place, and
refuses at the unit's end. So `E328` built is this element's blocking condition,
and two gate rows hold it (§6): `b1`'s shape refused as `declared and never
defined`, `b2`'s at exit 7. Built ahead of `E328`, the first exits 9 and the second
refuses, so the gate is red.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | what a type kept at a value position lowers to | RESOLVED: the placeholder word `0`, at `tt-word` | no `case` inspects a type (`kernel.chiral:1734-1747`) and no primitive takes one above `q0`; the floor's own placeholder for a position that carries nothing (`lower.chiral:439-461`); Agda's `AGDAMALONZO:929` |
| 2 | what a type held at a kept domain lowers to | RESOLVED: `nt-word` | the B1 rule for a type variable and an arrow (`compile-front.chiral:100-101`); shard F (`erasure.md:83`) |
| 3 | a type-level `case` | RESOLVED: the selected arm's carrier when the scrutinee evaluates to a constructor with a nil environment; else the carrier every arm and the default share; else `nt-word` | the kernel's own reduction (`kernel.chiral:761-764`); every carrier is one word (`lowspec.chiral:30-33`, `check.chiral:65-77`). The shared-carrier step keeps a nominal carrier such as `E383`'s `tt-data "Secret"` precise when every arm names it. A precise carrier is chosen only where every reduction of the case yields it: a closed constructor selects one arm deterministically, and a shared carrier is every arm's; anything else is `nt-word`, which no lowered instruction distinguishes from a precise one-word type |
| 3b | the arity of a signature whose arrow sits behind `the`, a `let` or a closed `t-case` | RESOLVED: the signature is normalized once in `front-load` by the kernel's evaluate-and-quote, so every reader after the load, in either IR, sees the checked arity | rows 3 and 7b applied to the spine `ty-kept-doms`, `ty-cod` and `ty-erased` read (`compile-front.chiral:198-211`) and to the `Core` spine the closure pass reads (`closconv.chiral:311-322`); `eval-term`'s `t-ann`, `t-let` and case arms (`kernel.chiral:783-784`, `:761-764`); one statement before both readers rather than a helper in each, which `C1s` shows leaves the closure pass's seam open; measured on `C1n` (above) |
| 4 | an opaque alias or a stuck type application | RESOLVED: `nt-word` | the kernel does not unfold a global (`kernel.chiral:785`; Phase 58 `C20`), so the check itself holds the type opaque, as it holds a type variable; unfolding at the peel would read more than the check read |
| 5 | `Region` and `Row` as a type | RESOLVED: `nt-word`, through `erased-kind-name` | the kernel's single list (`kernel.chiral:381-387`); deferred here by `LE80` (`LE80.md:374`) |
| 6 | a type-level def: lower, or erase as a fate | RESOLVED: lowers as any def (a constant or function answering `0`) | the direction at the arc's end makes every def lower and `LE88` deletes `SkReason`; Shape Q's fate needs a third term in `E332`'s identity. The cost is the def's few bytes in a program that imports one: no tracked module in `lib/` or `prog/` defines one (a grep for a def typed `(type 0)` or with a universe codomain finds only `tools/test/samples/e39/c20_alias.prog:7`, a load refusal, and the untracked `e243/` fixtures). A consequence, stated and not placed: after this element no type-level def reaches the peel's `sk-peel` record, which `E184`'s `erased-by-design` arm reads (bank shard H, `erasure.md:88-97`) |
| 7a | `LE48`'s S2, a `q0` field of universe type | RESOLVED: taken here; the field's type lowers to `nt-word` by row 2, so the data type stays, and under `E325` the field is elided from the layout | `E325` SPEC `:36-40`; no row of its own is needed, since neither element alone leaves the type dropped |
| 7b | `LE48`'s S5, an annotation in a type | RESOLVED: taken here; `(the K T)` lowers as `T` | `eval-term` erases an annotation (`kernel.chiral:784`) and `kind-univ?` already reads through one (`compile-front.chiral:78`) |
| 7 | a type at a quantity-ω binder: legal at all | RESOLVED: out of this row | the kernel admits it; whether it should is a checker question, and the lowering's answer (row 1) holds either way |
| 8 | `usep`, held by both this row and `E325` | RESOLVED: whichever builds first clears it; that build re-records Phase 57's R19 to exit 7 and re-measures Phase 57's fifteen mutants on R19, re-pinning each red set it joins | the prototype clears it alone (exit 7); `E325` step 3 already plans the re-record and finds R19 joining M1's red set (`E325` SPEC `:63`) |
| 9 | order | RESOLVED: below | |

### The order

| element | relation | order |
|---|---|---|
| `E328` (and `E315` step b ahead of it) | the placeholder body (above) | **blocking**: this element builds after `E328` is built |
| `E383` (`LE80`) | rewrites the `t-primty` arm this element adds `Region` and `Row` to, and the kind map beside it | after `E383`; the `Region`/`Row` arm is written into `E383`'s arm |
| `E384` (`LE79`) | `closconv`; no shared line, no shared fixture | either order; one lib-touching build in flight at a time, rebased on HEAD before landing |
| `E325` (`LE60`) | `compile-front.chiral`'s `t-con` arm and field walk; this element's arms are other hunks of the same functions. `E325`'s step also edits `ncore-blame`'s `t-con` mirror to call `ncore-blame-keep` (`E325` SPEC `:65`, `:160`), which this element deletes | either order; the second rebases. Landing first, this element leaves `E325`'s `ncore-blame` edit with no target, and `E325`'s build drops that one line; landing second, it deletes the edited arm with the rest. Row 8 above for R19 |
| `E367` (`LE70`, open) | its ledgers are shrink-only counts this element lowers | whichever builds second re-records the counts down; this element deletes no skip-arm site, and after `E383` and this element the peel's `sk-peel` at `:368` has no tracked producer left, which is `LE88`'s to delete |
| `E243` Phase 46 | `Q9`, `A6`, `K4`, `N9` move from refusal to lowering (the last three once `E383` carries `Secret`) | after the phase lands; this build re-pins the four rows and their mutant red sets |
| `E332` | a consequence, not work placed on that row: the census region it counts loses the `(type 0)`/`SecT`, `Region` and body-`I64` rows (`E332-peel-census-SPEC.md:101-103`) | either order. If `E332` is built when this element lands, this build re-records `E332`'s residue file in its own commit, as the BUILD RULE keeps every gate green |

**What clears.** Of the inventory's records: C4's `usep` (2 P / 2 M records, with
`E325`), C3's 0 P / 5 M records and its 3 silent extern drops, C2's 1 P / 1 M
record, the type-level defs the inventory calls S7, and `LE48`'s S2 and S5 data drops. C4's other three defs
(`lt-of`, `pr-recs-go`, `command-loop-inner`) clear under `E315` b and `E328`, not
here. Two leaves move rather than vanish, each to its owner: the C3 externs of
`e278/a1`, `a2`, `a4` are fixture-only, so once their signatures lower the defs
calling them meet `prim not in native subset` (C8x, `LE84`'s, fixed in the
fixture); `e258/v_variable_block` passes its `Region` field and stops at `seal`
(C10, `LE86`'s, `docs/arcs/lowering-and-emit-arc.md:727`).

## 6. The mint packet

- **One element.** The type arms of `term->ntalty` and the type-former arms of
  `term->ncore` constrain each other: a type-level def or a `w` type parameter
  lowers only if its signature and every kept reference to it lower together.
- **Band:** `UNASSIGNED`. This arc reserves no block, so the mint takes the next
  number free tree-wide (`docs/decisions/decision-lane-split.md:48`, `:60`).
- **`docs/elements/catalog.md` row:**

  `| E<NN> | **Type-level content lowers by kind**: a type former in any kept body position lowers to the placeholder word 0, a type held at a kept domain or a type-level def's codomain to nt-word, a type-level case to the arm its closed scrutinee selects or else the carrier its arms share or else nt-word, Region and Row as types to nt-word through the kernel's erased-kind-name, an annotated type as its type, and a stuck alias, a type application or a universe (a q0 universe field included) to nt-word; a signature whose arrow spine meets the, a let or a case is normalized once at the load by the kernel's evaluate-and-quote, so the peel and the closure pass read the arity the kernel checked; term->ncore covers Term and ncore-blame is deleted. No case inspects a type and no primitive takes one above q0, so the placeholder is never read | law | Agda's GHC backend extracting a type in term position as a unit placeholder (AGDAMALONZO:928-929, FD-231); erased data kept out of run-time code (FD-64); how Idris 2 carries a large-elimination value owed research, unpinned | OURS | requirement 8 under the 2026-11-22 direction: causes C2, C3 and C4 of the lowering inventory (records/lowering-and-emit.md LE-33), LE60's tw, the type-level defs; designed by lowering-and-emit/LE85 | SH |`

- **`docs/elements/ledger.md` row:**

  `| E<NN> | lowering | design | Type-level content lowers by kind: compile-front.chiral's term->ntalty answers Region and Row through erased-kind-name, a t-case by its selected or shared carrier, a t-ann by its term, every other type by nt-word; front-load normalizes a global's or extern's signature whose spine meets t-ann, t-let or t-case to quote-val 0 of its eval-term nil, before specialize-singletons and closconv; term->ncore answers nc-lit-i 0 for the six type formers and loses its default arm; ncore-blame and its helpers deleted. Check: a native gate over fixtures for a type at a w domain of a global and of a local head (exit 7, 4), a let binding a type at q0 and at w (exit 7), a type-level case closed and stuck (exit 7), a type-level def referenced at w (exit 7), (Box Region) (exit 7), a q0 universe field (exit 7), a field typed (the (type 0) I64) (exit 7), a def whose arrow sits behind a closed case, behind the and behind a let, each applied at its arity (exit 7), the annotated global passed as a value and an annotated two-domain global applied partially (exit 7); the build order held by two rows, a declared never-defined non-arrow global referenced from the entry refused as declared and never defined and a declared-then-defined non-arrow global at exit 7 (built ahead of E328 the first exits with the constant 0 in its place and the second refuses on a duplicate label); E243's Q9, A6, K4, N9 re-pinned; Phase 57's R19 at exit 7 and its mutant red sets re-measured if E325 has not landed; mutants: the type-former arms reverted to none, the t-case arm reverted, Region and Row reverted, the front-load normalization removed; the BUILD RULE at C1 == C2; every root with no type-level form byte-identical to the base image. Blocking condition: E328 built; after E383 | lowering-and-emit/LE85, E243, E325, E328, E383 | SH |`

- **Size:** about 96 lines of code changed in `lib/lowering/compile-front.chiral`
  (about 61 added: four `term->ntalty` arms and the fallback, the case helpers
  about 30, six `term->ncore` arms, the `front-load` normalization about 16;
  about 35 deleted: `ncore-blame` and its helpers at `:309-344` and the default
  arm), measured on the prototype's 45 added lines and the audit's 16. Gate about
  290: a judge about 150 on the pattern of `E325`'s native gate, a script about 50,
  sixteen fixtures of 3 to 6 lines, re-pins in
  `E243`'s Phase 46 and possibly Phase 57. The phase takes the first number
  colliding with nothing (`records/author-calls.md:73`).
- **Related:** [[arcs/parts/lowering-and-emit-LE60]], [[arcs/parts/lowering-and-emit-LE80]],
  [[arcs/parts/lowering-and-emit-LE34]], [[banks/erasure]], `E243`, `E278`, `E315`,
  `E325`, `E328`, `E332`, `E367`, `E383`, `E384`, GAP-32, PRB-217.

## Residue for the orchestrating session

- The roster row's `state` to `designed` (this run did not write the arc file),
  and its text: three of C4's five defs are the declare placeholder, owned by
  `E315` b and `E328` (§2).
- `records/lowering-and-emit.md` LE-33 files C4 by a classifier that reads every
  `body` peel record as a type term; the record's C4 line and its "content meant
  to vanish" list read three placeholder defs as type terms.
- [[banks/erasure]] shard H and residue item 3: after this element a type-level
  def lowers and files no record, where the bank's note at `:88-97` reads it as
  filing `sk-peel`; named for a `doc-audit` of the bank. The same fact reaches
  `E184`'s `erased-by-design` arm as a consequence only; this design places no
  work on that row.
- `LE60`'s non-goal `tw` lowers under this element.
- `LE48` question 4's S2 and S5 are taken here (§5 rows 7a, 7b); its S3 is `LE80`'s.
- `E243`'s Phase 46, in another session's working tree, pins four rows this
  element flips (§5 order).
- Research owed, non-blocking: how Idris 2 compiles a value whose type is
  computed by large elimination.
- Author questions: none.
