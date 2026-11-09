---
element: E299
slug: one-import-provider
title: "**One import provider: every build resolves through the native resolver**"
design: arcs/parts/lowering-and-emit-LE45.md
status: audited
updated: 2026-11-08
---

# E299 SPEC: **One import provider: every build resolves through the native resolver**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/lowering-and-emit-LE45.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Every line cited below was re-opened at HEAD `72478a26` on 2026-11-08, and again by the
SPEC audit at `5517d520` (§6). Where the working tree differs from HEAD in a cited
file, the note says so.

## 1. Deliverable

- **After this runs:** every build in the tree resolves its import closure through
  one program, `bin/chirality-resolve-bin`, the tracked ELF of `prog/resolve.prog`
  over `lib/module/resolve.chiral`; `bin/chirality-resolve.sh` keeps
  `chirality_blob_file` and `chirality_blob` as a run of that ELF and holds no walk,
  probe, scan or cache; Phase 104 gates the resolver's behaviour with seventeen rows,
  each with a run mutant.
- **Chosen shape:** Shape A of the design, a tracked seed resolver promoted with the
  compiler (`docs/arcs/parts/lowering-and-emit-LE45.md` §4 Shape A, §5 "Chosen:
  Shape A"), with the protocol, in-root branch, streamed emission and refusal texts
  as §5 settles them, and the gate as §5 "The gate, Phase 104" lays it out.
- **Non-goals:**
  - No edit to the compiler or to any module in its import closure.
    `bin/chirality-bin` does not change (§3, build rule).
  - No edit to any of the 85 `chirality_blob_file` call sites (design §5 q5).
  - `concat-mods` stays quadratic for `observe`; `lowering-and-emit/LE46` owns it
    (design §5 q12).
  - No `getcwd` port. The working directory comes from the caller as `-C` (design §5,
    "Protocol").
  - No standing two-provider differential. The differential runs once, at step 1, as
    the migration's evidence (design §5 q9).
  - `E295`'s escaper is not built here. §3 carries both build orders by the design's
    two-branch rule (design §5 q8).

## 2. What the code forces

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `bin/chirality-resolve.sh:209-259`, `:108-121`, `:131-145`, `:174-199`, `:225-233`, `:269-306`, `:88-90` | the walk, scan, probe, not-found, file-root arm and caches at these lines | as cited; the file is unmodified in the working tree | agrees |
| `bin/chirality-resolve.sh:275-292` | "if the file lies under root R" | the loop takes the **first root in search order** whose canonical path prefixes the file, and only when the remainder ends in an importable extension (`:281-289`); otherwise it falls through to the foreign arm | constrains: the native in-root test takes the first root in `-L` order that textually contains the normalised file, and a remainder with no importable extension is foreign |
| `bin/chirality-resolve.sh:273`, `:304` | an unopenable `-F` root is refused as `re-read-err` | GNU `readlink -f` canonicalises a missing last component, so a missing file spelled inside a root takes the in-root arm and the shell prints a not-found by key; a missing file outside every root reaches `cat` (`:304`) | constrains: the native opens the `-F` file **first** and refuses an unopenable one as `re-read-err` whether or not it lies under a root. The two part only on a missing file, which no suite call names (step 1 counts it) |
| `bin/chirality-resolve.sh:181` against `lib/module/resolve.chiral:203-206` | the probes agree | the shell tests `[ -f ]`, a regular file; the native's `open-ro` also opens a directory, whose read then returns nothing | constrains nothing in this element: `find lib prog tools/test -type d` over the three importable extensions returns nothing (this run). Named as a limit in §5 |
| `bin/chirality-resolve.sh:192-194`, `:227-230` | the native prints the shell's texts | collision: three lines, the first two hits in probe order, `$root/$key$e` as spelled; not-found: key, `searched: ${roots[*]}` space-joined, the extensions line verbatim, `imported from $parent` where `$parent` is the importing file's `$root/$key$e` | agrees; the texts are pinned in §4 |
| `lib/module/resolve.chiral:117-118`, `:217-221`, `:275-279` | the importer prints as `<root>/<key><ext>` | `Mod`'s `path` and `open-hit`'s `rel` hold `<key><ext>` alone; `open-ambig`'s paths likewise (`:235`, `:239`, `:246`) | constrains: a root is carried as a pair, the spelling the caller gave (for messages) and the `-C` join (for opens). `open-hit` and `open-ambig` carry the spelled `<root>/<key><ext>`, which becomes `Mod`'s `path` |
| `lib/module/resolve.chiral:106-111` | the parse error is refused as `re-parse-err` | `parse-imports` returns `nil` on `a-err` and has two callers, `resolve-all` (`:303`) and `bundle-src` (`:402`) | constrains: the scan returns a sum and both callers refuse, so `observe`'s `bundle-src` (`lib/evidence/test-floor.chiral:572-573`) reports `ob-nobuild` for a root that does not parse where it reported a compile failure. The compiler parses with the same reader (`lib/surface/parse.chiral:1520`), so a source that fails here fails the compile today |
| `lib/surface/sexp.chiral:191-199`, `:24-26`, `:137-138`, `:151-152`, `:164-166`, `:228-230` | P16 and P11 are constructible | the string scanner keeps any byte, a raw NUL included, so a key can hold one; `a-err` carries a message and a byte offset; `)` at offset 0 reads `unexpected ) at 1:0 depth=0` | agrees; P11's second line is pinned from these lines |
| `lib/module/resolve.chiral:203-206` | a NUL key is refused before any open | `open-ext` appends the terminator to whatever the key holds | agrees: the check goes in `resolve-all` ahead of `resolve-mod` (`:298`), as `re-not-found` |
| `lib/module/resolve.chiral:400-406`, `lib/evidence/test-floor.chiral:572` | `observe` keeps its call | `bundle-src` takes `(List Str)` roots | constrains: `bundle` and `bundle-src` keep their signatures and map each `Str` root to a pair whose two forms are equal |
| `lib/module/resolve.chiral:425-439`; `lib/ports/stdio.port:11-12`; `lib/lowering/tal/sys-linkage.chiral:53-62` | refusals go through `trace` to stderr | `res-err-msg` ends every text in `"\n"`; `trace` writes its payload to fd 2 and then one `"\n"` of its own | constrains: `res-err-msg` returns its lines joined by `"\n"` with no final newline. `observe`'s `ob-nobuild` text changes with it; no row compares it (design §2, "Which diagnostics are pinned") |
| `lib/module/resolve.chiral:44`, `lib/ports/ports.chiral:38` | `put` and `trace` are reachable | `ports/ports` imports `ports/stdio` | agrees: no new import |
| `lib/module/resolve.chiral:54-68` | new defs land in the library | the library meets `runtime/proc` and `compile-all` in `test-floor`'s blob, where two defs of one name is `duplicate label` | constrains: every new top-level def starts `res-`, the new `ResErr` arms `re-`, the new type is `ResRoot`, and each is grepped against `lib/` and `prog/` before the build (all free at HEAD, the SPEC audit's grep) |
| the compiler's closure | the compiler never reads the resolver | the shell's blob of `prog/compiler.prog`, 1,048,174 B (re-taken this run under `tools/contain/contain.sh -m 1024 -t 600`, peak 10 MB), holds no `(end-module "module/resolve")` and does hold `surface/sexp`, `ports/stdio`, `prelude/string` | constrains: every edit stays in `lib/module/resolve.chiral` and `prog/resolve.prog`; a helper wanted in `prelude/` or `surface/` is written locally instead, so the compiler's blob and `bin/chirality-bin` stay byte-identical |
| `prog/resolve.prog:24-32`, `:70-89`, `:94-104` | the driver gains `-C`, `-F`, many keys, stderr | as cited; its header at `:29` still says the default is `lib` alone where `:85-89` give `lib` then `prog` | agrees; the header is rewritten with the protocol |
| `bin/chirality:43`, `:48`, `:50-51`, `:52-59`, `:74-76`, `:99` | the CLI keeps its call | `ROOTSPEC` is absolute (`:48`); the comment at `:50-51` names `chirality_imports`, which this element deletes; the recipe at `:74-76` still works under the kept name | constrains: `:50-51` rewritten in two lines, so `:74-76` and `:99` keep their numbers |
| `tools/test/judge.sh:43`, `:45-48`, `:51-57` | the judge is built by the promoted binary | `judge_blob` resolves through the sourced provider, so after the cut every judge's blob passes through the seed | agrees: a broken seed fails every judge build, which fails closed |
| `tools/test/mutant.sh:136`, `:145-146` | a mutant tree gets the seed through `cp -a … bin` | as cited, and the copy's wrapper is sourced by an absolute path, so its ELF path resolves inside the copy | agrees |
| callers' shell options | the wrapper is sourced anywhere | 54 scripts under `tools/test/` run under `set -u` (most as `set -uo pipefail`, `doc.sh`, `check-cli.sh` and `arity.sh` among them); none runs `set -e` (`grep -l '^set -[a-z]*u'`, re-counted by the SPEC audit) | constrains: the wrapper is nounset-clean and its source-time code ends in status 0 |
| `tools/test/run-tests.sh:48-49`, `:53-56`, `:101`, `:190`, `:424`, `:469` | Phase 104 goes beside the other front ends; the Phase 11 notice drops its resolver clause | as cited at HEAD. The working tree holds another lane's uncommitted hunk (a `run_phase 46` line and the `run_phase 81` move), which puts the notice at `:470` | constrains: the implement run edits from its own worktree of HEAD and never stages the shared tree's hunk |
| `tools/ledger-lint/ledger-lint.py:880-901` (check P) | P12 builds with the compiler | a suite script naming `bin/chirality-bin` as a candidate must consult `CHIRALITY_COMPILE` | constrains: `provider.sh` sets `CC="${CHIRALITY_COMPILE:-$REPO/bin/chirality-bin}"`, as `tools/test/run-bounded.sh:38-39` does |
| `tools/test/census/gate-reach.chiral:35`, `:9-11`, `:25` | the entry is removed once the root is reached | G9 blocks on a stale entry; a `prog/*.prog` is reached when a run-set script names it on a non-comment line (`:14-16`), which `provider.sh` does; the header's owner line for `LE16` (`:25`; `:24` is `zero-python/Z6`'s) serves only this entry | constrains: the entry and its owner line leave in the same commit as `provider.sh` |
| `lib/evidence/gate-judge.chiral:137-139`, `:165-191` | each row runs the resolver with a directive text | `gj-run` and `gj-run-argv` give the child the judge's stdin, already read to EOF | constrains: the judge runs a row as `gj-run-argv` over `/bin/sh -c 'exec "$0" < "$1"' <elf> <directive-file>`, the directive files written by the front end |
| `.gitignore:20-24` | the seed is tracked | `*.elf` does not match `chirality-resolve-bin`; the comment names only `bin/chirality-bin` as committed | agrees; the comment is edited in place, three lines |
| `docs/definitions/working-discipline.md:19-50` | the recipe and a promotion line | the recipe at `:27-28` runs under the kept name unchanged; the section is cited by line across the tree | constrains: the promotion rule is appended as a new section at the end of the file, so no cited line moves |
| `docs/elements/ledger.md:139`, `:548`, `:552`; `docs/elements/catalog.md:120`, `:730` | `E87` built with no phase; `E295` unbuilt | as cited: `E295` reads `design` | agrees; step 0 reads `:548` again to pick the branch |
| `docs/elements/specs/E295-refusals-text-carries-no-control-SPEC.md:102-103`, `:164-165`, `:372-377`, `:420-421`, `:540-541`, `:577` | `E295` pins both resolvers' texts | as cited; its phase is 99 and its front end `tools/test/refusal-bytes.sh` | agrees |
| `docs/arcs/lowering-and-emit-arc.md:293`, `:294`, `:678`, `:680` | `LE16`, `LE17`, the row, `LE46` | `LE16` moved from `:292` to `:293` (the census header at `gate-reach.chiral:25` still says `:292`); the row's cells at `:678` now read `G4 | tool | connect | 1 | specced | E299`, so the design's clerical item (§7) is done | agrees |
| the callers | 85 calls, 48 files, seven `CHIRALITY_NO_CACHE` files | `git grep` at HEAD: 87 non-comment lines outside the provider, 48 files; the seven files hold the export and its comment at `effect-row.sh:47-48`, `i64-str.sh:39-40`, `op-agree.sh:37-38`, `region-buffer.sh:39-40`, `seal.sh:37-38`, `zero-contract.sh:37-38`, and `pin.sh:22-24` with the inline prefix at `:88`. The working tree adds one untracked caller, another lane's `tools/test/peel-index.sh` | agrees |
| Phase 104 | free | no `Phase 104` or `run_phase 104` in `tools/test/run-tests.sh` (HEAD or working tree), `docs/elements/specs/`, `docs/arcs/parts/` outside this design, `.planning/` or `records/` | agrees: **104 stands** |
| the generation-0 agreement (§3, build rule) | the native emits the shell's bytes on the arbitrary-path arm | re-run by the SPEC audit at `5517d520`, each step under `tools/contain/contain.sh -m 1024 -t 600` with the stack at 8 MB: the design's `stream` driver rebuilt (102,776 B, byte-identical to the design audit's), then the shell's `chirality_blob_file lib:prog` against `stream` on `prog/compiler.prog` (1,048,174 B) and on `prog/resolve.prog` (71,731 B, the seed's own bundle): **byte-identical on both**; the compiler's blob holds no `(end-module "module/resolve")` | agrees: `R1 == R0` is the expected outcome of step 2, and the unlimited stack is not needed for the resolve |
| `re-parse-err` on the suite's roots | a parse refusal fires only where a compile would fail | the SPEC audit ran `read-all-str` over the 815 tracked `.chiral`, `.port`, `.manifest` and `.prog` files under `lib/`, `prog/` and `tools/test/`: one refuses, `tools/test/samples/shape-census-unreadable.chiral`, malformed on purpose, which no provider call names (it is read by `shape-census`'s census list, `tools/test/shape-census.sh:73`, `:257`, and skipped by `prog/gate-user-refusal.chiral:102`) | agrees: no tracked root reaches the new refusal; sources a script writes at run time are step 1's to count |

- **Constraints carried into §3:** a root as a spelled and joined pair; the first
  root in order for the in-root test; `-F` opened first; the scan as a sum refused in
  both callers; texts with no final newline; `res-` names; no edit outside the two
  resolver files; the wrapper nounset-clean with its ELF path fixed at source time;
  `CC` through `CHIRALITY_COMPILE`; the census entry leaving with `provider.sh`; rows
  run through `/bin/sh -c 'exec …'`; the promotion rule appended at the end of
  `working-discipline.md`; edits from a worktree of HEAD.
- **Refusals:** none. The live files admit Shape A as chosen.

## 3. Change plan (ordered, commit-sized)

**The build rule for this element.** Steps 1 to 3 touch `lib/`, `prog/` and `bin/`
and owe `docs/definitions/working-discipline.md:19-50`. The compiler's sources do not
change and the compiler's closure holds no `module/resolve` (§2), so the compiler's
blob is the same bytes before and after, from either provider. With the base binary
its own fixpoint (step 0), `C1` built from that blob is byte-identical to
`bin/chirality-bin`: **`bin/chirality-bin` does not change and is not promoted, so no
`C1`/`C2` generation build of the compiler is owed by this element.** Step 3 re-checks
the compiler's blob through the new provider against step 0's. The only new binary is
`bin/chirality-resolve-bin`. Its generations start from the shell
walk's blob, and since the native emits the shell's bytes (design §2, the probe), the
seed's bundle of `prog/resolve.prog` equals the shell's: **the first agreement is at
generation 0's blob, so `R1` is byte-identical to `R0`** and `R1` is the seed. A
generation pair that still differs at `R4` is a defect: report sizes and the first
differing byte, and stop.

### Step 0: preconditions (no commit)

- **The lock.** The promotion lock on `bin/chirality-bin` is agent-tier procedure with no
  human-tier home: `.planning/DISPATCH-QUEUE.md`, section "Promotion lock on
  `bin/chirality-bin`". At this writing that section holds a live `LOCK` for `E265` with
  no `RELEASE` after it.
  Steps 0 and 1 run freely (they promote nothing). Before step 2, wait for the release,
  then append `LOCK bin/chirality-bin: <session> for E299 from <HEAD> (adds
  bin/chirality-resolve-bin)`, and hold it until step 5 lands green; append the
  `RELEASE` line naming the commit and both binaries' sizes. The seed is the promoted
  compiler's build, so a compiler promotion between step 2 and step 5 reddens P12 and
  forces step 2 again.
- **A worktree of HEAD** (`git worktree add`, outside the shared tree). Every step
  edits there; the shared tree's uncommitted hunks (§2) are never staged.
- **The base binary is its own fixpoint**, in the worktree:
  ```
  . bin/chirality-resolve.sh
  chirality_blob_file "lib:prog" prog/compiler.prog > $S/c0.blob
  [ -s $S/c0.blob ] && (ulimit -s unlimited; bin/chirality-bin < $S/c0.blob > $S/C1) && chmod +x $S/C1
  [ -s $S/C1 ] && cmp $S/C1 bin/chirality-bin
  ```
  Identical, or stop: a base that is not its own fixpoint would make step 2's seed a
  build of a compiler HEAD does not hold. Keep `$S/c0.blob` for step 1.
- **Phase 104** re-grepped as in §2's last row; take the next free number if it went,
  and say so in the commit.
- **`E295`'s state** read at `docs/elements/ledger.md:548`. `built` selects branch E
  (`E295` first); `design` selects branch T (this first). The branch is named in each
  commit message.
- **The baseline:** one suite run in the worktree through `tools/test/run-tests.sh`
  (it contains itself), its totals line and Phase 7's `compiled, failed` line saved.
  The last figure the queue records, 1114 assertions and 0 failed at `51641795`,
  predates later landings and is not the baseline.

### Step 1: the native resolver (`lib/module/resolve.chiral`, `prog/resolve.prog`)

- **Target:** `lib/module/resolve.chiral` at `open-ext`, `OpenR`, `try-exts`,
  `try-roots`, `resolve-mod`, `parse-imports`, `ResErr`, `resolve-all`,
  `resolve-all-list`, `bundle`, `bundle-src`, `res-err-msg`, plus new `res-` defs;
  `prog/resolve.prog` at `Arg`, `classify-line`, `Cmd`, `parse-args`, `compile-main`
  and its header.
- **Change, library:**
  1. `(data ResRoot () (res-root (shown Str) (at Str)))`. `shown` is the `-L` text as
     given; `at` is its join with `-C` when relative. Opens use `at`; texts use
     `shown`. `try-exts` and `try-roots` take `ResRoot`s; `open-hit` and `open-ambig`
     carry `shown/<key><ext>`, which becomes `Mod`'s `path`.
  2. The scan as a sum: `res-scan` returns the import list or the reader's `a-err`
     message and position. `resolve-all` and `bundle-src` refuse on the error arm with
     `(re-parse-err (path Str) (msg Str) (pos I64))`, `path` the module's
     `shown/<key><ext>` or the `-F` file as spelled; `bundle-src`, whose caller holds
     no path, refuses with `path` empty, and no row compares `observe`'s text (§2).
     `collect-imports` is kept.
  3. In `resolve-all`, before `resolve-mod`: a key holding byte 0 is
     `re-not-found` with its importer, and nothing is opened.
  4. `res-norm`: join with `-C` when relative, split on `/`, drop empty and `.`
     segments, let `..` pop one, rejoin. `res-in-root`: the first root in search order
     whose normalised `at` plus `/` prefixes the normalised file; the remainder must
     end in `.chiral`, `.port` or `.manifest`, and the key is the remainder without
     it. No match is the foreign arm.
  5. The in-root arm resolves the key over the whole search path. When the first
     holder is a root other than the file's, it refuses with
     `(re-root-shadowed (key Str) (file Str) (first Str))`: the `-F` text and the
     holder's `shown/<key><ext>`. Otherwise it walks the key as `bundle` does.
  6. `res-walk-top`: the walk over a list of keys with importer `""` and one shared
     `seen`, used by the foreign arm (the `-F` file's imports), by the many-keys form
     and by `bundle-src`.
  7. `res-open-file`: the `-F` file opened and read before any other work; an
     unopenable one is `re-read-err` with the path as spelled.
  8. `res-put-mods`: after the walk completes, `put` each module's source, then
     `"\n(end-module \"" key "\")\n"`; for a foreign root, then its source and
     `"\n"`. Nothing is written before the walk completes. `concat-mods`, `bundle` and
     `bundle-src` stay for `observe`, signatures unchanged (§2).
  9. `res-err-msg` rewritten to the texts of §4's table, lines joined by `"\n"`, no
     final newline. **Branch E:** every join of a key or a path goes through
     `str-shown`, whose home is `lib/prelude/string.chiral` (`E295` SPEC `:85`); the
     resolver's closure holds no `prelude/string` today (the seed bundle's markers, the
     SPEC audit), so `lib/module/resolve.chiral` gains `(import "prelude/string")`, a line
     inside the file, and `prelude/string` is a compiler module left untouched. Its defs
     share no name with `prog/resolve.prog`'s; the `searched:` roots and the reader's message pass as given, as
     `E295`'s SPEC treats the shell's `searched:` line (`:102`). **Branch T:** no
     escaper; P16's expected line holds the raw byte (§4), and `E295`'s revisit
     re-pins it.
- **Change, driver:** `Arg` gains `arg-cwd` (`-C <dir>`) and `arg-file`
  (`-F <path>`); `-L` stays; any other non-blank line is a key, all of them kept in
  order. `Cmd` carries the cwd (empty when absent: paths are used as spelled and
  compared as spelled), the roots, the file and the keys. Routing: a file and no key
  runs the file; keys and no file runs `res-walk-top` over the keys and appends no
  root; neither prints `chirality-resolve: no root on stdin: give -F <file> or a
  module key`; a file beside a key, or two files, prints `chirality-resolve: -F and a
  module key, or two -F, on one stdin`. Every refusal goes through `trace`, stdout
  stays empty, exit 1; success exits 0. `default-roots` stays. The header comment is
  rewritten to the protocol.
- **Size:** M to L, about +190 and -55 over the two files.
- **Build and test:** in the worktree, the shell still the provider:
  ```
  chirality_blob_file "lib:prog" prog/resolve.prog > $S/r.blob
  [ -s $S/r.blob ] && (ulimit -s unlimited; bin/chirality-bin < $S/r.blob > $S/R.cand) && chmod +x $S/R.cand
  chirality_blob_file "lib:prog" prog/compiler.prog > $S/c1.blob
  [ -s $S/c1.blob ] && cmp $S/c0.blob $S/c1.blob     # the compiler's blob is untouched
  ```
  Then **the differential**, one suite run with a scratch shim in the worktree's
  `bin/chirality-resolve.sh` (never committed): its `chirality_blob_file` runs the
  shell function into A with its exit, runs `$S/R.cand` by absolute path with the
  step-3 directives into B, compares exit codes and `cmp`s A and B (stderr too when
  both refuse), appends one line per call to `$S/diff.log`, then writes A and returns
  the shell's exit. The suite therefore reads the shell's blobs, so the same run is
  step 1's suite check against the step-0 baseline, Phases 2 and 12 included (they
  reach the edited `bundle-src` through `observe`). **Expected:** N calls, N recorded,
  0 mismatches. Any mismatch stops the run and is reported with its root and search
  path. A mismatch that is a designed refusal on a call the shell accepted
  (`re-root-shadowed`, `re-parse-err`) changes what a phase sees and is a `revisit`
  on the design, not a fix in this step.
- **Commit:** the two source files. No binary moves.

### Step 2: the seed (`bin/chirality-resolve-bin`)

- **Target:** `bin/chirality-resolve-bin` (new, tracked); `.gitignore:20-22` (the
  comment names both committed binaries, still three lines).
- **Change:** under the step-0 lock, from the step-1 commit, the shell walk still
  present:
  ```
  . bin/chirality-resolve.sh
  chirality_blob_file "lib:prog" prog/resolve.prog > $S/R0.blob
  [ -s $S/R0.blob ] && (ulimit -s unlimited; bin/chirality-bin < $S/R0.blob > $S/R0) && chmod +x $S/R0
  printf -- '-C %s\n-L lib\n-L prog\n-F prog/resolve.prog\n' "$PWD" | $S/R0 > $S/R1.blob
  [ -s $S/R1.blob ] && cmp $S/R0.blob $S/R1.blob           # expected identical
  (ulimit -s unlimited; bin/chirality-bin < $S/R1.blob > $S/R1) && chmod +x $S/R1
  [ -s $S/R1 ] && cmp $S/R0 $S/R1                          # expected identical: R1 is the seed
  # blobs differ: R2 from R1's bundle, cmp R1.blob R2.blob, then R3; stop after R4
  cp $S/R1 bin/chirality-resolve-bin
  ```
  Record the seed's size and sha256. It is larger than the 102,776 B the design
  measured for today's driver, by the step-1 code.
- **Size:** S, one binary and three comment lines.
- **Commit:** its own, the binary and `.gitignore`, under the step-0 lock; step 3's commit
  follows it directly under the same lock, and step 3's test gates both. Alone it changes
  no behaviour: nothing runs the seed yet.

### Step 3: the cut (`bin/chirality-resolve.sh` rewritten, the shell walk deleted)

- **Target:** `bin/chirality-resolve.sh` (306 lines to about 45); `bin/chirality:50-51`;
  `docs/definitions/working-discipline.md` (appended); branch E only:
  `tools/test/refusal-bytes.sh`.
- **Change, the wrapper.** The whole file becomes:
  ```bash
  #!/usr/bin/env bash
  # chirality-resolve.sh -- the source provider's shell face (sourceable). E299.
  #
  # One provider resolves every build: bin/chirality-resolve-bin, the ELF of
  # prog/resolve.prog over lib/module/resolve.chiral, tracked and promoted with
  # bin/chirality-bin (docs/definitions/working-discipline.md, last section).
  # This file spells its directives and runs it, and holds no walk, no probe and
  # no cache. The compiler stays pure (Str -> ELF): it never sees a file.
  #
  #   chirality_blob ROOTSPEC KEY...     KEY and its closure, dependency order
  #   chirality_blob_file ROOTSPEC FILE  FILE's closure, then FILE; a FILE inside
  #                                      a root is resolved by its key
  # ROOTSPEC is a colon-separated search path, e.g. "lib:prog".
  #
  # The ELF's path is fixed here, when the file is sourced: callers source it
  # and then cd, and the recipes source it by a relative path.
  _chir_dir="${BASH_SOURCE[0]%/*}"
  if [ "$_chir_dir" = "${BASH_SOURCE[0]}" ]; then _chir_dir="."; fi
  case "$_chir_dir" in /*) ;; *) _chir_dir="$PWD/$_chir_dir" ;; esac
  _CHIR_RESOLVE_BIN="$_chir_dir/chirality-resolve-bin"
  unset _chir_dir

  _chirality_run() {
    if [ ! -x "$_CHIR_RESOLVE_BIN" ]; then
      echo "chirality-resolve: no resolver at $_CHIR_RESOLVE_BIN" >&2
      echo "  it is tracked; docs/definitions/working-discipline.md rebuilds it" >&2
      return 1
    fi
    "$_CHIR_RESOLVE_BIN" <<< "$1"
  }

  chirality_blob_file() {
    local -a roots; local r d="-C $PWD"
    IFS=':' read -r -a roots <<< "$1"
    for r in "${roots[@]}"; do d+=$'\n'"-L $r"; done
    _chirality_run "$d"$'\n'"-F $2"
  }

  chirality_blob() {
    local -a roots; local r k d="-C $PWD"
    IFS=':' read -r -a roots <<< "$1"; shift
    for r in "${roots[@]}"; do d+=$'\n'"-L $r"; done
    for k in "$@"; do d+=$'\n'"$k"; done
    _chirality_run "$d"
  }
  ```
  No command substitution, so no fork beyond the ELF. `chirality_imports`,
  `_chirality_deps`, `_chirality_emit`, `_chirality_probe_into`, `_chirality_probe`,
  `CHIRALITY_EXTS` and the three caches are deleted; no caller uses them (design §2).
- **Change, `bin/chirality:50-51`:** the two comment lines read: `# the source
  provider: chirality_blob, chirality_blob_file, each a run of` / `# bin/chirality-resolve-bin
  (E299).  See bin/chirality-resolve.sh.` Two lines, so `:74-76` and `:99` hold.
- **Change, `docs/definitions/working-discipline.md`:** appended at the end of the
  file, a section `## The resolver binary`:
  > `bin/chirality-resolve-bin` is the ELF of `prog/resolve.prog`, and
  > `bin/chirality-resolve.sh` runs it on every build (E299). It is promoted in the
  > same commit as `bin/chirality-bin`, built by the compiler being promoted from the
  > tracked resolver's bundle of its own source:
  > ```
  > printf -- '-C %s\n-L lib\n-L prog\n-F prog/resolve.prog\n' "$PWD" | bin/chirality-resolve-bin > /tmp/R.blob
  > [ -s /tmp/R.blob ] && (ulimit -s unlimited; /tmp/CN < /tmp/R.blob > /tmp/R1) && chmod +x /tmp/R1
  > [ -s /tmp/R1 ] && printf -- '-C %s\n-L lib\n-L prog\n-F prog/resolve.prog\n' "$PWD" | /tmp/R1 | cmp - /tmp/R.blob
  > ```
  > `/tmp/CN` is the compiler being promoted. When the resolver's sources hold still,
  > the two bundles agree and `R1` is promoted. When they changed, build `R2` from
  > `R1`'s bundle and compare bundles again; the later of the first two consecutive
  > generations whose bundles agree is promoted, each artifact checked non-empty
  > first, and a pair still differing at `R4` is a defect. A change to the resolver's
  > sources or to any module in its closure, with no compiler promotion, promotes the
  > resolver alone by the same steps, `/tmp/CN` then being `bin/chirality-bin`, under
  > the same promotion lock. Phase 104's P12 is red while the tracked resolver is not
  > the tracked compiler's build of its own bundle.
- **Change, branch E only, `tools/test/refusal-bytes.sh`:** R7s runs the candidate
  wrapper with the candidate ELF beside it, its expected text unchanged; R7n
  (`E295` SPEC `:541`) is re-pinned on stderr in the shell form,
  `chirality-resolve: no module 'zz\x1b[2Jzz'`, then the `searched:` and extensions
  lines and `  imported from <dir>/m.chiral`, four lines; MS1 (`:577`) becomes a
  rebuild of `prog/resolve.prog` over a scratch `lib/` whose not-found join drops
  `str-shown`, red on R7s and R7n; `shmut` and every edit of the shell file are
  deleted, since `_chir_shown` dies with the walk. Branch T: nothing here; `E295`'s
  revisit (step 6) carries it.
- **Size:** M, about +60 and -290.
- **Test:** the suite in the worktree, every compile now through the seed: equal to
  the step-0 baseline, phase by phase. Branch E: Phase 99 green with its re-pinned
  rows and MS1 red on R7s and R7n. Then the compiler's blob through the new provider:
  `cmp` against `$S/c0.blob`, identical.
- **Commit:** its own, directly after step 2's, under the same lock: the wrapper,
  `bin/chirality:50-51`, the appended section, and on branch E `refusal-bytes.sh`.

### Step 4: the callers' residue

- **Target:** `tools/test/effect-row.sh:47-48`, `i64-str.sh:39-40`, `op-agree.sh:37-38`,
  `region-buffer.sh:39-40`, `seal.sh:37-38`, `zero-contract.sh:37-38` (the export and
  its comment citing `bin/chirality-resolve.sh:80-82`, deleted); `pin.sh:22-24` (the
  clause about `CHIRALITY_NO_CACHE` dropped from the comment) and `:88` (the
  `CHIRALITY_NO_CACHE=1` prefix dropped); `tools/test/shape-census.sh:144` (its comment
  cites `bin/chirality-resolve.sh:293-305`, the foreign arm the cut deletes, and names
  the provider instead); `tools/README.md:52` (the provider is a run of the tracked ELF).
- **Size:** S, about -16 and +4.
- **Test:** the seven phases the seven scripts dispatch, and `shape-census.sh` run alone,
  equal to the baseline.
- **Commit:** the nine files, comments and one prefix; no `lib/`, `prog/` or binary.

### Step 5: the gate, Phase 104

- **Target:** `tools/test/samples/le45/` (new fixture tree), `prog/gate-provider.chiral`
  (new judge, entry `gate-provider-main`), `tools/test/provider.sh` (new front end),
  `tools/test/run-tests.sh` (`run_phase 104 "one import provider: the resolver's
  rows and its seed (E299)" provider.sh`, after `run_phase 100` at `:424`, and the
  Phase 11 notice at `:469` rewritten to point at Phase 104 for the resolver),
  `tools/test/census/gate-reach.chiral` (the `:35` entry and the `LE16` owner line at
  `:25` deleted; `:24`, `zero-python/Z6`'s, stays), `docs/elements/ledger.md:552` (`E299` to `built`, Phase 104).
- **Fixtures** (`tools/test/samples/le45/`; the front end copies the tree into `$S`
  and runs every row with `-C $S`, `-L ra`, `-L rb`, so texts read the relative
  spellings):
  - `ra/c.chiral` (no imports); `ra/a.chiral` and `ra/b.chiral` (each imports `c`);
    `ra/d.port`; `ra/m.manifest`; `ra/cy/a.chiral` (imports `cy/b`) and
    `ra/cy/b.chiral` (imports `cy/a`); `ra/sh.chiral` and `rb/sh.chiral` (no imports,
    different bytes); `ra/x.chiral` beside `ra/x.port`; `ra/miss.chiral` (imports
    `nope`); `ra/q7.chiral` (`(import "q")` in a comment line, inside a string, and
    nested inside a `def`); `ra/self.chiral` (imports `selfdep`) and
    `ra/selfdep.chiral` (imports `self`); `ra/bad.chiral` (the bytes `)` and LF);
    `ra/p6.prog`; `ra/p` (no extension: the name a NUL key's open would reach).
  - `fx/r.chiral` (imports `a`, `b`); `fx/fr.chiral` (imports `c`); `fx/r6.chiral`
    (imports `p6`).
  - `ra/nk.chiral`, written by the front end into `$S`, never tracked: one
    `(import "p` NUL `q")` form.
  - No fixture other than `q7` holds the text `(import "` outside a real form, and no
    key other than `p6` has a `.prog` sibling, so each mutant's red set below is exact.
- **The judge.** Inputs on stdin as lines from the front end: `cc`, `scratch <dir>`,
  `elf <set> <path>` (the base seed, or a mutant), `in <row> <path>` (directive
  files), `seed <path>`, `seedbuild <path>`, `nobin <dir>`, `wrap <path>`. It runs each
  resolver row as `gj-run-argv` over `/bin/sh -c 'exec "$0" < "$1"' <elf> <in>` under a
  5 s deadline, and P13 as `gj-run-argv` over `bash -c` sourcing the wrapper under
  test and calling `chirality_blob_file ra fx/fr.chiral` from `$S`. Every expected
  stdout is built in the judge from the fixture files' bytes (`gj-read-path`) and the
  marker form, never captured from a run. Its closure: `prelude/*`, `ports/ports`,
  `runtime/proc`, `evidence/expect`, `evidence/gate-judge`, `evidence/host-stop`, as
  `prog/gate-run-bounded.chiral:42-49` imports; no `module/resolve`, no
  `prog/resolve.prog` (`records/author-calls.md:545`).
- **The front end.** `CC="${CHIRALITY_COMPILE:-$REPO/bin/chirality-bin}"` (check P).
  It writes the directive files, builds P12's pair (`B` = the tracked seed's bundle of
  `prog/resolve.prog` with `-C $REPO -L lib -L prog`, then `$CC < B` under `ulimit -s
  unlimited`), builds the mutants, makes the scratch `bin/` copies for P13 and MR14,
  and runs the judge last, built by `judge_build`. A mutant's needle is pinned at
  implement time against the step-1 text, matched exactly once (`mut_count`).
- **Mutant builds.** MR1 to MR4, MR6 to MR12, MR15 to MR17 edit a scratch
  `$S/m-<label>/module/resolve.chiral`; MR5 edits a scratch
  `$S/p-<label>/resolve.prog`. Each is bundled by the tracked seed (`-C $REPO`,
  `-L $S/m-<label>` ahead of `-L lib -L prog`, then `-F prog/resolve.prog` or
  `-F $S/p-<label>/resolve.prog`) and compiled by `$CC`. MR13 is a copy of the seed
  with one byte flipped (`dd conv=notrunc` at offset 4096); MR14 a scratch copy of
  the wrapper in a scratch `bin/` without the ELF, whose `_chirality_run` refusal
  block is replaced by `return 0`. No mutant compiler is built.
- **Build rule:** `prog/gate-provider.chiral` is a judge, built at run time by
  `judge_build` with the promoted `bin/chirality-bin`; it is not in the compiler's or the
  resolver's closure, and no binary is promoted by this step.
- **Size:** L, about +520: judge ~260, front end ~150, fixtures ~20 small files,
  `run-tests.sh` +2 -1, census -2, ledger one cell.
- **Commit:** fixtures, judge, front end, dispatch line, census and ledger together:
  G9 reddens on the census entry the moment `provider.sh` names `prog/resolve.prog`.

### Step 6: the fates (after step 5 lands; one `revisit` run per artifact)

Design §5 q11 gives each to a `revisit`, never edited by the build:
- **`E87`'s ledger row** (`docs/elements/ledger.md:139`, `built`, no phase) gains
  Phase 104 as its gate, the first phase that reaches `prog/resolve.prog`; its catalog
  cell (`docs/elements/catalog.md:120`, "Two providers") reads one provider.
- **`LE16`** (`docs/arcs/lowering-and-emit-arc.md:293`): its wanted, agreement of two
  providers by an instrument, was met once by step 1's differential (N calls, 0
  mismatches) and then has nothing to compare; its census entry left in step 5. The
  revisit takes the verdict; the design expects the row to dissolve into `E299`.
- **`LE17`** (`:294`): its resolver half (order, collision, the `.prog` non-target) is
  held by P3, P4 and P6; its own ledger citation stays.
- **PRB-59** (`records/lenses/problems.md:826`) fixed: `prog/resolve.prog` has a
  consumer on every build. **PRB-194** (`:2665`): its three routes died with the shell
  scan; told to `file-types/K7`.
- **Branch T only, `E295`'s SPEC:** R7 shell, R7s, `shmut` (`:102`, `:372-377`,
  `:420-421`, `:540`) come off the deleted shell file; R7n (`:541`) re-pinned on the
  stderr form; P16's raw byte re-pinned to `\x00`.
- **`docs/benchmarks/test-suite-wall-clock.md:63-80`** ("~7 forks per module", "the
  native provider … already exists"), stale on build.

### Step 7: the measurement (recorded, gating nothing)

- **Target:** `docs/benchmarks/test-suite-wall-clock.md`, a dated section by its own
  method (`:104-138`).
- **Change:** before (a worktree at the step-1 commit, the shell provider) and after
  (the landed tree), back to back, each command under `tools/contain/contain.sh -m 1024
  -t 600`, three runs each, a range quoted:
  - the compiler root's resolve: `bash -c '. bin/chirality-resolve.sh;
    chirality_blob_file lib:prog prog/compiler.prog > X'`, real time and processes
    (pids consumed, as the design's probe counted);
  - one fixture compile end to end: `bin/chirality compile
    tools/test/samples/e168_cap_thread.prog -o X`;
  - Phase 7 alone: its loop (`tools/test/run-tests.sh:181-201` at HEAD) run from a
    scratch script over the same `$ALL_ROOTS`, resolve leg and resolve-plus-compile;
  - the suite's wall clock, one run per tree.
  Workload counts from `git ls-tree` (Phase 7's root count). Step 1's N and its zero
  mismatches written beside them. No total-to-total drop is read as this element's
  effect alone (`:104-138`).
- **Size:** S, about +40.
- **Commit:** the benchmark page alone.

## 4. Conformance gate

- **Baseline:** the step-0 suite run; no phase 104; no phase reaches
  `prog/resolve.prog` (`tools/test/census/gate-reach.chiral:35`).
- **Expected:** every pre-existing phase equal to the baseline; Phase 104 green on
  P0 to P16 against the tracked seed; MR1 to MR17 each red on its predicted set.
- **Named phase:** Phase 104, `tools/test/provider.sh`, judge
  `prog/gate-provider.chiral`.
- **The rows.** `M(k)` is `"\n(end-module \"" k "\")\n"`; `src(f)` is the fixture
  file's bytes. A refusal row also asserts exit 1 and empty stdout. Resolver rows run
  the ELF under test; P12 and P13 run the installation.

  | row | directives after `-C $S`, `-L ra`, `-L rb` | expected |
  |---|---|---|
  | P0 | keys `c`, `d`, `m`, `a`, one run each | exit 0 and non-empty stdout on all four |
  | P1 | `-F fx/r.chiral` | `src(c) M(c) src(a) M(a) src(b) M(b) src(r) "\n"`, exit 0, stderr empty |
  | P2 | key `cy/a` | `src(cy/b) M(cy/b) src(cy/a) M(cy/a)`, exit 0, inside the deadline |
  | P3 | key `sh` | `src(ra/sh) M(sh)` |
  | P4 | key `x` | stderr `chirality-resolve: module extension collision on 'x'` / `  ra/x.chiral and ra/x.port both resolve it` / `  One key, two identities -- rename one.` |
  | P5 | key `miss` | stderr `chirality-resolve: no module 'nope'` / `  searched: ra rb` / `  extensions probed: .chiral .port .manifest  (.prog and .profile are NOT import targets)` / `  imported from ra/miss.chiral` |
  | P6 | `-F fx/r6.chiral` | P5's first three lines with `p6`, and no fourth |
  | P7 | key `q7` | `src(q7) M(q7)` |
  | P8 | `-F fx/fr.chiral` | `src(c) M(c) src(fr) "\n"`: the root last, unmarked, one trailing LF |
  | P9 | `-F ra/self.chiral` | `src(selfdep) M(selfdep) src(self) M(self)`, `self` once |
  | P10 | `-F rb/sh.chiral` | stderr `chirality-resolve: root file shadowed on 'sh'` / `  rb/sh.chiral is the root, and ra/sh.chiral resolves the key first` / `  One key, two identities -- rename one.` |
  | P11 | key `bad` | stderr `chirality-resolve: cannot parse ra/bad.chiral` / `  unexpected ) at 1:0 depth=0 (byte 0)` |
  | P12 | the installation | `bin/chirality-resolve-bin` non-empty, `$CC`'s build of `B` non-empty, the two byte-identical |
  | P13 | the wrapper from a scratch `bin/` holding no ELF | non-zero exit, empty stdout, stderr's first line `chirality-resolve: no resolver at <scratch>/chirality-resolve-bin` |
  | P14 | keys `a`, `b` | `src(c) M(c) src(a) M(a) src(b) M(b)`, no root |
  | P15 | `-F fx/absent.chiral` | stderr `chirality-resolve: cannot read fx/absent.chiral`, one line |
  | P16 | key `nk` | stderr `chirality-resolve: no module 'p\x00q'` (branch E; branch T: the raw byte 0 between `p` and `q`), the `searched:` and extensions lines, `  imported from ra/nk.chiral` |

- **Mutants, each actually run, with its predicted red set.** Resolver mutants are
  scored on the resolver rows (P0 to P11, P14 to P16); MR13 on P12; MR14 on P13.

  | mutant | file | edit | red on |
  |---|---|---|---|
  | MR1 | resolve.chiral | `res-put-mods` writes no marker | P1, P2, P3, P7, P8, P9, P14 |
  | MR2 | resolve.chiral | `resolve-all` conses the module before its deps (pre-order) | P1, P2, P9, P14 |
  | MR3 | resolve.chiral | the `lookup-mod seen` check in `resolve-all` removed | P1, P14 (c twice); P2, P9 (no termination: deadline or stack death) |
  | MR4 | resolve.chiral | `try-exts` returns the `.chiral` hit when `.port` also opens | P4 |
  | MR5 | resolve.prog | `parse-args` drops `rev-strs`: the search order reversed | P3, P5, P6, P10, P16 |
  | MR6 | resolve.chiral | the `imported from` line dropped from `res-err-msg` | P5, P16 |
  | MR7 | resolve.chiral | `res-in-root` always answers foreign | P9, P10 |
  | MR8 | resolve.chiral | `res-scan`'s error arm returns no imports | P11 |
  | MR9 | resolve.chiral | the shadow comparison in the in-root arm removed | P10 |
  | MR10 | resolve.chiral | the `.manifest` probe in `try-exts` removed | P0 |
  | MR11 | resolve.chiral | `try-exts`' all-miss arm opens `<key>.prog` and returns it as a hit | P6 |
  | MR12 | resolve.chiral | `res-scan`'s success arm returns the substring hits of `(import "…")` over the text in place of `collect-imports` | P7 |
  | MR13 | the seed | one byte flipped in a scratch copy | P12 |
  | MR14 | the wrapper | a scratch copy returns 0 with empty stdout when the ELF is absent | P13 |
  | MR15 | resolve.chiral | `res-walk-top` resets `seen` between its keys | P1, P14 |
  | MR16 | resolve.chiral | `res-open-file` reads an unopenable file as empty source | P15 |
  | MR17 | resolve.chiral | the NUL-key check removed | P16 (the open reaches `ra/p` under all three extensions, and the first line reads a collision) |

  A mutant red outside its predicted set is reported and the table corrected; it is
  not counted as a pass.
- **At the cut, once, not standing:** step 1's differential, N calls the suite makes,
  0 mismatches in exit, stdout and (on refusals) stderr, N written to step 7's record.
- **Pinned texts:** P4, P5, P6, P10, P11, P13, P15, P16, and branch E's re-pinned R7n
  in Phase 99.
- **Wall clock:** step 7, recorded, gating nothing.
- **Done when:** Phase 104 prints 17 of 17 rows green on the tracked tree with MR1 to
  MR17 each red on its predicted set, every other phase reads as the step-0 baseline,
  and `bin/chirality-bin` is byte-identical to its HEAD copy.

## 5. Residue and links

- **Deliberately unbuilt:**
  - `concat-mods` for `observe`, quadratic: `lowering-and-emit/LE46`
    (`docs/arcs/lowering-and-emit-arc.md:680`).
  - A named limit, the symlink: text normalisation parts from `readlink -f` across a
    symlink, and the in-root file then goes foreign silently (design §7). The tree holds
    none today (`find lib prog tools/test -type l` is empty, the SPEC audit); step 1's
    differential is the evidence for every call the suite makes. Owner: this arc,
    group G4, no row drawn, since no work is owed while no symlink exists.
  - A named limit, the directory: one named `<key>.chiral`, `.port` or `.manifest` is a
    miss to the shell's `[ -f ]` and an opened empty module to the native (§2); closing
    it needs a file-type query no port offers. None exists (the SPEC audit's `find`).
    Owner: this arc, group G4, no row drawn.
  - The line protocol cannot spell a root or path holding a newline, nor a key that
    begins `-C `, `-L ` or `-F `. No in-tree path or key does. Ungated.
  - The two usage refusals of the driver (no root; `-F` beside a key) have no row.
  - Every lane's compiler promotion after this lands rebuilds the resolver ELF
    (step 3's appended section, P12), and so does any edit in the resolver's closure
    (`module/resolve`, `surface/sexp`, `prelude/prelude`, `prelude/list`, `prelude/ord`,
    `ports/ports` and the nine port modules it imports, `prelude/string` on branch E; the
    seed bundle's markers), compiler promotion or not. The orchestrator relays that to the lanes
    holding promotions; the queue is not this SPEC's to write.
- **Prior art:** the design searched `records/findings.md` for bundler, import and
  module resolution, `--make`, `go list`, Kalyn, `posix_spawn`, fork and process
  creation, with one unrelated hit (FD on Austral, `records/findings.md:5148`). This
  run searched again for Zig, `cmd/dist`, bootstrap seed, stage0, Kalyn, GHC `--make`
  and bundler: no FD row on seeding a helper a self-hosting compiler needs before it
  can rebuild it. **Owed:** one `research` run on that question (the Zig tree's
  committed WebAssembly seed, Go's `cmd/dist`), pinning also the Kalyn bundler and GHC
  `--make` that `E87`'s catalog cell names unpinned. Shape A rests on the tree's own
  precedent (`docs/definitions/working-discipline.md:19-21`), not on these.
- **Follow-on:** step 6's revisits; `lowering-and-emit/LE46`; `file-types/K7` told of
  PRB-194; `E295` revisit on branch T.
- **Related:** [[arcs/parts/lowering-and-emit-LE45]], [[arcs/lowering-and-emit-arc]]
  `LE16`, `LE17`, `LE24`, `LE46`; [[elements/specs/E295-refusals-text-carries-no-control-SPEC]];
  [[benchmarks/test-suite-wall-clock]]; [[definitions/working-discipline]]; PRB-59;
  PRB-194. Minted elements named: `E84`, `E87`, `E155`, `E241`, `E265`, `E295`.

## 6. SPEC audit, 2026-11-08

`pipeline-audit` at SPEC level, HEAD `5517d520` (no cited file moved since `72478a26`:
the arc gained `E300` at `:675` in place, the ledger and catalog gained rows at their
ends), compiler sha256 `ff0f419d6e19…`. **Verdict: PASS.**

**What holds.** Check 1: §2's citations re-opened at HEAD and carry what the rows say:
`bin/chirality-resolve.sh` `:88-90`, `:108-121`, `:131-145`, `:174-199`, `:181`,
`:192-194`, `:209-259`, `:225-233`, `:269-306`, `:273`, `:304`; `lib/module/resolve.chiral`
`:44`, `:54-68`, `:106-111`, `:117-118`, `:203-206`, `:217-221`, `:235`, `:239`, `:246`,
`:275-279`, `:298`, `:303`, `:400-406`, `:425-439`; `lib/surface/sexp.chiral` `:24-26`,
`:137-138`, `:151-152`, `:164-166`, `:191-199`, `:228-230`; `test-floor.chiral:572-573`;
`stdio.port:11-12`; `sys-linkage.chiral:53-62`; `ports.chiral:38`; `parse.chiral:1520`;
`prog/resolve.prog` `:24-32`, `:29`, `:70-89`, `:94-104`; `bin/chirality` `:43`, `:48`,
`:50-51`, `:52-59`, `:74-76`, `:99`; `judge.sh:43-57`; `mutant.sh:136`, `:145-146`;
`run-tests.sh` `:48-49`, `:53-56`, `:101`, `:181-201`, `:424`, `:469` at HEAD;
`ledger-lint.py:880-901`; `run-bounded.sh:38-39`; `gate-judge.chiral:137-139`,
`:165-191`; `gate-run-bounded.chiral:42-49`; `.gitignore:20-24`;
`working-discipline.md:19-50`, `:27-28`; `ledger.md:139`, `:548`, `:552`;
`catalog.md:120`, `:730`; the arc's `:293`, `:294`, `:678`, `:680`; PRB-59 and PRB-194;
`author-calls.md:545`, `:546`, `:549`; `E295`'s SPEC `:85`, `:102-103`, `:164-165`,
`:372-377`, `:420-421`, `:540-541`, `:577`. Counts reproduce: 87 lines in 48 files,
no symlink and no directory named with an importable extension.

Check 2, against the live code: the library and driver admit Shape A as §5 settles it,
and §2's constraints are the shell's own behaviour, not new choices. The in-root test
takes the first root holding the file because the shell loop does (`:275-292`); `-F` is
opened first because the design names the unopenable root `re-read-err`; the scan
becomes a sum because the design names `re-parse-err` for the arm `:109` swallows;
`ResRoot` carries the spelling because the design prints roots as spelled. The new
refusals (`re-root-shadowed`, `re-parse-err`, the NUL key, the unopenable root) are the
design's four. **The bootstrap re-run** (§2's new rows): the shell blob and the native
stream are byte-identical on `prog/compiler.prog` and on `prog/resolve.prog`, the seed's
own bundle, under an 8 MB stack, so step 2's `R1 == R0` is the expected outcome and the
generations are only a fallback. **`bin/chirality-bin`** is untouched: no source in the
compiler's closure is edited and the compiler's blob holds no `module/resolve`, so no
compiler generation build is owed and step 3 re-checks the blob. **A later resolver
change** is rebuilt by generations capped at `R4`, promoted alone or with the compiler,
and P12 holds the rule. `re-parse-err` fires on no tracked root (one malformed fixture,
named by no provider call), so step 1's stop on a designed refusal is a guard and not
an expected outcome.

Check 3: every step one commit; steps 1 to 3 owe the build rule and state it; step 5's
judge states it. Check 4: seventeen rows, seventeen mutants, each run, each with its red
set; the sets were recomputed against the fixture tree and the design's rows and hold
(MR3 on P1 and P14 by the duplicated `c`, MR5 on P10 by the reversed in-root test, MR7 on
P9 by `self` emitted twice). Pinned texts are the shell's where the shell has one, and
`E295`'s two branches are both written. Check 5: every `E#` named is minted (`E84`, `E87`,
`E155`, `E241`, `E265`, `E295`); `LE46` is a drawn row.

**FIXes made here.** The `LE16` owner line in `gate-reach.chiral` is `:25`, three sites
(deleting `:24` would have taken `zero-python/Z6`'s). The `set -u` row: 54 scripts, not
three. Branch E: `(import "prelude/string")` in `resolve.chiral`, `str-shown`'s home,
outside the resolver's closure today. Step 4: `tools/test/shape-census.sh:144`, a comment
citing the deleted foreign arm, and a commit line. Steps 2 and 3: one commit each,
back to back under one lock. Step 5: its build-rule line. Step 7: its commit line.
`bundle-src`'s parse refusal names an empty path. The naming row names the `re-` arms
and `ResRoot`. The appended promotion section: a resolver-only promotion when its
sources or closure change. §5: the closure whose edits redden P12, and both limits
stated as named limits. §2: the bootstrap re-run and the parse sweep as rows. The
`.planning/` line citations replaced by the lock section's name, labelled agent tier:
the lock has no human-tier home, so step 0 still points there.

**FLAGs.** None.

**Prior art.** As §5 states: no FD row on seeding a helper a self-hosting compiler needs
before it can rebuild it (`records/findings.md` searched again for `stage0`, `cmd/dist`,
`zig1`, bootstrap seed; the one `cmd/dist` hit is its test runner's compile-only mode,
`records/findings.md:5173`, unrelated). The `research` run stays owed; Shape A rests on
the tree's own precedent.

**Next step.** Implement, from step 0: the lock waits on `E265`'s `RELEASE`.
