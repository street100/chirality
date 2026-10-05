---
row: enforcement/N48
arc: enforcement
title: the gate derivation, per element and on every run (FD-73 §7, G1 to G4)
kind: tool
origin: new
req: 6
status: draft
updated: 2026-10-03
---

# enforcement/N48: the gate derivation, per element and on every run

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** for each element that refuses, a committed instrument computes
  the gates its rules require (FD-73 §7 G1 to G3) and a census accounts every
  required gate as a dispatched fixture or a residue entry with a reason and an
  owning row (G4), on every run, and blocks on anything unaccounted.
- **Serves:** requirement 6 of [[arcs/enforcement-arc]], as widened 2026-10-03:
  *"The rows and the mutants are now derived per element on every run: the
  gates the element's rules require (`N48`) and the minimal mutant set its code
  requires (`N49`), with every unfixtured premise and every live mutant a listed
  residue entry with a reason."*
- **Goal:** [[goals/enforcement]], condition 4 (a passing gate means the
  property holds). It feeds condition 1 through `N21`'s class roll-up.

## 2. What the tree holds

Measured 2026-10-03 at `db52aa3`.

- **Bank:** [[banks/verification]] Shard 7 (`docs/banks/verification.md:260-270`)
  holds the run-the-mutant rule and its typed carrier: E168's `Gate` cannot be
  built without a `MutRun` (`lib/evidence/test-floor.chiral:423`). No bank
  shard derives which gates an element owes. The concept is FD-73's and has no
  bank; the shards below are its parts, and none is a premise-to-fixture
  census.

| what exists | where | rung | reached by |
|---|---|---|---|
| the refusal vocabulary: 38 `Judg` arms, 10 `Reason` arms | `lib/typing/diag.chiral:99-113`, `:123-143` | IMPLEMENTED | every compile, through the kernel and the loader |
| the refusal sites, 59 in code | `lib/typing/kernel.chiral` 45, `lib/module/loader.chiral` 14 (probe below) | IMPLEMENTED | every compile |
| the census rule: every site fixed or listed, the gate blocks on unlisted, stale and unowned, a tree view | `docs/decisions/decision-census-gates.md:32-51` | ruled 2026-10-03 | `E201`, `N12`, `N46` owe revisits against it (`:66-68`) |
| a native census that reads the tree's source with the compiler's own reader | `prog/shape-census.prog:42` (671 L), `tools/test/shape-census.sh` (379 L), E201 | IMPLEMENTED, held out of dispatch | its own script |
| a native census beside a gate | `prog/optimizer-census.prog` (225 L), `tools/test/opt-census.sh` (307 L) | IMPLEMENTED, declared out | its own script |
| kernel rules as data: `JForm`, `SpecRule (form name statement)`, `Spec` | `lib/typing/kernel-core.chiral:27-29` (60 L) | SEEDED: no value populates them, zero importers | nothing. `docs/elements/ledger.md:446` reads `kernel-spec` OWNERLESS, an author call |
| tal semantics as data: `SpecEntry`, two entries (`div`, `byte-zero`) | `lib/lowering/tal/spec.chiral:43`, `:125` (126 L) | SEEDED: zero importers | nothing |
| the prose of tal semantics, spec-as-golden | `docs/definitions/tal-spec.md:10-36` | provisional, unratified | `tal/spec.chiral` is its data form |
| a generator keyed to `infer`'s arms, quantified over the closed sum | `tools/test/samples/e170_infer_arms.prog`, cited by `docs/arcs/checker-core-arc.md:206` | written | no dispatched phase names it |
| the arm-level baseline: 5 of 38 arms with a refusal fixture in a dispatched phase, 2 with a rule mutant | `docs/definitions/status-ledger.md:199` ⚑ *Audit 2026-10-03: was `:171`; the QTT core row moved* | measured 2026-10-01 | nothing re-derives it |
| an arm-level coverage instrument, wanted | `checker-core/CK19`, `docs/arcs/checker-core-arc.md:217` | open, unminted | |

**The probe.** `sites.py`, run from the scratchpad and not committed, reads both
modules with comments stripped, finds every construction of a `Judg` arm or of
a `Reason` arm other than `r-judged`, and walks outward to the innermost
enclosing `case`, its scrutinee, the arm the site sits in, and the enclosing
`def`. Every one of the 59 sites resolved. Five readings:

1. **The row's 42 is 41 in code.** `grep -c '(jg-'` counts 42 lines; one is the
   comment at `lib/module/loader.chiral:70`. Code sites: 32 in the kernel, 9 in
   the loader. The other `Reason` arms: 13 kernel, 5 loader, the row's 18.
2. **Every arm is built.** All 38 `Judg` arms have a code site. Three arms have
   two sites each: `jg-empty-case` (`kernel.chiral:1334`, `:1346`),
   `jg-refine-i64` (`:1418`, `:1419`), `jg-refine-unproved` (`:1452`, `:1453`).
   The 18 other-`Reason` sites spread over seven arms: `r-unbound` 4,
   `r-redeclared` 4, `r-usage` 3, `r-linear` 3, `r-arity` 2, `r-mismatch` 1,
   `r-arrow` 1.
3. **Every refusal originates at a literal.** Every other `tc-err`, `ck-err`,
   `ld-err` in both modules re-raises a bound `m` (e.g. `kernel.chiral:865`,
   `loader.chiral:393`), so the 59 are the whole origin set for these modules.
4. **The premise is the enclosing case's scrutinee, in four forms.** 25 sit in a
   boolean arm (`false` 17, `true` 8): the premise is a predicate call, such as
   `(in-range c ix)` at `:621`. 16 sit in a lookup arm (`none` 12, `(some` 4):
   the premise is a name bound, such as `(sig-data sig dn)` at `kernel.chiral:1052`. 2 sit
   in a `nil` arm. 16 sit in a constructor arm (wildcard 14, `(t-lam` 1,
   `(pos-bad` 1): the premise is that the scrutinee has the form the sibling
   arms name, such as `dty` at `kernel.chiral:869` being a type. The sibling patterns are in
   the source, so this form is mechanical too.
5. **What the site does not show.** One compound guard is visible at its site:
   `(and (not (=i q 1)) (is-linear sig ftyv))` at `kernel.chiral:1041`. The rest hide inside
   helpers: `operand-ok?` admits two forms (`kernel.chiral:1403`),
   `linear-binder-bad`, `all-covered?`, `seat-sub`, `ty-crosses`. Four premises
   delegate to another judgment whole, by a call at the site: subtyping at
   `kernel.chiral:986` and `kernel.chiral:1075`, the refinement check at
   `kernel.chiral:1452`, constructor-parameter solving at `kernel.chiral:1102`. The 59 sites sit in 44 `def`s, and
   the `def` is no rule: `infer-pi`, `infer-pi-lin` and `infer-pi2` are one
   formation rule split by the trampoline idiom. The rule set that is
   mechanical is the judgment's dispatch over the closed `Term` sum: `infer`
   (`kernel.chiral:827`) cases 16 constructors, `t-var` to `t-refine`.

**Existing fixtures carry no arm key.** `grep -o 'jg-[a-z0-9-]*'` over the
three dispatched scripts that name arms returns eight live arm names, against
the ledger's five fixtured arms. The surplus are mutant substitutions and
renderer tags: `tools/test/arity.sh:427` and `:436` rewrite a site to
`(jg-ctor-arity)` and `(jg-tcon-arity)`, and `:219` calls `dg-reason-tag` on a
literal. A name occurrence is no fixture, so the census cannot count by grep.

**The P4 count, and how it transfers.** P4NEGTEST counts *dangling premises*,
*"premises in the typing rules that, when violated, cause type errors"*, 939 of
them, read from a mechanized type system kept apart from the compiler, and
reports *dangling coverage* as the share some test violates
(`records/findings.md` FD-73 §4). Three things carry over and three do not.
Carried: the unit (one refusal-reaching premise), the negative fixture per
premise, and the coverage ratio. Not carried: (a) the source. P4's list is read
from a spec, so a premise the compiler forgets is still counted and shows
uncovered; this tree's list is read from the code, so a premise the kernel
never tests has no site and is invisible, which is FD-73 §8's undecidable
residue. (b) The multiplicity. P4 counts per rule; a site shared by many rules
counts once here. `subsume` at `:986` is reached from every checking-mode rule,
so 59 is a floor on the rule-context count. (c) The attribution. P4's premises
are distinct by construction; here three arms refuse from two sites each, and
the verdict does not say which site fired, which is `checker-core/CK25`'s
subject.

## 3. The delta

1. **No instrument enumerates sites.** The probe shows it can be done from the
   source alone; nothing committed does it.
2. **No fixture declares the site it refuses.** Fixtures carry no expected arm
   in a form a census reads, so the ledger's 5 of 38 is a hand count.
3. **No site-level attribution.** For every arm built at more than one site, a fixture
   refused with the right arm may have fired at any of them. ⚑ *Audit 2026-10-03: was "the three two-site arms"; reading 2 also counts five multi-site other-`Reason` arms, compared by constructor alike.*
4. **No compound-guard expansion.** G3 needs each helper predicate's own
   conditions, one call level down; the site shows one compound guard of an
   unknown total.
5. **No rule list for positives.** G2's positive half needs a rule set; the
   `def` partition fails as one, and the `Term` dispatch is mechanical only for
   the kernel's two modes.
6. **The census, its residue file and its tree view are absent** under
   `decision-census-gates`. No arm-to-owning-row map; the checker-core rows
   name arms in prose (`CK8` eight, `CK13` thirteen, `CK23` six).
7. **No profile for any element but the kernel.** `SkReason`
   (`lib/lowering/skip-diag.chiral:15`) is a closed sum with no premise census.
   Two refusers speak text: `TckR`'s `(tck-err (msg Str))`
   (`lib/lowering/tal/check.chiral:47`) and `TotalR`'s `tot-holdout`
   (`lib/typing/totality-check.chiral:131`), so neither has an arm a fixture
   can expect.

**Verdict:** a real delta. The design question answers on §2's reading 4: **the
sites supply G1 as they stand.** All 59 resolve to (module, `def`, arm,
scrutinee, sibling patterns) by a walk over the source. A data form of the rules
is owed for two things the sites cannot give, and neither blocks G1 or G4: the
positive half of G2 past the `Term` dispatch, and any detection of a premise the
code omits.

## 4. The shapes

### Shape A: the census reads the source; the rules stay code
- **Form:** a native `.prog` reads `kernel.chiral` and `loader.chiral` with the
  compiler's reader, the way `prog/shape-census.prog:42` does, and emits the site
  list. Each site is keyed by (module, `def`, arm constructor, ordinal in the
  `def`), so line moves do not churn the key. Premise text is the scrutinee
  plus the arm pattern. Positive obligations are the arms of `infer` and
  `check` over `Term`. Fixtures are listed in a manifest beside the residue,
  each with its expected arm and site key, and the census runs each one through
  the loader in process and compares the returned `Reason` value by
  constructor.
- **Costs:** about 650 native lines (§6). The premise names are code
  expressions and read as such. A premise the code omits cannot appear.
- **Forbids:** a hand-kept count; a fixture counted by name occurrence; a site
  that drifts from the list, since the list is recomputed on every run.

### Shape B: the rules as data first, the census reads the data
- **Form:** populate `Spec`/`SpecRule` (`kernel-core.chiral:27-29`), widened to
  carry each rule's premises and the arm each refuses with; the census and a
  derivation generator (RANDJUDG) read it; a cross-check holds every spec
  premise to a site and every site to a spec premise.
- **Costs:** writes the kernel spec, which `docs/elements/ledger.md:446` marks
  ownerless and an author call. A second statement of 59 premises drifts from
  the code unless the cross-check runs, and the cross-check is Shape A's
  enumerator. Waits on that call.
- **Forbids:** a premise the code omits passing silently, where the spec states
  it independently. That is the one thing Shape A cannot buy, and it buys it
  only as far as the spec's author sees what the code missed (FD-73 §6,
  VERIFDSBUGS:1031).

### Shape C: annotate each site in the kernel
- **Form:** each refusal site carries a rule name in a structured form the
  census reads, by a wrapper call or a fixed comment shape.
- **Costs:** a trusted-core edit under the build rule and a fixpoint, for
  information the walk already recovers. A comment shape is prose a census
  parses.
- **Forbids:** nothing Shape A does not.

## 5. The call

- **Chosen: Shape A.** The sites give G1 its list mechanically (§2 reading 4),
  so a data form is no precondition. Shape B's only gain past A is the
  omitted-premise cross-check, which is a separate artifact that consumes A's
  enumerator, and its owner is an open author call. Shape C pays a kernel edit
  for nothing the walk lacks. The enumerator is the shared piece: `N49`'s
  rule-disable mutant per site negates exactly the premise this list names.

**The census shape.**

- **Element profiles.** One named profile per refusal sum: modules, the sum's
  type, the wrapper that carries it. The first profile is the kernel:
  `kernel.chiral` plus `loader.chiral`, `Reason` with `Judg` under `r-judged`.
  A refusal sum with no profile is itself a census entry.
- **G1, required set.** Per site: a negative obligation, refused with the
  site's arm. Per site in a boolean arm whose predicate is a helper with a
  compound body, or with a visible `and`/`or`: n+1 obligations, one per
  condition varied alone (G3), the helper read one call level down. A premise
  that delegates to another judgment (`subtype`, `satisfies`) owes one
  negative here and its conditions belong to that judgment's own profile.
- **G2, positive set.** One accepted fixture per `infer` and `check` arm over
  `Term` (16 for `infer`), and per loader toplevel form.
- **Fixture index.** A manifest line per fixture: path or phase row, expected
  arm, site key. The census loads it in process and compares the `Reason`
  value. A fixture whose refusal arm differs, or whose phase is not
  dispatched, blocks.
- **Site attribution.** A fixture is credited to a site when its arm has one
  site, or when `N49`'s disable mutant for that site flips it. Until `N49`
  runs, every multi-site arm prints *arm-fixtured, site unattributed* and
  carry a residue entry owned by `checker-core/CK25`. ⚑ *Audit 2026-10-03: was "the three two-site arms"; reading 2's three `Judg` arms and five other-`Reason` arms (`r-unbound`, `r-redeclared`, `r-usage`, `r-linear`, `r-arity`), of which `CK25` names `r-linear` and `r-redeclared` sites (`docs/arcs/checker-core-arc.md:223`).*
- **Residue.** Each unfixtured obligation is an entry: site key, `file:line`
  as read on this run, the reason, the owning row. The owner comes from a
  declared arm-to-row map in the same manifest. Blocks on an unlisted
  obligation, a stale entry, and an entry with no reason or no owner, per
  `decision-census-gates.md:36-42`.
- **Where it lives.** The census and enumerator: `prog/gate-census.prog`,
  native, on requirement 5's ground and the two census precedents. The front
  end and phase: `tools/test/gate-census.sh`. The residue and the fixture
  index: one `.manifest` per profile under `tools/test/census/`, the first
  `kernel.manifest`; `.manifest` is the tree's pure-data kind (`MAP.md:13`).
- **The tree view.** On failure: profile, then module, then `def`, then site
  `file:line`, holding only blocking items, each with why it is iffy and the
  one-line fix (the fixture to write with its expected arm, the entry to add,
  or the line to delete). On a pass: the full tree, each arm with sites,
  negatives fixtured over required, positives, residue count, and the change
  since the last dated reading.
- **The first run.** Its manifest holds the five fixtures the ledger counts,
  bound to their arms, and a residue entry for every other obligation. It
  prints, per arm, the site count and fixtured or residue, and the line
  `judg arms with a dispatched refusal fixture: 5 of 38`, the ledger's
  `status-ledger.md:199` figure (⚑ *Audit 2026-10-03: was `:171`*). A different number is a finding written to a
  record before the manifest is touched.
- **Output for the seams.** A per-arm record line (arm, sites, fixtured,
  attributed, residue owner) that `N21` reads, and for `N11` the required set: each fixtured obligation's phase row from the fixture index. ⚑ *Audit 2026-10-03: was "that `N21` and `N11` read"; `N11` blocks on a required gate absent (`docs/arcs/parts/enforcement-N11.md:162-165`), which a per-arm line cannot name, and the `N11` seam row below already reads the required gate set.*

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Do the sites supply G1, or do the rules first owe a data form? | RESOLVED: the sites supply it | §2 reading 4, 59 of 59 resolved by a walk |
| 2 | Is G1 defined for an element that is no checker? | RESOLVED: G1 is defined over a closed refusal sum, for any element that owns or shares one. A lowering pass that refuses (`SkReason`) gets a profile like the kernel. A pass that refuses nothing has G1 empty and prints so as a declared entry; its gates come from `N49` and requirement 7's value checks. A port's refusals are the loader's extern arms, so a port contributes fixtures to the kernel profile. An element whose verdict is text (`TotalR`, `TckR`) has G1 undefined and prints a blocking entry, owned by `checker-core/CK21` for `TotalR` | [[goals/enforcement]] condition 2, every refusal speaks a judgment; `docs/decisions/decision-census-gates.md:32-34` |
| 3 | Where the census and residue live, and the tree view | RESOLVED as above | `decision-census-gates.md:32-51`; `MAP.md:13`; precedents `prog/shape-census.prog`, `prog/optimizer-census.prog` |
| 4 | Does the census land blocking with about 55 residue entries? | RESOLVED: yes, every uncovered obligation declared | the ruling on `N11` Q7 by derivation from `decision-census-gates` (`records/author-calls.md:550`) ⚑ *Audit 2026-10-03: pinned; the row reads every uncovered row declared, and an undeclared, stale or unowned entry blocks, which is this answer* |
| 5 | Site attribution for every multi-site arm (⚑ *Audit 2026-10-03: was "the three two-site arms", see §3 item 3*) | RESOLVED: by `N49`'s disable mutant; the vocabulary is unchanged | a split arm per site is a kernel edit `CK25` owns if it wants it |
| 6 | Positive fixtures generated from the judgment (RANDJUDG) | DEFERRED(the kernel-spec row in §6) | generation needs the rules as data. ⚑ *Audit 2026-10-03: that row is ruled at `records/author-calls.md:624` and is not yet on the `checker-core` roster* |
| 7 | `checker-core/CK19`'s arm census overlaps this census at arm granularity | DEFERRED(`checker-core/CK19`): a revisit of CK19 against this part. CK19's two directions are this census's fixtured-arm count and its stale-entry check, since fixtures here compare by constructor value | the splitting law: one census, one element |
| 8 | Should the kernel's rules be written as data at all (`kernel-spec`), and who owns it? | RESOLVED by the author: yes, its own `checker-core` row built after this one, owning `kernel-spec`; Shape A stands | `records/author-calls.md:624`, ruled 2026-10-03. ⚑ *Audit 2026-10-03: read NEEDS-AUTHOR at `402e982`, citing `docs/elements/ledger.md:446` OWNERLESS and no author-calls row; the row landed at `799f106`* |

**NEEDS-AUTHOR, carried out.** Q8. ⚑ *Audit 2026-10-03: ruled yes at `records/author-calls.md:624`, as recommended; this paragraph stands as the record.* In plain words: the kernel's typing rules
exist only as code. Writing them as data lets a generator build passing
programs per rule, and lets a census catch a premise the kernel forgot to test,
as far as the person writing the rules sees it. It is a second statement of 59
premises, kept honest only by a cross-check. **Recommendation:** yes, as its
own `checker-core` row after this census builds, populating
`SpecRule` from the census's site list with a statement per rule, the
cross-check being this census reading both directions. The author-calls row is
owed; this run does not write that file. ⚑ *Audit 2026-10-03: written, `records/author-calls.md:624`.*

`status` stays `draft`: the one NEEDS-AUTHOR question decides a later row and
leaves this row's shape unchanged. An orchestrator reading the skill's rule
strictly may set `blocked`. ⚑ *Audit 2026-10-03: Q8 is ruled, so no question stands open.*

## 6. The mint packet

- **Elements:** one. The enumerator, the fixture runner, the census and the
  view constrain each other through the site key, so they mint together. `N49`
  stays separate: it builds mutant compilers and owns the kill matrix, and
  imports this element's enumerator.
- **Band:** none. `E184-E189` is spent and bands are advisory
  (`docs/decisions/decision-lane-split.md:40-48`); the allocator takes the next
  number free tree-wide.
- **Catalog row:** ⚑ *Audit 2026-10-03: the track cell read `enforcement`; now the catalog's track `SH`, as `E208`'s and `E209`'s.*
  `| E<NN> | **The gate derivation**: per refusal profile, the required gates computed from the source on every run (each refusal site's premise owes a negative fixture refused with its arm, each compound guard n+1 cases, each judgment arm over Term a positive), and a census accounting each as a dispatched fixture or a residue entry with reason and owner, blocking on unlisted, stale and unowned | tool | FD-73 §7 G1-G4; P4NEGTEST; MCDCTUT:662 | published method, adapted | the 38 Judg arms carry 5 dispatched fixtures and nothing re-derives the count | SH |`
- **Ledger row:** ⚑ *Audit 2026-10-03: was five cells in no header's order; now `docs/elements/ledger.md`'s six, `| E# | Module | State | Title | Cites | Track |`, as `E208`'s and `E209`'s.*
  `| E<NN> | gate-census | design | The gate derivation: per refusal profile, the required gates computed from the source on every run, each site's premise a negative fixture with its arm, each compound guard n+1 cases, each judgment arm over Term a positive; a native census accounts each as a dispatched fixture or a residue entry with reason and owner, blocking on unlisted, stale and unowned | enforcement/N48 | SH |`
- **Size:** about 650 native lines in `prog/gate-census.prog` (site walk 250,
  in-process fixture runner 150, census, manifest read and tree view 250), on
  `shape-census.prog`'s 671 for a reader walk with a printed table; about 60
  lines of `tools/test/gate-census.sh` against `opt-census.sh`'s 307, kept thin
  because the judgment is native; about 110 manifest lines (38 owner-map
  lines, about 55 residue, the five fixtures); two dispatch lines in
  `tools/test/run-tests.sh`. Four files (⚑ *Audit 2026-10-03: read "Five"; the list names four*).
- **Related:** [[records/findings]] FD-73; [[decisions/decision-census-gates]];
  `enforcement/N49`, `N21`, `N11`; `checker-core/CK19`, `CK25`, `CK26`.

**Seams.**

| row | reads from N48 | gives N48 |
|---|---|---|
| `enforcement/N49` | the site list with arm patterns as M1's rule-disable candidates; the fixture set as the kill matrix's tests | site attribution for multi-site arms; each live mutant becomes a fixture owed here or an equivalent entry there |
| `enforcement/N21` | the per-arm record, rolled up through each class's arms into its G cell | the class-to-arm map |
| `checker-core/CK26` | the per-site negative fixture its rule mutant must redden | the rule mutant, which is `N49`'s rule-disable half over the kernel |
| `enforcement/N11` | the required gate set, beside the run's traces | a block on a required gate absent from the run |
| `enforcement/N38` | nothing; it checks from ledger row to dispatch table, where this census checks each fixture's phase from element to table | a profile's name and its module and `def` names, which `N38`'s derived clause cites (`docs/arcs/parts/enforcement-N38.md:331`). ⚑ *Audit 2026-10-03: row added; `N38` relies on it* |
| `E208` (`enforcement/N10`) | the census as a judge program on its floor, which its registration witness and reach row read | the floor: a native judge built by the promoted binary and dispatched the day it lands (`docs/arcs/parts/enforcement-N10.md:172`, `:279-284`). ⚑ *Audit 2026-10-03: row added; `N10` minted `E208` at `3d439f6`* |

**Needed and unrostered.**

| what | why it is needed | suggested home |
|---|---|---|
| the kernel's rules as data: `SpecRule` populated per rule, premises and arms, cross-checked against this census both ways | positive generation (Q6) and the only partial catch of an omitted premise; ownerless at `docs/elements/ledger.md:446` | `checker-core`, after this element builds; Q8, ruled yes at `records/author-calls.md:624` (⚑ *Audit 2026-10-03*) |
| a refusal profile for `SkReason` | G1 for the lowering skip channel; without one the sum is an entry owned by nobody | `lowering-and-emit`, which owns the skip channel |
| `TckR`'s verdict as a closed sum | the tal checker refuses in text, so its G1 is undefined; goal condition 2 reads *"Four text verdicts are unrostered"* | `enforcement`, beside `N12` |
| the roster figure `42 sites` corrected to 41 in code | `loader.chiral:70` is a comment | clerical, the row itself |
| a revisit of `checker-core/CK19` against this part | the two rows census the same arms | a `revisit` run, no new row |
