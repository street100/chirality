---
row: memory-discipline/M2
arc: memory-discipline
title: alloc-region, a named scope reset at its boundary
kind: law
origin: new
req: 1
status: draft
updated: 2026-11-07
---

# memory-discipline/M2: alloc-region, a named scope reset at its boundary

> One roster row worked up, produced by the `element-design` run. The row holds `E82`
> from before the current pipeline, so §6 amends two minted rows and mints nothing.

## 1. The obligation

- **The row:** a block the program names gives back, at its exit, everything it allocated
  except what its result type carries out. A program that would keep a pointer into the
  reclaimed span does not compile.
- **Serves:** requirement 1 of [[arcs/memory-discipline-arc]], "Peak is bounded at a scope
  the program names: what a reset keeps plus what is allocated after it", observed as
  `prog/prose-lint.prog` run to completion over the default scope with peak RSS below this
  box's memory (`docs/arcs/memory-discipline-arc.md:72-73`).
- **Goal:** [[goals/local-ai]], condition 1. `docs/goals/local-ai.md:55-56` names the
  allocation that run has to survive.

## 2. What the tree holds

Measured 2026-10-31 on a scratch copy of `bin/`, `lib/` and `prog/`, whose self-compile
`cmp`s identical to `bin/chirality-bin`, sha256 `6bdc4d38…`.

- **Bank:** [[banks/memory]]. Shard 1 (`docs/banks/memory.md:87`) is the arena and its
  cursor, and shard 6 (`:173`) the cells on it. Shard 5 (`:152`) is `mem-region`, a cursor
  over a byte `Pool`, which holds no value cell, so it cannot reclaim anything here and
  stays `M6`'s. Shard 7 (`:184`) is the profile clause. No shard reclaims a value cell.

| what exists | where | rung | reached by |
|---|---|---|---|
| the cursor, read out | `nb-heap-allocated` at `lib/lowering/x64/mach.chiral:573` | IMPLEMENTED | the `heap-allocated` crossing, `lib/ports/process.port:36` |
| the `Alloc` record, with `renter`, `rexit`, `adrop` | `lib/memory/alloc.chiral:18-24` | SEEDED | a grep of `lib/` and `prog/` finds the three accessors at `:30-35` and no caller |
| one fn-bearing instance per blob | `lib/lowering/upper/specialize-singleton.chiral:78-84` | ENFORCED | every compile, and `lib/lowering/x64/emit.chiral:9-15` hard-codes `alloc-growing` |
| both instances' hooks, all nil | `lib/memory/alloc-growing.chiral:18-24`, `lib/memory/alloc-fixed.chiral:17-23` | SEEDED | nothing |
| the pass seat before closure conversion | `lib/lowering/compile-front.chiral:517`, `front-load`'s last line (⚑ *read `:494` before `E256` moved it, §9*), with the first-order test `data-has-fn` at `specialize-singleton.chiral:54` | ENFORCED | every compile. `E258`'s `seal-erase` is specced for the same seat (`docs/elements/specs/E258-sandboxed-seal-SPEC.md:146-147`), and `E259` adds three arms to its walk (`docs/elements/specs/E259-region-indexed-buffer-SPEC.md:219-221`) |
| the zero contract | stated at `lib/lowering/x64/mach.chiral:649-655`, gated as phase 56 at `tools/test/run-tests.sh:402` | ENFORCED | `prog/zero-subject.chiral`, `tools/test/zero-contract.sh` |
| a profile refusing a crossing the program calls | `xw-instr` at `lib/lowering/compile-emit.chiral:232`, rule H8 at `:201-202` | ENFORCED | any `(profile …)` source |

### The row's numbers, re-run

| claim | read | result |
|---|---|---|
| self-compile peak (MD-06) | `os.wait4` over the promoted compiler, twice | 439,900 KiB, `cmp` identical. Holds |
| `docs/elements/catalog.md` alone peaks at 661 MB | one process per path, largest child | 645,928 KiB. Holds |
| the default scope projects 14.4 GB | the total, read with `heap-allocated` per path | **15,015 MB allocated**, over 880 paths and 18,469,766 B. The projection runs 4% low |
| the box | `MemTotal` | 8,153,320 kB |
| the pre-pipeline sketch's gate, "low-GB", its lines listed at `records/memory-discipline.md:69` | P5 below | 224 MB. Stale, with the 12 GB it rests on |
| the sketch's `E82` reusing `E22` and `E41` for a typed tier, also at `docs/elements/catalog.md:323-327` | §5 question 4 | Not taken |
| the sketch's cross-discipline differential | §5 question 8 | Its output half stands. Its "bounded by live-set" half fell at MD-06 |

### What a reset reaches: probes

The stand-in: two stubs beside `nb-heap-allocated`, `mark` returning `heapptr`, and `reset`
zeroing `[mark, heapptr)` with `rep stosq` and storing `mark`. Two crossings name them, and
a scratch compiler built from that source compiles each subject.

| # | subject | no scope | with the scope |
|---|---|---|---|
| P1 | `prog/prose-lint.prog`, default scope, a reset around each `do-path` (`prog/prose-lint.prog:228`, `:238`) | unrun, 15,015 MB | **662,052 KiB, 678 MB, exit 0.** 26.9 to 37.7 s under a running gate. 1,635 rows and `TOTAL 24757`, `cmp` identical to 880 separate processes |
| P2 | P1 with a further reset per check, around `count-pat` | | 561,572 KiB, rows identical |
| P3 | what P1's peak is made of | | 16,588,136 B inherited (the path list) plus 655,323,696 B for the largest path |
| P4 | `neuron-loop`'s `rmw`, 4,000,000 ticks, block returning `(Pool n)` | 224,000,000 B, 218,880 KiB | **0 B, about 8,000 KiB.** Same final pool sum, 458,752. Wall 0.52 to 0.70 s against 0.56 to 0.60 s (⚑ *ran on the raw pair. Under the fence the block is at `(Pool n)`, the copy arm, and the pool made before the mark is an older cell the window leaves, so the tick still keeps 0 B; the arm's extra calls per tick are unmeasured, §10.4, 2026-11-07*) |
| P5 | self-compile, a scope around `compile-front` and one around `back-program`, surviving through the copy below | 446,944 KiB on the same source | **219,176 KiB, 224 MB.** Stage 2 `cmp`s equal to stage 3 and to the no-scope compiler's output; `paren-audit`'s ELF equal. Wall 1.18 s against 1.16 s. 16,384 B more compiler |

P4 needs a remark. The subject at `tools/bench/neuron-loop.sh:54-64` threads `acc` through
the loop, and a block returning both the pool and a word needs a cell. That cell is 24 B per
tick, so it stays and the heap grows. P4 moves the sink to one sum over the pool after the
loop, which is the `docs/benchmarks/neuron-loop-allocation.md:209` row with its bound met and
its subject changed.

### The survivors, measured

A walker typed by the blob's own `(data …)` forms, reading `/proc/PID/mem` while the
compiler blocks at each join of `lib/lowering/compile-all.chiral:20-34` at `6bdc4d38` (⚑ *since `E256` the joins are `front-load`, `front-round` and `back-program-x`, `:68`, `:36`, `:39`, §9*). A tag out of range
would raise, and none did.

| join | allocated by the phase | reachable, unique | unfolded | cells | function fields | literals |
|---|---|---|---|---|---|---|
| `compile-front`, self-compile | 110,500,544 B | **3,289,872 B, 3.0%** | 3,486,464 B | 167,944 | 0 | 136 |
| `back-program`, self-compile | 134,208,736 B | **3,310,976 B, 2.5%** | 3,313,376 B | 149,639 | 0 | 1,034 |
| `compile-front`, `paren-audit` | 111,819,664 B | 3,320,576 B | 3,517,472 B | 169,523 | 0 | 143 |
| `back-program`, `paren-audit` | 134,541,848 B | 3,342,048 B | 3,344,448 B | 151,018 | 0 | 1,049 |

The two-reset heap is therefore 155.2 MB plus 3.3 MB (⚑ *plus 6.6 MB, since the first join's survivors stay below the second mark, and the unattributed part is then about 12 MB, §9*). P5's 224 MB adds the stack and the
image, about 51 MB in the promoted run (`450 MB` against `399.6 MB`), and about 15 MB this run
did not attribute. No discipline in this arc touches the stack.

**The copy that ran in P5.** Generated by a script from the same forms: 31 ground types,
65 lines of surface `case` rebuilding every constructor, run twice. It held no window test
and no forward (§4 Shape B adds both), so P5 exercises the double copy and the reset, and
the window and forward are unrun here. §7 runs them.

### What can hold a pointer into a reset span

| route | reads | closes how |
|---|---|---|
| the result | | the type, §4 |
| a register or frame of a caller | a caller is older and holds only what it held before the call | nothing to close, while cells are immutable |
| an older cell | `x-alo-fields` writes a value cell once, at allocation (`lib/lowering/x64/mach.chiral:497`, `:524`). `bput-u8` returns a fresh cell (`lib/lowering/tal/bytes.chiral:610`). A grep of `(extern` for `put`, `bptr`, `cell`, `ptr`, `poke`, `peek` finds `put` and `be-peek` alone | absent today |
| a pool | `pool-write` copies bytes into a `memfd` mapping (`lib/lowering/tal/sys.chiral`, `nb-pool-create`), outside the arena | no pointer crosses (⚑ *the bytes are outside and the handle is not: a `(Pool n)` points at a byte cell `[16 \| base \| size]` on the arena (`lib/lowering/tal/sys.chiral:1071-1072`, `:1123-1124`), so a pool made in a scope leaves by the copy arm, §10.1, 2026-11-07*) |
| a top-level value | `(def pat Str (str-cat …))` allocates 16 B at each of two references, so a global holds no cell | absent, measured |
| **`M8`'s boxed write** | `docs/arcs/parts/memory-discipline-M8.md:202`, question 8, is the first older-to-younger edge the tree would hold | §5 question 3 |

### Zero, and the failure this row exists to refuse

| probe | no zeroing | `rep stosq` at reset | `madvise(MADV_DONTNEED)` at reset |
|---|---|---|---|
| dirty 64 B of `0xA5`, reset, allocate a 1-byte cell, read its padding by `bget` | **165** | 0 | 0 |
| 146 paths, 3,135,583 B, best wall of 3 | 6.70 s | 6.74 s | 7.16 s |
| minor faults | 161,793 | 161,787 | 657,420 |
| system time, best of 3 | 0.16 s | 0.17 s | 0.82 s |
| peak | 646,436 KiB | 646,436 KiB | 646,352 KiB |

**A raw pair compiles the failure.** `str-cat` inside a mark and a reset, kept past the
reset, then a second `str-cat`: the first string prints `OTHER-thing`, length 11, exit 0.
That is a wrong answer with a clean exit, the reading `records/lenses/problems.md:1742`
(`PRB-124`) records for a closure. ⚑ *`PRB-124` is FIXED by `E256`, and its route reads right on the promoted compiler, §8.1, 2026-11-06.* A fence alone does not stop the sibling: `:1728`
(`PRB-123`) has a program redeclare a known extern at a false type and compile, so any name
this row lowers has its type fixed at load. ⚑ *`PRB-123` is at `:1729`. Fixed at load means a row of the type table, §8.2, which covers every compiler-known name and which `E82` rests on, 2026-11-06.*

**The prior art.** FD-145 §6 (`records/findings.md:4708`) leaves three routes: refuse the
reset, name the older region at every write, copy at the boundary. MLKit holds the first and
the third, with `resetRegions` and double copying, whose cost it states as proportional to
the generation. FD-62 (`:1964`) has `letregion` as the one seal that frees, and only because
every allocation names its region. FD-143 (`:4594`) has a trusted primitive of checked type
as sufficient. FD-145 §7 has Go's `MADV_DONTNEED` as the one reset keeping a zero contract.
A grep of `records/findings.md` for `cheney`, `forwarding pointer` and `compact region` finds
one unrelated row at `:4095` and FD-145 §10 naming GHC's compact regions unfetched. So the
forward stood on no pin when this was written. FD-146 (`records/findings.md:4833`) returns that research, §5 question 13.

## 3. The delta

1. Nothing calls `renter` or `rexit`, and both are nil. Reclaiming has no TAL form.
2. No surface form names a scope, and nothing states what may leave one.
3. A copy at a boundary has no generator. A cell has no size word and a word has no tag
   (`docs/benchmarks/text-matcher-allocation.md:56-58`), so only a type can walk a value, and
   the types are gone by `ndata` (`lib/lowering/lowspec.chiral:56-70`).
4. The contract's sentence now says "an Alloc policy that hands back used bytes owes the zeros
   itself" (`lib/lowering/x64/mach.chiral:649-655`). This row is that policy, and phase 56 holds
   no subject that releases.
5. `M9.md:372-373` owes two statements.

**Verdict:** a real delta. The arena, the cursor, the seam and the pass seat stand.

## 4. The shapes

### Shape A: a raw mark and reset, the catalog's "untyped-first"
- **Form:** `docs/elements/catalog.md:332`, two externs over an `I64`.
- **Costs:** about 40 lines. P1 and P4 ran on it.
- **Forbids:** nothing, and §2's `OTHER-thing` compiles. Refused by the row.

### Shape B: a block fenced by its result type, with a generated copy
- **Form:** one known-key extern, `(scope A (lam (u) body))`, of type
  `(=> (0 A (type 0)) (=> Unit A) A)` (⚑ *read `(=> (0 A (type 0)) (1 b (=> Unit A)) A)`: the block runs once, and at `ω` P4's own block, which consumes a linear pool, is refused at load, §10, 2026-11-07*). Its type is fixed at load, and the raw names under it
  are unwritable, so a redeclaration in `PRB-123`'s form is refused for these names alone, §7. ⚑ *Refused for every compiler-known name, `scope` one row of the type table `E82` rests on, §8.2. The raw names are `Mach` primitives with no extern route, §7's raw-name row, 2026-11-06.* A pass at
  `lib/lowering/compile-front.chiral:517` (⚑ *was `:494`*), before closure conversion where types remain,
  places a literal block's body between the marks and classifies `A` at its ground type:

  | `A` is | reset does | because |
  |---|---|---|
  | `I64`, an enum with at least one constructor (`lib/lowering/tal/erase.chiral:73-75`; ⚑ *`all-nullary` answers true on an empty list at `:70`, so a constructorless data reads as an enum there, and here it is refused, §9*), `Pool`, `Fd` (⚑ *read: `I64`, a refinement read as its base, an enum with at least one constructor, and the six porttypes of `porttype-word?` (`lib/lowering/compile-front.chiral:42-49`), `Fd`, `Sock`, `LSock`, `Clock`, `Timer`, `Env`. `Pool` leaves for the copy row, §10, 2026-11-07*) | zero the span, restore the cursor | a word. `Pool` is a mapping's base (P4) and `Fd` an integer (⚑ *a `(Pool n)` is a 24 B byte cell on the arena holding the mapping's base and size, measured, §10.1; each of the six carries one machine word, an fd or a token, as the lowering already erases them to `nt-i64`*; ⚑ *read: `Fd`, `Sock` and `LSock`, the `word` rows of `scope-gen`'s reset table, each minted by a routine that returns an fd; `Clock`, `Timer` and `Env` leave for the refused row until a routine mints one, §11, 2026-11-22*) |
  | `Str`, `Bytes`, first-order data (⚑ *and the two porttypes whose carrier is a byte cell, `Pool` and `Backend`, §10. The four byte-cell carriers copy by one routine over the cell's own length. An index argument, a parameter whose kind is a value type, is erased, so it is no part of a ground type's key and a variable there is not open, §10.3, 2026-11-07*; ⚑ *`Pool` and `Backend` by the reset table's `cell` rows, §11, 2026-11-22*) | the double copy below | one generated `def` per ground type, 31 for the compiler's two phases |
  | an arrow at any depth, a type variable open at any depth, a data type whose recursion grows its own argument, a data type with no constructor, `E259`'s five carriers among them (⚑ *§9*), any other porttype (⚑ *one with no carrier, `Pty` and `Secret` at `HEAD`, §10*; ⚑ *one with no row in the reset table: `Clock`, `Timer`, `Env`, `Pty`, `Secret` and every fixture atom at `1eff9b30`, §11, 2026-11-22*), a universe, a block held in a variable, an unsaturated `scope`, and anything else | **refused at compile, named** | a closure's environment has no type here, a variable hides `PRB-124`'s case (⚑ *fixed by `E256`; an open variable stays refused because the generator needs a ground type, 2026-11-06*), a growing type has no finite set of `def`s (§7, question 22), and `Backend` is a `Str` at run time (`erase.chiral:121-122`) (⚑ *which is why it copies as one, §10*). The classifier reads `A`'s normal form and its list is closed |

  ```
  m := cursor; r := body; t := cursor
  word:  zero [m,t); cursor := m
  data:  r1 := copy(r, window [m,t))     ; allocates in [t,t2)
         zero [m,t); cursor := m
         r2 := copy(r1, window [t,t2))   ; allocates from m
         zero [t,t2)
  ```

  A pointer outside the window stays as it is, whether a literal or an older cell. A cell
  in the window is copied once: its first word, a tag or a length and so never negative, takes
  the negated new address. That forward makes the copy's size at most what the block
  allocated, so the second copy cannot reach the first, and it keeps sharing. Only a type can
  say which word is a pointer, which is why the generator sits before the types are erased.
- **Costs:** about 230 lines in `lib/`, and two extra writes per surviving byte: 6.6 MB at
  each of P5's joins, with no wall-clock move over 1.16 s, measured with window and forward in §7. A word block costs one fill and
  nothing else. Peak inside a scope is what it inherits, plus what it allocates, plus its
  survivors once more during the first copy, plus the copy's stack, 192 B per level of the survivor's longest path (§7, question 18).
- **Forbids:** a closure or an unknown porttype leaving a scope, wanted. A survivor per
  iteration in a tail loop also stays behind, which is a limit (§5 question 11).

### Shape C: values typed by their region
- **Form:** Tofte and Talpin's arrow effect, or `M9`'s `s` on every allocating function, so
  a stale pointer is a type error at its use. This is the only shape in which `E41` would own
  anything (`docs/arcs/parts/memory-discipline-M9.md:373-374`).
- **Costs:** the region in the type of every function that allocates, against 1,001 `(def`
  lines in `lib/lowering` alone (FD-145 §9), and the Go authors' word for that spread is
  `GOARENAHOLD:31 "it's infectious"`. `E39`'s seat is unbuilt.
- **Forbids:** every dangling pointer without a copy. Inference is the published way to pay
  for it, and `P1` needs none of this strength, since its survivor is a word.

### Shape D: the same block, with a copy function the caller supplies
- **Form:** `(scope copy body)`, `copy : (-> A A)`. Zig's `dupe` and Go's `Clone` leave depth
  to the caller likewise (FD-145 §6).
- **Costs:** about 150 lines. No generator.
- **Forbids:** nothing that matters. `(lam (x) x)` has the type, and §2's failure compiles.
  Refused by the row.

### Shape E: the word fence alone, with phases left unscoped
- **Form:** Shape B's first table row and no copy.
- **Costs:** about 110 lines. P1, P2 and P4 all fit in it.
- **Forbids:** every phase scope, since a phase returns a tree. The row names both, and P5's
  survivors at 3% of a phase are the case for the copy.

One more route ran without any of this. `xargs -n1` over the stock binary finishes the scope
at 645,928 KiB, in 40.7 s here. It moves the reset out of the program and offers no phase, so
it does not meet "a scope the program names".

## 5. The call

- **Chosen:** Shape B, because it is the one form whose type refuses §2's dangling read, on the condition §7's NEEDS-AUTHOR states (⚑ *the condition is now §8.4's: the type table's row built before `E82`, 2026-11-06; that row is `enforcement/N70` (`docs/arcs/enforcement-arc.md:624`), designed at `docs/arcs/parts/enforcement-N70.md`, §9*), and
  both scope kinds the row names run. Its parts constrain each other: the zero
  sequence depends on the copy's span, and the copy's bound depends on the window and the
  forward.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | What is a survivor and how does it cross? | RESOLVED | What the result type carries. A word crosses in a register, and a first-order value by the double copy. Everything else is refused. FD-145 §6's first and third routes, chosen by type. Measured at 3.0% and 2.5% of a phase |
| 2 | Which scopes? | RESOLVED | `do-path` in `prog/prose-lint.prog:228`, one line, and P1 meets requirement 1. `compile-front` and `back-program` at `lib/lowering/compile-all.chiral:20`, `:23`, two lines, as P5, and the compiler's self-reproduction is then the copy's strongest gate. No third, since `emit-elf-m`'s result is followed by exit. `rmw` per tick, as P4. ⚑ *Since `E256`, `compile-all` loads once and runs rounds (`lib/lowering/compile-all.chiral:34-70`), so the phase scopes sit at `front-load` (`:68`) and at `front-round` and `back-program-x` inside `ca-round` (`:36`, `:39`). P5 ran on the earlier shape, §9* |
| 3 | `M9.md:372-373` and `M8` question 8 | RESOLVED, with one statement narrowed | **No value crosses a reset uncopied:** §4's table. **A boxed value outliving a reset:** a block is a bare `=>` declared outside any region's scope, and under either option left at `records/author-calls.md:745` such an arrow does not cover `st s` (`docs/arcs/parts/memory-discipline-M9.md:303-304`, `:364`), so no handle enters a scope and `M8`'s write cannot reach an older buffer. Until `E39` holds that seat, no handle exists, since `M8` waits on `M9` and `M9` on `E39`. `M8`'s gate owes the refusal fixture. ⚑ *`:745` is ruled (d) and `E39` is built (`5fb30345`). Measured: a scope inside a seal whose block reads the buffer is refused at load, `effectful application outside the ambient row`, and a block returning the older handle loads. So what holds is that no `(st s)` operation runs inside a scope, and a handle passed through is an older cell the window leaves. A scope inside a sealed block needs the seal's `e` to hold the scope's own effect, `(row top)`, §9* **"No reset falls inside a live block"** reads wider than the hazard, and this design states what holds: a reset takes back only what its own block allocated, a seal open across it allocated before the mark, and a seal opened inside it closes inside it. So a scope inside a live block is sound, and wrapping a seal in a scope is how `M9.md:280-281`'s buffers come back |
| 4 | `E41` | RESOLVED | `E41` owns this only under a type-level phase (`docs/arcs/parts/memory-discipline-M9.md:373-374`), and this shape holds none. Its subject stays offset and bounds (`docs/elements/catalog.md:171`). `E82`'s catalog clause reusing it goes, §6 |
| 5 | The zero contract across a reset | RESOLVED | **Every byte at or above the cursor reads zero**, restored by a fill of the block's own span at each reset. FD-147 (`records/findings.md:4905`) pins the promise above the high-water mark. The fill runs over `[m, t)`, so it costs per byte allocated, once. That corrects the roster's "proportional to the high-water mark". Fill beats `MADV_DONTNEED` here, 6.74 s to 7.16 s with four times the faults, and the peak does not differ. Go's route gives pages back between resets, and no consumer here asks for that |
| 6 | How `M2` takes `E255`'s gate | RESOLVED | Phase 56's rows and subject stay, because `alo-cell`, `alo-bytes` and `x-gbnw` do not change. Its four overlays move: each `tools/test/samples/e255/alloc-*.chiral` builds `alloc` with `rexit` at two binders, and the data sequence's span zero moves that arity. Measured on scratch: the arity moved alone, 15 passed and 5 failed, each `load: type mismatch`; the overlays moved with it, 20 passed. `M2` adds its own phase, numbered by `tools/test/run-tests.sh:349-352`, with a subject in `prog/zero-subject.chiral`'s form (⚑ *the phase is a native judge with a shell front end, `records/author-calls.md:546`, §6*). It dirties, releases, re-allocates, and reads a payload and its padding (`docs/arcs/parts/memory-discipline-M10.md:252`), inside the commit and past a growth, under both instances. Mutants: no fill (measured: 165), a fill of the cell's length alone (`alloc-rewind-zero.chiral`'s defect), a fill skipping `[t,t2)` (measured: 230,413,246), and a fill skipping `[m,t)` on a block that leaves garbage, since a block whose survivors are its whole allocation hides it. The statement at `lib/lowering/x64/mach.chiral:649-655` gains the invariant above |
| 7 | What requirement 2 asks here | RESOLVED, `M5` keeping its own | **No second fn-bearing instance.** `specialize-singleton.chiral:78-84` refuses two in a blob, and the blob holding the instance is the compiler's own, so a separate `alloc-region` could not sit beside `alloc-growing`. The hooks go into both existing instances. `alloc-region` names those hooks, and the name of the arm a program reaches by naming a scope. A program naming no scope keeps its peak |
| 8 | What `M5` gets from this | RESOLVED | The profile's port set admits or refuses `scope` by H8, which reads a `ti-call` into a crossing's wrapper and nothing else (`lib/lowering/compile-emit.chiral:206-207`, `:232`). So `scope` keeps one `crossing-wraps` row and its mark lowers through that wrapper, which holds the arm. A bare `TInstr` at the site would pass H8 unseen. Probed on the stand-in's wrapper: a profile without it, refused `E76`; a profile with it, compiled. Per-scope choice is program text. A differential is available: an overlay with `rexit` nil changes no output and restores the peak, so output agreement is checkable, and P1's `cmp` is its first run. `M5` keeps per-runtime selection, the mapping from the `(memory …)` clause (`lib/surface/parse.chiral:939`), and its stated refusal or constraint on per-phase profiles. ⚑ *Under `enforcement/N70`, `crossing-wraps` is the projection of the `cross` rows, and H8 admits a port only through a `crossing-wraps` key (`lib/lowering/compile-emit.chiral:224-229`), so `scope`'s row projects into it, and the key the mark lowers by is one no source can spell, as `E259`'s exits are (`docs/elements/specs/E259-region-indexed-buffer-SPEC.md:58`). `N70` reads `scope` at family `pass`, drift in §9* |
| 9 | `M7`, every backend | DEFERRED(`memory-discipline/M7`) | `renter` and `rexit` compose two new `Mach` primitives, a cursor read and a span zero, so the discipline stays ISA-free. x64 is built here, and `mach-listing` gets the same fields empty |
| 10 | `alo-drop`, `mem-region` | DEFERRED(`memory-discipline/M3`, `memory-discipline/M6`) | Neither is touched |
| 11 | A tail loop with a cell of state | RESOLVED, as a limit | Each iteration leaves its survivor, 24 B in `rmw`, so a reset per tick does not bound that loop. `P4` bounds it by leaving a word. No consumer names a loop form, and this row adds none. A nested outer scope bounds the rest |
| 12 | A checkpoint inside a seal, `M9.md:345` | DEFERRED(`memory-discipline/M8`) | `M9` hands 32 MB per checkpoint to `M2`. A scope cannot wrap `buf-snapshot`, whose row names `st s`, so that copy stays. A write straight from the buffer to a crossing needs no `Arr`, which is `M8`'s table |
| 13 | Prior art | Research, returned | FD-146 (`records/findings.md:4833`): the copy-once forward is Cheney's and sound here, since the source is discarded with one reader and a spare word. GHC and BEAM keep a live source, so they pay a table or lose sharing. MLKit covers the reset and the double copy. No pin contradicts the bound, so no `revisit` fires |
| 14 | A `->` def holding a scope | RESOLVED, as a limit | `scope` is `=>`, because it moves machine state, as `lib/ports/process.port:20-35` argues for its neighbour. `prose-lint`'s callers are `=>` and `compile-front` is `->` (`lib/lowering/compile-front.chiral:520`, and `front-load` and `front-round` at `:510`, `:518`), so `compile-all` holds the phase scope, which is `=>` at `lib/lowering/compile-all.chiral:65` (⚑ *repointed from `:487` and `:18`; `ca-round` at `:34` is unannotated, and the SPEC states its arrow*) |
| 15 | Threads, and a raise through a scope | DEFERRED(`E26`, `concurrency/CC1`, `docs/arcs/concurrency-arc.md:148`; ⚑ *read `:223-225`, which is the sealed region's seam*) | One cursor assumes one thread, and the concurrency census holds that seam. A raise past a scope leaves the cursor where it stands, which keeps garbage and dangles nothing. A continuation captured inside and resumed after the reset is `E26`'s to refuse, with `M9`'s obligation 2 |
| 16 | The stack the program already uses | Out of scope | About 51 MB of the self-compile, stack and image together, `docs/arcs/memory-discipline-arc.md:179` (⚑ *read `docs/benchmarks/OPT-CANDIDATES-2026-09.md:210`, which holds no such figure*). The copy's own stack is new, question 18. Questions 17 to 23 are in §7 |

**What this design assumes on the open author question, whether a per-object free is owed.**
It assumes none exists and asks for none. Peak inside a scope stays total allocation in that
scope, and P1's 655 MB path rests on it. The design answers nothing further. A later per-object
free would meet this row at one place, the invariant of question 5: a recycled cell sits below
the cursor and reads what it last held, so that discipline owes its own zero.

One NEEDS-AUTHOR, in §7. ⚑ *Dissolved by build and by derivation, §8.4, the author keeping a veto, 2026-11-06.*

## 6. The mint packet

- **Elements:** none minted. `E82` is the one element: the reset, the fence, the copy and
  the zero constrain each other. The SPEC can cut it into commits, word fence first.
- **Band:** `E81-E85`, already minted (`docs/arcs/memory-discipline-arc.md`, reserved block).
- **Catalog row, replacing `docs/elements/catalog.md:332`:**
  `| E82 | **`alloc-region`: a named scope reset at its boundary.** One known-key extern `scope`, its type fixed at load (⚑ *a row of `enforcement/N70`'s table, §8.2, §9*), whose literal block is placed between a cursor read and a reset by a pass before closure conversion. The result type decides what leaves: a word crosses alone, a first-order value crosses by a generated double copy with a window and a forward, and everything else is refused by name. `renter` and `rexit` go into both `Alloc` instances, and each reset zeroes its span, so every byte at or above the cursor reads zero. Peak inside a scope is inherited plus allocated plus survivors plus the copy's stack. `prog/prose-lint.prog` runs its default scope at 678 MB against 15,015 MB allocated, and self-compile at 224 MB against 450 MB, measured before `E256`'s rounds (⚑ *the unscoped compile reads 489 MB at `ee5f9269`, §9*) | value heap reclaims nothing; `renter` and `rexit` have no caller | MLKit `resetRegions` and double copying, Cheney 1970 for the forward, Go `MADV_DONTNEED` as the rejected zero (`PAPER`/`IMPL`), FD-145 §6, §7, FD-146 | SH |`
- **Ledger row, replacing `docs/elements/ledger.md:173`:**
  `| E82 | alloc-region | design | `alloc-region`: a named scope reset at its boundary. Check: a native gate, the judge `prog/gate-scope.chiral` and its front end `tools/test/scope.sh` (⚑ *`records/author-calls.md:546`, §9*), with `prose-lint` over the default scope below `MemTotal`, rows equal to one process per path; word, `Str`, tree and shared-DAG survivors reading back whole, the DAG being the doubling term at N = 20 and N = 26; a spine of 1,000,000 cells whole under an unlimited stack and of 50,000 cells faulting by signal under the default limit; a result naming a literal or an older cell left in place; refusals for an arrow, a variable block, an unsaturated `scope`, an open type, a growing type, a constructorless data at `E259`'s `Arr`, a `(st s)` operation inside a scope, `Backend` (⚑ *read: a porttype with no carrier, `Pty`; `Backend` copies, and the gate adds a pool made inside a scope and written after it, a pool made before one and written per tick in a def over its size, and `Sock` and `Backend` survivors, §10, 2026-11-07*; ⚑ *the porttype refusal also names `Env`, which has no row in the reset table, §11, 2026-11-22*), a redeclared `scope`, a raw name, a profile omitting `scope`, and a word laundered by a false declaration or a closure tag (⚑ *a false declaration is the type table's gate, and `E82` keeps one row, `scope` redeclared; a closure tag now reads right and is a run row, §8.1*); an allocation before the mark and an equal one inside the block staying distinct; zero rows after a reset and after a copy under both instances, with phase 56's rows unchanged and its overlays moved; a mutant per fill, per window and per forward; the `nil rexit` differential; BUILD RULE `C1 == C2` with both compiler phases scoped | `memory-discipline/M2` | SH |`
- **Size:** about 19 files and 690 lines (⚑ *about 23 files and 830 lines beside about 25 sample roots, with the walk shared and the gate native, §9*; ⚑ *about 925 lines beside about 35 roots, §10.6*), with the compiler moving and a promotion owed, and
  `tools/test/apply-word.sh:147`'s pin moving with it.
  - ⚑ *The walk and the substitution are `E258`'s `sle-rw` and `sle-sub`, which `E259` already extends: `scope` is one more arm with a one-binder cutoff, about 15 lines, and the classifier and generator, about 100, sit in their own file because they read the `Sig` and emit `def`s, §9.* Read as written: `lib/lowering/upper/scope-erase.chiral` about 155: the match and substitution of about 35 by `M9`'s count, the walk on `sp-rw`'s 20 lines
    (`lib/lowering/upper/specialize-singleton.chiral:125-145`, per `M9`'s count), a classifier
    of 25, a generator of 70 against the script's 30 Python lines and 31 ground types of P5's copy.
  - `lib/memory/scope.chiral` about 10. `lib/module/loader.chiral` about 20, beside
    `load-extern-honest` at `:464`. ⚑ *The loader's check moves to the type table's row, §8.2, and `E82` adds one table row of about 2 lines, so about 672 lines here, 2026-11-06.*
  - Two `TInstr` arms: `lib/lowering/tal/ir.chiral` 2, and `lib/lowering/mach/emit-core.chiral`
    6, at the three sites `ti-bptr` holds (`:59`, `:124`, `:168`). `lib/lowering/mach/mach.chiral`
    2 fields, `lib/lowering/x64/mach.chiral` about 25 including the clobber row at `:1443` (⚑ *`x64-clobbers` at `:1444`*),
    `mach-listing` 2. `lib/lowering/tal/sys.chiral` about 25 for the window and forward routines.
    `lib/memory/alloc.chiral`, `alloc-growing.chiral`, `alloc-fixed.chiral` about 6, with no
    caller to break when a hook's arity moves.
  - `prog/prose-lint.prog` 1, `lib/lowering/compile-all.chiral` 2, `lib/lowering/tal/crossing-wraps.chiral` 1 row, the four overlays at `tools/test/samples/e255/` 1 each.
  - ⚑ *A native judge, `records/author-calls.md:546`, on `E258`'s measured shape (`docs/elements/specs/E258-sandboxed-seal-SPEC.md:182-189`): the judge about 300, the front end about 120 building and judging nothing, about 25 roots of about 200, §9.* Read as written: a gate of about 400 lines: `E255`'s came in at 425 against a design estimate of 280
    (`docs/elements/specs/E255-zero-contract-pinned-SPEC.md`, step 1), so this figure carries
    that correction.
- **Related:** [[arcs/memory-discipline-arc]], `docs/arcs/parts/memory-discipline-M8.md`,
  `docs/arcs/parts/memory-discipline-M9.md`, `docs/arcs/parts/memory-discipline-M10.md`,
  `records/memory-discipline.md` MD-06.

**Drift this design read and did not edit.**

| at | reads | measured |
|---|---|---|
| `docs/elements/catalog.md:323-327` | "E81+E82 are the honest A4 unblock", "max-phase-live-set", "reuses E22/E41" | self-compile fits today, and neither the bound nor the reuse holds |
| the `M2` roster row | a fill "proportional to the high-water mark" | proportional to the block's allocation, question 5 |
| the same row | its subject "peaks at 661 MB" | 678 MB for the program, with 16.6 MB inherited, P1 and P3 |
| `docs/arcs/parts/memory-discipline-M10.md:252`, `docs/elements/specs/E255-zero-contract-pinned-SPEC.md:529` | `E82` adds an overlay | a subject and mutants only, since the hooks enter the canonical instance |
| `docs/arcs/parts/memory-discipline-M9.md:372-373` | "no reset falls inside a live block" | narrowed, question 3 |
| `docs/benchmarks/neuron-loop-allocation.md:209` | `rmw` as written | bounded only with `acc` out of the loop, P4 |
| `docs/arcs/parts/memory-discipline-M9.md:389` | `seal-erase.chiral` holding its own walk, match and substitution | shared with this row's pass, question 17 |
| `docs/arcs/parts/memory-discipline-M8.md:202` | a boxed value outliving a reset, deferred here | a handle enters no scope, and `M8` also owes acyclicity, question 19 |

## 7. What the DESIGN audit ran, and what it adds

Scratch copy at compiler `6bdc4d38…`, with stubs written fresh and `CHIRALITY_NO_CACHE=1`. Lines above this section kept their numbers, because FD-146 cites them.

| claim | re-run | result |
|---|---|---|
| P1 | reset around each `do-path` | 662,052 KiB, exit 0, 26 s. 1,635 rows, `TOTAL 24757`, `cmp` identical to 880 processes. Holds |
| P1 can fail | a reset that leaves the cursor | past 3,000,000 KiB after 239 rows in 6 s, killed. The peak check reads reclamation |
| P5 | the copy with no window and no forward | 219,888 KiB against 449,508. Stage 2 `cmp`s equal to stage 3, and `paren-audit`'s ELF equal to the unscoped compiler's. Holds |
| the forward's cost, FD-146's owed figure | window and forward, one input, best wall of 9 | no scope 0.849 s and 448,744 KiB, plain copy 0.794 s and 218,876 KiB, forward 0.794 s and 218,500 KiB. Stages equal. 8,192 B more compiler. It does not measure |
| sharing kept, on a real survivor | bytes copied at each join, one input | `compile-front` 3,510,568 B plain, 3,310,904 B with both, 5.7%, against §2's walker at 5.6%. `back-program` 3,363,656 B and 3,196,592 B, 5.0%, where the window does the work, since §2's walker has 0.07% from sharing there |
| the doubling term, FD-146 §3 | `(node d d)`, N = 20 | forward: 488 B allocated, 488 B copied, depth reads 20. **No forward: 33,554,408 B copied, depth reads 0, exit 0.** The second copy overran the first and the fill took it, a wrong answer with a clean exit. N = 26 passes 2 GB and is killed |
| the copy's stack | a probe on the deepest `rsp`; a spine of `(List I64)` | 347,488 B and 363,136 B at the two joins. 192.1 B per level. Under the default 8 MiB, 20,000 cells pass and 50,000 fault by signal 11. 1,000,000 cells pass under an unlimited stack at 234,368 KiB |
| zero after a double copy | a new cell, then a byte sum of 2.4 MB above it | 0. Skipping the fill of `[t,t2)`: 230,413,246 |

This run left P2, P3, P4 and the `madvise` column at the design's figures.

### The fence, route by route

The stand-in compiles the raw pair, so each row reads what the raw pair does and what the classifier then sees.

| route | raw pair | under the fence |
|---|---|---|
| a data field holding a `Str` | exit 139 | the copy arm |
| a `List` of strings | wrong read, exit 1 | the copy arm, with `(List Str)` among P5's 31 types |
| a `Bytes` slice | reads empty, exit 0, with no aliasing: `nb-bslice` calls `nb-copy` into a fresh cell (`lib/lowering/tal/bytes.chiral:147-158`) | the copy arm |
| a closure | `A` holds an arrow | refused |
| an alias, an existential, a dependent or a higher-kinded field | `(data …)` or its first use refuses each here, `load: data-group: unknown name` or a mismatch, so a field's type closes over the data's parameters | no case |
| a raw runtime name | `(extern nb-get-u64 …)` does not lower | no case |
| **a false declaration, `PRB-123`** | `(extern backend-open (-> Str I64))`, `(extern be-base (-> I64 Str))`, the prelude imported | **`A` is `I64`, so the word arm passes it and the read prints `OTHER-thing`, exit 0** ⚑ *Re-run 2026-11-06 at `24701a3f…`: still compiles, prints an address, then `OTHER-thing`. Closed by the type table, §8.2* |
| **a closure tag, `PRB-124`** | with `(app Str mk-str 1)` in the root, `(via-var inc)` returns a `Str`'s address typed `I64`, printed as 139630619918360, no extern involved | **the word arm passes it.** Three attempts to read it back as a `Str` faulted with 139, so no silent read was reached by this route ⚑ *Re-run 2026-11-06 on `E256`'s promoted compiler `24701a3f…`: `(via-var inc)` reads 42 and the `Str` prints beside it, and five sibling routes read right, §8.1. The row is closed* |

### Questions added

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 17 | `scope` and `M9`'s `seal`: one form? | RESOLVED | Two forms over one walk. `docs/definitions/splitting-law.md` makes a split real where effect, cost or tier differ. `seal` is rank-2 with a row variable, erases to its body, costs nothing at run time and waits on `E39`. `scope` is a bare `=>` that moves machine state and costs a fill and a copy. Merging them hides a split. The walk, the literal match and the Term substitution have one type shape, so two copies are the spurious split: one pass at `lib/lowering/compile-front.chiral:494` with two arms, written bottom-up so either nesting exposes the inner block. The table below is what each arm needs. ⚑ *That walk is `E258`'s `sle-rw` (`docs/elements/specs/E258-sandboxed-seal-SPEC.md:137-141`), defaultless on `sc-at`'s arms, and `E259` adds three arms to it; `scope` is one more, §9* |
| 18 | A route for deep survivors | RESOLVED, as a limit | The native stack, under the limit the gates already run (`tools/test/diag.sh:56`). The fault is loud, and any non-tail walk of the same value meets it, as `lib/lowering/tal/bytes.chiral:11-13` states. The two named scopes reach 363,136 B. Cheney's scan is closed to this row: it reads a layout from each object, and a cell here has none. No consumer names a deep survivor. One that does is a `revisit` onto a typed queue or a last-field loop, both in FD-146 §5 |
| 19 | Acyclicity | RESOLVED, as a precondition | A cell is written once, so a child is copied before its parent exists and the forward lands after the children return. A cycle would recurse to the stack fault. `M8`'s boxed write is the first form that builds one, and question 3's refusal fixture is what keeps it out of a scope. `M8` owes that row. ⚑ *Every type the copy walks has constructors, whose cells are written once, since a constructorless carrier is refused; so no buffer is walked, §9* |
| 20 | Every pointer is to an object start | RESOLVED | FD-146 §2 left this to the row. `str-sub` and `bslice` copy, `str->bytes` and `bytes->str` are the identity on the same start, and `ti-bptr` stays inside `lib/lowering/tal/sys.chiral`'s wrappers (`:6-11`). A forward over 3.3 MB of survivors reproduced stage 2 |
| 21 | Float across a mark | RESOLVED, with a gate row | `M9`'s obligation 1 (`docs/arcs/parts/memory-discipline-M9.md:283-297`) binds here harder, since a value sunk into a block dangles. The mark and the reset are their own arms, so `fold-instr` and its neighbours refuse until they hold one. The row is in §6, with `M9`'s mutant |
| 22 | A type that grows | RESOLVED | FD-146 §5 left this unread. `(data Nest ((A (type 0))) (nn) (nc (h A) (t (Nest (Pair A A)))))` loads, compiles and runs. Its ground instances have no finite set, so the generator refuses it by name |
| 23 | The open calls | RESOLVED, as dependencies | `records/author-calls.md:749`: no dependency, as §5 states. `:747`: none, since `scope` takes no row argument. `:745`: question 3 holds under both options left and falls only under the reading that call says no proper option survives. ⚑ *Both ruled (d), 2026-11-06. `scope`'s type holds no region binder and no row argument, and §9's probes read (d) as question 3 states* |

| | `seal` arm | `scope` arm |
|---|---|---|
| matches | saturated, a literal block of two binders | saturated, a literal block of one binder |
| reads | no type | `A`'s normal form and the signature's data forms |
| writes | the body, with `s` as `Unit` and `u` as `unit` | the mark, the body, then a reset or the double copy, and the generated `def`s |
| load check | its declared type, through `E39`'s row (⚑ *`E258`'s `seal-fixed-ty`, one row of `enforcement/N70` once built*) | its declared type (⚑ *its row of `enforcement/N70`*) |
| waits on | `E39`, `records/author-calls.md:745`, `:747` (⚑ *built at `5fb30345`, and ruled (d) both; `seal` is `E258`, building*) | the NEEDS-AUTHOR below ⚑ *the type table's row, §8.4* |

**FD-146's list:** the stack term, §4 and question 18. The deep-spine row, §6. The forward's cost, the table above. The doubling subject, §6. Acyclicity, question 19. Cheney in the catalog row, §6.

### NEEDS-AUTHOR

`E82`'s fence decides by the result type, and `PRB-123` and `PRB-124` each make that type false. Both hold no owner. **Does `E82` take `PRB-123`'s closure, one type table at `load-extern` over the roughly 70 names that lower by name, or does its build wait on a row you home on `checker-core` or `enforcement`? And does it wait on `PRB-124`'s repair?** The row's obligation is false until both close, whichever carries them.

⚑ *2026-11-06: `PRB-124` closed by `E256`, and `PRB-123`'s closure is a separate row `E82` rests on, by derivation. §8.4 states both, and the author keeps a veto.*

## 8. Revisited against `E256` built and the load checks of `E258` and `E259`

Trigger: `records/lenses/problems.md` `PRB-124`, FIXED by `E256` at `3a2d7a16`; beside it
`E258`'s seal check in `load-extern` (`docs/elements/specs/E258-sandboxed-seal-SPEC.md:150-174`,
refusals D1 to D3 and U at `:270-283`) and `E259`'s buffer operations fixed at load
(`docs/arcs/parts/memory-discipline-M8.md:362-364`, question 10 at `:422`). Probes are single
compiles on the promoted `bin/chirality-bin`, sha256 `24701a3f…` (promoted at `b2386127`),
over `git archive HEAD` of `bin/`, `lib/` and `prog/`, each root importing `prelude/prelude`
and `ports/stdio` unless the row says otherwise.

### 8.1 The fence's route table, re-run for `PRB-124`

`inc` adds 1, `other` triples, `add2` adds, `mk-str` returns `(str-cat "OTHER-" "thing")`, and
`app` is `PRB-124`'s `(-> (0 B (type 0)) (-> I64 B) I64 B)`.

| # | route | right answer | read |
|---|---|---|---|
| R1 | `PRB-124`'s own root, `(+ (via-var inc) (app I64 other 1))` | 45 | **exit 45**, where the row measured 126 |
| R2 | §7's row: `(app Str mk-str 1)` in the root, then `(via-var inc)` printed | 42 | **42**, then `OTHER-thing`. No address |
| R3 | curried through `B := (-> I64 I64)`: `(use1 (app (-> I64 I64) add2 40))`, `use1` applying at 26, with `(app Str mk-str 1)` beside it | 66 | **66**, where the row measured 21 |
| R4 | the closure in a `List`, `(head-app (cons inc nil))` applying the head through `app I64` at 41, the `Str` family beside it | 42 | **42** |
| R5 | the closure in a field of `(data Box ((B (type 0))) (box (f (-> I64 B))))`, opened at `I64` and at `Str` | 42 | **42**, then `OTHER-thing` |
| R6 | the mirror: a `(-> I64 Str)` closure through a variable, `(via-s mk-str)`, the ground `I64` family beside it | 42 + 11 | **exit 53** |

No route reaches a `Str` typed `I64` through a closure. §7's `PRB-124` row closes, and the
fence's word arm reads a true type on every closure route measured. Phase 57's rows R1 to R9
(`prog/gate-closure-dispatch.chiral:158-175`) gate R1, R3 and R4 in their `I64` form.

### 8.2 `PRB-123`: the type table

**The hole is general.** Re-run on the same compiler:

| # | root | read |
|---|---|---|
| Q1 | no import; `(extern bget (-> I64 I64 I64))`; `(bget 7 0)` | compiles, **exit 139**. No scope anywhere |
| Q2 | `(extern backend-open (-> Str I64))`, `(extern be-base (-> I64 Str))` | compiles; prints `140126898356224`, then `OTHER-thing`. A pointer typed `I64` and back |
| Q3 | `backend-open`, `backend-close` and `be-peek` at the exact text of `prog/prapanca/backend.chiral:37-59`, and the root's own `(data BePeekR () (be-peek-r (base I64) (1 b Backend)))` | compiles; `base` prints `140388901847040`. With `(base Str)`, the control prints `OTHER-thing`. **A comparison of the extern's type alone passes this** |
| Q4 | `(extern heap-allocated (=> I64 I64 I64))`, called at two arguments | compiles, exit 0. No arity check on a crossing |

`PRB-123`'s open question, whether a second check exists on another path, reads: one, an
operand count in `erase-prim` for the sixteen operators, `bget`, `blen` and `str-len`
(`lib/lowering/tal/erase.chiral:158-173`), and none for the byte library or a crossing.

**What is compiler-known.** A name the lowering routes by its spelling: the sixteen of
`op-parse` (`erase.chiral:91-108`), the 24 keys of `prim2lib-table` (`:112-143`) and the 44 of
`crossing-wraps` (`lib/lowering/tal/crossing-wraps.chiral:13-58`). **84 distinct names.** 79 are
declared under `lib/`, four only in `prog/prapanca/backend.chiral` (`backend-open`, `be-base`,
`be-peek`, `backend-close`), and `poll` nowhere. `seal`, `E259`'s buffer operations and this
row's `scope` add theirs. Seventeen names declared under `lib/` route by no spelling
(`time-mono`, `secret-wipe` and others) and so do not lower, and a false type there reaches
nothing. The types of the 84 name the data `Unit`, `Bool`, `SpawnRes`, `ExitStatus`, `RunEnd`,
`PoolReadR`, `PoolR`, `ConnR`, `RecvR`, `SendR`, `SockPairR`, `Cover`, `Pix` and `BePeekR`, and
the porttypes `Fd`, `Sock`, `LSock`, `Reap`, `Backend` and the indexed `Pool`. ⚑ *`Reap` is a data, `lib/runtime/proc.chiral:36-37`, 2026-11-07.*

**The tree's own declarations.** Across `lib/`, `prog/` and `tools/test/samples/`, four
compiler-known names are declared at two types. `print` and `exit` differ only in
`prog/samples/e204_reject_pure_print.prog` and `e204_reject_pure_exit.prog`, which exist to be
refused. `open-rw` and `close` differ in `prog/samples/e123_porttype_carrier.prog:28-29`, at
`(=> Bytes Fd)` and `(=> (1 f Fd) Unit)` against `lib/ports/file.port:14`'s `(=> Bytes I64)` and
`lib/module/resolve.chiral:50`'s `(=> I64 Unit)`. A grep of `tools/` finds no gate compiling
that sample by name.

**The shapes.**

| | shape | refused because |
|---|---|---|
| T1 | one table in the compiler, a row per compiler-known name: its fixed declaration, and the fixed declaration of each data type or indexed porttype that declaration names, closed under their fields. `load-extern` compares a declaration of a table name with its row, and each named type's declaration in the program's `Sig` with the row's | **chosen** |
| T2 | the compiler seeds the `Sig` with the 84 at their types, so any `(extern …)` of one is the redeclaration `load-extern` already refuses (`lib/module/loader.chiral:477-478`) | the 123 declaration lines move into the compiler, and with them the import of a port module as a module's declared need, which `N26` reads (`docs/arcs/enforcement-arc.md:581`). It erases a structure to close a hole |
| T3 | provenance: a known name may be declared only by its owning module | the loader sees one flattened blob, so provenance is a property of `bin/chirality-resolve.sh`, a runtime seam, and the owning module's own text would stay unchecked against its lowering. `E204`'s ledger row says that today: "a program's own declaration is unchecked" (`docs/elements/ledger.md:122`) |
| T4 | each element fixes its own names, as `E258` and `E259` do | three copies of one check of one type shape, and the 84 stay open. `docs/definitions/splitting-law.md:19-24` calls that split spurious |

**T1, stated.**

1. **A row holds surface text**, the declaration as a program writes it, elaborated at load by
   the path a program's `(extern …)` takes, and compared by `conv` as `E258` compares
   (`E258-sandboxed-seal-SPEC.md:170-172`). Surface text over a `Term` literal, because a
   literal is the elaborator's output and moves when the elaborator does: `E258`'s literal
   carries `E39`'s row on each arrow and says it reddens if the two differ (`:163-165`). Text
   elaborated by the same path moves with it.
2. **A data pin.** For each data type or indexed porttype the row names, the program's
   declaration (`sig-data`, `lib/typing/kernel.chiral:411` at `HEAD`, ⚑ *`:418` since `E39`*) equals the row's, constructors in
   order, fields, quantities and refinements. Q3 is why: a type's name is all `conv` reads.
   `E258`'s `seal-unit-ok?` and `E259`'s refusal of a constructor on `Buf` are two rows of this
   pin. A nullary porttype loads as `t-primty` and its carrier is keyed by the same name
   (`lib/lowering/compile-front.chiral:41-58`; ⚑ *`E383` deletes those two lists, and the floor carrier `nt-data X nil` and `E82`'s reset table are each keyed by the name, §11, 2026-11-22*), so `conv` covers it, and a program's
   `(data Fd …)` fails the comparison.
3. **One row per name, one type per row.** A name has one lowering, so it has one type.
   `e123_porttype_carrier.prog`'s two lines are refused under it, and that sample reaches `Fd`
   through `adopt-fd` or becomes a refusal row. Its owner decides.
4. **Totality.** Every key of `op-parse`, `prim2lib-table` and `crossing-wraps` has a row, and
   every row a key, checked mechanically. A name cannot gain a lowering without a type.
   Whether that is one list carrying both columns or two lists and a check is fixed by the
   import graph, since the erase image cannot import what `sys-linkage` imports
   (`crossing-wraps.chiral:5-6`). The SPEC measures it.
5. **Refusal text.** `"<name> must be declared at its fixed type, <text>: <name>"`, which is
   `jg-seal-type`'s text (`E258-sandboxed-seal-SPEC.md:176-178`) with `seal` as the name, so
   Phase 60's D1 to D3 read the same when `seal` becomes a row. A pure-declared crossing keeps
   `jg-extern-pure-crossing`, so Phase 37 reads the same (`tools/test/extern-honesty.sh:215-216`
   patches that text). Every crossing key is a row, so `E204`'s check becomes the table's
   purity case, and whether `load-extern-honest` stays a function is the SPEC's.
6. **Order.** After the `v-type` arm and before `load-extern-linear`, the seat `E258` uses
   (`loader.chiral:485`).

**Gate, the rows it owes.** Q1 to Q4 refused with the text above; one false declaration per
lowering family (operator, byte library, identity peel, crossing, polymorphic `exit`, refined
`ExitStatus`); a forged data layout (Q3) and a forged porttype kind; every tracked root that
loads today still loads, `e123`'s two lines excepted; the totality check red under a key added
without a row; mutants dropping the `conv`, the pin, and one row. Rough size, about 200 lines
in `lib/` for about 100 rows, the pin and the check, and a native gate. The owning row's
`element-design` fixes both.

**Prior art, unpinned.** Rust checks each intrinsic's declared signature against a table in
the compiler, keyed by name, with the declarations kept in library source:
`check_intrinsic_type` and `equate_intrinsic_type` in
`compiler/rustc_hir_analysis/src/check/intrinsic.rs`, read 2026-11-06 at `master` and not
pinned. That is T1. OCaml's `external` with a `%` primitive is checked against nothing, which
is how `%identity` gives `Obj.magic`, and GHC wires its primops' types into the compiler from
one table, which is T2. A grep of `records/findings.md` for `intrinsic`, `primop`,
`wired-in` and `lang item` finds no row on the subject. The three are owed as a `research`
row, with Rust's file pinned. ⚑ *Returned as FD-151 (`records/findings.md:5026`, `3c373a40`), which finds nothing against T1.*

**Owner.** Not `E82`. The table judges every compiler-known name at load and costs nothing at
run time; `E82` places a reset and a copy and costs a fill. Their effect and cost differ, so
the split is real, and `seal`, the buffer operations and `scope` share one type shape, so one
table is the unsplit form (`docs/definitions/splitting-law.md:19-24`). Q1 crashes with no
scope, so the hole is the enforcement arc's: `enforcement/N27` claims every extern declared
`->` issues no syscall, so the membrane rests on declared types that are true
(`docs/arcs/enforcement-arc.md:581`), and the table is that claim for every compiler-known
name and every arrow. **A new row on `enforcement`, beside `N27`**, the next free number,
which reads `N70` here. `E82`, `E258` and `E259` each add their names as rows. `E258`'s check
is whole for `seal` and is no stand-in; built first, it becomes one row.

### 8.3 Questions added

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 24 | Does the fence wait on `PRB-124`? | RESOLVED, by build | `E256` built; §8.1's six routes read right |
| 25 | Who owns `PRB-123`'s closure? | RESOLVED, by derivation, the author keeping a veto | a row on `enforcement` beside `N27`, §8.2. `E82` adds `scope`'s row and owes no loader check of its own |
| 26 | What a row fixes | RESOLVED | the declaration, and every data type or indexed porttype it names, Q3 |
| 27 | What stays trusted | RESOLVED, as a limit | each lowering routine's agreement with its row. FD-143 (`records/findings.md:4594`) has a trusted primitive of checked type as sufficient. The table checks the declaration and the routine is read by its review |

### 8.4 The call at `records/author-calls.md:750`, and what is next

`:750`'s second pair is dissolved by measurement: (c) waits on a repair that is built, and
(d)'s ground, the failure to reproduce, is no longer needed. Its first pair is dissolved by
derivation to (b), with the home named: the type table is its own row on `enforcement`, and
`E82`'s build waits on it. `E82`'s mint and SPEC need not wait; its build does, since the fence
is false until the table holds. That follows from `docs/definitions/splitting-law.md:19-24` and
the deferral rule (`docs/definitions/working-discipline.md:76-81`), which makes the dependency
a roster row and not an unminted number.

**The design is ready for its DESIGN re-audit once that row is on the enforcement roster**, so
that §5's condition cites a row. Opening it is clerical. ⚑ *Opened as `enforcement/N70` at `f01a20cf`, designed at `1d9625b7`; the re-audit is §9.*

## 9. DESIGN re-audit after §8, 2026-11-06

Lines above keep their numbers, since FD-146, `enforcement-N70.md`, `M3`, `M4` and `N25` cite
them, so every correction above is a ⚑ in its own line and the reasons are here. Probes are
single compiles on the promoted `bin/chirality-bin`, sha256 `ee5f9269…` (`E39` step 4,
`5fb30345`), over `git archive HEAD` at `eb92ff7b` of `bin/`, `lib/` and `prog/`. No scratch
compiler was built, so P1 to P5, §7's raw-pair rows and §7's copy rows stand at their figures.

### 9.1 The routes, re-run on the promoted compiler

| # | read at `24701a3f…` (§8) | read at `ee5f9269…` |
|---|---|---|
| R1 to R6 | 45; 42 then `OTHER-thing`; 66; 42; 42 then `OTHER-thing`; 53 | the same six |
| Q1 | exit 139 | exit 139 |
| Q2 | an address, then `OTHER-thing` | an address, then `OTHER-thing` |
| Q3 | `base` prints an address | the same |
| Q4 | exit 0 | exit 0 |
| a raw name, `(extern nb-get-u64 (-> I64 I64))` and `nb-heap-allocated` | does not lower | `extern does not lower: nb-get-u64`, `: nb-heap-allocated` |
| `scope` at Shape B's type, with no pass | unrun | `extern does not lower: lambda stays upper`, `E258`'s S1 text, so the pass-off mutant reads it |

`E39`'s promotion leaves `PRB-124`'s routes closed and `PRB-123`'s four open. The fence stays
false until `enforcement/N70` holds, which is the order §8.4 states: `E82` mints and specs now
and builds after `N70`. `N70`'s ledger row carries Q1 to Q4 as gate rows
(`docs/arcs/parts/enforcement-N70.md` §6, its ledger row), and `E82` keeps the one row of `scope` redeclared.
The 84 keys re-count at `HEAD`: 16 in `op-parse`, 24 in `prim2lib-table`, 44 in `crossing-wraps`.

### 9.2 `scope` beside the seal, under `E39`

`seal` at `E258`'s declared text, `scope` at Shape B's, a `(data Buf ((s Region)) (buf (v I64)))`
and a reader at `(=> (row (st s)) (0 s Region) (Buf s) I64)`.

| # | root | read |
|---|---|---|
| S1 | a scope inside a seal block at `(row top)`, the scope's block reading the buffer | `load: effectful application outside the ambient row` |
| S2 | the same, the scope's block pure, the read beside it in the seal block | loads; lowering stops at `lambda stays upper` |
| S3 | S2 with the seal at `(row)` | refused with S1's text: the scope's own effect is outside `{st s}` |
| S4 | a scope at `A := (Buf s)` whose block returns the older handle | loads |
| S5 | a seal inside a scope's block | loads |

So question 3 holds under `:745`'s (d), measured: the scope's `(=> Unit A)` is written where
no region is in scope, so it covers no `st s`, and no buffer operation runs in a scope. A
handle can pass through, S4, and it is older than the mark, so the window leaves it. S1 is the
refusal fixture `M8` owed; `E82`'s gate takes it as a row. S3 is a cost the design did not
state: a scope inside a sealed block needs the seal's row to hold the scope's effect.

### 9.3 One walk, and it is `E258`'s

Question 17 settled one walk with two arms. `E258` specced that walk as `sle-rw` in
`lib/lowering/upper/seal-erase.chiral`, defaultless on `sc-at`'s arms
(`docs/elements/specs/E258-sandboxed-seal-SPEC.md:128-147`), and `E259` adds three arms to it
(`docs/elements/specs/E259-region-indexed-buffer-SPEC.md:219-221`). §6's size line named a
`scope-erase.chiral` with its own walk on `sp-rw`, which is the spurious split question 17
refused. `scope` is one more arm. Two differences are the SPEC's against the built code:

1. `scope`'s block binds one name, so its substitution has a cutoff at `d` alone, where
   `sle-sub` replaces `d` and `d + 1`.
2. `sle-rw` is `(-> Term Term)`. The `scope` arm reads `A`'s normal form under the `Sig` and
   emits `def`s, so either the walk takes the `Sig` and returns the `def`s it owes, or the arm
   leaves a marked site that a second pass over the rewritten `Sig` classifies.

A block under `the` is `t-ann` and is refused as a variable block is
(`docs/elements/specs/E258-sandboxed-seal-SPEC.md:54`).

### 9.4 The classifier and `E259`'s carriers

`E259`'s five carriers are data with no constructor (`docs/elements/specs/E259-region-indexed-buffer-SPEC.md:136-139`),
and a frozen `Arr` or `Harr` is an arena cell allocated through `ti-bnew` (`:209-211`).
`is-enum` answers true for such a data, since `all-nullary` is true on an empty list
(`lib/lowering/tal/erase.chiral:70`, `:75`). §4's word row cited `is-enum` for an enum, so as
written `(Arr Str n)` built by a `seal-arr` inside a scope would cross as a word and the reset
would zero what it points at: §2's dangling read with a clean exit, by a route `E259`'s SPEC
opened after §8. Fixed in §4: the word row takes an enum with at least one constructor, and a
constructorless data is refused by name. That is a limit: an `Arr` built in a scope does not
leave it, and `Bytes` from `seal-bytes` leaves by the copy arm. No consumer names an `Arr`
survivor; one that does is a `revisit` onto a copy arm over the carrier's length word, which
`E259`'s snapshot routines already read. Question 19 then holds without a buffer in its walk.

### 9.5 Figures

| claim | check | result |
|---|---|---|
| self-compile with no scope | `os.wait4` over `ee5f9269…` on `prog/compiler.prog`, twice | 477,568 KiB both, 1.86 s, output `cmp` equal to the promoted binary, 1,659,256 B. MD-06's 439,900 KiB and P5's 446,944 KiB were earlier compilers |
| P5's scopes | `lib/lowering/compile-all.chiral:34-70` | since `E256` the front loads once and each round runs `front-round` and `back-program-x`; a scope around `front-load` keeps the `Sig` alive across rounds, since `ca-round`'s retry reads it (`:61`). The SPEC re-measures survivors and peak at these three joins |
| the two-reset heap | §2's survivors | 3,289,872 + 3,310,976 = 6,600,848 B stay below the emit phase, so 155.2 + 6.6 = 161.8 MB, and P5's 224.4 MB less that and 50.4 MB of stack and image leaves about 12 MB unattributed, where §2 read 15 |
| P1, P3 | arithmetic | 662,052 KiB is 677.9 MB. 16,588,136 + 655,323,696 B is 656,164 KiB, 5.9 MB under P1 |
| the doubling term | §7, N = 20 | depth 20 of 24 B nodes over one 8 B leaf: 20 × 24 + 8 = 488 B with the forward; without, 1,048,575 nodes and 1,048,576 leaves, 25,165,800 + 8,388,608 = 33,554,408 B, §7's figure exactly |
| the stack limit | §7, 192.1 B per level | 8 MiB holds about 43,670 levels, between §7's 20,000 passing and 50,000 faulting |
| the copy's bound | §4 | with the forward, the first copy holds each window cell once, so `t2 - t <= t - m`, and the second copy, from `m`, ends at or below `t`, where the first copy starts |
| question 16's 51 MB | `docs/arcs/memory-discipline-arc.md:179` | 450 MB peak against 399.6 MB heap, stack and image together |

### 9.6 Citations repointed

`compile-front.chiral:494` to `:517` (twice), `:487` to `:520`; `compile-all.chiral:18` to
`:65`, and the joins to `:68`, `:36`, `:39`; `mach.chiral:649-652` to `:649-655` (three
places); `run-tests.sh:403` to `:402`; `kernel.chiral:411` to `:418`; `mach.chiral:1443` to
`:1444`; `OPT-CANDIDATES-2026-09.md:210` to `memory-discipline-arc.md:179`;
`concurrency-arc.md:223-225` to `:148`, `concurrency/CC1`. `M9.md:389` gives way to `E258`'s
SPEC. The rest of §2's citations read what they claim at `HEAD`.

### 9.7 Drift read and not edited

| at | reads | measured |
|---|---|---|
| `docs/arcs/parts/enforcement-N70.md` §5 row 7 | `scope` as "one row at family `pass`" | H8 admits a port only through a `crossing-wraps` key (`lib/lowering/compile-emit.chiral:224-229`), and `N70` makes `crossing-wraps` the projection of its `cross` rows, so `scope`'s row projects into it; the mark's key is one no source spells. For `N70`'s DESIGN audit |
| `docs/elements/specs/E259-region-indexed-buffer-SPEC.md:392-393` | a boxed value outliving its region is `M2`'s, question 8 | no `(st s)` operation runs in a scope, §9.2, so `E39`'s rule holds it and `E82`'s gate pins S1 |
| `docs/elements/catalog.md:332`, `docs/elements/ledger.md:173` | the pre-pipeline `E82` | §6's two rows replace them |

### 9.8 The charter

1. **Citation truth.** The repoints of §9.6, each ⚑ in place.
2. **Phantom feature.** One: §6 sized a walk `E258` already specs, §9.3. No shard in
   [[banks/memory]] and neither `E258` nor `E259` resets a cursor, zeroes a span or copies by
   type, so the rest of §3 stands.
3. **Shape honesty.** A to E are distinct. The classifier's word row was open to a
   constructorless data, §9.4, fixed.
4. **Decision discipline.** §7's NEEDS-AUTHOR is dissolved (`records/author-calls.md:750`),
   `:745` and `:747` are ruled (d), and `:749` is not a dependency. Each DEFERRED names a
   minted `E#` or a roster row; the dependency on `enforcement/N70` is a designed roster row.
5. **Mint packet.** `E82` sits in `E81-E85`, minted. The catalog row has five cells and the
   ledger row six, each completes, the one-element reason holds, and neither names an unminted
   `E#`.

**Verdict: PASS.** No flip runs: `E82` is minted, so `pack.py --mint` would allocate a second
number. The catalog and ledger rows of §6 replace `docs/elements/catalog.md:332` and
`docs/elements/ledger.md:173`, and the roster row moves to `minted`, by hand. Next:
`design-to-spec` for `E82`, which reads the code at `HEAD` and re-measures P5 on the rounds.

## 10. Revisited against the SPEC's `Pool` finding, 2026-11-07

Trigger: `docs/elements/specs/E82-alloc-region-named-scope-reset-SPEC.md` §2, the `Pool` target
and its Refusals paragraph, which held the SPEC `blocked`: `nb-pool-create` boxes `[base|size]`
in a byte cell on the arena (`lib/lowering/tal/sys.chiral:1123-1124`), so §4's word row is false
for `Pool`, and a pool made inside a scope would be zeroed at its exit. The route is settled by
the tree's principles: a `Pool` that leaves a scope is copied out, and P4's loop keeps its zero.
Lines above keep their numbers, so each correction is a ⚑ in its own line and the reasons are
here. Probes are single compiles on the promoted `bin/chirality-bin`, sha256 `ee5f9269…`, over
`git archive HEAD` at `2e3c2491` of `bin/`, `lib/` and `prog/`, under
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/m2-rev2/`.
No scratch compiler was built, so no probe runs a scope; a root under `scope`'s type reads the
pass-off text when it loads.

### 10.1 Where a pool lives

`nb-pool-create` runs `memfd_create`, `ftruncate` and `mmap` at `MAP_SHARED`, then allocates a
16-byte byte cell, stores the mapping's base and the size in it, and returns `(pool-r cell fd)`
(`lib/lowering/tal/sys.chiral:1084-1131`). Write, read and close read both words from the cell
(`:1146-1149`, `:1177`, `:1204-1207`). `nb-pool-write` returns the cell it was handed (`:1168`)
and `nb-pool-read` puts that same cell in its result (`:1177`), so a pool threaded through a loop
is one cell for its whole life.

| # | root | read |
|---|---|---|
| A1 | `(pool-create 67108864)` viewed through a root's own `(data PR3 () (pr3 (c Bytes) (fd I64)))` and `be-base` at `(-> Bytes I64)`, `PRB-123`'s route used as a probe; `heap-allocated` either side; then `/proc/self/maps` printed | the arena moves **64 B for a 64 MiB pool**. The cell is at `0x7f8fe7800010`, length 16, inside the arena's `rw-p` mapping at `0x7f8fe7800000`, 256 KiB committed and 64 GiB reserved after it; the next `str-cat` lands 48 B past it. The base is `0x7f8fe3800000` and the size 67,108,864: the start of a 64 MiB `rw-s` mapping named `/memfd: (deleted)` |
| B1 | `pool-write` declared at `(-> (0 n I64) (=> Bytes I64 Bytes Bytes))`, over two 16-byte cells the root builds: one holding a `Str`'s payload address and 16, standing for a reset span the next allocation reused; one of zeros, standing for the span the reset zeroed | the first write lands in the other value, which prints `OTHER-thingAAAAA`; the second takes the bounds-fail exit, **exit 234**, `exit_group(-22)`, since the size reads 0 |

So the backing memory is a separate mapping and only the handle is on the arena. The copy row is
sound for `Pool`: rebuilding the 24 B cell above the mark carries the same base and size, the
mapping is untouched, and `nb-pool-close` later unmaps it through the copy. B1 is what the word
row compiled: the next write exits 234 when nothing was allocated after the scope, and writes
through whatever the next allocation put there when something was.

### 10.2 The block's quantity

| # | root | read |
|---|---|---|
| C1 | P4's tick as a block: `go` over `(0 n I64)` and a linear `(Pool n)`, the tick `(scope (Pool n) (lam (u) (case (pool-read n p …) ((pr-r bs p2) (pool-write n p2 …)))))`, `scope` at §4's `(=> (0 A (type 0)) (=> Unit A) A)` | **`load: linear binder usage mismatch`** |
| C2 | C1 with `scope` at `(=> (0 A (type 0)) (1 b (=> Unit A)) A)` | loads; `extern does not lower: lambda stays upper`, the pass-off text |
| C3 | C2's type; scopes at `I64`, at `Str` and at `(PoolR 64)` with `pool-create` inside the block | loads; the same text |
| S1 to S5 | §9.2's roots under C2's type | S1 and S3 refused with `effectful application outside the ambient row`; S2, S4 and S5 load. As §9.2 |

A block that captures a linear value is itself linear, and a domain at `ω` refuses it. P4's block
consumes the pool, so §4's type refused the row's own bounded loop. The pass places a literal
block once between the marks, so `1` is its true usage, and a block that captures nothing loads
at `1` as before (C3). `scope`'s `N70` row holds "the type `E82` fixes"
(`docs/arcs/parts/enforcement-N70.md:287`), so its text follows this one.

### 10.3 Every carrier the classifier reads, against the lowering's

The classifier decides by the result type, so each row has to agree with what the lowering
already makes of that type at run time. `term->ntalty` is that reading
(`lib/lowering/compile-front.chiral:88-100`).

| type | the lowering's carrier | at run time | row |
|---|---|---|---|
| `I64` | `nt-i64` (`:91`) | an immediate | word, holds. An `I64` holds an arena address only through a false declaration, which `N70` refuses |
| a refinement | its base (`:97`) | the base's | **its base's row**. §4 had "over `I64`" alone, which refused a refined `Str` |
| an enum with a constructor | immediate tags (`lib/lowering/tal/erase.chiral:73-75`, `:80-83`) | an immediate | word, holds. Nullary in the `Sig` implies nullary after erasure, so the test errs only toward the copy |
| `Fd` | `porttype-word?`, `nt-i64` (`compile-front.chiral:41-48`, `:95`) | an fd | word, holds |
| `Sock`, `LSock` | the same | an fd (`lib/lowering/tal/sys.chiral:819`, "each returned fd word IS a Sock") | **word**. §4 refused them as "any other porttype", a safe program refused |
| `Clock`, `Timer`, `Env` | the same | one word, "an fd or handle token" (`compile-front.chiral:33-35`); no lowering makes one at `HEAD` | **word**, by the same set (⚑ *refused: no routine mints one at `1eff9b30`, so the reset table holds no row, §11, 2026-11-22*) |
| `Pool` | `nt-data "Pool"`, "a cell carrier" (`:39`) | a 24 B byte cell on the arena, A1 | **copy**, as a byte cell |
| `Backend` | `porttype-str?`, `nt-str` (`:56-58`, `:94`) | "IS its base URL string at runtime" (`erase.chiral:122`), a `Str` cell, possibly built inside the block | **copy**, as a byte cell. §4 refused it on the ground that it is a `Str`, which is what the copy row copies |
| `Pty`, `Secret` | none (`compile-front.chiral:95`, `:100`) | no lowering | refused, "a porttype" |
| an argument at an index parameter | `nt-word` whatever fills it (`term->ntalty-targs`, `:109-118`, the flag from `kind-flags`, `:62-78`) | erased | **no part of the key**; a variable there is not open |

Three rules follow, and the SPEC carries each.

1. **Porttypes by their carrier.** The word row reads `porttype-word?` and the copy row
   `porttype-str?`, the lowering's own closed sets, so the classifier keeps no third list (⚑ *`E383` deletes both sets; the classifier reads its own reset table, keyed by porttype name, a row per porttype whose minting routine is in the tree, `Pool` among them, §11, 2026-11-22*).
   `Pool` is named alone, because the tree has no carrier registry for an indexed porttype
   (`compile-front.chiral:52-54` defers one to `E123` §6). It is tested before the
   constructorless refusal: an indexed porttype loads as a data with no constructor, marked
   linear (`lib/surface/parse.chiral:785-794`), so §9.4's refusal would otherwise take it, and
   the original `is-enum` reading took it as a word. A data named `Pool` with constructors is
   ordinary data. A constructorless `Pool` holds a value only through the four pool crossings,
   whose `N70` rows pin `Pool`'s declaration (`enforcement-N70.md` §5 row 5), so the name test
   reads the port's cell. `E259`'s carriers are also constructorless and a frozen `Arr` is also a
   byte cell, and its payload holds element pointers, which is why they stay refused (§9.4).
2. **One routine for the byte cells.** `Str`, `Bytes`, `Backend` and `Pool` share one layout, a
   length word and a payload (`str->bytes` and `bytes->str` are the identity, §7 question 20), and
   none of their payloads holds an arena pointer. A generated `def` at `(Pool n)` or `Backend`
   cannot apply `bslice`, which is typed at `Bytes`, so the four copy through one textless row
   that slices the cell over its own length, and two routines for one layout would be the
   spurious split (`docs/definitions/splitting-law.md:19-24`).
3. **Indices are erased.** P4's `go` is polymorphic in `(0 n I64)`
   (`tools/bench/neuron-loop.sh:49`), so its block is at `(Pool n)` with `n` a variable, and the
   SPEC's "a `t-var` anywhere is an open type" refused it. An argument at a parameter whose kind
   is a value type lowers to `nt-word` whatever fills it, so the classifier instantiates it at
   `0`, keys the ground type without it, and reads an open type only at a type parameter. The
   growth test reads type parameters alone for the same reason, so a length-indexed type whose
   field is at `(- n 1)` is finite.

### 10.4 P4 under the copy row

P4's pool is made before the loop, and every tick hands the same cell back (10.1), so each
tick's result is an older cell. The first copy's window test leaves it, `t2` equals `t`, the
fill takes the block's own allocation, and the second copy's window is empty. The tick keeps
0 B, as P4 measured on the raw pair. What the copy row adds per tick is three cursor reads, two
calls that answer at the window test and two fills, one of them empty; that cost is unmeasured
until a compiler holds the pass, and the gate's row records it beside P4's 0.52 to 0.70 s.
Question 11's limit stands: a block returning the pool beside a word still keeps a 24 B cell a
tick.

### 10.5 Questions added

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 28 | Where does a pool's memory live? | RESOLVED, measured | a separate `memfd` mapping; the handle is a 24 B byte cell on the arena, A1. The copy row moves the cell and leaves the mapping |
| 29 | Which porttypes cross a reset? | RESOLVED | the lowering's carrier: `porttype-word?` as words, `porttype-str?` and `Pool` as byte cells, a porttype with no carrier refused, 10.3. ⚑ *Re-answered against `E383`, which deletes both sets: `scope-gen`'s reset table, `Fd`, `Sock` and `LSock` as words, `Backend` and `Pool` as byte cells, every porttype with no row refused, `Clock`, `Timer` and `Env` among them, question 32, §11, 2026-11-22* |
| 30 | At what quantity does `scope` take its block? | RESOLVED, measured | `1`. At `ω` a block consuming a linear value is refused at load, C1 |
| 31 | Does an index argument make a type open? | RESOLVED | no; it is erased, so the key and the growth test read type parameters alone, 10.3 rule 3 |

### 10.6 What moved, and the size

§4's word, copy and refused rows and its form line; §2's P4 row and pool route; §6's ledger row,
its refusal list and gate rows; §8.2's list of porttypes, where `Reap` is a data
(`lib/runtime/proc.chiral:36-37`). The SPEC's classifier, generator, rows, gate and mutants
follow. Size: `scope-gen.chiral` about 10 lines more for the carriers and the index rule,
`bytes.chiral` 5 for the byte-cell routine, `N70`'s leaf one row, the gate about 40 and five
roots. The SPEC's compiler-source line read 265 over parts summing to 315, so the whole is about
925 lines beside about 35 roots, against §9's 830.

**Drift read and not edited.** `docs/elements/ledger.md:173`, `E82`'s check names `Backend`
among its refusals and has no pool row; §6's ⚑ states the change, for `E82`'s step 3.

**Verdict: AMEND.** The shape holds and three classifier details were false. The element stays
minted; the SPEC returns to `draft` for its SPEC-level audit.

## 11. Revisited against `E383`, 2026-11-22

Trigger: `docs/arcs/parts/lowering-and-emit-LE80.md`, minted `E383` at `cc9e52d1` after its
DESIGN audit PASS at `cf41fc3b`. It deletes `porttype-word?` and `porttype-str?`
(`lib/lowering/compile-front.chiral:42-60` at `1eff9b30`), carries every nullary porttype as
`nt-data X nil` (its §5 row 1), and leaves to this section where the reset reads a porttype's
class (its §5 row 9). Read at `1eff9b30`; no probe ran. The claims it reaches are question 29,
10.3 rule 1 and its porttype rows, §4's three rows where they name porttypes, §8.2 item 2's
citation and §6's ledger row's refusal, each marked ⚑ in its own line. Nothing else moves: the
classifier reads `normalize A` at the kernel, where `E383` leaves a nullary porttype
`t-primty "X"` and an indexed one a constructorless `t-tcon`. Its Shape C changes
`term->ntalty` alone, and Shape D, which would have moved the kernel, was refused (LE80 §4, §5).

### 11.1 What decides the class

The reset needs one fact per porttype: whether the word a value carries is an integer, which
crosses in a register, or an arena byte cell, which the copy moves (10.3). `E383` makes the
floor type uniform on purpose, so the floor type no longer says it (LE80 §5 basis 3). The fact
belongs to whatever builds the word, *"whatever the minting routine builds"* (LE80 §2,
`docs/arcs/parts/lowering-and-emit-LE80.md:75-79`). At `1eff9b30`:

| porttype | the routine that mints it | the word | class |
|---|---|---|---|
| `Fd` | `adopt-fd` to `nb-id` over an `I64` (`lib/lowering/tal/erase.chiral:166`); ⚑ *2026-11-22, E82 SPEC audit: `open-rw` and `open-create` (`lib/lowering/tal/crossing-wraps.chiral:43-44`) return `I64`, not `Fd`, so the row rests on `adopt-fd` alone* | an fd | word |
| `Sock` | `socketpair`, `sock-connect`, `sock-accept`, `nb-sock-connect-in` (`crossing-wraps.chiral:49-50`, `:52-53`) | an fd | word |
| `LSock` | `sock-listen`, and `sock-accept`'s error arm (`:51-52`) | an fd | word |
| `Backend` | `backend-open` to `nb-id` over a `Str` (`erase.chiral:170`); `be-peek` (`:180`) | a `Str` cell | cell |
| `Pool n` | `pool-create` (`crossing-wraps.chiral:62`) | a 24 B byte cell, A1 | cell |
| `Clock`, `Timer`, `Env` | none: `time-mono`, `sleep-ms`, `env-view` and `env-open` have no routing row (`lib/ports/clock.port:32-39`) | nothing built | refused |
| `Pty` | none: `adopt-pty` has no row (`lib/ports/pty.port:36`) | nothing built | refused |
| `Secret` | none: `custody-executes/CU5` is open | nothing built | refused |
| every fixture atom, `Cap`, `ICap`, the indexed `Bld` | none | nothing built | refused |

Three sources were open.

- **The porttype's declaration**, `E123` §6's clause with a reset reading in place of a floor
  type. Refused. The declaration states existence and linearity and nothing else
  (`lib/ports/ports.chiral:3-5`), and the routine that builds the word does not read it (LE80
  §4 Shape B). A clause saying `word` over a routine that builds a cell is 10.1's `Pool`
  defect written by a program, a fence deciding on a fact the program supplies, which §8.2
  exists to refuse. It also costs a grammar clause and a `Sig` field in the check tier (LE80
  §4 Shape B's costs).
- **A field `E383` carries.** Refused. The field needs a source and there are two: the
  declaration, refused above, or a table in the compiler, below. `E383`'s packet gives a latom
  a kind-map entry of zero parameters and nothing more (LE80 §6), and its floor reading is
  uniform by design.
- **A reset table in `E82`.** Chosen. The class is a fact about compiler code, the routines
  `prim2lib-table` and `crossing-wraps` route to, so the compiler states it, beside the one
  pass that reads it. It is keyed by name as the deleted sets were, and §8.2 item 2's argument
  carries: a nullary porttype's value comes only from a routine whose `N70` row pins the
  declarations it names, so a program's own `(porttype Fd)` reaches a reset as an fd only
  through a pinned routine. FD-16 is the published shape: production compilers put a
  representation class at a named IR, and the compiler owns it (`records/findings.md:161-169`).

It is no third list. `E383` deletes the two sets, so the table is the one statement of the
class, and it is no copy of the floor carrier, which answers another question; the two already
differ at `Clock`, `Timer` and `Env`.

Two more were weighed. A column on each minting routine's `N70` row, so the table is a
projection of `E262`'s leaf, would stop a minting routine from landing without a class; a
missing row here is a refusal at compile, by name, so the column guards a failure that is
already loud, and costs a field on every minting row of another element's table. The copy arm
for every porttype, its window test leaving a word outside the arena, is unsound: the dup reads
a length word at any value inside the window, and nothing keeps an fd or a token out of the
arena's address range.

### 11.2 The rule, and what it changes

1. **A row per porttype whose minting routine is in the tree**, stating `word` or `cell` as
   that routine builds it. A porttype with no row is refused, *"a porttype"*. 10.3 rule 1's
   name test for `Pool` becomes the table's `Pool` row, read only at a constructorless
   `t-tcon`, so one table holds every porttype a reset carries; a data named `Pool` with
   constructors stays ordinary data.
2. **A row enters with its routine.** The element that lands a minting routine for a porttype
   adds the row in the same commit, or that porttype stays refused at a reset:
   `lowering-and-emit/LE84` for `Pty` and the clock caps, `custody-executes/CU5` for `Secret`.

| porttype | 10.3 | now |
|---|---|---|
| `Fd`, `Sock`, `LSock` | word | word |
| `Backend`, `Pool` | cell | cell |
| `Clock`, `Timer`, `Env` | word, by `porttype-word?` | **refused** |
| `Pty`, `Secret`, every fixture atom | refused | refused |

10.3 kept `Clock`, `Timer` and `Env` as words *"by the same set"* while no lowering made one. A
class with no routine under it is the assertion 10.1 caught, where `Pool`'s *"a mapping's base"*
was a cell. No compiled program moves: a block that yields one of the three meets erase's
*"prim not in native subset"* today (`erase.chiral:282`) and is now refused earlier, at the
porttype text. The SPEC's RP row gains `Env`.

### 11.3 The build order

`E82` no longer moves the two sets. Its leaf takes `kval-index?`, `kind-univ?` and `kind-flags`
alone (`compile-front.chiral:71-80`), and the sets stay where `E383` deletes them (LE80 §6
cites `:34-60`). Neither element then reads what the other changes: `E82`'s classifier reads the
kernel term and its own table, and `E383` rewrites the sets, the `t-primty` arm and `kmap-of`.
Neither waits on the other. The second to build rebases its `compile-front` hunk, one
`lib/` build at a time. `E383` is expected first, since `E82`'s step 0 stops until `E262`
builds, and `E262` reads `design` (`docs/elements/ledger.md:515`). Built first, `E82` holds its
table beside sets that answer the floor's question. Under `E383` a `Backend` slot is
`tt-data "Backend" nil`, so `scope dup`'s word answered into it is the downward move the SPEC's
§5 already owes a written cast, as into `tt-str` today.

### 11.4 Questions added

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 32 | Where does a porttype's reset class come from once `E383` deletes the lowering's sets? | RESOLVED | a table in `scope-gen` keyed by porttype name, a row per porttype whose minting routine is in the tree, `word` or `cell` as the routine builds it; no row, refused. 11.1, 11.2 |

Size: `scope-gen.chiral` about 12 lines more for the table, `carrier.chiral` about 11 moved
where 50 were, and the gate one row and one mutant, each inside an existing SPEC row.

Prior art: FD-16, above. A query of `records/findings.md` for `RuntimeRep`, `wired-in`,
`TysPrim` and `levity` finds no row. GHC's primitive types carry their runtime representation
in the compiler's wired-in definitions, not in a source declaration; that is the nearest
published form of the chosen source and it is unpinned, owed to a `research` run, blocking
nothing.

**Verdict: AMEND.** The shape holds. Question 29's source moves from the lowering's two sets to
`E82`'s own table, and `Clock`, `Timer` and `Env` leave the word row. No author question. The
SPEC returns to `draft` for its SPEC-level audit.
