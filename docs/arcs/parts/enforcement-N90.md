---
row: enforcement/N90
arc: enforcement
title: a refusal sum the declared list omits is found mechanically
kind: law
origin: new
req: 1
status: audited
updated: 2026-11-19
---

# enforcement/N90: a refusal sum the declared list omits is found mechanically

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the element has a number. The mint reads §6.

Measured 2026-11-19 on the working tree at `ba3ce26d`. That tree carries other
lanes' uncommitted edits under `lib/lowering/`, `lib/ports/` and `prog/demo/`.
None of them is cited, and the counts below include whatever `data` forms
those edits hold. The measurement is a scratch reader written in the session
scratchpad (`n90/`, uncommitted). It tokenizes every `.chiral`, `.port` and
`.prog` file under `lib/` and `prog/`, skipping `;` comments and string
literals, and applies the three rules in §5. It is not the compiler's reader,
so the SPEC's step 0 re-takes every figure with the native walk. No
`bin/chirality` call was needed, and none was made.

⚑ *Audit 2026-11-19: the audit re-ran the same scratch reader with two corrections (§2, the failing-arm paragraph) over the run's saved declaration list, reading `case` arms from the working tree at `31d60b58`, and hand-read 34 finds for precision. No `bin/chirality` call was made.*

## 1. The obligation

When a new refusal sum lands without a profile or a declared entry, the
refusal census goes red on it by name. The sum does not sit outside the
census unseen.

`E210`'s census (`docs/elements/specs/E210-gate-census-SPEC.md` §1) accounts
for every refusal site of the sums its profiles name. Its `gc-owe` adds a
`<profile>.sum.<name>` key only for "each declared unprofiled sum that still
has a `data` form in the sources" (`:293-294`). A sum nobody declared owes no
key, so it raises no finding. The SPEC names that gap as this row
(`:596-598`).

This serves requirement 1 (`docs/arcs/enforcement-arc.md:43`). Under
[[decisions/decision-full-enforcement]], a capability sits at ENFORCED or its
row says why not. The gate derivation (`N48`, `E210`) is how a refusal's G
and M cells get derived, and a refusal sum outside it never gets derived at
all. The roster row's own cells read `req` 1.

⚑ *Audit 2026-11-19: requirement 1 was cited at `enforcement-arc.md:18`, a line about the tracked tree; it sits at `:43`.*

## 2. What the tree holds

**Banks.** No bank names "refusal sum" as a concept (`grep -rln 'refusal sum'
docs/banks` finds none). The concept lives in three places. `E210`'s SPEC and
design (`docs/arcs/parts/enforcement-N48.md`). `E201`'s shape census and its
definitions (`docs/definitions/shape-census.md:59-62`). The errors-as-values
arc's carrier census (`docs/arcs/errors-as-values-arc.md:107-116`). Those
three already hold every piece this row reads, so no bank is built here: each
of the three is a single home, and this row joins them rather than adding a
fourth.

**The declared list, in `E210`.**
- The kernel profile names `Reason` as the sum, `r-judged` as its container
  and `Judg` as its inner sum. It excludes the relays `r-relayed` and
  `r-skipped`, each with a reason and no owner
  (`E210-gate-census-SPEC.md:216-220`, `:441-445`).
- Three sums are declared unprofiled: `SkReason` under
  `lowering-and-emit/LE70`, `TckR` under `errors-as-values/EV7` and `TotalR`
  under `checker-core/CK21` (`:83-85`, `:454-457`). Each one is a
  `<profile>.sum.<name>` key in the kernel profile's residue.
- `gc-residue-findings` blocks on an owed key with no entry, a stale entry, an
  entry with no reason or no owner, a duplicate key, and an owner whose form
  is not `<arc>/<id>` (`:295-296`, `:103`).
- `E210` is minted, its SPEC is audited, and it is unbuilt.

**The four declared sums, at their declarations.**
- `Reason` at `lib/typing/diag.chiral:133`, `Judg` at `:101`, `Subject` at
  `:80`.
- `SkReason` at `lib/lowering/skip-diag.chiral:15`, carried by the record
  `SkRec` (`:16`).
- `TckR` at `lib/lowering/tal/check.chiral:47`.
- `TotalR` at `lib/typing/totality-check.chiral:131`.

**What already discovers sums by shape.**
- **`E201`, the shape census.** `prog/shape-census.prog` reads every
  declaration in `lib/` and `prog/`, from a path list its caller hands it
  (`:20-25`).
  - Its `SC-result-sum` row is "exactly one ok-side arm and at least one
    err-side arm" (`docs/definitions/shape-census.md:59`), by `result-sum?`
    (`prog/shape-census.prog:171-174`).
  - An err-side head ends `-err`, `-bad` or `-fail`, or is `bad!`
    (`:114-115`). An ok-side head ends `-ok`, is `ok!`, or ends `-r` beside
    an err-side head (`:119-120`).
  - Measured: 91 `data` forms meet it tree-wide, 77 of them under `lib/` and
    37 in the compiler closure.
  - It asserts nothing and always exits 0 (`:11-14`). It knows no profile and
    no declared list. Its error-side vocabulary misses `-refused`, which is
    how `ExpectR` (`lib/evidence/test-floor.chiral:431`) and `RunEnd`
    (`lib/runtime/proc.chiral:88`) spell refusal. It cannot see a reason
    vocabulary like `SkReason`, whose arms carry no error suffix.
- **The errors-as-values carrier census** counted "76 two-arm ok/err boundary
  sums" by the same wide predicate (`errors-as-values-arc.md:109`, rung
  IMPLEMENTED). `E201` is the reproducible form of that census
  (`prog/shape-census.prog:4-9`).
- **`E219`'s blob owner** maps every data type and constructor to the extent
  that defines it, over a resolved blob (`lib/evidence/blob-owner.chiral`,
  status-ledger row for `E219`). That is the tree's existing per-module key
  for a declaration.

Nothing here compares a discovered sum against `E210`'s declared list, and
nothing finds a sum that is a refusal vocabulary without an error suffix.
The status-ledger rung for this capability is none: no row claims it.

**The measurement: what makes a sum a refusal sum.** The row names two cues
(`enforcement-arc.md:1697`): constructed on a failing path, and matched by a
refusal printer. This run added a third, carried in an err arm. The first and
third were tried over the declarations and the `case` arms of every `def`,
scored by recall on the four known non-profile sums (`Judg`, `SkReason`,
`TckR`, `TotalR`), each removed from the declared list in turn and then all
four together. The printer cue was not taken as a rule: the tree's printers
follow no naming form (`dg-judg-msg`, `res-err-msg`, `tot-holdout-msg`, and
97 `def`s whose names hold `msg`, `text` or `why`), and recall reached 4 of 4
without it. It is a named limit in §5.

⚑ *Audit 2026-11-19: this read "the row asked for three cues" and "each was tried"; the row names two, and the printer cue has no row in the table below.*

| rule | reads | alone, the four rediscovered | count tree-wide | why kept or cut |
|---|---|---|---|---|
| **D**, declaration | a sum with an arm named in the failing vocabulary: E201's four, plus `-refused`, `-error`, `-reject` | `TckR` | 101 | kept; it is E201's predicate, widened by the measured `-refused` miss |
| carriage, transitive | every sum reachable from a failing arm's field types | all, with `Term`, `Qty`, `Bool`, `List`, `Maybe` | 23 extra in the closure alone | cut: evidence types such as `Term` ride in failing arms and are not refusals |
| **C**, carriage, exclusive | a sum with no type parameters and two or more arms, reached from a failing arm's field through one-arm records and `List`, whose every direct field occurrence in a sum of two or more arms is a failing arm | `Judg`, `SkReason` | 7 more | kept. `SkReason` reaches `r-skipped` only through the record `SkRec` (`skip-diag.chiral:16`), and `SkRec` also rides in the success arms `fr-ok` and `br-ok` (`compile-front.chiral:457`, `compile-back.chiral:133`). So the exclusivity test must stop at the record |
| translation, any arm | a sum some `case` arm on which has a body building a failing arm | `TotalR` | 60 more, `Term`, `Sexp`, `Value`, `Instr` among them | cut: a checker refuses some input forms, so input sums match |
| **E**, translation, every arm | a sum with no type parameters and two or more arms, with a field-carrying constructor matched by one or more `case` arms in the tree whose body is headed by a constructor, every such arm headed by a failing one. An arm whose body is headed by no constructor (a print, a trace, a call, a literal) reports or stops and translates nothing, so it counts neither way | `TotalR` (its one match, `compile-front.chiral:525`, is `(fl-err …)`) | 6 more by the native walk at `9995d6ef`; the scratch reader's 7 (6 before the audit's re-measurement below) held `Surf` | kept |

A **failing arm** is a vocabulary arm, or any arm of a profiled or C-found
sum. An E-found sum contributes only its translated arm, to C and to E
alike. That stops a cascade: the any-arm form, cascading, pulled `Clause`,
`DoStmt` and `Neut` in. **The fixpoint is seeded by the vocabulary and the
profiled sums only.** A declared (`rs-e`) or excluded (`rs-x`) entry seeds
nothing: the rules must find it, or it reads stale. The rules run to a
fixpoint.

⚑ *Audit 2026-11-19: declared sums seeded the fixpoint, with every arm failing. That made "a declared sum no longer discovered" undecidable, since a seeded sum is always found, and it counted a result-shaped sum's success arm as failing (`TotalR`'s `tot-proven`, `TckR`'s `tck-ok`). Re-measured with the scratch reader: seeding by the profile alone leaves recall at 4 of 4 and moves no count below.*

⚑ *Audit 2026-11-19: the reader that produced the first figures let an E-found arm feed C only, while this paragraph said it fed every rule. Re-measured under the paragraph's rule, E also finds `TblR` (`lib/lowering/mach/asm-reloc.chiral:72`, `tbl-dup`, which every match turns into `asm-dup`), and `totality.chiral`'s `Verdict` is found through `not-total` to `tot-holdout` (`lib/typing/totality-check.chiral:150`) without `TotalR` seeded. The table below is the re-measurement; the first reading was 53, 104, 118 and 48, 99, 113.*

**Recall.** With the four removed from the declared list together, D, C and E
rediscover all four: `TckR` by D, `Judg` and `SkReason` by C, `TotalR` by E.

**Count at HEAD, by distinct sum name.** Name alone merges forms: 30 names
carry more than one `data` form tree-wide, three different `Verdict` sums
among them (`lib/typing/kernel-core.chiral:39`, `lib/typing/totality.chiral:50`,
`lib/lowering/tal/spec.chiral:50`). The scratch reader also resolves a field
type by name, so carriage and translation evidence is pooled across a name's
forms.

| scope | data forms | refusal sums | of them outside the five E210 names |
|---|---|---|---|
| compiler closure, 66 modules from `prog/compiler.prog` | 222 | 53: D 39, C 5, E 7, `Reason` and `Judg` profiled (`TckR` sits outside the closure) | 49 |
| `lib/` | 428 | 105: D 87 (`TckR` among them), C 8, E 8, the two profiled | 100 |
| `lib/` and `prog/` | 680 | 119: D 101 (`TckR` among them), C 8, E 8, the two profiled | **114** |

- **Keyed by module and name**, the count is higher. Ten found names hold a
  D-matching form in two or three modules (`BR`, `FR`, `LoadR`, `OpenR`,
  `PR`, `RLR`, `RunR`, `SR`, `SpawnRes`, `Turn`), seven more forms than
  names, so at least 121 keys sit outside the five. `SpawnErr` and `Verdict`
  are found by C and E under one name and are not split by this reader. The
  SPEC's step 0 takes the module-keyed figure with the native walk.

- **Where they sit**, by the first reading's 113, to which the audit's
  re-measurement adds `TblR` in `lib/lowering`. `lib/protocol` 28, `lib/lowering` 15, `lib/typing` 15,
  `lib/evidence` 11, `lib/surface` 10, `lib/module` 9, `lib/ports` 9,
  `lib/runtime` 5, `prog/prapanca` 5, `prog/scriba` 5, and 1 each in six
  other places.
- **C finds:** `Decl`, `ExRefusal`, `MfErr`, `Relay`, `SpawnErr`,
  `StreamMode`, `Subject`, beside `Judg` and `SkReason`.
- **E finds:** `AsmR`, `DiffR`, `FldR`, `PortR`, `TblR`, `Verdict`,
  beside `TotalR`. The scratch reader also found `Surf`; the native walk does not.
- **Precision, sampled by hand at 82%, about 91% weighted.** A refusal sum
  here is a sum one or more of whose arms is a refusal or a failed outcome,
  result sums included. Every C and E find (14) and 20 of the 100 D finds
  outside the five (drawn at seed 90) were read at their `data` forms:
  - **C, 3 of 7.** `ExRefusal`, `MfErr`, `SpawnErr` are refusal sums.
    `Decl`, `Subject` (`lib/typing/diag.chiral:130`, `:80`) and `Relay`
    (`:70`) are `Reason`'s evidence vocabulary: every arm of a profiled sum
    counts failing, so a zero-parameter sum riding only in its arms meets C.
    `StreamMode` (`lib/protocol/http.chiral:469`) is a parse state: its one
    direct occurrence is inside the one-arm record `ChatStream` (`:473`),
    so C's exclusivity test holds vacuously.
  - **E, 6 of 7, and 6 of 6 by the native walk.** `AsmR`, `DiffR`, `FldR`, `PortR`, `TblR` and `Verdict`
    are refusal sums. `Surf` (`lib/surface/surface.chiral:32`), the surface
    syntax, is not: one of its constructors is refused at every match, the
    input-sum class E's every-arm test narrows and does not close. The native walk does not find it.
  - **D, 19 of 20.** `Cond` (`lib/runtime/poll.chiral:17`, `c-err`) is a
    poll readiness flag, not a refusal. The other 19 are result sums whose
    err arm is a refusal or a crossing's failed outcome (`SendR`, `TimeR`,
    `SleepR` and kin in `lib/ports/`), which count: a crossing's failure is
    a refusal the program handles.
  - Weighted by rule over the 114, about 95 + 3 + 6 = 104 are refusal
    sums, near 91%. The false positives go out as `rs-x` lines at the first
    reading, each with its reason and owner.

⚑ *Audit 2026-11-19: this read "precision is unmeasured", naming `StreamMode` and `Surf` as likely false positives. The audit measured the sample above and found C's two structural false-positive mechanisms.*
⚑ *Revisit 2026-11-19 (EN-100): rule E read "whose every `case` arm in the tree has a body headed by a failing constructor" until 2026-11-19. Under that reading the native walk at `9995d6ef` (`E361`'s SPEC §2) does not find `AsmR`: five `asm-dup` arms in four `prog/` programs print or trace instead of translating (`prog/e266-tail-listing.prog:85`, `prog/e266-tail-stack.prog:238`, `:250`, `prog/e273-i64str-subject.chiral:54`, `prog/zero-subject.chiral:101`), and `TblR`, whose one match builds `asm-dup` (`lib/lowering/mach/asm-reloc.chiral:174`), falls with it. The scratch reader found both only because it read `case` arms in files holding a `data` form. Re-measured with the native probe under the amended reading: 126 keys (D 108, C 9, E 7, two profiled), 121 outside the five `E210` names, 118 distinct names (113 outside); `lib/` 109 (104 outside), the compiler closure 52 (48 outside). The change against the SPEC's 124 is `AsmR` and `TblR` and nothing else; `Surf` stays unfound. Recall holds 4 of 4 with `Judg` unprofiled. Precision: E 6 of 6 outside the five, C 4 of 8, D 19 of 20 sampled, about 112 of 121 weighted, near 93%.*
## 3. The delta

Not closed. `E201` discovers result sums by one of the three rules, D, over
a narrower vocabulary. It holds no declared list to compare against, and it
gates nothing (`prog/shape-census.prog:11-14`). `E210` holds the declared
list and discovers nothing. Missing:

1. **A discovery pass** over every `data` form in `lib/` and `prog/` that
   computes D, C and E to a fixpoint, keyed by module and name. Name alone
   collides: there are three `Verdict` sums.
2. **The comparison:** each discovered sum is profiled, declared, or
   excluded, and every declared or excluded line carries a reason and an
   owner. Anything else blocks, and so does a declared or excluded sum that
   is gone or no longer discovered (stale).
3. **One declared list.** The three `<profile>.sum.<name>` entries now in the
   kernel profile's residue move into it, so the list exists once.
4. **A first reading:** every discovered key classified (114 by name, at
   least 121 by module and name), the owners named, the false positives
   excluded with reasons.
5. **Falsifiers:** a sum each rule must find, and a sum each rule must not
   find, planted in the fixture profile; a live source mutant adding an
   undeclared result sum.

## 4. The shapes

### Shape A: a discovery step inside `E210`'s census, one declared list

`lib/evidence/gate-census.chiral` gains `gc-discover`. Phase 161's front end
hands every source under `lib/` and `prog/`, as `E201`'s caller hands its
path list, each on a `dsrc <root> <path>` line that only `gc-discover`
reads. A tree-level census module `tools/test/census/refusal-sums.chiral`
holds the list. Each discovered sum is keyed `sum.<module-key>.<Name>` and
classified one of three ways:
- **profiled:** a profile record names it as its sum or inner sum;
- **declared:** an `rs-e <key> <why>` entry, a refusal sum awaiting its
  profile;
- **excluded:** an `rs-x <key> <why>` entry, not a refusal sum, with its
  reason.

Both entry kinds take their owner from one owner map keyed by module prefix,
on `rk-owners`' model (`E210-gate-census-SPEC.md:104`), and both are
`GjEntry`s. `gc-owe` gains every discovered key that is not profiled,
excluded keys included. The existing `gj-residue` findings then block on an
unlisted, stale, unreasoned or unowned key, with no new verdict code.

⚑ *Audit 2026-11-19: `gc-owe` gained only keys "neither profiled nor excluded". `gj-residue` reports an entry whose key is absent from the owed list (`E210-gate-census-SPEC.md:103`), so every `rs-x` line would have read stale. And `src` is `E210`'s per-module line (`:323-324`), which its walk reads for sites over every source (`:231-232`): handing every file on it would have widened `E210`'s site walk to the whole tree. The discovery's sources now ride their own line.*

- **Costs:** Phase 161 reads about 390 files where it read five (389
  tracked `.chiral`, `.port` and `.prog` files under `lib/` and `prog/` at
  `31d60b58`, 391 in its working tree). The parse cost is unmeasured; `E210`'s probe read 123 `lib/`
  files with no refusal (`E210-gate-census-SPEC.md:93`). It needs `E210`
  built first. `E210`'s step 3 residue loses its three `sum.` lines, so
  `E210`'s SPEC owes a revisit; §6 lists what it touches.
- **Forbids:** a second declared list. A sum that sits outside the census
  without a line saying why.

### Shape B: a separate discovery gate with its own residue

A new judge and phase read every source and compare against its own list.
`E210`'s declared `sum.` entries stay where they are.

- **Costs:** two lists of refusal sums, the profile records and the new
  residue, which drift. That is the defect `CLAUDE.md`'s second-statement
  rule names. It adds one more phase and judge to register.
- **Forbids:** nothing Shape A does not.

### Shape C: widen `E201`'s shape census

`prog/shape-census.prog` already reads every declaration. Add C and E there.

- **Costs:** `E201` asserts nothing (`:11-14`) and stays out of the suite
  until its revisit against [[decisions/decision-census-gates]]
  (`decision-census-gates.md:64-68`). It knows no profile, so it cannot say
  "omitted from the declared list". Its predicate is errors-as-values'
  EV1 wide reading, and widening it moves `EV12`'s pinned counts.
- **Forbids:** comparison against the declared list, which is the row.

### Shape D: a declaration mark

Each refusal sum carries a mark in its `data` form, and the census reads the
marks.

- **Costs:** a new form in the language, and the mark is exactly the thing a
  new sum can omit. The heuristic still has to run, to find an unmarked sum.
- **Forbids:** nothing on its own.
- Prior art: Rust's `std::error::Error` trait marks an error type
  nominally. This is unpinned and owed research. No conclusion rests on it.

## 5. The call

**Shape A.**
- It is the only shape with one declared list.
- The row asks for discovery measured against the list `E210` holds, and A
  reads that list where it lives.
- B duplicates the list. C cannot see the list. D still needs A's pass.
- A is still its own element. It mints its own number and owns its rows
  (X15, L9), mutants and first reading. What it shares with `E210` is the
  library, the judge, the phase and the residue judgment, so a discovered
  sum is owed through the same `gj-residue` as a site.

⚑ *Audit 2026-11-19: shape honesty tested. Inside `E210`'s phase is right: the comparison is against `E210`'s owed list, and a phase of its own would carry Shape B's second list. The four shapes are distinct.*

| decision | disposition |
|---|---|
| what makes a sum a refusal sum | **RESOLVED** by measurement (§2): D ∪ C ∪ E to a fixpoint, with the failing-arm set as §2 defines it. The vocabulary is declared data in `refusal-sums.chiral`: E201's four (`prog/shape-census.prog:114-115`) plus `-refused`, `-error`, `-reject`. Each addition is measured by what it finds, so the list is data and adds no second predicate. Its drift from `E201`'s is a named limit below |
| which trees | **RESOLVED**: `lib/` and `prog/`, as `E201` reads (`prog/shape-census.prog:2`) and as the row says, "the tree's data declarations". `tools/test/samples/` is fixture source and is out of scope |
| crossing outcomes (`RecvR` and kin) count | **RESOLVED** by [[decisions/decision-census-gates]]: the author would "block outright and give convenient handling", and the reason "its iffy and why in a good view" (`:26-30`). A sum that may or may not be a refusal is listed, never skipped. The convenient handling is one `rs-x` line with its reason |
| an exclusion carries an owner | **RESOLVED** by [[decisions/decision-census-gates]]: every site the census finds is fixed or listed, and "a residue entry names its `file:line`, why it stands, and the roster row that owns its fix" (`:32-34`); the gate blocks on "an entry with no reason or no owning row" (`:42`). A discovered sum is a site this census finds, and `refusal-sums.chiral` is its residue file, so an `rs-x` line is an entry and owes an owner. Its owner comes from the same module-prefix map as an `rs-e` line's, so the convenient handling stays one line. What the owner owns is the classification: reclassifying the sum as `rs-e` if it becomes a refusal, or narrowing the rule that found it. `E210`'s relays (`E210-gate-census-SPEC.md:219-220`) are no precedent against this: they are fields of the profile record, part of the census's definition fixed in an audited design, and no residue entry. Reading an exclusion as ownerless would narrow a settled ruling, which is the author's |
| owners of the real ones | **RESOLVED**: the owner map is keyed by module prefix, and each prefix maps to the row that will profile that module's sums. The first reading opens a row in each owning arc that lacks one. A roster row opened for residue is clerical (`records/author-calls.md`'s register practice, as `E210` step 0 had `N90` opened, `E210-gate-census-SPEC.md:200-205`) |
| keying | **RESOLVED**: `sum.<module-key>.<Name>`, the module key as `E210`'s (`:226-227`), under `E210`'s 64-byte bound on every key (`:112`) |
| where it builds | **RESOLVED**: inside `E210`'s library, judge and front end, after `E210`'s step 4. One phase, 161 |

⚑ *Audit 2026-11-19: the exclusion row read "an exclusion carries no owner", RESOLVED by `E210`'s relays, and asked the audit to test it. Tested against `decision-census-gates.md:32-34` and `:42`, it fails: the relays are profile fields, not residue entries. An `rs-x` line now carries an owner from the module-prefix map.*

**Named limits.**
- A refusal carried only as `Str` with no sum, such as `fl-err (msg Str)` at
  `compile-front.chiral:518`, is a vocabulary arm of `FL`. Its reasons are
  text. That is errors-as-values' subject (`EV12`, `EV17`), not this row's.
- A refusal sum whose arms avoid the vocabulary, that rides in no failing
  arm, and is never translated arm by arm into one, is not found. Recall on
  the four known sums is 4 of 4, which does not prove recall on unknown
  ones.
- The row's printer cue, a sum matched by a refusal printer, is not a rule.
  The tree's printers carry no common name form, and recall reached 4 of 4
  without one. A refusal sum found only by its printer is missed.
- C's two false-positive mechanisms stand at about half its finds: a
  profiled sum's evidence vocabulary rides only in its arms, and a sum seen
  only inside one-arm records passes the exclusivity test vacuously. Each
  such find is one `rs-x` line.
- The vocabulary can drift from `E201`'s. A revisit of `E201` against this
  element may share one function from `lib/evidence/`. That is not done
  here, because it would move `EV12`'s pinned readings.
- The reader is shared with the compiler, which is `E210`'s limit
  (`E210-gate-census-SPEC.md:602-604`).

**NEEDS-AUTHOR:** none.

**Prior art.** rustc's tidy check lists the error codes used in the compiler
source and checks each one against the registry, with exemptions as named
lists (FD-28 §6, `records/findings.md:431`; `E210-gate-census-SPEC.md:143-148`).
That is the same discovery-against-declared-list, keyed by an explicit code.
This tree has no code to key on, so the discovery is by shape and by use.
Rust's `Error` trait, a nominal mark (Shape D), is owed research and unpinned.
`grep -n 'std::error::Error' records/findings.md` finds nothing.

## The gate log (FD-220, Shard 3)

The discovery's output is parsed: Phase 161's rows go to `E213`'s trace, and
the tally goes to the log `run_phase` reads (`E210-gate-census-SPEC.md:150-160`).
The subject here is the tree's own source, not a candidate's stderr. It is
still text the judge relays, so the classes in
`docs/banks/attack-position.md` Shard 3 are carried.

| class | CWE | held by |
|---|---|---|
| a forged result line, spelled in a sum or arm name | 117 | the item printed is a key in `E210`'s alphabet `[A-Za-z0-9._-]`, checked before it is printed (`:112`). A key holds no space, so it cannot spell `  ok    ` or `<n> passed, <n> failed`. Reasons and any relayed text go through `gc-vis` (`:305-310`) |
| a forged host stop | 117 | inherited: the judge reads no subject's last line as a stop. Discovery runs no child |
| one line read as two | 117, 93 | a key outside the alphabet blocks and is not printed raw; `gc-vis` escapes control bytes in reasons |
| a separator inside a field, or a field missing or extra | 1286 | `E213`'s fixed-field trace line; L9 prints one key per item |
| two lines for one key | 1288 | a duplicate key in `refusal-sums.chiral` blocks (`E210`'s duplicate-entry finding) |
| a truncated or interleaved line | 1286 | `E213`'s one writer per trace file |
| a line naming a sum that no longer exists | 20 | the stale finding on `rs-e` and `rs-x` |
| no trace read as no failure | 20 | `E213`'s W4 and W5; L9 fails closed when no source is read (`E210`'s L0) |
| a flood | 400 | the trace file is apart from subject output; discovery prints keys, at most 64 bytes each |

## 6. The mint packet

**One element.** The pass, the declared list's move, the first reading and
the falsifiers constrain each other. The list's form fixes what the pass
compares, and the first reading is the pass's first output. Band: Lane A's
`E184-E189` is spent and bands are advisory (`decision-lane-split.md:38-48`),
so it takes the next free number tree-wide.

(each row below starts with the element number)

catalog row:

`| E<NN> | **Refusal-sum discovery**: every data form in lib/ and prog/ read for refusal sums by three rules to a fixpoint (an arm in the failing vocabulary; a sum carried only in failing arms through records; a constructor every case arm of which that builds a constructor builds a failing one), keyed by module and name, and each one found accounted in E210's census as profiled, or as a declared or excluded entry with a reason and an owner, blocking on an unlisted or stale sum | tool | FD-28 §6 (rustc tidy error-code registry) | published method, adapted | E210's census sees only the sums a profile or an entry names; measured 2026-11-19, 114 sums outside the five it names by distinct name over lib/ and prog/, at least 121 by module and name, about 91% of them refusal sums by a hand sample | SH |`

ledger row:

`| E<NN> | refusal-sum-discovery | design | Refusal-sum discovery: gc-discover in lib/evidence/gate-census.chiral reads every lib/ and prog/ source handed by Phase 161's front end, finds refusal sums by vocabulary, exclusive carriage and every-arm translation to a fixpoint, and accounts each in tools/test/census/refusal-sums.chiral as profiled, declared or excluded, every entry with a reason and an owner by module prefix; E210's three sum entries move there | enforcement/N90, E210 | SH |`

⚑ *Audit 2026-11-19: the ledger row's cites cell named only the row; the element builds inside `E210`'s library and phase, so `E210` is cited, as `E210`'s own row cites `enforcement/N48`.*

**What it builds** (after `E210` step 4):
1. **`gc-discover`** in `lib/evidence/gate-census.chiral`: D, C and E over
   `GcSrc`s to a fixpoint, keyed by module and name. It returns each sum's
   key, the rule that found it, and the arm or field path that is its
   evidence, for the view.
2. **`tools/test/census/refusal-sums.chiral`**: the vocabulary, the owner
   map by module prefix, and the `rs-e` and `rs-x` lines, each owned through
   the map. `SkReason`, `TckR` and `TotalR` move here from the kernel
   residue.
3. **The front end** hands `dsrc` for every `.chiral`, `.port` and `.prog`
   under `lib/` and `prog/`. `E210`'s `src` lines and its site walk stay on
   the profile's modules. The library's path stays on an assignment line
   (`E210-gate-census-SPEC.md:105`).
4. **Rows:**
   - **X15**, fixture mode: a planted D sum, a C sum through a record that
     also rides in a success arm, and an E sum, one of whose matches only prints, are found. A parametric
     container and an input sum refused in some arms and not others are not
     found. A same-name pair in two modules is keyed apart. A fixture sum
     the fixture list omits is reported unlisted.
   - **L9**, full mode: every discovered sum is accounted, and no `rs-e` or
     `rs-x` line is stale.
5. **Mutants:**
   - MF15, the vocabulary emptied: X15.
   - MF16, record transparency dropped, so the C sum is missed: X15.
   - MF17, E's every arm weakened to some arm, so the input sum is flagged:
     X15.
   - MF18, keyed by name alone: X15.
   - MS9, `(data Zz () (zz-ok) (zz-err (m Str)))` appended to
     `lib/typing/qtt.chiral` in a scratch `lib/`: L9.
   - The live control is `E210`'s M1.
6. **The first reading** in `CR-refusal-<n>` gains `sums=<n> profiled=<n>
   declared=<n> excluded=<n>`. A `records/enforcement-arc.md` row records the
   module-keyed count and its classification, the precision beside it. Rows open in each owning arc that lacks one.

**Size:**
- about 150 native lines of library: three rules, the fixpoint, the keying;
- about 30 lines of judge and 15 of shell;
- a census module of about 150 lines at the first reading: at least 121
  keys, the owner map and the vocabulary;
- four fixture files;
- one record row.

The basis: `E210`'s step sizes for the walk (`E210-gate-census-SPEC.md:313`,
`:513-516`), scaled to three rules over `data` forms, and the measured 114 names.

**Follow-on and dependencies:**
- `E210` must be built first. Its SPEC owes a revisit, triggered by this
  element's mint, over exactly these places in
  `docs/elements/specs/E210-gate-census-SPEC.md`:
  - `:83-85`, the out-of-scope line: `SkReason`, `TckR` and `TotalR` are no
    longer `E210`'s declared entries; they are `rs-e` lines in
    `refusal-sums.chiral`, under the same three owners.
  - `:103`, the owed list `gj-residue` reads: "declared sums" leaves `E210`'s
    list, and this element's discovered keys join it.
  - `:293-294`, `gc-owe`'s `<profile>.sum.<name>` item: removed. The key form
    changes to `sum.<module-key>.<Name>` and the item to every discovered,
    unprofiled key.
  - `:322-324`, the judge's input: a `dsrc <root> <path>` line beside `src`.
  - `:454-457`, step 3's kernel residue: the three `sum.` entries and their
    `rk-owners` lines leave it.
  - `:513-516`, step 3's size: "3 `sum`" leaves the residue module's count.
  - `:596-598`, the limits: the discovery line names this element's number
    in place of the open row.
- An `E201` revisit may share the vocabulary function (named limit, §5).
- Owners named at the first reading: `lowering-and-emit/LE70`,
  `errors-as-values/EV7` and `checker-core/CK21` for the three that move,
  plus the rows opened then.
- The roster row reads `designed` in `docs/arcs/enforcement-arc.md:1697`,
  moved by the orchestrating session at `f7685a3d`.
- `E201` and `prog/shape-census.prog` are untouched. `E201` reads D's
  narrower vocabulary and pins `EV12`'s readings; this element reads its own
  vocabulary from `refusal-sums.chiral`. The two drift until `E201`'s
  revisit (named limit, §5).

⚑ *Audit 2026-11-19: the E210 revisit was "a revisit for the three `sum.` lines"; it now lists every place the move touches. The roster line read `open`, owed to the session; the session moved it at `f7685a3d`.*

⚑ *Revisit 2026-11-19 (EN-100): §6's catalog row read "a constructor every case arm of which builds a failing arm", and X15's E sum carried no printing match, until 2026-11-19. Rule E now counts only `case` arms whose body is headed by a constructor (§2's table). `E361`'s SPEC owes a mutant beside MF19 and MF20: an arm headed by no constructor counted as a success arm, so X15's E sum is missed.*
