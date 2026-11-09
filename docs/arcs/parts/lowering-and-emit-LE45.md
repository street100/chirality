---
row: lowering-and-emit/LE45
arc: lowering-and-emit
title: one import provider on every path. `bin/chirality`, `tools/test/run-tests.sh` and every front end under `tools/test/` resolve a root's import closure through the native resolver (`lib/module/resolve.chiral`, run from `prog/resolve.prog`) in place of the shell walk in `bin/chirality-resolve.sh`
kind: tool
origin: connect
req: 1
status: draft
updated: 2026-11-08
---

# lowering-and-emit/LE45: one import provider on every path

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

⚑ **The id is taken twice.** `docs/arcs/lowering-and-emit-arc.md:678` is this
row, drawn by `722f38ce` at 22:49 on 2026-11-08. `:679` is a second
`lowering-and-emit/LE45`, the unspellable lowering labels, drawn by `a6f2a224` at
22:35 the same day and already cited by PRB-196 (`records/lenses/problems.md:2690`).
The older row holds the id. This file keeps the scaffold's path, and renumbering
one of the two rows is clerical work for the arc's owner (§7). The row's `group`, `kind`,
`origin` and `req` cells at `:678` read `erase | law | new | 1`, the same as
`LE40` to `LE43` above it (`:674-677`). For this row the frontmatter reads `tool`,
`connect`, and group G4, "the blob and the path" (`:115`).

## 1. The obligation

- **The row:** one program resolves every import closure the tree builds:
  `prog/resolve.prog` over `lib/module/resolve.chiral`, run as a promoted ELF.
  `bin/chirality-resolve.sh` keeps the one function name its callers use and
  holds no walk, no probe and no cache. Its body runs the ELF. Wall clock is
  recorded before and after, on the compiler root, on one fixture compile, on
  Phase 7 alone, and on the suite.
- **Serves:** requirement 1 of [[arcs/lowering-and-emit-arc]], "Every root that
  verifies an element of this arc is dispatched by a phase"
  (`docs/arcs/lowering-and-emit-arc.md:179`). `prog/resolve.prog` verifies `E87`
  and is dispatched by nothing: the census lists it as unreached
  (`tools/test/census/gate-reach.chiral:35`). Once this row is built, every
  compile in every phase runs it. The wall-clock motive has no numbered
  requirement in this arc. Requirement 7's own words carry the analogy: "states
  the work removed and the figure measured, and sets no bar" (`:242-243`). The
  measurement here follows the same rule.
- **Goal:** [[goals/self-hosting]], condition 5, through the arc's header
  (`docs/arcs/lowering-and-emit-arc.md:11-26`).

## 2. What the tree holds

Measured 2026-11-08 at `01f01c06`, on a working tree that holds other lanes'
uncommitted edits outside every file read here.

- **Bank:** [[banks/module]]. The bank puts import resolution outside the module
  concept: *"it is the surface reader + elaborator (`resolve`, E1/E2,
  `lib/module/resolve.chiral` …), and it is incidental transport"*
  (`docs/banks/module.md:350-352`). It names no shard this row would add. The
  label-collision caveat (`:431-447`) is the reason `slurp-fd` and `res-nul-byte`
  carry their own names (`lib/module/resolve.chiral:54-68`), and this row leaves
  it alone. **Position sweep:** the resolver reads the author's own tree and
  parses each file with `read-all-str` (`lib/module/resolve.chiral:106-111`). The
  compiler runs the same reader on the blob, and no outside input reaches the
  resolver. This row designs no parser, so [[banks/attack-position]] Shard 4,
  "the parser and decoder", **unswept** (`docs/banks/attack-position.md:105`), is
  not opened here.

### The two providers

| what exists | where | rung | reached by |
|---|---|---|---|
| the shell provider's walk: post-order DFS, one shared `seen`, a module emitted after its deps, an `(end-module "<key>")` after each module | `bin/chirality-resolve.sh:209-262` | IMPLEMENTED | every build: `bin/chirality:59`, `:99`, and the 87 call sites below |
| the shell's import scan: comment lines stripped, then `grep -oE '\(import "[^"]+"\)'` anywhere in the file. Three processes per uncached file | `:108-122`, `:131-147` | IMPLEMENTED | the walk |
| the shell's probe over `.chiral .port .manifest`, with a two-hit refusal `module extension collision` | `:174-199`, texts `:192-194` | IMPLEMENTED | the walk |
| the shell's not-found refusal: key, `searched:` roots, extensions probed, `imported from` | `:225-233` | IMPLEMENTED | the walk |
| the arbitrary-path root: `readlink -f` on the file and on each root. A file inside a root becomes its key and goes through `chirality_blob`, marker and all. Any other file has its imports resolved and is appended raw, with no marker and a trailing newline | `:269-306`, forks `:273`, `:276`, `:304` | IMPLEMENTED | `bin/chirality:99`, every front end |
| three per-process caches (imports, probes, bytes) | `:88-90`, rationale `:66-86` | IMPLEMENTED | callers that loop in one shell. The rationale names Phase 7 (`:79-80`), and Phase 7 calls the provider inside a subshell (`tools/test/run-tests.sh:190`), so each root's cache dies with it. See the probe below |
| the native library: search path in order, first root wins, no importer leg | `lib/module/resolve.chiral:253-265` | IMPLEMENTED (`E155`) | `prog/resolve.prog:102`, `lib/evidence/test-floor.chiral:572` |
| native probe and collision refusal `re-ext-collision` | `:217-251`, `:121-128` | IMPLEMENTED | the walk |
| native import scan: top-level `(import "x")` forms of a successful `read-all-str` parse. On a parse error, **no imports and no refusal** | `:79-111`, the silent arm `:109` | IMPLEMENTED | the walk |
| native walk, the same post-order and dedup, with `seen` checked before the open | `:288-324` | IMPLEMENTED | `bundle`, `bundle-src` |
| native emission `concat-mods`: right-nested `str-cat`, each level copying the whole suffix | `:352-361` | IMPLEMENTED | `bundle` `:376`, `bundle-src` `:405` |
| native arbitrary-path root `bundle-src`: imports resolved, the source appended with `"\n"`, no marker. **It has no in-root branch**: a file that is a module of a root is treated as foreign | `:400-406` | IMPLEMENTED in part | `lib/evidence/test-floor.chiral:572` (`observe`, Phases 2 and 12) |
| native refusal texts: one line each. The importer `from` that `re-not-found` carries is **dropped** | `:425-439` | IMPLEMENTED | `prog/resolve.prog:103`, `test-floor.chiral:573` |
| the driver: stdin `-L <dir>` lines plus **one module key**, first wins. Default roots `lib prog`. The blob and the refusal both go through `put` to **stdout** | `prog/resolve.prog:24-32`, `:70-89`, `:94-104` | IMPLEMENTED | nothing. `grep -rIn 'resolve\.prog'` over `.sh .chiral .prog` finds prose only (PRB-59, `records/lenses/problems.md:826-839`) |

The driver takes a module key and no file. `.prog` is not an import target
(`lib/module/resolve.chiral:15-18`), so **`prog/resolve.prog` cannot bundle
`prog/compiler.prog` or any other `.prog` root.** The library's `bundle-src` can,
and only `observe` reaches it.

### Who calls the shell provider

`grep -rl chirality-resolve tools/ bin/` returns 39 files:

| class | count | files |
|---|---|---|
| the provider itself | 1 | `bin/chirality-resolve.sh` |
| the CLI | 1 | `bin/chirality` (`:52-59`, `:99`, and the recipe in its missing-compiler text `:74-76`) |
| the suite driver | 1 | `tools/test/run-tests.sh` (`:53-56`; Phase 2 `:101`; Phase 7 `:190`) |
| the judge library | 1 | `tools/test/judge.sh:43`, `judge_blob` `:45-48` with a third root `tools/test/census`. `judge_build` is used by 25 scripts |
| the mutant harness | 1 | `tools/test/mutant.sh:145-146`, which sources **the mutated tree's own copy** after `cp -a … bin` (`:136`) |
| front ends that source it and call `chirality_blob_file` | 24 | apply-spine, apply-word, arity, capture-fields, crypto, defunc-blame, diag, doc, encoding, face, keccak-p, matcher, mul-widen, opt-census, pretty, recording, registration, render-doc, row, shape-census, span-over, syscall-manifest, tal-check, transport |
| front ends that name it in a comment and inherit the function through `judge.sh` | 7 | effect-row, op-agree, pin, region-buffer, seal call `chirality_blob_file`. i64-str and zero-contract do not call it. All seven export `CHIRALITY_NO_CACHE=1` and cite `bin/chirality-resolve.sh:80-82` (`tools/test/effect-row.sh:47-48`, `i64-str.sh:39-40`, `zero-contract.sh:37-38`, `pin.sh:22-24`, `:88`, and likewise in the other three) |
| prose | 3 | `tools/README.md:52`, `tools/test/census/gate-reach.chiral:35`, `tools/test/samples/e170_fixed_digest.prog:19` |

Eleven more scripts call `chirality_blob_file` without naming the file, through
`judge.sh`, among them `duplicate-label.sh`, `run-bounded.sh:85` and
`closure-dispatch.sh`. **In all, 50 files name `chirality_blob_file` and 87 call
sites under `tools/` and `bin/` invoke it.** No caller outside the provider uses
`chirality_blob`, `chirality_imports` or a `_chirality_*` helper. `chirality_blob`
appears only in prose recipes in sample headers (for example
`prog/samples/stream-ollama.prog:6`, `prog/scriba/dispatch.chiral:25`). The
callers' search paths include `lib:prog`, a scratch lib before `$REPO/prog`, three
roots with `tools/test/census` or `tools/test/samples`, and a fixture directory
first (`$FX:$REPO/lib:$REPO/prog`, a root file `$FR/r-$n.chiral` inside it). Every
native judge resolves `prog/gate-*.chiral`, a `.chiral` file inside the `prog`
root, **so the in-root branch is on the suite's hot path.**

### Which diagnostics are pinned

No live phase pins any text either resolver prints: a grep for `no module '`,
`chirality-resolve: `, `module not found`, `extension collision` and `could not
resolve` over `tools/test`, `prog` and `lib`, outside the two resolvers, returns
nothing. The one consumer of the native text is `observe`'s `ob-nobuild` string,
which `tools/test/samples/e257/e257_h2.chiral:21` prints and no row compares.
**`E295`'s SPEC pins both, unbuilt.** Row R7s expects the shell's stderr first line
`chirality-resolve: no module 'zz\x1b[2Jzz'`, three lines
(`docs/elements/specs/E295-refusals-text-carries-no-control-SPEC.md:540`). R7 for
the native `res-err-msg` builds `prog/resolve.prog` over a candidate lib
(`:103`), and its step edits the shell file (`:372-377`). That SPEC carries
uncommitted edits in the working tree (git status at session start).

### The build rule's own use

`docs/definitions/working-discipline.md:26-27`: `. bin/chirality-resolve.sh;
chirality_blob_file "lib:prog" prog/compiler.prog > /tmp/blob.chiral`, then
generations from that one blob (`:28-31`). The same recipe is the CLI's
missing-compiler text (`bin/chirality:74-76`). `bin/chirality-bin` is tracked
(`git ls-files bin` lists `chirality`, `chirality-bin`, `chirality-resolve.sh`), and
it is the seed every self-build starts from (`working-discipline.md:19-21`).
`bin/chirality` puts every compile in a contained cgroup, 1024 MB by default
(`bin/chirality:38-43`).

### The wall-clock doc

`docs/benchmarks/test-suite-wall-clock.md:63-78` measured the shell provider at
118.556 s of a phase, 81.9 %, with ~7 forks per module per root. The page states
that **every figure on it predates the 2026-08-31 migration and is not a baseline**
(`:15-21`). The shell file's caches and its reduced fork count date from that day
(`bin/chirality-resolve.sh:84-86`, `:100-107`). The method (`:104-138`): compare a
phase only with the same phase over the same workload, take the workload count
from `git ls-tree`, quote a range rather than a threshold, and never read a
total-to-total drop as one change's effect.

### The probe

Run 2026-11-08, each step under `tools/contain/contain.sh -m 1024 -t 600`. The
scratch programs live in the session scratchpad and nothing in the tree changed.
`prog/resolve.prog` takes no file root, so the native side ran two scratch drivers.
Each imports `module/resolve` unchanged and reads `-L` lines plus a file path.
`fileroot` calls `bundle-src` and `put`s the blob, which is the library as built.
`stream` calls the library's own `resolve-all-list` and `rev-mods`, then `put`s
each module, its marker and the root in turn, with no `concat-mods`. That is the
emission this design proposes. Forks were counted as pids consumed in the
contained pid namespace. `strace` is not installed.

| measure | shell provider | native, `bundle-src` as built | native, streamed |
|---|---|---|---|
| `prog/compiler.prog`, 64 modules, 1,048,174 B | 1.265 s, 1.586 s real (0.47–0.52 user, 0.56–0.69 sys) | 0.646 s, 0.945 s real | 0.147–0.170 s real (0.08 user, 0.01–0.03 sys) |
| processes for that one resolve | 267, about 4.2 per module | 1 | 1 |
| peak memory, that resolve alone | 9 MB | 148 MB | 21 MB |
| `tools/test/samples/e168_cap_thread.prog`, 70 modules, 1,162,769 B | 1.253 s real, 291 processes | 0.789 s | 0.130–0.187 s |
| `cmp` against the shell blob | | byte-identical on both roots | byte-identical on both roots |
| Phase 7's shape: 112 roots (`grep -rl '^(def compile-main' lib prog`, no symlinks), each called as `run-tests.sh:190` calls it | 49.753 s real (20.99 user, 19.60 sys), 12,200 processes | | 5.421 s real (1.99 user, 0.81 sys) |
| Phase 7's 112 blobs | | | **112 of 112 byte-identical** to the shell's |
| `bin/chirality compile` of the fixture, end to end | 4.465 s, 4.176 s, of which the resolve is ~1.25 s | | ~0.15 s resolve, so ~2.9 to 3.2 s if the compile holds |

Three readings follow from the table:

- **The shell's per-root cache does nothing in Phase 7.** The 12,200 processes
  over 112 roots are a cold resolve per root, because the call runs inside
  `( cd "$REPO" && … )`.
- **Most of the native library's own cost is `concat-mods`.** Streaming the
  same module list took the compiler root from 0.65–0.95 s to 0.15 s and from
  148 MB to 21 MB. `bundle-src` stays quadratic for its in-memory caller,
  `observe`.
- **The compile, and not the resolve, is now the larger leg of every build.** On
  the fixture it is ~3 s against 0.15 s.

### Prior art

`records/findings.md` was searched for `bundler`, `import resolution`, `module
resolution`, `--make`, `go list`, `Kalyn`, `posix_spawn`, `fork cost` and `process
creation`. The one hit, FD on Austral (`records/findings.md:5148`), concerns
capability checks at import time and does not touch this fork. `E87`'s catalog cell
names the Kalyn bundler and GHC `--make` as `IMPL` references with no pin
(`docs/elements/catalog.md:120`). The question this design meets is how a
self-hosting toolchain seeds a helper program it needs before its own compiler can
rebuild that helper. No FD row answers it. It is owed as a `research` run (§7). The
call in §5 does not lean on it. It stands on the tree's own precedent: a tracked
seed binary rebuilt from source and promoted (`working-discipline.md:19-21`).

## 3. The delta

What §2 leaves missing:

1. **The driver cannot take the roots the tree builds.** It has no file root, so
   it cannot take any `.prog` and cannot take the in-root `.chiral` case every
   judge uses. It has no working-directory anchor for relative roots, and it takes
   one key where the shell's `chirality_blob` takes many.
2. **Emission is quadratic.** `concat-mods` costs 0.5–0.8 s and 127 MB above a
   streamed emit on the compiler root.
3. **Refusals go to stdout and lose what the shell says.** The importer is
   dropped, the searched roots and extensions are absent, and the collision names
   no root. A parse error in a module silently drops that module's imports.
4. **No promoted resolver binary exists.** Nothing builds one, tracks one or
   promotes one, and the build rule's recipe names the shell walk.
5. **The shell file holds a second provider.** It has 306 lines, of which the walk,
   probe, scan, caches and `readlink` legs are the provider, and seven front ends
   tune its cache.
6. **No phase gates the resolver's own behaviour.** `LE16`'s agreement is a comment
   (`lib/module/resolve.chiral:18-19`, `bin/chirality-resolve.sh:252-253`), and
   `LE17`'s collision and search-path rows are unported
   (`tools/test/run-tests.sh:470`).
7. **One behaviour is shared by both providers and is silent:** a file root inside
   root R whose key an earlier root also holds is resolved to the earlier root's
   file (`bin/chirality-resolve.sh:281-284` derives the key, then re-resolves it
   over every root). The caller asked for one file and gets another. No measured
   root hits it.

Not in the delta: the walk, the dedup, the post-order, the probe order, the
marker, the collision rule and the search-path order. All of these are built and
byte-identical today (112 of 112, plus the compiler and the fixture).

**Verdict:** a real delta. Four of its seven items are completion of the native
side, two are retirement of the shell side, and one is a gate.

## 4. The shapes

Both shapes below finish the native resolver, items 1 to 3 of §3. The fork is
where the program that runs on every build lives, and how it exists before it can
build itself. A third shape is listed because the tree's purity claim rules it out
by citation.

### Shape A: a tracked seed resolver, promoted with the compiler

- **Form:** `bin/chirality-resolve-bin`, the ELF of `prog/resolve.prog`, tracked
  beside `bin/chirality-bin`. `bin/chirality-resolve.sh` shrinks to two shell
  functions, `chirality_blob_file ROOTSPEC FILE` and `chirality_blob ROOTSPEC
  KEY…`. Each writes its directives into a here-string (`-C $PWD`, one `-L` per
  root, `-F file` or the keys) and runs the ELF beside the sourced file
  (`${BASH_SOURCE[0]%/*}`). That is no fork beyond the ELF. The provider keeps no
  cache and has no fallback. **Bootstrap:** the first seed is built once at the cut,
  by the shell walk that still exists at that commit, from `prog/resolve.prog`'s
  blob through `bin/chirality-bin`, and the shell walk is deleted in the same
  step. After that the seed resolves its own source: `bin/chirality-resolve-bin`
  bundles `prog/resolve.prog`, and the compiler being promoted compiles that blob
  into the candidate resolver. The candidate must bundle `prog/resolve.prog` to
  the same bytes the seed did, and it is promoted in the same commit as the
  compiler. The compiler's self-build is unchanged in shape: the seed resolver
  bundles `prog/compiler.prog`, and the compiler never depends on the resolver's
  bytes. A mutant tree gets the seed through `mutant.sh`'s existing `cp -a … bin`
  (`tools/test/mutant.sh:136`).
- **Costs:** a second tracked binary, 102,776 B at today's emission, re-committed
  whenever a compiler promotion changes emitted bytes. Promotion gains one build
  (0.38 s, measured: `bin/chirality compile prog/resolve.prog`) and one `cmp`. A
  row is needed that reddens when the seed lags the promoted compiler.
- **Forbids:** any build path that resolves without the ELF, which is wanted: there
  is one provider. It also forbids a resolver edit taking effect without a rebuild
  and promotion of the seed. That is the same rule the compiler lives under.

### Shape B: no tracked resolver, built per tree into a cache

- **Form:** `bin/chirality` and the suite build `prog/resolve.prog` on first use
  into an untracked cache keyed on the hash of its closure.
- **Costs:** the first build needs a blob of `prog/resolve.prog` before any resolver
  exists. That blob needs either the shell walk kept for one root, which leaves two
  providers and defeats the row, or a committed blob of the resolver's closure,
  which is a generated file that goes stale the moment `lib/prelude` moves. A
  hash of the closure also needs the closure, which is the resolver's own job.
- **Forbids:** nothing the row wants. It permits a second provider, which the row
  exists to remove.

### Shape C: the resolver folded into `bin/chirality-bin`

- **Form:** the compiler's `compile-main` takes directives on stdin, resolves and
  compiles in one process, and saves one exec and one pipe per build.
- **Costs:** the compiler's import closure gains file opens and the resolver
  (`surface/sexp` and `ports/file` are already inside it: the compiler blob carries
  `(end-module "surface/sexp")` and `(end-module "ports/file")`, but not
  `module/resolve`). Every resolver edit becomes a compiler self-build and a
  fixpoint.
- **Forbids:** the compiler as a pure `Str -> ELF`. Both providers state that
  property as the reason the provider is separate (`bin/chirality-resolve.sh:5-8`,
  `lib/module/resolve.chiral:339-341`), and it is what lets a provider be swapped
  without touching the compiler. Ruled out by those citations.

## 5. The call

- **Chosen: Shape A.** It is the one shape with a single provider and no
  bootstrap fallback. Its seed model is the one the tree already runs for the
  compiler (`docs/definitions/working-discipline.md:19-21`). Shape B needs a second
  provider or a committed blob to start. Shape C breaks the purity both providers
  cite.

**The native side, settled:**

- **Protocol.** One directive per line: `-C <dir>`, the directory relative roots
  and paths are read against. `-L <dir>` is repeatable, in order. Then either
  `-F <path>`, one file root, or one or more module keys. `-C` comes from the
  wrapper's `$PWD`. The resolver gains no `getcwd` port: `lib/ports/` holds none
  today, so it reads its anchor from the caller.
- **The in-root branch.** The resolver joins `-C` with each relative root and with
  the file, and normalises `.` and `..` by text. If the file lies under root R and
  ends in an importable extension, its key is the path relative to R. The key is
  resolved over the whole search path. If the first root that holds the key is not
  R, the resolver refuses (`re-root-shadowed`, naming both files). Otherwise it
  bundles the key with its marker. A file under no root goes through
  `bundle-src`'s existing arm. Normalisation is by text where the shell used
  `readlink -f`, so the two would part only on a path through a symlink:
  `find lib prog tools/test -type l` returns nothing. That gap is named as a limit
  in §7 and pinned by the step-1 identity check over every root the suite resolves.
- **Emission** streams with `put`: each module, its marker, then the root and
  `"\n"`. Nothing is written until the walk has finished, so a refusal leaves
  stdout empty, as the shell's walk does.
- **Refusals** go through `trace` to stderr with exit 1, in the shell's texts and
  line shapes (`bin/chirality-resolve.sh:192-194`, `:227-230`). The collision names
  `<root>/<key><ext>` for both hits. The not-found names the key, the searched
  roots, the extensions probed, and `imported from` with the importer's path when
  there is one. Two refusals are new: `re-parse-err`, naming the module and the
  reader's position, for the parse error `:109` now swallows, and
  `re-root-shadowed`. `res-err-msg` renders these, and `observe` reads the same
  sentence.
- **`concat-mods` is left alone for `observe`.** That caller needs the blob as a
  `Str`. Its quadratic cost is the `bcat` class `E84` removes
  (`docs/elements/ledger.md:175`, "bytes-concat"). `concat-mods` is not on `E84`'s
  named site list, so a row is owed (§7).

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Is the native resolver complete enough today? | RESOLVED: no, it lacks items 1 to 3 of §3 | §2's table. The walk itself is byte-identical on 114 roots |
| 2 | Where the resolver ELF lives | RESOLVED: `bin/chirality-resolve-bin`, tracked, promoted in the same commit as `bin/chirality-bin` | `docs/definitions/working-discipline.md:19-21`. The author keeps a veto on a second tracked binary |
| 3 | The bootstrap | RESOLVED: the first seed is built once by the shell walk at the cut, which is deleted in the same step. Afterwards the seed bundles `prog/resolve.prog` and the promoted compiler builds the next seed. The candidate's own bundle of `prog/resolve.prog` must equal the seed's | Shape A. The compiler's self-build reads the seed and never its own output |
| 4 | What `bin/chirality-resolve.sh` becomes | RESOLVED: two functions that run the ELF, about 40 lines with the header. `chirality_imports` and every `_chirality_*` helper and cache are deleted | 87 call sites use only `chirality_blob_file` (§2). `chirality_blob` is kept because sample headers spell it as a recipe |
| 5 | How the callers migrate | RESOLVED: by the kept name. No call site is edited. The seven `CHIRALITY_NO_CACHE` exports and their comments citing `:80-82`, which will cite nothing, are deleted | §2's caller table |
| 6 | The diagnostics' texts | RESOLVED: the shell's texts, from the native resolver | No live phase pins either. The shell's text carries what `ResErr` already holds (`re-not-found`'s `from`, `lib/module/resolve.chiral:122`) and the native rendering drops it (`:428-429`). The tree's position is that a carried fact is printed rather than dropped |
| 7 | A file root shadowed by an earlier root | RESOLVED: refused, `re-root-shadowed` | The tree's own rule for one key with two identities: *"never a silent pick"* (`bin/chirality-resolve.sh:58-59`) |
| 8 | Order against `E295` | RESOLVED by the two-branch rule `E295`'s SPEC uses for `E278` and `E289` (`docs/elements/specs/E295-refusals-text-carries-no-control-SPEC.md:164-165`) | **`E295` first:** this element's step 1 carries `str-shown` into the new `res-err-msg` joins, and its step 2 re-points `E295`'s R7s row at the native text through the wrapper. **This first:** `E295`'s shell half, R7 shell, R7s and `shmut` (`:102`, `:372-377`, `:420-421`, `:540`), comes off the shell file, and R7 native is re-pinned on the new texts. That work is `E295`'s revisit |
| 9 | The gate | RESOLVED: Phase 101, a native judge over a fixture tree, nine mutants, a seed row and a no-fallback row. The two-provider differential runs once, at the cut, as the migration's evidence, not as a standing row | A standing differential needs a second provider. The standing rows take their expected bytes from what each fixture means |
| 10 | The phase number | RESOLVED: **101** | `grep -rhoE '[Pp]hase (9[0-9]\|1[0-9][0-9])'` over `tools/test/run-tests.sh`, `docs/elements/specs`, `docs/arcs/parts`, `docs/arcs`, `records` and `.planning` tops out at 100. A slot number confers no ownership (`docs/decisions/decision-fixpoint-phase.md:153`), so Phase 11's slot stays with `LE24` |
| 11 | What becomes of `E87`, `LE16`, `LE17` and PRB-59 | RESOLVED, after build, through a `revisit` each, not edited here | `E87`'s catalog cell: one provider. `LE16`'s wanted (agreement by an instrument) is met once at the cut and then dissolves, since one provider cannot disagree with itself. `LE17`'s resolver half (multi-root order, collision) is held by Phase 101's rows P3 and P4, and its ledger citation stays its own. PRB-59 is fixed |
| 12 | `concat-mods` for `observe` | DEFERRED, a row owed (§7) | `E84`'s `bytes-concat` is the instrument. `concat-mods` is not on `E84`'s site list |

### The gate, Phase 101

The front end is `tools/test/provider.sh` and the judge `prog/gate-provider.chiral`,
built by `judge_build`. The fixture tree is `tools/test/samples/le44/`, with roots
`ra/` and `rb/`. Each row runs the resolver ELF under test with a directive text.
Its expected stdout is written in the judge from what the fixture sources mean,
never captured from a run.

| row | case | expected |
|---|---|---|
| P0 | every fixture key resolves | exit 0 on each |
| P1 | diamond: r imports a, b; a and b import c | stdout is c, a, b, each followed by its marker, then r's source and `"\n"` |
| P2 | cycle: a imports b, b imports a | terminates, each once, b before a. A bounded run's deadline turns a hang red |
| P3 | the key in both `ra` and `rb` | `ra`'s bytes, `rb`'s absent |
| P4 | `x.chiral` beside `x.port` in one root | exit 1, stdout empty, stderr's first line `chirality-resolve: module extension collision on 'x'`, both root paths on its second |
| P5 | an import of a missing key from a module | exit 1, stdout empty, four lines: key, `searched:`, extensions, `imported from <path>` |
| P6 | `(import "p")` where only `p.prog` exists | P5's refusal with three lines |
| P7 | `(import "q")` in a comment, inside a string and nested in a form | q is not a dependency |
| P8 | a file root under no root | no marker for the root, root last, one trailing newline |
| P9 | a file root inside `ra`, re-imported by its own dep | keyed, marker present, emitted once |
| P10 | a file root in `rb` whose key `ra` also holds | exit 1, `re-root-shadowed` naming both files |
| P11 | a module that does not parse | exit 1, stderr names the module and the position |
| P12 | the seed | `bin/chirality-resolve-bin` is byte-identical to what `bin/chirality-bin` builds from the seed's bundle of `prog/resolve.prog`, each checked non-empty first |
| P13 | no fallback | with the ELF moved aside in a scratch copy of `bin/`, `chirality_blob_file` exits non-zero, stdout empty, and stderr names the missing ELF |

Mutants are built from scratch copies of `lib/module/resolve.chiral` and
`prog/resolve.prog`, bundled by the seed and compiled by `$CC`. No mutant compiler
is needed. Each must redden its rows:

- MR1, marker dropped: P1, P8, P9.
- MR2, pre-order: P1.
- MR3, the `seen` check removed: P2 by deadline.
- MR4, collision takes the first hit: P4.
- MR5, roots reversed: P3.
- MR6, importer dropped: P5.
- MR7, in-root branch removed: P9.
- MR8, the parse error swallowed: P11.
- MR9, the shadow check removed: P10.

`run-tests.sh` gains `run_phase 101` beside the other front ends, and the Phase 11
notice drops its resolver clause for a pointer to 101 (`:470`). Wall clock gates
nothing (step 4).

## 6. The mint packet

- **Elements:** one. The driver protocol, the library's completion, the seed and
  its promotion rule, the wrapper and the gate constrain each other. The seed is
  the driver's ELF. The wrapper is shaped by the protocol. The gate's P12 and P13
  exist because of the seed and the wrapper. Split, each part would ship a provider
  nobody runs or a wrapper with nothing to run.
- **Band:** `UNASSIGNED`. The arc holds no reserved block
  (`docs/arcs/lowering-and-emit-arc.md:42`).
- **Catalog row:**
  `| E<NN> | **One import provider: every build resolves through the native resolver.** prog/resolve.prog takes -C, -L, then -F <file> or keys, and resolves a file root inside a root by its key, refusing one an earlier root shadows; emission streams with no concat; refusals go to stderr in bin/chirality-resolve.sh's texts, importer included, plus re-parse-err and re-root-shadowed. Its ELF bin/chirality-resolve-bin is tracked, seeded once by the shell walk at the cut, then rebuilt from its own bundle and promoted with bin/chirality-bin. bin/chirality-resolve.sh keeps chirality_blob_file and chirality_blob as a run of that ELF and nothing else. Check: Phase 101, rows P0-P13, mutants MR1-MR9 each red on its rows; the two-provider blobs byte-identical on every call the suite makes, run once at the cut; wall clock recorded, gating nothing | tool | E87 (lib/module/resolve.chiral, prog/resolve.prog); E155; the shell provider bin/chirality-resolve.sh | in-tree | 267 processes and 1.27 s to resolve the compiler against 0.15 s streamed native, byte-identical; Phase 7's resolves 49.8 s against 5.4 s, 112 of 112 identical, measured 2026-11-08 (docs/arcs/parts/lowering-and-emit-LE45.md §2) | SH |`
- **Ledger row:**
  `| E<NN> | imports | design | One import provider: prog/resolve.prog over lib/module/resolve.chiral runs every build as the tracked bin/chirality-resolve-bin, promoted with bin/chirality-bin; bin/chirality-resolve.sh a run of it; Phase 101 | SH |`
- **Size:** about 20 files. The basis is §2's line counts and the probe drivers,
  which already hold the protocol parse (45 lines) and the streamed emit (25
  lines).

| step | what | files | lines | check |
|---|---|---|---|---|
| 1 | the native side: protocol `-C`, `-F` and many keys; in-root branch with text normalisation; `re-root-shadowed`; `re-parse-err`; streamed emit; `res-err-msg` in the shell's texts; diagnostics through `trace` | `lib/module/resolve.chiral`, `prog/resolve.prog` | +140, −25 | the candidate resolver built by `bin/chirality-bin`. A scratch shim run under the suite calls both providers on every `chirality_blob_file` the suite makes and `cmp`s each pair: zero mismatches over N calls, N recorded. Not committed |
| 2 | the cut: seed built through the still-present shell walk; the shell file cut to the two functions; recipe and promotion line | `bin/chirality-resolve-bin` (new), `bin/chirality-resolve.sh` (306 → ~40), `bin/chirality` (`:49-59` comments, `:74-76` recipe), `docs/definitions/working-discipline.md` (`:26-27` and a promotion line), the seven `CHIRALITY_NO_CACHE` files, `tools/README.md:52` | +60, −290 | suite equal to the saved baseline, compiled under the new provider. The fork count and wall clock of one compile recorded |
| 3 | Phase 101 | `tools/test/provider.sh`, `prog/gate-provider.chiral`, `tools/test/samples/le44/` (~14 small files), `tools/test/run-tests.sh` (`run_phase 101`, `:470`), `tools/test/census/gate-reach.chiral:35` (entry removed: the root is reached) | +450 | 14 of 14 rows green; MR1 to MR9 each red on its predicted rows |
| 4 | the measurement | `docs/benchmarks/test-suite-wall-clock.md` (a dated section by its own method) | +40 | the compiler root, the fixture compile, Phase 7 alone, and the suite back to back, before (base tree in a worktree) and after. Workload counts from `git ls-tree`. A range, gating nothing |

- **Related:** [[arcs/lowering-and-emit-arc]] `LE16`, `LE17`, `LE24`;
  [[elements/specs/E295-refusals-text-carries-no-control-SPEC]];
  [[benchmarks/test-suite-wall-clock]]; PRB-59.

Every `E#` named here is already minted: `E84`, `E87`, `E155`, `E295`.

## 7. Residue and pins owed

- **The duplicate id** `lowering-and-emit/LE45` (`docs/arcs/lowering-and-emit-arc.md:678`,
  `:679`), clerical for the arc's owner. The older row, the label row, is cited by
  PRB-196 (`records/lenses/problems.md:2690`). This row's cells at `:678` are
  copied from `LE40`–`LE43` and want G4, `tool`, `connect`, `1`.
- **A row owed for `concat-mods`.** `observe`'s in-memory bundle stays quadratic:
  0.5 to 0.8 s and about 127 MB above streaming on a compiler-sized root, read
  in Phases 2 and 12. The instrument is `E84`'s `bytes-concat`. It belongs to
  `memory-discipline` or to this arc. This design opens no row, since the arc file
  is not this run's to write.
- **The compile is the larger leg now.** The fixture compiles in ~3 s against
  0.15 s to resolve it, and Phase 7 compiles 112 roots. The suite's next wall-clock
  win is in the compiler, which requirement 7's rows hold.
- **A limit, named:** text normalisation agrees with `readlink -f` only on paths
  that cross no symlink. The tree holds none today (`find lib prog tools/test -type
  l` is empty). The step-1 identity check is the evidence for every root the suite
  resolves.
- **Research owed**, one `research` run: how self-hosting toolchains seed a helper
  they need before their own compiler can rebuild it. Two candidate subjects are
  the committed WebAssembly seed in Zig's tree and Go's `cmd/dist` bootstrap. The
  run should also pin the `IMPL` references `E87` cites, the Kalyn bundler and GHC
  `--make`. Neither is pinned, and the call does not lean on them.
- **`E295`'s SPEC** pins shell texts this element deletes. §5 question 8 carries
  both orders. The SPEC is being edited in another lane's working tree.
- **Two documents go stale on build** and need a revisit, not an edit here. One is
  `docs/benchmarks/test-suite-wall-clock.md:63-80`, whose "~7 forks per module" and
  "the native provider … already exists" predate the migration: today's figure is
  ~4.2 and the native path has no consumer. The other is
  `bin/chirality-resolve.sh:76-82`, whose cache rationale for Phase 7 is defeated by
  `run-tests.sh:190`. That text dies with the cut.
