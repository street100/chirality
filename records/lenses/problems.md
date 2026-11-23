

### PRB-01 the `check` CLI gate never exercises an emit-stage refusal

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    source
- about:    tools/test/check-cli.sh
- claim:    the header of the gate says the cases "pin that it ACCEPTS well-typed source and REFUSES ill-typed source", and that a checker which only ever says OK is not a checker.
- measured: RE-MEASURED 2026-09-06: unchanged, and the residue the 2026-09-06 partial re-run left is settled. `bash tools/test/check-cli.sh` reads **12 passed, 0 failed**, exit 0: the 7 assertions this row counted plus 5 mutant rows added 2026-09-05, so the CASE list is still the same 7 and the gate grew only by falsifiers. Read case by case, the 4 negatives are `linear cap used twice` and `linear cap dropped` (both wanting `linear binder usage mismatch`), `arity / type mismatch` (wanting `type mismatch`) and `unknown name`. All three messages are produced in `lib/typing/diag.chiral`, at `:364`, `:359` and `:419-423`, which is the typing front end. **Zero of the 4 reaches an emit-stage refusal**, so the claim holds in full and the row stays OPEN.
- evidence: re-runnable: `bash tools/test/check-cli.sh` reads 12 passed, 0 failed and exits 0; its 4 negative cases are `tools/test/check-cli.sh:68-79`. `grep -n 'linear binder usage mismatch\|"type mismatch\|"unknown name' lib/typing/diag.chiral` puts all three refusal messages in the typing diagnostics. `tools/test/check-cli.sh`, `lib/typing/diag.chiral`
- checked:  2026-09-06
- owner:    `baseline-alignment/AL1`, homed 2026-11-18 by the minor-hole triage; was none
- from:     BA-04

### PRB-02 three failure classes collapse into one exit code

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    source
- about:    lib/lowering/compile-all.chiral
- claim:    `bin/chirality check FILE` is documented as "type-check (compile, discard the ELF)".
- measured: RE-MEASURED 2026-09-06: unchanged. `lib/lowering/compile-all.chiral` still maps all three failure classes onto one constructor: `fr-err` at `:21`, `br-err` at `:24` and `elf-err` at `:42`, each becoming `ca-err`. `prog/compiler.prog` maps every `ca-err` to exit 1, so a parse failure, a lowering failure and an emit failure are indistinguishable to a caller reading the exit code.
- evidence: re-runnable: `grep -n 'fr-err\|br-err\|elf-err' lib/lowering/compile-all.chiral` returns `:21`, `:24`, `:42`, each mapping to `ca-err`. `lib/lowering/compile-all.chiral`
- checked:  2026-09-06
- owner:    `baseline-alignment/AL2`, homed 2026-11-18 by the minor-hole triage; was none
- from:     BA-05

### PRB-03 `cmd_check` greps blob source text for the entry def

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    source
- about:    bin/chirality-resolve.sh
- claim:    `bin/chirality-resolve.sh` documents this exact bug class as fixed for imports: a bare grep makes a doc comment that merely mentions an import form into a dependency, and the authoritative provider parses real s-expressions instead. Its own header comment is the proof.
- measured: `cmd_check` does `grep -q '(def compile-main' "$blob"` before appending a trivial entry. Same bug class, unfixed. LATENT rather than live: `grep -rn '(def compile-main' lib prog tools bin` returns 20 hits and every one is a real top-level definition at column 0. No file in the tree currently carries the string inside a comment or a string literal. A comment mentioning the form would suppress the appended entry and make the check fail on a file that has no entry.
- evidence: `bin/chirality:171-172`, `bin/chirality-resolve.sh:94-98`
- checked:  2026-09-01
- owner:    `baseline-alignment/AL2`, homed 2026-11-18 by the minor-hole triage; was none
- from:     BA-07

### PRB-04 testing-floors still lists the cut external floors

- state:    FIXED
- author:   unreviewed
- note:     none
- level:    doc
- about:    docs/definitions/testing-floors.md
- claim:    `docs/definitions/testing-floors.md` lists a rocq floor invoked as `chirality test-rocq`, GATING on well-formedness, and a python oracle floor invoked as `chirality test-python`, ADVISORY.
- measured: RE-MEASURED 2026-09-06: **the claim no longer holds and the row closes.** `docs/definitions/testing-floors.md` was rewritten against the live tree on 2026-09-04 at `53c3d3a`. Both floor rows now read `CUT 2026-09-01` in the Command column with `none` in the Gates? column (`:70-71`), and a banner at `:10-20` states that `rocq/`, `scaffold/` and every `chirality/*.py` are absent from the tree and that `chirality test-native`, `chirality test-rocq`, `chirality test-python` and `chirality verify` name nothing. `test-rocq` and `test-python` now occur exactly once each in the whole file, inside that banner. `bin/chirality:210-219` dispatches `compile`, `run`, `check`, `test` and `help` and nothing else, so the note and the dispatch agree. The doctrine the row rested on is untouched: a subcommand dispatching to a floor this tree lacks is a gate that cannot fail (`docs/definitions/working-discipline.md`).
- evidence: re-runnable: `grep -c 'test-rocq' docs/definitions/testing-floors.md` returns 1 and `grep -c 'test-python'` returns 1, both hits being the banner that says the command names nothing. `grep -c 'CUT 2026-09-01' docs/definitions/testing-floors.md` returns 2, one per cut floor row. `docs/definitions/testing-floors.md:10-20`, `:70-71`, `bin/chirality:210-219`
- checked:  2026-09-06
- owner:    none
- from:     BA-08

### PRB-05 the fixture count is off by 44

- state:    FIXED
- author:   unreviewed
- note:     none
- level:    doc
- about:    docs/decisions/decision-scope.md
- claim:    `docs/decisions/decision-scope.md`'s state table says `tools/test/samples/` holds 98 files.
- measured: RE-MEASURED 2026-09-06: **the document this row names never carried the figure, and no live document carries a fixture count now, so the row closes.** `docs/decisions/decision-scope.md` is 84 lines and holds no state table: `grep -c '98'` returns **0** and `grep -c 'samples'` returns **0**, and both returned 0 at the note's first commit too. The 98 came from the dissolved root `HANDOFF.md`, whose state table read `| fixtures | tools/test/samples/ 98 files |` from `ca8b3e7` (2026-08-31). `1c2dd3d` (2026-09-01) dissolved that file and carried only the SCOPE sentence and its three consequences into `decision-scope.md`; the fixtures row went with the rest of the state table and was dropped. The citation `decision-scope.md:57` therefore named the wrong home the day it was written. The count moved as well: `ls tools/test/samples/ | wc -l` reads **62** today, 61 `.prog` files plus the `_wip/` directory, against the **54** this row measured on 2026-09-01. The C-leg drop at `d0c5dd5` stands as history. Nothing in the tree is off by 44. ⚑ One trace survives in a document this row may not edit: `docs/arcs/baseline-alignment-arc.md:127-129` still lists `BA-09` as next work, still attributes the 98 to `decision-scope.md`, and still gives the live count as 54. Reported and left standing.
- evidence: re-runnable: `grep -c '98' docs/decisions/decision-scope.md` and `grep -c 'samples' docs/decisions/decision-scope.md` both return 0. `ls tools/test/samples/ | wc -l` returns 62. `git show ca8b3e7 | grep 'fixtures'` shows the state-table row that held the 98 and `git show 1c2dd3d --stat` shows the file that held it leaving the tree. `docs/decisions/decision-scope.md`, `docs/arcs/baseline-alignment-arc.md:127-129`, commits `ca8b3e7`, `1c2dd3d`, `d0c5dd5`
- checked:  2026-09-06
- owner:    none
- from:     BA-09

### PRB-06 `.profile` is a documented kind with no instance

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    source
- about:    MAP.md
- claim:    `MAP.md` lists `.profile` as one of five extensions, "a named frozen port set", and excludes it from import probing because "a profile names a module set, which the build consumes and nothing imports". `bin/chirality-resolve.sh` repeats the reason: "the BUILD consumes it".
- measured: RE-MEASURED 2026-09-05, unchanged: `find . -name '*.profile'` outside `.git` returns nothing. Zero files. Grepping `bin/` and `tools/test/run-tests.sh` for `.profile` returns three hits and all three are the prose that excludes it from probing. Nothing in the build reads one. The `(profile ...)` form that is actually used is a top-level clause inside a `.chiral` file, parsed at `lib/surface/parse.chiral:717`, which is a different thing from the extension. RE-VERIFIED 2026-09-07 after `MAP.md` gained a `docs/translations/` row: the insertion lands at `:144`, below both cited lines, and `MAP.md:12` and `:23` read exactly as quoted. Substance unchanged.
- evidence: `MAP.md:12`, `MAP.md:23`, `bin/chirality-resolve.sh:51`, `lib/surface/parse.chiral:717`
- checked:  2026-09-07
- owner:    `baseline-alignment/AL4`, homed 2026-11-18 by the minor-hole triage; was none
- from:     BA-10

### PRB-07 "The two binaries" names one binary and one shell script

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    doc
- about:    MAP.md
- claim:    `MAP.md` has a section titled "The two binaries" naming `bin/chirality` as the CLI front door and `bin/chirality-bin` as the compiler.
- measured: `git ls-files bin/` returns three files. `bin/chirality` is a bash script, `bin/chirality-resolve.sh` is a bash library, and `bin/chirality-bin` is the one committed binary. RE-MEASURED 2026-09-05: **12** top-level `.prog` roots under `prog/` and **102** `.prog` files in total. ⚑ The 6 and the 96 this row carried were taken 2026-09-01 and both grew; the shape it names did not change. `bin/chirality` has no `build` subcommand: the build-new, test, promote rule lives only as prose in CLAUDE.md. RE-VERIFIED 2026-09-07 after `MAP.md` gained a `docs/translations/` row: the insertion lands at `:144`, below the cited span, and `MAP.md:89-92` still carries `The two binaries` with both entries. Substance unchanged.
- evidence: `MAP.md:89-92`, `bin/chirality:210-219`
- checked:  2026-09-07
- owner:    `baseline-alignment/AL5`, homed 2026-11-18 by the minor-hole triage; was none
- from:     BA-11

### PRB-08 four of six top-level roots have the identical 58-module closure

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    source
- about:    prog/paren-audit.prog
- claim:    `prog/` is "what chirality ships, as distinct from what it is".
- measured: RE-MEASURED 2026-09-06 and **the shape has changed: the four are no longer identical.** Counting `^(end-module "` markers per root: `test-runner` 65, `prose-lint` 63, and `wield`, `paren-audit` and `compiler` at 62 each. Twelve roots build in total, and the small ones are far below: `optimizer-census` 37, the three E185-E188 sweeps 27, `resolve` 15, `e196-encoding-sweep` 5, `e197-recording-sweep` 3. This row recorded four of six at an identical 58. **Three still coincide at 62**, so the concern holds in weakened form: a tool that ships the whole compiler closure misrepresents the architecture, and `binary-split/B1` owns it.
- evidence: re-runnable: `. bin/chirality-resolve.sh; for r in prog/*.prog; do chirality_blob_file "lib:prog" $r | grep -c '^(end-module "'; done`. `docs/arcs/binary-split-arc.md`
- checked:  2026-09-06
- owner:    `baseline-alignment/AL7`, homed 2026-11-18 by the minor-hole triage; was none
- from:     BA-16

### PRB-09 the reader collision was routed around locally

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    source
- about:    lib/module/resolve.chiral
- claim:    a fix in one module is the tree's fix.
- measured: RE-MEASURED 2026-09-06: unchanged. `lib/module/resolve.chiral` still carries `slurp-fd` (4 occurrences) and `lib/lowering/compile-all.chiral` still defines its own `read-fd-all` (1). The collision was routed around by a local rename rather than by giving the reader one home, which is `binary-split/B1`'s subject: a text tool cannot import the reader without importing the compiler.
- evidence: re-runnable: `grep -c slurp-fd lib/module/resolve.chiral` returns 4; `grep -c read-fd-all lib/lowering/compile-all.chiral` returns 1. `docs/arcs/binary-split-arc.md` row `B1`
- checked:  2026-09-06
- owner:    `binary-split/B1`, homed 2026-11-18 by the minor-hole triage; was none
- from:     BA-17

### PRB-10 a citation inside a source comment is read by no gate

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    source
- about:    lib/ports/ports.chiral
- claim:    checks G and R are the tree's line-citation gates.
- measured: RE-MEASURED 2026-09-07: **still true, the count held, and both gate citations drifted.** `lib/` and `prog/` comments carry **75** line-numbered citations across **35** files, the same figure taken 2026-09-06 and up from the 59 across 34 this row opened with. `check_g` moved from `:379` to `:407` and `check_r` from `:443` to `:471`, +28 lines each under the `Owed` class `d5b8fad` inserted at `:106`; `git diff d5b8fad^ HEAD` touches neither function body. Both still iterate `doc_tier()` at `:174`, which walks `docs/**/*.md` and nothing else, and both still require the citation inside a backtick code span, so not one of the 75 is read by any gate. AK, the one check added since this row was last measured, reads `records/author-calls.md` and widens the corpus by nothing.
- evidence: re-runnable: `grep -rhoE '[a-z0-9_/-]+\.(chiral|prog):[0-9]+' --include='*.chiral' --include='*.prog' lib/ prog/ | wc -l` returns 75, and the same with `-rl` returns 35. `tools/ledger-lint/ledger-lint.py:407` (check G), `:471` (check R), `:174` (`doc_tier`, the docs-only walk both use); commits `d5b8fad`, `e3ecd85`
- checked:  2026-09-07
- owner:    `baseline-alignment/AL3`, homed 2026-11-18 by the minor-hole triage; was none
- from:     BA-19

### PRB-11 294 doc citations name a path that does not exist

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    source
- about:    tools/ledger-lint/ledger-lint.py
- claim:    the migration is complete and the map records where each original went.
- measured: **RE-MEASURED 2026-09-07: the figure that matters held and the corpus gained two.** `ledger-lint --census` reports **4,655 line-numbered spans and 3,063 resolving to a file on disk**, so **1,592 do not resolve**, the same 1,592 measured 2026-09-06 against 4,653 and 3,061. Neither commit touched the instrument: the tool at `d5b8fad^` prints the identical census over this tree, and `git diff d5b8fad^ HEAD` leaves `_find_src` and `check_g` alone. `_find_src` drifted from `:369` to `:397`, +28 lines under the new `Owed` class at `:106`. The class is unchanged: pre-migration paths (`scaffold/lib/...`, `chirality/...`) and basenames whose file was deleted, which G and R skip by design so the gate stays silent on them. ⚑ `docs/goals/presentability.md:96-97` still states the 294 and LIM-06's 161 as live figures, in a document this row may not edit. Reported and left standing.
- evidence: re-runnable: `python3 tools/ledger-lint/ledger-lint.py --census` prints 4655 spans and 3063 resolving. The same run against `git show d5b8fad^:tools/ledger-lint/ledger-lint.py` prints the identical figures. `tools/ledger-lint/ledger-lint.py:397` (`_find_src`), `.planning/MIGRATION-MAP.tsv`, `docs/goals/presentability.md:96-97`; commits `d5b8fad`, `e3ecd85`
- checked:  2026-09-07
- owner:    `baseline-alignment/AL3`, homed 2026-11-18 by the minor-hole triage; was none
- from:     BA-20

### PRB-12 34 citations under `docs/examples/` are stale, and repointing them is a policy call

- state:    FIXED
- author:   unreviewed
- note:     none
- level:    source
- about:    tools/ledger-lint/ledger-lint.py
- claim:    worked examples are the design rationale for an element and are kept as written.
- measured: **FIXED, measured 2026-09-06.** `ledger-lint --only G,R` reports **0 and 0**. This row recorded 17 and 17, every one under `docs/examples/`, and asked whether repointing them was a policy call. They are gone, so the policy question is moot: nothing under `docs/examples/` fails either check today.
- evidence: re-runnable: `python3 tools/ledger-lint/ledger-lint.py --only G,R` reports 0 and 0. `docs/decisions/decision-scope.md:194`
- checked:  2026-09-06
- owner:    none
- from:     BA-22

### PRB-13 check A reads a module key as a filesystem path

- state:    FIXED
- author:   unreviewed
- note:     none
- level:    source
- about:    tools/ledger-lint/ledger-lint.py
- claim:    check A is "ledger evidence paths exist".
- measured: **FIXED, measured 2026-09-06.** `ledger-lint --only A` reports **0 issues**. This row recorded 5, every one a module key rather than a path: `surface/pretty`, `typing/pretty`, `surface/parse`, `typing/`. `is_pathish` accepted any token containing a slash and `resolve` then tested `ROOT/surface/pretty`, which is nowhere. The check no longer reads a module key as a filesystem path.
- evidence: re-runnable: `python3 tools/ledger-lint/ledger-lint.py --only A` reports 0. `tools/ledger-lint/ledger-lint.py:64` (`is_pathish`), `docs/definitions/status-ledger.md:66`, `:68`
- checked:  2026-09-06
- owner:    none
- from:     BA-23

### PRB-14 a pure `->` function performs an effect and is accepted

- state:    FIXED ⚑ 2026-11-18: the membrane is built: a `->` def calling `put` is refused `load: effectful application at a pure seat (use => not ->)`, rc 1 (`enforcement/N26`, `E171`); re-run 2026-11-18 by the minor-hole triage
- author:   unreviewed
- note:     none
- level:    source
- about:    lib/typing/effects.chiral
- claim:    `PRINCIPLES.md:62` "One atom with no exemptions" and `:89` "the port-check is the type-check". The membrane separates pure `->` from effectful `=>`.
- measured: `(declare pure-syscall (-> I64 Unit))` whose body calls `put` (declared `(extern put (=> Str Unit))` in `lib/ports/stdio.port:11`) passes `chirality check` and writes to stdout when run. A three-deep all-`->` chain does the same. What the arrow does enforce is nominal type identity: passing an `=>` value where `->` is demanded is `load: type mismatch`. So the arrow is a type tag, not a membrane. `typing/effects.chiral` holds three refusing rules; its two importers are both dead through `lib/module/sig-driver.chiral`, which has zero importers, and `typing/effects` is not in the 58-module compiler closure. README, `status-ledger` and `docs/banks/effect-and-alarm.md` disclose this accurately; `PRINCIPLES.md` does not. ⚑ Re-measured 2026-09-04: the closure is 60 modules, grown by `typing/totality` and `typing/totality-check`, and `typing/effects` stays outside it. `grep -rn 'module/sig-driver' lib/ prog/` still returns no import, so the two dead importers are dead by the same route. The row is unchanged apart from the count.
- evidence: `lib/typing/effects.chiral`, `lib/module/sig-driver.chiral`, `lib/ports/stdio.port:11`, `PRINCIPLES.md:62`, `:89`
- checked:  2026-09-04
- owner:    none
- from:     BA-24

### PRB-15 the TAL floor check is unreachable from the compile path

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    source
- about:    lib/lowering/tal/check.chiral
- claim:    the tree lowers through typed assembly before machine code.
- measured: RE-MEASURED 2026-09-06: still true. `ck-prog` and `ck-block` appear only inside `lib/lowering/tal/check.chiral` itself, 3 occurrences there and zero anywhere else under `lib/`. The TAL IR is on the compile path, `compile-emit` importing `lowering/tal/reify` and `lowering/x64/emit`, and the check over that IR is reached by nothing. ⚑ `check.chiral` has since ENTERED the compiler closure (PRB-70), so the module is compiled in while its entry point stays uncalled: the SEEDED rung exactly.
⚑ **STILL TRUE, and it now has a definition and an owner, 2026-09-08.** Re-measured today: `ck-prog` and `ck-block` resolve only inside `lib/lowering/tal/check.chiral`, and `ck-fn`'s single caller outside that module is the gate probe `prog/optimizer-census.prog:78`. ⚑ **What changed is what would satisfy it.** `docs/decisions/decision-preserve-check.md` settles that `ck-prog` is neither rung of a preserve-check, because both its arguments are target-level ([[records/findings]] FD-20), so giving it a call site is a smaller thing than this row's title suggests and does not discharge the floor. `enforcement/N8` carries the call site and `enforcement/N13` carries the rung. ⚑ **This row's own `evidence:` already named `enforcement/N8` before the roster row existed to be named.**
- evidence: re-runnable: `grep -rn '(ck-prog\|(ck-block' --include='*.chiral' lib/` returns hits only in `lowering/tal/check.chiral`. `enforcement/N8`
- checked:  2026-09-06
- owner:    enforcement/N8
- from:     BA-26

### PRB-16 strict positivity accepts a nullary mutual cycle

- state:    FIXED
- author:   unreviewed
- note:     none
- level:    source
- about:    lib/surface/data.chiral:181-515, the walk over each declaration's strongly connected component
- claim:    strict positivity is enforced; the row reads `Built - ENFORCED`.
- measured: two mutually-referencing nullary datatypes are accepted, compile, and diverge at run time. The variance walk at `lib/surface/data.chiral:270`, `:284` (⚑ `b6a0dae0`'s lines; `E7` rewrote the walk, now `:282-317` with `walk-args` at `:318`) recursed into a type constructor's arguments only, and a nullary type constructor has none, so the negative occurrence is never visited. This is a false ENFORCED row rather than a stale one: the check runs and returns the wrong answer. **2026-11-06:** a second miss, a field type written under `the`, is PRB-134.
- evidence: `tools/test/samples/e7_reject_mutual_arrow_cycle.prog`, refused by Phase 12; Phase 81 rows R-m1 to R-m5 (`tools/test/samples/e7/`); `lib/surface/data.chiral:282-317`, `:396-468` ⚑ *these lines cited `b6a0dae0`'s `data.chiral:247-294`, `:270`, `:284`, the code `E7` rewrote*
- checked:  2026-11-08
- owner:    `E7`, built, Phase 81 its gate (CK16's half folded in; E79 stays built). Before: E07 and E79, jointly ⚑ *2026-11-07, `CK42`'s DESIGN audit: mutual negative data is still accepted (v3); a closed divergent term in a type exhausts the checker (v3b, killed at 600 MB); the same term in a case arm on a parameter checks today because `stuck` never evaluates the arm (v3c), and once `CK42` compares arms it does not finish. So `CK14` lands before `CK42`.* ⚑ *Wider than its title, measured by the `CK14` revisit (`records/checker-core.md` CK-13): every cycle whose negative occurrence is written as a sibling's name is missed, a nullary or parametric sibling, in any order, at any length, because the walk targets one name (`lib/surface/data.chiral:188`, `:194`). `CK14` reopened to `open`.* ⚑ *2026-11-08: FIXED by `E7` at `df2fb833`, gated by Phase 81 (`tools/test/positivity.sh`), 35/0.*
- from:     BA-27

### PRB-17 refinement bounds wrap at the I64 extremes

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    source
- about:    lib/typing/refine.chiral
- claim:    a refinement that cannot be inhabited is refused.
- measured: **RE-RUN 2026-09-06 against a fixpoint binary and CONFIRMED exactly.** `(def bad (refine I64 (> 9223372036854775807)) 0)` passes `chirality check` at exit 0. The same file at `9223372036854775806` and at `10` both fail with `load: cannot prove refinement`. So the bound wraps at the I64 maximum: the one value that should be impossible to satisfy is the one the checker accepts.
- evidence: re-runnable: `printf '(def bad (refine I64 (> 9223372036854775807)) 0)' > /tmp/t.chiral && ORIG_DIR=/tmp bin/chirality check /tmp/t.chiral` exits 0; the same at `...806` exits 1. `lib/typing/kernel.chiral`, `lib/typing/refine.chiral`
- checked:  2026-09-06
- owner:    E09
- from:     BA-28

### PRB-18 profile requirements are not checked against providers

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    doc
- about:    docs/banks/profile.md
- claim:    a profile is a frozen conformance contract; `MAP.md` sorts `.profile` as a kind and `docs/banks/profile.md` describes requirement checking.
- measured: RE-RUN 2026-09-05 against `bin/chirality-bin` at its fixpoint (C1 == C2 == the tracked binary, 1,241,464 bytes). **Four cases, all exit 0.** A file holding only `(target Svc (require run (-> I64 I64)))` with no `run` anywhere: OK. With `run` at the declared type: OK. With `run` at `(-> I64 I64 I64)`, an arity mismatch: OK. With `run` as a bare `I64`: OK. So the requirement is checked against nothing at all, which is stronger than the original reading. It emits too: the same file plus `(def compile-main (-> I64 I64) (lam (n) 42))` compiles to a 33,144-byte ELF that runs and exits 42.
- evidence: re-runnable: `printf '(target Svc (require run (-> I64 I64)))
(def run I64 7)' > /tmp/t.chiral && ORIG_DIR=/tmp bin/chirality check /tmp/t.chiral` exits 0. `docs/banks/profile.md`, `MAP.md:5`, `tools/test/profile-target.sh` (phase 4, which tests parsing and not conformance)
- checked:  2026-09-05
- owner:    `baseline-alignment/AL8`, homed 2026-11-18 by the minor-hole triage; was none
- from:     BA-29

### PRB-19 the file kind is never checked

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    source
- about:    MAP.md
- claim:    `MAP.md:5` "the resolver checks it" and `:37-40` the kind is "checked by the loader". The extension is the kind.
- measured: RE-RUN 2026-09-05 against the fixpoint binary. **Both hold.** A `.port` file carrying `(porttype Cap)`, an `extern`, and `(def illegal-in-a-port (-> I64 I64) (lam (n) n))` passes `chirality check` at exit 0, against `MAP.md:12` which fixes a `.port` as "declarations only, zero lambdas". A `.manifest` whose defs are a lambda and a call passes check, compiles, and the ELF runs at exit 7, against `MAP.md:14` and `:35-40` which fix a manifest as every `def` body a literal value with no `lam` and no computation. Neither the resolver nor the loader implements a kind check.
- evidence: re-runnable: `printf '(def computed (-> I64 I64) (lam (n) n))
(def compile-main (-> I64 I64) (lam (n) (computed 7)))' > /tmp/t.manifest && ORIG_DIR=/tmp bin/chirality compile /tmp/t.manifest && /tmp/t` exits 7. `MAP.md:5`, `:12`, `:35-40`, `bin/chirality-resolve.sh`, `lib/module/loader.chiral`
- checked:  2026-09-05
- owner:    `enforcement/N46` (the `.port` half; the `.manifest` half is `file-types/K1`), homed 2026-11-18 by the minor-hole triage; was none
- from:     BA-30

### PRB-20 a bank refutes a real gap with a command that does not exist

- state:    FIXED
- author:   unreviewed
- note:     none
- level:    doc
- about:    docs/banks/profile.md
- claim:    `docs/banks/profile.md:246` cites `chirality verify` to argue that the profile conformance gap is already covered.
- measured: RE-MEASURED 2026-09-07: FIXED, and the cited line drifted. `f4364d3` (2026-09-04, "profile bank: there is no verify, and the conformance check it named is gone") rewrote Shard G. The bank's one bare `chirality verify` now sits at `docs/banks/profile.md:198` inside a build-state marked "partly present, corrected 2026-09-04" that records the absence and repoints at `chirality check FILE` (`:161`). The cited `:246` region now carries a cross-cut naming the `chirality-verify` requirement type, a hyphenated name in the profile language and no subcommand. The floors half moved with it: `docs/definitions/testing-floors.md:10-18` was rewritten 2026-09-04 into a note stating that `chirality test-native`, `chirality test-rocq`, `chirality test-python` and `chirality verify` name nothing, `rocq/` is still absent, and the table now carries a single GATING row which reaches `chirality test`. So the bank no longer refutes the gap. The wider count is not this row's: 29 bare uses of the phantom subcommand survive across `docs/`, `bin/`, `lib/`, `prog/` and `tools/`, one of them the bank's own corrective sentence, and `presentability/D3` owns retiring them.
- evidence: re-runnable: `grep -n 'chirality verify' docs/banks/profile.md` returns one hit at `:198`, the corrective sentence; `grep -n 'test-rocq' docs/definitions/testing-floors.md` returns only `:16`, inside the note that says the name resolves to nothing; `grep -c GATING docs/definitions/testing-floors.md` returns 1
- checked:  2026-09-07
- owner:    none
- from:     BA-31

### PRB-21 23 reject fixtures are skipped rather than asserted

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    source
- about:    tools/test/run-tests.sh
- claim:    the suite reports 303 assertions, 0 failed, and the `*_reject_*` fixtures exist to prove the compiler refuses what it should refuse.
- measured: RE-MEASURED 2026-09-06: still true, and the citation moved. `tools/test/run-tests.sh:179` reads `case "$rb" in *_reject_*) r_skip=$((r_skip+1)); continue ;; esac`, so phase 7 counts every reject root as skipped instead of asserting that it fails. The line was `:174` when this row was written.
- evidence: re-runnable: `grep -n '_reject_' tools/test/run-tests.sh` returns the skip at `:179`
- checked:  2026-09-06
- owner:    `baseline-alignment/AL8`, homed 2026-11-18 by the minor-hole triage; was none
- from:     BA-32

### PRB-22 33 of 50 port crossings take no capability

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    doc
- about:    records/baseline-alignment.md
- claim:    every crossing is capability-mediated.
- measured: 33 of the 50 `extern` declarations under `lib/ports/` take no capability argument. `write-fd 1 <bytes>` writes to stdout while holding nothing. `mmap`, `mprotect`, `signal`, `socketpair` and `open-rw` are in the same list. The ports floor is a naming and routing boundary, which BA-12 records from the byte-cost side; this row is the authority side.
- evidence: `lib/ports/*.port`
- checked:  2026-09-01
- owner:    `enforcement/N29`, homed 2026-11-18 by the minor-hole triage; was none
- from:     BA-33

### PRB-23 `Clock` and `Timer` are uninhabited

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    source
- about:    lib/runtime/supervisor.chiral
- claim:    `lib/ports/clock.port` types a clock discipline.
- measured: every extern in the port consumes a `Clock` or `Timer` and none produces one, and the port types have no constructor, so no program can obtain either. `lib/runtime/supervisor.chiral` is uncallable for the same reason. The discipline is vacuously satisfied: it cannot be violated because it cannot be used.
- evidence: `lib/ports/clock.port`, `lib/runtime/supervisor.chiral`
- checked:  2026-09-01
- owner:    `clock/TI1` (acquisition waits on `records/author-calls.md:754`), homed 2026-11-18 by the minor-hole triage; was none
- from:     BA-34

### PRB-24 `str-sub` reads past the end of its string and reports the read length

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    source
- about:    lib/prelude/prelude.chiral
- claim:    indexing is bounds-checked. `lib/prelude/string.chiral:14` asserts in a comment that "str-sub clamps, so a too-long prefix is just false", and `starts-with?` at `:17` is written against that clamp.
- measured: `str-sub : (-> Str I64 I64 Str)` is `(s start end)`, half-open, and does not clamp. `(str-len (str-sub "abc" 0 99))` returns `99`: a three-character source yields a ninety-nine-character result, so the primitive reads past the end of the buffer and reports the out-of-range length as the string's length. The comment at `:14` is false and `starts-with?` rests on it. `.planning/FINDING-str-sub-range-2026-08-31.md:12` additionally records `(str-len (str-sub "abc" 2 1))` as SIGSEGV exit 139; that half did NOT reproduce on the current `bin/chirality-bin` (exit 0), so either the finding predates a change or the crash needs a condition the one-liner does not supply. Only the unbounded read is carried here as measured. E176 owns `str-sub` range discipline per `docs/decisions/decision-lane-split.md`.
- evidence: `lib/prelude/prelude.chiral:83`, `lib/prelude/string.chiral:14`, `:17`, `.planning/FINDING-str-sub-range-2026-08-31.md:12`
- checked:  2026-09-01
- owner:    E176
- from:     BA-35

### PRB-25 the two E181 artifacts cite a file the consolidation deleted

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    doc
- about:    docs/examples/E181-pretty-term-doc.md
- claim:    a worked example and its SPEC are the design rationale for an element and are kept as written, so their citations resolve.
- measured: RE-MEASURED 2026-09-07: unchanged in shape, and the SPEC's three line citations drifted by one. `HANDOFF-DIAGNOSTICS-ARC.md` is still absent from the working tree and from `git ls-files`. Six citations of it survive, three per artifact. The example holds at `:188` (the blob-size quote), `:199` (a binding decision) and `:661` (the empty-`cmp` trap). The SPEC moved to `:455` (the status table and Lane A queue), `:466` (a promotion step) and `:682` (the chain and the arc's binding decisions), one line past the `:454`, `:465`, `:681` this row recorded, after `b08d94f` (2026-09-04) repointed sixteen other citations across nine docs and left these six alone. Still not repaired, and for the reason first recorded: both artifacts are frozen-rationale tier and `records/consolidation-handoff.md` §2 binds this class to record-do-not-chase, the same stance BA-22 takes for the other 34.
- evidence: re-runnable: `grep -c HANDOFF-DIAGNOSTICS-ARC docs/examples/E181-pretty-term-doc.md docs/elements/specs/E181-pretty-term-doc-SPEC.md` returns 3 and 3, and `git ls-files | grep HANDOFF-DIAGNOSTICS` returns nothing. `records/consolidation-handoff.md`
- checked:  2026-09-07
- owner:    `presentability/D9`, opened 2026-11-18 by the minor-hole triage; was none
- from:     BA-37

### PRB-26 eleven citations point into another repository's untracked working material

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    doc
- about:    docs/elements/catalog.md
- claim:    `records/consolidation-handoff.md` §3 called these dead citations — `.planning/METIS-PORT-SPEC.md` "present nowhere in the tree" and "four `.planning/scriba-examples/S1`–`S3` files that do not exist". The wider claim behind the consolidation is that a fresh clone can follow what a tracked document cites.
- measured: RE-MEASURED 2026-09-06: unchanged. `/workspace/manas/.planning/METIS-PORT-SPEC.md` is still on disk and the citations still point outside this repository, into another tree's untracked working material. A fresh clone of chirality alone cannot follow any of them.
- evidence: re-runnable: `ls /workspace/manas/.planning/METIS-PORT-SPEC.md` succeeds from this box and would not from a fresh clone. `docs/elements/catalog.md:222`, `docs/examples/E133-manas-core-types.md:37`
- checked:  2026-09-06
- owner:    `records/author-calls.md:189-191` (the METIS-PORT-SPEC re-grounding call, carried as FLAG 2 of `docs/arcs/orchestration-engine-arc.md`), homed 2026-11-18 by the minor-hole triage; was none
- from:     BA-38

### PRB-27 E173's SPEC mutant M3 is inert, because termination is not enforced

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    source
- about:    lib/typing/totality-check.chiral
- claim:    `docs/elements/specs/E173-total-matcher-SPEC.md` §5 carries M3, a mutant that makes `pd`'s `p-star` arm recurse into `(p-star q)` instead of a strict subterm, and asserts `chirality check` refuses it. The SPEC passed its audit at `4769cd2`, and `.planning/protocol/workflow.md` requires every gate row to name a mutant that is actually run.
- measured: RE-MEASURED 2026-09-06: unchanged. `tot-gate` (`lib/typing/totality-check.chiral:153-156`) reads `tot-demanded` over the composite's profile list first and answers `tot-proven` without classifying one def when no profile carries `(total)`. Its single call site is `lib/lowering/compile-front.chiral:371`. Measured over `prog/`: **zero** roots declare a `(profile ...)` clause at all, `prog/prose-lint.prog` among them, so M3 still observes divergence and the E173 gate row still passes by looking at nothing.
- evidence: re-runnable: `grep -l '(profile' prog/*.prog` returns nothing, and `sed -n '152,156p' lib/typing/totality-check.chiral` shows the `false` arm answering `tot-proven`. `lib/typing/totality-check.chiral`, `lib/lowering/compile-front.chiral`, `docs/elements/specs/E173-total-matcher-SPEC.md`
- checked:  2026-09-06
- owner:    E11 (wiring the classifier is E11's remaining work; no new element is owed)
- from:     BA-39

### PRB-28 prose-lint's per-line reporter runs a smaller check set than its counter

- state:    FIXED
- author:   unreviewed
- note:     none
- level:    source
- about:    tools/prose-lint/prose-lint.sh
- claim:    `tools/prose-lint/prose-lint.sh:85` states that "both the counter and the per-line reporter read through this same filter, so a worklist number and its lines agree". `.planning/protocol/tone.md` tabulates ten checks as what the tool enforces.
- measured: RE-MEASURED 2026-09-29: **the two paths now read one check table, so the row closes.** `_pass` at `tools/prose-lint/prose-lint.sh:101` holds the ten checks once, at `:107-116`. `_scan` (`:99`) reads its totals for `--summary`, `--worklist`, `--baseline` and `--regress`, and `cmd_lines` (`:186`) reads the same pass's per-hit records, each marked by the `gsub` that counted it and printed with its check name. The per-line form also dropped its 60-line display cap, so the header count and the printed lines agree. The DT-03 scratch file carrying `no state, no clock`, `Additionally,`, `In other words` and `myriad` printed `prose-lint: clean` and exited 0 before; it now prints the same four hits `--summary` reports, one per check, and exits 1. Per-check counts from the per-line form equal `--summary` on each of 27 sampled files and over `docs .planning .claude/skills` whole. `--summary` over the default scope is byte-identical before and after, so `.planning/PROSE-BASELINE.tsv` stands unregenerated and `--regress` prints the same 140 files before and after. `tools/test/matcher.sh` passes 20 of 20, G9 included. Fallout over the 67 doc-tier files `0851582..HEAD` touched, the author's five live files dropped: 14 hits the old per-line form never printed, 13 `parallel-no` and 1 `slop-word`, across 6 files. One file flips from clean to findings: `docs/arcs/parts/enforcement-N13.md`, 2 `parallel-no`.
- evidence: `tools/prose-lint/prose-lint.sh:81-150`, `:183-199`, `.planning/DOC-TOOLSET-REVIEW-2026-09.md` DT-03
- checked:  2026-09-29
- owner:    none
- from:     BA-40

### PRB-29 the SEEDED refinement row claims path-sensitivity, and a guard over two let-bound `I64`s leaves an obligation nothing discharges

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    source
- about:    docs/definitions/status-ledger.md
- claim:    `docs/definitions/status-ledger.md:155`, the SEEDED **Refinement types** row, claims path-sensitivity for I64 atoms over "a constant or a bare in-scope variable": *"a comparison-guarded branch learns the bound it proves"*.
- measured: RE-MEASURED 2026-09-06: **CONFIRMED, unchanged in substance, and the ledger citation has drifted 33 lines.** The SEEDED **Refinement types** row now sits at `docs/definitions/status-ledger.md:188`; `:155` holds a different row. Its text is verbatim what this row quotes, path-sensitivity over a constant and over a bare in-scope variable, with `a comparison-guarded branch learns the bound it proves`, and it still closes by recording that no phase exercises the refinement fragment. **The refusal reproduces in the fixture that surfaced it.** Substituting the inline spelling for the `max` call at `tools/test/samples/e173_matcher.prog:110` makes the file fail `bin/chirality check` at **exit 1** with `load: cannot prove refinement`, while the unmodified fixture passes at exit 0. Reduced to two parameters, `(def mx (-> I64 I64 I64) (lam (hi sz) (let ((hi2 (case (<i hi sz) (true sz) (false hi)))) hi2)))` fails identically, and the same `case` returned directly as the body of the `let` passes at exit 0, so FD-02's condition list holds unchanged. `lib/prelude/prelude.chiral:153` still declares `(def max (-> I64 I64 I64)` and the E173 fixture still routes through it. `lib/typing/refine.chiral` is unmoved. One workaround citation drifted: the e173 comment spans `:100-105` with `mx-go` at `:106-118`, where this row cited `:100-107`. `prog/paren-audit.prog:103-107` is exact. PRB-48 re-measured the two-line-minimum half of the same family on 2026-09-06 and confirmed it. The tension this row states is untouched, and FD-02's three coherent fixes still make it a blueprint before a patch.
- evidence: re-runnable: `grep -n 'Refinement types' docs/definitions/status-ledger.md` returns 188. A file holding `(import "prelude/prelude")` then `(def mx (-> I64 I64 I64) (lam (hi sz) (let ((hi2 (case (<i hi sz) (true sz) (false hi)))) hi2)))` fails `bin/chirality check` at exit 1 with `load: cannot prove refinement`; the same def with the outer `let` dropped, returning the `case`, passes at exit 0. `bin/chirality check tools/test/samples/e173_matcher.prog` exits 0, and the same file with `(max hi (length Thread ts1))` at `:110` rewritten to the inline `case` exits 1. `docs/definitions/status-ledger.md:188`, `lib/typing/refine.chiral`, `lib/prelude/prelude.chiral:153`, `tools/test/samples/e173_matcher.prog:100-105`, `:106-118`, `prog/paren-audit.prog:103-107`, `records/findings.md` FD-02
- checked:  2026-09-06
- owner:    `checker-core/CK48`, homed 2026-11-18 by the minor-hole triage; was none
- from:     BA-41

### PRB-30 the transport gap is stated in three names, and two of them stopped being externs

- state:    FIXED
- author:   unreviewed
- note:     none
- level:    source
- about:    docs/definitions/status-ledger.md
- claim:    `docs/definitions/status-ledger.md:149`, the orchestration-substrate row, gives the reason the substrate cannot run as `http-request` and `backend-open` having no entry in `lib/lowering/tal/crossing-wraps.chiral`. The owed table in `docs/goals/local-ai.md` adds `chat-open` and says the three have no runtime referent. `.planning/LOCAL-AI-ARC-REALIGNMENT.md` section 3A rests its whole first arc on that reading.
- measured: RE-MEASURED 2026-09-06: **every leg of this claim is repaired, the residue it left is closed, and the row stops being a defect.** The orchestration-substrate row has moved from `docs/definitions/status-ledger.md:149` to `:182`, and it no longer gives the crossing-table gap as its reason. It now records that `http-request` and `chat-open` are chirality defs over the socket caps since E130 and E131, that `backend-open` stays an extern and erases to `nb-id` under the E144 string carrier, and that every other extern under `lib/protocol/` and `prog/prapanca/` erases or crosses, citing `BA-42` and [[arcs/transport-arc]] by name. The owed table at `docs/goals/local-ai.md:116` carries the same correction, landed at `84fbcfb` on 2026-09-02. `.planning/LOCAL-AI-ARC-REALIGNMENT.md:10-17` carries an **Acted on 2026-09-02** banner naming `BA-42` as the corrected reading, over a section 3A body at `:64-65` that still reads the three-name gap. Every source measurement holds: `lib/protocol/http.chiral:437` and `:773`, `lib/lowering/tal/erase.chiral:123`, `prog/prapanca/backend.chiral:37`, and a grep of `lib/lowering/tal/crossing-wraps.chiral` for the three names returns **0**. ⚑ **The row's own conclusion, that no phase performs a model call, is refuted.** Phase 20 landed at `d7d7cfe` on 2026-09-02 as `tools/test/transport.sh`, dispatched at `tools/test/run-tests.sh:324`, and reads **`transport: 5 passed, 0 failed, 0 deferred`**: three hermetic and hard-gated rows, two endpoint-bound against `100.64.0.5:11434`, which answered. The floor is green at `assertions: 412 passed, 0 failed`, 93 roots, gate PASSED. `arcs/transport-arc` records `T1` built for the document repair and `T2` for the phase. ⚑ Two stale traces are left standing in documents this row may not edit, and are reported: `docs/definitions/status-ledger.md:194` still calls the three `Secret` externs the same shape as `http-request` and `backend-open` in the row above, which the row above has stopped describing, and `records/author-calls.md:210` still gives the transport arc's job as giving all three a runtime referent. ⚑ **The first of those two traces is closed, 2026-09-23.** The clause comparing the three `Secret` externs to `http-request` and `backend-open` is gone from the status-ledger row, which now reads that the custody slice type-checks and does not lower and cites the two gates that refuse it (`docs/definitions/status-ledger.md:195`). The second trace stands and its line number has drifted: `records/author-calls.md` has grown past 210 lines of other rows since this was written.
- evidence: re-runnable: `grep -n 'Orchestration substrate' docs/definitions/status-ledger.md` returns 182. `grep -c 'http-request\|backend-open\|chat-open' lib/lowering/tal/crossing-wraps.chiral` returns 0. `grep -n '(def http-request$\|(def chat-open$' lib/protocol/http.chiral` returns 437 and 773. `bash tools/test/transport.sh` exits 0 at `transport: 5 passed, 0 failed, 0 deferred`, with the two endpoint-bound rows deferring when `100.64.0.5:11434` is silent. `bash tools/test/run-tests.sh` exits 0 at `assertions: 412 passed, 0 failed`. `docs/definitions/status-ledger.md:182`, `:194`, `docs/goals/local-ai.md:116`, `.planning/LOCAL-AI-ARC-REALIGNMENT.md:10-17`, `:64-65`, `lib/lowering/tal/erase.chiral:123`, `prog/prapanca/backend.chiral:37`, `tools/test/run-tests.sh:324`, `records/author-calls.md:210`, commits `84fbcfb`, `d7d7cfe`
- checked:  2026-09-06
- owner:    none
- from:     BA-42

### PRB-31 S18 is recorded as owed in two documents and was built on 2026-08-23

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    source
- about:    docs/goals/local-ai.md
- claim:    the owed table in `docs/goals/local-ai.md` records the `Scriba` state record as a SPEC that exists and is unbuilt. `.planning/LOCAL-AI-ARC-REALIGNMENT.md` section 3B builds its scriba arc on the same reading and makes `S18` the first row.
- measured: RE-MEASURED 2026-09-06: **half closed. The goal file is repaired and the proposal is not.** `docs/goals/local-ai.md` has stopped recording the `Scriba` record as a specced and unbuilt owed row. The owed entry is now `Buffer list and switching, S19` at `:117`, and it states that the record gating it is BUILT, 2026-08-23, `prog/scriba/editor-state.chiral`, naming `BA-43` and [[arcs/scriba-arc]]. That landed at `84fbcfb` on 2026-09-02. What survives in that file is `:227`, which still argues the scriba half is unblocked because `S18` already has a SPEC, a sentence that reads as scheduled work. `.planning/LOCAL-AI-ARC-REALIGNMENT.md` section 3B at `:83-99` still makes `S18` the first row of its scriba arc, under the **Acted on 2026-09-02** banner at `:10-17` that names `S18` being unbuilt as `BA-43`, so the body is disclaimed and uncorrected. **The build measurement holds exactly.** `prog/scriba/editor-state.chiral:58` defines `(data Scriba ()`, three modules under `prog/` import it, and `.planning/SCRIBA-PRIMITIVE-CHECKLIST.md:106` still carries BUILT 2026-08-23 with `5a88be3` and `130062f` and every figure this row quotes: **78** signatures, **367** argument sites over **318** lines, **nine** threading shapes against the SPEC's one 11-parameter thread, net LOC **0** at 2,545 lines before and after, and the 155,291 to 132,287 byte fall of **14.8%**. ⚑ `docs/arcs/scriba-arc.md:42-45` and its roster row `scriba/S1` both say two documents carry `S18` as unbuilt. One does. That over-count sits in a document this row may not edit and is reported.
- evidence: re-runnable: `grep -n 'BUILT, 2026-08-23' docs/goals/local-ai.md` returns 117, the owed row that used to carry the record as unbuilt. `grep -n '(data Scriba' prog/scriba/editor-state.chiral` returns 58. `grep -rl 'scriba/editor-state' prog/ | wc -l` returns 3. `grep -n 'BUILT 2026-08-23' .planning/SCRIBA-PRIMITIVE-CHECKLIST.md` returns 106 and 327. `docs/goals/local-ai.md:117`, `:227`, `.planning/LOCAL-AI-ARC-REALIGNMENT.md:10-17`, `:83-99`, `docs/arcs/scriba-arc.md:42-45`, `:71`, commit `84fbcfb`
- checked:  2026-09-06
- owner:    scriba/S1
- from:     BA-43

### PRB-32 five documents cite `.gitignore:12` as excluding `.planning/`, and that file says the opposite

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    doc
- about:    docs/elements/README.md
- claim:    `docs/arcs/README.md`, `docs/elements/README.md:16`, `docs/arcs/presentability-arc.md`, `docs/definitions/status-ledger.md:67` and `docs/decisions/decision-dispatch-cadence.md:17` all cite `.gitignore:12` for the planning tier being excluded from git. Three of them draw doctrine from it: a fact written under `.planning/` forks per worktree, dies with it, and cannot be relied on by a second reader.
- measured: RE-MEASURED 2026-09-06: unchanged. `.gitignore:1` is still the banner "the agent tier is tracked", so the five documents citing `.gitignore:12` as the line excluding `.planning/` cite a line that says no such thing. `.planning/` has been tracked since 2026-09-01.
- evidence: re-runnable: `head -1 .gitignore` prints the agent-tier-is-tracked banner. `.gitignore`, `docs/decisions/decision-ai-tier.md`
- checked:  2026-09-06
- owner:    `presentability/D9`, opened 2026-11-18 by the minor-hole triage; was none
- from:     BA-44

### PRB-33 the lowered/skipped ratio is unmeasured, and `skip-reason` is not the mechanism

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    source
- about:    lib/lowering/upper/lower.chiral
- claim:    `records/lane-a-record.md` says a large fragment of the language never lowers, and that the lowered/skipped ratio is unmeasured.
- measured: RE-MEASURED 2026-09-06: unchanged. `skip-reason` and its neighbours appear only in `lib/lowering/upper/lower.chiral`, 6 occurrences there and none anywhere else under `lib/`. Nothing calls it, so the lowered-to-skipped ratio the compiler could report is still unmeasured.
- evidence: re-runnable: `grep -rc 'skip-reason' --include='*.chiral' lib/` returns a nonzero count only for `lowering/upper/lower.chiral`. `lib/lowering/upper/lower.chiral`
- checked:  2026-09-06
- owner:    E184
- from:     EN-01

### PRB-34 `optimize.chiral:250` is not the only `ck-fn` call site

- state:    FIXED
- author:   unreviewed
- note:     none
- level:    source
- about:    lib/lowering/upper/optimize.chiral
- claim:    `records/lane-a-record.md:149` says `lowering/upper/optimize` "holds the only `ck-fn` call in the tree, at `:250`".
- measured: RE-MEASURED 2026-09-06: the refutation holds and the sites moved. `(ck-fn ` now resolves to three places: `lib/lowering/upper/optimize.chiral:250` (the `re-check` this row was filed against), `lib/lowering/tal/check.chiral:303` inside `ck-fns`, which `ck-prog` folds over the program, and a comment at `lib/lowering/tal/sys-check.chiral:4`. So `optimize.chiral:250` was never the only call site, which is what this row established.
⚑ **FIXED 2026-09-08, and the claim had become false a second way.** `records/lane-a-record.md:165` still read `holds the only ck-fn call in the tree, at :250`. PRB-70's ruling removed `re-check` from `optimize.chiral` at `b613a8f`, so that module now holds **no** `ck-fn` call at all. Measured today, `(ck-fn ` resolves to `lib/lowering/tal/check.chiral:303` inside `ck-fns`, `prog/optimizer-census.prog:78`, and a comment at `lib/lowering/tal/sys-check.chiral:4`. The cell is corrected in place and carries both refutations.
- evidence: re-runnable: `grep -rn '(ck-fn ' --include='*.chiral' lib/` returns three hits. `lib/lowering/tal/check.chiral:303`, `lib/lowering/upper/optimize.chiral:250`
- checked:  2026-09-06
- owner:    none
- from:     EN-02

### PRB-35 the `Judg` and `Reason` line ranges are two lines off

- state:    FIXED ⚑ 2026-11-18: the live carrier `docs/definitions/bug-classes.md` no longer carries the stale ranges; the two left are a dated record and a built SPEC (triage 2026-11-18)
- author:   unreviewed
- note:     none
- level:    source
- about:    lib/typing/diag.chiral
- claim:    `Judg` is declared at `diag.chiral:97-110` and `Reason` at `:120-137`, with 38 constructors and 9 reasons. Repeated in three places.
- measured: RE-MEASURED 2026-09-06: the drift widened from the ranges to the counts, and this row's own corrected figures have gone stale with the claim's. `(data Judg ()` opens at `:99` and its last constructor sits on `:111`; `(data Reason ()` opens at `:121` and closes at `:141`. The counts moved: **36** `Judg` constructors against the 38 this row confirmed, and **10** `Reason` shapes against 9. Both moves are E182 on 2026-09-02. `65bec90` added `r-arity`, the shape carrying both counts as integers, and `d26d7a1` retired the two nullary arms it replaced, `jg-ctor-arg-arity` and `jg-tparam-arity`. The three sites are unrepaired and each now carries four wrong figures where it carried two: `docs/definitions/bug-classes.md:110-111`, `records/lane-a-record.md:192` and `docs/elements/specs/E158-doc-formatter-SPEC.md:90` all still read `:97-110`, `:120-137`, 38 and 9. This stays BA-13's class, a citation a later insertion moved and three documents copied forward. ⚑ `records/lane-a-record.md:99` plans E182 as retiring 3 of the 38 arms. It retired 2.
- evidence: re-runnable: `grep -n '(data Judg' lib/typing/diag.chiral` returns 99 and `grep -n '(data Reason' lib/typing/diag.chiral` returns 121. `sed -n '99,111p' lib/typing/diag.chiral | grep -o '(jg-[a-z0-9-]*)' | wc -l` returns 36. `sed -n '121,141p' lib/typing/diag.chiral | grep -c '^  (r-'` returns 10. `lib/typing/diag.chiral:99-111`, `:121-141`, `docs/definitions/bug-classes.md:110-111`, `records/lane-a-record.md:99`, `:192`, `docs/elements/specs/E158-doc-formatter-SPEC.md:90`, commits `65bec90`, `d26d7a1`
- checked:  2026-09-06
- owner:    none
- from:     EN-03

### PRB-36 the compile-only verdict line is at `:298`, not `:280`

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    source
- about:    tools/test/run-tests.sh
- claim:    two documents cite `tools/test/run-tests.sh:280` as the line printing `compile-only: N roots built, N failed -- gates, but asserts nothing`.
- measured: REFUTED, and RE-MEASURED 2026-09-06: the compile-only verdict line is now `:422`, having been `:298` when this row refuted the `:280` it was filed against. `run_phase 18` is at `:284`. The quoted text stays correct and only the citation was ever wrong, which is the EN-03 class: a line number that moved.
- evidence: re-runnable: `grep -n 'roots built' tools/test/run-tests.sh` returns `:422`; `grep -n 'run_phase 18' ...` returns `:284`
- checked:  2026-09-06
- owner:    `baseline-alignment/AL3`, homed 2026-11-18 by the minor-hole triage; was none
- from:     EN-04

### PRB-37 the zero-importer count is definition-dependent and the definition is not stated

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    source
- about:    records/lane-a-record.md
- claim:    `records/lane-a-record.md:144` records 18 zero-importer modules in `lib/`, 2,086 LOC.
- measured: CONFIRMED, but only under the definition where an importer is a file under `lib/` or `prog/`. Counting importers within `lib/` alone gives 27 modules and 4,769 LOC. Counting importers anywhere in the repo gives 17 modules and 1,828 LOC, the one-module difference being `protocol/render-doc`, whose sole importer is `tools/test/samples/e158_render.prog`. Three defensible definitions, three different numbers, and the figure is quoted without the one it used. State the definition wherever the number is used.
- evidence: `records/lane-a-record.md:144`, `lib/protocol/render-doc.chiral`, `tools/test/samples/e158_render.prog`
- checked:  2026-09-01
- owner:    `baseline-alignment/AL6`, homed 2026-11-18 by the minor-hole triage; was none
- from:     EN-05

### PRB-38 the four diagnostic classes reproduce, and the instrument is a probe

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    source
- about:    lib/lowering/tal/check.chiral
- claim:    [[arcs/enforcement-arc]] requirement 3 records `ck-prog` accepting 743 of 1,504 TFns and rejecting 761 (50.6%), in four classes: 392 `ret`, 187 `con`, 107 `case on non-data register`, 75 `argument arity`.
- measured: RE-MEASURED 2026-09-06: the shape moved on both halves and the row stays OPEN on one of them. **The four classes no longer reproduce.** Their cause was repaired at `ddfbc27` (2026-09-03): `targs=?` went into `tal-ty=?`'s `tt-data` arm (`lib/lowering/tal/check.chiral:90-95`) and `ck-scrut-dn` gave `ck-term`'s case arm the `tt-word` recovery (`:139-146`), the two repairs EN-09 and EN-11 named. **A census is committed now, for a different instrument.** `prog/optimizer-census.prog` and `tools/test/opt-census.sh` landed at `7a62965` and `d7ccad8` (2026-09-05) and re-derive the SHIPPING path's census over the compiler's own blob: `census tfns=1582 ok=1550 err=32 defs=1551 skipped=10 unfolded-ok=1550`, one class, `call: unknown tal function`, zero `ret`, zero `con`, zero `case on non-data register`, zero `argument arity`. ⚑ **The `ck-prog` census is still a reverted probe, which is why this row stays OPEN.** That instrument folds `ck-prog` whole-program; the committed one runs `re-check` per TFn on the shipping `CEnv` (`lib/lowering/compile-back.chiral:239-246`). `ck-prog` has zero callers today, so this row's own four counts cannot be re-taken, and `enforcement/N12` still owns that at `open` / `unminted`.
⚑ **HALF ANSWERED 2026-09-08, and the row stays OPEN on the other half, which now has an owner.** The four classes half is closed by this row's own 2026-09-06 re-measurement and re-verified today: both `ddfbc27` repairs are live, `ck-scrut-dn:139-145` and `targs=?` at `:75`, and PRB-41 and PRB-42 are marked FIXED against them. **The instrument half stands.** `ck-prog` still has zero callers, so this row's four counts cannot be re-taken, and the committed census (`prog/optimizer-census.prog`) folds `ck-fn` per TFn rather than `ck-prog` whole-program. `owner:` is set to `enforcement/N12`, the row opened for exactly that census.
- evidence: re-runnable: `tools/test/opt-census.sh` reads `opt-census: 12 passed, 0 failed` and its R2 pins `tfns=1582 ok=1550 err=32`. `prog/optimizer-census.prog`, `tools/test/opt-census.sh`, `lib/lowering/tal/check.chiral`, `lib/lowering/compile-back.chiral`
- checked:  2026-09-06
- owner:    enforcement/N12
- from:     EN-08

### PRB-39 the `ret` class is the checker: an erased type-argument list, 389 of 389

- state:    FIXED
- author:   unreviewed
- note:     none
- level:    source
- about:    lib/lowering/upper/lower.chiral
- claim:    requirement 3 counts the `ret` class and leaves the side that is wrong unnamed.
- measured: RE-MEASURED 2026-09-06: **FIXED, by the relaxation this row named.** `targs=?` (`lib/lowering/tal/check.chiral:90-95`) makes an empty type-argument list on either side match, which is the change this row said would turn all 389 into accepts. It landed at `ddfbc27` on the author's ruling of 2026-09-03, `records/author-calls.md` "The `ck-prog` repair shape". Both ends of the diagnosis still read as written: `expr-con` annotates every constructed value `(tt-data dn nil)` (`lib/lowering/upper/lower.chiral:291-299`), and `ck-con` and `ck-term`'s case arm resolve a data type by name alone. The shipping census over the compiler's own blob completes 1,550 of 1,582 TFns with **zero** `ret` rejects, and the 32 that refuse stop earlier, on `call: unknown tal function`. `tools/test/tal-check.sh` G1 pins the accept, and mutant M2 reddens G1, G5 and G6 when the wildcard is cut. ⚑ The contributing defect this row flagged survives: `expr-con` binds `exty` at `lower.chiral:291` and reads it at no line.
- evidence: re-runnable: `tools/test/tal-check.sh` reads `20 ok, 1 FAIL` with G1 green and M2 live; the single FAIL is G18, whose subject is the closure claim and lies outside this row. `lib/lowering/tal/check.chiral`, `lib/lowering/upper/lower.chiral`, `records/author-calls.md`
- checked:  2026-09-06
- owner:    none
- from:     EN-09

### PRB-40 the `con` class is that same erased argument list, 184 of 185

- state:    FIXED
- author:   unreviewed
- note:     none
- level:    source
- about:    lib/lowering/tal/check.chiral
- claim:    requirement 3 counts the `con` class and leaves the side that is wrong unnamed.
- measured: RE-MEASURED 2026-09-06: **FIXED, by the same repair EN-09 got.** `ck-con`'s field check (`lib/lowering/tal/check.chiral:184-196`) runs `ck-args` into `tal-ty=?`, whose `tt-data` arm now calls `targs=?` (`:90-95`), so the 184 carrying zero arguments against one or two accept. The shipping census over the compiler's own blob completes 1,550 of 1,582 TFns with **zero** `con` rejects, and the 185th accepts with them: `$apply7` carries no refusal today. `tools/test/tal-check.sh` G5 pins the accept through `ck-con` specifically, and mutant M2 reddens it when the wildcard is cut. ⚑ The 185th's disappearance goes unattributed here. This row routed it to EN-13 as a ground-type conflation, and E185 through E188 all landed over the `$apply` dispatchers in the interval.
- evidence: re-runnable: `tools/test/tal-check.sh` G5 reads `a3 EN-10's field position -- ACCEPT`, with M2 live over the same relation. `lib/lowering/tal/check.chiral`, `lib/lowering/upper/lower.chiral`
- checked:  2026-09-06
- owner:    none
- from:     EN-10

### PRB-41 the `case on non-data register` class is the checker lacking the recovery the lowering has, 105 of 105

- state:    FIXED
- author:   unreviewed
- note:     none
- level:    source
- about:    lib/lowering/upper/lower.chiral
- claim:    requirement 3 counts the `case on non-data register` class and leaves the side that is wrong unnamed.
- measured: THE CHECKER, in all 105. Every one is a scrutinee register typed `tt-word`. Zero are the other path to that same message, an unbound scrutinee register. The lowering performs a B1 recovery: `case-sty` calls `ctor-data` to read the data name out of the first arm's constructor whenever the scrutinee's tal type fails to be `tt-data`. That recovery stays inside the lowering's own bookkeeping and reaches the emitted instruction at no point, so the register keeps `tt-word` in the TFn. `ck-term`'s case arm carries no `tt-word` arm and falls through to its catch-all. The refusal contradicts the checker's own `tal-ty=?`, whose first arm makes `tt-word` compatible with every type. Giving `ck-term` the same `ctor-data` walk over `ce-datas` turns all 105 into accepts. Minimal rejecting TFn: `(tfn "sel" ((tt-word)) (tt-i64) (block nil (tt-case 0 ...)))`; respelling that parameter `(tt-data "Lst" nil)` makes the identical body accept. Its source twin, a case over a value read out of a polymorphic field, compiles, emits, links and runs correctly.
⚑ **FIXED, and verified live 2026-09-08.** The repair this row's attribution called for shipped at `ddfbc27` (2026-09-03) and is in the tree today: `ck-scrut-dn` (`lib/lowering/tal/check.chiral:139-145`) carries a `(tt-word)` arm that reads the data name out of the first branch's constructor through `ctor-dn`, which is the B1 recovery the row measured the lowering having and the checker lacking. `ck-term`'s case arm reaches it at `:261`. The 105 were the checker in all 105 and the checker now has the recovery.
- evidence: `lib/lowering/upper/lower.chiral:168-188`, `:304-306`, `:347-355`, `lib/lowering/tal/check.chiral:210-222`, `:67-69`, `lib/lowering/tal/ssa.chiral:17-20`
- checked:  2026-09-03
- owner:    none
- from:     EN-11

### PRB-42 the `argument arity` class splits, 70 to the checker and 5 to the lowering

- state:    FIXED
- author:   unreviewed
- note:     none
- level:    source
- about:    lib/lowering/upper/lower.chiral
- claim:    requirement 3 counts the `argument arity` class and leaves the side that is wrong unnamed.
- measured: SPLITS 70 to the checker and 5 to the lowering. As counted, the 75 are 73 the erased argument list of EN-09 reaching `ck-app` through `ck-args`, all of them zero arguments against one, plus one data-name mismatch and one ground-type mismatch. Relaxing that one checker relation flips 70 of the 75 to accepts and leaves 5, which is where the split lives: the relaxation unmasks two rejects the argument-list failure had been hiding, because `ck-args` returns on its first failing position. Those two are the lowering, and they are a real defect. `build-binders` allocates a fresh register for every erased binder position and emits no instruction defining it, on the stated ground that a `q=0` binder has zero runtime uses; `outline` then passes the whole binder environment as the outlined call's arguments, so that undefined register is passed. The enclosing TFn's `params` holds the kept list, so nothing binds it there either. They are `emit-code` (4 params, undefined register 4) and `emit-args-res` (3 params, undefined register 3), where in both the offending index equals the parameter count, which is the first register `build-binders` allocates. The emitted native code reads an undefined register and the program still computes correctly, because the callee reads that argument at no point. The remaining 3 of the 5 sit inside `$apply` dispatchers and belong with the residue in EN-13. Minimal rejecting TFn: a caller of one parameter whose body is `(i-call 1 "inner" (0 2) (tt-i64))` where register 2 is bound by nothing; inserting a definition of register 2 makes it accept. Its source twin, an erased binder over a non-tail case, compiles, emits, links and runs correctly.
⚑ **FIXED on its checker half, and verified live 2026-09-08.** The relaxation the row's split called for shipped at `ddfbc27` and is in the tree today: `targs=?` sits in `tal-ty=?`'s `tt-data` arm at `lib/lowering/tal/check.chiral:75`, so the 73 zero-against-one erased argument lists no longer refuse and the 70 flip to accepts. ⚑ **CORRECTED 2026-09-08. The sentence that stood here was wrong reasoning and it is kept as the record of a bad closure.** It read: *the 5 the row assigns to the lowering are not owed here, PRB-43 measured that set as failing to reproduce and was ruled DISSOLVED.* That closes a defect because the INSTRUMENT stopped seeing it. PRB-43's survivors stopped reproducing because `emit-code` and `emit-args-res` now refuse on the outlined-block callee first and `ck-instrs` stops at the first refusal, which is PRB-73's masking rather than a repair. This row's own text calls its residue `a real defect` whose emitted native code reads an undefined register, and a census going blind does not fix that. ⚑ **The real provenance, and it is why FIXED still stands.** The erased-binder family was repaired at `40e8726` on 2026-09-03, `an erased binder's register is defined, and the compiler stops passing garbage`, measured as [[records/enforcement-arc]] EN-14. `build-binders` (`lib/lowering/upper/lower.chiral:398-410`) now returns a `BB` carrying a defining `(i-const d (tt-word) 0)` for each placeholder, and `compile-fn` seeds `tail`'s instruction list with them. Verified live 2026-09-08. The remaining survivors were the four `$apply` dispatchers, carried to EN-15 and ruled by [[decisions/decision-erased-word-level]] on 2026-09-04.
- evidence: `lib/lowering/upper/lower.chiral:383-397`, `:308-317`, `:399-406`, `lib/lowering/tal/check.chiral:99-107`, `:109-117`, `:237-242`
- checked:  2026-09-03
- owner:    none
- from:     EN-12

### PRB-43 six TFns survive both relaxations, and the repair shape is an author call

- state:    OPEN
- author:   ruled 2026-09-08
- note:     RULED 2026-09-08 by the author: DISSOLVED. Both questions this row was opened on were already answered, so nothing here waits on the author. The argument-list question was ruled 2026-09-03 (`records/author-calls.md`, "The `ck-prog` repair shape") and `targs=?` shipped at `ddfbc27`; refuse-or-carry was ruled 2026-09-04 ([[decisions/decision-erased-word-level]]). The measurement moved with them: the six survivors do not reproduce as a set, and of them `$apply5`, `$apply6` and `$apply7` accept in full while `$apply4`, `emit-code` and `emit-args-res` refuse on the outlined-block callee `<name>$0`. The live residue is the `CEnv`-plumbing gap this row's `owner:` already carries, `enforcement/N12`, and it is work rather than a fork. ⚑ The one fork hiding inside this row is SPLIT OUT as PRB-73, the fail-fast question: `ck-instrs` (`lib/lowering/tal/check.chiral:225-230`) stops at the first `tck-err`, which is why three of the six are unobservable and why the four reject classes stay un-taken.
- level:    source
- about:    lib/lowering/upper/closconv.chiral
- claim:    none. This row records what the diagnosis leaves behind.
- measured: RE-MEASURED 2026-09-06: **the residue moved, and both questions this row left open are answered.** The argument-list question was ruled on 2026-09-03, `records/author-calls.md` "The `ck-prog` repair shape": repaired in the checker, and `targs=?` shipped at `ddfbc27`. The refuse-or-carry question was ruled on 2026-09-04, `records/author-calls.md` "The `$apply` dispatcher's erased domains". **The six survivors fail to reproduce as a set.** `prog/optimizer-census.prog` over the compiler's own blob prints `census tfns=1582 ok=1550 err=32`, one class, `call: unknown tal function`. Of this row's six, `$apply5`, `$apply6` and `$apply7` accept in full, while `$apply4`, `emit-code` and `emit-args-res` refuse on the outlined-block callee `<name>$0` and never reach the ground-versus-data shape. ⚑ **Three of the six are therefore unobservable.** `ck-instrs` (`lib/lowering/tal/check.chiral:225-230`) stops at the first `tck-err`, so this census cannot say whether the disagreement survives inside those three. The live residue is the `CEnv`-plumbing gap `enforcement/N12` and EN-25 carry. `lib/lowering/upper/closconv.chiral:360-364` still records that two families returning different ground types must stay unmerged.
- evidence: re-runnable: `tools/test/opt-census.sh` reads `opt-census: 12 passed, 0 failed`; the probe's `err` lines number 32, every callee a `<name>$0`, and `$apply5`, `$apply6` and `$apply7` are absent from them. `prog/optimizer-census.prog`, `lib/lowering/upper/closconv.chiral`, `lib/lowering/tal/check.chiral`
- checked:  2026-09-06
- owner:    enforcement/N12
- from:     EN-13

### PRB-44 five of `check.chiral`'s eleven collisions are duplication, and the honest fix is a shared module

- state:    OPEN
- author:   ruled 2026-09-08
- note:     RULED 2026-09-08 by the author on the principles: **the fix is E154, and a shared module is a shorter denylist rather than a model.** `PRINCIPLES.md` §1's own example is this shape, `a seccomp filter is only as complete as the syscall table it enumerates. The fix is never a longer denylist; it is a model that covers the whole surface`. The `tck-` prefix enumerates the eleven names that collide today, so it is a denylist, and extracting five of them into a shared module closes five names and leaves the mechanism running. §4 gives the same answer from the cost side, `do not enforce good behavior by listing the bad and forbidding it`, and `docs/elements/catalog.md` E154 already diagnoses the inverted gradient in its own words: `when a shared name cannot be defined twice safely, modules write prefixed clones instead of importing`. So this row's title, and `lib/lowering/tal/check.chiral:20-30`'s `their honest fix is a shared module`, both under-shoot by one rung and are superseded here. ⚑ **The denylist is longer than E154's row counts.** That row says hand-patched three times; measured 2026-09-08 the live census is at least eight: `gate-contains`, `agent-ok2xx`, `cmd-types.chiral:2`'s inlining, `check.chiral`'s eleven `tck-`, `lib/typing/diag.chiral:27`'s wholesale `dg-` which names itself the same hand-patch for the same defect, E152's `ms-take`/`ms-drop`/`ms-merge`/`ms-sort-n` shipped as the E154-prefixed internals, `ar-str-cmp`/`cb-str-cmp` which E151's ledger row already calls E154 in the wild, and the clone set `puf-length`/`puf-reverse`, `se-length`/`se-reverse`, `list-nth` twice and `str-cmp` four times. ⚑ **What the five twins measured at, so the work is priced.** Token-normalized against `lib/lowering/upper/lower.chiral`, four of the five are identical modulo the prefix and `find-data` differs only in a bound variable, `ctors` against `cs`. There is no drift and no conflict of meaning to reconcile. ⚑ **The prefix stays load-bearing until E154 lands, and its reason moved 2026-09-08.** PRB-70's ruling took `check.chiral` out of the compiler blob, so `prog/optimizer-census.prog:51,53` is now the one place in the tree that co-blobs it with `lower.chiral`. Removing the prefix before E154 breaks the census gate. This row stays `OPEN` against E154 rather than closing, because nothing is built.
- level:    source
- about:    lib/lowering/tal/check.chiral
- claim:    none yet. The rename that made `lowering/tal/check` importable beside the compiler treated all eleven collisions alike, and for five of them that is a hand-patch over a different defect.
- measured: RE-MEASURED 2026-09-06: **unchanged, and the hand-patch is what makes it look fixed.** All five twins survive in `lib/lowering/tal/check.chiral` under a `tck-` prefix: `tck-sig-assoc`, `tck-find-data`, `tck-ce-prims`, `tck-ce-fns`, `tck-ce-datas`, one definition each, beside the unprefixed originals in `lib/lowering/upper/lower.chiral`. ⚑ A grep for the bare names in `check.chiral` returns zero, which reads as resolved and is a rename. The file's own header at `:20-30` calls them "byte-identical twins" whose "honest fix is a shared module", so the duplication stands and only the emitted-label collision was patched.
- evidence: re-runnable: `for s in sig-assoc find-data ce-prims ce-fns ce-datas; do grep -c "^(def tck-$s" lib/lowering/tal/check.chiral; done` returns 1 five times. `lib/lowering/tal/check.chiral:20-30`, `lib/lowering/upper/lower.chiral:163-194`
- checked:  2026-09-08
- owner:    E154
- from:     EN-16

### PRB-45 the `$kI_J` capture constructor's field types are a second instance, and a separate call

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    source
- about:    .planning/RESEARCH-EN15-prior-art.md
- claim:    EN-15 reads the four `$apply` rejections and the `$apply7` rejection as one cause, and an earlier session reading took the two instances to have the same answer. The 2026-09-04 ruling on the erased-word type ([[decisions/decision-erased-word-level]]) settles the dispatcher's domains and says nothing about the capture constructor's fields.
- measured: RE-CHECKED 2026-09-05 against a fixpoint binary (C1 == C2 == tracked, 1,241,464 bytes), with `tal-check.sh` (20 ok, 1 FAIL on G18), `apply-word.sh` (11 ok), `apply-spine.sh` (11 ok), `defunc-blame.sh` (11 ok), `capture-fields.sh` (9 ok) and `arity.sh` (17 passed) all run. The subject is live and unresolved: `decision-erased-word-level` settled the level and left the capture-constructor instance open, and `capture-fields.sh` passing 9 rows measures E186's predicate rather than closing the prior-art split. Citation `closconv.chiral:1099` has drifted: that line now sits inside the `g-subst-go` comment block. A CORRECTION, and the prior art splits the two instances. `.planning/RESEARCH-EN15-prior-art.md` §7: both published answers keep constructor fields CONCRETE. Pottier and Gauthier's `succ : Arrow int int` carries concrete field types beside concrete arrow indices, and the dispatcher's branch recovers the indices from the GADT equation; Minamide, Morrisett and Harper's typed closure conversion hides a heterogeneous environment behind `∃` with the fields concrete inside the pack, and Huang and Yallop's label-context entry keeps the captures at their source types. The reason the two differ is structural: a capture constructor (`ctor-name`, `lib/lowering/upper/closconv.chiral:1099`, spelling `$k<i>_<j>`) is applied at exactly one site, its own definition site, so nothing forces its field types to merge with another constructor's, while the shared dispatcher's argument position is constrained by every member of the family at once. Under that shape the constructor is the concrete side and the dispatcher the varying side, which is the OPPOSITE arrangement to the measured `$apply7`: that one reddens through `ck-con`'s field check (`lib/lowering/tal/check.chiral:183-196`) instead of through `ck-args` (`lib/lowering/tal/check.chiral:148-156`). So whether the two instances are one defect or two is unsettled, and the E185 spelling ruling may or may not reach the fields. ⚑ Nothing here is a miscompile today, for the same reason EN-15 gives: every one of these values is one word at runtime and the emitted code is correct. What is wrong is the type the IR carries, and `ck-prog` cannot be wired to refuse on the shipping path while either instance stands. ⚑ **SCOPE CORRECTED 2026-09-04 by EN-20.** The sentence above holds for the capture constructor's field types and does not generalize to the pass. `arm-body`'s `(none)` arm (`lib/lowering/upper/closconv.chiral:1051-1058`) is reached and emits the literal `0` as a whole function body, which is a live wrong-code defect and is **E188**, minted 2026-09-04. The field-type call this row holds is unaffected.
- evidence: `.planning/RESEARCH-EN15-prior-art.md` §7, `lib/lowering/upper/closconv.chiral:1099`, `lib/lowering/tal/check.chiral:183-196`, `:148-156`, `docs/decisions/decision-erased-word-level.md`, [[records/author-calls]]
- checked:  2026-09-06
- owner:    E186 (minted 2026-09-04 by E185's SPEC run; the author call stands and the element carries the pipeline after it) ⚑ **E185 no longer waits on this row, measured against the SPEC's disposition 2026-09-04.** `docs/elements/specs/E185-type-preserving-upper-SPEC.md` states the dispatcher's parameter types at the lowering type level as the erased word. `tal-ty=?` (`lib/lowering/tal/check.chiral:68-70`) has the erased word matching everything, so `$apply7`'s field check in `ck-con` passes on the parameter side while the constructor's declared fields stay concrete, which is the arrangement research §7 finds in the prior art. So the four dispatchers accept with this row open. What the row still blocks is whether the constructor's fields are honest, which is E186. ⚑ **Evidence coordinate corrected 2026-09-04 by the E186 example audit, appended rather than rewritten.** The evidence line above cites `ctor-name` at `lib/lowering/upper/closconv.chiral:1099`. `ctor-name` is at **`:1114`**, with `clo-name` at `:1112` and `apply-name` at `:1113`; `:1099` was correct when this row was written and E185's own comment insertion (`ccff8e8`, 15 lines above the three defs) moved them. The measured text is unaffected. Two more spans in this file carry the same 15-line drift and are left standing as the record they are: EN-18's evidence `closconv.chiral:1079-1099` and EN-13's `:1098`. The maintained coordinates live in `docs/elements/catalog.md` and `docs/elements/ledger.md`, both repointed in the same change. ⚑ **RULED 2026-09-04 by E186: `concrete`, and the ruling is recorded in [[decisions/decision-erased-word-level]].** The capture constructor's field types stay at the capture's own source type, and the erased word is reached only where that source type has no ground spelling. That is what `site-fields->term` (`lib/lowering/upper/closconv-driver.chiral:153-163`) already writes, so the ruling changes no compiler source; what E186 built is the ruling written down plus a gate that separates the two answers, `tools/test/capture-fields.sh`, four rows and five mutants at `9 ok, 0 FAIL`. The measurement is EN-21. ⚑ **The word is RULED and this row stays `state: OPEN`.** EN-15 reads ANSWERED because the author closed its call. This row's call is still live in [[records/author-calls]] and closing it is the author's own act, so this note records where the ruling landed and nothing more. Nothing in the tree waits on the row: the ruling is written, the gate grades it, and `element: E186` carries the pipeline after it.
- from:     EN-17

### PRB-46 two dispatchers disagree with their own declared CODOMAIN, and `cod-key-eq` was assumed to have made that impossible

- state:    FIXED ⚑ 2026-11-18: the miscompile it pointed to is EN-20, fixed by `E188`; the stale arms are gone from the lowering (triage 2026-11-18)
- author:   unreviewed
- note:     none
- level:    source
- about:    lib/lowering/upper/closconv.chiral
- claim:    `docs/elements/specs/E185-type-preserving-upper-SPEC.md` §2 files the codomain under "what is already honest, and stays untouched", on the ground that `cod-key-eq` keeps a ground codomain concrete so two families returning different ground types never merge. EN-18 measures that assumption failing for two families.
- measured: RE-CHECKED 2026-09-05 against a fixpoint binary (C1 == C2 == tracked, 1,241,464 bytes), with `tal-check.sh` (20 ok, 1 FAIL on G18), `apply-word.sh` (11 ok), `apply-spine.sh` (11 ok), `defunc-blame.sh` (11 ok), `capture-fields.sh` (9 ok) and `arity.sh` (17 passed) all run. `arity.sh` 17 passed and `apply-word.sh` R6 reports the fixture ELF byte-identical under both binaries, so the codomain path is exercised and green. The row's own verdict is REFUTED-and-honest already; what it points at, EN-20's miscompile, is recorded as FIXED in the enforcement record. **REFUTED, and the codomain is honest. `cod-key-eq` did what its comment claims, no merge happened, and what is wrong is the emitted CODE. That is a live miscompile and it is EN-20.** The EN-08 probe was rebuilt outside `lib/` and `prog/` in three passes and reverted: pass one recovers the typed `TFn` list by re-running `lower-defs`' per-def `compile-fn` loop over `compile-front`'s `NDef` list and threads a register environment beside `ck-block`'s, so every `t-ret` names its own register's tal type; pass two re-runs `collect` over the pre-closconv `SigV` and dumps each kept family's sites with `def-ctx`'s verdict per site; pass three re-runs `filter-erasable` and `prune-fix`. Blob 812,351 bytes, 1,484 TFns, `bin/chirality-bin` 1,192,312 bytes at sha256 `fbcd2aeffbaba86e0d1ad451a5afb9a3a1732c3cc79026e83cc1faeedf325754`, the B3 EN-18 promoted. **THE RETURNING REGISTER, NAMED.** `$apply5` has nine arms. Eight return something `tal-ty=?` accepts against `(List Asm)`: `$k5_1` to `$k5_5` return `(tt-data "List" ((tt-data "Asm" nil)))`, `$k5_0` and `$k5_6` return `(tt-data "List" nil)` which `targs=?` matches, `$k5_7` returns `(tt-data "List" ((tt-word)))` which `tal-ty=?`'s `tt-word` arm matches. The ninth, `$k5_8`, is two instructions: `r179 = const 0 : i64` then `RET r179`. `$apply6` is the same shape, three arms returning `(List Asm)` and `$k6_3` returning `r23 = const 0 : i64`. So the register is `tt-i64` and the checker is refusing an integer literal against a list return. **WHERE THE INTEGER COMES FROM, AND IT IS NOT THE CODOMAIN.** Family 5's nine sites are `x-galo`, `x-ltb`, `x-sys`, `x-bpt`, `x-bgt`, `x-fld`, `x-alo`, `x-cal`, `mach-gbnw`; family 6's four are `x-binir`, `x-binr`, `x-bini`, `mach-galo`. `def-ctx` (`lib/lowering/upper/closconv.chiral:582-596`) returns a `dctx` for every site except `mach-gbnw` and `mach-galo`, where `peel-lam-exact` (`:590`) fails. `arm-body` (`:1051-1058`) has exactly one arm for that case, `((none) (c-lit-i 0))`, carrying the comment `unreachable: g always has a def-ctx`. It is reached, twice, in the compiler's own blob. `(c-lit-i 0)` occurs once in `closconv.chiral` and never in `closconv-driver.chiral`, so nothing else in the pass can produce that arm. **WHY `peel-lam-exact` FAILS.** `mach-galo` is `(-> Mach (-> I64 I64 (List I64) (List Asm)))` (`lib/lowering/mach/mach.chiral:134-135`) and `mach-gbnw` is `(-> Mach (-> I64 I64 (List Asm)))` (`:136-137`). `peel-pi-doms` peels the whole curried chain, four binders and three, while each body is one `lam` deep over a `case`. `def-ctx` requires the body to be exactly as deep as the type, so a curried projector is refused. `alloc-growing` (`lib/memory/alloc-growing.chiral:18-25`) is what puts both globals in value position. **SO THE ASSUMPTION E185's SPEC RESTED ON IS SOUND.** All thirteen sites across the two families have ground codomain `(List Asm)`, and `cod-key-eq`'s ground arm is `core-eq`, exact. The declared `(List Asm)` is the honest codomain of every member. Traversal order changes nothing here, because any member yields the same cod. This is the opposite of EN-15's domains, where the key spelled one arbitrary member's concrete types across an erasure `shape-eq` had already performed. ⚑ **ERASING THE CODOMAIN WOULD HIDE A LIVE DEFECT.** `tal-ty=?`'s first arm makes `tt-word` match everything (`lib/lowering/tal/check.chiral:68-70`), so a `tt-word` return accepts `const 0` and both rows go green with the wrong code still emitted. The `ret` refusal is today the only thing in the tree pointing at this, and it points by accident: EN-20's fixture has an `I64` codomain, where `const 0` matches the declared return and nothing reddens at all. ⚑ **NOT E186 AND NOT E187.** E186 is the capture constructor's field types and E187 is stating the lowering-level type of every name `closconv` invents. Both state types. A body returning the wrong VALUE is not repaired by stating a type, so this residue belongs to neither element. It needs its own Lane A element; `docs/decisions/decision-lane-split.md:31` reserves `E184-E189` and `E184`, `E185`, `E186`, `E187` are spent. The mint belongs to the pipeline stage that earns it. ⚑ **The earlier reading is retired.** EN-18 carried "whether this is `cod-key-eq` merging two families it should not, or an arm returning a value the member's own `TalSig` types differently" as the open question. It is the second, and the value is wrong at runtime as well as in the type.
⚑ **PLACED 2026-09-08 by [[records/findings]] FD-18, and it lands on a different obligation than expected.** The published clause carries the abstraction's own body (`POLYDEFUNCX:112`), so a dispatcher disagreeing with its declared codomain is not a failure of the typing obligation this row was filed against. FD-18 places it on FD-15's TOTALITY rider instead, which `enforcement/N14` carries. ⚑ Not owned here, because N14's subject is `ttype` and this row's is `closconv`'s codomain agreement, and whether they are one delta is a design-stage question rather than a measurement.
- evidence: `lib/lowering/upper/closconv.chiral:365-376`, `:582-596`, `:590`, `:1051-1058`, `lib/lowering/mach/mach.chiral:134-137`, `lib/memory/alloc-growing.chiral:18-25`, `lib/lowering/tal/check.chiral:68-70`, `:256-258`, `lib/lowering/compile-back.chiral:220-240`, `docs/elements/specs/E185-type-preserving-upper-SPEC.md`, `docs/decisions/decision-lane-split.md:31`
- checked:  2026-09-06
- owner:    none
- from:     EN-19

### PRB-47 `str-sub` clamps, says a load-bearing comment

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    source
- about:    lib/prelude/string.chiral
- claim:    `lib/prelude/string.chiral:14` says "str-sub clamps, so a too-long prefix is just false", and `str-starts-with` is written to depend on it.
- measured: two range cases were unguarded. `end < start` computed a negative length, reached the allocator and killed the process (`(str-len (str-sub "abc" 2 1))`, SIGSEGV, exit 139). `end > len` did not clamp: `(str-len (str-sub "abc" 0 99))` returned 99, a `Str` of length 99 over a 3-byte buffer, 96 bytes of adjacent memory, no error and no truncation. The inverted-range half was FIXED 2026-08-31: `nb-bslice-t` clamps an inverted range to the empty slice, fixpoint held at gen2==gen3 at 1,102,200 B and the promoted binary rebuilt byte-identically. **The `end > len` half is untouched**, so the cited comment is still false and `str-starts-with` still depends on a read past the buffer returning differing bytes. That is why this row is OPEN and not FIXED.
- evidence: `lib/prelude/string.chiral:14-17`, `lib/lowering/tal/erase.chiral:114`, `lib/lowering/tal/bytes.chiral` (`nb-bslice`, `nb-bslice-t`), `.planning/FINDING-str-sub-range-2026-08-31.md`
- checked:  2026-09-01
- owner:    `diagnostics/L5` (`E176`, SPEC in progress), homed 2026-11-18 by the minor-hole triage as a soundness hole; was none
- from:     FD-01

### PRB-48 a `let` over a `case` on a computed comparison cannot be proven

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    source
- about:    lib/typing/kernel.chiral
- claim:    refinement checking accepts a two-line minimum function. Found porting `tools/paren-audit/paren-audit.py` to `prog/paren-audit.prog`, which needed one and could not have one.
- measured: RE-MEASURED 2026-09-06: **CONFIRMED, and the earlier finding that the fixture no longer parses is itself refuted.** `<i` is live. `lib/prelude/prelude.chiral:65` declares `(extern <i (-> I64 I64 Bool))`, and `prog/paren-audit.prog:110` calls it inside a file that passes `chirality check` at exit 0. The `load: unknown name <i` that run hit came from a fixture missing `(import "prelude/prelude")`, so it measured the import and never reached the checker. With the import the trigger reproduces exactly: `(def pa-min (=> I64 I64 I64) (lam (a b) (let (m (case (<i a b) (true a) (false b))) m)))` fails at `load: cannot prove refinement`, exit 1. All four conditions FD-02 named still gate it, each removed on its own and each then passing at exit 0: dropping the `let` and returning the `case` directly, handing the `Bool` in as a parameter instead of computing it, and returning the literals `1` and `2` from the arms. `cond` fails identically, as FD-02 recorded, since it desugars to `case`. The refusal site is unmoved by E182's 2026-09-02 pass over the same file: `lib/typing/kernel.chiral:1439-1440` still collapses two refusals into one `jg-refine-unproved`, and `unann-lit` (`:1426-1427`) answers `some` only for an integer literal or an annotation over one, so a `case` term reaches the `none` arm at `:1440`. `lib/typing/diag.chiral:454` renders that arm `cannot prove refinement`. The workaround stands with its comment at `prog/paren-audit.prog:103-110`.
- evidence: re-runnable: a file holding `(import "prelude/prelude")` then `(def pa-min (=> I64 I64 I64) (lam (a b) (let (m (case (<i a b) (true a) (false b))) m)))` fails `bin/chirality check` at exit 1 with `load: cannot prove refinement`; the same def with the `let` dropped, returning the `case` directly, passes at exit 0. `bin/chirality check prog/paren-audit.prog` exits 0. `lib/prelude/prelude.chiral:65`, `lib/typing/kernel.chiral:1426-1440`, `lib/typing/diag.chiral:454`, `prog/paren-audit.prog:103-110`, `records/findings.md` FD-02
- checked:  2026-09-06
- owner:    `checker-core/CK48`, homed 2026-11-18 by the minor-hole triage; was none ⚑ *2026-11-08: `checker-core/CK48` owns it; `CK39` narrows it at refined wants.*
- from:     FD-02

### PRB-49 the closure refusal is about a bare lambda, not about capture

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    source
- about:    lib/lowering/upper/closconv.chiral
- claim:    `.planning/USER-LAYER-GAP.md` §10 records "k>=1, real capture -> REFUSED" and reads it as a language limitation: captured closures in a record do not lower.
- measured: **RE-RUN 2026-09-06 against a fixpoint binary, and CONFIRMED with a fixture pair that now exists as a command.** `(data Box () (bx (f (-> I64 I64))))` with a bare `(lam (x) x)` written directly in the constructor argument position and **zero captures** fails to compile: `no emitted label for entry compile-main`, exit 1. The identical lambda bound to a `def` first and passed by name compiles to a 33,144-byte ELF that runs and exits 7. So the refusal is about the bare lambda in constructor position and not about captures, which refutes `.planning/USER-LAYER-GAP.md` §10's reading of it as a language limitation on captured closures.
⚑ **EXPLAINED 2026-09-08 by [[records/findings]] FD-18, and the explanation is a published precondition rather than a language limitation.** Defunctionalization's transformation requires an enumeration of EVERY abstraction in the program, each getting a tag that becomes a constructor of the closed sum (`DEFUNCWORK:226-228`). A bare `(lam ...)` written directly in a constructor argument position and never registered as a site therefore has a tag nobody minted, which is exactly the `no emitted label` this row measures. FD-18 named this row as the one the published obligation speaks to hardest. ⚑ **No roster row owns the site enumeration.** `enforcement/N16` covers `shape-eq`'s split criterion and not which abstractions get registered, so this stays unowned.
- evidence: re-runnable: `printf '(data Box () (bx (f (-> I64 I64))))
(def compile-main (-> I64 I64) (lam (n) (case (bx (lam (x) x)) ((bx g) (g 7)))))' > /tmp/t.chiral && ORIG_DIR=/tmp bin/chirality compile /tmp/t.chiral` exits 1; binding the lambda to a def first exits 0. `lib/lowering/upper/closconv.chiral`, `.planning/FINDING-captured-closures-2026-08-30.md`, `.planning/USER-LAYER-GAP.md` §10
- checked:  2026-09-06
- owner:    `enforcement/N78`, opened 2026-11-18 by the minor-hole triage; was none
- from:     FD-03

### PRB-50 whether to condense the five principles to "everything is a port boundary"

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    doc
- about:    PRINCIPLES.md
- claim:    the same finding proposes the boundary, not the process, as the atom, and shows each of P1-P5 reading as a case of it.
- measured: RE-MEASURED 2026-09-06: **unchanged in substance and still author-tier, with one citation that no longer resolves and one of the finding's two offered outcomes already taken.** `PRINCIPLES.md` still carries five principles, at `:23`, `:51`, `:76`, `:123` and `:149`, and nothing in it names the boundary as the atom. The 2026-09-04 pass at `32823ee` is the author's own and decided nothing here: it cut the seven-to-five crosswalk section entire and shortened the draft note to two lines, 2 insertions against 31 deletions. ⚑ **The `CLAUDE.md` citation has drifted off its target.** The root `CLAUDE.md` holds no doctrine under [[decisions/decision-ai-tier]] and states this rule nowhere. The sentence this row quotes is the finding's own at `.planning/FINDING-ports-role-2026-08-31.md:72-73`, and its tracked restatement is `docs/definitions/altitude-errors.md:197`. ⚑ **The finding's cheaper alternative was taken.** It offered a fork: earn the condensation by deciding two or three more open questions, or correct `MAP.md`'s sentence and leave the principles alone. `MAP.md:58-84` now carries the section ``ports/` holds declarations, not code about ports`` with the mint test the finding proposed, landed 2026-08-31 at `e1d0c91` and `0aefbc1`. The condensation itself stays untouched and unruled, which is what this row is about. The second half holds: `.planning/DOC-AUDIT-QUEUE.md:72` queues `PRINCIPLES.md` under the accuracy charter, and the three `PRINCIPLES.md` rows opened 2026-09-06 as `presentability/D4`, `D5` and `D6` carry accuracy claims about P1, P3 and P5. No entry anywhere asks whether the five are the right five. RE-VERIFIED 2026-09-07 after `MAP.md` gained a `docs/translations/` row: the insertion lands at `:144`, below the cited span, and `MAP.md:58` still carries the `ports/` section title this row cites. Substance unchanged.
- evidence: re-runnable: `grep -c '^## [1-5]\. ' PRINCIPLES.md` returns 5. `git show --stat 32823ee -- PRINCIPLES.md` reads 2 insertions, 31 deletions. `grep -c 'constrain' CLAUDE.md` returns 0 and `grep -n 'does not constrain is overhead' docs/definitions/altitude-errors.md` returns 197. `grep -n 'holds declarations, not code about ports' MAP.md` returns 58. `PRINCIPLES.md:23`, `:51`, `:76`, `:123`, `:149`; `MAP.md:58-84`; `.planning/FINDING-ports-role-2026-08-31.md:54-92`; `.planning/DOC-AUDIT-QUEUE.md:72`; `docs/arcs/presentability-arc.md:60`, `:87`; commits `32823ee`, `e1d0c91`, `0aefbc1`
- checked:  2026-09-07
- owner:    the register row at `records/author-calls.md:779`, opened 2026-11-18 by the minor-hole triage; was none
- ruled:    2026-11-18 at `records/author-calls.md:779`: `PRINCIPLES.md` becomes every rule that makes "everything is a port boundary" implementable as fully checkable, secure and legible; the slogan alone is refused
- from:     FD-06

### PRB-51 the secure-datum model's threat split is drawn in the wrong place

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    doc
- about:    docs/definitions/secure-datum-model.md
- claim:    `docs/definitions/secure-datum-model.md` §2 puts peripheral DMA **write** (tamper, replay/rollback) in scope and CPU code execution out of scope, and §1 says the register root "is unreachable by the threat".
- measured: on the stated hardware (no TPM, no IOMMU relied on) DMA write is arbitrary physical memory write, which is a routine path to CPU code execution: overwrite kernel text, a function pointer or a page-table entry. PCILeech, which §2 names as the in-scope tool, ships kernel implants that do exactly this. So the out-of-scope list is a consequence of a power the model grants rather than a power the attacker lacks, and the document's own §1 supplies the verdict, that N layers sharing one dependency collapse to one. What survives intact is the whole model against a **read-only** DMA adversary, the evil-maid and Thunderbolt-snapshot case: register root, derive-not-store, the interrupt-disabled window and every §4 confidentiality multiplier are sound there. Three edits are owed and none applied: split §2 into A_read and A_write with a guarantee per half, move write/tamper/rollback out of the confidentiality stack into an integrity section whose verb is *detect*, and say that A_write requires the IOMMU the document lists as optional.
- evidence: `docs/definitions/secure-datum-model.md` §1, §2, §4, `.planning/FINDING-datum-model-write-adversary-2026-08-31.md`
- checked:  2026-09-01
- owner:    `key-custody/KC60`, homed 2026-11-18 by the minor-hole triage; was none. Document-tier, not an element. If the split becomes a language obligation, that mints a row. ⚑ FD-07 is on the ownership-and-trust track, which is [[goals/ownership-and-trust]], deferred out of scope for *work* on 2026-08-31. The row is here because the document is in the reader-facing tier and is wrong today. Deferred is not deleted: `.planning/FINDING-datum-model-write-adversary-2026-08-31.md` stays where it is.
- from:     FD-07

### PRB-52 the demanded statement is prose, and the judgment's decomposition is unreached

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    source
- about:    lib/typing/kernel-core.chiral
- claim:    [[certificate-discipline]] states that a certificate's one surviving vacuity is whether the demanded statement is meaningful, and pins it by fixing that statement at the socket as part of the small audited spec, so vacuity "lives in exactly one place ... one small thing audited once". [[decisions/decision-split-checker]] names `kernel-spec` as "the type theory as a small, human-audited requirement type" and one of the three parts the checker splits into.
- measured: RE-MEASURED 2026-09-06: unchanged. `lib/typing/kernel-core.chiral:28` still reads `(data SpecRule () (spec-rule (form JForm) (name Str) (statement Str)))`, so the artifact the whole certificate scheme's non-vacuity rests on is unstructured prose. `independent-judgment/J5` owns the fix and the arc rosters it.
- evidence: re-runnable: `grep -n spec-rule lib/typing/kernel-core.chiral` returns `:28` with `(statement Str)`. `lib/typing/reflect-floor.chiral:16`, `docs/definitions/certificate-discipline.md`
- checked:  2026-09-06
- owner:    `independent-judgment/J5`, homed 2026-11-18 by the minor-hole triage; was none
- from:     FD-09

### PRB-53 the effect row is supplied to lowering rather than derived by it

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    source
- about:    lib/lowering/upper/eff-lower.chiral
- claim:    [[decisions/decision-effect-facets]] states the row is "inferred by elaboration from the transitive closure of extern crossings in the call graph", a call-graph fact rather than a consequence of port-holding. `Sheet.crossings` is marked derived, naming WHICH crossings rather than whether, and E161 derives crossings with no surface production at all. So the third leg of the triple, what happens, is documented as never authored.
- measured: RE-CHECKED 2026-09-06: unchanged. `lib/lowering/upper/eff-lower.chiral:9-15` still names its two loader-derived inputs, and the row is handed in rather than derived by elaboration. on the lowering path it is authored, by being handed in. `lib/lowering/upper/eff-lower.chiral:9-15` says its two loader-derived inputs, `crossing_sigs` (the E51-bound port names) and `def_rows` (E39's inferred per-def effect rows), remain unported chirality-side, " (E39 row inference lives in the deferred E2-loader seam)", so the slice "takes them as GIVEN inputs" and "deriving them is deferred residue with an E2-loader / E51 home". The preserve-check itself is ported and real: re-derive the reached crossings from a lowered tal footprint and demand `reached <= declared`. What is missing is the `declared` side's provenance. The fallback when a def cannot lower is a prune rather than a refusal: `lib/lowering/compile-back.chiral:181-210` drops the function and records `sk-extern op` for a direct extern or `sk-callee cn` for the transitive case, iterated to a fixpoint (`lib/lowering/skip-diag.chiral`, E97). Two further gaps on the same path are DELIBERATE and fall outside this row: erased q=0 content never lowers (`lib/lowering/upper/lower.chiral:65,70`, `drop-erased-args` in `closconv.chiral:1177`), and the crossing floor is hand-authored tal that never came from upper (`lib/lowering/tal/sys.chiral`, 1343 L of `TIFn` values, whose header states the membrane argument: "lowered pure code has no surface path to ti-sys/ti-bptr").
⚑ **UNCHANGED, and now owned, 2026-09-08.** `enforcement/N9` (E70) takes the effect-side preserve-check, which `docs/decisions/decision-preserve-check.md` splits into a T0 and a T1 rung the same way it splits the value side. ⚑ **Nothing prices either rung yet.** Slice R7 of `.planning/TAL-CONFORMANCE-QUEUE.md`, the effect question, is `UNRUN`, so no finding says whether an effect claim is typeable at a target level at all or whether agreement between two evaluators can carry it. PRB-70's ruling did move this file: `eff-lower.chiral:20` was repointed from `lowering/tal/check` to `lowering/tal/ssa` at `b613a8f`, which changes its imports and not its subject.
- evidence: `lib/lowering/upper/eff-lower.chiral:1-17`, `lib/lowering/compile-back.chiral:181-210`, `lib/lowering/skip-diag.chiral:11`, `lib/lowering/tal/sys.chiral:1-12`, `docs/decisions/decision-effect-facets.md`, `lib/module/loader.chiral:280`
- checked:  2026-09-06
- owner:    enforcement/N9
- from:     FD-10

### PRB-54 Lane A's reserved gate phases were spent by other arcs

- state:    FIXED
- author:   unreviewed
- note:     none
- level:    source
- about:    docs/decisions/decision-lane-split.md
- claim:    `docs/decisions/decision-lane-split.md:30` reserves gate phases **18, 19, 20** for Lane A and **21, 22, 23** for Lane B, and `:33-35` says phases 1-7 and 13-17 are taken while 8-12 are names owed to unported old-tree phases that must never be reused.
- measured: **FIXED 2026-09-06 by the phase-number ruling.** The row measured Lane A's reserved 18, 19 and 20 spent by other arcs: 18 is `pretty.sh` (E181, Lane A's own), 19 is `matcher.sh` (E173, text-tools) and 20 is `transport.sh`. All three still read that way. The defect was the RESERVATION, and reservations no longer exist: `run-tests.sh` is the only authority and a gate takes the first number colliding with nothing, which is how 25 through 31 were allocated.
- evidence: re-runnable: `grep -E '^run_phase (18|19|20) ' tools/test/run-tests.sh`. `docs/decisions/decision-lane-split.md`, `tools/test/run-tests.sh`
- checked:  2026-09-06
- owner:    E182 took Phase 24 and moved on. Whether Lane A gets a fresh reservation is an author call
- from:     FD-11

### PRB-55 the harness that audits the gates has no phase in the gate

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    source
- about:    tools/test/run-tests.sh
- claim:    `tools/test/mutant.sh:1-45` is the run-the-mutant rule made mechanical, and `docs/definitions/testing-floors.md:287` binds every gate row to a mutant that is RUN.
- measured: RE-MEASURED 2026-09-06: still true for `mutant.sh`, and the surrounding count moved. `run-tests.sh` now carries **21** dispatch lines against 13 when this row was written, and none names `mutant.sh`. It declares `not-a-phase:` as a sourceable library plus a matrix driver a person runs by hand, which is a structural reason rather than a pending number.
- evidence: re-runnable: `grep -c '^run_phase' tools/test/run-tests.sh` returns 21; `grep -n mutant.sh tools/test/run-tests.sh` returns nothing
- checked:  2026-09-06
- owner:    `enforcement/N44`, homed 2026-11-18 by the minor-hole triage; was none
- from:     GA-01

### PRB-56 profile-target.sh licenses one of its 31 rows

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    source
- about:    tools/test/profile-target.sh
- claim:    `tools/test/profile-target.sh:6-12` says the point of its cases is the REFUSALS, and that a parser accepting everything freezes nothing.
- measured: `bash tools/test/profile-target.sh` reports **31 passed, 0 failed** in 1.85 s. Nine rows are positive, twenty-two are refusals. The script declares zero mutants of its own: it has no `mutant`, `poison` or scratch-tree helper anywhere. One declared mutant in `mutant.sh` reaches it, `port-purity-off`, and running it turns exactly **one** row red, `port is PURE (does not cross)`, leaving 30 passed. So 30 of the 31 rows have no run falsifier anywhere in the tree, and GA-03 is one measured consequence. ⚑ RE-MEASURED 2026-09-05 and PARTLY CLOSED, which is not closed. `ba62549` gives `profile-target.sh` a mutant block, three new rows and three mutants, so the count is 23 of 34 rows reddened by something, where it was 1 of 31. The count is honest and the coverage is not what the count looks like. TWENTY of the twenty-three come from ONE COARSE MUTANT, `known-clause-refuses-all`, which makes no profile clause head recognisable and reddens seven positives and thirteen refusals together. What that establishes is that those rows RUN and that the manifest path is load-bearing. It does not establish that any one row's own message is what holds it up. The two discriminating mutants redden one row each, `port-purity-off` and `total-clause-dead`. ELEVEN ROWS ARE REDDENED BY NOTHING: `target with one requirement`, `target with several requirements`, `profile with one clause`, `profile name is not a symbol`, and the seven `top_target` refusals. LEFT OPEN on the churn, measured rather than guessed: each of the eleven wants its own message-rename mutant and its own compiler build, eleven builds at about 2.4 s plus eleven legs at about 2 s, on a phase that cost 2 s before this block and 27 s after it. The residue is named at the head of the file's own mutant block, so the next author reads it there instead of rediscovering it.
- evidence: `tools/test/profile-target.sh:6-12`, `:57-121`; `tools/test/mutant.sh:192-195`; after the partial repair `tools/test/profile-target.sh:196-205`, `:268-278`
- checked:  2026-09-05
- owner:    `enforcement/N45`, homed 2026-11-18 by the minor-hole triage; was none
- from:     GA-04

### PRB-57 the profile's memory discipline is stored and read nowhere

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    source
- about:    lib/surface/parse.chiral
- claim:    `tools/test/profile-target.sh:8` documents the manifest form as `(profile name (ports p...) (target t) [(memory d)] [(total)])` and four of its rows exercise `(memory ...)`: two positives, `unknown memory discipline gc`, and `malformed (memory)`.
- measured: RE-MEASURED 2026-09-06: unchanged in shape. `mk-profile` appears in four modules, one construction at `lib/surface/parse.chiral` and destructurings in `lib/typing/kernel.chiral` (2), `lib/typing/totality-check.chiral` and `lib/lowering/compile-front.chiral`. The memory discipline the profile carries is stored and no consumer reads it, so `(memory linear|region)` parses, validates and changes nothing.
- evidence: re-runnable: `grep -rc 'mk-profile' --include='*.chiral' lib/ prog/` returns four nonzero files. `lib/surface/parse.chiral`, `lib/typing/kernel.chiral`
- checked:  2026-09-06
- owner:    `memory-discipline/M5`, homed 2026-11-18 by the minor-hole triage; was none
- from:     GA-08

### PRB-58 four phase scripts have no dispatch line

- state:    FIXED
- author:   unreviewed
- note:     none
- level:    source
- about:    tools/test/run-tests.sh
- claim:    `docs/definitions/testing-floors.md:69` records `tools/test/tal-check.sh` as unregistered in `run-tests.sh` by decision, on the `crypto.sh` precedent, so the suite's 339 excludes it.
- measured: **FIXED 2026-09-06.** This row measured eighteen scripts against thirteen dispatch lines, five outside. The tree now holds **26 scripts and 21 dispatch lines**, and the six outside are `run-tests.sh` itself, `registration.sh`, `mutant.sh`, `opt-census.sh`, `map-integrity.sh` and `tal-check.sh`. The first five declare out for structural reasons and `tal-check.sh` stays out on the open G18 question (PRB-70). Every gate that was waiting on a phase number registered at 25 through 31 under the native-tests ruling.
- evidence: re-runnable: `bash tools/test/registration.sh` reads 9 passed, 0 failed at 21 dispatch lines
- checked:  2026-09-06
- owner:    none
- from:     GA-10

### PRB-59 `prog/resolve.prog` has no consumer and fifteen shell files use the bash resolver

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    source
- about:    prog/resolve.prog
- claim:    `docs/elements/catalog.md:117` (E87) reads that two providers are "pinned against each other and both live": `bin/chirality-resolve.sh`, the one the build rule uses, and `lib/module/resolve.chiral`, imported by `prog/resolve.prog` and `lib/evidence/test-floor.chiral`.
- measured: RE-MEASURED 2026-09-06: still true, and the shell count grew. `grep -rIn 'resolve\.prog'` outside the file itself returns **2** hits, both prose, so nothing executes it. Meanwhile **25** files under `tools/` and `bin/` source `bin/chirality-resolve.sh`, against the fifteen this row recorded. The chirality provider is live as a library and dead as a tool, and the shell one it would replace is reached more widely than when this was written.
- evidence: re-runnable: `grep -rIn 'resolve\.prog' --include='*.sh' --include='*.chiral' --include='*.prog' .` returns 2 prose hits; `grep -rl 'chirality-resolve' tools/ bin/ | wc -l` returns 25. `prog/resolve.prog:1-20`, `bin/chirality-resolve.sh`
- checked:  2026-09-06
- owner:    `lowering-and-emit/LE45`, homed 2026-11-18 by the minor-hole triage; was none
- from:     TC-03

### PRB-60 `prog/paren-audit.prog` has no consumer and the Python it replaces is live

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    source
- about:    prog/paren-audit.prog
- claim:    `prog/paren-audit.prog:10` reads that it is a port of `tools/paren-audit/paren-audit.py` (154 LOC), wave 0 of the zero-python arc.
- measured: RE-MEASURED 2026-09-07: unchanged, and two of the three doc citations drifted. `wc -l` reads `prog/paren-audit.prog` at 244 and `tools/paren-audit/paren-audit.py` at 154, the figures this row recorded. Nothing invokes the chirality port: a grep for `paren-audit.prog` over `lib/`, `prog/`, `tools/` and `bin/` returns its own two usage-header lines `:7` and `:8` plus the `tools/README.md:12` row that names it, and no invocation. That README row still reads the Python as running unchanged with equivalence **unverified**, so it is not retired and not deletable, and its line number holds. The two other doc citations moved: the zero-python claim now sits at `docs/arcs/zero-python-arc.md:123-125` under "Resume state" while `:97-99` holds the E33/E105 supply table, and the self-tooling claim now sits at `docs/goals/self-tooling.md:76-77` while `:67-68` holds an honest limit about `.manifest`. Its usage line, `prog/paren-audit.prog:7`, still needs a directory walk it does not have: `find lib prog -name '*.chiral' | chirality run prog/paren-audit.prog`. The differential run that would retire the Python has still never been taken.
- evidence: re-runnable: `wc -l prog/paren-audit.prog tools/paren-audit/paren-audit.py` returns 244 and 154; `grep -rn 'paren-audit.prog' lib/ prog/ tools/ bin/` returns three hits, none of them a call. `prog/paren-audit.prog:1-10`; `tools/README.md:12`; `docs/arcs/zero-python-arc.md:123-125`; `docs/goals/self-tooling.md:76-77`
- checked:  2026-09-07
- owner:    `zero-python/Z6`, homed 2026-11-18 by the minor-hole triage; was none
- from:     TC-04

### PRB-61 `lib/text/matcher.chiral` is 602 lines and three documents say 533

- state:    FIXED ⚑ 2026-11-18: every live document reads 602 lines, which `wc -l lib/text/matcher.chiral` returns (triage 2026-11-18)
- author:   unreviewed
- note:     none
- level:    source
- about:    docs/arcs/text-tools-arc.md
- claim:    `docs/arcs/text-tools-arc.md:87`, `docs/definitions/status-ledger.md:165` and `docs/goals/local-ai.md:103` each record `lib/text/matcher.chiral` at **533 lines**.
- measured: RE-MEASURED 2026-09-06: unchanged. `wc -l lib/text/matcher.chiral` returns **602**, the same figure this row recorded, so the file has not moved since `9f46c6c` and the three documents citing smaller line counts are still stale against it.
- evidence: re-runnable: `wc -l lib/text/matcher.chiral` returns 602. `lib/text/matcher.chiral`
- checked:  2026-09-06
- owner:    none
- from:     TC-05

### PRB-62 `lib/` has a content hash, and the planned kernel is BLAKE2s

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    source
- about:    lib/protocol/apc.chiral
- claim:    the dispatch for this pass read that there is no hash anywhere in `lib/`, and that a native hash would replace the gate tier's `sha256sum` calls.
- measured: RE-MEASURED 2026-09-07: **the source measurement is unchanged and the second half's cause has moved. `c763f11` puts BLAKE2s outside the quantum finding: it stands on security grounds, and §11's architecture is what displaces it.** `lib/protocol/apc.chiral` is still unmoved since `5856c85` on 2026-08-31: `fnv1a-go` at `:126`, `fnv1a` at `:130`, `hex16-go` at `:133` and `hex16` at `:137` under the header at `:122`, giving the span `:122-137`, with `block-id` at `:141-147` and both `:227` and `:244` still reading `(case (str-eq id (block-id node))`. The five `sha256sum` pin sites hold at `tools/test/doc.sh:595`, `face.sh:547`, `row.sh:665`, `pretty.sh:484` and `render-doc.sh:506`, with the comment at `render-doc.sh:514` making six lines; `records/tooling-classification.md:348-350` still carries 444, 547, 645, 379 and 482, so four of the five figures are drifted and `face.sh:547` alone is exact. "Step 3: BLAKE2s (slice 3)" holds at `docs/elements/specs/N01-crypto-kernels-SPEC.md:187`, and `docs/arcs/native-protocol-arc.md:60` still carries the MARKED 2026-09-06 pre-quantum banner with slices 3 and 4 open. ⚑ **§1 of `.planning/CRYPTO-MODEL.md` now grades each primitive against a quantum adversary.** The table at `:42-48` reads X25519 **genuinely dead** to Shor, Ed25519 dead on the same curve, ChaCha20 and Poly1305 standing, and **BLAKE2s at `:48` "stands on security grounds"**. `:50-54` concludes that exactly one of N1's four slices is retired by the security finding, that slice 4 is that one, and of slice 3 that it is "displaced by §11's architecture, which makes a digest a configuration of our own machine. Shor and Grover have no part in that displacement." So **the row's second half is true on its facts and was wrong on its reason**: BLAKE2s is still the specced kernel and a live re-scope still proposes to replace it, and that replacement is now an architecture and redundancy call. `:56-60` says the same of `C1`, which §1 re-reads as a cost question. ⚑ **Three of this row's `.planning/CRYPTO-MODEL.md` citations drifted under `c763f11`'s 122 insertions.** §2's layer 2 sponge row moved `:42` → `:68`, the §12 BLAKE2s-and-X25519 row `:304` → `:406`, and the collision-resistant-digest row `:305` → `:407`. The distinction the row exists to draw survives every reading: `lib/` holds a content hash and holds no cryptographic one, so the row stays **OPEN**.
- evidence: re-runnable: `grep -n '(def fnv1a\|(def hex16\|(def block-id' lib/protocol/apc.chiral` returns 126, 130, 133, 137 and 141. `grep -n 'stands on security grounds' .planning/CRYPTO-MODEL.md` returns 48. `grep -n 'no part in that displacement' .planning/CRYPTO-MODEL.md` returns 54. `grep -n 'collision-resistant digest' .planning/CRYPTO-MODEL.md` returns 407. `grep -n 'Step 3: BLAKE2s' docs/elements/specs/N01-crypto-kernels-SPEC.md` returns 187. `grep -n 'MARKED 2026-09-06' docs/arcs/native-protocol-arc.md` returns 60. `grep -rn 'sha256sum' tools/test/*.sh` returns six lines over five scripts. `lib/protocol/apc.chiral:122-137`, `:141-147`, `:227`, `:244`; `.planning/CRYPTO-MODEL.md:42-48`, `:50-54`, `:56-60`, `:68`, `:406-407`; `docs/elements/specs/N01-crypto-kernels-SPEC.md:187`; `docs/arcs/native-protocol-arc.md:60`; `records/tooling-classification.md:348-350`; commits `5856c85`, `f8018ee`, `c763f11`
- checked:  2026-09-07
- owner:    `crypto-primitives/K5`, homed 2026-11-18 by the minor-hole triage; was none
- from:     TC-06

### PRB-63 three written gate scripts have no dispatch line

- state:    FIXED
- author:   unreviewed
- note:     none
- level:    source
- about:    tools/test/run-tests.sh
- claim:    `tools/test/crypto.sh:6-8` and `tools/test/tal-check.sh:11-15` each read NOT YET REGISTERED, with the `run_phase` line owed to the suite-owning session. `tools/test/map-integrity.sh:7-8` reads that it is not a suite phase.
- measured: **FIXED 2026-09-06.** The three written-but-undispatched gates this row named are dispatched: `crypto.sh` at phase 31, and the E185 to E188 gates at 25 through 28. `run-tests.sh` carries 21 dispatch lines against the thirteen this row counted, and the full suite reads 412 assertions passed, 0 failed with them in.
- evidence: re-runnable: `grep -c '^run_phase' tools/test/run-tests.sh` returns 21; `tools/test/run-tests.sh` reads `gate PASSED`
- checked:  2026-09-06
- owner:    none
- from:     TC-07

### PRB-64 gate phases 21 and 22 are allocated twice

- state:    FIXED
- author:   unreviewed
- note:     none
- level:    source
- about:    docs/decisions/decision-lane-split.md
- claim:    `docs/decisions/decision-lane-split.md:30` reserves gate phases **21, 22, 23** for Lane B, which owns E146, E163 and E183. `tools/test/run-tests.sh:332` repeats it: "21-23 are Lane B's".
- measured: **FIXED 2026-09-06.** The row measured 21 and 22 allocated twice: `tal-check.sh` claiming 22 in its header while `crypto.sh` claimed 21, neither dispatched. `grep -E '^run_phase (21|22|23) '` now returns **nothing**: no gate holds any of the three. `crypto.sh` registered at phase 31 and `tal-check.sh`'s phase-22 claim is retired in its own header, which is the file that carried the contradiction.
- evidence: re-runnable: `grep -E '^run_phase (21|22|23) ' tools/test/run-tests.sh` returns nothing; `bash tools/test/registration.sh` reads 9 passed, 0 failed. `tools/test/tal-check.sh:3-11`, `tools/test/crypto.sh:6`
- checked:  2026-09-06
- owner:    none
- from:     TC-08

### PRB-65 map-integrity.sh's stated reason for exclusion has been false since 2026-09-01

- state:    FIXED
- author:   unreviewed
- note:     none
- level:    source
- about:    tools/test/map-integrity.sh
- claim:    `tools/test/map-integrity.sh:7-8` reads "Not a suite phase: the map lives under `.planning/`, which is not tracked, so a fresh checkout has no map to check."
- measured: RE-MEASURED 2026-09-06: still true, and the count moved. `tools/test/map-integrity.sh:7-8` still states the map lives under `.planning/`, "which is not tracked, so a fresh checkout has no map to check". `git ls-files .planning | wc -l` returns **162**, against the 147 this row recorded, and `.planning/` has been tracked since 2026-09-01 by `decision-ai-tier`. The stated reason for the exclusion has been false for five days.
⚑ **FIXED 2026-09-08, and the number was staler than the row.** `tools/test/map-integrity.sh:8-10` now records that the sentence was false from `docs/decisions/decision-ai-tier.md`'s tracking of `.planning/` on 2026-09-01, and carries today's measurement: `git ls-files .planning | wc -l` returns **327**, against the 162 this row last recorded and the 147 before that. The script keeps its `not-a-phase:` declaration at `:7`, whose reason was always the true one, so `tools/test/registration.sh` still reads `9 passed, 0 failed`. The 176 stale map rows are a separate defect this row never claimed.
- evidence: re-runnable: `git ls-files .planning | wc -l` returns 162. `tools/test/map-integrity.sh:7-8`, `docs/decisions/decision-ai-tier.md`
- checked:  2026-09-06
- owner:    none
- from:     TC-09

### PRB-66 288 gate-tier calls are blocked on a criterion nobody has written

- state:    RETIRED ⚑ 2026-11-18: the premise is gone: the author ruled 2026-10-03 that J1 holds no port back (`docs/arcs/parts/enforcement-N10.md:145-149`); the call sites remain as counted, unblocked (triage 2026-11-18)
- author:   unreviewed
- note:     none
- level:    source
- about:    lib/evidence/ddc.chiral
- claim:    `docs/goals/enforcement.md:41-45` and `docs/arcs/enforcement-arc.md:84-88` read that some of the tooling surface is correct and stays, because a comparator holding constants cannot be fooled by a mutated compiler, and that over-claiming that bucket replaces a safety property with a dependency.
- measured: RE-MEASURED 2026-09-06 and the census moved with the tree. `grep -hoE '(^|[|;( ])(grep|sed|awk|sort)' tools/test/*.sh` now counts **421** call sites against the 506 this row recorded, and **38** of them are in `tools/test/matcher.sh`, whose subject is the module a matcher would replace. The shape holds: the irreducible bucket is a small fraction and not "the gate tier". `enforcement/N10` now owns the replacement, opened 2026-09-06 on the native-harness ruling.
- evidence: re-runnable: `grep -hoE '(^|[|;( ])(grep|sed|awk|sort)' tools/test/*.sh | wc -l` returns 421; the same over `matcher.sh` returns 38. `lib/evidence/ddc.chiral:207-213`, `docs/definitions/open-edges.md:672`
- checked:  2026-09-06
- owner:    none
- from:     TC-12

### PRB-67 the reference tal interpreter is the tree's strongest formulation asset and no arc rows it

- state:    FIXED
- author:   unreviewed
- note:     none
- level:    source
- about:    lib/lowering/tal/eval.chiral
- claim:    `docs/arcs/independent-judgment-arc.md:38-42` lists what is in the tree already for the independence axes: `lib/evidence/ddc.chiral` at 213 lines with 1 importer, `lib/typing/kernel-core.chiral` at 60 lines with 0, and `lib/typing/reflect-floor.chiral` at 54 lines with 0.
- measured: RE-MEASURED 2026-09-06: unchanged and still omitted. `lib/lowering/tal/eval.chiral` is **187 lines with zero importers** and `:1-2` describes it as the reference tal interpreter. The arc's own table at `docs/arcs/independent-judgment-arc.md` lists `ddc.chiral` (213 lines, 1 importer), `kernel-core.chiral` (60, 0) and `reflect-floor.chiral` (54, 0), and omits the strongest member. ⚑ The arc names the omission in its prose at `:125` and has never put it in the table.
⚑ **FIXED 2026-09-08, on both halves and by different means.** The title's claim that no arc rows it is now false: `enforcement/N13` rows `lib/lowering/tal/eval.chiral` by name, opened at `8e97473` on [[records/findings]] FD-20 and `docs/decisions/decision-preserve-check.md`, which place it as the TARGET half of a preserve-check's T1 rung with `lib/evidence/interp.chiral` (109 lines, zero importers) as its source half. The omission half is repaired in place: the table at `docs/arcs/independent-judgment-arc.md:40-42` now carries the row, which its own `:125` had been contradicting.
- evidence: re-runnable: `wc -l lib/lowering/tal/eval.chiral` returns 187; `grep -rl 'lowering/tal/eval' --include='*.chiral' lib/ prog/` returns nothing. `lib/lowering/tal/eval.chiral:1-20`, `docs/arcs/independent-judgment-arc.md:125`
- checked:  2026-09-06
- owner:    none
- from:     TC-13

### PRB-68 the surface figures started drifting the day they were taken

- state:    FIXED ⚑ 2026-11-18: `docs/goals/enforcement.md:61-68` cites the dated census reading CR-reach-1 and the census is taken by `E208`, so no figure is counted by hand (triage 2026-11-18)
- author:   unreviewed
- note:     none
- level:    doc
- about:    records/tooling-classification.md
- claim:    the table above and both goal-tier documents read a gate tier of **6,915** lines and **12,450** lines outside the language, measured 2026-09-04 against `dda00b9`. This file's scope paragraph read **122** gate-tier `grep` invocations.
- measured: RE-MEASURED 2026-09-06: **the drift this row named has widened, and the gap is now larger than the original figure.** Taking the table's own tiers again today: the gate tier `tools/test/*.sh` is **26 files at 10,744 lines** where the table carries 18 at 6,915; Python under `tools/` is **10 files at 6,664** where it carries 9 at 4,786; `tools/prose-lint/prose-lint.sh` at **223** and `bin/chirality` plus `bin/chirality-resolve.sh` at **526** are both unchanged. The surface outside the language is therefore **39 files at 18,157 lines**, against the **12,450** that `records/tooling-classification.md:52-59`, `docs/goals/enforcement.md:47-48` and `docs/arcs/enforcement-arc.md:249-252` still carry, and against the **12,671** `docs/arcs/enforcement-arc.md:232` corrected to on 2026-09-05. Native `.prog` tooling holds at **782** over the same five files, so the whole move is on the outside half. **The third drift is repaired**: the scope paragraph reads 119 at `records/tooling-classification.md:38-46`. **The second drift cannot be re-taken.** It rested on an independently written call-site scanner, and `records/tooling-classification.md:48` records that the scanner was a session script and is not tracked, so 506 against 504 stands where this row left it. **Nothing here is a defect in any original count.** Each figure was true when taken and the target moves under it, which is the class this row exists to name. RE-VERIFIED 2026-09-07 after `tools/xlat/xlat.sh` joined `tools/` and `records/tooling-classification.md` gained a note: all three evidence commands return what the row records, 26, 10744 and 10. `xlat.sh` sits under `tools/xlat/` rather than `tools/test/`, and no Python file was added, so the gate-tier and Python figures are untouched. Substance unchanged.
- evidence: re-runnable: `ls tools/test/*.sh | wc -l` returns 26 and `cat tools/test/*.sh | wc -l` returns 10744; `find tools -name '*.py' | wc -l` returns 10 and `find tools -name '*.py' | xargs wc -l | tail -1` returns 6664; `wc -l tools/prose-lint/prose-lint.sh bin/chirality bin/chirality-resolve.sh` returns 223, 220 and 306. Their sum is 18,157 against the 12,450 in the table. `records/tooling-classification.md:52-59`, `:38-48`; `docs/goals/enforcement.md:47-48`; `docs/arcs/enforcement-arc.md:232`, `:249-252`
- checked:  2026-09-07
- owner:    none
- from:     TC-14

### PRB-69 most record rows name no command that re-runs their measurement

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    doc
- about:    records/README.md
- claim:    records/README.md, Evidence is mandatory: "`evidence:` names files and line spans. A row nobody can re-run is worthless."
- measured: **RE-MEASURED 2026-09-07: the claim holds and now has an instrument. 197 of 276 evidence fields name no command; 79 name one, 67 of those through the `re-runnable:` opener.** The population is every `### ` row under records/ and records/lenses/, the two READMEs excluded because their `evidence:` line is the schema template and not a row. The classifier counts as a command a `re-runnable:` opener, a `python3` or `bash` invocation, a bare `tools/test` gate script (a gate cited with a `:LINE` suffix is a span and does not count), a `git log`, `ls-files`, `grep`, `show`, `diff`, `rev-list` or `cat-file`, a `grep -`, `wc -l`, `find`, `chirality run|check|compile|test`, `printf`, `cmp`, `nm -`, `readelf`, `objdump`, `awk` or `sed -n`. ⚑ **This row exhibited the defect it names.** Its `evidence:` was three bare paths and no command, and one of those paths was the file the row lives in, so every edit anywhere in that file reddened check AI on this row and no re-measurement could ever clear it. The census below replaces the self-citation with the thing the claim is actually about. The two earlier figures on this row, 123 of 153 on 2026-09-05 and 66 against 125 on 2026-09-06, were taken by a method the row never stated and neither is reproducible; they stand as history, and 197 of 276 is the first reading with a pasteable instrument behind it. The largest remaining block is still the TFn census, which three rows rest on and which is buildable as `enforcement/N12`.
- evidence: re-runnable: the census is `grep -rh '^- evidence:' records/ --exclude='READ*' | grep -cvE 're-runnable:|python3 |bash |tools/test/[a-z0-9-]+\.sh([^:]|$)|git (log|ls-files|grep|show|diff|rev-list|cat-file)|grep -|wc -l|find |chirality (run|check|compile|test)|printf |cmp |nm -|readelf|objdump|awk |sed -n'` and returns 197. Dropping the `v` from the second grep returns 79, and replacing `-cvE ...` with `wc -l` returns 276.
- checked:  2026-09-07
- owner:    enforcement/N12 for the census; the rest is per-row
- from:     none

### PRB-70 G18 is a true positive: check.chiral entered the compiler closure

- state:    FIXED
- author:   ruled 2026-09-08
- note:     RULED 2026-09-08 by the author: the checker stays OUTSIDE the compiler closure and the wiring is the defect. G18 keeps its polarity and is not inverted and not retired. Measured for the ruling: the typed tal IR the two importers say they want, `TalTy` / `Instr` / `Block` / `TalTerm` / `Branch` / `TFn`, is declared at `lib/lowering/tal/ssa.chiral:21-40` and not in `check.chiral`, which imports ssa for it. So `eff-lower.chiral:20` and `optimize.chiral:17` both carry a mis-citation, and repointing them at `lowering/tal/ssa` costs one line each and changes no behaviour. What is left holding `check.chiral` in the closure is `re-check` (`optimize.chiral:249-250`), the single `ck-fn` call site, and it goes. ⚑ The ruling reopens enforcement requirement 4, whose closure rests on that call. Accepted with three measurements behind it: the wiring put `ck-fn` in the blob and never `ck-prog`, so requirement 2's subject still has zero call sites; a compiler with `re-check` forced to answer `chk-ok` emits a byte-identical blob at 1,241,464 bytes, so the wiring buys no shipped byte; and keeping it charges the BUILD RULE on every edit of `check.chiral` and costs `tal-check.sh` the scratch-`lib/` mutant harness that G18 exists to license. `tools/test/opt-census.sh` gated the wiring at `12 passed, 0 failed` and retires with it, and `optimize.chiral:6-8`'s claim that the preserve-check lives in the signature comes out with it. Splitting the four-line `ck-prog` wrapper at `check.chiral:308-312` into another file was refused as the shape that turns G18's grep green with the checker still in the blob.
- level:    source
- about:    tools/test/tal-check.sh
- claim:    tools/test/tal-check.sh G18 asserts `lowering/tal/check is OUTSIDE the compiler blob`, and its own comment says: "If it ever goes red, check.chiral has entered the blob and the BUILD RULE's build-new -> test -> promote applies to every edit of it."
- measured: **FIXED 2026-09-08 BY THE TREE MOVING. G18 READS GREEN AND KEPT ITS POLARITY.** The ruling was carried out at `b613a8f` and `38ecdba`. `eff-lower.chiral:20` and `optimize.chiral:17` are repointed at `lowering/tal/ssa`, `re-check` and the `Checked` sum moved to `prog/optimizer-census.prog`, and `compile-back.chiral`'s `opt-tfns` adopts `(fold t)` unjudged. `C1 == C2` at 1,220,984 bytes against the tracked 1,241,464, the blob 840,440 against 855,545, `grep -c 'def ck-prog'` over it returning **0**. `bash tools/test/tal-check.sh` exits 0 at **`21 ok, 0 FAIL`**; `bash tools/test/run-tests.sh` exits 0 at `412 passed, 0 failed`, `93 roots built, 0 failed`, gate PASSED, matching a pre-change baseline taken in a clean worktree at HEAD. `tools/test/opt-census.sh` dropped R5, R6, M1 and M2, which asserted the wiring, kept R1 to R4 and M3 to M6, which measure the census, and reads `8 passed, 0 failed` over `census tfns=1548 ok=1517 err=31`. `docs/arcs/enforcement-arc.md` requirement 4 is REOPENED and `records/enforcement-arc.md` EN-26 carries the measurement. ⚑ The reading below is what this row measured on 2026-09-06 and it stands as the record of the red period. **IT WENT RED AND THE PREMISE HAS FLIPPED.** Measured 2026-09-06 on a blob built to its fixpoint: `grep -c 'def ck-prog'` returns **1**, and `lib/lowering/upper/optimize.chiral:17` and `lib/lowering/upper/eff-lower.chiral:20` both `(import "lowering/tal/check")`. So check.chiral is inside the closure and every edit to it owes the build rule. ⚑ **Present is not called.** `grep -rn '(ck-prog'` over lib/ and prog/ returns zero call sites outside its own definition, so the floor checker sits at SEEDED: compiled in, reached by nothing. That is enforcement requirement 2 half-moved, not met. G18 needs inverting to assert what the tree now wants, and the mutant harness below it assumes a scratch lib/ on the old premise.
- evidence: re-runnable: `bash tools/test/tal-check.sh` exits 0 at `21 ok, 0 FAIL` with G18 green; `. bin/chirality-resolve.sh && chirality_blob_file "lib:prog" prog/compiler.prog | grep -c 'def ck-prog'` returns 0. tools/test/tal-check.sh:399-406, lib/lowering/upper/optimize.chiral:17, lib/lowering/upper/eff-lower.chiral:20, lib/lowering/tal/check.chiral
- checked:  2026-09-08
- owner:    enforcement/N8
- from:     none

### PRB-71 sock-send-fd is missing from crossing-wraps and nothing reaches a screen

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    source
- about:    lib/lowering/tal/crossing-wraps.chiral
- claim:    lib/lowering/tal/crossing-wraps.chiral carries one entry per lowered crossing, and prog/demo/ is described as running.
- measured: `grep -c sock-send-fd` over crossing-wraps returns **0** while `prog/demo/wl-client.chiral:201` calls it and two profiles declare it in their port sets (`profile-tomodachi.chiral:31`, `profile-node-render.chiral:14`). A declared crossing with no wrapper entry does not lower, so **nothing in this tree reaches a screen**. It went unnoticed because no gate reads `prog/demo/`.
- evidence: lib/lowering/tal/crossing-wraps.chiral, prog/demo/wl-client.chiral:201, prog/demo/profile-tomodachi.chiral:31, prog/demo/profile-node-render.chiral:14
- checked:  2026-09-06
- owner:    native-window/W5
- from:     none

### PRB-72 the tree's definition of `cascade` lives only in a superseded example

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    doc
- about:    .planning/CRYPTO-MODEL.md:376
- claim:    `.planning/CRYPTO-MODEL.md:375-381`, written 2026-09-07 by `c763f11`, states that "`cascade` is already this tree's word" and cites `docs/examples/C01-typed-style-value.md:138` for the sense, quoting *"an ordered, incremental fold"*, with `docs/examples/C1C2-style-round-trip.md` named beside it as the layer built on that fold.
- measured: **The citation resolves, and it resolves into a retired document.** `docs/examples/C01-typed-style-value.md` carries `status: superseded` at `:8` and `superseded_by: C1C2` at `:9`, under a "SUPERSEDED 2026-09-04 by C1C2" banner at `:15`. The quoted phrase appears **once** across `docs/examples/`, at `C01:138`, and once more in the whole tree at `.planning/CRYPTO-MODEL.md:377` where it is being quoted. The successor `docs/examples/C1C2-style-round-trip.md` is `status: reviewed` at `:8` and returns **0** for the phrase; its nearest line, `:21-22`, reads "C2 is the cascade as a total ordered fold with a stated law", which restates the shape and drops the word *incremental* along with the definitional framing. So **this tree's only stated definition of one of its own terms of art sits inside a document its own front matter retires**, and a design document one day old now rests on it. A reader who follows the supersession pointer to C1C2 finds no definition waiting there. Which side moves, the definition to the live document or the citation to the superseded one, is an author call.
- evidence: re-runnable: `grep -rn 'ordered, incremental fold' docs/examples/*.md` returns exactly one line, `docs/examples/C01-typed-style-value.md:138`. `grep -n '^status:\|^superseded_by:' docs/examples/C01-typed-style-value.md` returns `8:status: superseded` and `9:superseded_by: C1C2`. `grep -c 'ordered, incremental fold' docs/examples/C1C2-style-round-trip.md` returns 0. `docs/examples/C01-typed-style-value.md:8-9`, `:15`, `:138-139`; `docs/examples/C1C2-style-round-trip.md:8`, `:21-22`; `.planning/CRYPTO-MODEL.md:375-381`; commit `c763f11`
- checked:  2026-09-07
- owner:    `presentability/D9`, opened 2026-11-18 by the minor-hole triage; was none
- from:     none

### PRB-73 ck-instrs stops at the first refusal, so no census can see past it

- state:    OPEN
- author:   unreviewed
- note:     ⚑ DEFERRED to research, 2026-09-08 by the author. The fork was put to the author and the author routed it to a `research` run before ruling, on the ground that fail-fast against collect-all is settled practice in published checkers and this tree should read what they do before choosing. The row stays `unreviewed`: routing to research says where the answer comes from and leaves the fork standing, which is the defect `records/author-calls.md` records for 2026-09-06. The ruling lands here when the `FD` row lands in `records/findings.md`. ⚑ **The research landed 2026-09-08 as [[records/findings]] FD-14 (`c0253a9`), thirteen sources pinned, and it REFRAMED this fork rather than answering it.** The split between fail-fast and collect-all follows a structural fact and not a policy preference: a checker collects several refusals when the type of every value and the state at every block boundary is already written in the artifact under check, and a checker whose environment is produced by the check itself has three published shapes, stop at the first refusal, be made total so nothing is refused, or poison the continuation and suppress what it reports. `ck-instrs` threads a derived `REnv`, so this tree is in the second family and **plain collect-all with the rules unchanged is not among its options**, which is the shape this row was opened proposing. CompCert's `type_code` is `ck-instrs` deliberately, folding with `| Error _ => re`, and its reason transfers: `type_function_correct` constrains only the `OK` side, so a second error carries no verified meaning. TAL, the JVMS and WebAssembly all specify a yes/no judgment with no error object. The two systems that do collect, LLVM and Cranelift, afford it because every value carries a declared type, and the JVMS verifier reaches the same place by requiring StackMapTable frames instead of inferring them. The suppress shape is useless here: rustc's `TyKind::Error` and GHC's `cec_suppress` exist so knock-on errors are NOT reported, which is invisible to a census in the same way a skipped class is. **Three shapes survive for the author, and FD-14 prices each.** (a) Fail-fast stands and N12's four reject classes are withdrawn as un-takeable, on CompCert's precedent, which costs the three record rows resting on those classes a rewording. (b) A switched error sink, one walk and one rule set with an accumulator that is nil for the judgment and present for the census, on the `go/types` precedent (`panic(bailout{}) // record first error and exit`), which leaves the derived-environment problem untouched so the extra findings stay speculative, and FD-14 found **no measured cascade rate for type checking anywhere** to price them with. (c) The IR carries declared types at block boundaries, the Cranelift and StackMapTable route, which is the only shape that makes the four classes takeable with meaning because the continuation state is read rather than guessed, and which costs a change to `lib/lowering/tal/ssa.chiral` plus an annotation obligation on every producer. FD-14 also searched for and did not find any system running one rule set twice as two separate walks with a published agreement argument, so the two-instruments shape considered in session has no prior art in that form.
- level:    source
- about:    lib/lowering/tal/check.chiral
- claim:    `enforcement/N12` states the TFn census as folding `ck-prog` over every emitted TFn and reporting accept, reject and **the four reject classes**. Three record rows rest on that number. ⚑ **CORRECTED 2026-09-08, the day this row was opened: the four classes no longer exist and this row overstated its own stakes.** [[records/lenses/problems]] PRB-38, re-measured 2026-09-06, records their cause repaired at `ddfbc27` on 2026-09-03, `targs=?` into `tal-ty=?`'s `tt-data` arm and `ck-scrut-dn` giving `ck-term`'s case arm the `tt-word` recovery, the two repairs EN-09 and EN-11 named. The committed census reads one class, `call: unknown tal function`, and zero of each of the four. The three record rows carry those counts as history, and PRB-38 had already written that they do not reproduce two days before this row was opened.
- measured: `ck-instrs` (`lib/lowering/tal/check.chiral:225-230`) returns `(tck-err m)` on the first failing instruction and never walks the rest, so a TFn's judgment carries exactly one refusal no matter how many it holds. The census inherits that bound: over the compiler's own blob it reads one class, `call: unknown tal function`, 32 of 1,582, and cannot say whether a second class survives behind the first. PRB-43 measured the concrete cost: of its six named survivors, `$apply4`, `emit-code` and `emit-args-res` refuse on the outlined-block callee `<name>$0` and are therefore unobservable at the ground-versus-data shape they were named for. ⚑ **RE-MEASURED 2026-09-08 against PRB-38, and the cost is three functions rather than four classes.** The four classes were repaired out of existence on 2026-09-03, so what fail-fast hides today is the SECOND finding of `$apply4`, `emit-code` and `emit-args-res`, three TFns of 1,548, whose ground-versus-data disagreement sits behind the outlined-block callee refusal. ⚑ **And that hiding is temporary by construction.** The 31 refusals are all one class, the `CEnv`-plumbing gap that is `enforcement/N12`'s actual subject. Repair it and those refusals go, whatever sits behind them becomes the new first refusal, and it is then visible. Fail-fast does not hide a population permanently, it serialises discovery into waves, which is how CompCert operates and why FD-14's reading of `type_function_correct` constraining only the `OK` side makes that sound. So the fork this row was opened on is **dissolved by measurement rather than settled by preference**, and what is left for the author is one line: fail-fast stands, or the IR change in FD-14's shape (c) is bought to see every wave at once against a defect set of three functions.
- evidence: `lib/lowering/tal/check.chiral:225-230`, `lib/lowering/tal/check.chiral:308-312`, `docs/arcs/enforcement-arc.md` roster row `enforcement/N12`, [[records/findings]] FD-14
- checked:  2026-09-08
- owner:    enforcement/N12
- from:     PRB-43

### PRB-74 tal-ty=? is not transitive, so the checker's equality is not an equivalence

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    source
- about:    lib/lowering/tal/check.chiral
- claim:    `docs/decisions/decision-erased-word-level.md:44` gives as its FIRST reason for keeping the erased word out of the kernel's `conv` relation: `Conversion is an equivalence relation, so it is transitive. A Word that converts with I64 and with (List Str) makes I64 convert with (List Str), which collapses the source type system.` `lib/lowering/tal/check.chiral:65-66` names `tal-ty=?` word-compatibility rather than nominal equality, and `lib/lowering/tal/ssa.chiral:23` says every value-defining form carries its result type annotation so the checker re-verifies independently of the kernel.
- measured: **`tal-ty=?` is not transitive, and the decision above is the argument for why that matters.** By its own arms at `lib/lowering/tal/check.chiral:68-77`: the `tt-word` arm returns `true` against every `b`, so `(tal-ty=? tt-i64 tt-word)` is `true` and `(tal-ty=? tt-word tt-str)` is `true`, while the `tt-i64` arm sends `tt-str` to the `_` arm, so `(tal-ty=? tt-i64 tt-str)` is `false`. The relation the checker uses in place of type equality is therefore not an equivalence. It escapes the source-type-system collapse the decision names by exactly the property that stops it being an equality at all. ⚑ **The production analogue IS an equivalence.** [[records/findings]] FD-16 measured GHC's `Cmm/Type.hs` `weak_eq`, the closest shape in a shipping compiler, partitioning its types into three classes, and it runs only in the lint. ⚑ **And FD-16 measured the discharge the tree does not pay.** The two surveyed systems that keep a checked target over a type language coarser than the source, the JVM and the WebAssembly GC proposal, charge the producer a runtime cast at every use site. `tal-ty=?` admits the collapse in the checker and charges nothing.
- evidence: `lib/lowering/tal/check.chiral:68-77`, `docs/decisions/decision-erased-word-level.md:44`, [[records/findings]] FD-16, [[records/findings]] FD-15
- checked:  2026-09-08
- owner:    enforcement/N15
- from:     FD-16

### PRB-75 three value-defining Instr forms carry no type, and ssa.chiral says every one does

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    source
- about:    lib/lowering/tal/ssa.chiral
- claim:    `lib/lowering/tal/ssa.chiral:24-25`: `one typed SSA instruction. Every value-defining form carries its result type annotation (ty), so the checker re-verifies independently of the kernel.`
- measured: **Three value-defining forms carry no `ty`, so the claim is false for exactly the forms where the artifact records nothing.** `Instr` has eight constructors (`ssa.chiral:26-33`). Four carry `ty`: `i-const`, `i-prim`, `i-call`, `i-con`. Of the remaining four, `i-bput` defines no value, and `i-bnew`, `i-bget` and `i-blen` each bind a `dst` while carrying no annotation. The checker supplies their types from its own constants at `lib/lowering/tal/check.chiral:215-218`: `i-bnew` yields `(tt-bytes)`, `i-bget` yields `(tt-i64)` whatever was stored, `i-blen` yields `(tt-i64)`, and `i-bput` requires its value at `(tt-i64)`. So for these forms the checker does not re-verify against the artifact, it invents the answer, which is the opposite of the sentence above. ⚑ **A laundering path follows, and its reachability is UNMEASURED.** `tal-ty=?` (`check.chiral:68-77`) has `tt-word` matching `tt-i64`, so a register holding an erased value satisfies `i-bput`'s check, and `i-bget` returns it typed `(tt-i64)` unconditionally. A value whose source type was `tt-str` can therefore enter the heap erased and leave it an integer with every step accepted. Whether the lowering ever drives a non-`i64` through `Bytes` is not measured here, so the mechanism is confirmed and the instance is not. ⚑ **MEASURED 2026-09-08 by [[records/findings]] FD-19, and the instance is unreachable for a reason that sharpens the row.** Grepped over `lib/` and `prog/`, every appearance of the four byte forms outside `check.chiral` and `ssa.chiral` is a CONSUMER: `optimize.chiral:102-105,150-153,171-172,206-209` destructures and rebuilds them under a register remap, `eval.chiral:148-167` interprets them, and `erase.chiral:198-201` lowers them to the erased `n-*` forms. `lower.chiral` constructs none of them. **Nothing originates a byte instruction in the checked IR**, so the laundering path has no instance today. The real byte cells are hand-written in the erased `TalIr` BELOW the check (`bytes.chiral:54-67`, `sys-linkage.chiral:44-61`) and `ck-prog` never sees them. So the defect is not a live hole, it is three instruction forms sitting in a checked type system with no annotation and no producer, which become a hole on the day anything produces one, beside a byte layer the floor does not reach at all. ⚑ **This is where the published discharge goes.** [[records/findings]] FD-17 measured that the JVM puts `checkcast` and WebAssembly GC puts `ref.cast` at exactly the heap-read position, and that none of the five surveyed mechanisms discharges a coarse target type inside the checker's equality relation, which is where `tal-ty=?` does it.
- evidence: `lib/lowering/tal/ssa.chiral:24-25`, `lib/lowering/tal/ssa.chiral:26-33`, `lib/lowering/tal/check.chiral:215-218`, `lib/lowering/tal/check.chiral:68-77`, [[records/findings]] FD-17, [[records/findings]] FD-15
- checked:  2026-09-08
- owner:    enforcement/N17
- from:     FD-17

### PRB-76 shape-eq collapses all non-arrow domains, and two author calls were its symptoms

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    source
- about:    lib/lowering/upper/closconv.chiral
- claim:    `lib/lowering/upper/closconv.chiral:337-340`: `NON-arrow type is one uniform word, so any two non-arrows are shape-equal ... This is what makes defunctionalization erasure-aware -- (-> A B), (-> I64 I64), (-> Str Bool) all share one family/key.`
- measured: **The domains collapse and the codomains do not, and that asymmetry produced two author calls neither of which named it.** `shape-eq` (`:343-350`) opens `(case (is-arrow a) (false (not (is-arrow b))))`, so any two non-arrows answer `true` and `I64` is shape-equal to `Str`. `cod-key-eq` (`:365-376`) is finer on the same types: ground against ground goes through `core-eq`, exact, so `Bool` splits from `I64`. A family therefore merges over its domains and splits over its codomain. ⚑ **The consequence is E185 and E186.** If `(-> I64 I64)` and `(-> Str I64)` share one dispatcher then that dispatcher's parameter position has to accept both, so it must be spelled as the erased word, which is E185's whole subject. A capture constructor is applied at one site so its fields never merge, which is why E186 ruled them `concrete`. Both calls were resolving symptoms of this criterion. ⚑ **The comment above `shape-eq` overstates `arrow-key-eq`.** It reads that `(-> I64 I64)` and `(-> Str Bool)` share one key. They do not: `cod-key-eq` splits `Bool` from `I64`. The sentence describes `shape-eq` alone. ⚑ **The published criterion is finer, and the tree's has no published occupant.** [[records/findings]] FD-18 measured Pottier and Gauthier giving two data types and two dispatchers where the tree gives one of each (`POLYDEFUNCX:172-173`), and found no source treating a split criterion coarser than source arrow-type equality and finer than one indexed sum. ⚑ **Two halves, and only one is `PRB-` shaped.** The false comment is a defect and keeps this row. The COARSENING itself is a deliberate design choice, `This is what makes defunctionalization erasure-aware`, whose cost is now measured, which is `LIM-` shaped and is carried by `.planning/TAL-CONFORMANCE-QUEUE.md` rather than by a second row restating this one. Whether to split is the author's, and it is cheap if taken: FD-18 measured route one as costing zero new `TalTy` constructors, zero new `Instr` forms and zero change to `tal-ty=?`, because `tt-data`, `i-con` and `tt-case` already are the closed sum, its injections and its dispatch, and the whole-program charge is paid by `closconv-sig` running over one whole `Sig`.
- evidence: `lib/lowering/upper/closconv.chiral:337-340`, `lib/lowering/upper/closconv.chiral:343-350`, `lib/lowering/upper/closconv.chiral:365-376`, [[records/findings]] FD-18, [[decisions/decision-erased-word-level]]
- checked:  2026-09-08
- owner:    enforcement/N16
- from:     FD-18

### PRB-77 the catalog calls preserve-check a translation validator, and the arity refutes it

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    element
- about:    docs/elements/catalog.md
- claim:    `docs/elements/catalog.md:484`, E169: `preserve-check is ALREADY a translation validator -- it re-checks every compiled body against its declared type, per-compilation, which is structurally the technique CompCert uses for the passes it does not prove outright.`
- measured: **False by arity, and [[records/findings]] FD-20 measured the definitions it fails.** A translation validator is a function of TWO programs. FD-20 pinned four statements of it: CompCert's `Validate(S, C)`, `check_function (rtl) (ltl) (env)` in `COMPCERTALLOC`, `V : Source x Target -> boolean` in `VALSCHED`, and `transf_c_program_correct` relating `Csem.semantics p` to `Asm.semantics tp`. `ck-prog` is `(-> CEnv Prog TckR)` (`lib/lowering/tal/check.chiral:308`) and both arguments are target-level, so accepting a program witnesses target well-typedness alone, which FD-20 places as TALTR's Corollary 6.3 over this target and nothing further. Re-checking a body against its DECLARED type is a target-internal judgment and the declared type is part of the same artifact, so no source program is consulted at any point. ⚑ **The tree already holds its own refutation as a measurement.** [[records/enforcement-arc]] EN-20: `arm-body`'s `(none)` arm emits `const 0`, the literal matched the declared return when the codomain was ground, `ck-prog` accepted, and the target returned `0` where the source returned `30`. A target-well-typedness check accepted a program that did not preserve the source's meaning, which is exactly the gap this catalog sentence claims is closed. ⚑ **And the honest version of the sentence is available.** FD-20 measured `lib/lowering/tal/eval.chiral` (187 lines) and `lib/evidence/interp.chiral` (109 lines) as the target and source halves a real validator would be built on, both with zero importers, re-measured 2026-09-08.
- evidence: `docs/elements/catalog.md:484`, `lib/lowering/tal/check.chiral:308`, [[records/findings]] FD-20, [[records/enforcement-arc]] EN-20
- checked:  2026-09-08
- owner:    `enforcement/N13` (the cell itself is `E169`'s, `docs/elements/catalog.md:489`), homed 2026-11-18 by the minor-hole triage; was none
- from:     FD-20

### PRB-78 `i64->str` segfaults on `INT64_MIN`, because negation overflows to itself

- state:    FIXED
- author:   unreviewed
- note:     none
- level:    source
- about:    lib/prelude/prelude.chiral
- claim:    `lib/prelude/prelude.chiral:87` declares `(extern i64->str (-> I64 Str))`, a total function over `I64` with no refinement narrowing its domain. Seventeen modules under `lib/` call it.
- measured: **2026-09-08: one input kills the process. `(put (i64->str (shl 1 63)))` dies with SIGSEGV, exit 139**, under the promoted compiler at `f639acf` and under every generation built during `E189`. Isolated with a two-line probe, and the control `(put (i64->str (- 0 1)))` prints `-1` and exits 0. The cause is in the TAL implementation: `erase.chiral:118` binds the extern to `nb-i64s`, whose body at `lib/lowering/tal/bytes.chiral:294-309` takes the negative branch through `(ti-prim 7 (op-sub) 1 0)`, which is `0 - n`. For `INT64_MIN` that wraps to `INT64_MIN` again, so the value stays negative, the digit loop never reaches its bound, and the write runs off the cell. **The defect predates `E189`** and was found by it: `E189`'s gate needs `2^63` as an operand, so `prog/e189-widening-multiply.prog` routes around it with 16-nibble unsigned hex rather than widening its own write surface, and says so at its `:16-21`. ⚑ **RE-VERIFIED 2026-09-23 through a second operand form, and the row stays OPEN.** `(i64->str (- (- 0 9223372036854775807) 1))` under `bin/chirality run` dies at exit 139 and the control `(i64->str (- 0 9223372036854775807))` prints `-9223372036854775807` at exit 0, so the fault is the value and never the literal spelling: `shl 1 63` and the subtraction reach the same lane. The `crypto-primitives/K2` design run found it independently the same day and reported it at `docs/arcs/parts/crypto-primitives-K2.md:218-222`, its §5 question 9 recording that no roster row holds it.
- evidence: `lib/prelude/prelude.chiral:87`, `lib/lowering/tal/erase.chiral:118`, `lib/lowering/tal/bytes.chiral:294-309`, `prog/e189-widening-multiply.prog:16-21`, commit `c86b007`. Re-runnable 2026-09-23: a root of `(import "prelude/prelude") (import "ports/ports") (def compile-main (=> Unit Unit) (lam (u) (do (print (i64->str (- (- 0 9223372036854775807) 1))) unit)))` under `bin/chirality run` exits 139, and the same root at `(- 0 9223372036854775807)` exits 0
- checked:  2026-09-23
- owner:    none
- from:     none
- element:  `substrate-floor/SU19`, set 2026-11-06. Before that UNASSIGNED: no roster row held it, re-checked 2026-09-23. **The arc that owes one is [[arcs/substrate-floor-arc]]**: the faulting body is `nb-i64s` in `lib/lowering/tal/bytes.chiral`, which is that arc's S3 group and `substrate-floor/SU8`'s module under `E25`, and the wrap that causes it is the `INT_MIN` case `substrate-floor/SU7` already names as wanted at `docs/arcs/substrate-floor-arc.md:184`. Neither row states the defect. [[arcs/crypto-primitives-arc]] is the first consumer to meet it: requirement 3's vector gate prints lanes and a 64-bit permutation produces this one. `emitted-speed/X8` and `X9` are open and neither reaches the prelude's string layer **2026-11-06:** `tools/test/samples/punch/runs_i64str_int_min_segv.prog` reproduces it at `b2386127`, exit 139, and re-ran at `3c373a40` to print `before` and die with SIGSEGV, exit 139. `substrate-floor/SU19` holds it. **FIXED 2026-11-08 by `E273`** (commit 6d9fcd28): `nb-digits` and `nb-fill` take the magnitude as the unsigned word, divided by `mulhu` and `shr` (`lib/lowering/tal/bytes.chiral:257-327`); the fixture, moved to `tools/test/samples/e273_i64str_int_min.prog`, prints `-9223372036854775808` and exits 9, and Phase 71 (`tools/test/i64-str.sh`) asserts it beside the `-9223372036854775807` control, every power of ten and both ends of the range, with three mutants each reddening it (`records/substrate-floor.md` SU-06).

### PRB-79 `refine.chiral` defers its own second half to `E41`, which is region types

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    source
- about:    lib/typing/refine.chiral:7
- claim:    `lib/typing/refine.chiral:7` closes the file's header with its non-goal and routes it: `Non-goal: the full-predicate REFACTOR (solver, inter-variable arith) -> E41.` That arrow is the one pointer the typing tier gives for who owns arithmetic over the refinement domain, and `:1-7` establishes that what E9 built is the decision procedure alone.
- measured: **2026-09-09: `E41` is a different subject and will never build it.** `docs/elements/catalog.md:168` gives `E41` as `Region types (retire runtime offset/bounds checks)`, edge 3, reference class `region calculus (Tofte–Talpin)`, track SH. Regions are a memory-lifetime discipline. That element carries no predicate solver, no arithmetic over `Constraint` (`lib/typing/refine.chiral:13-18`), and nothing that would derive one interval from another. So a reader following the deferral lands on an element whose title, reference class and edge are all about storage, and the deferred half stays unowned: a search of `docs/arcs/` for a roster row over inter-variable arithmetic returns none, and `GAP-23` records the absence. Recording the misdirected pointer is a fact about the tree, and this row defers nothing of its own. ⚑ **2026-09-10: the measurement above is half right, and the half that is wrong is load-bearing.** `docs/elements/specs/E41-region-types-SPEC.md` is `status: audited`, and its §1 deliverable is a *"**linear arith-expression bound**"*, a *"sum of atoms"* against an atom, `(<= (+ o s) cap)`, in `refine.py`'s entailment, with §3 decision 2 reading *"**RESOLVED: E41 owns it**"* and naming E22's refined cursor and E25's byte-cell faces as the consumers it owns it for. So E41 does carry arithmetic over `Constraint`, and it is the catalog row and the ledger row that omit the subject. What that SPEC puts outside E41 is *"the **general/nonlinear** refinement solver"*, in its own non-goals. The repoint this row asks for therefore splits two ways: the linear sum stays E41's, and the rest of `refine.chiral:7`'s `full-predicate REFACTOR` is `enforcement/N22`'s, which is a saturated application admitted as a refinement atom's operand plus a `=>` value binder visible to the atoms of the seats after it.
- evidence: `lib/typing/refine.chiral:1-7`, `lib/typing/refine.chiral:13-18`, `docs/elements/catalog.md:168`, `docs/elements/specs/E41-region-types-SPEC.md:29-42` (§1 deliverable and non-goals), `:75` (§3 decision 2), `docs/arcs/enforcement-arc.md` `enforcement/N22`
- checked:  2026-09-10
- owner:    `enforcement/N22`
- from:     none
- element:  `E41` is minted and owns the linear sum alone, so it is cited here and is half of the fix. `enforcement/N22` holds the other half and is `unminted`.

### PRB-80 the three-permutation ranking has no word-width column, and this substrate charges for width

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    doc
- about:    .planning/CRYPTO-TRANSLATION.md
- claim:    `.planning/CRYPTO-TRANSLATION.md:128` states that at a 256-bit mark three permutations are conformant and the choice falls to other terms, then ranks them in one table at `:131-135` on two columns, state and rounds: Ascon-p at 40 B and 12 rounds, Xoodoo at 48 B and 12, Keccak-f[400] at 50 B and 20. `:125` gives the reading the table serves, `ops per byte move hard. State size holds`.
- measured: **2026-09-09: lane width is a term this substrate charges for on every operation, and the ranking has no column for it.** Every lane in this tree is an `I64`, so a permutation whose lanes are narrower pays a mask wherever the value must wrap. Measured in the built kernel: `add32` (`lib/crypto/chacha.chiral:20`) is `(band (+ a b) M32)`, two prim applications against the one a 64-bit lane add costs, and `rotl32` (`:24-25`) is `(band (bor (shl x n) (shr x (- 32 n))) M32)`, five prim applications against the three the 64-bit rotate idiom costs. `docs/arcs/parts/emitted-speed-X8.md:358` counts the same expression as four operations with the constant subtract folded, and records that a 64-bit rotate primitive buys nothing here, because the wrapped bits of a 32-bit value land at bit 32 and above and a mask drops them. That design also records the 32-bit lane as `C32` and `B8` and states `docs/arcs/emitted-speed-arc.md` does not schedule it, so the cost stands for as long as the ranking is used. The fix owed is the column, and it is owed whichever way the column falls. ⚑ **No candidate's lane width is asserted here.** `.planning/sources/` pins `ASCONSPEC` and `FIPS202` and holds no Xoodoo specification; the only occurrence of the name under the pins is a navigation link in `KECCAKSUM.txt:106`. Turning this into a ranking needs a `research` run that pins each candidate's lane width first.
- evidence: `.planning/CRYPTO-TRANSLATION.md:125`, `.planning/CRYPTO-TRANSLATION.md:128`, `.planning/CRYPTO-TRANSLATION.md:131-135`, `lib/crypto/chacha.chiral:20`, `lib/crypto/chacha.chiral:24-25`, `docs/arcs/parts/emitted-speed-X8.md:358`, `.planning/sources/KECCAKSUM.txt:106`
- checked:  2026-09-09
- owner:    crypto-primitives/K2
- from:     none
- element:  unminted. `crypto-primitives/K2` is the permutation module row and inherits the choice directly. `crypto-primitives/K13` is the target declaration row, which is where width would become a stated term of a target.

### PRB-81 the compiler labels 182 body-compile failures as extern refusals

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    source
- about:    lib/lowering/compile-back.chiral
- claim:    `docs/elements/catalog.md` E184 R2: `skipped`'s reason is itself a closed sum carrying evidence, `extern-with-no-wrapper naming the op`, `type-does-not-peel naming which type and where`, `callee-cascade naming the chain`, and E157's rule applies unchanged so a `str-cat`'d sentence here reintroduces what E157 removed.
- measured: **The compiler labels a body-compile failure as an extern refusal, 182 times.** `lib/lowering/compile-back.chiral:271` wraps EVERY term-level `le-skip` as `(mk-skrec name (sk-extern er))`, and `lib/lowering/skip-diag.chiral:28` renders `sk-extern` as the tag `"extern"`. Measured by [[records/enforcement-arc]] EN-28 over 69 roots: the term-level channel produces **182** records in three classes (`higher-order application` 162, `lambda stays upper` 10, `body is not a lambda chain` 10), and `filter-erasable` produces **5** genuine extern-with-no-wrapper refusals. All 187 carry the same constructor and the same tag, so **182 of 187 things the compiler calls an extern refusal are not one**, a 97% misattribution on that tag. ⚑ **Mechanical rather than cosmetic.** A reader or a gate counting `extern` skips reads 187 where 5 is the true figure, and the three real classes have no tag at all. E184's R2 names three reason constructors, and this is why one of them is doing four jobs. ⚑ **Mints nothing.** [[decisions/decision-def-partition]] settles that the partition is E184's R1 identically, so this is R2's evidence half and E184 owes it.
⚑ **RE-CLASSIFIED 2026-09-10 by [[records/findings]] FD-24: this row is UNDER-CLASSIFICATION and it was read as restatement drift in session.** The distinction decides an open decision. Under-classification is one constructor serving four causes, which is what the 182 of 187 measures, and it argues FOR a wider report sum. Restatement drift is a mirrored sum falling out of step with the source it copies, and FD-24 measured that **nothing in this tree is an instance of it**: GHC is the surveyed case, hand-maintaining `HsSyn` against `TH.Syntax` with its authors recording the drift, and its answer was to stop mirroring. Reading this row as drift put it on the wrong side of E184's decision 2.
- evidence: `lib/lowering/compile-back.chiral:271`, `lib/lowering/skip-diag.chiral:28`, `lib/lowering/skip-diag.chiral:15-16`, [[records/enforcement-arc]] EN-28, [[decisions/decision-def-partition]]
- checked:  2026-09-09
- owner:    E184
- from:     EN-28

### PRB-82 refine.chiral routes the solver refactor to E41, which is region types

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    source
- about:    lib/typing/refine.chiral
- claim:    `lib/typing/refine.chiral:7`: `Non-goal: the full-predicate REFACTOR (solver, inter-variable arith) -> E41.` `docs/arcs/parts/enforcement-N18.md` §4 Shape 3 rests on that line, routing the widening of `operand-ok?`'s admissible operand to E41 and declining to open a row on the strength of it.
- measured: **E41 is about region-based memory management and its rows say nothing about a refinement solver.** `docs/elements/catalog.md` reads `E41 | Region types (retire runtime offset/bounds checks) | discipline lib only; edge 3 | region calculus (Tofte-Talpin) (PAPER)`, and `docs/elements/ledger.md` reads `E41 | regions | design | Region types (retire runtime offset/bounds checks)`. Neither mentions predicates, entailment, a solver or inter-variable arithmetic. Tofte and Talpin's region calculus is a memory-allocation discipline, so the reference class does not carry the subject either. ⚑ **The two subjects meet only at the phrase `bounds checks`.** A region type retires a bounds check by making the allocation's extent static; a refinement solver retires one by proving the index in range. Same symptom, different mechanism, and the tree's own `arc-open` collision rule is about exactly this. ⚑ **What rests on it.** `enforcement/N18` §4 Shape 3 is the enabling change every other shape in that design terminates at, and §5 chose Shape 6 **with Shape 3 as the mechanism and its ownership deferred**. That design states the residue in its own words: whether an application, as distinct from inter-variable arithmetic, is inside E41's scope `is named by no artifact in the tree`. This row is that artifact. Until it is settled, the widening has no owner: E41 by a comment whose element is about something else, or a row nobody has opened. ⚑ **SETTLED 2026-09-10 by E41's own SPEC, and the answer is a split.** `docs/elements/specs/E41-region-types-SPEC.md` (`status: audited`) §1 scopes that element's refinement half to a *"**linear arith-expression bound**"*, a sum of atoms against an atom, and lists *"the **general/nonlinear** refinement solver"* in its non-goals; §3 decision 2 reads *"**RESOLVED: E41 owns it**"* for that sum and names E22's cursor and E25's byte-cell faces as its consumers. **Two things follow.** First, the measurement above is true of the catalog and the ledger and false of the element: E41 does carry arithmetic over `Constraint`, and its two one-line rows omit it. Second, the widening is still outside E41, on the SPEC's own words: a saturated application falls outside that sum, and a binder's scope carries no arithmetic at all. **This contradicts `docs/arcs/parts/enforcement-N18.md` §5 question 5**, which recorded the narrower question as *"named by no artifact in the tree"*; the SPEC is that artifact, read from E41's side. `enforcement/N22` is the row, opened in `docs/arcs/enforcement-arc.md` on 2026-09-10 at `origin` `pair`, `req` 1, `state` `open`. `lib/typing/refine.chiral:7` is compiler source inside the blob and is left standing under [[working-discipline]]'s build rule. **What it should read**: the linear sum `(<= (+ o s) cap)` goes to E41, and the application operand and the `=>` binder scope go to `enforcement/N22`. ⚑ **2026-09-11: the citing side reads that, and this row stays OPEN on the comment.** A `revisit` of `docs/arcs/parts/enforcement-N18.md` against this row (`records/enforcement-arc.md` EN-34, commit `e58aa32`) returned AMEND and marked ten sites in that design: §2's routing paragraph, §3's verdict, §4 Shape 3's Owner, §4 Shape 6, the shape-dependency table, §5's call, §5 questions 4 and 5, and three places in §6. §5 now reads *"Shape 6, with Shape 3 as the mechanism, owned by `enforcement/N22`"*, and §4 Shape 3's claim that the narrower question *"is named by no artifact in the tree"* is corrected against E41's SPEC. Shape 3's capability, its term-keyed-fact cost and its `C1 == C2` build price were re-tested at HEAD `bffa265` and are intact, so only the ownership sentences moved. **This row stays `OPEN` because its subject is `lib/typing/refine.chiral:7`**, which still carries the whole arrow and is compiler source inside the blob, left standing under [[working-discipline]]'s build rule.
- evidence: `lib/typing/refine.chiral:7`, `docs/elements/catalog.md` E41, `docs/elements/ledger.md` E41, `docs/elements/specs/E41-region-types-SPEC.md:29-42`, `:75`, `docs/arcs/parts/enforcement-N18.md` §4 Shape 3 and §5, `docs/arcs/enforcement-arc.md` `enforcement/N22`, [[records/findings]] FD-26, `records/enforcement-arc.md` EN-34 (the 2026-09-11 AMEND, commit `e58aa32`)
- checked:  2026-09-11
- owner:    `enforcement/N22`
- from:     none

### PRB-83 check AE reads a prose mention as arc membership

- state:    FIXED
- author:   unreviewed
- note:     none
- level:    source
- about:    tools/ledger-lint/ledger-lint.py
- claim:    `docs/goals/README.md:27` states the invariant check AE enforces, and `tools/ledger-lint/ledger-lint.py:1866-1872` says the check refuses silence: an unbuilt element is named by an arc, or the unspoken lens carries it.
- measured: **AE tests a spelling.** `:1883` builds its `named` set with `re.findall(r"\bE(\d+)\b", f.read_text())` over the whole arc file, so any occurrence anywhere counts as belonging. `docs/arcs/tool-authority-arc.md:275` names E148 and E149 inside its boundary section, saying `ls` and `find` "need naming authority for a reason this arc does not address", which is the arc REFUSING them, and AE reads it as coverage. Three more of the same shape: `scriba/S6` is blocked on E132 rather than owning it, `docs/arcs/enforcement-arc.md` calls E154 "E154's fifth instance", and that same file says of E169 "no arc names it (UNS-45)" while the mention itself satisfies AE. Several arc-local row ids spell `E1` to `E4` at `docs/arcs/display-calculus-arc.md:127-130` and count too. `:1888` also skips `built` and `superseded` outright, which drops 95 of the 144 unrostered elements before any test runs. Measured 2026-09-10: **42 of 186 catalog elements hold a roster row and 144 hold none**, while AE reports nothing. The fix is to test roster membership, which `tools/pack/pack.py`'s `row_elements` already parses. ⚑ **FIXED 2026-09-13: the predicate reads the roster cell.** `check_ae` now calls `_homed()` (`tools/ledger-lint/ledger-lint.py:1882`), which walks every `docs/arcs/*-arc.md` through `tools/pack/pack.py`'s own `roster_all` and `row_elements`, loaded by `_load_pack()` (`:1865`) in the shape `_load_frontier()` (`:576`) already established, so this check and `pack.py --mint` hold ONE definition of what a roster row names. **Belonging is a roster row whose element cell carries the number.** A prose mention stops counting: `tool-authority`'s boundary section, `scriba/S6`'s blocked-on note, `enforcement-arc`'s two mentions of E154 and E169, and `display-calculus`'s `E1` to `E4` row ids all fall out, and `bridge/C4`'s cell ``E40`, `E56`` yields E40 and E56 with no E4 in it. The `built` and `superseded` skip is gone, per the author's ruling of 2026-09-10. Multiplicity is allowed and nothing counts seats: E183 reads `diagnostics/W1` and `file-types/K2` and passes on both. ⚑ **Measured against one tree, `5ab2c28` plus this edit: AE went from 0 findings to 100 standing.** 143 of 187 catalog elements hold no roster row; 43 of those carry a row in `records/lenses/unspoken.md`, which `docs/goals/README.md:27` accepts as the admission, so the check refuses the remaining **100**: 93 `built`, 4 whose ledger state cell `_ledger_state()` cannot parse, 2 `design` and 1 `superseded`. ⚑ **The 100 raise `Owed` under the noun `element home` and report five summary lines.** That is the reading check AN already took on 151 lens rulings, and it keeps the other forty checks readable: the full run reads `143 violations found, 100 element homes owed, 27 author calls owed, 173 lens rulings owed, 2 checks that checked nothing`, with every other check's count unmoved. The two mint limbs stay violations and suppress the owed count when either fires. ⚑ **One thing the prompt for this repair asserted is absent from the tree.** No ruling exempts a `superseded` row from homing: `records/homing-triage.md:257` question C asks it and stands unanswered, so E86 is reported rather than skipped, which is what the 2026-09-10 ruling's own words cover. ⚑ **Amended on merge 2026-09-13.** The run reported 100 owed and refused to exempt `superseded`, correctly, because no ruling was recorded. The author had given it on question C of `records/homing-triage.md` and the session had not written it down; it is now a `ruled` row in [[records/author-calls]] and the check reads it, so the owed count is **99** and `E86` is out.
- evidence: `tools/ledger-lint/ledger-lint.py:1865-1880` (`_load_pack`), `:1882-1904` (`_homed`), `:1906-1993` (`check_ae`), `:2616-2621` (the `GUIDE` row for AE), `records/author-calls.md:369`, `records/homing-triage.md:257`, and at `5ab2c28` `tools/ledger-lint/ledger-lint.py:1866-1872`, `:1883`, `:1888`, `docs/arcs/tool-authority-arc.md:275`, `docs/goals/README.md:27`, `records/homing-triage.md`, `tools/pack/pack.py` `row_elements` (`6e9c76a`)
- checked:  2026-09-13
- owner:    none
- from:     none

### PRB-84 one word carries two deferrals, and the tree reads the wrong one

- state:    FIXED
- author:   unreviewed
- note:     none
- level:    doc
- about:    docs/decisions/decision-scope.md
- claim:    `docs/decisions/decision-scope.md` defers the ownership-and-trust track and `docs/elements/ledger.md:36-38` bars `OT` work from current work and its documents from audit.
- measured: **Ruled by the author 2026-09-10: that deferral is an implementation deferral and says nothing about planning.** Homing an element is planning, so a deferred element still takes a roster row. The tree had read the single word the other way and acted on it: `docs/arcs/ownership-and-trust-arc.md:45-48` declines rows for seventeen elements because they "stay deferred with the track", and 13 unrostered `design` orphans were suppressed from the homing queue on the same reading. No vocabulary in the tree separates the two senses, so the next reader repeats it. **FIXED 2026-09-13.** The vocabulary landed at `eb70d68`: `docs/decisions/decision-scope.md:52-87` names **build-deferred** and **plan-deferred** and states that the scope call carries only the first, and `:79-87` separates the track deferral from a blocking condition, with E63 and the absent CHERI hardware as the worked example. This run carried that vocabulary into the two files that still contradicted it. `docs/elements/ledger.md:36-41` marks `OT` **build-deferred** and cites the section for the reach instead of restating one undifferentiated deferral; the audit exemption stands there on its own reason. `docs/arcs/ownership-and-trust-arc.md:53-66` replaces the sentence that declined rows for seventeen elements: those seventeen are owed a row, and the shape the author's attached instruction asks of each row is stated for whoever writes them. `:23-28`, `:71-75` and `:103-105` carry the same correction into the arc's header, its coverage and its resume state. No roster row was written and nothing was homed; that is its own unit. A search over `docs/` and `records/` found no third site declining to plan, name, roster or design on the strength of the track deferral. `docs/elements/catalog.md:54` repeats the decision's own instruction without a pointer to the reach section and declines no planning, so it is a restatement owed a pointer and no instance of this defect.
- evidence: `docs/decisions/decision-scope.md:52-87` and `:79-87`, `docs/elements/ledger.md:36-41`, `docs/arcs/ownership-and-trust-arc.md:23-28`, `:53-66`, `:71-75`, `:103-105`, `records/author-calls.md` the row "Whether the orphan program reaches the `OT` track", ruled at `d307682`, `records/baseline-alignment.md` BA-45, `docs/elements/catalog.md:54` (the source bullet the LEDGER Track column mirrors, given the same pointer on merge)
- checked:  2026-09-13
- owner:    none
- from:     none

### PRB-85 the one-arc invariant is written in three places and the author ruled it wrong

- state:    OPEN
- author:   ruled 2026-09-10
- note:     elements dont only belong to one arc fix that doc
- level:    doc
- about:    docs/goals/README.md
- claim:    `docs/goals/README.md:27` states "An element belongs to at least one arc, or the unspoken lens says nobody has ruled on it", and `:32` states that an element whose components serve two goals sits in both arcs.
- measured: **Ruled by the author 2026-09-10: elements do not belong to only one arc.** Two of the three homes were repaired 2026-09-13. The prose home now reads at-least-one, and `docs/goals/README.md:32` states the plural case outright with `E44` as its worked example, which dissolves the author call the old sentence created instead of answering it. The **48 `claim` fields** in `records/lenses/unspoken.md` re-quote the corrected sentence and all 48 rows stay open: each measures an element that no arc names at all, and zero arcs fails at-least-one as surely as it failed exactly-one. No `measured` field moved. The remaining home is `ledger-lint` check AE, where the defect is prose and never was behaviour: `check_ae` refuses only silence and carries no multiplicity test, so what still states the overturned invariant is the sentence quoted in its docstring at `tools/ledger-lint/ledger-lint.py:1868`. This row's count of three homes is low. `README.md:177` states the old rule live and outside the repair's write surface; `docs/decisions/decision-four-lenses.md:24` and `:60`, `records/author-calls.md:367`, `.planning/README-PLAN.md:108` and `.planning/BOUNDS-AUTHOR-CALLS.md:566` carry it as the argument of their own day. ⚑ **The tool home is repaired 2026-09-13, and it was two statements rather than the one this row counted.** `check_ae`'s docstring (`tools/ledger-lint/ledger-lint.py:1906`) now quotes `docs/goals/README.md:27` at its corrected wording and carries `:32`'s plural case in its own words, and `ledger-lint`'s `GUIDE` row for AE (`:2616-2621`), which restated the same invariant one screen away and which this row never named, was corrected in the same edit. `grep -rn 'exactly one arc' tools/` now returns nothing. The repair is prose only: `check_ae` never tested multiplicity, and the rewritten predicate passes E183 on two rosters. ⚑ **The row stays OPEN on one LIVE carrier, and `revisit` is the instrument for it.** `docs/decisions/decision-primitive-with-consumer.md:125-128` reads *"[[goals/README]] `:27` makes an element belong to exactly one arc, so the seat has to be picked and this document does not pick it"*, present tense, in a settled decision under `## What this does not rule on`. It states the dead rule and reasons from it, so a current decision document still carries the invariant and an open question of its own rests on a premise the ruling dissolved. ⚑ **And the last repair of that paragraph is now stale.** `records/bounds-residue.md:29-31` fixed it on 2026-09-10 by repointing it at `docs/goals/README.md:27`, which is the sentence overturned that same day, so that row's `FIXED` names a citation that no longer says what it was repointed to say. Neither document was in this unit's write scope. What closes this row is one `revisit` of [[decisions/decision-primitive-with-consumer]] against the ruling.
- evidence: `docs/goals/README.md:27`, `docs/goals/README.md:32`, `tools/ledger-lint/ledger-lint.py:1906-1915` and `:2616-2621` as repaired (at `5ab2c28` the docstring line was `:1868`), `docs/decisions/decision-primitive-with-consumer.md:125-128`, `records/bounds-residue.md:29-31`, `records/lenses/unspoken.md` (48 rows re-quoted), `README.md:177`, `records/homing-triage.md` question G, `README.md:177` (corrected on merge 2026-09-13), `docs/decisions/decision-primitive-with-consumer.md:125-128`, which is a LIVE dependency where the other five are history: it leaves "which arc holds a pair whose halves sit in different arcs" open **because** the invariant forced a single seat, so the ruling dissolves its premise and that open question is owed a `revisit`)
- checked:  2026-11-18
- owner:    `presentability/D9`, opened 2026-11-18 by the minor-hole triage; was none
- from:     none

### PRB-86 nothing measures the goal-arc-element chain

- state:    FIXED
- author:   unreviewed
- note:     none
- level:    source
- about:    tools/lens/lens.py
- claim:    `docs/arcs/README.md:28-29` makes the chain the model: an arc is elements assembled toward one goal, an element is one catalog item. `docs/definitions/OVERVIEW.md` is the generated view across every arc, and `ledger-lint` runs forty-odd checks.
- measured: **FIXED, measured 2026-09-13.** `python3 tools/lens/lens.py chain` walks the chain on six rungs and writes its summary into `docs/definitions/OVERVIEW.md` under `## The chain`. Covered of total: goal done-condition to arc 49 of 68, arc to goal done-condition 25 of 29, arc requirement to roster row 124 of 136, roster row to arc requirement 297 of 297, arc to minted id 12 of 29, catalog element to arc roster row 44 of 187. The census counts a hole and a gate counts an UNADMITTED one, so the two are expected to disagree: all 12 unserved requirements carry a gap or unspoken row and check AG is green, and 43 of the 143 unhomed elements carry an unspoken row while 1 is `superseded`, which is how 143 becomes the 99 check AE raises. This row recorded 42 of 186 elements holding a roster row; the same measurement today reads 44 of 187, taken with check AE's own parser, where the 42 came from a throwaway script. Both named ends print: the four arcs no goal condition names are `memory-discipline`, `part-split`, `terminal` and `tool-authority`, and `terminal-arc` prints as serving `goals/display` condition 2 while that condition declares itself unopened. **Residue: two of the six rungs carry a census and no gate.** Nothing fails when an arc sits under no goal condition or when an arc rosters no minted id, and gating the first presupposes the two author calls the view names.
- evidence: re-runnable: `python3 tools/lens/lens.py chain` prints the six rungs and every hole, and `python3 tools/lens/lens.py overview --check` exits 0 against the written section. `tools/lens/lens.py` (`chain`, `chain_view`), `docs/definitions/OVERVIEW.md` `## The chain`, `records/homing-triage.md`, `records/author-calls.md`, [[records/lenses/problems]] PRB-83
- checked:  2026-09-13
- owner:    none
- from:     none

### PRB-87 the crossing table declares an invariant against a file that does not exist

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    source
- about:    lib/lowering/tal/crossing-wraps.chiral
- claim:    `lib/lowering/tal/crossing-wraps.chiral:8-11` declares an invariant: *"this must agree with lib/sys-linkage.chiral `sys-bindings` (the linkage-side authority, consulted by native.py)"*, and names two tests that load `sys-linkage` to rebuild `sys-bindings` from the table. The same header at `:3-4` sends the reader to `native.py:294`, `_conv_code`'s `sys_bindings` branch, for the ERASE rewrite it describes.
- measured: **Both named authorities are absent, and the real dependency runs the opposite way.** There is no `lib/sys-linkage.chiral`: `find lib -name sys-linkage.chiral` returns `lib/lowering/tal/sys-linkage.chiral` alone. `native.py` went out with the Python backend and `find . -name native.py` returns nothing. The file that does exist DERIVES what the header calls the authority. `lib/lowering/tal/sys-linkage.chiral:24` imports `lowering/tal/crossing-wraps`; `:90-92` define `cw->binds`; `:93` reads `(def sys-bindings (List SysBinding) (cw->binds crossing-wraps))`; and its own comment at `:87-89` says so, *"sys-bindings is DERIVED from crossing-wraps (the single authority the erase image also reads) -- so the erase-side routing and the linkage-side binding table cannot drift"*. A row added to `crossing-wraps` therefore owes no second edit anywhere, while the header instructs the next editor to make one against a path that resolves to nothing. The routing behaviour is correct and the stale header is the whole defect. Found by `E199`'s design run and recorded at `docs/arcs/native-window-arc.md:94-97`. **The owner is absent.** `E199` adds one row to this table and its SPEC is unwritten (`docs/arcs/native-window-arc.md:81-82`), so the comment repair has a natural carrier and no document assigns it.
- evidence: re-runnable: `find lib -name sys-linkage.chiral` returns `lib/lowering/tal/sys-linkage.chiral` alone; `grep -c 'cw->binds' lib/lowering/tal/sys-linkage.chiral` returns 4. `lib/lowering/tal/crossing-wraps.chiral:3-4`, `:8-11`, `lib/lowering/tal/sys-linkage.chiral:24`, `:87-93`, `docs/arcs/native-window-arc.md:81-82`, `:94-97`
- checked:  2026-09-15
- owner:    `native-window/W5`, homed 2026-11-18 by the minor-hole triage; was none
- from:     none

### PRB-88 a def calling an unrouted extern is blamed on the wrong crossing

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    source
- about:    lib/lowering/upper/lower.chiral:278
- claim:    `lib/lowering/upper/lower.chiral:278` is the single site that builds this message, `(none (er-skip (str-cat "extern does not lower: " n)))`, where `n` is the head of the application whose signature lookup in `(ce-prims ce)` missed at `:277`. The message names the extern whose lookup failed.
- measured: **The name it prints belongs to a crossing that lowers.** Two probe roots, measured 2026-09-15 against `bin/chirality-bin`: `socketpair` plus `pool-create` passes `bin/chirality check` at exit 0; the identical root with one `sock-send-fd` call added fails at exit 1 with `no emitted label for entry compile-main | skip chain for compile-main: compile-main: extern does not lower: socketpair`. `sock-send-fd` carries no `crossing-wraps` row (PRB-71); `socketpair` carries one at `lib/lowering/tal/crossing-wraps.chiral:39`, and the passing root proves it lowers. The blame therefore names the def's scrutinee crossing and says nothing about the call that failed. `E199`'s audit reproduced this from fresh sources at the byte-identical message, and `docs/arcs/native-window-arc.md:99-101` records it as one of two defects `E199` leaves standing. **The measurement this row owes, which no run has taken:** whether the string is wrong, or `(ce-prims ce)` genuinely lacks `socketpair` in the failing compile. The first repair sits in `lib/lowering/upper/lower.chiral` and the second in whatever populates the prim signature table, so the two have different fixes and this row cannot name one until that measurement lands. **The owner is absent:** `docs/arcs/native-window-arc.md:99` calls this a defect `E199` does not fix and owes it a row, and no roster row holds it. It survives any fix to `E199`, because the blame site is the lowering front end.
- evidence: re-runnable: `printf '(import "prelude/prelude")\n(import "ports/sock")\n(import "ports/pool")\n(import "ports/fd")\n(def compile-main (=> I64 I64) (lam (_) (case (socketpair unit) ((sp-err m) 1) ((sp-ok a b) (case (pool-create 16384) ((pool-r pl fd) (do (sock-close a) (sock-close b) (fd-close fd) (pool-close 16384 pl) 42)))))))\n' > /tmp/pa.chiral && ORIG_DIR=/tmp bin/chirality check /tmp/pa.chiral` exits 0, and the same root with the `pool-r` arm's body replaced by `(case (sock-send-fd a (str->bytes "x") fd) ((sfd-err e s f) (do (sock-close s) (fd-close f) (sock-close b) (pool-close 16384 pl) 1)) ((sfd-ok s) (do (sock-close s) (sock-close b) (pool-close 16384 pl) 42)))` exits 1 printing `extern does not lower: socketpair`. `lib/lowering/upper/lower.chiral:275-278`, `lib/lowering/tal/crossing-wraps.chiral:39`, `docs/arcs/native-window-arc.md:99-101`, [[records/lenses/problems]] PRB-71
- checked:  2026-09-15
- owner:    `enforcement/N1`, homed 2026-11-18 by the minor-hole triage; was none
- from:     none

### PRB-89 the environment crossing family does not lower and the catalog files it BUILT

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    element
- about:    E107
- claim:    `docs/elements/catalog.md:442` files E107, the porttype-consuming native close family, as **BUILT**, names `env-close` among the five members it covers, quotes it as declared at `lib/ports/clock.port:40`, and cites the crossing rows as `lib/lowering/tal/crossing-wraps.chiral:42-44`. `docs/elements/ledger.md:204` files E107 `built`.
- measured: **The cited rows route three crossings and no environment crossing is among them.** `crossing-wraps.chiral:42-44` carry `sock-close`, `lsock-close` and `fd-close`, each to `nb-sys-close`. `grep -c 'env-' lib/lowering/tal/crossing-wraps.chiral` returns **0**, and `grep -rn 'nb-sys-env\|nb-env' lib/lowering/tal/` returns nothing, so the family lacks a floor crossing as well as a routing row. All three members sit in one file under one comment: `lib/ports/clock.port:34` declares `env-view`, `:39` `env-open` and `:40` `env-close`, with `:35-38` reading *"INTERIM ambient acquisition/disposal for the Env cap"*. Measured 2026-09-15: a root calling `env-open` and `env-close` fails `bin/chirality check` at exit 1 with `extern does not lower: env-open`, and **11 of the 24 files under `prog/demo/` name `env-open`**. So a BUILT cell names a member with no routing, on a citation that routes the other three. Found by `native-window/W6`'s design run. **The owner is absent for both halves.** No element owns the environment lowering: `docs/arcs/native-window-arc.md:57-58` rosters `W5` for `sock-send-fd` and `W6` for a gate over `prog/demo/`, and neither reaches `env-*`. The catalog cell correction has no row either.
- evidence: re-runnable: `grep -c 'env-' lib/lowering/tal/crossing-wraps.chiral` returns 0; `grep -rln 'env-open' prog/demo/ | wc -l` returns 11; `printf '(import "prelude/prelude")\n(import "ports/clock")\n(def compile-main (=> I64 I64) (lam (_) (let (1 e0 (env-open unit)) (do (env-close e0) 42))))\n' > /tmp/pe.chiral && ORIG_DIR=/tmp bin/chirality check /tmp/pe.chiral` exits 1 printing `extern does not lower: env-open`. `docs/elements/catalog.md:442`, `docs/elements/ledger.md:204`, `lib/lowering/tal/crossing-wraps.chiral:42-44`, `docs/arcs/native-window-arc.md:57-58`
- checked:  2026-09-15
- owner:    `sys-face/SF4` (the BUILT cell is `E107`'s), homed 2026-11-18 by the minor-hole triage; was none
- from:     none

### PRB-90 `chirality check` returns OK on files whose externs cannot lower

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    source
- about:    bin/chirality:171-172
- claim:    `docs/definitions/working-discipline.md:97-99` carries the structural rule: a subcommand dispatching to a floor this tree lacks is a gate that cannot fail, and it reads on documents as well as on code, because a check aimed at a guess passes by looking at nothing.
- measured: **`chirality check` is that gate, and the mechanism is one appended stub.** `bin/chirality:171-172` reads `grep -q '(def compile-main' "$blob" || printf '(def compile-main (=> I64 I64) (lam (chirality-check-arg) 0))\n' >>"$blob"`. The emit walk starts at `compile-main`, so on a file carrying no entry the walk starts at a constant-returning lambda, reaches no def in the module, and asks no extern to lower. Measured over `prog/demo/` 2026-09-15: **18 of 24 files return OK and 6 refuse**, and `_recurse-ceiling.prog` is the only one of the 24 carrying a `compile-main` of its own, so the stub is appended for the other 23. Nine of the 18 that return OK name `env-open`, which cannot lower (PRB-89). The mechanism reproduces in two files differing by one identifier: the same body under `(def compile-main ...)` refuses with `extern does not lower: env-open`, and under `(def env-probe ...)` returns OK. This is how the `sock-send-fd` blocker went unnoticed while the demos were described as running. `docs/arcs/native-window-arc.md:111-113` records that no gate reads `prog/demo/`, and the verb that does read them says OK. **The owner is absent for the `check` semantics.** `native-window/W6` (`docs/arcs/native-window-arc.md:58`) would put a gate over `prog/demo/` and catch the symptom; nothing rosters the appended stub. PRB-03 records a second and distinct defect at the same two lines, the bare `grep` over blob text.
- evidence: re-runnable: `for f in prog/demo/*; do ORIG_DIR=$PWD bin/chirality check "$f" >/dev/null 2>&1 && echo OK || echo FAIL; done | sort | uniq -c` reads 18 OK and 6 FAIL; `grep -rl '^(def compile-main' prog/demo/` returns `prog/demo/_recurse-ceiling.prog` alone; `printf '(import "prelude/prelude")\n(import "ports/clock")\n(def compile-main (=> I64 I64) (lam (_) (let (1 e0 (env-open unit)) (do (env-close e0) 42))))\n' > /tmp/pe.chiral && ORIG_DIR=/tmp bin/chirality check /tmp/pe.chiral` exits 1, and the same file with the entry renamed `env-probe` exits 0. `bin/chirality:171-172`, `docs/definitions/working-discipline.md:97-99`, `docs/arcs/native-window-arc.md:58`, `:111-113`, [[records/lenses/problems]] PRB-03, PRB-89
- checked:  2026-09-15
- owner:    `baseline-alignment/AL1` with `AL2` (design in progress), homed 2026-11-18 by the minor-hole triage as a soundness hole; was none
- from:     none

### PRB-91 `_recurse-ceiling.prog`'s stated exclusion reason is stale

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    source
- about:    tools/test/run-tests.sh:159-162
- claim:    `tools/test/run-tests.sh:159-162` gives the reason for excluding `_recurse-ceiling`: *"a diagnostic that is SUPPOSED to fail. Its header says so: 'increment N until B1 produces a runnable ELF that segfaults or B1 itself fails'. It probes the native recursion ceiling by breaking."*
- measured: **It never reaches the ceiling.** Reproduced 2026-09-15 through Phase 7's own route: `bin/chirality check prog/demo/_recurse-ceiling.prog` fails at exit 1 with `load: arrow needs at least a domain and codomain`, a load-time refusal on the root's own signature. `prog/demo/_recurse-ceiling.prog:15` declares `(def compile-main (-> I64)`, one type where the arrow demands a domain and a codomain, so the file is refused before any recursion runs and `recurse-n 500` at `:16` is never reached. The exclusion stays correct and the reason attached to it is wrong, which makes the entry unfalsifiable: repair the arrow and the root still fails, for a cause the comment does not describe. `tools/test/run-tests.sh:154-155` states the property this breaks, that a KNOWN root which starts passing is reported so the list cannot rot silently. **The owner is absent.** No roster row holds the suite's exclusion list.
- evidence: re-runnable: `ORIG_DIR=$PWD bin/chirality check prog/demo/_recurse-ceiling.prog` exits 1 printing `load: arrow needs at least a domain and codomain`. `prog/demo/_recurse-ceiling.prog:15-16`, `tools/test/run-tests.sh:154-155`, `:159-162`, `:173`
- checked:  2026-09-15
- owner:    `enforcement/N79`, opened 2026-11-18 by the minor-hole triage; was none
- from:     none

### PRB-92 the suite documents five excluded roots and excludes three

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    source
- about:    tools/test/run-tests.sh:157-166
- claim:    `tools/test/run-tests.sh:157-166` names five excluded roots with their reasons: `t5_utf8`, `t5_vt_parser` and `t6_apc_roundtrip` as pre-existing TUI breakage carried over from the old tree's own KNOWN_FAIL list, `_recurse-ceiling` as a diagnostic supposed to fail, and `e42_supervisor_accept` for binding `sock-connect`. `:153-155` states the contract: every root in the tree is swept, the known-failing ones are listed by name and reason, and a KNOWN one that starts passing is reported so the list cannot rot silently.
- measured: **`KNOWN_FAIL` carries three of the five.** `tools/test/run-tests.sh:173` reads `KNOWN_FAIL=" t5_utf8.prog _recurse-ceiling.prog e42_supervisor_accept.prog "`. `t5_vt_parser.prog` and `t6_apc_roundtrip.prog` are absent from it and both exist as sweepable roots: `grep -rl '^(def compile-main' lib prog` returns `prog/scriba/samples/t5_vt_parser.prog` and `prog/scriba/samples/t6_apc_roundtrip.prog`. Phase 7 matches by basename, `rb="$(basename "$rootf")"` at `:178` and `case "$KNOWN_FAIL" in *" $rb "*)` at `:183-184`, so a name the comment documents and the variable omits is silently inert: those two roots are graded as ordinary roots, and whether they pass or fail, no NEWPASS line can ever fire for them. Which side moves, the comment down to three or the variable up to five, turns on whether the two roots still break, which this row does not measure. **The owner is absent.** No roster row holds the suite's exclusion list.
- evidence: re-runnable: `grep -c 't5_vt_parser' tools/test/run-tests.sh` returns 1, the comment line; `grep -n 'KNOWN_FAIL=' tools/test/run-tests.sh` returns `:173` with three entries; `grep -rl '^(def compile-main' lib prog | grep -E 't5_vt_parser|t6_apc_roundtrip'` returns both files. `tools/test/run-tests.sh:153-155`, `:157-166`, `:173`, `:178`, `:183-184`, `prog/scriba/samples/t5_vt_parser.prog`, `prog/scriba/samples/t6_apc_roundtrip.prog`
- checked:  2026-09-15
- owner:    `enforcement/N79`, opened 2026-11-18 by the minor-hole triage; was none
- from:     none

### PRB-93 a ruled question is still documented as a standing author call

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    doc
- about:    docs/definitions/testing-floors.md:69
- claim:    `docs/definitions/testing-floors.md:69`, in the tal floor checker's row, states *"Which suite phase a new gate takes is a standing author call, `records/author-calls.md`"*, and the same cell reports the number contested across four documents.
- measured: **It was ruled nine days before this row, and the ruling names this file.** `tools/test/run-tests.sh:348-354` carries it: *"RULED 2026-09-06 by the author: native tests and harnesses, and this file is the only authority for a phase number"*, with the rule that a gate takes the first number colliding with nothing, 8 to 12 owed to unported old-tree phases and 21 to 23 held for Lane B. `records/author-calls.md:64` files the row `ruled` under the same date and quotes the same sentence. The comment at `:352-354` states the repair this row records as unmade: *"tal-check.sh, crypto.sh and testing-floors.md each stated a different answer for 21-23; they are corrected to point here rather than restate it"*. Two of the three were corrected and the third was left. `.planning/protocol/workflow.md` fixes the direction: source with its tests outranks a decision doc, so `testing-floors.md:69` is repointed at `run-tests.sh:348-354` and the standing-call sentence goes. **The owner is absent.** `presentability/D3` (`docs/arcs/presentability-arc.md:59`) covers `chirality verify` and its citations, one of which sits in this same file, and reaches no further; no row holds this sentence.
- evidence: re-runnable: `grep -n 'standing author call' docs/definitions/testing-floors.md` returns 69. `docs/definitions/testing-floors.md:69`, `tools/test/run-tests.sh:348-354`, `:352-354`, `records/author-calls.md:64`, `docs/arcs/presentability-arc.md:59`
- checked:  2026-09-15
- owner:    `presentability/D9`, opened 2026-11-18 by the minor-hole triage; was none
- from:     none

### PRB-94 nine port signatures declare no module coordinate, so the B quarantine binds nothing

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    source
- about:    lib/ports/
- claim:    `docs/decisions/decision-b-in-type.md:29` puts the quarantine on the signature: *"The quarantine is the signature."* The rule at `:32-33` makes category B a type level category realized as an ordinary module whose *"signature names its untyped referent and routes it through C"*, so the signature is what forces a use of an untyped referent through a category C supervisor. `lib/ports/ports.chiral:55` declares that supervisor, `(module ports/ports (cat C) (alt upper))`, and the header at `:54` states the reading: importing this module *"names the category C floor"*. The same header at `:50-53` says the facade's own crossings are empty because the real crossings live one import down, on the `.port` sheets.
- measured: **the nine sheets holding those crossings declare no coordinate at all.** `clock.port`, `fd.port`, `file.port`, `pool.port`, `process.port`, `pty.port`, `sock.port`, `stdio.port` and `tty.port` under `lib/ports/` carry no `(module ...)` form: `grep -c '(module ' lib/ports/*.port` returns 0 for every one of the nine. `ports/ports` is a supervisor by declaration with nothing declaring itself supervised, so nothing in the type forces a B use through C today, across the whole crossing surface. The tree holds one `(cat B)` declaration in total, `lib/lowering/tal/target-linux.manifest:18`, which is the lowering backend. Scale: 14 of the 95 `.chiral` files under `lib/` open a coordinate at line start, and the nine `.port` files add none. **The owner is absent.** Whether the repair belongs to `terminal/TM9`, to a port-tier row of its own, or to an element that already exists is the placement call `records/author-calls.md` carries at `unreviewed`.
- evidence: re-runnable: `for f in lib/ports/*.port; do grep -c '(module ' "$f"; done` returns nine zeros; `grep -rl '^(module ' --include='*.chiral' lib | wc -l` returns 14 against `find lib -name '*.chiral' | wc -l` of 95; `grep -rn '(cat B)' lib prog tools` lands on `lib/lowering/tal/target-linux.manifest:18` and on a comment at `lib/module/loader.chiral:262`. `lib/ports/ports.chiral:50-55`, `lib/ports/clock.port`, `lib/ports/fd.port`, `lib/ports/file.port`, `lib/ports/pool.port`, `lib/ports/process.port`, `lib/ports/pty.port`, `lib/ports/sock.port`, `lib/ports/stdio.port`, `lib/ports/tty.port`, `docs/decisions/decision-b-in-type.md:29`, `lib/lowering/tal/target-linux.manifest:18`
- checked:  2026-09-15
- owner:    sys-face/SF20
- from:     none

### PRB-95 a module asserts a partition invariant its own two split paths violate, and nothing imports it

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    source
- about:    prog/scriba/window.chiral
- claim:    `prog/scriba/window.chiral:34` declared, before the correction landed beside it on 2026-09-23, *"Tree invariant: children of a w-split partition the parent rect."* A partition is what makes a point query answerable by one traversal, which is the property `goals/display` condition 3 asks for and which `FD-44` measured no shipped system to have. This session cited the line to the author as the tree's one working partition precedent, in the author call at `records/author-calls.md`, and that citation was wrong.
- measured: **The non-degenerate binary split does partition and two other paths do not.** `rect-split-horizontal:81-84` computes `half` and `(- height half)` from the same `height` and starts the second rect at `(+ row half)`, so the pair tiles the parent with no gap and no overlap; `rect-split-vertical:94-97` is the mirror. **The degenerate arm returns two identical rects**: both functions case on `(<=i height 1)` / `(<=i width 1)` and return `(pair r r)`, a full overlap, with the refusal delegated to a caller by the comment at `:73-74`, *"Caller must detect this and refuse the split"*, which nothing enforces in a type. **And `rect-split-n:101` leaves gaps by construction**, its own comment at `:100` reading *"Integer division — remainder cells are unused"*, so `n` parts tile the extent only when `n` divides it. **The module has zero importers**: `grep -rn 'scriba/window' --include='*.chiral' --include='*.prog' .` returns only the file itself, over 25 defs, so every caller of the three splits is inside the module and no root reaches any of them.
- evidence: re-runnable: `sed -n '80p;93p' prog/scriba/window.chiral` returns the two `(true (pair r r))` arms; `sed -n '100p' prog/scriba/window.chiral` returns the remainder comment; `grep -c '^(def ' prog/scriba/window.chiral` returns 25; `grep -rn 'scriba/window' --include='*.chiral' --include='*.prog' . | grep -v '^./prog/scriba/window.chiral'` returns nothing. `FD-45` (`records/findings.md:807`) found the violation while pricing the partition arm; `FD-44` (`:763`) is the row that needed the precedent.
- checked:  2026-09-23
- owner:    unrostered. ⚑ **The fix is not a cleanup and is deliberately not taken here.** Whether a degenerate split refuses rather than overlapping, and whether `rect-split-n` refuses a non-dividing `n` rather than leaving cells unused, is the partition-against-order fork `records/author-calls.md` carries for the display layer under *Whether a display region partitions or merely orders*. `FD-44` measured that no surveyed system takes the partition side and `FD-45` measured that the arm is constructible by making the gap a member of the child list. Rewriting an unreached guard before that fork is ruled would take the author's decision in code.
- from:     none

### PRB-96 the reach model rests its anonymity claim on a precedent whose own pinned specification refutes it

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    doc
- about:    .planning/REACH-MODEL.md:115-117, :129-132
- claim:    `.planning/REACH-MODEL.md:115-117` states *"Anonymity survives the gate, because a `Grant` proves permission and never proves identity. A bearer capability or a membership proof answers "you may" without answering "who"."* Four lines below, `:129-132` supplies the only support that sentence carries: *"The precedent is one system. Tor v3 onion services with and without client authorization are these two positions: same crypto, same both-ends-hidden property, same anonymity, differing in whether the descriptor is encrypted to credential holders."*
- measured: **The pinned specification says the opposite about the authorised half of that precedent.** `.planning/sources/TORRENDV3.txt:2122` reads *"Users SHOULD NOT use the same public key with multiple hidden services."*, advice that exists because the key is stable and per-client: v3 client authorisation hands the service one public key it matches on every visit, so the service tells its authorised callers apart and links one caller's visits to each other. `records/findings.md` FD-46 scored the same system on the four properties and its table row `Tor v3 onion, client authorisation` reads `ident` **yes** and `link` **yes**, against `Grant`'s stated `never proves identity`. So the two positions the model calls *same anonymity* differ in exactly the property the sentence above them asserts, and the citation refutes the claim it was put there to carry. FD-46 recorded the defect in its own `element:` field, citing the paragraph at `.planning/REACH-MODEL.md:130-134` as it stood that day, and its write surface reached no `.planning/` document, which is why it stood.
- evidence: `.planning/REACH-MODEL.md:115-117`, `:129-132`, `.planning/sources/TORRENDV3.txt:2122`, `records/findings.md` FD-46 §1 table row `Tor v3 onion, client authorisation` and its `element:` field
- checked:  2026-09-23
- owner:    `crypto-primitives/K75`, opened 2026-11-18 by the minor-hole triage; was none. `.planning/REACH-MODEL.md` is an agent-tier document and no roster row anywhere takes its prose. `crypto-primitives/K31` at `docs/arcs/crypto-primitives-arc.md:192` is the row that reads from it, citing §4 as requiring permission proved without identity, so the repair changes what `K31` inherits and `K31` does not own the document
- from:     FD-46

### PRB-97 the reach model prices a signature on one side of the fetch path and claims it touches neither

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    doc
- about:    .planning/REACH-MODEL.md:522
- claim:    `.planning/REACH-MODEL.md:522` gives the post-quantum signature's position as *"the mutable pointer layer only"* and closes its state cell *"absent, and **it never touches the fetch path**"*.
- measured: **The same document's own walkthrough puts a verification on every first fetch.** `:689` is step 3 of *Reaching a public site, first time*, *"verify the signature against the seal"*, run by the asker before it will read the index, and `:693-696` makes that the general case: *"A signed pointer is itself a value, so anyone can cache and serve it and the signature makes an untrusted holder as good as the party."* An untrusted holder is exactly what forces the asker to verify. The wire budget prices the other half alone: `:612` bills `sign a pointer` at *"per publication"* for one signature and `~3.3 KB`, and no row of that table bills a verification. Verification is the cheap half of a signature scheme and the claim is stated over the whole fetch path, so it is wrong as written and the correction is a narrowing rather than a new cost. ⚑ **The claim has already propagated into a roster row.** `docs/arcs/crypto-primitives-arc.md:170` carries `crypto-primitives/K9`'s 2026-09-21 amendment, *"§11 puts the signature on the mutable pointer layer alone, so it never touches the fetch path and a large signature is affordable"*, and sizes a hash-based staircase against the receiver's ~3.3 KB publication budget alone. A per-fetch verification on the asker's side is a second budget that amendment never priced.
- evidence: `.planning/REACH-MODEL.md:522`, `:612`, `:689`, `:693-696`, `docs/arcs/crypto-primitives-arc.md:170`
- checked:  2026-09-23
- owner:    `crypto-primitives/K75`, opened 2026-11-18 by the minor-hole triage; was none. No roster row takes this document's prose. `crypto-primitives/K8` and `K9` at `docs/arcs/crypto-primitives-arc.md:169-170` are the rows that read from the signature row of the primitive table at `.planning/REACH-MODEL.md:515-524`, and `K9` already reasons from the wrong half
- from:     none

### PRB-98 the bank count is restated in six documents and three of them still read twelve

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    doc
- about:    docs/banks/INDEX.md
- claim:    `docs/definitions/working-discipline.md` states the rule a session is held to before naming a gap and gives the count with it, and `CLAUDE.md` routes every session to that statement. The count is also written into `.planning/protocol/placement.md`, `docs/arcs/_TEMPLATE.md`, `docs/arcs/README.md`, and the third section of each arc that copied the template.
- measured: **`docs/banks/INDEX.md` holds thirteen rows**, counted by `grep -c '^| \[\[' docs/banks/INDEX.md` on 2026-09-23, and the thirteenth is `[[banks/unit]]`, whose `INDEX.md` row landed at `ce397ee` on 2026-09-04. Six tracked statements of the count were found and three read `twelve` after that date, so each was already wrong when it was written. Three were corrected on 2026-09-23: `docs/definitions/working-discipline.md:105`, `docs/arcs/_TEMPLATE.md:23` and `docs/arcs/README.md:50`. Three stand. `.planning/protocol/placement.md` is outside the doc tier's write surface. `docs/arcs/coding-turn-arc.md:44` reads *"Measured 2026-09-08. [[banks/INDEX]] holds twelve banks"* and `docs/arcs/errors-as-values-arc.md:54` reads *"[[banks/INDEX]] holds twelve."*; both are a dated §3 measurement inside a live arc, so correcting the number without re-running that section's sweep would leave a measurement carrying a date that belongs to a different sweep. `docs/banks/unit.md:21` reads `listed twelve banks` about the state before its own bank existed and is correct history. The `_TEMPLATE.md` line is why the wrong number propagates: every arc opened from it copies the count as prose instead of reading `INDEX.md`.
- evidence: re-runnable: `grep -c '^| \[\[' docs/banks/INDEX.md` returns 13; `grep -rn 'INDEX]] holds twelve\|twelve banks' docs/ .planning/` lists the survivors. `docs/banks/INDEX.md:25-37`, `docs/definitions/working-discipline.md:105`, `docs/arcs/_TEMPLATE.md:23`, `docs/arcs/README.md:50`, `.planning/protocol/placement.md`, `docs/arcs/coding-turn-arc.md:44`, `docs/arcs/errors-as-values-arc.md:54`, commit `ce397ee`
- checked:  2026-09-23
- owner:    `presentability/D9`, opened 2026-11-18 by the minor-hole triage; was none. The three survivors are one edit each and no roster row takes them. A count copied into six documents is the single-source defect `records/findings.md` FD-28 surveyed, and `docs/banks/INDEX.md` is the one authority every copy should point at rather than restate
- from:     none

### PRB-99 check AM read a timeout as an absent subject, and its QUOTED column was a race

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    source
- about:    tools/ledger-lint/ledger-lint.py:2434, tools/xlat/xlat.sh:447-470
- claim:    `tools/ledger-lint/ledger-lint.py` check AM gates an external source quoted in the doc tier without a pin, by running `tools/xlat/xlat.sh unpinned` under a 180s budget. At `HEAD` its handler at `:2460` read *"raise Vacuous(f"xlat unpinned could not run ({e})")"*, and the runner prints a Vacuous check as *"subject gone, checked nothing"*.
- measured: **Three defects, two repaired in the working tree on 2026-09-28.** (1) Cost. `_is_pinned` at `HEAD` `tools/xlat/xlat.sh:444` spawned a `basename` and a `grep` per `.meta`, 682 of them, per named id. One unpinned id cost 10.9s against 0.06s for one `grep` over every meta, and a full run took 4m32s at `f13a4dd` and 2m42s standalone today against the 180s budget. A run over budget read as Vacuous. `_is_pinned` now greps every meta once per id, the run takes 1.9s, and full `ledger-lint` went from 4m10s to 1m11s. A timeout, a crash, an exit outside 0 and 1, or an exit 1 with no parseable row now returns an `[AM]` finding. (2) A race. The script runs under `set -uo pipefail` at `:28`, and the QUOTED test at `HEAD` `:465` piped into `grep -qE`. A `grep -q` that exits on its first match can SIGPIPE the writer, and pipefail turns the match into a no. Thirty runs of the `FIPS204`, `FIPS205`, `RFC2026` and `draft-ietf-privacypass-rate-limit-tokens-06` rows read YES 23, 26, 11 and 22 times, so AM could pass while an unpinned quote stood. The test now reads a here-string and five runs gave one md5. The new output is byte-identical to the `HEAD` script with only `pipefail` dropped. (3) **Open.** An id is named with its space stripped by `tr -d ' '` at `:459`, and QUOTED looks for that stripped id in the raw line. A scratch line naming RFC 1149 with a space beside a quotation read `no no`, and the same line with the space removed read `no YES`, so the spaced form, which is how prose writes a standard, is never gated. Collapsing the space in the quoted lines flags eight sources on today's tree, and each is a long `records/findings.md` line naming one source and quoting a different pinned one, so the rule's line co-occurrence would fail the gate on eight false positives. The PINNED column has the same gap: SP 800-107 reads unpinned while `.planning/sources/SP800107.meta` pins it.
- evidence: re-runnable: `tools/xlat/xlat.sh unpinned`, `python3 tools/ledger-lint/ledger-lint.py --only AM`. `tools/xlat/xlat.sh:28`, `:447-453`, `:459`, `:470`, `tools/ledger-lint/ledger-lint.py:2458-2479`, `.planning/sources/SP800107.meta:1`, commit `f13a4dd`
- checked:  2026-09-28
- owner:    `baseline-alignment/AL1`. What counts as an attributed quotation, a named source on the line or the pin-citation form `ID:LINE "span"`, is the author's call before (3) can close
- from:     none

### PRB-100 `dg-` is the largest `E154` workaround and no lens row holds it

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    element
- about:    E154, lib/typing/diag.chiral:27-30
- claim:    `docs/elements/catalog.md:485` opens `E154`'s state cell with the defect *"hand-patched three times"*, and `docs/elements/ledger.md:151` opens its cell with *"the defect has bitten THREE times"*. `.planning/archive/handoffs/NAMING-SYSTEM-HANDOFF.md:116` states that `dg-` is untracked work regardless of any ruling and needs a row somewhere.
- measured: **2026-09-29: `dg-` carries thirty defs, and the stale three is annotated in place beside its lead sentence.** The predicate is a `def` form whose name opens `dg-`, on a line with no comment before it: `grep -cE '^[^;]*\(def[a-z]* +\(?dg-' lib/typing/diag.chiral` returns 30, over 30 distinct names. Outside comments those names occur 117 times in the module and 9 times in three importers, `lib/surface/parse.chiral` 7, `lib/typing/kernel-core.chiral` 1 and `lib/lowering/compile-front.chiral` 1. `lib/typing/diag.chiral:27-30` names `E154` as the reason for the prefix. Both tracked cells already carry a correction dated 2026-09-24 after the stale sentence, which counts thirteen instances over sixteen files and names `dg-` at 30. The handoff line at `.planning/handoffs/HANDOFF-2026-09-29.md:136` reads the cells as still saying three, which holds for the lead sentences and misses the correction. The thirteen are the rows of the instance table at `docs/arcs/parts/lowering-and-emit-LE18.md:169-183`, one row per workaround the flat label space forced, and the sixteen are the distinct paths in its `where` column. Six rows carry a collision prefix, `tck-`, `dg-`, `su-`, `ms-`/`dd-`, `opt-` and `l-`. The other seven are two single renames, the `doc.chiral` renames, a dropped import, two rows of gate roots that import around the collision, and a clone pattern. Re-measured by the same predicate, each prefix count reproduces: `tck-` 11 names as 6 defs, 2 types and 3 constructors (`lib/lowering/tal/check.chiral:47-53`), `su-` 10, `ms-`/`dd-` 5, `opt-` 2, `l-find-ctor` 1, and all sixteen paths exist. What stands is two defects. The lead sentences of both cells still count three. The one register row that reaches `dg-` is the author call at `records/author-calls.md:114`, which asks whether the prefix is reverted, and no lens row carries it.
- evidence: re-runnable: the grep above. `lib/typing/diag.chiral:27-30`, `:146`, `docs/elements/catalog.md:485`, `docs/elements/ledger.md:151`, `docs/arcs/parts/lowering-and-emit-LE18.md:169-185`, `.planning/archive/handoffs/NAMING-SYSTEM-HANDOFF.md:17-34`, `:116-117`, `records/author-calls.md:114`
- checked:  2026-09-29
- owner:    `E154`, designed at `docs/arcs/parts/lowering-and-emit-LE18.md`. Whether its build reverts `dg-` is the unreviewed call at `records/author-calls.md:114`. The two lead sentences are a doc edit that no roster row takes
- from:     none

### PRB-101 a closure returned across a def boundary drops its captured linear value to ω

- state:    OPEN for the no-closure half; the closure half FIXED 2026-11-18 by `E260` (`2409f649`, Phase 64 R1, R2, R3)
- author:   unreviewed
- note:     none
- level:    element
- about:    lib/typing/kernel.chiral, the quantity check on a returned closure
- claim:    a `(1 b T)` binder is used exactly once. `prog/prapanca/backend.chiral:40-44` states `backend-close` CONSUMES its handle, and `docs/examples/E39-effect-row.md:157-159` relies on a captured linear value staying linear
- measured: **2026-09-30, reproduced by the orchestrator after `docs/arcs/parts/memory-discipline-M8.md` probe S16.** A def `mk` of type `(=> (1 b Backend) (=> I64 Unit))` returns `(lam (x) (backend-close b))`; a def `twice` of type `(=> (=> I64 Unit) I64)` calls its argument twice; `compile-main` runs `(twice (mk (backend-open "http://h:1")))`. `bin/chirality check` prints OK, so one handle is closed twice. The control, the same closure built inside the body that holds `b` and passed to `twice` there (probe S14), is refused with `load: linear binder usage mismatch`. So QTT scaling holds inside one body and is lost where the closure crosses a return: the returned arrow's type carries no quantity for what it captured
- measured: **narrowed 2026-11-06 by `records/concurrency.md` CN-02.** With the handle bound to a binder the grade holds and `(twice (mk a))` refuses with `field binder usage mismatch`; the escape is a closure over a call result that is never bound, as the probe above's `(backend-open …)` was **2026-11-06, later: the narrowing is falsified.** At `3c373a40`, `bin/chirality check` prints OK at exit 0 on `tools/test/samples/punch/reject_unbound_linear_drop_at_omega.prog`, where `(drop Fd (adopt-fd 5))` takes the fresh `Fd` at an ω type parameter and drops it, on `reject_unbound_linear_used_twice.prog`, where `use2` applies a linear consumer twice to one `(adopt-fd 5)`, and on `reject_partial_app_bound_omega.prog`, where `(cl2 (adopt-fd 5))` is bound at an ω let and applied twice. The first two build no closure at all, and the third is a partial application. The shape is any never-bound call result at an ω seat, including a type variable instantiated at a linear type, which is PRB-127's case.
- evidence: re-runnable: the two probes above, fed to `bin/chirality check`. `prog/prapanca/backend.chiral:44`, `docs/arcs/parts/memory-discipline-M8.md` §2 S14 and S16, `docs/examples/E39-effect-row.md:157-159`
- checked:  2026-09-30
- owner:    `checker-core/CK20`, unminted, homed 2026-09-30 by `records/checker-core.md` CK-05. Every linear handle (`Backend` and the other linear porttypes) can be used twice through a returned closure until it is fixed. ⚑ Corrected 2026-09-30: `memory-discipline/M8` now carries an unrestricted region handle under `M9`'s seal, so neither waits on this row. ⚑ 2026-11-07: RESCOPED by `records/checker-core.md` CK-11; `CK20` keeps the closure half and `checker-core/CK35` takes the no-closure half with PRB-127 ⚑ 2026-11-18: `E260` built the closure half and the partial-application fixture; the no-closure half, a type variable carrying no linearity, stays with `checker-core/CK35`
- from:     none

### PRB-102 the reader accepts bidirectional controls, invisible characters and confusable letters in source

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    element
- about:    lib/surface/sexp.chiral, the byte-directed reader
- claim:    [[goals/readable-surface]] condition 4 asks that one shape carry one meaning at the surface, and [[goals/enforcement]] claims every failure class the principles imply. A source file whose displayed text differs from its parsed text breaks both, and it is the published Trojan Source class (CVE-2021-42574).
- measured: **2026-10-01, four one-line probes through `bin/chirality run`, all over `(import "prelude/prelude")`.** A comment holding U+202E and U+2066 compiles and runs (exit 3). A string literal holding U+202E compiles and runs (exit 7). A def named with a Cyrillic U+0430 in place of a Latin a, `(def vаl (-> I64 I64) (lam (x) x))`, compiles, runs and is called under that name (exit 4), so two definitions can read identically and be distinct. A zero-width space glued to `+` is refused as `unknown name +` followed by the invisible character, so the refusal names a symbol the reader sees as defined.
- evidence: re-runnable: the four programs above, each one def `compile-main` of type `(=> I64 I64)`. `lib/surface/sexp.chiral` holds no check on non-ASCII bytes outside strings (`grep -n 'utf\|ascii' lib/surface/sexp.chiral` returns nothing).
- checked:  2026-10-01
- owner:    `surface-syntax/SY8`, blocked on the typed-text call (`13c83be`).
- from:     none

### PRB-103 a reader error names a position in the resolved blob instead of the file the writer wrote

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    element
- about:    lib/surface/sexp.chiral position reporting, as relayed by bin/chirality
- claim:    `docs/arcs/surface-syntax-arc.md` G2 records the reader as carrying line, column, depth and last-opened form on a failure. A position helps the writer only when it is a position in their file.
- measured: **2026-10-01: a three-line file missing one close paren reports `load: parse: unclosed ( at 591:48 depth=1`, and with one paren too many `unexpected ) at 591:49 depth=0`.** The file has three lines. Line 591 is a line of the blob the resolver builds from the file and its imports, so the writer is pointed at text they never opened.
- evidence: re-runnable: `(import "prelude/prelude")`, `(import "ports/ports")`, `(def compile-main (=> I64 I64) (lam (n) (+ n 1))` through `bin/chirality run`.
- checked:  2026-10-01
- owner:    `surface-syntax/SY10`, the exact offset in the writer's file on every node (`13c83be`).
- from:     none

### PRB-104 the shipping refusals name neither the definition, the place, nor what was expected

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    element
- about:    the refusal text bin/chirality prints for a def-level refusal
- claim:    [[goals/readable-surface]] condition 1: a diagnostic tells the reader what to do. [[arcs/errors-as-values-arc]] principle 2: the refusal is the feedback. `r-mismatch` carries `expected` and `actual` terms (`lib/typing/diag.chiral:127`).
- measured: **2026-10-01, probes through `bin/chirality run`.** `(+ n "five")` prints `load: type mismatch`, with neither type. A two-argument function called with one argument prints the same `type mismatch`. A case over a three-constructor sum missing `blue` prints `non-exhaustive case`, naming neither the function nor `blue`. `(pos -3)` against `(refine I64 (> 0))` prints `cannot prove refinement`. A linear socket left unconsumed and a linear socket closed twice both print `field binder usage mismatch`, so a leak and a double use read the same. `put` without `(import "ports/ports")` prints `unknown name put` with no hint of where it lives. None of the eight carries a line. The one actionable refusal is E171's `effectful application at a pure seat (use => not ->)`.
- evidence: re-runnable: one-line programs of the shapes above. The flattening that removes the structure is at `lib/surface/parse.chiral:580` and `:673` ([[bug-classes]], *A typed refusal is flattened on the shipping path*).
- checked:  2026-10-01
- owner:    `surface-syntax/SY11` for the reader's refusals (`13c83be`); `errors-as-values/EV15` for the flattening. The def-level names, places and missing arms have no row; suggested [[arcs/diagnostics-arc]].
- from:     none

### PRB-105 `do` binds every `<-` linearly and requires every plain step to return Unit, and its refusals name constructs the writer never wrote

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    element
- about:    lib/surface/surface.chiral elab-do
- claim:    `lib/surface/surface.chiral:265` reads *"do: linear (q=1) let-sequencing. (<- x e) binds; a plain step is let-and-destruct"*. Nothing at the surface says so, and `do` reads as general sequencing.
- measured: **2026-10-01.** `(do (<- a (+ 3 4)) (put (i64->str a)) (put "\n") 0)` is refused `let binder usage mismatch`: `a` is bound at quantity 1 and passed to `i64->str`, an ordinary function, so an integer bound by `<-` cannot reach a function call. The same body under `let` runs. `(do (report x) (report y))` with `report` returning `I64` is refused `case scrutinee has a non-data type`, because each plain step is cased on `unit`. The writer wrote no `let` and no `case`, and neither refusal names `do`, `<-` or `a`.
- evidence: re-runnable: the two programs above over `prelude/prelude` and `ports/ports`. `lib/surface/surface.chiral:265-286`.
- checked:  2026-10-01
- owner:    `surface-syntax/SY13`, opened 2026-11-18 by the minor-hole triage; was none. Suggested [[arcs/surface-syntax-arc]]: whether `do` is the linear sequencer by design and wants a non-linear sibling, or a general sequencer.
- from:     none

### PRB-106 a refinement atom with an operator outside four spellings silently means not-equal

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    element
- about:    lib/module/loader.chiral op->symop
- claim:    `(refine I64 (= 0))` reads as a type holding zero. The parser accepts any symbol in an atom's operator slot, and the loader maps every operator other than `>=`, `>`, `<=` and `<` to not-equal, so the type holds every value except zero, and a misspelled operator means not-equal too.
- measured: **2026-10-01.** `(def f (-> (refine I64 (= 0)) I64) (lam (x) x))` checks with the call `(f 5)` and refuses `(f 0)` as `cannot prove refinement`, the reverse of what the type reads as. `op->symop` at `lib/module/loader.chiral:21-25` ends in `(s-ne)` as its fallthrough arm. Found by the form inventory's probes and re-run by hand.
- evidence: re-runnable: the program above over `prelude/prelude`. `lib/module/loader.chiral:21-25`, `lib/surface/parse.chiral:385-410`.
- checked:  2026-10-01
- owner:    `checker-core/CK27` (`114ca90`).
- from:     none

### PRB-107 a `declare` and a later full `def` with a different type both load, and the program crashes where a call was checked against the declared type

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    element
- about:    lib/surface/parse.chiral handle-def4
- claim:    The checker accepts a program whose run segfaults. A `(declare f (-> I64 I64))` lets an earlier definition call `f` at `I64`, and a later four-item `(def f (-> Str Str) ...)` installs its own type without comparing it to the declared one.
- measured: **2026-10-01.** The program `(declare f (-> I64 I64))`, `(def g (=> I64 I64) (lam (n) (f 7)))`, `(def f (-> Str Str) (lam (x) (str-cat x "!")))`, `(def compile-main (=> I64 I64) (lam (n) (g 0)))` over `prelude/prelude` and `ports/ports` passes `bin/chirality check` and exits 139 under `bin/chirality run`. `handle-def4` at `lib/surface/parse.chiral:568-583` loads the four-item form through `load-def` with the type it was given; the two-item completion `handle-finish` at `:589-598` is the path that reads the declared type.
- evidence: re-runnable: the program above. `lib/surface/parse.chiral:568-598`.
- checked:  2026-10-01
- owner:    `checker-core/CK28` (`114ca90`).
- from:     none

### PRB-108 an integer literal past the `I64` range wraps silently, under a comment saying the range was validated

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    element
- about:    lib/surface/sexp.chiral digits->i64
- claim:    `lib/surface/sexp.chiral:128` reads *"is-i64-lit has already validated the range"*. The validator at `:117-124` checks that the bytes are digits with an optional leading `-`, and the fold at `:129-133` multiplies with no bound, so an out-of-range literal becomes a different number.
- measured: **2026-10-01.** A program printing `(i64->str 99999999999999999999999)` prints `200376420520689663`. Nothing refuses the literal.
- evidence: re-runnable: the program above over `prelude/prelude` and `ports/ports`. `lib/surface/sexp.chiral:117-133`.
- checked:  2026-10-01
- owner:    `surface-syntax/SY6` (`13c83be`).
- from:     none

### PRB-109 the reader's nesting guard `MAX-DEPTH` is read by nothing, and a deeply nested file kills the compiler by memory exhaustion

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    element
- about:    lib/surface/sexp.chiral MAX-DEPTH
- claim:    `lib/surface/sexp.chiral:44` defines `(def MAX-DEPTH I64 200)` as the E102 nesting ceiling. No line under `lib/` reads it: `read-form*` at `:217` carries `depth` into its error text and never compares it. A file nested past the ceiling is read, and past some depth between 3,000 and 5,000 the compiler process exhausts memory and the kernel kills it, with no refusal naming the file or the depth.
- measured: **2026-10-01.** `(def compile-main (-> I64 I64) (lam (x) (+ 1 (+ 1 ... 0))))` nested n deep, over `prelude/prelude` and `ports/ports`, under `bin/chirality run`: n = 250, 1,000, 2,000, 3,000 compile and run. n = 5,000 and n = 100,000 end `chirality compile: failed (exit 137)`; `dmesg` records `Out of memory: Killed process (chirality-bin)` at about 3.6 GB anon RSS. Which pass holds the memory is unmeasured.
- evidence: re-runnable: the program above at n = 250 and n = 5,000. `grep -n MAX-DEPTH -r lib` returns `:44` alone.
- checked:  2026-10-01
- owner:    `checker-core/CK3` (`E102`) for the depth check; `surface-syntax/SY7` for the other bounds (`13c83be`).
- from:     none

### PRB-110 `bover` reads four bytes from its `Pix` without checking its length, so an empty `Pix` composites from past its cell

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    element
- about:    E200 nb-bover
- claim:    `lib/prelude/prelude.chiral:116-117` says `Pix` carries one pixel, four bytes, and `:130` declares `(extern bover (-> Bytes Cover Pix Bytes))` with nothing in the type holding the four. `nb-bover` (`lib/lowering/tal/bytes.chiral:777-787`) takes `blen` of the destination and the mask and never of the `Pix`, then passes it to `nb-bover-go`, which reads its bytes.
- measured: **2026-10-01.** `(bget (bover (str->bytes "AAAA") (cover (str->bytes "Z")) (pix (str->bytes ""))) 0)` over `prelude/prelude` and `ports/ports` exits 65 with no fault; the same call with `(pix (str->bytes "BBBB"))` exits 82. The empty `Pix` is accepted and a value is computed from bytes past its cell. Found by the diagnostics revisit `6afb288`, which saw exit 97 on its own inputs, and reproduced by hand.
- evidence: re-runnable: the two programs above. `lib/lowering/tal/bytes.chiral:777-787`; `lib/prelude/prelude.chiral:107-130`. `enforcement/N20`'s census counts 34 externs and predates `bover`, the 35th.
- checked:  2026-10-01
- owner:    `diagnostics/L8` (`6afb288`), which takes the trap at `nb-bover` with four other routines. The census gap is `enforcement/N20`'s.
- from:     none

### PRB-111 `e151_string_stdlib` fails its own case 9 since the rename, and no phase runs it

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    element
- about:    E151 tools/test/samples/e151_string_stdlib.prog
- claim:    Case 9 at `tools/test/samples/e151_string_stdlib.prog:73` expects `(str-lower "MeTiS-42!")` to equal `"chirality-42!"`. The project rename rewrote the lowercase expected value and left the input, so the case asserts a lowercasing that cannot hold; case 10 at `:75` kept `"METIS-42!"`.
- measured: **2026-10-01.** `bin/chirality run tools/test/samples/e151_string_stdlib.prog` exits 9, the index of the first failing case. Phase 9, which owns the E151, E152 and E156 fixtures, is unported, so no suite run executes the file. Found by the text-tools revisit `a87d4e2` and reproduced by hand. The expected value arrived in this form with `58f4f7c`, migrate slice 8.
- evidence: re-runnable: the command above. `tools/test/samples/e151_string_stdlib.prog:70-76`.
- checked:  2026-10-01
- owner:    `text-tools/A1` (`a87d4e2`), whose phase port repairs case 9.
- from:     none

### PRB-112 a module can name another module's definitions without importing it, whenever that module sits earlier in the blob

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    arc
- about:    lib/module/loader.chiral name scope
- claim:    The module key is the root-relative path and an import is how one module reaches another (`MAP.md:54-64`); `LIM-03` reads the port floor as a naming boundary, and `docs/arcs/tool-authority-arc.md` group G1 claims the same. The loader scopes a name by blob order alone: a name is visible to every form after its declaration in the concatenated blob, whatever that form's module imports.
- measured: **2026-10-03.** Module `lk/a` defines `secret-a`; module `lk/b` imports only `prelude/prelude` and calls `secret-a`. A root importing `lk/a` then `lk/b` resolves, compiles and exits 42. The same root importing `lk/b` then `lk/a` is refused `load: unknown name secret-a`. Found by the `enforcement/N47` design run (`d61ee39`), which also measured transitive visibility through an importer, and reproduced by hand with `chirality_blob_file "lib:prog:<scratch>"` and `bin/chirality-bin`.
- evidence: re-runnable: the three files above under any extra search root. `bin/chirality-resolve.sh` `chirality_blob_file`; `lib/module/loader.chiral` scope by blob order.
- checked:  2026-10-03
- owner:    `enforcement/N53`, homed 2026-11-18 by the minor-hole triage as a soundness hole; was none. Suggested [[arcs/enforcement-arc]]: a load-time refusal of a name its module neither defines nor imports, beside `enforcement/N46`'s `(end-module "<key>" <kind>)` marker, which gives the loader each extent's module. ⚑ **Rostered 2026-10-06 as `enforcement/N53`** (`docs/arcs/enforcement-arc.md`, state `open`, `unminted`), under `records/author-calls.md:708`; record `records/enforcement-arc.md` EN-57. ⚑ 2026-11-18: designed, audited and minted `E331` (`fe317814`), ordered after `E315` b–d and `E328`
- from:     none

### PRB-113 a record with a quantity-1 field is not linear, because `linear-ty` is never called and only `porttype` registers a linear data type

- state:    FIXED
- author:   unreviewed
- note:     none
- level:    arc
- about:    lib/surface/data.chiral linear-kind, lib/typing/kernel.chiral is-linear
- claim:    `lib/surface/data.chiral:325-330` says any quantity-1 field, or any field of linear type, makes a data type linear, and `lib/typing/kernel.chiral:323` calls the recursive `linear-ty` the loader's hook that populates `ldatas`. `docs/definitions/status-ledger.md:189` reads `is-linear` off the `latoms` and `ldatas` registries the loader populates. The E206 design rated its sponge state's linearity ENFORCED on that rule (`docs/arcs/parts/crypto-primitives-K4.md`, carrier row 1), and the arc leans on it for keyed state (`docs/arcs/crypto-primitives-arc.md:700`, `K44`).
- measured: **2026-10-03.** `is-linear` at `lib/typing/kernel.chiral:325-330` answers true for a data type only when its name is in `sig-ldatas`. The one site that adds a name is `sig-add-linear-data` on the `porttype` path at `lib/surface/parse.chiral:705-707`. `linear-ty` at `lib/surface/data.chiral:360-383` has no caller outside its own recursion. The E206 SPEC run's probes (`docs/elements/specs/E206-keccak-sponge-SPEC.md` §2, `0911f65`): a record holding a state in a quantity-1 field, squeezed twice by a caller binding it at ω, compiles and prints the same value twice; the double use is refused only when the caller writes its own binder at quantity 1, with the field at 1 or at ω.
- evidence: ⚑ **FIXED 2026-10-10 by E242** (`1783a72`, `44f972b`): `grp-register` in `lib/module/loader.chiral` registers every `data` type with a quantity-1 field before its group's fields are judged, and Phase 45 (`tools/test/linear-record.sh`) asserts the refusal: P1 is this row's `Box` probe, refused `function parameter of a linear type at quantity omega` beside the bare `Cap` (P0), and P7 is the sponge state. Under the pre-E242 binary the nine refuse rows other than P0 compile. `linear-ty` is retired. Before: re-runnable: the P1 and P2 probes as the SPEC's §2 states them. `lib/typing/kernel.chiral:323-330`; `lib/surface/parse.chiral:705-707`; `lib/surface/data.chiral:325-383`.
- checked:  2026-10-10
- owner:    none. Suggested: the language lane, a load-time call of `linear-ty` on every `data` declaration that registers a linear result in `ldatas`. Blocks E206 (`crypto-primitives/K4`) as designed (CP-16 reopened its design). It reaches the precedent at `lib/protocol/grid.chiral:28-30`, measured by the CP-16 run: `(porttype Cap)`, `(extern burn (=> (1 c Cap) Unit))` and `(data Box () (box (1 c Cap)))`, a def taking the `Box` at ω cases it twice and burns the field each time, and it checks with exit 0, while a bare `Cap` at ω is refused at load. That probe is the fix's refusal row. ⚑ **Rostered 2026-10-06 as `checker-core/CK31`** (`docs/arcs/checker-core-arc.md`, state `open`, `unminted`), under `records/author-calls.md:708`; record `records/checker-core.md` CK-09.
- from:     none

### PRB-114 a branch guarded by two comparisons joined with `and` learns neither bound, while the same guards nested as two cases prove

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    source
- about:    docs/definitions/status-ledger.md:208, refinement path-sensitivity
- claim:    `docs/definitions/status-ledger.md:208`, the **Refinement types** row, claims path-sensitivity: a comparison-guarded branch learns the bound it proves, over a constant or a bare in-scope variable.
- measured: **2026-10-03, by the E205 step 1 build (`82f6ce0`).** A loop guarded `(and (<=i 0 ir) (<i ir 24))` is refused `cannot prove refinement` at a call into `(refine I64 (>= 0) (< 24))`; the same two comparisons written as nested `case` forms prove, and an off-by-one guard in the nested form is refused as the negative control. A second finding beside it, outside the row's claim: `(rc-bit (+ j (* 7 ir)))` into a `(< 168)` refinement is refused under guards on both `j` and `ir`, which is why `rc-bit` at `lib/crypto/keccak-p.chiral:60` takes the round and the position as two arguments.
- evidence: `lib/crypto/keccak-p.chiral:60`; the build's report on the E205 SPEC's step 1; re-runnable with any def guarding a refined call by `and` against the nested form.
- checked:  2026-10-03
- owner:    `checker-core/CK38`, homed 2026-11-18 by the minor-hole triage; was none. E205's step 4 round loop carries both guards and nests them until this closes. Per `docs/definitions/working-discipline.md:112`, a requirement this substrate's first permutation discovered.
- from:     none

### PRB-115 the built ChaCha20 reads past a short key into neighbouring memory, and its counter wraps onto the block that keys Poly1305

- state:    FIXED
- author:   ruled 2026-10-06
- note:     Fixed 2026-10-06 under `records/author-calls.md:708` (option (a)), committed in `2e20161` (corrected 2026-10-14 by the `crypto-primitives/K58` revisit). `chacha-block` now refuses a key that is not 32 bytes, a nonce that is not 12 bytes, and a counter outside [0, 2^32). It does so by returning an empty Bytes (`cc-args-ok`, `lib/crypto/chacha.chiral:56-59`; `:150-155`). `cx-blocks` turns one refused block into an empty stream (`:182-189`), so a stream at counter 2^32 − 1 runs over 64 bytes and refuses 65. It no longer wraps onto block 0. `block-init` reads through `cc-u32` (`:43-50`, `:117-122`), so even a direct call reads no byte past a short buffer. In the AEAD, `aead-seal` returns empty and `aead-open` returns `op-bad` when the key or nonce length is wrong or `chacha-xor` refuses (`lib/crypto/poly1305.chiral:217-225`, `:245-259`). Probes are in /root/.claude/hermes/cache/scratch/prb115/ (`before.txt`, `after.txt`). Before the fix: p1 (4-byte key) and p2 (empty nonce) exited 1, two neighbours gave two blocks; p3 exited 1, byte 64 at counter 2^32 − 1 equalled block 0's byte 0; p4 exited 3, the seal ran with a 4-byte key and with a 4-byte nonce. After the fix: p1 to p4 exit 0, every case refused, and 64 B at 2^32 − 1 still runs. p5 exits 0: `block-init` direct with a 4-byte key gives the same state across neighbours, equal to the zero-padded key. `tools/test/crypto.sh` gives 8 ok, 0 FAIL (RFC 8439 §2.3.2, §2.4.2, §2.5.2, §2.8.2). The typed entries (K57 Shape A) are not built: the refusal is a run-time empty value, not a type. `chacha-block` keeps the `(band ctr M32)` mask at `:121`, now unreachable from the entries.
- level:    source
- about:    lib/crypto/chacha.chiral:4-6, :93-98, :97; lib/lowering/tal/bytes.chiral:225-236
- claim:    `lib/crypto/chacha.chiral:4-6` states that a short buffer reads as zeros, and RFC 8439 keys each block by a counter that never repeats under one key and nonce.
- measured: **2026-10-04, by the `crypto-primitives/K57` design's probes.** A 4-byte key gives two different blocks depending on the bytes allocated beside it, on three runs; the same neighbour twice and a 32-byte key each give identical blocks. `block-init` reads key and nonce through `unpack-u32` to `nb-unpack32`, which has no bound check (`bytes.chiral:225-236`), so the header's zero claim is false for both. A 0-byte nonce therefore depends on memory past it. Separately, `block-init` masks the counter to 32 bits (`:97`), so at counter 2^32−1 the stream's second block equals block 0, which is Poly1305's one-time key block in the built AEAD (`lib/crypto/poly1305.chiral:210`).
- evidence: `docs/arcs/parts/crypto-primitives-K57.md` §2 probes P1, P3, P4, p12-p14; re-runnable from /root/.claude/hermes/cache/scratch/k57probe/.
- checked:  2026-10-04
- owner:    `crypto-primitives/K57` (the typed entry and the stream's counter refusal); `K58` states P_MAX as the AEAD's case.
- from:     none

### PRB-116 `bslice` with a negative start reads before its buffer instead of trapping

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    source
- about:    lib/lowering/tal/bytes.chiral `nb-bslice`; records/author-calls.md:97
- claim:    `records/author-calls.md:97` rules that an out-of-range slice request traps.
- measured: **2026-10-04, by the `crypto-primitives/K58` design and its DESIGN audit.** `bslice s -1 15` on a 15-byte buffer returns 16 bytes starting one byte before the buffer (probe `sl.prog`, exit 117). The built `aead-open` keeps its `< 16` guard (`lib/crypto/poly1305.chiral:236`), so the AEAD never reaches this slice; with the guard dropped (mutant m10) the open still returns `op-bad`, so no AEAD row convicts it until the trap is built. `docs/arcs/parts/diagnostics-L5.md:99` measured the same case on `str-sub` at start −2. Same class as PRB-115 and PRB-47, at the prelude level.
- evidence: `docs/arcs/parts/crypto-primitives-K58.md` §2, Q4; /root/.claude/hermes/cache/scratch/k58probe/sl.prog, m10.prog.
- checked:  2026-10-04
- owner:    `diagnostics/L5` (`E176`, SPEC in progress), `diagnostics/L8` for the other caller-indexed routines, homed 2026-11-18 by the minor-hole triage as a soundness hole; was none. ⚑ 2026-10-14, from the `crypto-primitives/K58` revisit: the likely home is the trap `records/author-calls.md:97` rules (`diagnostics/L5`, E176), whose design covers an index below zero (`docs/arcs/parts/diagnostics-L5.md:602`); K58's m14, a 32-byte slice of an empty block, is the past-the-end case of the same trap.
- from:     none

### PRB-117 E220's per-byte loops allocate on every byte, against requirement 5's no allocation in an inner loop

- state:    OPEN
- author:   unreviewed
- note:     Surfaced 2026-10-14 by the `crypto-primitives/K69` revisit (CP-47), outside its trigger.
- level:    source
- about:    lib/crypto/shamir.chiral `sh-bytes`, `sh-ys`; E220
- claim:    `docs/arcs/crypto-primitives-arc.md:139-140`, requirement 5's observable, rules out an allocation in an inner loop of a crypto module.
- measured: **2026-10-14, read in the tree.** `sh-bytes` runs `bcat acc (pm-b1 ...)` once per byte position (`lib/crypto/shamir.chiral:172-177`), and `sh-ys` does the same in split (`:66-71`), so each byte of a join or a split allocates. Measured 2026-10-14 by the E220 SPEC revisit (CP-49), t = 3, n = 3, three runs each, identical: `sh-join` allocates exactly L²/2 + 44L + 208 B and `sh-split` 3L²/2 + 132L + 240 B at L bytes of secret, quadratic; the per-byte arithmetic alone allocates 0 B, so the whole cost is the output assembly. `records/author-calls.md:715`, narrowed, holds Shamir to a zero per added block under both its survivors.
- evidence: `lib/crypto/shamir.chiral:66-71`, `:172-177`; `docs/arcs/crypto-primitives-arc.md:139-140`; `records/author-calls.md:715`
- checked:  2026-10-14
- owner:    E220, SPEC step 7 (the output cells written in place), which waits on memory-discipline/M8 and its blocking M9. Step 6 pins Z2 now with target 0 (E220 SPEC §4); revisited 2026-10-14, CP-49.
- from:     none

### PRB-118 a judge capturing a child's stdout grows its resident memory far past the output's size, and the fourth child fails to fork

- state:    OPEN
- author:   unreviewed
- note:     Measured 2026-10-14 by E248 step 1's build (`7c3b9a76`).
- level:    source
- about:    lib/lowering/tal/sys.chiral `nb-rb-stream` (`:1756-1781`, one `bcat` per read at `:1780`), reached from lib/runtime/proc.chiral `raw-proc-spawn` (`:193`) through `nb-run-cmd`; lib/evidence/gate-judge `gj-run`
- claim:    A native judge runs each child through `gj-run` and reads its stdout as an observation (`.planning/DISPATCH-QUEUE.md`, the 2026-10-07 native-form block).
- measured: **2026-10-14.** The E248 judge's RSS read 49,296 KB after loading its pins, 1,224,348 KB after one probe run whose stdout is 3.1 MB, and 3,552,964 KB after the base run and two mutant runs; the fourth child then failed to fork with `se-nomem`. Growth is far beyond linear in the captured bytes; the capture sits in the runtime extern `raw-proc-spawn`, whose source was not read, so the cause is unconfirmed. Worked around by writing the large output to a file through `gj-write-path`.
- evidence: `tools/test/pin.sh`; `prog/gate-pin.chiral`; `tools/test/samples/e248_text_probe.chiral`; `lib/runtime/proc.chiral:193`
- checked:  2026-10-14
- owner:    `enforcement/N80`, opened 2026-11-18 by the minor-hole triage; was none. E248 step 3's H1 to H3 and the KATSHAKE256 cost run print large outputs and will meet it; `enforcement/E241`'s spawn path (the bounded run) is the likely home. ⚑ *2026-10-14: E205's checks 4 and 6 (about 680 KB each) and E244's row 9 meet it too; both SPECs route large records through `gj-write-path` to a file, E248's form, and `crypto-primitives/K72`'s design carries the route. The defect stays owned by none until the enforcement lane takes it (cross-lane ask).*
- from:     none

### PRB-119 a `"\r"` string literal matches no carriage return

- state:    OPEN
- author:   unreviewed
- note:     Measured 2026-10-14 by E248 step 1's build.
- level:    source
- about:    lib/surface (the string-literal reader)
- claim:    A string literal's backslash escapes denote control characters as in the surface's other escapes.
- measured: **2026-10-14.** On `KATSHA256S`, whose 267 lines all end in CR, comparing a line's last character with `"\r"` matched none, in the probe and in the judge; T2 first passed vacuously. Comparing the byte with 13 matches. The literal appears not to be read as an escape.
- evidence: `tools/test/samples/e248_text_probe.chiral`; `prog/gate-pin.chiral` (T2)
- checked:  2026-10-14
- owner:    `surface-syntax/SY6`, homed 2026-11-18 by the minor-hole triage; was none; the surface reader's row on string escapes.
- from:     none

### PRB-120 a top-level def built by an expression is evaluated at each reference

- state:    OPEN
- author:   unreviewed
- note:     Measured 2026-10-14 by `crypto-primitives/K67`'s design and its audit.
- level:    lowering
- about:    top-level defs whose body is an expression (a `Bytes` built by `bcat`)
- claim:    A top-level def names one value, computed once.
- measured: **2026-10-14.** 10^6 references to a top-level `Bytes` built with two `bcat`s took 0.065-0.069 s, against 0.003-0.004 s with the same bytes passed as an argument; a top-level `str->bytes` literal took 0.004-0.007 s. The cost follows how the def is built, about 60 ns a reference at audit and about 1 µs in the design's probe, which fits evaluation at each reference. The lowering was not read.
- evidence: `docs/arcs/parts/crypto-primitives-K67.md` §7
- checked:  2026-10-14
- owner:    `lowering-and-emit/LE29`, homed 2026-11-18 by the minor-hole triage; was none; `emitted-speed` is the likely home.
- from:     none

### PRB-121 two crypto modules both declare a data type `St`, so no program can hold both

- state:    OPEN
- author:   unreviewed
- note:     Found 2026-10-14 by `crypto-primitives/K73`'s design.
- level:    source
- about:    `lib/crypto/chacha.chiral:66` `St`; E205's specced `St` (`docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:165-167`)
- claim:    Each crypto module's types are its own, so a stack may import any set of them.
- measured: **2026-10-14.** `chacha.chiral:66` declares `St`, and E205's SPEC declares the Keccak state `St` for `lib/crypto/keccak-p.chiral`. A second declaration of a data type is refused at load (`lib/module/loader.chiral:586`, data type redeclared), so a program importing both, as a stack carrying Keyak and ChaCha20-Poly1305 (`K58`) would, fails to load once E205 step 2 lands. **2026-10-15, `crypto-primitives/K73`'s DESIGN audit:** the constructor collides as well; a constructor `st` of another type beside `crypto/chacha` is refused `load: st checked against a different data type`, and `prog/demo/tomodachi.chiral:47` and `lib/lowering/upper/lower.chiral:124` each declare `St` with constructor `st`. K73 (E251) is the first module outside E205 to build and case `St`, so a rename lands before its SPEC.
- evidence: `lib/crypto/chacha.chiral:66`; `lib/module/loader.chiral:586`; `docs/arcs/parts/crypto-primitives-K73.md`
- checked:  2026-10-14
- owner:    E205's step 2 (`docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:165-174`): ⚑ 2026-10-15, CP-62, the state is specced `KeccakSt`, constructor `keccak-st`; the row closes when step 2 builds as specced. Docs spelling E205's state `St` move by revisit or doc audit (CP-62's owed list). The general question stays at `records/author-calls.md:740` (c). ⚑ *2026-10-15, CP-70: ChaCha's half is owned by `crypto-primitives/K57`'s retype, `St` renamed `ChaSt`, constructor `cha-st`; `prog/demo/tomodachi.chiral:47` and `lib/lowering/upper/lower.chiral:124` still declare `St`/`st`, harmless while no program imports either beside a crypto module.*
- from:     none

### PRB-122 E17's `dead` would drop an unread prim that can end the process

- state:    OPEN
- author:   unreviewed
- note:     Found 2026-10-15 by `crypto-primitives/K74`'s design (probes P1, P2).
- level:    lowering
- about:    `lib/lowering/upper/optimize.chiral:166-174` (`dead`, `droppable?` at `:170`)
- claim:    An optimization pass keeps every observable of the program it rewrites.
- measured: **2026-10-15.** `dead` drops every unread `i-prim` (`optimize.chiral:166-174`), including those that can end the process: `bslice` past the arena ceiling (exit 1) and `bget` at an index of 2^40 (SIGSEGV) today, and `range-guard` (`K74`) and `E250`'s loads once built. The shipping path runs `fold` alone (`lib/lowering/compile-back.chiral:243-247`) and excludes `dead` by measurement (`:222-230`; ledger E17, EN-24), so nothing drops them now: an unread `bget` at 2^40 still exits 139 and an unread `bslice` to 2^40 still exits 1 on the tracked binary. Wiring `dead` as written would change an unread call's observable.
- evidence: `docs/arcs/parts/crypto-primitives-K74.md` §2, probes P1, P2; `lib/lowering/upper/optimize.chiral:82-84`, `:166-174`; `lib/lowering/compile-back.chiral:222-230`, `:243-247`
- checked:  2026-10-15
- owner:    `E17` / EN-24, whose repair keeps any prim that can end through the bounds class's routine. ⚑ *2026-11-07: `emitted-speed/X14`'s design finds the same drop for `pool-read`'s bounds exit once `X3` removes its result cell, and for any crossing whose result is ignored (`docs/arcs/parts/emitted-speed-X14.md:228-237`).* ⚑ *2026-10-15, CP-63: E250's decision 8 now agrees; the repair's `droppable?` keeps every unread `i-prim` that can end (`bget`, `bslice`, `range-guard`, the eight `load-le`/`load-be` names at 32 and 64), dropping one only where its offset is proven in range, with unread rows in its own gate. E252's and E250's G7 unread rows and M-DCE convict a `dead` wired as written.*
- from:     none

### PRB-123 a program can redeclare a compiler-known extern at a false type, and it compiles and crashes

- state:    OPEN
- author:   unreviewed
- level:    element
- about:    `(extern bget (-> I64 I64 I64))` in a root with no prelude import
- claim:    A primitive's type is fixed by the tree, so a program cannot obtain a primitive at a type the primitive does not have.
- measured: Found 2026-10-31 by the `revisit` of `memory-discipline/M8` (MD-05), reproduced by the orchestrator on the promoted compiler the same day. **2026-10-31.** A root reading `(extern bget (-> I64 I64 I64))` and `(def compile-main (lam (arg) (bget 7 0)))` with no import compiles, and the binary exits 139, SIGSEGV. The compiler sha256 is `6bdc4d38…`. So a primitive's name gives it a lowering whatever type the declaration states, and an integer reaches a load as a pointer. `M8`'s design fixes the types of its own names (`docs/arcs/parts/memory-discipline-M8.md` §7), and that does not reach this general case. Whether a second extern type check exists at another path was not measured. ⚑ **2026-11-07, MD-09 (`memory-discipline-M2.md` §8.1):** reproduced on `24701a3f…` with no scope involved (Q1), a false `backend-open`/`be-base` pair (Q2), `be-peek` at its canonical text over a program's own `BePeekR` printing an address (Q3), so comparing the extern's type alone is not enough, and a crossing at the wrong arity compiling (Q4). The only other check is `erase-prim`'s operand count.
- evidence: `docs/arcs/parts/memory-discipline-M8.md` §7; `records/memory-discipline.md` MD-05; `lib/lowering/tal/erase.chiral:157-172` routes a primitive by name
- checked:  2026-10-31
- owner:    `enforcement/N70`, opened 2026-11-07 from MD-09
- from:     none

### PRB-124 a closure reached through a polymorphic codomain runs the wrong function, with no refusal

- state:    FIXED
- author:   unreviewed
- level:    element
- about:    `lib/lowering/upper/closconv.chiral:366-377`
- claim:    A compiled program calls the function its source applies, or the compiler refuses it.
- measured: Found 2026-10-31 by the `reconcile` of `records/author-calls.md:746`, reproduced by the orchestrator on the promoted compiler the same day. No row, effect or crossing is involved, so dropping the crossing bit from the family key does not reach it. **2026-10-31**, compiler sha256 `6bdc4d38…`. With `inc` adding 1 and `other` tripling, `(def app (-> (0 B (type 0)) (-> I64 B) I64 B) (lam (B f x) (f x)))` and `(def via-var (-> (-> I64 I64) I64) (lam (f) (app I64 f 41)))`, the root `(+ (via-var inc) (app I64 other 1))` compiles and exits 126 where 45 is right: `via-var inc` runs `other`. A closure with a ground-codomain tag reaches a variable-codomain family and keeps its old tag. No tracked root reaches a visible flow, by the adversarial check of 2026-10-31 (`docs/decisions/decision-closure-family-key.md` §5). A curried closure through `(-> I64 B)` at `B := (-> I64 I64)` gives 21 where 66 is right and stays wrong under every option measured there, and hidden in a `List` it has no measured repair. ⚑ **Fixed 2026-11-06 by `E256` (closure dispatch, `enforcement/N63`), built at `3a2d7a16` and promoted.** A tag now names one function program-wide, so the ground codomain's closure runs right through the polymorphic family: Phase 57's R1 reads 45 where this row measured 126, with the field route (R2) and the `List` route (R3) beside it.
- evidence: `docs/decisions/decision-closure-family-key.md:129-135`
- checked:  2026-11-07, every route reads true on `24701a3f…` (MD-09)
- owner:    `E256` (`enforcement/N63`), built
- from:     none

### PRB-125 the mutant judge in `gate-pin` misses an empty mutant source

- state:    OPEN
- author:   unreviewed
- level:    element
- about:    `prog/gate-pin.chiral:429-430`
- claim:    A mutant whose edit changed nothing, including one that produced an empty source, is refused as unbuilt.
- measured: Found 2026-10-31 by the SPEC audit of `E255`, read and confirmed by the orchestrator. `E255`'s own judge closes the hole for itself and this one stays. **2026-10-31.** The guard is `(or (=i (blen base) 0) (bytes=? base mut))`. It tests the base's length and never the mutant's, and its message says "the mutant source is empty". A refused edit leaving `mut` empty against a non-empty base passes this guard. How many phases can reach the case was not measured.
- evidence: `prog/gate-pin.chiral:429-430`; `docs/elements/specs/E255-zero-contract-pinned-SPEC.md`
- checked:  2026-10-31
- owner:    `E208`, the judge floor
- from:     none

### PRB-126 a killed mutant judge leaves a cgroup behind, and a later process with its pid fails a phase for a host reason

- state:    FIXED
- author:   unreviewed
- level:    element
- about:    `lib/lowering/tal/sys.chiral:1982`; `E241` (`docs/elements/ledger.md:494`)
- claim:    A run's cgroup is removed on every path, and a phase reads red only for a fault in what it tests.
- measured: Found 2026-10-31 by a diagnosis dispatched after two full suite runs read reds that passed alone. Read against the live directories by the orchestrator, whose own `rmdir` on the five then present failed with `Device or resource busy`. **2026-10-31.** Phase 41's M-T row kills the mutant judge at its outer 3000 ms `cgroup.kill` while its unbounded F6 run is live, so nothing removes the inner directory, the outer `rmdir` is EBUSY, and its result is discarded. Each stale directory holds one child with `populated 0`. Phase 41 alone reproduced one pair, and 42 to 46 left none. `pid_max` is 12288 at about 206 forks a second, so pids wrap in about 60 s and a later spawn takes errno 17, EEXIST, on `chirality-run-<pid>`. With a stale name forced at each spawn's pid, `peel-index` ML and `shamir` T0's 22 reds reproduce identically, and `linear-record`'s extra `A3` reproduces its exact red set. Only `peel-index` printed its reason in the real run, so the other two instances are inferred. Six directories stood at the end of the run that read green, so the green is partly luck. **2026-11-06:** `E256`'s Phase 57 judge read a mutant red set wider than its pin with `compile not run: no cgroup of its own: /sys/fs/cgroup/chirality-run-3077, errno 17`, and passed alone. 11 stale names stood that day; at about 900 spawns a run, the phase can be expected to hit one in about half its runs.
- evidence: `/sys/fs/cgroup/chirality-run-*`; GAP-33 in `records/lenses/gaps.md`; the repair's shape, not yet designed: remove the subtree depth first on every path and check `rmdir`, which needs `getdents64` and is not in the manifest; on EEXIST take a bounded next name; make `se-nocgroup` a third verdict, not run for a host reason, that is never ok, never green and voids a mutant's red-set comparison
- checked:  2026-10-31
- owner:    `enforcement/N68`, opened 2026-11-06. `E241`'s SPEC holds only "crashed runner" and its R8 checks one level ⚑ *2026-11-08: FIXED by `E257`, gated by Phase 59 (`tools/test/run-cgroup.sh`), 35/0, measured on `2ff41167`: the surviving runner removes a killed nested runner's subtree leaf first (C1, `nr_descendants 0`), a run named by its pidfd inode meets none of 64 planted `chirality-run-<n>` past the last pid (C2), and a host refusal stops a judge with exit 99 and the reserved line, which the suite reads as NOT RUN and the mutant matrix as VOID (C6 to C12). NOT RUN is never green.*
- from:     none

### PRB-127 a fresh linear value passed at an unrestricted type parameter is used twice, and it checks

- state:    OPEN
- author:   unreviewed
- level:    element
- about:    the kernel's quantity check at an unrestricted `A` binder; `lib/typing/kernel.chiral`
- claim:    A value of a linear type is consumed exactly once.
- measured: **2026-10-31**, compiler sha256 `6bdc4d38…`, found by the DESIGN audit of `memory-discipline/M3` as its probe L11 and reproduced by the orchestrator. With `(data Sp () (sp (1 st I64)))`, `un` taking `(1 y Sp)`, and `(def twice (-> (0 A (type 0)) (-> (1 y A) I64) A I64) (lam (A f x) (+ (f x) (f x))))`, the root `(twice Sp un (sp 21))` compiles and runs to exit 42. The audit also reads `(twice Backend backend-close (backend-open "http://h:1"))` as checking, which closes one handle twice. A variable bound at 1 and passed at the same parameter is refused, so the hole is a fresh value at an instantiated binder. Which binders and how many tracked roots reach it was not measured. `docs/arcs/parts/checker-core-CK31.md:264-269` argues per-name registration suffices from a field's case, and this is not a field.
- evidence: `docs/arcs/parts/memory-discipline-M3.md:122`, `:132`, `:287`, `:315`
- checked:  2026-10-31
- owner:    `checker-core/CK35` (blocked on `records/author-calls.md:756`), homed 2026-11-18 by the minor-hole triage as a soundness hole; was none. [[arcs/checker-core-arc]] is the candidate, beside `CK20` and `CK31`. ⚑ 2026-11-07: `checker-core/CK35`, opened by the revisit at `records/checker-core.md` CK-11
- from:     none

### PRB-128 `pack.py --spec --start` cannot re-spec an element whose old example still exists, so the stage's writes are done by hand

- state:    OPEN
- author:   unreviewed
- level:    tool
- about:    `tools/pack/pack.py:260-282`, the example-wins source choice, and `:293-306`, the SPEC filename taken from the first `E<n>-*-SPEC.md` found
- claim:    The scaffolder starts every pipeline stage it is given, from the artifact that stage is meant to read.
- measured: **2026-11-06**, at `b8053669`. `E39` was re-minted from the design `docs/arcs/parts/enforcement-N25.md`, and its old SPEC was DEAD, built for the evicted Python oracle. `pack.py E39 --spec --start` bundled the retired example `docs/examples/E39-effect-row.md` as the stage's input, left the dead SPEC in place, left the INDEX row in place, and did not move the roster cell. The `design-to-spec` run overwrote the dead SPEC in place and moved the cell with pack's own `set_roster_state`. A second SPEC file would make every later stage bundle the dead one. The run reports 15 other DEAD SPECs with an example beside them, uncounted here. The SPEC audit then ran `pack.py E39 --mark audited`: it set the SPEC to `audited` and exited 1 at `docs/examples/INDEX.md:83`, which reads `audited` from the old example where the flip expects `specced` (`tools/pack/pack.py:825`). The row's state already matches the end state, so it was left as it stands.
- evidence: `docs/elements/specs/E39-effect-row-SPEC.md` at `b8053669`; the dead text at `f8018eef`
- checked:  2026-11-06
- owner:    `enforcement/N81`, opened 2026-11-18 by the minor-hole triage; was none. The pipeline tooling, beside `tools/pack/pack.py`'s mint mode
- from:     `E39`'s `design-to-spec` run

### PRB-129 a synthesized dispatcher case with no matching arm runs on with a wrong value, where it should trap or refuse

- state:    OPEN
- author:   unreviewed
- level:    element
- about:    the lowering of a non-exhaustive `case` over a synthesized sum, `$clo`'s dispatchers; `lib/lowering/upper/closconv.chiral`
- claim:    A compiled program computes what its checked source means, or stops.
- measured: **2026-11-06**, at `32a0d187`, found by `E256`'s step 4 under its mutant M10, which drops a dispatcher arm. With the arm gone, R8, R9, R12, R13 and R23 each run to another value (43, 14, 150, 8, 96) and do not trap, and R28's fixture, refused by the base, runs to 11. Source cases are exhaustive by the kernel's check, so only a synthesized case can lack an arm, and today only a compiler fault makes one. The fall-through is that fault's silent face.
- evidence: `prog/gate-closure-dispatch.chiral` M10's pinned red set; scratch at `/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/e256-impl/step4/`
- checked:  2026-11-06
- owner:    `enforcement/N82`, opened 2026-11-18 by the minor-hole triage; was none. [[arcs/enforcement-arc]] requirement 7 is the candidate, beside `E256`
- from:     `E256` step 4

### PRB-130 a wildcard arm over a linear sum drops the fields of the constructors it covers, and it checks

- state:    FIXED
- author:   unreviewed
- note:     none
- level:    element
- about:    `case-with-default`, `lib/typing/kernel.chiral:1527-1535` at `3c373a40` (`:1476` at `b2386127`), called from `:1521`
- claim:    A value of a linear type is consumed exactly once, and a case discharges a linear scrutinee only by binding every linear field of the constructor that matched.
- measured: **2026-11-06**, found by the rule probes at `b2386127` as C-F1 and re-run at `3c373a40` under the compiler promoted at `5fb30345` (`bin/chirality-bin`, sha256 `ee5f9269…`). `reject_wildcard_arm_drops_linear.prog` binds `(1 r (socketpair unit))` and cases it as `((sp-err m) 1) (_ 0)`. `bin/chirality check` prints OK at exit 0, and the two `Sock`s that `sp-ok` carries are dropped unclosed. `reject_wildcard_arm_drops_pool.prog`, `(case (pool-create 4096) (_ 0))`, prints OK at exit 0. `case-with-default` infers or checks the default body and joins its usage (`kernel.chiral:1527-1535`). The fields of the constructors the default covers are never bound, so nothing counts them. A named pattern that leaves a field unused is refused with `field binder usage mismatch`, so the hole is the default arm alone.
- evidence: `E269` (2026-11-18): `tools/test/samples/e269_reject_wildcard_arm_drops_linear.prog`, `tools/test/samples/e269_reject_wildcard_arm_drops_pool.prog`, both refused by Phase 12 and by Phase 67 rows R1, R2; `dflt-walk` and `dflt-audit` after `check-binders` in `lib/typing/kernel.chiral`, called from `finish-case`'s default arm ⚑ *was the two `punch/` paths and `kernel.chiral:1521`, `:1527-1535`*
- checked:  2026-11-06
- owner:    `checker-core/CK32`
- from:     none

### PRB-131 a user def named `heapptr` compiles, and the program prints nothing and exits 1

- state:    FIXED
- author:   unreviewed
- note:     none
- level:    element
- about:    the duplicate-label gate `first-dup-go`, `lib/lowering/compile-emit.chiral:177-184`, against the heap cell label read at `:369` and by `lib/lowering/x64/mach.chiral:487`, `:503`
- claim:    A compiled program computes what its checked source means, or stops. A def whose name collides with a runtime label is refused, as `nb-i64s` and `nb-sys-exit-group` are.
- measured: **2026-11-06**, found by the rule probes as E-F5 and re-run at `3c373a40`. `runs_def_named_heapptr.prog` defines `(def heapptr (-> I64 I64) …)` and puts `alloc 42`. `bin/chirality run` prints nothing and exits 1. `control_def_renamed_heapptr.prog` is the same program with the def renamed `hp-ctl`, and it prints `alloc 42` and exits 20. `first-dup-go` compares object fns against linked `TIFn` names only (`compile-emit.chiral:177-184`). `heapptr` is an assembler data cell: `compile-emit.chiral:399` looks it up and `x64/mach.chiral:487` and `:503` load and store through it. The probes infer that the allocator's cell resolves to the def's code label and did not trace it. They also found `heapbase`, `heapend` and `heapreserve` behave normally as def names, which was not re-run here.
- evidence: fixed 2026-11-08 by `E272`, which refuses the fixture at `chirality check` with `duplicate label (the emitter defines this label for itself): heapptr`: `tools/test/samples/e272_reject_def_named_heapptr.prog` (Phase 12 reject group, Phase 70 R1), `tools/test/samples/e272/c1_hp_ctl.prog` (Phase 70 C1), `tools/test/duplicate-label.sh`, `prog/gate-duplicate-label.chiral`; `lib/lowering/compile-emit.chiral:177-184`, `:400`; `lib/lowering/x64/mach.chiral:487`, `:503`
- checked:  2026-11-06
- owner:    `lowering-and-emit/LE36`
- from:     none

### PRB-132 the entry's refined parameter is trusted, so `compile-main` runs with a value its type excludes

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    element
- about:    the program boundary: the value `bin/chirality run` passes to `compile-main` against its declared refinement
- claim:    A value of a refinement type satisfies its refinement.
- measured: **2026-11-06**, found by the rule probes as E-F7 and re-run at `3c373a40`. A `compile-main` typed `(=> (refine I64 (> 100)) I64)` that prints its argument and returns 9 checks clean. `bin/chirality run` prints `entry got 0` and exits 9. The program is `tools/test/samples/punch/runs_entry_refinement_trusted.prog`. No check stood between the runtime's 0 and a body that assumes `(> 100)`. The neighbouring trust boundary, an extern declared with a refined result (E-F8), is not measured here. ⚑ *2026-11-18, `E270` built (2,122,104 B, `6b355a06`): the entry's declared type is judged against the stub's contract after `front-load`, and this program is refused at check, exit 1, `load: entry type takes I64 or Unit and returns I64: compile-main`. So are design P5 `(=> Str I64)`, which segfaulted at exit 139 on `e6a7a6cb`, P7 `(=> (1 h Fd) I64)`, which closed the stub's 0 as an `Fd`, and SPEC §2's R5 `(=> I64 Str)`, which exited with a pointer's low byte, 87. For the owner's run to close through the lens tool.*
- evidence: `tools/test/samples/e270_reject_entry_refinement_trusted.prog`, refused by Phase 12 on its `; want:` line and by Phase 68 row R1 (`tools/test/entry-type.sh`, `prog/gate-entry-type.chiral`) ⚑ *moved from `punch/` under its `runs_` name on 2026-11-18*
- checked:  2026-11-06
- owner:    `checker-core/CK33`
- from:     none

### PRB-133 an uninhabitable refinement is accepted as a type, and a binder of it entails every refinement

- state:    FIXED
- author:   unreviewed
- note:     none
- level:    element
- about:    `lib/typing/refine.chiral:62-72` (`is-empty`), `:92-102` (`entails`)
- claim:    PRB-17's claim reads "a refinement that cannot be inhabited is refused." (`records/lenses/problems.md:235`), and its measurement covers only the bound that wraps at the I64 maximum.
- measured: **2026-11-06**, found by the rule probes as E-F9 and re-run at `3c373a40`. A `compile-main` typed `(=> (refine I64 (>= 0) (<= 0) (<> 0)) I64)` passes its argument to `p : (=> (refine I64 (> 0)) I64)`. It checks clean, and `bin/chirality run` prints `p got 0` and exits 7. The constraint is lo 0, hi 0 with a hole at 0, which `is-empty` reports empty (`refine.chiral:62-72`). `is-empty`'s one reader is `entails` (`:97`), where an empty left side entails anything, so the empty binder proves `(> 0)`. Nothing refuses the empty type where it is written. `tools/test/samples/punch/reject_uninhabitable_refinement.prog` gives the empty type to a def `q` that passes its argument to `p`, and checks OK at exit 0. The entry form above is the rule probes' `r20_empty_entry.chiral`.
- evidence: `E271` (2026-11-18): `tools/test/samples/e271_reject_uninhabitable_refinement.prog`, refused by Phase 12 on its `; want:` line and by Phase 69 row R1 (`tools/test/refine-empty.sh`, `prog/gate-refine-empty.chiral`), beside R2 to R4 and the admitted A1 and A2; `check-refine`'s success arm in `lib/typing/kernel.chiral` refuses an `is-empty` fold as `jg-refine-empty`; the entry form re-written at `/tmp/claude-0/-workspace-chirality/294b32ac-ed81-436c-ae2b-3410918ebd27/scratchpad/w271/probes/entry.chiral`, refused at exit 1 with `load: refinement holds no value`; `lib/typing/refine.chiral:62-72`, `:97`; PRB-17 ⚑ *was `tools/test/samples/punch/reject_uninhabitable_refinement.prog` and the entry probe `scratchpad/emit/p/r20_empty_entry.chiral`, gone by 2026-11-18*
- checked:  2026-11-06
- owner:    `checker-core/CK34`
- from:     none

### PRB-134 strict positivity passes a field type written under `the`, a second miss beside PRB-16

- state:    FIXED
- author:   unreviewed
- note:     none
- level:    source
- about:    lib/surface/data.chiral:293-295, the walk's named `t-ann` arm (⚑ `b6a0dae0`'s `:283`, the `_` arm it replaced)
- claim:    Strict positivity is enforced, the claim PRB-16 measures against (`records/lenses/problems.md:221`).
- measured: **2026-11-06**, found by the rule probes as E-F10 and E-F11 and re-run at `3c373a40`. `(data Bad () (mk (f (the (type 0) (-> Bad I64)))))` checks clean at exit 0. `(data W ((A (type 0))) (w (f (the (type 0) (-> A I64)))))` with `(data Bad () (mk (x (W Bad))))` checks clean at exit 0, and the probes found the same `W` written without `the` refused. The walk's last arm `(_ (pos-ok))` at `data.chiral:283` takes `t-ann` along with the inert leaves, so the arrow under `the` is never walked. `mentions?` does look inside `t-ann` (`:217`), and the walk calls it only from the arms above `:283`. The probes found the first type fails at lowering once a program builds a self-application from it (`con: unknown data`), which was not re-run here. The two programs were `tools/test/samples/punch/reject_positivity_the_annotation.prog` and `reject_positivity_the_in_param.prog`, moved by `E7` to `tools/test/samples/e7_reject_positivity_the_annotation.prog` and `e7_reject_positivity_the_in_param.prog`, and the line numbers above are `b6a0dae0`'s.
- evidence: `tools/test/samples/e7_reject_positivity_the_annotation.prog`, `tools/test/samples/e7_reject_positivity_the_in_param.prog`, both refused by Phase 12; Phase 81 rows R-a1 to R-a3; `lib/surface/data.chiral:293-295`, `mentions?`'s `t-ann` arm at `:225`; PRB-16 ⚑ *was `b6a0dae0`'s `data.chiral:217`, `:283` and the two `punch/` paths*
- checked:  2026-11-08
- owner:    `checker-core/CK14` (`E7`, built, Phase 81), widened to hold this miss beside PRB-16's ⚑ *2026-11-08: FIXED by `E7` at `df2fb833`, gated by Phase 81 (`tools/test/positivity.sh`), 35/0.*
- from:     none

### PRB-135 the profile port set is keyed on the wrapper, so a grant of one crossing grants every crossing that shares its wrapper

- state:    FIXED
- author:   unreviewed
- note:     none
- level:    element
- about:    H8: `lib/lowering/compile-emit.chiral:224-237` (`ports->wrappers`, `xw-instr`), `:217-219` (`cw-extern-of`); `lib/lowering/tal/crossing-wraps.chiral:21`, `:23-24`, `:42-44`
- claim:    H8 refuses a program that calls a crossing outside its profile's port set, and its refusal names the crossing the program called.
- measured: **2026-11-06**, found by the rule probes as E-F1 to E-F4 and C-F3 and re-run at `3c373a40`. `ports->wrappers` turns the granted ports into wrapper names (`compile-emit.chiral:224-229`) and `xw-instr` tests each call's wrapper against them (`:231-237`). `crossing-wraps.chiral` maps `close` (`:21`), `sock-close`, `lsock-close` and `fd-close` (`:42-44`) all to `nb-sys-close`, and maps `poll` and `nb-poll` (`:23-24`) to `nb-sys-poll`. `runs_profile_wrapper_alias_close.prog` grants `(ports sock-close put)` and calls `(fd-close (adopt-fd 1))`: it runs to exit 16, and its `put "still here\n"` after the close prints nothing, so stdout was closed. `runs_profile_wrapper_alias_intersect.prog` declares two profiles whose port sets meet at `sock-close` and calls `fd-close`: it runs to exit 19. `runs_profile_wrapper_alias_poll.prog` grants `(ports nb-poll)` and calls its own `(extern poll …)`: it runs to exit 0. The refusal names the first key whose wrapper matches (`cw-extern-of`, `:217-219`). A probe granting `(ports put)` and calling `fd-close` is refused with `E76 profile REFUSED emit: crossing close (nb-sys-close) is outside the declared profile port set`, which names `close`, a crossing the program never called.
- evidence: `tools/test/samples/punch/runs_profile_wrapper_alias_close.prog`, `runs_profile_wrapper_alias_intersect.prog`, `runs_profile_wrapper_alias_poll.prog`; the message probe at `/tmp/claude-0/-workspace-chirality/294b32ac-ed81-436c-ae2b-3410918ebd27/scratchpad/rows/msg_fdclose.prog`, exit 1; `lib/lowering/compile-emit.chiral:217-237`; `lib/lowering/tal/crossing-wraps.chiral:21-24`, `:42-44`
- checked:  2026-11-06
- owner:    `syscall-custody/SC7` ⚑ *2026-11-18: FIXED by `E261`. Erase calls a per-crossing entry (`lib/lowering/tal/erase.chiral:344`, `crossing-wraps.chiral:83`) and H8 compares entry labels (`lib/lowering/compile-emit.chiral:264`, `:286`), naming the crossing called and the fn carrying it; the check-time gate `lib/typing/port-gate.chiral` refuses all three fixtures first. Gated by Phase 4 (46/0, P4-2 to P4-4) and Phase 5 (19/0, the three `H8: wrapper alias` rows and the mutant `h8-keyed-on-wrapper`).*
- from:     none

### PRB-136 thirteen port externs have no `crossing-wraps` row, so E204's extern honesty never sees them

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    element
- about:    `load-extern-honest`, `lib/module/loader.chiral:461-474`; `lib/ports/*.port` against `lib/lowering/tal/crossing-wraps.chiral:13-58`
- claim:    E204: an extern whose name is a crossing and whose spine never crosses is refused, so no `->` def performs a crossing unseen (`lib/module/loader.chiral:461-465`).
- measured: **2026-11-06** at `3c373a40`. `grep -ho '(extern [^ ()]*' lib/ports/*.port` gives 52 distinct names, and the `(pair "…"` keys of `crossing-wraps.chiral:13-58` give 44. Thirteen port externs have no key: `adopt-fd`, `adopt-pty`, `env-close`, `env-open`, `env-view`, `poll2`, `pty-close`, `pty-read`, `sleep-ms`, `sock-accept`, `sock-listen`, `sock-send-fd` and `time-mono`. `load-extern-honest` refuses a pure spine only when `cw-lookup crossing-wraps` finds the name (`loader.chiral:472-474`), so each of the thirteen passes when a program declares it `->`. The probe `eff29_extern_time_mono_pure.chiral`, `(extern time-mono (-> I64 I64))`, checks OK at exit 0. The thirteen split in two. `adopt-fd` lowers through the `prim2lib` row `"adopt-fd"` to `nb-id` (`lib/lowering/tal/erase.chiral:120`) and sits outside E204's lookup all the same. The other twelve are named by no string row in any `.chiral` file under `lib/`, so no table lowers them, though `lib/capability/session.chiral`, `lib/runtime/poll.chiral` and `lib/runtime/supervisor.chiral` call some of them. The rule probes counted those twelve, and they are the port half of GAP-36's sixteen. GAP-36's other four, `secret-seal`, `secret-reveal`, `secret-wipe` and `notify`, are declared outside `lib/ports/` (`lib/capability/secret.chiral`, `lib/runtime/supervisor.chiral`) and carry no key either.
- evidence: `lib/module/loader.chiral:461-474`; `lib/lowering/tal/crossing-wraps.chiral:13-58`; `lib/lowering/tal/erase.chiral:120`; `lib/ports/clock.port:32-40`, `lib/ports/sock.port:64-71`, `lib/ports/pty.port:36-38`, `lib/ports/fd.port:32`; the probe at `/tmp/claude-0/-workspace-chirality/294b32ac-ed81-436c-ae2b-3410918ebd27/scratchpad/checker/probes/eff29_extern_time_mono_pure.chiral`; GAP-36; `records/concurrency.md` CN-04
- checked:  2026-11-06
- owner:    `enforcement/N71`
- from:     none

### PRB-137 a lambda written bare in a constructor field lowers only when ascribed

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    element
- about:    lib/lowering/upper/closconv.chiral, the arrow type a stored lambda is read from
- claim:    `docs/elements/specs/E256-closure-dispatch-one-closure-sum-SPEC.md` §2: every lambda site of the program is in one closure sum, admission read from the lowering. `lib/lowering/upper/closconv.chiral:993-1000` says a captured function value resolves its arrow through `ty-of` and otherwise falls to lower's `higher-order application` skip
- measured: 2026-11-06. `tools/test/samples/_wip/cn-field-lam-bare.prog` stores `(lam (c) …)` bare in a `(1 k (=> Cond Step))` field of `Susp`; the loader checks it against the field type and it type-checks, and the compile refuses at the application site with `extern does not lower: higher-order application`. `cn-field-lam-the.prog` is the same program with `(the (=> Cond Step) (lam (c) …))` and runs to 42. `cn-sched.prog` ascribes for the same reason. The expected type the loader checked the lambda against is not what closure conversion reads
- evidence: tools/test/samples/_wip/cn-field-lam-bare.prog; tools/test/samples/_wip/cn-field-lam-the.prog; lib/lowering/upper/closconv.chiral:993-1000; lib/lowering/upper/lower.chiral:283; records/concurrency.md CN-05
- checked:  2026-11-06
- owner:    `enforcement/N78`, opened 2026-11-18 by the minor-hole triage; was none. Beside `enforcement/N64` to `N66`, the safe programs closure dispatch still refuses; `E256`'s arc row is the nearest home
- from:     none

### PRB-138 a lambda literal inside a stored lambda stays upper, so a continuation cannot create the next one inline

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    element
- about:    lib/lowering/upper/closconv.chiral, admission of a lambda site nested in another lambda literal
- claim:    `docs/elements/specs/E256-closure-dispatch-one-closure-sum-SPEC.md` §2: every lambda site of the program is in one closure sum. `lib/lowering/upper/closconv-driver.chiral:200-202`: a `cs-lam` site has no owner name and its literal stays upper
- measured: 2026-11-06. `tools/test/samples/_wip/cn-nested-lam-bare.prog`: a continuation stored in a `Susp` field whose body builds the next suspension with a lambda literal, ascribed, refuses at compile with `extern does not lower: lambda stays upper` naming the enclosing def. `cn-nested-lam-hoisted.prog` is the same program with the inner lambda returned by a def `after : (-> I64 (=> I64 Step))` and runs to 42. A continuation chain written in the natural nested form does not lower; each link must be a def that returns the next
- evidence: tools/test/samples/_wip/cn-nested-lam-bare.prog; tools/test/samples/_wip/cn-nested-lam-hoisted.prog; lib/lowering/upper/closconv-driver.chiral:200-202; lib/lowering/upper/lower.chiral:251; records/concurrency.md CN-06
- checked:  2026-11-06
- owner:    `enforcement/N78`, opened 2026-11-18 by the minor-hole triage; was none. Beside `enforcement/N64` to `N66`; the `await` elaboration of `.planning/ASYNC-PLAN.md` L8 would produce exactly this nesting, so it is on that lesson's path
- from:     none

### PRB-139 two comments say the port registries' crossings sit on their own module sheets, and no registry opens a coordinate

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    source
- about:    lib/typing/kernel.chiral:157-159, lib/module/loader.chiral:264-266
- claim:    the crossings `ports/ports` re-exports are charged to the registries' own sheets (sense (b) of `kernel.chiral:166`), so a fold of each `Sheet`'s `crossings` across imports gives what a program binds
- measured: 2026-11-07 by the DESIGN audit of `syscall-custody/SC6`. No `lib/ports/*.port` registry declares a `(module ...)` coordinate; only `lib/ports/ports.chiral:55` and the prelude do, and nothing is charged to a `Sheet` when no coordinate is open (`loader.chiral:364-376`). So the fold is empty for every program the gates compile, and too wide for a root that binds its crossings itself (probe D in `docs/arcs/parts/syscall-custody-SC6.md`). `E261`'s build amends `kernel.chiral:157-159`; whether the registries should carry coordinates, and the loader comment, are open
- evidence: docs/arcs/parts/syscall-custody-SC6.md §2 probe D; lib/module/loader.chiral:364-376; lib/ports/ports.chiral:55
- checked:  2026-11-07
- owner:    `E261` for the kernel comment; the coordinate question is `tool-authority/TA12`'s seam, unrostered ⚑ *2026-11-18: the kernel half amended by `E261` (`lib/typing/kernel.chiral:162-165`, `:177-180`); the loader comment (`lib/module/loader.chiral:264-266`) and the coordinate question stay open.*
- from:     none


### PRB-140 `entails` reads the floors before the holes, so a floor a hole raises is never raised

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    source
- about:    lib/typing/refine.chiral:35-37, lib/typing/refine.chiral:93-102
- claim:    the constant part of the refinement decision procedure is complete (`lib/typing/refine.chiral:3`, `docs/definitions/status-ledger.md:224`)
- measured: 2026-11-07 by the design run of `checker-core/CK34`, `docs/arcs/parts/checker-core-CK34.md` §2. `entails` compares floors with `lo-ok` before it reads the hole list, so `{1}` written as the interval `[0,1]` with `0` a hole does not entail `(> 0)`, though every inhabitant satisfies it. A sound subtyping is refused where the constant part is called complete
- evidence: docs/arcs/parts/checker-core-CK34.md §2, the last probe; lib/typing/refine.chiral:35-37, :93-102
- checked:  2026-11-07
- owner:    `checker-core/CK10`, the refinement decision procedure; `CK34` carries it as unrostered in its §6 and does not fix it
- from:     none

### PRB-141 lowering reads a variable index past its def's frame and runs on, where it should refuse

- state:    OPEN
- author:   unreviewed
- level:    lowering
- about:    the lowering of `nc-var`; `lib/lowering/upper/lower.chiral`
- claim:    A compiled program computes what its checked source means, or the compile stops.
- measured: **2026-11-06**, found by `E258`'s mutant MS2 (`records/memory-discipline.md` MD-11, finding 2). With the seal's index shift removed, an unshifted index reads past a one-binder def's frame and lands on that binder's value, and the fixtures diverge: K1 and K5a run to their expected 7 and 5 by luck, K3 runs to 30 where 33 is expected, K4 dies on signal 11 (re-run 2026-11-07 by the `lowering-and-emit/LE37` design and its audit, `docs/arcs/parts/lowering-and-emit-LE37.md` §2). Nothing in lowering checks an `nc-var` index against the frame it reads.
- evidence: `records/memory-discipline.md` MD-11; `prog/gate-seal.chiral`, mutant MS2
- checked:  2026-11-07
- owner:    `lowering-and-emit/LE37`, opened 2026-11-07
- from:     none

### PRB-142 `bbuf-put` stores an `I64` into a byte slot by masking it, so a value outside 0 to 255 is truncated with no refusal

- state:    OPEN
- author:   unreviewed
- level:    element
- about:    `E259`'s `Bbuf`; `lib/memory/buf.chiral:7`, `:60`
- claim:    A value is stored at its type or refused.
- measured: **2026-11-07**, read at `HEAD` `48001166`: `lib/memory/buf.chiral:7` reads `(Bbuf s n)   n byte slots of I64, masked to the slot`, and `bbuf-put` at `:60` takes an unrefined `I64`. CWE-197, `records/findings.md` FD-159 §5. `Hbuf`'s 16-bit slots are masked the same way (`:6`).
- evidence: `lib/memory/buf.chiral:6-7`, `:51`, `:60`; FD-159
- checked:  2026-11-07
- owner:    `memory-discipline/M4` (`E84`) for bytes, its SPEC narrowing `bbuf-put` and the `bbuf-new`/`bbuf-grow` fills; `memory-discipline/M14` for `Hbuf`'s 16-bit writes and fills, which `E84` leaves masked
- from:     none

### PRB-143 the totality gate answers "proven" when no `(total)` profile is present, without classifying anything

- state:    OPEN
- author:   unreviewed
- level:    element
- about:    `tot-gate`; `lib/typing/totality-check.chiral:153-156`
- claim:    A gate that reports a verdict has checked something.
- measured: **2026-11-07**, read by the `emitted-speed/X12` design and confirmed by its audit (`docs/arcs/parts/emitted-speed-X12.md` §7): with no `(total)` clause the gate returns proven for every def. A pass that read it as a totality fact, as `enforcement/N32` and `X12`'s D4 would, would rest on a gate that cannot fail.
- evidence: `lib/typing/totality-check.chiral:153-156`; `docs/arcs/parts/emitted-speed-X12.md` §7
- checked:  2026-11-07
- owner:    `checker-core/CK22`, the enforce-by-default flip; `enforcement/N32` reads the verdict only after it
- from:     none

### PRB-144 `str->i64` wraps past the `I64` range and answers `0` for a non-digit, with no refusal on either path

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    source
- about:    lib/prelude/prelude.chiral:139-162
- claim:    none in the tree names `str->i64` total over its domain; the claim this row records is the absent one, that a parser at the prelude's floor either answers the number written or refuses
- measured: 2026-11-07 by reading, from the design run of `substrate-floor/SU19` (`docs/arcs/parts/substrate-floor-SU19.md` §5 question 6). `s2i-fold` accumulates `(+ (* acc 10) (- c 48))` with no bound, so a twenty-digit input wraps silently; a byte outside `48..57` returns `0` for the whole string (`:147-148`), the same answer as the input `"0"`; `"-"` alone and `""` return `0` (`:155-160`). No caller can tell a parse failure from a zero. `lib/protocol/json.chiral:355` and `lib/evidence/dispatch-table.chiral:129,153` consume it
- evidence: lib/prelude/prelude.chiral:139-162; docs/arcs/parts/substrate-floor-SU19.md §5 question 6
- checked:  2026-11-07
- owner:    `substrate-floor/SU20`, opened 2026-11-18 by the minor-hole triage; was none; a parser's class, `docs/banks/attack-position.md:103-107` Shard 4, unswept. `SU19` names it outside its row; a `Maybe I64` or refined result is `checker-core`'s or `substrate-floor`'s to roster
- from:     none

### PRB-145 the JSON decoder turns a `\u` escape with non-hex digits into a byte and reports no error

- state:    OPEN
- author:   unreviewed
- level:    element
- about:    `lib/protocol/json.chiral`, `hex-val` at `:149`, `hex4` at `:178-182`, `u8` at `:26`
- claim:    A decoder refuses malformed input or decodes it correctly.
- measured: **2026-11-07**, compiled and run by the `checker-core/CK36` design, probe Q9 (`docs/arcs/parts/checker-core-CK36.md`): `scan-string` on `"\uZZZZ"` returns a one-byte string holding `0xEF` and no error. `hex-val` answers -1 for a non-hex digit, `hex4` sums four of them to -4369, and `u8` keeps the low byte. ⚑ *Wider, found by `M4`'s DESIGN audit (§11, probe j1): `"\u1Z00"` decodes silently to the same bytes as `"\u0F00"`, so a floor guard on the sum misses it; the refusal is per digit.* CWE-20 and CWE-1286 ([[banks/attack-position]] Shard 4); the truncation is CWE-197 (Shard 1).
- evidence: `docs/arcs/parts/checker-core-CK36.md`, Q9; `lib/protocol/json.chiral:26`, `:149`, `:178-182`
- checked:  2026-11-07
- owner:    `memory-discipline/M4` (`E84`), whose rewrite of `scan-str-go` and its escapes (`lib/protocol/json.chiral:194-242`) carries a refusal row for it, with `CK36` refusing the unmasked byte at the type
- from:     none

### PRB-146 a refinement fact about a `let`'s binder escapes the `let`, so the checker accepts a false bound

- state:    FIXED
- author:   unreviewed
- level:    kernel
- about:    `infer-let3`, `lib/typing/kernel.chiral:1103-1110`
- claim:    A refinement the checker admits is true of the value.
- measured: **2026-11-07**, found by the `checker-core/CK39` design, probe P15 (`docs/arcs/parts/checker-core-CK39.md`), on `bin/chirality-bin` `17a6769d…`: `(let (z (let (n 1000) (lt-of n 5))) (need-lt z z))` checks, so the checker accepts `5 < 5`; the control without the inner `let` is refused. `infer-let3` returns the body's type with no escape check, where case arms run `ensure-escapes` (`:1449-1455`), so a fact naming the inner binder survives it and the next binder at that level inherits it. Whether a shipping index typed `(< n)` (`lib/memory/buf.chiral:42-61`) is reachable through it was not measured.
- evidence: `docs/arcs/parts/checker-core-CK39.md`, P15; `lib/typing/kernel.chiral:1103-1110`, `:1449-1455`
- checked:  2026-11-07
- owner:    `checker-core/CK40`, opened 2026-11-07. ⚑ *Widened by its design: any value naming the binder escapes, a Pi codomain and a data index too (`(Tag 1000)` accepted as `(Tag 3)`), at every quantity; facts are keyed by de Bruijn level and a level is never closed at scope exit.* ⚑ *Reaches memory, measured by the `CK41` design (c5): the escape alone overruns an `E259` buffer, exit 65, with no effect anywhere.* ⚑ *2026-11-08: FIXED by `E276` at `51641795`, gated by Phase 73 (`tools/test/let-escape.sh`), 29/0: `infer-let3` refuses a type naming the binder as `load: let body type mentions the let's binder`; P15 is row R1.*
- from:     none

### PRB-147 an effectful argument at a dependent seat is copied into the result type, so a length read twice types as one and a built buffer is overrun

- state:    FIXED
- author:   unreviewed
- level:    kernel
- about:    `seat-at`, `lib/typing/kernel.chiral:601`; `conv`'s syntactic comparison of type indices
- claim:    A program that passes every check stays inside its buffers.
- measured: **2026-11-07**, found by the DESIGN audit of `memory-discipline/M4` (`docs/arcs/parts/memory-discipline-M4.md` §11, probes t4 to t7), on `bin/chirality-bin` `17a6769d…`: an effectful application at a dependent `w` seat is checked at the ambient row and its text enters the codomain, where `conv` compares it by syntax. On `E259`'s built `bbuf-new` at `(rd t)` inside `seal`, a loop to a second `(rd t)` types as the same length: the cell is 16 B, the loop writes 4,000 bytes, and a `Bytes` allocated between reads 65 in its first byte, exit 65. A live out-of-bounds write (CWE-787) in a promoted element, reachable by code that passes the checker.
- evidence: `docs/arcs/parts/memory-discipline-M4.md` §11, t4 to t9, §10.5 K-g; `lib/typing/kernel.chiral:601`; `lib/typing/kernel.chiral:1074-1102`, `:1121` (`dep-seat?`, `dep-pure`); `tools/test/dep-seat.sh`
- checked:  2026-11-09
- owner:    `checker-core/CK41`, opened 2026-11-07. `E84` closes its own route by binding the block's length (`m`, probes t8, t9); every other dependent `w` seat stays open until `CK41` ⚑ *Wider, measured by the `CK41` design (`docs/arcs/parts/checker-core-CK41.md`): a region-state read under a pure function overruns the same way with no process effect (c1, exit 65), `bbuf-grow` too (c2, exit 65), and a `1` seat accepts one `Cap`'s `Tag` for another (c3).* ⚑ *Wider again, measured by `CK41`'s DESIGN audit: a declared type that is a `case` over its parameter types two reads of an effectful term as one index (a5), and a partial application (d1) and a closure parameter (d2) reach the seat; `buf-new`, `hbuf-new` and `buf-from-arr` accept an effectful length (b1 to b3).* ⚑ *2026-11-09: FIXED by `E277` at `b95fdeef` for every effectful argument, gated by Phase 74 (`tools/test/dep-seat.sh`), 41/0: `infer-app2` re-checks a non-value argument at `seat-none` where the codomain or the seat row uses its binder and refuses an effectful one as `jg-dep-effectful`; t7 is row R1, c1 to c4 are R3 to R6, a5 R7, m4b R8, d1 R9, d2 R10, and b1 to b3 with the other nine dependent seats in `lib/` are C01 to C12. The pure forms stay owned: an index read as `stuck` by `checker-core/CK42` (`E278`), a refined operand's dropped fact by `checker-core/CK43` (`E279`).*
- from:     none

### PRB-148 a dangling binder level past the end of the environment is read as the outermost binder

- state:    OPEN
- author:   unreviewed
- level:    kernel
- about:    `nth` and `stuck`, `lib/typing/kernel.chiral:575`, `:580`; `ub-at`, `:1388`
- claim:    A variable reference the checker cannot resolve is refused, never re-aimed.
- measured: **2026-11-07**, found by the `checker-core/CK40` design (`docs/arcs/parts/checker-core-CK40.md`, the case-arm probe): `nth` past the end of an environment returns `stuck`, which is `n-var 0`, so a dangling level names the outermost binder; the code's comment calls that arm dead. `ub-at` ignores negative indices. An inferred `let` inside a case arm re-aims its fact at the def's first parameter.
- evidence: `docs/arcs/parts/checker-core-CK40.md`; `lib/typing/kernel.chiral:575`, `:580`, `:1388`
- checked:  2026-11-07
- owner:    `checker-core/CK42`, opened 2026-11-07; `CK40`'s element covers the shared escape check's half (⚑ that half FIXED by `E276` at `51641795`, Phase 73) ⚑ *A second source, read by the `CK41` DESIGN audit: `eval-case` on an unknown scrutinee also returns `stuck` (`lib/typing/kernel.chiral:707-708`), which `fold-atoms` (`:1555`) and `conv` then read as the outermost binder, for pure terms too.* ⚑ *A capture form, measured by `CK40`'s DESIGN audit (D12): a `let` inside a case arm dangles at the arm's length and the quote hands that level to the type's own Pi binder, so `y -> {< 1000}` reads as `y -> {< y}`; `E276`'s clause refuses any level the outer context lacks, in either form.* ⚑ *Pure, with no effect anywhere, measured by `CK41`'s DESIGN audit (a4): `(def g (=> (0 A (type 0)) (w b Bool) A) (lam (A b) (pick b)))` checks, a stuck case typing as any `A`.* ⚑ *Case-source measurements by the `CK42` design (`docs/arcs/parts/checker-core-CK42.md`, k1 to k5): a `Str` typed `I64` through a type that cases on a parameter (k1), two different cases on one variable equated (k2), cases on two parameters equated (k3), and `harr-get` accepting an index bounded by 4000 for an array of any length (k4c), each with a refusing control.* ⚑ *A row route, measured by `E277`'s SPEC (w3, w3v): a case over a binder in a seat's effect row is `stuck` and reads as the caller's first region, so an effect on region `s2` is admitted under ambient `(st s)`; `E277` closes the effectful form, and the pure form (a bare bound `b`) stays `E278`'s.*
- from:     none

### PRB-149 a refined parameter's fact is dropped when its operand is a pure term that is neither a literal nor a variable

- state:    OPEN
- author:   unreviewed
- level:    kernel
- about:    `fold-atoms`, `lib/typing/kernel.chiral:1554-1557`
- claim:    A refinement on a parameter is checked at every call.
- measured: **2026-11-07**, found by the `checker-core/CK40` design (`docs/arcs/parts/checker-core-CK40.md`, H3): `(need-lt (+ u 1) 99999)` checks where `(need-lt u 99999)` is refused; `fold-atoms` drops the fact silently when the argument is pure but not a literal or bare variable. Shipping reach today: the one call into the indexed buffer operations passes a bare name (`lib/memory/buf.chiral:87`). ⚑ *A route through closed arithmetic, measured by `CK37`'s design: `(need-lt (+ 3 1) 9)` checks today (probe `q16.prog` under the session scratchpad's `ck37/`).*
- evidence: `docs/arcs/parts/checker-core-CK40.md`; `lib/typing/kernel.chiral:1554-1557`
- checked:  2026-11-07
- owner:    `checker-core/CK43`, opened 2026-11-07, beside `CK41` ⚑ *Reaches memory, measured by the `CK41` design: through `bbuf-put`'s erased seat (c7, exit 65), and through a bare global name such as `lo`, which `fold-atoms` also drops (`:1555`, c7b, exit 65).* ⚑ *A case operand at a dependent seat, measured by the `CK42` design (k6, k6c): today the fact is aimed at the first binder; once `CK42` lands it is dropped and the program is still accepted; k6c cases on a global constant, which never unfolds.* ⚑ *Measured by `CK42`'s DESIGN audit: a case passed at a dependent seat with an argument refined by an unrelated bound (v2c) is refused today only because the old alias names a `Bool`, and is admitted once `CK42` lands; an application operand already admits it today (v2d). So `CK43` lands with or before `CK42`.* ⚑ *Three more routes, measured by the `CK43` design: a data index under an annotation (`(the (Lt (+ u 1)) (mk-lt 99999))`, `(Lt lo)`); a function argument's codomain (`(hof (+ u 1) g9)`, and an unrefined `I64 -> I64` at the same seat); and two different terms both dropped, so `x < u+2` is accepted as `x < u+1`. Closed arithmetic `(+ 3 1)` and a `0` seat also check.* ⚑ *With no refined seat at all, measured by `CK43`'s DESIGN audit (f01): a type-level lambda applied to `(+ u 1)` inside an annotation fills a refinement by a beta step and checks; also an annotated lambda callee (f03), a let-bound alias (f04), a partial application (f05) and `(the I64 (+ u 1))` (f11).*
- from:     none

### PRB-150 the branch tip moves under a commit in the shared tree, and commits drop out of the history

- state:    OPEN
- author:   unreviewed
- level:    tooling
- about:    the shared working tree's `master`; every lane's commit step
- claim:    A commit made in the tree stays in its history.
- measured: **2026-11-07**, read from the reflog: `d5b3c2fb` (`E84`'s DESIGN audit) and `992d8d0c` (FD-160's pins) were each committed at `HEAD`, and the next commit by another lane (`940d196e`, then `7509baf3`'s successor) was made on an older base, so both dropped out of `master`'s history; `ee0f7428` dropped the same way. A commit staged from a failed script also emptied `docs/arcs/checker-core-arc.md` (`7b74678f`). Restored by `47b64553` and `3461aaaf`. No step in any lane checks, before or after committing, that its base is still `HEAD` and that the new commit's parent is the tip it read.
- evidence: `git reflog`, 2026-11-07, `HEAD@{0}` to `HEAD@{4}`; `47b64553`, `3461aaaf`
- checked:  2026-11-07
- owner:    `enforcement/N51`, the promotion and commit gate; the land rule `E275`'s audited SPEC writes (base an ancestor of the tip read once, the commit's parent that tip, `master` at the new commit) is its first instance
- from:     none

### PRB-151 `registration.sh --record` run in a build worktree records the worktree base's sha, not the landed commit's parent

- state:    OPEN
- author:   unreviewed
- level:    tooling
- about:    `tools/test/registration.sh` `--record`, under a `git worktree` build
- claim:    A recorded witness names the commit it witnesses.
- measured: **2026-11-07**, read by `E275`'s SPEC audit (`docs/elements/specs/E275-bitwise-transfer-functions-over-refinement-SPEC.md`, its audit section): a build in a detached worktree records the base's sha; once the land commit lands on a moved tip, the witness names a commit that is not the landed commit's parent.
- evidence: the `E275` SPEC's audit section
- checked:  2026-11-07
- owner:    `enforcement/N51`, with PRB-150's land rule
- from:     none

### PRB-152 a root that declares a function, defines it, and passes another function as a value fails at emit with a duplicate label

- state:    OPEN
- author:   unreviewed
- level:    lowering
- about:    emit's label table; the `declare` path
- claim:    A program the kernel accepts compiles, or the refusal names why.
- measured: **2026-11-07**, found by the `checker-core/CK43` design: a well-typed root that `declare`s a function, defines it, and passes another function as a value is accepted by the kernel and fails at emit with `duplicate label (an object def collides with the linked runtime): ltof`; the same root without the `declare` compiles. Repro `/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/ck43/p/e05.chiral` against `e08.chiral`. Beside `lowering-and-emit/LE36` (a user def against a runtime label), whether it is the same cause is unmeasured.
- evidence: the two probe sources above
- checked:  2026-11-07
- owner:    `lowering-and-emit/LE38`, opened 2026-11-07
- from:     none

### PRB-153 a comment in `lib/typing/diag.chiral` names a compiler "unknown name" bug that no row records and nothing reproduces

- state:    OPEN
- author:   unreviewed
- level:    element
- about:    `lib/typing/diag.chiral:20-25`, the accessor-function pattern inherited from `lib/lowering/skip-diag.chiral` (`E97`)
- claim:    A defect the tree works around is recorded and reproducible.
- measured: **2026-11-07**, read by `E276`'s SPEC audit: the comment says matching a `Reason`, `Subject`, `Judg`, `Decl` or `Relay` inside a case arm "triggers a real compiler 'unknown name' bug", and every diagnostic sum is written around it. The audit's witness matches the kernel type `EscR` inside an arm and builds and runs, so whether the bug still exists, and for which sums, is unknown.
- evidence: `lib/typing/diag.chiral:20-25`; `docs/elements/specs/E276-lets-inferred-type-does-not-SPEC.md`, its audit section
- checked:  2026-11-07
- owner:    `diagnostics/L10`, opened 2026-11-18 by the minor-hole triage; was none until reproduced; a reproduction is queued (MO57), and the owner follows from where it lands
- from:     none

### PRB-154 the bounded runner sends SIGTERM to a pid read from its state cell with no check that the pid is positive

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    element
- about:    `nb-rb-fire` in `lib/lowering/tal/sys.chiral` (`E241`, `E257`), the one `nb-sys-kill` call site
- claim:    A runner that signals its child can signal nothing else.
- measured: **2026-11-07**, read: `nb-rb-fire` loads the pid from offset 32 of the state cell and calls `kill(pid, 15)` directly (`git show HEAD:lib/lowering/tal/sys.chiral`, line 1375). Nothing guards `pid > 0`. A pid of 0 signals the caller's whole process group and -1 every process the caller may signal, which as root in the sandbox is every process, Claude Code included. No run has been shown to reach it with 0 or -1. Two sandbox deaths the same day killed the session with SIGKILL, and this site and the OOM killer are the two candidates; `tools/test/contain.sh` (`1c901ab2`) now confines either to the run's own pid namespace.
- evidence: `lib/lowering/tal/sys.chiral` `nb-rb-fire-t` (HEAD line 1375; working tree :1468, under another session's uncommitted edit); `tools/test/contain.sh`
- checked:  2026-11-07
- owner:    the bounded runner's next step, `E257`'s line
- from:     none

### PRB-155 scriba grows about 1 MB per keypress on a 135 KB file and frees none of it

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    element
- about:    `prog/scriba/` with the chirality renderer of 2026-11-07, over the arena that never frees (`records/author-calls.md:749`)
- claim:    An editor session's memory is bounded by what it holds, not by how many keys were pressed.
- measured: **2026-11-07**, a pty probe under a 1 GB cgroup cap: `:e prog/scriba/command-loop.chiral`, then 100 `j` and 100 `l`, VmRSS sampled every 25 keys: 2 MB after the open, 27, 52, 78, 100, 125, 150, 175, 200 MB. Linear at about 1 MB a key; a few thousand keys fill the 8 GB sandbox. Every key re-renders the visible puffer and every allocation stays. HEAD's scriba, before the renderer, was not measured.
- evidence: the probe's frames are not kept; the method is the pty scaffolding of `tools/scriba-edit-smoke/scriba-edit-smoke.py` with VmRSS read from `/proc/<pid>/status`
- checked:  2026-11-07
- owner:    the memory-discipline arc, whose M2 waits on `records/author-calls.md:749`; scriba needs no change of its own if a frame's allocations can be released
- from:     none

### PRB-156 a tail call with more than six arguments is demoted to a plain call, so a long self-recursive walk grows the stack and faults

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    element
- about:    `tail-call-of` in `lib/lowering/mach/emit-core.chiral:427-434`
- claim:    A loop written as a tail call runs in constant stack whatever its arity.
- measured: **2026-11-07**, by the scriba rendering work: a seven-argument lexer walk over the 135 KB `prog/scriba/command-loop.chiral` died with SIGSEGV on `G`; cut to six arguments it runs. The comment names the demotion as deliberate, since a stack-spilled argument would land in the torn-down frame, and leaves a per-target budget as residue. Nothing warns the author: the program checks and compiles, then faults on large input only.
- evidence: `lib/lowering/mach/emit-core.chiral:427-434`; `prog/scriba/chiral-mode.chiral`, whose walks are held to six arguments for this reason
- checked:  2026-11-07
- owner:    `emitted-speed/X13` (`E266`, audited SPEC), homed 2026-11-18 by the minor-hole triage as a soundness hole; was none; the lowering is the place, either a spill-safe tail call or a refusal at the demotion
- from:     none

### PRB-157 the faces a mode registers are never read; every faced leaf is looked up in `default-faces`

- state:    FIXED
- author:   unreviewed
- note:     none
- level:    element
- about:    `lib/protocol/render.chiral:849`, the `r-face` arm
- claim:    A mode's own face table colours that mode's text.
- measured: **2026-11-07**, read by the scriba rendering work: `r-face` calls `(lookup-face default-faces face-name)`, so the faces carried by a `mode` value do nothing. The chirality mode's faces were put in `default-faces` (`:174-225`) to be seen at all. **FIXED 2026-11-08**: the tree walk carries an `RCtx`, the ambient face and the drawing mode's face table, as `amb`; `r-face` reads the table and falls back to `default-faces`. Scriba draws each puffer with its Mode's faces (`puf-faces` in `prog/scriba/command-loop.chiral`), so the chirality mode's 256-colour set is its own and `default-faces` is `faces-8` again. Phases 15 to 18 green with their fixtures seeding `rnd-plain` and the pins re-taken.
- evidence: `lib/protocol/render.chiral:849`, `:224`; `prog/scriba/command-loop.chiral` `render-puffer`, which matches `(mode r faces)` and drops `faces`
- checked:  2026-11-07
- owner:    none; scriba's render path
- from:     none

### PRB-158 `conv`'s Pi arm and `subtype` evaluate a codomain after the domain has already failed, because `and` is strict

- state:    OPEN
- author:   unreviewed
- level:    kernel
- about:    `conv-struct`'s Pi arm and `subtype`, `lib/typing/kernel.chiral`; `and` in `lib/prelude/prelude.chiral:169`
- claim:    A comparison that has failed stops evaluating.
- measured: **2026-11-07**, read by `E278`'s SPEC (`docs/elements/specs/E278-stuck-case-own-neutral-unresolved-SPEC.md`): `and` and `or` are prelude functions under call by value, so both sides evaluate; a Pi comparison evaluates its codomain after its domain failed. Once `E278` compares case arms, that is a second route into PRB-16's divergence, and a cost on every failing comparison. `subsume`'s refusal also quotes both types, evaluating a case's arms, and an `unresolved` value prints as `#-k` in mismatch messages.
- evidence: the `E278` SPEC; `lib/prelude/prelude.chiral:169`, `:172`
- checked:  2026-11-07
- owner:    `checker-core/CK44`, opened 2026-11-07; the printing of an unresolved value is `E278`'s SPEC to give a name ⚑ *2026-11-08, split by the `CK44` design (`docs/arcs/parts/checker-core-CK44.md`): 18 strict sites in `lib/typing/kernel.chiral` (15) and `lib/typing/effect-row.chiral` (3), none in `refine.chiral`, stay `CK44`'s; a second route, `subsume`'s refusal quoting both types after the comparison failed (`kernel.chiral:1166-1169`, probe r3: a Pi checked against `I64` still diverges), is the new `checker-core/CK49`'s.*
- from:     none

### PRB-159 the variance cache assumes a type positive in every parameter at every index, so a type passed with its arguments swapped hides a negative occurrence

- state:    FIXED
- author:   unreviewed
- level:    kernel
- about:    the variance table, `lib/surface/data.chiral:469-505` (`sp-*`, a greatest fixed point per component) and `sp-in` at `:271` (⚑ `b6a0dae0`'s `:250`, the cache it replaced)
- claim:    Every accepted data type is strictly positive.
- measured: **2026-11-07**, found by the `checker-core/CK14` design (probes s1, s4, control s2): with `T a b` holding `(-> a I64)` and `(T b a)`, a type `X` holding `(T I64 X)` checks, and a self-application `(sa (mkx (swap (leaf sa))))` checks (not run).
- evidence: `docs/arcs/parts/checker-core-CK14.md`, s1, s2, s4; Phase 81 rows R-s1, R-s4, with MK4 and MK5 red on both; `lib/surface/data.chiral:271`, `:469-505` ⚑ *was `b6a0dae0`'s `data.chiral:250`*
- checked:  2026-11-08
- owner:    `checker-core/CK14` (`E7`, built, Phase 81), its greatest fixed point per component ⚑ *2026-11-08: FIXED by `E7` at `df2fb833`, gated by Phase 81 (`tools/test/positivity.sh`), 35/0.*
- from:     none

### PRB-160 positivity refuses sound nested types: variance entries are computed newest-first, and mutual containers get no fixed point

- state:    FIXED
- author:   unreviewed
- level:    kernel
- about:    `lib/surface/data.chiral:458-468`, `scc-rev` and `scc-comps` putting every container a component names before it, and `sp-fix` at `:490` (⚑ was `b6a0dae0`'s `lib/module/loader.chiral:722-727`, `sig-datas` built newest first, deleted by `E7`)
- claim:    A strictly positive data type is accepted.
- measured: **2026-11-07**, found by the `checker-core/CK14` design: a rose tree over the prelude's `List` cannot be nested inside another type, and a two-container case flips verdict with declaration order (o1, o2 against o3); mutual containers are refused for want of the variance fixed point `docs/elements/catalog.md:109` claims (v1, v2).
- evidence: `docs/arcs/parts/checker-core-CK14.md`, o1 to o3, v1, v2; Phase 81 rows A-v1, A-v2, A-o1, A-o2, A-o3, A-n3c admitted, MK6 and MK9 red on them
- checked:  2026-11-08
- owner:    `checker-core/CK14` (`E7`, built, Phase 81) ⚑ *2026-11-08: FIXED by `E7` at `df2fb833`, gated by Phase 81 (`tools/test/positivity.sh`), 35/0.*
- from:     none

### PRB-161 a closed constant of a linear type is rebuilt at every read, so a linear value is used twice, and building it once would free it twice

- state:    OPEN
- author:   unreviewed
- level:    lowering
- about:    closed constants; `lowering-and-emit/LE29`
- claim:    A linear value is used once.
- measured: **2026-11-07**, found by `memory-discipline/M3`'s DESIGN audit (§10, q5): `(def k Sp (sp 21))` read twice checks and runs, exit 42. It is safe today only because each reference rebuilds the cell. `LE29` wants a closed constant built once, which under `E83` would be a double free and a free of a data-section literal; `LE29`'s cell says a closed constant has no linear component, which is false.
- evidence: `docs/arcs/parts/memory-discipline-M3.md` §10, q5
- checked:  2026-11-07
- owner:    `checker-core/CK35`, the linear-use routes q1 belongs to; `LE29` builds no linear constant once
- from:     none

### PRB-162 a data parameter's kind is evaluated in an empty environment at lowering, so under `E279`'s fold a kind refined on an earlier parameter reads as `unresolved`

- state:    OPEN
- author:   unreviewed
- level:    lowering
- about:    `lib/lowering/compile-front.chiral:77`
- claim:    Lowering classifies an index as erased or kept from its kind as the checker read it.
- measured: **2026-11-07**, read by `E278`'s SPEC audit: the kind is evaluated with no environment; once `E279` makes a refinement with an unresolvable operand `unresolved`, a kind refined on an earlier parameter reads as `unresolved` here, turning an erased index into a type argument. Whether any root reaches it is unmeasured.
- evidence: `docs/elements/specs/E278-stuck-case-own-neutral-unresolved-SPEC.md`, its audit section; `lib/lowering/compile-front.chiral:77`
- checked:  2026-11-07
- owner:    `lowering-and-emit/LE39`, opened 2026-11-07; `E279`'s SPEC measured 0 of 887 declarations reaching it and its step 0 re-runs that census
- from:     none

### PRB-163 every data type sits in the small universe whatever its fields, so a type can hold a type

- state:    OPEN
- author:   unreviewed
- level:    kernel
- about:    `lib/typing/kernel.chiral:953`
- claim:    A data type lives in a universe at least as large as every field's.
- measured: **2026-11-07**, found by `checker-core/CK14`'s DESIGN audit (§7, u1, u4, u6, u8): `(data V () (mk (t (type 0))))` checks, as do `(mk V)` and the projection `V -> (type 0)`. A large type in the small universe is the precondition for Girard's and Hurkens's paradoxes; the retraction did not reduce in the probe, so no closed divergent term is shown.
- evidence: `docs/arcs/parts/checker-core-CK14.md` §7
- checked:  2026-11-07
- owner:    `checker-core/CK46` (`E293`), designed and minted 2026-11-08 (`docs/arcs/parts/checker-core-CK46.md`): a field whose type infers above `Type 0` refused in `check-dfields` (`lib/module/loader.chiral:701`), parameters exempt; FD-180. It closes the large-field route; a constructor's type arguments unchecked against parameter kinds is PRB-189, `checker-core/CK56`
- from:     none

### PRB-164 `read-all` is defined in both `lib/surface/sexp.chiral` and `prog/scriba/file-io.chiral`, so a blob holding both collides

- state:    OPEN
- author:   unreviewed
- level:    module
- about:    `lib/surface/sexp.chiral:273`; `prog/scriba/file-io.chiral`
- claim:    A name a module defines for itself cannot be broken by another module (`lowering-and-emit` requirement 5).
- measured: **2026-11-07**, read by `E84`'s SPEC: both files define `read-all`, so a root importing both fails to link. No root does today.
- evidence: the two definitions
- checked:  2026-11-07
- owner:    `binary-split/B1`, where the readers live once
- from:     none

### PRB-165 `recv-all` copies its whole buffer on every 4 KiB chunk, so its 64 MiB `MAX-BODY` refusal can never fire

- state:    OPEN
- author:   unreviewed
- level:    element
- about:    `recv-all`, `lib/protocol/http.chiral:400-410`
- claim:    A declared ceiling refuses before the arena runs out.
- measured: **2026-11-08**, read by `E84`'s SPEC audit: each chunk is concatenated onto the whole buffer, so the arena is exhausted at about 24 MB received and the program ends outright; a server sending more never gets "response too large".
- evidence: `docs/elements/specs/E84-sized-byte-builder-formerly-alloc-SPEC.md` §6, row S5
- checked:  2026-11-08
- owner:    `memory-discipline/M4` (`E84`), step 4, whose row S5 passes from that step on
- from:     none

### PRB-166 Phase 19's corpus differential runs `prog/prose-lint.prog` past `tools/test/contain.sh`'s memory cap, so the gate reads red at `HEAD`

- state:    FIXED
- author:   unreviewed
- note:     none
- level:    source
- about:    Phase 19 row G9; `tools/test/contain.sh`'s 5,543 MB cap; `prog/prose-lint.prog`
- claim:    A gate's verdict reads the code under test, not the box's memory.
- measured: **2026-11-08**, by `E257` step 2's promotion run: G9's prose-lint ELF over the 303-file corpus is OOM-killed (`oom_kill=2` at the cap); built with `HEAD`'s binary and with the promoted one, both die at 6,000 MB with byte-identical partial output (285 lines). Prose-lint never reclaims (`docs/arcs/memory-discipline-arc.md` requirement 1; its 14.4 GB projection). The cap arrived with `contain.sh` in `1c901ab2`. **FIXED 2026-11-08 at `4791486a`**: G9 runs one prose-lint process per corpus file, so the peak is one file's, about 170 MB for the largest; the sums are the same, since the lint's rows are per file. Phase 19 read 20 passed, 0 failed over 308 files in the full suite under the 2048 MB cap. The arena still never frees; that is M2's, and PRB-176 is this row measured a second time
- evidence: `/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/e257-promote/suite.log`, the probe files beside it
- checked:  2026-11-08
- owner:    `memory-discipline/M2` (`E82`), the scope reset that bounds prose-lint's peak; until it builds, the lane owning `contain.sh` sets the row's cap or its corpus
- from:     none

### PRB-167 `tools/test/contain.sh` is neither dispatched nor declared out, so the registration witness reads red

- state:    FIXED
- author:   unreviewed
- note:     none
- level:    source
- about:    `tools/test/contain.sh`; `tools/test/registration.sh`
- claim:    Every script under `tools/test/` is dispatched by a phase or declares why not.
- measured: **2026-11-08**, by `E257` step 2's promotion run: `contain.sh` is UNWITNESSED, so the base verdict reads G2 bad and G9 `unlisted=1`, and all 16 mutants fail by carrying that token. Committed in `1c901ab2` (2026-11-07) without a registration entry. **FIXED 2026-11-08**: `contain.sh` moved to `tools/contain/contain.sh`. It is harness and judges nothing, so it is neither a gate to dispatch nor a shell entry for the census, whose seed is `tools/test/*.sh` at `b1567cb` under `records/author-calls.md:546`; `tools/test/` holds gates alone again
- evidence: the suite log above
- checked:  2026-11-08
- owner:    the lane that committed `contain.sh` in `1c901ab2`; the fix is a declaration line in `contain.sh` or a census entry
- from:     none

### PRB-168 `hbuf-grow`, `hbuf-snapshot` and `hbuf-from-arr` never run under any gate

- state:    OPEN
- author:   unreviewed
- level:    gate
- about:    `E259`'s 16-bit carrier; Phase 61
- claim:    Every operation an element ships runs under a row that would redden on a wrong result.
- measured: **2026-11-08**, by the `memory-discipline/M14` design: each appears only in a load-refusal fixture (`tools/test/samples/e259/l11`, `l12`, `l13`), so `nb-hbuf-grow`, `nb-hbuf-snap` and `nb-hbuf-from` are never run.
- evidence: `docs/arcs/parts/memory-discipline-M14.md`
- checked:  2026-11-08
- owner:    `memory-discipline/M14` adds a run row for `hbuf-grow`; `memory-discipline/M8` (`E259`) owes run rows for `hbuf-snapshot` and `hbuf-from-arr`
- from:     none

### PRB-169 `bbuf-get` returns a bare `I64` though its load zero-extends a byte, so once `E84` narrows writes a byte slot cannot be copied to a byte slot

- state:    FIXED (in SPEC)
- author:   unreviewed
- level:    element
- about:    `bbuf-get`, `lib/memory/buf.chiral:61`; its lowering `i-bget`, `lib/lowering/upper/lower.chiral:239`
- claim:    A read's type says what the load can return.
- measured: **2026-11-08**, read by the `memory-discipline/M14` design: `E84` narrows `bget` and `bbuf-put` to the byte range but leaves `bbuf-get` at `I64`, so `(bbuf-put … (bbuf-get …))` is refused after `E84`; `M14` narrows `hbuf-get` the same way for its carrier.
- evidence: `docs/arcs/parts/memory-discipline-M14.md`
- checked:  2026-11-08
- owner:    `memory-discipline/M4` (`E84`), by a revisit of its SPEC ⚑ *2026-11-08, `records/memory-discipline.md` MD-16: `E84`'s SPEC narrows `bbuf-get` at step 1 (row V13, mutant MG); fixed in the tree when step 1 lands.*
- from:     none

### PRB-170 `solve-slots` swallows a constructor argument's refusal and reports that the type parameters cannot be inferred

- state:    OPEN
- author:   unreviewed
- level:    kernel
- about:    `solve-slots`, `lib/typing/kernel.chiral:1338`
- claim:    A refusal names the cause.
- measured: **2026-11-08**, by the `checker-core/CK49` design (probe s2c): a constructor applied to an argument of the wrong type refuses with `cannot infer type parameters of bx`, where the cause is a type mismatch in the argument.
- evidence: `docs/arcs/parts/checker-core-CK49.md`, s2c
- checked:  2026-11-08
- owner:    `checker-core/CK50`, opened 2026-11-08
- from:     none

### PRB-171 once `E84` and `E288` are built, `lxb-nb-new`, `-put`, `-get` and `-grow` have no caller and survive only as seven mutants' restore text, which no gate names

- state:    OPEN
- author:   unreviewed
- level:    gate
- about:    `lib/module/loader.chiral`'s `lxb-nb-*`; `E84`'s mutants MB, MB2, MG and `E288`'s MH1 to MH4
- claim:    A definition a gate depends on is named by that gate.
- measured: **2026-11-08**, by `E288`'s SPEC: a cleanup deleting the four defs would make seven mutant compilers fail to build, red for a reason no row states.
- evidence: `docs/elements/specs/E288-hbufs-16-bit-stores-proven-SPEC.md`; `docs/elements/specs/E84-sized-byte-builder-formerly-alloc-SPEC.md`, its last ⚑ note
- checked:  2026-11-08
- owner:    `memory-discipline/M14` (`E288`), whose gate adds a row asserting the four defs present while any mutant restores them
- from:     none

### PRB-172 a constructor given the wrong number of arguments reports that its type parameters cannot be inferred

- state:    OPEN
- author:   unreviewed
- level:    kernel
- about:    `con-with-targs`, `lib/typing/kernel.chiral:1284`; `con-check`, `:1292`
- claim:    A refusal names the cause.
- measured: **2026-11-08**, by the `checker-core/CK50` design: `(bx)` refuses with `cannot infer type parameters of bx`, because slots are solved before the argument count is compared; when a slot is solved the arity refusal appears (`(b2 h2)`).
- evidence: `docs/arcs/parts/checker-core-CK50.md`, probes t10 and H1
- checked:  2026-11-08
- owner:    `checker-core/CK52`, opened 2026-11-08
- from:     none

### PRB-173 after `E288`, six Phase 61 load-refusal fixtures hold two wrong declarations, and their verdicts rest on the loader refusing the first it meets

- state:    OPEN
- author:   unreviewed
- level:    gate
- about:    `tools/test/samples/e259/` fixtures L9 to L13 and L23
- claim:    A refusal fixture holds one fault, so its verdict names that fault whatever order the loader checks in.
- measured: **2026-11-08**, by `E288`'s SPEC audit: each declares `hbuf-new` at today's text after its subject; once `E288` narrows `hbuf-new`, that line is a second wrong declaration, and the pinned names hold only because the loader refuses in declaration order (the `M14` design's probes o1, o3).
- evidence: `docs/elements/specs/E288-hbufs-16-bit-stores-proven-SPEC.md` §6
- checked:  2026-11-08
- owner:    `memory-discipline/M14` (`E288`), whose step 1 rewrites the six fixtures' trailing declarations to the narrowed text
- from:     none

### PRB-174 `check-con-args`'s arity refusal can never fire, and would report with no subject if it did

- state:    OPEN
- author:   unreviewed
- level:    kernel
- about:    `lib/typing/kernel.chiral:1303`
- claim:    A refusal in the kernel is reachable, and names its subject.
- measured: **2026-11-08**, read by the `checker-core/CK52` design: the count check before it already excludes the case, so the arm is dead; it builds its reason with `subj-none`. `tools/test/arity.sh:16-17` also cites `check-tcon` at `:1042` and `con-check` at `:1097`, now `:1231` and `:1287`.
- evidence: `docs/arcs/parts/checker-core-CK52.md`, H1, H2
- checked:  2026-11-08
- owner:    `checker-core/CK52`, whose build removes the dead arm or names why it stays, and re-points `arity.sh`'s header ⚑ *Twin, found by `CK52`'s DESIGN audit (H3): `check-tparams` has the same dead arm with `subj-none` at `kernel.chiral:1246`, behind `check-tcon`'s count; `CK52` takes it the same way.*
- from:     none

### PRB-175 `CHIRALITY_COMPILE` does not reach the children a judge spawns through `gj-run-argv`, so Phase 12 runs the promoted compiler under a candidate

- state:    FIXED
- author:   unreviewed
- note:     none
- level:    source
- about:    `prog/gate-test-floor.chiral:173`, `:178`; `lib/evidence/gate-judge.chiral:168`
- claim:    `tools/test/test-floor.sh:22-24`: each fixture is built through `bin/chirality`, so `CHIRALITY_COMPILE` puts the compiler under test beneath every row.
- measured: **2026-11-08**, met by `E7`'s step 1 build (`records/checker-core.md` CK-14): run through `tools/test/run-tests.sh` with `CHIRALITY_COMPILE` naming the candidate, Phase 12's rows were built by `bin/chirality-bin`, the promoted binary, so the three moved fixtures read against the old checker; Phase 12 was measured after promotion instead. The judge spawns `bin/chirality compile` and `check` through `gj-run-argv`, and the variable does not reach that child, which reads `bin/chirality:56` and falls back to `bin/chirality-bin`. True at the base, `b6a0dae0`, before `E7`. Which other judges spawn a compiler the same way, and whether the cause is the spawn's environment or the front end's export, was not measured here. RE-MEASURED 2026-11-18: the cause is the spawn's environment, the child's envp `[NULL]` (`docs/arcs/parts/baseline-alignment-AL11.md` probe P1), and Phase 12 alone among the judges spawns `bin/chirality` naming no compiler. **Fixed by `E313`**: `tools/test/test-floor.sh` hands a `compiler` line and the judge writes `CHIRALITY_COMPILE` into each child's `/bin/sh` command, the bounded run keeping its empty envp. Under a stub candidate exiting 1, Phase 12 reads 3 passed, 42 failed, every run, reject and punch row red; under the promoted binary 45 passed, 0 failed. The judge without the prefix reads every such row green again under the same stub, and rows S1 and S2 catch it (mutant M-ENV, run in the phase).
- evidence: `records/checker-core.md` CK-14, deviation 2; `tools/test/test-floor.sh:22-24`; `bin/chirality:56`; `tools/test/run-tests.sh:48`
- checked:  2026-11-18
- owner:    `baseline-alignment/AL11`, `E313`, built 2026-11-18; was `baseline-alignment/AL1`, witnessed by `AL10`, homed 2026-11-18 by the minor-hole triage as a soundness hole; was none. The harness's honesty class, beside `records/unit-lane.md:20` (two phases that never read `CHIRALITY_COMPILE`, repaired at `948b64f`)
- from:     none

### PRB-176 the matcher suite's corpus check needs about 5.8 GB, because the lint binary holds every byte it reads and its corpus has tripled

- state:    FIXED
- author:   unreviewed
- note:     none
- level:    source
- about:    `tools/test/matcher.sh`, the G9 check and the M11 mutant run beside it; `prog/prose-lint.prog`
- claim:    `tools/test/matcher.sh:62-64`: G9 runs `prose-lint.prog` over "the 80 files below", and the suite finishes in seconds.
- measured: **2026-11-08**, under `tools/test/contain.sh -m 1024`: the built `prose-lint.prog` peaks at 24 MB on 5 corpus files (33 KB), 251 MB on 20 (353 KB), and passes 1024 MB on 40 (1.3 MB), about 700 bytes held per byte read. The corpus `docs/arcs docs/decisions docs/definitions` is 308 files, 8.2 MB, against 93 files at `d3ab4d39` when the gate was written, so one run needs about 5.8 GB and G9 makes two. The suite died at G9 on 2026-11-07 with the whole VM, under a cap of free memory less 1536 MB. The arena never frees (`records/author-calls.md:749`), so the growth is the language's, and the gate's input is unbounded. **FIXED at `4791486a`, and a duplicate of PRB-166**, written before that row was read
- evidence: the three slice runs above; `build/suite-full.log`, which ends at the G9 banner; `tools/test/matcher.sh:460`, `:521`, `:545`
- checked:  2026-11-08
- owner:    none. Freeing is `memory-discipline` M2; the gate's corpus size is the harness's
- from:     none

### PRB-177 `nb-poll` takes its entry count unrelated to its cell, so a checked program hands the kernel a count past the cell and `poll` writes `revents` into the neighbouring cells

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    source
- about:    `lib/ports/sock.port:74`; `nb-sys-poll`, `lib/lowering/tal/sys.chiral:308-312`; `lib/lowering/tal/crossing-wraps.chiral:24`
- claim:    A program that passes every check stays inside its buffers (PRB-147's claim, here at the extern seam).
- measured: **2026-11-08**, `bin/chirality check` under `tools/contain/contain.sh -m 1024 -t 900` prints OK (rc 0, peak 13 MB) on `(import "ports/sock") (def compile-main (=> I64 I64) (lam (n) (nb-poll (str->bytes "") 64 0)))`. The extern is `(=> Bytes I64 I64 I64)` with no refinement tying the count to the cell's length, and `nb-sys-poll` passes the cell's payload pointer and the count straight to syscall 7 (`ti-bptr 3 0`, `ti-sys 4 7`). `poll` reads `nfds` eight-byte entries and writes each one's `revents` at its bytes 6 and 7, so a count past `len / 8` writes past the cell into whatever the bump arena placed next, value cells and byte cells alike. Not run; the write is `poll`'s documented contract. The shipped caller sizes the cell to the count (`lib/runtime/poll.chiral`, `build-pollfds`), so the route is open to any program and taken by none in the tree. Found by the class 4 revisit of `memory-discipline/M3` (`records/memory-discipline.md` MD-17), where it is one of the routes by which an overrun reaches a freed cell's link.
- evidence: the probe text above, kept at the session scratchpad as `m3r/p1-poll-overrun.prog`; `lib/ports/sock.port:72-74`; `lib/lowering/tal/sys.chiral:308-312`; `lib/lowering/tal/crossing-wraps.chiral:24`
- checked:  2026-11-08
- owner:    `memory-discipline/M16` (`E298`, the memopts lane), homed 2026-11-18 by the minor-hole triage as a soundness hole; was none. Candidates: a refinement on the extern relating the count to the cell, as `sock-recv` refines its count (`lib/ports/sock.port:69`), or the wrapper clamping it to `len / 8`
- from:     none

### PRB-178 `E266`'s audited SPEC moves every image and carries no step for Phase 25's base revision or Phase 61's `Q`, two image pins beside `corpus.tsv`

- state:    FIXED (in SPEC)
- author:   unreviewed
- note:     none
- level:    element
- about:    `docs/elements/specs/E266-tail-call-past-argument-registers-SPEC.md` step 2 and §4; `tools/test/apply-word.sh:147`; `prog/gate-region-buffer.chiral:331`
- claim:    `E266`'s SPEC re-records `tools/test/samples/e39/corpus.tsv` "since every ELF's bytes move with the stub" and expects the suite green beside its baseline.
- measured: **2026-11-08**, by reading at `6a955832`, no run. Two more gates pin an image. Phase 25's R6 compares the fixture's ELF under the binary at `E185_BASE_REV` with the compiler under test byte for byte (`tools/test/apply-word.sh:206-216`), and its default has moved seven times, each to the commit holding a promoted binary that moved every image (`:371-382`). Phase 61's `Q` pins the sha256 of `q_no_buffer`'s ELF (`prog/gate-region-buffer.chiral:309`, `:331`). `E273` step 2 (`4d82c946`) moved all three for one native-lib change. `E266`'s SPEC names neither pin, so its step 2 meets Phase 25 and Phase 61 red with no planned move. `E265`'s SPEC carried the same gap in its draft ("No other gate pins an image hash") and its audit fixed it there
- evidence: `docs/elements/specs/E266-tail-call-past-argument-registers-SPEC.md:183-185`, `:304-305`; `git show 4d82c946 --stat`; `docs/elements/specs/E265-transparent-one-field-type-single-SPEC.md` §6
- checked:  2026-11-08
- owner:    `E266`, a `revisit` of its SPEC with this row as the trigger: re-pin `Q` from its candidate in step 2 and move `E185_BASE_REV` to the promoting commit in a following commit, as `E265`'s steps 1 and 2 now do. Whichever of `E265` and `E266` lands second moves both over the first ⚑ *2026-11-08, `records/emitted-speed-arc.md` ES-09, this revisit: `E266`'s SPEC re-pins `Q` from the candidate in step 2 and moves `E185_BASE_REV` to step 2's commit in step 3, its order paragraph stating either order with `E265`; fixed in the tree when step 3 lands.*
- from:     `E265` SPEC audit

### PRB-179 `E84`'s audited SPEC adds an `Alloc` hook site and carries no step for `E268`'s grid when `E268` lands first, so its step 2 meets Phase 91 red

- state:    FIXED (in SPEC)
- author:   unreviewed
- note:     none
- level:    element
- about:    `docs/elements/specs/E84-sized-byte-builder-formerly-alloc-SPEC.md` step 0, step 2 (`:336-341`, `:355-356`) and §4 (`:719-721`); `docs/elements/specs/E268-allocation-grid-every-alloc-instance-SPEC.md` §3 step 0, §4 row K, §6
- claim:    `E84`'s SPEC expects *"every other phase as the baseline"* after each step, and its step 0 names `E82`, `E262`, `E266`, `E270`, `E283` and `E284` as possibly landing first, never `E268`.
- measured: **2026-11-08**, by reading at `3c99f70c`, no run. `E84` step 2 adds `((alo-room disc) m dst len)` to `emit-instr`. `E268`'s row K counts the `((alo-` sites in `emit-core.chiral` against the hook instructions its two subject roots hold, 4 after `E82`, so with `E268` built first `E84`'s step 2 commit reads 5 and Phase 91 goes red. The two builds are ordered either way (`E268` §2, the build order). `E268`'s step 0 carries the `E84`-first order as its addendum; the `E268`-first order has no carrier. ⚑ *The minimum side too, measured by `CK37`'s design: `(refine I64 (< -9223372036854775808))` checks at 5.*
- evidence: `docs/elements/specs/E268-allocation-grid-every-alloc-instance-SPEC.md` §3 step 0's addendum and §6's join table; `lib/lowering/mach/emit-core.chiral:155`, `:167`
- checked:  2026-11-08
- owner:    `E84`, a `revisit` AMEND of its SPEC with this row as the trigger: step 0 records whether `run_phase 91` is registered and re-takes `E268`'s roots' and judge's needles; step 2, in the commit that adds `alo-room`, takes `E268`'s addendum (both roots gain `(t-seq (ti-broom 6 2) …)` at `nregs` 7, both goldens gain line 7 and read `enter nregs=7`, K wants 5, A0 and B0 want 10 lines, 27 rows, M-MACH's set runs to `A10`); §4 expects Phase 91 green after step 2. `E83`'s re-SPEC after MD-17 carries the same join for its three arms. ⚑ *2026-11-08, `records/memory-discipline.md` MD-18, this revisit: FIXED in SPEC. `E84`'s step 0 records whether `run_phase 91` is registered and re-takes the census at 4 and `E268`'s roots', judge's and front end's texts; its step 2 makes `E268`'s addendum edits in the commit that adds `alo-room` and lands the three files; §4 expects Phase 91 green after every step, 27 rows from step 2. Fixed in the tree when `E84`'s step 2 lands in that order.*
- from:     `E268` SPEC audit

### PRB-180 `nb-pool-read` checks its offset from below and never its length, so a negative length passes the bounds check and the read runs past the pool

- state:    FIXED (in SPEC)
- author:   unreviewed
- note:     none
- level:    source
- about:    `nb-pool-read-t`, `lib/lowering/tal/sys.chiral:1260-1263`; `lib/ports/pool.port:30`; `lib/lowering/tal/crossing-wraps.chiral:52`
- claim:    A program that passes every check stays inside its buffers (PRB-147's claim, here at the extern seam).
- measured: **2026-11-08** at `76bde4df`, two probes compiled by `bin/chirality` (promoted `chirality-bin` sha256 `bb9240af0174b3a6…`, contained, rc 0) and run under `tools/contain/contain.sh -m 1024 -t 60`. Each creates a 4,096 B pool, prints `before`, and calls `pool-read` with a length computed as `(- 0 k)`: offset 8,192 with length -4,096, and offset 0 with length -1. Both print `before` and die of `SIGBUS`, exit 135. `pool-read`'s length is an unrefined `I64` (`lib/ports/pool.port:30`), and the wrapper's two arms exit on `off < 0` and on `size < off + len` (`sys.chiral:1263`); with `len` negative the second passes for any `off <= size - len`. Read from source alone, with no run: the success arm then allocates `ti-bnew` of the negative length, whose bump moves the heap cursor below its start (`lib/lowering/x64/mach.chiral:691-701`, `x-gbnw`), and `nb-copy` counts its length down to 0 and never meets 0 from below (`lib/lowering/tal/bytes.chiral:60-76`), so it reads from `base + off` and writes past the new cell until a fault. Every caller in the tree passes a non-negative length (`lib/protocol/grid.chiral:194`, `prog/scriba/samples/t4_grid.prog:22`, `tools/test/samples/e120_pool_roundtrip.prog:25`, `tools/bench/neuron-loop.sh:59`, `:70`), so the route is open to any program and taken by none. Found by `E267`'s SPEC run, the attack-position sweep of Shard 6 (CWE 839, `CVCWECSV:675`).
- evidence: the probes, kept at the session scratchpad as `e267/neg.chiral` and `e267/neg1.chiral`; `lib/lowering/tal/sys.chiral:1263`; `docs/elements/specs/E267-pool-read-returns-bytes-alone-SPEC.md` §4, the attack position
- checked:  2026-11-08
- owner:    `E267`, assigned 2026-11-08: the element already rewrites `nb-pool-read`, so its SPEC audit adds the refusal of a negative length with a gate row and a mutant. `E267` edits `nb-pool-read` and keeps its bounds arms, as its design settles (`docs/arcs/parts/emitted-speed-X14.md`, §5 question 3). Candidates: a third arm exiting on `len < 0` in the wrapper, or a refinement on the extern's length as `sock-recv` refines its count (`lib/ports/sock.port:69`)
- from:     none

### PRB-181 `nb-pool-write` compares its size with `off + len`, which wraps, so an offset near the top of `I64` passes the bounds check and the write runs at an address past the pool

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    source
- about:    `nb-pool-write-t`, `lib/lowering/tal/sys.chiral:1226-1248`; `lib/ports/pool.port:27`
- claim:    A program that passes every check stays inside its buffers (PRB-147's claim, here at the extern seam).
- measured: **2026-11-08** at `4082413a`, one probe compiled by `bin/chirality` (promoted `chirality-bin` sha256 `bb9240af0174b3a6…`, contained, rc 0) and run under `tools/contain/contain.sh -m 1024 -t 60`. It creates a 4,096 B pool, prints `before`, and writes the one byte of `(str->bytes "A")` at offset 9,223,372,036,854,775,807, computed by a helper. It prints `before` and dies of `SIGSEGV`, exit 139; the honest exit of the size arm is 234. The wrapper exits on `off < 0` and on `size < off + len` (`sys.chiral:1237-1248`); `off + len` wraps to a negative word, the second test reads false, and `nb-copy` writes at `base + off`. Read from source alone, with no run: `len` is a `Bytes` length and non-negative, so the wrap needs `off` within `len` of 2^63, and `base + off` then lands outside the canonical user half on x86-64, which is why the probe faults and writes no mapped byte. `E267`'s SPEC audit found it beside the same wrap in `nb-pool-read`, which `E267` closes by comparing `size - off < len` (that SPEC §2, the length's refusal).
- evidence: the probe, kept at the session scratchpad as `e267/wrapw.chiral`; `lib/lowering/tal/sys.chiral:1243`; `docs/elements/specs/E267-pool-read-returns-bytes-alone-SPEC.md` §4, the attack position
- checked:  2026-11-08
- owner:    `E267` (FIXED in SPEC), assigned 2026-11-08 by the session: the SPEC's step 1 rewrites `:1243-1244` to `size - off` and `room < len`, with gate row R11 and mutant M-WRAPW (`docs/elements/specs/E267-pool-read-returns-bytes-alone-SPEC.md` §3, §4)
- from:     none

### PRB-182 a refusal prints a control byte from the source raw, so a checked file writes escape sequences into the terminal that runs `bin/chirality check`

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    source
- about:    the reader's atom end, `lib/surface/sexp.chiral:72-78`; `dg-msg`'s subject names on every `load: ` line (`lib/lowering/compile-front.chiral:514`); `pp-esc1`, `lib/surface/pretty.chiral:259-266`
- claim:    A diagnostic is evidence a person reads (`lib/typing/diag.chiral:538-542`); [[banks/attack-position]] Shard 3 lists the terminal among the interpreters that read output (`docs/banks/attack-position.md:97-103`).
- measured: **2026-11-08** at `f05fa943`, one `bin/chirality check` (contained, 1024 MB) over a file holding `(def g I64 zz` ESC `[2Jzz)`: stderr reads `load: unknown name zz\033[2Jzz`, byte 27 raw (`od -c`). The reader ends an atom at whitespace, `(`, `)`, `"` and `;` alone, so a name holds any other byte, and the refusal prints the name as read. Read from source, no run: `pp-quote` escapes newline, tab, `"` and `\` and passes every other byte (`pretty.chiral:259-266`), so a string literal printed through `dg-doc` carries control bytes as well, on no live path today (`dg-doc` has no caller under `lib` or `prog`). Related, same probe session: a source global can be named `#elided` (`(def #elided I64 1)` checks `OK`), so the `#i` fallback and `E278`'s `#unresolved` (`docs/elements/specs/E278-stuck-case-own-neutral-unresolved-SPEC.md:72`) print as text a source name can spell. CWE 150 (`CVCWECSV:128`), 117 (`:100`), 116 (`:99`); [[bug-classes]] holds no row for 150. Found by `checker-core/CK51`'s position sweep.
- evidence: `docs/arcs/parts/checker-core-CK51.md` §5a and §7, probes x and h, sources at the session scratchpad `ck51/p/esc.chiral`, `ck51/p/hash.chiral`
- checked:  2026-11-08
- owner:    `checker-core/CK53`, opened 2026-11-08 from this entry; before that: none. Shard 3 of [[banks/attack-position]] is unswept; its sweep, by the orchestrating session, decides the home: refusal of control bytes in a name at the reader, or neutralization at every egress of a diagnostic ⚑ *Two more routes measured by `CK53`'s design: the shell resolver prints an import key raw (`bin/chirality-resolve.sh:227`), and a string literal's newline in a row item forges a whole line, `chirality check: g.chiral OK`, through `sexp-brief` (`lib/surface/parse.chiral:463`).*
- from:     `checker-core/CK51` design

### PRB-183 the comparison walks a shared value unshared, so a type built by `let` in a type index costs `2^N` time to check against itself

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    source
- about:    `conv` and `conv-struct` in `lib/typing/kernel.chiral`; `ensure-escapes`' `quote-val`, `kernel.chiral:1456`
- claim:    A checked program's check terminates in time the user can wait for; requirement 3 of [[arcs/checker-core-arc]] (`docs/arcs/checker-core-arc.md:155`).
- measured: **2026-11-08** at `f05fa943`, `bin/chirality check` contained at 1024 MB. `(data Tr () (lf) (nd (l Tr) (r Tr)))`, `(data T ((p Tr)) (mk-t (v I64)))`, an extern of type `(T aN)` with `aN` from `(let (a1 (nd a0 a0)) …)` nested `N` deep, checked as `(T aN)` written again: `OK` in 0.47, 0.74 and 2.56 s at `N` 20, 22, 24, 14 to 18 MB; at `N` 40 stopped after 428 s of CPU at 2 MB resident. Forming the type alone is `OK` at 15 MB. The value is one cell per level, and no identity test on values exists under `lib/prelude` or `lib/typing`, so the comparison visits `2^N` nodes. Read from source, no run: `ensure-escapes` quotes every branch-inferred type on success paths, so a branch whose type holds such a value quotes `2^N` nodes in memory. The refusal's read-back of the same value is `checker-core/CK51`'s (`docs/arcs/parts/checker-core-CK51.md` §3). ⚑ *`CK37`'s design measured 30 closed shared lets (1.6 KB) at 137 s, and an open-variable variant at 2.49 s at 24 levels, which constant folding cannot reach.*
- evidence: `docs/arcs/parts/checker-core-CK51.md` §7, probes s20 to s40; sources at the session scratchpad `ck51/p/sn20.chiral` to `sn24.chiral`, `ck51/p/d0s.chiral`
- checked:  2026-11-08
- owner:    `checker-core/CK54`, opened 2026-11-08 from this entry; before that: none. A checker-core row is owed, for the comparison and the judgment's own quote, where a budget cannot stand since it would change a verdict
- from:     `checker-core/CK51` design

### PRB-184 a refusal's read-back cut inside a list of arms, row entries or refinement atoms leaves no marker, so a term whose last part is that list prints as complete

- state:    FIXED (in SPEC)
- author:   unreviewed
- note:     none
- level:    source
- about:    the design's elision rule, `docs/arcs/parts/checker-core-CK51.md:120-124`; `rb-arms`, `rb-ents`, `rb-vents`, `rb-ratoms` and `rb-catoms` in `docs/elements/specs/E292-refusals-read-back-spends-weight-SPEC.md` §3 step 1
- claim:    A diagnostic is evidence a person reads (`lib/typing/diag.chiral:538-542`); an elided output is marked so a reader does not take it for the whole term ([[banks/attack-position]], CWE 116 in `docs/arcs/parts/checker-core-CK51.md` §5a).
- measured: **2026-11-08** at `318bcf24`, read from source, no run: `E292` is unbuilt. The design's rule ends a list of terms after one marker and any other list at its end with none. `E292`'s row W8, a got Pi whose codomain is a case with one arm of 100,000 pattern variables, reads back as the case with its scrutinee and no arm, which `pp-term` prints as `case` over its scrutinee and nothing after it (`lib/surface/pretty.chiral:348-354`): nothing in the printed refusal says an arm was dropped. The same holds for a refinement whose atoms are cut and for a row whose entries are cut when its variable list is empty, whenever no later position of the term is read.
- evidence: `docs/elements/specs/E292-refusals-read-back-spends-weight-SPEC.md` §4 row W8 and §5
- checked:  2026-11-08
- owner:    a `revisit` of `docs/arcs/parts/checker-core-CK51.md` with `E292`'s SPEC as trigger, opened 2026-11-08 from this entry; before that: none. ⚑ *2026-11-08, `records/checker-core.md` CK-17, this revisit: FIXED in SPEC. The design's rule (`docs/arcs/parts/checker-core-CK51.md:122-124`) ends a cut list of arms, row entries or atoms in one element whose term is the marker `(t-global "#(elided)")` and whose name, where it has one, is `#(elided)`; `E292`'s step 1 builds it as `rb-cut-arms`, `rb-cut-ents` and `rb-cut-atoms` in `rb-arms`, `rb-vents`, `rb-ents`, `rb-catoms` and `rb-ratoms`, with rows W9, W10A, W10B, W11A and W11B asserting the marker on a cut list of each kind and MB9a to MB9c, each list marker dropped, reddening them (`docs/elements/specs/E292-refusals-read-back-spends-weight-SPEC.md` §3 step 1, §4). Fixed in the tree when `E292`'s step 1 lands.*
- from:     `E292` SPEC

### PRB-185 rendering a `Doc` to text costs time and memory quadratic in the text, so a refusal that fills `E292`'s budget cannot be shown under 1024 MB

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    source
- about:    `str-join` (`lib/prelude/string.chiral:215-222`) and `su-pad-go` under `str-pad` (`:202-213`), reached through `nl-indent` and `doc->str` (`lib/prelude/doc.chiral:176-177`, `:190-192`); every caller of `doc->str`, `dg-doc` (`lib/typing/diag.chiral:598-616`) among them
- claim:    `checker-core/CK51` bounds a refusal's evidence "on every path, shown or dropped" (`docs/arcs/parts/checker-core-CK51.md:4`) and reads `dg-doc`'s printed text as linear in the budget but for the binder prefix (`:135-138`); an unknown program can bomb the checker (`docs/arcs/unknown-program-arc.md:71`, `:108`).
- measured: **2026-11-08** at `04b7c1dc` (`lib/` and `bin/` as at `318bcf24`), probes compiled by `HEAD`'s `bin/chirality-bin`, each run contained at 1024 MB; an empty ELF's run takes 0.27 s, inside every time below. `str-join ""` over 8192 pieces of 10 bytes: 642 MB peak, 5.2 s. `str-pad "" i " "` for each even `i` to 1000: 83 MB. `pp-term-doc` of a `t-tcon` over 4096 `t-global`s: 3 MB; the same through `doc->str 80`, 48 KB of text: 389 MB, 3.9 s. A `t-con` nested `D` deep through `doc->str 80`: 294 MB at `D` 400, 568 MB at 500, killed at the cap at 800. `E292`'s witness over its threaded kernel (`docs/elements/specs/E292-refusals-read-back-spends-weight-SPEC.md` §2 K1), one row per run: W2 exit 0 in 2.0 s at 208 MB, W3 2.9 s at 266 MB, W11B 2.7 s at 289 MB, W6 1.0 s at 70 MB, W11A killed at the cap after 8.8 s; the other nine rows under 0.3 s and 5 MB. The cause, read from source: `str-join` is a right fold of `str-cat`, so each piece copies the text after it and `P` pieces of `S` bytes allocate about `P·S` bytes; `su-pad-go` grows an indent one `str-cat` per byte, `i²/2` bytes for an indent of `i`, once per broken line, and each form nests its children by 2 (`lib/surface/pretty.chiral:66`, `:79`), so a term `D` deep costs about `D³` bytes. Under `E292`'s budget a got of weight 3 per level reaches `D` about 1360. Read from source, no run: an extern typed `(T (s (s … (z))))` 800 deep is about 3 KB of source. No live path reaches it: `dg-doc` has no caller under `lib` or `prog`.
- evidence: `docs/elements/specs/E292-refusals-read-back-spends-weight-SPEC.md` §6; sources and scripts at the session scratchpad `a292/t/probe/` and `a292/rows.sh`
- checked:  2026-11-08
- owner:    `checker-core/CK55` (`docs/arcs/parts/checker-core-CK55.md`), built after `E84`'s builder and before `E292`; a live path reaches it: `peel-pp` (`lib/lowering/compile-front.chiral:280`) prints a dropped def's type through `doc->str 1000`, and `bin/chirality compile` of a 2628-byte source whose phantom type argument nests a type application 600 deep is killed at the 1024 MB cap (400 deep: 369 MB, 2.6 s), measured 2026-11-08 at `c0eb64c9`; FD-179 holds the prior art
- from:     `E292` SPEC audit

### PRB-186 `E83`'s side store bounds the free to `[heapbase, heapptr)` and never checks the base, so an overrun that rewrites a live cell's pointer to a linear value turns the free and the next pop into a write anywhere in the region

- state:    FIXED (in SPEC)
- author:   unreviewed
- note:     none
- level:    element
- about:    `memory-discipline/M3` (`E83`) §11, Shape F: the bound `heapbase <= cell < heapptr` on the free and the reuse, and the claim that an overrun into a live cell keeps its own reach (§9.6 row 4, §9.5 question 6, §11.2's last column)
- claim:    Under the ruling at `records/author-calls.md:751`, as `E83`'s SPEC scopes it to the free and the reuse (`docs/elements/specs/E83-alloc-reuse-static-free-reuse-SPEC.md:49-52`), Shard 5's classes 3 and 4 hold by construction, and §11.3 chooses F over G because G leaves a controlled overrun a write to any live cell of the region.
- measured: **2026-11-08** at `f0865d01`, read from the design and `lib/`, no run; `E83` is unbuilt. A value cell holding a pointer to a linear value (the SPEC's `Ln`, `(lc (k I64) (1 t Ln))`) shares the bump cursor with byte cells (`lib/lowering/x64/mach.chiral:518`, `:693`), so the overrun class of PRB-147 (16-byte cell, 4,000 bytes written, exit 65) reaches its pointer. The field is linear and is consumed, so a case frees the forged base: the bound admits any address inside the arena, the free zeroes `k + 1` words there (before the mark compare, so below the mark too) and lists it at or above the mark, and the next pop of the class writes a constructor's tag and fields there. A forged base equal to a listed cell links it to itself, and every later pop returns it. A base just below `heapptr` has its zero run up to `8k` bytes past it. Without the free a rewritten pointer only reads, since a value cell is written at allocation alone (`mach.chiral:524`). This is G's exposure reached through the pointer in place of the link.
- evidence: `docs/arcs/parts/memory-discipline-M3.md` §12; §11.2, §11.3; `lib/lowering/x64/mach.chiral:518`, `:524`, `:693`; PRB-147; `.planning/sources/FMHMREADME.txt:373-374`, `:420` (hardened_malloc's slot bitmap and its deterministic invalid-free detection, the pin FD-178 reads)
- checked:  2026-11-08
- owner:    `memory-discipline/M3`, `element-design` on question 6 again: an allocation mark for the exact base and class in the side store, written at each linear allocation and replaced by the link at the free, or the route named a limit held by bounds; the design's DESIGN audit is BLOCKED on it. ⚑ *2026-11-08, `docs/arcs/parts/memory-discipline-M3.md` §13, this re-run: designed, the allocation mark. The side store's slot holds `(c << 16) | (t << 7) | (k << 1) | 1` for each live cell of a reclaimed linear type, written at every such allocation (`ti-conl`'s pop and bump, a refused reuse's fallback, the hand-TAL port records, `E82`'s rebuilt survivors) and consumed at the free; the free and the reuse admit a base only on its own mark and the pop only a slot holding a link or 0, each refusal exiting 233 through `lin-refuse` before any store; `E82`'s `scope zero` clears its span's slots. Residual: a pointer rewritten to another live cell of the same type and field count. Fixed in design when the DESIGN audit passes §13; `E83`'s re-SPEC carries §11.4.* ⚑ *2026-11-08, `records/memory-discipline.md` MD-19, this `revisit` of `E83`'s SPEC: FIXED in SPEC. The design's §14 passed §13 with the refusal at exit 3, since 233 is `-ENFILE`. `docs/elements/specs/E83-alloc-reuse-static-free-reuse-SPEC.md` now builds Shape F with the allocation mark: §2's free, pop and reuse rows run the bound and the mark before every store and jump to `lin-refuse`, `exit_group` at 3; `ti-conl`, `ti-conm`, `ti-reuse`'s fallback, the hand-TAL builders through `lin-hand-builds` and `E82`'s copy write the mark; each reset's `lin clear` clears its span's slots; rows V5 to V13 with mutants MV5 to MV14 gate the forged base, the second free, another type, an interior address, a rewritten tag, a stale base after a reset, a copy survivor, a mark in a listed slot and a reuse outside `lu`. Fixed in the tree when `E83`'s step 1 and step 2 land.*
- from:     `memory-discipline/M3` DESIGN audit of §11

### PRB-187 erase reads a case's data type by constructor name, so where two loaded types share a constructor `E83`'s free checks a legitimate cell against the wrong type and class

- state:    FIXED (in SPEC)
- author:   unreviewed
- note:     none
- level:    element
- about:    `memory-discipline/M3` (`E83`) §13.3, the type index `t` and class `k` the free and the reuse check; `lib/lowering/tal/erase.chiral:64-67` (`dname-of`), `:79-83` (`boxed-of`), `:211-215` (`ctor-tag` at a constructor)
- claim:    The free at a boxed case of a linear type checks the scrutinee's own allocation mark: `t` from `lu`'s order and `k` from `DCtor`'s declared count (§13.3, the encoding), the case's type read as the SPEC's target row reads it, *"the data type is the first branch's"* (`docs/elements/specs/E83-alloc-reuse-static-free-reuse-SPEC.md:73`).
- measured: **2026-11-08** at `feb69bb1`, compiler sha256 `05e5a73390ca…`, each run under `contain.sh` at 1024 MB. A case arm carries only its constructor's name (`lib/surface/syntax.chiral:40`, `lib/lowering/tal/ssa.chiral:42`), and `dname-of` returns the first type in the signature's data list that declares it, a list `sig-add-data` keeps most recent first (`lib/module/loader.chiral:95-96`). `SockPairR` declares `sp-ok` at 2 fields (`lib/ports/sock.port:38-39`) and `SpawnRes` at 1 (`lib/runtime/proc.chiral:67-68`); among the linear types under `lib/` this is the one shared pair. A program importing `ports/ports` then `runtime/proc`, casing `socketpair`'s result and closing both sockets, loads and exits 42; with the two imports swapped, the load refuses it, `sp-err checked against a different data type`, as PRB-121 found for `st`. So in the order that loads, erase resolves `sp-ok` to `SpawnRes` while the kernel typed the scrutinee `SockPairR`. Under §13 that free checks `SpawnRes`'s index at class 1 against a `SockPairR` cell and exits 3 on a legitimate run; under §11 it zeroed 2 of the cell's 3 words and listed a 3-word cell on class 1's list. Today's tags agree only because both types order `sp-ok` before `sp-err` (`ctor-tag` also ignores the `dn` that `i-con` carries).
- evidence: re-runnable: `printf '(import "prelude/prelude")\n(import "ports/ports")\n(import "runtime/proc")\n(def compile-main (=> I64 I64) (lam (n) (case (socketpair unit) ((sp-err m) 1) ((sp-ok a b) (case (sock-close a) (unit (case (sock-close b) (unit 42))))))))\n' > /tmp/spok.prog && bin/chirality run /tmp/spok.prog` exits 42, and with the two `ports` and `proc` lines swapped the load refuses; `lib/lowering/upper/lower.chiral:183-191`, `:397-407` (`tail-case` holds the scrutinee's `tt-data` type and drops it at `tt-case`); `docs/arcs/parts/memory-discipline-M3.md` §14
- checked:  2026-11-08
- owner:    `memory-discipline/M3`, `E83`'s re-SPEC: the free's and the reuse's `t` and `k` come from the scrutinee's data type as `tail-case` resolves it, carried to erase, and `lu` takes every linear type declaring a shared arm name (§13.3 and §11.4, the audit's FIXes); gate V15 with mutant MV17. Fixed in design; the row closes when `E83` builds it. The tag half, `ctor-tag` by name at a constructor, holds by coincidence for every shared name under `lib/` today and has no owner. ⚑ *2026-11-08, `records/memory-discipline.md` MD-19, this `revisit` of `E83`'s SPEC: FIXED in SPEC. `docs/elements/specs/E83-alloc-reuse-static-free-reuse-SPEC.md` §2's case's type row gives `tt-case` a `(dn (Maybe Str))` that `tail-case` and `build-outline` set from the scrutinee's own `tt-data` type, `none` where `case-sty` recovered it by an arm's name; erase frees and reuses only at `some dn`, `t` and `k` read from it; `lu` takes every linear type declaring a shared arm name; row V15 with mutant MV17 gates it, and V14 with MV15 and MV16 the pop's and the bump's marks. Fixed in the tree when `E83`'s step 1 lands. The tag half is measured live in PRB-188: a program's own type that shares a port record's constructor name misroutes its case today.*
- from:     `memory-discipline/M3` DESIGN audit of §13

### PRB-188 erase reads a constructor's tag and a case's boxedness by constructor name, so a checked program that declares a constructor a port record also names runs the wrong arm of its case over that record

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    source
- about:    `lib/lowering/tal/erase.chiral:59` (`ctor-tag`), `:65` (`dname-of`), `:80` (`boxed-of`), `:211` (`i-con`'s arm, which carries `dn` and reads the tag by `cn` alone), `:263` and `:265` (`n-case`'s boxedness and `erase-branches`' tags); every case and constructor of a data type that shares a constructor name with another loaded type at a different position or boxedness
- claim:    A program the kernel checks runs as typed: a case arm is checked against the scrutinee's own data type (`lib/typing/kernel.chiral:1509-1522`), and erase is a lowering of what was checked.
- measured: **2026-11-08** at `6790af7b`, compiler sha256 `05e5a73390ca…`, each run through `bin/chirality` under `contain.sh` at 1024 MB, each under 1 s at 14 to 18 MB peak. `ctor-tag` and `dname-of` return the first type in erase's data list that declares a name, and a program's own data type comes first there, as the tag probe below shows. The source resolver also takes the program's type: a program declaring `(data Pk () (gt) (pk1))` beside `prelude/ord` is refused, `load: gt checked against a different data type`, since `i64-cmp`'s body builds `gt` and resolves it to `Pk` (`lib/surface/surface.chiral:188`). A port record is built only in hand TAL at a literal tag (`(sp-ok fd0 fd1)` at tag 0, `lib/lowering/tal/sys.chiral:930`), so a program that shadows its names loads. Base: `(case (socketpair unit) ((sp-err m) 1) ((sp-ok a b) …close both… 42))` over `prelude/prelude` and `ports/ports` checks OK and exits 42. **The tag.** The same program with `(data Sh () (sp-err (m I64)) (sp-ok (a I64)))` declared checks OK and exits 1: `sp-err` erases to `Sh`'s tag 0, the tag the hand TAL gave `SockPairR`'s `sp-ok`, so a successful `socketpair` runs the error arm and both sockets leak; with that arm reading `(str-len m)` it dies by SIGSEGV (139), `m` bound to `fd0` and read as a `Str` pointer, where the base program exits 42. **The boxedness.** With `(data Sh () (sp-err) (sh1))` declared, an enum, the case checks OK and exits 16 whatever the two arms answer (7, 42 or 43): `boxed-of` reads the first arm's name, takes `Sh` and dispatches the boxed record's pointer as an immediate. In the tree: a scan of the `data` forms under `lib/`, `prog/` and `tools/test/samples/` finds six names two types declare with different field counts; `sp-ok` (`SockPairR`, `SpawnRes`), `r-err` (`RR`, `RunR`), `mb`, `node` and `sst` each sit at one position in every type declaring them, all boxed, so their tags and boxedness agree today; `v-con` sits at positions 7, 2 and 3 in `typing/kernel`'s `Value`, `evidence/interp`'s `Value` and `lowering/tal/eval`'s `Val`, and nothing under `lib/`, `prog/` or `tools/` imports the last two. So no root in the tree miscompiles today, and any program, an unknown one included (`docs/arcs/unknown-program-arc.md`), reaches the defect by naming a constructor of a type built outside source. `E83`'s free reads the same lookup, owned by PRB-187.
- evidence: re-runnable, each line one file then `bin/chirality run` on it: `printf '(import "prelude/prelude")\n(import "ports/ports")\n(data Sh () (sp-err (m I64)) (sp-ok (a I64)))\n(def compile-main (=> I64 I64) (lam (n) (case (socketpair unit) ((sp-err m) (str-len m)) ((sp-ok a b) (case (sock-close a) (unit (case (sock-close b) (unit 42))))))))\n' > /tmp/sh.prog` exits 139, and 42 with the `data` line removed; `(sp-err m) 1` in place of `(str-len m)` exits 1; `(data Sh () (sp-err) (sh1))` in place of the `data` line exits 16. Probe files kept at the session scratchpad `probe/` (`p3-*.prog`, `p4-*.prog`); the scan at `scan/scan.py`
- checked:  2026-11-08
- owner:    `lowering-and-emit/LE40`, opened 2026-11-08 from this entry; before that: none. A fix reads the type the case and the constructor already know: `i-con` carries `dn` (`lib/lowering/tal/ssa.chiral:31`), and `E83`'s re-SPEC carries the scrutinee's type on `tt-case` for its free (`docs/elements/specs/E83-alloc-reuse-static-free-reuse-SPEC.md` §2, the case's type row), the field a tag and boxedness read by `(dn, cn)` would take; `E83` scopes itself to the free and the reuse and leaves the tag here. Prior art unpinned: `grep -i` of `records/findings.md` for `disambiguat`, `constructor name` and `type-directed` finds no row, so how published compilers key a constructor's tag to its type is owed to `research`.
- from:     `memory-discipline/M3`'s re-SPEC of `E83`, the `revisit` recorded at `records/memory-discipline.md` MD-19

### PRB-189 a constructor's solved type arguments are never checked against its parameters' kinds

- state:    OPEN
- found:    2026-11-08, by `checker-core/CK46`'s DESIGN audit (`docs/arcs/parts/checker-core-CK46.md` §7)
- claim:    `solve-con-params` (`lib/typing/kernel.chiral:1299`) solves a constructor's type arguments and never compares them with the kinds its data type's parameters declare, so the checker accepts a value whose type is ill-kinded.
- measured: With `(data Bx ((A (type 0))) (mk (v A)))` and `(data V () (vv))`, `(def z I64 (case (mk V) ((mk t) 0)))` checks `OK` at `Bx (type 0)`, and `(case (mk (type 0)) ...)` is accepted at `Bx (type 1)`. No route to Girard's paradox was found, since the type `(Bx (type 0))` is refused wherever it is written (the audit's probes r2 and r4).
- checked:  2026-11-08
- owner:    `checker-core/CK56`, opened 2026-11-08; composes with `E290` and `E291`, which edit the same function

### PRB-190 the hand-written TAL builders write constructor tags as literals that nothing checks against the declarations

- state:    OPEN
- found:    2026-11-08, by `lowering-and-emit/LE40`'s design (`docs/arcs/parts/lowering-and-emit-LE40.md`)
- claim:    67 `ti-cona` instructions in `lib/lowering/tal/sys.chiral` and 1 in `lib/lowering/tal/bytes.chiral` build constructor cells with tags written as numbers. No check compares a literal tag with the position of the constructor in its data declaration.
- measured: Reorder the two constructors at `lib/ports/sock.port:38-40`: `sys.chiral:930` still builds `sp-ok` at tag 0, which now names the other constructor, and the program's case takes the wrong arm, the same confusion as PRB-188 reached from the builder.
- checked:  2026-11-08
- owner:    `lowering-and-emit/LE41`, opened 2026-11-08

### PRB-191 a def erase refuses is dropped from the compile with no message

- state:    OPEN
- found:    2026-11-08, by `E294`'s SPEC audit (`docs/elements/specs/E294-constructor-resolved-through-own-data-SPEC.md` §6)
- claim:    `filter-erasable` (`lib/lowering/compile-back.chiral:191-195`) keeps only the defs erase accepts and discards each refused def's `xf-err` text, so a compile that loses a def to an erase refusal prints nothing about it.
- measured: By reading the code; no source repro yet. `E294` makes erase refuse more (an ambiguous word-typed recovery), so the silence widens once it lands; its step 0 census replicates the per-def loop to see these refusals. ⚑ *Measured by `LE43`'s design (probes under the session scratchpad's `le43/`): over 495 roots and 22 judges, 8 erase refusals in 5 roots, all of the extern kind; 3 roots Phase 7 compiles today rely on the silent drop (`e42_supervisor_control`, `scriba-main`, `scriba-test-b1`). The second walk misattributes: `b2` blames `put` where the refusal is `zork`, and `tools/test/run-tests.sh:172-175` keeps `e42_supervisor_accept` on KNOWN_FAIL for `sock-connect` when the refusal is `clock-close`; `first-nonlowering-term` (`lib/lowering/compile-back.chiral:311-314`) skips case defaults, so `b1` names `helper` with no reason. All three are `LE43`'s.*
- checked:  2026-11-08
- owner:    `lowering-and-emit/LE43`, opened 2026-11-08

### PRB-192 a source name can spell a printer marker, so a refusal names a thing the checker did not mean

- state:    OPEN
- found:    2026-11-08, by `checker-core/CK53`'s design (`docs/arcs/parts/checker-core-CK53.md`)
- claim:    The printer marks invented or missing things with `#3` (a fresh name), `#unresolved` (`E278`'s stuck case) and `#elided`; a user may name a binder or global the same, so a message's marker and a source name read alike.
- measured: By reading the printer and the reader; probe sources in the session scratchpad `ck53/`. `E292` already uses `(t-global "#(elided)")`, which no source can spell.
- checked:  2026-11-08
- owner:    `checker-core/CK53`, its DESIGN audit choosing between escaping the marker character in names and giving every marker the unspellable `#(...)` form; the second needs a revisit of `E278`'s `#unresolved` wording, which the author holds open to veto

### PRB-193 source can name the elaborator's own `#u` binder and capture it

- state:    OPEN
- found:    2026-11-08, by `checker-core/CK53`'s DESIGN audit (`docs/arcs/parts/checker-core-CK53.md` §7)
- claim:    The elaborator introduces a binder named `#u` (`lib/surface/surface.chiral:393`), and a source name may spell `#u`, so a program's reference resolves to the elaborator's binder.
- measured: `(data Unit () (unit)) (def g I64 (do unit #u))` reports `load: type mismatch` where `load: unknown name #u` is expected: the source `#u` is captured. Probe in the session scratchpad `ck53a/`.
- checked:  2026-11-08
- owner:    `checker-core/CK53` (`E295`): every invented name takes the `#(...)` form, which no source name can spell, so the binder becomes `#(u)`

### PRB-194 the shell resolver and the reader read an import key differently

- state:    OPEN
- found:    2026-11-08, by `checker-core/CK53`'s DESIGN audit
- claim:    `bin/chirality-resolve.sh:139` takes an import key's bytes without the reader's string escapes.
- measured: `(import "zz\")` and `(import "zz\n")` resolve to the keys `zz\` and `zz\n`; the reader sees an unterminated string and `zz` plus a line feed. Probe in the session scratchpad `ck53a/`. ⚑ *A second route, measured by `E295`'s SPEC: a NUL byte anywhere in a source file blinds the shell resolver's import scan, so `(import "prelude/prelude") (def g Str "a<NUL>b") (def h I64 (str-len g))` reports `load: unknown name str-len` with a 70-byte blob.* ⚑ *A third route, measured by `E295`'s SPEC audit: `bin/chirality-resolve.sh:143` (and `:135`) expands `_CHIR_DEPS=( $out )` unquoted, so an import key is glob-expanded against the current directory and split on spaces: from a directory holding `prelude/prXYZ`, `(import "prelude/pr*")` refuses with `chirality-resolve: no module 'prelude/prXYZ'`, and `(import "a b")` reads two keys.*
- checked:  2026-11-08
- owner:    `file-types/K7`, opened 2026-11-08

### PRB-195 the kernel writes into a caller's immutable `Bytes`, and an interned literal changes

- state:    OPEN
- found:    2026-11-08, by `emitted-speed/X16`'s design (`docs/arcs/parts/emitted-speed-X16.md`)
- claim:    `nb-poll`, `nb-sys-getdents64` and `nb-sys-wait4` hand the kernel a caller's cell typed as immutable `Bytes` to write into. Literals are interned, so the write lands in the one shared copy.
- measured: Pass the literal `"00000000"` to `nb-poll`, then print the same literal: it reads `000000 \0`. Probe `p/alias1.prog` under the session scratchpad's `x16/`. ⚑ *Narrowed by `memory-discipline/M16`'s design: `nb-sys-getdents64` and `nb-sys-wait4` are reached from no surface name (`extern does not lower`) and every call site hands them a fresh cell, so only `nb-poll` and the `poll` routing key reach a program's `Bytes`; a program declaring `(extern poll (=> Bytes I64 I64 I64))` itself reaches `nb-sys-poll` today (probe `q2-poll.prog`), closed by `E262`'s cut of that key.*
- checked:  2026-11-08
- owner:    `memory-discipline/M16`, opened 2026-11-08

### PRB-196 a source name can spell a lowering label, and the collision is reported as something else

- state:    FIXED 2026-11-19 by `E310` (`5dce260a`), Phase 112 the owner
- found:    2026-11-08, by `E295`'s SPEC (`docs/elements/specs/E295-refusals-text-carries-no-control-SPEC.md`)
- claim:    The lowering invents labels such as `$applyn1` and `$clo` from the same symbol space source names use.
- measured: `(def $applyn1 …)` beside a closure use `(use1 inc)` is refused as "partial application"; `(data $clo () (zz))` as "branch not a ctor". `$lit0` and `$b0` are refused already by `E272`'s Phase 70; `#spec` has no caller; `f$0` runs. ⚑ *Measured by `LE44`'s DESIGN audit: a source `f$0` beside an `f` with a non-tail case (P1), and a source `g$0` beside `g = (mk (lam (x) (+ x 1)))` (P2), are refused with `duplicate label (an object def collides with the linked runtime)`, naming the wrong cause; "`f$0` runs" holds only where nothing invents `f$0`. Owner `E310` (`LE44`).* ⚑ *A related route, measured by `CK38`'s design: a def that redefines a prelude global, `(def and (-> Bool Bool Bool) (lam (x y) true))` beside `(import "prelude/prelude")`, passes the kernel, which binds the newer body, and is caught only at link as `duplicate label (an object def collides with the linked runtime): and`. Declaration shadowing is `records/author-calls.md:740`'s subject.*
- checked:  2026-11-08
- owner:    `lowering-and-emit/LE44`, opened 2026-11-08

### PRB-197 checking a 40 KB string literal costs 779 MB

- state:    OPEN
- found:    2026-11-08, by `E295`'s SPEC
- claim:    The reader and checker spend memory superlinear in a string literal's length.
- measured: A 40 KB literal costs 779 MB; about 45 KB reaches the 1024 MB cap.
- checked:  2026-11-08
- owner:    `surface-syntax/SY7` (the reader's bounds: token length, file size and any expansion bounded, each refusal naming the bound)

### PRB-198 `read` with a negative count crashes a checked program

- state:    OPEN
- found:    2026-11-08, by `memory-discipline/M16`'s design (`docs/arcs/parts/memory-discipline-M16.md`)
- claim:    `read` and `read-key` take an unrefined count, and a negative count makes a fresh cell with a negative length word.
- measured: `(read 0 -16)` in a checked program exits 139, with stdin a terminal or `/dev/null` (probe `q4-read-neg.prog` under the session scratchpad's `m16/`).
- checked:  2026-11-08
- owner:    `memory-discipline/M16`: the count refined `(> 0)` below `2^59` at both seats


### PRB-199 a fixture compile that takes about four seconds alone takes more than 300 seconds beside another lane's suite, and the judges' deadlines read it as red

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    source
- about:    `tools/contain/contain.sh`, `prog/gate-test-floor.chiral` (`gtf-cc-deadline` 300 s), every native judge's compile deadline
- claim:    a judge's compile deadline bounds a compile that is slow for the tree's own reasons; the suite's wall clock is the sum of its phases' work
- measured: 2026-11-08. One fixture compile measured 4.2 to 4.5 s on a quiet VM (LE45 design probe, `docs/arcs/parts/lowering-and-emit-LE45.md` §2). With two or three suites contained at once on the 8 GB VM, Phase 12's `e168_*` rows read `did not build: timed out` at the 300 s deadline six times in one run (E272's rebuild, 33 of the run's 58 minutes) and eight times in another (E241's gate, a 2 h 4 min run), and Phase 71 read six the same way (E240's gate); each phase read green run alone (Phase 12 40/0 in 97 s). A 75x slowdown under a twofold load is not CPU contention on 12 vCPUs. The suspect is the memory cgroup: with no swap, a contained run near its `memory.max` reclaims file-backed pages, the 2 MB binary and the sources among them, and re-faults them in a loop; the arena never frees (`records/author-calls.md:749`), so a judge's children push the group toward the cap. Not yet measured: `memory.events` `high`/`max` counts and `memory.stat` `workingset_refault_file` inside a contained suite while a second runs.
- evidence: /tmp scratch reports of session 294b32ac (w272c, w241, w240), archived under records/probes at the session's end; `docs/arcs/parts/lowering-and-emit-LE45.md` §2; `.planning/DISPATCH-QUEUE.md` §Suite concurrency
- checked:  2026-11-08
- owner:    `enforcement/N83`, opened 2026-11-18 by the minor-hole triage; was none; the quiet-machine baseline of the performance wave measures the refault counters first. Until then the wrapper admits one suite at a time
- from:     the performance wave, session 294b32ac

### PRB-200 a linear value stored in a buffer is read out twice ⚑ *numbered PRB-199 until 2026-11-08, when another lane's PRB-199 took that number first*

- state:    OPEN
- found:    2026-11-08, by the `E296` and `E297` SPECs (`docs/elements/specs/E296-value-numbering-over-typed-pool-SPEC.md`)
- claim:    A buffer type accepts a linear element, and `arr-get` copies the element out without consuming the slot.
- measured: `arrsp.prog` consumes a linear `Sp` twice through `(Arr Sp 1)` and exits 40; `arrfd.prog` closes fd 7 twice. Probes under the session scratchpad's `spec2/`.
- checked:  2026-11-08
- owner:    `checker-core/CK57`, opened 2026-11-08

### PRB-201 the `fcntl`, `mmap` and `mprotect` routing keys hand a program's integer to an address the kernel writes or maps

- state:    OPEN
- found:    2026-11-08, by `E298`'s SPEC audit (`docs/elements/specs/E298-cell-kernel-writes-region-buffer-SPEC.md`)
- claim:    Three routing keys pass a program-supplied `I64` to a syscall argument the kernel treats as an address: `fcntl` (an out-struct at `F_GETOWN_EX`), `mmap` (the hint, honoured under `MAP_FIXED`) and `mprotect` (the range).
- measured: `(fcntl 1 16 <a literal's address>)` returns 0 and the literal's first 8 bytes read NUL (probe `aud298/fc2.prog`; the control `fc1.prog` returns -14 and the literal is intact). `mmap` with `MAP_FIXED` over the image's own page kills the run with SIGSEGV (`aud298/mm2.prog`). Probes under the session scratchpad.
- checked:  2026-11-08
- owner:    `memory-discipline/M16` (`E298`) (FIXED in SPEC), by the revisit MD-20 of its design (`records/memory-discipline.md`), 2026-11-08: no program integer reaches a kernel pointer seat. `nb-sys-fcntl` issues `F_GETFD` and `F_SETFD` alone, each at a constant command register, and refuses every other command word with -22 and an fd outside [0, 2^31-1] with -9 before the call; the `mmap` and `mprotect` keys and their `process.port` externs are cut; the reach row admits `fcntl` 72 argument 2 by that clause alone and no address seat of `mmap` or `mprotect` for any key (`docs/arcs/parts/memory-discipline-M16.md` §2.5, §5 questions 10 to 13; `docs/elements/specs/E298-cell-kernel-writes-region-buffer-SPEC.md` §3 step 1 items 4, 8 and 9, Phase 103 rows X1 to X4 and M1 to M3, mutants MX7 to MX9, MF1 to MF3, MK2, MK3)

### PRB-202 every fd seat reads the fd as a 32-bit unsigned value, so a large integer acts on a small fd

- state:    OPEN
- found:    2026-11-08, by `memory-discipline/M16`'s revisit (MD-20)
- claim:    The kernel reads a file descriptor argument as `unsigned int`; the routing keys pass a program's `I64` through unbounded.
- measured: `(fcntl 4294967297 1 0)` and `(fcntl -4294967295 1 0)` both act on fd 1 (probes `fc3`, `fc4` under the session scratchpad's `aud298/` or `m16/`). `E298` bounds the fd at `fcntl` only.
- checked:  2026-11-08
- owner:    `enforcement/N70` and `E262`: every syscall argument's width named in its row and a value outside it refused before the call (Shard 7, the truncation class)

### PRB-203 the `signal` key stores a program word as the handler address the kernel jumps to

- state:    OPEN
- found:    2026-11-08, by `memory-discipline/M16`'s revisit (MD-20), reasoned from the source and not run
- claim:    The `signal` routing key writes a program-supplied word into `sa_handler`; any value other than 0 or 1 sends the first signal to that address. The reach rule follows pointer arguments, not values stored into a struct the kernel reads.
- checked:  2026-11-08
- owner:    `memory-discipline/M16` (`E298`) (FIXED in SPEC), by its SPEC re-audit, 2026-11-09: `nb-signal` stores `SIG_DFL` or `SIG_IGN` from its own `ti-const` by arm and answers -22 with no syscall for every other handler word; the reach row's stored clause refuses a parameter's value stored into a cell that crosses at a kernel pointer seat outside a closed table (admitted: `execve` 59 argument 1 for `run-elf` and `raw-proc-spawn`, `connect` 42 argument 1 for `sock-connect`). Measured since: `sg4`, `(signal 10 1)` then `(signal 10 4194304)` with SIGUSR1 delivered, ends at SIGSEGV, rc 139 (`docs/elements/specs/E298-cell-kernel-writes-region-buffer-SPEC.md` §2 the `nb-signal` row, §3 step 1 item 10 and step 2, Phase 103 rows G1 to G3, mutants MX10 and MG1)

### PRB-204 `lib/memory/arena.chiral` does not load, and several documents cite it as live

- state:    OPEN
- found:    2026-11-08, by `memory-discipline/M16`'s revisit
- measured: loading it reports `load: unknown name a`. It holds the tree's only `mmap` caller, so `M16` cut the `mmap` and `mprotect` keys.
- checked:  2026-11-08
- owner:    a `doc-audit` of the citing documents (MO150) and a decision on the module itself

### PRB-205 the front half drops a data type it cannot size with no record and no message

- state:    OPEN
- found:    2026-11-08, by `lowering-and-emit/LE43`'s design (`docs/arcs/parts/lowering-and-emit-LE43.md`)
- claim:    `datas->n-k` (`lib/lowering/compile-front.chiral:390-397`) drops a data declaration from the sized list without recording why.
- measured: probe `d2` under the session scratchpad's `le43/`. ⚑ *Measured by `LE48`'s design (probes under the session scratchpad's `le48/`): 141 of 504 roots drop types, 130 compile today, `prog/compiler.prog` among them (139 drop `PtyAcqR`/`PtyReadR`: `Pty` has no carrier); the drop sources are S2 `field-tys->n` ignoring a field's quantity (an erased `(0 t (type 0))` field drops its type, `le43/d1.prog`), S3 `Pty` and `Secret` missing from both stopgap port lists (`lib/lowering/compile-front.chiral:42-59`, `e1.prog`), S5 `term->ntalty` with no `the` arm (`tools/test/samples/e7/a/a4.chiral`); `prog/scriba/samples/t7_pty_cap.prog` compiles with three defs silently missing from its image; `e258/v_variable_block` hits unknown-data skips while dropping no declared type. All `LE48`'s.*
- checked:  2026-11-09
- owner:    `lowering-and-emit/LE48`, opened 2026-11-09

### PRB-206 `str-find-from` with a start near the top of the integer range wraps and crashes

- state:    OPEN
- found:    2026-11-09, by `text-tools/P6`'s design (`docs/arcs/parts/text-tools-P6.md`)
- measured: `(str-find-from "abc" "b" 9223372036854775807)` dies of SIGSEGV, exit 139, where -1 is right: `start + nlen` wraps at `lib/lowering/tal/bytes.chiral:358`, PRB-181's shape (probe `p6/wrap.prog` under the session scratchpad).
- checked:  2026-11-09
- owner:    `text-tools/P6`: the find routines take `E267`'s wrap-free bound (`size - off < len`) ⚑ *2026-11-09, `records/text-tools.md` TT-04: the negative start (`docs/arcs/parts/enforcement-N20.md:93`) closes in the same `E302` step: `str-find-from`'s start is `(refine I64 (>= 0))` with its declaration pinned at load, so a negative start is refused at check and needs no trap (`docs/elements/specs/E302-splitting-string-costs-length-byte-SPEC.md` step 2)*

### PRB-207 a non-tail split recursion overflows the stack between 50,001 and 75,001 pieces

- state:    OPEN
- found:    2026-11-09, by `text-tools/P6`'s design
- measured: `dt-lines-go` (`dispatch-table.chiral:49-54`) dies of SIGSEGV at the 8 MB stack on an input of 75,001 lines (probe `p6/t6_75000.prog`); today's `str-split` exhausts memory before reaching that depth.
- checked:  2026-11-09
- owner:    `text-tools/P6` retires the private split copies into one tail-form `str-split`; any copy it does not retire stays with `substrate-floor/SU17` (stack depth as a bound) ⚑ *Half closed by `E302` (the split's own recursion, tail form); `length`, `map-list`, `filter` and `append` stay non-tail (`list.chiral:15-49`), so a 400,001-piece list still faults at an 8 MB stack, which stays with `substrate-floor/SU17`. The depth shows only on a compiled binary run directly: `bin/chirality run` sets an unlimited stack (`bin/chirality:155`).*

### PRB-208 `prog/scriba/render-str.chiral` swaps `str-split`'s arguments and does not load

- state:    OPEN
- found:    2026-11-09, by `text-tools/P6`'s design
- measured: `prog/scriba/render-str.chiral:40` calls `str-split` with its arguments swapped and returns "10" for any text (probe `p6/swap.prog`); the file is imported by nothing and already fails `check` on a duplicate `str-join`.
- checked:  2026-11-09
- owner:    the scriba arc (`docs/arcs/scriba-arc.md`): remove the dead file or fix and import it

### PRB-209 `str-sub` past the string's end copies bytes beyond the cell

- state:    OPEN
- found:    2026-11-09, by `text-tools/P6`'s DESIGN audit (`docs/arcs/parts/text-tools-P6.md` §7)
- claim:    `str-sub` with an end index past the string's length copies that many bytes from past the cell; the comment at `lib/lowering/tal/bytes.chiral:131` says it faults.
- measured: `(str-len (str-sub "abc" 0 99))` exits 99 (probe `slice.prog` under the session scratchpad's `p6/audit/`): an out-of-bounds read returned as a string.
- checked:  2026-11-09
- owner:    `text-tools/P6` (`E302`), whose split slices through it: indices refined against the length, and a run-time arm for a computed index past it ⚑ *2026-11-09, `records/text-tools.md` TT-04: `E302` holds the split's own slices by construction, each piece `[i, j)` with `0 <= i <= j <= n` (its SPEC's row P1). Every other `str-sub` or `bslice` past the length is `E176`'s (`diagnostics/L5`, the trap ruled at `records/author-calls.md:97`), after `diagnostics/L6`'s guard audit (`docs/arcs/diagnostics-arc.md:280`); where that trap's ending sits under `E204` is PRB-211's. A length bound in the type has no spelling (`lib/prelude/prelude.chiral:122-127`), and an error value at `str-sub` is a third shape at the site `:97` ruled*

### PRB-210 a constructor's type parameter is fixed at its first argument's refined type, refusing a later argument outside it

- state:    OPEN
- found:    2026-11-09, by `checker-core/CK48`'s design (`docs/arcs/parts/checker-core-CK48.md`)
- measured: With `(data P ((A (type 0))) (mk (l A) (r A)))` and `x : (refine I64 (>= 0) (<= 9))`, `(mk x 50)` is refused (probe j13 under the session scratchpad's `ck48/p/`).
- checked:  2026-11-09
- owner:    `E307` (`checker-core/CK48` with `CK58` folded in, `docs/arcs/parts/checker-core-CK48.md`): a later argument at a refined slot is checked against it first and the slot widens by the join only when that check refuses

### PRB-211 the claim that a native-lib routine can end in `nb-arena-fail` (diagnostics L5's Shape E) is refused by `E204`

- state:    OPEN
- found:    2026-11-09, by `E302`'s SPEC (`docs/elements/specs/E302-splitting-string-costs-length-byte-SPEC.md`)
- claim:    `docs/arcs/parts/diagnostics-L5.md:332-339` calls Shape E constructible: a run-time arm in a native-lib routine ending in `nb-arena-fail`. `E204` (`lib/lowering/compile-emit.chiral:310-316`, applied at `:380`, pinned by Phase 37 row E1 at `tools/test/extern-honesty.sh:150-154`) refuses any native-lib call to `nb-arena-fail`.
- measured: By reading the code and the gate. It leaves `E302`'s run-time arms (PRB-206's negative start, PRB-209's end past the length) with no trap to end in until `diagnostics/L6` (`docs/arcs/diagnostics-arc.md:280`) builds.
- checked:  2026-11-09
- owner:    `diagnostics/L6` and the decision `decision-bounds-trap-form`, whose text the L5 claim feeds; `E176` re-checks its trap re-point against it

### PRB-212 a program that declares its own `Bool` with `false` first gets every unfolded comparison inverted

- state:    OPEN
- found:    2026-11-09, by `lowering-and-emit/LE47`'s design (`docs/arcs/parts/lowering-and-emit-LE47.md`)
- claim:    The x64 encoder assumes `true` at tag 0 and reads no declaration, and a program without the prelude may declare `(data Bool () (false) (true))` with `(extern =i (-> I64 I64 Bool))`.
- measured: `(case (=i n n) (true 42) (false 7))` exits 7, and the same compare through a def exits 7; with the normal order both exit 42. `(=i 3 3)` reads right only because the optimizer folds it by name, which is likely what `docs/arcs/parts/enforcement-N70.md:85` (P6, "A forged `Bool` is loud or harmless today") measured; that claim is wrong for an unfolded compare. Probes `f0`, `f1`, `s0`, `s1`, `b3` under the session scratchpad's `le47/`. ⚑ *Wider, measured by `LE47`'s DESIGN audit: a `Bool` with a third constructor inverts (`x3`, exit 7), renamed constructors invert (`x6`, `(no) (yes)`, exit 7), and a `Bool` with a field segfaults (`x4`, exit 139). `E262`'s gate holds no `Bool` row, so `E309`'s phase carries these as load refusals.*
- checked:  2026-11-09
- owner:    `E262` closes the program-side route at load (its `Bool` pin); `lowering-and-emit/LE47` closes a reordering of `Bool` and its pin together inside the tree

### PRB-213 a data field's type cannot name a global or primitive, even one defined just before it

- state:    OPEN
- found:    2026-11-09, by `checker-core/CK47`'s DESIGN audit (`docs/arcs/parts/checker-core-CK47.md`)
- measured: `(def Idt (-> (type 0) (type 0)) (lam (t) t))` then `(data Bx () (bx (k (Idt I64))))` reads `load: data-group: unknown name Idt` (probe f12 under the session scratchpad's `p/`). The data group is elaborated from `base-senv` (`lib/surface/parse.chiral:505`) before any def (`lib/module/load-batch.chiral:101-109`).
- checked:  2026-11-09
- owner:    `checker-core/CK60`, opened 2026-11-09

### PRB-214 a user data type with two linear `PtyReadR` fields is refused at load

- state:    OPEN
- found:    2026-11-09, by `lowering-and-emit/LE48`'s design
- measured: probe `e2.prog` under the session scratchpad's `le48/` reads "linear field declared non-1", then "field binder usage mismatch". Not dug further.
- checked:  2026-11-09
- owner:    `checker-core/CK31` (records with a quantity-1 field registered linear), to determine whether the refusal is right


### PRB-215 `specialize-singletons` writes bodies the kernel refuses, two on linear binder usage

- state:    OPEN
- found:    2026-11-17, by `emitted-speed/X12`'s redesign, probe P4 (`docs/arcs/parts/emitted-speed-X12.md:184-191`)
- measured: re-running the loader's own check on every global body after `specialize-singletons` accepts 1,912 of 1,915 where the raw load accepts 1,945 of 1,945. The three refused: `mach-gbnw` and `mach-galo` on linear binder usage mismatch, `alloc-growing` on a type mismatch. Probe under the session scratchpad's `x12r/`. Whether the linear refusals mark a real double use in the emitted code or a binder the rewrite renames without its quantity is not dug.
- checked:  2026-11-17
- owner:    `emitted-speed/X12` (the pool-build walk judges the maps `specialize-singletons` writes); the per-translation value check is `enforcement/N50`, that lane's, named there as a request

### PRB-216 a seven-line program the loader accepts compiles and segfaults: `specialize-singletons` erases a binder a non-projector still scrutinizes

- state:    OPEN
- found:    2026-11-18, by the DESIGN audit of `lowering-and-emit/LE50` (`docs/arcs/parts/lowering-and-emit-LE50.md` §7, FLAG 1)
- measured: probe `fx2.prog` under the session scratchpad's `le50/`: a global `ops-apply` that runs `case` directly on a singleton dictionary `the-ops`. The raw load accepts it, the compile exits 0, and the binary segfaults, under the shipping binary and under LE50's shape A. Shape A fixes the projector case of PRB-215 and leaves this class open. The gate as designed does not catch it.
- checked:  2026-11-18
- owner:    `lowering-and-emit/LE50`, redesigned to the whole class: the pass's retype is checked after the pass in the compile itself, refusing on failure

### PRB-217 a `declare` that repeats its def's signature leaves a false peel record, so a def that lowers and runs reads as skipped

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    source
- about:    the closure pass's peel record in `lib/lowering/compile-back.chiral`; the e276 fixture's `lt-of`
- claim:    a def recorded as skipped by the lowering did not lower
- measured: 2026-11-18, the AL12 census (`docs/arcs/parts/baseline-alignment-AL12.md` §2b): a `declare` repeating its def's signature leaves a `peel` record on e276's `lt-of`, yet the def lowers and runs (measured). A gate reading the record would refuse a correct program.
- evidence: /tmp scratch census2 of session 294b32ac (final.prog, an4.py, out/), archived under records/probes; `docs/arcs/parts/baseline-alignment-AL12.md` §2b
- checked:  2026-11-18
- owner:    `baseline-alignment/AL12`, whose refusal must not read the record until it is true
- from:     the AL12 census, session 294b32ac

### PRB-218 a def whose type contradicts its own `declare` loads, and the program segfaults

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    source
- about:    `lib/module/loader.chiral`, the pairing of a `declare` with its `def`
- claim:    a `declare` fixes the type its `def` is checked against
- measured: 2026-11-18, the AL12 design's probes (`docs/arcs/parts/baseline-alignment-AL12.md`, its census section): a `def` whose type contradicts the `declare` before it loads without refusal, and the compiled program segfaults. A soundness hole: the checker accepts a program whose definitions disagree with their declared types.
- evidence: /tmp scratch al12q of session 294b32ac, archived under records/probes; `docs/arcs/parts/baseline-alignment-AL12.md`
- checked:  2026-11-18
- owner:    `checker-core/CK28` (`CK61`, opened 2026-11-18 by the hole track, closed into it as a duplicate; PRB-107 is the same defect)
- from:     the AL12 design, session 294b32ac

### PRB-219 `filter-erasable` records the wrong operation when erase refuses a def

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    source
- about:    `filter-erasable` in `lib/lowering/compile-back.chiral`
- claim:    a skipped def's record names the operation erase refused
- measured: 2026-11-18, the AL12 design: the record names `sock-connect` where erase refused `sock-send-fd`. A diagnostic reads the wrong cause.
- evidence: `docs/arcs/parts/baseline-alignment-AL12.md`
- checked:  2026-11-18
- owner:    `baseline-alignment/AL12`, fixed in the same build
- from:     the AL12 design, session 294b32ac

### PRB-220 the kernel re-check accepts a signature holding two globals of one name

- state:    OPEN
- found:    2026-11-18, by the fourth DESIGN audit of `lowering-and-emit/LE50` (`docs/arcs/parts/lowering-and-emit-LE50.md` §10)
- measured: fixture `fx25` under the session scratchpad's `le50x/a4/` has two escaping globals named `drv` and `drv$w`. Shape H mints both workers as `drv$w$w`, because `ww-fresh` checks a new name against program globals and not against workers already minted. The kernel re-check accepts the `Sig` with the duplicate, and the emitter refuses with "duplicate label ... collides with the linked runtime". Today's binary compiles `fx25` to exit 42.
- checked:  2026-11-18
- owner:    `checker-core/CK62` (the check refuses a repeated name); `lowering-and-emit/LE50` mints worker names through `E310`'s unspellable label constructor, so no collision is possible by construction

### PRB-221 the lower level's checker admits a register redefined at another type

- state:    RETIRED 2026-11-18: no defect. The forward walk gives each branch its own register file and merges nothing, so a redefinition is a well-typed run; no consumer reads one type per register (E301 declines non-SSA defs itself, E319 reads none, emit-core kills residency on any redefinition); and the one rule designed for it weakened the checker through PRB-74's wildcard (`docs/arcs/parts/lowering-and-emit-LE59.md` §7). `lowering-and-emit/LE59` closed on PRINCIPLES §6.
- found:    2026-11-18, by the `lowering-and-emit/LE52` design, probe "what `ck-fn` admits about a redefined register" (`docs/arcs/parts/lowering-and-emit-LE52.md:73-83`)
- measured: `ck-instr` conses each destination with no lookup (`lib/lowering/tal/check.chiral:248-251`), and `renv-get` answers the newest binding (`:57-60`). So a register defined `tt-i64` and redefined as a `Lst` is accepted (p1), and so is a `Lst` parameter redefined `tt-i64` in one arm (p2). Only a mismatch at the declared return is refused (p3). The single-assignment fact the checker's forward walk relies on is assumed and never checked. ⚑ *Corrected 2026-11-18 by `lowering-and-emit/LE59`'s design: as built, the forward walk does not rely on single assignment, since each branch starts from its own copy of the register file and nothing merges, so p1 and p2 are well-typed runs. What reads one type per register sits outside the walk: E301's per-def labelled set, and LE52's rejected Shape A. The compiler's 1,990 TFns redefine no register; 12 of the 152 hand-written functions do, at 164 sites.*
- checked:  2026-11-18
- owner:    `lowering-and-emit/LE59`

### PRB-222 two loaded types sharing a constructor name shift a case arm's types, and a well-typed program is refused

- state:    OPEN
- found:    2026-11-18, by the `lowering-and-emit/LE42` design (`docs/arcs/parts/lowering-and-emit-LE42.md`)
- measured: probes `s2` and `s5` (`records/probes/session-5ac3cc62-le42.tar.xz`) load `ports/ports` then `runtime/proc`, which both declare `sp-ok` and `sp-err` at different field counts. The kernel accepts each program; closure conversion's `arm-ctx` looks the constructor up by name, newest type first (`lib/lowering/upper/closconv.chiral:873-888`), gives the arm the wrong binder types, and the compile refuses with "higher-order application". `s2` without `runtime/proc` exits 7. Census: 18 constructor names shared across `lib/`, 8 under distinct types, only `sp-ok`/`sp-err` loaded together by any root.
- checked:  2026-11-18
- owner:    `lowering-and-emit/LE42`

### PRB-223 a phase reds on machine load: contain's admission wait counts against a compile deadline, and its stderr lines are read as a fixture's diagnostic

- state:    FIXED
- author:   unreviewed
- found:    2026-11-18, by the `E313` and `E315` builds (session 294b32ac), each run beside another worktree's suite
- measured: two suites were admitted at once (`chirality-contain-1432` and `-4782`, each capped at 3072 MB, with 7,265,860 kB available), so admission did not serialize them. Child compiles under `bin/chirality` then waited for their own 1024 MB admission, and the wait ran inside the phase's deadline: Phase 71 R1 to R6 and Phase 12 S1 to S3 read "did not build: timed out" and are green when run alone. Phase 12's `gtf-diag` (`prog/gate-test-floor.chiral:253-264`) takes the first stderr line as the fixture's diagnostic, and that line can be `contain.sh: waiting for 1024 MB to fit ...` (`tools/contain/contain.sh:112`), so a KNOWN_RED pin reads as changed. Both reds come from the machine's load, not from the code. Fixed 2026-11-18 by `E329`: the child is spawned with an empty envp, and `contain.sh` now reads nesting from the caller's `/proc/self/cgroup` path, so the compile execs in place under the judge's group, waits for no admission and writes no line. Beside a 2048 MB contained run, where a bare 1024 MB call is refused, Phase 12 reads 49 passed, 0 failed and Phase 71 12 passed, 0 failed (`records/baseline-alignment.md` BA-50)
- checked:  2026-11-18
- owner:    `baseline-alignment/AL13`, `E329`, built 2026-11-18

### PRB-224 a shell phase run alone captures contain.sh's exit line in the stderr it judges

- state:    OPEN
- author:   unreviewed
- found:    2026-11-18, by the `baseline-alignment/AL13` design (`docs/arcs/parts/baseline-alignment-AL13.md:169-175`)
- measured: seven phases under `tools/test/` capture the front door's stderr: `check-cli.sh`, `extern-honesty.sh`, `membrane.sh`, `linear-mint.sh`, `profile-target.sh`, `row.sh`, `syscall-manifest.sh`. Inside the suite they inherit `CHIRALITY_CONTAINED` and no contain line is written. Run bare, as a build agent re-runs one phase alone, each compile is contained on its own and its `contain.sh: rc=... peak=...` line lands in the captured stderr, so a pinned diagnostic can read as changed. No deadline is involved
- checked:  2026-11-18
- owner:    `baseline-alignment/AL14`

### PRB-225 the blob reader walks a marked arrow's binder names as references ⚑ *2026-11-22, widened by `crypto-primitives/K76`'s design: the reader also never reads a data parameter's kind (`lib/evidence/blob-owner.chiral:342-356`), so `(data Tagged ((u User)) (tg (n I64)))` in a crypto module passes `E219`'s census with 0 refusals (probe P6), a false negative in a built gate; no live crypto module uses the form, and `E214`'s indexed types are that form.*

- state:    OPEN
- author:   unreviewed
- found:    2026-11-18, by the `E260` build (session 294b32ac)
- measured: `bo-w` in `lib/evidence/blob-owner.chiral:331` sends only `->` and `=>` heads to `bo-w-arrow`, which binds each `(q x T)` binder's name before walking the rest. Since `E260` the surface also spells `->1` and `=>1`; those fall to `bo-ws`, which walks every item, so a marked arrow's binder names are read as references to definitions of the same name. No phase reddened (Phase 44, `user-refusal.sh`, green at `2409f649`); a binder named like a def would draw a false edge.
- checked:  2026-11-18
- owner:    `crypto-primitives/K76`

### PRB-226 the optimizer census gate is dispatched by no phase and its pins are ten weeks stale

- state:    OPEN
- author:   unreviewed
- found:    2026-11-18, by the `enforcement/N14` DESIGN audit (session 294b32ac)
- measured: `prog/optimizer-census.prog` over the compiler's blob at `4d8d2278`, under contain.sh at 1536 MB, reads `tfns=2042 ok=1982 err=60 defs=1973 skipped=4`; all 60 rejects are the TFn's own `<name>$0` block. `tools/test/opt-census.sh` still pins the 2026-09-08 reading (1549, 1518, 31, 1519, 10), so it fails at HEAD, and no `run_phase` line in `tools/test/run-tests.sh` dispatches it, so no suite has run it since. `records/lenses/problems.md` PRB rows at `:535` and `:607` cite it as passing.
- checked:  2026-11-18
- owner:    `enforcement/N12`, whose design (rewritten 2026-11-18) absorbs `opt-census.sh`'s registration and mutants into the TFn census gate ⚑ *`enforcement/N7` until 2026-11-18*

### PRB-227 24 known-key externs sit in `.chiral` files the raw-layer rule holds to no crossing

- state:    OPEN
- author:   unreviewed
- found:    2026-11-18, by the `enforcement/N46` DESIGN audit (session 294b32ac)
- measured: `lib/memory/buf.chiral:41-69` declares 23 externs (`E259`, `buf-new`, `buf-put` and the rest) and `lib/memory/seal.chiral:18` one (`E258`, `seal`). The raw-layer rule (`records/author-calls.md:551`, ruled; `E335`, minted from `enforcement/N46`) allows an extern only in a `.port`. Both elements landed after the 2026-10-02 ruling and neither SPEC cites it; no roster row moves them, and `E335`'s census would list them unowned.
- checked:  2026-11-18
- owner:    `memory-discipline/M18`

### PRB-228 a failed socket send or receive leaks its descriptor

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    source
- about:    lib/lowering/tal/sys.chiral
- found:    2026-11-18, by the `sys-face/SF5` design run (session 74287982)
- claim:    `lib/ports/sock.port` types `send-err` and `recv-err` with a message alone, so the linear `Sock` is consumed on error, and `E125`'s TAL bodies build the error arm without closing its fd.
- measured: `lib/ports/sock.port:44-46` declares `(send-err (msg Str))`, against `SendFdR`'s `sfd-err`, which returns the `Sock` and the `Fd` for the caller to discharge (`:47-52`). `lib/lowering/tal/sys.chiral:960-966` builds `(send-err msg)` from an empty `Str` and returns; `:1000-1004` does the same for `recv-err`. No `close` runs on either path, so each failed send or receive leaves one open descriptor the type says is gone. The message is also always empty.
- evidence: `lib/ports/sock.port:44-52`, `lib/lowering/tal/sys.chiral:960-966`, `:1000-1004`, `docs/arcs/parts/sys-face-SF5.md` (the same choice for `acc-err`, ruled there to return the listener)
- checked:  2026-11-18
- owner:    `sys-face/SF15`, socket use
- from:     none

### PRB-229 a socket send to a closed peer kills the sender by SIGPIPE

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    source
- about:    lib/lowering/tal/sys.chiral
- found:    2026-11-18, by `E199`'s SPEC audit (session 74287982)
- claim:    `sock-send` reports a failed send as `send-err`.
- measured: `E125`'s body sends with `write(2)` (`lib/lowering/tal/sys.chiral:960`, syscall 1), which carries no flags, so a peer that has closed its end raises SIGPIPE and the default disposition ends the process before `send-err` is built. `E199`'s SPEC measured the same death for `sendmsg` with flags 0 on this kernel (exit 141) and folds `MSG_NOSIGNAL` into `E199`; `sock-send` keeps the hole. A Wayland client dies this way when its compositor goes away; libwayland sends with `MSG_NOSIGNAL`.
- evidence: `lib/lowering/tal/sys.chiral:960`, `docs/elements/specs/E199-sock-send-fd-lowers-tal-SPEC.md` (the SIGPIPE measurement and the `MSG_NOSIGNAL` fold)
- checked:  2026-11-18
- owner:    `sys-face/SF15`, socket use; `native-window/W5`'s revisit (NW-01, `records/native-window.md`) left it out of W5 (its question 9), and `sock-send` can re-point onto W5's `nb-sock-send-rest` worker (`sendto` under `MSG_NOSIGNAL`) once it builds
- from:     none

### PRB-230 both memfd callers create without close-on-exec

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    source
- about:    lib/lowering/tal/sys.chiral
- found:    2026-11-18, by the `shrednet/SN4` design run (session 74287982)
- claim:    `docs/arcs/parts/sys-face-SF5.md:67` read close-on-exec at every descriptor-creating open since `E110`, `MFD_CLOEXEC` on memfd included.
- measured: `nb-sys-exec-elf-t` loads `(ti-const 1 0)` as its memfd flags (`lib/lowering/tal/sys.chiral:279`) and `nb-pool-create`'s arm does the same (`:1183`), so every pool memfd and the exec image's memfd cross `exec` into any child. `E110` (`docs/elements/catalog.md:446`) covers the pty path and the three opens only. `shrednet/SN4`'s design fixes `pool-create` (`MFD_CLOEXEC|MFD_ALLOW_SEALING`); the exec path stays.
- evidence: `lib/lowering/tal/sys.chiral:277-282`, `:1180-1184`, `docs/arcs/parts/shrednet-SN4.md` §5 question 7
- checked:  2026-11-18
- owner:    `sys-face/SF12`, close-on-exec hygiene; `pool-create`'s half by `shrednet/SN4`
- from:     none

### PRB-231 effectful TFns are rewritten by the optimizer and the reference evaluator cannot check them

- state:    OPEN
- author:   unreviewed
- found:    2026-11-18, by the `enforcement/N23` revisit (records/enforcement-arc.md EN-87, session 294b32ac)
- measured: `opt-tfns` runs before `filter-erasable` (`lib/lowering/compile-back.chiral:275`, `:182-189`) and a crossing erases to a call into its entry (`lib/lowering/tal/erase.chiral:343`), so a TFn holding a crossing is rewritten and shipped. `lib/lowering/tal/eval.chiral` models no crossing, so the per-rewrite value check `N23` designs can only read such a rewrite `vacuous`. N23's design had claimed no effectful TFn reaches `opt-tfns`.
- checked:  2026-11-18
- owner:    `enforcement/N86`

### PRB-231 the loader's cat-A crossing fence has no gate of its own

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    gate
- about:    lib/module/loader.chiral
- found:    2026-11-19, by `E347`'s SPEC run (session 74287982)
- claim:    `lib/module/loader.chiral:295-300`'s `cat-fenced` refuses a module declaring `(cat A)` that reaches a crossing.
- measured: the refusal is live under the promoted compiler (`E347`'s SPEC reads `load: module … declared (cat A) -- correctness by proof -- but reaches the crossing …`), and no phase in `tools/test/run-tests.sh` names a fixture that reaches it, so a mutant deleting the `cat-a` arm passes the suite. `E347`'s gate adds one row over its own module; the fence itself stays ungated for every other module.
- evidence: `lib/module/loader.chiral:283-300`, `:329`; `docs/elements/specs/E347-emission-discipline-connection-put-enqueues-SPEC.md` (the fence row and its mutant)
- checked:  2026-11-19
- owner:    `bridge/C2`, which gives `cat-fenced` its B and C arms with a mutant and takes the A arm's gate with them
- from:     none

### PRB-232 the capability report's A2 grade, a set of capabilities under intersection, fails the zero-product law

- state:    OPEN
- author:   unreviewed
- found:    2026-11-19, by the `enforcement/N60` research (FD-218 section 7, session 294b32ac), by arithmetic and no source
- measured: `.planning/CAPABILITY-USER-MODEL.md:75` row A2 takes sets of capabilities with `∪` as `+`, `∩` as `·` and `∅` as `0`. For two distinct kinds, `{a}·{b} = ∅` with neither factor `0`, so the zero-product law a QTT-style checker relies on fails, the same way FD-216 found for a powerset of principals. Every precedent FD-218 read carries privilege sets on the effect side, not as the usage grade.
- checked:  2026-11-19
- owner:    `enforcement/N56`, the grade signature decision (queue GS2), which must not adopt A2 as the usage semiring as written

### PRB-232 the syscall map's generator finds no crossing since TFn became TIFn

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    tool
- about:    tools/syscall-map/syscall-map.py
- found:    2026-11-19, by `E199`'s build (session 74287982)
- claim:    `docs/definitions/syscall-map.md` is generated by `tools/syscall-map/syscall-map.py --md`.
- measured: the generator's crossing regex matches `TFn`, and every crossing in `lib/lowering/tal/sys.chiral` is now typed `TIFn`, so a full `--md` run finds none: about 14 BUILT rows would read FACED or `-`, and about 30 rows are already stale. `E199` edited row 44 by hand and did not regenerate. A one-word regex change fixes the match.
- evidence: `tools/syscall-map/syscall-map.py`, `lib/lowering/tal/sys.chiral`, `docs/definitions/syscall-map.md:44`, `E199`'s landing `bc5a1a94`
- checked:  2026-11-19
- owner:    `sys-face/SF1`, the syscall map
- from:     none

### PRB-233 three tracked documents give three meanings for a `direct` roster row

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    doc
- about:    docs/arcs/README.md, docs/decisions/decision-design-before-mint.md, .planning/protocol/workflow.md
- found:    2026-11-19, by `lowering-and-emit/LE74`'s DESIGN audit (session 5ac3cc62)
- claim:    a `direct` row has one meaning across the pipeline's documents.
- measured: `docs/arcs/README.md:78` says a `direct` row carries no design and no SPEC; `docs/decisions/decision-design-before-mint.md:92-93` says such a row closes without minting; `.planning/protocol/workflow.md:66` says it mints with no SPEC. `AL11` minted `E313` and `LE74` minted `E375` under the third.
- evidence: the three lines above; `docs/arcs/parts/lowering-and-emit-LE74.md` §6; `aad189df`
- checked:  2026-11-19
- owner:    a `doc-audit` of `docs/decisions/decision-design-before-mint.md` against the other two, settling one meaning
- from:     none

### PRB-234 a re-key is said to invalidate an attacker's progress, and against tag forgery there is no progress to invalidate

- state:    OPEN
- author:   ruled 2026-11-22, `records/author-calls.md:822`: the forgery count survives rotation
- note:     none
- level:    design
- about:    docs/definitions/secure-datum-model.md, records/author-calls.md
- found:    2026-11-22, by FD-245's research run for the response ladder (session 5ac3cc62)
- claim:    on detected tamper, re-key; "a detected attack becomes a reset that invalidates the attacker's progress" (`docs/definitions/secure-datum-model.md:114-116`).
- measured: FD-245 (`records/findings.md:6893`): QUIC counts packets failing authentication across all keys of a connection, so a key update does not reset the count toward its integrity limit; DTLS 1.3 counts per key. Each forged tag is an independent guess whose success chance does not depend on the key, so a forger's cumulative chance grows with attempts, and a re-key that refills the forgery count lets it grow without bound. The claim holds for an attacker accumulating state (a partly learned key, corrupted copies) and fails for tag guessing. `records/author-calls.md:820` makes rotation the canonical refill of a channel's evidence budget.
- evidence: FD-245; `records/author-calls.md:820`, `:821`
- checked:  2026-11-22
- owner:    `alarm-response/AR6` (`docs/arcs/alarm-response-arc.md`)
- from:     none

### PRB-235 a module's extent is told by an in-band marker the module can write, so every census over `bo-read` can be routed around ⚑ *2026-11-22, widened by the adversarial check on `records/author-calls.md:830`: one author holding two adjacent modules swallows the boundary. Module A ends inside an open `(import "prelude/prelude"`, which the loader accepts whatever its arguments (`lib/surface/parse.chiral:1408`); the provider's closer and the next opener become data; module B closes the list. It loads through the real loader today and files B's `User -> I64` def under A's key. A marker nested in a datum on its own line also loads, and the `sed` readers in `shape-census.sh` and `registration.sh` count it as a key no module has.*

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    code
- about:    lib/surface/parse.chiral, lib/evidence/blob-owner.chiral, tools/test/shape-census.sh, tools/test/registration.sh
- found:    2026-11-22, by the DESIGN audit of `crypto-primitives/K76` (probes X1 to X4) and the adversarial check on `records/author-calls.md:830`
- claim:    `E219`'s census (Phase 44) refuses a crypto module that names a type from above custody; `docs/elements/specs/E219-user-naming-refusal-no-crypto-SPEC.md` rests it on each module's text being read under that module's own key
- measured: a crypto module that writes its own `(end-module "k76h/forged")` loads, because with no `(module ...)` open the loader treats the marker as a no-op (`lib/surface/parse.chiral:1336-1363`, R9); `bo-split` then files every form before the marker under the forged key, so `forge-f : User -> I64` is unseen and the census reports 0. Three more forms pass with a census of 0: a `do` slot holding a call where the module defines `<-` (X1); a `profile` naming a `target` defined outside custody that requires `User` (X2); a `target`'s own name and requirement names (X3). No live module uses any of these forms
- evidence: `docs/arcs/parts/crypto-primitives-K76.md` §7; `docs/decisions/decision-extent-boundary-paired.md` §6
- checked:  2026-11-22
- owner:    `crypto-primitives/K76`; where the extent boundary is held is `records/author-calls.md:830`
- from:     none

### PRB-236 the resolver reads imports with a grep and the loader with the parser, and the two disagree

- state:    OPEN
- author:   unreviewed
- note:     none
- level:    code
- about:    bin/chirality-resolve.sh, lib/surface/parse.chiral
- found:    2026-11-22, by the SPEC audit of `E215` (probe Q4)
- claim:    a gate that takes a module's import edges from the resolver's listing sees every import the loader follows
- measured: an `(import …)` split over two lines passes `check` and loads, and `chirality_imports` (`bin/chirality-resolve.sh:108`) does not list it; it also misses `E331`'s `carry` form. `E215`'s judge now parses imports itself with `read-all-str`, as `prog/gate-dep-seat.chiral:427` does
- evidence: `docs/elements/specs/E215-randomness-discipline-draw-happens-once-SPEC.md`, the audit record
- checked:  2026-11-22
- owner:    `enforcement/N92`
- from:     none
