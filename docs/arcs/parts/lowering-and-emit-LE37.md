---
row: lowering-and-emit/LE37
arc: lowering-and-emit
title: no variable read in lowering lands past its frame; an out-of-range index stops the compile and names the def
kind: law
origin: connect
req: 8, 1
status: draft
updated: 2026-11-07
---

# lowering-and-emit/LE37: no variable read in lowering lands past its frame

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** every def body that reaches lowering is closed, and lowering
  reads every variable inside the frame it built. A body holding an `nc-var`
  whose index reaches past its binders stops the compile with a refusal naming
  the def, the index and the frame, whether or not the entry reaches the def.
  Lowering's own environment read answers nothing for a position past its end.
  A phase asserts both, and Phase 60's MS2 pin reads the refusals.
- **Boundary:** an index that lands inside the frame on the wrong binder is a
  closed, wrong term. No scope check sees it, and §5 question 4 names its
  instrument.
- **Serves:** requirement 8 of [[arcs/lowering-and-emit-arc]], "Every def that
  loads lowers, or the refusal names why" (`docs/arcs/lowering-and-emit-arc.md:245`),
  the row's own `req` cell at `:671`. Today such a def neither lowers correctly
  nor is refused. Requirement 1 (`:179`) is served by the assertion's phase.
- **Goal:** [[goals/enforcement]] condition 2, "Every refusal speaks a judgment
  with evidence" (`docs/goals/enforcement.md:40`), through requirement 8. The
  defect is the claim PRB-141 states, "A compiled program computes what its
  checked source means, or the compile stops" (`records/lenses/problems.md:1981`).

## 2. What the tree holds

- **Bank:** [[banks/verification]] places the instrument for lowering's
  behaviour at the upper-to-tal row, `interp` against `tal-eval`, unbuilt as
  `E169` (`docs/banks/verification.md:484`), and its Shard 2 holds
  `preserve-check` to types (`:126`). [[bug-classes]]'s miscompilation row says
  the class through typed assembly (`docs/definitions/bug-classes.md:94`). A
  type check passes an index that lands on another `I64` binder. No bank holds a
  lowering IR's scope invariant.
- **Position sweep:** not run. The index here is the compiler's own binder
  index into the environment one compile builds and reads, and no program
  supplies it. [[banks/attack-position]] Shard 6 is a program's table
  (`docs/banks/attack-position.md:131-134`), unswept.

Every `lib/`, `prog/` and `tools/` file cited below carries no working-tree edit
at HEAD `71b99adc`, checked by `git status --short` on each.

| what exists | where | rung | reached by |
|---|---|---|---|
| the kernel's refusal of an index outside its context: `ctx-lookup` answers `jg-var-range` when `in-range` fails | `lib/typing/kernel.chiral:648-652`, called from `infer`'s `t-var` arm at `:941` | ENFORCED at load | every def the kernel checks |
| the front's de Bruijn variable carried across unchanged: `(t-var i)` becomes `(nc-var i)` | `lib/lowering/compile-front.chiral:148` | IMPLEMENTED | `term->ncore`, every def |
| the bridge carrying it again: `(nc-var i)` becomes `(lc-var i)` | `lib/lowering/compile-back.chiral:41` | IMPLEMENTED | `ncore->core`, called per def at `:267` and per dispatcher arm probe at `:392` |
| the read: `lc-var` looks its index up with `env-get` and answers `er-skip "unbound var"` on `none` | `lib/lowering/upper/lower.chiral:286` | IMPLEMENTED | every variable occurrence |
| `env-get` maps index `ix` to list position `len - 1 - ix` | `lower.chiral:198` | IMPLEMENTED | `:286` alone |
| `lnth` answers the head for every position `<= 0`, so a position below zero, an index at or past the frame, reads the outermost binder | `lower.chiral:154`, the `(<=i i 0)` test | **the defect** | `env-get` alone, by grep over `lib/` and `prog/` |
| the frame: `build-binders` places one register per parameter and per erased position, `total` of them, and a defensive arm that skips a position when the parameter list runs out | `lower.chiral:447-460`, the arm at `:457`; `compile-fn` `:462-470` | IMPLEMENTED | every def |
| the frame's growth: `lc-let` appends one binder (`:303-307`); a lambda inside a body is refused, `"lambda stays upper"` (`:298`); a body with fewer than `total` lambdas is refused, `"body is not a lambda chain"` (`:467`) | `lower.chiral` | IMPLEMENTED | every def |
| lowering's stated policy: "Ineligibility is a low-skip VALUE, not a raise" | `lower.chiral:112-113` | IMPLEMENTED | every skip |
| a skip is non-fatal: the def is dropped and recorded as `sk-extern`, and "a reachable skipped def surfaces as a missing label at emit" | `compile-back.chiral:268-274` | IMPLEMENTED | `lower-pool` |
| the skip list read as decisions: `prune-fix` drops callers of a dropped def (`:152-154`), and `back-program-x` probes dispatcher arms when a dispatcher carries a skip (`:436-437`) | `compile-back.chiral` | IMPLEMENTED | `compile-all.chiral:39`, every compile |
| a failed back half stops the compile: `br-err` becomes `ca-err` | `lib/lowering/compile-all.chiral:41` | IMPLEMENTED | every compile |
| a walk over every def's `NCore` body already run once per compile, the literal collector | `compile-back.chiral:103-115`, `program-lits` `:131` | IMPLEMENTED | `back-program`, `back-program-x` |
| the rewrite that found it: `sle-var` shifts an index above `d + 1` down by two | `lib/lowering/upper/seal-erase.chiral:38-44`, the shift at `:43` | IMPLEMENTED | E258's erasing pass |
| MS2, the shift removed, built as a mutant compiler | `tools/test/seal.sh:106` | ENFORCED, Phase 60 | the suite |
| MS2's pinned red set, `"K3 K4 K6a "`, and the note that "Lowering does not refuse an index out of range" | `prog/gate-seal.chiral:270`, `:260-264` | ENFORCED | Phase 60 |

**Probes, run 2026-11-07 at `71b99adc`.** Four compilers built in the session
scratchpad from `prog/compiler.prog` by `bin/chirality-bin` (sha256 prefix
`17a6769dc042`): **base** from the working tree's `lib/`; **ms2** with
`seal-erase.chiral:43` edited as `seal.sh:106` edits it; **fix** with
`lower.chiral:154` answering `none` for a position below zero; **ms2fix** with
both edits. The working tree's `lib/` carries other sessions' edits in files
this row does not cite (`lib/lowering/tal/sys.chiral`, `target-linux.manifest`,
`lib/runtime/proc.chiral` among them), so base is 2,007,416 B and differs from
`bin/chirality-bin`. Each fixture is `tools/test/samples/e258/` resolved over
`lib/`, run with `ulimit -s unlimited`.

| fixture | expects | base | ms2 | fix | ms2fix |
|---|---|---|---|---|---|
| K1 `k1_pure_caller` | 7 | 7 | 7 | 7 | refused: `compile-main <- f: extern does not lower: unbound var` |
| K3 `k3_outer_binders` | 33 | 33 | **30** | 33 | refused: `<- k3: … unbound var` |
| K4 `k4_linear` | 5 | 5 | **segfault, 139** | 5 | refused: `<- k4: … unbound var` |
| K5a `k5_top_eff` | 5 | 5 | 5 | 5 | refused: `<- k5: … unbound var` |
| K6a `k6_nested` | 6 | 6 | refused: `k6 does not lower: body: Unit` | 6 | the same refusal |
| U1, K1 with `compile-main` returning 9 and `f` unreached | 9 | 9 | 9 | 9 | 9, no refusal and no stderr |

PRB-141 is reproduced. Read off the frames: in K1, `n` sits at index 2 inside
the block and the erased frame holds one binder, so `env-get` asks position -2
and `lnth` answers `n`, the binder the block meant, which is why K1 and K5a run
to their own values. In K3 the frame is `n`, `m`, `c`; unshifted, `c` reads
index 2, inside the frame, and lands on `n`, while `m` and `n` read 3 and 4 and
clamp onto `n`: 10 + 10 + 10 = 30. In K4 `l` reads index 2 in a two-binder frame
and clamps onto `n`, an `I64` 0 cased on as a box: signal 11.

Under the read fix alone, K1, K3, K4 and K5a stop, and the message names the
case as an extern, the label `sk-extern` gives every skip
(`compile-back.chiral:274`). U1 compiles and runs with the faulty def dropped
and nothing said. The fix compiler compiles the base compiler blob to output
`cmp` identical to base's, so no def in the compiler's own blob lowers through
the clamp.

**Drift found, reported and left.** PRB-141 says K1 and K5a "run to wrong
values" (`records/lenses/problems.md:1982`); measured, they run to their right
values by the clamp, as `prog/gate-seal.chiral:260-262` says. The wrong value is
K3's 30 and the crash is K4's.

**Prior art.** GHC states the property as a lint invariant between passes.
STG Lint's first: GHCSTGLINT:6 "- Variables should be defined before used.",
checked at GHCSTGLINT:583-589 by `checkInScope`, which reports a local `"is out
of scope"`; Core Lint's `lintVarOcc` fails on an occurrence missing from its
environment (GHCCORELINT:3470-3477). Both are behind flags, GHCDEBUGFLAGS:1095-1096
"Turn on heavyweight intra-pass sanity-checking within GHC, at Core" level, "(It
checks GHC's sanity, not yours.)" All three pins are FD-16's
(`records/findings.md:161-166`), which also records that GHC's `CoreToStg` has
no skip outcome (`:165`). The shape of `lnth`'s clamp is CWE 129's, an index
"incorrectly" validated so that it lands on a valid position
(`CVCWECSV:112`). No pin states a lint that runs on every compile by default;
GHC's is opt-in.

## 3. The delta

The read, the refusal value and the stop all exist: `env-get` has a `none` arm
(`lower.chiral:286`), and `br-err` stops a compile (`compile-all.chiral:41`).
What is missing:

1. `lnth` answering `none` for a position below zero, so the read refuses in
   place of clamping (`lower.chiral:154`);
2. a check, before any def is lowered, that every def body is closed, answering
   `br-err` with the def, the index and the frame, so a fault stops the compile
   whether or not the entry reaches it (U1) and never enters the skip list that
   `prune-fix` and `back-program-x` read as decisions;
3. the assertion: a closed and an unclosed body through the shipping entry,
   both halves of the read, a mutant per half, and Phase 60's MS2 pin moved to
   the refusals it will observe.

**Verdict:** a real delta, one line at the read and one walk at the back entry.

## 4. The shapes

### Shape A: the read refuses, through the skip
- **Form:** `lnth` answers `none` below zero. The out-of-range read takes the
  existing `er-skip "unbound var"`.
- **Costs:** one line. Measured above: K1, K3, K4 and K5a stop under MS2, and
  the compiler blob emits unchanged.
- **Forbids:** a reached def running past its frame. Admits U1: an unreached
  faulty def is dropped in silence. The fault rides the skip list as an
  `sk-extern` record, which `prune-fix` and `back-program-x`'s dispatcher probe
  consume as decisions (`compile-back.chiral:152-154`, `:436-437`).

### Shape B: the read refuses, as a fault value through lowering
- **Form:** Shape A, plus a fault arm in each of lowering's seven result sums,
  `ExprR`, `TailR`, `EA`, `TB`, `TD`, `BO` and `LowE` (`lower.chiral:125-131`),
  carried to `lower-pool`, which answers `br-err`.
- **Costs:** seven declarations and a pass-through at every site that cases on
  one of them, 18 by grep for the `((er-skip r)`, `((tr-skip r)`, `((ea-skip r)`,
  `((tb-skip r)`, `((td-skip r)` and `((bo-skip r)` arms in `lower.chiral`, and `lower-pool`'s return type, which
  `back-program-x` destructures.
- **Forbids:** every out-of-range read, at the read, reached or not.

### Shape C: a closedness check at the back entry, with the read refusing
- **Form:** a walk over each `NDef` body counting binders the way lowering binds
  them: one per `nc-lam` (`strip-lams` takes the parameters' lambdas,
  `lower.chiral:218`), one per `nc-let`, `nvars` per `narm`
  (`lib/lowering/lowspec.chiral:45`, `:50`). The first `nc-var` at index `>=`
  depth answers its def, index and depth. `back-program` and `back-program-x`
  run it before `lower-pool` and answer `br-err "lowering: <def> reads variable
  <i> past its frame of <d>"`. `lnth` refuses below zero as in Shape A, for the
  frames lowering builds itself.
- **Costs:** about 25 lines beside `clits-nc` (`compile-back.chiral:103-115`),
  whose walk has the same shape, two call sites, and one line in `lower.chiral`.
  One more walk over every body per compile.
- **Forbids:** every out-of-range index any front rewrite produces, before any
  def is lowered and whatever the entry reaches. A frame lowering builds wrongly
  itself, through `build-binders`' defensive arm (`lower.chiral:457`), is held
  by the read, as a skip.

### Shape D: a closedness check at the front, on `Term`
- **Form:** after `seal-erase` and `closconv-sig` in `compile-front.chiral`,
  each def's `Term` is checked closed before `term->ncore`.
- **Costs:** a walk over `Term`, whose binder forms include `t-pi`'s seat and
  codomain (`seal-erase.chiral:50`), wider than `NCore`'s three.
- **Forbids:** an out-of-range index from the two named rewrites. Admits one
  that `term->ncore` or anything after it produces, and leaves the read
  clamping.

**The tree does not settle the shape.** The four differ in what they refuse,
where, and whether reachability decides it.

## 5. The call

- **Chosen:** Shape C. The check sits at the boundary lowering consumes, so it
  covers every producer upstream, `seal-erase`, closure conversion and
  `term->ncore`, which Shape D does not. It answers `br-err`, so U1 stops and
  no fault enters the skip list that prune and closure admission read, which
  Shape A does not. It reads de Bruijn closedness, a property of `NCore` alone,
  so it states no second copy of lowering's frame, and it costs one walk where
  Shape B threads a new arm through seven sums. The read fix rides with it,
  since the check sees `NCore` and the read sees the frame lowering builds.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Carrier: the read through the skip, a fault value through lowering, a check at the back entry, or a check at the front | RESOLVED: Shape C | §4. U1 separates A from C, the `term->ncore` producer separates D, the seven sums price B |
| 2 | Fatal or a skip | RESOLVED: fatal, `br-err` | the roster cell asks that "the compile should stop" (`docs/arcs/lowering-and-emit-arc.md:671`), and PRB-141's claim allows a wrong program no other outcome (`records/lenses/problems.md:1981`). The skip is lowering's form for a def outside the lowerable fragment (`lower.chiral:112-113`); the kernel refused any index outside its context (`lib/typing/kernel.chiral:648-652`), so an unclosed body is the compiler's fault, and a value carries it as LE36 carried its duplicate (`docs/arcs/parts/lowering-and-emit-LE36.md` §5) |
| 3 | The read fix kept beside the check | RESOLVED: kept, one element | the check reads `NCore`; the read reads the frame `build-binders` builds, which can fall short at `lower.chiral:457`. Both state one law, and the read without the clamp costs one line |
| 4 | An index that lands inside the frame on the wrong binder, K3's `c` | DEFERRED to `lowering-and-emit/LE20` | a closed wrong term passes any scope check and any type check where the binders share a type; `LE20` half (a) runs the upper term and the lowered tal and compares the values (`docs/arcs/lowering-and-emit-arc.md`, roster `LE20`). Phase 60's MS2 still reads K3 |
| 5 | The read's skip printed as `extern does not lower: unbound var` | DEFERRED to `lowering-and-emit/LE7` | `lower-pool` labels every lowering skip `sk-extern` (`compile-back.chiral:274`) and the expression-level reason is a string (`lower.chiral:125`); typing it is `LE7`'s wanted. Under Shape C the read's skip fires only on a frame lowering built wrongly |
| 6 | Phase 60's MS2 pin | RESOLVED: carried here | under the read fix MS2 refuses K1, K3, K4 and K5a, measured above; the check refuses the same four at `br-err`. The pin at `prog/gate-seal.chiral:270` becomes `"K1 K3 K4 K5a K6a "` and its note at `:260-264` is rewritten, or Phase 60 reddens on this element's build |
| 7 | PRB-141's "run to wrong values" | reported | §2's drift paragraph; the problem row is the session's to correct |

## 6. The mint packet

- **Elements:** one. The check and the read constrain each other: the check
  alone leaves lowering's own frames clamping, and the read alone is Shape A.
- **Band:** `UNASSIGNED`. The arc reserves no block
  (`docs/arcs/lowering-and-emit-arc.md`, *reserved element block: none*).
- **Catalog row:**
  `| E<NN> | **No variable read in lowering lands past its frame**: before any def lowers, `back-program` and `back-program-x` check every def's `NCore` body closed, counting a binder per `nc-lam` and `nc-let` and `nvars` per arm, and the first `nc-var` at or past its depth answers `br-err "lowering: <def> reads variable <i> past its frame of <d>"`, reached or not; `lnth` answers `none` below zero, so `env-get` refuses a position past the frame lowering built where it clamped onto the outermost binder. Refuses PRB-141 (E258's MS2: K3 ran to 30, K4 to signal 11) | Design. lib/lowering/compile-back.chiral back-program, back-program-x and the check; lib/lowering/upper/lower.chiral lnth; prog/gate-seal.chiral MS2 pin | `lowering-and-emit/LE37`, requirement 8; PRB-141; GHC STG Lint "Variables should be defined before used" (GHCSTGLINT:6) via FD-16 | SH |`
- **Ledger row:**
  `| E<NN> | compile-back | design | **Every body closed before it lowers, and no read past the frame.** A walk beside clits-nc answers the first nc-var at index >= depth with its def; back-program and back-program-x answer br-err naming def, index and depth before lower-pool; lnth answers none below zero. Check: an in-process judge through back-program-x, R1 a one-parameter def whose body reads (nc-var 1) refused with the needle and the def's name, R2 the same def unreached beside a closed compile-main refused, C1 the def reading (nc-var 0) lowering, R3 compile-fn on (lc-lam (lc-var 1)) under one binder answering le-skip "unbound var", C2 (lc-var 0) answering le-ok; two mutants with their pinned red sets, the check's call removed from back-program-x (R1, R2 accepted) and lnth's (<=i i 0) restored (R3 answers le-ok); Phase 60's MS2 pin moved to "K1 K3 K4 K5a K6a "; PRB-141's evidence repointed; BUILD RULE C1 == C2 | lowering-and-emit/LE37, PRB-141 | SH |`
- **Size:** about 6 files and 130 lines. `compile-back.chiral`: the walk at
  about 25 by `clits-nc`'s 13 lines plus the depth and the answer, two call
  sites at about 4 each. `lower.chiral:154`, 1. `gate-seal.chiral`, the pin and
  its note, about 6. The judge root building `NDef`s and calling
  `back-program-x` and `compile-fn`, about 60, by `prog/e259-region-buffer.prog`,
  which calls `back-program` in process (`:150`); its script and `run_phase`
  line, about 30. No emitted byte moves for a closed program: the fix compiler's
  output on the compiler blob was `cmp` identical to base's, and the check adds
  no instruction to what lowers. Basis: the spans read in §2.
- **Related:** [[arcs/lowering-and-emit-arc]], `lowering-and-emit/LE7` (`E97`),
  `lowering-and-emit/LE20` (`E169`), `memory-discipline/M9` (`E258`),
  `records/lenses/problems.md` PRB-141, `records/memory-discipline.md` MD-11,
  [[records/findings]] FD-16.

### Needed and unrostered

| what | why this row needs it | where it would go |
|---|---|---|
| PRB-141's measured line corrected | it says K1 and K5a run to wrong values; they run to their own values by the clamp, and K3 and K4 are the wrong value and the crash | PRB-141's next check |
| the census over the corpus with the check in place | the compiler blob is measured unchanged under the read fix; the 283 census roots MD-11 counts are not, and a root whose body the check refuses would be a front defect found | the SPEC's step 0, before the build |
