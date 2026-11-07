---
row: checker-core/CK14
arc: checker-core
title: strict positivity over each declaration's strongly connected component, the variance cache a fixed point per component, and a field under `the` walked
kind: law
origin: connect
req: 1, 3, 5
status: audited
updated: 2026-11-07
---

# checker-core/CK14: strict positivity over each declaration's strongly connected component

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

The row already carries `E7`, reopened to `open` by `records/checker-core.md` CK-13 with no
design file behind it. This run designs the reopened scope; §6 re-scopes the minted rows and
draws no new number.

Measured at `HEAD` `1c901ab2`. `lib/surface/data.chiral`, `lib/module/loader.chiral`,
`lib/module/load-batch.chiral` and `bin/chirality-bin` are unchanged since `598eb52a`, where
CK-13 measured (`git log 598eb52a..HEAD` over the four paths is empty). Every `lib/` line is
read with `git show HEAD:`. `bin/chirality-bin` is sha256 `17a6769d…`, the binary CK-13 and
`CK42`'s audit probed. Each probe is one `bin/chirality check` of a small source over a `git
archive` of `bin`, `lib` and `prog` in
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/ck14d/`,
under `timeout 20` and a 600 MB resident watchdog, verdict only, nothing run. CK-13's probes
are in `/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/ck14r/p/`;
nine of them were re-run at `HEAD` as `ck14d/p/r_*` with the same verdicts.

## 1. The obligation

- **The row:** a data declaration loads only if every occurrence of every member of its
  strongly connected component, in every field of every constructor, is strictly positive.
  A field type written under `the` is walked like any other. A parameter's recorded variance
  is the greatest fixed point over its component, computed with every container it uses
  already final, so nesting through a container is judged by what the container does with
  that parameter, whatever the declaration order. The refusal is read by an assertion.
- **Serves:** requirement 3 of [[arcs/checker-core-arc]], "A rule the tree records as refusing
  refuses every case it claims to refuse" (`docs/arcs/checker-core-arc.md:155`); requirement 1,
  "Every refusal a rule of this arc can produce is read by an assertion" (`:142`); and, through
  `CK16`'s fold (§5 question 1), requirement 5, "Every state claim over one of this arc's
  elements names code that says what the claim says" (`:169`), whose measured failure includes
  `docs/elements/catalog.md:109`.
- **Goal:** [[goals/self-hosting]] conditions 4 and 5, through the arc
  (`docs/arcs/checker-core-arc.md` header); [[goals/enforcement]] through
  `docs/definitions/bug-classes.md:83`, *unsound recursive data*, whose owner cell names
  `checker-core/CK14` (`E7`) and `CK16` (`E79`).

## 2. What the tree holds

- **Bank:** none refracts the judgment. The arc says so (`docs/arcs/checker-core-arc.md:68`,
  "No bank holds a refraction of the judgment itself") and [[banks/INDEX]] lists no checker
  bank. Two banks name positivity in passing, `docs/banks/effect-and-alarm.md:228-231` and
  `docs/banks/profile.md:181-183`, both as a totality pillar that classifies and enforces only
  on demand. That is stale for positivity: `loader.chiral:702-703` refuses at every load, and
  probe `c1` refuses with no profile clause (hole 4 in §6); this design's commit marks both with a ⚑.
- **Position sweep:** none. This is a checker rule over a program's own declarations, and no
  primitive here builds, formats, parses, frees, indexes or crosses.

| what exists | where | rung | reached by |
|---|---|---|---|
| the port's own note, *Single-under (mutual-group frozenset -> E79 assembly, decision #3)* | `lib/surface/data.chiral:181-186` | | |
| the target: `PTarget` is `pt-name (d Str)` or `pt-var (idx I64)`; `hit?` matches a `t-tcon` spelled `d` | `data.chiral:188`, `:191-195` | IMPLEMENTED | `walk`, `mentions?` |
| `mentions?` over every `Term` arm with binders raising depth; it looks inside `t-ann` (`:217`); its `_` answers false for var, type, global, prim, primty, lit, and also `t-refine` and `t-row` | `data.chiral:204-218` | IMPLEMENTED | `walk`'s arms |
| `walk`: a head hit refuses only when its own args mention the target; the `t-pi` arm refuses when the domain or the seat row mentions the target; `app`, `lam`, `let`, `con`, `case` refuse on any mention; **the `_` arm takes `t-ann`** and answers ok | `data.chiral:259-283` | ENFORCED for the direct case only | `check-dfields` |
| `walk-args`: an argument that mentions the target passes only through a parameter `sp-in` reports positive, and then is walked | `data.chiral:284-295` | IMPLEMENTED | `walk` |
| `sp-in`: one `under` name; **the declaration under analysis is assumed positive in every parameter at every index** (`(str= con under) → true`) | `data.chiral:248-250` | IMPLEMENTED | `walk-args` |
| `compute-sp`: each parameter measured by the same walk with a `pt-var` target | `data.chiral:297-324` | IMPLEMENTED | `sp-cache-go` |
| `sp-cache-of`, built over `sig-datas`, which is newest first (`sig-add-data` conses, `loader.chiral:95-96`), so each entry is computed seeing only the data declared after it | `lib/module/loader.chiral:722-727` | IMPLEMENTED | `load-data`, `grp-check` |
| the walk's one call: `(walk spc dn (pt-name dn) 0 fty)`, the reason string discarded, refused as `jg-not-positive` | `loader.chiral:702-703`; arm `lib/typing/diag.chiral:116`, render `:471` | | `check-dctors` |
| the single-declaration load | `loader.chiral:749-761` | IMPLEMENTED | `load-items` (`:807`) |
| the group: `grp-add` installs every member (`:767-775`), E242's `grp-register` (`:741-747`), `grp-check` re-runs the one-name walk per member with `sp-cache-of` recomputed per member (`:776-787`), `load-data-group` (`:788-796`) | `loader.chiral:741-796` | IMPLEMENTED | `load-batch.chiral:112`, `lib/surface/parse.chiral:1533` |
| **the group is every `data` form of the program** | `collect-data`, `parse.chiral:1427-1431`; `load-batch.chiral:107-112`; `parse.chiral:1529-1533` | | |
| the SCC scan: absent. `git grep -i -E 'scc\|tarjan\|strongly\|topo-?sort\|kosaraju'` over `lib` and `prog` hits only a comment at `lib/typing/row-infer.chiral:12` | | absent | |
| the reference the port came from: `under` was the group's frozenset, and a recursive occurrence in a group sibling's type arguments was refused as non-uniform (`data.py:388-391`, evicted) | `docs/elements/specs/E07-strict-positivity-SPEC.md:56-61`, decision 3 at `:72` | SPEC, audited | |
| `E79`'s claim: "unit SCC scan + group install-then-judge (positivity × every member, variance fixpoint, group linear kinds)", and "No file in the tree is named for the group pass itself" | `docs/elements/catalog.md:109` | | |
| `CK16`: `built`, the scan half absent, "no example and no SPEC"; no part file exists (`git ls-tree HEAD docs/arcs/parts/` has no `checker-core-CK16.md`) | `docs/arcs/checker-core-arc.md:216` | | |
| assertion: none. `git grep` for `not strictly positive` or `jg-not-positive` under `tools/test`, `lib`, `prog` finds the loader, `diag.chiral` and a `sed` line in `tools/test/arity.sh:567` | | absent | |
| the two PRB-134 fixtures are punch `KNOWN_ACCEPT` rows, red the day they are refused | `prog/gate-test-floor.chiral:29-32`, `:230-231`; `tools/test/test-floor.sh:18`, `:44` | | Phase 12 |
| ledger | `docs/elements/ledger.md:88` E7 `built`, `:94` E79 `built`; `docs/definitions/status-ledger.md:225` | IMPLEMENTED | |

**Probes.** CK-13's, at `598eb52a` with the same binary; those marked † re-run at `HEAD`:

| probe | source, in short | verdict |
|---|---|---|
| c1 † | `(data C () (mk-c (h (-> C I64))))` | refused, `not strictly positive: h` |
| m1 †, m2 | `N1` holds `(-> N2 I64)`, `N2` holds `N1`, either order | `OK` |
| m3 † | the sibling parametric, `(-> (B I64) I64)` | `OK` |
| m4 † | a three-member cycle A to B to C to A | `OK` |
| m5 † | `(List (-> B I64))` | `OK` |
| m6 † | `(-> (B A) I64)`, `A` written in the domain | refused |
| c2 †, c3 † | two positive mutual pairs | `OK` |
| c4 † | `(-> B I64)` where `B` does not refer back | `OK` |
| v3, v3b, v3c | `CK42`'s: v3 `OK`, v3b killed by the watchdog, v3c `OK` | |
| g1, g2 | a field naming a type-valued def | refused, `data-group: unknown name F` |

New, in `ck14d/p/`:

| probe | source, in short | verdict | reads |
|---|---|---|---|
| a1 | `(data Bad () (mk (f (the (type 0) (-> Bad I64)))))` | `OK` | PRB-134 |
| a2 | `W` holds `(the (type 0) (-> A I64))`; `Bad` holds `(W Bad)` | `OK` | PRB-134 |
| a3 | `A` holds `(the (type 0) (-> B I64))`; `B` holds `A` | `OK` | both misses at once |
| a4 | `(the (type 0) (-> I64 A))`, positive | `OK` | admit control |
| s1 | `(data T ((a (type 0)) (b (type 0))) (leaf (g (-> a I64))) (swap (f (T b a))))`; `X` holds `(T I64 X)` | `OK` | **unsound**: `T I64 X` holds `T X I64`, which holds `(-> X I64)` |
| s2 | the same `T`; `X` holds `(T X I64)` | refused | control |
| s3 | `T` alone | `OK` | `T` itself is positive |
| s4 | s1 with `sa : X -> I64` taking `mkx`, `swap`, `leaf g` to `(g v)`, and `main` = `(sa (mkx (swap (leaf sa))))` | `OK` | a closed divergent term checks |
| v1, v2 | positive mutual containers `T a = tn \| tc a (U a)`, `U a = un \| uc a (T a)`; `X` holds `(T X)`, either order | refused | a false refusal: no fixed point |
| o1 | `Tree a` holds `(List (Tree a))`; `X` holds `(Tree X)` | refused | a false refusal: `List` is declared earlier |
| o2 | `Box`, then `Wrap a` holding `(Box a)`, then `X` holding `(Wrap X)` | refused | order |
| o3 | the same with `Box` after `Wrap` | `OK` | order |
| n1 | `A` holds `(B A)`; `B T` holds `T` and `A` | `OK` | a sibling applied to a member |
| n2 | `A a` holds `(B a)`; `B t` holds `(-> t I64)` and `(A t)`; `X` holds `(A X)` | refused | control for §4 Shape A's pitfall |
| f1 | `(refine (-> Bad I64) (> 0))` as a field | refused, `scaffold refinements are over I64 only` | `t-refine` is closed |
| t1 | `tools/test/samples/_wip/flag1-direct.prog` | refused, `op` | control |
| t2, t3 | `flag1.prog`, `punch/runs_mutual_arrow_cycle_total_diverges.prog` | `OK` | both refuse after the build |

**Census.** CK-13's s-expression scan
(`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/ck14scripts/census.py`)
re-run over the `HEAD` archive: 886 `data` declarations in 694 `.chiral`, `.prog` and `.port`
files under `lib/`, `prog/` and `tools/test/`; 14 per-file mutual components and 12 global by
name, the largest 8; **0 refusals in `lib/` and `prog/`**, 2 in `tools/test/`
(`tools/test/samples/_wip/flag1.prog:3`, `tools/test/samples/punch/runs_mutual_arrow_cycle_total_diverges.prog:3`).
The components in `lib/` and `prog/`: `NArm NCore` (`lib/lowering/lowspec.chiral`), `Block
Branch TalTerm` (`lib/lowering/tal/ssa.chiral`), `LCArm LCore`
(`lib/lowering/upper/lower.chiral`), `CArm CAtom CEnt Core` and the eight-member `Surf`
component (`lib/surface/surface.chiral`), `KArm REnt RfAtom Seat Term`
(`lib/surface/syntax.chiral`), `Clos VEnt VSeat Value` (`lib/typing/kernel.chiral`), `TotArm
TotTerm` (`lib/typing/totality.chiral`), `ShField Shape` (`prog/prapanca/core/flow.chiral`).
Four variants, scripts in `ck14d/scripts/`:

- the target the whole component, the declaration included (`census_full.py`): still 0 in
  `lib/` and `prog/`. The one extra global hit is `flag1-direct.prog`'s direct field, refused
  today and merged into a component only by name. So the sibling-nested refusal (§5 question 3)
  refuses nothing in the tree;
- the target every data name of the file, a lower bound on the program's group
  (`census_group.py`): `lib/lowering/tal/spec.chiral:46`, `SpecEntry`'s `(sem (-> MState Obs))`,
  is refused, with 8 in `tools/test/` beside it;
- fields written with `the`: 2 in the tree, both punch fixtures (`census_self.py`);
- self occurrences whose arguments are not the declaration's parameters in order: 0 of 886
  (`census_nonuni.py`).

**Prior art.** Pinned: FD-152 rows 31 to 33 (`records/findings.md:5083-5085`): Coquand and
Paulin's inconsistency of a non-strictly positive inductive with Rocq's
`test-suite/failure/positivity.v` (`COQPOSV:11`), which carries no mutual case; Agda issue 8564,
a type-level function call hiding an occurrence, which is closed here because a field cannot
name a def (g1, g2) and `walk` refuses an application that mentions the target
(`data.chiral:272-274`); Agda issue 8565, a primitive in a mutual block, unprobed and outside
this row. A grep of `records/findings.md` for `positiv` and `agda` finds no source on mutual
positivity or on variance through a container. **Unpinned, queued as MO64:** Rocq's kernel
treating every name of a mutual block as a recursive occurrence, with nesting only through an
outer inductive's uniform parameters; Agda's occurrence graph over a mutual block, polarity per
argument solved as a fixed point. §5 leans on the first for the target set and the sibling
rule, and on the second for the variance fixed point. Both are stated from the design's own
reading and owe their pins.

## 3. The delta

1. **No component.** The walk's target is the declaration's own name (`loader.chiral:702`), and
   the group it runs in is the whole program (`parse.chiral:1427`). The right set lies between:
   the whole group refuses c4 and `SpecEntry.sem`, and the one name passes m1 to m5. The
   component of the reference graph is what is missing, and its scan is `CK16`'s absent half.
2. **One name throughout.** `hit?` and `sp-in` compare one string (`data.chiral:194`, `:250`).
   Both must test membership in the component.
3. **`t-ann` unwalked.** The `_` arm at `data.chiral:283` takes it (a1, a2, a3).
4. **The variance cache is wrong in two directions.** It admits: the self-assumption at every
   index lets a parameter that reaches a negative position through a swapped self-occurrence
   read positive (s1), and a divergent closed term checks (s4). It refuses: entries are
   computed in reverse declaration order, so a container that uses an earlier one reads
   non-positive (o1, o2 against o3), and mutual containers have no fixed point (v1, v2).
   `catalog.md:109` claims a "variance fixpoint". Extending `sp-in`'s self-assumption to the
   component as it stands would admit n2.
5. **No assertion reads the refusal**, and the two fixtures that should are carried as
   `KNOWN_ACCEPT` rows.
6. **State claims drift:** `catalog.md:109` on the group pass; the arc's `:92` and `:511-512`, which cite `walk`, `compute-sp` and `mentions?` one line early;
   and the arc's `:216`, which cites the group pass at `loader.chiral:581-601` and `parse.chiral:1446`, now `:767-796` and `:1533`. This design's commit
   corrected `bug-classes.md:83` (`loader.chiral:539` to `:702-703`) and the roster cell's `:258` and `:322` (now `:259`, `:323`), and marked the two banks in §2.

**Verdict:** a real delta. Items 1 and 2 are PRB-16, item 3 is PRB-134, item 4 is new.

## 4. The shapes

### Shape A: the component as the target, the variance a fixed point per component
- **Form:** a reference graph over the group, an edge from X to Y when a field type of X
  holds a `t-tcon` named Y. Its components come out of a Tarjan scan in reverse topological
  order. `PTarget`'s name arm carries the component's names. `hit?` tests membership. `sp-in`
  drops `under` and reads one table: entries for the members of the component being measured,
  and final entries for every earlier component. The table for a component is seeded all
  positive and recomputed until no entry changes; entries only fall, so it stops within
  (member parameters + 1) rounds. `walk` gains a `t-ann` arm and names every `Term` arm, with
  no `_`. The load computes components and table once per group, and `grp-check` keeps its
  source order and hands each member its component.
- **Costs:** about 150 net lines in two closure files (§6). The scan is new code. The group's
  variance is computed once per component, where `grp-check` recomputes `sp-cache-of` for
  every member today.
- **Forbids:** a negative occurrence of any component member (m1 to m5, a3); a sibling applied
  with a member in its arguments (n1), the reference's rule; nesting through a parameter that
  reaches a negative position by any path (s1, n2). It newly admits v1, v2, o1 and o2.

### Shape B: an occurrence graph with polarities
- **Form:** one graph over data names and (data, parameter) pairs, each edge labelled with the
  polarity of the occurrence that makes it. A declaration is refused when a cycle through it
  carries a non-strictly-positive edge. Variance is read off the same graph. This replaces
  `walk`, `walk-args` and `compute-sp`.
- **Costs:** a rewrite of the 144-line E7 section (`data.chiral:181-324`) and a polarity
  lattice, which E07's SPEC deferred until a contravariant container earns a seat (decision 1,
  `E07-strict-positivity-SPEC.md` §3). The refusal's reason comes from a path, so the
  diagnostic changes shape.
- **Forbids:** what A forbids, less n1, which it admits soundly.

### Shape C: the whole group as the target
- **Form:** `PTarget` carries every name of the group. No scan.
- **Costs:** the smallest diff.
- **Forbids:** every negative occurrence of any data type of the program. It refuses c4 and
  `lib/lowering/tal/spec.chiral:46`, so the compiler stops compiling itself. Excluded.

### Shape D: the one-name walk unfolding sibling definitions on demand
- **Form:** when the walk meets a sibling, it walks the sibling's fields with the same target
  and a visited set, as Rocq unfolds a nested inductive's constructors.
- **Costs:** the same reachability as A's scan, recomputed at each occurrence. `mentions?` in
  the `t-pi` arm must unfold too, or it never sees `A` behind `B`. Parameters have to be
  substituted into each unfolded field.
- **Forbids:** what A forbids. It leaves item 4 of §3 untouched.

### Within A: the variance part, smaller
- **Form:** keep the cache, make the self-assumption index-exact (a self-occurrence counts
  only at its own parameter's position as the bare parameter) and read a sibling as
  non-positive.
- **Costs:** a few lines. It closes s1 and n2. v1, v2, o1 and o2 stay refused, and
  `catalog.md:109`'s fixed point stays unbuilt.

## 5. The call

- **Chosen:** Shape A. It is the reference's own rule with the scan the port deferred
  (`E07-strict-positivity-SPEC.md:72`), it refuses nothing in `lib/` or `prog/`, it is the only
  shape that closes §3 item 4 in both directions, and its scan is the one `CK16` owes. B
  rewrites a working walk to admit n1, a shape the tree holds zero of. C breaks self-hosting.
  D repeats the scan per occurrence and leaves the cache. The smaller variance part is a
  stand-in for the fixed point `catalog.md:109` claims.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Does `CK16` (`E79`) fold into this element? | RESOLVED: its absent half does. The scan and the variance fixed point become `E7`'s; `E79` keeps install-then-judge and the group linear kinds, built. `CK16`'s row closes when `E7` lands, by a `revisit` on `CK16` (RESCOPE), which CK-13 already names as owed | the element-design rule, "Where two parts constrain each other, one element covers both" (§6 of the skill): the scan's output is the walk's target and the table's unit, and the scan alone refuses nothing. The arc states it as an edge against the order (`docs/arcs/checker-core-arc.md:133`, "neither element can be repaired inside its own boundary") and the row's own blocking condition calls it "the same work counted once" (`:214`). The built half does not constrain the walk: it installs names for forward reference and registers linear kinds before any field is judged (`loader.chiral:788-796`), and A changes only what `grp-check` passes to `check-dctors` |
| 2 | The component, or the group | RESOLVED: the component | c4 and `lib/lowering/tal/spec.chiral:46` (§2 census); CK-13 |
| 3 | A sibling applied with a member in its arguments (n1) | RESOLVED: refused, as `as a nested (non-uniform) type argument`, which `walk`'s head arm (`data.chiral:262-265`) yields once `hit?` tests membership | the reference refused it (`E07-strict-positivity-SPEC.md:59-61`, `:72`, `data.py:388-391`); census 0 in the tree under the full-component target. Admitting it soundly is Shape B's, and nothing in the tree asks for it |
| 4 | `t-ann` | RESOLVED: walk `tm` under the same target and depth; refuse when `ty` mentions the target, as `inside an annotation's type (variance unknown)` | `t-ann`'s fields are `(tm Term) (ty Term)` for `(the ty tm)` (`lib/surface/syntax.chiral:29`), so the field's type is `tm`. Refusing on a mention in `ty` is the convention of every non-former arm (`data.chiral:272-282`). Census: 2 fields in the tree, both punch fixtures |
| 5 | The variance: fixed point, or the smaller part | RESOLVED: the fixed point per component, components in dependency order | `catalog.md:109` claims it; s1, s4, n2 need a per-index assumption, and v1, v2, o1, o2 need the order and the iteration. Tarjan's scan emits components in reverse topological order, the order the table needs |
| 6 | Edges from parameter kinds | RESOLVED: field types only | positivity is over constructor fields; `check-dparams` walks nothing (`loader.chiral:681-691`) and `check-dfields` walks each field (`:692-711`). A parameter of kind `A` puts no `A` inside `B`'s values unless a field names it, and that field is an edge |
| 7 | `walk` and `mentions?` with no `_` arm | RESOLVED: every `Term` arm named in both. `t-refine`: `mentions?` reads the base, `walk` refuses on a mention (f1 shows the base is I64 only today). `t-row`: `mentions?` reads each entry's arguments and the row variables, `walk` refuses on a mention | the arc names both `_` arms as answering unseen with no owner (`docs/arcs/checker-core-arc.md:511-516`), and PRB-134 is that defect. `t-row` cannot name a data type from source today: the one label, `st`, takes a region, and a type in its argument is refused at elaboration (§7, probes r1 to r3, r5, r6). The arm keeps a later label from reopening the hole |
| 8 | The refusal's message | RESOLVED: `jg-not-positive` unchanged, `not strictly positive: <field>` | the arm and render exist (`diag.chiral:116`, `:471`); the message names the field, and a sibling's name adds nothing the field does not locate |
| 9 | Order with `CK42` (`E278`) | RESOLVED: `CK14` lands first | PRB-16's owner note (`records/lenses/problems.md:225`): v3b exhausts the checker, and `E278` covers v3c's shape alone (CK-13) |
| 10 | The gate's home | DEFERRED to `E7`'s SPEC | as `checker-core/CK43` §5 question 7. Phase 12's `reject` class reads a `; want:` header with exit and needle (`prog/gate-test-floor.chiral:26-28`), which suits the refusals; the admits need a check-only home |

No question here is the author's.

**Consequences at build.**
- `tools/test/samples/_wip/flag1.prog` refuses at load on `Prov`'s field (line 3).
  `docs/arcs/parts/memory-discipline-M8.md:422` and `docs/arcs/parts/enforcement-N70.md:286`
  cite its line 4 as a sample whose own `Buf` with a constructor stays legal. Both need a new
  legal sample, a `Buf` with a constructor and no cycle, such as
  `(data Buf () (buf (n I64)))`, re-cited in those files.
- `tools/test/samples/punch/runs_mutual_arrow_cycle_total_diverges.prog` is refused. No phase
  reads `punch/runs_*` (`tools/test/test-floor.sh:44` lists `punch/reject_*` only), so it turns nothing red. Renamed `punch/reject_…` with no `KNOWN_ACCEPT` row it would be red as "unlisted"
  (`prog/gate-test-floor.chiral:329-331`), and refused with a row it would be red as a refused known
  accept (`:29-32`). So, for its refusal to be read, it takes a `; want: exit 1` header naming `not strictly positive: f`
  and moves to the `reject` class as a `*_reject_*` fixture.
- `punch/reject_positivity_the_annotation.prog` and `reject_positivity_the_in_param.prog`
  turn red as refused known accepts. Their rows at `prog/gate-test-floor.chiral:230-231`
  go, and each moves to `reject` with a `; want:` line, as the judge's header directs (`:31-32`).
- Programs refused today become accepted: v1, v2, o1, o2. Census: no file in the tree
  changes verdict that way.

**Composition.** *With `E242`.* `grp-register` stays before any field is judged
(`loader.chiral:793`); A adds the component and the table after it. *With `E278`.* After this
lands, v3, v3b and v3c refuse at load on `N1`'s field, so `E278`'s probes need a positive
carrier for the divergent term or none. *With `E79`'s built half.* `grp-add` and
`grp-check`'s source order stand. The first refusal reported for a program with two bad
declarations stays the first in source order.

**The mutants that must redden.** **MK1**, the one CK-13 convicts: `hit?` compares against the
declaration's own name only (today's target). R-m1 to R-m5 and R-a3 are admitted. **MK2**, the
target is the whole group: A-c4 refused. **MK3**, `t-ann` falls to `pos-ok`: R-a1, R-a2
admitted. **MK4**, the self-assumption at every index (today's `sp-in`): R-s1 admitted.
**MK5**, every component member assumed positive at every index, the naive set extension:
R-n2 admitted. **MK6**, entries computed in `sig-datas` order with no iteration (today's
`sp-cache-of`): A-v1, A-o1, A-o2 refused.

## 6. The mint packet

- **Elements:** one, `E7`, already minted. The scan, the target, the table and the `t-ann` arm
  constrain each other: the scan's components are the target and the table's unit, and the
  table is what `walk-args` reads for every occurrence the target finds. `E79` is narrowed,
  keeps its number, and stays `built`. `pack.py --mint` refuses a row that already carries an element (`tools/pack/pack.py:1324-1326`) and reads only `| E<NN> |` rows, so the four replacements below and the roster move are written by hand (§7).
- **Not `direct`.** Four shapes were weighed and the gate's home is open (question 10), so it
  goes to `design-to-spec` after the DESIGN audit. `E07-strict-positivity-SPEC.md` is the
  2026-08-01 contract for the single-name port and stays as history; `--spec --start` takes its slug from a SPEC on disk (`pack.py:303-305`), so the SPEC run must not land in that file (§7).
- **Band:** `UNASSIGNED`. The checker-core arc reserves no block
  (`docs/arcs/checker-core-arc.md:25`).
- **Catalog row, `E7`, replacing `docs/elements/catalog.md:101`:**
  `| E7 | Strict positivity and variance over each data declaration's strongly connected component: a Tarjan scan of the group's reference graph (an edge per t-tcon a field names), the target every member of the component (hit? and sp-in by membership), a member applied with a member in its arguments refused as non-uniform, each component's parameter variance a greatest fixed point over its members with earlier components final, and every Term arm named in walk and mentions?, t-ann walked | BUILT for the direct case in lib/surface/data.chiral and lib/module/loader.chiral; reopened 2026-11-07 (records/checker-core.md CK-13) | Rocq's mutual-block occurrence rule and Agda's occurrence graph (PAPER/IMPL, unpinned, owed research); Coquand and Paulin via FD-152 row 31 | SH |`
- **Catalog row, `E79`, replacing `docs/elements/catalog.md:109`:**
  `| E79 | Mutual and forward data groups: every data form of a program installed before any is judged (grp-add), E242's linear kinds registered before any field (grp-register), each member judged against the full signature (grp-check, load-data-group). The SCC scan and the variance fixed point this row once claimed are E7's (checker-core/CK14) | BUILT lib/module/loader.chiral:741-796, called from lib/module/load-batch.chiral:112 and lib/surface/parse.chiral:1533 | Coq/Agda mutual inductive blocks (PAPER); two-pass front ends (IMPL) | SH |`
- **Ledger row, `E7`, replacing `docs/elements/ledger.md:88`:**
  `| E7  | data | flight | Strict positivity and variance per strongly connected component (lib/surface/data.chiral:181-324, lib/module/loader.chiral:692-727, :776-796): the scan, membership targets, a fixed-point variance table, t-ann walked. Check: refusals R-m1 to R-m5, R-a1 to R-a3, R-s1, R-s4, R-n1, R-n2, R-c1 (the direct case, kept) and the three moved fixtures as jg-not-positive; admits A-c2, A-c3, A-c4, A-a4, A-v1, A-v2, A-o1, A-o2, A-o3 and the tree unchanged; mutants MK1 to MK6 each red | SH |`
- **Ledger row, `E79`, `docs/elements/ledger.md:94`:** title cell to
  `Mutual/forward data groups (install-then-judge; the scan is E7's)`, state `built`.
- **Size:** `lib/surface/data.chiral`: the scan about 50 lines, the table and its iteration
  about 35 replacing `compute-sp-go`'s 7, `PTarget`, `hit?` and `sp-in` about 6 edited, the
  `t-ann`, `t-refine` and `t-row` arms in `walk` and `mentions?` about 12, the `under`
  parameter dropped from six signatures in place. `lib/module/loader.chiral`: `sp-cache-of`
  and `sp-cache-go` (`:722-727`) replaced by the per-group table, about 10; `check-dfields`'
  call (`:702`) and `grp-check` (`:776-787`) handed the component, about 15; `load-data`
  (`:749-761`) with a one-member component, about 3. About 150 net lines, both files inside
  the closure, so the build rule runs. The gate: about 14 refusals, 10 admits and 6 mutants,
  120 to 160 lines wherever question 10 puts it, on `CK43` §6's basis of 12 rows and four
  mutants at 100 to 130. Fixtures: three moved, two `KNOWN_ACCEPT` rows deleted, one legal
  sample added for M8 and N70. Basis: §4 Shape A's form over the spans read in §2.
- **Roster cell:** `pack.py --start` moved `docs/arcs/checker-core-arc.md:214` from `open` to
  `designed`. Nothing else in the arc file changed. At mint the row's req cell `1, 3` becomes `1, 3, 5`, the fold's (§1).
- **Related:** [[arcs/checker-core-arc]], `checker-core/CK16` (`E79`), `checker-core/CK42`
  (`E278`), `checker-core/CK43`, `E242`, [[records/checker-core]] CK-13,
  `records/lenses/problems.md` PRB-16, PRB-134, [[records/findings]] FD-152,
  `docs/definitions/bug-classes.md:83`.

**Unrostered, found by this run.**

| hole | measured | owed |
|---|---|---|
| 1. the variance cache assumes the declaration positive in every parameter at every index (`data.chiral:250`), so a parameter reaching a negative position through a swapped self-occurrence reads positive, and a divergent closed term checks | s1, s4 against s2 | PRB-155, registered by this design's commit; this design takes it (§3 item 4) |
| 2. variance entries are computed in reverse declaration order (`loader.chiral:722-727` over `sig-datas`, `:95-96`), so a container using an earlier one reads non-positive: a rose tree over the prelude's `List` cannot be nested | o1, o2 against o3 | PRB-156, registered by this design's commit; this design takes it |
| 3. mutual containers have no variance fixed point, which `catalog.md:109` claims | v1, v2 | folded into PRB-156; this design takes it |
| 4. `docs/banks/effect-and-alarm.md:228-231` and `docs/banks/profile.md:181-183` place positivity with the on-demand pillars; it refuses at every load | c1, `loader.chiral:702-703` | marked with a ⚑ in each bank by this design's commit; the body text still owes a `doc-audit` of each |
| 5. `docs/definitions/bug-classes.md:83` cites `loader.chiral:539` for the refusal, now `:702-703`; the roster cell at `docs/arcs/checker-core-arc.md:214` and the arc's `:92` cite `walk` at `:258` and `compute-sp` at `:322`, now `:259` and `:323` | §2 | `bug-classes.md:83` and the roster cell corrected by this design's commit. Still stale (§7): the arc's `:92`; its `:511-512` (`mentions?` at `:203`, `_` at `:217`, `walk` at `:258`, `_` at `:282`, now `:204`, `:218`, `:259`, `:283`); its `:216` (`loader.chiral:581`, `:590`, `:601`, `parse.chiral:1446`, now `:767`, `:776`, `:788`, `:1533`). ledger-lint's line checks, a `doc-audit`, or the `CK16` revisit for `:216` |
| 6. `mentions?` answers false for `t-row` (`data.chiral:218`), so a field whose arrow's effect row names a member is unseen by the `t-pi` arm's row test (`:268`) | unreachable today: a data type in the one label `st`'s argument is refused at elaboration (§7, r1 to r3, r5, r6), and a row variable binds only a context name | question 7's arm; no row owed while the label table holds `st` alone |

## 7. DESIGN audit, 2026-11-07

Measured at `HEAD` `6846d3a0`. `lib/surface/data.chiral`, `lib/surface/syntax.chiral`,
`lib/surface/parse.chiral`, `lib/module/loader.chiral`, `lib/module/load-batch.chiral` and
`bin/chirality-bin` are unchanged since `1c901ab2` (`git log 1c901ab2..HEAD` over the six paths
is empty), and `bin/chirality-bin` is sha256 `17a6769d…`. Every probe is one `bin/chirality
check` over a `git archive` of `HEAD` in
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/ck14a/`,
under `timeout 20` and a 600 MB resident watchdog, verdict only, nothing run.

**Verdict: PASS.** No author-tier FLAG. Every FIX below keeps the line it edits, so no citation
into this file moves.

| # | check | finding |
|---|---|---|
| 1 | Citation truth | every `file:line` in §1, §2, §5 and §6 opened at `HEAD`, and each holds. §3 item 6 and holes 4 and 5 predated this design's own commit, which corrected `bug-classes.md:83` and the roster cell and marked both banks. FIX: each now says what that commit corrected, and hole 5 names what is still stale, the arc's `:92`, `:511-512` and `:216` |
| 2 | Phantom feature | no bank refracts the judgment. At `HEAD` `lib/` holds no scan, `hit?` and `sp-in` compare one string (`data.chiral:194`, `:250`), and `walk`'s `_` takes `t-ann` (`:283`). The delta is real |
| 3 | Shape honesty | four shapes and a smaller variant, told apart by what each forbids and what each leaves of §3 item 4. Shape C is excluded by measurement (`lib/lowering/tal/spec.chiral:46`) |
| 4 | Decision discipline | each RESOLVED cites a settled doc or a measurement. Question 10 defers to `E7`'s SPEC, a minted element. Question 7 called `t-row` unprobed. FIX: probed here, and unreachable today |
| 5 | Mint packet | band `UNASSIGNED` matches the arc. Every `E#` named is minted (`E7`, `E79`, `E242`, `E278`). Three FIXes. The `E7` ledger row claimed `loader.chiral:692-796`, which holds `E242`'s `grp-register` and `E79`'s `grp-add`; it now reads `:692-727, :776-796`. The catalog row carried a queue id from the agent tier; it now reads "owed research". The roster bullet now carries the req cell `1, 3` to `1, 3, 5`, the fold's (frontmatter, §1). Separately, `--mint` cannot run on this row (*The flip*, below) |
| 6 | Position sweep | a checker rule over no primitive; not applicable |

**Probes re-run.** All 31 in `ck14d/p/` reproduce at this binary. `OK`: a1 to a4, c2, c3,
c4, f2, m1, m3, m4, m5, n1, o3, s1, s3, s4, t2, t3. `not strictly positive`: c1, m6, n2, o1, o2,
s2, v1, v2, t1. f1 `scaffold refinements are over I64 only`; a5 and e1 refused before the walk.

**The fixed point's direction.** Seeded positive and iterated down is the sound direction.
`walk-args` reads `sp-in` only to admit (`data.chiral:291-292`), so lowering one entry never
raises another; the operator is monotone, and from the all-positive seed the entries fall to
the greatest fixed point within (member parameters + 1) rounds. An entry ends negative exactly
when a finite chain of nestings carries the parameter to a negative position; a cycle that
carries no such chain only refers back into the block. The name walk never reads a member's own
entry: `walk-args` is reached only from the non-hit `t-tcon` arm (`:271`), and a member at the
head with a member in its arguments refuses first (`:263-264`). So member entries are read by
the iteration and by later components, and no seed value is read before the table settles. MK5
is one round from the seed. A seeded run that admits a negative occurrence is one stopped early:
n2 falls at the second round, and the three-member chain n3 at the third, which a mutant capping
the iteration at two rounds admits.

**Negative occurrences hunted.** None reaches past Shape A. New probes, in `ck14a/p/`:

| probe | source, in short | verdict | reads |
|---|---|---|---|
| r1, r2 | a member named only in an arrow's effect row, `(=> (row (st Bad)) I64 I64)`, self and mutual | refused, `Bad is a type; a non-type was expected` | `st`'s argument is elaborated as a value (`lib/surface/surface.chiral:488-493`), and the label table holds `st` alone (`lib/typing/effect-row.chiral:26`) |
| r3, r5, r6 | a type parameter, `(-> Bad I64)` and `(List Bad)` as `st`'s argument | refused, `type mismatch` or `List is a type` | the same |
| r4, r7 | a `Region` parameter in `st`; a `Row` parameter as the row | `OK` | controls. Each parameter reads positive today because `mentions?` skips `t-row`; no type can fill either slot |
| g1, g2 | a field naming a type-valued def | refused, `data-group: unknown name F` | the group elaborates over the data names alone (`lib/surface/parse.chiral:1528-1529`); no def, extern or constructor is in scope (e1) |
| h1 to h3 | a higher-kinded parameter given a data type unapplied | refused, `wrong number of type parameters` | no partial application, and a higher-kinded parameter is used only under `t-app`, which reads non-positive |
| k1 | a parameter whose kind is its own declaration | refused, arity | |
| n3 | `A a` holds `(B a)`, `B b` holds `(C b)`, `C c` holds `(-> c I64)` and `(A c)`; `X` holds `(A X)` | refused | after A: refused, at the third round |
| n3c | the same with `C` holding `c` | refused | a false refusal; after A: admitted |

Positions with no reach. An index position: none exists; a constructor carries fields and no
result type (`data.chiral:33`), and an indexed porttype loads with no constructors
(`parse.chiral:791`). A parameter kind: question 6 holds, since a field cannot take a value
parameter as its type, so a kind naming a member stores none. A sibling's parameter in another
component: a container that X names is in X's component or an earlier one, because naming it is
an edge, and an earlier entry is final. `t-refine`: question 7 reads the base alone; the atoms
hold value operands and store nothing.

**Census.** `census.py` and `census_full.py` re-run over this archive: 694 files, 886
declarations, 604 names; 14 per-file components, 12 global by name, the largest 8; 0 refusals
in `lib/` and `prog/`, 2 in `tools/test/` (3 global, with `flag1-direct.prog`).
`census_nonuni.py` 0; `census_self.py` the three known fixtures; `census_group.py`
`SpecEntry` and 8 in `tools/test/`. The scan refuses any mention under `the`, stricter than
question 4, so its 0 bounds Shape A's.

**The fold.** The one-element rule holds: the scan's output is the walk's target and the
table's unit, and the scan alone refuses nothing (question 1). `E79`'s narrowed rows name what
stays built (`loader.chiral:741-796`, called from `load-batch.chiral:112` and
`parse.chiral:1533`). `E7`'s build edits `grp-check` and `load-data-group` inside that span,
which question 1 states. `CK16` stays `built` until its revisit, and its cell's citations at
the arc's `:216` are stale (hole 5).

**Build consequences.** Phase 12 lists `punch/reject_*` (`tools/test/test-floor.sh:44`), and the
two PRB-134 rows sit at `prog/gate-test-floor.chiral:230-231`. No `*_reject_*` fixture wants a
positivity refusal, so nothing admitted after A turns a reject row red. `flag1.prog` is read by
no phase; its citers are the two named in §5 and `records/checker-core.md` CK-13, a record. The
punch `runs_` fixture is read by no phase either. FIX: its move to `reject` is for its refusal to
be read; nothing turns red without it. `E278`'s step 0 waits on this landing
(`docs/elements/specs/E278-stuck-case-own-neutral-unresolved-SPEC.md:183-192`).

**Carried to the SPEC.**
- The edge scan takes occurrences by `mentions?`'s traversal: every arm, and both sides of
  `t-ann`. A narrower scan splits a3's component and admits R-a3, which reddens it.
- The table holds an entry for every data type in the signature at group time, as
  `sp-cache-of (sig-datas s)` does today (`loader.chiral:785`): the indexed porttypes loaded
  before the group (`parse.chiral:791`; `Pool` at `lib/ports/pool.port:13`), each with no
  constructors and so positive.
- `walk` has a second `_`, under a head hit (`data.chiral:266`), and `hit?` answers `_ false`
  (`:194-195`). The SPEC says which stay.
- R-n3 and A-n3c join the gate, with a mutant capping the iteration at two rounds.

**The flip.** `pack.py checker-core/CK14 --mint` refuses this row, which already carries `E7`
(`tools/pack/pack.py:1324-1326`), and `--mint` reads `| E<NN> |` rows where §6 writes `| E7 |`.
The flip is by hand: catalog `:101` and `:109` and ledger `:88` and `:94` replaced from §6, and
the roster cell moved to `minted` with req `1, 3, 5`. After it, `pack.py E7 --spec --start`
takes its slug from the SPEC on disk (`:303-305`), finds `E07-strict-positivity-SPEC.md`, and
leaves it as-is (`:878`), so the run would open the 2026-08-01 SPEC as `E7`'s. A second SPEC
under a new slug is reached by `--audit` (`:649`) and `--mark audited` (`:756`) only if it sorts
first, and marking the old one `superseded` stops every stage for `E7` (`:315-351`). The
pipeline has no path for a reopened element's second SPEC: a hole, owed a row.

**Hole found outside this row.** A data type is `Type 0` whatever its fields
(`lib/typing/kernel.chiral:953`), and `(data V () (mk (t (type 0))))` checks, as do a value
`(mk V)` and the projection `(-> V (type 0))` (u1, u4, u6). That is a large type in the small
universe, the precondition of the Girard and Hurkens paradoxes. The retraction did not reduce in
a type here (u8 and its control u9 both `type mismatch`), so no closed divergent term is shown.
Owed a row.

**Prior art.** As §2: FD-152 rows 31 to 33 pinned; Rocq's mutual-block rule and Agda's
occurrence graph unpinned, owed research, not run here.

**Next.** The session writes the flip by hand as above, then `design-to-spec` on `E7` with a
slug that does not reopen `E07-strict-positivity-SPEC.md`.
