---
node: decision-memory-clause-words
layer: decision
related: [arcs/parts/memory-discipline-M5, arcs/parts/memory-discipline-M6, arcs/memory-discipline-arc, banks/profile, banks/memory, memory-model, design-principles, decision-profiles, decision-program-kinds, decision-scope, pattern-boundary-sums, records/author-calls]
status: settled
updated: 2026-11-18
---

# Decision: `linear` and `region` leave the memory clause, refused by its one unknown-word refusal

Derived 2026-11-18 under `.planning/protocol/reconcile.md`, verdict `DISSOLVED`,
for the call at `records/author-calls.md:763`, opened 2026-11-07 from
`docs/arcs/parts/memory-discipline-M5.md` §5 question 3. Every citation was read
against the tree at `6202b684`. The adversarial check
`.planning/protocol/reconcile.md:146-151` requires ran 2026-11-18 at `3ab4bbcb`
and held, with corrections applied (§7); the author keeps a veto.

## 0. The fork

`memory-discipline/M5` makes the `(memory …)` clause name the value heap's
allocator, `d` in a closed sum `MemDisc` of `growing` and `fixed`, checked at emit
against the compiler's instance (`memory-discipline-M5.md:128-144`, Shape A,
RESOLVED at `:183`). The parser admits two other words today,
`linear` and `region` (`lib/surface/parse.chiral:1036`), and neither selects
anything: probes Q1 to Q4 emit the same bytes with `(memory linear)`,
`(memory region)`, no clause and no profile, and Q5 composes a profile naming
each without a refusal (`memory-discipline-M5.md:71-81`). Seven places in code spell them:
`prog/demo/profile-tomodachi.chiral:38`, `prog/demo/profile-node-render.chiral:18`,
`tools/test/profile-target.sh:81-92` and `:137-139`, and a comment at
`lib/memory/mem-linear.chiral:9`. The docs spell them in more places, which §7
lists. The question: what the two words do once the clause selects the allocator.

| | option |
|---|---|
| (a) | refused, each word by its own message naming where the thing lives; the design's recommendation (`memory-discipline-M5.md:184`) |
| (a') | refused by the clause's one unknown-word refusal (`mf-memory-unknown`, `parse.chiral:834`, rendered at `:861`), which lists the words the slot takes |
| (b) | accepted, selecting nothing |
| (c1) | given a meaning as an alias of an allocator word, `linear` for `growing` |
| (c2) | given a meaning as a requirement that `lib/memory/mem-<d>.chiral` is in the composite's closure, the home the parser's comment names and nothing checks (`parse.chiral:1023-1024`, which still spells the path `lib/mem-<d>.chiral`, a file that no longer exists) |
| (c5) | `linear` and `region` kept as the two allocator words themselves, in place of `growing` and `fixed`; added by the check (§7) |
| (c3) | `linear` given a meaning as a requirement of static reclamation: no collector module in the closure |
| (c4) | `region` given a meaning as a requirement that the port set admit `scope` |
| (d) | accepted with a notice now, refused later |
| (a2) | refused, each word by its own message that names its home and that home's build state; added by the check (§7) |
| (e) | admitted by the parser as any symbol and refused at emit by Shape A's check when it differs from the compiler's instance; added by the check (§7) |

(a'), (c2), (c3), (c4) and (d) were written down nowhere before this run, and
(c5), (a2) and (e) nowhere before its check.

**(d) is refused at step 1.** It ships an interim that a later change replaces,
the improper split `.planning/protocol/reconcile.md:119-124` keeps off the
candidate list.

## 1. The ground

- **Regularity.** "things that look the same behave the same, and things that
  behave differently look different" (`docs/definitions/design-principles.md:22-24`),
  and the spine, "make chirality behave as it looks" (`:121`).
- **The profile's kind.** A profile is "a typed conformance contract that stages
  a [[banks/runtime]] … not a knob-set that configures one"
  (`docs/banks/profile.md:25-26`). The imports above it are the manifest
  (`lib/surface/parse.chiral:806-807`). Under the settled `.profile` kind the
  profile itself names "the modules it assembles"
  (`docs/decisions/decision-program-kinds.md:79`, `:85-89`); either way the
  module set is stated once.
- **P4.** "Do not enforce good behavior by listing the bad and forbidding it"
  (`PRINCIPLES.md:126`), and the well-behaved shape is the default.
- **P5's single source.** "A single source of truth is right when the thing is
  provable" (`PRINCIPLES.md:155-157`).
- **P6.** "every rule, tool and check must earn its keep, and one that does not
  is cut" (`PRINCIPLES.md:223-224`); "Every claim carries its state" (`:236`).
- **CI21**, the author's ruling of 2026-10-03 (`.planning/DISPATCH-QUEUE.md:629`):
  canonical reclamation is fully static, "with no runtime collector and no
  reference counts". Cited for reclamation alone.
- **Commitment 3.** A collector is a module "which a permissive profile may adopt
  by dropping linearity …, and whose absence other profiles state structurally",
  and "A profile therefore picks its memory discipline the way it picks any module
  set" (`docs/definitions/memory-model.md:57-62`).
- **Scope.** The track is self-hosting (`docs/decisions/decision-scope.md:29-30`).
- **The drift defect.** "A second statement of a rule drifts from the first"
  (`CLAUDE.md:8-10`).
- **H8.** A root whose profile omits `scope` is refused at emit when it opens one
  (`docs/elements/specs/E82-alloc-region-named-scope-reset-SPEC.md:496`, row H).
- **Boundary sums**, a standing author directive: a classification is parsed
  once into a closed sum at the boundary (`docs/definitions/pattern-boundary-sums.md:10-12`),
  the rule `parse.chiral:813-815` applies to the clause.
- **What the words already mean.** `linear` is use-once ownership, "the
  memory-safety backbone" (`docs/definitions/memory-model.md:52`); a region is
  `E82`'s scope and the region types of `E22` and `E41`.

## 2. The measurements

Taken 2026-11-18 at `6202b684`.

- `grep -n scope lib/ports/*.port` prints nothing. No port file declares `scope`;
  `E82` is DESIGNED with its SPEC audited (`memory-discipline-M5.md:59`), and
  `E85` does not wait for it (`:209-211`). A profile listing `scope` today is
  refused with `profile port scope is not a declared extern`, the form
  `tools/test/profile-target.sh:130` gates.
- `grep -rln mem-linear lib prog tools/test` prints one file,
  `prog/demo/profile-tomodachi.chiral`, whose line 36 names `lib/mem-linear` in a
  comment. The demo imports `demo/tomodachi` alone (`:13`), and no module imports
  `mem-linear` (`docs/definitions/status-ledger.md:247`). The demo writes its pool
  through the `pool-*` ports, which is all `mem-linear` names: the module "adds
  nothing over lib/ports.chiral" (`lib/memory/mem-linear.chiral:8-9`), and every
  `Pool` is linear by its type. Its `(memory linear)` points at a module its
  closure lacks and tells it apart from no program, and nothing noticed.
- `grep -rln '(memory linear)\|(memory region)'` over `lib`, `prog` and `tools`
  prints the four files of §0. Every spelling lies in this tree, and the `E85`
  build rewrites the demos and the Phase 4 rows (`memory-discipline-M5.md:230-236`).
  The docs' spellings are §7's.
- The canonical compiler imports `memory/alloc-growing`
  (`lib/lowering/x64/emit.chiral:4`), so Q1 and Q3 emitting the same bytes means
  `(memory linear)` and `(memory growing)` describe the same program.

## 3. Eliminations

| option | removed by |
|---|---|
| (b) | **Regularity** (`design-principles.md:22-24`, `:121`): the clause looks like a choice and chooses nothing, measured by Q1 to Q4, and Q5 composes two contradicting choices silently. **The profile's kind** (`profile.md:25-26`): a word that constrains nothing is neither a contract term nor a knob. The tomodachi demo's clause names a module its closure lacks and distinguishes the demo from no program, and the accepted word let it stand (§2). This is the spelling-check defect `records/gate-audit.md` GA-03 named for `(total)` (`memory-discipline-M5.md:83-86`). **P6** (`PRINCIPLES.md:223`): an accepted word that does nothing earns nothing |
| (c1) | **Regularity**: `linear` does not look like a heap that grows, and two spellings for one allocator make a reader learn which word is which. **P6**: the alias selects what `growing` already selects |
| (c2) | **P5** (`PRINCIPLES.md:155-157`): the imports are the manifest (`parse.chiral:806-807`), a fact the compiler holds exactly, so a clause restating one import is a second copy of a provable fact. Under the settled `.profile` kind the profile names its modules (`decision-program-kinds.md:79`, `:85-89`), and the clause would restate an entry of the profile's own list. **Regularity**: the slot would hold words of two kinds, an allocator instance and a library module, in one position. `region`'s module is the subject of `records/author-calls.md:764`, whose design recommends retiring it (`memory-discipline-M6.md:191`) |
| (c3) | **CI21** (`.planning/DISPATCH-QUEUE.md:629`): canonical reclamation has no runtime collector, so no module exists for the requirement to refuse and it fails on nothing in the tree, (b)'s defect again. **P5** and **commitment 3** (`memory-model.md:57-62`): a collector's absence is stated structurally, by the module set, which is the single source |
| (c4) | **P5**: H8 already admits or refuses `scope` through the port set (`E82` SPEC `:496`), so the clause would restate the port set. `scope` is declared nowhere today (§2) |
| (a) | **The homes it would name are owned elsewhere and moving.** `region`'s message would name `E82`'s `scope`, which no port file declares at `E85`'s build (§2), so it sends a writer to `profile port scope is not a declared extern`; a message naming an unbuilt crossing as the home states a built thing, against **P6**'s "every claim carries its state" (`PRINCIPLES.md:236`). Its other home, `mem-region`, is `:764`'s. `linear`'s home, `mem-linear`, has no importer. Each message is a second statement of where a thing lives that another row owns, the drift `CLAUDE.md:8-10` names. **No consumer after the build.** Every spelling is in this tree and the `E85` build rewrites it (§2), so afterwards the two arms serve only their own gate rows; **P6** (`PRINCIPLES.md:223`) cuts a rule that earns nothing. The convention of a removal message for a retired word serves source its authors cannot rewrite; under `decision-scope.md:29-30` no such corpus is in scope, so that assumption does not transfer |
| (c5) | **Regularity** (`design-principles.md:22-24`): `linear` already names use-once ownership (`memory-model.md:52`) and a region names `E82`'s scope and the `E22` and `E41` types; an allocator spelled with either word looks like a thing it does not do. Neither the growing heap nor the fixed arena is linear or a region in those senses. Added and removed by the check |
| (a2) | **Proper or not at all** (`reconcile.md:119-124`), at step 1: a message stating `region`'s home as unbuilt must be rewritten when `E82` lands, an interim that a later piece replaces. It also keeps (a)'s other defect, arms that serve only their own gate rows once the build rewrites the spellings (**P6**, `PRINCIPLES.md:223`). Added and removed by the check |
| (e) | **Boundary sums** (`pattern-boundary-sums.md:10-12`, `parse.chiral:813-815`): `d` is a which-of-N parsed once into `MemDisc` at the boundary; an unparsed symbol carried to emit is the string compared downstream the directive refuses. Added and removed by the check |

## 4. The surviving option, (a')

`linear` and `region` leave the clause's vocabulary. The clause's one
unknown-word refusal refuses them as it refuses `gc` today
(`tools/test/profile-target.sh:144-145`), and its message lists the words the slot
takes under Shape A, `growing` and `fixed`.

| test | (a') |
|---|---|
| regularity, `design-principles.md:22-24` | one slot, one refusal for every word outside it; each admitted word selects an `Alloc` instance |
| the profile's kind, `profile.md:25-26` | every word the clause admits is a contract term the emit check holds |
| P4, `PRINCIPLES.md:126` | the refusal is the closed sum's (`parse.chiral:813-815`), an allowlist; no word is listed to be forbidden. A writer who replaces an old `linear` with `growing` gets the bytes the old spelling got (§2) |
| P5, `:155-157` | linearity stays where the port set and the imports state it, once |
| P6, `:223`, `:236` | no arm without a consumer; the message names only words that exist |
| CI21 | reclamation is unchanged; the clause names an allocator and nothing about reclamation |
| commitment 3, `memory-model.md:62` | a profile picks its discipline by its module set and port set, which is where linearity and the scope reset already live |
| proper or not at all, `reconcile.md:102-117` | complete as it stands; nothing in it is replaced later |

## 5. Precedent

FD-145 §5 (`records/findings.md:4708`) pins MLKit's whole-program selection, a
flag on the invocation drawn from a closed set (`MDKITMAN:924-927`), which Shape A
follows. No pinned source speaks to retiring a word from such a set, and this
verdict leans on none: its eliminations rest on the principles and §2's
measurements. The one assumption a removal message carries, an outside corpus,
is refused by `decision-scope.md:29-30` whatever form a published system gives it.

## 6. Consequences and what it leaves open

- **`memory-discipline/M5` §5 question 3 resolves to (a')**, and the design's last
  NEEDS-AUTHOR closes once the check holds. Its recommendation (a) is superseded.
- **The message's noun is the SPEC's.** Today it reads "unknown memory discipline
  … (have linear, region)" (`parse.chiral:861`). Regularity asks that it name what
  the slot holds under Shape A, an allocator.
- **The build rewrites the seven spellings**: the two demos, the Phase 4 rows at
  `profile-target.sh:81-92` and `:137-139`, the comment at
  `lib/memory/mem-linear.chiral:9` and the tomodachi comment at `:35-37`, with
  [[banks/profile]] Shard E and [[banks/memory]] Shard 7 in the mint packet
  (`memory-discipline-M5.md:236-238`). This run edited none of them.
- **The docs that teach the two words move with the build.** Beyond the mint
  packet's doc homes, ten files state the clause as current: §7's list.
  Under doc-regularity (`design-principles.md:118-119`, the spine at `:121`) they
  are rewritten in the same change, and §3's "no consumer after the build" for (a)
  holds once they are. A stale doc is fixed in the doc; a per-word message written
  to catch its readers would stand in for that fix.
- **`records/author-calls.md:764` is independent.** Retiring `mem-region` or
  keeping it changes nothing here: under (a') no clause word names it.
- **The author's veto.** A veto makes `records/author-calls.md:763` `ruled` for
  the author's answer and this note `superseded`
  (`.planning/protocol/reconcile.md:152-154`).

## 7. The adversarial check

Run 2026-11-18 at `3ab4bbcb` under `.planning/protocol/reconcile.md:146-151`, on
this note and `records/author-calls.md:763`. Every citation was re-read against
the tree. Verdict: **HOLDS**. No eliminated option revived; three options nobody
had listed were tested and removed (§3), and the corrections below are applied
in place.

**The four attacks.**

- *A principle read too strongly.* (a)'s removal cited `CLAUDE.md:8-10`, which
  states the drift defect for that file's own doctrine; it carries no weight on
  a compiler message, and (a) does not rest on it. (a) falls on the state
  argument, whose state-carrying variant is (a2), an improper split, and on the
  consumer argument under P6. P6's "earn its keep" (`PRINCIPLES.md:223-224`)
  cites regularity as its source, which binds the language as well as the tree
  (the spine, `design-principles.md:121-122`).
- *A constraint that does not say what the note claims.* The tomodachi demo's
  clause was called a false claim; the demo writes the pool linearly through the
  ports, which is all `mem-linear` names (`mem-linear.chiral:8-9`). The clause
  constrains nothing, which strengthens (b)'s removal, and §2 and §3 now say so.
  CI21 (`.planning/DISPATCH-QUEUE.md:629`) is canonical reclamation, and a
  permissive profile may still adopt a collector (`memory-model.md:57-61`); (c3)
  falls on commitment 3's structural absence and P5, with CI21 showing it fails
  on nothing in the tree.
- *A source whose assumption chirality refuses.* None was missed. A removal
  message for a retired word assumes an outside corpus, refused by
  `decision-scope.md:29-30` (§5).
- *An option nobody listed.* (c5), the two words kept as the allocator words;
  (a2), per-word messages that carry the home's state; (e), any symbol admitted
  at parse and judged at emit. Each falls (§3).

**A standing constraint the run did not consult.** The settled
`decision-program-kinds.md:79`, `:85-89` gives the profile its module list. It
moves (c2)'s single source from the imports to that list and leaves the
elimination standing (§1, §3).

**Citation corrections.**

| was | is |
|---|---|
| `status-ledger.md:241`, as `mem-linear`'s zero importers | `:247`; line 241 is blank under the SEEDED heading, at `6202b684` as at `3ab4bbcb` |
| `parse.chiral:1023-1024` naming `lib/memory/mem-<d>.chiral` | the comment spells `lib/mem-<d>.chiral`, a path that no longer exists |
| `MDKITMAN:924-926` | `:924-927`; the sentence that says `-no_gc` disables tracing collection ends on 927 |
| "Seven places spell them" | seven places in code; the docs spell them as well, listed below |

Every other citation resolved to the text the note gives it:
`memory-discipline-M5.md:59`, `:71-81`, `:83-86`, `:128-144`, `:183`, `:184`,
`:209-211`, `:230-238`; `parse.chiral:806-807`, `:813-815`, `:834`, `:861`,
`:1036`; `design-principles.md:22-24`, `:121`; `profile.md:25-26`;
`PRINCIPLES.md:126`, `:155-157`, `:223-224`, `:236`; `DISPATCH-QUEUE.md:629`;
`memory-model.md:57-62`; `decision-scope.md:29-30`; `CLAUDE.md:8-10`; the `E82`
SPEC `:496`; `profile-target.sh:81-92`, `:130`, `:137-139`, `:144-145`;
`mem-linear.chiral:9`; `profile-tomodachi.chiral:13`, `:35-38`;
`profile-node-render.chiral:18`; `x64/emit.chiral:4`; `findings.md:4708`;
`memory-discipline-M6.md:191`; `records/author-calls.md:764`;
`reconcile.md:102-117`, `:119-124`, `:146-151`, `:152-154`. `grep -n scope
lib/ports/*.port` printed nothing and `grep -rln mem-linear lib prog tools/test`
printed the one demo, as §2 says.

**The docs that state the clause as current, outside the mint packet's homes.**
Measured 2026-11-18 with `grep -rn -e '(memory linear' -e '(memory region'` over
`docs`, `records`, `lib`, `prog` and `tools`. [[banks/profile]] `:39-40` (§1,
outside Shard E at `:159`); [[banks/memory]] `:49`, `:135-139`, `:153` (outside
Shard 7 at `:184`); `docs/definitions/bug-classes.md:53`, `:188`;
`docs/elements/catalog.md:307`; `docs/examples/E22-regions.md:24`;
`docs/examples/E41-region-types.md:30`; `docs/implementation/reg-disciplines.md:54`;
`docs/arcs/memory-discipline-arc.md:31`, `:44`; `docs/arcs/checker-core-arc.md:79`;
`records/conformance-map.md:151`. Designs and SPECs that record the clause as it
stood when they were written (`E22` SPEC `:56`, `E39` SPEC `:172`,
`crypto-primitives-K13.md:62`, `:154`, `crypto-primitives-K21.md:40-41`,
`enforcement-N25.md:791-793`, `memory-discipline-M6.md:51`, `:91`, `:193`) are
history and stay. §6 carries the sweep.
