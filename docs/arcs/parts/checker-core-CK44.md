---
row: checker-core/CK44
arc: checker-core
title: a comparison stops at its first failure: `conv-struct`'s Pi arm and `subtype` sequence with `case` where they now use the prelude's strict `and`, so a failed domain never evaluates its codomain. `records/lenses/problems.md` PRB-158
kind: law
origin: new
req: 3, 6
status: audited
updated: 2026-11-08
---

# checker-core/CK44: a comparison stops at its first failure

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

Read at `HEAD` `25191147`. `lib/typing/kernel.chiral`, `lib/typing/refine.chiral`,
`lib/typing/effect-row.chiral` and `lib/prelude/prelude.chiral` last changed at `5fb30345`,
so every line below holds at `HEAD`. Code was read with `git show HEAD:`; the working tree
carries other lanes' edits. Probes in §7.

## 1. The obligation

- **The row:** every step of a structural comparison in the kernel that can evaluate a type,
  open a closure or reach a case arm runs only when the steps before it agreed. A comparison
  that has failed returns `false` without evaluating anything further.
- **Serves:** requirement 3 of [[arcs/checker-core-arc]], "A rule the tree records as refusing
  refuses every case it claims to refuse": a domain mismatch is a refusal, and while PRB-16
  stands, probe r1 (§7) runs the checker out of memory where the rule claims a refusal. This
  row closes the comparison's route only: r1 refuses once `checker-core/CK49` closes the
  refusal's quote as well (§3, *What the delta cannot reach*). Requirement 6, "Every rule this arc's elements ship has a root that exercises it and a phase
  that dispatches that root", through the gate in §6.
- **Goal:** [[goals/self-hosting]], condition 5 (the arc's own), and [[goals/enforcement]]
  through the arc's second line.

## 2. What the tree holds

- **Bank:** none holds the comparison's evaluation order. [[banks/INDEX]] lists no bank for
  the judgment itself (the arc says so, `docs/arcs/checker-core-arc.md:68`, "No bank holds a
  refraction of the judgment itself"), and the three the arc names, [[banks/capability]],
  [[banks/erasure]] and [[banks/verification]], do not touch conversion. This row adds no
  concept a bank would hold: it is an evaluation-order property of five functions, so no bank
  is built.

**The strict connectives.** `and` and `or` are prelude functions,
`lib/prelude/prelude.chiral:169-173`, `(lam (x y) (case x (true y) (false false)))`.
Application is call by value, so both arguments are evaluated before the body runs; in a nest
`(and A (and B (and C D)))` all four are evaluated whatever `A` returns. Nothing special-cases
them: `git grep '"and"\|"or"'` over `lib` and `prog` finds no elaborator or lowering arm (one
diagnostic string, `lib/typing/diag.chiral:594`). The prelude states the idiom two lines down:
`:175`, "strict in both branches: use case, not if, for effects or linear values".

**The site census.** Every `(and ` and `(or ` in code (comments excluded) in the two files the
row names, and in the one module the comparison calls through, classed by what the right side
can do once the left has failed.

| # | site | function | the right side | class |
|---|---|---|---|---|
| 1 | `kernel.chiral:779` | `conv-struct`, Pi arm | `row-veq` over both seat rows (two `clos-apply`), then sites 2, 3 | **must** |
| 2 | `:780` | same | `conv` of the domains, then site 3 | **must** |
| 3 | `:783` | same | `conv` of the codomains, each a `clos-apply` (`:784-786`) | **must**, the row's named site |
| 4 | `:794` outer | `conv-struct`, `v-con` | `str-eq` of constructors, then `conv-spine` | **must** |
| 5 | `:794` inner | same | `conv-spine` of the arguments | **must** |
| 6 | `:797` | `conv-struct`, `v-tcon` | `conv-spine` of the type arguments | **must** |
| 7 | `:816` | `conv-neut` | `conv-spine` of the spines | **must**; `E278` rewrites this line and keeps the `and` |
| 8 | `:830` outer | `vent-eq` | `str-eq` of labels, then `conv-spine` | **must** |
| 9 | `:830` inner | same | `conv-spine` of the entry arguments | **must** |
| 10 | `:856` | `conv-spine` | `conv-spine` of the rest | **must** |
| 11 | `:918` | `subtype`, Pi arm | `row-vle`, then sites 12, 13 | **must** |
| 12 | `:919` | same | `subtype` of the domains, then site 13 | **must** |
| 13 | `:922` | same | `subtype` of the codomains, each a `clos-apply` (`:923-925`) | **must**, the row's named site |
| 14 | `:1004` | `regions-held` | the rest of the context, each binding through `ents-hold-st` | **must** |
| 15 | `:1013` | `ents-hold-st` | `st-arg-is`, an `eval-term` and a `conv` (`:1007`) | **must**; costs nothing today, since `st` is the one label (`effect-row.chiral:26`) and the left side is always true |
| 16 | `:800` | `conv-struct`, `v-refine` | `c-eq`, total and first-order (`:1580-1582`) | **order**: the costly `conv` of the bases is on the left |
| 17 | `:914` | `subtype`, `v-refine` | `entails`, total and first-order (`refine.chiral:93-102`) | **order**, as 16 |
| 18 | `:932` | `subtype-into` | `c-is-top`, total and first-order (`:1583-1585`) | **order**, as 16 |
| 19 | `effect-row.chiral:60` outer | `row-le` | `set-sub` over entries (`vent-eq`), then site 20 | **must** |
| 20 | `effect-row.chiral:60` inner | same | `set-sub` over row variables, by `conv` | **must** |
| 21 | `effect-row.chiral:73` | `row-eq` | the reverse `row-le` | **must** |
| - | `kernel.chiral:376`, `:646`, `:769`, `:1223`, `:1577`, `:1579`, `:1582` (3), `:1585` (3), `:1651` (2), `:1711` | string, integer, quantity and constraint tests | first-order, total, constant or linear in a list | none owed |
| - | `kernel.chiral:1389` (2), `:1391`, `:1392`, `:1393`, `:1396` (2), `:1397`, `:1398`, `:1402`, `:1405`, `:1407`, `:1410` | `ub-at` and its walkers, `E277`'s dependence test | a syntactic walk of a `Term`; no evaluation, total, bounded by the term's size | none owed; an early exit would save a walk |
| - | `refine.chiral:50` (2), `:80`, `:99-101` (3), `:132` (2) | interval, hole and symbolic-fact tests | over `I64`, `Maybe I64` and lists of facts | none owed |
| - | `effect-row.chiral:60` `or`, `:68` | the top bits | a `Bool` | none owed |

So the row names 6 sites (1 to 3, 11 to 13) and the census finds 18 that must sequence: 15 in
`kernel.chiral`, 3 in `effect-row.chiral`. Three more (16 to 18) carry the costly step on the
left, where sequencing pays only if the cheap step goes first. **`refine.chiral` holds none.**
Its eight are first-order over constraint data.

**Where a failed comparison goes.** A failure is absorbed only where a search tries the next
candidate: `set-has` (`effect-row.chiral:37-41`) under `set-sub`, so every non-matching entry or
row variable runs a full `vent-eq` or `conv` (sites 19 to 21 and 8, 9), and `ents-hold-st`
(site 15). Everywhere else in the kernel a `false` rises to one of two refusals (the loader's
two `conv` refusals, `lib/module/loader.chiral:619-620` and `:631-632`, quote nothing). `finish-tcon`
(`kernel.chiral:1256-1258`) compares `(v-type 0)` and refuses with no quote. **`subsume`
(`:1160-1169`) quotes both types into `r-mismatch`** (`lib/typing/diag.chiral:130`, two `Term`
fields), and `quote-val` (`:861-876`) applies every closure it meets, a Pi's codomain at
`:867` and its row at `:865`. `bin/chirality check` prints `dg-msg`, which says only `type
mismatch` (`docs/elements/specs/E278-stuck-case-own-neutral-unresolved-SPEC.md:72`), so on the
CLI path the quoted terms are built and discarded. `subsume` is the one `r-mismatch` site in
the tree (`git grep r-mismatch` over `lib` and `prog`: one constructor, `kernel.chiral:1167`).

**What the composing elements change.**

| element | its SPEC | touches a site above |
|---|---|---|
| `E7` (`checker-core/CK14`) | `docs/elements/specs/E07-strict-positivity-over-components-SPEC.md`, audited | no; it edits `data.chiral` and `loader.chiral`, and `E278`, `E279` wait on it (`:90`). Once built, no typed source writes PRB-16's closed divergent term |
| `E276` | `E276-lets-inferred-type-does-not-SPEC.md`, audited | no (`git grep` for each function name above: none) |
| `E277` | `E277-dependent-seat-pure-seat-SPEC.md`, audited | no; it calls `ub-at`, whose `or`s are first-order |
| `E278` | `E278-stuck-case-own-neutral-unresolved-SPEC.md`, audited | **site 7**: step 1's line 15 writes `(and (head-eq lvl h h2) (conv-spine lvl sp sp2))` (`:379`). Its new `head-eq` arm and `conv-arms` are already sequenced by `case` (`:339-375`), with the reason in its comment at `:336-337`, "each step a `case`, since `and` is a function and would evaluate the arms of cases whose scrutinees differ". No mutant in its gate reverts that sequencing (MC1 to MC4, `:628-631`) |
| `E279` | `E279-refined-seats-fact-never-dropped-SPEC.md`, audited | no; `fold-atoms`, `t-refine`, `infer-app2` |
| `E286` | `E286-refined-want-pushed-through-case-SPEC.md`, audited (⚑ *read `draft` until `e8912ad7`*) | no; `check-against`, `check-case`, `check-let` |
| `E275` | `E275-bitwise-transfer-functions-over-refinement-SPEC.md`, audited | no; it calls `entails` (`:247`) and edits none of the functions above |
| `E260` (`checker-core/CK20`) | `E260-closure-linear-SPEC.md`, audited, unbuilt | **sites 1 and 11**: step 2 adds `(qeq m m2)` beside `(qeq q q2)` in both Pi arms (`:268-270`), and its Phase 64 mutants M4 and M5 remove it by needle (`:480-481`); step 0 re-takes every `(v-pi ` and `(t-pi ` (`:189`), since the Pi gains its multiplicity `m` (`(v-pi q s d c m)`, `:286`) |

Each of `E275` to `E279` builds in series on `kernel.chiral`, re-taking its lines by exact
text at step 0 (`E277` SPEC `:142`; `E278` SPEC `:79`); `E286` builds after `E276` and `E278`
(`E286` SPEC `:121`). Two gates already pin site text by needle, and each `edit` refuses a
needle that does not occur exactly once (`tools/test/effect-row.sh:60-79`): Phase 58's MA is
the whole of `effect-row.chiral:60` (sites 19, 20; `effect-row.sh:137-138`) and its ME the
whole of `kernel.chiral:918` (site 11; `:143`). If `E260` lands first, Phase 64's M4 and M5
pin its `(qeq m m2)` steps the same way, and a `(qeq m m2)` written with `and` is one more
must site in each Pi arm.

**The ledger.** `docs/definitions/status-ledger.md` records the kernel's judgment (`infer`,
`check`, `conv`, `quote`, `subtype`) in the trusted QTT row and states nothing about the order
a comparison evaluates in. No rung moves for this row's subject.

**Prior art.** `records/findings.md` FD-14 (`:142-150`) is the nearest pinned row: a checker
written in an error monad stops at the first `Error` by construction (COMPCERTERR:56, CompCert's
`bind`). Queries over `records/findings.md` for `short-circuit`, `andalso`, `special form`,
`call by value` and `conversion` matched FD-14 and nothing on a conversion checker's order of
steps. How Rocq's, Lean 4's and Agda's conversion checkers order their steps, and how SML's
`andalso` and Scheme's `and` are specified as derived forms, is known and **unpinned**. The
call in §5 leans on none of it: the tree settles the form.

## 3. The delta

Built: nothing. Every site in §2's must class evaluates its right side after its left has
failed. Measured with `HEAD`'s binary (§7): with the codomain holding a closed divergent term,
a domain mismatch (r1), a quantity mismatch (r2) and a type-constructor name mismatch (r4) each
exhaust 600 MB in under 1.6 s, where the same source with a benign codomain refuses in 0.4 s
(r1c, r2c, r4c).

**The delta is the 18 sites and the 3 orderings.** Each site becomes a `case` on its left
side whose `false` arm returns `false`. Each ordering puts the first-order test first. Past
the row's text, this adds sites 4 to 10, 14, 15 in the kernel and 19 to 21 in `effect-row.chiral`.

**What the delta cannot reach, measured.** Probe r3 builds a Pi against a want of `I64`:
`conv-struct`'s Pi arm meets a non-Pi and answers `false` at `:787` before any codomain is
compared, and the checker still exhausts 600 MB, because `subsume`'s refusal quotes the got
type and `quote-val` applies its codomain. So on the refusal path the comparison's order does
not decide termination: r1, r2 and r4 would still not finish with every site sequenced. That
evaluation is the refusal's own, and §5 question 4 gives it a row.

**What this row adds once `E7` lands.** No typed source then builds a closed divergent term
through negative data. PRB-159's swapped variance is `E7`'s own (`records/lenses/problems.md`
PRB-159, owner `checker-core/CK14`). The route left is `checker-core/CK46`'s large type in the
small universe, where no closed divergent term has been shown (PRB-163). So after `E7`:

- **cost**, on two paths. On a search path, each non-matching candidate stops at its first
  differing step (sites 8, 9, 15, 19 to 21). On a refusal path, the comparison stops; the quote
  that follows evaluates every closure of both types anyway, so the saving there is the
  comparison work alone, paid once per refused check. Neither was measured: there is no
  instrument for evaluation steps, and this run builds nothing.
- **divergence** only through a route `E7` leaves open, today none shown. A divergent term
  that reaches a comparison then stops at the first failed step on a search path, and still
  runs on a refusal path through the quote.
- **one discipline over every comparison**, matching what `E278` writes for `head-eq`, with
  the gate witnessing it per site, where today nothing witnesses `E278`'s.

**Verdict:** a real delta.

## 4. The shapes

### Shape A: a nested `case` at each site

- **Form:** `(and X Y)` becomes `(case X (false false) (true Y))`; a nest becomes nested cases,
  the form `E278` step 1 writes for `head-eq` (`E278` SPEC `:339-375`). At sites 16 to 18 the
  first-order test is the scrutinee.
- **Costs:** 21 edits, 18 in `kernel.chiral` and 3 in `effect-row.chiral`. About 35 lines touched
  for about 20 added (the Pi arms each grow by about four lines). No new definition, no surface
  change, no change to any program's meaning outside these two modules.
- **Forbids:** a future comparison step written with `and` passing review unnoticed. It does
  not forbid it structurally: the gate's mutants witness the 21 sites, and a twenty-second
  written with `and` is caught only by review.

### Shape B: a short-circuiting `and` and `or` in the language

- **Form:** the elaborator reads `(and x y)` as `(case x (true y) (false false))` and `(or x y)`
  likewise, as Scheme's `and` and SML's `andalso` are derived forms.
- **Costs:** zero edits at the 18 sites, and a changed meaning at every other: under `lib`
  and `prog` at `HEAD`, 859 `(and ` on 720 lines and 369 `(or ` on 295 lines, in 145 files. The right
  side's usage moves into a case arm and joins with an arm that uses nothing, so a linear value
  consumed on the right is refused where today it checks; an effectful right side runs
  conditionally. `and` and `or` become reserved where today they are prelude names. Every
  compiled root's code changes, so the fixpoint moves. It is its own row, larger than this one,
  and the prelude's own comment (`:175`) sends effects and linear values to `case` instead.
- **Forbids:** the strict form anywhere, including where a caller wants both sides evaluated.

### Shape C: a lazy helper

- **Form:** a prelude `and-then (-> Bool (-> Unit Bool) Bool)`, called with a closure at each
  site.
- **Costs:** the same 21 site edits as A, plus a definition, plus a closure allocated per step
  on the checker's hottest path.
- **Forbids:** nothing A does not.

## 5. The call

- **Chosen:** Shape A. The tree settles the form: `E278`'s audited SPEC writes `head-eq` as
  nested cases for this exact reason, and the prelude states the idiom at
  `lib/prelude/prelude.chiral:175`. B changes the meaning of about a thousand sites to fix
  eighteen, and C is A with an allocation added. The row is **not `direct`**: the gate is new
  (a witness per site, §6) and the build order is serial, so it goes to `design-to-spec`.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | which sites | RESOLVED | §2's must class (18) and order class (3); a right side that evaluates a type, opens a closure, reaches a case arm or runs `conv`. `ub-at`'s walks and `refine.chiral`'s tests are first-order and total, and stay strict |
| 2 | `effect-row.chiral` is outside the row's two files | RESOLVED: in scope | `row-veq` and `row-vle` are steps of the two Pi arms the row names (`kernel.chiral:780`, `:919`) and pass `conv` as the equality (`:837`, `:846`); one claim, one gate |
| 3 | build order | RESOLVED | after `E278`, which rewrites site 7 (`E278` SPEC `:379`); last on `kernel.chiral` after `E275` to `E279`, `E286` and `E260`, re-taking each site by exact text, so no earlier SPEC's line targets move; `E260`'s `(qeq m m2)` steps are re-taken with the Pi arms, and Phase 58's MA and ME needles and, after `E260`, Phase 64's M4 and M5 move with the sites they pin (§2, after the table). `E7` needs nothing from this row and lands first in the queue (`E07` SPEC `:90`) |
| 4 | the refusal's quote, which evaluates every closure of both types after the comparison has failed (r3) | DEFERRED to `checker-core/CK49` (`docs/arcs/checker-core-arc.md:667`, opened at `f441d35c`) | its own mechanism and shapes: `r-mismatch` carries `Term`s (`diag.chiral:130`), `diag` is imported by the kernel (`kernel.chiral:21`) so it cannot carry a `Value`, and a deferred quote touches `E278`'s printing of `unresolved` and the Phase 14 and 18 goldens. After `E7` its reach is cost once per refused check. PRB-158's `measured:` line names it and its `owner:` line gives PRB-158 to this row, so PRB-158 splits |
| 5 | `E278`'s `head-eq` sequencing has no mutant | RESOLVED: this row's gate adds one row and one mutant once `E278` lands | two `n-kcase` neutrals with different scrutinees and a divergent arm; the mutant reverts `E278`'s scrutinee step to `and`; every gate carries mutants under the ruling at `records/author-calls.md:549` |
| 6 | a short-circuiting `and` in the language | not owed by this row | Shape B is a language change with its own blast radius; no consumer asks for it |

No NEEDS-AUTHOR.

## 6. The mint packet

- **Elements:** one. The 21 sites are one property of one comparison, gated by one witness
  with one row per site; splitting the kernel from `effect-row.chiral` would leave a Pi arm
  half sequenced.
- **Not `direct`:** the gate is new. `design-to-spec` follows the mint.
- **Band:** `UNASSIGNED`. The checker-core arc reserves no block
  (`docs/arcs/checker-core-arc.md`, *reserved element block*).
- **Catalog row:**
  `| E<NN> | **A comparison stops at its first failure**: every step of conv-struct, conv-neut, vent-eq, conv-spine, subtype, regions-held and ents-hold-st in lib/typing/kernel.chiral, and of row-le and row-eq in lib/typing/effect-row.chiral, that can evaluate a type, open a closure or reach a case arm runs as a case on the steps before it, 18 sites where the prelude's strict and evaluated both sides; at the two refinement arms and subtype-into the first-order constraint test goes first; refine.chiral's first-order tests and ub-at's syntactic walks stay strict | law | the order of steps in a conversion checker; research owed on Rocq's, Lean 4's and Agda's conversion order and on derived short-circuit forms (SML andalso, Scheme and) | PAPER | PRB-158: a Pi comparison evaluates its codomain after its domain failed, a cost on every failing comparison and, while PRB-16 stands, a route into its divergence (probes r1, r2, r4) | SH |`
- **Ledger row:**
  `| E<NN> | kernel | design | A comparison stops at its first failure: 15 sites in lib/typing/kernel.chiral (conv-struct :779, :780, :783, :794 twice, :797; conv-neut :816; vent-eq :830 twice; conv-spine :856; subtype :918, :919, :922; regions-held :1004; ents-hold-st :1013) and 3 in lib/typing/effect-row.chiral (row-le :60 twice, row-eq :73) sequenced by case; :800, :914, :932 test the constraint first. Check: a witness importing typing/kernel builds each comparison with the untyped omega term on the side that must not be reached, one row per site and one control per site; a mutant per site reverting it to and, the witness row killed by the bounded runner | checker-core/CK44 | SH |`
- **Size:** 2 source files beside the gate, and Phase 58's MA and ME needles re-taken in
  `tools/test/effect-row.sh` (`:137-138`, `:143`), which today pin sites 19, 20 and 11 by text. `lib/typing/kernel.chiral` about 30 lines touched,
  about 18 added; `lib/typing/effect-row.chiral` about 4 touched. Basis: §2's census, each
  `(and X Y)` one `case` line plus its arms, the two Pi arms about four lines each. The kernel
  is inside the closure, so the BUILD RULE runs. **The gate:** a native phase per
  `records/author-calls.md:546`, on `E276`'s Phase 73 template (`E278` SPEC `:77`): a witness
  importing `typing/kernel` and `typing/effect-row` that builds `Value`s directly, with
  `omega = (t-app h h)`, `h = (t-lam (t-app (t-var 0) (t-var 0)))`, closed under a Pi's codomain
  or a `v-lam` in a spine or in the environment `regions-held` reads, or an entry's argument
  term `st-arg-is` evaluates (sites 14, 15), on the side a sequenced step never reaches. Probe wq (§7) checks
  such a witness against `HEAD` at exit 0, never run. It needs no PRB-16 and keeps working once
  `E7` lands; it spells `v-pi` at the arity of the base it builds on (five fields after `E260`). 21 site rows, one more once `E278` lands (question 5), a control per site with the
  left side agreeing and a benign right side, a process per row so one divergence cannot hide
  another. About 22 witness-only mutants (`E278` SPEC §4's witness kind, no compiler build).
  About 200 to 260 lines, on `E278`'s gate (9 mutants, about 120 to 160 lines) scaled by rows.
- **The mutant that must redden:** **MS3**, site 3. `conv-struct`'s domain step
  `(case (conv lvl d d2) (false false) (true (conv (+ lvl 1) (clos-apply c (fresh lvl)) (clos-apply c2 (fresh lvl)))))`
  reverted to `(and (conv lvl d d2) (conv (+ lvl 1) …))`. Its row compares a Pi of domain
  `I64` and codomain `omega` against a Pi of domain `Str`: the built kernel returns `false`, and
  under MS3 the witness does not finish and the bounded runner kills it. **MS13**, `subtype`'s
  domain step at site 13, is its twin.
- **Roster cell,** for the arc's owner: the scaffolder moved `docs/arcs/checker-core-arc.md:662`
  from `open` to `designed`. Its text names the Pi arm and `subtype`; per §2 it should name the
  18 sites in two modules and the three orderings, and hand the refusal's quote to `checker-core/CK49`.
- **Related:** [[arcs/checker-core-arc]], `E278` (`checker-core/CK42`), `E7`
  (`checker-core/CK14`), `checker-core/CK46` (PRB-163), `checker-core/CK49`, `E260` (`checker-core/CK20`), `E275`, `E276`, `E277`, `E279`, `E286`,
  `records/lenses/problems.md` PRB-158, PRB-16, PRB-159, [[records/findings]] FD-14.

### Needed and unrostered

| what | why | where it would go |
|---|---|---|
| **the refusal quotes after the comparison failed** | r3 (§7): `subsume` (`kernel.chiral:1166-1169`) quotes both types on every refusal, `quote-val` applies every closure, and `check` discards the terms (it prints `dg-msg`). It decides termination on the refusal path while PRB-16 stands and costs a full normalization of both types per refused check after | rostered 2026-11-08 as `checker-core/CK49` (`docs/arcs/checker-core-arc.md:667`); PRB-158 split, its comparison half staying here |
| **PRB-158's measurement** | its `measured:` line names the Pi arm and `subtype`; §2 measures 18 sites in two modules, none in `refine.chiral`, and r3 shows the quote as a separate route | done 2026-11-08 by the ⚑ on PRB-158's `owner:` line (`records/lenses/problems.md:2211`) |
| pinned prior art | §2's conversion-order and derived-form statements are unpinned | one `research` run, an `FD` row |

## 7. Probes

`HEAD` `25191147`'s `bin/chirality-bin` (sha256 `17a6769dc042e467…`, 1,757,560 B, the same binary
`git show HEAD:bin/chirality-bin` gives), with `bin`, `lib` and `prog` from `git archive HEAD`
under `/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/ck44/tree/`.
Each probe is one `bin/chirality check` under `timeout 20` and a 600 MB resident-size watchdog
(`ck44/scripts/run.sh`, `ck44/scripts/wd.py`); sources in `ck44/p/`. Nothing compiled was run.

Every r probe opens with `N1` and `N2`, PRB-16's accepted mutual negative pair, and
`(data Tag ((k (-> I64 I64))) (tag (v I64)))`. `Ω` is `CK42`'s v3b term,
`((the (-> (w d N2) I64) (lam (d) …)) (mk2 (mk1 …)))`. It sits under an unapplied lambda at a
function-typed index, so loading never evaluates it (r0, r0b); placed as a plain index, the
loader evaluates it (q0, killed, since `check-tparams` evaluates each type argument,
`kernel.chiral:1250`).

| # | source, abridged | verdict | means |
|---|---|---|---|
| r0 | `(extern e (-> (w x I64) (Tag (lam (z) Ω))))` | OK, 0.4 s | the codomain is a closure, never applied at load |
| r0b | `(extern e (Tag (lam (z) Ω)))` | OK | a lambda value at an index is not entered |
| r1 | r0, then `(def h (-> (w x Str) (Tag (lam (z) 0))) e)` | **killed, 615 MB, 1.4 s** | the domain fails; the codomains are compared (site 13), and eta enters `Ω`; then the quote |
| r1c | r1 with `(lam (z) 1)` in `e` | `type mismatch`, 0.4 s | control |
| r2 | `e : (-> (0 x I64) (Tag (lam (z) Ω)))`, wanted at `(w x I64)` | **killed, 633 MB** | the quantity fails first (site 11); the codomain still evaluates |
| r2c | r2 with `(lam (z) 1)` | `type mismatch` | control |
| r3 | r0, then `(def h I64 e)` | **killed, 632 MB** | `conv-struct` answers `false` at `:787` with no codomain compared; `subsume`'s quote applies the codomain. The refusal's own route (§3) |
| r3c | r3 with `(lam (z) 1)` | `type mismatch` | control |
| r4 | `(data Tog …)` as `Tag`, `(extern e (Tag (lam (z) Ω)))`, `(def h (Tog (lam (z) 0)) e)` | **killed, 639 MB** | the names fail; `conv-spine` still runs (site 6) |
| r4c | r4 with `(lam (z) 1)` | `type mismatch` | control |
| wq | imports `typing/kernel`; builds `omega` from raw `Term`s, a Pi with codomain `(clos nil omega)`, a `v-lam` of it; `subtype`, `conv` over a Pi domain mismatch, a tcon name mismatch, a spine whose first argument differs, two neutrals with different heads | OK, 1.1 s, **never run** | the gate's witness checks: `Value`, `Clos`, `VSeat`, `Neut` and `Term` constructors are importable, and the comparison is callable on values no typed source writes |

r1, r2 and r4 each run two routes into `Ω`, the comparison's and the quote's. `HEAD` cannot
separate them, and this run builds no mutant compiler. r3 isolates the quote. The
comparison's route is read from the code (§2) and witnessed by the gate's MS rows.

## 8. Design audit, 2026-11-08

`pipeline-audit` at DESIGN level, at `HEAD` `f441d35c`. `bin`, `lib` and `prog` are unchanged
since `25191147`, the commit §2 read, and `bin/chirality-bin` from `git show HEAD:` is sha256
`17a6769d…`, 1,757,560 B. Every probe is one `bin/chirality check` over a `git archive` of
`bin`, `lib` and `prog` in
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/ck44a/`
(sources in its `p/`), under `timeout 20` and a 600 MB resident-size watchdog. Nothing was
compiled to run.

**Verdict: PASS**, with the FIXes below and no blocking FLAG. The flip is not run here: this
pass writes the design alone, and `--mint` writes the catalog, the ledger and the arc.

**§7's probes, re-run.** r0, r0b and wq `OK`; r1c, r2c, r3c and r4c `type mismatch` in under
0.25 s; r1, r2, r3 and r4 killed at 630 to 660 MB in 0.9 to 1.1 s. Each verdict is the one §7
records.

**The census, re-taken.** Every `(and ` and `(or ` outside a comment, counted per call: 46 in
`kernel.chiral`, 5 in `effect-row.chiral`, 8 in `refine.chiral`, and no bare `and` or `or`
passed as a value in any of the three. The 46 are §2's 18 sites, 15 first-order and 13 in
`ub-at`'s walks. `:378` was listed among the first-order ones and holds neither (FIX). Each
right side was read at its line: every must site's right side reaches `conv`, `subtype`,
`clos-apply` or `eval-term`; `c-eq`, `entails` and `c-is-top` read only `I64`, `Maybe I64` and
lists of `(SymOp, I64)` facts (`refine.chiral:13-18`), and are total; `is-linear` (`:335-340`,
under `:1223`) reads a value's head. `qeq`, `head-eq`, `ekind-eq` and `set-has` sequence with
`case` already.

**Each rewrite keeps the result.** `(and X Y)` is `(case X (true Y) (false false))` applied to
two values (`prelude.chiral:169-170`), so where both sides terminate it equals
`(case X (false false) (true Y))`, and the nested form terminates wherever the strict one does,
since it evaluates a subset. The order sites swap two terminating `Bool`s under a commutative
connective. Nothing at a site has an effect: the kernel's comparison is pure, and `fresh`
builds a neutral. The right sides move into a case arm at quantity ω, so the kernel's own
check is unchanged.

**The witness.** wq builds `omega` as a `Term` value, so the checker types it as data and no
negative data type is involved; `E7` cannot refuse it. Each site has a row where the left side
fails cheaply and the right side reaches `omega`: through a Pi's codomain (sites 1 to 3, 11 to
13), a `v-lam` in a spine or a row (4 to 10, 19 to 21), a `v-lam` in the environment
`regions-held` reads (14), and an entry's argument term under a label other than `st` (15). The
§6 sentence named only the first two carriers (FIX). Sites 4, 8, 19 and 11 need the inner steps
to agree so the reverted outer step reaches the divergent one; that is the SPEC's row design.

**Build order, against the audited SPECs.** `E275`, `E276`, `E277`, `E279` and `E286` touch no
site; `E278` rewrites site 7 and keeps the `and` (`E278` SPEC `:379`), so this row follows it.
`E286` reads `audited` since `e8912ad7` (FIX). The table missed two things: `E260` (audited,
unbuilt) edits sites 1 and 11 and widens `v-pi`, and Phase 58 already pins sites 11, 19 and 20
by needle, which the rewrite breaks. Both are now in §2, question 3 and the size (FIX).

**The boundary with `checker-core/CK49`.** `subsume` is the one refusal that quotes after a
failed comparison (`kernel.chiral:1167`); `finish-tcon` and the loader's two `conv` refusals
quote nothing. So this row owns the order of the comparison and `CK49` owns the quote, with no
shared line. r1, r2 and r4 refuse only once both land; §1 now says so (FIX). Question 4 and *Needed
and unrostered* pointed at an owed row that `f441d35c` had opened as `CK49`, and PRB-158's split
is already recorded on its `owner:` line (FIX).

**FIXes.** §1, requirement 3 served jointly with `CK49`. §2, the arc's bank sentence cited as
`:68` for "§3"; the prelude's comment at `:175`, not `:174` (also §4 B and §5); `:378` struck
from the census; `quote-val` at `:861-876`; the loader's two refusals named; `E286`'s status;
`E275` and `E260` added to the table, with the needles that pin sites. §4 B, the counts as calls,
lines and files (859 and 369 calls on 720 and 295 lines, 145 files; the 112 was the files with
`(and ` alone). §5, question 3 adds `E260` and the needles, question 4 names `CK49`, question 5
cites `records/author-calls.md:549`. §6, the catalog row's track `SH` where it read
`checker-core`; the ledger row gains its cites cell `checker-core/CK44` and track `SH`, as `E275`
to `E286` carry; the size names `tools/test/effect-row.sh`; the witness's carriers and its `v-pi`
arity; the roster cell, *Related* and *Needed and unrostered* name `CK49`.

**Notes for the SPEC.** A reverted site's row may end by arena exhaustion before the deadline,
since `omega`'s loop allocates an environment per turn; the red verdict is "did not return
`false`", whichever ends it. Each `case` the rewrite adds (`(case (conv lvl x y)`,
`(case (qeq q q2)`) must leave every existing needle on the two files matching once, `E278`'s
MC3 `(case (conv lvl s s2)` among them.

**Prior art.** No `FD` row pins a conversion checker's order of steps or a derived short-circuit
form; queries over `records/findings.md` for `andalso`, `short-circuit`, `conversion check`,
`definitional equality` and `isDefEq` matched only FD-14. The `research` run §6 owes stands, and
the call does not lean on it.

**Next:** `python3 tools/pack/pack.py checker-core/CK44 --mint`, then `design-to-spec`.
