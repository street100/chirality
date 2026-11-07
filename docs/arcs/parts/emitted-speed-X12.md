---
row: emitted-speed/X12
arc: emitted-speed
title: whether the inliner reads `Qty`: the quantity a binder declares **is** the usage count `X11`'s rule recounts by hand, and `uscale` (`lib/typing/qtt.chiral:65-69`) is already the `q · Γ` scaling that makes replacing a binding by its right-hand side grade-preserving at every quantity, so the arithmetic is built and runs on every derivation. What breaks is the check rather than the arithmetic: a real inliner updates some use sites and leaves others, GHC's linear-types document heads that "Problem 3: inlining", and its published repair, a usage annotation on the `let` binder, is "only partially implemented" (`records/findings.md` `FD-51` §4). ⚑ **Blocked on `X11`**, since there is no inliner to hand a quantity to, and unprecedented: `FD-51` §7 reports no published source describing an inliner that reads a declared quantity, so the design owes a recorded refusal as readily as a shape
kind: decision
origin: new
req: 7
status: audited
updated: 2026-11-07
---

# emitted-speed/X12: the inliner reads no quantity past the one the peel already applies

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

**Verdict in one paragraph.** The row's premise does not hold, and the decision
closes as a recorded refusal with one constraint handed to `X11`. The count
`X11` needs is the call-site count of a top-level `def`, and a top-level `def`
carries no quantity: the kernel charges a global reference nothing
(`lib/typing/kernel.chiral:1017-1021`). Quantities sit on `Pi`, `let` and field
binders. Inlining written as beta reduction to a `let` at the callee's declared
quantity duplicates no execution and reorders no effect at any quantity, and the
kernel already accounts that `let` with the `uscale` it applied to the call. The
one step that would read `q1` against `qw`, substituting a `let`'s right-hand
side at its uses, buys nothing at a `q1` binder in this backend, and substituting
at some uses and not others is what breaks the check. Probes on the HEAD binary
reproduce GHC's "Problem 3" in this kernel and show the beta form passing.
Quantity 0 is the one quantity an inline reads, and the peel applies it today.
The effect row gates no inline. It gates duplicating, dropping or precomputing
an execution, which no pass in phase 1 does. The cost threshold is
`enforcement/N30`'s grade, and the budgeted inline that would read it has no
row: `X11` is the called-once slice with no budget consulted (§7).

## 1. The obligation

- **The row:** decide whether an inlining decision or rewrite reads a binder's
  declared `Qty`, and settle the quantity-and-row half of the inline policy the
  session drew under queue row `CI20` (`.planning/DISPATCH-QUEUE.md:628`), with
  the cost threshold as the one input left to `enforcement/N30`. The row is a
  decision. Its outcome is a shape `X11`'s pass takes, or a refusal recorded with
  its reason.
- **Serves:** requirement 7 of [[arcs/emitted-speed-arc]], "A transformation
  this tree has already written, or one every surveyed compiler ships, reaches
  the shipping path, and what it did to the emitted code is read out of the
  emitted code" (`docs/arcs/emitted-speed-arc.md:303-305`).
- **Goal:** [[goals/emitted-speed]] condition 1, the cost figure against an
  outside control, which requirement 7 measures toward and cannot grade
  (`docs/arcs/emitted-speed-arc.md:463-468`).
- **Ruling it sits under.** The author ruled `CI20` option (a) on 2026-10-03:
  inlining moves into phase 1. The policy text in that row is marked as the
  session's design, so this run tests it clause by clause (§5 table 2). The
  author's ruling at `records/author-calls.md:558` binds: every rewrite is
  value-checked per rewrite in the checker's process, outside the compiler, and a
  failed rewrite refuses the compile.

## 2. What the tree holds

Measured 2026-11-07. Code read at HEAD `c2ad5479` with `git show`, since the
working tree's `lib/` holds an uncommitted build. Probes ran on that commit's
`bin/chirality-bin`, sha256 prefix `17a6769dc042e467f5fc6345`, under a
`git archive` copy of `lib/`, `prog/` and `bin/` in the session scratchpad, one
compile at a time.

- **Bank:** [[banks/erasure]]. Shard A, quantity erasure, is built: a `q=0`
  binder has no runtime presence (`docs/banks/erasure.md:78`). Shard G, kept
  against erased domains at the peel, is built: `ty-kept-doms` drops every
  domain at quantity 0 (`docs/banks/erasure.md:84`). The bank holds no shard for
  a quantity read below the peel, and §2 below finds no consumer that would need
  one. [[banks/effect-and-alarm]] holds the row as a concept; the built row
  algebra is `E39` (`lib/typing/effect-row.chiral`). No bank names inlining.
  [[banks/INDEX]] lists none, and this run builds none, since §3 closes the row.

### Where a quantity survives, stage by stage

| stage | what carries a quantity | where | rung |
|---|---|---|---|
| kernel `Term` | `t-pi` carries `q` and a `Seat` whose row is an effect row; `t-let` carries `q` | `lib/surface/syntax.chiral:25`, `:28`, `Seat` at `:14` | IMPLEMENTED |
| kernel, let rule | `close-binder` checks the body's use of the binder against `q` with `qfits`, then adds the value's usage scaled by `q` | `lib/typing/kernel.chiral:683-687` | IMPLEMENTED |
| kernel, application rule | the argument's usage enters scaled by the callee's `Pi` quantity, `(uadd fu (uscale q au))` | `lib/typing/kernel.chiral:1084` | IMPLEMENTED |
| kernel, a global | `infer-global` answers the global's type with `(uzero (ctx-len c))`: a reference to a top-level `def` is charged nothing, so no quantity counts its call sites | `lib/typing/kernel.chiral:1017-1021` | IMPLEMENTED |
| the peel, `Term` to `NCore` | `t-let` keeps its quantity as a code, `(nc-let (qty->i q) ...)`; `t-lam` keeps none, `(nc-lam e)`; at an application whose head is a global or a prim, the callee's `q=0` positions are dropped from the call (`:160-161`) | `lib/lowering/compile-front.chiral:167-168`, `:154`, `:155-166` | IMPLEMENTED |
| the peeled def | `NDef` carries `erased`, the list of `q=0` binder positions, and no other quantity and no row | `lib/lowering/lowspec.chiral:52-57`, built by `ty-erased` at `lib/lowering/compile-front.chiral:206`, `:271` | IMPLEMENTED |
| `LCore` to tal | `lc-let q` survives, and `compile-fn` reads it as `q = 0` or not: zero gives a placeholder constant, anything else evaluates the value into a register | `lib/lowering/upper/lower.chiral:303-306`, `:388-391` | IMPLEMENTED |
| tal `TFn` | no quantity and no row: `(tfn name params ret body nregs)` | `lib/lowering/tal/ssa.chiral:43`, `TalSig` at `:47` | IMPLEMENTED |
| the optimizer seam | `opt-tfns` runs `fold` per def, over that def's own TFns, inside `lower-pool`'s loop | `lib/lowering/compile-back.chiral:251-254`, called at `:275` and `:394` | IMPLEMENTED |

⚑ The arc cites the seam as `lib/lowering/compile-back.chiral:247-250`. At HEAD
`c2ad5479` it reads `:251-254`; the text is unchanged.

### What the passes at the seam need, today

| what exists | where | rung | reads a row or a quantity? |
|---|---|---|---|
| `fold`, constant propagation through registers | `lib/lowering/upper/optimize.chiral:142` | IMPLEMENTED, shipping | neither |
| `dead`'s `droppable?`, which never drops an `i-call`: the arm list ends `(_ false)` | `lib/lowering/upper/optimize.chiral:171-178` | IMPLEMENTED, unwired | neither, and it needs no purity fact because it drops no call |
| `specialize-raw`: binds parameters to constants, renames the body with `rmap-block`, then runs `fold` and `dead`. It evaluates no call | `lib/lowering/upper/optimize.chiral:255-263`, `rmap-instr` at `:204`, `rmap-block` at `:223` | built, unadopted | neither |
| the totality verdict: `tot-gate` answers `tot-proven` without classifying any def when no profile demands `(total)` | `lib/typing/totality-check.chiral:153-156`; PRB-27 measured that no root under `prog/` declares a profile (`docs/arcs/checker-core-arc.md:212`) | IMPLEMENTED | a per-def totality fact exists only under `(total)` |

### Probes, 2026-11-07

Each probe is a program of three or four lines over `(data Box () (box (v I64)))`, under
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/x12/p/`.

| probe | what it is | result |
|---|---|---|
| `q1`, `qw` | `step : (-> (q b Box) I64)` called once from `compile-main`, `q` set to 1 and to `w` | both compile to 53,624 B and `cmp` finds them **byte-identical**, sha256 prefix `8bf8712d34750452df833c4f`. Below the peel, `q1` and `qw` reach no decision |
| `beta` | the call to `step` replaced by hand with its beta form, `(let ((1 b (box a))) (case b ((box v) (+ v 7))))` | checks and compiles. The `let` at the callee's quantity types where the call did |
| `partial` | a `q1` `let` of `(box a)` used in one arm, with its right-hand side substituted into the other arm | refused at load: `let binder usage mismatch`. The use counts join to `qw` across the arms (`qjoin`, `lib/typing/qtt.chiral:32-37`), which does not fit `q1`. This is GHC's "Problem 3" in this kernel |
| `whole` | the same `let` with the binder left at both arms | checks and compiles |
| `lam1`, `lamw` | a `q1` binder captured by a lambda that is itself `let`-bound at 1 and at `w` | `lam1` passes the check and stops at lowering, `lambda stays upper` (`lib/lowering/upper/lower.chiral:298`); `lamw` is refused at load, `let binder usage mismatch` |

The last pair bears on `FD-51` §4's sentence that a grade "says nothing about
work duplication" (`records/findings.md:1203`). In this kernel a lambda's free
uses are scaled where the lambda itself is bound or passed
(`lib/typing/kernel.chiral:686`, `:1084`), so
a `q1` binder cannot sit inside a lambda used more than once, which is the
"not inside a lambda" fact GHC's occurrence analyser computes. `FD-51`'s
sentence is about soundness under a substitution semantics
(`records/findings.md:1203`, quoting `GRADTEX:314-315`), and this tree has no
proof of the usage-aware property for its kernel. §4 relies on neither reading.

### Prior art

`records/findings.md` `FD-51` (`:1153`) is the survey and this run adds no pin.
Seven of eight shipped inliners carry an unconditional rule for a binding used
once (`:1171-1181`), and every one counts it. LLVM's sole-call test on internal
linkage, GCC's called-once stage on unit-local functions and Go's single-call
closure count **call sites of a function**, which matches `X11`'s object and
does not match a binder quantity. GHC's occurrence analyser counts syntactic
occurrences of any binder, `let` binders included, and requires the one
occurrence to sit in one branch and outside a lambda (`:1175`): it is GHC's
form of D3 below, and it is not a quantity either, since a `q1` binder here is
used once on **every** path and so may occur once per arm. Termination
comes from an ancestor check or a structural refusal, never from the budget
(`:1185-1191`). The four substructural systems evade the question four ways:
GHC disables its linearity lint after desugaring, Idris 2 inlines over erased
`CExp` with a hand counter, Rust checks before it optimizes, and Granule has no
optimizer (`:1207-1216`). No published inliner reads a declared quantity
(`:1229`). GHC's "Problem 3" is use-site substitution of a `let` binder
(`:1201`); its repair, a usage annotation on the binder, is partial. FD-49
(`:1030`) prices the boundary at 5.43x surviving and 1.14x inlined by
`gcc -O3`, and `docs/arcs/parts/crypto-primitives-K2.md:119-135` shows each of
the five step mappings called once from the round, which a called-once rule
reaches without any type fact. FD-55 (`:1475`) states the inline's obligation as
local, the residual of `(f a b)` equal to `(let ((x a) (y b)) body)` under the
call-by-value evaluator, which is Shape C's form, and notes that an aborted
attempt leaves the call unchanged (`records/findings.md:1493`).

**Research owed: none for this call.** The refusal rests on this tree's own
rules and probes. Whether `GRADTEX`'s usage-aware soundness carries to this
kernel stays open, and nothing in §5 waits on it.

## 3. The delta

Take the policy as four decisions at a call `(f a1 … an)` with `f` a global,
and subtract §2.

1. **D1, unfold here or not.** Read: the call-site count of `f` and an ancestor
   check, which `X11` owns, or the counted cost against the boundary's, whose
   grade `N30` supplies and whose decision no row holds (§7). No quantity
   declares the count (`kernel.chiral:1017-1021`). No
   row enters: the unfold copies code, and each copy runs when its call would
   have run.
2. **D2, bind the arguments.** Beta to a `let` per kept position at `f`'s
   declared quantity. The kernel accounts that `let` with the `uscale` it
   applied to the call (`kernel.chiral:686` against `:1084`), and the `beta`
   probe passes. Quantity 0 positions are already absent from the call and from
   `params`, with `NDef.erased` naming them (`lowspec.chiral:52-57`). This is the
   one quantity the inline reads, **and it is built**. `q1` against `qw` decides
   nothing here (the `q1`/`qw` probe).
3. **D3, substitute a `let`'s right-hand side at its uses.** Nothing in the tree
   does it. At a `q1` binder it buys nothing: every path uses the binder once,
   a `let`'s value becomes one register and a use is that register
   (`lower.chiral:303-306`), so whatever a substitution would expose, a
   register-level pass sees through the same def-use edge. `fold` reaches
   through registers for `I64` constants and nullary constructors only
   (`optimize.chiral:98`, `:100`, `:126-138`), and a case on a fielded
   constructor is folded nowhere today; that is a register-level rule, and a
   substitution would not supply it either. A substitution that sinks a value
   into the arms that use it skips the value on the other paths, which is D4,
   and with an effectful value it moves an effect. Substituting at some uses
   and not others breaks the check (the `partial` probe); substituting at every
   use passes (§7, the `full` probe). So nothing needs building; §5 refuses the
   step.
4. **D4, duplicate, drop, merge or precompute an execution.** This is no inline.
   No pass in phase 1 does it: `droppable?` keeps every call
   (`optimize.chiral:178`) and `specialize-raw` evaluates none (`:255-263`).
   Doing it needs the callee's row to be empty and a per-def totality verdict.
   Neither fact crosses the peel (`NDef` has no row field), and the totality
   verdict exists only under `(total)` (`totality-check.chiral:153-156`).
   Precomputation already has its row, `enforcement/N32`, which makes early
   evaluation read the totality verdict (`docs/arcs/enforcement-arc.md:586`);
   its cell does not name the row half. Duplicating, dropping or reordering an
   execution has no consumer, so nothing is owed now.

What remains after subtraction is `X11`'s pass and `N30`'s grade, both
already rostered, plus one constraint on `X11`: D2 in beta-to-`let` form, with
D3 refused. The budgeted inline of a callee with more than one call site, which
would compare `N30`'s grade against the boundary's, is outside this row and held
by no row (§7).

**Verdict:** `closed`, as a recorded refusal. The inliner reads `Qty` only at
`q=0`, which shards A and G of [[banks/erasure]] already apply at the peel. No
element is owed.

## 4. The shapes

§3 closes the row, so the shapes below record what was weighed and why each one
falls. The refusal is the decision this row was opened to make.

### Shape A: the declared quantity as the usage count
- **Form:** the row's hypothesis. The inliner fires without a budget when the
  binder is `q1`, and `Pi` quantities travel through `NDef`, `LCore` and
  `TFn`.
- **Costs:** it reads a count that does not exist for its object, since a global
  carries no quantity. For a `let` or a parameter, the only work it licenses is
  D3, which the `partial` probe shows the check refusing unless every use is
  rewritten. Widening three transport types buys a decision that changes no
  emitted byte (the `q1`/`qw` probe).
- **Forbids:** nothing wanted.

### Shape B: a declared quantity on a top-level `def`
- **Form:** a `def` declared at `1`, with the kernel checking program-wide that
  it is referenced once. The inliner reads the declaration.
- **Costs:** a language change and a whole-program check across modules. The
  inline it buys is the one `X11` gets by counting, since `lower-pool` holds the
  whole pool (`compile-back.chiral:260-275`). It adds a refusal of a second
  caller, which no one has asked for.
- **Forbids:** a second call site to such a `def`. That is an invariant with no
  stated need.

### Shape C: beta to `let`, with no substitution and no row read
- **Form:** the inliner binds each kept argument with a `let` at the callee's
  quantity and never substitutes a `let`'s right-hand side. Quantity 0 comes from
  `NDef.erased`, built. It reads no row. D4's rule is recorded for any later
  pass that duplicates, drops or precomputes an execution.
- **Costs:** nothing in this row. `X11` takes D2 as a constraint. Below SSA the
  form costs nothing extra: renaming a callee's parameter registers to the
  argument registers, which `rmap-block` already does for `specialize-raw`, is
  the beta form, since every argument is evaluated before the call.
- **Forbids:** copy propagation of a `let`'s value into its uses, which this
  backend gains nothing from, and any inline decision that reads `q1` against
  `qw`.

### Shape D: carry every fact past the peel now
- **Form:** `NDef` gains parameter quantities, a purity bit from the row of each
  `Seat`, and a totality verdict, so any pass at the seam can read them.
- **Costs:** three transport types widened with no consumer in phase 1. The
  totality bit would read `tot-proven` with nothing classified wherever
  `(total)` is absent, which is a gate that cannot fail.
- **Forbids:** nothing, and it builds ahead of demand.

## 5. The call

- **Chosen:** Shape C, closed by §3. The inliner reads quantity 0 at the peel,
  where it is already read, and no other quantity. It reads no row. D2 is a
  constraint on `X11`. D4's rule waits for its first consumer. It is the one
  shape that keeps the kernel's check passable across an inline (`beta`,
  `whole`), keeps CBV order with no row read, and builds nothing ahead of a
  consumer.

**Table 1: the questions**

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Does the inliner read `Qty`? | RESOLVED: at `q=0` only, where the peel applies it | `kernel.chiral:1017-1021` (a global has no quantity); the `q1`/`qw` probe; `lowspec.chiral:52-57` |
| 2 | Does the inliner substitute a `let`'s right-hand side at its uses? | RESOLVED: never, at any quantity | the `partial` probe against `whole`; `lower.chiral:303-306`; `records/findings.md:1201` |
| 3 | Does the inliner read the effect row? | RESOLVED: no; beta to `let` moves and repeats no execution | D1 and D2 in §3; CBV order preserved by the `let` (`lower.chiral:303-306`) |
| 4 | Who owns the pass? | DEFERRED(`emitted-speed/X11`) | the pass, its placement against the peel, the `X4` grade, wiring past `opt-tfns` |
| 5 | Who owns the count? | DEFERRED(`emitted-speed/X11`) | a call-site count over the def pool. No quantity can replace it (question 1) |
| 6 | Does `X11` fold into `X12`, or `X12` into `X11`? | RESOLVED: neither. `X12` closes and hands `X11` the D2 constraint, and `X11` stays the row that builds | §3; an empty delta closes the row and names the shards that cover it (`docs/definitions/working-discipline.md:165-167`) |
| 7 | The cost grade the budgeted path compares | DEFERRED(`enforcement/N30`) for the grade; the decision that reads it is held by no row (§7) | `CI20`'s one input left open; `docs/arcs/enforcement-arc.md:584`. `X11`'s cell consults no budget (`docs/arcs/emitted-speed-arc.md:336`) |
| 8 | A pass that duplicates, drops, merges or precomputes an execution | DEFERRED(`enforcement/N32`) for compile-time evaluation, which owns the totality read (`docs/arcs/enforcement-arc.md:586`); E17's `dead` if it ever drops a call | the rule: the callee's row is empty, and a per-def totality verdict read from the classifier under `(total)`, never from `tot-gate`'s default answer. Neither fact crosses the peel today. `N32`'s cell names totality and not the row half (§7) |
| 9 | Where the inliner sits against the peel | DEFERRED(`emitted-speed/X11`) | Shape C holds at any level. Above the peel the kernel can re-check each inlined def, a second static axis beside the value check (`records/author-calls.md:556`, `:558`); below it, `ck-fn` (`lib/lowering/tal/check.chiral:335`) remains the static axis. A finding for `X11`: `opt-tfns` sees one def's TFns at a time (`compile-back.chiral:275`), so a pass that needs callee bodies and a pool-wide count sits after the pool is built |

**Table 2: `CI20`'s clauses, each read against the tree**

| clause (session's design, `.planning/DISPATCH-QUEUE.md:628`) | reading |
|---|---|
| a known function used at quantity 1 is always inlined | For a global, "used once" is the call-site count, `X11`'s rule (D1), since a global has no quantity. For a function **value** bound at `q1`, the kernel already guarantees one application per path and none under a lambda used more than once (`lam1`, `lamw`), but no lambda reaches the lowering (`lower.chiral:298`), so no phase-1 site exists |
| quantity 0 has nothing to inline | built: the peel drops `q=0` arguments and parameters (shards A and G; `compile-front.chiral:155-166`) |
| a pure total callee may be inlined, duplicated, reordered or precomputed | The inline itself needs neither purity nor totality (D1, D2). Duplication, reordering and precomputation of an execution are D4. Precomputation is `enforcement/N32`'s; duplication and reordering have no phase-1 consumer |
| once the cost grade lands, inlined when its counted cost is below the boundary's | D1's budgeted path. `N30` supplies the grade and names `CI20` as its consumer (`docs/arcs/parts/enforcement-N30.md:271-272`); `X11` consults no budget; no row holds the decision (§7) |
| an effect in the row forbids duplication | holds for the inliner without a check, since beta to `let` duplicates no execution; it binds D4 |
| `uscale` is what an inline preserves | yes, and the probe shows it: the `let` and the call are both accounted by `uscale` (`kernel.chiral:686`, `:1084`) |
| every inline is a value-checked rewrite judged outside the compiler | unchanged (`records/author-calls.md:558`), held by `enforcement/N23`, whose cell already reads that an inlining step owes its residual equal to the `let` it replaces (`docs/arcs/enforcement-arc.md:577`), and `N43` for the in-compile half (`:597`). Shape C keeps the kernel check passable as well, so a placement above the peel gets a second axis for free |

No NEEDS-AUTHOR. Every disposition derives from the tree, the probes or a
standing ruling. Where this run reads `CI20`'s clauses differently from their
wording, that wording is the session's and not the author's
(`.planning/DISPATCH-QUEUE.md:628`).

## 6. The mint packet

- **Elements:** none. §3 closes the row as a recorded refusal. The roster state
  goes to `closed`. `pack.py --start` moved it from `open` to `designed` on
  2026-11-07, and the session writes the close.
- **Band:** none drawn.
- **Catalog row:** none.
- **Ledger row:** none.
- **Size:** zero files under `lib/` or `prog/`.
- **Carried to existing rows:** `emitted-speed/X11` takes D2, beta to `let` at
  the callee's quantity with no use-site substitution, and §5 question 9's
  placement finding. `enforcement/N30` keeps the grade. `enforcement/N32`
  inherits D4's rule for compile-time evaluation, its row half included.
- **Held by no row:** the budgeted inline of a callee with more than one call
  site, the `CI20` clause that reads `N30`'s grade (§7).
- **Related:** [[arcs/emitted-speed-arc]], [[banks/erasure]],
  [[records/findings]] FD-49, FD-51, FD-55, [[arcs/enforcement-arc]] `N23`,
  `N30`, `N32`, `N43`, [[arcs/checker-core-arc]] `CK12`, `CK22`.

## 7. Design audit, 2026-11-07

`pipeline-audit` at DESIGN level, at `bccf21b8`. **Verdict: CLOSED.** Nothing
is minted. The roster row goes `designed` to `closed`, which the session
writes, since this run does not write the arc. Between `c2ad5479`, where §2 was
measured, and `bccf21b8`, no file under `lib/` or `bin/` moved, and
`records/findings.md` grew only at its end, so §2's line citations stand.

**The close, verified.** The one quantity an inline reads is 0, and shards A
and G of [[banks/erasure]] cover it (`docs/banks/erasure.md:78`, `:84`):
`ty-kept-doms` and `ty-erased` drop and name the `q=0` positions
(`lib/lowering/compile-front.chiral:199-209`), `NDef.erased` carries them
(`lib/lowering/lowspec.chiral:52-57`), and the call's erased arguments are
dropped at the peel (`:155-166`). No other quantity is read below the peel:
`lc-let` tests `q = 0` and nothing else (`lib/lowering/upper/lower.chiral:303`,
`:388`).

**What holds.** Every §2 citation was opened at HEAD and says what §2 says,
apart from the FIXes below. `tot-gate` answers `tot-proven` with no `(total)`
profile at `lib/typing/totality-check.chiral:153-156`. The arc's seam citation
`lib/lowering/compile-back.chiral:247-250` now lands on comment lines; the
quoted `(cons (fold t) (opt-tfns r))` sits at `:254`, inside `:251-254`. The
row text at `.planning/DISPATCH-QUEUE.md:628` reads "ruled by the author
2026-10-03, option (a)" for moving inlining into phase 1 and labels the policy
"the session's design", so §1 and §5's last paragraph report it as written. The
tree records no option list for that ruling (the row's one commit,
`df23d96f`, holds none) and the policy quotes no author words.

**Probes re-run** on `bin/chirality-bin` from `git show HEAD`, sha256 prefix
`17a6769dc042e467f5fc6345`, under a `git archive` copy in
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/x12a/`,
one compile at a time, from sources written afresh.

| probe | result |
|---|---|
| `q1`, `qw` | both 53,624 B, `cmp` identical, sha256 prefix `8bf8712d34750452df833c4f`, as §2 |
| `beta` at `let` quantity 1 and at `w` | both compile, and the two ELFs are `cmp` identical: `lc-let`'s quantity reaches no decision below the peel either |
| `partial` | refused, `load: let binder usage mismatch`, as §2 |
| `whole` | compiles, as §2 |
| `full`, `(box a)` substituted at both arms with no `let` | compiles: substitution at every use passes the check, and only a partial one fails |
| `lam1`, `lamw` | `lam1` loads and stops at `lambda stays upper`; `lamw` refused at load, as §2 |

**FIXes made here.**
- Verdict paragraph and D3 said use-site substitution is "the step that breaks
  the check". The `full` probe passes; only a partial substitution fails. Both
  now say so, and D3 gives the case the refusal rests on: at a `q1` binder
  every path uses the one register, and a substitution that sinks a value into
  some arms is D4.
- D3 said `fold` propagates constants through registers, which reads wider than
  the code. It reaches `I64` constants and nullary constructors only
  (`optimize.chiral:98`, `:100`, `:126-138`); the line now says so.
- Prior art said every surveyed once-rule counts call sites of a function. GHC's
  counts occurrences of any binder, `let` binders included (`records/findings.md:1175`).
  The paragraph now separates GHC and records that its rule is D3's form.
- FD-55's obligation at `:1493` is the `let` form itself; the prior-art line now
  quotes it beside Shape C.
- The peel row: `q=0` arguments drop only under a global or prim head
  (`compile-front.chiral:160-161`).
- `specialize-raw` `:255-268` to `:255-263`, and it runs `fold` then `dead`.
- `ck-fn` `lib/lowering/tal/check.chiral:290` to `:335`.
- Question 6 cited [[working-discipline]] for a rule it does not state; it now
  cites the empty-delta close at `docs/definitions/working-discipline.md:165-167`.
- Questions 7 and 8, table 2 and §6 named owners that do not hold the work.
  `X11` has no budgeted path: its cell is the called-once slice "with no size
  budget consulted" (`docs/arcs/emitted-speed-arc.md:336`), and `N30`'s design
  names `CI20` as a consumer of its grade (`docs/arcs/parts/enforcement-N30.md:271-272`).
  Precomputation was deferred to `X10` on a condition; `enforcement/N32` already
  owns compile-time evaluation reading totality (`docs/arcs/enforcement-arc.md:586`).
  The value-checked-rewrite clause now names `N23` (`:577`) and `N43` (`:597`).
- Probe programs are three or four lines, not three.

**Residue for the session, none blocking.**
- **R1, a `CI20` clause with no row.** Inlining a callee with more than one call
  site when its counted cost is below the boundary's. `X12` never held it, `X11`
  refuses a budget, and `N30` supplies the grade only. It bites on the crypto
  path: `qround` has eight call sites (`docs/arcs/emitted-speed-arc.md:192-193`).
  Owed: a row in [[arcs/emitted-speed-arc]], or a widening of `X11`, by a
  `revisit` of the arc.
- **R2, `N32`'s row half.** D4's rule asks for an empty row as well as a
  totality verdict before an execution is precomputed. `N32`'s cell names
  totality alone.
- **R3, tier.** §1 and §5 cite `.planning/DISPATCH-QUEUE.md:628` three times,
  because the 2026-10-03 ruling that put inlining in phase 1 has no home in
  `docs/` or `records/`: no human-tier file names `CI20`, and the arc's
  amendment is dated 2026-09-24. Owed: the arc records the ruling, and these
  citations repoint to it.

**Prior art.** Stated in §2 from `FD-49`, `FD-51` and `FD-55`; this run added
no pin and found no source owed.

**Next.** The session sets the roster row to `closed` and handles R1 to R3.
`X11`'s design takes D2 and question 9.
