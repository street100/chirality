---
node: arcs
layer: navigation
related: [goals/README, index, records/README, status-ledger, elements/README]
status: current
updated: 2026-09-23
---

# Arcs

An arc is the list of elements to be done for one goal. It carries the
requirements that must hold before the arc is done, and it carries its own
resume state, so a session starts from the arc file and needs nothing at root.

These files are TRACKED. `.planning/` is tracked too, since 2026-09-01
(`docs/decisions/decision-ai-tier.md`); the `.gitignore` header states the rule
and keeps out only the machine state Claude Code writes for itself. **The
exclusion that made this paragraph necessary is closed.** What survives it is
the reason an element fact lives here: two sessions minted `E173` independently
and nothing caught it until a merge put both INDEX rows side by side.
`records/baseline-alignment.md` BA-44 holds the measurement.

## The three tiers

| tier | unit | home |
|---|---|---|
| goal | a broad thing this project claims it is doing | `docs/goals/` |
| arc | elements assembled toward one goal, with requirements | `docs/arcs/` |
| element | one catalog item, an `E#` | `docs/elements/`, `docs/elements/catalog.md` |

An arc names every goal it serves, and a goal is served by every arc that names
it. The relation is many to many: one arc can supply two goals at once, and one
goal can take work from several arcs. Where no goal is written down, the arc's
`goal` field says `UNWRITTEN` and the arc stays open on an author call.
Authoring a goal the project has never stated is forbidden.

## What an arc file carries

Six sections, in order. `arc-open` scaffolds them and
`docs/decisions/decision-design-before-mint.md` settles the shape.

1. **The header fields.** `goals:` every goal it serves, or `UNWRITTEN`. The
   singular `goal:` is the same field and is what the arcs written before the
   relation opened up still spell. Beside it: the reserved element block or the
   arc-local id scheme, the build-state authority, and the `records/` checklist
   where one exists.
2. **Why this arc exists.** The goal condition, quoted, and what it takes to
   hold.
3. **What the tree already holds.** Measured, bank first, cited at `file:line`
   with the ledger rung. `docs/banks/INDEX.md` holds thirteen banks and a feature
   that is one thing elsewhere is here a sum of shards, usually mostly built.
4. **What is missing, and its structure.** The groups in dependency order, and
   **the edges that run against that order**. An ordering with no stated
   back-edges reads as a build sequence, and reading it that way is usually
   wrong. `.planning/AI-LANE-GAP.md` names two such edges over eight layers.
5. **REQUIREMENTS.** Numbered, six or fewer, each one checkable with the
   observation stated beside it. A requirement with no way to observe it is a
   wish.
6. **The roster**, below, and then the resume state: where a session picks up,
   what blocks it, what was measured.

### The roster

One row per unit of work. Ids are arc-local and stable per
[[decisions/decision-work-ids]], and **the id never changes when the row mints**,
so a citation made before the number existed survives it.

| column | holds |
|---|---|
| `row` | `<arc>/<id>`, the citable name |
| `what` | one line, specific enough that two people would build the same thing |
| `group` | which group of §4 |
| `kind` | `primitive` · `law` · `port` · `decision` · `tool` |
| `origin` | `new` · `bind` (it exists and needs a surface) · `connect` (two built things need joining) · `pair` (a primitive and the consumer that exercises it, both named in `what`, both cited, per [[decisions/decision-primitive-with-consumer]]) |
| `req` | the numbered §5 requirements this row serves |
| `state` | `open` · `designed` · `minted` · `specced` · `building` · `built` · `direct` · `closed` |

`direct` is terminal and carries no design or SPEC. [[working-discipline]] runs
the pipeline for a row iff building it requires choosing between shapes the
codebase does not already settle, so a forced shape is its own blueprint.
`zero-python/Z5` is the case: file write is a syscall crossing the kernel ABI
fixes.
| `element` | the `E#` once minted, or `unminted` |

**The `state` column is the pipeline's authority for a row.** Build state on the
four rungs stays with [[status-ledger]], which measures a different thing. The
two sat side by side in `docs/examples/INDEX.md` until
[[decisions/decision-design-before-mint]] closed that corpus; the INDEX rows
survive for the elements built under the old pipeline.

### The coverage check

An arc states it before its resume state, and it is what keeps an arc from being
thin:

- every requirement in §5 is named by at least one row's `req`. A requirement no
  row serves is unscheduled;
- every row names at least one requirement. A row serving none is out of scope,
  or §5 is missing one;
- every row's `origin` is defensible from §3. A row marked `new` whose work §3
  shows already built is the phantom-feature error, caught here rather than four
  stages later. A `pair` row is defensible when §3 measures the absence of the
  primitive **and** names the consumer that wants it, per
  [[decisions/decision-primitive-with-consumer]].

### `parts/`

`docs/arcs/parts/<arc>-<id>.md` holds one roster row worked up: the obligation,
what the tree holds, the delta, the candidate shapes, the call, and the mint
packet. It is written by `element-design` before the row has an element number,
gated by `pipeline-audit`, and the gate's PASS is what mints. The file keeps its
arc-local name after the promotion.

An arc may keep a second file, `records/<arc>-record.md`, holding the measured
history: what landed, the traps that fired, the decisions that each cost a
measurement. The arc file is rewritten as work moves. The record is appended and
not rewound. That split is why [[records/diagnostics-arc-record]] exists as its
own file.

Records live in `records/` at the root, not under `docs/`. `docs/` is the tier a
reader is handed; `records/` is what we measured about ourselves. Keeping the
audit residue out of the reader's path is a requirement of
[[goals/presentability]].

## Naming

`docs/arcs/<arc>-arc.md`, slug-cased, link by `[[arcs/<arc>-arc]]`. The `-arc`
suffix is kept even though the directory says it, because two arc files carry
that basename in pointers outside this directory and because `records/` holds a
same-stem file for two of these arcs.

## Element numbers

Do not mint a number that does not exist. `docs/decisions/decision-lane-split.md` reserves `E184-E189` for
Lane A, `E190-E195` for Lane B, and `E196-E239` for the unit lane since
2026-09-05. `CLAUDE.md`'s deferral rule forbids naming an
element that has never been minted, and a deferral to a nonexistent element is a
phantom dependency.

An arc with no reserved block writes `UNASSIGNED` in the `element:` field of
anything owed a number, and carries its work as arc-local rows meanwhile.
`docs/decisions/decision-work-ids.md` settled that on 2026-09-01, replacing the
earlier rule that such an arc writes `UNASSIGNED` and stops. An arc-local id
claims identification and claims no place in a band, a catalog row, a ledger row
or a pipeline stage, so the deferral rule keeps its whole force over `E#`.

**Minting is the end of the design stage.** A row is named in the roster when
the arc opens, worked up in `parts/`, and given an `E#` only when its design
audit passes. `docs/decisions/decision-design-before-mint.md` settled that on
2026-09-05, and the reason is that a catalog row demands title, reference,
reference class, rationale, category, module and track at the moment least is
known.

The roster is the tracked collision detector. A number minted twice shows up as
two rows claiming it.

## The arcs

Each row's goal is the arc's own `goal:` field, and `ledger-lint` check V fails
when this table and an arc file disagree.

| arc | goal | state | reserved block |
|---|---|---|---|
| [[arcs/diagnostics-arc]] | [[goals/readable-surface]] | 18 rows, 6 built. ⚑ *2026-10-01: `L6` to `L8` (the guard audit and the traps at `bget` and five routines) and `V5` opened by `6afb288`; this cell read 5 built, 4 open.* | `E184-E189` shared with enforcement |
| [[arcs/enforcement-arc]] | [[goals/enforcement]] | 45 rows, ⚑ *2026-10-01: `N39` to `N45` opened by `c150aa6`; this cell read 5 rows from 2026-09-02.* Groups attribution, floor, tooling, safety, effect | `E184-E189` |
| [[arcs/file-types-arc]] | [[goals/readable-surface]] | 10 rows, 0 built. ⚑ *2026-10-01: `K4` to `K6` and `M1` to `M3` opened against the kind map by `c529153`; this cell read 0 of 4.* | `E190-E195` |
| [[arcs/text-tools-arc]] | [[goals/self-tooling]] | 7 rows. ⚑ *2026-10-01: `A1`, the built string stdlib owing its Phase 9 port, and `A2`, `prose-lint`'s switch to the native checks, opened by `a87d4e2`; this cell read 1 of 4 primitives minted.* | none |
| [[arcs/zero-python-arc]] | [[goals/self-tooling]] | 0 of 14 `.py` files removed; 10 rows. ⚑ *2026-10-01: `Z10`, the `mkdir` and `unlink` crossings three ports wait on, opened by `7f6ca5c`.* | none |
| [[arcs/baseline-alignment-arc]] | [[goals/presentability]] | 10 roster rows, ⚑ *2026-10-01: `AL10` opened by `3ff780a`; the checklist reads 47 rows. This cell read the checklist's 44 rows on 2026-09-04: 4 FIXED, 6 ACCEPTED, 34 open.* | none |
| [[arcs/presentability-arc]] | [[goals/presentability]] | 8 rows, none started. ⚑ *2026-10-01: `D7` (each row names its rung) and `D8` (tense matches build status) opened by `8cae4fb`; this cell read 3 rows.* | none |
| [[arcs/binary-split-arc]] | [[goals/presentability]] | 5 rows, none started | none |
| [[arcs/independent-judgment-arc]] | [[goals/independent-judgment]] | 11 rows, none started. ⚑ *2026-10-01: `J6` to `J11` opened by `fc6375e`, `J8` serving requirement 4 (GAP-06).* | none |
| [[arcs/bridge-arc]] | [[goals/bridge]] | 5 rows, C4 holds E40/E56 | none |
| [[arcs/module-split-arc]] | [[goals/module-split]] | 4 rows, none started | none |
| [[arcs/transport-arc]] | [[goals/local-ai]] | 4 rows, all four done 2026-09-02 and gated by Phase 20 | none |
| [[arcs/scriba-arc]] | [[goals/local-ai]] | 6 rows, `S18` built and five open | the `S` namespace |
| [[arcs/tuning-arc]] | [[goals/local-ai]] | opened blocked, no row written | none |
| [[arcs/ownership-and-trust-arc]] | [[goals/ownership-and-trust]] | 12 rows, all deferred by author call. ⚑ *2026-10-01: `O4` to `O12` opened by `e728d62`, homing eight `OT` elements and GAP-08; `pack.py` cannot resolve the `ownership/` row prefix.* | none |
| [[arcs/native-protocol-arc]] | [[goals/native-stack]] | 9 rows: N1 slices 1 and 2 built, N7 example audited | the `N` namespace |
| [[arcs/native-window-arc]] | [[goals/native-stack]] | 4 rows, none started | none |
| [[arcs/native-document-arc]] | [[goals/native-stack]] | 4 rows, none started | none |
| [[arcs/display-calculus-arc]] | [[goals/display]] | 17 rows, none started | none |
| [[arcs/unit-lane-arc]] | [[goals/local-ai]] | 43 rows: `E196` and `E197` both built 2026-09-05, closing N8, N9, N10 and N43, 39 open | `E196-E239` |
| [[arcs/vocabulary-arc]] | [[goals/own-web]] | 12 rows, none started. `F3`'s shard is built and unmeasured | none |
| [[arcs/canvas-arc]] | [[goals/own-web]] | 16 rows, none started. Follows the vocabulary arc | none |
| [[arcs/crypto-primitives-arc]] | [[goals/own-web]] | 25 rows, none started. Opened 2026-09-07 on condition 4. Takes the layers `.planning/CRYPTO-MODEL.md` §2 marks `unscoped`, plus the translation and representation machinery. `native-protocol/N10` overlaps and the boundary is an author call | none |
| [[arcs/memory-discipline-arc]] | [[goals/local-ai]] | 10 rows, `E81` built. ⚑ *2026-10-01: `M10`, the zero-contract pin, opened by `2f4f1bb`; [[goals/enforcement]] condition 1 on the goal line. This cell read 7 rows.* | `E81-E85`, minted |
| [[arcs/coding-turn-arc]] | [[goals/coding-agent]] | 13 rows after the 2026-09-09 rescope, A1 designed and its design owed a revisit. Opened 2026-09-08 on condition 1, orchestration. Takes the tool as a value, the `Expert.tools` grant read at both altitudes, a `Flow` node that fires a tool, the manifest, `overflow-guard`'s first caller, and the gate [[goals/coding-agent]] records as held by no row. Rows spell the letter `A`. Conditions 2, 3 and 4 stay unopened, and one author call is owed on whether requirement 5 gates the arc | none |
| [[arcs/emitted-speed-arc]] | [[goals/emitted-speed]] | 12 rows, one `built` (`X7` as `E189`), one `designed` (`X8`) and ten `open`. Opened 2026-09-08 on conditions 1 and 2, amended the same day to take condition 6 after a measurement voided its own exclusion of bucket C, and amended 2026-09-24 with rows `X10` to `X12` and requirement 7 for the inlining pass this compiler does not have, which `docs/arcs/parts/crypto-primitives-K2.md:132-135` established by disassembly and `records/findings.md` `FD-49` and `FD-51` priced and surveyed. Takes construction and leaves residency to [[arcs/memory-discipline-arc]] at the `Alloc` seam. Conditions 3, 4 and 5 stay unopened. Condition 1's target ratio and condition 4's budget hold `unreviewed` rows in [[records/author-calls]], so a row here can measure the emitted code and cannot say whether it passed, and condition 6's instruction-set baseline is an owed author call with no row yet | none |
| [[arcs/tool-authority-arc]] | [[goals/coding-agent]] | 16 rows, ⚑ *2026-10-01: `TA13` to `TA16` opened by `056b993`, and [[goals/enforcement]] condition 1 added to the goal line.* 12 rows at opening, none started. Opened 2026-09-09 on condition 1's second half, the grant, beside [[arcs/coding-turn-arc]] which holds the first half. Takes the naming boundary whole (`openat` and `raw-proc-spawn` are declared outside `lib/ports/`), the inheritance default each crossing opens with, `sock-send-fd`'s missing routing line, a spawn whose child holds what it was handed, and the ask as a value citing `E43`. Rows spell `TA`. Three author calls from [[decisions/decision-tool-capability]] are open and carried on the rows they govern | none |
| [[arcs/part-split-arc]] | [[goals/module-split]] | 6 rows, none started. Opened 2026-09-09 on condition 1 at tier weight, beside [[arcs/module-split-arc]] which holds the same condition at file granularity. Schedules the move [[decisions/decision-part-layout]] §6 named and did not perform: `prog/prapanca/chatter/` plus `prog/prapanca/profile/` become `prog/samvada/`. Three rows are mechanical (27 files, 86 import lines, 93 prose citations, Phase 7 as the gate) and three are design (`compose.chiral`'s home, the stranded `Expert` accessors, scriba's cross-prog dependency). Rows spell `PS` | none |
| [[arcs/terminal-arc]] | [[goals/display]] | 9 rows, none started. Opened 2026-09-10 because `E128`, the APC handshake, sat under no arc and the homing triage could place it nowhere. Row ids are `TM1`-`TM9`: `T` was already spelled by `transport`, `zero-python` and `diagnostics`. Only the negotiation half serves a stated condition; the pty lifecycle, the line discipline and the emulator serve none, which the arc carries as its first FLAG | none |
| [[arcs/orchestration-engine-arc]] | [[goals/local-ai]] | 18 rows: 12 built, `E142` and `E143` minted and unbuilt, 4 unminted. Opened 2026-09-14 on condition 1 from the `orchestration-engine` proposal in [[records/homing-triage]], homing the fourteen engine elements no roster held. Takes the prapañca engine itself: [[arcs/transport-arc]] holds reachability, [[arcs/unit-lane-arc]] the model of computation beneath it, [[arcs/part-split-arc]] the file move and [[arcs/coding-turn-arc]] the manifest's consumer. Rows spell `OE`, two letters because a single `E` collides with the element numbers fourteen rows carry | none |
| [[arcs/syscall-custody-arc]] | [[goals/enforcement]] | 6 rows, `E76` built and five open. ⚑ *2026-10-01: `SC6` opened by `ca2e010`.* Opened 2026-09-14 on condition 1 from the `syscall-custody` proposal in [[records/homing-triage]], homing the five syscall-surface elements no roster held. Takes the permitted set and what it is for: the registry `E76` already enforces at emit, per-component attenuation, the rung-1 seccomp filter, custody of who may widen the set, and the ergonomics that would make a program declare its port set. [[arcs/enforcement-arc]] holds the same condition on a different surface and [[arcs/tool-authority-arc]] holds the name-to-descriptor crossing above it. Rows spell `SC`. The `?` track call over `E77` and `E78` is open and carried on the rows it governs | none |
| [[arcs/surface-syntax-arc]] | [[goals/readable-surface]] | 12 rows, ⚑ *2026-10-01: `SY5` to `SY12`, the reader rules, opened by `13c83be`, and `SY1` ruled.* Four rows at opening, `E49` open and three unminted. Opened 2026-09-14 on condition 4 from the `surface-syntax` proposal in [[records/homing-triage]], homing the one element no roster held. Takes the syntax instance of that condition: [[arcs/file-types-arc]] holds the file kinds and [[arcs/diagnostics-arc]] the error vocabulary, and the middle word went to nobody. Rows spell `SY`. The stage-4 fork, whether the s-expr surface graduates or a second notation lands, is an author call with no prior statement to quote, and `SY1` carries it | none |
| [[arcs/runtime-loading-arc]] | [[goals/local-ai]] | 4 rows, `E132` open and three unminted. Opened 2026-09-14 on condition 2 from the `runtime-loading` proposal in [[records/homing-triage]], homing the one element no roster held. Takes the mechanism [[arcs/scriba-arc]]'s `S6` is blocked on: a resident binary mapping a freshly compiled artifact, its imports resolved against the resident image, and a load-time port fence. That arc owns `S11` and this one owns the gate under it. Rows spell `RL`. The `E20` naming call `RL1` carried was ruled 2026-09-18 at `records/author-calls.md:100`, and the catalog and ledger cells that call gated were repaired on the author's side at `b53a1f3` and `a4d98ce`, so `RL1` stays `open` stating the floor from the code and requirement 2 owes code rather than a name | none |
| [[arcs/sys-face-arc]] | [[goals/self-hosting]] | 20 rows, 18 `built` and two `open`, one of the two unminted. Opened 2026-09-17 on condition 5 from the `sys-face` proposal in [[records/homing-triage]], homing the nineteen crossing elements no roster held; `E86` is `superseded` and exempt. Takes the crossing surface itself: the nine `.port` registries, the linkage table that binds a declaration to its wrapper, the carrier lifecycles, the module coordinate the sheets do not declare, and the phase that runs none of it. [[arcs/syscall-custody-arc]] owns the permitted set and its custody, and this arc owns the crossings that set governs. Rows spell `SF`. The PRB-94 placement call is open and carried on `SF20` | none |
| [[arcs/checker-core-arc]] | [[goals/self-hosting]] | 28 rows, ⚑ *2026-10-01: `CK21` to `CK28` opened by `114ca90`, and [[goals/enforcement]] added to the goal line.* 19 rows at opening, 15 `built`, two `building` and two `open`. Opened 2026-09-18 on condition 5 from the `checker-core` proposal in [[records/homing-triage]], homing the fourteen §CK elements no roster held plus the four the goal's own cell names from §RF and §VAL. Takes the reader and the type theory: the reader and its positions, the elaborator, the term sums, NbE, bidirectional inference, quantities, refinement, narrowing, termination, data with its positivity and linear kinds, the mutual group, field dependence, and the linearity floor. [[arcs/diagnostics-arc]] owns the vocabulary a diagnostic is written in and this arc owns the register of judgments the checker can reach. Rows spell `CK`. Two `built` rules were measured refusing the wrong set of programs, and author call B over whether a goal is owed before `E48` can be scheduled is open and carried on `CK17` | none |
| [[arcs/lowering-and-emit-arc]] | [[goals/self-hosting]] | 33 rows, ⚑ *2026-10-01: `LE25` to `LE30` opened 2026-09-29 and `LE31` to `LE33` by `b1679e0`; `LE31` is the closure gate checker-core and substrate-floor share.* 24 rows at opening, 18 `built`, one `building` and five `open`. Opened 2026-09-18 on condition 5 from the `lowering-and-emit` proposal in [[records/homing-triage]], homing the twenty §CG elements no roster held plus the three the goal's own cell names from §FMT and §EF. Takes surface to ELF: the upper pipeline and both defunctionalization levels, the porttype carriers and the primitive families, the x86-64 encoder and the executable format, the two resolvers and the flat label space, and the instruments that would read the emitter a second time. [[arcs/emitted-speed-arc]] owns what emitted code costs and this arc owns whether the emitter's own parts are reached and gated at all. Rows spell `LE`. Nine roots written to verify these elements are dispatched by nothing and six of them pass by hand, the fixpoint compare was measured running in under three seconds with no phase performing it, and its placement is an author call carried on `LE24` | none |
| [[arcs/substrate-floor-arc]] | [[goals/self-hosting]] | 18 rows, ⚑ *2026-10-01: `SU17` and `SU18`, the stack bound and its gate, opened by `f131fc6`, both unminted.* 16 rows at opening, 13 `built` and three `open`, every one carrying an element minted before the file. Opened 2026-09-18 on condition 5 from the `substrate-floor` proposal in [[records/homing-triage]], homing the sixteen §MEM elements no roster held, which is that category whole minus the six [[arcs/memory-discipline-arc]] and [[arcs/runtime-loading-arc]] already hold. Takes what a compiled program stands on: the single `RWE` image and its entry stub, the arena and its `mprotect` growth, the FFI seam that evaporated, I64 arithmetic, byte cells and the container registries, the `Pool` region and its four crossings, the linear cap container and the `Pool`-backed cell store, and the region types that would retire the runtime capacity branch. [[arcs/memory-discipline-arc]] owns the value-cell heap's reclamation discipline and this arc owns the substrate those cells sit in. Rows spell `SU`. Two `built` state cells were measured reading *"Not built"* over code the shipping emitter selects, the tree carries two arena growth stories and only one runs, the `E20` naming call `SU1` carried was ruled 2026-09-18 at `records/author-calls.md:100` and that row's blocking condition reads none, and homing-triage question D over which arc owns the bounds and region class was narrowed 2026-09-18 at `records/author-calls.md:85`, which ruled the bounds half BOTH, enforcement and diagnostics, so what `SU15` and `SU16` carry open is the region half | none |
| [[arcs/errors-as-values-arc]] | [[goals/readable-surface]] | 18 rows, ⚑ *2026-10-01: `EV13` to `EV16` opened before today and `EV17`, `EV18` by `a5e2e55`; `EV1` and `EV12` are specced.* 12 rows at opening. Opened 2026-09-23 on condition 2, "The convenient way is the safe way", which was one of that goal's two conditions holding no arc file, and it serves condition 1 second. Takes the error vocabulary below the compiler's own diagnostics: 76 two-arm ok/err boundary sums with no `bind`, `map-err` or `and-then` over any of them and 202 sites where an error is destructured and rebuilt unchanged, and 47 of those 76 carrying a `Str` in the error slot where a declared sum belongs. [[arcs/diagnostics-arc]] owns the compiler's `Reason` sum and the reader-facing message, and this arc owns every boundary `Reason` does not reach. The carrier half and the payload half are rostered together because a shared carrier laid over a `Str` payload preserves the defect and makes it read as finished, which is the arc's first stated back-edge. Rows spell `EV`. The roster sequences by import-closure membership rather than by size: 29 of the 47 sit outside `prog/compiler.prog`'s 61-module closure and are proven before any row that owes the three-generation fixpoint build. One author call is open, whether condition 1 reaches the whole tree or only the compiler's diagnostics, and it sorts `EV3` and `EV5` through `EV11` | none |
| [[arcs/custody-executes-arc]] | [[goals/password-manager]] | 7 rows, none started. Opened 2026-09-23 on condition 5, the first of that goal's five conditions to take an arc. Takes what stands between the custody type and a running program: the carrier `Secret` has at the front peel, the body each of its three externs reaches, the zeroize under `secret-wipe`, a root with an entry, and the phase that judges it. [[arcs/lowering-and-emit-arc]] owns Phase 12 and the leak fixture that serves the goal's condition 1, [[arcs/sys-face-arc]] owns the twelve `.port` declarations missing a routing row, and [[arcs/bridge-arc]] reads the same `E40` as evidence. Rows spell `CU`. The author call over whether `E40`'s remaining custody build comes forward is open and sorts the rows three ways, and condition 5's own observation may name the wrong table, which `CU1`'s ruling decides | none |
| [[arcs/concurrency-arc]] | [[goals/enforcement]] | 11 rows, none started. Opened 2026-10-01 on condition 1 from queue row FE9, homing the four `bug-classes` concurrency classes no roster held: data races, deadlock, time-of-check to time-of-use, memory ordering. In-process races and ordering hold by construction and `CC1` to `CC3` pin it; the shared pool, pipes, sockets and path naming are laws | none |
| [[arcs/chirality-machine-arc]] | [[goals/chirality-machine]] | 23 rows, none started. Opened 2026-10-01 on conditions 3 to 7 and 9 to 11, and the unheld halves of 8 and 12: the step machine, the binary encoding, crossings, tags, alarms and privilege, the memory model, the direct translation and the differential gate. Conditions 1 and 2 stay on [[arcs/enforcement-arc]] and [[arcs/independent-judgment-arc]], the register root and the bounds on [[arcs/ownership-and-trust-arc]]. Rows spell `CM`. `CM1` carries the golden-model call at `records/author-calls.md:81`, `CM9` a fork with no row yet, and `CM22` and `CM23` wait on the author's hardware deferral | none |
| [[arcs/key-custody-arc]] | [[goals/key-custody]] | 72 rows, none started. Opened 2026-10-01 on all twelve conditions in the parts no standing arc holds: the lock, the key's states, the stall's works, bundles, factors, expiry, reach, compartments and views, the register root, the layers G1 to G4, the interaction processes, and nine `research` rows. The seal, the nonce, the index, the derivation, the permutation, Shamir, the wipe, the zero contract and the regions stay on `crypto-primitives`, `native-protocol`, `custody-executes` and `memory-discipline`. Rows spell `KC`. `KC10` carries the no-root call at `records/author-calls.md:79` and collides with `ownership-and-trust/O14`, `KC61` the RR-C call at `:80`, and fifteen decision rows carry the audit's open questions 3 to 17 | none |
| [[arcs/unknown-program-arc]] | [[goals/enforcement]] | 23 rows, none started. Condition 1, with the adversarial half `UNWRITTEN`. Opened 2026-11-08 from the ruling at `records/author-calls.md:758`, `docs/banks/attack-position.md` Shard 8 and FD-175: a program nobody trusted run under fuel against gates. Realizes `enforcement/N74` and `N75` | none |
| [[arcs/clock-arc]] | [[goals/ambient-primitives]] | 12 rows, none started. Opened 2026-11-08 on condition 1: the crossing record (`TI1`, `TI2`), the fixed-day hinge, Gregorian, Julian and ISO week calendars, `Duration` against `Period`, zones over pinned tzdata, EDTF spans, rendering, the wrapper census and the consumers. `:754` blocks the crossing; the pure groups wait on nothing. | none; arc-local `TI` ids |
| [[arcs/shrednet-arc]] | [[goals/own-web]] | 49 rows; SN1, SN3 and SN41 minted (E341, E339, E342), the rest open. Opened 2026-11-18 on condition 3 from the author's direction of that day: one connection type for every protocol, each protocol a narrowing of it, frames reserving the seal slot and per-hop envelope, reach by identity under rules, every part built now in an insecure form marked in its type (`SN1`) and each secure upgrade its own row behind a `crypto-primitives` row (`SN30` to `SN36`). `sock-send-fd`, the unix server half and listen-side AF_INET stay with `native-window/W5`, `sys-face/SF5` and `native-protocol/N3`; `SN37` carries the `native-protocol` attribution correction. `SN6` ruled 2026-11-18: a socket is an address | none; arc-local `SN` ids |
| [[arcs/audio-dsp-arc]] | [[goals/robo-synth]] | 14 rows, none started. Opened 2026-11-21 on conditions 1 and 2 and the recording half of 3: fixed-point audio formats with the scale in the type, the signal primitives, the patch, WAV in and out, the reference-render gate. Paused the same day | none, arc-local `WV` |
| [[arcs/voice-arc]] | [[goals/robo-synth]] | 13 rows, none started. Opened 2026-11-21 on conditions 3 to 5: the phoneme inventory and formant table, the mouth track over any source, shared and per-note mouths, the floaty controls, phonemes and typed text in. Paused the same day | none, arc-local `VO` |
| [[arcs/synth-tui-arc]] | [[goals/robo-synth]] | 12 rows, none started. Opened 2026-11-21 on conditions 7 and 8: the output route, one poll loop over keys and audio, a note model with no key release, the editor screens, the pty-fed session gate. Paused the same day | none, arc-local `UI` |
| [[arcs/geometry-arc]] | [[goals/display]] | 12 rows, none started. Opened 2026-11-22 on the author's word after the partition ruling (`records/author-calls.md:518`): region, partition, hit query, the inverse gate, tolerance and capture as profiles above an exact floor, and the grid, scriba and glyph instances | none, arc-local `GE` |
| [[arcs/alarm-response-arc]] | `UNWRITTEN` (`records/author-calls.md:823`) | 24 rows, none started. Opened 2026-11-22 from the author's rulings of that day (`records/author-calls.md:819` to `:822`): the bad-input response ladder as one primitive set every port uses (drop, record, throttle, challenge, attenuate, rotate, quarantine, restart, halt), evidence budgets with profile refill, the forgery count kept over the connection's life, and every rung resetting to safe. The supervisor is the first consumer, shrednet the next; `AR19` to `AR24` are registered for shrednet, crypto and enforcement | none, arc-local `AR` |

Nine of the fifty hold a reserved `E` band, [[arcs/scriba-arc]] holds the
`S` namespace and [[arcs/native-protocol-arc]] holds the `N` namespace.
[[arcs/unit-lane-arc]] holds a band and still spells its own rows with the
same `N` letter, arc-local. The other thirty-nine cannot mint an element today,
and
`docs/decisions/decision-work-ids.md` settles the arc-local row id that lets
them name their work anyway. Every one of the twenty-seven spells its scheme in its own
`reserved element block:` field, and `ledger-lint` check V fails an arc that
holds neither a band nor a scheme.

⚑ **The nine are counted 2026-09-18 from each arc file's own `reserved element
block:` field, and the table above reads `none` for four of them.**
[[arcs/coding-turn-arc]], [[arcs/part-split-arc]] and
[[arcs/tool-authority-arc]] each reserve `E240-E259` and
[[arcs/text-tools-arc]] reserves `E260-E263`, all four under
`docs/decisions/decision-lane-split.md`, so four cells above are owed a change.
The count reads the arc files because that field is what check V reads.

A goal with no arc is a different shape and `docs/goals/README.md` states when
it is legitimate.
