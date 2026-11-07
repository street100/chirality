---
row: enforcement/N25
arc: enforcement
title: the effect row on the Pi, its row variables, and the algebra over them
kind: primitive
origin: new
req: 1
status: draft
updated: 2026-11-06
---

# enforcement/N25: the effect row on the Pi

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.
>
> ⚑ **This row is pre-minted.** It carries `E39`, at ledger state `design`
> (`docs/elements/ledger.md:116`). `tools/pack/pack.py enforcement/N25 --start`
> printed `enforcement/N25 already carries E39. The design stage is behind it;
> use --spec`, then scaffolded this file and moved the roster row from `open`
> to `designed` anyway. So §6 writes no mint. It states the amended catalog and
> ledger rows for `E39` and the SPEC the next stage replaces.

## 1. The obligation

- **The row:** the Pi's effect seat holds a row: a finite set of entries, each a
  label with zero or more type-level arguments, plus a finite set of row
  variables, or the top row. The kernel compares rows by set equality in `conv`,
  by subsumption in `subtype` with contravariant domains, joins them, removes
  named entries from them, and projects them onto today's bit. Rows erase: no
  emitted byte changes. ⚑ *Rescoped 2026-11-06, [[records/enforcement-arc]] EN-62: the first build is §8 question 2's set, and removal and crossing entries are `enforcement/N62`'s (`docs/arcs/enforcement-arc.md:579`, `:616`).*
- **Serves:** requirement 1 of [[arcs/enforcement-arc]], "A capability sits at
  ENFORCED, or its ledger row says why it does not." `E39` is at `design`.
- **Goal:** [[goals/enforcement]], condition 1.

## 2. What the tree holds

Measured 2026-09-30 at `12e2fba` plus the working tree. ⚑ *Citations re-verified 2026-10-31 at `f40b4a5`; §7 carries the audit.*

- **Bank:** [[banks/effect-and-alarm]]. Shard 1 is the bit, carried and refused
  nowhere (`docs/banks/effect-and-alarm.md:105-121`). Shard 2 is the three
  membrane rules, reached by nothing (`:123`, ⚑ *the bank's header lags: `E171` is built, `docs/elements/ledger.md:121`*), which are `E171`'s. Shard 5,
  recoverable against fatal, rides this row (`:195`). §5a is the resolved
  mechanism this row carries out (`:375`). [[banks/memory]] names the region
  consumer through `memory-discipline/M9`.

| what exists | where | rung | reached by |
|---|---|---|---|
| the carrier: `(q, row, grades, totality-mark, dom, cod)` with the seat count frozen and a row-variable seat reserved, a trusted-core edit ⚑ *The freeze at `:82` is superseded by `records/author-calls.md:603`, §8* | `docs/decisions/decision-effect-facets.md:77-86` | DESIGNED | nothing |
| rows inferred by elaboration from transitive crossings; declared bounds at module and profile boundaries; `->` is the empty row | `docs/decisions/decision-effect-facets.md:34-38` | DESIGNED | nothing |
| row variables for higher-order code, the ceremony on boundary signatures | `docs/decisions/decision-effect-facets.md:115-119` | DESIGNED | nothing |
| the seat: one bit | `(data Seat () (s-pure) (s-proc))`, `lib/surface/syntax.chiral:12` | IMPLEMENTED | every arrow |
| the Pi carrying it | `(t-pi (q Qty) (s Seat) (dom Term) (cod Term))`, `lib/surface/syntax.chiral:21`; `v-pi`, `lib/typing/kernel.chiral:26` | IMPLEMENTED | every arrow |
| the seat compared by equality | `seat=`, `lib/typing/kernel.chiral:560-564`, read by `conv-struct` at `:721-725` | IMPLEMENTED | `conv` |
| `subtype` has no `v-pi` arm; an arrow falls through to `conv` | `lib/typing/kernel.chiral:808-820` | IMPLEMENTED | `subsume` |
| the bit read as "does this type cross" | `seat-crosses`, `ty-crosses`, `lib/typing/kernel.chiral:313-319` | IMPLEMENTED | the fn/proc export split, `lib/module/loader.chiral:466`, `:489`, `lib/surface/parse.chiral:917`, `lib/typing/kernel.chiral:390`, `:398`; ⚑ *and since `E171` the membrane: the ambient `amb` threaded through the judgment, `seat-none`, `seat-sub`, `seat-at` (`:569-572`), the refusal in `infer-app2` (`:896-905`), the ambient taken from the Pi in `check-body` (`:960-963`)* |
| the elaborator's Pi: `eff` an `I64`, set on the innermost binder only | `lib/surface/surface.chiral:55`, `build-pis` at `:101-106` | IMPLEMENTED | the loader |
| Core to Term and back | `eff->seat`, `lib/module/loader.chiral:20`, `:39`; `dseat->i`, `lib/lowering/upper/closconv-driver.chiral:31`, `:48` | IMPLEMENTED | the compiler |
| lowering reads the bit: defunctionalization families key on the per-arrow `eff` vector | `pi-effs`, `lib/lowering/upper/closconv.chiral:324-329`; `shape-eq` `:343-351`; `arrow-key-eq` `:381-386`; `mk-pi` `:1157-1164` | IMPLEMENTED | every `$apply` family |
| the printer | `lib/surface/pretty.chiral:228` | IMPLEMENTED | diagnostics |
| a row model over closed names: `row-empty`, `row-sub`, `row-join`, `row-pure?`; entries without arguments, and neither variables nor removal | `lib/typing/effects.chiral:10-30` | SEEDED | `lib/typing/row-infer.chiral` and `lib/lowering/upper/eff-lower.chiral`, neither in the blob (`docs/elements/ledger.md:113`) |
| the lowered shadow: crossing names as `(List Str)`, a def's row given as input | `lib/lowering/upper/eff-lower.chiral:9-17`, `keep-in` at `:35-38` | SEEDED | `lib/module/sig-driver.chiral` only, zero importers (`docs/elements/ledger.md:119`) |
| row inference over the call graph | `lib/typing/row-infer.chiral:1-13` | SEEDED | the same chain |
| a negative sample fixing `=>` against `->` | `prog/samples/e42_reject_pure_as_process.prog:11-21` | IMPLEMENTED | the suite |
| profile requirements judged by subtyping | `prog/demo/profile-tomodachi.chiral:4-7` | IMPLEMENTED | `verify` |
| the prior plan: set-of-names rows, subsumption in `subtype`, `conv` kept at equality | `docs/elements/specs/E39-effect-row-SPEC.md:105`, `:154-170` | DEAD, `:13-17` | nothing |
| the worked example: alarms as crossings, handlers as ordinary linear closures | `docs/examples/E39-effect-row.md:86-104`, `:157-199` | DESIGNED | `E26` |

**Consumers read today.**

- `memory-discipline/M9` needs a region entry naming a binder `s`, a row
  variable so the seal keeps the block's other effects, and removal of the `s`
  entries only (`docs/arcs/memory-discipline-arc.md:108`). [[records/findings]]
  FD-62 gives the side condition, `s` free in neither the context, the result
  nor the remaining row, and reads Koka's `run` as transferring whole once the
  seat holds region entries and a row variable.
- `enforcement/N26` (`E171`, ⚑ *built 2026-09-30*) needs the empty-or-nonempty projection and
  subsumption against the empty row (`docs/arcs/enforcement-arc.md`, the `N26`
  row).
- `E26`'s handler discharges crossing entries under its own rule
  (`docs/elements/ledger.md:114`, gated on `E39`).
- `enforcement/N9` (`E70`) lowers the row to the tal shadow of crossing names
  (`docs/arcs/enforcement-arc.md:563`).
- `checker-core/CK20` puts a multiplicity `m` on the same Pi, compared by
  equality (`docs/arcs/parts/checker-core-CK20.md:110-126`, `:174-183`).

**Measured over `lib/` and `prog/`** (an s-expression walk over every
`.chiral`, `.prog` and `.port`, comments and strings stripped): 755 `(=> `
forms and 3,526 `(-> `. A `=>` with no body to infer a row from sits at 17
sites in 10 files: 4 parameter domains (`prog/prapanca/backend.chiral:145`,
`:155`; `prog/prapanca/pipeline/runner.chiral:115`, `:147`), 5 data fields
(`lib/lowering/mach/mach.chiral:29-30`, `:55`, `:57`;
`prog/scriba/cmd-types.chiral:11`), and 8 profile requirement arrows over six
files under `prog/demo/`. ⚑ *Re-measured 2026-10-31 by the same walk: 822 `(=> `, 4,027 `(-> `, 43 `(t-pi ` and `(v-pi ` in 11 files, 20 `(c-pi ` in 4; `backend.chiral:145`, `:155` read `:147`, `:157`.* Pattern sites over the live Pi: 40 `(t-pi ` and
`(v-pi ` in 10 files, and 19 `(c-pi ` in 5.

## 3. The delta

1. **A row value.** Nothing in the kernel holds more than one bit. The model at
   `lib/typing/effects.chiral:10-30` has closed names, no argument on an entry
   and no variable, so it cannot say `s`.
2. **Row variables.** Reserved at `decision-effect-facets.md:83` and absent.
   The kernel has no unifier, so a variable must be a thing the checker can
   compare and substitute without solving.
3. **Scope.** An entry naming `s` must be walked by eval, quote, shift and the
   free-variable check. Today the seat is opaque to all of them
   (`lib/typing/kernel.chiral:686`, `:775`, `:1207`, `:1233`).
4. **Subsumption.** `subtype` has no Pi arm, so a pure arrow is refused where an
   effectful one is wanted. ⚑ *And `seat-sub` (`lib/typing/kernel.chiral:570-571`) reads the bit, built by `N26` for this row to widen (`docs/arcs/parts/enforcement-N26.md:193-198`).*
5. **Removal.** No operation removes an entry from anything.
6. **The projection for lowering.** Families key on the bit
   (`closconv.chiral:381-386`). Unless every lowering reader goes through one
   projection, a row changes family keys and so changes emitted bytes.
7. **A spelling.** The surface arrow reads a leading item as a binder
   (`lib/surface/parse.chiral:436-441`). No form writes a row.

**Verdict:** a real delta.

## 4. The shapes

### Shape A: a row record beside Term, with its own row binder
- **Form:** `Seat` becomes a record holding entries and one tail variable,
  living outside `Term`; a row variable is bound by a new row quantifier on the
  Pi, instantiated by its own rule.
- **Costs:** a second binder sort in a de Bruijn kernel: a second index space
  or a shared one with a sort check, and an instantiation rule the kernel does
  not have. A single tail makes join partial: `⟨|μ⟩ ∪ ⟨|ν⟩` has no single-tail
  form without unification.
- **Forbids:** passing a row as an ordinary erased argument. Unwanted, since
  `M9`'s block already binds `s` as `(0 s (type 0))`.

### Shape B: rows as kernel terms of kind `Row`, variables as erased binders
- **Form:** `Term` gains `(t-row (ents (List REnt)) (vars (List Term)))` and
  `(t-row-top)`, with `(data REnt () (rent (label Str) (args (List Term))))`. ⚑ *Read §8 K2 to K4: top is a field of `t-row`, an entry carries a kind, a label resolves.*
  The kind is `(t-primty "Row")`. A row variable is an ordinary binder
  `(0 e Row)`. `Value` gains the normal form `v-row`, whose `vars` hold only
  neutrals: eval merges a variable bound to a row into the entries.
  `Seat` becomes `(seat (row Term))`, scoped like the codomain so a row can
  name the Pi's own binder, as `M9`'s block `(=> (0 s (type 0)) … A)` needs.
- **Costs:** two `Term` constructors and one `Value` constructor; every walker
  that must see a binder's scope learns the row. `conv` and `subtype` call a set
  algebra over values in the kernel.
- **Forbids:** a row outside `Term`. Wanted: substitution, scoping and the
  free-variable check come from the walkers the kernel already has.
- **Precedent:** Tofte and Talpin's effects are sets whose atoms include
  effect variables, `TOFTETALPIN97:701-703 "An atomic effect is a term of the
  form"` … `"An effect is a finite set of atomic effects."`, the atoms being
  `put(ρ)`, `get(ρ)` and effect variables. A set of variables is what makes join
  total without a unifier.

### Shape C: `Row` as a library `data`
- **Form:** `(data Row () (row-nil) (row-ext …))` in `lib/`, no kernel form.
- **Costs:** `conv` on data values is structural (`lib/typing/kernel.chiral`,
  the `v-con` arm of `conv-struct`), so `{a b}` and `{b a}` differ, and a
  canonical order over entries naming variables breaks under substitution. A
  field of type `(type 0)` puts `Row` a universe up.
- **Forbids:** set equality. Unwanted.

### Shape D: keep the closed name model
- **Form:** swap the bit for `effects.chiral`'s `(List Str)`.
- **Forbids:** region entries and row variables, which FD-62 names as what
  `M9` needs. Unwanted.

## 5. The call

- **Chosen:** Shape B. It is the only shape where a row variable is an
  ordinary erased binder, which is how `M9` already binds `s`, and where join,
  subsumption and removal are total without a unifier.

**The algebra, over `v-row` and `v-row-top`, in the kernel.**

1. **Join:** union of entries and of variables, deduplicated by `conv`; top
   absorbs. ⚑ *The capability part alone, `records/author-calls.md:745`, §8 K2.*
2. **Subsumption** `r1 ⊆ r2`: true if `r2` is top; false if `r1` is top and
   `r2` is not; else every entry of `r1` is `conv`-equal to an entry of `r2`
   and every variable of `r1` is `conv`-equal to a variable of `r2`. Each
   variable may be instantiated empty, so this is complete for all
   instantiations. ⚑ *Under `records/author-calls.md:745` (d), "true if `r2` is top" holds of the capability part alone: region entries and variables compare by inclusion, top or not. §8's ground model is the order, §9.*
3. **Equality:** mutual subsumption. `conv-struct`'s `v-pi` arm uses it at a
   fresh variable, where `seat=` stands today.
4. **Removal** `row-remove r l args`: drop every entry with label `l` whose
   arguments are `conv`-equal; variables stay; top stays top. The result bounds
   the effect from above whatever a variable holds. When a removal is sound is
   the consumer's rule: `M9`'s seal, `E26`'s handler. ⚑ *`M9`'s Shape C calls no removal (`docs/arcs/parts/memory-discipline-M9.md:158-159`), §8 question 2.* ⚑ *Removal is `enforcement/N62`'s since 2026-11-06 (`docs/arcs/enforcement-arc.md:616`), out of the first build.*
5. **Projection** `row-crosses`: false only on a row with no entry and no
   variable. `seat-crosses` and every lowering reader go through it.

**The kernel rules.**

1. `subtype` gains a `v-pi` arm: quantities equal, `m` equal once `CK20`
   lands, rows by subsumption, domains contravariant, codomains covariant at a
   fresh variable. `conv` keeps equality, because it compares domains and
   arguments where a direction is wrong (the DEAD `E39-effect-row-SPEC.md:154-170`, history and no authority,
   measured that trap).
2. `infer-pi` checks the row against `Row` in the binder's scope; `t-row`
   infers each entry argument and checks each variable against `Row`.
3. A binder of type `Row` is admitted only at quantity 0. A row has no runtime ⚑ *A binder of kind `Region` takes the same rule, §10.2.*
   form.
4. Eval, quote, `ub-at` and `sc-at` walk the row at the codomain's depth, so `v-pi` holds its row as a `Clos`, beside `cod`. ⚑ *5, added at audit 2026-10-31 from `docs/arcs/parts/enforcement-N26.md:193-198`: `seat-sub`'s body becomes subsumption; `check-body` passes the row at the lambda's fresh variable as the ambient; `infer-app2` reads the callee's row at the argument, so its refusal moves after the argument's check; `seat-none` is the empty row.*

**What changes on the far side.**

- **Emitted bytes: none.** ⚑ *True of today's programs; a program this row newly accepts is §7 FLAG 2.* ⚑ *Settled 2026-11-06, §11: `E256` lands first and its key reads no effect (`docs/arcs/parts/enforcement-N63.md:286`, `:338-340`), so the clause on `shape-eq` and `arrow-key-eq` below holds of HEAD alone; `pi-effs` stays for its reader at `lib/module/sig-derive.chiral:33`.* Core's `c-pi` carries the row and `pi-effs` answers
  `row-crosses`, so `shape-eq` and `arrow-key-eq` key every existing family as
  today. Row binders are quantity 0 and `ty-kept-doms` drops them
  (`lib/lowering/compile-front.chiral:198`). The gate is `C1 == C2` and a
  byte-identical blob against the pre-change compiler.
- **What stops checking.** None: `->` maps to the empty row and a bare `=>`
  to top, so `conv` answers as `seat=` does on all 4,849 arrows (4,281 when measured). ⚑ This read ⚑ *Under `records/author-calls.md:745` (d) a bare `=>` is top plus every region its row can name. No binder has kind `Region` today, so the count holds; the mechanism is §10.1.*
  "under the recommendation of NEEDS-AUTHOR 1" until the author ruled it
  2026-10-01 (`records/author-calls.md:539`). What newly checks: a `->` value where a `=>`
  is wanted, profile requirements met by a purer provider, and refinement
  subtyping under an arrow, which falls to `conv` today
  (`lib/typing/kernel.chiral:818-820`). The E42 sample stays refused.
- **Duplicate labels: none.** Rows are sets. Koka's duplicates buy principal
  unification and precise types for elimination forms
  (`KOKAROWS14:169-171`). This kernel has no unifier, and a set gives a handler
  a sound upper bound: handling `exn` in `⟨exn | μ⟩` leaves `μ`, which may still
  hold `exn`.
- **The lowered shadow.** ⚑ *What an entry names is open, §8 question 1.* An entry with no argument is a crossing name, which
  is what `eff-lower.chiral`'s `(List Str)` holds. Entries with arguments and
  variables erase at lowering. `N9` owns the shadow.
- **CK20.** The two share the Pi and do not interact. The `v-pi` arm above is
  written once for both: `m` by equality, the row by subsumption. Whichever
  builds second adds its field to the other's arm. `Seat` is a record so the
  frozen seat count (`decision-effect-facets.md:79-81`) lands on its fields
  and `t-pi` keeps four fields. ⚑ *That freeze is superseded (`records/author-calls.md:603`), and the record stands on §8 K1.* Whether `m` lands as a `Seat` field, which
  spares `CK20` its 40 pattern sites, or on `t-pi` as `CK20` designed, is
  `CK20`'s SPEC's call. ⚑ The surface is ruled for both, 2026-10-01
  (`records/author-calls.md:538`): the multiplicity on the arrow head and the
  row as the first item, `(=>1 (row put) (1 h Fd) I64)`.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | What a bare `=>` means | ⚑ **RULED 2026-10-01: (a), the top row** | `records/author-calls.md:539`, `ruled`. The author's words: *"(a) Top row: any effect"*. Below |
| 2 | How a row and a row binder are written | ⚑ **RULED 2026-10-01: (a), a leading `(row ...)` item** | `records/author-calls.md:538`, `ruled` with `CK20`'s arrow. The author's words: *"(a) Leading (row ...) item"*. Below | ⚑ *Widened 2026-11-06, `records/author-calls.md:747` (d): `(row …)` is a term head in every position.*
| 3 | Entries: names only, or labels with arguments | RESOLVED: labels with arguments | `M9` names `s` (`docs/arcs/memory-discipline-arc.md:108`); FD-62 item 5(a). ⚑ A label resolves against one table, §8 K4 |
| 4 | One tail variable or a set | RESOLVED: a set | no unifier in the kernel; `TOFTETALPIN97:701-703` |
| 5 | Duplicate labels | RESOLVED: none, rows are sets | FD-62 item 2; `KOKAROWS14:169-171` |
| 6 | Subsumption in `conv` or `subtype` | RESOLVED: `subtype`, `conv` keeps equality | `docs/banks/effect-and-alarm.md:433-435`; `lib/typing/kernel.chiral:15-16` |
| 7 | Where removal's soundness lives | RESOLVED: in each consumer | the roster row, "each consumer keeps the rule saying when a removal is sound" |
| 8 | The membrane rules over the row | ⚑ RESOLVED at audit 2026-10-31: here, kernel rule 5. Read DEFERRED(`enforcement/N26`) | `N26` built on the bit and hands the widening back (`docs/arcs/parts/enforcement-N26.md:193-198`, `docs/elements/catalog.md:491`, `lib/typing/kernel.chiral:15-16`) |
| 9 | Row inference, a producer | ⚑ DEFERRED(`enforcement/N9`), re-pointed at audit 2026-10-31. Read `N26` | `N26` took the written arrow and built no producer (`docs/arcs/parts/enforcement-N26.md:223`); `E70`'s seeded `check-def-row` is the reader left (`docs/elements/ledger.md:119`) |
| 10 | Declared bounds at module and profile boundaries | ⚑ RESOLVED at audit 2026-10-31: no second form. Read DEFERRED(`E51`) on the DEAD SPEC, and `E51` is built (`docs/elements/ledger.md:198`) | a bound is a written row on the boundary's own type (`docs/decisions/decision-effect-facets.md:37`), checked by this row's `subtype` arm |
| 11 | The tal shadow of the row | DEFERRED(`enforcement/N9`) | `E70` |

### Ruled 1: what a bare `=>` means

⚑ **RULED 2026-10-01 by the author, option (a), as recommended:** *"(a) Top
row: any effect"* (`records/author-calls.md:539`). A bare `=>` is the top row.
The Pi carries the declared bound, and a def's inferred row is a fact `N26` and
`N9` check against it. `M9`'s block and `E26`'s handled body write their rows.
This section was NEEDS-AUTHOR 1 and kept the frontmatter at `blocked`; the
question as put to the author follows.

**In plain words.** Today `=>` says "may cross" and nothing more. Once rows
exist, a `=>` with no row written must mean something. Either it means "any
effect", the top row, and precision comes only where someone writes a row; or
the elaborator stamps each def's inferred row into its type, as
`decision-effect-facets.md:34-38` reads, and every place with no body to infer
from needs a written row or a row variable.

**Measurement.** 755 `=>` forms. 17 of them have no body: 4 parameter domains
in 2 files, 5 data fields in 2 files, 8 profile requirements in 6 files (§2).
Under stamping, those 17 need rows, `Mach` gains a row parameter and every use
of `Mach` with it, and two closures with different inferred rows stop sharing a
type inside a `List` or a field; that count needs the inference producer, which
is SEEDED (`lib/typing/row-infer.chiral:1-13`) and unmeasured. Under top, 0
sites change, and a seal or handler can remove nothing from code declared with a
bare `=>`, so `M9`'s block and `E26`'s handled body must write their rows.

**Options.** (a) top: the Pi carries the declared bound, a bare `=>` is top,
inferred rows are a per-def fact that `N26` and `N9` check against the bound.
(b) stamping: the Pi carries the inferred row; the 17 sites take written rows
or variables.

⚑ *§7 FLAG 1 asks what this ruling covers.* **Recommendation, taken:** (a). It is complete on its own: the kernel checks what is
written, and inference stays an untrusted producer checked against it, which is
`decision-effect-facets.md`'s P5 reading (`:152-154`). Nothing in it is replaced
later.

### Ruled 2: how a row and a row binder are written

⚑ **RULED 2026-10-01 by the author, option (a), as recommended:** *"(a)
Leading (row ...) item"* (`records/author-calls.md:538`). A row is written
`(=> (row put (st s) e) (1 h (Buf s)) I64)`, `row` is reserved only as an
arrow's first item, and the kind is written `Row`. The same row settles ⚑ *"Only as an arrow's first item" is widened by `records/author-calls.md:747` (d): `row` is a term head everywhere.*
`CK20`'s arrow, *"(a) ->1 and =>1"*, so a linear effectful arrow reads
`(=>1 (row put) (1 h Fd) I64)`: the quantity on the head, the row first among
the items. This section was NEEDS-AUTHOR 2; the question as put to the author
follows.

**In plain words.** An effectful arrow needs a place to write "this crosses
`put`, touches region `s`, and whatever `e` stands for". A row variable needs a
kind to be bound at.

**Measurement.** Every item of an arrow but the last parses as a binder
(`lib/surface/parse.chiral:436-441`), and a list item without a leading numeral
parses as an anonymous binder's type, so a leading row item collides with a type
constructor of the same head. No `data` named `Row` exists under `lib/` or
`prog/`; `row` is a def at `prog/prose-lint.prog:164`. `CK20`'s NEEDS-AUTHOR 4
was open on the same arrow head (`docs/arcs/parts/checker-core-CK20.md:213-233`)
and is ruled in the same register row.

**Options.** (a) a leading row item under a reserved head, `(=> (row put (st s)
e) (1 h (Buf s)) I64)`, reserved only in that position; (b) a wrapper around the
arrow, `(with-row (put (st s) e) (=> …))`; (c) a new arrow head carrying the
row. The kind is written `Row` under all three.

**Recommendation, taken:** (a). The row sits where the bit sits today, on the arrow
it types, and the reservation is positional, so `prose-lint`'s `row` is
untouched. Settle it with `CK20`'s spelling, since both write on the same head. ⚑ *`prose-lint`'s `row` is no longer untouched: its def at `prog/prose-lint.prog:164` and calls at `:215-222` are renamed at `E39`'s build (`records/author-calls.md:747`).*

## 6. The mint packet

- **Elements:** one, `E39`, already minted. The carrier, the algebra, the
  kernel rules and the spelling constrain each other: without the spelling no
  row can be written, and without the scoping rule an entry naming `s` is
  unsound under substitution. Nothing is minted.
- **Band:** none drawn. `E39` predates the arc's block `E184-E189`.
- **Catalog row, amended:**
  `| E39 | **The effect row on the Pi**: first build. A top field over capabilities and crossings, region entries whose binders take their own `Region` kind, and a set of erased row variables of kind `Row`; `(row …)` a term head in every position, and a bare `=>` top plus every region its row can name; set equality in `conv`, subsumption in `subtype` with contravariant domains, join, the membrane's widening, and the empty-or-nonempty projection the bit becomes. Crossing entries, alarms among them, and removal are enforcement/N62's. Erases: no emitted byte changes | one coarse bit; edge 16 | effect rows and effect sets, Leijen MSFP 2014, Tofte and Talpin 1997 (`PAPER`) | SH |`
- **Ledger row, amended:**
  `| E39 | effect-row | design | The effect row on the Pi, first build: carrier, `Region` kind, row variables, order, join, projection. Check: a gate phase over row equality and subsumption with mutants, carrying enforcement/N61's corpus and the laws of the design's §8; a region entry refused out of scope; a closure over a region refused where a type written outside the region's scope receives it; `(row prnt)` refused by name; a `->` accepted where `=>` is wanted; the E42 sample still refused; BUILD RULE `C1 == C2` with a byte-identical blob against the compiler after E256 (enforcement/N63) lands, `prog/prose-lint.prog` compared from its old text under the old compiler against its new text under the new | `enforcement/N25`, EN-62, EN-63 | SH |`
- **SPEC:** `docs/elements/specs/E39-effect-row-SPEC.md` is DEAD
  (`:13-17`) and targets the evicted Python oracle. `design-to-spec` writes its
  replacement from this file.
- **Size:** about 14 files and 420 lines. Kernel: two `Term` arms and one ⚑ *This estimate predates the rescope: removal leaves, and the `Region` kind, the eleventh head and the `prose-lint` rename come in. It is restated at §10.4.*
  `Value` arm in `lib/surface/syntax.chiral` and `lib/typing/kernel.chiral`,
  the algebra at about 90 lines, the `subtype` arm and `infer-pi` and `t-row`
  rules at about 50, and nine walker sites (`lib/typing/kernel.chiral:686`,
  `:721`, `:775`, `:1207`, `:1233`; `lib/surface/data.chiral:209`, `:268`;
  `lib/lowering/upper/specialize-singleton.chiral:138`;
  `lib/surface/pretty.chiral:121`). `t-pi` keeps its arity, so the other 34
  Pi pattern sites are untouched, and `v-pi`'s seat field changes type at its 7. Core: `c-pi`'s `eff` becomes a row term over
  20 sites in 4 files, one line each, plus `row-crosses` at `pi-effs`. A
  `Reason` arm for the quantity-0 rule at about 8 lines over the tables in
  `lib/typing/diag.chiral`; the spelling at about 30 lines in `parse-arrow` and
  `build-pis`; the printer at about 15; a gate script at about 90. Basis: the
  counts in §2 and `CK20`'s per-site figures for the same files.
- **Related:** [[arcs/enforcement-arc]] `N26`, `N9`;
  [[arcs/memory-discipline-arc]] `M9`; `checker-core/CK20`; `E26`;
  [[records/findings]] FD-62; [[decisions/decision-effect-facets]].

### Needed and unrostered

| what | why this row needs it | where it would go |
|---|---|---|
| two [[records/author-calls]] rows, NEEDS-AUTHOR 1 and 2 | the run was barred from writing that file | ⚑ held: registered and ruled 2026-10-01 at `records/author-calls.md:539` and `:538` |
| a pinned source for Pi subtyping with effect subsumption under QTT grades | the `subtype` arm is a trusted-core edit; FD-62 item 5(e) finds no pin covering a graded kernel | a `research` run, an `FD` row |
| `memory-discipline/M9`'s row still reads `E39` as "homed by nobody" | ⚑ discharged: `docs/arcs/memory-discipline-arc.md:108` reads it homed on this row | nothing owed |
| `CK20`'s question 3 rests on the seat's equality | `docs/arcs/parts/checker-core-CK20.md:209` cites `conv-struct`'s seat check, which this row moves to subsumption in `subtype` | a `revisit` of `checker-core/CK20` |
| FD-62 reads Koka's duplicates as serving inference alone | `KOKAROWS14:170-171` names precise types for elimination forms as the second use, which bears on `E26` | a `revisit` of FD-62 |

## 7. The audit, 2026-10-31

`pipeline-audit`, DESIGN level, at `f40b4a5`. **BLOCKED on the two questions
below.** `E39` stays at `design` and nothing is flipped. Lines above §7 keep ⚑ *Both settled 2026-11-06: FLAG 1 ruled, FLAG 2 dissolved, §9.*
their numbers: every fix was made in place.

**What the seat gives `memory-discipline/M9`, read off this design's algebra.**

| `M9` needs | this design | holds |
|---|---|---|
| an entry naming `s` | `(rent "st" (s))`, scoped like the codomain; `build-pis` puts the row on the innermost binder, under every binder of the arrow | yes |
| a row variable for the block's other effects | `(0 e Row)`, a set, so join is total | yes. `M9`'s rule binds `e` outside `s`: a variable bound inside `s`'s scope can hold an `s` entry no free-variable check sees |
| removal of the `s` entries and no others | `row-remove` by label and `conv`-equal arguments, variables kept. An entry naming `s` any other way stays, and FD-62's remaining-row condition refuses it | yes |
| S3 refused, a block calling an unrelated `=>` extern | top is not within `{st s, e}` (algebra 2), once rule 5 widens `seat-sub` | yes |
| S2 refused, a result naming `s` | scoping, unchanged | yes |
| S4 and S15 refused, a closure over the handle | its type must name `s` (FD-62 item 5(a)). A closure declared bare `=>` does not | **no: FLAG 1** |

**The workload.** `docs/benchmarks/neuron-loop-allocation.md` G2 and G7. A
training run as one sealed block with `(row (st s) e)` at the loop and a `->`
scalar step inside fits this seat. A checkpoint from inside the block calls a
bare `=>` extern, so `e` is top; today's join then absorbs `st s` into top, and
the seal leaves a top row, which is honest for a block that crosses. G7's chain,
`E39`, then `M9`, then `M8`, stands, and FLAG 1 sits on its first link. A pure
step reaching a `=>` slot through a variable is FLAG 2's case.

### ⚑ FLAG 1, NEEDS-AUTHOR 3: does the top row cover a region entry? ⚑ RULED 2026-11-06, option (d) as the region kind's own rule (`records/author-calls.md:745`)

**The question.** Does the ruled top row (`records/author-calls.md:539`, *"(a)
Top row: any effect"*) cover an entry naming a region variable, and a row
variable?

**In plain words.** A closure over a buffer handle can be declared plain `=>`.
That means any effect, so its body may touch the region, its type does not
mention the region, the seal sees nothing, and the closure outlives the seal and
reads a dead region. This is `M8`'s S4 and S15
(`docs/arcs/parts/memory-discipline-M8.md:228`), the leak `M9` exists to close,
and FD-62 item 5(a) says the region entry is what closes it.

**Measurement.** Algebra 2 answers true whenever `r2` is top, and
`docs/arcs/parts/enforcement-N26.md:203-205` records that every program the bit
accepts stays accepted. Probed 2026-10-31 on the promoted compiler:
`(def mk (-> (0 s (type 0)) (Buf s) (=> I64 I64)) (lam (s h) (lam (n) (buf-get s h))))`
over a `=>` read of `(Buf s)` compiles and runs, exit 7. `mk` is a library def
outside any block, so question 7's consumer rule cannot reach it: a block just
calls it. A walk of the result type misses the same closure in a data field or
an outer buffer, and `(-> (0 e Row) (=> (row e) I64 I64) (=> I64 I64))` launders
it through a variable at `e := {st s}`. The check has to sit in subsumption,
which is this row's.

**Options.**
- (a) Top is one atom, ⊤, in the row beside entries and variables. ⊤ covers every
  entry with no neutral argument. An entry naming a neutral and a row variable
  need a literal match. Join keeps them beside ⊤, and removal takes `st s` and
  leaves ⊤, so the checkpointing block above still seals. `->` and a bare `=>`
  answer as today and 0 sites change, which keeps the ruling's measured reason.
  A closure touching a region writes its row, and a higher-order def passing a
  row-polymorphic arrow writes the variable.
- (b) Top stays absolute, and `M9` refuses a result type holding any arrow,
  through data fields. It closes the returned closure and leaves the outer
  buffer.
- (c) Top stays absolute and the closure guarantee covers declared rows alone.
  S4 and S15 stay open, against `M9`'s row.

**Recommendation:** (a). `docs/decisions/decision-effect-facets.md:210` reads top
as every capability and `:216` mints authority only from what the profile hands
down, so a block's own region was never one of them. Prior art agrees. FD-62's
three seals have no top, and its "transfers whole" predates `:539`. FD-65
finds the embedding languages fix a permissive constant, and Hack's is bounded:
`AUGHACKAVAIL:138 "Note that the capability set of `defaults` is not the universal set of capabilities."`
`AUGHACKAVAIL:139 "A function with an unknown and unbounded (polymorphic) context cannot be called from an only `[defaults]` context."`
Scala refuses the same escape:
`AUGSCCBASICS:365 " - That capture set cannot include the capability `f` since `f` is locally bound."`

### ⚑ FLAG 2, NEEDS-AUTHOR 4: what keeps a family key stable under a row? ⚑ DISSOLVED 2026-11-06 by `enforcement/N63`'s design, draft (`records/author-calls.md:746`)

**The question.** May `E39` change emitted bytes once, by dropping the crossing
bit from the defunctionalization key, or must the byte-identical gate hold and a
`->` value stay refused at a `=>` seat?

**In plain words.** The compiler groups closures into families by arrow shape,
the crossing bit included, and a family's `$apply` dispatches on a tag. This
design lets a `->` value sit where a `=>` is wanted and reads the bit off the
row. A `->` value reaching a `=>` slot through a variable keeps its old family's
tag, and the new family's dispatcher runs whichever member holds that tag: the
wrong function, with no refusal. §5's "Emitted bytes: none" holds for today's
programs and misses these.

**Measurement**, 2026-10-31, on a scratch compiler with `seat=` dropped from
`conv-struct` as a stand-in for the `subtype` arm. With
`(def hof (=> (=> I64 I64) I64) (lam (f) (f 41)))` and
`(def via-var (=> (-> I64 I64) I64) (lam (f) (hof f)))`,
`(+ (via-var inc) (* 1000 (hof other)))` over `inc` adding 1 and `other` doubling
exits **162**, which is 82082 mod 256: `via-var inc` ran `other`. The right
answer is 82042, exit 122. A `->` parameter stored in a `=>` data field exits 162
too. A global written directly at the slot exits a correct 42, because `fv-site`
keys by slot (`lib/lowering/upper/closconv.chiral:899`), and that is the fixture
§6's ledger row would pick. With no other member the family refuses by name,
`higher-order application`. A row variable has the same shape, by reading:
`(=> (row e) …)` projects to crossing in its def and to empty in a caller at
`e := {}`. `M9`'s block is not hit, since its row holds an entry either way.

**Options.**
- (a) Drop the bit from the family key, `shape-eq` and `arrow-key-eq`. Measured
  on the scratch tree: both programs exit 122 and the fixpoint holds, with
  405,491 bytes moved against the unmerged build. A row then never decides a
  family, for subsumption and for variables alike. It gives up §6's byte-identical
  gate for one promotion, and the catalog row's last clause. The suite was not run
  on it.
- (b) Keep the bit, and the `subtype` arm demands equal bits, so `->` at `=>` stays
  refused with eta as the written coercion, as
  `docs/arcs/parts/checker-core-CK20.md:209` rules for its own mark. Bytes hold.
  §5's newly checking cases go, and `e := {}` needs a further refusal.
- (c) Keep the bit, and lowering wraps at every flow whose bits differ. Only
  `subsume` sees those flows and Core does not record them, so this adds a channel
  from the kernel to lowering. Bytes hold for today's programs.

**Recommendation:** (a), the one complete at the key.

### Decisions added by the audit

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 12 | Where the authority factor sits on the Pi | DEFERRED(`enforcement/N30`, ⚑ with `enforcement/N56`, §8) | `docs/decisions/decision-grade-factors.md:202-205` leaves it to this row and `N30`, ruled after this design read the carrier. This row writes the row seat and no grade seat, and `Seat` as a record keeps both readings open. `E38` is minted (`docs/elements/ledger.md:115`) |

### Owed and outside this file

- **Research, owed to `M9`:** the seal's soundness over a graded kernel, FD-62 item
  5(e). A seal-specific run is live. Neither flag waits on it.
- **`docs/arcs/enforcement-arc.md:938-942`, this row's items.** 51 is ruled. 52,
  54 and 55 stand. 53 is discharged at `docs/arcs/memory-discipline-arc.md:108`.
  Their `N25:329` to `:333` read `:349` to `:353`.
- **`records/author-calls.md:539`** names `N26` as checking an inferred row, and
  `N26` built no producer. Question 9 now points at `N9` alone.
- **`docs/banks/effect-and-alarm.md:123`, `:434`** lag `E171` and the kernel's lines.
- **`E242`** moved `lib/surface/data.chiral` by one line at this row's two sites
  and touches neither the Pi nor the seat. `CK20` is unbuilt, so `m` is still absent.

## 8. The revisit, 2026-11-01

**Trigger:** `records/author-calls.md:603`, option (a), supersede, read with `docs/decisions/decision-grade-factors.md:11-27`, `.planning/SEMIRING-MODELS-DISCUSSION.md`, `.planning/CAPABILITY-USER-MODEL.md:121`, `:124`, `:376-377`, and rows `N56` to `N61` (`docs/arcs/enforcement-arc.md:610-615`). **Verdict: AMEND,** [[records/enforcement-arc]] EN-61. Shape B stands. The carrier takes three details, K2 to K4 below, and the freeze leaves as a reason. `E39` stays at `design`, and this file stays `blocked` on `records/author-calls.md:745`, `:746` and `:747`. A DESIGN re-audit follows those three. ⚑ *2026-11-06: `:745` and `:747` ruled (d), `:746` dissolved by `N63`; the re-audit is §9.*

**The ground model.** A row is `(top, caps, regions, vars)`. The order: `y.top`, or `x.top` false and `x.caps ⊆ y.caps`; then `regions` and `vars` by inclusion. Join is pointwise. Run in scratch over 2 capabilities, 2 regions and 2 variables, 128 rows, with no compiler involved. K7's gate owes it to the tree.

| test | result |
|---|---|
| join is a least upper bound | 0 violations |
| the order holds under every instantiation of a variable | 0 unsound of 1,849 sampled pairs |
| the order misses no pair that holds under every instantiation | 96 misses, all at `y` top holding every region of the finite universe. A real program can always bind one region more, so these are the model's size |
| the bit into the row, `0 ↦ {}`, `1 ↦ top` | preserves join, preserves and reflects the order, and `row-crosses` retracts it |
| removal of `st s` | monotone |
| a new capability label in the universe | 0 old verdicts change |
| A2's unit, `x · top = x`, with `·` pointwise intersection | holds on 8 of 8 rows of capabilities alone, fails on 120 of 128 with regions and variables |
| closed rows holding a region, covered by an absolute top | 24 of 32 |
| a nested block `(row (st s) e)` at `e := {st t}` | fits under one row, refused with the variable in a capability seat alone |

### Question 1: can `E39` be built before `GS2`?

**Yes, as the set in question 2.** `:603` names `N30` alone as waiting. The queue row serves `N30` (`.planning/DISPATCH-QUEUE.md:444`), EN-42 reads `N25` as reached by part 3 only (`records/enforcement-arc.md:480`), and `.planning/CAPABILITY-USER-MODEL.md:376-377` lists the two as separate pieces with no edge. `.planning/CAPABILITY-USER-MODEL.md:124` moves the seat count, and this design leans on that count at one sentence, `docs/arcs/parts/enforcement-N25.md:225-227`.

| piece | what `GS2` could move it | what a change costs later |
|---|---|---|
| `(=> (row …) …)` | Nothing in the four outcomes. The head and position are `records/author-calls.md:538`, and a grade is written on a binder or the head. `records/author-calls.md:747` owns the argument form | 0 |
| what a crossing entry names | A2 reads an entry as a capability (`.planning/CAPABILITY-USER-MODEL.md:75`), `docs/arcs/parts/enforcement-N25.md:220` reads a crossing name, and `docs/decisions/decision-effect-facets.md:159-160` left it open. **This one can move** | a rename of every written crossing entry. The first set writes none |
| `t-row`, `v-row` | D0's signature (`.planning/SEMIRING-MODELS-DISCUSSION.md:34`). Indexed bounds put terms inside grade values (`:66`), so `GS2` could pick one generic element form | 2 `Term` arms, 1 `Value` arm and the nine walker sites of `docs/arcs/parts/enforcement-N25.md:331-332`, renamed. Written programs stay as they are |
| `Seat` as a record | the seat count, and question 12 at `docs/arcs/parts/enforcement-N25.md:477` | a field: its constructor sites, and the walkers when the field is scoped. 8 `s-pure` and `s-proc` sites today, and 28 named-operation sites in 4 files stay |
| `conv` | Nothing. Mutual inclusion is this algebra's equality | 0 |
| `subtype`'s `v-pi` arm | the lax map: `qfits` may replace "quantities equal" (EN-42) | one clause, widening. The row's clause stays |
| join | Nothing. It is A2's `+` (`docs/decisions/decision-effect-facets.md:207`) | 0 |
| removal | Nothing, since A2 holds no removal. It also has no caller, question 2 | additive |
| top | `docs/decisions/decision-effect-facets.md:209-210` reads top as A2's `1`. The table above finds that false on the row with a region. The kernel uses no `·`, so `GS2` owes the statement and no code moves | a line in the decision |
| the projection | the refinement rule (`.planning/SEMIRING-MODELS-DISCUSSION.md:94-99`). The bit's map is an exact homomorphism, stronger than usage's lax map | 0 |
| the Term to Core erasure | the witness rule (`.planning/SEMIRING-MODELS-DISCUSSION.md:114-118`). A2's witness sits at the crossing (`.planning/CAPABILITY-USER-MODEL.md:75`), and `M9` substitutes `s` by `Unit` (`docs/arcs/parts/memory-discipline-M9.md:163`) | additive, in `N9`'s shadow |
| the kernel edit | D2's interpreter must take the row as a built-in with stated laws (`.planning/SEMIRING-MODELS-DISCUSSION.md:36`). Waiting costs more: once the floor stages, this edit is a certified succession (`.planning/SEMIRING-MODELS-DISCUSSION.md:21`), and the floor `E45` is unbuilt (`.planning/CAPABILITY-USER-MODEL.md:106`) | K7's law list, handed over |
| the membrane's check, `seat-sub` | a rule reading several factors lives in interpretation (`.planning/GRADE-ARCHITECTURE.md:266-270`), and a crossing's rule reads several (`.planning/SEMIRING-MODELS-DISCUSSION.md:88-90`) | additive: that rule calls the order, and the order stays |

**Worst case:** `GS2` picks one generic element form. The renames above follow, and every program of `N61`'s corpus keeps its text.

### Question 2: the set that is safe now

**The first set:** the row form, `top`, region entries, row variables, the order, join, the `subtype` arm, the membrane's widening (rule 5), and the projection. This is what `M9` and `M8` read (`docs/arcs/parts/memory-discipline-M9.md:153`, `:335`, `:356`). A bare `=>` is top, `->` is empty, and `(st s)` is the one label. ⚑ *Under `records/author-calls.md:745` (d) a bare `=>` is top plus every region its row can name, and region binders take kind `Region`.*

**Left out, stated:** crossing entries, and removal.

**Why the full scope cannot be taken now.** A crossing entry has nothing to check against: 42 `=>` externs in `lib/` (`.planning/CALLS-RESEARCH-2026-11-01.md:83`) and 0 files under `lib/ports`, `lib/prelude` or `lib/capability` writing `(row `, so a `(=> (row put) …)` body calling any of them is refused by algebra 2 and only a pure body inhabits it. What it names is open, question 1. No consumer writes one, against `docs/decisions/decision-primitive-with-consumer.md`. Removal has no caller either: `M9`'s Shape C states it in the seal's type (`docs/arcs/parts/memory-discipline-M9.md:117-118`, `:158-159`), which leaves `E26`'s typed alarm, and that is unbuilt (`docs/elements/ledger.md:470`).

**Why this is proper and smaller under `.planning/protocol/reconcile.md:117`.** Nothing in it stands in for anything. `top` stays, `st` stays, the variables stay. Crossing entries add a table row, with 0 old verdicts moved.

| keeps it open | the shape | what it leaves free |
|---|---|---|
| K1 | `Seat` a one-field record, read through its accessor | `N56` and `N30` adding a seat or none. This is now the record's reason, with the freeze gone |
| K2 | `(t-row (top Bool) (ents …) (vars …))` and `v-row` alike, with no `t-row-top` | both options at `records/author-calls.md:745`, which reads top as a field already |
| K3 | `(rent (kind EKind) (label Str) (args …))`, `EKind` a closed kernel enum with a crossing arm and a region arm. The kernel reads the kind and never compares a label | `N57` either way. Top's coverage is one read of the kind | ⚑ *The first build holds the region arm. `N62` adds the crossing arm and its labels (`docs/arcs/enforcement-arc.md:616`).*
| K4 | a label resolves at elaboration against one table and an unknown label is refused by name, closing `(row prnt)` (`.planning/CALLS-RESEARCH-2026-11-01.md:108-111`). The first table holds `st` | `N29` and `N57` add rows, and acceptance only grows |
| K5 | the algebra is one block of named operations, its atoms compared by a passed equality. Outside it only the walkers and the printer read a row's fields. The precedent is `lib/typing/qtt.chiral:7-10`, and the SPEC picks the file | D0's signature with no edit at the call sites |
| K6 | `vars` hold `Term` at kind `Row`, merged by eval | `N58`'s def at kind `Row`, untested until built, and the argument at `records/author-calls.md:747` | ⚑ *ruled (d) 2026-11-06*
| K7 | `N61`'s corpus and the laws of the table above, in the same gate | D2's law check, and every later landing's rerun |

| closes it | why |
|---|---|
| a `t-row-top` constructor with top absorbing | both options at `records/author-calls.md:745` |
| a kernel rule comparing `"st"` | `N57`'s table would then have to reach trusted code |
| undeclared labels accepted | `(row prnt)` accepted now and refused later, the shrink `N61` exists to catch |
| crossing entries written before `N56` and `N29` | a rename across everything written meanwhile |
| a single tail, or `vars` as indices | join turns partial (`docs/arcs/parts/enforcement-N25.md:127-128`), and `N58` loses its route |
| a family key that reads a row | `records/author-calls.md:746`. `N61`'s byte baseline is recorded after that landing, whichever option the author takes | ⚑ *`:746` dissolved by `N63`: the baseline follows `N63`'s landing (`docs/arcs/enforcement-arc.md:617`).*

### Question 3: does the separate region seat revive?

**No. The freeze fell as a reason, and the option fails on its merits.** `records/author-calls.md:745` gave the freeze alone.

| test | result |
|---|---|
| what it buys | Top cannot absorb a region. K2 holds that already, by fields of one form |
| the variable | A nested seal needs `e` to hold an outer `st t` (`docs/arcs/parts/memory-discipline-M9.md:268-269`). A variable in the capability seat alone refuses it, measured above. A second binder `(0 r Regions)` then goes on every higher-order def carrying a closure over a buffer, `docs/arcs/parts/memory-discipline-M9.md:335` among them, with a kernel that infers nothing. One variable in both seats is one row stored twice |
| the cost | a second scoped `Term` at the nine walker sites, in `conv`, and in the `subtype` arm |
| the other reasons on `records/author-calls.md:745` | none is stated, and the laundering rule (`AUGHACKAVAIL:139`) holds under either form |

Region and capability parts do differ as algebras, measured above, and the product inside one row carries that. One route stays outside this test: locality as a mode on a value, apart from effects (OxCaml, `.planning/CALLS-RESEARCH-2026-11-01.md:14`, unpinned). That is a binder grade, the scope axis of `.planning/SEMIRING-MODELS-DISCUSSION.md:85`, on `GS1`'s list (`.planning/DISPATCH-QUEUE.md:443`). It takes `N30`'s carrier and is `N56`'s to weigh, and the region entry stays complete beside it.

### Question 4: does a definition per effect beat a plain row with one exception?

**For the kernel and the memory chain, no.** The two are one structure in the kernel: the exception is one arm of K3's enum. They differ in who fills K4's table, the compiler or a program. `M9` then `M8` need `st`, one row of it, with no user and no permission (`docs/arcs/parts/memory-discipline-M9.md:356`).

| `N57`'s field | where it sits without a definition form |
|---|---|
| its name | K4's table |
| its kind | K3 |
| what must be held | the porttype, by signature (`docs/decisions/decision-effect-facets.md:41-43`) |
| whether a bare `=>` includes it | decided by kind. A per-effect choice is `N59`'s |
| what discharges it | decided by kind: the seal for a region, a handler for an alarm, and a porttype names its discharge crossing (`docs/decisions/decision-effect-facets.md:68-69`) |

So a crossing effect's definition is its porttype (`lib/ports/fd.port:16`), and a program declaring a new one contradicts `docs/decisions/decision-profiles.md:26-28`. A declared form earns its place at two kinds alone: `E26`'s typed alarm, where a handler is the discharge, and `N60`'s tag. Koka declares its effects (`KOKABOOK:2483 "effect fun emit(msg : string) : ()"`), and there `KOKABOOK:1925 "the handler discharges"` the effect. A form with neither consumer adds module-scoped label identity and constrains nothing. `N57` stays open for those two. Its multi-shot question answers for regions now: a handler discharges no region-kind entry, and the rest stays with `E26` (`docs/arcs/parts/memory-discipline-M2.md:246`).

### Question 5: the order, a proposal under `.planning/protocol/dispatch.md`

**`N25` + `N61` → `M9` → `M8`.** `E82` is free. **`N56` → `N30`** runs beside them. **`N56` → `N29` → crossing entries and `N57` → `N58` → `N59`**, with `N60` after `N57`.

| edge | reason |
|---|---|
| `records/author-calls.md:745`, `:746`, `:747` → `N25` | they block the mint and the spelling (`records/author-calls.md:745-747`) | ⚑ *spent 2026-11-06: two ruled, one dissolved*
| `records/author-calls.md:746`'s landing → `N61`'s baseline | a byte baseline is meaningless across a key change | ⚑ *now `N63`'s landing, as `E256`*
| `N25` with `N61` | `N61`'s row (`docs/arcs/enforcement-arc.md:615`), K7 |
| `N25` → `M9` → `M8` | `docs/arcs/parts/memory-discipline-M9.md:100`, `docs/arcs/memory-discipline-arc.md:115` |
| no edge at `E82` | `scope` is a bare `=>` and only `seal` waits on `E39` (`docs/arcs/parts/memory-discipline-M2.md:336`). They share one pass, and the first to build writes the walk. `records/author-calls.md:750` holds `E82`'s own fork |
| no edge `N56` → `N25` | question 1. `N56` reads the built carrier and owes the statements in question 1's table |
| `GS1` → `N56` → `N30` | `.planning/DISPATCH-QUEUE.md:443-444`, `records/author-calls.md:603` |
| `N56` → `N29`, a reading edge | A9's words land in `GS2` (`.planning/CAPABILITY-USER-MODEL.md:147`) |
| `N56`, `N29` → crossing entries | what an entry names, and externs that write rows. This is `N25`'s second landing |
| `N25`, `N56` → `N57` | K3 exists to read, and `N57`'s row places it after `N56` (`docs/arcs/enforcement-arc.md:611`) |
| `N25`, `N57` → `N58` | K6, and one namespace for labels and bundles (`docs/arcs/enforcement-arc.md:612`) |
| `N29`, `N57`, `N58` → `N59` | its row, `docs/arcs/enforcement-arc.md:613`. It moves only the elaborator's map of a bare `=>` |
| `N56`, `N57` → `N60` | its row, `docs/arcs/enforcement-arc.md:614` |
| `N61` reruns | at `N56`, `N29`, crossing entries, `N57`, `N58` and `N59` |

### Questions for the author

**1. What does the first build of the effect row hold?** In plain words: the row can carry "any effect", "touches this region" and "whatever this variable stands for" now. Naming ordinary effects such as `put` cannot mean anything yet, because no extern declares one.
- (a) Those three now. Named crossing effects come after the grade decision and `N29`, and removal comes with the typed alarm.
- (b) The whole of Shape B now, entries named after crossings and resolved against declared externs. It has no consumer, and it renames if the grade decision names capabilities.
- (c) Build nothing until the grade decision lands, which holds `M9`, `M8` and `M4` behind `GS1` and `GS2`.

Recommendation: (a). If taken, `N25`'s roster row moves its boundary, and that is one `RESCOPE`.

**2. May a program define its own effect?** In plain words: an ordinary effect is already defined by its port type, and a region is the compiler's. A program-defined effect means something only when a handler answers it, or as an access tag.
- (a) No new form until `E26`'s typed alarm or `N60` needs one, with `N57` left open for those.
- (b) Design the form now over a closed set of kinds, ahead of a consumer.

Recommendation: (a). ⚑ *Not a gate on the first build: the question is `N57`'s, ordered after `N56`, `N29` and crossing entries (`docs/arcs/enforcement-arc.md:611`), and no `records/author-calls.md` row holds it.*

**Carried to `N56`, for its own run:** does an entry name a crossing or a capability? Is the region part outside the authority factor, so `docs/decisions/decision-effect-facets.md:209-210` holds of the capability part alone?

### Prior art

A region and effect variables in one set: `TOFTETALPIN97:701-703 "An atomic effect is a term of the form"`, Koka's `st<h>` (FD-62, `records/findings.md:1964`), and Flix, `FLIXREGDOC:53`. The escape is refused at scope: `FLIXREGDOC:77 "The region variable 'rc' escapes its scope."` A name for a set: `KOKABOOK:2806 "alias pure = <div,exn>"`. The seal as a trusted primitive: FD-143, `records/findings.md:4594`. Authority as a set grade: FD-65, `records/findings.md:2114`, which holds no region. Declared effects in Flix and Unison (`.planning/CALLS-RESEARCH-2026-11-01.md:89`), OxCaml's modes and Yarrow's multi-shot result (`:14`) were read in part and stay unpinned. **Owed research:** those pins, and an effect row beside a graded kernel, FD-62 item 5(e), which `GS1` should take. None of them moves this verdict.

**The author on question 1, 2026-11-06:** the full controls for defining effect typing placed on the roadmap, and *"the cut down version that is ready to flesh out later, but actually be built and functional short term"*. Read as option (a). `N25`'s roster row owes the `RESCOPE`, and the parts left out get a placed row of their own.

## 9. The re-audit, 2026-11-06

`pipeline-audit`, DESIGN level, at `717c0119`, against [[records/enforcement-arc]] EN-62: `records/author-calls.md:745` ruled (d), `:747` ruled (d), `:746` dissolved by `enforcement/N63`'s design, which is a draft and unaudited, and the roster row's `RESCOPE` (`docs/arcs/enforcement-arc.md:579`). **Not PASS. No author call stays open on this row, and the rulings leave design text owed, findings 1 to 3, which an audit does not write.** `E39` stays at `design` and nothing is flipped. `pack.py --mint` refuses this row in any case, since it already carries `E39` (`tools/pack/pack.py:1324-1326`), so the amended §6 rows are written by hand at a later PASS. Every fix was made inside its own line, and lines 1 to 630 keep their numbers.

**The charter.**

| # | check | result |
|---|---|---|
| 1 | citation truth | §2's live citations re-read at `717c0119` and hold: `lib/surface/syntax.chiral:12`, `:21`; `lib/typing/kernel.chiral:26`, `:313-319`, `:560-564`, `:569-572`, `:686`, `:721-725`, `:775`, `:808-820`, `:896-905`, `:960-963`, `:1207`, `:1233`; `lib/surface/surface.chiral:55`, `:101-106`; `lib/surface/parse.chiral:181-190`, `:436-441`; `lib/module/loader.chiral:20`, `:39`; `lib/lowering/upper/closconv.chiral:324-329`, `:343-351`, `:381-386`, `:1157-1164`; `lib/surface/data.chiral:209`, `:268`; `prog/prose-lint.prog:164` |
| 2 | phantom feature | none. The `Region` kind is built nowhere: the one `Region` under `lib/` and `prog/` is the arena's `data` (`lib/memory/mem-region.chiral:23`), and `E41`, region types, sits at `design` (`docs/elements/ledger.md:171`) |
| 3 | shape honesty | Shape B stands under both rulings. The site of the region rule has candidate shapes this file never draws, finding 1 |
| 4 | decision discipline | FIX: the stale "top absorbs" and "true if `r2` is top" (§5 algebra 1 and 2), `row` "only as an arrow's first item" (§5 question 2, Ruled 2), the open headers of §7's two flags, §8's blocked line and its order edges, and K3 against `N62`'s row. §8 question 2 is `N57`'s and gates nothing here |
| 5 | mint packet | FIX: the catalog and ledger rows of §6 rewritten to the rescoped set, with no crossing entry and no removal, the ledger check carrying `N61`'s corpus and naming `N63`'s landing as the byte baseline. The size line is stale and is restated with finding 1 |

### Finding 1, blocking: the region rule for a bare `=>` has a meaning and no mechanism ⚑ *designed 2026-11-06, §10.1*

`records/author-calls.md:745` says what a bare `=>` and `(row top)` mean: top over capabilities and crossings, plus every region in scope where the row is written. This file never says where that set is computed, and the tree does not settle it.

- The elaborator's scope holds names alone. `resolve` searches a `(List Str)` (`lib/surface/surface.chiral:111-116`), and `c-lam` carries a name with no type (`:56`). A bare `=>` written in a body under `(lam (s h) …)` cannot be expanded there, because nothing tells the elaborator that `s` is a region. `build-pis` does see a Pi binder's elaborated type (`:101-106`), so an arrow's own binders are visible to it and enclosing lambdas are not.
- The kernel has the types, `ctx-bind qp dom c` (`lib/typing/kernel.chiral:961`), and `check` returns a usage alone, `(ck-ok (use (List Qty)))` (`:412`) ⚑ *read at the re-audit as returning a term (`:962-963`); measured 2026-11-06 at `5a0fd9d2`, the judgment returns no term, §10.1*. But `conv` and `subtype` compare values, and a top flag read against the context at comparison time changes meaning under weakening and substitution.

**Owed:** the site, either the elaborator carrying kinds in its scope or the kernel rewriting the row where it checks it; the statement that the expansion happens once, where the row is written, and leaves an ordinary row; and which binders count. On the last, option (d) as answered reads "any effect the arrow's scope can name", and Shape B scopes the row like the codomain, so the arrow's own binders count. Without them, `(=> (0 s Region) (Buf s) I64)` declared bare could not touch `s`. If the design run finds those words leave the question open, it goes to the author.

### Finding 2, blocking: the `Region` kind has no design text ⚑ *designed 2026-11-06, §10.2*

The roster row carries the kind (`docs/arcs/enforcement-arc.md:579`) and this file never names it. **Owed:**

- `(t-primty "Region")` beside `Row`, admitted at quantity 0 alone, kernel rule 3's twin;
- `(st x)` checks `x` at `Region`, the argument kind stated in K4's table row for `st`;
- `Region` joins the atom lists at `lib/surface/parse.chiral:452` and `lib/module/loader.chiral:499`.

**The name is taken.** `resolve` tries atoms before data names (`lib/surface/surface.chiral:122-125`), so the atom shadows `(data Region ((n I64)) …)` at `lib/memory/mem-region.chiral:23`, and that file's own `(Region n)` uses then resolve to the kind. A grep of `lib/`, `prog/` and `tools/test/` on 2026-11-06 finds no importer of `mem-region`, so a rename costs one file. The design still has to name it, and the fork text at `:745` recorded the collision. A data type indexed by a region takes a `Region` parameter, and parameters of other kinds exist already, `(n I64)` on that line.

**Outside this file:** `docs/arcs/parts/memory-discipline-M9.md` writes `(0 s (type 0))` at 4 sites and `docs/arcs/parts/memory-discipline-M8.md` at 6. Each owes a `revisit` against `:745`.

### Finding 3, blocking: `row` as a term head everywhere has no design text ⚑ *designed 2026-11-06, §10.3*

`records/author-calls.md:747` makes `(row …)` an eleventh head beside the ten at `lib/surface/parse.chiral:181-190`. **Owed:**

- what an item inside a row may be: `top` by position, `(label args …)` resolved against K4's table, or a symbol resolving to a local binder and checked at `Row`, with anything else refused by name. This is the drift `:747` hands this row;
- the arrow's first item as the same term;
- `(row top)` as an argument expanding by finding 1's rule at the place it is written, so `(seal Unit (row top) …)` names no `s` (`:745`);
- the `prose-lint` rename as a build step. That root moves by its own source edit, so the byte gate names it as excepted.

§6's size line counts the spelling in `parse-arrow` and `build-pis` alone.

### Finding 4, blocking the order: the mint follows `N63`'s audit ⚑ *settled 2026-11-06: `N63` passed its DESIGN audit and minted as `E256`, which has a SPEC and lands ahead of `E39` (EN-64), §11*

`docs/arcs/enforcement-arc.md:617` places `N63` "ahead of `E39`'s mint". The dissolution at `records/author-calls.md:746` rests on `N63`'s draft, and the author keeps a veto there. If that audit refuses, `:746` comes back as a fork on this mint. §5's "a `->` value where a `=>` is wanted" is correct for lowering only once `N63` has landed (§7 FLAG 2's measurement). Build order: `N63` lands, then `E39` builds, and `N61`'s baseline is recorded after that.

### Finding 5, not blocking: `N61`'s gate has no corpus yet

`N61` is `open` with no design (`docs/arcs/enforcement-arc.md:615`), and K7 states its content in one line. The ledger row now carries it. The corpus is owed at `E39`'s SPEC or at `N61`'s own design: each first-build form, bare `=>`, `->`, `(row)`, `(row top)`, `(row (st s))`, `(row e)`, a `Region` binder, the escapes at a seal's result and a data field, and `(row prnt)`, each with its verdict and emitted bytes.

### K1 to K7 against the rulings

| | holds | note |
|---|---|---|
| K1 | yes | nothing in EN-62 moves the seat count |
| K2 | yes | `:745` (d) reads top as a field. "Top absorbing" stays closed |
| K3 | amended | the first build holds the region arm, and `N62` adds the crossing arm (`docs/arcs/enforcement-arc.md:616`) |
| K4 | yes | the table holds `st` with its argument kind, finding 2. Finding 3 states how a bare symbol is told apart |
| K5 | yes | |
| K6 | yes | `:747` (d) gives the argument form |
| K7 | yes | the corpus is finding 5, and its baseline follows `N63` |

### Prior art for the region kind

Koka gives a heap variable its own kind beside the effect row's, `KOKATYPESKK:344 "pub type hdiv<h::H,a::V,e::E>"`. Flix refuses the escape at scope, `FLIXREGDOC:77 "The region variable 'rc' escapes its scope."`. **Owed research,** none of it blocking: a soundness result for a scoped top, which `:745` names and no `FD` row pins, and Pi subtyping with effect subsumption under graded quantities (§6, needed and unrostered).

### For the author

Nothing. Findings 1 to 3 are design work. One reading in finding 1, whether the arrow's own binders count, goes to you only if the design run finds the ruling's words leave it open. §8 question 2 has no `records/author-calls.md` row and belongs to `N57`.

**Next:** a `revisit` of this file against EN-62 writes findings 1 to 3 as design text, then a DESIGN re-audit, after `N63`'s audit returns.

## 10. The revisit, 2026-11-06

**Trigger:** [[records/enforcement-arc]] EN-62, the rulings at `records/author-calls.md:745` and `:747`, read with §9's findings 1 to 3. **Verdict: AMEND,** [[records/enforcement-arc]] EN-63. Shape B stands, and the three findings are design text in §10.1 to §10.3. §9's findings 4 and 5 stand as written, and §10.5 hands finding 5 the cases this section adds. `E39` stays at `design`, and the DESIGN re-audit follows `enforcement/N63`'s audit.

**The probes**, at `5a0fd9d2`, each a root compiled through `bin/chirality compile`. "Scratch" is a compiler built from a copy of the tree with `"Region"` added to the two atom lists of §10.2, and nothing under `lib/` or `prog/` changed.

| | root | compiler | result |
|---|---|---|---|
| P0 | §7's `mk` over `(0 s (type 0))`, `(buf 7)` read through the closure | committed | exit 7, as §7 measured |
| P1 | the same over `(0 s Region)`, `Buf` indexed by `Region` | scratch | compiles. No root can apply `mk`, since no term makes a region |
| P2 | `(data Buf ((s Region)) (buf (v I64)))` | committed | `load: data-group: unknown name Region` |
| P3 | `(def g (-> Region I64) (lam (s) 7))` | scratch | compiles, the binder at quantity ω |
| P4 | a root importing `memory/mem-region`, then the same with `(def mk (-> (0 s Region) I64) …)` | committed; scratch; scratch with the arena renamed | compiles and `load: Region wrong number of type parameters (expected 1, actual 0)`; `load: cannot apply a non-function` for both; both compile |
| P5 | P1 with the inner arrow under `(the (=> I64 I64) …)` in the body | scratch | compiles |
| P6 | `(lam (row) (row 1))` applied to `(lam (k) (+ k 6))`; `(row n)` with no local | committed | exit 7; `load: unknown name row` |
| P7 | `(extern seal0 (=> (=> (0 s Region) Unit I64) I64))` and `(seal0 (lam (s v) (buf-get s (buf 7))))` | scratch | compiles: the block's `s` is typed by `seal0`'s declared type alone |
| P8 | `prog/prose-lint.prog` with `row` renamed `tsv-row` at its 9 lines | committed | ELF byte-identical to the original's, output identical on one fixture |

### 10.1 The region set of a top row

**The rule.** A `top` written in a row stands for top over capabilities and crossings plus one entry `(st x)` for each binder `x` of kind `Region` in scope where the row is written. A bare `=>` is `(row top)` in the arrow's seat and takes the same rule (`records/author-calls.md:745`).

**Which binders count.** The ruled words settle the set: *"every region in scope where the arrow is written"*, and `(row top)` *"follows the same rule, everything the arrow's scope can name"* (`:745`). A row sits in its arrow's seat scoped like the codomain (Shape B, `:138-139`), so the arrow's own binders are names that scope holds.

| binder | counts | case |
|---|---|---|
| a Pi binder of the type enclosing the arrow | yes | `mk`'s `s`: the inner `(=> I64 I64)` sits under `(0 s Region)` |
| the arrow's own binders | yes | a bare `(=> (0 s Region) (Buf s) I64)` holds `st s` on its innermost Pi, where `build-pis` puts the row (`lib/surface/surface.chiral:101-106`) |
| a lambda, `let` or case binder around the row | yes | the block's `s` in `(lam (s u) …)`, for a bare `=>` written in the block |
| a data parameter, for a field's type | yes | `(data H ((s Region)) (h (f (=> I64 I64))))` gives `f` the row `top`, `st s` |
| a shadowed binder | yes | entries are written by position, so a region hidden by a later `s` keeps its entry |
| a binder inside an argument written beside the row | no | `(seal Unit (row top) blk)`: `blk` binds its own `s` |
| a binder whose kind is a variable later instantiated at `Region` | no | the kind is read where the row is written, §10.2. ⚑ *Where the kernel's context already holds the instantiation, a case binder of a field typed by a parameter at `Region`, the elaborator still reads no region and the row is refused unless written out, "What it leaves" below, §11* |

Nothing in this table goes to the author.

**Where the set is computed: the elaborator.** The ruled option says it, *"the elaborator writes the entry"* (`:745`, option (d)). The kernel has no route to it: its judgment returns a type and a usage, `(tc-ok (ty Value) (use (List Qty)))` and `(ck-ok (use (List Qty)))` (`lib/typing/kernel.chiral:411-412`), so nothing it learns at a binder reaches a stored term. Two kernel sites were weighed and refused. A top flag read against the context at comparison time moves under substitution (§9 finding 1). A judgment returning the expanded term changes every arm of `infer` and `check` and moves elaboration into the trusted core, where `docs/decisions/decision-effect-facets.md:109-110` keeps one trusted-core change, the carrier, and names the elaborating producers untrusted.

**What carries the kind.** The scope is a list of names today (`ctx-find`, `lib/surface/surface.chiral:113-116`). Each entry gains a kind shape, the binder skeleton of a written type, read with no evaluation:

```
(data KShape () (ks-other) (ks-region) (ks-fn (doms (List KShape)) (cod KShape)))
(data SEnt   () (sent (name Str) (shape KShape)))
```

A written `Region` is `ks-region`, a written arrow is `ks-fn` over its binders and codomain, and every other type is `ks-other`. A lambda's parameters take the domains of the shape it is elaborated against, and that shape comes from:

| a lambda elaborated as | takes its shape from |
|---|---|
| a def's body | the def's declared type, which the driver elaborates first (`lib/surface/parse.chiral:568-579`), or for `(def name body)` its `declare`'s type, read from `SEnv`'s global entry (`handle-finish`, `:590-598`) |
| `e` in `(the T e)` | `T` |
| argument `k` of an application | the head's `k`th domain, when the head is a global, an extern, a constructor, or a local of known shape. The seal's block is this case, P7 |
| a lambda's body | the shape's codomain |
| a `let` body or a case arm | the shape the whole form is elaborated against |

A case pattern variable takes its constructor's field shape, and a `let` binder takes its value's shape when the value is a variable, an application of known shape, or a `the`. `SEnv`'s globals, externs and constructors carry their shapes, written as each is installed; those tables hold names today (`lib/surface/surface.chiral:75-80`). A global whose declared type ends in a universe also carries its body's shape, so an alias of an arrow type unfolds once.

**One expansion, where the row is written.** The elaborator writes the entries as ordinary terms. `(row top)` under `s` becomes a `t-row` with its top field set and the entry `(rent region "st" ((t-var i)))`, `i` being `s`'s index there. No bare marker reaches Core, `Term` or `Value`. Under substitution each entry moves with its variable and none is added or dropped: `mk` applied at a region `t` holds `st t`, and a later scope never widens it. The kernel compares rows as they were written.

**The kernel's check.** Kernel rule 2 gains one clause. A `t-row` with its top field set, inferred at context `c`, holds an `st` entry over every entry of `c` whose type is `(v-primty "Region")`, and a row missing one is refused by a named reason, `jg-top-misses-region`. Each `st` argument is checked at `Region` (§10.2). An elaborator that misses a region is refused at the row and one that adds a non-region is refused at the entry, so the ruled meaning is held by the judgment and the elaborator stays an untrusted producer under P5 (`docs/decisions/decision-effect-facets.md:153`). Each written row is inferred once in its own scope: an arrow's row in `infer-pi2` after the binder is bound (`lib/typing/kernel.chiral:879-887`), a `the`'s type in `infer-ann` (`:933-944`), and a type argument where it is checked against its domain.

**What it leaves.** A region binder whose kind no written text gives without evaluation: a lambda checked against a Pi that a type-level `case` computes, or against a type variable instantiated at an arrow, ⚑ *or a case binder whose field is typed by a data parameter the scrutinee instantiates at `Region` (§11)*. The elaborator gives that binder `ks-other`, a top row written under it misses `st s`, and the kernel refuses the row by name. `(row top (st s))` written out is accepted there and means what the ruling gives the bare form. The gap fails closed, it is a §10.5 corpus row, and a SPEC that widens the elaborator's reading only grows acceptance. No binder has kind `Region` today, so the clause refuses nothing in `lib/` or `prog/` (§5, `:209`).

**The escape.** Scoping is unchanged, and a type written outside `s`'s scope cannot name `s`, so its top row holds no `st s`. Algebra 2 compares region entries by inclusion, top or not (`:174-178`). A closure whose type was written inside the scope holds `st s`, and `{top, st s} ⊆ {top}` is false, so the closure is refused where a type written outside receives it: the seal's result `A`, instantiated at the seal's call outside the block; a data field declared at top level; an outer buffer's element type. A laundering variable meets the same wall, since `(row e)` matches `e` literally and `e` is bound outside `s` (`:366`). Scala refuses at the same place, `AUGSCCBASICS:379 "the capture set of the mutable variable `loophole` cannot refer to variable `f`, which is not visible"`. A closure built inside the block and checked against `A` with no annotation holds no `st s` and leaves. A closure annotated bare inside the block cannot leave even when its body never reads `s`, and `->` or a type written outside is its spelling. ⚑ *`->` serves a pure closure only. A crossing closure that never reads `s` leaves unannotated, through a type written outside such as a top-level alias, or through a row variable bound outside; the first build has no inline spelling for it, and `N62`'s crossing entries give one, §11.* That is the cost `:745` priced as one spelling with two meanings by position.

**`mk` under this design.** `(def mk (-> (0 s Region) (Buf s) (=> I64 I64)) (lam (s h) (lam (n) (buf-get s h))))`. The inner `=>` is written under `s` and its own binder, so it elaborates to `(=> (row top (st s)) I64 I64)`. The inner lambda runs at that row, and `buf-get`'s bare row, top with `st` over its own binder, meets it at `s`. `mk` compiles with `st s` in its type, as ruled. A block `(seal (=> I64 I64) (row) (lam (s u) …))` whose body returns `(mk s h)` is refused at its result, since `A` was written at the call.

### 10.2 The `Region` kind

| piece | design |
|---|---|
| the kind | `(t-primty "Region")`, an atom beside `Row`, typed `(type 0)` by `infer`'s arm for every atom (`lib/typing/kernel.chiral:840`) |
| the atom lists | `Region` and `Row` join `base-senv` (`lib/surface/parse.chiral:452`) and `atom-taken?` (`lib/module/loader.chiral:499`). `Row` is absent from both today |
| quantity | a binder whose type is `(v-primty "Region")` is admitted at quantity 0 alone: at Pi formation beside `linear-binder-bad` (`infer-pi-lin`, `lib/typing/kernel.chiral:874-878`), at `let` (`infer-let2`, `:918`), and at a data field. This is rule 3's twin, and one `Reason` arm names the kind for both |
| `(st x)` | the region arm of K3's enum takes one argument, checked at `Region`. K4's table maps the label `st` to that arm at arity 1, and the kernel reads the arm and never the label (K3) |
| values | a region is a neutral variable. No term constructs one, the block's `s` is a fresh variable when the kernel checks the lambda (`lib/typing/kernel.chiral:960-963`), and `Value` gains no form |
| erasure | a quantity-0 domain, which `ty-kept-doms` drops (`lib/lowering/compile-front.chiral:198-200`). No byte |
| the sort | `Region` sits at `(type 0)`, so `(0 A (type 0))` may be instantiated at it. A binder `(0 x A)` then has kind `A` where it is written: it adds no entry (§10.1), and `(st x)` is refused, since `x`'s type is `A`. Koka gives heaps a kind of their own, `KOKATYPESKK:344 "pub type hdiv<h::H,a::V,e::E>"`. A separate sort here would forbid that instantiation and add a universe arm to `infer-pi`, and the write-site reading already leaves the instantiation harmless |

**Measured.** P2: at `5a0fd9d2`, `(data Buf ((s Region)) (buf (v I64)))` answers `load: data-group: unknown name Region`. On the scratch compiler, `mk` over `(0 s Region)` with a bare `buf-get` compiles (P1), and so does the body with its inner arrow under `(the (=> I64 I64) …)` (P5). `(def g (-> Region I64) (lam (s) 7))` compiles there at quantity ω (P3), so the quantity rule is new work.

**The name.** The kind keeps `Region`, the name the ruled text writes, `(0 s Region)` (`:745`). The arena at `lib/memory/mem-region.chiral:23` is renamed `BumpArena`, 12 occurrences in that one file, one of them in a comment, and the rename is a step of `E39`'s build.

- Nothing imports the file. A grep of `lib/`, `prog/` and `tools/test/` finds no `mem-region` import, and the profile clause `(memory region)` is a name checked against a two-item list (`lib/surface/parse.chiral:949-951`) that loads no file.
- `Arena` is taken (`lib/memory/arena.chiral:17`), and the file's header calls its type a bump-allocated arena (`lib/memory/mem-region.chiral:1`). `BumpArena` is bound nowhere under `lib/`, `prog/`, `docs/` or `records/`.
- The file name and the `(memory region)` discipline keep theirs, since neither names a type.

P4: at `5a0fd9d2` a root importing the file compiles, and `(0 s Region)` beside the import answers `load: Region wrong number of type parameters (expected 1, actual 0)`. On the scratch compiler the same root answers `load: cannot apply a non-function`, the atom shadowing `(Region n)`, since `resolve` tries atoms before data names (`lib/surface/surface.chiral:118-125`). With the rename both compile. Four examples write `Region` on 26 lines, the arena's old name among them (`docs/examples/E22-regions.md`, `docs/examples/E41-region-types.md`, `docs/examples/E111-cell-store.md`, `docs/examples/E113-pool-read.md`), and each owes a `doc-audit` after the build.

**Sites that owe a `revisit` against `:745`, left unedited.**

| file | lines | what moves |
|---|---|---|
| `docs/arcs/parts/memory-discipline-M9.md` | `:79`, `:86`, `:153`, `:335` | `(0 s (type 0))` becomes `(0 s Region)` |
| `docs/arcs/parts/memory-discipline-M9.md` | `:163` | the lowering pass substitutes `s` by `Unit`, a type outside `Region`. It runs after the kernel on an erased position, and the revisit owes that line |
| `docs/arcs/parts/memory-discipline-M8.md` | `:181`, `:215`, `:218`, `:342`, `:373` | the same binder. `:507` records the change already |
| `docs/arcs/memory-discipline-arc.md` | `:108` | the `M9` roster row writes the block the same way |
| `docs/arcs/parts/enforcement-N26.md` | `:207` | the same block |

In this file `:130` and `:139` quote `M9`'s text as it stands, and `:396` is the probe as run.

### 10.3 `row` as a term head

**Parse.** `row` is the eleventh head beside the ten at `lib/surface/parse.chiral:181-190`, read with no binding consulted, as those ten are. `Surf` gains `(s-row (items (List RItem)))`, with `(data RItem () (ri-top) (ri-sym (name Str)) (ri-ent (label Str) (args (List Surf))))`. The symbol `top` is `ri-top`, any other symbol is `ri-sym`, a list headed by a symbol is `ri-ent`, and parse refuses any other item, `row item: …`. Parse still holds no scope (`:161`).

**What an item may be**, at elaboration:

| item | reads as | refused |
|---|---|---|
| `top` | the top field, by position, whatever a local `top` is bound to | never |
| `(l a …)` | the entry K4's table names for `l`, its arity checked and its arguments elaborated as terms | `unknown effect label l`, and a wrong argument count |
| a symbol `x` | a local binder: a row variable, which the kernel checks at `Row` (rule 2) | every other name, as `unknown row item x`. `(row prnt)` is refused by name, and a misspelt variable cannot become a label, the drift `:747` handed this row |

A zero-arity label of K4's table reads before a local. The first table holds none, so in the first build a symbol is a variable or is refused. A global at kind `Row` is refused in the first build, and `N58`'s bundle opens it with acceptance growing (K6). A repeated item is one entry, since rows are sets (§5 question 5).

**The arrow's first item.** `parse-arrow-go` (`lib/surface/parse.chiral:425-435`) reads a first item headed `row` as the arrow's row: the same `s-row`, elaborated the same way. `s-arr` carries it beside `proc`, `build-pis` puts it on the innermost Pi, and the other Pis of a curried arrow take `(row)` where they take the pure bit today (`lib/surface/surface.chiral:101-106`). A bare `=>` is `(row top)` in that place. Parse refuses `(-> (row …) …)`: `->` is the empty row and keeps one spelling.

**An argument.** `(row top)` written as an argument expands by §10.1 in the argument's own scope. `(seal Unit (row top) blk)` written outside `blk` holds no `st s`, and `(ticks s (row top) b n)` written inside the block holds `st s` (`docs/arcs/parts/memory-discipline-M9.md:335`).

**A local named `row`.** At a head the keyword reads first, as `let` does. `:747` measured 8 such applications, all at `prog/prose-lint.prog:215-222`. P6: `(def f (-> (-> I64 I64) I64) (lam (row) (row 1)))` compiles at `5a0fd9d2` and the root exits 7, and under `E39` parse refuses it, `row item: 1`. A `row` binder used as a value keeps its meaning, which covers the 39 locals `:747` counted. P6's other half: `(row n)` with no local answers `load: unknown name row` today.

**The `prose-lint` rename.** The def at `prog/prose-lint.prog:164` and its eight calls at `:215-222` become `tsv-row`, a name bound nowhere under `lib/` or `prog/`; the def's body calls `tsv3` (`:168`). P8 renamed a scratch copy and compiled both texts with the committed compiler. The two ELFs are byte-identical, 1,585,528 bytes with 0 differing, and their output on one fixture is the same. So the byte gate keeps comparing that root, and its exception is the input: the one root whose source the build edits, compiled from its old text by the old compiler and from its new text by the new one. Phase 19's differential (`tools/test/matcher.sh`) is its behavioural check.

### 10.4 The size, restated

About 17 files and 560 lines, in place of §6's line (`:328`), an estimate with nothing built. Kernel, in `lib/surface/syntax.chiral`, `lib/typing/kernel.chiral` and `lib/typing/diag.chiral`: one `Term` arm with its entry type, one `Value` arm, the algebra at about 90 lines, the `subtype` arm and rule 2 with its top clause at about 60, the quantity rule for `Row` and `Region` at about 10, two `Reason` arms at about 12, and §6's nine walker sites. Core: `c-pi`'s `eff` becomes a row term over 20 sites in 4 files, with `c-row` and its `core->term` arm. Elaborator, `lib/surface/surface.chiral`: the kind shapes and their reading at about 70 lines, and the scope's entry type with the expected shape threaded through its 16 scope-taking functions at about 50. Parse, `lib/surface/parse.chiral`: the head and `parse-row` at about 30, the arrow's row item at about 10, the shape tables at its six `senv-add-*` helpers and eight `elab` calls, and the two atom lists with `lib/module/loader.chiral:499`. The printer at about 15. The renames: 12 occurrences in `lib/memory/mem-region.chiral` and 9 lines of `prog/prose-lint.prog`. A gate script at about 90, carrying `N61`'s corpus. Basis: §6's counts, and the sites this section cites. ⚑ *Audit 2026-11-06: the stated figures sum to about 480; rule 5's membrane edits, about 15, the shape tables and the walker and Core sites at a line each bring it to about 550, and the corpus's sample roots sit outside the file count, §11.*

### 10.5 Corpus rows this section adds, for `N61`

| form | verdict |
|---|---|
| `mk` over `(0 s Region)`, inner bare `=>` | compiles, its type printing `(=> (row top (st s)) I64 I64)` |
| the same with the inner arrow under `the` in the body | compiles, the same type |
| a block returning `(mk s h)` through the seal's `A` | refused at the block's result |
| a closure in the block that reads no `s`, checked against `A` with no annotation | compiles |
| the same closure annotated bare inside the block | refused at the block's result |
| `(seal Unit (row top) blk)` written outside the block, and `(ticks s (row top) b n)` written inside it | the first holds no `st s`, the second holds it |
| a field `(f (=> I64 I64))` under `(data H ((s Region)) …)` | holds `st s` |
| `(0 x A)` at `A := Region`, then `(st x)` | refused at the entry |
| a `Region` binder at quantity 1 or ω | refused by the quantity rule |
| a lambda checked against a type variable instantiated at a region arrow, a bare `=>` in its body | refused, `jg-top-misses-region`; with `(row top (st s))` written out it compiles |
| `(row prnt)`, `(row (prnt))`, `(row (st))` | `unknown row item prnt`, `unknown effect label prnt`, a wrong argument count |
| `(row 1)`, and `(lam (row) (row 1))` | refused at parse, `row item: 1` |
| `(-> (row) I64 I64)` | refused at parse |
| a root importing `memory/mem-region` | compiles after the rename |
| `prog/prose-lint.prog` | its ELF byte-identical, Phase 19 green |

### 10.6 Prior art

Scala writes the impure arrow as the top capture set, `AUGSCCBASICS:166 "The impure function type `A => B` is treated as an alias for `A ->{any} B`."`, and refuses a closure where a type written outside its capability's scope receives it (`:379`), the escape §10.1 adopts. Flix introduces a region by a construct of its own, `FLIXREGDOC:8 "We introduce a new region scope with the region construct:"`, so its binder's kind is in the text at the binder, and refuses the escape at scope (`FLIXREGDOC:77`). Koka writes a heap's kind on the binder (`KOKATYPESKK:344`). This tree's block binder is a lambda parameter whose kind comes from the seal's type, which is why the elaborator reads expected shapes. An untrusted producer re-checked by the judgment is this tree's own rule (`docs/decisions/decision-effect-facets.md:153`). **Queried with nothing found:** `infer` over the pinned `AUGSCCBASICS`, 0 hits, so no pin says where Scala computes a capture set. **Owed research, none of it blocking:** that site in Scala's checker, and a soundness result for a scoped top, which §9 already carries.

### 10.7 For the author

Nothing. The binder set is read from the ruled words, and the site, the kind's name and the head's grammar are design.

**Next:** the DESIGN re-audit of this file, after `enforcement/N63`'s audit returns.

## 11. The re-audit, 2026-11-06

`pipeline-audit`, DESIGN level, at `9795b64d`, against §10 and [[records/enforcement-arc]] EN-63, with `E256` minted and specced (EN-64). **PASS.** No author call stays open on this row, §10 carries the three designs §9 owed, and finding 4 is settled. Every fix sits inside its own line, and lines 1 to 863 keep their numbers. `pack.py --mint` refuses this row because it carries `E39` (`tools/pack/pack.py:1324-1326`), so the flip is written by hand: `docs/elements/catalog.md:169` and `docs/elements/ledger.md:116` take §6's amended rows, and the roster row moves from `designed` to `minted`.

**The charter.**

| # | check | result |
|---|---|---|
| 1 | citation truth | `lib/` and `prog/` are unchanged since `717c0119`, so §2 stands as §9 read it. §10's live citations re-read at `9795b64d` and hold: `lib/surface/surface.chiral:75-80`, `:101-106`, `:113-116`, `:118-125`; `lib/surface/parse.chiral:161`, `:181-190`, `:425-435`, `:452`, `:568-579`, `:949-951`; `lib/module/loader.chiral:499`; `lib/typing/kernel.chiral:411-412`, `:840`, `:874-887`, `:918`, `:933-944`, `:960-963`; `lib/lowering/compile-front.chiral:198-200`; `lib/memory/mem-region.chiral:1`, `:23`, 12 occurrences on 11 lines with one in the comment at `:15`; `lib/memory/arena.chiral:17`; `prog/prose-lint.prog:164`, `:215-222`; `docs/decisions/decision-effect-facets.md:109-110`, `:153`. P0, P2 and both halves of P6 rerun at HEAD with the results §10 records. FIX: §10.1's shape table gave a def's body from `handle-def4` alone, and a `(def name body)` after `declare` reads its type from `SEnv` (`lib/surface/parse.chiral:590-598`) |
| 2 | phantom feature | none. `Region` and `Row` are in neither atom list, and P2 still answers `unknown name Region` |
| 3 | shape honesty | Shape B stands. §10.1 weighs two kernel sites and refuses each with its reason, and the elaborator site is the ruled option's own text |
| 4 | decision discipline | no question answered inside a run. §10.1's binder set reads `:745`'s words, *"everything the arrow's scope can name"*, and the arrow's own binders sit in that scope. FIX: finding 4's header marked settled, and §8's order edge names `E256` |
| 5 | mint packet | FIX: §6's ledger row had five cells where the EF table has six (`docs/elements/ledger.md:111`). It gains its Cites cell, names `E256` for the byte baseline, and names `prose-lint`'s exception in the byte gate as §10.3 states it. The catalog row matches the rescoped roster row (`docs/arcs/enforcement-arc.md:579`). FIX: §5's "Emitted bytes" line notes that `E256`'s key reads no effect |

### The tests the revisit asked for

**1. A binder whose kind shows only after evaluation: a refused safe program, failing closed, and no hatch.** Safety does not rest on the kernel clause. A row missing `st s` lets its body touch nothing of `s`, since a read of `s` needs `st s` within the ambient (algebra 2, kernel rule 5), and a closure of that type can leave because it cannot touch `s`. A row naming a non-region is refused at the entry. So an elaborator that misses a region can only refuse, and the clause holds the ruled meaning, which is its job. The written `(row top (st s))` goes through the same kernel check the bare form would after expansion and admits nothing the ruling refuses. The refused program is safe, and the refusal names its reason and its spelling.

A third route was missing from the table: a case binder of a quantity-0 field typed by a data parameter. Probe A2 loads `(data Box ((A (type 0))) (box (0 x A)))` and runs a case on it at HEAD, exit 7. At `A := Region` the kernel binds `x` at `Region` while the elaborator reads `A`. FIX at §10.1's table and "What it leaves".

**How often, over the 331 tracked `.chiral`, `.prog` and `.port` files under `lib/` and `prog/`,** by an s-expression walk: 4,522 def bodies are lambdas, every one under a written arrow type, none under an alias or a computed type. 105 lambdas sit as arguments in files that check, each at a written arrow domain, and none at a type variable. Three more are in `prog/scriba/help.chiral`, which fails `check` with `type mismatch` and which nothing imports. 0 arrows are written inside any def body, and no binder has kind `Region`. So the refusal arises 0 times today. It needs a generic combinator carrying a region arrow and a top row written inside the lambda. Probe A1, a lambda passed through `id` at `A := (-> I64 I64)`, passes the kernel at HEAD and then stops in lowering, `lambda stays upper`.

**2. Every written row is expanded once, in the scope where it is written: holds.** Every declared type is inferred in the empty context (`lib/module/loader.chiral:392`, `:420`, `:478`), data parameters and fields in the parameter context (`:523`, `:534`), and `the` types and type arguments where they sit. A field's type sees the parameters and no earlier field (`build-fields`, `lib/surface/parse.chiral:507`). No elaborator or loader path builds or copies a Pi: `c-pi` is built at `build-pis` alone (`lib/surface/surface.chiral:105-106`), `t-pi` at `core->term` alone (`lib/module/loader.chiral:39`), and lowering installs its rewrites with no kernel re-check (`lib/lowering/upper/closconv-driver.chiral:13-17`). Imports are flattened through the same handlers (`lib/surface/parse.chiral:1295-1303`), so an imported head's shape is installed as a local one's is. One consequence §10 leaves unstated: a row inside a global alias is checked in the alias's own scope and unfolds by evaluation where it is used, so `(def H (type 0) (=> I64 I64))` used under `(0 s Region)` holds no `st s`. That follows the rule, and refusing `mk` typed through `H` is correct, since `H` cannot say `s`. It is a corpus row below.

**3. A bare-annotated closure inside a block: the cost is real and sits at 0 sites.** A lambda takes an annotation inside a body only under `the`, since a `let` binder carries none (`lib/surface/surface.chiral:43`), and 0 arrows are written inside any body today. FIX: §10.1 offered `->` as the spelling, and it serves a pure closure alone. A crossing closure that never reads `s` has no inline spelling in the first build: it leaves unannotated, through a type written outside, or through a row variable bound outside, until `N62`'s crossing entries.

**4. The size line holds.** §10.4 names 14 files: `syntax`, `kernel`, `diag`, `surface`, `loader`, `closconv`, `closconv-driver`, `parse`, `pretty`, `data`, `specialize-singleton`, `mem-region`, `prose-lint` and the gate script. `tools/test/run-tests.sh` registers the phase, and K5's file holds the algebra if the SPEC sets it apart, which makes 16. The stated figures sum to about 480. Rule 5's membrane edits carry no figure (`lib/typing/kernel.chiral:569-572`, `:896-905`, `:960-963`), and with them, the shape tables, and the walker and Core sites at a line each, the total comes to about 550. The corpus's sample roots are outside the file count. A note is added at §10.4.

**5. `N61`'s corpus.** The 15 rows of §10.5 agree with §10.1 to §10.3. FIX: row 6 now says where each form is written. Rows naming `seal` and `ticks` run before `M9` builds, against a test-local def carrying the type `M9`'s Shape C gives `seal` (`docs/arcs/parts/memory-discipline-M9.md:150-154`), as P7 ran against an extern. Rows this audit adds, one for each line of §10.1's table that had none:

| form | verdict |
|---|---|
| `mk` typed `(-> (0 s Region) (Buf s) H)` beside `(def H (type 0) (=> I64 I64))` | refused at the read of `s`, since `H`'s row was written outside `s`'s scope |
| `(-> (0 s Region) (0 s Region) (=> I64 I64))` | the inner row holds both entries |
| a case arm on `(Box Region)`, `Box` as in probe A2, with a bare `=>` written in the arm | refused, `jg-top-misses-region`; with `(row top (st x))` written out it compiles |
| `(=> (row (st s) e) (0 s Region) (0 e Row) (Buf s) I64 Unit)`, `M9`'s `ticks` | accepted, its row holding `st s` and `e`: the row item names the binders to its right |

**6. Nothing blocks the mint.** Findings 1 to 3 are designed in §10, finding 4 is settled, and finding 5's corpus is §9's list with §10.5 and the rows above. The order stands at `docs/arcs/enforcement-arc.md:617`: `E256` lands, `E39` builds, then `N61`'s baseline is recorded. After the fixes, §6's rows match the rescoped set.

### Residue for the SPEC, none of it blocking

- An arrow left with no domain once its row item is read, `(=> (row) I64)`. Parse wants a domain and a codomain today (`lib/surface/parse.chiral:420`, `:423`), and §10.3 states no refusal for that form. The SPEC states it.
- `elab-app` elaborates its arguments before its head (`lib/surface/surface.chiral:183-197`). An argument's expected shape needs the head first, inside §10.4's 50 lines.
- `docs/arcs/enforcement-arc.md:938-942` cites `N25:329` to `:333`, which §7 already reads at `:349` to `:353`.

### Prior art

The pinned systems compute the set where kinds are known. Flix generates its constraints over the kinded tree, `FLIXCGEN:44 "def visitExp(exp0: KindedAst.Expr)"`, and Scala types a closure against its expected type and leaves the sets to be solved, `AUGSCCBASICS:360 "for some as yet uncomputed capture sets"`. This tree elaborates before it types, and that is where the gap of test 1 opens. No pin shows a system computing the set before typing, so the fail-closed reading has no direct precedent. **Queried:** `AUGSCCBASICS`, `AUGSCCPOLY` and `FLIXCGEN` for where a set is computed; the two lines above are the only hits. **Owed research,** none blocking: as §9 and §10.6 carry it.

### For the author

Nothing to rule. The first build refuses two kinds of safe program, and each passes when written another way. A bare `=>` written inside a lambda whose region parameter the compiler can see only by computing a type is refused, and writing the region out, `(row top (st s))`, passes. A closure annotated with a bare `=>` inside a sealed block cannot leave the block even when it never touches the block's memory, and leaving the annotation off passes. Neither form occurs anywhere in `lib/` or `prog/` today.

**Next:** the hand flip above, then `design-to-spec` for `E39`, built after `E256` lands.
