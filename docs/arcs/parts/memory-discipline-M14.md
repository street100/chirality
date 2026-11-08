---
row: memory-discipline/M14
arc: memory-discipline
title: `Hbuf`'s 16-bit writes and fills proven in range
kind: law
origin: connect
req: 5
status: audited
updated: 2026-11-08
---

# memory-discipline/M14: `Hbuf`'s 16-bit writes and fills proven in range

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

Read at `HEAD` `f441d35c`. Every `lib/`, `prog/` and `tools/test/` line below was read by
`git show HEAD:`, since the shared working tree carries other lanes' uncommitted edits. The
probes of §2 ran `bin/chirality check` on `HEAD`'s `bin/chirality-bin` (sha256
`17a6769dc042…`, the binary `E84`'s SPEC probed) over a `git archive` of `bin`, `lib` and
`prog` under
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/m14/`.
No program was run. `pack.py memory-discipline/M14 --start` wrote this file's scaffold and
moved the roster cell (`docs/arcs/memory-discipline-arc.md:208`) from `open` to `designed`.

## 1. The obligation

- **The row:** a value stored into an `Hbuf` slot, by `hbuf-put` or as the fill of
  `hbuf-new` and `hbuf-grow`, is proven at compile time to lie in the slot's range, so no
  16-bit store truncates a value the program did not ask to truncate.
- **Serves:** requirement 5 of [[arcs/memory-discipline-arc]] (`:80`), "A buffer is
  written in place", for its 16-bit carrier; and the claim of PRB-142
  (`records/lenses/problems.md:1994`), "A value is stored at its type or refused", whose
  owner line names this row for `Hbuf` (`:1998`).
- **Goal:** [[goals/local-ai]], condition 1 (`docs/arcs/memory-discipline-arc.md:11`).

## 2. What the tree holds

Measured 2026-11-08.

- **Bank:** [[banks/memory]] holds the buffer as `E259`'s shard and names no width rule.
  [[banks/attack-position]] Shard 1 (`docs/banks/attack-position.md:60-88`) is the byte
  builder's position, swept by FD-159, and its truncation class (`:73`) is this row's
  subject. A fixed-width slot write is that position at a second width, so Shard 1 is the
  list this design answers (the sweep follows §5). Shard 6, the index into a table
  (`:131-134`), is unswept; the write's index is held by `E259`'s refinement and is no part
  of this row's delta.

| what exists | where | rung | reached by |
|---|---|---|---|
| `Hbuf` and its seven operations, every index `(refine I64 (>= 0) (< n))`, every length under 2^59 | `lib/memory/buf.chiral:50-56`, `:17-18` | built (`E259`, `docs/elements/ledger.md:512`) | Phase 61's fixtures only (census below) |
| the value seat of `hbuf-put` and the fill seat of `hbuf-new` and `hbuf-grow`: a bare `I64` | `buf.chiral:51`, `:50`, `:53`; header *"(Hbuf s n) n 16-bit slots of I64, masked to the slot"* `:6` | built, unproven | as above |
| the store: `mov [rax+rcx*2+8], dx`, the low 16 bits of the operand | `lib/lowering/x64/mach.chiral:731`, chosen at `:741` | built | `hbuf-put` lowers to `i-sput (sw16)` by name (`lib/lowering/upper/lower.chiral:252`); the fill loop `nb-hfill` stores the same way (`lib/lowering/tal/bytes.chiral:851-863`) |
| the load: `movzx rax, word [rax+rcx*2+8]`, so every read is 0 to 65535 | `mach.chiral:729`, chosen at `:735`; the evaluator reads 2 bytes (`lib/lowering/tal/eval.chiral:109`, `:212`) | built | `hbuf-get` and `harr-get` lower to `i-sget (sw16)` (`lower.chiral:238`) |
| a signed read: `sx16`, two ALU ops at the caller | `buf.chiral:74` | built | `r_harr.prog:11` |
| the pinned types: `hbuf-new`, `-put`, `-get`, `-grow` share `lxb-nb-*` with `Bbuf`, the slot value `lxb-i64` | `lib/module/loader.chiral:552-560`, `:578-581`; `harr-get` `:587` | built | every load of a module declaring one of the 23 names (`:509-522`) |
| the TAL slot value type at `sw16`: `tt-i64` | `lib/lowering/tal/check.chiral:224` | built | `ck-fn` (row TC2, `prog/gate-region-buffer.chiral`) |
| the byte precedent: `E84` step 1 narrows `bbuf-put` and both `Bbuf` fills to `(refine I64 (>= 0) (< 256))` through a closed loader term `lxb-byte`, rewrites W3 to `(band x 255)`, and leaves `hbuf-new`, `hbuf-put` and `hbuf-grow` as they are | `docs/elements/specs/E84-sized-byte-builder-formerly-alloc-SPEC.md:285-300`, `:296` | specced, audited; `E84` at `design` (`ledger.md:175`) | waits on `E275`, `E276`, `E277`, `E286` (`E84` SPEC `:215`) |
| the width decision: a third carrier, signedness carried by `sx16` with no carrier of its own | `docs/arcs/parts/memory-discipline-M8.md:430-461`, `:456` | settled, built as `E259` | |
| `(band v k)` at a non-negative literal proves `[0, k]` for any operand | `E275`, `docs/elements/catalog.md:706` | `design`, SPEC audited (`ledger.md:528`) | `E84`'s W3 rewrite |
| `Bits n` | `E245` admits 64 (`docs/elements/specs/E245-spelled-width-family-bits-n-SPEC.md:155`); `E247` adds 32 (`catalog.md:678`) | `design` (`ledger.md:498`, `:500`) | no width 16 or 8 is admitted by any element |

**The consumer.** The unit lane holds traces in `Hbuf` (`M8.md:178`), 4M synapses at
16 bits in 8 MB (`docs/benchmarks/neuron-loop-allocation.md:156-161`). The benchmark's
driver carries no `Hbuf` subject at `HEAD`: `git grep hbuf` over `tools/bench/` and
`docs/benchmarks/` returns nothing, and *"G1 settled"* re-adds one (`:207`).

**The census.** Every call of `hbuf-put`, `hbuf-new` or `hbuf-grow` under `lib/`, `prog/`
and `tools/test/` at `HEAD` (`git grep` over the three directories, extern lines removed):

| site | call | value or fill | after this row |
|---|---|---|---|
| `tools/test/samples/e259/r_harr.prog:10` | `hbuf-put` twice | literals 40000, 65535 | checks unchanged (probe s1) |
| `tools/test/samples/e259/w3_hbuf_rmw.prog:18` | `hbuf-put` | `x`, the result of `step : (-> I64 I64)` (`:11-12`), 0 to 4095 by arithmetic | refused (probe s4); **one mask**, `(band x 65535)` |
| `tools/test/samples/e259/l09_hbuf_put.prog:13` | `hbuf-put` | its own inline lie, refused at load | unchanged: the subject is declared first, so the loader refuses it first |
| `r_harr.prog:9`, `w3_hbuf_rmw.prog:21`, `b2_hbuf_index.prog:7` | `hbuf-new` | literal 0 | checks |
| `l08_hbuf_new.prog:12`, `l09`, `l10`, `l11`, `l12`, `l23` at `:13` | `hbuf-new` | literal 0, under inline declarations | unchanged, as `l09` |
| `l11_hbuf_grow.prog:13` | `hbuf-grow` | literal 0, the loader lie's subject | unchanged |

Under `lib/` and `prog/` no def calls any of the three: `lib/` names them only in the
compiler (`lower.chiral:238`, `:252`; `lib/lowering/tal/erase.chiral:150-151`;
`loader.chiral:578-581`) and `prog/` only as fixture names in the judge
(`prog/gate-region-buffer.chiral:257`, `:283-284`, `:292`, `:307`, `:314`). Totals: 3
`hbuf-put` calls, 9 `hbuf-new`, 1 `hbuf-grow`; one needs a mask, none needs a guard, and
every fill is the literal 0. The reads, for the read narrowing of §4: `hbuf-get` at
`b2:7`, `w3:17`, `l10:13`; `harr-get` three times at `r_harr.prog:11`, each passed to an
`I64` parameter, and `b2:7`'s returned at its def's `I64` result.

**Probes** (sources in the scratch directory named above, `p/`):

| # | program | verdict |
|---|---|---|
| t1 | real `memory/buf`: `(hbuf-put s 2 b 0 -1)` in `seal-harr` | `OK` |
| t2 | the same at 70000 | `OK` |
| t3 | `hbuf-new` with fill 70000 | `OK` |
| t4 | `hbuf-grow` from 2 to 4 with fill -5 | `OK` |
| t5 | `hbuf-put` of `(- 0 9223372036854775807)` | `OK` |
| s1 | stand-in carrier `Hs` over §4's narrowed types: put 40000 then 65535 | `OK` |
| s2 | put 65536 | `cannot prove refinement` |
| s3 | put -1 | `cannot prove refinement` |
| s4 | W3H's loop verbatim: put `x` from `step` | `cannot prove refinement` |
| s5 | W3H with `(band x 65535)` | `cannot prove refinement` (`E275` unbuilt) |
| s6 | W3H with `x` guarded `(<i x 0)` false and `(<i x 65536)` true | `OK` |
| s7 | put of `(hs-get …)`, the read narrowed | `OK` |
| s7i | the same, the read at `I64` | `cannot prove refinement` |
| s8 | put of `(shr (hs-get …) 1)` | `cannot prove refinement` (`E275` unbuilt) |
| s9a | signed range `(refine I64 (>= -32768) (< 32768))`: put 40000 | `cannot prove refinement` |
| s9b | signed range: put -1 | `OK` |
| s10 | `hs-new` at a run-time length `k` under 2^59, fill 0 | `OK` |
| s10b | `hs-grow` 2 to 4, fill 0 over `hs-new` fill 65535 | `OK` |
| s10c | `hs-grow` fill -5 | `cannot prove refinement` |
| s10d | `hs-new` fill 70000 | `cannot prove refinement` |
| s12 | `(let (x (hs-get …)) (hs-put … x))` | `OK` |
| s13 | put `(band v 65535)`, `v` a bare `I64` parameter | `cannot prove refinement` (`E275` unbuilt) |

t1 to t5 are the defect: every out-of-range 16-bit store checks today. The `s` rows use
stand-in externs, since `HEAD`'s loader refuses `memory/buf`'s own names at any type but
today's (`loader.chiral:578-587`).

**Prior art.** FD-159 (`records/findings.md:5247`) pins the class, CWE-197, and how the
byte builder answers it. No `FD` row pins how a published language types a store into a
16-bit element: `git show HEAD:records/findings.md | grep -i -E
'store16|i32\.store|\bu16\b|\bi16\b|short\[\]|try_from'` over its 174 rows finds no store
rule. Owed research, unpinned: Wasm's `i32.store16`, Rust's `as u16` against `u16::try_from`,
Zig's `@intCast` against `@truncate`, and an Ada range subtype, each read for whether the
narrowing is checked, explicit or silent. The design rests on `E84`'s settled form and the
tree's own load; no claim below leans on those sources.

## 3. The delta

Four seats and two results, and one fixture:

1. `hbuf-put`'s value seat and the fill seats of `hbuf-new` and `hbuf-grow` carry no range
   (`buf.chiral:50-53`), and the loader pins them that way (`loader.chiral:553-560`), so
   t1 to t5 check. `E84` closes the byte form and states it leaves these (`E84` SPEC
   `:296`).
2. `hbuf-get` and `harr-get` return a bare `I64` (`buf.chiral:52`, `:56`) though the load
   zero-extends 16 bits (`mach.chiral:729`). Once the seats narrow, a slot copied to a slot
   is refused (s7i) and a shift-decay cannot reach `E275`'s `shr` rule, which needs the
   operand's ceiling (`catalog.md:706`; s8).
3. `w3_hbuf_rmw.prog:18` writes an unrefined `x`, refused once the seat narrows (s4).
4. No gate row refuses an out-of-range 16-bit store, and no mutant would redden if the
   range were dropped. `hbuf-grow`, whose fill this row narrows, is called by no run
   fixture: `l11_hbuf_grow.prog:13`, a load refusal, is its one call.

Signedness, the width carrier, the index bound and the handle's life are held already
(`M8.md:456`; `buf.chiral:17-18`, `:11-14`).

**Verdict:** a real delta, small.

## 4. The shapes

### Shape A: unsigned slot, 0 to 65535, reads narrowed to match, own element
- **Form:** `hbuf-put`'s value seat and the fills of `hbuf-new` and `hbuf-grow` read
  `(refine I64 (>= 0) (< 65536))`; `hbuf-get` and `harr-get` return it. The loader gains a
  closed term `lxb-half` and four `lxb-hb-*` rows beside `lxb-nb-*`, the form of `E84`'s
  `lxb-byte` and `lxb-bb-*` (`E84` SPEC `:291-296`). A signed value is written as
  `(band v 65535)` under `E275` and read through `sx16`. W3H writes `(band x 65535)`, the
  form `E84` gives W3 (`:300`).
- **Costs:** about 20 compiler-source lines over `buf.chiral` and `loader.chiral`, one
  fixture line, a compiler generation under the BUILD RULE (the loader is in the
  compiler's closure; the refinement erases at lowering, so `C1 == C2` and emission is
  unchanged). W3H waits on `E275`.
- **Forbids:** a silent truncation into a 16-bit slot on every route a program has. A
  signed writer states its encoding with a mask; the mask itself wraps a value outside
  the signed range, and a caller that wants that range proven guards it first (s9b's
  range, then the mask).

### Shape B: signed slot, -32768 to 32767
- **Form:** the seats at `(refine I64 (>= -32768) (< 32768))`; the load changed to
  `movsx` (`mach.chiral:729`) and the evaluator's read sign-extended
  (`eval.chiral:212`), so a read matches the write; `sx16` retired.
- **Costs:** a `Mach` encoding and evaluator change with a gate row each, the listing's
  `slot16` reading, and R-harr's pinned output rewritten: 40000 and 65535 are refused
  (s9a) and the row's line `-1` (`gate-region-buffer.chiral:292`) changes meaning. It
  departs from `E84`'s byte form, which stays unsigned with `sx8`.
- **Forbids:** an unsigned trace above 32767 without a mask, and the read-copy symmetry
  unless the load changes too.

### Shape C: fold into `E84`
- **Form:** Shape A's lines added to `E84`'s step 1.
- **Costs:** a revisit AMEND of an audited design and SPEC (`E84` SPEC `:296` states the
  opposite), and `E84`'s four kernel preconditions (`:215`) placed before a change that
  needs one of them.
- **Forbids:** nothing Shape A permits.

### Shape D: wait for `Bits 16`
- **Form:** the slot's value type becomes `(Bits 16)` when `crypto-primitives/K66`
  (`E245`) lands.
- **Costs:** no element admits width 16: `E245`'s admitted set is 64
  (`E245` SPEC `:155`), `E247` adds 32. The wait has no end the tree names, and the
  defect (t1 to t5) stays live through it.
- **Forbids:** an `I64` at the slot, the day it lands.

## 5. The call

- **Chosen:** Shape A. The slot's range is what the machine stores and loads: the store
  keeps 16 bits (`mach.chiral:731`) and the load zero-extends them (`:729`), so
  `0 <= v < 65536` is the one range a read can return, and a write proven in it round-trips
  exactly. `E84` settled the same form for bytes, unsigned with `sx8` for a signed read, and
  `M8` settled that signedness adds no carrier (`M8.md:456`). The census needs one mask
  and no guard. The reads narrow because the load already guarantees the range and a copy
  or a decay between slots needs it (s7, s7i, s8); no caller's verdict moves, since every
  read reaches an `I64` parameter or result (probe s14).

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Unsigned 0 to 65535 or signed | RESOLVED: unsigned | the load at `mach.chiral:729`; `E84` SPEC `:285-296` for bytes; `M8.md:456`; R-harr pins 40000 and 65535 read back unsigned and `-1` through `sx16` (`gate-region-buffer.chiral:292`) |
| 2 | One element with `E84` or its own | RESOLVED: its own | the two touch different carriers and loader rows, and `lxb-hb-*` beside `lxb-nb-*` leaves `E84`'s re-taken lines (`E84` SPEC `:238-239`) unmatched by this change, so the two land in either order. Neither removes `lxb-nb-*`: `lxb-nb-get` stays live for `bbuf-get` (`loader.chiral:590`), which `E84` leaves, and `lxb-nb-new`, `-put` and `-grow` are the restore text of `E84`'s mutants MB and MB2 (`E84` SPEC `:843-844`) and of this row's. Folding would reopen an audited SPEC that states the opposite (`:296`) | ⚑ *2026-11-08, MD-16: `E84` now narrows `bbuf-get` too, so `lxb-nb-get` stays live for `hbuf-get` until this element builds, then only as `E84`'s mutant MG's restore text; a cleanup deleting it rewrites MG in the same commit.*
| 3 | Wait on `Bits 16` (`E245`) | RESOLVED: no | no element admits width 16 (`E245` SPEC `:155`; `catalog.md:678`); the refinement proves the range on every route by itself, the way `E84` proceeds before `K66` (`docs/banks/attack-position.md:73`). Moving the slot to `Bits 16` is a change of value type with no row; reported as a hole |
| 4 | Narrow `hbuf-get` and `harr-get` | RESOLVED: yes | the load's range (`mach.chiral:729`); s7, s7i, s8; census reads all reach an `I64` parameter or result (s14) |
| 5 | W3H's rewrite: mask or guard | RESOLVED: `(band x 65535)` | `E84`'s W3 (`E84` SPEC `:300`); a mask adds no branch to the loop rows A2 and W3H measure (`gate-region-buffer.chiral:307`, `:314`). The guard form checks at `HEAD` (s6) |
| 6 | W3H needs `E275` | DEFERRED(`E275`) | s5: `band`'s range is `E275`'s rule, `design` with SPEC audited (`ledger.md:528`). The build's step 0 stops if `E275` is unbuilt |
| 7 | A proven signed put, a library def taking `(refine I64 (>= -32768) (< 32768))` | RESOLVED: not built | no census site writes a signed value; a signed writer masks under `E275`, and a guard proves the signed range where a caller wants it. `E84` builds no signed byte put either, reading through `sx8` (`E84` SPEC `:287-296`); signedness adds no carrier (`M8.md:456`) |
| 8 | Where the gate lives | DEFERRED(`E259`'s Phase 61) | the rows are on `Hbuf`, beside B2, L8 to L14, R-harr and W3H (`gate-region-buffer.chiral:257`, `:283-284`, `:292`, `:307`); the SPEC settles it. Phase 61 resolves its roots once because no mutant edits `memory/buf` (`tools/test/region-buffer.sh:14-15`); this row's mutants edit `buf.chiral` and `loader.chiral` together, so its roots resolve per mutant over the scratch `lib/`, or the gate takes its own phase as `E84`'s Phase 80 does (`E84` SPEC `:301-307`). Its mutant labels avoid Phase 61's MB1 to MB14 |
| 9 | `hbuf-new` and `hbuf-grow` accept an effectful length (class 20 below) | DEFERRED(`E277`) | PRB-147's owner is `checker-core/CK41` (`records/lenses/problems.md:2064`), minted `E277` |

### The position sweep: Shard 1 at a 16-bit slot

The twenty classes of `docs/banks/attack-position.md:69-88`, each read against `Hbuf`.

| # | class (CWE, `CVCWECSV`) | today on `Hbuf` | held by, after this row |
|---|---|---|---|
| 1 | size by wrapping arithmetic, then allocated (680, 190, 131) | the length is under 2^59 (`buf.chiral:50`, `:53`) and `nb-hbuf-new` shifts it left once (`bytes.chiral:919-921`), so `2n < 2^60` cannot wrap; a sum computed before the call is unchecked (`docs/definitions/bug-classes.md:86`) | type, kept; the caller's sum is the tree-wide overflow row's |
| 2 | write or read past either end, off by one (787, 125, 786, 193) | every index `(refine I64 (>= 0) (< n))` (`buf.chiral:51-52`, `:56`); B2 refuses index 4 of 4 (`gate-region-buffer.chiral:257`) | type, kept |
| 3 | a length taken from input and trusted (130, 126) | the length word is written by the allocation, `2n` (`bytes.chiral:917-924`); `seal-harr` seals all `n` slots and `Harr` offers `harr-get` alone (`buf.chiral:56`, `:69`) | construction, kept |
| 4 | a slot nobody wrote (908) | every slot gets the fill at `new` and `grow` (`nb-hfill`, `bytes.chiral:851-863`), and fresh cells read zero (`E255`) | construction, kept; the fill is proven in range by this row |
| 5 | a value truncated or sign-extended into the slot (197, 194, 195, 191) | `hbuf-put`, `hbuf-new`, `hbuf-grow` take `I64`; the store keeps the low 16 bits (`mach.chiral:731`); t1 to t5 check | **type**: the value seat and both fills at `0 <= v < 65536`; reads typed the same off the `movzx` load (`:729`); signed reads by `sx16` (`buf.chiral:74`), signed writes by an explicit `band` under `E275`. Gate rows and a mutant per seat (§6) |
| 6 | the handle used after the seal, or sealed twice (416, 415) | every operation names `(st s)`; the seal takes the block (`buf.chiral:11-14`, `:69`) | type, kept |
| 7 | the sealed slots read at another type (843) | `seal-harr` retypes `Hbuf` to `Harr` only (`lib/lowering/upper/seal-erase.chiral:101-102`); no cast reaches `Bytes` and host order is unobservable (`M8.md:476-481`) | construction, kept; `RE1` for a keyed mark |
| 8 | unbounded growth, quadratic building (407, 789, 1325) | `hbuf-grow` copies `n` slots per call (`bytes.chiral:944-954`); a grow by one per step is the caller's quadratic; no `hbuf-grow` caller exists outside `l11` | limit: a region's size bound is `memory-discipline/M13`'s |
| 9 | a failed allocation (789) | `ti-bnew` in `nb-hbuf-new` and `nb-hbuf-grow` traps when the arena cannot commit (`bytes.chiral:921`, `:948`) | limit: `errors-as-values/EV19` beyond `seal-bld`, per Shard 1's row 86 |
| 10 | secret slots left in released memory (226, 244, 14) | nothing frees (`buf.chiral:15`) | limit until `E82`, as Shard 1's row 78 |
| 11 | the length or a write's timing reveals a secret (203, 208) | the store is one instruction and `nb-hfill` branches on the index alone (`bytes.chiral:853-856`) | construction, kept |
| 12 | a speculated write or read past the check (1342) | no barrier under `lib/lowering` | limit until `records/author-calls.md:656` is ruled |
| 13 | a stream's length read twice (367) | `Hbuf` has no stream form | does not apply |
| 14 | a NUL or a multi-byte unit split at a crossing (170, 158, 135, 176) | `Harr` has no route to `Bytes` (`M8.md:478-481`) | construction, kept |
| 15 | a buffer appended into itself while it grows | no bulk append on `Hbuf` | construction |
| 16 | a size pass and a fill that disagree | no size pass | does not apply |
| 17 | a linear handle dropped through a `(_ …)` arm (404) | the handle is unrestricted (`buf.chiral:10`) | does not apply; the region holds the cell |
| 18 | a failed allocation elsewhere ends the process (789) | as class 9 | limit, `EV19` |
| 19 | an exact-length site sealed short at a cursor | no cursor; the seal takes all `n` | does not apply |
| 20 | a length read twice through an effectful term (367, 787) | live: `hbuf-new` accepts an effectful length (PRB-147, `records/lenses/problems.md:2064`, `CK41`'s audit row b2) | type, by `E277` (`checker-core/CK41`); this row adds nothing to it |

No class here is missing from [[bug-classes]]: class 5 is its out-of-range row
(`docs/definitions/bug-classes.md:84`).

## 6. The mint packet

- **Elements:** one. The four seats and the two reads constrain each other: a narrowed
  seat without the narrowed read refuses a slot-to-slot copy (s7i), and a narrowed read
  without the seat proves nothing about what is stored.
- **Band:** `UNASSIGNED`. The arc's block `E81-E85` is minted
  (`docs/arcs/memory-discipline-arc.md:18`).
- **Catalog row:**
  `| E<NN> | **Hbuf's 16-bit stores proven in range**: hbuf-put's value and the hbuf-new and hbuf-grow fills typed (refine I64 (>= 0) (< 65536)), and hbuf-get and harr-get returning it off the zero-extending load, pinned by the loader as closed terms in the form of E84's lxb-byte; a signed value is masked by the caller under E275 and read through sx16 | law | CWE-197, CVCWECSV:172, FD-159 §5; E84's byte form | internal | the 16-bit store kept the low bits of any I64 with no refusal (PRB-142), the form E84 closes for bytes and leaves on Hbuf | SH |`
- **Ledger row:**
  `| E<NN> | region-buffer | design | Hbuf's 16-bit stores proven in range: lxb-half and lxb-hb-new, -put, -get, -grow in the loader; buf.chiral's hbuf-new, hbuf-put, hbuf-get, hbuf-grow, harr-get at (refine I64 (>= 0) (< 65536)); W3H writes (band x 65535). Check: Phase 61 rows, each refused cannot prove refinement: put 65536, put -1, hbuf-new fill 70000, hbuf-grow fill -5; a lie at today's unrefined value seat refused jg-buf-type; admitted and run: a slot copied to a slot, a frozen slot written back (hbuf-put of harr-get), hbuf-grow 2 to 4 reading the fill at slots 2 and 3, R-harr unchanged, W3H 0 B; mutants, each red, each editing buf.chiral and loader.chiral together: the put seat at I64, each fill at I64, the hbuf-get result at I64, the harr-get result at I64; BUILD RULE C1 == C2; waits on E275 | memory-discipline/M14, E259, E275 | SH |`
- **Size:** S. Compiler source about 20 lines over 2 files: `buf.chiral` five seats and
  the header's `:6` (6 lines); `loader.chiral` `lxb-half` and four `lxb-hb-*` rows (about 9
  lines) and five `cond` rows (`:578-581`, `:587`). One fixture line (`w3_hbuf_rmw.prog:18`).
  The gate about 12 judge rows in `prog/gate-region-buffer.chiral` and 5 mutants in `tools/test/region-buffer.sh`, with about 7
  sources of 8 lines each. Basis: `E84`'s step 1 at `E84` SPEC `:285-323`, which makes the
  same change on one carrier and sizes it at about 20 lines over 3 files.
- **Related:** [[arcs/memory-discipline-arc]], `E84`, `E259`, `E275`, `E277`,
  [[banks/attack-position]], PRB-142, PRB-147.

Every `E#` named here is already minted.

## 7. Design audit, 2026-11-08

`pipeline-audit` at DESIGN level, at `HEAD` `dfe84d03`. `HEAD`'s binary changed at `13238271`
(`E257` step 2 promoted): `bin/chirality-bin` from `git show HEAD:` is sha256 `2de4de90…`.
Between `f441d35c`, the commit §2 read, and `HEAD`, no file this design cites under `lib/`,
`prog/` or `tools/test/` changed; `attack-position.md` and `problems.md` changed, and every
line cited from them was re-read at `HEAD`. Every probe is one `bin/chirality check` over a
`git archive` of `bin`, `lib`, `prog` and `tools/test/samples/e259` in
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/m14a/`
(sources in its `p/`). Nothing was compiled to run.

**Verdict: PASS**, with the FIXes below and no blocking FLAG. The flip is not run here: this
pass writes the design alone, and `--mint` writes the catalog, the ledger and the arc.

**§2's probes, re-run on `2de4de90`.** t1 to t5, s1, s6, s7, s9b, s10, s10b and s12 `OK`; s2,
s3, s4, s5, s7i, s8, s9a, s10c, s10d and s13 `cannot prove refinement`. Each verdict is the one
§2 records.

**Unsigned, against the machine, the evaluator and `sx16`.** The store is
`mov [rax+rcx*2+8], dx` (`mach.chiral:731`), the load `movzx rax, word [rax+rcx*2+8]`
(`:729`), each picked by `sw16` (`:735`, `:741`). The evaluator agrees: `le-write` stores
`(band v 255)` then `(shr v 8)` for 2 bytes (`eval.chiral:116-119`, called at `:223`), so any
`I64` keeps its low 16 bits, and `le-read` assembles them with `bor` and `shl` and no sign
step (`:111-114`, called at `:212`), so a read is 0 to 65535. `sx16`, `(- (bxor x 32768)
32768)` (`buf.chiral:74`), maps that range onto -32768 to 32767, and over a value
`(band v 65535)` wrote it returns `v` for every `v` in the signed range. A write proven in
`[0, 65536)` round-trips on both cores.

**The narrowing, against the census.** The census was re-taken by `git grep` over `lib/`,
`prog/` and `tools/test/` and matches §2 call for call. Stand-in probes over §4's types, each
`OK`: s14, `harr-get`'s narrowed result passed to an `I64` parameter and to `sx16` (R-harr's
shape), `hbuf-get`'s returned at a def's `I64` result (B2's) and added to a literal; s18, a
frozen slot written back, `(hs-put … (hr-get …))`. Each truncation probe is refused
`cannot prove refinement`: s2 (65536), s3 (-1), s10c (grow fill -5), s10d (new fill 70000),
s15 (`(+ (hs-get …) 1)`), s16 (`(sx16 (hs-get …))`), s17 (2^63 - 1), and s18i (the write-back
with `harr-get` at `I64`). The load-refusal fixtures L8 to L14 and L23 declare `hbuf-new` at
today's type beside their subject; once the loader's literal narrows that line is a second lie.
The loader refuses in declaration order (probe o3: the narrowed `hbuf-new` first reports
`hbuf-new`; o1: second, it reports `hbuf-snapshot`), and every one of the eight declares its
subject first, so each row keeps its pinned name.

**Either order, against `E84`'s audited SPEC.** `E84` step 1 re-takes `buf.chiral`'s
`bbuf-put` line and the loader's `bbuf-put` row by text (`E84` SPEC `:237-240`), inserts
`lxb-byte` and `lxb-bb-*` after `lxb-nb-grow` (`:290-296`), and changes no `Hbuf` line (`:296`). This
row changes the four `hbuf` rows and `harr-get` (`loader.chiral:578-581`, `:587`) and inserts
beside the same anchor; neither change matches the other's re-taken text, so the claim holds.
The design's second sentence did not: `E84` deletes no `lxb-nb-*`, `bbuf-get` keeps
`(lxb-nb-get "Bbuf")` (`:590`), and `E84`'s mutants MB and MB2 restore
`(lxb-nb-put "Bbuf")` and `(lxb-nb-new "Bbuf")` (`E84` SPEC `:843-844`), so a removal would
leave those mutants failing to build, red for the wrong reason (FIX, question 2). The catalog
row said "beside E84's lxb-byte", which does not exist if this row lands first (FIX).

**The class table, probed where a verdict shows it.** Class 1: `hbuf-new` at length 2^59
refused (c1). Class 2: `hbuf-put` at index 4 of 4 refused (c2), index 3 `OK` (c2ok). Class 5:
the probes above. Class 6: `hbuf-put` from a `->` def, with no `(st s)` row, refused
`effectful application at a pure seat` (c6). Class 20: the length read twice through an
effectful term checks on `Hbuf` today (c20b: `hbuf-new s (k s unit) 0` handed to a def whose
`w n` seat takes `(k s unit)` again, `OK`), so PRB-147 is live on this carrier as the table
says. Every other answer is a construction, a limit or "does not apply", and each was read at
its cited line. No class answer is broken.

**Phase 61, against `E259`'s gate.** The rows belong beside B2, L8 to L14, R-harr and W3H
(`gate-region-buffer.chiral:257`, `:283-284`, `:292`, `:307`). Phase 61's front end resolves its
roots once, because no mutant of `E259`'s edits `memory/buf` (`tools/test/region-buffer.sh:14-15`).
This row's mutants must edit `buf.chiral` and `loader.chiral` together, since either alone makes
the loader refuse every root `jg-buf-type`; so its roots resolve per mutant, or the gate takes its
own phase as `E84`'s Phase 80 does. Recorded in question 8 for the SPEC (FIX). The ledger row
named four mutants and the size three, and `harr-get`'s narrowing had no row and no mutant;
s18 and s18i show the row a mutant reddens (FIX).

**Decision discipline.** Question 7's RESOLVED cited no settled document; it now cites `E84`'s
byte form and `M8.md:456` (FIX). Every DEFERRED names a minted `E#`.

**Mint packet.** Band `UNASSIGNED` is legal: the arc's block is minted (`:18`). The catalog row
has the catalog's columns. The ledger row lacked the origin column that recent mints carry
(`E286`, `E287`, `ledger.md`); it now reads `memory-discipline/M14, E259, E275` (FIX).

**FIXes.** §2's read census, B2's read reaches an `I64` result, not a parameter; §5's call and
question 4 the same. Question 2, `lxb-nb-*` is kept, with the reason. Question 7, its citations.
Question 8, the per-mutant root resolution and the mutant labels. §6, the catalog row's
`lxb-byte` wording; the ledger row's write-back row, the `harr-get` mutant, the paired edit and
the origin column; the size's five mutants and the judge's file. `status: audited`. No line was
added above this section.

**Prior art.** §2's statement stands: FD-159 pins the class, and no `FD` row pins how a
published language types a 16-bit store. Owed to one `research` run: Wasm's `i32.store16`,
Rust's `as u16` against `u16::try_from`, Zig's `@intCast` against `@truncate`, and an Ada range
subtype.

**Holes, for the session to row.** `Bits 16`: no element admits width 16, and moving the slot to
it has no row (question 3). The coupling between `E84`'s mutants and `lxb-nb-new`, `-put`,
`-grow`: any later cleanup that deletes them breaks MB and MB2 with no gate naming the cause.
