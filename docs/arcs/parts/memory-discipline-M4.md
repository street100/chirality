---
row: memory-discipline/M4
arc: memory-discipline
title: alloc-dps, the emit buffer
kind: law
origin: new
req: 1
status: audited
updated: 2026-11-07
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
| `Bbuf` and `seal-bytes` | `docs/arcs/parts/memory-discipline-M8.md:188`, `:374`; `M8` reads `status: blocked` at its `:8` | DESIGNED | nothing. Its build waits on `M9` (`records/memory-discipline.md:62`). ⚑ **This read DESIGNED, `M8` blocked and its build behind `M9`, corrected 2026-11-07, MD-12.** `M8` is `E259`, its SPEC `audited` (`docs/elements/specs/E259-region-indexed-buffer-SPEC.md:6`) and its build in progress; `M9` is `E258`, built (`docs/elements/ledger.md:511`), and `E39` is built (`:116`). `seal-bytes` is `(=> (row e) (0 n I64) (0 e Row) (1 k (=> (row (st s) e) (0 s Region) Unit (Bbuf s n))) Bytes)`, and `bbuf-grow` and `bbuf-used` stay (SPEC `:147-148`). `buf-lib` links only into an image that calls one of its names (`:74`), so the compiler gains it the day emit writes a `Bbuf`. `Bbuf` has no bulk write: a chunk goes in byte by byte through `bbuf-put` |
| a scope with a typed copy | `docs/arcs/parts/memory-discipline-M2.md:223-233`, `E82` | DESIGNED | the P5 prototype at that file's `:73`. ⚑ **This read DESIGNED, corrected 2026-11-07, MD-12.** `E82`'s SPEC is `audited` (`docs/elements/specs/E82-alloc-region-named-scope-reset-SPEC.md:6`), scopes `front-load`, `front-round` and `back-program-x` (`:31`, `:135`), and leaves *"a scope around `emit-elf-m`, design question 2"* deliberately unbuilt (`:543`). `M2`'s `:233` still reads *"No third"* |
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

**Over the output, across this tree's programs, emit holds none.** 14 of the tree's program roots from 57,720 B to 1,606,008 B of ELF, 27.8x,
allocate 88.5 to 100.3 B per ELF byte in emit, 1.13x. `bcat-all` alone rises from 15.9 to
21.5 B per byte. That rise is `N log M`, one round of the output's size per doubling of the chunk
count. `emit-program` stays at 45.3 to 53.5. The row's reading of
`docs/elements/catalog.md:334` as stale holds. All 38 roots that compile read 88.5 to 100.3, and the
line holds past the tree's largest output:

| subject | ELF, B | emit, B | B per ELF byte |
|---|---|---|---|
| self-compile | 1,548,664 | 155,276,880 | 100.3 |
| its defs twice | 3,015,032 | 306,816,392 | 101.8 |
| four times | 5,951,864 | 614,959,104 | 103.3 |
| eight times | 11,821,432 | 1,239,082,472 | 104.8 |

**Inside one function, emit holds two, and `nb-bcat` is in neither.** Both sit in `emit-program`. The
phases after it stay linear in these subjects. One generated function at a time:

| one function | source, B | ELF, B | emit, B | B per ELF byte | peak, KiB |
|---|---|---|---|---|---|
| `case` nested 100 deep | 12,159 | 61,816 | 7,989,976 | 129.3 | 13,072 |
| 1,000 deep | 45,459 | 131,448 | 253,306,288 | 1,927 | 300,176 |
| 2,000 deep | 84,459 | 205,176 | 982,269,528 | 4,787 | 1,131,536 |
| 4,000 deep | 162,459 | 360,824 | 3,880,993,232 | 10,756 | 4,412,304 |
| the same 4,000 arms, balanced | 162,426 | 360,824 | 61,773,320 | 171 | 122,896 |
| `let` chain of 1,000 | 34,357 | 90,488 | 31,024,184 | 343 | 311,184 |
| 2,000 | 63,357 | 127,352 | 105,376,608 | 827 | 1,200,912 |
| 4,000 | 121,357 | 201,080 | 397,972,424 | 1,979 | 4,738,832 |

The nest is `cat2` copying each arm's whole `body` once per level, at
`lib/lowering/mach/emit-core.chiral:221` and `:515`. With `cenv-step` stubbed, 2,000 deep still
allocates 886,603,208 B. The chain is the constant environment, `cenv-del` at `:26-33`, walked per
instruction: the same stub takes 4,000 to 14,796,368 B, 66.8 B per byte. A buffer at `materialize`
reaches neither. The tree's deepest `case` nest is 21, in `vim-normal-op` and `vim-command-run` at
`prog/scriba/command-loop.chiral`, so no root feels this. No roster row names either site.

**`nb-bcat`'s quadratic stands wherever a caller accumulates.** `bcat-all` removed emit's site alone:

| site | what grows it | allocated, B |
|---|---|---|
| `scan-str-go`, `lib/protocol/json.chiral:202-239`, once per byte, reached from `json-parse` at `prog/prapanca/backend.chiral:128` and `prog/shilpa/turn.chiral:429` | a JSON string's length | 16,002: 128,704,080. 32,002: 513,408,080. 64,002: 2,050,816,080. 128,002: killed by the box |
| `scan-str`, `lib/surface/sexp.chiral:200-206`, once per byte, in `compile-front` | one string literal | 16,000: 129,199,944. 64,000: 2,051,311,944. 128,000: compiler killed at 7,581,256 KiB, on 136,706 B of source |
| `cx-blocks`, `lib/crypto/chacha.chiral:187-188`, once per block | the message | 131,072: 156,139,968, `docs/benchmarks/crypto-kernel-allocation.md:268` reproduced |
| `recv-all`, `lib/protocol/http.chiral:405`, per 4,096 B | a response body, to `MAX-BODY`, 67,108,864 | read, unrun |
| `read-fd-go`, below, and its copies `prog/scriba/file-io.chiral:47`, `prog/shilpa/tools-fs.chiral:42`, `prog/optimizer-census.prog:63`, `slurp-fd` at `lib/module/resolve.chiral:74` | the file, and a pipe's write size | the table below |

A model's reply reaches `json-parse` whole, so a 64 KB string in one costs 2 GB, under the goal this
arc serves.

**`read-fd-go`, on the input.** `read-fd-go` at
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
to 5,388,608 B, a scratch change of 7 lines. Short reads raise it: 904,756 B through a pipe written
512 B at a time allocates 69,401,768 B against 8,756,688 B. It runs on every `chirality compile`
(`prog/compiler.prog:17`), per file in `prog/prose-lint.prog:236`, `prog/paren-audit.prog:217`,
`prog/shape-census.prog:600` and `prog/wield.prog:41`. The tree's largest file,
`records/findings.md` at 2,660,459 B, costs 61,813,960 B. No roster row holds the cost.
`binary-split/B1` (`docs/arcs/binary-split-arc.md:111`) holds the reader's home, and it is the seat a
fix lands on. §5 question 3.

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
reset, and depends on neither `M8` nor `M9`'s seal. ⚑ **Corrected 2026-11-07, MD-12: no row takes the third scope.** `M2` keeps *"No third"* and `E82`'s SPEC builds none, so on `E82`'s shape emit is the last unscoped phase and sets the projected heap peak at 188.1 MB against `back-program-x`'s 161.0 MB. The buffer reaches 27.1 MB of it, §8.

`M2`'s text needs two corrections from this table. Its `docs/arcs/parts/memory-discipline-M2.md:94`
states the two-reset heap as 155.2 MB plus 3.3 MB, and the cursor at emit's start reads
15,695,336 B, since `read-fd-all`'s 8.76 MB and both survivors sit below `back-program`'s and
emit's marks. That is the 15 MB its `:95-96` leaves unattributed. Its `:233` refuses a third scope because *"`emit-elf-m`'s result is followed by exit"*, which holds for
a scope around the whole of emit and does not reach one around `emit-program`.

**Requirement 1's own subject emits nothing.** `prog/prose-lint.prog` reaches 678 MB under `M2` alone
(`docs/arcs/parts/memory-discipline-M2.md:69`), with no emit phase in it. The self-compile fits
`MemTotal` 8,153,320 kB at 224 MB (`:56`, `:73`). At 100 B per byte, today's emit alone meets that
memory at about 80 MB of ELF on a function shaped like this tree's, and the largest output in this tree is 1,606,008 B. The nest above reaches 4,412,304 KiB on 360,824 B of ELF.

## 3. The delta

Subtracting §2:

| the row asks | measured |
|---|---|
| `nb-bcat`'s emit quadratic gone | gone, at `lib/lowering/mach/asm-reloc.chiral:138-154` |
| emit's allocation linear in the output | holds across this tree, 88.5 to 100.3 B per ELF byte over 27.8x, and 104.8 at 11.8 MB. Fails inside one function: nested `case` and a long `let` chain are quadratic in `emit-program`. Tree's depth 21, onset near 100. The buffer reaches neither |
| a stated constant below today's | not built. Reachable at 68.3 to 74.4 B per byte, 25.8% of emit's total |
| that constant bearing on requirement 1 | zero on its subject. On self-compile, zero beyond a third scope if `M2` builds one. Without `M2`, 37,764 KiB, 8.6%. ⚑ **Corrected 2026-11-07, MD-12.** No row builds the third scope. On `E82`'s SPEC shape the buffer takes the projected heap peak from 188.1 MB to 161.0 MB, 27.1 MB; unscoped, the live `Pool` form measures 37,632 KiB off peak RSS at `f91daa76`, §8 |

The constant is the row's whole remaining content. It buys no peak beyond what one more scope in
`M2`'s own row buys, on a compile that under `M2` fits the box 37x over. The remainder is also no
discipline: a `materialize` rewrite changes no `Alloc` field and no profile clause selects it, so `M5` has
nothing to compose. What it leaves standing is 53.3% of emit, in codegen, where the output's
size is unknown and FD-145 §4's limit does bite.

**Verdict:** `closed` proposed, for the buffer alone, held by §7's FLAG. The shards that cover it: `bcat-all` for emit's chunk quadratic, `M2` for the peak. ⚑ **This read `closed` proposed; reopened 2026-11-07, MD-12.** Both premises moved: no row builds the third scope (`docs/elements/specs/E82-alloc-region-named-scope-reset-SPEC.md:543`), and the floor under `Bbuf` is two builds closer, `E39` and `E258` built and `E259` building. The buffer now buys peak no other row buys. `element-design` re-runs this row from §8.

**The closure is conditional on `M2`.** The third scope exists only as a stand-in. `M2`'s audit is
BLOCKED at `records/author-calls.md:750`, `E82` has not moved past `design`, and `M2`'s §5 question 2
reads *"No third"* at `docs/arcs/parts/memory-discipline-M2.md:233`. Should `M2` fall or refuse the
scope, the buffer's reach is 439,900 KiB to 402,136 KiB, on a compile fitting the box 18.5x over,
and requirement 1's subject still emits nothing. The closure stands on those two facts then, at a
named cost of 37,764 KiB, with `revisit` the route. ⚑ **2026-11-07, MD-12: the condition failed.** `M2` refused the scope and `E82`'s SPEC builds none. Both facts still hold: requirement 1's subject emits nothing, and the scoped self-compile projects at about 241 MB against 8,153,320 kB, 33x. The named cost is 37,632 KiB unscoped, measured, and 27.1 MB of the scoped projection, §8.

**State at build, if this row reopens as written: blocked.** The shape sits behind `M8`, which sits
behind `M9`, which sits behind `E39`'s seat at `enforcement/N25` and the unreviewed author calls at
`records/author-calls.md:745` and `:747`. `docs/arcs/parts/memory-discipline-M8.md:508` adds that one
fall of `:745` lowers every seal arm to a copy, so this buffer would pay a second one. ⚑ **Corrected 2026-11-07, MD-12.** `E39` and `E258` are built and `E259`'s SPEC is audited, its build in progress, so the shape waits on `E259`'s promotion alone.

**Reopen trigger, for `revisit`.** `M2` falling or refusing the third scope, or a program whose `materialize` and ELF steps set the compile's peak with the third
scope in place, measured. A nest 2,000 deep already sets it from `emit-program`: 958,628 KiB with the scope and 964,516 KiB with the buffer, so that case is the two rows of §5 question 6 and reopens nothing here. On the self-compile, today emit's high cursor stands 32 MB under the 149.6 MB that `back-program`'s
span reaches by addition (8.76 MB, 3.29 MB, 134.2 MB, its 3.31 MB copy). A shape already known: two passes, from `place`,
with `Bbuf` once built, or the live `Pool` today. ⚑ **2026-11-07, MD-12: met.** `M2` refused the third scope, and on `E82`'s projected shape emit stands 27.1 MB above `back-program-x`'s span, where it stood 32 MB under.

## 4. The shapes

Closed by §3. §2's tables hold the forms that were tested. ⚑ **Reopened 2026-11-07, MD-12: the shapes are §9.4.**

## 5. The call

Closed by §3. ⚑ **Reopened 2026-11-07, MD-12: the call is §9.5, and it waits on `records/author-calls.md:751`.**

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | `M8`'s `Bbuf` with growth, or two passes? | RESOLVED: two passes, were the row to reopen | §2: `place` already holds the size, growth costs 4,141,416 B more, and G2 refuses it at the seal |
| 2 | Does a third scope belong in `emit-with-peep`? | DEFERRED(`memory-discipline/M2`) | §2's table. Its §5 question 2 owns the list of scopes, reads *"No third"* at `docs/arcs/parts/memory-discipline-M2.md:233`, and its audit is BLOCKED at `records/author-calls.md:750`. §3 states the closure's condition |
| 3 | `nb-bcat`'s accumulators: `read-fd-go`, `scan-str`, `scan-str-go`, `recv-all`, `cx-blocks` | owed rows, carried out of this run | No roster row holds the cost. `binary-split/B1` holds the reader's home. `read-fd-go`'s shape is forced, a list of chunks through a balanced join, so the row is `direct`. `lib/evidence/test-floor.chiral:308` and `:561` read through it too. Opening the row is outside this run's surface. ⚑ **2026-11-07, MD-12.** At `f91daa76` a 16,000-byte JSON string costs 128,704,080 B in `json-parse` and a 16,000-byte literal adds 125,952 KiB to the compiler's peak; `read-fd-all` costs 9,861,464 B on the compiler's own 965,614 B blob. *"The balanced join"* was today's form; a sized fill is linear at the output's length (§8). The owner is open at `records/author-calls.md:751`, `unreviewed` |
| 4 | Does `M8` keep `buf-grow` and `bbuf-used`? | DEFERRED(`memory-discipline/M8`) | Growth's one named consumer at `docs/arcs/parts/memory-discipline-M8.md:110` and `:175-176` is this row, and no other consumer's text names either operation. `M8`'s DESIGN audit is next. It weighs §5 question 3 too: `read-fd-go` and `recv-all` have no final length until EOF, and `Bbuf` keeps one named consumer, row 5. ⚑ **2026-11-07, MD-12: resolved by `M8`.** `E259`'s SPEC keeps `bbuf-grow` and `bbuf-used` (`docs/elements/specs/E259-region-indexed-buffer-SPEC.md:147`). G2 still refuses growth under `seal-bytes` at its declared type, §8 |
| 5 | Does `M8` stand without this consumer? | RESOLVED: yes, for `Buf`. `Bbuf` goes to `M8`'s audit, row 4 | The ruling at `records/author-calls.md:534` is on the write and on `LE25`. P2, P3, P5 and `LE25` remain, on word slots (`docs/arcs/parts/memory-discipline-M8.md:175-178`). `Bbuf`'s one remaining named consumer is the unit lane's weights (`:178`), whose signed reads `docs/benchmarks/neuron-loop-allocation.md:159` says break the one-load promise. `crypto-primitives/K20` routes the Bytes path to `M8` at `docs/arcs/parts/crypto-primitives-K20.md:206` without naming the carrier. `docs/arcs/parts/memory-discipline-M8.md:26-27` and Shape C's bill at `:143-145` lean on this row and owe a rewording. `records/memory-discipline.md:24` still cites that ruling at `:533` |
| 6 | Who owns `emit-program`'s two function-local quadratics? | owed rows, carried out of this run | `cat2` at `lib/lowering/mach/emit-core.chiral:221`, `:515` and `cenv-del` at `:26-33`. Their shape is an emit-side fix, and the buffer reaches neither. `lowering-and-emit`'s G7 (`docs/arcs/lowering-and-emit-arc.md:156`) is the nearest and names neither |

## 6. The mint packet

- **Elements:** none. `E84` is minted and closes, so the mint step does not run. ⚑ **Superseded 2026-11-07, MD-12: `E84` stays and is rewritten as the sized byte builder, §9.6. Every bullet below is the 2026-10-31 closure and no longer the packet.**
- **Band:** none drawn. `E81-E85` stands advisory.
- **Catalog row, on §7's FLAG:** `docs/elements/catalog.md:334` keeps its number and gains: `⚑ **Closed 2026-10-31, memory-discipline/M4.** Emit's chunk quadratic left at asm-reloc's balanced join before the 2026-08-30 migration, and a third E82 scope, if M2 takes it, reaches the peak this element's buffer does. nb-bcat's quadratic in callers stays open with no owner. docs/arcs/parts/memory-discipline-M4.md §2.`
- **Ledger row, on §7's FLAG, unsound as drawn:** `docs/elements/ledger.md:175` reads `| E84 | alloc-dps | superseded | `alloc-dps` (destination-passing), reshaped into E82's scopes (`memory-discipline/M2`). | | SH |`. The ledger's `superseded` keeps the row (`docs/elements/ledger.md:30-32`).
- **Size:** 0 lines under `lib/`. The two-pass stand-in was about 35 lines across two files, the basis for any reopening.
- **Writes this closure owes outside this file, each for the arc's owner:**
  - the roster row's state, `docs/arcs/memory-discipline-arc.md:103`, and the coverage at `:114-115`;
  - requirement 5's naming of `M4` as its byte consumer at `:82`;
  - `.planning/MEMORY-DISCIPLINE-ARC.md:94`, and `E85`'s *"dps emit"* at `docs/elements/catalog.md:335`, which `M5` reads;
  - three claims that `M4` owns a caller's span-join quadratic: `docs/arcs/display-calculus-arc.md:266-267`, `:297` and `docs/definitions/status-ledger.md:201`. That workload is real and it is no emit buffer, so it needs `M8` or a row of its own;
  - `docs/arcs/lowering-and-emit-arc.md:405`, and `docs/arcs/emitted-speed-arc.md:88`, on the same line;
  - `crypto-primitives/K20`'s routing of `bcat`'s quadratic to this row at `docs/arcs/parts/crypto-primitives-K20.md:70`, `:104`, `:115`, `:132` and `:206`. `K57` and `K58` take their output's form from it through `K20`;
  - `M8`'s other readings of this row at `docs/arcs/parts/memory-discipline-M8.md:29`, `:175`, `:318`, `:342`, `:344`, and `docs/arcs/parts/memory-discipline-M9.md:29`.
- **Related:** [[arcs/parts/memory-discipline-M2]], [[arcs/parts/memory-discipline-M8]], [[arcs/parts/memory-discipline-M9]], [[records/memory-discipline]], [[banks/memory]].

## 7. What the DESIGN audit ran, and what it adds

Scratch copy at compiler `6bdc4d38…`, `HEAD` `26849d02`. Phase marks by `heap-allocated`. Peaks by `wait4`, runs of 3.

| claim | re-run | result |
|---|---|---|
| emit, self-compile | marks at `lib/lowering/compile-all.chiral:20-34` | 155,276,880 B, 100.3 B per ELF byte, against 155,383,752 on a blob 236 B shorter. Holds |
| 88.5 to 100.3 | every root under `prog/` outside `samples/` | 38 compile, 88.5 to 100.3. Holds |
| the line at scale | the blob with its defs renamed and appended, `x64` and `alloc-growing` kept single | §2's first table. Holds to 11.8 MB, up 1.5 B per doubling |
| *"Emit holds none"* | one generated function | §2's second table. Refuted inside one function. Fixed in §2 and §3 |
| *"One quadratic exists"* | `json-parse`, a literal, `chacha-xor`, `read-fd-all` | §2's third table. Refuted. Fixed |
| `read-fd-go` | `read-fd-all` on 904,756 B to 7,238,048 B | 8,756,688, 30,292,864, 111,900,400, 421,916,088. 3.7x per doubling. Holds |
| the stand-ins' peaks | the design run's compilers, unchanged | 219,292 to 219,312, 199,724, 199,724, 199,988, and 439,900, 402,136, 406,172, 406,488 KiB. Holds |
| third scope equals buffer, at scale | the same four on 3,015,032 B and 5,951,864 B of ELF | 390,444 and 390,444 KiB; 789,164 and 789,164 KiB. P5 alone 429,104 and 869,680. Holds |
| G1 to G3 | `bin/chirality check` on the design run's three blocks | OK, `load: type mismatch`, OK. Holds |
| `place` holds the size | `lib/lowering/mach/asm-reloc.chiral:50-61` | It tracks the offset and returns `acc` alone, so the size is computed and discarded. `mat-chunks` at `:119-132` advances the same offsets. A one-field return or a second walk reads it. Holds as §2 states it |
| the stream path, `tools/bench/neuron-loop.sh` | both drivers, scratch copy | `cx-blocks` 156,139,968 B at 131,072. `rmw` 56 B per update, flat, no `bcat`. Neither is this row by its name, the emit buffer. `cx-blocks` is `K20`'s routing, §6. `neuron-loop` reads `M8`, `M2` and `M3` at `docs/benchmarks/neuron-loop-allocation.md:200-212` and names no `M4` remedy |
| citation | `records/memory-discipline.md:23` | The `:533` cite is at `:24`. Fixed |

**Prior art.** Unchanged from §2, FD-145 §4. Queries `difference list`, `dlist`, `string builder`, `StringBuilder` over `records/findings.md` find nothing, and `append` with `quadratic` finds only a line-breaking row at `:546`. How published compilers append code lists and how a language keeps a byte accumulator linear stays unpinned, and it is owed to whichever row takes §5 questions 3 and 6.

**FLAG, author-tier.** Retiring a minted element. `docs/elements/ledger.md:30-32` defines `superseded` as work reshaped into a different element named in the Title cell, and §6 names `E82`. `E82` takes the peak reach alone, on a scope its design refuses. `E84`'s catalog subject is `nb-bcat`'s quadratic, and none of that moved to any element. `E166`'s row at `docs/elements/ledger.md:314` records the same gap as an author call. **Does `E84` close as `superseded` by `E82`, stay at `design` rescoped to `nb-bcat`'s accumulators, or stop with no successor, a state the ledger has no name for?**

## 8. Against `E259` and `E82`'s SPEC, on the committed binary

`HEAD` `f91daa76`, `bin/chirality-bin` sha256 `de80e2ba…`, 1,675,640 B. `E259` is not built, so
no stand-in compiler was built: a probe root imports `lowering/compile-all`, runs the compiler's own
phases with `heap-allocated` marks between emit's steps, and is compiled once by the committed
binary. Its self-compile output is `cmp` identical to `bin/chirality-bin`, and its small-root output
to the committed compiler's. Every run was capped at 500 MB resident by a watchdog, since every ELF
here reserves 64 GiB at start (`lib/lowering/compile-emit.chiral:50`) and an address-space limit
refuses the arena.

**Emit today.**

| step | self-compile, B | `prog/resolve.prog`, B |
|---|---|---|
| `reify-all` and the gates | 2,925,392 | 308,216 |
| `emit-program` | 88,453,928 | 3,973,704 |
| `emit-data`, `mach-fin` and the join | 4,731,752 | 240,392 |
| `x64-peep` | 4,628,528 | 236,832 |
| `place` and `offs->tree` | 12,811,264 | 774,136 |
| `mat-chunks` | 13,371,088 | 491,416 |
| `bcat-all` | 35,826,896 | 1,467,544 |
| `assemble-elf` | 5,040,504 | 272,760 |
| **emit, total** | **167,790,960**, 100.1 B per ELF byte | **7,766,536**, 89.9 |

The last three rows are 54,238,488 B, 32.3%, and 2,231,720 B, 28.7%. §2's 88.5 to 100.3 holds at both
ends.

**The buffer's forms.**

| form | self-compile emit, B | per ELF byte | small root, B |
|---|---|---|---|
| today | 167,790,960 | 100.1 | 7,766,536 |
| the live `Pool`, measured: a length walk that allocates 0 B, chunks written in place, `assemble-elf` unchanged | 129,350,304 | 77.2 | 6,178,776 |
| `Bbuf`, projected: encoder cells copied in, ELF header in the same buffer | 124,310,064 | 74.2 | |
| `Bbuf`, projected: displacements written by `bbuf-put`, ELF header in the same buffer | 115,228,120 | 68.8 | 5,621,216 |

The `Pool` form's 10,757,336 B of materialize is 9,081,944 B of relocation cells over 381,541 B of
relocation bytes, plus the 1,675,296 B read back. The `Bbuf` rows subtract today's last three rows and
add the cells they keep and one buffer of 1,675,648 B, since `seal-bytes` retypes without a copy.
Peak RSS on the self-compile: 484,320 KiB today, 446,688 KiB with the `Pool` form, 37,632 KiB lower.

**On `E82`'s shape.** `E82`'s SPEC projects by addition at `:84-104`. With this binary's phases:
reading 9.86 MB, the `Sig` 3.86, `front-round`'s survivor 3.29, `back-program-x`'s copy 3.31, then
`back-program-x`'s span at 161.0 MB and emit's at 188.1 MB. Emit sets the peak. With any buffer form
emit drops to 149.7 MB or lower and the peak is `back-program-x`'s, so the buffer reaches 27.1 MB,
and a fourth scope around `emit-program` would reach the same 27.1 MB by §2's table. Neither goes
lower without the other phases moving. This is a projection: `E82` is not built.

**The seal, at `E259`'s declared types.** `bin/chirality` on scratch roots declaring `Bbuf`,
`bbuf-new`, `bbuf-put`, `bbuf-grow`, `bbuf-used` and `seal-bytes` as SPEC `:137-148` writes them,
over the built `memory/seal`:

| # | block | load |
|---|---|---|
| G1 | `(seal-bytes 64 (row) …)` over `(bbuf-new s 64 0)` | OK |
| G2 | `(seal-bytes 64 (row) …)` over `(bbuf-grow s 64 128 …)` | `type mismatch` |
| G3 | `(seal-bytes 128 (row) …)` over the same grow | OK |
| G4 | capacity 128, `(bbuf-used s 128 b 5)`, the handle returned | OK |
| G5 | a runtime length `n` under nested `(<i n 0)` false and `(<i n 4096)` true | OK. Under one `and`, `cannot prove refinement` |
| G6 | `(bbuf-put s n b 3 65)` under `(<i 3 n)` true, and under `(<i n 4)` false | `cannot prove refinement`, both |

So two passes from `place` fit the seal with a guarded length, and growth still does not. G6 means a
write at a cursor has not loaded on today's kernel in two tries. `E259`'s row K, a loop writing
through a bound handle (SPEC `:343`), is the gate that settles it, and a SPEC for this row cites K.

**`bcat`'s accumulators, at 16 KB and under.**

| a JSON string of | `json-parse` today, B | a cell per byte, one balanced join, B | the extent found, one allocation, B |
|---|---|---|---|
| 4,000 B | 8,176,080 | 512,064 | 4,008 |
| 8,000 B | 32,352,080 | 1,032,008 | 8,008 |
| 16,000 B | 128,704,080 | 2,079,888 | 16,008 |

`json-parse` grows 4.0x per doubling, §2's 16,002 B row exactly. A string literal in source grows the
compiler's peak RSS by 8,064, 31,744 and 125,952 KiB at the same lengths. The sized column is the
allocation a `Bbuf` filled byte by byte and sealed would make, one buffer and its length word. Each
of §5 question 3's sites has a length before its fill: a JSON string or literal is bounded by its
input extent, with `bbuf-used` trimming what an escape saves; `cx-blocks` by its message;
`read-fd-go` and `recv-all` by the sum over a list of their chunks. So one sized fill under
`seal-bytes` serves all five and emit's `materialize`, with no growth. A rope stores the same list
and flattens through the same fill, and a doubling builder must leave its block through
`bbuf-snapshot`, a copy, at about 3n, against 2n here.

**Prior art.** Unchanged, FD-145 §4. Queries `rope`, `string builder`, `StringBuilder`, `doubling`,
`geometric growth`, `two-pass`, `size pass`, `difference list` and `assembler` over `records/findings.md`
find no row on how a byte builder or an assembler sizes its output. That research is owed to the row
that takes the sized fill.

## 9. The re-run from §8: one sized byte builder

The `element-design` re-run after MD-12 (`records/memory-discipline.md:117`), 2026-11-07, at `HEAD`
`61fe8f3d`. Code is read at `HEAD`; the numbers are §8's, on `bin/chirality-bin` `de80e2ba…`, and no
probe was run for this section. `pack.py memory-discipline/M4 --start` left this file as it was and moved
the roster cell at `docs/arcs/memory-discipline-arc.md:103` from `open` to `designed`. §1 to §8 stand as
the record of the closure. This section is the live design, and the author keeps a veto on it at
`records/author-calls.md:751`.

### 9.1 The obligation, reopened

`E84` becomes one sized byte builder on `E259`'s `Bbuf`: a fill whose length is known before the
block opens, written once, leaving through `seal-bytes`. It serves emit's buffer and the five `bcat`
accumulator sites of §5 question 3. This is option (b) at `records/author-calls.md:751`, widened to
take emit back. It serves requirement 1 (`docs/arcs/memory-discipline-arc.md:73`), since on `E82`'s
shape emit sets the projected peak (§8, `:352-357`), and requirement 5's byte consumer, which the arc
names as `M4` (`:82`).

### 9.2 Each site's length, before its fill

| site | at `HEAD` | the length before the fill | what the fill writes |
|---|---|---|---|
| emit's image | `place`, `lib/lowering/mach/asm-reloc.chiral:50-61`; `materialize` and `bcat-all`, `:138-158`; `assemble-elf`, `lib/lowering/compile-emit.chiral:143-151`; `elf-file`, `lib/lowering/x64/elf.chiral:79-82` | known. `place` walks every chunk and its last offset is the code length, discarded today (§7, `:303`). The ELF header and program header read only that length (`elf.chiral:67-82`), and the entry stub reads offsets out of `offs` (`compile-emit.chiral:146-150`), which `place` returns. The image is 344 B of header and stub plus the code length | the 344 B, then each `a-bytes` chunk, each `a-align`'s zeros, and each `a-rel`'s opcode bytes and four displacement bytes written straight from `apply-enc`'s tag (`asm-reloc.chiral:98-114`) with no cell. One buffer of the image's length, so `assemble-elf`'s three whole-image copies go |
| a JSON string | `scan-str-go` and its escapes, `lib/protocol/json.chiral:194-242` | bounded by the extent. A walk of today's loop with its writes removed finds the closing quote and every error at the same index: it consumes 1 byte after `\`, and 4 more after `\u`, as `scan-uescape` does at `:196`. Every unit writes no more than it consumes: a raw byte 1 for 1, `\X` 1 for 2, `\uXXXX` at most 4 for 6 (`utf8` at `:161-173`), a surrogate pair 4 for 12. So the decoded length is at most the extent | the decoded bytes, then `bbuf-used` at the cursor (SPEC `:147-148`) |
| a string literal | `scan-str` and `scan-str-escape`, `lib/surface/sexp.chiral:191-209` | bounded by the extent, the same walk. `\X` writes 1 for 2 (`esc-char`, `:180-186`) | the same, `bbuf-used` at the cursor |
| `cx-blocks` | `lib/crypto/chacha.chiral:182-197`, with `cx-run` at `:168-176` | known, `(blen msg)`. A refusal is decidable before the fill: `cc-args-ok` (`:56-59`) on the key, the nonce and the last block's counter, `ctr + ceil(n/64) - 1`, answers the same empty result `cx-blocks` gives when a block refuses mid-stream (`:189`) | each xor byte at its index. `cx-run`'s own `bcat` per byte inside a block (`:174`) goes with it |
| `read-fd-go` | `lib/lowering/compile-all.chiral:72-79`, and its copies at `prog/scriba/file-io.chiral:43-48`, `prog/shilpa/tools-fs.chiral:42`, `prog/optimizer-census.prog:63`, `slurp-fd` at `lib/module/resolve.chiral:69` | unknown until EOF, a stream | the stream form below |
| `recv-all` | `lib/protocol/http.chiral:400-410` | unknown until the peer closes, a stream. The `MAX-BODY` ceiling at `:406` reads a running sum, which the list keeps | the stream form below |

**The stream form.** Each read already allocates its chunk. The builder conses it onto a list and
keeps the sum. At EOF one `seal-bytes` of the sum writes each chunk once, in order. The cost is the
chunks, n, plus one buffer, n, plus a cell per chunk: 2n. A read straight into the `Bbuf` would reach
n and needs a read-into crossing on the port, which no row holds and this row does not open.

### 9.3 The delta

Nothing in the tree builds bytes at a known length. `Bbuf`, `bbuf-put`, `bbuf-used` and `seal-bytes`
are `E259`'s, at SPEC `audited` and unbuilt (`docs/elements/specs/E259-region-indexed-buffer-SPEC.md:6`). ⚑ *`E259` reads `built` at `docs/elements/ledger.md:512` since; `Bbuf` at an `I64` cursor builds bytes at a known length, and the delta is §10.1's typed surface over it, DESIGN audit §11.*
`Bbuf` has no bulk write (§2, `:40`). The delta is the builder over `E259`'s operations and the six
rewrites, emit's and five accumulators', with the four `read-fd-go` copies routed to the stream form.
Where those readers live once is `binary-split/B1`'s (§2, `:137`), and this row does not move them.

### 9.4 The shapes

| shape | cost, by §8 and §2 | forbids |
|---|---|---|
| **A. one sized fill under `seal-bytes`** | emit 167,790,960 B to 115,228,120 B projected, 68.8 B per ELF byte (§8, `:345`). `json-parse` at 16,000 B: 128,704,080 B to 16,008 B, n + 8 (§8, `:382`), the extent walk allocating nothing. A literal: 125,952 KiB of compiler peak at 16,000 B gone (§8, `:385`). `read-fd-all` on the 965,614 B blob: 9,861,464 B to about 2n, 1.93 MB, projected. Over the bytes the inputs already hold, it adds n where the length is known and 2n on a stream | a length unknown before the block, except through a chunk list. A fill that writes past its bound, which the refinement on the index refuses |
| **B. a doubling builder over `bbuf-grow`** | growth's capacities sum to under 2n, and the result leaves the block through `bbuf-snapshot`, a copy of n: about 3n against A's n, and 4n against 2n on a stream. §2's growth stand-in cost 4,141,416 B more than two passes on emit (`:161`) | sealing: G2 refuses `seal-bytes` over a grown buffer at `E259`'s declared types (§8, `:366`), and G3 seals only when the final length is named before the block, at which point nothing grew for a reason |
| **C. a rope** | the chunk list of the stream form with a node cell per join and the length kept in each node. Flattening it needs the total and one fill, which is A | nothing A forbids. It earns a carrier only for a consumer that slices or inserts mid-sequence, and none of the six does: each appends, then reads once. By the splitting law a carrier with A's type shape is a spurious split (`docs/definitions/splitting-law.md:19-23`) |
| **D. today's balanced join at every site** | `N log M`. Emit's `bcat-all` is 35,826,896 B, rising 15.9 to 21.5 B per ELF byte across the tree (§2, `:71`). `json-parse` at 16,000 B through a cell per byte and one join: 2,079,888 B, 130x A (§8, `:382`) | nothing. It is what A replaces |
| **E. a fourth scope around `emit-program`** | the same 27.1 MB of `E82`'s projected peak (§8, `:356`). With A in place the scope and the buffer together measured 199,988 KiB against 199,724 KiB for either alone (§2, `:198-200`). It keeps 14,648,424 B across its reset (§2, `:204`) and changes nothing on an unscoped compile or at any accumulator | nothing in emit's bytes. It sits on `E82`'s list of scopes, which `E82`'s SPEC leaves unbuilt (`docs/elements/specs/E82-alloc-region-named-scope-reset-SPEC.md:543`) and `M2` refuses (`docs/arcs/parts/memory-discipline-M2.md:233`) |

### 9.5 The call

**A, proposed, with the author's veto at `records/author-calls.md:751`.** One mechanism with one
owner: emit and the five accumulators each open `seal-bytes` at a length known before the block, write
through `bbuf-put` at a cursor, and leave with `Bytes`, the same type shape, so one element covers them
by `docs/definitions/splitting-law.md:19-23`. B is refused at the seal. C is A with more cells. D is the
cost being removed. **E is not wanted beside A**: A reaches the same 27.1 MB, cuts emit's allocation on
every compile, scoped or not, and is the mechanism the accumulators need in any case, and on top of A
the scope lowered nothing measured. Wanted: A alone. Neither is wrong to want only if the scoped peak is
dropped as a target, and requirement 1 keeps it.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 7 | `E84` rescoped to one sized byte builder serving emit and the five `bcat` sites, or closed | NEEDS-AUTHOR, `records/author-calls.md:751` | The row there offers (a), (b) and (c) and its summary reads *"the emit buffer earns nothing"*, which §8 refutes on `E82`'s shape. This section is (b) widened to emit | ⚑ **Ruled 2026-11-07, `records/author-calls.md:751`: (b) widened, `E84` the sized byte builder as a total primitive with its security obligations designed in full. RESOLVED; §10 carries what the ruling adds.**
| 8 | sized fill, doubling, or rope | RESOLVED: the sized fill | §9.4. G2 at `E259`'s declared types refuses growth under the seal |
| 9 | a fourth scope around `emit-program` | RESOLVED: refused beside the buffer; DEFERRED(`memory-discipline/M2`) for any scope list | §9.4 row E. Reopens on a compile, measured after this builder lands, whose peak is `emit-program`'s own span. The nest at 2,000 deep is such a compile and belongs to question 6 |
| 10 | a bulk write on `Bbuf` | DEFERRED(`E259`) | A chunk goes in byte by byte through `bbuf-put` (§2, `:40`), which allocates nothing, `E259`'s rows W1 to W3 (SPEC `:346`). The wall cost is unmeasured. An operation added to the carrier belongs to `E259`'s operation set |
| 11 | a write at a cursor index under the refinement | DEFERRED(`E259`), its row K | G6 refused a guarded write twice on today's kernel (§8, `:370`). Row K (SPEC `:343`) settles the form of the cursor guard, and the SPEC here writes the guard row K proves |
| 12 | the row's name and group, `alloc-dps` under `discipline` | carried to the arc's owner, §9.6 | the builder changes no `Alloc` field and no profile clause selects it (§3, `:230-232`), so `M5` has nothing to compose from it |

Questions 3 and 4 close into this table: question 3's owner is this row if 7 rules (b), and question 4
stands resolved by `M8`. Question 6, `emit-program`'s two function-local quadratics, stays owed. Its
sites are `List Asm` appends, and this builder reaches neither.

### 9.6 The mint packet

- **Elements:** one, `E84`, already minted. No new number. The six sites stay one element because ⚑ **2026-11-07, MD-14: the packet is restated under the ruling at §10.7; the catalog row, ledger row and size below are superseded there.**
  they share the builder's operations and the cursor guard question 11 settles, and a split would be
  spurious by type shape.
- **Band:** `E81-E85`, advisory, unchanged.
- **Catalog row,** `docs/elements/catalog.md:334` rewritten in place, number kept:
  `| E84 | **Sized byte builder (formerly alloc-dps).** One byte buffer filled at a length known before the block and frozen through E259's seal-bytes with no copy: emit's image, ELF header and stub in the same buffer, from place's length (asm-reloc.chiral:50-61); a JSON string and a source literal at their extent, trimmed by bbuf-used; chacha-xor at its message length; read-fd-go, its copies and recv-all as a chunk list summed and filled once. Replaces bcat accumulation, quadratic at five sites (json-parse 128.7 MB at a 16 KB string) and N log M in emit's balanced join. Emit allocates 68.8 B per ELF byte projected, against 100.1. ⚑ Rescoped 2026-11-07, memory-discipline/M4 §9, on author-calls:751 | bcat accumulators at json.chiral:194-242, sexp.chiral:191-209, chacha.chiral:168-197, http.chiral:400-410, compile-all.chiral:72-79 and four copies; asm-reloc materialize and assemble-elf; needs E259 | two-pass assembly sizing; a byte concatenation that sums its lengths and copies once (OURS; research owed, unpinned) | SH |`
- **Ledger row,** `docs/elements/ledger.md:175` rewritten in place:
  `| E84 | sized-bytes | design | The sized byte builder on E259's Bbuf: one fill at a length known before the block, frozen by seal-bytes, serving emit's image and the bcat accumulators in json, sexp, chacha, http and read-fd-go. Check: every root under prog/ compiling to the sha256 the base compiler gives; emit at or under 70 B per ELF byte on the self-compile; json-parse, a source literal, chacha-xor and read-fd-all each at most 2.1x allocation per doubling over 4,000 to 16,000 B and their outputs byte-identical to today's, malformed JSON and literals refused at today's index with today's message; chacha-xor's refusal empty as today; a mutant that drops bbuf-used, one that shifts the cursor by one, and one that restores a bcat site, each red; BUILD RULE C1 == C2 | memory-discipline/M4, E259 | SH |`
- **Size:** about 15 files and 450 lines. The builder module beside `memory/buf`, about 45; `asm-reloc`,
  `emit-core`, `x64/emit`, `compile-emit` and `prog/zero-subject.chiral`, about 100, on §2's two-pass
  stand-in at about 35 lines in two files; `json`, `sexp`, `chacha` and `http`, about 105; `read-fd-go`
  and its four copies, about 25, on §2's 7-line scratch change; the gate, about 180, on `E259`'s judge
  and front-end form. Compiler source is touched, so the build rule runs.
- **Constraints the SPEC reads:** the image fill runs after `offs` exist, so `emit`'s faces at
  `lib/lowering/x64/emit.chiral:8-15` hand an unfilled plan, the chunk list, `offs` and the length, to
  `emit-elf-m`, and `assemble` keeps its `(Pair Bytes offs)` face for `prog/zero-subject.chiral:101` and
  any backend that wants code alone. The compiler's image gains `buf-lib` (SPEC `:74`), against `E259`'s
  own expectation that the compiler names no buffer operation (SPEC `:108-109`). Two gates patch the
  needle at `compile-emit.chiral:350` (SPEC `:63`), which must still occur once.
- **Writes owed outside this file, each for the arc's owner:** the roster cell's text at
  `docs/arcs/memory-discipline-arc.md:103`; `E85`'s *"dps emit"* at `docs/elements/catalog.md:335`; the
  summary at `records/author-calls.md:751`, stale on emit since §8; and the readings §6 lists at `:282`
  to `:285`, which now route to this element and stand.
- **Related:** [[arcs/parts/memory-discipline-M8]], [[arcs/parts/memory-discipline-M2]], [[records/memory-discipline]].

### 9.7 The SPEC's step 0

The SPEC waits on `E259`'s promotion. Step 0 checks, and stops with nothing written on any miss:

1. `docs/elements/ledger.md` reads `E259` `built`, and its Phase 61 is green, rows R-bytes and K ⚑ **2026-11-07, MD-14: `E259` step 1 is promoted at `4171db0c` and `docs/elements/ledger.md:512` still reads `design`, so this check reads the commit and Phase 61 and the ledger cell is owed.** ⚑ *It reads `built` at `1b151640`, §11.*
   included (SPEC `:340`, `:343`).
2. `lib/memory/buf.chiral` declares `bbuf-new`, `bbuf-put`, `bbuf-used` and `seal-bytes` at SPEC
   `:137-148`'s types, read by a single `check` of a scratch root.
3. G1 to G6 of §8 (`:363-370`) rerun on that binary: G1, G3, G4 and G5 load, G2 still refuses, and ⚑ **2026-11-07, MD-14: G6 is settled on the committed binary, §10.2: a guarded write at a variable cursor loads (P0, P1b), the form `lib/memory/buf.chiral:79-88` already uses, and G6 refused a literal index, which the builder never writes. Step 0 is §10.8.**
   G6's guarded write now loads in row K's form. If G6 still refuses, the cursor guard has no form and
   the SPEC stops.
4. A compiled root that fills a `Bbuf` at a runtime length and seals it passes `E204` with `buf-lib`
   linked (SPEC `:74`).
5. `E82`'s state is read and recorded. It blocks nothing: the builder stands on unscoped compiles, and
   the 27.1 MB is re-measured once `E82` builds.
6. The `gate-check` baseline is saved at that commit, with §8's tables re-measured as the before.

### 9.8 Prior art

FD-145 §4 (`records/findings.md:4760-4762`) is the only pinned row: a destination costs the callee's
result size at the call. §8's queries over `records/findings.md` found no row on how a byte builder or an
assembler sizes its output (`:394-397`). Owed, to one `research` run before this design's audit: how
published assemblers size their output before writing it, and how published byte builders keep
accumulation linear, a sized concatenation, a doubling buffer or a chunked builder. Nothing in this
section rests on an unpinned source. ⚑ *Paid 2026-11-07: `records/findings.md` FD-160 pins the assemblers, the run-time builders and the typed precedents, §10.9 and §11.*

## 10. The revisit against the ruling at `records/author-calls.md:751`: a total primitive

`revisit`, 2026-11-07, `HEAD` `49f5b9de`, `bin/chirality-bin` sha256 `17a6769d…`, 1,757,560 B,
`E259` step 1 promoted at `4171db0c`. Trigger: the ruling at `records/author-calls.md:751`, option
(b) widened, *"E84 evolution and fleshing out as a total chirality primitive"* and *"It needs to be
secure as shit this would be like, a super primitive"*. Security input: `records/findings.md`
FD-159 and Shard 1 of `docs/banks/attack-position.md`. **Verdict: AMEND.** §9's call holds: one
sized fill, sealed with no copy, serving emit and the five accumulator sites. What the ruling moves
is the primitive's surface. §9 wrote the sites against `E259`'s raw `bbuf-put` at an `I64` cursor,
which masks its value and seals whatever length `bbuf-used` is handed. Under the ruling `E84` is its
own typed builder: linear, the cursor in its type, a byte-ranged value, a seal that allocates first
and answers a failed allocation as a value. §10.4 answers each class of the position.

### 10.1 What the ruling adds to §9

| §9 had | under the ruling |
|---|---|
| the fill through `bbuf-put` at an `I64` cursor, masked (`lib/memory/buf.chiral:7`, `:60`) | `bld-put` on a linear `Bld s n c`, the cursor `c` in the type, the value at `(refine I64 (>= 0) (< 256))` |
| sealed by `seal-bytes` over any `(Bbuf s n)`, a fresh `bbuf-new` included | sealed by `seal-bld` over a `Bdone s n`, which only `bld-done` at `c` reaching `n` and `bld-cut` at the cursor make |
| the trim by `bbuf-used` at a length the caller supplies (`buf.chiral:64`) | `bld-cut`, whose sealed length is the cursor and nothing else |
| allocation inside the block, ending the process on a full arena | `seal-bld` allocates before the block runs and answers `no-room` |
| no security section | §10.4, the position's 18 classes (15 until the bank's Shard 1 gained three, `docs/banks/attack-position.md:84-86`) |

### 10.2 What the kernel carries today, probed

Single `check`s on the committed binary over a `git archive` of `HEAD`, each under a 600 MB
resident watchdog on the probe's own process tree. `Bw` below is a stand-in porttype, so a probe
that loads stops at lowering with `extern does not lower`, which is past the type check.

| # | probe | result |
|---|---|---|
| P0 | a fill of `Bbuf s k` at a runtime `k` under nested `(<i k 0)` false, `(<i k 4096)` true; the loop writes at a variable cursor `i` under `(<i i 0)` false, `(<i i n)` true; sealed | OK |
| P1 | the cursor carried at `(refine I64 (>= 0) (<= n))`, written under `(<i c n)` true, recursion at `(+ c 1)` | `cannot prove refinement` |
| P1b | P1 with the recursion at `c` unadvanced | OK, so P1's refusal is `c < n` not entailing `c + 1 <= n` |
| P2 | a handle `(Bw s n c)` handed where `(Bw s n n)` is wanted, under `(<i c n)` false and `c` at `(<= n)` | `type mismatch` |
| P2e | the same branch, `c` handed where `(refine I64 (>= n) (<= n))` is wanted | OK: the facts hold, `conv` (`lib/typing/kernel.chiral:767-771`) does not read them |
| P2f, P2c | the finish taking `(w c (refine I64 (>= n) (<= n)))`; a step returning `(Bw s n (+ c 1))` through the put | OK, OK |
| P3a | two puts at literal cursors 0 and 1, the finish at 2 | `type mismatch` |
| P3c | `(Bw s n (+ 0 1))` handed where `(Bw s n 1)` is wanted | `type mismatch`: closed arithmetic in an index is not normalized |
| P3d | §10.3's operation set: a loop with one guard `(<i c n)`, put on true at `(+ c 1)`, finish on false at `(refine I64 (>= n))`, inside `seal-bytes` at a guarded runtime length | loads; stops at lowering on the stand-in extern |
| P3b | the same handle written twice at one cursor | `linear binder usage mismatch` |
| P3e2 | the finish with no exit guard | `cannot prove refinement` |
| P3g, P3g2 | P3d writing the byte 256; 255 | `cannot prove refinement`; loads |
| P3k | a put's result dropped through a `(_ unit)` arm | loads: a linear handle leaves through a wildcard arm |
| P5a | a byte copied from `Bytes` through `bget` (`lib/prelude/prelude.chiral:97`, result `I64`) | `cannot prove refinement` |
| P5b | the same through a read declared at `(refine I64 (>= 0) (< 256))` | OK |
| P5c | the same masked, `(band (bget src c) 255)` | `cannot prove refinement`: no transfer function |
| P6a | `bbuf-new` at `(+ a b)`, `a` and `b` each under 2^58 | `cannot prove refinement` |
| P6b | the sum bound by `let`, guarded under 2^59 after the add, `none` past it | OK |
| P7 | §8's G5 again: `(and (<=i 0 k) (<i k 4096))` | `cannot prove refinement` |

**The cursor fits the kernel as it stands.** P3d is the whole shape: the index advances by syntax,
`(Bw s n (+ c 1))` against the recursion's `(Bw s n c)` at `c := (+ c 1)`, so no arithmetic is asked;
the finish asks `c >= n`, which the exit guard teaches; linearity refuses a second write at one
cursor (P3b) and a finish short of `n` is refused (P3e2). The upper bound `c <= n` and the lower
bound `c >= 0` are the producers' invariant: an index is made only by `seal-bld`, at 0, and by
`bld-put`, at `c + 1` from `c < n`, so every inhabitant of `Bld s n c` has `0 <= c <= n`. That
invariant is a trust root of the same kind as `E259`'s seal arms, held by the loader pinning each
name's type and refusing a constructor (`buf.chiral:26-30`). A kernel proof of it per loop waits on
`E41`'s linear sum (P1), §10.5, and adds no strength the pinned declarations lack.

### 10.3 The shape: the typed builder

`lib/memory/build.chiral`, beside `memory/buf`, over `Bbuf`'s byte cell at the floor:

```
(porttype Bld (s Region) (n I64) (c I64))     ; linear; c is the cursor
(data Bdone ((s Region) (n I64)))             ; constructorless; only bld-done and bld-cut make one
(data BuildR () (built (b Bytes)) (no-room (n I64)))
(extern bld-put  (=> (row (st s)) (0 s Region) (0 n I64) (w c (refine I64 (< n))) (1 b (Bld s n c)) (refine I64 (>= 0) (< 256)) (Bld s n (+ c 1))))
(extern bld-done (=> (row (st s)) (0 s Region) (0 n I64) (w c (refine I64 (>= n))) (1 b (Bld s n c)) (Bdone s n)))
(extern bld-cut  (=> (row (st s)) (0 s Region) (0 n I64) (w c I64) (1 b (Bld s n c)) (Bdone s n)))
(extern seal-bld (=> (row e) (w n (refine I64 (>= 0) (< 576460752303423488))) (0 e Row)
                   (1 k (=> (row (st s) e) (0 s Region) (w m (refine I64 (>= 0) (< 576460752303423488)))
                            (1 b (Bld s m 0)) (Bdone s m))) BuildR))
```

⚑ **FIX, DESIGN audit §11: the block binds its own length `m`.** This read `(1 b (Bld s n 0))
(Bdone s n)`, the caller's `n` substituted into the block's type. The kernel admits an effectful
application at a `w` seat and compares type indices by syntax, so `(seal-bld (rd t) …)` with a block
filling to `(rd t)` loads (probe t4) while the allocation and the fill each evaluate `rd` once. On
`E259`'s `bbuf-new` the same route wrote 4,000 bytes into a 1-byte cell and overwrote a neighbouring
`Bytes` (probe t7, exit 65). With `m` a binder the block's types name no caller term: the honest
fill loads (t8) and the twice-evaluated fill is refused (t9). `seal-bld`'s lowering binds `m` to the
value it allocated, so `m` is the cell's capacity by the same trust root as `b`.

- **`bld-put`** lowers to `E259`'s byte store, `i-bput` (`lib/lowering/upper/lower.chiral:253`), by
  name in `mk-slot-put`. **`bld-cut`** stores the cursor into the length word, `bbuf-used`'s arm
  (`:240`). **`bld-done`** lowers to its argument. **`seal-bld`** is a fourth arm of `seal-erase`
  (`lib/lowering/upper/seal-erase.chiral:12-13`): it allocates `n` bytes through a fallible byte-cell
  allocation, answers `no-room n` before the block runs when the arena cannot commit them, and
  otherwise places the block with `b` bound to the fresh cell and retypes the result word as `Bytes`
  inside `built`. ⚑ *Audit §11:* the arm binds two run-time values, `m` to the allocated length and
  `b` to the cell, by `let`, where `E258`'s and `E259`'s arms substitute closed terms
  (`seal-erase.chiral:8-10`); and the arena cursor moves only after the commit succeeds, so after a
  `no-room` the next allocation lands where it would have and reads zero, a gate row.
- **The library over it.** `bytes-concat`, a chunk list summed under a declared ceiling, each add
  guarded after it (P6b; both summands under 2^59, so the add cannot wrap), then one `seal-bld` at
  the sum, each chunk copied byte by byte; it answers `over` past the ceiling. The stream form of
  §9.2 (`read-fd-go`, its four copies, `recv-all` at `MAX-BODY`) is `bytes-concat`. Emit's image is a
  loop over the plan `place` sized (§9.2's first row), one byte per step, each step's value a
  literal, a chunk byte or a displacement byte. A JSON string and a source literal decode after the
  extent walk has found every error (§9.2), and `bld-cut` seals at the cursor. `cx-blocks` fills at
  `(blen msg)` and finishes with `bld-done`. ⚑ *Audit §11: one byte per step is forced by the
  kernel.* A second put in the same step needs `(+ c 1) < n`, and the kernel teaches neither a
  guard on `(<i (+ c 1) n)` (probe x4: narrowing reads a bare variable alone) nor a let-bound cursor
  `d` for `(+ c 1)` (x5: `type mismatch`), and no data field may name an earlier one (x1:
  `data-group: unknown name c`), so no helper returns a handle beside its new cursor. A multi-byte
  unit, `utf8`'s two to four bytes, a displacement's four, an escape's one after two consumed, is
  carried in the loop's state and written one byte per recursion, or handed to a continuation that
  takes the cursor as a binder (x3 loads). A continuation is a closure, so the SPEC weighs it
  against the `n + 8` allocation of §9.4 row A. The JSON decoder refuses a `\u` escape whose four
  bytes are not all hex digits: `PRB-145` (`records/lenses/problems.md`) is this row's, and a floor
  guard on the code point is not enough, since `"\u1Z00"` sums to 3,840 and decodes to the same
  three bytes as `"\u0F00"` today (probe j1).
- **Two declarations narrow with it.** `bget` (`lib/prelude/prelude.chiral:97`) returns
  `(refine I64 (>= 0) (< 256))`, which its lowering already makes true: the read is a zero-extending
  byte load (`x-movzx-byte`, `lib/lowering/x64/mach.chiral:631`). `bbuf-put` (`buf.chiral:60`) takes its
  value at the same range, and `load-extern-buf`'s pinned type with it, so no byte route in the tree
  masks silently. Both are `RESOLVED` by the ruling's *"everything the builder can hold without
  crypto is held now"*, with the author's veto. ⚑ *Audit §11:* the narrowing is not two lines.
  Under the first-arm rule (`docs/arcs/parts/checker-core-CK36.md`, Q5) a let-bound `case` whose
  first arm is a narrowed `bget` and whose second is `-1` is refused (probe n1), and so is
  `(cons (bget b 0) (cons -1 nil))` (n4); a `case` checked against `I64` directly still loads (n2).
  The SPEC counts the refusals over every root before the step that narrows. The narrowing reaches
  the result alone: `bget`'s index stays unrefined (`docs/definitions/bug-classes.md:54`,
  `diagnostics/L7`, `enforcement/N22`), and a refinement operand must be a constant or a bare
  variable (probe r1), so `(< (blen b))` cannot be written. Every byte the builder copies in is read
  through it, §10.4's second row.
- **A computed byte** is written with its mask in the source, `(band v 255)`, which needs one
  transfer function, §10.5 K-a. `Bits 8` replaces the range once `crypto-primitives/K66` (`E245`)
  lands, and the mask with it. ⚑ *Audit §11:* K-a is `checker-core/CK36`, designed as four rules,
  `band`, `bor`, `bxor` and `shr` at a literal (`docs/arcs/parts/checker-core-CK36.md`), so `utf8` is
  written with `bor`, `shr` and `band` and needs no outer mask that would hide a negative code point.
  `esc-char` in both decoders and ChaCha's `cc-at` are `case` bodies returning a byte, which no
  transfer rule reaches; they wait on `checker-core/CK39`, a refined want pushed into `case` arms and
  `let` bodies (CK36's Q2, Q3).

Where a size pass and the fill disagree, the type holds both directions: a fill running long cannot
write past `n` (`bld-put` at `(< n)`), and a fill running short cannot reach `bld-done`. Emit, whose
size comes from `place` and whose bytes come from a second walk, ends a short walk with `bld-cut`
and compares `blen` against the size, answering an error value on a difference. ⚑ *Audit §11:* a
long walk meets `(<i c n)` false with plan left, and that arm answers the same error; it never
reaches `bld-done`, which would seal a truncated image with every type satisfied.

### 10.4 The position sweep: Shard 1, answered

Shard 1 of `docs/banks/attack-position.md`, every class. "Today" is `E259`'s `Bbuf` at `HEAD`.
Where this table departs from the bank's "held by, in E84" cell, the last column says so.

| class | CWE | today on `Bbuf` | held by, in `E84` | against the bank |
|---|---|---|---|---|
| size computed by wrapping arithmetic, then allocated | 680, 190, 131 | a length is a refinement under 2^59 at the call (`buf.chiral:59`); a sum before it is unchecked, and `I64` overflow wraps (`docs/definitions/bug-classes.md:86`) | **type**, by one index: the allocation and every write read the same `n` (P3d), so a wrong `n` gives a wrong length and never a write past the cell, which is `str::repeat`'s route (FD-159 §1). The sum is guarded after each add, exact because each summand is under 2^59 (P6b), and proven once `E41`'s linear sum lands (P6a refused today). A product's wrap is `enforcement/N31`'s ⚑ *Audit §11:* the single index held only while the block's `n` is the value allocated. A caller's effectful length substituted into the block's type was evaluated again by the fill (t4 loads; t7 overflows `E259`'s `Bbuf` the same way, exit 65); the block now binds `m` (t8, t9). The guard after each add is exact at run time: 2^58 plus 2^63 - 1 wraps negative and answers `over`, 2^58 plus 2^58 answers `over`, 5 plus 7 is 12 (probe q1), and a sum guarded below 2^59 alone is refused by `seal-bld`'s floor (q2). | changed: the bank's "sum proven" is the second step; the first holds today by the single index |
| write or read past either end, off by one | 787, 125, 786, 193 | per access by `(refine I64 (>= 0) (< n))` (`buf.chiral:17-18`) | **type**, kept. The cursor write loads (P0, P1b, P3d), the form of `buf.chiral:79-88`. §8's G6 refused a literal index under a guard on it, since narrowing skips a constant (`kernel.chiral:1703`) and a constant never meets a symbolic bound (`lib/typing/refine.chiral:125-133`); the builder writes at a variable cursor alone ⚑ *Audit §11:* the write half holds: a put at `n` (s2e), under `(<=i c n)` (s2f), at a cursor shifted by two (s2b) or by `(- (+ c 2) 1)` (s2c), a shadowed length (s1) or cursor (s2), a cursor named in `the` (s3) or forged at `bld-cut` (s6) are each refused. Two routes stay open outside the builder's names: a handle's index forged through a retyped extern the compiler lowers to an identity, `be-base` re-declared over `Bbuf`, wrote at index 100 of a 4-byte cell and read it back (probe forge1, exit 236), a **limit** until `enforcement/N70` (`E262`) builds, whose table `E84`'s names join; and the read half, since every byte copied in comes through `bget`, whose index is unrefined (`docs/definitions/bug-classes.md:54`), owned by `diagnostics/L7` and `enforcement/N22`. | changed: no kernel fix is first; G6's refusal does not reach the cursor |
| a length taken from input and trusted | 130, 126 | `bbuf-used` seals at whatever cursor it is handed, under `n` (`buf.chiral:64`) | **type**: the sealed length is the cursor, `n` at `bld-done` and `c` at `bld-cut`, never a supplied number | held, sharper |
| a byte nobody wrote | 908 | the fill byte; a forgotten byte reads as the fill | **type and construction**: `Bdone` is made only by `bld-done` at `c >= n` and `bld-cut` at `c`; `Bld` is linear (P3b) and constructorless; every byte below the sealed length was written once by `bld-put`. `seal-bytes` over a raw `bbuf-new` stays `E259`'s, outside the builder ⚑ *Audit §11:* linearity holds against `checker-core/CK20`'s three routes, because every `Bld` flows from the block's `1` binder and no extern mints one from nothing: a type variable at ω (d1), a partial application bound at ω (d2, d5), a returned closure (d3), a call result at an ω seat (d6 to d9) are each refused. | held as proposed, with no kernel rule (§10.2) |
| a value truncated or sign-extended into a byte | 197, 194, 195, 191 | `bbuf-put` masks an `I64` to the slot (`buf.chiral:7`, `:60`); the store writes `dl` (`x64/mach.chiral:713-719`) | **type**: `bld-put` and `bbuf-put` at `(refine I64 (>= 0) (< 256))` (P3g, P3g2); `bget` narrowed (P5b); a computed byte masked in the source once K-a lands (P5c refused today); `Bits 8` after `E245` | held; adds the `bget` narrowing and K-a, both found by probe |
| the handle used after the seal, or sealed twice | 416, 415 | every operation names `(st s)` and the seal consumes the region (`buf.chiral:11-14`) | **type**, kept, and `Bld` linear besides | kept |
| the sealed bytes read at another type | 843 | the seal retypes with no copy (`seal-erase.chiral:12-13`) | **type** for the retype's one route: `Bld` and `Bdone` join `load-extern-buf`'s pinned names, a lying declaration and a constructor refused; **`RE1`** for a mark of the type a value was made at ⚑ *Audit §11:* a lying declaration of another compiler-known name is `E262`'s route, the second row's forge. | kept |
| unbounded growth, quadratic building | 407, 789, 1325 | the five `bcat` sites quadratic (§2, §8) | **type**: one sized fill; `bytes-concat`'s running sum under a declared ceiling, as `MAX-BODY` reads it (`lib/protocol/http.chiral:406`) | kept |
| a failed allocation | 789 | a commit past the 64 GiB reserve (`lib/lowering/compile-emit.chiral:50`) or a refused `mprotect` ends the process through `nb-arena-fail` (`lib/lowering/tal/sys.chiral:136-153`), while a length may name up to 2^59 | **construction**: `seal-bld` allocates before the block and answers `no-room`; gate row and mutant. **Limit**: every other allocation in a program still ends it, and an overcommitted page faulting under memory pressure is the kernel's OOM killer, below the language | changed: construction at the seal, and the general case named a limit with no owner |
| secret bytes left in released memory, or the clear deleted | 226, 244, 14 | nothing frees (`buf.chiral:15`); a fresh cell comes from pages no cell reused (`x64/mach.chiral:649-653`), so no later owner reads an earlier one's bytes | **gate, through `E82`**: the release is `E82`'s scope reset, which zeroes every byte the block allocated with `rep stosq` (`docs/elements/specs/E82-alloc-region-named-scope-reset-SPEC.md:22-30`, `:326`), a prim whose result the next step reads so no pass drops it (`:126`), with mutant MF0 (`:511`). It zeroes without a label. `E84` keeps one buffer and no copy beyond the stream's chunks. **Limit** until `E82` builds. An eager wipe inside a live scope is the secrecy label's (`crypto-primitives/K68`, waiting on GS2) and the wipe's (`custody-executes/CU4`, `E40`) | changed: the clear is `E82`'s reset and takes no label; `M10` is the fresh-cell contract (`E255`), and the bank's "under a secrecy label (`M10`)" conflated the two |
| the output's length or a write's timing reveals a secret | 203, 208 | no write branches on its value | **construction**: `bld-put` lowers to three loads and one byte store, `x-bpt` (`x64/mach.chiral:713-719`), the address from the public cursor; a gate row reads the listing for no conditional jump in the put, with a mutant that routes the put through a branch. The length channel is the caller's, owed to `crypto-primitives/K49` | kept, with the gate named |
| a speculated write or read past the check | 1342 | no barrier under `lib/lowering` | **limit** until `records/author-calls.md:656` is ruled; the loop guard `(<i c n)` is the one check a speculated store passes | kept |
| a stream's length read twice | 367 | the stream form reads each chunk once | **construction**: `bytes-concat`'s total is the sum of chunks it holds ⚑ *Audit §11:* the same class reached the primitive through its own length, row 1's effectful `n`, closed by the block-bound `m`; `E259`'s `(w n …)` operations keep the route, an owed `checker-core` row, §10.5 K-g. | kept |
| a NUL or a multi-byte unit split at a crossing | 170, 158, 135, 176 | `Bytes` is length-prefixed | **construction** inside the tree; the crossing's row where bytes leave as a C string. Whether the JSON decoder's UTF-8 is well formed is the parser's, Shard 4, unswept | kept |
| a builder appended into itself while it grows | none pinned | no bulk append exists | **construction**: `Bld` has no read, and a `Bytes` exists only after its builder is consumed by the seal, so no builder is ever a source of its own append, a bulk append included | changed: holds with a bulk append too |
| a size pass and a fill that disagree, as emit's `place` and its second walk could | none pinned | two walks, no check between them | **type**: the allocation and every write read one length, `m`; a long walk's `(<i c n)` false arm and a short walk's `bld-cut` each answer emit's error, §10.3 | kept, with the long walk's arm named |
| a linear handle dropped through a `(_ …)` case arm | 404 | loads on the stand-in (P3k, re-run as k1b) | **type**, owned by `checker-core/CK32` (`E269`). Until it builds the drop is harmless here: a dropped `Bld` leaves no route to a `Bdone`, so the block cannot finish and nothing is sealed | kept |
| a failed allocation anywhere else ends the process | 789 | every allocation past the reserve ends it: `bbuf-new` at 2^40 - 1 and at 2^59 - 1 exits 1 (probes big40, big59) | **construction** at `seal-bld`; every other allocation, the block's own included, `errors-as-values/EV19`; the kernel's out-of-memory killer a **limit** | kept |
| a site meant to fill exactly `n` sealed short through `bld-cut` | none pinned | n-a | **gate**: `bld-cut` is callable at any cursor, so the type refuses a short `bld-done` (s2d) and not a short cut. Emit compares `blen` with `place`'s length; `chacha-xor` and the stream form are judged by byte-identical output | new, found by this audit |

**Classes the sweep found that the bank lacks.** A size pass and a fill disagreeing (CWE-130's
neighbour, emit's `place` against its second walk), held as §10.3 states. A linear handle dropped
through a wildcard arm (P3k), harmless here since a dropped `Bld` never seals, and a route the
register's row at `docs/definitions/bug-classes.md:75` does not name. A failed allocation outside
the builder ending the process, which the register's `:74` names for cost and not for failure.
⚑ *Audit §11: the bank holds these three since, `docs/banks/attack-position.md:84-86`, and they are
the table's rows 16 to 18. The audit found two more, row 19 above and the length read twice by an
effectful term (row 1), neither in the bank.*

### 10.5 Kernel gaps, and their owners

| # | rule missing | measured | owner | blocks `E84` |
|---|---|---|---|---|
| K-a | `(band e k)` at a literal `k >= 0` inferred at `(refine I64 (>= 0) (<= k))`, the first transfer function over the refinement domain | P5c | none: `records/lenses/gaps.md` GAP-23, owner none. A `checker-core` row is owed, by the splitting law a kernel rule of its own ⚑ *Audit §11: `checker-core/CK36`, designed, unminted, widened to `band`, `bor`, `bxor` and `shr` (`docs/arcs/checker-core-arc.md:654`); it owns GAP-23's bitwise part.* | yes, for the computed bytes: emit's displacement and header bytes, the decoders' UTF-8, `cx-blocks`'s xor. Literal bytes and bytes copied from `Bytes` do not wait ⚑ *Audit §11: `esc-char` and `cc-at` wait on K-f besides; CK36 alone does not unblock them.* |
| K-b | the linear sum: `c < n` entails `c + 1 <= n`, and two lengths under a bound sum under the ceiling | P1, P6a | `E41`, `substrate-floor/SU16`, whose blocking condition is the region-class owner call (`docs/arcs/substrate-floor-arc.md:201`) | no. It retires the guard after each add and admits a typed multi-byte put at `(<= (+ c k) n)`, so a displacement goes in one step |
| K-c | closed arithmetic in a type index normalized, `(+ 0 1)` to `1` | P3c, P3a | none; a `checker-core` row is owed ⚑ *Audit §11: `checker-core/CK37`, open (`docs/arcs/checker-core-arc.md:655`).* | no: the builder's index is a variable, and a header is written by the loop from a header `Bytes` |
| K-d | a guard under `and` narrows nothing: `narrow-branch` reads one comparison at the scrutinee's head (`kernel.chiral:1709-1720`), and `lib/typing/refine.chiral:137-138` calls the unwinder a follow-on | P7, §8 G5 | unrostered ⚑ *Audit §11: `checker-core/CK38`, open (`docs/arcs/checker-core-arc.md:656`).* | no: nested guards narrow |
| K-e | `conv` does not read the context's refinements | P2 | none owed: the finish takes the cursor at a refinement (P2f, P3d) and asks no conversion | no |
| K-f | a refined want pushed into a `case`'s arms and a `let`'s body, so a function whose body is a `cond` can be declared to return a byte | CK36's Q2, Q3; this audit's n1 and n4 are the same first-arm rule at a narrowed `bget` | `checker-core/CK39`, open (`docs/arcs/checker-core-arc.md:657`) | yes, for `esc-char` in both decoders and `cc-at` feeding ChaCha's `bxor` |
| K-g | an argument at a dependent `w` seat substituted into a type only when it is pure: today an effectful application is checked at the ambient row (`seat-at`, `lib/typing/kernel.chiral:601`) and its text enters the codomain, where `conv` compares it by syntax | t4 loads on the stand-in; t7 on `E259`'s `bbuf-new` writes 4,000 bytes into a 1-byte cell, exit 65 | none: an owed `checker-core` row, by the splitting law a kernel rule of its own | no: `seal-bld`'s block binds `m` (§10.3, t8, t9). It reaches `E259`'s four `(w n …)` operations and every dependent `w` binder in the tree |

### 10.6 The questions the ruling settles or opens

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 13 | the builder's surface: `E259`'s raw operations at an `I64` cursor, or its own typed builder | RESOLVED: the typed builder, §10.3 | the ruling at `records/author-calls.md:751`, *"a total chirality primitive"*; P3d loads it on the kernel as it stands |
| 14 | the cursor in the type, proven per loop | RESOLVED: the index advances by syntax and the finish asks `c >= n` | §10.2. The per-loop proof of `c <= n` is K-b, `E41`, and adds nothing the pinned declarations lack |
| 15 | a failed allocation | RESOLVED: `seal-bld` allocates first and answers `no-room` | errors as values (`docs/arcs/errors-as-values-arc.md`); the fallible commit is `nb-arena-commit`'s two failure arms (`sys.chiral:136-153`) returning their code to the seal instead of to `nb-arena-fail` |
| 16 | the byte's range before `Bits 8` | RESOLVED: `(refine I64 (>= 0) (< 256))` at both puts, `bget` narrowed, a computed byte masked in the source under K-a | P3g, P5a to P5c; `E245` replaces it |
| 17 | the band transfer rule's home | owed row, carried out of this run | GAP-23 has no owner and no `checker-core` row holds a transfer function; opening one is the arc owner's. `E84`'s SPEC step 0 reads it built ⚑ *Audit §11: the row exists, `checker-core/CK36`, designed. Disposition now DEFERRED(`checker-core/CK36`).* |
| 18 | secret remanence | DEFERRED(`E82`) for the clear; DEFERRED(`crypto-primitives/K68`) for a label-driven wipe | §10.4's row. A limit until `E82` builds |
| 19 | speculation past the loop guard | DEFERRED, `records/author-calls.md:656` | unreviewed there; the builder adds no other check |
| 20 | where the block's length comes from | RESOLVED, audit §11: the block binds `m`, the value `seal-bld` allocated | the ruling at `records/author-calls.md:751`, *"secure as shit"*; probes t4 and t7 measure the caller's term evaluated twice, t8 and t9 the binder closing it. §10.5 K-g owns the kernel route |
| 21 | `esc-char` and `cc-at` at the byte range | DEFERRED(`checker-core/CK39`) | `docs/arcs/checker-core-arc.md:657`; §10.5 K-f |
| 22 | `PRB-145`, a non-hex `\u` escape decoded to a byte | RESOLVED, audit §11: refused per digit, at `hex-val`'s `-1` on any of the four; a floor on the sum misses one | `records/lenses/problems.md` PRB-145 names this row its owner; probe j1, `"\u1Z00"` decoding as `"\u0F00"`, shows a floor guard misses a non-negative sum |
| 23 | a handle's index forged through a retyped compiler-known extern | DEFERRED(`E262`, `enforcement/N70`) | probe forge1 on `E259`'s `Bbuf`; `E262` pins every name the compiler lowers by spelling (`docs/elements/ledger.md:515`), and `E84`'s four names join its table |

No question here is the author's: 13, 15 and 16 are derived from the ruling's own words, with the
author's veto on each, and the rest have owners or are owed rows.

### 10.7 The mint packet, restated

- **Elements:** one, `E84`, minted. No new number. The builder, its seal arm, the narrowed `bget` and
  `bbuf-put`, `bytes-concat` and the six site rewrites constrain each other through one operation set
  and one gate, so one element covers them.
- **Band:** `E81-E85`, advisory, unchanged.
- **Catalog row,** `docs/elements/catalog.md:334` rewritten in place, number kept (⚑ *the audit's text, §11: the block-bound length, PRB-145, 18 classes, CK36 and CK39, FD-160*):
  `| E84 | **Sized byte builder (formerly alloc-dps).** A total primitive: a linear builder Bld s n c with the cursor in its type, each byte at (refine I64 (>= 0) (< 256)) written once at the cursor, finished only at c reaching n (bld-done) or sealed at the cursor (bld-cut), frozen through seal-bld with no copy; seal-bld allocates before its block, answers no-room, and hands the block the length it allocated as a binder, so no caller term is evaluated twice. bytes-concat sums a chunk list under a declared ceiling, each add guarded. Serves emit's image from place's length (asm-reloc.chiral:50-61), a JSON string and a source literal at their extent, chacha-xor at its message length, read-fd-go, its copies and recv-all through bytes-concat; the JSON decoder refuses a non-hex \u escape (PRB-145). bget and bbuf-put narrowed to the byte range, so no byte route masks silently. The position's 18 classes answered, memory-discipline/M4 §10.4. ⚑ Rescoped 2026-11-07, memory-discipline/M4 §9 to §11, on author-calls:751 | bcat accumulators at json.chiral:194-242, sexp.chiral:191-209, chacha.chiral:168-197, http.chiral:400-410, compile-all.chiral:72-79 and four copies; asm-reloc materialize and assemble-elf; needs E259, checker-core/CK36 for computed bytes and checker-core/CK39 for esc-char and cc-at | linear-base's alloc, a scoped fill frozen with no copy; ATS's array_v, a linear view initialized when its count reaches zero; Low*'s ghost length and fallible allocation; LowParse's room precondition and fallible writer; no published builder carries its cursor in a type (FD-160); verified serializers safe by construction (FD-67, LSCEVERPARSE:17-18) and the length on the value (FD-26) | SH |`
- **Ledger row,** `docs/elements/ledger.md:175` rewritten in place (⚑ *the audit's text, §11*):
  `| E84 | sized-bytes | design | The sized byte builder: Bld s n c linear with the cursor in its type, bld-put at a byte, bld-done, bld-cut, seal-bld allocating first and binding the block's length, bytes-concat, bget and bbuf-put narrowed to the byte range; emit's image and the bcat accumulators in json, sexp, chacha, http and read-fd-go rewritten onto it. Check: every root under prog/ compiling to the sha256 the base compiler gives; emit at or under 70 B per ELF byte on the self-compile; json-parse, a source literal, chacha-xor and read-fd-all each at most 2.1x allocation per doubling over 4,000 to 16,000 B, outputs byte-identical but for PRB-145, malformed JSON and literals refused at today's index with today's message, "\uZZZZ" and "\u1Z00" refused where today they decode, chacha-xor's refusal empty as today; refusals: a put at the cursor n, a second put at one cursor, a finish short of n, a cursor shifted or shadowed, a block filling to the caller's length term in place of its bound m, a block returning a fresh Bbuf to seal-bld, an inner block returning an outer Bdone, the byte 256 at bld-put and at bbuf-put, an unmasked computed byte, a lying declaration of each new name, a constructor on Bld or Bdone; runs: bld-cut at 5 of 16 reading blen 5, seal-bld past the arena's reserve answering no-room with exit 0 and the next allocation reading zero, bytes-concat past its ceiling and on a wrapping sum answering over, a short and a long emit walk each answering its error; the put's listing one byte store with no conditional jump; mutants, each red: the guard after an add dropped, bld-cut lowered to its Unit, seal-bld's failure arm routed to nb-arena-fail, the arena cursor published before the commit, the put routed through a branch on its value, the cursor shifted by one, a hex digit's -1 check dropped, a bcat site restored; BUILD RULE C1 == C2 | memory-discipline/M4, E259, checker-core/CK36, checker-core/CK39, E262 | SH |`
- **Roster cell,** `docs/arcs/memory-discipline-arc.md:103`, its text column gains:
  `⚑ **2026-11-07, records/author-calls.md:751 and MD-14.** E84 is the sized byte builder, a total primitive: a linear builder with the cursor in its type, sealed only when the cursor reaches the declared length or at the cursor, a failed allocation answered as a value, every byte proven in range, and Shard 1 of docs/banks/attack-position.md answered class by class (docs/arcs/parts/memory-discipline-M4.md §10). It serves emit and the five bcat sites. Computed bytes wait on a checker-core row for the band transfer function (GAP-23).`
  The row name `alloc-dps` and group `discipline` stay question 12's, carried to the arc's owner.
- **Size:** about 22 files and 760 lines. `lib/memory/build.chiral` with `bytes-concat`, about 70;
  `load-extern-buf`'s pinned names and constructor check, about 15; the `seal-bld` arm in
  `seal-erase`, about 40; the lowering arms in `mk-slot-put` and `mk-slot-get`, about 12; the
  fallible byte-cell allocation and a commit returning its code in `lib/lowering/tal/bytes.chiral`
  and `sys.chiral`, about 60; `bget` and `bbuf-put` narrowed, 2 lines plus the pinned type; the six
  site rewrites, about 260, §9.6's 230 plus emit's byte-per-step plan walker; the gate, about 300,
  §9.6's 180 plus §10.4's rows and four mutants. K-a is its own row, about 25 lines in `kernel.chiral`'s
  inference. Compiler source is touched, so the build rule runs. ⚑ *Audit §11:* add the rewrites
  `bget`'s narrowing forces (probes n1, n4), uncounted until the SPEC counts them over every root,
  the block's `m` binder in the arm, about 10, and the gate's new rows and two mutants, about 40.
  K-a is `checker-core/CK36`, sized there at about 50.
- **Writes owed outside this file, each for the arc's owner:** the roster cell above; the ledger cell
  of `E259` at `docs/elements/ledger.md:512`, reading `design` after its promotion at `4171db0c`; the
  `checker-core` row for K-a; the register rows of §10.4's last paragraph; and §9.6's list.
  ⚑ *Audit §11, at `1b151640`:* the roster cell is written (`docs/arcs/memory-discipline-arc.md:103`),
  `E259` reads `built` (`:512`), K-a is `checker-core/CK36` and the bank holds §10.4's last
  paragraph (`docs/banks/attack-position.md:84-86`). Owed now: a `checker-core` row for K-g; PRB-145
  widened to a non-negative sum, `"\u1Z00"`; Shard 1 and [[bug-classes]] gaining §10.4's row 19 and
  the effectful length; `E84`'s four names and two carriers in `E262`'s table, `E262`'s owner's;
  and §9.6's list.

### 10.8 The SPEC's step 0, restated

The SPEC stops with nothing written on any miss:

1. `E259`'s step 1 is promoted (`4171db0c`) and its Phase 61 green, rows R-bytes and K included.
   ⚑ *Audit §11: `docs/elements/ledger.md:512` reads `built` at `1b151640`; the check reads the cell
   and Phase 61.*
2. The `checker-core` row for K-a is built: `(band (bget b i) 255)` checks at the byte range.
   ⚑ *Audit §11: K-a is `checker-core/CK36`, and `checker-core/CK39` (K-f) is built beside it: CK36's
   A1 to A6 admitted, and `esc-char` and `cc-at` declared to return `(refine I64 (>= 0) (< 256))`
   check. Either missing, the SPEC stops.*
3. P3d, P3b, P3e2, P3g and P5b rerun on that binary with the builder's real names, each as §10.2
   reads it. ⚑ *Audit §11: with t8 loading and t9, s1, s2, s2b, s2e, s9b, d1 and d6 refused, each as
   §11 reads it, at the block-bound `seal-bld` of §10.3.*
4. A compiled root fills a `Bld` at a runtime length, seals it, and passes `E204` with `buf-lib`
   linked (`docs/elements/specs/E259-region-indexed-buffer-SPEC.md:74`).
5. `E82`'s state is read and recorded. It blocks nothing; the remanence row stays a limit until it builds.
   ⚑ *Audit §11: `E262`'s state is read and recorded beside it. It blocks nothing; the forge through a
   retyped compiler-known extern (§10.4, row 2) stays a limit until it builds, and the SPEC writes
   `E84`'s rows into its table if `E262` builds first, or into `load-extern-buf` if not.*
6. The `gate-check` baseline is saved at that commit, with §8's tables re-measured as the before.

### 10.9 Prior art

FD-159 pins the position's incidents and classes. FD-67 pins verified serializers whose output is
safe by construction (`LSCEVERPARSE:17-18`), and FD-26 pins the length kept on the value. Queries
`BorrowedBuf` and `typestate` over `records/findings.md` return 0. How published builders type their
cursor, Rust's filled-and-initialized buffer and the F\* low-level buffers among the candidates,
stays unpinned and is owed to the `research` run §9.8 already names. Nothing in this section rests on
an unpinned source. ⚑ *Paid 2026-11-07, `records/findings.md` FD-160:* assemblers size by a fixed
point and check the fill by assertion alone (LLVM's MC layer, GNU `as`); run-time builders double or
chunk (Go, Rust, Java, Haskell `bytestring`); the typed parts exist apart: ATS's `array_v`, a linear
view indexed by its remaining count and initialized at zero, which is `bld-done` at `c >= n` counted
the other way; Low*'s ghost length and its allocator answering null; LowParse's static room and its
weak writer answering no room as a value; linear-base's `alloc`, a linear destination filled and
frozen with no copy, its exact fill checked by `error`. No source read carries the cursor in a type
and seals at the length; `bld-cut`'s truncating seal has run-time precedents only (Go's `String`,
LowParse's returned position). FD-160's NOT SETTLED (ATS's `malloc_gc` on failure, `text-builder-linear`,
Rust typestate builders, Pulse's LowParse) is not leaned on here.

## 11. Design audit, 2026-11-07

`pipeline-audit` at DESIGN level on §9 and §10, `HEAD` `1b151640`, every `lib/` file read at
`HEAD`. **Verdict: PASS.** No blocking FLAG and no NEEDS-AUTHOR. One class answer broke under
probe and is fixed here by a change to `seal-bld`'s type; two routes stay open with owners.

**The flip.** `E84` was minted before the design stage, so `pack.py memory-discipline/M4 --mint`
refuses the row, *"already minted as E84. A row mints once"* (`tools/pack/pack.py:1326`). §10.7
rewrites both rows in place, as `memory-discipline/M2`'s packet did for `E82`
(`docs/arcs/parts/memory-discipline-M2.md:262-264`). Its catalog row has the five cells of its
table (`docs/elements/catalog.md:329`) and its ledger row the six of its own (`ledger.md:162`), each
one code span with no inner backtick. Owed to the session: `catalog.md:334` and `ledger.md:175`
written from §10.7, then `pack.py E84 --spec --start`, which takes the roster cell from `designed`
to `specced` (`pack.py:374`).

**Inputs folded in.** FD-160 pays §9.8's and §10.9's owed prior art. `checker-core/CK36` is §10.5's
K-a, and `checker-core/CK39` is the new K-f that `esc-char` and `cc-at` wait on (§10.3, §10.6 rows 17
and 21, §10.8 step 2). PRB-145 is this row's: §10.3, §10.6 row 22 and the ledger row carry its
refusal, widened by probe j1.

### 11.1 Method

`git show HEAD:bin/chirality-bin`, sha256 `17a6769d…`, 1,757,560 B, the binary §10 probed, over a
`git archive` of `bin`, `lib` and `prog` in the session scratchpad `e84a/`. Each probe ran alone
under a watchdog that kills its process group past 600 MB resident, polled every 50 ms; no address
limit was set. Type probes prepend §10.3's declarations as externs over a stand-in `porttype Bld`,
so a probe that loads stops at lowering; run probes use `E259`'s built operations and compile and
run.

| # | probe | result |
|---|---|---|
| base | §10.3's loop, P3d's shape, under the stand-in | loads |
| s1, s2 | the length shadowed by `let` inside the block; the cursor shadowed before `bld-cut` | `type mismatch`, both: the elaborated type counts its indices from the innermost binder (`loader.chiral:521-522`) |
| s3, s6 | `bld-cut` at 99,999 over `(the (Bld s x 99999) b)`; over `b` at 0 | `type mismatch`, both |
| s5, s7 | `fill` at a literal length; `bld-done` at `x` over `b` at 0 | `type mismatch`; `cannot prove refinement` |
| s2b, s2c | the recursion at `(+ c 2)`; at `(- (+ c 2) 1)` | `type mismatch`, both |
| s2d, s2e, s2f | `bld-done` on the `(<i c n)` true branch; a put at `(+ c 1)` then done; the loop guarded by `(<=i c n)` | `cannot prove refinement`, all three |
| s8 | the block returning `(bbuf-new s x 0)` | `type mismatch` |
| s9b, s9c | an inner `seal-bld` returning the outer `Bdone`; the control finishing outer then inner | `type mismatch`; loads |
| k1b | a put's result dropped through `(_ unit)` | loads, P3k again |
| d1 to d3, d5 | dup through a type variable at ω; a partial application at ω; a returned closure; a partial application of a wrapper def | `linear field fst`; `linear binder usage mismatch` for the rest |
| d6 to d9 | `checker-core/CK20`'s call result at an ω seat, through `use2`, a region-aware `use2` and `drop` | `type mismatch` (d6), `linear binder usage mismatch` (d7 to d9). The three punch fixtures still load at `HEAD`; each mints from an extern with no linear input, and no extern mints a `Bld` |
| v2 to v9b | the byte at `(+ 255 1)`, `(- 0 1)`, `(the … 300)`, a def at the byte range returning 256, a `case` of 255 and 256, a refined global of 300 | `cannot prove refinement`, all |
| w15a to w15j | guards `(<i v 257)`, `(<=i v 256)`, `(<i v -1)`, `(=i v 300)`, `(<i 256 v)` false, and no floor | refused; `(<=i v 255)`, `(<i v 256)`, `(=i v 200)`, `(<i 255 v)` false, each under a floor, load. Bounds are exact |
| n1 to n5 | `bget` declared at the byte range: a let-bound `case` of it and `-1`; the same `case` at `I64`; arithmetic on it; a list of it and `-1`; a rebinding `case` | n1 and n4 `cannot prove refinement`; n2, n3, n5 load |
| r1 | `bget`'s index refined `(< (blen b))` | `refinement operand must be a constant or a bare variable` |
| x1, x3, x4, x5 | a data type returning the cursor beside the handle; a continuation taking the cursor as a binder; two puts under `(<i (+ c 1) n)`; under a let-bound `d` | `data-group: unknown name c`; loads; `cannot prove refinement`; `type mismatch` |
| q1, q2 | `bytes-concat`'s sum compiled and run over 2^58 + (2^63 - 1), 2^58 + 2^58, 5 + 7; the sum guarded below 2^59 alone | exit 92: `over`, `over`, 12; `cannot prove refinement` |
| t4 | `(seal-bld (rd t) …)`, `rd` reading `heap-allocated`, the block filling to `(rd t)` | **loads** |
| t5 to t7 | `E259`: `bbuf-new` at `(rd t)` inside `seal`, a loop to a second `(rd t)`, a `Bytes` allocated between | the cell is 16 B and the loop writes 4,000 bytes (t6, `16004000`); the neighbour's first byte reads 65, exit 65 (t7) |
| t8, t9 | §10.3's `seal-bld` with the block binding `m`: filling to `m`; filling to `(rd t)` | loads; `type mismatch` |
| t2, t3 | `seal-bytes` at `(rd t)`; `bbuf-new` at `(rd t)` under `seal-bytes 5` | `effectful application at a pure seat`; `type mismatch`. An erased seat is pure and refuses it; a `w` seat checks it at the ambient row |
| forge1 | `be-base` re-declared `(Bbuf s 4) -> (Bbuf s 4096)`, a put at 100, read back | exit 236: the byte landed past the 4-byte cell |
| big40, big59 | `bbuf-new` at 2^40 - 1 and 2^59 - 1 | exit 1 each, through `nb-arena-fail` |
| j1 | `scan-string` on `"\u1Z00"`, `"ༀ"`, `"\uZZZZ"` | the first two decode to the same three bytes, `E0 BC 80`; the third to one byte |

### 11.2 The charter

1. **Citation truth.** Re-opened at `HEAD`: `lower.chiral:240`, `:253`; `seal-erase.chiral:8-13`;
   `sys.chiral:133-158`, `nb-arena-commit` and its two `nb-arena-fail` arms; `x64/mach.chiral:631`,
   `:649-655`, `:713-719`; `compile-emit.chiral:50`; `kernel.chiral:601`, `:767-771`, `:1703`,
   `:1709-1720`; `refine.chiral:125-133`, `:137-138`; `buf.chiral:7`, `:11-18`, `:59-64`;
   `prelude.chiral:97`; `json.chiral:140-242`; `http.chiral:406`; `bug-classes.md:54`, `:74`, `:75`,
   `:86`; `E82`'s SPEC `:22-30`, `:126`, `:326`, `:511`; the bank's Shard 1 at `:60-86`;
   `checker-core-arc.md:232`, `:654-657`; `errors-as-values-arc.md:329`; `ledger.md:512`, `:515`.
   Each says what the design says. Stale: `E259` at `ledger.md:512` reads `built`, fixed at §9.3,
   §9.7, §10.7 and §10.8 by annotation on the cited lines.
2. **Phantom feature.** `E259`, now built, is a sized byte fill at an `I64` cursor with a masked
   value and a trim at a supplied length. The builder's delta is §10.1's surface over it, which no
   bank shard or built element holds. §9.3 annotated.
3. **Shape honesty.** §9.4's five shapes are distinct. §10.3 is one shape, settled by the ruling.
4. **Decision discipline.** Every RESOLVED cites the ruling or a measurement; every DEFERRED names a
   roster row or a minted element; no NEEDS-AUTHOR remains. Row 17 moved from an owed row to
   `checker-core/CK36`.
5. **Mint packet.** `E81-E85` is the arc's band and `E84` is minted. The rows carry the audit's text;
   the flip is the in-place write above.
6. **Position sweep.** Shard 1's 18 classes each have an answer in §10.4; the table held 15 rows
   with three in prose, now rows 16 to 18. One answer broke and one was half an answer, below.

### 11.3 Class answers broken, and the FIXes

- **Rows 1 and 2, the single index, broken.** §10.3's block was typed `(Bld s n 0)` with the
  caller's `n`. An effectful length at `seal-bld`'s `w` seat entered the block's type as text and
  was evaluated again by the fill (t4 loads). The same route on `E259` overwrote a neighbouring
  `Bytes` (t7). **FIXed:** the block binds `m`, the value allocated (§10.3, t8, t9); §10.4 rows 1
  and 13, §10.5 K-g, §10.6 row 20, the ledger row's refusal and §10.8 step 3 carry it.
- **Row 2, the read half, unanswered.** The answer covered writes. Every byte the builder copies in
  is read through `bget`, unrefined, and E84 cannot refine it (r1). **FIXed:** the row names
  `diagnostics/L7` and `enforcement/N22`.
- **Row 2, a forged index.** A compiler-known name re-declared over `Bbuf` forged its index (forge1).
  **FIXed** as a limit owned by `E262`, §10.6 row 23, §10.8 step 5.
- **The rest held**: shifted, shadowed and forged cursors, short finishes, a put at `n`, escapes
  from the block, every byte-256 route reachable today, and `CK20`'s duplication routes are refused;
  the drop of P3k reaches no seal; the sum guard is exact at run time.

**Other FIXes.** §10.1's count, 15 to 18. §10.3: one byte per step forced (x1, x3 to x5); the
long emit walk's arm; `bget`'s narrowing refusing two shapes (n1, n4); the arm binding `m` and `b`
by `let` and moving the arena cursor only after the commit; `utf8` written bitwise under CK36,
`esc-char` and `cc-at` under CK39; PRB-145 refused per digit (j1). §10.4: rows 16 to 19 and the
audit's notes on rows 1, 2, 4, 7 and 13. §10.5: K-a's, K-c's and K-d's owners (CK36, CK37, CK38),
K-f and K-g. §10.6 rows 20 to 23. §10.7's rows, size and owed writes. §10.8 steps 1, 2, 3 and 5.
§9.8 and §10.9 paid by FD-160. Lines 1 to 527 keep their places; `records/memory-discipline.md:122`
and `:140` cite into that range.

### 11.4 Holes, each owed a row

1. **K-g, an effectful argument at a dependent `w` seat substituted into a type.** `seat-at`
   (`lib/typing/kernel.chiral:601`) checks a `w` argument at the ambient row, and its text enters
   the codomain. On `E259`, built, a program with every refinement proven writes past its cell (t7,
   exit 65). No row holds it; a `checker-core` row, and a register row beside
   `docs/definitions/bug-classes.md:54`.
2. **PRB-145 is wider than its text.** One non-hex digit whose weighted sum stays non-negative
   decodes silently to another code point, `"\u1Z00"` as `U+0F00` (j1); CK36's floor guard misses it.
3. **Shard 1 lacks two classes**: a site meant to fill exactly `n` sealed short at a cursor (§10.4
   row 19, held by gate), and a length read twice through an effectful term (row 1's route), for the
   bank and [[bug-classes]].
4. **`bget`'s narrowing refuses shapes** (n1, n4) under CK36's Q5 rule; the count over every root is
   the SPEC's, and the narrowing step's size waits on it.

### 11.5 Residue for the SPEC, none blocking

- **R1.** The SPEC writes the decoders' `utf8`, escapes and emit's displacements one byte per
  recursion, or in continuations weighed against the `n + 8` claim (x3).
- **R2.** `seal-bld`'s arm binds two run-time values; `sle-sub`'s cutoffs (`seal-erase.chiral:22-24`)
  move with the two `let`s.
- **R3.** `E262` and `E84` order: whichever builds second writes `E84`'s names into the other's check.

⚑ **2026-11-07, `E84`'s SPEC** (`docs/elements/specs/E84-sized-byte-builder-formerly-alloc-SPEC.md`): §10.3's "a long emit walk answers its error" cannot be expressed, since inside the block a cut at `n` looks like an exact fill; emit, JSON, sexp and `bytes-concat` allocate one guard byte past their bound and refuse a mismatched length after the seal, and ChaCha finishes with `bld-done`. §10.7's failed allocation cannot live in the TAL library files (E204 refuses a library routine reaching link-lib, and either library is linked whole into every image); it is a TAL instruction `ti-broom` with `nb-arena-try` linked only where used, and the build is about 870 compiler lines over 33 files. The mutant "cursor shifted by one" is built as MC, the value replaced by the cursor.
