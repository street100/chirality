---
node: decision-memory-clause-words
layer: decision
related: [arcs/parts/memory-discipline-M5, arcs/parts/memory-discipline-M6, arcs/memory-discipline-arc, banks/profile, banks/memory, memory-model, design-principles, decision-profiles, decision-scope, records/author-calls]
status: draft
updated: 2026-11-18
---

# Decision: `linear` and `region` leave the memory clause, refused by its one unknown-word refusal

Derived 2026-11-18 under `.planning/protocol/reconcile.md`, verdict `DISSOLVED`,
for the call at `records/author-calls.md:763`, opened 2026-11-07 from
`docs/arcs/parts/memory-discipline-M5.md` §5 question 3. Every citation was read
against the tree at `6202b684`. The note reads `draft` until the adversarial check
`.planning/protocol/reconcile.md:146-151` requires, owed as the next serial
dispatch; the author keeps a veto.

## 0. The fork

`memory-discipline/M5` makes the `(memory …)` clause name the value heap's
allocator, `d` in a closed sum `MemDisc` of `growing` and `fixed`, checked at emit
against the compiler's instance (`memory-discipline-M5.md:128-144`, Shape A,
RESOLVED at `:183`). The parser admits two other words today,
`linear` and `region` (`lib/surface/parse.chiral:1036`), and neither selects
anything: probes Q1 to Q4 emit the same bytes with `(memory linear)`,
`(memory region)`, no clause and no profile, and Q5 composes a profile naming
each without a refusal (`memory-discipline-M5.md:71-81`). Seven places spell them:
`prog/demo/profile-tomodachi.chiral:38`, `prog/demo/profile-node-render.chiral:18`,
`tools/test/profile-target.sh:81-92` and `:137-139`, and a comment at
`lib/memory/mem-linear.chiral:9`. The question: what the two words do once the
clause selects the allocator.

| | option |
|---|---|
| (a) | refused, each word by its own message naming where the thing lives; the design's recommendation (`memory-discipline-M5.md:184`) |
| (a') | refused by the clause's one unknown-word refusal (`mf-memory-unknown`, `parse.chiral:834`, rendered at `:861`), which lists the words the slot takes |
| (b) | accepted, selecting nothing |
| (c1) | given a meaning as an alias of an allocator word, `linear` for `growing` |
| (c2) | given a meaning as a requirement that `lib/memory/mem-<d>.chiral` is in the composite's closure, the home the parser's comment names and nothing checks (`parse.chiral:1023-1024`) |
| (c3) | `linear` given a meaning as a requirement of static reclamation: no collector module in the closure |
| (c4) | `region` given a meaning as a requirement that the port set admit `scope` |
| (d) | accepted with a notice now, refused later |

(a'), (c2), (c3), (c4) and (d) were written down nowhere before this run.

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
  (`lib/surface/parse.chiral:806-807`).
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
  `mem-linear` (`docs/definitions/status-ledger.md:241`). Its `(memory linear)`
  states a discipline its closure does not hold, and nothing noticed.
- `grep -rln '(memory linear)\|(memory region)'` over `lib`, `prog` and `tools`
  prints the four files of §0. Every spelling lies in this tree, and the `E85`
  build rewrites the demos and the Phase 4 rows (`memory-discipline-M5.md:230-236`).
- The canonical compiler imports `memory/alloc-growing`
  (`lib/lowering/x64/emit.chiral:4`), so Q1 and Q3 emitting the same bytes means
  `(memory linear)` and `(memory growing)` describe the same program.

## 3. Eliminations

| option | removed by |
|---|---|
| (b) | **Regularity** (`design-principles.md:22-24`, `:121`): the clause looks like a choice and chooses nothing, measured by Q1 to Q4, and Q5 composes two contradicting choices silently. **The profile's kind** (`profile.md:25-26`): a word that constrains nothing is neither a contract term nor a knob. The tomodachi demo's clause is a false claim the accepted word let stand (§2). This is the spelling-check defect `records/gate-audit.md` GA-03 named for `(total)` (`memory-discipline-M5.md:83-86`). **P6** (`PRINCIPLES.md:223`): an accepted word that does nothing earns nothing |
| (c1) | **Regularity**: `linear` does not look like a heap that grows, and two spellings for one allocator make a reader learn which word is which. **P6**: the alias selects what `growing` already selects |
| (c2) | **P5** (`PRINCIPLES.md:155-157`): the imports are the manifest (`parse.chiral:806-807`), a fact the compiler holds exactly, so a clause restating one import is a second copy of a provable fact. **Regularity**: the slot would hold words of two kinds, an allocator instance and a library module, in one position. `region`'s module is the subject of `records/author-calls.md:764`, whose design recommends retiring it (`memory-discipline-M6.md:191`) |
| (c3) | **CI21** (`.planning/DISPATCH-QUEUE.md:629`): canonical reclamation has no runtime collector, so no module exists for the requirement to refuse and it fails on nothing in the tree, (b)'s defect again. **P5** and **commitment 3** (`memory-model.md:57-62`): a collector's absence is stated structurally, by the module set, which is the single source |
| (c4) | **P5**: H8 already admits or refuses `scope` through the port set (`E82` SPEC `:496`), so the clause would restate the port set. `scope` is declared nowhere today (§2) |
| (a) | **The homes it would name are owned elsewhere and moving.** `region`'s message would name `E82`'s `scope`, which no port file declares at `E85`'s build (§2), so it sends a writer to `profile port scope is not a declared extern`; a message naming an unbuilt crossing as the home states a built thing, against **P6**'s "every claim carries its state" (`PRINCIPLES.md:236`). Its other home, `mem-region`, is `:764`'s. `linear`'s home, `mem-linear`, has no importer. Each message is a second statement of where a thing lives that another row owns, the drift `CLAUDE.md:8-10` names. **No consumer after the build.** Every spelling is in this tree and the `E85` build rewrites it (§2), so afterwards the two arms serve only their own gate rows; **P6** (`PRINCIPLES.md:223`) cuts a rule that earns nothing. The convention of a removal message for a retired word serves source its authors cannot rewrite; under `decision-scope.md:29-30` no such corpus is in scope, so that assumption does not transfer |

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
flag on the invocation drawn from a closed set (`MDKITMAN:924-926`), which Shape A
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
- **`records/author-calls.md:764` is independent.** Retiring `mem-region` or
  keeping it changes nothing here: under (a') no clause word names it.
- **The author's veto.** A veto makes `records/author-calls.md:763` `ruled` for
  the author's answer and this note `superseded`
  (`.planning/protocol/reconcile.md:152-154`).
