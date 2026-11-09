---
row: memory-discipline/M3
arc: memory-discipline
title: alloc-reuse, a static free and reuse for values of a linear type
kind: law
origin: new
req: 1
status: audited
updated: 2026-11-08
---

# memory-discipline/M3: alloc-reuse, closed by its design

> One roster row worked up, produced by the `element-design` run. The row holds `E83` from
> before the current pipeline. §3 closes it, so §6 mints nothing and amends two minted rows. ⚑ *Withdrawn by CI21, §8; §9 is the design.*

## 1. The obligation

- **The row:** a drop at a linear or unique binder whose branch builds a same-size constructor
  writes that constructor over the dropped cell. Its design owes a uniqueness route, a stated
  space property and a measured pairing rate (`docs/arcs/memory-discipline-arc.md:102`).
- **Serves:** requirement 1 of [[arcs/memory-discipline-arc]], "Peak is bounded at a scope the
  program names: what a reset keeps plus what is allocated after it", observed as
  `prog/prose-lint.prog` over the default scope with peak RSS below this box's memory
  (`docs/arcs/memory-discipline-arc.md:72-73`).
- **Goal:** [[goals/local-ai]], condition 1 (`docs/goals/local-ai.md:55-56`).

## 2. What the tree holds

Measured 2026-10-31 at `debe2c53`, on a scratch copy of `bin/`, `lib/` and `prog/`, compiler
sha256 `6bdc4d38…`.

- **Bank:** [[banks/memory]]. Shard 1 (`docs/banks/memory.md:87`) is the arena, shard 4 (`:134`)
  the linear discipline over a `Pool`, and shard 6 (`:173`) the byte cells. No shard reuses a
  value cell.

| what exists | where | rung | reached by |
|---|---|---|---|
| the drop hook | `adrop` at `lib/memory/alloc.chiral:24`, its accessor at `:34` | SEEDED | a grep of `lib/` and `prog/` finds no caller |
| one site per constructor | `ti-cona` at `lib/lowering/mach/emit-core.chiral:151` | ENFORCED | every compile |
| every read of a value cell | a boxed `ti-tcase` (`lib/lowering/tal/ir.chiral:44`), binding all fields at branch entry through `emit-binds` (`lib/lowering/mach/emit-core.chiral:191`) | ENFORCED | every compile, and the identity row below tests the claim |
| quantity at the lowering | dropped: `peel-pi` keeps `dom` and discards `q` at `lib/lowering/compile-front.chiral:121-123` | ENFORCED | every compile |
| a linear type | `linear-binder-bad` at `lib/typing/kernel.chiral:361`, E242 at `docs/definitions/status-ledger.md:209` | ENFORCED | any binder of a linear type |
| the zero contract | stated at `lib/lowering/x64/mach.chiral:649-652`, gated as phase 56 | ENFORCED | `M10` |

### The instrument: how much a perfect licence could reuse

A scratch pass over the whole `TIFn` image, run after `ck-tiprog` in `emit-elf-m`. On each path
through a function it holds one token per boxed scrutinee, sized by its branch's binds. A
`ti-cona` takes a token of its own size when the token's slot is absent from the fields and
unread in the rest of the code. A probe bumps a per-site count and writes the site's index into
the high half of the cell's tag word. A probe at every boxed `ti-tcase` reads that half, clears
it, and takes the cell back off the site's tally. So at exit each site's tally is the cells it
built whose token was never read again.

That tally is the **oracle**: it needs no proof of uniqueness, so it bounds every route at this
pairing rule. A real route reaches it or less. It leaves out default arms, reuse across a call
boundary, and a larger cell under a smaller constructor.

**Identity.** The probed compiler self-compiled the plain source and `cmp`s equal to
`6bdc4d38…`, with every cell's tag word carrying the probe. The probed `prose-lint`'s rows `cmp`
equal to stock. So no reader of a value cell bypasses `ti-tcase` on these runs, and the high
half of a tag word is free.

| subject | allocated, B | byte cells | nullary cells | paired | oracle |
|---|---|---|---|---|---|
| self-compile | 399,770,904 | 83,608,456 | 38,722,896 | 233,403,192, 58.4% | **197,412,472, 49.4%** |
| `prog/prose-lint.prog` on `docs/elements/catalog.md`, the largest path | 655,496,360 | 512,501,808 | 71,714,520 | 57,126,272, 8.7% | **47,103,640, 7.2%** |
| the same over the default scope, one process per path, 882 paths | 15,177,383,864 | 7,305,915,736 | 3,905,284,264 | 3,129,868,976, 20.6% | **2,575,294,984, 17.0%** |
| `sA`, 1,000 ChaCha blocks (`tools/bench/crypto-kernel.sh:74`) | 5,776,576 | 944,576 | 0 | 1,496,000, 25.9% | 1,360,000, 23.5% |
| `rmw`, 10,000,000 ticks (`tools/bench/neuron-loop.sh:54-64`) | 560,000,240 | 320,000,216 | 0 | 0 | 0 |

Static sites: 1,879 paired of 10,684 in the compiler, 1,865 of 10,851 in `prose-lint`.

**The self-compile's split, read at the joins of `lib/lowering/compile-all.chiral:18`.**

| phase | allocated, B | oracle, B | left under a perfect licence |
|---|---|---|---|
| `compile-front` | 110,388,080 | 49,830,608, 45.1% | 60.6 MB |
| `back-program` | 134,008,344 | 88,823,032, 66.3% | 45.2 MB |
| `emit-elf-m` | 155,374,464 | 58,758,816, 37.8% | 96.6 MB |

**What reuse adds over `M2`.** `M2`'s `P1` peaks at 678 MB, 655.3 MB of it the largest path
(`docs/arcs/parts/memory-discipline-M2.md:69`, `:71`). A perfect licence takes 47.1 MB off that,
7%, against `MemTotal` 8,153,320 kB. `M2`'s `P5` is 224 MB, resting on the largest phase
(`:73`), and a perfect licence moves that phase from 155.4 MB to 96.6 MB. The self-compile
already fits, as `M2`'s row says (`docs/arcs/memory-discipline-arc.md:101`).

**49.4% is a share of bytes allocated, and peak under `M2` reads one phase.**

| self-compile | peak | what a perfect licence takes off that peak |
|---|---|---|
| no scope, stock | 440,412 KiB, 451 MB | 197.4 MB, 44%, its whole oracle |
| `M2`'s scopes with the forward | 222,596 KiB, 228 MB | 58.8 MB, 26%, the oracle inside `emit-elf-m` |
| those scopes plus the three copy edits | 199,940 KiB, 205 MB, measured | |
| and the static cell | about 196 MB, the phase's 8.7 MB taken off | 34.4 MB, 18% |

The first three peaks are `ru_maxrss` on this box. So the cost walked away from on the program this
tree runs most is about 34 MB of 196 MB under an oracle no route reaches, on a phase where byte cells
are 68.2 MB of 124.2 MB and `M4` holds those. Removing 97.1 MB moved wall from 0.893 s to 0.783 s,
best of 5, so the 94.7 MB of oracle left prices near 0.1 s at most, and a reuse still writes every
field that a removal does not.

**Where the oracle sits.** `l-snoc` 48.7 MB, `cenv-pop` 27.2 MB, `cenv-del` 22.4 MB and `append`
20.2 MB are 60% of the self-compile's. On the largest `prose-lint` path, `scan-go` and its
outlined arms build 52.6 MB with 2.3 MB of oracle, so the per-offset cells that
`docs/benchmarks/text-matcher-allocation.md` names have no partner on their branch. Byte cells
are 78% of that path, and a same-size constructor reaches none of them.

### The licence, probed

| # | probe, under `chirality check` | answer | reads |
|---|---|---|---|
| L1 | a `(1 xs (List I64))` def matching `xs` | OK | a linear binder over plain data checks |
| L2 | a `(-> (List I64) I64)` def calling L1's def twice on one binder | **OK** | the callee holds a shared value |
| L3 | a linear `inc-all` called on `a`, with `a` read afterwards | **OK** | a write over `a`'s cell inside `inc-all` is visible to the caller |
| L5 | `t` from `(cons h t)` under a linear `xs`, passed twice | **OK** | the tail of a linear binder is unrestricted |
| L7 | a closure over a shared list calling a linear def | OK | as L2 |
| L8 | `xs` itself passed twice under its own linear binder | refused | what the binder does promise |
| L9 | a `Box` with a quantity-1 field, `let`-bound at omega | refused | a linear *type* binds at 1 everywhere |
| L10 | two `Box` cells over one shared list | OK | the `Box` cell is single-owner, and its field stays shared |
| L11 | with `(data Sp () (sp (1 st I64)))`, `(twice Sp un (sp a))`, where `twice` takes `(0 A (type 0))`, a `(-> (1 y A) I64)` and an `A` and calls the arrow twice | **OK, exit 42** | a linear type loses its quantity at an unrestricted `A` binder when the argument is a fresh value. `(twice Backend backend-close (backend-open "http://h:1"))` checks OK too. A variable bound at 1 and passed there is refused |
| L12 | a `Sp` captured by a returned closure, read through two calls | OK, exit 42 | the closure hole, on a record |
| L13 | an inner linear record read twice out of an outer one's quantity-1 field | refused | a linear field of a linear type stays single-owner |
| L14 | `(data LL () (ln) (lc (k I64) (v I64) (1 t LL)))`, with a `pop` that compares `k` and keeps it, and a `get` handing the list back in `(gr (x (Maybe I64)) (1 l LL))` | OK | a linear list over plain keys checks on today's kernel, with one fresh `gr` per level of a read |

So a `1` binder constrains the callee's body and says nothing about what else holds the value.
**A linear type is the one candidate for a uniqueness proof.** Its own cell, and a linear field of
it, is single-owner where the checker holds (L8, L9, L13). A plain field inside it stays shared
(L10). It has two holes: a closure over a linear value crossing a return drops it to omega
(`docs/arcs/parts/memory-discipline-M8.md:343`, L12), and an unrestricted type-variable binder takes
one in (L11), which `records/lenses/problems.md` holds no row for. A reuse on either route writes
over a cell that is read again.

| who carries the licence | on the subjects |
|---|---|
| a `(1 name` binder on a `def` or `declare` | **0** of 1,589 defs in the compiler's blob and 0 of 1,659 in `prose-lint`'s, so 0 sites and 0 B. The row's counts are comments and off-path files: `lib/lowering/tal/bytes.chiral:27`, `lib/surface/parse.chiral:1392`, `lib/typing/diag.chiral:387`, `lib/typing/reflect-floor.chiral:33-54` |
| a linear type | 22 constructors in each blob, every one a port's result record, such as `(recv-closed (1 sock Sock))`. Outside `lib/lowering/tal/sys.chiral` no module on either path names one in a pattern. `rmw` builds 240,000,000 B of `pr-r` in `nb-pool-read` and pairs 0, since the constructor sits in the callee. The defs naming one pair 0 B and leave 0 B of oracle on both subjects |
| `St` as a linear type | `(st-add s0 (rounds s0 10))` reads `s0` twice at `lib/crypto/chacha.chiral:154`, so the kernel's own feed-forward refuses it |

### What a removed cell reaches, on the same subjects

| edit, on a scratch tree | self-compile allocated, B | output |
|---|---|---|
| `cenv-pop` returns its list on a miss (`lib/lowering/upper/optimize.chiral:51`) | 372,555,160, down 27.2 MB | `cmp` equal to `6bdc4d38…` |
| `cenv-del` the same (`lib/lowering/mach/emit-core.chiral:24`) | 377,292,008, down 22.5 MB | `cmp` equal |
| the eight `(l-snoc Instr …` sites at `lib/lowering/upper/lower.chiral:240`, `:244`, `:248`, `:257`, `:289`, `:299`, `:319` and `:339` accumulate reversed, reversed once at `block` | 352,334,848, down 47.4 MB | 50 bytes differ in the ELF; the resulting compiler rebuilds the plain source to `6bdc4d38…` |
| all three | **302,640,208** | stage 2 `cmp`s equal to stage 3. `ru_maxrss` 440,412 KiB to **345,500 KiB**. Wall 0.893 s to 0.783 s, best of 5 |
| plus one static cell per nullary tag under 64, as a literal `[tag]` | **258,373,744**; phases 100.4, 33.8, 124.2 MB; oracle left 94,710,504 B | the resulting compiler rebuilds the plain source to `6bdc4d38…` |
| the static cell alone, `prose-lint`'s largest path | **583,781,840**, down 71.7 MB, more than the whole oracle there; oracle left 31,640,072 B | rows `cmp` equal |

No edit needs a uniqueness proof. Over the default scope nullary cells are 25.7% against the
oracle's 17.0%. In `sA`, `qround`'s 80,000 `Q4` cells pair 0, because the constructor is in the
callee and the token in the caller, and `dround`'s `St` reaches 1.36 of 5.78 MB. `sB` builds no
product at 0 B and runs 3.1 to 3.4x faster
(`docs/benchmarks/crypto-kernel-allocation.md:23-24`). `emitted-speed/X1` to `X3` own that
(`docs/arcs/emitted-speed-arc.md:88-98`, `:326`).

### Prior art

FD-145 §3 (`records/findings.md:4708`) has Koka's peak coming from the free, its reuse moving
time, and sharing named at compilers' scoped environments. FD-90 §4 (`:3530`) holds the run-time
uniqueness test and FP²'s split: a static check of the definition, "plus either uniqueness typing or
a run-time test at the call". FD-143 (`:4634`) pins the same objection L2 measures,
`ENTENTE22:193-194`, that a linear value may have been duplicated earlier, and FD-145 (`:4806`) has
LFPL and FP² under uniqueness types with the duplicated code as their price. So L2's reading stands
on three pinned rows. MD-06 carries FD-145's limit that no pin measures reuse with no free, and the
tally above is that measurement, for this tree. `grep -i` of `records/findings.md` for `Morphic`,
`Lobster`, `ownership inference`, `nullary constructor`, `static closure` and `constant constructor`
finds no row on the point. Owed to `research`, and leaned on by nothing here: what whole-program
ownership inference reaches, which only bounds a route already under the oracle, and how published
systems represent a nullary constructor of a fielded type, which the removal row owes and this
verdict does not.

## 3. The delta

Requirement 1's observable needs nothing from this row: `M2`'s `P1` meets it at 678 MB. What
remains is an optimisation on top, and its three owed items read:

| owed | measured |
|---|---|
| the pairing rate | 58.4% of bytes on self-compile, 8.7% on the requirement's largest path, 20.6% over its scope. Never read again: 49.4%, 7.2%, 17.0% |
| the space property | over a bump arena a held token costs nothing, because the cell has no other way back. Peak under reuse is today's less the paired bytes, and it cannot rise. FD-145 §3's held-memory defect needs an allocator that would have taken the block |
| the uniqueness route | none in the tree. A `1` binder is unsound for it (L2, L3, L5), and a linear type reaches 0 B on the subjects |

Six routes are priced. The first five would supply the licence, and each costs more than the cap
pays. The last needs none:

| route | what it costs | what it reaches |
|---|---|---|
| a new uniqueness judgment in the kernel, annotated across the compiler | a language change, and a second copy of each list helper also called on a shared value | at most the oracle, on programs that already fit |
| whole-program ownership inference at the typed SSA | a new analysis with no pinned precedent here | unpriced, at most the oracle |
| a run-time count in the tag word's free half, which grows no cell | a dup and a drop at every pointer copy, inserted while types remain (`docs/arcs/parts/memory-discipline-M2.md:145-147`). That is the option at `records/author-calls.md:749`, so it is the author's | at most the oracle, with no free behind it |
| a programmer's annotation, FBIP's `fip` | it checks the definition, which is what a `1` binder already does (L2, L3, L5), and FP² leaves the call to uniqueness typing or a run-time test (`records/findings.md:3530`). So it is a surface on the first route or the third, and adds no licence of its own | the route it rests on |
| a linear record rewrite, L14's form, on `E242` | no kernel change. Both holes closed, each helper's second copy, and a fresh cell per level of a read | 0 B today. On a rewrite, the oracle over the types rewritten: after the removed cells `append` leads at 18.6 MB and `sp-app2` at 8.9 MB, both over the prelude's `List` |
| a reuse inside a seal's region | none available. `M9`'s seal proves nothing leaves, one name holding a cell is a separate promise, and `M8`'s handle is unrestricted (`docs/arcs/memory-discipline-arc.md:107`). What a seal owns in place is `M8`'s indexed write | no seal on any subject, and a value cell carries no region |
| `M2`'s scopes plus the removed cells above | a few source edits and two rows elsewhere | self-compile down 35% before any scope, with `back-program` at 33.8 MB |

Any route also breaks an assumption `M2` rests on. A reused cell older than a scope's mark
would hold a pointer into the scope's span. `M2`'s copy leaves a pointer outside its window as it
is (`docs/arcs/parts/memory-discipline-M2.md:184`), and its route table calls an older cell
absent "while cells are immutable" (`:108-109`). So reuse would owe a mark test per reuse or a
barrier, the same edge `M8`'s boxed write raises.

The widening of 2026-10-01 binds nothing. A same-size value cell has every word written at
`lib/lowering/x64/mach.chiral:524`, with no padding and no read by offset, as
`docs/arcs/parts/memory-discipline-M10.md:245` measured. The one route to a byte cell was
`buf-drop`, removed at `docs/arcs/parts/memory-discipline-M8.md:191`, so no reused cell reaches
the contract.

**Verdict:** `closed` on the measurement, with the retirement of `E83` the author's (§5 question 7). ⚑ **Withdrawn 2026-11-07, §8: the author's reclamation ruling CI21 (`.planning/DISPATCH-QUEUE.md:629`) names this row's free and reuse of linear values canonical, so the close does not stand. The measurement stands.**
Requirement 1 is `E82`'s, at 678 MB on its prototype. `M2`'s audit reproduced `P1` at 662,052 KiB
and returned BLOCKED on its fence (`docs/arcs/parts/memory-discipline-M2.md` §7,
`records/author-calls.md:750`), so `E82` is unminted and unbuilt, and each option at that call still
ends in a scope. This verdict survives `E82` waiting, and it survives `E82` refused: a perfect licence
leaves 12.6 GB of the default scope against 8.35 GB of `MemTotal`, so requirement 1 would have no
route, and reuse would still not be one. The cells this row aimed at are taken by a removed cell
where the type allows one, and the rest sit at programs with no measured need. This row's premise,
a linear drop licensed by the kernel's types (`docs/benchmarks/OPT-CANDIDATES-2026-09.md:426`), does
not hold over plain data, and over a linear type it holds short of two holes.

## 4. The shapes

Closed by §3. The routes it prices are the candidates, and none earns a shape.

## 5. The call

Closed by §3.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | The zero-contract widening | RESOLVED | Binds nothing, §3. Phase 56 keeps its rewind mutant as the proxy it is. `docs/arcs/parts/memory-discipline-M10.md:252` loses `E83` as a party |
| 2 | `alo-drop` and `adrop` | DEFERRED(`E82`) | With `buf-drop` gone and this row closed nothing calls them, and `docs/arcs/parts/memory-discipline-M2.md:241` defers them here. `E82`'s build already edits `lib/memory/alloc.chiral`, so its SPEC takes the cut. ⚑ *2026-11-07, §8: `E82`'s SPEC defers both back here (`docs/elements/specs/E82-alloc-region-named-scope-reset-SPEC.md:42`, `:538`), and under CI21 `adrop` is the hook the static free uses, so neither is cut* |
| 3 | The tail loop with a cell of state, `M2`'s question 11 | DEFERRED(`emitted-speed/X1`) | `docs/arcs/parts/memory-discipline-M2.md:242`. Reuse would not reach it: `rmw` pairs 0, and that cell is built in a callee. The transparent product removes it |
| 4 | `Q4` and `St` | DEFERRED(`emitted-speed/X1`) | Removal reaches 0 B, and reuse 23.5% at best with 80,000 `Q4` cells untouched |
| 5 | What reopens this | RESOLVED | A `revisit` on any of: a ruling of (b) at `records/author-calls.md:749`, under which reuse is the count's partner as FD-145 §3 has it; a uniqueness judgment arriving from another arc; a program with no scope whose peak is measured over this box and whose bytes are value cells. Every subject here is a batch run, and the long-lived process `records/author-calls.md:749` names is unmeasured. `M2`'s audit kept `P1`, and its BLOCKED at `records/author-calls.md:750` is no trigger, by §3's 12.6 GB. ⚑ *2026-11-07, §8: CI21 refuses the count, so the (b) trigger cannot fire; the row reopened on CI21 instead* |
| 6 | Prior art still owed | Research, returned | §2's two questions, neither needed for this verdict. L2's reading is pinned. A pin contradicting it is a `revisit` |
| 7 | Whether `E83` retires now, and in what state | NEEDS-AUTHOR | `superseded` means the work was reshaped into a different element named in the Title cell (`docs/elements/ledger.md:30-34`), and no element takes up reuse. Writing it is the author's (`docs/decisions/decision-design-before-mint.md:175`). `records/author-calls.md:749` is `unreviewed`. The exact question is in §7. ⚑ *Dissolved 2026-11-07, §8: CI21 keeps reuse canonical, so `E83` stays at `design` with work to do and nothing retires* |

**What this design assumes on the open call at `records/author-calls.md:749`.** Its measurement
stands under either option. Its close assumes option (a), the revisit's recommendation and no ruling
yet, and a ruling of (b) reopens it by question 5. It adds to that call's evidence: a count needs no
cell growth, and at this pairing rule its reach is capped at 49.4% on self-compile and 7.2% on
`prose-lint`'s largest path. A count with a free behind it is outside that cap.

## 6. The mint packet

- **Elements:** none minted. `E83` closes. ⚑ *Withdrawn 2026-11-07, §8: `E83` stays open, and the catalog and ledger rows below are not written.*
- **Band:** none drawn.
- **Catalog row, on the author's answer to §5 question 7, replacing the title and rationale at `docs/elements/catalog.md:333`:**
  `| E83 | **`alloc-reuse`: closed by its design, 2026-10-31.** Reuse over the bump arena caps at 49.4% of bytes allocated on self-compile and 7.2% on `prog/prose-lint.prog`'s largest path, under a licence with perfect foresight at one token per branch. A `1` binder is not a uniqueness proof over plain data, and a linear type reaches 0 B on both. Requirement 1 is `E82`'s. `docs/arcs/parts/memory-discipline-M3.md` holds the measurement and what reopens it | value cells have no reuse, and no row needs one | Perceus/Koka FBIP (`PAPER`), FD-145 §3 | SH |`
- **Ledger row, on the same answer, replacing `docs/elements/ledger.md:174`. It names no successor, which the state's definition asks for:**
  `| E83 | alloc-reuse | superseded | `alloc-reuse`, closed by its design: requirement 1 is `E82`'s (`docs/arcs/parts/memory-discipline-M3.md`) | | SH |`
- **Roster:** the row's `state` moves `designed` to `closed`. `docs/arcs/memory-discipline-arc.md:114`
  drops `M3` from requirement 1, and `:73` reads `M2` and `M4`. Those are edits to the arc, which
  this run does not write.
- **Size:** none in `lib/` or `prog/`.
- **Owed rows, carried out since the arc is outside this run's write surface:**
  - one static cell per nullary constructor of a fielded type: 71.7 MB of `prose-lint`'s largest
    path and 25.7% of its scope, about 40 lines in the scratch form. `is-enum` at
    `lib/lowering/tal/erase.chiral:75` decides this, so it sits on `emitted-speed`'s side of the
    line at `docs/arcs/emitted-speed-arc.md:88-98`, and `:118` names the shape with no row.
    `M2`'s window already leaves a literal in place (`docs/arcs/parts/memory-discipline-M2.md:184`).
    No row owns it. `emitted-speed/X1` (`:326`) is scoped to a one-constructor type, and `X2` and
    `X3` to a product, while this cell belongs to a sum. `lowering-and-emit/LE29`
    (`docs/arcs/lowering-and-emit-arc.md:305`) is scoped to a def with no parameters.
  - the three copy edits, `direct`: 97.1 MB of self-compile, about 20 lines, and a compiler
    promotion. No open row owns them. Their home is [[arcs/lowering-and-emit-arc]] requirement 7's
    limb "no accumulator is copied per element" (`docs/arcs/lowering-and-emit-arc.md:3`), group
    G7, beside `LE28` (`:304`), built and `direct`, which is the same edit on one accumulator. The
    two `cenv` edits are a copy on a miss and sit in G7 under no named limb. Their ELF differs in
    50 bytes on the plain source, so the BUILD RULE converges at `C2 == C3`.
- **Related:** [[arcs/memory-discipline-arc]], [[arcs/emitted-speed-arc]],
  `docs/arcs/parts/memory-discipline-M2.md`, `docs/arcs/parts/memory-discipline-M8.md`,
  `docs/arcs/parts/memory-discipline-M10.md`, `records/memory-discipline.md` MD-06.

**Drift this design read and did not edit.**

| at | reads | measured |
|---|---|---|
| `docs/arcs/memory-discipline-arc.md:102` | `(1 name` binders at 1, 1, 6 and 0 against `def` lines | comments and off-path files. 0 on a `def` or `declare` in either subject's blob |
| `docs/benchmarks/OPT-CANDIDATES-2026-09.md:426` | "A `1`-quantity binder is a static single-owner proof", with `peel-pi` at `compile-front.chiral:82`, `:85` | L2, L3 and L5 refute it over plain data. `peel-pi` stands at `:121-123`. F7 to F11 lean on the sentence |
| `docs/elements/catalog.md:333` | "a linear cell's refcount is provably 1", "Kills the persistent tree-map insert churn" | at most true of a linear type, with the hole at `docs/arcs/parts/memory-discipline-M8.md:343`, and MD-06 struck the churn |
| `docs/benchmarks/TRAIT-OPTS.md`, its linearity row | named as F7's source at `docs/benchmarks/OPT-CANDIDATES-2026-09.md:434` | not read here; it owes the same check |
| `docs/benchmarks/text-matcher-allocation.md` | "three heap cells" as 77% of the floor | its header calls its absolutes stale. On the largest path byte cells are now 78%, unattributed here |
| `docs/arcs/emitted-speed-arc.md:88-98`, `docs/goals/emitted-speed.md:156` | `M3` as a live neighbour | it closes, and the interaction clause falls |
| `docs/arcs/parts/checker-core-CK31.md:264-269` | an ω field cannot hold a linear value at any instantiation, so per-name registration suffices | true of a field. L11 passes one through a binder, and `records/lenses/problems.md` holds no row |

## 7. What the DESIGN audit ran, and what it adds

Scratch copy at compiler `6bdc4d38…`, with `CHIRALITY_NO_CACHE=1`, on the design's probe source
rebuilt fresh.

| claim | re-run | result |
|---|---|---|
| L1 to L3, L5, L7 to L10 | each probe under `chirality check` | every answer in §2 holds |
| self-compile's tally and split | the probed compiler on the plain blob | 399,770,904, 197,412,472, 110,388,080, 134,008,344, 155,374,464, to the byte. Output `cmp`s to `6bdc4d38…` |
| `prose-lint`'s largest path | the same | 655,496,360, 47,103,640, rows `cmp` equal |
| the default scope | one process per path, 882 paths | 15,200,422,400 B on today's docs, oracle 17.0%, nullary cells 25.7% |
| nullary cells | summed from the tally | 38,722,896 and 71,714,520. Holds |
| the three copy edits | fresh tree, the design's patch | stage 2 `cmp`s equal to stage 3. 440,412 to 345,500 KiB, exact. On the plain source the edited compiler's output differs from `6bdc4d38…` in 50 bytes, and that output rebuilds `6bdc4d38…` |
| `M2`'s forward plus the three edits | `M2`'s audit tree | 222,596 to 199,940 KiB. Stages equal |
| 22 linear constructors | parsed from each blob's `(data` forms | 22 in each. Holds |
| the widening | `docs/arcs/parts/memory-discipline-M10.md:245`, `docs/arcs/parts/memory-discipline-M8.md:191`, a grep for `adrop` and `alo-drop` | no caller in `lib/` or `prog/`. A same-size value cell has every word written. It binds nothing |

This run left the `sA` and `rmw` rows, the static cell's run and the single-edit rows at the design's
figures.

**The FLAG, which earns a row at `records/author-calls.md`.** *Does `E83` retire now while
`records/author-calls.md:749` is `unreviewed`? No element takes up its work, so `superseded` would
name no successor. (a) rule `:749` first, holding `M3` at `designed`; (b) retire as `superseded` with
no successor, a ruling of (b) at `:749` reopening by `revisit`; (c) close the roster row, leaving
`E83` at `design`. The audit recommends (a).*

**Carried out, since this run's write surface is this file.** L11 owes a row in
`records/lenses/problems.md`, on a linear handle closed twice through a type variable, with
`checker-core/CK20` as its nearest neighbour.

## 8. CI21 against this design's close

**The trigger.** Queue row CI21 (`.planning/DISPATCH-QUEUE.md:629`), the author's reclamation ruling
of 2026-10-03: canonical reclamation is fully static, *"with no runtime collector and no reference
counts: linear values freed or reused in place at their last use (`memory-discipline/M3`)"*.
CI17, settled the same day (`:621`), counts the same reuse in the heap grade: *"in-place reuse of a
dying linear cell carries its cost across"*. Both predate this design and the call at
`records/author-calls.md:749`, each of 2026-10-31, and neither cites them. FD-90 is the one row in
the tree that read CI21 (`records/findings.md:3523`, `:3534`).

**Against `records/author-calls.md:749`.** Option (a), *"bulk reclamation is the discipline"*, is
contradicted: CI21 names a free and a reuse per linear value at its last use. Option (b), *"a
per-object free, reference counting or a collector"*, is refused by name twice: *"no runtime collector
and no reference counts"*, and *"Reference counting is not in the canonical form"*. So CI21 answers
the call with an option the call does not list: a per-object free decided at compile time for a value
of a linear type, and bulk reclamation by region for everything else. Marking the row is the author's.

**§3, leg by leg.**

| §3 says | under CI21 |
|---|---|
| the pairing rate and the oracle, 49.4%, 7.2%, 17.0% | stand. CI21 moves no figure |
| requirement 1's observable needs nothing from this row | stands. CI21 makes this row the canonical form for linear values, and CI17's grade reads every rebuild of a linear value as a fresh allocation until it exists |
| the uniqueness route: none in the tree | stands as a measurement, and stops being a reason to close. Route 3, the count, is refused by CI21. Routes 1 and 5, a kernel uniqueness judgment and the linear record rewrite on `E242`, are the static forms. FD-90 §6(b) names FP²'s uniqueness-typed variant (`RRFIP:294`) and LFPL's diamond (`RRLFPL:142`) as the static form CI21 asks for. §3 priced both against the oracle's cap; under the ruling the form is set, and the re-run chooses a static route and prices it |
| a held token costs nothing over a bump arena, since the cell has no other way back | CI21's *"freed"* gives it one: a free list. A drop with no partner returns its cell to a list of its size, so the row owes the free as well as the reuse. A list kept per region means no freed cell crosses an `M2` mark, the edge at `:199-203` |
| the widening binds nothing | stands for a reused cell. A cell on the free list keeps its bytes until reused, so CI21's clause on freed secret data owes zeroing on free for a secret label (`GS2`), charged to steps by queue `NG5` |

FD-90 §6(b) also reads *"Both need exactly what quantity 1 gives, no contraction on the freed
value"*. L2, L3 and L5 measure that a `1` binder in this kernel constrains the callee and promises
nothing about the caller. The licence CI21 can use is a value of a linear type (L9, L13) with the two
holes closed, L11 (no problems row yet) and L12 (`PRB-101`, which CI17 already names a prerequisite),
or a new uniqueness judgment. FD-90's sentence is the run's reading, and this is the measurement
beside it.

**Verdict on the close: it does not stand.** The roster row is widened and reopened to `open`
(`docs/arcs/memory-discipline-arc.md:102`, MD-13). Question 7 dissolves: `E83` keeps `design`
with work to do, nothing retires, and §6's catalog and ledger rows are not written. The catalog's
*"a linear cell's refcount is provably 1"* (`docs/elements/catalog.md:333`) stays drift, as §6's
table reads it. Question 2's cut is withdrawn, since `adrop` is the free's hook.

**What the re-run owes**, `element-design` from this section with §2 kept:

1. The licence: route 1, route 5, or both, each priced, with L11 and L12 closed or rostered.
2. The free: its list, its size classes, and its region, with `adrop` as its seam.
3. Zeroing on free for a secret label.
4. The free's reach, measured. §2's instrument counts paired tokens only, so a drop with no
   partner is unmeasured. The oracle stays the cap on reuse alone.

## 9. The re-run under CI21: the static free and reuse

`element-design` from §8, 2026-11-07. §1 to §8 stand as the record and their measurements are
kept. This section is the design: what the tree holds for a free, the delta, the shapes, the call,
the position sweep and the packet.

### 9.1 The obligation

A value of a linear type is freed or reused in place at its last use, decided at compile time, with
no count and no collector (CI21, `.planning/DISPATCH-QUEUE.md:629`; the roster row at
`docs/arcs/memory-discipline-arc.md:102`, widened by MD-13). It serves requirement 1
(`docs/arcs/memory-discipline-arc.md:73`, its 2026-11-07 correction) and CI17's heap grade, which
reads a dying linear cell's reuse as carrying its cost across (`.planning/DISPATCH-QUEUE.md:621`).
§8's four owed items are the licence, the free, the zero and the reach.

### 9.2 What the tree holds

Measured 2026-11-07 at `598eb52a` (bin, lib and prog unchanged by `ed9d4e20`), on a `git archive`
copy under the session scratchpad, compiler `bin/chirality-bin` sha256 `17a6769d…`, one compile at a
time under a resident-size watchdog.

- **Banks.** [[banks/attack-position]] Shard 5, swept by `ed9d4e20` (`records/findings.md:5397`,
  FD-167); its table is §9.6's. [[banks/memory]] Shard 9 (`docs/banks/memory.md:211`): zeroed on
  drop is a promise the machine can break, and memory custody is unbuilt. No shard of either bank
  holds a free list.

| what exists | where, at `HEAD` | reads for the free |
|---|---|---|
| the drop hook | `adrop (-> Mach I64 (List Asm))` at `lib/memory/alloc.chiral:24`, accessor `:34`; `alloc-growing` answers nil at `lib/memory/alloc-growing.chiral:24` | one register and no size, so a size class cannot reach it |
| the cell | `x-galo` at `lib/lowering/x64/mach.chiral:515`: size `8 * (1 + fields)` fixed at compile time (`:517`), tag and every field written at `:524` through `x-alo-fields` (`:465-475`) | a size class is a field count; a reused cell has no byte the constructor leaves unwritten |
| the writable globals | `heapptr` and `heapend`, read and stored at `mach.chiral:518-526` | where per-class list heads and a current mark would sit |
| the destructive read | a boxed `ti-tcase` (`lib/lowering/tal/ir.chiral:47`), fields loaded at branch entry by `emit-binds` (`lib/lowering/mach/emit-core.chiral:197`) | the one place a value cell is taken apart, so the free's site |
| the data type of a case | `dname-of` and `boxed-of` (`lib/lowering/tal/erase.chiral:65`, `:80`) recover it from the first branch | the lowering can name the type it cases on |
| linearity at the lowering | absent. `DCtor` and `DData` hold names and `TalTy` fields (`lib/lowering/tal/ssa.chiral:51-52`); `peel-pi` drops `q` (`lib/lowering/compile-front.chiral:122-124`); the type's linearity is the kernel's `is-linear` (`lib/typing/kernel.chiral:335`) | the front owes a linear flag on `DData` |
| literal cells | a data section after the code (`emit-core.chiral:146`, `ti-lit` at `:166`), byte and string literals | no constructor of a linear type is a literal today |
| in-place stores | `ti-bput` and `E259`'s `ti-sput` (`ir.chiral:32`) into byte cells, indices bounded by refinement | the only route by which a write lands past a cell |
| the scope's hooks | `E82`, specced and audited: `renter` and `rexit`, a cursor read and a span zero that moves the cursor down (`docs/elements/specs/E82-alloc-region-named-scope-reset-SPEC.md:130-131`); the copy's window leaves a pointer outside `[m, t)` as it is (`docs/arcs/parts/memory-discipline-M2.md:184`); a merge across the mark is mutant MC, and no pass merges at `HEAD` (SPEC `:520`) | a cell older than a scope's mark, reused inside it, is left in place by the window |
| a secrecy label at the lowering | none. `git grep -i 'secre'` over `lib/typing/*.chiral` at `HEAD` finds nothing; `Secret` type-checks and does not lower (`docs/definitions/status-ledger.md:246`) | a zero keyed to a label has no label to read |

**The licence, re-probed.** Each probe is a scratch file run by `bin/chirality run` on the archive.
`Sp` is `(data Sp () (sp (1 st I64)))`, linear by its field, and `eat` cases its argument once.

| # | probe | at `HEAD` | under a free at the case | owner |
|---|---|---|---|---|
| q1 | §2's L11: `(twice Sp eat (sp 21))`, `twice` taking `(0 A (type 0))` | OK, exit 42 | one cell freed twice | `checker-core/CK35`, unminted, waiting on `records/author-calls.md:756` (`unreviewed`) |
| q2e | §2's L12 through `=>`: `mk` returns `(lam (n) (eat s))`, `twice2` calls it twice | OK, exit 42 | one cell freed twice | `checker-core/CK20`, `E260`, SPEC audited, build waiting on the seal-mark revisits (`records/author-calls.md:757`) |
| q2f | the curried form, `(lam (s n) (eat s))`, partially applied and called twice | OK, exit 42 | one cell freed twice | `E260` |
| q2, q2b, q2d | the same through `->` arrows | refused, `field binder usage mismatch` or `linear binder usage mismatch` | none | |
| q3 | `(case o ((nout) 0) (_ 7))` on `(data Out () (out (1 i In)) (nout))` | OK, exit 7 | `o`'s cell freed, `In`'s never | `PRB-130` (`records/lenses/problems.md:1820`), `checker-core/CK32` |
| q4 | a named arm leaving the linear field unused | refused, `field binder usage mismatch` | none | |

So the licence is a value of a linear type (L8, L9, L13 of §2), with three routes open by which one
cell reaches two eliminations: q1, q2e and q2f. Each is a double use today and a double free under
any free.

**The free's reach on the named subjects.** A census over each import closure, read from
`git show HEAD:` (63 modules for `prog/compiler.prog`, 64 for `prog/prose-lint.prog`): 30
constructors of data types with a quantity-1 field, **0 sites** outside a `data` form that build or
match one, and 0 calls of an extern returning one. The same census on
`tools/test/samples/punch/reject_wildcard_arm_drops_linear.prog` finds its `socketpair` call and its
`sp-err` arm, so it reads. The port records are built only in hand TAL inside programs the compiler
emits (`lib/lowering/tal/sys.chiral:929`, `:1129`), never in the compiler's own run. **Under the
licence the tree has, the free and the reuse reach 0 B on both subjects, as §2 found for reuse
alone.** Under a perfect licence, the free reaches at most the value cells, since byte cells are
never of a linear type: by §2's table, 316,162,448 B of 399,770,904 on self-compile (79.1%) and
142,994,552 B of 655,496,360 on `prose-lint`'s largest path (21.8%), and at least the reuse oracle
(49.4%, 7.2%). The figure between needs §2's instrument counting unpaired drops, a compiler build
this run did not make.

**Prior art.** FD-90 §1 (`records/findings.md:3524`): Hofmann and Jost's machine is a free list,
reduced by each constructor, a destructive match returning the matched cell to it (`RRHJ03:80`,
`:84`), soundness resting on no other access to the matched cell (`RRHJ03:75`), the bound a
high-water mark. FD-90 §6(b) (`:3534`): the destructive match is LFPL's diamond and the static form
CI21 asks for; Perceus's run-time test is the excluded one. FD-167 (`:5397`): Rust's
`Vec::from_iter` freed twice when a release panicked partway, so a free must be total. FD-145 §3
(`:4708`): Koka's peak comes from the free. Unpinned and not leaned on: allocators keeping free-list
metadata out of band and glibc's safe-linking (FD-167, NOT SETTLED), and any published free list
kept per region. `grep -i` of `records/findings.md` for `free list`, `segregat` and `size class`
finds only FD-90's.

### 9.3 The delta

1. **A linear flag on `DData`,** set at the front from the kernel's registration, so the lowering
   knows which cases are destructive. Every linear type has a quantity-1 field, so none is an enum
   and every one is boxed.
2. **A free at each branch of a boxed `ti-tcase` over a linear type,** after `emit-binds`. A
   nullary arm's 8-byte cell is neither freed nor reused: the owed static nullary cell (§6) would
   make it a literal. ⚑ *FIX, §10:* the class is the constructor's declared field count in `DCtor`,
   never the bind list's length. A default arm (`dflt`, `lib/lowering/tal/ir.chiral:47-49`) has no
   static tag, and q7 (§10) puts a nullary and a one-field constructor of one linear type under one
   `_`, so a default arm frees and reuses only when every constructor it covers has one field count
   above zero; otherwise its cell is zeroed by tag at run time or left to its region, the SPEC's
   choice, and a named limit beside row 8. A case with no named branch gives `boxed-of` no type
   (`lib/lowering/tal/erase.chiral:80`) and frees nothing.
3. **Reuse in the branch:** a constructor of the same field count built in that branch writes over
   the dying cell, §2's pairing rule restricted to the linear scrutinee. ⚑ *Re-run on PRB-186, §13:* the reuse checks the bound and the dying cell's allocation mark first; a value of the same type keeps the mark, another type in `lu` writes its own, and a type outside `lu` clears the slot and, on a refused reuse, bumps without popping. ⚑ *FIX, §10:* on every
   path through a branch the cell is spent once, by one reuse or by the free at entry, never both:
   a free at entry followed by a reuse lets a linear constructor between them pop the cell, and the
   reuse then writes a second value over the first. A branch whose same-count constructor sits on
   only some of its paths frees at entry and reuses nothing.
4. **A list per field count,** intrusive, its head a writable global beside `heapptr`, popped by
   allocation at the constructor sites of linear types and by nothing else. ⚑ *Re-run 2026-11-08, §11:* no link sits in any cell. Each link lives in a side store outside every region, one word per 16-byte granule of the arena, indexed by the cell's offset from `heapbase` shifted right 4. The free and the reuse each open with a bound, `heapbase <= cell < heapptr`, and a cell outside it is left alone with nothing written. ⚑ *Re-run on PRB-186, §13:* the slot of a live cell of a type in `lu` holds its allocation mark, `(c << 16) | (t << 7) | (k << 1) | 1`, written at every such allocation and consumed at the free. The free and the reuse admit a base only on its own mark, the pop only a slot holding a link or 0, and a base outside the bound is refused as well; each refusal exits 3 through `lin-refuse` before any store.
5. **The region rule.** A free or reuse of a cell below the current mark leaves the cell alone. ⚑ *§13:* every `scope zero` of a site whose image has a nonempty `lu` also clears the side store's slots over its span, so no mark outlives its cell. The
   current mark is a global `E82`'s `renter` sets and `rexit` restores, and both save and restore
   the heads, so a list never holds a cell across a mark. `E82`'s copy allocates by bump alone.
   ⚑ *FIX, §10:* `renter` saves the heads **and empties them**. Saved and not emptied, a pop inside
   the scope hands out an older cell, and the restore at exit puts that cell back on the outer
   list while it is live or after its link was overwritten. `E82`'s mark is a word the site binds
   (`docs/elements/specs/E82-alloc-region-named-scope-reset-SPEC.md:121`, `:298-300`), and its
   `rexit` knows only the inner span, so the outer mark and the heads are words the scope site
   binds beside it in the frame, never a heap cell (one taken after the mark is zeroed before it is
   read; one taken before it grows the outer region per entry). They are restored at the site's
   first zero, after which the inner lists point at or above the cursor. A copy scope runs
   `nb-scope-zero` twice (`:299-300`), so the restore is idempotent and no run-time stack holds it.
   The generated `"scope copy K"` defs (`:302-309`) read their source three times and write a
   forward into it, so a case or constructor inside one is neither a free nor a pop. A program
   with no linear type binds no saved word.
6. **A zero at the free** of every word but the link, with no label to key on. ⚑ *Re-run 2026-11-08, §11:* every word, the tag included, since no word holds a link. ⚑ *Re-run on PRB-186, §13:* the zero follows the bound and the allocation mark, so a forged base is refused before a word is zeroed, and it still precedes the region compare. ⚑ *FIX, §10:* the
   zero precedes the mark compare, so a consumed cell below the mark is zeroed and then left to
   its region, and a reuse the compare refuses zeroes the dying cell before the constructor
   allocates. Without it a secret-bearing linear cell made before a scope and consumed inside it
   keeps its bytes until the outer reset, or for the program's life when the outer heap is
   unscoped.
7. **`adrop` takes the size class,** both instances answer it, and the listing machine prints it.
8. **The licence's three routes closed:** `E260` built, `CK35`'s element built, `PRB-130` closed. The
   overrun route into a freed cell closed by `E279` (§9.6 row 4). ⚑ *FIX, §10:* `PRB-130`'s fix is
   `E269` (`docs/elements/ledger.md:522`), and `E279` lands with `E278` after `E277`
   (`docs/elements/ledger.md:532`); `E278` also refuses k1, the route by which a non-linear cell is
   typed at a linear type and reaches the free (§9.6 rows 3 and 7).
9. **A native gate** with a mutant per rule.

Reach on the named subjects is 0 B, so requirement 1 still rests on `E82` and `M4`. This row builds
the canonical form for the programs that hold linear values, the ports' callers first.

**Verdict:** a real delta.

### 9.4 The shapes

The site is settled by the tree. A linear value leaves its binder by a case, a call, a return, a
constructor field or an extern, and only the case takes its cell apart (§9.2, the destructive read).
Hofmann and Jost free at that match (`RRHJ03:84`). A liveness pass at the SSA would find the same
point and needs the quantity `peel-pi` drops. What differs is how the list meets a region, where its
metadata lives, who pops it, and the licence.

| shape | the list and the region | cost | forbids |
|---|---|---|---|
| **A** | intrusive lists per field count; a cell below the current mark is left to its region; heads and the mark saved at `renter` and restored at `rexit`; pops at linear constructor sites only; every freed word zeroed | per free: a load and compare of the mark, `n` stores, a load and two stores. Per scope: the heads saved and restored. Programs with no linear case emit the same bytes | reuse of an older cell inside a scope; a free of a nullary cell; any pop by a non-linear site |
| **B** | A, with a cell below the mark pushed onto the saved list of the region it belongs to | a walk of the saved marks per such free, and a store into a saved head | as A, and reaches the cells A leaves: a linear value made before a scope and consumed inside it |
| **C** | the region known statically per value, `M12`'s region polymorphism; no run-time compare | a region in the type of every allocating def, `M2`'s refused Shape C (`docs/arcs/parts/memory-discipline-M2.md:196-204`); `M12` waits on `E82` built and is undesigned | nothing A allows; it removes A's compare |
| **D** | a side table of free addresses per region | the table's storage, which grows by allocating inside the region it serves, so its own growth meets the reset | metadata in a freed cell ⚑ *§11.2: F keeps the links out of every cell in a reservation outside every region, with a bound on the free, and G checks an in-cell link on pop; both are priced there* |
| **E** | A, with every constructor site popping its class | a load and branch at each of 10,684 static sites in the compiler (§2), on every program; 0 B returned on the named subjects | nothing A allows |

| licence | cost | reaches |
|---|---|---|
| **L-a** a linear type, after `E260`, `CK35` and `PRB-130` | no kernel change of this row's | 0 B on both subjects; the ports' callers and every linear record |
| **L-b** L-a plus a uniqueness judgment, §3's route 1 | a language change, and a second copy of each helper called on a shared value | at most the value cells above |

### 9.5 The call

**Shape A under L-a.** ⚑ *Re-run 2026-11-08, §11: Shape F under L-a, which is A with its links moved out of every cell.*

| # | question | disposition | reason |
|---|---|---|---|
| 1 | the site | RESOLVED: the destructive case | the tree settles it, §9.4; `RRHJ03:84` |
| 2 | the licence | RESOLVED: L-a | CI21 names *"linear values"* (`.planning/DISPATCH-QUEUE.md:629`). L-b is a language change CI21 does not ask for; its row is owed below |
| 3 | the run-time compare against the mark | RESOLVED: A's compare | the free is decided at compile time and the compare picks a list. `E82`'s audited copy decides its window by the same address test at run time (SPEC `:516`, mutant MW). C waits on an undesigned row and carries a cost `M2` refused. CI21's *"fully static"* is the author's words; the veto is the author's. ⚑ *Audit, §10: the precedent holds. `nb-scope-win` answers `lo <= p < hi` at run time (SPEC `:335-336`), inside the copy-out CI21's own reading names; the arena is one reservation grown in place by `mprotect` (`lib/lowering/tal/sys.chiral:166-176`), so address order is allocation order and the compare reads a region, not a liveness* |
| 4 | older cells inside a scope | RESOLVED: left to their region (A) | B's walk buys a reach nothing measures; on both subjects it is 0 B. A `revisit` on a measured program whose linear cells cross scopes |
| 5 | the zero | RESOLVED: every freed word but the link ⚑ *(§11: every freed word, since no word holds a link)* | no secrecy label reaches the lowering (§9.2). `E82`'s reset zeroes label-blind (SPEC `:24-26`). A zero of every freed cell covers *"freed secret data zeroed"* and is complete without a label. A label-keyed narrowing waits on a label at the lowering, `enforcement/N30`'s grade and queue `NG5`. ⚑ *Audit, §10: the precedent holds, and the claim was complete only once the zero precedes the mark compare (§9.3 item 6, FIX); a default arm of mixed class and `PRB-130`'s inner cell stay named limits* |
| 6 | where the metadata lives | RESOLVED: in the freed cell (A over D) | §9.6 row 4: the class is held by bounds in either shape, and D's storage grows inside the region it serves. ⚑ *REOPENED 2026-11-08, `records/memory-discipline.md` MD-17, against FD-172 (`records/findings.md:5503`). This read bounds as holding class 4 in either shape. The bound rests on a kernel whose overrun class recurs (PRB-147 to PRB-149, an overrun into the neighbouring cell measured at exit 65) and on an extern it does not check (PRB-177, `nb-poll`'s count), and an unchecked link hands the next constructor of its class any address to write its tag and fields at, the one RWX segment's code and `heapptr` included (`lib/lowering/x64/elf.chiral:59-70`). The published allocators that keep a link in the cell check it on pop, and those that skip the check keep no link in any cell (FD-172 §7). A link kept out of every cell leaves an overrun its own reach and nothing more; a link checked on pop (a range test against the mark, `heapbase` and `heapptr`, alignment, an inverted shadow) leaves a controlled overrun a forged link to any live cell of the region. `element-design` re-runs this question between those two, with storage outside every region, which no §9.4 row holds and D's objection does not reach. The mark compare and the zero stand as resolved and stay the author's to veto* ⚑ **Re-run 2026-11-08, §11: RESOLVED, a side store outside every region (Shape F over A, G and F with a zero-verify).** No cell holds a link. One word per 16-byte granule of the arena, at `D + 8 * (cell >> 4)`, in its own reservation behind a guard page at each end, committed in lockstep with the arena; the free and the reuse open with `heapbase <= cell < heapptr`. An overrun keeps its own reach, since the pop writes every word of the cell it hands out, and the free path writes nowhere outside the arena's allocated span and the store. G leaves a controlled overrun a forged link to any live cell of the region (FD-172 §8). Precedent: hardened_malloc's out-of-line state reached from the address by arithmetic, behind guards (FD-178 §1); ASan's one-shift index (§2). The mark compare and the zero both stay, neither made redundant; the zero widens to every word. Open to the author's veto as questions 3 and 5 are ⚑ *Audit, §12: BLOCKED. The bound admits any base inside the arena, so a pointer to a linear value rewritten by an overrun reaches the region through the free; question 6 re-runs on the free's admission (PRB-186)* ⚑ **Re-run on PRB-186, §13: RESOLVED, the allocation mark (M2 over L, B and M1).** The free and the reuse admit a base only when its slot holds `(c << 16) | (t << 7) | (k << 1) | 1` for the branch's type and class, and the pop only a slot holding a link or 0; a refusal exits 3 before any store. The mark is written at every allocation of a cell of a type in `lu`, consumed at the free and cleared over a reset's span. Precedent: hardened_malloc's slot bitmap and its deterministic invalid-free detection (`FMHMREADME:373-374`, `:420`). Residual: a pointer rewritten to another live cell of the same type and field count |
| 7 | who pops | RESOLVED: linear constructor sites (A over E) | E costs every program and returns 0 B on the subjects |
| 8 | build order | RESOLVED: after `E260`, `CK35`'s element, `PRB-130`'s fix, `E279` and `E82` | §9.6 rows 1, 2, 4 and 14. `CK35` waits on `records/author-calls.md:756`. ⚑ *FIX, §10: `PRB-130`'s fix is `E269`, and `E279` lands with `E278` after `E277` (`docs/elements/ledger.md:522`, `:532`); `E82` waits on `N70` and `E259` (its SPEC step 0)* |
| 9 | the free's reach under a perfect licence | DEFERRED(the SPEC) | §2's instrument extended with an unpaired-drop count, a compiler build |
| 10 | CI22's sharing of identical immutable values | carried out | a merged linear cell freed once is freed for both holders. CI22's rows must exclude linear types (`.planning/DISPATCH-QUEUE.md:630`); no row names it yet. ⚑ *FIX, §10: `emitted-speed/X16` carries the exclusion since `b9c7740a` (`docs/arcs/emitted-speed-arc.md:578`). `lowering-and-emit/LE29` does not: its cell reads that a closed constant has no linear component (`docs/arcs/lowering-and-emit-arc.md:306`), and q5 (§10) checks and runs a `(def k Sp (sp 21))` read twice, sound today only because each reference rebuilds the cell* |

### 9.6 The position sweep: Shard 5 against Shape A

[[banks/attack-position]] Shard 5 (`ed9d4e20`), every class, each bank cell tested. ⚑ *Audit, §10: the fifth column quotes the cells as `ed9d4e20` wrote them; `b9c7740a` rewrote six of them to this table's answers (`docs/banks/attack-position.md:114-129`), so a quote here is the record and the bank is the live cell.*

| # | class, CWE | at `HEAD` | Shape A holds it by | the bank's cell, tested |
|---|---|---|---|---|
| 1 | a reference used after its release, 416, 825, 672 | nothing frees. q1, q2e and q2f each eliminate one linear cell twice | type, once `E260` and `CK35`'s element land; until then a free turns each into a read of a freed cell. Construction for the region half: the mark compare, the heads restored at `rexit`, the copy by bump. No pass merges or duplicates a cell (`E82` SPEC `:520`). ⚑ *FIX, §10:* `renter` empties the heads it saves, or a pop inside a scope hands out an older cell that the restore then lists again while it is live; a fourth route, q5, a top-level constant of a linear type read twice, holds only while a reference rebuilds its cell, which `lowering-and-emit/LE29` would end | *"the free consumes the linear value"*: false at `HEAD` by q1, q2e, q2f. *"a region's reset leaves no reference out of its seal"*: a value cell's reset is `E82`'s scope; the seal governs buffers. The cell needs the compare, which it does not name |
| 2 | a second release, interrupted partway, 415, 1341 | none | type for the second release, as row 1 (q1 pushes one cell twice and the list hands it out twice). Construction for the interruption: the free is straight-line, a compare, stores, no call and no trap, unlike `x-galo`'s trap and grow (`mach.chiral:522`). ⚑ *FIX, §10:* per path one spend, a reuse or the free, never both (§9.3 item 3); a trap ends the process (`x-trap`, `mach.chiral:461`; `nb-arena-fail`, `sys.chiral:120`) with nothing unwound, so a branch that traps after its free frees nothing again; the free is inserted at erase, below every SSA pass that could duplicate a case; a continuation resumed twice is `E26` and `concurrency/CC1`'s, a limit beside row 12 ⚑ *Re-run on PRB-186, §13: the free now holds one trap, a jump to `lin-refuse` (`exit_group` at 3) taken on the bound or the allocation mark ahead of every store, so a refused free writes nothing and an admitted one runs straight-line to its end. The mark is consumed at the free, so a second release of one cell exits 3 unless a pop of its type and class re-marks it between the two* | holds, with row 1's prerequisites |
| 3 | a release the allocator did not hand out, 763, 761, 590, 762 | none | construction: the free runs only at a boxed case of a linear type, whose cell came from `x-galo` (`emit-core.chiral:155`) or a port wrapper's `ti-cona` (`sys.chiral:929`, `:1129`); the scrutinee holds the cell's base; byte cells have no free here. A nullary cell is never freed, so a static nullary cell cannot reach it. ⚑ *FIX, §10:* nor reused; a default arm frees only at one nonzero class (§9.3 item 2); the hand-TAL constructors at `sys.chiral:929`, `:1129` build at their declared field counts, which the SPEC checks for all 22; the routes by which a cell the allocator did not hand out reaches the free are type confusion into a linear type (q10: the kernel accepts k1's cast, the lowering refuses it only for want of a carrier on the codomain; `E278`) and a constant built into the data section (q5, `LE29`). ⚑ *§11: the bound leaves a cell outside `[heapbase, heapptr)` alone with nothing written, so a data-section constant (q5, built once) touches no list, slot or word; a confused pointer inside the arena (k1) is still the confusion's own reach* ⚑ *Audit, §12: it is wider. A free at a confused or overrun-forged base inside the arena zeroes `k + 1` words there and lists it for the next pop, writes a confusion alone never makes, since a value cell is otherwise written only at allocation (PRB-186)* ⚑ **Re-run on PRB-186, §13: construction.** The free and the reuse admit a base only on the allocation mark its slot holds for that exact base, type and class. An interior address, a byte, nullary or left cell, a cell of another type or class, a data-section literal and an address outside the arena each exit 3 with nothing written. The mark is written at every allocation of a cell of a type in `lu`, the hand-TAL port records and `E82`'s rebuilt survivors included. Gates V5 to V9 | holds, with the nullary exclusion the cell does not name |
| 4 | allocator metadata overwritten through a write past a cell, 122 | no metadata | bounds: value cells are written only at allocation (`mach.chiral:524`); the only in-place stores are `ti-bput` and `ti-sput` into byte cells, bounded by refinements. `PRB-149` reaches an overrun (CWE 787, `docs/arcs/parts/checker-core-CK43.md:31-32`), which could rewrite a freed cell's link into an address the allocator hands out. Held once `E279` lands, with `E277` and `E278`. ⚑ *REOPENED 2026-11-08, MD-17: held by bounds alone, any overrun the kernel or an extern lets through (PRB-147 to PRB-149, PRB-177) becomes a write of chosen words at a chosen address, code included, through one pop; the fifth column's "a design choice the class does not need" fails with it. Question 6 re-runs (§9.5)* ⚑ **Re-run 2026-11-08, §11: construction.** No cell holds allocator state: every link sits in the side store, a separate reservation whose committed span abuts no other mapping, a guard page at each end. An overrun into a freed cell rewrites words the next pop overwrites whole, and an overrun into a live cell is its own reach and no more. The bound keeps every address the lists can hold inside `[heapbase, heapptr)`, so the store's index stays in its committed span whatever the licence does. Bounds (`E277` to `E279`) still own the overrun itself. Gate: an overwritten freed cell popped at its own base, with mutant the link kept in word 0 ⚑ *Audit, §12: "an overrun into a live cell is its own reach and no more" fails where the live cell holds a pointer to a linear value: the overrun rewrites it, the case frees the forged base, and the free and the next pop write anywhere in the region, G's exposure reached through the pointer in place of the link (PRB-186)* ⚑ **Re-run on PRB-186, §13: construction, with a named residual.** A rewritten linear pointer reaches the free, which admits only a base whose slot holds its own mark, so neither the free nor the next pop writes where an overrun chooses; the pop's test keeps a mark from being read as a link. Residual: a pointer rewritten to another live cell of the same type and field count frees that cell under its owner, whose own free then exits 3 unless a pop of that type and class came between ⚑ *Audit, §14: or the branch reuses it, and a same-type reuse keeps the mark, so the second of the two releases is the one that exits (§13.3, the residual)* | *"no metadata in a freed cell, the free list a side table"*: a design choice the class does not need. A side table sits beside some byte cell too, and its storage grows inside the region (Shape D). The holder is the bound. ⚑ *§11: the cell's first half holds for the side store in its own reservation, which sits beside no cell and grows with no allocation inside a region; the bank's live cell reads construction* |
| 5 | bytes left in a reused cell, the clear removed, 226, 244, 14 | `E82`'s reset zeroes its span (SPEC `:24-26`) | a zero of every freed word but the link at the free (⚑ *§11: every freed word; the side store holds addresses and no field byte*). The zero is emitted by the `Alloc` hook at emit, below `fold` and `dead` (`lib/lowering/upper/optimize.chiral:96`, `:142`, `:196`), which never see it. Gate: a mutant without the zero, read by a test-side raw read | *"a secret-labelled one cleared at its free"*: no label exists at the lowering, so A clears every one |
| 6 | a reused cell read before it is written, 908 | the zero contract above the cursor, `E255` | construction: a reuse or a pop writes the tag and every field (`mach.chiral:465-475`). A freed cell sits below the cursor, so `E255`'s contract is unmoved | holds |
| 7 | a reused cell read at another type, 843 | `E278`'s k1 types a `Str` as `I64` with no free | the licence, row 1. A cell is reused within its field count at any type | *"reuse at the freed handle's type"*: holds nothing. With a sound licence no reference reads the reused cell; with an unsound one a stale reference reading a value of its own type is row 1's defect. `RE1` is not needed. ⚑ *Audit, §10: reuse by a non-linear constructor of the same count is sound under L-a, since only the dying cell's uniqueness is spent and every word is written; the built value is never freed again. Type confusion into a linear type is `E278`'s (q10)* |
| 8 | memory held past its last use, 401 | nothing frees | type: a linear binder is consumed (`kernel.chiral:370`). Two limits: `PRB-130`'s default arm (q3) leaves the inner cell to its region, owner `CK32`; a cell below the mark, row 14, is left to its region, and in the unscoped heap for the program's life | holds for consumed values; the two limits are named |
| 9 | growth without a bound, fragmentation, 1325, 770 | peak is total allocation | construction: classes are the program's linear field counts, fixed at compile time; the lists take no memory beyond the freed cells; a pop replaces a bump, so peak under A never exceeds today's. ⚑ *§11: under F the lists take the side store, bounded by construction at half the arena's commit, resident only where a cell was freed; a program with no linear op maps none* ⚑ *§13: a store page is touched per 8 KiB of arena span in which a cell of a type in `lu` was allocated, inside the same commit* | *"the peak by `N30`'s grade, `M13`"*: `N30`'s first build releases nothing (`docs/arcs/parts/enforcement-N30.md:200-206`); the bound is theirs |
| 10 | a size that wraps before the allocation, 680, 190 | value cell sizes are constants (`mach.chiral:517`) | construction | *"sizes refined under the ceiling"*: that is the byte cells', `E84` |
| 11 | the allocator re-entered, 1265 | `arena-grow` calls mmap and mremap only | construction: free and pop are inline with no call. The one `signal` use sets `SIG_IGN` (`prog/scriba/scriba-main.prog:20`); the extern takes any `I64`, so a handler address is a limit the SPEC checks ⚑ *§13: `lin-refuse` is one `exit_group`, reached by a jump, with no callback* | holds, with the limit |
| 12 | a free list shared between threads, 366 | one cursor, one thread (`docs/arcs/parts/memory-discipline-M2.md:246`, question 15) | limit: heads are global; threads are `E26` and `concurrency/CC1` | holds as a limit |
| 13 | a count kept wrong, 911 | no counts | construction (CI21) | holds |
| 14 | a freed cell crossing a region mark, none pinned | no list | construction: the compare keeps an older cell off the inner list and out of reuse; `rexit` restores the heads, dropping the inner list whole; the copy allocates by bump. Mutants: the compare removed (an older cell reused inside a scope and left by the window, read back zeroed), the restore removed (a later allocation handed a cell in the zeroed span), the copy popping (a survivor zeroed). ⚑ *FIX, §10:* and `renter` empties the heads, the saved words live in the site's frame and restore at its first zero, the copy frees nothing; mutants: the heads saved and not emptied (an older cell popped inside the scope, then handed out again after the restore while live), the copy freeing (a survivor's source pushed onto a list the forward store then rewrites). ⚑ *§11: the side store needs no save: a slot is indexed by its cell's address, so a free inside a scope writes only slots of cells at or above the mark, the outer lists' slots stay untouched, and after the reset no head reaches an inner slot* ⚑ *§13: a slot also holds an allocation mark, so every `scope zero` of a site whose image has a nonempty `lu` clears the store's slots over the span it zeroes; the range `[lo >> 4, (hi + 15) >> 4)` holds only slots of bases in `[lo, hi)`. The copy's rebuilt survivors carry fresh marks* | *"the free list is per region and the reset drops it whole"*: holds with the compare and the copy by bump, which it does not name |

**For the register.** Two classes [[bug-classes]] lacks: a freed cell crossing a region mark (row
14), and allocator metadata rewritten through an overrun of an adjacent cell (row 4), which
`:458`'s buffer rows do not carry to a free list.

### 9.7 The mint packet

- **Elements:** `E83` keeps its number, one element. The free and the reuse share the site, the
  list and the region rule, so they constrain each other.
- **Band:** `E81-E85`, already held.
- **Catalog row, replacing `docs/elements/catalog.md:333`:**
  `| E83 | **`alloc-reuse`: a static free and reuse for values of a linear type.** At each branch of a case over a linear data type, after its fields are bound, the scrutinee's cell is spent once on every path: written over by a constructor of the same field count built in that branch, or returned to an intrusive list of its field count. Allocation at a linear constructor site pops its list before it bumps. Every consumed word but the link is zeroed before the mark compare; a cell below the current mark is then left to its region. `E82`'s scope saves the heads and the mark in its frame, empties the heads at entry and restores both at its first zero, and its copy neither frees nor pops. A nullary cell is never freed or reused, and a default arm frees only at one field count. No count, no collector (CI21). Reach on self-compile and `prog/prose-lint.prog` is 0 B, since neither holds a linear value | value cells of a linear type are reclaimed only in bulk | Hofmann and Jost 2003, LFPL (`PAPER`), FD-90 §1, §6(b), FD-167 | SH |`
- **Ledger row, replacing `docs/elements/ledger.md:174`:**
  `| E83 | alloc-reuse | design | `alloc-reuse`: a static free and reuse for values of a linear type. Check: a native gate with a linear list rebuilt N times holding the cursor flat by reuse, and consumed and rebuilt by free and pop holding it flat; a nullary arm's cell not freed or reused; a default arm over a nullary and a fielded constructor (q7) freeing neither; freed words reading zero but the link, and an older cell consumed inside a scope reading zero; inside a scope, an older cell consumed and not reused, a survivor reading back whole, an allocation after the reset never landing in the zeroed span, and nested scopes with frees at each depth; q1, q2e, q2f and q3 refused, as their owners' rows; q5 running with two cells; a program with no linear case emitting the same bytes, self-compile and `prose-lint` among them; mutants: the free omitted, the reuse omitted, the zero omitted, the zero after the compare, the mark compare removed, the head restore removed, the heads saved and not emptied, the copy popping, the copy freeing, a branch both freeing and reusing, a nullary cell freed, a default arm freed at a mixed class; BUILD RULE `C1 == C2` | `memory-discipline/M3` | SH |`
- **Size:** about 10 files and 490 lines (⚑ *§10: the frame words, the restore and the four added mutants*), by the step counts of `E82`'s SPEC for the same seams:
  `lib/lowering/tal/ssa.chiral` and the front, the flag and its five `ddata` sites, about 25;
  `lib/lowering/tal/erase.chiral` or the lowering, the free and reuse marking, about 60;
  `lib/lowering/tal/ir.chiral` and `lib/lowering/mach/emit-core.chiral`, two `TInstr` arms at the
  three exhaustive sites, about 15; `lib/memory/alloc.chiral` and both instances, about 25;
  `lib/lowering/x64/mach.chiral`, the free, the pop and the heads, about 80; `E82`'s site and two hooks, about
  40; the listing machine, about 6; the gate, judge and fixtures, about 220. ⚑ *Re-run 2026-11-08, §11.4:* the catalog row's *"returned to an intrusive list of its field count"* and *"Every consumed word but the link"* change with question 6, the ledger check gains the side store's four rows, and the size grows by about 120 lines; §11.4 carries the text. ⚑ *Re-run on PRB-186, §13:* about 180 lines more for the mark; §11.4's size row carries them.
- **Blocking condition:** `E260` built; `CK35`'s element built, after `records/author-calls.md:756`;
  `PRB-130` fixed (`CK32`, `E269`); `E277`, `E278` and `E279` built, one land; `E82` built.
- **Owed rows, carried out since the arc is outside this run's write surface:**
  - L-b, a kernel uniqueness judgment reaching unrestricted values, the only route to the subjects'
    value cells beside the removed cells of §2. No row holds it. ⚑ *`checker-core/CK45` holds it
    since `b9c7740a` (`docs/arcs/checker-core-arc.md:663`).*
  - CI22's sharing excluding linear types, §9.5 question 10. ⚑ *`emitted-speed/X16` carries it.*
  - ⚑ *§10:* `lowering-and-emit/LE29` excluding a constant of a linear type (q5), and its cell's
    *"A closed constant has no linear component"* corrected.
  - ⚑ *§10:* Shard 5's row 3 cell naming the default arm and the nullary reuse beside the nullary
    free, and row 14's cell naming the emptied heads and the copy that frees nothing.
  - The two register classes above, for [[bug-classes]].
- **Roster:** this run did not run the scaffolder, so `docs/arcs/memory-discipline-arc.md:102` still
  reads `open`; the design is written and the cell owes `designed`. ⚑ *`b9c7740a` set it to
  `designed`.*

## 10. What the DESIGN audit of §9 ran, and what it adds

`pipeline-audit` at DESIGN level on §9, 2026-11-07, at `e7f82e4b` (bin, lib and prog as at
`b9c7740a`). Code read through `git show HEAD:`. The probes ran on `git archive HEAD` of `bin/`,
`lib/` and `prog/` under the session scratchpad (`m3a/`), compiler `bin/chirality-bin` sha256
`17a6769d…`, `cmp` equal to `git show HEAD:bin/chirality-bin`, `CHIRALITY_NO_CACHE=1`, one compile
and run at a time under a resident-size watchdog. No compiler was built and no suite ran.

**The probes.**

| # | probe | result | reads |
|---|---|---|---|
| q1, q2e, q2f | §9.2's, rewritten from their text | exit 42 each | §9.2 holds: three routes eliminate one linear cell twice |
| q3 | §9.2's | exit 7 | holds: the inner `In` is never cased |
| q5 | `(def k Sp (sp 21))`, `compile-main` answering `(+ (eat k) (eat k))` | **OK, exit 42** | a top-level constant of a linear type is read twice. Sound under a free only while each reference rebuilds the cell, as `lowering-and-emit/LE29`'s cell says it does today (`docs/arcs/lowering-and-emit-arc.md:306`). Built once, as that row wants, it is one cell freed twice and a literal freed. No `records/lenses/problems.md` row names it |
| q6, q9 | a `Sp` placed in a `cons` and in a `pair`, the field read twice | refused, `load: linear field hd`, `linear field fst` | a linear value cannot enter an ω field, as `docs/arcs/parts/checker-core-CK31.md:264-269` says |
| q7 | `(data T () (ta (1 x I64)) (tb) (tc (y I64)))`, `(case t ((ta x) x) (_ 9))` on `(tb)` and on `(tc 5)` | **OK, exit 18** | one default arm covers an 8-byte and a 16-byte cell of one linear type, so its class is not static. `E269` judges the arm as the named arms it stands for and still admits this one, since neither covered constructor holds a linear field |
| q8 | `(case t (_ 9))` on `(ta 5)` | OK, exit 9 | `PRB-130`'s route, with no named branch, so `boxed-of` reads no type |
| q10 | k1's form with `Sp` as the codomain's true arm, casting a `(List I64)` to `Sp` and eating it twice | the kernel admits it; the lowering refuses `g`: *"codomain … has no runtime carrier"* | type confusion into a linear type reaches the kernel today and stops at the lowering for this form alone. `E278` refuses k1 in the kernel |

**The charter.**

1. *Citation truth.* §9.2's table, rows and §9.6's code citations hold at `HEAD`, read one by
   one: `adrop` `:24`, `:34`; `x-galo` `:515`, `:517`, `:522`, `:524`; `x-alo-fields` `:465`;
   `ti-sput` `:32`; `ti-tcase` `:47`; `emit-binds` `:197`; the data section `:146`, `:155`,
   `:166`; `dname-of` `:65`, `boxed-of` `:80`; `DCtor` and `DData` `:51-52`; `is-linear` `:335`;
   `sys.chiral:929`, `:1129`; `optimize.chiral:96`, `:142`, `:196`; the `E82` SPEC's `:24-26`,
   `:130-131`, `:516`, `:520`; `M2` `:184`, `:246`; the ledger `:246`; `N30` `:200-206`;
   `CK43` `:31-32`; FD-90, FD-167; `PRB-130` `:1820`; `records/author-calls.md:756`
   (`unreviewed`) and `:757` (`dissolved`, with the closure-rule and seal revisits it owes, which
   is what `E260` waits on). Three FIXes: `peel-pi` drops `q` at `:122-124`, not `:122`;
   §9.6's fifth column quotes the bank as `ed9d4e20` wrote it, and `b9c7740a` rewrote six cells;
   §9.5 question 10, §9.7's owed rows and its roster line read as before `b9c7740a`, which opened
   `CK45`, amended `X16` and set the roster to `designed`. Tier: §9 cites CI17, CI21 and CI22 in
   `.planning/DISPATCH-QUEUE.md`. §9.1 sets the arc's `:73` and `:102` beside CI21, which state
   it in the human tier; CI21 itself has no human-tier home, a decision or a register row.
2. *Phantom feature.* None. No free list, no caller of `adrop`, and no `renter` or `rexit`
   body exists at `HEAD`; `E82` is specced and unbuilt.
3. *Shape honesty.* Five shapes, each a different answer to where the list meets a region, where
   its metadata lives or who pops; the site rests on the tree and `RRHJ03:84`.
4. *Decision discipline.* The two choices carrying the author's veto hold their precedents.
   **The mark compare**: `E82`'s audited copy decides its window by `lo <= p < hi` at run time
   (SPEC `:335-336`, mutant MW `:516`), inside the copy-out CI21's own reading names; the arena is
   one reservation committed in place by `mprotect` (`lib/lowering/tal/sys.chiral:166-176`), so
   address order is allocation order and the compare decides which region holds a cell, never
   whether it is live. Without it an older cell written inside a scope holds a pointer into the
   span, the window leaves the cell and never walks its fields, and the reset zeroes what it
   points at, `M2`'s edge at §3. **The zero**: `E82` zeroes its whole span with no label (SPEC
   `:24-26`), so a label-blind zero has an audited precedent; it was complete only once it
   precedes the compare. `CK35` waiting on `:756` is stated; question 9's DEFERRED is to this
   row's own SPEC.
5. *Mint packet.* `E81-E85` is reserved and `E83` keeps its number; one element; the rows name
   `E82`, `E269`, `E277`, `E278`, `E279`, every one minted. The catalog row, the ledger check and
   the blocking condition carry the FIXes below.
6. *Position sweep.* Every class of Shard 5 has an answer. Four answers were broken as written and
   are fixed in place:

| class | broken as written | FIX |
|---|---|---|
| 14, a freed cell crossing a mark; 1, use after release | `renter` saves the heads and the design never empties them. Inside a scope a linear constructor pops an older cell; at `rexit` the restored head lists it again, live, or with its link overwritten by the new value's tag | §9.3 item 5: `renter` empties the heads; the outer mark and heads are words the scope site binds in its frame (`E82`'s mark is such a word and its `rexit` knows only the inner span); restored at the first zero, idempotent across a copy scope's two zeros; mutant |
| 14, 1 | the copy's generated defs case over a survivor's constructors, which the free would mark: the source would be zeroed and pushed while the copy still reads it and writes its forward into it | §9.3 item 5: no free and no pop inside a `"scope copy K"` def; mutant |
| 2, a second release | §9.3 items 2 and 3 place a free at branch entry and a reuse later in the branch, with no rule between them: a linear constructor between the two pops the freed cell and the reuse writes a second value over it | §9.3 item 3: one spend per path; a branch with the constructor on some paths frees and reuses nothing; mutant |
| 3, a release not handed out; 5, bytes left | a nullary cell excluded from the free and not from the reuse; a default arm's class not static (q7); a cell below the mark left with its bytes | §9.3 items 2 and 6: no nullary reuse; a default arm frees only at one nonzero class; the zero precedes the compare; mutants |

   The other classes hold as §9.6 answers them, each tested: a trap after a free ends the process
   with nothing unwound (`x-trap`, `nb-arena-fail` is `exit_group`); reuse by a constructor of the
   same count at another type is sound under L-a, since only the dying cell's uniqueness is spent
   and every word is written, and the licence does not need both types linear; the pop never sees
   an older cell once the heads are emptied; nested scopes keep their saved words LIFO in their own
   frames, recursion included.

**Holes, each for a row.** q5 against `LE29`: its cell's *"A closed constant has no linear
component"* is false, and built once it hands one linear cell to two eliminations. The default arm
of mixed class, q7, with no owner but this row's SPEC; Shard 5's row 3 and row 14 cells should name
it, the nullary reuse, the emptied heads and the copy that frees nothing. CI21 with no human-tier
home.

**Prior art.** The emptied heads have no pinned precedent: `grep -i` of `records/findings.md` for
`free list`, `freelist` and `region page` finds FD-90 (`:3524`) and MLKit's region pages
(`:4746`), whose reset returns pages and keeps no object list. The rule is derived from §9.3 item
5's own invariant, and a published per-region object free list stays owed to `research`, leaned on
by nothing here. The default arm: FD-161 (`records/findings.md:5283`, `:5287`) has GHC `LinearTypes` refusing a
wildcard over linear binders, and `E269` judges a default as the arms it stands for; neither
lowers a default per constructor, and the rule above needs no precedent beyond leaving the cell
to its region, as question 4 does.

**Verdict: PASS**, the FIXes above carried. No author-tier FLAG. The two vetoable choices stand
RESOLVED on precedents that hold, and stay the author's to veto. This run does not mint: the
dispatch withheld the flip, so the next step is `python3 tools/pack/pack.py memory-discipline/M3
--mint` by the session, then `design-to-spec` on `E83` once its blocking condition holds.

## 11. Question 6 re-run against MD-17: the links leave the cell

`element-design` on one question, 2026-11-08, read at `84a030ba` through the working tree's
`lib/` and the records. No compiler build, run or suite. §9 and §10 stand except where a ⚑ line of
this date points here.

### 11.1 The obligation and what the tree holds

**The obligation.** Shard 5's class 4, allocator metadata overwritten through a write past a
cell (CWE 122), held under the ruling at `records/author-calls.md:751` as `E83`'s SPEC scopes it
to the free and the reuse (`docs/elements/specs/E83-alloc-reuse-static-free-reuse-SPEC.md:49-52`),
and under CI21's fully static reclamation (`.planning/DISPATCH-QUEUE.md:629`). MD-17
(`records/memory-discipline.md:162-170`) reopened question 6 on FD-172 (`records/findings.md:5503`).

| what holds | where | reads for the metadata |
|---|---|---|
| one bump cursor for both kinds of cell | `x-galo` at `lib/lowering/x64/mach.chiral:515-528` and the byte cell's `x-gbnw` at `:691-693` both load `heapptr` | a freed value cell can sit directly after a byte cell, so an overrun of the byte cell lands in it |
| the arena | one PROT_NONE reservation of 64 GiB with 256 KiB committed at start (`lib/lowering/compile-emit.chiral:50-51`), grown in place by `nb-arena-commit`'s `mprotect` (`lib/lowering/tal/sys.chiral:125-164`) through the `arena-grow` stub (`mach.chiral:545-563`); the entry stub mirrors `native.py` byte for byte (`compile-emit.chiral:41-49`) | a second reservation and its commit can ride the same grow; the entry stub is a constraint |
| the image | one RWX `PT_LOAD` (`lib/lowering/x64/elf.chiral:59-70`) holding code, then `heapptr`, `heapbase`, `heapend` and `heapreserve` (`mach.chiral:585-597`) | where an unchecked link can aim the next constructor |
| tag 0 | a real constructor, `Bool`'s `true` among them (`mach.chiral:347`) | a zeroed cell reads as constructor 0 with every field 0 |
| the overrun routes | PRB-147 to PRB-149 (`E277` to `E279`), PRB-177's `nb-poll` count, the hand TAL outside the checker, as MD-17 measured them (`records/memory-discipline.md:166`) | bounds hold only what the kernel and the externs hold |

**Prior art.** FD-172 §7 (`records/findings.md:5503`): glibc and PartitionAlloc keep the link in
the cell and check it on pop; jemalloc and musl mallocng keep no link in any cell. FD-178, this
run's (`records/findings.md`, last row): hardened_malloc reaches its free state from the address by
arithmetic, wholly out of line, inside reserved space behind guards, and verifies the zero at
allocation; ASan indexes metadata by one shift and one add; Zig's `MemoryPool` is the published
per-region list in A's form, unchecked, dropped whole at reset. No pin holds a free-list link in an
address-indexed store.

### 11.2 The shapes, priced

Per operation on a cell of `k` fields, 1 to 63, counted as loads, stores and compares on the free
path. Every pop also writes the `k + 1` words its constructor writes on a bump, the same in every
shape. A's row is §9.4's with §10's fixes.

| shape | per free | per pop | per reuse | arena space | elsewhere | an adjacent overrun reaches |
|---|---|---|---|---|---|---|
| **A**, the link in word 0, unchecked | 2 loads (mark, head); `k + 2` stores (`k` zeros, link, head); 1 compare | 2 loads (head, link); 1 store; 1 compare | 1 load (mark); `k` stores (zeros); 1 compare | 0 | the 64-word block | a chosen-word write at any address through one pop, code included |
| **F**, option (1): every link in a side store, indexed by address, with a bound | 5 loads (`heapbase`, `heapptr`, mark, head, store base); `k + 3` stores (`k + 1` zeros, slot, head); 3 compares; 1 shift | 3 loads (head, store base, slot); 1 store; 1 compare; 1 shift | 3 loads; `k + 1` stores (zeros); 3 compares | 0 | a 32 GiB reservation and two guard pages; committed at half the arena's commit; resident one 4 KiB page per 8 KiB of arena span in which a cell was freed; one word for the store's base; at start an `mmap` and an `mprotect`; per grow one more `mprotect` | its own reach: a freed cell's words are overwritten whole at the next pop. ⚑ *Audit, §12: false where the overrun rewrites a live cell's pointer to a linear value; the free at that forged base zeroes `k + 1` words anywhere in `[heapbase, heapptr)` and lists it, and the next pop writes a constructor there (PRB-186)* ⚑ *§13: the allocation mark closes it; a free at a forged base exits 3 with nothing written* |
| **G**, option (2): the link in word 0, `~link` in word 1, checked on pop | 2 loads; `k + 2` stores (`k - 1` zeros, link, `~link`, head); 1 compare; 1 not | 6 loads (head, link, `~link`, mark, `heapbase`, `heapptr`); 1 store; 6 compares (empty, the inverted pair, a zero link, low, high, alignment); a trap | as A | 0 | none | with control of both words, a forged link to any live 8-aligned address in `[max(mark, heapbase), heapptr)`, so the next pop writes a constructor's tag and fields over a live value cell or a byte cell's length word |
| **F + verify**, option (3): F, and the popped cell checked to read zero | as F | F's, plus `k + 1` loads, `k` ors, 1 compare and a trap | as F | 0 | as F | as F; it traps on a write into a freed cell, and on a double free's second pop unless the first value's words are all zero |

**F's layout.** The store is its own reservation of half the arena's, 32 GiB, with a guard page
below its base and one past its end that are never committed. Its base, less `8 * (heapbase >> 4)`,
is one word `D` beside `linheads`; `heapbase` is page-aligned, so the slot of cell `c` is exactly
`D + 8 * (c >> 4)`, one word per 16-byte granule. Two freed cells start at least 16 bytes apart,
since no nullary cell is freed (§9.3 item 2), so no two share a slot. The free runs: the bound
(`c` outside `[heapbase, heapptr)` is left alone with nothing written), the zero of all `k + 1`
words, the mark compare, `slot(c) := head_k`, `head_k := c`. The pop reads `head_k`, and on a
nonempty list sets `head_k := slot(head_k)`. The reuse runs the bound, the zero and the mark
compare, then writes over `c`.

**F's commit and start.** A grow commits the store's span for the arena's new span before
`arena-grow` returns, so every cell below `heapptr` has a committed slot and the free keeps no call
and no trap (§9.6 rows 2 and 11). ⚑ *Audit, §12: this read "before it publishes `heapend`".
`nb-arena-grow` computes the new end itself and `nb-arena-commit` publishes it
(`lib/lowering/tal/sys.chiral:125-164`), so the stub learns the end only after the publish; one
thread runs no free between the publish and the return, so the return is the ordering that binds.* The arena's commits are page multiples from a 256 KiB start, so
half of one rounds up to a page at most. The store is made once, before the first instruction of an
image that holds a linear op, by a routine linked only into such an image, its failure exiting as
the arena's does (`lib/lowering/tal/sys.chiral:118-123`); the entry stub stays byte-identical, and
a program with no linear op maps no store and emits today's bytes.

**F's invariant.** A head is written only by a free that passed the bound, by `renter`'s empty (0)
and by the restore of the value it held at that scope's entry, and a slot only with a head's value, so every address the lists hold was the base of a cell inside the allocated span when
it was freed, and every slot the pop reads is committed. The store needs no save at a scope: §9.6
row 14's ⚑ line carries why. It holds addresses and no field byte, so class 5 is unmoved. ⚑ *§13: a slot also holds an allocation mark, written at every allocation of a cell of a type in `lu` and replaced at the free, and a reset clears its span's slots; the invariant extends to a listed cell's slot holding a link or 0 and a live reclaimed cell's slot holding its own mark (§13.3, the writers).*

**G's check** is deterministic, with no secret. glibc's mangling rests on the heap's address being
unknown (FD-172 §1, `FMGLSLINK:19`), and a secret here would need a random source at start and
would fall to one read of a link beside its cell. G catches an uncontrolled write such as PRB-177's
`revents`, which breaks the inverted pair.

**The verify's blind spot.** A value whose words are all zero, constructor 0 with every field 0,
reads as freed (`mach.chiral:347`). An exact verify needs a freed marker in word 0 that no tag
equals, which changes what a stale case reads, and is a design of its own.

### 11.3 The call

**F, under L-a.** ⚑ *Re-run on PRB-186, §13: F with the allocation mark, M2.* It removes class 4's amplification by construction. No cell holds allocator
state, so the free path carries nothing an overrun can rewrite, and the bound keeps the store's
index inside its committed span whatever the licence does. G detects, and a controlled overrun
past it is a write anywhere in the region (FD-172 §8). F costs three loads, one store, two compares
and a shift per free above A, and one load and a shift per pop, under G's four loads and five
compares per pop. G costs no space; F's store is virtual until a free touches it, and its commit
charge rises with the arena's, a figure unmeasured on this box.

**The verify is left out.** Under L-a every pop finds a zeroed cell, so it fires only on a defect
of rows 1 and 2, which type holds once `E260`, `CK35`'s element, `E269` and `E278` land; it misses
the all-zero value, and it costs `k + 1` loads per pop. ⚑ *Audit, §12: it also fires on an overrun
into a freed cell, which F already renders harmless since the pop writes every word, so there it
only detects; and it never fires on a free at a forged base, since the zero precedes the listing.* hardened_malloc ships it on by default
(FD-178 §1). It stays open to the author's veto, as questions 3 and 5 do.

**The mark compare and the zero stay.** The compare decides which region holds a cell (row 14),
which the store does not touch. The zero now covers every word, and the store holds no field byte.
Neither is redundant. CI21 holds: the free is decided at compile time, and the bound and the store
decide no liveness.

### 11.4 What `E83`'s audited SPEC must change

The re-SPEC runs `design-to-spec` on this design after its DESIGN audit. Line numbers are the SPEC's
at this date.

| at | reads | becomes |
|---|---|---|
| §1 deliverable, `:22-26` | *"returns it to an intrusive list of its field count at entry"* (`:24`), and every consumed word but the link zeroed first | a list of its field count whose links live in the side store; every consumed word zeroed; the bound named |
| §1 chosen shape, `:31-38` | *"Shape A under licence L-a"* (`:31`), *"every freed word but the link is zeroed before it"* (`:35`), *"the metadata sits in the freed cell (`:535`)"* (`:36`) | Shape F; every freed word; the side store (§11) |
| §2's opening, `:63` | *"The design chose Shape A"* | Shape F, with §11 read at its own commit |
| §1 the zero's veto, `:45-48` | *"every freed word but the link"* | every freed word |
| §2 the `Mach` seam, `:79` | 64 words at `linheads`, word 0 the mark | plus the word `D`, written once at start |
| §2 the free, `:80` | `x-fre` stores 0 at words 1 to `k`, compares, `[src] := head_k` | the bound and the allocation mark, each jumping to `lin-refuse` (§13.3); zeros at words 0 to `k`; the compare, whose left path writes `slot(src) := 0`; `slot(src) := head_k`; `head_k := src` |
| §2 the pop, `:81` | `x-gpop` tries the head | the next head read from the head's slot once its bit 0 tests clear; the popped cell's slot set to its mark; the empty-list bump marks its cell too (§13.3) |
| §2 the reuse, `:82` | `x-gruse` zeroes, compares, writes | the bound and the allocation mark first; the slot after the write per §13.3's writers; the refused path writes `slot(src) := 0`, and its fallback pops and marks for a type in `lu` and bumps for any other, so pops stay at linear constructor sites (§9.3 item 4) |
| §2 the listing, `:83` | `pop` and `reuse` printed for both policies | `gpop` and `gruse` printed apart from `pop` and `reuse`, joining `E268`'s goldens in MD-18's form (`records/memory-discipline.md:178`), per the queue note after the `E268` SPEC draft (`.planning/DISPATCH-QUEUE.md:1199`) |
| §2, new rows | none | the store's start routine and its seam, the entry stub left byte-identical; a linear variant of `arena-grow` (`mach.chiral:545-563`) committing the store's span from the published `heapend` before it returns, linked only into an image with a linear op so S1 holds; clobber entries for the slot computation; `x64-peep` (`:86`) read against the slot store |
| §2 prior art, `:134-139` | the class 4 answer waits on a revisit | FD-178 beside FD-172, and the call above |
| step 0, `:162-169` | stops on the revisit | stops unless this design's DESIGN audit passed §11 |
| step 1, `:251-257` | *"a free zeroes every word but its link"* in the zero statement at `mach.chiral:649-655` | *"a free zeroes every word"* |
| §4 row Z1, `:327` | *"word 0 reads the old head (the link)"* | word 0 reads 0 |
| §4 row L1, `:334` | `x-fre` holds no call and no trap | `x-fre` holds no call, with the store's commit inside `arena-grow`, and its one trap is the jump to `lin-refuse` ahead of every store (§13.3) |
| §4 new rows | none | **V1** raw: a freed cell's every word overwritten with a live cell's address, then a pop of its class returns the freed cell's base and the live cell reads back whole; mutant MV1, the link in word 0. **V2** raw: a free of a data-section literal below `heapbase` and of an address at `heapptr` each exit 3 with no head, slot or word changed; MV2, the bound removed (the slot read faults, 139). **V3** raw: a cell in the last granule of a fresh grow freed and popped with no fault; MV3, the grow leaving the store at its old commit. **V4** raw: a read one word below the store and one at its reservation's end each end the subject by signal; MV4, a guard committed. The ids are free in the SPEC at this date |
| §4 class 4, `:390` | bounds, `E277` to `E279`; a checked pop waits on the revisit | construction: no link in any cell, the store behind guards, the bound, the allocation mark and the pop's link test; rows V1 to V15 beside O1, K1 and K2; the residual of §13.3 named |
| §4 class 3 | N1, D1, H1, O2 | V2, V5 to V9 and V15 join |
| §2 the free row's assumed cost, `:80` | *"Shape A's cost, `:513`"* | F's price (§11.2) |
| §2 the `Alloc` seam, `:78` | `alloc-fixed` binds `mach-pop` and `mach-ruse` | `x-pop` and `x-ruse` take the bound and the slot as `x-gpop` and `x-gruse` do |
| §2 constraints carried, `:108-115` | the zero before the compare | plus the bound, the store, its start and the grow variant |
| step 0's undefined names, `:173-176` | `linheads` and the rest | plus the store's base word, the start routine, the grow variant, `lin-refuse` and the bump-and-mark constructor, by the names step 1 gives them; step 0 also records that no exit under `lib/` takes 3, as a constant or as a crossing's negative return passed to `exit_group` (§14) |
| step 1's targets and size, `:199-270` | no target for the store | `lib/lowering/tal/sys.chiral` (the start routine, the grow variant's commit), the seam that runs the start routine, and `emit-core.chiral`'s `lin-block` holding `D` and `lin-refuse`; for the mark, the wrappers in `sys.chiral` that build a type in `lu`, `erase-fn`'s copy env and `E82`'s site for the store clear; ⚑ *Audit, §14:* also `bytes.chiral`'s `nb-be-peek` (`lib/lowering/tal/bytes.chiral:35-38`), and for the case's type `lower.chiral`'s `tail-case` (`lib/lowering/upper/lower.chiral:397-407`), `ssa.chiral`'s `tt-case` (`lib/lowering/tal/ssa.chiral:41`) with its patterns, and `erase-term` (`erase.chiral:256-263`); the size row below |
| §4 class 9, `:395` | *"lists in freed cells"* | the lists and the marks in the side store, at most half the arena's commit, resident where a reclaimed cell was allocated |
| §5 residue, `:409` | a checked pop pending the revisit | the verify at pop, left out and open to veto; §13.3's residual, a pointer rewritten to another live cell of the same type and field count |
| §1 deliverable, `:22-26`, the mark | nothing on admission | a free, a reuse and a pop admit a cell only on its allocation mark, and a refusal exits 3 (§13.3) |
| §2 the instructions | four arms | five: a bump-and-mark constructor beside `ti-conl`, for the copy and the hand TAL; `ti-free`, `ti-conl`, `ti-reuse` and the new arm carry the mark's low 16 bits, and `ti-reuse` also the dying type's, so a same-type reuse writes no slot |
| §2 the reclaimed set `lu` | linear types some body names, less any over 63 fields | plus: a type past the 512th in `lu`'s order is left to its region, and that order gives each type its index `t`, read by every marking site from `front-load`'s one value. ⚑ *Audit, §14:* an arm names a constructor and no type (`lib/surface/syntax.chiral:40`), so a name two loaded types declare puts every linear type declaring it in `lu` |
| §2 where the marking runs, `:73` | *"the data type is the first branch's (`dname-of`)"* | ⚑ *Audit, §14:* the free's and the reuse's `t` and `k` are read from the scrutinee's data type as `tail-case` resolves it (`lib/lowering/upper/lower.chiral:398-401`), carried to erase; a case whose scrutinee has no `tt-data` type frees nothing. `dname-of` takes the first type in a most-recent-first list that declares the constructor (`erase.chiral:64-67`, `lib/module/loader.chiral:95-96`), and `SockPairR` and `SpawnRes` both declare `sp-ok` (PRB-187) |
| §2 the hand-TAL constructors | the judge compares declared counts | each constructor of a type in `lu` builds by the marking form, the wrappers reading `lu`; the judge checks it, and P1 reddens on a missing mark (exit 3) |
| §2 `E82`'s copy | erased unflagged, so it bumps | a constructor of a type in `lu` bumps and marks; the copy still frees and pops nothing |
| §2 `E82`'s scope site | the `om` and `h_k` binders | plus a clear of the store's slots over each `scope zero`'s span, `[lo >> 4, (hi + 15) >> 4)`, when `lu` is nonempty |
| §2 the `Mach` seam and the block | 64 words at `linheads` and `D` | plus `lin-refuse`, `exit_group` at 3, emitted beside the block only when the image holds a linear op |
| §2 the listing and clobbers | `free`, `pop`, `reuse` entries | each prints the type index; the clobber entries take the registers the slot index and the mark compute in |
| §4 new rows, the mark | none | **V5** raw: a live `lc`'s `t` field rewritten test-side to the base of a byte cell whose length word is 1, `lc`'s tag, then cased: exit 3, the byte cell whole, no head or slot changed; MV5, the mark check removed. **V6** raw: a listed cell freed again, and a cell left below a scope's mark freed again: exit 3 each; MV6, the left path keeping the mark. **V7** raw: a pointer rewritten to a live cell of another linear type with the same field count: exit 3; MV7, the type index dropped from the mark. **V8** raw: a pointer rewritten to `c + 8` of a live 2-field cell whose base `c` is 16-aligned, so both addresses share a slot: exit 3; MV8, the mark keyed by `c >> 4`. **V9** raw: a live cell's tag rewritten to a wider constructor of its type: exit 3; MV9, the class dropped from the mark. **V10** raw: a linear cell made first inside a scope, the scope exited, a byte cell of length 1 allocated over its base, the old pointer cased: exit 3, the byte cell whole; MV10, the reset leaving the store. **V11**: a linear value surviving a copy scope, then cased: the base compiler's exit, a `free` in the listing; MV11, the copy bumping unmarked (exit 3). **V12** raw: a listed cell's slot overwritten test-side with its mark, then two pops of its class: exit 3 at the first; MV12, the pop's test removed (the second pop faults). **V13** raw: a reuse by a constructor outside `lu` of the same count, then the old pointer cased: exit 3; MV13, the reuse leaving the mark. MV14, `nb-sys-socketpair`'s wrapper building `SockPairR`'s `sp-ok` unmarked, reddens P1. ⚑ *Audit, §14:* **V14**: a cell built by bump, freed, popped by a constructor of its class, and the popped cell freed: the base compiler's exit; MV15, the pop leaving the slot as the link (exit 3 at the second free); MV16, the empty-list bump unmarked (exit 3 at the first free). **V15**: a program importing `ports/ports` before `runtime/proc` that cases `socketpair`'s result and closes both sockets, which exits 42 at `feb69bb1`: exit 42, a `free` at class 2 in the listing; MV17, the case's type read by constructor name (`erase.chiral:64-67`), which takes `SpawnRes` (exit 3) |
| size | about 120 lines in `x64/mach.chiral` | about 300 more lines in all: the start routine and its seam about 25, the grow variant about 30, the bound and slot in `x-fre`, `x-gpop`, `x-gruse` and their fixed twins about 15, V1 to V4 with their mutants about 50; for the mark (§13), the mark's compute and test in the three operations and their twins about 25, the bump-and-mark arm at the three exhaustive sites and its `NInstr` twin about 20, `lu`'s index threaded to every marking site and the wrappers about 25, the store clear at the scope site about 15, `lin-refuse` about 10, V5 to V13 with MV5 to MV14 about 90; ⚑ *Audit, §14:* the case's type carried from `tail-case` to erase about 15, V14 and V15 with MV15 to MV17 about 20 |

The catalog row (§9.7) reads *"returned to a list of its field count whose links live in a side
store outside every region"* for *"returned to an intrusive list of its field count"*, and *"Every
consumed word is zeroed"* for *"Every consumed word but the link is zeroed"*, and gains *"A free, a
reuse and a pop admit a cell only on the allocation mark the side store holds for its base, type and
field count, written at every allocation of a reclaimed linear cell and consumed at its free; a refusal
exits 3."* (§13). The ledger check gains:
an overwritten freed cell popped at its own base; a free outside the arena writing nothing; a free
after a grow touching a committed slot; the store's guards faulting; mutants the link in word 0, the
bound removed, the commit late, a guard committed. For the mark (§13): a forged base, a second free, another
type, an interior address, a rewritten tag, a stale base after a reset and a reuse outside `lu` each
exiting 3 with nothing written; a copy survivor and a port record freed as the base compiler runs
them; a mark in a listed slot stopping the pop; a popped cell freed as the base compiler runs it; a case over a constructor name two loaded types share freeing at its scrutinee's own type; mutants the mark check removed, the left path keeping
the mark, the type or the class dropped from it, the mark keyed by granule, the reset leaving the
store, the copy or a port wrapper unmarked, the pop's test removed, the reuse leaving the mark, the pop leaving the link, the bump unmarked, the case's type read by constructor name.

### 11.5 Carried out

- Shard 5's row 5 cell in [[banks/attack-position]] reads *"every freed word but the link is
  zeroed"*. With no link it reads every freed word; the cell is outside this run's surface.
- Unpinned and leaned on by nothing above: a free-list link in an address-indexed store; how
  hardened_malloc commits its metadata as slabs grow, and its verify's cost; the commit charge of a
  32 GiB lockstep reservation under each overcommit policy (FD-178's list of what it did not reach).
- Next: `pipeline-audit` DESIGN on §11; the roster reopen MD-17 names
  (`python3 tools/pack/pack.py memory-discipline/M3 --reopen open`) is the session's; then the
  re-SPEC.

## 12. What the DESIGN audit of §11 ran, and what it adds

`pipeline-audit` at DESIGN level on §11 and the ⚑ lines of 2026-11-08 in §9, at `f0865d01`, bundle
`python3 tools/pack/pack.py memory-discipline/M3 --audit design`. Code read in the working tree,
whose `lib/` matches `HEAD` for every file cited. No compiler build, run, probe or suite.

**The charter.**

1. *Citation truth.* Read one by one: `x-galo` `mach.chiral:515-528`, `x-gbnw` `:691-693`, the
   cells `:585-597`, tag 0 `:347`; `reserve-bytes` and `init-commit` `compile-emit.chiral:50-51`,
   the stub's mirror note `:41-49`; `nb-arena-commit` `sys.chiral:125-164`; the RWX `PT_LOAD`
   `elf.chiral:59-70`; MD-17 `records/memory-discipline.md:162-170`, `:166`; the SPEC's ruling
   scope `:49-52` and every SPEC line §11.4 names; FD-172 `:5503`; FD-178 §1 to §3 against its
   pins. FIXes: the arena's failure exit is `sys.chiral:118-123`; the `arena-grow` stub runs to
   its `ret` at `mach.chiral:563`; §11.4's chosen-shape row is the SPEC's `:31-38`, where
   *"Shape A"* (`:31`) and the zero's *"but the link"* (`:35`) also stand; *"constructor 0 with
   zero fields"* read as a nullary cell, which is never freed, and now reads *"every field 0"*.
   **The §11 run inserted 11 lines inside §9** (items 4 and 6, the F and G rows of §9.4, the
   call, §9.7), moving every line from 468 on, which MD-17 (`records/memory-discipline.md:165`,
   `:167`, citing `:508-509`, `:516`, `:535`, `:550`) and the SPEC (`:31`, `:35-36`, `:80`, and
   its §2 and §4 design citations) cite. Each ⚑ text now sits on the line it amends, the F and G
   rows move to §11.2, which prices them, with a ⚑ on D's row, and lines 1 to 687 carry the
   numbers they had at `a5cba56f`. Tier: §11.1 cites CI21 at `.planning/DISPATCH-QUEUE.md:629`
   and §11.4 the queue note at `:1199`; the second has a human-tier home in MD-18
   (`records/memory-discipline.md:178`) and `E268`'s SPEC, and the first has none, as §10 found.
2. *Phantom feature.* None. No side store, `linheads`, `x-fre` or bound exists under `lib/`; FD-178
   pins no free-list link in an address-indexed store.
3. *Shape honesty.* A, F, G and F with a verify differ in where the link lives and whether it is
   checked. The price table holds against the code with one FIX: the reuse column counted no zero
   stores, `k` under A (the SPEC's `x-gruse`, `:82`) and `k + 1` under F. F's other counts follow
   from §11.2's own sequence: the bound adds two loads and two compares, the slot a load of `D`,
   a shift and a store, the pop a load of `D` and a shift; a store page of 512 slots covers 8 KiB
   of arena. **The "adjacent overrun reaches" cell for F is false**, below.
4. *Decision discipline.* The verify is left out on a reason that was incomplete: it also fires
   on an overrun into a freed cell, harmless under F, and it never fires on a free at a forged
   base, since the zero precedes the listing (FIX, §11.3). The conclusion holds: what it would
   catch is a double free, which is type's once its owners land, plus a detection F does not need.
   It stays open to the author's veto. The mark compare and the zero hold under F: a slot is keyed
   by its cell's address, a free inside a scope writes only slots at or above the mark, and the
   copy, which bumps, touches no slot, so `renter`, `rexit` and the copy keep §10's answers.
5. *Mint packet.* `E83` holds its number; §11.4 is the amendment. FIXes: six SPEC sites it
   omitted (§2's opening `:63`, the free row's assumed cost `:80`, `alloc-fixed`'s twins `:78`, the
   constraints `:108-115`, step 0's undefined names `:173-176`, step 1's targets `:199-270`) and
   §4's class 9 (`:395`, *"lists in freed cells"*). The grow's ordering read *"before it publishes
   `heapend`"*; `nb-arena-grow` computes the end inside the call and `nb-arena-commit` publishes it
   (`sys.chiral:125-164`), so the stub learns it after the publish, and the binding order is
   before the stub returns. MV3, *"the store's commit after `heapend`'s publish"*, then left V3
   green, a mutant nothing reddens; it is now the grow leaving the store at its old commit.
   F's invariant omitted the heads `renter` empties and the restore writes; both write a value a
   head already held, so the invariant stands with them named (FIX).
6. *Position sweep.* Classes 3 and 4 have no sound answer as written.

**The hole, class 4 and class 3 (PRB-186).** F holds the lists inside `[heapbase, heapptr)` and
reads that bound as confining an overrun to its own reach. The bound admits every live cell of
the arena. A value cell holding a pointer to a linear value, `Ln`'s `lc` among them (the SPEC's
`(data Ln () (ln) (lc (k I64) (1 t Ln)))`), sits on the one bump cursor beside byte cells
(`mach.chiral:518`, `:693`), so the overrun class MD-17 measured (PRB-147, exit 65, a loop writing
4,000 bytes past a 16-byte cell) can rewrite that pointer. The linear field is consumed, so a case
frees it: the free zeroes `k + 1` words at the forged base, below the mark included, and at or
above the mark lists it, and the next pop of the class writes a constructor's tag and fields
there. A forged base equal to a cell already on its list links the cell to itself, and every pop
after returns it. Without the free a rewritten pointer only reads, since a value cell is written
at allocation alone (`mach.chiral:524`). So F leaves a controlled overrun a write anywhere in the
region, which is G's exposure (§11.2) and the ground §11.3 rejects G on, reached through the
pointer in place of the link. A free that also ignores the cell's extent writes up to `8k` bytes
past `heapptr` from a base just below it. The precedent that closes it sits in the pin FD-178
reads: hardened_malloc tracks every slot's state in its out-of-line bitmap (`FMHMREADME:373-374`)
and claims *"Deterministic detection of any invalid free (unallocated, unaligned, etc.)"*
(`FMHMREADME:420`). The same side store can hold an allocation mark naming the exact base and
class, written at each linear allocation and checked and replaced by the link at the free, at the
price of a store per linear allocation and a load, compare and trap per free. Its reach is design
work: the hand-TAL linear constructors in `sys.chiral`, `E82`'s copy of a linear survivor, a reuse
by a non-linear constructor clearing the mark, and the trap inside the free against rows 2 and 11.

**Verdict: BLOCKED.** One FLAG, back to `element-design` on question 6:

> Does the free admit a cell only on an allocation mark the side store holds for that exact base
> and class, written at every allocation of a linear cell and replaced by the link at its free
> (hardened_malloc's deterministic invalid-free detection, `FMHMREADME:373-374`, `:420`), or does a
> free at a base an overrun or a confusion forged inside the arena stand as a named limit held by
> bounds (`E277` to `E279`), the ground MD-17 refused for the in-cell link?

The FIXes above are carried. The design stays `draft` and the roster row `open`; nothing is
marked. **Prior art.** FD-172 §7 and §8, FD-178 §1 to §3; the invalid-free claim and the slot
bitmap are read from the FD-178 pin, and its row quotes neither. A published free list
whose link sits in an address-indexed store stays unpinned, as FD-178 says. **Next:**
`element-design` on question 6 with PRB-186 as its trigger, then this audit again.

## 13. Question 6 re-run on PRB-186: the allocation mark

`element-design` on one question, 2026-11-08, read at `c0eb64c9` through the working tree's `lib/`
and the records. No compiler build, run, probe or suite. Trigger: PRB-186
(`records/lenses/problems.md`, its last row), the FLAG of §12. §9 to §12 stand except where a ⚑ line
pointing here amends them.

### 13.1 The obligation and what the tree holds

**The obligation.** Shard 5's classes 3 and 4, held under the ruling at `records/author-calls.md:751`
(*"a super primitive"*) as `E83`'s SPEC scopes it to the free and the reuse
(`docs/elements/specs/E83-alloc-reuse-static-free-reuse-SPEC.md:49-52`), and under MD-17
(`records/memory-discipline.md:162-170`), which refused holding class 4 by bounds alone. §12's FLAG
asked between an allocation mark and a named limit held by bounds. The ruling and MD-17 answer it,
so this run designs the mark, and the limit is priced only to show what it would leave.

| what holds | where | reads for the mark |
|---|---|---|
| the word an overrun rewrites | a value cell is written at allocation alone (`lib/lowering/x64/mach.chiral:524`), and byte cells share its cursor (`:518`, `:693`) | a linear field's pointer is the one input of the free an overrun can choose |
| the case reads before it frees | `emit-branches` dispatches on word 0 (`lib/lowering/mach/emit-core.chiral:210`) and `emit-binds` loads each field (`:197-202`) ahead of the branch body, where the free sits (SPEC §2, the free's site row) | the free's check runs after the forged base is read; that read is the overrun's reach, the same for a linear and an unrestricted pointer |
| the sites that build a linear cell | `ti-conl` at a source constructor (SPEC §2, the instructions row); a refused reuse's fallback (SPEC §2, the reuse row); the hand-TAL port records, `(sp-ok fd0 fd1)` at `lib/lowering/tal/sys.chiral:930` among the file's 71 `ti-cona`; `E82`'s `"scope copy K"` defs, which rebuild a survivor by a `t-case` over its constructors (`docs/elements/specs/E82-alloc-region-named-scope-reset-SPEC.md:302-309`) and which the SPEC erases unflagged, so they bump | four sites, two of them outside `ti-conl`. ⚑ *Audit, §14: the hand-TAL records include `nb-be-peek`'s `(be-peek-r base b)` (`lib/lowering/tal/bytes.chiral:35-38`), `BePeekR` being linear and cased by `prog/prapanca/backend.chiral:121`* |
| the cursor moving down | `x-zsp lo hi` zeroes `[lo, hi)` and sets `heapptr := lo` (E82 SPEC `:326-327`); the site runs `scope zero` once for a word scope and twice for a copy (`:298-300`) | the one route by which a base is handed out twice with no free between; a mark written before it would outlive its cell |
| a named exit | the arena's honest fail is `exit_group` through `nb-arena-fail` (`lib/lowering/tal/sys.chiral:118-123`), at code 1 (`:139`) or 2 (`:151`); the pool bound exits 234 (`:1240`); `x-trap` is a bare `ud2` (`mach.chiral:461`) | a refusal by `exit_group` at a fixed code has its precedent; no exit under `lib/lowering/tal` takes 3. ⚑ *Audit, §14: this read 233, which is taken. `nb-arena-fail` passes a crossing's negative return to `exit_group`, `nb-pool-create`'s `memfd_create` among them (`sys.chiral:1185-1189`), and `nb-spawn-in-pty`'s child exits each failed step's return (`:863-891`), so a status from 123 to 255 is also `(-errno) & 255` and 233 is `-ENFILE`. 3 is the lowest status no exit under `lib/` takes; a program's own result is its exit status (`lib/lowering/compile-emit.chiral:22-27`) and may be any* |

**Prior art.** FD-178 (`records/findings.md:5643`) pins hardened_malloc's README. Its metadata lives
wholly out of line and gives *"reliable, deterministic protections against invalid free including
double frees"* (`FMHMREADME:350-354`); each slot has *"a dedicated bit in a bitmap tracking whether
it's free"* (`:373-374`); and it lists *"Deterministic detection of any invalid free (unallocated,
unaligned, etc.)"* (`:420`), with a sized deallocation's size validated, which *"detects type
confusion if the size is different"* (`:421-424`). Its slots are fixed within a size-class region,
so an address names its slot and its class by arithmetic. Here cells of mixed size are packed on one
cursor (`mach.chiral:517-518`), so the slot word must carry the exact base and the class that
hardened_malloc's layout carries for free. FD-172 §2 (`records/findings.md:5511`): glibc's tcache
keeps a double-free key in the freed cell and walks the bin on a match, since the key can equal user
data; a mark out of line meets no user data. No pin holds an allocation mark keyed by exact base in
a word-per-granule store; `grep -i` of `records/findings.md` for `allocation mark` finds nothing, and
for `invalid free` and `double free` only FD-167, FD-172 and the CWE rows.

### 13.2 The shapes

| shape | the free admits | the pop admits | an overrun that rewrites a live cell's linear pointer reaches |
|---|---|---|---|
| **L**, the limit: F as §11 wrote it | any base in `[heapbase, heapptr)` | any head | `k + 1` zeros and then a constructor at any address of the region (PRB-186) |
| **B**, hardened_malloc's form: one allocated bit per 16-byte granule beside the link word | a base whose granule's bit is set | any head | an interior address of any live cell of 32 bytes or more, and a live cell of any class, so the zero runs past a narrower cell's end; a second store per free and per allocation |
| **M1**: the slot word holds an allocation mark of the exact base and class, replaced at the free | the base whose slot holds its own mark at the branch's class | a slot holding a link or 0 | a live cell of the same field count, of any linear type |
| **M2**: M1 with the data type's index in `lu` in the mark | the base whose slot holds its own mark at the branch's type and class | as M1 | a live cell of the same linear type and field count |

B spends a second word where M1 reuses the slot word F already holds, and admits more. M1 and M2
cost the same instructions; M2's immediate is 32 bits where M1's fits in 8.

### 13.3 The call

**M2 on F, under L-a.** The ruling at `:751` and MD-17 exclude L; M1 and M2 each admit less than B at
less cost; M2 admits less than M1 at the same count.

**The encoding.** For a cell at base `c` of a constructor with `k` fields, 1 to 63, of a data type at
index `t` in `lu`, 0 to 511:

```
mark(c, t, k) = (c << 16) | (t << 7) | (k << 1) | 1
```

- Bit 0 is 1. Every link is a cell base, 8-aligned, so no mark equals a link, and no mark equals 0,
  which is both an empty slot and a list's tail.
- A user address on x86-64 with four-level paging is below `2^47`, and Linux maps above it only for
  an `mmap` hint that asks, so `c << 16` keeps every bit of `c`: the mark names the exact base, and
  two bases in one 16-byte granule share a slot with different marks.
- `t` and `k` come from `lu`'s order and `DCtor`'s declared count, both fixed at compile time, so
  bits 0 to 15 are one immediate per site, and the mark costs a shift and an or.
- `lu` gains a third rule beside the 63-field one (SPEC §2, the reclaimed set): a type past the
  512th in `lu`'s order is left to its region.
- ⚑ *Audit, §14:* at a constructor, `t` is the type `i-con` carries (`lib/lowering/tal/ssa.chiral:31`)
  and `k` its field count. At a case, both come from the scrutinee's data type as `tail-case`
  resolves it (`lib/lowering/upper/lower.chiral:398-401`), carried to erase. An arm names only a
  constructor (`lib/lowering/tal/ssa.chiral:42`), and erase's `dname-of` takes the first type that
  declares it in a most-recent-first list (`lib/lowering/tal/erase.chiral:64-67`,
  `lib/module/loader.chiral:95-96`); `SockPairR` and `SpawnRes` both declare `sp-ok`, at 2 fields and
  at 1 (`lib/ports/sock.port:38-39`, `lib/runtime/proc.chiral:67-68`), so read by name the free
  checks a legitimate cell against the wrong mark (PRB-187). A case whose scrutinee has no `tt-data`
  type frees nothing.
- ⚑ *Audit, §14:* a nullary constructor bumps unmarked. `k = 0` lies outside the encoding, and no
  branch frees an 8-byte cell (§9.3 item 2).
- ⚑ *Audit, §14:* exactness rests on the bound more than on the paging mode. The bound admits only a
  `c` inside one 64 GiB reservation, and `c << 16` taken mod `2^64` is one-to-one over any span
  shorter than `2^48`, so two admitted bases never share a mark whatever the arena's address.

**What a slot holds.** 0, a link, or a mark, and each writer is listed:

| writer | writes |
|---|---|
| every allocation of a cell of a type in `lu`, by the sites below | `mark(c, t, k)` |
| the free that lists the cell | the head's old value, a link or 0 |
| the free that leaves the cell below the region mark | 0 |
| a reuse by a constructor of the same type | nothing; `c`, `t` and `k` are unchanged |
| a reuse by a constructor of another type in `lu` | the new mark |
| a reuse by a constructor outside `lu`, or a reuse the region compare refuses | 0; a refused reuse's fallback then marks its own cell when its type is in `lu` |
| `E82`'s `scope zero` of `[lo, hi)`, at a site whose image has a nonempty `lu` | 0 over `[lo >> 4, (hi + 15) >> 4)` |

**Where the mark is written.** At every allocation of a cell whose type is in `lu`, under either
discipline:

| site | under §11 | under the mark |
|---|---|---|
| a source constructor, `ti-conl` | `x-gpop` (growing) or `x-pop` (fixed) pops, or bumps on an empty list | both paths write the mark into the chosen cell's slot; the popping path tests the head's slot first |
| a refused reuse's fallback | `x-gpop`'s sequence for every constructor (SPEC §2, the reuse row) | a type in `lu` pops and marks; any other type bumps, so pops stay at linear constructor sites (§9.3 item 4) and no cell outside `lu` holds a mark |
| a hand-TAL port record of a type in `lu`, `sp-ok` at `sys.chiral:930` among them | `ti-cona`, a plain bump | the bump-and-mark form; the wrappers read `lu` from `front-load`'s one value, as the scope sites and the flag do, and Phase 87's judge, which lists each linear port constructor beside the `ti-cona` that builds it, checks that each one in `lu` marks |
| `E82`'s copy rebuilding a survivor of a type in `lu` | erased with every flag cleared, so it bumps | bumps and marks; the copy still frees and pops nothing (§10), and its rebuilt cell carries the mark its later free needs |
| a constructor inside a scope | the sites above | the same |

So two constructor forms carry the mark: `ti-conl`, which pops then bumps, and a bump-and-mark form
for the copy and the hand TAL, which the SPEC names. Both are emitted only for a type in `lu`, so S1
holds: a program with an empty `lu` emits today's bytes.

**The free**, in order, each check jumping to one stub on failure:

1. the bound, `heapbase <= c < heapptr`, which keeps the slot read inside the committed store;
2. the mark, `slot(c) == mark(c, t, k)`;
3. the zero of words 0 to `k`;
4. the region compare: below the mark, `slot(c) := 0`, and the free ends;
5. `slot(c) := head_k`, `head_k := c`.

Both checks precede every store, so a refused free writes nothing and row 2's interruption stays
held. The zero still precedes the region compare (§9.3 item 6), and now follows the mark, so
PRB-186's zero below the mark has no forged base to run at.

**The reuse.** The bound, the mark and the zero; then the region compare, and at or above it the
write over `c` with the slot per the writers table; below it `slot(c) := 0` and the fallback.

**The pop.** `c := head_k`, and on 0 the bump path. Otherwise `s := slot(c)`; bit 0 set jumps to the
stub; `head_k := s`, `slot(c) := mark(c, t, k)`, and the constructor writes the cell. By the writers
table a listed cell's slot holds a link or 0, so the test fires on no run of a sound build. It stops
the one defect that would make a mark the next head: `c << 16` lies outside the arena, and the
following pop would write a constructor there.

**A refused free.** One stub per image, `lin-refuse`, emitted with the `linheads` block and beside
`arena-grow` (`mach.chiral:545`) only when the image holds a linear op: `exit_group` at code 3, in
`nb-arena-fail`'s form (`sys.chiral:118-123`). The free, the reuse and the pop reach it by a
conditional jump that does not return. Code 3 names a refused release or pop; step 0 confirms that
no other exit takes it. The process ends with nothing unwound and no callback run (rows 2 and 11).

**The mark is consumed at the first free.** The listing path replaces it by the link, the leaving
path by 0, and a reuse by the new mark or 0, or keeps it when the cell is written over by a value of
the same type. Each case that follows exits 3 with nothing written:

- **a second free of one cell**, by an overrun-forged pointer or by the licence's open routes (q1,
  q2e, q2f, §9.2), unless a pop of the same type and class re-marks that base between the two. Under
  §11 each was a silent double free; the second case's binds still read the zeroed or reused words
  before the check;
- **the self-link**: a forged base equal to a listed cell finds a link or 0, so no free lists a cell
  twice and no list loops;
- **a tag rewritten** by an overrun to a constructor of another field count: the branch's class
  differs from the mark's, where §11 zeroed `k + 1` words of the wider branch past the cell's end;
- **a forged base** at an interior address, a byte cell, a nullary or left cell, a cell of another
  linear type or class, a data-section literal, or an address outside the arena;
- **a stale base after a reset**: `E82`'s `scope zero` clears the slots of its span, so a mark lasts
  only as long as its cell. `[lo >> 4, (hi + 15) >> 4)` covers exactly the bases in `[lo, hi)`: a
  base below `lo` in `lo`'s granule starts an 8-byte cell, which is never marked or listed, and the
  base `hi` in the granule of `hi - 8` is unallocated. ⚑ *Audit, §14: at a copy scope's first zero,
  `[m, t)`, the cursor stands at `t2` (E82 SPEC `:299-300`), so the first copy's cells in `[t, t2)`
  keep their marks until the second zero clears them, and the slot of a cell at base `t` is cleared
  by the first. Neither is a window: between the two zeros only the second copy allocates, from `m`,
  and its cells end at or below `t` since it copies what the first copy built out of `[m, t)`; the
  copy frees nothing, so no cell of `[t, t2)` is checked*

**The residual.** An overrun that rewrites a live linear pointer to the base of another live cell of
the same type and field count passes both checks. The case frees that cell while its owner holds it,
zeroing its `k + 1` words and listing it, and the next constructor of the class writes over it; every
write stays inside that cell's extent. The mark is consumed at that free, so the owner's own free
exits 3 unless a pop of the same type and class re-marks the base first. Between the two, the owner
reads zeros, or a value of another type of the same class popped there. The rewritten pointer's
original target is left to its region, class 8's limit. A stale pointer from a licence hole meets
the same reach after a same-type pop re-marks its base, an ABA the mark cannot tell from a fresh
cell; type holds it once `E260`, `CK35`'s element, `E269` and `E278` land. A generation count would
narrow it and needs bits the encoding spends on the base; hardened_malloc's bitmap stops at the same
point (`FMHMREADME:373-374`). The read of a forged base by the case's dispatch and binds precedes
both checks and belongs to the overrun, outside the free's position. ⚑ *Audit, §14: the branch at the
forged base may reuse it in place of freeing it. A constructor of the same type keeps the mark, so
nothing is consumed: the cell then has two holders and one mark, the owner reads the reusing value,
and the first of the two releases passes while the second exits 3 unless a same-type pop re-marks the
base between them. A reuse by another type writes its own mark and one outside `lu` writes 0, so the
owner's free exits 3 as above. A copy scope that rebuilds the shared cell forwards it once
(E82 SPEC `:302-309`), so the two holders keep one rebuilt cell under one mark and the state crosses
the reset unchanged. Every write in the residual stays inside one cell of that type and class*

**The mark compare and the zero stay.** The region compare decides which region holds a cell (row
14); the allocation mark decides whether a cell was handed out at that base, type and class. The zero
clears what a freed or left cell held, and the mark holds no field byte. None replaces another. CI21
holds: the free is placed at compile time, and the bound, the mark and the region compare decide no
liveness.

**The verify stays out** (§11.3, §12). The mark refuses the forged free, which the verify never saw.

### 13.4 The price

Counted as §11.2 counts, per operation on a cell of `k` fields, F's figures with §12's FIX. Both
columns exclude the `k + 1` words a constructor writes on any path.

| operation | F | F with M2 | added |
|---|---|---|---|
| free, listing the cell | 5 loads; `k + 3` stores; 3 compares; 1 shift | 6 loads; `k + 3` stores; 4 compares; 2 shifts, 1 or; 3 jumps to the stub | 1 load, 1 compare, 1 shift, 1 or |
| free, leaving the cell below the region mark | 3 loads; `k + 1` stores; 3 compares | 5 loads; `k + 2` stores; 4 compares; 2 shifts, 1 or | 2 loads, 1 store, 1 compare, 2 shifts, 1 or |
| pop from a nonempty list | 3 loads; 1 store; 1 compare; 1 shift | 3 loads; 2 stores; 1 compare, 1 test; 2 shifts, 1 or; 1 jump to the stub | 1 store, 1 test, 1 shift, 1 or |
| allocation on an empty list, the bump | 1 load, 1 compare, then `x-galo`'s sequence | the same, then 1 load of `D`, 1 store, 2 shifts, 1 or | 1 load, 1 store, 2 shifts, 1 or |
| allocation by the bump-and-mark form, copy and hand TAL | `x-galo`'s sequence | plus 1 load, 1 store, 2 shifts, 1 or | the same |
| reuse, written over | 3 loads; `k + 1` stores; 3 compares | 5 loads; `k + 1` stores, plus 1 when the built type differs or lies outside `lu`; 4 compares; 2 shifts, 1 or; 3 jumps to the stub | 2 loads, 1 compare, 2 shifts, 1 or, at most 1 store |
| reuse refused by the region compare | as above, then the fallback | the checks, 1 store (`slot := 0`), then the fallback | as above, plus 1 store |
| `scope zero` of `S` bytes | `E82`'s `S / 8` words | plus `S / 16` words of the store, set up by 1 load, 2 shifts, 1 add, 1 subtract and the slot address, `D + 8 * (lo >> 4)` ⚑ *(Audit, §14: this read "1 load and 2 shifts"; the count `((hi + 15) >> 4) - (lo >> 4)` takes the add and the subtract)* | `S / 16` stores |
| once per image with a nonempty `lu` | the store, the block, the grow variant | plus `lin-refuse`, about 12 bytes | one stub |

Residency: F touches a store page per 8 KiB of arena span in which a cell was freed; M2 touches one
per 8 KiB in which a cell of a type in `lu` was allocated. Both sit inside the same commit, half the
arena's, so class 9's bound is unmoved. A program with an empty `lu` pays nothing. No figure here is
measured; each is counted off the sequences above.

### 13.5 Carried out

- §11.4 carries the SPEC's changes for the mark; [[banks/attack-position]] Shard 5's rows for
  classes 3 and 4 and PRB-186's owner line read this section.
- No NEEDS-AUTHOR: the ruling at `records/author-calls.md:751` and MD-17 settle the FLAG, and every
  choice above follows from the strictest admission at the lowest count. Questions 3 and 5 and the
  verify stay open to the author's veto as before.
- Next: `pipeline-audit` DESIGN on §13, then the re-SPEC. ⚑ *Ran, §14: PASS.*

## 14. What the DESIGN audit of §13 ran, and what it adds

`pipeline-audit` at DESIGN level on §13, §11.4's rows V5 to V13 with mutants MV5 to MV14, and the
⚑ lines of §13 in §9 and §11, at `feb69bb1`, bundle `python3 tools/pack/pack.py memory-discipline/M3
--audit design`. Code read in the working tree, whose `lib/` matches `HEAD`. Three probes, each under
`contain.sh` at 1024 MB, each under 60 s, compiler sha256 `05e5a73390ca…`; no build, suite or census.

**The charter.**

1. *Citation truth.* Read one by one: `mach.chiral:461`, `:515-528`, `:545`, `:693`;
   `emit-core.chiral:197-202`, `:210`; `sys.chiral:118-123`, `:139`, `:151`, `:930`, `:1240`, and
   the 71 `ti-cona`; E82 SPEC `:298-300`, `:302-309`, `:326-327`; FD-178 at `records/findings.md:5643`
   and FD-172 §2 at `:5511`; `FMHMREADME:373-374`, `:420`, `:421-424`. FIXes: the README's
   deterministic-protection quote runs to `:354`. **§13.1's claim that no exit takes 233 is false**:
   `nb-arena-fail` hands `exit_group` a crossing's negative return, `nb-pool-create`'s
   `memfd_create` among them (`sys.chiral:1185-1189`), and `nb-spawn-in-pty`'s child exits each
   failed step's return (`:863-891`), so every status from 123 to 255 is also some `(-errno) & 255`,
   and 233 is `-ENFILE`. The refusal now exits 3, the lowest status no exit under `lib/` takes as a
   constant or a passed-through return; step 0 re-checks it.
2. *Phantom feature.* None. No allocation mark, `lin-refuse` or bump-and-mark form exists under
   `lib/`; `grep -i` of `records/findings.md` for `allocation mark` finds nothing.
3. *Shape honesty.* L, B, M1 and M2 differ in what the free admits, and M1 and M2 in whether the type
   is in the word. The price table holds against §13.3's sequences, recounted: the listing free's
   six loads (`heapbase`, `heapptr`, `D`, the slot, the region mark, the head), `k + 3` stores, four
   compares, two shifts and an or. FIXes: the pop's jump to the stub and the reuse's three were
   uncounted; the store clear at a reset is set up by a load, two shifts, an add and a subtract
   besides the slot address. `lin-refuse` is `mov edi, imm32`, `mov eax, 231`, `syscall`, 12 bytes.
4. *Decision discipline.* No NEEDS-AUTHOR was opened. The call follows from the ruling at
   `records/author-calls.md:751` and MD-17, which §12's FLAG named as the grounds. The mark compare
   and the zero hold: the order is the bound, the mark, the zero and the region compare, so a refused
   free writes nothing and a consumed cell below the mark is still zeroed before it is left.
5. *Mint packet.* `E83` keeps its number. FIXes to §11.4: V5 and V10 name a byte cell whose word 0 is
   a freeing constructor's tag, since the case dispatches on that word before the free; V8 names a
   16-aligned base, without which `c + 8` falls in the next granule and MV8 stays green; V14 with
   MV15 and MV16 gives the pop's mark and the bump's mark a row each, where no listed row reddened a
   pop or a bump that wrote no mark; MV14 names `SockPairR`'s `sp-ok`; step 1's targets gain
   `bytes.chiral`'s `nb-be-peek` and the case's type (below); the rows that cite 233 read 3.
6. *Position sweep.* Shard 5's classes 3 and 4 hold by construction with the residual named, once
   the case's type is read from the scrutinee (below).

**The hard tests.**

- *The mark's writers.* Every cell a linear case can free comes from one of four builders: `i-con`
  lowered to `n-cona` (`lib/lowering/tal/erase.chiral:211-215`), the only constructor route in
  compiled code (`optimize.chiral:92` and `:250` build nullary cells alone); a refused reuse's
  fallback; hand-TAL `ti-cona`, 71 in `sys.chiral` and one in `bytes.chiral` (`:37`, `nb-be-peek`,
  whose `BePeekR` is linear and cased at `prog/prapanca/backend.chiral:121`, a site §13 named only as
  "the wrappers in `sys.chiral`"); and `E82`'s copy. No other file under `lib/` or `prog/` holds a
  `ti-cona` that runs. The seventeen externs whose result is a linear data type are served by those
  wrappers or have no lowering yet (`time-mono`, `sleep-ms`, `env-view`, `pty-read`, `sock-accept`,
  `sock-listen`, `poll2`, `sock-send-fd`), and the judge's list covers them when they gain one. The
  cursor moves down only at `E82`'s `x-zsp`: `heapptr` is stored by `x-alo`, `x-galo`, `x-bnw` and
  `x-gbnw` alone (`mach.chiral:503`, `:526`, `:679`, `:700`), each a bump. So a mark is never written
  for a cell not handed out, and a cell handed out is marked on every path.
- **The hole: the type the free checks (PRB-187).** At a constructor `t` is exact, since `i-con`
  carries its type. At a case the SPEC reads the type by constructor name through `dname-of`
  (`erase.chiral:64-67`), the first declaring type in a most-recent-first list
  (`lib/module/loader.chiral:95-96`), while the kernel typed the scrutinee. `SockPairR` and
  `SpawnRes` both declare `sp-ok`, at 2 fields and 1. A program importing `ports/ports` then
  `runtime/proc`, casing `socketpair`'s result, runs to 42 today; erase resolves its `sp-ok` to
  `SpawnRes`, so §13's free would check the wrong index and class and exit 3 on a legitimate run,
  where §11's zeroed 2 of 3 words and listed the cell at class 1. The swapped import order is refused
  at load, as PRB-121 found. FIX: `t` and `k` at a case come from the scrutinee's type as `tail-case`
  holds it (`lib/lowering/upper/lower.chiral:398-401`), carried to erase; a scrutinee with no
  `tt-data` type frees nothing; `lu` takes every linear type that declares a shared arm name; V15
  and MV17 gate it. The mark's type index is what exposes the defect; M1 would pass a same-count pair.
- *Forging the mark.* The store's committed span is reached by no relative write: it is its own
  mapping behind a never-committed guard page at each end, its upper part uncommitted until the arena
  nears its reservation, and the arena's overrun stops at its own `PROT_NONE` tail. A write of a
  chosen absolute address needs a forged byte-cell pointer, which is a write anywhere before `E83`
  exists. No check reads a cell's words, so a cell holding a value equal to a valid mark admits
  nothing. A slot holds 0, a link (bit 0 clear) or a mark (bit 0 set) whose upper bits name its base,
  so no slot equals the mark of another base. The writers table is complete against the paths above.
- *The residual.* Stated for the free; inexact for the reuse. A same-type reuse at the forged base
  keeps the mark, so the second of the two releases exits and the owner reads the reusing value
  between them (FIX, §13.3). A reset clears marks and re-marks nothing; a copy re-marks the shared
  cell once at its new base, so the two holders and the one mark cross the reset unchanged. The
  copy scope's first zero leaves `[t, t2)` marked above the cursor until the second zero; only the
  second copy allocates between, below `t`, and frees nothing (FIX, §13.3, the reset bullet).
- *The cost figures* hold with the FIXes in item 3.
- *Exit 233* collided with `-ENFILE`; item 1.

**Verdict: PASS.** No FLAG. The FIXes above are carried, PRB-187 is appended to
`records/lenses/problems.md` with `E83`'s re-SPEC as owner, and the roster row moves `open` to
`designed` by `pack.py memory-discipline/M3 --start`; `--mint` refuses a row whose element cell
holds `E83`. **Prior art.** FD-178 §1 and its pin's invalid-free and size-validation lines;
hardened_malloc's slot classes are fixed by region, so its type check is the size check
(`FMHMREADME:421-424`), and no pin holds a per-base type mark. Unpinned and leaned on by nothing
above: Linux's 47-bit default for `mmap`, which the bound makes unnecessary (§13.3). **Next:**
`design-to-spec` on `E83` from §11.4.
