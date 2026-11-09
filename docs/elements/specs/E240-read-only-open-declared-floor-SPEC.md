---
element: E240
slug: read-only-open-declared-floor
title: "**The read-only open declared in the floor: open-ro beside open-rw and open-create in lib/ports/file.port, routed to nb-sys-open-ro, and …"
design: arcs/parts/tool-authority-TA1.md
status: implemented
updated: 2026-11-08
---

# E240 SPEC: **The read-only open declared in the floor: open-ro beside open-rw and open-create in lib/ports/file.port, routed to nb-sys-open-ro, and …

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/tool-authority-TA1.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

## 1. Deliverable

- **After this runs:** `lib/ports/file.port` declares
  `(extern open-ro (=> Bytes I64))` beside `open-rw` and `open-create`, the
  routing reads `"open-ro" -> "nb-sys-open-ro"`, and the six modules that
  declared `(extern openat (=> Bytes I64))` outside `lib/ports/` import
  `ports/file` on that line instead. The flag word stays `O_RDONLY` with
  `AT_FDCWD`, byte for byte (`lib/lowering/tal/sys.chiral:33-34`).
- **Chosen shape:** Shape B of the design
  (`docs/arcs/parts/tool-authority-TA1.md:188-202`, called at `:233-244`): the
  crossing named for its mode, the wrapper renamed to match its siblings, the
  declaration lines replaced by imports in place (`:245-251`), and the whole cut
  in one commit (`:252-262`).
- **Precondition of implement, met:** the `revisit` of
  [[arcs/tool-authority-arc]] triggered by this mint, scoped by the design's Q2
  (`docs/arcs/parts/tool-authority-TA1.md:267`), landed as [[records/tool-authority]]
  TA-02 (AMEND, 2026-10-05). The `TA1` row (`docs/arcs/tool-authority-arc.md:205`)
  now names `open-ro` and the six lowering lines that move, and requirements 1
  and 2 (`:150-166`), the rows `TA3`, `TA4`, `TA9` and `TA13` (`:207-217`) and
  the G1/G2 rows (`:93-99`) read the E240 outcome. *"so nothing under
  `lib/lowering/` moves"* no longer stands. Implement may start.
- **Prior art.** `records/findings.md` FD-124 (`:4180`) pins it. Go's `os.Open`
  is `OpenFile(name, O_RDONLY, 0)` and Rust's `File::open` is an alias over
  `OpenOptions`, so both ship a named read-only open defined over a general one.
  No pinned source makes the open's name an authority boundary (FD-124 item 7,
  `:4196`). The ground for `open-ro` as a crossing of its own is the tree's
  registry rationale at `lib/ports/file.port:3-7`. This stage ran no new search.
  FD-124 item 7's unrun queries (cap-std, E, Pony files, Landlock, `pledge(2)`,
  `fuchsia.io`) stay owed research. No step below reads them, since the shape is
  settled and the build relies on no outside source.
- **Non-goals:** the flag word's comment (`tool-authority/TA3`), `O_CLOEXEC` on
  the read-only open (`tool-authority/TA4`), a dirfd-relative open
  (`tool-authority/TA9`), the tree-wide placement check
  (`tool-authority/TA12`), a linear `Fd` result (`tool-authority/TA13`), the raw
  `close` declared beside three of the six (`tool-authority/TA15`), and
  `raw-proc-spawn` (`tool-authority/TA2`).

## 2. What the code forces

Every claim in the design's §2 and §6 was re-read at its line at `c03033c`, and
re-read at `5b58783` by the SPEC audit, 2026-10-05. Only the test floor moved
between the two (E208 step 1), and its lines are cited at the later state.

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `lib/ports/file.port:14-15` | two externs, `open-rw` and `open-create`; `open-ro` appended after `:15` | as assumed. `:3` reads *"The two openat crossings"* and `:9` reads *"Both return a raw fd"* | constrains: `:9` changes with `:3` |
| `lib/ports/ports.chiral:19`, `:35` | the façade lists `ports/file` at `:19` and imports it at `:35` | `:19` lists `open-rw / open-create`; `:35` is `(import "ports/file")` | agrees |
| `lib/lowering/tal/crossing-wraps.chiral:20` | `(pair "openat" "nb-sys-openat")` | as assumed; the siblings sit at `:34-35` | agrees |
| `lib/lowering/tal/sys.chiral:27-37` | the wrapper `nb-sys-openat-t`, label at `:31`, flags constant `0` at `:34` | as assumed; `AT_FDCWD` is `ti-const 2 -100` at `:33` | agrees |
| `lib/lowering/tal/sys.chiral:648`, `:1343` | a sibling comment and the `sys-lib` list entry name `nb-sys-openat-t` | as assumed. The `ti-call` to `nb-sys-open-rw` inside `nb-spawn-in-pty-t` is the read-write wrapper's and stays | agrees |
| `lib/lowering/tal/target-linux.manifest:46` | the syscall row `(sys-row "nb-sys-openat" 257)` | as assumed. `ck-tiprog` keys the row by wrapper name and refuses the emit on a miss (`lib/lowering/compile-emit.chiral:353-354`) | constrains: a second coupling inside the one commit |
| `lib/lowering/tal/erase.chiral:220`, `:173` | a call spelled `openat` reaches no wrapper once the routing keys `open-ro`, and is refused `prim not in native subset` | `:220` looks the op up in `crossing-wraps`; `:171-173` falls to `prim2lib`, whose table holds no `openat`, then to the refusal | agrees |
| `lib/module/loader.chiral:472-475`, `:464-467` | `r-redeclared` refuses a second declaration of one name; a `=>` extern with no caller still loads | as assumed | agrees |
| `lib/sys-linkage.chiral` | absent, named at `crossing-wraps.chiral:8-10` as the routing invariant's other half | absent at that path. The module lives at `lib/lowering/tal/sys-linkage.chiral` and derives `sys-bindings` from `crossing-wraps` (`:87-93`), so it follows the rename with no edit | constrains: no edit; the stale path is residue (§5) |
| the six declarations | `lib/module/resolve.chiral:49`, `prog/wield.prog:14`, `prog/paren-audit.prog:36`, `prog/prose-lint.prog:45`, `prog/samples/e106_drain_control.prog:18`, `prog/shape-census.prog:58` | as assumed. Each sits after its file's imports and before its first `def` (`:54`, `:17`, `:38`, `:47`, `:21`, `:60`). Both resolvers read an import anywhere in a file: `collect-imports` walks every form (`lib/module/resolve.chiral:74-96`) and `chirality_imports` greps every non-comment line (`bin/chirality-resolve.sh:108-120`) | agrees |
| `ports/file` in each closure | five of the six hold it; `e106` does not | `chirality_blob_file lib:prog <root>` re-run: `ports/file` counts 1 in `prog/wield.prog`, `prog/paren-audit.prog`, `prog/prose-lint.prog`, `prog/shape-census.prog`, `prog/resolve.prog`, `prog/test-runner.prog` and `tools/test/samples/e170_resolve_observe.prog`; `prog/samples/e106_drain_control.prog`'s blob holds one module | agrees |
| the 11 call sites in 8 files | `resolve.chiral:201`, `lib/evidence/test-floor.chiral:252`, `:496`, `e106_drain_control.prog:34-36`, `wield.prog:37`, `paren-audit.prog:213`, `prose-lint.prog:233`, `shape-census.prog:596`, `e170_resolve_observe.prog:41` | `grep -rnI openat lib prog tools` finds exactly these 11 calls. Every other hit is a comment, a declaration, the routing, the wrapper, the manifest row, the trace string at `prog/wield.prog:39`, or the syscall-class regex at `tools/syscall-map/syscall-map.py:45` | agrees |
| `prog/compiler.prog`'s closure | 61 modules; `ports/file`, `crossing-wraps`, `sys`, `target-linux` inside; `module/resolve` outside; no `(extern openat` | re-measured: 61, then 1, 1, 1, 1, 0, 0. `lowering/tal/sys-linkage`, `lowering/tal/erase` and `module/loader` are inside; `evidence/test-floor` and `protocol/term` are outside | agrees |
| the wrapper label in emitted bytes | not measured, so the first agreement is `C1 == C2` or `C2 == C3` | `bin/chirality-bin` (1,261,944 bytes) holds `nb-sys-openat` once, at byte 1,245,071, near `nb-sys-open-rw` at 1,244,839, and holds the def name `nb-sys-openat-t` zero times. The label reaches the compiler's own ELF | constrains: first agreement expected at `C2 == C3`, and every program's ELF expected to change |
| `docs/arcs/tool-authority-arc.md:151` | the requirement 1 grep returns zero after the cut | the grep is `extern openat\|extern open-ro\|extern raw-proc-spawn` outside `lib/ports/` (TA-02). At HEAD it returns eight lines in eight files, the six `openat` declarations and two `raw-proc-spawn` (`lib/runtime/proc.chiral:110`, `prog/shilpa/turn.chiral:46`), which are `tool-authority/TA2`'s. After the cut it returns those two, and `lib/ports/file.port`'s `open-ro` line only if the `lib/ports/` filter is dropped | constrains: the land check reads the `openat` half (§3 step 2) |
| comments that place the declaration | `resolve.chiral:47-48`, `lib/evidence/test-floor.chiral:39`, `:77-83` | as assumed. `prog/test-runner.prog:19-21` also places the name, *"openat / run-elf -> named ONCE, in test-floor.chiral"*, and is already false at HEAD | constrains: one comment added to step 1 |
| the design's 25 in-floor call sites | `open-rw` and `open-create` called at 25 sites in 17 files | 27 matches of `(open-rw ` or `(open-create ` in 17 files, two of them comments (`prog/scriba/file-io.chiral:194`, `prog/samples/e124_adopt_roundtrip.prog:4`) | agrees |
| the docs pass | 25 citations to the six lines in two docs; six docs name `nb-sys-openat` | re-read 2026-10-05: `docs/arcs/tool-authority-arc.md` holds 21 after TA-02, and the E208 SPEC 6 (1 each). `grep -rln nb-sys-openat docs` lists the six named docs, the arc, the TA1 design, the E208 SPEC (`:248`, already in step 3) and this SPEC | agrees |

- **Constraints carried into §3:**
  1. `lib/ports/file.port:9` changes with `:3`.
  2. `prog/test-runner.prog:19-21` is restated with the other placement
     comments.
  3. The manifest row at `target-linux.manifest:46` is keyed by the wrapper
     label and checked at every emit (`compile-emit.chiral:353-354`), so it
     renames in the commit that renames `sys.chiral:31`. That is a second tie,
     beside erase's refusal (`erase.chiral:173`), holding the cut in one commit.
  4. The label is in the emitted bytes, so `C1` (old generator, old label in its
     own `link-lib`) and `C2` differ, and the expected first agreement is
     `C2 == C3`. A `C1 == C2` would contradict the byte count above, and the
     commit names it if it happens.
  5. `open-ro` is one byte longer than `openat` and `link-lib` rides in every
     program (`lib/ports/ports.chiral:26-29`), so the six roots' ELFs are
     expected to differ before and after. The comparison records sizes and is
     no identity check. The behavioural checks in step 2 carry the weight.
  6. The land check reads `grep -rn 'extern openat' lib prog tools`, zero lines
     expected. The full requirement 1 grep is expected to return exactly the two
     `raw-proc-spawn` lines.
  7. E208 step 1 is built (`4ec71cc`, `f069869`): the floor's pure core moved
     to the tracked `lib/evidence/expect.chiral` and the test floor is 908
     lines. The floor's two calls are in `observe` and in `oracle-ask`'s
     `or-fixed` arm, and its placement comments are the `module/resolve` import
     note and the ⚑ note above `run-elf`. This SPEC cites the floor at that
     state. Implement still locates those sites by symbol at its own HEAD, and
     no part of E208 step 1 is left for the cut to interleave with.
- **Refusals:** none. No target refuses Shape B.
- **Not re-measured:** the design's uid-0 measurement that `O_RDWR` on
  `/proc/self/exe` is refused `ETXTBSY` (-26) while `O_RDONLY` returns a
  descriptor (`docs/arcs/parts/tool-authority-TA1.md:93-100`). This stage's
  probe was blocked at the harness and did not run. The gate's rows 1 and 2 rest
  on that measurement and on the E208 SPEC's
  (`docs/elements/specs/E208-gate-judge-floor-adopted-native-SPEC.md:248`), and
  the gate runs them when it lands.

## 3. Change plan (ordered, commit-sized)

Step 0 is a precondition. Steps 1 to 3 are **one commit**, tied by §2
constraint 3 and the design's `:264-274`, built 2026-10-05 (`89133aa`, `7c7686e`; C1 == C2 == C3, 1,261,944 B, `fe675d1`). Step 4 is a later
commit, the gate in a phase of its own. ⚑ *Read "lands with E208 step 3" until 2026-11-08: E208 is built in full (`docs/elements/ledger.md:479`) and its step 3 carried no `open-ro` row.*

### Step 0: the tool-authority arc revisit (precondition, met)
- **Target:** [[arcs/tool-authority-arc]], scoped by the design's Q2
  (`docs/arcs/parts/tool-authority-TA1.md:267`). It also owned requirement 1's
  file list, which named `prog/shilpa/turn.chiral:46` among the "six" and
  omitted `prog/shape-census.prog:58`; the list now names all eight files
  (`docs/arcs/tool-authority-arc.md:150-161`).
- **Change:** landed as [[records/tool-authority]] TA-02, 2026-10-05. Nothing
  is owed here before implement.
- **Size:** done.

### Step 1: the source cut (compiler source)
- **Targets and changes:**
  - `lib/ports/file.port`: append after `:15`
    `(extern open-ro       (=> Bytes I64))     ; openat O_RDONLY, NUL-term path -> fd | -errno`.
    The comment states the access mode and no flag word, which is
    `tool-authority/TA3`'s. `:3` reads "three openat crossings"; `:9` reads
    "All three return".
  - `lib/ports/ports.chiral:19`: `open-ro / open-rw / open-create`.
  - `lib/lowering/tal/crossing-wraps.chiral:20`:
    `(cons (pair "open-ro" "nb-sys-open-ro")`.
  - `lib/lowering/tal/sys.chiral`: `:30` `nb-sys-open-ro-t`, `:31` label
    `"nb-sys-open-ro"`, `:1343` list entry `nb-sys-open-ro-t`, and `:648`
    *"The O_RDWR sibling of nb-sys-open-ro-t"*. `:27`'s comment keeps
    `openat(…)`, which names the syscall. `:33-34` untouched.
  - `lib/lowering/tal/target-linux.manifest:46`:
    `(sys-row "nb-sys-open-ro"      257)`.
  - The six declaration lines become `(import "ports/file")` on the same line:
    `lib/module/resolve.chiral:49`, `prog/wield.prog:14`,
    `prog/paren-audit.prog:36`, `prog/prose-lint.prog:45`,
    `prog/samples/e106_drain_control.prog:18`, `prog/shape-census.prog:58`.
  - The 11 calls `openat` to `open-ro`: `lib/module/resolve.chiral:201`,
    `lib/evidence/test-floor.chiral:252`, `:496`,
    `prog/samples/e106_drain_control.prog:34`, `:35`, `:36`,
    `prog/wield.prog:37`, `prog/paren-audit.prog:213`,
    `prog/prose-lint.prog:233`, `prog/shape-census.prog:596`,
    `tools/test/samples/e170_resolve_observe.prog:41`.
  - Placement comments restated: `lib/module/resolve.chiral:47-48` (the open
    comes from `ports/file`), `lib/evidence/test-floor.chiral:39` and `:77-83`
    (the floor reaches `open-ro` through the resolver's import of `ports/file`,
    and the redeclaration it records is now `open-ro`'s), and
    `prog/test-runner.prog:19-21` (`open-ro` lives in `ports/file`, `run-elf` in
    the test floor).
  - Comments that name the syscall stay as written: `prog/wield.prog:1`, `:10`,
    the trace string at `:39`, `lib/protocol/term.chiral:133`, `:140`,
    `prog/scriba/file-io.chiral:28`, `lib/evidence/test-floor.chiral:484`,
    `lib/evidence/expect.chiral:100`,
    `tools/test/samples/e170_fixed_digest.prog:50`.
- **Size:** 14 source files, about 40 lines: 1 declaration, 3 header and
  façade lines, 5 lowering lines, 6 replaced declarations, 11 renamed calls,
  about 12 comment lines.

### Step 2: the build rule and the land checks (same commit)
- **Build rule:** the recipe in [[definitions/working-discipline]]
  (`docs/definitions/working-discipline.md:23-50`). Blob from
  `prog/compiler.prog`, `C1` from `bin/chirality-bin`, `C2` from `C1`, a
  non-empty check before every `cmp`, `(ulimit -s unlimited; …)` on every
  build, stop at `C4`. Expected first agreement `C2 == C3` (§2 constraint 4).
  The commit names which held, with sizes. Promote the agreeing generation.
- **Land checks, each with the promoted binary:**
  1. `grep -rn 'extern openat' lib prog tools` returns zero lines.
  2. `grep -rn 'nb-sys-openat' lib prog tools` returns zero lines.
  3. The requirement 1 grep (`docs/arcs/tool-authority-arc.md:151`),
     `grep -rn 'extern openat\|extern open-ro\|extern raw-proc-spawn' lib prog tools | grep -v '^lib/ports/'`,
     returns exactly `lib/runtime/proc.chiral:110` and
     `prog/shilpa/turn.chiral:46`, down from eight.
  4. `tools/test/run-tests.sh` Phase 5 (`syscall-manifest.sh`, the renamed row)
     and Phase 7 (every `compile-main` root under `lib/` and `prog/`,
     `tools/test/run-tests.sh:172-197`) green. Phase 7 covers
     `prog/resolve.prog` and `prog/test-runner.prog`. Phase 2 green, since it
     rebuilds the runner over the test floor (`:92-111`). The full suite read
     against the saved baseline.
  5. `tools/test/samples/e170_resolve_observe.prog` built by hand through
     `chirality_blob_file lib:prog`, because Phase 7 reads nothing under
     `tools/test/`.
  6. `prog/samples/e106_drain_control.prog` built and run, exit 42 expected
     (`:15`). The other five roots built before and after, sizes recorded
     (§2 constraint 5).
  7. The redeclaration run once by hand: `(extern open-ro (=> Bytes I64))`
     added to a scratch copy of `prog/wield.prog`, whose closure holds
     `ports/file`, and built. The refusal text goes into the commit message.
- **Size:** one generation cycle and promotion.

### Step 3: the docs pass (same commit)
- **Targets:** the 6 citations in the E208 SPEC to the six declaration lines,
  and that SPEC's mentions of the read-only `openat`
  (`docs/elements/specs/E208-gate-judge-floor-adopted-native-SPEC.md`, 8
  occurrences), repointed to `open-ro` in `lib/ports/file.port`. A dated note
  that the wrapper is now `nb-sys-open-ro` in each of the six docs that name
  `nb-sys-openat`: `docs/elements/catalog.md` (E150 row),
  `docs/elements/ledger.md` (E150 row), the E104 and E150 SPECs,
  `docs/examples/E104-pty-crossings.md` and
  `docs/examples/E123-native-porttype-carrier.md`. The arc's 21 citations of
  the six lines are the arc's own: TA-02 left them describing the tree before
  the cut, and the arc moves them when the land flips `TA1`. `records/` rows
  are dated history and stay.
- **Check:** `python3 tools/ledger-lint/ledger-lint.py` shows no new finding
  on the touched docs, and `tools/prose-lint/prose-lint.sh` on each is no worse
  than its baseline.
- **Size:** 7 docs.

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]]: build-new, test, promote, generations from the same
> blob until two consecutive agree, a non-empty check before every `cmp`, a stop
> at `C4`. A comment-only edit counts.

### Step 4: the gate, a phase of its own (a later commit; its waits are met)
- **Target:** `prog/gate-open-ro.chiral` (new), a raw entry module with entry `gate-open-ro-main`, no `extern` and no `porttype`, built by `tools/test/judge.sh`'s `judge_build` (`:51-58`) with the promoted binary and run last by
  `tools/test/open-ro.sh` (new), the shell front end, which builds inputs and judges nothing. Every new gate takes this form (`records/author-calls.md:546`, `:547`, `:698`); the templates are `tools/test/linear-record.sh` and
  `prog/gate-linear-record.chiral`, Phase 45 (`tools/test/run-tests.sh:409`). The phase is a `run_phase` line of its own at the next free number (Phase 79 is the last at `9ed3d5b3`, `:419`), under the registration witness (`:430-456`).
- **Inputs, handed to the judge on stdin as lines:** `cc`, the compiler under test. `tools/test/samples/e240/open-ro-probe.prog` (new), built by the front end with `$CC` as `linear-record.sh:63-68`'s `fixture` builds; it opens `/proc/self/exe`
  with `open-ro` and with `open-rw`, reads 4 bytes from the first, and prints the three readings. The judge runs it through `gj-run-argv` (`lib/evidence/gate-judge.chiral:168`) and reads its `out`. `tools/test/samples/e240/redeclare.chiral` (new),
  row 4's fixture, resolved by the front end and compiled by the judge with `$CC` as a child. Rows 1 to 3 run in the probe and not in the judge, since the judge is built by the promoted binary and M1's compiler must build what rows 1 to 3 observe.
- **Waits on:** nothing open. E208 steps 2 and 3 are built (`docs/elements/ledger.md:479`, steps 1 to 8, last `8558982`): the floor reads through `open-ro` (`lib/evidence/gate-judge.chiral:88-90`), and `gj-run` runs each child under E241's
  deadline with stderr apart, its cgroup removed on every path and a host refusal read HOST (E257, `:142-190`). No shell `timeout` and no stderr file.
- **Size:** about 60 lines of judge, 50 of front end, 30 of probe and fixture. ⚑ *Read "a native fixture judge `tools/test/samples/ta1_open_ro_judge.chiral` run on E208 step 3's phase, waiting on E208 step 2 (`:337`) and step 3 (`:466`), which
  waits on `enforcement/N52` (`designed`, `unminted`), E208 holding steps 2 and 2b (`:411-415`)" until 2026-11-08: E208 is built in full, `N52` is built as `E241`, `E257` was built 2026-11-06 to 2026-11-08, and phase 41
  (`tools/test/run-tests.sh:405`) judges the floor itself.*

## 4. Conformance gate

- **Baseline:** no check observes that the read-only open opens read-only.
  Phase 5 checks the syscall number by name and Phase 7 checks that roots
  compile (design `:136-138`).
- **Expected:** the judge's four rows hold.

| row | observes | expected |
|---|---|---|
| 1 | `open-ro` on `/proc/self/exe`, the probe's own running image | fd ≥ 0 |
| 2 | `open-rw` on the same path, the control that makes row 1 discriminate | -26, `ETXTBSY` |
| 3 | 4 bytes `read` from row 1's fd | `7f 45 4c 46` |
| 4 | a fixture importing `ports/file` and declaring `(extern open-ro (=> Bytes I64))`, compiled by the judge with `$CC` as a child | refused, `load: extern redeclared: open-ro` (measured 2026-11-08 on a scratch copy of `prog/wield.prog` with the line added after its `:14`) |

- **Mutants, each run:**

| mutant | tier | turns red |
|---|---|---|
| M1: `lib/lowering/tal/sys.chiral:34`'s `ti-const 3 0` changed to `ti-const 3 2` (`O_RDWR`) inside `nb-sys-open-ro-t` (`:30-37`), in a compiler the front end builds from `prog/compiler.prog` over a scratch `lib/` (`linear-record.sh:90-106`), the probe rebuilt by it. The line's text occurs 17 times in `sys.chiral`, so the edit is anchored to the def's span and refused unless exactly one line changed, the once-only rule of `linear-record.sh:49-57` | expensive, a compiler build (`records/author-calls.md:549`) | row 1 reads -26 |
| M2: `open-ro`'s line (`lib/ports/file.port:16`) deleted in a scratch `lib/`, the probe and row 4's fixture resolved over it and compiled with `$CC`; the judge stays built over `lib/` | cheap | the probe's build fails unbound, and row 4's fixture compiles |

- **Uid.** Rows 1 to 3 hold under any uid because root does not bypass the
  text-busy check (design `:97-100`). The probe's ELF is written by the uid
  that runs it, so the one refusal left to row 2 is `ETXTBSY`. On an ELF the
  runner cannot write, `O_RDWR` is refused `EACCES` first (E208 SPEC `:248`).
- **Census rule:** the gate holds no count, so
  `docs/decisions/decision-census-gates.md` does not reach it.
- **Named phase:** its own, the `run_phase` line step 4 registers. Until it lands, E240 reads gated
  and unproven under `records/author-calls.md:549`, held by the permanent
  checks of step 2. Nothing stands in for the gate in the interval. ⚑ *Read "E208 step 3's floor phase", with rows 1 to 3 on the judge's own image, M1's compiler rebuilding the judge and M2 failing the judge's build, until 2026-11-08: E208 step 3 landed phase 41 judging the floor itself (`tools/test/run-tests.sh:405`) with no `open-ro` row, and a native gate's judge is built by the promoted binary (`tools/test/judge.sh:51-58`) while the compiler under test builds what it observes.*
- **Done when:** the step 1 commit lands with step 2's land checks green and its
  fixpoint named (landed 2026-10-05), and step 4 lands the judge in its own phase with rows 1 to 4 green and M1
  and M2 each run red.

## 5. Residue and links

- **Deliberately unbuilt:**
  - the flag word in `file.port`'s comments: `tool-authority/TA3`.
  - `O_CLOEXEC` on `open-ro`: `tool-authority/TA4`. `sys.chiral:34` stays
    byte for byte.
  - a dirfd-relative open: `tool-authority/TA9`.
  - the tree-wide placement check: `tool-authority/TA12`.
  - a linear `Fd` from the open: `tool-authority/TA13`.
  - the raw `close` at `lib/module/resolve.chiral:50`,
    `prog/samples/e106_drain_control.prog:19` and
    `lib/protocol/term.chiral:137`: `tool-authority/TA15`.
  - `raw-proc-spawn`'s placement: `tool-authority/TA2`.
  - the stale path at `lib/lowering/tal/crossing-wraps.chiral:8-10`, which
    names `lib/sys-linkage.chiral` while the module is
    `lib/lowering/tal/sys-linkage.chiral`, and names Python tests the tree no
    longer holds. Step 1 edits the same file and leaves those lines as they
    are, keeping the cut to the design. Home: TA-02 placed it nowhere, so it
    stays unrostered, owed to the arc's next revisit (`tool-authority/TA15` is
    the nearest row).
  - FD-124 item 7's unrun queries: owed research with no consumer in this
    element.
- **Follow-on:** `E208` step 2 reads through `open-ro`, built. This element's
  gate is its own phase, step 4. ⚑ *Read "its step 3 carries this element's gate" until 2026-11-08.*
- **Related:** [[arcs/tool-authority-arc]], [[arcs/parts/tool-authority-TA1]],
  [[banks/port]], [[decisions/decision-tool-capability]],
  [[definitions/working-discipline]], `E208`, `records/findings.md` FD-124.
