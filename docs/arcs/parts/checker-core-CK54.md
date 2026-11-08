---
row: checker-core/CK54
arc: checker-core
title: the comparison and the escape check visit each pair of shared cells once, keyed by cell identity, and accept a pair of closures with one body over convertible captured entries without evaluating either
kind: law
origin: new
req: 3
status: blocked
updated: 2026-11-08
---

# checker-core/CK54: the comparison and the escape check visit each pair of shared cells once

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

Read at `HEAD` `ef5a40c9`; `lib/` and `bin/` in the working tree are `HEAD`'s (`git status` lists
neither). Every probe is one `bin/chirality check` under its automatic 1024 MB containment and a
60 s stop, sources and generators under
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/ck54/`.
Nothing was compiled to run.

**Blocked on one author call (§5, question 1):** whether the kernel may read a cell's identity
through one primitive used only as a memo key.

## 1. The obligation

- **The row:** a type comparison costs time linear in the shared graph of its two values, up to
  the map's logarithm, wherever the two values hold the same structure; and the escape check a
  branch's or a `let`'s inferred type passes costs the same. Today `conv` (`lib/typing/kernel.chiral:771-860`)
  and `subtype` (`:910-934`) walk a value graph as a tree, and `ensure-escapes` (`:1453-1459`) reads
  the graph back to a term, so a type linear in its source costs `2^N` on a path the rule accepts
  (§2, probes s, x, f, cs, es). What evaluation itself costs stays outside: §3 bounds it by
  `unknown-program/UP13`.
- **Serves:** requirement 3 of [[arcs/checker-core-arc]] (`docs/arcs/checker-core-arc.md:155`), as
  the roster cell (`:672`) and PRB-183's claim read it: the observation runs the case against
  `bin/chirality check`, and cs26 and es22 are programs the rule accepts that end at the 1024 MB cap
  instead. The arc states no requirement on what an accepted program's check costs; requirement 3
  is the nearest, and the gap is the arc owner's to word.
- **Goal:** [[goals/self-hosting]], condition 5 (the arc's own), and [[goals/enforcement]] through
  the arc's second line, as `CK51` serves them (`docs/arcs/parts/checker-core-CK51.md:35`). The
  [[arcs/unknown-program-arc]] row `UP13` (`docs/arcs/unknown-program-arc.md:164`) meters checking
  and names conversion; this row is what that meter stands behind.

## 2. What the tree holds

- **Bank:** none holds the judgment (`docs/arcs/checker-core-arc.md:68`, "No bank holds a
  refraction of the judgment itself"). The position is [[banks/attack-position]] Shard 8, swept
  2026-11-08: its checker-bomb row (`docs/banks/attack-position.md:162`) names "a type that doubles
  under normalization" and holds it by `v-fuel` and `N74`; Shard 1's growth row (`:76`) carries CWE
  407 and 1325. This row adds a memo to two walks and no concept a bank would hold, so no bank is
  built.

**The value graph.**

| what | where | reached by |
|---|---|---|
| `Value`, eleven arms; `Clos` is an environment and a `Term` | `lib/typing/kernel.chiral:25-37` | every judgment |
| a `let` evaluates its value once and pushes the cell | `:722` | `eval-term` |
| a variable reads its cell from the environment | `nth`, `:581-585` | `:716`, so `(nd a a)` holds one cell twice through `eval-args` (`:696`) |
| a closure's argument is pushed the same way | `clos-apply`, `:768-769` | `vapp` (`:761-766`), so a local function's parameter read twice shares its argument (probe f) |
| a case pushes the scrutinee's own field cells | `push-args`, `:699` | `eval-case`, `:706-712` |
| an identity test on values | none: `CK51` searched `lib/prelude`, `lib/typing` and `erase.chiral` for `ptr-eq`, `eq-ptr`, `phys-eq`, `same-ref` and `addr-of` (`docs/arcs/parts/checker-core-CK51.md:60`); the lowering's prim names hold no address of a value cell (`heapptr` and `nb-cell-i64` are the arena's own words) | |
| a pure identity peel in the lowering | `str->bytes`, `adopt-fd`, `backend-open` lower to `nb-id` | `lib/lowering/tal/erase.chiral:113-120` |
| an ordered persistent map, a total comparator supplied | `Map`, AVL, `m-lookup` and `m-insert` | `lib/prelude/map.chiral:19-21`, `:86-111`; importers `lib/prelude/set.chiral`, `lib/lowering/compile-back.chiral`, `lib/lowering/mach/asm-reloc.chiral` |

**The walks.**

| what | where | how it costs |
|---|---|---|
| `conv`: eta when either side is a lambda, else `conv-struct` | `:771-775` | a lambda pair is applied at a fresh level, so its bodies are evaluated (`:774`) |
| `conv-struct`, eleven arms; `conv-spine` over constructor and type-constructor arguments and spines | `:777-815`, `:854-860` | each argument per occurrence: a cell held twice is compared twice |
| `subtype`, the Pi arm contravariant and recursive, leaves to `conv` | `:910-934` | the same over Pi graphs |
| `and` is a prelude function, so both of its arguments are evaluated before it runs | `lib/prelude/prelude.chiral:169-170` | `E287` makes every step a `case` (`docs/elements/specs/E287-comparison-stops-at-first-failure-SPEC.md:25-27`) |
| rows: `row-veq` and `row-vle` hand `conv` to the generic algebra as a function | `:835-852` | an inclusion search, so a failed pair does not end a row comparison |
| public callers of `conv` and `subtype` | `subsume` `:1169`; `:1011`; `:1260`; `lib/module/loader.chiral:619`, `:631` | each a fresh comparison returning `Bool` |
| `ensure-escapes`: quote the branch type, test the binders, shift, evaluate again | `:1453-1459`, caller `:1492` | `quote-val` (`:865-880`) writes the graph out as a tree; `E276` adds the `let` site as a second caller and a dangling-level clause quoting above every level the value holds (`docs/elements/specs/E276-lets-inferred-type-does-not-SPEC.md:37-44`) |
| the fuel verdict | `v-fuel`, reserved: "conv is not fuel-threaded in this build" | `lib/typing/kernel-core.chiral:18-22`, `:43`; `UP13` wires it (`docs/arcs/unknown-program-arc.md:164`) |

**Measured, at `HEAD`.** Each pair is an extern of a type and a `def` checked at a second writing
of it (§7 lists the sources).

| route | shape | at `N` | means |
|---|---|---|---|
| s (`CK51`) | `(T aN)`, `aN` from `(nd a a)` under `N` lets, written twice | 0.47 s, 0.74, 2.56 at 20, 22, 24; 40 stopped after 428 s of CPU (`docs/arcs/parts/checker-core-CK51.md:316-317`) | the comparison, in time |
| x | s with one unused `let` on the second writing, so the two terms differ | 0.86 s, 2.12, 8.01 at 22, 24, 26; 13 to 17 MB | a check on the terms alone misses it |
| f | `(f (f … (lf)))` under one `let` of `(lam (y) (nd y y))`, no `let` per level | 0.85 s, 2.09, 6.64 at 22, 24, 26 | sharing through a closure's argument |
| cs | `CK51`'s c type, nested local closures, written twice | peak 71, 216, 794 MB at 20, 22, 24; **26 killed at 1024 MB in 2.3 s** | the lambda arm evaluates `2^N` applications |
| es | a case inferred under a `let`, each arm the extern of s's type | peak 40, 402 MB at 16, 20; **22 killed at 1024 MB in 2.0 s** | `ensure-escapes`' quote, on an accepted program |

Every one of the five is accepted at small `N` and none refuses. Forming each type alone is `OK`
at 13 to 15 MB (fe20, and `CK51`'s d0e and ce20).

**Prior art.** `records/findings.md` FD-177, pinned 2026-11-08. All three kernels read the host's
pointer identity first: Lean 4's `is_eqp`, Rocq's `==` (`ROCQCONSTR:969`), Agda's
`unsafeComparePointers` (`AGDASYNEQ:157`). Lean 4 alone memoizes across distinct cells: a pointer-pair
cache over shared nodes in structural equality, and pair sets of completed successes
(`LEANTC:1259`) and of failures where a failure does not end the comparison (`LEANTC:1012`,
`:1017`), with union-find refused because `is_def_eq` is incomplete and so not transitive
(`LEANTCH:36-39`). Rocq accepts two closures holding the same term under the same substitution
without reducing either (`ROCQCONV:311`). Agda fuels its syntactic check on failure
(`AGDASYNEQ:49`). Lean 4's budgeted equality records what a budget over a sharing-aware walk
costs: "pointer sharing can determine whether a comparison finishes within the budget.
Exhaustion must be handled as an inconclusive result." (`LEANEQFN:127-128`). Condoluci, Accattoli
and Sacerdoti Coen give the first linear-time algorithm for equality on λ-terms with sharing, as
bisimulation of DAGs (`SHAREQLIN:16`). Owed: that paper's algorithm read past its abstract; FD-177
names what else it did not settle.

**The ledger.** `docs/definitions/status-ledger.md:216` records the kernel as the trusted judgment
and says nothing of what a comparison costs. No rung moves.

## 3. The delta

Built: nothing recognizes a cell met twice. `conv`, `subtype` and `ensure-escapes` each walk the
graph as the tree it unfolds to, and no identity test exists to do otherwise (§2).

**The delta is four pieces, one mechanism.**

1. **A cell key.** One primitive answering an `I64` for a cell, such that two live cells with one
   key are one cell. It lowers to `nb-id`, the value's own word (§2, the identity peel).
2. **A memo of completed successes per top-level comparison.** `conv` and `subtype` keep their
   signatures and start an empty map; their bodies thread it, keyed by the relation and the two
   cells' keys. A pair already proven answers `true` without a walk. Atomic arms (`v-type`,
   `v-primty`, the two literals, a neutral with an empty spine) are compared directly and never
   enter the map. A failure goes unrecorded: after `E287` a failure ends the conjunctive walk,
   and the one disjunctive site, a row's inclusion search, calls the public `conv` per entry pair
   with a fresh map, which is FD-177 §2's placement of Lean 4's failure cache.
3. **A closure fast path.** Before applying two closures at a fresh level (`:774`, `subtype`'s Pi
   codomains, a Pi's row closures), compare their bodies as terms, memoized by the terms' keys,
   and the captured entries each body references, through the memoized `conv`. Equal bodies over
   convertible referenced entries answer `true`, by congruence of evaluation; anything else falls
   through to the application, which is today's path. Rocq's `compare_under` is the precedent.
4. **The escape check on the graph.** `ensure-escapes` walks the value once per cell, memoized by
   key, returning which free levels it holds against the outer and inner context lengths; a
   closure is applied at a fresh level above every level its environment holds, as `E276`'s quote
   starts above every level held. Both of `E276`'s refusals keep their arms. A type that passes is
   returned as it is: levels are absolute, so a value naming only outer levels is already the
   outer context's value, and no shift or second evaluation is owed. That rests on the walk
   seeing every reference the read-back would, which holds once `E278`'s case neutral carries its
   arms (`docs/elements/specs/E278-stuck-case-own-neutral-unresolved-SPEC.md:43-45`).

**What it bounds, and what stays outside.**

- Within one top-level comparison each pair of composite cells is walked at most once. Its work
  is the number `P` of distinct pairs reached times the map's `log P`, plus each closure pair's
  body comparison. Where the two sides hold the same structure (s, x, f, cs written twice) `P` is
  the size of the shared graph; for two unrelated DAGs `P` is at most the product of their sizes,
  polynomial. Union-find would make the structural part linear (`SHAREQLIN:16`); Lean 4's reason
  for refusing it (`LEANTCH:36-39`) is open here too, since nothing proves `conv` transitive,
  so the product bound is a named limit.
- **Evaluation stays unbounded.** When the fast path fails, a closure pair is applied and
  evaluated, and normalization of a typed term costs without an elementary bound; `infer`
  evaluates as well. That is `UP13`'s, whose fuel answers `v-fuel`. FD-177 §1 fixes the verdict
  it must give: exhaustion is inconclusive, a third answer, and never `type mismatch`, since under
  this row whether a comparison fits a budget depends on sharing.
- A row's entries are compared with a fresh map per pair, so a row of `e` entries over graphs of
  size `g` costs `e² g`. A named limit.
- Recursion depth follows the value's depth, which no step of this row changes; a value of depth
  `D` took at least `D` evaluation steps to build, so `UP13` bounds it.
- No verdict moves on a program the check finishes today: the memo returns only answers already
  computed on the same cells, the fast path answers `true` only where application would, and the
  escape walk refuses exactly where the quote would. The programs that move are the ones the cap
  or the clock killed.

**Verdict:** a real delta.

## 4. The shapes

### Shape A: fuel alone (`UP13`)
- **Form:** conversion and the escape quote spend fuel and answer `v-fuel` on exhaustion.
- **Costs:** nothing in `conv`; `UP13`'s threading.
- **Forbids:** an unbounded check. It refuses cs26 and es22, programs the rule accepts, and s at
  any depth the fuel does not reach. The author's ruling puts fuel behind the honest case
  (`records/author-calls.md:758`), and FD-177 §1 shows a budget over a tree walk making the verdict
  depend on how the source was written.

### Shape B: a syntactic check before evaluation, no identity
- **Form:** Agda's check (`AGDASYNEQ:15`) and Rocq's closure test (`ROCQCONV:311`) over terms: two
  types written alike compare as terms, linear in the source, and a closure pair with equal
  bodies compares captured entries.
- **Costs:** one term equality over seventeen `Term` arms; no primitive.
- **Forbids:** s, f and cs, each written twice. **It misses x** (8.01 s at 26): one unused `let`
  makes the terms differ while the values agree, and the fallback is the tree walk. Captured
  entries are values, so the closure test meets route s again inside them.

### Shape C: memo keyed by cell identity, with B's closure test (the delta of §3)
- **Form:** §3's four pieces. One primitive, `cell-key`, bound by the kernel alone.
- **Costs:** the conv family threads a map (`conv`, `conv-struct`, `conv-neut`, `conv-spine`,
  `subtype`), over `E287`'s text; a term equality and a referenced-index walk for the fast path
  (`ub-at`, `:1389`, is the shape of the second); `ensure-escapes`' body replaced by the walk; one
  `extern` and one row of `prim2lib-table`. Per composite pair one `log P` map step, on every
  comparison.
- **Forbids:** a comparison or escape check re-walking a cell pair, on every route of §2's table.
  It admits a primitive that reads identity, which a program could use to observe allocation; the
  kernel's use is answer-invariant (§3), and the binding's scope is §5's question.

### Shape D: C's walks over stamps the evaluator threads
- **Form:** every composite value carries a stamp from a counter (or an interning table, Rocq's
  hash-consing, `ROCQCONSTR:1036`) threaded through evaluation; the memo keys on stamps. Pure, and
  no primitive.
- **Costs:** `eval-term` and `clos-apply` return the counter beside the value, at 29 and 17 call
  sites in `kernel.chiral` (counted 2026-11-08), and `infer`, `check` and the conv family thread
  it, so the lines of every pending kernel element (`E276` to `E292`) move; an interning table
  costs a map step per value built on every compile.
- **Forbids:** what C forbids, with no identity read. A stamp at `let` alone misses f, whose
  sharing enters through `clos-apply`.

## 5. The call

- **Chosen:** Shape C, blocked on question 1. A is the fallback the ruling orders after the honest
  case. B misses x. D buys purity at the cost of threading state through every evaluation site and
  every pending kernel element, where C reads the same identity each surveyed kernel reads
  (FD-177) and changes no verdict. The memo, the fast path and the escape walk follow from the
  measured routes; only the primitive is a fork the tree does not settle.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | may the kernel read a cell's identity through one primitive, `cell-key`, used only as a memo key | **NEEDS-AUTHOR** | below |
| 2 | the memo's lifetime | RESOLVED: one map per top-level `conv` or `subtype` call | the level argument stays local: a cell reached from the call's arguments holds only levels below the call's level, and a pair's answer is the same at every level above its free levels; a longer-lived map would also hold cells from closed scopes |
| 3 | successes, failures, or both | RESOLVED: successes | FD-177 §2: Lean 4 records failures only where a failure does not end the comparison; after `E287` that is the row search alone, which starts fresh per entry pair |
| 4 | union-find over proven pairs | RESOLVED: no; pair memo | `LEANTCH:36-39`; `conv`'s transitivity is unproven; the product bound is a named limit (§3) |
| 5 | the map | RESOLVED: `lib/prelude/map.chiral`, keyed by relation and the two keys, lexicographic | the tree's ordered map (§2); no hash table exists, so the logarithm is a named limit |
| 6 | which captured entries the fast path compares | RESOLVED: those the body references | comparing every entry would send a pair with a differing dead entry to evaluation; gate row R3 |
| 7 | what `ensure-escapes` returns | RESOLVED: the type itself | levels are absolute (§3, piece 4); builds after `E278`, whose case neutral carries its arms |
| 8 | evaluation's own cost | DEFERRED(`unknown-program/UP13`) | `docs/arcs/unknown-program-arc.md:164`; exhaustion answers `v-fuel`, an inconclusive verdict apart from a mismatch (`LEANEQFN:127-128`) |
| 9 | rows' fresh map per entry pair | RESOLVED: a named limit, `e² g` | the row algebra takes `conv` as a `Bool` function (`:835-852`); threading the map through `lib/typing/effect-row.chiral` is outside this row |
| 10 | the order against the kernel elements in flight | RESOLVED: after `E287`, and after `E276` and `E278` | §6, *Composition* |

**Question 1, plainly.** Linear comparison of shared values needs to recognize a cell met twice.
The tree has no way to, and in a pure language there are two: read the cell's identity from the
runtime, or have the evaluator number every value it builds. (a) Admit `cell-key`, an `extern`
of type `(-> (0 A (type 0)) A I64)` lowering to `nb-id`, bound by the kernel alone and used only
as a map key, as Lean 4, Rocq and Agda read their host's pointers (FD-177). Its contract, two live
cells with one key are one cell, is the allocator property every immutable value already rests
on; a future static free (`checker-core/CK45`) keeps it if the map holds the cells it keys, which
§6's packet writes. (b) Shape D: no primitive; every value carries a stamp the evaluator threads,
at 46 evaluation call sites and through every pending kernel element. (c) Neither: fuel alone,
which refuses cs26 and es22, programs the rule accepts. The design recommends (a), with the
binding confined to `lib/typing/kernel.chiral`.

### 5a. The position sweep

The comparison and the escape check read types built from source nobody trusted, so the row sits
in Shard 8 (`docs/banks/attack-position.md:142-176`) and draws Shard 1's growth class. CWE lines are
`CVCWECSV`'s.

| class | CWE | today, at `file:line` | held by, in this shape |
|---|---|---|---|
| a checker bomb: a type that doubles under comparison (Shard 8, `:162`) | 407 (`:352`), 1176 (`:804`) | s40 428 s, x26 8.0 s, f26 6.6 s (§2) | construction: each composite cell pair walked once per comparison; gate rows S, X, F and mutant MC1 |
| a checker bomb through the escape check (Shard 8, `:162`) | 400 (`:345`), 770 (`:622`), 1325 (`:907`) | es22 killed at the cap (§2) | construction: the escape walk memoized and nothing read back; rows ES, EL, mutant MC6 |
| a checker bomb through closures compared (Shard 8, `:162`) | 400 (`:345`) | cs26 killed at the cap (§2) | construction where the bodies agree (row CS, mutant MC5); `UP13`'s fuel where they differ, a named limit |
| cost that grows faster than its input, polynomially (Shard 8, `:149`) | 407 (`:352`) | the product bound and the rows' `e² g` (§3) | limit, named with its reason; `UP13`'s fuel above it |
| a run that never halts or exhausts the host (Shard 8, `:148`) | 674 (`:575`), 400 (`:345`) | evaluation is unmetered (`lib/typing/kernel-core.chiral:18-22`); recursion follows value depth | `UP13`, exhaustion an inconclusive verdict; `tools/contain/contain.sh` around every check |
| a construct that triggers a soundness hole (Shard 8, `:161`): a memo answering `true` for a pair it never proved | none in the view for a cache; 697 (`:595`, incorrect comparison) is the nearest | none: no memo exists | construction: the key is both cells' keys and the relation, an entry is written only after a walk returns `true`; gate rows R4, R6 and mutants MC2, MC8; the fast path answers `true` only by congruence, row R2 and mutant MC4 |
| a different answer on a second run or another host (Shard 8, `:157`) | 1176 (`:804`) is cost only; the answer class has no CWE in the view | addresses differ per run | construction: the map is never iterated, so a key's value orders only lookups; gate row I runs every row under a reversed comparator and must stay green |

No class the sweep finds is missing from [[bug-classes]] beyond the two `CK51` already sent to the
register (unbounded growth on the checker's own inputs; control sequences to a terminal).

## 6. The mint packet

- **Elements:** one. The key, the memo, the closure test and the escape walk constrain each other:
  the escape walk and the comparison share the primitive and the map, and the closure test calls
  the memoized `conv`.
- **Not `direct`:** the primitive's binding, the memo's threading over `E287`'s text and a new
  gate are choices the SPEC makes. `design-to-spec` follows the mint.
- **Band:** `UNASSIGNED`. The checker-core arc reserves no block (`docs/arcs/checker-core-arc.md:25`).
- **Catalog row:**
  `| E<NN> | **The comparison and the escape check visit each pair of shared cells once**: a primitive cell-key (extern, (-> (0 A (type 0)) A I64), lowered to nb-id, bound by lib/typing/kernel.chiral alone); conv and subtype keep their signatures and thread a map of completed successes keyed by relation and both cells' keys over lib/prelude/map.chiral, one map per top-level call, atomic arms outside it; a closure pair with equal bodies over convertible referenced captured entries answers true without application; ensure-escapes walks the value once per cell against E276's two refusals and returns the type unshifted. The map holds the cells it keys. Evaluation's cost stays UP13's | law | how a kernel compares terms with sharing: Lean 4's pointer-pair cache and success and failure pair caches, Rocq's physical equality and closure fast test, Agda's pointer short cut and fuel (FD-177); linear sharing equality, Condoluci, Accattoli, Sacerdoti Coen (SHAREQLIN) | PAPER | PRB-183: conv, subtype and ensure-escapes walk the value graph as a tree; s40 428 s, x26 8.0 s, f26 6.6 s, cs26 and es22 killed at 1024 MB, each on a program the rule accepts | SH |`
- **Ledger row:**
  `| E<NN> | kernel | design | Shared cells compared once: cell-key (extern + prim2lib-table row to nb-id); conv family and subtype thread a success map (lib/typing/kernel.chiral:771-934 at HEAD, after E287); closure fast path; ensure-escapes (:1453-1459, after E276) a memoized walk returning the type | checker-core/CK54 | SH |`
- **Size:** 3 source files beside the gate. `lib/typing/kernel.chiral`: the conv family and
  `subtype` threaded (about 100 lines touched, growing by 50 to 70), the memo's comparator and two
  wrappers (about 20), the term equality over seventeen arms and the referenced-index walk (about
  60 to 80), the escape walk replacing seven lines (about 50 to 70), an import of
  `prelude/map`: about 180 to 240 lines added. One `extern` line and one `prim2lib-table` row
  (`lib/lowering/tal/erase.chiral:113-120`). Basis: the walks' arm counts in §2 and `ub-at`'s
  length as the shape of the index walk.
- **The gate:** a phase of typed-source rows compiled by the compiler under test at a 2 s deadline
  each, on `E289`'s Phase 88 form (`docs/elements/specs/E289-refusal-reads-back-what-built-SPEC.md:355-379`):

  | row | what | before | after |
  |---|---|---|---|
  | S | s at 40 | stopped past 428 s | `OK` |
  | X | x at 40 | past the deadline (x26 8.0 s) | `OK` |
  | F | f at 40 | past the deadline (f26 6.6 s) | `OK` |
  | CS | cs at 40 | killed at the cap | `OK` |
  | ES | es at 40 | killed at the cap | `OK` |
  | EL | es's type at a `let` site, at 40 (after `E276`) | killed at the cap | `OK` |
  | S2, X2, CS2, ES2 | each at 2 | `OK` | `OK` |
  | R1 | s at 40 against a second writing whose leaf is `(nd (lf) (lf))` (after `E292`) | killed in the refusal's quote (r22, §7) | `load: type mismatch` |
  | R2 | two closures with one body whose one referenced captured entry differs | `load: type mismatch` | `load: type mismatch` |
  | R3 | cs at 40 written twice with a captured entry the body never reads differing | killed at the cap | `OK` |
  | R4 | `(D a a)` wanted, `(D a′ b′)` got, `a′` agreeing with `a` and `b′` not | `load: type mismatch` | `load: type mismatch` |
  | R6 | a pair related by `subtype` and not by `conv`, asked both ways in one comparison | `load: type mismatch` | `load: type mismatch` |
  | E1 | a branch type naming a branch binder through a closure's captured entry (C26's form, `prog/gate-effect-row.chiral:262`) | refused, `case branch type mentions branch binders` | the same |
  | E2 | `E276`'s dangling form | refused under `jg-esc-dangling` | the same |
  | E3 | a branch type holding a closure that captures a branch binder its body never reads, then compared under a new binder at that level | `OK` | `OK` |
  | I | every row above under the map's comparator reversed | | each row's verdict unchanged |

  **The mutant that must redden:** **MC1**, the memo never consulted: S, X, F past the deadline.
  **MC2**, the key built from the wanted side alone: R4 `OK`. **MC4**, the fast path answering
  `true` on equal bodies alone: R2 `OK`. **MC5**, the fast path comparing every captured entry:
  R3 killed. **MC6**, the escape walk unmemoized: ES and EL killed. **MC7**, the escape walk not
  entering closures: E1 `OK`. **MC8**, the key without the relation: R6 `OK`. Red sets are
  reasoned from the rows; the SPEC pins them by the first green run. About 150 to 200 lines of
  generator and judge.
- **Composition, in the build order on `kernel.chiral`.**

  | element | touches what this row reads or edits | this row re-takes |
  |---|---|---|
  | `E276` (building) | `ensure-escapes`: a refusal parameter, the `let` site, the dangling clause quoting above every level held | **required first**: the walk keeps both refusals and the parameter and replaces the quote |
  | `E277` | `infer-app2`, a `Judg` arm | the line shift |
  | `E278` with `E279` | `n-kcase` and `n-unresolved`; `head-eq` takes the level | **required first**: the conv family's neutral arms threaded; the escape walk enters `n-kcase`'s arms |
  | `E286`, `E291` | `check-against`, `con-with-targs` | the line shift |
  | `E289`, `E292` | `subsume`'s refusal read-back and its budget | nothing: the refusal stays theirs; `cell-key` is a revisit trigger for `CK51`'s Shape C, sharing kept in the printed term (`docs/arcs/parts/checker-core-CK51.md:184-190`) |
  | `E290` | `solve-slots` | nothing |
  | `E287` | every step of `conv-struct`, `conv-neut`, `vent-eq`, `conv-spine` and `subtype` becomes a `case` | **required first**: the map threads through `E287`'s text; Phase 58's ME and MH needles on those lines (`tools/test/effect-row.sh:143`, `:148`) re-taken, red sets kept |

  The build edits neither `diag.chiral` nor `pretty.chiral`.
- **Roster cell,** for the arc's owner: the scaffolder moved `docs/arcs/checker-core-arc.md:672`
  from `open` to `designed`. Its text names the comparison; the mint's catalog row adds the escape
  check, which PRB-183's owner line gives this row.
- **Related:** `UP13`, `E287` (`checker-core/CK44`), `E276` (`CK40`), `E278` (`CK42`), `E292`
  (`CK51`), `CK45`, [[banks/attack-position]], `records/findings.md` FD-177,
  `records/lenses/problems.md` PRB-183.

## 7. Probes

At `HEAD` `ef5a40c9`, `bin/chirality-bin` as tracked. Each is one `bin/chirality check`, contained
at 1024 MB, stopped at 60 s; peaks are `contain.sh`'s. Sources in `ck54/p/`, generators `gen.py`,
`genc.py`, `gene.py`, `genr.py` beside them.

| # | source, abridged | verdict | means |
|---|---|---|---|
| x2 to x26 | `(extern e (T <s's lets>))`, `(def h (T (let (junk 0) <s's lets>)) e)` | `OK`; 0.55 s at 2; 0.58, 0.86, 2.12, 8.01 s at 20 to 26; 13 to 17 MB | the terms differ and the values agree; time quadruples per two levels |
| f2 to f26 | `(T (let (f (the (-> Tr Tr) (lam (y) (nd y y)))) (f (f … (lf)))))` written twice | `OK`; 0.47, 0.85, 2.09, 6.64 s at 20 to 26; 13 to 17 MB | sharing through `clos-apply` |
| fe20 | f20's extern beside `(def h I64 0)` | `OK`, 13 MB | forming it is linear |
| cs2 to cs26 | `CK51`'s c type, `(Tag (let (d1 …) … (lam (z) (dN z))))`, written twice | `OK` to 24, peak 13, 26, 35, 71, 216, 794 MB at 2 to 24; **26 killed, 1024 MB, 2.3 s** | the lambda arm evaluates `2^N` applications |
| es2 to es24 | `(def g (-> Tr I64) (lam (t) (let (y (case t ((lf) e) ((nd l r) e))) 0)))`, `e : (T aN)` | `OK` to 20, peak 17, 40, 402 MB at 2, 16, 20; **22 and 24 killed, 1024 MB** | `ensure-escapes`' quote on an accepted program |
| r2 to r26 | s's type against a writing whose `a0` is `(nd (lf) (lf))` | r2 `load: type mismatch`; **r22, r24, r26 killed, 1024 MB** | the refusal's quote, `CK51`'s route d, which `E292` bounds; R1 needs both rows |

**Next:** the author call of §5, question 1; then `pipeline-audit` at DESIGN level on this file,
then `python3 tools/pack/pack.py checker-core/CK54 --mint`.
