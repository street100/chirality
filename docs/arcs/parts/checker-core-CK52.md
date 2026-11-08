---
row: checker-core/CK52
arc: checker-core
title: a constructor's argument count is compared before its type parameters are solved
kind: law
origin: new
req: 1, 6
status: audited
updated: 2026-11-08
---

# checker-core/CK52: a constructor's argument count is compared before its type parameters are solved

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** a constructor applied to the wrong number of arguments is refused with its
  count, `<ctor> wrong number of arguments (expected <n>, actual <m>)`, in infer mode as in
  check mode, before any argument is inferred to solve a type parameter. No verdict changes
  on any program: every input this row touches is refused today and stays refused.
- **Serves:** requirement 1 of [[arcs/checker-core-arc]], "Every refusal a rule of this arc can
  produce is read by an assertion": the constructor arity refusal on a parametric constructor
  and `jg-ctor-infer-params` at a full count both gain a reader in this row's gate.
  Requirement 6, "Every rule this arc's elements ship has a root that exercises it and a phase
  that dispatches that root".
- **Goal:** [[goals/self-hosting]], condition 5, as `checker-core/CK50` §1 cites it.
- **Claim it closes:** `records/lenses/problems.md:2383`, PRB-172, "A refusal names the cause".

## 2. What the tree holds

Measured 2026-11-08 at `HEAD` `b21e9e0c`, every source read through `git show HEAD:`.

- **Bank:** none names the checker's refusal order. [[banks/verification]] is the nearest (the
  arc names it) and holds no shard on refusal wording, as `checker-core/CK50` §2 found. This is
  the order of two comparisons in one kernel function, so no bank is built for it.

**The route.** `check-con` finds the declaration and the constructor's fields
(`lib/typing/kernel.chiral:1265-1270`) and calls `con-with-targs` (`:1271`). In check mode
against a `v-tcon` of the same data type it calls `con-check` at once (`:1278`); against
another data type or a non-data type it refuses `jg-ctor-other-data` or `jg-ctor-nondata`
(`:1279-1280`). In infer mode with no type parameters it calls `con-check` (`:1283`); with
parameters it first runs `solve-con-params` (`:1284`), which infers the argument at each
parameter's bare field (`solve-slots`, `:1323-1339`, the `infer` at `:1337`) and walks fields
and arguments together, stopping when either runs out (`:1326`, `:1329`). An empty slot
refuses `jg-ctor-infer-params` (`:1285`). Only `con-check` compares the count: after
`ctor-field-types` (`:1289-1290`), `:1292-1293` builds
`(r-arity (subj-ctor cn) (llen Field fields) (llen Term args))`. `con-with-targs` is
`con-check`'s only caller (`:1278`, `:1283`, `:1286`; `git grep` over `lib` and `prog`).

So in infer mode, too few arguments with a parameter's bare field among the missing ones, or
any wrong count on a constructor whose parameter no field solves, reports
`cannot infer type parameters`, and every argument at a bare field is inferred first.

**The tree's own order elsewhere.** Two sibling sites compare the count before anything about
the arguments. `check-tcon` compares a type constructor's parameter count right after the
declaration lookup and before `check-tparams`, which carries the want (`:1231-1239`). A row
entry compares `ar` with the argument count before `check-row-args` (`:983-986`).

**Probes.** `bin`, `lib`, `prog` from `git archive HEAD` under
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/ck52/tree/`,
`bin/chirality-bin` sha256 `2de4de90b5a1519b…`, the binary `CK49` and `CK50` probed. Each is one
`bin/chirality check` under `timeout 20` and a process-group RSS watchdog at 600 MB
(`ck52/scripts/run.sh`, `wd.py`); sources in `ck52/p/`. Nothing compiled was run. Every probe
opens with `CK50`'s header, which declares `Box`/`bx`, `P2`/`p2`, `B2`/`b2`, `e` and `h2`, plus
`(data Ph ((a (type 0))) (ph (x I64)))`. Rows marked *infer* put the constructor in a `case`
scrutinee; rows marked *check* bind it with `def` at the stated type.

| # | mode | constructor | verdict today | the cause |
|---|---|---|---|---|
| a1 | infer | `(bx)` (`CK50` t9) | `cannot infer type parameters of bx` | **wrong**: count, expected 1, actual 0 |
| a6 | infer | `(p2)` | `cannot infer type parameters of p2` | **wrong**: count, 2 and 0 |
| a2 | infer | `(p2 (lam (z) z))` | `cannot infer type parameters of p2` | **wrong**: count, 2 and 1; the lambda's infer refusal is dropped at `:1338` |
| a7 | infer | `(b2 (h2 e))` (`CK50` audit t15) | `cannot infer type parameters of b2` | **wrong**: count, 2 and 1; the argument's mismatch is dropped at `:1338` |
| a8 | infer | `(bx (h2 e) 4)` (`CK50` audit t20) | `cannot infer type parameters of bx` | **wrong**: count, 1 and 2; the argument's mismatch is dropped at `:1338` |
| a3 | infer | `(ph 1 2)` | `cannot infer type parameters of ph` | **wrong**: count, 1 and 2; no field solves `a` either |
| a4 | infer | `(bx 1 2)` | `bx wrong number of arguments (expected 1, actual 2)` | right: slot solved by the first argument |
| a5 | infer | `(p2 7)` | `p2 wrong number of arguments (expected 2, actual 1)` | right: slot solved |
| t10 | infer | `(b2 h2)` (`CK50`) | `b2 wrong number of arguments (expected 2, actual 1)` | right: slot solved |
| c1 | check `(Box I64)` | `(bx)` | `bx wrong number of arguments (expected 1, actual 0)` | right |
| c4 | check `(Box I64)` | `(bx 1 2)` | `bx wrong number of arguments (expected 1, actual 2)` | right |
| c2 | check `I64` | `(bx)` | `bx checked against a non-data type` | both causes hold; the want is reported |
| c3 | check `(P2 I64)` | `(bx)` | `bx checked against a different data type` | both causes hold; the want is reported |
| k0 | infer | `(bx 7)` | `OK` | control |

Every verdict ran under 1.7 s and 9 MB peak RSS. `CK50`'s t11, `(ph 1)` at a full count, reads
`cannot infer type parameters of ph` and is the right cause.

**Goldens.** `git grep` over `HEAD`'s `tools/` for `cannot infer type param`, `infer-params`,
`wrong number of arguments`, `con-check`, `con-with-targs` and `solve-con-params`: every hit is
in `tools/test/arity.sh`, `E182`'s Phase 24 gate (`tools/test/run-tests.sh:354`). Three of its
rows bear on this row and none moves under §5's shape:

- **G5** compiles `(mk2 n)` against a non-parametric `Pair` and pins
  `load: mk2 wrong number of arguments (expected 2, actual 1)` (`arity.sh:268-270`). That input
  takes the no-parameter arm today and keeps the same sentence.
- **G7(b)** counts `r-arity` constructions under `lib/` outside `diag.chiral` and wants exactly 2
  (`arity.sh:551-559`). A shape that adds a constructor-arity site reads 3 and reddens it; a move
  keeps 2.
- **M5**'s needle is the literal text `(r-arity (subj-ctor cn) (llen Field fields) (llen Term args))`
  (`arity.sh:427`), assembled from halves, and `mutlib` refuses a `sed` that changes nothing
  (`arity.sh:56-59`). The moved comparison must keep that text, variable names included, or M5
  scores a refusal instead of convicting.

`samples/e182_arity.prog:42-56` and `samples/e158_doc.prog:155` build `Reason` values directly and
never reach the kernel. No other gate golden or refusal fixture under `tools/test/` pins the
wording of any probe above.

**Composition with the kernel series.** `E275` to `E279` and `E286` hold SPECs; `E287` and `E289`
are minted and hold none at `HEAD` or in the working tree (`docs/elements/ledger.md:540`, `:542`,
both `design`; `docs/elements/specs/` lists no file for either). `E288` is a region-buffer element
(`ledger.md:541`), not the kernel's. `git grep` over the six SPECs for `con-check`,
`con-with-targs`, `solve-slots`, `solve-con-params` and `r-arity`: no hit. Their `arity.sh` edits
are the `Judg` count lines (`E276` SPEC `:165`, `:264`; `E277` SPEC `:177`, `:253`; `E279` SPEC
`:179`, `:239`), which this row neither adds to nor reads. `E277`'s SPEC reads `solve-slots` once
(`docs/elements/specs/E277-dependent-seat-pure-seat-SPEC.md:809`), on pass or fail, which this
row leaves fixed. `CK50`'s §2 *Composition* found the same series text-disjoint from
`:1271-1345`.

**Composition with `CK50`.** `checker-core/CK50` (`docs/arcs/parts/checker-core-CK50.md`, audited,
minted `E290`, `docs/elements/ledger.md:543`) edits the same function: §5's Shape C keeps a refusal in `solve-slots` and reports
it at `:1285`'s `none` arm (its §4, Shape C). Its gate rows are all at a full count (its §6 *The
gate*: t0, t2 to t5, t7, t8, t11, t12), and it defers t9, which is a1 here, to this row (its §5
question 4).

**Prior art.** No `FD` row pins the order in which a published checker compares a constructor's
argument count against its argument types or the expected type. Query: `records/findings.md`
headings for arity, constructor, diagnos, first refusal; the nearest is FD-14
(`records/findings.md:142`), every deriving checker stops at its first refusal, which this row
keeps. Owed research, not blocking: the order OCaml, GHC and Lean use between a constructor's
arity, its argument types and the expected type.

## 3. The delta

One comparison sits too late. The count is a property of the term and the declaration alone,
and `con-with-targs` asks two questions before it: whether every type parameter can be solved by
inferring arguments (`:1284`), and in check mode whether the want is this data type
(`:1276-1280`). The first gives a false reason on six probes (a1, a2, a3, a6, a7, a8) and spends an
`infer` on each argument at a bare field of a constructor that is refused anyway. The second gives
a true reason (c2, c3) in an order the tree's sibling sites do not use.

Nothing else is missing. The arity refusal, its sentence and its two counts exist
(`:1293`; `E182`), and the verdict is right on every probe.

**The order with `CK50`.** Without this row, `CK50`'s shape turns a2 into
`cannot infer an un-annotated lambda`, and a7 and a8 into `type mismatch`: an argument's refusal
reported for a constructor whose real defect is its count, one argument short in a7 and one
over in a8. `CK50`'s DESIGN audit named a7 and a8 (its t15 and t20,
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/ck50a/`) as
the two boundary cases this row owns: once this row lands they read the arity refusal. With this row in place, every
input that reaches `solve-con-params` has the full count, so `CK50`'s kept refusal is only ever
reported where the count is right. This row constrains the inputs `CK50` sees; `CK50` constrains
nothing here, and this row's shape is the same with or without it.

**Holes found, outside this row.**

- **H1, an unreachable refusal.** `check-con-args`' `(nil (u-err (r-judged (subj-none) (jg-ctor-arity))))`
  (`:1303`) fires only when arguments outrun field types, which the count at `:1292` already
  excludes, and does so with `subj-none`. It is dead today and stays dead under §5's shape;
  `jg-ctor-arity` survives through the row entry at `:985`. `E182`'s row already measured it unreachable (`docs/elements/catalog.md:500`); the code says nothing.
  PRB-174 (`records/lenses/problems.md:2419`) makes this row its owner: §5 question 6.
- **H2, stale line numbers in a gate's header.** `tools/test/arity.sh:16-17` places `check-tcon` at
  `:1042` and `con-check` at `:1097`; they are at `:1232` and `:1287`, and `samples/e182_arity.prog:40-41` repeats both. `E182`'s SPEC cites
  `con-check` at `:1104` (`docs/elements/specs/E182-arity-evidence-SPEC.md:92`, `:184`), which is
  history and holds. The gate's comment is a live claim and has rotted; §5's move makes its `con-check` wrong too (`arity.sh:418`; M5's label at `:424` is the SPEC's call).

**Verdict:** a real delta.

## 4. The shapes

### Shape A: count at the head of `con-with-targs`, moved out of `con-check`
- **Form:** the `(=i (llen Term args) (llen Field fields))` comparison and its `r-arity` refusal
  move verbatim from `con-check` (`:1292-1293`) to the head of `con-with-targs`, before
  `(case expected`. `con-check` keeps `ctor-field-types` and `check-con-args`. One construction
  site, the same text, the same variable names (`cn`, `args`, `fields` are `con-with-targs`'
  parameters at `:1272`).
- **Costs:** about 6 lines moved in one file, and `con-with-targs`' body (`:1273-1286`) re-indented under the new `true` arm. No new judgment, no `Reason` arm, no
  `diag.chiral` change. G5, G7(b) and M5 of Phase 24 hold as they are. `con-check` then trusts its one caller for the count: alone, it accepts a short list (`:1300`, M2).
- **Forbids:** reporting the want or the declaration's linear-field rule (`:1224-1225`) ahead of
  the count. c2 and c3 change wording to the count. It matches `check-tcon` (`:1237`), which
  compares before `check-tparams` carries the want, and the row entry (`:984`).

### Shape B: count in the infer arm only, before `solve-con-params`
- **Form:** compare at the head of `:1281`'s `none` arm, leaving `con-check`'s comparison for
  check mode. Either a second `r-arity` construction or a shared helper both arms call.
- **Costs:** a second construction reddens G7(b) (3 sites, `arity.sh:556`) and changes `E182`'s
  gate; a helper keeps one site and M5's text, but the count is then compared twice on the infer
  path with parameters, and the helper exists only to keep a count stable.
- **Forbids:** nothing on c2 and c3, which keep the want's sentence. It leaves the constructor's
  refusal order different between modes: count first in infer mode, the want first in check mode.

### Shape C: count inside `solve-slots`
- **Form:** `solve-slots` refuses when the field list and the argument list run out at different
  points (`:1326`, `:1329`), so the walk itself carries the count.
- **Costs:** `solve-slots` returns a result in place of a slot list, the edit `CK50`'s Shape A
  makes and its Shape C avoids; it collides with `CK50`'s storage at the same lines. The
  no-parameter arm and check mode still need `con-check`'s comparison, so G7(b) reads 3.
- **Forbids:** nothing beyond B, at a higher cost. Rejected.

## 5. The call

- **Chosen:** Shape A. It is a move of one comparison to the place the tree already puts a count:
  directly after the declaration lookup, ahead of every question about the arguments and the want
  (`check-tcon`, `:1237`; the row entry, `:984`). It keeps Phase 24 green without touching its assertions,
  touches one file, and makes `CK50`'s empty-slot case reachable only at a full count.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | where the count is compared | RESOLVED: the head of `con-with-targs`, both modes | the row's text, `docs/arcs/checker-core-arc.md:670`; the tree's sibling order at `kernel.chiral:1237` and `:984`; B splits the order by mode and C collides with `CK50` |
| 2 | whether c2 and c3 may change wording | RESOLVED: yes, to the count | both causes hold today (§2); `check-tcon` reports a parameter count before the want reaches `check-tparams` (`:1237-1239`), and one order for both modes is what A buys. No verdict changes |
| 3 | whether verdicts change | RESOLVED: no | every probe the move reaches is refused today by another refusal (§2); the count refuses exactly the inputs `:1292` refuses, now earlier |
| 4 | fold into `CK50` | RESOLVED: no, compose; build this row first | the one-element rule folds parts that constrain each other (`.claude/skills/element-design/SKILL.md` §6); here the constraint runs one way (§3 *The order with `CK50`*), each element is correct alone on its own probes, and `CK50`'s gate holds no miscounted row. Built first, a2, a7 and a8 never pass through `CK50`'s kept refusal; built second, this row's gate turns them from `CK50`'s argument refusal to the count, and reads the same either way |
| 5 | Phase 24's three rows | RESOLVED: untouched | G5's input takes the no-parameter arm; the move keeps one site for G7(b) and M5's literal text (§2 *Goldens*). The SPEC re-checks M5's `sed` against the moved text at step 0 |
| 6 | H1, the dead arm at `:1303` | RESOLVED: in this row; the arm stays, with a trailing comment naming the head comparison as its guard | PRB-174's owner line (`records/lenses/problems.md:2419`): remove the arm or name why it stays. It cannot go: `check-con-args`' case over `fts` must be exhaustive. No new `r-arity` site (G7(b)); `subj-none` stays, since no input reaches it |
| 7 | H2, `arity.sh`'s stale header | RESOLVED: in this row; `arity.sh:16-17`, `:418` and `samples/e182_arity.prog:40-41` re-pointed in place, line count kept | PRB-174's owner line (`problems.md:2419`), and §5's move falsifies their `con-check`; other gates cite `arity.sh` by line (`tools/test/doc.sh:18`, `:122`, `:314`, `:481`) |
| 8 | sequencing in the kernel series | RESOLVED: no semantic dependency; build before `E290` (`CK50`), re-taking lines by text at step 0 | text-disjoint from `E275`-`E279`, `E286`, `E287`, `E289` (§2 *Composition*); `E290` edits `:1284-1285` and `solve-slots`, this row `:1272-1286` (the new arm wraps the body, `E290`'s two lines included) and `:1292-1296`, so the second re-takes by text |

No NEEDS-AUTHOR.

## 6. The mint packet

- **Elements:** one. The move and its gate rows are one change.
- **Not `direct`:** the defect fixes the comparison, but not the gate: a new check-verdict phase,
  or rows beside `CK50`'s once it lands, is a choice the tree does not settle, and Phase 24's M5
  needle has to be re-checked against the moved text. `design-to-spec` follows the mint, and the
  SPEC is small.
- **Band:** `UNASSIGNED`. The checker-core arc reserves no block (`docs/arcs/checker-core-arc.md:25`).
  `E290` (`CK50`) is the highest minted at `HEAD` (`docs/elements/catalog.md:721`); the number is the next free
  at mint time, `E291` at `HEAD` `a9e251f9`.
- **Catalog row:**
  `| E<NN> | **A constructor's argument count is compared before its type parameters are solved**: the arity comparison in lib/typing/kernel.chiral moves from con-check to the head of con-with-targs, so a constructor given the wrong number of arguments refuses with r-arity, its two counts, in infer mode and in check mode, before any argument is inferred and before the want is compared; jg-ctor-infer-params remains for an unsolved parameter at a full count. One r-arity construction site, no verdict changes; check-con-args' unreachable arity arm names its guard and Phase 24's comments re-point to the moved site (PRB-174) | law | the order a checker compares a constructor's arity, argument types and expected type (research owed, §2) | PAPER | PRB-172: (bx) reports cannot infer type parameters of bx where the cause is a missing argument (checker-core/CK50 t9) | SH |`
- **Ledger row:**
  `| E<NN> | kernel | design | A constructor's argument count is compared before its type parameters are solved: the comparison at lib/typing/kernel.chiral:1292-1293 moves to the head of con-with-targs (:1271), about 6 lines and the body re-indented; :1303's dead arm names its guard, arity.sh's header re-pointed (PRB-174) | checker-core/CK52 | SH |`
- **Size:** 1 source file beside the gate. `lib/typing/kernel.chiral` about 6 lines moved and
  re-indented; basis: the comparison is 2 lines at `:1292-1293` and its `true` arm wraps
  `:1294-1296`, which drop one level; `:1273-1286` gain one; PRB-174 adds one trailing comment and 5 comment lines in place. The gate: 14 fixtures on `CK50`'s probe header and one
  script of about 60 to 100 lines on `arity.sh`'s `load:` pattern, plus a `run_phase` line.
  Inside the compiler's closure, so the build rule runs.
- **The gate:** one row per probe, `bin/chirality check` verdicts, no compiled program run. a1
  reads `load: bx wrong number of arguments (expected 1, actual 0)`; a6 `p2 ... (expected 2,
  actual 0)`; a2 and a7 `p2`/`b2 ... (expected 2, actual 1)`; a3 and a8 `ph`/`bx ... (expected 1, actual 2)`;
  c2 and c3 `bx ... (expected 1, actual 0)`; a4, a5, c1, c4 as today; `(ph 1)` reads
  `cannot infer type parameters of ph`; k0 reads `OK`.
- **The mutants that must redden:** **M1, the count back after the slots** (today's `:1284`
  before `:1292`) reddens a1, a2, a3, a6, a7 and a8: each reads `cannot infer type parameters`, and once
  `CK50` has landed a7 and a8 read `type mismatch` and a2 the lambda's refusal instead. This
  is the mutant the row exists for. M2, the count moved into the `none` arm only, dropped from
  check mode, reddens c1 (accepted: `check-con-args` returns `u-ok` on too few arguments,
  `:1300`) and c4 (`:1303`'s `constructor arity`). M3, the count placed after the want
  (`:1276-1280`), reddens c2 and c3. Phase 24's M5 must still convict with its needle unchanged.
- **Related:** [[arcs/parts/checker-core-CK50]], `E290` (its §3 H1 opened this row; build this row first),
  `records/lenses/problems.md` PRB-172 and PRB-174, `E182` (`tools/test/arity.sh`), `E277`.

Every `E#` named here is already minted. H1 and H2 (§3) are this row's, by PRB-174 (§5 questions 6 and 7).

## 7. Design audit, 2026-11-08

At `HEAD` `a9e251f9`. `lib/` and `bin/` there are byte-identical to `b21e9e0c`, where §2 measured
(`git diff --stat b21e9e0c HEAD -- lib bin` is empty). `bin`, `lib`, `prog` from `git archive HEAD`
under `/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/ck52a/tree/`,
`bin/chirality-bin` sha256 `2de4de90b5a1519b…`, the same binary. Each probe is one
`bin/chirality check` under a process-group RSS watchdog at 600 MB and 20 s
(`ck52a/scripts/run.sh`, `wd.py`, `ck52a/probes.txt`). No compiler was built and nothing compiled was run.

**The probes, re-run.** All fifteen read as §2's table says: a1 to a8, t10, c1 to c4, k0, and
`(ph 1)` (t11). Peak RSS stayed under 16 MB (k0, 15.6 MB); §2's 9 MB was another run's figure.

**No verdict changes, from the code.** Every `tc-ok` out of `con-with-targs` comes from `con-check`
(`:1278`, `:1283`, `:1286`; the other arms at `:1279`, `:1280`, `:1285` refuse), and `con-check`
returns `tc-ok` only past the count at `:1292`. So every accepted program has the full count, and
the moved comparison refuses exactly the inputs that some arm refuses today. No code under `lib/`
or `prog/` matches on a refusal's contents (`checker-core-CK50.md` §7), so a different refusal
cannot move a caller's branch. M1 is today's code, so its predicted readings are the measured ones.

**Goldens.** Phase 24 is the only gate that reads these sentences (`git grep` over `tools/` for the
four refusal wordings, `con-check`, `con-with-targs`, `solve-con-params`, `solve-slots`,
`ctor-field-types`, `check-con-args`). G5's `(mk2 n)` is a `case` scrutinee on a non-parametric
`Pair` (`arity.sh:268-270`) and reads the same sentence from the new head. M5's `sed`
(`arity.sh:427`) matches the moved text once, since `check-tcon`'s needle carries `(subj-data dn)`.
M6 and M7 target `check-tcon`. G7(b) counts lines holding the needle under `lib` and `prog`
(`arity.sh:555`), so a move keeps 2. No other gate pins `kernel.chiral` by hash or by a needle in
`:1271-1308`.

**Composition with `E290`, both orders.** Every row in `E290`'s gate is at a full count (t0, t2,
t3, t4, t5, t7, t8, t11, t12, t13, t14, t17, t18, t19, nested constructors included), so this row
changes none of them and masks none of its six mutants. Built first, a2, a7 and a8 reach the
count before `solve-con-params`, and `E290`'s kept refusal is reported only at a full count. Built
second, `E290` alone reads a2 `cannot infer an un-annotated lambda` and a7 (t15) and a8 (t20)
`type mismatch`; this row's head then reports the count for all three. a1, a3 and a6 read
`cannot infer type parameters` under `E290` alone, since no argument is refused. This row's gate
reads the same in either order. The text overlaps: the new arm wraps `:1273-1286`, `E290`'s
`:1284-1285` among them, so the second built re-takes by text (FIX in §5 question 8).

**PRB-174's arm, `:1303`.** Dead today and under Shape A: `check-con-args` is called only from
`con-check` (`:1294`), past the count, and `ctor-field-types` conses one type per field
(`:1227`), so `args` and `fts` run out together. Its twin `:1300` (`fts` left over) is dead for the
same reason, and M2 makes it live. M2's c4 conviction reads `:1303`'s `constructor arity`; c1
convicts M2 alone. Its reading under M2 is predicted, not measured.

**FIXes made in place, line count kept.** §2: `CK50` audited and minted `E290`. §3 H1: `E182`'s row
already records the arm unreachable (`docs/elements/catalog.md:500`), so what is owed is in the
code, not a measurement. §3 H2: `check-tcon` is at `:1232`; `samples/e182_arity.prog:40-41`
repeats the stale lines; Shape A makes the header's `con-check` wrong. §4 Shape A costs: the body
re-indents under the new arm, and `con-check` alone accepts a short list. §5 questions 6 and 7 were
DEFERRED to a row and a doc-audit that do not exist, while PRB-174
(`records/lenses/problems.md:2419`) names this row as owner. Both now RESOLVED in this row. §5
question 8: this row's span is `:1272-1286`, not `:1272-1273`. §6: band line names `E290` and
`E291`; catalog row's class cell is `PAPER`, as `E287`, `E289` and `E290` read with research owed;
the gate holds 14 fixtures, not 13; the catalog, ledger and size lines carry PRB-174's part.

**Check 6, position sweep.** Not drawn: the row reorders two comparisons in the checker and
builds, formats, parses, frees, indexes and crosses nothing.

**Holes, outside this row.**

- **H3, `check-tparams`' twin dead arm.** `(nil (tc-err (r-judged (subj-none) (jg-tcon-arity))))`
  (`kernel.chiral:1246`) sits behind `check-tcon`'s count (`:1237`), the same class as PRB-174 with
  the same `subj-none`. `E182`'s row records it unreachable (`catalog.md:500`); PRB-174 names only
  `:1303`.
- **H4, M5's label.** `arity.sh:424` names the mutant `con-check-reverts-to-a-stub`; after the move
  the stub lands in `con-with-targs`. The label is gate output, so renaming it is the SPEC's call.

**Prior art.** Unchanged from §2: no `FD` row pins the order; OCaml's, GHC's and Lean 4's
constructor arity order stays owed research, not blocking.

**Verdict: PASS.** No NEEDS-AUTHOR. The mint (`pack.py checker-core/CK52 --mint`) is held for the
orchestrating session by its instruction; the next stage is the mint, then `design-to-spec`.
