---
row: checker-core/CK42
arc: checker-core
title: a variable the checker cannot resolve is refused, and a case stuck on an unknown value is a neutral of its own
kind: law
origin: new
req: 3
status: audited
updated: 2026-11-07
---

# checker-core/CK42: a variable the checker cannot resolve is refused, and a stuck case is its own neutral

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

Measured at `HEAD` `724951dc`. Every `lib/` line below is read with `git show HEAD:`, since the
working tree's `lib/` holds another lane's uncommitted build. `bin/chirality-bin` is sha256
`17a6769d…`, 1,757,560 B, the binary `checker-core/CK41` probed. Every probe is one
`bin/chirality check` over a `git archive` of `bin`, `lib` and `prog` in
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/ck42/`
(sources in its `p/`, the census in `scripts/census.py`), under a watchdog at 600 MB and 120 s.
Verdicts only; no compiled program was run.

## 1. The obligation

- **The row:** the evaluator never hands a judgment a value that names a binder it was not
  given. Two producers do today. (a) `nth` past the end of an environment returns `stuck`,
  which is `v-ne (n-var 0) nil` (`lib/typing/kernel.chiral:575`, `:580`): an index the
  environment cannot resolve reads as the outermost binder. (b) `eval-case` on a scrutinee
  that is no constructor returns the same `stuck` (`eval-case` at `:699-708`, the stuck arms at
  `:707-708`): a `case` on a variable, a
  global or a primitive application reads as the outermost binder. After this row, (a) yields
  a value every judgment refuses, and (b) yields a neutral that carries its scrutinee, its
  environment and its arms, so `conv` equates two stuck cases only when they are the same
  case on the same neutral.
- **Citations:** the roster cell (`docs/arcs/checker-core-arc.md:660`) and PRB-148's owner
  line (`records/lenses/problems.md:2077`) cite `eval-case` at `:707-708`, as `HEAD` reads;
  `:699-700` is its comment. (They read `:61-62` until `d7b4a173`.)
- **Serves:** requirement 3 of [[arcs/checker-core-arc]], "A rule the tree records as refusing
  refuses every case it claims to refuse". `ctx-lookup` claims an out-of-range variable
  refuses (`jg-var-range`, `:648-652`), `operand-ok?` claims a refinement operand is a literal
  or a bare variable (`:1594-1598`), and `conv` claims two types are one; probes k1 to k5
  below each pass one of them.
- **Goal:** [[goals/self-hosting]], condition 4, through requirement 3. [[goals/enforcement]],
  through the bounds class: k4c types an index bounded by 4000 as `(< n)` at `E259`'s
  `harr-get` (`lib/memory/buf.chiral:56`).
- **Not a consumer any more:** `checker-core/CK41`'s audit passed with its syntactic
  dependence test (D2, over `ub-at`), so `CK41` no longer waits on this row (coordinator,
  2026-11-07). Its requirement stands for this row: the case neutral carries the arms as well
  as the scrutinee, or a case over a later binder whose arm names an earlier binder stays
  invisible to `conv` (k8).

## 2. What the tree holds

- **Bank:** none refracts the judgment (`docs/arcs/checker-core-arc.md` §3, "No bank holds a
  refraction of the judgment itself"). [[banks/verification]] shard 1 is the fixpoint every
  kernel change rides under. This is a checker law over NbE's value domain, an internal
  position, so no attack-position sweep applies.

**The producers of `stuck`.** `stuck` is defined once and named nowhere outside the kernel
(`git grep` over `lib`, `prog`, `tools/test` at `HEAD`).

| producer | where | reached on a checked term by | rung |
|---|---|---|---|
| `nth`, empty environment | `:577-581`, comment "dead (E4 discharges 0<=i<len)" | `eval-term`'s `t-var` arm `:713` with an index outside the environment: a negative index from quoting a level the context lacks (A11 below, `docs/arcs/parts/checker-core-CK40.md` §2). The quote is re-evaluated at one site, `ensure-escapes` (`:1455`), and a level dangles there only from a `let` whose type names its binder; `CK40`'s audit census finds none in shipping code or a gate sample (`docs/arcs/parts/checker-core-CK40.md:405-418`), so no root reaches this arm today | IMPLEMENTED |
| `ctx-ty`, empty context | `:639-643`, "precondition: 0<=ix<len" | not reached: `ctx-lookup` tests `in-range` first (`:650`), and `narrow-side` (`:1698`) reads an index from a scrutinee `check-case` already inferred | IMPLEMENTED |
| `eval-case`, constructor with no arm and no default | `:707` | not reached: `check-case` refuses a non-exhaustive case (`jg-nonexhaustive`, finish-case) | IMPLEMENTED |
| `eval-case`, scrutinee no constructor | `:708` (`eval-case` is `:699-708`); the comment at `:699-700` reads "anything else is stuck (a neutral-scrutinee stuck-case neutral is slice-4 residue)" | every `case` on a variable, a global (globals never unfold, `:720`) or a primitive application, wherever a term is evaluated: a type, an argument at a dependent seat (`infer-app2` `:1081`), a refinement operand | IMPLEMENTED |
| `vapp`, head no function | `:762`, "ill-typed apply" | not reached: an application checks its head at a Pi (`infer-app2` `:1085`). The other caller is `conv`'s eta arm (`:770`, through `app-either` `:611-612`), which reaches `:762` only on a lambda compared with a value that is neither a function nor a neutral; two values of one type never are, and a bare type constructor at a function-kinded seat refuses (`List wrong number of type parameters`, §7 v1) | IMPLEMENTED |

**Every caller of `nth`.** Two, both in the kernel; `nth` is kernel-local (`bo-nth` in
`lib/evidence/blob-owner.chiral:78` and `nth-qty` at `:1365` are other functions).

| caller | where | index in range? |
|---|---|---|
| `eval-term`, `t-var` | `:713` | by the invariant that a term checked at a context is evaluated in that context's environment; broken by a level that outlives its scope (PRB-146, `CK40`) |
| `regions-held` | `:1004` | by construction: it walks the context and `env-of` the same context in step from 0 |

**Every consumer of `stuck`.** A consumer is any function that inspects a value `stuck`
can reach. Each reads `v-ne (n-var 0) nil` as the variable at level 0.

| consumer | where | reads `stuck` as |
|---|---|---|
| `head-eq`, `conv-neut` | `:806-818` | level 0, so any two stuck values are equal, and a stuck value equals the outermost binder |
| `conv`, `conv-struct`, `conv-spine` | `:767-803`, `:850-856` | through `conv-neut` |
| `subtype`, `subtype-into` | `:906-932` | through `conv` |
| `quote-neut` | `:883-888` | `t-var (lvl-1)`, a well-scoped reference to the outermost binder, so a quote and re-evaluation (`ensure-escapes` `:1449-1455`) fixes the alias into the term |
| `fold-atoms` | `:1547-1557`, `:1555` | a symbolic fact on level 0 |
| `operand-ok?` | `:1594-1598`, `:1597` | a bare variable, so a `case` passes the operand-form check |
| `vapp` | `:757-762` | a neutral head, so `stuck` applied is level 0 applied |
| `eval-case` | `:702-708` | a non-constructor, so a case on `stuck` is `stuck` |
| `vrow-of`, `row-vle`, `row-veq` | `:825-848` | a row variable at level 0 |
| `is-linear`, `erased-kind-name`, `base-cns` | `:335-340`, `:375-376`, `:1666-1670` | no match, so not linear, not erased, no refinement base; unchanged by any shape below |

**Neut today.** Three arms, `n-var`, `n-global`, `n-prim` (`:40-43`). Exhaustive matches on
`Neut`: `head-eq` `:806-811`, `quote-neut` `:883-888`, `E276`'s `neut-top` once it lands (its SPEC, §3 step 1, written with no `_` arm, the walk `val-top` that sets the quote's `top`), and outside `lib/` one gate fixture,
`ia-heq?` in `tools/test/samples/e170_infer_arms.prog:182-187`. `fold-atoms` and `operand-ok?`
match with a default. `v-ne` is matched nowhere outside the kernel in `lib/` or `prog/`; `tools/test/effect-row.sh:148`'s mutant MH matches `conv-neut`'s `v-row` line (`:817`), which this row leaves as it is.

**Probes.** Header for k1 to k4: `(import "prelude/prelude")`.

| # | route | source, abridged | verdict | means |
|---|---|---|---|---|
| k1 | the codomain at a variable is `stuck`, read as the first binder `A` | `g : (-> (0 A (type 0)) (w a A) (w b Bool) (case b (true I64) (false Str)))`, body `(lam (A a b) a)`; `main` uses `(+ (g Str "hello" true) x)` | **OK** | a `Str` is typed `I64` by a pure program: `a : A` passes because the codomain is level 0 |
| k1b | control: `b` first, so level 0 is `b` | same with the binders reordered | `type mismatch` | the alias is to level 0 alone |
| k1c | control: codomain `I64` | `a : A` against `I64` | `type mismatch` | |
| k2 | two different cases on one variable are one type | `g : (-> (w b Bool) (case b (true I64) (false Str)))`, `h : (-> (w b Bool) (case b (true Str) (false I64)) I64)`, `(h x (g x))` | **OK** | at `x = true` `g` returns `I64` where `h` wants `Str` |
| k2b | control: concrete `true` | `(h true (g true))` | `type mismatch` | the case reduces |
| k3 | a case on the first parameter and on the second are one type | `f : (-> (w b Bool) (w c Bool) (case c …))` checked as `(-> (w b Bool) (w c Bool) (case b …))` | **OK** | `conv` sees the same `stuck` at both levels |
| k3b | control | `(+ (f true false) x)` | `type mismatch` | |
| a4 | `CK41` audit's a4 verbatim: a stuck case typing as any `A`, pure, no effect | `pick : (=> (w b Bool) (case b (true I64) (false Str)))`; `g : (=> (0 A (type 0)) (w b Bool) A)`, body `(pick b)` | **OK** | `(pick b)` is level 0, which is `A`; its control `(pick true)` refuses (`type mismatch`, the audit's a4c) |
| k8 | one scrutinee, arms naming different earlier binders | `f : (-> (0 A (type 0)) (0 B (type 0)) (w c Bool) (case c (true A) (false I64)))` checked as the same with `(true B)` | **OK** | a neutral that kept only the scrutinee would still equate these: the arms must be carried and compared |
| k8b | control: the case reduced at `true`, `A` against `B` | `(f A B true)` at codomain `B` | `type mismatch` | |
| k4 | a case as a refinement operand passes the form check and reads as `n` | `f : (-> (w n I64) (w b Bool) (w i (refine I64 (< (case b (true 1000000) (false 1000000))))) I64)`, body `(need n i)` | **OK** | `operand-ok?` and `fold-atoms` read `stuck` as level 0 |
| k4b | control: the literal `1000000` | | `cannot prove refinement` | |
| k4c | k4 at `E259` | `rd : (-> (0 n I64) (w h (Harr n)) (w b Bool) (w i (refine I64 (>= 0) (< (case b (true 4000) (false 4000))))) I64)`, body `(harr-get n h i)` | **OK** | an index below 4000 accepted at a `(Harr n)` of any `n`: an out-of-bounds read from a program every check passes |
| k4d | control: `(< 4000)` | | `cannot prove refinement` | |
| k5 | a dangling level, `nth` past the end | `CK40`'s A11 verbatim: `(let (z (case (bx 7) ((bx k) (let (n 1000) (lt-of n 5))))) (need-lt u z))` | **OK** | the fact `< 1000`'s level is quoted to `t-var -1`, `nth` returns `stuck`, and the fact names `u` |
| k6 | a case passed at a dependent seat | `(need (case b (true 5) (false 7)) i)` with `i : (refine I64 (< n))`, `need : (-> (w a I64) (w i (refine I64 (< a))) I64)` | **OK** | the next domain's `(< a)` reads `(< n)` |
| k6b | control: `(need 5 i)` | | `cannot prove refinement` | |
| k6c | k6 with a case on a global, `(def flag Bool true)` | `(need (case flag (true 5) (false 7)) i)` | **OK** | a global never unfolds (`:720`), so even a closed scrutinee sticks |
| k7, k7b | a linear `Cap` behind a stuck case, and behind a type parameter, duplicated through `Pair` | | `linear field fst`, both | not a route: the caller's instantiation reduces the case and the field rule refuses |

The `CK40` DESIGN audit measured the same producer twice more: E01 (`4 < 0` through a case
operand) and E03 (`(Tag (case b …))` at a data index), both OK at `HEAD`
(`docs/arcs/parts/checker-core-CK40.md`, the audit's probe table, H4).

**The census.** An s-expression scan of 348 `.chiral`, `.prog`, `.port`, `.manifest` and
`.profile` files under `lib/` and `prog/` at `HEAD`, 6,011 typed top-level forms, finds **0
`case` forms in a type**: in a `def`, `declare` or `extern` type, a data field, a `the`
annotation or a refinement operand. The same scan over 348 files under `tools/test/`, 1,579
typed forms, finds **0**. `CK41`'s census found every argument at the 12 dependent seats in
`lib/` and `prog/` to be a variable or a literal (`docs/arcs/parts/checker-core-CK41.md` §2),
so no `case` reaches a type through an argument either. No shipping or gate root reaches
`eval-case`'s `:708` in a position a judgment reads.

**Sibling scope, measured.** `CK40`'s widened clause refuses, in the shared escape check, any
level the outer context lacks, whether the quote shows it below 0 (A11) or captures it under
the type's own Pi or lambda binder (D12, a let inside a case arm whose level the quote hands
to the Pi binder at `:865-868`, so `y -> {< 1000}` reads `y -> {< y}`)
(`docs/arcs/parts/checker-core-CK40.md` §3 item 2, §4 Shape A). The captured form never
reaches `nth`: its index is in range and names the wrong binder. `CK43` owns what `fold-atoms`
does with a pure operand that is neither a literal nor a bare variable
(`docs/arcs/checker-core-arc.md:661`, PRB-149).

## 3. The delta

1. **No neutral for a stuck case.** `Neut` has no arm that remembers what a case branched
   on, so every stuck case is one value. The kernel's own comment names the missing arm as
   residue (`:699-700`). Routes k1, k2, k3, a4, k4, k4c, k8, E01, E03 all pass through `:708`. A neutral that kept
   the scrutinee alone would close k3 and leave k8 open, so the arms and their environment are
   part of the neutral.
2. **No value that fails closed.** The four unreachable arms (`:580`, `:642`, `:707`,
   `:762`) return a value that means "level 0". Of them `:580` is reachable (k5) until
   `CK40` lands, and after it by no known producer. A dead arm that aliases a real binder
   turns any future producer into a silent re-aim; a dead arm that no judgment accepts turns
   it into a refusal.
3. **The refinement operand path must not weaken a want on an unresolved value.**
   `fold-atoms` drops an operand it cannot represent (`:1555-1556`). For a got that is sound;
   for a want it widens the bound. An unresolved operand is the evaluator's own failure, so it
   must poison the whole refinement. A resolved but unrepresentable operand (a stuck case, an
   application) is `CK43`'s question, and this row leaves it there.
4. **One gate fixture names every `Neut` arm.** `ia-heq?`
   (`tools/test/samples/e170_infer_arms.prog:182-187`) is exhaustive over three arms and
   refuses as `jg-nonexhaustive` once `Neut` has five. If `E276` lands first, its `neut-top` is a second exhaustive match, in `lib/`, and fails to load the same way until it walks both new arms (§6 size).
5. **Nothing to migrate.** §2's census: 0 type-level `case` in `lib/`, `prog/` or
   `tools/test/`.

**Verdict:** a real delta: one `Neut` arm for the stuck case with its `conv` and `quote`
arms, one fail-closed `Neut` arm replacing `stuck` at five sites, poison propagation through
a refinement, one fixture's match, `neut-top`'s two arms where `E276` landed first, and a gate.

## 4. The shapes

Every shape must refuse k1 to k5, a4 and k8, and admit a case compared with itself (A1 in §6: an
`extern g` whose type cases on `b`, re-exported by a `def` of the same type).

### Shape A: a proper stuck-case neutral, and an unresolved neutral that equals nothing

- **Form:** `Neut` gains `(n-case (scrut Value) (env (List Value)) (arms (List KArm)) (dflt (Maybe Term)))`
  and `(n-unresolved)`. `stuck` is deleted; `unresolved` is `(v-ne (n-unresolved) nil)`.
  - `eval-case` `:708`: a `v-ne` scrutinee whose head is not `n-unresolved` yields `(v-ne (n-case sv env arms dflt) nil)`;
    an unresolved scrutinee, any other non-constructor, and `:707`'s missing arm, yield `unresolved`. `nth` `:580`,
    `ctx-ty` `:642` and `vapp` `:762` yield `unresolved`.
  - `head-eq` takes the level. Two `n-case` heads are equal when their scrutinees convert,
    their arms agree position by position in constructor name and arity, each pair of
    bodies converts at `lvl + nv` evaluated in its own environment over `nv` fresh levels
    (in `push-args` order, last field at index 0), and their defaults agree. `n-unresolved`
    is equal to nothing, itself included.
  - `quote-neut`: `n-case` quotes to `t-case` of the quoted scrutinee, each arm's body
    quoted at `lvl + nv` over the same fresh levels, and the default quoted at `lvl`.
    `n-unresolved` quotes to `t-var -1`, an index outside every scope, which re-evaluates to
    `unresolved` through `nth`, so it crosses a scope as `unresolved` and stays equal to nothing (`E276`'s clause quotes at `top` and lets an index below 0 through to re-evaluate; its `neut-top` reads `n-unresolved` as holding no level). A quote
    to a named head such as a `t-global` would re-evaluate to a head `head-eq` equates with
    itself, so it is excluded.
  - `eval-term`'s `t-refine` arm returns `unresolved` when any operand evaluates to a neutral
    whose head is `n-unresolved`, whatever its spine, so neither polarity can drop it.
  - `vapp`, `vrow-of`, `fold-atoms`' default and `operand-ok?`'s default need no edit:
    an `n-case` applied extends its spine, sits in a row as a variable compared by `conv`,
    is dropped as a non-operand (`CK43`'s), and fails the operand-form check.
- **Costs:** about 45 lines in `lib/typing/kernel.chiral`, all in NbE; two lines in
  `e170_infer_arms.prog`. Each evaluation of a case on a neutral allocates one node holding a
  pointer to the environment it already had; arms are evaluated only when compared or quoted, and that evaluation ends where evaluation does: PRB-16's accepted mutual negative cycle puts a closed divergent term within reach of an arm that today is never evaluated (§7 v3c, §5 question 8). Where `E276` landed first, `neut-top` gains two arms: `n-case` the maximum over its scrutinee and its environment, `n-unresolved` 0, about 3 lines.
  `head-eq`'s signature gains the level, and its one caller, `conv-neut` `:816`, has it.
  0 call sites in `lib/`, `prog/`, `tools/test/` change verdict (§2 census, re-taken in §7).
- **Forbids:** k1, k2, k3, a4, k8 (by `conv` on `n-case`; k8 by the arm comparison alone), k4, k4c, E01 (by `operand-ok?`, refusing
  as `jg-refine-opnd-form`), E03 (by `conv` of `n-case` against a variable), k5 (the escaped
  fact no longer names level 0, so `subtype` against `(< u)` fails; the poison makes `z`'s type `unresolved`, so the refusal holds in either polarity). Newly admitted: a case at a dependent seat whose callee refines on it, with an argument refined by an unrelated bound (§7 v2c), refused today only because the alias named a `Bool`; it joins PRB-149's class, which admits the same with an application operand today (v2d). Admits a case compared
  with itself and every case on a constructor, as today. Two cases with their arms written in
  different orders do not convert; that is incompleteness in the refusing direction.

### Shape B: one opaque `n-stuck` that `conv` never equates

- **Form:** a single new `Neut` arm with no payload replaces `stuck` at all five sites,
  `head-eq` false on it, quoted to `t-var -1`.
- **Costs:** about 10 lines. No arm comparison, no quote of arms.
- **Forbids:** k1 to k5, and also A1: a stuck case is unequal to itself, so a `def` cannot
  re-export an `extern` whose type cases on a parameter, a `(the T e)` with `e : T` refuses
  when `T` holds a case on a variable, and every case-arm type that mentions one refuses at
  `ensure-escapes` once `CK40`'s below-0 clause lands. A case in a type becomes formable and
  unusable. A `conv`-based dependence test would read every stuck case as dependent, which is safe.

### Shape C: refuse where `stuck` would be produced

- **Form:** a syntactic rule at type formation (`infer-pi`, `check-refine`, `infer-ann`,
  `check-tparams`) refuses any `t-case` in a type; the evaluator keeps a fail-closed value
  for what is left (arguments at dependent seats, k6).
- **Costs:** a new walker over 17 `Term` arms (`lib/surface/syntax.chiral:22-39`), a new
  `Judg` arm, and Shape A's `n-unresolved` anyway for k5 and k6.
- **Forbids:** every type that computes by case, by rule. That decides the language has no
  large elimination, which the tree has not said; its kernel plans the opposite (`:699-700`).

### Shape D: a fallible evaluator for the dangling half

- **Form:** `eval-term` returns a result, and `nth` past the end refuses with `jg-var-range`
  at the read.
- **Costs:** `eval-term`, `clos-apply`, `vapp`, `conv`, `quote-val`, `subtype` and their
  callers: 57 lines of `lib/typing/kernel.chiral` at `HEAD` name `eval-term`, `clos-apply`,
  `vapp` or `quote-val`, each threading an error. Lean 4's kernel takes this route with an
  exception, which this pure kernel lacks (`:5-6`, "Pure (->)").
- **Forbids:** what A's `n-unresolved` forbids, with a better message, for a producer no
  checked program reaches once `CK40` lands.

**The tree settles half.** The case half is settled by `:699-700`: the kernel names a
"neutral-scrutinee stuck-case neutral" as the residue of its own slice 4, which is Shape A's
`n-case`. The dangling half chooses between A's fail-closed neutral, B's, and D.

## 5. The call

- **Chosen:** Shape A. The stuck-case neutral is the shape the kernel already names, it is how
  NbE kernels represent an elimination on a neutral, and it is the only shape that refuses
  k1 to k5 while admitting a case compared with itself. For the dangling half,
  `n-unresolved` over D: after `CK40` the arm has no known producer, so its job is to fail
  closed, and D's cost buys a message for a route no program reaches.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | a stuck case: proper neutral, opaque neutral, or refused at formation | RESOLVED: proper neutral (A) | the kernel's own residue note (`lib/typing/kernel.chiral:699-700`); §4: B refuses A1, C decides large elimination away |
| 2 | the dangling read: fail-closed neutral or fallible evaluator | RESOLVED: fail-closed neutral | the kernel is pure (`:5-6`); `CK40`'s clause closes the producer (`docs/arcs/parts/checker-core-CK40.md` §3 item 2); D's 57 call lines buy a message for no live route |
| 3 | does this row add a level-range check | RESOLVED: no. `CK40`'s shared check is the scope judgment over a value crossing a binder, in both forms, below 0 and captured; this row's `n-unresolved` is the evaluator's floor for an index outside its environment | coordinator's direction, 2026-11-07, and `CK40` §5 question 3. The captured form (D12) never reaches `nth`, so this row cannot see it; a second check here would be a second statement of `CK40`'s rule |
| 4 | a stuck case as a refinement operand, in want polarity (k6, k6c) | RESOLVED: not this row; its owner is the rostered `checker-core/CK43` | after this row k6 and k6c move from re-aimed to dropped, both admitted, and v2c moves from refused to admitted (§7); a pure operand that is no literal or variable is PRB-149's class, open today for an application (v2d), and `CK43` is its owner (`docs/arcs/checker-core-arc.md:661`) |
| 5 | arms compared by position or by constructor name | RESOLVED: by position, with name and arity checked | `find-arm` selects an arm by name (`:697-698`) and `case-branches` refuses a second arm of one name (`jg-dup-branch`, `:1466`), so a by-name compare is well defined and by-position is a sound under-approximation of it: the incompleteness refuses, never admits; the SPEC may match by name if a root needs it |
| 6 | globals that never unfold (k6c) | not this row: a completeness limit once the alias is gone | `:720`, "slice 3: unfold via Sig"; with `n-case` a case on `flag` sticks honestly and refuses where today it aliases |
| 7 | the gate's home | DEFERRED to the SPEC | as `CK40` §5 question 7 and `CK41` §5 question 7 |
| 8 | does the arm comparison terminate | RESOLVED: as far as evaluation does; the divergent case is not this row, its owner is the rostered `checker-core/CK14` | an `n-case` holds a finite environment and the arms of the `t-case` it came from, so `head-eq` and `quote-neut` nest no deeper than the source's `t-case` nesting, each step one `eval-term` of a strict subterm at fresh levels, as `quote-val` already opens closures (`:865-868`). Evaluation ends where the typed fragment normalizes, and PRB-16's accepted mutual negative cycle (`records/lenses/problems.md`, PRB-16; `docs/arcs/checker-core-arc.md:214`) breaks that: a closed divergent term in a type exhausts the checker today (§7 v3b), and under this row one under a case on a parameter does too (v3c, `OK` today) |

No question here is the author's.

**Composition.** *With `CK40`.* `E276`'s SPEC picks the quote: `ensure-escapes` quotes at
`top`, one more than the highest level the value holds by `val-top`, so the type's own binders
take levels nothing in the value names, and `ub-at` (`:1396`) and `sc-at` (`:1431`) walk the
`t-case` that `quote-neut`'s new arm yields with arm binders raising the depth. `quote-neut`
gives an arm's fields fresh levels from the quote's `lvl`, so they are the type's own binders
too: `neut-top` must read `n-case`'s scrutinee and environment, or a level held only there
could be captured by an arm's field, `D12`'s form through a case arm. An `n-unresolved` holds
no level, quotes to `t-var -1`, passes `ub-at` and re-evaluates to `unresolved`, equal to
nothing. Either order of landing is safe for k5: alone, this row refuses it (§4); alone, `CK40` refuses
it at the inner `let`. Alone, this row leaves one form admitted until `CK40` lands: a `let` inside a case arm whose type is a case on a neutral with a field arm re-aims the `let`'s level at that field instead of at level 0; `CK40`'s inner-`let` check refuses it first. *With `CK41`.* Its audited test is syntactic (D2, over `ub-at`), so it does not read
`conv` and no longer waits here. Where a codomain's body is a quote (after `ensure-escapes`), `ub-at` walks the quoted `t-case`'s scrutinee and arms (`:1396`, `ub-arms` `:1408-1410`), and a `t-var -1` reads as no use. Under this row a `conv`-based reading would agree with it:
`n-case (n-var k)` and `n-case (n-var k+1)` differ, and so do two `n-case` whose arms name
different binders (k8). *With `CK43`.* §5 question 4. Both
rows edit `fold-atoms`' neighbourhood: this row only the `t-refine` arm of `eval-term`
(`:728`), `CK43` the operand handling at `:1552-1557`.

**The mutants that must redden.** **MC1**, `eval-case`'s neutral arm returns the old
`stuck`: R1 to R5, R7 and R8 admitted. **MC2**, `head-eq` compares `n-case` scrutinees and ignores the
arms: R2 and R8 admitted. **MC3**, `head-eq` compares arms and ignores the scrutinee: R3 admitted.
**MD1**, `nth`'s empty arm returns `(fresh 0)`: U1 red, and R6 admitted while `CK40`'s check
is absent. **MD2**, `head-eq` answers true on two `n-unresolved`: U2 red. **MD3**, `t-refine`
drops an unresolved operand instead of poisoning: U4 red.

### Prior art

**Pinned:** none. **Queries run over `records/findings.md`, no match on the subject:**
`NbE` as a word 0; `neutral` 7, all CWE's "neutralization"; `stuck` 4, none on evaluation;
`Coquand` 1, strict positivity (FD row at `:5083`); `Kovács` 5, two-level staging; `Agda`
20, `Fin`, `Vec` and erasure; `Lean 4` 15, reuse; `loose bound`, `whnf`, `de Bruijn level`,
`elaboration-zoo` 0.

**Owed to research, one `FD` row:** how published NbE kernels represent an elimination on a
neutral and convert it: Abel's habilitation (*Normalization by Evaluation: Dependent Types
and Impredicativity*, 2013) and Abel, Coquand and Dybjer's NbE for Martin-Löf type theory,
for neutral eliminators in the value domain; Coquand's 1996 type-checking algorithm, for
neutrals at de Bruijn levels; Kovács's elaboration-zoo, whose `VNe`/spine form this kernel
mirrors and which has no `case`, so a stated absence; the Rocq kernel's conversion of
`Zcase` stack frames (same inductive, convertible return clause and branches); Lean 4's
kernel, `whnf` leaving a `casesOn` or recursor application on a free-variable major premise
and `is_def_eq` comparing it by arguments, and its refusal of a loose bound variable as a
kernel exception; Agda's blocked and stuck eliminations in its internal syntax.

## 6. The mint packet

- **Elements:** one. The `n-case` arm, its `conv` and `quote` arms, and `n-unresolved`
  constrain each other: `head-eq` and `quote-neut` gain both arms at once, the fixture's
  match gains both, and `stuck` cannot be deleted until both exist.
- **Not `direct`.** The dangling half chooses between three shapes and the gate's home is
  open (question 7), so the element goes to `design-to-spec` after the mint.
- **Band:** `UNASSIGNED`. The checker-core arc reserves no block
  (`docs/arcs/checker-core-arc.md`, *reserved element block*).
- **Catalog row:**
  `| E<NN> | **A stuck case is its own neutral, and an unresolved variable equals nothing**: Neut gains n-case (scrutinee, environment, arms, default) and n-unresolved; eval-case on a neutral scrutinee yields n-case, and nth past the end, ctx-ty past the end, a missing arm and an ill-typed apply yield n-unresolved, replacing stuck = n-var 0; head-eq converts two n-case by scrutinee, arms at fresh levels and default, and equates n-unresolved with nothing; quote-neut quotes n-case to t-case and n-unresolved to t-var -1; a refinement with an unresolved operand is unresolved | law | neutral eliminations in normalization by evaluation; research owed on Abel's and Abel, Coquand and Dybjer's NbE, Coquand 1996, the elaboration-zoo, Rocq's Zcase conversion, Lean 4's stuck casesOn and loose-bvar refusal, Agda's blocked eliminations | internal | eval-case returned stuck for every case on a non-constructor and nth returned it past the end, and stuck is the variable at level 0, so a type that branched on a parameter, a case operand and a dangling level all named the outermost binder: a Str typed I64 (k1), an index bounded by 4000 accepted at harr-get of any n (k4c), a fact re-aimed at an unrelated parameter (k5; PRB-148) | SH |`
- **Ledger row:**
  `| E<NN> | kernel | design | A stuck case is its own neutral, and an unresolved variable equals nothing: n-case and n-unresolved replace stuck at lib/typing/kernel.chiral:580, :642, :707, :708, :762; head-eq and quote-neut gain both arms; t-refine poisons on an unresolved operand. Check: refusals R1 k1 (a Str typed I64 through a case codomain), R2 k2 (two different cases on one variable), R3 k3 (cases on two parameters), R4 k4c (a case operand at harr-get, jg-refine-opnd-form), R5 E03 (a case at a Tag index), R6 k5 (CK40's A11, refused by poison where CK40's check is absent, by CK40 where present), R7 a4 (CK41 audit's (pick b) typed as any A), R8 k8 (one scrutinee, arms naming A and B); admits A1 an extern whose type cases on b re-exported by a def of the same type, A2 (h true (g true)) at the matching arm, A3 a case on a constructor in a type reduces as today, A4 the census of prog/ roots that check, before equal to after; kernel unit rows over typing/kernel in the e170_conv_eta form: U1 eval-term of an out-of-range t-var does not convert with (fresh 0), U2 unresolved does not convert with itself, U3 quote of an n-case re-evaluates to an n-case that converts with it, U4 subtype of I64 under a refinement with an unresolved operand is false, U5 two n-case differing only in one arm do not convert; mutants, each red: MC1 the neutral arm returns n-var 0 (R1 to R5, R7, R8), MC2 arms ignored (R2, R8), MC3 scrutinee ignored (R3), MD1 nth returns fresh 0 (U1), MD2 unresolved equal to itself (U2), MD3 the operand dropped (U4); tools/test/samples/e170_infer_arms.prog ia-heq? gains two arms, and E276's neut-top where it landed first, n-case read over its scrutinee and environment; limit L1 a case at a dependent seat with an argument under an unrelated bound (v2c) stays admitted, PRB-149's, flipped by CK43; gate home settled in the SPEC; BUILD RULE C1 == C2 | checker-core/CK42 | SH |`
- **Size:** 2 files touched beside the gate. `lib/typing/kernel.chiral`: `Neut` 2 lines
  (`:40-43`), `stuck` to `unresolved` 1 (`:575`), the five producer arms 5, `head-eq` with
  the level and an `n-case` arm plus a `conv-arms` helper about 15 (`:805-811`), `conv-neut`'s
  call 1 (`:816`), `quote-neut`'s two arms plus a `quote-arms` helper about 10 (`:883-888`),
  `t-refine`'s poison about 6 (`:728`), declares about 4: about 45 lines; and where `E276` landed first, `neut-top`'s two arms, about 3 (its SPEC, §3 step 1).
  `tools/test/samples/e170_infer_arms.prog:182-187`: 2 lines. The gate: 8 refusal rows, 4
  admits, 5 kernel unit rows, 6 mutants, about 120 to 160 lines wherever question 7 lands.
  Basis: §4's form; `CK41` §6's gate size for 12 rows and four mutants. The kernel is inside
  the closure, so the BUILD RULE runs.
- **Roster cell,** for the arc's owner: the scaffolder moved `docs/arcs/checker-core-arc.md:660`
  from `open` to `designed`. Its text cites `eval-case` at `:707-708`, as `HEAD` reads, and
  names `nth` as the only reader; per §2 it should name the five producers, the
  case routes k1 to k4c, a4 and k8 beside k5, and leave the captured form (D12) to `CK40`.
- **Related:** [[arcs/checker-core-arc]], `checker-core/CK40` (PRB-146), `checker-core/CK41`
  (PRB-147), `checker-core/CK43` (PRB-149), `E259`, `records/lenses/problems.md` PRB-148.

### Needed and unrostered

| what | why | where it would go |
|---|---|---|
| **PRB-148's measurement** | its owner line cites `eval-case` at `:707-708`, as `HEAD` reads; its `measured:` line names the dangling level alone, and k1 (a `Str` typed `I64`), k2, k3 and k4c (an `E259` index) are the case source's measurements | an amendment to PRB-148, owner unchanged |
| **PRB-149 reaches a case operand** | k6 and k6c pass a case at a dependent seat; after this row the fact is dropped in want polarity and stays admitted, which is `CK43`'s class | an amendment to PRB-149's `measured:` line, owner `CK43` |
| pinned prior art | §5's NbE, Rocq, Lean 4 and Agda statements are unpinned | one `research` run, an `FD` row |
| **PRB-149 gains a refusal this row removes** | v2c (§7): a case at a dependent seat, its argument refined by an unrelated bound, refuses today only because the alias names a `Bool`; after this row it is admitted, as v2d's application operand is today | an amendment to PRB-149's `measured:` line, owner `CK43`; the queue orders `CK43` against this row |
| **PRB-16 reaches the arm comparison** | v3c (§7): a closed divergent term under a case on a parameter, built from the accepted mutual negative cycle, checks today because the arm is never evaluated; under this row `head-eq` evaluates it and the checker does not end. v3b, the same term outside a case, already exhausts the checker | an amendment to PRB-16's `measured:` line, owner `checker-core/CK14` |

## 7. Design audit, 2026-11-07

`pipeline-audit` at DESIGN level, at `HEAD` `39a64d38`. `lib/typing/kernel.chiral` is
unchanged since `724951dc`, and `bin/chirality-bin` from `git show HEAD:` is sha256
`17a6769d…`, 1,757,560 B, the binary §2 probed. Every probe is one `bin/chirality check`,
accept or refuse, over a `git archive` of `bin`, `lib` and `prog` in
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/ck42a/`
(sources in its `p/`, the census in `scripts/census.py`), under a 600 MB, 120 s watchdog.
Nothing was compiled to run.

**Verdict: PASS**, with the FIXes below and no blocking FLAG. The flip is not run here: this
pass writes the design alone, and `--mint` writes the catalog, the ledger and the arc.

**§2's probes, re-run.** k1, k2, k3, a4, k4, k4c, k5, k6, k6c and k8 `OK`; k1b, k1c, k2b, k3b,
k8b `type mismatch`; k4b, k4d, k6b `cannot prove refinement`; k7, k7b `linear field fst`. Each
verdict is the one §2 records.

| # | source, abridged | verdict at `HEAD` | means |
|---|---|---|---|
| v1 | `k : (-> (0 f (-> (type 0) (type 0))) (w x (f I64)) (f I64))`, then `(k List a)` with `a : A` | `List wrong number of type parameters` | a bare type constructor never reaches a function-kinded seat, so `(f I64)` never applies a `v-tcon` (`vapp` `:762`) |
| v1b, v1c | `(k List xs)` with `xs : (List I64)`; `(k (lam (t) (List t)) xs)` | refused as v1; `OK` | the lambda route reduces |
| v2 | `need : (-> (w a I64) (w i (refine I64 (< a))) I64)`, `(need (case b (true 5) (false 7)) j)`, `j : I64` | `cannot prove refinement` | an unrefined argument refuses before and after this row |
| v2b | the same with `(+ x 1)` for the case | `cannot prove refinement` | |
| v2c | v2 with `j : (refine I64 (>= 0))` | `cannot prove refinement` | the want reads `(< b)`, `b` the `Bool` at level 0. After this row the operand is dropped and v2c is admitted (§4 Forbids, §5 question 4) |
| v2d | v2b with `j : (refine I64 (>= 0))` | **OK** | PRB-149's class today: `j >= 0` accepted as `j < x + 1` |
| v3 | `(data N1 () (mk1 (f (-> N2 I64))))`, `(data N2 () (mk2 (g N1)))` | **OK** | PRB-16 open at `HEAD` |
| v3b | `w = (the (-> (w d N2) I64) (lam (d) (case d ((mk2 h) (case h ((mk1 f) (f d)))))))`, a domain `(Tag (w (mk2 (mk1 w))))` | killed at 600 MB | a closed divergent term in a type exhausts the checker today |
| v3c | the same term as the `true` arm of `(Tag (case b (true …) (false 0)))`, an `extern` re-exported by a `def` of that type | **OK** | `stuck` never evaluates the arm. Under this row `head-eq` does, and the checker runs as v3b (§5 question 8) |

**The census, re-taken.** An independent s-expression scan (`scripts/census.py`) reads
every `def`, `declare` and `extern` type, every `data` declaration, every `the` type slot and
every inline `->`, `=>` and `refine` form: 348 files under `lib/` and `prog/`, 348 under
`tools/test/`, **0 `case` forms in a type** in either, while each of the 12 probe files that
writes one is found. With `CK41`'s seat census and `CK40`'s let census
(`docs/arcs/parts/checker-core-CK40.md:405-418`), no root reaches `:580`, `:707` or `:708` in
a position a judgment reads, so no root's type holds `n-unresolved` or `n-case`, and no root
compares one with itself.

**Termination.** An `n-case` holds a finite environment and the arms of the `t-case` it came
from. `head-eq` and `quote-neut` evaluate each arm at fresh levels above `lvl`, so a nested
`n-case` is one built from a strict subterm, and the nesting ends at the source's. Values
are finite trees and cannot hold themselves. What remains is `eval-term`, which ends where the
typed fragment normalizes; PRB-16 breaks that (v3b today, v3c under this row), §5 question 8.

**Composition.** `E276`'s SPEC, written since §5's paragraph, quotes at `top` with `val-top`
and `neut-top`, both with no `_` arm. `neut-top` is a third exhaustive match on `Neut` in
`lib/` and must read `n-case`'s scrutinee and environment, since `quote-neut` gives an arm's
fields levels from the quote's `lvl`; `n-unresolved` holds no level and crosses as itself.
`E277`'s D2 reads `ub-at` over a closure body, which walks a quoted `t-case`'s arms at depth
plus their arity and reads `t-var -1` as no use. Neither moves a verdict here.

**FIXes, each keeping `:96-97` and `:164-166` at their lines.**
- Header: status `audited`.
- §1: the roster cell and PRB-148 already cite `:707-708` at `HEAD` (since `d7b4a173`); the
  correction and §6's roster note and unrostered row said `:61-62`.
- §2: `nth`'s row names the one re-evaluation site and `CK40`'s let census; `vapp`'s row names
  the eta caller (`:770`, `app-either` `:611-612`) and v1. The exhaustive matches on `Neut`
  name `E276`'s `neut-top` (coordinator's note, from `E276`'s SPEC); `effect-row.sh`'s MH
  mutant matches a line this row leaves.
- §3 item 4 and the verdict: `neut-top` where `E276` lands first.
- §4 Shape A: an unresolved scrutinee yields `unresolved`, not an `n-case` over it; the
  poison reads the head whatever the spine; `n-unresolved` crosses a scope as itself under
  `E276`'s quote, which refuses nothing below 0; costs name `neut-top` and PRB-16's reach;
  forbids give k5's true reason and name v2c, newly admitted. Shape C: `Term` has 17 arms.
- §5: question 4 restated as resolved to a rostered owner, with v2c and v2d; question 5 cites
  `find-arm` and `jg-dup-branch`; question 8 added, termination; composition rewritten to
  `E276`'s chosen quote, the capture through an arm's field, the one form this row alone
  leaves admitted until `CK40`, and `ub-at` over a quoted `t-case` for `CK41`.
- §6: the ledger row names `neut-top` and limit L1 (v2c); size adds `neut-top`'s 3 lines;
  two unrostered rows, PRB-149 (v2c) and PRB-16 (v3c).

**Prior art.** Unchanged from §5: none pinned, the queries listed there, one `FD` row owed.

⚑ **2026-11-07, `E278`'s SPEC** (`docs/elements/specs/E278-stuck-case-own-neutral-unresolved-SPEC.md`): the constructor is named `n-kcase`, since `n-case` is taken by `lib/typing/erased-nf.chiral:47` in the compiler's closure; k5 refuses at `E276`'s check before reaching `nth`, so MD1 reddens only the witness and R6 leaves this gate; the unevaluated arm comparison is declined and the element waits on `checker-core/CK14`.
