---
row: checker-core/CK39
arc: checker-core
title: a refined expected type is pushed through a `case`'s arms and a `let`'s body, so a function whose body branches can be declared to return a refinement
kind: law
origin: new
req: 3
status: audited
updated: 2026-11-08
---

# checker-core/CK39: a refined want pushed through `case` arms and `let` bodies

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

Measured at `HEAD` `92e74bd9`, `bin/chirality-bin` sha256 `17a6769d…`, the binary
`docs/arcs/parts/checker-core-CK36.md` probed, over a `git archive` of `bin`, `lib`
and `prog` at that commit. `lib/typing/kernel.chiral` and `lib/typing/refine.chiral`
last changed at `5fb30345`; every line cited in them below is at `HEAD`.

## 1. The obligation

- **The row:** when `check` meets a refined want `(v-refine base cns)` and the term
  is a `t-case` or a `t-let`, the want reaches every arm, the default arm and the
  let body, each checked against the refinement in its own context: the arm under
  its guard's narrowing and with its fields bound, the body with its binder bound.
  A function whose body is a `cond` of literals and a guarded variable can then be
  declared to return `byte`, which `E84`'s `esc-char` (JSON, sexp) and chacha's
  `cc-at` need.
- **Boundary:** the check side only. No inferred type changes. An inferred `case`
  (a `let` value, a function argument at a plain type) keeps today's first-arm
  join, PRB-48's mechanism, named in the Wanted of `checker-core/CK10` (`E9`), a row that reads `built` while PRB-48 stays `owner: none`, so the join has no open row (§7). A let-bound
  literal keeps its inferred `I64`, so the row's Q3 as written stays refused (§3).
- **Serves:** requirement 3 of [[arcs/checker-core-arc]], "A rule the tree records
  as refusing refuses every case it claims to refuse" (`docs/arcs/checker-core-arc.md:155-156`),
  through the refusal half: an arm, a default arm or a let body outside the
  refinement stays refused, each under a mutant (§6). The admitting half serves
  [[goals/enforcement]] through `E84`, whose sites cannot be typed without it.
- **Goal:** [[goals/self-hosting]], condition 4, through requirement 3;
  [[goals/enforcement]] through `E84`'s rows of [[banks/attack-position]] Shard 1.
- **Consumer:** `E84`, beside `checker-core/CK36`.

## 2. What the tree holds

- **Bank:** no bank refracts the judgment (`docs/arcs/checker-core-arc.md` §3, as
  `checker-core/CK36` §2 read it). [[banks/erasure]] shard C erases a refinement
  to its base at the type peel, so whatever this rule proves is checked nowhere at
  run time. A checker rule in no exposed position: no position sweep.

| what exists | where | rung | reached by |
|---|---|---|---|
| `check` sends every refined want to `check-against` before looking at the term | `lib/typing/kernel.chiral:1130-1134` | IMPLEMENTED | every check against a refinement |
| `check-body` already pushes a plain want into a let body and into a case's arms | `t-let` to `check-let` at `:1150`; `t-case` to `check-case` with `(some want)` at `:1156` | IMPLEMENTED | every check against a non-refined want |
| `check-let` infers the value, binds it, and checks the body through `check`, its comment stating the intent "routing through `check` so an expected refinement still fires" | `:1174-1190`, the comment `:1171-1173` | IMPLEMENTED | `check-body` only, so never with a refined want: `check` intercepts it at `:1133` |
| `check-case` threads `expected` as the result type of every arm | `:1503-1516`, `(cst expected none nil)` at `:1513` | IMPLEMENTED | `infer` with `none` (`:955`), `check-body` with `some` |
| each arm is checked against the threaded type in the narrowed, field-bound context | `proc-branch2` `:1481-1493`: `narrow-branch` then `bind-fields`, then `check sig ctx2 amb body rtv` | IMPLEMENTED | `case-branches` |
| the default arm is checked against the threaded type | `case-with-default` `:1527-1535` | IMPLEMENTED | `finish-case` |
| narrowing on a comparison of two operands, each a literal or a variable | `narrow-branch` `:1709-1721`, `learn-ops`, `apply-ops`, `base-cns` `:1666-1670` | IMPLEMENTED | `proc-branch2` |
| `check-against`: base check, then infer the whole term, then entailment or a bare literal | `:1632-1644`, `unann-lit` `:1630-1631` | IMPLEMENTED | `check` at `:1133`; `CK36` hooks its refused branch |
| an inferred `case` takes the first arm's type and checks later arms against it | `check-case` with `none`; `proc-branch2`'s `none` arm infers, then `ensure-escapes` | IMPLEMENTED | PRB-48 (`records/lenses/problems.md:669`), `CK10`'s |
| a case arm's inferred type is refused when it names the arm's own binders | `ensure-escapes` `:1449-1455` | IMPLEMENTED | `proc-branch2` |
| an inferred `let` returns its body's type with no such check | `infer-let3` `:1103-1110` | IMPLEMENTED | hole H1, below |
| `entails`, transitive over the interval part, a syntactic subset over symbolic facts | `lib/typing/refine.chiral:93-102` | IMPLEMENTED | `refine-entails?` |
| `satisfies` answers false for a constraint carrying any symbolic fact | `lib/typing/refine.chiral:125-132` | IMPLEMENTED | `unann-lit`'s branch |

**Where a refined want occurs in the tree.** A grep for `(refine ` over the three
extensions under `lib/` and `prog/`, `lib/typing/`, `lib/surface/` and
`lib/lowering/` set aside as the refinement's own machinery: 31 lines in 9 files.
Parameters: `lib/crypto/keccak-p.chiral:31`, `:60`; `lib/memory/buf.chiral:41-89`
(indices and capacities); `lib/memory/mem-linear.chiral:27`; `lib/ports/sock.port:69`;
`prog/e197-recording-sweep.prog:97`, `:100`; `prog/demo/_ref.chiral:1`,
`prog/demo/_ref2.chiral:1`. Constructor fields: `lib/runtime/proc.chiral:37`,
`:54`, `:55`, `:71`, `:80`; `prog/unit/recording.chiral:50-51`. **No def in `lib/` or
`prog/` returns a refinement**, and no `the` annotation names one. An s-expression
scan of every application of those 31 names, over `lib/` and `prog/`, flagged any
argument whose head is `let`, `case`, `cond`, `if`, `do` or `when`: **zero**. The
scanner's sanity run on `bcat` found its two `case` arguments
(`lib/lowering/x64/mach.chiral:1211`, `:1578`). Every `sock-recv` call passes a
literal. So no root under `prog/`, nor any module it imports, reaches a `t-case` or
`t-let` checked against a refinement.

**Probes.** Single checks, one at a time, on the archived `HEAD` binary. `byte` is
`(refine I64 (>= 0) (< 256))`, `nat` is `(refine I64 (>= 0))`. A probe marked
*pushed* writes `(the W arm)` on every arm or body with the want `W`: `infer-ann`
checks the arm against `W` in the same narrowed context `proc-branch2` builds
(`:1113-1125`), which is the obligation Shape A puts on each arm, so its verdict is
Shape A's verdict measured on today's binary.

| # | probe | today | pushed |
|---|---|---|---|
| P1 | Q2: `(case (=i c 110) (true 10) (false 92))` at `byte` | refused | **OK** |
| P2 | Q3: `(let (x 10) x)` at `byte` | refused | **refused**: the binder holds the value's inferred `I64` |
| P3 | `(let (x c) 10)` at `byte` | refused | **OK** |
| P4 | `x : nat`, `(case (<i x 256) (false 0) (true x))` at `byte` | refused | **OK**: the guard's ceiling and the parameter's floor meet in the arm |
| P5 | P4 with the arms' bodies swapped: `(true 0) (false x)` | refused | **refused**: the false arm learns `x >= 256` |
| P6 | JSON `esc-char` at `(-> byte byte)`, its five literal arms and `(else c)` | refused | **OK** |
| P7 | P6 at `(-> I64 byte)`: `(else c)` with `c` unbounded | refused | **refused** |
| P8 | `cc-at` at `(-> Bytes I64 byte byte)`, the `bget` read stood in by a `byte` parameter | refused | **OK** |
| P9 | `(case m ((some v) 10) (_ 20))` at `byte`, the default arm | refused | **OK** |
| P10 | P9 with the default arm `300` | refused | **refused** |
| P11 | `(case (=i c 110) (true 10) (false 300))` at `byte` | refused | **refused** |
| P12 | `(let (x c) 300)` at `byte` | not run | **refused** |
| P13 | `a, b : nat`, `(case (<i a b) (true a) (false b))` at `nat` | refused | **OK** |
| P14 | PRB-48's own repro: the same case as a `let` value at plain `I64` | refused | unchanged: the value is inferred, no refined want |
| P15 | hole H1: `(let (z (let (n 1000) (lt-of n 5))) (need-lt z z))`, `lt-of : (=> (w n I64) I64 (refine I64 (< n)))` checked honestly, `need-lt : (=> (w a I64) (refine I64 (< a)) I64)` | **OK** | not this row |
| P16 | P15's control, the inner `let` dropped: `(let (z (lt-of 1000 5)) (need-lt z z))` | refused | |

P13 is PRB-48's mechanism at a refined want: today `check-against` infers the
whole case (`:1637`), the first arm gives `nat` with `a < b`, the false arm's `b`
(`b <= a`) is refused against it, and the infer error is returned at `:1638`.
Pushed, each arm meets `nat` alone.

P15's mechanism, read: the inner let binds `n` at level 1, `lt-of n 5` evaluates
its codomain with `n` a neutral at level 1, a refinement carrying the fact
`(< level 1)`. `infer-let3` returns it unchanged (`:1105-1110`); there is no
`ensure-escapes` as a case arm has (`:1449-1455`). The outer let then binds `z` at
level 1, so the fact reads "`z < z`", and `need-lt z z` wants exactly
`(< level 1)`, which `sym-subset` finds (`lib/typing/refine.chiral:86-89`, called from `entails` at `:102`). The
program asserts `5 < 5` and checks.

## 3. The delta

1. **The route.** `check` sends a refined want to `check-against` for every term
   (`:1133`), so the push `check-body` already performs for plain wants (`:1150`,
   `:1156`) never runs for a refinement, and `check-let`'s stated intent (`:1171-1172`)
   is unreachable. That one dispatch is the whole delta for P1, P3, P4, P6, P8, P9
   and P13. The arm machinery, narrowing, field binding and the default arm, is
   built and already runs in check mode.
2. **No regression is reachable.** §2's scan finds no `t-case` or `t-let` checked
   against a refinement anywhere under `lib/` or `prog/`, so no root's check
   reaches the changed branch. Independently, §5.1 shows a case or let that passes
   `check-against` today also passes when pushed. The census of roots that check
   cannot move; the build's own census is the SPEC's gate row, not measured here.
3. **The row overstates Q3.** Pushing into the let body does not admit
   `(let (x 10) x)` (P2): the binder carries `10`'s inferred `I64`, and `x` is a
   variable, not a literal. Pushing buys the let's tail (P3) and a case under a
   let. Admitting Q3 would bind a literal at its point type, which changes an
   inferred type and walks into PRB-48's first-arm join (`CK36` Q5). None of
   `E84`'s sites binds a literal and returns the binder, so nothing waits on it.
4. **`E84`'s sites, after this row.** JSON `esc-char` checks at `(-> byte byte)`
   (P6), given its caller passes a `byte`. Sexp `esc-char` returns the globals
   `CH-NL` and `CH-TAB`, declared `I64` (`lib/surface/sexp.chiral:61-62`), so it
   also needs them declared at `byte`, as `CK36` §2 recorded. `cc-at` checks once
   `bget` answers `byte` (P8), which is `E84`'s own narrowed `bget`.
5. **Hole H1, outside this row.** An inferred `let` leaks a refinement fact about
   its own binder (P15). Not this row's: a let checked against a want binds the
   body's context correctly, and this row adds no inferred let. Rostered since as `checker-core/CK40`, `E276`, PRB-146.

**Verdict:** a real delta: one dispatch in `check`, plus the gate that pins it.

## 4. The shapes

### Shape A: route a refined want over `case` and `let` to `check-body`

- **Form:** `check`'s `v-refine` arm (`:1133`) looks at the term: a `t-case` or a
  `t-let` goes to `check-body sig c amb t want`, which dispatches it with the
  refinement at `:1150` and `:1156`; every other term goes to `check-against` as
  today. About 4 lines; `check-let`'s comment becomes true as written.
- **Costs:** the case is no longer inferred as a whole, so a case whose arms all
  fit the want checks even when its first arm's narrowed type would refuse a later
  arm (P13), the first-arm join is not consulted at all on this path. The error a
  refused arm reports is that arm's `jg-refine-unproved`, where today it is the
  whole term's.
- **Forbids:** an arm, a default arm or a let body outside the refinement, each
  checked in its own context (P5, P7, P10, P11, P12). Changes no inferred type.

### Shape B: a fallback on `check-against`'s refusal

- **Form:** keep `check-against`; where it refuses (`:1643-1644`), retry a `t-case`
  or `t-let` through `check-body` with the refinement.
- **Costs:** two checks of every refused term; two refusal messages to choose
  between. P13 refuses inside the whole-term infer at `:1637-1638`, before the
  refused branch, so B must hook that error too or keep P13 refused, and hooking it
  retries after genuine errors in a scrutinee. It shares a branch with `CK36`'s
  hook, so the two rules' order becomes a decision.
- **Forbids:** what A forbids, and nothing that checks today, by construction. That
  guarantee is the shape's only gain over A, and §2's scan and §5.1 already give it.

### Shape C: infer literals at their point and join arms

- **Form:** `infer` gives a literal `(refine I64 (>= k) (<= k))`, and an inferred
  case joins its arms' ranges (`CK10`'s fix of PRB-48).
- **Costs:** every inferred type in the tree changes. Until the join exists, a
  case whose first arm is a literal refuses any later non-literal arm, which today
  checks (`CK36` Q5, Q6). A join of `10` and `92` is `[10, 92]`, so Q2 needs both.
- **Forbids:** what A forbids, plus programs that check today, until `CK10` lands.

### Shape D: no kernel change, annotate each arm

- **Form:** `E84` writes `(the byte …)` on each arm: P1, P6 and P8's pushed forms
  check on today's binary.
- **Costs:** an annotation per arm, twelve across the three sites, and the same for
  every later function that returns a refinement through a branch. The signature
  already states the type, and the arms repeat it.
- **Forbids:** nothing beyond A; it leaves `check-let`'s stated intent unreachable.

**The tree does not settle the shape on its own:** A, B and D are buildable on
today's kernel. It settles the mechanism: `check-body` already holds both pushes
(`:1150`, `:1156`) and `check-let`'s comment (`:1171-1172`) states the intent A
makes reachable.

### Prior art

Pushing a checked type through an elimination's branches is the bidirectional
recipe: an introduction checks, an elimination synthesizes its scrutinee, and a
case's branches check against the type the context supplies. Liquid Types check
each branch of a conditional under its path condition, which is P4's combination.
Queries over `records/findings.md`: `Dunfield`, `Rondon`, `check mode` return 0;
`bidirectional` returns 12, every one on Unicode bidirectional controls; `Pierce`
returns 2, on memory safety and the TAL compiler; `Liquid` returns 9, none on
branch checking. Unpinned and owed to a `research` run: Dunfield and
Krishnaswami, "Bidirectional Typing" (ACM Computing Surveys, 2021); Pierce and
Turner, "Local Type Inference" (TOPLAS, 2000); Rondon, Kawaguchi and Jhala,
"Liquid Types" (PLDI, 2008).

## 5. The call

- **Chosen:** Shape A, because it reuses the push `check-body` already performs,
  admits every `E84` site measured (P1, P6, P8) and P13, changes no inferred type,
  and no program that checks today reaches it (§2's scan; §5.1). B buys only the
  guarantee A already has, at the cost of a second branch shared with `CK36`; C
  breaks programs until `CK10`; D repeats the signature on every arm.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | route in `check` or fall back on refusal | RESOLVED: route in `check` | the kernel states the routed form as its intent, `check-let`'s comment at `lib/typing/kernel.chiral:1171-1173`, the port of `kernel.py` check's Let arm; §4 B's costs; §2's scan and §5.1 give A the additivity B buys by construction |
| 2 | admit Q3, a let-bound literal read as its point | RESOLVED: not in this row | §3 item 3: it changes an inferred type, which `CK36` §5 question 2 refused for the same reason (Q5); no `E84` site needs it. The roster cell's Q3 clause is corrected (§6) |
| 3 | does this close PRB-48 | RESOLVED: it narrows PRB-48, it does not close it | a case at a refined want stops being inferred, so its first-arm join stops refusing there (P13). PRB-48's own trigger is a case inferred as a `let` value at a plain type (P14), which this row never touches; the join is named in `checker-core/CK10`'s Wanted (`E9`, `docs/arcs/checker-core-arc.md:210`), a row reading `built`, so it has no open row (§7). A join would not subsume this row either: the join of Q2's literal arms is bare `I64` |
| 4 | order against `CK36` | RESOLVED: independent, composing | `CK36` (`E275`) hooks `check-against`'s refused branch (`:1643-1644`), this row edits `check` (`:1133`). A pushed arm reaches `check-against` alone, so `CK36`'s rules prove a bitwise arm of a pushed case. One file, so the two builds run in series. `E276` to `E279` are worked in §7, *Composition* |
| 5 | t-ann over a case | RESOLVED: nothing to add | `infer-ann` checks its term against the annotation through `check` (`:1122`), so the push reaches a case under `the` already |
| 6 | the gate's home | DEFERRED to the SPEC | as `CK36` §5 question 7 left its own |
| 7 | H1, the let binder's fact escaping an inferred let | not this row | §6's unrostered table; rostered since as `checker-core/CK40`, `E276` |

No question here is the author's.

### 5.1 Soundness, and why what checks today still checks

**Sound.** The value of `(case s arms d)` is the value of the arm that runs, under
the guard that selected it, or of the default arm. Each arm is checked against
`base` and `cns` in `ctx2`, the outer context narrowed by `narrow-branch` and
extended by the arm's fields (`:1481-1493`). The narrowing is `E10`'s and is sound
for the branch it is taken on, so a proof in `ctx2` holds for every value that
reaches the arm. The want is a value over levels, and `ctx2` only extends and
tightens, so `cns` means the same thing in every arm: narrowing changes a
variable's type, never the variable a fact names. The default arm is checked in
the unnarrowed context (`:1533`). The value of `(let (x v) b)` is `b`'s value with
`x` bound, and `check-let3` checks `b` in exactly that context (`:1188`). So every
value the term can produce satisfies `cns`.

**The guard combines by meet.** The arm sees the variable's declared constraint
tightened by the guard (`apply-ops` over `base-cns`), and the want is checked
against that meet: P4's `x` has the parameter's floor and the guard's ceiling. The
other polarity gets the complement, so P5's false arm is refused. The mutant that
must redden is **MT2**, the pushed arm seeing the other arm's guard (the polarity
at `narrow-branch`'s `(str-eq cn "true")` inverted for the checked path), under
which P5 is admitted and P4 refused.

**What checks today still checks.** Suppose `check-against` accepts a case today.
Then `check` at `base` passed and the whole-term infer gave `r1`, the first arm's
type, with `entails r1 cns`, and every later arm and the default arm passed
`check-against` at `r1`. Pushed, the first arm's infer gives `r1` again and
`entails r1 cns` holds. A later arm passed at `r1` either by an inferred type
entailing `r1`, which entails `cns` since `entails` is transitive (interval bounds,
holes through the bounds, symbolic facts as a subset, `lib/typing/refine.chiral:93-102`; and through emptiness, since a non-empty type never entails an empty one: its bounds sit inside the empty one's and its own holes must cover them),
or as a literal satisfying `r1`, which then carries no symbolic fact (`:125-132`),
so `cns` carries none either and the literal satisfies `cns`. The let is the same
argument over one body. A later arm that is itself a `case` or a `let` passed `check-against` at `r1` by its own inferred type, so by transitivity it would pass at `cns` and, by induction on the term, so does its push; `E275`'s rescue composes the same way (§7). So a refused push implies a refused `check-against`, and
§2's scan shows the case never arises in the tree.

**The checker's own arithmetic.** This row computes nothing: it routes. PRB-17's
wrap in `c-atom` reaches a pushed want exactly as it reaches `check-against`'s
today; no new bound is built.

## 6. The mint packet

- **Elements:** one. The route and its gate are one rule.
- **Not `direct`.** The shape is chosen here over B and D, and the gate's home is
  open (question 6), so the element goes to `design-to-spec` after the mint.
- **Band:** `UNASSIGNED`. The checker-core arc reserves no block
  (`docs/arcs/checker-core-arc.md`, *reserved element block*).
- **Catalog row:**
  `| E<NN> | **A refined want pushed through case arms and let bodies**: check routes a t-case or t-let against a v-refine to check-body, which already checks each arm in its guard-narrowed, field-bound context, the default arm, and the let body with its binder bound, against the refinement; every other term keeps check-against; no inferred type changes | law | bidirectional checking, an elimination's branches checked against the context's type; research owed on Dunfield and Krishnaswami 2021, Pierce and Turner 2000, Rondon, Kawaguchi and Jhala 2008 | internal | check sent every refined want to check-against, which infers the whole term, so a cond of literals could not be declared to return byte (CK36 Q2) and a case at a refined want met PRB-48's first-arm join; E84's esc-char and cc-at wait on it | SH |`
- **Ledger row:**
  `| E<NN> | kernel | design | A refined want pushed through case arms and let bodies: check's v-refine arm sends t-case and t-let to check-body. Check: admits A1 (case (=i c 110) (true 10) (false 92)) at byte, A2 (let (x c) 10) at byte, A3 x : nat, (case (<i x 256) (false 0) (true x)) at byte, A4 JSON esc-char at (-> byte byte), A5 cc-at over a byte read, A6 (case m ((some v) 10) (_ 20)) at byte, A7 (case (<i a b) (true a) (false b)) at nat; refusals R1 (false 300) arm at byte, R2 esc-char at (-> I64 byte), R3 A3 with the bodies swapped, R4 (let (x c) 300) at byte, R5 default arm 300 at byte; limit L1 (let (x 10) x) at byte stays refused; mutants, each red: MT1 the route passes base for the refinement (R1 to R5 and L1 admitted), MT2 the pushed arm sees the inverted guard (R3 admitted, A3 refused), MT3 the pushed arms checked unnarrowed (A3 refused); the census of prog/ roots that check, before equal to after; gate home settled in the SPEC; BUILD RULE C1 == C2 | checker-core/CK39 | SH |`
- **Size:** 1 compiler file, about 4 lines in `check` (`lib/typing/kernel.chiral:1130-1134`)
  and the `:1127-1129` comment amended to name the two routed forms. The gate: 13
  check rows, three mutants, one census comparison, about 80 to 120 lines wherever
  question 6 lands. Basis: §4's form; `checker-core/CK36` §6's gate sizes. The file
  is inside the closure, so the BUILD RULE runs.
- **Roster cell,** for the arc's owner: the scaffolder moved
  `docs/arcs/checker-core-arc.md:657` from `open` to `designed`. Its text claims Q3;
  per question 2 it should read that the let body is pushed and a let-bound literal
  keeps `I64` (P2), and that the row narrows PRB-48 at refined wants (question 3).
- **Related:** [[arcs/checker-core-arc]], `checker-core/CK36`, `checker-core/CK10`
  (`E9`, PRB-17, PRB-48), `checker-core/CK26`, `E84`, `E10`,
  `docs/arcs/parts/memory-discipline-M4.md` §10.5, `records/lenses/problems.md`
  PRB-48.

### Needed and unrostered

| what | why | where it would go |
|---|---|---|
| H1: an inferred `let` returns a body type carrying a fact about its own binder, which the next binder at that level inherits: P15 checks a program asserting `5 < 5` | `infer-let3` (`lib/typing/kernel.chiral:1103-1110`) has no `ensure-escapes` (`:1449-1455`). Every index parameter at `(refine I64 (>= 0) (< n))` (`lib/memory/buf.chiral:42-61`) is a consumer of such a fact; reaching one is unmeasured | a PRB row in `records/lenses/problems.md`, and a `checker-core` row beside `CK10`: the inferred let refuses, or drops, a fact naming its binder |
| sexp's `CH-NL` and `CH-TAB` declared at `byte` | `lib/surface/sexp.chiral:61-62` declare `I64`, so sexp's `esc-char` stays refused with this row built (§3 item 4) | `E84`'s rewrite, already named by `CK36` §2 |
| pinned sources on bidirectional checking of branches | §4's prior art names them unpinned | a `research` run, an `FD` row |
| PRB-48's remainder: an inferred `case` takes its first arm's type and refuses a later arm outside it (P14), with no open row | `checker-core/CK10` (`docs/arcs/checker-core-arc.md:210`) names the `let`-over-`case` case in its Wanted and reads `built`; PRB-48 (`records/lenses/problems.md:669`) is `owner: none`. This row narrows it at refined wants only | a `checker-core` row for the join of an inferred case's arms, and PRB-48's `owner:` line pointed at it |

## 7. Design audit, 2026-11-08

`pipeline-audit` at DESIGN level, at `1486193c`. **Verdict: PASS.** No blocking FLAG. The
mint is the session's: this run writes neither the arc, the catalog nor the ledger, so
`python3 tools/pack/pack.py checker-core/CK39 --mint` is owed, and it takes the next number
free tree-wide, since the arc holds no band. `git rev-list 92e74bd9..HEAD -- lib prog bin` is
empty, so every `lib/` line §2 read still holds, and `bin/chirality-bin` at `HEAD` is the binary
§2 probed, sha256 `17a6769dc042…`. Every `lib/` line was read by `git show HEAD:`.

**What holds.** Every §2 citation says what §2 says, apart from the FIXes below: `check` at
`:1130-1134` and its comment `:1127-1129`; `check-body`'s `t-let` and `t-case` arms at `:1150`,
`:1156`; `check-let3`'s body check at `:1188`; `infer-let3` `:1103-1110`; `infer-ann` `:1113-1125`
with its `check` at `:1122`; `ensure-escapes` `:1449-1455`; `proc-branch2` `:1481-1493`, the
narrowing at `:1483` computed before the `rty` split, so the inferred, the plain-checked and the
pushed arm share one narrowed context; `check-case` with `(cst expected none nil)` at `:1513`;
`infer`'s `none` at `:955`; `case-with-default` `:1527-1535`, the default in the unnarrowed `c`
at `:1533`; `unann-lit`, `check-against` with both refusals at `:1643-1644`; `base-cns`,
`learn-ops`, `apply-ops`, `narrow-branch` `:1709-1721`; `entails` at `refine.chiral:93-102` and
`satisfies` at `:125-132`; `sexp.chiral:61-62`; PRB-48 at `problems.md:669`; requirement 3 at
`checker-core-arc.md:155-156`. The census holds: 35 lines under `lib/` and `prog/` carry
`(refine `, 31 of them code, as §2 lists; no global type alias names a refinement. Not phantom:
no bank the arc names builds the push (`capability`, `erasure`, `verification` grepped for the
check rule), and `E275`'s SPEC lists this row as its non-goal.

**FIXes, in place; no cited line moved, the one new line is the unrostered table's last row.** (1) `check-let` `:1170-1190` to
`:1174-1190`, the comment `:1171-1173`. (2) P13's infer at `:1637`, its error returned at `:1638`
(was `:1638`, `:1639`), and Shape B's `:1637-1638`. (3) `sym-subset` cited at its def
`refine.chiral:86-89`, called at `:102`. (4) Question 1 cites the settled source, `check-let`'s
comment, the kernel's own statement of the routed form. (5) The ledger row's mutant red sets
were short: MT1, routing with `base`, checks every routed term at bare `I64`, so it admits R2
and R3 and the limit L1 as well as R1, R4, R5 (probes `m/`, six sources, each `OK` at `I64`);
MT2 inverts the guard both ways, so A3 refuses under it as R3 is admitted (P5 and P4 are exactly
those two arms). MT3's set, A3 alone, holds: no other row's arm needs its guard. (6) PRB-48's
owner: `CK10` reads `built` and PRB-48 `owner: none`, so §1 and question 3 no longer read the
join as a live row's, and the unrostered table carries it. (7) H1 rostered as `CK40`, `E276`.
(8) §5.1's additivity proof named transitivity's emptiness case and the induction over a nested
`case` or `let` arm, which it used without saying.

**Probes re-run,** one `bin/chirality check` each on that binary over a `git archive` of `bin`,
`lib` and `prog` at `HEAD`, in
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/ck39a/`
(sources in `p/`, `h/`, `m/`, each verdict beside it as `.out`). P1 to P16, 26 sources: every
verdict §2 records. No compiled program was run.

**The proof, checked.** Today's `check-against` on a `case` accepts only through
`refine-entails?` on the whole term's inferred type, since `unann-lit` of a `case` or `let` is
`none`. That type is the first arm's `r1`, `ensure-escapes` having refused any `r1` naming a
field, so the shifted and unshifted `r1` carry one constraint. Pushed, the first arm infers the
same `r1` in the same `ctx2`. A later arm passed at `r1` by entailment, by a literal (with `r1`
free of facts, so `cns` too, and the literal off every hole of `cns`, since `holes-ok` puts each
such hole outside `r1`'s range or among its holes), or, being a `case` or `let`, by its own
inferred type: each passes at `cns`. `entails` is transitive in all four parts and through
`is-empty`: a middle type empty by `lo > hi` forces the first empty; one empty by holes forces
every point of the first into the first's holes, which `is-empty`'s size guard then counts.
Usage is the same: today's `u` is `check-case` at `base`, each arm's check at `base`; pushed, each
arm's `check-against` returns its own check at `base`. **Hunt for a loss**, today's verdict
beside the pushed model (`(the W arm)` on each arm, §2's method): a default arm, h04 `OK`, `OK`;
a literal later arm, h03 `OK`, `OK`; a nested `case` in a later arm, h05 `OK`, `OK`; a guard
contradicting the parameter, h01 refused, `OK`, the true arm unreachable and admitted by
emptiness, sound as `E10`'s narrowing is; a `let` whose body is a `case`, h02 refused, `OK`; the
three defs the neighbours' gates write that return a refinement through a `case`, `lt-of`
(`E276`'s header, `E279`'s `ltof`), `lt0-of` (`E276` R14) and `rd` (`E277`'s header): h06, h07,
h08, each `OK` today and pushed. None lost. **Polarity:** the push adds no narrowing and changes
only the type an arm is checked against; an arm without a floor, h09, and an arm whose guard
narrows another variable, h10, refuse, and P5 refuses the wrong arm. The want is a value over
levels formed in `c`: `ctx2` only replaces types and binds fields at `ctx-len c` and above, and
a `let`'s binder sits at `ctx-len c`, so `cns` names the same variables in every arm and names no
binder the push introduces, unless the want itself carries a leaked level (below).

**Sites,** extending §2's scan: an s-expression walk over every `.chiral`, `.prog` and `.port`
under `lib`, `prog` and `tools/test` at `HEAD`, 694 files, for a def whose final codomain is a
refinement, a `the` at a refinement, and a `case`, `let`, `cond`, `if` or `when` argument at a
refined parameter or constructor field (20 names), sanity-checked on a planted file that holds
one of each: one hit, `tools/test/samples/e259/t2_carried.prog:10`, a def returning a refinement
through `arr-get`, an application. No gate judge carries a refined source as a string. So no
root and no gate fixture at `HEAD` reaches the routed branch.

**Composition with `E275` to `E279`.** Composed kernel: the `E279` audit's, `HEAD`'s `lib/` with
all five SPECs' step 1 applied (`scratchpad/e279a/r2/joint/lib/typing/kernel.chiral`, 1924
lines). `check` and its comment, `check-body`, `subsume` and `check-let` through `check-let3` are
byte-identical there to `HEAD`'s `:1127-1190`, at `:1259-1322`; the pushed arm's path in
`proc-branch2` is unchanged, only its infer arm's `ensure-escapes` call taking `E276`'s fourth
argument. So this row's edit composes by text in any order. It lands at `:1130` at `HEAD`, `:1134`
after `E275`, `:1141` after `E276`, `:1145` after both, `:1262` after all five; the SPEC takes it
by text.
- `E275`: no row moves. Every A and R row puts a bitwise application, never a `case` or `let`,
  at the want. Its walk's leaf on a whole `case` or `let` stops being reached at a refined want.
  Its rescue keeps what it admits: a whole case rescued at `[0, h1]`, `h1` read from `r1`, is
  pushed as arms each rescued at a ceiling at most `h1`, since an arm entailing `r1` or rescued
  against it reads within `[0, h1]`, and a bitwise arm reads by `bt-op`, never wider than the
  leaf it replaces.
- `E276`: L1 moves. With this row in, in either order, L1 reads `load: cannot prove refinement`
  (by reading: the body `(lt-of n 5)` infers `(< n)`, which does not entail `(< 1000)`, and `E275`'s walk reads no range from an application of a global). If `E276` lands first, this
  row's build re-pins Phase 73's L1 from `LET` to that line and takes L1 out of `E276`'s MT1 red
  set, the two places `E276`'s SPEC conditions on this row (`:446`, `:526`). No other `E276` row
  holds a `let` or `case` at a refined want. `E276`'s list of positions reaching `infer-let3`
  (`:65`) loses `check-against`'s whole-term infer of a `let`.
- `E277`: no row moves. Its re-check at `seat-none` calls `check`, which routes a `case` or `let`
  argument at a refined dependent seat; the effect verdict is the same, the arms checked at the
  same ambient. Its header's `rd` is rerouted and still checks (h08).
- `E278`: no row moves. It changes evaluation and conversion; the pushed path evaluates no term.
- `E279`: no row moves. A want whose operand would be dropped becomes `unresolved` and never
  reaches the `v-refine` arm this row edits; `seat-check` wraps `check` unchanged. `ltof` is
  rerouted and still checks (h06).
- **Order.** No verdict needs another order, but this row should build after `E276` and `E278`.
  Before them a want can carry a level past its own context (PRB-146's leak, PRB-148's `stuck`),
  and a pushed arm whose type names a field at that level could match it where today's
  `ensure-escapes` refuses the whole case. The class is theirs, not new, and not probed: no
  source builds such a want without the leak, which `E276` R9 and R15 refuse at the inner `let`.
  After `E278` and `E279`, then, as the queue already runs them, with the `E276` re-pin in this
  row's build step. `E84`'s step 0 waits on this row (`E84`'s SPEC `:87`, `:214`): JSON
  `esc-char` and `cc-at` check after it (P6, P8), sexp's `esc-char` after its globals move to
  `byte`.

**Prior art** stands as §4 states it: three sources unpinned, owed to a `research` run (the
unrostered table's third row).

**FLAGs:** none blocking. **Holes, each owed a row:** PRB-48's remainder, the inferred case's
first-arm join, has no open row (the unrostered table's last row).

**Next step:** the session runs `python3 tools/pack/pack.py checker-core/CK39 --mint`, then
`design-to-spec` on the new element.

⚑ **2026-11-08, `E286`'s SPEC:** MT2's red set also holds R2 (under the inverted guard the `(else c)` arm learns `c = k` from every guard and is admitted); the SPEC carries the corrected set and adds MT4, MT5, A8, R6.
