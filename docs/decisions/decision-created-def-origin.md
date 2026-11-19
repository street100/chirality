---
node: decision-created-def-origin
layer: decision
related: [decision-def-partition, arcs/enforcement-arc, records/author-calls, records/findings, splitting-law]
status: draft
updated: 2026-10-03
---

# Decision: a created definition carries its origin beside its own fate, and an origin that survives takes one arm

Derived 2026-10-03 under `.planning/protocol/reconcile.md`, verdict `DISSOLVED`.
It is `draft` until the check run that follows every dissolution has tried to
revive an eliminated option, and the author keeps a veto
([[records/author-calls]], the row this note is cited from).

⚑ **Checked 2026-10-03: holds with corrections.** The author's words for the
2026-09-10 pick name no arm (§5). A4's census leg is withdrawn and A4 falls on
other grounds (§2). The splitting law reaches A5 and M2 by analogy only, and
both fall on regularity and the sources. One unlisted option, A7, falls to
`records/author-calls.md:541`. No eliminated option revives.

## 0. The fork

**Where a created definition's origin is recorded in E184's fate record, and how
many arms a definition takes when it is an origin.** [[records/author-calls]]
`:86`, raised 2026-09-10 by [[records/enforcement-arc]] EN-30 and stated in
`docs/arcs/enforcement-arc.md:1168-1181`. Two halves.

- **(a)** whether `specialize-singletons`' creations and `outline`'s creations
  take one arm or two. `lift-lifted`
  (`lib/lowering/upper/specialize-singleton.chiral:195`) builds `<gname>$<i>` from
  one field body of one global, 13 on `prog/compiler.prog`. `outline`
  (`lib/lowering/upper/lower.chiral:311`) builds `<name>$<ncase>` from one case of
  one definition, and `lower-defs` adopts it as `(cons main extra)` at
  `lib/lowering/compile-back.chiral:267`, 40 on the same program.
- **(b)** whether a definition that survives the pass and is also the origin of
  a created one takes one arm or two. `alloc-growing` is the measured instance:
  origin of three lifted names, retained by `prune-live` (`:227`), skipped at
  `compile-fn` (`docs/examples/E184-def-fate-sum.md` §1 M-D).

The ruled domain is fixed and this note keeps it: the pre-pass def set plus what
the pass created, deletion never a fate, `ft-specialized` the only exit
(`records/author-calls.md:87`). `docs/elements/specs/E184-def-fate-sum-SPEC.md`
§3 decisions A and B gate Step 9 on this call.

**The answer.** A created definition is a domain member with its own outcome.
Its provenance is a second field of the record, typed apart from the outcome:
`FateRec` carries `def-name`, an origin and a fate. The origin is a closed sum of
two arms, pre-pass, or created from one named definition by a named mechanism,
and the mechanism is itself a closed sum over the two creators. `Fate` keeps the
four outcome arms, `ft-emitted`, `ft-specialized`, `ft-erased` and `ft-skipped`.
So (a) answers one origin arm for both creators, and (b) answers one arm, the
definition's own outcome, because its role as an origin is stated on each
created definition's record.

## 1. The options

Half (a), how a created definition is recorded:

| | option | where it is written |
|---|---|---|
| A1 | one outcome arm `ft-created (by Str)` for both creators | R1's second ⚑, `enforcement-arc.md:1154`; SPEC Step 9 |
| A2 | two outcome arms, one per creator | DWARF's three constructs, FD-22 item 10 |
| A3 | one outcome arm with a mechanism tag | GCC's and MLIR's shape, FD-22 item 10 |
| A4 | outlined extras stay labels in the origin's `ft-emitted`, lifted names take `ft-created` | the design's §5 spelling and M-A, SPEC decision A |
| A5 | `ft-created (by Str) (then Fate)`, the outcome nested inside the provenance arm | written nowhere |
| A6 | the origin as a typed field beside an outcome `Fate` | written nowhere. DWARF's concrete entry holds its own attributes beside `DW_AT_abstract_origin` (DWARF5:6068-6070) |

Inside A6, how the mechanism is recorded: M1 a closed tag on one created arm;
M2 two created arms, one per creator; M3 no mechanism; M4 a `Str` tag.

Half (b), the surviving origin: B1 one arm, its own outcome; B2 two arms,
`ft-specialized` and its outcome; B3 one arm, `ft-specialized`.

## 2. Eliminated

**A1, A2 and A3 fall to R7 on a measurement.** Each puts the provenance in the
outcome sum, so a created definition holding `ft-created` has no outcome. The
created names carry outcomes of their own: the emitted program holds `x64$0`
(M-D) and the 40 outlined extras (M-A), and the skip channels key their records
by `(tfn-nm f)` (`compile-back.chiral:188`, `:208`), which is an outlined name
when the dropped `TFn` is one (M-B, `E184-def-fate-sum.md:77`). R7 folds the
fates to the emitted set and fails the compile on a definition with two fates
(`enforcement-arc.md:1293-1295`). An emitted created name under A1 to A3 either
takes `ft-created` alone, so its label is claimed by no fate and `conserve`
answers `cs-unclaimed` (`E184-def-fate-sum.md:551`), or takes `ft-emitted` beside
it, so `conserve` answers `cs-twice`. Both refuse `prog/compiler.prog`. A skipped
created name loses its `SkReason`, which R1 and R2 require. Admitting an arm pair
or reading the label off the name would amend R7 or carry structure in a string,
which R2 forbids.

⚑ **Checked 2026-10-03: R7 removes the spelled arm, and the skip path removes
the variant.** A created name's label is its own `def-name`, so a fold may read
`ft-created` as claiming that name. That variant answers neither `cs-unclaimed`
nor `cs-twice` on an emitted created name, and R7 alone does not remove it. It
falls on R1 and R2: a created name the back refuses has no arm for its reason. A
lifted global reaches `lower-defs`' `le-skip` arm (`compile-back.chiral:265-266`)
like any def, and an outlined block reaches `filter-erasable` and `prune-pass`
(`:188`, `:208`) through the accumulator `:267` fills. The path is in the code.
How many created names `prog/compiler.prog` skips is unmeasured. Giving
`ft-created` an outcome per arm is A6 spelled as a sum. The emitted count was
re-run: `bash tools/test/opt-census.sh` on 2026-10-03 reads `tfns=1562` and
`defs=1532 skipped=10`, so `1562 - 1522 = 40` outlined extras.

**A4 falls to FD-23 and to this tree's measurement.** FD-23's one unanimous
result over five principle-holders: not one attributes a created entity's
property to the definition it came from (`records/findings.md:270`). The tree
agrees. Re-run 2026-10-03, `bash tools/test/opt-census.sh` reads
`tfns=1562 ok=1531 err=31` and R3 reads `ok`: the 31 refused `TFn`s are mains,
and each one's missing callee is its own `$0` outlined block, so a block and its
origin carry different outcomes. R1 and R2 of that gate read `bad` on drifted
pins, `defs=1532` against `1519`, which touches no count used here. Under A4 a record keyed by
an outlined label belongs to no domain member. Merged into the origin, it gives
the origin two fates. Dropped, it is the ungoverned departure the ruled row refuses
option (iii) as (`records/author-calls.md:87`, `PRINCIPLES.md:47-49`).

⚑ **Corrected 2026-10-03 by the check run: the census leg is withdrawn.** The
census reproduces (`tfns=1562 ok=1531 err=31`, R3 `ok`), but it measures the
checker and no fate. `prog/optimizer-census.prog` runs from outside the closure
and walks defs through `compile-fn` with neither `filter-erasable` nor
`prune-pass` (`prog/optimizer-census.prog:150-162`,
`tools/test/opt-census.sh:36-52`). The 31 are `ck-fn` refusals of
mains whose own `$0` signature the census environment lacks (`:73-85`), and the
shipping compile adopts `(fold t)` with no verdict, so each main and its block
are both emitted. No measured block carries a fate apart from its origin. A4
falls on three other grounds. FD-22 item 10: GCC's function splitting, `outline`'s
near twin, makes the split part a clone node of its own with `clone_of` as its
origin pointer. FD-23's no-fold result. And the code: both skip channels key by
`(tfn-nm f)` over a flat accumulator that holds the outlined `TFn`s
(`compile-back.chiral:188`, `:208`, `:252-253`, `:267`), so a record keyed by
`<name>$<n>` is constructible. Under A4 it has no domain member, or it gives the
origin a second fate. Its count on `prog/compiler.prog` is unmeasured.

**A5 falls to the splitting law.** Provenance and outcome are two types: one
answers where a definition came from, the other what the compile did with it.
A5 holds both in one sum, which is the missing split
`docs/definitions/splitting-law.md` names. The type admits `ft-created` nested
in `ft-created`, which no pass produces, and every reader of an outcome
(`fold-labels`, `blame-chain`) finds it at two depths. That is the regularity
failure `docs/definitions/design-principles.md:22-27` ranks worst.

⚑ **Corrected 2026-10-03 by the check run: the splitting law is an analogy
here.** The law cuts modules, and a split is real when the halves differ in
effect, cost or tier weight (`docs/definitions/splitting-law.md:19-26`).
Provenance and outcome are plain data in one module and differ in none of the
three, so the law's predicate fails. A5 falls on the other two grounds the
paragraph gives, and on FD-21: in all six surveyed systems a created definition enters with its own
identity plus a typed field naming its origin (`records/findings.md:239`). A5
puts the origin around the outcome, so a reader finds a pre-pass outcome at one
depth and a created one at two, and the type admits a nesting no pass writes.

**M4 falls to R2.** FD-22 item 10 records the caveat: GCC's tag is a string and
MLIR's metadata an open attribute, and R2 forbids a `Str` standing for a
relation.

**M3 falls to the sources and to P1.** Every surveyed system that records an
origin also records the mechanism, as GCC's clone reason, MLIR's fusion metadata
or DWARF's construct (FD-22 item 10). The one abstainer, LLVM's machine outliner,
records no origin at all. Both creators write `<x>$<n>`, so with no tag the
creating pass is named nowhere, and `PRINCIPLES.md` §1 gates only what is named.

**M2 falls to the splitting law's floor.** Both creators produce one origin
name each. FD-22 item 10: arity does not separate them, only the mechanism does.
Two arms of the same shape are a spurious split, so the mechanism is a value
carried by one arm. M1 and M2 hold the same values, and the law picks M1.

⚑ **Corrected 2026-10-03 by the check run: M2 falls to regularity and the
sources.** The law's floor is about modules, as in A5's ⚑, so it picks nothing
between two spellings of one sum. M1 and M2 hold the same values. They differ in
which readers a new creator breaks. Under M2 a reader that needs only the origin
name, `conserve` among them, cases one arm per creator, and each new creator
breaks it. Under M1 it cases two arms, and a new creator breaks only the readers
that case the tag. Under M2 two arms that every such reader treats alike look
different, which is the regularity failure `design-principles.md:22-27` names.
FD-22 item 10 agrees: GCC and MLIR each give their single-origin creators one
construct, and DWARF's three constructs differ in owner and attribute, which
this tree's two creators do not.

**B3 falls to the ruling and a measurement.** The ruling states `ft-specialized`
as the exit of a departure, and `alloc-growing` does not depart: `prune-live`
(`specialize-singleton.chiral:227`) keeps it wherever `sp-refd-gs` finds a
reference. B3 also discards its skip, which R1 and R2 require stated.

**B2 falls to R1's first sentence once A6 stands.** R1: every def maps to
exactly one fate (`enforcement-arc.md:1065`). Its ⚑ made that contingent on the
domain: two arms under the pre-pass domain, which held no created name, and one
under the post-pass domain (`:1102-1108`). Under the ruled domain and A6, each
created name states its origin on its own record, so a second arm on
`alloc-growing` restates a relation already written, and that is two fates for
one definition.

**What does not separate them.** The author's 2026-10-03 rule, *"We need nothing
checking itself"* (`records/author-calls.md:541`), was given against a checker
recovering what the producer did not write. No option here has `conserve` or a
reader derive an origin. Under every option the creating pass writes it and the
SPEC's C4 already seats the domain with the producers. The rule is applied
nowhere in this note.

⚑ **An unlisted option, added 2026-10-03 by the check run, and the rule above
removes it.** A7: the origin's record lists the names it created, and a created
name's record carries no origin. It states the relation once, so §5 of the
principles does not separate it. Two things do. The direction is unanimous in
the sources: GCC's `clone_of` sits on the clone, DWARF's
`DW_AT_abstract_origin` on the concrete entry, MLIR's name location on the child
(FD-21, FD-22 item 10). And under A7 a record does not say whether its
definition was created, so `conserve` recovers that by inverting every creator's
list. That is a checker recovering what the producer did not write, which
`:541` refuses. So the rule is applied once, to A7, and the sentence above
holds for the options §1 lists.

## 3. The survivor against the principles

| principle | A6 with M1, and B1 |
|---|---|
| §1 express everything | every name in the artifact is a domain member with one outcome and one provenance, and each creating pass is named in a closed tag |
| §2 the type is the cost | the record is plain data in the compiler's interior. Nothing opts out of a type |
| §3 govern the ports | the fate record crosses no port, so its honest limit stays out of reach |
| §4 safe path cheap | a new creating pass must construct an origin value to enter the domain, and `conserve` refuses an unfated name. A new mechanism is a new tag constructor, and every `case` over the tag is then non-exhaustive at compile time |
| §5 split the truth | the origin relation is stated once, by the pass that creates. `conserve` stays detection, as R7 already names it |

The ruling's closure clause holds: a new specialization is still an instance in
`ft-specialized`'s list, and `Fate` is edited by no pass added later.

## 4. Sources

[[records/findings]] FD-21, FD-22 item 10 and FD-23. DWARF 5 is a published
standard and its pins are read whole: DWARF5:6068-6070 for the origin field on a
concrete entry, DWARF5:6146-6154 for an entry with no origin holding its own
attributes. MLIR is read through its pinned documentation, MLIRLOC:171-172 and
`:210`. GCC is GPL and sits in tier O of
[[decisions/decision-inspiration-policy]], so this note takes its behaviour from
FD-22's statement, one origin pointer per clone with the reason beside it, and
quotes none of its source.

## 5. What it leaves open

- **The settled texts that spell `ft-created` as a fifth `Fate` arm.**
  `docs/arcs/enforcement-arc.md:1154`, [[decisions/decision-def-partition]] §1's
  ⚑, and the SPEC's §1 and Step 9. Each was written by a session reporting option
  (ii)'s description. The ruled row's words state the domain and the exit and name
  no arm. If the author reads the 2026-09-10 pick of (ii) as ruling an outcome arm,
  this note falls to that reading. After the check, those texts are a `revisit`
  run's subject, and this run edits none of them.

  ⚑ **The author's words for the pick, found 2026-10-03 by the check run, and
  they rule no arm.** The author never wrote "(ii)". The label is the session's,
  in the header it wrote at `0ffa1ae` (`docs/examples/E184-def-fate-sum.md:696`).
  The author's words, from that session's transcript (the `Claude-Session` line
  of `0ffa1ae`), are two. On 2026-09-10 at 20:38Z, answering whether a deleted
  definition keeps a fate: *"should it not be the case that they dont, there is
  a specific recheck means, and that is inherently done in a modular and
  reproducible way where specialized-into is the only way and over time more
  specializations are built"*, quoted at `E184-def-fate-sum.md:697-699`. At
  20:57Z, answering *"Want me to record this as the ruling on decision 1"*: *"I
  think so. It's very relevant to process spawn approach for auth too right?"*
  The proposal that answer accepted names no `ft-created`. It calls the
  author's position *"a third option rather than a choice between the two"*, and
  says *"`x64$0` carries its own identity with a typed origin field, and `x64`
  carries `specialized-into [x64$0, ...]`"*. That is A6's shape. The fifth arm
  is a session's text throughout: option (ii)'s description at `ee03447`, the
  pre-run that wrote the three options, then R1 at `6cce4be`, the `revisit` run
  EN-30. So the ruling fixes the domain and the exit, the note
  stands on it, and the three texts above owe the `revisit`.
- **The spelling of the two sums.** Constructor and field names are the SPEC
  stage's.
- **Whether `conserve` checks a departed origin's `into` against the created
  names whose origin it is.** `into` also names pre-pass targets `lift-add`
  maps to (`specialize-singleton.chiral:194`), so the two sets differ. The SPEC
  stage's.
- **Decision C, linearity as the conservation mechanism.** Unchanged and open.
