---
row: enforcement/N53
arc: enforcement
title: a name its module neither defines nor imports is refused at load. `records/lenses/problems.md` PRB-112. `import` installs nothing (`lib/surface/parse.chiral:1295-1301`): the blob inlines every module once in dependency order, so a name is in scope for every form after its declaration, whatever that form's module imports. Measured 2026-10-03: `lk/b`, importing only `prelude/prelude`, calls `secret-a` from `lk/a`; with `lk/a` first in the blob the root compiles and exits 42, with `lk/b` first it is refused `load: unknown name secret-a`. The `N47` design measured the transitive and sibling cases the same way (`docs/arcs/parts/enforcement-N47.md:88-92`). The naming boundary `records/lenses/limits.md` LIM-03 accepts and `docs/arcs/tool-authority-arc.md:90` files IMPLEMENTED holds by blob order alone. The loader already knows each extent: the provider writes `(end-module "<key>")` after every module (`bin/chirality-resolve.sh:257`), the loader closes the coordinate there (`lib/module/loader.chiral:119-137`), and `N46`'s Shape K1 adds the kind to the same marker (`docs/arcs/parts/enforcement-N46.md:236-238`). **Wanted**: each extent's import set read at load, a name resolved only from its own extent or an extent it imports, a `Judg` arm naming the module, the name and the name's owner, a registered gate with PRB-112's two orders as its refusal and its admit, and a run mutant. **Open for the design**: (1) whether an import carries the imported module's names onward, the question `N47` owes for the prelude's port, which the transitive probe admits today (`enforcement-N47.md:90`); (2) how many modules the refusal reddens the day it turns on, unmeasured, the prelude alone reaching 344 files by import; (3) whether the import set rides the end marker or is read from the extent's `import` forms. **Consumers**: `N54`, whose kept constructor reaches every later extent without this row; `crypto-primitives/K55`'s one-time key carrier, both options at `records/author-calls.md:704` waiting on PRB-112; `crypto-primitives/K57`'s callable internals, the named limit `:708` closes with GAP-28; `E206`'s `start` (`docs/arcs/parts/crypto-primitives-K4.md:245`) and `crypto-primitives/K44`'s snapshot (`docs/arcs/parts/crypto-primitives-K44.md:109`, `:211-214`); `E219`'s census, which puts PRB-112's refusal out of its scope (`docs/elements/specs/E219-user-naming-refusal-no-crypto-SPEC.md:81`, `:356`) and keeps a PRB-112 blob as its row G4 (`:297`), a blob this row refuses at load once it lands. Rostered by `records/author-calls.md:708`, ruled 2026-10-06, first in its dependency order. **Blocking condition**: none measured
kind: law
origin: new
req: 1
status: blocked
updated: 2026-10-10
---

# enforcement/N53: a name its module neither defines nor imports is refused at load. `records/lenses/problems.md` PRB-112. `import` installs nothing (`lib/surface/parse.chiral:1295-1301`): the blob inlines every module once in dependency order, so a name is in scope for every form after its declaration, whatever that form's module imports. Measured 2026-10-03: `lk/b`, importing only `prelude/prelude`, calls `secret-a` from `lk/a`; with `lk/a` first in the blob the root compiles and exits 42, with `lk/b` first it is refused `load: unknown name secret-a`. The `N47` design measured the transitive and sibling cases the same way (`docs/arcs/parts/enforcement-N47.md:88-92`). The naming boundary `records/lenses/limits.md` LIM-03 accepts and `docs/arcs/tool-authority-arc.md:90` files IMPLEMENTED holds by blob order alone. The loader already knows each extent: the provider writes `(end-module "<key>")` after every module (`bin/chirality-resolve.sh:257`), the loader closes the coordinate there (`lib/module/loader.chiral:119-137`), and `N46`'s Shape K1 adds the kind to the same marker (`docs/arcs/parts/enforcement-N46.md:236-238`). **Wanted**: each extent's import set read at load, a name resolved only from its own extent or an extent it imports, a `Judg` arm naming the module, the name and the name's owner, a registered gate with PRB-112's two orders as its refusal and its admit, and a run mutant. **Open for the design**: (1) whether an import carries the imported module's names onward, the question `N47` owes for the prelude's port, which the transitive probe admits today (`enforcement-N47.md:90`); (2) how many modules the refusal reddens the day it turns on, unmeasured, the prelude alone reaching 344 files by import; (3) whether the import set rides the end marker or is read from the extent's `import` forms. **Consumers**: `N54`, whose kept constructor reaches every later extent without this row; `crypto-primitives/K55`'s one-time key carrier, both options at `records/author-calls.md:704` waiting on PRB-112; `crypto-primitives/K57`'s callable internals, the named limit `:708` closes with GAP-28; `E206`'s `start` (`docs/arcs/parts/crypto-primitives-K4.md:245`) and `crypto-primitives/K44`'s snapshot (`docs/arcs/parts/crypto-primitives-K44.md:109`, `:211-214`); `E219`'s census, which puts PRB-112's refusal out of its scope (`docs/elements/specs/E219-user-naming-refusal-no-crypto-SPEC.md:81`, `:356`) and keeps a PRB-112 blob as its row G4 (`:297`), a blob this row refuses at load once it lands. Rostered by `records/author-calls.md:708`, ruled 2026-10-06, first in its dependency order. **Blocking condition**: none measured

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** a module can use a name only if the module defines that name or
  imports the module that defines it. The answer must not depend on where the
  module lands in the blob. A use that breaks this is refused at load, naming
  the module, the name and the name's owner.
- **Serves:** requirement 1 of [[arcs/enforcement-arc]], "A capability sits at
  ENFORCED, or its ledger row says why it does not." The capability is the
  naming boundary that `records/lenses/limits.md:33-45` (LIM-03) accepts and
  `docs/arcs/tool-authority-arc.md:90` files IMPLEMENTED. Its bug class is
  `docs/definitions/bug-classes.md:129`, scope and binding, which shows no gate
  on a rule site.
- **Goal:** [[goals/enforcement]], condition 1 (the class reaches ENFORCED) and
  condition 2 (the refusal is a judgment with evidence).

## 2. What the tree holds

Measured 2026-10-10 at `055aa57`.

- **Bank:** [[banks/module]]. `docs/banks/module.md:349-352` puts the
  namespace and import-resolution part of a package system in the surface
  reader and the elaborator (`resolve`, `lib/module/resolve.chiral`,
  `lib/surface/parse.chiral`), and calls it "incidental transport".
  `:356-358` places encapsulation in the membrane and reads "private" as "not a
  port". So the bank has no name-scope shard. This row's site is the
  elaborator's `resolve`, and the bank's own pointer says so. No phantom: no
  shard scopes a name by import.

| what exists | where | rung | reached by |
|---|---|---|---|
| the extent marker: the provider writes `(end-module "<key>")` after each module, and the root, appended last, gets none | `bin/chirality-resolve.sh:250-258`; `lib/module/resolve.chiral` `concat-mods`, kept byte-for-byte equal (`chirality-resolve.sh:252-253`) | IMPLEMENTED | every compile |
| the loader closes the open coordinate at the marker and refuses a name mismatch (`k-extent-name`) | `lib/module/loader.chiral:119-160`; `lib/surface/parse.chiral:1237` `handle-end-module` | IMPLEMENTED | every compile |
| `import` is a no-op | `lib/surface/parse.chiral:1295-1303` | IMPLEMENTED (this is the defect) | every compile |
| name lookup: one function, five flat lists, with no owner on any entry | `lib/surface/surface.chiral:75-85` (`SEnv`), `:118-132` (`resolve`, the only reader of the five `se-*` lists, measured by grep) | IMPLEMENTED | every elaborated name |
| a per-module owner record exists only for coordinated modules: `sig-charge` charges each head to the open `(module ...)` coordinate, and nothing is charged when none is open | `lib/module/loader.chiral:362-376` | IMPLEMENTED | 20 of 219 `lib/`+`prog/` module files carry a `(module ...)` form, so 199 charge nothing |
| the hoist: `data` and `porttype` install before the linear pass, so the install site has no extent position | `lib/surface/parse.chiral:627-643`, `:1318-1323` | IMPLEMENTED | every `data` form |
| the refusal vocabulary: `Judg` arms carry no payload, and `Reason` keeps one constructor per evidence shape | `lib/typing/diag.chiral:95-118`, `:122-142` | IMPLEMENTED | every load refusal |
| **E219's blob reader, the prior art**: splits a blob at the markers (`bo-split` `:139`), reads each extent's imports (`bo-imports` `:159`), maps every defined name to its owning extent over the whole blob (`bo-owners` `:225`), and reads each form's references with binders skipped (`bo-refs` `:359`). It stays outside the compiler closure by its own rule (`:7-13`) | `lib/evidence/blob-owner.chiral` (368 L, built `f139445`) | ENFORCED as E219's reader (phase 44, MU1 killed) | `prog/gate-user-refusal.chiral` |
| E219's owner-based refusal, scoped to crypto extents and checked against an allowed set rather than an import set | `lib/evidence/user-refusal.chiral:144-155` `ur-foreign-syms` | ENFORCED (phase 44) | phase 44 |
| E219's fixtures G4 (`r-noimp`), G5 (`r-hoist`) and G6 (`r-decl`), each a PRB-112 blob that loads today; row F0 asserts that every fixture loads | `prog/gate-user-refusal.chiral:25`, `:179-181`, `:192-194` | ENFORCED | phase 44 |
| the defect, measured in both orders | `records/lenses/problems.md:1574-1586` (PRB-112); `docs/arcs/parts/enforcement-N47.md:86-97` (transitive and sibling) | n-a | n-a |

**The census.** A scratch probe ran 2026-10-10. It is
`/root/.claude/hermes/cache/scratch/n53/census.chiral`, which imports
`evidence/blob-owner`, about 100 lines, and stays uncommitted. For each extent of
each blob it flags every referenced name whose owner is another extent. It ran
over every root Phase 7 builds plus `prog/*.prog`, `prog/*.chiral`,
`tools/test/samples/*.{prog,chiral}`: 179 files, 178 resolved
(`prog/gate-registration.chiral` already fails to resolve on `gate-reach`) and
177 read. On the PRB-112 pair it flags `lk/b secret-a lk/a` in **both** orders,
which is what the rule must do. The pair compiled and exited 42, and was refused
`load: unknown name secret-a`, reproduced the same day.

| rule | roots refused today | distinct (module, name) | import lines to add | inside the compiler closure |
|---|---|---|---|---|
| A: transitive, every extent in the import closure | **2** (`prog/scriba/scriba-main.prog`, `scriba-test-b1.prog`) | 1 | 0, and one forward declaration to restructure | 0 |
| B: direct, only the extents a module imports itself | **141** | 1,015 | **315** in 161 files: 124 in 52 modules, 191 in 109 root files | **66 lines in 22 files**, `prog/compiler.prog` among them |
| B plus an implicit prelude (Haskell 2010 §5.6) | 137 | n-m | 273 | n-m |
| C: direct, with `ports/ports` carrying its ten imports onward | 97 | n-m | 202: 88 in 32 modules, 113 in 62 roots | 62 lines in 19 modules |
| C plus an implicit prelude | 92 | n-m | 162 | 45 |

- **The two transitive hits are one site.** `prog/scriba/dispatch.chiral:54`
  declares `command-loop-inner`. The def sits in `scriba/command-loop`, which
  imports `dispatch` (`prog/scriba/command-loop.chiral:24`), so importing back
  would be a cycle. Across all 178 blobs this is the only `declare` whose `def`
  sits in another extent.
- **B's fix was applied and built in scratch.** The 315 lines went into a copy
  of `lib/`, `prog/` and `tools/test/samples/`, resolved with
  `CHIRALITY_NO_CACHE=1`, and the census then reads 0 apart from the
  `dispatch` site. The compiler blob grows from 897,657 to 899,423 bytes, its 61
  extents keep their order, and `C1` built from it is **byte-identical to the
  tracked `bin/chirality-bin`** (1,536,376 B). The tracked binary compiles the
  same set of the 178 blobs before and after: 31 fail both times (reject
  samples, entry-less judges, `KNOWN_FAIL`).
- **The import set is readable from the forms.** No file of 394 under `lib/`,
  `prog/` and `tools/test/samples/` holds an `import` after a definition. In
  all 178 blobs, every import names an extent already closed earlier in that
  blob, 0 exceptions.
- **The naming boundary under each rule.** `ports/file`, the naming crossings
  of LIM-03, has 2 direct importers and is reached transitively by 103 of 219
  modules. Under C, the modules that can name it number 49, the ones importing
  `ports/file` or `ports/ports`.
- **Against `N47`.** 289 of 394 files name at least one of the prelude's 35
  externs (token scan, comments and strings stripped). `N47`'s plan rests on
  the prelude carrying the moved port's names "to every one of its importers
  with no edit" (`enforcement-N47.md:96-97`).
- **E219's fixtures.** Under every rule G4, G5 and G6 are refused at load: the
  owners are `e219fx/who`, the root and `e219fx/who`. A1 to A3, W1, W2 and G1
  to G3 and G7 are clean. `r-sec` (A2) is refused under B and C for
  `capability/secret` naming `ports/sock`'s `Sock`, `SendR` and `sock-send`.

**Prior art.** Fetched 2026-10-10 and **not pinned**. Pinning writes to
`.planning/sources/`, which is outside this run's write surface, so the pins are
owed to a `research` run.

- *Haskell 2010 Report, ch. 5* (`haskell.org/onlinereport/haskell2010/haskellch5.html`).
  The rule is direct: *"Every module in a Haskell program must be closed. That
  is, every name explicitly mentioned by the source code must be either defined
  locally or imported from another module."* An import stops at the importer:
  *"If the export list is omitted, all values, types and classes defined in the
  module are exported, but not those that are imported."* Carrying is opt-in:
  *"The form “module M” names the set of all entities that are in scope with
  both an unqualified name “e” and a qualified name “M.e”."* The prelude is
  implicit: *"The Prelude module is imported automatically into all modules as
  if by the statement ‘import Prelude’, if and only if it is not imported with
  an explicit import declaration."* The same chapter names this tree's blob as
  an equivalence that holds only after scoping: *"A multi-module Haskell program
  can be converted into a single-module program by giving each entity a unique
  name, changing all occurrences to refer to the appropriate unique name, and
  then concatenating all the module bodies."*
- *The Rust Reference, Use declarations*
  (`doc.rust-lang.org/reference/items/use-declarations.html`). Not carried by
  default, opt-in at the import: *"Like items, use declarations are private to
  the containing module, by default. Also like items, a use declaration can be
  public, if qualified by the pub keyword. Such a use declaration serves to
  re-export a name."*
- Named and not read: Java's module dependences (JLS §7.7.1,
  `requires transitive`), dune's `implicit_transitive_deps` (the fetch returned
  the navigation only), and Standard ML's `open` (*The Definition of Standard
  ML*, revised 1997; the run stopped short of the module chapters). None of the three is
  quoted here.

## 3. The delta

The extent and the import forms are already in the text the loader reads, and a
correct owner map already exists, outside the closure, in `evidence/blob-owner`.
What is missing:

1. **An owner per name inside the loader.** `SEnv` holds five flat name lists
   with no owner (`surface.chiral:75-85`). The `sig-charge` record covers 20 of
   219 module files.
2. **A visible set per extent.** `import` is a no-op (`parse.chiral:1303`), so
   no extent has one.
3. **The check at the one lookup site**, `resolve` (`surface.chiral:118-132`),
   including the hoisted `data` group. The hoist elaborates every `data` form
   before any extent is open (`parse.chiral:627-643`), so the group needs each
   form's extent before it elaborates.
4. **A `Reason` constructor carrying module, name and owner.** The row cell asks
   for a `Judg` arm. `Judg` arms are payload-free by design
   (`diag.chiral:95-98`), and `:122` keeps one `Reason` per evidence shape.
5. **The tree's own uses brought inside the rule, before the rule lands**,
   because `prog/compiler.prog` is refused under B and C. That is 315, 202 or 0
   lines by the rule chosen, plus the one `dispatch` forward declaration under
   every rule.
6. **A gate and its mutants.**

**A correction to the row cell.** It reads "PRB-112's two orders as its refusal
and its admit". Under the rule both orders are refused, since `lk/b` imports
nothing of `lk/a`, and the census flags both. The admit is `lk/b` with
`(import "lk/a")` added.

**Unmeasured.** The census read only root files. 79 `(import "...")` lines in
20 `tools/test/*.sh` scripts build programs inline, and those programs were not
read. The SPEC stage owes that count. The load-time cost of the check is also
unmeasured.

**Verdict:** a real delta, sized by the rule §5 question 1 chooses.

## 4. The shapes

### Axis 1: does an import carry names onward (open question 1)

#### Shape A: transitive
- **Form:** an extent sees its own names and those of every extent in its
  import closure.
- **Costs:** the least. 2 roots, one site (`dispatch`), 0 import lines, and
  `N47` stands as designed.
- **Forbids:** the PRB-112 order dependence, but only that. A module that
  imports anything reaching `ports/ports` can name the file crossings: 103 of
  219 modules. No published system surveyed here makes transitive visibility
  its only mode.

#### Shape B: direct, nothing carried
- **Form:** an extent sees its own names and those of the extents it imports
  itself. Haskell's and Rust's default, with no re-export form.
- **Costs:** 315 import lines in 161 files, 66 of them in 22 compiler files
  (measured byte-identical on the compiler). `ports/ports` stops being useful
  as a façade. `N47` must add an import of its port to every file that names a
  primitive, 289 files.
- **Forbids:** any name reaching a module except by that module's own line. The
  naming boundary becomes per module.

#### Shape C: direct, with an explicit carry on an import
- **Form:** B, plus a mark on an import form saying it carries its names onward
  to the importer's importers. This is Rust's `pub use` at the import site, and
  Haskell's `module M` entry does the same job from the export list. With
  `ports/ports` marking its ten imports and the prelude marking `N47`'s port,
  the fix is 202 lines and 97 roots, and `N47` costs one mark.
- **Costs:** the 202 lines; one new surface form, the mark, in
  `parse.chiral`'s import arm; and a constraint on `N54`: its export form must
  read the carried names as exported by the carrier, or the two forms disagree.
- **Forbids:** what B forbids, except where a module states its carry in its
  own text.

### Axis 2: where the import set comes from (open question 3)

**The tree settles it: from the extent's `import` forms.** The marker cannot
carry the root's set, because the root gets no marker (`bin/chirality-resolve.sh:250-258`;
`lib/evidence/blob-owner.chiral:17-19`), and 109 of the 161 files under B are
roots. A set written on the marker would also be a second statement of what the
`import` forms already say, the defect `loader.chiral:155-158` names. The forms
are enough: no import follows a definition in any of 394 files, and every
import names an already-closed extent in all 178 blobs.

### Axis 3: where the check runs

**The tree settles it: inline at `resolve`.** A pre-pass over the read forms
reusing `bo-owners` and `bo-refs` would pull `evidence/` into the compiler
closure against `blob-owner.chiral:7-13`. It would also make E219's judge import
a module the compiler holds (`records/author-calls.md:545`), and it would
duplicate the elaborator's binder scoping in a second walk. `blob-owner` keeps
its place outside the closure, and the gate's census row uses it as the
independent reading.

## 5. The call

- **Chosen:** axes 2 and 3 as the tree settles them. Axis 1 is NEEDS-AUTHOR,
  recommending **Shape C**.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Does an import carry the imported module's names onward? | **NEEDS-AUTHOR** | Below, in plain words. No settled document derives it: `MAP.md:54-64` makes the import the way one module reaches another, which a transitive chain satisfies too. Owes a row in [[records/author-calls]], carried out of this run. |
| 2 | How many modules the refusal reddens the day it turns on | RESOLVED, measured | §2's census: A 2 roots; B 141 of 177, 315 lines in 161 files; C 97 and 202. The fix lands **before** the rule, measured byte-identical on the compiler under B. |
| 3 | Import set on the end marker or from the `import` forms | RESOLVED: the forms | Axis 2. The root has no marker. A marker set is a second source of truth (`loader.chiral:155-158`). |
| 4 | A `declare` whose `def` sits in another extent | RESOLVED: refused like any other use; the one site restructured | The row's own rule: `dispatch` uses a name its extent does not define and cannot import without a cycle. A `declare` is a forward signature for mutual recursion inside one module (`parse.chiral:600-604`), and the blob order is acyclic. One site in 178 blobs. |
| 5 | An implicit prelude, as Haskell §5.6 has | RESOLVED: no | It saves 4 roots under B and 5 under C, and it puts back the one name nobody wrote an import for. 178 of 219 module files already import the prelude by name. |
| 6 | `Judg` arm or `Reason` constructor | RESOLVED: `Reason` | `diag.chiral:95-98` keeps `Judg` payload-free. `:122` keeps one `Reason` per evidence shape, and this one is module, name and owner. |
| 7 | E219's fixtures G4 to G6, which load today and are refused once this lands | RESOLVED: this element's build re-expects them | The suite is red between the rule and the fixtures, so one commit carries both. Under B and C, `r-sec` (A2) gains its import too. |
| 8 | The 79 inline-program import lines in 20 gate scripts | Owed measurement; no decision | The SPEC stage counts them under the chosen rule before step 1's line list is final. |

**NEEDS-AUTHOR, question 1: does an import carry names onward?**
*In plain words.* If module B imports module A, and A imports the prelude, may B
use prelude names without importing the prelude itself? Today B may use any
name loaded before it, imported or not. That is PRB-112, and it is what this row
removes. What is left to decide is how far an import reaches.
**Options.**
**(A) Yes, the whole import chain is visible.** Two roots break today, one
forward declaration in `prog/scriba/dispatch.chiral` to restructure, and
nothing else changes. But any module that imports anything reaching the ports
façade can still name the file crossings, 103 of 219 modules.
**(B) No. A module sees only what it imports itself**, the default in Haskell
2010 and in Rust. 141 of 177 roots break today. The fix is 315 import lines in
161 files, 66 of them in 22 compiler files, and it was measured to leave the
compiler byte-identical. The ports façade stops working, and `N47`'s plan (the
prelude passing the moved primitives on) stops working: 289 files name one.
**(C) No by default, with a mark on an import that passes it on**, like Rust's
`pub use` or Haskell's `module M` export. The fix is 202 lines in 94 files. The
ports façade marks its ten imports, the prelude passes `N47`'s port on with one
mark, and `N54`'s export form must agree with the mark.
**Recommended:** (C). It is the published default, and it puts every name a
module reaches in that module's own text or in a mark it can read.

## 6. The mint packet

- **Elements:** one. The owner map, the visible set, the check, the `Reason`
  constructor, the tree's import lines, E219's re-expected fixtures and the
  gate constrain each other: the compiler cannot load its own blob under the
  rule until the lines land, and the suite is red between the rule and the
  fixtures. The carry mark, if (C) is ruled, is inside the same element,
  because the line census under (C) assumes it.
- **Band:** none. `E184-E189` is spent and bands are advisory
  (`docs/decisions/decision-lane-split.md:39-49`). `--mint` takes the next
  free number; the catalog ends at E241.
- **Catalog row:**
  `| E<NN> | **A name its module neither defines nor imports is refused at load.** Each extent's visible set is read from its own \`import\` forms as the loader passes them; every name the elaborator resolves carries its owning extent; \`resolve\` refuses a name whose owner is neither the current extent nor visible to it, as \`r-unimported\` naming the module, the name and the owner. A \`declare\` is completed in its own extent. The answer no longer depends on blob order (PRB-112) | law | Haskell 2010 ch. 5 (a module is closed; imports are not re-exported unless named), the Rust Reference's use declarations (private by default, \`pub use\` re-exports); both unpinned | PAPER | the naming boundary LIM-03 accepts holds by blob order alone, and \`N54\`'s kept constructors, \`K55\` and \`K57\` rest on a name not reaching a module that did not ask for it | SH |`
- **Ledger row:**
  `| E<NN> | import-scope | design | **Name scope by import.** Owner per name in \`SEnv\`, visible set per extent from its \`import\` forms, the check at \`resolve\`, \`r-unimported\` in \`Reason\`. The tree's import lines land first, byte-identical on the compiler. The rule's reach (transitive, direct, or direct with a carry mark) is the author's, \`docs/arcs/parts/enforcement-N53.md\` §5 question 1. Modules: \`surface/surface\`, \`surface/parse\`, \`typing/diag\`. | \`enforcement/N53\`, PRB-112 | SH |`
- **Size.** The basis is the sites §2 names. Estimates are marked as such.

| step | what | files, lines | build |
|---|---|---|---|
| 1 | the tree's own uses brought inside the rule, plus the `dispatch` forward declaration | A: 1 file. B: 315 lines in 161 files (measured). C: 202 lines in 94 files (measured) plus 10 marks on `ports/ports`; plus the gate scripts' inline programs (unmeasured) | the build rule. Under B, `C1` was measured **byte-identical to the tracked binary**; C is expected to match, and its marks parse only after step 2, so under C the marks ride step 2 |
| 2 | owner per `SEnv` entry (11 lines build or match `senv` across `parse.chiral` and `surface.chiral`); the import arm records the key (`parse.chiral:1303`); `handle-end-module` closes the extent's set; the hoisted `data` group elaborated per extent; the check in `resolve`; `r-unimported` and its renderers in `diag.chiral` | 3 compiler files, estimated 150 to 220 lines | the build rule. Emission is untouched, so convergence is expected at `C1 == C2`. `C1` must load the compiler's own blob under the rule, which is why step 1 lands first |
| 3 | the gate: a new phase at the next free number. Rows: PRB-112's `lk/a`/`lk/b` refused in both orders, naming `lk/b secret-a lk/a`; the admit with the import added; a declare-across-extents refusal; a hoisted-`data` refusal (the shape of E219's fixture G5, `r-hoist`); under A a transitive admit, under B and C a transitive refusal and, under C, a carried admit; and a census row over every live root reading 0 through `evidence/blob-owner`, the independent reader outside the closure. E219's G4 to G6 re-expected as load refusals, and A2 under B and C | 1 script, 1 judge, about 8 fixtures; estimated 250 to 350 lines | none |

  **Mutants:** M1, the import arm back to a no-op, reddens the admit rows. M2,
  the check in `resolve` answering true, reddens every refusal row and the
  census row. M3, the visible set one level wrong (transitive under B or C,
  direct under A), reddens the transitive row. M4, `r-unimported` naming the
  current extent as the owner, reddens the evidence comparison.
- **Related:** [[arcs/enforcement-arc]]; `enforcement/N54` (reuses the owner
  map; under C, its export form must read carried names);
  `enforcement/N47` (its "no edit" reading at `enforcement-N47.md:96-97` holds
  under A and C only); `enforcement/N46` (its K1 marker is untouched by this
  row); E219 (fixtures re-expected; `blob-owner` reused as the census reader);
  `crypto-primitives/K55`, `K57`, `K44`, E206.
