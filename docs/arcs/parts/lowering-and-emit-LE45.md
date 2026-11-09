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

⚑ **Renumbered from `LE44` by `67e55915`.** The unspellable-labels row drawn by
`a6f2a224` took `LE44` first and PRB-196 cites it there
(`records/lenses/problems.md:2690`). This row is `lowering-and-emit/LE45` at
`docs/arcs/lowering-and-emit-arc.md:678`, and the label row is `:679`. The row's
`group`, `kind`, `origin` and `req` cells at `:678` still read
`erase | law | new | 1`, copied from `LE40` to `LE43` above it (`:674-677`). For this
row the frontmatter reads `tool`, `connect`, and group G4, "the blob and the path"
(`:115`). Correcting the cells is clerical work for the arc's owner (§7).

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
  resolver. This row designs no reader, so [[banks/attack-position]] Shard 4,
  "the parser and decoder", **unswept** (`docs/banks/attack-position.md:105`), is
  not opened here: the directive protocol is a line split of the wrapper's own
  text. The row does build, format and cross, and each class the swept shards
  name for those positions has an answer:

  | position, class | bank | answer |
  |---|---|---|
  | the builder: unbounded growth, quadratic building | Shard 1 (`docs/banks/attack-position.md:76`) | construction: the emit streams with `put` and builds no blob (§5). `observe`'s `concat-mods` stays quadratic, a row owed (§5 q12) |
  | the terminal: a control sequence in a refusal that echoes a key or a path | Shard 3 (`:181`) | `E295`'s `str-shown` on every join the new texts make, in either build order (§5 q8) |
  | the crossing: a path with an interior NUL handed to `open-ro` | Shard 7 (`:235`) | refused: a key holding a NUL byte is refused before any open (`re-not-found`, the key shown by `str-shown`), row P16 and mutant MR17. Today `open-ext` (`lib/module/resolve.chiral:203-206`) appends the terminator to whatever the key holds, so the open stops at the first NUL |

### The two providers

| what exists | where | rung | reached by |
|---|---|---|---|
| the shell provider's walk: post-order DFS, one shared `seen`, a module emitted after its deps, an `(end-module "<key>")` after each module | `bin/chirality-resolve.sh:209-259` | IMPLEMENTED | every build: `bin/chirality:59`, `:99`, and the 85 calls below |
| the shell's import scan: comment lines stripped, then `grep -oE '\(import "[^"]+"\)'` anywhere in the file. Three processes per uncached file | `:108-121`, `:131-145` | IMPLEMENTED | the walk |
| the shell's probe over `.chiral .port .manifest`, with a two-hit refusal `module extension collision` | `:174-199`, texts `:192-194` | IMPLEMENTED | the walk |
| the shell's not-found refusal: key, `searched:` roots, extensions probed, `imported from` | `:225-233` | IMPLEMENTED | the walk |
| the arbitrary-path root: `readlink -f` on the file and on each root. A file inside a root becomes its key and goes through `chirality_blob`, marker and all. Any other file has its imports resolved and is appended raw, with no marker and a trailing newline | `:269-306`, forks `:273`, `:276`, `:304` | IMPLEMENTED | `bin/chirality:99`, every front end |
| three per-process caches (imports, probes, bytes) | `:88-90`, rationale `:67-87` | IMPLEMENTED | callers that loop in one shell. The rationale names Phase 7 (`:79-80`), and Phase 7 calls the provider inside a subshell (`tools/test/run-tests.sh:190`), so each root's cache dies with it. See the probe below |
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
| the judge library | 1 | `tools/test/judge.sh:43`, `judge_blob` `:45-48` with a third root `tools/test/census`. 26 scripts call `judge_build` |
| the mutant harness | 1 | `tools/test/mutant.sh:145-146`, which sources **the mutated tree's own copy** after `cp -a … bin` (`:136`) |
| front ends that source it and call `chirality_blob_file` | 24 | apply-spine, apply-word, arity, capture-fields, crypto, defunc-blame, diag, doc, encoding, face, keccak-p, matcher, mul-widen, opt-census, pretty, recording, registration, render-doc, row, shape-census, span-over, syscall-manifest, tal-check, transport |
| front ends that name it in a comment and inherit the function through `judge.sh` | 7 | effect-row, op-agree, pin, region-buffer, seal call `chirality_blob_file`. i64-str and zero-contract do not call it. All seven export `CHIRALITY_NO_CACHE=1` and cite `bin/chirality-resolve.sh:80-82` (`tools/test/effect-row.sh:47-48`, `i64-str.sh:39-40`, `zero-contract.sh:37-38`, `pin.sh:22-24`, `:88`, and likewise in the other three) |
| prose | 3 | `tools/README.md:52`, `tools/test/census/gate-reach.chiral:35`, `tools/test/samples/e170_fixed_digest.prog:19` |

Eleven more scripts call `chirality_blob_file` without naming the file, through
`judge.sh`, among them `duplicate-label.sh`, `run-bounded.sh:85` and
`closure-dispatch.sh`. **In all, 48 files at HEAD name `chirality_blob_file`, the
provider among them, and 87 lines outside the provider and outside comments spell
it: 85 calls, the recipe text in `bin/chirality:75`, and the prose line
`tools/test/MIGRATION-NOTES.md:125`** (`git grep -n chirality_blob_file HEAD --
tools bin`, comment lines dropped). Every one of the 85 passes two arguments, a
search path and a file, and none reads a cache, a global or a helper of the
provider. No caller outside the provider uses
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
(`:103`, row R7n at `:541`), its step edits the shell file (`:372-377`), and its
mutant MS1 edits the shell's not-found join (`:577`). The SPEC is audited and
committed (`7058e9e4`).

**PRB-194 lives in the shell's scan alone.** Its three routes, an import key read
without the reader's escapes, a NUL byte that blinds the `grep`, and the unquoted
`_CHIR_DEPS=( $out )` that globs and splits a key
(`records/lenses/problems.md:2665-2672`, owner `file-types/K7`), are all in
`bin/chirality-resolve.sh:115-117`, `:135`, `:138-143`. The native scan takes keys
from `read-all-str`, the compiler's own reader.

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

The drivers are not in the tree, so the commands are stated here. Each driver is
built by `bin/chirality compile <driver>.prog -o <driver>` (0.4 s, 102,776 B for
`stream`, the same size as `prog/resolve.prog`'s ELF). Then, from the tree root,
each command timed by bash's `time` with pids read before and after:

```
bash -c '. bin/chirality-resolve.sh; chirality_blob_file lib:prog prog/compiler.prog > sh.blob'
bash -c "printf -- '-L lib\n-L prog\nprog/compiler.prog\n' | ./stream > st.blob"
cmp sh.blob st.blob
# Phase 7's shape: one shell sources the provider, then per root
( cd "$REPO" && chirality_blob_file lib:prog "$r" ) > "out/${r//\//_}.sh"
printf -- '-L lib\n-L prog\n%s\n' "$r" | ./stream > "out/${r//\//_}.nat"
```

The output name must be the root's whole path: two Phase 7 roots share the
basename `t1_child_wiring.prog`, and a sweep keyed on the basename compares one of
them twice.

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

**Re-run by the DESIGN audit**, 2026-11-08 at `67e55915`, the drivers rebuilt from
the same sources (`stream` byte-identical to the design's), each step under
`tools/contain/contain.sh -m 1024 -t 600`, on a quieter machine:

| measure | shell provider | native, `bundle-src` as built | native, streamed |
|---|---|---|---|
| `prog/compiler.prog`, three runs | 0.546–0.657 s real, 267 processes | 0.428–0.452 s | 0.111–0.115 s |
| peak memory, that resolve alone | 10 MB | 148 MB | under 23 MB with its shell |
| `e168_cap_thread.prog` | 0.576 s, 291 processes | | 0.102 s |
| `cmp` against the shell blob | | identical on both roots | identical on both roots |
| Phase 7's 112 roots, output named by whole path | 40.171 s real (18.22 user, 14.32 sys), 12,088 processes | | 3.154 s real (1.29 user, 0.40 sys) |
| Phase 7's 112 blobs | | | **112 of 112 byte-identical**, each shell blob non-empty |

The process counts and the identities reproduce. The times move with the
machine's load, by a factor of two on the shell side, and the ratio holds at five
to thirteen. **All 112 Phase 7 roots are `.prog` files**, so every identity above
is the arbitrary-path arm. The in-root arm, which every native judge takes, has no
native implementation yet and no measurement. Step 1's identity check over every
call the suite makes is its only evidence.

Three readings follow from the table:

- **The shell's per-root cache does nothing in Phase 7.** The 12,088 to 12,200 processes
  over 112 roots are a cold resolve per root, because the call runs inside
  `( cd "$REPO" && … )`.
- **Most of the native library's own cost is `concat-mods`.** Streaming the
  same module list took the compiler root from 0.43–0.95 s to 0.11–0.17 s and
  from 148 MB to 21 MB. `bundle-src` stays quadratic for its in-memory caller,
  `observe`.
- **The compile, and not the resolve, is now the larger leg of every build.** On
  the fixture it is ~3 s against 0.1–0.15 s.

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
2. **Emission is quadratic.** `concat-mods` costs 0.3–0.8 s and 127 MB above a
   streamed emit on the compiler root.
3. **Refusals go to stdout and lose what the shell says.** The importer is
   dropped, the searched roots and extensions are absent, and the collision names
   no root. A parse error in a module silently drops that module's imports. A
   key holding a NUL byte reaches `open-ro` cut at the NUL.
4. **No promoted resolver binary exists.** Nothing builds one, tracks one or
   promotes one, and the build rule's recipe names the shell walk.
5. **The shell file holds a second provider.** It has 306 lines, of which the walk,
   probe, scan, caches and `readlink` legs are the provider, and seven front ends
   tune its cache.
6. **No phase gates the resolver's own behaviour.** `LE16`'s agreement is a comment
   (`lib/module/resolve.chiral:18-19`, `bin/chirality-resolve.sh:252-253`), and
   `LE17`'s collision and search-path rows are unported
   (`tools/test/run-tests.sh:469`).
7. **One behaviour is shared by both providers and is silent:** a file root inside
   root R whose key an earlier root also holds is resolved to the earlier root's
   file (`bin/chirality-resolve.sh:281-284` derives the key, then re-resolves it
   over every root). The caller asked for one file and gets another. No measured
   root hits it.

Not in the delta: the walk, the dedup, the post-order, the probe order, the
marker, the collision rule and the search-path order. All of these are built and
byte-identical today on the arbitrary-path arm (112 of 112, plus the compiler and
the fixture).

Closed by the cut and built by nothing: PRB-194's three routes (§2), which live in
the shell's scan and die with it. Its owner, `file-types/K7`, is told through the
revisit in §5 q11.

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
  root, `-F file` or the keys) and runs the ELF beside the sourced file. Its path
  is fixed once, when the file is sourced, from `${BASH_SOURCE[0]%/*}` joined with
  `$PWD` when that is relative, by parameter expansion and with no fork. Callers
  source the file and then `cd` (every front end runs `( cd "$REPO" && … )`), and
  the recipes source it by a relative path (`bin/chirality:74`,
  `docs/definitions/working-discipline.md:27`), so a path read at call time
  would miss. That is no fork beyond the ELF. The ELF runs under the caller's
  stack limit: the streamed driver resolves the compiler root under 8 MB, measured
  by the audit, so the wrapper needs no `ulimit` subshell. The provider keeps no
  cache and has no fallback. **Bootstrap:** the first seed is built once at the cut,
  by the shell walk that still exists at that commit, from `prog/resolve.prog`'s
  blob through `bin/chirality-bin`, and the shell walk is deleted in the same
  step. After that the seed resolves its own source: `bin/chirality-resolve-bin`
  bundles `prog/resolve.prog`, and the compiler being promoted compiles that blob
  into the candidate resolver. While the resolver's sources hold still, the
  candidate must bundle `prog/resolve.prog` to the same bytes the seed did, and it
  is promoted in the same commit as the
  compiler. When the resolver's own sources change, the seed is rebuilt by
  generations, as the compiler is (`docs/definitions/working-discipline.md:23-32`):
  `R1` is the promoted compiler's build of the seed's bundle of `prog/resolve.prog`,
  `R2` its build of `R1`'s bundle, and at the first two consecutive generations
  whose bundles of `prog/resolve.prog` agree, each checked non-empty, the later
  one is the seed. A change that leaves the resolver's output alone agrees at the
  seed and `R1`, so `R1` is promoted; one that changes it, the marker for
  instance, agrees at `R1` and `R2`, so `R2` is. Either way the promoted seed is
  the compiler's build of its own bundle, which is row P12. The cap is the build
  rule's (`:47-50`). The compiler is built first and the resolver second, since the compiler's blob is the seed's output and the resolver
  is the compiler's. The compiler's self-build is unchanged in shape: the seed resolver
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
  there is one. Roots and paths print as the caller spelled them, never joined
  with `-C`, since the shell prints `${roots[*]}` and `$root/$key$e` as given. The
  importer is the module's `<root>/<key><ext>`: `Mod`'s `path` holds `<key><ext>`
  alone today (`lib/module/resolve.chiral:275-279`), so the not-found carries the
  root with it. A key the root file imports, or a key named on the command, has no
  importer and prints three lines, as the shell's `chirality_blob "$rootspec"
  $deps` does (`bin/chirality-resolve.sh:297`, `:230`). Four refusals are new:
  `re-parse-err`, naming the module and the reader's position, for the parse error
  `:109` now swallows; `re-root-shadowed`; a key holding a NUL byte, refused before
  any open; and a `-F` root that cannot be opened, as `re-read-err` naming the path,
  where the shell printed `cat`'s own message (`:304`). `res-err-msg` renders these,
  and `observe` reads the same sentence.
- **`concat-mods` is left alone for `observe`.** That caller needs the blob as a
  `Str`. Its quadratic cost is the `bcat` class `E84` removes
  (`docs/elements/ledger.md:175`, "bytes-concat"). `concat-mods` is not on `E84`'s
  named site list, so a row is owed (§7).

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Is the native resolver complete enough today? | RESOLVED: no, it lacks items 1 to 3 of §3 | §2's table. The walk itself is byte-identical on 114 roots |
| 2 | Where the resolver ELF lives | RESOLVED: `bin/chirality-resolve-bin`, tracked, promoted in the same commit as `bin/chirality-bin` | `docs/definitions/working-discipline.md:19-21`. The author keeps a veto on a second tracked binary |
| 3 | The bootstrap | RESOLVED: the first seed is built once by the shell walk at the cut, which is deleted in the same step. Afterwards the seed bundles `prog/resolve.prog` and the promoted compiler builds the next seed. While the resolver's sources hold still, the candidate's own bundle of `prog/resolve.prog` must equal the seed's; when they change the seed is rebuilt by generations until two consecutive bundles agree, capped as the compiler is | Shape A; `docs/definitions/working-discipline.md:23-32`, `:47-50`. The compiler's self-build reads the seed and never its own output, and the compiler's closure holds no `module/resolve` (the audit's grep of the compiler blob for `(end-module "module/resolve")`: 0), so neither binary's bytes are an input to the other's source |
| 4 | What `bin/chirality-resolve.sh` becomes | RESOLVED: two functions that run the ELF, about 40 lines with the header. `chirality_imports` and every `_chirality_*` helper and cache are deleted | The 85 calls use only `chirality_blob_file`, each with a search path and one file (§2). `chirality_blob` is kept because sample headers spell it as a recipe |
| 5 | How the callers migrate | RESOLVED: by the kept name. No call site is edited. The seven `CHIRALITY_NO_CACHE` exports and their comments citing `:80-82`, which will cite nothing, are deleted | §2's caller table |
| 6 | The diagnostics' texts | RESOLVED: the shell's texts, from the native resolver | No live phase pins either. The shell's text carries what `ResErr` already holds (`re-not-found`'s `from`, `lib/module/resolve.chiral:122`) and the native rendering drops it (`:428-429`). The tree's position is that a carried fact is printed rather than dropped |
| 7 | A file root shadowed by an earlier root | RESOLVED: refused, `re-root-shadowed` | The tree's own rule for one key with two identities: *"never a silent pick"* (`bin/chirality-resolve.sh:58-59`) |
| 8 | Order against `E295` | RESOLVED by the two-branch rule `E295`'s SPEC uses for `E278` and `E289` (`docs/elements/specs/E295-refusals-text-carries-no-control-SPEC.md:164-165`) | **`E295` first:** this element's step 1 carries `str-shown` into the new `res-err-msg` joins, and its step 2 edits `tools/test/refusal-bytes.sh`: R7s runs the candidate wrapper with the candidate ELF beside it, R7n (`:541`) is re-pinned on the shell-form text, now on stderr and with its `imported from` line, and MS1 (`:577`), whose needle dies with the walk, becomes a rebuild of `prog/resolve.prog` over a scratch `lib/` with the not-found join's `str-shown` removed, reddening R7s and R7n. **This first:** `E295`'s shell half, R7 shell, R7s and `shmut` (`:102`, `:372-377`, `:420-421`, `:540`), comes off the shell file, and R7 native is re-pinned on the new texts. That work is `E295`'s revisit |
| 9 | The gate | RESOLVED: Phase 104, a native judge with a shell front end over a fixture tree, seventeen rows, each with a run mutant, a seed row and a no-fallback row among them. The two-provider differential runs once, at the cut, over every call the suite makes, as the migration's evidence, not as a standing row, and its count is recorded (step 4) | `records/author-calls.md:546` (every gate chirality), `:545` (the judge built by the promoted binary, its closure holding none of what it judges), `:549` (a run mutant per row). A standing differential needs a second provider. The standing rows take their expected bytes from what each fixture means |
| 10 | The phase number | RESOLVED: **104** | `run_phase` lines end at 100 (`tools/test/run-tests.sh:424`, `E241`). Specs untracked in other lanes' working trees take the next three: `E296` takes 101 and gives 102 to `E297` (`docs/elements/specs/E296-value-numbering-over-typed-pool-SPEC.md:77`), and `E298` takes 103 (`docs/elements/specs/E298-cell-kernel-writes-region-buffer-SPEC.md:113`). A grep for `Phase 10[4-9]` and `run_phase 10[4-9]` over `docs/`, `records/`, `tools/`, `prog/` and `.planning/` returns nothing. Re-checked at SPEC step 0, since the slots above 100 were taken three times in one evening. A slot number confers no ownership (`docs/decisions/decision-fixpoint-phase.md:153`), so Phase 11's slot stays with `LE24` |
| 11 | What becomes of `E87`, `LE16`, `LE17`, PRB-59 and PRB-194 | RESOLVED, after build, through a `revisit` each, not edited here | `E87`'s catalog cell (`docs/elements/catalog.md:120`): one provider. `E87`'s ledger row (`docs/elements/ledger.md:139`, `built`, no phase) gains Phase 104 as its gate, the first phase to reach `prog/resolve.prog`. `LE16`'s wanted (agreement by an instrument) is met once at the cut and then dissolves, since one provider cannot disagree with itself. `LE17`'s resolver half (multi-root order, collision) is held by Phase 104's rows P3, P4 and P6, and its ledger citation stays its own. PRB-59 is fixed. PRB-194's routes die with the shell scan, a revisit for `file-types/K7` |
| 12 | `concat-mods` for `observe` | DEFERRED to a row of this arc, group G4, drawn 2026-11-08 as `lowering-and-emit/LE46` (§7) | The code is `lib/module/resolve.chiral:352-361`, this arc's G4 (`docs/arcs/lowering-and-emit-arc.md:115`); `E84`'s `bytes-concat` is the instrument (`docs/elements/ledger.md:175`), and `concat-mods` is not on `E84`'s site list. A deferral needs a row to point at, so the row is drawn before the mint |

### The gate, Phase 104

The front end is `tools/test/provider.sh` and the judge `prog/gate-provider.chiral`,
built by `judge_build`. The fixture tree is `tools/test/samples/le45/`, with roots
`ra/` and `rb/`. Each row runs the resolver ELF under test with a directive text.
Its expected stdout is written in the judge from what the fixture sources mean,
never captured from a run. The judge is built by the promoted binary and its
import closure holds no `module/resolve` and no `prog/resolve.prog`, the code it
judges (`records/author-calls.md:545`). The fixture holds at least one key of each
importable extension, `.chiral`, `.port` and `.manifest`.

| row | case | expected |
|---|---|---|
| P0 | every fixture key resolves, one of each importable extension among them | exit 0 on each |
| P1 | diamond: r imports a, b; a and b import c | stdout is c, a, b, each followed by its marker, then r's source and `"\n"` |
| P2 | cycle: a imports b, b imports a | terminates, each once, b before a. A bounded run's deadline turns a hang red |
| P3 | the key in both `ra` and `rb` | `ra`'s bytes, `rb`'s absent |
| P4 | `x.chiral` beside `x.port` in one root | exit 1, stdout empty, stderr's first line `chirality-resolve: module extension collision on 'x'`, both root paths on its second |
| P5 | an import of a missing key from a module | exit 1, stdout empty, four lines: key, `searched:`, extensions, `imported from <path>` |
| P6 | a file root under no root whose own `(import "p")` names a key where only `p.prog` exists | P5's refusal with three lines, no `imported from`, since the root file is no module |
| P7 | `(import "q")` in a comment, inside a string and nested in a form | q is not a dependency |
| P8 | a file root under no root | no marker for the root, root last, one trailing newline |
| P9 | a file root inside `ra`, re-imported by its own dep | keyed, marker present, emitted once |
| P10 | a file root in `rb` whose key `ra` also holds | exit 1, `re-root-shadowed` naming both files |
| P11 | a module that does not parse | exit 1, stderr names the module and the position |
| P12 | the seed | `bin/chirality-resolve-bin` is byte-identical to what `bin/chirality-bin` builds from the seed's bundle of `prog/resolve.prog`, each checked non-empty first |
| P13 | no fallback | with the ELF moved aside in a scratch copy of `bin/`, `chirality_blob_file` exits non-zero, stdout empty, and stderr names the missing ELF |
| P14 | many keys, `chirality_blob`'s form: keys k1 and k2 both import c | c once, k1's closure before k2's, each module with its marker, no root appended |
| P15 | `-F` naming a file that does not exist | exit 1, stdout empty, stderr names the path |
| P16 | a module whose `(import "…")` key holds a NUL byte | exit 1, stdout empty, stderr names the key with the NUL shown as `\x00`, and no file is opened under the cut name |

Mutants MR1 to MR12 and MR15 to MR17 are built from scratch copies of
`lib/module/resolve.chiral` and `prog/resolve.prog`, bundled by the seed and
compiled by `$CC`. MR13 edits a scratch copy of the seed and MR14 a scratch copy of
the wrapper. No mutant compiler is needed. Every row has a run mutant
(`records/author-calls.md:549`), and each must redden its rows:

- MR1, marker dropped: P1, P8, P9.
- MR2, pre-order: P1.
- MR3, the `seen` check removed: P2 by deadline.
- MR4, collision takes the first hit: P4.
- MR5, roots reversed: P3.
- MR6, importer dropped: P5.
- MR7, in-root branch removed: P9.
- MR8, the parse error swallowed: P11.
- MR9, the shadow check removed: P10.
- MR10, `.manifest` dropped from the probe: P0.
- MR11, `.prog` added to the probe: P6.
- MR12, the import scan by substring over the text, the shell's `grep`: P7.
- MR13, one byte of a scratch copy of the seed flipped: P12.
- MR14, a scratch wrapper that exits 0 with empty stdout when the ELF is absent: P13.
- MR15, `seen` reset between keys: P14.
- MR16, an unopenable `-F` root read as empty source: P15.
- MR17, the NUL check removed: P16.

`run-tests.sh` gains `run_phase 104` beside the other front ends, and the Phase 11
notice drops its resolver clause for a pointer to 104 (`:469`). Wall clock gates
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
  `| E<NN> | **One import provider: every build resolves through the native resolver.** prog/resolve.prog takes -C, -L, then -F <file> or keys, and resolves a file root inside a root by its key, refusing one an earlier root shadows; emission streams with no concat; refusals go to stderr in bin/chirality-resolve.sh's texts, importer included, plus re-parse-err, re-root-shadowed, a key holding a NUL refused before any open, and an unopenable -F root. Its ELF bin/chirality-resolve-bin is tracked, seeded once by the shell walk at the cut, then rebuilt from its own bundle by generations until two agree and promoted with bin/chirality-bin. bin/chirality-resolve.sh keeps chirality_blob_file and chirality_blob as a run of that ELF and nothing else. Check: Phase 104, native judge prog/gate-provider.chiral behind tools/test/provider.sh, rows P0-P16, mutants MR1-MR17 each red on its rows; the two-provider blobs byte-identical on every call the suite makes, run once at the cut; wall clock recorded, gating nothing | tool | E87 (lib/module/resolve.chiral, prog/resolve.prog); E155; the shell provider bin/chirality-resolve.sh | in-tree | 267 processes and 0.55 to 1.59 s to resolve the compiler against 0.11 to 0.17 s streamed native, byte-identical; Phase 7's resolves 40.2 to 49.8 s against 3.2 to 5.4 s, 112 of 112 identical, measured 2026-11-08 and re-run by the DESIGN audit (docs/arcs/parts/lowering-and-emit-LE45.md §2) | SH |`
- **Ledger row:**
  `| E<NN> | imports | design | One import provider: prog/resolve.prog over lib/module/resolve.chiral runs every build as the tracked bin/chirality-resolve-bin, promoted with bin/chirality-bin; bin/chirality-resolve.sh a run of it; Phase 104 | SH |`
- **Size:** about 36 files, 16 of them small fixture sources. The basis is §2's
  line counts and the probe drivers, which already hold the protocol parse (45
  lines) and the streamed emit (25 lines).

| step | what | files | lines | check |
|---|---|---|---|---|
| 1 | the native side: protocol `-C`, `-F` and many keys; in-root branch with text normalisation; `re-root-shadowed`; `re-parse-err`; streamed emit; `res-err-msg` in the shell's texts; diagnostics through `trace`; the NUL-key and unopenable-root refusals | `lib/module/resolve.chiral`, `prog/resolve.prog` | +160, −25 | the candidate resolver built by `bin/chirality-bin`. A scratch shim run under the suite calls both providers on every `chirality_blob_file` the suite makes and `cmp`s each pair: zero mismatches over N calls, N recorded. Not committed |
| 2 | the cut: seed built through the still-present shell walk; the shell file cut to the two functions; recipe and promotion line | `bin/chirality-resolve-bin` (new), `bin/chirality-resolve.sh` (306 → ~40), `bin/chirality` (`:49-59` comments, `:74-76` recipe), `docs/definitions/working-discipline.md` (`:26-27` and a promotion line), the seven `CHIRALITY_NO_CACHE` files, `tools/README.md:52`; under §5 q8's `E295`-first branch, `tools/test/refusal-bytes.sh` | +60, −290 | suite equal to the saved baseline, compiled under the new provider. The fork count and wall clock of one compile recorded |
| 3 | Phase 104 | `tools/test/provider.sh`, `prog/gate-provider.chiral`, `tools/test/samples/le45/` (~16 small files), `tools/test/run-tests.sh` (`run_phase 104`, `:469`), `tools/test/census/gate-reach.chiral:35` (entry removed: the root is reached) | +520 | 17 of 17 rows green; MR1 to MR17 each red on its predicted rows |
| 4 | the measurement | `docs/benchmarks/test-suite-wall-clock.md` (a dated section by its own method) | +40 | the compiler root, the fixture compile, Phase 7 alone, and the suite back to back, before (base tree in a worktree) and after. Workload counts from `git ls-tree`. A range, gating nothing. Step 1's N and its zero mismatches written beside them |

- **Related:** [[arcs/lowering-and-emit-arc]] `LE16`, `LE17`, `LE24`;
  [[elements/specs/E295-refusals-text-carries-no-control-SPEC]];
  [[benchmarks/test-suite-wall-clock]]; PRB-59; PRB-194.

Every `E#` named here is already minted: `E84`, `E87`, `E155`, `E295`.

## 7. Residue and pins owed

- **The roster cells**, clerical for the arc's owner. The id collision is settled
  (`67e55915`: the label row is `LE44` at `docs/arcs/lowering-and-emit-arc.md:679`,
  cited by PRB-196 at `records/lenses/problems.md:2690`). This row's cells at
  `:678` are still copied from `LE40`–`LE43` and want G4, `tool`, `connect`, `1`.
- **A row owed for `concat-mods`, owner this arc, group G4, the next free id
  `LE46`.** `observe`'s in-memory bundle stays quadratic: 0.3 to 0.8 s and about
  127 MB above streaming on a compiler-sized root, read in Phases 2 and 12. The
  code is `lib/module/resolve.chiral:352-361`, in G4 (`:115`); the instrument is
  `E84`'s `bytes-concat`, which `memory-discipline` builds. The arc file is not this
  run's to write, so the arc's owner draws the row, and it is drawn before the
  mint, since §5 q12 defers to it.
- **The compile is the larger leg now.** The fixture compiles in ~3 s against
  0.15 s to resolve it, and Phase 7 compiles 112 roots. The suite's next wall-clock
  win is in the compiler, which requirement 7's rows hold.
- **A limit, named:** text normalisation agrees with `readlink -f` only where the
  root and the file reach their common directory by the same spelling. A symlink
  inside the tree, or above it with the root spelled through it and the file
  spelled physically, parts the two, and the native resolver then treats an
  in-root file as foreign, silently: no marker, no refusal. The tree holds no
  symlink today (`find lib prog tools/test -type l` is empty), and every caller
  spells root and file from one `$REPO` or one `$PWD`. The step-1 identity check is
  the evidence for every root the suite resolves.
- **Research owed**, one `research` run: how self-hosting toolchains seed a helper
  they need before their own compiler can rebuild it. Two candidate subjects are
  the committed WebAssembly seed in Zig's tree and Go's `cmd/dist` bootstrap. The
  run should also pin the `IMPL` references `E87` cites, the Kalyn bundler and GHC
  `--make`. Neither is pinned, and the call does not lean on them.
- **`E295`'s SPEC** pins shell texts this element deletes. §5 question 8 carries
  both orders: under `E295` first this element's step 2 edits Phase 99's front
  end, and under this first `E295`'s revisit re-pins R7n and drops R7s and MS1.
- **PRB-194** (`records/lenses/problems.md:2665`) dies with the shell scan. Its
  owner `file-types/K7` is told through a revisit after build, and the native
  scan's agreement with the reader is by construction, one reader.
- **The phase slot** is taken on a working tree where `E296`, `E297` and `E298`
  claimed 101 to 103 the same evening. `design-to-spec` re-checks 104 at step 0.
- **Two documents go stale on build** and need a revisit, not an edit here. One is
  `docs/benchmarks/test-suite-wall-clock.md:63-80`, whose "~7 forks per module" and
  "the native provider … already exists" predate the migration: today's figure is
  ~4.2 and the native path has no consumer. The other is
  `bin/chirality-resolve.sh:76-82`, whose cache rationale for Phase 7 is defeated by
  `run-tests.sh:190`. That text dies with the cut.

## 8. Design audit, 2026-11-08

`pipeline-audit` at DESIGN level, HEAD `67e55915`, compiler sha256
`ff0f419d6e19…`. **Verdict: FAIL, not minted.** No author-tier FLAG. One clerical
blocker: §5 q12 defers `concat-mods` to a row that is not drawn yet.

**What holds.** Every §2 citation re-opened at HEAD and says what §2 says, after
the line fixes below: `bin/chirality-resolve.sh` `:5-8`, `:58-59`, `:76-82`,
`:88-90`, `:174-199`, `:209-259`, `:225-233`, `:252-253`, `:269-306`;
`lib/module/resolve.chiral` `:15-19`, `:54-68`, `:79-111`, `:121-128`,
`:217-265`, `:288-324`, `:339-341`, `:352-361`, `:400-406`, `:425-439`;
`prog/resolve.prog` `:24-32`, `:70-89`, `:94-104`; `bin/chirality:38-43`,
`:52-59`, `:74-76`, `:99`; `run-tests.sh:53-56`, `:101`, `:190`; `judge.sh:43-48`;
`mutant.sh:136`, `:145-146`; the arc's `:11-26`, `:42`, `:115`, `:179`, `:242-243`;
`working-discipline.md:19-32`; `module.md:350-352`; `attack-position.md:105`;
`decision-fixpoint-phase.md:153`; `wall-clock.md:15-21`, `:63-80`, `:104-138`;
`catalog.md:120`; `ledger.md:139`, `:175`; PRB-59 at `problems.md:826`; `E295`'s
SPEC `:102-103`, `:164-165`, `:372-377`, `:420-421`, `:540-541`. No phase pins a
resolver text (the §2 grep re-run). The compiler blob holds no
`module/resolve`, so the self-build does not read the resolver's bytes in a
cycle. The probe reproduces: the drivers rebuilt from the same source, `stream`
byte-identical to the design's; 267 and 291 processes; 148 MB for `bundle-src`;
the compiler root and the fixture byte-identical by both native paths; 112 of 112
Phase 7 blobs identical with outputs named by whole path. Times halve on a
quieter machine and the ratio holds (§2's re-run table). All 85 calls pass a
search path and one file, so the kept name leaves every one correct, provided
the wrapper fixes its ELF path at source time (FIX 6).

**FIX, applied in place.**

1. The id paragraph and §7 rewritten for the renumber (`67e55915`); the fixture
   directory `le44/` to `le45/`.
2. Line ranges: the shell's walk `:209-259`, scan `:108-121` and `:131-145`, cache
   rationale `:67-87`; the Phase 11 notice `:469` at HEAD (three sites); the build
   rule's cap `:47-50`.
3. Counts: 48 files name `chirality_blob_file`, and the 87 lines are 85 calls plus
   a recipe and a prose line; 26 scripts call `judge_build`.
4. The phase: 101 is `E296`'s and 102 `E297`'s by `E296`'s SPEC, 103 `E298`'s, all
   untracked in other lanes. Renumbered to 104 throughout.
5. The probe: commands stated, the audit's re-run recorded, the sweep's
   basename collision (`t1_child_wiring.prog` twice) named, and the fact that all
   112 roots are `.prog`, so the in-root arm is unmeasured and rests on step 1.
6. Bootstrap: the wrapper fixes the ELF's path when sourced (callers `cd` after
   sourcing, recipes source by a relative path); a resolver source change rebuilds
   the seed by generations, the later of two agreeing generations promoted, capped
   as the compiler is; the seed-equality rule scoped to unchanged sources.
7. Completeness: the not-found prints roots and paths as spelled, carries the
   importer's root, and has no `imported from` for the root file's own imports or a
   named key (P6 restated to say so); an unopenable `-F` root refused, where the
   shell printed `cat`'s text; PRB-194's three routes named as closed by the cut.
8. Position sweep: a class table for the builder, the terminal and the crossing;
   the interior-NUL class answered by a refusal (P16, MR17).
9. `E295` order: the `E295`-first branch now names `refusal-bytes.sh` in step 2,
   with R7s, R7n and MS1's replacement; the stale "uncommitted" remarks removed.
10. Gate: the judge's closure excludes `module/resolve` (`:545`); a run mutant on
   every row (`:549`): MR10 to MR16 for P0, P6, P7, P12, P13 and the new P14
   (many keys) and P15 (unopenable root); seventeen rows, seventeen mutants.
11. `E87`'s ledger row (`ledger.md:139`) given its fate: Phase 104 as its gate.
12. §6: the catalog row's figures as ranges over both runs, its check naming the
   judge and P0-P16 and MR1-MR17; size 36 files; step 4 records step 1's count.

**Not fixable here.**

- **The `concat-mods` row.** §5 q12 and §7 name the owner, this arc, group G4,
  drawn as `LE46` on 2026-11-08 by the orchestrator. The row is
  drawn and its id written into q12 and §7, the design is ready for the flip.
- **The roster cells** at `docs/arcs/lowering-and-emit-arc.md:678` read
  `erase | law | new | 1` and want `G4 | tool | connect | 1`. Clerical, with the
  row above.
