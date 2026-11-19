---
row: enforcement/N82
arc: enforcement
title: a case with no arm for its scrutinee's constructor never runs on to a value; the lowering refuses a synthesized case whose arms miss a declared constructor, and the emitter's no-match tail ends through the invariant guard
kind: law
origin: new
req: 7
status: audited
updated: 2026-11-19
---

# enforcement/N82: a synthesized case with no matching arm stops, never runs on

> One roster row worked up by the `element-design` run, before any element
> number exists. Measured at `a504811f`, 2026-11-19, `lib/` clean in the
> working tree. No probe ran and no compiler was built: every claim below is a
> read of the tracked source at that commit. `pack.py enforcement/N82 --start`
> scaffolded this file and moved the roster row to `designed`; its bundle
> printed `E365`'s SPEC bundle in place of this row's, so the inputs were read
> by hand (reported for `enforcement/N81`, the scaffolder's row).

## 1. The obligation

- **The row:** a compiled program never takes a case's no-match path and
  returns a value. Where the compiler can see that a case it synthesized lacks
  an arm for a declared constructor, it refuses the compile by name; where it
  cannot, the no-match path ends through one stated exit.
- **Serves:** requirement 7 of [[arcs/enforcement-arc]], "Every rewrite the
  optimizer adopts, and every translation that changes emitted code, carries
  evidence that its output means what its input meant, and a rewrite or
  translation without that evidence is refused"
  (`docs/arcs/enforcement-arc.md:487-488`). A dispatcher lacking an arm is a
  translation whose output does not mean its input. Requirement 3 (`:126`) asks
  the checker's verdicts to agree with the compiler, another subject. The
  disagreement here, the reference evaluator stopping on the no-match path and
  the emitter returning (§2), is the goal's third observation below, the
  reference interpreter and native code computing one value, whose pair is
  `enforcement/N13`'s.
- **Goal:** [[goals/enforcement]], condition 3, "every adopted rewrite is
  checked", observed in part by "the folder, the reference interpreter and
  native code computing one value" (`docs/goals/enforcement.md:46-51`).
- **Problem owned:** PRB-129 (`records/lenses/problems.md:1808-1818`), claim
  "A compiled program computes what its checked source means, or stops."

## 2. What the tree holds

### The bank

No bank names match coverage below the kernel. [[banks/erasure]] shard E
banks `$clo` and its dispatchers, `$applyn1` among them, as built by `E256`
(`docs/banks/erasure.md:82`), and says nothing of an arm's coverage;
[[banks/profile]] names source case coverage as a pillar refused at every load
(`docs/banks/profile.md:182`). [[bug-classes]] holds the source-level row, "a case arm falling through",
answered by construction and `jg-nonexhaustive` (`docs/definitions/bug-classes.md:443`);
it says nothing about a case the compiler writes after the check. None is
owed: the concept is one coverage test and one tail, each with a home below,
and no shard elsewhere carries a part of it. The class is named for the
register in the report.

### Where a case with no default reaches the image

| what exists | where | rung | reached by |
|---|---|---|---|
| the kernel's coverage check on source cases | `lib/typing/kernel.chiral:1519`, refusal at `:1756` | ENFORCED for source | every source `case` |
| `$applyn1`, the one dispatcher with no default; `n > 1` takes the one-at-a-time default | `lib/lowering/upper/closconv.chiral:1461-1463` | IMPLEMENTED | every program with a closure (`E256`) |
| `$clo`'s constructors and `$applyn1`'s arms, both from the same `gs` (`u-in?` answers `true` at `n = 1`) | `lib/lowering/upper/closconv-driver.chiral:254` (`gs`), `:258` (the data), `:248` (the dispatcher); `closconv.chiral:1450-1457` | IMPLEMENTED | covered by construction on the base |
| `E256`'s probe: a one-arm case with no default per dispatcher arm, lowered to test the arm, never shipped | `lib/lowering/compile-back.chiral:395`; SPEC `docs/elements/specs/E256-closure-dispatch-one-closure-sum-SPEC.md:258` | IMPLEMENTED | `probe-disps` when a dispatcher skips (`compile-back.chiral:406-414`) |
| the lowering's case: `tail-case` and `build-outline` each hold the data's full constructor list `ctors` beside the arms, and call `tail-branches` and `tail-default`; `tail-default` takes neither list today (`:428-431`), so the test passes both in or sits at its two callers | `lib/lowering/upper/lower.chiral:403-414`, `:378-387` | IMPLEMENTED | every `lc-case` |
| a coverage-style skip already in the lowering: an arm naming no constructor | `lower.chiral:420`, `(tb-skip "branch not a ctor")` | IMPLEMENTED | the precedent for a lowering refusing a case it cannot dispatch |
| a skipped def that is reachable refuses the compile by name, with the blame chain: the prune drops every caller of a missing label to a fixpoint (`compile-back.chiral:152-153`), the entry's own loss refuses at emit (`lib/lowering/compile-emit.chiral:480`), and a label outside the prune's view halts the assembler (`lib/lowering/mach/asm-reloc.chiral:88`); an unreachable skipped def emits no code, so nothing of it runs | `lib/lowering/compile-all.chiral:57-67`, `compile-back.chiral:433-451` | IMPLEMENTED | the refusal path step 1 rides |
| the TAL checker's coverage test, `covers-all?`, refusing "non-exhaustive tal case" | `lib/lowering/tal/check.chiral:303-307`, `:325-327` | IMPLEMENTED, unreached | outside the compiler closure by the author's ruling of 2026-09-08 (PRB-70, `records/lenses/problems.md:983-994`); `enforcement/N8` owns its call site |
| the reference evaluator's no-match path: an error | `lib/lowering/tal/eval.chiral:241-243`, `(r-err "case fell through, no default")` | IMPLEMENTED, unreached by the emitter | `N23`'s comparisons |

### The fall-through, at the emitter

`emit-code` lowers a `ti-tcase` with no default as a compare-and-skip per
arm (`lib/lowering/mach/emit-core.chiral:231-251`, every arm compared) and
then a tail `(ti-ret src)` (`:529`): the no-match path **returns the
scrutinee word**, a cell pointer when boxed, the tag when not. The fused
comparison path ends the same way (`:482`), commented as a "synthesized dead
tail ... which never executes" (`:403-404`), and there `src` is the
comparison's destination, whose slot the fused path never writes (`:400-402`),
so a one-arm `Bool` case would return a stale word. This is PRB-129's face: under
`E256`'s M10 (`tools/test/closure-dispatch.sh:148`), which keeps only the
`t = 0` constructors in `$applyn1`, R8, R9, R12, R13 and R23 compute another
value and R28's refused fixture runs to 11 (`prog/gate-closure-dispatch.chiral:357-361`).

Two faster paths take a no-default case and trust coverage outright:
`table-of` (`emit-core.chiral:315-324`, an all-constant tail case of 3 or more
arms, a lookup table, `x-ltb` at `lib/lowering/x64/mach.chiral:1135`) and
`jtb-codes` (`emit-core.chiral:364-373`, 4 or more arms binding nothing, a
jump table, `x-jtb` at `mach.chiral:1199`). Each requires the arm tags dense
from 0 to the arm count, and each comment reads "coverage is total" (`:255-256`,
`:326-330`). Neither sees the declaration, so a sum with more constructors
than arms whose missing tags are the top ones passes both tests. A tag past
the table then loads 8 bytes past `x-ltb`'s table, or reads a rel32 past
`x-jtb`'s and jumps to it (`x-jtb-head`, `mach.chiral:1169-1179`): an
indirect jump to an address the code bytes choose. `$applyn1` is boxed when
any constructor carries a field, and boxed cases take neither table
(`emit-core.chiral:317`, `:366`), so M10 reaches the compare chain; an
all-nullary synthesized sum would reach a table.

### The pieces this row would end through

- `enforcement/N76`, the guard, designed and blocked on
  `records/author-calls.md:809` and `:810`: decision 10 gives a partial match
  one spelling, a pattern guard whose default arm is `(alarm S)`
  (`docs/arcs/parts/enforcement-N76.md:426-553`, its catalog row at `:572`);
  `tg-guard` is the one TAL spelling for an ending in hand-written `TIFn`s
  (`:290-293`); decision 3 lowers `alarm` to one out-of-line call to the
  class's fail routine with a status per class (`:312-317`).
- `diagnostics/L9`, open: the declared sum of alarm classes, a status per
  class (`docs/arcs/diagnostics-arc.md:310`). N76 places the compiler's own
  invariants under `invariant` (`enforcement-N76.md:501-511`).
- `enforcement/N77` (`E365`): the census of hand-written checks. Its rule E
  counts references to a `ud2` constant and rule T calls into the exit
  closure from hand-written `TIFn`s; neither reaches a tail the emitter
  writes (`docs/arcs/parts/enforcement-N77.md` §2, rules E and T).

### Ledger rung

Source coverage is ENFORCED by the kernel. Coverage of a case the compiler
writes after the check is unjudged on the shipping path: the one test that
reads it, `covers-all?`, sits outside the closure. The emitter's no-match
tail is IMPLEMENTED with the wrong semantics, a returned value
([[status-ledger]]).

### Prior art

- FD-137: Go and Rust end a bounds failure in one out-of-line routine the
  compiler targets, Go with status 2 (`records/findings.md:4473`); the
  stated exit here is that shape under `invariant`.
- FD-149: OCaml and GHC dispatch an unknown call by run-time arity
  (`records/findings.md:4984`); nothing read there treats a dispatcher's
  missing arm.
- FD-66: implicit `switch` fall-through as a source-syntax class, CWE-484
  (`records/findings.md:2197`), the source row this one sits below.
- **Queries run, nothing matched:** `records/findings.md` for `Match_failure`,
  `patError`, `incomplete pattern`, `non-exhaustive`, `unreachable`.
- **Owed, unpinned.** How published compilers lower a case's no-match path
  and whether any re-checks coverage of a match it synthesized: OCaml's
  `Match_failure` for a partial match and its omission for a total one, GHC's
  `patError`, Rust MIR's exhaustive match with an `unreachable` otherwise, LLVM's
  `switch` with an `unreachable` default. One `research` question; it informs
  §5's table limit and blocks no call.
- **Answered, FD-236** (`records/findings.md:6724`): no compiler read (OCaml,
  GHC, Rust, LLVM) refuses a synthesized match missing an arm, so step 1 has
  no precedent; GHC's obstacle, a floated case, does not reach a test at the
  lowering. Step 2's trap matches OCaml native and rustc's `trap_unreachable`
  default, where GHC and LLVM leave a no-default switch undefined. Question 5's
  check-free tables match all four; LLVM's 2023 return of the compare under
  branch-target enforcement is the condition that would reopen it.

## 3. The delta

1. **No coverage test on the shipping path for a case the compiler writes.**
   The lowering holds the declaration beside the arms at the one place every
   case lowers and does not compare them; the test that does is ruled out of
   the closure.
2. **The no-match tail returns a value.** Every no-default case ends in
   `(ti-ret src)` at the emitter, which disagrees with the reference evaluator.
3. **The two tables trust a coverage nobody established** for a synthesized
   case.
4. **No gate row** can fail on a missing synthesized arm except through
   `E256`'s M10, whose pinned set reads wrong values as its red.

Not missing: the refusal path (a reachable skip refuses by name), the
constructor lists, the fail-routine shape (N76, L9, owed by their rows).

**Verdict:** a real delta, two sites: the lowering's case and the emitter's
tail.

## 4. The shapes

### Shape A: the emitter's tail alone

- **Form.** `emit-code`'s two no-default tails (`emit-core.chiral:482`,
  `:529`) become the `invariant` alarm, one out-of-line call; `x-ltb` and
  `x-jtb` gain a bounds compare to the same alarm.
- **Costs.** One compare and branch per table dispatch on the hot path,
  where Item 16 removed it on purpose. The line can name the `TIFn` only, not
  the data or the missing constructor. Blocks entirely on N76 and L9.
- **Forbids.** Every no-match return, synthesized, hand-written or a
  representation fault. It forbids nothing at compile time: a missing arm
  ships and is silent until reached.

### Shape B: coverage at the lowering, a trap default where it fails

- **Form.** `tail-default` compares the arms' constructor names against
  `ctors`; where the case has no default and misses one, the lowering writes
  a default whose body is the `invariant` alarm, naming the def, the data and
  the missing constructors. A covering case keeps no default, so the tables'
  "coverage is total" becomes true by construction.
- **Costs.** One list walk per case at lowering. A definite compiler fault,
  known at compile time, still ships as a run-time trap. Blocks on N76 and L9.
  Hand-written `TIFn`s and the emitter's tail are untouched.
- **Forbids.** The silent run-on for every case the lowering writes.

### Shape C: coverage at the lowering, refused; the emitter's tail as the floor

- **Form.** Step 1: `tail-default` makes the same comparison and, where the
  case has no default and misses a declared constructor, skips the def with
  the reason naming the data and the constructors, beside `tail-branches`'s
  "branch not a ctor" (`lower.chiral:420`). A reachable skip refuses the
  compile by name through the blame chain. Step 2: the emitter's two
  no-default tails end through the `invariant` alarm, so the no-match path
  agrees with `eval.chiral:243` for whatever reaches it without a default
  (hand-written `TIFn`s, a value whose tag lies).
- **Costs.** Step 1 as B, and `E256`'s probe must not trip it (§5, question
  3). Step 2 blocks on N76 and L9; step 1 does not. The tail on a covered
  case is dead bytes: one out-of-line call in place of a return sequence,
  near neutral in size.
- **Forbids.** A synthesized case missing an arm leaves the compiler at all;
  a no-match path returning a value at the emitter.

### Shape D: put `covers-all?` on the shipping path

- **Form.** Run the TAL checker's coverage test over every shipped `TFn`.
- **Costs.** Puts `lowering/tal/check` in the compiler closure, which the
  author ruled out on 2026-09-08 (PRB-70); that call site is `N8`'s, under
  requirement 2.
- **Forbids.** As C's step 1, for `TFn`s, by a ruled-out route.

## 5. The call

- **Chosen: Shape C.** Requirement 7, the row's own, says a translation
  without evidence is **refused**, and coverage of a case against its
  declaration is decidable where the lowering already holds both lists, so
  the decidable face is refused at compile time, the stronger outcome PRB-129
  allows ("trap or refuse"). The lowering already refuses a case it cannot
  dispatch (`lower.chiral:420`), so the refusal is the tree's own form, and
  the reachable-skip path carries the name. The tail of step 2 is the floor
  for what step 1 cannot see, and it makes the emitter agree with the
  reference evaluator. A fails requirement 7 (the fault ships) and pays a
  hot-path compare; B ships a fault the compiler already knows; D is ruled
  out.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Trap or refuse, for a missing arm the lowering can see | RESOLVED, refuse | requirement 7's "is refused" (`docs/arcs/enforcement-arc.md:487-488`); the roster's "traps" is the triage's wording, and the trap stays, as step 2, for what the lowering cannot see |
| 2 | Does step 1 refuse anything the base compiles | RESOLVED, no by construction for `$applyn1`; a SPEC measurement for the rest | `$clo`'s constructors and `$applyn1`'s arms come from one `gs` (`closconv-driver.chiral:248`, `:254`, `:258`; `closconv.chiral:1450-1457`); source cases pass the kernel's test. The SPEC's first measurement is the self-compile and the suite with step 1 in: zero new refusals, any one a finding. `ctor-data`'s recovery for a word-typed scrutinee takes the first data declaring the arm's name (`lower.chiral:177-182`); under a name two types declare (`E322`) it can read the wrong list, and the SPEC tests it |
| 3 | `E256`'s probe is a one-arm case with no default by design | RESOLVED, a SPEC obligation | the probe must lower exactly as today: Phase 57's R15 to R29 hold unchanged. Unexempted, every probe of a skipped dispatcher would skip on step 1's test, record its arm as not lowering (`compile-back.chiral:398-399`), and the next round would take every such site out of the sum (`closconv-driver.chiral:195-197`), so the refusal would name the wrong cause. Two placements, the SPEC chooses: (a) the probe's case takes a default, the test staying where both lists sit; (b) the test sits in `lower-pool` (`compile-back.chiral:260-273`), which the probe does not call, where it sees only `compile-fn`'s output, so it restates `covers-all?` over `TFn`s or the lowering's data recovery over `NCore`, a second statement of one rule, and R1 runs through `lower-pool` |
| 4 | The stated exit and its status, step 2 | DEFERRED to `diagnostics/L9` | the `invariant` class's line and status are `L9`'s per class; the alarm's spelling is `N76`'s `tg-guard` and decision 3 |
| 5 | The tables' trust for a tag outside the sum | RESOLVED, a named limit | after step 1 every no-default case the lowering writes covers its declaration, so a table's index is in range for every well-typed value: erasure gives a constructor and an arm the same tag by one map (`ctor-tag`, `lib/lowering/tal/erase.chiral:62-65`, at `:314` and `:394`), so a value's tag is some arm's tag, and the tables take only a dense arm set (`emit-core.chiral:315-324`, `:364-373`). A tag outside the sum needs a value whose type lies: a typing fault at TAL, the typed-assembly floor's (`enforcement/N8`, requirement 2), or a fault in a translation below it, `erase-fn`'s constructor-to-tag map, whose evidence is `enforcement/N50`'s. The compare chain's tail catches either under step 2. No hot-path compare is added. Revisit if neither row is built when step 2 builds |
| 6 | Hand-written `TIFn` cases with no default | RESOLVED, step 2 covers them | the emitter's tail is the one place they reach; their count is a SPEC measurement |
| 7 | Does `N77`'s census list the emitter's tail | DEFERRED to `enforcement/N77` (`E365`) | the tail is one site written once through the guard; whether its residue holds one entry for it, reason "dead on every covered case, the floor under hand-written `TIFn`s and representation faults", is `N77`'s SPEC's to settle, relayed by the orchestrator |
| 8 | Build order | RESOLVED | step 1 touches the lowering only and lands alone, closing PRB-129's observed face; step 2 waits on `N76` built and `L9` declaring `invariant`; both are lib-touching and serialized as promotions are |

## Attack classes at the table's position

Step 2 and question 5 settle what a table does with its index, so the
position is [[banks/attack-position]] "Shard 6: the index into a table",
swept by `E267`'s SPEC audit and `text-tools/P6` (`docs/banks/attack-position.md:131-135`).
The index here is a tag the compiler wrote, never input.

| class | CWE | today | held by |
|---|---|---|---|
| an index not validated against the table | 129 | `x-ltb`, `x-jtb` index with no compare (`mach.chiral:1135`, `:1169-1179`); a missing top arm passes `table-of` and `jtb-codes` | type plus construction: step 1 makes every no-default case cover its declaration, so a well-typed tag is in range; a lying tag is the named limit of question 5, owners `N8` and `N50` |
| a range compare missing its lower bound | 839 | none, tags are unsigned from 0 | construction: a tag is a constructor ordinal, never negative; no compare is emitted to get wrong |
| a table read on a transient path past a check | 1342 | no check exists to bypass | named limit: no bounds compare is added, so no bypassable check; the tag is not a secret, and a secret-dependent dispatch is Shard 9's (`lowering-and-emit/LE55`, `E336`) |
| a secret index as an address | 208 | as above | Shard 9's, the same row |
| an offset plus a length wrapping before the compare | 190, 680 | no offset arithmetic before the index | construction: the index is the tag alone, scaled by a constant (`lea rcx,[rcx+rax*4]`, `mach.chiral:1173`) |

## 6. The mint packet

- **Elements:** one. The roster row's own obligation is the stated exit,
  which is step 2; step 1 is the stronger face for what the lowering can see.
  Neither half alone holds the law in the title: step 1 alone leaves a
  hand-written `TIFn`'s no-match path, and a tag that lies, returning a value;
  step 2 alone ships a fault the compiler already knew. Neither needs the
  other's code, and the gate is one phase with disjoint mutants (M1, M2, M4 on
  step 1; M3 on step 2). Step 1 lands first and alone, closing PRB-129's
  observed face; an element minted with `N76` built as its blocking condition
  has precedent in `E365` (`docs/arcs/parts/enforcement-N77.md` §6, its blocking condition).
- **Band:** `E184-E189` is the arc's block and all six are minted.
  **UNASSIGNED**: the next free number tree-wide
  (`docs/decisions/decision-lane-split.md:43-48`).
- **Blocking condition:** step 1, none. Step 2, `enforcement/N76` built (its
  `tg-guard` ending) and `diagnostics/L9` declaring `invariant` with its
  status.
- **Gate (sketch for the SPEC, beside `E256`'s Phase 57, whose M10 is the
  falsifier):** R1 a lowering of a case over a declared sum with one
  constructor's arm missing and no default, run in the judge's process
  through the entry question 3's placement reads (`compile-fn` under (a),
  `lower-pool` under (b)), skips with a reason naming the data and the
  constructor; R2 the same case with a default lowers; R3 under M10's
  compiler, R8, R9, R12, R13 and R23's fixtures are refused with a cause
  naming `#(applyn:1)` and the missing constructor, where today they run to
  43, 14, 150, 8 and 96; R4 Phase 57's R15 to R29 unchanged (the probe);
  R5 (step 2) a hand-built `TIFn` whose `ti-tcase` lacks the arm its tag
  takes, emitted and run, exits with `invariant`'s status and line. Mutants:
  M1 the coverage test answers covered (R1 red); M2 the test reads only the
  first constructor (R1 red on a sum whose second is missing); M3 (step 2)
  a tail back to `(ti-ret src)` (R5 red, the run returns the scrutinee); M4
  the probe's exemption removed, under (a) its default dropped (R4 red, a
  probed arm blamed).
- **Catalog row:**
  `| E<NN> | **A case with no arm for its scrutinee never runs on to a value**: the lowering compares a no-default case's arms against its data's declared constructors at its case and skips the def, naming the data and the missing constructors, so a reachable synthesized case missing an arm refuses the compile by name (E256's M10 face, PRB-129); E256's probe lowers as before; the emitter's two no-default tails end through N76's invariant alarm in place of returning the scrutinee, agreeing with the reference evaluator; the lookup and jump tables keep no bounds compare, a tag outside the sum a named limit owned by N8 and N50 | law | one out-of-line fail routine (FD-137); the dispatcher shape of OCaml's and GHC's arity dispatch (FD-149); how published compilers end a no-match path, owed research, unpinned | PAPER | enforcement requirement 7, a translation without evidence refused; records/lenses/problems.md PRB-129; lib/lowering/upper/lower.chiral:420's skip as the form; N76 decision 10, a partial match has one spelling | SH |`
- **Ledger row** (`docs/elements/ledger.md`, the section with a Cites column):
  `| E<NN> | case-coverage | design | a case with no arm for its scrutinee never runs on: step 1 the lowering's coverage test against the declared constructors, a reachable miss refused by name, the probe untouched; step 2 emit-core's two no-default tails through N76's invariant alarm; tables a named limit; R1 to R5, M1 to M4 beside Phase 57 | enforcement/N82, PRB-129, E256, enforcement/N76, diagnostics/L9 | SH |`
- **Size:** about 6 files and 170 lines. Step 1: the coverage test and its
  skip reason in `lib/lowering/upper/lower.chiral` (~25 L, against
  `tail-branches`'s 11 lines at `:416-426`), the probe's placement
  (`lib/lowering/compile-back.chiral`, ~5 L), R1 to R4 and M1, M2 in the
  judge and front end (`prog/gate-closure-dispatch.chiral`,
  `tools/test/closure-dispatch.sh`, ~70 L, at `E365`'s ~10 L per mutant).
  Step 2: the two tails in `lib/lowering/mach/emit-core.chiral` (~10 L, the
  alarm `TCode` from `tg-guard`), R5 with its hand-built `TIFn` and M3
  (~60 L).
- **Related:** [[arcs/enforcement-arc]], [[arcs/parts/enforcement-N76]],
  [[arcs/parts/enforcement-N77]], [[arcs/parts/enforcement-N63]], `E256`,
  `E365`, `diagnostics/L9`, `enforcement/N8`, `enforcement/N13`,
  `enforcement/N50`, `enforcement/N81`, `lowering-and-emit/LE55`.

### NEEDS-AUTHOR, carried out of the run

None. Question 1 rests on requirement 7's text. `:809` and `:810` reach this
row only through `N76` built, and step 1 waits on neither. `:809` touches step
2's reach: under its option (b) a guard's reaching def carries its alarm
(`docs/arcs/parts/enforcement-N77.md` §6, its gate's M10), and step 2's tail sits in
every def with a no-default case, so whether `invariant` is carried in types
under (b) is `N76`'s to settle with `:809`.
