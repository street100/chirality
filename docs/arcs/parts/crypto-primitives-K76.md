---
row: crypto-primitives/K76
arc: crypto-primitives
title: "the blob reader reads names where the parser binds and resolves them: one role table over every head the parser dispatches, all four arrow heads scoped alike, the row item inside its arrow's binders, a data or indexed porttype parameter's kind read, the manifest names that resolve nothing skipped, a binder slot holding a non-symbol read as references, and a Phase 44 row that holds the table to the parser's two dispatch tables"
kind: law
origin: new
req: 6
status: blocked
updated: 2026-11-22
---

# crypto-primitives/K76: the blob reader reads names where the parser binds and resolves them

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

The row as opened (`docs/arcs/crypto-primitives-arc.md`, roster `K76`): *"the
blob reader reads the marked arrow heads ... `->1` and `=>1`, spelled since
`E260`, fall to the generic walk and their binder names read as references
(PRB-225). **Wanted**: all four heads scoped alike, and a Phase 44 fixture with
a marked arrow whose binder shares a def's name."* §2 measures the class around
those two heads, and it holds one false negative in the built gate.

## 1. The obligation

- **The row:** `lib/evidence/blob-owner.chiral`'s reference walk reports a
  symbol exactly where the surface resolves a name against the blob, and binds
  exactly the names the parser binds, over every head the parser dispatches.
  The set of heads the reader classifies is held to the parser's by a gate, so
  the next head the surface adds reddens Phase 44 instead of falling silently to
  the generic walk, as `->1` and `=>1` did on 2026-11-18 (PRB-225: *"No phase
  reddened"*).
- **Serves:** requirement 6 of [[arcs/crypto-primitives-arc]], "**Nothing in
  this arc names a user.** Observable: the crypto modules carry no identity,
  principal or permission type." `E219` is that observable's gate
  (`docs/elements/ledger.md:490`), and its census is only as sound as the reader
  under it.
- **Goal:** [[goals/own-web]], condition 4.

## 2. What the tree holds

Measured 2026-11-22 at `b84e3a68`, the working tree as found.

- **Bank:** [[banks/evidence-and-split]] names evidence as the C answer to a B
  question; no bank shard names the blob reader or reference scoping. The
  reader's home is `E219` and its SPEC
  (`docs/elements/specs/E219-user-naming-refusal-no-crypto-SPEC.md`). No bank is
  built for this row: the concept is one module's walk, one gate, and two
  consumers, all cited below.

### The reader and the gate

| what exists | where | rung | reached by |
|---|---|---|---|
| the reference walk `bo-w`: `lam`, `let`, `case`, `do`, and `->`/`=>` to `bo-w-arrow`; every other head to `bo-ws`, which walks every item and binds nothing | `lib/evidence/blob-owner.chiral:321-333` | ENFORCED (Phase 44, MU9 at `tools/test/user-refusal.sh:114`) | `ur-foreign-syms`, `lib/evidence/user-refusal.chiral:150` |
| the arrow walk: each `(q name T)` walks `T` under the binders before it, then binds `name` for the items after it; a first item is walked under the outer binders | `lib/evidence/blob-owner.chiral:307-319` | ENFORCED for `->`, `=>` | `bo-w` |
| the per-form reader `bo-refs`: `def`, `data`, `declare`, `extern`/`porttype`, `import`/`module`/`end-module`; every other head to `bo-w` | `lib/evidence/blob-owner.chiral:359-368` | ENFORCED | `ur-foreign-syms` |
| `data`: the constructor field types under the parameter names; the parameters' kinds are never walked | `lib/evidence/blob-owner.chiral:342-356` | ENFORCED for fields (MU1) | `bo-refs` |
| the header's own list of binders: `lam`, `let`, a `case` arm, *"an arrow's `(q name T)` triple"*, `do`'s `<-`, written 2026-10-08 | `lib/evidence/blob-owner.chiral:28-34` | text | readers |
| the closure rule: the reader imports the preludes and `surface/sexp`, nothing under `module/`, `lowering/`, `typing/` or `crypto/` | `lib/evidence/blob-owner.chiral:6-12`; E219 SPEC `:98`, `:137-145`, `:202` | ENFORCED (E219 step checks) | the judge's build |
| the census: a symbol of a crypto extent whose owner, over the whole blob, is outside `prelude/*`, `crypto/*`, `capability/secret` is refused | `lib/evidence/user-refusal.chiral:143-162`, `:45-49` | ENFORCED | `prog/gate-user-refusal.chiral` |
| Phase 44: live roots, twelve fixture roots (G1-G7, W1-W2, A1-A3), MU1-MU10 | `tools/test/run-tests.sh:408`; `tools/test/user-refusal.sh:58-77`, `:103-117`; `prog/gate-user-refusal.chiral:22-30` | ENFORCED | the suite |
| the only shadowing row, A3: `b1` bound by `let`, a `case` arm and `do`; no arrow, no parameter | `tools/test/samples/e219/crypto/e219-bind.chiral:5-7` | ENFORCED | Phase 44 |

### The binding census, against the parser

The parser dispatches 13 expression heads (`lib/surface/parse.chiral:182-194`)
and 10 top-level heads (`:1381-1408`). Name resolution takes a local before any
global (`lib/surface/surface.chiral:207-221`), so a binder shadows a def of its
name, and a binder named like a type shadows the type.

| form | the parser binds, and where | scope, per elab | the reader today | misread |
|---|---|---|---|---|
| `->`, `=>` binder `(q x T)` | `parse-binder`, `parse.chiral:491-495`; one `parse-arrow` for all four heads, `:183-186` | later binders and the codomain (`surface.chiral:341-348`), and the row item (`arr-row` under `ctx2`, `:338`) | binds over later items; walks the row item before any binder (`blob-owner.chiral:309-319`) | a name of a row argument bound by the arrow reads as a reference (probe P8) |
| `->1`, `=>1` binder `(q x T)` | the same `parse-arrow`, `lin` = 1 (`parse.chiral:185-186`); `s-arr`'s `lin` field (`surface.chiral:37`) | the same | generic walk: binder name, quantity token `w` and head read as references | every binder name (P1, P2, P3) |
| `lam` parameters | `syms->names`, symbols only (`parse.chiral:236-251`, `:124-132`) | the body | `bo-syms-onto` (`blob-owner.chiral:97-98`) | none; a non-symbol item binds `""` and its symbols are never walked |
| `let` `(x v)`, `(q x v)`, single or list | `parse-let`, `parse-lbind` (`parse.chiral:255-282`) | sequential (`surface.chiral:367-376`) | `bo-w-let`, `bo-w-binds`, sequential (`blob-owner.chiral:255-273`) | none |
| `case` arm `(ctor x ...)` | `parse-arm`, symbols only (`parse.chiral:318-337`) | the arm's body | `bo-w-arm` (`blob-owner.chiral:277-286`) | none; a non-symbol variable binds `""` |
| `do` `(<- x e)` | `try-do-bind`, a symbol `x` and exactly three items, else the statement is parsed as a plain expression (`parse.chiral:100-121`, `:349-353`) | later statements | `bo-w-do` binds item 1 whenever the head is `<-` and there are three items, and walks item 2 alone (`blob-owner.chiral:296-305`) | *(audit FIX, 2026-11-22)* a non-symbol item 1 is an application of a `<-` the module defines, and the reader never walks it (audit probe X1): **false negative** |
| `data` parameter `(P kind)` | `build-params`, each kind elaborated with the earlier parameters in scope (`parse.chiral:577-595`) | later kinds and every field type | names bound for field types; **the kinds are never walked** (`blob-owner.chiral:342-356`) | a type named in a kind is not read (P6): **false negative** |
| indexed `porttype` `(porttype N (n ty) ...)` | the same `build-params` (`parse.chiral:793-822`, the indexed arm at `:806`) | later kinds | `bo-ws` over items 2 on (`blob-owner.chiral:366`) | the index name reads as a reference (P7) |
| `target` `(target name (require dname ty) ...)` | `dname` is stored, never resolved; `ty` elaborated in an empty local scope (`parse.chiral:888-954`). *(audit FIX)* `name` is a definition: a second one is refused (`:946-947`) and a profile's `(target t)` resolves it (`:1082`) | none | generic walk; `bo-defined` lists no target (`blob-owner.chiral:175-193`), so the owner of a target name is `""` and the census skips it (`user-refusal.chiral:153-154`) | `dname`, `require` read as references (P9); a profile naming a target defined above custody passes (X2), and the word list never sees a target's or a requirement's name (X3): **false negatives** |
| `profile` `(profile name (ports p...) (target t) ...)` | `name` and the clause heads stored; `p` resolved against the externs, `t` against the targets (`parse.chiral:960-962`, `:1030-1040`, `:1065-1104`) | none | generic walk | `name` and the clause heads read as references; `t` has no owner (row above) |
| row labels | a fixed label table, and a bare row symbol resolves only against locals (`surface.chiral:504-520`) | none | generic walk | labels read as references; no blob def can own one |
| `field` `(name ty)`, `(q name ty)` | stored; field names are in no scope (`parse.chiral:599-622` elaborate every field under the parameter context alone) | none | not bound (`blob-owner.chiral:347-349`) | none |

Nine forms bind or store a name: four arrow heads sharing one rule, `lam`,
`let`, `case`, `do`, the `data` parameter, the indexed `porttype` parameter,
and the two manifest heads. The reader scopes six heads (`lam`, `let`, `case`,
`do`, `->`, `=>`) and the `data` parameter's name. It misreads the two marked
arrow heads, the row item of `=>` and `=>1`, the indexed `porttype` parameter
and the manifest names, and it skips one position the parser elaborates, the
parameter kind.

### The probes, on the promoted binary

A probe judge (`k76-probe.chiral` in this run's scratch folder) imports
`evidence/blob-owner` and `evidence/user-refusal`, reads a resolved blob on
stdin, and prints `ur-census` and each crypto extent's `bo-refs`. It was built
with `bin/chirality-bin` and run on nine roots resolved as Phase 44 resolves
its fixtures (`tools/test/user-refusal.sh:72`), each importing `e219fx/who`
(which defines `User`, `who-of` and a global `b1`,
`tools/test/samples/e219/e219fx/who.chiral:6-10`) and one probe module. Each
blob was also built with `compile-main` appended, as the gate's F0 does
(`tools/test/user-refusal.sh:74-75`): every probe below loaded.

| # | the crypto module's form | census | direction |
|---|---|---|---|
| P1 | `(def lin-f (->1 (1 b1 I64) I64) (lam (b1) b1))` | `foreign crypto/k76-lin b1 e219fx/who` | (a) false positive |
| P2 | the same under `=>1` | `foreign crypto/k76-plin b1 e219fx/who` | (a) |
| P3 | `(->1 (0 User (type 0)) (1 x User) User)`, the binder shadowing the type | `foreign crypto/k76-tlin User e219fx/who` | (a), a binder named like the refused type reddens the gate |
| P3c | the same under `->` | empty | control |
| P4 | `(->1 (w b1 User) I64)` with body `(who-of b1)` | `b1`, `User`, `who-of`, each foreign | the real references are read; `b1` is also false |
| P5 | `(data Wrap ((User (type 0))) (wr (v User)))` | empty | control: the parameter shadows |
| **P6** | **`(data Tagged ((u User)) (tg (n I64)))`** | **empty** | **(b) false negative** |
| P7 | `(porttype Pt (b1 I64))` | `foreign crypto/k76-port b1 e219fx/who` | (a) |
| P8 | `(def row-f (=> (row (st b1)) (0 b1 Region) I64) (lam (b1) 0))` | `foreign crypto/k76-row b1 e219fx/who` | (a), under an unmarked head |
| P9 | `(target tg (require b1 (type 0)))` | `foreign crypto/k76-targ b1 e219fx/who` | (a) |

**Direction (a) exists** in five forms (P1-P3, P7-P9), two of them under heads
the row calls correct. Each draws a false refusal when a binder or stored name
matches a def outside the allowed set.

**Direction (b) exists, and it is a hole in a built security gate.** A crypto
module that names `User`, a type from above custody, in a `data` parameter's
kind loads (P6) and passes `E219`'s census with zero refusals, so Phase 44
passes a module requirement 6 refuses. It is open today: `lib/crypto/` holds no
`data` with parameters (grep `(data <Name> ((` over `lib/crypto/*.chiral`, 0
hits), so no live module uses it, and nothing stops the next one. It sits where
the arc is headed: `E214`'s indexed type is *"a `data` whose first parameter's
kind is `KeyIx`"* (E214 SPEC `:262-263`), and requirement 8 asks every keyed
output to be indexed by key and context terms. A shadowing marked-arrow binder
hides nothing today: the generic walk binds no name, so it can only over-report
(P4).

### Who else walks blobs with a head list

| walker | where | shares the defect |
|---|---|---|
| `E277`'s census C0: dependent seats of a top-level type *"whose type is -> or =>"* | `prog/gate-dep-seat.chiral:45-48`, `:357` | yes, the same head list; a marked top-level arrow's seat is outside the census. The marked arrows in `lib/` (`lib/memory/buf.chiral:67-69`, `lib/memory/seal.chiral:18`, `lib/capability/lincoll.chiral:80`) carry no 1 or w seat named later, so C0's twelve hold today. That census belongs to `E277`'s lane |
| `scan-syms` | `lib/module/sig-derive.chiral:53-63` | no: it reads every symbol and skips no binder, by design |
| the term printer | `lib/surface/pretty.chiral:254` | no: it prints and resolves nothing |
| `scriba`'s highlighter | `prog/scriba/chiral-mode.chiral:224` | cosmetic only: `->1` is not coloured as an arrow |
| `tools/` | grep `"lam"` and `"=>"` over `tools/` | no walker |

### The consumers built on this reader

| consumer | what it reads | needs this row |
|---|---|---|
| `E214`'s census, steps 5 and 6 | `bo-read` extents and `bo-imports`, then its own walk: a `data` whose first parameter's kind is `KeyIx`, the arrow domains of each `def` and `declare`, *"a binder of its own arrow"* (E214 SPEC `:259-273`, `:318-323`); it *"rests on ... `E219`'s reading rules"* (`:299-300`) | yes. Its census reads the arrow heads and the parameter kinds that are this row's defects, and names no head set. Walked by hand as `E219`'s reader walks them, a `def` typed `(->1 (1 k (Key i)) Bytes)` is not read as an arrow, so the key-to-`Bytes` leak passes: the same direction (b) |
| `E407`, the output budget check | `blob-owner` for the `crypto/` module enumeration alone (`docs/arcs/parts/crypto-primitives-K77.md:241-246`, `:283-285`) | no: extents, no references |

**Ledger rung.** `E219` built (`docs/elements/ledger.md:490`); `E214`, `E407`
design.

**Prior art.** The bundle carries no `FD` row on reference scoping.
`records/findings.md` grepped for *free variable*, *name resolution* and
*binder*: no row covers a reference census held to a parser's binding table.
The common practice, computing a term's free names over the parsed tree, is
unpinned and owed as research if the audit asks for it. Shape C below is that
practice.

**Position sweep.** *(audit, 2026-11-22: this paragraph does not hold.)* The
design read the reader as no exposed position: the reader parses the tree's own
resolved blobs inside a gate, and no input crosses from outside custody. The
gate's adversary is the author of the crypto module under judgment, and the
blob carries that module's text, so the reader is a second reader of untrusted
source beside the loader: [[banks/attack-position]] Shard 4, class "two readers
of one frame disagree" (CWE 436, 115). Every false negative in this design is
that class. The sweep is owed; §7 lists what the audit found.

## 3. The delta

1. The two marked arrow heads walk as arrows (P1-P3).
2. An arrow's row item is walked under all of that arrow's binders, as `arr-row`
   elaborates it (P8). This is wrong today under `=>` as well.
3. A `data` parameter's kind is walked, each under the parameters before it
   (P6, direction (b)). The indexed `porttype` reads its parameters the same way
   (P7).
4. The manifest heads read only their resolved positions: a `target`'s
   requirement types, a `profile`'s port and target names (P9).
5. A binder slot holding a non-symbol is walked as references instead of
   binding `""`, so a future binder shape the parser admits fails toward refusal.
6. One table classifies every head the reader dispatches, and a gate row holds
   it equal to the parser's two dispatch tables, so a new head reddens Phase 44.
7. Fixtures and mutants that convict each of the above; the header's binder list
   (`blob-owner.chiral:28-34`) rewritten to the census.

**Verdict:** a real delta, larger than the row as opened. It holds one false
negative in a built gate (item 3).

## 4. The shapes

### Shape A: two cases

- **Form:** `bo-w`'s arrow arm at `blob-owner.chiral:331` also takes `->1` and
  `=>1`, and one A row is added.
- **Costs:** one line, one fixture.
- **Forbids:** P1-P3. It leaves P6 open, so the gate still passes a module that
  names `User` in a parameter kind; it leaves P7-P9, and the next head misreads
  as `->1` did. Proper or not at all rules it out: the class is real.

### Shape B: one role table, held to the parser by a census row

- **Form:** `blob-owner` gains a closed role sum and a table from every head
  the parser dispatches to its role: the four arrow heads to `arrow`; `lam`,
  `let`, `case`, `do` to their walks; `type`, `cond`, `the`, `refine`, `row`
  to `walk`; the ten top-level heads each to its per-form reader. `bo-w` and
  `bo-refs` dispatch through the table with a total `case` over the roles, no
  `_` arm, so a new role needs a new arm. `bo-w-arrow` binds every binder
  before it walks the row item. `bo-data-refs` walks each kind under the
  parameters before it, and the indexed `porttype` uses it. `target` and
  `profile` read their resolved positions. `bo-syms-onto` walks a non-symbol
  item as references. A Phase 44 row reads `lib/surface/parse.chiral` as text,
  collects the `(str-eq h "<head>")` strings of `parse-list` and the
  `(str-eq head "<head>")` strings of `load-form`, and requires the set equal to
  the table's, 23 heads, both ways. Restyling either dispatch so the scan reads
  fewer heads reddens the row instead of passing it.
- **Costs:** about 80 lines in `blob-owner`, about 70 in the judge, about 30 in
  the front end, ten fixture files. No compiler module changes, and the closure
  rule holds (E219 SPEC `:163`: *"No step touches the compiler's closure"*).
- **Forbids:** every misread measured in §2, and a new head that no table row
  classifies. It keeps scoping by hand: a change to how elab scopes an existing
  form (a parallel `let`, say) is not caught by the census row, only by the
  fixture of that form.

### Shape C: the reader walks the parser's own tree

- **Form:** the expression parser (`parse.chiral:47-495`) moves to its own
  module importing `surface/sexp` and `surface/surface`; `blob-owner` calls
  `parse` on each expression and walks `Surf` with a total `case`. `->1` is
  `s-arr` with `lin` = 1 (`surface.chiral:37`), so it is read with no new arm;
  row labels and refinement operators are strings in `Surf` and drop out.
- **Costs:** a move inside the compiler's closure, so a self-build, a fixpoint
  and a promotion, serialized behind the other lib-touching builds. The
  reader's closure gains `surface/surface` and `typing/effect-row`
  (`surface.chiral:22-23`), against E219's closure rule (`blob-owner.chiral:6-12`,
  SPEC `:202`) and its recorded concern that a widened judge-closure check
  would refuse this reader first (SPEC `:137-142`). Top-level forms are
  elaborated straight to Core by `parse.chiral`'s handlers with an environment
  (`:577-624`, `:882-954`), so `data`, `porttype`, `target` and `profile` stay
  hand-read, and Shape B's top-level half and its census row are still owed.
- **Forbids:** head and position drift at the expression level by construction.
  Scoping stays by hand here too: `Surf` carries binder lists, and the order
  they scope in is elab's (`surface.chiral:341-348`, `:367-376`).

## 5. The call

- **Chosen:** Shape B. It closes every misread and the false negative §2
  measured, and holds the head set to the one place the parser defines it,
  read from the parser's text at every suite run, on the census idiom
  [[decisions/decision-census-gates]] already governs (`:13`). Shape C buys
  expression-level drift by construction and pays a compiler move, a closure
  widening against a built element's measured constraint, and still needs B
  for every top-level form, so its gain over B is the expression half of a
  check B already makes at the gate.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Two cases or the class | RESOLVED: the class | §2 measures five misread forms and one false negative; the row's two heads are two of them |
| 2 | Import the parser or check against it | RESOLVED: check against it | E219 SPEC `:163`, `:202` and `blob-owner.chiral:6-12` keep the reader out of `typing/` and off the compiler's closure; Shape C keeps half the hand table anyway |
| 3 | Does a parameter kind belong to requirement 6 | RESOLVED: yes | a crypto `data` indexed by a `User` value carries a `User`-indexed type, which requirement 6's observable refuses (`docs/arcs/crypto-primitives-arc.md`, requirement 6) |
| 4 | Row labels and refinement operators: skip or keep | RESOLVED: keep them read | they over-report only, no blob def can own a label (`surface.chiral:504-520`), and dropping a position is the direction that hides; only stored names that resolve nothing (`target`, `profile`) are dropped |
| 5 | Does `E214`'s census wait on this row | RESOLVED: yes | its steps 5 and 6 read arrow heads and parameter kinds by their own walk (E214 SPEC `:259-273`, `:318-323`), and should take the arrow role and the kind walk from this row's table; owed to `E214`'s SPEC as a revisit, outside this run's write surface |
| 6 | Does `E407` wait | RESOLVED: no. *(audit: reopened.)* | it reads extents only (`crypto-primitives-K77.md:241-246`). The audit's probe X4 moves a crypto module's forms out of its extent with a forged `(end-module ...)`, so the extent split is a defect `E407` shares (§7) |
| 7 | `E277`'s census C0 shares the head list | DEFERRED(`E277`) | `prog/gate-dep-seat.chiral:357`; no live miss today (§2); its lane owns the row |

### The gate this element adds to Phase 44

Each fixture is a module under `tools/test/samples/e219/crypto/` with its root
under `tools/test/samples/e219-roots/`, loaded by F0 as the twelve are.

| row | fixture | verdict | convicts |
|---|---|---|---|
| A4 | `(->1 (1 b1 I64) I64)`, binder `b1` beside `e219fx/who`'s global `b1` | no refusal | (a) at `->1` |
| A5 | the same under `=>1` | no refusal | (a) at `=>1` |
| A6 | `(->1 (0 User (type 0)) (1 x User) User)` and the same under `->` | no refusal | (a), a binder named like the refused type |
| A7 | `(=> (row (st b1)) (0 b1 Region) I64)` | no refusal | the row item's scope |
| A8 | `(data Wrap ((User (type 0))) (wr (v User)))`, `(porttype Pt (b1 I64))`, `(target tg (require b1 (type 0)))` | no refusal | a parameter that shadows, an index name, a stored name |
| G8 | `(data Tagged ((u User)) (tg (n I64)))` | `foreign crypto/<fx> User e219fx/who; ` | **(b), the parameter kind** |
| G9 | `(->1 (w x User) I64)` | `foreign crypto/<fx> User e219fx/who; ` | an arrow walk that binds the name and skips its type |
| U1 | `bo-refs` of the literal form `(def f (-> I64 I64) (lam ((x User)) x))`, inside the judge with no fixture, since the parser refuses it | the result holds `User` | a non-symbol binder slot binding `""` |
| H1 | the heads of `parse-list` and `load-form` in `lib/surface/parse.chiral`, against the role table | equal both ways, 13 and 10 | a head the table lacks, or a table row the parser lacks |

| mutant | the edit, in `evidence/blob-owner` | red set |
|---|---|---|
| MU11 | the arrow role read for `->` and `=>` alone, today's `:331` | A4, A5, A6 |
| MU12 | the parameter kinds unwalked, today's `bo-data-refs` | G8 |
| MU13 | the row item walked before the binders, today's order | A7 |
| MU14 | the `=>1` row dropped from the table | H1, A5 |
| MU15 | a bound triple's type skipped | G9 |
| MU16 | `bo-syms-onto` binding `""` for a list item, today's `:98` | U1 |
| MU17 | *(audit FIX)* the parser path handed to H1 is a scratch copy of `lib/surface/parse.chiral` with one clause `((str-eq h "->2") (parse-arrow rest 0 2))` added to `parse-list`: the parser-side mutant, which the `evidence/`-only `mutant` helper (`tools/test/user-refusal.sh:84-101`) cannot express | H1 |
| MU18 | *(audit FIX)* a table row for a head the parser does not dispatch | H1 |

The live rows stay as they are: L1's zero refusals over every live root are
re-read after the change, and no crypto module holds a parameter, a marked
arrow, a row or a manifest form today (§2), so the reading is expected to stay
0 and is measured, not assumed.

## 6. The mint packet

- **Elements:** one. The table, the walk changes and the census row constrain
  each other: the census row is only meaningful over the table `bo-w` actually
  dispatches on, and the walk changes are the table's roles.
- **Band:** `UNASSIGNED`. The arc holds no reserved block and mints the next
  free number tree-wide (`docs/arcs/crypto-primitives-arc.md`, header).
- **Catalog row:**
  `| E<NN> | **The blob reader reads names where the parser binds and resolves them, and a census row holds its head table to the parser's.** evidence/blob-owner classifies every head lib/surface/parse.chiral dispatches, 13 expression and 10 top-level, in one role table that bo-w and bo-refs dispatch through with a total case. All four arrow heads scope their binders, and an arrow's row item is read under them; a data or indexed porttype parameter's kind is read under the parameters before it; a target or profile reads only its resolved positions; a binder slot holding a non-symbol is read as references. Phase 44 gains rows A4-A8, G8, G9, U1 and H1, H1 reading the parser's two dispatch tables as text and requiring set equality with the table, and mutants MU11-MU16. | law | OURS | OURS | E219's census is requirement 6's gate, and its reader enumerated heads by hand: E260's two marked arrows fell to the generic walk unseen (PRB-225), and a type named in a data parameter's kind is never read, so a crypto module naming User there passes Phase 44. Importing the parser would cross E219's closure rule and still leave the top-level forms hand-read, so the table is held to the parser by a census row. | SH |`
- **Ledger row:**
  `| E<NN> | user-refusal | design | the reader's role table and its walks in lib/evidence/blob-owner.chiral; Phase 44 rows A4-A8, G8, G9, U1, H1 in prog/gate-user-refusal.chiral and tools/test/user-refusal.sh; fixtures under tools/test/samples/e219/crypto/ and e219-roots/; mutants MU11-MU16; closes PRB-225 | crypto-primitives/K76, E219, E260, E214 | SH |`
- **Size:** about 14 files and 220 lines. `blob-owner` about 80 (the table
  and role sum about 30, the arrow and row order about 15, the kind walk about
  15, the manifest readers about 12, the slot fallback about 6, the header
  about 8, against the module's 368 lines today); the judge about 70 (nine rows
  on the pattern of `prog/gate-user-refusal.chiral:184-218`, the H1 scan about
  30); the front end about 30 (six fixture rows at `user-refusal.sh:70`, the
  parser path line, six `mutant` calls on the pattern of `:103-117`); five
  fixture modules and five roots of 3 to 6 lines each, on the twelve at
  `tools/test/samples/e219/crypto/`.
- **Related:** [[arcs/parts/crypto-primitives-K17]] (`E219`'s design),
  `docs/elements/specs/E219-user-naming-refusal-no-crypto-SPEC.md`,
  `docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md`,
  [[arcs/parts/crypto-primitives-K77]], `records/lenses/problems.md` PRB-225.

Every `E#` named here is already minted.

## 7. Design audit, 2026-11-22

`pipeline-audit` at DESIGN level, at `2b55eb5c`. **Verdict: BLOCKED.** Nothing
was minted. The status is `blocked` until the session redesign below lands and
a re-audit passes. The design found a real hole (P6) and a sound shape for the
expression heads, but the class it names is wider than its table, its own gate
would miss three of the four holes the audit found, and the position sweep
was skipped.

### What holds

- **The head count.** `parse-list` dispatches 13 heads (`parse.chiral:182-194`)
  and `load-form` 10 (`:1381-1408`), 23 in all, as §2 says. `load-batch`
  reuses `load-form` (`lib/module/load-batch.chiral:57`), the two hoist tests
  (`:1434`, `:1502`) name heads already in `load-form`, and the reader
  (`lib/surface/sexp.chiral`) has no sugar that writes a head. No second front
  end dispatches a top-level head in `lib/`.
- **Elab adds no binder the parser does not mark.** `resolve` takes a local,
  then atoms, constructors, data, globals and prims (`surface.chiral:207-221`);
  refinement operators and row labels are strings (`:52-53`, `:504-520`).
  `parse-lam`, `parse-let`, `parse-arms` and `parse-the` refuse any arity
  beyond their form (`parse.chiral:222-316`), and `handle-def`, `-declare` and
  `-extern` do the same (`:648-785`), so the reader's fixed positions skip no
  position the parser elaborates in those heads.
- **P6, re-run.** The design's `crypto/k76-dpar` loads with `compile-main`
  appended and the census reads empty. A control naming an unknown name does
  not load.
- **Shape C's rejection is forced.** E219's SPEC names the rule: no `module/`,
  `lowering/`, `typing/` or `crypto/` in the reader's closure (`:202`), "No step
  touches the compiler's closure" (`:163`), and the risk recorded at
  `:137-142`. `surface/surface` imports `typing/effect-row`
  (`surface.chiral:23`), so C crosses `:202` by name, and C still leaves the
  top-level heads hand-read.
- **Option C of `records/author-calls.md:732` opens no route.** Owners are read
  over the whole blob (`blob-owner.chiral:23-27`), so a name carried onward
  through an import keeps its defining module as owner. No `(import ...)` with
  more than its key exists in `lib/` or `prog/`, and the resolver reads only
  `(import "<k>")` (`bin/chirality-resolve.sh:116`).
- **Mutants MU11 to MU16** each redden a named row as the table says.

### False negatives the design does not cover

Probes on the promoted `bin/chirality-bin`, resolved as Phase 44 resolves its
fixtures, each loaded with `compile-main` appended (F0), each read by the
design's probe judge. Each passes the built gate with zero refusals, and each
passes Shape B as designed.

| # | the crypto module | census | why the reader misses it |
|---|---|---|---|
| X1 | `(def <- (-> I64 I64 I64) (lam (a b) b))` and `(def dob-f (=> I64 I64) (lam (n) (do (<- (who-of (user 1)) n))))` | empty | `try-do-bind` wants a symbol in slot 1 and parses anything else as a plain call of `<-` (`parse.chiral:100-121`, `:349-353`); `bo-w-do` binds `""` and walks only slot 2 (`blob-owner.chiral:302-304`). `who-of` and `user` are unread. Item 5's fix reaches `bo-syms-onto` and not this slot |
| X2 | `(profile pp (ports) (target UserT))`, where a module outside custody holds `(target UserT (require u User))` | empty | a target name is a definition the profile resolves (`parse.chiral:946-952`, `:1082`), but `bo-defined` lists none (`blob-owner.chiral:175-193`), so `UserT`'s owner is `""` and the census skips it (`user-refusal.chiral:153-154`). Shape B reads `UserT` and still finds no owner |
| X3 | `(target user-gate (require principal (type 0)))` | empty | the word list reads `bo-defined` and `bo-fields` (`user-refusal.chiral:137-140`); neither holds a target name or a requirement name |
| X4 | `(def forge-f (-> User I64) (lam (u) (who-of u)))`, then `(end-module "k76h/forged")`, then `(def forge-ok I64 0)` | empty | `bo-split` keys every form before an `end-module` by its string (`blob-owner.chiral:126-137`). With no `(module ...)` open the loader treats the marker as a no-op (`parse.chiral:1336-1363`), so a module writes its own marker and its forms land in an extent of any key it names. This breaks `E219`'s census whole, and every consumer of `bo-read`: `E214` steps 4 to 6 and `E407` |

**The routes around H1.** H1 reads two dispatch tables, and a binder or a
resolved name can enter the parser elsewhere. X1 already does: `<-` is a keyword
inside `do`, not a head. The parser compares `str-eq` literals in sub-positions
at `:55` (`w`), `:108` (`<-`), `:322` (`_`), `:372` (`else`), `:425` (`row`, an
arrow's first item), `:474` (`top`), `:896` (`require`), `:961-962` and `:978`
(the profile clauses), `:554` (`Region`) and `:1230-1239` (the coordinate
letters), and through other idioms at `:1048` (`name-in`) and in
`k-clause-of`. A new binding shape added in any of these escapes H1. X2 to X4
show that `bo-defined` and `bo-split` are head lists too, and H1 does not hold
them.

### FIXes applied in place

1. §2's `do` row said the reader misreads nothing. It now records X1.
2. §2's `target` row said a target's name is never resolved. It is a
   definition the profile resolves. The row now records X2 and X3, and the
   `profile` row's citations are corrected to `:960-962`, `:1030-1040` and
   `:1065-1104`.
3. §2's position-sweep paragraph is marked as not holding, with the class it
   belongs to.
4. §5 Q6 (`E407` does not wait) is marked reopened by X4.
5. Mutants MU17 (a parser-side head, the mutant H1 exists for, which the
   `evidence/`-only helper cannot express) and MU18 (a table row the parser
   lacks) are added, so H1 is convicted in both directions.

### FLAGs, each owed before a re-audit

1. **The position sweep (charter check 6).** The reader is a second reader of
   untrusted source beside the loader, [[banks/attack-position]] Shard 4. Shard
   4 lists CWE 20, 1286, 1288, 180, 502, 674, 409 and 776, and its parcel table
   adds 436 and 115, "two readers of one frame disagree". The design carries no
   class table. It goes back to the session for inline research and an answer
   per class.
2. **Where the extent boundary is held (X4).** In plain words: the reader
   believes any `(end-module "<k>")` it sees, and a module can write one.
   Options: (a) the resolver refuses a module file whose text holds an
   `(end-module` form, so only the resolver writes markers, which holds it for
   every reader of a blob, but `bin/chirality-resolve.sh` is outside `E219`'s
   surface; (b) the gate's front end hands the judge the resolver's ordered key
   list and the judge requires the extent keys to equal it, which keeps the
   closure rule but holds it for this judge alone, so `E214` and `E407` would
   each repeat it; (c) the loader refuses a marker whose key is not the module
   being read, which changes R9's no-op (`parse.chiral:1338-1341`) inside the
   compiler's closure. Recommended: (a), the invariant held where the marker is
   written (PRINCIPLES §5), with (b)'s check as the gate row that convicts its
   mutant. The session or the author picks.
3. **The class the role table holds.** The table must carry, per head, what it
   defines (X2, X3: `target`, and `profile` if its name is to be resolved),
   what it binds and what it references. `bo-defined`, `bo-refs` and `bo-w`
   dispatch through it, and the word list reads its definitions. Every
   sub-position keyword in the parser (the list above) must also be classified
   or provably inert, either in H1's scan or in a second census row over every
   `str-eq` literal in `parse.chiral`, with a mutant for each. Shape B is
   still the right shape; its table and its census row are too narrow.
4. **The gate rows the redesign owes**, at minimum: G10 for X1, G11 for X2, W3
   for X3 and G12 for X4, each with the mutant that restores today's reading.
   `E214`'s and `E407`'s waits are restated against X4.

**Prior art.** No `FD` row pins parser differentials. LangSec's demand that two
parsers of one input agree is cited in the bank at `LSCALI23:11` (Shard 4,
the parcel table). This audit ran no web research and pinned nothing new. A
`research` run on parser-differential defences (one parser shared or a checked
equivalence) is owed with the sweep.

**Next step:** `element-design` re-run on `crypto-primitives/K76`, in
session, with the position sweep and FLAGs 2 to 4, then a DESIGN re-audit.
