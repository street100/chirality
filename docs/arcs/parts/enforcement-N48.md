---
row: enforcement/N48
arc: enforcement
title: the gate derivation, per element and on every run (FD-73 §7, G1 to G4)
kind: tool
origin: new
req: 6
status: audited
updated: 2026-11-19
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

Measured 2026-10-03 at `db52aa3`. ⚑ *2026-11-19: re-taken at `21a9dcb4`; what moved is §7.*

- **Bank:** [[banks/verification]] Shard 7 (`docs/banks/verification.md:260-270`)
  holds the run-the-mutant rule and its typed carrier: E168's `Gate` cannot be
  built without a `MutRun` (`lib/evidence/test-floor.chiral:622`, ⚑ *read `:423` until 2026-11-19*). No bank
  shard derives which gates an element owes. The concept is FD-73's and has no
  bank; the shards below are its parts, and none is a premise-to-fixture
  census.

| what exists | where | rung | reached by |
|---|---|---|---|
| the refusal vocabulary: 38 `Judg` arms, 10 `Reason` arms | `lib/typing/diag.chiral:99-113`, `:123-143` | IMPLEMENTED | every compile, through the kernel and the loader ⚑ *2026-11-19: 52 `Judg` arms at `:101-123`, 11 `Reason` arms at `:133-156` with `r-port` (E261), §7 item 1* |
| the refusal sites, 59 in code | `lib/typing/kernel.chiral` 45, `lib/module/loader.chiral` 14 (probe below) | IMPLEMENTED | every compile ⚑ *2026-11-19: 81 in four modules, §7 item 1* |
| the census rule: every site fixed or listed, the gate blocks on unlisted, stale and unowned, a tree view | `docs/decisions/decision-census-gates.md:32-51` | ruled 2026-10-03 | `E201`, `N12`, `N46` owe revisits against it (`:66-68`) |
| a native census that reads the tree's source with the compiler's own reader | `prog/shape-census.prog:42` (671 L), `tools/test/shape-census.sh` (379 L), E201 | IMPLEMENTED, held out of dispatch | its own script |
| a native census beside a gate | `prog/optimizer-census.prog` (225 L), `tools/test/opt-census.sh` (307 L) | IMPLEMENTED, declared out | its own script |
| kernel rules as data: `JForm`, `SpecRule (form name statement)`, `Spec` | `lib/typing/kernel-core.chiral:27-29` (60 L) | SEEDED: no value populates them, zero importers | nothing. `docs/elements/ledger.md:446` reads `kernel-spec` OWNERLESS, an author call |
| tal semantics as data: `SpecEntry`, two entries (`div`, `byte-zero`) | `lib/lowering/tal/spec.chiral:43`, `:125` (126 L) | SEEDED: zero importers | nothing |
| the prose of tal semantics, spec-as-golden | `docs/definitions/tal-spec.md:10-36` | provisional, unratified | `tal/spec.chiral` is its data form |
| a generator keyed to `infer`'s arms, quantified over the closed sum | `tools/test/samples/e170_infer_arms.prog`, cited by `docs/arcs/checker-core-arc.md:208` (⚑ *read `:206` until 2026-11-19*) | written | no dispatched phase names it |
| the arm-level baseline: 5 of 38 arms with a refusal fixture in a dispatched phase, 2 with a rule mutant | `docs/definitions/status-ledger.md:199` ⚑ *Audit 2026-10-03: was `:171`; the QTT core row moved* | measured 2026-10-01 | nothing re-derives it ⚑ *2026-11-19: the QTT core row is `:222`, still 5 of 38 measured 2026-10-01, against 52 arms at HEAD* |
| an arm-level coverage instrument, wanted | `checker-core/CK19`, `docs/arcs/checker-core-arc.md:219` (⚑ *read `:217` until 2026-11-19*) | open, unminted | |

**The probe.** `sites.py`, run from the scratchpad and not committed, reads both
modules with comments stripped, finds every construction of a `Judg` arm or of
a `Reason` arm other than `r-judged`, and walks outward to the innermost
enclosing `case`, its scrutinee, the arm the site sits in, and the enclosing
`def`. Every one of the 59 sites resolved. Five readings: ⚑ *2026-11-19: 81 sites, 80 resolved to an enclosing `case`, §7 item 1.*

1. **The row's 42 is 41 in code.** `grep -c '(jg-'` counts 42 lines; one is the
   comment at `lib/module/loader.chiral:70`. Code sites: 32 in the kernel, 9 in
   the loader. The other `Reason` arms: 13 kernel, 5 loader, the row's 18.
2. **Every arm is built.** All 38 `Judg` arms have a code site. Three arms have
   two sites each: `jg-empty-case` (`kernel.chiral:1334`, `:1346`),
   `jg-refine-i64` (`:1418`, `:1419`), `jg-refine-unproved` (`:1452`, `:1453`).
   The 18 other-`Reason` sites spread over seven arms: `r-unbound` 4,
   `r-redeclared` 4, `r-usage` 3, `r-linear` 3, `r-arity` 2, `r-mismatch` 1,
   `r-arrow` 1. ⚑ *2026-11-19: §7 item 1 re-takes readings 1 to 5.*
3. **Every refusal originates at a literal.** Every other `tc-err`, `ck-err`,
   `ld-err` in both modules re-raises a bound `m` (e.g. `kernel.chiral:865`,
   `loader.chiral:393`), so the 59 are the whole origin set for these modules. ⚑ *2026-11-19: the re-raises are at `kernel.chiral:1156` and `loader.chiral:396`.*
4. **The premise is the enclosing case's scrutinee, in four forms.** 25 sit in a
   boolean arm (`false` 17, `true` 8): the premise is a predicate call, such as
   `(in-range c ix)` at `:621`. 16 sit in a lookup arm (`none` 12, `(some` 4):
   the premise is a name bound, such as `(sig-data sig dn)` at `kernel.chiral:1052`. 2 sit
   in a `nil` arm. 16 sit in a constructor arm (wildcard 14, `(t-lam` 1,
   `(pos-bad` 1): the premise is that the scrutinee has the form the sibling
   arms name, such as `dty` at `kernel.chiral:869` being a type. The sibling patterns are in
   the source, so this form is mechanical too. ⚑ *Audit 2026-11-19: at `21a9dcb4` `(in-range c ix)` is `kernel.chiral:684` and `(sig-data sig dn)` is `:1404` and `:1435`; the other anchors in readings 4 and 5 hold at `db52aa3`.*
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
   (`kernel.chiral:827`) cases 16 constructors, `t-var` to `t-refine`. ⚑ *2026-11-19: `infer` is at `:1059` and cases 17, `t-var` to `t-row` (E39).* ⚑ *Audit 2026-11-19: the delegations sit at `:1335` and `:1426` (subtyping), `:1889` (the refinement check) and `:1454` (constructor-parameter solving).*

**Existing fixtures carry no arm key.** `grep -o 'jg-[a-z0-9-]*'` over the
three dispatched scripts that name arms returns eight live arm names, against
the ledger's five fixtured arms. The surplus are mutant substitutions and
renderer tags: `tools/test/arity.sh:427` and `:436` rewrite a site to
`(jg-ctor-arity)` and `(jg-tcon-arity)`, and `:219` calls `dg-reason-tag` on a
literal. A name occurrence is no fixture, so the census cannot count by grep. ⚑ *2026-11-19: the rewrites to `(jg-ctor-arity)` and `(jg-tcon-arity)` sit at `arity.sh:428` and `:437`, and `:211-221` call `dg-reason-tag` on literals.* ⚑ *Audit 2026-11-19: the revisit read "`arity.sh` no longer rewrites a site to either arm; `:212-221`"; both rewrites stand.*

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
  constructor. ⚑ *2026-11-19: refused by `records/author-calls.md:545`; each fixture compiles in a child, §7 item 4.*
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
  A refusal sum with no profile is itself a census entry. ⚑ *2026-11-19: the kernel profile spans four modules, derived from the sum, §7 item 5.*
- **G1, required set.** Per site: a negative obligation, refused with the
  site's arm. Per site in a boolean arm whose predicate is a helper with a
  compound body, or with a visible `and`/`or`: n+1 obligations, one per
  condition varied alone (G3), the helper read one call level down. A premise
  that delegates to another judgment (`subtype`, `satisfies`) owes one
  negative here and its conditions belong to that judgment's own profile.
- **G2, positive set.** One accepted fixture per `infer` and `check` arm over
  `Term` (17 for `infer`, ⚑ *read 16 until 2026-11-19; E39 added `t-row`*), and per loader toplevel form.
- **Fixture index.** A manifest line per fixture: path or phase row, expected
  arm, site key. The census loads it in process and compares the `Reason`
  value. A fixture whose refusal arm differs, or whose phase is not
  dispatched, blocks. ⚑ *2026-11-19: compared as the child's refusal line, §7 item 4.*
- **Site attribution.** A fixture is credited to a site when its arm has one
  site, or when `N49`'s disable mutant for that site flips it. Until `N49`
  runs, every multi-site arm prints *arm-fixtured, site unattributed* and
  carry a residue entry owned by `checker-core/CK25`. ⚑ *Audit 2026-10-03: was "the three two-site arms"; reading 2's three `Judg` arms and five other-`Reason` arms (`r-unbound`, `r-redeclared`, `r-usage`, `r-linear`, `r-arity`), of which `CK25` names `r-linear` and `r-redeclared` sites (`docs/arcs/checker-core-arc.md:223`).* ⚑ *2026-11-19: ten multi-site arms, §7 item 6.* ⚑ *Audit 2026-11-19: `CK25` is `docs/arcs/checker-core-arc.md:225`; `:223` is now `CK23`.*
- **Residue.** Each unfixtured obligation is an entry: site key, `file:line`
  as read on this run, the reason, the owning row. The owner comes from a
  declared arm-to-row map in the same manifest. Blocks on an unlisted
  obligation, a stale entry, and an entry with no reason or no owner, per
  `decision-census-gates.md:36-42`. ⚑ *2026-11-19: carried as E208's `GjEntry` and judged by `gj-residue`, §7 item 7.*
- **Where it lives.** The census and enumerator: `prog/gate-census.prog`,
  native, on requirement 5's ground and the two census precedents. The front
  end and phase: `tools/test/gate-census.sh`. The residue and the fixture
  index: one `.manifest` per profile under `tools/test/census/`, the first
  `kernel.manifest`; `.manifest` is the tree's pure-data kind (`MAP.md:13`). ⚑ *2026-11-19: no `.prog` and no `.manifest`, §7 item 7.*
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
  record before the manifest is touched. ⚑ *2026-11-19: `status-ledger.md:222`, 52 arms, §7 item 8.*
- **Output for the seams.** A per-arm record line (arm, sites, fixtured,
  attributed, residue owner) that `N21` reads, and for `N11` the required set: each fixtured obligation's phase row from the fixture index. ⚑ *Audit 2026-10-03: was "that `N21` and `N11` read"; `N11` blocks on a required gate absent (`docs/arcs/parts/enforcement-N11.md:162-165`), which a per-arm line cannot name, and the `N11` seam row below already reads the required gate set.* ⚑ *2026-11-19: exported by a `lib/evidence/` module, §7 item 9.*

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Do the sites supply G1, or do the rules first owe a data form? | RESOLVED: the sites supply it | §2 reading 4, 59 of 59 resolved by a walk ⚑ *Audit 2026-11-19: 80 of 81 at `21a9dcb4`; the 81st is a maker `def`'s, read one call level up (§7 item 1).* |
| 2 | Is G1 defined for an element that is no checker? | RESOLVED: G1 is defined over a closed refusal sum, for any element that owns or shares one. A lowering pass that refuses (`SkReason`) gets a profile like the kernel. A pass that refuses nothing has G1 empty and prints so as a declared entry; its gates come from `N49` and requirement 7's value checks. A port's refusals are the loader's extern arms, so a port contributes fixtures to the kernel profile. An element whose verdict is text (`TotalR`, `TckR`) has G1 undefined and prints a blocking entry, owned by `checker-core/CK21` for `TotalR` | [[goals/enforcement]] condition 2, every refusal speaks a judgment; `docs/decisions/decision-census-gates.md:32-34` |
| 3 | Where the census and residue live, and the tree view | RESOLVED as above | `decision-census-gates.md:32-51`; `MAP.md:13`; precedents `prog/shape-census.prog`, `prog/optimizer-census.prog` ⚑ *Audit 2026-11-19: the file kinds now rest on `records/author-calls.md:698` and E208 SPEC `:143-149` (§7 item 7); `MAP.md:13` is why no file is a `.manifest`.* |
| 4 | Does the census land blocking with about 55 residue entries? | RESOLVED: yes, every uncovered obligation declared | the ruling on `N11` Q7 by derivation from `decision-census-gates` (`records/author-calls.md:550`) ⚑ *Audit 2026-10-03: pinned; the row reads every uncovered row declared, and an undeclared, stale or unowned entry blocks, which is this answer* |
| 5 | Site attribution for every multi-site arm (⚑ *Audit 2026-10-03: was "the three two-site arms", see §3 item 3*) | RESOLVED: by `N49`'s disable mutant; the vocabulary is unchanged | a split arm per site is a kernel edit `CK25` owns if it wants it |
| 6 | Positive fixtures generated from the judgment (RANDJUDG) | DEFERRED(the kernel-spec row in §6) | generation needs the rules as data. ⚑ *Audit 2026-10-03: that row is ruled at `records/author-calls.md:624` and is not yet on the `checker-core` roster* ⚑ *2026-11-19: still on no roster; `independent-judgment/J5` holds `SpecRule.statement`'s form.* |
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
- **Catalog row:** ⚑ *Audit 2026-10-03: the track cell read `enforcement`; now the catalog's track `SH`, as `E208`'s and `E209`'s.* ⚑ *2026-11-19: the minted row lags; replacement at §7 item 11.* ⚑ *Audit 2026-11-19: the row below is the packet as amended, `E210` in place of `E<NN>`. Its last cell before the track read *"the 38 Judg arms carry 5 dispatched fixtures and nothing re-derives the count"*, which `docs/elements/catalog.md:659` still holds; that cell is the one change.*
  `| E210 | **The gate derivation**: per refusal profile, the required gates computed from the source on every run (each refusal site's premise owes a negative fixture refused with its arm, each compound guard n+1 cases, each judgment arm over Term a positive), and a census accounting each as a dispatched fixture or a residue entry with reason and owner, blocking on unlisted, stale and unowned | tool | FD-73 §7 G1-G4; P4NEGTEST; MCDCTUT:662 | published method, adapted | the 52 Judg arms and 8 other originating Reason arms are built at 81 sites in four modules; the last count, 5 dispatched fixtures against 38 arms on 2026-10-01, is a hand count nothing re-derives | SH |`
- **Ledger row:** ⚑ *Audit 2026-10-03: was five cells in no header's order; now `docs/elements/ledger.md`'s six, `| E# | Module | State | Title | Cites | Track |`, as `E208`'s and `E209`'s.* ⚑ *2026-11-19: replacement at §7 item 11.* ⚑ *Audit 2026-11-19: the row below is the packet as amended, `E210` in place of `E<NN>`. Its title read *"…; a native census accounts each as a dispatched fixture or a residue entry with reason and owner, blocking on unlisted, stale and unowned"*, which `docs/elements/ledger.md:481` still holds.*
  `| E210 | gate-census | design | The gate derivation: per refusal profile, the required gates computed from the source on every run, each site's premise a negative fixture with its arm, each compound guard n+1 cases, each judgment arm over Term a positive; a native judge on E208's floor compiles each fixture under the candidate compiler in a child and accounts each obligation as a dispatched fixture or a residue entry with reason and owner, blocking on unlisted, stale and unowned; its walk is a lib/evidence module E211, E209 and E213 import | enforcement/N48 | SH |`
- **Size:** about 650 native lines in `prog/gate-census.prog` (site walk 250,
  in-process fixture runner 150, census, manifest read and tree view 250), on
  `shape-census.prog`'s 671 for a reader walk with a printed table; about 60
  lines of `tools/test/gate-census.sh` against `opt-census.sh`'s 307, kept thin
  because the judgment is native; about 110 manifest lines (38 owner-map
  lines, about 55 residue, the five fixtures); two dispatch lines in
  `tools/test/run-tests.sh`. Four files (⚑ *Audit 2026-10-03: read "Five"; the list names four*). ⚑ *2026-11-19: re-sized at §7 item 10.*
- **Related:** [[records/findings]] FD-73; [[decisions/decision-census-gates]];
  `enforcement/N49`, `N21`, `N11`; `checker-core/CK19`, `CK25`, `CK26`.

**Seams.**

| row | reads from N48 | gives N48 |
|---|---|---|
| `enforcement/N49` | the site list with arm patterns as M1's rule-disable candidates; the fixture set as the kill matrix's tests | site attribution for multi-site arms; each live mutant becomes a fixture owed here or an equivalent entry there ⚑ *Audit 2026-11-19: `E211`'s call, Shape C, splices *"`N48`'s census program in an observer mode, which imports the kernel and the loader"* (`docs/arcs/parts/enforcement-N49.md:193-200`, `:215-222`). This element's judge cannot be that program (`records/author-calls.md:545`, §7 item 4), so the observer is a probe outside every judge's closure, built by `$CC` as `prog/e270-entry-probe.prog` is, and its observation is the rendered line, since `load-batch.chiral:81` and `:104` relay the text. It is owed to `E211`'s SPEC or a revisit of `E211`, §8.* |
| `enforcement/N21` | the per-arm record, rolled up through each class's arms into its G cell | the class-to-arm map |
| `checker-core/CK26` | the per-site negative fixture its rule mutant must redden | the rule mutant, which is `N49`'s rule-disable half over the kernel |
| `enforcement/N11` | the required gate set, beside the run's traces | a block on a required gate absent from the run ⚑ *2026-11-19: computed by `E213` from this element's library, §7 item 9* |
| `enforcement/N38` | nothing; it checks from ledger row to dispatch table, where this census checks each fixture's phase from element to table | a profile's name and its module and `def` names, which `N38`'s derived clause cites (`docs/arcs/parts/enforcement-N38.md:331`). ⚑ *Audit 2026-10-03: row added; `N38` relies on it* ⚑ *2026-11-19: `E209`'s derived clause reads the same library, §7 item 9* |
| `E208` (`enforcement/N10`) | the census as a judge program on its floor, which its registration witness and reach row read | the floor: a native judge built by the promoted binary and dispatched the day it lands (`docs/arcs/parts/enforcement-N10.md:172`, `:279-284`). ⚑ *Audit 2026-10-03: row added; `N10` minted `E208` at `3d439f6`* |

**Needed and unrostered.**

| what | why it is needed | suggested home |
|---|---|---|
| the kernel's rules as data: `SpecRule` populated per rule, premises and arms, cross-checked against this census both ways | positive generation (Q6) and the only partial catch of an omitted premise; ownerless at `docs/elements/ledger.md:446` | `checker-core`, after this element builds; Q8, ruled yes at `records/author-calls.md:624` (⚑ *Audit 2026-10-03*) |
| a refusal profile for `SkReason` | G1 for the lowering skip channel; without one the sum is an entry owned by nobody | `lowering-and-emit`, which owns the skip channel |
| `TckR`'s verdict as a closed sum | the tal checker refuses in text, so its G1 is undefined; goal condition 2 reads *"Four text verdicts are unrostered"* | `enforcement`, beside `N12` |
| the roster figure `42 sites` corrected to 41 in code | `loader.chiral:70` is a comment | clerical, the row itself ⚑ *2026-11-19: 59 `Judg` sites and 22 other-`Reason` sites at HEAD (⚑ *Audit 2026-11-19: read 58 and 23*); replacement roster text at §7 item 11* |
| a revisit of `checker-core/CK19` against this part | the two rows census the same arms | a `revisit` run, no new row |
| the compiler's refusal line carries its key: the `Reason` tag, the `Judg` tag under `r-judged`, and the `Subject` tag, from a closed alphabet beside the rendered text (⚑ *2026-11-19*) | the census reads a refusal across a process boundary (§7 item 4) and confirms only the 52 `Judg` arms from their templates; the eight other-`Reason` arms and every `Subject` are lost in the text, so their bindings stay declared and ten multi-site arms stay unattributed past seven key-sharing groups (§7 item 6). rustc prints its code in the rendered line for this use (FD-24, RUSTDIAG:29; FD-28 §6) | `diagnostics`, beside `V5`; the `Reason` must first reach the egress, and `checker-core/CK23` names the parse step's flatten (`docs/arcs/checker-core-arc.md:223`) |
| a derived clause naming a helper `def`: 42 `def`s in the profile's modules fall outside the closed label alphabet (⚑ *2026-11-19*) | an `E211` mutant in `operand-ok?` cannot be cited in `E209`'s grammar (`docs/elements/specs/E209-ledger-check-SPEC.md:72`) | `E211`'s SPEC and `E209`'s step-6 revisit; this element keys no helper (§7 item 9) |

## 7. What moved by 2026-11-19

Re-taken at `21a9dcb4` against drift since 2026-10-03 and the two consumers that stage after this element: `E213` (`enforcement/N11`, re-audited at `43d3c574`, its derived half waiting on `E210` and `E211`, `docs/arcs/parts/enforcement-N11.md:345`, `:372`) and `E209` (`enforcement/N38`, its step 6 left to a revisit when `E211` builds, `docs/elements/specs/E209-ledger-check-SPEC.md:493`). Shape A and the call stand. The probe is `sites2.py`, kept in the scratchpad and uncommitted: §2's walk with string and comment handling, over every `lib/` module that constructs an arm.

1. **The vocabulary and the sites.**
   ⚑ §2 read 38 `Judg` arms, 10 `Reason` arms and 59 sites in two modules until 2026-11-19.
   - `Judg` has 52 arms (`lib/typing/diag.chiral:101-123`). Fourteen came after 2026-10-03: `jg-esc-dangling`, `jg-let-escapes`, `jg-refine-empty`, `jg-refine-opnd-bind`, `jg-top-misses-region`, `jg-row-exceeds`, `jg-kind-not-erased` (E39), `jg-dep-effectful` (E277), `jg-seal-type`, `jg-seal-unit` (E258), `jg-buf-type`, `jg-buf-ctor`, `jg-buf-unit` (E259), `jg-entry-type` (E270). `Reason` has 11 (`:133-156`), `r-port` added by E261. `Subject` has 14 (`:80-94`).
   - 81 sites in 56 `def`s, every arm built: `lib/typing/kernel.chiral` 59 (43 `Judg`, 16 other), `lib/module/loader.chiral` 20 (15, 5), `lib/typing/port-gate.chiral:110` (`r-port`), `lib/lowering/compile-front.chiral:545` (`jg-entry-type`). The 22 other-`Reason` sites (⚑ *Audit 2026-11-19: read 23; the eight counts sum to 22*): `r-unbound` 5, `r-usage` 4, `r-linear` 4, `r-redeclared` 4, `r-arity` 2, `r-mismatch` 1, `r-arrow` 1, `r-port` 1.
   - Ten arms are built at more than one site, 31 sites (⚑ *Audit 2026-11-19: read 26; the `Judg` five hold 12, the other-`Reason` five 19*): `jg-empty-case` (`kernel.chiral:1758`, `:1770`), `jg-refine-i64` (`:1855`, `:1856`), `jg-refine-unproved` (`:1889`, `:1890`), `jg-ctor-arity` (`:1106`, `:1473`), `jg-kind-not-erased` (`:1171`, `:1266`, `:1354`, `loader.chiral:714`), and the five other-`Reason` arms with two or more.
   - Premise forms: 41 boolean (`false` 26, `true` 15), 16 lookup, 2 `nil`, 21 constructor arms (wildcard 14, seven named). A fifth form is new: the **maker `def`**, whose body builds the refusal and whose premise sits at each call. `entry-refused` (`compile-front.chiral:544-545`) has no enclosing `case` and two callers (`:555`, `:556`); `seat-refusal` (`kernel.chiral:633-634`) returns a `Judg`, its `case` picks the arm, and its caller holds the premise (`:1248`). The walk reads a maker one call level up, as G3 reads a helper predicate one level down.
   - Reading 3 holds. The re-raises sit at `kernel.chiral:1156` and `loader.chiral:396`; the one non-literal `Judg` wrapped is `seat-refusal`'s result at `:1248`, whose literals are `:634`'s.
   - Reading 5's anchors moved: the compound guard `kernel.chiral:1393`, `operand-ok?` `:1830`, `subsume` `:1330`, `check-against` `:1878`; `infer` (`:1059`) cases 17 constructors, `t-row` added by E39. Nothing else in reading 5 was re-derived.
   - §2's table: `Gate` at `lib/evidence/test-floor.chiral:622`; `e170_infer_arms` cited at `docs/arcs/checker-core-arc.md:208`; the baseline at `docs/definitions/status-ledger.md:222`; `CK19` `:219`, `CK21` `:221`, `CK25` `:225`, `CK26` `:226`, all `open`, `unminted`. Both census precedents stand declared out (`tools/test/census/gate-reach.chiral:57`, `:64`). `kernel-spec` still reads OWNERLESS (`docs/elements/ledger.md:446`) and no roster holds the row `records/author-calls.md:624` ruled.
2. **Rulings since.** `records/author-calls.md:545`'s closure condition reaches the fixture runner (item 4). `:698` reaches the file kind (item 7). `:546` and `:547` leave one shell file, a judge front end whose build is a `judge_build` call. `:553` is met: the change since the last reading comes from a `CR-` row, and no verdict reads git history. `:556`, *"Nothing should ever check itself"*, is item 4's second ground. `:552`, `:557` and `:558` do not reach this part. [[decisions/decision-census-gates]] is unchanged since 2026-10-03.
3. **Built since.** Nothing derives a required gate from a refusal site. Registration's G1 to G9 judge dispatch, reach and the builder (`prog/gate-registration.chiral:25-50`); G9's census counts unreached judges and scripts; `E314` counts `str-sub` and `bslice` call sites in Python (`tools/bounds-census/census.py:35`). Four built pieces now carry part of this element: `gj-run` for a child compile, `gj-residue`'s four findings, which are [[decisions/decision-census-gates]] `:36-42` (`lib/evidence/gate-judge.chiral:296-349`), the `CR-` reading row (E208 SPEC `:150-183`; ⚑ *Audit 2026-11-19: its form only. Each judge reads and writes its own rows, registration at `prog/gate-registration.chiral:1042-1075` and `:1225-1252`, `E213` by its record route (`docs/elements/specs/E213-gate-witness-SPEC.md:700-712`), so this judge writes a third, item 10*), and `dt-phases` for a fixture's phase dispatched (`lib/evidence/dispatch-table.chiral:114-175`). The census's own mutants print through `E213`'s trace function once that builds.
4. **The fixture runner leaves the process.**
   ⚑ §4 Shape A and §5's fixture index read "the census runs each one through the loader in process and compares the returned `Reason` value by constructor" until 2026-11-19.
   - Two facts refuse it. `records/author-calls.md:545` holds a judge's import closure to no module that defines what it judges, and an in-process runner imports `typing/kernel` and `module/loader`; the refusal judges built since each state they import neither (`prog/gate-default-arm.chiral:32-34`, `prog/gate-entry-type.chiral:47-49`, `prog/gate-refine-empty.chiral:35-37`). And no entry above the loader returns the `Reason`: the parse step renders it at `lib/surface/parse.chiral:682`, `:701`, `:725`, `:778`, `:801`, `:810` and `:913`, `lib/module/load-batch.chiral:81` and `:104` relay the text (⚑ *Audit 2026-11-19: `:81`, `rl-batch`, carries every refusal from the def batches*), and `compile-front.chiral` renders at `:522`, `:528` and `:545`.
   - Probe, two `bin/chirality check` calls under `tools/contain/contain.sh`: an empty `case` prints `load: empty case`, exit 1; an unbound name prints `load: unknown name nosuch`, exit 1; peak 8 MB each.
   - Now each fixture compiles under `$CC` in a child through `gj-run-argv`, as `/bin/sh -c '"$0" <"$1" >"$2"'` over the `cc` path and a blob the front end resolved, the form `prog/gate-entry-type.chiral:23-26` and `:100` use. That is the probe role `$CC` keeps (`docs/arcs/parts/enforcement-N10.md:224`). A refusal is exit 1 with exactly one line on stderr; an accept is exit 0. A host cause stops the judge through the floor's `host-stop`. A deadline, a signal, a cgroup fault or a spawn error is a failing row through `gj-run-show` (`lib/evidence/gate-judge.chiral:137-158`). ⚑ *Audit 2026-11-19: this read "through `gj-run`", which takes no argument, gave "exactly one line" no stream, and read "a spawn failure, a deadline or a signal is HOST and counts neither way" against the floor's mapping. Probe: `bin/chirality compile` of a zero-arm `case` under `contain.sh`. `$CC`'s stderr was the one line `load: non-exhaustive case`, stdout was empty, exit 1, peak 8 MB.* The line is compared whole against the fixture's expected line, pinned in the fixture index under an `ExProv` label, the needle form every refusal judge uses.
   - The line's arm is confirmed from source. The census reads each `Judg` arm's template from `dg-judg-msg`'s `case` (`lib/typing/diag.chiral:466-521`) with the compiler's reader: a literal, or a literal joined to one name at either end. It blocks on an index entry whose line fits no template of its declared arm, and on two arms whose templates can render one line, a name being one reader symbol. ⚑ *Audit 2026-11-19: the collision check also reads the literals of the eight other arms' helpers (`lib/typing/diag.chiral:367-575`), because a fixture declared under a `Judg` arm whose line an `r-` arm printed would otherwise read confirmed. At `21a9dcb4` two prefixes are shared: `unknown data type ` (`:449`, `r-unbound`) with `:485`, and `extern ` (`:441`, `r-arrow`) with `:514`. Neither can render the other's line under a one-symbol name.* The eight other-`Reason` arms render through `Subject`-dependent helpers (`dg-msg`, `:352-365`); each binding there is declared and unconfirmed, one residue entry per arm owned by the key line's row (the first row added to the table above). The grain stays the design's, the arm.
5. **The profile's modules are derived.**
   ⚑ §5 read the kernel profile as "`kernel.chiral` plus `loader.chiral`" until 2026-11-19.
   A profile declares its sum and the modules it expects. The census scans every `lib/` module for a construction of the sum's arms and blocks on one outside the list as an unlisted site, so a fifth module cannot add a refusal unseen. The wrapper leaves the profile: the runner reads the line, and `TcR`, `CkR`, `LoadR`, `PortR` and `FL` never reach it.
6. **Site attribution.**
   ⚑ §3 item 3 and §5 counted eight multi-site arms until 2026-11-19; there are ten (item 1).
   The rendered line carries a subject's name and seldom its constructor. With the `Subject` tag on a key line, seven groups would still share one (`Reason`, `Judg`, `Subject`) key, 14 sites: `jg-empty-case`, `jg-refine-i64`, `jg-refine-unproved`, `jg-kind-not-erased`'s let sites (`kernel.chiral:1266`, `:1354`), `r-linear`'s (`:1264`, `:1352`), `r-redeclared` on a data name (`loader.chiral:751`, `:773`), `r-unbound` on a data name (`kernel.chiral:1405`, `:1436`). Until `N49` runs, all ten print *arm-fixtured, site unattributed* with the `CK25` residue, as §5 reads.
7. **File kinds and the residue**, from `records/author-calls.md:698` and E208.
   ⚑ §5's "Where it lives" read `prog/gate-census.prog` and one `.manifest` per profile under `tools/test/census/` until 2026-11-19.
   - The walk, the template read, the fixture-index reader and the required-set function: `lib/evidence/gate-census.chiral`, outside the compiler's closure (registration C1), imported by `E211`, `E209` and `E213`.
   - The judge: `prog/gate-census.chiral`, raw `.chiral` on E208's floor, built by `judge_build` with the promoted binary. It imports `surface/sexp` for the reader, as `prog/gate-dep-seat.chiral:82` does, and none of `typing/kernel`, `module/loader` and `typing/diag`.
   - The front end: `tools/test/refusal-census.sh`. G8 refuses a run-set line naming a judge's basename outside a `judge_build` call (`prog/gate-registration.chiral:35-38`), so `gate-census.sh` cannot dispatch `gate-census`; `E209` met the same rule with `ledger-check.sh` (`docs/elements/specs/E209-ledger-check-SPEC.md:125`).
   - The residue and the fixture index, one `.chiral` data module per profile, the first `tools/test/census/refusal-kernel.chiral`, each residue entry a `GjEntry`, the form `tools/test/census/gate-reach.chiral` holds (E208 SPEC `:143-149`, which takes the directory from this part's `:226-228`).
   - The dated reading: a `CR-refusal-<n>` row in `records/census-readings.md`, written only by `refusal-census.sh --record` (E208 SPEC `:150-183`).
8. **The first run.**
   ⚑ §5 read the line `judg arms with a dispatched refusal fixture: 5 of 38` against `status-ledger.md:199` until 2026-11-19.
   The figure sits at the QTT core row, `docs/definitions/status-ledger.md:222`, still 5 of 38, measured 2026-10-01. The line prints `N of 52`. The fourteen arms added since came with elements that gate them, so a number other than 5 is expected, and it is the finding §5 requires before the index is touched. The first index binds every refusal fixture a dispatched judge holds, each with its phase row's label.
9. **The seams `E213` and `E209` read.**
   ⚑ §5's "Output for the seams" named no channel until 2026-11-19.
   - `E213`'s fold blocks on a required gate absent from the run (`docs/arcs/parts/enforcement-N11.md:162-165`), its view keys a derived item under this element's site key (`:199`), and its derived half waits on this element (`:345`, `:372`). `E209`'s derived clause is `derived <profile>: <def> <def>…` (`docs/elements/specs/E209-ledger-check-SPEC.md:70`), and it takes the profile and `def` names from this part (`:585`).
   - Both read through item 7's library. `E213` and `E209`'s step-6 revisit call the same walk and index reader over the same source, so no file carries the set and no second reader of it exists. `N21`'s per-arm record comes the same way.
   - Names: a profile name and every site-key field come from `E213`'s alphabet, letters, digits, `.`, `_` and `-` (`enforcement-N11.md:383`, `E209-ledger-check-SPEC.md:72`); a module path is written with `.` for `/`. All 56 `def`s holding a site fit it. 42 `def`s in the four modules do not (`operand-ok?` and `all-covered?` among them), and no key names one, since a G3 condition is keyed by its site and a condition index. A site-holding `def` outside the alphabet blocks.
10. **Size.**
    ⚑ §6 read about 650 native lines in one `.prog` with its own residue, manifest reader and in-process runner until 2026-11-19.
    E208's floor now carries the child run, the four residue findings, the reading's form and the dispatch reading (⚑ *Audit 2026-11-19: read "the reading's write"; the read and write of a `CR-` row are judge-local, item 3*). Unmeasured: the walk about 250 lines, the template read and fixture runner about 150, the census, index reader and view about 200, over `lib/evidence/gate-census.chiral` and `prog/gate-census.chiral`; the reading's read and write; the front end about 100, against `tools/test/entry-type.sh` (118 lines) and `registration.sh` (88), since it resolves each fixture's blob (⚑ *Audit 2026-11-19: read "about 40, against `ledger-check.sh`", which is unbuilt*); the residue module about 110; two dispatch lines in `tools/test/run-tests.sh`. Five files.
11. **Minted rows lag the packet.** Replacement text, for whoever edits those files:
    - `docs/elements/catalog.md:659`: the whole row is §6's catalog row (`:279`). Only the last cell before the track changes, from *"the 38 Judg arms carry 5 dispatched fixtures and nothing re-derives the count"*. ⚑ *Audit 2026-11-19: the replacement now lives in §6, the one packet.*
    - `docs/elements/ledger.md:481`: the whole row is §6's ledger row (`:281`). ⚑ *Audit 2026-11-19: the replacement now lives in §6, the one packet.*
    - `docs/arcs/enforcement-arc.md:602`, its measured sentence: `Measured 2026-11-19 at 21a9dcb4: the 52 arms of Judg (lib/typing/diag.chiral:101-123) are built at 59 sites and the eight other originating Reason arms at 22, 81 in lib/typing/kernel.chiral, lib/module/loader.chiral, lib/typing/port-gate.chiral and lib/lowering/compile-front.chiral; 5 of the 38 arms counted 2026-10-01 had a refusal fixture in a dispatched phase ([[status-ledger]], the QTT core row).` ⚑ *Audit 2026-11-19: read 58 and 23.*
12. **The position**, against [[banks/attack-position]]. This element reads a subject's output, the candidate compiler's refusal line on a fixture, which is Shard 3's gate-log position seen from the judge (`docs/banks/attack-position.md:351-365`, FD-220), and parses source and a residue module, Shard 4's (`:105-108`). It writes two lines that are read back: its trace lines, formatted by `E213`'s formatter and parsed by `E213`'s witness, a position `E213` holds (`docs/arcs/parts/enforcement-N11.md:377-399`); and its `CR-refusal-<n>` row, which its own next run parses for the change since, swept in §8. Its required set reaches `E213`, `E209` and `E211` by a library call (item 9). ⚑ *Audit 2026-11-19: read "It writes no line another gate parses (item 9)."*

    | class | CWE | how `E210` holds it |
    |---|---|---|
    | a forged result: a fixture's text spells another arm's line | 117 | the line is compared whole, a name is one reader symbol, and the census blocks on two templates that can render one line (item 4) |
    | a forged host stop | 117 | HOST comes from the floor's `host-stop` alone, a host cause of the spawn or the cgroup, which the child's text cannot raise; a deadline, a signal or a fault is a failing row; a refusal needs exit 1 and an accept exit 0 ⚑ *Audit 2026-11-19: read "from `gj-run`'s result alone (spawn failure, deadline, signal)".* |
    | one line read as two | 117, 93 | a refusal is exactly one line on stderr; more is no match, printed with its text |
    | two entries for one key, or entries that disagree | 1288 | the census refuses a second entry per site key, since `gj-residue` has no duplicate finding (`lib/evidence/gate-judge.chiral:298-302`); an index entry whose declared arm differs from its key's arm blocks |
    | a truncated read | 1286 | the floor reads both pipes to their end under the deadline; a deadline is a failing row, stderr has one writer, the compiler, and a short line is never formed ⚑ *Audit 2026-11-19: read "a deadline reads HOST".* |
    | an entry naming a site or fixture that is gone | 20 | `gj-residue`'s stale and unlisted findings; a missing fixture file blocks |
    | nothing read taken for no failure | 20 | fail closed: an unreadable module, a profile with no site, an index with no fixture for a profile with sites, and a fixture phase `dt-phases` does not dispatch, each block |
    | a flood from the child | 400 | `gj-run`'s deadline bounds the run; a byte bound on the read is the SPEC's, a named limit until then |
    | input not validated | 20 | the index and residue are a typed `.chiral` module, so a malformed entry fails the judge's build |
    | invalid source read | 1286 | the compiler's own reader (`surface/sexp`); a read failure blocks |
    | validated before canonicalized | 180 | keys come from parsed forms (module, `def`, arm, ordinal); `file:line` is printed and never keyed |
    | two readers of one input disagree | 436 | one reader shared with the compiler; one walk, exported, for `E211`, `E209` and `E213` |
    | uncontrolled recursion | 674 | the walk follows the source's nesting under the reader's own bound; named limit |

    The limit: the census and the compiler share the reader, so a reader defect that drops a form drops its site from both. That is one axis. FD-73 §8 holds the premise the code never states (VERIFDSBUGS:1031), and the second axis is the kernel-spec row `records/author-calls.md:624` ruled, which states the premises apart from the reader and is cross-checked against this census both ways. ⚑ *Audit 2026-11-19: read "FD-73 §8's residue covers it". A reader defect is no undecidable premise, and `:556` rules out one axis.*
13. **Prior art.** FD-73 (P4NEGTEST's dangling premises; MCDCTUT's n+1) is the method, unchanged. FD-28 §6 pins rustc's tidy check, the published census nearest this one: error codes listed from the compiler source (RUSTTIDYEC:5), each owed an explanation whose doctest *"fails with the correct error code"* (`:8`) and a UI test (`:11`) (⚑ *Audit 2026-11-19: read "a UI test that *fails with the correct error code* (`:8`, `:11`)"; `:8` is the doctest's clause*), each checked as emitted (`:16-17`), and the exemptions two named lists (`:32-35`). It matches by a code printed in the rendered line, `E0308` (FD-24, RUSTDIAG:29), which this tree's line lacks; the key-line row above is that piece, and the template read is how the arm is confirmed until it exists. `grep -c 'FileCheck\|expected-error' records/findings.md` is 0, so clang's `-verify` mode, which binds an expected diagnostic to a source line, is owed research, unpinned.
14. **Status.** `audited`. ⚑ *Audit 2026-11-19: read `draft` until this DESIGN audit; PASS, §8.*

## 8. The audit, 2026-11-19

DESIGN level, re-run after the AMEND (EN-95), at `bd41f5b7`, `E213`'s SPEC read at `6c680a5f`. **Verdict: PASS.** `E210` is minted, so no flip runs; `status` is `audited`. Every fix above sits on the line it corrects, so no line moved.

1. **Citation truth.** Every `file:line` in §7 and every ⚑ of 2026-11-19 was re-read at `bd41f5b7`, and the site walk re-counted from the revisit's walk output and by `grep` over the four modules. Eight claims were wrong and are fixed in place:
   - 59 `Judg` sites and 22 other ones, which the design had as 58 and 23 (`:310`, `:322`, `:363`);
   - 31 multi-site sites, which it had as 26 (`:323`);
   - `arity.sh`'s two rewrites still stand (`:99`);
   - `CK25` is at `:225` (`:218`);
   - `load-batch.chiral:81` (`:332`);
   - the child run and its HOST mapping (`:334`, `:369`, `:372`);
   - the size and front end (`:359`);
   - RUSTTIDYEC `:8` (`:383`).
   Reading 4's and reading 5's anchors are re-taken (`:81`, `:92`).
2. **Phantom feature.** None. No committed file reads `dg-judg-msg` or the `Judg` sum as data; the only readers are `tools/test/arity.sh` and `tools/test/doc.sh`, and they read them as literals. §7 item 3's four built pieces are reuse, and the `CR-` row is reused as a form only (`:329`).
3. **Shape honesty.** Shapes A, B and C are three shapes. The runner's route was weighed against a third, the probe that `prog/e270-entry-probe.prog` and `prog/e258-seal-probe.prog` set: a program built by `$CC` that loads each fixture in its own process and prints what it saw. It gains no structure. `load-source-batched` relays every def-batch refusal as `r-relayed` text (`lib/module/load-batch.chiral:81`) and every porttype-step refusal the same way (`:104`), so a probe sees what the child's line already says. The child compile plus the template read is the route the tree leaves, and the key-line row (§6) is the only structured one.
4. **Decision discipline.**
   - `:545` holds: the judge imports none of `typing/kernel`, `module/loader`, `typing/diag`.
   - `:546` and `:547` hold: there is one shell front end.
   - `:553` holds: no verdict reads history, and the `CR-` row feeds the view.
   - `:556` holds, with the limit's second axis named (`:382`).
   - `:698` holds.
   - `:552`, `:557` and `:558` do not reach this part.
   - [[decisions/decision-census-gates]] `:34` has a residue entry name its `file:line`. Here an entry is keyed by the site key, and the `file:line` is printed on every run (§5, Residue). A line-keyed entry would go stale at every kernel edit, which turns the stale finding from shrinking into churn. `tools/test/census/gate-reach.chiral` keys by path and `E213` by stable ids (`docs/arcs/parts/enforcement-N11.md:383`), the same reading.
   - Q6's DEFERRED target, the kernel-spec row ruled at `records/author-calls.md:624`, is still on no roster, and the key-line row (§6) is on none either, though the eight other arms' residue entries name it as their owner. Opening both is clerical and owed by the session before the SPEC writes the first index. Neither needs the author.
5. **Seams.**
   - `E213`: its fold's required-gate block and its view's site key read this element's library and alphabet (item 9). Its derived half waits on its own revisit (`docs/elements/specs/E213-gate-witness-SPEC.md:79`, `:828-833`). The judge here writes its trace through `E213`'s floor function like every native judge (`:42-77`). `$T/derived/<profile>.trace` is `E211`'s file, keyed by this element's profile name and site key, both from that alphabet. Since `E213`'s audit an id is also 1 to 64 bytes (`trc-id?`, `:276`). The longest site key at `21a9dcb4`, written `module.loader.load-extern-honest.jg-extern-pure-crossing.1`, is 58 bytes, and a site key over 64 blocks just as one outside the alphabet does. `E211`'s operator keys are longer by construction and are its SPEC's to fit.
   - `E209`: its derived clause takes the profile and `def` names (`docs/elements/specs/E209-ledger-check-SPEC.md:70-73`, `:585`). Its L2 is owed to a revisit (`:493`), and the helper `def`s outside the alphabet go there and to `E211` (§6).
   - `E211`: the seam had drifted. `E211`'s call splices this element's census as an in-process observer (`docs/arcs/parts/enforcement-N49.md:193-200`, `:215-222`), and since the AMEND that census is a judge that cannot hold the kernel. The observer is a probe outside every judge's closure, built by `$CC` (`docs/arcs/parts/enforcement-N10.md:224`) as `prog/e270-entry-probe.prog` is. Its observation is the rendered line until the key line exists, by item 3 of this section, where N49 names the `Reason` constructor. It is owed to `E211`'s SPEC, or to a revisit of `E211` if that SPEC is written before this is read. This element builds no observer, and the §6 seam row records it (`:296`).
6. **The position**, item 12's table continued. These rows answer the classes in Shard 3's gate log (`docs/banks/attack-position.md:351-365`) and Shard 4 (`:105-108`) that the table left out, and the `CR-refusal-<n>` row the judge writes and reads back.

   | class | CWE | how `E210` holds it |
   |---|---|---|
   | a separator inside a field, or a field missing or extra | 1286 | the child's line is one field compared whole, with no split. A `CR-refusal` row's `measured:` tokens come from item 9's alphabet, which holds neither a space nor `=` |
   | untrusted data deserialized | 502 | nothing is deserialized into values: the index and the residue are a typed `.chiral` module the judge's build compiles, and source is read as `Sexp` forms by `surface/sexp`, four constructors |
   | compressed input | 409 | no input is compressed |
   | recursive expansion | 776 | the reader expands nothing: there are no macros, entities or includes. A template is a literal joined to at most one name |
   | a forged reading: a person or another writer adds a `CR-refusal-<n>` row | 117 | the row feeds the change since and the next row's number, and no verdict reads it, as with registration's (`prog/gate-registration.chiral:1048-1060`, `:1233-1236`). The file is tracked, so a forged row is a reviewed diff |
   | one reading read as two, or two rows for one number | 93, 1288 | the head is matched on its `### CR-refusal-` prefix and the last head read wins. The record route retires the previous row in the same write (`docs/elements/specs/E208-gate-judge-floor-adopted-native-SPEC.md:169-174`) |
   | a reading naming a site that is gone, or no reading | 20 | printed as gone since the last reading, as `rg-gone` does (`prog/gate-registration.chiral:1138`); no reading prints `first reading` |
   | a torn write | 1286 | the file is written whole through the floor's `gj-write-path`. The route refuses a missing date, commit or readings file, as registration's does (`prog/gate-registration.chiral:1249`) |

7. **The mint packet.** There is one packet section, §6, and its two rows now read as amended. `docs/elements/catalog.md:659` and `docs/elements/ledger.md:481` each lag it, and §6 `:279` and `:281` are their replacements, whole. The roster sentence at `docs/arcs/enforcement-arc.md:602` takes §7 item 11's replacement, which now reads 59 and 22. None of these files was edited by this run.
8. **Prior art.** FD-73 is the method. FD-28 §6 (RUSTTIDYEC) and FD-24 (RUSTDIAG) give the census nearest this one and its key in the line, and FD-220 the gate-log classes. Owed research, unpinned: clang's `-verify` mode, which binds an expected diagnostic to a source line, for the fixture index's form. `grep -c 'FileCheck\|expected-error' records/findings.md` is 0.
