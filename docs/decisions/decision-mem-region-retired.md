---
node: decision-mem-region-retired
layer: decision
related: [arcs/parts/memory-discipline-M6, arcs/memory-discipline-arc, arcs/substrate-floor-arc, decisions/decision-memory-clause-words, decisions/decision-primitive-with-consumer, banks/memory, memory-model, status-ledger, records/author-calls]
status: settled
updated: 2026-11-18
---

# Decision: `lib/memory/mem-region.chiral` is retired with its fixture and gate row

Derived 2026-11-18 under `.planning/protocol/reconcile.md`, verdict `DISSOLVED`,
for the call at `records/author-calls.md:764`, opened 2026-11-07 from
`docs/arcs/parts/memory-discipline-M6.md` §5 question 2. Every citation was read
against the tree at `d929df7e`. The adversarial check
`.planning/protocol/reconcile.md:146-151` requires ran 2026-11-18 at `dc830258`
and held, with corrections applied in place (§7). The author keeps a veto.

## 0. The fork

`lib/memory/mem-region.chiral` is a bump cursor over a linear `(Pool n)`, the
`BumpArena` with a caller-supplied capacity `cap` and a `used` count (`:23-24`).
Nothing in `lib` or `prog` imports it. One fixture imports it and calls nothing
(`tools/test/samples/e39/c19_mem_region.prog:5`), judged as Phase 58 row C19
(`prog/gate-effect-row.chiral:252`). The question: whether the module is deleted,
or kept at SEEDED with a written reason.

| | option |
|---|---|
| (A) | reach it: wire it into a consumer (`memory-discipline-M6.md` Shape A) |
| (B) | keep it SEEDED with a written reason, the header's false claim corrected (Shape B) |
| (C) | retire it: delete the module, the fixture, the gate row and its corpus record, and repoint the one tool citation (Shape C) |
| (D) | reshape it: a packer that reads its bound from the pool cell, renamed and aimed at the shared span (Shape D) |
| (E) | leave it as it stands, zero importers and no reason written |
| (F) | fold the disposition into `E22`'s rewrite, since `E22`'s old SPEC Tier 1 refactored this module |
| (G) | move it out of `lib/` into an example or a demo root |
| (H) | make it a third `Alloc` instance so the memory clause can select it the way it selects `alloc-fixed` |
| (I) | retype it so the bound is one binder at quantity ω, both index and value, the form `pool-create` takes (`lib/ports/pool.port:26`) and the author ruled for the round count (`records/author-calls.md:671`), so `cap` goes; then keep it SEEDED or reach it; added by the check (§7) |
| (J) | keep it as the base and the runtime fallback of `E41`'s typed region layer (`docs/elements/specs/E41-region-types-SPEC.md:23-25`, `:93-104`), an element `:761` keeps; added by the check (§7) |

(E) to (H) were written down nowhere before this run, and (I) and (J) nowhere
before its check.

**No author word covers `mem-region`.** The register row cited
`docs/definitions/open-edges.md:711-719` for "kept for a future program to
choose". That span is the author's decision on `lib/memory/alloc-fixed.chiral`:
"the two allocators exist so a future metis program can take `alloc-fixed` or
`alloc-growing` as it needs" (`:713-715`), and the commit that wrote it scopes the
keep to `alloc-fixed` (`36190906`). Its subject is the two `Alloc` instances, and
`mem-region` is neither. A search of `records/author-calls.md`, `docs/decisions/`,
`docs/definitions/open-edges.md` and `.planning/DISPATCH-QUEUE.md` for
`mem-region` found no author ruling on it, so the call is open and this run takes
it. Two ruled rows name the module and rule something else (added by the check,
§7). `records/author-calls.md:119` homes the region class on the
memory-discipline arc and says that arc holds `M6`; its subject is the owner, and
`M6` stays that arc's under every option here. `:761` gives `E22` to `M12` and
keeps offsets and bounds with `E41`; its subject is the two numbers, and it says
nothing of the module `E41`'s SPEC builds over, which is (J).

**The call is in none of the author-only kinds** (`reconcile.md:41-46`): it sets no
goal, no bar, reopens no settled decision, and moves nothing in or out of scope.

## 1. The ground

- **P4.** "Do not enforce good behavior by listing the bad and forbidding it"
  (`PRINCIPLES.md:126`); the well-behaved shape is the cheap default.
- **P5.** "A single source of truth is right when the thing is provable"
  (`PRINCIPLES.md:155-157`); T1's catch, "the writers must be independent, not
  just the copies" (`:173`).
- **P6.** "every rule, tool and check must earn its keep, and one that does not
  is cut" (`PRINCIPLES.md:223-224`); "Every claim carries its state" (`:236`).
- **SEEDED.** Code exists and nothing reaches it (`docs/definitions/status-ledger.md:155`).
  The rung is honest only with a true reason beside it, which is what the row asks
  for.
- **Primitive with consumer**, decided by the author 2026-09-10: "A primitive
  minted alone, with no named consumer" is rejected, and "The answer is to name the
  consumer" (`docs/decisions/decision-primitive-with-consumer.md:100-102`).
- **`records/author-calls.md:761`**, ruled 2026-11-17: `E22` becomes the
  region-types element, its SPEC rewritten from `memory-discipline/M12`'s design,
  its allocator half pointed to `E82` and `E83`. `M12` is region polymorphism over
  the value-cell heap (`docs/arcs/memory-discipline-arc.md:206`).
- **`decision-memory-clause-words`**, settled 2026-11-18: `region` leaves the
  memory clause, and the clause's words are the closed sum `MemDisc` of `growing`
  and `fixed` (`docs/decisions/decision-memory-clause-words.md:21`, §4).
- **Proper or not at all** (`reconcile.md:102-124`).

## 2. The measurements

- Taken 2026-11-18 at `d929df7e`: `git grep -n mem-region -- lib prog tools`
  prints four lines in three files, the gate row (`prog/gate-effect-row.chiral:252`), the fixture
  (`tools/test/samples/e39/c19_mem_region.prog:1`, `:5`) and a gap row in
  `tools/xlat/xlat.sh:54` that cites `mem-region.chiral:31` as indexed data with no
  function fields that lowers. `tools/test/samples/e39/corpus.tsv:31` records the
  fixture's compile, which Phase 58 compares on every run (`tools/test/effect-row.sh`
  header).
- The same idiom, indexed data with no function field, stands at
  `lib/ports/pool.port:15`, `(data PoolR ((n I64)) (pool-r (1 pool (Pool n)) (1 fd Fd)))`,
  inside every program that opens a pool.
- From the design, taken at `416850ec` (`memory-discipline-M6.md:56-61`): P1 the
  module works as written; P3 a 64-byte pool opened at `cap` 4096 type-checks,
  `mem-alloc` admits a 100-byte stow, and `pool-write`'s own bound refuses it with
  exit 234 and no message; P4 1,000 stows of 8 bytes cost 112 B of value arena per
  stow, never reclaimed. `region-close` is `pool-close` on the field
  (`lib/memory/mem-region.chiral:74-75`).
- The consumer search (`memory-discipline-M6.md:84-95`) found every candidate
  served by `E82`, `E259` or the raw `Pool`, and named none for a bump cursor over
  a byte `Pool`.

## 3. Eliminations

| option | removed by |
|---|---|
| (A) | **No consumer to wire into.** The consumer search named none (§2): every candidate is served by `E82`, `E259` or the raw `Pool` (`memory-discipline-M6.md:84-95`), so reaching the module means writing a consumer for it, the invented consumer **primitive with consumer** (`decision-primitive-with-consumer.md:100-102`) answers by naming a real one. P4's 112 B per stow is a cost fact beside this and removes nothing (corrected by the check, §7) |
| (B) | **No true reason survives**, and a SEEDED row with a false or empty reason is a claim without its state, against **P6** (`PRINCIPLES.md:236`). The five reasons the tree offers each measure empty; the check found the fifth, (J)'s (§7). *A future program selects it*: the author's keep for `alloc-fixed` rests on the `Alloc` interface and a clause word that selects the instance (`open-edges.md:713-715`; `decision-memory-clause-words.md:21`); `mem-region` is no `Alloc` instance, and its one selector, `(memory region)`, leaves the clause under the settled decision. *`E22`'s Tier 1 target*: `:761` rewrites `E22` as region polymorphism over the value-cell heap, and a byte `Pool` cursor is outside it. *The indexed-data idiom `xlat.sh:54` cites*: `pool.port:15` carries it (§2). *The only reclamation discipline in the tree*: its one act of reclamation is the `pool-close` a raw `Pool`'s holder already calls (§2). **P5** (`PRINCIPLES.md:155-157`, `:173`) removes the shape as well: `cap` is a second copy of the size the pool cell holds, written by the same caller and never compared with that size, so P3's disagreement passes the check and surfaces as an unexplained exit 234. The tree measured the same defect once before: a quantity-0 index with a separate witness carries no tie to it, and the author ruled one binder that is both index and value (`records/crypto-primitives.md:151-152`, `records/author-calls.md:671`). A comment edit leaves that shape in the library for the next writer to copy |
| (D) | **Primitive with consumer** (`:100-102`): a new packer with no named consumer. `concurrency/CC4` asks for a typestate on the pool and `native-window/W5` for a lowering, and neither asks for a cursor inside the shared span (`memory-discipline-M6.md:89`) |
| (E) | **P6** (`PRINCIPLES.md:236`): an unexplained zero-importer module states nothing about why it stands, the defect `open-edges.md:716-718` names for `alloc-fixed`. The roster row (`docs/arcs/memory-discipline-arc.md:105`) is no standing constraint under `reconcile.md:62-65`, and it would exclude (C) as well, so it removes nothing here (corrected by the check, §7) |
| (F) | **`records/author-calls.md:761`**: the rewritten `E22` is region polymorphism over the value-cell heap and its allocator half goes to `E82` and `E83`, so a byte `Pool` cursor is no part of its scope and the deletion would ride an unrelated element. **Proper or not at all** (`reconcile.md:119-124`): it holds the disposition behind an unsized rewrite with the module standing meanwhile, the interim the rule keeps off the list |
| (G) | (B)'s defects with a different directory. A demo root that called it would be (A)'s invented consumer, and one that only imported it would be C19 again |
| (H) | **`decision-memory-clause-words`** (`:21`, §4): the slot takes the closed sum of `growing` and `fixed`, and a third word reopens a settled note. **Primitive with consumer**: no program asks for a value heap inside a `memfd`. `Alloc` hands out value cells, and `mem-region` packs bytes, so the instance would be a new allocator under an old name, (D) again |
| (I) | **Primitive with consumer** (`:100-102`): the retype answers **P5** and leaves the module with no consumer and no reason, so it falls again as (A) if reached and as (B) if kept. It is (D) without the rename. Added and removed by the check |
| (J) | **`E41`'s SPEC replaces what it would build over.** Its typed layer "erases `cap` into the type and turns `used` into the refined cursor" (`E41-region-types-SPEC.md:52-55`), so it keeps neither of the module's fields. What it keeps is the runtime fallback for a span it cannot decide (`:102-104`), and that fallback is `pool-write`'s own bound (`lib/lowering/tal/sys.chiral:1226`), which `mem-alloc`'s branch only precedes with a message and a halt (`memory-discipline-M6.md:72-76`); **P5** (`PRINCIPLES.md:155-157`) removes a second check that restates it from an untied witness. The SPEC is NEEDS-REPLAN (`:13-16`), its steps written when the module was the built region discipline, and `:761` names no module. Keeping the module for that replan holds the disposition behind an unsized replan, (F)'s defect under **proper or not at all** (`reconcile.md:119-124`). Added and removed by the check |

**C19 goes with the module.** The register row recommended moving C19 to another
fixture. Its meaning is "a root importing memory/mem-region compiles after the
rename" (`prog/gate-effect-row.chiral:252`), the rename of `E39`'s
`Region` to `BumpArena` (`docs/elements/specs/E39-effect-row-SPEC.md:168-177`). With
the module gone the row has no subject, and a row kept on another fixture would
judge a claim about nothing, which **P6** (`PRINCIPLES.md:223-224`) cuts. The
corpus line `corpus.tsv:31` goes with it and the build re-records the file with
`effect-row.sh --record`.

## 4. The surviving option, (C)

Delete `lib/memory/mem-region.chiral`, `tools/test/samples/e39/c19_mem_region.prog`,
the C19 row at `prog/gate-effect-row.chiral:252` and `corpus.tsv:31`, and repoint
`tools/xlat/xlat.sh:54` to `lib/ports/pool.port:15`.

| test | (C) |
|---|---|
| P4, `PRINCIPLES.md:126` | the bounded shape is the default with no opt-in: `pool-write` bounds every write, and the library offers no second, weaker check for a writer to copy. Each consumer's path is one already built: `E82` for value cells, `E259` for bytes in place, the raw `Pool` for a span that nests in no scope |
| P5, `:155-157` | the pool's size lives once, in the pool cell, and `pool-write` bounds every write against it |
| P6, `:223-224`, `:236` | no module, check or gate row stands without a consumer, and no SEEDED row carries a reason that is false |
| primitive with consumer, `decision-primitive-with-consumer.md:100-102` | nothing kept alone; a future packer over a shared span is written with the row that needs it, as a pair |
| `records/author-calls.md:761` | `E22`'s rewrite starts from `M12` with no stale target |
| `decision-memory-clause-words` | no clause word names the module, so nothing in that note moves (its §6 states the two calls independent) |
| proper or not at all, `reconcile.md:102-117` | complete as it stands; nothing in it stands in for something later |

**Measured cost, from the design** (`memory-discipline-M6.md:215-221`): three code
files and about 85 lines removed, one gate row (Phase 58 goes down by one row), no
compiler byte moved, since the module sits outside the compiler's closure.

## 5. Precedent

FD-48 (`records/findings.md:976`) pins the Zig language reference (`ZIGLANGREF`,
pinned at `:1024`, read at `:984`).
Zig keeps a fixed-buffer bump allocator in its standard library and gives the
choice to callers: "Are you making a library? In this case, best to accept an
Allocator as a parameter and allow your library's users to decide what allocator
to use" (`ZIGLANGREF:13278-13279`), and "Is the maximum number of bytes that you
will need bounded by a number known at comptime? In this case, use
std.heap.FixedBufferAllocator" (`:13288-13289`). Two things in it bear on (B).

- **The keep assumes an outside population of callers who choose.** Under
  `docs/decisions/decision-scope.md:29-30` the track is self-hosting and no such
  population is in scope. Where this tree keeps a choice for a future program, it
  keeps it the way Zig does, behind one interface with the clause selecting the
  instance: `alloc-fixed` beside `alloc-growing` under `Alloc`, by the author's
  decision. `mem-region` sits outside that interface, so the precedent supports
  the route the tree already has and leaves (B) where §3 put it.
- **The bound is read off the buffer.** `FixedBufferAllocator.init(&buffer)`
  (`ZIGLANGREF:13243`) takes the buffer itself, so no second witness exists to
  disagree. The published shape refuses `mem-region`'s caller-supplied `cap`, P5's
  reading in §3.

FD-145 (`records/findings.md:4708`) pins Zig's arena per analysis unit with
survivors written to a longer-lived allocator by name, which is `E82`'s scope
reset and the raw `Pool`'s route, and says nothing for a cursor kept unconsumed.
The verdict's eliminations rest on the principles, the settled decisions and §2;
the sources revive no option.

## 6. Consequences and what it leaves open

- **`memory-discipline/M6` §5 question 2 resolves to Shape C** once the check
  holds, and the design's mint packet (`memory-discipline-M6.md:198-222`) applies,
  with two corrections: `corpus.tsv:31` is deleted and re-recorded, and C19 is
  deleted with no replacement fixture.
- **No code moved in this run.** The build follows the mint.
- **Docs that state the module as live** move with the build: the design's list
  (`memory-discipline-M6.md:148-152`), with `status-ledger.md` now at `:247`, plus
  `docs/definitions/bug-classes.md:53` and `:188`, and `.planning/CRYPTO-MODEL.md:99`
  and `:491`, which name the module as the idiom in use. Specs, designs, records and
  examples keep their citations as of their commits.
- **Owed elsewhere, untouched here:** the memory-discipline arc's requirement 3 and
  `M6`'s row sentence (`docs/arcs/memory-discipline-arc.md:76`, `:105`), with its
  prose at `:45`, `:50` and `:117`, its arc revisit's; `substrate-floor/S6` and
  `SU16`'s named branch at `mem-region.chiral:41`
  (`docs/arcs/substrate-floor-arc.md:90`, `:200`), which keep their class;
  `docs/arcs/key-custody-arc.md:120`, which reads the module as reached by nothing,
  its own arc's; `E22`'s SPEC, rewritten under `:761`; `E41`'s SPEC, whose Steps 2
  and 3 target the module (`E41-region-types-SPEC.md:93-104`), its replan's
  (`:13-16`). A reconcile run writes no roster row.
- **`records/author-calls.md:749` is unaffected.** Under either answer to the
  per-object free, a span that nests in no scope keeps the raw `Pool`
  (`memory-discipline-M6.md` §5 question 6).
- **The author's veto.** A veto makes `records/author-calls.md:764` `ruled` for the
  author's answer and this note `superseded` (`reconcile.md:152-154`).

## 7. The adversarial check

Run 2026-11-18 at `dc830258` under `.planning/protocol/reconcile.md:146-151`, on
this note and `records/author-calls.md:764`. Every citation was re-read against
the tree. Verdict: **HOLDS**. No eliminated option revived; two options nobody had
listed, (I) and (J), were tested and removed (§3), and the corrections below are
applied in place.

**The four attacks.**

- *A principle read too strongly.* (A)'s removal leaned on P4 for cost; P4's
  predicate is the bounded shape as the default (`PRINCIPLES.md:126-128`), and a
  112 B figure tests no safety claim. (A) stands on the empty consumer search
  alone, and §4's P4 row now tests the predicate. P5 held: the pool size has one
  holder the write path consults, and `cap` is neither that single source nor a
  T1 copy, since its writer is the caller who also chose the pool (`:173`). The
  tree's own ruling on the round count (`records/author-calls.md:671`) answered
  the same untied witness the same way.
- *A constraint that does not say what the note claims.* (E)'s removal cited the
  roster row, which is no standing constraint under `reconcile.md:62-65` and
  excludes (C) as well; (E) falls on P6 alone. `open-edges.md:711-719`,
  `:761`, `decision-memory-clause-words` and `decision-primitive-with-consumer`
  say what the note says. The roster row and requirement 3 ask for reached or
  SEEDED and so read against (C) as written; their rewrite is the arc revisit's
  (§6), and `M6.md:192` deferred it there before this run.
- *A source whose assumption chirality refuses.* Zig's caller-chooses keep
  assumes an outside population of callers, refused by `decision-scope.md:29-30`,
  as §5 says. No source carries an elimination, so none can revive one.
- *An option nobody listed.* (I), the bound as one binder at quantity ω, fixes
  P5's defect and leaves the module without a consumer. (J), the module kept as
  `E41`'s base and fallback, is the reason §3's (B) had missed: `E41`'s SPEC names
  the module at `:23-25` and `:93-104`, and `:761` keeps `E41`. Its typed layer
  replaces both fields, its fallback is `pool-write`'s bound, and its replan is
  owed, so (J) falls as (F) did.

**No author word covers `mem-region`.** `records/author-calls.md`, `docs/decisions/`,
`docs/definitions/open-edges.md` and `.planning/DISPATCH-QUEUE.md` were searched
for `mem-region`, `BumpArena` and "bump arena". `:119` and `:761` name the module
or its element and rule ownership and numbering (§0); `:745` names the module in
session text; `:370` is session prose; `DISPATCH-QUEUE.md:1472` routes the call
here and quotes no author.

**Corrections applied.**

- §0: (I) and (J) added; `:119` and `:761` scoped.
- §2: the grep prints four lines in three files; `region-close`'s citation names
  `mem-region.chiral:74-75`, which the bare `:74-75` beside the design's span
  misdirected.
- §3: (A) rests on the consumer search; (B) gains the fifth reason and the
  `:671` precedent, and `cap` is "never compared with that size" where it read
  "compared with nothing", since `mem-alloc` compares it with the cursor; (E)
  rests on P6 alone; (I) and (J) rows added.
- §4: the P4 row tests P4's predicate.
- §5: FD-48 sits at `records/findings.md:976`; `:984` is where it reads the pin.
- §6: `.planning/CRYPTO-MODEL.md:99`, `docs/arcs/key-custody-arc.md:120`, the
  memory-discipline arc's prose and `E41`'s SPEC added to what moves or is owed.
- Drift noted, nothing here leaning on it: the design's `sys.chiral` lines for
  the pool's bound (`memory-discipline-M6.md:72-73`) now sit at
  `lib/lowering/tal/sys.chiral:1226`, and its `status-ledger.md:241` at `:247`.
