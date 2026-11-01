# limits

One row per entry. The schema, the states and the two axes are in `README.md`.

### LIM-01 ledger-lint H and M are VACUOUS by decision

- state:    accepted
- author:   unreviewed
- note:     none
- level:    doc
- about:    tools/ledger-lint/ledger-lint.py
- claim:    `ledger-lint` runs 36 checks, A through AJ, re-measured 2026-09-05. It ran 19 when this row was written.
- measured: RE-MEASURED 2026-09-07 against the reporting model `e3ecd85` landed: **the vacuity holds, the tool stopped calling it clean, and this row's own check count is stale.** `ledger-lint` runs **37** checks, **A through AK**. `d5b8fad` added `check_ak` at `:2208`, which reads `records/author-calls.md`, so the 36 and the A-through-AJ the claim above carries were current on 2026-09-05 and are superseded. H and M both still raise `Vacuous`, and `git diff d5b8fad^ HEAD` leaves both function bodies untouched. Only their positions moved, +28 lines under the new `Owed` class at `:106`: H sits at `:545` where this row cited `:517`, and M at `:757` where it cited `:729`. **The subject of the row held still and the report of it moved.** Under the old tool a run whose only residue was H and M printed the two `[VACUOUS]` lines, then the footer paragraph, then `ledger-lint: clean`. `_verdict` at `:2578` now builds the last line from three counts and yields `ledger-lint: clean` only when all three read zero, so the same run today ends `ledger-lint: 2 checks that checked nothing`. **The exit code held.** `main` ends `return 2 if owed else 0` at `:2698`, `Vacuous` is collected apart from `Owed`, and a vacuous-only run still exits 0. A check that checks nothing still passes the gate, which keeps this a limit at `accepted`. What `e3ecd85` changed is that the tool's last word names the two rather than counting them into a clean verdict, which serves this row's claim rather than bounding it.
- evidence: re-runnable: `python3 tools/ledger-lint/ledger-lint.py --only H,M` prints VACUOUS for both and ends `ledger-lint: 2 checks that checked nothing` at exit 0; the same invocation of the tool at `git show d5b8fad^:tools/ledger-lint/ledger-lint.py`, run over this tree, ends `ledger-lint: clean` at exit 0. `python3 tools/ledger-lint/ledger-lint.py | grep -cE '^ +\[(ok|VACUOUS|FAIL|OWED)\]'` returns 37. `tools/ledger-lint/ledger-lint.py:545` (check H), `:757` (check M), `:106` (`Owed`), `:2208` (check AK), `:2578` (`_verdict`), `:2696-2698` (the three exit codes); commits `d5b8fad`, `e3ecd85` ⚑ **Superseded within the day, and check AI cannot see it.** `d5b8fad` added AK and this row was re-measured against 37 checks, then check **AL** landed the same day: `ledger-lint` now runs **38, A through AL**, 36 live and 2 vacuous. AI compares a row's `checked` date against the file's, so a same-day change to `tools/ledger-lint/ledger-lint.py` moves neither and the row reads current while its figure is one behind. The vacuity this row is about is unchanged: H and M still raise `Vacuous` with byte-identical bodies, and AL raises it too whenever `docs/translations/` holds no artifact.
- checked:  2026-09-07
- owner:    none
- from:     BA-03

### LIM-02 `cmd_check` runs the whole compiler, and defends it

- state:    accepted
- author:   unreviewed
- note:     none
- level:    doc
- about:    records/baseline-alignment.md
- claim:    recorded here because BA-05 has a considered defense, quoted below.
- measured: `cmd_check` compiles the unit with the real compiler and discards the ELF. Its header states the reason: "checking is compiling and throwing the ELF away, the same front end, no second implementation to drift." That is a real argument and it is why BA-05 is a classification defect rather than an architecture defect. A second front end that only type-checks would drift from the one that compiles.
- evidence: `bin/chirality:155-159`, `bin/chirality:173`
- checked:  2026-09-01
- owner:    none
- from:     BA-06

### LIM-03 the port floor is a naming boundary and buys zero bytes

- state:    accepted
- author:   unreviewed
- note:     none
- level:    source
- about:    lib/ports/ports.chiral
- claim:    nine port registries under `lib/ports/`, one per concern, with `ports/ports.chiral` as the façade.
- measured: RE-MEASURED 2026-09-06: unchanged, and the seam widened. `lib/ports/ports.chiral` has **46** importers under `lib/` and `prog/`. The file's own header still says the split is worth exactly 0 bytes at runtime, because the image is `native-lib` prepended to `link-lib` prepended to the object unconditionally. The floor is a naming boundary, which is why this is a limit at `accepted` and not a defect.
- evidence: re-runnable: `grep -rl 'ports/ports' --include='*.chiral' lib/ prog/ | wc -l` returns 46. `lib/ports/ports.chiral`
- checked:  2026-09-06
- owner:    none
- from:     BA-12

### LIM-04 `lib/evidence/ddc.chiral` has no callers for its DDC half

- state:    accepted
- author:   unreviewed
- note:     none
- level:    source
- about:    lib/evidence/ddc.chiral
- claim:    already recorded as open edge 21. Cross-referenced here rather than restated.
- measured: RE-MEASURED 2026-09-06: unchanged. `ddc-fold` and `ddc-compare` appear in exactly one file, `lib/evidence/ddc.chiral` itself, so the DDC half has zero callers. Kept on purpose: it is the quorum machinery [[goals/independent-judgment]] needs and nothing schedules yet.
- evidence: re-runnable: `grep -rl 'ddc-fold\|ddc-compare' --include='*.chiral' lib/ prog/` returns only `lib/evidence/ddc.chiral`. `lib/evidence/ddc.chiral`
- checked:  2026-09-06
- owner:    none
- from:     BA-14

### LIM-05 `lib/memory/alloc-fixed.chiral` has zero importers

- state:    accepted
- author:   unreviewed
- note:     none
- level:    doc
- about:    docs/definitions/open-edges.md
- claim:    already recorded as open edge 22. Cross-referenced here rather than restated.
- measured: RE-MEASURED 2026-09-06: unchanged. `grep -rl '(import "memory/alloc-fixed' lib prog tools` returns **0** importers. Kept on purpose so a future program can take it or `alloc-growing`, and phase 56 compiles it as an overlay (`tools/test/zero-contract.sh`, `E255`). `memory-discipline/M6` is the row that would reach it or move it to SEEDED with a reason.
- evidence: re-runnable: `grep -rl '(import "memory/alloc-fixed' lib prog tools | wc -l` returns 0. `lib/memory/alloc-fixed.chiral`, `docs/arcs/memory-discipline-arc.md`
- checked:  2026-09-06
- owner:    none
- from:     BA-15

### LIM-06 161 bare `:NN` spans have no subject a check can name

- state:    accepted
- author:   unreviewed
- note:     none
- level:    doc
- about:    tools/ledger-lint/ledger-lint.py
- claim:    the banks' detached convention is `ports.chiral` … (`:19`), a bare line span resolving against the last file named.
- measured: **RE-MEASURED 2026-09-07: unchanged in shape, and neither commit that staled this row touched the instrument.** `ledger-lint --census` reads **4,655 line-numbered spans, 2,002 of them bare `:NN`, and 937 bare with no file in the paragraph**, against 4,653 / 2,002 / 937 on 2026-09-06. The bare figures are identical and the total gained 2, which is corpus: the tool at `d5b8fad^`, run over this same tree, prints the four figures byte-identically, and `git diff d5b8fad^ HEAD` leaves `_find_src` and `check_g` alone. Both citations drifted +28 lines under the new `Owed` class at `:106`: `_find_src` sits at `:397` where this row cited `:369`, and `check_g` at `:407` where it cited `:379`. The claim the row exists to carry is unchanged: a bare span read against the wrong file is a guess, and BA-02's ctx fix is what stopped it being read against whatever resolved last.
- evidence: re-runnable: `python3 tools/ledger-lint/ledger-lint.py --census` prints 4655, 2002, 937 and 3063. The same run against `git show d5b8fad^:tools/ledger-lint/ledger-lint.py` prints the identical four. `tools/ledger-lint/ledger-lint.py:397` (`_find_src`), `:407` (check G, whose walker the census reuses); commits `d5b8fad`, `e3ecd85`
- checked:  2026-09-07
- owner:    none
- from:     BA-21

### LIM-07 the declared matrix, re-run and reconciled

- state:    accepted
- author:   unreviewed
- note:     none
- level:    doc
- about:    tools/test/mutant.sh
- claim:    `tools/test/mutant.sh:156-196` declares seven mutants, each with the rule it is expected to convict.
- measured: **RE-RUN 2026-09-06, `mutant.sh --matrix`, and reconciled at the new base.** All seven declared mutants built, all seven differ from base, and all seven reach a self-hosting fixpoint `C1 == C2`. **Every mutant is convicted by at least one phase**: `qfits-q1-accepts-all` and `strip-binder-off` by three, `qfits-q0-accepts-all` and `close-binder-off` by two, and `qjoin-q1-no-saturate`, `qjoin-q0-no-saturate` and `port-purity-off` by one each. No mutant walks.
- evidence: re-runnable: `bash tools/test/mutant.sh --matrix` (builds seven mutant compilers). `tools/test/mutant.sh:156-196`, `:198-223`
- checked:  2026-09-06
- owner:    none
- from:     GA-02

### LIM-08 syscall-manifest.sh honours the rule in its own idiom

- state:    accepted
- author:   unreviewed
- note:     none
- level:    doc
- about:    tools/test/syscall-manifest.sh
- claim:    a pre-dispatch grep scored this script at 0 gate rows and 0 mutants.
- measured: both halves of that count are wrong, and the correction belongs here because it changes where the hole is. `bash tools/test/syscall-manifest.sh` reports **12 passed, 0 failed**. Its assertion helpers are `prof` (`tools/test/syscall-manifest.sh:49`) and `poison` (`tools/test/syscall-manifest.sh:79`), which a grep for `check` or `ok` misses. `poison` is a mutant harness built into the phase: it seds the compiler's own blob, rebuilds a compiler from the poisoned stream, and asserts the rebuilt compiler refuses to emit. Four call sites at `tools/test/syscall-manifest.sh:113`, `:115`, `:118`, `:121`, of which the first is the positive control (`p;d`, the clean blob still compiles) and three are real mutants of the registry rows in `lib/lowering/tal/target-linux.manifest:23`, reached through the compiler's own blob. The harness closes three of `mutant.sh`'s four silent failures independently: `cmp -s` against the base blob refuses a poison that matched nothing (`tools/test/syscall-manifest.sh:83-85`), a build failure is reported as its own FAIL (`tools/test/syscall-manifest.sh:86-89`), and the control row runs first. It carries no equivalent of `mutant_differs` at the binary level, and the blob `cmp` stands in for it at the source level.
- evidence: `tools/test/syscall-manifest.sh:49`, `:79-101`, `:113-123`
- checked:  2026-09-04
- owner:    none
- from:     GA-06

### LIM-09 size and the fixpoint carry no signal, re-measured

- state:    accepted
- author:   unreviewed
- note:     none
- level:    doc
- about:    tools/test/mutant.sh
- claim:    `tools/test/mutant.sh:34-41` records, measured 2026-08-31, that five semantic mutants of the QTT usage audit each produced a compiler of exactly 1,098,104 B and four reached a byte-identical self-hosting fixpoint.
- measured: **RE-RUN 2026-09-06 and the claim holds at a new base.** `bin/chirality-bin` is **1,241,464 B**, against the 1,188,216 B this row recorded. **All seven mutants built at exactly 1,241,464 B**, byte-size-identical to the base, and **all seven reached a self-hosting fixpoint**. So neither size nor the fixpoint separates a mutated compiler from a correct one, which is what this row exists to say, and the new base changes nothing about it.
- evidence: re-runnable: `bash tools/test/mutant.sh --matrix` (builds seven mutant compilers). `tools/test/mutant.sh:34-41`, `:125`, `:142-147`
- checked:  2026-09-06
- owner:    none
- from:     GA-09

### LIM-10 pretty.sh runs all seventeen of the mutants it names

- state:    accepted
- author:   unreviewed
- note:     none
- level:    doc
- about:    tools/test/pretty.sh
- claim:    `tools/test/pretty.sh:22-38` maps thirteen gate rows G1 to G13 onto seventeen mutants M1 to M17, and every one of the seventeen is named in a row heading.
- measured: RE-RUN 2026-09-06: `bash tools/test/pretty.sh` reads **71 passed, 0 failed**, exit 0. The row's claim that it runs all seventeen of the mutants it names holds against a green gate.
- evidence: re-runnable: `bash tools/test/pretty.sh` reads 71 passed, 0 failed. `tools/test/pretty.sh`
- checked:  2026-09-06
- owner:    none
- from:     GA-12

### LIM-11 face.sh honours the rule on all thirteen

- state:    accepted
- author:   unreviewed
- note:     none
- level:    doc
- about:    tools/test/face.sh
- claim:    `tools/test/face.sh:56` reads that EVERY ROW CARRIES A NAMED MUTANT THAT IS RUN, and `:50-53` that the thirteenth mutant exists because G7(c)'s arity scan was the one row here nothing could redden.
- measured: RE-RUN 2026-09-06: `bash tools/test/face.sh` reads **38 passed, 0 failed**, exit 0. It honours the rule on all thirteen.
- evidence: re-runnable: `bash tools/test/face.sh` reads 38 passed, 0 failed. `tools/test/face.sh`
- checked:  2026-09-06
- owner:    none
- from:     GA-14

### LIM-12 the idiom that makes a mutant row convict its own gate row

- state:    accepted
- author:   unreviewed
- note:     none
- level:    doc
- about:    tools/test/mutant.sh
- claim:    `docs/definitions/testing-floors.md:287` binds a gate row to a mutant that is RUN, and `tools/test/mutant.sh:26-30` names the third silent failure: the mutant reddens some other row, or reddens nothing while the script still reports it as convicting.
- measured: **RE-RUN 2026-09-06.** The matrix reconciles: every mutant is convicted by at least one phase and the convicting phases are the ones whose rows re-run the judgment rather than compare a stored string. `port-purity-off` is convicted only by `profile-target`, and `qjoin`'s two mutants only by `linear-mint`, which is the single-witness shape this row names as the thing to watch.
- evidence: re-runnable: `bash tools/test/mutant.sh --matrix` (builds seven mutant compilers). `tools/test/mutant.sh:26-30`; `tools/test/pretty.sh:473`, `:501`, `:552`; `tools/test/face.sh:547-548`, `:579`, `:615`; `tools/test/row.sh:517-526`
- checked:  2026-09-06
- owner:    none
- from:     GA-15

### LIM-13 row.sh runs all thirteen, and `g4_mutant` names the row it reddens

- state:    accepted
- author:   unreviewed
- note:     none
- level:    doc
- about:    tools/test/row.sh
- claim:    `tools/test/row.sh:20-22` reads that every row that matters renders through `render-to-ansi` and READS THE EMITTED BYTE STREAM, and that every row carries a named mutant that is RUN. `:24-35` maps eight gate rows G1 to G8 onto thirteen mutants.
- measured: RE-RUN 2026-09-06: `bash tools/test/row.sh` reads **42 passed, 0 failed**, exit 0. It runs all thirteen and `g4_mutant` still names the row it convicts.
- evidence: re-runnable: `bash tools/test/row.sh` reads 42 passed, 0 failed. `tools/test/row.sh`
- checked:  2026-09-06
- owner:    none
- from:     GA-16

### LIM-14 the full-line pin closes all four silent failures, and the entry-point hazard with them

- state:    accepted
- author:   unreviewed
- note:     none
- level:    doc
- about:    tools/test/arity.sh
- claim:    `tools/test/arity.sh:75-79` reads that a build which did not happen scores `nobuild` and never `bad`, and that no pinned line below ever expects that token, so a mutant that merely fails to compile cannot wear a red row and be read as a conviction. `tools/test/mutant.sh:19-40` names the four ways the measurement fails silently, and this idiom is a second implementation of the same rule.
- measured: RE-RUN 2026-09-06: `bash tools/test/render-doc.sh` reads **20 passed, 0 failed**, exit 0. The full-line pin still closes all four silent failures.
- evidence: re-runnable: `bash tools/test/render-doc.sh` reads 20 passed, 0 failed. `tools/test/render-doc.sh`
- checked:  2026-09-06
- owner:    none
- from:     GA-18

### LIM-15 the Python tier makes no classic-tool call

- state:    accepted
- author:   unreviewed
- note:     none
- level:    doc
- about:    tools/ledger-lint/ledger-lint.py
- claim:    [[arcs/zero-python-arc]] treats the Python tier as tooling to be replaced, and enforcement requirement 5 counts its 4,786 lines in the 12,450 outside the language.
- measured: RE-MEASURED 2026-09-06: unchanged and confirmed. Every `subprocess` call across the Python tier is to `git` and there are **five** of them; zero invoke a classic Unix tool. The shape differs from the shell tier's, which is the point of this row: the Python is replaceable without composing grep, sed, sort or awk first.
- evidence: re-runnable: `grep -rhoE 'subprocess\.(run|Popen|call)' tools/*/*.py` returns 5, every one a git call. `tools/frontier/frontier.py:250-254`, `tools/doc/doc.py:204`
- checked:  2026-09-06
- owner:    none
- from:     TC-10

### LIM-16 E20 ledger says built and the pipeline index says audited

- state:    covered
- author:   ruled 2026-09-18
- note:     RULED 2026-09-18 by the author, shape A of three: E20 survives, retitled to **Typed W^X loader: `MapRW` sealed to `MapRX`** with module cell `map-seal`, and its ledger state goes `built` to `design`. That is what closes this row's disagreement, because `docs/examples/INDEX.md:68` already reads `audited` and an audited SPEC over unbuilt work is `design`. The ruling and its thirteen carriers are `records/author-calls.md:100`. The propagation closed 2026-09-18 across seventeen carriers, which is what `covered` says: the ledger reads `design`, `docs/examples/INDEX.md:68` reads `audited`, and an audited SPEC standing over unbuilt work is that state, so the two registries no longer disagree.
- level:    element
- about:    E20
- claim:    docs/elements/ledger.md marks E20 `built`; docs/examples/INDEX.md marks it `audited`, awaiting implementation.
- measured: records/ledger-reconciliation.md measured the two cells as naming different things. There is no nb-blit and no mmap-to-mprotect code loader under lib/; lib/module/loader.chiral is the compiler's module loader by its own header and the name is a collision. The mmap/mprotect pair in compile-emit is E89/E91's arena reserve-commit, never a W-to-X transition, and the W^X half is not held: x64/elf.chiral:59-60 emits one RWX PT_LOAD. Naming the surviving element is an author call.
- evidence: records/ledger-reconciliation.md, lib/lowering/x64/elf.chiral:59-60, records/author-calls.md:100
- checked:  2026-09-18
- owner:    `substrate-floor/SU1`
- from:     none

### LIM-17 E26 ledger says built and the pipeline index says audited

- state:    accepted
- author:   unreviewed
- note:     none
- level:    element
- about:    E26
- claim:    docs/elements/ledger.md marks E26 `built`; docs/examples/INDEX.md marks it `audited`.
- measured: records/ledger-reconciliation.md qualified it PARTIAL 2026-09-04. The crossing half is real, halt declared at lib/ports/process.port:14, and the typed alarm is not built: E42 built the shape instead and names the typed alarm as residue, hard-gated on E39, which is still `design`.
- evidence: records/ledger-reconciliation.md, lib/ports/process.port:14
- checked:  2026-09-05
- owner:    none
- from:     none

### LIM-18 E101 ledger says built and the pipeline index says audited

- state:    accepted
- author:   unreviewed
- note:     none
- level:    element
- about:    E101
- claim:    docs/elements/ledger.md marks E101 `built`; docs/examples/INDEX.md marks it `audited`.
- measured: records/ledger-reconciliation.md measured a genuine PARTIAL on E26's precedent. The element's title names two files: lib/surface/sexp.chiral landed in full and lib/surface/parse.chiral did not, its p-err still carrying a bare string with no position.
- evidence: records/ledger-reconciliation.md, lib/surface/sexp.chiral:137
- checked:  2026-09-05
- owner:    none
- from:     none

### LIM-19 E16 names register allocation as a deliverable and nregs is a high-water counter

- state:    to-plan
- author:   unreviewed
- note:     none
- level:    element
- about:    E16
- claim:    `docs/elements/catalog.md` E16 reads `Lowering: pure→tal, register/slot alloc, non-tail case outlining, preserve-check`, and `docs/arcs/enforcement-arc.md` states `Three of the four deliverables are built and the fourth never runs`, the fourth being the preserve-check.
- measured: **There is no register allocator, so the second deliverable is a slot count and a prologue.** [[records/findings]] FD-19 measured it and this row re-took it: `nregs` (`lib/lowering/tal/ssa.chiral:40`) is the fresh-register high-water mark, `ck-fn` binds and ignores it, `optimize` threads it unchanged through `fold` (`:140`) and `dead` (`:192`), and its one real consumer is `emit-core.chiral:533` handing it to `(mach-pro m)` (`mach.chiral:64`), which emits one stack slot per SSA register. Grepped over `lib/lowering/`: zero occurrences of colouring, interference or liveness outside `optimize.chiral:142`'s DCE fixpoint, and the single `spill` string is a comment at `emit-core.chiral:423` about the outgoing stack zone. So slot allocation exists in its most trivial form and register allocation does not exist at all. ⚑ **This is a wording defect rather than a build defect.** One slot per SSA register is a correct strategy and nothing here says the tree should have an allocator. What the row records is that a deliverable named in the element's own title is counted among the three that are built. ⚑ **And it bears on the conformance queue.** FD-19 measured the published position that where allocators exist they CONSUME the register types: CompCert's is an external oracle and `transf_function` hands `type_function`'s `regenv` to the validator (`COMPCERTALLOC`). So an allocator added later is the natural consumer of exactly the type information `.planning/TAL-CONFORMANCE-QUEUE.md` is about, and adding one before the types are total would be building the consumer first.
- evidence: `docs/elements/catalog.md` E16, `lib/lowering/tal/ssa.chiral:40`, `lib/lowering/mach/emit-core.chiral:533`, `lib/lowering/mach/mach.chiral:64`, [[records/findings]] FD-19
- checked:  2026-09-08
- owner:    none
- from:     FD-19

### LIM-20 check AI reads git commit dates, so any history rewrite invalidates the register

- state:    accepted
- author:   unreviewed
- note:     none
- level:    doc
- about:    tools/ledger-lint/ledger-lint.py
- claim:    `records/lenses/README.md` and `records/README.md` both state the rule check AI enforces, quoted in its own docstring: `A row whose checked: date predates the last change to the files it cites is unverified.`
- measured: **AI reads git commit dates, so a history rewrite invalidates every row at once and the check cannot tell a real staleness from the rewrite.** `check_ai` (`tools/ledger-lint/ledger-lint.py:2129-2135`) resolves a cited path's last change with `git log -1 --format=%cs -- <path>`, cached per file. That is the repository's record of when a file moved, not a fact about the file's content. Measured 2026-09-08: this session's history was collapsed into a single commit dated that day, and AI went from **2 violations to 79** with no row's content and no cited file's content having changed. The other twelve violations in that run were the pre-existing `[R]`, `[F]` and `[AC]` set. ⚑ **The cost is that the register goes quiet by going loud.** A genuinely stale row is now one of 79 identical-looking lines, so the signal AI exists to give is unreadable until something re-dates the rows. A squash, a rebase, a fresh shallow clone or a filesystem restore all reproduce it. ⚑ **Not proposing the fix here.** Content hashing, an explicit `verified-against:` field, or accepting the coupling and re-verifying after a rewrite are three shapes and this row picks none.
- evidence: `tools/ledger-lint/ledger-lint.py:2117-2135`, `records/lenses/README.md`, `records/README.md`
- checked:  2026-09-08
- owner:    none
- from:     none

### LIM-21 the Poly1305 kernel's whole arithmetic argument is a comment, where the claim is that the type is the proof

- state:    to-plan
- author:   unreviewed
- note:     none
- level:    source
- about:    lib/crypto/poly1305.chiral:11-14
- claim:    `PRINCIPLES.md:51` is principle 2, everything is a process and the type is the whole cost, and `:155` states the tree's own reading of where one source of truth suffices: `of truth is right when the thing is provable (P2, the type is the proof) and wrong` otherwise. `lib/typing/refine.chiral:13-18` is the machinery that would hold a numeric bound in a type.
- measured: **2026-09-09: the correctness argument for the most bound-sensitive kernel in the tree is prose, and a reader is what checks it.** `lib/crypto/poly1305.chiral:11-14` carries the whole of it: five 26-bit limbs in the donna shape, a block add lifting an `h` limb toward `2^27`, each product in `f-mul` under `2^53`, each five-term sum with its weight-5 folds under `21 * 2^53 < 2^58`, signed `I64` holding every intermediate with no `mulhi`. The derivation was reproduced on 2026-09-09 and it is forced: with `n` limbs of `b` bits over `2^130 - 5` the worst intermediate runs about `n * 5 * 2^(2b)` against 63 usable bits, so `n = 4` at `b = 33` needs 70.3 bits and overflows, `n = 6` at `b = 22` fits and pays 36 partial products against 25, and `n = 5` at `b = 26` fits at 56.6 bits and divides 130 exactly. **26 is forced by the arithmetic, so the 40 percent occupancy of each 64-bit word is a consequence of the modulus and no part of it is a preference.** None of that reaches a type. The limbs are plain `I64`, and the module's own preamble at `:3` already says the preconditions are stated rather than typed under the `N01` SPEC decision. `GAP-23` and `GAP-24` are the two absences behind this and neither alone closes it, which is why nothing owns it yet.
- evidence: `lib/crypto/poly1305.chiral:3`, `lib/crypto/poly1305.chiral:11-14`, `PRINCIPLES.md:51`, `PRINCIPLES.md:155`, `lib/typing/refine.chiral:13-18`
- checked:  2026-09-09
- owner:    none
- from:     none

### LIM-22 check AI is keyed on whole files, so repairing one row stales every row citing it

- state:    accepted
- author:   unreviewed
- note:     none
- level:    doc
- about:    tools/ledger-lint/ledger-lint.py
- claim:    `records/lenses/README.md` and `records/README.md` state the rule check AI enforces, quoted in its own docstring: `A row whose checked: date predates the last change to the files it cites is unverified.` `records/lenses/README.md`'s `Changing a row` rule prescribes bumping `checked:` when a row is repaired.
- measured: **AI resolves a FILE, so repairing one row stales every row that cites the file holding it, and the prescribed repair is net worse on the count.** `check_ai`'s `last_change` (`tools/ledger-lint/ledger-lint.py:2129-2135`) runs `git log -1 --format=%cs -- <path>` per cited path and caches per file, so the granularity is the file rather than the row or the claim. Measured 2026-09-11 by the `enforcement/N18` revisit: bumping `PRB-82`'s `checked:` cleared PRB-82's own AI row and **raised three others**, `BR-10`, `FD-24` and `FD-26`, each of which cites `records/lenses/problems.md`; appending EN-34 to `records/enforcement-arc.md` raised `BR-03` and `EN-33` the same way. Net 125 to 131 for a repair the README prescribes. ⚑ **The blast radius is the register's own shape.** 85 citations of the lens files sit across six record files, `baseline-alignment` 32, `enforcement-arc` 19, `findings` 17, `tooling-classification` 10, `gate-audit` 4 and `bounds-residue` 3, so any lens edit can stale any of them. The four lenses being one file each is what turns a row-level repair into a file-level event. ⚑ **Distinct from [[records/lenses]] LIM-20**, which is the same check reading git dates so a history rewrite invalidates the register wholesale. That row is about the date SOURCE and this one is about the KEY. Both make a real staleness unreadable, and the two compose: after the 2026-09-08 history collapse the register carried 79 false rows, and each honest repair since has added more. ⚑ **Not proposing the fix.** Per-row content hashing, a `verified-against:` field naming a span rather than a file, splitting the lenses into a file per row, or accepting the coupling are four shapes and this row picks none.
- evidence: `tools/ledger-lint/ledger-lint.py:2117-2135`, `records/lenses/README.md`, `records/README.md`, `records/enforcement-arc.md` EN-34
- checked:  2026-09-11
- owner:    none
- from:     none

### LIM-23 scriba's cursor desyncs on a line wider than the terminal, recorded 2026-08-14 and not re-observed

- state:    to-plan
- author:   unreviewed
- note:     none
- level:    goal
- about:    [[goals/local-ai]] condition 2, lib/protocol/render.chiral:335-341
- claim:    `docs/goals/local-ai.md:58-60` states condition 2 as *"TUI through scriba for full interaction."*, with every part of a run authored, composed, fired, watched and revised from `prog/scriba/`.
- measured: **Read 2026-09-29 from the record, and the behaviour itself stays unobserved since 2026-08-14.** This run has no interactive terminal to observe it in. `.planning/archive/handoffs/MINI-RUSH-HANDOFF.md:323-324` sits in a snapshot its header at `:7` dates as implemented through 2026-08-14, and reads *"Remaining known limit: long-line cursor wrap desyncs"*. The same sentence names a cell-grid renderer as what it needs and flags it do-not-half-fix. The renderer today turns terminal wrap off. `lib/protocol/render.chiral:340` defines `ansi-nowrap`, and the comment at `:335-339` gives the reason: with wrap on, a line wider than the terminal wraps and the next line's `ansi-goto` overwrites the wrapped tail, and with wrap off the overflow clips at the right edge. `:465-468` states that nothing in `Rendering` reflows and that render-to-ansi never wraps by column. `docs/examples/S17-manas-token-streaming.md:356-358` calls that clip the known cursor/wrap limitation, and `:484-487` names a cell-grid renderer as the fix. So the recorded desync and today's clip may be one shortfall seen before and after `ansi-nowrap`, and which of the two a long line shows now is unmeasured. The grid exists as `E111`, `Grid` at `lib/protocol/grid.chiral:28`, SEEDED. `terminal/TM6` at `docs/arcs/terminal-arc.md:196` brings the grid to a root outside the samples and does not make the editor render through it. `docs/arcs/scriba-arc.md:47-62` states four requirements and none of them concerns line width, so a roster row there would serve no requirement.
- evidence: `.planning/archive/handoffs/MINI-RUSH-HANDOFF.md:7`, `:323-324`, `lib/protocol/render.chiral:335-341`, `:465-468`, `docs/examples/S17-manas-token-streaming.md:356-358`, `:484-487`, `lib/protocol/grid.chiral:28`, `docs/arcs/terminal-arc.md:196`, `docs/arcs/scriba-arc.md:47-62`
- checked:  2026-09-29
- owner:    none
- from:     none

### LIM-24 no check shows the built Keccak-f[1600] module is a bijection over every state

- state:    accepted
- author:   ruled 2026-10-03
- note:     *"Drop and doc the rest properly"*, on the small members f[25], f[50] and f[100], said after the session stated that dropping them costs the one check that proves bijectivity over every state
- level:    arc
- about:    [[arcs/crypto-primitives-arc]] requirement 3
- claim:    `docs/arcs/crypto-primitives-arc.md:107` is requirement 3, correctness checked by laws and by a differential beside the vectors, and its ladder once ran bijectivity exhaustively over the 2^25 states of Keccak-f[25]
- measured: **2026-10-03: the tree builds one width, 1600, and no width it builds admits a whole-state check.** `records/author-calls.md:78` rules Keccak-f[1600] alone and `:661` rules the small members out. The gate at `docs/arcs/crypto-primitives-arc.md:1016` holds of the built module what its checks 2 to 7 hold: χ exhaustive over a 5-bit row, π over the 25 positions, ρ and θ on unit states with θ's linearity sampled, and the permutation against its inverse on sampled states. The published object is a bijection; that the built module is one over all 2^1600 states is shown nowhere
- evidence: `records/author-calls.md:78`, `records/author-calls.md:661`, `docs/arcs/crypto-primitives-arc.md:107`, `docs/arcs/crypto-primitives-arc.md:1016`, `docs/arcs/crypto-primitives-arc.md:1080-1090`, `records/crypto-primitives.md:121-128`
- checked:  2026-10-03
- owner:    none
- from:     none

### LIM-25 a guard whose subject is a compound term, such as `(+ off len)`, teaches the refinement nothing; the term bound to a variable first proves

- state:    accepted
- author:   unreviewed
- note:     none
- level:    source
- about:    docs/definitions/status-ledger.md:208, refinement path-sensitivity
- claim:    `docs/definitions/status-ledger.md:208`, the **Refinement types** row, scopes path-sensitivity to an atom over a constant or a bare in-scope variable.
- measured: **2026-10-04, by the K5 design and its audit (`4936306`, `8a6fa30`).** A write whose end offset is refined to at most a mark's `size`, guarded by `(<=i (+ off len) size)`, is refused `cannot prove refinement` (probe P11). The same end bound first to a def parameter, or by a `let`, proves and runs (exit 10). Inside the ledger's stated scope, so a limit: every bounded write in E217 binds its end before the guard. PRB-114, two guards joined by `and`, is its neighbour.
- evidence: `docs/arcs/parts/crypto-primitives-K5.md:117`; `docs/definitions/status-ledger.md:208`; `records/lenses/problems.md` PRB-114.
- checked:  2026-10-04
- owner:    none
- from:     none

### LIM-26 another process that reads the kernel generator before it is seeded lowers every root this program draws to 136 bits, and nothing here refuses it

- state:    accepted
- author:   unreviewed
- note:     none
- level:    arc
- about:    E215 law 1 and law 4, `docs/arcs/parts/crypto-primitives-K18.md:294`
- claim:    E216's law C1 (`docs/arcs/parts/crypto-primitives-K35.md:199`, `:206-207`) takes a root key at 256 bits of min-entropy, and E215's law 4 (`docs/arcs/parts/crypto-primitives-K18.md:294`) states the canonical kernel conditions under which a seeded draw carries it.
- measured: **2026-10-04, FD-98 and CP-30.** BSI bounds the root at 136 bits when any caller reads `/dev/urandom` or `getrandom` with `GRND_INSECURE` before the generator is seeded (KEBSIRNG:3205, :3210). E215's law 1 makes this program's own draws wait for readiness through `getrandom` with `GRND_NONBLOCK`; it reaches no other process on the same kernel, so an early reader elsewhere lowers every root drawn here and no design in the arc refuses it.
- evidence: `records/findings.md` FD-98 (`:3680`); `.planning/sources/KEBSIRNG.txt:3205`, `:3210`; `docs/arcs/parts/crypto-primitives-K18.md:294`; `records/crypto-primitives.md` CP-30.
- checked:  2026-10-04
- owner:    none. The target declaration (`crypto-primitives/K13`) could state that no early reader runs on the canonical target; whether that is a declaration or a refusal is open.
- from:     none

### LIM-27 the syntactic call graph misses a call made through a function parameter

- state:    accepted
- author:   unreviewed
- note:     none
- level:    arc
- about:    lib/module/sig-derive.chiral:100 `scan-calls`, lib/typing/row-infer.chiral:111, :135
- claim:    K33's census (`docs/arcs/parts/crypto-primitives-K33.md`, `186b18d`) checks that no def in a frequent position reaches a module declared rarer, by the closure of `scan-calls` over the resolved blob.
- measured: **2026-10-04, K33 probe P6.** The full parse, scan and closure pipeline runs natively and finds a reach through a helper (P1), and it misses a call made through a function parameter. The design closes the gap with an escape rule: a closure that applies a parameter also reaches every def the blob names as a value. That over-approximates, so a false refusal is the cost.
- evidence: `docs/arcs/parts/crypto-primitives-K33.md` §2 probes P1, P5, P6; `lib/module/sig-derive.chiral:100`; `lib/typing/row-infer.chiral:111`, `:135`.
- checked:  2026-10-04
- owner:    none
- from:     none

### LIM-28 a holder type a crypto module declares itself, under a neutral name, passes the user-naming census

- state:    accepted
- author:   unreviewed
- note:     none
- level:    arc
- about:    E219 (`crypto-primitives/K17`), `docs/arcs/parts/crypto-primitives-K17.md` §5 Q7, `docs/elements/specs/E219-user-naming-refusal-no-crypto-SPEC.md` §4
- claim:    E219 refuses a symbol in a crypto module whose owning module lies outside the allowed set, and a declared name whose segment is user, principal, identity, permission, holder or acl.
- measured: **2026-10-04, K17 design and DESIGN audit.** A type a crypto module declares locally is owned by that module, so the census admits it, and a neutral name passes the word list. No audit charter carries a row that reads a crypto element's declared types, so nothing standing catches it.
- evidence: `docs/arcs/parts/crypto-primitives-K17.md` §5 Q7, Q11; §6 gate rows.
- checked:  2026-10-04
- owner:    none
- from:     none

### LIM-29 the built Poly1305 selects its final result with a branch on a secret carry

- state:    accepted
- author:   unreviewed
- note:     none
- level:    arc
- about:    `lib/crypto/poly1305.chiral:130-133`, `crypto-primitives/K56`, `K54`
- claim:    The tag of the built Poly1305 is computed with no secret-dependent branch.
- measured: **2026-10-04, K56 design.** The final reduction picks between the reduced and unreduced limbs with `(case (<i g4 67108864) ...)` at `:130`, a branch on a value derived from the key and message, the hazard RFC8439:1450-1466 names. It stays a named limit until the constant-time primitive `K54` lands last in the arc (`records/author-calls.md:672`); the K56 design measured that a masked select passes every vector, law and mutant of the planned gate, so the rewrite lands under that gate unchanged. **2026-10-14, K56 revisit (`106ec37`).** The masked select, run natively on the live module (`2e20161`), is green on all 26 rows; the rows that convict a boundary fault in any rewrite are A.3 #5 and f-final(p) = 0 (`docs/arcs/parts/crypto-primitives-K56.md:416`, `:434`, `:455`).
- evidence: `lib/crypto/poly1305.chiral:130-133`; `docs/arcs/parts/crypto-primitives-K56.md` §2, §5; `.planning/sources/RFC8439.txt:1450-1466`.
- checked:  2026-10-14
- owner:    none
- from:     none
