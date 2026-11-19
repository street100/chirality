---
row: enforcement/N53
arc: enforcement
title: a name its module neither defines nor imports is refused at load. `records/lenses/problems.md` PRB-112. `import` installs nothing (`lib/surface/parse.chiral:1295-1301`): the blob inlines every module once in dependency order, so a name is in scope for every form after its declaration, whatever that form's module imports. Measured 2026-10-03: `lk/b`, importing only `prelude/prelude`, calls `secret-a` from `lk/a`; with `lk/a` first in the blob the root compiles and exits 42, with `lk/b` first it is refused `load: unknown name secret-a`. The `N47` design measured the transitive and sibling cases the same way (`docs/arcs/parts/enforcement-N47.md:88-92`). The naming boundary `records/lenses/limits.md` LIM-03 accepts and `docs/arcs/tool-authority-arc.md:90` files IMPLEMENTED holds by blob order alone. The loader already knows each extent: the provider writes `(end-module "<key>")` after every module (`bin/chirality-resolve.sh:257`), the loader closes the coordinate there (`lib/module/loader.chiral:119-137`), and `N46`'s Shape K1 adds the kind to the same marker (`docs/arcs/parts/enforcement-N46.md:236-238`). **Wanted**: each extent's import set read at load, a name resolved only from its own extent or an extent it imports, a `Judg` arm naming the module, the name and the name's owner, a registered gate with PRB-112's two orders as its refusal and its admit, and a run mutant. **Open for the design**: (1) whether an import carries the imported module's names onward, the question `N47` owes for the prelude's port, which the transitive probe admits today (`enforcement-N47.md:90`); (2) how many modules the refusal reddens the day it turns on, unmeasured, the prelude alone reaching 344 files by import; (3) whether the import set rides the end marker or is read from the extent's `import` forms. **Consumers**: `N54`, whose kept constructor reaches every later extent without this row; `crypto-primitives/K55`'s one-time key carrier, both options at `records/author-calls.md:704` waiting on PRB-112; `crypto-primitives/K57`'s callable internals, the named limit `:708` closes with GAP-28; `E206`'s `start` (`docs/arcs/parts/crypto-primitives-K4.md:245`) and `crypto-primitives/K44`'s snapshot (`docs/arcs/parts/crypto-primitives-K44.md:109`, `:211-214`); `E219`'s census, which puts PRB-112's refusal out of its scope (`docs/elements/specs/E219-user-naming-refusal-no-crypto-SPEC.md:81`, `:356`) and keeps a PRB-112 blob as its row G4 (`:297`), a blob this row refuses at load once it lands. Rostered by `records/author-calls.md:708`, ruled 2026-10-06, first in its dependency order. **Blocking condition**: none measured
kind: law
origin: new
req: 1
status: audited
updated: 2026-11-18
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

Measured 2026-10-10 at `055aa57`. Code citations re-taken 2026-11-18 at `1d5565ec`; each one that moved carries its ⚑.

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
| the loader closes the open coordinate at the marker and refuses a name mismatch (`k-extent-name`) | `lib/module/loader.chiral:122-163`; `lib/surface/parse.chiral:1342-1361` `handle-end-module` ⚑ *read `:119-160` and `parse.chiral:1237` until 2026-11-18* | IMPLEMENTED | every compile |
| `import` is a no-op | `lib/surface/parse.chiral:1400-1408` ⚑ *read `:1295-1303` until 2026-11-18; the row cell's `:1295-1301` reads `:1400-1408` at `1d5565ec`* | IMPLEMENTED (this is the defect) | every compile |
| name lookup: one refusing function over flat lists, with no owner on any entry | `lib/surface/surface.chiral:87-99` (`SEnv`), `:206-221` (`resolve`, the only reader of the `se-*` lists that refuses) ⚑ *read "five flat lists", `:75-85`, `:118-132` and "the only reader" until 2026-11-18, and `:86-98` until the audit the same day. `SEnv` holds seven lists since E39's `shapes` and E260's `lin` (`2409f649`); `head-shape` (`:247-259`) also reads `atoms`, `ctors`, `datas` and `shapes`, totally, and refuses nothing* | IMPLEMENTED | every elaborated name |
| a second name site that never reaches `resolve`: a case arm's constructor. `elab-arms` hands the arm's `cname` to `carm` and reads it only through the total `shape-find` (`:116`), so a pattern names a constructor with no lookup that could refuse it. `evidence/blob-owner` counts a pattern's constructor as a reference (`blob-owner.chiral:31-32`) ⚑ *audit 2026-11-18: until then this design read `resolve` as the one site* | `lib/surface/surface.chiral:388-396` | IMPLEMENTED | every case arm |
| the five core atoms the loader holds before any extent opens, `I64`, `Str`, `Bytes`, `Region`, `Row`: no module defines them | `lib/surface/parse.chiral:507` (`base-senv`) ⚑ *audit 2026-11-18, new row* | IMPLEMENTED | every compile |
| a per-module owner record exists only for coordinated modules: `sig-charge` charges each head to the open `(module ...)` coordinate, and nothing is charged when none is open | `lib/module/loader.chiral:364-379` ⚑ *read `:362-376` until 2026-11-18* | IMPLEMENTED | 20 of 219 `lib/`+`prog/` module files carry a `(module ...)` form, so 199 charge nothing |
| the hoist: `data` and `porttype` install before the linear pass, so the install site has no extent position. Two loaders run the hoist: `load-source`, and `load-source-batched`, the one `compile-front` runs, with its own copy of phases 1 and 2 | `lib/surface/parse.chiral:730-743`, `:1424-1429`, `:1546-1581`; `lib/module/load-batch.chiral:96-124` ⚑ *read `parse.chiral:627-643`, `:1318-1323` alone until 2026-11-18; E260 wrote rule 3's table into both loaders (`2409f649`)* | IMPLEMENTED | every `data` form |
| the refusal vocabulary: `Judg` holds the judgments whose only evidence is their subject, and `Reason` keeps one constructor per evidence shape | `lib/typing/diag.chiral:95-120`, `:129-153` ⚑ *read `:95-118`, `:122-142` until 2026-11-18, and "`Judg` arms carry no payload" until the audit the same day: one arm, `jg-kind-not-erased` (`:116`), carries a kind string. E261 added `r-port` (`:151-153`): a subject and two strings, the def, the crossing and the profile* | IMPLEMENTED | every load refusal |
| **E219's blob reader, the prior art**: splits a blob at the markers (`bo-split` `:139`), reads each extent's imports (`bo-imports` `:159`), maps every defined name to its owning extent over the whole blob (`bo-owners` `:225`), and reads each form's references with binders skipped (`bo-refs` `:359`). It stays outside the compiler closure by its own rule (`:7-13`) | `lib/evidence/blob-owner.chiral` (368 L, built `f139445`) | ENFORCED as E219's reader (phase 44, MU1 killed) | `prog/gate-user-refusal.chiral` |
| E219's owner-based refusal, scoped to crypto extents and checked against an allowed set rather than an import set | `lib/evidence/user-refusal.chiral:144-155` `ur-foreign-syms` | ENFORCED (phase 44) | phase 44 |
| E219's fixtures G4 (`r-noimp`), G5 (`r-hoist`) and G6 (`r-decl`), each a PRB-112 blob that loads today; row F0 asserts that every fixture loads | `prog/gate-user-refusal.chiral:25`, `:181-183`, `:194-196` ⚑ *read `:179-181`, `:192-194` until 2026-11-18* | ENFORCED | phase 44 |
| the defect, measured in both orders | `records/lenses/problems.md:1575-1586` (PRB-112) ⚑ *read `:1574-1586` until 2026-11-18*; `docs/arcs/parts/enforcement-N47.md:86-97` (transitive and sibling) | n-a | n-a |
| new since 2026-10-10 beside the work, none of it the check. E261's port gate judges the crossings a composite's defs name against a profile's port set, over the whole composite with no extent. E315's step c reads the root extent's def names from `src` by a text scan for the last marker. E328 carries a pending `declare` as `gb-declared` on the Sig's globals entry, `(Pair Str (Pair Term GBody))`, and adds a second way to complete one, a four-item `def` over the pending declare | `lib/typing/port-gate.chiral:1-27`; E315 SPEC `:66-67`, `:200`; E328 SPEC `:18-29` | IMPLEMENTED (E261); E315 step c and E328 audited, unbuilt | E261: every profiled compile |

**The census.** A scratch probe ran 2026-10-10. It is
`/root/.claude/hermes/cache/scratch/n53/census.chiral`, which imports
`evidence/blob-owner`, about 100 lines, and stays uncommitted (⚑ *gone by 2026-11-18; §5's check 1 rebuilds it*). For each extent of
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
| C: direct, with `ports/ports` carrying its ten imports onward | 97 | n-m | 202: 88 in 32 modules, 113 in 62 roots ⚑ *the parts sum to 201; §5's check 1 re-measures, with nine marks on `ports/ports`* | 62 lines in 19 modules |
| C plus an implicit prelude | 92 | n-m | 162 | 45 |
| **C, re-measured 2026-11-18** at `709bf077`, nine marks on `ports/ports` | **126** of 249 | 1,413 | **258** in 117 files: 119 in 47 modules, 139 in 70 roots | **73 lines in 24 files**, `prog/compiler.prog` among the refused |
| A, re-measured the same run | **2** (the same two scriba roots) | 2 | 1, and the `dispatch` declare | 0 |
| C with a tenth mark, on the prelude import, the same run | 126 | 1,396 | 255 | 73 |
| **C with the two-owner refusal counted**, re-measured 2026-11-18 at `95f761b6`, nine marks ⚑ *new row, `E331` SPEC §2 (`:71`); the rows above read a use as visible when any owner is visible* | **159** of 261: 127 by a name no visible extent owns, 40 by two visible owners, **32 of them by that alone** | n-m | **263** in 119 files: 122 in 48 modules, 141 in 71 roots; the two-owner repair below | **75 lines in 24 modules**, plus 2 in `prog/compiler.prog` |

- **The two transitive hits are one site.** `prog/scriba/dispatch.chiral:55` (⚑ *read `:54` until 2026-11-18*)
  declares `command-loop-inner`. The def sits in `scriba/command-loop`, which
  imports `dispatch` (`prog/scriba/command-loop.chiral:24`), so importing back
  would be a cycle. Across all 178 blobs this is the only `declare` whose `def`
  sits in another extent. ⚑ *Still the only such declare at the audit's
  re-measure, 2026-11-18, which finds a second transitive site in the same two
  roots, `scriba/str-edit`'s `append`, below.*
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

**The re-measure, 2026-11-18** (⚑ *the audit's, §5 check 1*). The probe was
rebuilt on `evidence/blob-owner` as a reader that prints, per extent, its key,
its `bo-imports`, its `bo-defined` names and its `bo-refs`; the set logic ran
beside it, and both stay uncommitted in the audit's scratch directory. The run
set is every non-symlink root with a `compile-main` under `lib/` and `prog/`,
plus `prog/*.{prog,chiral}`, `prog/samples/*.prog` and
`tools/test/samples/*.{prog,chiral}`: 251 files, 250 resolved
(`prog/gate-registration.chiral` still fails to resolve) and 249 read
(`tools/test/samples/shape-census-unreadable.chiral` is unreadable by design).
On the PRB-112 pair it flags `lk/b secret-a lk/a` in both orders and admits
`lk/b` importing `lk/a`. The run set grew from 177 to 249 read roots, so the
root counts are not comparable with the 2026-10-10 rows; the line counts are.
Two things the 2026-10-10 rows did not show:

- **A second transitive site.** `prog/scriba/str-edit.chiral` names
  `prelude/list`'s `append` (`:118-119`) and imports only `prelude/prelude`
  (`:16`): a PRB-112 use in the tree today, one import line under every rule.
- **A name held by two extents in one blob.** `blob-owner` assumes one owner
  per name because the loader refuses a second definition
  (`blob-owner.chiral:23-27`). That holds for globals and fails for
  constructors: `sp-ok` and `sp-err` are constructors of `ports/sock`
  (`lib/ports/sock.port:39-40`) and of `runtime/proc`
  (`lib/runtime/proc.chiral:68-69`) in 51 blobs, and of `shilpa/turn`
  (`prog/shilpa/turn.chiral:50`) in 2; `port` is `ports/ports`'s constructor
  and `scriba/puffer`'s extern (`prog/scriba/puffer.chiral:19`) in 2. Read
  with one owner, the first definer, 51 roots read refused under A for
  `runtime/proc` naming its own `sp-ok`. The figures above read a use as
  visible when any owner of the name is visible.
- **The two-owner refusal, counted** (⚑ *2026-11-18, `E331` SPEC §2 `:71`,
  re-taken at `95f761b6`; the audit's figures above admit every two-owner
  use*). The same probe, rebuilt on `evidence/blob-owner` with every owner
  `bo-owners` lists, over the same run set at `95f761b6` (261 read; the SPEC's
  259 at `4d8d2278` held the untracked `prog/gate-peel-index.chiral` and
  lacked `prog/gate-default-arm.chiral` and E269's two renamed samples). Rule C
  refuses **159 roots**: 127 for a name no visible extent owns (126 of 249 at
  the audit), 40 for a name two visible extents own, 32 of the 40 for that
  alone. The two-owner sites, and what clears each:
  - `evidence/gate-judge` matches `sp-err` and `sp-ok` in a case
    (`lib/evidence/gate-judge.chiral:171`, `:175`) and sees `runtime/proc`'s
    (`:32`) and `ports/sock`'s through the façade (`:31`). Every native judge's
    blob holds it: 31 roots, 25 of them refused by nothing else. Cleared by
    `(import "ports/ports")` becoming `ports/fd`, `ports/file` and `ports/stdio`,
    the façade ports it names: 3 lines for 1, one module.
  - `prog/samples/a5_proc_spawn.prog:15`, `:26`, the same two constructors in
    arms. Cleared by `ports/ports` becoming `ports/stdio`: 1 line for 1.
  - `port` in `scriba/file-io` (`:202`, `:259`), `scriba/command-loop`
    (`:2463`, `:2990`) and both scriba roots: `ports/ports`' constructor of
    `Port` (`lib/ports/ports.chiral:63`) and `scriba/puffer`'s extern
    (`prog/scriba/puffer.chiral:19`). Every use is `(port)` where a `Port` is
    wanted (`puffer-new` at `puffer.chiral:143`, the `handle` field at `:37`),
    so each site needs `ports/ports` for the constructor and `scriba/puffer`
    for the rest. No import set clears it. The repair is at the definition:
    puffer's extern stub, which nothing in `lib/` or `prog/` calls, renamed
    or removed. 2 roots,
    both also refused for an unowned name.
  - `E322`'s fixtures `tools/test/samples/le42/s1`, `s2`, `s5` (arms on
    `ports/sock` against `runtime/proc`) and `s4`, `s4l`, `s6` (a root's own
    `sp-err` or `sp-ok` against `ports/sock`'s, in an arm and in a plain use).
    6 roots, re-expressed as the SPEC's step 1b states, since their subject is
    the two constructors in one blob.
  - Outside the run set: `tools/test/samples/e257/e257-show.chiral` (SPEC §2).

  So the two-owner refusal costs 2 façade lines replaced by 4 port lines, one
  stub in `scriba/puffer`, and the six `le42` fixtures, and it clears 32 roots
  that nothing else refuses. Most of that count rests on a case arm: the
  `gate-judge` site, `a5_proc_spawn` and `s1`, `s2`, `s5` match the
  constructor in arms and never construct it. Under
  `records/author-calls.md:787`'s option (b), an arm resolved by the
  scrutinee's type as `E322` does above erase, the refusal reaches only the
  plain uses: 5 roots (`s4`, `s4l`, `s6` and the two scriba roots), 3 of them
  by it alone. The figures here are option (a)'s, the call's recommendation,
  which is unruled.

**Prior art.** Fetched 2026-10-10 and **not pinned**. Pinning writes to
`.planning/sources/`, which is outside this run's write surface, so the pins are
owed to a `research` run. ⚑ *Read "not pinned" for the Haskell chapter until
2026-11-18: it was pinned 2026-11-07 as `ENTH2010` (`records/findings.md` FD-162),
and the quotes below sit at `ENTH2010:1434` (closed), `:476-478` (imported names
not exported), `:594-596` (`module M`), `:1522` (the implicit Prelude) and `:58`
(concatenation). The Rust Reference stays unpinned and owed.*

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

1. **An owner per name inside the loader.** `SEnv` holds seven flat name lists
   with no owner (`surface.chiral:87-99`; ⚑ *read five lists at `:75-85` until
   2026-11-18, and `:86-98` until the audit the same day*). The `sig-charge`
   record covers 20 of 219 module files. The five core atoms of `base-senv`
   (`parse.chiral:507`) have no owner and stay visible to every extent.
2. **A visible set per extent.** `import` is a no-op (`parse.chiral:1408`; ⚑
   *read `:1303` until 2026-11-18*), so no extent has one.
3. **The check at both name sites**, `resolve` (`surface.chiral:206-221`) and
   a case arm's constructor in `elab-arms` (`:388-396`), which never reaches
   `resolve` (⚑ *audit 2026-11-18: read "the one lookup site, `resolve`" until
   then; a pattern on an unimported constructor would load under a check at
   `resolve` alone, and `N54`'s "cases one" rests on the same site*),
   including the hoisted `data` group. The hoist elaborates every `data` form
   before any extent is open (`parse.chiral:733-743`), so the group needs each
   form's extent before it elaborates, in both loaders that run the hoist
   (`parse.chiral:1546-1581`, `load-batch.chiral:96-124`). ⚑ *Read
   `:118-132`, `:627-643` and one loader until 2026-11-18.*
4. **A `Reason` constructor carrying module, name and owner.** The row cell asks
   for a `Judg` arm. `Judg` holds the judgments whose only evidence is their
   subject (`diag.chiral:95-99`), and `:129` keeps one `Reason` per evidence
   shape (⚑ *read `:95-98`, `:122` until 2026-11-18, and "`Judg` arms are
   payload-free by design" until the audit the same day: `jg-kind-not-erased`
   carries a kind string, `:116`*).
5. **The tree's own uses brought inside the rule, before the rule lands**,
   because `prog/compiler.prog` is refused under C. That is 258 lines in 117
   files, re-measured 2026-11-18 by §5's check 1 (202 in 94 on 2026-10-10),
   plus the one `dispatch` forward declaration. ⚑ *Read "315, 202 or 0 lines by the rule
   chosen" until 2026-11-18; C was ruled 2026-10-14
   (`records/author-calls.md:732`).*
   ⚑ *2026-11-18, `E331` SPEC §2 `:71`: 263 lines in 119 files at
   `95f761b6`, the tree having grown, and the 258 counted no two-owner use.
   Counted, 40 more roots refuse, 32 by that alone; their repair is 2 façade
   lines replaced by 4 port lines, `scriba/puffer`'s `port` stub, and `E322`'s
   six fixtures (§2).*
6. **A gate and its mutants.**

**A correction to the row cell.** It reads "PRB-112's two orders as its refusal
and its admit". Under the rule both orders are refused, since `lk/b` imports
nothing of `lk/a`, and the census flags both. The admit is `lk/b` with
`(import "lk/a")` added.

**Unmeasured.** The census read only root files. 79 `(import "...")` lines in
20 `tools/test/*.sh` scripts build programs inline, and those programs were not
read. The SPEC stage owes that count. The load-time cost of the check is also
unmeasured.

**Verdict:** a real delta, sized by Shape C. ⚑ *Read "sized by the rule §5
question 1 chooses" until 2026-11-18.*

## 4. The shapes

### Axis 1: does an import carry names onward (question 1, ruled C 2026-10-14)

#### Shape A: transitive
- **Form:** an extent sees its own names and those of every extent in its
  import closure.
- **Costs:** the least. 2 roots, one site (`dispatch`), 0 import lines, and
  `N47` stands as designed. ⚑ *At the audit's re-measure, 2026-11-18: the same
  2 roots, two sites, 1 import line (`scriba/str-edit`'s `append`).*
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
  the fix is 202 lines and 97 roots, and `N47` costs one mark. ⚑ *Re-measured
  at the audit 2026-11-18 with nine marks: 258 lines, 126 of 249 roots (§5
  check 1).*
  ⚑ *2026-11-18, `E331` SPEC §2 `:71`, at `95f761b6`: 263 lines, and 159 of
  261 roots once a use two visible owners hold is counted (§2).*
- **Costs:** the lines (258 at the audit); one new surface form, the mark, in
  `parse.chiral`'s import arm and in both providers' import readers; and a
  constraint on `N54`: its export form must read the carried names as exported
  by the carrier, or the two forms disagree. ⚑ *Read the mark as `parse.chiral`'s
  alone until 2026-11-18. Both providers read an import only as exactly
  `(import "<key>")`: the shell's `grep -oE '\(import "[^"]+"\)'`
  (`bin/chirality-resolve.sh:115-117`) and `collect-imports`'s `(cons target nil)`
  (`lib/module/resolve.chiral:89-96`). A marked import read by either today drops
  out of the closure. `bo-imports-go` reads item 1 and already passes a trailing
  mark (`lib/evidence/blob-owner.chiral:149-157`).*
- **Forbids:** what B forbids, except where a module states its carry in its
  own text.

### Axis 2: where the import set comes from (open question 3)

**The tree settles it: from the extent's `import` forms.** The marker cannot
carry the root's set, because the root gets no marker (`bin/chirality-resolve.sh:250-258`;
`lib/evidence/blob-owner.chiral:17-19`), and 109 of the 161 files under B are
roots. A set written on the marker would also be a second statement of what the
`import` forms already say, the defect `loader.chiral:158-161` names (⚑ *read `:155-158` until 2026-11-18*). The forms
are enough: no import follows a definition in any of 394 files, and every
import names an already-closed extent in all 178 blobs.

### Axis 3: where the check runs

**The tree settles it: inline in the elaborator, at `resolve` and at a case
arm's constructor** (`surface.chiral:206-221`, `:388-396`; ⚑ *read "inline at
`resolve`" until the audit, 2026-11-18*). A pre-pass over the read forms
reusing `bo-owners` and `bo-refs` would pull `evidence/` into the compiler
closure against `blob-owner.chiral:7-13`. It would also make E219's judge import
a module the compiler holds (`records/author-calls.md:545`), and it would
duplicate the elaborator's binder scoping in a second walk. `blob-owner` keeps
its place outside the closure, and the gate's census row uses it as the
independent reading.

## 5. The call

- **Chosen:** axes 2 and 3 as the tree settles them, and axis 1 **Shape C**,
  ruled 2026-10-14 (`records/author-calls.md:732`). ⚑ *Read "Axis 1 is
  NEEDS-AUTHOR, recommending Shape C" until 2026-11-18.*

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Does an import carry the imported module's names onward? | **RULED: C**, 2026-10-14 | `records/author-calls.md:732`. The rule and its five nuances follow the table. ⚑ *Read NEEDS-AUTHOR, with a row owed in [[records/author-calls]], until 2026-11-18.* |
| 2 | How many modules the refusal reddens the day it turns on | RESOLVED, measured; C re-measured at the DESIGN audit | §2's census: A 2 roots; B 141 of 177, 315 lines in 161 files; C 97 and 202, re-taken at the audit 2026-11-18 as 126 of 249 roots and 258 lines in 117 files (check 1). The fix lands **before** the rule, measured byte-identical on the compiler under B. |
| 3 | Import set on the end marker or from the `import` forms | RESOLVED: the forms | Axis 2. The root has no marker. A marker set is a second source of truth (`loader.chiral:158-161`; ⚑ *read `:155-158` until 2026-11-18*). |
| 4 | A `declare` whose `def` sits in another extent | RESOLVED: refused like any other use; the one site restructured | The row's own rule: `dispatch` uses a name its extent does not define and cannot import without a cycle. A `declare` is a forward signature for mutual recursion inside one module (`parse.chiral:705-709`; ⚑ *read `:600-604` until 2026-11-18*), and the blob order is acyclic. One site in 178 blobs. The check covers both ways a declare completes: a three-item `def` (`parse.chiral:689-691`) and E328's four-item `def` over a pending declare (E328 SPEC `:18-29`, audited, unbuilt); whichever of E328 and this element lands second carries the check into the other's path. The check reads the declare's owner off the `SEnv` entry in `handle-finish` and `handle-def4` (`parse.chiral:669`, `:694`) and fires only on a pending declare; a def over a held definition stays E328's `r-redeclared`. The one site is the scriba row E328's step 1b files, `command-loop-inner`'s declare moved beside its definition (E328 SPEC `:165-172`); whichever lands first makes the move and the other finds it made. ⚑ *Audit 2026-11-18: the site and the reason split added.* |
| 5 | An implicit prelude, as Haskell §5.6 has | RESOLVED: no | It saves 4 roots under B and 5 under C, and it puts back the one name nobody wrote an import for. 178 of 219 module files already import the prelude by name. |
| 6 | `Judg` arm or `Reason` constructor | RESOLVED: `Reason` | `diag.chiral:95-99` keeps `Judg` for judgments whose only evidence is their subject (⚑ *read "payload-free" until the audit, 2026-11-18; `jg-kind-not-erased` carries a kind string, `:116`*). `:129` keeps one `Reason` per evidence shape, and this one is module, name and owner. E261's `r-port` (`:151-153`), a subject and two strings, is the nearest shape built. ⚑ *Read `:95-98`, `:122` until 2026-11-18.* |
| 7 | E219's fixtures G4 to G6, which load today and are refused once this lands | RESOLVED: this element's build re-expects them | The suite is red between the rule and the fixtures, so one commit carries both. Under C, `r-sec` (A2) gains its import too. |
| 8 | The 79 inline-program import lines in 20 gate scripts | Owed measurement; no decision | The SPEC stage counts them under the chosen rule before step 1's line list is final. |

⚑ *2026-11-18, question 2, `E331` SPEC §2 `:71`, re-taken at `95f761b6`: the
audit's 126 of 249 roots and 258 lines counted no use two visible owners hold.
Counted, C refuses 159 of 261 roots, 127 for an unowned name and 40 for two
visible owners, 32 of them for that alone; 263 lines in 119 files, 75 in 24
compiler modules plus 2 in `prog/compiler.prog`. The two-owner repair is §2's:
2 façade lines replaced by 4 port lines, one `scriba/puffer` stub, the six
`le42` fixtures.*

**Question 1, ruled: Shape C.** Ruled 2026-10-14 by the author
(`records/author-calls.md:732`): *"I think that C is the correct call make sure
nuances are correct though"*. The ruling settles whether an import carries
names onward. ⚑ *This block read NEEDS-AUTHOR with options (A), (B) and (C)
until 2026-11-18; the options stand at `:732`.*

**The rule.** An extent sees the names it defines and the exports of every
module it imports. A module's exports are the names it defines, as `N54`
narrows them once it lands, and the exports of every module it imports with a
carry mark. An import without the mark gives its importer the imported
module's exports and passes nothing on. Marks compose: each hop of a carried
chain is a mark in its carrier's own text. A name's owner is the extent that
defines it. A carrier owns nothing, so `r-unimported` names the definer. A
global installs once across the blob (`r-redeclared`; E328 makes it one entry),
so the visible set filters and never renames, and Haskell's renaming step
(`ENTH2010:58`) has no counterpart here. A constructor does not: two data types
in two extents can hold one constructor name, and a constructor and an extern
can share one (§2's re-measure: `sp-ok`, `sp-err`, `port`). So the check reads
every entry of the name and keeps those whose owner is visible: none is
`r-unimported`, naming each owner; one is the name; two visible owners is a
refusal at the use, Haskell's rule that a mentioned name must resolve to one
binding and an unmentioned clash is no error (`ENTH2010:1320-1330`). Today the
lookup takes the most recent entry (`surface.chiral:213`, `assoc`), so a module
naming `ports/sock`'s `sp-ok` after `runtime/proc` loaded would get
`runtime/proc`'s. ⚑ *Read "A name installs once across the blob" until the
audit, 2026-11-18.* A name no module defines, the five
core atoms of `base-senv` (`parse.chiral:507`), has no owner and is visible to
every extent. The rule reads at both name sites, `resolve` and a case arm's
constructor (§4 Axis 3). ⚑ *Audit 2026-11-18: the ownerless atoms and the
second site added.*
⚑ *2026-11-18, `E331` SPEC §2 `:71`: the two-owner clause refuses 40 roots at
`95f761b6`, 32 of them for nothing else (§2). Since the audit, `E322` (built
`6fd43edc`) resolves a case arm's constructor by the scrutinee's type above
erase, so at an arm the compiler knows which owner is meant. Whether the
clause still reads at a case arm is `records/author-calls.md:787`, unruled,
recommended (a), the clause at both sites as written here. Under (b), an arm
exempt, the clause reaches plain uses only and refuses 5 roots, 3 for nothing
else. §6's two-owner gate row stands under either answer when its refused
use is a plain one, and so does M7; a refusal written as an arm, and the
repair list's arm sites, are (a)'s.*

**The mark.** A trailing symbol inside the import form, `(import "<key>"
carry)`, the ruled question's own word. Both providers' import readers and the
loader's import arm accept it in one commit, before any mark lands (§4 Shape
C's ⚑). An unmarked `(import "<key>")` reads as it does today. Any other third
item, or a fourth, is refused at load by name, as `handle-end-module` refuses a
malformed marker (`k-extent-shape`, `parse.chiral:1342-1361`), and both
providers read the same two shapes so the closure cannot differ between them
(`chirality-resolve.sh:252-253` pins them byte for byte). ⚑ *Audit 2026-11-18:
the malformed mark added.*

**The nuances.** The ruling owes five checks on this design's audit, each
against the tree at that run. What the tree settles for each:

1. **The census under C, re-measured.** The probe is gone; the audit rebuilds
   it on `evidence/blob-owner` (`bo-split`, `bo-imports`, `bo-owners`,
   `bo-refs`). The 2026-10-10 row's parts sum to 201 against its 202, and E315
   steps a1 to a6 (`198b42c6` to `4609783f`) moved fixture defs into modules
   since. The re-measure counts **nine** marks on `ports/ports`. ⚑ *Measured at
   the audit, 2026-11-18, `709bf077` (§2's re-measure): **258 lines in 117
   files**, 119 in 47 modules and 139 in 70 roots, 73 of them in 24 files of
   the compiler closure; 126 of 249 read roots refused. A tenth mark, on the
   façade's prelude import, saves 3 lines (255), so nine marks cost three
   prelude imports. The line count rose from 202 with the tree; the root
   counts are over a run set grown from 177 to 249.* The façade's
   header gives its job as the nine registries, *importing "ports" still
   names the whole floor* (`lib/ports/ports.chiral:10-24`), and its body names
   no prelude name (`:54-63`, one `data Port`). A mark on its prelude import
   would carry 35 names through a module whose text uses none of them. An
   importer that leaned on that reach takes its own prelude import, and the
   re-measure counts it.
   ⚑ *2026-11-18, `E331` SPEC §2 `:71`, re-taken at `95f761b6` with every
   owner of a name read: 263 lines in 119 files (122 in 48 modules, 141 in 71
   roots), 75 in 24 compiler modules plus 2 in `prog/compiler.prog`; 159 of
   261 roots refused, 40 by two visible owners and 32 by that alone (§2). The
   audit's figures read a use as visible when any owner was.*
2. **The prelude's mark on `N47`'s port.** It lets every prelude importer name
   the moved externs, which is the prelude's reach today. All 35 are `->`
   spines (`lib/prelude/prelude.chiral:59-130`, 35 of 35), and the loader
   refuses a `->` extern whose name is a crossing-wraps key (E204,
   `lib/module/loader.chiral:461-474`, `jg-extern-pure-crossing`). So none of
   the 35 routes to a crossing, and the mark carries no authority. The reach C
   closes for the façade is the registries' crossings, `ports/file`'s among
   them (LIM-03). Constraint on `N47`: its port holds no crossing while the
   prelude marks it. A crossing moved there needs `=>` under E204, and then
   belongs in a registry imported by name.
3. **A mark carries a whole module.** An import names a whole module and has
   no item list (`MAP.md:54-64`; both providers read only that shape). The mark
   belongs to the import form, so it passes on what the form brought in, the
   imported module's exports. Narrowing what a module offers is `N54`'s export
   form. An item list on the mark would state a module's export set a second
   time, and two statements of one set drift (`loader.chiral:158-161`). The
   ruled option reads the same way: *"a mark on an import that passes it on"*
   (`records/author-calls.md:732`, option C). Haskell's `module M` carries a
   whole module (`ENTH2010:594-596`), and its export list can also name a
   single imported entity (`:476`); Rust's `pub use` names items or a glob,
   unpinned. So both published systems also carry by item. Here an item list
   would be a later form on the mark that changes no whole-module mark's
   meaning. ⚑ *Audit 2026-11-18: the option's text and the per-item prior art
   added.*
4. **A type carried under `N54` carries none of its constructors.** The carry
   composes over exports and never over definitions: a carrier passes on
   exactly the names its own import made visible to it. A constructor `N54`
   keeps in its module is visible to no importer, so no mark passes it on, at
   any depth. `N54`'s export form is the one narrowing point and a mark never
   widens it. The kept-constructor row lands with `N54`'s gate.
5. **No implicit prelude.** Question 5 holds: a module that names a prelude
   name imports `prelude/prelude` itself, or reaches it through a mark in a
   module it imports.

**Prior art.** Haskell 2010 ch. 5, pinned as `ENTH2010` (FD-162): an export
list leaves out imported names (`:476-478`) and `module M` carries them
(`:594-596`). The Rust Reference's `pub use` stays unpinned, owed to a
`research` run as §2 says.

## 6. The mint packet

- **Elements:** one. The owner map, the visible set, the check, the `Reason`
  constructor, the tree's import lines, E219's re-expected fixtures and the
  gate constrain each other: the compiler cannot load its own blob under the
  rule until the lines land, and the suite is red between the rule and the
  fixtures. The carry mark is inside the same element, because the line
  census under C assumes it. ⚑ *Read "if (C) is ruled" until 2026-11-18.*
- **Band:** none. `E184-E189` is spent and bands are advisory
  (`docs/decisions/decision-lane-split.md:39-49`). `--mint` takes the next
  free number; the catalog ends at E330 (⚑ *read E241 until 2026-11-18*).
- **Catalog row:**
  `| E<NN> | **A name its module neither defines nor imports is refused at load.** Each extent's visible set is read from its own \`import\` forms as the loader passes them; every name the elaborator resolves carries its owning extent; \`resolve\` and a case arm's constructor refuse a name whose owner is neither the current extent nor visible to it, as \`r-unimported\` naming the module, the name and the owner. An import gives its importer the imported module's exports; \`(import "<key>" carry)\` also passes them on to the importer's importers. A \`declare\` is completed in its own extent. The answer no longer depends on blob order (PRB-112) | law | Haskell 2010 ch. 5 (a module is closed; imports are not re-exported unless named), pinned \`ENTH2010\`; the Rust Reference's use declarations (private by default, \`pub use\` re-exports), unpinned | PAPER | the naming boundary LIM-03 accepts holds by blob order alone, and \`N54\`'s kept constructors, \`K55\` and \`K57\` rest on a name not reaching a module that did not ask for it | SH |`
- **Ledger row:**
  `| E<NN> | import-scope | design | **Name scope by import.** Owner per name in \`SEnv\`, visible set per extent from its \`import\` forms, the check at \`resolve\` and at a case arm's constructor, \`r-unimported\` in \`Reason\`. The tree's import lines land first, byte-identical on the compiler. The reach is direct with a carry mark, ruled 2026-10-14, \`records/author-calls.md:732\`. Modules: \`surface/surface\`, \`surface/parse\`, \`module/load-batch\`, \`module/resolve\`, \`typing/diag\`, and \`bin/chirality-resolve.sh\`. | \`enforcement/N53\`, PRB-112 | SH |`
- **Size.** The basis is the sites §2 names. Estimates are marked as such.

| step | what | files, lines | build |
|---|---|---|---|
| 1 | the tree's own uses brought inside the rule, plus the `dispatch` forward declaration | 258 lines in 117 files, 73 of them in 24 compiler files (re-measured at the audit 2026-11-18; 202 in 94 on 2026-10-10) plus 9 marks on `ports/ports` and 0 on the prelude until `N47`; plus the gate scripts' inline programs (unmeasured) ⚑ *read A, B and C figures and 10 marks until 2026-11-18* | the build rule. Under B, `C1` was measured **byte-identical to the tracked binary**; C is expected to match. The marks parse only after step 2 in the loader and both providers, so they ride step 2 |
| 2 | owner per `SEnv` entry (15 lines build or match `senv` across `parse.chiral` and `surface.chiral`); the import arm records the key and its mark (`parse.chiral:1408`); `handle-end-module` closes the extent's set and its exports; the hoisted `data` group elaborated per extent in both loaders (`parse.chiral:1546-1581`, `load-batch.chiral:96-124`); the check in `resolve` and in `elab-arms` (`surface.chiral:388-396`); the declare check in `handle-finish` and `handle-def4`; `r-unimported` and its renderers in `diag.chiral`; both providers' import readers accept the mark (`bin/chirality-resolve.sh:115-117`, `lib/module/resolve.chiral:89-96`) | 4 compiler files and 2 providers, estimated 180 to 260 lines ⚑ *read 11 lines, `:1303`, 3 files and 150 to 220 until 2026-11-18, and 170 to 250 until the audit added the case-arm site the same day* | the build rule. Emission is untouched, so convergence is expected at `C1 == C2`. `C1` must load the compiler's own blob under the rule, which is why step 1 lands first |
| 3 | the gate: a new phase at the next free number. Rows: PRB-112's `lk/a`/`lk/b` refused in both orders, naming `lk/b secret-a lk/a`; the admit with the import added; a declare-across-extents refusal; a case arm on an unimported module's constructor refused; a hoisted-`data` refusal (the shape of E219's fixture G5, `r-hoist`); an unmarked transitive refusal; a carried admit; a two-hop carried admit; a resolve row, a marked import found as a dependency by both providers; a malformed mark refused at load; a constructor name two extents hold, admitted from the one the module imports and refused when it imports both and names it; and a census row over every live root reading 0 through `evidence/blob-owner`, the independent reader outside the closure, taught the mark and a name with several owners. E219's G4 to G6 re-expected as load refusals, and A2. ⚑ *Read rows for A and B until 2026-11-18; the case-arm, malformed-mark and two-owner rows added by the audit the same day* | 1 script, 1 judge, about 12 fixtures; estimated 250 to 350 lines | none |

  ⚑ *2026-11-18, step 1's size, `E331` SPEC §2 `:71`, re-taken at
  `95f761b6`: 263 lines in 119 files, 75 in 24 compiler modules plus 2 in
  `prog/compiler.prog` (258, 117 and 73 in 24 at the audit, which counted no
  two-owner use). The two-owner refusal adds 40 refused roots to the run set,
  32 refused by nothing else, cleared by `evidence/gate-judge`'s and
  `a5_proc_spawn`'s façade imports narrowed (2 lines become 4), by
  `scriba/puffer`'s unused `port` extern renamed or removed (no import set
  clears it), and by `E322`'s six `le42` fixtures re-expressed (§2). Outside
  the run set, recounted from the SPEC's own output at `4d8d2278`, without
  a re-run: 22 roots under `tools/test/samples/*/` refuse by two owners, 12
  through `evidence/gate-judge`, cleared by the same lines, and 10 through
  `tools/test/samples/e257/e257-show.chiral`'s arms, 9 of the 22 by that
  alone. The gate scripts' inline programs are the SPEC's count, 82 import
  lines in 21 scripts, 3 to add. Under `records/author-calls.md:787`'s (b),
  the arm sites drop out and 5 run-set roots remain (§5's rule).*

  **Mutants:** M1, the import arm back to a no-op, reddens the admit rows. M2,
  the check in `resolve` answering true, reddens every refusal row whose use
  reaches `resolve`. M3, the visible set transitive with the marks ignored, reddens
  the unmarked transitive row. M4, `r-unimported` naming the current extent as
  the owner, reddens the evidence comparison. M5, the mark read as a plain
  import, reddens the carried admits. M6, the check in `elab-arms` removed,
  reddens the case-arm row alone. M7, the lookup back to the most recent entry,
  reddens the two-owner admit. M8, one import line of step 1 deleted from a
  live module in a scratch tree, reddens the census row, which reads the tree
  through `evidence/blob-owner` and no compiler mutant reaches. ⚑ *Read M3 for A
  and B until 2026-11-18. Until the audit the same day M2 also claimed the
  census row, which reads the blob and not the loader; M6 to M8 are the audit's.*
- **Order against E315 and E328** (⚑ *audit 2026-11-18, new*). E328's SPEC
  fixes its own chain, E315 steps b, c and d, then E328 (E328 SPEC `:92-93`).
  This element has no SPEC yet and lands after both, rebased on them; its SPEC's
  step 0 re-reads every line below on that base. If it ever lands first, the
  rebase falls on the other.
  - **E328 step 2** rewrites the Sig's globals entry over `GBody` and
    `load-def`, `load-declare` and `load-finish` in `module/loader` (E328 SPEC
    `:183-198`). This element edits none of them. Owners ride the `SEnv`, and
    the declare check reads the declare's owner there and the pending state
    through `sig-global-body`, which answers `none` on `gb-declared` after E328.
  - **The same functions, different lines.** E328 step 2 puts `load-close-unit`
    on the success arm of both loaders (`parse.chiral:1549-1553`,
    `load-batch.chiral:82-84`), whose hoisted `data` group this element splits
    per extent, and adds `jg-declare-undefined` to `Judg` where this element
    adds `r-unimported` to `Reason` (`diag.chiral`).
  - **E328 step 1b** files the scriba row that moves `command-loop-inner`'s
    declare, the one site of §5 question 4.
  - **E315 steps b to d** edit `compile-front`'s `peel-globals`,
    `compile-back`, `compile-all`, `upper/closconv`, a new
    `lowering/root-lowers` and `bin/chirality`'s stub comment (E315 SPEC §3).
    None of them touches `module/loader`, `load-def` or a file step 2 edits.
    The new module and its gate root join step 1's census, which the SPEC
    re-takes on the base that holds them. Step c's scan for the last marker
    (E315 SPEC `:66`) reads a marker this element leaves as it is.
- **Related:** [[arcs/enforcement-arc]]; `enforcement/N54` (reuses the owner
  map; its export form reads carried names, and is the one narrowing point,
  §5 check 4); `enforcement/N47` (its "no edit" reading at
  `enforcement-N47.md:96-97` holds with one prelude mark, and its port holds no
  crossing, §5 check 2); E328 (the declare check rides its completion path,
  §5 question 4, and the order above); E315 (the order above); `enforcement/N46` (its K1 marker is untouched by this
  row); E219 (fixtures re-expected; `blob-owner` reused as the census reader);
  `crypto-primitives/K55`, `K57`, `K44`, E206.
- **Depends on** (⚑ *2026-11-18, new*): `records/author-calls.md:787`,
  unruled, whether a case arm keeps the two-owner refusal now that `E322`
  (built `6fd43edc`) resolves an arm's constructor by the scrutinee's type.
  This design states (a), the call's recommendation; the count and the repair
  list in §2, §3 item 5, §5 and step 1 are (a)'s, and (b) shrinks them to the
  plain uses (§5's rule).
