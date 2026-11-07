---
row: checker-core/CK34
arc: checker-core
title: an uninhabitable refinement is refused where it is written
kind: law
origin: connect
req: 3, 1
status: audited
updated: 2026-11-07
---

# checker-core/CK34: an uninhabitable refinement is refused where it is written

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** a refinement type whose constant atoms `is-empty` decides empty
  is refused at the one site that forms a written refinement, under a judgment
  arm of its own. `tools/test/samples/punch/reject_uninhabitable_refinement.prog`
  is refused under an assertion, and an inhabited refinement one hole away is
  admitted beside it. An empty constraint that narrowing derives inside a
  guarded branch keeps entailing everything.
- **Boundary:** PRB-133 (`records/lenses/problems.md:1862-1874`). PRB-17's wrap
  at the I64 extremes (`:228-240`) stays `checker-core/CK10`'s (`E9`), and so
  does `reject_refine_lt_int_min.prog`, which the rule probes file under PRB-17
  (`prog/gate-test-floor.chiral:220-223`). The extern's trusted result is the
  neighbour PRB-132 names (`records/lenses/problems.md`, PRB-132 *measured*).
- **Serves:** requirement 3 of [[arcs/checker-core-arc]], "A rule the tree
  records as refusing refuses every case it claims to refuse"
  (`docs/arcs/checker-core-arc.md:155-156`). The record is PRB-17's claim, "a
  refinement that cannot be inhabited is refused" (`records/lenses/problems.md:235`),
  which PRB-133 quotes as the claim this measurement falsifies. Requirement 1
  (`docs/arcs/checker-core-arc.md:142`) is served by the new arm's assertion.
- **Goal:** [[goals/self-hosting]], condition 4 (`docs/goals/self-hosting.md:52`),
  through requirements 1 and 3; and [[goals/enforcement]] through the
  out-of-range values class, whose row names this row beside `CK10`
  (`docs/definitions/bug-classes.md:84`).

## 2. What the tree holds

- **Bank:** [[banks/erasure]] shard C erases a refinement to its base at the
  type peel (`docs/banks/erasure.md:80`), so a refinement is a promise checked
  once, at compile time, with no runtime guard behind it. That is why the punch
  run's empty binder reaches `p` with `0` and prints `p got 0`
  (`records/lenses/problems.md:1870`). [[banks/verification]] and
  [[banks/capability]] hold nothing on refinements. No bank holds a refraction
  of the judgment itself, as the arc records (`docs/arcs/checker-core-arc.md`,
  §*What the tree already holds*).

Every `lib/` file cited below carried no working-tree edit at the session's
start (the session's `git status` lists none of `refine.chiral`,
`kernel.chiral`, `diag.chiral`, `loader.chiral`). Read 2026-11-07.

| what exists | where | rung | reached by |
|---|---|---|---|
| the `Constraint` carrier: inclusive floor and ceiling, a hole list, symbolic facts keyed by level | `lib/typing/refine.chiral:13-18` | IMPLEMENTED (`docs/definitions/status-ledger.md:218`, row `:224`) | every refinement |
| `is-empty`: an inverted interval, or a finite range whose every point is a hole, under a size guard. It reads the constant part only and answers `false` with either bound open | `lib/typing/refine.chiral:62-72` | IMPLEMENTED | `entails` alone |
| `entails` asks `is-empty` of its left side first and answers `true` when it holds | `lib/typing/refine.chiral:93-102`, the test at `:97-98` | IMPLEMENTED | `subtype` (`lib/typing/kernel.chiral:914`), `refine-entails?` (`:1628-1629`) |
| the vacuous answer is settled design: "an uninhabited constraint vacuously entails everything; without that check `entails` wrongly rejects sound subtypings" | `docs/elements/specs/E09-refinement-SPEC.md:75` (decision 3), `docs/examples/E09-refinement.md:55-58`, the module header at `lib/typing/refine.chiral:3-5` | settled | `E9` |
| the builders `c-atom` and `c-sym-atom`; `s-gt` and `s-lt` step the literal by one with no overflow guard, which is PRB-17's wrap | `lib/typing/refine.chiral:113-124`, the steps at `:118` and `:120` | IMPLEMENTED | `fold-atoms` |
| **formation**: `infer`'s `t-refine` arm calls `check-refine`, which checks the base is `I64` and each operand is an `I64` constant or bare variable, and returns `(v-type 0)`. It never builds the `Constraint` | `lib/typing/kernel.chiral:956`; `check-refine` `:1599-1611`; `check-ratoms` `:1612-1624` | IMPLEMENTED | every type term that holds a refinement |
| every written type reaches that arm through `infer`: a `def` type (`lib/module/loader.chiral:395`), a `declare` (`:423`), an `extern` (`:642`), a data field (`:698`), a data parameter's kind (`:687`), a Pi domain (`lib/typing/kernel.chiral:1032-1039`) and codomain (`:1055`), an annotation (`:1113-1125`), a type constructor's argument (`check-tparams` `:1248`, through `check-body`'s default arm to `subsume`, `:1157`), and a manifest's `require` type (`lib/surface/parse.chiral:894`) | as cited | IMPLEMENTED | every load |
| **evaluation** folds the atoms into a `Constraint` from `c-top` | `t-refine` arm of `eval-term`, `lib/typing/kernel.chiral:728`; `fold-atoms` `:1547-1557` | IMPLEMENTED | every refinement value |
| a quoted type is evaluated again and never re-inferred: `ensure-escapes` quotes and evaluates (`:1449-1455`), `subsume` quotes for the diagnostic only (`:1160-1169`) | as cited | IMPLEMENTED | case branches, mismatches |
| **narrowing** builds its `v-refine` directly, outside `check-refine` | `narrow-side`, `lib/typing/kernel.chiral:1695-1703`, the constructor at `:1701-1702` | IMPLEMENTED (`E10`) | every comparison-guarded `case` |
| check against a refinement: an inferred refinement that entails it, or a literal that satisfies it, else `jg-refine-unproved` | `check-against`, `lib/typing/kernel.chiral:1632-1644` | IMPLEMENTED | `check`, `:1133` |
| the five refinement arms of `Judg` and their text; no arm for an empty refinement | `lib/typing/diag.chiral:105-107`, messages `:455-459` | IMPLEMENTED | `jg-refine-unproved` asserted at `tools/test/recording.sh:278` |
| the loader's own refinements, built in code: `lxb-len` is `[0, 2^59)`, and `lxb-grow`, `lxb-ix`, `lxb-upto` each carry one symbolic atom | `lib/module/loader.chiral:528-533` | IMPLEMENTED | the loader |
| the fixture, carried as a known-accept row that turns red the day it is refused, with the header's procedure: "give it a `; want:` line and move it to `reject`" | `prog/gate-test-floor.chiral:235`, header `:29-32`; selectors `tools/test/test-floor.sh:41-44` | GATED as accepted | Phase 12 |

`records/checker-core.md` holds no entry for PRB-133: a grep for `PRB-133`,
`CK34` and `E-F9` over it returns nothing.

### The probes

Run 2026-11-07 with `(ulimit -s unlimited; ORIG_DIR=<dir> bin/chirality check FILE)`
on the working tree's `bin/chirality-bin` (1,757,560 B, sha256 `17a6769dc042e467…`).
Every probe but the two fixtures imports `prelude/prelude` and `ports/stdio`,
defines `p : (=> (refine I64 (> 0)) I64)` and, where named, `p0 : (=> (refine I64 (>= 0)) I64)`,
and ends with a trivial `compile-main`. Sources and the census script are in
the session scratchpad and are untracked.

| source | constraint | result |
|---|---|---|
| `tools/test/samples/punch/reject_uninhabitable_refinement.prog` | `[0,0]` minus `0` | OK, exit 0 |
| `tools/test/samples/punch/reject_refine_lt_int_min.prog` | `(< INT_MIN)` wraps to ceiling `INT_MAX` | OK, exit 0 (PRB-17, `CK10`) |
| `q : (=> (refine I64 (> 5) (< 3)) I64)` passing `x` to `p` | `[6,2]`, inverted | OK, exit 0 |
| `q` over `(>= 1) (<= 3) (<> 1) (<> 2) (<> 3)` passing `x` to `p` | three points, three holes | OK, exit 0 |
| `q : (=> (w n I64) (refine I64 (>= 0) (<= 0) (<> 0) (< n)) I64)` passing `x` to `p` | the empty constant part beside a symbolic atom | OK, exit 0 |
| `(data B () (mk-b (f (refine I64 (> 5) (< 3)))))` | a field of empty type | OK, exit 0 |
| `(extern e (-> I64 (refine I64 (> 5) (< 3))))`, `(p (e n))` | an extern result of empty type | OK, exit 0 |
| `(def bad (refine I64 (> 5) (< 3)) 4)` | a `def` body against the empty type | `load: cannot prove refinement`, exit 1 |
| `(let ((w y (the (refine I64 (> 5) (< 3)) 4))) (p y))` | an annotation over a literal | `load: cannot prove refinement`, exit 1 |
| `x : (refine I64 (>= 0))`, `(case (<i x 0) ((true) (p x)) ((false) 1))` | narrowing gives `[0,-1]` in the true branch | OK, exit 0, by the vacuous answer |
| the same guard at `(<i x 1)` | narrowing gives `[0,0]` | `load: cannot prove refinement`, exit 1 |
| `q : (=> (w n I64) (refine I64 (> n) (< n)) I64)` passing `x` to `p` | symbolic only, which `is-empty` does not read | `load: cannot prove refinement`, exit 1 |
| `(extern e (-> (w n I64) (refine I64 (> n) (< 3))))`, `(p (e 5))` | the result collapses to `[6,2]` on instantiation | OK, exit 0 |
| the same at `(p (e 0))` and `(p (e -5))` | `[1,2]`; `[-4,2]` | OK; `load: cannot prove refinement` |
| control: `q` over `(>= 1) (<= 1)` passing `x` to `p` | `[1,1]` | OK, exit 0 |
| control: `q` over `(>= 0) (<= 1) (<> 0)` passing `x` to `p0` | `[0,1]` minus `0`, which is `{1}` | OK, exit 0 |
| the same `q` passing `x` to `p` | `{1}` against `(> 0)` | `load: cannot prove refinement`, exit 1 |

So a written empty refinement is accepted at every place a type is written,
and a value of it reaches any consumer because `entails` answers `true` first.
Where a body has to produce a value of the empty type from a literal, the
existing `satisfies` path refuses it. The guarded `case` shows the vacuous
answer doing its settled work on a constraint nothing wrote.

The last probe is a defect of its own and outside this row. `entails` compares
the floors with `lo-ok` (`lib/typing/refine.chiral:35-37`) before it reads the
holes, so a floor that a hole raises is never raised, and `{1}` written as
`[0,1]` minus `0` does not entail `(> 0)`. `lib/typing/refine.chiral:3` calls
the constant part "complete", and so does `docs/definitions/status-ledger.md:224`.
§6 carries it; it is PRB-140, owner `checker-core/CK10`.

### The census

A reader over every `.chiral`, `.prog`, `.port` and `.manifest` file, taking each
`(refine …)` form outside a comment or string, folding its constant atoms with
I64 wrap as `c-atom` does, and applying `is-empty`'s two conditions. Run
2026-11-07 on the working tree.

| scope | refinement forms with atoms | files | with a symbolic atom | decided empty |
|---|---|---|---|---|
| `lib/`, `prog/` | 33 | 9 | 13 | **0** |
| `tools/test/samples/` | 65 | 38 | 10 | **1**, the fixture at `punch/reject_uninhabitable_refinement.prog:4` |

The loader's built refinements (`lib/module/loader.chiral:528-533`) are not
forms and are read off the source: none is empty. So refusing an empty written
refinement changes no program in the compiler's closure and no gated sample.

### Prior art

Liquid Haskell met the hazard as a defect: an inferred `False` reaching the
context "makes all the checks pass" (`LHI2410:85`), pinned under FD-152 row 21
(`records/findings.md:5073`), which is PRB-133's mechanism under another
checker. The same issue reports that writing `False` explicitly on a constant
whose body is `5` "causes a compilation error" (`LHI2410:85`), the analogue of
the `def bad` probe above, where a body is checked against the empty type. Ada
accepts a null range as a slice bound and skips the bounds check for it
(`ADARMSLICE:79-81`, pinned under FD-40), an empty range kept legal at the value
level. Three sources are pinned at FD-164 (`records/findings.md:5338`, 2026-11-07):
Liquid Haskell accepts a `{v | false}` parameter as the type of unreachable code,
Ada accepts a null range in a scalar subtype (RM 3.5, GNAT warning the site), and
F* accepts a refinement by `False`; none refuses at the site, so Shape A has no
counterpart and its warrant is the tree's own claim.
The queries run were a grep over `.planning/sources/*.txt` for `null range`,
`| false}` and `{v:.*false`, which matched `ADARMSLICE`, `LHI2410` and one
unrelated transcript.

## 3. The delta

`is-empty` exists, decides the fixture's constraint empty, and is read only
where its `true` makes the empty constraint entail everything. The formation
site, `check-refine`, judges the base and the operands of a written refinement
and never builds its `Constraint`, so emptiness is decided nowhere a type is
written. Missing:

1. `check-refine` folding the atoms it has just judged and asking `is-empty`
   of the result, after `check-ratoms` succeeds;
2. a `Judg` arm naming the refusal, with its text in `dg-judg-msg`;
3. the fixture refused under an assertion that reads that text, an inhabited
   control admitted beside it, and a mutant that disables the test and reddens
   the refusal.

Narrowing, `entails` and `satisfies` stay as they are.

**Verdict:** a real delta, about ten compiler lines and a gate.

## 4. The shapes

### Shape A: refuse at formation
- **Form:** `check-refine`'s success arm (`lib/typing/kernel.chiral:1608`)
  keeps `check-ratoms`'s answer and, on `tc-ok`, asks
  `(is-empty (fold-atoms (env-of c) c-top atoms))`; `true` returns
  `(tc-err (r-judged (subj-none) (jg-refine-empty)))`.
- **Costs:** about six kernel lines, two `diag.chiral` lines. `fold-atoms` runs
  once more per written refinement, over a list of a few atoms.
- **Forbids:** an empty constant refinement written anywhere a type is
  written: `def`, `declare`, `extern`, data field and parameter, Pi domain and
  codomain, type argument, annotation and manifest `require`, since all of them reach `infer`'s `t-refine` arm (§2). Wanted. It also forbids an
  empty refinement as a written marker of unreachable code, the Liquid Haskell
  idiom; the census finds no such use. It leaves narrowing's empty constraints
  alone, since `narrow-side` builds its value outside `check-refine` (§2), and a
  quoted type is never re-inferred.

### Shape B: refuse in `entails`
- **Form:** an empty left side entails only an empty right side.
- **Costs:** two lines in `lib/typing/refine.chiral:97-98`.
- **Forbids:** the guarded `case` probe, which turns refused, and every sound
  subtyping that rests on a dead branch. That contradicts `E9`'s settled
  decision 3 (`docs/elements/specs/E09-refinement-SPEC.md:75`). The empty type
  itself stays writable and inert. Unwanted.

### Shape C: refuse at each binder
- **Form:** each site that gives a binder or a field a type asks `is-empty` of
  the evaluated type when it is a `v-refine`: the Pi binder, both let binders,
  the data field judgment, the extern spine.
- **Costs:** five or more sites, each a test bolted beside a rule written for
  something else.
- **Forbids:** what A forbids, at the sites that received the test. A type
  written somewhere new is open until it gets one. A's single site already
  covers every one of them.

**The tree settles the rule's shape.** B is excluded by `E9`'s decision 3, and C
reaches a subset of A's coverage through more sites. The roster row's *Wanted*
names A's site, "refused where it is written" (`docs/arcs/checker-core-arc.md:234`).

## 5. The call

- **Chosen:** Shape A. One formation site serves every place a type is
  written, and it is the site where the judgment of a refinement's well-formedness
  already lives (`check-refine`, `lib/typing/kernel.chiral:1599-1611`).

**The rule, as the build states it.** A written refinement `(refine I64 a…)`
whose base and operands `check-refine` accepts is refused when the
`Constraint` its atoms fold to from `c-top` is empty by `is-empty`. The refusal
is `jg-refine-empty`, rendered `refinement holds no value`. Emptiness reached
by narrowing, by instantiation or through symbolic atoms is outside the rule.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Where the refusal sits | RESOLVED: formation, Shape A | §4; `docs/elements/specs/E09-refinement-SPEC.md:75` excludes B |
| 2 | Refuse at all, or keep an empty refinement writable as a dead-code marker | RESOLVED: refuse | the tree's claim, `records/lenses/problems.md:235`, and the row's *Wanted* (`docs/arcs/checker-core-arc.md:234`); the census finds zero empty written refinements in `lib/` and `prog/`, so no consumer of the marker exists |
| 3 | A dedicated arm, or `jg-refine-unproved` | RESOLVED: dedicated | each malformation of a written refinement already has its own arm (`lib/typing/diag.chiral:105-107`), and `Judg` is the sum for checks whose only evidence is the refused form (`:94-98`), which a written empty refinement is; requirement 1 counts arms (`docs/arcs/checker-core-arc.md:142-146`), and "cannot prove refinement" names a failed proof of a value where this is a malformed type |
| 4 | The wrap at the I64 extremes, `reject_refine_lt_int_min.prog` | DEFERRED to `checker-core/CK10` (`E9`) | PRB-17's owner. If `CK10` repairs the wrap by folding an out-of-range bound to an empty constraint, this rule refuses both PRB-17 forms with no further site |
| 5 | Emptiness reached when a symbolic bound collapses at instantiation, which only an extern can mint (the `(p (e 5))` probe) | RESOLVED: outside this row | a `def` returning the collapsed type must prove it for every `n`, so only an argument of empty type or a trusted extern result produces one. The extern's refined result is E-F8, which `docs/elements/specs/E262-one-table-every-compiler-known-SPEC.md:322-326` records as no element's and the neighbour PRB-132 names. Carried as unrostered below |
| 6 | Symbolic emptiness, `(> n) (< n)` | RESOLVED: outside this row | `is-empty` reads constants only (`lib/typing/refine.chiral:62-72`), so a symbolic contradiction is never decided empty and never entails anything (probe); arithmetic between variables is `E41`'s (`lib/typing/refine.chiral:7`) |
| 7 | Where the gate sits | DEFERRED to this element's SPEC | Phase 12 carries the fixture and its header says a refused punch row takes a `; want:` line and moves to `reject` (`prog/gate-test-floor.chiral:29-32`), while the reject group selects `*_reject_*` and the punch group selects `punch/reject_*` (`tools/test/test-floor.sh:43-44`), so the move needs a rename or a judge change. The run group selects `e168_*` and `e170_*` only (`:41`), and nothing judges a punch `control_*` twin, so the admit control has no settled home. `checker-core/CK27`'s design places refinement refusals in a new `tools/test/refine-op.sh` (`docs/arcs/parts/checker-core-CK27.md:243`, §5, sized in §6 at `:289`), unbuilt |

No question needs the author.

## 6. The mint packet

- **Elements:** one. The test, the arm and its text constrain each other: the
  arm exists to name what the test refuses, and the gate reads the text.
- **Not `direct`.** The rule's shape is settled (§4), and the gate is not
  (question 7), so the element goes to `design-to-spec` after the mint.
- **Band:** `UNASSIGNED`. The checker-core arc reserves no block
  (`docs/arcs/checker-core-arc.md`, *reserved element block*).
- **Catalog row:**
  `| E<NN> | **An uninhabitable refinement is refused where it is written**: check-refine folds the atoms of a written refinement and refuses it as jg-refine-empty when is-empty decides the constraint empty, at every place a type is written, through infer's t-refine arm; narrowing's empty constraints keep entailing everything | law | Liquid Haskell refuses an explicit `False` against a constant's body (LHI2410, FD-152 row 21) | internal | entails answers true from an empty left side by E9's decision 3, so a binder of an empty type proved every refinement and a body ran on a value its type excluded (PRB-133) | SH |`
- **Ledger row:**
  `| E<NN> | kernel | design | An uninhabitable refinement is refused where it is written: check-refine folds the atoms it has judged from c-top and refuses an is-empty constraint as jg-refine-empty, rendered `refinement holds no value`; narrowing, entails and satisfies unchanged. Check: rows R1 the punch fixture, R2 the inverted interval, R3 the data field, R4 the extern result, each refused; A1 the `{1}` control into `p0` and A2 the guarded case that narrows to empty, each admitted; one mutant, the emptiness test answering false, R1 to R4 accepted; the fixture's gtf-ka row at prog/gate-test-floor.chiral:235 removed; gate home settled in the SPEC; BUILD RULE `C1 == C2` | `checker-core/CK34` | SH |`
- **Size:** 2 compiler files, about 8 lines: `check-refine` about 6
  (`lib/typing/kernel.chiral:1599-1611`), the `Judg` arm and its message 2
  (`lib/typing/diag.chiral:105-107`, `:455-459`). The fixture gains a `; want:`
  line, its known-accept row at `prog/gate-test-floor.chiral:235` leaves, and the
  gate adds rows R1 the fixture, R2 the inverted interval `(> 5) (< 3)`, R3 the
  data field, R4 the extern result, A1 the control `(>= 0) (<= 1) (<> 0)` into
  `p0`, A2 the guarded `case` that narrows to empty, and one mutant (the
  emptiness test answering `false`, R1 to R4 accepted), about 40 to 60 lines
  wherever question 7 lands. Basis: the sites in §2 and the gate sizes of
  `CK27` §6. The BUILD RULE is owed: both compiler files are inside the closure.
- **Related:** [[arcs/checker-core-arc]], `checker-core/CK10` (`E9`),
  `checker-core/CK11` (`E10`), `checker-core/CK27`, `checker-core/CK33`,
  `records/lenses/problems.md` PRB-17, PRB-132, PRB-133, [[records/findings]]
  FD-152, FD-40.

### Needed and unrostered

| what | why this row needs it | where it would go |
|---|---|---|
| the hole at a floor or ceiling: `[0,1]` minus `0` does not entail `(> 0)` | §2's last probe; `lib/typing/refine.chiral:35-37` reads floors before holes, against "complete" at `:3` and `docs/definitions/status-ledger.md:224` | filed 2026-11-07 as PRB-140 in `records/lenses/problems.md`, owner `checker-core/CK10` |
| the extern's refined result, including the empty one an instantiation collapses to | question 5; the `(p (e 5))` probe | E-F8, which `docs/elements/specs/E262-one-table-every-compiler-known-SPEC.md:322-326` records as no element's |
| pinned sources for Liquid Haskell, Ada and F* on the uninhabitable refinement | §2 | FD-164, 2026-11-07 |
| PRB-133's evidence path, if the build renames the fixture under question 7 | `records/lenses/problems.md:1870-1871` cite the current path | the PRB row's close, in the build |

## 7. Design audit, 2026-11-07

`pipeline-audit` at DESIGN level, at `cfdfcce3`. **Verdict: PASS.** No blocking
FLAG. The mint is the session's: this run does not write the arc, the catalog
or the ledger, so `python3 tools/pack/pack.py checker-core/CK34 --mint` is
owed, and it allocates the next number free tree-wide, since the arc holds no
band. Every `lib/` citation in §2 was re-opened in the working tree.

**What holds.** Every §2 citation says what §2 says, apart from the FIXes below:
the `Constraint` carrier, `lo-ok`, `is-empty`, `entails` and its test at
`:97-98`, the builders and the steps at `:118` and `:120`, the module header,
`infer`'s arm at `:956`, `check-refine` `:1599-1611` with its success arm at
`:1608`, `eval-term`'s arm at `:728`, `fold-atoms`, `subtype` at `:914`,
`ensure-escapes`, `subsume`, `narrow-side` and its constructor at `:1701-1702`,
`refine-entails?`, `check-against`, the `Judg` arms and messages, the loader's
four `infer` sites and its built refinements, E9's decision 3 and the example's
item 4, PRB-17 at `:228-240` with its claim at `:235`, PRB-133 at
`:1862-1874`, PRB-140 at the end of `records/lenses/problems.md`, the
`gtf-ka` row at `prog/gate-test-floor.chiral:235` and the header at `:29-32`,
the selectors at `tools/test/test-floor.sh:41-44`, FD-152 row 21 at
`records/findings.md:5073`, and the pinned quotes `LHI2410:85` and
`ADARMSLICE:79-81` under FD-40. `records/checker-core.md` holds no `PRB-133`,
`CK34` or `E-F9`.

**The one-site claim.** Every `t-refine` in `lib/` and `prog/` was listed. A
written type reaches `check-refine` only through `infer`'s arm at `:956`;
`check-body` sends a `t-refine` to `subsume` and so to `infer` (`:1157`). The
other `t-refine` sites are evaluation (`:728`), quotation (`:875`), whose output
reaches `ensure-escapes` and `subsume`'s diagnostic only (`normalize` has no
caller), the binder walkers (`:1397`, `:1432`), the loader's built
refinements, and lowering after the check. §2 named six of the places a type
is written; there are ten, and all ten pass through `infer`, so Shape A covers
the four §2 omitted with no further site.

**Probes re-run** on `bin/chirality-bin`, 1,757,560 B, sha256 prefix
`17a6769dc042e467`, by `(ulimit -s unlimited; ORIG_DIR=<dir> bin/chirality check FILE)`,
from sources written afresh in the session scratchpad. Both fixtures print OK.
Every row of §2's probe table gives the result §2 records: OK for the inverted
interval, the three holes, the empty constant part beside a symbolic atom, the
data field, the extern result, the guard at `(<i x 0)`, the extern at `(e 5)`
and `(e 0)`, and both controls; `load: cannot prove refinement` for `def bad`,
the annotation, the guard at `(<i x 1)`, the symbolic-only form, the extern at
`(e -5)`, and `{1}` into `p`.

**Census, re-taken** by an independent reader with the same rules: `lib/` and
`prog/` hold 34 refinement forms with atoms over 10 files, 14 with a symbolic
atom, none empty; `tools/test/samples/` holds 65 over 38, 11 symbolic, one
empty, the fixture at `punch/reject_uninhabitable_refinement.prog:4`. The
counts differ from §2's by one form and one file, which this run did not trace;
the conclusion, no empty written refinement in the compiler's closure or the
gated samples, holds.

Check 2: no site where a type is written calls `is-empty`; its one reader is
`entails`. Check 3: the three shapes are distinct, B is excluded by `E9`'s
decision 3, and C's sites are a subset of the places A reaches. Check 4:
question 7 defers to this element's own SPEC, the next stage of the element
this packet mints. Check 6 does not apply: the row is a checking rule and
designs no primitive in a position [[banks/attack-position]] lists.

**FIXes made here.**
- `check-ratoms` spans `:1612-1624`; `:1625-1626` are a blank and the next
  comment.
- `infer-ann` opens at `:1113` and its `infer` call is `:1115`; the annotation
  span is `:1113-1125`.
- §2's list of places a type is written lacked a data parameter's kind
  (`lib/module/loader.chiral:687`), a Pi codomain (`kernel.chiral:1055`), a type
  constructor's argument (`:1248`) and a manifest `require` type
  (`lib/surface/parse.chiral:894`). §2, Shape A's *Forbids*, the call and the
  catalog row now say every place a type is written.
- Question 3 rested on requirement 1, which counts arms and does not choose
  between a new arm and a reused one. It now cites the four sibling arms
  (`diag.chiral:105-107`) and the sum's own scope (`:94-98`).
- Question 7: `CK27` places `tools/test/refine-op.sh` in its §5 at `:243`,
  sized in §6 at `:289`.
- The ledger row read `| E<NN> | CK | lib/typing/kernel.chiral | design | checker-core |`,
  which puts a path in the State column. It now follows the ledger's
  `E# | Module | State | Title | Cites | Track` columns, as `E269`'s row does.
- The catalog row's Track read `checker-core`, where the column holds `SH` or
  `OT` (`docs/elements/catalog.md`, the Track column); it reads `SH`. Its
  reference read `none` beside §2's prior art; it names LHI2410 under FD-152.

**Residue for the session, none blocking.**
- **R1.** The three sources §2 names were unpinned at audit time; FD-164 pins them (2026-11-07).
- **R2.** The census difference of one form and one file is untraced.
