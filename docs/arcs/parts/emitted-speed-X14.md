---
row: emitted-speed/X14
arc: emitted-speed
title: a read of `Pool` that returns its value with no result cell: `nb-pool-read` builds the two-field `PoolReadR` (24 B per read, `docs/benchmarks/neuron-loop-allocation.md` §1) in hand-written TAL behind a crossing, so `X3`'s pass cannot reach it (`docs/arcs/parts/emitted-speed-X3.md`), and `X2` question 8 keeps every primitive at one result word. Code that moves to `E259`'s buffer pays nothing, since its read returns the value alone; this row is for code that stays on `Pool`. **Design question**: a primitive returning two words through `X2`'s n-word form (a revisit of `X2` question 8), or the read split into a value read and a bounds check that need no product. Opened 2026-11-07 from `X3`'s design. **Order:** after `X2` and `E259`
kind: primitive
origin: new
req: 8
status: draft
updated: 2026-11-07
---

# emitted-speed/X14: a read of `Pool` that returns its value with no result cell

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** `pool-read` stops building its `PoolReadR` cell behind the
  crossing, so that a read whose result is taken apart at once allocates the
  `Bytes` it returns and nothing else, with `pool-read`'s source type, its
  quantity rule and its effect row unchanged.
- **Serves:** requirement 8 of [[arcs/emitted-speed-arc]], its second half:
  "`tools/bench/neuron-loop.sh alloc`'s `read` subject on `Pool` without its
  24 B `PoolReadR` result cell, of the 40 B per read
  [[benchmarks/neuron-loop-allocation]] §1 measures"
  (`docs/arcs/emitted-speed-arc.md:321`). The first half is `X1`'s.
- **Goal:** [[goals/emitted-speed]], condition 2, which requirement 8 serves
  directly (`docs/arcs/emitted-speed-arc.md:321`).

## 2. What the tree holds

Measured 2026-11-07 on `HEAD` `cf5d0522`, every source read with `git show
HEAD:<path>` because the working tree's `lib/` carries `E259`'s build in
progress. Probes compiled one at a time by the committed `bin/chirality-bin`
(sha256 `de80e2bae70342274f25b6ec…`, 1,675,640 B) against a `git archive HEAD`
copy of `bin/`, `lib/` and `prog/`.

- **Bank:** [[banks/memory]] and [[banks/erasure]]. The memory bank's rule is
  that space is a port and governed by linearity at the port; `Pool` is that
  port's sized shared-buffer shard and `E259` the region-buffer shard beside it.
  The erasure bank holds the seam a crossing erases through. Neither bank names
  a result carrier as a shard of its own, and none is owed: `PoolReadR` is one
  declaration in the port file.

| what exists | where | rung | reached by |
|---|---|---|---|
| `PoolReadR`, one constructor, `(pr-r (bs Bytes) (1 p (Pool n)))`, the pool on a linear field | `lib/ports/pool.port:19` | IMPLEMENTED | `pool-read`'s declared result |
| `pool-read : (-> (0 n I64) (=> (1 p (Pool n)) I64 I64 (PoolReadR n)))` | `lib/ports/pool.port:30` | IMPLEMENTED | four callers, census below |
| `nb-pool-read`: two bounds arms, then `ti-bnew` the `Bytes`, `nb-copy`, and `(ti-cona 16 0 (cons 15 (cons 0 nil)))`, register 0 being the pool cell it was passed | `lib/lowering/tal/sys.chiral:1174-1177` | IMPLEMENTED | the crossing row below |
| both failure arms call `nb-arena-fail`, which is `exit_group` (syscall 231) and never returns | `lib/lowering/tal/sys.chiral:120-123`, `:1177` | IMPLEMENTED | `nb-pool-read`, `nb-pool-write` |
| `nb-pool-write`'s success arm returns the pool cell it was passed, one word | `lib/lowering/tal/sys.chiral:1168` | IMPLEMENTED | `pool-write` |
| the crossing row `("pool-read" "nb-pool-read")` | `lib/lowering/tal/crossing-wraps.chiral:52` | IMPLEMENTED | `erase-instr-onto` |
| a crossing is an `i-prim` in the typed IR; erasure turns it into a call to the wrapper and already expands a `Unit` crossing into two nodes | `lib/lowering/tal/erase.chiral:217-228`, the two-node arm at `:222` | IMPLEMENTED | every crossing |
| the typed lowering emits every call and prim at one site, `mk-call` inside `emit-call` | `lib/lowering/upper/lower.chiral:220`, `:285-289` | IMPLEMENTED | every application |
| the effect footprint walk reads crossings off `i-prim` by name | `lib/lowering/upper/eff-lower.chiral:63` | IMPLEMENTED | the row-escape verdict |
| `fold` forgets a fielded `i-con`: it tracks a constructor only when `srcs` is `nil` | `lib/lowering/upper/optimize.chiral:100` | IMPLEMENTED | `opt-tfns` |
| quantities are `q0`, `q1`, `qw`; there is no borrow | `lib/typing/qtt.chiral:14` | IMPLEMENTED | the kernel |
| `X2`'s question 8: "A two-result prim, `C38`", out of that row | `docs/arcs/parts/emitted-speed-X2.md:391` | DESIGNED | `X3`, this row |
| `X2`'s Shape D refused on `PoolReadR`'s linear pool: two calls hand the pool back twice | `docs/arcs/parts/emitted-speed-X2.md:351-355` | DESIGNED | |
| `X3`'s unboxed-register rule: a product register whose every use is a `tt-case`, a flattened position or a `RET` return is unboxed, at an `i-con` among three definitions | `docs/arcs/parts/emitted-speed-X3.md:250-255` | DESIGNED | |
| `X3` projects `PoolReadR` at 24 B under every shape because it is built behind the crossing | `docs/arcs/parts/emitted-speed-X3.md:416`, `:420-424` | DESIGNED | |
| `E259`'s `buf-get` returns the value in one load, and the element is at `design` | `docs/elements/catalog.md:690`, `docs/elements/ledger.md:512` | DESIGNED | the neuron loop's buffer path |
| `enforcement/N70`: one table of every compiler-known extern's type, 44 crossings among them, every data type a fixed type names matched against the tree's declaration | `docs/arcs/enforcement-arc.md:624` | DESIGNED | |

**The census of `pool-read` callers at `HEAD`,** from `git grep -n
"pool-read" HEAD -- lib prog tools`:

| caller | what it reads | can it move to `E259` |
|---|---|---|
| `lib/protocol/grid.chiral:194`, `scroll-up` | one block of `(rows-1)·cols·16` B per scroll, then writes it back at 0 (`:189-198`) | in principle: `grid-new` closes the memfd at once (`:157-159`), so the store is never shared. The cost is a `Grid` redesign, since `Grid` holds `(1 store (Pool n))` as a field (`:30`) and `E259` is region-scoped. The 24 B is noise beside the block copy. No row owns the move |
| `prog/scriba/samples/t4_grid.prog:22` | one cell per lookup, over `Grid`'s store | moves with `Grid` |
| `tools/test/samples/e120_pool_roundtrip.prog:25` | `Pool`'s own round trip | no: it is the conformance sample for `pool-read` |
| `tools/bench/neuron-loop.sh:59`, `:70` | four bytes per element, the `rmw` and `read` subjects | no: requirement 8 names this subject on `Pool` (`emitted-speed-arc.md:321`) |

The consumer that structurally cannot move is a `Pool` whose memfd leaves
the process. `prog/demo/wl-client.chiral:199-206` creates one and passes its
fd to the compositor through `sock-send-fd`. It writes and never reads, so no
reader in the tree today is bound to `Pool` by sharing.

**The other carriers.** Single-constructor results built behind crossings are
`PoolR` (`lib/ports/pool.port:15`), two fresh words, and `Poll2R`
(`lib/ports/sock.port:27`), whose producer `poll2` (`:71`) has no
`crossing-wraps` row at `HEAD`. Every other cap-threading carrier in
`lib/ports/` is a sum of two or three constructors (`RecvR`,
`lib/ports/sock.port:22-25`; `PtyReadR`, `lib/ports/pty.port:25-28`; `TimeR`,
`lib/ports/clock.port:21-23`; `EnvR`, `:28-30`), which no row of this arc
unboxes. `PoolReadR` is the one single-constructor carrier whose linear field
is the crossing's own argument handed back.

**Probes,** under
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/x14/`,
1,000,000 iterations each, bytes from `heap-allocated` between the loop's
entry and its exit:

| probe | the loop body | bytes | per iteration |
|---|---|---|---|
| `r1` | the bench's `read` subject: `pool-read`, `case` on `pr-r`, `unpack-u32` | 40,000,016 | **40** |
| `r2` | a two-field product built from words the caller holds, `(rd-r b0 i)`, and `case`d at once | 24,000,016 | **24** |
| `r3` | the same loop reading a held `Bytes`, no product | 16 | **0** |

`r1` reproduces §1's 40 B at `HEAD`. `r2` is the cell this row's chosen shape
leaves in the caller before `X3` lands: `fold` does not remove a fielded
`i-con` that is taken apart in the same function
(`optimize.chiral:100`). `r2` uses a local `(data RdR () (rd-r (bs Bytes) (k
I64)))` because `(pr-r b0 p)` in source is refused with "cannot infer type
parameters of pr-r"; the cell is the same two fields. The checksums differ
between `r1` and `r2`/`r3` because the probes read different bytes, so the
three are not twins and say nothing about time. Each probe runs under `ulimit
-s unlimited`, as the bench does (`tools/bench/neuron-loop.sh:24`): `go`
passes seven words, its tail call is demoted (`X13`'s subject), and at the
default 8 MB stack `r1` dies with a segmentation fault. Re-run by the audit on
`HEAD` `a5915f04`, whose `bin/` and `lib/` match `cf5d0522`: `r1` compiled to
a byte-identical binary and printed `bytes=40000016 sink=7000000`.

**Prior art.** Linear Haskell gives the linear array read exactly
`PoolReadR`'s shape, the array handed back beside the value:
`LINHASKTEX:857` `read :: MArray a ⊸ Int → (MArray a, Unrestricted a)`. GHC's
own primop threads a zero-width token in place of the array:
`GHCPRIMOPS:1612-1613` `readArray# :: MutableArray# s a -> Int# -> State# s ->
(# State# s, a #)`, so the read returns one word and the array stays where the
caller holds it, which is `E259`'s arrangement. Both pins exist
(`LINHASKTEX` under `FD-143`, `GHCPRIMOPS` under `FD-151`) and no `FD` row
states this comparison. **Owed research:** whether linear-base's `read`
returns the argument's own pointer as the first component and whether GHC
unboxes that pair at the call; unpinned, and the call in §5 does not lean on it.

## 3. The delta

The bytes `pool-read` returns are fresh and the pool it returns is the cell
it was passed (`sys.chiral:1177`, field 1 is register 0). So the second word
of the cell carries no information the caller lacks: the caller holds that
register already. What is missing is a lowering that uses this. Today the
wrapper builds the cell where no pass can see it, and `X3`'s rule, which
removes a cell built by an `i-con` and taken apart at once
(`emitted-speed-X3.md:250-255`), has nothing to act on.

The delta is three small pieces and one fact:

1. `nb-pool-read` returns the `Bytes` alone.
2. The typed lowering emits a `pool-read` crossing as the one-word read, then
   an `i-con` of `PoolReadR` from that word and the pool argument.
3. The prim table carries `pool-read` at the value's type for the
   checker, with the source declaration, `N70`'s row and the effect walk all
   still reading `pool-read`.
4. The fact the rewrite stands on, that field 1 is argument 0 returned
   unchanged, held in one table row the gate checks. Argument 0 counts the
   kept arguments, the `srcs` of the `i-prim`: the source's first argument is
   the erased `n`, which is gone by then, since the wrapper takes three
   (`sys.chiral:1177`, `ti-fn "nb-pool-read" 3`) and erasure passes `srcs`
   through unchanged (`erase.chiral:225`). The wrapper's one returning arm
   ends `nb-copy`, whose every arm returns its `dst`
   (`lib/lowering/tal/bytes.chiral:59-76`), so register 15 is the `Bytes` of
   register 11, and no instruction writes register 0.

With `X3` built, the cell in the caller goes, and the bench's `read` subject
falls from 40 B to 16 B, which is requirement 8's second half. Without `X3`
it stays at 24 B in the caller (`r2`).

**Verdict:** a real delta, small. Not `closed`: the census finds the bench
and `Pool`'s own sample still on `Pool`, and requirement 8 names the bench.

## 4. The shapes

### Shape A: a two-word crossing through `X2`'s n-ary return

- **Form:** `nb-pool-read` ends in `ti-retn` of the `Bytes` and the pool. The
  typed `i-prim` gains a list of destinations, erasure turns a crossing with
  two into `ti-calln`, and `X3` treats the crossing as a `RET` callee so the
  `case` binds both words.
- **Costs:** reopens `X2`'s question 8 (`emitted-speed-X2.md:391`), which
  settled every prim at one result. The `i-prim` form changes at 12 lines in
  8 files at `HEAD` (`git grep -c "(i-prim " HEAD -- lib`), `optimize.chiral`
  holding 4 of them, beside the TalSig widening `X2` already carries. `X3`
  gains a `RET` fact for a callee it cannot read, stated by hand for one
  wrapper. At run time the second result is a register move of a value the
  caller already holds in a register.
- **Forbids:** nothing new, and it widens a form for one consumer whose second
  word is redundant.

### Shape B: a value read and a bounds check with no product

- **Form:** `pool-read` returns the `Bytes` alone and a separate check proves
  the range.
- **Costs:** the pool is quantity 1 (`pool.port:30`). A read that returns
  only `Bytes` consumes the pool and nothing hands it back, so the next read
  has no pool. A read at quantity 0 cannot reach the base address, which is
  erased. There is no borrow quantity (`qtt.chiral:14`). So this shape needs
  either a new quantity in the kernel or an unrestricted handle, and the
  unrestricted handle tagged with a region is `E259` (`catalog.md:690`).
- **Forbids:** keeping `Pool` linear. This shape is Shape C under another name.

### Shape C: every consumer moves to `E259`, and the row has no consumer

- **Form:** close the row and amend requirement 8's second half to the bench
  on `E259`'s buffer.
- **Costs:** the census. `Grid` could move, at the cost of a redesign no row
  owns, and its one read per scroll gains nothing measurable. The bench's
  `read` subject and `e120_pool_roundtrip` stay on `Pool` by what they are.
  A future reader of a shared mapping, the kind `wl-client.chiral:199-206`
  makes, stays on `Pool` because `E259` has no fd.
- **Forbids:** a `Pool` read without the cell, permanently. It also rewrites a
  settled requirement, which is an arc revisit and outside this run.

### Shape D: the wrapper returns the value, the caller builds the cell

- **Form:** `nb-pool-read`'s success arm returns register 15, the `Bytes`,
  and loses `ti-cona` (`sys.chiral:1177`). At `emit-call`
  (`lower.chiral:285-289`) a crossing listed in a threaded-result table emits
  `i-prim v "pool-read" srcs <Bytes>` and then `i-con d "PoolReadR" "pr-r"
  (v, src0) <PoolReadR>`, where `src0` is the register the wrapper reads as
  register 0. The table has one row: `pool-read`, result `PoolReadR`, field 1
  is argument 0. The source type, the kernel's quantity check, `N70`'s row for
  `pool-read` and `eff-lower.chiral:63`'s crossing walk are unchanged, since
  all of them see `pool-read` under its own name.
- **Costs:** about 100 lines in five files (§6). Before `X3`, 24 B per read
  in the caller (`r2`), the same as today's 24 B behind the crossing. After
  `X3`, 0 B for a result taken apart at once, through `X3`'s existing rule
  with no change to `X3`. The failure arms exit (`sys.chiral:120-123`), so
  every returning arm of the wrapper returns one word and `X2`'s question 9
  (`emitted-speed-X2.md:392`) dissolves for this wrapper. The rewrite rests
  on a fact a wrapper could break. The gate holds it with a mutant, and
  `N70`'s check that `PoolReadR` matches the tree's declaration
  (`enforcement-arc.md:624`) holds the field order the `i-con` assumes.
  The pool's register appears twice in the typed IR, as the prim's argument
  and the `i-con`'s field, and no check after the kernel counts uses: the TAL
  checker threads register types (`lib/lowering/tal/check.chiral:3-5`), the
  linear discipline is type-level only (`erase.chiral:123`), `E82`'s
  classifier reads a scope's result type before closure conversion
  (`catalog.md:332`), and `X3`'s rule counts the uses of a product register,
  which the pool is not. The kernel sees `pool-read`'s source type, which
  does not change. Once `X3` removes the cell, a read whose `Bytes` nothing
  uses leaves an `i-prim` with a dead destination, and `dead` drops any such
  `i-prim` (`optimize.chiral:170`), its bounds exit with it. `dead` is off
  the shipping path by measurement (`compile-back.chiral:221-229`, `fold`
  alone at `:247`), so the hazard is latent, and it is the same for any
  crossing whose result is ignored; the gate carries a row for it.
- **Forbids:** a wrapper for a threaded-result crossing returning a pool other
  than the one it was passed. That is wanted: it is what the linear type
  already says. It also leaves the cell built wherever the result escapes
  into a closure, a type variable or another value's field, as `X3` leaves
  every product there (`emitted-speed-X3.md:418`).

**Why the shapes differ.** A and D both remove the cell; A carries the
redundant word through a widened prim form and D does not carry it at all.
B and C remove it by leaving `Pool`. The tree does not settle the choice,
so the row runs the pipeline.

## 5. The call

- **Chosen: Shape D.** It serves requirement 8 as written at the smallest
  change that is complete: one wrapper loses a constructor, one lowering site
  gains a table lookup, and `X3` reaches the cell with its rule unchanged. It
  leaves `X2`'s question 8 settled, because no prim returns two words. Shape A
  pays for a widened `i-prim` to return a register the caller already holds.
  Shape B is refused by the pool's quantity and is `E259`. Shape C rewrites a
  settled requirement, which this run cannot do; the census that would
  support it is in §2 for the author.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Two-word crossing, split read, move every consumer, or caller-built cell | RESOLVED: the caller-built cell (Shape D) | §4; requirement 8's second half names `Pool` (`emitted-speed-arc.md:321`) |
| 2 | Does this revisit `X2` question 8 | RESOLVED: no | no prim returns two words; `emitted-speed-X2.md:391` stands |
| 3 | `nb-pool-read`'s failure arms under the new return | RESOLVED: unchanged | they exit through `nb-arena-fail` (`sys.chiral:120-123`); `X2`'s question 9 has nothing to rewrite here |
| 4 | Whether the cell reaches 0 B in this element or in `X3` | DEFERRED to `emitted-speed/X3` | `X3`'s rule at `emitted-speed-X3.md:250-255` covers an `i-con` taken apart at once; the 16 B row belongs to whichever of `X3` and this element builds second, as `X1` and `X3` split theirs (`emitted-speed-X1.md:245-246`): built first, this element's gate measures 40 B, 24 B of it the cell in the caller |
| 5 | Where the checker's value-typed signature for `pool-read` comes from: a rewrite of the threaded row in `nprims->table` (`compile-back.chiral:137-141`) or a fixed row in `prim-table` (`:62-64`) | DEFERRED to the SPEC | both keep the name `pool-read`, which `eff-lower.chiral:63` and `N70` read; a second internal name is refused because the effect walk would lose the crossing |
| 6 | Where the threaded-result table lives | DEFERRED to the SPEC | beside `crossing-wraps` (`crossing-wraps.chiral:1-11` says why that leaf exists) or in the lowering's `CEnv`; one row either way |
| 7 | Extending the rule to the sum carriers `RecvR`, `PtyReadR`, `TimeR`, `EnvR` | out of this row | sums are not unboxed by any row of this arc, and no measured consumer reads them in a loop |
| 8 | Moving `Grid` to `E259` | out of this row | no row owns it; its read is once per scroll |
| 9 | Build order | RESOLVED: after `E259`; `X2` is no prerequisite; `X3` either side | `E259`'s build in progress edits `lower.chiral` at `:220` and `:289` and `compile-back.chiral` (`git diff HEAD`, 2026-11-07), the two sites this element changes, so its SPEC reads them after `E259` lands. Under Shape D no prim returns two words (question 2), so the roster's "after `X2`" falls away. `X3` per question 4 |

## 6. The mint packet

- **Elements:** one. The wrapper's return, the lowering site and the table row
  constrain each other: the wrapper may stop building the cell only where the
  caller builds it, so they land together.
- **Band:** `UNASSIGNED`. The arc holds no reserved block and mints the next
  free number tree-wide, as its other rows do.
- **Catalog row:**
  `| E<NN> | **A Pool read returns its bytes alone, and the caller builds PoolReadR.** nb-pool-read's success arm returns the Bytes and no longer builds pr-r; the typed lowering emits a crossing listed in a one-row threaded-result table as the one-word read followed by an i-con of PoolReadR from that word and the pool argument the wrapper was passed, so X3's unboxed-register rule reaches the cell where the result is taken apart at once. pool-read's source type, its quantity rule, its effect row and N70's row are unchanged | primitive | Linear Haskell's linear array read returning the array beside the value (LINHASKTEX:857, FD-143); GHC's readArray# threading a zero-width State# in place of the array (GHCPRIMOPS:1612-1613, FD-151) | published-pattern | requirement 8 of the emitted-speed arc, second half; the bench's read subject allocates 40 B per read at HEAD, 24 B of it the PoolReadR cell nb-pool-read builds behind the crossing where no pass reaches, and the cell's pool field is the argument returned unchanged | SH |`
- **Ledger row:**
  `| E<NN> | lowering | design | Pool read with the cell in the caller: nb-pool-read returning the Bytes alone, a one-row threaded-result table, emit-call emitting the read and an i-con of PoolReadR, the checker's value-typed signature for pool-read. Check: a native gate with rows: the bench's read subject at exactly 40 B per read, or 16 B where X3 is already built (else that row is X3's), e120_pool_roundtrip and t4_grid printing their goldens byte-identical, a read whose PoolReadR escapes into a closure still correct, a read at an out-of-range offset whose Bytes nothing uses still exiting; a mutant naming argument 1 as the threaded field, refused by the round trip; a mutant restoring ti-cona in the wrapper, refused by the gate's listing row; BUILD RULE C1 == C2 | SH |`
- **Size:** five files and about 100 lines. `lib/lowering/tal/sys.chiral`, one
  line at `:1177` and the comment at `:1174-1176`. `lib/lowering/upper/lower.chiral`,
  the table lookup and the two-instruction emission at `emit-call`, about 25
  lines on the five-line site `:285-289`. The threaded-result table, about 8
  lines in whichever home question 6 picks. The checker's signature, about 6
  lines at `compile-back.chiral:62-64` or `:137-141`. The gate, about 60 lines:
  a native judge, a raw entry module on `lib/evidence/gate-judge.chiral`
  (`E208`; `records/author-calls.md:546`, `:698`), over subjects the shell
  front end compiles from `tools/bench/neuron-loop.sh`'s `read` generator and
  the two samples. The `lower.chiral` and `compile-back.chiral` lines above
  are `HEAD`'s and move when `E259` lands (§5 question 9). The
  compiler calls no `pool-read` (census, §2), so its own output changes only
  where `lower.chiral` itself is compiled, and the fixpoint is the ordinary one.
- **Related:** [[arcs/emitted-speed-arc]] requirement 8; `emitted-speed/X2`
  question 8, which stands; `emitted-speed/X3`, which removes the cell this
  moves into its reach; `E259`, the path that pays nothing; `enforcement/N70`,
  which holds `PoolReadR`'s declaration to the tree's.

Every `E#` named here is already minted. `X3` and `N70` are roster rows.
