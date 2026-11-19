---
row: enforcement/N24
arc: enforcement
title: `fold`'s rules checked once, each arm of `fold-prim` and `fold-cmp` against the instruction the backend emits and against the definition, over a boundary operand table, with a mutant per arm the table convicts
kind: tool
origin: new
req: 7
status: audited
updated: 2026-11-18
---

# enforcement/N24: `fold`'s rules checked once

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** every arm of `fold-prim` (`+ - * / %`) and `fold-cmp`
  (`=i <i <=i`) gives, on every pair drawn from a boundary operand table, the
  value the shipped binary computes for the same operation left unfolded, and
  the value the operation's definition gives. A gate derives this on each run,
  and a mutated arm reddens it.
- **Serves:** requirement 7 of [[arcs/enforcement-arc]]
  (`docs/arcs/enforcement-arc.md:487`, ⚑ `:471` until 2026-11-18), "**Every rewrite the optimizer adopts
  carries evidence that its output means what its input meant, and a rewrite
  without that evidence is refused.**" The requirement names this row as its
  second half. `enforcement/N23` is the first half. ⚑ *2026-11-18: the requirement was widened to translations by the author's ruling at `records/author-calls.md:556` and now reads "Every rewrite the optimizer adopts, and every translation that changes emitted code, carries evidence …"; its second half still names this row (`docs/arcs/enforcement-arc.md:498-503`), and `enforcement/N50` is the translation half.*
- **Goal:** [[goals/enforcement]], condition 3
  (`docs/goals/enforcement.md:46-51`, which names `N24`). ⚑ *Read condition 2 at `:29-31` until 2026-11-18; the conditions were renumbered, and condition 2 is now the refusal-with-evidence condition.*

## 2. What the tree holds

Measured 2026-09-29 at `ef3b1ba`, working tree as the author left it. Every
`file:line` below was opened this run. ⚑ *Re-taken 2026-11-18 at `f076c9e4` by the DESIGN audit: every citation was re-opened, each moved line is corrected in place with its old reading kept, and the probes were re-run with the promoted `bin/chirality-bin` (§Audit 2026-11-18).*

- **Bank:** [[banks/verification]]. Shard 7 (`docs/banks/verification.md:260-264`)
  ranks an expectation's source: external, then an independent in-house
  reference, then meaning-of-the-form hand-derived, then an
  implementation-derived golden, admissible only as a labelled regression net.
  That ranking decides this row's reference (§4 Axis 1). The status ledger
  already names the shard this row checks and says its check was cut:
  `docs/definitions/status-ledger.md:249` (⚑ `:164` until 2026-11-18), "Floor agreement of the arithmetic
  prims (by collapse)", records that `fold-prim`/`fold-cmp` and `eval-prim` are
  "separate dispatch chains over one set of prims" and that the Python tests
  "which pinned the agreement, are CUT". ⚑ *2026-11-18: the row now opens "Demoted from ENFORCED 2026-10-01" and names `N24` as an owner.*
- **Settled texts.** FD-55 in [[records/findings]], §4 "CHECKED OPTIMIZATION:
  PROVE ONCE, OR VALIDATE EVERY RUN", its table row "prove the rewrite rule
  once | Alive" and the paragraph "What it owes in chirality", which closes
  "Validating a rewrite rule once at its definition is Alive's route and fits
  `fold`, whose arms are local algebraic identities over `I64`." Cited by id,
  since its line number differs between `HEAD` and the working tree. ⚑ *2026-11-18: FD-55 opens at `records/findings.md:1475`, the Alive row is `:1514` and the paragraph `:1521`, so the row's citation now resolves at `HEAD`.*

| what exists | where | rung | reached by |
|---|---|---|---|
| `fold-prim`: five arms, each one host operator; `/` and `%` refuse `b = 0` | `lib/lowering/upper/optimize.chiral:60-67`, guards `:65-66` | IMPLEMENTED | `fold-prim-instr` `:89` |
| `fold-cmp`: three arms, each a host comparison rendered to a `Bool` constructor name | `optimize.chiral:68-73`; the folded `i-con` at `:92` | IMPLEMENTED | `fold-prim-instr` `:91` |
| fold's third rule, static case dispatch on a known constructor | `optimize.chiral:125-142` (`fold-block` `:125`, `dispatch` `:136`; ⚑ `:124-136` until 2026-11-18) | IMPLEMENTED | `fold-block`; outside this row's text, and rostered as `enforcement/N42` |
| `fold` on the shipping path | `lib/lowering/compile-back.chiral:250-254` (`opt-tfns`, called at `:275` and `:400`; ⚑ `:246-250` until 2026-11-18), import `:16`; its output goes to `erase-fn` (`:17`) | ENFORCED as a rewrite, unjudged | every compile |
| `eval-prim`: the same five host operators in a second dispatch chain, `/` unguarded | `lib/lowering/tal/eval.chiral:93-106` (`eval-prim` `:93`, its chain `eval-prim2` `:97-106`), `/` at `:104` (⚑ `:86-95` and `:93` until 2026-11-18) | IMPLEMENTED off the shipping path (⚑ read "SEEDED, zero importers" until 2026-11-18: E263's generator imports it, `prog/e263-n-ary-return.prog:28`) | Phase 65's generator; this row does not use it |
| the erase boundary: op name to the closed `Op` sum, the eight fold ops among sixteen | `lib/lowering/tal/erase.chiral:136-154`, comparisons `:143-145` (⚑ `:90-108`, `:97-99` until 2026-11-18) | IMPLEMENTED | every lowered `i-prim` |
| the emitter's choice of form: `bini:<op>` when the second operand is a tracked constant, `bin:<op>` otherwise | `lib/lowering/mach/emit-core.chiral:164-174` (⚑ `:152-161` until 2026-11-18). Each form has a resident twin, `mach-binir` and `mach-binr`, taken only with parameter residency on; the shipping `emit` turns it off (`emit-core.chiral:600-603`, `lib/lowering/x64/emit.chiral:11-12`) | IMPLEMENTED | every `ti-prim` |
| register form: `x-add`, `x-sub`, `x-imul`, `x-div-guarded`, `x-mod-guarded`, and `cmp` + `setcc` for the three comparisons | `lib/lowering/x64/mach.chiral:362-398` (`op-bytes`, the eight arms `:368-382`; ⚑ `:355-375` until 2026-11-18), and on the shipping path the byte-level residency peephole `x64-peep` (`:1258-1348`) over every emitted sequence | IMPLEMENTED | `bin:<op>` |
| the division guard: divisor 0 traps (`ud2`), divisor -1 computes the answer without `idiv` | `lib/lowering/x64/mach.chiral:180-195`, `x-guarded` `:288`, `x-div-guarded` `:306`, `x-mod-guarded` `:312` (⚑ `:173`, `:281`, `:299`, `:305` until 2026-11-18) | IMPLEMENTED | both forms |
| immediate form: power-of-two divisors strength-reduced to `sar` and a mask, -1 to negate, 0 to the trap; comparisons split on `imm32?` | `lib/lowering/x64/mach.chiral:938` (`x-div-imm`), `:958` (`x-mod-imm`), `bini-body` `:994`, comparisons `:1032-1043`; a constant divisor outside {0, -1} takes the unguarded `idiv` (`:932`) (⚑ `:911`, `:931`, `:967`, `:1005-1013` until 2026-11-18) | IMPLEMENTED | `bini:<op>` |
| a fused compare-and-branch path for a comparison feeding a case | `lib/lowering/x64/mach.chiral:1202-1219` (`x-fcp` `:1212`, `x-fci` `:1216`); `emit-core.chiral:388-395` (`fused-of`), taken at `:490` (⚑ `:1175` and `:383` until 2026-11-18) | IMPLEMENTED | a comparison in scrutinee position |
| the pinned-golden route: a spec entry for `div` with seven vectors, including `INT_MIN / -1` and `/0` | `lib/lowering/tal/spec.chiral:86-109` | SEEDED, zero importers in `lib/`, `prog/`, `tools/` | nothing. E71 is `ownership-and-trust/O2`, ledger `design` with its SPEC audit BLOCKED (`docs/elements/ledger.md:138`, ⚑ `:137` until 2026-11-18) |
| the harness precedent: a probe that asserts nothing and prints hex, a bash driver that derives from the row's own operands, one compiler generation per backend mutant, and a byte scan that proves both emitted forms were taken | `tools/test/mul-widen.sh` (435 L), probe `prog/e189-widening-multiply.prog` (98 L), `run-tests.sh:377` phase 32 (⚑ `:368` until 2026-11-18) | ENFORCED; a shell gate whose bash reference ports under `enforcement/N39` by `records/author-calls.md:547` | the suite |
| the runtime-opaque identity the precedent uses to keep an operand from being folded | `prog/e189-widening-multiply.prog:39-43` (⚑ `:38-42` until 2026-11-18), `(bor (band n 0) x)` | ENFORCED | depends on `fold-prim` modelling no `band` or `bor` |
| a call kills the constant environment, so an operand passed through a call is invisible to the fold | `docs/benchmarks/OPT-CANDIDATES-2026-09.md:80-81` | measured by that inventory | the reason the identity above works. ⚑ *2026-11-18: `emitted-speed/X10` (E318, specced; `records/author-calls.md:765`) and `X22`'s contification (`:781`) carry constants across calls once built. The identity stays opaque because `fold` models no `band` or `bor` and `n` is a run-time argument, which §3 item 5's arm-list row guards* |
| `i64->str` segfaults on `I64` minimum | `records/lenses/problems.md:1095` PRB-78 (⚑ `:1094` until 2026-11-18) | FIXED by E273 (`substrate-floor/SU19`), gated by Phase 71 (`run-tests.sh:419`); ⚑ read "open, no roster row" until 2026-11-18 | nothing to route around (decision 3) |

**Four readings taken this run.** The probe was compiled in the scratchpad by
`bin/chirality-bin` and nothing under the tree was written.

1. **Literal operands reach `fold-prim`, and nothing upstream folds them
   first.** A probe printing `(/ (- 0 7) 2)` three ways, all literal, second
   operand literal with the first hidden, and both hidden, prints
   `fffffffffffffffc` (-4, the Euclidean quotient) in all three. A compiler
   generation built from a `lib/` copy whose `fold-prim` `/` arm reads
   `(+ a b)` prints `fffffffffffffffb` (-5) on the all-literal line and
   leaves the other two unchanged. So the mutant's blast radius is the folded
   form alone, and one generation took 1.9 s wall. ⚑ *Re-run 2026-11-18 at `f076c9e4` without the mutant: all three forms print -4. The mutant half was not re-run, since an audit builds no generation.*
2. **`INT_MIN / -1` folds to `INT_MIN`**, printed `8000000000000000`, which
   matches the guard's documented answer at `mach.chiral:173-185` and the
   pinned vector at `spec.chiral:107`. ⚑ *The guard's comment is `lib/lowering/x64/mach.chiral:180-195` at `f076c9e4`. Re-run there: `INT_MIN / -1` prints `INT_MIN` folded, immediate and register, and `INT_MIN % -1` prints 0 in the register form.*
3. **PRB-78 reproduces at `ef3b1ba`**: `(i64->str (- (- 0 9223372036854775807) 1))`
   dies with SIGSEGV, exit 139. ⚑ *No longer: E273 closed PRB-78 (built 2026-11-08). At `f076c9e4` the same expression prints `-9223372036854775808` and exits 0.*
4. **The row's reason for its reference holds only in part, and the part that
   fails decides the design.** The row reads that against `eval-prim` a check
   "agrees by construction" and "can fail only on the guards" and the three
   comparison arms. Read from source, `fold-prim` (`optimize.chiral:62-66`) and
   `eval-prim` (`eval.chiral:90-94`, ⚑ `:101-105` at `f076c9e4`) are two separately written dispatch chains
   from an op name to a host operator, and the status ledger says so at `:164` (⚑ `:249`).
   A mutant that swaps one `fold-prim` arm's operator changes one chain and not
   the other, so an evaluator comparison would redden on it. What an evaluator
   comparison cannot see is a defect in the host operator itself. **The same
   blindness reaches the emitted register form.** `fold-prim`'s `(/ a b)` has
   register operands, so the compiler that runs it was emitted through
   `bin:/`, `x-div-guarded` (`mach.chiral:367`, ⚑ `:374`). A defect in that sequence,
   once it is built into the compiler, sits on both sides of the comparison.
   A generation built from a mutated `mach.chiral` by the promoted binary
   carries the old sequence in its own `fold` and the new one in what it
   emits, so the defect shows one generation and hides at the fixpoint. This
   is read from the build order and unrun. The immediate form
   (`mach.chiral:911-1013`, ⚑ `:938-1043`) is separately written code and is an independent
   comparison. Only a reference written from the definition, outside the
   compiler, sees a defect common to the host operator and the register form. ⚑ *2026-11-18: once E301 (`emitted-speed/X19`) lands, `rd-packed` is the shipping discipline for lowered defs (`records/author-calls.md:776`), so the compiler's own `fold` runs `rd-packed`'s encodings and the reading holds with them in place of the slot sequence.*

## 3. The delta

What is missing once §2 is subtracted.

1. **A reference outside the compiler.** Each arm's expected value over the
   table, derived from the definition in the gate's own arithmetic: two's
   complement wrap for `+ - *`, the Euclidean quotient and remainder for `/`
   and `%`, and the three orderings. Bash `$(( ))` wraps at 64 bits and
   answers `INT_MIN / -1` as `INT_MIN` and `INT_MIN % -1` as 0, measured this
   run; it truncates, so the gate carries the Euclidean correction. ⚑ *2026-11-18: the reference is a constant file, and no bash computes in the gate. `records/author-calls.md:547` (ruled (b) 2026-10-03, confirmed) names this row's planned bash derivation and rules that its constants come from a constant file under an `ExProv` label, produced by a swappable data tool, or that the computation moves to a native path that never calls what it checks. This design takes the constant file, as E218 did for the same ops (`docs/arcs/parts/enforcement-N35.md:267-276`): the `$(( ))` derivation and the Euclidean correction become that data tool, which lives outside `tools/test/` and is named by the file's label (`docs/elements/specs/E208-gate-judge-floor-adopted-native-SPEC.md:819-825`), and each row carries `pv-meaning` naming its law (`lib/evidence/expect.chiral:20-27`). Decision 8.*
2. **A probe that prints each arm three ways per operand pair**: folded, with
   both operands literal; the immediate form, first operand hidden; the
   register form, both hidden. It asserts nothing. ⚑ *It is generated by chirality code from the constant file's operands, and prints decimal (decisions 3 and 7).*
3. **The zero divisor as its own rows.** `fold-prim` refuses `b = 0`, so the
   folded form keeps the instruction and the program must trap at run time in
   every form. A trap ends the process, so each such case runs alone and the
   expected observation is the `ud2` exit. ⚑ *Measured 2026-11-18: `(/ 7 0)`, `(% (hide n 7) 0)` and `(/ (hide n 7) (hide n 0))` each exit 132, `SIGILL`.*
4. **Mutants, one compiler generation each**: one per arm of the eight, and one
   that drops the `/` guard. The guard mutant makes the compiler fold `/0` with
   its own guarded `/`, so it traps at compile time on the zero-divisor probe. ⚑ *2026-11-18: two more, so eleven. One drops the `%` guard, whose trap rows nothing else reddens. One adds an arm to `fold-prim` with no rows, which item 5's row alone must redden. Decision 10.*
5. **A row that ties the table to `fold`'s arm list**, read from
   `optimize.chiral`, so an arm added later without table rows reddens.
6. **A byte scan** that the immediate and register forms were both emitted, on
   `mul-widen.sh`'s G5 precedent (`:53`), because the probe's output cannot tell them
   apart.

Nothing in `lib/` changes. `fold`'s repair is nobody's today, since no defect
in it is measured; this row buys the check. ⚑ *2026-11-18: E218 (`enforcement/N35`, minted, ledger `design`) has a neighbouring row, its G5: fold's eight evaluated under `tal-eval` before and after `fold`, over E218's vectors (`docs/arcs/parts/enforcement-N35.md:312-313`). G5 runs the evaluator, so the shipped binary's arithmetic never runs under it, and it has no fold-arm mutant. E284 (Phase 79, `prog/gate-op-agree.chiral`) checks the op set's names and arities and computes no value. Neither builds or claims items 1 to 6.*

**Verdict:** a real delta.

## 4. The shapes

Two axes differ in the tree.

### Axis 1: the reference

**Shape E, the emitted instruction alone**, as the row is written.
- **Form:** the three columns of §3 item 2 must agree.
- **Costs:** least.
- **Forbids:** nothing it should. §2 reading 4: it convicts a mutated `fold`
  arm and a defect in the immediate form, and it is blind to a defect in the
  register sequence at the fixpoint. Shard 7 ranks it as an in-house reference
  that shares code with the thing checked.

**Shape ED, the emitted instruction and the definition.**
- **Form:** Shape E's three columns, plus the bash derivation of §3 item 1.
  All four must agree per pair.
- **Costs:** the Euclidean correction and the wrap written once in the gate,
  about 30 lines on `mul-widen.sh` G4's precedent. ⚑ *Written once, in the data tool that produces the constant file (`records/author-calls.md:547`), and the gate holds the 512 rows.*
- **Forbids:** a defect common to every executor ratifying itself. This is
  shard 7's meaning-of-the-form rank, and the enforcement goal's reason for
  comparators outside the compiler (`docs/goals/enforcement.md:82`, ⚑ `:111-114` at `f076c9e4`).

**Shape P, the pinned spec vectors.** `spec.chiral`'s `spec-div` extended to
eight entries and read by the gate.
- **Costs:** an edit to E71's module under this row, while E71 is
  `ownership-and-trust/O2`'s, its SPEC audit BLOCKED (`docs/elements/ledger.md:138`), and
  its track `OT`.
- **Forbids:** this row landing before an ownership ruling. A pinned golden cut
  by running the code is the lowest rank in shard 7.

**Shape V, `eval-prim`.**
- **Costs:** N23's unrostered evaluator repair first, for the three
  comparisons. ⚑ *That repair is `enforcement/N35`, minted as E218 and unbuilt.*
- **Forbids:** checking what ships. It shares the host operator (§2 reading 4).

### Axis 2: where the operand table lives

**Shape T, a tracked probe** in `prog/`, as E189 does with six rows.
- **Costs:** at the row's five operands, 25 pairs by eight ops by three forms is 600 printed values from
  hand-written source, and the operand list stated twice, once in the probe and
  once in the gate.
- **Forbids:** nothing.

**Shape G, a probe the gate generates** into its scratch directory from one
operand list.
- **Costs:** a generator of about 40 lines in the gate (⚑ chirality, decision 7). The probe is generated outside
  `prog/`, so `registration.sh` and the root census do not see it.
- **Forbids:** the table and the probe drifting apart.

Axis 3, the mutant count, is settled by the tree: `mul-widen.sh` builds one
generation per backend mutant, and each mutant pins its whole blast radius
(GA-21 and GA-22, cited at `tools/test/mul-widen.sh:83-85`). Per-arm mutants
are what "each arm checked" means.

## 5. The call

- **Chosen, Axis 1: Shape ED.** §2 reading 4 is the reason: the emitted
  register form and the fold share the host operator once the compiler is
  built, so the row's own reference inherits the blindness it charged to the
  evaluator. The definition column is the only independent writer, and the
  emitted columns stay because they are what ships. Shape P waits on an
  ownership ruling, and Shape V checks something that does not ship. ⚑ *2026-11-18: the definition column is the constant file of decision 8, and the author's ruling at `records/author-calls.md:556`, verbatim *"Nothing should ever check itself. And there should never be one source of truth or one axis of verification"*, is the same reason in the author's words.*
- **Chosen, Axis 2: Shape G.** One operand list, one home. The probe asserts
  nothing, on the E189 rule. ⚑ *The one list is the constant file's operand column.*
- **The table:** 0, 1, -1, `INT_MIN`, `INT_MAX`, and the `imm32?` edges
  2147483647, -2147483648 and 2147483648, which `lib/lowering/x64/mach.chiral:1032-1043` (⚑ bare `mach.chiral:1005-1013` until 2026-11-18) and
  `imm32?` (`:892-894`) split on. Eight operands, 64 ordered pairs, eight ops. The eight
  zero-divisor pairs per division op run as trap rows.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | The reference | **RESOLVED → Shape ED** | shard 7's ranking (`docs/banks/verification.md:260-264`); `mul-widen.sh` G4 derives from the row's own operands (`tools/test/mul-widen.sh:45-52`). ⚑ 2026-11-18: the definition column's form is decision 8's, and `records/author-calls.md:556` is the author's reason for keeping two axes |
| 2 | Whether the gate takes a suite phase number | **RESOLVED → a numbered phase** | Alive's route re-runs the check when a rule changes, and a `not-a-phase:` gate is dispatched by nothing (`tools/test/registration.sh:34`). E189 registered phase 32 with three compiler generations (`run-tests.sh:368`). Cost: nine generations at 1.9 s measured, about 20 s. `N23` took `not-a-phase:` for a different reason, a census gate. ⚑ 2026-11-18: the witness is E208's native judge, which holds that every script is dispatched or declares itself out with a reason (`tools/test/registration.sh:35-36`); phase 32 is `run-tests.sh:377`; the number comes from `records/author-calls.md:73`'s rule. Eleven generations now (decision 10), at a time unmeasured at `f076c9e4`, on a compiler about 1.7 times the size; `:549` lets cost choose only the tier a mutant runs in |
| 3 | Whether the probe prints decimal | **RESOLVED → decimal** (⚑ hex until 2026-11-18, for PRB-78) | E273 closed PRB-78, and at `f076c9e4` `i64->str` prints `INT_MIN` (§2 reading 3). `nb-i64s` is a hand-written routine (`lib/lowering/tal/bytes.chiral:304`) that `fold` never sees, so no fold mutant reaches the printer, and Phase 71 gates it. A hex printer in the probe is chirality source compiled through `fold` |
| 4 | Whether this row checks fold's static case dispatch | **RESOLVED → no; the work is `enforcement/N42`'s** (⚑ NEEDS A ROW until 2026-11-18) | `optimize.chiral:124-136` (⚑ `:125-142`) is outside the row's text and outside requirement 7's second half as written. Rostered 2026-10-01 as `enforcement/N42` (`docs/arcs/enforcement-arc.md:596`) |
| 5 | Whether the fused compare-and-branch form is a fourth column | **RESOLVED → yes, for the three comparisons** | it is the instruction the backend emits for a comparison in scrutinee position (`emit-core.chiral:383`, ⚑ `:388-395`, taken at `:490`), which is where a program's comparisons sit |
| 6 | Whether this row repairs `eval-prim` | **DEFERRED → E218** (⚑ "the N23 residue row" until 2026-11-18) | `docs/arcs/parts/enforcement-N23.md`, "Needed and unrostered", first row, rostered as `enforcement/N35` and minted E218 (`docs/elements/ledger.md:489`). This design does not need it |

No decision is the author's. `status: draft`. ⚑ *2026-11-18: `status: audited` by the DESIGN audit. Decisions 7 to 10, which rulings since 2026-09-29 settle, are in §Audit 2026-11-18.*

## 6. The mint packet

- **Elements: one.** The probe generator, the reference and the mutants
  constrain each other: the table is chosen so every mutant reddens, and a
  reference no mutant tests re-derives nothing.
- **Band:** `E184-E189` is spent (`docs/decisions/decision-lane-split.md`,
  cited by N23 §6). The arc takes the next free number tree-wide, which
  `pack.py --mint` recomputes. `N23` names 203 as free today and is unminted,
  so the number depends on mint order. ⚑ *2026-11-18: the highest minted number is E332 (`docs/elements/ledger.md:585`).*
- **Catalog row:** ⚑ *Rewritten 2026-11-18 for decisions 7, 8 and 10; it read "derives the expected value in bash" and "one compiler generation per mutant arm plus a guard mutant".*
  `| E<NN> | **fold's rules checked once: each arm of fold-prim and fold-cmp agrees with the definition and with the emitted instruction, in its folded, immediate, register and fused forms, over a boundary operand table.** A native judge on E208's floor generates a probe from a constant file of 512 rows, every ordered pair of eight boundary operands under eight ops, whose expected values carry ExProv labels and come from a swappable data tool; it runs the zero-divisor rows as traps, ties the table to fold's arm list, reads the bytes for both emitted forms, and builds one compiler generation per mutant: eight arms, two guards and one added arm | Not built. No lib/ file changes | OURS (tools/test/mul-widen.sh, E189; prog/gate-op-agree.chiral, E284); Alive's rule-level check (PAPER, FD-55 §4) | SH |`
- **Ledger row:** ⚑ *It read "a bash derivation" and "nine" until 2026-11-18.*
  `| E<NN> | fold-rules | design | Rule-level check of fold-prim and fold-cmp against an ExProv constant file and the emitted forms, eight-operand table, native judge on E208's floor, eleven mutant generations | enforcement/N24 | SH |`
- **Size and closure.** Basis: `tools/test/mul-widen.sh` is 435 lines for six
  rows and four mutants. ⚑ *The native shape: `prog/gate-op-agree.chiral` 437 L beside `tools/test/op-agree.sh` 143 L (E284).*

  | file | change | lines | inside `prog/compiler.prog`'s closure |
  |---|---|---|---|
  | `tools/test/fold-rules.sh` (new) | ⚑ the build half alone since 2026-11-18: the base and eleven mutant generations from scratch `lib/` copies, the judge built by `tools/test/judge.sh` `judge_build`, paths handed on stdin (read "generator, reference, trap rows, arm-list row, byte scan, nine mutants, 400 to 550") | 120 to 160 | no |
  | `tools/test/run-tests.sh` | one dispatch line | 1 | no |
  | `lib/lowering/upper/optimize.chiral` | none; the mutants edit a scratch copy | 0 | yes, untouched |

  No closure file changes, so the BUILD RULE owes no cycle for this element. ⚑ *The judge, the constant file and the data tool are three more new files, in §Audit 2026-11-18's table; none is in the closure.*
- **Related:** [[banks/verification]] shard 7 · [[records/findings]] FD-55 ·
  `records/lenses/problems.md` PRB-70, PRB-78 · `enforcement/N7`, `N23` · E17,
  E18, E71, E189 · ⚑ *added 2026-11-18:* E208, E218, E273, E284, E301 · `enforcement/N42`

Every `E#` named here is already minted.

## Residue

### Needed and unrostered

Grepped 2026-09-29 over `docs/arcs/*-arc.md` for `dispatch`, `fold`,
`i64->str`, `nb-i64s`, `x-div-imm`, `pow2`, `tal-spec` and `E71`. No row holds
the item below. The `eval-prim` repair is N23's residue row and stays there. ⚑ *2026-11-18: the item below is `enforcement/N42` (`docs/arcs/enforcement-arc.md:596`), rostered 2026-10-01, and the `eval-prim` repair is `enforcement/N35`, minted E218.*

| needed | evidence | arc it belongs to |
|---|---|---|
| fold's static case dispatch checked once at the rule level: a known constructor selects the matching nullary branch or the default, and a mutant that picks the wrong branch reddens | `lib/lowering/upper/optimize.chiral:57` names it fold's third rule; `:124-136` is the code; requirement 7 (`docs/arcs/enforcement-arc.md:471`) quantifies over every rewrite, and row `N24` (`:555`) names only `fold-prim` and `fold-cmp` | enforcement, requirement 7, beside `N24` ⚑ *rostered 2026-10-01 as `enforcement/N42`; at `f076c9e4` the code is `:125-142`, the row `:578`, requirement 7 `:487`* |

**Seen and not needed.** PRB-78 (`i64->str` on `INT_MIN`) has no roster row
and this design routes around it. ⚑ *Fixed 2026-11-08 by E273.* The immediate form's divisor-specific arms
beyond the table (powers of two above 2^31, `mach.chiral:931-951`, ⚑ `lib/lowering/x64/mach.chiral:958-978`) are the
emitter's own obligation and no gate reads them; this row reaches them only at
the table's divisors.

### Drift against the brief and the row

- The row reads that an evaluator comparison "can fail only on the guards" and
  the comparison arms. It also fails on a mutated dispatch arm, because
  `fold-prim` and `eval-prim` are two dispatch chains
  (`docs/definitions/status-ledger.md:164`, ⚑ `:249`). The row's reference has the
  evaluator's remaining blindness at the fixpoint (§2 reading 4).
- The row cites FD-55 at `records/findings.md:1521`. That resolves in the
  working tree only; at `HEAD` the same paragraph is at `:1282`.
  ⚑ *2026-11-18: it resolves at `HEAD` now, `:1521` at `f076c9e4`.*
- The row's table has five operands. The emitter splits comparisons and other
  immediates on `imm32?` (`mach.chiral:1005-1013`, ⚑ `lib/lowering/x64/mach.chiral:1032-1043`), so §5 adds three.
- `N23` §5 decision 5 says this row checks fold's arms "against the emitted
  instruction". It does, and against the definition too; the two designs claim
  no shared deliverable.
  ⚑ *2026-11-18: E218's G5 is the nearest neighbour, fold under `tal-eval` on E218's vectors (§3, last paragraph), and it claims none of this row's deliverables.*
- The brief's `erase.chiral:91-108` and `:112-142`: `op-parse` is declared at
  `:90`, and `prim2lib-table` closes at `:143`. The counts, 16 and 24, hold.
  ⚑ *At `f076c9e4`: `op-parse` at `:136`, `prim2lib-table` at `:157-202`, the counts unchanged.*
- ⚑ *2026-11-18:* the row (`docs/arcs/enforcement-arc.md:578`) still cites
  `eval.chiral:90-94` and `:93`, which read `:101-105` and `:104` at `f076c9e4`,
  and still says an evaluator comparison "agrees by construction". Outside this
  run's write surface.

### Unmeasured

- The fixpoint reading in §2 reading 4, a `mach.chiral` mutant showing at one
  generation and hiding at two, is read from the build order and unrun.
- The gate's wall time beyond the 1.9 s per generation measured here.
- ⚑ *2026-11-18:* the time of one generation at `f076c9e4`, where the compiler
  is 2,118,008 bytes, and reading 1's mutant half at `HEAD`. An audit builds no
  generation, so both are the SPEC's to measure.

## Audit 2026-11-18

The DESIGN audit, at `f076c9e4` with the promoted `bin/chirality-bin`
(E269's build, `00c32fdd`). Verdict PASS. Every fix above is dated and keeps its old reading;
no line any file cites moved (`:207`, `:240`, `:261`).

### Probes

Run with `bin/chirality run` through `tools/contain/contain.sh` under
`ulimit -s unlimited`, from a scratch directory, so nothing in the tree was
written. `hide` is E189's identity, `(bor (band n 0) x)`; printing is decimal.

| expression | forms | printed |
|---|---|---|
| `(i64->str INT_MIN)` | one | `-9223372036854775808`, exit 0 |
| `(/ (- 0 7) 2)` | folded, immediate, register | -4 in each |
| `INT_MIN / -1` | folded, immediate, register | `INT_MIN` in each |
| `INT_MIN % -1` | register | 0 |
| `(% (- 0 7) 2)` | folded, register | 1 in each |
| `(<i -1 2147483648)` | folded, immediate, register, fused | 1 in each |
| `(/ 7 0)`, `(% (hide n 7) 0)`, `(/ (hide n 7) (hide n 0))` | folded, immediate, register | exit 132, `SIGILL`, in each |

Not run: any compiler generation.

### Decisions settled by rulings since 2026-09-29

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 7 | The gate's language | **RESOLVED → a native judge** on E208's floor: a raw `.chiral` entry module under `prog/gate-*.chiral` whose crossings come from `.port` files, built by the promoted binary; the shell keeps the build half, and chirality code generates the probe | `records/author-calls.md:545` and `:546` (every gate is chirality, new ones native on `N10`'s floor), `:698` (`.chiral` plus `.port`). `docs/arcs/parts/enforcement-N10.md:290-292` names this row's `fold-rules.sh` as landing native. E208 is built (`docs/elements/ledger.md:479`). Precedent `prog/gate-op-agree.chiral:1-22`, which builds its probe with each leg's compiler as a child. By `:545`'s condition the judge imports neither `lowering/upper/optimize` nor `lowering/x64/mach`, and reads `fold-prim`'s arm list from `optimize.chiral` as text. Which root writes the probe, the judge or a generator root the driver runs first, is the SPEC's |
| 8 | The definition column's form | **RESOLVED → a constant file**: 512 rows (op, a, b, expected observable or trap) under `tools/test/samples/`, each row's `ExProv` a `pv-meaning` naming its law, written once by a data tool outside `tools/test/` that the label names | `records/author-calls.md:547` names this row's planned bash derivation and admits either a constant file or a native path that never calls what it checks. The constant file is E218's audited choice for the same ops (`docs/arcs/parts/enforcement-N35.md:267-276`, `:328-329`). A native path per arm is eight more programs to verify. A chirality derivation can later replace the data tool by swapping the producer and the label, with no gate changed, which is `:547`'s condition. E218's C1 to C3 vectors state the same definitions, and the SPEC of whichever builds second checks the shared pairs agree or reads one file |
| 9 | Which register discipline the register column reads | **RESOLVED → the one that ships** | The compiler under test compiles the probe, so the column follows its shipping emission: today `emit`, residency off and `x64-peep` on (`lib/lowering/x64/emit.chiral:11-12`), and `rd-packed` once E301 lands (`records/author-calls.md:776`). Agreement across disciplines, `rd-param`'s resident forms included (`lib/lowering/x64/mach.chiral:1563`, `:1573`), is E301's gate B (`docs/arcs/parts/emitted-speed-X19.md:694-701`), measured against the `rd-cache` run. This row's constant file is the reference outside the compiler for whichever discipline ships. The byte scan's keys (`bin:`, `bini:`) are today's, and the SPEC reads them from the emitter that ships when it is written |
| 10 | How many mutants | **RESOLVED → eleven compiler generations**: one per arm, the `/` guard, the `%` guard, and an arm added to `fold-prim` with no rows. The byte scan's mutant is a probe-side edit and builds no generation | `records/author-calls.md:549`: every gate owes a run mutant, and cost picks only the tier. The `%` trap rows and the arm-list row redden on no other mutant. E218's audit added `M-oplist` on the same reading (`docs/arcs/parts/enforcement-N35.md:314-319`). Each mutant pins its whole red set (`tools/test/mul-widen.sh:83-86`) |

### Three more new files, beside §6's table

| file | change | lines | inside `prog/compiler.prog`'s closure |
|---|---|---|---|
| `prog/gate-<name>.chiral` (new) | the native judge: rows over the probe's output against the constant file, the trap rows, the arm-list row, the byte scan, each mutant's red set pinned | 400 to 550, on `prog/gate-op-agree.chiral`'s 437 | no |
| `tools/test/samples/e<NN>/` (new) | the constant file, 512 rows, each with its `ExProv` | 512 rows | no |
| the data tool (new), outside `tools/test/` | the wrap and the Euclidean derivation that write the constant file | 30 to 60 | no |

### Prior art

FD-55 §4 pins Alive (`ALIVEPLDI15`): a peephole rule proved once before it
enters the compiler. This row takes that route, with a boundary table and run
mutants in place of an SMT proof, since the tree holds no solver for the rule.
A grep of `records/findings.md`'s `FD` headers for differential testing,
boundary values, constant folding and peephole found no other pinned row. A
published source on differential testing of integer constant folding is
unpinned and owed as research. No claim here rests on it.

### Rulings read that do not reach this row

`records/author-calls.md:775` keeps the lower level's no-rejoin rule and makes
continuations a primitive; a comparison in scrutinee position still emits the
fused form decision 5 reads. `:765` and `:781` are answered in §2's row on the call that kills the
constant environment.
`:782` names the lower level "chirality lower", and this design uses the old
name only inside paths. `:602`, the golden model, is unreviewed and reaches
only Shape P, which this design refuses.
