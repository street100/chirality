---
row: memory-discipline/M9
arc: memory-discipline
title: the sandboxed seal
kind: primitive
origin: new
req: 6
status: draft
updated: 2026-11-06
---

# memory-discipline/M9: the sandboxed seal

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** a block that uses region-tagged state inside a seal has a type
  free of that region, every operation on a handle names the region in its row,
  and neither a handle nor a closure over one leaves the block. The row's design
  question is whether the discharge is a kernel rule or a trusted primitive
  (`docs/arcs/parts/enforcement-N26.md:265`).
- **Serves:** requirement 6 of [[arcs/memory-discipline-arc]], *"A pure body uses
  a buffer."* The freeze clause of that requirement is met with `M8`'s gate, since
  the buffer is `M8`'s and the author ruled the two separate items
  (`docs/arcs/parts/memory-discipline-M8.md:206-208`).
- **Goal:** [[goals/local-ai]], condition 1.
- **Consumers:** `M8` and through it `M4`, text-tools P2, P3, P5 and `LE25`
  (`docs/arcs/parts/memory-discipline-M8.md:342`); the unit lane
  (`docs/benchmarks/neuron-loop-allocation.md:164-171`).

## 2. What the tree holds

Measured 2026-10-31 at `cbf7e083`. Probes ran on the promoted `bin/chirality`
over scratch sources, and each one says whether it ran `check` or `compile`.

- **Bank:** [[banks/memory]] holds no seal. Its Shard 5 is the region library
  (`docs/banks/memory.md:152-171`), and `docs/definitions/memory-model.md:162`
  records that "region" does two jobs. The `s` of this row is a third: a
  compile-time scope with no storage. [[banks/effect-and-alarm]] holds the bit
  and the membrane this row sits on.

| what exists | where | rung | reached by |
|---|---|---|---|
| the seat: one bit | `(data Seat () (s-pure) (s-proc))`, `lib/surface/syntax.chiral:12` | IMPLEMENTED. ⚑ *Audit, at `9bb5f96c`: `E39` step 2 made it `(data Seat () (seat (row Term)))`, a record over the row (`lib/surface/syntax.chiral:13`)* | every arrow |
| the membrane | `seat-sub`, `lib/typing/kernel.chiral:570-571`, read in `infer-app2`, `:896-905`; `E171` at `docs/elements/ledger.md:121` | ENFORCED, `tools/test/membrane.sh`. ⚑ *Audit, at `9bb5f96c`: `seat-sub` at `lib/typing/kernel.chiral:590-591`, `infer-app2` at `:1027`* | every application |
| the row seat this row needs | `docs/arcs/parts/enforcement-N25.md:166-199`, `E39` at `docs/elements/ledger.md:116` | DESIGNED, audit BLOCKED at `:357`. ⚑ *2026-11-06: the design passed its re-audit (`docs/arcs/parts/enforcement-N25.md` §11) and its SPEC its audit ([[records/enforcement-arc]] EN-66); step 2 is built, `t-row` at `lib/surface/syntax.chiral:39` and the `st` label at `lib/typing/effect-row.chiral:26`, and the `Region` kind is its step 4* | nothing |
| extern honesty | `load-extern-honest`, `lib/module/loader.chiral:463-471`, and the closed pure library at emit | ENFORCED, `tools/test/extern-honesty.sh` | every extern load |
| the passes after the loader | `compile-front`, `lib/lowering/compile-front.chiral:488-494`: `tot-gate`, then `specialize-singletons`, then `closconv-sig`. ⚑ *Under `E256` the front splits: `front-load` runs the load, `tot-gate` and `specialize-singletons` once (`:510-517`), and `front-round` re-runs the closure pass alone (`:518-519`)* | IMPLEMENTED | every compile |
| a Term walker to copy | `sp-rw`, `lib/lowering/upper/specialize-singleton.chiral:125-145`. The tree holds no Term substitution: a grep for `subst` over the kernel, the surface and the two walkers returns nothing | IMPLEMENTED | `specialize-singletons` |
| the optimiser on the shipping path | `opt-tfns` applies `fold` alone, `lib/lowering/compile-back.chiral:244-247`; `dead` is excluded by measurement, `:223-229` | IMPLEMENTED | every `TFn` |
| what `fold` does | const and static-case rewrites over registers. `i-bnew`, `i-call`, `i-bget` and `i-bput` keep their place, and the const env holds registers only (`lib/lowering/upper/optimize.chiral:96-105`) | IMPLEMENTED | `opt-tfns` |
| what `dead` would do if repaired | drops any unused `i-prim`, `lib/lowering/upper/optimize.chiral:170`; `droppable?` falls to `(_ false)` on every other arm with an effect, `:174` | unreached | nothing |
| inlining | *"There is no inlining pass in the lowering."* (`docs/arcs/emitted-speed-arc.md:42`); `X10` and `X11` (`:335-336`) would add `specialize` and a called-once inliner; `A41` hoisting waits on `B2` (`docs/benchmarks/OPT-CANDIDATES-2026-09.md:158`) | absent | nothing |
| evidence for a rewrite | requirement 7, `docs/arcs/enforcement-arc.md:487` | stated | each adopting row |
| re-entry | `Term` holds no control form (`lib/surface/syntax.chiral:18-33`; ⚑ *`:22-39` at `9bb5f96c`, `t-row` added and still no control form*); `E26`'s typed alarm is unbuilt (`docs/elements/ledger.md:114`); its continuation is an ordinary closure (`docs/examples/E39-effect-row.md:96`), and a continuation with no port in it stays ω, so multi-shot (`docs/banks/effect-and-alarm.md:338-339`, `docs/examples/E39-effect-row.md:171`) | DESIGNED | nothing |
| threads | the permitted set holds no `clone`, `clone3`, `vfork` or `futex` (`lib/lowering/tal/target-linux.manifest:22-61`), and each fork child arm ends in exec or exit (`docs/arcs/concurrency-arc.md:147-148`) | ENFORCED as data | Phase 5 |
| allocation | one bump cursor: `x-bnw` bumps and stores the length (`lib/lowering/tal/bytes.chiral:773`) | IMPLEMENTED | every cell |

**Prior art.** FD-62 (`records/findings.md:1964`) pins the side condition, the
closure case through the arrow's region entry, Timany et al.'s proof, Koka's `run`
and `letregion`. Its element line reads *"It is the pinned soundness argument
`memory-discipline/M9`'s design owes"* (`records/findings.md:1993`), so the
closing sentence of the roster row (`docs/arcs/memory-discipline-arc.md:108`), that
the argument is owed, is stale. FD-143 (`records/findings.md:4594`) adds that GHC,
today's Koka, Linear Haskell and Idris 2 ship the seal as a trusted primitive,
that no consulted source argues a rule is needed, and three obligations no type
states. Its limits stand here: Flix's two OOPSLA papers and one Entente page were
unreachable, so Flix's reason for a dedicated construct is unknown, and no source
proves a seal for a calculus with usage grades or tests one with a multi-shot
effect in the row (`records/findings.md:4664`).

**Probes.** S1 to S4 are `M8`'s (`docs/arcs/parts/memory-discipline-M8.md:218-236`),
re-run since `E171` landed.

| # | source | ran | result |
|---|---|---|---|
| S1 | a `->` def calling `(extern seal (-> (0 A (type 0)) (=> (0 s (type 0)) Unit A) A))` with a block | `compile` | `extern does not lower: lambda stays upper`. `M8`'s S1 ran `check` alone. ⚑ *The source is as run at `cbf7e083`; under `records/author-calls.md:745` the binder is `(0 s Region)`. Rerun 2026-11-06 on the `E256` binary, same refusal, §7* |
| S2 | `A` at `(Buf s)` | `compile` | `load: unknown name s` |
| S4 | a block returning a closure declared bare `=>` that reads the handle | `check` | OK, the leak stands |
| E | a `->` def `seal2` whose body is `(k Unit (unit))` | `compile` | `load: effectful application at a pure seat`, `E171` |
| D1 | the block's body written in place, `(buf-get Unit (buf-new Unit 5))` in a `=>` def | `compile`, run | exit 7, correct. The region instantiated at `Unit` is dropped at the global's quantity-0 parameter. ⚑ *Under `:745` the kernel refuses this source, `Unit` being no `Region`; the run stands as the measurement of what lowering does with the pass's output (`:163`)* |
| D2 | an annotated `(lam (s u) …)` applied where it stands to `Unit` and `(unit)` | `compile` | `body: Unit` |
| D3 | a monomorphic higher-order def over `(=> Unit I64)` | `compile`, run | exit 7, correct |
| D4 | a higher-order def over `(=> (0 s (type 0)) Unit I64)`, body `(k Unit (unit))` | `compile` | `app does not lower: body: Unit`. ⚑ *As run; under `:745` the kernel refuses `(k Unit (unit))`, and a def applies a block only at a region binder of its own. `E256` leaves the lowering gap as it was, its h2 (`docs/elements/specs/E256-closure-dispatch-one-closure-sum-SPEC.md:42`)* |
| D5 | a polymorphic higher-order def, `(0 A (type 0))`, block `(=> Unit A)` | `compile`, run | exit 7, correct |
| D7 | two in-place bodies in one function, the function called twice with different arguments | `compile`, run | exit 12, correct |
| Q0 | a linear capture in a block passed to an ω parameter | `compile` | `load: linear binder usage mismatch` |
| Q1 | the same with the parameter written `(1 k …)` | `check` | accepted |
| X1 | `A` at the Church-encoded existential `(-> (0 X (type 0)) (-> (0 t (type 0)) (Buf t) X) X)` | `check` | `load: type mismatch` |
| X2 | `(data Hide () (hide (0 t (type 0)) (h (Buf t))))` | `compile` | `load: data-group: unknown name t` |

No call to `infer` or `check` appears in `lib/lowering/upper/closconv.chiral`,
`closconv-driver.chiral` or `lib/lowering/compile-back.chiral` (grep), so a Term
rewritten after the loader meets no second judgment.

## 3. The delta

1. **The seat.** `E39`'s, on `enforcement/N25`. This row adds nothing to it. ⚑ *The `Region` kind is `E39`'s too (`docs/arcs/parts/enforcement-N25.md` §10.2).*
2. **A seal that lowers.** Every probe of a seal before today ran `check`, and the
   kernel's acceptance of the rank-2 block has stood in for the row's first half.
   Three routes to running it fail today: an extern receives first-order words and
   has no `$apply` to call (S1), a `->` def is refused by `E171` (E), and a `=>`
   def fails at the erased argument of a closure application (D4). What lowers is
   the block's body written in place (D1, D7).
3. **The seal's type, fixed.** A declared arrow is a trust root
   (`docs/arcs/parts/enforcement-N26.md:264`). A program declaring the seal with
   the row dropped would seal anything.
4. **A home for each of FD-143's three obligations, each able to fail.**
5. **A written row as an argument.** `e` needs instantiating and the kernel has no
   unifier, and `row` is reserved only as an arrow's first item
   (`docs/arcs/parts/enforcement-N25.md:285-287`). NEEDS-AUTHOR, §5. ⚑ *Ruled 2026-11-06, `records/author-calls.md:747` (d): `(row …)` is a term head everywhere (`docs/arcs/parts/enforcement-N25.md` §10.3).*
6. **The answer to G2 and G3**, and what `M8` and `unit-lane/N22` must therefore
   say.

The discharge rule the roster row names is missing from this list, since the
seal's type states the removal (§4 Shape C).

**Verdict:** a real delta.

## 4. The shapes

### Shape A: a kernel rule
- **Form:** a `t-seal` Term arm whose judgment binds `s`, checks the block at
  `{st s} ∪ e`, and tests `s` against `A`, `e` and the context, as Koka's 2014
  `RUN` does (`KOKAROWS14:466`).
- **Costs:** a trusted-core edit beyond the carrier, against
  `docs/decisions/decision-effect-facets.md:110`,
  *"the carrier diff is the one trusted-core change"*. `t-ann`, the nearest single arm, sits on 19 lines in 9 files
  under `lib/`, and its Core twin on 17 lines of `closconv.chiral` (grep). The side
  condition restates what S2's scoping gives. `eval` needs a decision on sealed
  effects at the type level. The lowering half of Shape C is still owed.
- **Forbids:** a lying declaration, which the load check of Shape C also forbids.
  No consulted source needs more (FD-143 §2).

### Shape B: a `->` def with a membrane exemption
- **Form:** `(def seal … (lam (A e k) (k Unit (unit))))` in one named module, with
  the kernel excusing that name, or Koka's `unsafe-no-local-cast`
  (`KOKATYPESKK:433`) as a cast extern.
- **Costs:** a named hole in `E171`, against *"One atom with no exemptions"*
  (`PRINCIPLES.md:59`). D4 stands against its body, so it also needs an erased
  argument through `$apply`, and each seal costs a closure cell and a dispatch. ⚑ *Under `records/author-calls.md:745` the body is unwritable: it applies `k` at a region and no term makes one (`docs/elements/specs/E39-effect-row-SPEC.md:92`).*
- **Forbids:** nothing further.

### Shape C: a known-key extern, erased before closure conversion
- **Form:** the kernel sees one ordinary extern, in `lib/memory/seal.chiral`, and
  holds no rule for it:

  ```
  (extern seal
    (=> (row e) (0 A (type 0)) (0 e Row)
        (1 k (=> (row (st s) e) (0 s Region) Unit A))
        A))
  ```

  `A` and `e` are bound outside `s`, so neither can name it, and S2's scoping is the
  side condition. The removal of `st s` and no other entry is in the type: the block
  carries `(st s) e`, the seal's own arrow carries `e`. The caller writes the block
  literally: `(seal I64 (row) (lam (s u) body))`. ⚑ *2026-11-06: `:153` read `(0 s (type 0))`; `records/author-calls.md:745` gives a region binder the `Region` kind, and `:747` makes `(row)` a term head.*

  A pass beside `specialize-singletons` rewrites a saturated `seal` with a literal
  two-binder block to `body`, with `s` substituted by `Unit` and `u` by `(unit)`. ⚑ *Under `:745` `Unit` is no `Region` and no term is one, so the rewritten body is outside the kernel's typing and is lowering input alone: nothing after the loader re-judges (`:94-96`), `s` at quantity 0 sits only at erased positions, and D1 and D7 measure the lowering dropping `Unit` there. The substitution walks `t-row`'s entries and variables and each Pi's seat row, §7.*
  Every other occurrence is left alone, and an extern with no arm refuses by name
  through the existing skip chain (S1). This is GHC's `runRW#` in the part that
  transfers, a known key handled by the compiler (`GHCSTHS:133`,
  `GHCCOREPREP:1303`). The loader refuses a declaration of `seal` whose type differs
  from the one above. ⚑ *Audit: and one whose `Unit` is not one constructor `unit` with no field, U1, §8.*
- **Costs:** one pass with a small Term substitution, one load check. A block held
  in a variable does not lower until D4 is repaired. A `->` caller is `seal` at
  `e := {}`, so the spelling *trusted `->` extern* in the row's question is the
  shape's special case.
- **Forbids:** a second seal. An extern of any other name with this type has no arm
  and cannot lower (S1), which closes the risk FD-143 §2 names for a declared arrow,
  a second extern with a wrong body. Unsaturated `seal`. A closure cell or a family
  for a literal block: none exists.

### Shape D: FD-143's extern as stated, a body in the runtime that calls the closure
- **Form:** Koka's `extern` (`KOKATYPESKK:386-389`) with a hand-written body.
- **Costs:** this compiler defunctionalizes, so a closure is a tagged cell and calling
  one means a family's `$apply` (`lib/lowering/upper/closconv.chiral:1203`), keyed by
  arrow shape. A hand body has no family to call. S1 is the measurement. ⚑ *Under `E256` the key is gone: one closure sum and a dispatcher per application arity (`docs/elements/ledger.md:509`). S1 still refuses on that binary, §7.*
- **Forbids:** itself, on this tree.

## 5. The call

- **Chosen:** Shape C. FD-143's answer on soundness holds against this kernel: the
  type and S2's scoping do the discharge and nothing else is asked of the kernel, so
  the seal is a primitive and the row seat is the one trusted-core change. Its form
  does not hold: a declared extern cannot run here, so the primitive is a known key
  with a lowering pass. A and B each spend a trusted-core edit the sources do not
  ask for, and D does not lower.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Kernel rule or primitive | RESOLVED: primitive, Shape C | `docs/decisions/decision-effect-facets.md:110`, `PRINCIPLES.md:59`, FD-143 §2 |
| 2 | Top over a region entry | **NEEDS-AUTHOR**, open at `records/author-calls.md:745` ⚑ *RULED 2026-11-06, option (d)* | written against the audit's option (a), and the table below states what changes. ⚑ *Under (d) Shape C stands with the binder at `Region`, §7* |
| 3 | The closure family key | not hit under any option, `records/author-calls.md:746` ⚑ *dissolved into `E256`, built* | re-verified below |
| 4 | A row written as an argument, and top inside a row | **NEEDS-AUTHOR**, new ⚑ *RULED 2026-11-06, `records/author-calls.md:747` (d)* | below |
| 5 | A block in a variable | RESOLVED: refused by name at lowering, a recorded limit | D4 is general and no consumer names a variable block. §6 names the repair |
| 6 | The block's quantity | RESOLVED: `1` | Q0 and Q1: a run holding a linear `Fd` needs it. The pass places the body once, which discharges a fourth obligation FD-143 does not list because its sources are ungraded |
| 7 | One label or Koka's three (`KOKATYPESKK:386`) | RESOLVED: one, `st` | no consumer names a read-only row; an entry is a label with arguments, so splitting later adds entries (`docs/arcs/parts/enforcement-N25.md:237`) |
| 8 | Does the seal free | RESOLVED: no | below |
| 9 | Float-out | RESOLVED, gate in `M8` | below |
| 10 | Re-entry | RESOLVED under option (a); fixture in this row, and DEFERRED(`E26`) for the alarm. ⚑ *Holds under (d), by where the handler's type is written, §7* | below |
| 11 | The freeze | DEFERRED(`memory-discipline/M8`), with its table's change stated | below |
| 12 | G2 | RESOLVED: one seal per run | below |
| 13 | G3 | DEFERRED(`concurrency/CC1`, `concurrency/CC4`) | below |
| 14 | `M8` question 8 | DEFERRED(`memory-discipline/M2`) | below |

### The soundness argument, and its limit

FD-62 §5 and FD-143 §2 carry it. `A` and `e` scope outside `s`, so the result and
the remaining row cannot name `s`. Every operation on a handle has `st s` in its
row, so any closure over one that uses it has `s` in its type, and scoping refuses
that type at the result, at a field and in an outer region's slot. X1 and X2 add the
existential: a region cannot be hidden in a value of `(type 0)`, and were it hidden,
using the handle needs an ambient holding `st t`, which only a seal over `t` removes. ⚑ *X1 and X2 ran over `(0 t (type 0))`; at `(0 t Region)` neither refusal moves, §7.*
Timany et al. prove this over a global heap with in-place update for a calculus of
duplicable types (`RUNSTLR18:668`). The handle here is unrestricted and `s` is at
quantity 0, so the sealed fragment sits in the part of the kernel that calculus
models, and linear values in the block stay under the ordinary usage rules with the
body placed once. **That is this design's reading and it proves nothing about grades.**
FD-62 item 5(e) stands open, and FD-143 §7 confirms no source closes it.

### FLAG 1: what changes under each option ⚑ RULED 2026-11-06, option (d), whose column is §7

| | (a) top is one atom, recommended by the audit | (b) top absolute, the seal refuses arrows in `A` | (c) top absolute, declared rows only |
|---|---|---|---|
| shape | C as written | C plus a walk of `A` through data fields at each application. A variable `A` cannot be judged, so a generic wrapper is refused too | C as written |
| S4, S15, the audit's `mk` (exit 7) | refused at the lambda: `st s` is outside ⊤ | refused at the seal's result only; `mk` as a library def still compiles and is refused only when a seal returns it | admitted |
| a closure in an outer region's slot | refused | **admitted**, the audit's outer buffer | admitted |
| requirement 6 as written | met | met for results, open for the outer slot | **unmet**, the requirement needs amending |
| O(1) freeze as the last act | safe, no handle survives | unsafe by the outer slot, so freezes copy | unsafe, so freezes copy |
| re-entry | closed by type | open through the outer slot | open |
| a checkpointing block, `e` at top | seals, leaves ⊤ | seals, leaves ⊤ | seals, leaves ⊤ |

### FLAG 2: re-verified ⚑ `records/author-calls.md:746` dissolved into `E256`, built

The audit clears the block, *"since its row holds an entry either way"*
(`docs/arcs/parts/enforcement-N25.md:454`). True, and under Shape C the stronger fact
holds: a literal block is gone before `closconv-sig`, so it is a member of no family.
The audit did not read **the seal's own arrow**, whose row is `{e}`, with no entry.
That row projects to crossing with `e` neutral and to empty at `e := {}`, which is
the case `:452-454` describes. Shape C clears it too: an unsaturated `seal` stays
unlowered, so the arrow never reaches a family. A consumer's `(=> (row e) …)`
step is FLAG 2's own case and `N22` below avoids it.

### NEEDS-AUTHOR: how a row is written as an argument ⚑ RULED 2026-11-06, `records/author-calls.md:747` (d)

**In plain words.** `e` is passed explicitly, because the kernel does not infer.
The ruling covers a row as an arrow's first item, and nothing lets a program write
*no effects* or *any effect* where an argument goes. A sealed call cannot be written
without one.

**Measured.** `docs/arcs/parts/enforcement-N25.md:285-287` reserves `row` only as an
arrow's first item, and `row` is a def at `prog/prose-lint.prog:164` (⚑ *`tsv-row` since `E39` step 1, `9f382575`*). The same design's
gate instantiates `e := {st s}` (`:400`) in prose alone. ⊤ has a Term arm (`:133-134`)
and no spelling inside a row.

**Options.**
- (a) `(row …)` is also a term wherever `row` is no bound name, and `top` is reserved
  inside it: `(seal I64 (row) …)`, `(seal Unit (row top) …)`, `(=> (row (st s) top) …)`.
  `prose-lint`'s `row` is untouched, and no row is writable in that file.
- (b) A separate head for the argument form, `(rowv …)`, with `row` staying reserved in
  its one position. Two spellings of one thing.
- (c) Two closed seals with no `e` argument, one over `(row (st s))` and one over
  `(row (st s) top)`. It avoids the argument form and loses the nested seal, whose
  inner block touches an outer region.

**Recommendation:** (a). The owner is `enforcement/N25`'s spelling, and this row needs
the answer. It extends the ruling at `records/author-calls.md:538`, so it is a question. ⚑ *The author ruled (d), which this list lacked: `(row …)` is a term head in every position and reads before a local `row`, and `prog/prose-lint.prog`'s `row` becomes `tsv-row` at `E39`'s build (`docs/arcs/parts/enforcement-N25.md` §10.3). (a) here was removed at reconcile for a reading that turns on a binding.*

### The seal frees nothing

FD-62's table leaves the freeing to this design (`records/findings.md:1986`). Tofte and
Talpin can free because every allocation names its region. Here `s` is an erased scope
and every cell comes off one cursor (`lib/lowering/tal/bytes.chiral:773`), so a value
returned through `A` sits beside the block's garbage and a reset at exit would free it.
The pass therefore leaves nothing at exit. A policy that wants the block's buffers back
needs them in an arena of their own, which is `M2`'s.

### Obligation 1: no float-out

**The hazard is absent today, and by absence.** `fold` moves nothing, `dead` is unwired,
and no pass inlines or hoists (§2). Shape C exposes the block's interior to `fold`, the
exposure GHC keeps `runRW#` late to avoid (`GHCCOREPREP:1303`), and this tree cannot do
the same, since a `TFn` pass sees instructions with no seal among them. So the guard sits
on the instruction. No pass merges an allocation or moves one across a call or out
of a block. It lands in three places that can fail:

| where | fails how |
|---|---|
| `M8`'s gate, a row owed to this obligation: a function run twice, and two seals in one body, each allocate, write and read back, and answer independently | a mutant of `fold-instr` that reuses the first `i-bnew` of an equal constant length reddens it |
| requirement 7 (`docs/arcs/enforcement-arc.md:487`), on each of `X10`, `X11` and `A41` when adopted | the rewrite carries no evidence |
| the `Instr` sum: `fold-instr`, `uses-instr` and `rmap-instr` have no default arm (`lib/lowering/upper/optimize.chiral:97`, `:145`, `:201`) | `M8`'s store is its own arm, so each pass is refused until it has one. Written as an `i-prim` it would be dropped by `dead` (`:170`) once `E17` repairs it, so `M8` keeps the two arms it designed |

### Obligation 2: the row cannot re-enter

No form re-enters today (§2). The hazard is on the way: `E26`'s continuation is an
ordinary closure and an unrestricted handle is no port, so by the bank's rule a continuation
over a handle is ω and multi-shot, which is FD-143 3(b). **In this tree the closure's type
closes it, under option (a).** ⚑ *Under (d) it closes by where the handler's type is written, §7.* A continuation that uses the handle has `st s` in its row, a
handler outside the block cannot name `s`, and a bare `=>` continuation parameter does not
cover the entry. A handler inside the block re-runs writes inside the region before the block
returns, which is confined state, and the block still returns once. So `e` needs no
restriction beyond the type. It lands in this row's fixture R3 today, which is the same
judgment, and in `E26`'s gate when built: a raise in a sealed block with an outer handler,
refused. `fork` and `signal` are `CC2` and `CC3` (`docs/arcs/concurrency-arc.md:148-149`).

### Obligation 3: the freeze

`M8`'s table has `buf-freeze` as a callable operation handing the same pointer on
(`docs/arcs/parts/memory-discipline-M8.md:189`). Over an unrestricted handle that is the
hazard: a handle kept in the block mutates an `Arr` already handed out. **So a freeze callable
inside a block must copy, and the O(1) form is the seal's last act**, `runSTUArray`'s shape
(`HSARRAYST:50`). `M8` adds `seal-arr`, `seal-harr` and `seal-bytes` (⚑ three, per `memory-discipline-M8.md` §8) as more arms of this pass and two
more fixed types: the block returns the handle and the caller receives `Arr`. On `Buf` the
freeze is then no instruction at all, the block's result word retyped. No surface name for a
raw freeze exists, so it cannot be called. It fails at the same load check and at an `M8`
fixture that keeps the handle in the block and looks for it in the result.

### G2: one seal per run

The row's shape supports the first of FD-143's fits. The second, a unique value through pure
steps, needs a `->` write or a read that hands the handle back. The author ruled
*"we want effectful + bridged sandboxed pure"* (`docs/arcs/parts/memory-discipline-M8.md:207`), which
makes the write `=>`, and `records/author-calls.md:536` withdrew the linear read as premised
on an improper order. Futhark's read avoids the pair through an alias analysis, and this
kernel holds `is-linear` only (`lib/typing/kernel.chiral:325-330`, ⚑ *`:335-340` at `9bb5f96c`*).

```
; a sketch, with n a constant. ⚑ 2026-11-06: `ticks` bound (0 s (type 0)), now Region (records/author-calls.md:745)
(def step (-> I64 I64) (lam (v) …))                    ; a scalar, 0 B
(def ticks (=> (row (st s) e) (0 s Region) (0 e Row) (Buf s I64 n) I64 Unit) …)
(def run (=> Unit (Arr I64 n))
  (lam (w) (seal-arr I64 n (row top)
    (lam (s u) (let (b (buf-new s I64 n)) (do (ticks s (row top) b 720000) b))))))
```

| asks | answer |
|---|---|
| weights across 720k ticks and across passes | one block holds them all. Nothing per tick but the store, so `M8`'s `rmw` check at 0 B stands |
| **a checkpoint** | an O(n) copy inside the block, `buf-snapshot`, type `(=> (row (st s)) … (Buf s A n) (Arr A n))`, handed to a crossing in `e`. An `Arr` names no region, so it may leave. A shallow copy is sound: an element naming `s` keeps the `Arr` in the block by its type |
| cost | 8n bytes per checkpoint and none per tick. Under `alloc-bump` each one stays, so 4M slots is 32 MB per checkpoint, and `M2` owns that |
| restoring | `buf-from-arr`, an O(n) copy once per run. Every safe thaw copies (FD-143 §5) |
| a run with no checkpoint | `e := {}`, a `->` def |
| a run with one | `e := ⊤`, a `=>` def, since a bare `=>` crossing is top |

**What `unit-lane/N22` must say**, once `docs/arcs/unit-lane-arc.md:100` is designed. Its `->`
step takes and returns scalars and may read a frozen `Arr`. It holds no handle. The state vector
is read and written at the member's loop, whose row is `(st s)` plus `e`. Its `=>` boundary is
that loop, and it crosses only where `e` does. A step returning two words builds a cell per tick,
24 B (`docs/benchmarks/neuron-loop-allocation.md:61`), so a hot step returns one. A step written
`(=> (row e) …)` over a bare variable is FLAG 2's case (⚑ *dissolved into `E256`, `records/author-calls.md:746`*). A step that must touch the vector is
written `(=> (row (st s)) …)`, and that is honest: it holds a region and no authority.

### G3: two threads

**The seal is silent.** `s` is a scope and says nothing of threads. A handle reaches one thread
today because a second does not exist (§2), and that is the whole of the claim. The owner is the
concurrency arc, which already reads this seam (`docs/arcs/concurrency-arc.md:223-225`): `CC1`
pins the census, and `CC4` owns a region two processes map. Under option (a) ⚑ *and under (d), the crossing's type being written outside every block, §7*, a thread crossing
with a bare `=>` closure parameter cannot take a closure using a handle, so the row that adds a
thread crossing keeps it closed by not writing a row variable on that parameter. G3's relay fits
this: one seal per lobe process, and the shared relay a `Pool` under `CC4`.

### `M8` question 8: a boxed value outliving a reset

The seal does not help. `s` is not `M2`'s phase region, a boxed element in a frozen `Arr` carries
no region, and nothing types a phase. `alloc-bump` reclaims nothing, so it dangles nowhere today.
`M2`'s design owes two statements: no value crosses a reset uncopied, and no reset falls inside a
live block. `E41`'s subject is offset and bounds (`docs/elements/catalog.md:171`), so it owns this
only if `M2` chooses a type-level phase.

## 6. The mint packet

Blocked on `records/author-calls.md:745` and on the spelling above. ⚑ *Both ruled 2026-11-06, `:745` (d) and `:747` (d); the rows below are amended for the `Region` binder and (d)'s fixtures, §7. Nothing here waits on the author, and the build waits on `E39`.* A ruling of option (b) or (c)
changes the row and the fixtures per the table. The build waits on `E39`.

- **Elements:** one. The extern, the pass and the load check are one trust root and none has a
  meaning alone. `M8` adds its arms.
- **Band:** `UNASSIGNED`. `E81-E85` is minted whole (`docs/arcs/memory-discipline-arc.md:18`).
- **Catalog row:**
  `| E<NN> | **The sandboxed seal**: one known-key extern `seal` of rank-2 type over a `Region` binder, whose block carries `(st s)` plus a row variable and whose own arrow carries the variable, erased before closure conversion by placing a literal block's body at the call; its declared type, and the `Unit` that type names, fixed at load; a block in a variable refused at lowering; frees nothing | primitive | Launchbury and Peyton Jones 1994, `runST`; Leijen 2014, `run`; GHC `runRW#` (`PAPER`) | shape | requirement 6 of the memory-discipline arc; the purity half of the author's 2026-09-30 ruling, FD-62, FD-143 | SH |`
- **Ledger row:**
  `| E<NN> | seal | design | The sandboxed seal: `lib/memory/seal.chiral`, the erasing pass, the load check. Check: a native gate, the judge `prog/gate-seal.chiral` built by `judge_build` and its front end `tools/test/seal.sh`, with rows refusing a result naming `s`, a block calling an uncovered crossing, a closure over a handle bare and with a written row, a closure annotated bare in the block that reads no `s`, a library closure, a row variable at `{st s}`, a closure in an outer region's slot, a lying declaration, one binding `s` at `(type 0)` and one dropping `e` from the seal's own row among them, a `seal` over a program's own `Unit` with a field, a variable block, an unsaturated `seal`; controls for a `->` caller at `(row)`, an unannotated closure that reads no `s` leaving through `A`, a block reading a parameter, a `let` and a case binder bound outside it, a linear capture consumed once, `(row top)` in a `=>` def and refused in a `->`, a nested seal at `(row (st s1))` and refused at `(row top)` in a block sealed at `(row)`; no closure-sum member for a literal block, read from the lowering; a mutant of each piece this element adds, the match, the substitution's index step, the type comparison and the `Unit` read; BUILD RULE `C1 == C2` | `memory-discipline/M9` | SH |`
- **Fixture R3,** named in §5: a closure over a handle declared bare `=>`. The fixtures need no `M8`: a `data` handle with `(=> (row (st s)) …)` defs over pure bodies, since a def may declare a wider row than its body uses. ⚑ *Under `:745` (d) R3 is refused at the block's result, not at the lambda, since a bare `=>` written in the block holds `st s`; the handle is `(data H ((s Region)) …)`; `E39`'s C8 and C10 are the kernel half (`docs/elements/specs/E39-effect-row-SPEC.md:438`, `:440`).*
- **Size:** about 7 files and 340 lines. ⚑ *Audit 2026-11-06, the gate restated as a native judge per `records/author-calls.md:546`: about 9 files and 550 lines beside about 20 sample roots of about 160, §8.* `lib/lowering/upper/seal-erase.chiral` about 60: the walk on `sp-rw`'s 20 lines (`lib/lowering/upper/specialize-singleton.chiral:125-145`), a Term substitution with shift about 25, the match about 10. `lib/lowering/compile-front.chiral` 2 lines at `:494`. ⚑ *Under `E256` the call sits in `front-load` beside `specialize-singletons` (`:517`), so it runs once ahead of the closure rounds; the substitution gains about 8 lines for `t-row` and the seat row, §7.* `lib/module/loader.chiral` about 25 beside `load-extern-honest`, 9 lines at `:463-471` (⚑ *`:466-474` at `9bb5f96c`*). `lib/memory/seal.chiral` about 12. `lib/typing/diag.chiral` about 3. A gate script about 230, on `tools/test/membrane.sh` at 267 and `extern-honesty.sh` at 234, and its registration. ⚑ *Both are shell gates of the seed `prog/gate-registration.chiral:850-862` keeps; the gate is a judge and a front end, §8.* Existing programs' bytes do not change, since the pass fires on one name. The compiler's own source grows, so the fixpoint is the check.
- **Related:** [[arcs/memory-discipline-arc]], [[arcs/enforcement-arc]] `N25`, [[arcs/concurrency-arc]], [[arcs/unit-lane-arc]], [[benchmarks/neuron-loop-allocation]], [[records/findings]] FD-62, FD-143.

### Needed and unrostered

| what | why | where it would go |
|---|---|---|
| `M8` re-designed over this | its title, linear handle and question 2 (`docs/benchmarks/neuron-loop-allocation.md:127-133`). This row adds: the read is value-only over an unrestricted handle, so `records/author-calls.md:536` dissolves; `buf-freeze` and `buf-drop` leave the callable table, since a drop through one alias dangles another; `buf-snapshot`, `buf-from-arr`, `seal-arr`, `seal-bytes` join; every operation carries `(row (st s))`; the float-out row joins its gate | a `revisit` of `M8`. ⚑ *Done: [[records/memory-discipline]] MD-05 and MD-07* |
| an erased argument through a closure application | D2 and D4: the kernel takes a rank-2 closure, and lowering fails on `body: Unit`. Repairing it lifts §5 question 5. ⚑ *Still unrostered on 2026-11-06; `E256` leaves it, its h2* | a row on [[arcs/lowering-and-emit-arc]], opened by the orchestrator |
| the argument spelling, and `row-remove` | `docs/arcs/parts/enforcement-N25.md:184` and `:367` name this row as a consumer of removal, and Shape C calls none, so `E26` is the consumer left. ⚑ *The spelling is settled, `records/author-calls.md:747` and `docs/arcs/parts/enforcement-N25.md` §10.3; removal is `enforcement/N62`'s* | a `revisit` of `N25`, or its SPEC |
| research still owed | Flix's OOPSLA papers, for why it built a construct; a seal over a graded calculus, FD-62 item 5(e). Neither blocks | a `research` run when a source appears |

### Drift, for the row's owner

| where | what |
|---|---|
| `docs/arcs/memory-discipline-arc.md:108` | *"Its design owes the pinned soundness argument"*: FD-62 discharged it. *"a seal rule that removes"*: the type does it. *"law"*: the kind is primitive. The design question's *"trusted `->` extern"* is Shape C's special case. ⚑ *And `(=> (0 s (type 0)) … A)` is `(0 s Region)` under `records/author-calls.md:745`. ⚑ *Edited at `ad7e34eb`* |
| `records/findings.md:4622` | *"a declared extern of that type does the discharge"* holds at the type level, and S1 shows it does not lower |
| `docs/arcs/parts/memory-discipline-M8.md:211` | cites `PRINCIPLES.md:55-58` for *"a pure block gets its purity from a typed seal"*, and a grep for `seal` over `PRINCIPLES.md` returns nothing. The lines say `:59`, *"One atom with no exemptions"* |
| `docs/arcs/parts/memory-discipline-M8.md:218-219` | S1's *"a `->` def calls the seal"* ran `check` alone |

Every `E#` named here is already minted. Where one is owed, this names a roster row instead.

## 7. The revisit, 2026-11-06

**Trigger:** [[records/enforcement-arc]] EN-62 and EN-63, the rulings at `records/author-calls.md:745` (d) and `:747` (d), read first with `docs/arcs/parts/enforcement-N25.md` §10 and §11, whose §10.2 lists this file's sites. Beside them, the baseline that moved: `E256` built (`docs/elements/ledger.md:509`, `PRB-124` fixed), and `E39`'s SPEC audited with its step 2 built at `9bb5f96c`. **Verdict: AMEND,** [[records/memory-discipline]] MD-08. Shape C stands. Lines 1 to 410 keep their numbers, and each correction is marked ⚑ inside its line.

### 7.1 What the rulings move

| site | before | now |
|---|---|---|
| `:153`, `:335` | `(0 s (type 0))` | `(0 s Region)`, and the load check's fixed type names the kind |
| `:79`, `:83`, `:86` | probes as run | kept as run and marked; S1 rerun in §7.2 |
| `:163` | `s` substituted by `Unit` | kept, stated as lowering input outside the kernel's typing |
| `:197`, `:199`, `:226`, `:249` | NEEDS-AUTHOR | ruled |
| `:205`, `:303`, `:363` | written under option (a) | each holds under (d), by where a type is written |
| §6 | blocked on the author | nothing waits on the author; the build waits on `E39` |

**The kind does the work a bare `=>` needs.** The elaborator reads `s`'s kind off the seal's declared domain (`docs/arcs/parts/enforcement-N25.md` §10.1, probe P7), and only a `Region` binder adds `st s` to a bare `=>` written in the block. A declaration of `seal` binding `s` at `(type 0)` gives every bare `=>` in the block no `st s`, so a closure over a handle typed bare leaves with a type naming nothing, the leak S4 measured. That declaration is a lie, and the load check refusing any type but `:150-154`'s is the guard. ⚑ *Audit: that lie leaks only a handle whose operations also bind `(type 0)`, since a `Region` domain refuses an `s` of type `(type 0)`, and `M8`'s operations are fixed at load (`docs/arcs/parts/memory-discipline-M8.md:422`). The lie the check exists for launders a crossing: a seal whose own row drops `e`, or a `->` seal, places a block at `(row top)` in a pure def, and the kernel accepts the extern. §8.* The ledger row names it among the lying declarations.

**The substitution at `:163`.** The pass needs a closed term for `s`, and no term inhabits `Region` (`docs/arcs/parts/enforcement-N25.md` §10.2, values). The pass runs after the loader, and nothing re-judges its output (`:94-96`). The kernel's usage rule keeps a quantity-0 binder at erased positions: a domain `ty-kept-doms` drops, a type, a `the` annotation, a row entry. So whatever replaces `s` reaches no kept word. `Unit` is kept because D1 and D7 measured the lowering dropping it there. The kind atom `(t-primty "Region")` would serve the same and is unmeasured. The walk is new work. `sp-rw` at `9bb5f96c` maps the seat row and falls to `(_ t)` on `t-row` (`lib/lowering/upper/specialize-singleton.chiral:124-145`). That is right for a rewrite of globals and wrong for a substitution, since an `(st s)` entry left unshifted keeps an index whose binder the pass removed, a dangling index in an erased type that no measurement shows lowering tolerating. ⚑ *Audit: lowering tolerates it, since `closconv`'s free-index walk and its remap pass a row untouched (`lib/lowering/upper/closconv.chiral:81`, `:159`) and `crow-bit` reads top and the counts alone (`lib/surface/surface.chiral:139-140`, `lib/typing/effect-row.chiral:76-82`). The arm is owed for a well-scoped output and the no-default rule. The seat row sits at the codomain's depth (`lib/surface/syntax.chiral:12-13`), so it is entered one binder in, as `cod` is; `t-refine` and a case arm's `nvars` need their arms too, both under `sp-rw`'s default. §8.* The seal's substitution has an arm for `t-row`, over its entries' arguments and its variables, and for each Pi's seat row, with no default arm, so a later `Term` arm is refused until it is handled, as `Instr`'s passes are (Obligation 1). About 8 lines.

**FLAG 1, the ruled column.**

| | (d), ruled |
|---|---|
| shape | C as written, the binder at `Region` |
| S4, S15, the audit's `mk` | a closure annotated bare in the block holds `st s` and compiles there, and is refused at the block's result, where `A` was written outside `s`'s scope. `mk` as a library def compiles with `st s` in its type and is refused when a seal returns it (`docs/elements/specs/E39-effect-row-SPEC.md:436`, `:438`) |
| a closure in an outer region's slot | refused: the slot's element type was written outside `s`'s scope, so its top holds no `st s` (`docs/arcs/parts/enforcement-N25.md` §10.1, the escape) |
| requirement 6 as written | met |
| O(1) freeze as the last act | safe, no handle survives |
| re-entry | closed by type, below |
| a checkpointing block, `e` at top | seals and leaves ⊤. `(row top)` written at the call holds no `st s`, and `ticks`'s `(row top)` written in the block holds it (`E39` C11, `:441`) |
| the cost `:745` priced | a closure annotated bare in the block cannot leave even when it reads no `s`, and leaving the annotation off passes (C9, C10). A crossing closure that reads no `s` has no inline spelling until `enforcement/N62` |

(d) differs from (b) at the outer slot, which (b) admitted and (d) refuses, since a type written outside the block names no `s`.

**Re-entry, Obligation 2.** An `E26` handler written outside the block types its continuation parameter where `s` is out of scope, so a bare `=>` there holds no `st s` and a continuation that uses the handle does not fit. A handler written inside the block holds `st s` and re-runs writes in a live region, the confined case `:305-306` allows.

**G3.** A thread crossing is declared outside every block, so its bare `=>` parameter holds no `st s` and a closure using a handle does not fit. A def binding its own `(0 s Region)` that passes such a closure on reaches the crossing with `st s` in its type and is refused there.

**Nested seals.** `(row top)` written inside an outer block holds the outer `st s1`, so an inner block sealed at it may touch the outer region, and `(row)` keeps it out. An outer block sealed at `(row)` refuses an inner seal at `(row top)`, whose top lies outside the outer ambient `{st s1}`, and writes `(row (st s1))` instead, `N25`'s "a block meant to seal pure cannot call a top closure".

**Operations.** A bare `=>` operation holds top with `st s`, so a block sealed at `(row)` cannot call it. Every operation carries a written `(row (st s))`, as `:388` and `:396` say, and [[records/memory-discipline]] MD-07 found the same in `M8`.

**X1 and X2 at `Region`.** By this run's reading, not re-probed since no compiler binds `Region` yet: X2's `unknown name t` is scoping, a field's type seeing the parameters and no earlier field (`lib/surface/parse.chiral:507`, `docs/arcs/parts/enforcement-N25.md` §11 test 2), and X1 instantiates `A` at `(type 0)` with a type quantifying over `(type 0)`. Neither refusal reads the inner binder's kind.

### 7.2 What `E256` moves

Probes on the promoted `bin/chirality-bin` at `9bb5f96c`, `E256` built and `E39` step 2 in, under `/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/m9-rev/`, each one `compile`. The binder is `(0 s (type 0))`, since `Region` is `E39`'s step 4.

| # | source | result |
|---|---|---|
| S1 | `(extern seal (=> (0 A (type 0)) (1 k (=> (0 s (type 0)) Unit A)) A))`, `(seal I64 (lam (s u) 7))` in `compile-main` | `compile-main: extern does not lower: lambda stays upper`, as at `cbf7e083` |
| S5 | the same extern, `run` passing its block parameter to `seal`, `compile-main` calling `run` with a literal block | `compile-main <- run: extern does not lower: seal` |

- Shape C's refusal by name for an extern with no arm holds on the one-sum binary (S1), and §5 question 5's variable block is refused with the seal's name in the text (S5).
- The pass sits in `front-load` (`lib/lowering/compile-front.chiral:510-517`) and runs once, ahead of `E256`'s rounds, which re-run `front-round` alone. A literal block is gone before the sum is built, so FLAG 2 has nothing left to clear.
- D4's gap is `E256`'s h2, unchanged, and `:397`'s row is still unrostered. It does not block this row.

### 7.3 Readiness

**Ready for its DESIGN audit.** No NEEDS-AUTHOR is open, and the status is `draft`. Three things the audit will meet lie outside this trigger and are left as found:

- `:389` sizes a gate script on `tools/test/membrane.sh`. The ruling at `records/author-calls.md:546` makes every new gate a native judge, as `E39`'s Phase 58 is (`docs/elements/specs/E39-effect-row-SPEC.md:88`), so the packet's gate and size owe that form. ⚑ *Restated by the audit, §8.*
- The roster row (`docs/arcs/memory-discipline-arc.md:108`) and `docs/arcs/parts/enforcement-N26.md:207` write `(0 s (type 0))`, with the drift `:405` lists. Their owners' edits. ⚑ *Both edited at `ad7e34eb`.*
- `docs/arcs/parts/enforcement-N25.md:893` cites `:138`, Shape B's form, for Shape C's type. `E39`'s SPEC cites `:150-154`. ⚑ *Edited at `ad7e34eb` to `:150-154`.*

**The mint** waits on that audit alone. The band is `UNASSIGNED`, the lane `SH`, and the number is the next free one at mint. The build waits on `E39`'s step 4, the `Region` kind and the row form, and `M8`'s audit follows this row's (MD-07).

### 7.4 Prior art

GHC quantifies the seal's variable at the ordinary kind, `GHCSTHS:132 "runST :: (forall s. ST s a) -> a"`, which this file's `(0 s (type 0))` copied. Koka gives a heap its own kind, `KOKATYPESKK:344 "pub type hdiv<h::H,a::V,e::E>"`, and its `run` quantifies that kind (`:386`), the shape `:745` gives this tree. Flix introduces a region by its own construct (`FLIXREGDOC:8`). No source was fetched. Queried: `forall s` over the pinned `GHCSTHS`, one hit. Owed research is unchanged and none of it blocks: FD-62 item 5(e), and Flix's OOPSLA papers.

### 7.5 For the author

Nothing. Both forks this design carried are ruled, and the rulings change the binder's kind and where a closure is refused, which the design takes as written.

**Next:** `pipeline-audit` at DESIGN level on this file. ⚑ *Run 2026-11-06, §8.*

## 8. The DESIGN audit, 2026-11-06

`pipeline-audit`, DESIGN level, at `ad7e34eb`, whose `lib/` is `9bb5f96c`'s. Bundle: `python3 tools/pack/pack.py memory-discipline/M9 --audit design`. One probe, U1, a `compile` on the promoted `bin/chirality-bin` under `/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/m9-audit/`. Lines 1 to 487 keep their numbers. Each fix is marked ⚑ inside its line, and the two packet rows are edited in place, since `--mint` copies them. **Verdict: PASS.** No author-tier FLAG.

### 8.1 The charter

1. **Citation truth.** §2 is pinned at `cbf7e083`, and its code citations read true there. `E39` steps 1 and 2 and `E256` have moved them since. The seat, the membrane, `Term`, `is-linear`, `load-extern-honest` and `prose-lint`'s `row` are marked at `:46`, `:47`, `:57`, `:330`, `:389` and `:257`. Every doc and record citation resolves at `ad7e34eb`, FD-62 and FD-143 included. `ad7e34eb` closed two of §7.3's three bullets and the binder half of `:405`, now marked. §7's own code citations read true at `9bb5f96c`. Two reasons in them did not hold, F3 and F4.
2. **Phantom feature.** A grep for `seal` under `lib/` and `prog/` returns `secret-seal` (`lib/capability/secret.chiral:36`) and `aead-seal` (`lib/crypto/poly1305.chiral:217`), and neither is this row's. Shard 5 of [[banks/memory]] is the arena (`docs/banks/memory.md:152-171`). The pass, the load check and `lib/memory/seal.chiral` do not exist. The delta is real.
3. **Shape honesty.** The four shapes are distinct. B's body cannot be written under `:745` (`docs/elements/specs/E39-effect-row-SPEC.md:92`), and D's has no dispatcher to call (S1).
4. **Decision discipline.** Each RESOLVED row cites a decision, a ruling, a pinned finding or a measurement. The DEFERRED rows name `E26`, which is minted, and the roster rows `memory-discipline/M8` (`docs/arcs/memory-discipline-arc.md:107`), `M2` (`:101`), `concurrency/CC1` and `CC4` (`docs/arcs/concurrency-arc.md:147`, `:150`). That is the deferral rule's form (`docs/definitions/working-discipline.md:76-81`). The two NEEDS-AUTHOR rows were ruled by the author, `records/author-calls.md:745` and `:747`.
5. **Mint packet.** The band reads `UNASSIGNED`. `E81-E85` are minted whole, and `M8` and `M10` follow the same convention. The catalog row has `E256`'s seven cells and the ledger row has its six. One element: the extern, the pass and the check share one trust root. Every `E#` named is minted. The gate was the shell form `:546` refuses, F1.

### 8.2 The tests the dispatch named

**The `Unit` substitution outside kernel typing.** The reading is sound, for three reasons. (1) The kernel's usage rule holds `s`, at quantity 0, at erased positions. (2) Lowering reads a row through its projection alone. `crow-bit` takes `row-crosses` over the top flag and whether entries and variables exist (`lib/surface/surface.chiral:139-140`, `lib/typing/effect-row.chiral:76-82`), and `(st Unit)` keeps the entry. `closconv`'s free-index walk and its remap pass a row untouched (`lib/lowering/upper/closconv.chiral:81`, `:159`). (3) `Unit` fails closed. If it reaches a kept word, lowering refuses with `body: Unit` (D2, D4) and emits no value, which is a reason to keep `Unit` over the unmeasured `(t-primty "Region")`. **One hole, F2.** `(unit)` is library data. U1: a root with no prelude import declares `(data Unit () (unit (x I64)))` and `seal` at the fixed type, and a def `(=> (0 s (type 0)) Unit I64)` that reads `x` out of its `Unit` argument. It compiles and runs, exit 7. That declaration's terms equal the fixed type's, so a term comparison passes it. The pass then hands the block a `unit` cell with no field, and the body reads past the cell. `M8` met the same class at L1 and resolved it by reading the named data (`docs/arcs/parts/memory-discipline-M8.md:422`). This row takes the same rule.

**The owed arms, F4.** `sp-rw` (`lib/lowering/upper/specialize-singleton.chiral:124-145`) is no guide to depth, since a rewrite of globals has none. The substitution carries a cutoff `d`. A variable at `d` becomes `(unit)`, one at `d + 1` becomes `Unit`, and one above them drops by 2. Both replacements are closed, so neither needs a shift of its own. Three arms in that walk have no counterpart in `sp-rw`'s list: the seat row, `t-refine` and a case arm. The seat row sits at the codomain's depth (`lib/surface/syntax.chiral:12-13`) and is entered at `d + 1`, as `cod` is. `t-refine`'s atoms sit at `d` (`:38`), and `sp-rw`'s default arm hides them, as it hides `t-row`. A case arm's body sits at `d + nvars` (`:40`). `closconv`'s `rm` is the cutoff model, over Core (`lib/lowering/upper/closconv.chiral:137-163`, `c-lam` at `d + 1` on `:145`). The size stands, about 25 lines and 8.

**FLAG 1's (d) column.** It agrees with `E39`'s corpus. `mk` compiles (C6, `docs/elements/specs/E39-effect-row-SPEC.md:436`) and is refused when a seal returns it (C8, `:438`). A closure annotated bare is refused at the result (C10, `:440`). An outer slot's element type was written outside `s`'s scope, and `{top, st s} ⊆ {top, st t}` is false there (`docs/arcs/parts/enforcement-N25.md` §10.1, the escape). The edge holds too: a closure that reads `s`, checked against `A` with no annotation, is refused at its own call to the operation, since `A`'s top holds no `st s`. So C9's "leaves" covers a closure that reads no `s`, which is what `:442` says.

**Nested seals.** The outer block sealed at `(row)` runs at `{st s1}`. A `(row top)` written there expands to `{top, st s1}`, the inner seal's own arrow carries it, and the call is refused. Written `(row (st s1))`, the call is accepted and the inner block runs at `{st s2, st s1}`. Written `(row)`, the inner block cannot touch `s1`. Under an outer seal at `(row top)`, an inner one at `(row top)` is accepted. `:450` holds, and the ledger row's control now names both halves.

**The load check as the guard, F3.** The lies a declaration can tell:

| declared | effect | guard |
|---|---|---|
| the seal's own row drops `e`, or the seal is `->` | a block at `(row top)` runs in a pure def. The kernel accepts the extern, and E204 reads crossing keys alone (`lib/module/loader.chiral:466-474`) | the check. This is the lie it exists for |
| `s` at `(type 0)` | a `Region` domain refuses an `s` of type `(type 0)`, so `M8`'s operations, fixed at load (`docs/arcs/parts/memory-discipline-M8.md:422`), cannot be reached, and only a handle the program declares at `(type 0)` leaks | the check, and `M8`'s |
| the block's row without `(st s)` | the block can call no operation | none needed |
| `s` at quantity 1 or ω | refused, `E39`'s quantity rule (C14) | the kernel |
| the block at ω | Q0's refusal of a linear capture, stricter | none needed |
| a program's own `Unit` with a field | U1 | F2 |
| a `def seal` | its body cannot be written (`docs/elements/specs/E39-effect-row-SPEC.md:92`). The pass matches the extern reference `t-prim` (`lib/surface/syntax.chiral:32`), so it erases only what the check fixed | the match |
| a second `extern seal` | refused as redeclared (`lib/module/loader.chiral:478`) | the loader |

### 8.3 Fixes

| # | where | what |
|---|---|---|
| F1 | `:387`, `:389`, `:473` | the gate restated as a native judge with a shell front end, per `records/author-calls.md:546`. §8.4 |
| F2 | `:168`, `:385`, `:387` | the load check also reads that `Unit` has one constructor `unit` with no field. The refusal joins the ledger row |
| F3 | `:427` | what the lying declaration reaches, and the lie the check exists for |
| F4 | `:429` | lowering's tolerance of a stale row index stated from `closconv`. The seat row entered one binder in, and the `t-refine` and case-arm arms |
| F5 | `:46`, `:47`, `:57`, `:257`, `:330`, `:389` | line shifts since `cbf7e083`, marked |
| F6 | `:355`, `:396`, `:405`, `:474`, `:475` | FLAG 2's case dissolved, `M8`'s revisit done, and the drift `ad7e34eb` edited |
| F7 | `:387` | controls added: a block reading binders bound outside it, which the index step needs, and both halves of the nested seal. "No `$apply`" restated for `E256`'s one sum. The mutants restated, below |

### 8.4 The gate

**Form.** The judge is `prog/gate-seal.chiral`, a raw entry module built by `tools/test/judge.sh`'s `judge_build`. Its front end is `tools/test/seal.sh`, which builds and judges nothing itself (`tools/test/effect-row.sh:1-17`, `tools/test/zero-contract.sh:1-25`). `prog/gate-registration.chiral:850-862` admits a front end that calls `judge_build`, and one `run_phase` line in `tools/test/run-tests.sh` registers it, as Phase 58's registers `effect-row.sh`. "No closure-sum member for a literal block" is read from the lowering by a probe of `prog/e256-closure-dispatch.prog`'s form. That probe runs `front-load`, so the pass is in its path.

**Mutants.** Each is a literal patch to a scratch `lib/`, built by the front end, as `E39`'s are (`docs/elements/specs/E39-effect-row-SPEC.md:472-478`). There is one for each piece this element adds:

| mutant | breaks |
|---|---|
| the pass never matches | every control, since each answers `extern does not lower: lambda stays upper` (⚑ measured by `E258`'s SPEC, probe S1; the literal block is what fails, not `seal`) |
| the index step leaves outer variables in place | the control reading binders bound outside the block |
| the type comparison answers true | the lying declarations |
| the `Unit` read answers true | the `Unit` row |

The kernel's refusals over the real `seal`, the escapes and the uncovered crossing among them, are rows here. The mutants that open them are `E39`'s MA and MG, run by Phase 58, and this gate does not run them again.

**Size.** Compiler, about 120 lines in 5 files: `seal-erase.chiral` about 68, `compile-front.chiral` 2, `loader.chiral` about 33 with the `Unit` read, `seal.chiral` about 12 and `diag.chiral` about 5. Gate: the judge about 250 lines, on `prog/gate-zero-contract.chiral` at 206 for 20 rows and seven mutants. The front end about 110, on `tools/test/zero-contract.sh` at 124. The probe about 70, on `prog/e256-closure-dispatch.prog` at 80. One line of `tools/test/run-tests.sh`. About 20 roots under `tools/test/samples/e<NN>/`, about 160 lines in all. The total is about 9 files and 550 lines beside the roots.

### 8.5 Prior art

GHC's seal hands the block `realWorld#`, a primitive token of a primitive type ([[records/findings]] FD-143's table, `records/findings.md:4606`). No program can declare that type. This tree's token, `(unit)`, is library data, so the check reads it, and `M8`'s L1 is the measured case of an extern over data the program declares. No source was fetched. Queried: `runRW#` over `records/findings.md`, four lines, `:4606` the one that names the token. Owed research is unchanged and none of it blocks: FD-62 item 5(e), and Flix's OOPSLA papers.

### 8.6 Next

`python3 tools/pack/pack.py memory-discipline/M9 --mint`. This run did not execute it, on the dispatch's instruction. Then `design-to-spec` on the minted element. The build waits on `E39`'s step 4.

### 8.7 For the author

Nothing.
