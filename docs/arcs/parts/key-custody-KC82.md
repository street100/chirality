---
row: key-custody/KC82
arc: key-custody
title: the ceremony as one whole, configured by profile: the handling every recombination runs, factors present, register custody, an atomic section, derive what the operation needs, shred the whole (`records/author-calls.md:605`), composed from `KC62`, `KC74`, `KC75`, `KC76` and the factor set `KC83`, each checking its own seam (`:607`). Factors are always required, so no profile opens anything without them. What a ceremony asks is set only by a named profile checked by conformance, its composite type satisfying the target's requirement type (`docs/decisions/decision-profiles.md:79-82`), and the canonical profile is the most hardened. Its uses are every recombination, unlock (`KC20`), grant, succession start and clock change (`KC73`) (`:610`). Conditions 3, 4 and 11
kind: law
origin: new
req: 2, 3
status: blocked
needs-author: [N1]
updated: 2026-10-02
---

# key-custody/KC82: the ceremony as one whole, configured by profile

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

The governing note is [[decisions/decision-ceremony]], settled 2026-10-02 from
the author's rulings at `records/author-calls.md:599` and `:604` to `:611`. This
design works under it and re-decides none of it. The note's §Left open assigns
this row one question: how the pieces compose into one whole, and what each seam
checks (`docs/decisions/decision-ceremony.md:157-158`).

## 1. The obligation

- **The row:** one handling runs every recombination, whatever the use. It is
  composed of distinct pieces, each checking its own seam and each verified by
  the others, so that capturing one piece yields as little as the structure can
  make it yield. Factors are required by every configuration. What a ceremony
  asks of a person is set by a named profile alone, checked by conformance, and
  the canonical profile asks the most.
- **Serves:** requirement 2 of [[arcs/key-custody-arc]], *"A key is whole only
  inside one work, and access is a successful open under a seal that commits to
  its key and binding"*, and requirement 3, *"Factors are the only unlock, the
  split names its rung, and every step a person takes is written with what it
  protects"*.
- **Goal:** [[goals/key-custody]], conditions 3, 4 and 11.
- **What the author weighs most:** *"The ceremony and factors bit needs to be
  really fleshed out and secure because its going to be used everywhere quick"*
  (`records/author-calls.md:610`). The shapes in §4 are judged on six tests drawn
  from the note: one handling for every use (`docs/decisions/decision-ceremony.md:52-54`),
  each piece checking a distinct seam and verified by the others (`:72-75`),
  factors always required (`:55-56`), the profile as the only configuration
  (`:57-63`), the canonical profile most hardened (`:64-66`), and what a single
  captured piece yields (`:125-127`).

## 2. What the tree holds

Measured 2026-10-02 at `bf1b801`.

- **Banks:** four name the concept. [[banks/evidence-and-split]] holds the
  guarded combine as a leg of the split-role, `E54`, *"a substrate-provided role
  a module requires and a profile supplies"*, whose require/supply seam,
  guarded combine and per-axis tiers are all unbuilt
  (`docs/banks/evidence-and-split.md:195-214`). [[banks/capability]] holds
  non-forgeability as four mechanisms at four tiers, three built against a
  program and the fourth, the reflective floor, unbuilt
  (`docs/banks/capability.md:131-165`). [[banks/memory]] holds the zeroing
  floor. [[banks/effect-and-alarm]] holds the alarm as a crossing, BUILD on
  `E26` and off the algebra (`docs/banks/effect-and-alarm.md:154-172`). The
  ceremony has no bank of its own. It is a composition of shards these four
  banks already place, so the run builds none.

### The pieces it composes

Every piece is a roster row, open and unminted. None has code.

| piece | holds | where | state |
|---|---|---|---|
| `KC62` | RR-spec: the first key of one unlock in registers only, an atomic section with interrupts off, immediate overwrite, the operations load, seal, view, derive and shred | `docs/arcs/key-custody-arc.md:343` | open, waits on `KC10` (ruled) and `KC3` |
| `KC74` | the chained record of every grant, revocation, ceremony and shred, each entry chained by a digest over the permutation | `:498` | open |
| `KC75` | a factor's input and a ceremony's prompt cross only a seam whose type names the trusted device and the caller that asked, widened 2026-10-02 to any caller | `:499` | open |
| `KC76` | invoking a ceremony needs a capability only the works its profile names hold, and that capability is one of its factors | `:500` | open |
| `KC83` | the factor set: the person's factors plus the capabilities the ceremony names, set by the profile and always non-empty | `:552` | open, designed after this row |
| `KC31`, `KC32`, `KC42` | challenge and mask; the person's factors; the factor pipeline | `:312`, `:313`, `:323` | open |

`.planning/ROOT-AUDIT.md:212` (R20) gives the definition of *guarded* that
these pieces carry: *"The combine runs with factors present, in register
custody, inside an atomic section with interrupts off. It derives only what the
operation needs and shreds the whole before it returns. Its inputs and output
are linear, its run is an effect in the row, and its output never crosses a port
whole."*

### The uses

| use | row | state |
|---|---|---|
| unlock | `KC20` (`docs/arcs/key-custody-arc.md:301`) | open, waits on `KC22`, `KC31` |
| clock change | `KC73` (`:497`) | open |
| succession start | `KC84`, the dedication (`:553`) | open, waits on `KC82`, `KC83` |
| grant | the broker's grant, `E43` (`docs/elements/ledger.md:237`, `design`) | grant and revoke have no code (`docs/definitions/status-ledger.md:205`) |
| successor admission | none | unrostered (`docs/decisions/decision-ceremony.md:96`) |

### Live code and the profile

| what exists | where | rung | reached by |
|---|---|---|---|
| the word *ceremony* in `lib/`, `prog/` or `tools/` as a mechanism | none. Three files match the word; `prog/prapanca/pipeline/log.chiral:13` uses it as plain English, the other two are tooling | absent | nothing |
| the linear `Secret`: opaque porttype, `secret-seal`, `secret-reveal`, `secret-wipe` | `lib/capability/secret.chiral:21`, `:36`, `:41`, `:45`; *"No crypto here"* at `:12-13` | SEEDED (`docs/definitions/status-ledger.md:207`) | fixtures |
| the profile form: four clause heads, `ports`, `target`, `memory`, `total` | `lib/surface/parse.chiral:717`, `:855-857`; any other head refused as `unknown profile clause` at `:872` | built | every compile of a profile |
| the target form: `(require name ty)` pairs, the requirement type | `lib/surface/parse.chiral:716`, `:783-800`; `lib/typing/kernel.chiral:48-49` | built as parse | every compile of a target |
| the profile's port set checked at emit | `lib/lowering/compile-emit.chiral` line 356, `manifest-offender` | ENFORCED (`docs/definitions/status-ledger.md:177`) | Phase 4, Phase 5 |
| requirement-against-provided subtyping, the half that would check a ceremony ask | none | unbuilt (`docs/definitions/status-ledger.md:177`; `docs/decisions/decision-profiles.md:83-85` orders it after the subtype feature) | nothing |
| the profile's guarantees field | `docs/decisions/decision-program-kinds.md:79` requires it; the parser knows no such head (`lib/surface/parse.chiral:855-857`) | ruled, unbuilt | nothing |
| a canonical profile | no file names one. The phrase occurs only in `docs/decisions/decision-ceremony.md` and `docs/arcs/key-custody-arc.md` | absent | nothing |
| critical sections, `E42`'s supervisor | `lib/runtime/supervisor.chiral`, 139 lines, reached only from fixtures; its register-root half is on the deferred track (`docs/elements/catalog.md:172`) | built, unreached | fixtures |
| the split-role, `E54` | `docs/elements/catalog.md:196`; `docs/elements/ledger.md:243` | DESIGNED, docs-only | nothing |
| the reflective floor, `E45`, what a running instance may reconfigure | `docs/elements/ledger.md:239` | SEEDED type-level; the fourth non-forgeability tier is unbuilt (`docs/banks/capability.md:159-165`) | nothing on a shipping path |

**The fact the shapes must meet.** The split-role already rules the seam this
row needs: *"A module that needs a split does not build one. It declares a
requirement for a `Split` provider. The profile must supply a conforming
provider"* (`docs/definitions/split-role.md:21-28`), and a provider below a
requirement's minimum tier per axis does not conform, its forced shortfall
carried as a typed gap (`:66-72`; `PRINCIPLES.md:191-198`). The ceremony is the
guarded-combine leg of that role, specialised to key custody.

**Scope.** Register custody is on the deferred ownership-and-trust track
(`docs/decisions/decision-scope.md:32-34`). `E40`, `E43` and `E54` are filed
`OT` (`docs/elements/ledger.md:236-237`, `:243`), and the 2026-09-13 amendment
leaves planning open and the build deferred (`docs/goals/key-custody.md:291-298`). Whether register custody reaches rung 1
is `KC61` (`docs/arcs/key-custody-arc.md:342`), waiting on the author
(`records/author-calls.md:600`).

## 3. The delta

§2 subtracts nothing that composes. Each piece is a row, and the tree holds the
seam vocabulary (porttypes with no constructor, linearity, the profile's frozen
port set, the target's requirement type, the split-role's require/supply). It
holds no whole. Five things are missing, and they are this row's:

1. **The run binding.** Nothing ties the pieces of one run together. Without it,
   a witness from one run can be spliced into another, and the pieces check
   their seams in isolation.
2. **The seam table.** Which piece checks what, which witness it hands on, and
   which other pieces verify that witness. R20 lists four pieces and four seams
   (`.planning/ROOT-AUDIT.md:212`); the profile's seam, the factor set's seam
   and the per-use pieces are unstated.
3. **One entry over every use.** The uses are five rows and one unrostered need
   (§2). Nothing makes them one handling; each use row could today design its
   own recombination.
4. **The ask and its order.** "Most hardened" needs an order on what a ceremony
   asks, a floor that excludes the empty ask, and a place in the profile for the
   ask to live.
5. **The yield of a captured piece.** Stated per piece, so the audit can test
   the composition against `:606` and `:607`.

**Verdict:** a real delta. The pieces stay their rows'. The composition, the
run binding, the entry over uses and the ask's type and order are KC82's.

## 4. The shapes

### Shape A: a ceremony process

- **Form:** one process holds the capabilities of every piece and runs the steps
  in order, calling each piece as a routine. Uses call the process.
- **Costs:** least. One process, one call per use.
- **Forbids:** a use that skips the process. It forbids nothing inside: the
  process sequences the checks and so can skip them, and its capture yields every
  piece at once. It fails the seam test (`records/author-calls.md:606`, `:607`)
  and the captured-piece test. It is the trusted combiner the ruling replaced.

### Shape B: an opaque provider in the split-role seam

- **Form:** the stall declares a ceremony requirement and the profile supplies
  any provider whose type conforms (`docs/definitions/split-role.md:21-28`). The
  provider's insides are its own.
- **Costs:** small for this row. It rides `E54`, which is docs-only.
- **Forbids:** a provider whose type misses the requirement. It leaves the
  provider's insides unstructured, so a conforming provider may be Shape A
  inside. The profile is the only configuration, which passes; the seam test is
  unmet, and the captured-piece yield is whatever the provider makes it.

### Shape C: a witness-bound run in the split-role seam

- **Form:** the five pieces are disjoint holders. Each mints one linear witness,
  a porttype with no constructor, at its own crossing and nowhere else. Every
  witness carries the run id, drawn from the record's head at the run's opening.
  The combine's crossing takes the product of all witnesses for the use and
  refuses a product whose run ids differ. The whole is a type, the ceremony's
  requirement type, and a run, the sequence below. No process holds it. The
  profile supplies each piece's provider through the split-role seam, and the
  requirement type is the product, so a provider of Shape A's form does not
  conform. What a ceremony asks is a field of the profile's guarantees, a total
  function from the closed set of uses to an ask.
- **Costs:** five witness porttypes, a closed `Use` type, an `Ask` type with its
  order, the run id, and a crossing between disjoint holders at each step. The
  profile check is stated and unrun until requirement-against-provided
  subtyping lands (`docs/definitions/status-ledger.md:177`). At rung 1 ring 0
  reads the section's window (`.planning/ROOT-AUDIT.md:105`, `:230`).
- **Forbids:** a recombination outside the combine, since the whole has no
  constructor and no type outside the section; a use that skips a piece, since a
  missing witness fails to typecheck; a splice across runs, refused at the
  combine; a piece certifying its own seam, since every witness is checked by a
  piece other than its minter; an empty ask, since the ask type has no empty
  inhabitant; and a profile that drops a piece, since the requirement type is
  the product.

### The run, under Shape C

| step | piece | checks | hands on | verified by |
|---|---|---|---|---|
| 1 invoke | `KC76` | the caller holds the invoke capability for use `u`. A call from a work the profile does not name fails to typecheck | `Invoked(u, caller)` | the type checker statically; `KC74`, which records the caller; `KC75`, which shows the caller to the person |
| 2 open | `KC74` | the chain verifies from its head, and the previous entry is closed | `Opened(n)`, the run id `n` bound to the head, `u` and the caller | `KC62`, which refuses a section without an open entry for `n`; the next run, which verifies this entry |
| 3 prompt | `KC75` | the prompt shows on the trusted device with `u`, the caller and a short form of `n`, and each answer comes from that device, sealed from the moment it is read (`KC42`) | `Answered(n, answers)` | the person, who sees who asked and for what; `KC83`; the commitment at step 5 |
| 4 ask | `KC83` | the factors present cover `ask(u)` from the profile: every person factor and every named capability, the set never empty | `Covered(n, u)` | the commitment at step 5, which refuses an absent or wrong share whatever `KC83` claims |
| 5 section | `KC62` | every witness carries `n`; the custody provider's rung meets the profile's floor; then the atomic section, register custody, recombine through `KC31`, the commitment check, derive only `labels(u)`, shred the whole | `Derived(n, labels(u))`, linear, and `Shredded(n)` | `KC74`, which closes only on `Shredded(n)`; the type, since the output carries only `labels(u)`; the shred test reading the cells as zero |
| 6 close | `KC74` | the entry for `n` closes with the shred receipt or the refusal and its step | `Closed(n)` | the next run's step 2, which refuses after an unclosed entry |
| 0 load | the profile | its composite satisfies the target's requirement type: every piece supplied, `ask(u)` at or above the target's floor for each `u`, the canonical target's floor the top | the instance | the checker at load; the emit check of the port set |

A refusal at any step closes the entry with that step named and raises the
alarm as a crossing (`docs/decisions/decision-effect-facets.md:72-76`). A use
that needs a piece of its own, the dedication for succession start, adds it to
the product for that use alone. The use type fixes the extra piece and no
profile can drop it.

### What a captured piece yields, under Shape C

| captured | yields | stopped by |
|---|---|---|
| `KC76`, the invoker | runs started at will | the person's prompt at step 3, the person and capability factors at steps 4 and 5, and the record of every run |
| `KC74`, the record | an altered or dropped entry | the chain at the next run's step 2. Truncation of the tail is detected only with an anchor outside the record (research owed, RQ2) |
| `KC75`, the prompt and input | the person's answers for the runs it sees, and a forged prompt | the capability factors, which do not cross `KC75` (`records/author-calls.md:611`), and the invoke capability. At rung 1 a host-typed password is read here (`KC42`) |
| `KC83`, the ask check | a claim that factors are present | the commitment at step 5, which checks shares; a capability factor's presence is checked at step 5 on the value itself |
| `KC62`, the section | the whole, for every run it performs | nothing in the composition. It is the one place the whole exists (`records/author-calls.md:604`). The design keeps it the smallest piece, entered only after four witnesses, deriving only `labels(u)`, its shred checked by `KC74`. Rung 2 converts it through `KC65` |
| the profile | a loosened ask | conformance at load against the target's floor, unbuilt today; the reflective floor `E45` against a running instance editing its profile, unbuilt |

**The tree does not settle the shape.** The split-role settles the seam a
provider sits in and leaves the provider's structure free, which is why Shapes B
and C both conform to it.

## 5. The call

- **Chosen:** Shape C, the witness-bound run in the split-role seam. It is the
  only shape that passes all six tests in §1: one entry over every use, a seam
  per piece with each witness checked by another piece, the empty ask
  unconstructible, the profile as the only configuration through the seam the
  split-role already rules, the canonical profile as the top of the ask order,
  and a captured piece other than the section yielding less than the whole. The
  section's capture yields the whole, which Q1 (b) makes irreducible
  (`records/author-calls.md:604`); Shape C confines it to the smallest piece and
  checks it on every side.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Does every use run the same handling, or may a use carry its own? | RESOLVED | One handling (`docs/decisions/decision-ceremony.md:52-54`). Uses differ in `labels(u)`, in `ask(u)`, and in the extra piece a use type fixes |
| 2 | Is the structure configurable per profile, or only the ask? | RESOLVED | Only the ask. The handling is fixed (`:52-54`), the profile sets what a ceremony asks of a person (`:57-63`), and the pieces are the structure `:606` puts everywhere a root was (`:72-75`) |
| 3 | Are the pieces disjoint holders? | RESOLVED | Yes. No origin certifies itself and capabilities are handed by facet to disjoint holders (`records/author-calls.md:607`); a piece sharing a holder with another is verified by itself |
| 4 | One ask per profile, or one per use? | RESOLVED | One per use, a total function over the closed `Use` type; a constant function is the single-ask profile. The note sets the ask per ceremony (`docs/decisions/decision-ceremony.md:67-69`) and the uses are several (`:88-97`) |
| 5 | Where does the ask live? | RESOLVED | In the profile's guarantees (`docs/decisions/decision-ceremony.md:61-63`; `docs/decisions/decision-program-kinds.md:79`). The parser clause is owed (U1) |
| 6 | What does "most hardened" order? | RESOLVED for the order's shape | `a ≤ b` when, for every use, `b`'s factor set contains `a`'s and `b`'s custody floor is at or above `a`'s. The canonical ask is the top over what the instance enrolled. What the top holds is DEFERRED to `KC83`, and the threshold at the top to `KC33` and `KC39` |
| 7 | How does a held capability count at the combine? | DEFERRED(`KC83`) | KC82 requires that a capability factor reach step 5 as its linear value, threaded through and returned, so its presence is checked on the value by a piece other than `KC83`. Whether it also contributes key material, which would put it under the commitment, is `KC83`'s (`docs/decisions/decision-ceremony.md:152-154`) |
| 8 | What the dedication adds to the run | DEFERRED(`KC84`) | KC82 requires the dedication to enter as a use with its own `labels(u)` and its own piece, fixed by the use type |
| 9 | Whether the section exists at rung 1 | DEFERRED(`KC61`) | The custody provider carries its rung in its type; a forced shortfall is a typed gap (`docs/definitions/split-role.md:66-72`) |
| 10 | Is every serve a ceremony run? | DEFERRED(`KC22`) | Every recombination is (`records/author-calls.md:605`). What the stall holds between operations decides how often a serve recombines |
| 11 | Retry limits on a refused run | DEFERRED(`KC40`) | the anchor's retry limit |
| 12 | A broken record: refuse every use, or run and alarm? | **NEEDS-AUTHOR (N1)** | below |

### N1: what a ceremony does when the record is broken

**Plainly.** Every run first checks the chained record of earlier runs. If an
entry was altered or removed, the ceremony can refuse to run until the break is
dealt with, or run and raise an alarm. Refusing keeps the check meaningful, since
a ceremony that runs over a broken record has one of its pieces switched off. It
also locks the person out, and dealing with the break is itself a recombination,
which is a ceremony.

**Options.** (a) Refuse every use in every profile, with one exit: a re-genesis
use whose ask is the canonical top, every enrolled factor and every named
capability, which records the break as the first entry of a new chain and raises
the alarm. (b) Refuse in the canonical profile, and let a lighter profile set
alarm-and-run as a guarantee. (c) Alarm and run everywhere.

**Recommendation: (a).** A record that does not gate anything checks nothing,
and `:607` asks that each piece be verified by the others. The re-genesis use
answers the lockout without a second path around the ceremony, and its top ask
makes forging a break costlier than the break it hides. Re-genesis is
unrostered (U4).

## 6. The mint packet

- **Elements:** one. The run binding, the seam table, the entry over uses, and
  the ask's type and order constrain each other: the product type is the
  requirement, the ask is checked against it, and the run id binds the product.
  The pieces stay their own rows and mint on their own.
- **Band:** `UNASSIGNED`. The arc reserves no element block
  (`docs/arcs/key-custody-arc.md:30`).
- **Catalog row:**
  `| E<NN> | Ceremony: one witness-bound run for every recombination, its ask set by profile | unbuilt; composes key-custody/KC62, KC74, KC75, KC76, KC83 | key ceremonies, guarded combine, separation of duty (`PAPER`) | OT |`
- **Ledger row:** under `## TR · Trust, custody & security`,
  `| E<NN> | ceremony | design | Ceremony: witness-bound run over every use, ask set by profile, the guarded-combine leg of E54 | OT |`
- **Size:** one module of about 300 lines (five witness porttypes, `Use`, `Ask`
  and its order, the run's signature, the requirement type), one parser clause
  for guarantees of about 50 lines (U1), and one gate of about 150 lines whose
  mutants each capture one piece: a forged witness, a cross-run splice, a
  missing witness, an empty ask, a loosened canonical ask. Basis:
  `lib/capability/secret.chiral` spends 56 lines on one porttype and three
  externs, and each profile clause in `lib/surface/parse.chiral:851-905` costs
  tens of lines. Unmeasured beyond that. The build waits on every piece, on
  `records/author-calls.md:53`, and on the deferred track.
- **Related:** [[decisions/decision-ceremony]], [[definitions/split-role]],
  [[decisions/decision-profiles]], `E54`, `E43`, `E45`, `E40`.

## Residue

### Needed and unrostered

| # | need | evidence |
|---|---|---|
| U1 | the profile's guarantees clause in the parser, carrying `ask(u)` | `docs/decisions/decision-program-kinds.md:79` requires guarantees; `lib/surface/parse.chiral:855-857` knows four heads and `:872` refuses any other. Named unrostered at `docs/arcs/key-custody-arc.md:575-577` |
| U2 | the canonical profile: which profile a person who configures nothing gets, and a gate that its ask is the top | no file names a canonical profile (§2); `docs/decisions/decision-ceremony.md:64-66` rules it the default |
| U3 | requirement-against-provided subtyping, without which the ask is stated and unchecked | `docs/definitions/status-ledger.md:177`; `docs/decisions/decision-profiles.md:83-85`. No row in `docs/arcs/` or `docs/goals/` names it, measured by grep 2026-10-02 |
| U4 | re-genesis of a broken record, if N1 takes (a) or (b) | N1 |
| U5 | successor admission as a ceremony use | `docs/decisions/decision-ceremony.md:96` |

### Research owed

| # | question | bears on |
|---|---|---|
| RQ1 | published key-ceremony practice, such as root-zone signing ceremonies and HSM M-of-N role separation: which role checks what, and how the script and its witnesses are verified | the seam table |
| RQ2 | tamper-evident logs: hash-chained and forward-secure logging, and what detects deletion of the tail | step 2, N1, `KC74` |
| RQ3 | register-only and cache-only key handling beyond TRESOR, and atomic sections with interrupts off on Linux | step 5, extends `KC3` |
| RQ4 | trusted path and secure attention practice for a prompt that names its caller | step 3, `KC75` |
| RQ5 | separation of duty and the two-person rule set against a quorum of like instances | the reading of `records/author-calls.md:606` |
| RQ6 | schemes that bind a held capability or a hardware token's answer into a threshold recombination | question 7, `KC83`, beside `KC7` |

### Honest limits

- **The section's capture yields the whole.** No composition removes it; Shape C
  confines it. At rung 1 ring 0 reads the window (`.planning/ROOT-AUDIT.md:105`,
  `:230`).
- **The profile check is unrun** until U3 lands, and a running instance editing
  its own profile is stopped only by `E45`'s unbuilt floor.
- **Nothing here builds yet.** Every piece is open and unminted, and the track is
  deferred.
