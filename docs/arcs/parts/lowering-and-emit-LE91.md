---
row: lowering-and-emit/LE91
arc: lowering-and-emit
title: a placed seal block that is a lambda keeps its type as an annotation, and seal-erase turns the head it exposes into a let by E323's R1
kind: form
origin: new
req: 8
status: draft
updated: 2026-11-22
---

# lowering-and-emit/LE91: a call whose head is a bare lambda lowers as a let

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

Measured at HEAD `d1de68cc`, 2026-11-22. `git status --short lib/` was empty.
Every probe ran on `bin/chirality` through `tools/contain/contain.sh`, peak 21
MB. Sources and logs are in
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/le89-90/probes/`
(`r0` to `r7`) and archived in `records/probes/session-5ac3cc62-le89-90.tar.xz`.
The scaffold was written by hand: `pack.py --start` moves the roster row's state
in the arc file, which this run does not edit.

## 1. The obligation

A call whose head is a bare lambda, `((lam (x) b) a)`, lowers as the let it
means. `c9` (`tools/test/samples/e39/mods/e39-c09.chiral:8`) reaches lowering in
that shape after `seal-erase` and is refused when reached (`E323` audit probe
q1, `records/probes/session-5ac3cc62-e323-audit2.tar.xz`). It serves requirement
8 (`docs/arcs/lowering-and-emit-arc.md:245`) under the direction at the end of
the arc (`:736`).

## 2. What the tree holds

**Where a bare lambda head comes from.** The kernel cannot infer a lambda
(`jg-infer-lam`, `lib/typing/kernel.chiral:1065`), so a source program cannot
write one at a head: probe `r1`, `((lam (x) (+ x 1)) 41)`, is refused at load,
`cannot infer an un-annotated lambda`. The passes between load and lowering
make no other: `specialize-singletons` puts a global name, never a term, at a
head (`lib/lowering/upper/specialize-singleton.chiral:120-130`), and `E323`'s
`etd-app` and `E387`'s `lam-lift` are unbuilt and leave none by design. The one
producer is `seal-erase`, which
replaces `(seal A rho (lam (s u) body))` by `body`
(`lib/lowering/upper/seal-erase.chiral:4-10`). When the seal call is itself
applied and `body` is a lambda, the walk leaves `((lam (x) …) n)`: it rewrites
children first and puts the placement in place of the inner call
(`sle-rw`'s `t-app` arm, `:139`). `A`, the block's result type, is in the seal
call and is gone after placement.

**What the tree already has for a head redex.** `E323` (`LE57`, SPEC audited)
builds `etd-app`, whose R1 rewrites `((the (Pi q A R) (lam e)) a …)` to
`(let q (the A a) ((the R e) …))` and whose R2 pushes variable arguments into a
let head (`docs/arcs/parts/lowering-and-emit-LE57.md:185-190`). R1' rewrites a
bare lambda head only at a known quantity, which nothing supplies (E323 SPEC,
`docs/elements/specs/E323-every-def-lowers-at-types-SPEC.md:170-173`). `E323`
runs before `seal-erase` (`:299-303`, moved there by `records/lowering-and-emit.md`
LE-36), so it never sees a head `seal-erase` exposes. `E387`'s `lam-lift`
leaves a literal at a head alone (`lowering-and-emit-LE82.md` §5 step 5).

**Probes**, today's binary:

| probe | form | result |
|---|---|---|
| `r0` | q1 verbatim: `c9` reached from `compile-main` | `compile-main <- c9: extern does not lower: higher-order application` |
| `r1` | a bare lambda head in source | `load: cannot infer an un-annotated lambda` |
| `r2` | `((the (-> I64 I64) (lam (x) (+ x 1))) 41)` in source | `higher-order application` (`E323`'s R1 site) |
| `r3` | `c9` written as `(let (x n) (+ x 1))` | exit 42 |
| `r4` | `r0` with the block's lambda written `(the (=> I64 I64) (lam …))` inside the block | `load: type mismatch` |
| `r5` | a two-binder block result applied at both, `(… n m)` | `higher-order application` |
| `r6` | a two-binder block result applied at one, passed on | `higher-order application` |
| `r7` | a block result at `(=>1 (1 l Lin) I64)`, applied to `(lin n)` | `higher-order application` |
| `r6s` | `r6` as R1 leaves it: `(ap1 (let (x n) (the (=> I64 I64) (lam (y) (+ x y)))))` (DESIGN audit) | exit 42 |
| `r7s` | `r7` as R1 leaves it: `(let (1 l (the Lin (lin n))) (case l …))` (DESIGN audit) | exit 42 |

`r3` is the let the redex means. `r2` shows the annotated form is `E323`'s.
`r4` shows the annotation cannot be written in source inside the block: the
kernel refuses that spelling, so the shape places the seal call's own `A` term
after the check, where nothing re-judges `seal-erase`'s output (E323 SPEC
`:299-303`). `r6s` and `r7s` show R1's output lowers today: a let over an
annotated literal passed on, and a quantity-1 let of a linear value. The
audit's probes are in
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/le89-91-audit/probes/`.

**The census.** `c9` sits in a module no root's entry reaches
(`e39-c09.chiral:2-4`; Phase 58 compiles it, `prog/gate-effect-row.chiral:234`),
and the census still carries it: its probe lowers every peeled global of the
round, reached or not, and reads `LOWER c9 | higher-order application` in P over
`tools/test/samples/e39/c09_seal_pure.prog`, a root that emits, and in M over
`tools/test/samples/e39/mods/e39-c09.chiral`, on the base side and on `E384`'s
alike (`e384-work/census.log:69`, `:313`, `:890`, `:900` in
`records/probes/session-5ac3cc62-e384-build.tar.xz`). Both classifiers file a
`higher-order application` record no special rule names as C6a by its reason
text (`e384-work/classify.py:22-25`), so the record counted under C6a and the
inventory's C6a and C7 lists name no `c9` (`INVENTORY.md:65`, `:68`). `r0` shows
the refusal at a reached def; the census record is the unreached one.
⚑ *This paragraph said the inventory puts `c9` in no record and the refusal
appears only when the def is reached. `E384`'s census reads a `c9` record in both
populations (`docs/arcs/parts/lowering-and-emit-LE95.md` §2, §3), 2026-11-22.*

**The ledger rung.** `E258` built; `E323` design, SPEC audited
(`docs/elements/ledger.md:576`); `LE86` designed, unminted, and edits
`seal-erase.chiral` (`docs/arcs/parts/lowering-and-emit-LE86.md` §6).

### Prior art

GHC's CorePrep beta-reduces a lambda argument of `runRW#`, so no redex is left
at a head (GHCCOREPREP:1101-1113, FD-143, as `LE86` quotes it,
`lowering-and-emit-LE86.md:136-138`). Queries run over `records/findings.md`
for `beta`, `redex`: no row beyond FD-143.

## 3. The delta

`seal-erase` drops `A` at the placement and builds a redex nothing rewrites. The
rule that would rewrite it (R1) exists in `E323` and needs the head annotated.
Nothing else: the let lowers (`r3`).

## 4. The shapes

- **Shape R: `seal-erase` keeps `A` and applies R1 where it placed.** A placed
  `body` that is a lambda is placed as `(the A body)`; where that node heads an
  application, `seal-erase` calls `E323`'s `etd-app` on it, so R1 makes the let
  and R2 pushes each further variable argument into it. Costs: about 10 lines in
  `seal-erase.chiral`; waits on `E323`. Forbids nothing.
- **Shape L: a head-redex arm in the lowering.** `expr-app`'s `_` arm
  (`lower.chiral:336`) lowers an `lc-lam` head as a let. `LCore`'s lambda carries
  no quantity, so an erased argument, a type term, is lowered as a value and
  fails. Costs: a second redex rule, beside `E323`'s, without the quantity.
- **Shape P: a second `etd-app` pass after `seal-erase`.** Needs `A` kept as
  well, and walks every body again to find heads one pass made.

`seal-erase` is the only producer and the only holder of `A`, so the seat is
forced and the rule is `E323`'s; L is unsound at an erased argument and P does
R's work with a second walk. The tree settles the shape.

## 5. The call

**Shape R, `direct`.** In `seal`'s placement, `sle-block`, a placed body that is
a lambda is wrapped `(t-ann body A)`, `A` the seal call's type argument, which
`sle-redex` holds as `ty` and now passes to `sle-block`
(`seal-erase.chiral:104-124`). `sle-exit` is untouched: the three buffer arms
place a body of buffer type under an exit primitive, so no lambda is placed
there, and for `seal-bytes` and `seal-harr` the node at `ty`'s position is `n`,
not a type (`:85-91`). In `sle-rw`'s `t-app` arm, after the children are
rewritten, an application whose head is an annotated lambda, or a let whose
body is one under any number of lets, is handed to `etd-app`. The walk rewrites
children first, so a spine meets the arm one argument at a time: the first
argument meets the annotated lambda and R1 makes a let, and each further
argument meets that let and R2 pushes it in, where R1 applies again (`r5`).
`E323` fires R2 only inside an R1 rewrite (E323 SPEC `:512-513`), so a let over
an annotated lambda that the source wrote at a head also reaches this arm and is
normalised the same way; `expr-app` refuses any let head today as
`higher-order application` (`lower.chiral:214`, `:336`), so no program that
lowers today moves. Over a block whose body is not
a lambda nothing changes. An annotation has no run-time
meaning (`expr`'s `lc-ann` arm, `lower.chiral:305`), and a placed lambda that
is not at a head, as in `e258/k2_closure_leaves`, now carries its arrow, which
the closure pass reads as it reads any annotated literal.

| # | decision | disposition | basis |
|---|---|---|---|
| 1 | the shape | RESOLVED: R, `direct` | §4: one producer, one holder of `A`, `E323`'s R1 |
| 2 | the quantity of each let | RESOLVED: R1 reads it off `A`'s Pi | `LE57.md:185-190` |
| 3 | a non-variable argument past the first binder | DEFERRED to `E323`'s surviving refusal | E323 SPEC `:60-62`, the let-headed call over a non-variable argument |
| 4 | `A`'s scope | RESOLVED: closed under the placement as `body` is | `seal-erase` shifts `body` down by two (`:8-10`); `A` sits outside `s` and `u` and needs no shift |

No NEEDS-AUTHOR.

### Order

- **`E323`** first: R calls its `etd-app`. Until it lands, `c9` keeps today's
  refusal.
- **`LE86`**: same file, `seal-erase.chiral`; build after it, one at a time.
  `LE86`'s look-through of `t-ann` on the block (its decision 3) and this row's
  annotation on the placed body do not meet: one reads the block, the other
  wraps the result.
- **`E387`**, **`E384`**, **`E388`**: no shared file. `LE89` and `LE90`: no
  shared mechanism; this row belongs in neither.
- **`E367`**: if its ledger 1 lands before this row builds, it carries `c9` in
  both roots, `c09_seal_pure.prog` in P and `mods/e39-c09.chiral` in M, owned by
  this row. ⚑ *This read "no ledger 1 entry, since `c9` is reached by no root";
  the census records unreached globals (§2, The census), 2026-11-22.*

## 6. The mint packet

- **Elements:** one.
- **Mode:** `direct`, no SPEC (`docs/definitions/working-discipline.md:168-171`:
  where §4 finds the shape forced, the row *"mints and goes to implement with no
  SPEC"*). `PRB-233` (`records/lenses/problems.md:3074`) records two other
  documents reading `direct` otherwise; `LE74` minted `E375` under this
  meaning.
- **Band:** `UNASSIGNED`.
- **Catalog row:**
  `| E<NN> | **A head seal-erase exposes lowers as a let**: seal-erase's seal arm places a block body that is a lambda under its seal's result type, (the A body), and hands an application headed by it, or by a let over it, to E323's etd-app, so R1 binds each argument by a let at A's quantity and R2 carries each further variable argument in; a non-lambda body, and the three buffer arms, are placed as before | law | GHC CorePrep beta-reduces a lambda argument of runRW# (GHCCOREPREP:1101-1113, FD-143) | IMPL | requirement 8 under the 2026-11-22 direction: c9 after seal-erase (E323 audit probe q1). Designed by lowering-and-emit/LE91 | SH |`
- **Ledger row:**
  `| E<NN> | seal | design | A head seal-erase exposes lowers as a let: sle-block wraps a lambda body in (t-ann body A), A passed from sle-redex; sle-rw's t-app arm hands an annotated-lambda head, or a let over one, to etd-app; sle-exit unchanged. Check: fixtures r0 (c9 reached, exit 42), r5 (two binders applied at both, exit 42), r6 (one of two applied, passed on, exit 42), r7 (a linear binder, exit 42); the census probe (skip-census.prog, e384-work/ in records/probes/session-5ac3cc62-e384-build.tar.xz) over tools/test/samples/e39/c09_seal_pure.prog and tools/test/samples/e39/mods/e39-c09.chiral reads no c9 line, where the base reads a LOWER c9 line at higher-order application in both (r0 shows c9 lowers when reached, the census record is the unreached def); every Phase 60 root and e258/k2 byte-identical to the base compiler's output, or their bytes read and the move stated; mutants: no annotation leaves r0 refused at higher-order application, a let head not handed on leaves r5 refused; the BUILD RULE at C1 == C2. Blocking condition: E323 built; after LE86's build | lowering-and-emit/LE91, E323, E258, LE86 | SH |`
- **Size:** about 10 lines in `lib/lowering/upper/seal-erase.chiral` and its
  import of `E323`'s module; gate about 40, four fixtures and one census line
  over the two `c9` roots. Basis:
  `seal-erase.chiral:36-44`, `:92-139`.
- **Blocking condition:** `E323` built.
- **Related:** [[arcs/parts/lowering-and-emit-LE57]],
  [[arcs/parts/lowering-and-emit-LE86]], [[arcs/parts/memory-discipline-M9]].
