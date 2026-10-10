---
row: checker-core/CK31
arc: checker-core
title: a record with a quantity-1 field, or a field of linear type, is registered linear at load. `records/lenses/problems.md` PRB-113. The rule is written: `lib/surface/data.chiral:325-330` says any quantity-1 field or any field of linear type makes a data type linear, and `linear-ty` (`:360-383`) decides it with a fuel and seen-list bound. Nothing calls it: `linear-ty` has no caller outside its own recursion, `is-linear` (`lib/typing/kernel.chiral:325-330`) answers true for a data type only when its name is in `sig-ldatas`, and the one site that adds a name is `sig-add-linear-data` on the `porttype` path (`lib/surface/parse.chiral:705-707`), while `kernel.chiral:323` calls `linear-ty` the loader's hook that populates `ldatas`. Measured 2026-10-03: a record holding a state in a quantity-1 field, squeezed twice by a caller binding it at ω, compiles and prints the same value twice (`docs/elements/specs/E206-keccak-sponge-SPEC.md` §2); `(data Box () (box (1 c Cap)))` beside `(porttype Cap)` and a consuming `burn`, cased twice at ω, checks at exit 0 while a bare `Cap` at ω is refused at load, the precedent at `lib/protocol/grid.chiral:28-30`. **Consumers**: `E206`'s sponge state (`crypto-primitives/K4`, its SPEC blocked on this); `crypto-primitives/K55`'s one-time key carrier, option (B) at `records/author-calls.md:704`; `crypto-primitives/K19`'s session state, its row 8; GAP-31, a `Secret` in a quantity-1 field duplicable. Rostered by `records/author-calls.md:708`, ruled 2026-10-06, third in its dependency order after PRB-112 and GAP-28. **Wanted**: `linear-ty` called on every `data` declaration at load, a linear result added to `ldatas`, and the boxed `Cap` refused under an assertion beside the bare one. **Blocking condition**: none measured. The assertion of the field rule's two existing refusals stays `CK15`'s
kind: law
origin: connect
req: 3, 6
status: draft
updated: 2026-10-10
---

# checker-core/CK31: a record with a quantity-1 field, or a field of linear type, is registered linear at load. `records/lenses/problems.md` PRB-113. The rule is written: `lib/surface/data.chiral:325-330` says any quantity-1 field or any field of linear type makes a data type linear, and `linear-ty` (`:360-383`) decides it with a fuel and seen-list bound. Nothing calls it: `linear-ty` has no caller outside its own recursion, `is-linear` (`lib/typing/kernel.chiral:325-330`) answers true for a data type only when its name is in `sig-ldatas`, and the one site that adds a name is `sig-add-linear-data` on the `porttype` path (`lib/surface/parse.chiral:705-707`), while `kernel.chiral:323` calls `linear-ty` the loader's hook that populates `ldatas`. Measured 2026-10-03: a record holding a state in a quantity-1 field, squeezed twice by a caller binding it at ω, compiles and prints the same value twice (`docs/elements/specs/E206-keccak-sponge-SPEC.md` §2); `(data Box () (box (1 c Cap)))` beside `(porttype Cap)` and a consuming `burn`, cased twice at ω, checks at exit 0 while a bare `Cap` at ω is refused at load, the precedent at `lib/protocol/grid.chiral:28-30`. **Consumers**: `E206`'s sponge state (`crypto-primitives/K4`, its SPEC blocked on this); `crypto-primitives/K55`'s one-time key carrier, option (B) at `records/author-calls.md:704`; `crypto-primitives/K19`'s session state, its row 8; GAP-31, a `Secret` in a quantity-1 field duplicable. Rostered by `records/author-calls.md:708`, ruled 2026-10-06, third in its dependency order after PRB-112 and GAP-28. **Wanted**: `linear-ty` called on every `data` declaration at load, a linear result added to `ldatas`, and the boxed `Cap` refused under an assertion beside the bare one. **Blocking condition**: none measured. The assertion of the field rule's two existing refusals stays `CK15`'s


> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** a `data` declaration with a quantity-1 field is registered in
  `ldatas` at load, before its fields are judged. After that, a value of that
  type bound at ω or at 0 is refused under the binder rule that already refuses
  a bare porttype, and the boxed `Cap` is refused beside the bare one under an
  assertion.
- **Serves:** requirement 3 of [[arcs/checker-core-arc]], "A rule the tree
  records as refusing refuses every case it claims to refuse"
  (`docs/arcs/checker-core-arc.md:155`). The rule is the data-linearity rule
  `lib/surface/data.chiral:325-330` states and `lib/typing/kernel.chiral:321-324`
  says the loader enforces. Requirement 6, a root and a phase for every rule
  shipped, is served by the gate in §6.
- **Goal:** [[goals/enforcement]], through this arc's requirement 3
  (`docs/arcs/checker-core-arc.md:19`). It is on the critical path of
  `records/author-calls.md:704`, ruled 2026-10-06, option (B): one-time keys, the
  sponge state and the keyed snapshot are all linear records whose constructors
  stay in their module.

## 2. What the tree holds

Measured 2026-10-10 at `055aa57`. Probes ran under
`/root/.claude/hermes/cache/scratch/ck31/`, against the shipped `bin/chirality-bin`
and against scratch compilers built from a patched copy of the tree. Nothing
under `lib/` or `prog/` was edited.

- **Bank:** [[banks/capability]] shard B.3, q=1 linearity
  (`docs/banks/capability.md:146-150`): `is-linear` judges the type and
  `linear-binder-bad` refuses. The shard reads "A held port cannot be *copied*
  into two authorities". It names porttypes only. No bank shard covers a record
  that carries a port, so this row is the missing edge of shard B.3 and not a
  new concept. [[banks/erasure]] shard A, quantity erasure, is unaffected:
  registration changes which binders are refused and changes no emitted code.
  The scratch build reached its fixpoint at `C1 == C2`.

| what exists | where | rung | reached by |
|---|---|---|---|
| the rule, in prose: any q=1 field, or any field of linear type, makes a data type linear | `lib/surface/data.chiral:325-330` | DESIGNED | a comment |
| `linear-ty` / `fields-lin`, a walk bounded by fuel and a seen-list, over its own carrier sums `TyV`, `LFld`, `LDecl`, `LinR` | `lib/surface/data.chiral:332-384` | SEEDED | nothing. A grep for each of the 14 names (`linear-ty`, `fields-lin`, `TyV`, `LFld`, `LDecl`, `LinR`, `seen-has`, `ldecl-fields`, `lin-join`, `lin-yes`, `lin-defer`, `tv-atom`, `lfld`, `ldcl`) over `lib`, `prog` and `tools` finds only `data.chiral`, plus `linear-ty` once in the comment at `kernel.chiral:323`. No `Term`→`TyV` translator exists |
| the registry read: `is-linear` answers true for a `v-tcon` only when its name is in `sig-ldatas`. It reads the name and ignores the arguments | `lib/typing/kernel.chiral:325-330` | IMPLEMENTED | every binder, through `linear-binder-bad` (`:360-361`) |
| the Term-side twin `ty-result-linear`, the same two registries | `lib/typing/kernel.chiral:367-372` | IMPLEMENTED | `load-extern-linear` (`lib/module/loader.chiral:484-491`), E159's rule |
| the one writer: `sig-add-linear-data` | `lib/module/loader.chiral:101-102` | IMPLEMENTED | only the indexed-`porttype` path (`lib/surface/parse.chiral:704-707`) |
| the field rule: a non-1 field whose type is linear is refused at declaration, `jg-linear-field-decl` | `lib/module/loader.chiral:510-511`, `:541-542` | IMPLEMENTED, unasserted (`CK15`) | `check-dfields`, from `load-data` (`:562-574`) and `grp-check` (`:589-600`) |
| the same rule at the use site: a q≠1 field holding a linear value *after instantiation* is refused, `jg-linear-field` | `lib/typing/kernel.chiral:1033-1043` | IMPLEMENTED | every constructor and every case branch |
| the load order: porttypes install first, then the whole data group (`load-data-group`, `loader.chiral:601-608`), then every form in order | `lib/surface/parse.chiral:1440-1450` | IMPLEMENTED | `load-source`, every compile |
| the precedent: `Grid` carries `(1 store (Pool n))`, five of its operations already take `(1 g (Grid n))` and `grid-new` returns one | `lib/protocol/grid.chiral:28-32`, `:131-135`, `:139` | written as linear, not registered | — |
| a comment claiming the registration: "the whole `SockVec` registers linear (`is-linear` reads `ldatas`)" | `lib/capability/lincoll.chiral:8-10`, `:24-25` | false today | — |
| the only pure extern returning a record with a q1 field: `be-peek : (-> (1 b Backend) BePeekR)`, with `BePeekR = (be-peek-r (base Str) (1 b Backend))` | `prog/prapanca/backend.chiral:56-57`; E145, `docs/elements/catalog.md:465` | IMPLEMENTED | 75 files under `prog/` and 3 roots under `tools/test/samples/` |

**The probes, shipped compiler** (each is a few lines over `(porttype Cap)` and
`(extern burn (=> (1 c Cap) Unit))`):

| probe | source, in short | shipped verdict |
|---|---|---|
| P0 bare | `(def twice (=> (w c Cap) Unit) …burn c twice…)` | refused, `function parameter of a linear type at quantity omega` |
| P1 boxed | `(data Box () (box (1 c Cap)))`, a `twice` taking `(w b Box)` that cases `b` twice and burns each | **OK** (PRB-113 reproduced) |
| P7 sponge | `(data Sp () (sp (1 st I64)))`, a `twice` taking `(w s Sp)` and squeezing twice | **OK** (the E206 shape) |
| P9 boxed mint | `(extern mint (-> I64 Box))` | **OK** (`CK18`'s measured hole, `docs/arcs/checker-core-arc.md` row CK18) |
| P8 nested | `(data Outer () (outer (b Box)))`, field at ω | **OK** |
| P12 group | `(data A () (ma (b B)))` declared before `(data B () (mb (1 c Cap)))` | **OK** |
| P6 recursion | `(data V () (vn) (vc (1 hd Cap) (tl V)))`, tail at ω | **OK** |
| P17 second arm | `(data V () (vn (k I64)) (vc (tag I64) (1 hd Cap)))` at ω, burning `h` in the `vc` arm | **OK** |
| P4 parameter at 1 | `(data Ln ((A (type 0))) (mk (1 x A)))`, `(Ln Cap)` bound at ω and cased twice | **OK** |
| P2 / P10 parameter at ω | `(data Pr ((A …) (B …)) (pr (fst A) (snd B)))` with `(Pr Cap I64)` built, or returned by an extern and cased | refused, `linear field fst` |
| P11 q0 | `(data Gh () (gh (0 c Cap)))` | refused, `linear field declared non-1: c` |
| P13 | `(data H () (h (xs (List Cap))))` | OK (no value can be built: P5, `(cons c nil)`, refused `linear field hd`) |

**The census.** Two instruments, both in the scratch directory. `census.py`
parses every `data` in `lib/` and `prog/`. A differential checks each source file
with the shipped compiler and with the scratch compiler.

- **Declarations.** 554 `data` declarations across 326 source files. **74 carry
  a quantity-1 field: 41 under `lib/`, 33 under `prog/`.** By directory:
  `lib/ports` 15, `prog/prapanca` 15, `prog/demo` 11, `lib/protocol` 8,
  `lib/evidence` 7, `lib/capability` 4, `lib/memory` 4, `lib/runtime` 3,
  `prog/scriba` 2, `prog/samples` 2, `prog/shilpa` 2, `prog/test-runner.prog` 1.
  These are the types that become linear. A static pass that also followed "a
  field of linear type" added only `BadVec`, a reject sample. It also flagged six
  `lowering/upper/lower.chiral` result sums, but only because 24 data names are
  declared in more than one file and the pass merged them by name. In a real
  compile one program declares a name once (`r-redeclared`), and the
  differential confirms that no `lower.chiral` sum changes.
- **Inside the compiler closure.** The blob from `prog/compiler.prog` holds 206
  `data` declarations. **15 carry a q1 field, all port result sums from
  `lib/ports/*.port`**: `RecvR`, `Poll2R`, `AccR`, `ConnR`, `SockPairR`, `LisR`,
  `SendR`, `SendFdR`, `PoolR`, `PoolReadR`, `PtyAcqR`, `PtyReadR`, `TimeR`,
  `SleepR`, `EnvR`. Every extern returning one already crosses by `=>`
  (`lib/ports/sock.port:54-71`). `pool-read` (`lib/ports/pool.port:30`) has an
  outer `->` over its erased index, with the `=>` inside, and E159 reads it as
  crossing. The compiler's own source checks under the
  change, and the scratch build is a fixpoint at `C1 == C2 == C3`, 1,536,376 B,
  one generation in about 2 s.
- **Uses refused.** Differential over all 326 `lib/`+`prog/` sources: shipped,
  294 check OK; scratch, 219. **All 75 changed verdicts carry one message:
  `extern be-peek returns the linear BePeekR through a pure \`->\` arrow`**
  (39 under `prog/prapanca`, 22 `prog/samples`, 14 `prog/scriba`). Under
  `tools/test/samples/`, three roots change for the same reason:
  `e137_backend_linear`, `e145_be_peek_roundtrip`, `manas_parse_findings`. With
  `backend.chiral:57` alone changed to `=>`, **all 75 check OK again**.
  `e137_backend_linear` runs to exit 42, and `e145_be_peek_roundtrip` runs to 42
  once its local `be-peek` and its `launder` (`:28`, `:30`) also take `=>`.
  Two files that already failed change message. `prog/samples/e42_reject_let_cap.chiral`
  moves from `linear binder usage mismatch` to `let binds a linear value at
  quantity omega`, the refusal its own header describes. `prog/scriba/help.chiral`
  moves from `type mismatch` to the `be-peek` refusal. No gate script names
  either.
- **No other site breaks**: no ω binder, no ω or 0 field, no `let` over a newly
  linear type anywhere in `lib/` or `prog/`. The 74 types were already written
  as linear. The one exception is E145's laundering peel, which was declared
  pure because the result it returns was not yet linear.

**Two registration rules, measured as equal.** Scratch compiler `C1` registers a
type when a field has q=1 *or* a field's type head is a registered linear name.
It runs to a fixpoint over the group, before `grp-check` and before
`check-dctors`. Scratch compiler `Cq1` registers on q=1 alone. **The two agree
on every one of the 326 `lib`/`prog` verdicts and on all fifteen probes.** The
reason is in the tree: the field rule (`loader.chiral:541-542`) refuses every
non-1 field of linear type. In any declaration that loads, then, a field of
linear type sits at q=1, and the first disjunct has already caught it. The
second disjunct changes which message a refused declaration prints and never
changes whether it is refused. P8 is the instance: `C1` registers `Outer` and
refuses `b`; `Cq1` refuses `b` because `Box` is linear.

**Scratch results, both compilers:**

| probe | `C1`, `Cq1` |
|---|---|
| P0, P1, P4, P7, P17 | refused, `function parameter of a linear type at quantity omega` |
| P9 | refused, `extern mint returns the linear Box through a pure \`->\` arrow` |
| P6 | refused, `linear field declared non-1: tl` |
| P8, P12, and P12 reversed | refused, `linear field declared non-1: b` |
| P10, P11 | refused as before |
| A1 `Box` cased once at 1; A2 `(data P () (p (x I64) (y I64)))` cased twice at ω; A3 a q1-tailed vector drained at 1; P13 | OK |

- **Ledger rung.** `docs/definitions/status-ledger.md:189` reads `is-linear`
  "read off the `latoms`/`ldatas` registries the loader populates". For data,
  nothing populates them except the indexed porttype. `docs/elements/catalog.md:102`
  reads E8 `BUILT … in the compiler blob` over a walk that nothing reaches. That
  is the "built and unreached" C cell (`docs/definitions/bug-classes.md:550-551`).

**Prior art.** Pinned sources only, with the queries run.

- **Linear Haskell** (`LINHASKTEX:1199-1228`, `:1714-1725`). Linearity sits on
  each constructor field, with mixed linearity per field, and no type is
  classified linear: "using a linear field non-linearly forces the scrutinee to
  be used non-linearly, which is just what we want" (`:1724-1725`). Under that
  rule P1 is legal. Bound at ω, the box releases its field at ω.
- **Idris 2** (`IDRISQTT:146-159`, `:192-199`). `Lin a` with
  `MkLin : (1 _ : a)` behaves the same way: "If `getLin` has an unrestricted
  argument... then `x` is unrestricted in `howmanyLin`". Both QTT relatives
  admit PRB-113's probe by design. Chirality departs from them on purpose:
  `kernel.chiral:321` says "linearity is a property of the type", and shard B.3
  needs a held port that cannot be copied. That is the ATS viewtype and Rust
  non-`Copy` stance, a property of the type that every binder obeys.
- **FD-51** pins `LINHASKTEX` and `IDRIS2INL`, but its subject is inlining. No
  `FD` row states the data-linearity reading above, which comes straight from
  the pinned texts.
- **Rust's derived `Copy`** is the source for the per-instantiation shape (a
  generic is `Copy` only when its parameters are). A grep for the `Copy` rule
  over the pinned sources finds it only in `RUSTREFINDEX:54`, for array repeat
  operands. **Owed research**: pin the Rust Reference's `Copy` section
  (special-types-and-traits) and the `derive(Copy)` bound rule, and pin ATS's
  `viewtype`/`datavtype` sort rule (`ATSBASICS` is pinned, but no line of it is
  quoted here). §4 does not depend on either: the shape Rust would supply is
  closed by the tree in §4.

## 3. The delta

Subtracting §2 leaves three things.

1. **No load path registers a record.** The writer exists
   (`loader.chiral:101-102`) and so do the readers (`kernel.chiral:325-330`,
   `:367-372`). Nothing calls the writer for a `data` declaration. The missing
   piece is the call. It has to land at two sites, `load-data` and
   `load-data-group`, in each case after the declaration installs and before its
   fields are judged, so that a group member's field over a sibling declared
   later (P12) sees the sibling as linear.
2. **E145's peel is declared pure**, and once `BePeekR` is linear, E159's
   result rule refuses it. That is one line at `prog/prapanca/backend.chiral:57`,
   two in `tools/test/samples/e145_be_peek_roundtrip.prog`, and the claims
   beside them ("Pure (`->`)", `backend.chiral:52`;
   `lib/lowering/tal/erase.chiral:125-128`; the E145 catalog and ledger cells).
   ⚑ **The `load-data` call is dropped, 2026-10-10, by the SPEC's D1**
   (`docs/elements/specs/E242-data-type-with-quantity-1-SPEC.md` §3). Neither
   caller can reach it: the indexed porttype passes `nil` constructors and
   registers itself (`parse.chiral:704-707`), and `load-items`/`load-unit`
   have no caller in `lib/`, `prog/` or `tools/`. A call no input reaches is
   built and unreached, and no mutant can kill it. Registration lands in
   `load-data-group` only.
3. **No assertion reads a refusal over a record.** The gate has to put the boxed
   `Cap` beside the bare one, plus the sponge, the boxed mint, nesting, groups,
   recursion and the second arm, each with an admit beside it.

**Not missing:** a judgment arm (every refusal above is an existing arm), a
per-instantiation rule (closed in §4), and recursion handling (closed in §4).
**Closed as a side effect:** `CK18`'s "result rule reading through a data
result's fields". P9 is refused by E159's unchanged `load-extern-linear` once
`Box` is registered. `CK18` keeps its own assertion row.

**Verdict:** a real delta. About 20 lines of registration and one 1-line
declaration fix, each measured in scratch, plus a gate.

## 4. The shapes

### Shape A: call `linear-ty` as written
- **Form:** a `Term`→`TyV` translator, an `LDecl` list built from `sig-datas`,
  a fuel constant, and `linear-ty` called per declaration. `lin-yes` registers
  the type. `lin-defer` must become either a refusal (a new `Judg` arm) or a
  registration, because `data.chiral:329` forbids "a silent admission".
- **Costs:** about 40 lines of adapter. It keeps the second type representation
  `TyV` beside `Term`, which is the defect requirement 4 names for the two term
  sums (`docs/arcs/checker-core-arc.md:161-167`). It needs a fuel number with
  nothing under it, and it may need a new arm with its own assertion.
- **Forbids:** nothing the measured census needs. It decides the second
  disjunct, which §2 measured as never changing a verdict.

### Shape B: register on a quantity-1 field, before the field check; retire the walk
- **Form:** in `lib/module/loader.chiral`, a scan of a declaration's
  constructors for any field at q=1, about 12 lines, and a registering pass over
  the declarations. `load-data` registers the one declaration after
  `sig-add-data` and before `check-dctors`. `load-data-group` registers every
  member after `grp-add` and before `grp-check`. The second disjunct of
  `data.chiral:327` is enforced by the existing field rule (`:541-542`) and not
  decided again. `data.chiral:325-384` and its four carrier sums are deleted.
  The comments at `kernel.chiral:321-324` and `lincoll.chiral:9-10`, `:25` are
  made true.
- **Costs:** the walk the row's *Wanted* names is not called but retired, and
  E8's catalog cell is restated. No fuel and no fixpoint are needed: whether a
  declaration is linear depends only on its own field quantities.
- **Forbids:** a type registering without a q1 field. Any such type would also
  hold a non-1 field of linear type, which the field rule refuses. Measured
  identical to `C1` on 326 files and 15 probes.

### Shape C: decide on demand in `is-linear`, no registry write
- **Form:** `is-linear` and `ty-result-linear` look up `sig-data` and scan the
  declaration for a q1 field on each call.
- **Costs:** two readers change instead of one writer. Every binder pays a
  `find-decl` over the signature's data list, 206 declarations in the compiler.
  It contradicts the registry design that `kernel.chiral:321-324` and
  `status-ledger.md:189` both state.
- **Forbids:** nothing extra.

**Two sub-questions the tree closes, whichever shape is taken:**

- **Parameterised types.** Registration is by name, as `is-linear` reads it
  (`kernel.chiral:329`). A q1 field over a parameter makes the type linear at
  every instantiation, so `(Ln I64)` is linear like `(Ln Cap)`. The declaration
  is Idris's `Lin a`, and the reading is not: Idris releases the field at ω
  (§2), and here the whole type is linear at every instantiation. Rust's per-instantiation shape is needed only if an ω field could
  hold a linear value at some instantiation, and the tree refuses that at
  construction and at elimination (`kernel.chiral:1033-1043`; probes P2, P10).
  `lincoll.chiral:14-16` already states the polymorphic form "type-checks
  identically (the `1` field admits any `A`)".
- **Recursion.** Under Shape B there is nothing to recurse over. A recursive
  linear type must carry its tail at 1 (P6 refused, `SockVec` at
  `lincoll.chiral:26-28` already does), and that is the field rule applied to
  the registered type. Mutual groups need registration before the check (P12),
  which Shape B places.

## 5. The call

- **Chosen:** Shape B. It is the only shape that adds no representation, no
  invented bound and no arm. It matches the registry the tree states twice
  (`kernel.chiral:321-324`, `status-ledger.md:189`), and §2 measured its
  verdicts equal to the full two-disjunct rule on every source in `lib/` and
  `prog/`. Shape A spends about 40 lines to decide a disjunct that never changes
  a verdict, and it keeps a second type sum against requirement 4. Shape C
  contradicts the stated registry design.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Call `linear-ty`, as the row's *Wanted* says, or register on q=1 and retire the walk | RESOLVED: Shape B | Requirement 4 (`docs/arcs/checker-core-arc.md:161-167`, no second sum for one thing); the field rule (`loader.chiral:541-542`) makes the second disjunct redundant; measured identical (§2, `C1` against `Cq1`). The design audit should confirm the departure from the row's wording |
| 2 | Is a parameterised type linear per instantiation or per name | RESOLVED: per name | `is-linear` is name-keyed (`kernel.chiral:329`); ω fields cannot hold a linear value at any instantiation (`kernel.chiral:1033-1043`); `lincoll.chiral:14-16` |
| 3 | Recursion and mutual groups | RESOLVED: registration needs no walk; group members register before `grp-check` | §4; probes P6, P12 |
| 4 | E145's `be-peek` under E159's result rule: change it to `=>`, or narrow E159 to admit a pure extern that threads a q1 argument | RESOLVED: `be-peek` takes `=>` | E159 refuses a pure extern with a linear result (`loader.chiral:484-491`) and already refuses the bare threading form (`(extern thread (-> (1 b Backend) Backend))`, refused by the shipped compiler). `CK18`'s row asks for the boxed form refused as well. Measured: 75 files and three roots restored, e145 and e137 run to 42. E145's "pure" claims are corrected in the same change |
| 5 | Which assertions the gate needs, and which mutants | RESOLVED: §6 | requirement 1 and requirement 6; the run-the-mutant rule, `docs/definitions/testing-floors.md:287` |
| 6 | A `Secret` in a q1 field (GAP-31) | DEFERRED(`key-custody/KC17`) | `records/author-calls.md:708` homes GAP-31 there; this row makes the record linear, and the native lowering is KC17's |
| 7 | Constructors kept in their module, for K55's one-time key | DEFERRED(`enforcement/N54`) | `records/author-calls.md:704`; this row is the linearity half only |

**NEEDS-AUTHOR:** none.

## 6. The mint packet

- **Elements:** one. The registration, the `be-peek` correction and the gate
  constrain each other. Registration alone reddens 75 files and three roots,
  and the correction is meaningless without the registration.
- **Band:** `UNASSIGNED`. The checker-core arc reserves no block
  (`docs/arcs/checker-core-arc.md`, *reserved element block*).
- **Catalog row:**
  `| E<NN> | **A data type with a quantity-1 field is registered linear at load, before its fields are judged** | law | Linear Haskell and Idris 2 per-field quantities (LINHASKTEX:1714-1725, IDRISQTT:146-199), departed from: here linearity is the type's | internal | linear-ty (data.chiral:360-384) had no caller and only an indexed porttype reached ldatas, so a record holding a port or a one-time state was duplicable at ω (PRB-113). Registration on the q1 field alone, with the field rule enforcing the rest, measured identical to the two-disjunct rule over lib/ and prog/; the walk and its four carrier sums retire. be-peek (E145) takes => under E159 | SH |`
- **Ledger row:**
  `| E<NN> | linear-record | design | **A data type with a quantity-1 field is registered linear at load**, in `lib/module/loader.chiral`, before its fields are judged | SH |`
  The CK table's columns are `E# | Module | State | Title | Track`, and the row
  belongs under `## CK · Checker core` (`docs/elements/ledger.md:78-81`).
- **Size:** 9 files, and the build rule applies. `lib/module/loader.chiral` is
  inside the compiler closure. The rebuild was measured in scratch at one
  generation, about 2 s, converging at `C1 == C2`, because emission is
  untouched.
  - `lib/module/loader.chiral`: about 20 lines added. The q1 scan, and the
    register calls in `load-data` (`:571`) and `load-data-group` (`:605-608`).
    The scratch patch was 54 lines including a fixpoint Shape B does not need.
  - `lib/surface/data.chiral`: `:325-384` deleted, 60 lines.
  - `lib/typing/kernel.chiral`: the comment at `:321-324`.
  - `lib/capability/lincoll.chiral`: comments at `:9-10` and `:25` checked true.
    No code changes.
  - `prog/prapanca/backend.chiral`: `:57` `->` to `=>`, and the comment at
    `:50-54`.
  - `lib/lowering/tal/erase.chiral`: comment at `:125-129`.
  - `tools/test/samples/e145_be_peek_roundtrip.prog`: `:28` and `:30` to `=>`.
  - A new `tools/test/linear-record.sh`, about 160 lines on
    `tools/test/linear-mint.sh`'s plan, and one `run_phase` line in
    `tools/test/run-tests.sh`.
  - Records: the catalog cells for E8 (`:102`, the walk retired) and E145
    (`:465`); ledger `:149`; PRB-113 closed; `status-ledger.md:189` made true;
    `checker-core/CK15`'s roster cell, which names the depth-bounded walk in
    `lib/surface/data.chiral` as part of the judgment.
  - **Gate rows (refuse):** P0 bare `Cap` at ω, the existing control; P1 boxed
    `Cap` at ω; P7 the sponge `(1 st I64)` at ω; P9 the boxed mint through `->`;
    P8 a record nested at ω; P12 a group member at ω over a sibling declared
    later; P6 a recursive tail at ω; P17 a q1 field only in the second arm; P4
    `(Ln Cap)` at ω.
  - **Gate rows (admit):** A1 the box consumed once at 1; A2 a plain record
    cased twice at ω; A3 a q1-tailed vector drained at 1; e145 compiled and run
    to exit 42.
  - **Mutants, each run red:** M1, the registration removed from
    `load-data-group` (every refuse row passes, because `load-source` loads
    every `data` through the group, `parse.chiral:1446`, and so does the
    compiler's `load-source-batched`, `lib/module/load-batch.chiral:112`; the single-declaration
    `load-data` is reached from the indexed-porttype path and `load-items`, and
    it carries the same call for consistency); M2, registration after the field
    check (P8 and P12 pass); M3, the scan reads the first constructor only (P17
    passes); M4, the scan registers on any quantity (A2 refused).
    Unmeasured, and to be run by the build: the four mutants' outcomes.
  ⚑ **The `load-data` call and its line count are dropped, 2026-10-10, by the
  SPEC's D1** (`docs/elements/specs/E242-data-type-with-quantity-1-SPEC.md`
  §3): no input reaches that site, so the loader edit is `load-data-group`
  only, measured at +23 and −3 lines. The four mutants have since been run,
  and their red sets are wider than predicted here (M2 adds P6 and P12r, M3
  adds P6, M4 reddens every row). The SPEC's §4 pins the measured columns.
  - Basis: the scratch patch and both differentials, with the 75-file count
    taken from the differential.
- **Related:** [[records/lenses/problems]] PRB-113; `checker-core/CK15` (E8's
  refusals, still asserted there); `checker-core/CK18` (the boxed mint, closed
  as a consequence); `crypto-primitives/K4`, `K55`, `K19`; GAP-28's row,
  `enforcement/N54`;
  `key-custody/KC17`.
