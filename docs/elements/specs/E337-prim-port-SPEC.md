---
element: E337
slug: prim-port
title: **The prelude's primitives in a port**
design: arcs/parts/enforcement-N47.md
status: audited
updated: 2026-11-18
---

# E337 SPEC: **The prelude's primitives in a port**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/enforcement-N47.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Written against HEAD `53b70a8e`. The builds landing first (`E270`, `E266`, `E176`,
`E315` steps b to d, `E328`, `E283`, `E331`, `E332`, `E335`) read `design` in
`docs/elements/ledger.md` at that commit, so every line cited below in a file one of
them edits is re-taken by an order-conditional line in step 0.

## 1. Deliverable

- **After this runs:** `lib/ports/prim.port` holds the prelude's 35 `->` externs and
  the three `data` forms their signatures name, `Bool`, `Cover` and `Pix`, and no
  crossing; `lib/prelude/prelude.chiral` holds no `extern` and no `porttype` and
  imports the port as `(import "ports/prim" carry)`, so every importer of
  `prelude/prelude` keeps every name with no edit of its own; the compiler's emitted
  bytes do not move; the prelude's 35 entries leave `E335`'s residue file, and
  `E335`'s judge refuses a crossing added to the port (R10), the check `cat-fenced`
  stops making once the primitives leave the prelude's `(cat A)` extent.
- **Chosen shape:** the move as the tree settles it (design §4: key `ports/prim`, no
  coordinate on the port, reach through the prelude's import) and landing order L1
  (design §5, `enforcement-N47.md:291-299`): after `E335`'s `.port` arm and residue
  census, and after `E331`'s step 1a, since the shell provider drops a marked import
  until then (design §7 probe P2).
- **Non-goals:**
  - a coordinate on `ports/prim`: `records/author-calls.md:104` is `unreviewed`, and a
    `(cat A)` there reaches this element only through a `revisit` of `E335` (§5);
  - the bounds of `bget` and `bslice` (`enforcement/N20`, `enforcement/N19`) and the
    typeability axis, unchanged by the move (design §5 question 7);
  - the 324 doc lines in 139 files that cite a prelude line (design Reading 6), the
    banks and the vocabulary: doc passes, homed in §5;
  - writing R10 and M9 a second time: `E335` §3 step 6 is their one statement, and this
    element's step 2 runs it.

## 2. What the code forces

Measured at `53b70a8e`, `bin/chirality-bin` sha256 `e6a7a6cb`, 2,118,008 B. Probes are
this run's: a scratch `lib/` from `git archive HEAD` with the move applied
(`lib/ports/prim.port` holding `Bool`, the 35 externs in source order, the E200 block,
`Cover` and `Pix`; the prelude with `(import "ports/prim")` unmarked before its
`module` form, since the mark cannot resolve before `E331` step 1a), one
`bin/chirality-bin` compile each through `tools/contain/contain.sh -m 1024` under
`ulimit -s unlimited`.

- **Q1.** `prog/compiler.prog` resolves over the scratch tree to 67 extents against
  HEAD's 66, `(end-module "ports/prim")` at blob line 64 and `prelude/prelude`'s at 190:
  the port still opens the blob. `C1` was not built: the dispatch for this run allows
  no generations, so step 0 takes it.
- **Q2.** A root importing only `prelude/prelude` and calling `str-eq`, `<i`, `and`,
  `min` and `+` compiles and exits 42 (peak 15 MB). Design §7 P1 holds at HEAD.
- **Q3.** `tools/test/samples/e39/c01_effect.prog` resolved under HEAD's `lib/` and the
  scratch one: blob sha256 `78a20e76…` (the `corpus.tsv` pin) against `8ea42e77…`; the
  two ELFs are 70,008 B each with sha256 `1d94fb44…`, the pinned `elf-sha256`. The move
  changes every blob that holds the prelude and no emitted byte measured.
- **Q4**, the audit's, 2026-11-18 at `43a8a3cb` (no `lib/`, `prog/`, `tools/` or `bin/`
  commit since `53b70a8e`): what the move changes in the compiler's blob. `prog/compiler.prog`
  resolved by `chirality_blob_file` over HEAD's `lib/` and over a scratch `lib/` with the
  move applied (import unmarked, as in Q1) differs in three things only: the 38 forms and
  the E200 block now stand ahead of the prelude's own forms, so `Bool` precedes `Unit` and
  the 35 externs precede `Op`, `op-name`, `op-cmp?` and `str-eqf`; one
  `(end-module "ports/prim")` is added; one `(import "ports/prim")` is added. The sorted
  line multisets differ by those two lines and a blank, and from the prelude's
  `(end-module "prelude/prelude")` to EOF the two blobs `cmp` equal. So `C1` can differ only
  if emission reads declaration order inside the blob's first extents or the port's
  marker. A probe root over both trees, using `Unit`, `Pair`, `Maybe`, `List`, `Op`,
  `op-name`, `op-cmp?`, `str-eqf` passed as a value, `max`, `min` and `bover`, compiled by
  `bin/chirality-bin` (one call each, `contain.sh -m 1024`, peak 16 MB) to two ELFs of
  74,104 B, sha256 `5afc0046…` both, each exiting 15. On the base, `E335` adds the `port`
  kind to the marker and `E331` the `carry` item to the import; both are read at load and
  emit nothing, and step 0's `C1` is the measurement.

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `lib/prelude/prelude.chiral:18`, `:59-74`, `:78-79`, `:83-87`, `:91-92`, `:96-104`, `:106-130` | 38 forms and the E200 block move; the header (`:1-14`) is rewritten | as cited at HEAD. The header states 38 externs (`:10`), no imports and the blob's first position (`:12`); all three go false | agrees. `E176` adds a comment line above `:83` and lands first; the port takes it with `str-sub`, so step 1 moves forms by content as the base holds them |
| the stayers, `:17`, `:20-55`, `:82`, `:132-183` | `.chiral`-legal: `Unit`, `Pair`, `Maybe`, `List`, `Op`, `op-name`, `op-cmp?`, `str-eqf`, `s2i-fold`, `str->i64`, `not`, `and`, `or`, `if`, `max`, `min` | as listed; each names only stayers, the moved externs and `Bool` | agrees. Every one reaches the moved names through the import |
| the import's place, `lib/prelude/maybe.chiral:4`, `:9` | the import before the `module` form | `maybe.chiral` writes it so | agrees |
| `bin/chirality-resolve.sh:115-117`, `:137-140`; `lib/module/resolve.chiral:89-96` | the mark resolves after `E331` step 1a | the regex `'\(import "[^"]+"\)'` and `collect-imports`' one-item tail drop `(import "ports/prim" carry)` from the closure, so the prelude loads without its port (design §7 P2, `load: unknown name Bool`) | constrains: step 0 stops unless `E331` step 1a is on the base |
| `E331` step 1b's `(import "<owner>")` lines (`docs/elements/specs/E331-import-scope-SPEC.md:234-237`) | not named | the census writes the owner a reference resolves to. Landing between `E331`'s 1a and 1b, the owner of the 35 and `Bool` becomes `ports/prim`, and a line written for one of them would import the port where the module's other prelude names want `prelude/prelude` | constrains: the expected base holds `E331` built through its step 3, Phase 128 (step 4 is records), as the dispatch lists it. If only 1a stands, `E331`'s step 1b writes `prelude/prelude` for a name `ports/prim` owns, the carrying module. Stated to `E331` in §5 |
| `E331`'s Phase 128 row C (`E331-import-scope-SPEC.md:368`) | not named | reads each import's mark off the blob through `bo-carried`, nine marks at its writing | agrees: the prelude's mark is read off the blob as the nine are, and C stays at 0 `U`, 0 `A`, since every prelude name still has one owner and the prelude carries it. Step 0 confirms on the prototype |
| the names in `E335`'s gate (`docs/elements/specs/E335-raw-shape-SPEC.md:56`) | `raw-judge`, `N46`'s phase, `M7` | `E335` renamed its code under `records/author-calls.md:782`: `upper-judge`, `prog/gate-upper-shape.chiral`, `tools/test/upper-shape.sh`, the residue `tools/test/census/chiral-crossing.chiral`, census id `CR-chiral-crossing`, Phase 134 | constrains: this SPEC uses `E335`'s names. The design's M8 is `E335`'s M8 (`E335-raw-shape-SPEC.md:439`), run from `E335` step 5 with no dependency on this element |
| `E335`'s `.port` arm (`E335-raw-shape-SPEC.md:258-265`) | `ports/prim` passes it | the arm admits a head among `extern`, `porttype`, `import`, `data`, wants one `extern` or `porttype`, and keeps a `data` its externs' types name. `Bool` is named by `=i`, `<i`, `<=i`, `str-eq`; `Cover` and `Pix` by `bover`; comments are no forms | agrees |
| `E335`'s R1 (`E335-raw-shape-SPEC.md:345`) | amended to ten sheets | reads the `port`-marked extents of the compiler's blob against `git ls-files` of `lib/ports/*.port`; the compiler's blob holds `ports/prim` through the prelude (Q1) | agrees: ten with no edit |
| `E335`'s R8 and its residue (`E335-raw-shape-SPEC.md:327-333`, `:355`) | the prelude's 35 entries deleted in this element's commit | one `GjEntry` per site, owner `enforcement/N47` for the prelude's 35; R8 blocks on a stale entry. The census walks `.chiral`, `.prog` and `.manifest` files only, so the port's 35 are no R8 sites | constrains: step 1 deletes the 35 entries in its own commit, or R8 reads 35 stale entries |
| `E335`'s M12 (`E335-raw-shape-SPEC.md:442`) | not named | red set "R6o, and every admit row whose blob holds the prelude, pinned as measured". With the prelude clean, an admit row stays red under M12 only if its blob holds another residue site (`memory-discipline/M18`'s, `tool-authority/TA15`'s) | constrains: step 1 re-measures M12 and re-pins its red set in `upper-shape.sh` in the same commit. Expected: R6o, plus any row whose blob holds a residue site outside the prelude (R7, if its leg builds `prog/resolve.prog`, whose `module/resolve` holds externs, under the mutant); R1, R4a, R5, R6 and R11 leave, since the compiler's blob and `ports/ports`' closure hold no residue module but the prelude (the 66 extents resolved at `43a8a3cb` name none of `capability/secret`, `evidence/test-floor`, `memory/buf`, `memory/seal`, `module/resolve`, `protocol/term`, `runtime/proc`, `runtime/supervisor`) |
| `E335` §3 step 6, R10 and M9 (`E335-raw-shape-SPEC.md:366-383`) | this element's step 2 adds them | R10 reads the compiler blob's `ports/prim` extent through `bo-split` and fails when the extent is absent, so it cannot land before step 1; `E335` assigns the step to whichever run follows this element's step 1, one writer | constrains: the order is this element's step 1, then `E335` step 6 as this element's step 2, by the same run, before the promotion lock is released, so no build lands on a base where a crossing in the port loads unrefused |
| `cat-fenced`, `lib/module/loader.chiral:298-304`; `crossings-of`, `:223-232` | after the move nothing refuses a crossing added to the primitive set | the fence reads an extent's own binds; `ports/prim` declares no coordinate, so no sheet is built for it. Design §7 P4 measured a `=>` extern refused in HEAD's prelude and loading in the scratch port | agrees: R10 is the check |
| `tools/test/extern-honesty.sh:122-127`, Phase 37 A2 | the case pattern repointed | `case "$XF" in *lib/prelude/prelude.chiral*prog/prapanca/backend.chiral*)`; the per-file loop keys each file by path, so `ports/prim` gets its own `A2 lib/ports/prim.port loads` row | constrains: the pattern reads `*lib/ports/prim.port*prog/prapanca/backend.chiral*`, its `ok` text naming `ports/prim` |
| `tools/test/mul-widen.sh:285-286`, Phase 32 G6 | the splice moves to a line the prelude keeps | `mutlib` seds `lib/prelude/prelude.chiral` after the `mulhu` extern line and refuses an edit that changes nothing (`:151-152`); `blob_has` greps the resolved blob and loads nothing | constrains: the splice anchors on `str-eqf`'s one line, `s|^(def str-eqf (-> Str Str Bool) .*$|&\n…|`, so the witness `def` stays in a `.chiral` extent |
| `tools/test/op-agree.sh:44`, `:92-94`, `:115-117`, `:129-138`, Phase 79 | MU1 and MU5 edit `ports/prim.port` | `P=prelude/prelude.chiral`; MU1 deletes and MU5 retypes the `mulhu` extern there; **MU8 also edits it** (`:129-138`; `:132` splices `(extern bits …)` after `mulhu`), which the design's Reading 6 missed. `edit` refuses a needle that matches no line and `mutant` empties that row's source (`:51-59`, `:79-90`); the judge checks only that each source is non-empty and differs from its base (`prog/gate-op-agree.chiral:357-361`) | constrains: a second name, `X=ports/prim.port`. MU1 and MU5 edit `$X` and call `mutant MU1 "$X"`, `mutant MU5 "$X"`; MU8's extern edit targets `$X` and its call reads `mutant MU8 "$P" "$X" "$E" "$M"`. MU3, MU4, MU6, MU7 edit `Op` and `op-name`, which stay. The header (`:16`) names `ports/prim` |
| `tools/test/guard-audit.sh:76`, Phase 116 R27 | unchanged | hands the prelude to `prog/shape-census.prog` and wants exit 0 and a census line (design §7 P5) | agrees |
| `tools/test/pretty.sh:688-702`, `closure`, Phase 18 G13 | not named (the audit's grep for import readers) | a fourth import reader outside `E331` step 1a's three: `grep -oE '^\(import "[^"]+"\)'` (`:699`) drops `(import "ports/prim" carry)`, so `surface/pretty`'s walked closure omits `ports/prim`. G13 asserts only that `module/loader` is absent and prints the count | agrees: `ports/prim` imports nothing, so the verdict cannot move; the printed count reads one under the true closure. Residue (§5) |
| `tools/test/samples/e39/corpus.tsv`, Phase 58 (`tools/test/effect-row.sh:23-25`) | not named | pins `blob-sha256` for 38 roots and compares on every run; every root's blob holds the prelude, so every pin moves (Q3) | constrains: step 1 re-records it with `effect-row.sh --record` on the base binary; the diff touches the `blob-sha256` column alone, and an `elf-sha256` or `observation` cell that moves stops the run |
| compiler-source comments citing the prelude by line (`git grep -n 'prelude\.chiral:[0-9]'` over `lib`, `prog`, `tools`) | four in `lib/`, three fixtures (design Reading 6) | `lib/ports/process.port:29` (the header's `:10`, which goes); `lib/lowering/tal/bytes.chiral:637-638` (the path, no line); `lib/text/matcher.chiral:90` (`:82`, aimed at `str-find-from`); `lib/crypto/chacha.chiral:26` (`:70`, `shr`); `tools/test/samples/e173_matcher.prog:105` (`:150`, `str->i64`); `prog/samples/e106_reject_list_cap.chiral:4` (`:19`, `List`, off its target already); `tools/test/samples/e273_i64str_parse_wrap.prog:5` (`:139-147`, `s2i-fold`) | agrees. The four `lib/` sites and `chacha`'s point into the port; the three fixtures point at stayers whose lines move. Three scriba headers (`prog/scriba/command-loop.chiral:6`, `keymap.chiral:5`, `render-str.chiral:11`) name `prelude.chiral` as a dependency with no line; the prelude still supplies those names through its mark, so they stay |
| SPECs that edit the moved externs at prelude lines | `E176`, `E302`, `E245` (design §6 *Related*) | `E176` lands first (its comment above `:83`, `docs/elements/specs/E176-str-sub-bounds-SPEC.md:76`). `E302` retypes `str-find-from` at `:85` (`E302-splitting-string-costs-length-byte-SPEC.md:268`); `E245` renames the six bitwise externs (`E245-spelled-width-family-bits-n-SPEC.md:57`); both `audited`, neither in this element's predecessor list | constrains: order-conditional lines in step 0. Whichever lands second re-takes the other's sites: built first, `E302` and `E245` hand the port their edited forms; built after, they edit `lib/ports/prim.port` |
| `E262`'s leaf (`docs/elements/specs/E262-one-table-every-compiler-known-SPEC.md:59-60`, `:79`) | rows take texts from their declaring module | the leaf imports `prelude/prelude` alone and pins `Bool`, `Cover`, `Pix` by text (with `Unit`, the four prelude types among its 22, `docs/arcs/parts/enforcement-N70.md:95-96`), and step 1 takes the operators' and byte names' texts from the prelude (`E262-one-table-every-compiler-known-SPEC.md:153-156`); the texts move verbatim, and under `E331` the leaf sees them through the prelude's mark | agrees. If `E262` is built, step 0 greps its judge for a read of `lib/prelude/prelude.chiral` by path, and step 1 repoints any it finds |
| `E333`'s step 0 (`docs/elements/specs/E333-fold-rules-SPEC.md:188-192`) | not named | already states the owner move and confirms with one compile | agrees |
| the phase number | rows in `N46`'s phase, no new script (design §6 *The gate*) | `run_phase` lines reach 122 at HEAD; SPECs claim 128 to 135 (`E331`, `E334`, `E332`, `E336`, `E199`, `E333`, `E335`, `E338`). Every check this element owes is a row of a phase that exists or is specced: R1, R8, R10, M9 and M12 in Phase 134; A2 in 37; G6 in 32; MU1, MU5, MU8 in 79; the corpus in 58; R27 in 116 | constrains: no new phase. A phase of its own would assert R8's and R10's verdicts a second time, the duplicate the design's L1 call refuses (`enforcement-N47.md:291-294`) |

- **Constraints carried into §3:** `E331` step 1a on the base, and `E331` built
  expected; `E335` through step 5 on the base; forms moved by content; the 35 residue
  entries and M12's re-pin in step 1's commit; R10 and M9 as step 2, before the lock
  releases; A2's pattern; G6 anchored on `str-eqf`; MU8 the third `op-agree` mutant;
  `corpus.tsv` re-recorded on `blob-sha256` alone; seven comment sites; no new phase.
- **Refusals:** none. MU8 and the corpus are sites the design did not list; neither
  touches its shape or call.

### Prior art

FD-151 (`records/findings.md:5026`) pins GHC's `GHC.Prim`, primitives declared without
definitions in one module that programs reach by import, the shape `ports/prim` takes
(design §7). FD-162's `ENTH2010` pins Haskell 2010's `module M` export entry, which
passes an imported module's names on (`ENTH2010:594-596`), the job the `carry` mark does
here; `E331` §2 *Prior art* re-read it. FD-152's row 7 (`records/findings.md:5059`)
pins GHC issue 21705, *"Safe Haskell package trusting doesn't care about module
reexports"* (`GHCI21705:1`): Safe Haskell decides trust at a re-exported module's origin,
never at the module re-exporting it. R10 takes the same side: it judges `ports/prim`'s own
extent, since the prelude's mark passes the names on and no check at the carrier would
see them. OCaml's `Stdlib`, which re-exports its `external` declarations, has no row:
grep over `records/findings.md` for `Stdlib` finds none at `43a8a3cb`, and `re-export`
finds only FD-152's row. Owed research, as the design returned it; it moves no shape the
tree settles.

## 3. Change plan (ordered, commit-sized)

Four steps, 0 to 3. Step 1 changes the compiler's blob and expects `C1` byte-identical
to the tracked binary, promoting nothing; no other step touches the compiler's closure.
One writer per file, every commit pathspecced, the build in a worktree of HEAD outside
the shared tree (`/workspace/wt-294b32ac/e337s` or the implementer's own), one
lib-touching build in flight at a time, everything under `(ulimit -s unlimited; …)` and
`tools/contain/contain.sh`.

### Step 0: preconditions, the re-takes and the prototype, no commit

- **The base.** HEAD in a worktree, the promotion lock taken as `E315` §3 step 0 states
  it (`docs/elements/specs/E315-def-refused-unlowerable-SPEC.md:96-97`) and held through
  step 2. The base is its own fixpoint: the compiler blob resolved, non-empty, compiled
  by `bin/chirality-bin` to `C1`, `C1` non-empty and `cmp` equal to `bin/chirality-bin`.
- **Stop lines.** Stop unless all three hold:
  - `E331` step 1a is built: a scratch root whose one import is marked resolves to a
    blob holding that module's extent under `chirality_blob_file` and
    `prog/resolve.prog`, byte-identical.
  - `E335` is built through step 5: `run-tests.sh` dispatches Phase 134 green,
    `tools/test/census/chiral-crossing.chiral` lists the prelude's 35 sites with owner
    `enforcement/N47`, and `ports/*` extents carry the `port` kind.
  - `records/author-calls.md:104` still `unreviewed`. Ruled (a), stop: the port gains a
    coordinate and `E335`'s SPEC and this one take a `revisit` first.
- **Order-conditional lines**, each checked on the base:
  - **`E331` built through step 3** (expected; step 4 is records): Phase 128 green; its
    C row reads marks off blobs. **Only 1a, 1b or 2:** the prelude's mark loads on the
    compiler that ignores an import's shape (`E331-import-scope-SPEC.md:227`), or on
    step 2's rule; `E331`'s later steps meet `ports/prim` as the owner of 38 names (§5).
    Step 1b's import lines go after each file's last import
    (`E331-import-scope-SPEC.md:234-237`), so every
    comment site and gate line §2 cites in a file it touched is re-read.
  - **`E335` step 6**: expected unwritten, since it waits on this element's step 1. If
    `prog/gate-upper-shape.chiral` already holds R10, step 2 is empty and R10 must read
    green after step 1.
  - **`E176`**: its comment line above `str-sub` re-read; it moves with `str-sub` into
    the port. Its re-lining of the prelude's residue entries is moot, since step 1
    deletes them. It also edits `lib/lowering/tal/bytes.chiral`'s `nb-bslice-t`
    (`E176-str-sub-bounds-SPEC.md:326`), which moves the `:637-638` comment, and
    `extern-honesty.sh:226` (M2), outside A2's `:122-127`; both re-read.
  - **`E302`, `E245`**: if built, the port takes `str-find-from` at its refined type and
    the six bitwise externs under their new names, and `op-agree.sh`'s and
    `mul-widen.sh`'s needles are re-read against those texts; if unbuilt, their SPECs'
    prelude lines name `lib/ports/prim.port` when they land (§5).
  - **`E262`**: if built, its judge is grepped for `prelude/prelude.chiral` or
    `prelude.chiral`; each hit repointed in step 1.
  - **`E330`**: if built, `bytes.chiral` sits at `lib/lowering/lower/` and step 1's
    comment edit follows it.
  - **`E270`, `E266`, `E283`, `E315`, `E328`, `E332`**: no file this element edits but
    `corpus.tsv`. `E266`, `E315` and `E328` name its re-record; `E270`, `E283` and `E332`
    do not, and one that moves an ELF re-records it under Phase 58 as it lands. Phase 58
    green on the base, so step 1's `blob-sha256` diff is this element's alone.
  - **`memory-discipline/M18`**: built or not, its entries stay in the residue file as
    `E335` left them; M12's re-pin reads them.
  - Every §2 line re-read; a moved line re-cited in the step that edits it.
- **The prototype.** Step 1 applied in the worktree with the mark written. Over it, one
  compile at a time: the compiler blob resolved, `ports/prim` opening it; `C1` from
  `bin/chirality-bin`, non-empty, `cmp`ed with `bin/chirality-bin`; Q2's root, Q4's probe
  root, and the 38 corpus roots, each compiling root's ELF sha256 against its
  `elf-sha256` pin and each refused root's text against its `observation`; the full suite on the
  base binary over the prototype tree, expected red only on the rows step 1 repoints;
  `E335`'s M12 re-measured. A row off its prediction stops the run, reported by row.
- **Size:** 0 lines.

### Step 1: the move, one commit

The suite reads red between any two of its parts (design §6), so it is one commit.

- **Target, compiler closure:**
  - `lib/ports/prim.port`, new: a header of about 10 lines naming
    `docs/decisions/decision-program-kinds.md:129-132`, this element, that every extern
    here is `->` so the port holds no crossing, and R10 as the check; then `Bool`, the 35
    externs in source order with their trailing comments and section rules, the E200
    block, `Cover`, `Pix`, `bover`. No `import`, no `module` form.
  - `lib/prelude/prelude.chiral`: the 38 forms and the E200 block out;
    `(import "ports/prim" carry)` before `(module prelude/prelude (cat A) (alt upper))`;
    the header rewritten: the externs live in `ports/prim`, the prelude binds none, its
    `crossings` empty by derivation as before, `ports/prim` opens the blob, and the
    `carry` mark is why every importer keeps the names. The `str->i64` comment block
    (`:88-90`) and `str-eqf` (`:80-82`) stay.
  - `lib/ports/process.port:28-30`: the invariant cited to `lib/ports/prim.port`'s header
    line.
  - `lib/lowering/tal/bytes.chiral:637-638`: `lib/ports/prim.port`.
  - `lib/text/matcher.chiral:90`, `lib/crypto/chacha.chiral:26`: `ports/prim.port:<n>`,
    `<n>` the line of `str-find-from` and of `shr` in the new file.
- **Target, outside the closure:**
  - `tools/test/extern-honesty.sh:125-127`: §2's pattern, and the `ok` and `bad` texts
    naming `ports/prim` where they name the prelude.
  - `tools/test/mul-widen.sh:285-286`: §2's splice on `str-eqf`; the comment above names
    the move.
  - `tools/test/op-agree.sh`: `X=ports/prim.port` beside `:44`; MU1, MU5 and MU8's extern
    edit on `$X`; their `mutant` calls as §2 states; `:16` names `ports/prim`.
  - `tools/test/census/chiral-crossing.chiral`: the 35 `lib/prelude/prelude.chiral`
    entries deleted, nothing else.
  - `tools/test/upper-shape.sh`: M12's red set re-pinned as step 0 measured, its comment
    naming this element.
  - `tools/test/samples/e39/corpus.tsv`: re-recorded by `tools/test/effect-row.sh
    --record`; `blob-sha256` alone moves. If `C1` differed and a generation is promoted
    (build rule below), the record is taken on that generation: an `observation` cell
    that moves still stops the run, and each moved `elf-sha256` cell is named in the
    commit beside the first differing byte.
  - fixture comments, each the stayer's new line: `tools/test/samples/e173_matcher.prog:105`
    (`str->i64`), `prog/samples/e106_reject_list_cap.chiral:4` (`List`),
    `tools/test/samples/e273_i64str_parse_wrap.prog:5` (`s2i-fold`).
  - any `E262` judge site step 0 found.
- **Build rule:** the compiler's blob changes. `C1` built by `bin/chirality-bin` from the
  new blob, non-empty before the `cmp`: **byte-identical to `bin/chirality-bin`
  expected** (design Reading 5 at `b7f6efd`; Q3's ELF at `53b70a8e`), and nothing to
  promote. If it differs, extent order moved emission: `C2` from `C1`, then `C3`, `C4`,
  each non-empty before its `cmp`, a stop at `C4`, the suite on the first agreeing
  generation, that generation promoted, and the first differing byte reported in the
  commit.
- **Check:** the suite green against step 0's baseline row for row, with Phase 37's A2
  holding `lib/ports/prim.port`, Phase 32's G6 seeing its splice arrive, Phase 79's eight
  mutants each applied, Phase 58 on the re-recorded corpus, Phase 134's R1 reading ten
  `port` extents and R8 no finding, Phase 128 green.
- **Size:** M. 15 files, 16 with an `E262` judge site: the port about 75 lines, 60 of
  them moved; the prelude minus 38 forms and 25 comment lines, plus 1 import and a
  header of about 14; four `lib/` comments and three fixture comments, one line each;
  four gate scripts (`extern-honesty.sh`, `mul-widen.sh`, `op-agree.sh`,
  `upper-shape.sh`) about 12 lines; 35 residue entries out; 38 corpus cells.

### Step 2: R10 and M9, `E335` §3 step 6

- **Target:** `prog/gate-upper-shape.chiral` and `tools/test/upper-shape.sh`, exactly as
  `E335-raw-shape-SPEC.md:376-382` states: R10 walks the compiler blob's `ports/prim`
  extent, every `extern`'s type read as `ty-crosses` reads it
  (`lib/typing/kernel.chiral:331-336`: a `=>` arrow, or an arrow whose row is written,
  anywhere along the arrow chain) and any `porttype`, and finds none, the extent's
  absence failing the row; M9 splices `(extern zz-cross (=> I64 I64))` into a scratch
  `lib/ports/prim.port`. `E335`'s SPEC holds the statement; this step is its one writer.
- **When:** directly after step 1, by the same run, before the promotion lock releases.
- **Build rule:** the judge is outside the compiler's closure; the blob `cmp`; nothing
  promoted.
- **Check:** Phase 134 green with M9 red on R10 alone.
- **Size:** S. About 35 lines.

### Step 3: records

- **Target:** `docs/elements/ledger.md` E337 to `built`, its check naming Phases 134, 37,
  32, 79 and 58; `docs/definitions/status-ledger.md` the move's rung, R10 ENFORCED on
  M9; the roster row `enforcement/N47` (`docs/arcs/enforcement-arc.md:601`) to `built`
  with the date and the `C1` measurement; `E335`'s roster row `N46` (`:600`) noting the
  residue down by 35; one row appended at the end of `records/enforcement-arc.md`
  carrying Q1 to Q4, step 0's `C1` and MU8, the site the design missed.
- **Size:** S.

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]]: build-new, test, promote, generations from the same blob
> until two consecutive agree, a non-empty check before every `cmp`, a stop at `C4`. A
> comment-only edit counts.

## 4. Conformance gate

- **Baseline:** on step 0's base, `lib/ports/prim.port` is absent; Phase 134's residue
  lists the prelude's 35 sites and R1 reads nine `port` extents; Phase 37's A2 names
  `lib/prelude/prelude.chiral`; a `=>` extern appended to the prelude is refused at load
  by `cat-fenced` (design §7 P4), and appended to a scratch port it loads.
- **Expected:** the compiler's `C1` byte-identical to the tracked binary; Phase 134 green
  with R1 at ten, R8 clean on a residue without the prelude, R10 green, M8 red on R8
  (an extern back in the prelude is an unlisted site), M9 red on R10, M12 on its re-pinned
  set; Phases 32, 37, 58, 79, 116 and 128 green.
- **Named phase:** Phase 134, `tools/test/upper-shape.sh`, judge
  `prog/gate-upper-shape.chiral` (`E335`'s), with the repointed rows of Phases 32, 37, 58
  and 79. No new phase (§2).
- **Mutants**, each run:

| mutant | change | reddens |
|---|---|---|
| M8 (`E335`'s) | `(extern zz-plus (-> I64 I64 I64))` appended to a scratch copy of the prelude | R8, one unlisted site |
| M9 (`E335` step 6) | `(extern zz-cross (=> I64 I64))` spliced into a scratch `lib/ports/prim.port`, and the compiler blob R10 reads resolved over that scratch `lib/`, so the row reads the spliced extent | R10 |
| step 1's gate repoints | each existing mutant whose needle moved (G6, MU1, MU5, MU8) applied to its new file | its own row, as before the move; a refused needle reds its row by the scripts' own guard |

- **Done when:** `tools/test/run-tests.sh` prints Phase 134 green with M8 and M9 red on
  their rows, Phases 32, 37, 58, 79, 116 and 128 green, `lib/prelude/prelude.chiral`
  holds no `extern` and no `porttype`, and `C1` from the new blob `cmp`s equal to the
  tracked binary or a promoted generation stands with its fixpoint recorded.

## 5. Residue and links

- **Deliberately unbuilt:**
  - a load-time refusal of a crossing in `ports/prim`: a `(cat A)` coordinate on the port
    would let `cat-fenced` carry R10's job, and waits on `records/author-calls.md:104`
    through a `revisit` of `E335` and this element (design §4);
  - the doc lines citing prelude lines, 324 in 139 files: `tools/ledger-lint/ledger-lint.py`'s
    worklist, then `doc-audit` (design §6 *Needed and unrostered*);
  - [[banks/port]] Shard 2's "nine registries" (`docs/banks/port.md:122-123`) and the
    façade's "nine registries" comments (`lib/ports/ports.chiral:10-29`, `:46`, `:60`),
    which stay true of the crossing registries: a `doc-audit` of the bank after step 1;
  - `tools/test/pretty.sh`'s `closure` (`:699`), an import reader that drops a marked
    import: its G13 count omits `ports/prim`, and its verdict, an absence, cannot move
    (§2). Stated to `E331` below, whose mark it first meets;
  - the two senses of *crossing*: a `doc-audit` of [[vocabulary]];
  - E198's title and root reading the extern list from the prelude
    (`docs/elements/catalog.md:650`): a `revisit` of `enforcement/N20`;
  - the roster cells `N20` and `N31` citing prelude lines: the arc's sweep after step 1;
  - the word "raw" in the design: `E330`'s sweep (`records/author-calls.md:782`);
  - OCaml's `Stdlib` re-export: owed research (§2 *Prior art*).
- **Stated to other SPECs**, none edited here:
  - `E331`: landing between its 1a and 1b, its census meets `ports/prim` as the owner of
    the 35 externs and `Bool`, `Cover`, `Pix`, and an import line it writes for one of
    those names wants `prelude/prelude`, the carrying module;
  - `E302`, `E245`: unbuilt when this lands, their prelude lines for `str-find-from` and
    the six bitwise externs read `lib/ports/prim.port`;
  - `E335`: step 6 is this element's step 2, and step 1 re-pins its M12; R1 and M8 need no
    edit;
  - `E262`: unbuilt when this lands, its step 1 takes the operators', byte names' and
    `Bool`, `Cover`, `Pix` texts from `lib/ports/prim.port`, their declaring module;
  - `E331`'s step 1a, three readers: `tools/test/pretty.sh:699` is a fourth that drops a
    marked import, harmless to G13's verdict under the nine marks and this one.
- **Follow-on:** `E335`'s turn-on (its step 8), its residue now without the prelude;
  `enforcement/N19`, `N20` on the moved `bslice` and `bget`.
- **Related:** [[arcs/parts/enforcement-N47]], [[arcs/parts/enforcement-N46]],
  [[arcs/parts/enforcement-N53]], [[decisions/decision-program-kinds]],
  [[decisions/decision-census-gates]], [[working-discipline]], `E331`, `E335`, `E176`,
  `E262`, `E302`, `E245`, `E333`, `records/author-calls.md:104`, `:613`, `:732`, `:782`,
  [[records/findings]] FD-151, FD-152, FD-162.
