---
row: enforcement/N47
arc: enforcement
title: the prelude's primitives move into a `.port`, `lib/ports/prim.port`, with the three `data` forms their signatures name, and the prelude imports it
kind: primitive
origin: new
req: 1
status: audited
updated: 2026-11-18
---

# enforcement/N47: the prelude's primitives move into a `.port`

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** `lib/prelude/prelude.chiral` holds no `extern` and no
  `porttype`. Its 35 `->` primitives sit in a `.port` that `raw-judge`, the
  function `enforcement/N46` designs, accepts, together with each `data` their
  signatures name. Every program that compiles today compiles after, with no
  importer edited, and the compiler rebuilds under the build rule. ⚑ *2026-11-18: "with no importer edited" holds through one mark. Once `E331` (`enforcement/N53`) lands, an import passes names on only when marked (`records/author-calls.md:732`, ruled 2026-10-14), so the prelude's import reads `(import "ports/prim" carry)` (§7, the 2026-11-18 audit).*
- **Serves:** requirement 1 of [[arcs/enforcement-arc]]
  (`docs/arcs/enforcement-arc.md:43`), "A capability sits at ENFORCED, or its
  ledger row says why it does not". The roster's `req` cell reads `1`. The
  capability is `N46`'s raw-shape rule, whose `.chiral` arm cannot turn on while
  the prelude binds 35 externs (`docs/arcs/parts/enforcement-N46.md:183-184`,
  `:317-325`). ⚑ *2026-11-18: `N46` minted as `E335` at `0f674408`, and both spans hold. Its `.chiral` arm now turns on when its residue file is empty ([[decisions/decision-census-gates]], `records/author-calls.md:551`), and the prelude's 35 entries in that file are this row's to delete.*
- **Goal:** [[goals/enforcement]] condition 1 (`docs/goals/enforcement.md:27`).
- **The ruling it carries out:** *"The prelude's primitives move to a `.port`
  too: a primitive is bound at link time like any crossing, and
  `enforcement/N27` keeps a `->` extern honest about issuing no syscall"*
  (`docs/decisions/decision-program-kinds.md:129-132`).

## 2. What the tree holds

Measured 2026-10-03 at `b7f6efd`. ⚑ *Re-taken 2026-11-18 at `5c1ab83a` by the design audit: each moved citation carries its line at HEAD in a dated note, and §7 holds the audit's probes and what the tree gained since.*

- **Bank:** [[banks/port]]. Shard 2, the extern, is homed in *"the nine
  `lib/ports/*.port` registries"* (`docs/banks/port.md:122-123`) and loaded by
  `handle-extern` (`:124-127`). The bank names no registry of pure primitives;
  the prelude's 35 sit outside it. [[banks/module]] reads one file as one
  module and holds the coordinate. The concept is a placement of a built shard,
  and nothing in it is unbuilt beyond the placement.

| what exists | where | rung | reached by |
|---|---|---|---|
| the 35 `->` primitives | `lib/prelude/prelude.chiral:59-74`, `:78-79`, `:83-87`, `:91-92`, `:96-104`, `:130` | ENFORCED (E204 at load) | every compile |
| `Bool`, named by four of them | `lib/prelude/prelude.chiral:18`; named at `:64-66`, `:79` | IMPLEMENTED | every compile |
| `Cover` and `Pix`, named by `bover` | `lib/prelude/prelude.chiral:128-129`; named at `:130` | IMPLEMENTED (E200) | E200's gate |
| extern honesty by name, file-blind | `load-extern-honest`, `lib/module/loader.chiral:464-471` ⚑ *`:466-474` at `5c1ab83a`* | ENFORCED (E204, Phase 37) | every `extern` |
| the crossing derivation, effectful binds only | `crossings-of`, `lib/module/loader.chiral:214-232` ⚑ *`:217-232`*; `ty-crosses`, `lib/typing/kernel.chiral:315-319` ⚑ *`:331-336`*; `sig-prim-crosses`, `:388-389` ⚑ *`:414-415`* | ENFORCED (E161) | at extent close |
| the fence | `cat-fenced`, `lib/module/loader.chiral:295-301` ⚑ *`:298-304`* | ENFORCED (E161) | at extent close |
| the one-key-two-extensions refusal | `bin/chirality-resolve.sh:57-65`, `:180-199`; `re-ext-collision`, `lib/module/resolve.chiral:123` ⚑ *`:128`* | IMPLEMENTED | every resolve |
| `ports/` as the directory of declared crossings | `MAP.md:72-74`, `:123` | SEEDED (`MAP.md:94-95`: nothing checks it) | nothing |
| the raw-shape judgment this port must pass | `docs/arcs/parts/enforcement-N46.md` §5, designed `76aee00` | DESIGNED ⚑ *minted `E335` at `0f674408`, ledger rung `design` (`docs/elements/ledger.md:588`), no SPEC yet* | nothing |

**Reading 1, `cat-fenced`'s sense of crossing.** `crossings-of` keeps an
`extern` charge only when `sig-prim-crosses` holds (`loader.chiral:226-229`),
which is `ty-crosses` over the stored type: true iff some seat on the Pi spine
is `s-proc`, the `=>` arrow (`kernel.chiral:313-319`). All 35 are `->`. So a
pure primitive is no crossing in the fence's sense, and the prelude passes the
fence today as `(cat A)` while binding all 35; every compile of the compiler is
that measurement. The fence reads the module's own binds and never its imports
(`loader.chiral:214-218`, `:263-271`). Two senses of the word stand in the tree:
the ruling calls every `extern` and `porttype` a crossing
(`docs/decisions/decision-program-kinds.md:126-127`), and E161 calls only an
effectful bind one. ⚑ *2026-11-18 at `5c1ab83a`: `crossings-of`'s test sits at `loader.chiral:229-231`, the fence's own-binds comment at `:217-221`, the one-directional note at `:266-272`. `Seat` carries an effect row since E39 (`lib/surface/syntax.chiral:14`), so `ty-crosses` (`kernel.chiral:331-336`) asks whether some seat's row crosses (`seat-crosses`, `:330`), and a `->` arrow takes no row item (`lib/surface/parse.chiral:443`); this read `s-proc` at `:313-319` until 2026-11-18. The conclusion holds: all 35 are pure in the fence's sense, and every compile of the compiler is that measurement.*

**Reading 2, a `.port` declares no coordinate.** 0 of the 9 sheets hold a
`(module ...)` form (`docs/arcs/parts/enforcement-N46.md:76-77`), so a port
builds no sheet and `cat-fenced` never reads it. `N46` §5 question 3 resolves
the `.port` table as an allow-list, so a `module` form in a `.port` is refused
once `N46` lands (`enforcement-N46.md:332`). ⚑ *2026-11-18: still 0 of 9 at `5c1ab83a`. `records/author-calls.md:104`, `unreviewed`, asks whether the port tier gains coordinates in `E335`'s landing; ruled (a), it reaches question 1 below through a revisit of `E335`'s allow-list, and `ports/prim`'s category is then decided there.*

**Reading 3, the typeability axis.** `docs/definitions/axis-typeability.md:31-36`
places a module by what its correctness rests on. The 35 rest on native routines
bound at link time in the trusted floor (`lib/lowering/tal/bytes.chiral:639`
names the rewrite), and two are measured unsound out of range (`bget`,
`enforcement/N20`; `bslice`, `enforcement/N19`). The prelude's `(cat A)` rests
on them today and rests on them after the move. The fence is one-directional by
design (`loader.chiral:263-271`), so the move changes nothing on this axis. ⚑ *2026-11-18: the axis's test runs `:31-37`, and the rewrite comment sits at `bytes.chiral:637-638` (`:639` until a later commit). The last sentence holds for the category and is wrong about the fence. Today a `=>` extern added to the prelude is refused at load by `cat-fenced`, since the prelude is `(cat A)`; after the move `ports/prim` declares no coordinate, so the same extern loads and the prelude's import hands it to every importer. Probe P4 (§7) measures both. `enforcement/N53` §5 check 2 names the constraint, that the port holds no crossing while the prelude carries it, and this design now gates it as R10 (§6).*

**Reading 4, an import's reach, probed through `bin/chirality check` and
`bin/chirality run`** in a scratch copy of the tree:

| probe | root imports | the name it calls | result |
|---|---|---|---|
| transitive | `probe/b`, which imports `probe/a` | `pa`, defined in `probe/a` | `check` OK; `run` exits 42 |
| control | `prelude/prelude` alone | `pa` | `load: unknown name pa`, exit 1 |
| sibling | `probe/a`, then `probe/c`; `probe/c` imports only the prelude and calls `pa` | `pc` | `run` exits 42 |
| sibling reversed | `probe/c`, then `probe/a` | `pc` | `load: unknown name pa`, exit 1 |

A name is visible to every form after its declaration in the blob. An import
fixes closure membership and order and bounds nothing per module. So the
prelude carries the port's names to every one of its importers with no edit. ⚑ *2026-11-18: still true at `5c1ab83a` (probe P1, §7). It stops being true when `E331` lands: an extent then sees what it defines and the exports of what it imports, and a module exports what it defines plus what it imports with `carry` (`docs/elements/specs/E331-import-scope-SPEC.md:18-26`). The prelude carries the port's names by marking its import, the reading `enforcement/N53` §5 check 2 settles; today's providers drop a marked import (probe P2), so the mark cannot land before `E331`'s step 1a.*

**Reading 5, the move built and fixpointed in scratch.** `lib/ports/prim.port`
holding `Bool`, the 35 externs in source order and `Cover`/`Pix`; the prelude
with those 38 forms removed and `(import "ports/prim")` before its `(module ...)`
form, the order `lib/prelude/maybe.chiral:4`, `:9` uses. Then the recipe of
`docs/definitions/working-discipline.md:23-30`:

| artifact | bytes | against |
|---|---|---|
| old blob through the tracked binary | 1,261,944 | `cmp` equal to `bin/chirality-bin` |
| new blob, 857,435 bytes against 857,342, through the tracked binary: `C1` | 1,261,944 | `cmp` equal to `bin/chirality-bin` |
| new blob through `C1`: `C2` | 1,261,944 | `cmp` equal to `C1` |

**The move is byte-neutral on the compiler.** `C1` equals the tracked binary,
so the build rule's promote step has nothing to promote. In the new blob
`(end-module "ports/prim")` stands at line 41 and `prelude/prelude`'s at 189;
the port opens the blob. A port at `lib/prelude/prelude.port` is refused:
`chirality-resolve: module extension collision on 'prelude/prelude'`, exit 1,
measured the same way.
⚑ *2026-11-18: not re-taken; the audit builds no generation. The tracked
binary is 2,118,008 bytes at `5c1ab83a` (`00c32fdd`, E269), so the byte counts
above are history and the SPEC's step 0 re-measures `C1`. Re-taken at the
resolve level: over a scratch `lib/` with the move applied, `prog/compiler.prog`
resolves with `(end-module "ports/prim")` at blob line 49 and
`prelude/prelude`'s at 175, so the port still opens the blob, and
`lib/prelude/prelude.port` beside `prelude.chiral` is still refused by name
(probe P3, §7).*

**Reading 6, what the suite reads by path.** Two gates name the prelude's file:
⚑ *Four at `5c1ab83a`; the two added rows are dated.*

| site | what it does | after the move |
|---|---|---|
| `tools/test/extern-honesty.sh:122-127`, E204 A2 | greps `lib` and `prog` for `->` externs and asserts the list holds `lib/prelude/prelude.chiral` | the list holds `lib/ports/prim.port`; A2 reds until repointed |
| `tools/test/mul-widen.sh:285-286`, E189 G6 | splices a `mulhu` call after the `mulhu` extern line in `lib/prelude/prelude.chiral` | the line is gone; `mutlib` reports a stale pattern (`:151-152`) |
| ⚑ *added 2026-11-18:* `tools/test/op-agree.sh:44`, `:93`, `:116`, E284 MU1 and MU5 | `P=prelude/prelude.chiral`; MU1 deletes and MU5 retypes the `mulhu` extern there, each by a needle that must match once | the needle matches nothing, the edit is refused and the mutant's row reds; MU1 and MU5 edit `ports/prim.port`, while MU3 and MU4 edit `Op`, which stays |
| ⚑ *added 2026-11-18:* `tools/test/guard-audit.sh:76`, E314 R27 | hands `lib/prelude/prelude.chiral` to `prog/shape-census.prog` and wants exit 0 and a census line | unchanged: run over the moved prelude it exits 0 with `census files=2 read=2 skipped=0 forms=32` (probe P5, §7) |

Five compiler-source comments cite prelude lines: `lib/ports/process.port:29`,
`lib/lowering/tal/bytes.chiral:639`, `lib/text/matcher.chiral:90`,
`lib/crypto/chacha.chiral:22`, `:89`; one fixture comment,
`tools/test/samples/e173_matcher.prog:105`. 167 line citations into
`lib/prelude/prelude.chiral` stand in 55 files under `docs/`, `records/` and the
root spine.
⚑ *Re-counted 2026-11-18 at `5c1ab83a` by `git grep -n 'prelude\.chiral:[0-9]'`
over `lib`, `prog`, `tools`: four compiler-source sites, `lib/ports/process.port:29`
(`:10`), `lib/lowering/tal/bytes.chiral:638` (the file, no line),
`lib/text/matcher.chiral:90` (`:82`) and `lib/crypto/chacha.chiral:26` (`:70`);
three fixtures, `tools/test/samples/e173_matcher.prog:105` (`:150`),
`prog/samples/e106_reject_list_cap.chiral:4` (`:19`, already off its target) and
`tools/test/samples/e273_i64str_parse_wrap.prog:5` (`:139-147`). `chacha.chiral`'s
`:89` site is gone. Under `docs/`, `records/` and the root spine, 324 lines in
139 files cite a prelude line, this design excluded. This read five, one, and
167 in 55 until 2026-11-18. `bytes.chiral`'s path becomes `lib/lowering/lower/`
when `E330` sweeps the lower level's name (`records/author-calls.md:782`).*

**Reading 7, a full suite over the moved tree.** `tools/test/run-tests.sh` in
a scratch copy of the repository with Reading 5's move applied:
`assertions: 486 passed, 2 failed`, `compile-only: 96 roots built, 0 failed`,
`gate FAILED (2 failing check(s)/phase(s))`. The two are exactly Reading 6's:
`FAIL  G6 splice-a-mulhu-call -- the mutation did not change lib/prelude/prelude.chiral (stale pattern)`
and `FAIL  A2 the -> extern file list lacks prelude or backend: lib/ports/pool.port lib/ports/prim.port lib/ports/process.port prog/prapanca/backend.chiral`.
A2's per-file rows that follow read `ok`, `lib/ports/prim.port loads` among
them. Every program the suite builds still builds.
⚑ *2026-11-18: not re-run; the audit runs no suite. The two sites the suite
added since read by path are Reading 6's E284 and E314 rows; a grep of
`tools/test/*.sh` and `prog/gate-*.chiral` for the file's path finds no other.
The implementing run's suite is the measurement.*

**Drift against the dispatch prompt and the row.**

| claim | measured | |
|---|---|---|
| 35 externs at `lib/prelude/prelude.chiral:59-104` and `:130`, all `->` | holds: 16 at `:59-74`, 9 across `:78-92`, 9 at `:96-104`, `bover` at `:130` | none |
| 344 toplevel importers of `prelude/prelude` | 344 tracked `.chiral`, `.prog`, `.port`, `.manifest` files by `git grep '^(import "prelude/prelude")'`: 171, 163, 9, 1. All nine sheets are among them | none |
| `cat-fenced` at `lib/module/loader.chiral:295-301` | holds | none |
| the prelude's header, *"prelude declares 38 externs"* (`lib/prelude/prelude.chiral:10`) | 35 | the comment is stale |
| E198's title, *"the prelude's 34 externs"* (`docs/elements/catalog.md:650`) | 35; `bover` came with E200 | the catalog row is stale |
| the prompt's `prelude.port` | refused beside `prelude.chiral` by the extension-collision rule (Reading 5) | the name moves |
| ⚑ *2026-11-18:* 344 importers | 822 at `5c1ab83a` by the same grep: 391 `.chiral`, 420 `.prog`, 10 `.port` (the nine sheets and `tools/test/samples/e219/e219fx/port.port`), 1 `.manifest` | the count grew; the no-edit reading is Reading 4's and §7's |
| ⚑ *2026-11-18:* `cat-fenced` at `:295-301` | `:298-304` | moved three lines |
| ⚑ *2026-11-18:* the header's 38 and E198's 34 | both still stand at `5c1ab83a` (`lib/prelude/prelude.chiral:10`, `docs/elements/catalog.md:650`) | still stale |

## 3. The delta

1. **The port file.** `lib/ports/prim.port` does not exist.
2. **Three `data` forms move with the externs.** `Bool` is named by `=i`, `<i`,
   `<=i` and `str-eq`; `Cover` and `Pix` by `bover`. The ruling's heading, *"a
   port keeps the types its own crossings use"*
   (`docs/decisions/decision-program-kinds.md:142`), and the transitive clause
   (`:154-155`) keep them in the port. The port cannot import the prelude for
   `Bool`, since the prelude imports the port.
   ⚑ *2026-11-18: the clause was ruled transitive 2026-10-03
   (`records/author-calls.md:613`) and the final table sits at
   `decision-program-kinds.md:157-160`. A crossing in the port names each of the
   three directly, so `E335`'s `.port` arm admits them under either reading.*
3. **The prelude's edit.** One `import`, 38 forms out, the E200 comment block
   (`:106-127`) out with `bover`, the header (`:1-14`) rewritten: it states 38
   externs, no imports and the blob's first position, and all three go false.
   ⚑ *2026-11-18: the import is `(import "ports/prim" carry)` (§7, the carry
   mark), and the header names the mark.*
4. **Two gate repoints** (Reading 6) and six comment citations.
   ⚑ *2026-11-18: three gate files, E284's `op-agree.sh` MU1 and MU5 the third,
   and seven comment sites, four in `lib/` and three fixtures (Reading 6). This
   read two and six until 2026-11-18.*
5. **`N46`'s gate reads the move.** Its R1 counts the sheets it accepts and R8
   prints the `.chiral` count; this row adds the pinned row that the prelude
   holds none.
   ⚑ *2026-11-18: `E335`'s R8 prints no count; it is a residue census under
   [[decisions/decision-census-gates]] (`docs/decisions/decision-census-gates.md:32-46`)
   that blocks on an unlisted site and on a stale entry. So the move deletes the
   prelude's 35 entries from that residue file in its own commit, and an extern
   spliced back into the prelude is an unlisted site R8 already refuses. The
   pinned row would state R8's verdict a second time and is dropped (§6).*
6. ⚑ *Added 2026-11-18:* **The port holds no crossing, checked.** Today
   `cat-fenced` refuses a crossing added to the primitive set, because the
   prelude is `(cat A)`; after the move nothing does (Reading 3, probe P4), and
   under `E331` the prelude's mark hands such a crossing to all 822 importers.
   `enforcement/N53` §5 check 2 states the constraint: the port holds no
   crossing while the prelude carries it. R10 in `E335`'s judge checks it (§6).

The forms that stay in the prelude are all `.chiral`-legal: `Unit`, `Pair`,
`Maybe`, `List`, `Op` (`:17`, `:20-29`, `:36-39`) and the defs `op-name`,
`op-cmp?`, `str-eqf`, `s2i-fold`, `str->i64`, `not`, `and`, `or`, `if`, `max`,
`min` (`:44-55`, `:82`, `:139-183`).

**Verdict:** a real delta, small, and byte-neutral on the compiler.
⚑ *2026-11-18: small, byte-neutral as measured at `b7f6efd`, and it owes one
check it would otherwise lose (item 6).*

## 4. The shapes

The move's form is settled by the tree. Three questions are settled by
citation, and one is a choice.

**Settled: where the port lives.** `MAP.md:72-74`: *"A file belongs in `ports/`
iff it declares a crossing: an `extern` whose implementation is bound at link
time"*. The 35 are that. A key under `prelude/` beside `prelude.chiral` is
refused (Reading 5). The key is `ports/prim`: the file holds the primitives,
and the kernel's own word for them is `prim` (`sig-prim-ty`,
`kernel.chiral:388`; `senv-add-prim`, `lib/surface/parse.chiral:462`).
⚑ *At `5c1ab83a`: `sig-prim-ty` at `kernel.chiral:411`, `senv-add-prim` at
`parse.chiral:519`.*

**Settled: the coordinate.** None. `N46`'s allow-list refuses `module` in a
`.port` (Reading 2). The prelude keeps `(cat A)`; it binds nothing after the
move and passed the fence before it (Reading 1).
⚑ *2026-11-18: settled for now. `records/author-calls.md:104`, `unreviewed`,
would give the port tier coordinates in `E335`'s landing; ruled (a), a
`(cat A)` coordinate on `ports/prim` would let `cat-fenced` refuse a crossing at
load and carry R10's job, through a revisit of `E335` and this element.*

**Settled: name reach.** The prelude imports the port and every importer sees
its names (Reading 4). No importer is edited.
⚑ *2026-11-18: settled by ruling, through one mark. Under `E331`, ruled C
(`records/author-calls.md:732`), names pass on only through a marked import,
and `enforcement/N53` §5 check 2 settles that the prelude marks its import of
this port: every prelude importer keeps the 35 names, as today, and the mark
carries no authority while the port holds no crossing. `E331`'s SPEC leaves
that mark to this row (`docs/elements/specs/E331-import-scope-SPEC.md:232-233`,
`:439`). No importer is edited. This read "a name reaches every later form in
the blob" until 2026-11-18, which holds only until `E331` lands.*

**The choice: the landing order against `N46`.**
⚑ *2026-11-18: `E331` is a second predecessor and it is no choice. The mark
must parse in both providers before the prelude writes it, or the shell
provider drops the import and the prelude loads without its port (probe P2,
`load: unknown name Bool`). So this row lands after `E331`'s step 1a
(`docs/elements/specs/E331-import-scope-SPEC.md` §3), whatever its order against
`N46`.*

### Shape L1: after `N46`'s `.port` arm and census
- **Form:** `N46` builds through the step where the loader judges every `.port`
  and the census root prints the `.chiral` count. This row then lands, and the
  first compile that sees `ports/prim` judges it.
  ⚑ *2026-11-18: `N46` is `E335`; its gate is a native judge and its count a
  residue census (`docs/arcs/parts/enforcement-N46.md` §6). Read "the census
  root prints the `.chiral` count" as "the residue census lists every site".*
- **Costs:** this row waits on `N46`'s mint and its first build steps.
- **Forbids:** a `.port` in the compiler's closure that no judgment has read.
  The new file is the first port in the blob and the first a raw-shape refusal
  would stop on.

### Shape L2: before `N46`
- **Form:** the move lands now on the fixpoint and a repointed suite. Its shape
  is asserted by a grep row in some existing phase until `N46` lands.
- **Costs:** a structural assertion written twice, once in bash and once as
  `raw-judge`, and the bash one retired a few commits later.
- **Forbids:** nothing beyond what the suite already forbids. The port's
  content would sit unjudged in the compiler's closure.

## 5. The call

- **Chosen:** L1. The gate this row owes is `N46`'s judgment reading its file,
  and L2 buys that gate's duplicate in bash to land earlier a move that changes
  no shipped byte. Nothing waits on the move except `N46`'s `.chiral` turn-on,
  and that turn-on also waits on `tool-authority/TA15`.
  ⚑ *2026-11-18: the call holds against `E335`, and the row also lands after
  `E331`'s step 1a (§4). The turn-on now waits on an empty residue file:
  this row's 35 entries, `tool-authority/TA15`'s, the 103 fixtures', and the
  24 externs `E258` and `E259` placed in `.chiral`, homed since `70bf387f` to
  `memory-discipline/M18` (`docs/arcs/memory-discipline-arc.md:241`).*

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Is a pure `->` primitive a crossing in `cat-fenced`'s sense, and what is the port's coordinate | RESOLVED | No: `crossings-of` keeps effectful binds only (Reading 1). The port declares no coordinate: `N46`'s allow-list refuses `module` in a `.port` (`docs/arcs/parts/enforcement-N46.md:332`), as 0 of 9 sheets hold one today. The prelude stays `(cat A)`. ⚑ *2026-11-18: `records/author-calls.md:104`, `unreviewed`, reaches the coordinate half (§4)* |
| 2 | Where the port sits in the blob, and whether 344 importers gain an import | RESOLVED | The prelude imports `ports/prim`, so the port opens the blob and the prelude follows (Reading 5). A name reaches every later form in the blob (Reading 4), so no importer changes. ⚑ *2026-11-18: 822 importers. Under `E331` the reach is the prelude's `carry` mark on this import (`records/author-calls.md:732`; `enforcement/N53` §5 check 2), so still no importer changes; this read blob order alone until 2026-11-18* |
| 3 | What moves besides the 35 | RESOLVED | `Bool`, `Cover`, `Pix`, by `docs/decisions/decision-program-kinds.md:142`, `:154-155`, and the comment block `:106-127`. Nothing else is outside `.chiral`'s shape. ⚑ *2026-11-18: the transitive clause is ruled (`records/author-calls.md:613`), final table `:157-160`* |
| 4 | The port's key | RESOLVED | `ports/prim` at `lib/ports/prim.port`, by `MAP.md:72-74`; `prelude/prelude.port` is refused by `bin/chirality-resolve.sh:57-61` |
| 5 | Landing order against `N46` | RESOLVED, this design's call | L1, above. ⚑ *2026-11-18: and after `E331`'s step 1a, forced by probe P2 (§4)* |
| 6 | Whether a pure registry fits `.port` | RESOLVED | The ruling moves the primitives to a `.port` by name (`docs/decisions/decision-program-kinds.md:129-132`). Its earlier row, *"crossings only, each effectful"* (`:78`), predates that amendment; the residue is a doc pass (below). ⚑ *2026-11-18: done; `:78` now reads "crossings only, no bodies" with a note naming the prelude's pure primitives* |
| 7 | Where the 35 sit on the typeability axis | DEFERRED | Unchanged by the move (Reading 3). The unsound members are `enforcement/N19` and `enforcement/N20` |
| 8 | ⚑ *Added 2026-11-18:* what refuses a crossing added to the primitive set once the fence stops seeing it | RESOLVED | R10 in `E335`'s judge (§3 item 6, §6), on the constraint `enforcement/N53` §5 check 2 settles under `records/author-calls.md:732`. The load-time form waits on `:104` (§4) |

No question needs the author.

## 6. The mint packet

- **Elements:** one. The port file, the prelude's edit, the two gate repoints
  and the pinned row constrain each other: the suite is red between any two of
  them.
  ⚑ *2026-11-18: three repoints, the residue deletion in place of the pinned
  row, and the carry mark; the suite and `E335`'s R8 are red between any two.*
- **Band:** none. `E184-E189` is spent and bands are advisory
  (`docs/decisions/decision-lane-split.md:39-49`); `--mint` takes the next free.
- **Catalog row:** ⚑ *Rewritten 2026-11-18: the carry mark, the no-crossing check, `E335` for `N46`, FD-151 as the reference class; backticks unescaped.*
  `| E<NN> | **The prelude's primitives in a port.** The 35 `->` externs of `lib/prelude/prelude.chiral` and the three `data` forms their signatures name, `Bool`, `Cover` and `Pix`, move to `lib/ports/prim.port`; the prelude imports it with `carry`, so every importer keeps the names, and holds no `extern` or `porttype`. The port holds no crossing, checked by `E335`'s judge, since `cat-fenced` no longer sees the primitive set | primitive | GHC's `GHC.Prim`, primitives declared without definitions and reached by import (FD-151) | internal | `docs/decisions/decision-program-kinds.md:129-132` rules the move, and `E335`'s `.chiral` arm cannot turn on while the prelude binds 35 externs | SH |`
- **Ledger row:** ⚑ *Rewritten 2026-11-18: it read "Lands after `enforcement/N46`'s `.port` arm" and named no mark.*
  `| E<NN> | prim-port | design | **The prelude's primitives in a port.** `lib/ports/prim.port` holds the 35 `->` primitives with `Bool`, `Cover`, `Pix` and no crossing; `prelude/prelude` imports it with `carry` and binds nothing. Byte-neutral on the compiler, measured in scratch at `b7f6efd` and re-measured at the SPEC's step 0. Lands after `E335`'s `.port` arm and residue census and after `E331`'s step 1a, deleting the prelude's 35 residue entries. Modules: `ports/prim`, `prelude/prelude`. | `enforcement/N47`, EN-43 | SH |`

**The build plan.** Compiler source, so the build rule
(`docs/definitions/working-discipline.md:15-46`).
⚑ *2026-11-18: steps 0 to 2 rewritten. They read `N46`'s census root and
printed count, five `lib/` comment sites and one fixture, two gate repoints,
and "should `C1` differ, stop and report", which the build rule does not say: a
`C1` that differs from the tracked binary takes generations from the same blob
until two agree (`working-discipline.md:35-50`), as `E331`'s step 1b plans for
the same cause, extent order.*

| step | commit | build | expected |
|---|---|---|---|
| 0 | none | every site above re-read on the base; `E335` built through its `.port` arm and its residue census; `E331` through its step 1a, or built | `E335`'s phase green, its residue file listing the prelude's 35 sites with `enforcement/N47` as owner |
| 1 | `lib/ports/prim.port` new; `lib/prelude/prelude.chiral` edited, its import `(import "ports/prim" carry)`; the four `lib/` comment sites and the three fixture comments repointed; `tools/test/extern-honesty.sh:125` reads `lib/ports/prim.port`; `tools/test/mul-widen.sh:285-286` splices into a line the prelude keeps; `tools/test/op-agree.sh` MU1 and MU5 edit `ports/prim.port`; the prelude's 35 entries deleted from `E335`'s residue file | `C1` from the tracked binary, non-empty before the `cmp` | **`C1` byte-identical to the tracked binary** expected, and nothing to promote. If it differs, extent order moved emission: generations from the same blob until two consecutive agree, a stop after `C4`, and the agreeing generation promoted |
| 2 | `E335`'s judge gains R10 and M9; M8 runs against R8; R1 reads ten sheets off the tree | none | the phase green |
| 3 | the element's ledger and status rows; the record row | none | `tools/test/run-tests.sh` green |

The one commit in step 1 is atomic because the suite reads red between its
parts. The comment edits in `lib/` change no byte and still ride the rebuild
(`working-discipline.md:67-70`).

**The gate.** No new script. Rows in `N46`'s phase:
⚑ *2026-11-18: rows in `E335`'s native judge (`records/author-calls.md:545`,
`:546`, `:698`). R9 is retired into R8 and M7 renamed M8, since `E335` holds an
M7 of its own; R10 and M9 are new. The table read R1, R9 pinned "zero in the
prelude", R8 "the printed count falls by 35", and M7 until 2026-11-18.*

| row | asserts | how |
|---|---|---|
| R1, amended | every `lib/ports/*.port` loads judged `port`, `ports/prim` among them, the count read off the tree | `E335`'s `.port` arm, positive |
| R8, amended | the residue file holds no `lib/prelude/prelude.chiral` site; an `extern` or `porttype` back in the prelude is an unlisted site and blocks | `E335`'s residue census |
| R10, new | `ports/prim` holds no `porttype` and no `extern` whose spine crosses, read as `ty-crosses` reads it (`lib/typing/kernel.chiral:331-336`): a `=>` arrow or a row item anywhere along the arrow chain | `E335`'s judge, a head walk over the `ports/prim` extent through `blob-owner` |
| the fixpoint | `C1` equal to the tracked binary, or the generations the build rule names | the build rule |
| the suite | Phase 37 A2 admits `lib/ports/prim.port`; E189 G6 sees its splice arrive; E284 MU1 and MU5 apply their edits | `tools/test/run-tests.sh` |

| mutant | change | reddens |
|---|---|---|
| M8 | splice `(extern + (-> I64 I64 I64))` back into the prelude | R8, an unlisted site |
| M9 | splice `(extern zz-cross (=> I64 I64))` into `lib/ports/prim.port` | R10 |

- **Size:** 10 files and about 200 lines changed, about 75 of them moved
  verbatim. `lib/ports/prim.port` about 75: a header of about 10, 38 forms,
  the E200 block of 22. `lib/prelude/prelude.chiral` minus 38 forms and 22
  comment lines, plus 1 import and a rewritten header of about 14. Six comment
  sites, one line each. Two gate repoints, about 4 lines. R9 and M7 in `N46`'s
  script, about 25. Basis: Reading 5's scratch move and Reading 6's sites.
  ⚑ *2026-11-18: about 14 files and 250 lines. Seven comment sites; three gate
  files, about 6 lines; 35 residue entries deleted; R10 and M9 in `E335`'s
  judge, about 30, in place of R9 and M7's 25.*
- **Related:** [[decisions/decision-program-kinds]],
  [[arcs/parts/enforcement-N46]], [[arcs/parts/enforcement-N27]],
  [[banks/port]]. ⚑ *Added 2026-11-18:* `E335` (the judgment and the residue
  file this row edits), `E331` and [[arcs/parts/enforcement-N53]] (the carry
  mark, §5 check 2), `records/author-calls.md:732`, `:104`; `E262`
  (`enforcement/N70`), whose rows take the operators' and byte names' texts from
  their declaring module, the prelude until this lands; `E176`, `E302` and
  `E245`, whose SPECs edit or rename externs at prelude lines this moves
  (`docs/elements/specs/E176-str-sub-bounds-SPEC.md:76`,
  `E302-splitting-string-costs-length-byte-SPEC.md:268`,
  `E245-spelled-width-family-bits-n-SPEC.md:57`). Promotions serialize, and
  whichever lands second re-takes the other's sites.

### NEEDS-AUTHOR

None.

### Needed and unrostered

| need | measured | owner |
|---|---|---|
| a per-module naming boundary | Reading 4: a module names anything declared earlier in the blob without importing it. `lib/ports/ports.chiral:26-27`, `records/lenses/limits.md` LIM-03 and `docs/arcs/tool-authority-arc.md:82-90`, G1, each state that a registry buys a naming boundary; it holds at closure grain only, and a sibling's names leak by blob order | a `revisit` of LIM-03, and of `tool-authority` G1 against Reading 4. ⚑ *2026-11-18: owned by `E331` (`enforcement/N53`, PRB-112), specced and audited, which makes the boundary per module* |
| E198's structural root reads the extern list from `lib/prelude/prelude.chiral`, and its title counts 34 | `docs/elements/catalog.md:650`; 35 since E200 | a `revisit` of `enforcement/N20` (E198) against this row. ⚑ *2026-11-18: still stale; E198 is `design`* |
| `N20`'s `:97` and `N31`'s `:62` cite prelude lines that move | the roster cells at `docs/arcs/enforcement-arc.md` rows `N20`, `N31` | the arc's own sweep after step 1 |
| 167 line citations into the prelude across 55 files | `git grep 'prelude/prelude\.chiral:[0-9]'` over `docs/`, `records/`, the root spine | `tools/ledger-lint/ledger-lint.py`'s worklist, then `doc-audit`. ⚑ *2026-11-18: 324 lines in 139 files (Reading 6)* |
| the decision's five-kind table reads a port as *"crossings only, each effectful"* | `docs/decisions/decision-program-kinds.md:78`, against `:129-132` | a `doc-audit` of the decision. ⚑ *2026-11-18: closed; `:78` is amended in place* |
| [[banks/port]] Shard 2 names nine registries and a port as effectful | `docs/banks/port.md:103-106`, `:122-123` | a `doc-audit` of [[banks/port]] after step 1 |
| two senses of *crossing*: every `extern` and `porttype` in the ruling, an effectful bind in E161 | Reading 1 | a `doc-audit` of [[vocabulary]] |
| ⚑ *2026-11-18:* "raw" in this design, `N46`'s raw-shape rule and `raw-judge`, is [[decisions/decision-program-kinds]]'s word for `.chiral` and `.port` | `records/author-calls.md:782` (ruled 2026-11-18) reserves "raw" for the hardware level and has live documents reworded as "chirality upper" or "the s-expression surface" | `E330`'s sweep; this design keeps `E335`'s names until it runs |

## 7. The 2026-11-18 design audit

Re-taken at `5c1ab83a`. The dated notes above carry each moved citation; this
section holds what the tree gained since 2026-10-03 and the audit's probes.

- **Rulings that reach the design**, each scoped to its subject.
  `records/author-calls.md:732` (ruled 2026-10-14, C) decides whether an import
  passes names on: §4 name reach, question 2, the carry mark.
  `:551` (ruled 2026-10-03, [[decisions/decision-census-gates]]) governs
  `E335`'s count: §3 item 5, R8, R9 retired. `:545`, `:546` and `:698` (ruled
  2026-10-03 and 2026-10-04) make `E335`'s gate a native judge written as
  `.chiral` beside `.port`, where R10 lives. `:613` (ruled 2026-10-03) is the
  data clause; the three types pass it directly. `:782` (ruled 2026-11-18)
  renames the levels: the `lib/lowering/tal/` path in one comment site and the
  word "raw" (§6, Needed and unrostered). `:104` is `unreviewed` and reaches
  question 1's coordinate half. `:787` is `unreviewed`; the move gives no
  constructor a second owner, so it does not reach this row.
- **Built or claimed elsewhere.** Nothing in the catalog, the ledger or any arc
  roster claims `lib/ports/prim.port` or the move (grep at `5c1ab83a`). `E331`
  builds the carry mark and leaves the prelude's mark to this row
  (`docs/elements/specs/E331-import-scope-SPEC.md:232-233`, `:439`). `E335`
  builds the judgment and the residue file this row edits. `E262` checks a
  program's declaration of a compiler-known name against a fixed text and
  places nothing. `memory-discipline/M18` owns `E258`'s and `E259`'s externs
  (`70bf387f`), so this row stays the prelude's 35.
- **Probes**, each one `bin/chirality-bin` compile through
  `tools/contain/contain.sh -m 1024` with `ulimit -s unlimited`, over a scratch
  copy of `lib/` holding the move (`lib/ports/prim.port` with `Bool`, the 35
  externs and `Cover`/`Pix`; the prelude with `(import "ports/prim")` before its
  `module` form), roots `<scratch lib>:prog`. P1: a root importing only the
  prelude and calling `str-eq`, `<i`, `+`, `and` and `min` compiles and exits
  42; the blob opens with `(end-module "ports/prim")` at line 49 and the
  prelude's at 175. P2: the same with the prelude's import written
  `(import "ports/prim" carry)`: the shell provider drops the import, the blob
  holds no `ports/prim` extent, and the compile is refused `load: unknown name
  Bool`, exit 1. P3: the port renamed `lib/prelude/prelude.port` is refused by
  the resolver, `module extension collision on 'prelude/prelude'`, exit 1. P4:
  `(extern zz-cross (=> I64 I64))` appended to HEAD's prelude is refused, `load:
  module prelude/prelude declared (cat A) ... but reaches the crossing
  zz-cross`, exit 1; appended to the scratch `ports/prim.port`, the same root
  compiles at exit 0. P5: `prog/shape-census.prog`, built from HEAD, run over
  the moved prelude and `protocol/wire` exits 0 with `census files=2 read=2
  skipped=0 forms=32`. Peaks 4 MB to 16 MB, 669 MB for P5's build. Reading 5's
  generations and Reading 7's suite were not re-run.
- **The position sweep does not apply.** The row moves 35 existing
  declarations and three `data` forms between files; it builds, formats,
  parses, frees, indexes and crosses nothing new. The primitives' own classes
  stay with their rows: `bget` and `bslice` out of range with `enforcement/N20`
  and `enforcement/N19`, the census with E198. The one position the move opens,
  a crossing reaching every importer through the mark, is R10's.
- **Prior art.** FD-151 pins GHC's `GHC.Prim`, a module whose primitives are
  declared and never defined in source and which programs reach by import
  (`GHCPRIMOPS:40-43`): a declaration-only module of primitives, as
  `ports/prim` is. FD-162's `ENTH2010` pins Haskell's `module M` export entry,
  which passes an imported module's names on (`:594-596`), the job the carry
  mark does. No `FD` row pins how OCaml's `Stdlib` re-exports its `external`
  declarations, searched by grep over `records/findings.md` for `Stdlib`,
  `external` and `re-export`; owed research that moves no shape the tree
  settles.
