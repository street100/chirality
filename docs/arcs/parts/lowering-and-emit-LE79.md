---
row: lowering-and-emit/LE79
arc: lowering-and-emit
title: every arrow-typed head applies through a dispatcher, which exists at every arity the program applies, held by an empty closure sum when the program builds no closure
kind: law
origin: new
req: 8
status: draft
updated: 2026-11-22
---

# lowering-and-emit/LE79: higher-order application with no closure of that arrow lowers

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

Measured at HEAD `5075377b`, 2026-11-22. No file this design cites under `lib/`
differs from HEAD (`git status --short lib/lowering/` is empty). The compiler is
`bin/chirality-bin`, sha256 prefix `7aa1941e622d7ab1`, the binary the
2026-11-22 inventory ran. Two probes ran, each through
`tools/contain/contain.sh`, one job at a time; both are reproduced in §2. The
scaffold was written by hand: `pack.py --start` moves the roster row's state in
the arc file, which this run does not edit, so the row still reads `open` and
the orchestrating session moves it.

## 1. The obligation

A def whose body applies a parameter of arrow type lowers whether or not the
program builds a closure of that arrow, and whether or not the application
passes more arguments than any closure the program builds takes. Today such an
application reaches `expr-app`'s default arm,
`(_ (er-skip "higher-order application"))`
(`lib/lowering/upper/lower.chiral:336`), and `lower-pool` files the def as
`sk-extern` and drops it (`lib/lowering/compile-back.chiral:273-274`).

It serves requirement 8, *"Every def that loads lowers, or the refusal names
why"* (`docs/arcs/lowering-and-emit-arc.md:245`), under the direction at the end
of the arc: *"Make everything lower properly dont leave it for more enforcement
work"* (`docs/arcs/lowering-and-emit-arc.md:731-735`). A refusal does not answer
it: the form has a meaning below the type check, inventory kind `L`.

## 2. What the tree holds

**The bank.** [[banks/erasure]] shard E is this mechanism: *"every closure is one
word of one program-wide sum"*, `$clo` built by `closconv-driver.chiral` and
dispatched by `$applyn1..M`, *"the key reads the arity alone"*, built as `E256`
on 2026-11-06 (`docs/banks/erasure.md:82`). `E256`'s ledger row is `built`
(`docs/elements/ledger.md:509`). The representation was chosen by
`enforcement/N63`'s design, Shape F, *"one sum, exact arms per arity,
one-at-a-time through `$apply_1`"* (`docs/arcs/parts/enforcement-N63.md:201`,
chosen at `:270`), and a key per arrow type is ruled out under polymorphism
there (`:278`, POLYDEFUNCX:174-175, FD-18). No shard of any bank names the case
where the program holds no closure. The concept is not a phantom: the sum, the
dispatchers and the rewrite are built, and the gap is the condition under which
they are built.

**The site.** `expr-app` (`lib/lowering/upper/lower.chiral:328-336`) spines the
application (`spine`, `:214`) and lowers a `lc-prim` head as a primitive call, a
`lc-global` head as a direct call, and every other head to the skip at `:336`.
After closure conversion a variable head of arrow type never reaches this
function when its application was rewritten to `$applyn<n>`; it reaches `:336`
only when the rewrite left it in place.

**When the rewrite leaves it.** `rw-app-disp`
(`lib/lowering/upper/closconv.chiral:1250-1284`) rewrites a `c-var` head whose
type `ty-of` reads as an arrow, applied at `n` arguments with `n` no greater than
the arrow's domain count, to `(c-global an)` with the head as first argument,
where `an` comes from `(ka-find ka (u-akey n))` (`:1257`). `ka` holds one entry
per arity `1..M` (`u-ents`, `lib/lowering/upper/closconv-driver.chiral:243`),
and `M` is `u-maxar` over the kept families (`:238-239`), *"the largest kept
family arity"* (`docs/elements/specs/E256-closure-dispatch-one-closure-sum-SPEC.md:304`).
A family is kept only if it has a site (`keep-fams`,
`closconv-driver.chiral:97-108`). With no kept family `closconv-sig-x` returns
the Sig untouched (`(nil (ccout s nil dsk))`, `:324`): no `lbl-clo`, no
dispatcher, no rewrite. So the rewrite misses in two ways: `M = 0`, and `n > M`.
`E256`'s SPEC chose the second limit on purpose and owed its row
(`E256` SPEC `:94-95`, `:130`, `:652`); `enforcement/N66` held it, and
`lowering-and-emit/LE83` takes it over by name.

**What collect already gathers.** `cwalk-app-head`
(`closconv.chiral:791-800`) records every variable head of arrow type applied at
no more than its domain count into `ho` through `st-add-ho` (`:636-638`), which
also ensures a memberless family for the key. `CState` carries `ho`
(`:581`) and `closconv-sig-x` binds it and never reads it (`closconv-driver.chiral:320`).
The arity of each such application is not recorded.

**The arrow positions.** `dom->clo` retypes a parameter or return of arrow type
to `lbl-clo` when `ka-find` finds an entry for its domain count
(`closconv-driver.chiral:263-270`); an arrow with more domains than `M` keeps
its arrow type, which the peel lowers to a word (`lib/lowering/compile-front.chiral:101`).

**The dispatcher body.** `u-apply-body` builds `(lbl-applyn n)` as a case on the
closure over the arms `u-arms` selects, with no default at `n = 1` and the
one-at-a-time default through `(lbl-applyn 1)` at `n > 1`
(`closconv.chiral:1459-1463`). With no constructor, `$applyn1` is a case with no
arm and no default.

**How an armless case lowers.** `tail-case` finds the sum's constructors by
`find-data` and folds the arms through `tail-branches`
(`lower.chiral:403-426`); zero arms give `(tt-case src nil none)`. A sum with
no constructor survives the peel: `ctors->n` answers `(some nil)` on an empty
list (`compile-front.chiral:382-389`). Emission of a no-default case with fewer
than three branches is the compare chain with tail `(ti-ret src)`
(`lib/lowering/mach/emit-core.chiral:315-324`, `:527-533`): an armless case
returns its scrutinee. `enforcement/N82`, minted `E371` and specced, makes such
a tail trap (`docs/elements/ledger.md:624`).

**The sum is uninhabited when it has no constructor.** `lbl-clo` is spelled
`#(clo)` (`lib/lowering/label.chiral:12`), a label no source name can spell
(`LE44`, built as `E310`), so only closure conversion constructs one, and with no
site it constructs none. No upper-level trap is available to every program:
`halt` is an effectful extern of `lib/ports/process.port:14`.

**The kernel has no empty case.** Probe v1, a sum with no constructor and a
`case` over it with no arm at a declared result type:

```
(import "prelude/prelude")
(data Void ())
(def absurd (-> Void I64 I64) (lam (v x) (case v)))
(def keep (-> (-> I64 I64) I64) (lam (f) 42))
(def compile-main (-> I64 I64) (lam (n) (- 42 n)))
```

refuses at `load: empty case` (`finish-case`,
`lib/typing/kernel.chiral:1748-1758`, rc 1, peak 9 MB). The dispatchers are
already outside the kernel's reach: their word positions are spelled
`(c-type 0)` (`closconv.chiral:1465-1475`), and the driver installs them
structurally with the re-check named as residue
(`closconv-driver.chiral:14-17`).

**The census.** `records/lowering-and-emit.md` LE-33 (`:304-312`) and its archive
`records/probes/session-5ac3cc62-lowering-inventory.tar.xz`: C6a is 166 direct
records over 14 defs in 32 of 484 program roots (P), 587 over 24 defs in 104 of
498 module roots (M), and the leaf of 92 P and 366 M cascade records. The
archive's `skip-census.prog` reports no family state, so this run built a
variant that adds one line after `skc-pois`:

```
(skc-say (str-cat "FAMS " (str-cat (i64->str (length Family (keep-fams fams pois))) (str-cat " M " (i64->str (u-maxar (keep-fams fams pois) 0))))))
```

built by `bin/chirality compile` (rc 0, peak 606 MB), and ran it over the 34 P
and 104 M roots carrying a `higher-order application` record, in one contained
job (peak 208 MB). Every root's `FAMS` line read, and the split is:

| population | kept families | roots | C6a records | defs |
|---|---|---|---|---|
| P | none (`M = 0`) | 20 | 121 | `any-list`, `c9`, `compile-main`, `dd-skip`, `filter`, `find`, `foldl`, `foldr`, `map-list`, `ms-merge`, `row-lub`, `set-has`, `use` |
| P | `M = 1` or `2`, applied above it | 12 | 45 | `dd-skip`, `foldl`, `foldr`, `ms-merge` at 2 over `M = 1`; `m-fold` at 3 over `M = 2` |
| M | none | 68 | 499 | the P list less `use` and `compile-main`, plus `alist-get`, `alist-put`, `drive`, `maybe-map`, `maybe-then`, `render-with-view` |
| M | `M = 1` or `2`, applied above it | 33 | 85 | `m-fold`, `m-lookup`, `m-insert`, `m-insert-new`, `m-delete` (`lib/prelude/map.chiral` and `set.chiral` alone, `M = 1`), `row-lub` and `render-with-view` at 3 over `M = 2`, and the list four |
| M | `M = 1`, applied at 1 | 3 | 3 | `voc-draw` twice (two `_wip` p1a roots), `compile-main` once (`tools/test/samples/e364/le73-probe.chiral`) |

166 and 587 reconcile with LE-33. The two P roots outside C6a are the ones the
inventory classed apart: `e256_above_max` (`FAMS 1 M 1`, `ground` at 2, C6c) and
`e256_foldl` (`FAMS 2 M 3`, `#(applyn:3)`, C6b). **C6c is the same mechanism as
C6a's second half**, `n > M`, measured on one root.

Read for the three records at `n <= M`: `e364`'s `compile-main` applies
`((the T g) 0)`, a head under an annotation, which `spine` keeps as `lc-ann` and
`rw-app-disp` sends to its `_` arm (`closconv.chiral:1284`); an annotation is
transparent in `expr` (`lower.chiral:305`) and in `tail`, and not in `spine`.
`voc-draw` is `(lam (v) (the (-> I64 I64) (lam (y) (case v ((voc d n) (d y))))))`
(`tools/test/samples/_wip/p1a-31-projector-eta.chiral:6`), a lambda chain under
an annotation, which population P records as C5, `LE81`'s cause.

The cascade records whose leaf is C6a, resolved with the archive's own leaf
walk over its outputs: P 92, all under `dd-skip` (24), `ms-merge` (48) and
`set-has` (20), naming `list-dedup-adj`, `ms-sort-n`, `list-sort` (24 each),
`set-union`, `set-sub`, `row-le`, `row-eq` (5 each). M 366: `ms-merge` 148,
`render-with-view` 113 (the scriba command loop, one root), `dd-skip` 74,
`set-has` 24, `voc-draw` 2, and one each under `alist-get`, `drive`, `m-insert`,
`m-insert-new`, `m-lookup`.

**Gates that pin today's limit.** Phase 57 row R18 holds `e256_above_max`
refused, *"`<- ground: extern does not lower: higher-order application`"*,
reason *"dispatchers stop at the largest kept family arity"*
(`prog/gate-closure-dispatch.chiral:192-193`, dispatched by
`tools/test/closure-dispatch.sh:100`); mutant M9's pinned red set names R18
(`prog/gate-closure-dispatch.chiral:373`). R16 holds `e256_dispatch_args`, C6b.

**The ledger rung.** `E256` built; `E371` design (specced); `E327` (`LE62`,
`ty-of` over more positions) design (`docs/elements/ledger.md:509`, `:624`,
`:580`).

### Prior art

- **MLton**, pinned under FD-144 (`records/findings.md:4669`, MLTONCC at
  `5fe94339`). A lambda set gets a fresh datatype whose constructors are the
  set's lambdas, MLTONCC:509 "val tycon = Tycon.newString "lambdas"",
  MLTONCC:512 "(Lambdas.toList ls, fn l =>", and `apply` is a case over those
  constructors, MLTONCC:685 "in Dexp.casee", MLTONCC:688 "default = NONE,".
  Nothing in `lambdasInfo` or `apply` (MLTONCC:499-535, :676-690) treats an
  empty set apart, so a variable no lambda reaches gets a datatype with no
  constructor and an application that is a case with no arm and no default.
  This is the empty dispatcher, read off the pin in this run.
- **OCaml**, pinned under FD-149 (`records/findings.md:4984`, OCAMLCMMH at
  `9eda70ef`). The `caml_applyN` set is the arities the program's application
  sites use, folded from each unit's record, OCAMLCMMH:2034 "List.fold_right
  Int.Set.add ui.ui_apply_fun apply,", plus two always present,
  OCAMLCMMH:2026 "let default_apply = Int.Set.add 2 (Int.Set.add 3
  Int.Set.empty)". The call names the dispatcher by the site's argument count,
  OCAMLCMMH:1637 "Cconst_symbol(apply_function_sym arity, dbg) :: args @
  [clos]". Which closures exist does not enter it. That is this design's rule
  for `M`.
- **Reynolds and the typed route**, FD-18 (`records/findings.md:182`): one
  clause per abstraction, and type preservation holds when every clause
  typechecks at the dispatcher's type. With no abstraction the clause set is
  empty and the condition holds vacuously.
- **Queries run**: `records/findings.md` for `empty`, `unreachable`, `no
  lambda` inside FD-18, FD-144 and FD-149: no row states the empty-set case.
  The MLton reading above rests on FD-144's pin with lines; an FD row recording
  it is owed to the next `research` run, and no conclusion here rests on an
  unpinned source.

## 3. The delta

Subtracting §2, three pieces are missing, all inside closure conversion and one
line of lowering:

1. **`M` reads the applications.** `M` is the largest kept family arity
   (`closconv-driver.chiral:238-239`). The arity at which a variable head is
   applied is never recorded (`closconv.chiral:791-800` keeps the head's type
   alone). 130 records (45 P, 85 M) and `e256_above_max`'s one are this piece.
2. **Synthesis runs with no family.** `closconv-sig-x`'s `nil` arm returns the
   Sig untouched (`closconv-driver.chiral:324`). 620 records (121 P, 499 M) are
   this piece. Everything synthesis needs for an empty sum already answers on
   empty input: `u-ctors`, `u-cof` and `u-arms` fold to `nil`, `ctors->n` keeps a
   sum with no constructor, and `tail-case` lowers an armless case.
3. **An annotated head is stripped before dispatch.** `spine`
   (`lower.chiral:214`) and `app-head` (`closconv.chiral:379-380`) stop at an
   annotation. One record (`e364`).

Not in the delta: C6b (`LE83`, an arm reading a dispatcher argument, which
`ty-of` gives no type, `u-tl` at `closconv.chiral:1385-1388`); `voc-draw`
(`LE81`); a head whose type `ty-of` cannot read (`LE62`, `E327`).

## 4. The shapes

### Shape A: dispatchers at every applied arity, over a sum that may be empty

`M` becomes the larger of the largest kept family arity and the largest arity at
which `cwalk-app-head` sees an arrow-typed head applied; collect records that
arity beside `ho`. `closconv-sig-x` synthesizes whenever `M >= 1`, kept families
or none: one `lbl-clo` holding the sites' constructors, possibly none,
`$applyn1..M`, and the rewrite over every def. An annotated head is stripped in
`rw-app-disp` and in `spine`, its annotation's type read as the head's where
`ty-of` reads none.

- **Costs.** About 30 lines under `lib/` (§6). A program that applies an arrow
  and builds no closure now carries an empty sum, `M` dispatchers and a rewrite
  pass it skipped before; a program whose applications all sit at or under its
  family arity is unchanged, since its `M` does not move. Phase 57's R18
  re-pinned from a refusal to its value.
- **Forbids.** Nothing a program can write. The armless `$applyn1` returns its
  scrutinee if reached, and it is reached only through a compiler fault, since
  no value of an empty `lbl-clo` exists (§2); `E371` makes that path trap.
- **Precedent.** MLton's empty lambda set and OCaml's application-keyed
  `caml_applyN` set (§2), together.

**Sub-decision A1, which arity sets `M`.** (a) the arity applied, `n`; (b) the
domain count of the applied head's type, which `ho` already holds. (b) needs no
new field and raises `M` in programs with no skip today wherever an arrow is
applied below its domain count, moving their bytes and retyping more arrow
parameters to `lbl-clo`. (a) moves no byte where no application sits above
today's `M`. An arrow parameter with more domains than `M` under (a) keeps its
word lowering, and nothing inhabits it: a closure of remaining arity `k` comes
from a site of arity at least `k`, whose family puts `M` at or above `k`. §5
takes (a).

### Shape B: a dispatcher per arrow type in use

Reynolds's route one: each arrow type an application uses gets its own sum and
dispatcher, empty where no lambda of that type exists.

- **Costs.** A second dispatch key beside `E256`'s.
- **Forbids.** Sharing one closure across arrow types that agree in arity. A key
  per type is what `N63` replaced: under it a closure reaching another family
  ran the wrong function (PRB-124, `docs/banks/erasure.md:82`), and route one is
  ruled out under polymorphism (`docs/arcs/parts/enforcement-N63.md:278`). It
  contradicts a settled representation.

### Shape C: lower the application in a closure-free program as unreachable

At `lower.chiral:336`, an arrow-typed head in a program with no closure lowers
to a trap and the def keeps its label; no dispatcher is built.

- **Costs.** A trap form at the upper level that every program has, which the
  tree lacks (`halt` is an effectful extern, `process.port:14`), and a second
  lowering of one form chosen by the program's content.
- **Forbids.** Nothing written, and answers only half: the 130 records at
  `n > M` sit in programs that build closures, where the application is live
  and a trap would be a wrong program.

### Shape D: closures as code pointers

OCaml's and GHC's representation: a closure holds its code pointer and `apply`
is an indirect call, so no dispatcher depends on any site.

- **Costs.** Replaces `E256`'s sum; an indirect call at the lower level and in
  the `Mach` seam.
- **Forbids.** The closed sum `N63` chose; `N63` measured GHC's shape E and set
  it aside for F (`docs/arcs/parts/enforcement-N63.md:270`). Out of this row's
  reach.

### Shape E: lower only what is reached

A reachability prune (`LE30`) or specialisation at call sites (Futhark, FD-149
§5) drops the 620 zero-family records, every one of which sits in a def no
entry reaches.

- **Forbids.** A def that loads and lowers in a module checked as its own root,
  and the 130 live records at `n > M`. Requirement 8 asks every loaded def to
  lower; `LE30` is speed and stays independent.

## 5. The call

**Shape A, with A1 (a).** It is `E256`'s own representation with its two
admission limits lifted, needs no new form, and moves no byte in a program that
lowers whole today. B and D contradict the representation `N63` settled; C
answers half and needs a trap the tree lacks; E drops what requirement 8 asks to
lower.

| # | decision | disposition | basis |
|---|---|---|---|
| 1 | the representation | RESOLVED: `E256`'s one sum and per-arity dispatchers | `docs/arcs/parts/enforcement-N63.md:270`, `:278`; `docs/banks/erasure.md:82` |
| 2 | what sets `M` | RESOLVED: the larger of the kept family arity and the largest applied arity (A1 (a)) | `E256` SPEC `:652` names *"dispatchers up to the largest applied arity"* as the owed route; OCAMLCMMH:2034; §4 A1's inhabitation argument |
| 3 | synthesis with no family | RESOLVED: synthesize an empty `lbl-clo` whenever `M >= 1` | MLTONCC:509-512, :685-688; FD-18's clause condition; §2's uninhabitation of `#(clo)` |
| 4 | the armless dispatcher's tail | RESOLVED: lowered as today's no-default case; a fault reaching it traps once `E371` is built, cited and not waited on | `emit-core.chiral:527-533`; `docs/elements/ledger.md:624` |
| 5 | an annotated head | RESOLVED: stripped before dispatch, the annotation's type read where `ty-of` has none | `lower.chiral:305` (an annotation lowers to its term) |
| 6 | the kernel's refusal of an empty case | DEFERRED: the dispatchers are installed outside the kernel today; a later re-check of closure conversion's output admits a case over a sum with no constructor at a stated type, or the empty sum is that re-check's named case | `kernel.chiral:1748-1758`, probe v1; `closconv-driver.chiral:14-17` |
| 7 | C6c, held by `LE83` | RESOLVED: cleared here; `LE83` keeps C6b | §2's census, `e256_above_max` at `FAMS 1 M 1`; same mechanism |

No NEEDS-AUTHOR.

### Order against the siblings

- **`E256`** is built; this row extends it. Nothing waits.
- **`LE83`** (C6b, C6c): C6c clears here, so `LE83`'s design starts from this
  row's `M` and covers C6b alone. Design `LE79` first. The builds share
  `closconv.chiral` and `lower.chiral` and land one at a time.
- **`LE81`** (C5, C9): no logical dependency. `LE81`'s arity adaptation can admit
  sites that change the family arities; decision 2's `M` reads both sources, so
  either order holds. Shared files, serial builds. `voc-draw`'s two M records
  are read again on `LE81`'s binary.
- **`E367`'s ratchet.** Its §6 orders ledger 1 before the first lowering row
  that makes a skipped def lower, and *"No lowering row waits on either
  ledger"* (`docs/elements/specs/E367-lowerings-refusal-profile-SPEC.md:511`,
  `:516`). This row's commit removes the ledger 1 entries of every record §6's
  gate clears. The ledger 2 entry at `lower.chiral:336` stays, since C6b and
  untyped heads still reach it: it is this row's in `E367`'s owner map until
  `LE79`, `LE83` and `E327` are all built, when the arm reaches no well-typed
  head and passes to `LE87` as an internal error.

### Which records clear

- **Direct:** P 166 of 166; M 585 of 587: 584 at `M = 0` or `n > M`, and
  `e364`'s `compile-main` by decision 5. `voc-draw`'s two stay (`LE81`). Plus
  C6c's one record (`ground`).
- **Cascades:** P 92 of 92; M 364 of 366, the two under `voc-draw` staying. A
  cascade clears when its leaf lowers unless a second cause sits behind it in
  its own body, which the census cannot see: the census records one skip per
  def. §6's gate re-runs the census to read what is left.

## Position sweep

Not an exposed position. The change builds no value from input, indexes
nothing, and crosses nothing: it adds a closed case over a sum only the
compiler constructs, under a label no program spells. [[banks/attack-position]]
holds no shard for it.

## 6. The mint packet

- **Elements:** one. `M`'s source, synthesis with no family and the stripped
  annotation are one admission rule over one rewrite: each change alone leaves
  the other halves' records skipped, and decision 2's inhabitation argument
  holds only with decision 3 beside it.
- **Band:** `UNASSIGNED`. The arc holds no reserved block
  (`docs/arcs/lowering-and-emit-arc.md` header, "reserved element block:
  **none**").
- **Catalog row:**
  `| E<NN> | **Every arrow-typed head applies through a dispatcher**: closure conversion's M is the larger of the largest kept family arity and the largest arity at which collect sees an arrow-typed head applied, and closconv-sig-x synthesizes the closure sum and $applyn1..M whenever M >= 1, with no kept family the sum holding no constructor and $applyn1 a case with no arm; an annotated head is stripped before dispatch; so a def applying an arrow parameter lowers in a program that builds no closure of it and at an arity above every closure's | law | MLton's closure conversion, a lambda set's datatype and apply case built over the set, empty for an empty set (MLTONCC:509-512, :685-688, FD-144); OCaml's caml_applyN set keyed by the arities application sites use (OCAMLCMMH:2026-2042, FD-149) | IMPL | E256's representation with its two admission limits lifted (E256 SPEC :652); requirement 8: a def that loads lowers. Designed by lowering-and-emit/LE79 | SH |`
- **Ledger row:**
  `| E<NN> | closconv | design | Every arrow-typed head applies through a dispatcher: M from applied arities as well as family arities, synthesis with no kept family over an empty lbl-clo, the annotated head stripped. Check: a closure-free fixture importing prelude/list and prelude/map whose judge reads lower-defs' skip list and finds no skip on foldl, foldr, map-list, filter, find, any-list, dd-skip, ms-merge, list-sort or m-lookup; lib/prelude/map.chiral as its own root with no skip; e256_above_max (Phase 57 R18) re-pinned from refused to exit 4; tools/test/samples/e364/le73-probe.chiral as its own root with no skip; mutant MA (M from families alone) reddens R18 and the m-lookup row, MB (no synthesis without a family) reddens the closure-free rows and leaves R18 green, MC (no annotation strip) reddens the e364 row; Phase 57's other rows and mutant pins re-measured; the skip census re-run, C6a at 0 in P and at voc-draw's 2 in M; the BUILD RULE at C1 == C2 if compiler.prog's M is unchanged, else C2 == C3. Waits on nothing. | lowering-and-emit/LE79 | SH |`
- **Size:** about 30 lines under `lib/` in three files. `closconv.chiral`: the
  applied arity recorded beside `ho` (a field on `CState` or `st-add-ho` taking
  `n`, with its constructor sites, about 10 lines) and an annotation arm in
  `rw-app-disp` (about 6). `closconv-driver.chiral`: `closconv-sig-x`'s `nil` arm
  synthesizing when the applied arity is at least 1 and `u-maxar` seeded with it
  (about 10). `lower.chiral`: `spine` stripping an annotated head (about 3).
  Basis: the functions named in §2, read in full; synthesis's folds need no
  change on empty input. A judge extension of about 60 lines to
  `prog/gate-closure-dispatch.chiral` and three fixtures.
- **Blocking condition:** none.
- **Related:** [[arcs/parts/enforcement-N63]], [[arcs/parts/lowering-and-emit-LE57]],
  [[arcs/parts/lowering-and-emit-LE70]], [[banks/erasure]].
- **Residue for the orchestrating session.** The roster row's state moves
  `open` to `designed` by hand. `LE83`'s row text takes C6c over by name today;
  under decision 7 it narrows to C6b. `E367`'s §6 owner list names
  `e256_above_max` under `:336` with *"no lowering row"* (`:487-489`); this row
  is now it. The FD row recording MLton's empty lambda set is owed to a
  `research` run.
