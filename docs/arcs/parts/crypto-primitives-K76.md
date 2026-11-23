---
row: crypto-primitives/K76
arc: crypto-primitives
title: "the user-naming census reads the loader's own record of each form: one record per top-level form, written by the loader's stepping loop, carrying the names the form installed and every name its elaborated terms reference with the owner the loader stamped; the judge reads no grammar of its own, checks the record accounts for every form and every owner, and refuses the unaccounted; identity words are read over every symbol of the module's text"
kind: law
origin: new
req: 6
status: blocked
updated: 2026-11-22
---

# crypto-primitives/K76: the user-naming census reads the loader's own record of each form

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

The row as opened (`docs/arcs/crypto-primitives-arc.md`, roster `K76`): *"the
blob reader reads the marked arrow heads ... `->1` and `=>1`, spelled since
`E260`, fall to the generic walk and their binder names read as references
(PRB-225). **Wanted**: all four heads scoped alike, and a Phase 44 fixture with
a marked arrow whose binder shares a def's name."*

**Second design, 2026-11-22.** §1 to §6 and §The position are the redesign
after §7's DESIGN audit came back BLOCKED. §7 is that audit's record of the
first design, kept as history; its citations into §2 and §5 point at the first
design's text, which this rewrite replaces. The first design's Shape B appears
in §4 as Shape B′, widened as §7 directed, and is not chosen.

## 1. The obligation

- **The row:** `E219`'s census sees, for each crypto extent, every name the
  extent's forms reference with the extent that defines it, and every name the
  module spells. No head, sub-keyword, position or definer of the surface falls
  outside what it sees; a form or a name it cannot account for is a refusal. The row's two arrow heads are two instances. §2 measures five
  false negatives in the built gate (P6, X1, X2, X3, X4) and six false
  positives (P1-P3, P7-P9).
- **Serves:** requirement 6 of [[arcs/crypto-primitives-arc]], "**Nothing in
  this arc names a user.** Observable: the crypto modules carry no identity,
  principal or permission type." `E219` is that observable's gate
  (`docs/elements/ledger.md:490`).
- **Goal:** [[goals/own-web]], condition 4.
- **The adversary:** the author of the crypto module under judgment, whose text
  the census reads. The tree claims its gates against error, and the author's
  ruling at `records/author-calls.md:545` keeps that claim; the classes below
  are the errors a hostile or careless module text reaches.

## 2. What the tree holds

Measured 2026-11-22: the first design at `b84e3a68`, §7's audit at
`2b55eb5c`, this run at `11a24c30`, each on the working tree as found.

- **Bank:** [[banks/attack-position]] Shard 4, the parser and decoder
  (`docs/banks/attack-position.md:105-108`), is the position: the reader parses
  module text the adversary wrote, beside the loader. Shard 4 lists CWE 20,
  1286, 1288, 180, 502, 674, 409 and 776 and is swept only for `dec-parcel`
  (`:326-354`), whose table adds 436 and 115, "two readers of one frame
  disagree" (`:347`). [[banks/evidence-and-split]] names evidence as the C
  answer to a B question. No bank shard names reference scoping; the reader's
  home is `E219` (`docs/elements/specs/E219-user-naming-refusal-no-crypto-SPEC.md`).

### The reader and the gate

| what exists | where | rung |
|---|---|---|
| the extent split: forms before each `(end-module "<k>")` are k's, the tail is `<root>` | `lib/evidence/blob-owner.chiral:118-140`, `:52` | ENFORCED (Phase 44) |
| the definer list `bo-defined`: `def`, `extern`, `porttype`, `data` and its constructors; no `target`, no `profile` | `lib/evidence/blob-owner.chiral:175-193` | ENFORCED |
| the reference walk `bo-w`: `lam`, `let`, `case`, `do`, `->`/`=>` scoped; every other head walked item by item, binding nothing | `lib/evidence/blob-owner.chiral:321-333` | ENFORCED (MU9) |
| the per-form reader `bo-refs`; `data` walks field types under the parameter names and never the kinds | `lib/evidence/blob-owner.chiral:342-368` | ENFORCED (MU1) |
| the census: a referenced symbol whose owner is non-empty and outside `prelude/*`, `crypto/*`, `capability/secret` is refused; an owner of `""` is skipped | `lib/evidence/user-refusal.chiral:143-162`, the skip at `:153`, the allowed set at `:45-49` | ENFORCED |
| the word list: `user`, `principal`, `identity`, `permission`, `holder`, `acl`, matched per segment over `bo-defined` and `bo-fields` | `lib/evidence/user-refusal.chiral:61-62`, `:137-140` | ENFORCED |
| the closure rule: the reader imports the preludes and `surface/sexp`, nothing under `module/`, `lowering/`, `typing/` or `crypto/` | `lib/evidence/blob-owner.chiral:6-12`; E219 SPEC `:137-142`, `:202` | ENFORCED |
| Phase 44: live roots, twelve fixture roots, MU1-MU10 | `tools/test/run-tests.sh:408`; `tools/test/user-refusal.sh:58-117`; `prog/gate-user-refusal.chiral:22-30` | ENFORCED |
| other importers of `evidence/blob-owner` | `lib/evidence/user-refusal.chiral`, `prog/gate-user-refusal.chiral` only (grep, this run) | |

### The binding census, against the parser

The parser dispatches 13 expression heads (`lib/surface/parse.chiral:182-194`)
and 10 top-level heads (`:1381-1408`), and refuses any other top-level head
(`:1409`). Name resolution takes a local before any global
(`lib/surface/surface.chiral:207-221`).

| form | the parser binds or stores, and where | the reader today | misread |
|---|---|---|---|
| `->`, `=>` binder `(q x T)` | `parse-binder`, `parse.chiral:491-495`; scope covers later binders, the codomain and the row item (`surface.chiral:338-348`) | binds over later items; walks the row item first (`blob-owner.chiral:309-319`) | a row argument bound by the arrow reads as a reference (P8) |
| `->1`, `=>1` binder | the same `parse-arrow`, `lin` = 1 (`parse.chiral:185-186`) | generic walk | every binder name (P1-P3) |
| `lam`, `case` arm | symbols only (`parse.chiral:236-251`, `:318-337`) | `bo-syms-onto` (`blob-owner.chiral:97-98`) | none loadable; a non-symbol slot binds `""` unwalked |
| `let` | `parse-let`, sequential (`parse.chiral:255-282`) | `bo-w-let` (`blob-owner.chiral:255-273`) | none |
| `do` `(<- x e)` | `try-do-bind`: a symbol `x` and three items, else a plain call of `<-` (`parse.chiral:100-121`, `:349-353`) | binds item 1 whenever the head is `<-` with three items, walks item 2 alone (`blob-owner.chiral:296-305`) | X1: **false negative** |
| `data` parameter `(P kind)` | `build-params`, each kind elaborated (`parse.chiral:577-595`) | kinds never walked (`blob-owner.chiral:342-356`) | P6: **false negative** |
| indexed `porttype` | the same `build-params` (`parse.chiral:806`) | generic walk | the index name (P7) |
| `target` `(target name (require dname ty) ...)` | `name` is a definition, a second refused (`parse.chiral:946-947`); `dname` stored; `ty` elaborated (`:888-954`) | generic walk; no owner for a target | P9; X2, X3: **false negatives** |
| `profile` | `p` resolved against externs, `t` against targets (`parse.chiral:960-962`, `:1030-1040`, `:1065-1104`) | generic walk | clause heads read as references; `t` unowned (X2) |
| row labels, refinement operators | strings against fixed tables (`surface.chiral:52-53`, `:504-520`) | generic walk | read as references; no blob def owns one |
| sub-position keywords | `w` `:55`, `<-` `:108`, `_` `:322`, `else` `:372`, `row` `:425`, `top` `:474`, `require` `:896`, profile clauses `:961-962`, `:978`, `Region` `:554`, coordinate letters `:1230-1239`, and the idioms `name-in` (`:1048`) and `k-clause-of` | each read as a reference by the generic walk | §7: a binding shape added at any of these escapes a head census |

### The probes

The first design's probes (P1-P9, judge `k76-probe.chiral`, scratch
`K76-design/`) and §7's (X1-X4, scratch `K76-audit/`), each resolved as Phase 44
resolves its fixtures and loaded with `compile-main` appended (F0):

| # | the crypto module's form | census today | direction |
|---|---|---|---|
| P1, P2 | `(def lin-f (->1 (1 b1 I64) I64) (lam (b1) b1))`, and under `=>1` | `foreign ... b1 e219fx/who` | false positive |
| P3 | `(->1 (0 User (type 0)) (1 x User) User)` | `foreign ... User e219fx/who` | false positive |
| P5 | `(data Wrap ((User (type 0))) (wr (v User)))` | empty | control |
| **P6** | **`(data Tagged ((u User)) (tg (n I64)))`** | **empty** | **false negative** |
| P7 | `(porttype Pt (b1 I64))` | `foreign ... b1` | false positive |
| P8 | `(=> (row (st b1)) (0 b1 Region) I64)` | `foreign ... b1` | false positive |
| P9 | `(target tg (require b1 (type 0)))` | `foreign ... b1` | false positive |
| **X1** | `(def <- ...)` and `(do (<- (who-of (user 1)) n))` | **empty** | **false negative** |
| **X2** | `(profile pp (ports) (target UserT))`, `UserT` a target outside custody requiring `User` | **empty** | **false negative** |
| **X3** | `(target user-gate (require principal (type 0)))` | **empty** | **false negative** |
| **X4** | a module writes its own `(end-module "k76h/forged")` | **empty** | **false negative** |

This run's probe (scratch `K76-redesign/`, the audit's harness copied):

| # | the crypto module's form | loads | census today |
|---|---|---|---|
| R1 | `(def UA (type 0) User)`, a type-level def naming `User` | yes, with `compile-main` | `foreign crypto/k76r-alias User e219fx/who`: `bo-def-refs` walks a def's body (`blob-owner.chiral:336-340`) |

### What the loader already holds

| fact | where |
|---|---|
| elaborated terms carry no local names: a local is `c-var ix`; a global, constructor, type, prim type or prim is a node carrying its name; a binder name survives only as a hint | `lib/surface/surface.chiral:56-73` ("NAMES ARE GONE") |
| every arrow head elaborates to one `c-pi` with its quantity; an annotation is kept as `c-ann`; a row's entries keep their argument terms | `surface.chiral:61`, `:64`, `:73-74` |
| a data parameter's kind is elaborated and returned as a term with the parameter context | `parse.chiral:575-595` |
| a name nothing resolves refuses the load (`unknown name`) | `surface.chiral:207-221` |
| an unknown top-level head refuses the load | `parse.chiral:1409` |
| a target is installed by `sig-add-target` with its elaborated requirements | `parse.chiral:946-952` |
| `(import ...)` installs nothing; `(end-module ...)` with no open coordinate is a no-op (R9) | `parse.chiral:1408`, `:1336-1363` |
| the loader keys nothing by module for a module with no `(module ...)` record: 94 of 115 `lib/` modules carry none (measured by `records/author-calls.md:830`) | `parse.chiral:1336-1363` |

### The allowed set's own reach

`capability/secret` imports `ports/ports` (`lib/capability/secret.chiral`,
grep this run), and `ports/ports` imports nine `ports/*` modules
(`lib/ports/ports.chiral`). The census walks crypto extents only
(`user-refusal.chiral:170-172`), so a def in an allowed module whose body names
a type from above custody is named by a crypto module unseen. No allowed module
does so today.

### The word list, read over every symbol

A lexical scan of every symbol (comments and strings dropped) of
`lib/crypto/*.chiral` and `lib/capability/secret.chiral` with
`user-refusal`'s segment rule (scratch `K76-redesign/wordscan.py`): 7 files,
0 symbols with a listed segment. Reading words over every symbol of a crypto
module costs no live refusal.

### The consumers built on this reader

| consumer | what it reads | state |
|---|---|---|
| `E214`'s census, steps 4 to 6 | `bo-read` extents and `bo-imports`, then its own walk of `data` parameter kinds and arrow domains (E214 SPEC `:259-273`, `:318-323`), resting on `E219`'s reading rules (`:299-300`) | design, SPEC audited |
| `E407`, the output budget check | `blob-owner` for the `crypto/` extent enumeration (`docs/arcs/parts/crypto-primitives-K77.md:241-246`, `:283-285`) | design |
| `checker-core/CK68`, `E277`'s census C0 | the heads `->` and `=>` alone (`prog/gate-dep-seat.chiral:45-48`, `:357`) | row open |
| `E332`, the peel census | `bo-read`, `bo-owners`, `bo-owner` (E332 SPEC `:202`, `:226`) | design |
| `E344`, the tfn census | owners through `evidence/blob-owner` (E344 SPEC `:64`, `:182`, `:238`) | design |
| `E335`, the raw shapes | `bo-refs` over the scriba blob (E335 SPEC `:170`) | design |
| `E244`'s SPEC | extents through `bo-read` (E244 SPEC `:783`) | specced |

**Ledger rung.** `E219` built (`docs/elements/ledger.md:490`); `E214`, `E332`,
`E335`, `E344`, `E407` design.

**Prior art.** `records/findings.md` grepped this run for *differential*,
*LangSec* and `LSCALI23`, and by the first design for *free variable*, *name
resolution* and *binder*: no `FD` row pins a parser-differential defence or a
census over a compiler's own resolution output. The bank cites LangSec's demand
that two parsers of one input agree at `LSCALI23:11` (`attack-position.md:347`).
The tree's own doctrine for the shape chosen below is
`docs/definitions/certificate-discipline.md` (a producer trusted for nothing
hands a small checker a record it re-checks). Published practice of tools that
read a compiler's resolution output in place of re-parsing is unpinned and owed
as one `research` run, carried from §7's prior-art note.

## 3. The delta

1. Every position the loader elaborates is read: a data parameter's kind (P6),
   a `do` slot the parser reads as a call (X1), and whatever position the
   surface adds next.
2. Every definer owns its names: a target (X2), and whatever definer the
   surface adds next.
3. Every name the module spells is word-censused: a target's name and its
   requirement names (X3), and whatever stored name the surface adds next.
4. No binder is read as a reference (P1-P3, P7-P9).
5. A form, a reference or an owner the census cannot account for is a refusal.
6. No hand list of heads, keywords or definers stands between the surface and
   the census, inside the reader or beside it (`bo-defined`, `bo-split`, the
   head dispatch).
7. A type-level def's body is read as references (R1 holds today), and a def in
   an allowed module cannot carry a refused name into a crypto module.
8. The extent boundary cannot be forged or swallowed (X4, X4c, 1x): waits on
   `records/author-calls.md:830`.
9. Gate rows and mutants that convict each of the above; the consumers restated.

**Verdict:** a real delta. It holds five false negatives in a built gate.

## 4. The shapes

### Shape A: two cases

- **Form:** `bo-w`'s arrow arm takes `->1` and `=>1`.
- **Forbids:** P1-P3 alone. P6, X1-X4 stay open and the next head misreads as
  `->1` did. Proper or not at all rules it out.

### Shape B′: the role table, widened as §7 directs

- **Form:** one table in `blob-owner` gives each of the 23 heads, per position,
  its role (binds, defines, references, stored, keyword); `bo-w`, `bo-refs`,
  `bo-defined` and the word list dispatch through it with total cases; a
  binding arm is entered only on the exact shape the parser binds under, so a
  near miss (X1) walks as references. H1 widens to a census over every string
  literal `parse.chiral` compares, each classified by the table, both ways.
- **Costs:** no compiler change; about 120 lines in `blob-owner`, a text scan of
  the parser in the judge, a mutant per keyword site.
- **Forbids:** every misread §2 measured, and a keyword spelled as a
  `(str-eq x "<lit>")` the table lacks.
- **Residue:** two grammars of one input, which is class 1 itself. The widened
  H1 holds the vocabulary and nothing of the scoping: how elab scopes a form is
  matched by fixtures alone. It holds the vocabulary only where a keyword is
  spelled as a literal comparison; §7 found two idioms that are not (`name-in`,
  `k-clause-of`), and a parser can test a keyword through any function, table
  or `case` on a string. The census would be a list of the lexical forms a
  keyword test can take, which is the denylist `PRINCIPLES.md:44-49` names
  (*"The fix is never a longer denylist"*) and CWE 184 (`CVCWECSV:160`), and the
  ground on which `records/author-calls.md:830` eliminated (f-D).

### Shape C: the reader walks the parser's own tree

Unchanged from the first design and rejected as forced: `surface/surface`
imports `typing/effect-row` (`surface.chiral:23`), which E219's closure rule
refuses by name (E219 SPEC `:202`), and the top-level forms stay hand-read
(§7, What holds).

### Shape D: the loader writes a record of each form, and the judge checks it

- **Form.**
  1. *The producer.* The loader's own stepping loop writes one record per
     top-level form it steps, in order, each `import` and `module` form
     included: the form's datum, its extent key, the names the step installed
     with their kinds (def, extern, porttype, data, constructor, field, target,
     requirement, profile), and the elaborated terms the step installed. Every
     install path stamps the name with its form's extent. The hoisted heads are
     installed by whole-blob phases before the linear pass reads any marker
     (`data` and `porttype`: `parse.chiral:1546-1581`,
     `lib/module/load-batch.chiral:106-124`; E331 SPEC `:59`), so their stamp
     is the form's extent as `:830`'s reader files it, never the extent open at
     install. Both stepping loops (`load-forms`, `parse.chiral:1414-1422`;
     `rest-forms-capped`, `load-batch.chiral:44-61`) step through `load-form`,
     no other caller of `load-form` exists in `lib/` or `prog/` (grep, §8), and
     the producer calls `load-source-batched`, the entry `compile-front` runs
     (`lib/lowering/compile-front.chiral:521`). A program
     `prog/load-record.chiral`, built by the promoted binary, calls the
     loader's own entry over a blob and prints the records, each reference
     paired with the owner stamped for its name, through the one datum
     printer whose output `surface/sexp` reads. Its closure holds the
     compiler's loader; it judges nothing.
  2. *The references.* A reference is a name carried by a `c-global`,
     `c-tcon`, `c-con`, `c-prim` or `c-primty` node, or by a case arm's
     constructor (`carm`, installed as `karm`, `lib/module/loader.chiral:51`,
     `:55`), anywhere in a form's installed terms (the kernel terms
     `core->term` writes, `loader.chiral:33-58`: types, bodies, kinds, field
     types, requirement types), and a profile's target and ports, each matched
     to its owner within the namespace it resolves in. The walk that collects
     them is a total `case` over the installed term sum, its arm, atom, entry
     and `Maybe` sums, and the installed-decl sum, with no `_` arm, so a new
     constructor fails the compiler's build until
     it has an arm. A local is `c-var` and carries no name
     (`surface.chiral:56-73`), so no binder can read as a reference and no
     scoping is reimplemented. A builtin (an atom or a prim the compiler
     installs) is stamped as the builtin table's.
  3. *The judge.* `prog/gate-user-refusal.chiral` keeps E219's closure rule: it
     reads the record and the blob with `surface/sexp` and the shared extent
     reader `records/author-calls.md:830` owes, and imports no module of the
     compiler's. It checks, before any census:
     - **accounting:** for every extent the shared reader yields, the record
       holds exactly one entry per top-level form, in order, the entry's datum
       equal to the form's, and the record's extent keys equal the reader's;
     - **owners:** every reference's owner is an extent whose record installs
       that name, or the builtin table; the builtin table and the names any
       extent installs are disjoint; no name is installed by two entries in
       one namespace (the loader refuses `data redeclared`, but a duplicate
       `def` across extents loads and is refused only at F0's link,
       `duplicate label`, measured §8, so the judge holds it itself);
     - **closure of the record:** an entry head the judge does not know, a
       reference with no owner, or an owner no entry supports is a refusal of
       the blob.
     Then the census: a reference in a crypto extent owned outside the allowed
     set is `foreign`; a symbol of a crypto extent's text with a listed segment
     is `word`; a reference in any extent a crypto extent reaches through
     owners, allowed or reach-listed, owned outside the allowed set and the
     reviewed reach list is `reach` (Q8). A reach-listed extent is censused as
     an allowed one is, so the closure is walked to its end.
- **Re-checkable without re-parsing?** In part, and the rest moves. The judge
  re-checks, with the shared datum reader and no grammar, that the record is
  total over the text (every form accounted for, datum-equal) and consistent
  over owners. It cannot re-check that a resolution is right or that the
  record's references are every reference the elaborator made without
  re-elaborating. That trust moves to the loader. It moves onto the one function
  that defines what a name means (`resolve`, `surface.chiral:207-221`): a
  resolution the loader got wrong is what the module compiles to, and a second
  reader can only add a disagreement beside it. Two residues stay, each named
  and gated:
  - **RD1:** a position the elaborator reads and then drops from the installed
    decl is in no record (an annotation it discarded, say). The SPEC measures
    every elaborated position against what is installed.
  - **RD2:** a walk arm that binds a field and ignores it. Totality catches a
    missing constructor and not an ignored field.
  ⚑ *§8 audit: as first written, each residue was "convicted per field by the
  G-row family". The family has rows at five positions (G8 kinds, G9 an arrow
  domain, G10 the `do` slot, G11 a profile's target, G16 a def's body); every
  other field of every installed sum is convicted by nothing, so RD1 and RD2
  are open, the class the first design died of moved from the surface grammar
  to the producer's walk. The sentence also called this "the certificate
  discipline's lower tier" at `certificate-discipline.md:58-64`; those lines
  name no such tier. Their tiers (`:60-62`) are all re-checks, and `:25-29`
  make the check a re-derivation, not a comparison. Whether the judge may
  trust the record's reference list is §8's FLAG 1.*
- **Costs:** a change inside the compiler's closure (the stepping loop's record
  and the install stamp), so a self-build, a fixpoint and a promotion, serialized
  behind the other lib-touching builds. A producer program of about 100 lines.
  The judge's census shrinks: `bo-w`, `bo-refs`, `bo-defined` and `bo-fields`
  are deleted. It cannot build before `records/author-calls.md:830` lands: the
  loader keys no extent of an unannotated module today (§2), and the key it
  stamps is the one the shared extent reader finds.
- **Forbids:** P1-P3, P6-P9 and X1-X3 by construction; a head, sub-keyword,
  binding shape or position the surface adds, unless the elaborator drops it
  (RD1); a definer with no stamp (accounting and owners); a reference with no
  owner. E214 and CK68 read the same record's elaborated types, so the arrow
  heads and the kind walk stop being theirs to enumerate.

## 5. The call

- **Chosen: Shape D.** Name resolution is provable: one function defines it.
  `PRINCIPLES.md:155-158`: *"A single source of truth is right when the thing is
  provable ... and wrong when it is not"*. A second reader held to the first by
  fixtures and a vocabulary census is the arrangement P5 keeps for what has no
  proof, and here even that arrangement fails, since the two readers share an
  author and are not independent writers (rung T1's catch, `:173`). D puts
  the census on the one reader and keeps the judge outside the compiler's
  closure by the certificate split: the producer, which may import the
  compiler, writes; the judge, under E219's closure rule, checks totality and
  owners and refuses what it cannot account for. Every residue of B′ is a place
  two grammars can disagree; each residue of D is a field one producer drops,
  convicted today at five positions and open elsewhere (§8, FLAG 1).
- **The emitted-list shape is viable** with the trust it moves stated: the judge
  re-checks totality and owner consistency without a grammar, and resolution
  itself is the loader's, which is the program's meaning.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Two cases or the class | RESOLVED: the class | §2 measures eleven misreads and five false negatives |
| 2 | Import the parser, hold a second grammar to it, or read the loader's record | RESOLVED: the loader's record (D) | `PRINCIPLES.md:155-158`; C crosses E219 SPEC `:202`; B′'s census is a denylist (`PRINCIPLES.md:44-49`) |
| 3 | May the census read output the compiler's code writes | RESOLVED: yes | `records/author-calls.md:545`, ruled: gates judging compiler output port to native judges, on two conditions, a judge built by the promoted binary and an import closure holding no module that defines what it judges; the producer is built by the promoted binary and the judge imports none of the loader |
| 4 | Does a parameter kind belong to requirement 6 | RESOLVED: yes | a `User`-indexed type is a type requirement 6 refuses (`docs/arcs/crypto-primitives-arc.md`, requirement 6) |
| 5 | What the census does with a type-level def's body | RESOLVED: its terms are references of the def's extent | the body is an installed term of the def; R1 shows the reader reads it today and the record keeps it; row G16 |
| 6 | The word list over declared names or every symbol | RESOLVED: every symbol of a crypto extent's text, comments and strings excluded | class 3 and class 4 close only if no position needs a role; the read is lexical, by the shared datum reader; 0 live hits (§2) |
| 7 | Stored names that resolve nothing (`dname`, a profile's name, row labels) | RESOLVED: read as words and as no reference | they install no meaning against the blob (`parse.chiral:888-954`, `surface.chiral:504-520`); row 6 word-censuses them |
| 8 | Can an allowed module carry a refused name into a crypto module | RESOLVED: no; the census walks allowed non-crypto extents, and an owner they reach outside the allowed set is refused unless on a reviewed reach list, entry by entry with its reason | requirement 6's "carry" holds transitively; the reach list is an allowlist in E219's own exemption form (`user-refusal.chiral:66`); its first entries are `ports/*`, reached from `capability/secret` (§2), measured at the SPEC; reach-listed extents are censused in turn, so the closure is walked to its end (§8: `ports/*.port` import only `prelude/prelude` and `ports/fd`) |
| 9 | Where the extent boundary is held | WAITS: `records/author-calls.md:830`, `unreviewed`, for the author | §The position, class 7; not this design's |
| 10 | Does `E214` wait | RESOLVED: yes, on this element and on `:830` | below, consumers |
| 11 | Does `E407` wait | RESOLVED: on `:830`; not on this element | it reads extents alone (`crypto-primitives-K77.md:241-246`) |
| 12 | `E277`'s census C0 | DEFERRED(`checker-core/CK68`) | its lane; what it must change is below |

### What the consumers must change (not edited by this run)

- **`E214`'s SPEC, steps 4 to 6** (`:259-273`, `:318-323`): wait on this element
  and on `records/author-calls.md:830`. Read each `def` and `declare` signature
  and each `data`'s parameter kinds as the record's elaborated terms: every
  arrow head is one `c-pi` with its quantity, so `(->1 (1 k (Key i)) Bytes)` is
  read like any arrow and the leak it names cannot pass; "a binder of its own
  arrow" (`:262-273`) is a `c-var` into the spine. Extents
  come from the shared reader; imports from the record's `import` entries. Drop
  the claim that it rests on `E219`'s reading rules (`:299-300`) and cite this
  element.
- **`E407`'s design** (`docs/arcs/parts/crypto-primitives-K77.md:241-246`,
  `:283-285`): its "does not wait" is wrong. It waits on `:830` for the extent
  enumeration and takes the crypto extents from the shared reader; it needs no
  part of this element.
- **`checker-core/CK68`** (`prog/gate-dep-seat.chiral:45-48`, `:357`): C0 reads
  each top-level type from the record as its `c-pi` spine, a dependent seat
  being a binder its codomain references, whatever head spelled it. Adding
  `->1` and `=>1` to the head list is Shape A for that census.
- **Beyond the three named** (FLAG): `E332` and `E344` call `bo-owners`, which
  this element re-sources from the record's stamps at the same type, so their
  front ends must produce the record; `E335`'s SPEC (`:170`) calls `bo-refs`,
  which this element deletes, and must read the record's references; `E244`'s
  SPEC (`:783`) reads extents through `bo-read` and waits on `:830`.
  ⚑ *§8 audit, the grep the list missed:* `E315`'s SPEC (`:67`) reads
  `bo-split`, `bo-defined` and `bo-head`; `enforcement/N53` (`:56`, `:119`)
  reads `bo-imports`, `bo-defined` and `bo-refs`; both lose `bo-defined` or
  `bo-refs` here. `E331`'s SPEC (`:59`, `:80`, `:346-347`) extends this very
  module with `bo-carried` and `bo-owners-of` over `bo-owners`, which this
  element re-sources, so the two are sequenced; `E337`'s SPEC (`:90`, `:96`)
  reads `bo-carried` and `bo-split` through it. `E343`'s SPEC (`:219`) reads
  `bo-owner`; `E215`'s SPEC (`:300`) names `bo-read`; `E348`'s SPEC (`:268`)
  and `E218`'s (`:82`) import `evidence/blob-owner`; `enforcement/N12`
  (`:145`, `:200`), `enforcement/N46` (`:199`), `enforcement/N90` (`:105`) and
  `crypto-primitives/K19` (`:788`) rest on its owners or its split.

### The gate this element adds to Phase 44

Each fixture is a module under `tools/test/samples/e219/` with its root under
`tools/test/samples/e219-roots/`, loaded by F0 and recorded by the producer.
Rows G12 to G15 are written from the fixtures `:830`'s design row pins.

| row | fixture | verdict | class |
|---|---|---|---|
| A4, A5 | `(->1 (1 b1 I64) I64)`, and under `=>1`, beside `e219fx/who`'s global `b1` | no refusal | 5 |
| A6 | `(->1 (0 User (type 0)) (1 x User) User)`, and under `->` | no refusal | 5 |
| A7 | `(=> (row (st b1)) (0 b1 Region) I64)` | no refusal | 5 |
| A8 | `(data Wrap ((User (type 0))) (wr (v User)))`, `(porttype Pt (b1 I64))`, `(target tg (require b1 (type 0)))` | no refusal | 5 |
| G8 | `(data Tagged ((u User)) (tg (n I64)))` | `foreign ... User e219fx/who` | 4 |
| G9 | `(->1 (w x User) I64)` | `foreign ... User` | 4 |
| G10 | X1: `<-` defined, `(do (<- (who-of (user 1)) n))` | `foreign ... who-of`, `user` | 2, 4 |
| G11 | X2: a `k76h/` module holds `(target UserT (require u User))`; the crypto module's `(profile pp (ports) (target UserT))` | `foreign ... UserT k76h/...` | 3, 6 |
| W3 | X3: `(target user-gate (require principal (type 0)))` | `word ... user-gate user`, `word ... principal principal` | 3 |
| W4 | `(def wf (-> I64 I64) (lam (user) user))`, a local binder spelling a listed word | `word ... user user` | 3 |
| G16 | R1: `(def UA (type 0) User)` and a def typed `(-> UA I64)` | `foreign ... User` | 10 |
| C1 | a module keyed `prelude/k76-alias` in the fixture tree defines `(def UAlias (type 0) User)`; a crypto module names `UAlias` | `reach prelude/k76-alias User e219fx/who` | 10 |
| O1 | a `data` named in a crypto module and defined in a later `k76h/` module (hoisted) | owner `k76h/...`, the form's extent | 6 |
| O2 | the judge fed a literal record whose reference names an owner no entry supports, and one whose builtin table holds an installed name | refusal of the blob | 1, 3 |
| U2 | the judge fed a literal record with a reference carrying no owner | refusal `unowned` | 3 |
| H2 | every fixture and live root: the record's entries against the shared reader's forms, one per form, datum-equal, keys equal; one fixture spells a symbol with every non-alphanumeric character the datum reader admits | equal | 1, 2, 12 |
| G12-G15 | X4, X4c, 1x and the nested marker, from `:830`'s pinned fixtures | refused by the shared reader | 7 |

| mutant | the edit | red set |
|---|---|---|
| MU19 | the producer drops `data` parameter kinds from the record | G8 |
| MU20 | the producer writes no entry for `import` forms | H2 |
| MU21 | the producer writes no entry for `target` and `profile` forms | H2, G11 |
| MU22 | the install path for a target writes no stamp | O2 or U2, G11 |
| MU23 | a hoisted `data` stamped with the extent open at hoist time | O1 |
| MU24 | the producer reads `c-pi` and `c-lam` binder hints as references | A4-A7 |
| MU25 | the producer skips a def's body when its type is `(type n)` | G16 |
| MU26 | the judge skips a reference with no owner, today's `user-refusal.chiral:153` | U2 |
| MU27 | the judge censuses crypto extents alone, today's `:170-172` | C1 |
| MU28 | the word census reads installed names alone, today's `:137-140` | W3, W4 |
| MU29 | the producer prints a symbol unescaped | H2 |

The first design's MU11 to MU18, U1 and H1 lapse with Shape B: U1's binder slot
holding a non-symbol cannot load (`parse.chiral:124-132`), and no head list
remains for H1 to hold. L1's live reading (zero refusals over every live root)
is re-read after the change and measured, and C1's reach list is set from that
reading.

⚑ *§8 audit, the carry-over.* `E219`'s eleven crypto fixtures under
`tools/test/samples/e219/crypto/` and their roots keep their verdicts as rows.
Of Phase 44's mutants (`tools/test/user-refusal.sh:103-115`), MU1, MU7 and MU9
edit `bo-refs`, `bo-defined` and `bo-w`, which this element deletes; they
retire with their targets, their classes held by MU19, MU22 and MU24. MU2 to
MU6, MU8 and MU10 edit `user-refusal` and are re-pointed at the new census.

## The position: Shard 4, the parser and decoder, swept for the user-naming census

The census is a reader of module text the adversary wrote, beside the loader.
Classes 1 to 11 are the orchestrating session's, gathered from today's audits;
12 and 13 are this run's, from Shard 3 and the CWE view. The CWE column cites
`CVCWECSV` (`.planning/sources/CVCWECSV.txt`, the bank's pin).

| # | class | CWE | today | held by, under Shape D | gate row, mutant |
|---|---|---|---|---|---|
| 1 | two readers of one input disagree | 436 (`:376`), 115 (`:98`) | the reader is a second grammar (§2, eleven misreads) | construction: one reader of names, the loader; the judge reads the record and checks it total and consistent. Residues RD1, RD2 named in §4. ⚑ §8: the judge re-checks the record's forms and owners, not that its references are all of them; open, FLAG 1 | H2, O2; MU20, MU29 |
| 2 | a form the checker does not know: a head, or a keyword in a sub-position | 20 (`:12`), 1286 (`:874`) | unknown heads walked generically; sub-keywords unclassified (§7) | construction: an unknown top-level head refuses the load (`parse.chiral:1409`) and a form with no entry refuses the blob (accounting); a sub-keyword has no meaning to a census over elaborated terms; a new term constructor fails the producer's build (total `case`, no `_` arm). An unknown entry head is a refusal of the blob | H2, G10; MU20, MU21 |
| 3 | a name with no owner is skipped | 184 (`:160`) | `user-refusal.chiral:153` skips `""`; targets unowned (X2); target and requirement names unworded (X3) | construction: a loadable blob has no unresolved name (`surface.chiral:207-221`), every resolution carries its stamp, and a reference without one refuses; words read over every symbol | G11, W3, W4, U2, O2; MU22, MU26, MU28 |
| 4 | a position the walk does not enter | 20 (`:12`) | kinds (P6), the `do` slot (X1) | construction: the walk is over installed terms, every field of every constructor; RD1 and RD2 named. ⚑ §8: convicted at five positions only; open, FLAG 1 | G8, G9, G10, G16; MU19, MU25 |
| 5 | a binder read as a reference | 1288 (`:876`) | P1-P3, P7-P9 | construction: locals are `c-var` (`surface.chiral:56-73`); binder hints never read | A4-A8; MU24 |
| 6 | a definer the reader's own tables omit | 184 (`:160`) | `bo-defined`, `bo-split` kept by hand | construction: the judge holds no definer table; owners are install stamps; `bo-defined` deleted, the split moved to `:830`'s reader | O1, O2, G11; MU22, MU23 |
| 7 | the extent boundary forged in band, swallowed by lexical state, or a marker nested in a datum | 436 (`:376`) | X4 and X4c load and pass; 1x loads; `sed` readers count a nested marker (PRB-235) | **waits on `records/author-calls.md:830`**, `unreviewed`, for the author; survivors (f-L) and (g′). Either answer must give this reader: whole-blob recognition before any form is filed; one reader under `surface/` shared by the loader's two paths (`lib/module/load-batch.chiral:57`) and the judge; the root's pair with no exemption; each extent read as its own datum sequence and refused unless complete; a marker-shaped form refused at any depth; the loader knowing each extent's key while it steps that extent, for the stamp; the pinned fixtures X4, X4c, 1x and the nested marker. Until it lands every row keyed by extent is forgeable, G12 to G15 cannot be written, and Shape D cannot build | G12-G15 |
| 8 | import edges read by a different reader | 436 (`:376`) | the reader parses `(import "<k>")` itself (`blob-owner.chiral:149-159`); the blob's membership is the resolver's grep (PRB-236) | construction for this gate: it takes no edge from the resolver's listing; F0 loads the very blob the record is made from, so a missed edge is a load failure, and owners are what compiled. The resolver's grep is `enforcement/N92`'s | H2 (the record's `import` entries) |
| 9 | a root has no identity | | every root keys as `<root>` (`blob-owner.chiral:52`; E331 SPEC `:60`) | owned by `:830`'s design row (the root's pair, no exemption) and `E331`. Here: a root's extent is never crypto and never allowed, and every row reads one blob, so no row keys across roots | none of its own |
| 10 | a name hidden behind a type-level def's body | | aliases do not unfold (probes a1 to a3, scratch `K36-revisit/`); R1 shows a local body is read | construction: a def's body is an installed term of its extent, read as references; an allowed module's defs are censused against the allowed set and the reach list (Q8) | G16, C1; MU25, MU27 |
| 11 | re-export (`records/author-calls.md:732` option C) | | no form exists; owners are read over the whole blob (§7) | construction: owners are install stamps, so a name carried on through an import keeps its defining extent | O1 holds the stamp today; a fixture joins when a re-export form exists |
| 12 | the record is itself a frame, written from adversary-chosen spellings and read downstream | 116 (`:99`) | no record exists | construction: one printer whose output `surface/sexp` reads; the accounting compares datums, so a mis-escaped spelling is unequal and refuses | H2 (odd-symbol fixture); MU29 |
| 13 | the record and the text drift: a record of another blob, a stale one, or one made by the candidate binary | 367 (`:322`) | no record exists | construction: the front end makes the record from the same blob file in the same step; datum equality binds them; the producer is built by the promoted binary (`:545`) | H2 |
| | validated before canonicalized | 180 (`:156`) | | construction: the judge compares read datums and spellings as strings with no folding; only the word test folds case, by design (`user-refusal.chiral:84`) | H2 |
| | untrusted data deserialized into arbitrary objects | 502 (`:432`) | | construction: the judge reads the record into a fixed entry sum; an unknown entry head refuses | U2, O2 |
| | uncontrolled recursion | 674 (`:575`) | | construction: the datum reader's depth guard, 200 (`lib/surface/sexp.chiral:44`); the walks recurse on what it admitted | none of its own |
| | data amplification, entity expansion | 409 (`:354`), 776 (`:628`) | | construction: the record names references and inlines no body; a type-level def does not unfold (class 10), so the record is linear in the installed terms | none of its own |

A class this sweep finds that [[bug-classes]] lacks: none by name. CWE 184, 116
and 367 are new to Shard 4's list and are named for the bank.

## 6. The mint packet

- **Elements:** one. The producer's record and the judge's checks constrain each
  other: the accounting row means something only over the record the loader's
  stepping loop writes, and the census reads nothing else.
- **Band:** `UNASSIGNED`. The arc holds no reserved block and mints the next
  free number tree-wide (`docs/arcs/crypto-primitives-arc.md`, header).
- **Waits:** builds after `records/author-calls.md:830` lands (the shared
  extent reader and the per-extent key) and after the memopts track, per the
  crypto lane's standing order. Its lib-touching build is serialized with the
  other promotions.
- **Catalog row:**
  `| E<NN> | **The user-naming census reads the loader's own record of each form.** The loader's stepping loop writes one record per top-level form: its datum, its extent key, the names it installed with their kinds, every install stamped with its extent; prog/load-record prints them, each reference a name carried by an elaborated term with the owner stamped for it. The judge, under E219's closure rule, checks the record accounts for every form of every extent, datum-equal, and every owner, and refuses what it cannot account for; then a reference owned outside the allowed set is foreign, a symbol of a crypto module's text with a listed segment is a word, and an allowed module reaching outside the allowed set and its reviewed reach list is refused. Phase 44 gains A4-A8, G8-G11, G16, W3, W4, C1, O1, O2, U2, H2, and G12-G15 from records/author-calls.md:830's fixtures, with mutants MU19-MU29. | law | OURS | OURS | E219's reader was a second grammar beside the loader: two marked arrows fell to its generic walk (PRB-225), a data parameter's kind, a do slot read as a call, a target's owner and its names were never read, and a module could forge its extent. A head table held to the parser by a census of its literals is a denylist over the parser's text; one function defines what a name means, so the census reads that function's record and checks it total. | SH |`
- **Ledger row:**
  `| E<NN> | user-refusal | design | the loader's per-form record and install stamp (lib/module/loader.chiral, lib/surface/parse.chiral, lib/module/load-batch.chiral); prog/load-record.chiral; the record reader and stamp-sourced bo-owners in lib/evidence/blob-owner.chiral, bo-w, bo-refs, bo-defined, bo-fields deleted; the census, word list and reach list in lib/evidence/user-refusal.chiral; Phase 44 rows A4-A8, G8-G11, G16, W3, W4, C1, O1, O2, U2, H2, G12-G15; mutants MU19-MU29; closes PRB-225 | crypto-primitives/K76, E219, E260, E214, E331, records/author-calls.md:830 | SH |`
- **Size:** about 30 files, about 500 lines added and 180 removed. The loader's
  record and stamp about 60 lines inside the compiler's closure (the stepping
  loop `load-forms` at `parse.chiral:1414-1420`, the step `load-form` at
  `:1370-1410`, the install paths it calls, and `load-batch.chiral:57`); the
  producer about 100 (a total walk over five sums, about 50; the entry printer,
  about 50); `blob-owner` about 60 added (the record reader, owners from stamps)
  and about 180 removed (`bo-w` through `bo-refs`, `bo-defined`, `bo-fields`, of
  368 lines); `user-refusal` about 60 changed (the census over entries, the
  lexical word read, the reach list); the judge about 90 (fourteen rows on the
  pattern of `prog/gate-user-refusal.chiral:184-218`, the accounting and owner
  checks); the front end about 40 (the producer per root at
  `tools/test/user-refusal.sh:70-75`, eleven `mutant` calls, MU19-MU25 and MU29
  against the producer); about 12 fixture modules and roots of 3 to 6 lines.
  The basis is today's module sizes and the twelve fixtures at
  `tools/test/samples/e219/crypto/`.
- **Related:** [[arcs/parts/crypto-primitives-K17]] (`E219`'s design),
  `docs/elements/specs/E219-user-naming-refusal-no-crypto-SPEC.md`,
  `docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md`,
  [[arcs/parts/crypto-primitives-K77]], `records/author-calls.md:830`,
  `docs/decisions/decision-extent-boundary-paired.md` (superseded),
  `records/lenses/problems.md` PRB-225, PRB-235, PRB-236.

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

## 8. Design re-audit, 2026-11-22

`pipeline-audit` at DESIGN level, of the second design (Shape D), at
`e3244ee3` on the working tree as found. **Verdict: BLOCKED.** Nothing was
minted. The status is `blocked` until FLAG 1 is answered and FLAGs 2 to 4 land
in the design. Probes in scratch `K76-reaudit/` (harness copied from
`K76-redesign/`).

### What holds

- **The four built false negatives the record sees.** P6: a data parameter's
  kind is elaborated by `build-params` (`parse.chiral:579-595`) and installed
  as the `DataDecl`'s `params` (`lib/surface/data.chiral:34`), so its
  `c-tcon User` is in the record (G8). X1: `try-do-bind` parses the near miss as
  a plain call of `<-`, which elaborates to a `c-app` of `c-global <-` over
  `who-of` and `user`, all in the record (G10). X2: the target is installed by
  `sig-add-target` with its elaborated requirements (`parse.chiral:946-952`)
  and the profile stores the target's name (`lib/typing/kernel.chiral:69`), so
  the record names `UserT` with a stamp, provided that install path stamps
  (G11, MU22). X3: the word census reads every symbol of the text, so a target
  and its requirement names are worded whatever the record holds (W3). X4 is
  not this element's: it waits on `records/author-calls.md:830`.
- **Point 2's other positions.** A quantity-0 binder keeps its domain in the
  `c-pi`; `c-ann` is kept and converted (`loader.chiral:43`); `seal-erase` is
  a lowering pass (`lib/lowering/upper/seal-erase.chiral`) and runs after the
  installs the record reads; a type-level def's body is installed with its type
  (`sig-add-global`, `loader.chiral:79`; G16); `import` installs nothing
  (`parse.chiral:1408`) and its key is not a name; `carry` is no top-level head
  (`load-form` dispatches ten, `:1381-1409`).
- **Class 7's claims.** `:830` is `unreviewed` with two survivors, (f-L) and
  (g′). G12 to G15 are written from fixtures `:830`'s design row pins, and no
  such row exists. `handle-end-module` is a no-op with no coordinate open
  (`parse.chiral:1338-1352`), and 94 of 115 `lib/` modules carry no
  `(module ...)` form (re-counted), so the loader keys no extent of those
  modules and the stamp has no key to write.
- **The two widenings, re-run.** The word scan over `lib/crypto/*.chiral` and
  `lib/capability/secret.chiral` reads 7 files and 0 hits. The reach:
  `capability/secret` imports `ports/ports`, which imports nine `ports/*.port`
  modules, and those import only `prelude/prelude` and `ports/fd`.
- **Closed-by-construction classes, one input each.** Class 2: an unknown head
  refuses the load (`parse.chiral:1409`). Class 3: `resolve` refuses an unknown
  name (`surface.chiral:207-221`). Class 5: a local resolves to `c-var`
  (`:209`). Owner uniqueness: probe `dupd` (a `data Tok` in a crypto module and
  in a `k76h/` module) refuses at load, `data redeclared: Tok`; probe `dup` (a
  `def dupn` in both) loads and refuses only at F0's link, `duplicate label`,
  so O2 now refuses a name installed twice (FIX 3).
- **Shape C's rejection and B′'s residue** stand as written.

### FIXes applied in place

1. §4 D item 1: the stamp of a hoisted `data` or `porttype` comes from the
   form's extent as `:830`'s reader files it. Those heads are installed by
   whole-blob phases before any marker is read (`parse.chiral:1546-1581`,
   `load-batch.chiral:106-124`; E331 SPEC `:59` measured the same), so "the
   extent key it is loading" had nothing to name. Both stepping loops and the
   entry the producer calls are now named; `grep -rn 'load-form'` finds no other
   caller in `lib/` or `prog/`.
2. §4 D item 2: the reference set adds a case arm's constructor (`karm`,
   `loader.chiral:55`), and the walk's sums are the installed kernel terms
   `core->term` writes, with their arm, atom, entry and `Maybe` sums; owners
   are matched within the namespace a reference resolves in (targets, externs
   and terms are separate tables).
3. §4 D's owner check refuses a name installed by two entries (probes `dup`,
   `dupd`).
4. §4 D's census and Q8: a reach-listed extent is censused in turn. As written,
   a `ports/*` def whose body named a type from above custody would reach a
   crypto module through `capability/secret` unseen, which is class 10 one step
   down.
5. §4 D's residue paragraph, §5's call and class rows 1 and 4: "convicted per
   field by the G-row family" overstated five fixtures, and the citation of
   `certificate-discipline.md:58-64` named a tier those lines do not hold. Both
   now say what holds and point at FLAG 1.
6. §5's consumers: eleven readers the list missed, found by
   `grep -rn 'bo-read\|bo-owners\|bo-refs\|bo-split\|bo-defined\|blob-owner'`.
   `E315` and `enforcement/N53` read `bo-defined`; `E331` extends `bo-owners`.
7. §5's gate: the carry-over of `E219`'s fixtures and of MU1 to MU10.
8. §6's ledger row: `lib/module/load-batch.chiral` in the build surface, and
   `E331` cited.

### FLAGs, each owed before a re-audit

1. **Whether the user-naming gate may trust the loader's record for the
   completeness of its reference list** (author tier: the trusted base). In
   plain words: the judge checks that the record covers every form and that
   every owner adds up. It cannot check that the record lists every name the
   form uses. A bug in the new code that walks the installed terms and skips
   a field, or an elaborator that reads a position and drops it, leaves a
   `User` reference out of the record, and the judge passes the module. Today's
   gate never trusted the loader for this. It trusted the promoted binary to run
   it and `surface/sexp` to read (E219 SPEC `:137-142`); its closure rule
   (`:202`) kept the compiler out of its imports, and D keeps that rule by its
   letter while the verdict now rests on compiler-written data. The settled
   documents lean against the trust: the elaborator is a producer "trusted for
   nothing" (`docs/decisions/decision-self-verification.md:168-170`,
   `docs/decisions/decision-split-checker.md:56-59`), and a check is a
   re-derivation, not a comparison (`docs/definitions/certificate-discipline.md:25-29`).
   `records/author-calls.md:545` limits gate claims to error and sets two
   conditions on the judge's import closure; it does not say a gate may take a
   compiler-side producer's output on trust. A dropped field is an error, the
   class `:545` keeps the gates claimed against. Options:
   - (a) Accept the trust, with the class closed by enumeration: every field of
     every installed sum the walk covers gets its own G row and mutant, held to
     the sums' declarations by a census row, both ways. RD1 is then a named
     limit with a lens row and its owner. No compiler re-check, and the trusted
     base gains the producer's walk.
   - (b) The judge re-derives. The record carries each installed term printed
     whole by a total printer; the judge reads it with `surface/sexp` against a
     fixed head and arity table for the installed term sum, collects every
     name-carrying field itself, and refuses an unknown head or a wrong arity.
     The table is held to the sum's one declaration by a census row both ways.
     The producer is trusted only to print what was installed: a dropped
     subterm is a wrong arity and refuses. RD1 stays a named limit.
   - (c) A trace per symbol. The loader records, for every symbol occurrence of
     a form's datum, the role it consumed it in (reference with owner, binder,
     label, stored name). The judge refuses a datum with any symbol that has no
     role. That closes omission at the text and closes RD1 too. It is the
     largest change inside the compiler's closure.
   Recommended: (b). It is the certificate discipline's re-derivation with the
   smallest trusted producer, and its one table is held to a declaration, not to
   a parser's comparisons. The session or the author picks; (a) is the
   author's alone, since it enlarges the trusted base.
2. **The loader half's lane, bytes and cost.** The design says the change is
   inside the compiler's closure and serialized behind other promotions. It
   does not say which lane builds the loader half, though `lib/surface/parse.chiral`,
   `lib/module/load-batch.chiral` and `lib/module/loader.chiral` belong to
   another lane's builds (`docs/decisions/decision-lane-split.md`, the
   promotion obligations). It does not say whether every compile builds the
   record or only the producer's entry, whether emitted program bytes change
   (the compiler's own bytes must, so the fixpoint moves and the promotion lock
   applies), or what a record per form costs the self-build, which is kept
   under 1 GB (E315 SPEC `:67`). If the record is built only under a flag, the
   design names what keeps the gated run and the shipping load on one install
   path. Owed by the session's redesign.
3. **Hold until `:830`.** Even with FLAG 1 answered, the element does not mint
   until `records/author-calls.md:830` is ruled and its design row exists. H2's
   "datum-equal" and the per-form stamp are defined against a reader whose
   interface differs between the survivors ((f-L) reads whole lines before any
   datum; (g′) reads each extent as an escaped string, a second time), and
   G12 to G15 have no pinned fixtures to be written from. A design whose
   central rows cannot be written is not ready to mint. On a later PASS the
   verdict is PASS-and-hold, at `designed`.
4. **The consumers sequenced.** `E331`'s SPEC extends the module this element
   rewrites, and `E315` and `enforcement/N53` read the definer list it deletes.
   The redesign states the order of `E331` and this element, and what `E315`
   and `N53` read in place of `bo-defined` and `bo-refs`.

**Prior art.** No `FD` row pins a tool that reads a compiler's resolution output
in place of re-parsing, or a parser-differential defence. This audit ran no web
research. The `research` run §2 carries is still owed, and FLAG 1's options are
the question it should answer: how published systems check a compiler-emitted
name or dependency record (LCF-style re-check, translation validation, or trust).

**Next step:** the author or the session answers FLAG 1; `element-design`
re-run on `crypto-primitives/K76` in session with FLAGs 1, 2 and 4; then a
DESIGN re-audit, whose PASS holds at `designed` until `:830` is ruled.
