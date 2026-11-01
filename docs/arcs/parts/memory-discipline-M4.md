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
reset, and depends on neither `M8` nor `M9`'s seal.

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
| that constant bearing on requirement 1 | zero on its subject. On self-compile, zero beyond a third scope if `M2` builds one. Without `M2`, 37,764 KiB, 8.6% |

The constant is the row's whole remaining content. It buys no peak beyond what one more scope in
`M2`'s own row buys, on a compile that under `M2` fits the box 37x over. The remainder is also no
discipline: a `materialize` rewrite changes no `Alloc` field and no profile clause selects it, so `M5` has
nothing to compose. What it leaves standing is 53.3% of emit, in codegen, where the output's
size is unknown and FD-145 §4's limit does bite.

**Verdict:** `closed` proposed, for the buffer alone, held by §7's FLAG. The shards that cover it: `bcat-all` for emit's chunk quadratic, `M2` for the peak.

**The closure is conditional on `M2`.** The third scope exists only as a stand-in. `M2`'s audit is
BLOCKED at `records/author-calls.md:750`, `E82` has not moved past `design`, and `M2`'s §5 question 2
reads *"No third"* at `docs/arcs/parts/memory-discipline-M2.md:233`. Should `M2` fall or refuse the
scope, the buffer's reach is 439,900 KiB to 402,136 KiB, on a compile fitting the box 18.5x over,
and requirement 1's subject still emits nothing. The closure stands on those two facts then, at a
named cost of 37,764 KiB, with `revisit` the route.

**State at build, if this row reopens as written: blocked.** The shape sits behind `M8`, which sits
behind `M9`, which sits behind `E39`'s seat at `enforcement/N25` and the unreviewed author calls at
`records/author-calls.md:745` and `:747`. `docs/arcs/parts/memory-discipline-M8.md:508` adds that one
fall of `:745` lowers every seal arm to a copy, so this buffer would pay a second one.

**Reopen trigger, for `revisit`.** `M2` falling or refusing the third scope, or a program whose `materialize` and ELF steps set the compile's peak with the third
scope in place, measured. A nest 2,000 deep already sets it from `emit-program`: 958,628 KiB with the scope and 964,516 KiB with the buffer, so that case is the two rows of §5 question 6 and reopens nothing here. On the self-compile, today emit's high cursor stands 32 MB under the 149.6 MB that `back-program`'s
span reaches by addition (8.76 MB, 3.29 MB, 134.2 MB, its 3.31 MB copy). A shape already known: two passes, from `place`,
with `Bbuf` once built, or the live `Pool` today.

## 4. The shapes

Closed by §3. §2's tables hold the forms that were tested.

## 5. The call

Closed by §3.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | `M8`'s `Bbuf` with growth, or two passes? | RESOLVED: two passes, were the row to reopen | §2: `place` already holds the size, growth costs 4,141,416 B more, and G2 refuses it at the seal |
| 2 | Does a third scope belong in `emit-with-peep`? | DEFERRED(`memory-discipline/M2`) | §2's table. Its §5 question 2 owns the list of scopes, reads *"No third"* at `docs/arcs/parts/memory-discipline-M2.md:233`, and its audit is BLOCKED at `records/author-calls.md:750`. §3 states the closure's condition |
| 3 | `nb-bcat`'s accumulators: `read-fd-go`, `scan-str`, `scan-str-go`, `recv-all`, `cx-blocks` | owed rows, carried out of this run | No roster row holds the cost. `binary-split/B1` holds the reader's home. `read-fd-go`'s shape is forced, a list of chunks through a balanced join, so the row is `direct`. `lib/evidence/test-floor.chiral:308` and `:561` read through it too. Opening the row is outside this run's surface |
| 4 | Does `M8` keep `buf-grow` and `bbuf-used`? | DEFERRED(`memory-discipline/M8`) | Growth's one named consumer at `docs/arcs/parts/memory-discipline-M8.md:110` and `:175-176` is this row, and no other consumer's text names either operation. `M8`'s DESIGN audit is next. It weighs §5 question 3 too: `read-fd-go` and `recv-all` have no final length until EOF, and `Bbuf` keeps one named consumer, row 5 |
| 5 | Does `M8` stand without this consumer? | RESOLVED: yes, for `Buf`. `Bbuf` goes to `M8`'s audit, row 4 | The ruling at `records/author-calls.md:534` is on the write and on `LE25`. P2, P3, P5 and `LE25` remain, on word slots (`docs/arcs/parts/memory-discipline-M8.md:175-178`). `Bbuf`'s one remaining named consumer is the unit lane's weights (`:178`), whose signed reads `docs/benchmarks/neuron-loop-allocation.md:159` says break the one-load promise. `crypto-primitives/K20` routes the Bytes path to `M8` at `docs/arcs/parts/crypto-primitives-K20.md:206` without naming the carrier. `docs/arcs/parts/memory-discipline-M8.md:26-27` and Shape C's bill at `:143-145` lean on this row and owe a rewording. `records/memory-discipline.md:24` still cites that ruling at `:533` |
| 6 | Who owns `emit-program`'s two function-local quadratics? | owed rows, carried out of this run | `cat2` at `lib/lowering/mach/emit-core.chiral:221`, `:515` and `cenv-del` at `:26-33`. Their shape is an emit-side fix, and the buffer reaches neither. `lowering-and-emit`'s G7 (`docs/arcs/lowering-and-emit-arc.md:156`) is the nearest and names neither |

## 6. The mint packet

- **Elements:** none. `E84` is minted and closes, so the mint step does not run.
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
