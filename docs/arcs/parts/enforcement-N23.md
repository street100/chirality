---
row: enforcement/N23
arc: enforcement
title: the per-rewrite value check: every rewrite `opt-tfns` adopts runs under `lib/lowering/tal/eval.chiral` (`tal-eval`, `:98`) on its input and its output over a named corpus of TFns and arguments, and a disagreement refuses the rewrite and keeps the input. [[records/findings]] FD-55 §1 (`records/findings.md:1485`) measured this as nanopass's evaluable-language check and as `N13`'s T1 run per pass, cheaper than `N13` because both sides are the same IR. **Its standing falsifier exists**: `dead` alone grades `tools/test/row.sh` at `33 passed, 9 failed` and `ck-fn` accepts its residual (EN-24), so a check that stays green on `dead` measures nothing. **It quantifies over every pass `opt-tfns` adopts**, so the passes [[arcs/emitted-speed-arc]] schedules enter under it: an inlining step (`emitted-speed/X11`) owes its residual equal to the `let` it replaces under the evaluator (FD-55 §2, `:1493`), and a `specialize` call site (`emitted-speed/X10`) owes the Lambdamix shape, the residual equal to the original with its static inputs supplied (§3, `:1507`). Their effort and size counters are emitted-speed's and carry no correctness weight, because an aborted attempt keeps the call. **Two preconditions, read 2026-09-29 and not run.** `eval-prim` (`eval.chiral:86-95`) defines five of the eight operations `fold` rewrites and answers `(v-i64 0)` for `=i`, `<i` and `<=i`, which the lowering emits (`lib/lowering/tal/erase.chiral:97-99`), so the check would disagree with every comparison `fold` makes; that repair is E18's interpreter half, `N8`, and `N13` rests on the same evaluator. The evaluator omits the sysface (`eval.chiral:11`), so the corpus is pure TFns. **Where it runs is the author's**: on every self-compile inside the closure, or as a gate over the census the way `prog/optimizer-census.prog` runs `ck-fn` outside it. [[records/author-calls]] carries the call ⚑ **Ruled: both.** `records/author-calls.md:117` (2026-09-29) took the gate now and the check inside every compile scheduled; this row carries the gate half and `N43` the in-compile half, which `:558` (2026-10-03) places in the type checker's process. §7 carries the rule as ruled
kind: tool
origin: connect
req: 7
status: audited
updated: 2026-11-18
---

# enforcement/N23: the per-rewrite value check

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** for every TFn `opt-tfns` rewrites, the input and the output are
  run under `tal-eval` (`lib/lowering/tal/eval.chiral:98`) over a named corpus,
  and a disagreement refuses the rewrite. The check reddens when `opt-tfns`
  adopts `dead` and stays green on `fold`.
- **Serves:** requirement 7 of [[arcs/enforcement-arc]]
  (`docs/arcs/enforcement-arc.md:471-507`), "**Every rewrite the optimizer
  adopts carries evidence that its output means what its input meant, and a
  rewrite without that evidence is refused.**" The requirement names this row
  as its first half at `:482-484`.
- **Goal:** [[goals/enforcement]], condition 2, "a claim the compiler makes
  about its own work is carried as a value with evidence, and refused when it
  does not hold". Condition 3 (`docs/goals/enforcement.md:34`) is touched only
  through the placement call in §5.

## 2. What the tree holds (⚑ re-taken at `c59d2876` in §7.3)

Measured 2026-09-29 at `95e8043`, working tree as the author left it.

- **Bank:** [[banks/verification]]. Shard 2 (`docs/banks/verification.md:126-135`)
  calls `preserve-check` a translation validator "per compilation" and states
  its caveat: it checks types and leaves behaviour unchecked. Shard 9
  (`:468-477`) is the behavioural half, `E169`, at DESIGN, pairing
  `lib/evidence/interp.chiral` with `eval.chiral` across lowering. This row is
  the same evaluator on both sides of one tal-to-tal rewrite, which no shard
  holds. [[banks/evidence-and-split]] names `optimize.chiral` as an untrusted
  producer (`docs/banks/evidence-and-split.md:243`) and adds no shard here.
- **Settled texts.** `docs/decisions/decision-self-verification.md:170-178`
  names translation validation, "check each emitted artifact against its input,
  per compilation", as the move below L0. PRB-70
  (`records/lenses/problems.md:984-986`) ruled the checker outside the compiler
  closure. [[records/findings]] FD-55 §1 (`records/findings.md:1485`) and §4
  (`:1509-1521`) price the route.

| what exists | where | rung | reached by |
|---|---|---|---|
| the rewrite on the shipping path: `opt-tfns` maps `fold` over every emitted TFn, with no verdict consulted | `lib/lowering/compile-back.chiral:246-250`, import at `:16` | ENFORCED as a rewrite, unjudged | `lower-defs`, every compile |
| `fold`: five arithmetic arms, three comparison arms; a folded comparison becomes `(i-con dst "Bool" cn nil ty)` | `lib/lowering/upper/optimize.chiral:60-67`, `:68-73`, `:92`, `:140` | IMPLEMENTED | `opt-tfns` |
| `dead`: a flow-insensitive liveness fixpoint that drops an unused `i-const`, `i-prim`, `i-blen`, `i-bget` or nullary `i-con` | `optimize.chiral:166-174`, `:192` | SEEDED | `optimize` (`:262-263`) and `specialize-raw` (`:249-256`, ending `(dead (fold ...))` at `:256`); neither has a caller in `lib/` or `prog/` outside the module |
| the standing falsifier: `dead` alone grades `tools/test/row.sh` at `33 passed, 9 failed`, the nine being E174 G4's `rnd-cols reported no width`, and `ck-fn` accepts the residual | `records/enforcement-arc.md:287` EN-24; `docs/elements/catalog.md:117` | measured 2026-09-05 | no gate re-derives it |
| the target evaluator: fuel-bounded, register file and byte store threaded, `(-> I64 Prog Store TFn (List Val) RunR)` | `lib/lowering/tal/eval.chiral:98`, `:111-187` | SEEDED | zero importers: `grep -rln 'lowering/tal/eval"' lib prog tools` returns nothing |
| `eval-prim`: `+ - * / %` over two `v-i64`, and `(v-i64 0)` for every other op or operand shape | `eval.chiral:86-95`, the two fallbacks at `:88` and `:95` | SEEDED | `eval-instr`'s `i-prim` arm, `:132-134` |
| the op names a lowered `i-prim` may carry: sixteen native ops parsed by `op-parse`, the three comparisons among them, and 24 byte-library rows | `lib/lowering/tal/erase.chiral:91-108`, comparisons `:97-99`, `prim2lib-table` `:112-142` | IMPLEMENTED | `lowerable-prim?`, `compile-back.chiral:280-289`, admits exactly these plus `bget`, `blen`, `str-len` |
| a string literal in typed SSA is `(i-const d (tt-str) ix)`, an index into the literal table; `eval-instr` reads every `i-const` as `(v-i64 v)` and `tal-eval` takes no literal table | `lib/lowering/upper/lower.chiral:241-244`; `eval.chiral:131`, `:98` | SEEDED | nothing |
| a sysface: absent, "Sysface (sys/bptr) omitted (pure floor)" | `eval.chiral:11` | absent | the gap is empty on this path: `lowerable-prim?` refuses a crossing op, so no effectful TFn reaches `opt-tfns` (`compile-back.chiral:280-289`, crossings listed at `lib/lowering/tal/crossing-wraps.chiral:13-20`) |
| the source-side evaluator | `lib/evidence/interp.chiral`, 109 L | SEEDED | zero importers; `enforcement/N13` holds its pairing with `eval.chiral` |
| the out-of-closure driver shape: a root that runs `compile-front` and `compile-back`, applies `fold` per TFn and judges each from outside the closure | `prog/optimizer-census.prog:49-53`, `:76-78` | ENFORCED as a gate | `tools/test/opt-census.sh`, `8 passed, 0 failed` at `38ecdba` (`docs/arcs/enforcement-arc.md:308-310`) |
| the self-compile this row's first placement would charge | `bin/chirality-bin` (tracked at `30b288b`) over the `prog/compiler.prog` blob | measured 2026-09-29 | the blob measured 851,722 bytes on 2026-09-29; 0.778 s and 0.790 s wall over two runs, 394,240 KB max RSS, output byte-identical to the tracked binary |

**Three readings the row's text depends on, re-derived.**

1. **The comparisons refuse on the input side, before any disagreement.** A
   comparison `i-prim` evaluates to `(v-i64 0)` (`eval.chiral:95`); the `tt-case`
   that scrutinizes it then answers
   `r-err "case: scrutinee is not a constructor"` (`eval.chiral:180`). The folded output carries a `v-con`
   (`optimize.chiral:92`) and runs. So every TFn where `fold` folds a comparison
   is unevaluable on the input side, and a check that counts input `r-err` as
   exclusion drops it silently from the corpus.
2. **The fallback manufactures agreement.** An op outside `eval-prim`'s five
   yields `(v-i64 0)` on both sides of a rewrite. Where the rewrite drops or
   keeps such an instruction, both sides read the same fabricated value and
   agree. The check is unsound over any TFn using 35 of the 40 lowerable op
   names until an undefined op refuses.
3. **The falsifier's path runs through the ops the evaluator lacks.**
   `rnd-cols` reaches `str-cols` (`lib/protocol/render.chiral:448-449`), which is
   `decode-utf8` over `str->bytes`; `decode-utf8` is `decode-from` over `blen`
   (`lib/protocol/utf8.chiral:104-105`) and `utf8-decode1` over `bget`, `band`,
   `bor`, `shl`, `<i` and `<=i` (`utf8.chiral:42`, `:52-86`, `:60`). This is read
   from source and was never run. Which TFn `dead` miscompiles is unmeasured, and every
   candidate on the path EN-24's nine failures name is outside what
   `eval-prim` defines. A corpus scoped to today's evaluator cannot redden on
   `dead`.

## 3. The delta

What is missing once §2 is subtracted.

1. **An evaluator that can see the falsifier.** `eval-prim` must define every
   op on `dead`'s failing path and fold's eight, and must refuse an undefined
   op; `tal-eval` must carry the literal table. §2 readings 1 to 3 make this a
   precondition of any honest verdict. It is E18's module and it is unrostered:
   `enforcement/N8`'s text (`docs/arcs/enforcement-arc.md:539`) holds the call
   site and the pairing, and names no op coverage.
2. **A verdict over one rewrite.** A pure function from a corpus, a `Prog`, an
   input TFn and an output TFn to a closed sum: `agree` with the entry count,
   `disagree` with the first differing entry and both results, or `vacuous`
   when no corpus entry evaluates on the input side. Value equality over `Val`
   dereferences `v-cell` through each side's `Store`, since cell ids are
   allocation order (`eval.chiral:150`).
3. **A named corpus.** Programs, each with an entry TFn and argument tuples,
   compiled by the same `compile-front` and `compile-back` the census uses.
   The first member is the program behind E174's G4 rows, so the falsifier is
   in the corpus by construction.
4. **A gate with a run mutant.** `M-dead` makes `opt-tfns` adopt
   `(dead (fold t))`; the gate must redden. `M-vacuous` makes `eval-prim`
   answer `(v-i64 0)` again; the gate must redden on its vacuity row. A control
   row asserts `fold` agrees over the whole corpus.
5. **A consumer for the verdict**, which is the placement call.

`dead`'s repair is `enforcement/N7`'s (`docs/arcs/enforcement-arc.md:538`), and
this row delivers the instrument that re-admits it. Effectful TFns are outside
the delta, because none reaches `opt-tfns` (§2).

**Verdict:** a real delta. Items 2 to 4 are this row's; item 1 is a
precondition owned elsewhere; item 5 is the author's.

## 4. The shapes

Two axes differ in the tree and a third is the author's.

### Axis 1: how `N23` depends on the evaluator

**Shape P, precondition.** `N23` builds its verdict, corpus and gate, and the
gate's `M-dead` row is declared unrunnable until an evaluator row lands.
- **Costs:** nothing in `eval.chiral`. The gate ships with its falsifier row
  marked blocked, which requirement 6 forbids as a finished state.
- **Forbids:** `N23` reaching `built` before the evaluator row does.

**Shape S, first slice.** `N23`'s first build step extends `eval-prim` to the
ops the corpus needs, adds the literal table and makes an undefined op refuse.
- **Costs:** an edit to E18's module under `N23`'s number. `N13`, `LE20`
  (`docs/arcs/lowering-and-emit-arc.md:220`) and `E169` rest on the same
  evaluator and would inherit a coverage decision made for one consumer.
- **Forbids:** a separate audit of the evaluator's meaning. The op table would
  be graded only by the check that consumes it.

**Shape C, scoped corpus.** Ship now over TFns whose ops are `+ - * / %`,
`i-call`, `i-con` and `tt-case`.
- **Costs:** §2 reading 3. The falsifier sits outside the scope, so the gate
  cannot redden on `dead`, and reading 1 excludes every folded comparison.
- **Forbids:** the requirement's own observation, "a value check over a named
  corpus that reddens on `dead` today" (`docs/arcs/enforcement-arc.md:482-484`).

### Axis 2: where the corpus arguments come from

**Shape W, whole-program swap.** Each corpus entry is an entry TFn and fixed
arguments. For a rewrite `t` to `t'`, evaluate the entry under `Prog` holding
`t` and under `Prog` holding `t'`, everything else unchanged.
- **Costs:** a full entry evaluation per changed TFn per reaching entry. A TFn
  `fold` leaves unchanged is skipped. No evaluator change beyond Axis 1.
- **Forbids:** checking a TFn no corpus entry reaches. The check says so as
  `vacuous`.

**Shape T, type-drawn arguments.** Evaluate `t` and `t'` alone, with arguments
drawn from each parameter's `TalTy`: a boundary table for `tt-i64`, nullary
constructors for `tt-data`.
- **Costs:** a generator over `TalTy` (`lib/lowering/tal/ssa.chiral:20-21`).
  `tt-str` and `tt-bytes` have no literal table to draw from, and a
  `tt-data` with fields needs a recursive builder.
- **Forbids:** nothing structural. It exercises values no program produces, so
  a disagreement may be on an unreachable input.

**Shape R, recorded arguments.** Run the corpus once on the input `Prog`,
record the argument tuples each TFn receives, then evaluate `t` and `t'` alone
on those.
- **Costs:** a recording hook in `eval-instr`'s `i-call` arm
  (`eval.chiral:135-144`), a second edit to E18's module.
- **Forbids:** nothing; it is W's coverage at T's price per rewrite.

### Axis 3: where the verdict is consumed, the author's (⚑ ruled 2026-09-29, §7.1)

**Arm A, every self-compile.** `opt-tfns` consults the verdict and keeps `t`
on `disagree`.
- **Costs:** `eval.chiral` and the check module enter `prog/compiler.prog`'s
  closure, so every later edit to either owes the BUILD RULE. Three names in
  `eval.chiral` collide with the closure's blob today: constructors `r-ok` and
  `r-err` against `RR` at `lib/surface/sexp.chiral:20-21`, and `zeros` against
  `lib/lowering/mach/asm-reloc.chiral:46`, measured by grepping the blob.
  The corpus must travel into the compile, which forces Shape T or a compiled-in
  fixture, since a user compile has no named programs to evaluate. Time is
  unmeasured on this tree: the base is 0.78 s and 394 MB for a self-compile
  (§2), and FD-55 prices a validator at 1.1x to 4x of the checked pass's own
  time (`records/findings.md:1509-1521`), with no source measuring a per-pass
  evaluator check (`:1535`).
- **Forbids:** PRB-70's ruling as written, if it reaches `eval.chiral`, which
  the ruling leaves unsaid ([[records/author-calls]] `:116`).
- **Buys:** the row's literal text, "refuses the rewrite and keeps the input".

**Arm B, a gate outside the closure.** A root in the shape of
`prog/optimizer-census.prog` runs the check over the corpus; a disagreement
reddens the gate and the promote waits.
- **Costs:** a miscompiling rewrite still ships in any build that skips the
  gate. The compile keeps the rewrite, so "keeps the input" becomes "blocks the
  promote". Zero BUILD-RULE charge. Its wall cost falls on the gate tier, where
  `opt-census.sh` ran 7 s at `38ecdba` (`docs/arcs/enforcement-arc.md:308-310`).
- **Forbids:** goal condition 3's reading "running in the shipping compile"
  (`docs/goals/enforcement.md:34`).

## 5. The call (⚑ §7.1 carries the rule as ruled, §7.2 the corrections)

- **Chosen, Axis 1: Shape P, with the precondition scoped.** The evaluator's
  coverage is E18's, and three other consumers rest on it (§4 Shape S), so it
  belongs in its own row with its own audit. The precondition is stated as a
  set, so the owning row has a finish line: `eval-prim` defines fold's eight
  and the ops on the path in §2 reading 3 (`bget`, `blen`, `str->bytes`,
  `band`, `bor`, `shl`), an undefined op answers `r-err`, and `tal-eval`
  carries the literal table. Everything else in the 40 op names is `vacuous`
  until defined. Shape C is refused: it cannot meet requirement 7's own
  observation.
- **Chosen, Axis 2: Shape W for the first build, Shape R deferred to a
  measured cost.** W needs no evaluator change beyond the precondition, and a
  single-TFn swap localizes a disagreement to the rewrite that caused it. R is
  the repair if W's cost is measured too high, and T is refused as the default
  because it grades inputs no program produces.
- **Axis 3: ruled both 2026-09-29 (⚑ §7.1); read NEEDS-AUTHOR until 2026-11-18.** The row exists at
  `records/author-calls.md:116`. The verdict function, corpus and gate are the
  same under both arms; only the consumer differs, so the SPEC stage can plan
  items 2 to 4 of §3 before the ruling and must plan item 5 after it.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Where the verdict is consumed: every self-compile, or a gate outside the closure | **RULED → both** (⚑ §7.2; NEEDS-AUTHOR until 2026-11-18) | `records/author-calls.md:116`, `unreviewed`. PRB-70 (`records/lenses/problems.md:986`) points out, `docs/decisions/decision-self-verification.md:175` and `docs/goals/enforcement.md:34` point in. §4 Axis 3 prices both arms. No new row is opened |
| 2 | Who extends `eval-prim` and adds the literal table | **NEEDS A ROW** | E18 owns `eval.chiral` (`docs/elements/ledger.md:135`); `enforcement/N8`'s text holds no op coverage. Listed in the residue table below. A roster edit is outside this run's write surface |
| 3 | Whether `N23` checks `specialize` and inlining | **DEFERRED → `emitted-speed/X10`, `X11`** | The row quantifies over whatever `opt-tfns` adopts. Adopting either is those rows' act (`docs/arcs/emitted-speed-arc.md:335-336`); the check needs no change, since a residual is a TFn |
| 4 | Whether `dead` is repaired here | **DEFERRED → `enforcement/N7`** | `docs/arcs/enforcement-arc.md:538` re-admits `dead` only under this row. `N23` supplies the instrument and repairs nothing |
| 5 | Whether a disagreement on a comparison is a defect in `fold` | **RESOLVED → no** | §2 reading 1: the input side refuses before comparison, so the verdict is `vacuous` for those entries today. `enforcement/N24` checks fold's arms against the emitted instruction |
| 6 | Whether the gate takes a suite phase number | **RESOLVED → `not-a-phase:` with a reason** | The route `opt-census.sh` and eight siblings take, kept green by `tools/test/registration.sh` G2 and G4 (`docs/arcs/enforcement-arc.md:383-390`) |
| 7 | Whether the eval name collisions block Arm A | **DEFERRED → `lowering-and-emit/LE18`** | Label mangling is `E154`'s, and until it lands a rename of `r-ok`, `r-err` and `zeros` is the cost Arm A carries (§4) |

Decision 1 sets `status: blocked`. It blocks the mint's consumer half and
leaves items 2 to 4 of §3 designable.

## 6. The mint packet (⚑ §7.4 carries the packet as ruled)

- **Elements: one.** The verdict, the corpus and the gate constrain each other:
  the corpus is chosen so the gate's `M-dead` row can redden, and a verdict with
  no gate re-derives nothing, which is EN-25's conviction of requirement 4. The
  evaluator coverage is a separate row (§5 decision 2) because its consumers
  outnumber this one.
- **Band:** `E184-E189` is spent (`docs/decisions/decision-lane-split.md:31-35`,
  `:44-45`), and an arc with no band takes the next free number tree-wide
  (`:60-62`). Measured 2026-09-29 over `docs/elements/catalog.md` and
  `docs/elements/ledger.md`, the highest minted is 202, so the free number is
  203. `E<NN>` below is what `pack.py --mint` recomputes.
- **Catalog row:**
  `| E<NN> | **The per-rewrite value check: every rewrite opt-tfns adopts agrees with its input under tal-eval over a named corpus, or is refused.** A pure verdict over one rewrite (agree, disagree with the first differing entry, or vacuous), a corpus of named programs whose entries reach the rewritten TFn, and a gate whose M-dead mutant makes opt-tfns adopt dead and must redden. The consumer is the author's call at records/author-calls.md:116 | Not built. Rests on eval-prim covering fold's eight ops, the ops on dead's failing path and refusal of an undefined op, which no row holds | OURS (prog/optimizer-census.prog, one stage later); nanopass's per-pass evaluation (PAPER, FD-55 §1) | SH |`
- **Ledger row:**
  `| E<NN> | rewrite-check | design | Per-rewrite value check under tal-eval, verdict + corpus + gate; consumer awaits records/author-calls.md:116 | enforcement/N23 | SH |`
- **Size and closure.** Basis: `prog/optimizer-census.prog` is 225 lines for the
  census root, and `eval.chiral` is 187 lines for a full evaluator.

  | file | change | lines | inside `prog/compiler.prog`'s closure |
  |---|---|---|---|
  | `lib/lowering/tal/rewrite-check.chiral` (new) | the verdict and `Val` equality over two stores | 100 to 150 | no under Arm B; yes under Arm A |
  | `prog/rewrite-check.prog` (new) | the corpus runner, W shape | 150 to 220 | no |
  | `tools/test/rewrite-check.sh` (new) | control row, `M-dead`, `M-vacuous` | 150 to 250 | no |
  | `tools/test/samples/` | corpus fixtures | 2 to 4 files | no |
  | `lib/lowering/compile-back.chiral:246-250` | `opt-tfns` consults the verdict | 10 to 20 | **yes**: Arm A only, owes the BUILD RULE |
  | `lib/lowering/tal/eval.chiral` | none from this element; the precondition row edits it | 0 | no today; yes under Arm A, owes the BUILD RULE on every later edit |
  | `lib/lowering/upper/optimize.chiral` | none | 0 | yes, untouched |

  Under Arm B no `lib/` file inside the closure changes and no BUILD RULE cycle
  is owed. Under Arm A the cycle is owed once for the wiring and again for each
  later edit of `eval.chiral` or the check module.
- **Related:** [[banks/verification]] shards 2 and 9 · [[records/findings]]
  FD-55 · [[records/enforcement-arc]] EN-24, EN-25, EN-36 ·
  `records/lenses/problems.md` PRB-70 · `enforcement/N7`, `N8`, `N13`, `N24` ·
  `emitted-speed/X10`, `X11` · E17, E18, E169

Every `E#` named here is already minted. 203 is the number free today.

## Residue

### Needed and unrostered

Grepped 2026-09-29 over `docs/arcs/*-arc.md` for `eval-prim`, `eval.chiral`,
`tal-eval`, `literal table` and compile-time budget. The only rows naming
`eval-prim` are `N23` and `N24` in the enforcement arc, and neither owns its
repair.

| needed | evidence | arc it belongs to |
|---|---|---|
| `eval-prim` defines fold's eight ops and the ops on `dead`'s failing path, and answers `r-err` for an undefined op in place of `(v-i64 0)` | `lib/lowering/tal/eval.chiral:86-95`, fallbacks at `:88` and `:95`; the 40 lowerable op names at `lib/lowering/tal/erase.chiral:91-108` and `:112-142`; `enforcement/N8` at `docs/arcs/enforcement-arc.md:539` names no op coverage | enforcement, as E18's interpreter half |
| `tal-eval` carries the literal table, so a `(i-const d (tt-str) ix)` evaluates to its string | `lib/lowering/upper/lower.chiral:241-244`; `eval.chiral:131` reads every `i-const` as `v-i64`; `eval.chiral:98` takes no table | enforcement, the same row as above |
| a condition that holds the compiler's own time and memory, so Arm A has a budget to be priced against | FD-55's `element:` field, `records/findings.md:1544`: "no goal condition holds the compiler's own time"; `records/author-calls.md:116` records the author's "2 seconds and 1gb" without its referent; measured here, 0.78 s and 394 MB per self-compile | emitted-speed, after a `goal-open` amendment names the condition |

### Drift against the brief and the row

- The row and the brief cite FD-55 at `records/findings.md:1485`, `:1493`,
  `:1507` and `:1521`. These resolve in the working tree only. At `HEAD` the
  author's uncommitted 239-line insertion ahead of FD-55 is absent and FD-55
  starts at `:1236`, with §1's "What it owes" at `:1246`.
- The row reads "that repair is E18's interpreter half, `N8`". E18 owns the
  module; `N8`'s text holds no op coverage. The first residue row is the gap.
- The row reads "the check would disagree with every comparison `fold` makes".
  Traced through `eval.chiral:180`, the input side refuses first, so the
  comparison entries fall out as `vacuous` and show no disagreement (§2
  reading 1).
- `specialize-raw` spans `optimize.chiral:249-257`; the brief's `:249-256`
  holds `(dead (fold ...))` at `:256` as stated.
- The row's "the corpus is pure TFns" holds and costs nothing today: no
  effectful TFn reaches `opt-tfns`, because `lowerable-prim?` refuses a crossing
  op (`lib/lowering/compile-back.chiral:280-289`).

### Unmeasured

- Which TFn `dead` miscompiles. §2 reading 3 bounds the path from source.
- How many TFns `fold` changes per self-compile, which sets Shape W's cost.
- The wall and memory cost of either arm.

## 7. As ruled, and the tree at `c59d2876`

The ruling is `records/author-calls.md:117`, ruled 2026-09-29, verbatim:
*"Gate now plus a check inside every compile *on the map queued* obviously."*
Its subject is where the value-agreement check runs. §4 and §5 cite the row as
`:116`; it stands at `:117`. Rulings since that reach this row: `:558` (the
in-compile half's process), `:545` to `:547` (every gate is chirality), `:73`
(a gate takes a phase number), `:55` (no standing budget bar). `:552` (T1 draws
its inputs from the types) and `:760` (each pass re-checked at its grades) name
other subjects, T1 and the grade re-check, and leave this row's Shape T refusal
standing for the gate.

### 7.1 The rule

- **Axis 3, ruled: both arms, split across two rows.** `N23` builds Arm B, the
  gate, now. Arm A is `enforcement/N43` (`docs/arcs/enforcement-arc.md:597`),
  and `records/author-calls.md:558` placed it in the type checker's process,
  outside the compiler: the compiler emits each rewrite as a before-and-after
  pair, the checker judges each, and a failed rewrite refuses the compile,
  naming the rewrite (ruled *"a"*, 2026-10-03). §4 Arm A priced a check inside
  the compiler closure, which no row builds now; its costs are `N43`'s to
  re-price under `:558`.
- **The verdict serves both halves.** The verdict function takes its argument
  tuples as data, a list of (entry TFn name, argument tuple). The gate feeds it
  corpus entries under Shape W; `N43` feeds it tuples drawn from each
  function's type, its third precondition. One module, outside
  `prog/compiler.prog`'s closure for both.
- **The consumer is a gate registered with a suite phase number.** A
  disagreement reddens it and the promote waits. A gate takes the first free
  number (`records/author-calls.md:73`, ruled 2026-09-06); the derivation under
  `:117` refused the `not-a-phase` route by P4 as its option 5. The precedent
  §5 decision 6 leaned on, `tools/test/opt-census.sh`, is dispatched by no
  phase and fails at HEAD against pins from 2026-09-08 (PRB-226,
  `records/lenses/problems.md:2963`).
- **The gate is chirality.** `records/author-calls.md:545-547`: every gate is
  chirality, no new gate is written in shell, and a judge sits on `E208`'s
  floor (`docs/elements/ledger.md:479`, built), built by the promoted binary,
  with no module in its import closure that defines what it judges. A shell
  script is a front end that builds and judges nothing. The form to follow is
  `E333`'s (`docs/elements/specs/E333-fold-rules-SPEC.md:251-312`): a judge
  `prog/gate-<name>.chiral` and a front end `tools/test/<name>.sh` sourcing
  `tools/test/judge.sh`.
- **Mutants are derived per element.** `M-dead` and `M-vacuous` are the floor.
  Requirement 4 as widened (`docs/arcs/enforcement-arc.md:383-390`, ruling
  `records/author-calls.md:549`) derives the gate set from the rules' premises
  and the minimal mutant set from the code (`N48`, `N49`), each unfixtured
  premise a residue entry with a reason.
- **Axis 2, Shape W at two grains.** The roster row quantifies over every pass
  the shipping path adopts, in `opt-tfns` and on the typed pool after
  `prune-fix` (`docs/arcs/enforcement-arc.md:577`), and three designed passes
  name `N23` as their value check: `E264`, `E296`
  (`docs/elements/specs/E296-value-numbering-over-typed-pool-SPEC.md:92`) and
  `E318` (`docs/elements/specs/E318-call-site-specialization-over-typed-SPEC.md:379`).
  Per TFn: a rewrite that keeps the TFn's name and signature and touches no
  other TFn (`fold`, `dead`, `E296`'s merge) swaps that one TFn, as §4 states.
  Per pass: a pass that changes a signature, adds a TFn or drops one (`E264`'s
  workers and call sites, `E318`'s specializations, an inlined callee dropped)
  evaluates each entry under the whole pool before the pass and the whole pool
  after it, and a disagreement names the pass and the entry. A pass enters the
  gate as a function from the shipped pool to a pool, named by the pass's own
  row. A rewrite at erase, over `NInstr`, is outside `tal-eval`'s reach
  (`docs/elements/specs/E297-constant-cells-constructor-value-built-SPEC.md:70`
  refuses `N23` there) and is `enforcement/N50`'s.
- **The before side.** `lower-pool` applies `opt-tfns` inside its loop
  (`lib/lowering/compile-back.chiral:275`), so the shipped set holds only
  rewritten TFns. The gate root reads the after side through `lower-pool` and
  `prune-fix` (`:259-281`), as `enforcement/N12`'s redesign reads the shipped
  set ([[records/enforcement-arc]] EN-86), so `M-dead`, a scratch-`lib/` edit
  of `opt-tfns` (`:250-254`), reaches what the gate judges. The before side is
  `compile-fn`'s output for the same def under the arguments `lower-pool`
  passes it (`:260-268`), re-run by the root as `prog/optimizer-census.prog`
  already does (`:49-55`). A control row asserts that the root's own
  `opt-tfns` over its before side equals the shipped TFn, so a drifted replica
  reddens. For a pool pass, before and after are the pass's input and output
  pools.
- **Verdict arms the evaluator now owes.** `E263` made results a list: `r-ok`
  carries `(List Val)` and the `Store` (`lib/lowering/tal/eval.chiral:34`), so
  agreement compares the lists entry by entry, `v-cell` dereferenced through
  each side's store (§3 item 2). `E218` adds `r-halt` and `v-bytes`
  (`docs/arcs/parts/enforcement-N35.md:146-150`, `:170`): two halts agree when
  they name the same halt, a halt against a value disagrees, and `v-bytes`
  compares by bytes.
- **Axis 1 unchanged.** Shape P's precondition is a minted row:
  `enforcement/N35`, `E218` (`docs/elements/ledger.md:489`, `design`), widened
  2026-10-01 to the set §5 states ([[records/enforcement-arc]] EN-40). `N23`
  builds after it.
- **Budget.** `records/author-calls.md:55` (2026-11-18) records figures when
  the work needs them and sets no standing bar. Shape R stays deferred until
  Shape W's measured cost asks for it.

### 7.2 Claims corrected

⚑ `:8` read `status: blocked` until 2026-11-18; `:237`'s "Decision 1 sets `status: blocked`" no longer holds, since decision 1 is ruled.

⚑ `:222-227` (Axis 3, NEEDS-AUTHOR at `records/author-calls.md:116`) read as open until 2026-11-18. The row is `:117`, ruled both; §7.1.

⚑ §5 decision 1 (`:229`) read **NEEDS-AUTHOR** until 2026-11-18. **RULED → both**: the gate is this row's, the check on every compile `N43`'s.

⚑ §5 decision 2 (`:230`) read **NEEDS A ROW** until 2026-11-18. The row is `enforcement/N35`, minted `E218`.

⚑ §5 decision 3 (`:231`) named `X10` and `X11` until 2026-11-18. `X11`'s element `E306` is superseded by `emitted-speed/X22` (`docs/elements/ledger.md:559`); the pool passes naming `N23` are `E264`, `E296`, `E318`, with `X10` unbuilt. §7.1's pass grain covers each with no change to the check.

⚑ §5 decision 6 (`:234`) read **RESOLVED → `not-a-phase:`** until 2026-11-18. Reversed: a phase number, and a native judge on `E208`'s floor (§7.1).

⚑ §5 decision 7 (`:235`) read **DEFERRED → `lowering-and-emit/LE18`** until 2026-11-18. It moves with Arm A to `N43`. `zeros` is cleared by `E263`'s rename to `ev-zeros` (`lib/lowering/tal/eval.chiral:69`); `r-ok` and `r-err` still match `lib/surface/sexp.chiral:20-21`, and under `:558` they are priced against the checker process's closure.

⚑ §4 Arm B (`:203`) read "Forbids: goal condition 3's reading 'running in the shipping compile'" until 2026-11-18. Condition 3 now reads "by each rewrite the optimizer adopts carrying value-agreement evidence" and names `N23` (`docs/goals/enforcement.md:46-51`); the per-compile half is `N43`'s.

⚑ §1 (`:24`, `:27`) cited requirement 7 at `docs/arcs/enforcement-arc.md:471-507` and its observation at `:482-484` until 2026-11-18. It stands at `:487-523`, observation `:499-502`, widened to translations by `records/author-calls.md:556`, the translation half `N50`'s, and its text now reads "Every rewrite the optimizer adopts, and every translation that changes emitted code, carries evidence". Goal condition 2 stands at `docs/goals/enforcement.md:40-45`, condition 3 at `:46-51`.

⚑ §2's sysface row (`:62`) and §3 (`:118-119`) read "no effectful TFn reaches `opt-tfns`" until 2026-11-18. `opt-tfns` runs on every TFn `compile-fn` emits, before `filter-erasable` (`lib/lowering/compile-back.chiral:275`, `:182-189`), and a crossing `i-prim` erases to a call into its entry (`lib/lowering/tal/erase.chiral:343`), so effectful TFns are rewritten and ship. `lowerable-prim?` (`compile-back.chiral:289-298`) is the skip diagnostic's helper and filters nothing on this path. Under `E218` a crossing op is an op `eval-prim` lacks and answers `r-err`, so an entry reaching one reads `vacuous`, counted. The share of shipped TFns this leaves unchecked is unmeasured.

⚑ §2 reading 2 read "35 of the 40 lowerable op names" until 2026-11-18. `op-parse` names 16 ops and `prim2lib-table` 38 rows (`lib/lowering/tal/erase.chiral:136-156`, `:157-202`), 54 names; `eval-prim` answers 8 of them (five arithmetic, three seal exits, `eval.chiral:91-106`) and `(v-i64 0)` for the other 46 (`:99`, `:106`).

⚑ §6 (`:247-251`) measured 203 free until 2026-11-18. The highest minted at `c59d2876` is `E341`; `pack.py --mint` recomputes.

⚑ Residue rows `:290-291` named no owner until 2026-11-18. Both are `enforcement/N35`, `E218`. Row `:292`'s owner is `enforcement/N33` (`docs/arcs/enforcement-arc.md:587`, `:895`), and `records/author-calls.md:55` sets no standing bar.

⚑ Residue drift `:296-299` read FD-55's citations as resolving in the working tree only until 2026-11-18. At HEAD they resolve: header `records/findings.md:1475`, §1 `:1479-1486`, §2 `:1487-1494`, §3 `:1495-1508`, §4 `:1509-1522`, §7 `:1535`, `element:` `:1544`.

### 7.3 Citations re-taken at `c59d2876`

| claim | cited | at `c59d2876` |
|---|---|---|
| `tal-eval` | `eval.chiral:98` | declared `:130`, defined `:147-148` |
| the spine | `:111-187` | `:129-247` |
| `eval-prim`, fallbacks | `:86-95`, `:88`, `:95` | `eval-prim` `:93-96` routes the seal exits, `eval-prim2` `:97-106`; fallbacks `:99`, `:106` |
| `i-prim` arm | `:132-134` | `:168-170` |
| every `i-const` read as `v-i64` | `:131` | `:167` |
| a non-constructor scrutinee | `:180` | `:240` |
| `i-call` arm | `:135-144` | `:171-182`, results a list since `E263` |
| cell ids in allocation order | `:150` | `:188` |
| sysface omitted | `:11` | holds |
| importers of `lowering/tal/eval` | zero | two, neither in the compiler closure: `prog/e263-n-ary-return.prog:28`, `tools/test/samples/e314/e314_eval.prog:7` |
| `opt-tfns` | `compile-back.chiral:246-250` | `:250-254`; called by `lower-pool` `:275` and by the dispatcher arm probe `:400`, which is diagnostic (`back-program-x` ships `pruned`, `:442-446`); import `:16` holds |
| `lowerable-prim?` | `:280-289` | `:289-298` |
| `fold-prim`, `fold-cmp`, the folded comparison | `optimize.chiral:60-67`, `:68-73`, `:92` | `:60-67`, `:68-74`, `:92` |
| case on a known constructor | `:140` | `dispatch` `:136-142`; `fold` `:146` |
| `dead` | `:166-174`, `:192` | `droppable?` `:174-182`, `dead` `:200` |
| `optimize`, `specialize-raw` | `:262-263`, `:249-256` | `:272-273`, `:258-269`, `(dead (fold ...))` at `:266` |
| op names, comparisons, byte-library rows | `erase.chiral:91-108`, `:97-99`, `:112-142` | `op-parse` `:136-156`, comparisons `:143-145`, `prim2lib-table` `:157-202` |
| a string literal | `lower.chiral:241-244` | `:295` |
| `TalTy` | `ssa.chiral:20-21` | `:22-23` |
| the falsifier's path | `render.chiral:448-449`; `utf8.chiral:104-105`, `:42`, `:52-86` | `str-cols` `render.chiral:564-565`; `decode-utf8` `utf8.chiral:104-105`, `decode-from` `:95`, `utf8-decode1` `:46` |
| the census root | `prog/optimizer-census.prog:49-53`, `:76-78` | imports `:49-55`, `re-check` `:76-79`; reads `tfns=2045 ok=1984 err=61` at `cec62520` (EN-86) |
| PRB-70 | `records/lenses/problems.md:984-986` | heading `:983`, the ruling `:987` (⚑ read heading `:982` until 2026-11-18, §7.6) |
| translation validation per compilation | `decision-self-verification.md:175` | holds |
| `N7`, `N8` | `enforcement-arc.md:538`, `:539` | `:561`, `:562` |
| `X10`, `X11` | `emitted-speed-arc.md:335-336` | `:336`, `:337` |
| `dead` alone `33 passed, 9 failed` | EN-24, 2026-09-05 | not re-measured: it needs a mutant generation, owed at the SPEC's step 0 |

### 7.4 The mint packet, as ruled

- **Elements: one**, for §6's reason. The consumer is the gate; the
  per-compile half is `N43`'s and mints there.
- **Catalog row:**
  `| E<NN> | **The per-rewrite value check: every rewrite the shipping path adopts agrees with its input under tal-eval over a named corpus, or the gate reddens.** A run of both sides of one rewrite or one pass over argument tuples given as data, each result rendered canonically, one module enforcement/N43's in-compile half reuses; a subject root that prints both renderings per rewrite and entry and judges nothing; a native judge on E208's floor with a suite phase number, importing nothing under lowering/, that computes the verdict (agree with the entry count, disagree with the first differing entry and both results, vacuous, or exhausted) and accounts every vacuous or exhausted rewrite in a residue file under decision-census-gates; a corpus of named programs whose entries reach the rewritten TFns; an M-dead mutant, a scratch lib/ edit making opt-tfns adopt dead, that must redden. The in-compile half is enforcement/N43 (records/author-calls.md:117, :558) | Not built. Rests on E218: eval-prim covering fold's eight ops and dead's path, refusing an undefined op, and the literal table | OURS (prog/optimizer-census.prog, one stage later; E263's generator and judge split); nanopass's per-pass evaluation (PAPER, FD-55 §1); Alive2 over LLVM's unit tests and regalloc2's checker under fuzzing (FD-55 §4, FD-186) | SH |`
- **Ledger row:**
  `| E<NN> | rewrite-check | design | Per-rewrite value check under tal-eval: shared run module, subject root, native judge holding the verdict with a phase number and a census-gate residue; per TFn and per pass; in-compile half is enforcement/N43 | enforcement/N23 | SH |`
- **Size and closure.** Under `E330`'s rename, whichever lands first,
  `lib/lowering/tal/` reads `lib/lowering/lower/` and `tal-eval` reads
  `lower-eval`; the SPEC takes the names at its HEAD.

  | file | change | lines | inside `prog/compiler.prog`'s closure |
  |---|---|---|---|
  | `lib/lowering/tal/rewrite-check.chiral` (new) | the run, per TFn and per pass, over argument tuples given as data: each side's result rendered canonically, `v-cell` dereferenced through its own store, with arms for `r-oot`, `v-str` and `E218`'s `r-halt` and `v-bytes`; no verdict (⚑ §7.6) | 120 to 180 | no |
  | `prog/rewrite-check.prog` (new) | the subject root: front end, `lower-pool`, `prune-fix`, the before side by `compile-fn`, the corpus run, one line per rewrite and entry carrying both renderings; judges nothing (⚑ §7.6) | 180 to 260 | no |
  | `prog/gate-rewrite-check.chiral` (new) | the judge on `E208`'s floor, nothing under `lowering/` in its closure: the verdict per rewrite, the residue accounting and view of `docs/decisions/decision-census-gates.md`, the control rows, the replica row, `M-dead`, `M-vacuous` and the mutants `N49` derives (⚑ §7.6) | 400 to 550 | no |
  | `tools/test/rewrite-check.sh` (new) | the front end: resolves the subject over `lib/` and over each mutant's scratch `lib/`, no compiler generation, judges nothing (⚑ §7.6) | 60 to 120 | no |
  | `tools/test/samples/` | corpus fixtures, the program behind E174's G4 rows first, and the residue file (⚑ §7.6) | 2 to 4 files, and one residue file | no |
  | `tools/test/run-tests.sh` | one `run_phase` line at the first free number | 1 to 3 | no |
  | `lib/lowering/compile-back.chiral` | none | 0 | yes, untouched |
  | `lib/lowering/tal/eval.chiral` | none from this element; `E218` edits it | 0 | no |

  No `lib/` file inside the closure changes and no BUILD RULE cycle is owed.
- **Related:** §6's list, and `enforcement/N12`, `N33`, `N35` (`E218`), `N43`,
  `N48`, `N49`, `N50` · `E208`, `E256`, `E263`, `E264`, `E296`, `E318`,
  `E330`, `E333` · [[records/findings]] FD-186, FD-200 · PRB-226.

### 7.5 Residue

| needed | evidence | arc it belongs to |
|---|---|---|
| the roster row's text matches the ruling: "a disagreement refuses the rewrite and keeps the input" names neither the gate's verdict (the promote waits) nor `:558`'s (the compile is refused, naming the rewrite) | `docs/arcs/enforcement-arc.md:577` | enforcement, a roster edit |
| `tal-eval` models a crossing, so an effectful TFn's rewrite is checked instead of read `vacuous` | §7.2; `eval.chiral:11`; `chirality-machine/CM8` gives the step model in `spec.chiral` a crossing observable and leaves `tal-eval` out (`docs/arcs/chirality-machine-arc.md:230`) | enforcement, `enforcement/N86` (`docs/arcs/enforcement-arc.md:1693`; PRB-231, `records/lenses/problems.md:3026`) (⚑ read "unrostered" until 2026-11-18, §7.6) |
| `opt-census.sh` re-pinned and dispatched | PRB-226, owner `enforcement/N7`; the arc's residue items name `N12` | enforcement, already owned |

Unmeasured, added to §Residue's list: the share of shipped TFns that reach a
crossing; how many TFns each pool pass changes per self-compile.

Prior art: the gate half has pinned precedent, FD-55 §1 (the nanopass driver)
and §4 (Alive2 over LLVM's unit tests, `ALIVE2PLDI:33`), and FD-186 adds
regalloc2's checker run on every fuzz case (`RA2FUZZION:47`). The per-compile
half's precedent, CompCert's validator on every compile (FD-186,
`REGALLOCVAL:890`) and FD-200 (d), bears on `N43`. Nothing owed.

### 7.6 DESIGN audit, 2026-11-18, at `b054b301`

PASS. No NEEDS-AUTHOR is open: §5 decision 1 is ruled (`records/author-calls.md:117`, `:558`), and every fix below follows a ruling or a settled text. `lib/` and `prog/` carry no commit since `c59d2876` (`git log c59d2876..HEAD -- lib prog` is empty) and no uncommitted edit, so §7.3's code column holds at HEAD; each was re-opened. No probe was run.

⚑ §7.1 "The verdict serves both halves" (`:340-344`) and §7.4's subject row read the verdict computed in the subject root until 2026-11-18. That root imports `compile-back` and `optimize`, which define what is judged, so the verdict sat in a closure that holds its subject. `records/author-calls.md:545` puts the judgment in a judge whose closure holds no such module, and the tree's form for an evaluator-backed gate is `E263`'s: the generator imports what it measures and judges nothing (`prog/e263-n-ary-return.prog:1-9`), the judge reads its lines (`prog/gate-n-ary-return.chiral:16-19`). So `rewrite-check.chiral` is the run, both sides over argument tuples given as data, each result rendered canonically with `v-cell` dereferenced through its own store (cell ids are allocation order, `lib/lowering/tal/eval.chiral:188`); the subject root prints both renderings per rewrite and entry; the judge computes the verdict and imports nothing under `lowering/`. `N43`'s checker process imports the same run and judges in its own process, as `:558` places it. §7.4's catalog row, ledger row and size table are corrected in place.

⚑ §7.4's front end read "builds the subject and the mutant generations" until 2026-11-18. The subject imports `compile-back` and `eval` from the `lib/` it is resolved over, so `M-dead` (an edit of `opt-tfns`, `lib/lowering/compile-back.chiral:250-254`) and `M-vacuous` (an edit of `eval-prim2`, `eval.chiral:97-106`) are scratch-`lib/` edits that reach the subject through its imports, `E263`'s `mut` form (`prog/gate-n-ary-return.chiral:12-14`). No compiler generation is owed by the gate. EN-24's `row.sh` re-measure (§7.3, last row) still needs one.

⚑ §7.1's verdict arms (`:393-399`) gave `r-oot` no arm until 2026-11-18, though `RunR` carries it today (`eval.chiral:34`). Fuel bounds call depth, not call count: `:177` hands `(- fuel 1)` to the callee and the caller keeps its own. A pass-grain rewrite can change depth (an inline removes a level; a wrapper kept for the entry, as `E264`'s ledger row keeps one, adds one). The arms: an entry whose input side answers `r-err` or `r-oot` does not evaluate there and drops out, toward `vacuous`; an input value or halt against an output `r-oot` reads `exhausted`, never `agree`; an input value or halt against an output `r-err` disagrees; `v-str` (`eval.chiral:30`, produced by `E218`'s literal table) compares by bytes.

⚑ The gate counts rewrites and carries a residue (every `vacuous` and `exhausted` rewrite), and until 2026-11-18 the design said only "counted". `docs/decisions/decision-census-gates.md:32-51` binds it: each such rewrite is fixed or listed in a declared residue file, an entry naming the TFn, its def's `file:line`, why it stands and the row that owns its fix; the gate blocks on an unlisted rewrite, a stale entry and an entry with no reason or owner, and prints the tree view on failure. Owners, by reason: an input side reaching a crossing, `enforcement/N86` (`docs/arcs/enforcement-arc.md:1693`, whose text names this route); an op among `E218`'s forty not yet defined, `E218`; an op outside `E218`'s census, today the eleven region-buffer allocators (`lib/lowering/tal/erase.chiral:194-199`), no row (residue below); a rewrite no corpus entry reaches, `enforcement/N43`, whose inputs are drawn from each function's type (`docs/arcs/enforcement-arc.md:597`); an `exhausted` entry, this row's corpus fuel, set at the SPEC. `M-vacuous` then reddens twice: its own row, and the listed `vacuous` entries its fabricated agreement turns stale.

⚑ §7.1 (`:367-370`) read "three designed passes name `N23` as their value check: `E264`, `E296` … and `E318`" until 2026-11-18. `E264`'s SPEC and its design (`emitted-speed/X3`) name no `N23`; the roster row names `E264` (`docs/arcs/enforcement-arc.md:577`). The SPECs that name `N23` as their check are `E296` (`:92`), `E318` (`:379`) and `E326` (`:264`). `E323` (`:40`) and `E325` (`:47`, `:278`) name it for a change to the lowering, a translation, which is `enforcement/N50`'s (`:604`); stale there, reported.

⚑ §7.4's `E330` note (`:477-479`) named the directory and `tal-eval` only until 2026-11-18. The sweep also renames `lower-pool` to `lowering-pool`, `lower-defs` to `lowering-defs` and `TalTy` to `LowerTy` (`docs/elements/specs/E330-chirality-lower-defined-built-SPEC.md:242`, `:409`, `:418-421`); the SPEC takes every name at its HEAD.

⚑ §5 decision 7 (`:235`) read DEFERRED to `LE18` and then, per §7.2, moving to `N43` until 2026-11-18. Under `:117` and `:558` this row builds no in-compile half, so the question is not this row's and defers nowhere; `N43` prices its own closure.

⚑ Citations taken before §7.3 and not re-taken there, at HEAD: `docs/arcs/lowering-and-emit-arc.md:220` (`:139`, `LE20`) is `:297`; `docs/elements/ledger.md:135` (`:230`, `E18`) is `:136`; the crossing list at `lib/lowering/tal/crossing-wraps.chiral:13-20` (`:62`) is the table at `:22-67`; PRB-70's heading is `:983` (fixed in place in §7.3).

**The seams.** `E333` (`enforcement/N24`, SPEC audited): its judge and front end are the form followed (`docs/elements/specs/E333-fold-rules-SPEC.md:251-312`). It judges fold's eight arms against the definition and the emitted instruction; this row judges whole rewrites under `tal-eval`, and fold's third rule, a case on a known constructor, is `enforcement/N42`'s to check by rule (E333 SPEC `:62`) and this row's by value. A fold-arm mutant that a corpus entry reaches reddens both gates; `N49` may take it. `N35` (`E218`, `design`): comparisons, the guarded division and halt (`docs/arcs/parts/enforcement-N35.md:146-150`), `v-bytes`, the literal table; its census counts 40 op names where HEAD has 54 (§7.2), the three seal exits already answer in `eval.chiral:91-96`, and the eleven allocators are outside it. `N12` (in redesign, EN-86): reads the same shipped set through `lower-pool` and `prune-fix` and judges target types under `ck-prog`; both gates are counting gates under the census decision, and neither reads the other's rows. `N86`: owner of every crossing entry in this gate's residue. `dead`'s `droppable?` drops any `i-prim` whose destination is unused (`lib/lowering/upper/optimize.chiral:178`), a crossing included, so a crossing that `dead` removes is a miscompile this gate reads `vacuous` until `N86` lands. Read from source, never run.

**Position sweep.** This row builds a gate over the tree's own pool, not a primitive that builds, formats, parses, frees, indexes or crosses on an exposed path. No class table is owed.

**Prior art.** The pins resolve: `ALIVE2PLDI:33`, `RA2FUZZION:47` (the call at `:77`), `REGALLOCVAL:890`. The generator and judge split is the tree's own `E263`. Nothing is owed.

**Residue added.**

| needed | evidence | arc it belongs to |
|---|---|---|
| the eleven region-buffer allocators (`buf-new`, `buf-grow`, `buf-snapshot`, `buf-from-arr` and their `hbuf` and `bbuf` siblings) answered by the evaluator, or refused by a row that owns them, so this gate's residue entries for them have an owner | `lib/lowering/tal/erase.chiral:194-199`; `E218`'s census of 40 (`docs/arcs/parts/enforcement-N35.md:139`) predates them; `eval.chiral:12-15` models `E259`'s slot face and not its allocators | unrostered: enforcement, a revisit of `N35` against `E259`'s names |
