---
node: arc-ownership-and-trust
layer: navigation
related: [arcs/README, goals/ownership-and-trust, goals/independent-judgment, arcs/independent-judgment-arc, decision-scope, decision-work-ids, index]
status: current
updated: 2026-09-13
---

# Arc: the ownership and trust track

- goals: [[goals/ownership-and-trust]]
- reserved element block: **none**. Its rows carry arc-local ids `O1` and up,
  per [[decisions/decision-work-ids]], and all three map to elements minted long
  before this file: `E53`, `E71` and `E72`.
- build-state authority: [[status-ledger]]

## ⚑ Deferred by author call, 2026-08-31

`docs/decisions/decision-scope.md` puts this whole track out of current scope,
and [[goals/ownership-and-trust]] repeats the instruction: do not pull any of it
into current work, and do not audit its documents.

⚑ **Amended 2026-09-13.** That deferral is **build-deferred**, fixed under
§What "deferred" means here, exactly in the same file. It defers the build and
leaves the planning alone, so this arc holds rows while nothing on it is built.
The author ruled it 2026-09-10 at `d307682` and [[records/author-calls]] carries
the words, under "Whether the orphan program reaches the `OT` track". This file
had read the deferral the other way and declined seventeen rows on it.

**Nothing here is queued for build.** No session builds an `OT` element. Writing
and homing its rows is planning and stays open to a session. This arc exists
because the goal's own file was already carrying an arc's content, three minted
elements and a state for each, in the tier that holds goals.
`docs/arcs/README.md` puts that content here.

## Why this arc exists

`README.md` scope names the track: the re-bootstrap climb, DDC, the secure datum
model, the register root, the cascade. [[goals/ownership-and-trust]] cites it.
The design lives in [[secure-datum-model]], [[bootstrap]] and
[[trust-boundary]], and those documents stay as they are.

## Roster

Twelve. `O1` to `O3` carry the catalog's state, read 2026-09-02. `O4` to `O12`
opened 2026-10-01 on queue row FE8, each `open`, and each `what` cell names what
is wanted when the track begins, what stays deferred and what blocks it.

| row | what | group | kind | origin | req | state | element |
|---|---|---|---|---|---|---|---|
| `ownership-and-trust/O1` | diverse double compilation, the trusting-trust climb. **CONTESTED and deferred.** The compare core is live at `lib/evidence/ddc.chiral` and imported by `lib/evidence/test-floor.chiral`. The driver it was paired with is evicted, and `ddc-bad-quorum` refuses a quorum of fewer than two legs of disjoint provenance, so on the measurement E166 records there is one leg left and this element cannot run | quorum | law | new | 1 | open | `E53` |
| `ownership-and-trust/O2` | the golden-semantics restructure: the kernel spec as the golden object, every executor first among executors. **PROVISIONAL 2026-07-26, revisitable.** `docs/definitions/tal-spec.md` shipped and the data form is live at `lib/lowering/tal/spec.chiral` with zero importers. Two chirality reference executors are built and unreached, `lib/evidence/interp.chiral` and `lib/lowering/tal/eval.chiral`. Its SPEC audit on 2026-08-31 returned BLOCKED | golden | decision | new | 2 | open | `E71` |
| `ownership-and-trust/O3` | the re-bootstrap artifact: the shipped form contains its own re-derivation, with no trusted binary in the forever story. **Requirement pinned in `.planning/SELF-HOST-PLAN.md`, nothing built.** Couples E71 and the E52 spec-size budget | bootstrap | primitive | new | 4 | open | `E72` |
| `ownership-and-trust/O4` | the component broker: the bridge elaborator instantiated over a runtime's live population, one broker per runtime, a grant to a live node a port move over an existing crossing (open edge 8, `docs/definitions/open-edges.md:196-211`). **Wanted:** the evidence elements it re-checks and the counter-effect dispatch set. **Deferred:** the build, AUTH/AUDIT and revocation with audit among it. **Blocked by:** attestation and signing, which wait on [[arcs/crypto-primitives-arc]] (`docs/arcs/tool-authority-arc.md:296-298`), and the elaborator itself, `bridge/C5`, unbuilt. `tool-authority/TA10` is the ask this meets and takes no row here | broker | primitive | new | none | open | `E43` |
| `ownership-and-trust/O5` | the reflective floor: a runtime's judgment is staged in and frozen at link or install, and succession runs only through a successor the stager's core certifies ([[decisions/decision-reflective-floor]]). `lib/typing/reflect-floor.chiral` (54 L) seeds it at zero importers. **Wanted:** the freeze reached from the install path, the line `runtime-loading/RL3` leans on. **Deferred:** the build. **Blocked by:** the succession seam: `recheck` is declared `(-> Frozen Cert Verdict)` at `reflect-floor.chiral:53` and `(-> Spec Cert Verdict)` at `lib/typing/kernel-core.chiral:54`, so the floor cannot compose with `E52`, whose home is an open author call | reflection | law | bind | none | open | `E45` |
| `ownership-and-trust/O6` | the proof-presentation layer: one `reflect-typed` renderer over the certificates the trusted core already checks, adding no trust and naming the tier of each fact (open edge 10, `docs/definitions/open-edges.md:235-250`). **Wanted:** the general renderer, auditor-facing. **Deferred:** the build. **Blocked by:** `O10`, since the renderer is a `reflect-typed` function, and `E52`'s certificate format, unbuilt | reflection | tool | new | none | open | `E46` |
| `ownership-and-trust/O7` | split-role: a guarded combine over independent sources, a minimum tier per axis (containment, independence, verdict), agreement or a certificate ([[split-role]], open edge 4). Docs-only. **Wanted:** the combine, and a value seated below its axis minimum refused as a typed gap. **Deferred:** the build. **Blocked by:** `O8`, the carrier its tiers ride, unchosen | tier | law | new | none | open | `E54` |
| `ownership-and-trust/O8` | the tier carrier: how a split-role tier rides the type, chosen among a refinement predicate, a classification kind and a grade factor, one carrier for open edges 4, 17 and 18 (`docs/definitions/open-edges.md:103-109`). **Wanted:** the choice, made against the grade product the 2026-10-01 G3 ruling widened (`records/author-calls.md:544`), whose factor list is fixed once `enforcement/N30` builds it. **Deferred:** the build. **Blocked by:** the scope call alone | tier | primitive | new | none | open | `E74` |
| `ownership-and-trust/O9` | the staging modality for multi-stage code. The 2026-10-01 G3 ruling (`records/author-calls.md:544`) puts single-stage binding time into the grade product as an availability factor and keeps `E57` for multi-stage code. **Wanted:** that narrowed modality, designed once the decision note the ruling owes is written. **Deferred:** the build. **Blocked by:** the scope call alone | staging | primitive | new | none | open | `E57` |
| `ownership-and-trust/O10` | `reflect-typed`: staged metaprogramming over typed terms, bounded by the reflective floor (`docs/elements/catalog.md:200`). **Wanted:** typed term to typed term reflection inside the line `O5` draws. **Deferred:** the build. **Blocked by:** `O5` and `O9`, both unbuilt | reflection | primitive | new | none | open | `E58` |
| `ownership-and-trust/O11` | cheri-floor: the B mark carried into silicon on CHERI capabilities (`docs/elements/catalog.md:205`). **Wanted:** the B mark lowered to hardware capabilities. **Deferred:** the build and any run of it. **Blocked by:** no CHERI hardware in the CPU-only sandbox, which outlives the track deferral ([[decisions/decision-scope]]'s worked example) | silicon | port | new | none | open | `E63` |
| `ownership-and-trust/O12` | the reference semantics reached: `lib/lowering/tal/spec.chiral` (126 L, zero importers), the data form of `E71`'s golden object, gains an importer and a gate that runs its entries against an executor. The executors' half is held elsewhere: `lib/evidence/interp.chiral` by `lowering-and-emit/LE19`, `lib/lowering/tal/eval.chiral` by `enforcement/N13`, `N35` and `independent-judgment/J9`. **Wanted:** spec entries checked against the tal evaluator, the reading the file's header at `:9-12` states. **Deferred:** the build. **Blocked by:** `O2`, which holds the spec golden only provisionally | golden | tool | bind | 3 | open | `E71` |

The catalog's `OT` category holds 22 rows, counted 2026-09-15, and `E71` is one
of them. This arc names the three the track's own sentence in `README.md`
points at. **The other nineteen are owed a row here.** ⚑ The figure was 20 with
`E71` at `?`; the author sorted `E52` and `E71` to `OT` on 2026-09-15 and
`docs/elements/catalog.md` §UNSORTED carries both derivations. The track deferral
does not reach homing, per `docs/decisions/decision-scope.md` §What "deferred" means
here, exactly, so being deferred is no reason for an element to sit outside the
roster. Writing those rows is its own unit and this file schedules nothing.

⚑ **Homed 2026-10-01, queue row FE8.** The nineteen are `E40`, `E43`, `E44`,
`E45`, `E46`, `E52`, `E54`, `E55`, `E56`, `E57`, `E58`, `E59`, `E60`, `E61`,
`E62`, `E63`, `E73`, `E74` and `E80`, read from the `OT` rows of
`docs/elements/catalog.md` and `docs/elements/ledger.md`, which agree at 22.
Eight take a row here, `O4` to `O11`. Five belong to other arcs and six wait on
an author call; §Resume state lists each.

**What an owed row records.** The author attached an instruction to the
2026-09-10 ruling: the row says what is actually wanted when the track begins,
and what stays deferred, and it names the blocking condition instead of the
track. `docs/decisions/decision-scope.md` separates the two and carries E63 and
the absent CHERI hardware as the author's worked example. A row whose only
reason for being unbuilt is the scope call says that and names no other.

### Coverage

Requirements 1 to 4 are served: 1 by `O1`, 2 by `O2`, 3 by `O12`, 4 by `O3`.
⚑ Until 2026-10-01 requirement 3 was served by no row, enumerated as `GAP-08`.
`O12` takes the spec's half of it, and the two reference executors are held by
the rows its `what` cell names.

⚑ **`O4` to `O11` serve no requirement.** The four requirements state the climb,
the quorum, the golden object and the re-derivation. The goal's claim also names
the secure datum model, the register root and the cascade, and no requirement
states them. Those eight rows are owed requirements that reach them.

**Every row is build-deferred by author call**, so the coverage states what
would be built if the track resumed.

## REQUIREMENTS

Draft, and each is checkable if the track is ever resumed. None is scheduled.

1. **A quorum has two legs of disjoint provenance.** `ddc-bad-quorum` fires
   below that, with a mutant that is actually run. Observed by the refusal.
2. **The golden object is settled.** The provisional ruling of E71 is confirmed
   or replaced, and its SPEC leaves BLOCKED. Observed by the audit rerunning.
3. **The reference semantics is reached.** `lib/lowering/tal/spec.chiral` and the
   two reference executors gain an importer and a gate. Observed by the import
   graph.
4. **The shipped artifact carries its own re-derivation.** Observed by
   performing the climb from the spec.

## What this arc does not own

[[arcs/independent-judgment-arc]] shares the machinery and holds a different
question. That arc owns the live quorum: whether a second judgment core exists
in a different formulation, today, under [[goals/independent-judgment]]. This
arc owns the deferred climb and the artifact story around it. `E53` sits here
because the trusting-trust bootstrap is the ownership question, and the judgment
arc's rows stay `unminted` by their own choice.

## Resume state

⚑ **2026-10-01: RESCOPE. `O4` to `O12` open, the owed homing rows and
`GAP-08`'s.** Trigger: queue row FE8 (`.planning/DISPATCH-QUEUE.md:120`) and
this file's own owed rows, under the 2026-09-10 ruling that homing is planning
(`records/author-calls.md:100`). Each element is settled one way: (a) rostered
here already, (b) a new row here, (c) another arc's, (d) an author call.

| element | way | where |
|---|---|---|
| `E40` | c | `bridge/C4` and `custody-executes/CU3` to `CU5`; its build is `records/author-calls.md:53` |
| `E43` | b | `O4` |
| `E44` | d | triage question G, `records/homing-triage.md:272-275`: totality to `enforcement`, the rest here. No register row |
| `E45` | b | `O5` |
| `E46` | b | `O6` |
| `E52` | d | triage question G, `records/homing-triage.md:274-276`: `module-split/S2` or here. No register row |
| `E53` | a | `O1` |
| `E54` | b | `O7` |
| `E55` | c | `bridge`, requirement 4 (`docs/arcs/bridge-arc.md:59`), beside `C5`. No row there carries it yet |
| `E56` | c | `bridge/C4` |
| `E57` | b | `O9` |
| `E58` | b | `O10` |
| `E59` | d | triage question G, `records/homing-triage.md:276-278`: `native-protocol` or here. No register row |
| `E60` | c | `native-protocol/N5`, whose element cell reads `unminted` |
| `E61` | d | triage question G, `records/homing-triage.md:276-278`: `native-protocol` or here. No register row |
| `E62` | d | triage question G, `records/homing-triage.md:276-279`: `independent-judgment` or here. No register row |
| `E63` | b | `O11` |
| `E71` | a | `O2`, and `O12` for requirement 3 |
| `E72` | a | `O3` |
| `E73` | c | `bridge`, requirement 2 (`docs/arcs/bridge-arc.md:54-56`). No row there carries it yet |
| `E74` | b | `O8` |
| `E80` | d | triage question G, `records/homing-triage.md:279-280`: `tool-authority` or here. No register row |
| `GAP-08` | b | `O12` |

**Owed outside this run's write surface.** The six (d) calls hold no register
row in [[records/author-calls]]; triage question G is open at
`records/homing-triage.md:408`. The three (c) elements the triage sent to
`bridge` and `native-protocol` sit on no roster row there. The header's
reserved-block line and §What would unblock the build still count three rows.
§REQUIREMENTS owes `O4` to `O11` a requirement. [[records/ownership-and-trust]]
OT-01 carries the run. **Next**: `element-design` on `O12`, the one row a
requirement already reaches. `pack.py` refuses it today under both names:
`ownership-and-trust/O12` resolves to `docs/arcs/ownership-arc.md`, which does not exist,
and `ownership-and-trust/O12` matches no row, since every row here carries the
`ownership/` prefix.

**Where a session picks up.** The owed roster rows, and nothing that builds.
Resuming the build is an author decision and it belongs in `docs/decisions/`
before it is work.

**What would unblock the build.** A ruling that lifts the 2026-08-31 deferral.
Until then the honest state of all three rows is deferred, and the two that are
half-built say so above rather than reading as in flight.
