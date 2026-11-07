---
row: memory-discipline/M5
arc: memory-discipline
title: compose and grade: per-phase and per-runtime profile composition, with an optional static size bound from `E38`, homed at `enforcement/N30`. ⚑ **2026-10-31, MD-06: per-phase selection has no published precedent.** rustc frees at exit, Zig frees per analysis unit through an allocator argument, and MLKit's configurations are whole-program (FD-145 §5 and its bearing). The rustc precedent at `.planning/MEMORY-DISCIPLINE-ARC.md:60` is refuted there. This row's design states what a per-phase profile constrains beyond a per-program one, or records its refusal
kind: law
origin: connect
req: 2
status: blocked
updated: 2026-11-07
---

# memory-discipline/M5: compose and grade

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes. ⚑ *This row
> already carries `E85`, minted with the `E81-E85` band on 2026-08-05, before
> [[decisions/decision-design-before-mint]]. `tools/pack/pack.py` noted it and
> scaffolded this file anyway; §6 rewrites `E85`'s rows where it would mint.*

## 1. The obligation

- **The row:** the `(memory …)` profile clause selects or requires something real on
  the value heap, per runtime; the design states what a per-phase profile would
  constrain beyond a per-program one, or records its refusal; and a proven space
  bound from `E38` has a named consumer.
- **Serves:** requirement 2 of [[arcs/memory-discipline-arc]], "A discipline is
  selected by profile, per phase and per runtime, and the seam is erased at compile
  time by `specialize-singletons`" (`docs/arcs/memory-discipline-arc.md:74-75`).
  The grade half serves [[bug-classes]] `:74`, unbounded allocation, whose owner cell
  reads *"`memory-discipline/M5` consumes a bound"*.
- **Goal:** [[goals/local-ai]], condition 1; [[goals/enforcement]], condition 1,
  through [[bug-classes]] `:74`.

## 2. What the tree holds

Measured 2026-11-07. Code read at `c4036cde` through `git show HEAD:`.

- **Bank:** [[banks/memory]] and [[banks/profile]]. The memory bank splits this row
  in two shards in two homes: discipline-as-profile-choice, Shard 7
  (`docs/banks/memory.md:184-194`), and space-as-a-grade, Shard 8 (`:196-208`), and
  its C4 calls folding them together *"the category error to avoid"* (`:266-269`).
  The profile bank's Shard E holds the clause (`docs/banks/profile.md:159-168`) and
  defines a profile as *"a typed conformance contract that stages a
  [[banks/runtime]] … not a knob-set that configures one"* (`:25-26`).
  [[memory-model]] commitment 3 reads *"A profile therefore picks its memory
  discipline the way it picks any module set, and conformance to a target is what
  holds it there"* (`docs/definitions/memory-model.md:62-63`).

| what exists | where | rung | reached by |
|---|---|---|---|
| the clause's parse: absent, or one symbol in `linear`, `region`, else `mf-memory-unknown` | `lib/surface/parse.chiral:1023-1041`; its comment names a home at `lib/mem-<d>.chiral` (`:1024`) that nothing checks | IMPLEMENTED | `handle-profile-body` (`:1067`), gated by Phase 4 (`tools/test/profile-target.sh:81-85`, `:145-146`) |
| the stored field `memory (Maybe Str)` on `Profile` | `lib/typing/kernel.chiral:65-66` | SEEDED: **read by nothing**. Every pattern on `mk-profile` binds it as `me` and drops it: `kernel.chiral:265`, `compile-front.chiral:431`, `totality-check.chiral:134` | nothing |
| several profiles over one source: the composite satisfies all, ports intersected | `lib/lowering/compile-front.chiral:412-438` | IMPLEMENTED | H8 at emit. A profile names no def set and no phase; it applies to the whole composite |
| the value-heap seam `Alloc`, one record of five functions | `lib/memory/alloc.chiral:18-24` (`E81`) | IMPLEMENTED | `emit-core` |
| its instance in the compiler: `alloc-growing`, wired by import | `lib/lowering/x64/emit.chiral:3-15` | IMPLEMENTED | every program this compiler emits |
| `alloc-fixed`, the non-growing instance | `lib/memory/alloc-fixed.chiral:17-23`; kept at zero importers by author decision, *"so a future metis program can take `alloc-fixed` or `alloc-growing` as it needs"* (`docs/definitions/open-edges.md:711-717`) | SEEDED | Phase 56 only, which copies it over `alloc-growing`'s path in a scratch `lib/` and builds a second compiler (`tools/test/zero-contract.sh:78-79`) |
| one fn-bearing instance per blob | `lib/lowering/upper/specialize-singleton.chiral:78-84`: two `Alloc` values in one blob are not specialized and the compile fails loudly; the `16d6d1a` relaxation that picked one was *"an order-dependent silent miscompile; reverted"* | ENFORCED by construction | the compiler's own build |
| the fixed arena's trap past `heapend` | `lib/lowering/x64/mach.chiral:457-461`, `x-alo` at `:483-491` | IMPLEMENTED | `alloc-fixed` |
| the scope reset, chosen per scope by program text | `docs/arcs/parts/memory-discipline-M2.md:239`, question 8: *"Per-scope choice is program text"*; the profile's port set admits or refuses `scope` through H8 (`docs/elements/specs/E82-alloc-region-named-scope-reset-SPEC.md:496`, row H); the compiler runs `front-load`, `front-round` and `back-program-x` each in its own scope (`:30-31`) | DESIGNED, SPEC `audited` | nothing yet |
| the effect row on a def's type: region entries built, crossing entries not | `docs/definitions/status-ledger.md:238` (`E39`, `5fb30345`); crossing entries are `enforcement/N62` (`docs/arcs/enforcement-arc.md:616`), whose named thing waits on `N56` | IMPLEMENTED for regions | Phase 58 |
| the cost grade `E38` | `docs/elements/ledger.md:115` `design`; row `enforcement/N30` `open` (`docs/arcs/enforcement-arc.md:584`), ordered behind `enforcement/N56`, the signature decision, `open` (`:610`) | DESIGNED | nothing |
| the two words' referents | `lib/memory/mem-linear.chiral` and `lib/memory/mem-region.chiral`, zero importers (`docs/definitions/status-ledger.md:241`); `M6` recommends retiring `mem-region` (`docs/arcs/parts/memory-discipline-M6.md:191`, question 2) | SEEDED | nothing |

**The probes.** Each a single compile on the committed binary, `git show
HEAD:bin/chirality-bin` (sha256 `de80e2ba…`, 1,675,640 B), source piped straight in
with no imports, under
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/m5/`.
Each source declares one porttype, one crossing `cap-use`, a target `Svc` and
`compile-main` returning 42.

| probe | profile clauses | result |
|---|---|---|
| Q1 | `(memory linear)` | exit 0; ELF 53,624 B, sha256 `cd056018e6c7b5d0…`; runs to 42 |
| Q2 | `(memory region)` | the same bytes |
| Q3 | no memory clause | the same bytes |
| Q4 | no profile at all | the same bytes |
| Q5 | two profiles, `P` with `(memory linear)` and `Q` with `(memory region)` | exit 0, the same bytes. Two contradicting disciplines compose silently |
| Q6 | `(memory bogus)` | exit 1, `load: profile P: unknown memory discipline bogus (have linear, region)` |
| Q7 | `(memory)`, and `(memory linear region)` | exit 1 each, `profile memory clause is (memory discipline)` |
| Q8 | `(memory bogus) (memory linear)` | exit 0, the same bytes: the earlier clause is never judged, as `parse.chiral:968-970` states for every clause |
| Q9 | `(memory linear) (memory bogus)` | exit 1, the bogus message |

The clause is a spelling check. It changes no byte the compiler emits, and five
probes over four spellings and a contradiction show it. This is the defect
`records/gate-audit.md` GA-03 named for `(total)` before Phase 4 made that clause
refuse something.

**Prior art.** FD-145 (`records/findings.md:4708`) §5: rustc frees at exit, Zig frees
per analysis unit through an allocator passed in the program's text, and its bearing
reads *"no pinned system composes disciplines per phase by profile; MLKit's
configurations are whole-program"*. The MLKit manual pin holds the whole-program
form: `MDKITMAN:924 "     $ mlkit -no_gc -prof life.sml"`, `MDKITMAN:926 "The option
-prof enables region profiling and the option -no gc disables ref-"`, a flag on the
compiler's invocation. FD-90 (`records/findings.md:3520`) holds the space bound's
published shape: AARA tracks the high-water mark, and Hughes and Pareto type each
region's size so an overfull region is a type error. No new query ran; the pins
above settle the fork.

## 3. The delta

Three parts, each a different kind of thing.

1. **Per phase.** Nothing is missing that a profile could carry. A profile's seat is
   the whole composite (`compile-front.chiral:412-417`). The exclusive choice, which
   `Alloc` instance emits a cell, is one per blob by `specialize-singleton.chiral:78-84`,
   and the phases share one `heapptr`, each reading what the last allocated. The
   non-exclusive mechanisms are program text (`scope`, `seal`, the buffer) or a
   transform whose output does not change (`M3`'s reuse). What a per-phase profile
   would constrain beyond a per-program one is which defs may open a scope or a
   buffer, and that constraint is a def's effect row naming the crossing, which is
   `enforcement/N62`'s. The verdict for this part is a recorded refusal.
2. **Per runtime.** The clause is parsed and read by nothing (Q1 to Q5), and the
   allocator a program gets is whichever instance the compiler's closure imported
   (`x64/emit.chiral:4`). Missing: the clause bound to the value heap's allocator, so a
   program states which one it runs on and a compiler holding the other refuses it,
   and two profiles disagreeing are refused.
3. **The bound.** A proven space grade has no consumer, and none can be built before
   the grade exists. Missing, and waiting: `N56`'s signature, then `N30`'s checker.

**Verdict:** a delta in part 2. Part 1 closes by refusal. Part 3 waits on `N56` and
`N30`.

## 4. The shapes

Part 1 has one honest form, the refusal, and §5 records it. Part 3 waits. Part 2 has
three.

### Shape A: the clause is a requirement on the compiler's allocator

- **Form:** `(memory d)` names an `Alloc` instance, `d` in a closed sum `MemDisc` of
  `growing` and `fixed`, parsed once (the tree's rule for a which-of-N reason,
  `parse.chiral:813-815`). Each instance module defines its own `MemDisc` value. At
  emit, every declared clause must equal the instance the compiler was built over,
  else refused by name: *"profile P requires memory fixed; this compiler allocates
  growing"*. Several profiles each must match, so Q5's contradiction is refused. A
  program needing `fixed` is compiled by a compiler built over `alloc-fixed`, as
  Phase 56 already builds one. Selection stays at build, the way MLKit's flag sits on
  the invocation.
- **Costs:** a closed sum in a leaf module, a field type change on `Profile`, a
  projection through `FR` beside the port manifest, one check at emit, the Phase 4
  rows rewritten, and a row under Phase 56's fixed compiler. About eight code files.
  Two compilers for two allocators.
- **Forbids:** a program compiled under an allocator it did not declare; two
  profiles naming different allocators. One compiler serving both allocators.

### Shape B: one compiler, the instance selected from the clause

- **Form:** the compiler carries both allocators and picks per program. Since
  `specialize-singleton.chiral:78-84` refuses two `Alloc` values in one blob, either
  the seam's fields take a `MemDisc` and case on it (one instance; `E81`'s
  interface-and-instances split at `alloc.chiral:1-12` folds into one module), or a
  new pass clones every `Alloc`-taking function per constant instance.
- **Costs:** a reshape of the built `E81` seam across every `alo-*` caller in
  `emit-core` and `E82`'s `renter` and `rexit`, or a monomorphization pass whose
  nearest precedent in the tree was reverted as a silent miscompile (`:83-84`). No
  program needs `fixed` today (`open-edges.md:711-717`).
- **Forbids:** what A forbids, with one compiler. Under the first variant, a third
  allocator lands as a new arm in one module, where today it is a new file.

### Shape C: retire the clause

- **Form:** delete the memory clause from the parser and `Profile`; the allocator is
  the compiler build's and nothing in source states it.
- **Costs:** the smallest change. It undoes [[memory-model]] commitment 3's
  *"a profile therefore picks its memory discipline"* (`memory-model.md:62`), and the
  author's reason for keeping `alloc-fixed` (`open-edges.md:711-717`) loses its
  selector.
- **Forbids:** a program stating its allocator. A program that needs no growth
  syscall, compiled by the canonical compiler, gets `mremap` with no refusal.

## 5. The call

- **Chosen:** Shape A, because it is the form that makes the clause bind with the
  tree as built: one instance per blob stays enforced, `E81` is untouched, the
  author's stated purpose for `alloc-fixed` gets a selector, and commitment 3 reads
  true. Shape B buys one compiler for a choice no program makes yet, at the cost of
  reshaping a built seam; it is the `revisit` when a consumer needs both allocators
  in one toolchain. Part 1 is refused, and part 3 deferred.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | What does a per-phase profile constrain beyond a per-program one | RESOLVED: refused, recorded here | A profile's seat is the composite (`compile-front.chiral:412-417`), and the four things a phase could vary each have a finer home or none. Which crossings a phase reaches, `scope` and the buffer among them: the def's effect row, `enforcement/N62`. Which allocator: one per blob (`specialize-singleton.chiral:78-84`), and two allocators over one `heapptr` would hand cells across phases, which `E82`'s copy already does at a scope. Whether reuse runs: output does not change, so it is a knob, and [[banks/profile]] `:25-26` refuses knobs. A phase's space bound: a grade on its def's type, `N30`. Precedent agrees: per scope by program text is Zig's form and `E82`'s (`M2.md:239`); per runtime by invocation is MLKit's |
| 2 | Shape A, B or C for the clause | RESOLVED: A | derived from `open-edges.md:711-717` (the author's purpose for the two allocators), `memory-model.md:62-63` and `specialize-singleton.chiral:78-84`; §4 weighs them |
| 3 | What happens to `linear` and `region` | NEEDS-AUTHOR, recommended: refused, each message naming its home | Neither word selects anything (Q1, Q2). `linear` restates the port set and an import: a program using the checked write lists the `pool-*` crossings and imports `mem-linear`. `region` would mean `E82`'s reset, which the port set already admits by listing `scope` (`E82` SPEC `:496`), or `mem-region`, which `M6` recommends retiring. Two demos and five Phase 4 rows spell `linear` or `region` today (`prog/demo/profile-tomodachi.chiral:38`, `prog/demo/profile-node-render.chiral:18`, `tools/test/profile-target.sh:81-92`, `:137-139`). The call falls in none of reconcile's author-only classes, so reconcile may settle it; it belongs in the batch beside `M6`'s question 2. A [[records/author-calls]] row is owed and this run wrote none, by instruction |
| 4 | Is a repeated clause refused (Q8) | DEFERRED(the problems lens) | last-wins is the parser's rule for every clause (`parse.chiral:968-970`), `ports` and `target` included, so it is not this row's to change. Under A a repeated `(memory …)` is judged on its last spelling only. A problems-lens row is owed |
| 5 | Requirement 2's text | DEFERRED(`memory-discipline` arc revisit) | it reads *"selected by profile, per phase and per runtime"*. Under questions 1 and 2 it reads: a profile requires the allocator, checked at emit, the compiler build selects it, and per-phase selection is refused with its reason. The arc file is not this run's to edit |
| 6 | The space bound consumed | DEFERRED(`enforcement/N56`, then `enforcement/N30`) | see below |

**What waits on `N56` and `N30`.** The consumer is nameable now and nothing under it
is buildable:

- *The consumer.* Under `(memory fixed)` the arena never grows and a bump past
  `heapend` traps (`x64/mach.chiral:457-461`). A program whose entry's space grade is
  proven at or under the arena's extent never reaches the trap, and the compiler may
  size the arena from the grade. A scope's block is the second consumer: FD-90's
  Hughes and Pareto form types a region's size and makes an overfull region a type
  error.
- *What `N56` must settle first.* Whether space counts bytes allocated or the
  high-water mark. Under `E82` they differ: peak inside a scope is inherited plus
  allocated plus survivors plus the copy's stack (`docs/elements/catalog.md:332`), so
  sequencing past a reset composes by a maximum plus survivors, not by a sum. A grade
  that only adds cannot credit a reset. FD-90 says AARA tracks the high-water mark.
  This is an input to `N56`, carried as a sentence here and not decided.
- *What `N30` must build.* The checker that refuses a term over its grade, and the
  grade on `scope`'s fixed type that the survivors and the copy's stack enter.
- *Also waiting:* question 1's per-def constraint is `N62`'s crossing entry, and
  what that entry names is `N56`'s (`enforcement-arc.md:616`).

Shape A depends on none of these and on nothing else unbuilt. It does not wait for
`E82`: `E82` adds `renter` and `rexit` to both instances, and A reads only which
instance is present.

One NEEDS-AUTHOR, question 3. `status: blocked`.

## 6. The mint packet

- **Elements:** one, `E85`, already minted, its rows rewritten to Shape A. The clause,
  its check and its gate rows constrain each other, so one element covers them. The
  bound's consumption does not constrain the clause and cannot be built before `N30`,
  so it leaves `E85`: owed as a new roster row in this arc, *"the bound consumed: a
  proven space grade sizes the fixed arena and a scope's block"*, blocked on
  `enforcement/N30`, opened by the arc revisit of question 5. This run did not open
  it, since the arc file is outside its write surface. Not `direct`: §4 leaves the
  check's placement and the `FR` projection to a SPEC.
- **Band:** `E81-E85` ([[decisions/decision-lane-split]]); `E85` is this row's.
- **Catalog row** (replacing `docs/elements/catalog.md:335`):
  `| E85 | **The profile's memory clause binds the value heap's allocator.** `(memory d)` names an `Alloc` instance, `d` in a closed sum `MemDisc` of `growing` and `fixed` parsed once; each instance module defines its own `MemDisc`; at emit every declared clause must equal the compiler's instance, else refused by name, so two profiles naming different allocators are refused. The compiler build selects the instance, one per blob as `specialize-singletons` requires. Per-phase selection is refused (`docs/arcs/parts/memory-discipline-M5.md` §5, question 1). The space bound is a separate row behind `enforcement/N30` | law | MLKit `-no_gc`, a whole-program compiler flag (`MDKITMAN:924-927`); FD-145 §5 (`IMPL`) | shape | requirement 2 of the memory-discipline arc; Q1 to Q5 measure the clause selecting nothing; `docs/definitions/open-edges.md:711-717` | SH |`
- **Ledger row** (replacing `docs/elements/ledger.md:176`):
  `| E85 | alloc-profile | design | The memory clause binds the value heap's allocator: `MemDisc`, the check at emit, two profiles disagreeing refused. Check: Phase 4 rows for `(memory growing)` admitted and `(memory fixed)` refused under the canonical compiler, a contradicting pair refused, the unknown-word and shape refusals kept, and a mutant dropping the check that reddens the refusals; a Phase 56 row under the `alloc-fixed` compiler admitting `fixed` and refusing `growing`; the self-compile `cmp`-equal to the promoted binary | | SH |`
- **Size:** about 8 code files and 60 to 90 lines: a leaf module for `MemDisc` (about 5),
  `lib/typing/kernel.chiral:65-66` (2), `lib/surface/parse.chiral:1023-1041` and the
  `MfErr` message (about 12), `alloc-growing.chiral` and `alloc-fixed.chiral` (1 each),
  `compile-front.chiral` beside `ports-manifest` at `:432-438` with the `FR` field
  (about 15), `compile-emit.chiral` beside H8 (about 15), the two demos (1 each).
  Gates: `tools/test/profile-target.sh` (five rows rewritten, about 4 added, one
  mutant) and one row in `tools/test/zero-contract.sh`, about 40 lines. Docs:
  [[banks/profile]] Shard E, [[banks/memory]] Shard 7, [[banks/runtime]] `:169-170`,
  [[memory-model]] build status, `status-ledger.md:241`. Basis: the files read at
  HEAD; the `FR` field's reach is unmeasured and the SPEC counts it.
- **Related:** [[arcs/memory-discipline-arc]], [[banks/memory]], [[banks/profile]],
  [[memory-model]], [[decisions/decision-profiles]], `memory-discipline/M1` (`E81`),
  `M2` (`E82`), `M3` (`E83`), `M6`, `enforcement/N30` (`E38`), `N56`, `N62`,
  [[records/findings]] FD-90, FD-145, [[bug-classes]] `:74`.
