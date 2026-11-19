---
element: E335
slug: raw-shape
title: **The raw layer's content rule, refused at load**
design: arcs/parts/enforcement-N46.md
status: audited
updated: 2026-11-18
---

# E335 SPEC: **The raw layer's content rule, refused at load**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/enforcement-N46.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Written against HEAD `748dd034`. The builds the design names as landing first
(`E270`, `E266`, `E176`, `E315` steps b to d, `E328`, `E283`, `E331`, `E332`) are
`design` in `docs/elements/ledger.md` at that commit, so every line this SPEC cites
in a file one of them edits is re-taken in step 0 by an order-conditional line.

## 1. Deliverable

- **After this runs:** each provider writes the extension it resolved into the
  module's `end-module` marker, and both loader entries judge every extent of the
  read blob before any form installs. A `.port` holds at least one `extern` or
  `porttype`, may hold `import` and a `data` its crossings name or such a `data`'s
  fields name, and holds nothing else; a refusal is an `r-judged` value naming the
  rule. A `.chiral`, a `.manifest` and the unmarked root hold no `extern` and no
  `porttype`: that arm is built, exported to the views, and off in the loader while
  every site it would refuse is listed in a residue census; it turns on, and the
  element reads `built`, when the residue is empty.
- **Chosen shape:** Shape A with K1 and V1 (design §5, `enforcement-N46.md:276-281`):
  a pass over the read forms before step 1 of `load-source` and
  `load-source-batched`; the kind carried as the marker's second item; four nullary
  `Judg` arms under `r-judged` and one `Subject` arm. The data clause is the
  transitive reading, ruled 2026-10-03 (`records/author-calls.md:613`), with the four
  unnamed `data` forms moved out as the first landing step. The `.chiral` count is a
  residue census under [[decisions/decision-census-gates]] (`:32-51`), read by a
  native judge on E208's floor (`records/author-calls.md:545`, `:546`, `:698`).
- **Non-goals:** the views' own call sites (`surface-syntax/SY3`, `SY4`,
  `file-types/K4`, `K5`, `K6`, design §5 question 7); moving any residue site
  (`enforcement/N47` is `E337`, `tool-authority/TA15`, `memory-discipline/M18`);
  `cat-fenced`'s text verdict; a coordinate on the port tier
  (`records/author-calls.md:104`, open); the whole-blob provider differential over
  the tree. §5 homes each.

## 2. What the code forces

Measured at `748dd034`. Probes P3 and P5 are this run's, one `bin/chirality-bin`
compile each under `tools/contain/contain.sh -m 3072`, `ulimit -s unlimited`; P1 and
P2 are the design audit's (`enforcement-N46.md:445-455`) and still hold (no code
moved under them).

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| the names, against `records/author-calls.md:782` (ruled 2026-11-18) | `RawKind`, `raw-judge`, `jg-raw-crossing`, `lib/module/raw-shape.chiral`, `prog/gate-raw-shape.chiral`, `tools/test/raw-shape.sh`, `tools/test/census/raw-chiral.chiral` | the ruling names the levels upper, lower and raw, and resolves *"Raw is the hardware level only"*; the older use of "raw" for plain `.chiral` is reworded in live documents as "chirality upper" (the level) or "the s-expression surface" (the notation). `raw` now names `chirality-machine/CM24`'s level. None of the new names exists in `lib/`, `prog/`, `tools/` or `bin/` (grep at `748dd034`) | **constrains**: the new code takes names off the level it judges, chirality upper: `FileKind` (`fk-port`, `fk-chiral`, `fk-manifest`), `upper-judge`, `jg-chiral-crossing`, `lib/module/upper-shape.chiral`, `prog/gate-upper-shape.chiral`, `tools/test/upper-shape.sh`, `tools/test/census/chiral-crossing.chiral`, census id `CR-chiral-crossing`. The element's slug `raw-shape` and this file's name stay as ids; step 7 rewrites the ledger's modules cell. The title, copied from the catalog row, still reads "the raw layer" in the older sense; its rewording is `E330`'s sweep of live documents, which `:782` names. The spelling is derived from the ruling and stays open to the author's veto as `:782`'s own spelling is. All free (grep at `748dd034`) |
| `bin/chirality-resolve.sh:234`, `:255-258`, the emit loop | the kind from the path the provider holds | `seen[$key]` holds the resolved path (`:234`); the loop prints `(end-module "%s")` from the key alone (`:257`). `CHIRALITY_EXTS` is `.chiral .port .manifest` (`:65`), so `${seen[$k]##*.}` is the kind symbol itself | agrees: one `printf` argument |
| `lib/module/resolve.chiral:117-118`, `:352-361`, `concat-mods` | the kind from `Mod`'s path | `(mod name path src)`, `path` the key plus its extension (`:115-116`); `concat-mods` matches `(mod name _ src)` and drops it (`:357`) | agrees: a helper `mod-kind` over the path's suffix. The file is outside the compiler's closure (its importers are `lib/evidence/test-floor.chiral` and `prog/resolve.prog`) |
| the shipped binary against a two-argument marker | refused as `k-extent-shape` | P2: refused at exit 1 with `load: (end-module "<module>")` | constrains: three ordered steps. The compiler accepts an optional kind and promotes (step 2); the providers write it (step 3); the compiler requires it and judges (step 4). K1's own *"Forbids: a module reaching the loader with its kind unstated"* (`enforcement-N46.md:242`) is what makes the kind mandatory in step 4 |
| `lib/surface/parse.chiral:1342-1361`, `handle-end-module` | one argument; the kind added | three arms on a one-item rest; any other shape is `k-extent-shape` (`:1360-1361`), whose text is `(end-module "<module>")` (`:1218`). No test pins that text (grep over `tools/`, `prog/`, `lib/`) | agrees. The marker's shape stays this function's one check: the judging pass reads a missing or unknown kind as no kind and leaves the extent to this refusal, so a malformed marker fails the load as it does today and the pass builds no `r-relayed` site (`tools/test/diag.sh:211-213` pins 10) |
| `parse.chiral:1546-1581` `load-source`; `lib/module/load-batch.chiral:96-124` `load-source-batched` | the pass runs after the read and before step 1 in both | both read, then `install-porttypes` (`:1552`, `load-batch.chiral:103`), whose result is a `StepR` carrying `Str` (`parse.chiral:502`). `compile-front` runs the batched entry (`compile-front.chiral:519`); `load-source`'s one caller is `tools/test/samples/e39/holds.prog:65` | constrains: the pass returns `(Maybe Reason)` and the entry answers `(ld-err r)` straight, outside `StepR`, so the verdict stays a value (goal condition 2). Run inside `install-porttypes` it would cross `step-err (msg Str)` and become text. R11 gates the unbatched entry, since the shipping path reaches only the other |
| `E331`'s `scope-plan` (`docs/elements/specs/E331-import-scope-SPEC.md:294-297`, step 2) | this element's pass is that plan with each extent's kind added (design §3 item 3) | unbuilt at `748dd034`. E331's SPEC runs the plan at the start of `install-porttypes`, inside its `StepR`, and fixes no record type. The plan is the one reader of import forms and refuses a malformed one as `(k-import-shape)`, which rides `rl-step` inside that `StepR` and so adds no `r-relayed` line (`E331-import-scope-SPEC.md:62`) | constrains: step 4 computes the plan once in each entry, before the judge, and hands it to `install-porttypes`; the plan's extent gains `kind` and its forms in blob order. A malformed import stays a fault the plan records: the judge answers `none` on a faulted plan and `install-porttypes` refuses it inside its `StepR` as `E331` built it, the way a malformed marker is left to `handle-end-module`, so G4 stays at 10. Step 0 reads the built plan; if `E331` has not landed, step 4 writes the extent walk (key, kind, forms) under the name `scope-plan` and `E331` rebases on it (design §6 *Related*) |
| `lib/typing/diag.chiral:101-122`, `Judg` | four arms added | 51 arms (`tools/test/arity.sh:552` pins 51). Phase 24's M7 patches the last line `(jg-not-positive) (jg-linear-field-decl) (jg-field-nontype))` by needle (`arity.sh:570-571`) | constrains: the four arms go on a line of their own after `(jg-extern-pure-crossing)` (`:117`), leaving M7's needle whole; `arity.sh:552` and `:575` move by four plus whatever lands before |
| `diag.chiral:80-94`, `Subject`, and its seven tables | `subj-module` added | fourteen arms; cased in `dg-subject-name` (`:176`), `dg-subject-tag` (`:195`), `dg-redeclared-msg` (`:366`), `dg-usage-msg` (`:389`), `dg-linear-msg` (`:410`), `dg-unbound-msg` (`:443`), `dg-arity-noun` (`:525`). Phase 24 reads every arm: `G3_WANT` (`arity.sh:265`), M10's loop (`:500-502`, count `:519`), the fixture `tools/test/samples/e182_arity.prog:72`. `E269` took the same path at `00c32fdd` | constrains: one row in each table, and Phase 24's three sites gain the arm in the same commit |
| `dg-judg-msg`, `diag.chiral:465-519`; `dg-doc`'s `r-judged` arm, `:740-750` | four renderings | `dg-doc` renders any `Judg` through `dg-judg-msg` and the subject's tag and name | agrees: four rows in `dg-judg-msg`; `dg-doc` unchanged |
| `lib/ports/tty.port:13-23`, `lib/ports/pty.port:19-21` (the four `data` forms, design §5 question 1) | moved as the first landing step | both files sit in the compiler's blob (`chirality_blob_file "lib:prog" prog/compiler.prog` holds 66 markers, `ports/pty` and `ports/tty` among them). P3: the compiler's blob with the four forms deleted, compiled by `bin/chirality-bin`, is byte-identical to `bin/chirality-bin` (2,118,008 bytes, peak 659 MB, 2 s) | agrees: the move is byte-neutral on the compiler and promotes nothing |
| the home of `Key`, `KeySeq`, `Keymap` | a module of its own, fixed from the 13 consumers | every consumer sits under `prog/scriba/`: `cmd-types`, `command-loop`, `dispatch`, `editor-state`, `flook`, `help`, `init-loader`, `key-parser`, `keymap`, `minipuffer`, `vim-mode` (`.chiral`), `scriba-main`, `scriba-test-b1` (`.prog`), by a word grep over the three type names and `keyseq`/`keymap` (grep at `748dd034`); `lib/` names them only in comments (`lib/ports/ports.chiral:21`) | constrains: `prog/scriba/key.chiral`, key `scriba/key`. Under `E331` a module sees a name only through its own imports, so each consumer that names a key type or constructor imports `scriba/key`; step 0's reference reader (E331's census, over `bo-refs`) gives the list, since the word grep also hits the module name `scriba/keymap` |
| `PtyAcqR`'s consumers | beside its producer, `lib/capability/session.chiral:31` | named in `session.chiral` and two samples, `prog/scriba/samples/t7_pty_cap.prog:25` and `t7-pty-cap-dead.chiral:7`, both importing `capability/session` | agrees |
| marker readers outside the loader | `tools/test/registration.sh:55`, `tools/test/shape-census.sh:187` widened; `bo-end-key` tolerant (design §4 K1 costs) | the two `sed` lines anchor `")$`; `bo-end-key` reads item 1 (`lib/evidence/blob-owner.chiral:118-122`). No other reader in `tools/`, `prog/`, `lib/`, `bin/`. Two fixtures hold the bytes `\n(end-module \"prelude\")\n` as a fixed expectation, `tools/test/samples/e170_fixed_digest.prog:63` and `tools/test/samples/e168_rank_floor.prog:70`, against the old-tree anchor `scaffold/tests/fixed/end-module-prelude.txt`, absent from this tree (`prog/gate-test-floor.chiral:283-284` knows e170 as exit 3). The key there has read `prelude/prelude` since keys became paths, so the bytes are already stale and the kind moves nothing they reach | agrees. The two fixtures stay as they are; they belong to the anchor's unrostered row (design §6 *Needed and unrostered*, the providers' differential) |
| pinned blob digests | not named | `tools/test/samples/e39/corpus.tsv` pins `blob-sha256` for 38 roots and Phase 58 compares it on every run (`tools/test/effect-row.sh:23-25`); every root's blob holds markers | constrains: step 3 re-records it with `effect-row.sh --record`; the `elf-sha256` and `observation` columns must not move |
| `E331`'s R7 (`docs/elements/specs/E331-import-scope-SPEC.md:364`; the dispatch prompt and the design cite `:350`, where it sat at the design audit) | whichever lands second re-expects it | expects both providers' blobs to hold `(end-module "mk/m")` | constrains: step 3, order-conditional |
| R8's census, against [[decisions/decision-census-gates]] `:33-34` | "every site in an extent read as `chiral`, over every tracked root" (design §6 R8) | the ruling keys a residue entry on its `file:line`. A blob extent carries its key and, after step 3, its kind, and no search root, so `tools/test/samples/x/m.chiral` and `lib/x/m.chiral` read alike off a blob | constrains: the census walks tracked files by extension: every `git ls-files '*.chiral' '*.prog' '*.manifest'`, each read with `surface/sexp`'s `read-all-forms`, a site per toplevel `extern` or `porttype`. That reads every extent any root can form and the orphan files besides. A `.port` is read only by the `.port` arm |
| the census's size | about 340 entries in one `.chiral` data module (design §6 *Size*) | 333 sites at `748dd034` by this run's head walk: 306 `extern` and 27 `porttype` in 116 tracked files; 12 tree modules hold 76 and 2, 104 fixtures (55 `.chiral`, 49 `.prog`) hold 230 and 25. P5: a 340-entry `GjEntry` list on `tools/test/census/gate-reach.chiral`'s pattern compiled and ran (exit 0, `length` 340, peak 80 MB). P6 (the SPEC audit's, at `a8e10a75`, the tree unmoved at these files since `748dd034`): a probe reading every path of `git ls-files '*.chiral' '*.prog' '*.manifest'` (953 files, 4.6 MB) on stdin with `gj-read-path` and `read-all-forms`, counting toplevel `extern` and `porttype` heads, printed `sites 333 files-with 116 unreadable 1` (the one `tools/test/samples/shape-census-unreadable.chiral`), compile peak 37 MB, run peak 117 MB under a 2048 MB cap | agrees. The reader's walk matches the head walk, and the one unreadable file opens step 5's skip list |
| the native resolver in R7 | both providers over one blob | `prog/resolve.prog` reads its roots and root key on stdin (`:16-17`); `gj-run`'s child inherits the judge's stdin already read to EOF (`lib/evidence/gate-judge.chiral:137-139`) | constrains: the front end runs both resolvers (the build half) and hands the judge both blob paths |
| design §6 M5, "the marker's kind ignored, every segment read as `chiral`, reddens R1" | R1 reddens | with the `.chiral` arm off, every extent read as `chiral` loads, so R1 stays green and the `.port` refusal rows load instead | constrains: M5's red set is R2, R3, R3m, R4 and R11 |
| the phase number, `tools/test/run-tests.sh` (the ruling, `records/author-calls.md:73`) | Phase 131 | at `a8e10a75` `run_phase` lines reach 122, and SPECs claim 128 (`E331`), 129 (`E334`), 130 (`E332`), 131 (`E336`, `docs/elements/specs/E336-secret-stays-registers-leaves-none-SPEC.md:615`, committed `b10a2ac7` after this SPEC's base), 132 (`E199`), 133 (`E333`) and 134 (`E338`, its uncommitted SPEC `docs/elements/specs/E338-socket-server-half-lowers-SPEC.md:67`, written beside this audit); 135 appears in no SPEC, design, `records/` file, `.planning/` file or `run-tests.sh`, the working tree's included (grep, SPEC audit). `E319`'s SPEC names Phase 131 only as `E336`'s (`docs/elements/specs/E319-checked-continuation-primitive-lower-level-SPEC.md:245`, `:343`) | constrains: Phase 134, re-taken at step 0 ⚑ *2026-11-18, later: `E338`'s audit (`6c8b9f4d`) moved it to 135 the same minute this SPEC's audit took 135; this SPEC takes 134, which `E338` left and no other artifact claims.* |

- **Constraints carried into §3:** the three-step marker order; the plan lifted into
  the entries and the pass outside `StepR`; the new names; the `Judg` line placement;
  Phase 24's moves; `corpus.tsv` re-recorded; the file-walk census; the front end
  running both resolvers; M5's red set; a faulted plan left to `install-porttypes`;
  Phase 134.
- **Refusals:** none.

### Prior art

FD-67 (`records/findings.md:2308`) pins the principle the pass rests on: recognize the
whole input before acting on it, which is why the judge runs before
`install-porttypes`. FD-103 (`:3779`) pins that no surveyed build system makes a test
program a file kind of its own, which leaves `.prog` reading as `chiral` here. No `FD`
row pins how a compiler holds a file kind's content to a rule keyed by its extension
(OCaml `.mli`, GHC `.hs-boot` and `.hsig`, Ada specifications). Queries run by grep
over `records/findings.md` headings and bodies: `mli`, `hs-boot`, `hsig`, `Ada`,
`package spec`, `interface file`, `signature file`, `file kind`, `extension`. The
hits are FD-103 and an unrelated `hs-boot` cell in FD-152's table (`:5058`). Owed
research, as the design audit returned it (`enforcement-N46.md:461-468`); it informs
the kind carrier and moves no shape the tree settles.

## 3. Change plan (ordered, commit-sized)

Nine steps, 0 to 8. Steps 2 and 4 promote; step 8 promotes later, at the turn-on.
Steps 1 and 3 change the compiler's blob and expect `C1` byte-identical to the
tracked binary. One writer per file, every commit pathspecced, each build in a
worktree of HEAD outside the shared tree (`/workspace/wt-294b32ac/e335s` or the
implementer's own), one lib-touching build in flight at a time, everything under
`(ulimit -s unlimited; …)` and `tools/contain/contain.sh`.

### Step 0: preconditions, the re-takes and the prototype, no commit

- **The base.** HEAD, in a worktree outside the shared tree, with no other
  lib-touching build in flight; take the promotion lock as `E315` §3 step 0 states it
  (`docs/elements/specs/E315-def-refused-unlowerable-SPEC.md:96-97`). `E331` may stand
  either side: the two promotions serialize and the one landing second rebases (design
  §6 *Related*), which the `E331` lines below carry. The base is its own fixpoint: the compiler blob
  resolved, non-empty, compiled by `bin/chirality-bin` to `C1`, `C1` non-empty and
  `cmp` equal to `bin/chirality-bin`.
- **Order-conditional lines**, each checked on the base:
  - **After `E331`**: where `scope-plan` runs (inside `install-porttypes` or in the
    entries), its record per extent, and how it reports `k-import-shape`, which step 4
    keeps a fault of the plan; `handle-end-module`'s arms as `E331` left them
    (the scope advances on the no-op and match arms); `blob-owner`'s `bo-carried` and
    `bo-owners-of`; `prog/gate-import-scope.chiral`'s R7 text and the extension of
    `samples/e331/mods/mk/m`; `E331`'s census row C and its skip list, which this
    element's fixtures join. **If `E331` is unbuilt:** step 4 writes the extent walk
    itself, as §2 states, and this SPEC's step 3 writes R7's expectation into nothing;
    `E331`'s step 3 then writes R7 expecting `(end-module "mk/m" <kind>)`.
  - **After `E328`**: `Judg` holds `jg-declare-undefined`, so `arity.sh`'s pins read 52
    and 53 before this element's four; `load-source`'s success arm and `rest-batched`'s
    `batch-done` arm carry `load-close-unit`, re-read before the pass is placed.
  - **After `E270`**: its one `Judg` arm, `jg-entry-type`, moves the same pins by one
    more. `bin/chirality check`'s appended `compile-main` (`bin/chirality:177-178`,
    which `E270` leaves as it is) is a `def` in the root extent, judged as `chiral`
    and refused nothing.
  - **After `E315` steps b to d**: `lib/capability/secret.chiral` re-read (`E315`'s
    step e rewords `:47-52`, below its last site at `:45`, so it moves no residue line
    whichever lands first); `lowering/root-lowers` and Phase 114's fixtures join the
    census.
  - **After `E176`**: `lib/evidence/gate-judge.chiral` and `lib/prelude/string.chiral`
    re-read before the judge imports them; its comment line above
    `lib/prelude/prelude.chiral:83` moves every prelude site from `:83` on by one, so
    the prelude's entries are taken after it. Landing after step 5, `E176` re-lines
    those entries in its own commit (§5).
  - **After `E283`**: no shared file. Its SPEC names `lib/runtime/proc.chiral` only as
    another session's working-tree edit (`docs/elements/specs/E283-closed-frame-SPEC.md:44-50`);
    the census takes `proc.chiral`'s two `extern` lines as the base holds them.
  - **`tools/test/samples/e39/corpus.tsv`**: `E176`, `E266`, `E315` and `E328` each
    re-record it as they land. Phase 58 green on the base, so step 3's `blob-sha256`
    diff is this element's alone.
  - **After `E266`, `E332`**: their fixtures join the census; `E332`'s Phase 130 and its
    `CR-peel` readings exist; neither shares a file with this element beyond
    `run-tests.sh`'s dispatch table and `records/census-readings.md`, each appended.
  - **`E337`** (`enforcement/N47`): expected unbuilt, since its call L1 lands it after
    this element's `.port` arm and census (`docs/arcs/parts/enforcement-N47.md:291`).
    If `lib/ports/prim.port` exists on the base, step 6 folds into step 5 and the
    prelude's 35 sites are absent from the residue.
  - **`memory-discipline/M18`**: expected open (`docs/arcs/memory-discipline-arc.md:241`).
    If built, the 24 known-key externs have left `lib/memory/buf.chiral` and
    `lib/memory/seal.chiral` and their entries are absent; otherwise step 5 lists them
    with M18 as owner.
  - **`records/author-calls.md:104`**: if ruled (a) before this build starts, stop: the
    `.port` arm gains a coordinate clause (§5) and the SPEC takes a `revisit` first.
  - Re-take Phase 134, or the next number free in `run-tests.sh`, `docs/`, `records/`
    and `.planning/`.
- **The census on the base**: the head walk over tracked `.chiral`, `.prog` and
  `.manifest` files, giving step 5's site list with each site's file, line, head and
  name. A total off §2's 333 by more than the tree's movement since `748dd034` is
  reported with the movers. Every tracked file the reader refuses is listed by name,
  for step 5's skip list.
- **The consumer census for step 1**: every module whose forms name `Key`, `KeySeq`,
  `Keymap` or one of their constructors, by `blob-owner`'s `bo-refs` over the scriba
  roots' blobs.
- **The prototype.** Steps 1 to 5 in the worktree, a candidate compiler per promoting
  step, one compile at a time. Over it: every fixture of step 5, each refusal text
  pinned from what it prints; the compiler's own blob loading under the judge with the
  `.chiral` arm off; R1's root; every gate script's quoted programs still loading. A
  row off its prediction stops the run, reported by row.
- **Size:** 0 lines.

### Step 1: the four unnamed `data` forms leave their ports

- **Target:**
  - `lib/ports/tty.port`: `Key`, `KeySeq`, `Keymap` (`:13-23`) out; the header's
    second paragraph (`:6-9`), which argues they belong there, replaced by one line
    naming `scriba/key` and `records/author-calls.md:613`.
  - `prog/scriba/key.chiral`, new: a header naming the ruling and this element,
    `(import "prelude/prelude")`, the three forms verbatim.
  - `lib/ports/pty.port`: `PtyAcqR` (`:19-21`) and its comment out.
  - `lib/capability/session.chiral`: `PtyAcqR` with its comment above `open-pty-cap`
    (`:31`); the import comment at `:25` drops it from the names `ports/ports`
    supplies. The header (`:10-13`) names `PtyAcqR` as the result and makes no
    claim on its home, so it stays.
  - every consumer step 0 listed: `(import "scriba/key")` beside its existing imports.
  - `lib/ports/ports.chiral:21`: the `ports/tty` line drops `Key/KeySeq/Keymap`.
- **Build rule:** the compiler's blob changes (`ports/tty`, `ports/pty`). `C1` built by
  `bin/chirality-bin` from the new blob, non-empty, `cmp`ed equal to
  `bin/chirality-bin`: identical expected (P3), nothing promoted. A difference is a
  defect against P3, reported and never absorbed.
- **Check:** `scriba-main.prog` and `scriba-test-b1.prog` build; the suite green
  against step 0's baseline.
- **Size:** S. About 14 files, 30 lines moved, 15 import lines.

### Step 2: the compiler reads an optional kind, promotes

- **Target:** `lib/surface/parse.chiral`:
  - `handle-end-module` (`:1342-1361`): a rest of two items, the string key and a
    symbol among `chiral`, `port`, `manifest`, takes the same three arms as one item;
    any other second item is `k-extent-shape`.
  - `k-msg`'s `k-extent-shape` (`:1218`): `(end-module "<module>" chiral|port|manifest)`.
  - the comment block above `handle-end-module` and `KErr`'s E161 lines (`:1201-1202`)
    name the optional kind and this element.
- **Build rule:** compiler source, no emission change. `C1` from `bin/chirality-bin`,
  then `C2` from `C1`, each non-empty before its `cmp`; first agreement `C1 == C2`
  expected; stop at `C4`. Promote the agreeing generation.
- **Gates before promote:** the full suite on `C2`, row for row against step 0. Every
  provider still writes one item, so nothing else moves.
- **Size:** S. About 12 lines.

### Step 3: both providers write the kind

- **Target:**
  - `bin/chirality-resolve.sh:255-258`: `printf '\n(end-module "%s" %s)\n' "$k" "${seen[$k]##*.}"`;
    the comment above (`:246-253`) names the kind and this element.
  - `lib/module/resolve.chiral`: `mod-kind (-> Str Str)`, the path's text after its
    last `.`; `concat-mods` (`:352-361`) writes `"\" "` and `mod-kind path` before
    `")\n"`; its comment (`:339-351`) names the kind. `bundle-src`'s root stays
    unmarked.
  - `tools/test/registration.sh:55` and `tools/test/shape-census.sh:187`: the pattern
    `^(end-module "\([^"]*\)"\( \(chiral\|port\|manifest\)\)\{0,1\})$`, key in group 1;
    `shape-census.sh:54`'s comment.
  - `tools/test/samples/e39/corpus.tsv`: re-recorded by `tools/test/effect-row.sh
    --record` with the promoted binary; the diff touches the `blob-sha256` column
    alone.
  - **If `E331` is built:** `prog/gate-import-scope.chiral`'s R7 expects
    `(end-module "mk/m" <kind>)`, `<kind>` the fixture's extension, its row comment
    naming this element.
- **Build rule:** `lib/module/resolve.chiral` is outside the compiler's closure; the
  compiler's blob changes in its markers alone. `C1` built by the step-2 binary from the
  new blob, non-empty, `cmp`ed equal to that binary: identical expected, since a marker
  installs and emits nothing. A difference is a defect against the design's emission
  claim (`enforcement-N46.md:389-390`), reported and never absorbed.
- **Check:** the suite green against step 0's baseline, Phase 58 on the re-recorded
  corpus and registration on the widened reader; a scratch root importing one `.port`,
  one `.chiral` and one `.manifest` gives byte-identical blobs under
  `chirality_blob` and `prog/resolve.prog`.
- **Size:** S. About 3 lines shell, 8 lines `.chiral`, two `sed` lines, 38 corpus
  cells.

### Step 4: the judgment, promotes

- **Target, compiler closure:**
  - `lib/module/upper-shape.chiral`, new, imports `prelude/prelude`, `prelude/list`,
    `surface/sexp`, `typing/diag`, and nothing from the loader:
    - `(data FileKind () (fk-port) (fk-chiral) (fk-manifest))`; `file-kind-of
      (-> Sexp (Maybe FileKind))`, a marker's second item.
    - `upper-judge (-> Str FileKind (List Sexp) (Maybe Reason))`, the function a view's
      parser calls: key, kind, an extent's toplevel forms (the marker excluded), the
      first refusal in this order.
      - `fk-port`, in form order: a head outside `extern`, `porttype`, `import`, `data`
        is `(r-judged <subj> (jg-port-foreign-form))`, `<subj>` `(subj-def n)` for a
        `def` or `declare` and `(subj-module key)` otherwise; then no `extern` and no
        `porttype` is `(r-judged (subj-module key) (jg-port-no-crossing))`; then a
        `data` outside the closure is `(r-judged (subj-data n) (jg-port-data-unnamed))`.
        The closure starts from the file's `data` names occurring as a symbol anywhere
        in an `extern`'s type, and adds a file `data` named in a field type of a member,
        to a fixpoint.
      - `fk-chiral`, `fk-manifest`: an `extern` is `(r-judged (subj-extern n)
        (jg-chiral-crossing))`, a `porttype` `(r-judged (subj-atom n)
        (jg-chiral-crossing))`.
    - `upper-chiral-arm-on Bool`, `false`, its comment naming the residue file and the
      turn-on (step 8).
    - `upper-judge-plan`: each extent of the plan with its kind; a `port` extent through
      `upper-judge`; a `chiral` or `manifest` extent through it only while
      `upper-chiral-arm-on`; an extent whose marker carries no kind skipped (the linear
      pass refuses its marker); the root tail read as `fk-chiral`. First refusal wins.
  - `lib/typing/diag.chiral`: one new line after `(jg-extern-pure-crossing)` (`:117`):
    `(jg-port-no-crossing) (jg-port-foreign-form) (jg-port-data-unnamed) (jg-chiral-crossing)`;
    `(subj-module (n Str))` as `Subject`'s last arm, its row in the seven tables (name
    `n`, tag `"module"`, `"redeclared"`, the usage, linear and unbound rows on
    `subj-default-arm`'s pattern, noun `"arguments"`); four rows in `dg-judg-msg`:
    - `jg-port-no-crossing`: `a .port declares at least one crossing, an extern or a porttype: <n>`
    - `jg-port-foreign-form`: `a .port holds only extern, porttype, import and the data its crossings name: <n>`
    - `jg-port-data-unnamed`: `a .port keeps only a data its crossings name, or such a data's fields name: <n>`
    - `jg-chiral-crossing`: `a crossing is declared only in a .port: <n>`
  - `lib/surface/parse.chiral`: `(import "module/upper-shape")`; the plan's extent
    record gains `kind (Maybe FileKind)` and its forms; the plan computed once in
    `load-source` right after `a-ok forms` and handed to `install-porttypes` (where
    `E331` computed it inside, that call moves out); `(case (upper-judge-plan plan)
    ((some r) (ld-err r)) (none <step 1 as today>))`. A plan carrying `E331`'s
    malformed-import fault judges `none`, and `install-porttypes` refuses it inside its
    `StepR` as `k-import-shape`, as `E331` built it, so no `r-relayed` line is added; `handle-end-module` refuses a
    one-item rest as `k-extent-shape`, the kind now required.
  - `lib/module/load-batch.chiral`: `load-source-batched` (`:96-124`) the same, before
    its phase 1, the plan handed to its `install-porttypes` call (`:103`);
    `rest-forms-capped` untouched.
- **Target, outside the closure, same commit:**
  - `tools/test/arity.sh`: `G3_WANT` (`:265`) gains a fifteenth `arguments,`; M10's loop
    (`:500-502`) gains `"(subj-module n)"`, its count (`:519`) 14 and its messages
    fifteen; the `judg_arms` pin (`:552`) and M7's (`:575`) move by four from step 0's
    reading, each message naming `E335`'s four arms; the header lines counting
    `Subject` arms.
  - `tools/test/samples/e182_arity.prog`: `(cons (ar-say (subj-module "X"))` after
    `:72`.
- **Build rule:** compiler source, no emission change. `C1` from the step-3 binary over
  the blob step 3 writes, then `C2`; first agreement `C1 == C2` expected; non-empty
  before every `cmp`; stop at `C4`. `C1` loads its own blob under the judge: nine
  `.port` extents pass after step 1, and every `chiral` extent passes with the arm off.
- **Gates before promote:** the full suite on `C2` against step 0, row for row: Phase 24
  with the moved pins, `diag.sh`'s E157 G4 at 10, every native judge builds (each
  blob holds `ports/*` extents, all judged).
- **Size:** M. `upper-shape.chiral` about 150; `diag.chiral` about 20; `parse.chiral`
  about 25; `load-batch.chiral` about 8; `arity.sh` about 8; the fixture 1.

### Step 5: Phase 134, the gate

- **Target, new:**
  - `prog/gate-upper-shape.chiral`, a native judge (`records/author-calls.md:546-548`,
    `:698`), entry `gate-upper-shape-main`, imports `prelude/*`, `ports/ports`,
    `evidence/gate-judge`, `evidence/blob-owner`, `surface/sexp` and the census module.
    Its closure holds neither `module/upper-shape` nor `surface/parse`
    (`records/author-calls.md:545`); R6 and R11 reach them through fixture programs.
  - `tools/test/upper-shape.sh`, the front end on `tools/test/default-arm.sh`'s plan:
    builds fixtures with `$CC`, resolves R7 under both providers, builds the mutant
    compilers and the mutant resolver and judge, writes the compiler's blob, hands
    `file <key> <path>` lines from `git ls-files '*.chiral' '*.prog' '*.manifest'`
    (`<key>` the tracked name a site is keyed on, `<path>` the file read, the same on
    every row but a mutant's), the readings path, and `--record`; judges nothing.
  - `tools/test/census/chiral-crossing.chiral`, the residue, on `gate-reach.chiral`'s
    pattern: one `GjEntry` per step 0 site, `"<file>:<line>"`, why it stands, the owner:
    `enforcement/N47` for the prelude's 35; `memory-discipline/M18` for
    `lib/memory/buf.chiral:41-69` (23) and `lib/memory/seal.chiral:18` (1), citing
    PRB-227 (`records/lenses/problems.md:2972`), unless M18 is built; `tool-authority/TA15`
    for the nine other tree modules (`docs/arcs/tool-authority-arc.md:219`) and every
    fixture, whose reason names what the fixture's own gate asserts.
  - fixtures under `tools/test/samples/e335/`, modules under `e335/mods/kd/`, roots
    each importing `prelude/prelude` with `compile-main` `(=> I64 I64)` returning 0.
  - `tools/test/run-tests.sh`: `run_phase 134 "the upper layer's file shapes judged at load (E335)" upper-shape.sh`.
  - `records/census-readings.md`: the first `CR-chiral-crossing-1` row, appended by
    `upper-shape.sh --record`.
- **`evidence/blob-owner` taught, additively:** `bo-kinds (-> (List Sexp) (List (Pair Str Str)))`,
  each marker's key and its kind symbol (`""` where none). Phase 44's reads unchanged.
- **Rows** (§4 states the mutants):

| row | source | expected |
|---|---|---|
| R1 | a root importing `ports/ports`; the compiler's blob | builds and runs exit 0; the compiler blob's extents marked `port` equal the tracked `lib/ports/*.port` set, read off `git ls-files` |
| R2 | `kd/none.port` holding one `import` | `load: a .port declares at least one crossing, an extern or a porttype: kd/none` |
| R3 | `kd/def.port`: `(extern kd-x (=> I64 I64))` and `(def kd-bad I64 "x")`, ill-typed on purpose | `load: a .port holds only extern, porttype, import and the data its crossings name: kd-bad`; the type error a later judge would meet is absent, so the pass ran before any form installed |
| R3m | `kd/mod.port`: an `extern` and `(module kd/mod (cat C) (alt upper))` | the same sentence ending `: kd/mod` |
| R4 | `kd/data.port`: an `extern` and `(data KdLone () (kd-lone I64))` | `load: a .port keeps only a data its crossings name, or such a data's fields name: KdLone` |
| R4a | `kd/ok.port`: `(data KdIn () (kd-in I64))`, `(data KdOut () (kd-out (i KdIn)))`, `(extern kd-get (=> I64 KdOut))` | builds, exit 0 |
| R5 | `kd/user.chiral` importing `kd/ok`, holding a `def`, a `data` and a `declare` | builds, exit 0 |
| R6 | `r6-view.prog`, importing `module/upper-shape`, `surface/sexp`, `typing/diag`: `upper-judge` on `(extern zz (=> I64 I64))` and on `(porttype Zz)` as `fk-chiral`, and on `kd/ok`'s forms as `fk-port` | prints `a crossing is declared only in a .port: zz`, the same for `Zz`, then `none` |
| R6o | `kd/cross.chiral` holding `(extern kd-c (=> I64 I64))`, imported by a root | builds, exit 0: the arm is off in the loader. Retired at the turn-on, where R6 gains the loader row |
| R7 | `kd/top.chiral` importing `kd/pp.port`, `kd/cc.chiral`, `kd/mm.manifest`; `chirality_blob "$FX/mods:$REPO/lib" kd/top` and `prog/resolve.prog` over the same roots | the two blobs byte-identical; `bo-kinds` reads `port`, `chiral`, `manifest`, `chiral` for `kd/pp`, `kd/cc`, `kd/mm`, `kd/top` |
| R8 | every tracked file handed in, its toplevel `extern` and `porttype` sites, `gj-residue` against the residue file | no finding; on failure the tree of [[decisions/decision-census-gates]] `:48-51`, directory then module then `file:line`, blocking items only, each with its fix; on a pass the full tree with each node's change since the last `CR-chiral-crossing` reading. Skip list held by the judge, each by name with its reason, a stale skip failing: `kd/cross.chiral` and every file step 0 found unreadable |
| R9 | a provider blob of R5's root with `kd/user`'s marker cut to one item, and one with its kind `bogus` | each `load: (end-module "<module>" chiral\|port\|manifest)` |
| R11 | `r11-entry.prog`, importing `surface/parse` and `typing/diag`: `load-source` on R3's two forms followed by `(end-module "kd/def" port)` | prints R3's sentence: the unbatched entry judges too |

  Every refusal text is pinned in full from step 0's prototype; the column states the
  prediction. Negative fixtures are compiled and never run.
- **Compiler closure:** untouched (`blob-owner` is outside it, as `E331` §3 step 3
  states); the blob `cmp`; promotes nothing.
- **Size:** L. Judge about 380, front end about 170, about 16 fixture files about 120,
  the residue about 345, `blob-owner` about 10, `run-tests.sh` 1, the reading 1 row.

### Step 6: R10 and M9, after `E337`'s step 1

`E337`'s design hands this row over (`docs/arcs/parts/enforcement-N47.md:358`, `:365`,
§3 item 6): once the primitives sit in `lib/ports/prim.port`, a crossing added there
loads and the prelude's `carry` import hands it to every importer, so `cat-fenced` no
longer sees it. This element's judge takes the check. The step runs once
`lib/ports/prim.port` exists, by whichever run comes after `E337`'s step 1; `E337`'s
step 2 ("`E335`'s judge gains R10 and M9", `enforcement-N47.md:341`) is this step, one
writer.

- **Target:** `prog/gate-upper-shape.chiral`: R10, the compiler blob's `ports/prim`
  extent read through `bo-split`, every `extern`'s type walked as
  `ty-crosses` reads a type (`lib/typing/kernel.chiral:331-336`): a `=>` arrow, or an
  arrow whose row is written, anywhere along the arrow chain, and any `porttype`; none
  found. The extent absent from the blob fails R10. `tools/test/upper-shape.sh`: M9, a
  scratch `lib/` with `(extern zz-cross (=> I64 I64))` spliced into `ports/prim.port`.
  R1 reads ten sheets with no edit, since it reads the set off the tree.
- **Size:** S. About 35 lines.

### Step 7: records

- **Target:** `docs/elements/ledger.md` E335's check naming Phase 134 and its modules
  cell `module/upper-shape`, `surface/parse`, `module/load-batch`, `module/resolve`,
  `typing/diag`; `docs/definitions/status-ledger.md`: the `.port` arms ENFORCED on
  Phase 134's killed mutants, the `.chiral` arm IMPLEMENTED off; the roster row
  `enforcement/N46` (`docs/arcs/enforcement-arc.md:600`) dated with steps 1 to 5 built
  and the turn-on open; `records/lenses/problems.md` PRB-19's `.port` half named
  ENFORCED at Phase 134 in place; one row appended at the end of
  `records/enforcement-arc.md` carrying P3, P5 and step 0's census.
- **Size:** S.

### Step 8: the turn-on, when the residue is empty

- **Precondition:** `tools/test/census/chiral-crossing.chiral` holds no entry, Phase 134
  green.
- **Target:** `upper-chiral-arm-on` and its branch deleted from
  `lib/module/upper-shape.chiral`, the arm always on; the residue file deleted and the
  judge's census reading an empty list, so any site blocks; R6o retired and R6 gains the
  loader row: `kd/cross.chiral` refused `load: a crossing is declared only in a .port: kd-c`;
  M12 retired; the ledger, the status rung and the roster row to `built`; PRB-19 FIXED.
- **Build rule:** compiler source, no emission change; `C1 == C2` expected, non-empty
  before every `cmp`, stop at `C4`; the suite green on `C2` first.
- **Size:** S. About 15 lines.

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]]: build-new, test, promote, generations from the same blob
> until two consecutive agree, a non-empty check before every `cmp`, a stop at `C4`. A
> comment-only edit counts.

## 4. Conformance gate

- **Baseline:** Phase 134 does not exist. At `748dd034` P1 holds: a `.port` holding a
  `def` loads and its program runs; P2: the shipped binary refuses a two-item marker.
  R2, R3, R3m and R4 load today, R6 and R11 do not build (no `module/upper-shape`), R7's
  blobs carry no kind, R8 finds 333 sites in 116 files and the residue file is absent.
- **Expected:** Phase 134 green on the promoted binary, every row as tabled, every
  mutant red on exactly its stated rows.
- **Named phase:** Phase 134, `tools/test/upper-shape.sh`, judge
  `prog/gate-upper-shape.chiral`.
- **Mutants**, each a compiler built from `prog/compiler.prog` over a scratch `lib/`
  with needle patches (refused unless the needle occurs once and the file changed,
  `default-arm.sh`'s `edit`), one build at a time under `contain.sh`; M6 a resolver,
  M7 and M13 a judge, M8 a scratch file row, M14 a scratch provider script:

| mutant | change | reddens |
|---|---|---|
| M1 | `jg-port-no-crossing`'s branch answers `none` | R2 |
| M2 | `jg-port-foreign-form`'s branch answers `none` | R3, R3m, R11 |
| M3 | the data closure admits every file `data` | R4 |
| M4 | `jg-chiral-crossing`'s branch answers `none` | R6 |
| M5 | `upper-judge-plan` reads every extent as `fk-chiral` | R2, R3, R3m, R4, R11 |
| M6 | `mod-kind` answers `"chiral"`, in a resolver built from `prog/resolve.prog` over the scratch `lib/` | R7 |
| M7 | the census's head test skips `porttype`, in a judge built from a patched copy of `prog/gate-upper-shape.chiral` | R8, each of the 27 `porttype` entries stale |
| M8 | `(extern zz-plus (-> I64 I64 I64))` appended after the last line of a scratch copy of `lib/prelude/prelude.chiral`, handed as the prelude's `<path>` under its own `<key>`, so no listed line moves | R8, one unlisted site |
| M10 | `handle-end-module` admits any second item | R9, its `bogus` leg |
| M11 | `load-source`'s pass deleted | R11 alone |
| M12 | `upper-chiral-arm-on` set `true` | R6o, and every admit row whose blob holds the prelude, pinned as measured |
| M13 | one residue entry's reason set to `""` and another's owner set to `""`, in a judge built over a patched copy of `tools/test/census/chiral-crossing.chiral` | R8, one unreasoned and one unowned entry |
| M14 | the shell emit loop writes `chiral` for every module, in a scratch copy of `bin/chirality-resolve.sh` the front end sources for the compiler's blob and R7 | R1 (no extent marked `port`), R7 |

  M9 is `E337`'s, run from step 6. M8 is the row `E337` names M8
  (`enforcement-N47.md:364`), run from this step with no `E337` dependency. M7, M8 and
  M13 cover R8's blocking findings under [[decisions/decision-census-gates]]
  (`:36-42`): a stale entry, an unlisted site, and an entry with no reason or no
  owner. `E208`'s G9 pins unowned (its M15) and no reasonless entry, so M13 carries
  both legs here.
- **Done when:** `tools/test/run-tests.sh` prints Phase 134 green with M1 to M8 and M10
  to M14 each red on its stated rows, Phase 24 green on the moved pins, Phase 58 green
  on the re-recorded corpus, and the compiler's fixpoint held at steps 2 and 4.

## 5. Residue and links

- **Deliberately unbuilt:**
  - the `.chiral` arm in the loader, until the residue empties: `enforcement/N47`
    (`E337`, the prelude's 35), `memory-discipline/M18` (24, PRB-227),
    `tool-authority/TA15` (the nine other tree modules and every fixture; its
    *"or named exempt"* branch awaits the `revisit` design §6 names);
  - the views' calls into `upper-judge`: `surface-syntax/SY3`, `SY4`, `file-types/K4`,
    `K5`, `K6` (design §5 question 7);
  - the coordinate clause, if `records/author-calls.md:104` is ruled (a). Then the
    `.port` arm requires one `(module <key> (cat <letter>) (alt upper))`, the category
    the ruling names; `module` leaves the foreign set for that one form and R3m's
    fixture moves to a second coordinate; the nine sheets and `ports/prim` each gain
    the form; `cat-fenced` then builds a sheet per port, and a `(cat A)` on
    `ports/prim` refuses a crossing at load, taking R10's job (`enforcement-N47.md:242-248`).
    Reached through a `revisit` of this SPEC and `E337`. Built without it, (b) or (c)
    leave this element untouched;
  - `cat-fenced`'s verdict as text, design §6 *Needed and unrostered*;
  - the whole-blob provider differential over the tree; R7 and `E331`'s R7 each pin
    one blob;
  - the census tree printer is written in this judge a second time
    (`prog/gate-registration.chiral:1115`, `rg-say-tree`, is local to that judge); the
    shared one in `evidence/gate-judge` is unrostered and the orchestrator homes it;
  - the owed prior-art research (§2 *Prior art*);
  - a residue entry is keyed on its `file:line`, as [[decisions/decision-census-gates]]
    `:33-34` rules, so any later commit that moves a listed line, in the 12 tree modules
    or the fixtures, re-lines its entries in that commit: Phase 134 names each stale
    entry beside its unlisted twin (`:44-46`). Of the builds ahead, `E176`'s comment
    above `lib/prelude/prelude.chiral:83` does so if it lands after step 5;
  - an owner is checked non-empty, as `gj-residue` checks it
    (`lib/evidence/gate-judge.chiral:328-341`); that it names a live roster row is read
    by hand at step 0 and on each entry added, and no row checks it.
- **Follow-on:** `E337` (step 6, its steps 0 to 2 read this SPEC's residue file and
  judge); `E331` (the plan, R7); `TA15`'s revisit; `file-types/K5`'s RESCOPE revisit
  (design §6).
- **Related:** [[arcs/parts/enforcement-N46]], [[arcs/parts/enforcement-N47]],
  [[decisions/decision-program-kinds]], [[decisions/decision-census-gates]],
  [[working-discipline]], `E331`, `E337`, `E219` (`blob-owner`), `E208`
  (`gj-residue`), `E269` (the `Subject` arm precedent), `records/lenses/problems.md`
  PRB-19, PRB-227, `records/author-calls.md:104`, `:545`, `:546`, `:613`, `:698`,
  `:732`, `:782`.
