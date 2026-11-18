---
node: records-baseline-alignment
layer: navigation
related: [records/README, status-ledger, open-edges, testing-floors, index]
status: current
updated: 2026-09-13
---

# Baseline alignment arc

Author's framing: get current work to actually align with the goals we claim,
since apparently we do not. Every row is a claim this repo makes about itself
beside what was measured.

Row format, states and the rules for adding, changing and retiring a row are in
[[records/README]]. Prefix is `BA`.

This arc has NO reserved element number block. `docs/decisions/decision-lane-split.md` reserves E184-E189 and
E190-E195 for the two diagnostics lanes. Rows needing an element carry
`UNASSIGNED` until the author assigns a block.

Rows BA-01 to BA-41 were measured on 2026-09-01 against `b7d27f3`. BA-42 to
BA-44 were measured on 2026-09-02. Re-run a row's evidence before relying on
it: a banner or an insertion above a cited line moves it, which is BA-13.

A row re-measured later keeps its original measurement with the date it was
taken and carries the newer one beside it, the pattern
`docs/definitions/status-ledger.md` uses. Ten rows carry a 2026-09-04
re-measure against `1fcb019`.

## Gates that cannot fail

The repo's own cardinal error class, from CLAUDE.md: a gate aimed at a floor the
tree lacks, or at a guess, passes by looking at nothing.

### BA-01 map-integrity passes a row that has no destination

- state:    FIXED
- claim:    every `new_path` in the migration map exists; a row with no destination is skipped by the `[ -z "$new" ] && continue` guard, and a row pointing at a moved path is reported STALE.
- measured: the script moved, at `d4a0297`. Tab is IFS whitespace, so `IFS=$'\t' read` folded runs of tabs and a 4-column row with a blank `new_path` shifted `ext` into `$new`. Reproduced on an isolated fixture root before the change: the row `lib/gone.chiral<TAB><TAB>prog<TAB>retired` bound `new=prog`, `[ -e $ROOT/prog ]` was true, and the run printed `2 rows, 0 stale`, exit 0. The loop now reads through `tr '\t' '\001'`, and \001 is a non-whitespace delimiter, so an empty field stays empty. The same fixture prints `NODEST lib/gone.chiral`, `2 rows, 1 stale`, exit 1. The `-z` branch became a report instead of a skip: a row with no destination records nothing about where the file went, and a retired original says so with the brace form. The real map is unchanged at 869 rows, and the fixed script found one live STALE row, `scaffold/lib/pretty.metis -> lib/typing/pretty.chiral`, repointed at `lib/surface/pretty.chiral` against E181's rename in `0c53875`. `map-integrity` now exits 0.
- evidence: `tools/test/map-integrity.sh:19`, `:21`, `:26`, `:28`
- checked:  2026-09-01
- element:  none

### BA-02 ledger-lint checks G and R cannot see a `.chiral` citation

- state:    FIXED
- claim:    check G is "line-numbered code citations in docs still fit the file" and check R is "a line citation lands on the symbol it is cited FOR". R's own docstring cites `ddc.chiral:127` as the defect it was built for.
- measured: the checks moved, at `0f72a33`. Both regexes were `([A-Za-z0-9_/.-]+\.(?:py|chirality))` and nothing in the tree ends in `.chirality`, so all 456 line-numbered `.chiral` spans in docs failed both alternatives and the pair inspected 12 citations. Three changes: the alternation is `(?:py|chiral)`; a bare basename resolves to the one file under `lib/` or `prog/` carrying it, leaving `mach.chiral` (three homes) unresolvable; and the ctx a bare `:NN` binds to is cleared by an unresolvable path span and by a blank line. The ctx change is the second half of the same defect. Before it, `verification.md:193`'s `:129` was reported against `alloc-fixed.chiral` and `E174-r-row-width.md:158`'s `:360` against `doc.chiral`, neither of which those lines are about. Coverage is now 407 of 862 line-numbered spans, up from 12. G reports 17 and R 17, all under `docs/examples/`, which is BA-22. Proved on an isolated fixture root: a `.chiral` citation past end of file and one landing off its symbol both returned `0 issues` before and both fire after.
- evidence: `tools/ledger-lint/ledger-lint.py:323`, `:330`, `:345`, `:380`, `:452`
- checked:  2026-09-01
- element:  none

### BA-03 ledger-lint H and M are VACUOUS by decision

- state:    RETIRED
- claim:    `ledger-lint` runs 19 checks.
- measured: MOVED to LIM-01 in records/lenses/limits.md (2026-09-05): ACCEPTED was a limit at `accepted`, per decision-four-lenses. H and M print `VACUOUS` and say so in the run's own output. H verified the idioms cheatsheet against `refine.py`, cut with the Python oracle. M guarded a scaffold-to-TUI symlink web dissolved by the migration. Both subjects are genuinely gone, which is why this is ACCEPTED and not OPEN. H is repointable at `lib/typing/refine.chiral:11` and `lib/module/loader.chiral:20`, both live; that repoint was measured against live files. M has no live subject.
- evidence: `tools/ledger-lint/ledger-lint.py:450`, `:662`
- checked:  2026-09-01
- element:  none

### BA-04 the `check` CLI gate never exercises an emit-stage refusal

- state:    RETIRED
- claim:    the header of the gate says the cases "pin that it ACCEPTS well-typed source and REFUSES ill-typed source", and that a checker which only ever says OK is not a checker.
- measured: MOVED to PRB-01 in records/lenses/problems.md (2026-09-05): the lens row carries the live state, this row is the history.  7 assertions. 3 positive, 4 negative. All four negatives are front-end refusals: two linear binder usage mismatches, one type mismatch, one unknown name. Zero exercise a lowering or emit refusal, which is where the E76 chokepoint, the H8 profile gate, duplicate label and the missing heapptr cell live. See BA-05 for why that matters.
- evidence: `tools/test/check-cli.sh:41-60`
- checked:  2026-09-01
- element:  UNASSIGNED

## The `check` subcommand

### BA-05 three failure classes collapse into one exit code

- state:    RETIRED
- claim:    `bin/chirality check FILE` is documented as "type-check (compile, discard the ELF)".
- measured: MOVED to PRB-02 in records/lenses/problems.md (2026-09-05): the lens row carries the live state, this row is the history. `compile-all` maps `fr-err` (parse, elaborate, typecheck), `br-err` (lowering) and `elf-err` (emit) all to `ca-err`. `prog/compiler.prog` maps every `ca-err` to exit 1, and `cmd_check` reports any nonzero exit as `chirality check: FILE FAILED (exit 1)`. Reproduced with a well-typed program declaring `(profile p (ports halt) ...)` while calling `put`: the CLI printed `FAILED (exit 1)`, the same headline and the same exit code as `(def f (-> I64 I64 I64) (lam (n) n))`. The compiler's own message does survive to stderr (`E76 profile REFUSED emit: crossing put (wrap-put) is outside the declared profile port set`), so the reason survives. What is lost is the classification: nothing in the exit code or the CLI's verdict line separates the program's types from the emitter's verdict.
- evidence: `lib/lowering/compile-all.chiral:17-38`, `bin/chirality:174-178`, `bin/chirality:192`
- checked:  2026-09-01
- element:  UNASSIGNED

### BA-06 `cmd_check` runs the whole compiler, and defends it

- state:    RETIRED
- claim:    recorded here because BA-05 has a considered defense, quoted below.
- measured: MOVED to LIM-02 in records/lenses/limits.md (2026-09-05): ACCEPTED was a limit at `accepted`, per decision-four-lenses. `cmd_check` compiles the unit with the real compiler and discards the ELF. Its header states the reason: "checking is compiling and throwing the ELF away, the same front end, no second implementation to drift." That is a real argument and it is why BA-05 is a classification defect rather than an architecture defect. A second front end that only type-checks would drift from the one that compiles.
- evidence: `bin/chirality:155-159`, `bin/chirality:173`
- checked:  2026-09-01
- element:  none

### BA-07 `cmd_check` greps blob source text for the entry def

- state:    RETIRED
- claim:    `bin/chirality-resolve.sh` documents this exact bug class as fixed for imports: a bare grep makes a doc comment that merely mentions an import form into a dependency, and the authoritative provider parses real s-expressions instead. Its own header comment is the proof.
- measured: MOVED to PRB-03 in records/lenses/problems.md (2026-09-05): the lens row carries the live state, this row is the history. `cmd_check` does `grep -q '(def compile-main' "$blob"` before appending a trivial entry. Same bug class, unfixed. LATENT rather than live: `grep -rn '(def compile-main' lib prog tools bin` returns 20 hits and every one is a real top-level definition at column 0. No file in the tree currently carries the string inside a comment or a string literal. A comment mentioning the form would suppress the appended entry and make the check fail on a file that has no entry.
- evidence: `bin/chirality:171-172`, `bin/chirality-resolve.sh:94-98`
- checked:  2026-09-01
- element:  UNASSIGNED

## Claims that do not match the tree

### BA-08 testing-floors still lists the cut external floors

- state:    RETIRED
- claim:    `docs/definitions/testing-floors.md` lists a rocq floor invoked as `chirality test-rocq`, GATING on well-formedness, and a python oracle floor invoked as `chirality test-python`, ADVISORY.
- measured: MOVED to PRB-04 in records/lenses/problems.md (2026-09-05): the lens row carries the live state, this row is the history. external judgment is cut by author decision (CLAUDE.md, HANDOFF decision 5). `bin/chirality`'s dispatch accepts `compile`, `run`, `check`, `test`, `help` and nothing else. Neither subcommand exists. CLAUDE.md states the absence is deliberate: a subcommand dispatching to a floor this tree lacks is a gate that cannot fail.
- evidence: `docs/definitions/testing-floors.md:50-51`, `bin/chirality:210-219`
- checked:  2026-09-01
- element:  UNASSIGNED

### BA-09 the fixture count is off by 44

- state:    RETIRED
- claim:    `docs/decisions/decision-scope.md`'s state table says `tools/test/samples/` holds 98 files.
- measured: MOVED to PRB-05 in records/lenses/problems.md (2026-09-05): the lens row carries the live state, this row is the history. `ls tools/test/samples/ | wc -l` counts 54. Four of the gap is the C-leg fixture drop at `d0c5dd5`, which removed `e166_c_assemble.prog`, `e166_ddc_legc.prog`, `e166_mach_c.prog` and `e166_mach_c_reject_lda6.prog`. The other 40 is older drift and is undiagnosed.
- evidence: `docs/decisions/decision-scope.md`:57` (the fixtures row), commit `d0c5dd5`
- checked:  2026-09-01
- element:  none

### BA-10 `.profile` is a documented kind with no instance

- state:    RETIRED
- claim:    `MAP.md` lists `.profile` as one of five extensions, "a named frozen port set", and excludes it from import probing because "a profile names a module set, which the build consumes and nothing imports". `bin/chirality-resolve.sh` repeats the reason: "the BUILD consumes it".
- measured: MOVED to PRB-06 in records/lenses/problems.md (2026-09-05): the lens row carries the live state, this row is the history. `find . -name '*.profile'` outside `.git` returns nothing. Zero files. Grepping `bin/` and `tools/test/run-tests.sh` for `.profile` returns three hits and all three are the prose that excludes it from probing. Nothing in the build reads one. The `(profile ...)` form that is actually used is a top-level clause inside a `.chiral` file, parsed at `lib/surface/parse.chiral:717`, which is a different thing from the extension.
- evidence: `MAP.md:12`, `MAP.md:23`, `bin/chirality-resolve.sh:51`, `lib/surface/parse.chiral:717`
- checked:  2026-09-01
- element:  UNASSIGNED

### BA-11 "The two binaries" names one binary and one shell script

- state:    RETIRED
- claim:    `MAP.md` has a section titled "The two binaries" naming `bin/chirality` as the CLI front door and `bin/chirality-bin` as the compiler.
- measured: MOVED to PRB-07 in records/lenses/problems.md (2026-09-05): the lens row carries the live state, this row is the history.  `git ls-files bin/` returns three files. `bin/chirality` is a bash script, `bin/chirality-resolve.sh` is a bash library, and `bin/chirality-bin` is the one committed binary. There are 6 top-level `.prog` roots under `prog/` and 96 `.prog` files in total; the suite drives 87 roots. `bin/chirality` has no `build` subcommand: the build-new, test, promote rule lives only as prose in CLAUDE.md.
- evidence: `MAP.md:89-92`, `bin/chirality:210-219`
- checked:  2026-09-01
- element:  UNASSIGNED

### BA-12 the port floor is a naming boundary and buys zero bytes

- state:    RETIRED
- claim:    nine port registries under `lib/ports/`, one per concern, with `ports/ports.chiral` as the façade.
- measured: MOVED to LIM-03 in records/lenses/limits.md (2026-09-05): ACCEPTED was a limit at `accepted`, per decision-four-lenses. the file's own header says the split "is worth exactly 0 bytes at runtime", because the image is `native-lib` prepended to `link-lib` prepended to the object, unconditionally. Verified: `(let (image (app-tfn native-lib (app-tfn link-lib obj)))` with no reference to the declared port set. A program importing one registry and a program importing all nine emit the same size. So the port floor narrows what a module may NAME, and the H8 profile gate narrows what it may CALL, and neither narrows the emitted bytes. ACCEPTED because the header states it plainly. Recorded because two documents describe it as a floor without saying so.
- evidence: `lib/ports/ports.chiral:26-30`, `lib/lowering/compile-emit.chiral:295`
- checked:  2026-09-01
- element:  none

### BA-13 the ports header cites a line that moved

- state:    FIXED
- claim:    `lib/ports/ports.chiral`'s header attributes the unconditional append to `compile-emit.chiral:189`.
- measured: the header moved, at `de0da80`. The only `app-tfn native-lib` site is line 295; line 189 is the H7 chokepoint prose. Comment only, and verified inert under the BUILD RULE: the blob stays 772,967 B and the binary built from it is byte-identical to the committed `bin/chirality-bin`, so no promotion is owed. Suite 303 passed, 0 failed, 87 roots. ⚑ The repaired check R still cannot see this citation, for three independent reasons recorded in BA-19: it sits in a `.chiral` comment rather than a doc, it sits outside a code span, and `native-lib` is defined in `lowering/tal/bytes.chiral` rather than in the file cited. Calling it "the class check R was built to catch" was too broad.
- evidence: `lib/ports/ports.chiral:28`, `lib/lowering/compile-emit.chiral:295`
- checked:  2026-09-01
- element:  none

## Dead or unreachable code, deliberate and now recorded

### BA-14 `lib/evidence/ddc.chiral` has no callers for its DDC half

- state:    RETIRED
- claim:    already recorded as open edge 21. Cross-referenced here rather than restated.
- measured: MOVED to LIM-04 in records/lenses/limits.md (2026-09-05): ACCEPTED was a limit at `accepted`, per decision-four-lenses. `ddc-fold`, `ddc-legs`, `ddc-compare`, `ddc-verdict-code`, `ddc-leg0`, `ddc-leg1`, `ddc-legc`, `ddc-legcc`, `LegOut` and the `DdcR` sum have zero callers and zero assertions in `lib`, `prog` or `tools` after `d0c5dd5` deleted `e166_ddc_legc.prog`. The only grep hit outside the file is a prose mention. The file stays reachable because `lib/evidence/test-floor.chiral:31` imports it for `bytes=?`, the tree's only byte comparator, used at `test-floor.chiral:113` and `:365`.
- evidence: `lib/evidence/ddc.chiral:97-185`, `lib/evidence/test-floor.chiral:26`, `:31`, `docs/definitions/open-edges.md:657`
- checked:  2026-09-01
- element:  none, see [[open-edges]] 21

### BA-15 `lib/memory/alloc-fixed.chiral` has zero importers

- state:    RETIRED
- claim:    already recorded as open edge 22. Cross-referenced here rather than restated.
- measured: MOVED to LIM-05 in records/lenses/limits.md (2026-09-05): ACCEPTED was a limit at `accepted`, per decision-four-lenses. `grep -rn 'memory/alloc-fixed' lib prog tools` returns nothing. Kept on purpose so a future program can take it or `alloc-growing`. No gate compiles it.
- evidence: `docs/definitions/open-edges.md:696`
- checked:  2026-09-01
- element:  none, see [[open-edges]] 22

## Structure: what a tool program carries

### BA-16 four of six top-level roots have the identical 58-module closure

- state:    RETIRED
- claim:    `prog/` is "what chirality ships, as distinct from what it is".
- measured: MOVED to PRB-08 in records/lenses/problems.md (2026-09-05): the lens row carries the live state, this row is the history. blob closures for the six top-level `.prog` roots, counted as `^(end-module "` markers and blob bytes:

  | root | modules | blob bytes |
  |---|---|---|
  | `prog/compiler.prog` | 58 | 772,967 |
  | `prog/paren-audit.prog` | 58 | 783,086 |
  | `prog/prose-lint.prog` | 58 | 780,557 |
  | `prog/wield.prog` | 58 | 774,101 |
  | `prog/test-runner.prog` | 61 | 865,722 |
  | `prog/resolve.prog` | 15 | 68,429 |

  `paren-audit` and `prose-lint` are text tools. They carry the whole compiler including the x64 backend and the ELF assembler because each imports `lowering/compile-all` for `read-fd-all`, a ten-line fd reader. A tools tier of `prelude/prelude`, `prelude/list`, `prelude/string`, `ports/fd`, `ports/stdio` resolves to 6 modules and 27,222 bytes, measured with a probe root.
  ⚑ Re-measured 2026-09-04 against `1fcb019`, by the same method. The shape holds and every figure moved, because E11 put `typing/totality` and `typing/totality-check` into the compiler's closure:

  | root | modules | blob bytes |
  |---|---|---|
  | `prog/compiler.prog` | 60 | 807,767 |
  | `prog/paren-audit.prog` | 60 | 817,886 |
  | `prog/prose-lint.prog` | 61 | 844,110 |
  | `prog/wield.prog` | 60 | 808,901 |
  | `prog/test-runner.prog` | 63 | 900,522 |
  | `prog/resolve.prog` | 15 | 69,581 |

  The 2026-09-01 column above stands as what it measured. `prose-lint` gained one module over the other text tools and still carries the x64 backend and the ELF assembler for a ten-line fd reader, so the row stays OPEN on its own terms.
- evidence: `prog/paren-audit.prog:34`, `prog/prose-lint.prog:32`, `lib/lowering/compile-all.chiral:41-48`
- checked:  2026-09-04
- element:  UNASSIGNED

### BA-17 the reader collision was routed around locally

- state:    RETIRED
- claim:    a fix in one module is the tree's fix.
- measured: MOVED to PRB-09 in records/lenses/problems.md (2026-09-05): the lens row carries the live state, this row is the history. `lib/module/resolve.chiral` named its own fd reader `slurp-fd` and its header says the rename is load-bearing: `compile-all` defines a `read-fd-all` of its own, the two modules meet in one blob via `lib/evidence/test-floor.chiral`, and two defs of one name is `duplicate label`. So someone already hit the consequence of BA-16 and moved their own name out of the way. The reader is still duplicated and `read-fd-all` still lives inside the compiler's closure.
- evidence: `lib/module/resolve.chiral:58`, `lib/lowering/compile-all.chiral:47`
- checked:  2026-09-01
- element:  UNASSIGNED

## Navigation

### BA-18 `MAP.md` says `docs/elements/` is empty

- state:    FIXED
- claim:    "`elements/` is empty and stays empty until something derives it. Element status must come from a build-state authority."
- measured: both sides moved, 2026-09-01. The two files in `docs/elements/` were arc files, so they went to a new `docs/arcs/` tier by `git mv`; `docs/elements/` now holds a README stating what the tier is for and that the shape of a tracked element row is an open author call. `MAP.md`'s paragraph was replaced by a "Goals, arcs, elements" section describing what each of the three directories holds. The build-state-authority half of the claim survives unchanged: element status still comes from `docs/definitions/status-ledger.md`.
- evidence: `MAP.md` section "Goals, arcs, elements", `docs/elements/README.md`, `docs/arcs/README.md`
- checked:  2026-09-01
- element:  none

## Residue from the gate repair, 2026-09-01

BA-01 and BA-02 fixed two gates that could not fail. What follows is what the
repaired gates still cannot see, and what they saw once they could.

### BA-19 a citation inside a source comment is read by no gate

- state:    RETIRED
- claim:    checks G and R are the tree's line-citation gates.
- measured: MOVED to PRB-10 in records/lenses/problems.md (2026-09-05): the lens row carries the live state, this row is the history. both walk `docs/**/*.md` and both require the citation to sit inside a backtick code span. `lib/` and `prog/` comments carry 59 line-numbered citations across 34 files, and not one is inside a code span or inside a doc. BA-13 is one of them: `(compile-emit.chiral:189)` in a `;` comment, bare parentheses. R could not reach it even with BA-02 fixed, and R's DEFINED-here limit rules it out a second time, because `native-lib` is defined in `lowering/tal/bytes.chiral:636` rather than in the file the comment cites. A gate for this class would be a third predicate. Neither existing one widens to reach it.
- evidence: `lib/ports/ports.chiral:28`, `lib/lowering/tal/bytes.chiral:636`, `tools/ledger-lint/ledger-lint.py:373`, `:455`
- checked:  2026-09-01
- element:  UNASSIGNED

### BA-20 294 doc citations name a path that does not exist

- state:    RETIRED
- claim:    the migration is complete and the map records where each original went.
- measured: MOVED to PRB-11 in records/lenses/problems.md (2026-09-05): the lens row carries the live state, this row is the history. of 862 line-numbered citation spans in `docs/`, 294 name a file `_find_src` cannot open. They are pre-migration paths: `scaffold/lib/…`, `chirality/…`, and basenames whose file was deleted. G and R skip them by design, since naming an unbuilt file in residue is legitimate, so the count is the size of the class and not a defect list. Repointing them is a guess without the old tree, and `/workspace/metis-the-lang` is read-only reference. Nothing distinguishes a legitimately-unbuilt name from a rotted one today.
- evidence: `tools/ledger-lint/ledger-lint.py:345`, `.planning/MIGRATION-MAP.tsv`
- checked:  2026-09-01
- element:  UNASSIGNED

### BA-21 161 bare `:NN` spans have no subject a check can name

- state:    RETIRED
- claim:    the banks' detached convention is `ports.chiral` … (`:19`), a bare line span resolving against the last file named.
- measured: MOVED to LIM-06 in records/lenses/limits.md (2026-09-05): ACCEPTED was a limit at `accepted`, per decision-four-lenses. 161 of the 862 spans are a bare `:NN` whose paragraph names no resolvable file. Before BA-02's ctx fix they were read against whatever file resolved last, sometimes hundreds of lines earlier and about a different module. ACCEPTED because abstaining is the only sound option: a bare span read against the wrong file is a guess, and CLAUDE.md forbids aiming a check at one. Recovering them means the docs naming the file in the paragraph. The check guessing harder is the thing this row forbids.
- evidence: `tools/ledger-lint/ledger-lint.py:376`, `:458`
- checked:  2026-09-01
- element:  UNASSIGNED

### BA-22 34 citations under `docs/examples/` are stale, and repointing them is a policy call

- state:    RETIRED
- claim:    worked examples are the design rationale for an element and are kept as written.
- measured: MOVED to PRB-12 in records/lenses/problems.md (2026-09-05): the lens row carries the live state, this row is the history. with BA-02 fixed, G reports 17 and R 17, every one under `docs/examples/`. No doc under `banks/`, `definitions/`, `decisions/`, `modules/` or `elements/` fails either check. G's 17 are 12 citations of `ports.chiral` at lines 70 through 185 against a 63-line façade, which is the pre-split monolith and needs the old tree to repoint; 2 of `alloc.chiral` at line 43 against 35 lines; 2 of `compile-emit.chiral` at 322 through 348 against 330; and one of `diag.chiral` at 704 against 693. R's 17 each cite a live symbol at a line other than its definition, some off by a banner (`backend.chiral` line 37 for `be-base`, defined at 38; `kernel.chiral` line 91 for `KCat`, defined at 101) and some at a line the element's own commits moved, where the surrounding prose quotes the pre-change source. Repointing that second group would make the narrative describe the wrong file. `docs/decisions/decision-scope.md` already records the same tier stance for the `ours_source:` paths and calls a bulk rewrite its own call. Nothing repointed here.
 ⚑ Re-measured 2026-09-04: G reports 74 and R reports 132, and the class has spread past `docs/examples/`. G's 74 and R's 132 both land under `docs/elements/specs/` as well, which the 17-and-17 reading did not cover. The policy the row states is unchanged and nothing was repointed here; only the size of the class is newer. The structural fix stays `P4` and `UNASSIGNED`, because repointing by hand is undone by the next insertion, which is BA-13.
- evidence: `python3 tools/ledger-lint/ledger-lint.py` checks G and R, `docs/decisions/decision-scope.md`:194`
- checked:  2026-09-04
- element:  UNASSIGNED

### BA-23 check A reads a module key as a filesystem path

- state:    RETIRED
- claim:    check A is "ledger evidence paths exist".
- measured: MOVED to PRB-13 in records/lenses/problems.md (2026-09-05): the lens row carries the live state, this row is the history. 5 issues, all module keys rather than paths: `surface/pretty`, `typing/pretty`, `surface/parse`, `typing/`. `is_pathish` accepts any token containing a slash, and `resolve` then tests `ROOT/surface/pretty`, which is nowhere a module lives. E181's row added the ones that fail today, so the check went red on a correct citation. It is the mirror of BA-02: a check whose resolver does not know the tree's own naming rule. `docs/decisions/decision-scope.md` still records check I as the only FAIL, which predates this. ⚑ Re-measured 2026-09-04: check A reports 0 issues, and the row stays OPEN because that is no fix. `is_pathish` at `tools/ledger-lint/ledger-lint.py:64` is unchanged since `ffffb9a`, and it still reads any token holding a slash as a filesystem path. What moved is the subject: `b5994d0` rewrote the ledger and the module keys it cites now sit in bold rather than inside the backtick code spans check A scans, so `typing/pretty` at `docs/definitions/status-ledger.md:66` is invisible to the check. The next module-key citation written inside a code span fires it again. Do not close this row on the green check.
- evidence: `tools/ledger-lint/ledger-lint.py:64`, `docs/definitions/status-ledger.md:66`, `:68`
- checked:  2026-09-04
- element:  UNASSIGNED

## What the compiler claims to enforce and does not

Measured 2026-09-01 by writing a program that should be refused and running it.
Every row below was reproduced; none rests on a document. The method is the
importer count first, then a repro: a module with zero importers cannot refuse
anything, and in five of these rows that one number predicted the result.

### BA-24 a pure `->` function performs an effect and is accepted

- state:    RETIRED
- claim:    `PRINCIPLES.md:62` "One atom with no exemptions" and `:89` "the port-check is the type-check". The membrane separates pure `->` from effectful `=>`.
- measured: MOVED to PRB-14 in records/lenses/problems.md (2026-09-05): the lens row carries the live state, this row is the history. `(declare pure-syscall (-> I64 Unit))` whose body calls `put` (declared `(extern put (=> Str Unit))` in `lib/ports/stdio.port:11`) passes `chirality check` and writes to stdout when run. A three-deep all-`->` chain does the same. What the arrow does enforce is nominal type identity: passing an `=>` value where `->` is demanded is `load: type mismatch`. So the arrow is a type tag, not a membrane. `typing/effects.chiral` holds three refusing rules; its two importers are both dead through `lib/module/sig-driver.chiral`, which has zero importers, and `typing/effects` is not in the 58-module compiler closure. README, `status-ledger` and `docs/banks/effect-and-alarm.md` disclose this accurately; `PRINCIPLES.md` does not. ⚑ Re-measured 2026-09-04: the closure is 60 modules, grown by `typing/totality` and `typing/totality-check`, and `typing/effects` stays outside it. `grep -rn 'module/sig-driver' lib/ prog/` still returns no import, so the two dead importers are dead by the same route. The row is unchanged apart from the count.
- evidence: `lib/typing/effects.chiral`, `lib/module/sig-driver.chiral`, `lib/ports/stdio.port:11`, `PRINCIPLES.md:62`, `:89`
- checked:  2026-09-04
- element:  UNASSIGNED

### BA-25 termination checking never runs

- state:    FIXED
- claim:    `docs/definitions/totality.md` states that the checker refuses a divergent definition, and names the single-function spin loop as the example it refuses.
- measured: `lib/typing/totality.chiral` has zero importers. `(def spin (lam (n) (spin n)))` passes `chirality check`, compiles, and does not halt. E50's defining syntax is refused by the parser by name: `(declare f ty (measure structural 0))` gives `load: (declare name ty (measure ...)) -- measure attribute DEFERRED`. The feature has no front door. E50's `built` state was true of the Python oracle (`data.py _check_recgroup`), which was evicted; the state outlived its subject. `status-ledger.md:157` is correct and `docs/definitions/totality.md:97-104`, `:164-168` contradict it, stating that mutual and lexicographic recursion prove via syntax the parser rejects. ⚑ Superseded 2026-09-04, and both sides moved. The classifier is wired: `lib/typing/totality-check.chiral:62` imports `typing/totality` and `lib/lowering/compile-front.chiral:24` imports `totality-check`, so it sits in the compiler's 60-module closure and `compile-front` runs `tot-gate` between the load and the peel. `1fcb019` rewrote `docs/definitions/totality.md` to describe that gate, so the contradiction the row records is gone. Reproduced today: `(def spin (lam (n) (spin n)))` under `(profile P (ports cap-use) (target Svc) (total))` fails `chirality check` at rc 1 with `profile (total): def spin not proven total: no argument position decreases in every recursive call`, and the same def with no profile passes at rc 0. A narrower limit survives and `docs/definitions/totality.md:181` states it: the gate is opt-in and no suite phase fails when it breaks, which BA-39 carries. The `(measure ...)` attribute stays DEFERRED at `lib/surface/parse.chiral:622`, unchanged. ⚑ The refusal sentence names `docs/totality.md` and the file is `docs/definitions/totality.md`; repairing that string edits compiler source and owes the rebuild, so it is recorded rather than taken.
- evidence: `lib/typing/totality-check.chiral:62`, `:152`, `lib/lowering/compile-front.chiral:24`, `:340`, `lib/surface/parse.chiral:622`, `docs/definitions/totality.md:181`
- checked:  2026-09-04
- element:  E50

### BA-26 the TAL floor check is unreachable from the compile path

- state:    RETIRED
- claim:    the tree lowers through typed assembly before machine code.
- measured: MOVED to PRB-15 in records/lenses/problems.md (2026-09-05): the lens row carries the live state, this row is the history. code does pass through TAL IR: `compile-emit` imports `lowering/tal/reify` and `lowering/x64/emit`. The check on that IR does not run. `ck-prog` and `ck-block` have zero callers. `ck-fn`'s only caller is `re-check` at `lib/lowering/upper/optimize.chiral:250`, and `optimize.chiral` has zero importers, so the one call site is unreachable. The compile path is `compile-front` then `compile-back` then `compile-emit`, and none of the three references a tal check. ⚑ Re-measured 2026-09-04, and the row stays OPEN. The unreachability is unchanged: `ck-prog` has zero callers, `ck-fn`'s only caller is `re-check` at `lib/lowering/upper/optimize.chiral:250`, `optimize.chiral` has zero importers, and `compile-emit` imports `lowering/tal/reify` and `lowering/x64/emit` and no tal check. Two blockers under it moved. `5b4fb71` prefixed eleven of the module's internal names `tck-`, so `lib/lowering/tal/check.chiral` loads beside `typing/kernel` without the `data redeclared: CkR` collision its own header at `:26` records, which is what wiring it needs. `ddfbc27` made `ck-prog` agree with the compiler and added Phase 22 as `tools/test/tal-check.sh`: 16 hand-built TFns, nine REJECT rows, three mutants. ⚑ Phase 22 is unregistered in `tools/test/run-tests.sh` by decision, the `crypto.sh` precedent, so the suite's 339 excludes it and it runs by hand. `tools/test/tal-check.sh:380` gate G17 pins this row's subject as a green assertion: no module under `lib/` or `prog/` imports both `typing/kernel` and `lowering/tal/check`.
- evidence: `lib/lowering/tal/check.chiral:26`, `:289`, `:308`, `lib/lowering/upper/optimize.chiral:250`, `lib/lowering/compile-emit.chiral:14-18`, `tools/test/tal-check.sh:380`
- checked:  2026-09-04
- element:  UNASSIGNED

### BA-27 strict positivity accepts a nullary mutual cycle

- state:    RETIRED
- claim:    strict positivity is enforced; the row reads `Built - ENFORCED`.
- measured: MOVED to PRB-16 in records/lenses/problems.md (2026-09-05): the lens row carries the live state, this row is the history. two mutually-referencing nullary datatypes are accepted, compile, and diverge at run time. The variance walk at `lib/surface/data.chiral:270`, `:284` recurses into a type constructor's arguments only, and a nullary type constructor has none, so the negative occurrence is never visited. This is a false ENFORCED row rather than a stale one: the check runs and returns the wrong answer.
- evidence: `lib/surface/data.chiral:247-294`, `:270`, `:284`
- checked:  2026-09-01
- element:  E07

### BA-28 refinement bounds wrap at the I64 extremes

- state:    RETIRED
- claim:    a refinement that cannot be inhabited is refused.
- measured: MOVED to PRB-17 in records/lenses/problems.md (2026-09-05): the lens row carries the live state, this row is the history. `(def bad (refine I64 (> 9223372036854775807)) 0)` passes `chirality check`. The same file at `9223372036854775806` and at `10` both give `load: cannot prove refinement`, so the gate is armed and only the extreme escapes. `c-atom` builds `s-gt` as `(max-lo lo (+ k 1))` and `s-lt` as `(min-hi hi (- k 1))`; at `I64_MAX` the `+1` wraps to `I64_MIN` and the bound inverts to TOP. The non-adjusting operators `>=` and `<=` are correct at the same extremes. A contradictory `{v > MAX and v < MIN}` compiles, links and runs. `.planning/audit/AUDIT-MAP.md` records this as D1, "UNSOUND if ported naively, open, no current bug"; the port happened without the guard, so the last clause is false. E11 ported the same arithmetic with the guard (`lib/typing/totality.chiral:257`, `:262`), so the obligation was written once, into the other element's contract.
- evidence: `lib/typing/refine.chiral:118`, `:120`, `lib/typing/kernel.chiral:1349`, `:1488`, `lib/typing/totality.chiral:257`, `:262`
- checked:  2026-09-01
- element:  E09

### BA-29 profile requirements are not checked against providers

- state:    RETIRED
- claim:    a profile is a frozen conformance contract; `MAP.md` sorts `.profile` as a kind and `docs/banks/profile.md` describes requirement checking.
- measured: MOVED to PRB-18 in records/lenses/problems.md (2026-09-05): the lens row carries the live state, this row is the history. `(target T (require run (-> I64 I64)))` with `run` absent, and the same with `run` present at the wrong type, both pass `chirality check` and emit an ELF. The conformance judgment (requirement to provider subtype) lived in `surface.py`, which was cut with the Python oracle; no chirality successor exists, and there is no ledger row or element number for one. Test phase 4's 31 assertions exercise the manifest grammar, not the judgment. Distinct from BA-10, which records that `.profile` has no instance.
- evidence: `docs/banks/profile.md`, `MAP.md:5`, test phase 4
- checked:  2026-09-01
- element:  UNASSIGNED

### BA-30 the file kind is never checked

- state:    RETIRED
- claim:    `MAP.md:5` "the resolver checks it" and `:37-40` the kind is "checked by the loader". The extension is the kind.
- measured: MOVED to PRB-19 in records/lenses/problems.md (2026-09-05): the lens row carries the live state, this row is the history. a `.port` file containing a lambda compiles. A `.manifest` file with a computed body compiles and runs. Neither the resolver nor the loader has an implementation of a kind check. The argument that a large fraction of the tree never enters the resolution space, so the bad state is unrepresentable, rests on this check existing.
- evidence: `MAP.md:5`, `:37-40`, `bin/chirality-resolve.sh`, `lib/module/loader.chiral`
- checked:  2026-09-01
- element:  UNASSIGNED

### BA-31 a bank refutes a real gap with a command that does not exist

- state:    RETIRED
- claim:    `docs/banks/profile.md:246` cites `chirality verify` to argue that the profile conformance gap is already covered.
- measured: MOVED to PRB-20 in records/lenses/problems.md (2026-09-05): the lens row carries the live state, this row is the history. `bin/chirality` offers `compile`, `run`, `check`, `test`, `help`. There is no `verify`. It is cited in 14 places, four of them under `docs/banks/`. The banks are the repo's mandated pre-flight read: CLAUDE.md requires reading a feature's bank before naming a gap, because naming a phantom is the cardinal error here. This row is that rule inverted, a phantom command used to dismiss a gap that BA-29 shows is real. `docs/definitions/testing-floors.md` is dated 2026-09-01 and lists `chirality test-native` and `chirality test-rocq` as GATING floors; neither exists and there is no `rocq/` directory. Overlaps BA-08, which records the floors table; this row is about the bank.
- evidence: `docs/banks/profile.md:246`, `bin/chirality`, `docs/definitions/testing-floors.md`
- checked:  2026-09-01
- element:  none

### BA-32 23 reject fixtures are skipped rather than asserted

- state:    RETIRED
- claim:    the suite reports 303 assertions, 0 failed, and the `*_reject_*` fixtures exist to prove the compiler refuses what it should refuse.
- measured: MOVED to PRB-21 in records/lenses/problems.md (2026-09-05): the lens row carries the live state, this row is the history. `tools/test/run-tests.sh:174` reads `case "$rb" in *_reject_*) continue`, so phase 7 skips every reject root instead of asserting that it fails. All 23 were run by hand and all 23 still reject, so this is 23 assertions behind one `continue` rather than a defect in the compiler. Separately, 47 of the 53 fixtures under `tools/test/samples/` are referenced by no script at all; `run-tests.sh:18-24` records phases 8, 9, 11 and 12 as `NOT PORTED -- script owed`. ⚑ Re-measured 2026-09-04: the suite reports 339 passed, 0 failed, 87 roots, `gate PASSED`, superseding the 303 the claim quotes. The skip is unchanged and now counted: phase 7 reads `case "$rb" in *_reject_*) r_skip=$((r_skip+1)); continue` and prints the tally as `known/negative`, so the skip is visible in the run rather than silent. Six of the 23 reject fixtures are `.prog` roots under `prog/samples/` and reach that line; the other 17 are `.chiral` files or sit under `tools/test/samples/`, which phase 7 never walks. `tools/test/samples/` now holds 56 top-level entries, 47 of them referenced by no script, one of which is the `_wip/` subdirectory carrying 46 more.
- evidence: `tools/test/run-tests.sh:179`, `:18-24`, `tools/test/samples/`
- checked:  2026-09-04
- element:  none

### BA-33 33 of 50 port crossings take no capability

- state:    RETIRED
- claim:    every crossing is capability-mediated.
- measured: MOVED to PRB-22 in records/lenses/problems.md (2026-09-05): the lens row carries the live state, this row is the history. 33 of the 50 `extern` declarations under `lib/ports/` take no capability argument. `write-fd 1 <bytes>` writes to stdout while holding nothing. `mmap`, `mprotect`, `signal`, `socketpair` and `open-rw` are in the same list. The ports floor is a naming and routing boundary, which BA-12 records from the byte-cost side; this row is the authority side.
- evidence: `lib/ports/*.port`
- checked:  2026-09-01
- element:  UNASSIGNED

### BA-34 `Clock` and `Timer` are uninhabited

- state:    RETIRED
- claim:    `lib/ports/clock.port` types a clock discipline.
- measured: MOVED to PRB-23 in records/lenses/problems.md (2026-09-05): the lens row carries the live state, this row is the history. every extern in the port consumes a `Clock` or `Timer` and none produces one, and the port types have no constructor, so no program can obtain either. `lib/runtime/supervisor.chiral` is uncallable for the same reason. The discipline is vacuously satisfied: it cannot be violated because it cannot be used.
- evidence: `lib/ports/clock.port`, `lib/runtime/supervisor.chiral`
- checked:  2026-09-01
- element:  UNASSIGNED

### BA-35 `str-sub` reads past the end of its string and reports the read length

- state:    RETIRED
- claim:    indexing is bounds-checked. `lib/prelude/string.chiral:14` asserts in a comment that "str-sub clamps, so a too-long prefix is just false", and `starts-with?` at `:17` is written against that clamp.
- measured: MOVED to PRB-24 in records/lenses/problems.md (2026-09-05): the lens row carries the live state, this row is the history. `str-sub : (-> Str I64 I64 Str)` is `(s start end)`, half-open, and does not clamp. `(str-len (str-sub "abc" 0 99))` returns `99`: a three-character source yields a ninety-nine-character result, so the primitive reads past the end of the buffer and reports the out-of-range length as the string's length. The comment at `:14` is false and `starts-with?` rests on it. `.planning/FINDING-str-sub-range-2026-08-31.md:12` additionally records `(str-len (str-sub "abc" 2 1))` as SIGSEGV exit 139; that half did NOT reproduce on the current `bin/chirality-bin` (exit 0), so either the finding predates a change or the crash needs a condition the one-liner does not supply. Only the unbounded read is carried here as measured. E176 owns `str-sub` range discipline per `docs/decisions/decision-lane-split.md`.
- evidence: `lib/prelude/prelude.chiral:83`, `lib/prelude/string.chiral:14`, `:17`, `.planning/FINDING-str-sub-range-2026-08-31.md:12`
- checked:  2026-09-01
- element:  E176

### BA-36 ledger-lint exits 0 while three checks fail

- state:    FIXED
- claim:    `README.md:63` says `ledger-lint` exits 1. CLAUDE.md says the count of path mismatches is 0.
- measured: the run prints `[FAIL]` for A, I and T and `[VACUOUS]` for H and M, and exits 0. So a caller gating on the exit status sees a pass. Both documents are wrong and in opposite directions: the README describes a failing exit the tool does not produce, and CLAUDE.md describes a clean count the tool contradicts. Check A's own defect is BA-23. ⚑ Superseded 2026-09-04. The run exits 1. A, I and T each report 0 issues, G reports 74, R reports 132, and H and M stay `[VACUOUS]`, so the exit status is a usable gate. Both documents the row cites dropped their claim: `2224915` rewrote `README.md` and it names `ledger-lint` nowhere, and `CLAUDE.md:54` carries the tool with no count. ⚑ The exit-0 half of the original measurement did NOT reproduce and has no mechanism in the source: `main` has returned 1 whenever any check collects an error since `ffffb9a`, and that region is unchanged, so a caller reading 0 on 2026-09-01 was reading something other than the script's own status. Carried as unverified rather than corrected. Check A reading zero is no fix, which BA-23 records.
- evidence: `python3 tools/ledger-lint/ledger-lint.py`, `tools/ledger-lint/ledger-lint.py:1375`, `CLAUDE.md:54`
- checked:  2026-09-04
- element:  none

## Residue from the `.planning` consolidation, 2026-09-01

### BA-37 the two E181 artifacts cite a file the consolidation deleted

- state:    RETIRED
- claim:    a worked example and its SPEC are the design rationale for an element and are kept as written, so their citations resolve.
- measured: MOVED to PRB-25 in records/lenses/problems.md (2026-09-05): the lens row carries the live state, this row is the history. `HANDOFF-DIAGNOSTICS-ARC.md` was split into `records/diagnostics-arc-record.md` (binding decisions, traps) and `docs/arcs/diagnostics-arc.md` (live arc state) and deleted from the root. Six citations of it survive in the two E181 artifacts: three in the example (`:188` the blob-size quote, `:199` a binding decision, `:661` the empty-`cmp` trap) and three in the SPEC (`:454` the status table and Lane A queue, `:465` a promotion step, `:681` the chain and the arc's binding decisions). Each names a file that is not in the tree. Not repaired: both are frozen-rationale tier and `records/consolidation-handoff.md` §2 binds this class to record-do-not-chase, the same stance BA-22 takes for the other 34. Every other live citation of the deleted file was repointed in the same commit; `docs/decisions/decision-lane-split.md:5` and `records/diagnostics-arc-record.md:15` keep theirs as historical "was X, moved to Y" notes, which is correct.
- evidence: `docs/examples/E181-pretty-term-doc.md:188`, `:199`, `:661`, `docs/elements/specs/E181-pretty-term-doc-SPEC.md:454`, `:465`, `:681`, `records/consolidation-handoff.md`
- checked:  2026-09-01
- element:  UNASSIGNED

### BA-38 eleven citations point into another repository's untracked working material

- state:    RETIRED
- claim:    `records/consolidation-handoff.md` §3 called these dead citations — `.planning/METIS-PORT-SPEC.md` "present nowhere in the tree" and "four `.planning/scriba-examples/S1`–`S3` files that do not exist". The wider claim behind the consolidation is that a fresh clone can follow what a tracked document cites.
- measured: MOVED to PRB-26 in records/lenses/problems.md (2026-09-05): the lens row carries the live state, this row is the history. not dead, and not this repo's. All eleven name files under `/workspace/manas/.planning/`, and all five exist on disk: `METIS-PORT-SPEC.md` (6 citations), `scriba-examples/S1-puffer.md` (2), `S1-puffer-AUDIT.md` (1), `S2-S3-rendering-loop.md` (1), `S2-S3-rendering-loop-AUDIT-v2.md` (1). The fragility is a different class: manas has no `.gitignore` rule for `.planning/` and tracks 45 files under it, but `git ls-files --error-unmatch` reports all five UNTRACKED, so they exist on one laptop's disk and a fresh clone of either repository reaches none of them. Two forms are also unopenable from this repo with manas present — `manas/.planning/...` at `S1-puffer-SPEC.md:6` and `[[../manas/.planning/...]]` at `:374`, `:375` are relative and resolve only from `/workspace/`. Not repaired: copying another repo's design spec in is an author call, and absolute `/workspace/manas/...` encodes one laptop's layout. Separately and genuinely dead: `docs/elements/specs/E94-form-type-capacity-SPEC.md:101` cites `.planning/E94-diagnostic.md`, which `find` locates in none of chirality, manas or metis-the-lang.
- evidence: `docs/elements/catalog.md:222`, `docs/examples/E133-manas-core-types.md:37`, `docs/examples/E134-gate.md:39`, `docs/examples/E135-bind.md:42`, `docs/examples/E136-match-assemble-stop.md:35`, `docs/examples/E138-run-loop.md:39`, `docs/elements/specs/S1-puffer-SPEC.md:6`, `:374`, `:375`, `docs/elements/specs/S2-rendering-SPEC.md:6`, `:7`, `docs/elements/specs/E94-form-type-capacity-SPEC.md:101`, `records/consolidation-handoff.md`
- checked:  2026-09-01
- element:  UNASSIGNED

### BA-39 E173's SPEC mutant M3 is inert, because termination is not enforced

- state:    RETIRED
- claim:    `docs/elements/specs/E173-total-matcher-SPEC.md` §5 carries M3, a mutant that makes `pd`'s `p-star` arm recurse into `(p-star q)` instead of a strict subterm, and asserts `chirality check` refuses it. The SPEC passed its audit at `4769cd2`, and `.planning/protocol/workflow.md` requires every gate row to name a mutant that is actually run.
- measured: MOVED to PRB-27 in records/lenses/problems.md (2026-09-05): the lens row carries the live state, this row is the history. M3 does not fail. The mutant was built in a scratch `lib/` copy during E173 step 3 and the module compiled, rc 0. The reason is recorded one tier up and was not consulted by either SPEC audit: `docs/definitions/status-ledger.md:157` states "Termination is neither enforced nor classified in the built compiler", because `lib/typing/totality.chiral` is the built E11 classifier and no module imports it. Measured here: `grep -rn 'import "typing/totality"' lib/ prog/` returns 0. So a gate row asserting a termination refusal passes by looking at nothing, which `docs/decisions/decision-scope.md` names as the error the tree exists to avoid. Not repaired: step 6 owns Phase 19 and the mutant table, and the fix is a spec correction before that step, not a patch to a gate script that does not exist yet. Every function in `lib/text/matcher.chiral` still meets the written criterion of `docs/definitions/totality.md:48-53` by hand, checked at step 3, so the code is not in doubt. The check is. ⚑ Superseded 2026-09-04, and the row stays OPEN on a different mechanism. The zero-importer half is FALSE and had been since termination was wired on 2026-09-02: `lib/typing/totality-check.chiral:62` imports `typing/totality` and `lib/lowering/compile-front.chiral:24` imports `totality-check`, so both sit in the compiler's 60-module closure. What keeps M3 inert is the opt-in: `tot-gate` at `lib/typing/totality-check.chiral:152` reads the composite's profile list first and returns `tot-proven` without classifying a single def unless some profile carries `(total)`. `prog/prose-lint.prog` carries no profile clause, so M3 still observes divergence rather than proving termination and the gate row still passes by looking at nothing. BA-25 carries the repro on both sides of the gate.
- evidence: `lib/typing/totality-check.chiral:62`, `:152`, `lib/lowering/compile-front.chiral:24`, `prog/prose-lint.prog`, `docs/elements/specs/E173-total-matcher-SPEC.md` §5 M3, `.planning/protocol/workflow.md`
- checked:  2026-09-04
- element:  E11 (wiring the classifier is E11's remaining work; no new element is owed)

## A tool whose two paths carry different checks, 2026-09-01

### BA-40 prose-lint's per-line reporter runs a smaller check set than its counter

- state:    RETIRED
- claim:    `tools/prose-lint/prose-lint.sh:85` states that "both the counter and the per-line reporter read through this same filter, so a worklist number and its lines agree". `.planning/protocol/tone.md` tabulates ten checks as what the tool enforces.
- measured: MOVED to PRB-28 in records/lenses/problems.md (2026-09-05): the lens row carries the live state, this row is the history. the two paths carry different check sets. `_scan`, the counter behind `--worklist`, `--summary` and `--baseline`, runs ten `gsub` checks at `:95-104`. `cmd_lines`, the per-line reporter reached by the `prose-lint PATH...` form, runs one hand-merged alternation at `:164` that drops `parallel-no` entirely and drops four needles from four other checks: `isn.t|aren.t` from `copula-negation`, `[Ii]n other words` from `throat-clearing`, `Additionally,` from `connective`, and `[Pp]lethora|[Mm]yriad|[Pp]ivotal` from `slop-word`. Over `docs/arcs/*.md docs/decisions/*.md docs/definitions/*.md`, 80 files, the reporter prints 1457 hits and the counter prints 1465. All 8 of the difference are `parallel-no`, across 6 files: `docs/arcs/zero-python-arc.md:51`, `docs/arcs/text-tools-arc.md:142`, `docs/definitions/insp-smalltalk.md:24`, `docs/definitions/memory-model.md:37` and `:98`, `docs/definitions/secure-datum-model.md:4`, `docs/definitions/target-tomodachi.md:36` and `:51`. Each was confirmed against awk's own `parallel-no` regex through `grep -nE`. The smallest case reproduces alone: `prose-lint --summary docs/definitions/insp-smalltalk.md` reports 2 and `prose-lint docs/definitions/insp-smalltalk.md` prints 1. The other four omissions score 0 over these 80 files, so they are latent rather than visible today. A hypothesis that `_scan`'s `c["name"] = gsub(...)` assignment form discards an earlier line's count was tested and refuted: all ten keys are reassigned on every line and `tot[FILENAME SUBSEP k] += c[k]` runs after the ten, so totals accumulate. `_scan` is correct on all four checks that fire over this corpus, and E173's native `prog/prose-lint.prog` matches it exactly, 906 / 392 / 159 / 8. Not repaired: E173 slice 1 ports the counter, and the shell tool is scheduled for replacement.
- evidence: `tools/prose-lint/prose-lint.sh:85`, `:95-104`, `:153-171`, `.planning/protocol/tone.md`
- checked:  2026-09-01
- element:  UNASSIGNED

## A refinement obligation nothing discharges, 2026-09-01

### BA-41 the SEEDED refinement row claims path-sensitivity, and a guard over two let-bound `I64`s leaves an obligation nothing discharges

- state:    RETIRED
- claim:    `docs/definitions/status-ledger.md:155`, the SEEDED **Refinement types** row, claims path-sensitivity for I64 atoms over "a constant or a bare in-scope variable": *"a comparison-guarded branch learns the bound it proves"*.
- measured: MOVED to PRB-29 in records/lenses/problems.md (2026-09-05): the lens row carries the live state, this row is the history.  a running maximum spelled inline as `(let ((sz (length Thread ts1))) (case (<i hi sz) (true sz) (false hi)))` does not load: `load: cannot prove refinement`. Narrowing a case guard over two *let-bound* `I64`s produces an obligation nothing discharges; two params of a named function are fine, which is what `lib/prelude/prelude.chiral:153`'s `max` is, and the E173 step 6 fixture routes through `max` instead, carrying the measurement as a comment beside the workaround (`tools/test/samples/e173_matcher.prog:100-107`). Surfaced writing that fixture. The mechanism is the family `FD-02` in [[records/findings]] already holds, where the four conditions that trigger it and the refuted first hypothesis are recorded, and `prog/paren-audit.prog:103-107` carries the same workaround for a two-line minimum. What is new here is the alignment: the ledger's path-sensitivity claim and this refusal are both about a comparison guard narrowing an `I64`, and the tension is stated rather than resolved. FD-02 records three coherent fixes differing in what they preserve, so this needs a blueprint before a patch.
- evidence: `docs/definitions/status-ledger.md:155`, `lib/typing/refine.chiral`, `lib/prelude/prelude.chiral:153`, `tools/test/samples/e173_matcher.prog:100-107`, `prog/paren-audit.prog:103-107`, `records/findings.md` FD-02
- checked:  2026-09-01
- element:  UNASSIGNED

## Claims that outlived the tree, 2026-09-02

Three rows from opening the arcs [[goals/local-ai]] and
[[goals/ownership-and-trust]] were owed. Each is a recorded gap that the tree
closed, or a recorded reason that the file it cites contradicts.

### BA-42 the transport gap is stated in three names, and two of them stopped being externs

- state:    RETIRED
- claim:    `docs/definitions/status-ledger.md:149`, the orchestration-substrate row, gives the reason the substrate cannot run as `http-request` and `backend-open` having no entry in `lib/lowering/tal/crossing-wraps.chiral`. The owed table in `docs/goals/local-ai.md` adds `chat-open` and says the three have no runtime referent. `.planning/LOCAL-AI-ARC-REALIGNMENT.md` section 3A rests its whole first arc on that reading.
- measured: MOVED to PRB-30 in records/lenses/problems.md (2026-09-05): the lens row carries the live state, this row is the history. two of the three are chirality `def`s. `http-request` is defined at `lib/protocol/http.chiral:437` over the socket caps and `chat-open` at `:773`; the catalog files E130 and E131 BUILT for exactly that swap, with the module's own header recording it. `backend-open` is still an `extern` in `prog/prapanca/backend.chiral` and is erased to `nb-id` at `lib/lowering/tal/erase.chiral:123` under the E144 string carrier, so a crossing entry is the wrong home for it. Every `extern` declared under `lib/protocol/` and `prog/prapanca/` was checked against both lowering tables: `backend-close`, `backend-open`, `be-base` and `be-peek` erase, `close` crosses, and nothing is unmapped. The conclusion the row draws may still hold, and its stated reason does not: Phase 7 of `tools/test/run-tests.sh` sweeps every root compile-only, no phase performs a model call, and the one root binding a client connect sits on that phase's known-failing list needing a live peer. Repair is `arcs/transport-arc` row T1.
- evidence: `docs/definitions/status-ledger.md:149`, `docs/goals/local-ai.md`, `lib/protocol/http.chiral:437`, `:773`, `lib/lowering/tal/erase.chiral:123`, `lib/lowering/tal/crossing-wraps.chiral`, `tools/test/run-tests.sh:170-174`
- checked:  2026-09-02
- element:  UNASSIGNED

### BA-43 S18 is recorded as owed in two documents and was built on 2026-08-23

- state:    RETIRED
- claim:    the owed table in `docs/goals/local-ai.md` records the `Scriba` state record as a SPEC that exists and is unbuilt. `.planning/LOCAL-AI-ARC-REALIGNMENT.md` section 3B builds its scriba arc on the same reading and makes `S18` the first row.
- measured: MOVED to PRB-31 in records/lenses/problems.md (2026-09-05): the lens row carries the live state, this row is the history. `prog/scriba/editor-state.chiral` defines `data Scriba` and is imported across the command layer. `.planning/SCRIBA-PRIMITIVE-CHECKLIST.md:106` records the landing as BUILT 2026-08-23 with two commits and its own correction that every figure in the original row was low: 78 signatures, 367 argument sites over 318 lines, nine threading shapes where the SPEC predicted one 11-parameter thread, and net LOC 0 against a 14.8% blob-byte fall. The cost the goal file cites for the record it calls unbuilt is therefore a cost already paid. Repair is `arcs/scriba-arc` row S1.
- evidence: `docs/goals/local-ai.md`, `prog/scriba/editor-state.chiral`, `.planning/SCRIBA-PRIMITIVE-CHECKLIST.md:106`
- checked:  2026-09-02
- element:  UNASSIGNED

### BA-44 five documents cite `.gitignore:12` as excluding `.planning/`, and that file says the opposite

- state:    RETIRED
- claim:    `docs/arcs/README.md`, `docs/elements/README.md:16`, `docs/arcs/presentability-arc.md`, `docs/definitions/status-ledger.md:67` and `docs/decisions/decision-dispatch-cadence.md:17` all cite `.gitignore:12` for the planning tier being excluded from git. Three of them draw doctrine from it: a fact written under `.planning/` forks per worktree, dies with it, and cannot be relied on by a second reader.
- measured: MOVED to PRB-32 in records/lenses/problems.md (2026-09-05): the lens row carries the live state, this row is the history. `.gitignore:1-9` is a banner headed "the agent tier is tracked", and it names `.planning/`, `CLAUDE.md` and `.claude/skills/` as the agent half of two audiences in one repository, both tracked, citing `docs/decisions/decision-ai-tier.md` for the ruling. Line 12 is a comment introducing `.claude/*`, and the only rules in the file's first block are `.claude/*`, the `!.claude/skills/` exception, `.claude-*/`, `.scratch/`, `*.orig` and `*.rej`. `git check-ignore -v .planning/LOCAL-AI-ARC-REALIGNMENT.md` matches no rule and `git ls-files .planning` returns 140 files. The doctrine those documents carry, that a tracked fact belongs in `docs/` or `records/`, is settled by `docs/decisions/decision-ai-tier.md` on its own terms and survives without the citation. `docs/definitions/status-ledger.md:67` is the harder one: it attributes the exclusion to a master decision that the planning tier is private, so this row is a conflict between two recorded decisions and needs the author before an edit. Not repaired here, and no document was rewritten on one measurement. ⚑ Superseded 2026-09-04. Three of the five are repaired: `docs/definitions/status-ledger.md` at `b5994d0`, `docs/arcs/README.md` and `docs/arcs/presentability-arc.md` at `4139662`. `4139662` also retired two instances the row never listed, both in `docs/arcs/zero-python-arc.md` over `.planning/ZERO-PYTHON-SCOPE.md`, which makes the sixth and seventh. The `status-ledger` case the row sent to the author was settled there: the tier split in `docs/decisions/decision-ai-tier.md` is the live decision and the privacy reading was retired. `git ls-files .planning` returns 145 today, up from 140. The class is wider than five. Eight files carry `.gitignore:12` at `1fcb019`: `docs/elements/README.md:16` and `docs/decisions/decision-dispatch-cadence.md:17` from the row's own list, and `docs/arcs/enforcement-arc.md:17`, `docs/arcs/diagnostics-arc.md:18`, `records/README.md:113`, `records/lane-a-record.md:33`, `docs/benchmarks/test-suite-wall-clock.md:11`, `.planning/DOC-CLEANUP-PASS.md:17`. ⚑ `docs/decisions/decision-dispatch-cadence.md` is repaired in the author's uncommitted working tree, leaving seven on disk. `docs/arcs/diagnostics-arc.md` is also in the author's working tree and was left alone. The other six are outside this stage's scope and stay unrepaired.
- evidence: `.gitignore:1-14`, `docs/elements/README.md:16`, `docs/arcs/enforcement-arc.md:17`, `records/README.md:113`, `records/lane-a-record.md:33`, `docs/benchmarks/test-suite-wall-clock.md:11`, `.planning/DOC-CLEANUP-PASS.md:17`
- checked:  2026-09-04
- element:  UNASSIGNED

## A decision whose reach was read wider than it was, 2026-09-13

### BA-45 one word in the scope decision carried two deferrals

- state:    FIXED
- claim:    `docs/decisions/decision-scope.md` defers the ownership-and-trust track and instructs "Do not pull any of the deferred track into current work". Its section "What \"deferred\" means here, exactly" fixed one sense of the word, that archiving a deferred file for inactivity is a defect, and fixed nothing about the word's reach.
- measured: the document moved, in this revisit. The author ruled on 2026-09-10 at `d307682`, recorded in `records/author-calls.md` under "Whether the orphan program reaches the `OT` track", that the deferral "is just an implementation work defer. says literally nothing about planning". The tree had read it the other way and acted on the reading: `docs/arcs/ownership-and-trust-arc.md:47` declines roster rows for seventeen elements because they "stay deferred with the track", and thirteen unrostered `design` elements were held out of the homing queue on the same reading. Verdict AMEND, and the deferral itself is unchanged: the author reaffirmed it in the same ruling and only its reach moved. `docs/decisions/decision-scope.md:52-87` now names two senses, **build-deferred** and **plan-deferred**, and states that this decision carries only the first; `:79-87` carries the second pair the author's instruction needs, **track deferral** against **blocking condition**, with E63 and the absent CHERI hardware as the worked example; `:39-40` points the deferral instruction at that section; `:128-132` records what the ruling does not reach, the audit exemption and the boundary past homing. One correction outside the trigger's reach was taken in passing at `:108-111`: consequence 1 read "unbuilt with zero arcs" and `docs/arcs/independent-judgment-arc.md` opened 2026-09-01 at `5a58f2b`. Two files still carry the conflated reading and each is its own unit: `docs/arcs/ownership-and-trust-arc.md:45-48` and `docs/elements/ledger.md:36-38`. PRB-84 in `records/lenses/problems.md` stays OPEN until both are repaired.
- evidence: `docs/decisions/decision-scope.md:39-40`, `:52-87`, `:108-111`, `:128-132`, `records/author-calls.md` the row "Whether the orphan program reaches the `OT` track", `docs/arcs/ownership-and-trust-arc.md:45-48`, `docs/elements/ledger.md:36-38`, `docs/arcs/independent-judgment-arc.md:16`
- checked:  2026-09-13
- element:  none

## The harness's honesty class gets its first instance, 2026-10-01

### BA-46 AL1 names no instance, and phases 29 and 30 judge the shipped binary under any candidate

- state:    FIXED
- claim:    `docs/arcs/baseline-alignment-arc.md:86` rostered AL1 as "repair every gate that can pass by looking at nothing" and named no instance. The roster held nine rows. [[verification-coverage]] U1 and U2 and `records/unit-lane.md` UL-01 (`ffa8402`) route phases 29 and 30, check P, and a stub-candidate probe to this arc.
- measured: the arc moved, verdict RESCOPE. `tools/test/run-tests.sh:45-46` sets `CC` from `CHIRALITY_COMPILE`, and the file holds no `export`. `tools/test/encoding.sh:77-78` and `tools/test/recording.sh:109-110` read `CC` and fall back to `bin/chirality-bin`; neither contains `CHIRALITY_COMPILE`. U1 widens AL1 with a ⚑ as its first named instance. U2 was already closed at `16afd16` (2026-09-29): check P reads the override's name from `bin/chirality:55-59` and holds every `tools/test/*.sh` that names `bin/chirality-bin` to it, `tools/ledger-lint/ledger-lint.py:880-925`. By that rule P reports both scripts, so the repair that clears P is the scripts reading `CHIRALITY_COMPILE`; exporting `CC` alone leaves P red. The stub-candidate probe of [[verification-coverage]] §3 is rostered nowhere and opens as AL10, requirement 1, `open`. Ten rows. Drift: the coverage map's U2 at `:320` still reads as owed and cites P at `:819-850`, which is check M today; `docs/arcs/enforcement-arc.md` carries the routing items at `:660-661`.
- evidence: `docs/arcs/baseline-alignment-arc.md:74-76`, `:86`, `:96-103`, `:107`, `:127-140`; `tools/test/run-tests.sh:45-46`; `tools/test/encoding.sh:77-78`; `tools/test/recording.sh:109-110`; `bin/chirality:55-59`; `tools/ledger-lint/ledger-lint.py:880-925`; `docs/definitions/verification-coverage.md:132`, `:319-320`; `records/unit-lane.md:16-23`; `docs/arcs/enforcement-arc.md:675-676`
- checked:  2026-10-01
- element:  `baseline-alignment/AL1`, `baseline-alignment/AL10`, both `open`, `unminted`

## Two principle obligations reach the spine's doc tier, 2026-10-01

### BA-47 presentability holds no row for P5.f or DP.b, and FE12 sends it a `ledger-lint` defect that is baseline-alignment's

- state:    FIXED
- claim:    `docs/arcs/presentability-arc.md` rostered six rows, `D1` to `D6`, all `open`. Queue FE12 (`.planning/DISPATCH-QUEUE.md:124`) sends it `ledger-lint` check AI dating rows by graft commits in a shallow clone; [[verification-coverage]] U4 (`:322`) sends it `prose-lint --regress` as an L3 gate; [[bug-classes]] P5.f (`:332`) and DP.b (`:380`) name [[goals/presentability]].
- measured: the arc moved, verdict RESCOPE. P5.f and DP.b each open a row under requirement 2: `D7`, every [[bug-classes]] and [[status-ledger]] row names its rung and no detector is filed as prevention (`PRINCIPLES.md:159-162`); `D8`, every design note below IMPLEMENTED carries the banner `docs/definitions/status-ledger.md:121-129` promises or its tense moves, with `D5` its spine instance. Requirement 2's observation reads only spine `BA-` rows, and that gap is flagged in the arc's coverage. FE12 belongs to another arc: `tools/ledger-lint/ledger-lint.py:2373-2374` reads `git log -1 --format=%cs`; no `tools/test/*.sh` runs `ledger-lint`, so `enforcement/N36` and [[goals/enforcement]] condition 4, which quantify over suite phases, do not reach it; its exit is [[goals/presentability]] condition 1's observation, which `baseline-alignment/AL9` rosters under requirement 4, where U2 sent check P. AL9 names no instance and this run leaves it as it stands. The 157-of-232 figure (`.planning/archive/enforcement-2026-10-01/orientation-2faa028.md:261`) was measured in a 50-commit clone; this clone is full, 1,251 commits, so it cannot be reproduced. U4 is an author call: no goal condition holds prose quality, and the arc's §5 is at the cap of six. Drift seen and left: `docs/arcs/README.md:170` reads "3 rows, none started"; the arc's resume prose counts 44 `BA-` rows, and there are 47.
- evidence: `docs/arcs/presentability-arc.md:55-56`, `:66-67`, `:79-82`, `:96-131`; `tools/ledger-lint/ledger-lint.py:2373-2374`; `.planning/archive/enforcement-2026-10-01/orientation-2faa028.md:261`; `.planning/archive/enforcement-2026-10-01/cascade-D-apparatus.md:13`; `docs/arcs/enforcement-arc.md:580`; `docs/goals/enforcement.md:45-53`; `docs/arcs/baseline-alignment-arc.md:95`; `records/author-calls.md:553`; `.planning/protocol/tone.md:132-133`; `docs/definitions/verification-coverage.md:157`, `:322`; `docs/definitions/bug-classes.md:332`, `:380`
- checked:  2026-10-01
- element:  `presentability/D7`, `presentability/D8`, both `open`, `unminted`

## Phase 12 reaches the candidate, 2026-11-18

### BA-48 Phase 12 judged the promoted binary under any candidate, and now builds under the compiler it names

- state:    FIXED
- claim:    `tools/test/test-floor.sh:22-24` at `ca71ea70`: each fixture is built through `bin/chirality`, so `CHIRALITY_COMPILE` puts the compiler under test beneath every row. PRB-175 measured the claim false on 2026-11-08; `docs/arcs/parts/baseline-alignment-AL11.md` probes P1 and P2 found the cause, the bounded run's child starting with envp `[NULL]`, so the child `bin/chirality` falls back to `bin/chirality-bin`.
- measured: `E313` built 2026-11-18 over `ca71ea70`, two files, no `lib/` edit and no promotion. The front end hands `compiler`, `stub` and `mutant-env` lines; `gtf-compile` and `gtf-check` write `CHIRALITY_COMPILE` into each child's `/bin/sh -c` command, Phase 71's form, the bounded run keeping its empty envp. Each run below went through `tools/contain/contain.sh -m 1024 -t 900`. Under the promoted binary Phase 12 reads `test-floor: 45 passed, 0 failed`, its 41 earlier rows the same labels and verdicts as the baseline, plus S1, S2, S3 and M-ENV (peak 72 MB). With `CHIRALITY_COMPILE` naming a two-line script that exits 1 it reads `3 passed, 42 failed`: S3, all 15 run rows, all 15 reject rows, all 7 punch rows and the four fixture mutants (their base rows red) fail; S1, S2 and M-ENV pass (peak 57 MB). The judge with the prefix dropped from both commands, run under the same stub, reads `42 passed, 3 failed`: every run, reject and punch row green again, which is PRB-175 restored, and S1 red on a 2,150,776-byte ELF built by `bin/chirality-bin`, S2 red on a check that answered OK (peak 90 MB). Inside the phase M-ENV is that judge, built by the front end and run through `gj-run-judge` in `mode stub`, killed on red set `[S1 S2]`.
- evidence: `prog/gate-test-floor.chiral` (`gtf-compile`, `gtf-check`, `gtf-s-rows`, `gtf-menv`); `tools/test/test-floor.sh`; `docs/arcs/parts/baseline-alignment-AL11.md` §2a, §6; `records/lenses/problems.md` PRB-175
- checked:  2026-11-18
- element:  `baseline-alignment/AL11`, `E313`, `built`

## A child compile's placement, re-read against AL13's probe, 2026-11-18

### BA-49 AL11 and AL1 reason that a judge's child compile stays under the judge's cgroup, and it leaves it

- state:    FIXED
- claim:    `docs/arcs/parts/baseline-alignment-AL11.md:147`, §5 Q2, and the umbrella at `docs/arcs/parts/baseline-alignment-AL1.md:260`: with no `CHIRALITY_CONTAINED` in the bounded run's empty envp, "a child `bin/chirality` re-enters `contain.sh` under the judge's cgroup, the safe direction". Shape A3 in both (`AL11:127-131`, `AL1:209-213`) counts the inherited variable telling a child to "skip its own containment" as a harm.
- measured: the designs moved, verdict AMEND; E313's built behaviour holds. Trigger: `docs/arcs/parts/baseline-alignment-AL13.md` §2 P1, committed `d1548020` and reproduced by its audit at `d3d0ff1c` (§7). From a stand-in bounded group, `env -i … contain.sh -m 64 -- /bin/sleep 331` left only the nested shell in the stand-in. The payload sat in `/chirality-contain-7`, a root-level group, and was alive after `cgroup.kill` on the stand-in. FD-125 (`records/findings.md:4201`) pins that `cgroup.kill` reaches only its own subtree. So the parenthetical is false: the re-entered `contain.sh` takes the un-nested path at `tools/contain/contain.sh:71` and moves the compile out. The A3 harm is reversed: an inherited variable would have kept the compile in place under the parent's cap (AL13 P4), where the kill reaches it. Q2's disposition, "none through the spawn, `CHIRALITY_COMPILE` alone, written into the command", stands on its other ground: the one variable is named in the judge's source and no ambient authority passes. A3 stays rejected for `LD_PRELOAD`, `PATH` and the authority handed on unnamed. E313 owes no change. The escape predates it, since Phase 12's judge spawned `bin/chirality` with an empty envp before E313 (`AL11` §2a). E329 (`docs/elements/specs/E329-contain-nested-by-cgroup-SPEC.md`, specced) closes the escape in `contain.sh` for every caller by reading nesting from `/proc/self/cgroup`, with E313's commands unchanged. AL13 Shape B, carrying the variable across the spawn, was rejected there, so no judge edit is owed either. Until E329 lands the escape stands at HEAD for Phase 12's and Phase 71's children, and AL13 owns it. Each correction sits beside the old text as a `⚑` note on the same line, so no cited line moved. Prior art: cgroup v2's subtree-scoped kill and the hierarchical charge are pinned (FD-125 and its guide, LXCGROUPV2:512-513). GNU make's jobserver handle in `MAKEFLAGS`, an environment nesting signal lost when a recipe clears the environment, and systemd's `sd_pid_get_unit`, which reads placement from the cgroup path, are unpinned (`grep -i 'jobserver\|sd_pid_get_unit' records/findings.md`, 0 hits). This verdict does not lean on either. Bazel's strict action env, which AL11's prior art leans on, stays owed as before. No probe was re-run. The AL13 scratch outputs (`al13/p1.err`, `al13-audit/probe.out`) were read.
- evidence: `docs/arcs/parts/baseline-alignment-AL11.md:131`, `:147`; `docs/arcs/parts/baseline-alignment-AL1.md:213`, `:260`; `docs/arcs/parts/baseline-alignment-AL13.md` §2 P1 and P4, §5 Q1 and Q7, §7; `tools/contain/contain.sh:71`, `:116`; `bin/chirality:43`; `docs/elements/specs/E329-contain-nested-by-cgroup-SPEC.md` §5; `records/findings.md:4201`
- checked:  2026-11-18
- element:  `baseline-alignment/AL11`, `E313`, `built`

## A judge's child compile stays in the judge's group, 2026-11-18

### BA-50 a judge's child compile left the judge's group and waited for admission inside the judge's deadline, and now execs in place under the judge's cap

- state:    FIXED
- claim:    `tools/contain/contain.sh:29-30` at `1ec027d3`: inside a contained run `CHIRALITY_CONTAINED` is set and a nested call execs COMMAND directly. A child of `gj-run` starts with an empty envp, so Phase 12's and Phase 71's front-door children lost the variable, left the judge's bounded group for a root-level `chirality-contain-<pid>` group, waited there for their own admission inside the judge's deadline, and wrote `contain.sh:` lines into the stderr the judge reads (PRB-223, `docs/arcs/parts/baseline-alignment-AL13.md` §2 P1, P3, P5).
- measured: `E329` built 2026-11-18 over `1ec027d3`, no `lib/` edit and no promotion. `contain.sh` gains one line after its variable test: when the `0::` path of `/proc/self/cgroup` lies under `/chirality-contain-*` it exports the variable and execs in place. Each phase below ran alone under the worktree's `tools/contain/contain.sh -m 1024 -t 900`, registration at `-m 3072`. Baseline: Phase 12 `test-floor: 45 passed, 0 failed`, peak 73 MB; Phase 71 `12 passed, 0 failed`, peak 425 MB; Phase 116 `guard-audit: 56 passed, 0 failed`, peak 668 MB; registration `25 passed, 0 failed`, peak 1595 MB. With the line alone Phase 12 read 45/0 at peak 743 MB, the compiles now charged inside the group, and Phase 71 12/0 at 426 MB. Run bare, `test-floor.sh` and `i64-str.sh` each contained themselves at the 3072 MB default and printed one exit line (45/0 at 742 MB, 12/0 at 426 MB). After the judge's group 4: Phase 12 `test-floor: 49 passed, 0 failed`, groups compiler 3, run 15 (2 known), reject 15, punch 7 (7 known), nesting 2, mutants 7, peak 744 MB, one `contain.sh:` line in the log where the baseline carried two (MR's first diagnostic had been contain's exit line); Phase 71 12/0; Phase 116 56/0; registration 25/0. C1's payload read `0::/chirality-contain-<n>/chirality-run-…`, under the judge's group. Under load, beside `contain.sh -m 2048 -t 1200 -- sleep 1150` with the phase at `-m 3072`, a bare `contain.sh -m 1024 -w 0 -- /bin/true` exited 125 (6,841 MB available, 4,971 MB claimable), and Phase 12 read 49/0 and Phase 71 12/0. The sleeper was ended through its group's `cgroup.kill`. Handing the judge M-NEST's copy as `contain` reddens C1 alone of the two rows; M-ALL's reddens C2 alone; a mutant line naming the unmutated script reads M-NEST red as a survivor; an empty line reads each row red. After every run no `chirality-contain-*` group and no probe process remained.
- evidence: `tools/contain/contain.sh` (the line after the variable test, header); `tools/test/test-floor.sh`, `tools/test/i64-str.sh`; `prog/gate-test-floor.chiral` (`gtf-c-run`, `gtf-cg`, `gtf-c1`, `gtf-c2`, `gtf-c-mut`, `gtf-groups`); `docs/elements/specs/E329-contain-nested-by-cgroup-SPEC.md` §4; `records/lenses/problems.md` PRB-223
- checked:  2026-11-18
- element:  `baseline-alignment/AL13`, `E329`, `built`
