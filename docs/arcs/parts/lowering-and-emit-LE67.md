---
row: lowering-and-emit/LE67
arc: lowering-and-emit
title: the lowering's register maps (`cenv-pop`, `cenv-del`) and `term-refs` on `E340`'s hashed map, or kept with the measured reason
kind: primitive
origin: new
req: 7
status: draft
updated: 2026-11-19
---

# lowering-and-emit/LE67: the register maps and `term-refs`, measured and placed

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** the three sites `E340` left out of its adoption (the fold's
  constant env, the emitter's constant env, and the singleton prune's
  `term-refs` scan) each get the structure their measured access pattern needs,
  or keep the one they have with the measured reason, so that `E340`'s census
  plus this row covers every keyed lookup `LE53` §2 sampled (`records/author-calls.md:776`'s
  full scope: every site covered or its refusal named).
- **Serves:** requirement 7 of [[arcs/lowering-and-emit-arc]], "A compile does
  each piece of its work once, finds a name without scanning a list, and lowers
  only what the entry reaches", in two of its limbs: "every name environment
  that profile names is an ordered map" (`term-refs`) and "no accumulator is
  copied per element" (both register maps, §3).
- **Goal:** [[goals/emitted-speed]], condition 4, as requirement 7 states it
  (no bar; the work removed and the figure measured). [[goals/self-hosting]]
  condition 5 through the roster.

## 2. What the tree holds

Measured 2026-11-19 at HEAD `73c9c600` on a copy extracted by `git archive`
(the shared tree carries other lanes' edits under `lib/` and a modified
`bin/chirality-bin`). HEAD's `bin/chirality-bin` sha256 `8f612321…`; the
compiler blob `chirality_blob_file "lib:prog" prog/compiler.prog` is 1,129,439
B and compiles to 2,163,071 B equal to that binary. Every run below went through
`tools/contain/contain.sh -m 3072`, with `ulimit -s unlimited`, one at a time,
the probe first on `prog/samples/e108_shift.prog` (8,927 B blob, peak 9 MB)
before the compiler blob.

- **Bank:** [[banks/map-and-hash]]. Shard 1 lists both sites under this row,
  "open" (`docs/banks/map-and-hash.md:79-80`), the register maps "blocked on
  `E340` built"; §4's
  translation table already says "dense `I64` keys may want an array (`LE67`)"
  (`:234`); §5 carries them as residue (`:249`). Shard 3 and Shard 4 are
  `E340`'s seat and trie, specced and unbuilt (`docs/elements/ledger.md:593`).
  The bank's facet row "structure: chosen per site" (`:39`) is the rule this
  row applies.
- **Why `E340` left them out.** Its SPEC's non-goals exclude "a delete face, a
  fold, a key list or a size" (`docs/elements/specs/E340-hashed-keyed-map-with-seat-SPEC.md:48`);
  its residue names the register maps as "a dense `I64`-keyed structure over
  `E259`" and `term-refs` as "a reverse reference set", both "owed and
  unrostered" (`:413-421`); the audit's FIX 4 opened them (`:477-481`). `LE53`
  §6 placed them the same way (`docs/arcs/parts/lowering-and-emit-LE53.md:412-413`)
  and sampled them at 3.00% and 1.72% of a self-compile (`:102-103`, at
  `4abb998f`).

### The register maps: the code

| what exists | where | rung | reached by |
|---|---|---|---|
| the fold's constant env, `(List (Pair I64 CVal))`: `opt-cenv-get` a first-match scan, `cenv-pop` a filter that conses every non-matching pair whether or not the key is present, `cenv-set` a pop then a cons | `lib/lowering/upper/optimize.chiral:48-53` | IMPLEMENTED | `fold` (`:146`), adopted on every TFn by `opt-tfns` (`lib/lowering/compile-back.chiral:251-254`, `:275`) |
| the fold's updates: every defining instruction pops or sets its `dst`, an n-result call pops each (`cenv-pop-all`) | `optimize.chiral:82-111`, `:96-97` | IMPLEMENTED | `fold-instr` |
| the fold forks the env at a case: every branch and the default receive the same `cenv2`; a statically known scrutinee folds one branch | `optimize.chiral:125-145` | IMPLEMENTED | `fold-block`, `dispatch`, `fold-branches` |
| the emitter's constant env, `(List (Pair I64 I64))`: `cenv-del` the same filter, `cenv-put` a delete then a cons, `cenv-get` a first-match scan | `lib/lowering/mach/emit-core.chiral:25-43` | IMPLEMENTED | `emit-instr` reads it at a `ti-prim`'s second operand (`:174`); the fused compare reads it once (`:483-492`) |
| the emitter's update, `cenv-step`: a `ti-const` puts, every other defining instruction deletes its `dst`, `ti-calln` each `dst` | `emit-core.chiral:49-72` | IMPLEMENTED | `emit-code` (`:502`) |
| the emitter forks the env at a case: `emit-branches` hands each branch `(cenv-del-all ce binds)` over the same `ce`, the jump-table and fused paths hand every body `ce` | `emit-core.chiral:231-241`, `:390`, `:434`, `:530` | IMPLEMENTED | `emit-code`; each function starts from `nil` (`:547`) |
| the stated invariant: "Soundness does NOT assume SSA: every defining instruction deletes its dst's fact (cenv-step), so hand-authored tal that reuses scratch registers stays correct" | `emit-core.chiral:22-24` | a stated contract | read by `E301`'s planned `place-check`, which threads `cenv-step` (`docs/elements/specs/E301-rd-packed-SPEC.md:290-291`) |
| the residency map `res`, `(List (Pair I64 I64))`, at most six entries (one per argument register), empty on the shipping path | `emit-core.chiral:81-151`; `res-init` `:147-151` | IMPLEMENTED, uncalled on the shipping path (`docs/implementation/optimizer-inventory.md:332`) | `emit-param` only (`lib/lowering/x64/emit.chiral:14`) |
| register numbers are dense per function: `TFn` and `TIFn` carry `nregs` | `lib/lowering/tal/ssa.chiral:43`, `lib/lowering/tal/ir.chiral:54-55` | IMPLEMENTED | the counter at `lib/lowering/upper/lower.chiral:161` |

Two names collide in prose only: `cenv` in `lower.chiral` and `ssa.chiral` is
the `CEnv` record of signatures that `E340` step 3d re-types; the two constant
envs here share the stem and nothing else.

### The register maps: the measurement

A scratch probe (`prog/l67-probe.prog`, 260 lines, in this run's scratchpad
only) reads the compiler blob, runs the front half and `back-program-x` as
`compile-all` does, and replays both walks on the real env functions with a
counter beside each operation. Each line is one self-compile's inputs.

| reading | the fold's env | the emitter's env, object code | the emitter's env, whole image |
|---|---|---|---|
| functions | 2,077 TFns | 2,077 | 2,227 (adds the linked library tal) |
| instructions walked | 37,247 | 35,070 | 37,105 |
| `nregs`: total, largest | 49,003, 1,198 | 49,003, 1,198 | 51,380, 1,198 |
| deletions (pops, and the pop inside each set or put) | 37,247 | 42,264 | 44,262 |
| cells walked and copied by the deletions | 2,102,141 (mean 56.4, largest env 610) | 1,694,156 (mean 40.1, largest 497) | 1,711,401 |
| deletions that found their key | **0** | **0** | **57**, all in the library tal |
| sets or puts | 13,806 | 9,566 | 10,427 |
| lookups, cells scanned, hits | 5,782, 10,097 (mean 1.75), 153 | 977, 1,059 (mean 1.08), 520 | 1,471, 2,619, 877 |
| operations on an env over 8 entries, over 32 | 17,689, 12,427 | 17,041, 11,259 | 17,727, 11,394 |

Three facts follow from the table:

- **The cost is the deletion, and it is an allocation.** A lookup scans one or
  two cells. A deletion walks the whole env and conses a fresh copy of it,
  because the filter rebuilds every non-matching cell
  (`optimize.chiral:51`, `emit-core.chiral:25-32`). 3.81 million cells copied per
  self-compile, at 24 B a cons cell about 92 MB, an estimate from the cell
  layout, confirmed below.
- **On lowered code a deletion never finds its key.** 0 of 37,247 and 0 of
  42,264: the lowering's counter never reuses a register.
- **On the linked library tal it does, and the hit is load-bearing.** 57
  deletions find their key. A scratch compiler whose `cenv-del` keeps the fact
  on a hit (the hit arm answering `c`) emits a 2,163,071 B compiler that
  differs from HEAD's from byte 282, 2,028,297 bytes differing: a reused
  scratch register's stale constant reaches an immediate.

**The experiment.** Two scratch compilers built from HEAD's source with one
edit each, then ten interleaved rounds of base, A and B compiling the same
compiler blob (wall from the shell, peak from `contain.sh`):

- **A, delete only on a hit:** `cenv-pop` and `cenv-del` first ask the env's own
  lookup and answer the env unchanged on a miss, else run today's filter.
- **B, `term-refs` in one walk:** below.

| | peak, ten rounds | wall, median (range) | paired against base, median | output |
|---|---|---|---|---|
| base (HEAD) | 678 to 682 MB | 4,272 ms (3,225 to 4,532) | | 2,163,071 B |
| A | **591 to 595 MB** | 4,022 ms (3,135 to 4,842) | **284 ms faster**, 8 of 10 rounds | equal to HEAD's binary, every round |
| B | 679 to 683 MB | 3,860 ms (3,291 to 4,906) | 333 ms faster, 7 of 10 rounds | equal, every round |

A removes 87 to 91 MB of a self-compile's 680 MB peak, which is the copy the
table predicts. The VM's wall noise (base alone spans 1.3 s) is wider than
either wall effect, so the walls are readings and the peaks and the counts are
the measurement.

### `term-refs`: the code and the measurement

| what exists | where | rung | reached by |
|---|---|---|---|
| `term-refs nm t`: a whole-term walk answering whether global `nm` occurs in `t`, short-circuit `or` | `lib/lowering/upper/specialize-singleton.chiral:211-225` | IMPLEMENTED | `gs-refs` (`:226`) |
| `gs-refs all nm`: `term-refs` over every global body until a hit | `:226` | IMPLEMENTED | `prune-live` (`:227`) |
| `prune-live all pr`: for each name in the prune list, one `gs-refs` | `:227` | IMPLEMENTED | `sp-finish` (`:230-232`) |
| `drop-pruned`: each global checked against the kept prune list by `mem-str`, a list scan | `:228`, `mem-str` `:147` | IMPLEMENTED | `sp-finish` |
| the pass runs once per compile, in `front-load` | `lib/lowering/compile-front.chiral:529` | IMPLEMENTED | `compile-all` (`lib/lowering/compile-all.chiral:65-69`) |

On the compiler blob: 2 singleton types, a prune list of 46 names, 2,039
globals holding 77,070 term nodes, **3,323,742 nodes visited** by the 46 scans
(43 full walks of the program: 42 names are referenced nowhere and are walked
to the end, 4 are found early). `drop-pruned` then scans at most 42 names for
each of 2,039 globals, at most 85,638 compares, a bound from the measured
counts.

## 3. The delta

What `E340` excluded is real, and the reason is none the row's title assumed.
The register maps' keys are dense `I64`s, but their lookups are already cheap
(1.08 to 1.75 cells per lookup) and their size is small (mean 40 to 56, largest
610): the cost is that every defining instruction copies the whole env to
delete a key that, on lowered code, is never there. That is requirement 7's
"accumulator copied per element", twice. `E340` has no delete face
(`E340` SPEC `:48`), which is why it could not adopt them, and the sites do not
need it.

The structural facts that bound any replacement:

1. **deletion** is the commonest operation (one per defining instruction) and
   must stay exact: the library's 57 hits move emitted bytes when skipped;
2. **scope**: both walks fork the env at every case and hand each branch the
   same env, so the structure is persistent or carries an undo per scope;
3. **ordering**: none. No walk reads the env in order; one binding per key is
   kept by delete-before-put, so the list's order is not load-bearing.

`term-refs` is a different defect: 46 questions answered by 46 walks of the
whole program, where one walk answers all 46.

The residency map needs nothing: at most six entries and empty on the shipping
path (§2).

**Verdict:** a real delta, smaller than the row assumed. Two sites change
behavior-preservingly (the deletion copies only on a hit; the prune walks
once), and none moves to `E340`'s trie, so this row's build does not wait on
`E340`.

## 4. The shapes

### For the two constant envs

#### Shape R1: delete only on a hit, the list kept
- **Form:** `cenv-pop` and `cenv-del` ask `opt-cenv-get` / `cenv-get` first and
  answer the env itself on a miss; on a hit, today's filter. `cenv-set`,
  `cenv-put`, the `-all` forms, `cenv-step`'s type and every caller unchanged.
- **Costs:** about 6 lines over two files. Measured (A above): 87 to 91 MB off
  the peak, median 284 ms paired, output byte-identical. The membership scan
  stays: one walk of the env per defining instruction, 3.8 million integer
  compares per self-compile with no allocation; quadratic in one function's
  constant count, the largest measured function 610, about 186,000 compares.
- **Forbids:** nothing the tree uses. `E301`'s `place-check` keeps threading
  `cenv-step` as specced.

#### Shape R2: `E340`'s trie, `HMap I64 V` under `key-hash-i64`, a tombstone for deletion
- **Form:** each env an `HMap I64 (Maybe V)`; a deletion inserts `none` after a
  membership check; lookups flatten.
- **Costs:** waits on `E340` built and on its author order
  (`docs/arcs/lowering-and-emit-arc.md:694`). Each put path-copies one 33-word
  node per level, two to three levels at these sizes, against a pair and a cons
  today: 23,372 puts at about 0.8 KB is about 18 MB, against about 1.1 MB. Each
  lookup pays the generic trie's 229 ns (`E340` SPEC `:87`) where today's
  lookup reads one or two cells.
- **Forbids:** nothing; it loses to R1 on both measured axes at the measured
  sizes.

#### Shape R3: `E27`'s ordered map under `i64-cmp`, a tombstone for deletion
- **Form:** `Map I64 (Maybe V)`, membership first.
- **Costs:** built today. O(log n) per operation, about six comparator calls at
  the mean size, each an unknown call; a put path-copies about six 48 B nodes.
  Bounds the hostile case at O(n log n) per function where R1 is quadratic.
- **Forbids:** nothing; slower and larger than R1 on the self-compile, whose
  lookups hit in the first two cells.

#### Shape R4: an `E259` dense array of `nregs` slots, written in place with an undo per scope
- **Form:** a `Buf s (Maybe V) nregs` per function, a trail of overwritten slots
  undone when a branch returns (the LLVM `ScopedHashTable` pattern, below).
- **Costs:** O(1) per operation. Not buildable as the tree stands: `fold` is a
  pure `->` pass by statement (`optimize.chiral:5`), and a writable `Buf` exists
  only inside a seal block under `(row (st s))` whose one exit is the sealed
  buffer (`lib/memory/buf.chiral:10-13`, `:67`), so neither walk's result
  (a `Block`, an `EmitR`) can leave the block; every register index needs a
  runtime guard into `(refine I64 (>= 0) (< n))`.
- **Forbids:** the fold's purity, and a walk result beside the buffer, unless a
  new region form returns a value beside the sealed buffer. Neither is owed:
  R1 leaves 3.8 million compares, which no measurement here prices above noise.

#### Shape R5: one frozen table per function, built from single definitions
- **Form:** a pre-pass records a fact for each register defined exactly once
  (parameters and branch binds counted as definitions) by a constant; the walk
  only reads.
- **Costs:** removes deletion entirely. Changes what a read of a register not
  dominated by its definition answers, which ill-formed hand tal can do and
  the emitter does not check (the checker is off the compile path, PRB-70,
  `optimize.chiral:15-27`); drops facts the walk finds today for a reused
  scratch register, so the library's emitted bytes may move.
- **Forbids:** byte identity and the stated "soundness does NOT assume SSA"
  contract (`emit-core.chiral:22-24`). Unwanted.

### For `term-refs`

#### Shape T1: one walk, the prune names in an `E27` set
- **Form:** the prune list becomes a `Map Str Unit` under `str-cmp`; one walk of
  every global body inserts each `t-global` it meets that the set holds into a
  found set; `prune-live` keeps the names the found set lacks, in the prune
  list's own order; `drop-pruned` reads a set of the kept names. `term-refs`,
  `term-refs-l`, `term-refs-a` and `gs-refs` lose their only caller and go.
- **Costs:** about 25 lines in one file. Measured (B above): 77,070 nodes
  visited once against 3,323,742, peak unchanged, median 333 ms paired, output
  byte-identical.
- **Forbids:** nothing. Answers the same 46 questions: a name is live iff some
  body references it, which is `gs-refs`'s definition.

#### Shape T2: the same walk on `E340`'s trie
- **Costs:** waits on `E340`; at 46 keys a trie lookup (229 ns) prices above an
  `E27` lookup of about six string compares.
- **Forbids:** nothing; no gain at this size.

#### Shape T3: a reverse reference index, name to referencing globals
- **Costs:** an insert per `t-global` in the program into a map of every
  referenced name, to answer 46 questions once per compile.
- **Forbids:** nothing; builds an index nobody else reads.

#### Shape T4: one walk, the prune names kept as a list
- **Costs:** removes the 43 walks and keeps up to 46 string compares at every
  `t-global`.
- **Forbids:** nothing; strictly behind T1 for one more line.

The tree does not settle either fork: `E27`, `E259` and the list all exist, and
`E340` is specced. The row runs the pipeline.

**Prior art.** R1 is how a persistent map's deletion is specified elsewhere:
OCaml's `Map.remove`, "If `x` was not in `m`, `m` is returned unchanged (the
result of the function is then physically equal to `m`)", ensured since 4.03.
R4 is LLVM's `ScopedHashTable`, "an efficient scoped hash table, which is
useful for things like dominator-based optimizations", whose key "after Scope2
is popped" reverts to its earlier binding. Both read 2026-11-19 at
`https://ocaml.org/manual/5.2/api/Map.S.html` and
`https://llvm.org/doxygen/ScopedHashTable_8h_source.html`; **neither is pinned**,
and a query of `records/findings.md` for `physically equal`, `Map.remove`,
`ScopedHashTable` and `scoped hash` matches nothing. Owed research: both
pinned by a `research` run. No step relies on either: the call rests on §2's
measurement.

## 5. The call

- **Chosen:** **R1** at both constant envs and **T1** at `term-refs`, one
  element.
- **Reason.** The measured cost at the register maps is a copy per defining
  instruction, and R1 removes exactly that (87 to 91 MB, byte-identical) while
  keeping deletion exact, persistence free, and every interface and stated
  contract unchanged. R2 and R3 cost more on both measured axes because the
  lookups already hit in the first two cells; R4 is not buildable without a new
  region form and the fold losing its purity, for compares no reading prices;
  R5 breaks the non-SSA contract the library's 57 hits exercise. T1 answers the
  prune's 46 questions in one walk with a structure already built.
- **The blocking condition lifts.** The row reads "**Blocking condition**:
  `E340` built" (`docs/arcs/lowering-and-emit-arc.md:708`). The call uses no face
  of `E340`, so the build waits on nothing; the orchestrating session amends
  the row and [[banks/map-and-hash]]'s Shard 1 row (`:79`) and §5 row
  (`:249`), which read "blocked on `E340` built". Nothing in this run edits them.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Do the register maps move to `E340`'s trie? | RESOLVED: no, kept as lists with R1 | §2's measurement; the bank's per-site rule (`docs/banks/map-and-hash.md:39`); `:776`'s standard met by the named reason |
| 2 | An `E259` array for the dense `I64` keys, as `LE53` §6 and `E340` §5 weighed? | RESOLVED: no | R4: the seal block's one exit and the fold's stated purity (`lib/memory/buf.chiral:10-13`, `optimize.chiral:5`); the residual scan is unpriced |
| 3 | May deletion be dropped for lowered code, which never hits? | RESOLVED: no | the library's 57 hits move 2,028,297 bytes when skipped (§2); the contract at `emit-core.chiral:22-24` |
| 4 | Does `term-refs` move to `E340`? | RESOLVED: to an `E27` set | T1; at 46 keys the trie gains nothing (T2) |
| 5 | The residency map `res` | RESOLVED: none owed | at most six entries, empty on the shipping path (`emit-core.chiral:147-151`, `docs/implementation/optimizer-inventory.md:332`); `E301` rewrites residency |
| 6 | `drop-pruned`'s `mem-str` scan | RESOLVED: in this element, T1's kept set | at most 85,638 compares, the same pass, `:776`'s full scope |
| 7 | The quadratic membership scan R1 leaves, on hostile source | DEFERRED(`enforcement/N33`) | the compiler's own time carries a bound there (`docs/arcs/enforcement-arc.md:587`; [[bug-classes]] "the mediator runs over budget", `docs/definitions/bug-classes.md:415`); §5a |
| 8 | Which keyed function fills the hash seat (`records/author-calls.md:791`) | not reached | no site here hashes; the seat's type stands either way and this row reads no `KeyHash` |
| 9 | The build order of `E340` behind `X19`, `LE52`, `X22`, `X23` (`docs/arcs/lowering-and-emit-arc.md:694`) | not reached | that order binds `E340`'s build, which this element no longer waits on; promotions stay serial (one lib-touching build in flight) |
| 10 | The gate's number and mechanism | DEFERRED(the SPEC) | §6 names the rows; `E340` claims Phase 137, so the SPEC re-greps for the next free number |

## 5a. The position sweep

[[banks/attack-position]] Shard 11, a lookup keyed by input nobody trusted
(`docs/banks/attack-position.md:299-312`). The keys here are register numbers
the lowering assigns and global names from the source; a source nobody trusted
(goal enforcement condition 6, `047cde93`) controls both counts.

| class | CWE | today | held by, under R1 and T1 |
|---|---|---|---|
| a chosen input inflating one structure's cost (the shard's first row) | 407 | both envs quadratic in a function's constant facts in time **and** allocation: 3.81 million cells copied on the self-compile, the largest function 610; the prune quadratic in projections times program size (46 x 77,070) | a limit for the envs: quadratic compares, no allocation on a miss, bounded by `enforcement/N33`'s budget (row 7); construction for the prune: one walk, O(program x log prune) |
| keys sharing long hash prefixes | 407 | no hash | absent by construction: no site hashes |
| memory consumed by inserts | 400 | about 92 MB of copies per self-compile (measured as the 87 to 91 MB A removes) | construction: a miss allocates nothing; a put is one pair and one cons; the found set holds at most the prune list; the rest is the program's fuel and peak gates (Shard 8, `:148-149`) and `N33` |
| output order drawn from a structure's order | determinism D-2 | lists, read by first match | construction: neither env is iterated; `prune-live` keeps the prune list's order and reads the found set by lookup only |
| lookup time revealing a key | 208 | scan time varies with position | limit: register numbers and global names are public |
| recovering the hash to aim a collision | 407 | no hash | absent by construction |
| a node read outside the node (Shard 6) | 129, 839 | no indexed read | absent: R4, the only shape with an index, is not taken |

No class here is absent from [[bug-classes]]: the first row's compile-time
case is "the mediator runs over budget" (`docs/definitions/bug-classes.md:415`).

## 6. The mint packet

- **Elements:** one. The two constant envs and the prune are three sites in
  three files that do not constrain each other, and one roster row, one gate
  and one before-and-after reading cover them; the build lands as two passes,
  each promoted under the BUILD RULE: (1) R1 in `optimize.chiral` and
  `emit-core.chiral`; (2) T1 in `specialize-singleton.chiral`. Not `direct`:
  §4's shapes differ and the tree settled none of them.
- **Band:** `UNASSIGNED`. The arc holds no reserved block
  (`docs/arcs/lowering-and-emit-arc.md` header, "reserved element block:
  **none**").
- **Catalog row:**
  ```
  | E<NN> | **The lowering's constant envs copy only on a hit, and the singleton prune walks once**: `cenv-pop` (`lib/lowering/upper/optimize.chiral`) and `cenv-del` (`lib/lowering/mach/emit-core.chiral`) answer the env unchanged when the key is absent and filter only on a hit, so lowered code, whose deletions never hit, copies nothing while hand tal that reuses a register keeps its exact kill; the lists are kept, their lookups hitting in the first two cells (LE67 §2); `prune-live` (`lib/lowering/upper/specialize-singleton.chiral`) answers its prune names from one walk of the program into an E27 set, `drop-pruned` reads a set of the kept names, and `term-refs` with `gs-refs` retire | Not built. `lib/lowering/upper/optimize.chiral`, `lib/lowering/mach/emit-core.chiral`, `lib/lowering/upper/specialize-singleton.chiral` | OCaml `Map.remove`'s physical-equality rule (unpinned, owed research) | `lowering-and-emit/LE67`, the arc's G7 row, `docs/arcs/lowering-and-emit-arc.md:708` | SH |
  ```
- **Ledger row:**
  ```
  | E<NN> | lowering | design | The constant envs copy only on a hit, the singleton prune walks once: cenv-pop and cenv-del check membership first and filter only on a hit; prune-live from one walk into an E27 set, drop-pruned on a set, term-refs and gs-refs retired. Check: the BUILD RULE at C1 == C2 equal to the prior binary on each pass, Phase 58's ELF pins unchanged, and a native judge in a new phase: K1 the fold keeps the kill on a hand-built TFn that redefines a constant register (no folded constant past the redefinition), K2 the emitter keeps the kill on a hand-built TIFn that does the same (no immediate past the redefinition), K3 the prune agrees with a reference per-name scan carried in the judge on the compiler's own Sig, K4 a million absent-key deletions over a 64-entry env run under a heap cap below one copy per deletion; mutants M1 fold's hit arm answers the env (K1), M2 the emitter's hit arm answers the env (K2, and the self-compile's bytes, measured: 2,028,297 differ), M3 the walk skips case arms (K3), M4 the filter restored on a miss (K4); the before and after peak and wall recorded beside LE67 §2, no bar | `lowering-and-emit/LE67` | SH |
  ```
- **Size:** about 35 lines under `lib/` over three files (R1 about 6 lines over
  two; T1 about 25 added and about 20 retired in one), basis the two scratch
  edits measured in §2, which built and ran; a judge of about 150 lines (two
  hand-built fixtures, a reference prune scan, the absent-key loop) and a front
  end of about 80 on an existing gate's pattern; one `run_phase` line. No
  signature changes type, so no caller outside the three files moves.
- **Owed, not minted here:**
  - pinning OCaml's `Map.remove` and LLVM's `ScopedHashTable` by a `research`
    run (§4 *Prior art*);
  - archiving this run's probe and the two scratch edits under `records/probes/`
    (they sit in the session's scratchpad);
  - the row's blocking condition and the bank's two "blocked on `E340`" cells
    amended (§5);
  - `enforcement/N33` carries the compile-time residue (row 7); open, no new row.
- **Related:** [[arcs/lowering-and-emit-arc]], [[arcs/parts/lowering-and-emit-LE53]],
  [[banks/map-and-hash]], [[banks/attack-position]], `E340`, `E27`, `E259`,
  `E301`, `enforcement/N33`, `records/author-calls.md:776`, `:791`.
