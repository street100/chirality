---
row: checker-core/CK37
arc: checker-core
title: closed arithmetic in a type index is normalized before comparison: `(+ 0 1)` matches `1`. Measured unnormalized by probe P3c (`docs/arcs/parts/memory-discipline-M4.md` §10) ⚑ 2026-11-07, `CK43`'s DESIGN audit: unless closed arithmetic is folded in the evaluator, `(+ 3 1)` as a refinement operand stays refused under `CK43`'s rule, a completeness cost and no soundness one.
kind: law
origin: new
req: 3
status: audited
updated: 2026-11-09
---

# checker-core/CK37: closed arithmetic in a type index is normalized before comparison

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** an application of an `I64` arithmetic primitive to two integer literals evaluates to the literal the machine computes, wherever the kernel evaluates a type, so `(Ix (+ 0 1))` converts with `(Ix 1)`, a dependent seat substituted at a literal yields a literal index, and a refinement operand that is closed arithmetic folds to a constant bound. The fold stays inside closed terms: an open term, a global and a trapping operation stay stuck.
- **Serves:** requirement 3 of [[arcs/checker-core-arc]] (`docs/arcs/checker-core-arc.md:155`), "A rule the tree records as refusing refuses every case it claims to refuse", from its converse side: conversion's claim is that it compares normal forms (`normalize`, `lib/typing/kernel.chiral:906`), and two closed indices with one value are refused as different. The row's own cell names requirement 3 (`docs/arcs/checker-core-arc.md:655`).
- **Goal:** [[goals/self-hosting]] condition 5 through the arc; [[goals/enforcement]] condition 1 (`docs/goals/enforcement.md:27`) through §5.2, the checker-bomb class of [[banks/attack-position]] Shard 8, which the fold defuses for closed input.

## 2. What the tree holds

Measured 2026-11-09 at `c1002ddf`, each probe one `bin/chirality check` under the containment cap; probe files in this session's scratchpad `ck37/`.

- **Bank:** [[banks/verification]] carries the kernel as a whole and holds no shard for evaluation of primitives. [[banks/attack-position]] Shard 8 (`docs/banks/attack-position.md:142-173`) is the position: checking is run on code nobody trusted, and its checker-bomb row (`:162`) names "a type that doubles under normalization". No bank holds conversion's reduction rules; the shard census below is the kernel's own outline.

### 2.1 Where type-level terms meet

| what exists | where | rung | reached by |
|---|---|---|---|
| `+`, `-`, `*`, `/`, `%`, the bitwise ops, the shifts and `mulhi`/`mulhu` are externs; a use elaborates to `t-prim` and evaluates to a stuck neutral `v-ne (n-prim n) nil` | `lib/prelude/prelude.chiral:59-76`, `lib/typing/kernel.chiral:731` | IMPLEMENTED | every compile |
| application of a neutral snocs the argument onto its spine and never computes | `vapp`, `lib/typing/kernel.chiral:767-772`, the arm at `:771` | IMPLEMENTED | `eval-term`'s `t-app` arm (`:727`), `clos-apply` |
| conversion: a literal meets only a literal (`:800`); a neutral meets a neutral by head and spine (`conv-neut`, `:823-828`); a data type's indices by `conv-spine` (`:806-808`, `:860-866`); a refinement by base and constraint equality (`:809-811`) | `lib/typing/kernel.chiral:777-821` | IMPLEMENTED | `subtype` (`:916-939`), every annotation and argument check |
| a refinement atom's operand is evaluated and kept only as a literal or a bare variable (`fold-atoms`, `:1593-1603`); at the declaration site an operand that evaluates to neither is refused (`check-ratoms`, `:1658-1670`, through `operand-ok?`, `:1640-1644`, rendering `jg-refine-opnd-form`, `lib/typing/diag.chiral:461`) | `lib/typing/kernel.chiral` | IMPLEMENTED | `eval-term`'s `t-refine` arm (`:738`) |
| a global stays stuck at evaluation | `lib/typing/kernel.chiral:730` | IMPLEMENTED | |
| E275's transfer functions read terms on `check-against`'s refused branch, and answer a non-negative ceiling for `band`, `bor`, `bxor`, `shr` at a literal | `bt-rng` (`lib/typing/kernel.chiral:1696`), rules at `lib/typing/refine.chiral:169-203` | ENFORCED (Phase 72) | term-level checks only; no type-level path |
| the lowering binds each arithmetic prim by name: `+` to `%` from a builtin table "not Sig-declared" (`lib/lowering/compile-back.chiral:59-71`), the rest by name in `lib/lowering/tal/erase.chiral:141-153` | | IMPLEMENTED | every emit |
| run-time semantics: overflow wraps (`docs/definitions/bug-classes.md:86`); `/` is Euclidean, `INT_MIN / -1` is `INT_MIN`, a zero divisor halts (`docs/definitions/tal-spec.md:78-85`), held natively by `x-div-guarded` (`lib/lowering/x64/mach.chiral:172-181`, `:299-306`); shifts take the count from `cl` (`mach.chiral:317-337`) | | ENFORCED | |
| the optimizer already folds `+ - * / %` over two constants, refusing a zero divisor (`fold-prim`, `lib/lowering/upper/optimize.chiral:60-66`) | | IMPLEMENTED | the emit path |
| the checker's fuel: `v-fuel` is a reserved constructor (`lib/typing/kernel-core.chiral:43`) in a module outside the compiler's closure (arc G6, `docs/arcs/checker-core-arc.md` §3) | | SEEDED | nothing |

### 2.2 The probes

| # | probe | result at HEAD |
|---|---|---|
| q1 | `(-> (Ix 1) (Ix (+ 0 1)))` by the identity (P3c's shape) | `type mismatch` |
| q2, q3 | `(Ix 1)` to `(Ix 1)`; `(Ix (+ 0 1))` to itself | OK, OK |
| q4 | `(Ix (+ 1 0))` to `(Ix (+ 0 1))` | `type mismatch` |
| q8, q19 | `(Ix 4)` to `(Ix (* 2 2))`; `(Ix 3)` to `(Ix (band 7 3))` | `type mismatch`, `type mismatch` |
| q9 | `(Ix INT_MIN)` to `(Ix (+ 9223372036854775807 1))` | `type mismatch` |
| q10, q11 | `(Ix 0)` to `(Ix (/ 1 0))`; `(Ix (/ 1 0))` to itself | `type mismatch`; OK |
| q12 | `(w n I64)`, `(Ix (+ n 0))` to `(Ix n)` | `type mismatch` (open; stays so) |
| q13 | `step : (-> (w c I64) (Ix c) (Ix (+ c 1)))`; `(step 0 x)` where `(Ix 1)` is wanted (M4's P3a shape) | `type mismatch` |
| q14, q18 | two steps from `(Ix 0)` to `(Ix 2)`; one step at `c` = I64 max to `(Ix INT_MIN)` | `type mismatch`, `type mismatch` |
| q5 | `(def g (refine I64 (< (+ 3 1))) 9)` | `refinement operand must be a constant or a bare variable` |
| q15, q16, q17 | `need-lt : (-> (w n I64) (refine I64 (< n)) I64)` at `(+ 3 1) 2`; at `(+ 3 1) 9`; at `4 9` | OK; **OK**; `cannot prove refinement` |
| t1 | `(def g (refine I64 (< 4)) (+ 1 2))` | `cannot prove refinement` (term level, outside this row) |
| x2 | a root without the prelude declaring `(extern + (-> I64 I64 Str))` | loads to the type check |
| b22, b26, b30 | `(Ix T)` to `(Ix T)` where `T` is 22, 26, 30 nested lets each doubling the last, from `(+ 1 1)` | OK in 0.75 s, 9.11 s, 137.16 s |
| m22, m26 | the same `T` at 22 and 26, wanted at `(Ix 0)` | `type mismatch` at 646 MB peak; killed at the 1024 MB cap in 1.28 s |
| ob24 | b-shape at 24 levels from `(+ n 1)`, `n` a dependent binder | OK in 2.49 s |
| s1 | `bin/chirality run` of a program computing each of the 13 over operands offset by a run-time zero: wrap of `+`, `-`, `*`; `/` and `%` at `-7 2`, `7 -2`, `INT_MIN -1`; `band 7 3`, `bor 5 2`, `bxor 7 2`; `shl 1 63`; `shr -8 1` against `sar -8 1`; `mulhi -1 2` against `mulhu -1 2`; counts and divisors as run-time values too | exits 0: `INT_MIN`, `MAX`, `INT_MIN`, -4, 1, -3, 1, `INT_MIN`, 0, 3, 7, 5, `INT_MIN`, 9223372036854775804, -4, -1, 1. One expected value flipped exits at that row (15) |
| s2 | the same `/`, `%`, `shr`, `sar`, `mulhi`, `mulhu` rows over literal operands, the optimizer's and the immediate-form path | exits 0 |

q16 is PRB-149's drop (`fold-atoms`' arms at `lib/typing/kernel.chiral:1601-1603`) reached through closed arithmetic: `9 < 4` is false and the call checks. b30 ran past the 60 s probe limit: `timeout` did not reach the contained process, and it finished on its own.

### 2.3 Elements in flight on the same code

| element | touches | relation |
|---|---|---|
| `E278` (design) | `vapp`'s fallthrough `stuck` and `head-eq`, `quote-neut` (`docs/elements/ledger.md:531`) | same function as the fold; land after it |
| `E279` (design) | `fold-atoms` returns `Maybe Constraint`; its gate row R3 `(need-lt (+ 3 1) 99999)` expects `jg-refine-opnd-bind` (`docs/elements/specs/E279-refined-seats-fact-never-dropped-SPEC.md:332`); its A7 admits an operand that evaluates to a literal (`docs/elements/ledger.md:532`) | the fold turns R3's operand into the literal 4 |
| `E287` (design) | 15 `conv` and `subtype` sites sequenced by `case` (`docs/elements/ledger.md:540`) | no shared site |
| `E289`, `E292` (design) | the refusal's read-back and its budget (`docs/elements/ledger.md:542`, `:545`) | m22, m26 are their bomb on a closed index; the fold removes the closed case |

### 2.4 Census: what is refused today and would check

`grep -rnE` for one of the 13 operators applied to two integer literals over `lib`, `prog`, `tools/test` (`.chiral`, `.prog`, `.port`, `.sh`) returns two sites in type-adjacent lines, `lib/typing/diag.chiral:265` and `tools/test/samples/e170_refine_top.prog:77`, both term level; over `tools/test/samples` it returns ten files, each term level. `tools/test/samples/e259/b4_negative.prog:6` passes `(- 0 1)` to `buf-new`'s refined seat (`lib/memory/buf.chiral:41`) and is refused by `check-against` on the term, which the fold does not read. **No source in the tree is refused today and checks after the fold, and no gate row flips.** The cases that move are designed elsewhere and in §2.2: M4's P3a and P3c (`docs/arcs/parts/memory-discipline-M4.md:551-570`), q1, q4, q8, q9, q13, q14, q18, q19 and q5 at a satisfied value now check; q16 now refuses; E279's R3 changes its refusal.

### 2.5 Prior art

`records/findings.md` FD-198. Lean 4 reduces `Nat` operations only when both arguments reach literals, in `whnf` before unfolding and in lazy delta reduction only on closed terms, over GMP numerals, and caps every computed numeral at 128 MB because a closed `Nat.pow` can be made arbitrarily large (LEANTC:31-36, :603-615, :630, :721, :1068). Agda evaluates a bound built-in by its primitive on closed terms and by its definition otherwise, and checks the two agree (AGDANATBI:228-232, :278). Both leave an application with a non-literal argument stuck. The pitfall each pays for is unbounded numerals: Lean's size cap is trusted kernel code written for it. An `I64` fold has a one-word result and owes no cap. The optimizer's `fold-prim` (`lib/lowering/upper/optimize.chiral:60-66`) is the in-tree precedent for refusing a zero divisor.

## 3. The delta

1. **The reduction rule.** `vapp`'s neutral arm (`lib/typing/kernel.chiral:771`) computes nothing. A rule is owed: an `n-prim` head of a name in the fold table, whose spine reaches exactly two `v-lit-i` arguments, evaluates to `v-lit-i` of the machine result. Every consumer in §2.1 then sees the literal with no change of its own: `conv-struct`'s literal arm, `fold-atoms`' literal arm, `operand-ok?`, `quote-val`.
2. **The operation table and its edges.** Thirteen names. Overflow wraps, the run-time semantics (`docs/definitions/bug-classes.md:86`). A zero divisor and a shift count outside 0 to 63 stay stuck.
3. **The gate.** Nothing asserts conversion over an index. A phase is owed with admits, refusals, the bomb rows and mutants (§6).

Three gaps stay with other owners: term-level `check-against` over a closed sum (t1), the open doubling bomb (ob24), which is `checker-core/CK54`'s (`docs/arcs/checker-core-arc.md:672`), and PRB-17's extremes (§5.2).

**Verdict:** a real delta, one rule of about 30 lines in `lib/typing/kernel.chiral` and its gate.

## 4. The shapes

### Shape A: delta step in `vapp`
- **Form:** `vapp`'s `(v-ne h sp)` arm calls `prim-fold h (snoc sp a)`, which returns `v-lit-i k` when `h` is `n-prim n`, `n` is in the table, the spine is two `v-lit-i`, and the operation is defined at them; otherwise `v-ne h sp`. The operation is computed by the checker's own primitive of the same name, so the fold and the lowered program run one instruction sequence (§2.1's lowering rows).
- **Costs:** one arm and two small functions, about 30 lines; a folded index prints as its literal in a refusal.
- **Forbids:** the closed term reaching conversion or a refinement as a spine. Wanted.

### Shape B: fold inside `conv` only
- **Form:** `conv-neut` and `conv-struct`'s literal arm compute a two-literal prim spine on demand.
- **Costs:** two comparison sites now, and every site `E287` sequences later; `fold-atoms` and `operand-ok?` still see the spine, so q5 and E279's R3 stay refused and q16 stays open until E279.
- **Forbids:** nothing it should. Refused: it misses the ⚑ note's own case.

### Shape C: fold at elaboration
- **Form:** the surface rewrites a literal-literal application before the kernel sees it.
- **Costs:** a pass in `lib/surface/`.
- **Forbids:** nothing at a dependent seat: q13's `(+ c 1)` becomes closed only after `c := 0` is substituted at evaluation. Refused: it misses M4's P3a, the row's motivating case.

### Shape D: a normalizing pass over values before each comparison
- **Form:** a `fold-val` walk applied to both sides at each `conv` and `subtype` entry and in `fold-atoms`.
- **Costs:** a second walk the size of the value at every comparison; a site missed is a silent hole.
- **Forbids:** what A forbids, at more sites.

## 5. The call

- **Chosen:** Shape A. NbE has one place where an application meets its head, `vapp`, and a rule there is seen by every consumer with no consumer changed; Lean's `reduce_nat` sits at the same point in `whnf` (LEANTC:721). B and C each miss a case the row names; D does A's work at more sites.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | overflow: wrap or refuse | RESOLVED: wrap | the index mirrors a run-time value, and `+`, `-`, `*` wrap at run time (`docs/definitions/bug-classes.md:86`); `INT_MIN / -1` is `INT_MIN` on every floor (`docs/definitions/tal-spec.md:84`). A fold that refused would leave `(+ MAX 1)` stuck where the run computes `INT_MIN` (q9, q18), a false refusal and no gain in soundness |
| 2 | the table | RESOLVED: `+ - * / % band bor bxor shl shr sar mulhi mulhu` | the `I64 I64 -> I64` externs of `lib/prelude/prelude.chiral:59-76`, each total on two words except at the edges of #3 |
| 3 | the edges | RESOLVED: stuck at divisor 0 for `/` and `%`, and at a shift count outside 0 to 63 | a zero divisor halts the run (`docs/definitions/tal-spec.md:85`) and computing it in the checker would halt the checker on untrusted input (Shard 8); the optimizer refuses the same case (`lib/lowering/upper/optimize.chiral:65-66`). A count outside 0 to 63 has its meaning from the machine's masking (`lib/lowering/x64/mach.chiral:317-337`), and leaving it stuck costs nothing |
| 4 | comparisons `=i <i <=i` | DEFERRED(`E278`) | folding them yields a `Bool` constructor, which makes `eval-case` (`lib/typing/kernel.chiral:712-718`) reduce a type-level `case`; `E278` reshapes the stuck case first (`docs/elements/ledger.md:531`). Limit L1 |
| 5 | identification by name, with no type pin | RESOLVED | the lowering binds these names by name whatever the declaring module (`lib/lowering/compile-back.chiral:59-71`, `lib/lowering/tal/erase.chiral:141-153`), so a folded literal is the word the lowered call computes. An extern declaring `+` at another type (x2) is extern honesty, `E204`'s; no `load-extern-buf`-style pin (`lib/module/loader.chiral:614-624`) is owed here |
| 6 | must not unfold an open term | RESOLVED | the rule reads `v-lit-i` arguments only; `n-var`, `n-global` and `E278`'s heads stay stuck (q12, R2, R5) |
| 7 | must not change a refinement's meaning | RESOLVED | a refinement over a closed operand means the bound the run computes; `fold-atoms` gets that word through its literal arm (`:1599`), and the decision procedure is untouched. PRB-17's extreme bounds stay `E09`'s (§5.2) |
| 8 | order in the kernel queue | RESOLVED: after `E279`, before `E286` | `E278` rewrites `vapp`'s fallthrough (`docs/elements/ledger.md:531`); `E279`'s R3 (`E279` SPEC `:332`) is retargeted in this element's commit to `cannot prove refinement` with `(need-lt (+ 3 1) 2)` admitted beside it, which is cleaner once than as a SPEC revisit. No site is shared with `E286` to `E295` or `E287` |
| 9 | term-level closed sums (t1) | OUT OF ROW | `check-against` reads the term (`:1678-1690`) and never its value; the row is "in a type index". Limit L2, reported to the arc |

### 5.1 Soundness

A fold replaces a two-literal spine by the word the same-named primitive computes at run time. Conversion then equates two closed indices exactly when the run computes one word for both, which is what an index tracking a run-time value means. The checker computes with its own primitives, built by the compiler whose lowering the program runs, so the two agree on every self-hosted generation; the fixpoint (`[[banks/verification]]` shard 1) is what holds that agreement. Stuck cases keep today's structural comparison (q11).

### 5.2 The position sweep: Shard 8, a checker bomb

[[banks/attack-position]] Shard 8 is swept (`docs/banks/attack-position.md:142`). The fold sits in the checker on input nobody trusted. The classes that reach it:

| class (Shard 8 row) | today | how the shape holds it |
|---|---|---|
| a checker bomb: a type that doubles under normalization (`:162`) | b30 takes 137 s on 1.6 KB of source and m26 is killed at 1024 MB on 0.7 KB, closed doubling through `let` (§2.2) | **construction**: each fold maps a spine of two words to one word in O(1), so a value never grows and closed doubling collapses to one literal per level. Gate rows A9, A10. Lean needs LEAN_NAT_MAX_SIZE (LEANTC:31-36) because GMP numerals grow; a word does not |
| the same, open: doubling from a variable (ob24) | 2.49 s at 24 levels, exponential with b22 to b26 | **limit L3**: no fold applies to an open term. `conv` walks shared values as trees; `E289`/`E292` own the read-back half (m-shape), and `checker-core/CK54` (`docs/arcs/checker-core-arc.md:672`, PRB-183) owns the success half, the memo the shard's held-by cell names (`:162`) |
| a crash or trap at an edge input (`:159`) | | **construction**: divisor 0 and out-of-range shifts never reach the checker's primitive (#3); `INT_MIN / -1` and `INT_MIN % -1` take the guarded branch (`lib/lowering/x64/mach.chiral:299-306`, s1). Gate rows R3 and R8 run each zero divisor, R4 and R9 to R11 each count outside 0 to 63, and each requires a refusal with no trap; A15 and A16 admit the two `INT_MIN` by -1 folds |
| a construct that triggers an open soundness hole (`:161`) | PRB-149 via q16; PRB-17 at both extremes | q16 closes for closed operands (R1). PRB-17: `(refine I64 (> 9223372036854775807))` and `(refine I64 (< -9223372036854775808))` each check at a value outside them (measured 2026-11-09); the fold adds spellings that reach the same bounds (`(+ MAX 1)`) and no new reach, since the literal is writable directly. `E09` owns it |
| a result that differs across platforms (overflow) (`:172`) | | **construction**: the fold is the run's own instruction, by name; gate row A24 runs every folded expression natively and compares (s1's shape) |
| the checker's own fuel (`:162`, held-by) | `v-fuel` reserved and unreached (§2.1) | the fold adds no unbounded step, so it owes no fuel; the bank's held-by cell names an unbuilt mechanism |

## 6. The mint packet

- **Elements:** one. The rule, the table and its edges constrain each other (the edges are where the rule must not fire), and the gate tests all three.
- **Band:** `UNASSIGNED`; the arc reserves no block (`docs/arcs/checker-core-arc.md`, reserved element block: none).
- **Catalog row:**
  `| E<NN> | **Closed integer arithmetic in a type folds at evaluation**: vapp computes an I64 primitive applied to two literals, by the same-named primitive, so (+ 0 1) converts with 1, a dependent seat at a literal yields a literal index, and a closed refinement operand is a constant bound; thirteen operations, overflow wraps, a zero divisor and a shift count outside 0 to 63 stay stuck, comparisons stay stuck; no open term, global or identity is touched | law | closed literal reduction in conversion: Lean 4's reduce_nat on literal arguments in whnf and closed lazy delta, with its numeral size cap; Agda's closed-term primitives for bound Nat built-ins; FD-198 | internal | a closed index was a stuck spine, so (Ix (+ 0 1)) met (Ix 1) as a type mismatch and M4's builder had to avoid arithmetic at literal cursors (P3a, P3c); (need-lt (+ 3 1) 9) checked through fold-atoms' drop (PRB-149); 30 doubling lets took 137 s to check and 26 hit 1024 MB in a refusal | SH |`
- **Ledger row:**
  `| E<NN> | kernel | design | Closed integer arithmetic in a type folds at evaluation: vapp's v-ne arm (lib/typing/kernel.chiral:771) calls prim-fold over the snocced spine; thirteen names; stuck at divisor 0 and shift count outside 0 to 63. Lands after E279, before E286; retargets E279's R3 to cannot prove refinement. Check: admits A1 (Ix (+ 0 1)) at (Ix 1), A2 (+ 1 0) against (+ 0 1), A3 (* 3 5) at 15, A4 (+ MAX 1) at INT_MIN, A5 (step 0 x) at (Ix 1), A6 two steps at (Ix 2), A7 (band 7 3) at 3, A8 (need-lt (+ 3 1) 2), A9 b30 under a 5 s bound, A10 m-shape at 30 levels refused under 64 MB, A11 (refine I64 (< (+ 3 1))) at 2, A12 (- INT_MIN 1) at MAX, A13 (/ -7 2) at -4, A14 (% -7 2) at 1, A15 (/ INT_MIN -1) at INT_MIN, A16 (% INT_MIN -1) at 0, A17 (bor 6 3) at 7, A18 (bxor 6 3) at 5, A19 (shl 1 63) at INT_MIN, A20 (shr -8 1) at 9223372036854775804, A21 (sar -8 1) at -4, A22 (mulhi -1 2) at -1, A23 (mulhu -1 2) at 1, A24 a native program computing each expression of A1 to A23 over operands offset by a run-time zero exits 0, so every admitted literal is the run's word; refusals R1 (need-lt (+ 3 1) 9) cannot prove refinement, R2 (+ n 0) against n, R3 (/ 1 0) against 0 with no trap, R4 (shl 1 64) against 1, R5 a global constant against its literal, R6 e259 B4 still refused, R7 (refine I64 (< (+ 3 1))) at 9, R8 (% 1 0) against 0 with no trap, R9 (shl 1 -1) against INT_MIN, R10 (shr 1 64) against 1, R11 (sar -8 -1) against -1, each of R4 and R9 to R11 wanted at the word the machine's count masking computes; mutants MK1 the fold off, MK2 the fold at a non-literal argument, MK3 divisor 0 folded for / (the checker traps), MK4 divisor 0 folded for %, MK5 the count's upper bound dropped, MK6 its lower bound dropped, and MT1 to MT13 one per table name, each name dispatched to another primitive of the table (+ to -, - to +, * to +, / to %, % to /, band to bor, bor to bxor, bxor to bor, shl to shr, shr to sar, sar to shr, mulhi to mulhu, mulhu to mulhi), each red on its own row | checker-core/CK37 | SH |`
- **Size:** `lib/typing/kernel.chiral` about 30 lines (one arm, `prim-fold`, a 13-row name dispatch in the style of `fold-prim`, `lib/lowering/upper/optimize.chiral:60-66`); a phase script and a native judge in the shape of Phase 72 (`tools/test/refine-bits.sh`, `prog/gate-refine-bits.chiral`), about 120 and 200 lines; about 35 fixtures of under 10 lines each from §2.2 and s1; the E279 gate's R3 fixture retargeted. Basis: Phase 72 carries 23 rows over a rule of similar size (`docs/elements/ledger.md:528`).
- **Related:** [[arcs/parts/checker-core-CK43]], [[arcs/parts/memory-discipline-M4]], [[banks/attack-position]], `records/findings.md` FD-198.

### Limits

- **L1** comparisons stay stuck until `E278` settles the stuck case (§5 #4).
- **L2** a closed sum checked against a refinement at term level (t1) is refused; `check-against` reads the term (`lib/typing/kernel.chiral:1678-1690`). The arc holds no row for it.
- **L3** open doubling (ob24) stays exponential in `conv` until `checker-core/CK54` (`docs/arcs/checker-core-arc.md:672`) builds the memo over shared values.

## 7. DESIGN audit, 2026-11-09

Measured at `HEAD` `a2daf0fb`, `bin/chirality-bin` sha256 `c455d4ad46b4…`. Probes are single `bin/chirality check` or `run` calls under `tools/contain/contain.sh -m 1024 -t 60`, run one at a time, files in `/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/ck37/`.

**Verdict: PASS.** No author-tier FLAG. Every FIX edits a line in place, so no citation into this file moves.

| # | check | finding |
|---|---|---|
| 1 | Citation truth | §2.1's kernel spans (`:727`, `:730`, `:731`, `:738`, `:767-772`, `:777`, `:823`, `:860`, `:906`, `:916`, `:1593`, `:1640-1644`, `:1658`, `:1678`, `:1696`), `diag.chiral:461`, `prelude.chiral:59-76`, `compile-back.chiral:59-71`, `erase.chiral:141-153`, `optimize.chiral:60-66`, `mach.chiral:173`, `:299-306`, `:325-337`, `tal-spec.md:78-85`, `bug-classes.md:86`, `kernel-core.chiral:43` and the ledger rows `:528`, `:531`, `:532`, `:540`, `:542`, `:545` say what the design says. FIX: Shard 8's rows sat four lines off, the bomb at `:162`, the trap at `:159`, the soundness hole at `:161`; four cites corrected |
| 2 | Phantom feature | `vapp`'s `v-ne` arm only snocs (`lib/typing/kernel.chiral:771`); `eval-case` reduces a `v-con` scrutinee only (`:712-718`), so no literal reaches a `case`. The delta is real. FIX: §3, §5.2 and L3 said the open doubling success half has no owner, while `checker-core/CK54` (`docs/arcs/checker-core-arc.md:672`) is that row and Shard 8's held-by cell names its memo (`docs/banks/attack-position.md:162`) |
| 3 | Shape honesty | four distinct shapes, each refused on a case the row names |
| 4 | Decision discipline | #4 defers to `E278`, minted. #1 and #3 rest on `tal-spec.md:84-85` and `optimize.chiral:65-66`. #8 retargets `E279`'s R3 (`E279` SPEC `:332`); no needle in `E278`'s or `E279`'s SPEC matches the `vapp` line this row edits, and `E278`'s R4 is a `case` operand (`E278` SPEC `:548`), untouched. No `E28x` to `E30x` SPEC or `CK4x`/`CK5x` design holds a closed arithmetic fixture other than `CK43`'s c04, which is `E279`'s R3 |
| 5 | Mint packet | band `UNASSIGNED` matches the arc; every `E#` named is minted. FIX: the gate named five of the 13 operations and none of `-`, `/` at a value, `%`, `bor`, `bxor`, `shr`, `sar`, `mulhi`, `mulhu`; MK5 alone could not tell `*` from `+` at A3's `(* 2 2)`, nor `bor` from `bxor` at disjoint bits. Added A12 to A24, R8 to R11, MK4 to MK6 and MT1 to MT13, A3 moved to `(* 3 5)`, operands chosen so each swap mutant moves exactly its row, and the size re-taken |
| 6 | Position sweep | Shard 8 swept with a class table; every class answered by construction, a gate row or a limit with an owner |

**Wrapping agrees with the run.** s1 computes all 13 natively over operands the optimizer cannot see, and s2 over literals: `/` and `%` Euclidean at mixed signs, `INT_MIN / -1` = `INT_MIN`, `INT_MIN % -1` = 0, `shr -8 1` zero-fills to 9223372036854775804 and `sar -8 1` sign-fills to -4, `mulhi -1 2` = -1 and `mulhu -1 2` = 1. The binary holds one floor (`grep op-sar` over `lib/` lands in `prelude`, `erase` and `mach` only), so the checker's own `/` is `x-div-guarded` (`mach.chiral:299`), the instruction the program runs. The fold must test the divisor and the count before calling the primitive; MK3 to MK6 hold that order. A24 pins agreement per row, which covers a lowering change landing before the next fixpoint.

**Refinements read the same.** A folded operand reaches `fold-atoms` through its literal arm (`:1599`) and the decision procedure is untouched, so PRB-149's `(need-lt (+ 3 1) 9)` reads `(< 4)` and refuses (R1), `(+ 3 1) 2` checks (A8), and q5's declaration checks at 2 and refuses at 9 (A11, R7). A wrapped bound such as `(< (+ MAX 1))` reads `(< INT_MIN)`, PRB-17's extreme, reachable today as the literal; `E09` owns it.

**Nothing else exposed.** A folded value is a `v-lit-i`; `conv-struct` compares it with a literal only (`:800`), `conv-neut` never sees it, and `eval-case` stays stuck on it. A refusal prints the literal where it printed the spine; no tracked test pins a message over a closed index (`grep` for `refine-opnd` and `operand must be` over `tools/test` returns nothing). `E289`'s bombs are closures over open arguments (`E289` SPEC `:403`), outside the fold.

**Probes re-run.** q1, q5, q10, q13 refuse as §2.2 records, q16 and q11 check, q17 reads `cannot prove refinement`.

**Prior art.** FD-198 pins Lean 4 and Agda; both fold only on literal arguments, which the design follows.
