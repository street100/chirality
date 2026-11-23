---
node: decision-reference-list-rederived
layer: decision
related: [records/author-calls, records/findings, arcs/crypto-primitives-arc, crypto-primitives-K76, certificate-discipline, decision-split-checker, decision-self-verification, split-role, evidence-and-split]
status: superseded
updated: 2026-11-22
---

# Decision: the user-naming judge derives the reference list itself, from the installed terms printed whole

⚑ **Superseded 2026-11-22 by its adversarial check, which narrowed the call: `records/author-calls.md:832`, §7 below.** (b) as stated names one printer and argues from the properties of another. `pp-term`, the printer `E181`'s rule points at, prints every name as a bare symbol with its namespace dropped, flattens application spines, and shares spellings with names a module may define; its output is not a fixed-arity language and a table over it is held to `pp-term`'s code, not to `Term`'s declaration. Measured: a foreign data type spelled like a crypto global passes the K76 probe judge with no refusal (probe tag2). Two forms stand: (b-ctor), a constructor-form print of the whole installed Sig with its table held to every declaration, which is a second walk over `Term` beside `pp-term`; and (b-pp), `pp-term`'s source form with blob-wide refusals closing what it conflates. The text below is the reconcile run's, kept as it was.

Derived 2026-11-22 under `.planning/protocol/reconcile.md`, verdict `DISSOLVED`,
for `records/author-calls.md:832`. Measured at `393bd8c6` on the working tree as
found. `status: draft` until the adversarial check runs; the author keeps a veto.
Ledger-lint check AK was not re-run by this run (the dispatch forbade the linter).

## 0. The fork

`crypto-primitives/K76`'s Shape D (`docs/arcs/parts/crypto-primitives-K76.md:237-332`)
has the loader write one record per top-level form, and a judge outside the
compiler's closure census it. The judge can check that the record covers every
form and that owners add up. The question: what holds the record's list of
references complete, so a name the loader resolved and did not list cannot pass
(§8 FLAG 1, `docs/arcs/parts/crypto-primitives-K76.md:727-766`).

| | option |
|---|---|
| (a) | trust the producer's reference walk; every field of every installed sum gets a gate row and a mutant; the residue a named limit |
| (b) | the producer prints each installed term whole; the judge reads the print against a fixed table of heads and arities held to the sum's declaration and collects every name itself; the producer is trusted to print |
| (c) | the loader records a role for every symbol occurrence of the datum; the judge refuses a symbol with none |
| (d) | two independent producers of the reference list must agree: the record and the old text reader repaired, or a second elaborator |
| (e) | the judge checks the record against the emitted artifact's names |
| (f) | import scope (`E331`) makes custody types unnameable from `crypto/`, so the loader refuses and the census is a second witness |
| (g) | a role-free lexical census: refuse any symbol of a crypto extent's text that spells a name owned outside the allowed set, whatever its position |
| (h) | the trusted kernel refuses a crypto-coordinate global whose terms name a type from above custody |

(a) to (c) are the row's; (d) to (f) the dispatch's; (g) and (h) this run's.
Each is a complete answer, so none is refused at step 1 as an improper split.

## 1. The ground

- **§5's predicate** (`PRINCIPLES.md:150-158`): agreement is for where proof runs
  out; *"A single source of truth is right when the thing is provable"*. The
  set of names an installed term carries is a total function of the term, so it
  is decidable and re-derivable. The bank says the same: where proof can run,
  evidence is a re-checkable certificate, not agreement
  (`docs/banks/evidence-and-split.md:60-65`). T1's catch: the writers must be
  independent (`PRINCIPLES.md:173`).
- **§1's predicate** (`PRINCIPLES.md:44-50`): a model that covers the whole
  surface; *"The fix is never a longer denylist"*.
- **§4's predicate and limit** (`PRINCIPLES.md:124-143`): the safe shape is the
  cheap one; where a conservative check cannot see safety, the tax lands on safe
  code.
- **§6's regularity clause** (`PRINCIPLES.md:222-224`): every rule, tool and
  check earns its keep or is cut.
- **The check is re-derivation** (`docs/definitions/certificate-discipline.md:19-29`,
  draft): a test is gameable, a certificate is re-run.
- **Producers are trusted for nothing** (`docs/decisions/decision-split-checker.md:56-59`,
  settled; `docs/decisions/decision-self-verification.md:168-170`, draft); the
  trusted core stays minimal (`docs/decisions/decision-split-checker.md:49-55`,
  `:61-62`); agreement's legitimate residue is the bootstrap floor, hardware,
  proof-less solvers and differential testing as CI (`:110-114`).
- **Gates judging compiler output** (`records/author-calls.md:545`, ruled): a
  native judge built by the promoted binary, whose import closure holds no
  module that defines what it judges; the gates claim against error only.
- **E219's trust today**: the promoted binary and `surface/sexp`, a
  compiler-closure reader, admitted under `:545`
  (`docs/elements/specs/E219-user-naming-refusal-no-crypto-SPEC.md:137-142`);
  the closure rule, no `module/`, `lowering/`, `typing/` or `crypto/` import
  (`:202-203`).
- **One term printer** (`lib/surface/pretty.chiral:12-15`, `E181`, built;
  `docs/decisions/decision-lane-split.md:142` for Lane B): a second printer over
  `Term` is the duplicate-owner defect.
- **Enlarging the trusted base is the author's** (the row; `.planning/protocol/reconcile.md`
  §Which calls it runs on). An option that needs it is eliminated by a standing
  constraint or by domination, or left for the author; it is never chosen here.
- **Sources, all pinned.** FD-175 (`records/findings.md:5590`): proof-carrying
  code, the receiver checks and the producer is never trusted. FD-20
  (`records/findings.md:205`): TAL's safety is checkable independently of the
  compiler (TALTR:54), and a target-only check names no source term. FD-200
  (`records/findings.md:5931`): GHC Core Lint re-type-checks the IR the compiler
  emits. FD-55 (`records/findings.md:1515`) and FD-20: translation validation
  relates two programs per run, with a validator holding both semantics. FD-67
  (`records/findings.md:2322`, `:2377`): two parsers' agreement is decidable for
  deterministic context-free grammars, and parse-tree agreement for fully
  parenthesized ones.

## 2. Measured, 2026-11-22

| what | measured | where |
|---|---|---|
| the installed term sum | `Term`, 17 constructors; auxiliaries `Seat`, `RfAtom`, `REnt`, `KArm`, one constructor each | `lib/surface/syntax.chiral:14-40` |
| the elaborator's sum | `Core`, 17 constructors, with `CEnt`, `CAtom`, `CArm`; `core->term` maps it total | `lib/surface/surface.chiral:56-76`; `lib/module/loader.chiral:33-58` |
| where a name sits in `Term` | only in declared `Str` fields: `t-global.n`, `t-prim.n`, `t-primty.n`, `t-con.dn`, `t-con.cn`, `t-tcon.dn`, `karm.cn` (seven names); `rent.label`, a label found in the fixed table (`lib/surface/surface.chiral:504-520`); `t-lit-s.v`, a literal. No position takes a keyword or a binding shape: a typed sum's positions are its fields | `lib/surface/syntax.chiral:22-40` |
| installed decls beside terms | `TargetDef` keeps its requirements; `Profile` keeps its ports and target | `lib/typing/kernel.chiral:68-69` |
| who builds a name-bearing node | `resolve` alone (`lib/surface/surface.chiral:212-220`), rebuilt with arguments at `:314-315`; a case arm's constructor at `:396`; one desugar literal, `carm "unit"`, at `:421` | grep for `(c-global`, `(c-tcon`, `(c-con `, `(c-prim`, `(carm ` over `lib/surface/` and `lib/module/` |
| the one term printer | `pp-term`, 17 arms, no `_`; tags each token `term-name`, `term-var`, `term-kw`, `term-lit`; binders invented under a prefix no free name collides with; prints `t-con` as its `cn` alone and omits a plain row | `lib/surface/pretty.chiral:22-24`, `:300-370`, `:372` |
| the emitted artifact | no sections and no symbol table (`readelf -S`: "There are no sections in this file"; `e_shnum = 0`); probe 6, probe X2 and probe X3 compile to byte-identical images, 78,207 B, sha256 `aba8bc91` | scratch `K76-audit/out/`; `lib/lowering/x64/elf.chiral:56` |
| the probes' imports | probe 6's crypto module imports `prelude/prelude` alone; probe X1's and probe X4's import `e219fx/who`; probe X2's imports `k76h/holder`, whose target names `User` | scratch `K76-audit/fx/` |
| a linear printer | a probe asking whether a field bound at quantity 1 and dropped refuses did not answer in 60 s; dropped, unmeasured | scratch `call832-reconcile/` |

## 3. Eliminations

| option | removed by |
|---|---|
| (a) | **Dominated by (b), and the author's.** Every failure (b) admits (a field printed wrong, §5 attacks 1 and 2) has its analogue in (a)'s walk (a field walked wrong), and (a) adds one (b) lacks: the choice of which fields are references is made inside the producer, in code beside the loader, where the judge cannot re-run it. That is a comparison where `docs/definitions/certificate-discipline.md:25-29` asks a re-derivation, and a producer trusted for something (`docs/decisions/decision-split-checker.md:56-59`). Its per-field rows convict by fixture, the gameable kind (`:23-24`). Cost by count is comparable: a row per field of every installed sum against one table row and one fixture per constructor, and `pp-term` already exists. An option that buys more trust for no assurance is not left for the author |
| (b) | survives |
| (c) | **The author's, and its one gain is an interim.** A role label is a claim the judge cannot re-run without the surface grammar, which the closure rule bars (`docs/elements/specs/E219-user-naming-refusal-no-crypto-SPEC.md:202-203`) and the first design died of (`docs/arcs/parts/crypto-primitives-K76.md:525-641`), so the trusted base gains a semantic label at every site where the parser consumes a symbol, a set held to code and not to a declaration (§7's routes around H1, `:579-588`). On references it is dominated by (b), which re-derives what (c) asserts. Its one gain, a name the elaborator resolves and drops (RD1), is closed by `E331` once built (§4), so (c) would cover a window and then earn nothing: an interim, which `.planning/protocol/reconcile.md` §Proper or not at all refuses, and a mechanism §6's regularity clause cuts. It is also the largest change inside the compiler's closure (`docs/arcs/parts/crypto-primitives-K76.md:758-762`) |
| (d) | **§5's predicate fails.** The reference set of an installed term is decidable, so one source is right (`PRINCIPLES.md:155-158`) and agreement is reserved for the unprovable (`docs/banks/evidence-and-split.md:60-65`; `docs/decisions/decision-split-checker.md:40-43`, `:110-114`). The repaired text reader and the loader share an author, T1's catch (`PRINCIPLES.md:173`), and that reader is Shape B′, removed by §1's denylist clause (`docs/arcs/parts/crypto-primitives-K76.md:220-228`). FD-67's decidability line covers parse trees of a parenthesized grammar; which symbols bind and which refer is scoping, outside it, so the two readers' agreement is not even decidable. A second elaborator is a second formulation of a producer, a new ambition, and N is the author's (`docs/decisions/decision-self-verification.md:64-68`, `:337-348`). Differential testing stays admissible as CI, beside the gate |
| (e) | **Measured.** The image has no symbol table, and probe 6, probe X2 and probe X3 emit byte-identical images (§2): types are erased, and the gate's subject is a type from above custody. A check against the image sees none of them. FD-20: a target-only check names no source term |
| (f) | **Partial coverage, and still the loader.** Import scope alone refuses **probe 6** of the four built misses: its crypto module imports only `prelude/prelude`, so `User`, carried in by the root, is invisible and refuses as `r-unimported` (`docs/elements/specs/E331-import-scope-SPEC.md:17-22`). It does **not** refuse **probe X1** (the module imports `e219fx/who` itself, so `who-of` and `user` are visible; an added census over crypto import forms would refuse that import), **probe X2** (a profile's target resolves against the Sig, outside `E331`, `:36-37`; no import is needed to name it), or **probe X3** (no foreign name at all; the word census holds it). Probe X4 is `records/author-calls.md:830`'s. The reach the redesign measured (`capability/secret` imports `ports/ports`, `docs/arcs/parts/crypto-primitives-K76.md:135-142`) is a reference by value through an allowed def's body, which import scope does not see from the crypto module. And it moves the trust to `resolve`'s refusal, which is the loader. Kept as a second witness, §4 |
| (g) | **§4's limit and E219's binder rule.** A crypto module would refuse for spelling, as a binder, any name some other module in the blob defines, so its acceptance turns on its consumers' names; the first design measured exactly these refusals (probes 1 to 3 and 7 to 9, `docs/arcs/parts/crypto-primitives-K76.md:102-110`), and E219 requires binders skipped (`docs/elements/specs/E219-user-naming-refusal-no-crypto-SPEC.md:147`) |
| (h) | **The trusted core stays minimal.** Module policy in `kernel-spec` enlarges the frozen judgment (`docs/decisions/decision-split-checker.md:49-55`, `:61-62`; `docs/decisions/decision-reflective-floor.md:27-31`), and E219's closure rule keeps the judge out of `typing/` |

## 4. The surviving option, (b)

- **The form.** The producer prints every term each form installed, whole, and
  the installed decls (`DataDecl`, `TargetDef`, `Profile`, the global and prim
  pairs) beside them. The judge reads the print with `surface/sexp` against a
  fixed table: per head its arity and, per field, its kind (a term, a list, a
  name in a namespace, a label, a literal). It collects every name field itself
  by a table-driven walk, refuses an unknown head or a wrong arity, and runs the
  census of `docs/arcs/parts/crypto-primitives-K76.md:290-295` on what it
  collected. The loader decides nothing the census reads beyond the terms it
  installed, which are the terms the kernel checks and lowering compiles.
- **Why it stands.** The judgment's every semantic step, which field names
  what, is re-run outside the compiler's closure, as proof-carrying code,
  TAL and Core Lint re-check the emitted artifact and never the producer's
  claim (FD-175, FD-20, FD-200). The trust it adds is syntax in the written
  direction, a printer, the kind E219 already holds in the read direction
  (`docs/elements/specs/E219-user-naming-refusal-no-crypto-SPEC.md:137-142`)
  under `:545`. The print is a fully parenthesized fixed-arity language, the
  class FD-67 puts agreement in.
- **The table is held to a declaration, and the adversary cannot extend it.**
  `Term` has 17 constructors with names in seven declared fields (§2). A
  set-equality row between the judge's table and the `(data Term ...)` form at
  `lib/surface/syntax.chiral:22-40` (constructor, arity, field types, read by
  `surface/sexp`) reddens on a new constructor or field, both ways, and the
  judge refuses an unknown head meanwhile. The surface grammar's sub-position
  conventions do not exist in the sum. Where the print is `pp-term`'s source
  form, its own conventions (the binder triple, the row item, invented binders)
  are a printer's output, which the crypto module's author cannot change; that
  author controls only names and literals in fixed fields. The first design's
  hole was a table held to a parser that reads adversary text. This is H1 moved
  to where it cannot be routed around.
- **The printer.** `E181`'s one-printer rule (`lib/surface/pretty.chiral:12-15`)
  points at `pp-term`. Its tags already classify every token per constructor
  arm. It is not whole as it stands: it prints `t-con` by `cn` alone and omits a
  plain row (§2). The SPEC shows each elision carries no name (a constructor's
  home is fixed by the constructor, and `E331` refuses a constructor with two
  visible owners), or it prints whole by an exception to the rule argued in the
  open.

## 5. Attacks run on the survivor

1. **A field printed in another's place** keeps arity and loses a name. The
   residue (b) shares with every Shape D option. Convicted by one fixture per
   constructor with a distinct foreign name in every name and subterm field,
   held to the declaration by the set-equality row; `pp-term` already carries
   Phase 18. Unmeasured closure: a printer whose fields are bound at quantity 1,
   so the kernel refuses a dropped or doubled field (probe dropped, §2).
2. **A list element dropped** keeps arity. One list printer; fixtures with
   multi-element lists in every list field; its mutant.
3. **A term filed under the wrong form or extent** (the stamp). Outside this
   call: every Shape D option has it. Owed to the redesign as a grammar-free
   cross-check: each name an entry installs or references is spelled in that
   form's datum or is in a fixed desugar table (`carm "unit"`,
   `lib/surface/surface.chiral:421`), and the entries partition the printed
   final Sig.
4. **RD1, a name read and dropped before install.** (b) does not see it. For a
   name `resolve` reads, `E331` refuses it at resolution, before any drop,
   unless visible, and a census over crypto import forms bounds what is
   visible: the import form is one head, refused at load when malformed
   (`docs/elements/specs/E331-import-scope-SPEC.md:62`). A Sig-resolved name is
   stored in the installed `TargetDef` or `Profile` (§2). A name that resolves
   nothing names nothing and is worded. Until `E331` lands, RD1 is a named limit
   owned by `E331`, which K76 already sequences (`docs/arcs/parts/crypto-primitives-K76.md:787-790`).
   The SPEC measures each `elab` arm for a resolved subterm it drops
   (`lib/surface/surface.chiral:274-292`, 15 `Surf` arms).
5. **Is this H1 again?** Tested above: names sit only in declared fields, and the
   judge's input is printer output. No keyword or binding shape is adversary
   input.
6. **A name equal to a printer keyword** (`pp-term`'s source form): the judge
   refuses a blob that installs a name in the printer's keyword vocabulary.
7. **Does (b) enlarge the trusted base?** It adds a printer; it trusts the
   loader for no reference. The installed terms are the program's meaning, the
   same terms the kernel checks, so reading them trusts the elaborator for
   nothing a gate could check otherwise. Whether this counts as an enlargement
   in the author's sense is the veto's to say.
8. **The source relation** (FD-20, translation validation). (b) checks the
   meaning; the text-to-meaning relation is RD1, attack 4.
9. **A desugar name in an installed term not spelled in the text**: the owner
   check resolves it to the builtin table or its installing extent.

## 6. What it leaves open

- **`crypto-primitives/K76`'s redesign**: §8 FLAG 1 cites this note; Shape D's
  item 2 becomes the judge's walk over the printed terms; the printer (`pp-term`
  with its elisions measured, or a whole print argued against `E181`'s rule);
  the table and its set-equality row; one fixture per constructor (attacks 1
  and 2); the attribution cross-check (attack 3); RD1's line and owner; record
  size and self-build cost under FLAG 2.
- **A stronger tier**, not taken: the compile reads the printed record back, so
  the print is the program and attacks 1 and 2 close. A pipeline change in
  another lane; `docs/definitions/certificate-discipline.md:58-64` asks the tier
  named.
- **`E331`** as the second witness for every name `resolve` reads, with a census
  over crypto import forms; the sequencing is FLAG 4's.
- **Owed research, not load-bearing here**: how architecture and dependency
  checkers that read compiled artifacts in place of source (bytecode constant
  pools) treat erased names. No `FD` row pins one. The pinned rows above decide
  the fork's shape; the `research` run K76 §2 carries should take this
  question.

## 7. The adversarial check, 2026-11-22

Run under `.planning/protocol/reconcile.md` §What keeps a dissolution honest, on
the working tree at `8f22a265`. Probes in the session scratch `call832-check/`:
`run.sh` is the K76 re-audit's harness copied (the resolver, `bin/chirality-bin`
with `compile-main` appended, then the K76 design's probe judge), over fixtures
in `fx/` and `roots/`. Every probe answered in seconds. No printer was run: the
reconcile run's printer probe timed out and none was re-tried. Verdict:
**NARROWED** to (b-ctor) and (b-pp), below.

### Attacks on (b)

| # | attack | what ran | outcome |
|---|---|---|---|
| 1 | the installed structure is wider than `Term` | read `lib/typing/kernel.chiral:241-251`, `:68-70`, `lib/surface/data.chiral:32-34` | **Lands; a condition.** The Sig has nine registries: globals (name, type, body), prims, `DataDecl`s (name, param `Term`s, `Ctor`s of `Field`s), linear atoms, linear datas, `TargetDef`s, `Profile`s, module kinds and sheets. Of the built misses, **X1** sits in a global's body, a `Term`, and is reached. **Probe 6**'s kind is a `Term` inside `DataDecl.params`, reached only if `DataDecl` is printed and tabled. **X2**'s `UserT` is `Profile.target`, a `Str` field of a non-`Term` sum (`lib/typing/kernel.chiral:69`), and `Profile.ports` and `Profile.memory` are names too. **X3**'s names are `TargetDef.name` and requirement names, `Str` definitions, held by Shape D's word census over the text and not by any print. §4 says the decls are printed beside the terms, but its set-equality row, its 17-constructor table and its "names only in seven declared fields" are `Term`'s alone. A 17-constructor table reaches X1 and probe 6's inner term, and neither X2 nor probe 6's container |
| 2a | what `pp-term` drops or conflates | read `lib/surface/pretty.chiral:303-442` | **Lands.** (i) `t-con`'s `dn` is never printed (`:344-347`). (ii) The namespace of every bare name: `t-global`, `t-prim`, `t-primty`, a nullary `t-con`, a nullary `t-tcon`, a row entry's label and an arm's constructor all print as one bare symbol under one tag, `term-name` (`:337-339`, `:346`, `:350`, `:385`, `:425`). (iii) Spines are flattened (`:397-401`): an application has no head keyword and any arity, and `(C a)` is a `t-con` with an argument or a `t-app` of a nullary `t-con`. (iv) A row prints its entries and then its variables in one list (`:367-370`, `:378-386`), so an entry `(l a)` and a variable that applies a global `l` print alike. (v) A plain row is carried by the arrow token and binders are invented under a safe prefix; both are lossless, but telling a bound token from a free name needs scope tracking, the ground §3 used against (d). (vi) An out-of-scope index prints `#unresolved` or `#<n>` (`:98-108`) |
| 2b | can a name forge a printed form | symbol bytes: anything but whitespace, `(`, `)`, `"` and `;` (`lib/surface/sexp.chiral:72-78`); literals through `pp-quote` (`lib/surface/pretty.chiral:284-287`); probes cdup, ns, tag2, hash | **Lands through spelling, not structure.** A name cannot hold a delimiter and a string literal is escaped, so no name or literal adds or closes a list. A name can spell a printer token or another namespace's name. Probe hash: `(def #unresolved I64 7)` in a non-crypto module, referenced from a crypto module, loads; `pp-term` prints that reference exactly as it prints `t-var -1`. Probe tag2: a crypto module holding `(def Tag I64 3)` and `(def kt (-> Tag I64) (lam (t) 0))`, beside a non-crypto `(data Tag () (tg (u User)))`, loads; `Tag` resolves to the data type first (`lib/surface/surface.chiral:207-220`), and the K76 probe judge files `Tag` under the crypto module's own global and refuses nothing. A bare print reads the same way. Probe cdup: two data types in two modules with one constructor `mk` load in one blob order and refuse in the other (`mk checked against a different data type`), so a constructor does not fix its home today; §4 leans on `E331`, unbuilt. §5 attack 6's refusal of keyword-spelled names names no vocabulary and no holder |
| 2c | consequence for (b) as stated | §4's claims against 2a | **Breaks the argument as stated.** "A fully parenthesized fixed-arity language" and "a table held to a declaration" hold of a print that writes each value as its constructor and fields in declaration order, names as quoted strings. They do not hold of `pp-term`, the printer §4 names through `E181`'s rule (`lib/surface/pretty.chiral:12-15`): a judge reading `pp-term`'s output carries a reader of `pp-term`'s grammar, scoping included, whose rules are held to `pp-term`'s arms and not to `(data Term ...)`. The note left the choice to the SPEC; it is the fork |
| 3 | elaboration erases | read `lib/surface/surface.chiral:272-292`, `:360-440`; `docs/arcs/parts/crypto-primitives-K17.md:19-21`; `docs/elements/specs/E219-user-naming-refusal-no-crypto-SPEC.md:4`; `docs/elements/specs/E331-import-scope-SPEC.md:17-22` | **A hole by the property's words, with no member found.** The row is "no crypto module declares or names a type that records a person ... by every route a name can reach it", and E219's title is "names": a mention dropped before install is inside the property, so RD1 is a hole if it has a member. Reading the 15 `Surf` arms found none: `s-the` is kept as `c-ann`, `let`, `case`, `do` and `cond` keep every elaborated subterm, an arm keeps its constructor (`:388-394`), and `do` adds only the desugar names `#u` and `unit` (`:403-422`). The backstop the note names does not hold as stated: `E331` admits any name visible through a direct import, and X1's crypto module imports `e219fx/who` itself. What bounds RD1 is `E331` and a census over crypto modules' import forms together; `grep` over `docs/arcs/` finds no row holding the census. Quantity-0 binders and seals are not drops: the domain stays in the `c-pi`, and `seal-erase` runs in lowering, after install |
| 4 | who prints, and when | `lib/typing/kernel.chiral:203-204`; `bin/chirality-resolve.sh:13`; the harness's search path | **A condition, shared with every Shape D option and the built gate.** The compiler is a pure function of the blob, so the record is the shipped program's only if the gated run and the shipping build compile the same blob bytes with the same binary. The gate resolves with fixture roots ahead of `lib` and two providers exist (`bin/chirality-resolve.sh`, `lib/module/resolve.chiral`); PRB-236 shows the resolver's import listing already disagrees with the parser. The note does not say what ties the record to the artifact; K76 §8 FLAG 2 asks one install path |
| 5 | extent attribution | §5 attack 3; `records/author-calls.md:830` | **Fails: the note says it.** (b) takes the stamp from outside the judge, as every Shape D option does, and the note marks it outside this call. Its proposed cross-check, each referenced name spelled in its form's datum, does not catch X4 or the swallow, since the datum moves with its entry. Attribution is `:830`'s reader's, and K76 §8 FLAG 3's hold stands |

### The eliminations, re-tested

| option | ground in §3 | outcome |
|---|---|---|
| (a) | dominated by (b); the author's | holds against (b-ctor). Against (b-pp) the domination thins: `pp-term` already chooses inside the compiler's closure which fields reach the text (it drops `dn` and the namespace), which is the charge §3 lays on (a). Not revived: it still enlarges the trusted base, the author's |
| (c) | the author's; its one gain closed by `E331`, so an interim | the ground is corrected, not lost: its one gain, RD1, has no member found, and `E331` with an import-form census closes it outside the compiler. Still out |
| (d) | `PRINCIPLES.md:155-158`, `:173` | **read too strongly.** `PRINCIPLES.md:155-156` says one source is right "when the thing is provable", and points that word at the type as the proof: a typed proof, not decidability, and the principle governs where a truth is held, not how a checker is built. T1's catch (`PRINCIPLES.md:173`) is one writer updating every copy; a shared human author is not that ground. (d) stays out on its other grounds: the repaired reader is Shape B′, removed by `PRINCIPLES.md:44-50` (`docs/arcs/parts/crypto-primitives-K76.md:220-228`); a second elaborator is the author's; and (b-ctor), a single re-derivation outside the producer, dominates both |
| (e) | measured | holds; re-hashed: `dpar`, `prof` and `tword` are `aba8bc91…`, `dob` differs (scratch `K76-audit/out/`). The identity shows the property is not about emitted code. It does not make an erased mention harmless; it shows an image check cannot see one |
| (f) | partial; trusts the loader | holds. `enforcement/N53`, `N54` and `N91` are loader refusals (`docs/arcs/enforcement-arc.md:607`, `:608`, `:1698`), producer acts a gate leaning on them trusts |
| (g) | `PRINCIPLES.md:135-143`, E219's binder rule | holds. (b-pp)'s blob-wide uniqueness refusal below leans the same way, a crypto module's acceptance turning on names another module defines; it is milder, since it refuses a blob for a name with two meanings and never a binder |
| (h) | the trusted core stays minimal | holds: `docs/decisions/decision-split-checker.md:62`, `:71`; the three rostered load-time refusals sit in the loader, not the kernel |
| the compile reads the print back | left open as a tier | an extension of either form, and no competitor; it does not change the verdict |

**Unlisted, and part of (b-ctor).** The carrier derived from the declarations by
the derived-codec family (`E183`, unbuilt, Lane B), so the print and the table
come from one source and no hand-written second walk exists. It removes
(b-ctor)'s tension with the one-printer rule when that family lands.

### What stands, and what the author picks

- **(b-ctor).** The producer writes the whole installed Sig as constructor
  forms: each value its constructor and every field in declaration order, every
  name a quoted string. The judge's table is every reachable declaration (`Sig`,
  `DataDecl`, `Ctor`, `Field`, `TargetDef`, `Profile`, `Term` and its four
  helper sums, the leaf sums, `Pair`, `Maybe`, `List`), held by set equality both
  ways. No name can spell a token, every name carries its field and so its
  namespace, and no scoping is read. The cost: a second walk over `Term` beside
  `pp-term`, which `lib/surface/pretty.chiral:12-15` calls the duplicate-owner
  defect, and which `docs/decisions/decision-lane-split.md:142-147` (decided)
  forbids to Lane B. Whether a carrier that is not source is a second printer
  under that rule is the author's reading, or a `revisit` of `E181`.
- **(b-pp).** `pp-term`'s source form, with printers for the wrapper sums, a
  judge that reads `pp-term`'s grammar, and blob-wide refusals: a name installed
  in two namespaces, a constructor name in two data types, a name spelling a
  printer token (`#`-prefixed fallbacks included), a label spelled as an
  installed name. One printer stays, at the price §4 used to choose (b): the
  judge's rules are held to `pp-term`'s arms by fixtures, and the token list is a
  list of contexts that collide, which a new printer arm reopens unless a census
  holds it to `pp-term`'s literals both ways. The superseded note
  `docs/decisions/decision-extent-boundary-paired.md` removed its (f-D) by
  `PRINCIPLES.md:46-49` on that shape.

The principles lean to (b-ctor): its table is held to declarations, the property
that chose (b) over (a) and (c). This check recommends it. What separates the
two is whether the one-printer rule admits a carrier, and that is a settled
rule's reading, so it goes to the author.

Conditions either form's design carries, as requirements on the K76 redesign:

1. The print covers the whole installed Sig, every registry, and the table
   classifies every field of every reachable sum, names with their namespace
   (`Profile.ports`, `.target`, `.memory`, `TargetDef.name` and requirement
   names included), held to each declaration by set equality.
2. A printed name resolves to one owner: (b-ctor) by its field; (b-pp) by
   refusing a name installed in two namespaces or a constructor in two data types
   (probes tag2 and cdup as fixtures).
3. No name spells a printer token: structural under (b-ctor); under (b-pp) the
   token set is held to `pp-term` by a census both ways (probe hash as a
   fixture).
4. RD1: the SPEC measures each of the 15 `Surf` arms for a dropped resolved
   subterm, and the backstop is `E331` with a census over crypto modules' import
   forms, a row no roster holds yet. Until both stand, RD1 is a hole by
   `docs/arcs/parts/crypto-primitives-K17.md:19-21`'s words and named so.
5. The record and the shipped image come from one binary over one blob, pinned
   by hash, on one install path (K76 §8 FLAG 2).
6. Attribution comes from `:830`'s reader; the provider is trusted for it alone;
   K76 §8 FLAG 3's hold stands.
7. One fixture per constructor of every tabled sum, with multi-element lists
   (§5 attacks 1 and 2), beside probes cdup, tag2 and hash.
