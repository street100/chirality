---
row: memory-discipline/M3
arc: memory-discipline
title: alloc-reuse, closed by its design
kind: law
origin: new
req: 1
status: draft
updated: 2026-11-07
---

# memory-discipline/M3: alloc-reuse, closed by its design

> One roster row worked up, produced by the `element-design` run. The row holds `E83` from
> before the current pipeline. §3 closes it, so §6 mints nothing and amends two minted rows.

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
    limb "no accumulator is copied per element" (`docs/arcs/lowering-and-emit-arc.md:233`), group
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
