---
row: memory-discipline/M8
arc: memory-discipline
title: the region-indexed buffer
kind: primitive
origin: new
req: 5, 1
status: draft
updated: 2026-11-06
---

# memory-discipline/M8: the region-indexed buffer

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** one buffer mechanism over an unrestricted handle tagged with its
  region `s` (`docs/arcs/memory-discipline-arc.md:107`): an indexed write mutates
  in place, an indexed read lowers to one load and returns the value alone, the
  index is proven in `[0, n)` the way `mem-put-checked` proves an offset, and the
  element is a byte, a 16-bit slot, an `I64` word or a boxed value, by carrier name. ⚑ This row was titled *"the linear indexed buffer"* with a linear handle until 2026-10-31, when `docs/arcs/parts/memory-discipline-M9.md:396` moved it. §7 holds what that and the unit lane add.
- **Serves:** requirement 5 of [[arcs/memory-discipline-arc]], *"A buffer is
  written in place ... Observed as a write whose cost does not grow with the
  buffer's length."* It bears on requirement 1 through `M4`: the emit buffer's
  quadratic copy is allocation the live set never needed.
- **Goal:** [[goals/local-ai]], condition 1.
- **Consumers, each served by this one mechanism:** `memory-discipline/M4`
  (`E84`), the emit byte builder; [[arcs/text-tools-arc]] P2 and P3, `I64` DP
  rows and Myers's V vectors (`docs/arcs/text-tools-arc.md:142-176`, FD-56 item
  (k)); P5, a transition table read in one load (FD-56 item (i));
  `lowering-and-emit/LE25`'s id-keyed dense tables of boxed `TalSig`s ⚑ *(audit: a clause printed twice, removed)*
  (`docs/arcs/parts/lowering-and-emit-LE25.md:198-205`); and the unit lane, every state vector, weight array and trace array (`docs/benchmarks/neuron-loop-allocation.md:184-186`). ⚑ *Audit: an agent-tier citation dropped; the benchmark carries the claim.*

## 2. What the tree holds

Measured 2026-09-30 at HEAD `990923d` plus the working tree. ⚑ Re-measured 2026-10-31 at `212493d0` where this row's reach moved, with the probes in §7. `lib/lowering/tal/sys.chiral` held a live uncommitted edit that day, so a function there is cited by name, at the line it stood at in that tree and at `212493d0`. ⚑ That edit landed at `e8607b9a`, so the edited-tree lines are the ones at HEAD `5896a9aa`: `nb-pool-read-t` at `:1177`. ⚑ *Audit 2026-11-06 at `2dd7ca90`, whose `lib/` is `9bb5f96c`'s (`E39` step 2): the lines that moved since are marked in their rows, §8.*

- **Bank:** [[banks/memory]]. Its shard for this row is the linear
  `(Pool n)` with its capacity in the type and `mem-put-checked` as the checked
  write. [[banks/erasure]] shard F supplies the fact that settles element width
  below: every non-arrow value is one word at the lowering type level.

| what exists | where | rung | reached by |
|---|---|---|---|
| a type-indexed linear porttype | `(porttype Pool (n I64))`, `lib/ports/pool.port:13`; the indexed form loads as an empty data with the index params, marked linear, `lib/surface/parse.chiral:697-705` | ENFORCED (linearity) | `lib/protocol/grid.chiral:22-27`, E111's cell store |
| an in-place linear write, bytes only | `pool-write`, `lib/ports/pool.port:27`, crossing to `nb-pool-write` (`lib/lowering/tal/crossing-wraps.chiral:51`), a runtime bounds check then `nb-copy` into `base+off` (`nb-pool-write-t`, `lib/lowering/tal/sys.chiral:1143` in the edited tree, `:1137` at `212493d0`). Each write takes a `Bytes` cell as its source | IMPLEMENTED | `lib/protocol/grid.chiral:176` |
| a linear read that allocates | `pool-read`, `lib/ports/pool.port:30`, returns `PoolReadR` (`:19`); `nb-pool-read` builds a fresh byte cell and a two-field result cell per read, `ti-bnew` and `ti-cona` in `nb-pool-read-t`, `lib/lowering/tal/sys.chiral:1177` in the edited tree, `:1171` at `212493d0` | IMPLEMENTED | `lib/protocol/grid.chiral:194` |
| the pool's allocation | memfd, ftruncate, mmap per `pool-create`, `nb-pool-create-t`, `lib/lowering/tal/sys.chiral:1087` in the edited tree, `:1081` at `212493d0`. A syscall triple and page granularity per buffer | IMPLEMENTED | E111 |
| the checked write | `mem-put-checked`, `lib/memory/mem-linear.chiral:26-28`, index `(refine I64 (>= 0) (< n))` against the erased capacity; the raw `mem-put` beside it (`:15-16`) keeps the runtime check for offsets the fragment cannot prove (`:24-25`) | SEEDED, zero importers | nothing |
| the refinement procedure | `lib/typing/refine.chiral`, conjunction of atoms over a constant or a bare in-scope variable, path-sensitive through `narrow-branch` (`lib/typing/kernel.chiral:483`, `:1279`) and `ctx-narrow` (`:1468`); `docs/definitions/status-ledger.md:189` places it SEEDED, no phase exercising it. ⚑ *Audit: `ctx-narrow` stood at `:1455` at `990923d`, not `:1468`; at `2dd7ca90` `narrow-branch` is `:502` and `:1432` and `ctx-narrow` `:1608`. The ledger moved the row to IMPLEMENTED on 2026-10-01, Phase 30 refusing `jg-refine-unproved` on two literals (`docs/definitions/status-ledger.md:223`)* | SEEDED ⚑ *IMPLEMENTED* | the kernel |
| linearity by type | `is-linear`, `lib/typing/kernel.chiral:325-330`, reads the `latoms`/`ldatas` registries; `docs/definitions/status-ledger.md:162` ⚑ *`:199` today, and `is-linear` at `lib/typing/kernel.chiral:335-340` at `2dd7ca90`* | ENFORCED | every binder rule |
| the linear-result rule | E159, `lib/module/loader.chiral:445-476`: an extern whose result is a linear porttype must carry a `=>` arrow on its spine (`docs/elements/ledger.md:306`) ⚑ *At `2dd7ca90` the rule is `lib/module/loader.chiral:450-494` and its row `docs/elements/ledger.md:307`.* ⚑ This row's carrier is no porttype, so E159 no longer reaches it | ENFORCED | every extern load |
| a byte write into a value cell | `bput-u8`, `lib/lowering/tal/bytes.chiral:603-619`, rebuilds prefix, byte and suffix through two `bcat`s (`:619`) | IMPLEMENTED | every caller of `bput-u8` |
| word access over bytes | `nb-get-u64` (`lib/lowering/tal/bytes.chiral:484`) and `nb-put-u64` (`:558`) compose a word from single-byte `ti-bget`/`ti-bput`; a word read is several loads | IMPLEMENTED | `lib/lowering/tal/sys.chiral` |
| the TAL byte face | `i-bnew`/`i-bget`/`i-bput`, `lib/lowering/tal/ssa.chiral:31-33`; `ti-bnew`/`ti-bget`/`ti-bput`, `lib/lowering/tal/ir.chiral:26-28`; surface `bget` erases inline to one `n-bget`, `lib/lowering/tal/erase.chiral:163-166` | ENFORCED | every compiled program |
| the Mach byte face | `bnw`, `bgt`, `bpt` fields, `lib/lowering/mach/mach.chiral:42-44`; x64 `x-bgt` is one `movzx`, `lib/lowering/x64/mach.chiral:703-707`; `lib/lowering/listing/mach.chiral` is the second instance. **No field loads or stores a word at a dynamic index**: `fld` (`mach.chiral:39`) takes a static field index | ENFORCED | `lib/lowering/mach/emit-core.chiral:164-165` |
| the uniform erased word | `tt-word`, `lib/lowering/tal/ssa.chiral:17-21`, one word for an `I64`, a `Str`, a `Bytes` or a boxed pointer; [[decisions/decision-erased-word-level]] | built | the lowering |
| the allocation seam | `Alloc` with `bytes` and `adrop`, `lib/memory/alloc.chiral:18-24` | built (`E81`) | the emitter |
| `Str` carries no index | `(t-primty (n Str))`, `lib/surface/syntax.chiral:29` (⚑ *`:33` at `2dd7ca90`*); `enforcement/N18` (`docs/arcs/enforcement-arc.md:549`, ⚑ *`:572` today*) is the row that gives the byte floor a bound | open | |

**Probes, 2026-09-30, `bin/chirality check` over scratch sources.** ⚑ Probes 4 to 6 measured the linear stand-in this design held then. They stand as facts about a linear handle, and §7 probes the handle this design has now.

1. `(porttype Buf (A (type 0)) (n I64))` loads: an indexed porttype takes a
   type parameter beside a value index. So does `(data Got ((A (type 0)) (n
   I64)) (got (x A) (1 b (Buf A n))))`.
2. `buf-put I64 4 b 3 7` against `(refine I64 (>= 0) (< n))` checks OK; index
   `4` is refused, `cannot prove refinement`.
3. A loop guarded by `(<i i 0)` then `(<i i n)` with `n` bound at `w` checks OK;
   the same loop with the lower guard dropped is refused, `cannot prove
   refinement`. The fragment proves a guarded computed index today.
4. Using the buffer twice is refused, `linear binder usage mismatch`.
5. An extern `buf-new` returning `(Buf A n)` through `->` alone is refused by
   E159: *"a minted capability must cross (`=>`), else it is never tracked at
   q1"*.
6. An extern returning `Got` through `->` loads, and the kernel still tracks its
   result at q1: `let`-binding and dropping it is refused `linear binder usage
   mismatch`, dropping its buffer field is refused `field binder usage
   mismatch`. So a linear result of a `->` application **is** tracked, and
   E159's stated premise holds only as a rule about capability mints.
7. A `->` def taking and returning `(1 b (Buf I64 4))` that calls a `=>`
   `buf-put` checks OK today, because the membrane is carried and refused
   nowhere (`docs/elements/ledger.md:121`, E171 at `design`). ⚑ `E171` reads `built`, and `docs/arcs/parts/memory-discipline-M9.md:82` measures the refusal.

**What this settles about the questions put to this row.** The `Pool` fails the
row three ways: its write consumes a `Bytes` cell, its read allocates two cells,
and it holds bytes only. The TAL and Mach floors hold a byte face and no word
face. ⚑ This also read that the linear binder reaches a runtime buffer. The row's
handle is unrestricted now, so that reach is the `Pool`'s alone.

## 3. The delta

1. **A carrier allocated from the value heap.** The `Pool` allocates by syscall
   and holds bytes. A buffer of words, 16-bit slots or boxed values, allocated
   through `Alloc`'s `bytes`, does not exist.
2. **A slot face at a dynamic index.** Two TAL instructions and two `Mach`
   fields over one closed width sum, a load and a store at `8 + 8i` or `8 + 2i`
   past the cell header, with their checker, interpreter, erase and emit arms. A
   word read is several loads today. ⚑ *Audit: `Bbuf` keeps the byte face, `i-bget` and `i-bput`, whose store the TAL checker types with no freshness rule (`lib/lowering/tal/check.chiral:217`); the new sum's widths are 16 and 64.*
3. **A write that takes the element.** `pool-write` copies a `Bytes` source per
   write. The buffer's write takes the element value and stores it.
4. **A read that allocates nothing.** Every linear read in the tree returns its
   handle inside a fresh cell. Over an unrestricted handle a read returns the value alone, one load. §5 question 2, dissolved.
5. **Frozen reads.** LE25's tables and P5's table are written once and then read
   many times across passes. The O(1) freeze into an unrestricted array with a
   one-load read is the seal's last act (`docs/arcs/parts/memory-discipline-M9.md:313-321`),
   `buf-snapshot` copies for a checkpoint inside a block, and for bytes the frozen
   form is the existing `Bytes` with `bget`.
6. **Growth.** `M4`'s builder does not know its final length. A grow that copies
   into a larger buffer gives amortized O(1) appends. The old handle stays valid and goes stale.
7. **The arrow the primitives carry.** ⚑ Ruled 2026-09-30: `=>` on every
   primitive, E159 unchanged, and purity for a pure consumer comes from a
   separate seal. This item read: E159 forces `=>` on every primitive that
   returns the buffer (probe 5). P2 and P3 are stated pure (`->`,
   `docs/arcs/text-tools-arc.md:148`); once E171 lands, a `->` body cannot call
   them. §5 question 1.

**Verdict:** a real delta. ⚑ Items 8 to 10, added by the seal and the unit lane, are in §7.

## 4. The shapes

### Shape A: extend the `Pool`
- **Form:** add `pool-put-u8`, `pool-put-word` and `pool-get-word` crossings over
  the existing `(Pool n)`.
- **Costs:** a memfd, ftruncate and mmap per buffer (`sys.chiral:1011-1013`, ⚑ *`:1084-1086` at `2dd7ca90`*),
  page granularity for a 64-entry V vector, and every operation `=>`.
- **Forbids:** typed elements. The pool is an untyped byte mapping, so a boxed
  `TalSig` read back is an `I64` that a cast would have to re-type, which the
  tree has no sound form for. It fails LE25.

### Shape B: three carriers, one per element
- **Form:** `ByteBuf`, `WordBuf`, `BoxBuf A`, each with its own primitives.
- **Costs:** three sets of primitives, and a word buffer and a boxed buffer
  that lower identically, since both elements are one `tt-word`.
- **Forbids:** code generic over the element. P3's `diff` is generic in `A`
  (`docs/arcs/text-tools-arc.md:164`). It is two mechanisms where the lowering
  has one.

### Shape C: one carrier `(Buf A n)` of word slots for every `A`, bytes included
- **Form:** one element per word; a byte buffer is `(Buf I64 n)` holding values
  below 256.
- **Costs:** eight bytes per byte. `M4`'s emit buffer for a 1,188,216-byte
  `bin/chirality-bin` becomes about 9.5 MB, and freezing it to `Bytes` costs a
  packing copy.
- **Forbids:** nothing wanted, and it works against requirement 1, whose subject
  is peak memory.

### Shape D: element width as a type index read at lowering
- **Form:** `(Buf A n)` with the slot width chosen from `A` when the call lowers.
- **Costs:** the lowering sees `A` erased. A generic body lowers once, with `A`
  at `tt-word` ([[decisions/decision-erased-word-level]]), so the width would
  have to come from a runtime header tag, a branch per access.
- **Forbids:** one load per read. It fails requirement 5. ⚑ Re-tested 2026-10-31 against `E245` and `E247`, and it stays fallen: §7 G1.

### Shape E: slot width by carrier name, one word carrier for every `A`
- **Form:** `(Buf s A n)`, `n` one-word slots, for every `A`: `I64` and boxed
  values share it because both are one word. `(Bbuf s n)`, `n` byte slots, and
  `(Hbuf s n)`, `n` 16-bit slots, each an ordinary `[len][payload]` byte cell with `I64` elements.
  All three are unrestricted indexed `data` with no constructor, from one module, tagged with region `s`. They
  share the index type `(refine I64 (>= 0) (< n))`, allocate through `Alloc`'s
  `bytes`, and freeze in O(1) only as the seal's last act: `Bbuf` to `Bytes`, `Hbuf` to `(Harr n)`, `Buf` to `(Arr A n)` read by `arr-get`.
  Width is fixed by the carrier's name, which the lowering reads, so every
  access is one load or one store. ⚑ This shape read *"one linear discipline, two slot widths"*, over linear porttypes with a callable O(1) freeze.
- **Costs:** three carrier names. A new slot face on the TAL and `Mach` floors.
- **Forbids:** a byte buffer of boxed values, which no consumer names, and a
  width chosen by a generic body, which the erased lowering cannot honour.

## 5. The call

- **Chosen:** Shape E. A fell on typed elements and the syscall allocation, B on
  genericity over `A`, C on requirement 1, D on requirement 5. E is the only
  shape in which the slot widths differ exactly where the machine differs, and `I64`
  and boxed values share a carrier because the tree already lowers both as one `tt-word`.
  It serves every consumer, each inside a seal: `M4` writes a `Bbuf`,
  grows it and freezes it to the `Bytes` the emitter already writes out; P2 and
  P3 write and read `(Buf s I64 n)`; P5 builds a `(Buf s I64 n)` table and reads it
  frozen through `arr-get`; LE25 builds a `(Buf s TalSig n)` and reads it frozen; the unit lane holds state in `Buf`, weights in `Bbuf` and traces in `Hbuf`, one block per run (§7 G2).

**The operation set**, the same on all three carriers, with `Bbuf` and `Hbuf` taking and
yielding an `I64` element masked to the slot. Every row but `arr-get` is `(=> (row (st s)) (0 s Region) …)`, abbreviated `st` below. ⚑ The binder read `(0 s (type 0))` until `records/author-calls.md:745` gave regions their own kind (`docs/arcs/parts/enforcement-N25.md` §10.2). The row is written and never bare: a bare `=>` here is top plus `st s` (`:745`), so every operation would hold every capability and a block sealed at `(row (st s))` could not call it. §7 holds the rows the seal adds.

| operation | type sketch, `Buf` side | lowers to |
|---|---|---|
| `buf-new` | `st`: `(0 A (type 0)) (w n (refine I64 (>= 0) (< 576460752303423488))) A` to `(Buf s A n)`. ⚑ *Audit: `n` read `(w n I64)`; a negative length reaches the allocator, §5 question 5* | `Alloc` `bytes` of `8n`, then a fill loop; `2n` on `Hbuf`, `n` on `Bbuf` |
| `buf-put` | `st`: `(Buf s A n) (refine I64 (>= 0) (< n)) A` to `Unit` | one store, 0 B (§7 P3). ⚑ Took `(1 b …)` and returned `b` |
| `buf-get` | `st`: `(Buf s A n) (refine I64 (>= 0) (< n))` to `A` | one load, the value alone. ⚑ Took `(1 b …)` and handed `b` back |
| `buf-grow` | `st`: `(0 A (type 0)) (0 n I64) (w m (refine I64 (>= n) (< 576460752303423488))) (Buf s A n) A` to `(Buf s A m)`. ⚑ *Audit: read `(w m I64)` with `m` at least `n` in prose alone; a grow below `n` copies past its cell* | allocate, copy `n` slots, fill the rest. The old cell stays and its handle goes stale: a write through it reaches nobody and breaks nothing. ⚑ Consumed `b` |
| `buf-freeze` | ⚑ **Left the callable table.** No surface name exists. It read `(1 b (Buf A n))` to `(Arr A n)`; `Bbuf` to `Bytes` with a used length | the block's result word retyped at `seal-arr`, `seal-bytes` or `seal-harr` (§7); `Bbuf`'s used length moved to `bbuf-used` (§7) |
| `arr-get` | `->`: `(0 A (type 0)) (0 n I64) (Arr A n) (refine I64 (>= 0) (< n))` to `A` | one word load, unrestricted |
| `buf-drop` | ⚑ **Removed.** It read `(1 b (Buf A n))` to `Unit`. A drop through one alias dangles another (`docs/arcs/parts/memory-discipline-M9.md:396`) | reclaiming is the policy's, §5 question 6 |

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Do the primitives carry `->` or `=>`? E159 forces `=>` on every one that returns the buffer (probe 5), and E171 would then refuse them inside P2's and P3's pure bodies | RESOLVED: `=>`, E159 unchanged. Ruled 2026-09-30 | [[records/author-calls]], the `ruled` row on E159's memory and authority porttypes. Purity for P2 and P3 comes from a sandboxed seal, which is its own item. ⚑ That item is `memory-discipline/M9` now, and every `=>` names `(st s)` (`docs/arcs/memory-discipline-arc.md:107`) |
| 2 | How does a linear read return the buffer without allocating a result cell? | RESOLVED: dissolved. ⚑ Read **NEEDS-AUTHOR** until 2026-10-31 | The handle is unrestricted, so a read returns the value alone and lowers to one load (`lib/lowering/tal/erase.chiral:157-172`, §7 P1). `records/author-calls.md:536` names this re-design as what settles it (⚑ *it reads `dissolved` now*), and this design confirms the fork gone |
| 3 | How does the handle reach the buffer? | RESOLVED: an indexed `data` with no constructor, unrestricted. ⚑ Read *"as an indexed porttype"* | An indexed porttype is linear (`lib/surface/parse.chiral:697-705`, `lib/typing/kernel.chiral:325-330`), and that was the fork. The `data` form loads and two reads check (§7 P1), and `(case b)` is refused `empty case` (§7 P2), so only `buf-new` makes a handle, once §7 row 10 fixes the name |
| 4 | Width as a type index, or separate element types over one carrier? | RESOLVED: width by carrier name, element type by index. ⚑ A third width joins, §7 G1 | Shape D's failure; [[decisions/decision-erased-word-level]] makes every `A` one word, so one word carrier covers `I64` and boxed |
| 5 | Where does the bound check live? | RESOLVED: refinement at compile time, the only form | the row names `mem-put-checked`'s bound; probe 3 shows a guarded computed index proving today, so no runtime-checked twin is needed and none is built. No decision under `docs/decisions/` settles bounds otherwise. Index arithmetic the fragment cannot prove (P3's `k + d`) takes a caller guard; widening the fragment to a linear sum is `E41`'s (`docs/elements/ledger.md:171`). ⚑ A table of proven indices needs no new form, §7 G6. ⚑ *Audit: a length takes the same form. `buf-new`'s `n` is refined `(>= 0)` and `buf-grow`'s `m` `(>= n)`, each under 2^59 so that `8n` plus the header and rounding stays inside an `I64`: a negative length reaches the allocator and kills the process (`records/lenses/problems.md:663`, PRB-47; §8 R4), and a grow below `n` copies past its cell. Probes R5 and R6, §8* |
| 6 | Freeing and reuse | RESOLVED: no operation frees. ⚑ Read `buf-drop` through `Alloc`'s `adrop` | §5's table; the seal frees nothing (`docs/arcs/parts/memory-discipline-M9.md:274-281`). What reclaims a buffer is the policy's, `memory-discipline/M2` and `M3`. A hot loop allocates nothing, so it does not wait on them (`docs/benchmarks/neuron-loop-allocation.md:120`) |
| 7 | Do existing programs' emitted bytes change? | RESOLVED: no | no existing source names a new primitive; the new `erase-prim` arms and `Mach` fields fire only on them. The compiler's own source grows, so `bin/chirality-bin` changes and the build rule's fixpoint (`C1 == C2`, `C2` reproducing the blob) is the check. Requirement 7 (`docs/arcs/enforcement-arc.md:487`) covers optimizer rewrites and this row adds none |
| 8 | A boxed value stored in a buffer that outlives its region | DEFERRED(`memory-discipline/M2`). ⚑ Read `M2` and `E41` | the seal does not help, and `M2`'s design owes the two statements `docs/arcs/parts/memory-discipline-M9.md:370-374` names. Under `alloc-bump` nothing is reclaimed, so nothing dangles |

### Question 1: the buffer's arrow, ruled

⚑ **Ruled 2026-09-30, neither option below.** This section recommended (b),
splitting E159. The author ruled *"we want effectful + bridged sandboxed pure"*,
and clarified that the effectful buffer and the seal are two separate items.
Every operation in the table above is `=>`, E159 stands as built, and this row
builds the effectful buffer alone. The seal that lets a pure body use it is
recorded in §6 "Needed and unrostered". `PRINCIPLES.md:55-59` is the reason: a function is a process whose type says
it has no effects, one atom with no exemptions, and memory takes none. ⚑ This read *"a pure block gets its purity from a typed seal"*, which those lines do not hold: `grep seal PRINCIPLES.md` returns nothing.

**The seal, measured 2026-09-30** by `bin/chirality check` over scratch sources
with a stand-in `(seal (-> (0 A (type 0)) (-> (=> (0 s (type 0)) Unit A) A)))`
in the shape of `runST`. ⚑ These probes ran at `(0 s (type 0))`, since `Region` was unbound; the design's binder is `(0 s Region)`, and `enforcement/N25`'s P1, P5 and P7 measure that kind on a scratch compiler (`docs/arcs/parts/enforcement-N25.md` §10):

- **S1.** A block of type `(=> (0 s (type 0)) Unit I64)` that allocates a
  `(Buf s I64 4)`, writes and reads it checks OK, and a `->` def calls the seal. ⚑ `check` alone: under `compile` the extern does not lower (`docs/arcs/parts/memory-discipline-M9.md:79`).
  The kernel takes a type-abstracting block as an argument today.
- **S2.** Instantiating the seal's `A` at `(Buf s I64 4)` is refused, `load:
  unknown name s`. A result type cannot name the block's region, so the handle
  cannot escape bare. This is the half of `runST` that scoping gives.
- **S3.** A block that calls an unrelated `=>` extern checks OK. The arrow is
  one bit, `(data Seat () (s-pure) (s-proc))` at `lib/surface/syntax.chiral:12`,
  carried in `v-pi` at `lib/typing/kernel.chiral:26`, so the seal cannot require
  that a block's only crossings are on its own region. ⚑ *At `2dd7ca90` the seat is `(data Seat () (seat (row Term)))`, `lib/surface/syntax.chiral:14`, and `v-pi` is `lib/typing/kernel.chiral:27`: `E39` step 2.*
- **S4 and S15.** A block returns a closure of type `(=> I64 I64)` that captures
  the handle. It checks OK, whether the handle is an unrestricted `data` or a
  linear `porttype`, and in S15 the caller runs the escaped closure twice. The
  closure's type does not name `s`, so S2's scoping does not reach it.
- **S16.** The same leak with no seal: a def binds a linear buffer at `1`,
  returns a closure over it, and the caller passes that closure to an ω
  parameter that calls it twice. It checks OK. Passing the closure *built in the
  same body* to that parameter is refused (S14, QTT scaling), so the leak is a
  closure that crosses a return.

What `runST` has that this tree lacks is the region inside the effect: an
effectful function over region `s` carries `s` in its arrow, so a closure over a
handle names `s` and S2's scoping refuses it, and a seal can discharge exactly
the region-`s` crossings and nothing else. [[decisions/decision-effect-facets]]
reserves that seat, *"The Pi gains an effect-row seat beside the grade seats"*
with *"a **row-variable seat** reserved for higher-order code"*
(`docs/decisions/decision-effect-facets.md:77-83`), and nothing builds it. The
linear binder does not stand in for it (S15, S16). The published soundness
arguments this rests on have no pin in [[records/findings]]; the seal's own
design owes them. ⚑ FD-62 and FD-143 pin them now, and `docs/arcs/parts/memory-discipline-M9.md:213-224` carries the argument.

- **Measured, before the ruling:** E159 refuses `(extern buf-new (-> (0 A (type 0)) (w n I64) A
  (Buf A n)))`. Its premise, *"a pure `->` spine hands the capability back
  unrestricted"* (`lib/module/loader.chiral:446-449`), does not reproduce for a
  linear data result: probe 6's `->` extern result is tracked at q1 and its drop
  refused. [[decisions/decision-effect-facets]] states *"holding is not
  crossing"* (`docs/decisions/decision-effect-facets.md:91-94`).
- **(a)** Keep E159 as built. Every primitive is `=>`; P2 and P3 are declared
  `=>` and lose the purity `docs/arcs/text-tools-arc.md:148` states.
- **(b)** E159 distinguishes an authority porttype, whose mint crosses, from a
  memory porttype, whose operations are `->`. The loader gains the distinction
  and the buffer module declares its two carriers as memory porttypes. P2 and P3
  stay pure under E171.
- **Recommendation, set aside by the ruling:** (b), on the ground that the effect membrane
  then says what crosses and a local buffer crosses nothing.

### Question 2: the linear read, dissolved

⚑ **Dissolved 2026-10-31 by `docs/arcs/parts/memory-discipline-M9.md:396`.** This
section read NEEDS-AUTHOR, on the ground that this row stood complete without the
seal. The row stands over the seal now, so what follows records why the linear
handle went. A read that returns only the value lowers to one load:
the erase step routes a primitive by name, to a call when `crossing-wraps` holds
a row for it and to an inline arm otherwise; the arrow plays no part
(`lib/lowering/tal/erase.chiral:157-172`, `:217-227`). So a `=>` `buf-get`
with an inline arm is one word load. The linear handle was the obstacle. A value-only
read consumes a linear handle: one such read checks OK (S10), and a second read
of the same binder is refused, `let binder usage mismatch` (S6). A handle that
needs no return is unrestricted, and an unrestricted handle is sound only with
`buf-drop` and the O(1) `buf-freeze` gone from the callable table and the freeze
at the seal's exit, the `runSTArray` shape. §5's table has both gone.

**Plainly:** a linear read had to hand the buffer back, and the tree's only way to hand
two things back is a fresh cell, which is an allocation per read. Requirement 5
asks for one load, so the fork was a read form that never builds the
pair, or a lowering that learns to skip it. An unrestricted handle needs neither.

- **Measured:** `nb-pool-read` allocates a byte cell and a two-field result cell
  per read (`nb-pool-read-t`, §2). P2's table costs `m` by `L`
  reads per candidate; at a 24-byte result cell that is 24 bytes of heap per DP
  cell read, which is the churn `memory-discipline/M3` exists to remove.
- **(a)** `buf-get` returns `(Got A n)`, and the lowering fuses a `case` that
  destructures it at once into one load with the handle register passed
  through. A result used any other way keeps its cell. One load holds where the
  pattern matches, and the fusion is a rewrite that brings enforcement
  requirement 7 in.
- **(b)** A surface binding form, `(buf-read (x b2) (buf-get b i) body)`, typed
  as `case` on `Got` and lowered with no pair ever built. One load holds by
  construction.
- **(c)** A borrow quantity in the kernel, so a read takes the buffer without
  consuming it. A trusted-core edit to QTT that no consumer needs beyond this
  read.
- **The recommendation was (b)**, withdrawn with the fork (`records/author-calls.md:536`). The one-load
  property now lives in the handle, and no read form is built.

## 6. The mint packet

Blocked on `memory-discipline/M9` and on `E39` (`docs/elements/ledger.md:116`), whose order is `N25`'s re-audit, SPEC and build after `E256`. ⚑ This line read *"and on
`records/author-calls.md:745`, `:746` and `:747`, each written here at its recommended option and §7 stating what the other falls change"*. `:745` and `:747` are ruled at (d) and `:746` is dissolved into `E256` ([[records/enforcement-arc]] EN-62, EN-64).
⚑ This line said *"Blocked on §5 question 2"*, which dissolved. This row no longer stands without the seal, so `E39` then `M9` then this row is the build order, and every consumer waits with it (`docs/benchmarks/neuron-loop-allocation.md:194-196`).
⚑ This read *"A ruling on `:745` beyond its two surviving options changes the freeze"*. The ruling is (d), so the O(1) freeze stands. ⚑ *Audit 2026-11-06: `M9` minted as `E258` (`docs/elements/ledger.md:511`), `N25`'s re-audit passed and `E39`'s SPEC is audited, so nothing blocks the mint. The build waits on `E39`'s step 4, which adds the `Region` kind and the row form, and on `E258`'s build: `E39`, then `E258`, then this row.*

- **Elements:** one. The three carriers share the index type, the allocation, the
  region entry, the seal's arms and the gate, and the slot face exists only to serve
  them. Split by width, each element would still carry all of those, and none alone
  discharges requirement 5, whose subject is every element type a consumer names
  (`docs/arcs/memory-discipline-arc.md:80-83`).
- **Band:** `UNASSIGNED`. `E81-E85` is minted whole
  (`docs/arcs/memory-discipline-arc.md:18`).
- **Catalog row:**
  `| E<NN> | **The region-indexed buffer**: `(Buf s A n)` of one-word slots for every `A`, `(Bbuf s n)` of byte slots and `(Hbuf s n)` of 16-bit slots, unrestricted indexed `data` with no constructor, allocated through `Alloc`, written in place and read in one load, every operation effectful (`=>`) naming `(st s)`, the index a `(refine I64 (>= 0) (< n))` and each length a refinement, proven at compile time; frozen in O(1) only as `E258`'s last act, to `(Arr A n)`, `Bytes` or `(Harr n)`, and copied by `buf-snapshot` inside a block; a slot load and store over one closed width sum join the TAL and `Mach` floors; each operation's type and each carrier's emptiness fixed at load | primitive | Launchbury and Peyton Jones 1994, `runST`; GHC `runSTUArray` and `STUArray` (HSARRAYST:50, HSARRAYBASE:1500); FD-143 | shape | requirement 5 of the memory-discipline arc; one mechanism for `M4`'s byte builder, text-tools P2, P3, P5, LE25's tables and the unit lane's vectors | SH |`
- **Ledger row:**
  `| E<NN> | region-buffer | design | The region-indexed buffer: `Buf`, `Bbuf`, `Hbuf`, `Arr`, `Harr`, the slot face on TAL and `Mach`, three freeze arms on `E258`'s pass, the fixed types. Check: a native gate, the judge `prog/gate-region-buffer.chiral` built by `judge_build` and its front end `tools/test/region-buffer.sh`, with rows over bound refusal, a negative length and a grow below the old length refused, an operation outside a covering row refused, a write whose cost is flat in the length, a read that is one load in the listing at each width, `rmw` at exactly 0 B per update on all three carriers, a snapshot a later write does not move, a handle kept in the block and looked for in the result, freeze round-trips, the float-out row of `docs/arcs/parts/memory-discipline-M9.md:294`, the refined-table probes T1 to T9, a lying declaration of each name and a carrier with a constructor refused; a mutant of each piece this element adds, each a literal patch to a scratch `lib/` built by the front end; BUILD RULE `C1 == C2` | `memory-discipline/M8`, `E258`, `E39` | SH |`
- **Size:** about 17 files and 600 lines (⚑ *audit: about 20 files and 1,020 lines beside about 60 sample roots, §8.4*). A new `lib/memory/buf.chiral` with the
  carriers, about 24 externs, `sx8`, `sx16` and `bbuf-from-bytes`, about 110; the slot face in
  `lib/lowering/tal/{ir,ssa,check,eval,erase,reify}.chiral` and
  `lib/typing/erased-nf.chiral`, about 85, sized on the byte face's arms beside
  it; `lib/lowering/mach/{mach,emit-core}.chiral` and the two instances, about
  65, sized on `x-bgt`; the fill, grow, snapshot and from-arr bodies as hand TAL
  beside `nb-copy`, about 70; the arms in `lib/lowering/upper/optimize.chiral`, about 15; three arms on `M9`'s pass, about 20;
  the load check beside `load-extern-honest`, about 25. ⚑ *Audit: this read "a gate script and probe roots, about 210, on `tools/test/membrane.sh` at 267", a shell gate of the seed `prog/gate-registration.chiral:850-862` keeps. The gate is a native judge and a front end per `records/author-calls.md:546`, about 630 lines in 4 files beside the roots, §8.4.* ⚑ This item read
  about 13 files and 420 lines, with *"the read form in the parser, about 30"*, which went with question 2.
  The third carrier, the seal's arms, the snapshot and the fixed types grew it.
- **Related:** [[banks/memory]], [[arcs/memory-discipline-arc]],
  [[arcs/text-tools-arc]], [[arcs/unit-lane-arc]], [[benchmarks/neuron-loop-allocation]], `docs/arcs/parts/lowering-and-emit-LE25.md`,
  `docs/arcs/parts/memory-discipline-M9.md`, [[decisions/decision-erased-word-level]],
  [[decisions/decision-effect-facets]].

### Needed and unrostered

| what | why this row needs it | where it would go |
|---|---|---|
| E159's check misses a linear result carried inside a data | probe 6: an extern returning `Got` through `->` loads, while the same buffer returned bare is refused. The rule judges the result's head only ⚑ This row returns no linear result now, so the gap is `CK18`'s alone (`docs/arcs/checker-core-arc.md:573`) | a `revisit` of `E159`, or an enforcement row |
| `mem-put-checked` and `lib/memory/mem-linear.chiral` stay at zero importers | this row copies its bound and does not import it; whether the `Pool`'s raw `mem-put` keeps its runtime-checked path once a checked buffer exists is the memory bank's question | `memory-discipline/M6`'s neighbour, or [[banks/memory]] residue |
| **The sandboxed seal**, a separate item by the author's 2026-09-30 ruling | a pure body that uses this row's `=>` operations needs a seal that discharges them. Mechanism, from S1 to S16 under §5 question 1: a rank-2 block `(=> (0 s Region) … A)` (⚑ read `(0 s (type 0))`, `records/author-calls.md:745`) with the region `s` named in the effect of every operation on a region-`s` handle, so the result type and every escaping closure's type name `s` and scoping refuses them, and the seal removes the region-`s` entries and no others. The kernel has the rank-2 block and the scoping (S1, S2). It lacks three things: the effect-row seat on the Pi, whose arrow is one bit today (`lib/surface/syntax.chiral:12`), with the row variable a seal's type needs (`docs/decisions/decision-effect-facets.md:77-83`); the membrane that refuses a `=>` call inside a `->` body, `E171` at `design` (`docs/elements/ledger.md:121`, ⚑ *`built`; and `E39` step 2 made the seat a row, `lib/surface/syntax.chiral:14`*), without which purity is claimed and never checked; and a seal rule that removes one region's entries from a row. **Consumers:** P2 and P3 run inside the seal and stay pure. `M4`'s emit builder and LE25's and P5's tables do the same, each freezing before the seal returns. Until the seal is built, each of them either waits or is declared `=>`, and a `=>` stand-in is a deferral the consumer's own row has to take | an effect-row element under [[decisions/decision-effect-facets]], after `E171`; its design owes the pinned soundness argument for `runST` and for region-carrying effects. ⚑ This item is the row `memory-discipline/M9`, and `docs/arcs/parts/memory-discipline-M9.md` governs where it differs from the mechanism stated here |
| a closure that crosses a return drops its captured linear value to ω | S16: a def returns a closure over a q1 buffer, and the caller calls it twice. It checks OK, and it breaks this row's `buf-freeze` and `buf-drop`: a closure that writes and freezes on each call mutates an `Arr` already handed out. `docs/examples/E39-effect-row.md:157-159` states that capture accounting forces such a closure to be consumed once, and S16 contradicts that for a returned closure | a linearity row, `enforcement` or a `revisit` of the binder rule behind E159; this row's gate needs a refusal probe for it. ⚑ This row's handle is unrestricted now, so the defect no longer reaches it. A closure over a handle is `M9`'s fixture R3, and the defect is homed at `checker-core/CK20` (`records/lenses/problems.md:1431`) |
| `M4`, P2, P3, P5 and LE25 rewritten onto the buffer | each consumer's adoption is its own row's work; LE25 §5 reason 2 names the swap to a dense table and schedules nothing | the consumer rows themselves; LE25 needs a `revisit` once this is built. ⚑ `unit-lane/N22` joins them, as `docs/arcs/parts/memory-discipline-M9.md:350-356` states |
| ⚑ 2026-10-31: the unit lane as a consumer, and what it asks | every neuron state vector needs this row, and [[benchmarks/neuron-loop-allocation]] holds the example. Four asks: this design's linear handle against the row's region-tagged one (A1), a slot width below a word (G1), mutable state across the seal (G2), and a table of refined indices (G6). This row's check gains `rmw` at exactly 0 B per update | ⚑ Discharged in §7: A1 by Shape E's handle, G1, G2, G5 and G6, and §6's check carries `rmw` |
| a narrow table of proven indices | §7 G6's limit: a proven element sits in a word slot, 32 MB at 4M entries, and an `Hbuf` table pays a guard per read | `unit-lane/N19`, the routing table (`docs/arcs/unit-lane-arc.md:91`), when it measures the fetch. ⚑ Read *"the unit-lane row that reads a routing table"* |
| a declared type on an inline primitive | §7 L1: a program with no prelude import declares `bget` at `(-> I64 I64 I64)`, it compiles, and it runs to a segfault. §7 row 10 closes this row's names. `bget`, `blen`, `str-len` and the `prim2lib` names stay open, and `E204` reads crossing keys alone (`lib/module/loader.chiral:463-471`, ⚑ *`:466-474` at `2dd7ca90`*) | a `revisit` of `E204`, or an enforcement row |

## 7. Over the seal

What `docs/arcs/parts/memory-discipline-M9.md:396` and the unit lane
(`docs/benchmarks/neuron-loop-allocation.md:127-133`, `:156-192`) add to §3 and §5.
⚑ Written against `records/author-calls.md:745` option (a), `:746` option (a) and `:747`
option (d), each open. `:745` and `:747` are ruled at (d) and `:746` is dissolved into `E256` (EN-62). The table at this section's end states what each fall
changes, and its first row is the one taken: only the region binder's kind moved here.

**Delta, continuing §3.**

8. **A 16-bit slot.** G1 below.
9. **The seal's arms and the copies.** `seal-arr`, `seal-bytes` and `seal-harr` on `M9`'s
   pass, with `buf-snapshot`, `buf-from-arr` and `bbuf-used`.
10. **Each operation's type fixed at load.** Probe L1. `M9` fixes `seal`'s
    (`docs/arcs/parts/memory-discipline-M9.md:107-109`), and a buffer operation is a trust
    root the same way: its refined index and its `(st s)` are the row's whole guarantee.

**The rows the seal adds to §5's table.** `st` abbreviates as it does there.

| operation | type sketch | lowers to |
|---|---|---|
| `buf-snapshot` | `st`: `(0 A (type 0)) (0 n I64) (Buf s A n)` to `(Arr A n)`; `Bbuf` to `Bytes`, `Hbuf` to `(Harr n)` | allocate and copy, O(n), hand TAL beside `nb-copy`. The checkpoint's way out (`docs/arcs/parts/memory-discipline-M9.md:344`) |
| `buf-from-arr` | `st`: `(0 A (type 0)) (w n I64) (Arr A n)` to `(Buf s A n)`; `Hbuf` from `(Harr n)` | allocate and copy, O(n). `Bytes` carries no index (`lib/surface/syntax.chiral:29`), so `Bbuf` restores through `bbuf-from-bytes`, a library loop over `bget` under a guard at `blen` |
| `bbuf-used` | `st`: `(0 n I64) (Bbuf s n) (refine I64 (>= 0) (<= n))` to `Unit` | one store to the length word. Every proof reads `n`, so no bound moves. `x-bnw` walks no cell (`lib/lowering/tal/bytes.chiral:773`). Bytes past it keep their fill, and `Bbuf`'s grow and snapshot copy by the length word |
| `seal-arr` | `(=> (row e) (0 A (type 0)) (0 n I64) (0 e Row) (1 k (=> (row (st s) e) (0 s Region) Unit (Buf s A n))) (Arr A n))` | no instruction, the block's result word retyped. ⚑ `s` read `(0 s (type 0))`, `records/author-calls.md:745` |
| `seal-bytes` | the same, the block yielding `(Bbuf s n)`, the seal `Bytes` | no instruction. The block calls `bbuf-used` last when it filled less than `n` |
| `seal-harr` | the same, the block yielding `(Hbuf s n)`, the seal `(Harr n)` | no instruction |
| `harr-get` | `->`: `(0 n I64) (Harr n) (refine I64 (>= 0) (< n))` to `I64` | one 16-bit load |
| `sx8`, `sx16` | `(-> I64 I64)`, library defs | two ALU ops, a signed read's cost at the caller (W3) |

**Which operation went where.**

| operation | moved to | why |
|---|---|---|
| `buf-new`, `buf-put`, `buf-get`, `buf-grow` | the same rows; `(1 b …)` gone, `st` added | the handle is unrestricted and every operation names `s` (`docs/arcs/memory-discipline-arc.md:107`) |
| `arr-get` | the same row, unchanged | an `Arr` names no region and reads pure |
| `buf-freeze` | off the table, to the seal's three arms | a handle kept in the block mutates an `Arr` already handed out (`docs/arcs/parts/memory-discipline-M9.md:313-321`) |
| `Bbuf`'s used length, an argument of `buf-freeze` | `bbuf-used`, callable | `seal-bytes`' `n` is bound outside the block and the used length is known only inside it |
| `buf-drop` | off the table, to `M2` and `M3` | a drop through one alias dangles another |
| a thaw | none in O(1); `buf-from-arr` copies | every safe thaw in the survey copies (`records/findings.md:4654`) |

**Probes, 2026-10-31,** `bin/chirality check` unless marked, on a scratch copy of the compiler
at sha256 `40100795d95c5d91…`. `bin/chirality-bin` moved to `6bdc4d389d86158f…` during this
work and none was re-run on it. Stand-ins under the scratch directory:
`(data Buf ((s (type 0)) (A (type 0)) (n I64)))` (⚑ run before `Region` existed; the carrier is `(data Buf ((s Region) (A (type 0)) (n I64)))`), `(data Arr ((A (type 0)) (n I64)))`, and
externs at a bare `=>`. **No probe tests a row**, since `E39`'s seat is unbuilt. ⚑ *Audit: P3's shape as a whole, and T1 and T5, rerun at audit on the working tree's `bin/chirality-bin`, sha256 `24701a3f…`, same answers (§8 R1 to R3).*

| # | source | result |
|---|---|---|
| P1 | two value-only reads and a read-modify-write over one handle | OK |
| P2 | `(case b)` on a handle, at any result type | `load: empty case`; `(case b (_ 7))` checks |
| P3 | a `=>` def returning `Unit`, called a million times in a loop; `compile`, run | heap delta 0 B, so a store's `Unit` result costs nothing |
| T1 | `(Buf s (refine I64 (>= 0) (< 4)) 8)`, an element read fed straight to an index under 4 | OK |
| T2 | the same through a `let` binder; through a generic wrapper at `A`; frozen, in an `->` def over `Arr`; with `n` and `m` erased variables | OK, each |
| T3 | writing an unguarded `I64` into the table; the literal 4 | `cannot prove refinement`, both. The literal 3 checks |
| T4 | writing a value under `(<i v 0)` and `(<i v k)` guards, `k` at `w` | OK, the guard at construction |
| T5 | a table bounded under 5 at a parameter bounded under 10; at a plain `I64` parameter; a plain table at a refined parameter | `load: type mismatch`, each. The element is invariant, which an aliased writable handle needs |
| T6 | an element under 3 at an index under 4; under 5 at an index under 4 | OK; `cannot prove refinement` |
| T7 | `buf-new`'s fill, the literal 0, at a variable bound, with and without a `(<i 0 k)` guard | `cannot prove refinement`, both. A guarded variable as the fill checks |
| T8 | a bound `(< (+ k 1))` | `load: refinement operand must be a constant or a bare variable` |
| T9 | the refined program and the same program with `I64` written, a `data` stand-in; `compile`, run | exit 7 on both, byte-identical ELFs, sha256 `ddf2024ca403…`. The refinement leaves nothing |
| W1 | a 16-bit read packed in a word: `(shr i 2)` as the index, `i` guarded | `cannot prove refinement` |
| W2 | the same, with `q = (shr i 2)` guarded | OK: a guard per access |
| W3 | `sx8`, `(- (bxor x 128) 128)`, at 200 and 100; `compile`, run | -56 and 100 |
| W4 | `as` over `movzx rax, word ptr [rax+rcx*2+8]`, `mov [rax+rcx*2+8], dx` and the `*8` pair | `48 0F B7 44 48 08`, `66 89 54 48 08`, `48 8B 44 C8 08`, `48 89 54 C8 08`. Each one instruction, in `x-movzx-byte`'s form (`lib/lowering/x64/mach.chiral:631`) |
| U1 | `bbuf-used` at `n`, at `n + 1` | OK; `cannot prove refinement` |
| L1 | no prelude import, `(extern bget (-> I64 I64 I64))`, `(bget arg 0)`; `compile`, run | compiles, exit 139 |

**Questions, continuing §5.**

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 9 | G1, a slot width below a word | RESOLVED: a third carrier, `Hbuf` | below |
| 10 | Each operation's declared type | RESOLVED: fixed at load, and a carrier with a constructor refused in those types | L1. A program's own `(data Buf … (forge (x I64)))` would pass a comparison of terms, so the check also reads that each `data` a buffer extern names has no constructor. It fires at the extern, so a sample's own `Buf` with a constructor stays legal (`tools/test/samples/e7/a_buf.chiral:1` (⚑ *2026-11-08: was `tools/test/samples/_wip/flag1.prog:4`; `E7` added this sample as Phase 81's row A-buf, compiled, exit 0*)). Beside `load-extern-honest`, `lib/module/loader.chiral:463-471` (⚑ *`:466-474` at `2dd7ca90`*), as `M9`'s is |
| 11 | G2, mutable state across a seal | RESOLVED by `M9`: one seal per run | `docs/arcs/parts/memory-discipline-M9.md:323-356`. Nothing per tick but the store, so `rmw` stays at 0 B. A checkpoint is `buf-snapshot` handed to a crossing in `e`. `N22`'s `->` step takes scalars and may read a frozen table. ⚑ `unit-lane/N22` still reads a `->` step alone (`docs/arcs/unit-lane-arc.md:100`), and its revisit against this is that row's (`:242` there) |
| 12 | G3, a handle reached from two threads | DEFERRED(`concurrency/CC1`, `concurrency/CC4`) | the seal is silent, and `docs/arcs/parts/memory-discipline-M9.md:358-366` names the owners. This row adds nothing. ⚑ `CC1` holds that no second thread is constructible and `CC4` owns a region two processes map. No row in the tree constructs a thread, so a region reached from two threads of one process has no owner: the row that first rosters a thread crossing owes the rule, and lobes as processes fit `CC4` (`docs/arcs/concurrency-arc.md:147`, `:150`) |
| 13 | G5, the unit lane as a consumer | RESOLVED: named in §1 | `docs/benchmarks/neuron-loop-allocation.md:184-186` |
| 14 | G6, a table of proven indices | RESOLVED: it works, with no new form | below |
| 15 | Float-out | RESOLVED, a gate row here | `docs/arcs/parts/memory-discipline-M9.md:285-296` names this row's gate, and the store keeps its own `Instr` arm so each pass is refused until it has one |
| 16 | Host byte order in a narrow slot | RESOLVED: unobservable by construction | below |

### G1: a slot width below a word

**The ask.** 4M synapses at 16-bit traces take 8 MB, and word slots take 32 MB
(`docs/benchmarks/neuron-loop-allocation.md:156-159`), read on every event, so the cost
is the fetch. ⚑ *Audit: two agent-tier citations, `.planning/LANGUAGE-LOBES-SYSTEM.md:112` and `.planning/NEUROMORPHIC-TRANSFORMER-MECHANICS.md:582`, replaced by the benchmark, which states the same figures.*

**`E247` and `E250` do not hold it.** Both read `design` (`docs/elements/ledger.md:500`,
`:503`), and `Bits` appears nowhere in `lib/typing/kernel.chiral` (grep).

| element | what it holds | why it falls short |
|---|---|---|
| `E245` | `(Bits n)`, admitted widths 64 then 32 (`docs/elements/catalog.md:676`, `:678`) | no 16. An operation's width is a literal at a monomorphic site, so a generic `(Buf s A n)` at `A := (Bits 16)` still lowers with `A` erased. Shape D stays fallen |
| `E247` | *"A Bits 32 word is held zero-extended in a 64-bit slot"* (`docs/elements/catalog.md:678`) | that is the register form and it narrows no storage. `(Buf s (Bits 32) n)` is an 8-byte slot |
| `E250` | load and store at each width over `Bytes` (`docs/elements/catalog.md:681`) | *"a store reads it from its operand and yields w/8 fresh bytes"*, an allocation per store, against `rmw` at 0 B. Its load carries a runtime guard this row's proof has already discharged |

Taken from them: one closed sum per width, `(op-bits BitsOp BitsW)` at `E247`, so this row's
two TAL instructions and two `Mach` fields each read one width constructor and a width costs
its arms alone.

| option | cost | result |
|---|---|---|
| **A third carrier, `(Hbuf s n)`** | one name, its operations, one constructor, two encodings (W4) | **chosen.** One `movzx` per read, one store per write, 0 B, 8 MB. Shape E's test is that widths differ where the machine differs, and this is one of those places |
| A width family by literal index, `(Nbuf s 16 n)`, resolved through a kernel table as `E245` resolves `"load-le 64"` | `E245`'s table, unbuilt, and a second trusted-core change against `docs/decisions/decision-effect-facets.md:110`, to save one carrier per width | falls. No consumer names a width beyond 8, 16 and 64 |
| A recorded refusal, word slots or four values packed per word | 32 MB; or packed, a guard per access (W1, W2) and load, mask and store per write. `Bbuf` takes two byte loads for one value | falls. The guard is the bill G6 exists to remove, and the machine offers the one load |

**The rest of G1.** An 8-bit signed weight is a `Bbuf` slot read through `sx8`: one load, two
ALU ops, 0 B (W3). `Hbuf` carries `sx16` the same way, so signedness adds no carrier. A 32-bit
slot is one more carrier and one more constructor on the day a consumer names one. §6's check
reads each width's listing, per `docs/benchmarks/neuron-loop-allocation.md:207`.

### G6: a table of proven indices

`(Buf s (refine I64 (>= 0) (< n)) m)` works, and the guard is paid once, at construction. An
element keeps its refinement through a read, directly, through a `let`, through a wrapper
generic in `A`, and out of a frozen `Arr` in an `->` def (T1, T2). An unproven write is
refused and a guarded one checks (T3, T4). The element is invariant in the handle's type (T5), so
an alias cannot launder a wider value in, and it is read-covariant at the index seat (T6). The
refinement leaves no byte behind (T9).

**Limits, each measured.** A bound is a constant or a bare variable (T8). At a variable bound
the fill is a guarded variable, since a literal fill is refused under a `(<i 0 k)` guard (T7).
The proven element sits in a word slot: `Hbuf` yields a plain `I64`, because `A` there would admit
a pointer the slot truncates. A 16-bit table of 4M entries is therefore 8 MB with a guard per
event, and a proven one is 32 MB with none. Each is complete, the consumer picks per table, and
§6 records the narrow proven form as unrostered. No consumer has measured it.

### Byte order in a narrow slot

`Hbuf`'s load and store are host-order at the machine and `E250` admits no host-order load
(`docs/elements/catalog.md:681`). The two do not meet. `E250`'s subject is `Bits n` over `Bytes`, and
`Hbuf`'s element is an `I64` read back through the same width, so no program can see the order: it
freezes to `(Harr n)`, which offers `harr-get` alone. There is no cast to `Bytes`. GHC's
`castSTUArray` (`HSARRAYBASE:1795`) is the form this refuses. A trace array leaving the process
goes element by element into a `Bbuf`, in an order the caller names. **`A := (Bits 32)` at a
generic `Buf` read is untested:** `E247` refuses an extern whose type names `Bits 32`
(`docs/elements/catalog.md:678`), and this one names it only by instantiation. No consumer asks,
and `E247`'s build is what can measure it.

### Prior art

**Freeze and thaw.** FD-143 (`records/findings.md:4594`): the O(1) freeze is `runSTUArray`'s
shape (`HSARRAYST:50`), and every safe thaw copies. **The handle.** FD-143 §2 and FD-62: a
region-tagged unrestricted handle under a seal is the `runST` route. Linear Haskell and Futhark take
the other route, which needs a `->` write the 2026-09-30 ruling refuses
(`docs/arcs/parts/memory-discipline-M9.md:325-330`). **Width.** GHC selects the width per element
type, `instance MArray (STUArray s) Word16 (ST s)` (`HSARRAYBASE:1500`), with
`readWord16Array#` at `:1511` and `writeWord16Array#` at `:1515`, and a body generic in the element
goes through the instance. That is Shape D's fork, and a compiler holding the instance can pay it.
Jasmin names the width at the access (`JASMINEXPR:140`, in FD-141). `HSARRAYBASE` is FD-143's pin
and those lines are this design's reading. **Queries with no match:** `unboxed`, `Word16`,
`i16`, `u16`, `slot width` and `element width` over `records/findings.md` find no row on the width
fork. A `research` run on it is owed if the width family is reopened, and nothing here blocks on it.

### What each other fall changes

| call, and the fall | what moves here |
|---|---|
| `:745` (d), a bare `=>` in a region's scope is top plus the region. ⚑ **Ruled 2026-11-06, and taken:** every sketch reads `(0 s Region)` | §5's and this section's types stay, each written with its row. A closure over a handle may be bare inside a block, and its refusal moves to the escape. Regions become their own kind, so `(0 s (type 0))` changes kind in every sketch. The O(1) seal arms stand |
| `:745`, any effect with no limit, where no proper option survives. ⚑ Not taken | `M9`'s closure guarantee falls and that row rescopes. A handle can leave in a closure, so every seal arm lowers to `buf-snapshot`, `M4` pays a second copy of its emit buffer, and requirement 6 needs amending |
| `:746`, the crossing bit kept in the family key. ⚑ Dissolved into `E256`, one closure sum with a dispatcher per arity (`docs/elements/ledger.md:509`): an operation called saturated never reaches a dispatcher, so still no row here | no row here. Every operation is called saturated with an inline arm and joins no family. A consumer's closure with `(st s)` holds an entry either way (`docs/arcs/parts/enforcement-N25.md:454`) |
| `:747` (b), `(rowv …)` in argument position. ⚑ Not taken: `:747` is ruled (d), so the call reads `(seal-arr I64 n (row top) …)` | the spelling at a seal's call alone: `(seal-arr I64 n (rowv top) …)`. No operation here takes a row as an argument, and an arrow's first item stays `(row …)` |

## 8. The DESIGN audit, 2026-11-06

`pipeline-audit`, DESIGN level, at `2dd7ca90`, whose `lib/` is `9bb5f96c`'s (`E39` step 2). Bundle: `python3 tools/pack/pack.py memory-discipline/M8 --audit design`. Six probes on `bin/chirality-bin` as the working tree held it, sha256 `24701a3fac831ba0…`, written at 21:43 over the committed `e31c60fa…` beside uncommitted edits to `lib/surface/parse.chiral` and `lib/surface/surface.chiral`; one at a time, under `/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/m8-audit/`. Lines 1 to 510 keep their numbers, since `docs/arcs/parts/memory-discipline-M9.md`, `-M10.md`, `docs/arcs/checker-core-arc.md:573` and `docs/arcs/parts/enforcement-N25.md` §10.2 cite them. Each fix is marked ⚑ inside its line, and the two packet rows are edited in place, since `--mint` copies them. **Verdict: PASS.** No author-tier FLAG.

### 8.1 The charter

1. **Citation truth.** §2 is pinned at `990923d`, re-measured at `212493d0` and `5896a9aa`. Its code citations read true at the pin but one: `ctx-narrow` stood at `lib/typing/kernel.chiral:1455`, not `:1468`. `E39` step 2 moved the kernel, the loader and the syntax since, and the moved lines are marked (F3). Four doc citations had gone stale: `docs/definitions/status-ledger.md:162` and `:189` are `:199` and `:223`, the second with the refinement rung at IMPLEMENTED since 2026-10-01, which §2 still read SEEDED; `docs/elements/ledger.md:306` is `:307`; `docs/arcs/enforcement-arc.md:549` is `:572` (F4). Every citation into `M9` reads true against the file after its §8: `:79`, `:82`, `:107-109`, `:213-224`, `:274-281`, `:285-296`, `:294`, `:313-321`, `:323-356`, `:344`, `:350-356`, `:358-366`, `:370-374`, `:396`. The GHC pins read as quoted: `HSARRAYST:50`, `HSARRAYBASE:1500`, `:1511`, `:1515`, `:1795`. Two agent-tier citations and a clause printed twice, F2.
2. **Phantom feature.** A grep for `Bbuf`, `Hbuf`, `Harr`, `buf-get` and `seal-arr` under `lib/` and `prog/` returns nothing. [[banks/memory]]'s shard for this row is the linear `Pool` and `mem-put-checked`, both cited in §2 and neither a word slot, a value-heap carrier or a one-load read. The delta is real.
3. **Shape honesty.** Five distinct shapes, each fallen on a cited ground. D is re-tested against `E245` and `E247` at §7 G1.
4. **Decision discipline.** Each RESOLVED row cites a ruling (2026-09-30, `records/author-calls.md:745`), a decision ([[decisions/decision-erased-word-level]]), an `M9` line or a probe. The DEFERRED rows name the roster rows `memory-discipline/M2` (`docs/arcs/memory-discipline-arc.md:101`), `concurrency/CC1` and `CC4` (`docs/arcs/concurrency-arc.md:147`, `:150`), the deferral rule's form (`docs/definitions/working-discipline.md:76-81`). No NEEDS-AUTHOR is open.
5. **Mint packet.** The band reads `UNASSIGNED`, `E81-E85` minted whole, the convention `M9` minted under as `E258` in lane `SH`. The catalog row has `E258`'s seven cells and the ledger row its six. One element: the carriers share the index type, the allocation, the seal's arms and the gate. Every `E#` named is minted. The ledger row named `memory-discipline/M9`, which is `E258` now, and its gate was the shell form `:546` refuses (F1).

### 8.2 The tests the dispatch named

**The carriers against the acceptance check** (`docs/benchmarks/neuron-loop-allocation.md:198-210`: `rmw` on `Buf` at exactly 0 B per update, one load per read). An update on `Buf` is `buf-get`, the pure step, `buf-put`. Four things could allocate per update, and none does. The read returns the value alone through an inline arm, since the arrow plays no part in routing (`lib/lowering/tal/erase.chiral:157-172`, `:217-227`). The store's `Unit` is a nullary constructor. The region and row arguments sit at quantity 0 and drop (`docs/arcs/parts/enforcement-N25.md` §10.2, erasure). The refined index leaves no byte (T9). **R1** measures the whole shape on that binary, with a `data` stand-in whose read is `bget` and whose store returns `unit`: a `=>` loop over a `(0 s (type 0))` binder, a `(refine I64 (>= 0) (< n))` index proven by two guards, a value-only read and a `Unit` write, run for 1,000,000 and 10,000,000 updates. `heap-allocated` reads **0 B** at both. What R1 cannot reach is the slot store itself, which does not exist; W4 gives its encodings, each one instruction with no allocation. "One load" is one access instruction per read: `48 8B 44 C8 08` on `Buf`, `48 0F B7 44 48 08` on `Hbuf`, `x-bgt`'s `movzx` on `Bbuf`. Each operand reaches it through the slot machine's `x-load-rax` and `x-load-rcx`, as every instruction's operands do (`lib/lowering/x64/mach.chiral:707`), so the gate counts the access field and not those. A word slot at `8 + 8i` is aligned whatever precedes it, since `x-bnw` rounds each cell's end to 8 (`lib/lowering/x64/mach.chiral:657-666`). `Hbuf`'s store writes the low 16 bits with no mask instruction, its read is one `movzx`, and a signed trace pays `sx16`'s two ALU ops at the caller. The shape meets §6 of the benchmark at all three widths.

**The length, found here, F5.** §5's table read `buf-new` at `(w n I64)` and `buf-grow` at `(w m I64)`, with *"`m` at least `n`"* in prose alone. **R4**: `(brepeat (pack-u32 0) (- 0 1024))`, `compile`, run: exit 139. A negative length reaches `x-bnw`, which adds it to the cursor and traps only above `heapend`, so the cursor moves back over live cells; `records/lenses/problems.md:663` (PRB-47) measured the same death through `str-sub`. `buf-new` at a negative `n` allocates `8n` through the same path, and its empty index type does not help, since the damage is the allocation. A grow to `m` below `n` copies `n` slots into an `m`-slot cell. An `n` at or above 2^60 wraps `8n`. §5 question 5 already places every bound at compile time, so the fix applies that rule: `n` at `(refine I64 (>= 0) (< 2^59))`, `m` at `(refine I64 (>= n) (< 2^59))`. **R5**: both types check, with a literal length and with a variable length under its two guards, and a grow guarded `(<i k 4096)` false from a 4096-slot buffer checks. **R6**: the same grow guarded only `(<i k 0)` false is refused, `cannot prove refinement`. GHC meets the same fork at run time, `HSARRAYBASE:98 "in if r < 0 then error "Negative range size""`. `buf-from-arr`'s `n` is an existing `Arr`'s index, so it needs no new bound.

**The unrestricted handle with `E258`.** The O(1) freeze is safe exactly when no alias of the returned handle outlives the block. Each route out: a result naming `s` is refused by scoping (S2). A closure annotated bare in the block holds `st s` and is refused at the block's result; one checked against `A` with no annotation holds no `st s` and so cannot call an operation (`docs/arcs/parts/enforcement-N25.md` §10.1, the escape; `docs/arcs/parts/memory-discipline-M9.md` §8.2). An `Arr` or buffer whose element type names `s` names `s` itself. A crossing's parameter type is written outside `s`, so a handle cannot be handed to one. A handle packed with its region in a `data` whose field binds `(0 r Region)`, which §10.2 admits at a field, leaves, and every use then needs an ambient holding `st r`, which only a seal over `r` gives, and a seal binds a fresh region (`docs/arcs/parts/memory-discipline-M9.md:213-218`). A forged handle needs a constructor, which none has (P2) and the load check reads (question 10). A stale handle after `buf-grow` reaches the old cell only. The reading holds. Its limit: `Region` is `E39`'s step 4, unbuilt, so every refusal named is design text until this row's gate runs it.

**`buf-freeze` with no thaw, against G2.** One seal per run carries G2's asks: the weights live in one block across 720k ticks and every pass, a tick costs the store alone, a checkpoint is `buf-snapshot` at 8n bytes handed to a crossing in `e`, and a restore is `buf-from-arr` once per run. `M9`'s G2 (`:323-356`) holds the sketch. A run that resumes from a file builds its buffer inside the block from `Bytes`, through `bbuf-from-bytes` or a decode loop over `buf-put`, which is the same once-per-run copy. No O(1) thaw is needed, and FD-143 finds none safe (`records/findings.md:4654`).

**Refined indices from a table, question 14.** **R2** reruns T1 on that binary: an element of `(Buf s (refine I64 (>= 0) (< 4)) 8)` fed straight to `buf-get` on a `(Buf s I64 4)` checks. **R3** reruns T5: a table bounded under 5 passed where one bounded under 10 is declared answers `load: type mismatch`. One limit §7 G6 does not state: a grow of the target buffer from `n` to `m` leaves the table proven under `n`, and since entailment between variables is syntactic (`docs/definitions/status-ledger.md:223`), using its elements at `m` needs a re-proof or a table typed at `m`. It costs a consumer a guard and opens nothing.

**The mint packet.** The roster row (`docs/arcs/memory-discipline-arc.md:107`) reads `open`, and `--mint` refuses a row not `designed` (`tools/pack/pack.py:373`). `pack.py memory-discipline/M8 --start` moves it `open` to `designed` and leaves an existing design file as it is (`:1217-1231`). That move and the mint are the orchestrator's.

### 8.3 Fixes

| # | where | what |
|---|---|---|
| F1 | `:320`, `:321`, `:328` | the gate restated as a native judge with a shell front end, per `records/author-calls.md:546`; `memory-discipline/M9` named `E258` in the ledger row and the catalog row (`:318`). §8.4 |
| F2 | `:32-34`, `:433-434` | a clause printed twice; `.planning/LANGUAGE-LOBES-SYSTEM.md` and `.planning/NEUROMORPHIC-TRANSFORMER-MECHANICS.md` replaced by the benchmark |
| F3 | `:38`, `:52`, `:53`, `:54`, `:61`, `:126`, `:227`, `:342`, `:347`, `:422` | lines moved by `E39` step 2, and `ctx-narrow`'s line at the pin |
| F4 | `:52`, `:53`, `:54`, `:61` | the status ledger, the element ledger and the enforcement arc re-cited; the refinement rung IMPLEMENTED |
| F5 | `:185`, `:188`, `:199`, `:318`, `:320` | each length refined, `buf-grow`'s bound in its type, and the refusals in the ledger row |
| F6 | `:8`, `:308` | the mint blocks on nothing: `M9` is `E258`, and the build follows `E39`'s step 4 and `E258`. `status` from `blocked` to `draft`, as `M9`'s read at its audit |
| F7 | `:100`, `:196`, `:394` | `Bbuf` keeps the byte face; `:536` dissolved; P3, T1 and T5 rerun on the working tree's binary |

### 8.4 The gate

**Form.** The judge is `prog/gate-region-buffer.chiral`, a raw entry module built by `tools/test/judge.sh`'s `judge_build` with the promoted binary. Its front end is `tools/test/region-buffer.sh`, which builds and judges nothing itself (`tools/test/effect-row.sh:1-17`). `prog/gate-registration.chiral:850-862` admits a front end that calls `judge_build`, and one `run_phase` line in `tools/test/run-tests.sh` registers it, as Phase 58's registers `effect-row.sh` (`:405`). The listing rows read the second `Mach` instance, `lib/lowering/listing/mach.chiral`, through a probe of `prog/e256-closure-dispatch.prog`'s form. The allocation rows run each subject and read `heap-allocated` (`lib/ports/process.port:36`) at two update counts, as `tools/bench/neuron-loop.sh` does.

**Rows,** each on its program's meaning: a bound refused at each carrier; a negative length and a grow below the old length refused; an operation in a block whose row lacks `st s` refused; a write at two lengths, 0 B each and the same listing; one access field per read at each width; `rmw` at 0 B per update on `Buf`, `Hbuf` and `Bbuf`; a snapshot a later write does not move; a block that keeps its handle and returns it, the caller finding the frozen values; a round-trip through `seal-arr`, `seal-bytes` with `bbuf-used`, and `seal-harr`; the float-out pair of `docs/arcs/parts/memory-discipline-M9.md:294`; T1 to T9; U1; a lying declaration of each name; a buffer extern over a `data` with a constructor.

**Mutants.** Each is a literal patch to a scratch `lib/`, built by the front end, as `E39`'s are:

| mutant | breaks |
|---|---|
| the load check's type comparison answers true | every lying declaration |
| the emptiness read answers true | the constructor row |
| `Hbuf`'s store at the byte width | `seal-harr`'s round-trip |
| the word load scaled by 2 | `seal-arr`'s round-trip and the `Buf` listing row |
| `buf-snapshot` hands the same pointer on | the snapshot row |
| `buf-grow` copies nothing | the grow round-trip |
| `bbuf-used` stores nothing | `seal-bytes`' length |
| `seal-arr`'s arm absent from `E258`'s pass | the `seal-arr` rows, `extern does not lower` |
| `fold-instr` reuses the first `i-bnew` of an equal constant length | the float-out pair |

The kernel's refusals, the bound, the row and the length, are rows here; the mutants that open them are `E39`'s and Phase 30's, and this gate does not run them again.

**Size.** Compiler, about 390 lines in 16 files, as §6 lists them without the gate. Gate: the judge about 400, on `prog/gate-closure-dispatch.chiral` at 451 for 29 rows; the front end about 150 with its nine mutants, on `tools/test/closure-dispatch.sh` at 158; the probe about 80, on `prog/e256-closure-dispatch.prog` at 80; one line of `tools/test/run-tests.sh`. About 60 roots under `tools/test/samples/e<NN>/`, about 500 lines, most of them the lying declarations. The total is about 20 files and 1,020 lines beside the roots.

### 8.5 Prior art

GHC refuses a negative array size at run time (`HSARRAYBASE:95-98`, `safeRangeSize`), and every `newArray` path calls it (`:176`, `:194`); this row refuses it at compile time, by question 5's rule. GHC selects the slot width per element type (`HSARRAYBASE:1500`), and this row by carrier name, §7. No source was fetched. Queried: `safeRangeSize` and `Negative range` over the pinned sources, `HSARRAYBASE` the one match. Owed research unchanged: the width fork, only if the width family is reopened (§7, prior art).

### 8.6 Next

`python3 tools/pack/pack.py memory-discipline/M8 --start`, which moves the roster row `open` to `designed` and leaves this file as it is, then `--mint`. This run executed neither. Then `design-to-spec` on the minted element. The build waits on `E39`'s step 4 and on `E258`. Owed outside this file: `docs/arcs/parts/memory-discipline-M9.md:317` and `:396` name two seal arms, and this row has three, `seal-harr` the third; the roster row's *"Blocking condition: `M9`"* is met at mint.

### 8.7 For the author

Nothing blocks. F5 is a decision the run took by question 5's rule, and it is stated plainly in the report: a buffer's length is proven non-negative and below 2^59 at compile time, as its index is, so a caller with a runtime length writes two guards.
