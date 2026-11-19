---
element: E345
slug: written-casts
title: **The checker's type relation is transitive, and a value leaves the erased word or an absent argument list only at a written cast**
design: arcs/parts/enforcement-N15.md
status: audited
updated: 2026-11-19
---

# E345 SPEC: **The checker's type relation is transitive, and a value leaves the erased word or an absent argument list only at a written cast**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/enforcement-N15.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Citations into `lib/`, `tools/` and `prog/` are read at `c7347320`. Every count
marked *probe* was measured 2026-11-19 in a scratch copy of `lib/` at
`/workspace/wt-294b32ac/e345s` (a worktree of `c7347320`, nothing committed),
with `prog/optimizer-census.prog` and `prog/e259-region-buffer.prog` built by
that tree's `bin/chirality-bin` and run under `tools/contain/contain.sh`, the
way `tools/test/opt-census.sh:180-189` builds and runs the census. No compiler
generation was built.

## 1. Deliverable

- **After this runs:** `ck-fn` compares every pair of tal types with one
  preorder, the produced type below the expected, `tt-word` on top and an
  absent argument list above a present one; `Instr` carries `i-cast`, which the
  lowering writes wherever a produced type sits above the position it meets and
  the checker accepts only downward; `ck-scrut-dn`'s word recovery and
  `ck-handle?`'s word arm are gone; and the compiler's own TFns still all
  check: under `def-sigs` the census reads 1,988 of 2,049 with the 61
  `call: unknown tal function` alone (*probe*), and under `ck-prog` Phase 141
  (E344) stays green with nothing added to its residue (its 61 resolved calls
  read whole for the first time at step 3, §3). Phase 145 gates it.
- **Chosen shape:** Shape C with the argument-list axis folded in
  (design §5, `records/author-calls.md:540` dissolved by
  [[decisions/decision-tal-word-top]], `:541` ruled written casts), the order
  stated at design §7.1, built in the order the design's audit fixed
  (design §6, the build-order note): casts before or with the stricter
  relation.
- **How the producer picks a cast:** at each site the lowering computes the
  meet of the produced and expected types and casts to it when it differs from
  the produced type (§2, constraint K1). The meet is below the produced type
  by construction, so the cast is downward, and below the expected type, so the
  use is upward. Where no meet exists (a ground type against another, two data
  names) no cast is written and the checker refuses, as it does today for
  `EN-13`'s six (`lib/lowering/tal/check.chiral:87-89`).
- **Non-goals:**
  - A checked cast. `eval`'s arm is the identity and is this element's; the
    test of the value against the target, the blame result and the data-table
    argument are `enforcement/N13`'s element, `E348` (minted at `c974db45`), and passing that argument and
    answering the blame at `E343`'s call site is `E343`'s, the split
    `docs/elements/specs/E218-eval-ops-SPEC.md:78` (row 20, audited at
    `7b55b778`) records (design §5 Q4, DEFERRED).
  - The check on the shipping path: design §5 Q3, `E18` and `enforcement/N8`.
  - The frame slot each cast's register keeps after erasure (K6): `emitted-speed/X19`.
  - The `E330` renames (`records/author-calls.md:782`): whichever of the two
    builds second re-spells (§5).

## 2. What the code forces

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `lib/lowering/tal/check.chiral:68-99`, `tal-ty=?`, `targs=?`, `tys=?` | one relation replaced by the §7.1 order | the three are the whole relation; every comparison calls them (`:156`, `:175`, `:222`, `:240`) and each passes the produced type first | agrees |
| `check.chiral:139-145`, `ck-scrut-dn`; `:131-137`, `ctor-dn` | the word arm (`:142-144`) goes | `ctor-dn` has no other caller (grep, `lib/` and `prog/`), so it goes with the arm | constrains (K4) |
| `check.chiral:225-229`, `ck-handle?` | the word arm (`:228`) goes; the lowering casts the handle | every slot operand reaches `mk-slot-get`/`mk-slot-put` (`lib/lowering/upper/lower.chiral:232-259`) through `expr-args` (`:317-326`) against the prim's domain, a carrier type fixed by `buf-fixed-ty` (`lib/module/loader.chiral:566-591`); a cast written in `expr-args` covers the handle with no slot-specific code | agrees |
| `check.chiral:195-206`, `ck-con` | not named | the annotation's data name is checked (`:197-199`) and its argument list is not; field types come from the declaration, and `DData` carries no parameter list (`lib/lowering/tal/ssa.chiral:53`), so a present list on an `i-con` annotation is a narrowing no rule checks | constrains (K2) |
| `lib/lowering/tal/ssa.chiral:27-37`, `Instr` | one constructor | ten forms; `i-cast` appended last keeps every existing tag | agrees |
| the exhaustive `Instr` matchers | four consumers: `check`, `erase`, `eval`, `optimize` | `check` `ck-instr` (`check.chiral:246`); `erase` three, `erase-instr` (`lib/lowering/tal/erase.chiral:294`), `erase-instr-onto` (`:338`, a wildcard at `:359`) and `tp-instr` (`:435`); `eval` `eval-instr` (`lib/lowering/tal/eval.chiral:165`); `optimize` `fold-instr` (`lib/lowering/upper/optimize.chiral:100`), `uses-instr` (`:150`), `rmap-instr` (`:208`), and `droppable?` (`:175`) through a wildcard; `E343`'s `lib/lowering/tal/rewrite-check.chiral` prints all ten once built (`docs/elements/specs/E343-rewrite-check-SPEC.md:164`) | constrains (K3) |
| erase's arm | "a register move or nothing" (design §3 item 5) | `erase-fn` already renames a transparent constructor's destination to its source (`erase.chiral:509-519`, `tp-pair`, `tp-resolve` at `:489-493`, applied through `optimize`'s `rmap-block`); NInstr has no move (`lib/typing/erased-nf.chiral:28-41`) | constrains (K3): the cast erases to nothing by that renaming |
| `lower.chiral` emission points | a cast helper at seven points and at a word scrutinee | a produced value meets an expected type at four places: each argument in `expr-args` (`:324`, which carries call, prim, constructor-field and slot operands), the returned register in `tail` (`:401`), and the scrutinee in `expr-case` (`:363-364`) and `tail-case` (`:406-407`); a call's annotation is its signature's result (`emit-call`, `:338-345`), so `ck-app`'s comparison is reflexive and needs no cast | constrains (K1) |
| `expr-con`, `lower.chiral:347-355` | "writing known arguments" (design §6 Size) | under K2 a present list on `i-con` is unchecked, so `expr-con` keeps `(tt-data dn nil)` at `:355` and the cast at the consumer writes the arguments | constrains (K2) |
| `lower.chiral` and `check.chiral` sharing the order | not named | `lowering/tal/check` is outside the compiler closure (`tools/test/tal-check.sh` G18, 0 occurrences of `def ck-prog` in a 1,110,879-byte blob, run 2026-11-19), so `lower` cannot import it without pulling it in | constrains (K1): the producer computes a meet and an identity of its own, the checker the order; the checker re-verifies the producer's every cast |
| Phase 22, `tools/test/tal-check.sh` | three rows into pairs, a transitivity row, two pairs and mutants, about 110 lines of shell | unregistered and green, 21 ok / 0 FAIL (run 2026-11-19); `records/author-calls.md:546` ruled every gate chirality, the shell tier frozen, and shell gates port under `enforcement/N39` (`docs/arcs/enforcement-arc.md:593`) by `N10`'s protocol (`docs/arcs/parts/enforcement-N10.md:238-247`); `prog/gate-registration.chiral:850-852` refuses a new shell entry | constrains (K5): the rows land native, after a port |
| `tools/test/samples/e314/mut/M23.new` and `.old` | not named | Phase 116's `M23` needle is `eval-instr` whole, 65 lines (`tools/test/guard-audit.sh:144`) | constrains (K3) |
| the emitted bytes | "a fixpoint and a promoted binary" (design §6 Size) | the frame is `8 * nregs` (`lib/lowering/x64/mach.chiral:57`); a cast takes a fresh register (`ssa-fresh`, `lower.chiral:161`) that the renaming leaves unused, so every function holding a cast emits a larger frame immediate | constrains (K6) |

**Constraints carried into §3.**

- **K1, the producer's helper.** Three definitions in `lower.chiral`, each under
  an `l-` name (none taken, grep 2026-11-19), placed above the walker
  (`:273`): `l-ty-same?` (structural identity), `l-ty-meet` (the greatest
  lower bound under §7.1's order: `tt-word` meets anything to the other side;
  one ground type meets only itself; two `tt-data` of one name meet at the other
  side's list when one list is empty, else pointwise at one length; anything
  else has none), and `l-coerce r ty ex instrs st`, which answers the register
  unchanged when the meet is absent or identical to `ty`, and otherwise a fresh
  register defined by `(i-cast d r m)`. Called at the four sites above, the
  case sites with the target `case-sty` already recovers (`:183-191`). *Probe*:
  this helper and those four call sites, with the checker of K2-K4 and §7.1,
  write 8,354 casts over the compiler's 2,049 TFns and `fold` keeps all 8,354.
- **K2, `ck-con` refuses a present argument list** on its annotation, with the
  message `con: an annotation carries no argument list`. `:541` has the
  lowering write an `i-cast` at each argument-list narrowing, and the catalog
  row lets a value leave an absent list only at a written cast (design §6). A
  constructor's fields come from a declaration with no parameter list
  (`ssa.chiral:53`), so the value it builds sits at an absent list, and a
  present list on its annotation is a narrowing no rule checks and no cast
  carries. K2 is that ruling applied at `i-con`, the one instruction that
  writes a data annotation with no typed source; the only alternative the
  ruling leaves, checking the list against the fields, has no parameter list
  to substitute into. *Probe*: no refusal added over the compiler (1,988 either
  way), since every producer of `i-con` writes `nil` (`lower.chiral:231`, `:355`;
  `optimize.chiral:254`; `optimize.chiral:92` writes the folded prim's own
  annotation, a `Bool` result with no list). Phase 145's `G7` and `G15` change
  meaning with it (§4).
- **K3, the matchers.** `check`: one arm, accepted when the target is below the
  source's type. `eval`: dst takes src's value, written over `E218`'s `eval-instr` (its `lits` and halt threaded as every arm, `E343` step 1's `ev-` names), and nothing more (`E218-eval-ops-SPEC.md:78`, `:155`). `erase`: `tp-instr` pairs dst
  with src, `erase-instr-onto` answers its tail, `erase-instr` refuses with
  `cast: an i-cast reached erase-instr` (it is unreachable, and a silent arm
  there would hide a rename that failed). `optimize`: `fold-instr` copies src's
  constant to dst (`dispatch`, `:136-142`, reads a scrutinee register's
  constant, and the case scrutinee is now a cast's dst), `uses-instr` counts
  src, `droppable?` drops an unused cast, `rmap-instr` renames both. `E343`'s
  printer, where built: one line. `M23.new` and `M23.old` re-cut with the arm
  in both, in the commit that adds it.
- **K4, dead code goes.** `ctor-dn` with the word arm; `tal-ty=?`, `targs=?`
  and `tys=?` once nothing calls them.
- **K5, the gate is ported before its rows move.** Step 1 ports
  `tal-check.sh` whole to a native judge under `N10`'s protocol and registers
  it; steps 2 and 3 change rows only in chirality.
- **K6, bytes move.** Phase 25's R6 (`tools/test/apply-word.sh:38-53`) reads its
  base revision stale after the promotion by that file's own rule; Phase 61's
  `Q` (`prog/gate-region-buffer.chiral:331`) and Phase 58's corpus are re-taken
  where they move. *Probe*: Phase 61's 66 fixtures list 391 lines differently
  across 17 of them (register numbers and `enter nregs=`), `q_no_buffer` lists
  identically, row `A4` holds, and all 386 `tc` lines and 45 `absent` lines are
  as at base.

**Refusals:** none. `status: draft`.

**Prior art.** The order and the downward-only cast are
[[decisions/decision-tal-word-top]] §6's pins: the JVM verifier's upward
`isAssignable` (`FD-14`), MLton RSSA's subtyping (`FD-16`). The cast as a typed
term that costs nothing at runtime is `FD-17` item 5, quoting SYSTEMFC:49-51
("coercions are erased before running the program") and GHC removing them at
Core to STG (GHCCORETOSTG:218); K3's erasure by renaming is that removal in this
tree. Blame at the cast that exists is `FD-17` item 6 (BLAME:1169, :1194-1195),
the claim `N13` reads. Placing the cast at the meet of produced and expected is
the cast-insertion step of gradual typing; no `FD` row pins a source for it
(design `:302`'s owed `research` run), so nothing above leans on one, and the
owed source is returned here again: Siek and Taha, "Gradual Typing for
Functional Languages" (2006), its cast-insertion translation.

## 3. Change plan (ordered, commit-sized)

### Step 0: base reads (no commit)

- **Read the base.** The builds ahead (`E338` through `E343`) land first. Read,
  at the build's base: whether `E344` is built (Phase 141 in
  `tools/test/run-tests.sh`, `prog/optimizer-census.prog` deleted by its step
  3); whether `E343` is built (`rewrite-check.chiral`, Phase 140) and `E218`
  (eval rewritten, `M23` re-cut by them); whether `E330` is built (every
  `lowering/tal` path, `TalTy`, `tal-ty=?` and `tal-check.sh` re-spelled under
  `records/author-calls.md:782`; use its spellings throughout); and the phase
  numbers registered and claimed (145 is first free at this writing: `run_phase`
  lines reach 135, SPECs claim 140 `E343`, 141 `E344`, 142 `E218`, 143 `E346`
  (`d22cb27f`) and 144 `E347` (`9d0f7162`); `Phase 145` occurs nowhere under
  `docs/`, `records/`, `tools/` or `.planning/`, grep 2026-11-19 at `fca4c3f8`).
  Take the first free under `run-tests.sh:357-363` and re-spell 145 if it moved.
- **Re-take the baselines.** The census as `opt-census.sh` runs it, where it
  still exists (`tfns=2049 ok=1988 err=61`, one class, at `c7347320`), or Phase
  141's verdict and residue; Phase 61's `tc` lines over its 66 fixtures (386,
  all `ok`, at `c7347320`); every needle a gate holds into the seven `lib/` files
  this element edits, counted with `grep -cF` (`n-ary-return.sh:127-130`,
  `region-buffer.sh:126`, `:145`, `transparent.sh:97-107`, `op-agree.sh`,
  `span-over.sh:587-589`, `extern-honesty.sh:156`, `opt-census.sh:280-283`
  and `diag.sh:260` into `check.chiral`, `apply-word.sh:305-327`,
  `capture-fields.sh:218-220` and `defunc-blame.sh:325-358` into
  `closconv-driver.chiral`, E333's and E344's mutants), so steps 2 and 3 can
  show each still matches once.
- **Size:** reads only.

### Step 1: port `tal-check.sh` to a native judge, Phase 145

- **Targets:** `prog/e345-check-rows.prog` (new), `prog/gate-written-casts.chiral`
  (new), `tools/test/written-casts.sh` (new), `tools/test/run-tests.sh`,
  `tools/test/census/gate-reach.chiral:66`, `prog/gate-registration.chiral:697-701`,
  `records/enforcement-arc.md`, `tools/test/tal-check.sh` (deleted).
- **Change:** `N10`'s protocol (`enforcement-N10.md:238-247`), no `lib/` edit.
  `N39`'s row has each port keep its phase number (`enforcement-arc.md:593`);
  `tal-check.sh` holds none, its claim on 22 retired inside Lane B's reserved
  band (`tal-check.sh:5-15`, `run-tests.sh:361-369`), so the port takes the
  first free.
  1. The probe carries `tal-check.sh`'s fixture (its heredoc, `:150-330`) as a
     tracked root and prints one verdict line per TFn, asserting nothing.
  2. The judge, on `E208`'s floor (`lib/evidence/gate-judge.chiral`), modelled on
     `prog/gate-region-buffer.chiral`, built by the promoted binary and importing
     no `lowering/` module, so its closure holds nothing that defines what it
     judges (`records/author-calls.md:545`), holds `G1` to `G16`'s wanted verdicts as
     constants, reads `G17`'s file list and `G18`'s compiler blob from the front
     end's lines file, and judges `M1`, `M2`, `M3` over probes the front end built
     from a scratch `lib/` with `tal-check.sh`'s three needles (`:447`, `:464`,
     `:479`), each refused when it matches other than once.
  3. Before the switch, `tal-check.sh` and the judge run on the base and the
     three mutants and their per-row vectors agree row for row, 21 rows each;
     the commands, the commit and both vectors go in one `records/enforcement-arc.md`
     row (six fields).
  4. One commit adds the probe, judge and front end, registers
     `run_phase 145 "the erased word leaves at a written cast (E345)" written-casts.sh`,
     repoints `run-tests.sh:361-369`'s note on `tal-check.sh`, deletes
     `tal-check.sh` and its `gate-reach.chiral:66` entry, and retargets
     `gate-registration.chiral`'s `M7` (`:697-701`) at a script still declared
     out (`map-integrity.sh`, `gate-reach.chiral:51`), re-pinned at what it
     measures (it reads `G3:bad G6:bad` today). `rg-seed` (`:853-862`) is the
     record of `b1567cb` and keeps the name unless Phase 41's witness reads a
     seed name with no file as red, in which case the entry goes in this commit.
- **Size:** M. Probe about 200 lines, judge about 220, front end about 90,
  witness and registration about 10; minus 493.

### Step 2: `i-cast` and the producer's casts (promotion P1)

- **Targets and changes:**
  - `lib/lowering/tal/ssa.chiral:37`: `(i-cast (dst I64) (src I64) (ty TalTy))`
    appended to `Instr`; the `tt-word` comment (`:18-21`) rewritten to name the
    cast as the way out of the word.
  - `lib/lowering/tal/check.chiral`: `tal-ty<=?` and `tys<=?` added beside the
    live relation (the §7.1 order, cased on the expected side:
    `tt-word` answers true, a ground type its own, `tt-data` one name and an
    empty expected list or `tys<=?` pointwise); `ck-instr`'s `i-cast` arm: the
    source unbound refuses `cast: unbound source register`, a target not below
    the source's type refuses `cast: the target is not below the source`, else
    dst is bound at the target. Every other comparison still reads `tal-ty=?`.
  - `eval.chiral`, `erase.chiral`, `optimize.chiral`: K3's arms; `M23.new` and
    `M23.old` re-cut over `E218`'s and `E343`'s text; `E343`'s printer arm
    where built. Where `E218` has not landed, the arm is the identity over
    today's signature and `E218`'s step 2 threads `lits` and the halt through it
    (`E218-eval-ops-SPEC.md:155`).
  - `lib/lowering/upper/lower.chiral`: K1's three definitions and four call
    sites; the comments that name word-compatibility (`:46-48`, `:171-176`,
    `:358-359`) rewritten to name the cast.
  - `lib/lowering/upper/closconv-driver.chiral:129`: the comment naming
    `ck-scrut-dn`'s recovery reads "`case-sty` recovers that name and the
    lowering casts the scrutinee to it".
  - Phase 145 rows of §4's step 2 set, with the fixture
    `tools/test/samples/e345/p1.prog` and the second probe
    `prog/e345-lower-rows.prog` (compile-front, `compile-fn` per def as
    `prog/e259-region-buffer.prog:121-128` does, `ck-fn` under `prog-fns` as
    `:130-138`, the cast count, then `back-program`).
- **The build rule.** `ssa`, `lower`, `erase`, `optimize` and `closconv-driver`
  are in the compiler closure (`lower`, `optimize` and `erase` at
  `lib/lowering/compile-back.chiral:15-17`, `ssa` through `lower.chiral:21`,
  `closconv-driver` through `lib/lowering/compile-front.chiral:21`), so
  this step owes [[working-discipline]]'s recipe: build-new, test, promote, a
  non-empty check before every `cmp`, stop at `C4`. The lowering now emits
  casts and the compiler's own blob holds sites it reaches, so `C1` (emitted by
  the cast-free lowering) differs from `C2`, and the first agreement expected is
  `C2 == C3`. One lib-touching build in flight at a time; a build on an older
  base is re-run on HEAD before it lands.
- **Acceptance at this step:** census or Phase 141 exactly as at step 0 (the
  relation is unchanged and every cast checks; *probe*: 1,988 of 2,049); Phase
  140 green (casts flow through `fold` and `tal-eval` alike); Phase 61's `tc`
  lines and `MB` red sets as at step 0, its listing rows `A1` to `A4` and `T9`
  green, `Q` re-pinned only if its ELF moved; Phase 58's corpus re-recorded if it
  moved; Phase 116 green with the re-cut `M23`; Phase 65 green; every needle of
  step 0 matching once; the self-compile's peak heap and wall clock printed
  beside step 0's (the `E263` precedent, `4b05b72b`). Phase 25's `R6` reads red
  as its stale-pin signal until step 2b.
- **Size:** L. `lib/` about 110 lines (ssa 2, check 25, eval 4, erase 6,
  optimize 9, lower 55, comments 10); `M23` two files; Phase 145 about 200
  (probe rows, fixture, judge rows, front-end mutants).

### Step 2b: Phase 25's base revision (one commit after P1)

- **Target:** `tools/test/apply-word.sh`, `E185_BASE_REV` and its note.
- **Change:** the default reads P1's commit, with the note on the move appended
  in the form of the eighth (`03b22f6a`), measured first: the binary before P1
  and the one P1 replaced emit the fixture alike, so R6 was red for this change
  alone.
- **Size:** S.

### Step 3: the relation, the wildcard and both word arms

- **Target:** `lib/lowering/tal/check.chiral`; Phase 145's rows and mutants.
- **Change:** `ck-args` (`:156`), `ck-app` (`:175`, `tys<=?`),
  `ck-carrier-in?` (`:222`) and `ck-bytes-handle?` (`:240`) read the order;
  `ck-scrut-dn`'s word arm (`:142-144`) and `ctor-dn` (`:131-137`) deleted;
  `ck-handle?` reads `(ck-carrier-in? ce got dns)` for every bound type
  (`:228`); `ck-con` refuses a present list (K2); `tal-ty=?`, `targs=?`,
  `tys=?` deleted; the B1 and B3 comments (`:65-67`, `:78-89`, `:117-129`) and the
  E259 note (`:209-215`) rewritten to state the order and the cast.
- **The build rule.** `check.chiral` is outside the compiler closure at
  `c7347320` (G18), so this step builds no compiler. Re-read G18 at the base:
  if `check` has entered the closure, the step owes build-new and a promotion,
  and `C1 == C2` is expected since the checker emits nothing.
- **Acceptance:** with `E344` built, Phase 141 green with its residue file
  unchanged (any refused TFn is this element's defect and stays out of the residue, per
  `docs/elements/specs/E344-tfn-census-SPEC.md:198-214`); without it, the census
  at step 0's accepted count with the one class (*probe*: `ok=1988 err=61`).
  Phase 61's `tc` lines all `ok` and its `MB` red sets as at step 0 (*probe*:
  `MB14` reds the same 23 lines over 20 fixtures either way); Phase 65
  unchanged (design `:389`); Phase 145 at §4's step 3 set; every needle of step
  0 into `check.chiral` (`n-ary-return.sh` `MN6`, `MN7`, `region-buffer.sh`
  `MB14`, `opt-census.sh`'s `M3` where it still exists, `diag.sh:260`, `E344`'s
  mutants) matching once.
- **What the probe did not reach.** The 61 TFns refused under `def-sigs` stop
  at their first `call: unknown tal function`, so whatever follows that call in
  each was never read under the stricter relation. Under `ck-prog`'s `CEnv`
  (`prog-fns`) they resolve and are read whole, so Phase 141 at this step is
  their first measurement. A refusal there is a missing cast in this element's
  lowering and is fixed in step 2's producer (a new promotion) before step 3
  lands, never entered in the residue.
- **Size:** M. `check.chiral` about minus 45 and plus 15 with comments; Phase 145
  about 120 (rows, pairs, mutants).

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]]: build-new, test, promote, generations from the same
> blob until two consecutive agree, a non-empty check before every `cmp`, a stop
> at `C4`. A comment-only edit counts.

## 4. Conformance gate

- **Baseline:** at `c7347320`, `tal-check.sh` 21 ok / 0 FAIL, unregistered; the
  census `tfns=2049 ok=1988 err=61`; the relation alone, scratch, `ok=716
  err=1333` in five classes (295 argument, 313 con field, 543 return, 156 case
  on non-data, 26 unknown call), which is the design's §7.2 figure re-taken.
- **Named phase:** Phase 145, `tools/test/written-casts.sh` driving
  `prog/gate-written-casts.chiral`. Phase 141 is the compiler-wide acceptance.
- **Rows.** `TFn` rows are hand-built in `e345-check-rows.prog` over
  `tal-check.sh`'s data world plus a constructor-less `Buf`; `P` rows read
  `e345-lower-rows.prog` over `tools/test/samples/e345/p1.prog`.

| row | step | reads | wanted |
|---|---|---|---|
| G1-G18 | 1 | `tal-check.sh`'s rows, ported | as `tal-check.sh` today |
| C1 | 2 | cast `tt-word` to `tt-i64` | ok |
| C2 | 2 | cast `tt-i64` to `tt-str` | `cast: the target is not below the source` |
| C3 | 2 | cast `(Lst nil)` to `(Lst (i64))` | ok |
| C4 | 2 | cast `(Lst (word))` to `(Lst (i64))`, one cast at depth | ok |
| C5 | 2 | cast `tt-i64` to `tt-word` (upward stays implicit) | refused, C2's message |
| C6 | 2 | cast from an unbound register | `cast: unbound source register` |
| F1 | 2 | `fold` over `r0 = con Lst lnil (Lst nil); r1 = cast r0 (Lst (i64)); case r1` with an `lnil` and an `lcons` arm | the case dispatches through the cast: no `tt-case` left, the `lnil` arm's body in its place (`fold-block`, `optimize.chiral:125-136`; a `const word` source would fold nothing, since `fold-instr` keeps a constant only at `tt-i64`, `:102`) |
| D1 | 2 | `optimize` over a TFn with an unused cast | the cast dropped (instruction count) |
| D2 | 2 | `optimize` over a used cast, then `ck-fn` | ok |
| E1 | 2 | `tal-eval` through a cast | the source value, 5 |
| X1 | 2 | `erase-fn` of a TFn with a cast beside its uncast twin | equal instruction counts; the return reads the source register |
| P1 | 2 | the lowering of `p1.prog`: cast count, every `tc` line, `back-program` | `casts=<N>` pinned at step 2 and above zero; every `tc` ok; back ok |
| P2 | 2 | `p1.prog` compiled by the promoted compiler and run | its pinned output |
| R1 | 3 | transitivity of `tal-ty<=?` over every triple of a 12-type universe (four ground, `(Lst nil)`, `(Lst (i64))`, `(Lst (word))`, `(Lst (str))`, `(Lst ((Lst nil)))`, `(Lst (word word))`, `(Box nil)`, `(Box (word))`) | 0 violations |
| R2 | 3 | reflexivity over the same universe | 0 violations |
| R3 | 3 | six directed pairs over design §2's types | `true false false false true false` in the order `i64<=word`, `word<=i64`, `word<=str`, `i64<=str`, `(List i64)<=(List nil)`, `(List nil)<=(List str)` |
| T1 | 3 | an `i64` passed to `idw : word -> word`, the result passed to `takes-str` uncast | `argument arity or type mismatch` (accepted at base) |
| G1 / G1c | 3 | `G1` uncast / with a cast before the return | `ret: type does not match declared return` / ok |
| G3 / G3c | 3 | a `tt-word` scrutinee uncast / cast to `(Lst nil)` | `case on non-data register` / ok |
| G5 / G5c | 3 | `G5` uncast / cast | `con: field arity or type mismatch` / ok |
| G6 / G6c | 3 | `G6` uncast / cast | `argument arity or type mismatch` / ok |
| G7 / G7c | 3 | a constructor annotated `(Lst (i64))` / built at `(Lst nil)`, cast to `(Lst (i64))`, returned at `(Lst (word))` | `con: an annotation carries no argument list` / ok |
| G15 / G15c | 3 | `r7` as ported, its constructor annotated `(Lst (i64))` / built at `(Lst nil)`, cast to `(Lst (i64))`, returned at `(Lst (str))` | `con: an annotation carries no argument list` / `ret: type does not match declared return` |
| G13 / G13c | 3 | a word scrutinee over one of two constructors, uncast / cast | `case on non-data register` / `non-exhaustive tal case` |
| G14 / G14c | 3 | a word scrutinee whose arm names no constructor, uncast / cast | `case on non-data register` / `case branch is not a constructor of the scrutinee type` |
| H1 / H1c | 3 | `i-sget` on a `tt-word` handle / cast to `(Buf nil)` first | `slot: the handle is not a buffer carrier at this width` / ok |

`G2`, `G4`, `G8` to `G12`, `G16` to `G18` keep their wanted verdicts at step 3;
`G11` loses its `[M1]` mark. `G7` and `G15` are the two ported rows whose
constructor carries a present list (`tal-check.sh:233-236`, `:284-287`), so K2
refuses both first and the present list moves to a cast in `G7c` and `G15c`.

- **Mutants, each actually run.** `lib/` mutants are a scratch copy with one
  needle edited, matched once or refused, and the probe built over it; none
  needs a mutant compiler, since every row reads a probe.

| mutant | step | edit | reddens |
|---|---|---|---|
| M1, M2, M3 | 1 | `tal-check.sh`'s three | its pinned sets: G3 and G13 (G11 holds); G1, G5, G6; G15 |
| MC1 | 2 | the cast arm tests `(tal-ty<=? sty ty)` | C1, C3, C4 refuse; C5 accepts |
| MF1 | 2 | `fold-instr`'s cast arm pops dst | F1 |
| MD1 | 2 | `droppable?`'s cast arm removed | D1 |
| MU1 | 2 | `uses-instr`'s cast arm answers `acc` | D2: `cast: unbound source register` |
| ME1 | 2 | `eval`'s arm binds `(v-i64 0)` | E1 |
| MX1 | 2 | `erase-instr-onto`'s cast arm removed | X1, P1 (`cast: an i-cast reached erase-instr`) |
| MP1 | 2, 3 | `l-coerce` answers the register unchanged | P1's count at step 2; P1's `tc` lines too at step 3 |
| M1 | 3 | retired: its subject, the recovery, is deleted, and a mutant of deleted code is run by nothing | |
| MR1 | 3 | `tal-ty<=?` answers true for a `tt-word` produced side | R1, R3, T1 |
| MR2 (was M2) | 3 | an empty produced list answers true as well | R1, G1, G5, G6 |
| M3 | 3 | two present lists answer true without the pointwise test | G15c (G15 refuses at K2 first under it) |
| MS1 | 3 | `ck-scrut-dn`'s word arm restored | G3 |
| MH1 | 3 | `ck-handle?`'s word arm restored | H1 |
| MK1 | 3 | K2's refusal removed | G7 |

- **Done when:** Phase 145 is green with every row above and every mutant red
  exactly where pinned, Phase 141 (or the census, without `E344`) accepts what
  it accepted at step 0 with nothing added to any residue, Phases 25, 58, 61,
  65, 116 and 140 are green, and P1 converged at `C2 == C3` or earlier.

## 5. Residue and links

- **Deliberately unbuilt:**
  - The checked cast, `eval`'s arm testing the value against the target:
    `enforcement/N13`'s element `E348` with its blame result and data table, `E343`
    owing the caller side (`E218-eval-ops-SPEC.md:78`); its revisit takes the T1
    read at each cast site, and the arm is one arm so its checked form replaces
    it (design §5 Q4).
  - The frame slot a cast's register keeps after renaming, 8,354 over the
    compiler (*probe*): `emitted-speed/X19`, which retires slots.
  - `ck-prog` on the shipping path: `E18`, `enforcement/N8` (design §5 Q3).
  - The owed `research` run for a pinned cast-insertion source (design `:302`, §2 here).
- **Doc tier, owed on the way out:** a `revisit` of
  `docs/decisions/decision-erased-word-level.md:29-35`, `:64-68` (design `:300`);
  `docs/decisions/decision-preserve-check.md:50`, which cites `tal-ty=?`'s first
  arm; [[banks/erasure]] shard F (`:83`) gaining transitivity (design `:301`);
  `docs/arcs/enforcement-arc.md:593`'s `N39` row noting `tal-check.sh` ported here;
  every doc citing `tal-check.sh` repointed (`ledger-lint` lists them).
- **Seams, and what each re-expects:**
  - `E344` (ahead): its Phase 141 holds at step 2 by an unchanged relation and at
    step 3 by the casts; its residue gains nothing; any `tfn` line step 3 makes
    it print is this element's. Its CM mutants' needles are re-counted at step 0.
    Its step 3 repoints comments in `tal-check.sh` (`:74`, `:395-396`,
    `E344-tfn-census-SPEC.md:382-386`): landed first, step 1 ports the file as
    it stands; after step 1, those edits have no file and lapse.
  - `E347` (Phase 144, `9d0f7162`): the phase this SPEC first named. Both
    append a `run_phase` line to `tools/test/run-tests.sh`, and neither touches
    the other's `lib/` files; 144 lands before 145 under the first-free rule.
  - `E343` (ahead): Phase 140 reads `tal-eval` over each rewrite; `eval`'s
    identity arm and `fold`'s constant copy keep both sides alike; its printer
    gains the cast's line.
  - `E333` (ahead): `fold-prim` and `fold-cmp` untouched (design `:314`); its
    needles re-counted.
  - `E218` (ahead, Phase 142): the `eval` arm is written over its `eval-instr`
    signature and stays the identity (its row 20); `M23` re-cut over its text.
  - `E330`: whichever lands second re-spells: `tal-ty<=?`, `tys<=?`, the two
    `cast:` messages and Phase 145's paths under `lower`; `E330`'s rename of
    `tal-check.sh` lapses if step 1 landed first.
  - `E348` (`enforcement/N13`, minted `c974db45`, SPEC scaffolded `44ddb248`):
    the cast keeps its `ty`, argument lists included, so T1's arm tests the
    deep claim at the site; its data table comes from the `ccout` Sig, whose
    `$clo` this element's dispatcher scrutinee casts name
    (`docs/arcs/parts/enforcement-N13.md` §7.1 item 5). Its `M-cast-target`
    falsifier edits this element's lowering to write one word-to-data cast at
    another data type's name, so it needles a cast `l-coerce` writes (a case
    site's, where the target is a data name); its arm replaces this element's
    identity arm whole.
- **Follow-on:** none minted here.
- **Related:** [[arcs/parts/enforcement-N15]], [[decisions/decision-tal-word-top]],
  [[decisions/decision-erased-word-level]], [[banks/erasure]],
  `records/author-calls.md:540`, `:541`, `:546`, `:782`, `FD-14`, `FD-16`, `FD-17`,
  PRB-70, PRB-74, `E18`, `E185`, `E259`, `E263`, `E265`, `E330`, `E333`, `E343`,
  `E344`, `E347`, `E348`, `enforcement/N10`, `N13`, `N39`, `emitted-speed/X19`.

⚑ *2026-11-19, from `E368`'s SPEC (`lowering-and-emit/LE71`): if this element lands after `E368`, the cast rules E3t and C-el and refusal rows RC2 and RC3 (an `i-cast` whose target holds an element fact, or `E346`'s `tt-rng`, `tt-ix` or `tt-ghost`) are this element's to write; this SPEC does not state them yet, so a `revisit` of it against `E368` is owed before it builds.*
