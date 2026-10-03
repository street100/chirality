---
row: enforcement/N47
arc: enforcement
title: the prelude's primitives move into a `.port`, `lib/ports/prim.port`, with the three `data` forms their signatures name, and the prelude imports it
kind: primitive
origin: new
req: 1
status: draft
updated: 2026-10-03
---

# enforcement/N47: the prelude's primitives move into a `.port`

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** `lib/prelude/prelude.chiral` holds no `extern` and no
  `porttype`. Its 35 `->` primitives sit in a `.port` that `raw-judge`, the
  function `enforcement/N46` designs, accepts, together with each `data` their
  signatures name. Every program that compiles today compiles after, with no
  importer edited, and the compiler rebuilds under the build rule.
- **Serves:** requirement 1 of [[arcs/enforcement-arc]]
  (`docs/arcs/enforcement-arc.md:43`), "A capability sits at ENFORCED, or its
  ledger row says why it does not". The roster's `req` cell reads `1`. The
  capability is `N46`'s raw-shape rule, whose `.chiral` arm cannot turn on while
  the prelude binds 35 externs (`docs/arcs/parts/enforcement-N46.md:183-184`,
  `:317-325`).
- **Goal:** [[goals/enforcement]] condition 1 (`docs/goals/enforcement.md:27`).
- **The ruling it carries out:** *"The prelude's primitives move to a `.port`
  too: a primitive is bound at link time like any crossing, and
  `enforcement/N27` keeps a `->` extern honest about issuing no syscall"*
  (`docs/decisions/decision-program-kinds.md:129-132`).

## 2. What the tree holds

Measured 2026-10-03 at `b7f6efd`.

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
| extern honesty by name, file-blind | `load-extern-honest`, `lib/module/loader.chiral:464-471` | ENFORCED (E204, Phase 37) | every `extern` |
| the crossing derivation, effectful binds only | `crossings-of`, `lib/module/loader.chiral:214-232`; `ty-crosses`, `lib/typing/kernel.chiral:315-319`; `sig-prim-crosses`, `:388-389` | ENFORCED (E161) | at extent close |
| the fence | `cat-fenced`, `lib/module/loader.chiral:295-301` | ENFORCED (E161) | at extent close |
| the one-key-two-extensions refusal | `bin/chirality-resolve.sh:57-65`, `:180-199`; `re-ext-collision`, `lib/module/resolve.chiral:123` | IMPLEMENTED | every resolve |
| `ports/` as the directory of declared crossings | `MAP.md:72-74`, `:123` | SEEDED (`MAP.md:94-95`: nothing checks it) | nothing |
| the raw-shape judgment this port must pass | `docs/arcs/parts/enforcement-N46.md` §5, designed `76aee00` | DESIGNED | nothing |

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
effectful bind one.

**Reading 2, a `.port` declares no coordinate.** 0 of the 9 sheets hold a
`(module ...)` form (`docs/arcs/parts/enforcement-N46.md:76-77`), so a port
builds no sheet and `cat-fenced` never reads it. `N46` §5 question 3 resolves
the `.port` table as an allow-list, so a `module` form in a `.port` is refused
once `N46` lands (`enforcement-N46.md:332`).

**Reading 3, the typeability axis.** `docs/definitions/axis-typeability.md:31-36`
places a module by what its correctness rests on. The 35 rest on native routines
bound at link time in the trusted floor (`lib/lowering/tal/bytes.chiral:639`
names the rewrite), and two are measured unsound out of range (`bget`,
`enforcement/N20`; `bslice`, `enforcement/N19`). The prelude's `(cat A)` rests
on them today and rests on them after the move. The fence is one-directional by
design (`loader.chiral:263-271`), so the move changes nothing on this axis.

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
prelude carries the port's names to every one of its importers with no edit.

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

**Reading 6, what the suite reads by path.** Two gates name the prelude's file:

| site | what it does | after the move |
|---|---|---|
| `tools/test/extern-honesty.sh:122-127`, E204 A2 | greps `lib` and `prog` for `->` externs and asserts the list holds `lib/prelude/prelude.chiral` | the list holds `lib/ports/prim.port`; A2 reds until repointed |
| `tools/test/mul-widen.sh:285-286`, E189 G6 | splices a `mulhu` call after the `mulhu` extern line in `lib/prelude/prelude.chiral` | the line is gone; `mutlib` reports a stale pattern (`:151-152`) |

Five compiler-source comments cite prelude lines: `lib/ports/process.port:29`,
`lib/lowering/tal/bytes.chiral:639`, `lib/text/matcher.chiral:90`,
`lib/crypto/chacha.chiral:22`, `:89`; one fixture comment,
`tools/test/samples/e173_matcher.prog:105`. 167 line citations into
`lib/prelude/prelude.chiral` stand in 55 files under `docs/`, `records/` and the
root spine.

**Reading 7, a full suite over the moved tree.** `tools/test/run-tests.sh` in
a scratch copy of the repository with Reading 5's move applied:
`assertions: 486 passed, 2 failed`, `compile-only: 96 roots built, 0 failed`,
`gate FAILED (2 failing check(s)/phase(s))`. The two are exactly Reading 6's:
`FAIL  G6 splice-a-mulhu-call -- the mutation did not change lib/prelude/prelude.chiral (stale pattern)`
and `FAIL  A2 the -> extern file list lacks prelude or backend: lib/ports/pool.port lib/ports/prim.port lib/ports/process.port prog/prapanca/backend.chiral`.
A2's per-file rows that follow read `ok`, `lib/ports/prim.port loads` among
them. Every program the suite builds still builds.

**Drift against the dispatch prompt and the row.**

| claim | measured | |
|---|---|---|
| 35 externs at `lib/prelude/prelude.chiral:59-104` and `:130`, all `->` | holds: 16 at `:59-74`, 9 across `:78-92`, 9 at `:96-104`, `bover` at `:130` | none |
| 344 toplevel importers of `prelude/prelude` | 344 tracked `.chiral`, `.prog`, `.port`, `.manifest` files by `git grep '^(import "prelude/prelude")'`: 171, 163, 9, 1. All nine sheets are among them | none |
| `cat-fenced` at `lib/module/loader.chiral:295-301` | holds | none |
| the prelude's header, *"prelude declares 38 externs"* (`lib/prelude/prelude.chiral:10`) | 35 | the comment is stale |
| E198's title, *"the prelude's 34 externs"* (`docs/elements/catalog.md:650`) | 35; `bover` came with E200 | the catalog row is stale |
| the prompt's `prelude.port` | refused beside `prelude.chiral` by the extension-collision rule (Reading 5) | the name moves |

## 3. The delta

1. **The port file.** `lib/ports/prim.port` does not exist.
2. **Three `data` forms move with the externs.** `Bool` is named by `=i`, `<i`,
   `<=i` and `str-eq`; `Cover` and `Pix` by `bover`. The ruling's heading, *"a
   port keeps the types its own crossings use"*
   (`docs/decisions/decision-program-kinds.md:142`), and the transitive clause
   (`:154-155`) keep them in the port. The port cannot import the prelude for
   `Bool`, since the prelude imports the port.
3. **The prelude's edit.** One `import`, 38 forms out, the E200 comment block
   (`:106-127`) out with `bover`, the header (`:1-14`) rewritten: it states 38
   externs, no imports and the blob's first position, and all three go false.
4. **Two gate repoints** (Reading 6) and six comment citations.
5. **`N46`'s gate reads the move.** Its R1 counts the sheets it accepts and R8
   prints the `.chiral` count; this row adds the pinned row that the prelude
   holds none.

The forms that stay in the prelude are all `.chiral`-legal: `Unit`, `Pair`,
`Maybe`, `List`, `Op` (`:17`, `:20-29`, `:36-39`) and the defs `op-name`,
`op-cmp?`, `str-eqf`, `s2i-fold`, `str->i64`, `not`, `and`, `or`, `if`, `max`,
`min` (`:44-55`, `:82`, `:139-183`).

**Verdict:** a real delta, small, and byte-neutral on the compiler.

## 4. The shapes

The move's form is settled by the tree. Three questions are settled by
citation, and one is a choice.

**Settled: where the port lives.** `MAP.md:72-74`: *"A file belongs in `ports/`
iff it declares a crossing: an `extern` whose implementation is bound at link
time"*. The 35 are that. A key under `prelude/` beside `prelude.chiral` is
refused (Reading 5). The key is `ports/prim`: the file holds the primitives,
and the kernel's own word for them is `prim` (`sig-prim-ty`,
`kernel.chiral:388`; `senv-add-prim`, `lib/surface/parse.chiral:462`).

**Settled: the coordinate.** None. `N46`'s allow-list refuses `module` in a
`.port` (Reading 2). The prelude keeps `(cat A)`; it binds nothing after the
move and passed the fence before it (Reading 1).

**Settled: name reach.** The prelude imports the port and every importer sees
its names (Reading 4). No importer is edited.

**The choice: the landing order against `N46`.**

### Shape L1: after `N46`'s `.port` arm and census
- **Form:** `N46` builds through the step where the loader judges every `.port`
  and the census root prints the `.chiral` count. This row then lands, and the
  first compile that sees `ports/prim` judges it.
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

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Is a pure `->` primitive a crossing in `cat-fenced`'s sense, and what is the port's coordinate | RESOLVED | No: `crossings-of` keeps effectful binds only (Reading 1). The port declares no coordinate: `N46`'s allow-list refuses `module` in a `.port` (`docs/arcs/parts/enforcement-N46.md:332`), as 0 of 9 sheets hold one today. The prelude stays `(cat A)` |
| 2 | Where the port sits in the blob, and whether 344 importers gain an import | RESOLVED | The prelude imports `ports/prim`, so the port opens the blob and the prelude follows (Reading 5). A name reaches every later form in the blob (Reading 4), so no importer changes |
| 3 | What moves besides the 35 | RESOLVED | `Bool`, `Cover`, `Pix`, by `docs/decisions/decision-program-kinds.md:142`, `:154-155`, and the comment block `:106-127`. Nothing else is outside `.chiral`'s shape |
| 4 | The port's key | RESOLVED | `ports/prim` at `lib/ports/prim.port`, by `MAP.md:72-74`; `prelude/prelude.port` is refused by `bin/chirality-resolve.sh:57-61` |
| 5 | Landing order against `N46` | RESOLVED, this design's call | L1, above |
| 6 | Whether a pure registry fits `.port` | RESOLVED | The ruling moves the primitives to a `.port` by name (`docs/decisions/decision-program-kinds.md:129-132`). Its earlier row, *"crossings only, each effectful"* (`:78`), predates that amendment; the residue is a doc pass (below) |
| 7 | Where the 35 sit on the typeability axis | DEFERRED | Unchanged by the move (Reading 3). The unsound members are `enforcement/N19` and `enforcement/N20` |

No question needs the author.

## 6. The mint packet

- **Elements:** one. The port file, the prelude's edit, the two gate repoints
  and the pinned row constrain each other: the suite is red between any two of
  them.
- **Band:** none. `E184-E189` is spent and bands are advisory
  (`docs/decisions/decision-lane-split.md:39-49`); `--mint` takes the next free.
- **Catalog row:**
  `| E<NN> | **The prelude's primitives in a port.** The 35 \`->\` externs of \`lib/prelude/prelude.chiral\` and the three \`data\` forms their signatures name, \`Bool\`, \`Cover\` and \`Pix\`, move to \`lib/ports/prim.port\`; the prelude imports it and holds no \`extern\` or \`porttype\` | primitive | none | internal | \`docs/decisions/decision-program-kinds.md:129-132\` rules the move, and \`enforcement/N46\`'s \`.chiral\` arm cannot turn on while the prelude binds 35 externs | SH |`
- **Ledger row:**
  `| E<NN> | prim-port | design | **The prelude's primitives in a port.** \`lib/ports/prim.port\` holds the 35 \`->\` primitives with \`Bool\`, \`Cover\`, \`Pix\`; \`prelude/prelude\` imports it. Byte-neutral on the compiler, measured in scratch at \`b7f6efd\`. Lands after \`enforcement/N46\`'s \`.port\` arm. Modules: \`ports/prim\`, \`prelude/prelude\`. | \`enforcement/N47\`, EN-43 | SH |`

**The build plan.** Compiler source, so the build rule
(`docs/definitions/working-discipline.md:15-46`).

| step | commit | build | expected |
|---|---|---|---|
| 0 | none | `N46` built through its `.port` arm and census root; record R8's count | `N46`'s phase green |
| 1 | `lib/ports/prim.port` new; `lib/prelude/prelude.chiral` edited; the five `lib/` comment citations and the fixture comment repointed; `tools/test/extern-honesty.sh:125` reads `lib/ports/prim.port`; `tools/test/mul-widen.sh:285-286` splices into a line the prelude keeps | `C1` from the tracked binary, `C2` from `C1` | **`C1` byte-identical to the tracked binary**, and `C1 == C2`. Nothing to promote. Should `C1` differ, the change touched emission, which this move does not: stop and report the first differing byte |
| 2 | `N46`'s gate gains R9 and M7 below; its R1 counts ten sheets | none | the phase green |
| 3 | the element's ledger and status rows; the record row | none | `tools/test/run-tests.sh` green |

The one commit in step 1 is atomic because the suite reads red between its
parts. The comment edits in `lib/` change no byte and still ride the rebuild
(`working-discipline.md:67-70`).

**The gate.** No new script. Rows in `N46`'s phase:

| row | asserts | how |
|---|---|---|
| R1, amended | every `lib/ports/*.port` loads judged `port`, `ports/prim` among them, the count read off the tree | `N46`'s `.port` arm, positive |
| R9, new | `lib/prelude/prelude.chiral` holds zero `extern` and zero `porttype`, pinned | `N46`'s `.chiral` arm through the census root, on that file |
| R8, amended | the printed `.chiral` count falls by one file and 35 forms from step 0's reading | the census line |
| the fixpoint | `C1` equal to the tracked binary | the build rule |
| the suite | Phase 37 A2 admits `lib/ports/prim.port`; E189 G6 sees its splice arrive | `tools/test/run-tests.sh` |

| mutant | change | reddens |
|---|---|---|
| M7 | splice `(extern + (-> I64 I64 I64))` back into the prelude | R9 |

- **Size:** 10 files and about 200 lines changed, about 75 of them moved
  verbatim. `lib/ports/prim.port` about 75: a header of about 10, 38 forms,
  the E200 block of 22. `lib/prelude/prelude.chiral` minus 38 forms and 22
  comment lines, plus 1 import and a rewritten header of about 14. Six comment
  sites, one line each. Two gate repoints, about 4 lines. R9 and M7 in `N46`'s
  script, about 25. Basis: Reading 5's scratch move and Reading 6's sites.
- **Related:** [[decisions/decision-program-kinds]],
  [[arcs/parts/enforcement-N46]], [[arcs/parts/enforcement-N27]],
  [[banks/port]].

### NEEDS-AUTHOR

None.

### Needed and unrostered

| need | measured | owner |
|---|---|---|
| a per-module naming boundary | Reading 4: a module names anything declared earlier in the blob without importing it. `lib/ports/ports.chiral:26-27`, `records/lenses/limits.md` LIM-03 and `docs/arcs/tool-authority-arc.md:82-90`, G1, each state that a registry buys a naming boundary; it holds at closure grain only, and a sibling's names leak by blob order | a `revisit` of LIM-03, and of `tool-authority` G1 against Reading 4 |
| E198's structural root reads the extern list from `lib/prelude/prelude.chiral`, and its title counts 34 | `docs/elements/catalog.md:650`; 35 since E200 | a `revisit` of `enforcement/N20` (E198) against this row |
| `N20`'s `:97` and `N31`'s `:62` cite prelude lines that move | the roster cells at `docs/arcs/enforcement-arc.md` rows `N20`, `N31` | the arc's own sweep after step 1 |
| 167 line citations into the prelude across 55 files | `git grep 'prelude/prelude\.chiral:[0-9]'` over `docs/`, `records/`, the root spine | `tools/ledger-lint/ledger-lint.py`'s worklist, then `doc-audit` |
| the decision's five-kind table reads a port as *"crossings only, each effectful"* | `docs/decisions/decision-program-kinds.md:78`, against `:129-132` | a `doc-audit` of the decision |
| [[banks/port]] Shard 2 names nine registries and a port as effectful | `docs/banks/port.md:103-106`, `:122-123` | a `doc-audit` of [[banks/port]] after step 1 |
| two senses of *crossing*: every `extern` and `porttype` in the ruling, an effectful bind in E161 | Reading 1 | a `doc-audit` of [[vocabulary]] |
