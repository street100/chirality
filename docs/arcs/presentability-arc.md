---
node: arc-presentability
layer: navigation
related: [arcs/README, goals/presentability, goals/presentability, arcs/binary-split-arc, records/baseline-alignment, index]
status: current
updated: 2026-09-04
---

# Arc: presentability and documentation

- goal: [[goals/presentability]]
- reserved element block: **none**. Rows carry arc-local ids `D1` and up, per
  [[decisions/decision-work-ids]], and map to `unminted` until a block exists.
- checklist: [[records/baseline-alignment]], the rows in the reader-facing spine
- sibling arcs under the same goal: [[arcs/baseline-alignment-arc]], [[arcs/binary-split-arc]]

## What this arc is

The reader-facing surface, aimed at someone outside the project: `README.md`,
`MAP.md`, `CONTENTS.md`, `PRINCIPLES.md`, `docs/index.md`, and the doc tier those
four point into.

It is not the claim-fixing arc. [[arcs/baseline-alignment-arc]] establishes
whether a claim is true; this arc decides whether a stranger can find it, read it
and act on it. Where the two meet, baseline-alignment moves first — presenting a
false claim more clearly is a worse outcome than the present state.

## REQUIREMENTS

Each is checkable, per [[arcs/README]]. A requirement with no way to observe it
is a wish.

1. **Fresh-clone build.** The BUILD RULE in `CLAUDE.md` runs end to end from a
   clean clone and the byte-compare holds. Observed by running it.
2. **No reader-facing claim is false.** Every `BA-` row whose `claim:` cites
   `README.md`, `MAP.md`, `CONTENTS.md`, `PRINCIPLES.md` or `docs/index.md` is
   `FIXED`, `ACCEPTED` or `RETIRED`. Observed by reading the checklist. Open
   today: BA-30, BA-31, BA-36, and BA-24's `PRINCIPLES.md` half.
3. **Every number in the spine is current or dated.** A count with no date is a
   claim about now. Observed by grep for bare figures.
4. **No spine document cites a path or command that does not exist.**
   `chirality verify` was cited 14 times on 2026-09-01 and does not exist
   (BA-31). Observed by `ledger-lint` checks A and G. Check A reads 0 on
   2026-09-04 and BA-23's resolver defect stands under it; check G reports 74.
5. **The doc roles in `MAP.md` match the tree.** `MAP.md` sorts docs by role;
   `goals/`, `arcs/` and the records tier are new roles and are not in it.
   Observed by comparing the list to `ls docs/`.
6. **A tool binary carries only what the tool needs.** Delegated to
   [[arcs/binary-split-arc]]; listed here because it is a requirement of the
   goal, and an evaluator who measures a 780 KB text tool draws a conclusion
   about the architecture.

## Roster

Eight rows, each serving a numbered requirement. `D7` and `D8` were opened
2026-10-01 from two [[bug-classes]] obligations that name this goal.

| row | what | group | kind | origin | req | state | element |
|---|---|---|---|---|---|---|---|
| `presentability/D1` | reconcile the spine against the open problem rows in requirement 2 | claims | decision | new | 2 | open | `unminted` |
| `presentability/D2` | `MAP.md` doc-role table gains `goals/`, `arcs/`, records | roles | decision | new | 5 | open | `unminted` |
| `presentability/D3` | retire or build `chirality verify` and its 14 citations | claims | tool | new | 4 | open | `unminted` |
| `presentability/D4` | `PRINCIPLES.md` P1 gains an honest limit. It is the broadest claim in the file and the only one without one | claims | decision | new | 2 | open | `unminted` |
| `presentability/D5` | P5's present tense: "a split value whose only exit is a guarded combine-process" reads as built, and `records/conformance-map.md` calls it vapor beyond the seed. Either the tense moves or the limit is written | claims | decision | new | 2 | open | `unminted` |
| `presentability/D6` | P3's limit says the membrane's inward reach is open and [[open-edges]] records it largely answered. Two tracked documents disagree about the same claim | claims | decision | new | 2 | open | `unminted` |
| `presentability/D7` | verb honesty, [[bug-classes]] P5.f: every row of [[bug-classes]] and [[status-ledger]] that claims a property names its rung, and no row files a detector, a mechanism that notices a drift after it happens, as prevention. `PRINCIPLES.md:159-162` states the downgrade, and no row or check holds the two tables to it | claims | law | new | 2 | open | `unminted` |
| `presentability/D8` | tense honesty, [[bug-classes]] DP.b: every design note whose subject sits below IMPLEMENTED in [[status-ledger]] carries the status banner `docs/definitions/status-ledger.md:121-129` says the notes carry, or its tense moves. `D5` is the instance in `PRINCIPLES.md` | claims | law | new | 2 | open | `unminted` |

### Coverage

⚑ **Requirements 1 and 3 are served by no row**, enumerated as `GAP-09` (the
fresh-clone build running end to end) and `GAP-10` (every number in the spine
current or dated). Requirement 6 is delegated to [[arcs/binary-split-arc]] row `B5`, whose `req`
cell names `presentability/req6` so the delegation is checkable.

Requirements 2, 4 and 5 are served: 2 by D1, D4, D5, D6, D7 and D8; 4 by D3;
5 by D2. Every row serves one, and every `origin` is `new`.

⚑ Requirement 2's observation reads the `BA-` rows that cite the five spine
documents. `D7` and `D8` reach [[bug-classes]], [[status-ledger]] and the design
notes, the doc tier the spine points into, so until §5 widens that observation
each row is observed by its own census. Measured 2026-10-01.

`D4`, `D5` and `D6` were opened 2026-09-06. All three stood in
[[records/author-calls]] as separate rows about `PRINCIPLES.md` claims that are
unmeasured, present-tense for something unbuilt, or contradicted by another
tracked document. That is requirement 2 exactly, "no reader-facing claim is
false", and it needed rows rather than rulings.

No element number is minted. This arc has no reserved block, and the deferral
rule in [[working-discipline]] forbids naming an element that does not exist. An
arc with no block gets one from the author.

## Resume state

### 2026-10-01: queue FE12, coverage U4, P5.f and DP.b, BA-47

Verdict RESCOPE: `D7` and `D8` opened, both `open`.

| item | disposition | where |
|---|---|---|
| FE12, `ledger-lint` AI dates rows by graft commits in a shallow clone | (c) | [[arcs/baseline-alignment-arc]] requirement 4, `AL9`'s class, which names no instance. Check P of the same tool went there as U2 |
| U4, `prose-lint --regress` as an L3 gate | (d) | no goal condition holds prose quality, and §5 is at the cap of six |
| P5.f, detection never filed as prevention, each row names its rung | (b) `D7` | requirement 2 |
| DP.b, a note's tense matches its build status | (b) `D8` | requirement 2. `D5` is its `PRINCIPLES.md` instance |

**FE12.** `tools/ledger-lint/ledger-lint.py:2373-2374` dates a file by `git log
-1 --format=%cs`. The 50-commit clone of
`.planning/archive/enforcement-2026-10-01/orientation-2faa028.md:261` put 157 of
232 AI findings on files whose only visible commit is the graft `8ee3627`. This
clone is full, `git rev-parse --is-shallow-repository` reads `false` over 1,251
commits, so the effect cannot be reproduced here. No requirement of this arc holds
`ledger-lint`'s own verdicts; requirement 4 reads checks A and G as observers.
`enforcement/N36` and [[goals/enforcement]] condition 4 quantify over a suite
phase's verdict, and no script under `tools/test/` runs `ledger-lint`. Its exit is
the observation of [[goals/presentability]] condition 1, which `AL9` rosters.
`records/author-calls.md:553`, opened from `N36`, asks whether a verdict may
depend on git history. AI's subject is history, so a hash pin cannot apply, and
its one shape is the named refusal on a shallow clone that
`.planning/archive/enforcement-2026-10-01/cascade-D-apparatus.md:13` measured.

**U4.** `.planning/protocol/tone.md:132-133` records `--regress` unwired, and
[[verification-coverage]] V1 measured it at exit 1 with 140 files worse.
Condition 1 reads claim truth and gate honesty; `prose-lint` sorts tics. The
gate also needs U3's commit trigger, which has no home. The question for the
author: does a goal hold prose quality as a done-condition, and if it is this
one, which requirement does it replace or merge with?

**Next.** `element-design` on `D7`. Its subject is two tables and its census is
mechanical. `D8` follows, with `D5` as its spine instance.

### Before 2026-10-01

⚑ **2026-09-06: `D4`, `D5` and `D6` opened**, carrying the three `PRINCIPLES.md` claims that stood as author calls: P1's missing honest limit, P5's present tense over something the conformance map calls vapor, and P3's limit contradicting `open-edges`.
**Where a session picks up.** Requirement 2, and specifically the `PRINCIPLES.md`
half of BA-24. `PRINCIPLES.md:62` says "One atom with no exemptions" and `:89`
says "the port-check is the type-check"; a pure `->` function performs a syscall
and is accepted. `README.md`, [[status-ledger]] and `docs/banks/effect-and-alarm`
all disclose this accurately; the spine's most-read document is the one that does
not.

**What blocks it.** Nothing mechanical. It is a wording decision about a
principle, so it may want a `docs/decisions/` note first: whether §3 states an
enforced property or an intended one, and how it says which.

[[records/baseline-alignment]] holds 44 rows, 34 open, measured 2026-09-04. It
held 36 rows with 27 open on 2026-09-01. Four cite the spine
directly: BA-24
(`PRINCIPLES.md`), BA-30 (`MAP.md:5`, `:37-40`), BA-31 (`docs/banks/profile.md`
and `docs/definitions/testing-floors.md`), BA-36 (`README.md:63`, `CLAUDE.md`).

## Working queues, and why there are two of them

Both are author directives opened 2026-08-31, and they are deliberately kept
apart from each other and from this file. Both are tracked, with the rest of
`.planning/`, since 2026-09-01 (`docs/decisions/decision-ai-tier.md`); `git
ls-files .planning` returned 145 files on 2026-09-04. **The fresh-clone argument
this paragraph used to carry is retired.** What stands in its place is the tier
split: `docs/` and `records/` are written for a human reader and the queues are
written for a session, so a finding a second reader needs goes to `records/`.
`records/baseline-alignment.md` BA-44 holds the measurement.

| file | what it does | what it is not |
|---|---|---|
| `.planning/DOC-AUDIT-QUEUE.md` | per-document audit against the authority gradient: build-state truth, line-evidence truth, settled-decision conformance, graph integrity, refraction honesty, plus goal / limits / structure | not a prose pass |
| `.planning/DOC-CLEANUP-PASS.md` | cut dead references, cut excess, de-complicate the prose, gated on `tools/prose-lint/prose-lint.sh --regress` | not a claim check |

Both run **serial, one document and one agent at a time**, by standing user
directive.

Two facts from those queues that a reader of this arc needs, repeated here
because the queues are the session tier and a reader handed `docs/` never opens
them:

- **Deferred is not deleted.** The ownership-and-trust track documents stay and
  their content stays. They are only required to be honestly marked unbuilt. See
  [[goals/ownership-and-trust]].
- **The two bootstrap documents are an unresolved author call.**
  [[bootstrap]] is the re-bootstrap climb with its four stages and gates;
  [[bootstrap-sequence]] is a foundation note. Both landed in `definitions/` from
  different places in the old tree. Whether they are one concept or two has not
  been decided, and auditing either is worthless until it is. This is a
  requirement-4 item that no element covers.

## Scope

[[goals/presentability]]'s outside-reader criteria cannot be finished from inside
the repo. This arc holds the part that can be: making the documents true,
findable and consistent.

## Roster, row added 2026-11-18

One row, opened by the minor-hole triage of `records/lenses/problems.md` for problem rows no roster row owned. Appended here so no cited line above moves.

| row | what | group | kind | origin | req | state | element |
|---|---|---|---|---|---|---|---|
| `presentability/D9` | the doc-tier sentences the problem lens measures wrong, each repaired, dated, or accepted as a limit row: the two E181 artifacts cite the deleted `HANDOFF-DIAGNOSTICS-ARC.md`, a record-do-not-chase case under `records/consolidation-handoff.md:159` (PRB-25); `docs/elements/README.md:16` and `docs/benchmarks/test-suite-wall-clock.md:11` cite `.gitignore:12` as excluding `.planning/` (PRB-32); the tree's only definition of `cascade` sits in the superseded C01 example while `docs/definitions/glossary.md:25` uses the word in another sense, owed a glossary entry in a live document (PRB-72); `docs/decisions/decision-primitive-with-consumer.md:127` reasons from the overturned one-arc rule, owed one `revisit` against the 2026-09-10 ruling (PRB-85); `docs/definitions/testing-floors.md:69` calls phase numbering a standing author call, ruled 2026-09-06 (PRB-93); the bank count is restated in four documents against the 20 rows of `docs/banks/INDEX.md`, each copy owed a pointer to INDEX in place of the figure (PRB-98). Owns PRB-25, PRB-32, PRB-72, PRB-85, PRB-93 and PRB-98; opened 2026-11-18 by the minor-hole triage | claims | decision | new | 2 | open | `unminted` |
