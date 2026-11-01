---
row: memory-discipline/M4
arc: memory-discipline
title: alloc-dps, the emit buffer
kind: law
origin: new
req: 1
status: draft
updated: 2026-10-31
---

# memory-discipline/M4: alloc-dps, the emit buffer

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes. This row minted `E84`
> before the design stage moved ahead of the mint, so §6 here writes that element's closure.

## 1. The obligation

- **The row:** the emit buffer is written through `M8`'s byte buffer, so emit's allocation is
  linear in the output at a stated constant below today's. Rescoped at MD-06
  (`records/memory-discipline.md:64`).
- **Serves:** requirement 1 of [[arcs/memory-discipline-arc]],
  "Peak is bounded at a scope the program names: what a reset keeps plus what is allocated after it"
  (`docs/arcs/memory-discipline-arc.md:73`).
- **Goal:** [[goals/local-ai]], condition 1.

## 2. What the tree holds

**Bank:** [[banks/memory]] holds the buffer as a linear `(Pool n)` at `docs/banks/memory.md:41-44`
and the discipline as a profile clause at `:48-50`, and it names neither emit nor `E84`
(grep, 2026-10-31). The shards touching this row:

| what exists | where | rung | reached by |
|---|---|---|---|
| balanced concatenation, the quadratic's removal | `bcat-pairs` and `bcat-all` at `lib/lowering/mach/asm-reloc.chiral:138-154`, whose comment at `:134-137` prices the old form at 12 GB. The commit moving the tree here, `9a206fe4` of 2026-08-30, already carries it | IMPLEMENTED | `materialize`, `:156-158`, on every compile |
| a size pass, already run | `place` at `lib/lowering/mach/asm-reloc.chiral:50-61` walks every chunk and returns labels alone, and its final offset is the code's length | IMPLEMENTED | `assemble`, `:163` |
| a chunk list between codegen and bytes | `Asm` at `lib/lowering/mach/asm-reloc.chiral:25-32`; `x64-peep` at `lib/lowering/x64/mach.chiral:1321` rewrites it, so codegen cannot write finished bytes | IMPLEMENTED | `emit-with-peep`, `lib/lowering/mach/emit-core.chiral:564-567` |
| an in-place byte write, live today | `pool-create`, `pool-write`, `pool-read` and `pool-close` at `lib/ports/pool.port:26-31` | SEEDED by `docs/arcs/memory-discipline-arc.md:47`; its crossing runs at `tools/bench/neuron-loop.sh:40-46` | the bench and the probe below |
| `Bbuf` and `seal-bytes` | `docs/arcs/parts/memory-discipline-M8.md:188`, `:374`; `M8` reads `status: blocked` at its `:8` | DESIGNED | nothing. Its build waits on `M9` (`records/memory-discipline.md:62`) |
| a scope with a typed copy | `docs/arcs/parts/memory-discipline-M2.md:223-233`, `E82` | DESIGNED | the P5 prototype at that file's `:73` |
| the `Alloc` seam | `lib/lowering/x64/emit.chiral:9-15` hard-codes `alloc-growing` | ENFORCED | every compile. No probe below touches it or any file under `lib/memory/` |

**Method.** Scratch copy of `bin/`, `lib/`, `prog/` at `debe2c53`, compiler sha256
`6bdc4d389d86158f…`, self-compile `cmp` identical to it at 439,900 KiB. Each stand-in compiler
was built from the promoted one, then rebuilt by itself until two generations matched. A line
of `trace` over `heap-allocated` (`lib/ports/process.port:36`) marks each phase, and peak is
`ru_maxrss` from `os.wait4`. Subject: self-compile, 904,520 B of blob and 1,548,664 B of ELF.

### Where emit's bytes go

| step | where | B | share |
|---|---|---|---|
| `reify-all` and the image's gates | `lib/lowering/compile-emit.chiral:348-363` | 2,710,576 | 1.7% |
| `emit-program`: encoders and `cat2` | `lib/lowering/mach/emit-core.chiral:537-543` | 82,812,232 | 53.3% |
| `emit-data` and the append | `:546-552` | 4,347,280 | 2.8% |
| `x64-peep` | `lib/lowering/x64/mach.chiral:1321` | 4,250,184 | 2.7% |
| `place`, then `offs->tree` | `lib/lowering/mach/asm-reloc.chiral:50`, `:68` | 11,419,328 | 7.3% |
| `mat-chunks` | `:119-132` | 11,919,008 | 7.7% |
| `bcat-all`, 18 rounds | `:147-154` | 33,264,704 | 21.4% |
| `assemble-elf`, three whole-image copies | `lib/lowering/compile-emit.chiral:143-151`, `lib/lowering/x64/elf.chiral:79-82` | 4,659,784 | 3.0% |
| **emit, total** | | **155,383,752** | |

The rows fall 656 B short of the total, which is the traces' own cells. A buffer reaches the last
three rows, 49,843,496 B, 32.1%. The other 67.9% is allocated before the first finished byte exists. How `emit-program`'s share divides between encoder cells and
list appends is unmeasured.

### Is there a quadratic

**Emit holds none.** 14 of the tree's program roots from 57,720 B to 1,606,008 B of ELF, 27.8x,
allocate 88.5 to 100.3 B per ELF byte in emit, 1.13x. `bcat-all` alone rises from 15.9 to
21.5 B per byte. That rise is `N log M`, one round of the output's size per doubling of the chunk
count. `emit-program` stays at 45.3 to 53.5. The row's reading of
`docs/elements/catalog.md:334` as stale holds.

**One quadratic exists, in `nb-bcat`, on the input.** `read-fd-go` at
`lib/lowering/compile-all.chiral:47-52` runs `(bcat acc chunk)` over 64 KiB reads, ahead of
`compile-front`. On today's self-compile input it allocates **8,756,208 B**.

| input, B (blob with a comment prefix) | `read-fd-all` allocates, B |
|---|---|
| 904,520 | 8,756,208 |
| 1,953,096 | 34,446,704 |
| 3,001,672 | 76,914,416 |
| 5,098,824 | 212,181,488 |
| 9,293,128 | 684,042,224 |
| 17,681,736 | 2,433,070,064 |

Input grows 19.5x and allocation 278x. A list of chunks through `bcat-all` takes the first row
to 5,388,608 B, a scratch change of 7 lines. No roster row holds it, and no input in this tree
is large enough to feel it. §5 question 3.

### Size pass or growth

FD-145 §4 pins the limit at `records/findings.md:4760`: a destination costs the callee's result
size at the call, and `MDDPS17:741` names a data-dependent size as what it does not cover.
That limit holds for `emit-program`, whose output size is known only by running it. It does not
bite at `materialize`, because the size is already there: `place` has walked the list by then.

Every stand-in below writes chunks in place and reserves 344 B ahead of the code for the ELF
header and entry stub. `bblit`, one scratch row in `prim2lib-table` routing to `nb-copy`
(`lib/lowering/tal/bytes.chiral:60`), stands in for `Bbuf`'s writes. Each compiles
`prog/paren-audit.prog` to bytes `cmp` identical to the promoted compiler's output.

| shape | emit total, B | materialize and ELF, B | peak, no scopes | wall, median of 5 |
|---|---|---|---|---|
| today | 155,383,752 | 49,843,496 | 439,900 KiB | 0.86 s |
| **two passes**: length from a walk that allocates nothing, buffer allocated once | **115,224,104** | 9,549,496 | 402,136 KiB | 0.79 s |
| **growth**: 64 KiB doubling, a check per chunk, a trim at the end | 119,365,520 | 13,678,328 | 406,172 KiB | 0.81 s |
| **the live `Pool`**, no new primitive, `assemble-elf` unchanged | 119,856,160 | 14,205,856 | 406,488 KiB | 0.80 s |

Of the two passes' 9,549,496 B, 7,982,384 B is `apply-enc`'s cells over 56,232 relocations, at
`lib/lowering/mach/asm-reloc.chiral:98-114`. The two-pass constant is 68.3 to 74.4 B per ELF byte
over six roots from 57,720 B to 1,606,008 B, against 88.5 to 100.3. Growth costs 4,141,416 B more,
of which 1,552,928 B is the trim that `bbuf-used` (`docs/arcs/parts/memory-discipline-M8.md:372`)
would remove. Wall ran on a shared box with other agents live, so the three shapes do not separate.

**Growth does not fit the seal.** `bin/chirality check` on stand-ins shaped as `seal-bytes` at
`docs/arcs/parts/memory-discipline-M8.md:374`, with `E39`'s seat unbuilt, so at a bare `=>`:

| # | block | result |
|---|---|---|
| G1 | `(seal-bytes n …)` over `(bnew s n)` | OK |
| G2 | `(seal-bytes n …)` over `(bgrow s n m (bnew s n))` | `load: type mismatch` |
| G3 | `(seal-bytes m …)` over the same grow | OK, which needs the final size named outside the block |

So a seal over a growing buffer needs its final length ahead of the block, and at that point
nothing grew for a reason. An upper bound with `bbuf-used` passes the checker and over-reserves.
`docs/arcs/parts/memory-discipline-M8.md:110` reads
*"`M4`'s builder does not know its final length"*, and the tree's `place` refutes it.

**Prior art.** FD-145 §4 (`records/findings.md:4760-4762`): Shaikhha's destination, its cost and
named limit, its doubling as a runtime detail at `MDDPS17:534`, and the transform of Bour et al.,
which saves stack and leaves every heap cell allocated. FD-145's table row at `records/findings.md:4816`
already refuses the flat-peak gate. Queries `two-pass`, `two pass`, `size pass`, `assembler`,
`relax` and `builder` over `records/findings.md` find no row on how an assembler sizes its output.
That research is owed only if this row reopens, and nothing here waits on it.

### What `M4` adds to `M2`

`M2`'s P5 stand-in, rebuilt on this tree: `scope-mark`, `scope-zero`, `scope-set` and its generated
copy, with a scope each around `compile-front` and `back-program`. The third scope is a surface
copy of `List Asm` around `emit-program` in `emit-with-peep`, in the same double-copy form. Each of
the four compilers reproduces itself, and all four compile `paren-audit` to the bytes the same
source's unscoped compiler gives, stubs included. Each emit cursor is the run's highest: on a scoped
run, the trace taken before the copy plus the copy's window.

| subject | peak | emit's high cursor, B |
|---|---|---|
| P5, two scopes | 219,312 KiB, 224.6 MB | 173,007,976 |
| P5 and the two-pass buffer | **199,724 KiB** | 132,408,848 |
| P5 and a third scope around `emit-program` | **199,724 KiB** | 117,104,688 |
| P5, the third scope and the buffer | 199,988 KiB | 117,227,496 |

**`M4`'s reach is 19,588 KiB, 8.9%, and a third scope reaches the same number.** Once either lands,
the peak belongs to `back-program`, and the buffer on top of the third scope lowers nothing.
The third scope leaves emit's high cursor 15 MB below the buffer's, keeps 14,648,424 B across its
reset, and depends on neither `M8` nor `M9`'s seal.

`M2`'s text needs two corrections from this table. Its `docs/arcs/parts/memory-discipline-M2.md:94`
states the two-reset heap as 155.2 MB plus 3.3 MB, and the cursor at emit's start reads
15,695,336 B, since `read-fd-all`'s 8.76 MB and both survivors sit below `back-program`'s and
emit's marks. That is the 15 MB its `:95-96` leaves unattributed. Its `:233` refuses a third scope because *"`emit-elf-m`'s result is followed by exit"*, which holds for
a scope around the whole of emit and does not reach one around `emit-program`.

**Requirement 1's own subject emits nothing.** `prog/prose-lint.prog` reaches 678 MB under `M2` alone
(`docs/arcs/parts/memory-discipline-M2.md:69`), with no emit phase in it. The self-compile fits
`MemTotal` 8,153,320 kB at 224 MB (`:56`, `:73`). At 100 B per byte, today's emit alone meets that
memory at about 80 MB of ELF, and the largest output in this tree is 1,606,008 B.

## 3. The delta

Subtracting §2:

| the row asks | measured |
|---|---|
| `nb-bcat`'s emit quadratic gone | gone, at `lib/lowering/mach/asm-reloc.chiral:138-154` |
| emit's allocation linear in the output | holds, 88.5 to 100.3 B per ELF byte over 27.8x |
| a stated constant below today's | not built. Reachable at 68.3 to 74.4 B per byte, 25.8% of emit's total |
| that constant bearing on requirement 1 | zero on its subject, and zero on self-compile beyond a third scope |

The constant is the row's whole remaining content. It buys no peak beyond what one more scope in
`M2`'s own row buys, on a compile that under `M2` fits the box 37x over. The remainder is also no
discipline: a `materialize` rewrite changes no `Alloc` field and no profile clause selects it, so `M5` has
nothing to compose. What it leaves standing is 53.3% of emit, in codegen, where the output's
size is unknown and FD-145 §4's limit does bite.

**Verdict:** `closed`. The shards that cover it: `bcat-all` for the quadratic, `M2` for the peak.

**State at build, if this row reopens as written: blocked.** The shape sits behind `M8`, which sits
behind `M9`, which sits behind `E39`'s seat at `enforcement/N25` and the unreviewed author calls at
`records/author-calls.md:745` and `:747`. `docs/arcs/parts/memory-discipline-M8.md:508` adds that one
fall of `:745` lowers every seal arm to a copy, so this buffer would pay a second one.

**Reopen trigger, for `revisit`.** A program whose emit phase sets the compile's peak with the third
scope in place, measured. Today emit's high cursor stands 32 MB under the 149.6 MB that `back-program`'s
span reaches by addition (8.76 MB, 3.29 MB, 134.2 MB, its 3.31 MB copy). A shape already known: two passes, from `place`,
with `Bbuf` once built, or the live `Pool` today.

## 4. The shapes

Closed by §3. §2's tables hold the forms that were tested.

## 5. The call

Closed by §3.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | `M8`'s `Bbuf` with growth, or two passes? | RESOLVED: two passes, were the row to reopen | §2: `place` already holds the size, growth costs 4,141,416 B more, and G2 refuses it at the seal |
| 2 | Does a third scope belong in `emit-with-peep`? | DEFERRED(`memory-discipline/M2`) | §2's table. Its §5 question 2 owns the list of scopes, and it is under audit |
| 3 | `read-fd-go`'s quadratic | owed row, carried out of this run | No roster row holds it. Its shape is forced, a list of chunks through a balanced join, so the row is `direct`. `lib/evidence/test-floor.chiral:308` and `:561` read through it too. Opening the row is outside this run's surface |
| 4 | Does `M8` keep `buf-grow` and `bbuf-used`? | DEFERRED(`memory-discipline/M8`) | Growth's one named consumer at `docs/arcs/parts/memory-discipline-M8.md:110` and `:175-176` is this row, and no other consumer's text names either operation. `M8`'s DESIGN audit is next |
| 5 | Does `M8` stand without this consumer? | RESOLVED: yes | The ruling at `records/author-calls.md:534` is on the write and on `LE25`. P2, P3, P5 and `LE25` remain, and the unit lane holds weights in `Bbuf` (`docs/arcs/parts/memory-discipline-M8.md:178`, `docs/benchmarks/neuron-loop-allocation.md:159`). `docs/arcs/parts/memory-discipline-M8.md:26-27` and Shape C's bill at `:143-145` lean on this row and owe a rewording. `records/memory-discipline.md:23` still cites that ruling at `:533` |

## 6. The mint packet

- **Elements:** none. `E84` is minted and closes, so the mint step does not run.
- **Band:** none drawn. `E81-E85` stands advisory.
- **Catalog row:** `docs/elements/catalog.md:334` keeps its number and gains: `⚑ **Closed 2026-10-31, memory-discipline/M4.** Emit's quadratic left at asm-reloc's balanced join before the 2026-08-30 migration, and a third E82 scope reaches the peak this element's buffer does. docs/arcs/parts/memory-discipline-M4.md §2.`
- **Ledger row:** `docs/elements/ledger.md:175` reads `| E84 | alloc-dps | superseded | `alloc-dps` (destination-passing), reshaped into E82's scopes (`memory-discipline/M2`). | | SH |`. The ledger's `superseded` keeps the row (`docs/elements/ledger.md:30-32`).
- **Size:** 0 lines under `lib/`. The two-pass stand-in was about 35 lines across two files, the basis for any reopening.
- **Writes this closure owes outside this file, each for the arc's owner:**
  - the roster row's state, `docs/arcs/memory-discipline-arc.md:103`, and the coverage at `:114-115`;
  - requirement 5's naming of `M4` as its byte consumer at `:82`;
  - `.planning/MEMORY-DISCIPLINE-ARC.md:94`, and `E85`'s *"dps emit"* at `docs/elements/catalog.md:335`, which `M5` reads;
  - three claims that `M4` owns a caller's span-join quadratic: `docs/arcs/display-calculus-arc.md:266-267`, `:297` and `docs/definitions/status-ledger.md:201`. That workload is real and it is no emit buffer, so it needs `M8` or a row of its own;
  - `docs/arcs/lowering-and-emit-arc.md:405`, and `docs/arcs/emitted-speed-arc.md:88`, on the same line.
- **Related:** [[arcs/parts/memory-discipline-M2]], [[arcs/parts/memory-discipline-M8]], [[arcs/parts/memory-discipline-M9]], [[records/memory-discipline]], [[banks/memory]].
