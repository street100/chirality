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
  per [[decisions/decision-work-ids]]. Fourteen rows: `O1` to `O3` map to
  elements minted long before this file, `E53`, `E71` and `E72`; `O4` to `O12`
  carry minted `OT` elements; `O13` and `O14` are `unminted`.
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

Fourteen. `O1` to `O3` carry the catalog's state, read 2026-09-02. `O4` to `O12`
opened 2026-10-01 on queue row FE8, each `open`, and each `what` cell names what
is wanted when the track begins, what stays deferred and what blocks it. `O13`
and `O14` opened the same day for goal conditions 5 and 7, which no row reached,
in the same form.

| row | what | group | kind | origin | req | state | element |
|---|---|---|---|---|---|---|---|
| `ownership-and-trust/O1` | diverse double compilation, the trusting-trust climb. **CONTESTED and deferred.** The compare core is live at `lib/evidence/ddc.chiral` and imported by `lib/evidence/test-floor.chiral`. The driver it was paired with is evicted, and `ddc-bad-quorum` refuses a quorum of fewer than two legs of disjoint provenance, so on the measurement E166 records there is one leg left and this element cannot run | quorum | law | new | 1 | open | `E53` |
| `ownership-and-trust/O2` | the golden-semantics restructure: the kernel spec as the golden object, every executor first among executors. **PROVISIONAL 2026-07-26, revisitable.** `docs/definitions/tal-spec.md` shipped and the data form is live at `lib/lowering/tal/spec.chiral` with zero importers. Two chirality reference executors are built and unreached, `lib/evidence/interp.chiral` and `lib/lowering/tal/eval.chiral`. Its SPEC audit on 2026-08-31 returned BLOCKED | golden | decision | new | 2 | open | `E71` |
| `ownership-and-trust/O3` | the re-bootstrap artifact: the shipped form contains its own re-derivation, with no trusted binary in the forever story. **Requirement pinned in `.planning/SELF-HOST-PLAN.md`, nothing built.** Couples E71 and the E52 spec-size budget | bootstrap | primitive | new | 4 | open | `E72` |
| `ownership-and-trust/O4` | the component broker: the bridge elaborator instantiated over a runtime's live population, one broker per runtime, a grant to a live node a port move over an existing crossing (open edge 8, `docs/definitions/open-edges.md:196-211`). **Wanted:** the evidence elements it re-checks and the counter-effect dispatch set. **Deferred:** the build, AUTH/AUDIT and revocation with audit among it. **Blocked by:** attestation and signing, which wait on [[arcs/crypto-primitives-arc]] (`docs/arcs/tool-authority-arc.md:297-299`), and the elaborator itself, `bridge/C5`, unbuilt. `tool-authority/TA10` is the ask this meets and takes no row here | broker | primitive | new | 10 | open | `E43` |
| `ownership-and-trust/O5` | the reflective floor: a runtime's judgment is staged in and frozen at link or install, and succession runs only through a successor the stager's core certifies ([[decisions/decision-reflective-floor]]). `lib/typing/reflect-floor.chiral` (54 L) seeds it at zero importers. **Wanted:** the freeze reached from the install path, the line `runtime-loading/RL3` leans on. **Deferred:** the build. **Blocked by:** the succession seam: `recheck` is declared `(-> Frozen Cert Verdict)` at `reflect-floor.chiral:53` and `(-> Spec Cert Verdict)` at `lib/typing/kernel-core.chiral:54`, so the floor cannot compose with `E52`, whose home is an open author call | reflection | law | bind | 9 | open | `E45` |
| `ownership-and-trust/O6` | the proof-presentation layer: one `reflect-typed` renderer over the certificates the trusted core already checks, adding no trust and naming the tier of each fact (open edge 10, `docs/definitions/open-edges.md:235-250`). **Wanted:** the general renderer, auditor-facing. **Deferred:** the build. **Blocked by:** `O10`, since the renderer is a `reflect-typed` function, and `E52`'s certificate format, unbuilt | reflection | tool | new | none ⚑ serves no goal condition; [[goals/ownership-and-trust]] §Honest limits names its home as this arc's question | open | `E46` |
| `ownership-and-trust/O7` | split-role: a guarded combine over independent sources, a minimum tier per axis (containment, independence, verdict), agreement or a certificate ([[split-role]], open edge 4). Docs-only. **Wanted:** the combine, and a value seated below its axis minimum refused as a typed gap. **Deferred:** the build. **Blocked by:** `O8`, the carrier its tiers ride, unchosen | tier | law | new | 6 | open | `E54` |
| `ownership-and-trust/O8` | the tier carrier: how a split-role tier rides the type, chosen among a refinement predicate, a classification kind and a grade factor, one carrier for open edges 4, 17 and 18 (`docs/definitions/open-edges.md:103-109`). **Wanted:** the choice, made against the grade product the 2026-10-01 G3 ruling widened (`records/author-calls.md:544`), whose factor list is fixed once `enforcement/N30` builds it. **Deferred:** the build. **Blocked by:** the scope call alone | tier | primitive | new | 6 | open | `E74` |
| `ownership-and-trust/O9` | the staging modality for multi-stage code. The 2026-10-01 G3 ruling (`records/author-calls.md:544`) puts single-stage binding time into the grade product as an availability factor and keeps `E57` for multi-stage code. **Wanted:** that narrowed modality, designed once the decision note the ruling owes is written. **Deferred:** the build. **Blocked by:** the scope call alone | staging | primitive | new | 9 | open | `E57` |
| `ownership-and-trust/O10` | `reflect-typed`: staged metaprogramming over typed terms, bounded by the reflective floor (`docs/elements/catalog.md:200`). **Wanted:** typed term to typed term reflection inside the line `O5` draws. **Deferred:** the build. **Blocked by:** `O5` and `O9`, both unbuilt | reflection | primitive | new | 9 | open | `E58` |
| `ownership-and-trust/O11` | cheri-floor: the B mark carried into silicon on CHERI capabilities (`docs/elements/catalog.md:205`). **Wanted:** the B mark lowered to hardware capabilities. **Deferred:** the build and any run of it. **Blocked by:** no CHERI hardware in the CPU-only sandbox, which outlives the track deferral ([[decisions/decision-scope]]'s worked example) | silicon | port | new | 8 | open | `E63` |
| `ownership-and-trust/O12` | the reference semantics reached: `lib/lowering/tal/spec.chiral` (126 L, zero importers), the data form of `E71`'s golden object, gains an importer and a gate that runs its entries against an executor. The executors' half is held elsewhere: `lib/evidence/interp.chiral` by `lowering-and-emit/LE19`, `lib/lowering/tal/eval.chiral` by `enforcement/N13`, `N35` and `independent-judgment/J9`. **Wanted:** spec entries checked against the tal evaluator, the reading the file's header at `:9-12` states. **Deferred:** the build. **Blocked by:** `O2`, which holds the spec golden only provisionally | golden | tool | bind | 3 | open | `E71` |
| `ownership-and-trust/O13` | the per-datum weave: each datum's type declares its layers and the compiler weaves derive-in-register, decrypt-into-window, verify-against-root and re-encrypt from it (`docs/definitions/secure-datum-model.md:135-140`), goal condition 5. **Wanted:** the weave from a declared datum type to its layered lowering, observed as requirement 5 states. **Deferred:** the build. **Blocked by:** the `bridge/C4` seam. `E56`, which `docs/banks/memory.md:223-226` assigns per-datum flow policy, sits on that row as evidence and takes no lowering (`docs/arcs/custody-executes-arc.md:238-241`), so no element carries the weave | datum | primitive | new | 5 | open | `unminted` |
| `ownership-and-trust/O14` | the register root: one master secret held only in registers, every per-datum key derived from it on demand, and critical sections run preemption-disabled so no register spill reaches RAM (`docs/definitions/secure-datum-model.md:61-71`, `:152-153`), goal condition 7. **Wanted:** the root and its derivation, observed as requirement 7 states, on rung 2, since rung 1 has no register custody (`docs/definitions/trust-boundary.md:127-129`). **Deferred:** the build. **Blocked by:** `E42`, whose register-root custody half the catalog names on this track (`docs/elements/catalog.md:172`) while the element is `built` on `SH`; where it homes is triage question G, open as the register row at `records/author-calls.md:566` | register | primitive | new | 7 | open | `unminted` |
| `ownership-and-trust/O15` | the install step for a sealed image: today the compile hands the user a file the user owns (`bin/chirality:137`), and a sealed image's bytes are trusted only when root installed it into a directory chain only root can write, and under `records/author-calls.md:790` (g) at `root:G` mode 0710 beside the set-group-id launcher (`docs/arcs/parts/lowering-and-emit-LE66.md` §5, owed row 1). Beside `O5`, whose freeze is reached from the install path. **Blocking condition**: `:790` ruled ⚑ **2026-11-19, from `E360` (LE58 PG8 (e)):** the install also keeps the launcher's group out of the group database and group passwords, as well as every `/etc/subgid` range, since any member holds the group (the K1 and U1 cases of `docs/decisions/decision-seal-pid-namespace.md` §7) | register | primitive | new | 7 | open | `unminted` |
| `ownership-and-trust/O16` | a measured and signed stage at rung 2: the B1 and B2 sites that `docs/definitions/bug-classes.md:400`, `:405` and `:421` cite and no row holds, a boot or load stage whose measurement or signature is checked before the next stage runs, seating `LE66`'s question 11 limit. Beside `key-custody/KC93` (layered derivation down measured boot stages, research). **Blocking condition**: none to design | register | primitive | new | 7 | open | `unminted` |
| `ownership-and-trust/O17` | profile conformance mechanized: a profile fits its target when the composite type of the runtime it stages satisfies the target's requirement type, a subtyping check (`docs/decisions/decision-profiles.md:79-85`, `docs/banks/profile.md` Shard D). No row or element builds the check. Consumers waiting on it: `E359`'s profile-named early-use guard (conformance refuses a guard that reads no battery record), `key-custody/KC82`'s ask floors and `KC98`'s ordering between two asks, and `E360`'s placement clause meet over profiles. Opened 2026-11-19 from the `docs/banks/profile.md` doc-audit, registered from 5ac3cc62. **Blocking condition**: the subtype feature `decision-profiles.md:83-85` orders before it | judgment | law | new | 7 | open | `unminted` |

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

Requirements 1 to 10 are served: 1 by `O1`, 2 by `O2`, 3 by `O12`, 4 by `O3`,
5 by `O13`, 6 by `O7` and `O8`, 7 by `O14`, 8 by `O11`, 9 by `O5`, `O9` and
`O10`, 10 by `O4`.
⚑ Until 2026-10-01 requirement 3 was served by no row, enumerated as `GAP-08`.
`O12` takes the spec's half of it, and the two reference executors are held by
the rows its `what` cell names.

⚑ **Until 2026-10-01 `O4` to `O11` served no requirement.** Requirements 1 to
4 stated the climb, the quorum, the golden object and the re-derivation, and
none reached the secure datum model, the register root or the cascade. The goal
amendment `9def6a2` added conditions 5 to 10 for them, and requirements 5 to 10
mirror those. Conditions 5 and 7 reached no row, and `O13` and `O14` hold them.

⚑ **`O6` serves no requirement.** The goal's honest limits name the
proof-presentation layer (`E46`) as this arc's question: the claim's documents
state a shortfall as a fact in the type and name no renderer
(`PRINCIPLES.md:191-196`). Its scope is the author's call. The row stays, and
check AG reports it.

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

Requirements 5 to 10 mirror conditions 5 to 10 of [[goals/ownership-and-trust]],
which cites the tracked line stating each.

5. **Each datum's type declares its layers and the compiler weaves them.**
   Observed on a datum declared `confidential, register-keyed, integrity=mac`:
   a RAM image of the run holds only its ciphertext outside the declared clear
   window, and a run mutant that flips one byte of it in RAM is refused on next
   use.
6. **A split truth is one type, with a minimum rung per axis.** Observed by a
   run mutant that seats a value below its axis minimum and is refused as a
   typed gap, and by a reassembly outside the guarded combine failing to check.
7. **The master secret lives only in registers.** Observed by a RAM image taken
   across a session that yields no master key schedule to an `aeskeyfind`-class
   scan, by per-layer keys derived under distinct labels, and by critical
   sections that run preemption-disabled so no register spill reaches RAM.
8. **The B mark is enforced by silicon, where CHERI is the target.** Observed on
   CHERI hardware by a B access outside its granted bounds trapping with no
   software check in the path.
9. **The cascade stages its judgment and freezes it.** Observed by a write to a
   runtime's judgment after install being refused, by a successor whose core
   fails certification against `kernel-spec` running only as a B-blob bounded by
   its granted ports, and by typed reflection reaching nothing below the floor.
10. **Each runtime carries its own broker over its own population.** Observed by
    a grant to a live node lowering to a port move over an existing crossing,
    and by a global registry failing to check.

## What this arc does not own

[[arcs/independent-judgment-arc]] shares the machinery and holds a different
question. That arc owns the live quorum: whether a second judgment core exists
in a different formulation, today, under [[goals/independent-judgment]]. This
arc owns the deferred climb and the artifact story around it. `E53` sits here
because the trusting-trust bootstrap is the ownership question, and the judgment
arc's rows stay `unminted` by their own choice.

## Resume state

⚑ **2026-10-01: RESCOPE. Requirements 5 to 10, and rows `O13` and `O14`.**
Trigger: the goal amendment `9def6a2`, which added conditions 5 to 10 to
[[goals/ownership-and-trust]]. §REQUIREMENTS mirrors them, each `req` cell names
the requirement its row serves, and the two conditions no row reached take a
row each.

| condition | requirement | served by |
|---|---|---|
| 5, the per-datum weave | 5 | `O13`, `unminted`, blocked at the `bridge/C4` seam |
| 6, a split truth as one type | 6 | `O7`, `O8` |
| 7, the register root | 7 | `O14`, `unminted`, blocked on `E42` and the question-G register row |
| 8, the CHERI floor | 8 | `O11` |
| 9, the staged and frozen judgment | 9 | `O5`, `O9`, `O10` |
| 10, a broker per runtime | 10 | `O4` |

`O6` serves no requirement. The goal's honest limits leave its home to this
arc, and its scope is the author's call. The row stays and check AG reports it.
The header's row count and §What would unblock the build now read fourteen
rows. The `pack.py` refusal the entry below records closed at `1611f2a`.
[[records/ownership-and-trust]] OT-02 carries the run. **Next**:
`element-design` on `O12`, unchanged.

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
`ownership/O12` resolves to `docs/arcs/ownership-arc.md`, which does not exist,
and `ownership-and-trust/O12` matches no row, since every row here carries the
`ownership/` prefix. ⚑ *Closed 2026-10-01 at `1611f2a`: the rows are spelled
`ownership-and-trust/O#`.*

**Where a session picks up.** The owed roster rows, and nothing that builds.
Resuming the build is an author decision and it belongs in `docs/decisions/`
before it is work.

**What would unblock the build.** A ruling that lifts the 2026-08-31 deferral.
Until then the honest state of all fourteen rows is deferred, and a row whose
work is half-built says so in its `what` cell.

## Roster, row added 2026-11-23

Registered by the lowering-and-emit session from `E360`'s step 3c revisit (record LE-54), for this lane to take beside `O15`.

| row | what | group | kind | origin | req | state | element |
|---|---|---|---|---|---|---|---|
| `ownership-and-trust/O18` | the root install step sets the firmware memory-overwrite request with autodetect forbidden (`0x11`, as BitLocker does) and locks it through the TCG lock variable on every boot, so `E360`'s step 3c, which only reads (the seal runs at the user's uid and the variable is immutable without `CAP_LINUX_IMMUTABLE`), finds a host it can accept without `(admit unannounced-power)`; a write cut off partway leaves the prior state (`records/author-calls.md:821`). Sources pinned at `records/probes/session-5ac3cc62-le58-3c.tar.xz`, FD row owed | install | port | new | 7 | open | `unminted` |
