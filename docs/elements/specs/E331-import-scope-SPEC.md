---
element: E331
slug: import-scope
title: **A name its module neither defines nor imports is refused at load**
design: arcs/parts/enforcement-N53.md
status: audited
updated: 2026-11-18
---

# E331 SPEC: **A name its module neither defines nor imports is refused at load**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/enforcement-N53.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

## 1. Deliverable

- **After this runs:** every name the elaborator resolves, at `resolve` and at a case
  arm's constructor, is looked up only among the entries whose owning extent is the
  current extent or visible to it. An extent sees what it defines and the exports of
  each module it imports; a module's exports are what it defines and the exports of
  each module it imports with `(import "<key>" carry)`. A use whose owners are all
  invisible refuses at load as `r-unimported`, naming the name, the using module and
  each owner; a use with two visible owners refuses the same way, naming the visible
  owners; a `declare` completed in another extent refuses at the completing `def`. The
  PRB-112 pair is refused in both blob orders and admitted once `lk/b` imports `lk/a`.
- **Chosen shape:** axes 2 and 3 as the tree settles them (design §4: the import set
  read from the extent's `import` forms; the check inline at `resolve` and at
  `elab-arms`), axis 1 Shape C, ruled 2026-10-14 at `records/author-calls.md:732`
  (design §5). The mark is a trailing `carry` inside the import form (design §5 *The
  mark*); the refusal is a `Reason` constructor (design §5 question 6).
- **Non-goals:**
  - `N54`'s export form and kept constructors; this element makes every definition an
    export, and `N54` narrows them;
  - an implicit prelude (design §5 question 5);
  - a name a `(profile … (ports …))` or `(target …)` form lists: those resolve against
    the Sig, E261's port gate, never through `resolve`;
  - `head-shape`, `shape-of` and `shape-find`, which read shapes by name, totally, and
    refuse nothing (`lib/surface/surface.chiral:116-118`, `:248-259`); the wrong-home
    shape they can read for a constructor two extents hold is residue (§5);
  - a positions-bearing message: `Core` carries none (`lib/typing/diag.chiral:41-45`);
  - any change to emitted code.

## 2. What the code forces

Read at HEAD `4d8d2278`, the working tree's uncommitted `run-tests.sh` hunk and the
untracked `prog/gate-peel-index.chiral` being `E243`'s lane. `bin/chirality-bin` sha256
`9a34400c`, 2,113,912 B, is `E322`'s (`6fd43edc`, locked for `E269` at `e781192f`).
`E322` landed 19 minutes after this design's audit (`fe317814`) and the audit did not see
it. Step 0 re-reads every line below on the base it builds from. At this SPEC's audit (HEAD `56daafa6`) `E269` has landed (`00c32fdd`, binary `fcaa7e2e`, 2,118,008 B): of the files cited below it moved `lib/typing/diag.chiral` (one to three lines from `:93` down, `subj-default-arm` at `:94`), `tools/test/arity.sh` (from `:516` down) and `run-tests.sh` (Phase 67); `parse.chiral`, `surface.chiral`, `load-batch.chiral`, `blob-owner.chiral`, `chirality-resolve.sh` and the gate scripts cited are byte-identical at HEAD.

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `lib/surface/surface.chiral:92-106`, `SEnv` and its seven accessors | an owner per entry (design §6 step 2, "15 lines build or match `senv`") | seven lists, no owner. Every reader of a `se-*` list is in `surface.chiral` (`:190`, `:211-219`, `:252-258`, `:340`, `:392`) or `parse.chiral` (`:559`, `:698`); `(senv …)` is built or matched at 8 sites, all in `parse.chiral:507-528` | constrains: one eighth field, `(sc Scope)`, so the seven tables keep their types and readers. 7 accessor patterns and 8 `parse.chiral` sites gain one variable |
| `parse.chiral:511-524`, `senv-add-global`, `-data`, `-ctor`, `-prim`, `-atom` | owners recorded at install | every install of a name goes through these five; `senv-set-shape` and `senv-set-lin` install no name | agrees: each of the five also conses an owner entry for the current extent. No call site changes |
| `surface.chiral:208-221`, `resolve` | the check here | five namespaces tried in order, the first hit wins; `assoc` (`:111-114`) answers the most recently consed constructor, so a constructor two extents hold resolves to whichever was hoisted last | constrains: the Core is built from the visible owner entry, not from the old chain, or M7's row cannot hold. A name with no owner entry falls through to today's chain, which is where the five core atoms of `base-senv` (`parse.chiral:507`) and an unknown name stay |
| `surface.chiral:388-396`, `elab-arms` | the second site | `cname` reaches only the total `shape-find`; the kernel later judges it against the scrutinee's type | agrees: the arm checks `cname` among constructor entries before elaborating the arm body. No entry keeps today's path (the kernel's refusal) |
| `PR`'s error channel, `surface.chiral:27-29` | `r-unimported` in `Reason` | `p-err` carries a `Str`. `handle-def4`, `handle-finish` and `handle-declare` turn it into `step-err m` (`parse.chiral:673-698`, `:722`), and `load-forms` relays it as `(r-relayed (rl-step) m)` (`:1421`); on the data-group path as `(r-relayed (rl-parse) m)`, rendered with a `data-group: ` prefix (`diag.chiral:561-568`). `tools/test/diag.sh:211-214` pins exactly 10 `r-relayed` construction lines in `parse.chiral` and `load-batch.chiral`, and `:243-251` pins that `PR`-adjacent sums keep a `Str` payload | constrains: `resolve` and `elab-arms` build the `Reason` and render it at the site with `dg-msg`, so `surface/surface` imports `typing/diag` (no cycle: `diag.chiral:53-59` imports nothing that imports `surface/surface`). No new `r-relayed` line, so G4 stays at 10. The structured value lives at the site; what reaches the CLI is its rendering, as for every elaborator refusal today |
| the owner of a hoisted form, `parse.chiral:1546-1581` and `load-batch.chiral:96-124` | "the import arm records the key and its mark; `handle-end-module` closes the extent's set and its exports" (design §6 step 2) | phase 1 installs every `porttype` and phase 2 elaborates every `data` form under one `SEnv` before the linear pass reads a single marker. An extent's key is written **after** its forms (`bin/chirality-resolve.sh:257`), so neither a hoisted form's owner nor its extent's visible set is known when the linear pass reaches it, and the root has no marker at all | constrains: a pre-scan over the read forms, before phase 1, maps each form to its extent key (the next marker's string, or `<root>` after the last, as `bo-split` reads it at `lib/evidence/blob-owner.chiral:126-140`) and builds each extent's visible set from its `import` forms in blob order. The hoist installs and elaborates each form under its own extent's scope; the linear pass advances the scope at each `(end-module …)`. The import arm in the linear pass stays a no-op. This is not the pre-pass check design §4 Axis 3 refuses: it reads keys and imports, never owners or references, and the check stays in the elaborator |
| the root's key | not named | the root gets no marker (`bin/chirality-resolve.sh:250-258`); `blob-owner` keys it `<root>` (`blob-owner.chiral:52`) | constrains: the loader keys it `<root>` too, so the gate's independent reader and the loader name the same owner. No import key can be spelled with `<` |
| `parse.chiral:1343-1361`, `handle-end-module` | the extent closes here | three arms: no coordinate open (a no-op, `:1352`), a match, a mismatch | constrains: the scope advances on the no-op arm and the match arm alike |
| `parse.chiral:1408`, the import arm; `KErr`, `:1196-1205`, `k-msg` `:1207-1225` | the malformed mark refused at load by name, as `k-extent-shape` | the arm answers `step-ok` for any shape | constrains: the pre-scan is the one reader of import forms and refuses a malformed one as `(k-import-shape)`, a new `KErr` arm, rendered `(import "<module>") or (import "<module>" carry)`. It runs inside phase 1's existing `StepR` (`install-porttypes`' start), so the refusal rides the existing `rl-step` arm and adds no `r-relayed` line |
| `parse.chiral:694-704` `handle-finish`, `:669-688` `handle-def4` | the declare check here (design §5 question 4) | `handle-finish` completes a declare through `load-finish`; `handle-def4` adds the name to the `SEnv` (`:676`) before elaborating the body, and only after `E328` completes a pending declare (E328 SPEC §3 step 2) | constrains: `handle-finish` checks the declare's owner entry against the current extent before `load-finish`; `handle-def4` checks only when the name is pending (`sig-global-ty` answers `some` and `sig-global-body` `none`, E328's state) and before `:676`'s `senv-add-global` adds the current extent's entry |
| `lib/typing/diag.chiral:130-153`, `Reason`; tables `:171`, `:223`, `:241`, `:257`, `:295`, `:311`, `:360`, `:773` | one constructor, module, name and owner; `r-port`'s shape (design §5 question 6) | 11 arms; every table cases all of them with no `_` arm (`:348`, `:623`) | constrains: `(r-unimported (what Subject) (module Str) (owners (List Str)) (seen (List Str)))`. `owners` is every owner the scope holds for the name, `seen` the ones visible to the module; the design's two-owner refusal ("two visible owners is a refusal at the use") names no `Reason`, and its evidence is this shape with `seen` holding two or more, so it rides the same arm and the renderer reads which judgment from the data. A second arm for one evidence shape is what `diag.chiral:12-18` forbids. The `Subject` names the namespace that held the name: `subj-atom`, `subj-ctor`, `subj-data`, `subj-def`, `subj-extern`. Eight table rows; the renderer `dg-unimported-msg` beside `dg-port-msg` (`:551-557`) |
| `tools/test/arity.sh:205-225`, `:262`, `:459-480` (Phase 24 G1, M9) | not named | G1 joins one value of each `Reason` arm; `G1_WANT` lists eleven tags; M9 renames each of ten tags in a loop and asserts 10 (`:477`). `E261` moved exactly these when it added `r-port` (`ac52688e`) | constrains: the twelfth tag `unimported` in the probe, `G1_WANT`, M9's loop, its count 11 and its message, in the promotion's commit. `E269` (Subject), `E270`, `E271` and `E328` (Judg) move other rows of the same file |
| both providers' import readers, `bin/chirality-resolve.sh:115-117` (`chirality_imports`) and `:137-140` (`_chirality_deps`); `lib/module/resolve.chiral:89-96` (`collect-imports`) | "both providers' import readers accept the mark" (design §5 Shape C ⚑) | the shell reader is in **two** functions, each `grep -oE '\(import "[^"]+"\)'`; `collect-imports` takes `(cons target nil)` only. `module/resolve` is outside the compiler closure (importers `lib/evidence/test-floor.chiral`, `prog/resolve.prog`) | constrains: three readers, not two; the shell regex becomes `'\(import "[^"]+"([[:space:]]+carry)?\)'` in both functions and `collect-imports` accepts a second item that is the symbol `carry`. Outside the compiler closure, so they land before any mark (step 1a) |
| the marks and the loader | "the marks parse only after step 2 in the loader and both providers, so they ride step 2" (design §6 step 1) | the loader's import arm accepts any shape today (`:1408`); only the providers drop a marked import from the closure | constrains: once step 1a lands, the marks load on today's compiler, so they ride step 1, and step 2 carries only the rule |
| E219's fixtures, `prog/gate-user-refusal.chiral:258-268` (F0), `tools/test/user-refusal.sh:70-77` | G4 to G6 re-expected as load refusals (design §5 question 7) | F0 asserts all twelve fixture roots build an ELF; the census rows G4 to G6 read blobs through `blob-owner` and do not load them | constrains: F0 expects an ELF for nine rows and none for G4, G5, G6; the census rows keep their text. The refusal text of those three shapes is Phase 128's (R5, R3 and R1's shapes) |
| `E322`'s fixtures `tools/test/samples/le42/s1.prog` to `s6.prog`, Phase 122 (`tools/test/arm-own-type.sh:42-67`) | not named (landed after the audit) | s1, s2, s5 import `ports/ports` and `runtime/proc` and case on `sp-ok`/`sp-err`; s4, s4l, s6 define their own `sp-err`/`sp-ok` and import `ports/ports`. Under C with nine marks `ports/ports` carries `ports/sock`, so each arm sees two owners and the design's rule refuses it: measured below, six roots | constrains: step 1b re-expresses each fixture so the blob still holds both constructors (`E322`'s subject, resolved above erase by the scrutinee's type) and the arm's module sees one: the second owner enters through a fixture module that imports it without a mark. Exits unchanged, rows unchanged; `arm-own-type.sh` resolves over `$FX/mods:$REPO/lib` |
| `E328`'s Phase 127 (E328 SPEC §3 step 3) | "the declare check rides its completion path" | P4 declares `f` in `mods/p4m.chiral` and completes it in the root, expected to run, exit 8; D1's `d1-doc.prog` builds `Core` (`surface/surface`) importing only `module/loader` and `typing/diag` | constrains: P4 is a declare completed in another extent and refuses under this rule; step 2 re-expects it with the refusal text. D1 takes the imports step 0's census names, in step 1b |
| the line census, design §2 (258 lines in 117 files, 126 of 249 roots) | "the figures above read a use as visible when any owner of the name is visible" | that reading admits every two-owner use. Re-measured below with the two-owner refusal counted: **40 roots refuse by it, 32 of them by it alone** | constrains: step 1b narrows the façade import at each two-owner site; the design's §2 figure is short by those 40 (a `revisit` AMEND on the design's §2, §5, made at `56daafa6`, `records/enforcement-arc.md` EN-85) |
| the phase number | "a new phase at the next free number" | `git show HEAD:tools/test/run-tests.sh` dispatches to 122; SPECs claim 101 to 127 (`E328` 127). 128 appears in no SPEC, design, `records/` or `.planning/` file; `import-scope.sh`, `gate-import-scope.chiral` and `samples/e331/` do not exist | constrains: Phase 128; step 0 re-takes |
| names | free | `Scope`, `SOwn`, `SNs`, `scope`, `sown`, `ns-atom`, `ns-ctor`, `ns-data`, `ns-global`, `ns-prim`, `r-unimported`, `k-import-shape`, `scope-plan` match nothing in `lib/`, `prog/`, `tools/` (grep at `4d8d2278`) | agrees |

**The census, re-measured 2026-11-18 at `4d8d2278`.** A scratch reader,
`census.chiral` (about 110 lines, uncommitted, in this run's scratchpad `e331/`),
imports `evidence/blob-owner` and applies rule C with nine marks on `ports/ports` (all
its imports but `prelude/prelude`): per extent, `vis = {self} ∪ reach(i)` over its
imports, `reach(m) = {m} ∪ reach(i)` over its carried imports; per reference, the
owners `bo-owners` lists for the name (every owner, not the first), `U` when none is
visible, `A` when two or more distinct owners are. Built with `bin/chirality compile`
under `tools/contain/contain.sh -m 1024` and run in batches of 12 to 15 blobs at
`-m 2048` (peak 40 MB). It flags `lk/b secret-a lk/a` in both PRB-112 orders.

| run set | read | refused | by `U` | by `A` | `A` alone | import lines (`U`) |
|---|---|---|---|---|---|---|
| design §2's set (compile-main roots under `lib/`, `prog/`; `prog/*.{prog,chiral}`, `prog/samples/*.prog`, `tools/test/samples/*.{prog,chiral}`) plus `le42/` | 259 (`gate-registration.chiral` unresolved, `shape-census-unreadable.chiral` unreadable; the untracked `prog/gate-peel-index.chiral`, another lane's, among them, where HEAD's `prog/gate-default-arm.chiral`, also a `gate-judge` blob, now stands: EN-85 re-took 159 of 261 at `95f761b6`) | **159** | 127 | 40 | 32 | **263 in 119 files**: 122 in 48 modules, 141 in 71 roots; of them 75 lines in 24 modules of `prog/compiler.prog`'s closure and 2 in `prog/compiler.prog` itself |
| every `.prog`/`.chiral` under `tools/test/samples/*/`, resolved over its own directory first (`e219-roots` over `e219`), `_wip/` and `le42/` excluded | 385 (20 unresolved: three `e219/crypto/` modules, `e241/r1`-`r6` and probe, others resolve only through their gate's search path) | **40** (14 roots with import lines of their own, 4 fixture-module families; the rest reach an unowned name only through `lib/` and `prog/` modules the row above repairs, or are E219's G4 to G6) | 31 | 22 (12 through `evidence/gate-judge`, 10 through `e257/e257-show.chiral`'s arms) | 9 | 18 in 14 roots; about 23 in fixture modules (`e255/alloc-*` 8, `memory/alloc-growing` 2, `e276/w` and `e278/w` 5 each, `gate-pin` via `e314_gp` 1); `crypto/e219-noimp`, `-hoist`, `-decl` are G4 to G6, re-expected, not repaired |
| the 21 heredoc programs in `tools/test/*.sh` (82 `(import` lines in 21 scripts, the design's owed count) | 21 | 1 own-root (`arity.sh:205`'s G1 probe: `prelude/prelude`, `typing/qtt`, `surface/syntax`) | 1 | 0 | 0 | 3; three more hit only through `lib/` modules the module lines repair |

The two-owner sites: `evidence/gate-judge` (`sp-ok`, `sp-err` in arms at
`lib/evidence/gate-judge.chiral:171`, `runtime/proc` against `ports/sock` through the
façade, so **every native judge's blob**, 31 here); `prog/samples/a5_proc_spawn.prog`;
`scriba/file-io`, `scriba/command-loop` and both scriba roots, `scriba-main.prog` and `scriba-test-b1.prog` (`port`, `scriba/puffer`'s
extern against `ports/ports`' constructor); `tools/test/samples/e257/e257-show.chiral`;
and `E322`'s s1, s2, s4, s4l, s5, s6. `gate-judge`, `a5_proc_spawn` and `e257-show` are repaired by replacing
`(import "ports/ports")` with the ports the module names, which excludes `ports/sock` (EN-85 measured `gate-judge`'s as `ports/fd`, `ports/file`, `ports/stdio` and `a5_proc_spawn`'s as `ports/stdio`). The `port` sites take no import repair: every `(port)` is `Port`'s constructor (`lib/ports/ports.chiral:63`), passed where `puffer-new` takes a `Port` (`prog/scriba/puffer.chiral:143`, `file-io.chiral:202`, `:259`, `command-loop.chiral:2463`, `:2990`), and each site needs `scriba/puffer` too, so the repair deletes `prog/scriba/puffer.chiral:19`, `(extern port (=> Unit Unit))`, which nothing in `lib/`, `prog/` or `tools/` calls; `port` then has one owner. The `le42/` six are step 1b's re-expression.
`ports/ports` stays where a module names `Port`. The `U` sites include `scriba/dispatch`'s
`command-loop-inner` (the declare, design §5 question 4) and `scriba/str-edit`'s `append`
(design §2's second transitive site). Quoted (non-heredoc) programs in gate scripts,
read by hand: `check-cli.sh:65-75` (three, `Unit` under `ports/ports` alone),
`linear-mint.sh:254-262` (two, `Unit`), `profile-target.sh:134-137` (`unit` under
`ports/fd`) each owe `(import "prelude/prelude")`; `membrane.sh:88-89`,
`extern-honesty.sh:104-140` and `syscall-manifest.sh:142` are clean by reading; step 0
confirms every one on the prototype.

- **Constraints carried into §3:** the eighth `SEnv` field; owner stamping inside the
  five `senv-add-*`; the Core built from the visible entry; `typing/diag` imported by
  `surface/surface`, the reason rendered at the site, no new `r-relayed`; the pre-scan
  before phase 1 (keys, visible sets, the malformed-import refusal), the keyed hoist in
  both loaders, the scope advanced at every marker; `<root>`; the declare check's order
  in `handle-def4`; one `Reason` arm with `owners` and `seen`; three provider readers
  landing first, the marks riding step 1; Phase 24's twelfth tag; F0's nine and three;
  `E322`'s fixtures re-expressed; `E328`'s P4 re-expected and D1 importing; the 40
  two-owner roots in step 1b's list; Phase 128.
- **Refusals:** none. Every target admits the chosen shape. The two-owner undercount is
  a figure the design's §2 and §5 carry, not a shape: the rule stands and the tree is
  brought inside it, as for every other use.

### Prior art

Haskell 2010, pinned `ENTH2010` (`records/findings.md` FD-162, `:5311`): a module is
closed (`ENTH2010:1434`), the omitted export list leaves imported names out
(`:476-478`), `module M` carries them (`:594-596`), and a bound occurrence must resolve
to one binding while an unmentioned clash is no error (`:1320-1330`, §5.5.2 "Name
clashes"), each line re-read in the pin at this run. This SPEC's one-arm refusal follows
the two-owner clause at both sites, patterns included, as Haskell's rule does. One fork no pin covers: OCaml resolves an ambiguous constructor by
the expected type (type-directed disambiguation, since 4.01), which is `E322`'s rule
above erase applied at the source; it would exempt a case arm from the two-owner refusal.
Unpinned (`records/findings.md` holds no row on it: "type-directed" and "disambiguat" hit
four rows at this audit, none about constructors); owed to a `research` run only if the author leans to (b) at
`records/author-calls.md:787`, the fork's row (§5). The Rust Reference's `pub use` stays
unpinned and owed (design §2).

## 3. Change plan (ordered, commit-sized)

Six steps: 0, 1a, 1b, 2, 3, 4. Step 2 alone promotes by design; step 1b promotes only
if `C1` built from its blob differs from the tracked binary (below). One writer per
file, one agent on the gate, every commit pathspecced; the build runs in a worktree of
HEAD outside the shared tree, one lib-touching build in flight at a time.

### Step 0: preconditions, the re-takes and the prototype, no commit

- **The base.** `docs/elements/ledger.md` reads `built` for `E315` and `E328`, and HEAD's
  `run-tests.sh` dispatches Phase 114 and Phase 127. Otherwise stop: E331 waits (design
  §6 *Order*). Take the promotion lock as `E328` §3 step 0 states it.
- **The base is its own fixpoint**: the blob resolved, checked non-empty, compiled by
  `bin/chirality-bin` to `C1`, `C1` checked non-empty and `cmp`ed equal to
  `bin/chirality-bin`.
- **Re-take every §2 line on that base.** Order-conditional lines, each checked:
  - **After `E328`** (re-take, its SPEC §3 step 2 edits these): `load-source`'s success
    arm (`parse.chiral:1547-1553`) and `rest-batched`'s `batch-done` arm
    (`load-batch.chiral:78-86`) carry `load-close-unit`, so phases 1 to 3 of both loaders
    are re-read before the keyed hoist is written; `handle-def4`'s completion of a
    pending declare and `sig-global-body`'s `none` on `gb-declared` (`kernel.chiral`
    `:408-409` as moved) are the declare check's test; `Judg` holds
    `jg-declare-undefined`, moving every `diag.chiral` table line below it; Phase 24's
    Judg pin reads 51 and M7 52 (`arity.sh:549-550`, `:572-573` as moved); Phase 127's P4
    and D1 (`tools/test/samples/e328/`, `prog/gate-declare-def.chiral`) exist; Phase 58's
    `prose-lint` row (`corpus.tsv:37`) has been re-recorded once; the scriba row `E328`
    step 1b filed (`command-loop-inner`'s declare beside its definition) is `open` or
    `built` in `docs/arcs/scriba-arc.md`.
  - **After `E315`** steps b to d: `lowering/root-lowers` and Phase 114's fixtures join
    the census; `lib/capability/secret.chiral:47-52`, which E315's step e rewords and
    which may land after steps b to d, is re-read for the text step 1b adds its import
    above.
  - **`E269`, landed at `00c32fdd` after this SPEC's base** (checked at the audit, HEAD
    `56daafa6`): `Subject` holds `subj-default-arm` (`diag.chiral:94`), moving
    `diag.chiral`'s Subject tables and every `Reason` table line below `:93`; Phase 24's
    G3 and M10 read fourteen arms (`arity.sh:243`, `:265`); Phase 67's fixtures
    (`tools/test/samples/e269/`) and `prog/gate-default-arm.chiral`, a `gate-judge` blob
    and so a two-owner root until step 1b narrows `gate-judge`, join the census.
    `r-unimported` adds no `Subject` arm. `E322` (`6fd43edc`) is in this SPEC's base.
  - **After `E270` and `E271`** (both `design` in the ledger at the audit, `56daafa6`):
    `Judg` arms added (Phase 24 G7/M7 counts as moved);
    `bin/chirality`'s stub and `--entry` alias (`:101`, `:177-178`), which sit in the root
    extent, name nothing outside it (if `E270` changed the stub to name a type or
    function, the stub's names join the census and the root's visible set must hold
    them, or `bin/chirality` writes the import); Phases 68 and 69's fixtures join the
    census.
  - **After `E176`**: `lib/evidence/gate-judge.chiral` and `lib/prelude/string.chiral`
    edits (E176 SPEC) re-read before step 1b narrows `gate-judge`'s imports.
  - **After `E283`**: `lib/runtime/proc.chiral` re-read; the two-owner census re-taken for
    `sp-ok`/`sp-err`.
  - **After `E266`**: its fixtures join the census; no shared file.
  - `Reason` still holds eleven arms (no element above adds one); otherwise the twelfth
    tag is the next count.
  - Re-take Phase 128 or the next number free in `run-tests.sh`, `docs/`, `records/`,
    `.planning/`.
- **The census on the base**, by the reader §2 describes, rebuilt in the scratchpad over
  `evidence/blob-owner`: every set §2 tables, plus the quoted programs of the gate
  scripts written out by hand. It yields step 1b's line list, per file: the import lines
  (`U`), the façade replacements (`A`), and the expected 0 after them. A count off §2's
  by more than the tree's movement since `4d8d2278` is reported with the movers.
- **The prototype.** Step 2's `lib/` edits in a scratch copy of the base with step 1's
  edits applied, a candidate compiler built under `tools/contain/contain.sh -m 1024 -t
  900 --`, one compile at a time. Over it: Phase 128's fixtures (§3 step 3), each
  `check`ed and the admits run; every refusal text pinned from what it prints; `E219`'s
  twelve fixture roots (nine build, G4 to G6 refuse); `E322`'s re-expressed fixtures
  (exits 7, 7, 7, 7, 7, 7); `E328`'s P4 (refused) and D1 (prints both types); every gate
  script's quoted programs (each loads where its row expects a load). A row off its
  prediction stops the run, reported by row.
- **The load cost**, measured and recorded: wall and peak of the candidate compiling
  `prog/compiler.prog`'s blob against the base binary compiling the same blob, three runs
  each, `(ulimit -s unlimited; …)` under `contain.sh`. The owner list is scanned whole
  for each resolved name (a constructor may hold several owners), so the expectation is a
  lookup cost of the order of today's chained scan; the figure goes in step 2's commit.
- **Size:** 0 lines.

### Step 1a: the three import readers accept the mark

- **Target:** `bin/chirality-resolve.sh` `chirality_imports` (`:115-117`) and
  `_chirality_deps` (`:137-140`): the regex `'\(import "[^"]+"([[:space:]]+carry)?\)'`,
  the key still the quoted string; `lib/module/resolve.chiral` `collect-imports`
  (`:89-96`): `(cons target nil)` or `(cons target (cons (s-sym "carry") nil))` yields the
  key, any other tail yields none (the loader refuses it in step 2).
- **Check:** the compiler blob `cmp`s equal before and after (each side non-empty);
  `chirality_blob_file "lib:prog"` over every root of step 0's census is byte-identical
  before and after (no mark exists yet); a scratch root whose one import is marked
  resolves to a blob holding that module's extent under both providers
  (`chirality_blob_file`, `prog/resolve.prog`), the two blobs byte-identical
  (`chirality-resolve.sh:252-253`'s pin).
- **Size:** S, about 3 lines shell and 6 lines `.chiral`.

### Step 1b: the tree brought inside the rule

All of it loads on today's compiler, which ignores an import's shape (`parse.chiral:1408`)
and admits every use the rule will refuse; step 0's census reads 0 after it.

- **The nine marks.** `lib/ports/ports.chiral:32-40`: each of `ports/fd`, `ports/sock`,
  `ports/pool`, `ports/file`, `ports/pty`, `ports/tty`, `ports/stdio`, `ports/clock`,
  `ports/process` gains ` carry`; `prelude/prelude` (`:31`) stays unmarked (design §5
  nuance 1). The prelude marks nothing until `N47`.
- **The import lines**, by step 0's list: about 263 in 119 files for §2's run set, 77 of
  them in the compiler's 25 files (75 in 24 modules, 2 in `prog/compiler.prog`), plus about 41 in `tools/test/samples/*/`, 3 in `arity.sh`'s
  G1 probe and about 6 in quoted gate programs. Each line is `(import "<owner>")` after
  the file's last import; nothing else in the file moves.
- **The two-owner sites:** `lib/evidence/gate-judge.chiral:31`, `a5_proc_spawn.prog`
  (`:9`), `e257-show.chiral`: the façade import replaced by the ports each names, as step
  0's census lists them (EN-85: two lines become four for `gate-judge` and
  `a5_proc_spawn`). `scriba/file-io`, `scriba/command-loop` and the two scriba roots:
  `prog/scriba/puffer.chiral:19`, the unused `(extern port (=> Unit Unit))`, deleted, so
  every `(port)` resolves to `ports/ports`' `Port` constructor, the one owner left; no
  import line changes (§2). `prog/scriba/flook.chiral`, which no root imports and no run
  set reads, uses `(port)` (`:79`) without importing `ports/ports` and gains that import in
  the same commit. Both are the scriba lane's files, edited in the worktree of HEAD as the
  `dispatch` move below.
- **`E322`'s fixtures.** Two fixture modules: `tools/test/samples/le42/mods/le42/hold-proc.chiral`
  (`(import "runtime/proc")`, nothing else) and `…/le42/hold-sock.chiral` (`(import
  "ports/sock")`). s1, s2, s5 import `prelude/prelude`, `ports/sock` and `le42/hold-proc`
  in that order (the blob keeps `ports/sock` before `runtime/proc`, as their rows
  describe); s4, s4l, s6 import `prelude/prelude` and `le42/hold-sock`. `arm-own-type.sh`'s
  `blob` calls (`:64`, `:67`) resolve over `$FX/mods:$REPO/lib`. Phase 122 re-run green
  with its rows and mutants unchanged; its header (`:13-17`) names the move and `E331`.
- **The `dispatch` declare** (design §5 question 4): unless the scriba row `E328` step 1b
  filed is `built`, `prog/scriba/dispatch.chiral:40-56`'s declare and comment move into
  `prog/scriba/command-loop.chiral` ahead of the first call (`:298`), as that row states
  it (E328 SPEC `:169-176`), and the row is marked built citing this commit. `prog/scriba/`
  is the scriba lane's; its uncommitted hunks are not this step's, so the edit is made
  in the worktree of HEAD and committed by pathspec.
- **`E219`'s A2:** `lib/capability/secret.chiral` gains `(import "ports/sock")`, which
  step 0's census lists among the lines.
- **`E328`'s D1:** `d1-doc.prog` gains the imports step 0 names (`surface/surface` for
  `Core`, and the preludes and `ports/stdio` it uses).
- **Check:** step 0's census reads 0 over every set; Phase 7's roots build. The compiler
  blob changes (import lines and the marks), so this is compiler source and owes the build
  rule: the new blob, non-empty, compiled by `bin/chirality-bin` to `C1`; `C1` non-empty
  and `cmp`ed with `bin/chirality-bin`. Equal is the expectation (design §2 measured `C1`
  byte-identical under B's 315 lines) and promotes nothing. If they differ, extent order
  moved emission: generations from the same blob until two consecutive agree, a stop at
  `C4`, and the suite on the agreeing compiler before it is promoted, with the first
  differing byte reported in the commit.
- **Size:** L in lines, mechanical; split into commits by directory (`lib/` compiler
  closure; `lib/` outside it; `prog/` less `scriba/`; `prog/scriba/`; `tools/test/`), each
  checked by the blob `cmp` and the census over the roots it touches.

### Step 2: the rule, promotes

- **Target, compiler closure:**
  - `lib/surface/surface.chiral`: `(import "typing/diag")`;
    `(data SNs () (ns-atom) (ns-ctor (home Str)) (ns-data) (ns-global) (ns-prim))`,
    `(data SOwn () (sown (name Str) (ns SNs) (owner Str)))`,
    `(data Scope () (scope (cur Str) (vis (List Str)) (own (List SOwn)) (plan (List (Pair Str (List Str))))))`,
    their accessors (the accessor-function pattern of `diag.chiral:20-25`); `SEnv`'s
    eighth field `(sc Scope)` and its seven accessor patterns; `se-scope`; the scoped
    lookup: every `SOwn` of the name, the ones whose owner is in `vis`, then none (old
    chain if the name has no entry at all, else `r-unimported` with `seen` nil), one
    distinct owner (the Core from its entries, ranked atom, constructor, data, global,
    extern as `resolve` ranks them today), two or more (`r-unimported` with `seen`);
    `resolve` (`:208-221`) through it; `elab-arms` (`:388-396`) through its constructor
    entries only.
  - `lib/surface/parse.chiral`: `base-senv` (`:507`) with the empty scope keyed `<root>`;
    the five `senv-add-*` (`:511-522`) stamping `(sown n <ns> (sc-cur …))`; the other
    `senv` sites; `scope-plan`, the pre-scan: extents in blob order, each key, its imports
    with their mark, `reach` and `vis`, and each form's key; `(k-import-shape)` in `KErr`
    and `k-msg`; `install-porttypes`' start running the plan inside its `StepR`, and each
    porttype installed under its extent's scope; `senv-add-datanames`, `elab-all-data`
    (through `elab-data-lin`) and `add-all-ctors` keyed per form; `handle-end-module`
    advancing the scope on its no-op and match arms; the declare check in `handle-finish`
    and `handle-def4` (§2's order), refusing
    `(r-unimported (subj-def n) <declaring extent> (cons <current> nil) nil)`.
  - `lib/module/load-batch.chiral`: phases 1 and 2 of `load-source-batched` (`:96-124`)
    as `load-source`'s; the scope rides the `SEnv` through `rest-forms-capped` with no
    change there.
  - `lib/typing/diag.chiral`: `r-unimported` after `r-port`; its row in the eight tables
    (tag `"unimported"`, subject `w`, `dc-none` twice, `qw` twice); `dg-unimported-msg`:
    with `seen` nil, `<tag> <name> is not imported by <module>: defined in <owners, joined ", ">`;
    otherwise `<tag> <name> is ambiguous in <module>: defined in <seen, joined ", ">`;
    `dg-doc`'s arm a `diag-head` over the same sentence, as `r-port`'s (`:773-774`).
- **Target, outside the closure, same commit:**
  - `tools/test/arity.sh`: G1's probe gains
    `(cons (dg-reason-tag (r-unimported (subj-def "ar-x") "ar/m" nil nil)) …)`; `G1_WANT`
    ends `port,unimported,`; M9's loop gains `unimported`, its count 11, its message
    "all twelve tag strings"; the header lines naming eleven arms.
  - `prog/gate-user-refusal.chiral`: `gur-f0` expects an ELF for G1 to G3, G7, W1, W2,
    A1 to A3 and none for G4, G5, G6, its label saying so and naming `E331`;
    `tools/test/user-refusal.sh` unchanged.
  - `E328`'s Phase 127 P4 re-expected as refused, its text pinned from the prototype
    (predicted `load: def f is not imported by p4m: defined in <root>`), its row comment
    naming `E331`.
  - `tools/test/samples/e39/corpus.tsv`: every row whose pinned blob holds a changed
    module re-recorded, observation byte-identical (the `prose-lint` row at least, as
    `E328` re-recorded it).
- **Build rule:** compiler source, no emission change. Expected first agreement
  `C1 == C2`; a difference is a defect to report, never absorbed. `C1` must load the
  compiler's own blob under the rule, which step 1b made possible. A non-empty check
  before every `cmp`, a stop at `C4`, everything under `(ulimit -s unlimited; …)`
  ([[working-discipline]] *The build rule*).
- **Gates before promote:** the full suite on `C2` against step 0's baseline, row for
  row: Phase 24 with twelve tags, Phase 44 with F0's nine and three, Phase 122 green,
  Phase 127 with P4 refused, Phase 58 with the re-recorded rows, `diag.sh`'s E157 G4
  at 10 `r-relayed` lines. Every native judge builds (each blob holds `evidence/gate-judge`).
  A script red on an unimported name in a program step 1b missed is fixed in a step-1b
  follow-up commit before promotion, never by weakening the rule.
- **Size:** M. `surface.chiral` about +75; `parse.chiral` about +95; `load-batch.chiral`
  about +12; `diag.chiral` about +30; four files outside the closure about +20 −8.

### Step 3: Phase 128, the gate

- **Target, new:** `prog/gate-import-scope.chiral` (native judge,
  `records/author-calls.md:546-548`); `tools/test/import-scope.sh` (front end on
  `tools/test/user-refusal.sh`'s plan: resolves the run set in its own shell, builds the
  fixtures with `$CC`, hands the judge lines); fixtures under `tools/test/samples/e331/`
  with modules under `e331/mods/`; one line in `tools/test/run-tests.sh`:
  `run_phase 128 "a name its module neither defines nor imports is refused at load (E331)" import-scope.sh`.
- **`evidence/blob-owner` taught, additively:** `bo-carried` (the keys an extent's
  imports mark `carry`) and `bo-owners-of` (every owner of a name, where `bo-owner`
  answers the first). Phase 44's reads unchanged.
- **Fixtures.** Each root imports `prelude/prelude` and holds `compile-main`, `(=> I64 I64)`.
  Modules are named by their key under `e331/mods/`.

| row | source | expected |
|---|---|---|
| R1 | `lk/a` defines `secret-a`; `lk/b` (prelude only) calls it; root imports `lk/a` then `lk/b` | `load: def secret-a is not imported by lk/b: defined in lk/a` |
| R2 | R1 with the root importing `lk/b` then `lk/a` | the same text (today: `load: unknown name secret-a`) |
| A1 | R1 with `lk/b` importing `lk/a` | runs, exit 42 |
| R3 | `dc/decl` declares `f (-> I64 I64)` and calls it; `dc/defn` imports `dc/decl` and defines `(def f (lam (x) (+ x 1)))`; root imports both | `load: def f is not imported by dc/decl: defined in dc/defn` |
| R4 | `ar/box` defines `(data Box () (box I64))`; `ar/mid` imports `ar/box` and defines `(def mid-box (-> I64 Box) (lam (n) (box n)))`; `ar/use` imports `ar/mid` only and cases `(mid-box 3)` with `((box v) v)`, naming neither `Box` nor `box` outside the arm | `load: ctor box is not imported by ar/use: defined in ar/box` |
| R5 | the root defines `(data User () (user I64))`; `hz/m` (prelude only) has `(def f (-> User I64) …)`; root imports `hz/m` | `load: data User is not imported by hz/m: defined in <root>` |
| R5d | as R5 with `hz/m`'s `(data Wrap () (wrap User))` | `load: data-group: data User is not imported by hz/m: defined in <root>` |
| R6 | `tr/c` defines `g`; `tr/b` imports `tr/c` unmarked; `tr/a` imports `tr/b` and names `g` | `load: def g is not imported by tr/a: defined in tr/c` |
| A2 | R6 with `tr/b`'s import marked `carry` | runs |
| A3 | `tr/a` imports `tr/b` (carrying `tr/c`), `tr/c` carries `tr/d`, `tr/a` names `tr/d`'s `h` | runs |
| R7 | a root whose one import of `mk/m` is marked, resolved by `chirality_blob_file` and by `prog/resolve.prog` | both blobs hold `(end-module "mk/m")` and are byte-identical |
| R8 | `(import "prelude/prelude" carryy)`; and a four-item import | each `load: (import "<module>") or (import "<module>" carry)` |
| A4 | `tw/one` defines `(data A () (tw I64))`, `tw/two` `(data B () (tw Str))`; `tw/u` imports `tw/one` only and returns `(case (tw 3) ((tw n) n))`; root imports `tw/u` then `tw/two` (so `tw/two`'s constructor is hoisted last) | runs, exit 3 |
| R9 | `tw/both` imports `tw/one` and `tw/two` and names `(tw 3)` | `load: ctor tw is ambiguous in tw/both: defined in tw/one, tw/two` |
| C | every root of step 0's run sets, read through `evidence/blob-owner` and the judge's own rule (nine marks read off the blobs), skip-listed by name with reason (`gate-registration.chiral`, `shape-census-unreadable.chiral`, E219's G4 to G6 roots, this phase's R fixtures); a stale entry fails | 0 `U`, 0 `A` |

  Every refusal text is pinned in full from step 0's prototype; the column states the
  prediction (the `<tag>` word is `dg-subject-tag`'s, `diag.chiral:192-207`). Negative
  fixtures are compiled, never run.
- **Mutants**, each a compiler built from `prog/compiler.prog` over a scratch `lib/` with
  needle patches (each refused unless its needle occurs once and the file changed,
  `tools/test/refine-seat.sh`'s form), one build at a time under `contain.sh`; M8 is a
  scratch tree for the census. §4 states the red sets.
- **Compiler closure:** untouched (`blob-owner` is outside it, `blob-owner.chiral:6-13`);
  the blob `cmp`; promotes nothing.
- **Size:** judge about +320, front end about +160, about 30 fixture files about +150,
  `blob-owner` about +20, `run-tests.sh` +1. L.

### Step 4: records

- **Target:** `docs/elements/ledger.md` E331 to `built`, its check naming Phase 128;
  `docs/definitions/status-ledger.md` its rung; the roster row `enforcement/N53` to
  `built` in `docs/arcs/enforcement-arc.md`; `records/lenses/problems.md` PRB-112's state
  line FIXED in place; `records/lenses/limits.md` LIM-03's naming boundary re-read
  (it now holds by import, not by blob order) and `docs/arcs/tool-authority-arc.md:90`'s
  IMPLEMENTED claim cited to Phase 128; `docs/definitions/bug-classes.md:129`'s owner
  cell naming `E331` and Phase 128; one row appended at the end of
  `records/enforcement-arc.md` carrying §2's census and the 40 two-owner roots, which the
  design's §2 figure missed (the trigger of the revisit §5 names).
- **Size:** S.

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]]: build-new, test, promote, generations from the same blob until
> two consecutive agree, a non-empty check before every `cmp`, a stop at `C4`. A
> comment-only edit counts.

## 4. Conformance gate

- **Baseline:** Phase 128 does not exist. On step 0's base, R1 loads and exits 42, R2
  refuses `load: unknown name secret-a`, R3 to R6 and R5d load, R8 loads (the import
  arm ignores the shape), A1 to A3 load, A4 and R9 refuse as a type mismatch (`assoc` answers
  `tw/two`'s constructor, hoisted last, so `(tw 3)` meets a `Str` field; re-measured at step 0), R7's marked import is dropped from
  the closure until step 1a. `E219`'s twelve fixture roots all build.
- **Expected:** Phase 128 green on the promoted binary, every row as tabled, every mutant
  red on its pinned set; Phase 44 green with F0's nine and three; Phase 24 green at twelve
  tags; Phases 122 and 127 green.
- **Named phase:** Phase 128, `tools/test/import-scope.sh`.
- **Mutants, run, each red set pinned:**

| mutant | patch | red set |
|---|---|---|
| M1 | `scope-plan`'s import reader answers no imports | A1, A2, A3, A4 (each refused); R4 (refused at `ar/mid`'s `Box` or `ar/use`'s `mid-box`, before the arm), R9 (`seen` nil, the not-imported text); any row whose module names an import's definition before its subject also moves, pinned as measured |
| M2 | the scoped lookup in `resolve` counts every owner as visible | R1, R2, R5, R5d, R6 (each loads); A4 (refused: `tw/two`'s `tw` becomes visible, two owners); R3, R4, R8, R9 hold (R9's two owners are visible already) |
| M3 | `reach` ignores the mark, every import carried | R4, R6 (each loads: `ar/mid`'s import of `ar/box` carries `box` to `ar/use`) |
| M4 | `r-unimported`'s `owners` built as the current extent, in the scoped lookup | R1, R2, R4, R5, R5d, R6 (texts); R9 holds (`seen`); R3 holds (the declare check builds its owners as the current extent already, §3 step 2) |
| M5 | the mark read as a plain import (`reach = {m}`) | A2, A3 (refused) |
| M6 | the check in `elab-arms` removed | R4 alone (loads; the kernel judges `box` against `Box`) |
| M7 | the Core built by today's chain once the check passes | A4 (refused, `tw/two`'s home) |
| M8 | a scratch tree with one of step 1b's import lines deleted from a live module | C (one `U`) |
| M9 | the declare check in `handle-finish` answers same-extent | R3 (loads and runs) |
| M10 | the pre-scan accepts any third item as a mark | R8 (loads) |
| M11 | the data group elaborated under one scope seeing every extent | R5d alone |

  Each set is measured at step 3 and a wider measured set is pinned as measured and
  stated in the commit, as `E265` did. M1 to M7, M9 to M11 are compiler mutants built from
  `prog/compiler.prog`; M8 alone reaches C, which no compiler mutant touches (design §6
  *Mutants*).
- **Done when:** `tools/test/run-tests.sh` prints Phase 128 green with M1 to M11 on their
  pins, Phase 44 green with F0 expecting no ELF for G4 to G6, Phase 24 green at twelve
  `Reason` tags, Phase 122 green on the re-expressed fixtures and Phase 127 green with P4
  refused.

## 5. Residue and links

- **Deliberately unbuilt:** `N54`'s export form and kept constructors (`enforcement/N54`);
  the prelude's mark on `N47`'s port (`enforcement/N47`, design §5 nuance 2); an item list
  on the mark (design §5 nuance 3, no row); the shape tables read by name, which can hand
  a constructor two extents hold the other one's kind shape (`head-shape`, `shape-find`;
  no row owns it, and opening one in the enforcement roster is the session's); a name a
  `profile` or `target` form lists (E261's gate); a positions-bearing refusal (the
  unminted element `diag.chiral:41-45` names).
- **Revisit made, this SPEC as the trigger:** the design's §2 census and §5 question 2
  read a use as visible when any owner is visible, so they counted none of the 40 roots
  the two-owner refusal reaches (31 native-judge blobs through `evidence/gate-judge`,
  `E322`'s six fixtures, the scriba roots, `a5_proc_spawn.prog`; 22 more under
  `tools/test/samples/*/`, `e257/` among them). `records/enforcement-arc.md` EN-85 AMENDed
  `docs/arcs/parts/enforcement-N53.md` §2, §3, §5 and §6 at `56daafa6`, not its call; this
  SPEC carries the repair in step 1b. Still owed to `E328`'s SPEC: its P4 row expects a
  run that this element refuses (§2), re-expected here at step 2.
- **Author tier:** none blocking. One fork, registered at `records/author-calls.md:787`,
  `unreviewed`, recommended (a): whether a case arm's constructor, which `E322` resolves by
  the scrutinee's type above erase, keeps the two-owner refusal design §5 states for both
  name sites. This SPEC builds (a), the design as written; its cost is the 40 roots above,
  repaired by narrowing imports. **Under (b)** the arm is exempt: step 2's `elab-arms`
  check refuses only a constructor with no visible owner, and two visible owners pass to
  the kernel, which judges the arm against the scrutinee's type; the run set's two-owner
  roots fall from 40 to 5 (`le42` s4, s4l, s6, which construct `sp-err`/`sp-ok` in a plain
  use, and the two scriba roots), 3 by that alone, and the `tools/test/samples/*/` set's
  22 to 0 (EN-85 for the run set; the 22 match only in `gate-judge`'s and `e257-show`'s arms), so step 1b drops the façade narrowings at `gate-judge`,
  `a5_proc_spawn` and `e257-show` and the re-expression of `le42` s1, s2, s5, while the
  `puffer.chiral:19` deletion stays; Phase 128 gains an admit row (an arm whose
  constructor two visible modules define, matched against the scrutinee's type) and a
  mutant on the exemption; OCaml's rule is pinned by a `research` run first (§2 *Prior
  art*). A ruling of (b) before the build is re-specced against this paragraph.
- **Prior art owed:** the Rust Reference's `pub use` (design §2) and OCaml's
  type-directed constructor disambiguation (§2 *Prior art*), each to a `research` run,
  non-blocking.
- **Follow-on:** `enforcement/N54` builds on the owner map and the scope; `N47` takes one
  prelude mark; `crypto-primitives/K55`, `K57`, `K44` and `E206` rest on this element's
  refusal; `E219`'s G4 to G6 stand as census rows over blobs this element refuses.
- **Related:** [[arcs/parts/enforcement-N53]], [[arcs/enforcement-arc]], PRB-112, LIM-03,
  GAP-28, [[records/findings]] FD-162 (`ENTH2010`), `records/author-calls.md:732`, `:787`,
  `records/enforcement-arc.md` EN-85,
  `docs/elements/specs/E328-global-installs-once-SPEC.md`,
  `docs/elements/specs/E315-def-refused-unlowerable-SPEC.md`,
  `docs/elements/specs/E322-case-arm-resolved-inside-scrutinees-SPEC.md`,
  `docs/elements/specs/E219-user-naming-refusal-no-crypto-SPEC.md`,
  `docs/elements/specs/E269-default-arm-SPEC.md`, `E270`, `E271`, `E266`, `E176`, `E283`.
