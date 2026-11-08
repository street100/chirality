---
element: E07
slug: strict-positivity-over-components
title: Strict positivity and variance over each data declaration's strongly connected component
design: arcs/parts/checker-core-CK14.md
status: audited
updated: 2026-11-08
---

# E07 SPEC: Strict positivity and variance over each data declaration's strongly connected component

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/checker-core-CK14.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

`E7` was reopened (`records/checker-core.md` CK-13) and re-minted onto the design above.
`docs/elements/specs/E07-strict-positivity-SPEC.md` is the 2026-08-01 contract for the
single-name port, `status: superseded`, kept as the record; this file is the second SPEC for
the same number, under its own slug.

Read at `HEAD` `5637b167`. `lib/surface/data.chiral`, `lib/surface/syntax.chiral`,
`lib/surface/parse.chiral`, `lib/module/loader.chiral`, `lib/module/load-batch.chiral` and
`bin/chirality-bin` last changed at `4171db0c` or before, under the design's audit base
`6846d3a0`, so every `lib/` line the design cites still holds. `bin/chirality-bin` is sha256
`17a6769dc042…`, the binary the design and its audit probed. Every `lib/`, `prog/` and
`tools/` line below was read by `git show HEAD:`, since the shared working tree carries other
lanes' uncommitted edits in `lib/evidence/gate-judge.chiral`, `lib/evidence/test-floor.chiral`,
`lib/runtime/proc.chiral` and `tools/test/run-tests.sh`. The probes in §2 ran that binary over
a `git archive` of `bin`, `lib` and `prog` at `HEAD`, kept outside the tree,
each one `bin/chirality check` under `timeout 20` and a 600 MB resident watchdog. No program
was run and no compiler was built.

## 1. Deliverable

- **After this runs:** a data declaration loads only if no member of its strongly connected
  component in the reference graph of the program's data occurs, in any field of any
  constructor, to the left of an arrow, under `the`'s type, through a parameter not measured
  positive, or as an argument of a member at the head; a field written `(the ty tm)` is walked
  as `tm`; every parameter's recorded variance is the greatest fixed point over its component,
  computed after every component it names, so nesting through a container is judged by what
  the container does with that parameter whatever the order of declaration. Each refusal is
  `load: not strictly positive: <field>`, read by Phase 81's rows and by Phase 12's three moved
  fixtures. A program that loads today and holds no such occurrence still loads, and four
  shapes refused today load (design §5, *Consequences*: v1, v2, o1, o2), with n3c beside them.
- **Chosen shape:** Shape A of the design (§4, called at §5): a Tarjan scan of the reference
  graph, an edge for every `t-tcon` a field type holds; `PTarget`'s name arm carrying the
  component; `hit?` testing membership; `sp-in` reading one table, final for earlier
  components and the current round's for the component measured, seeded `sp-yes` and
  recomputed until no entry changes; a `t-ann` arm in `walk`; `walk` and `mentions?` naming
  every `Term` arm. Design §5 questions 1 to 9 stand as resolved. Question 10, the gate's home,
  is settled here (§2, §4). The design's §7 carried four items to this SPEC; each is met in §2.
- **Non-goals:**
  - Admitting a sibling applied with a member in its arguments (n1) by polarity per argument,
    design Shape B; refused here as the reference refused it (design §5 question 3).
  - A large type in the small universe, `(data V () (mk (t (type 0))))`: PRB-163, its own row
    (design §7, *Hole found outside this row*).
  - `E79`'s built half, install-then-judge and `E242`'s linear kinds: unchanged; `CK16` closes
    by its own `revisit` (design §5 question 1).
  - A primitive inside a mutual block (Agda issue 8565, FD-152 row 33): unprobed, outside this
    row (design §2, *Prior art*).
  - A variance lattice wider than `sp-yes`/`sp-no`: `E07-strict-positivity-SPEC.md` decision 1
    deferred it, and nothing here needs it.

## 2. What the code forces

Line numbers are `HEAD`'s. The `new` column names the line in §3's text.

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `PTarget`, `hit?`, `lib/surface/data.chiral:188`, `:191-195` | the name arm carries the component; `hit?` tests membership | `name-in` (`:63-68`, `E6`'s, declared before the E7 section) is the membership test; the arm becomes `(pt-name (ds (List Str)))` and its test `(name-in n ds)` | agrees |
| `mentions?`, `:204-218` | every `Term` arm named, no `_` (design §5 question 7) | `Term` has 17 arms (`lib/surface/syntax.chiral:22-39`). The `_` at `:218` answers seven leaves and also `t-refine` and `t-row`. Named: `t-refine` reads its base, `t-row` its entries' arguments and its variables, the seven leaves `false`. An entry is `(rent (kind EKind) (label Str) (args (List Term)))` (`syntax.chiral:19`), so `t-row` needs one more walk, `mentions-ents?`, and its declare | constrains: one helper |
| `walk`'s two `_` arms, `:266` and `:283` (design §7, carried item 3) | the SPEC says which stay | `hit?` answers `true` only on a `t-tcon` for a name target and a `t-var` for a parameter target (`:194-195`). So `walk` can be one `case` over the term: its `t-tcon` arm asks `hit?` and takes the head rule or `walk-args`, its `t-var` arm answers `pos-ok`, which is what `:266` and `:283` answer for a `t-var` today, hit or not. Both `_` go, and `walk` names all 17 arms. `hit?`'s two `_ false` arms stay: each answers a node of another shape than the one a target can take, and a new `Term` arm reaches `walk`, `mentions?` and `refs-of` first, each of which refuses to load until the arm is named (probes CTL1, CTL3, CTL4) | constrains: `walk` restructured, `hit?` keeps its `_` |
| `under`, `:248-250` and six signatures | dropped (design §6, *Size*) | `under` is read only by `sp-in` (`:250`); it threads through `walk`, `walk-args`, `fields-ok?`, `ctors-ok?`, `compute-sp-go` and `sp-in`. `compute-sp`'s signature is unchanged. `walk-args` falls from seven parameters to six, inside PRB-156's limit, past which a tail call is demoted to a plain call | agrees |
| the edge scan (design §7, carried item 1) | occurrences by `mentions?`'s full traversal | `mentions?` answers one target; asking it once per candidate name costs a traversal per name per field. A collector, `refs-of`, with the arms of `mentions?` and the same reach (both sides of `t-ann`, a Pi's seat row, a refinement's base, a row's arguments and variables, case arms and default), gathers every `t-tcon` name in one traversal. A `t-con`'s data name is no occurrence in `mentions?` (`:214`) and no edge here. MK8 drops `t-ann` from the collector and reddens R-a3, as the audit predicted (§4) | constrains: six `refs-*` walks |
| the table over the signature (design §7, carried item 2) | entries for every data already in the signature, porttypes included | `sp-cache-of (sig-datas s)` (`lib/module/loader.chiral:759`, `:785`) covers every data the signature holds: the group's members, and the indexed porttypes loaded before the group (`lib/surface/parse.chiral:788-795`, by `load-data`; `(porttype Pool (n I64))` at `lib/ports/pool.port:13`). The plan is built over the same `sig-datas`, so each porttype is a node with no edges, its own component, and its entries come out `sp-yes` in one round (`ctors-ok?` over no constructors is `true`, `:310-315`) | agrees |
| Tarjan's scan with no mutation | about 50 lines | the state is a value, `TjSt` (next index, stack, index and lowlink maps as assoc lists, newest pair first, components emitted). `min` is the prelude's (`lib/prelude/prelude.chiral:182`), `-1` is a literal the file already uses (`data.chiral:116`), `Maybe`'s `none` and `some` mark a name that is no data of the signature. Recursion depth is bounded by the data count: 217 `data` forms and 8 `porttype` forms in `prog/compiler.prog`'s blob at `HEAD`. Cost is about (N + E)·N string comparisons; today `grp-check` recomputes `sp-cache-of` once per member, N recomputations of N `compute-sp` each | constrains: about 100 lines with the collector: six `refs-*` walks, nine `scc-*` functions and `TjSt` |
| the component order the table needs | Tarjan emits components in reverse topological order | an edge X → Y means Y is reached from X, so Y's component is emitted first. The state conses each component, newest first, so `scc-comps` reverses it once (`scc-rev`) and `sp-table` folds left in emission order. MK6 drops the reversal | constrains: `scc-rev`, MK6's needle |
| the fixed point | seeded positive, iterated until no entry changes, within (member parameters + 1) rounds | a round recomputes every member from the previous round's table (Jacobi), so the round at which an entry falls does not depend on member order: n2 at round 2, n3 at round 3, as the audit counted, which MK7's prediction needs. Entries only fall from the seed (design §7, *The fixed point's direction*), so an equal count of `sp-yes` over the component's entries is an equal table, and the stop test is a count | constrains: Jacobi rounds, a count |
| `check-dfields`, `check-dctors`, `loader.chiral:692-720` | handed the component | `dn` is read only by the walk's call (`:702`) and passed down (`:710`, `:718`, `:720`). It becomes `comp`, a `(List Str)`, in both declares and bodies | agrees |
| `sp-cache-of`, `sp-cache-go`, `:721-727` | replaced by the per-group table | `git grep` finds no caller outside `:759` and `:785`. Both go | agrees |
| `grp-check`, `:776-787`; `load-data-group`, `:788-796` | `grp-check` handed the component | `tools/test/linear-record.sh:108-109`, Phase 45's mutants M1 and M2, patch `(let (s3 (grp-register s2 decls))` and `(case (grp-check s3 decls)` in `load-data-group`; each needle must still match once. So `grp-check` keeps its name, its declare and its one call, and becomes a wrapper that builds the plan once and hands it to `grp-check-go`, which is today's body with the plan threaded | constrains: `grp-check-go`, `load-data-group` untouched |
| `load-data`, `:749-761` | a one-member component | the plan is built over `sig-datas s2`, which holds the declaration, so `pos-comp` finds its component in the same scan. Reached from `load-items` (`:807`) and the indexed porttype path (`parse.chiral:791`) | agrees: one `let` |
| the refusal, design §5 question 8 | `jg-not-positive`, `not strictly positive: <field>` | the reason string is discarded at `:703`. `PosR` keeps its `Str` payload, which `tools/test/diag.sh:252` asserts. Two new reason strings, for `t-ann` and for `t-refine`/`t-row`, are never printed. `Judg` is unchanged, so Phase 24's arm counts do not move | agrees |
| names | nothing said | `git grep -w` over `lib`, `prog` and `tools` at `HEAD` finds none of `refs-of`, `refs-any`, `refs-arms`, `refs-ents`, `refs-fields`, `refs-ctors`, `scc-graph`, `scc-adj`, `scc-get`, `scc-visit`, `scc-succs`, `scc-pop`, `scc-all`, `scc-rev`, `scc-comps`, `TjSt`, `tj-st`, `sp-members`, `sp-yeses`, `sp-seed`, `sp-round`, `sp-yes-in`, `sp-yes-count`, `sp-fix`, `sp-table`, `PosPlan`, `pplan`, `pos-plan`, `pos-comp-in`, `pos-comp`, `pos-table`, `mentions-ents?`, `grp-check-go`, `gate-positivity`, `positivity.sh` | agrees |
| the gate's home, design §5 question 10 | deferred here | `records/author-calls.md:546` rules every gate native. The template is Phase 45, `tools/test/linear-record.sh` with `prog/gate-linear-record.chiral`: loader refusals over fixtures, each mutant a compiler built from `prog/compiler.prog` over a scratch `lib/` with one edit, each edit refused unless its needle matches once (`linear-record.sh:48-58`, `:85-106`) | constrains: Phase 81, §4 |
| the phase number, `tools/test/run-tests.sh:359` | none | "a gate takes the first number that collides with nothing". Registered at `HEAD`: 61 the highest; the working tree adds `run_phase 46`, uncommitted. Claimed under `docs/elements/specs/`, untracked SPECs included: 62 to 75, 76 `E280`, 77 `E279`, 78 `E283`, 79 `E284`, 80 `E84` (`docs/elements/specs/E84-sized-byte-builder-formerly-alloc-SPEC.md`, written beside this run, which first claimed 80 too; the session gave 80 to `E84`, committed at `e617587e`), and 82 `E285` (`06fe8639`). `grep -rhoE '(Phase\|run_phase) 81\b'` over `docs`, `records`, `.planning`, `tools` and `prog` finds no claim of 81 but this file's, re-run at the audit on `a30f04b2` | constrains: Phase 81 |
| Phase 12's fixture classes | the moved fixtures read under `reject` with a `; want:` header | `tools/test/test-floor.sh:43` lists `find tools/test/samples -name '*_reject_*.prog'` as `reject`, `:44` lists `punch/reject_*.prog` as `punch`. A basename that starts `reject_` holds no `_reject_`, so a fixture renamed inside `punch/` stays a punch row. The reject header is `; want: exit N, \`NEEDLE\`` (`prog/gate-test-floor.chiral:25-28`; e.g. `tools/test/samples/e168_reject_cap_drop.prog:13`). So each moves to `tools/test/samples/e7_reject_<name>.prog`, beside `e168_reject_*` and `e170_reject_*`. Phase 7 sweeps only `lib` and `prog` and skips `*_reject_*` (`run-tests.sh:184-188`). The `KNOWN_ACCEPT` rows go (`gate-test-floor.chiral:230-231`), or each reads red as a refused known accept (`:29-32`) | constrains: three renames, three headers, two rows deleted |
| Phase 12's mutant MK, `gate-test-floor.chiral:463` | not in the design | at `HEAD` MK edits `punch/reject_wildcard_arm_drops_linear.prog`, which this element does not touch. `E269` (audited, unbuilt) retargets MK to `reject_positivity_the_annotation.prog`, with `reject_positivity_the_in_param.prog` its fallback (`E269-default-arm-SPEC.md:58`, `:125-127`). Both move here | constrains: step 0 stops if MK's base is a moved fixture |
| `Term`'s shape under other lanes | not in the design | `E260` (audited) grows `t-pi` to five fields and lists `data.chiral:209` and `:268` as its pattern sites (`E260-closure-linear-SPEC.md:223`, `:243`); `E245` (audited) appends `(t-bits (w I64))` to `Term` (`E245-spelled-width-family-bits-n-SPEC.md:154`). With no `_` in `walk`, `mentions?` and `refs-of`, whichever lands second adds the slot or the arm in all three, and a missed one fails to load (CTL1, CTL3, CTL4) | constrains: step 0 reads `Term`'s arity |
| `E275`, `E276`, `E277` | `E278` and `E279` wait on this element | the three edit `lib/typing/kernel.chiral`, `lib/typing/diag.chiral` and `tools/test/arity.sh`; none edits `data.chiral` or `loader.chiral` (`E275-bitwise-transfer-functions-over-refinement-SPEC.md:55` and `E277-dependent-seat-pure-seat-SPEC.md:59` read `loader.chiral`'s callers of `check` and change none). The shared paths are `bin/chirality-bin`, one line each of `run-tests.sh`, and `records/lenses/problems.md` in step 2. `E278`'s step 0 requires this element landed (`E278-stuck-case-own-neutral-unresolved-SPEC.md:222-231`), and `E279` builds with `E278` | constrains: the build order, below |
| the build's sources | nothing said | the judge imports `evidence/gate-judge`, which carries a foreign uncommitted edit, as do `lib/runtime/proc.chiral` and `tools/test/run-tests.sh` | constrains: every build and suite run in a worktree of `HEAD` (§3) |
| `flag1.prog`'s two citers | a new legal sample, a `Buf` with a constructor and no cycle | `docs/arcs/parts/memory-discipline-M8.md:422` and `docs/arcs/parts/enforcement-N70.md:286` cite `tools/test/samples/_wip/flag1.prog:4` as a sample whose own `Buf` with a constructor stays legal; after the build that file refuses at `Prov`'s field (`:3`). Phase 81's admit row A-buf is that sample, `(data Buf () (buf (n I64)))`, so the citation lands on a file a phase reads. `flag1.prog` stays: its header asks whether `E7` sees through a parameterless hop, and after the build it does | constrains: A-buf, and two citations in step 2 |

**Build order.** This element builds before `E275`, and may take any slot before `E278`
without changing anything below: it shares no `lib/` file with `E275` to `E277`, so their
line numbers do not move, and none of their changes reaches a row here (every row is data
declarations and a constant `compile-main`). The order is fixed by `E278`'s step 0 and by
`E279`'s joint build with `E278`; building first lets the kernel chain run to `E278` with no
wait. Each build promotes `bin/chirality-bin`, so the second of any two re-takes its step 0 on
the first's binary.

**Probes, this run.** Each one `bin/chirality check` on the binary above. `t2` is the archive
with §3's `data.chiral` and `loader.chiral` in place.

| # | probe | result |
|---|---|---|
| P1 | §4's twenty-five row sources on `HEAD`'s `lib` | R-c1 `load: not strictly positive: h`; R-n2, R-n3 `… k`; A-n3c, A-v1, A-v2 `… k`; A-o1, A-o2 `… t`; every other row `OK` (R-m1 to R-m5, R-a1 to R-a3, R-s1, R-s4, R-n1, A-c2, A-c3, A-c4, A-a4, A-o3, A-buf). The design's verdicts, with the rows' prelude import dropped where no `List` is named |
| P2 | a root importing `surface/syntax` and `surface/data`, over `t2` | `OK` |
| P3 | a root importing `module/loader`, over `t2`; the same over `HEAD`'s `lib` | `OK`; `OK` |
| P4 | P2 with each of §4's nine mutant edits applied in turn, each needle matched once | all nine `OK` |
| P5 | controls over `t2`: `walk`'s `t-lit-s` arm deleted (CTL1); `mentions?`'s (CTL3); `refs-of`'s (CTL4); `(pt-name "x")` at the loader's call (CTL2); `scc-adj`'s `none` made `0` (CTL5) | CTL1, CTL3, CTL4 `load: non-exhaustive case`; CTL2, CTL5 `load: type mismatch` |
| P6 | a Python model of §3's algorithm, kept outside the tree, over the row sources, under M0 and each mutant | M0: every R row refused at the field §4 pins, every A row admitted; each mutant's red set exactly as §4 predicts |

P6 is a model, not the compiler; §4's predictions rest on it and on reading §3's code, and the
first green run records every set end to end.

**Constraints carried into §3:** `name-in` for membership; `walk` one exhaustive `case`,
`hit?` keeping its `_`; `mentions-ents?`; `under` dropped from six signatures; a collector of
its own for the edges; the table over `sig-datas`; `TjSt` threaded, `scc-rev` before the fold;
Jacobi rounds stopped by a count; `grp-check` a wrapper so Phase 45's needles hold; rows
without the prelude where they can; three renamed fixtures; Phase 81 on Phase 45's template;
the build in a worktree; step 0 reading `Term`'s arity and Phase 12's MK base.

**Refusals:** none. The code admits Shape A as the design states it.

### Prior art

Pinned: FD-152 rows 31 to 33 (`records/findings.md:5083-5085`), Coquand and Paulin's
inconsistency of a non-strictly positive inductive, Rocq's `test-suite/failure/positivity.v`
with no mutual case, Agda issues 8564 and 8565, as design §2 states them. `records/findings.md`
at `5637b167` returns 0 for `tarjan`, `strongly connected`, `greatest fixed`, `kildall` and
`polarity`. Owed to a `research` run, an `FD` row each: Tarjan, "Depth-First Search and Linear
Graph Algorithms" (SIAM J. Comput., 1972), the scan and its emission order; Rocq's kernel rule
treating every name of a mutual block as a recursive occurrence, with nesting only through an
outer inductive's uniform parameters, the target set and the sibling rule; Agda's occurrence
graph with polarity per argument solved as a fixed point, the variance table. The design
states the last two from its own reading (design §2, *Prior art*); this SPEC leans on the
first for `scc-comps`' order and on nothing published for the rest.

## 3. Change plan (ordered, commit-sized)

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]] (`docs/definitions/working-discipline.md:15-72`): build-new, test,
> promote, generations from the same blob until two consecutive agree, a non-empty check
> before every `cmp`, `(ulimit -s unlimited; …)` on every build, a stop at `C4`. Step 1
> touches no emission, so the first agreement should be `C1 == C2`; a `C2 == C3` agreement is
> correct and is reported with sizes and the first differing char. Promote only on a green
> gate.

**Where the build happens.** Never in the shared working tree. Step 0 makes a detached
worktree of `HEAD` in the session scratchpad, `W`:

```
git -C /workspace/chirality worktree add --detach "$W" HEAD
```

Every edit, generation, gate run and suite run of step 1 happens under `W`. The landed commit
is built from `HEAD`'s tree and `W`'s blobs through a scratch index (step 1, *Land*).
`git worktree remove "$W"` follows the commit.

**The check census**, used at step 0 and step 1. Every root holding `^(def compile-main`
under `lib/`, `prog/` and `tools/test/samples/` of `W`, less symlinks, through
`bin/chirality check`; a root's record is its exit and first diagnostic line. Every root is
checked under the base binary at step 0 and under the candidate (`CHIRALITY_COMPILE`) at step
1, a moved fixture paired with its old path. Predicted movers: R-a1 to R-a3, R-m1 to R-m5,
R-n1, R-s1 and R-s4 from `OK` to their §4 line; A-n3c, A-o1, A-o2, A-v1 and A-v2 from refused
to `OK`; `tools/test/samples/_wip/flag1.prog` from `OK` to
`load: not strictly positive: f`; the three moved fixtures from `OK` to their `; want:` line.
Nothing else moves (design §2 and §7, the census: 0 refusals in `lib/` and `prog/` under the
component target, 0 non-uniform self-occurrences of 886). Any other mover stops the build and
is reported with its first diagnostic.

### Step 0: the preconditions, the worktree, the baseline
- **Target:** none in the tree.
- **Check:**
  - `git -C /workspace/chirality status --short --` over `bin/chirality-bin`,
    `lib/surface/data.chiral`, `lib/module/loader.chiral`, `prog/gate-test-floor.chiral`,
    `tools/test/samples/punch`, `prog/gate-positivity.chiral`, `tools/test/positivity.sh`,
    `tools/test/samples/e7` and `tools/test/samples/e7_reject_*` prints nothing: a binary
    cannot take two lanes' changes, the three source files and the punch directory must carry
    no foreign edit to be re-taken by text, and the new paths must not exist. A foreign edit in
    `tools/test/run-tests.sh` does not stop the build; the land commits around it. Record it.
  - Phase 81 is still free: no `run_phase 81` in `run-tests.sh` at `HEAD` or in the working
    tree, and no claim of 81 under `docs/`, `records/`, `.planning/`, `tools/` or `prog/`
    (`grep -rhoE '(Phase|run_phase) 81\b'`). If taken, use the next number that collides with
    nothing and say so wherever this file says 81.
  - No def of §2's new names under `lib/`, `prog/` or `tools/`.
  - **`Term`'s shape.** `lib/surface/syntax.chiral`'s `(data Term ()` holds the 17 arms of
    `:22-39`, and `t-pi` four fields. If `E260` landed, `t-pi` has five: every `(t-pi …)`
    pattern in §3's text takes the extra binder, a sixth name after `cod`, unread. If `E245`
    or any other element added an arm, each of `mentions?`, `walk` and `refs-of` gains it:
    a leaf (no `Term` inside it) answers `false`, `(pos-ok)` and `acc`; an arm holding a
    `Term` is reported and stops the build, since its reach is a design question.
  - **Phase 12's MK.** `prog/gate-test-floor.chiral`'s `gtf-mut "MK"` row names
    `reject_wildcard_arm_drops_linear.prog` (`:463` at `HEAD`). If it names either
    `reject_positivity_the_annotation.prog` or `reject_positivity_the_in_param.prog` (`E269`
    landed first), stop and report: the move takes MK's base, and its retarget is `E269`'s.
  - **Re-take the targets by text.** Each line below matches exactly once in `W`'s file
    (`grep -nF`), its number recorded beside the `HEAD` number here; a line that matches
    other than once stops the build and is reported.
    `lib/surface/data.chiral`: the banner
    `; ============================================================ E7: strict positivity`
    (`:181`) and the section's last line
    `  (lam (sig decl) (case decl ((data-decl dname params ctors) (compute-sp-go sig dname (llen Term params) 0 ctors)))))`
    (`:324`); the replacement spans these two lines inclusive.
    `lib/module/loader.chiral`: each `old` text of step 1's nine loader edits, each once.
    `prog/gate-test-floor.chiral`: `  (cons (gtf-ka "reject_positivity_the_annotation.prog" "PRB-134")`
    (`:230`) and `  (cons (gtf-ka "reject_positivity_the_in_param.prog" "PRB-134")` (`:231`),
    and the list's last line `        (the (List GtfKnown) nil)` (`:238`), its closing run
    counted. `E260`, `E269` and `E271` (audited, unbuilt) each remove a row of the same list;
    one that landed first leaves fewer rows and a shorter run, and step 1 takes two
    parentheses from whatever run step 0 counts.
    `tools/test/linear-record.sh`: `mutant M1 '(let (s3 (grp-register s2 decls))' '(let (s3 s2)'`
    and `mutant M2 '(case (grp-check s3 decls)' '(case (grp-check s2 decls)'` (`:108-109`);
    if either changed, re-check that its needle still matches once in step 1's `loader.chiral`.
  - Make `W` (above). In `W`, write §4's twenty-five row sources under
    `tools/test/samples/e7/` and check each on the base binary: the verdicts of §2's P1. A
    different verdict stops the build.
  - Run the check census under the base binary and keep its records.
  - Save the `gate-check` baseline in `W` at the base commit, and record `$BASE`, the commit
    `W` was made at.
- **Size:** 0 lines.

### Step 1: the scan, the target, the table, the walks, Phase 81, the moved fixtures
- **Targets and change** (numbers at `HEAD`; use step 0's):
  - `lib/surface/data.chiral:181-324`, the E7 section, replaced whole by the text below
    (lines `181-515` after). The vestigial `Ty`, the coverage and solver sections above it
    are untouched; `name-in` and `count-name` (`:54-68`) are read, not edited. `PosR`'s line
    is unchanged, which `tools/test/diag.sh:252` keeps.
    ```
    ; ============================================================ E7: strict positivity
    ; Ported from data.py _positivity (296-428): one walk, two targets. pt-name
    ; hunts the occurrences of every member of a declaration's strongly connected
    ; component; pt-var measures a parameter's variance. An occurrence to the LEFT
    ; OF AN ARROW (or under an unmeasured app / a non-positive container parameter)
    ; forecloses divergence and is refused. E7 (checker-core/CK14): the component is
    ; a Tarjan scan of the reference graph (scc-*), the variance table a greatest
    ; fixed point per component (sp-*), and walk and mentions? name every Term arm.
    (data PosR ()    (pos-ok) (pos-bad (reason Str)))
    (data PTarget () (pt-name (ds (List Str))) (pt-var (idx I64)))
    (data SP ()      (sp-yes) (sp-no))

    ; is this node the target? pt-name: a t-tcon naming a member; pt-var: the
    ; parameter's index shifted by depth. Each `_` answers a node of another shape
    ; than the one a target can take; a new Term arm meets walk and mentions? first,
    ; and neither has a `_`.
    (def hit? (-> PTarget I64 Term Bool)
      (lam (tgt depth t)
        (case tgt
          ((pt-name ds) (case t ((t-tcon n as) (name-in n ds)) (_ false)))
          ((pt-var ix)  (case t ((t-var i) (=i i (+ ix depth))) (_ false))))))

    ; mentions? = is-hit OR an occurrence anywhere (data.py _positivity's inner
    ; `mentions`). Over every Term arm: binders raise depth (pi cod and row, lam
    ; body, let body, case arm by its nvars); a refinement by its base, a row by its
    ; entries' arguments and its variables; the leaves carry no occurrence.
    (declare mentions?      (-> PTarget I64 Term Bool))
    (declare mentions-any?  (-> PTarget I64 (List Term) Bool))
    (declare mentions-arms? (-> PTarget I64 (List KArm) Bool))
    (declare mentions-mb?   (-> PTarget I64 (Maybe Term) Bool))
    (declare mentions-ents? (-> PTarget I64 (List REnt) Bool))
    (def mentions?
      (lam (tgt depth t)
        (case (hit? tgt depth t)
          (true true)
          (false (case t
            ((t-pi q s dom cod) (or (mentions? tgt depth dom) (or (mentions? tgt (+ depth 1) (seat-row s)) (mentions? tgt (+ depth 1) cod))))
            ((t-lam body)       (mentions? tgt (+ depth 1) body))
            ((t-app f a)        (or (mentions? tgt depth f) (mentions? tgt depth a)))
            ((t-let q v body)   (or (mentions? tgt depth v) (mentions? tgt (+ depth 1) body)))
            ((t-tcon n as)      (mentions-any? tgt depth as))
            ((t-con dn cn as)   (mentions-any? tgt depth as))
            ((t-case s arms d)  (or (mentions? tgt depth s)
                                 (or (mentions-arms? tgt depth arms) (mentions-mb? tgt depth d))))
            ((t-ann tm ty)      (or (mentions? tgt depth tm) (mentions? tgt depth ty)))
            ((t-refine b ats)   (mentions? tgt depth b))           ; an atom's operand is a value
            ((t-row tp es vs)   (or (mentions-ents? tgt depth es) (mentions-any? tgt depth vs)))
            ((t-var i)          false)                             ; hit? has answered
            ((t-type n)         false)
            ((t-global n)       false)
            ((t-prim n)         false)
            ((t-primty n)       false)
            ((t-lit-i v)        false)
            ((t-lit-s v)        false))))))
    (def mentions-any?
      (lam (tgt depth ts)
        (case ts
          (nil false)
          ((cons x r) (or (mentions? tgt depth x) (mentions-any? tgt depth r))))))
    (def mentions-arms?
      (lam (tgt depth arms)
        (case arms
          (nil false)
          ((cons a r) (case a ((karm cn nv b)
            (or (mentions? tgt (+ depth nv) b) (mentions-arms? tgt depth r))))))))
    (def mentions-mb?
      (lam (tgt depth mb) (case mb (none false) ((some d) (mentions? tgt depth d)))))
    (def mentions-ents?
      (lam (tgt depth es)
        (case es
          (nil false)
          ((cons e r) (case e ((rent k l as)
            (or (mentions-any? tgt depth as) (mentions-ents? tgt depth r))))))))

    ; the table: is `con` positive in its i-th parameter? Final entries for every
    ; earlier component, the current round's for the one being measured;
    ; absent/short/sp-no -> false.
    (declare sp-cache (-> (List (Pair Str (List SP))) Str (List SP)))
    (def sp-cache
      (lam (sig con)
        (case sig
          (nil nil)
          ((cons p rest) (case p ((pair k v) (case (str= k con) (true v) (false (sp-cache rest con)))))))))
    (def nth-sp (-> (List SP) I64 Bool)
      (lam (sps i)
        (case sps
          (nil false)
          ((cons x r) (case (=i i 0)
                        (true (case x ((sp-yes) true) ((sp-no) false)))
                        (false (nth-sp r (- i 1))))))))
    (def sp-in (-> (List (Pair Str (List SP))) Str I64 Bool)
      (lam (sig con i) (nth-sp (sp-cache sig con) i)))

    ; the walk: first pos-bad wins by case-threading (no mutable reason cell).
    ; Over every Term arm (data.py _positivity's `walk`): a member at the head is
    ; fine bare, refused if a member is in its args; an arrow domain is the negative
    ; door; a tcon arg recurses only through a strictly-positive parameter;
    ; (the ty tm) walks tm; app/lam/let/con/case/refine/row with an occurrence
    ; inside are refused (variance unknown). The leaves are inert.
    (declare walk      (-> (List (Pair Str (List SP))) PTarget I64 Term PosR))
    (declare walk-args (-> (List (Pair Str (List SP))) PTarget I64 Str (List Term) I64 PosR))
    (def walk
      (lam (sig tgt depth t)
        (case t
          ((t-tcon n as) (case (hit? tgt depth t)
            (true (case (mentions-any? tgt depth as)               ; a member at the head
                    (true (pos-bad "as a nested (non-uniform) type argument"))
                    (false (pos-ok))))
            (false (walk-args sig tgt depth n as 0))))
          ((t-var i)      (pos-ok))                                ; a parameter, bare
          ((t-pi q s dom cod) (case (or (mentions? tgt depth dom) (mentions? tgt (+ depth 1) (seat-row s))) ; the domain, and the row
                                (true (pos-bad "to the left of a function arrow"))
                                (false (walk sig tgt (+ depth 1) cod))))
          ((t-ann tm ty)  (case (mentions? tgt depth ty)           ; (the ty tm): the field's type is tm
                            (true (pos-bad "inside an annotation's type (variance unknown)"))
                            (false (walk sig tgt depth tm))))
          ((t-app f a)    (case (mentions? tgt depth t)
                            (true (pos-bad "under a type-level application (variance unknown)"))
                            (false (pos-ok))))
          ((t-lam body)   (case (mentions? tgt depth t)
                            (true (pos-bad "inside a lambda in a field type (variance unknown)")) (false (pos-ok))))
          ((t-let q v b)  (case (mentions? tgt depth t)
                            (true (pos-bad "inside a let in a field type (variance unknown)")) (false (pos-ok))))
          ((t-con dn cn a) (case (mentions? tgt depth t)
                            (true (pos-bad "inside a con in a field type (variance unknown)")) (false (pos-ok))))
          ((t-case s ar d) (case (mentions? tgt depth t)
                            (true (pos-bad "inside a case in a field type (variance unknown)")) (false (pos-ok))))
          ((t-refine b ats) (case (mentions? tgt depth t)
                            (true (pos-bad "inside a refinement in a field type (variance unknown)")) (false (pos-ok))))
          ((t-row tp es vs) (case (mentions? tgt depth t)
                            (true (pos-bad "inside an effect row in a field type (variance unknown)")) (false (pos-ok))))
          ((t-type n)     (pos-ok))
          ((t-global n)   (pos-ok))
          ((t-prim n)     (pos-ok))
          ((t-primty n)   (pos-ok))
          ((t-lit-i v)    (pos-ok))
          ((t-lit-s v)    (pos-ok)))))
    (def walk-args
      (lam (sig tgt depth con args i)
        (case args
          (nil (pos-ok))
          ((cons a rest)
            (case (mentions? tgt depth a)
              (false (walk-args sig tgt depth con rest (+ i 1)))
              (true (case (sp-in sig con i)
                      (false (pos-bad "through a non-positive parameter"))
                      (true (case (walk sig tgt depth a)
                              ((pos-bad r) (pos-bad r))
                              ((pos-ok)    (walk-args sig tgt depth con rest (+ i 1))))))))))))

    ; compute-sp: measure each parameter's variance -- run the SAME walk with a
    ; pt-var target (param p sits at de-Bruijn index nparams-1-p) over every field
    ; of every ctor; all pos-ok => sp-yes. (data.py _compute_sp_params.)
    (declare fields-ok? (-> (List (Pair Str (List SP))) I64 (List Field) Bool))
    (def fields-ok?
      (lam (sig idx fields)
        (case fields
          (nil true)
          ((cons f rest) (case f ((field q fn fty)
            (case (walk sig (pt-var idx) 0 fty)
              ((pos-bad r) false)
              ((pos-ok)    (fields-ok? sig idx rest)))))))))
    (declare ctors-ok? (-> (List (Pair Str (List SP))) I64 (List Ctor) Bool))
    (def ctors-ok?
      (lam (sig idx ctors)
        (case ctors
          (nil true)
          ((cons c rest) (case c ((ctor cn fs)
            (case (fields-ok? sig idx fs) (false false) (true (ctors-ok? sig idx rest)))))))))
    (declare compute-sp-go (-> (List (Pair Str (List SP))) I64 I64 (List Ctor) (List SP)))
    (def compute-sp-go
      (lam (sig nparams p ctors)
        (case (<i p nparams)
          (false nil)
          (true (cons (case (ctors-ok? sig (- (- nparams 1) p) ctors) (true (sp-yes)) (false (sp-no)))
                      (compute-sp-go sig nparams (+ p 1) ctors))))))
    (def compute-sp (-> (List (Pair Str (List SP))) DataDecl (List SP))
      (lam (sig decl) (case decl ((data-decl dname params ctors) (compute-sp-go sig (llen Term params) 0 ctors)))))

    ; ---- E7: the reference graph -------------------------------------------------
    ; An edge X -> Y when a field type of X holds a t-tcon named Y, collected by
    ; mentions?'s traversal: the same arms, both sides of t-ann, a refinement's base,
    ; a row's arguments and variables. A narrower scan splits a component (R-a3).
    (declare refs-of     (-> Term (List Str) (List Str)))
    (declare refs-any    (-> (List Term) (List Str) (List Str)))
    (declare refs-arms   (-> (List KArm) (List Str) (List Str)))
    (declare refs-ents   (-> (List REnt) (List Str) (List Str)))
    (declare refs-fields (-> (List Field) (List Str) (List Str)))
    (declare refs-ctors  (-> (List Ctor) (List Str) (List Str)))
    (def refs-of
      (lam (t acc)
        (case t
          ((t-tcon n as)      (refs-any as (cons n acc)))
          ((t-pi q s dom cod) (refs-of dom (refs-of (seat-row s) (refs-of cod acc))))
          ((t-lam body)       (refs-of body acc))
          ((t-app f a)        (refs-of f (refs-of a acc)))
          ((t-let q v body)   (refs-of v (refs-of body acc)))
          ((t-con dn cn as)   (refs-any as acc))
          ((t-case s arms d)  (refs-of s (refs-arms arms (case d (none acc) ((some x) (refs-of x acc))))))
          ((t-ann tm ty)      (refs-of tm (refs-of ty acc)))
          ((t-refine b ats)   (refs-of b acc))
          ((t-row tp es vs)   (refs-ents es (refs-any vs acc)))
          ((t-var i)          acc)
          ((t-type n)         acc)
          ((t-global n)       acc)
          ((t-prim n)         acc)
          ((t-primty n)       acc)
          ((t-lit-i v)        acc)
          ((t-lit-s v)        acc))))
    (def refs-any    (lam (ts acc) (case ts (nil acc) ((cons x r) (refs-any r (refs-of x acc))))))
    (def refs-arms   (lam (ks acc) (case ks (nil acc) ((cons k r) (case k ((karm cn nv b) (refs-arms r (refs-of b acc))))))))
    (def refs-ents   (lam (es acc) (case es (nil acc) ((cons e r) (case e ((rent k l as) (refs-ents r (refs-any as acc))))))))
    (def refs-fields (lam (fs acc) (case fs (nil acc) ((cons f r) (case f ((field q fn fty) (refs-fields r (refs-of fty acc))))))))
    (def refs-ctors  (lam (cs acc) (case cs (nil acc) ((cons c r) (case c ((ctor cn fs) (refs-ctors r (refs-fields fs acc))))))))
    (declare scc-graph (-> (List DataDecl) (List (Pair Str (List Str)))))
    (def scc-graph
      (lam (ds) (case ds (nil nil)
        ((cons d r) (case d ((data-decl dn ps cs) (cons (pair dn (refs-ctors cs nil)) (scc-graph r))))))))
    ; a node's edges, or none for a name that is no data of this signature
    (declare scc-adj (-> (List (Pair Str (List Str))) Str (Maybe (List Str))))
    (def scc-adj
      (lam (g v) (case g (nil none)
        ((cons p r) (case p ((pair k ws) (case (str= k v) (true (some ws)) (false (scc-adj r v)))))))))

    ; ---- E7: Tarjan's scan, the state threaded as a value ------------------------
    ; next index, the stack, each node's index and lowlink (newest pair first), and
    ; the components in emission order, newest first. A component is emitted after
    ; every component it reaches, so scc-comps' order puts each one after them.
    (data TjSt () (tj-st (next I64) (stk (List Str)) (ix (List (Pair Str I64))) (lo (List (Pair Str I64))) (out (List (List Str)))))
    (declare scc-get (-> (List (Pair Str I64)) Str I64))
    (def scc-get
      (lam (m v) (case m (nil -1)
        ((cons p r) (case p ((pair k n) (case (str= k v) (true n) (false (scc-get r v)))))))))
    (declare scc-visit (-> (List (Pair Str (List Str))) Str (List Str) TjSt TjSt))
    (declare scc-succs (-> (List (Pair Str (List Str))) Str (List Str) TjSt TjSt))
    (declare scc-pop   (-> Str (List Str) TjSt TjSt))
    (def scc-visit
      (lam (g v ws s)
        (case s ((tj-st n stk ix lo out)
          (let (s2 (scc-succs g v ws (tj-st (+ n 1) (cons v stk) (cons (pair v n) ix) (cons (pair v n) lo) out)))
            (case s2 ((tj-st n2 stk2 ix2 lo2 out2)
              (case (=i (scc-get lo2 v) (scc-get ix2 v))
                (true  (scc-pop v nil s2))
                (false s2)))))))))
    (def scc-succs
      (lam (g v ws s)
        (case ws
          (nil s)
          ((cons w r)
            (case s ((tj-st n stk ix lo out)
              (case (<i (scc-get ix w) 0)
                (true (case (scc-adj g w)
                  (none (scc-succs g v r s))                                 ; no data of this signature
                  ((some ws2) (case (scc-visit g w ws2 s)
                    ((tj-st n2 stk2 ix2 lo2 out2)
                      (scc-succs g v r (tj-st n2 stk2 ix2 (cons (pair v (min (scc-get lo2 v) (scc-get lo2 w))) lo2) out2)))))))
                (false (case (name-in w stk)                       ; on the stack: v's component
                  (true  (scc-succs g v r (tj-st n stk ix (cons (pair v (min (scc-get lo v) (scc-get ix w))) lo) out)))
                  (false (scc-succs g v r s)))))))))))
    (def scc-pop
      (lam (v acc s)
        (case s ((tj-st n stk ix lo out)
          (case stk
            (nil (tj-st n nil ix lo (cons acc out)))                         ; unreachable: v is on the stack
            ((cons x r) (case (str= x v)
              (true  (tj-st n r ix lo (cons (cons x acc) out)))
              (false (scc-pop v (cons x acc) (tj-st n r ix lo out))))))))))
    (declare scc-all (-> (List (Pair Str (List Str))) (List (Pair Str (List Str))) TjSt TjSt))
    (def scc-all
      (lam (g rest s)
        (case rest
          (nil s)
          ((cons p r) (case p ((pair v ws) (case s ((tj-st n stk ix lo out)
            (case (<i (scc-get ix v) 0)
              (true  (scc-all g r (scc-visit g v ws s)))
              (false (scc-all g r s)))))))))))
    (declare scc-rev (-> (List (List Str)) (List (List Str)) (List (List Str))))
    (def scc-rev (lam (xs acc) (case xs (nil acc) ((cons x r) (scc-rev r (cons x acc))))))
    (def scc-comps (-> (List (Pair Str (List Str))) (List (List Str)))
      (lam (g) (case (scc-all g g (tj-st 0 nil nil nil nil)) ((tj-st n stk ix lo out) (scc-rev out nil)))))

    ; ---- E7: the variance table, a greatest fixed point per component ------------
    ; Components in scc-comps' order, so every container a component names is
    ; final. A component's entries are seeded sp-yes and recomputed, every member
    ; from the previous round's table, until no entry changes. An entry only falls
    ; (walk-args reads sp-in only to admit), so an equal count of sp-yes is an equal
    ; table, and it stops within (its members' parameters + 1) rounds.
    (declare sp-members (-> (List DataDecl) (List Str) (List DataDecl)))
    (def sp-members
      (lam (ds c) (case ds (nil nil)
        ((cons d r) (case d ((data-decl dn ps cs)
          (case (name-in dn c) (true (cons d (sp-members r c))) (false (sp-members r c)))))))))
    (declare sp-yeses (-> I64 (List SP)))
    (def sp-yeses (lam (k) (case (<i 0 k) (true (cons (sp-yes) (sp-yeses (- k 1)))) (false nil))))
    (declare sp-seed (-> (List DataDecl) (List (Pair Str (List SP))) (List (Pair Str (List SP)))))
    (def sp-seed
      (lam (ms base) (case ms (nil base)
        ((cons d r) (case d ((data-decl dn ps cs) (cons (pair dn (sp-yeses (llen Term ps))) (sp-seed r base))))))))
    (declare sp-round (-> (List DataDecl) (List (Pair Str (List SP))) (List (Pair Str (List SP))) (List (Pair Str (List SP)))))
    (def sp-round
      (lam (ms tbl base) (case ms (nil base)
        ((cons d r) (case d ((data-decl dn ps cs) (cons (pair dn (compute-sp tbl d)) (sp-round r tbl base))))))))
    (declare sp-yes-in (-> (List SP) I64))
    (def sp-yes-in (lam (xs) (case xs (nil 0) ((cons x r) (+ (case x ((sp-yes) 1) ((sp-no) 0)) (sp-yes-in r))))))
    (declare sp-yes-count (-> I64 (List (Pair Str (List SP))) I64))
    (def sp-yes-count
      (lam (k tbl) (case (<i 0 k) (false 0) (true (case tbl (nil 0)
        ((cons p r) (case p ((pair dn xs) (+ (sp-yes-in xs) (sp-yes-count (- k 1) r))))))))))
    (declare sp-fix (-> (List DataDecl) I64 (List (Pair Str (List SP))) (List (Pair Str (List SP))) (List (Pair Str (List SP)))))
    (def sp-fix
      (lam (ms k tbl base)
        (let (nxt (sp-round ms tbl base))
          (case (=i (sp-yes-count k nxt) (sp-yes-count k tbl))
            (true  nxt)
            (false (sp-fix ms k nxt base))))))
    (declare sp-table (-> (List DataDecl) (List (List Str)) (List (Pair Str (List SP))) (List (Pair Str (List SP)))))
    (def sp-table
      (lam (ds comps acc)
        (case comps
          (nil acc)
          ((cons c r) (let (ms (sp-members ds c))
                        (sp-table ds r (sp-fix ms (llen DataDecl ms) (sp-seed ms acc) acc)))))))

    ; ---- E7: the plan the loader reads: each data's component, and the table -----
    (data PosPlan () (pplan (comps (List (List Str))) (table (List (Pair Str (List SP))))))
    (def pos-plan (-> (List DataDecl) PosPlan)
      (lam (ds) (let (comps (scc-comps (scc-graph ds)))
                  (pplan comps (sp-table ds comps nil)))))
    (declare pos-comp-in (-> (List (List Str)) Str (List Str)))
    (def pos-comp-in
      (lam (cs dn) (case cs
        (nil (cons dn nil))                                                  ; unreachable: every data has one
        ((cons c r) (case (name-in dn c) (true c) (false (pos-comp-in r dn)))))))
    (def pos-comp  (-> PosPlan Str (List Str)) (lam (pl dn) (case pl ((pplan cs t) (pos-comp-in cs dn)))))
    (def pos-table (-> PosPlan (List (Pair Str (List SP)))) (lam (pl) (case pl ((pplan cs t) t))))
    ```
  - `lib/module/loader.chiral`, nine edits, each `old` matched once (step 0) and replaced by
    `new`. `load-data-group` (`:788-796`), `grp-add`, `grp-register` and the E242 block
    between `:729` and `:747` are untouched, so Phase 45's M1 and M2 needles still match once.
    1. `:692`, the declare. `old`:
       ```
       (declare check-dfields (-> Sig Ctx Str (List (Pair Str (List SP))) (List Field) ChkR))
       ```
       `new`:
       ```
       (declare check-dfields (-> Sig Ctx (List Str) (List (Pair Str (List SP))) (List Field) ChkR))
       ```
    2. `:694`. `old`:
       ```
         (lam (s pctx dn spc fields)
       ```
       `new`:
       ```
         (lam (s pctx comp spc fields)
       ```
    3. `:702`, the walk's one call. `old`:
       ```
                     (case (walk spc dn (pt-name dn) 0 fty)          ; strict positivity in dn
       ```
       `new`:
       ```
                     (case (walk spc (pt-name comp) 0 fty)           ; strict positivity in the component
       ```
    4. `:710`. `old`:
       ```
                                      (false (check-dfields s pctx dn spc rest)))))))))
       ```
       `new`:
       ```
                                      (false (check-dfields s pctx comp spc rest)))))))))
       ```
    5. `:712`, the declare. `old`:
       ```
       (declare check-dctors (-> Sig Ctx Str (List (Pair Str (List SP))) (List Ctor) ChkR))
       ```
       `new`:
       ```
       (declare check-dctors (-> Sig Ctx (List Str) (List (Pair Str (List SP))) (List Ctor) ChkR))
       ```
    6. `:714-720`, `check-dctors`' body. `old`:
       ```
         (lam (s pctx dn spc ctors)
           (case ctors
             (nil (ok!))
             ((cons c rest) (case c ((ctor cn fields)
               (case (check-dfields s pctx dn spc fields)
                 ((bad! m) (bad! m))
                 ((ok!)    (check-dctors s pctx dn spc rest)))))))))
       ```
       `new`:
       ```
         (lam (s pctx comp spc ctors)
           (case ctors
             (nil (ok!))
             ((cons c rest) (case c ((ctor cn fields)
               (case (check-dfields s pctx comp spc fields)
                 ((bad! m) (bad! m))
                 ((ok!)    (check-dctors s pctx comp spc rest)))))))))
       ```
    7. `:721-727`, `sp-cache-of` and `sp-cache-go`, deleted. `old`:
       ```
       ; the per-data sp-cache the positivity walk consults for nested occurrences.
       (declare sp-cache-of (-> (List DataDecl) (List (Pair Str (List SP)))))
       (declare sp-cache-go (-> (List (Pair Str (List SP))) (List DataDecl) (List (Pair Str (List SP)))))
       (def sp-cache-of (lam (datas) (sp-cache-go nil datas)))
       (def sp-cache-go
         (lam (acc datas) (case datas (nil acc)
           ((cons d rest) (case d ((data-decl dn ps cs) (sp-cache-go (cons (pair dn (compute-sp acc d)) acc) rest)))))))
       ```
       `new`: nothing; the seven lines go.
    8. `:758-761`, in `load-data`. `old`:
       ```
                     (let (s2 (sig-add-data s decl))                 ; visible to its own fields
                       (case (check-dctors s2 (params-ctx (ctx-nil) params) dn (sp-cache-of (sig-datas s2)) ctors)
                         ((bad! m) (ld-err m))
                         ((ok!)    (ld-ok s2))))))))))))
       ```
       `new`:
       ```
                     (let (s2 (sig-add-data s decl))                 ; visible to its own fields
                       (let (pl (pos-plan (sig-datas s2)))           ; E7: components and the table
                         (case (check-dctors s2 (params-ctx (ctx-nil) params) (pos-comp pl dn) (pos-table pl) ctors)
                           ((bad! m) (ld-err m))
                           ((ok!)    (ld-ok s2)))))))))))))
       ```
    9. `:776-787`, `grp-check`. `old`:
       ```
       (declare grp-check (-> Sig (List DataDecl) ChkR))
       (def grp-check
         (lam (s decls)
           (case decls
             (nil (ok!))
             ((cons d rest) (case d ((data-decl dn params ctors)
               (case (check-dparams s (ctx-nil) params)
                 ((bad! m) (bad! m))
                 ((ok!)
                   (case (check-dctors s (params-ctx (ctx-nil) params) dn (sp-cache-of (sig-datas s)) ctors)
                     ((bad! m) (bad! m))
                     ((ok!)    (grp-check s rest)))))))))))
       ```
       `new`:
       ```
       (declare grp-check-go (-> Sig PosPlan (List DataDecl) ChkR))
       (def grp-check-go
         (lam (s pl decls)
           (case decls
             (nil (ok!))
             ((cons d rest) (case d ((data-decl dn params ctors)
               (case (check-dparams s (ctx-nil) params)
                 ((bad! m) (bad! m))
                 ((ok!)
                   (case (check-dctors s (params-ctx (ctx-nil) params) (pos-comp pl dn) (pos-table pl) ctors)
                     ((bad! m) (bad! m))
                     ((ok!)    (grp-check-go s pl rest)))))))))))
       ; E7: the components and the table once per group, over every data of the
       ; signature: the group's members and the indexed porttypes loaded before it.
       (declare grp-check (-> Sig (List DataDecl) ChkR))
       (def grp-check (lam (s decls) (grp-check-go s (pos-plan (sig-datas s)) decls)))
       ```
  - Phase 12's fixtures, moved. Each old path is deleted and its text written at the new path
    with a header above it; the program text below the header is unchanged.
    - `tools/test/samples/punch/reject_positivity_the_annotation.prog` to
      `tools/test/samples/e7_reject_positivity_the_annotation.prog`, header:
      ```
      ; E7 (checker-core/CK14): MUST NOT LOAD. A field type written under `the`, Bad to the
      ; left of an arrow in it. PRB-134, moved from punch/reject_positivity_the_annotation.prog.
      ; want: exit 1, `load: not strictly positive: f`
      ```
    - `tools/test/samples/punch/reject_positivity_the_in_param.prog` to
      `tools/test/samples/e7_reject_positivity_the_in_param.prog`, header:
      ```
      ; E7 (checker-core/CK14): MUST NOT LOAD. W's parameter reaches an arrow's left under
      ; `the`, so Bad nested through it is refused. PRB-134, moved from
      ; punch/reject_positivity_the_in_param.prog.
      ; want: exit 1, `load: not strictly positive: x`
      ```
    - `tools/test/samples/punch/runs_mutual_arrow_cycle_total_diverges.prog` to
      `tools/test/samples/e7_reject_mutual_arrow_cycle.prog`, header:
      ```
      ; E7 (checker-core/CK14): MUST NOT LOAD. PA holds (-> PB I64) and PB holds PA, one
      ; component, PB to the left of an arrow. PRB-16, moved from
      ; punch/runs_mutual_arrow_cycle_total_diverges.prog, which compiled and diverged.
      ; want: exit 1, `load: not strictly positive: f`
      ```
    - `prog/gate-test-floor.chiral:230-231`, the two PRB-134 `KNOWN_ACCEPT` rows, deleted.
      The closing run after `nil)` on `:238` falls from ten parentheses to eight at `HEAD`,
      and by two from step 0's count in any case.
  - Phase 81: `prog/gate-positivity.chiral`, new, a raw entry module on
    `lib/evidence/gate-judge.chiral` in `prog/gate-linear-record.chiral`'s form, its entry
    `gate-positivity-main`, its header listing §4's rows and mutants; `tools/test/positivity.sh`,
    new, its front end in `tools/test/linear-record.sh`'s form with `MOD` set to
    `surface/data.chiral` and no `compile-main` appended, since every row holds its own;
    §4's twenty-five sources under `tools/test/samples/e7/`. `tools/test/run-tests.sh` gains,
    after the last phase line,
    `run_phase 81 "strict positivity over each data's strongly connected component (E7)" positivity.sh`.
- **This is the one build step, and every piece rides in it.** Phase 12's two `KNOWN_ACCEPT`
  rows read red once the walk refuses their fixtures, and Phase 81's R rows read red on the
  base binary (§2, P1), so a split leaves the suite red between two commits.
- **Build, in `W`:** C1 from `W`'s `bin/chirality-bin` over
  `chirality_blob_file "lib:prog" prog/compiler.prog`, C2 from C1, each under
  `(ulimit -s unlimited; …)`, `[ -s ]` before every `cmp`; C3 and C4 only if needed, then
  stop. C1 builds C2 from a blob of 217 `data` forms, the first whole-compiler run of the scan
  and the table: a refusal there is a census mover in `lib/` and stops the build. Record each
  generation's wall time beside the base binary's; today's `grp-check` recomputes the cache
  per member, so a slower C2 is reported, not gated.
- **Check, with `CHIRALITY_COMPILE` naming the agreeing generation:** Phase 81 green, every
  row `ok`, M0's red set empty and MK1 to MK9's pinned (§4). Phase 12 green with the three
  moved fixtures as `reject` rows and two `KNOWN_ACCEPT` rows fewer. Phase 45 green with M1
  and M2 killed as before. The full suite matches step 0's baseline plus Phase 81. The check
  census moves only the predicted movers. `tools/test/registration.sh` green with
  `positivity.sh` dispatched; if its reach census moved, record it with `--record`
  (`registration.sh:31-33`), which appends to `records/census-readings.md`.
- **Promote, in `W`:** the agreeing generation to `W/bin/chirality-bin`; Phase 81, Phase 12,
  Phase 45 and the suite again with no `CHIRALITY_COMPILE`, green.
- **Land, in the shared tree.** `HEAD` has moved under commits in this tree (PRB-150), so the
  land reads `HEAD` once, tests that reading, and checks the commit after making it. The
  commit is built through a scratch index from `HEAD`'s tree and `W`'s blobs, never from the
  shared working tree and never through the shared index, which may hold another lane's
  staged entries. This is `E276`'s land (`E276-lets-inferred-type-does-not-SPEC.md:289-338`)
  with deletions added. `G` is `git -C /workspace/chirality`; `T` is a fresh scratch
  directory; `L` is the list of paths added or changed, `lib/surface/data.chiral`,
  `lib/module/loader.chiral`, `bin/chirality-bin`, `prog/gate-test-floor.chiral`,
  `prog/gate-positivity.chiral`, `tools/test/positivity.sh`, every file under
  `tools/test/samples/e7/`, the three `tools/test/samples/e7_reject_*.prog`,
  `tools/test/run-tests.sh`, and `records/census-readings.md` if `--record` wrote it; `D` is
  the three deleted punch paths.
  1. `H=$($G rev-parse HEAD)`. `$G symbolic-ref -q HEAD` prints `refs/heads/master`, and
     `$G merge-base --is-ancestor "$BASE" "$H"` holds. A detached `HEAD`, or an `$H` that does
     not descend from `$BASE`, stops the land: report both shas, keep `W`, commit nothing.
  2. `$G diff --quiet "$BASE" "$H" -- lib prog bin tools/test records/census-readings.md`
     holds, else the build is stale: remake `W` at `$H` and redo step 0 and step 1.
  3. For each path `F` in `L` and `D`: `$G diff --cached --quiet "$H" -- F` holds, and the
     shared tree's copy is equal to `$H`'s, absent for a new path, or, for
     `tools/test/run-tests.sh` and `records/census-readings.md` only, a text file carrying
     another lane's unstaged edit. Anything else stops the land: report the path, commit
     nothing.
  4. Build the commit. Each blob is `b=$($G hash-object -w "$W/F")`; each mode is the one
     `$G ls-tree "$H" -- F` prints, `100755` for `tools/test/positivity.sh` and `100644` for
     the other new paths.
     ```
     export GIT_INDEX_FILE="$T/index"
     $G read-tree "$H"
     $G update-index --add --cacheinfo "<mode>,<b>,<F>"     # once per F in L
     $G update-index --force-remove -- <F>                  # once per F in D
     tree=$($G write-tree)
     unset GIT_INDEX_FILE
     c=$($G commit-tree "$tree" -p "$H" -F "$T/msg")
     ```
     For each path check 3 found carrying a foreign edit, `$G diff "$H" "$c" -- F >"$T/F.patch"`
     and `$G apply --check "$T/F.patch"` against the shared tree; a patch that does not apply
     stops the land with nothing moved: report the path and its hunks.
  5. `$G update-ref -m "E7" refs/heads/master "$c" "$H"`. The old-value argument refuses the
     move if master is no longer `$H`; a refusal is reported with both shas and nothing else
     is written.
  6. Bring the shared tree to the commit, path by path, touching nothing outside `L` and `D`:
     the shared index takes `$G update-index --add --cacheinfo "<mode>,<b>,<F>"` for each `F`
     in `L` and `$G update-index --force-remove -- F` for each in `D`; a path of `L` that was
     clean or absent takes `W`'s copy, a path with a foreign edit takes `$G apply "$T/F.patch"`,
     and each path of `D` is removed from the shared tree.
  7. `$G rev-parse HEAD^` is `$H`, `$G rev-parse refs/heads/master` is `$G rev-parse HEAD`,
     `$G diff --quiet HEAD -- <the paths of L that were clean or absent> <the paths of D>`
     holds, and for each path with a foreign edit `$G diff HEAD -- F` shows only that lane's
     hunks. Any failure is reported with the commit's sha and master's; keep `W`, write
     nothing more.

  Then `git worktree remove "$W"`.
- **Size:** L. Compiler source: `data.chiral`'s section 144 lines to 335, 191 net, of which
  comments and blank lines are 53; `loader.chiral` 2 lines fewer (44 diff lines). Against
  design §6's about 150 net: the collector the edge scan needs (25 lines), `walk`'s seventeen
  named arms, `TjSt` threaded by hand, and the fixed point's count. The gate: about 250 lines
  of judge and 120 of front end, on Phase 45's (253 and 116), and 84 lines over twenty-five sources;
  three fixtures moved with 3 or 4 header lines each; 2 lines out of `gate-test-floor.chiral`;
  one line of `run-tests.sh`. One commit. Commit 1.

### Step 2: the tree reads the change
- **Target**, each edited in place, no line added, except `records/checker-core.md`:
  - `docs/elements/ledger.md:88`: `E7` from `flight` to `built`, Phase 81 named, its check
    rewritten to §4's rows and MK1 to MK9 with each red set as measured.
  - `docs/elements/catalog.md:101`: the state cell to `BUILT` with the new spans
    (`lib/surface/data.chiral:181-515`, `lib/module/loader.chiral:692-785`) and Phase 81.
  - `docs/arcs/checker-core-arc.md:214`, the roster row `checker-core/CK14`, `specced` to
    `built`, its `data.chiral` lines (`:259`, `:283`, `:323`) and its two `punch/` fixture
    paths re-cited to the lines step 1 left and the `e7_reject_*` paths; `:92` and `:511-516`, which cite `walk`, `compute-sp`, `mentions?` and their `_`
    arms at `HEAD`'s lines (design §6, hole 5), re-cited to the new lines and stating that
    neither walk has a `_` arm.
  - `docs/definitions/status-ledger.md:225` and `docs/definitions/bug-classes.md:83`: the
    mutual case and the `the` case refused, Phase 81 the gate that produces
    `jg-not-positive`, the PRB-134 fixtures at their new paths.
  - `records/lenses/problems.md`: PRB-16, PRB-134, PRB-159 and PRB-160, each `state:` to
    `FIXED` and its `owner:` line naming `E7` and Phase 81; PRB-134's `evidence:` line
    re-pointed to the two `e7_reject_*` paths, and PRB-16's to
    `e7_reject_mutual_arrow_cycle.prog`. The four rows' `about:` and `evidence:` lines cite
    `HEAD`'s code (`data.chiral:217`, `:247-294`, `:250`, `:270`, `:283`, `:284`;
    `loader.chiral:722-727`), which step 1 rewrites or deletes: each is re-cited to the lines
    step 1 left, the old line named as `$BASE`'s in a ⚑.
  - `docs/arcs/parts/memory-discipline-M8.md:422` and `docs/arcs/parts/enforcement-N70.md:286`:
    `tools/test/samples/_wip/flag1.prog:4` to `tools/test/samples/e7/a_buf.chiral:1`, each
    with a ⚑ note naming this element.
  - `records/checker-core.md`: a row appended at the end with the generations' sizes and wall
    times, the census's counts and movers, and the nine red sets.
- **Land:** step 1's land over these nine files as `L`, `D` empty, commit 1 in place of
  `$BASE`, with check 2 dropped and check 4's blobs built from `$H`'s versions: each file is
  `$G show "$H:F"` with this step's edit made to it in `T`, hashed from `T`. A foreign
  unstaged edit in any of them is admitted by check 3 and carried by check 4's patch, as
  `E276`'s step 2 does.
- **Size:** S, docs only. Commit 2.

**Totals:** three steps, two commits, one promotion. Compiler source about 190 net lines over
2 files against design §6's about 150; the gate about 450 lines against §6's 120 to 160, the
difference the front end and the nine mutants' table.

## 4. Conformance gate

- **Baseline:** the `gate-check` baseline saved in `W` at step 0. Phase 81 absent;
  `tools/test/positivity.sh`, `prog/gate-positivity.chiral` and `tools/test/samples/e7/`
  absent; Phase 12 green with nine `KNOWN_ACCEPT` rows, two of them PRB-134's. On the base
  binary R-m1 to R-m5, R-a1 to R-a3, R-s1, R-s4 and R-n1 check `OK`, which is PRB-16, PRB-134
  and PRB-159, and A-v1, A-v2, A-o1, A-o2 and A-n3c are refused, which is PRB-160 (§2, P1).
  Nothing in `tools/` or `prog/` produces `jg-not-positive` (`docs/definitions/bug-classes.md:83`).
- **Expected:** Phase 81 green on one line, every row `ok`, M0 empty, each mutant's red set as
  pinned. Phase 12 green with three `reject` rows more and two `KNOWN_ACCEPT` rows fewer.
  Every other phase as the baseline.
- **Named phase:** 81,
  `run_phase 81 "strict positivity over each data's strongly connected component (E7)" positivity.sh`.
- **Form:** every verdict is a row of `prog/gate-positivity.chiral`, built by `judge_build`
  with the promoted binary and run as the front end's last command (`records/author-calls.md:545`,
  `:546`). Its import closure holds no `surface/` or `module/` module. The front end resolves
  each row source into a blob over `lib:prog` with nothing appended, builds the nine mutant
  compilers, and hands the judge `cc`, `fx <row> <blob>`, `mode full` and
  `mut <label> <compiler> <base-src> <mut-src>` lines, as Phase 45's does
  (`tools/test/linear-record.sh:70-106`). The judge compiles each blob with each compiler as a
  child through `gj-run` and reads exit, stderr and the output's size. Only R-m5 and A-o1
  import `prelude/prelude`, which no mutant edits, so one blob serves every compiler. A row
  reads red when its verdict differs from the pinned one: an R row that compiles, or whose
  stderr lacks its field's line; an A row that is refused.
- **The row sources.** Each file under `tools/test/samples/e7/` is the text below followed by
  the line `(def compile-main (=> I64 I64) (lam (n) 0))`, except R-s4, whose last line is its
  own `(def compile-main (=> I64 I64) (lam (n) (sa (mkx (swap (leaf sa))))))`. A refusal is
  the data group's, before any def, so R-s4's divergent `compile-main` is checked and never
  run. Fields are named so that each R row's needle names the field that refuses.

| row | file | text, less the last line | route (design probe) | verdict |
|---|---|---|---|---|
| R-c1 | `r_c1.chiral` | `(data C () (mk-c (h (-> C I64))))` | the direct case, kept (c1) | refused, exit 1, no output, stderr holds `load: not strictly positive: h` |
| R-m1 | `r_m1.chiral` | `(data N1 () (mk1 (f (-> N2 I64))))`<br>`(data N2 () (mk2 (g N1)))` | a nullary two-member cycle (m1, PRB-16) | refused, exit 1, no output, stderr holds `load: not strictly positive: f` |
| R-m2 | `r_m2.chiral` | `(data N2 () (mk2 (g N1)))`<br>`(data N1 () (mk1 (f (-> N2 I64))))` | the same, declared the other way (m2) | refused, exit 1, no output, stderr holds `load: not strictly positive: f` |
| R-m3 | `r_m3.chiral` | `(data A () (mk-a (f (-> (B I64) I64))))`<br>`(data B ((T (type 0))) (mk-b (g A) (t T)))` | the sibling parametric (m3) | refused, exit 1, no output, stderr holds `load: not strictly positive: f` |
| R-m4 | `r_m4.chiral` | `(data A () (mk-a (f (-> B I64))))`<br>`(data B () (mk-b (g C)))`<br>`(data C () (mk-c (h A)))` | a three-member cycle (m4) | refused, exit 1, no output, stderr holds `load: not strictly positive: f` |
| R-m5 | `r_m5.chiral` | `(import "prelude/prelude")`<br>`(data A () (mk-a (f (List (-> B I64)))))`<br>`(data B () (mk-b (g A)))` | a member under a container's arrow (m5) | refused, exit 1, no output, stderr holds `load: not strictly positive: f` |
| R-a1 | `r_a1.chiral` | `(data Bad () (mk (f (the (type 0) (-> Bad I64)))))` | under `the`, self (a1, PRB-134) | refused, exit 1, no output, stderr holds `load: not strictly positive: f` |
| R-a2 | `r_a2.chiral` | `(data W ((A (type 0))) (w (f (the (type 0) (-> A I64)))))`<br>`(data Bad () (mk (x (W Bad))))` | under `the`, through a parameter (a2, PRB-134) | refused, exit 1, no output, stderr holds `load: not strictly positive: x` |
| R-a3 | `r_a3.chiral` | `(data A () (mk-a (f (the (type 0) (-> B I64)))))`<br>`(data B () (mk-b (g A)))` | under `the` and mutual at once (a3) | refused, exit 1, no output, stderr holds `load: not strictly positive: f` |
| R-s1 | `r_s1.chiral` | `(data T ((a (type 0)) (b (type 0))) (leaf (g (-> a I64))) (swap (f (T b a))))`<br>`(data X () (mkx (x (T I64 X))))` | a parameter negative through a swapped self-occurrence (s1, PRB-159) | refused, exit 1, no output, stderr holds `load: not strictly positive: x` |
| R-s4 | `r_s4.chiral` | `(data T ((a (type 0)) (b (type 0))) (leaf (g (-> a I64))) (swap (f (T b a))))`<br>`(data X () (mkx (x (T I64 X))))`<br>`(def sa (-> X I64) (lam (v) (case v ((mkx t) (case t ((swap u) (case u ((leaf g) (g v)) ((swap w) 0))) ((leaf h) 0))))))` | s1 with the closed divergent term (s4) | refused, exit 1, no output, stderr holds `load: not strictly positive: x` |
| R-n1 | `r_n1.chiral` | `(data A () (mk (f (B A))))`<br>`(data B ((T (type 0))) (mb (t T) (a A)))` | a sibling applied with a member in its arguments (n1) | refused, exit 1, no output, stderr holds `load: not strictly positive: f` |
| R-n2 | `r_n2.chiral` | `(data A ((a (type 0))) (mk (x (B a))))`<br>`(data B ((t (type 0))) (mb (g (-> t I64)) (y (A t))))`<br>`(data X () (mkx (k (A X))))` | a sibling's parameter negative, two rounds (n2) | refused, exit 1, no output, stderr holds `load: not strictly positive: k` |
| R-n3 | `r_n3.chiral` | `(data A ((a (type 0))) (mk (x (B a))))`<br>`(data B ((b (type 0))) (mb (y (C b))))`<br>`(data C ((c (type 0))) (mc (g (-> c I64)) (z (A c))))`<br>`(data X () (mkx (k (A X))))` | a three-member chain, three rounds (n3) | refused, exit 1, no output, stderr holds `load: not strictly positive: k` |
| A-c2 | `a_c2.chiral` | `(data A () (a-nil) (a-cons (x B)))`<br>`(data B () (mk-b (f (-> I64 A))))` | a positive mutual pair (c2) | compiled, exit 0, output non-empty |
| A-c3 | `a_c3.chiral` | `(data T () (node (kids F)))`<br>`(data F () (f-nil) (f-cons (t T) (r F)))` | a positive mutual pair through a list shape (c3) | compiled, exit 0, output non-empty |
| A-c4 | `a_c4.chiral` | `(data A () (mk-a (f (-> B I64))))`<br>`(data B () (mk-b (n I64)))` | a negative occurrence of a non-member (c4); the group target would refuse it | compiled, exit 0, output non-empty |
| A-a4 | `a_a4.chiral` | `(data A () (mk-a (f (the (type 0) (-> I64 A)))))` | under `the`, positive (a4) | compiled, exit 0, output non-empty |
| A-v1 | `a_v1.chiral` | `(data T ((a (type 0))) (tn) (tc (x a) (r (U a))))`<br>`(data U ((a (type 0))) (un) (uc (y a) (r (T a))))`<br>`(data X () (mkx (k (T X))))` | mutual containers, their fixed point (v1, PRB-160) | compiled, exit 0, output non-empty |
| A-v2 | `a_v2.chiral` | `(data U ((a (type 0))) (un) (uc (y a) (r (T a))))`<br>`(data T ((a (type 0))) (tn) (tc (x a) (r (U a))))`<br>`(data X () (mkx (k (T X))))` | the same, declared the other way (v2) | compiled, exit 0, output non-empty |
| A-o1 | `a_o1.chiral` | `(import "prelude/prelude")`<br>`(data Tree ((a (type 0))) (node (v a) (kids (List (Tree a)))))`<br>`(data X () (mkx (t (Tree X))))` | a rose tree over the prelude's `List` (o1, PRB-160) | compiled, exit 0, output non-empty |
| A-o2 | `a_o2.chiral` | `(data Box ((a (type 0))) (box (v a)))`<br>`(data Wrap ((a (type 0))) (wrap (b (Box a))))`<br>`(data X () (mkx (t (Wrap X))))` | a container that uses one declared before it (o2, PRB-160) | compiled, exit 0, output non-empty |
| A-o3 | `a_o3.chiral` | `(data Wrap ((a (type 0))) (wrap (b (Box a))))`<br>`(data Box ((a (type 0))) (box (v a)))`<br>`(data X () (mkx (t (Wrap X))))` | the same, declared after (o3) | compiled, exit 0, output non-empty |
| A-n3c | `a_n3c.chiral` | `(data A ((a (type 0))) (mk (x (B a))))`<br>`(data B ((b (type 0))) (mb (y (C b))))`<br>`(data C ((c (type 0))) (mc (g c) (z (A c))))`<br>`(data X () (mkx (k (A X))))` | n3 with `C` holding `c`, positive (n3c) | compiled, exit 0, output non-empty |
| A-buf | `a_buf.chiral` | `(data Buf () (buf (n I64)))` | a `Buf` with a constructor and no cycle, the sample M8 and N70 cite | compiled, exit 0, output non-empty |

**The mutants.** Each is a literal patch to `surface/data.chiral` in a scratch `lib/`, refused
unless its needle occurs once and the file changed (`tools/test/linear-record.sh:48-58`), and a
compiler built from `prog/compiler.prog` over that `lib/` by `$CC`, run over every row. A
refused edit hands in the base source as its own, which the judge reads red. The judge asserts
each mutant compiler differs from `cc` and its source from the base, runs M0 green on every
row, and pins each mutant's FULL red set. Each needle matched once in §3's text and each
patched text loads (§2, P4). The predictions are §2's P6 model and a reading of §3's code, not
a run of the compiler; the first green run records each set end to end, and a set that differs
from the prediction is reported with each row's cause before it is pinned. A mutant whose red
set is empty fails the phase. The front end builds the nine serially.

| mutant | needle | replacement | breaks | predicted red set |
|---|---|---|---|---|
| M0 | none | `cc` itself | nothing | empty |
| MK1 | `(true c) (false (pos-comp-in r dn))` | `(true (cons dn nil)) (false (pos-comp-in r dn))` | the target is the declaration's own name, today's (design MK1) | R-m1 to R-m5, R-a3, R-n1 |
| MK2 | `((pt-name ds) (case t ((t-tcon n as) (name-in n ds)) (_ false)))` | `((pt-name ds) (case t ((t-tcon n as) true) (_ false)))` | every data name a hit: the target is every data of the program, Shape C (design MK2) | A-c4, A-v1, A-v2, A-o1, A-o2, A-o3, A-n3c |
| MK3 | `(false (walk sig tgt depth tm))` | `(false (pos-ok))` | `the`'s term unwalked, today's `_` (design MK3) | R-a1, R-a2, R-a3 |
| MK4 | `(cons (pair dn (compute-sp tbl d)) (sp-round r tbl base))` | `(cons (pair dn (compute-sp (cons (pair dn (sp-yeses (llen Term ps))) tbl) d)) (sp-round r tbl base))` | each member measured with itself assumed positive at every index, today's `sp-in` (design MK4) | R-s1, R-s4 |
| MK5 | `(false (sp-fix ms k nxt base))` | `(false nxt)` | one round from the seed: every member assumed positive at every index, the naive extension (design MK5) | R-n2, R-n3, R-s1, R-s4 |
| MK6 | `((tj-st n stk ix lo out) (scc-rev out nil))` | `((tj-st n stk ix lo out) out)` | components measured before the containers they name, which read absent (design MK6, its order half) | A-o1, A-o2, A-o3 |
| MK7 | `(false (sp-fix ms k nxt base))` | `(false (sp-round ms nxt base))` | the iteration capped at two rounds (design §7, carried item 4) | R-n3 |
| MK8 | `((t-ann tm ty)      (refs-of tm (refs-of ty acc)))` | `((t-ann tm ty)      acc)` | an edge scan narrower than `mentions?`, blind under `the` (design §7, carried item 1) | R-a3 |
| MK9 | `(true (cons (sp-yes) (sp-yeses (- k 1))))` | `(true (cons (sp-no) (sp-yeses (- k 1))))` | the table seeded negative, the least fixed point (design MK6, its no-iteration half; §7, *The fixed point's direction*) | A-v1, A-v2, A-o1, A-n3c |

MK5 and MK7 share a needle; each is its own scratch `lib/`. No mutant reddens R-c1, A-c2,
A-c3, A-a4 or A-buf: R-c1 is refused by the direct case every patch keeps, and the four admits
hold no parameter, no `the` over a member and no negative occurrence of any data. The design's
MK6, entries in `sig-datas` order with no iteration, is two defects at once, and one needle
cannot carry both: MK6 here is its order half and MK9 its seed half, and their union, A-v1,
A-v2, A-o1, A-o2, A-o3 and A-n3c, is the design's A-v1, A-o1 and A-o2 widened by the rows this
SPEC adds. MK8 and MK9 are not in the design's packet; MK7 and R-n3 with A-n3c are its audit's.
Under MK2 the prelude still loads: of its data only `List` names a data, `(List A)`, whose
argument mentions none.

- **Done when:** Phase 81 is green with M0 empty and MK1 to MK9 pinned, each red set as
  predicted or reported; Phase 12 green with the three moved fixtures read as `reject` rows;
  the check census moves only the predicted movers; the registration witness is green; and the
  suite otherwise matches the step 0 baseline, under the candidate and again under the
  promoted binary.

## 5. Residue and links

- **Deliberately unbuilt:**
  - A sibling applied with a member in its arguments admitted by polarity per argument
    (n1, design Shape B): a later row with a measured consumer; the tree holds none.
  - A large type in the small universe: PRB-163, `checker-core/CK46`.
  - `CK16`'s cell (`docs/arcs/checker-core-arc.md:216`) and its stale citations: the
    `revisit` on `checker-core/CK16` (RESCOPE) the design names (§5 question 1); `E79` stays
    `built`.
  - The two banks that place positivity with the on-demand pillars,
    `docs/banks/effect-and-alarm.md:228-231` and `docs/banks/profile.md:181-183`, ⚑-marked by
    the design's commit: a `doc-audit` of each.
  - The prior-art sources unpinned in §2: a `research` run, an `FD` row each.
  - A `Term` arm holding a `Term` added by another lane after this lands: its reach in
    `mentions?`, `walk` and `refs-of` is that lane's design question (step 0).
- **Follow-on:**
  - `E278`'s step 0 checks `tools/test/samples/punch/reject_positivity_the_annotation.prog`
    and `reject_positivity_the_in_param.prog` by path
    (`E278-stuck-case-own-neutral-unresolved-SPEC.md:230-231`); after this lands they are
    `tools/test/samples/e7_reject_positivity_the_annotation.prog` and
    `e7_reject_positivity_the_in_param.prog`, and `E278` re-takes them at its step 0. `E279`
    builds with it.
  - `E269`'s step 0 retargets Phase 12's MK to `reject_positivity_the_annotation.prog`, then
    to `reject_positivity_the_in_param.prog`, else stops
    (`E269-default-arm-SPEC.md:125-127`). After this lands both are gone from `punch/`, so
    `E269` stops there until its SPEC names a third base.
  - `E260` (`t-pi`'s fifth field, `E260-closure-linear-SPEC.md:223`, `:243`) and `E245`
    (`t-bits`, `E245-spelled-width-family-bits-n-SPEC.md:154`): their site lists predate
    `refs-of` and the named arms of `walk` and `mentions?`; whichever lands after this adds the
    slot or the arm in all three.
  - `E275`, `E276` and `E277` share no `lib/` file with this element and are unaffected by it.
  - Step 1 moves `loader.chiral`'s lines below `:720`: 7 up from `:728` to `:761`, 6 from
    `:762` to `:787`, 2 after. Of the audited SPECs, `E260` cites two of them (`:738`, `:746`,
    in `E242`'s block) and re-takes its targets at its step 0; every other `loader.chiral`
    citation under `docs/elements/specs/` is above `:721`, where no line moves (`E271`'s
    `:698`, `check-dfields`' `infer`, keeps its text).
  - `E260`, `E269` and `E271` each remove a row of Phase 12's `KNOWN_ACCEPT` list and a
    parenthesis of its closing run. `E271`'s step 0 re-takes the list if `E260` or `E269`
    landed (`E271-refine-empty-SPEC.md:125-128`) and does not name this element; each of the
    three re-takes it after this lands, nine rows having become seven.
- **Related:** [[arcs/checker-core-arc]], [[arcs/parts/checker-core-CK14]], `E79`, `E242`,
  `E245`, `E260`, `E269`, `E275`, `E276`, `E277`, `E278`, `E279`, `checker-core/CK16`,
  `checker-core/CK42`, `checker-core/CK46`, [[records/checker-core]] CK-13,
  `records/lenses/problems.md` PRB-16, PRB-134, PRB-150, PRB-156, PRB-159, PRB-160, PRB-163,
  [[records/findings]] FD-152, `docs/definitions/bug-classes.md:83`,
  `docs/elements/specs/E07-strict-positivity-SPEC.md` (superseded).

## 6. SPEC audit, 2026-11-08

Read against the bundle (`tools/pack/pack.py E7 --audit spec`) and `HEAD` `a30f04b2`, every
file by `git show HEAD:`. Between this SPEC's read base `5637b167` and `a30f04b2` nothing
under `lib/`, `prog/`, `bin/` or `tools/` changed but `tools/pack/pack.py`; `bin/chirality-bin`
hashes `17a6769dc042`. Probes ran that binary over a `git archive` of `HEAD`, kept outside the
tree, each one `bin/chirality check` under `timeout 20` and a 700 MB resident watchdog. No
program was run and no compiler was built.

**Verdict: PASS.** No FLAG.

- **Citation truth.** Opened at `HEAD`: `data.chiral:54-68`, `:116`, `:181`, `:188`,
  `:191-195`, `:204-218`, `:214`, `:248-250`, `:266`, `:283`, `:310-315`, `:324`, the file's
  last line; `syntax.chiral:19`, `:22-39` (17 arms); `parse.chiral:788-795`, `:791`;
  `pool.port:13`; `prelude.chiral:182`; `loader.chiral:692-727`, `:749-761`, `:776-796`,
  `:807`; `linear-record.sh:48-58`, `:70-109`; `diag.sh:252`; `author-calls.md:545`, `:546`;
  `run-tests.sh:184-188`, `:359`; `test-floor.sh:43-44`; `gate-test-floor.chiral:25-32`,
  `:230-231`, `:238` (ten after `nil)`), `:463`; `e168_reject_cap_drop.prog:13`; `E269`'s
  `:58`, `:125-127`; `E260`'s `:223`, `:243`; `E245`'s `:154`; `E275`'s `:55`; `E277`'s `:59`;
  `E278`'s `:222-231`; `E276`'s `:289-338`; `M8.md:422`; `N70.md:286`; `flag1.prog:3-4`;
  `findings.md:5083-5085`; `working-discipline.md:15-72`; `registration.sh:31-33`; step 2's
  `ledger.md:88`, `catalog.md:101`, the arc's `:92`, `:214`, `:216`, `:511-516`,
  `status-ledger.md:225`, `bug-classes.md:83` (unmoved by `a30f04b2`'s in-place edits), the
  banks' `:228-231` and `:181-183`. The compiler blob holds 217 `data` and 8 `porttype` forms;
  `findings.md` returns 0 for the five prior-art terms. Size arithmetic holds: 144 to 335
  lines, 53 comment or blank; `loader.chiral` 811 to 809, 44 diff lines. FIXes: the phase
  row named `E84`'s SPEC untracked and omitted `E285`'s 82; two pointers into the session
  scratchpad, which no reader can open, now say the probes are kept outside the tree.
- **Code-forces honesty.** §3's two blocks, extracted from this file and applied to `HEAD`'s
  `data.chiral` (`:181-324` replaced) and `loader.chiral` (each of the nine `old` texts
  matched once), load: a root importing `surface/syntax` and `surface/data`, and one
  importing `module/loader`, each `OK`; the same roots on `HEAD`'s `lib` `OK`. CTL1 to CTL5
  re-run: CTL1, CTL3, CTL4 `load: non-exhaustive case`, CTL2, CTL5 `load: type mismatch`, as
  P5. `load-data-group` is reached once per program (`parse.chiral:1533`,
  `load-batch.chiral:112`), so `pos-plan` runs once over every data and the indexed porttypes'
  `load-data` once each. Every carried item of the design's audit is met in §2.
- **The fixed point.** `compute-sp` is monotone in the table: `walk-args` reads `sp-in` only
  to admit, a `false` answering `pos-bad` and a `true` walking on, so a falling entry can only
  turn `pos-ok` to `pos-bad`. Seeded `sp-yes`, each Jacobi round is pointwise at or below the
  last, so an equal count over the component's first `k` entries is an equal table
  (`sp-seed` and `sp-round` both put the members first, in `sp-members`' order), the stop is
  the greatest fixed point, and it comes within (parameters + 1) rounds. A member's own
  self-occurrence reads the table, not `under`'s assumption (PRB-159). Tarjan's emission is
  reverse topological whatever the start, so `scc-rev` puts every container a component
  names before it, and every non-member a field names is in an earlier component: an edge
  from a member to it would put it in an earlier or the same component.
- **Plan sizing.** Step 1 is one commit and says why nothing splits. FIXes: step 0 counted
  no closing run, and `E260`, `E269` and `E271` each remove a row of the same list, so step 0
  now re-takes `:238` and step 1 takes two from whatever it counts; step 2 left the arc's
  `:214` citing `HEAD`'s walk lines and the `punch/` paths, and PRB-16's and the four rows'
  `about:`/`evidence:` lines citing rewritten code; step 2 holds nine files, not eleven.
  The land is `E276`'s with `D` added: `--force-remove` in the scratch index and the shared
  one, `D` held to `$H`'s copy by check 3, `git diff --quiet HEAD -- <D>` in check 7. The
  foreign edit in `run-tests.sh` (`run_phase 46` after `:409`) and step 1's line after
  `:415` are separate hunks.
- **Gate soundness.** The 25 row sources, built from §4's table, check on `HEAD`'s binary as
  P1: R-c1 `… h`, R-n2 and R-n3 `… k`, A-n3c, A-v1, A-v2 `… k`, A-o1 and A-o2 `… t`, the other
  sixteen `OK`. Each of the nine needles matches once (`grep -cF`, one line each) in §3's
  text, and each patched text loads under `module/loader`. The red sets were re-derived
  without the SPEC's model, from a transcription of §3's code over the rows with the prelude's
  eight data where a row imports it: M0 refuses every R row at its pinned field and admits
  every A row, and MK1 to MK9 give exactly §4's sets. Two refusals move field and stay red as
  A rows: under MK2 and MK9, A-o1 refuses at `kids`, `Tree` itself, not at `t`. Under MK2
  every R row keeps its field (`nested` in place of `arrow` or `nonpos`), and MK2's prelude
  loads. MK7 alone reddens R-n3, the only row whose table moves at round 3. A mutant
  compiler only checks R-s4; under MK4 and MK5 it compiles it, as the base binary does today.
  Phase 12 after the moves: the three files land under `find tools/test/samples -name
  '*_reject_*.prog'`, outside `punch/reject_*`, outside Phase 7's `lib` and `prog`; Phase 44
  globs `tools/test/samples/*.prog` and reads the three as live roots for user naming only;
  no judge pins a count of reject or known-accept rows.
- **Residue.** Every `E#` named is minted. The prior-art sources owed to a `research` run
  stand as owed.

**Holes, each owed a row.** `E269`'s MK fallback names only the two PRB-134 fixtures, which
this element refuses and moves, so `E269` stops at its step 0 once this lands and owes a
revisit naming a base still accepted (`E269-default-arm-SPEC.md:125-127`). `E260`, `E269` and
`E271` each count nine `KNOWN_ACCEPT` rows and a closing run of ten, and none names this
element; whichever builds after it finds seven. `records/findings.md:5069` (FD-152 row 17)
names `runs_mutual_arrow_cycle_total_diverges` by basename, which the move retires. The
design's `:119`, `:126` and `:265-272` keep the `punch/` paths as its record.

**Next:** implement `E7` from this SPEC, step 0 first, before `E275`.
