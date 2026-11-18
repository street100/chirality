---
row: lowering-and-emit/LE57
arc: lowering-and-emit
title: every def lowers at its type's arity and no call has a lambda at its head, by eta-expansion at the def and a let at the redex, re-checked by the kernel
kind: law
origin: new
req: 8
status: draft
updated: 2026-11-18
---

# lowering-and-emit/LE57: every def lowers at its type's arity and no call has a lambda at its head, by eta-expansion at the def and a let at the redex, re-checked by the kernel

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** a def the kernel accepts, whose body is fewer lambdas deep than
  its type has Pi binders, lowers at its type's arity. Today it is refused
  twice: `compile-fn` stops at `(le-skip "body is not a lambda chain")`
  (`lib/lowering/upper/lower.chiral:473`) when the def is called, and the
  closure pass stops at `"lambda chain shorter than its type"`
  (`lib/lowering/upper/closconv-driver.chiral:192`) when it escapes as a value.
  The sibling row `LE61` asks the same of a call whose head is an annotated
  lambda, refused at `lower.chiral:336`; §5 folds it in.
- **Serves:** requirement 8 of [[arcs/lowering-and-emit-arc]], "Every def that
  loads lowers, or the refusal names why". Today the refusal names why; this row
  makes the def lower.
- **Goal:** [[goals/enforcement]], condition 2, which takes requirement 8 by the
  author's addition at `records/author-calls.md:708`.
- **The author's rule over it:** a translation is covered by the widened
  requirement 7 (`records/author-calls.md:556`), and every pass keeps the
  program checkable at its grades and quantities, re-checked after the pass
  (`records/author-calls.md:760`, scoped there to optimisation passes and taken
  here for a translation by `:556`). §5 question 4 carries both.

## 2. What the tree holds

Measured 2026-11-18 at `003d7a27` and `651f77c2`, which touch nothing under
`lib/` between them; `bin/chirality-bin` sha256 prefix
`5c559476497caa011f07296f`, 2,089,336 B. Every compile and run below went
through `tools/contain/contain.sh -m 1024 -t 900`, one at a time. The probes,
the census instrument, the prototype and its mutants are in the session
scratchpad under
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/le57/`:
`libX/` the census instrument, `libP/` the prototype with `proto.diff` its diff
against the tree, `libPX/`, `libPN/`, `libPB/`, `libP0/` the placement
variants, `libM1/` to `libM3/` the mutants, `census.out` and `cmp.out` the two
corpus runs.

- **Bank:** [[banks/erasure]] is the nearest bank and none owns this. The
  concept is the arity at which a def lowers, and the tree holds it in three
  places that each read a def's arity off its type's Pi spine and its body's
  leading lambdas: `compile-fn` (`lower.chiral:468-476`, through `strip-lams`
  at `:217-218`, which skips annotations), the closure pass's `def-ctx`
  (`lib/lowering/upper/closconv.chiral:537-551`, through `peel-lam-exact` at
  `:520-527`, which does not), and its site check `u-site-ok`
  (`closconv-driver.chiral:181-184`, through `peel-lams`, which does). The
  lowering's arity is the Pi spine, kept and erased binders together
  (`lib/lowering/compile-front.chiral:199-210`, `ty-kept-doms` and
  `ty-erased`). No bank names eta-expansion or a beta redex; a bank is not
  built for one row's three readers, and §6 names the shard for
  [[banks/erasure]] that a `doc-audit` would add.

### The refusals and the probes

| probe | what it is | `bin/chirality-bin` | the prototype `libP/` |
|---|---|---|---|
| `fx7` (`session-5ac3cc62-e316.tar.xz`, `le50/`) | `(def drv2 (-> Ops I64 I64) drv)`, an alias with no lambda | compile exit 1, `compile-main <- drv2: extern does not lower: body is not a lambda chain` | exit 42 |
| `fx20` (`le50x/a4/`) | `drv : (-> Ops I64 I64)` with body `(lam (o) (ops-f o))`, passed bare to `app2` | compile exit 1, `defunctionalization refused: drv: lambda chain shorter than its type` | exit 42 |
| `fx20b` (`le50x/a4/`) | `fx20` with no escape | compile exit 1, `compile-main <- drv: ... body is not a lambda chain` | exit 42 |
| `pj` (this run) | a curried record projector `(lam (r) (case r ((rr f g) f)))` at `(-> R (-> I64 I64 I64))`, passed bare and applied at three arguments | compile exit 1, `get-f: lambda chain shorter than its type` | exit 42 |
| `f8` (`session-5ac3cc62-le60.tar.xz`, `le60/p/`) | `((the (-> (0 y I64) I64 I64) (lam (y m) m)) (g n) 7)` with `g` looping | compile exit 1, `higher-order application` (`lower.chiral:336`) | exit 7: the `q0` argument is never computed |
| `f8c` (same) | `f8` with `5` for `(g n)` | the same refusal | exit 7 |

### The census: how many defs are refused this way today

The census instrument (`libX/lowering/compile-all.chiral`) reports every skip
record whose reason is `body is not a lambda chain` or `lambda chain shorter
than its type`, on success and on refusal alike. Run over the 570 tracked files
under `lib`, `prog` and `tools/test` that define `compile-main`: 346 reach the
back half (317 emit, 29 refuse at emit), 216 are refused at load (negative
fixtures and gate fragments), 9 do not resolve into a blob. Since `lower-pool`
compiles every def of the blob before the prune
(`lib/lowering/compile-back.chiral:259-275`), one root covers its whole import
closure.

**Five defs are refused this way across the tree, and every one of them in both
channels where it escapes:**

| def | where | roots that carry it | reached? | its shape |
|---|---|---|---|---|
| `mach-galo` | `lib/lowering/mach/mach.chiral:141` | 21, `prog/compiler.prog` among them | no: the compile emits; `lib/memory/alloc-growing.chiral:20` passes it bare | a curried record projector, body `(lam (m) (case m (... fk)))` at a four-binder type |
| `mach-gbnw` | `lib/lowering/mach/mach.chiral:143` | the same 21 | no | the same at a three-binder type |
| `voc-draw` | `tools/test/samples/_wip/p1a-17-partial-app-3.prog:5`, and two more `_wip` roots | 3 | yes: the entry fails | a curried projector |
| `sh` | `tools/test/samples/e256_callee_fails.prog`, `e256_chain_blame.prog` | 2 | the second only | `(def sh (-> I64 I64 I64) add2)`, an alias |
| `pick` | `tools/test/samples/e256_short_chain.prog:23` | 1 | yes | two lambdas under a three-binder type, returning `f` |

The 36 other Mach projectors at `mach.chiral:71-148` that return a function
(38 of the 39 there; `mach-fin` returns `(List Asm)`) have the same shape and
are refused nowhere, because `specialize-singletons` rewrites every call of
them against the one `Mach` value and deletes them; `mach-galo` and
`mach-gbnw` survive because `alloc-growing` passes them as values.

### Gates that assert the refusal today

Three fixtures above are the subject of gate rows, so the build moves them:

- `tools/test/defunc-blame.sh` (Phase 27, `tools/test/run-tests.sh:372`) runs
  `e256_short_chain.prog` (`:132`) for R3, the cause names `pick`, and R4, the
  cause reads `lambda chain shorter than its type` (`:31-33`).
- `prog/gate-closure-dispatch.chiral` (Phase 57, `run-tests.sh:413`): R17 reads
  `pick: lambda chain shorter than its type` (`:190`); R24 reads `exit 3` from
  `e256_callee_fails` (`:200`), an arm calling `sh`; R28 reads `hh: its arm
  calls mid <- sh: extern does not lower: body is not a lambda chain` (`:208`).

Under the prototype `e256_short_chain` exits 11, `e256_callee_fails` exits 3
with `hh`'s arm admitted, and `e256_chain_blame` exits 9. The E256 fixture names
the gap itself: *"Lowering a def at its lambda depth is not built (the E256
SPEC's non-goals)"* (`e256_short_chain.prog:10`).

### The pass sites a rewrite can sit at

| site | what it is | where |
|---|---|---|
| after the load and `tot-gate`, before `specialize-singletons` | the loaded `Sig`, every body checked against its type by the loader | `compile-front.chiral:511-518` |
| after `specialize-singletons` and `seal-erase`, before the closure pass | `front-load`'s result; `seal-erase` is a Term pass at exactly this seat, exhaustive over `Term` with no default arm, with the kernel's cutoffs | `compile-front.chiral:518`, `lib/lowering/upper/seal-erase.chiral:15-24` |
| inside the closure pass | `def-ctx` and `rewrite-one` rebuild a def's lambda chain with `mk-lams` | `closconv-driver.chiral:284-295`, `closconv.chiral:1085-1087` |
| inside `compile-fn` | the `LCore` body, after the kernel's terms are gone | `lower.chiral:468-476` |

### The kernel facts the rewrite rests on

- The kernel infers no bare lambda (`lib/typing/kernel.chiral:1028`,
  `jg-infer-lam`), so every lambda at a call's head carries an annotation, and
  the annotation's Pi gives each argument's quantity and domain.
- A let infers its value, refuses a linear type at a quantity other than 1 and
  a kind at a quantity other than 0, and checks its body under the binder at
  the let's quantity (`kernel.chiral:1307-1325`, `check-let` to
  `check-let3`); `infer-let3` adds the escape check (`:1233-1240`). These are
  the conditions a lambda binder at the same Pi domain meets, so a let at the
  domain's quantity uses its value exactly as the application did.
- The lowering already erases a `q0` let: `(lc-let q val body)` with `q` zero
  defines the binder as `i-const 0` and never computes `val`
  (`lower.chiral:309-310`), and the peel carries `t-let` and `t-ann` through
  (`compile-front.chiral:153`, `:167`).
- The loader's check is one call, `(check s (ctx-nil) seat-none body
  (eval-term nil ty))` (`lib/module/loader.chiral:402`), and it reads a global
  by its type alone, so it can be re-run over any global of a rewritten `Sig`.

### The prototype

`libP/lowering/upper/eta-def.chiral`, 170 lines, imported by
`compile-front.chiral` and called in `front-load` on `seal-erase`'s result, 9
lines there. Four parts, each a total function over `Term`:

- **`etd-sh`**, the shift: add `k` to every index at or above a cutoff, with
  `seal-erase`'s cutoffs (a Pi's row and codomain and a let body at `d + 1`, a
  case arm at `d + nvars`).
- **`etd-app`**, the application normaliser, which never leaves a lambda, a let,
  a case or an annotation at a head it can move: R1 `((the (Pi q A R) (lam e))
  a ...)` becomes `(let q (the A a) ((the R e) ...))`; R1' a bare lambda head
  whose argument's quantity is known becomes a let at it; R2 `((let q v b) x
  ...)` becomes `(let q v (b x ...))` and R3 `((case s arms) x ...)` pushes the
  application into every arm, both only when every argument is a variable; R4
  an annotated non-lambda head drops the annotation and reads the quantities
  off its Pi.
- **`etd-def`**, eta at the def: a body of `m` lambdas (through annotations)
  under a type of `n > m` Pi binders becomes `n` lambdas over the inner term,
  shifted by `k = n - m`, applied to the `k` new variables, each carrying its
  Pi binder's quantity. A body with `m >= n` is left as it is.
- **`etd-recheck`**, the loader's check over every global the pass changed,
  against the rewritten `Sig`; a refusal fails the compile naming the def.

| variant | placement and re-check | compiler blob | probes |
|---|---|---|---|
| `libP/` | after `seal-erase`, every changed global re-checked | C1 built by `bin/chirality-bin`, 2,109,816 B; C1 over the compiler blob refuses: `LE57 eta-defs broke a checked def: mach-gbnw: linear binder usage mismatch` | the table above |
| `libP0/` | after `seal-erase`, **no eta**, the same names re-checked on the pass's input | C1 over the compiler blob refuses: `mach-gbnw: linear binder usage mismatch` | |
| `libPB/` | **before** `specialize-singletons` | C1 over the compiler blob killed at the 1,024 MB cap | |
| `libPN/` | after `seal-erase`, re-check skipping a global whose input already refuses | C1 over the compiler blob killed at the cap; over `e168_cap_thread.prog`, a 678 MB peak on `bin/chirality-bin`, killed at the cap | `pj` exits 42 |
| `libPX/` | `libPN/` with `mach-galo` and `mach-gbnw` left unexpanded | **C1 == C2 at 2,109,816 B**, peak 662 MB | |

Three facts come out of the variants. **The re-check's one refusal is the
singleton pass's own:** `libP0/` refuses `mach-gbnw` with no eta at all, which
is PRB-215, the defect `E316` repairs
(`docs/elements/specs/E316-singleton-pass-retypes-only-dict-SPEC.md`), measured
by `LE50` as the loader's check refusing `mach-gbnw` and `mach-galo` after the
pass. **Eta belongs after the singleton pass:** before it, all 38 Mach
projectors that return a function are short chains, eta hides them from the pass that deletes them,
and the compile runs out of memory. **Making the two surviving Mach projectors
lower costs more than the cap on today's singleton pass output:** with them
excluded the compiler converges and its own code does not move (the 20,480 B
are the new module); with them expanded every root that imports the Mach is
killed. Where the growth goes is untraced; §5 question 6 holds it.

The corpus run of `libPX/` against `bin/chirality-bin` over the same 570
roots, compile exit, ELF bytes and diagnostics compared one root at a time
(`cmp.out`): **556 identical, 9 unresolvable under both, 5 moved, and each of
the five is a root carrying one of §2's refused defs:** the two `_wip` roots
over `voc-draw` now emit, `e256_short_chain` and `e256_chain_blame` now emit,
and `e256_callee_fails` emits new bytes, `hh`'s arm admitted, exit 3 as before.
The third `voc-draw` root, `_wip/flag2.prog`, is unmoved: `voc-draw` lowers and
the entry is still refused at `mk-a`, `lambda stays upper`, with the same
diagnostic. No root that compiles today stops compiling.

### Prior art

[[records/findings]] FD-200 pins Linear Core (POPL 2026): eta-expansion,
eta-reduction, beta and the let-app commuting conversion are in its set of
validated rewrites, each by the criterion that the output is well-typed
(LINCOREPOPL:1008, :1011), and its plugin re-types every intermediate program.
That set leaves out the application pushed into case arms (R3). FD-149 pins
OCaml's `caml_applyN` and GHC's generic apply, the general apply this design
declines for a lambda head. Queried `records/findings.md` for `eta-expan`,
`eta expan`, `CorePrep`, `manifest arity`, `arity analysis` and
`eta-reduc`: FD-200 alone matches. GHC's eta-expansion to a binding's arity in
CorePrep, and its rule of expanding only a cheap expression so no work is
duplicated, have no pin in the tree; that is owed research for the SPEC, and §5
question 3 rests on the tree's own semantics for a global instead.

## 3. The delta

Subtracting §2: the arity reader exists three times and agrees on what a short
chain is; the lowering already erases a `q0` let; a Term pass at the right seat
exists as precedent; the kernel's check can be re-run on a rewritten global.
Missing:

1. **A rewrite that puts every def at its type's arity before the closure
   pass,** so neither `compile-fn` nor `u-site-ok` meets a short chain. Five defs
   in the tree, two of them in the compiler's closure.
2. **A rewrite that leaves no lambda at a call's head,** which the first one
   needs for its own output (an eta over `(let v (lam ...))` produces exactly
   `LE61`'s redex) and which `LE61` asks for in source.
3. **The re-check after the pass,** the kernel over each changed global, so the
   translation is checked by an instrument other than itself.
4. **The gate rows that assert today's refusal re-pointed,** since their
   subjects lower: Phase 27 R3 and R4, Phase 57 R17, R24 and R28.

**Verdict:** a real delta.

## 4. The shapes

### Shape A: eta at the def and a let at the redex, a Term pass after the singleton pass, re-checked
- **Form:** the prototype's four parts as one module beside `seal-erase`, called
  in `front-load` on its result; the kernel's check over every global the pass
  changed, failing the compile naming the def.
- **Costs:** one module of about 170 lines and about 10 in `compile-front`. A
  shift over all seventeen `Term` constructors. One kernel check per changed
  global, five in the tree. A def whose body computes something before
  returning a function computes it at each call; today such a def does not
  lower at all, and a global with no binders already recomputes its value at
  every reference (`lib/lowering/tal/crossing-wraps.chiral:13`, `LE29`).
- **Forbids:** a def whose computed prefix is meant to be shared across calls,
  which is `LE29`'s; an application whose head is a let or a case over a
  non-variable argument stays where it is and keeps today's refusal; a beta
  redex in a dependent type whose let body's type mentions the binder in an
  inferred position is refused by the re-check's escape check, naming the def.

### Shape B: a lowering rule in `compile-fn`
- **Form:** where `strip-lams` stops at `m` lambdas short of `total`,
  `compile-fn` lowers the inner `LCore` applied to the remaining parameter
  registers.
- **Costs:** about 15 lines in `lower.chiral`, plus the same rule in the closure
  pass's `u-site-ok`, `def-ctx` and arm builder for an escaping def (`fx20`,
  `pj`), plus a case-head rule, since a projector's synthesized application has
  a case at its head and meets `lower.chiral:336`: three sites in two passes,
  each re-deriving eta. `LCore` carries no type, so nothing re-checks the
  rewrite at its quantities inside the compiler; only the lower level's checker,
  run outside it (`lib/lowering/upper/optimize.chiral:15-27`).
- **Forbids:** nothing further a program can write, and it leaves `LE61`
  needing a fourth rule.

### Shape C: a constant global evaluated at load
- **Form:** the def's value is computed once at program start into a cell,
  references load it, and every call goes through the closure's dispatcher.
- **Costs:** a load-time initialisation the tree has none of, which is `LE29`'s
  subject and waits on `enforcement/N23`; every call of an alias such as
  `drv2` becomes an indirect dispatch through `E256`'s sum; the closure pass
  must treat the def as a closure value of its type's arity.
- **Forbids:** a direct call to such a def. Right for sharing a closed value,
  wrong for a function alias.

## 5. The call

- **Chosen: Shape A,** because it is the one form that serves both refusal
  sites and `LE61` from one rewrite, at the last seat where the kernel can
  re-check what it produced, which is what `records/author-calls.md:760` asks
  of every pass and `:556` extends to a translation. The seat is
  `seal-erase`'s, measured in §2: before the singleton pass eta hides the
  Mach projectors from it. Shape B rewrites after the types are gone and needs
  three sites; Shape C changes every call into a dispatch for a sharing no
  probe asks for.
- **`LE61` folds in.** Eta's own output contains `LE61`'s redex whenever the
  body under the def's lambdas is a let or an annotation over a lambda, so the
  two rewrites constrain each other and one element covers both. `f8` and `f8c`
  exit 7 under the prototype, the `q0` argument never computed, which is the
  reading `docs/arcs/parts/lowering-and-emit-LE60.md:305` leaves for the row
  that lowers a redex. This run proposes the fold and leaves `LE61`'s row to the
  mint.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Where does the pass sit? | RESOLVED | After `specialize-singletons` and `seal-erase`, before the closure pass: `seal-erase`'s seat (`seal-erase.chiral:15-19`). Measured: before the singleton pass the compiler blob runs out of memory (`libPB/`). |
| 2 | Which bodies are expanded, and to what arity? | RESOLVED | A body of `m` leading lambdas, through annotations, under a type whose syntactic Pi spine has `n > m` binders; the arity `ty-kept-doms` and `ty-erased` give the lowering (`compile-front.chiral:199-210`). A body with `m >= n` is untouched, so no def that lowers today changes. |
| 3 | Does eta duplicate work? | RESOLVED | It moves a body's computed prefix under the def's lambdas, as every global with no binders already recomputes per reference (`crossing-wraps.chiral:13`); the five defs of §2 compute nothing before their lambdas. Sharing a closed value is `LE29`. GHC's cheapness rule is owed research for the SPEC (§2, prior art). |
| 4 | How does this translation stay checkable (`records/author-calls.md:556`, `:760`)? | RESOLVED | The kernel's check over every global the pass changed, against the rewritten `Sig`, refusing the compile with the def named: the loader's own call (`loader.chiral:402`), an instrument other than the pass. Mutant M3 shows it firing (§6). Linear Core validates eta, beta and let-app the same way (FD-200). A per-pass value check is `enforcement/N23`'s, cited and not waited on. |
| 5 | The re-check refuses `mach-gbnw` on today's singleton pass output | DEFERRED(`E316`) | `libP0/` refuses it with no eta: PRB-215, which `E316` repairs and whose SPEC re-checks the singleton pass's own output. The build waits on `E316`; skipping a global the check refuses would leave the program uncheckable, against question 4. |
| 6 | With `mach-galo` and `mach-gbnw` expanded, every root importing the Mach exceeds 1,024 MB | DEFERRED(`E316`) | Measured on today's singleton pass output only (`libPN/`); `E316` changes what that pass returns for exactly these two defs. The SPEC re-measures on `E316`'s output with a slice first; if the growth stands it names its cause before the build. |
| 7 | What happens to the gate rows whose subject now lowers? | RESOLVED | A row asserting a refusal no program reaches is a gate that cannot fail (`docs/definitions/working-discipline.md:98`). Phase 57 R17, R24, R28 and Phase 27 R3, R4 keep their channels with fixtures whose refusal survives this row, chosen by the SPEC; `e256_short_chain` (11), `e256_callee_fails` (3) and `e256_chain_blame` (9) become admission rows. |
| 8 | Is the application pushed into case arms (R3) sound without Linear Core's warrant? | RESOLVED | It applies only when every argument is a variable, so no argument is computed twice or out of order, and each arm is re-checked by question 4's check. The tree's three projectors need it. |
| 9 | Order against `E316`, `LE60` and `E316`'s `fx7` row R14 | RESOLVED | One library-touching build at a time. This row lands after `E316`; `E316`'s R14, which reads `fx7` refused at lowering, moves to exit 42 in this row's build. `LE60` touches the closure pass and the lowering, a disjoint seat. |

**What moves.** On the compiler's own code, nothing, measured on `libPX/`: the
compiler holds no short chain besides the two Mach projectors, which question 6
holds. Outside it, the five defs of §2 and any program with an alias, a
partial application, a curried projector or a lambda-headed call as a def
body.

**Position sweep.** This row designs no primitive in an exposed position; it
changes what a translation emits. No sweep.

## 6. The mint packet

- **Elements:** one, with `LE61` folded. Eta at the def produces the redex `LE61`
  names, the let rule completes eta's output, and both share the re-check and
  the gate.
- **Band:** `UNASSIGNED`. The arc holds no reserved block
  (`docs/arcs/lowering-and-emit-arc.md`, reserved element block: none).
- **Blocking condition:** `E316`, questions 5 and 6.
- **Catalog row:**
  `| E<NN> | **Every def lowers at its type's arity and no call has a lambda at its head: eta-expansion at the def, a let at the redex, re-checked by the kernel.** A Term pass on front-load's result, after specialize-singletons and seal-erase: a body short of its type's Pi spine gains the missing lambdas over the inner term applied to the new variables at their binders' quantities; an annotated lambda at a call's head becomes a let per argument at its domain's quantity; an application moves through a let or into case arms when every argument is a variable; the loader's check re-runs over every changed global and refuses the compile naming it. Takes LE61. | law | Linear Core validates eta, beta and let-app by re-typing the output (FD-200); OCaml and GHC dispatch an unknown call through a generic apply (FD-149), declined here for a lambda head | PAPER | requirement 8 of the lowering-and-emit arc. Measured at 003d7a27: five defs refused today across 570 roots (mach-galo, mach-gbnw, voc-draw, sh, pick); on the prototype fx7, fx20, fx20b and pj exit 42, f8 and f8c exit 7, the compiler converges at C1 == C2 with the two Mach projectors held out; 556 of the 570 roots compile byte-identical and the five that move are the roots of those defs. Waits on E316. | SH |`
- **Ledger row:**
  `| E<NN> | lowering | design | Every def lowers at its type's arity and no call has a lambda at its head: lowering/upper/eta-def (shift, application normaliser, eta at the def, re-check), called by compile-front's front-load after seal-erase. Check: a native gate over fx7, fx20, fx20b, pj (exit 42), f8, f8c (exit 7 under a 5 s timeout), e256_short_chain (11), e256_callee_fails (3), e256_chain_blame (9); mutants M1 no eta (fx7, fx20, fx20b, pj, e256_short_chain, e256_chain_blame refused by name; f8, f8c exit 7), M2 every redex let at omega (f8 times out), M3 no shift (pj and e256_short_chain refused by the re-check naming the def); Phase 27 R3, R4 and Phase 57 R17, R24, R28 re-pointed at surviving refusals; the BUILD RULE converging at C1 == C2. Waits on E316. | lowering-and-emit/LE57 | SH |`
- **The gate's mutants, measured on the prototype:** each built as a compiler from `libP/` with one
  edit, 665 MB peak, and run over the probes with a 5 s timeout on each ELF.
  **M1, no eta at the def** (`etd-def` answers none): `fx7`, `fx20`, `fx20b`,
  `pj`, `e256_short_chain` and `e256_chain_blame` refused with today's
  messages; `f8` and `f8c` still exit 7, so the let rule stands alone.
  **M2, every redex bound at ω:** the re-check accepts it, an ω binder may go
  unused, and `f8` runs `g` forever, exit 124 at the timeout; every other probe
  is unmoved. M2 is the miscompile only the run catches, which is why `f8`'s
  exit sits in the gate beside the re-check. **M3, the inner term unshifted:**
  the re-check refuses `pj` (`get-f: case scrutinee has a non-data type`) and
  `e256_short_chain` (`pick: cannot apply a non-function`), naming the def;
  `fx7` has no variable to shift and `fx20`'s driver is rewritten by the
  singleton pass first, so M3's falsifiers are `pj` and `e256_short_chain`.
- **Size:** `lib/lowering/upper/eta-def.chiral` new, about 170 lines measured in
  the prototype less the measurement-only helpers; `compile-front.chiral` about
  10 lines; three fixtures re-pointed or added for the gate rows of question 7
  and edits to `prog/gate-closure-dispatch.chiral` (R17, R24, R28) and
  `tools/test/defunc-blame.sh` (R3, R4); eight fixtures of three to ten lines
  from §2's probes; a native gate front end under `tools/test/`, about 100
  lines, with three mutant compiler builds, and one `run_phase` line.
- **Related:** [[banks/erasure]], for a shard on the lowering's arity reader,
  named for a `doc-audit`; `LE61`, proposed folded; `E316`; `LE29`; `LE60`;
  `E256`; `E187`; `E188`.
