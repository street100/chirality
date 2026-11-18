---
row: lowering-and-emit/LE62
arc: lowering-and-emit
title: closure conversion's `ty-of` answers the type the kernel inferred for a nested case, a primitive's application and a lambda argument under either, so an arm whose scrutinee is one of them is resolved by `E322`'s tiebreak and its binders are typed
kind: law
origin: new
req: 8
status: draft
updated: 2026-11-18
---

# lowering-and-emit/LE62: `ty-of` types every scrutinee and binder the kernel typed

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** wherever the kernel inferred a type for a nested case or for a
  primitive's application, closconv's `ty-of` answers that type, so `E322`'s
  tiebreak reads it at a scrutinee, and a lambda passed to such a head gets its
  domain as its binder's type. `s8` and `s9`, which exit 7 on the shipped binary
  and which `E322` refuses, exit 7 again.
- **Serves:** requirement 8 of [[arcs/lowering-and-emit-arc]], "Every def that
  loads lowers, or the refusal names why" (`docs/arcs/lowering-and-emit-arc.md:245`).
  Under `E322` alone `s8` and `s9` load and are refused with `extern does not
  lower: higher-order application`, which names neither the shared constructor
  nor the untyped scrutinee (`docs/arcs/parts/lowering-and-emit-LE42.md:274`).
- **Goal:** [[goals/enforcement]], condition 2, through requirement 8
  (`records/author-calls.md:708`); [[goals/self-hosting]], condition 5, for the
  roster row itself.

## 2. What the tree holds

Measured 2026-11-18 at `9e16ebce`, `bin/chirality-bin` sha256 `5c559476497caa01…`.
Every compile, run and count below went through `tools/contain/contain.sh -m 1024
-t 900`, one at a time, peak 56 MB. The probes `s8`, `s9`, `l1`, `l1a`, `l1n`,
`l2` and `l3` are archived in `records/probes/session-5ac3cc62-le62.tar.xz`; the
census script is not, and is owed to the SPEC's probe tarball (§6).
`records/probes/session-5ac3cc62-le42.tar.xz` holds `s1` to `s6` and the
LE42 census, and holds no file for `s7`, `s8` or `s9`, which were rebuilt here from
the design's table (`docs/arcs/parts/lowering-and-emit-LE42.md:339-341`).

- **Bank:** [[banks/erasure]] shard E places closure conversion above erase, the
  stage `LE42` already worked (`docs/arcs/parts/lowering-and-emit-LE42.md:44-50`).
  No bank holds `ty-of`; it is one function inside that shard. The row designs no
  primitive in an exposed position of [[banks/attack-position]]: it adds a read of
  types the kernel already checked, and builds, parses, indexes and crosses
  nothing.

### What `ty-of` answers today

| form | `ty-of` | where |
|---|---|---|
| a variable | its context entry | `lib/lowering/upper/closconv.chiral:493` |
| a global | its stored type | `:494` |
| an annotation | the annotation | `:495` |
| an application | the head's type, peeled by the spine length | `:496-498` |
| a primitive, a case, a `let`, a lambda, anything else | none | `:499` |

`SigV` holds the globals' types, their bodies and the constructors' fields
(`closconv.chiral:418`), built from `sig-globals` and `sig-datas`
(`closconv-driver.chiral:94`). It holds no primitive's type, so `ty-of` of a
`c-prim` head is none and so is every application of one. The context entries
are stored as bound and returned unshifted (`ctx-get`, `:470-474`), so a type
`ty-of` answers is read at its head data name (`E322`'s tiebreak,
`docs/arcs/parts/lowering-and-emit-LE42.md:348-357`) and at its Pi quantities
(`LE60`, `docs/arcs/parts/lowering-and-emit-LE60.md:370`), and no reader reads its
indices.

### What the kernel knew

| form | the kernel's rule | where |
|---|---|---|
| a primitive | its stored type, `sig-prim-ty` | `lib/typing/kernel.chiral:1033`, `:1106-1110`, `:406` |
| a case, inferred | infers the scrutinee, then the first arm's body; every later arm is checked against that type; with no arm typed, the default is inferred | `:1039`, `:1650-1662`, `:1672-1685`, `:1686-1701` |
| a case as a scrutinee | inferred in every position: `check-case` takes the scrutinee by `infer` | `:1674` |
| a lambda | never inferred (`jg-infer-lam`); checked against a Pi, so its domain is the Pi's | `:1028`, `:1271` |

The scrutinee of a case is inferred, so a nested case in that position has the
first arm's inferred type, and a primitive's application has its stored type
peeled by the spine. A lambda the kernel accepted was checked against a known
Pi.

### Where closconv loses a lambda's domain

`lam-lit` types a lambda that is annotated or sits where `expected` is an arrow
(`closconv.chiral:718-727`); `cwalk-descend` then pushes its domains
(`:754-758`). Any other lambda reaches `cwalk-struct`'s `c-lam` arm, which pushes
`none` (`:764`), and `rw`'s, which does the same (`:1234`). `expected` is none at
a lambda in four places: an application argument whose head `ty-of` cannot type
(`callee-doms`, `:512-516`), a constructor's field (`:766`), an arm body, and a
lambda body past the def's lambda chain. Probes, shipped binary:

| probe | program | today |
|---|---|---|
| `l1` | `(data Bx () (bx (h (-> (-> I64 I64 I64) I64))))`, `compile-main` builds `(bx (lam (g) (g 7 2)))` and a case applies `h` to `k1` | refused, `lambda stays upper` |
| `l1a` | `l1` with the lambda under `(the (-> (-> I64 I64 I64) I64) …)` | refused, the same |
| `l1n` | `l1` with the body `7`, nothing applied | refused, the same |
| `l2` | `pick : (-> I64 (-> (-> I64 I64 I64) I64))` returns a lambda from each arm of a case | refused, `body is not a lambda chain` |
| `l3` | `l2` with the type uncurried | refused, the same |

A lambda in a constructor field or an arm body is refused before closconv's
binder typing matters, annotated or not. The one route where an untyped lambda
binder reaches the lowering is an argument under a head `ty-of` cannot type: a
primitive, or a local bound by an untyped arm. Both heads are this row's other
two forms.

### Probes on the two scrutinee forms

| probe | program | shipped | under `E322` |
|---|---|---|---|
| `s8` | `A` declares `(mk (x I64))`, `B` after it `(mk (f (-> I64 I64 I64)))`; `use : (-> B I64)` cases `(case unit (unit b))` with `((mk f) (f 7 2)) (_ 3)`, called on `(mk k1)` | 7 | refused: two survivors, scrutinee untyped (`docs/arcs/parts/lowering-and-emit-LE42.md:340`) |
| `s9` | `ports/ports`; `Sh` declares `(sp-ok (f (-> I64 I64 I64)) (g I64))` and `(sp-err (m Str))`, both counts matching `SockPairR`'s; the same nested scrutinee | 7 | refused, the same (`:341`) |
| `t3` | `Sh` loaded, a case on `(socketpair unit)` | 7 | 7, `a` and `b` untyped (`:343`) |
| `q4n` | `LE60`'s `q4` with the scrutinee `(case unit (unit b))` | 124 | refused on `E322` with `LE60` (`docs/arcs/parts/lowering-and-emit-LE60.md:204`) |
| `s8c` | `s8`'s types; `use : (-> I64 I64)` cases `(case unit (unit (mk k1)))`, a nested case whose only arm body is a constructor | 7 | refused, the same: `ty-of` answers no `c-con` |
| `pid` | `s8`'s types and `idt : (-> (0 T (type 0)) T T)`; `use` cases `(idt B b)` | 7 | refused, the same: `peel-n-pi` answers the variable `T` (`closconv.chiral:477-484`) |
| `tv` | `use : (-> (0 T (type 0)) T I64)` cases its parameter of type `T` | refused at load, `case scrutinee has a non-data type` (`jg-scrut-nondata`, `kernel.chiral:1685`) | the same |

`s8` and `s9` were re-run here and exit 7. `s8c`, `pid` and `tv` were added by
the design audit, 2026-11-18, same binary, same cap.

### The census

A surface census over 922 source files under `lib/`, `prog/` and
`tools/test/samples/`, with the compiler's import closure from
`prog/compiler.prog` (64 files) counted apart. A primitive is a name some file
declares by `extern` (155 names) and no enclosing binder shadows. A shared
constructor name is one two or more distinct data types declare (17 names). The
census reads source forms; sugar the elaborator expands into a case is outside
it, and the closure's own cases are a lower bound for that reason.

| form | compiler closure | whole tree | reaching two survivors |
|---|---|---|---|
| case scrutinee, a nested case | 2 | 4 | 0: arms `none`/`some` (two, `lib/lowering/compile-front.chiral`), `true`/`false` (`prog/gate-pin.chiral`), four `plan-*` (`prog/prapanca/chatter/turn.chiral`), none shared |
| case scrutinee, a primitive's application | 441 | 2,732 | 0 of the 21 whose arms name a shared constructor: all case on `socketpair` or `raw-proc-spawn` with `sp-ok`/`sp-err`, and the counts separate `SockPairR`'s `sp-ok`/2 (`lib/ports/sock.port:39`) from `SpawnRes`'s `sp-ok`/1 (`lib/runtime/proc.chiral:68`) |
| case scrutinee, a bare primitive | 0 | 1 | 0 |
| lambda argument under a primitive | 0 | 104 (207 binders) | 87 sit under the seal family (`seal` 61, `seal-arr` 19, `seal-bytes` 4, `seal-harr` 3), which `seal-erase` rewrites at Term level before closconv (`lib/lowering/upper/seal-erase.chiral:113`) |
| lambda argument under a local head | 0 | 1 | none applied |
| lambda in a constructor field | 12 | 83 (162 binders) | none applied; `l1` shows the form is refused today |
| any other non-top lambda | 0 | 2 | none applied |

The top primitive heads at a scrutinee are `=i` 963, `<i` 690, `str-eq` 649 and
`<=i` 136, each answering `Bool`. The census flags one applied binder under a
primitive, `tools/test/samples/e258/k7_unit.prog`; read by hand, its `u` is
returned and the program exits 9 on the shipped binary.

No root in the tree reaches a case whose scrutinee is one of the forms and whose
arms leave two survivors. `s8`, `s9` and `q4n` are the programs that do, and
each is a probe.

### `E322`'s gate rests on the untyped form

`E322`'s SPEC builds mutant `MC`, survivors by name without counts, and keeps it
killed by `s6`, whose scrutinee is a nested case so the tiebreak cannot type it:
"as anything other than a case, stop: MC would pass `s6` and the gate loses its
witness" (`docs/elements/specs/E322-case-arm-resolved-inside-scrutinees-SPEC.md:106`;
design `docs/arcs/parts/lowering-and-emit-LE42.md:290-297`). Once a nested case is
typed, the tiebreak types `s6`'s scrutinee and `MC` passes it.

### Prior art

GHC's Core case stores its result type, and the source states the alternative
this row takes and what it costs: `exprType` of a case could read the first
alternative's right-hand side, and the stored field is preferred because it works
with no alternatives, is faster deep in nesting, and avoids a right-hand side's
type mentioning a variable the alternative binds, which would be out of scope at
the case (GHCCORE:226-256, pinned by FD-16 and FD-17,
`records/findings.md:161`, `:172`). Each cost is read against this tree in §4.

## 3. The delta

Three additions, each a read of what the kernel already decided:

1. `SigV` holds the primitives' stored types, and `ty-of` of a `c-prim` answers
   one. An application of a primitive then peels as a global's does at `:496-498`.
2. `ty-of` of a `c-case` answers the first arm's body type under that arm's
   context, which `E322`'s resolution builds, else the default's; `ty-of` of a
   `c-let` answers its body under the value's type. `E322`'s tiebreak takes the
   `let` step today inside its own derivation (`docs/arcs/parts/lowering-and-emit-LE42.md:213-215`);
   in `ty-of` it serves every reader. The tiebreak's derivation also takes a
   `c-con`'s `home`, a data name `ty-of` cannot answer as a type, since a
   `c-con` carries no type arguments; at a `c-case` scrutinee the derivation
   takes the first arm body, in order, that its own steps name, else the
   default's. Without that step `s8c`, whose nested case returns a constructor,
   stays refused though the kernel inferred its type from that constructor.
3. No code for the lambda: once 1 and 2 type a primitive head and a local bound
   by a resolved arm, `callee-doms` gives the argument's expected arrow and
   `lam-lit` types its binders by the path that types every other argument
   lambda. The other places a lambda loses its domain are refused upstream today
   (`l1`, `l1a`, `l1n`, `l2`, `l3`).

And one change owed to `E322`'s gate: `MC` needs a witness whose scrutinee this
row still leaves untyped.

**Verdict:** a real delta, in `closconv.chiral` and `closconv-driver.chiral`, with
no root in the tree changing its output.

## 4. The shapes

### Shape A: `ty-of` mirrors the kernel's inference rule, form by form
- **Form:** `SigV` gains a fourth field, `prims`, built in `build-sigv` from
  `sig-prims` by `term->core`, as `glist->tys` builds `tys`. `ty-of` gains three
  arms. `(c-prim nm)` reads `prims`. `(c-let q n v b)` is `ty-of` of `b` under
  `(cons (ty-of v) ctx)`. `(c-case sc arms df)` takes the arms in order, builds
  each arm's context with `E322`'s resolution (survivors, tiebreak on `ty-of sc`,
  field types or exactly the arm's count of `none`), and answers the first arm
  body whose `ty-of` is some; with none, `ty-of` of the default. `E322`'s
  tiebreak derivation keeps its `c-con` `home` step and gains the same `c-case`
  step over its own three steps, so a nested case whose first named arm is a
  constructor names that constructor's home. `ty-of` and `E322`'s resolver
  become mutually recursive, declared together.
- **Costs:** about 40 lines in `closconv.chiral` and 8 in `closconv-driver.chiral`,
  and the six `sigv` sites take a fourth field. A case under a scrutinee is
  walked twice, once by `ty-of` and once by `cwalk`; the tree's deepest such
  chain is one level, four sites.
- **Forbids:** nothing the kernel accepts. GHC's three costs, read here: a case
  with no arm is answered by its default, and a case with neither is refused by
  the kernel (`jg-empty-case`, `kernel.chiral:1694`); depth costs the second walk
  above; an arm body's type that mentions an arm binder comes back unshifted,
  which is how every context entry already comes back (`:470-474`), and no
  reader reads its indices (§2). A head that is a type variable, an alias or a
  computed type still answers no data name and breaks no tie. Taking the first
  arm `ty-of` types, where the kernel took the first arm, is sound for both
  readers: every later arm and the default were checked against the kernel's
  type by `subtype` (`kernel.chiral:1298`, `:990-1014`), so an arm's type is a
  subtype of the kernel's. Two data heads related by `subtype` are convertible
  and share a name; a refinement over one answers no data name and breaks no
  tie; the kernel itself refuses a scrutinee whose type is no data type
  (`:1685`). A Pi's quantities are compared by `qeq` in both `conv` and
  `subtype` (`:813`, `:1002`), so a reader of a Pi reads the kernel's
  quantities. What can differ is a domain: `subtype` is contravariant there, so
  a later arm's domain may be the kernel's with a refinement forgotten.

### Shape B: the kernel hands the inferred types down
- **Form:** `check-case` and `infer-prim` return their type into the term, as a
  `c-ann` around each nested case and primitive application, or a typed field on
  Core's case.
- **Costs:** a term written by the kernel, and every pass below reading it.
- **Forbids:** keeping `kernel-core` a derivation checker that writes no term.
  The tree keeps elaboration among the untrusted producers
  (`docs/decisions/decision-split-checker.md:51-58`), and `LE42` rejected the same
  move as its Shape A2 (`docs/arcs/parts/lowering-and-emit-LE42.md:198-205`,
  rejected at `:242-244`). Rejected
  by the dispatch.

### Shape C: closconv synthesizes types bottom-up once
- **Form:** the walk returns each subterm's type beside its state, a
  synthesis-mode walk, and `ty-of` is retired in favour of the returned type.
- **Costs:** every arm of `cwalk`, `cwalk-struct`, `rw` and their helpers changes
  its result type, on the order of 200 lines across 1,475; `E322` and `E325`,
  both specced against today's `ty-of`, re-spec.
- **Forbids:** the double walk A pays. No root reaches a nesting deeper than one
  level, so the walk it saves is four sites.

### Shape D: leave the forms untyped and name the refusal
- **Form:** `E322`'s residual keeps refusing `s8` and `s9`, with a text naming
  the untyped scrutinee and the shared constructor.
- **Costs:** a refusal string.
- **Forbids:** compiling two programs that run today and that the kernel typed.
  It answers requirement 8's second disjunct only.

## 5. The call

- **Chosen:** Shape A. Each new arm reads one fact the kernel stored or decided by
  the same rule (`kernel.chiral:1106-1110` for a primitive, `:1650-1662` and
  `:1686-1701` for a case), so `ty-of` stays the witness closconv rests every
  typed read on, and grows by the kernel's own inference order. It adds no
  second witness under PRINCIPLES §5: it re-derives a type the kernel proved,
  by the kernel's rule over the term the kernel checked, so it is correlated
  with the kernel by construction and detects nothing the kernel missed. That
  is the standing `LE42` argued for the tiebreak, one copy of a proven type,
  with the agreement §5 asks of closconv owed whole to the lowering
  differential, `enforcement/N6`, `N13` and `N14`
  (`docs/arcs/parts/lowering-and-emit-LE42.md:249-265`). B is the
  re-elaboration the dispatch keeps rejected. C buys a walk at four sites for a
  re-spec of two elements. D leaves programs the kernel typed refused.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Where a primitive's type comes from | RESOLVED: `sig-prims`, through a `prims` field on `SigV` | The kernel types a primitive by `sig-prim-ty` alone (`kernel.chiral:1106-1110`). A field apart from `tys` keeps `c-prim` and `c-global` lookups distinct, as the surface keeps them (`lib/surface/surface.chiral:192-195`) |
| 2 | Which arm types a nested case | RESOLVED: the first arm, in order, whose body `ty-of` types; else the default. The tiebreak's name derivation takes the first arm its own steps name, `c-con` `home` included | The kernel's own order (`kernel.chiral:1650-1662`, `:1686-1701`); every later arm was checked by `subtype` against that type, so a later arm's data-name head is the same name and its Pi quantities the same (§4 A). `s8c` measures the `c-con` step |
| 3 | Does `let` move into `ty-of` | RESOLVED: yes | `E322`'s tiebreak already takes it (`docs/arcs/parts/lowering-and-emit-LE42.md:213-215`); in `ty-of` it also reaches `LE60`'s quantity read and `callee-doms`. `E322`'s tiebreak then reads `ty-of` for the `let` step and keeps its `c-con` `home` step, which no `ty-of` arm can answer as a type (§3 item 2) |
| 4 | An inner lambda's binder | RESOLVED: typed through its head, no code of its own | §2: the only route that lowers is an argument under a head `ty-of` cannot type, and items 1 and 2 type those heads; a constructor field (`l1`) and an arm body (`l2`) are refused upstream today, whatever the binder's type |
| 5 | Does `LE62` land with `E322`, or must `E322`'s SPEC keep `s8` and `s9` compiling | RESOLVED: `E322` lands alone and refuses them, as its SPEC already records (`docs/elements/specs/E322-case-arm-resolved-inside-scrutinees-SPEC.md:238-241`); `LE62` builds next, on `E322`'s head | Keeping them compiling under `E322` takes today's pick, the last-loaded type, for an untyped scrutinee: the shift `LE42` exists to remove, which `s2`, `s5` and `s7` measure. No root in the tree reaches the residual (§2 census), so the window regresses only probes, and it fails closed. `LE62`'s gate rows `s8` and `s9` turn 7 again. Promotions are serialized and a build on an older base re-runs on the head |
| 6 | `E322`'s `MC` witness | RESOLVED: `LE62`'s SPEC replaces `s6`'s scrutinee with a form `ty-of` still leaves untyped, an application of a polymorphic global whose codomain is its type parameter (`pid`'s `(idt B b)`, which `peel-n-pi` answers as the variable `T`), and re-runs `E322`'s four mutants on `LE62`'s build | `E322`'s SPEC `:106` makes the witness depend on an untyped scrutinee; §2. A parameter whose type is a type variable cannot serve: the kernel refuses a case on it at load (`tv`) |
| 7 | `E325`'s placeholder | RESOLVED: unchanged code; its rows on the forms re-measure | `E325` reads `ty-of` for a local head's quantities (`docs/arcs/parts/lowering-and-emit-LE60.md:370`); a head typed here gives it quantities where it took the placeholder. `q4n` joins `LE62`'s gate. Whichever of `E325` and `LE62` lands second re-measures `q4n` |
| 8 | The residual's refusal text | RESOLVED: today's, a named limit | The residual after this row is a scrutinee the kernel typed as a data type for which `ty-of` and the tiebreak answer no data name, with two survivors: a polymorphic application peeled to a variable (`pid`), or a type reached only through the kernel's evaluation; the text stays `LE42`'s (`docs/arcs/parts/lowering-and-emit-LE42.md:274`), and requirement 8's naming is the arc's open work (`docs/arcs/lowering-and-emit-arc.md:245`) |
| 9 | A lambda in a constructor field | RESOLVED: outside this row | `l1`, `l1a`, `l1n` are refused with `lambda stays upper` whether annotated or applied; that refusal is the lowering's, before any binder type is read. 83 sites in the tree, 12 in the compiler's closure, none applying a binder |

No NEEDS-AUTHOR.

## 6. The mint packet

- **Elements:** one. The primitive's type, the case's type and the `let`'s type
  are three arms of one function under one law, and the lambda falls out of the
  first two.
- **Band:** `UNASSIGNED`. The arc holds no reserved block.
- **Catalog row:**
  `| E<NN> | **Closure conversion's ty-of answers the type the kernel inferred for a primitive's application, a nested case and a let**: SigV carries the primitives' stored types from sig-prims; ty-of of a c-prim reads them, of a c-let reads the body under the value's type, and of a c-case reads the first arm body it types under the arm context E322's resolution builds, else the default, the kernel's inference order; a lambda argument under such a head takes its domain through callee-doms | law | type-preserving translation, each phase carrying the type down (FD-15); GHC's exprType of a case, the stored field against the first alternative's type (GHCCORE:226-256, FD-16) | compiler pass | E322 refuses s8 and s9, which run today, because a nested case is untyped; the kernel inferred the type, and the pass below it reads it by the kernel's rule | lowering |`
- **Ledger row:**
  `| E<NN> | closconv | design | **ty-of answers the kernel's inferred type for a primitive's application, a nested case and a let.** SigV gains prims from sig-prims by term->core; ty-of arms for c-prim, c-let and c-case, the last mutually recursive with E322's resolver. Check: a native gate, rows s8 and s9 (refused under E322, exit 7), s8c (a nested case returning a constructor, exit 7), t3 with a binder applied, q4n, a lambda argument under a primitive, pid (a case on a polymorphic application peeled to a variable) kept refused; E322's MC witness moved to pid's scrutinee and its four mutants re-run; mutants MP (no prims field), MK (nested case answers none), ML (last arm in place of first) | lowering |`
- **Size:** two library files, about 50 lines: `ty-of`'s three arms and a helper
  over the arms in `lib/lowering/upper/closconv.chiral`, the field and its builder
  in `lib/lowering/upper/closconv-driver.chiral`, and the six `sigv` sites. The
  gate: seven fixtures under `tools/test/samples/le62/`, a front end under
  `tools/test/` with three mutant compiler builds, one `run_phase` line, and
  `E322`'s `s6` fixture re-pointed. Basis: `ty-of` is 10 lines (`:489-499`),
  `build-sigv` one (`closconv-driver.chiral:94`), and `E322`'s gate is the
  pattern.
- **Order:** after `E322` (blocking condition, roster `:703`). Against `E325`,
  either order, the second re-measuring `q4n`.
- **Archive:** the probes `s8`, `s9`, `l1`, `l1a`, `l1n`, `l2`, `l3` are in
  `records/probes/session-5ac3cc62-le62.tar.xz`. The census script and the
  audit's probes `s8c`, `pid` and `tv` go into the SPEC's probe tarball.
- **Measure first:** delta item 1 hands `callee-doms` an arrow at every
  primitive head, so the 17 lambda arguments under a primitive outside the seal
  family (§2 census) reach `lam-lit` typed where they reached `cwalk-struct`
  untyped. The verdict's "no root changing its output" is a prediction until
  the SPEC re-runs the roots holding them, beside the `C1 == C2` compare.
- **Related:** [[arcs/parts/lowering-and-emit-LE42]], [[arcs/parts/lowering-and-emit-LE60]],
  `E322`, `E325`, `E294`.
