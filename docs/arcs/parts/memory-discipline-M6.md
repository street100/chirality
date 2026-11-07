---
row: memory-discipline/M6
arc: memory-discipline
title: `mem-region` is reached, or it moves to SEEDED with the reason. It is the only reclamation discipline in the tree and nothing imports it
kind: tool
origin: connect
req: 3
status: blocked
updated: 2026-11-07
---

# memory-discipline/M6: `mem-region` is reached, or it moves to SEEDED with the reason. It is the only reclamation discipline in the tree and nothing imports it

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** `lib/memory/mem-region.chiral` either gets a consumer that needs it and
  wires to it, or its state reads SEEDED with the reason written beside it. The run was
  also asked whether, with no consumer, the module is retired.
- **Serves:** requirement 3 of [[arcs/memory-discipline-arc]], *"The reclamation
  discipline in the tree is reached. `mem-region` has zero importers today."*
  (`docs/arcs/memory-discipline-arc.md:76-77`).
- **Goal:** [[goals/local-ai]], condition 1, through the arc's goal line: whether the
  gated run survives its own allocation.

## 2. What the tree holds

Read at `416850ec`, every `lib/`, `prog/` and `tools/` file through `git show HEAD:`.
The working tree carries `E259`'s build in progress and was not read for code. Four
probes ran on the committed `bin/chirality-bin`, sha256 `de80e2ba…`, 1,675,640 B (the
`E258` promotion), each a single compile over `git archive HEAD bin lib prog` under
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/m6/`,
one at a time, then run.

- **Bank:** [[banks/memory]]. Shard 2 (`docs/banks/memory.md:102`) is the `Pool`, shard 5
  (`:152`) is this module, read there as *"lib BUILT / CONFORMS"*, and shard 6 (`:173`)
  the arena's cells. The shard 5 reading predates the `Region` to `BumpArena` rename
  (`9f382575`): its `:156` still spells `(data Region …`. No shard reclaims an arena
  cell; `docs/arcs/parts/memory-discipline-M2.md:33-37` read the same bank the same way
  and left this module to this row.

| what exists | where | rung | reached by |
|---|---|---|---|
| `mem-region`: `BumpArena` over a `(Pool n)` with a runtime `cap` and a `used` cursor; `region-open`, `mem-alloc`, `mem-write`, `mem-stow`, `region-avail`, `region-close` | `lib/memory/mem-region.chiral:23-24`, `:27-28`, `:37-44`, `:47-51`, `:57-61`, `:68-71`, `:74-75` | SEEDED | one fixture, `tools/test/samples/e39/c19_mem_region.prog:5`, which imports it and calls nothing, judged as Phase 58 row C19 (`prog/gate-effect-row.chiral:252`). Not in the compiler: the closure resolved from `prog/compiler.prog` at HEAD is 965,611 B and names neither `BumpArena` nor `memory/mem-region` |
| the `Pool` it wraps: a `memfd` mapped `MAP_SHARED`, the `[base\|size]` cell on the arena, a runtime bound on every write and read, zeroize then `munmap` on close | `lib/ports/pool.port:13`, `:15`, `:26-31`; `lib/lowering/tal/sys.chiral:1080-1086`, `:1140-1142`, `:1198-1199`; `lib/lowering/tal/crossing-wraps.chiral:50-53` | IMPLEMENTED (`E120`, `E122`) | `lib/protocol/grid.chiral:155-166`, `:176`, `:194`, and `lib/protocol/vt-parser.chiral:352-385` through `fill-blank`. Every offset there is a fixed stride of `cell-bytes`; no caller packs records of varying length |
| the scope reset, the arena's bulk reclamation | `docs/elements/specs/E82-alloc-region-named-scope-reset-SPEC.md:22-46`; a `Pool` crosses a scope as its 16-byte cell and its mapping survives the reset, row PC0 at `:473` | DESIGNED, SPEC `audited` | nothing yet. Its non-goals hand `mem-region` to this row (`:40-43`) |
| the sandboxed seal | `lib/memory/seal.chiral:1-18` | ENFORCED (`E258`, `93399ac8`, Phase 60) | its gate. It frees nothing (`docs/arcs/memory-discipline-arc.md:101`, row `M2`, citing `M9.md:274-281`) |
| the region-indexed byte buffer: in place, zero bytes per write, index and length proven | `docs/elements/specs/E259-region-indexed-buffer-SPEC.md:17-25`, `:145-147` | DESIGNED, building | nothing yet |
| the `(memory region)` profile clause | `lib/surface/parse.chiral:1026-1036` admits `"region"`; `docs/definitions/status-ledger.md:241` | SEEDED: the word is judged and selects no code | Phase 4's parse check |
| the region-types tier that would retire `mem-region`'s branch | `docs/elements/specs/E22-regions-SPEC.md:13-17` (*NEEDS-REPLAN*, 0 of 4 steps executable), `:25-38`; `docs/elements/ledger.md:166`, `:171` | DESIGNED (`E22`, `E41`) | nothing |

**The probes.**

| probe | what it runs | result |
|---|---|---|
| P1 | a 64-byte pool, `region-open` at cap 64, stow `hello` then `world!`, `region-avail`, read the second record back through the pool, close | exit 42: offsets 0 and 5, 53 bytes free, the bytes read back equal. The module works as written |
| P2 | an 8-byte pool and a 9-byte stow | prints `region: allocation past capacity` with no newline and exits 1, having closed the pool (`:43-44`) |
| P3 | a 64-byte pool opened at cap 4096 and a 100-byte stow | `mem-alloc` admits it; `pool-write`'s own bound refuses, exit 234, which is `-EINVAL` with no message (`sys.chiral:1080-1081`) |
| P4 | 1,000 stows of one 8-byte `Bytes` into an 8,000-byte pool, the arena cursor (`heap-allocated`, `lib/ports/process.port:36`) read before and after | **112 B of arena per stow**, never reclaimed, beside the 8 B written to the pool. The figure matches four cells the code builds per stow: an `alloc-r` and a `region` in `mem-alloc` (`:42`), a `region` in `mem-write` (`:51`), a `wrote-r` in `mem-stow` (`:61`). The per-cell split is a reading of the code; the 112 is measured |

What the measurements say, each against a claim the tree makes:

- **It reclaims what `pool-close` reclaims and nothing else.** `region-close` is
  `pool-close` on the field (`:74-75`), and `pool-close` zeroizes and unmaps the span
  (`sys.chiral:1198-1199`). A raw `Pool` closed by its holder frees the same bytes.
  The cells the discipline allocates on the arena are freed by nothing (P4).
  The arc's *"the only reclamation discipline in the tree"* (`:45`, `:105`) reads the
  module's name as its function.
- **Its capacity check repeats the pool's, from a weaker witness.** The pool cell
  already holds its size (`sys.chiral:1085`) and `pool-write` bounds every write
  against it (`:1140`). `cap` is a second copy the caller supplies, so the header's
  *"agreeing with n by construction"* (`mem-region.chiral:11`) is false: P3 opens a
  64-byte pool at 4096 and the type checks. What `mem-alloc`'s branch adds is a message
  and an earlier stop.
- **Storing through it costs more arena than it moves.** A payload reaches `mem-stow`
  as an arena `Bytes` cell already (`:57`), and a read back through `pool-read` is a
  fresh cell plus its 24-byte pair (`lib/ports/pool.port:19`, `:30`). At 8-byte records
  the discipline spends 14 times the payload on the arena per write.

**Consumers sought.** Each candidate was read against what it needs:

| candidate | what it needs | served by |
|---|---|---|
| `prog/prose-lint.prog`'s driver loop and the compiler's phases (`M2`) | value cells reclaimed at a boundary | `E82`. A byte arena holds no value cell |
| the emit buffer (`M4`, `E84`) and text-tools P2, P3, P5 | bytes or words written in place with no allocation per write | `E259`. P4 is 112 B per write |
| the terminal grid (`lib/protocol/grid.chiral:28`) | fixed-stride cells in a `Pool` | the raw `Pool`, already its consumer |
| the shared region (`concurrency/CC4`, `docs/arcs/concurrency-arc.md:151`; `native-window/W5`) | one `Pool` lent to a peer and returned, a typestate on the pool | the raw `Pool` plus `CC4`'s own law. No row asks for a cursor inside the shared span |
| the crypto inner loop (`crypto-primitives/K20`) | zero allocation per round | its design already struck `mem-region` from its delta (`docs/arcs/parts/crypto-primitives-K20.md:73`, `:127-128`); P4 confirms |
| `(memory region)` | a discipline a profile selects | `memory-discipline/M5` (`E85`), which decides what the clause selects; `E82` is the discipline that answers to the word |

No consumer needs a bump cursor over a byte `Pool`. One thing is the `Pool`'s alone and
stays after any change here: it is the one span whose lifetime nests in no scope. It
outlives an `E82` reset (PC0) and is freed when its holder closes it. That route is
bytes only, copied in and out.

**Prior art.** FD-145's survey (`records/findings.md:4708`) names the case this route
covers as region inference's failure, *"lifetimes not nested"* (`:4718`), and Zig's
arena per unit, freed by `deinit` with its survivors written to a longer-lived allocator
by name (`:4723`, `:4766`). Neither pins a fixed-buffer bump allocator kept beside a
scoped one. A grep of `records/findings.md` for `FixedBufferAllocator`, `bumpalo`,
`obstack`, `apr_pool` and `talloc` returned nothing. That precedent is unpinned, and it
is owed only under Shape B, where keeping the module would rest on it.

## 3. The delta

The row's premise does not hold at `416850ec`. `mem-region` is a byte packer over a
`memfd`, and its one act of reclamation is the `pool-close` it calls. Value-cell
reclamation is `E82`'s, in-place bytes are `E259`'s, and the shared span is the raw
`Pool`'s. Subtracting those leaves no obligation that needs this module, so *"reached"*
has no honest target. What remains is a disposition: the module stays SEEDED with its
reason written, or it is retired. Requirement 3 needs a rewrite under either outcome,
since its sentence names a discipline the tree does not have.

**Verdict:** a delta of disposition only. No feature is missing. Reaching the module
would mean building a consumer for it.

## 4. The shapes

### Shape A: reach it
- **Form:** wire `mem-region` into a consumer from §2's table.
- **Costs:** a consumer that would be better served by `E82`, `E259` or the raw `Pool`,
  each at a measured cost, P4 among them.
- **Forbids:** nothing it should. It is the stand-in [[decisions/decision-primitive-with-consumer]]
  refuses from the other side: there the primitive waits for its consumer, and here a
  consumer is made up for the primitive.

### Shape B: SEEDED with the reason, the file kept
- **Form:** the row closes with `mem-region` at SEEDED and a written reason, the way
  `lib/memory/alloc-fixed.chiral` is kept (`docs/definitions/open-edges.md:711-719`). The
  header's false *"by construction"* is corrected in a comment edit. The module sits
  outside the compiler closure, so the edit owes no rebuild.
- **Costs:** near zero in code. The tree keeps three things called region: this
  module's constructor and `region-*` names, `E39`'s `Region` kind that `seal` binds
  (`lib/memory/seal.chiral:18`), and `E82`'s scope. [[memory-model]] already records
  the word doing two jobs (`docs/definitions/memory-model.md:162-168`). `E22`'s tier 1
  keeps a target, and `substrate-floor/SU16` keeps `:41` as the branch it would
  retire.
- **Forbids:** nothing. The reason it would record has no consumer behind it.
  `alloc-fixed`'s reason names one, a program that selects its policy.

### Shape C: retire it
- **Form:** delete `lib/memory/mem-region.chiral`, the fixture
  `tools/test/samples/e39/c19_mem_region.prog` and its row at
  `prog/gate-effect-row.chiral:252`. Repoint the gap row at `tools/xlat/xlat.sh:54`,
  which cites `mem-region.chiral:31` as indexed data that lowers, to
  `lib/ports/pool.port:15`, the same idiom. Rewrite the live-state docs to say the
  module is retired and why: [[banks/memory]] shard 5, [[memory-model]] `:87`, `:99`,
  [[banks/profile]] `:160-163`, [[banks/runtime]] `:170`, `status-ledger.md:241`,
  `docs/decisions/decision-lane-split.md:356` and `docs/implementation/README.md:122`.
  Specs, designs, records and examples keep their citations as of their commits.
- **Costs:** about 85 lines out of three code files, one gate row (Phase 58 goes from
  63 rows to 62), and about eight doc edits. No compiler byte moves, since the module is
  outside the closure. `E22`'s tier 1 loses its target, but it is already unexecutable
  (`E22-regions-SPEC.md:13-17`), and its tier 2 (`:35-38`, a linear branded `Region`
  freed as a unit) now has `E39`, `E258` and `E82` covering it in another shape, which
  is the integration pass's to state (`records/author-calls.md:119`). `SU16` loses its
  named branch and keeps its class.
- **Forbids:** the byte packer as an unconsumed library. A future packer over a shared
  span is written with the row that needs it, under
  [[decisions/decision-primitive-with-consumer]]. The raw `Pool` route of §2 is
  untouched.

### Shape D: reshape it honestly
- **Form:** keep a packer, read the capacity from the pool cell so no witness can
  disagree, rename it off `region`, and aim it at the shared span.
- **Costs:** a new primitive with the same lack of a consumer. `CC4` asks for a
  typestate, and `W5` for a lowering.
- **Forbids:** nothing beyond B. Refused for the reason A is.

## 5. The call

- **Chosen:** Shape C, retire, recommended and held for confirmation. §2 finds no
  consumer, and the module constrains nothing the `Pool` beneath it does not already
  constrain: its bound repeats the pool's from a witness that can disagree (P3), and its
  one act of reclamation is `pool-close`. PRINCIPLES §6 holds the tree to *"every rule,
  tool and check must earn its keep, and one that does not is cut"* (`PRINCIPLES.md:223-224`),
  and [[design-principles]]'s regularity test reads against keeping a third thing named
  region. Neither is a rule about library code, so the call is not RESOLVED from a
  settled document. The tree's two precedents on unreached code are the author's: the
  partition ruling refused both a bare retire and a repair-as-was in favour of the
  proper partition (`records/author-calls.md:88`), and `alloc-fixed` was kept by the
  author's decision for a future consumer (`docs/definitions/open-edges.md:711-719`).
  §2 is that proper partition here: value cells to `E82`, in-place bytes to `E259`,
  the span that nests in no scope to the `Pool`.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Does any consumer need `mem-region` | RESOLVED: no | measured, §2's consumer table and P1 to P4; [[decisions/decision-primitive-with-consumer]] refuses an invented one |
| 2 | Retire it, or keep it SEEDED with a reason | NEEDS-AUTHOR, recommended retire | `.planning/protocol/reconcile.md` runs first: the call falls in none of its four author-only classes (`:41-46`), so reconcile may settle it on §5's derivation. If it stands, the author's batch. A `records/author-calls.md` row is owed and this run wrote none, by instruction |
| 3 | Requirement 3 and the row's own sentence | DEFERRED(`memory-discipline` arc revisit) | both state a discipline the tree lacks, under either answer to 2. Under C, requirement 3 reads *"`mem-region` is retired; bulk reclamation is `E82`'s"*. Under B, it reads the reason. The arc file is not this run's to edit |
| 4 | What `(memory region)` selects | DEFERRED(`E85`, `memory-discipline/M5`) | the clause selects no code today (`status-ledger.md:241`); retiring the module removes only a referent that never ran |
| 5 | `E22`'s tier 1 and `SU16`'s named branch | DEFERRED(`E22`'s replan, `substrate-floor/SU15`; `E41`, `SU16`) | under C both lose `mem-region.chiral:41`. Neither is executable today, and the class's homing is ruled (`records/author-calls.md:119`) |
| 6 | Does retirement pre-empt the per-object free (`records/author-calls.md:749`) | RESOLVED: no | under (a), bulk reclamation by scope, a lifetime that nests in no scope keeps one route, a `Pool` closed when done, bytes only; that route is the `Pool`'s and survives C. Under (b), a general allocator serves every value and a byte packer adds nothing. The answer to 2 is the same under both, and this run does not decide 749 |
| 7 | Does the false header claim at `:11` need recording if B is taken | DEFERRED(the answer to 2) | under B, a comment edit and a problems-lens row; under C, it goes with the file |

## 6. The mint packet

Conditional on question 2. Under Shape B nothing mints, the row closes at SEEDED, and
the comment edit rides the arc's revisit. Under Shape C:

- **Elements:** one. The deletion, the gate row and the repoints constrain each other,
  since the gate row imports the file, so one element covers them. `direct`: the
  shape is forced once the call is taken, and it goes to implement with no SPEC. The
  dead names could ride inside a related element's build, as the partition's did
  inside `E184`'s (`records/author-calls.md:88`). The only related element is `E22`,
  which has no executable plan, so riding there defers the deletion behind an unsized
  replan.
- **Band:** `UNASSIGNED`. `E81-E85` are minted to `M1` to `M5`.
- **Catalog row:**
  `| E<NN> | **`mem-region` retired.** The byte bump arena over a `Pool` is deleted with its one fixture and gate row: no consumer needs it, its capacity check repeats the pool's own bound from a caller's witness that can disagree, and its only reclamation is the `pool-close` it calls. Value-cell reclamation is `E82`'s, in-place bytes `E259`'s, a span that nests in no scope the raw `Pool`'s | design | none (`IMPL`) | SH |`
- **Ledger row:**
  `| E<NN> | memory | design | `mem-region` retired | | SH |`
- **Size:** 3 code files and about 85 lines removed: `lib/memory/mem-region.chiral`
  (75), the 6-line fixture, one line at `prog/gate-effect-row.chiral:252`. One line
  repointed at `tools/xlat/xlat.sh:54`. About eight live-state doc edits, listed under
  Shape C. Basis: the files read at HEAD and the 48 human-tier files `git grep` finds
  naming `mem-region`, of which those eight state live state. **Check:** the file
  absent; `git grep 'memory/mem-region' -- lib prog tools` empty; Phase 58 green at 62
  rows; the compiler self-compile `cmp`-equal to the promoted binary, since no closure
  file changes.
- **Related:** [[arcs/memory-discipline-arc]], [[banks/memory]], [[memory-model]],
  `memory-discipline/M2` (`E82`), `M5` (`E85`), `M8` (`E259`), `M9` (`E258`),
  `substrate-floor/SU15` (`E22`), `SU16` (`E41`), `concurrency/CC4`,
  `crypto-primitives/K20`, [[records/author-calls]] `:88`, `:119`, `:749`.
