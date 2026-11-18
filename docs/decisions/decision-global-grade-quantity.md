---
node: decision-global-grade-quantity
layer: decision
related: [records/author-calls, records/findings, emitted-speed-X12, emitted-speed-X22, arcs/emitted-speed-arc, decisions/decision-graded-kernel, enforcement-N30]
status: draft
updated: 2026-11-18
---

# Decision: a global's grade is the kernel's usage, the one source, and `X15` reads only whether it is zero

Derived 2026-11-18 under `.planning/protocol/reconcile.md`, verdict `DISSOLVED`,
for `records/author-calls.md:780`, opened 2026-11-18 from the DESIGN audit of
`emitted-speed/X12`, FLAG 1 (`docs/arcs/parts/emitted-speed-X12.md` §7, §5
question 11). The adversarial check the protocol requires is the next serial
dispatch and has not run; the note reads `draft` until it does. The author keeps
a veto.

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
  quantity.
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
| (f) | `X15` reads no usage at all; a callee left unreferenced is removed by reachability, as `prune-fix` does (`lib/lowering/compile-back.chiral:218`). Unlisted |

(a) as written loses its consumer with `X11`: its second count served the one
reader that needed "exactly one". What remains of (a) once that count has no
reader is (d). Each option is a complete answer, so none is refused at step 1.

## 1. What `X15` reads, and the measurement

**Zero agrees under both quantities, by the tables.** `qadd` is `q0` only when
both sides are `q0` (`qtt.chiral:17-22`), `qmul` is `q0` only when a factor is
`q0` (`:24-29`), and `qjoin` is `q0` only when both arms are `q0` (`:32-37`). So
the kernel's charge for a global is `q0` exactly when every reference sits under
a quantity-0 factor, which is the definition of an erased position, and (b)'s
site count is zero exactly then too. The two quantities differ only between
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
answers how often a name is used, the fact the grade already answers, under a
different rule for alternatives (sum across arms where the kernel joins). It is
the object GHC's occurrence analyser computes afresh and leaves unchecked,
`FD-199` §1, which the ruling at `:760` set aside, and which X12's own Shape P
names as the separate count (`docs/arcs/parts/emitted-speed-X12.md` §4a). So a
site count is a second source of usage. The test that separates the two: a
fact the grade can express, recounted under another rule, is a second source;
a fact the grade cannot express is structure.

## 3. The principle test

- **P5, single source where provable** (`PRINCIPLES.md:155-158`). The grade is
  derived by the kernel and re-derived on the TAL after every pass (`:760`), so
  it is the provable case, where one source is right. (a) and (e) keep two
  accounts of usage in that region. (b) keeps two judgements in the kernel, the
  usage it checks and the count it grades with. (d) and (f) keep one. (c)
  keeps one.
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
  text, and the ruled row's "the inliner reads it". (f) has a non-quantity
  decide `X15`'s keep or drop and falls. Reachability pruning stays what it is
  today, whole-program dead-code removal upstream of the inliner; (d) leaves it
  in place.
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
  needed "one site" is subsumed by structure. MLton's inliner, which copies, is
  bounded by size (FLUETCONTIFY:2139) and reads no count.
- **Linear Core** (`FD-200`, LINCOREPOPL:1051). Duplication is safe while no
  expression with free linear variables is substituted at several occurrences,
  and the re-check of use counts on the output is what holds it. A closed
  global body meets the condition; the re-check `:760` directs re-derives the
  grade (d) reads.

No verdict here leans on a source no `FD` row pins.

## 6. The verdict

**`DISSOLVED` to (d).** A global's grade is the kernel's usage, scaled and
joined by the kernel's own rules, and it is the only usage source. `X15` reads
whether the grade re-derived after its rewrite is `q0`, and drops the callee
then; its admission reads the cost grade alone.

| option | removed by |
|---|---|
| (a) | `:781` removes its second count's reader; the rest is (d); the second count is refused by `:760` and P5 |
| (b) | P6 (no reader of what it adds, §1); P5 (two judgements); `decision-graded-kernel` point 1 and `:759`'s join |
| (c) | P4 (refuses the linear programs linearity admits); `decision-graded-kernel` point 1 |
| (e) | `decision-graded-kernel`'s frozen width; P6; P5 |
| (f) | `:760` option (b), quantities decide inlining |

## 7. What it leaves open

- **X12's re-audit carries the consequences.** X12 §6's gate prints each
  kernel grade "beside the pool's `i-call` count per name, each kernel grade
  fitting its pool count under `qfits`"; under (d) a global the kernel joins to
  `q1` across three arms (`x-epilogue`, X12 §7) has a pool count of three, so
  that clause refuses a correct grade. The comparison that fits (d) is the
  kernel's grade against question 6's re-derivation on the TAL, with the pool
  count compared on zero alone. Question 3's "`q1` admits `X11`'s splice" and
  question 4's `X11` clause lose their subject at `:781`, and question 4's
  `X15` write under (d) is the copied body's map scaled by the site's quantity,
  `uscale`, for the re-audit to state. None of this is written into X12 here.
- **X12's FLAG 2**, R1's missing roster row, is untouched.
- **`:691`, code bytes in the cost model**, is open. Should it add bytes, a
  byte budget is per site too, plus the callee's bytes saved when its grade
  falls to `q0`; it still reads no count.
- **A dead recursive group** keeps a non-zero grade from its own references;
  reachability catches it upstream, as today.
- **The kernel's conservatism**, 704 of 746 one-site globals graded `qw` in
  X12's approximation, costs `X15` nothing and no other reader reads it; should
  a later pass want `q1` against `qw` on a global, it re-opens this question
  with that reader named.
