---
row: lowering-and-emit/LE73
arc: lowering-and-emit
title: the singleton prune keeps a global its returned Sig still names, in a type seat or a declared type as in a body, so no check after the pass meets an unknown global
kind: law
origin: new
req: 8
status: draft
updated: 2026-11-19
---

# lowering-and-emit/LE73: the singleton prune keeps a global referenced only from a type seat

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

Measured at HEAD `5bc06306`, 2026-11-19. No file this design cites under `lib/`
differs from HEAD (`git status`). One probe was compiled, through
`tools/contain/contain.sh`, against `bin/chirality-bin` (sha256 prefix
`68a8914b97e42fdf`); its source is reproduced in §2.

## 1. The obligation

- **The row:** after `specialize-singletons` runs, every `t-global` that any
  term of the returned `Sig` holds names an entry of that `Sig`. Today a global
  named only in a refinement, an effect row, a Pi's seat row, an entry's
  declared type, an extern's type or a target's requirement is deleted while
  the name stays. The row also answers whether
  such a reference ever needs its definition at run time.
- **Serves:** requirement 8 of [[arcs/lowering-and-emit-arc]], "Every def that
  loads lowers, or the refusal names why": a def the kernel accepted must not be
  refused later as naming an unknown global the pass deleted, a refusal whose
  cause is the pass and not the def. The site is requirement 7's prune
  (`lowering-and-emit/LE67`, `E362`'s T1). ⚑ *The roster row's `req` cell read
  `1` when this was drafted; it reads `8` since `39eea732`.*
- **Goal:** [[goals/enforcement]], condition 2, through requirement 8
  (`records/author-calls.md:708`).

## 2. What the tree holds

**Bank:** [[banks/erasure]], three droppings at three levels. Three shards
decide the run-time half of the question:

- Shard A, quantity erasure (`docs/banks/erasure.md:78`): a `Region` or `Row`
  binder must be `q0` (`erased-kind-name`, `lib/typing/kernel.chiral:384-385`,
  enforced at Pi formation, both lets and a data field per its comment
  `:381-383`).
- Shard C, proof irrelevance (`docs/banks/erasure.md:80`): a refinement lowers
  as its base, `lib/lowering/compile-front.chiral:99`.
- Shard H, type-level def removal (`docs/banks/erasure.md:85`): a def whose
  codomain has no lowering type is dropped at the peel with an `sk-peel` record
  (`compile-front.chiral:360-368`).

The kernel says the row "is a type and erases" (`kernel.chiral:1083`). No shard
lowers a refinement's operand, a row's entries or a seat's row into code.

### The prune

| what exists | where | rung | reached by |
|---|---|---|---|
| the prune list: each singleton global and the projectors of its type | `process-mk`, `lib/lowering/upper/specialize-singleton.chiral:202` (`(cons gname (projs->names ps))`) | IMPLEMENTED | `accumulate` (`:203`) |
| `term-refs`: reads every `Term` field except a `t-pi`'s seat (`:220` reads `dom` and `cod` only), a `t-refine` and a `t-row` (no arm; `(_ false)` at `:223`) | `:211-225` | IMPLEMENTED | `gs-refs` |
| `gs-refs`: `term-refs` over each entry's **body**, never its declared type | `:226` | IMPLEMENTED | `prune-live` (`:227`) |
| the rule the prune keeps: a reference that "stays at check level" keeps its global, since "deleting the global would poison any later check with \"unknown global\"" | comment `:207-210` | stated | |
| `sp-rw`, the projection rewrite, does read a seat row (`:138`) and, like `term-refs`, no `t-refine` or `t-row` | `:124-141` | IMPLEMENTED | `sp-one` (`:206`) |
| `E362` T1: one walk into a found set, keeping `term-refs`'s arms and `gs-refs`'s body-only domain; K3a's `pf`, a name only as a `t-refine` base, pinned as pruned | `docs/elements/specs/E362-lowerings-constant-envs-copy-only-SPEC.md:40-41`, `:55`, `:231` | audited, unbuilt | the queue's next build (`c5fa643b`) |

The `Term` the walk reads (`lib/surface/syntax.chiral:22-39`) has seventeen
constructors. The positions that hold a `Term` and that `term-refs` skips are
five, in three constructors: a `t-pi`'s `Seat` row (`:14`, `:25`), a
`t-refine`'s base and each `RfAtom`'s operand (`:17`, `:38`), and a `t-row`'s
entry arguments and row variables (`:19`, `:39`). Three more sites sit outside
`term-refs`, in the `Sig` beside the bodies (`mk-sig`,
`lib/typing/kernel.chiral:241-251`): each global's declared type, which
`gs-refs` never hands it; each extern's declared type in `prims`, elaborated
against the environment that holds every global installed before it
(`handle-extern`, `lib/surface/parse.chiral:764-781`); and each target's
requirement types in `targets`, elaborated the same way and inferred against
the `Sig` (`mf-req`, `parse.chiral:888-916`). `sp-finish` returns `prims` and
`targets` as loaded (`specialize-singleton.chiral:230-232`). A data
declaration's field types name no def: the data group is elaborated against
porttypes and data names alone, before any global is installed (`load-source`,
`parse.chiral:1551-1558`).

### What the kernel admits in those positions

- **Refinement.** The base must evaluate to `I64` (`check-refine`,
  `kernel.chiral:1835-1857`). Each operand must infer at `I64` (`obase-i64?`,
  `:1825-1829`) and evaluate to a literal or a bare bound variable
  (`operand-ok?`, `:1830-1834`; `check-ratoms`, `:1858-1870`; `fold-atoms`,
  `:1783-1792`). A `t-global` evaluates to a stuck neutral and is never unfolded
  (`:785`), so a global is never an operand's value: a bare global fails
  `operand-ok?` (an `n-global` head), and a projector applied to the singleton
  fails it twice (a spine, and a function type for every `Mach` field). What
  stays admissible is a **dead mention**: a subterm the evaluation discards, as
  in `(let (_ the-dct) 100)`, an unused application argument, or the type of a
  `t-ann` inside the operand.
- **Row.** Each entry argument checks at `Region` (`check-row-args`,
  `:1085-1091`), each variable at `Row` (`infer-trow`, `:1092-1100`), a seat row
  at `Row` (`:1180`). A singleton global has a data type, a projector a Pi:
  neither is `Region` or `Row`, so here too only a dead mention passes.
- **Declared type.** Evaluated, not inferred, at every use after the load
  (`entry-gate`, `compile-front.chiral:546-555`; `E316`'s re-check passes
  `(eval-term nil ty)`, E316 SPEC `:559`). A dependent type may name any global.
  An extern's type is evaluated the same way at each use (`infer-prim`,
  `kernel.chiral:1143-1147`), and a target's requirement types are stored as
  terms for a later stage to read off the `Sig` (`kernel.chiral:63-68`); after
  the load nothing reads them today (a profile checks only that its target
  exists, `parse.chiral:1082-1083`).

### Who resolves a name after the prune

`front-load` runs the prune, then `seal-erase` (`compile-front.chiral:529`),
then `entry-gate` and the closure rounds. `seal-erase` substitutes inside
refinements and makes no lookup (`lib/lowering/upper/seal-erase.chiral:63`,
`:150`); `entry-gate` evaluates the entry's type only; closure conversion's
`sv-type` answers `Maybe` (`lib/lowering/upper/closconv.chiral:433-434`) and its
type translation makes no lookup (`closconv-driver.chiral:48-60`); the peel
lowers a refinement as its base. No pass after the prune resolves a name in a
type seat **today**.

`E316` (`lowering-and-emit/LE50`; SPEC audited 2026-11-18, unbuilt) changes
that: `sp-recheck` runs the loader's kernel `check` over every returned body
(E316 SPEC `:554-563`). `check` infers each refinement operand (`:1863`), checks
each row argument and variable and each seat row, and `infer-global` answers a
name the `Sig` lacks with `r-unbound` (`kernel.chiral:1138-1142`), rendered
"unknown global" (`lib/typing/diag.chiral:447`). A dead mention inside a body's
type seat would then refuse a def the kernel accepted. A name only in a declared
type would not trip it.

### The probe

```
(data Dct () (mk-dct (f (-> I64 I64))))
(def inc (-> I64 I64) (lam (x) 42))
(def the-dct Dct (mk-dct inc))
(def dct-f (-> Dct (-> I64 I64)) (lam (d) (case d ((mk-dct f) f))))
(def g (-> (refine I64 (< (let (_ the-dct) 100))) I64) (lam (x) x))
(def compile-main (-> I64 I64)
  (lam (n) (let (z ((the (-> (refine I64 (< (let (_ dct-f) 100))) I64) g) 0)) ((dct-f the-dct) z))))
```

`the-dct` is a singleton (one function field, built once) and `dct-f` its
projector, so both are on the prune list; after the rewrite each is named only
in a type position (`the-dct` in `g`'s declared type, `dct-f` in a `t-ann`'s
refinement). Read: the load **accepted** both dead mentions; the compile then
failed at the lowering, `no emitted label for entry compile-main | skip chain
for compile-main: compile-main: extern does not lower: higher-order
application`, the annotated head, which is `LE61`'s refusal (a lambda or
annotated head) and unrelated to the prune. No pass before that refusal reported
an unknown global. The probe shows admission and today's silence; it does not
reach an emitted binary. (A first compile of the same probe used `+` without the
prelude and failed at load, `unknown name +`; no other compile was run.)

### The census, `lib/` and `prog/`, by grep

| position | what was read | references to any global |
|---|---|---|
| refinement | 45 lines carrying `(refine ` over `*.chiral`, `*.prog`, `*.port`, comments included; every atom operand is a literal or the binder `n`; the elaborator's built refinements use `t-lit-i` and `t-var` alone (`lib/module/loader.chiral:524-535`) | 0 |
| row and seat | 42 `(=> (row …)` items over 6 files: entries `(st s)`, `(st x0)`, `(st x1)`, variables `e` and `x1`, and `top`; a `->` takes no row (`lib/surface/parse.chiral:419-445`) | 0 |
| a global those names could resolve to | top-level `def`, `declare` or `extern` of `s`, `e`, `x0`, `x1`, `n` or `top`; any global declared at `Row` or `Region` | none, so 0 |
| extern types and target requirements | the 147 `(extern ` heads and the six `(target ` forms with their requirement lines, over the 47 names of the next row | 0 |
| declared types naming any global | `(declare` lines and inline-typed `def` heads for a name declared or defined at `(type 0)` | one file: `lib/typing/reflect-floor.chiral` declares six opaque types (`:21-23`, `:50-52`) and names them in declared types (`:33`, `:35`, `:45`, `:53-54`); nothing in `lib/`, `prog/` or `tools/` imports it, and none is a prune candidate |
| the compiler blob's prune list | 46 names (`LE67` §2, `docs/arcs/parts/lowering-and-emit-LE67.md:177-181`): `x64` (`lib/lowering/x64/mach.chiral:1861`), the `Alloc` singleton (`alloc-fixed` or `alloc-growing`, `lib/memory/alloc-fixed.chiral:17`, `alloc-growing.chiral:18`), 39 `Mach` projectors and 5 `Alloc` projectors (`lib/lowering/mach/mach.chiral`, `lib/memory/alloc.chiral`, counted by their `(def name (-> Mach …` and `(-> Alloc …` heads); `listing` (`lib/lowering/listing/mach.chiral:65`) added to the search | named on any `declare` line, `def` type head, `refine` or `row` other than its own declaration: 0 |

**Count: zero.** No program in `lib/` or `prog/` holds a reference to a prune
candidate in a type seat, a declared type, an extern's type or a target's
requirement. To any global: zero in refinements, rows and seats; in declared
types only `reflect-floor.chiral`'s opaque types, in a file nothing imports.

### Prior art

- `FD-200`: GHC's Core Lint runs after each pass (`GHCLINT:300`) and checks
  "Out-of-scope type variables" and "Out-of-scope local variables"
  (`GHCLINT:168-170`): a pass may leave no name the checker reads unbound, types
  included. `E316` is this tree's adoption of the re-check.
- `FD-228` §5: CompCert's dead-code elimination re-runs its value analysis on
  an intermediate language that carries no source fact (`CCDEADCODE:202`), so a
  type-level reference never meets it; §3: the typed intermediate languages
  (TIL, FLINT, DTAL) carry types through optimisation and re-check them. This
  prune sits in the second position: it deletes definitions while the `Sig` is
  still checked.
- Searched `records/findings.md` for `dead code`, `tree shak`, `namesIn`,
  `eliminateDeadCode`: nothing on a dependently typed compiler's dead-definition
  pass. How Agda's dead-code elimination or Lean's compiler count an occurrence
  in a type is unpinned, **owed research**; no shape below rests on it. ⚑ *2026-11-19: pinned by [[records/findings]] FD-231. Agda prunes the checked signature and walks declared types, so a type occurrence keeps a definition (issue 5989 widened the walk to a tactic seat, Shape K); Lean 4 has no dead-definition pass and walks only code after types are erased, Shape P's premise, which fails where `E364` runs.*

## 3. The delta

**Run time: never.** A refinement operand's value is a literal or a binder
(`operand-ok?`), never a global; a row and a seat are types and erase (Shard A
for their binders, `kernel.chiral:1083`); a refinement lowers as its base
(Shard C); and the one designed consumer of refinements below the upper level,
`E363` (`docs/arcs/parts/lowering-and-emit-LE68.md:426`, T1), carries the
kernel's folded `Constraint`, whose keys are literals and binder levels and
whose fact naming a binder with no lowered position is dropped. A global named
in any of these positions is never called by lowered code.

**Check time: the gap.** The `Sig` the prune returns is not closed: it can hold
a `t-global` naming an entry the prune deleted, in five term positions and in
every declared type, extern type and target requirement. The kernel admits such a name only as a dead mention, the
tree holds zero, and no pass resolves it today. `E316`'s re-check, minted and
audited, resolves every name in a body's type seats, so the first program with a
dead mention there is refused as naming an unknown global. That is the poison the
comment at `:207-210` names, through positions the walk does not read.

**Verdict:** a real delta, small: the walk's domain is short of every `Term`
position the `Sig` holds.

## 4. The shapes

### Shape K: keep, the walk total over the Sig
- **Form:** the prune's walk reads every `Term` the returned `Sig` holds: a
  `t-pi`'s seat row beside its domain and codomain, a `t-refine`'s base and each
  atom's operand, a `t-row`'s entry arguments and variables, each entry's
  declared type beside its body, each extern's type and each target's
  requirement types. The invariant is closure: every `t-global` in the returned
  `Sig` names one of its entries.
- **Costs:** three arms changed and two one-line helpers (over `RfAtom` and
  `REnt` lists) in the walk, the entry walk reading the type as well as the
  body, and two one-line walks over `prims` and `targets` whose names join the
  found set; those two read the `Sig`, which `prune-live` (`all`, `pr`) does not
  receive, so they enter at `sp-finish`'s last line, the line `E316` also
  rewrites (E316 SPEC `:565-568`). On today's tree the prune's answer is unchanged (zero references, §2),
  so the self-compile is byte-identical and the cost is the type nodes walked
  once each. A dead definition named only in a type is kept in the `Sig`, as 4
  of the 46 are kept today by body references (`LE67` §2), and goes the way a
  kept candidate goes now.
- **Forbids:** deleting a definition the `Sig` still names. Wanted: it is the
  comment's rule applied to the positions it missed.

### Shape S: keep, the row's three seats only
- **Form:** K without the declared types, extern types and target
  requirements: the walk gains the seat, refinement and row arms; `gs-refs`'s
  domain stays the bodies.
- **Costs:** the entry type read and the two `Sig` walks fewer.
- **Forbids:** the same deletion in a body; a name in a declared type is still
  deleted. No check resolves a declared type by name today or under `E316`, so
  nothing fails now, and the `Sig` is still not closed: the next check that
  infers a type (a re-check of a retyped signature) meets the same poison. A
  stand-in for K.

### Shape P: prove erasure removes every such reference, as a checked invariant
- **Form:** keep the prune as it is and state, with a gate, that no pass after
  it resolves a name in a type seat.
- **Costs:** a gate over every post-prune pass, plus a reading of each future
  pass against it.
- **Forbids:** any kernel re-check after the prune. That is false the day
  `E316` builds (`sp-recheck`, E316 SPEC `:554-563`), and against `FD-200`'s
  direction of re-checking every pass. Erasure cannot be the proof either: the
  prune runs on the upper `Sig`, before any erasure (`compile-front.chiral:529`).

### Shape R: refuse such a reference
- **Form:** refuse a program that names a prune candidate only in a type
  position, at the prune, with a reason naming the def and the position.
- **Costs:** the same total walk as K, plus a refusal reason and its message.
- **Forbids:** a program the kernel accepted, refused for a cause that is the
  pass's own. That is the inversion `LE50` exists to remove ("keeps every body
  the kernel accepted acceptable", `docs/arcs/lowering-and-emit-arc.md:691`).

### Shape F: fold K into `E362` by revisit
- **Form:** amend `E362`'s audited SPEC so T1's walk is K's, `pf` flipped to
  kept.
- **Costs:** a revisit and a re-audit of `E362`; saves one promotion.
- **Forbids:** nothing K does not. It makes a speed element, whose gate claims
  the prune's answer unchanged against a reference scan over the same arms
  (`E362` SPEC `:231-232`), also a behaviour change.

## 5. The call

- **Chosen:** **Shape K**, as its own element, built after `E362`. The tree
  settles the rule: `:207-210` keeps a global any later check reads, and the
  positions K adds are positions the kernel reads (§2). K is the only shape that
  makes the `Sig` closed. S leaves declared types open, P is falsified by an
  element already minted, R refuses what the kernel accepted, and F mixes a
  semantic change into an audited speed element that is the next build.
- **Not `direct`:** the edit lands in `E362`'s `sp-refd`, which does not exist
  until `E362` builds, and re-aims `E362`'s K3a row (`pf` from pruned to kept)
  and K3b's reference scan (E362 SPEC `:232`, "the same arms and domain",
  widened to K's); a SPEC cites the built layout.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Can a type-seat reference need its global at run time? | RESOLVED: no | `operand-ok?` (`kernel.chiral:1830-1834`), Shards A, C, H (`docs/banks/erasure.md:78`, `:80`, `:85`), `kernel.chiral:1083`; `E363` carries only the folded `Constraint` (`LE68.md:426`) |
| 2 | Does any program hold such a reference? | RESOLVED: zero in `lib/` and `prog/` | §2 census |
| 3 | Keep, prove or refuse | RESOLVED: keep (K) | the comment's rule (`specialize-singleton.chiral:207-210`); `LE50`'s row (`arc:691`) against R; `E316`'s re-check against P |
| 4 | Do declared types, extern types and target requirements join the walk? | RESOLVED: yes | closure is the invariant; S is a stand-in that leaves the next type-inferring check exposed; `prims` and `targets` are `Terms` the returned `Sig` holds (`kernel.chiral:241-251`, `specialize-singleton.chiral:232`) |
| 5 | Separate element or `E362` amended | RESOLVED: separate, after `E362` | `E362` is the queue's next build (`c5fa643b`) and its gate claims the answer unchanged; F remains open only if `E362`'s build has not started when this mints |
| 6 | Order against `E316` | RESOLVED: none required | if `E316` lands first, a dead mention in a body seat is refused by name until this lands, fail closed, and the tree holds none (§2); both edit `sp-finish`'s last line (E316 SPEC `:565-568`), so whichever lands second re-aims that line |
| 7 | Does `sp-rw` also read `t-refine` and `t-row`? | RESOLVED: out of scope | a projection rewritten nowhere in a type seat is a dead mention whose name K now keeps defined; the kernel admits no live projection there (§2) |

No question is the author's.

## Position sweep

The row designs no primitive in an exposed position: the prune runs at compile
time and builds, formats, parses, frees, indexes and crosses nothing at run
time. Two shards of [[banks/attack-position]] bear on it.

| class | shard | today | how K holds it |
|---|---|---|---|
| a name used after its definition is released (Shard 5's first class, transposed from cells to definitions) | 5 (`docs/banks/attack-position.md:110-118`) | a dead mention in a type position outlives its definition (§2 probe); harmless until `E316`, then `r-unbound` | construction: the walk reads every `Term` position, so no name outlives its entry; gate: the closure row in §6 |
| a hostile source shaping the compile | 8 (`:142`) | a program nobody trusted can place dead mentions; today they vanish, under `E316` they refuse its own defs by a wrong cause | construction: a kept definition was written by the same source, so its cost is the source's own size under the program's fuel and peak gates; nothing is refused for the pass's reason |

The class is the register's "scope and binding" row (`r-unbound`,
`docs/definitions/bug-classes.md:129`); nothing new for the register.

## 6. The mint packet

- **Elements:** one. The five term positions and three `Sig` sites are one
  walk's arms and one invariant.
- **Band:** `UNASSIGNED`. The arc holds no reserved block
  (`docs/arcs/lowering-and-emit-arc.md` header, "reserved element block:
  **none**").
- **Catalog row:**
  `| E<NN> | **The singleton prune keeps every global its returned Sig names**: the prune's walk in lib/lowering/upper/specialize-singleton.chiral (E362's sp-refd) reads a Pi's seat row, a refinement's base and atom operands, an effect row's entry arguments and variables, each entry's declared type beside its body, each extern's type and each target's requirements, so the Sig specialize-singletons returns is closed under its own names and no later check (E316's re-check) meets an unknown global the pass deleted; a type-position reference never needs its definition at run time, and no program in lib/ or prog/ holds one to a prune candidate | law | GHC Core Lint's out-of-scope check after each pass (GHCLINT, FD-200); dead-code elimination after erasure in CompCert (FD-228) | PAPER | the prune's own rule (specialize-singleton.chiral:207-210) over the positions it missed; requirement 8: a def that loads is not refused for the pass's deletion. Designed by lowering-and-emit/LE73 | SH |`
- **Ledger row:**
  `| E<NN> | lowering | design | The singleton prune keeps every global its Sig names: E362's walk reads seat rows, refinement bases and operands, row arguments and variables, declared types, extern types and target requirements. Check: a hand-built Sig with a prune candidate in each of the five term positions and the three Sig sites, each kept, one mutant per arm reddening its row; E362's K3a pf re-aimed to kept and K3b's reference scan widened to the same arms; the compiler blob's returned Sig closed (every t-global names an entry) and its prune answer unchanged at 46, 4 kept, 42 pruned; the LE73 probe loaded and, once E316 lands, not refused by its re-check; the BUILD RULE at C1 == C2. Waits on E362. | lowering-and-emit/LE73 | SH |`
- **Size:** about 11 lines under `lib/`, in one file: three arms widened, two
  helper defs and their declares, the entry walk reading the type, two walks
  over `prims` and `targets` and `sp-finish`'s last line passing the prune list
  through them (basis: the arms `E362` SPEC `:76-91` lays out, one line each).
  A judge of about 70 lines extending `E362`'s K3a fixture by eight sites and
  adding the closure check over K3b's `Sig`. No existing signature changes
  type; no caller outside the file moves.
- **Blocking condition:** `E362` built.
- **Related:** [[arcs/parts/lowering-and-emit-LE67]],
  [[arcs/parts/lowering-and-emit-LE50]], [[arcs/parts/lowering-and-emit-LE68]],
  [[banks/erasure]].
- **Owed, not minted here:** the research on Agda's and Lean's treatment of a
  type occurrence in dead-definition elimination (§2, prior art), a `research`
  run, no row blocks on it. ⚑ *2026-11-19: done, FD-231.*
