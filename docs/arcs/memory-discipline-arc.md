---
node: arc-memory-discipline
layer: navigation
related: [arcs/README, goals/local-ai, goals/self-hosting, benchmarks/text-matcher-allocation, records/author-calls, records/memory-discipline, arcs/text-tools-arc, arcs/parts/lowering-and-emit-LE25, arcs/parts/memory-discipline-M8, decisions/decision-effect-facets, status-ledger, index]
status: current
updated: 2026-11-07
---

# Arc: the value-cell heap's discipline

- goals: [[goals/local-ai]], condition 1: "a gated multi-agent run executes end
  to end inside this tree." This arc decides whether that run survives its own
  allocation.
- goals: [[goals/enforcement]], condition 1: "Every class in [[bug-classes]] and
  every capability in [[status-ledger]] sits at ENFORCED, or its row says why it
  does not," through the [[bug-classes]] rows whose `owner` cell names this arc
  (`:45`, `:66`) or suggests it (`:48`). `M10` serves `:48`.
- reserved element block: `E81-E85`, already minted. Bands may overlap and are
  advisory ([[decisions/decision-lane-split]], ruled 2026-09-06)
- build-state authority: [[status-ledger]]
- checklist: [[records/memory-discipline]], prefix `MD`, opened 2026-09-29.

Opened 2026-09-06. The design has existed since 2026-08-05 in
`.planning/MEMORY-DISCIPLINE-ARC.md`, five slices deep with `E81` built, and it
held no tracked arc. `records/author-calls.md` carried it as "which arc owns the
allocation gap" with two arguable routes, when what it needed was an arc file.

## Why this arc exists

chirality has two heaps and only one has a discipline seam. The byte-`Pool` heap
is governed by `(memory linear|region)` profile clauses, which `E22` does not carry.
The value-cell heap is governed by nothing. Every constructor bumps `heapptr`
with no reclamation on any path a compiled program takes, so peak RSS equals
total bytes ever allocated where it should equal the live set.

[[arcs/transport-arc]] delivers the model call and this gap decides whether the
run survives it.

## What the tree already holds

| what | where | rung |
|---|---|---|
| the `Alloc` policy seam and `alloc-bump` | `E81`, built at `d6ad519` | IMPLEMENTED |
| the byte-`Pool` discipline it parallels | `lib/memory/mem-linear.chiral`, `(memory linear\|region)` | SEEDED, zero importers. ⚑ **This row read `E22` at IMPLEMENTED and §2 above said the discipline *"was built as `E22`"*, both corrected 2026-09-18.** `docs/elements/ledger.md:164` reads `design` and `docs/elements/catalog.md:128` reads *"bump arena only; region *types* deferred"*, so `E22` is the allocator, region types and GC-outside-TCB beyond the bump arena and carries neither profile clause. The clauses' home module has zero importers |
| `mem-region`, the only reclamation discipline in the tree | `lib/memory/` | SEEDED, zero importers |
| the `Mach` record-of-functions precedent the seam copies | `mach-x64`, `mach-listing` | ENFORCED |
| a linear write in place, over bytes only | `pool-write` at `lib/ports/pool.port:27`, and its checked form `mem-put-checked` at `lib/memory/mem-linear.chiral:26-28`. The pool is written in place, but each write takes a `Bytes` cell and each `pool-read` (`lib/ports/pool.port:30`) returns a fresh one, and the pool lives in the byte heap, so it holds no `I64` word and no boxed value | SEEDED |
| a write into a value-cell buffer | `bput-u8` at `lib/lowering/tal/bytes.chiral:603-610` returns a fresh `Bytes`, so every indexed write copies the whole buffer | none in place |

Four of the six modules under `lib/memory/` have zero importers, `mem-region`
included.

## What is missing, and its structure

`E81` gave allocation a discipline dimension over the `Mach` seam. The four
slices above it each add one discipline, and the last composes them.

| group | owns |
|---|---|
| `seam` | the policy record and the bump default. Built |
| `discipline` | region, reuse and destination-passing, one slice each |
| `compose` | per-phase and per-runtime selection by profile |

### The edge that runs against the order

`compose` reaches back into `seam`: a profile selecting `{ISA} x {discipline}`
independently is what `E81` was shaped for, so the last slice is the one that
proves the first was right.

## REQUIREMENTS

1. **Peak is bounded at a scope the program names: what a reset keeps plus what is allocated after it.** Today it is the total ever allocated.
   Observed as `prog/prose-lint.prog` run to completion over the default scope with peak RSS below this box's memory. A program with no scope to reset keeps today's peak, and a peak equal to the live set needs a per-object free, which no row here holds. ⚑ **This read *"Peak is the live set"*, observed on *"the default-scope projection"*, corrected 2026-10-31, MD-06.** FD-145 (`records/findings.md:4708`) finds no pinned system reaching the live set statically for a general program, and `M2`, `M3` and `M4` each reach less. The words appear in no goal, decision or ruling on memory. [[goals/local-ai]] claims a run that survives its allocation, and that claim stands. ⚑ **This read *"which no row here holds"*, corrected 2026-11-07, MD-13.** The author's reclamation ruling of 2026-10-03, queue row CI21 (`.planning/DISPATCH-QUEUE.md:629`), names a per-object free that is static: a value of a linear type is freed or reused in place at its last use, `M3`'s, with no count and no collector. A value of any other type is still reclaimed only in bulk.
2. **A discipline is selected by profile**, per phase and per runtime, and the
   seam is erased at compile time by `specialize-singletons`.
3. **The reclamation discipline in the tree is reached.** `mem-region` has zero
   importers today.
4. **Every `Alloc` instance reaches a target through `Mach` fields alone, on every conforming `Mach`.** The discipline is ISA-agnostic, and ISA-specific allocation assembly stays in `Mach` primitives. Observed as `E268`'s grid: `emit-core` through the `listing` `Mach` under `alloc-growing` and `alloc-fixed`, one golden per cell, over every `TInstr` that reaches an `Alloc` hook, `E82`'s region mark and exit among them. `x64`, the one `Mach` that runs, carries the discipline under `E82`'s native gate, and a second executing target adds a column.
   ⚑ **This read *"One `alloc-region` runs on every backend"*, corrected 2026-11-08, MD-15.** One backend runs (`docs/arcs/parts/memory-discipline-M7.md:49-53`), and `alloc-region` is `E82`'s reset placed in the `renter` and `rexit` hooks of both shipped instances (`docs/elements/specs/E82-alloc-region-named-scope-reset-SPEC.md:131`), so no one instance is the subject. The second instruction set has no arc, and `M7` defers it to `crypto-primitives/K13` (`docs/arcs/parts/memory-discipline-M7.md:298`).
5. **A buffer is written in place.** One mechanism gives an indexed write that
   mutates in place and an indexed read that lowers to one load, over a handle
   tagged with its region, for every element type a consumer names: a byte for `M4`'s emit
   buffer, an `I64` word for [[arcs/text-tools-arc]] P2, P3 and P5, and a boxed
   value for `lowering-and-emit/LE25`'s id-keyed tables. Observed as a write
   whose cost does not grow with the buffer's length. ⚑ **This read *"under a
   linear binder"*, corrected 2026-09-30.** Under the author's seal ruling a
   linear handle makes every read hand the buffer back in a fresh cell, and a
   region-tagged handle inside the seal returns the value alone.
6. **A pure body uses a buffer.** A block that allocates, writes, reads and
   freezes a buffer inside a seal has a pure type, and no handle leaves the
   seal, bare or inside a closure. Observed as a `->` def calling the seal
   checking, and a returned handle and a returned closure over one each refused.

## Roster

Eleven rows. `M10` opened 2026-10-01 from the full-enforcement cascade, and `M11` 2026-10-31 from `M10`'s design audit. ⚑ **Thirteen since 2026-11-07:** `M12` and `M13` opened from CI21, in the table appended at the end of this file so no cited line moves (MD-13).

| row | what | group | kind | origin | req | state | element |
|---|---|---|---|---|---|---|---|
| `memory-discipline/M1` | the `Alloc` policy seam and `alloc-bump`: the discipline dimension over the `Mach` seam, threaded orthogonally so a profile selects ISA and discipline independently | seam | primitive | new | 2 | built | `E81` |
| `memory-discipline/M2` | `alloc-region`: a scope the program names, a phase or a loop body, runs in a region reset at its boundary, so peak inside it is what it inherits plus what it allocates. ⚑ **This read *"phases run in regions reset at their boundaries, so peak becomes the max-phase live set"*, corrected 2026-10-31, MD-06.** A phase with no reclamation inside peaks at inherited plus allocated (FD-145 §9). Self-compile allocates 110.4, 134.0 and 155.2 MB across `compile-front`, `back-program` and `emit-elf-m`, so two resets reach 155.2 MB plus survivors against 450 MB today, and the survivors are unmeasured. That compile already fits this box, so the row's measured subject is a driver loop: `do-path` in `prog/prose-lint.prog` returns a scalar, and its largest path alone peaks at 661 MB against a whole scope projected at 14.4 GB. `M9`'s seal frees nothing (`docs/arcs/parts/memory-discipline-M9.md:274-281`), so this reset belongs to this row. Its design names each scope's survivor route from FD-145 §6, measures the survivors, and owes the two statements at `M9.md:372-373`. ⚑ **Widened 2026-10-01: a cell handed out after a reset keeps the zero contract** (`lib/lowering/x64/mach.chiral:649-655`). A reset hands back bytes an earlier phase wrote, and `x-bnw` bumps and stores the length only (`lib/lowering/tal/bytes.chiral:773`), so the discipline zeroes what it reuses or the payload reads stale, by a fill proportional to the high-water mark or by a syscall and a refault per page (FD-145 §7). `M10`'s gate is this row's | discipline | law | new | 1 | specced | `E82` |
| `memory-discipline/M3` | `alloc-reuse`: a drop at a linear or unique binder whose branch builds a same-size constructor writes that constructor over the dropped cell, and each paired drop is one bump saved. ⚑ **This read *"FBIP: a linear drop becomes an in-place reuse, and the map churn goes"*, corrected 2026-10-31, MD-06.** Sharing defeats the pairing, and Perceus's authors name scoped environments as where sharing lives (FD-145 §3). `(1 name` binders stand at 1 against 1,001 `def` lines in `lib/lowering`, 1 against 222 in `lib/surface`, 6 against 342 in `lib/typing` and 0 against 41 in `lib/text`, so the churn goes only after those binders change, and its share of the compile is unmeasured. Koka's flat `no-opt` peak is taken over an allocator that takes every drop back, so it does not price this row: a drop with no partner is lost here, and no pinned source measures reuse with no free. Its design owes a uniqueness route, a stated space property and a measured pairing rate. ⚑ **Widened 2026-10-01: a reused cell keeps the zero contract** (`lib/lowering/x64/mach.chiral:649-655`). Reuse hands a constructor the dropped cell's bytes, so every byte the new value does not write reads zero. `M10`'s gate is this row's. ⚑ **Widened 2026-11-07 and reopened to `open`, MD-13: CI21 (`.planning/DISPATCH-QUEUE.md:629`) makes this row canonical reclamation for linear values, freed or reused in place at their last use, decided statically, with no count and no collector.** A drop with no partner returns its cell to a free list of its size inside its own region, so the row owes the free as well as the reuse. The licence is a value of a linear type (`docs/arcs/parts/memory-discipline-M3.md` L9, L13) or a kernel uniqueness judgment. A `1` binder is not one (L2, L3, L5). The design's close assumed option (a) at `records/author-calls.md:749`, and CI21 refuses both of that call's options | discipline | law | new | 1 | designed | `E83` |
| `memory-discipline/M4` | `alloc-dps`: the emit buffer written through `M8`'s byte buffer, so emit's allocation is linear in the output at a stated constant below today's. ⚑ **This read *"a destination-passing emit buffer written through `M8`'s byte buffer, and `nb-bcat`'s quadratic goes"*, corrected 2026-10-31, MD-06.** Shaikhha's destination needs the callee's result size at the call, and its named limit is a size that depends on data (FD-145 §4). Emit's output size is known only by emitting, so capacity comes from doubling or a size pass, and its design settles which. The promoted compiler's emit allocates 85 to 100 B per ELF byte from 53,624 B to 1,606,008 B of output, 1.18x over 30x, so no quadratic measures there and `docs/elements/catalog.md:334` is stale on it. The gate at `.planning/MEMORY-DISCIPLINE-ARC.md:94`, *"emit peak flat in output size"*, cannot hold, since the buffer holds the output ⚑ **2026-11-07, `records/author-calls.md:751` and MD-14.** `E84` is the sized byte builder, a total primitive: a linear builder with the cursor in its type, sealed only when the cursor reaches the declared length or at the cursor, a failed allocation answered as a value, every byte proven in range, and Shard 1 of `docs/banks/attack-position.md` answered class by class (`docs/arcs/parts/memory-discipline-M4.md` §10). It serves emit and the five `bcat` sites. Computed bytes wait on `checker-core/CK36`. | discipline | law | new | 1 | specced | `E84` |
| `memory-discipline/M5` | compose and grade: per-phase and per-runtime profile composition, with an optional static size bound from `E38`, homed at `enforcement/N30`. ⚑ **2026-10-31, MD-06: per-phase selection has no published precedent.** rustc frees at exit, Zig frees per analysis unit through an allocator argument, and MLKit's configurations are whole-program (FD-145 §5 and its bearing). The rustc precedent at `.planning/MEMORY-DISCIPLINE-ARC.md:60` is refuted there. This row's design states what a per-phase profile constrains beyond a per-program one, or records its refusal. ⚑ **The size bound read *"optional"*; since 2026-11-07 it is `M13`'s, MD-13.** CI21 bounds each long-lived region by the cost grade, so the bound is no longer an option of this row's composition | compose | law | connect | 2 | designed | `E85` |
| `memory-discipline/M6` | `mem-region` is reached, or it moves to SEEDED with the reason. It is the only reclamation discipline in the tree and nothing imports it | discipline | tool | connect | 3 | designed | `unminted` |
| `memory-discipline/M7` | one `alloc-region` runs on every backend, with ISA-specific allocation assembly left in `Mach` primitives | discipline | tool | new | 4 | specced | `E268` |
| `memory-discipline/M8` | the region-indexed buffer: one mechanism, an in-place indexed write and a one-load indexed read, carrying bytes, 16-bit slots (⚑ added 2026-10-31, MD-05), `I64` words and boxed values, with the index bounded the way `mem-put-checked` bounds an offset. The handle is unrestricted and tagged with its region `s`; every operation is `=>` and names `s` in its effect; a read returns the value alone; the buffer is frozen before `M9`'s seal returns. ⚑ **This row read *"under a linear binder"* and stood at `designed`, corrected 2026-09-30.** A linear handle is what made the read allocate a result cell per read (`docs/arcs/parts/memory-discipline-M8.md:264-282`), and the author ruled the seal first with this row over it ([[records/author-calls]]). **Blocking condition**: `M9` | seam | primitive | new | 5 | specced | `E259` |
| `memory-discipline/M9` | the sandboxed seal, in the shape of `runST`: a rank-2 block `(=> (0 s Region) … A)` whose operations on a region-`s` handle name `s` in their effect, so the result type and every escaping closure's type name `s` and scoping refuses them, and a seal rule that removes the region-`s` entries from the block's row and no others, which makes the block pure. The kernel takes the rank-2 block and refuses a result naming `s` today (`docs/arcs/parts/memory-discipline-M8.md:218-237`, S1, S2); the arrow is one bit (`lib/surface/syntax.chiral:12`), so a block calling an unrelated `=>` extern checks (S3) and a closure over the handle escapes (S4, S15). The region entry and the discharge rule are this row. **Blocking condition**: the Pi's effect-row seat with its row-variable seat (`docs/decisions/decision-effect-facets.md:77-83`), which is `E39`'s, at `design` and homed on `enforcement/N25` by the author's ruling of 2026-09-30 (`records/homing-triage.md:117`); and the call-level membrane `E171`, built (`docs/elements/ledger.md:121`). ⚑ *This read `E171` at `design`; the ledger has read `built` since 2026-09-30 (`d47f5ce`), so `E39`'s seat is the one blocking condition left.* Each is complete on its own and serves consumers beyond this row, so neither is rostered here. **Design question**, carried from `docs/arcs/parts/enforcement-N26.md:265`: whether the seal is a kernel rule or a trusted `->` extern, since a `->` def that applies its `=>` block is refused today. This row's design settles it. Its design owes the pinned soundness argument for `runST` and for region-carrying effects | seam | law | new | 6 | built | `E258` |
| `memory-discipline/M10` | the zero contract pinned: a fresh cell reads zero in every byte nobody wrote, under every `Alloc` policy the seam selects. The contract is stated at `lib/lowering/x64/mach.chiral:649-655` and names `test_native` as its pin, which was cut with the Python oracle, so nothing reddens if a fresh payload reads stale. Today it holds by construction: `x-bnw` stores the length only (`lib/lowering/tal/bytes.chiral:773`) and the arena is fresh anonymous pages that no cell reuses. [[bug-classes]] `:48` (uninitialized read) and obligation P1.l (`:277`). **Wanted**: a gate phase with fixtures reading unwritten payload from a fresh cell, inside the 256 KiB the entry stub commits and past an arena growth, each answering zero, and a mutant that fills a fresh payload with a nonzero byte and reddens it. `M2` and `M3` each pass it under their own policy. **Blocking condition**: none measured | seam | tool | new | 1 | built | `E255` |
| `memory-discipline/M11` | a growth sized by need rounds its target to a page. `nb-arena-grow`'s need arm publishes an unaligned `heapend`, so the next growth fails and the program exits 2 with no message: any program allocating a cell past the commit stops. The defect is in `E90`, the S2 growth, and its shape is forced, so the design is the measurement at `docs/arcs/parts/memory-discipline-M10.md:112-122` and question 7 | discipline | law | new | 1 | direct | `unminted` |

### Coverage

Every requirement is served: 1 by M2, M3, M4, M10, M11, M12 and M13; 2 by M1 and M5; 3 by M6; 4 by
M7; 5 by M8; 6 by M9. Every row serves one. `M8` builds on `M9`. `M4` builds on `M8`, and so do
[[arcs/text-tools-arc]] P2, P3 and P5 and `lowering-and-emit/LE25`. `M2` and `M3` keep the zero contract `M10` pins, so `M10` is their gate and builds first. `M5` and `M6` are `connect`: `E38`'s grading and
`mem-region` are built and nothing reaches either.

## Resume state

⚑ **2026-10-01: RESCOPE. The full-enforcement cascade folds in: `M10` opens to
pin the zero contract, `M2` and `M3` widen to keep it, `M9`'s preconditions
move to the ledger's states, and the goal line adds [[goals/enforcement]]
condition 1.** Trigger: queue row FE5, its memory-discipline half
(`.planning/DISPATCH-QUEUE.md:117`); the [[bug-classes]] rows naming this arc
(`:45`, `:48`, `:66`, `:104`, `:107`); items 53 and 57 of
[[arcs/enforcement-arc]]'s 2026-10-01 disposition (`c150aa6`). Each item is
settled one way: (a) a row here holds it, (a′) it widens one, (b) a new row
here, (c) another arc or stage owns it, (d) an author call.

| # | item | source | way | where |
|---|---|---|---|---|
| 1 | a pin on the zero contract | FE5 | b | `M10`. The contract at `x64/mach.chiral:649-655` names `test_native`, which no longer exists |
| 2 | uninitialized read, unrostered | `bug-classes:48` | b | `M10` |
| 3 | `M2` keeps the contract across a reset | `bug-classes:48` | a′ | `M2` ⚑ |
| 4 | `M3` keeps the contract across a reuse | `bug-classes:48` | a′ | `M3` ⚑ |
| 5 | aliasing, the discipline half | `bug-classes:45` | a | `M6`, `M8`, `M9` |
| 6 | aliasing, cell R: closure capture and `adopt-fd` | `bug-classes:45` | c | `checker-core/CK20`; `tool-authority/TA6` |
| 7 | unbounded allocation, the bound consumed | `bug-classes:66` | a | `M5`; its `E38` now names `enforcement/N30` |
| 8 | unbounded allocation, cell J, cost in the type | `bug-classes:66` | c | `enforcement/N30` (`E38`) |
| 9 | data races | `bug-classes:104` | c | queue FE9, the concurrency `arc-open` |
| 10 | memory ordering | `bug-classes:107` | c | queue FE9 |
| 11 | `M9` reads `E39` homed by nobody | item 53, `N25:331` | a | `M9` has read `enforcement/N25` since `d465f67`. Its `E171` read `design` and is ⚑ to `built` |
| 12 | `M9`'s seal: kernel rule or trusted extern | item 57, `N26:265` | a | `M9`'s design question, carried in its row and left open |

**Owed outside this run's write surface.** §REQUIREMENTS states no zero
contract, and `M10` sits under requirement 1 until a seventh requirement says
it. The comment at `lib/lowering/x64/mach.chiral:655` names `test_native` as
its pin. [[bug-classes]] `:48`, `:66` and `:104` read `unrostered` or "held by
no arc" where `M10` and `enforcement/N30` hold them. The 2026-09-30 entry below
reads `E39` and `E171` unhomed. [[records/memory-discipline]] MD-04 carries the
run. **Next**: `element-design` on `M10`, which nothing blocks, ahead of `M9`.

⚑ **2026-09-30: the seal joins the roster as `M9`, and `M8` stands over it.** The author ruled the buffer effectful and a `runST`-shaped seal its own item, then asked whether `M8` should be held complete without the seal. It should not: under the seal the handle is region-tagged and a read returns the value alone, so the linear-read fork is gone. `M8`'s design re-runs over a region-indexed handle. `MD-03` in [[records/memory-discipline]] holds the reasoning. **Next: `M9`, `element-design`**, whose preconditions `E39`'s row seat and `E171` are unhomed.

⚑ **2026-09-29: `M8` joins the roster.** The in-place indexed write had no row, and `M4`'s element `E84` names only the emit buffer. The author ruled on 2026-09-29 that the write is built properly and `LE25` over it ([[records/author-calls]]). **Next: `M8`, `element-design`.** `LE25`'s mint waits on that design. `MD-01` in [[records/memory-discipline]] holds the reasoning.

⚑ **2026-09-06: opened.** The design was five slices deep in `.planning/MEMORY-DISCIPLINE-ARC.md` since 2026-08-05 with `E81` built and no tracked arc. **Next: `M2`, `alloc-region`**, the slice the dependency graph puts first above the seam.
`E81` is built at `d6ad519` and `M2` is next, the slice the dependency graph
puts first above the seam. `.planning/MEMORY-DISCIPLINE-ARC.md` holds the
per-slice design, its gates and its sizes, and is the authority for how each
slice is cut.

The projection this arc exists to close: **~6.3 GB at the default scope against
3.85 GB with no swap**, after `9f46c6c` already cut peak 58.0%.
[[benchmarks/text-matcher-allocation]] holds the measurement, taken 2026-09-02
at `c23947e`.

⚑ **2026-10-31: the unit lane's neuron loop is a named consumer, with a worked example.** [[benchmarks/neuron-loop-allocation]] measures one update through `Pool` at exactly 56 B and 43x `gcc -O2`, and maps each cost to its row. It leaves four things for this arc: `M8`'s design disagrees with its row (A1, a `revisit` owed before the mint); no slot width below a word (G1); state that outlives `M9`'s seal, with no thaw (G2); a region handle reached from two threads (G3). Its section 6 gives `M8` an exact check: `rmw` at 0 B per update.

⚑ **2026-10-31: `M3`'s widening of 2026-10-01 binds less than it reads.** `M10`'s design and its audit (`docs/arcs/parts/memory-discipline-M10.md` §5 question 3) measure that every byte of a value cell is written at `lib/lowering/x64/mach.chiral:524`, so a reused value cell has no unwritten byte to read stale. The zero contract reached `M3` only through `M8`'s `buf-drop`, and MD-05 removed that operation, so `M3`'s design settles whether the widening binds anything at all.

⚑ **2026-10-31: RESCOPE against FD-145 (`records/findings.md:4708`), MD-06.** Requirement 1 and rows `M2` to `M5` are corrected in place, and no row opens. The projection at `:164-167` reads stale on every term:

| subject | measured at `e8607b9a` |
|---|---|
| `:164`'s ~6.3 GB | `prog/prose-lint.prog` over 545 files and 8,142,676 B, projected and never run (`docs/decisions/decision-lane-split.md:357-359`). [[benchmarks/text-matcher-allocation]] holds 14.12 GB for that scope and no 6.3. The program has no phases, so no phase reset closes it |
| `:165`'s 3.85 GB | this box reads 8.35 GB `MemTotal`, no swap |
| self-compile, the 12 GB of `.planning/MEMORY-DISCIPLINE-ARC.md:18` | **450 MB peak RSS**, 399.6 MB heap, 1.14 s, byte-identical to the promoted binary. It fits with no reclamation, so `E82`'s A4 unblock has no subject |
| `prog/prose-lint.prog` today, 879 files and 18,448,496 B | 780 B per input byte across rungs of 0.5, 1 and 2 MB, projecting 14.4 GB. Unrun |
| one neuron update on `M8` | allocates nothing, so [[benchmarks/neuron-loop-allocation]] is a consumer this arc serves with no reclamation (`:120` there) |

**Stack allocation stays out of this roster.** `emitted-speed/X1` to `X3` own the non-escaping value that never becomes a cell, with candidate `A73`, since that arc owns whether `ti-cona` is emitted (`docs/arcs/emitted-speed-arc.md:96-98`). A cell that stays a cell in the frame is residency by the same line, `A79` is its unrostered analysis, and no census here measures its share. FD-145's 90% is MLKit's figure. **FD-145 §9 reads the scalar-result loop as `M9`'s seal; the seal frees nothing, so that reset is `M2`'s.**

**Owed outside this run's write surface.** `docs/goals/local-ai.md:147`; `docs/elements/catalog.md:323-325`, `:332-335`; `.planning/MEMORY-DISCIPLINE-ARC.md:18`, `:36-42`, `:60`, `:92`, `:94`, `:99-101`; `docs/arcs/emitted-speed-arc.md:89`; `tools/README.md:23`, since `tools/prose-lint/prose-lint.sh` no longer calls the program. **Next**: `element-design` on `M2`, after `M10` builds.

⚑ **2026-10-31: `M10` and `M11` built, on a green suite.** `tools/test/run-tests.sh` reads 721 passed, 0 failed, 96 roots, gate PASSED, with phase 56 at 20 passed. Two earlier runs read reds that passed alone, and a cgroup diagnosis is out on why. **Next:** `M2`'s design audit once its forward is pinned. `E39`, `M9` and `M8` wait on the author at `records/author-calls.md:745` to `:749`. `M3` to `M7` are undesigned.

⚑ **2026-10-31: where this arc stands at the end of the first wave.** Built: `M10` as `E255`, `M11`. Designed and audited BLOCKED, each on a named call: `M2` (`records/author-calls.md:750`), `M3` (`:749`), `M4` (`:751`). Designed, audit held for the calls: `M9` (`:745`, `:747`), `M8` (MD-05, on `M9`). `E39` at `enforcement/N25` is blocked on `:745` and `:746`. **Next, on the author's rulings:** re-audit `N25`, mint and SPEC `E39`; audit `M9` then `M8`; mint `E82`. `M5`, `M6` and `M7` stay undesigned until `M2` settles. Owed and homeless: `PRB-123`, `PRB-124`, `PRB-126`, `PRB-127`, the `bcat` accumulators at `lib/lowering/compile-all.chiral:47-52`, the static nullary cell, and three copy edits saving 94,912 KiB on self-compile.

⚑ **2026-11-01: the floor under `M9` and `M8` is being re-tested.** `enforcement/N25` was designed without reading the ruling at `records/author-calls.md:603`, so `:745` is held and `E39`'s place is open ([[records/enforcement-arc]] EN-60). `N56` to `N61` hold the effect definition thread. Resume from that revisit's verdict. ⚑ **2026-11-06:** the revisit returned (EN-61) and the author ruled on it (EN-62). `E39` is built first as a cut-down set carrying region entries under their own `Region` kind, and a bare `=>` covers the regions in scope. The order is `enforcement/N63`, then `N25`'s re-audit, SPEC and build with `N61`, then `M9`, then `M8`.

⚑ **2026-11-07: where the memory work stands, resume here.** Built: `E39` (the effect row's first build), `E256` (closure dispatch), `E258` (the seal). Building: `E259` (the buffer, Phase 61 carries the neuron loop's 0 B per update). Audited SPECs waiting to build, in order: `E257` (the run's cgroup, after `E259`), `E82` (`M2`, after `enforcement/N70` and `E259`). Designed and audited, unminted until other sessions commit their edits to the catalog, ledger and enforcement arc: `enforcement/N70` (the type table), `emitted-speed/X1`, `X2`, `X3`, `memory-discipline/M7`. Designed, audit owed: `emitted-speed/X13` (research running), `X14` (audit running). Blocked on the author: `M3` (`records/author-calls.md:749`, per-object free), `M4` (`:751`, one sized byte builder for emit and the five `bcat` sites, recommended), `M5` (the `(memory …)` clause's words), `M6` (retire `mem-region`, recommended); the vetoes on `N70` as its own row and on `emitted-speed` requirement 8. Findings rows FD-153, FD-155 and FD-156 sit uncommitted in `records/findings.md` between another session's FD-152 and FD-154; their pins are committed. Owed: a problems row for lowering reading an out-of-range variable silently (MD-11), and Phase 60's row P rebuilt.

## Roster, rows added 2026-11-07, CI21's static half

The author ruled reclamation fully static on 2026-10-03, queue row CI21
(`.planning/DISPATCH-QUEUE.md:629`): no runtime collector and no reference counts. The row
names `M2`, `M3`, `M9` and `M10` for its ruled half. Its reading of *"dynamic through careful
static"*, the session's and open to the author's veto, adds three things: a checked transfer
at a phase boundary, region polymorphism, and each long-lived region bounded by the cost grade.
MD-13 holds the run.

| row | what | group | kind | origin | req | state | element |
|---|---|---|---|---|---|---|---|
| `memory-discipline/M12` | region polymorphism over the value-cell heap: a def that builds a value cell takes the region it allocates into as a `(0 r Region)` parameter, Tofte and Talpin's explicit region polymorphism (`TOFTETALPIN97:296-297`, `RRRETRO:134-136`), so one function serves a phase's region and a longer-lived one, and a value outliving its phase moves into a region a type names. The buffer handle has this today: every `M8` operation and `M9`'s `ticks` are generic in `(0 s Region)` (`docs/arcs/parts/memory-discipline-M9.md:335`), over `E39`'s `Region` kind, built. A value cell carries no region (`docs/arcs/parts/memory-discipline-M3.md:196`), and `M2` refused this form for its own subject as Shape C, at the price of a region in the type of every allocating def against 1,001 `(def` lines in `lib/lowering` (`docs/arcs/parts/memory-discipline-M2.md:196-204`). Its design settles inference against annotation, polymorphic recursion in regions (`RRRETRO:149-156`), FD-90's limit that every pinned space-bound system is first-order (`records/findings.md:3534`, queue `NG2`), and whether it takes the region half of `E22` or `E41` or mints. ⚑ **Ruled 2026-11-17, `records/author-calls.md:761`: it takes `E22`, whose SPEC is rewritten from this row's design.** The region class has no home (`records/homing-triage.md:259-261`; `substrate-floor/SU15`, `SU16`), so a claim on either element is the author's. **Blocking condition**: `M2` built, since its copy is the transfer this row generalises | discipline | law | new | 1 | open | `unminted` |
| `memory-discipline/M13` | each long-lived region's size bounded by `enforcement/N30`'s heap grade (`E38`), peak live cells with release (queue row CI17, `.planning/DISPATCH-QUEUE.md:621`), so a region whose bound exceeds its grade is refused at compile time. That is the space leak the MLKit found by profiling and answered with a collector (`RRRETRO:420-421`, `:596-598`), which CI21 rules out. A refused overfull region is published twice, both over sizes the programmer writes, Hughes and Pareto 1999 and Spegion 2025, and Safe infers per-region bounds and refuses nothing (`records/findings.md:3532`). No pinned source infers a region's bound and refuses an overflow (queue `NG1`), and none pairs a seal with a size bound (`NG12`). This row takes the size bound `M5` carried as optional. Its design settles what a long-lived region is beyond the unscoped program heap, and what a region the inference cannot bound gets: CI21 says refused, and CI17 marks an unbounded term and counts it as residue. ⚑ **Ruled 2026-11-17, `records/author-calls.md:762`: a declared capacity checked at run time that traps through the bounds class's routine, listed in a census residue, and discharged at compile time where the grade proves it.** ⚑ **That check is `enforcement/N76`'s guard, this row its first consumer (2026-11-18).** **Blocking condition**: `N30`'s design, running in parallel; research `NG1` first | compose | law | new | 1 | open | `unminted` |
| `memory-discipline/M14` | `Hbuf`'s 16-bit writes and fills proven in range: `hbuf-put` and the `hbuf-new`/`hbuf-grow` fill take an unrefined `I64` and mask it to the slot (`lib/memory/buf.chiral:6`, `:51`, `:53`), the 16-bit form of what `E84` closes for bytes (PRB-142). Its position is `docs/banks/attack-position.md` Shard 1's truncation class | discipline | law | connect | 5 | specced | `E288` |

**Where each part of CI21 lands.**

| CI21 says | lands on | what is left |
|---|---|---|
| linear values freed or reused in place at their last use | `M3`, widened and reopened to `open` | the free as well as the reuse; the licence a linear type or a kernel uniqueness judgment |
| phase-scoped values in regions freed whole under the seal | `M2` (`E82`) and `M9` (`E258`) | `E82`'s `scope` and `E258`'s `seal` are two externs, and no row yet types a phase by `M9`'s `s` (`docs/arcs/parts/memory-discipline-M9.md:370-374`). `M12` is where that typing would land |
| freed secret data zeroed or sealed by its label | `M2`'s reset zeroes every byte it frees (`docs/arcs/parts/memory-discipline-M2.md:176-181`), whatever its label; `M10` is built | a cell on `M3`'s free list holds its bytes until reused, so `M3`'s design owes zeroing on free for a secret label. Charging it to steps is queue `NG5`, with CI17 |
| a checked transfer at the phase boundary | `M2`, `E82`'s copy: chosen by the result type, a word in a register and a first-order value by the double copy with Cheney's forward, a closure or an unknown porttype refused (`docs/arcs/parts/memory-discipline-M2.md:193`, `:232`; FD-146, `records/findings.md:4833`) | a transfer into a named region other than the enclosing scope, `M12`; its bound, `M13` (queue `NG3`) |
| region polymorphism | `M9` and `M8` for the buffer handle, built and building | the value-cell heap, `M12` |
| each long-lived region bounded by the cost grade | `M13` | `M5` loses the optional bound |

⚑ **2026-11-07: RESCOPE against CI21, MD-13.** `M3` widens to the static free and reopens to
`open`, since its design closed on option (a) at `records/author-calls.md:749` and CI21, ruled
28 days before that call opened, refuses both of its options. `M12` and `M13` open. CI21 was
cited by no arc, design or register row before this run; FD-90 alone read it. **Next**:
`element-design` on `M3` from its §8; research `NG1` ahead of `M13`'s design; `M12` after `M2`
builds. Owed outside this run's surface: `records/author-calls.md:749` is the author's to mark
answered; `substrate-floor/SU15` (`docs/arcs/substrate-floor-arc.md:200`) still names *"a
collector outside the TCB"*, which CI21 refuses.

**Reclamation's ruling, recorded.** The author ruled on 2026-10-03, queue row CI21 (`.planning/DISPATCH-QUEUE.md:629`): *"dynamimc through careful static is the most faithful description of what we'd do. So basically a but fancy"*. Canonical reclamation is fully static, with no runtime collector and no reference counts: linear values freed or reused in place at their last use (`M3`, `E83`), phase-scoped values in regions freed whole (`M2`, `M9`), freed bytes zeroed (`M2`, `M3`). `E83`'s free compares a cell's address with the current scope mark at run time to pick the list a cell joins, never to decide whether it is live, on `E82`'s precedent; the author keeps a veto on it and on zeroing every freed cell regardless of label (`docs/arcs/parts/memory-discipline-M3.md` §9, §10).

## Roster, rows added 2026-11-08

Appended here so no cited line above moves.

| row | what | group | kind | origin | req | state | element |
|---|---|---|---|---|---|---|---|
| `memory-discipline/M15` | the refined surface over the pool's raw reads and writes: `pool-read`, `pool-write` and `shrednet/SN4`'s `pool-view-read` (a read-only `PoolView` a peer filled, so offsets it wrote are peer-chosen and a fatal bounds arm lets any peer end the receiver) with offset and length refined against the pool's size, so a literal or provable access is checked at compile, the way `mem-put-checked` sits over `pool-write`. `E267`'s SPEC audit found that a refinement on the raw extern alone refuses every computed length the kernel cannot prove (`lib/typing/kernel.chiral:1636-1648` has no run-time fallback), so the raw extern keeps its run-time arms (negative length, a wrapping sum: PRB-180, PRB-181) and this row adds the compile-time half above it. Shard 6 of `docs/banks/attack-position.md` applies | pool | law | new | 1 | open | |
| `memory-discipline/M17` | the arena's fresh pages populated when they are committed, not faulted one at a time: `nb-arena-commit` (`lib/lowering/tal/sys.chiral:125-165`) publishes a new committed end and every page of it then takes its own page fault at first touch, measured at 0.120 to 0.135 s of a 0.484 s median run spent in the kernel faulting 578 MB of fresh arena (`docs/benchmarks/crypto-kernel-allocation.md:216`, row D6 of `docs/benchmarks/OPT-CANDIDATES-2026-09.md`), and `sys` time 28% of the suite's wall clock (`docs/benchmarks/test-suite-wall-clock.md:54-57`). The commit asks the kernel for the pages in bulk (`MAP_POPULATE` on the commit mapping, or `madvise(MADV_POPULATE_WRITE)`, with `MADV_HUGEPAGE` where transparent huge pages cut the fault count 512-fold), under the zero contract `M10` pins and `M11`'s page rounding; the gate reads the fault column E282's tracer already prints. Opened 2026-11-08 at the author's direction to build the highest-value optimizations first | discipline | law | new | 1 | specced | `E305` |
| `memory-discipline/M16` | a buffer the kernel writes is a mutable cell type, never `Bytes`: `nb-poll`, `nb-sys-getdents64` and `nb-sys-wait4` let the kernel write into a caller's cell typed as immutable `Bytes`, and literals are interned, so passing the literal `"00000000"` to `nb-poll` and printing it again reads `000000 \0` (PRB-195, measured by `emitted-speed/X16`'s design). An immutable value mutated through a shared copy; it blocks `X16`'s sharing. `PRB-177` covers only the overrun of the same calls; `enforcement/N70`'s extern table carries the types | pool | law | new | 1 | specced | `E298` |
| `memory-discipline/M18` | the 24 known-key externs that `E259` and `E258` put in `.chiral` files answer the raw-layer rule (`docs/decisions/decision-program-kinds.md`, `records/author-calls.md:551`, `E335`): `lib/memory/buf.chiral:41-69` (23, `E259`) and `lib/memory/seal.chiral:18` (1, `E258`) declare externs in a `.chiral`, which the rule allows only in a `.port`. Both landed after the 2026-10-02 ruling and neither SPEC cites it (PRB-227). **Wanted**: each moved to a `.port` its module imports, or named in `E335`'s residue file with the reason the compiler's own primitive sits there and this row as its owner. | buffer | law | new | 1 | open | `unminted` |
