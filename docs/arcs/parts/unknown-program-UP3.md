---
row: unknown-program/UP3
arc: unknown-program
title: the verdict record. Every battery gate answers one record of its judgment over a program, carrying the subject, the inputs, the fuel, the trace digest, the outcome with its evidence, and a kind (proof, gate or evidence) derived from the gate's registration; the record's constructor is kept, its mint takes the run's own observation, and its binding fields stop a genuine verdict counting for other bytes, another admission or another build of the cell. The kernel's diagnostic vocabulary says it through one `Reason` arm
kind: law
origin: bind
req: 4, with 2 and 5 as consumers
status: draft
updated: 2026-11-22
---

# unknown-program/UP3: the verdict record

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

Measured 2026-11-22 at `HEAD` `47d7d13a`; audited the same day at `a4af78fb`,
where `E378`'s SPEC is committed (`4aa4b294`) and cited from §7. The working
tree carries other lanes' uncommitted edits; of the files cited below only
`E359`'s SPEC is touched (its lines 526, 554-555 and 619, none cited here). The
arc file's roster state for this row is the orchestrating session's to set;
the scaffold was written by hand and the row's state cell left as it stood.

## 1. The obligation

- **The row** (`docs/arcs/unknown-program-arc.md:165`): every battery gate
  answers one value that carries what it judged, on what, with what fuel, over
  which trace, with what result and of what kind, so that a guard, a person
  and a later reader can each decide what the verdict is worth from the value
  alone. Its ⚑ note of 2026-11-19 adds that this row keeps the record's
  constructor, which `E359`'s stage transitions take as evidence.
- **Serves:** requirement 4 of [[arcs/unknown-program-arc]] (`:131-134`), "A
  verdict is a value with its evidence and a kind. Each gate answers in the
  `Judg`/`Reason` vocabulary with its inputs, fuel and trace digest, marked
  proof, gate or evidence. Observed: a statistical pass or a scanner's silence
  carries kind evidence, and no evidence verdict admits a program alone."
  Requirement 2 (`:122-126`) counts verdicts per class, and requirement 5
  (`:135-150`) admits on a record that "covers every class with no failing
  verdict"; both read this row's value.
- **Goal:** [[goals/enforcement]] condition 6 (`docs/goals/enforcement.md:243-262`),
  "no failing verdict and no evidence verdict standing alone", and condition 2's
  cell J, defined at `docs/definitions/bug-classes.md:27` as "a `Judg` or
  `Reason` constructor in `lib/typing/diag.chiral` can say the class".
- **What must become true.** A battery verdict exists only as a value built from
  a run or a check that happened, over the bytes it names. Its kind is fixed by
  the gate that judged and the outcome, and no caller supplies it. A verdict
  for other bytes, for another admission, or from a cell build that has since
  changed does not count. A host stop or an envelope alarm is never a verdict.
  The record is digested and stored so that a reader other than its producer can
  check it.

## 2. What the tree holds

### The bank

[[banks/attack-position]] Shard 8 (`docs/banks/attack-position.md:142-173`) is
the position the verdicts are about: 26 rows, the last the residue no gate
decides (`:173`), so 25 classes carry verdicts, matching requirement 2's count
(`docs/arcs/unknown-program-arc.md:122`). Two of its rows already say which
outcomes are evidence: dudect's pass "is recorded as evidence only" (`:154`)
and a pattern scanner is imprecise (`:168`). "Shard 8, the act of admitting"
(`:415-431`) holds the admission's own classes, replay of an admission among
them (`:422`), and "Shard 3, the gate log" (`:352-366`) holds a forged result
line read out of a log (`:358`). **No shard sweeps the verdict record as a
position**: a value one party builds and another reads to decide admission.
§5b carries that sweep for this design, and the shard is residue (§7 item 1).

[[banks/evidence-and-split]] gives the word: evidence "is not proof. It is what
you fall back on when proof runs out" (`docs/banks/evidence-and-split.md:38-39`),
which is requirement 4's third kind.

### The shards

| what exists | where | rung | reached by |
|---|---|---|---|
| the checker's refusal vocabulary: `Judg`, 52 arms, for judgments "whose only evidence is the form they refused"; `Reason`, 11 arms, "ONE `Reason` constructor per EVIDENCE SHAPE, never per message" | `lib/typing/diag.chiral:101`, `:133-156`, the rule at `:12-18` | ENFORCED in part ([[goals/enforcement]] condition 2) | `typing/kernel`, `module/loader`, `typing/port-gate` |
| a `Reason` arm carrying another module's record, joined and never copied: `r-skipped (chain (List SkRec))` | `lib/typing/diag.chiral:57`, `:147` | built | the lowering's skip chain |
| a `Reason` arm added by a later element and built outside the kernel: `r-port`, `E261` | `lib/typing/diag.chiral:154-156`, built at `lib/typing/port-gate.chiral:110`; each new arm costs 8 accessor cases (`:174`, `:228`, `:246`, `:262`, `:300`, `:316`, `:365`, `:785`) | built | `typing/port-gate` |
| the accessor pattern: every `case` on a diagnostic sum inside a small accessor | `lib/typing/diag.chiral:20-25` | built | every diagnostic sum |
| the test floor's verdict: `GateR` green, red or inadequate, `gate-verdict` a pure total fold over observations, and a `Gate` unconstructible without a run mutant | `lib/evidence/test-floor.chiral:622`, `:642-645`, `:739`; `MutRun` at `:486` | ENFORCED (Phase 2) | the suite's native floor |
| provenance as a closed, ranked sum, an unlabelled rank 4 unwritable: `ExProv`, `prov-rank` | `lib/evidence/expect.chiral:20-50` | built | `gate-verdict`'s rank floor |
| an observation sum with no text arm, so a rendering cannot decide a verdict | `lib/evidence/expect.chiral:58-70` | built | the floor |
| a capability that buys detection of a forged producer and no prevention: `Builder`, "a `->` def can construct a `(builder …)` and call the cap-taking observer anyway" | `lib/evidence/test-floor.chiral:66-80` | built | the floor |
| "verdicts are values" and "A verdict nothing consults is not a gate" | `lib/evidence/ddc.chiral:36-40`, `:199-200` | unreached since the C leg's removal (`:195-197`) | `bytes=?` only |
| the host's third ending, which judges nothing about the subject: exit 99 with one reserved line, read by code and line together | `lib/evidence/host-stop.chiral:1-11`, `:18`, `:20` | built (`E257`) | `evidence/gate-judge`, `evidence/test-floor` |
| the judge floor's closure rule: no module under `typing/` in a judge's imports | `lib/evidence/gate-judge.chiral:6-11`, ruled at `records/author-calls.md:545` | built (`E208`) | 39 tracked `prog/gate-*.chiral` judges at `47d7d13a` |
| fuel out as a value in the reference evaluator, `r-oot` | `lib/lowering/tal/eval.chiral:34` | SEEDED, nothing imports it (`docs/definitions/status-ledger.md:240`) | nothing |
| the checker's own verdict as a value, `Verdict`: `v-accepted`, `v-rejected`, `v-wrong-carrier`, and `v-fuel` reserved | `lib/typing/kernel-core.chiral:38-43`, the reservation at `:20` | `v-accepted` built, named by no module outside `kernel-core` (grep, 2026-11-22); `v-fuel` DESIGNED | nothing outside the kernel; the proof kind's observation wraps it |
| kept constructors: `enforcement/N54`, "only the defining module builds a value of it or cases one open", per type | `docs/arcs/enforcement-arc.md:608`; blocked on `N53` (`:607`), specced as `E331` | DESIGNED | nothing; `E359` waits on it |
| SHA-256 | `E248`, ledger `design`; its hash step unbuilt | `docs/elements/specs/E359-unchecked-code-runs-only-under-SPEC.md:75` (the measurement) | nothing |
| the append-only record: only the row's holder appends, append-only by type, an anchor outside it answering alteration and truncation | `key-custody/KC74`, open (`docs/arcs/key-custody-arc.md:498`) | none | nothing |
| refusal-sum discovery: a sum with an arm in the failing vocabulary (rule D), or carried only by failing arms (rule C), is found and must be profiled or declared | `docs/elements/specs/E361-refusal-sums-SPEC.md:33-41`; rules at `docs/arcs/parts/enforcement-N90.md:128-133` | specced, audited | Phase 161, unbuilt |
| the kernel's refusal census, `judg arms with a dispatched refusal fixture: <n> of 52` | `docs/elements/specs/E210-gate-census-SPEC.md:31-42` | specced, audited | Phase 161, unbuilt |

`E210` and `E361` census refusal sites and refusal sums of the checked tree.
Neither holds a record of a run, a fuel figure, a trace or a kind. A grep for a
`data` type whose name ends in `Verdict` or `Evid` over `lib/` and `prog/`
on 2026-11-22 found three, each named `Verdict`: the totality checker's
(`lib/typing/totality.chiral:50`), the kernel's (`lib/typing/kernel-core.chiral:39`,
the row above) and the tal executor conformance verdict
(`lib/lowering/tal/spec.chiral:50`). Each is one checker's or executor's answer
and carries no subject digest, fuel, trace or kind, so none is this row's
record. The name is taken three times, and a blob shares one namespace
(`docs/arcs/enforcement-arc.md:607`), so the record here is `BvVerdict`.

### What the consumers expect

| consumer | expects of this row | where |
|---|---|---|
| `E359` step 4 | each transition takes evidence whose constructor its producer keeps under `N54`; "a `UP3` record any module can build lets any holder of the previous stage pass the guard with an invented verdict" | `docs/elements/specs/E359-unchecked-code-runs-only-under-SPEC.md:108`, `:404-412` |
| `E359` step 6 | stage 1's static judges "collect `UP3` records"; a hit gives `ev-static-hit` | `:667-679` |
| `E359` step 7 | the battery route: "the record covers every Shard 8 class, no failing verdict, no evidence verdict standing alone"; row B2 "an evidence verdict alone does not move" | `:681-695` |
| `E359` step 3 | `KC74` entries carry "stage change with the verdict-record digests", digested with `E248`'s SHA-256 | `:336-344` |
| `E359` step 1 | the law's failing event is `ev-fail (cause Str)`, a cause in text | `:249-251` |
| `E359` residue | "the verdict record's constructor kept to its producer under `N54`, so a stage guard reads no forged verdict" | `:841-842` |
| `E378` (`UP24`) | "one `UP3` verdict per program, kind gate, over the runs it observed"; a run counts at an observed `exit_group`; a seal refusal at entry is "an envelope alarm … and no verdict"; "the verdict is built by the supervisor from its own reads into a `UP3` record; the program's stdout and stderr are never parsed"; 30 to 50 lines assemble it | `docs/arcs/parts/unknown-program-UP24.md:4`, `:288-291`, `:360-364`, `:437`, `:505` |
| `UP25`'s guard | "at each start the cell evaluates it against the `UP3` verdict records, and the evaluation (the verdict digests read, the classes required, the answer) is a `KC74` entry" | `docs/arcs/parts/unknown-program-UP25.md:247` |
| `UP25`'s prompt | `KC75` shows "the stage 1 verdicts, the Shard 8 classes passed so far and those pending" | `:247` |
| `UP25` question 8 | a refused digest is re-admissible "only when the refusing verdict is overturned by a revisit of its gate" | `:503` |
| `UP8`, `UP17` | dudect's pass is evidence; "a scan's hit is a verdict and its silence evidence" | `docs/arcs/unknown-program-arc.md:170`, `:179` |

So the kind belongs to an outcome of a gate: the same scanner answers a gate
verdict when it hits and an evidence verdict when silent (`:179`).

### Prior art

- **The evidence kind.** dudect: a pass holds "up to a certain number of
  measurements" (FD-175 §4, `records/findings.md:5596`, DUDECT16:421-422), and
  "t-values less than 5 does not necessarily imply that the function is
  constant-time" (DUDECTRS:435).
- **A verdict keyed by the checker that made it.** FD-121
  (`records/findings.md:4131`): every pinned cache of a checker's verdict binds
  the checker's identity and answers an upgrade by invalidating everything;
  "no pinned source keeps an old verdict at a lower trust tier" and "none
  authenticates the version field".
- **A verdict signed over a digest.** FD-112 (`records/findings.md:3940`): each
  rebuilder signs its own list of digests and "the verdict is left to whoever
  reads the signatures"; Guix stores no agreement and recomputes it each run;
  SHA-256 is the output digest in every practice surveyed.
- **The consumer validates.** FD-175 §1: "Bugs in the code consumer compromise
  safety whereas bugs in the code producer cannot" (PCCAPFE00:480-481).
- **Unpinned, owed research** (§7 item 2): IETF RATS (RFC 9334), which separates
  Evidence from Attestation Results and names freshness against replay, and
  in-toto's statement form, which binds a predicate to subject digests. Neither
  is in `records/findings.md` (grep for `9334`, `RATS`, `in-toto`, `attest` in
  FD headings, 2026-11-22, no match).

## 3. The delta

Subtracting §2:

1. **The record type.** No value carries subject digest, inputs, fuel, trace
   digest, outcome evidence and kind together. `GateR` judges the tree's own
   gates against fixtures and holds none of these fields.
2. **The kind and its derivation.** `ExProv` ranks where an expected value came
   from; nothing ranks what a pass establishes. Requirement 4's three kinds,
   and the rule that fixes a verdict's kind from its gate and outcome, exist
   nowhere.
3. **The class and gate vocabulary.** The 25 Shard 8 classes, and the gates that
   answer them, are rows in a bank and a roster. No closed sum names them, so
   coverage "of every class" has nothing to count over.
4. **Unforgeability and binding.** `N54` is the form for a kept constructor and
   is unbuilt. Nothing says what a verdict's mint takes, so a kept constructor
   alone still lets any importer of the mint assert a pass. Nothing binds a
   verdict to the bytes, the admission and the cell build it judged under.
5. **The `Reason` arm.** Cell J needs a constructor in `diag.chiral` that can say
   a battery class. None can.
6. **Storage for a third reader.** `E359` records verdict digests in `KC74`. No
   home holds the record a digest names, and no check reads a stored record
   back against its name.

**Verdict:** a real delta, six parts, none built.

## 4. The shapes

Two forks. The `Reason` tie is settled by the tree; the record's construction
is a real choice.

### The tie to `Reason`: the tree settles it

`diag.chiral:12-18` puts a judgment whose only evidence is its subject in
`Judg` and gives each evidence shape one `Reason` arm. A battery verdict carries
evidence, so its classes are no `Judg` arms. `r-skipped` (`:57`, `:147`) is the
form for a record owned by another module, joined by one arm, and `r-port`
(`:154-156`, `E261`) is the form for an arm a later element adds and its own
module builds. The arm is `r-verdict (class BvClass) (kind BvKind) (record
Bytes)`: the class and kind from a leaf vocabulary module, the record named by
its digest.

The arm carries the digest and leaves the record in its own module, because
the record's module imports the run cell's observation type (Shape B), and
`diag.chiral`'s importers include `typing/kernel` and `module/loader`: the
compiler would carry the cell. The leaf module imports the preludes alone, so
the compiler carries one closed vocabulary. A shape with one `Judg` arm per
class is refused by `:12-18`, and a shape that redefines cell J for battery
sums contradicts the row and requirement 4's text.

### Shape A: an asserted record

- **Form:** `BvVerdict` in its own module, its constructor kept under `N54`,
  minted by `vd-make` taking every field from the gate: subject, inputs, fuel,
  trace digest, outcome and kind.
- **Costs:** the least code, about one module and the arm.
- **Forbids:** construction outside the module. It leaves open any importer of
  `vd-make` asserting a pass for a run that never happened, and any gate
  stating its own kind. A reader must trust the producer. This is `Builder`'s
  standing, "DETECTION, not prevention" (`test-floor.chiral:71`), moved to the
  value that admits a program nobody trusted.

### Shape B: a derived record

- **Form:**
  - A leaf vocabulary module holds three closed sums: `BvClass`, the 25 Shard 8
    classes and the sealed-observation class `E378` answers (Shard 10); `BvKind`,
    proof, gate, evidence; `BvGate`, one arm per battery gate, with total
    functions giving each gate's classes, its pass kind and its run mutant's
    label.
  - The record module holds `BvVerdict`, its constructor kept under `N54`, a
    finding sum, one arm per evidence shape a failing verdict carries, and
    `BvObs`, a closed sum with one arm per producer, each arm wrapping that
    producer's observation type whose constructor the producer keeps: a run
    from the run cell and metered evaluator (`UP2`, `UP1`), a scan of stored
    bytes from the cell's store, the checker's acceptance. A gate is no
    producer: adding a producer is an edit to this sum, and no gate module
    defines a type the mint accepts.
  - A producer makes an observation from a request naming only the gate and
    the admission. It runs the gate's registered inputs at the gate's
    registered fuel (`UP23`'s corpus, fixed in the cell build), computes the
    subject digest over the bytes it ran, takes the run id from the admission
    value, reads its own image digest, and writes the gate into the
    observation. No caller supplies any of these.
  - The one mint, `vd-mint`, takes a gate and the observations of that gate's
    session over one subject, one or more (`E378`'s verdict folds several
    runs). It refuses a list whose observations disagree on subject digest,
    run id or producer digest, or name a gate other than the one given. It
    applies the gate's registered judge to the observations; the judge is a
    pure function in the gate's own module, reached through a total case on
    `BvGate` in the record module. The judge answers pass, fail with its
    finding, or no verdict (an envelope alarm, a gate not applicable), and on
    no verdict the mint builds nothing and hands the cause back for the
    cell's record. Subject digest, admission run id, producer digest, inputs
    digest and count, fuel given and spent, each run's end and trace digest
    are read off the observations through their modules' accessors. Outcome,
    class and kind are computed: the outcome by the judge, class and kind from
    the gate's registration and the outcome. No caller passes any of them.
  - The record's digest is SHA-256 over its canonical bytes. The mint alone
    writes the store's verdict records: it refuses a second record for the
    same gate, run id and producer digest, writes the record once under its
    digest, and appends the digest to a `KC74` entry for the run id, before
    returning and before any guard reads it. A reader takes a run id's verdict
    digests from `KC74` alone and reads each from the store against its
    digest; a stored record no `KC74` entry names is never read. The read-back
    takes a digest and the store, never caller bytes.
  - `vd-binds?` answers whether a record counts for an admission: its subject
    digest, run id and producer digest equal the admission's and the running
    cell's.
- **Costs:** two modules and the arm; an observation type with a kept
  constructor owed by each producer (`UP1`, `UP2`, and the checker under
  `N54`); every later gate element adds one `BvGate` arm, its three lines and
  one judge case, so the record module imports each gate's pure judge; a
  `KC74` entry per record; every cell rebuild re-runs every battery, since
  records from another producer digest do not count.
- **Forbids:** a pass with no run or check behind it, since no observation
  exists to mint from; a caller stating an outcome, a kind or a class, so a
  genuine failing run cannot be minted a pass; an observation made for one
  gate minted for another, or a gate run over inputs or fuel its caller
  chose; a gate re-run until it passes, since the second record at the same
  key is refused and the first stays in `KC74`; a genuine verdict counting
  for other bytes, another admission or another cell build; a host stop or
  an envelope alarm built as a verdict, since the judge's no-verdict answer
  builds nothing. It leaves to the battery's run mutants (`UP23`,
  `records/author-calls.md:549`) a gate's judge answering pass on an
  observation that should fail, which is the gate's correctness and outside
  any record.
- **Until `N54` lands.** `N54` is unbuilt and blocked on `N53`
  (`docs/arcs/enforcement-arc.md:607-608`), so every constructor in the tree
  leaves its module today. The record module, `BvObs`, the producers'
  observation types and the mint build after `N54` (§6 Builds after), as
  `E359` step 4, which takes them, does (`E359 SPEC:390`); before it no
  verdict exists to forge. The leaf vocabulary and the `Reason` arm mint
  nothing and may land first. A session that lands the record module before
  `N54` lands it with row V12, a census naming every module other than the
  record module that writes `BvVerdict`'s or `BvObs`'s constructors, and other
  than each producer that writes its observation's constructor: a grep, so
  detection, the standing `test-floor.chiral:66-80` states for `Builder`, and
  a named limit until `N54`.

### Shape C: a signed record

- **Form:** Shape B, and the cell signs each record under a key it holds, so a
  reader in another instance accepts a record without re-running it.
- **Costs:** a signing primitive and a cell key under custody, which the crypto
  and key-custody arcs hold unbuilt. FD-112 measured what a signature over a
  digest buys: the reader still works out agreement, and a collision passes
  honest signers.
- **Forbids:** nothing further inside one instance. Across instances it would
  admit a foreign record as evidence. The canonical profile refuses a lighter
  instance's unvetted output as input (`docs/arcs/parts/unknown-program-UP25.md:291`,
  on `docs/decisions/decision-ceremony.md:64-66`), so on the canonical profile
  Shape C buys nothing.

## 5. The call

- **Chosen:** Shape B, with the `Reason` tie as settled above. It is the only
  shape that holds `E359`'s constraint at `:108` against the importer of the
  mint as well as the importer of the type, and it makes the kind a property
  of the gate's registration, which requirement 4's observation ("a statistical
  pass or a scanner's silence carries kind evidence") can test. Shape A leaves
  the forged pass `E359` names. Shape C waits on crypto and buys nothing on the
  canonical profile.

### The kinds, stated

| kind | a pass establishes | holders today, by row |
|---|---|---|
| proof | the property for every input: the checker accepted the program with the rule that holds the class, the observation is its acceptance | a bound form (`records/author-calls.md:758`); linear handles (`checker-core/CK31`, `UP6`'s retirement, `docs/arcs/unknown-program-arc.md:168`); a flow proof (`UP7`'s exception, `:169`) |
| gate | the property over the stated inputs, re-derivable by re-running those inputs at that fuel to the same trace digest, from a detector whose run mutant is named | the deterministic comparators and detectors, `UP4` to `UP7`, `UP9` to `UP16`, `UP18` to `UP20`, `UP24`, each by its own row |
| evidence | less than either: a statistical test, a pattern scan's silence, a wall-time measurement, or a detector with no run mutant | `UP8` (`:170`); `UP17`'s silence (`:179`) |

A failing verdict refuses whatever its kind (`E359 SPEC:689`), so the kind
decides only what a pass counts for, which `E359` reads (`:692`).

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Is the record a `Reason` arm, `Judg` arms, or a type of its own? | RESOLVED | a type of its own joined by one `Reason` arm carrying class, kind and digest: `diag.chiral:12-18`, `r-skipped` at `:147`, `r-port` at `:154-156` (§4) |
| 2 | Who supplies the kind? | RESOLVED | the gate's registration and the outcome, computed in the mint; requirement 4 (`docs/arcs/unknown-program-arc.md:131-134`) and the scanner's two answers at `:179` |
| 3 | What is a pass from a detector with no run mutant? | RESOLVED: evidence | `records/author-calls.md:549`, "Gates without mutants are the first basic layer … but none are a trust sign"; `BvGate`'s mutant label is checked by `UP23`'s phase |
| 4 | What does the mint take, so a kept constructor is enough? | RESOLVED: a gate and the observations of its session, whose constructors their producers keep, and nothing a caller states; the outcome is the gate's registered judge applied inside the mint | `E359 SPEC:108` names the forged guard, and an outcome passed beside a genuine observation lets its holder mint a pass for a run that failed, the same invented verdict; `test-floor.chiral:66-80` names why a cap alone detects and does not prevent |
| 5 | Does a record survive a rebuild of the cell? | RESOLVED: no | FD-121: every pinned checker cache invalidates on upgrade, none keeps a lower tier; the canonical profile is the most hardened (`docs/decisions/decision-ceremony.md:64-66`) |
| 6 | Does a record from another instance count? | RESOLVED: not in this element, on any profile | the run id is bound to this instance's `KC74` head (`docs/arcs/parts/key-custody-KC82.md:204`), so a foreign record binds no local admission; the canonical profile refuses unvetted foreign input (`UP25.md:291`). A profile that would import records needs Shape C and a row of its own (§7 item 3) |
| 7 | Is fuel-out a verdict, and a host stop? | RESOLVED: fuel-out is an observation a gate judges; a host stop and an envelope alarm are neither observation nor verdict | requirement 1 (`docs/arcs/unknown-program-arc.md:117-121`) makes running out a value; `host-stop.chiral:1-6`; `UP24.md:360-364` |
| 8 | Which classes does a program's record have to cover? | DEFERRED(`E359`) | the required set and the counting are `E359` step 7's (`UP22` folded); `UP24.md:383` and its residue item 2 owe the sealed class's words to step 7 and requirement 2 |
| 9 | Does a proof verdict admit while a soundness hole is open? | DEFERRED(`E359`, `unknown-program/UP11`) | the checker's acceptance is false under an open hole (`docs/goals/enforcement.md:274-276`); stage 1 runs `UP11`'s detectors before any proof verdict is read (`E359 SPEC:667-675`) |
| 10 | What bytes does a trace digest cover? | DEFERRED(`unknown-program/UP1`, `unknown-program/UP2`) | the trace is the evaluator's and the cell's; this row fixes that its digest is SHA-256 and that the per-run detail sits in the store under it |
| 11 | May a gate be re-run under one admission until it passes? | RESOLVED: no; one record per gate, run id and producer digest, its digest logged in `KC74` at mint | any failing verdict refuses (`E359 SPEC:689`), which a re-run that hides the first answer would defeat; Shard 3 refuses a second line per (gate, mutant) for the same reason (`docs/banks/attack-position.md:362`) |
| 12 | Where does a reader find a run id's records? | RESOLVED: in `KC74`'s entries, never a store listing | `KC74` is append-only by type with an outside anchor (`docs/arcs/key-custody-arc.md:498`); a content digest proves a named record unaltered and says nothing of a record added beside it |

No NEEDS-AUTHOR. `records/author-calls.md:802`, who besides the cell may bar a
digest, stays open and does not reach this row: under every option a bar is
written on a failing verdict, and the record is the same.

## 5b. Position sweep: a verdict record read by a party that did not make it

The position is absent from [[banks/attack-position]] (§2). Its readers are the
stage guards (`E359`), a profile's early-use guard and the person at `KC75`'s
prompt (`UP25.md:247`), a reviewer of `KC74` afterwards, and another instance.
The classes below are read from the pinned CWE research view `CVCWECSV`
(`.planning/sources/CVCWECSV.txt`, line beside each id), with FD-112, FD-121
and Shard 3's gate log as published precedent. The bank shard and its `FD`
row are the session's (§7 item 1).

| class | CWE (`CVCWECSV`) | today | held by |
|---|---|---|---|
| the program under test spells a verdict on its output, or writes one where the cell reads | 117 (`:100`), 345 (`:303`) | no verdict exists | construction: the cell builds the record from its own reads; the program's output is never parsed (`UP24.md:437`); the store is the cell's (`E359` step 4) |
| in-tree code mints a pass with no run behind it | 345 (`:303`), 807 (`:655`) | `Builder` detects and does not prevent (`test-floor.chiral:66-80`) | type: the constructor kept under `N54`; the mint takes observations the producers keep (V6). The record module builds after `N54`; one landed earlier carries V12's census, detection and a named limit (§4, Until `N54` lands) |
| in-tree code holding a genuine failing observation mints a pass | 807 (`:655`), 345 (`:303`) | none | construction: the mint takes no outcome; the gate's registered judge computes it inside the mint (V8) |
| an observation made for one gate minted under another, or a gate run over inputs or fuel its caller chose to pass | 1023 (`:709`), 807 (`:655`) | none | construction: the producer runs the gate's registered inputs at its registered fuel and writes the gate into the observation; the mint refuses an observation naming another gate (V10) |
| a gate forging its own observation | 345 (`:303`) | none | type: a gate is no producer; `BvObs` is closed over the producers in the record module, and each producer keeps its observation's constructor |
| a gate re-run until it passes, its failing records left unread | 294 (`:254`), 636 (`:541`) | none | construction: a second record at the same gate, run id and producer digest is refused (V9), and every record's digest is in `KC74` at mint |
| a statistical pass or a scanner's silence counted as a gate pass | 1023 (`:709`) | no kind exists | construction: the kind is computed from `BvGate`'s pass kind and the outcome; the mint has no kind parameter. A mutant setting every pass kind to gate fails the evidence row |
| a pass from a detector with no run mutant counted as a gate pass | 1023 (`:709`) | none | construction: a `BvGate` whose mutant label is absent passes at evidence (`records/author-calls.md:549`); `UP23` checks each label runs and reddens |
| a genuine verdict replayed for other bytes | 294 (`:254`) | none | gate: `vd-binds?` compares the subject digest the observation carried with the admission's digest |
| a genuine verdict replayed into a later admission of the same bytes, past a bar or a refusal | 294 (`:254`) | none | gate: the admission run id from `KC74`'s head (`KC82.md:204`) is bound in the record and compared |
| a verdict made by a cell build since changed, or by a detector since found unsound | 299 (`:259`), 370 (`:325`) | none | gate: the producer digest is bound and compared, so a rebuilt cell counts none (FD-121's default). A gate overturned by revisit changes the cell, so every record it made stops counting; `UP25` question 8's re-admission follows from that |
| a record whose fields disagree with the runs it names: inputs, fuel or trace swapped | 354 (`:312`) | none | construction: those fields come from the observation's accessors. A reader re-derives a gate verdict by re-running the stored inputs at the stored fuel and comparing the trace digest; that re-run is owed (§7 item 4) |
| a stored record altered or replaced at rest | 353 (`:311`), 642 (`:547`), 471 (`:403`) | none | construction: the record is stored once under its SHA-256 digest and read back against it (V5); `KC74` holds the digest, appended only by its holder, append-only by type (`docs/arcs/key-custody-arc.md:498`) |
| a forged record added to the store beside the genuine ones | 345 (`:303`), 642 (`:547`) | none | construction: a reader takes digests from `KC74` alone, so a record no entry names is never read (V11); only the mint writes the store's verdict records |
| caller bytes read back as a record | 502 (`:432`) | none | construction: the read-back takes a digest and the store, never bytes (V7) |
| a failing verdict dropped, so its absence reads as a pass | 636 (`:541`), 390 (`:337`) | none | construction: the mint logs every record's digest in `KC74` before it returns, and coverage reads the run id's records from `KC74`, so a failing record minted cannot be left out; any failing verdict refuses (`E359 SPEC:689`). An absent record leaves its gate's classes uncovered |
| a host stop, a cap kill or an envelope alarm read as a verdict on the program | 754 (`:607`) | the suite's host stop is a third ending (`host-stop.chiral:1-6`) | type: no observation or outcome arm says a host cause; `E378`'s envelope alarm writes no record (`UP24.md:360-364`). A cap kill is an end in the run's observation, judged by its gate |
| a rendering read back as the verdict | 117 (`:100`) | condition 2 refuses a gated refusal whose verdict is text (`docs/goals/enforcement.md:40-43`; `docs/definitions/bug-classes.md:27`) | construction: rendering is a total function from the record; no function builds a record from text; `E359`'s `ev-fail (cause Str)` carries the record's digest after its revisit (§7 item 5) |
| two subjects under one digest | 328 (`:286`) | none | SHA-256 (`E248`), FD-112's measured choice; a collision is a named limit, as SLSA names it there |
| a foreign instance's record counted as local evidence | 346 (`:304`), 348 (`:306`) | none | construction: the run id binds this instance's record; question 6 |
| the person or a guard reading a verdict without its kind or class | 223 (`:194`), 451 (`:387`) | none | construction: class and kind are fields; `KC75`'s prompt and the guard's `KC74` entry read the record (`UP25.md:247`) |

Two classes are absent from [[bug-classes]] by name: a verdict counted at a
kind stronger than its gate gives (1023), and a verdict made by a producer
since changed counted as current (299, 370). The register's replay row
(`docs/definitions/bug-classes.md:496`) and its forged-record row (`:499`) take
notes for the rest. Residue (§7 item 1).

## 6. The mint packet

- **Elements:** one. The vocabulary, the record, the mint and the `Reason` arm
  constrain each other: the kind is computed from the vocabulary, the mint is
  the only constructor, and the arm names the vocabulary's class and kind.
- **Band:** `UNASSIGNED`. The arc holds no reserved block
  (`docs/arcs/unknown-program-arc.md:25`).
- **Catalog row:**
  `| E<NN> | **A battery verdict is a record built from the run or check it judged: subject, inputs, fuel, trace digest, outcome and a kind the gate's registration fixes.** A leaf vocabulary closes the 25 Shard 8 classes, the sealed-observation class, the three kinds (proof, gate, evidence) and one arm per battery gate with its classes, pass kind and run mutant. The record (BvVerdict) has its constructor kept under enforcement/N54, and its one mint takes a gate and the observations of that gate's session, each kept by its producer (the run cell, the metered evaluator, the cell's store, the checker) and naming the gate it was made for; the gate's registered judge computes the outcome inside the mint, so no caller states an outcome, a kind, a class, inputs, a fuel or a trace. The record binds the subject digest, the admission run id and the cell's own digest, is one per gate, run id and cell build, is stored once under its SHA-256 with that digest logged in KC74, is read only through KC74's entries, and counts only for the admission and cell build it names. A pass from a detector with no run mutant is evidence. A host stop or envelope alarm is never a verdict. typing/diag gains r-verdict carrying class, kind and the record's digest. | law | dudect's pass as evidence (FD-175 §4); checker-keyed verdict caches invalidated on upgrade (FD-121); signed digests and recomputed agreement (FD-112); the consumer validates (FD-175 §1) | published | docs/arcs/unknown-program-arc.md requirement 4 and docs/goals/enforcement.md condition 6 admit on a record with no failing verdict and no evidence verdict alone; E359's transitions take this record as evidence and need its constructor kept; records/author-calls.md:549 sets what a gate without a run mutant is worth | SH |`
- **Ledger row,** under `## TR · Trust, custody & security`:
  `| E<NN> | verdict | design | The battery's verdict record: leaf vocabulary of classes, kinds and gates; a kept record minted only from producer-kept observations naming their gate, outcome computed by the gate's judge, kind from the gate's registration and outcome; subject digest, admission run id and cell digest bound; one per gate, run id and cell build; stored once under SHA-256, its digest logged in KC74; r-verdict in typing/diag | SH |`
- **Arc edits the mint makes:** `UP3`'s element cell to the `E#`.
- **Size:** five to seven files, 500 to 720 lines, by analogue:
  - the leaf vocabulary, 90 to 130 (26 class arms, 3 kinds, a gate sum that
    starts with the gates already minted, `E378`'s, and grows one arm per
    later gate, three total functions; `diag.chiral`'s `Judg` with its
    accessors is the measure);
  - the record module, 200 to 290 (the record, the finding sum, `BvObs`, the
    mint with its agreement checks and judge case, the kind rule, `vd-binds?`,
    the canonical bytes and digest, the store write with its second-record
    refusal and `KC74` append, the read-back from `KC74`'s digests, the
    rendering; `test-floor.chiral:622-760` is the measure for a verdict fold
    with its sums);
  - `diag.chiral`, 25 to 35 (one arm, 8 accessor cases, its sentence, on
    `r-port`'s count);
  - a judge `prog/gate-verdict.chiral` with its front end and one `run_phase`
    line, 150 to 200 (`E359`'s steps carry 80 to 140 a step);
  - `rs-e` lines in `tools/test/census/refusal-sums.chiral` for the outcome and
    finding sums, which rules D and C find (`E361 SPEC:33-41`).
- **Rows the phase carries,** for the SPEC: V1 a record minted from an
  observation of bytes A does not bind an admission of bytes B; V2 a record
  from an earlier admission's run id does not bind; V3 a record whose producer
  digest differs does not bind; V4 an evidence-kind gate's pass and a
  mutant-less gate's pass read kind evidence, a gate's hit reads kind gate; V5
  a stored record whose bytes do not hash to its name is refused at read; V6 a
  fixture building `BvVerdict` outside its module is refused at load (after
  `N54`); V7 no def in the tree returns `BvVerdict` from `Str` or `Bytes`, the
  read-back taking a digest and the store; V8 `vd-mint` has no outcome, kind
  or class parameter, and a failing observation mints a failing record
  whatever its caller; V9 a second mint at the same gate, run id and producer
  digest is refused; V10 an observation naming gate X is refused by a mint
  for gate Y; V11 a well-formed record in the store under its own digest,
  named by no `KC74` entry, is not read by coverage; V12, only while `N54` is
  unbuilt, the census of §4 names no module but the owners writing
  `BvVerdict`'s, `BvObs`'s or a producer observation's constructor. Mutants,
  each run: M-KIND (every pass at gate: V4), M-RUNID (run id not compared:
  V2), M-PRODUCER (producer digest not compared: V3), M-DIGEST (the trace
  digest left out of the record's canonical bytes: V5), M-NOMUTANT (an absent
  mutant label read as present: V4), M-SECOND (the second-record refusal
  dropped: V9), M-GATE (the observation's gate not compared: V10),
  M-LISTING (coverage reads the store's listing: V11), M-CENSUS (a fixture
  module writing `BvVerdict`'s constructor, V12 must redden).
- **Builds after:** `enforcement/N54` (`E331` beneath it) for the kept
  constructor; `E248`'s SHA-256; `unknown-program/UP1` and `UP2` for the run
  observation and the cell's store; `unknown-program/UP23` for each gate's
  registered inputs and fuel; `key-custody/KC74` for the digest's entry;
  `E359` step 4, which copies the admitted bytes into the store
  (`E359 SPEC:402`). The leaf vocabulary and the `Reason` arm depend on none
  of them.
- **Related:** [[arcs/unknown-program-arc]], [[banks/attack-position]],
  [[banks/evidence-and-split]], [[goals/enforcement]].

Every `E#` named here is already minted (`E208`, `E210`, `E248`, `E257`,
`E261`, `E331`, `E359`, `E361`, `E378`). Every follow-on is a roster row.

## 7. Residue for the session

Five items, none written by this run.

1. **The position's bank shard and its `FD` row.** §5b's table is the sweep;
   [[banks/attack-position]] has no shard for a verdict record, and the two
   classes §5b finds absent from [[bug-classes]] (a verdict counted above its
   kind, CWE 1023; a verdict from a changed producer counted as current, CWE
   299 and 370) want rows there, with notes on `:496` and `:499`.
2. **Owed research:** RFC 9334 (RATS) on Evidence and Attestation Results and
   freshness, and in-toto's statement binding subject digests, pinned as an
   `FD` row for item 1's shard.
3. **A row owed:** a profile that admits verdict records from another instance
   needs Shape C, a signed record, on the crypto and key-custody arcs. No row
   holds it.
4. **A row owed:** a re-derivation of a gate-kind verdict by a party other than
   the producing cell, re-running the stored inputs at the stored fuel and
   comparing the trace digest. The record carries what it needs; no row runs
   it. `UP23`'s battery phase is the nearest home.
5. **Owed to other rows' text:**
   - `E359` step 1: `ev-fail (cause Str)` (`E359 SPEC:249-251`) is a text cause on
     a gated refusal; a revisit carries the failing record's digest in it.
     Step 7's coverage takes the run id's record digests from `KC74`, reads
     `vd-binds?` before it counts a record, and counts a class covered by a
     gate's record, not by any record naming the class. Step 3's entry kinds
     (`E359 SPEC:336-338`) gain one entry per minted record carrying its
     digest, which the mint appends.
   - `unknown-program/UP1`, `UP2`: each owes an observation type whose
     constructor its module keeps, with accessors for the gate it was made
     for, subject digest, admission run id, cell digest, inputs digest and
     count, fuel given and spent, the end and the trace digest. Each takes a
     request naming only the gate and the admission: it runs the gate's
     registered inputs at its registered fuel, digests the bytes it ran
     itself, and takes the run id from the admission value. `UP2` owes the
     cell's reading of its own image digest at start.
   - `unknown-program/UP23`: each gate's inputs and fuel, registered in the
     cell build, which the producers read.
   - `enforcement/N54`: this element is a consumer, `BvVerdict`, `BvObs` and each
     producer's observation type.
   - `E378` (`UP24`): its verdict is one `BvGate` arm, classes the
     sealed-observation class, pass kind gate; its failing U-rows map to the
     finding sum's state-read and attempt arms. Its `sg-verdict` is that
     gate's registered judge, `sg-alarm` and `sg-na` its no-verdict answers,
     and its sealed flag an observation field. Two of its lines read against
     this design: step 5's "the judge reads each run's `UP3` record"
     (`E378 SPEC:349`) against step 4's one record over the runs (`:317`), and
     §1's "the cell's record for the alarm" in `UP3`'s module (`:42`) against
     step 4's target (`:316`) and this design, where an alarm is no record of
     this module.
