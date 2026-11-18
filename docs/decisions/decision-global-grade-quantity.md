---
node: decision-global-grade-quantity
layer: decision
related: [records/author-calls, records/findings, emitted-speed-X12, emitted-speed-X22, arcs/emitted-speed-arc, decisions/decision-graded-kernel, enforcement-N30]
status: settled
updated: 2026-11-18
---

# Decision: a global's grade is the kernel's usage, the one source, and `X15` reads only whether it is zero

Derived 2026-11-18 under `.planning/protocol/reconcile.md`, verdict `DISSOLVED`,
for `records/author-calls.md:780`, opened 2026-11-18 from the DESIGN audit of
`emitted-speed/X12`, FLAG 1 (`docs/arcs/parts/emitted-speed-X12.md` §7, §5
question 11). The adversarial check the protocol requires ran on 2026-11-18
and revived no eliminated option; its record is §8 and its corrections are
applied in place. The author keeps a veto.

## 0. The fork

The ruling at `records/author-calls.md:760`, option (b), makes the quantity the
single source of usage for inlining, gives globals a checked grade and has every
pass re-checked. The kernel's rules count usage per path: a reference is scaled
by every `let` and argument quantity it sits under, and case arms combine by
`qjoin`, so a global called once in each of two arms grades `q1` and one called
once inside one arm grades `qw` (`lib/typing/qtt.chiral:31-37`). X12's audit
measured that gap against a count of call sites (§7). Which quantity is the
grade a global carries?

The call opened with three readers in view. Two are gone:

- `X11` spliced its one site and dropped the callee, so it needed "exactly one
  site". The ruling at `:781` supersedes `X11` (`E306`) by `X22`'s
  contification, and `X22` decides by return location on the call graph
  (`records/findings.md` FD-201, MLTONCONTIFY:304, :313), which is no usage
  quantity. Its graph also reads how many sites enter a function: one entry
  against several picks the form, and a function of more than six runtime
  parameters with two sites or more is rooted (`docs/arcs/parts/emitted-speed-X22.md`
  §2 Probe 1, §4 Shape P2, §5 The pass step 1). That number is the in-degree of
  the return graph the pass builds for its own rewrite; §2 places it.
- `X10`'s keep rule needs no count (`:765`, `:766`, FD-204).

The reader left is `emitted-speed/X15` (`docs/arcs/emitted-speed-arc.md:578`): a
callee with several call sites, inlined at each when its counted cost is below
the call boundary's, with the callee kept while other sites call it. Its
admission reads `enforcement/N30`'s cost grade (`:759`); from usage it needs one
bit after its rewrite, whether any reference to the callee remains.

| | option |
|---|---|
| (a) | the grade is the kernel's usage, and a site count sits beside it for the inliner: two sources |
| (b) | the grade is a site count over the same values (0, 1, many), added across arms and zero only in erased positions, which the kernel computes beside its usage check |
| (c) | the kernel's usage rules change to count sites, adding across arms for every binder |
| (d) | the grade is the kernel's usage and the only usage source; `X15` reads `q0` against non-`q0` of the grade re-derived after its rewrite. Unlisted |
| (e) | the site count rides as its own factor of the product grade beside usage. Unlisted |
| (f) | `X15` reads no usage at all; a callee left unreferenced is removed by a reachability pass. Unlisted. The tree has no such pass: `prune-fix` (`lib/lowering/compile-back.chiral:207-224`) keeps a function only while every callee it calls was lowered, and removes no unreferenced one (§8) |

(a) as written loses its consumer with `X11`: its second count served the one
reader that needed "exactly one". What remains of (a) once that count has no
reader is (d). Each option is a complete answer, so none is refused at step 1.

## 1. What `X15` reads, and the measurement

**Zero agrees under both quantities, by the tables.** `qadd` is `q0` only when
both sides are `q0` (`qtt.chiral:17-22`), `qmul` is `q0` only when a factor is
`q0` (`:24-29`), and `qjoin` is `q0` only when both arms are `q0` (`:32-37`). So
the kernel's charge for a global is `q0` exactly when every reference sits under
a quantity-0 factor, which is the definition of an erased position, and (b)'s
site count is zero exactly then too. The lowering erases fewer positions than
the kernel, and closure conversion writes bodies of its own; §8 shows the grade
`X15` reads must be summed over the bodies that lower. The two quantities differ only between
`q1` and `qw`, the distinction `X11` read.

**Measured** 2026-11-18 at `3760be8b`: `chirality_blob_file` over
`prog/compiler.prog` (1,951 defs), then `python3 -I zero.py` in the session
scratchpad (`rc780/`), which is X12's audit approximation `kgap.py` with a
report of where the approximated kernel grade and the syntactic site count
disagree on zero. In both of its modes (arms joined with unannotated `let`
values at ω; and that plus each argument scaled by its callee's domain): 1,875
defs referenced, 749 from one site, 1,126 from more than one, 0 graded `q0`
while referenced, 0 graded above `q0` while unreferenced. It approximates the
kernel and is not the kernel; the table argument above carries the claim, and
the count agrees with it.

**`X15` reads no more than zero.** Its admission is per site: the body's cost
below the call boundary's, from the cost grade (`docs/arcs/emitted-speed-arc.md:578`;
CI20 at `.planning/DISPATCH-QUEUE.md:628`, "inlined when its counted cost is
below the boundary's"), and an effect in the row forbids duplication (same
row). A site whose inlined body costs less than the call is cheaper by itself,
so how many other sites there are does not enter the decision. After the
rewrite the callee is dropped when its re-derived grade is `q0` and kept
otherwise. A global body is closed, so copying it to several sites duplicates
no free linear variable, which is the hazard LINCOREPOPL:1051 names; the
arguments stay per site.

## 2. Whether a site count is a second source or a structural fact

`X22`'s return location answers where a call's control comes back to. The usage
grade cannot express that fact at any value, so reading it opens no second
account of usage, which is FD-201's bearing on `:760`. A count of call sites
answers how often a name is used, the question the grade answers, under a
different rule for alternatives (sum across arms where the kernel joins), so
the two differ at `q1` and `qw`. Carried beside the grade for the inliner to
read, it is the object GHC's occurrence analyser computes afresh and leaves
unchecked, `FD-199` §1, which the ruling at `:760` set aside, and which X12's
own Shape P names as the separate count (`docs/arcs/parts/emitted-speed-X12.md`
§4a). `X22`'s in-degree is that number at a function node, read off the return
graph the pass builds for its own rewrite, whose output `ck-fn` re-checks; no
account rides beside the grade and no inliner reads it. The test that separates
the two: a usage count carried beside the grade for the inliner is a second
source; a property of a graph a pass builds for its own transformation is
structure. Whether `X22`'s read sits inside `:760` is X22's audit's to test
(§7).

## 3. The principle test

- **P5, single source where provable** (`PRINCIPLES.md:155-158`). The grade is
  derived by the kernel and re-derived on the TAL after every pass (`:760`), so
  it is the provable case, where one source is right. (a) and (e) keep two
  accounts of usage in that region. (b) keeps two judgements in the kernel, the
  usage it checks and the count it grades with. (d) and (f) keep one. (c)
  keeps one. P5's predicate is about copies of one truth, and a site count
  gives a different value from the grade at `q1` and `qw`, so P5 alone removes
  none of (a), (b) and (e); each falls on P6 and on a constraint in §4 (§8).
- **P6, every rule earns its keep** (`PRINCIPLES.md:222-224`, regularity). With
  `X11` superseded, nothing reads `q1` against `qw` on a global (§0), and on
  zero the site count and the kernel agree (§1). The count in (a), (b) and (e)
  constrains no decision any pass makes. They fall here.
- **P4, a conservative check taxes safe code** (`PRINCIPLES.md:138-142`). (c)
  makes a linear binder consumed once in each of two arms grade `qw`, which
  `qfits` refuses against its declared `q1` (`qtt.chiral:40-45`): every program
  that consumes a resource once on each path, which is the safe shape linearity
  exists to admit, is refused. (c) falls here. (d) taxes `X15` nothing, since
  the conservative `qw` the kernel gives `op-cmp?` (X12 §7) is never read
  against `q1`.
- **P1, express everything** (`PRINCIPLES.md:24-30`), **P2, the type is the
  whole cost** (`:52-65`), **P3, the interior is free** (`:77-91`). Each option
  expresses the fact `X15` acts on, none adds an ungoverned path, and inlining
  is interior work under all of them. These three do not separate the options.

## 4. The standing constraints

- **`docs/decisions/decision-graded-kernel.md` point 1**, `settled`
  (`:39-49`, widened at `:119-125`). Usage is "the linear 0/1/w already
  present", one factor of a product whose width is frozen at six. (e) adds a
  seventh factor and falls. (b) gives the usage factor a second meaning at
  globals, a sum across arms where the same factor joins at locals, and the
  re-check rule X12 question 6 states is one rule per path with `qjoin`. (c)
  changes the factor the note names.
- **`:759`, the cost family**, with N30's algebra: steps compose by `+` in
  sequence and by `max` at a branch, and a case costs the `join` of its arms
  (`docs/arcs/parts/enforcement-N30.md:110-113`, `:200`). The factors of the
  product combine alternatives by join; a site count would be the one quantity
  in the family that sums them.
- **`:760`, option (b)**, "quantities decide inlining" in the option's own
  text, and the ruled row's "the inliner reads it" and "`X11` and `X15` read
  the grade". (a) has the inliner read a second count and falls. (f) has a
  non-quantity decide `X15`'s keep or drop and falls. The tree removes no
  unreferenced function today (§0, (f)), and (d) adds no such pass.
- **`:781`** removes `X11`, the one reader of `q1` against `qw` on a global.

## 5. The inspiration test

- **GHC** (`FD-199` §1; `GHCOCCANAL`, pinned per `FD-200`'s evidence line).
  Its occurrence count drives the inliner and is recomputed by the optimiser
  and unchecked. What it bakes in is a usage account the type does not carry.
  Chirality refuses that at `:760`, so the site count does not transfer.
- **MLton** (FD-201). The one pinned reader of a site count is Fluet and Weeks'
  call analysis, which fails where a function is "called from more than one
  place" (FLUETCONTIFY:1393-1394), and the dominator analysis over return
  locations contifies everything any analysis in the framework does
  (FLUETCONTIFY:125). `X22` adopted the dominator form, so the reader that
  needed "one site" is subsumed by structure. MLton's inliner, which copies,
  reads a count: its non-recursive rule inlines when
  `(!numCalls - 1) * (n - small) <= product` (`mlton/ssa/inline.fun`,
  `nonRecursive`, fetched 2026-11-18 from the MLton repository's master branch,
  unpinned), a bound on code growth; FLUETCONTIFY:2139 names only its size
  limit. `X15`'s ruled admission carries no code size (`:691` is open), so the
  count has no term to weigh there; should `:691` add code bytes, MLton's form
  returns (§7).
- **Linear Core** (`FD-200`, LINCOREPOPL:1051). Duplication is safe while no
  expression with free linear variables is substituted at several occurrences,
  and the re-check of use counts on the output is what holds it. A closed
  global body meets the condition; the re-check `:760` directs re-derives the
  grade (d) reads.

Every source the verdict leans on is pinned in an `FD` row. The MLton inliner
line corrects an earlier claim of this note, the verdict does not rest on it,
and its pin is owed (§7).

## 6. The verdict

**`DISSOLVED` to (d).** A global's grade is the kernel's usage, scaled and
joined by the kernel's own rules, and it is the only usage source. `X15` reads
whether the grade re-derived after its rewrite is `q0`, and drops the callee
then; its admission reads the cost grade alone.

| option | removed by |
|---|---|
| (a) | `:760`, the inliner reads the grade as the single source of usage; P6, `X15` reads no count under its ruled admission and `X22` reads in-degree off its own return graph (§2); the rest is (d) |
| (b) | P6 (no reader of what it adds, §1); `decision-graded-kernel` point 1 and `:759`'s join |
| (c) | P4 (refuses the linear programs linearity admits); `decision-graded-kernel` point 1 |
| (e) | `decision-graded-kernel`'s frozen width; P6 |
| (f) | `:760` option (b), quantities decide inlining and `X15` reads the grade |

## 7. What it leaves open

- **X12's re-audit carries the consequences.** X12 §6's gate prints each
  kernel grade "beside the pool's `i-call` count per name, each kernel grade
  fitting its pool count under `qfits`". Read as `qfits(kernel, pool)`, it
  refuses every one-site global the kernel grades ω, `op-cmp?` the plain case
  and 704 of 746 in X12's fuller approximation; read the other way, it refuses
  `x-epilogue`'s `q1` against three sites, which only the arm-only mode gives
  (X12 §7). Either way it refuses a correct grade. The comparison that fits (d) is the
  kernel's grade against question 6's re-derivation on the TAL, with the pool
  count compared on zero alone. Question 3's "`q1` admits `X11`'s splice" and
  question 4's `X11` clause lose their subject at `:781`, and question 4's
  `X15` write under (d) is the copied body's map scaled by the site's quantity,
  `uscale`, for the re-audit to state. None of this is written into X12 here.
- **X12's FLAG 2**, R1's missing roster row, is untouched.
- **`:691`, code bytes in the cost model**, is open. Should it add bytes,
  copying a callee into all `n` of its sites and dropping it grows code by
  `n - 1` times its size, MLton's form (§5), so `X15`'s admission would read
  an integer site count, which neither the grade nor (b)'s saturating values
  carry. That re-opens this call with `X15` named as the reader.
- **A dead recursive group** keeps a non-zero grade from its own references,
  and nothing removes it today: the tree has no reachability pass (§0, (f)),
  and the pool keeps unreached defs (1,951 defs, 1,768 reached from
  `compile-main`, X22 §2 Probe 1). Removing either is a pass no row holds.
- **`X22`'s in-degree read** (§0, §2), one entry against several and the
  arity root at two sites, is for X22's DESIGN audit to test against `:760`.
- **The lowering's erased references** (§8): closure conversion builds
  dispatch for a global referenced only in an erased argument, and the peel
  keeps an argument at an erased domain of a local head. X12's re-audit states
  that `closconv-sig` writes the dispatch body's map, so the grade stays
  non-zero, and decides whether both should erase what the kernel erases.
- **A pin for MLton's `inline.fun`** (§5) is owed to a `research` run.
- **The kernel's conservatism**, 704 of 746 one-site globals graded `qw` in
  X12's approximation, costs `X15` nothing and no other reader reads it; should
  a later pass want `q1` against `qw` on a global, it re-opens this question
  with that reader named.

## 8. The adversarial check, 2026-11-18

Run under `.planning/protocol/reconcile.md` §What keeps a dissolution honest,
on this note and `records/author-calls.md:780`, at `e72d35b8`. Verdict:
**HOLDS**. No eliminated option survives steps 2 to 5 again. Five claims of
the note were wrong and are corrected above; none removed an option on its own.

**Measurement, re-run.** The blob rebuilt from `git archive 3760be8b` by
`chirality_blob_file "lib:prog" prog/compiler.prog` is byte-identical to the
reconcile run's; `python3 -I rc780/zero.py` under
`tools/contain/contain.sh -m 1024 -t 900` printed the same line in both modes
(1,951 defs, 1,875 referenced, 749 one-site, 1,126 multi-site, 0 and 0), peak
26 MB. `lib/` and `prog/` are unchanged from `3760be8b` to `e72d35b8`. What it
shows is narrow: `zero.py` counts every syntactic reference, erased ones
included (its header says `sites0` counts only references at a non-zero
scale; the code has no such count), so "graded above `q0` while unreferenced"
is 0 by construction, and the compiler's 85 `(0 ` binders are type parameters
plus three externs' `(0 n I64)` indices that the blob never calls, so no global
fills an erased value position there. The table argument of §1 carries the
claim, as §1 says.

**Probe: a global graded `q0` while a run-time reference remains.** Seven
programs through `bin/chirality-bin` under contain (session scratchpad
`chk780/probe/`), with a distinctive constant in `g` counted in each ELF:

| program | outcome |
|---|---|
| `g` passed at a `(0 f …)` domain and applied there | refused, `load: linear binder usage mismatch` |
| `g` called directly | compiles; the constant once |
| `g` defined and unreferenced | compiles; once, since no pass removes it |
| `g` passed at a live domain and unused | compiles; twice |
| `g` passed only at an erased domain of a global head | compiles; twice |
| `g` passed only at an erased domain of a local head | compiles, runs; twice |

So an erased binder cannot be applied at run time, and the kernel's source map
for `g` is `q0` in the last two rows while the emitted program carries the
dispatch copy closure conversion builds for a value reference. The peel drops
an erased argument only at a global or primitive head
(`lib/lowering/compile-front.chiral:154-161`, `tnc-keep` at `:174-181`), and
closure conversion runs before it. X12's mint packet has `closconv-sig` write
the map of every body it rewrites by the kernel's rules, so the grade summed
over the bodies that lower counts the dispatch call and `X15` keeps `g`. (d)
holds there because the grade it reads is that sum or its re-derivation on the
pool; a source map alone would drop a called function. It separates no option:
(b) zeroes the same erased reference.

**Revival attempts.**

- *(a), a constraint that does not say what the note claimed.* The note said
  `:781` left the count no reader. `X22` reads one entry against several and
  roots a function of more than six parameters at two sites (§0). That number
  is the return graph's in-degree, built by `X22` for its own rewrite, and
  under the corrected test of §2 it is structure. `X15` reads no count under
  its ruled admission (CI20, `.planning/DISPATCH-QUEUE.md:628`), and `:760`
  has the inliner read the grade. (a) stays out on `:760` and P6.
- *(a), (b), (e), a principle read too strongly.* P5 is about copies of one
  truth, and a site count is a different value. Struck from their rows; each
  falls on its other ground.
- *(c), P4's honest limit* (`PRINCIPLES.md:138-142`) leaves owed which
  sacrifice is taken when a conservative check misses safety. (c) is no
  conservative check missing a case: it refuses the shape linearity exists to
  admit, and it changes the factor `decision-graded-kernel` point 1 names.
  Stays out.
- *(e), the freeze.* The 2026-10-01 amendment widened the product because
  `E38` was unbuilt (`docs/decisions/decision-graded-kernel.md:119-125`), and
  `E38` is still unbuilt, so a seventh factor would also change no trusted
  structure. The width is `settled` at six, and reopening it is the author's;
  with P6 it stays out.
- *(f), a source whose assumption chirality refuses.* The note described
  `prune-fix` as reachability; it is a callee-blame cascade
  (`lib/lowering/compile-back.chiral:207-224`). (f) as a reachability pass the
  tree lacks still has a non-quantity decide `X15`'s drop, against `:760`'s
  "`X11` and `X15` read the grade". Stays out.
- *An option nobody listed.* An exact count in ℕ∞ as the usage factor breaks
  point 1's "the linear 0/1/w already present". Globals with no grade, the
  drop read off the pool alone, break `:760`'s "globals gain a checked usage
  grade". A byte-aware `X15` reading `n` (§5, §7) waits on `:691`, an
  unruled call, and is named as the re-open trigger.

**Citations checked.** `qtt.chiral:17-22`, `:24-29`, `:31-37`, `:40-45`;
`PRINCIPLES.md:24-30`, `:52-65`, `:77-91`, `:138-142`, `:155-158`,
`:222-224`; `decision-graded-kernel.md:39-49`, `:119-125`;
`enforcement-N30.md:110-113`, `:200`; `emitted-speed-arc.md:578`;
`DISPATCH-QUEUE.md:628`; `author-calls.md:691`, `:759`, `:760`, `:765`,
`:766`, `:781`; FD-199 §1, FD-200, FD-201, FD-204; MLTONCONTIFY:304, :313;
FLUETCONTIFY:125, :1393-1394, :2139; LINCOREPOPL:1051; X12 §4a, §5 questions
3, 4, 6, 11, §6, §7. All resolve. Wrong: `prune-fix` at `:218` as
reachability; MLton's inliner reading no count; the `x-epilogue` example of
X12's gate; "reachability catches it upstream, as today"; §2's test.
