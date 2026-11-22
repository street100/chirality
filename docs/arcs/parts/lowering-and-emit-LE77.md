---
row: lowering-and-emit/LE77
arc: lowering-and-emit
title: a library block's constant-length result, so a slice of a `pack-u32` or `pack-u16` cell with literal bounds can prove and enter the check-free entry
kind: law
origin: new
req: 4
status: blocked
needs-author: Q1
updated: 2026-11-19
---

# lowering-and-emit/LE77: a library block's constant-length result

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

Measured at HEAD `d08a3e1b` (`lib` `3cd78b3a`, `prog` `78feac7b`), 2026-11-19, by
reading and `git grep` alone; nothing was compiled or run. `git status --short lib/` is
empty there. `E346`, `E363` and `E369` are SPEC `audited` and unbuilt, `LE56` is
designed and unminted; their forms are cited from those files, since none exists under
`lib/`. Paths stand under `lib/lowering/tal/` unless named. This run did not use
`pack.py --start`, because that write moves the arc's state cell and the orchestrating
session holds the arc file; the six sections were written by hand.

## 1. The obligation

- **The row:** `pack-u32` answers 4 bytes and `pack-u16` 2, `E346` refuses a `tt-len`
  result, so the slices of such cells demote with "no tie" in `LE72`'s census; the
  result length is to be stated at the block so those slices can prove
  (`docs/arcs/lowering-and-emit-arc.md:718`; `LE72`'s residue R4,
  `docs/arcs/parts/lowering-and-emit-LE72.md:519-521`; `E369`'s row D6,
  `docs/elements/specs/E369-proved-slice-call-enters-check-SPEC.md:328`).
- **What must become true.** A call `(bslice (pack-u32 x) i j)` or `(bslice (pack-u16 x)
  i j)` whose bounds `ck-fn` can show inside the cell's constant length is rewritten by
  `E369`'s S.6 to `nb-bslice-in` and admitted by `ck-fn`, with no fact trusted that the
  library block's body did not prove. A call whose bounds it cannot show keeps the
  checked `nb-bslice`. No program the kernel accepts is refused (`records/author-calls.md:762`).
- **Serves:** requirement 4 of [[arcs/lowering-and-emit-arc]], as `LE72` and `LE76` do: the
  rewritten call is a state claim that the bounds hold, and this row makes it name
  `ck-fn`'s verdict where today it demotes. The roster cell reads `4`.
- **Rulings:** `records/author-calls.md:98` (D), a site sheds its check only where the
  language proves the index; `:762`, nothing refused outright; `:775`, `ck-fn` one forward
  walk.

## 2. What the tree holds

### The banks

- [[banks/attack-position]] Shard 6, the index into a table
  (`docs/banks/attack-position.md:131-134`), swept for this lane in `LE72` §5b
  (`LE72.md:396-425`). §5b below answers only what this row adds.
- [[banks/memory]] Shard 6, byte cells `[len][payload]` (`docs/banks/memory.md:173-180`):
  the length word at offset 0 is the cell's own.
- [[banks/verification]] §8, the lower checker built and unadopted
  (`docs/banks/verification.md:809-883`): every rule below runs where `ck-fn` runs, which
  is `enforcement/N8`'s call site.
- No bank names a constant-length result or the missing one-byte cell. §4's Shape D is
  the second; residue R6.

### The sites, counted

Two counts, both by pattern over the call's text, the subject's identity read off it.

- **The census's 70.** `tools/bounds-census/census.tsv` (header: `lib` `09ec89e4`, `prog`
  `ccdd4152`) holds 70 rows whose text names `pack-u32` or `pack-u16`: 64 and 6. **69**
  slice a pack result directly with literal bounds. **One does not**: `cell-new` at
  `bytes.chiral:581`, `(bslice (brepeat (pack-u32 0) (+ q 1)) 0 n)`, slices a `brepeat`
  result whose length is `4(q + 1)`; no length stated at `nb-pack32` reaches it. Classes:
  C1 69, C2 1 (the `brepeat` row). Reach: compiler 9, program 32, gate 2, sample 20,
  unreached 7.
- **At HEAD.** `git grep` over `lib` and `prog` finds 72 matches of `(bslice (pack-u32 …)`
  or `(bslice (pack-u16 …)`, two of them comment lines (`prog/scriba/file-io.chiral:31`,
  `prog/shilpa/tools-fs.chiral:25`): **70 code sites**, every one with both bounds
  literal. By shape: 60 `(pack-u32 x) 0 1`, 6 `(pack-u16 x) 0 1`, 3 `(pack-u32 0) 0 0`,
  1 `(pack-u32 v) 0 2` (`b2`, `lib/lowering/x64/mach.chiral:29`). Against the census:
  `prog/e266-tail-stack.prog:35` is new since its tree, and the `brepeat` row is not a
  direct slice. The same number, different members.
- **What the idiom is.** 66 of the 70 build a one-byte cell. 27 of those take byte 0, a
  NUL, 14 of them appending it to a path inside one `bcat`. 46 of the 70 are the whole
  body of a one-line top-level def wrapping the idiom as a helper, under about 30 names:
  `nul-byte` 6, `devnull` 6, `u8` 2, `mkbyte` 2, `byte->str` 2, `byte-of`, `one-byte`,
  `b1`, `eb1`, `byte1`, `onezero`, and more. The 3 `0 0` sites build an empty cell and
  the one `0 2` site is `pack-u16 v` spelled through `pack-u32`. The tree says why:
  `docs/examples/E150-argv.md:279`, "no pack-u8 in the pure fragment";
  `prog/shilpa/tools-fs.chiral:25`, "chirality strings have no \0 escape".
  `lib/lowering/tal/eval.chiral:68-70` defines `onezero` and `byte-of` as exactly this.
- **The census already knows the constant.** `tools/bounds-census/census.py:144-145`:
  `pack-u32` answers `const(4)`, `pack-u16` `const(2)`. That rule is why 69 of the rows are
  C1. It is a fact in the census's Python, which no compile reads.

### The blocks and how a call reaches the walk

| piece | where | what it does |
|---|---|---|
| the externs | `lib/prelude/prelude.chiral:101-104` | `(extern pack-u32 (-> I64 Bytes))`, `pack-u16` the same; `Bytes` carries no length at the upper level ([[records/findings]] FD-26 §1, `records/findings.md:363`) |
| the table rows | `erase.chiral:183-184` | `"pack-u32"` to `"nb-pack32"`, `"pack-u16"` to `"nb-pack16"` |
| the blocks | `bytes.chiral:189-209`, `:211-221` | `nb-pack32`: `ti-const 1 4`, `ti-bnew 2 1`, four `ti-bput`, `ti-ret 2`; `nb-pack16` the same at 2. Under `E346`, F1 gives `r1 : [4, 4]` and F3 gives `r1 ~ len(r2)` (`docs/arcs/parts/lowering-and-emit-LE64.md:423`, `:425`) |
| the call in the walk | `check.chiral:252-255` | a table prim stays a typed `i-prim d "pack-u32" (x)` until `erase`; `ck-fn` reads its signature from the `CEnv`'s prims |
| that signature | `lib/lowering/compile-back.chiral:435`, `:65-72` | `nprims->table` of the upper externs, lowered, then the hand `prim-table`; `pack-u32` reads `(tt-i64) -> tt-bytes`, the upper type's lowering |
| erase | `erase.chiral:282` | the `i-prim` becomes `(n-call dst "nb-pack32" srcs)` |

### What the specced elements settle

- **`E346`'s refusal** (`docs/elements/specs/E346-checked-proof-each-index-at-SPEC.md:210-213`):
  `tck-sig-wf` holds "`tt-len k` only at a parameter … no `tt-len` result; a `tt-rng`
  result holds no symbolic fact". Its gate row R15 refuses a `tt-len` result (`:379`).
  The design's record of why: F10 was added because "nothing checked a declared `tt-rng`
  result against the returned register, so a block could forge a fact for every caller.
  `t-ret` now meets its result by `tal-sub?`; a `tt-len` result is refused"
  (`LE64.md:711-713`); F7 installs a result as "`tt-i64` or a `tt-rng` whose `Constraint`
  holds no symbolic fact (a `tt-len` result is refused at the signature)" (`:429`).
- **`E346`'s Q15** (`LE64.md:388`; `E346 SPEC:298-299`): a block `LE56`'s connector J binds
  to an upper name, a `prim2lib-table` row among them, declares no `tt-rng` or `tt-len` at
  a parameter or a result. The reason given is a parameter's: "under `tal-sub?` a `tt-i64`
  meets no refined type, so a lowered caller can hand a refined parameter nothing it
  proved". J compares by `tal-ty=?` (`docs/arcs/parts/lowering-and-emit-LE56.md:421-431`).
- **`E363`'s constant collapse** F7k (`docs/arcs/parts/lowering-and-emit-LE68.md:447`,
  `docs/elements/specs/E363-upper-refinements-carried-into-lowered-SPEC.md:208`): "at F7,
  F7e and F10, a seat's symbolic fact `(op, k)` whose key substitutes to a register or
  ghost pinned `[v, v]` is met as the constant atom `(op, v)` against the argument's
  interval". `E363` also admits a symbolic `tt-rng` result under F10e (`LE68.md:448`,
  `E363 SPEC:204`), and C1 and C2 tie a carrier to a constant capacity, `p ~ cap(v)` under
  `ix-const v`, at entry and at an `i-prim` or `i-call` result (`LE68.md:442-443`). That is
  a constant cell measure at a result, for carriers; `tt-bytes` is no carrier there.
- **`E346`'s A2** (`LE64.md:458`) already meets an access by "a constant ceiling below a
  constant floor of a register tied to `len(p)`": the interval form, at an access.
- **`E369`'s entry and S.6** (`E369 SPEC:51`; `LE72.md:335-386`): `nb-bslice-in (b tt-bytes)
  (i tt-rng [0, +inf) (s-le, 2)) (j tt-rng (s-le, 3)) (n tt-len 0) -> tt-bytes`; S.6
  rewrites a slice "where some register `r` holds `r ~ len(s)`" and `i`, `j`, `r` meet the
  seats, else records the first failing bound among start, order, end, no tie. M1 meets
  `(s-le, k)` by register identity alone (`LE72.md:362`). `E369` builds "the library list
  in the two environments", the admitted blocks' signatures, for an `i-call` to a library
  label (`E369 SPEC:86`).
- **`refine.chiral`'s `entails`** meets symbolic facts by syntactic subset
  (`lib/typing/refine.chiral:85-103`): a literal `j : [1, 1]` never entails `(s-le, n)`
  by `entails` alone, whatever `n` holds.

### Why `E346` refuses a `tt-len` result, and whether a constant avoids it

Two reasons stand in the record, and a third is structural.

1. **A result fact is a promise every caller installs.** F10 makes the callee prove it;
   `E346` then keeps every result fact *closed*, naming no position, so F7 installs it
   with no substitution and F8's kill never has to reach across a call. A `tt-len k`
   result names callee parameter `k`; the caller would re-key it to its argument
   register, and F10 would check it against a parameter register the body may have
   redefined. `E346` took neither and refused the form. `E363`'s F10e later admits the
   symbolic `tt-rng` result with exactly that test, "register `k` is undefined since
   entry" (`LE68.md:448`), and leaves `tt-len` alone.
2. **Q15 refuses any refined type on a J-bound block**, results included, and `nb-pack32`
   is J-bound through its table row.
3. **`tt-len` types the wrong value.** It is "an `I64` equal to the length word of the cell
   at parameter position `cell`" (`LE64.md:402-404`). `pack-u32`'s result is the cell; a
   `tt-len` result would describe a returned integer. Lifting `E346`'s refusal would give
   `nb-pack32` nothing to say.

**A constant length avoids reason 1**: `len = 4` names no position, so F7 installs it
unsubstituted, F10 proves it from the block's own F1 and F3, and F8 has nothing to kill
across the call. It is the closed side of the line `E346` draws, beside a closed `tt-rng`
result. **It meets reason 2's letter but not its reason**: Q15's argument concerns a
parameter, and a result fact proved by F10 under B5 is safe for every caller, which may
forget it under `tal-sub?`; J's `tal-ty=?` would still refuse the block. **Reason 3 sets
the form**: the fact belongs on the cell, so it is a new cell type, not `tt-len`.

### Prior art

- **A constant length stated at a result, and a slice discharged against it.** F\*,
  `FSTARSEQ:46 "val empty (#a:Type) : Tot (s:(seq a){length s=0})"` and
  `FSTARSEQ:64 "val slice:  #a:Type -> s:seq a -> i:nat -> j:nat{i <= j && j <= length s} -> Tot (seq a)"`,
  under FD-26 §3 (`records/findings.md:367`): Family B puts the length on the value and
  states the bound at the seat. Shape A's precedent.
- **A one-element sequence made directly.** F\*,
  `FSTARSEQ:34 "val create: #a:Type -> nat -> a -> Tot (seq a)"`, and its `cons` builds the
  one-element case as `create 1 x` (`FSTARSEQ:58`). No surveyed source slices a wider
  packing to get one element. Shape D's precedent.
- **The singleton route.** DML's `int(i)` and `array(n)` (FD-26 §2, `DMLPOPL99:3615-3616`),
  Family A, which this tree does not take at `Bytes`.
- **Not found.** Queries over `records/findings.md` for "result length", "constant
  length", "pack-u8", "one-byte" and "create 1" match nothing; "fixed length" matches
  only FD-76's Cryptol `[n]` (`records/findings.md:3063`), a width type at the upper
  level. A typed assembly or compiler IR that types a runtime routine's result cell by a
  constant length is unpinned: owed research, residue R5.

## 3. The delta

The row as written undersizes the gap. Stating the length at the block lifts **none** of
the 70 sites by itself. For `(bslice (pack-u32 x) 0 1)`, after `E346`, `E363`, `E369` and
`LE56` are built:

| step | what fails today's spec | what fills it |
|---|---|---|
| D1 | `nb-pack32`'s signature cannot state its result's length: no `TalTy` describes a cell's length (`tt-len` types an `I64`), and Q15 refuses a refined type at a J-bound block | a closed cell-length result form, proved by F10, and Q15 narrowed for it |
| D2 | the caller's walk reads `pack-u32`'s signature from the upper extern's lowering, `-> tt-bytes` (`compile-back.chiral:435`), never the block's | the `i-prim` arm reads the result of the block J binds to the op |
| D3 | the destination cell has no register tied to its length: S.6 records `no tie` | S.6 inserts `i-blen r s` before the rewrite, and F2 ties `r` |
| D4 | a register tied to the length holds no interval, so `j : [1, 1]` does not meet `(s-le, r)` | F2 pins `r` to the cell's constant length, and `E363`'s F7k then meets `(s-le, r)` as `(s-le, 4)` |

`E363`'s F7k already does the comparison D4 needs (`LE68.md:447`), so no new meet rule is
owed: the delta is D1 to D3 and D4's pin. It is not empty.

The idiom itself is a second finding (§2 "What the idiom is"): 66 of the 70 sites build a
one-byte cell, a primitive the surface lacks. That opens a shape that removes the slices
instead of proving them, Shape D.

## 4. The shapes

The tree does not settle this: `E346` refused the nearest form, and a surface primitive is
an alternative to the whole element.

### Shape A: a closed cell-length result, read at the call, pinned at `i-blen`

`TalTy` gains `(tt-bytes-n (n I64))`, a `tt-bytes` whose length word is `n`, at a result
alone. F10 proves it in the block; the caller installs a constant length tie; F2 pins a
register tied to that cell; S.6 inserts the `i-blen` it needs; F7k meets the seats.

- **Costs:** about 130 lines in the closure across `ssa.chiral`, `check.chiral`,
  `erase.chiral`, `settle.chiral` and J (§6); an amendment to `E346`'s Q15 and to `LE56`'s
  J at results; S.6 gains an instruction insertion, its first write that adds a register.
  At run time a rewritten site keeps both allocations and the copy (the 4-byte pack, then
  the 1-byte slice) and drops the three compares and branches for one inline length load.
- **Forbids:** a `tt-bytes-n` parameter (no consumer; `tck-sig-wf` refuses it as it refuses
  a `tt-len` result); a symbolic length at a result; any length fact a block body did not
  prove; any fact at the upper level, since `Bytes` carries none there.

### Shape B: lift `E346`'s refusal and admit a `tt-len` result

- **Costs:** a `tt-len` result describes a returned `I64` (§2, reason 3), so `nb-pack32`
  would return two results, the cell and its length, every caller taking both; F10 and F7
  would re-key a position across the call (reason 1). More change for less.
- **Forbids:** nothing Shape A does not. Dropped.

### Shape C: inline the constant-length blocks at each call

The block body's `ti-const 1 4` and `ti-bnew 2 1` would give the caller's walk F1 and F3
directly.

- **Costs:** an inliner for library blocks into program functions, which does not exist;
  15 instructions at each of 70 sites; it crosses `LE56`'s typed-library boundary, where a
  library block is a label linked from `native-lib` (`LE72.md:77`). D4 is still owed.
- **Forbids:** nothing. Dropped.

### Shape D: the one-byte cell the idiom stands in for

The surface gains a one-byte-cell primitive (an extern beside `pack-u16`, a library block,
a table row, about 15 lines on the `nb-pack16` pattern). The 66 one-byte sites call it;
the 3 empty sites become `(str->bytes "")`; `b2` becomes `pack-u16 v`. No slice remains,
nothing is left to prove, and `LE77` closes with no element.

- **Costs:** 70 edits in about 48 files, most in other lanes (crypto, scriba, shilpa,
  protocol, runtime, samples, gates) and 9 in the compiler, so the promotion is
  `C1 != C2`; Phase 116's census counts re-taken (`records/bounds-census.md:20`), C1
  falling by about 69. A run-time gain at each site: one allocation and no copy.
- **Forbids:** nothing new. `(bslice (pack-u32 x) 0 1)` stays writable and still demotes
  with `no tie`; `E369`'s D6 stays a true limit row.

A and D do not exclude each other. With D built, A has no consumer in the tree: every
`(bslice (pack-u…` site is gone, and `git grep` finds no `bget`, `unpack-u32` or
`unpack-u16` over a pack result at HEAD.

## 5. The call

**NEEDS-AUTHOR (Q1), with Shape D recommended.** The choice is between proving a
workaround (A) and giving the language the primitive the workaround stands for (D). D is
smaller in the compiler, faster at every site, and leaves A without a consumer. It also
adds a surface primitive and edits other lanes' code, which no settled doc covers.

**Q1.** The 70 constant-length slices are one idiom: 66 build a one-byte cell by slicing
a 4- or 2-byte pack, 46 of them as one-line helper defs under about 30 names; 3 build an
empty cell and 1 spells `pack-u16` through `pack-u32`. Should the language gain a
one-byte-cell primitive, with the 70 sites rewritten so no slice remains and `LE77`
closing with no element (Shape D), or should `LE77` teach the lower checker a
constant-length result so the slices prove and enter the check-free entry (Shape A)?

If Q1 is answered A, §5a is the design and §6 the packet. If D, `LE77` closes and residue
R3 homes the primitive's row.

| # | Decision | Disposition | Basis |
|---|---|---|---|
| 1 | A or D | NEEDS-AUTHOR, Q1 | §4; no settled doc covers a new prelude primitive |
| 2 | The form of the fact (A) | RESOLVED: a cell type, `tt-bytes-n` | §2 reason 3: `tt-len` types an `I64` (`LE64.md:402-404`) |
| 3 | A parameter `tt-bytes-n` (A) | RESOLVED, refused | no consumer; the same restriction `E346` puts on `tt-len` in the other direction (`E346 SPEC:211-212`) |
| 4 | A new interval meet for literal bounds (A) | RESOLVED: none, `E363`'s F7k | `LE68.md:447`; A2's interval form at an access is the precedent (`LE64.md:458`) |
| 5 | Q15 at results (A) | RESOLVED: narrowed for a closed cell length, parameters unchanged | Q15's reason is a parameter's (`LE64.md:388`); F10 under B5 proves a result fact for every caller; the amendment to the settled design is residue R4 |
| 6 | `i-blen` or `i-const` for S.6's inserted register (A) | RESOLVED: `i-blen` | the `tt-len` seat stays met by a tie alone (F7, `LE64.md:429`); `i-const` would need a seat rule meeting `tt-len` by equal constants |
| 7 | The `brepeat` row at `bytes.chiral:581` | RESOLVED: outside this row | its length is `4(q + 1)`, symbolic; neither shape reaches it |

### 5a. The design, specified (Shape A, if Q1 rules it)

**Forms.** `ssa.chiral`: `TalTy` gains `(tt-bytes-n (n I64))`. `tal-ty=?` answers false
against every other form; `tal-sub?`: `tt-bytes-n n` meets `tt-bytes-n n` and `tt-bytes`,
and `tt-word` meets no `tt-bytes-n`. `tck-sig-wf` admits it at a result alone, `n >= 0`.
`erase` lowers it to `tt-bytes`. `nb-pack32` declares `-> tt-bytes-n 4`, `nb-pack16`
`-> tt-bytes-n 2`, as `LE56` typed blocks.

**The walk**, beside `E346`'s, `E363`'s and `E369`'s in `check.chiral`, each name
`tck-`-prefixed:

| rule | fact |
|---|---|
| F10n | at `t-ret`, a returned register meets `tt-bytes-n n` where a register tied to its length holds `[n, n]`, or it holds the constant length tie `len = n` |
| C2n | an `i-prim` or `i-call` result at `tt-bytes-n n` gives the destination the constant length tie `len(d) = n`, in `E346`'s length-tie table, as C2 gives `p ~ cap(v)` (`LE68.md:443`) |
| F2n | at F2 and `E369`'s F2s, where `p` holds `len(p) = n`, the destination `r` takes `[n, n]` beside the tie `r ~ len(p)` |
| F8n | F8 drops `len(p) = n` when `p` is redefined |
| P1 | at a typed `i-prim` whose op is a `prim2lib-table` row, the destination takes the result type of the block J binds to that op, read from `E369`'s admitted-block list (`E369 SPEC:86`), where it meets the lowered upper result by `tal-sub?`; else the lowered upper result, as today |

**J and Q15.** J compares a result position by `tal-sub?` (the block's result meets the
lowered upper type) and a parameter position by `tal-ty=?` as `LE56` designs it. Q15 then
reads: a block J binds to an upper name declares no `tt-rng` or `tt-len` at a parameter
or a result, and no `tt-bytes-n` at a parameter.

**S.6**, in `settle.chiral`: where no register is tied to `len(s)` and `s` holds a
constant length tie, insert `(i-blen r s)` with `r` a fresh register immediately before
the call, and try `r` as the candidate. If the seats fail under it, remove the insertion
and record the failing bound. The census records the inserted register beside the
rewrite.

**What it reaches.** At `nb-bslice-in`, `i : [a, a]`, `j : [b, b]`, `r : [n, n]`: F7k
meets `i`'s `(s-le, j)` as `(s-le, b)` and `j`'s `(s-le, r)` as `(s-le, n)`; `i`'s floor
needs `a >= 0`; the `tt-len 0` seat is met by F2's tie. All 70 HEAD sites satisfy
`0 <= a <= b <= n`. Each is rewritten only in a function `N8` checks. The rest are recorded
`unchecked`, and that count is unmeasured until the build.

### 5b. Position sweep (Shape A)

A slice indexes a cell: [[banks/attack-position]] Shard 6 (`docs/banks/attack-position.md:131-134`),
with `LE72` §5b's rows (`LE72.md:396-425`). Only what this row adds is answered. Shape D
adds no index and no proof.

| class | CWE | today | how Shape A holds it |
|---|---|---|---|
| a result fact the block never proved | 345 (`:303`) | no form exists | type: F10n at `t-ret` under B5; P1 reads the block B5 admitted, never a copy (`E369 SPEC:86`) |
| a fact outliving its cell | 367 (`:322`) | none | type: F8n drops the tie when `s` is redefined; a `tt-bytes` length word is written only at `i-bnew`, and a later write shrinking a length word leaves a fact read before it inside the allocation (`LE64.md:382`) |
| a read or write past either end | 125 (`:108`), 787 (`:639`) | "j > len still faults" (`bytes.chiral:131`) | type: the end seat met by F7k against `r : [n, n]`; a literal `j > n` fails it and keeps `nb-bslice` |
| a handle that is an integer at a cell's type | 843 (`:678`) | PRB-74 | type: `tt-word` meets no `tt-bytes-n` and takes no constant tie |
| a program standing in for the library block | 345 | B6 (`LE56.md:414`) | construction: P1 reads the block J binds to the op; a program block cannot take a library label (B6) |
| a pinned key misread as a ceiling | 129 (`:112`) | none | type: F7k is `E363`'s, with its gate row R5 (`E363 SPEC:324`); this row's gate adds a pinned-length row and mutant |

No class here is missing from [[bug-classes]].

## 6. The mint packet

**If Q1 is answered D:** nothing mints. The row's state goes to `closed`, the primitive's
row is homed per residue R3, and this section is void.

**If Q1 is answered A:**

- **Elements:** one. The form, the walk rules, P1, J's narrowing and S.6's insertion
  constrain each other: the form proves nothing without P1, and P1 reaches no site
  without S.6's register.
- **Band:** `UNASSIGNED`. The arc holds no reserved block.
- **Catalog row:**
  `| E<NN> | **A library block's constant-length result**: TalTy gains tt-bytes-n, a byte cell of n bytes, at a result alone; F10n proves it at t-ret, C2n gives a call's destination the constant length tie, F2n pins a register i-blen ties to such a cell, F8n kills it; a typed i-prim of a prim2lib row takes the admitted block's result where it meets the lowered upper type, J meeting results by tal-sub? and Q15 narrowed to parameters for this form; nb-pack32 and nb-pack16 declare 4 and 2; E369's S.6 inserts i-blen where a subject holds a constant length and no tie, so a literal-bounded slice of a pack result enters nb-bslice-in under E363's F7k | law | F*'s constant-length result and slice seat (FSTARSEQ:46, :64); FD-26 | PAPER | records/author-calls.md:98's shed half for the 70 constant-length slices LE72's census demotes with no tie | SH |`
- **Ledger row:**
  `| E<NN> | lower-level | design | Constant-length results: tt-bytes-n in ssa.chiral; F10n, C2n, F2n, F8n and P1 in check.chiral; erase's arm; J's result meet and Q15's narrowing; S.6's i-blen insertion in settle.chiral; nb-pack32 and nb-pack16 typed at 4 and 2 | lowering-and-emit/LE77, records/author-calls.md:98, :762 | SH |`
- **The gate**, rows in `E369`'s phase or one of its own numbered at SPEC; every judgment
  native, every row a run mutant:
  - **Admit:** B5 admits `nb-pack32` at `tt-bytes-n 4` and `nb-pack16` at 2. Mutants: the
    block's `ti-const 1 4` changed to 5, refused at F10n; declared 8, refused.
  - **Proved rows:** `(bslice (pack-u32 x) 0 1)`, `0 0`, `0 2`, `0 4`, and
    `(bslice (pack-u16 x) 0 1)`, `0 2`: rewritten, `ck-fn` admits, the run prints today's
    bytes. Mutants: S.6's insertion skipped (kept, `no tie`); F2n dropped (kept, `end`);
    P1 dropped (kept, `no tie`); C2n giving the wrong constant (refused by `ck-fn`, the
    compile fails closed).
  - **Demoted rows:** `(bslice (pack-u32 x) 0 5)` and `(bslice (pack-u16 x) 1 3)`: kept,
    `end`, each run exiting 70 with `E176`'s line; `(bslice (pack-u32 x) 2 1)`: kept,
    `order`. Mutant: F7k reading the pinned key's ceiling as a floor of the argument
    (rewritten, the run no longer exits 70).
  - **Refuse rows**, hand-built `TFn`s through `ck-fn`: a `tt-bytes-n` parameter
    (`tck-sig-wf`); a block declaring `tt-bytes-n 4` returning a parameter cell (F10n); a
    `tt-word` at a `tt-bytes-n` result (`tal-sub?`); a constant tie surviving a
    redefinition of the cell register (F8n); a J-bound block with `tt-bytes-n` at a
    parameter (Q15).
  - **Agreement row:** the constants the blocks declare equal `census.py:144-145`'s.
  - **Image rows:** S.6 rewrites the compiler's own 9 sites, so `C1 != C2`; Phase 164's
    self-compile lines and `E369`'s census re-pinned, each listed.
- **Size:** about 130 lines in the closure: the form and its arms 20 (`ssa.chiral` 2,
  `tal-ty=?` and `tal-sub?` 8, `tck-sig-wf` 5, `erase` 5); F10n 15, C2n 15, F2n 10, F8n
  5, P1 20; J and Q15 15; S.6's insertion and its undo 30; the two block signatures 4.
  Fixtures about 150. Basis: `E369`'s F2s, M1 and J1 at 30 lines and S.6 at 70
  (`E369 SPEC:265-268`); `E363`'s F7c and F7k at 35 (`E363 SPEC:227`).
- **Files:** `lib/lowering/tal/ssa.chiral`, `lib/lowering/tal/check.chiral`,
  `lib/lowering/tal/erase.chiral`, `lib/lowering/tal/bytes.chiral`,
  `lib/lowering/settle.chiral`, J's module under `LE56`, `prog/settle-census.chiral`, the
  phase's fixtures.
- **Blocking condition:** for the mint, Q1 ruled A. For the build: `E346` steps 1 to 3,
  `E363` step 2 (F7k), `E369` step 2 (S.6), and `LE56`'s element (J, B5, the typed
  library).

## Residue for the orchestrating session

- **R1.** The roster cell at `docs/arcs/lowering-and-emit-arc.md:718` moves `open` to
  `designed`, blocked on Q1. Its text undersizes the gap: stating the length lifts no site
  alone, and P1, S.6's insertion and F2n's pin are owed beside it (§3). F7k is `E363`'s
  and needs no new rule.
- **R2.** The count `LE72` §2 gives (`LE72.md:132-135`) and `E369`'s note at `:380`: of the
  census's 70 rows, 69 slice a pack result directly and 1 (`bytes.chiral:581`) slices a
  `brepeat` result that no pack length reaches. HEAD holds 70 direct code sites, adding
  `prog/e266-tail-stack.prog:35`.
- **R3.** If Q1 is answered D: a roster row in the arc that owns the prelude's byte externs
  (the home is the session's to pick) for the one-byte-cell primitive and the 70 rewrites
  (66 to it, 3 to `(str->bytes "")`, 1 to `pack-u16`), with Phase 116's census re-taken.
  Most of the edits are in other lanes' files.
- **R4.** If Q1 is answered A: Q15's narrowing amends `E346`'s settled design
  (`LE64.md:388`, `E346 SPEC:298-299`) and `LE56`'s J (`LE56.md:421-431`), which needs a
  `revisit` of each at this element's mint.
- **R5.** Research: a typed assembly, verifier or compiler IR that types a runtime
  routine's result cell by a constant length (TALx86, DTAL, CompCert's builtins, Go's
  prove pass over `make([]byte, k)`), pinned with an `FD` row. It sits beside `LE72`'s
  R9.
- **R6.** No bank names the missing one-byte cell. [[banks/memory]] Shard 6 or
  [[banks/text]] could carry a line pointing at §2's count. Under D it is that row's
  bank; under A it is a limit.

⚑ *2026-11-22: Q1 ruled by the author, in session, choosing (a), Shape D (`records/author-calls.md:813`), widened to 73 sites with the three census strays. `LE77` closes with no element; R3's row is `lowering-and-emit/LE94`; `chacha-block`'s empty refusal is `crypto-primitives/K78`. §5a and R4 stand unused.*
