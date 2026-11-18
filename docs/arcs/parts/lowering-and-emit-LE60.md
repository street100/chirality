---
row: lowering-and-emit/LE60
arc: lowering-and-emit
title: the lowering erases every position the kernel erases, at every head that lowers and at every q=0 constructor field
kind: law
origin: new
req: 8
status: draft
updated: 2026-11-18
---

# lowering-and-emit/LE60: the lowering erases every position the kernel erases, at every head that lowers and at every q=0 constructor field

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** wherever the kernel scales an argument or a field by quantity
  `q0`, the lowered code computes nothing there and names no global there. The
  kernel scales an argument by its domain's quantity at any head
  (`lib/typing/kernel.chiral:1212`, `(uadd fu (uscale q au))`) and a
  constructor argument by its field's quantity (`:1438-1441`). The lowering
  holds the first rule at a global or primitive head only and the second
  nowhere, so a `q0` grade is a statement about the source and false of the
  emitted code.
- **Serves:** requirement 8 of [[arcs/lowering-and-emit-arc]], "Every def that
  loads lowers, or the refusal names why", through its second site, the
  callback held in a local and applied at a type (`LE35`, folded here), and
  through the miscompile that is the requirement's failure taken further: a
  def that loads lowers to code that computes an argument the program never
  reads, and when that argument loops, the program loops.
- **Goal:** [[goals/enforcement]], condition 2, which takes requirement 8 by the
  author's addition at `records/author-calls.md:708`.
- **Consumers it unblocks:** `emitted-speed/X12`, whose re-audit is BLOCKED on
  exactly this (`docs/arcs/parts/emitted-speed-X12.md` §8, FLAG 1);
  `emitted-speed/X15`; `enforcement/N84`, another lane's row, cited only
  (`docs/arcs/enforcement-arc.md:1691`).
- **The author's rule over it:** erasure is a translation, so the widened
  requirement 7 covers it (`records/author-calls.md:556`), and every pass keeps
  the program checkable at its grades and quantities
  (`records/author-calls.md:760`). §5 question 7 carries both.

## 2. What the tree holds

Measured 2026-11-18 at `887ce564`, `bin/chirality-bin` sha256 prefix
`5c559476497caa011f07296f`. Every compile and every run below went through
`tools/contain/contain.sh -m 1024 -t 900`, one at a time. Probes, the
prototype and its mutants are in the session scratchpad under
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/le60/`
(`p/` the probes, `tree/` the prototype library, `proto.diff` its diff against
`887ce564`, `m2/` and `m3/` the mutants); `x12rr/` beside it holds X12's.

- **Bank:** [[banks/erasure]] refracts erasure into nine shards. Three touch this
  row. Shard A, quantity erasure, reads "a `q=0` binder has no runtime
  presence" as built (`docs/banks/erasure.md:78`); X12's probes give a `q=0`
  argument and field runtime presence, and this row is where shard A becomes
  true of the emitted code. Shard D, the type-kinded capture drop
  (`field-erased?`, `lib/lowering/upper/closconv.chiral:692`), already erases a
  closure's captures and stored arguments at `q0`. Shard G, kept-versus-erased
  domains at the peel (`ty-erased`, `lib/lowering/compile-front.chiral:205-210`),
  is the half that holds at a global head.

### The erasure sites, one per position the kernel scales

| position the kernel scales by `q` | where the lowering erases it | holds today |
|---|---|---|
| an argument at a global's `q0` domain | `build-emap` (`compile-front.chiral:211-214`), read at the application's head (`:160-161`) and dropped by `tnc-keep` (`:175-182`) | yes, `x12rr/f1` exits 7 |
| an argument at a primitive's `q0` domain | `build-pmap` (`:218-222`), joined to the same map at `bridge-sig` (`:486`) | yes |
| a `q0` `let` value | `lc-let` at `q = 0` binds an `i-const 0` and lowers no value (`lib/lowering/upper/lower.chiral:309-310`, `:394-395`) | yes, `x12rr/f3` exits 7 |
| a closure's `q0` capture, a partial application's `q0` stored argument | `site-fields->term` and `u-stfields` drop it from the `$clo` constructor (`lib/lowering/upper/closconv-driver.chiral:160-169`, `:227-231`); `drop-erased-args` drops it at the capture site (`closconv.chiral:1179-1189`) | yes |
| an argument at a `q0` domain of a local head | nothing. `rw-app-disp` rewrites `(k a b)` to `($applyn2 k a b)` (`closconv.chiral:1250-1259`); every dispatcher domain is quantity 2 (`mk-pi`, `:1092-1098`, writes `c-pi 2` whatever `u-apply-ty` passes at `:1475`), so the peel's map holds no erased position for `$applyn<n>` and `tnc-keep` keeps every argument | **no** |
| a `q0` constructor field | nothing. `term->ncore`'s `t-con` arm converts every argument (`compile-front.chiral:169`) and `field-tys->n` lowers every field's type (`:374-380`) | **no** |

### Probes, shipped binary against the prototype of §5

`g` calls `h`, which loops, so a program that computes `g n` at run time times
out under `timeout 5` (124) and one that does not exits 7. Each `…c` control
replaces `(g n)` by a literal. The kernel accepts every probe.

| probe | `(g n)` sits | shipped | prototype |
|---|---|---|---|
| `f2` | at `k`'s `q0` domain, `k` a parameter holding `k0`'s closure | 124 | 7 |
| `f6` | the same, `k` holding a lambda's closure | 124 | 7 |
| `f12` | the same as a partial application, `(let (pk (k (g z))) (pk w))`, through `$applyn1` | 124 | 7 |
| `f4` | in `(box (0 a I64) (b I64))`'s `q0` field | 124 | 7 |
| `f9` | in `(p (0 a I64))`, the only field of a constructor beside a nullary `q` | 124 | 7 |
| `f10` | in a `q0` field whose case binder is passed to `k0`'s `q0` domain | 124 | 7 |
| `f13` | in the first of three fields, the case returning the second | 124 | 7 |
| `g32` | GAP-32's case: `(cb I64 4)`, `cb : (-> (0 a (type 0)) (-> a a))`, given the global `idp` | refused, `call target not lowered: go` | exits 4 |
| `g32l` | the same, given an inline `(lam (a x) x)` | refused, the same | exits 4 |
| `f2c`, `f6c`, `f12c`, `f4c`, `f9c`, `f13c` | controls | 7 | 7 |

Four probes refuse with a named cause on both compilers and stay out of this
row: `f8`, a lambda-headed redex `((the (-> (0 y I64) I64 I64) (lam (y m) m)) (g n) 7)`,
and its control `f8c`, both `higher-order application` (`lower.chiral:336`);
`f11`, a `let`-bound global used as a value, `reference stays upper: k0`; and
`tw`, a type argument at a quantity-ω domain of a local head, `call target not
lowered: go`. X12 §8 labels `f6` "a lambda head". Its head is the local `k`, the
same rewrite as `f2`, with a lambda's closure flowing in; a lambda in head
position lowers nowhere, as `f8` shows.

### The kernel's quantity facts the design rests on

- Conversion and subtyping of two `Pi` types require equal quantities at every
  domain: `(qeq q q2)` in `conv-struct` (`kernel.chiral:813`) and in `subtype`
  (`:1002`). So every closure that reaches a call site of a local `k` was
  checked at `k`'s own quantities; no closure whose function reads position
  `i` can flow to a site whose type marks `i` erased.
- A case binder is bound at its field's quantity and audited by `qfits`
  (`kernel.chiral:1483-1513`), so a `q0` field's binder is read only at erased
  positions.
- A field of quantity other than 1 may not hold a linear value
  (`ctor-field-types`, `kernel.chiral:1349-1357`), so no `q0` field is linear.

### What the lowering already does with an erased binder

- An erased parameter gets a placeholder register defined by `i-const 0` at
  `tt-word` (`build-binders`, `lower.chiral:454-467`), and the comment at
  `:439-453` gives the reason a placeholder must be defined: `outline` passes
  the whole binder environment to the outlined call (EN-14).
- `tal-ty=?`'s first arm makes `tt-word` match any one-word type
  (`lib/lowering/tal/check.chiral:68`), so a literal word at a dispatcher's
  `nt-word` domain (`u-globs` states each dispatcher's parameters as words, `closconv-driver.chiral:244-249`) checks.
- A dispatcher's arm already reads nothing at an erased domain: `u-args`
  addresses an erased stored argument to the closure binder, and a supplied
  one reaches the callee, where the global head's map drops it
  (`u-args`, `closconv.chiral:1399-1407`). An arm that runs a lambda site's
  body substitutes the supplied word for the lambda's binder, which the kernel
  lets the body read only at erased positions, and an arm that stores a
  partial application drops an erased supplied argument from the new `$clo`
  (`u-arm`, `:1430-1440`; `u-avars`, `:1418-1421`).

### The constructor transport

`NDCtor` is `(ndctor cn ftys)` (`lib/lowering/lowspec.chiral:69`), `DCtor` is
`(dctor cn ftys)` (`lib/lowering/tal/ssa.chiral:52`), one built from the other
at `lib/lowering/compile-back.chiral:74-77`. A case arm is matched by name
inside the data type its scrutinee's type names (`find-data`, then
`l-find-ctor`, `lower.chiral:168-170`, used by `tail-branches` at `:416-426`),
and `tail-branches` binds one fresh register per arm variable and passes every
one to `branch` (`:420-426`). A Term-level case carries no data type (`LE42`,
open), so the lowering is the first place a case arm is resolved through its
own type. Patterns and constructions, counted: `dctor` 1 construction and 8
patterns in `lib/` beside its declaration, 21 constructions on 15 lines in
`prog/e265-transparent.prog`, 4 in
`tools/test/tal-check.sh`; `ndctor` 1 construction and 1 pattern in `lib/`, 7
in `prog/e186-capture-fields.prog`, 1 each in `prog/e256-closure-dispatch.prog`,
`prog/e258-seal-probe.prog` and `tools/test/samples/e284/op-probe.prog`.
`enforcement/N84` names `DCtor` field grades among the carriers it owes
(`docs/arcs/enforcement-arc.md:1691`).

### `q0` fields in the tree

A census over every `.chiral`, `.prog` and `.port` file in `lib/`, `prog/` and
`tools/` finds four `q0` constructor fields: `prog/scriba/samples/render-fixture.chiral:4`
and `tools/test/samples/e39/c22_bare_refused.prog`, `c22_written.prog:5` and
`c26_escape.prog`. None is in `lib/` and none in a port, so no type the compiler
or a hand-written TAL routine builds has one. `c22_written` is the only one a
phase compiles (`tools/test/samples/e39/corpus.tsv:35`, ELF sha256 prefix
`a534b1ae`); compiled by the prototype its ELF is byte-identical, 70,008 B,
exit 0.

### The compiler under the prototype

The prototype changes 79 lines across eight library files. Regenerated from
`887ce564` with the prototype, the blob compiled by the shipped binary gives
`F1`, 2,093,432 B against 2,089,336 B; `F1` compiling the same blob gives `F2`
equal to `F1`, so the build converges at `C1 == C2`. `F1` compiling
`887ce564`'s own blob gives a binary byte-identical to `bin/chirality-bin`. The
shipped binary was at its fixed point on that blob before the change (`B0`
equal to `bin/chirality-bin`). Peak 651 MB. **No self-compile byte moves**: the
compiler holds no local head called at a `q0` domain and no `q0` field. The
dispatch-site half alone, built first, measured the same (`A1 == A2`, and `A1`
on HEAD's blob equal to the shipped binary).

### The case binder's type, on `E322`'s shape

Measured 2026-11-18 at `d68e5c20`, after §7. `lib/` is unchanged from `887ce564`
(`git diff 887ce564..d68e5c20 -- lib` is empty) and `bin/chirality-bin` carries
the same sha256 prefix. Every compile and run went through `tools/contain/contain.sh
-m 1024 -t 900`, one at a time. Probes and the prototype are in the session
scratchpad under `le60b/`.

L1 reads closconv's `ty-of` (`closconv.chiral:490-499`), and for a case binder
that is `arm-ctx` (`:884-888`), which §7's finding convicted. `E322`, minted
from `lowering-and-emit/LE42` (`docs/elements/ledger.md:575`, design
`docs/arcs/parts/lowering-and-emit-LE42.md`, audited PASS), replaces it: the
case's type is the one loaded type declaring every arm's name at the arm's
binder count, the scrutinee's declared head data name breaking a tie, and an
arm with no single type binds exactly its own binders, each untyped. `G1` is
§5's prototype with `E322`'s shape written into `closconv.chiral` and
`closconv-driver.chiral` (each constructor entry tagged with its data name, the
type chosen at both `c-case` sites).

| probe | what it holds | shipped | `F1`, LE60 alone | `G1`, LE60 on `E322` |
|---|---|---|---|---|
| `s1` | §7's: `ports/ports` then `runtime/proc`; inside `((sp-ok a b) …)`, `kw` beside `kz : (-> (0 y I64) I64 I64)` | 7 | 0 | 7 |
| `s1c` | `s1` without `runtime/proc` | 7 | 7 | 7 |
| `t3` | `LE42`'s: a program `Sh` declares `sp-ok`/2 and `sp-err`/1 at `SockPairR`'s counts; two survivors, the scrutinee a primitive's application, so `a` and `b` stay untyped and `kw` keeps its own type | 7 | 7 | 7 |
| `c4` | §7's closure in a data field, applied at its `q0` domain | 124 | 7 | 7 |
| `f14` | §7's erased middle field | 124 | 7 | 7 |
| `q4` | `A` declares `(mk (y I64) (f (-> (0 z I64) I64 I64)))`, `B` after it `(mk (0 x I64) (f (-> I64 I64 I64)))`; a case on a `B` parameter applies `f` to 7 and 2, the `q0` field built from `(g n)` | 124 | 7 | 7 |
| `q4n` | `q4` with the scrutinee `(case unit (unit b))` | 124 | 7 | refused, `higher-order application` |
| `q3b` | the two field lists swapped between `A` and `B`; a case on `B` applies its `q0`-domain `f` to `(g n)` | 124 | 7 | 7 |

`LE42`'s rows on `G1`: `s2` and `s5` exit 7 (refused on the shipped binary and
on `F1`), `s4`, `s4l`, `s6`, `s6n` and `t2` exit 7, and `s8` and `s9` are
refused, the cost `LE42` §4 B names and `LE62` owns. The rest of §2's probes give
on `G1` what they give on `F1`.

`q4` is the interaction of the two changes. `E322` reads the declared field
list in closconv, above the peel, so its count holds `B`'s `q0` field and both
types survive at two; the parameter's type breaks the tie. The peel then drops
`x` from `B`'s cell, and `tail-branches` finds `B` through the scrutinee
register's own `tt-data` and binds `x` to a placeholder. Neither change reads
what the other writes.

The lowering resolves a case a second way, by name: a scrutinee typed `tt-word`
takes the first loaded type declaring its first arm's constructor (`case-sty`
and `ctor-data`, `lib/lowering/upper/lower.chiral:171-191`), and under F1 that
type's erased positions decide which registers are placeholders. The list
answers the most recently loaded type, and the loader refuses a source
construction of any other type's constructor of that name (`jg-ctor-other-data`,
`lib/typing/diag.chiral:469`), so every source-built value is resolved to its
own type. `w2`, `w4`, `w6` and `w7` pass a value of either declaration order
through `Maybe` or a generic unwrap, one of the two types holding a `q0` field,
and exit 7 on all three compilers. A value of a shadowed type comes only from a
port, and `w8`, `SockPairR` through `Maybe`, is refused at load, `linear field
val` (`diag.chiral:466`). The name lookup is PRB-188's lowering half, which
`E294` closes.

`G1`, 2,101,624 B, was built by the shipped binary from the combined library's
blob, peak 649 MB. `G1` compiling that blob gives `G2` equal to `G1`, and `G1`
compiling HEAD's blob gives a binary byte-identical to `bin/chirality-bin`,
2,089,336 B, peak 646 MB. The compiler holds no shared constructor name
(`LE42` §2), and no self-compile byte moves.

**Ledger rung.** Shard A is IMPLEMENTED in the kernel; at the lowering it is
IMPLEMENTED at a global and primitive head and at a `let`, and absent at a local
head and at a field.

**Prior art.** `records/findings.md` `FD-64` (`:2037`): Idris 2's quantity 0,
Agda, Rocq, F* and Dependent Haskell each keep data their erasure discipline
marks irrelevant out of run-time code, and none was found lifting it there.
Lean 4 counts only run-time relevant fields, as `docs/arcs/parts/emitted-speed-X1.md:305`
records. Unpinned and owed to a `research` run if a later stage leans on it:
how Idris 2's compiled form treats an erased argument at an application whose
head is an unknown function, and whether it keeps a placeholder there. This
design leans on neither; its soundness rests on the kernel's `qeq` above.

## 3. The delta

Two sites, one law.

1. **The dispatch site.** At the rewrite of a local head's application to
   `$applyn<n>`, the arguments at the head's `q0` domains are still computed.
   The head's type is in hand at that rewrite (`ty-of`, `closconv.chiral:1254`)
   and is gone after it: the peel sees a global `$applyn<n>` whose domains are
   all quantity 2. Measured by `f2`, `f6`, `f12`, `g32`, `g32l`.
2. **The field.** A `q0` field is a word in its cell, its argument is computed
   at construction, and a case binds it. Removing it changes the cell, so every
   case reading the type binds one register fewer from the cell and must still
   give the erased binder a defined register. Measured by `f4`, `f9`, `f10`,
   `f13`.
3. **The diagnostic mirror.** `ncore-blame` (`compile-front.chiral:313-344`, read by `peel-why` at `:345`)
   restates `term->ncore` to explain a refusal; it changes with the `t-con` arm.
4. **The case binder's type, a dependency.** L1 is sound only where `ty-of`
   answers the type the kernel checked, and at a case binder it answers
   `arm-ctx`'s (§7). That site is `E322`'s, and this row waits on it: `s1`
   exits 0 on `F1` and 7 on `G1` (§2, the case binder's type).

Out of the delta: a lambda-headed redex lowers nowhere (`f8`); a type argument
at a quantity-ω domain is charged by the kernel and refuses with its name
(`tw`); a head past the syntactic `Pi` chain is an over-application, refused at
`lower.chiral:321` or `:336`.

**Verdict:** a real delta, two sites.

## 4. The shapes

### The dispatch site

#### Shape L1: a literal at each erased argument, at the rewrite
- **Form:** in `rw-app-disp`'s local-head arm, each argument at a `q0` domain of
  `hty` becomes `(c-lit-i 0)` before the spine is built; the dispatcher, its
  arms and its key are untouched. A walk over `hty`'s `c-pi` chain beside the
  arguments, five lines.
- **Costs:** one register load of 0 per erased argument per call. The
  dispatcher keeps the position as a parameter.
- **Forbids:** nothing a program can write. A placeholder word is what the tree
  already gives an erased parameter (`build-binders`) and an erased `let`
  binder (`lc-let`).

#### Shape L2: dispatchers keyed by arity and erased mask
- **Form:** `$applyn<n>` splits per pattern of `q0` domains, each written with
  `q0` at its erased positions, so the peel's existing map reads the dispatcher's
  own type and `tnc-keep` drops the argument; the dispatcher takes fewer
  parameters.
- **Costs:** `E256`'s one sum and one dispatcher per arity
  ([[banks/erasure]] shard E) become one per arity and mask; `u-onebyone`'s
  chain through `$applyn1` (`closconv.chiral:1459`), `u-args`' addressing and
  `u-globs`' stated parameters each take the mask; `E256`'s gate re-records. Saves a load of 0.
- **Forbids:** a closure of one mask at a site of another, which the kernel's
  `qeq` already forbids.

#### Shape L3: a typing context in the peel
- **Form:** `term->ncore` carries each local's type, so at `($applyn<n> k …)` it
  reads `k`'s `Pi` and drops the erased arguments itself.
- **Costs:** the peel re-derives types the kernel inferred. A def's parameters
  have their types in its signature; a `let` binder and a case binder have
  none in the Term, so the context is partial.
- **Forbids:** nothing, and fails open: a local whose type the context lacks
  keeps its argument, the miscompile this row closes. In `closconv` the same gap
  (an inner lambda's binder enters `ctx` as `none`, `closconv.chiral:1234`)
  leaves the application unrewritten and lowering refuses it.

### The field

#### Shape F1: the field leaves the cell; the arm binds a placeholder
- **Form:** `field-tys->n` lowers only fields of non-zero quantity; `NDCtor` and
  `DCtor` gain the declared quantity of every field, `(qs (List I64))`, beside
  `ftys` over the kept fields; the peel's `t-con` arm drops each argument at a
  `q0` field, read from a map keyed by data type and constructor built from the
  same declarations (a `t-con` names its data type, and the loader refuses a
  second data type of one name, `lib/module/loader.chiral:746`, `:768`);
  `tail-branches` binds the kept registers to the branch and defines each
  erased binder's register by `i-const 0` at `tt-word` ahead of the arm's body,
  `build-binders`' form.
- **Costs:** one field on two transports, every pattern and construction listed
  in §2 (11 in `lib/`, 35 on 29 lines in `prog/` and `tools/`). A constructor whose fields
  are all `q0` becomes nullary, and a type whose constructors all become
  nullary becomes immediate (`all-nullary`, `lib/lowering/tal/erase.chiral:81-83`),
  so its cases take the unboxed paths; `f9` exits 7 that way.
- **Forbids:** a hand-written builder writing a `q0` field: a cell holds the
  kept fields only, so `E300`'s tag check and `E83`'s field-count judge read the
  kept count. No builder writes one today (§2 census).

#### Shape F2: the slot stays and holds 0
- **Form:** `field-tys->n` lowers a `q0` field at `nt-word`; the peel replaces
  its argument by `(nc-lit-i 0)`. No transport, case or layout changes.
- **Costs:** one word and one store per `q0` field per cell.
- **Forbids:** nothing. It leaves the field its runtime presence, which shard A
  says it has none of.

#### Shape F3: rewrite the declarations and the arms before the peel
- **Form:** as `E100` does for `$clo` captures: drop the field from the
  `DataDecl`, drop the argument at each `t-con`, and in each arm drop the binder
  and substitute a literal for it.
- **Costs:** an arm names a constructor and no type (`lib/surface/syntax.chiral:40`),
  so finding the arm's declaration means either `LE42`'s typed case, open, or a
  lookup by constructor name, the PRB-188 class `E294` closes.
- **Forbids:** two loaded types sharing a constructor name, unless `LE42` lands
  first.

## 5. The call

- **Chosen: L1 with F1.** L1 because the tree settles the placeholder: it is
  `build-binders`' and `lc-let`'s form, the dispatcher's arms already ignore the
  position, and the kernel's `qeq` (`kernel.chiral:813`, `:1002`) guarantees
  every closure reaching the site was checked at the site's quantities, so no
  arm reads the word. L2 restructures `E256` to save one load; L3 fails open.
  F1 because shard A gives a `q0` field no runtime presence
  (`docs/banks/erasure.md:78`) and F2 keeps one; the case side sits in the
  lowering because that is where an arm is first resolved through its own type,
  and F3 needs `LE42` or the PRB-188 lookup.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | How does the lowering learn a local head's domain quantities? | RESOLVED | From the head's checked type at the one place it is still known, `rw-app-disp`'s `ty-of` (`closconv.chiral:1254`), before the head becomes `$applyn<n>`. When `ty-of` answers `none` the application is left unrewritten and refused at `lower.chiral:336`, a named refusal. A parameter's, a global's and an annotation's type is one the kernel checked; a case binder's is `E322`'s (question 10); a lambda's binder and a nested case's binders answer `none`, which `LE62` widens. |
| 2 | And a lambda head's? | RESOLVED | A lambda in head position lowers nowhere (`f8`, `lower.chiral:336`); `f6` is a local head carrying a lambda's closure and is question 1. A row that later lowers a redex reads its head's annotation, since the kernel infers no bare lambda, and inherits this row's gate. |
| 3 | What does an erased argument become at the dispatch site? | RESOLVED | `(c-lit-i 0)`, by `build-binders` (`lower.chiral:454-467`) and `lc-let` (`:309-310`); checked at `nt-word` by `tal-ty=?` (`check.chiral:68`). |
| 4 | What carries a field's erasure to the case? | RESOLVED | The declared quantity of every field on `NDCtor` and `DCtor`, so `enforcement/N84`'s `DCtor` field grades (`docs/arcs/enforcement-arc.md:1691`) read the same carrier and add none. The prototype carried the erased positions alone; the list of quantities names the same positions, so the build re-measures and expects the same bytes. |
| 5 | Which layout does each reader see? | RESOLVED | The kept fields, through `DCtor`'s `ftys`: `erase.chiral`'s tag, boxedness and field types, `check.chiral`'s constructor lookup and coverage, the emitter through the erased IR. A type can turn immediate (§4 F1). Hand-written builders write no `q0` field (§2 census); `E300` and `E83`'s Phase 87 judge read the kept count. |
| 6 | Is a type argument at a quantity-ω domain in scope? | RESOLVED | No: the kernel charges it, and it refuses with its name (`tw`). Requirement 8 holds there. |
| 7 | How does this translation stay checkable (`records/author-calls.md:556`, `:760`)? | RESOLVED | Three instruments, none of them the pass: the run (each probe's exit under a timeout); `X12`'s comparison of the kernel's grade on zero against the lowered references, which convicts `f2`, `f4` and `f6` today (`docs/arcs/parts/emitted-speed-X12.md` §8) and is that row's; and the lower level's checker over the output, run outside the compiler (`lib/lowering/upper/optimize.chiral:15-27`), for which the placeholder is a `tt-word` constant. A per-pass value check is `enforcement/N23`'s, cited and not waited on. |
| 8 | Order against `E294`, `E300` and `E83`, which also touch `DData` and `DCtor` | RESOLVED | One library-touching build at a time; whichever lands second rebases onto the first and re-reads the patterns of §2 on its own base. No ordering between them is forced. Against `E294` one count is fixed: its recovery admits the types whose constructor holds every arm's name "with `nvars` fields (`l-find-ctor`, and the length of its `ftys`)" (`docs/elements/specs/E294-constructor-resolved-through-own-data-SPEC.md:255-256`), and under F1 `ftys` holds the kept fields only. Whichever of the two lands second reads that count as the declared one, the length of `qs`: read as the kept count, a type with a `q0` field drops out and another type declaring the name at that kept count is admitted alone. |
| 9 | Does the field half need `LE42`? | RESOLVED | No: F1 resolves the arm in the lowering through the scrutinee's type. `LE42` stays the condition for F3 only. |
| 10 | What makes `ty-of`'s answer at a case binder the kernel's? | RESOLVED: `E322`, built first | `E322` (`docs/elements/ledger.md:575`, from `docs/arcs/parts/lowering-and-emit-LE42.md`, audited PASS) types each arm by the loaded types declaring every arm's name at the arm's binder count, the kernel's checked type always among them (`kernel.chiral:1636-1637`, `:1644-1645`), with the scrutinee's declared head data name as tie-break, and binds an arm it cannot settle to exactly its own binders, untyped. **Blocking condition: `E322` built.** Measured on `G1` (§2): `s1` exits 7, where `F1` exits 0. |

**What moves.** On the compiler, nothing (§2): the build converges at
`C1 == C2`. On the phase corpora, `c22_written`'s ELF is unmoved. Outside
those, any program that calls a local head at a `q0` domain or builds a type
with a `q0` field changes its bytes, and the suite on the candidate is where a
recorded artifact would move.

**Position sweep.** This row designs no primitive in an exposed position; it
changes what a translation emits. No sweep.

## 6. The mint packet

- **Elements:** one. Both sites serve one law, the lowering's erasure equal to
  the kernel's, and one reader, `X12`'s comparison on zero, which needs both
  before its gate can pass; they share the gate.
- **Band:** `UNASSIGNED`. The arc holds no reserved block
  (`docs/arcs/lowering-and-emit-arc.md`, reserved element block: none).
- **Catalog row:**
  `| E<NN> | **The lowering erases every position the kernel erases: an argument at a q0 domain of a local head and a q0 constructor field compute nothing and name no global.** At the rewrite of a local head's application to $applyn<n>, each argument at a q0 domain of the head's checked type becomes the literal 0, the placeholder build-binders and lc-let already give an erased binder; a q0 field leaves the cell, NDCtor and DCtor carry every field's declared quantity beside the kept field types, the peel drops each q0 field's argument by a map keyed by data type and constructor, and each case arm defines the erased binder's register by i-const 0. A case binder's type is E322's. Takes LE35 (GAP-32). | law | Idris 2 quantity 0, Agda, Rocq and F* keep erased data out of run-time code (FD-64); Lean 4 counts run-time relevant fields (emitted-speed/X1 §5 row 5) | PAPER | requirement 8 of the lowering-and-emit arc; unblocks emitted-speed/X12, X15 and enforcement/N84. Measured at 887ce564: x12rr/f2, f4, f6 and this design's f6, f9, f10, f12, f13 run g (124) on the shipped binary and exit 7 on the prototype; GAP-32's case refuses and exits 4; the compiler's own bytes do not move (C1 == C2). Re-measured at d68e5c20 on E322's shape: s1, a case binder typed by constructor name alone, exits 0 without E322 and 7 with it; c4, f14 and q4 exit 7. Waits on E322 built. | SH |`
- **Ledger row:**
  `| E<NN> | lowering | design | The lowering erases every position the kernel erases: closconv's rw-app-disp blanks each argument at a q0 domain of a local head's type, NDCtor and DCtor carry each field's quantity with the kept field types, compile-front drops q0 fields and their arguments, lower's tail-branches binds an i-const 0 placeholder for an erased field's binder. Check: a native gate over fixtures f2, f6, f12, f4, f9, f10, f13 (exit 7 under a 5 s timeout), g32 and g32l (exit 4), their six controls (exit 7), s1, c4, f14 and q4 (exit 7), and the named refusals f8 and tw unchanged; mutants M1 the blank removed (f2, f6, f12, c4 time out, g32 and g32l refuse), M2 every constructor argument kept (f4, f9, f10, f13, f14, q4 refuse over-application), M3 no arm placeholder (f4, f10 refuse, f9 exits 139), M4 E322's arm typing by constructor name alone (s1 exits 0); the BUILD RULE converging at C1 == C2. Blocking condition: E322 built. | lowering-and-emit/LE60, E322 | SH |`
- **The gate's mutants, measured on the prototype.** M2 and M3 were built as
  compilers from the prototype library with one edit each, 651 MB peak, and
  reddened as the ledger row says. M1 is the shipped binary's behavior at that
  site, measured above; the build makes it a compiler of its own. `f13` passes
  under M3, because the misaligned environment reads the same value, so it is a
  layout row and M3's falsifiers are `f4`, `f9` and `f10`; `f14` and `q4` pass
  under M3 the same way and are refused under M2. `c4` times out under M1, the
  shipped binary's behavior at that site. M4 is `F1` itself, LE60 with closconv's
  arm typing as it is today, on which `s1` exits 0 (§2, the case binder's type);
  the build makes it a compiler over `E322`'s code.
- **Size:** eight library files, measured at 79 changed lines in the prototype;
  the build adds the diagnostic mirror in `ncore-blame` (about 6 lines), the
  map keyed by data type and constructor in place of the prototype's string key
  (about 10), and comments, so about 110 lines in
  `lib/lowering/upper/closconv.chiral`, `lib/lowering/compile-front.chiral`,
  `lib/lowering/lowspec.chiral`, `lib/lowering/compile-back.chiral`,
  `lib/lowering/tal/ssa.chiral`, `lib/lowering/tal/erase.chiral`,
  `lib/lowering/tal/check.chiral` and `lib/lowering/upper/lower.chiral`. 29
  one-line edits for the new field, 35 constructions, in `prog/e265-transparent.prog` (15 lines, 21 constructions),
  `prog/e186-capture-fields.prog` (7), `tools/test/tal-check.sh` (4),
  `prog/e256-closure-dispatch.prog`, `prog/e258-seal-probe.prog` and
  `tools/test/samples/e284/op-probe.prog` (1 each). Twenty-one fixtures of three
  to fifteen lines, the nineteen exit rows and the refusals `f8` and `tw`, from the probes of §2. A front end under `tools/test/`, about
  100 lines, with four mutant compiler builds, and one `run_phase` line.
- **Related:** [[banks/erasure]] shard A, whose "built" reading becomes true of
  the emitted code and is named for a `doc-audit`;
  [[arcs/parts/emitted-speed-X12]] §8; `LE35`, folded; `LE42` and its element
  `E322`, which this row waits on; `LE62`; `E256`; `E100`; `E294`; `E300`; `E83`.

## 7. Design audit, 2026-11-18

`pipeline-audit` at DESIGN level, on `7013c660`, `bin/chirality-bin` sha256
prefix `5c559476497caa011f07296f`. Every compile and run below went through
`tools/contain/contain.sh -m 1024 -t 900`, one at a time, peak 20 MB. The
probes are in the session scratchpad under `le60a/`, beside §2's `le60/`.

**Verdict: BLOCKED.** One finding, below. Nothing mints.

### Re-runs

- `f13` re-run on the prototype `F1` and on mutant `M3`: both compile and exit
  7, as §6 records. The cause is now read off the code: with `erq` nil, `M3`
  binds every arm register by position and drops the last binder from the
  environment, so a de Bruijn read of a kept field lands one binder early on a
  register that holds the field one slot early. The two shifts cancel for every
  kept field. `f14`, the erased field in the middle (`(tri (b I64) (0 a I64) (c
  I64))`, the case returning `c`), runs 124 on the shipped binary, 7 on `F1`,
  and 7 under `M3` too. `M2` reddens `f13`, so the row has a falsifier;
  `M3`'s are the rows that read the erased binder (`f10`) or take the immediate
  path (`f9`).
- `c4`, a closure stored in a data field and applied at its `q0` domain
  (`(data FB () (fb (f (-> (0 y I64) I64 I64))))`, `(case b ((fb f) (f (g n)
  7)))`): 124 shipped, 7 on `F1`. The case binder's type reaches `rw-app-disp`
  through `arm-ctx` (`closconv.chiral:884-888`), a route none of §2's probes
  exercised.

### Finding 1, blocking: the placeholder reaches a closure that reads it

§2 and question 1 rest L1 on the kernel's `qeq` (`kernel.chiral:813`,
`:1002`): every closure reaching the site was checked at the site's
quantities. That holds of the kernel's type. L1 reads closconv's, `ty-of`
(`closconv.chiral:490-499`), and for a case binder `ty-of` reads `arm-ctx`,
which takes the field types of the first constructor of that name in a list
kept most recent first (`sv-ctor-fields`, `:873-878`; `d-datas->ctors`,
`closconv-driver.chiral:87-92`; `sig-add-data`, `lib/module/loader.chiral:95-96`)
and pushes one entry per field it found, whatever the arm binds. Where two
loaded types share a constructor name at different field counts, the arm's
type context is shifted, and every outer variable read inside that arm gets a
neighbour's type. Before this row a wrong type only changed whether an
application routed through `$applyn<n>`, with every argument still computed.
Under L1 a wrong `q0` writes the literal 0 at a position the kernel grades ω.

Measured. `s1` imports `prelude/prelude`, `ports/ports` and `runtime/proc`,
the order that loads (PRB-187's re-runnable program, `records/lenses/problems.md`),
so `sp-ok` is `SockPairR`'s at two fields (`lib/ports/sock.port:39`) and
`SpawnRes`'s at one (`lib/runtime/proc.chiral:68`). Inside the arm `((sp-ok a b)
… (kw 7 2))`, `kw : (-> I64 I64 I64)` holds a function returning its first
argument, and the parameter beside it is `kz : (-> (0 y I64) I64 I64)`. The
shipped binary exits 7. `F1` exits 0: `kw`'s index read `kz`'s type, the
first argument became 0, and the closure returned it. `s1c`, the same without
the `runtime/proc` import, exits 7 on both. The kernel accepts both.

So the answer to "can any closure reaching a dispatcher read a `q0` slot" is
yes, in a checked program built from `lib/` modules alone. PRB-188's tag half
(`E294`, design) misroutes erase by the same name lookup, but `E294`'s
SPEC touches erase and leaves `arm-ctx` as it is, so this survives `E294`.

**For the session.** L1 has to rest on a type the kernel agrees with. The
question to answer in the revision: does `arm-ctx` answer `none` (and push
exactly as many entries as the arm binds) wherever a constructor name is
declared by more than one loaded data type, so that `ty-of` fails closed and
the application stays unrewritten and refuses by name, or does the case carry
its data type into closconv (`LE42`), the way GHC's alternative holds its
`DataCon` (FD-16, `records/findings.md:161`)? Either way §3 gains the site,
§2 its probe (`s1`, with `c4` and `f14` beside it as gate rows), §6 a mutant
that drops the guard and reddens `s1`, and the BUILD RULE re-measures `C1 ==
C2`, since `lib/` declares shared constructor names (PRB-187 counts six).

### FIXes applied

1. §2, the constructor transport: `dctor` is 1 construction, 8 patterns and
   the declaration in `lib/`; `prog/e265-transparent.prog` holds 21
   constructions on 15 lines. §4 F1's cost and §6's size carry 35 on 29 lines.
2. §2, what the lowering does with an erased binder: the dispatcher sentence
   covered a global site only. It now names the lambda arm, which substitutes
   the word into the body, and the storing arm, which drops it (`u-arm`,
   `u-avars`).
3. §6, size: the gate names `f8` and `tw` beside the fifteen exit rows, so
   seventeen fixtures.

### Checked and holding

- Citations of §2 to §5 resolve, `records/author-calls.md:708` inside its long
  row. The arc's requirement 8 cites `compile-front.chiral:72`, `:120-121` and
  `:134` from 2026-10-07; those lines moved, and they are the arc's to repair,
  outside this artifact.
- Phantom feature: none. Shard A's lowering half is absent at a local head and
  a field, as §2 measures.
- Shapes: L1, L2 and L3 differ in where the quantity is read; F1, F2 and F3
  differ in where the field goes. None is one shape twice.
- The field half's readers on the compiler: `lower.chiral`'s `expr-con`
  (`:306`) and `tail-branches`, `check.chiral`'s `tck-find-ctor` and coverage,
  `erase.chiral`'s five walks, and `optimize.chiral`'s known-constructor fold,
  which fires only on a branch with no registers (`:136-142`) and so meets the
  arm's `i-const` placeholders inside the body it keeps. A non-tail case is
  outlined into `tail-case` (`lower.chiral:357-381`). `$clo` declares no `q0`
  field (`closconv-driver.chiral:160-169`, `:227-231` write the kept fields at
  their own quantity or 2), so `field-tys->n` drops nothing twice. No other
  code synthesizes a `field`. A recursive census of every `data` form under
  `lib/`, `prog/` and `tools/` finds §2's four `q0` fields and no other.
- Immediates: a type turned immediate is laid out by `DCtor` on both the
  construction and the case, and no hand-written builder or port record
  declares a `q0` field, so no cell of such a type is built elsewhere.
- Band `UNASSIGNED`, matching the arc. The mint packet names `E256`, `E100`,
  `E294`, `E300` and `E83`, all minted.

**Next step.** The session revises §3 to §6 against Finding 1
(`element-design`), and the design comes back to this gate.

## 8. Design re-audit, 2026-11-18

`pipeline-audit` at DESIGN level, on `d68e5c20`, `bin/chirality-bin` sha256
prefix `5c559476497caa011f07296f`, after `E322` was minted from `LE42`. Every
compile and run went through `tools/contain/contain.sh -m 1024 -t 900`, one at a
time, peak 649 MB for a compiler build and 21 MB for a probe.

**Verdict: PASS.** §7's finding is answered by `E322`, and nothing else blocks.
The row mints with its blocking condition `E322` built.

### §7's finding against `E322`

- **`s1` under LE60 and `E322`.** Exits 7 on `G1`, the combined prototype, and 0
  on `F1`. Under `E322` the arm `((sp-ok a b) …)` beside `((sp-err m) …)` has one
  survivor, `SockPairR`, since `SpawnRes` declares `sp-ok` at one field; `kw`
  reads its own type, carries no `q0` domain, and L1 writes no literal.
- **Can a closure still read a `q0` placeholder?** Not through any route this
  audit found. L1 writes the literal where `ty-of` marks a domain `q0`, and the
  kernel's `qeq` (`kernel.chiral:813`, `:1002`) makes every closure reaching the
  site share the site's quantities wherever `ty-of`'s type is the kernel's. A
  parameter's, a global's and an annotation's type is the checked one. A `let`
  binder's is `ty-of` of its value, whose application case peels a checked type
  by the spine length; a quantity in `c-pi` is a literal, so an unsubstituted
  index leaves the quantities as checked, and a codomain that is a type variable
  is no `c-pi`, which leaves the application unrewritten and refused. A case
  binder's is `E322`'s, the checked type or none, with exactly the arm's binders
  pushed, so no neighbour's type shifts onto an outer variable (`s1`, `t3`). A
  lambda's binder and a nested case's binders answer `none` (`q4n`, `s8`, `s9`
  refused). In the lowering, F1's arm placeholder is read only where the kernel
  grades the binder `q0` (`qfits`, `kernel.chiral:1483-1513`), and the one
  name-based resolution left there, `case-sty`, resolves every source-built value
  to its own type (§2, `w2` to `w8`).
- **The field layout and `E322`'s resolution.** No interaction. `E322` counts
  the declared fields in closconv, where Core still binds every field, and LE60
  drops `q0` fields at the peel and in `tail-branches`, below it, through the
  scrutinee register's own type. `q4` puts a `q0` field and a `q0` domain on two
  types sharing `mk` at one count, resolved by the tie-break, and exits 7 on
  `G1`. The count that does interact is `E294`'s, below closconv: its recovery
  reads the length of `DCtor`'s `ftys`, which F1 shortens. §5 question 8 now fixes
  that count as the declared one, for whichever of the two lands second.
- **`f14` and `c4` in the gate.** They were absent from §6. Both are now gate
  rows, with `s1` and `q4`: `c4` falsified by M1, `f14` and `q4` by M2, and `s1`
  by a fourth mutant, M4, `E322`'s arm typing by constructor name alone, measured
  as `F1`.

### FIXes applied

1. §2 gains the case binder's type on `E322`'s shape: the combined prototype
   `G1`, eight probe rows, `LE42`'s rows on `G1`, the lowering's name recovery
   (`w2` to `w8`), and the BUILD RULE re-measured (`G1 == G2`; `G1` on HEAD's
   blob equal to the shipped binary).
2. §3 gains item 4, the case binder's type, as a dependency on `E322`.
3. §5 question 1 names where `ty-of`'s answer comes from at each binder;
   question 8 fixes `E294`'s count; question 10 is new, resolved by `E322`, and
   carries the blocking condition.
4. §6: the catalog row names `E322` and the re-measure; the ledger row adds
   `s1`, `c4`, `f14`, `q4`, M4 and the blocking condition; the mutant paragraph,
   the size (twenty-one fixtures, four mutant builds) and the related list
   follow.

### Outside this artifact

- The roster row (`docs/arcs/lowering-and-emit-arc.md:701`) reads "**Blocking
  condition**: `LE42`". With `LE42` minted as `E322`, it reads `E322` built.
- `E322`'s ledger row gates `s7` at "refused today, exit 3". On `G1`, which
  carries `E322`'s arm typing, `s7` is refused, and so is `x1`, the same program
  with one type, while `x3`, which builds `(mk k1)`, exits 7: `s7` builds no
  closure, so no `$applyn2` dispatcher exists. Its SPEC gives the fixture a
  closure of that arity.
- `E322`'s catalog row says "research owed on OCaml's type-directed
  disambiguation". This row leans on no outside system for the dependency; its
  prior art is §2's `FD-64`.

**Next step.** Mint the row; then `design-to-spec`, whose build waits on `E322`.
