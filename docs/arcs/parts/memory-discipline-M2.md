---
row: memory-discipline/M2
arc: memory-discipline
title: alloc-region, a named scope reset at its boundary
kind: law
origin: new
req: 1
status: draft
updated: 2026-10-31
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
| the pass seat before closure conversion | `lib/lowering/compile-front.chiral:494`, with the first-order test `data-has-fn` at `specialize-singleton.chiral:54` | ENFORCED | every compile. `M9`'s `seal-erase` is designed for the same seat (`docs/arcs/parts/memory-discipline-M9.md:389`) |
| the zero contract | stated at `lib/lowering/x64/mach.chiral:649-652`, gated as phase 56 at `tools/test/run-tests.sh:403` | ENFORCED, on a tree mid-build | `prog/zero-subject.chiral`, `tools/test/zero-contract.sh` |
| a profile refusing a crossing the program calls | `xw-instr` at `lib/lowering/compile-emit.chiral:232`, rule H8 at `:201-202` | ENFORCED | any `(profile …)` source |

### The row's numbers, re-run

| claim | read | result |
|---|---|---|
| self-compile peak (MD-06) | `os.wait4` over the promoted compiler, twice | 439,900 KiB, `cmp` identical. Holds |
| `docs/elements/catalog.md` alone peaks at 661 MB | one process per path, largest child | 645,928 KiB. Holds |
| the default scope projects 14.4 GB | the total, read with `heap-allocated` per path | **15,015 MB allocated**, over 880 paths and 18,469,766 B. The projection runs 4% low |
| the box | `MemTotal` | 8,153,320 kB |
| the `.planning/MEMORY-DISCIPLINE-ARC.md:92` gate, "low-GB" | P5 below | 224 MB. Stale, with the 12 GB at `:18` that it rests on |
| `:116`, `E82` reuses `E22` and `E41` for a typed tier | §5 question 4 | Not taken |
| `:113-115`, a cross-discipline differential | §5 question 8 | Its output half stands. Its "bounded by live-set" half fell at MD-06 |

### What a reset reaches: probes

The stand-in: two stubs beside `nb-heap-allocated`, `mark` returning `heapptr`, and `reset`
zeroing `[mark, heapptr)` with `rep stosq` and storing `mark`. Two crossings name them, and
a scratch compiler built from that source compiles each subject.

| # | subject | no scope | with the scope |
|---|---|---|---|
| P1 | `prog/prose-lint.prog`, default scope, a reset around each `do-path` (`prog/prose-lint.prog:228`, `:238`) | unrun, 15,015 MB | **662,052 KiB, 678 MB, exit 0.** 26.9 to 37.7 s under a running gate. 1,635 rows and `TOTAL 24757`, `cmp` identical to 880 separate processes |
| P2 | P1 with a further reset per check, around `count-pat` | | 561,572 KiB, rows identical |
| P3 | what P1's peak is made of | | 16,588,136 B inherited (the path list) plus 655,323,696 B for the largest path |
| P4 | `neuron-loop`'s `rmw`, 4,000,000 ticks, block returning `(Pool n)` | 224,000,000 B, 218,880 KiB | **0 B, about 8,000 KiB.** Same final pool sum, 458,752. Wall 0.52 to 0.70 s against 0.56 to 0.60 s |
| P5 | self-compile, a scope around `compile-front` and one around `back-program`, surviving through P6's copy | 446,944 KiB on the same source | **219,176 KiB, 224 MB.** Stage 2 `cmp`s equal to stage 3 and to the no-scope compiler's output; `paren-audit`'s ELF equal. Wall 1.18 s against 1.16 s. 16,384 B more compiler |

P4 needs a remark. The subject at `tools/bench/neuron-loop.sh:54-64` threads `acc` through
the loop, and a block returning both the pool and a word needs a cell. That cell is 24 B per
tick, so it stays and the heap grows. P4 moves the sink to one sum over the pool after the
loop, which is the `docs/benchmarks/neuron-loop-allocation.md:209` row with its bound met and
its subject changed.

### The survivors, measured

A walker typed by the blob's own `(data …)` forms, reading `/proc/PID/mem` while the
compiler blocks at each join of `lib/lowering/compile-all.chiral:20-34`. A tag out of range
would raise, and none did.

| join | allocated by the phase | reachable, unique | unfolded | cells | function fields | literals |
|---|---|---|---|---|---|---|
| `compile-front`, self-compile | 110,500,544 B | **3,289,872 B, 3.0%** | 3,486,464 B | 167,944 | 0 | 136 |
| `back-program`, self-compile | 134,208,736 B | **3,310,976 B, 2.5%** | 3,313,376 B | 149,639 | 0 | 1,034 |
| `compile-front`, `paren-audit` | 111,819,664 B | 3,320,576 B | 3,517,472 B | 169,523 | 0 | 143 |
| `back-program`, `paren-audit` | 134,541,848 B | 3,342,048 B | 3,344,448 B | 151,018 | 0 | 1,049 |

The two-reset heap is therefore 155.2 MB plus 3.3 MB. P5's 224 MB adds the stack and the
image, about 51 MB in the promoted run (`450 MB` against `399.6 MB`), and about 15 MB this run
did not attribute. No discipline in this arc touches the stack.

**P6, the copy that ran in P5.** Generated by a script from the same forms: 31 ground types,
65 lines of surface `case` rebuilding every constructor, run twice. It held no window test
and no forward (§4 Shape B adds both), so P5 exercises the double copy and the reset, and
the window and forward are unrun.

### What can hold a pointer into a reset span

| route | reads | closes how |
|---|---|---|
| the result | | the type, §4 |
| a register or frame of a caller | a caller is older and holds only what it held before the call | nothing to close, while cells are immutable |
| an older cell | `x-alo-fields` writes a value cell once, at allocation (`lib/lowering/x64/mach.chiral:497`, `:524`). `bput-u8` returns a fresh cell (`lib/lowering/tal/bytes.chiral:610`). A grep of `(extern` for `put`, `bptr`, `cell`, `ptr`, `poke`, `peek` finds `put` and `be-peek` alone | absent today |
| a pool | `pool-write` copies bytes into a `memfd` mapping (`lib/lowering/tal/sys.chiral`, `nb-pool-create`), outside the arena | no pointer crosses |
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
(`PRB-124`) records for a closure. A fence alone does not stop the sibling: `:1728`
(`PRB-123`) has a program redeclare a known extern at a false type and compile, so any name
this row lowers has its type fixed at load.

**The prior art.** FD-145 §6 (`records/findings.md:4708`) leaves three routes: refuse the
reset, name the older region at every write, copy at the boundary. MLKit holds the first and
the third, with `resetRegions` and double copying, whose cost it states as proportional to
the generation. FD-62 (`:1964`) has `letregion` as the one seal that frees, and only because
every allocation names its region. FD-143 (`:4594`) has a trusted primitive of checked type
as sufficient. FD-145 §7 has Go's `MADV_DONTNEED` as the one reset keeping a zero contract.
A grep of `records/findings.md` for `cheney`, `forwarding pointer` and `compact region` finds
one unrelated row at `:4095` and FD-145 §10 naming GHC's compact regions unfetched. So the
forward below stands on no pin, and that research is owed (§5 question 13).

## 3. The delta

1. Nothing calls `renter` or `rexit`, and both are nil. Reclaiming has no TAL form.
2. No surface form names a scope, and nothing states what may leave one.
3. A copy at a boundary has no generator. A cell has no size word and a word has no tag
   (`docs/benchmarks/text-matcher-allocation.md:56-58`), so only a type can walk a value, and
   the types are gone by `ndata` (`lib/lowering/lowspec.chiral:56-70`).
4. The contract's sentence now says "an Alloc policy that hands back used bytes owes the zeros
   itself" (`lib/lowering/x64/mach.chiral:649-652`). This row is that policy, and phase 56 holds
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
  `(=> (0 A (type 0)) (=> Unit A) A)`. Its type is fixed at load, and the raw names under it
  are unwritable, so a redeclaration in `PRB-123`'s form is refused. A pass at
  `lib/lowering/compile-front.chiral:494`, before closure conversion where types remain,
  places a literal block's body between the marks and classifies `A` at its ground type:

  | `A` is | reset does | because |
  |---|---|---|
  | `I64`, an enum (`lib/lowering/tal/erase.chiral:73-75`), `Pool`, `Fd` | zero the span, restore the cursor | a word. `Pool` is a mapping's base (P4) and `Fd` an integer |
  | `Str`, `Bytes`, first-order data | the double copy below | one generated `def` per ground type, 31 for the compiler's two phases |
  | an arrow at any depth, an open type variable, any other porttype, a block held in a variable | **refused at compile, named** | a closure's environment has no type here, a variable hides `PRB-124`'s case, and `Backend` is a `Str` at run time (`erase.chiral:121-122`) |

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
  each of P5's joins, with no wall-clock move over 1.16 s. A word block costs one fill and
  nothing else. Peak inside a scope is what it inherits, plus what it allocates, plus its
  survivors once more during the first copy.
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

- **Chosen:** Shape B, because it is the one form in which §2's dangling read does not
  compile and both scope kinds the row names run. Its parts constrain each other: the zero
  sequence depends on the copy's span, and the copy's bound depends on the window and the
  forward.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | What is a survivor and how does it cross? | RESOLVED | What the result type carries. A word crosses in a register, and a first-order value by the double copy. Everything else is refused. FD-145 §6's first and third routes, chosen by type. Measured at 3.0% and 2.5% of a phase |
| 2 | Which scopes? | RESOLVED | `do-path` in `prog/prose-lint.prog:228`, one line, and P1 meets requirement 1. `compile-front` and `back-program` at `lib/lowering/compile-all.chiral:20`, `:23`, two lines, as P5, and the compiler's self-reproduction is then the copy's strongest gate. No third, since `emit-elf-m`'s result is followed by exit. `rmw` per tick, as P4 |
| 3 | `M9.md:372-373` and `M8` question 8 | RESOLVED, with one statement narrowed | **No value crosses a reset uncopied:** §4's table. **A boxed value outliving a reset:** a block is a bare `=>`, and under `M9`'s option (a) a bare `=>` parameter does not cover `st s` (`docs/arcs/parts/memory-discipline-M9.md:303-304`, `:364`), so no handle enters a scope and `M8`'s write cannot reach an older buffer. Until `E39` holds that seat, no handle exists, since `M8` waits on `M9` and `M9` on `E39`. `M8`'s gate owes the refusal fixture. **"No reset falls inside a live block"** reads wider than the hazard, and this design states what holds: a reset takes back only what its own block allocated, a seal open across it allocated before the mark, and a seal opened inside it closes inside it. So a scope inside a live block is sound, and wrapping a seal in a scope is how `M9.md:280-281`'s buffers come back |
| 4 | `E41` | RESOLVED | `E41` owns this only under a type-level phase (`docs/arcs/parts/memory-discipline-M9.md:373-374`), and this shape holds none. Its subject stays offset and bounds (`docs/elements/catalog.md:171`). `E82`'s catalog clause reusing it goes, §6 |
| 5 | The zero contract across a reset | RESOLVED | **Every byte at or above the cursor reads zero**, restored by a fill of the block's own span at each reset. The fill runs over `[m, t)`, so it costs per byte allocated, once. That corrects the roster's "proportional to the high-water mark". Fill beats `MADV_DONTNEED` here, 6.74 s to 7.16 s with four times the faults, and the peak does not differ. Go's route gives pages back between resets, and no consumer here asks for that |
| 6 | How `M2` takes `E255`'s gate | RESOLVED | Phase 56 stays green untouched, because `alo-cell`, `alo-bytes` and `x-gbnw` do not change. `M2` adds its own phase, numbered by `tools/test/run-tests.sh:349-352`, with a subject in `prog/zero-subject.chiral`'s form. It dirties, releases, re-allocates, and reads a payload and its padding (`docs/arcs/parts/memory-discipline-M10.md:252`), inside the commit and past a growth, under both instances. Mutants: no fill (measured: 165), a fill of the cell's length alone (`alloc-rewind-zero.chiral`'s defect), a fill skipping `[t,t2)`. The statement at `lib/lowering/x64/mach.chiral:649-652` gains the invariant above |
| 7 | What requirement 2 asks here | RESOLVED, `M5` keeping its own | **No second fn-bearing instance.** `specialize-singleton.chiral:78-84` refuses two in a blob, and the blob holding the instance is the compiler's own, so a separate `alloc-region` could not sit beside `alloc-growing`. The hooks go into both existing instances. `alloc-region` names those hooks, and the name of the arm a program reaches by naming a scope. A program naming no scope keeps its peak |
| 8 | What `M5` gets from this | RESOLVED | The profile's port set admits or refuses `scope` by H8, already enforced. Per-scope choice is program text. A differential is available: an overlay with `rexit` nil changes no output and restores the peak, so output agreement is checkable, and P1's `cmp` is its first run. `M5` keeps per-runtime selection, the mapping from the `(memory …)` clause (`lib/surface/parse.chiral:939`), and its stated refusal or constraint on per-phase profiles |
| 9 | `M7`, every backend | DEFERRED(`memory-discipline/M7`) | `renter` and `rexit` compose two new `Mach` primitives, a cursor read and a span zero, so the discipline stays ISA-free. x64 is built here, and `mach-listing` gets the same fields empty |
| 10 | `alo-drop`, `mem-region` | DEFERRED(`memory-discipline/M3`, `memory-discipline/M6`) | Neither is touched |
| 11 | A tail loop with a cell of state | RESOLVED, as a limit | Each iteration leaves its survivor, 24 B in `rmw`, so a reset per tick does not bound that loop. `P4` bounds it by leaving a word. No consumer names a loop form, and this row adds none. A nested outer scope bounds the rest |
| 12 | A checkpoint inside a seal, `M9.md:345` | DEFERRED(`memory-discipline/M8`) | `M9` hands 32 MB per checkpoint to `M2`. A scope cannot wrap `buf-snapshot`, whose row names `st s`, so that copy stays. A write straight from the buffer to a crossing needs no `Arr`, which is `M8`'s table |
| 13 | Prior art still owed | Research, returned | The copy-once forward, Cheney's, and sharing kept across a boundary copy, GHC's compact regions (FD-145 §10). The design measures its own bound and rests on no pin for it. A pin contradicting the bound is a `revisit` |
| 14 | A `->` def holding a scope | RESOLVED, as a limit | `scope` is `=>`, because it moves machine state, as `lib/ports/process.port:20-35` argues for its neighbour. `prose-lint`'s callers are `=>` and `compile-front` is `->` (`lib/lowering/compile-front.chiral:487`), so `compile-all` holds the phase scope, which is `=>` at `lib/lowering/compile-all.chiral:18` |
| 15 | Threads, and a raise through a scope | DEFERRED(`E26`, `docs/arcs/concurrency-arc.md:223-225`) | One cursor assumes one thread, and the concurrency census holds that seam. A raise past a scope leaves the cursor where it stands, which keeps garbage and dangles nothing. A continuation captured inside and resumed after the reset is `E26`'s to refuse, with `M9`'s obligation 2 |
| 16 | The stack | Out of scope | About 51 MB of the self-compile, `docs/benchmarks/OPT-CANDIDATES-2026-09.md:210` |

**What this design assumes on the open author question, whether a per-object free is owed.**
It assumes none exists and asks for none. Peak inside a scope stays total allocation in that
scope, and P1's 655 MB path rests on it. The design answers nothing further. A later per-object
free would meet this row at one place, the invariant of question 5: a recycled cell sits below
the cursor and reads what it last held, so that discipline owes its own zero.

No NEEDS-AUTHOR.

## 6. The mint packet

- **Elements:** none minted. `E82` is the one element: the reset, the fence, the copy and
  the zero constrain each other. The SPEC can cut it into commits, word fence first.
- **Band:** `E81-E85`, already minted (`docs/arcs/memory-discipline-arc.md`, reserved block).
- **Catalog row, replacing `docs/elements/catalog.md:332`:**
  `| E82 | **`alloc-region`: a named scope reset at its boundary.** One known-key extern `scope`, its type fixed at load, whose literal block is placed between a cursor read and a reset by a pass before closure conversion. The result type decides what leaves: a word crosses alone, a first-order value crosses by a generated double copy with a window and a forward, and an arrow, an open variable or an unlisted porttype is refused. `renter` and `rexit` go into both `Alloc` instances, and each reset zeroes its span, so every byte at or above the cursor reads zero. Peak inside a scope is inherited plus allocated plus survivors. `prog/prose-lint.prog` runs its default scope at 678 MB against 15,015 MB allocated, and self-compile at 224 MB against 450 MB | value heap reclaims nothing; `renter` and `rexit` have no caller | MLKit `resetRegions` and double copying, Go `MADV_DONTNEED` as the rejected zero (`PAPER`/`IMPL`), FD-145 §6, §7 | SH |`
- **Ledger row, replacing `docs/elements/ledger.md:173`:**
  `| E82 | alloc-region | design | `alloc-region`: a named scope reset at its boundary. Check: a gate phase with `prose-lint` over the default scope below `MemTotal`, rows equal to one process per path; word, `Str`, tree and shared-DAG survivors reading back whole; a result naming a literal or an older cell left in place; refusals for an arrow, a variable block, an open type, `Backend`, a redeclared `scope` and a raw name; zero rows after a reset and after a copy under both instances, with phase 56 unchanged; a mutant per fill, per window and per forward; the `nil rexit` differential; BUILD RULE `C1 == C2` with both compiler phases scoped | `memory-discipline/M2` | SH |`
- **Size:** about 14 files and 650 lines, with the compiler moving and a promotion owed, and
  `tools/test/apply-word.sh:147`'s pin moving with it.
  - `lib/lowering/upper/scope-erase.chiral` about 120: the walk on `sp-rw`'s 20 lines
    (`lib/lowering/upper/specialize-singleton.chiral:125-145`, per `M9`'s count), a classifier
    of 25, a generator of 70 against the script's 30 Python lines and 31 ground types of P6.
  - `lib/memory/scope.chiral` about 10. `lib/module/loader.chiral` about 20, beside
    `load-extern-honest` at `:464`.
  - Two `TInstr` arms: `lib/lowering/tal/ir.chiral` 2, and `lib/lowering/mach/emit-core.chiral`
    6, at the three sites `ti-bptr` holds (`:59`, `:124`, `:168`). `lib/lowering/mach/mach.chiral`
    2 fields, `lib/lowering/x64/mach.chiral` about 25 including the clobber row at `:1443`,
    `mach-listing` 2. `lib/lowering/tal/sys.chiral` about 25 for the window and forward routines.
    `lib/memory/alloc.chiral`, `alloc-growing.chiral`, `alloc-fixed.chiral` about 6, with no
    caller to break when a hook's arity moves.
  - `prog/prose-lint.prog` 1, `lib/lowering/compile-all.chiral` 2.
  - A gate of about 400 lines: `E255`'s came in at 425 against a design estimate of 280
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
