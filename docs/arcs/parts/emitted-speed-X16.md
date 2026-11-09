---
row: emitted-speed/X16
arc: emitted-speed
title: identical pure, total expressions computed once and identical immutable values sharing one cell, automatically, the types proving the sharing unobservable: CI22 part (a). Sharing across compartments needs a dedication, canonical a key and a dedication (`records/author-calls.md:635`). ⚑ 2026-11-07, `memory-discipline/M3` §9: sharing excludes values of a linear type, since a merged linear cell freed once by `E83` would be freed for every holder
kind: law
origin: new
req: 2, 7
status: draft
updated: 2026-11-08
---

# emitted-speed/X16: value numbering over the typed pool and constant cells in the data section, admitted by type

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

Measured 2026-11-08 at HEAD `6f63dab2`, on `bin/chirality-bin` sha256 prefix
`05e5a73390ca9ce6bc4c8149`. Probes and scripts are in
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/x16/`:
`census.py` and `nullary.py` over `cblob.chiral` (the compiler's flat blob,
1,047,696 B, resolved from `prog/compiler.prog` by `bin/chirality-resolve.sh`)
and `ccblob.chiral` (`crypto/chacha` with the prelude); `p/gen.sh` and the
probes under `p/`. Every compile ran through `bin/chirality` (contained), every
trace through `tools/contain/contain.sh -m 1024 -t 60`. No compiler build, suite
or census ran.

## 1. The obligation

- **The row:** within one function, a pure computation whose copy dominates it
  is computed once, and a constructor value built entirely of literals, or a
  nullary constructor of a cell type, is one cell in the image. Both happen with
  no annotation. A value is merged only when its type proves no holder can
  tell, which excludes a linear value, a value a crossing may write, and a copy
  on the far side of a region scope.
- **Serves:** requirement 7 of [[arcs/emitted-speed-arc]], "**A transformation
  this tree has already written, or one every surveyed compiler ships, reaches
  the shipping path, and what it did to the emitted code is read out of the
  emitted code.**" LLVM, MLton and GHC each ship it (`records/findings.md`
  FD-184 §1 to §4), and `docs/benchmarks/OPT-CANDIDATES-2026-09.md:100-101`
  lists it as A1 and A2, absent. Requirement 2, "**Every transformation this arc
  adds is graded alone before it ships, and the compiler still reproduces
  itself.**", through `E280`'s switch, since the pass fires on the compiler's
  own functions (§2, Probe 1).
- **Not served, measured:** the row's cell names requirements 1 and 8. The
  ChaCha closure holds one dominated repeat, `(- a b)` in `cx-run`, and no
  closed constructor value (Probe 1 over `ccblob.chiral`), so requirement 1's
  round subject moves by nothing; requirement 8's subjects are distinct values,
  and `PoolReadR` is linear (`(1 p (Pool n))`, `lib/ports/pool.port:19`),
  which this row excludes. The arc's `req`
  column owes `2, 7`.
- **Goal:** [[goals/emitted-speed]], condition 2, "**Building a product stops
  forcing an allocation.**", for the cells this row removes (Probe 2).

## 2. What the tree holds

- **Bank:** none holds this concept. Sharing equal values touches shards in
  [[banks/memory]] (the arena), [[banks/erasure]] (what a value's word is) and
  [[banks/attack-position]] Shard 5, and no bank names identity, interning or
  redundancy. A bank is owed (reported; this run writes only this file and an
  `FD` row). The shards below are what such a bank would refract.

| what exists | where | rung | reached by |
|---|---|---|---|
| string literals interned program-wide: `program-lits` dedups every literal of every def, and a literal lowers to its first index, so equal literals are one data-section cell | `lib/lowering/compile-back.chiral:130-131`; `str-index` at `lib/lowering/upper/lower.chiral:288-291`; `ti-lit` at `lib/lowering/tal/ir.chiral:26` | IMPLEMENTED | every compile |
| the image loads at a fixed base, so a data-section cell has an absolute address at link time | `load-base` `lib/lowering/x64/elf.chiral:28`; absolute cell vaddrs `lib/lowering/compile-emit.chiral:140` | IMPLEMENTED | every image |
| a fielded constructor allocates; a nullary constructor of a type with any fielded constructor allocates an 8 B tag cell | the `i-con` arm `lib/lowering/tal/erase.chiral:211-215`, `is-enum` `:74-75` | IMPLEMENTED | every compile; `E265` keeps the nullary case a cell, "anything else is `dc-cell`" (`docs/elements/specs/E265-transparent-one-field-type-single-SPEC.md:165-167`) |
| `fold`, the one shipping pass: constant facts flow down the block tree, each branch handed its parent's facts, calls left alone | `fold-instr` `lib/lowering/upper/optimize.chiral:96-107`, `fold` `:142`; `opt-tfns` `lib/lowering/compile-back.chiral:251-254` | IMPLEMENTED | every compile |
| `dead`'s liveness and the SSA renamer: `droppable?` keeps every `i-call` and fielded `i-con`; `rmap-instr` and `rmap-block` rename registers through a map | `lib/lowering/upper/optimize.chiral:146`, `:171`; `:200-229` | IMPLEMENTED, `dead` unshipped | `specialize-raw` `:255` |
| no CSE or value numbering anywhere | `docs/benchmarks/OPT-CANDIDATES-2026-09.md:100-101` (A1, A2), `:117` (A18), `:124` (A25) | absent | nothing |
| purity is a checked type fact: a crossing at a `->` seat is refused, "effectful application at a pure seat (use => not ->)" (probe `p/eff1.prog`) | the class row `docs/definitions/bug-classes.md:64` | ENFORCED on the bit | the kernel |
| purity is absent at the back end: `NDef` carries name, params, return, erased positions and body; a prim lowers to `i-prim` by name, crossings included (`heap-allocated` is `(=> Unit I64)`, `lib/ports/process.port:36`) | `lib/lowering/lowspec.chiral:56-57`; `mk-calls` `lib/lowering/upper/lower.chiral:259-267` | IMPLEMENTED | every compile |
| the footprint derivation of reached crossings, which would re-derive purity from TAL, is reached by nothing on the shipping path: `eff-lower` is imported only by `lib/module/sig-driver.chiral:24`, which no file imports | `lib/lowering/upper/eff-lower.chiral` | built, unreached | nothing |
| an extern's arrow is honest only for names with a `crossing-wraps` row; 13 port externs carry none, and a `->` redeclaration passes until "extern does not lower" | `docs/definitions/bug-classes.md:87`; `enforcement/N71` `docs/arcs/enforcement-arc.md:625` | specced, `E274` | the loader |
| linearity is a property of the type: a data type with a field at quantity 1 is registered linear; a linear value in a field at quantity omega is refused at load, "load: linear field hd" (probe `p/lin1.prog`, `(List Fd)`) | `is-linear` `lib/typing/kernel.chiral:330-340`, `sig-ldatas` `:248` | IMPLEMENTED | the kernel |
| linearity at the back end: `E83`'s SPEC hands `lu`, the linear types some body builds or cases, from `front-load` to the back end | `docs/elements/specs/E83-alloc-reuse-static-free-reuse-SPEC.md:75` | design | `E83`, unbuilt |
| a typed `i-con` carries its data name and no type arguments | `lib/lowering/upper/lower.chiral:349` | IMPLEMENTED | every compile |
| mutable cells: every buffer constructor, read and write is `=>` under `(st s)`; `arr-get` and `harr-get` are `->`; `buf-get` and `arr-get` both lower to `i-sget`, and `bbuf-get` to the `i-bget` a `Bytes` read uses | `lib/memory/buf.chiral:41-66`, `:47`; `mk-slot-get` `lib/lowering/upper/lower.chiral:237-239` | IMPLEMENTED | `E259` |
| no primitive reads a cell's identity: every `nb-id` peel retypes a pointer as another pointer type (`str->bytes`, `adopt-fd`, `backend-open`, the seal exits); `ti-bptr` appears only in hand-written TAL | `lib/lowering/tal/erase.chiral:119-126`, `:154-155`; `lib/lowering/tal/ir.chiral:34-37` | IMPLEMENTED | `lib/lowering/tal/sys.chiral` (62 lines), `bytes.chiral` (1) |
| `cell-key`, a kernel-only primitive lowering to `nb-id` and returning a cell's word as `I64`, proposed as a memo key changing no verdict | `records/author-calls.md:773` (`unreviewed`); `docs/arcs/parts/checker-core-CK54.md:187`, `:218` | designed, NEEDS-AUTHOR there | nothing |
| a static free keyed to a linear type, and the exclusion this row carries | `docs/arcs/parts/memory-discipline-M3.md:539` (§9.5 question 10); [[banks/attack-position]] Shard 5 `docs/banks/attack-position.md:110-129` | design | `E83`, unbuilt; "Nothing is freed on any compiled path" (`:112`) |
| closed top-level constants rebuilt at every reference, owned by `lowering-and-emit/LE29`, blocked on `enforcement/N23`; building a linear one once would free it twice (PRB-161) | `docs/arcs/lowering-and-emit-arc.md:306`; `records/lenses/problems.md:2240` | open | nothing |
| totality licenses evaluation at generation time; termination refuses only under `(total)` | `docs/definitions/totality.md:21`, `:38`, `:46` | IMPLEMENTED (classifier) | every compile |
| the seat a typed-pool pass takes: after `prune-fix`, where `N23`'s evaluator can run | `docs/arcs/parts/emitted-speed-X11.md:348`, `:358` | designed | `X11` |

### Probe 1: what repeats in the compiler's own source

`census.py` walks every def of the blob with each local binder renamed to a
unique id, arm paths recorded per `case` arm and per `cond` clause (a clause
reached after every earlier test ran). An application counts when its head is a
global the blob declares `->` or a fielded constructor. A **dominated** repeat
is a later copy whose earlier copy's path is a prefix of its own, so every path
reaching it ran the earlier one; a **sibling** repeat sits in another arm, so no
path runs both. Source level, before lowering, with no inliner: `X11` is
unbuilt, so what inlining exposes is unmeasured.

| count | value |
|---|---|
| defs; data types; constructors; linear types (a field at 1, or a porttype) | 1,879; 219; 628; 23 |
| heads declared `->`; heads declared `=>` | 1,615; 78 |
| dominated repeats in functions: pure calls, total and rewrite sites (outermost); constructor applications | **239 and 191**; 23 and 22 (440 B per evaluation) |
| functions holding one | 90 |
| sibling repeats, no single-path saving: pure calls; constructor applications | 395; 167 |
| closed constructor values in function bodies: applications; outermost values; distinct values; functions | 456; **394**; 250; 160 (8,432 B per evaluation of each) |
| nullary constructors of a cell type referenced in function bodies (`nullary.py`), of 124 such constructors; `nil` and `none` among them | **1,303**, 8 B each per evaluation; 612 and 381 |
| closed top-level defs (`LE29`'s): defs; constructor applications inside; bytes per evaluation of all | 187; 8,171; 213,112 B |
| any of the above of a linear type | 0 |

The densest function is `rw-app-disp`, which calls `(app-head t)` at its
scrutinee and 14 more times below it, and `(app-args t nil)`, a fresh list
per call, four times (`lib/lowering/upper/closconv.chiral:1250`). In the ChaCha closure the count
is one dominated `i-prim` repeat and no closed constructor value.

### Probe 2: what one repeat costs, steps and bytes

Each subject runs N iterations between two `heap-allocated` reads;
`tools/bench/step-count.py` single-steps the window at N = 1 and N = 3, and a
row is (N3 − N1) / 2, the form `tools/bench/crypto-kernel.sh:375-401` uses. All
differences came out even.

| subject (`p/gen.sh`) | form | instructions per iteration | bytes; cells per iteration |
|---|---|---|---|
| `call2` | `(+ (sum3 (mk3 i)) (sum3 (mk3 i)))`, `mk3` building three `cons` and a `nil` | 346 | 160; 8 |
| `call1` | the same computed once and let-bound | 187 | 80; 4 |
| `prim2` | `(* (+ i 3) (+ i 3))` | 38 | 0 |
| `prim1` | the same with `(+ i 3)` let-bound | 33 | 0 |
| `konst` | `(sum3 (cons 1 (cons 2 (cons 3 nil))))` built each iteration | 168 | 80; 4 |
| `khoist` | the same list built once and passed as a parameter | 120 | 0 |
| `kglob` | the list as a top-level def, `LE29`'s case | 177 | 80; 4 |

A repeated pure call building four cells costs 159 instructions and 80 B; a
repeated `i-prim` costs 5 instructions; a closed three-element list rebuilt costs
48 instructions and 80 B, the `nil` an 8 B cell (four tag writes per iteration
against six field writes), and through a top-level def 57 instructions and 80 B.

### Probe 3: what the exclusion has to catch

| probe | source | result |
|---|---|---|
| `p/lin3.prog` | `(+ (get (mk 20)) (get (mk 20)))`, `mk : (-> I64 Sp)` over `(data Sp () (sp (1 v I64)))` | checks and runs, exit 40: two identical pure calls each yielding a linear cell, consumed once each |
| `p/lin4.prog` | `(+ (get (app Sp mk 20)) (get (app Sp mk 20)))`, `app : (-> (0 A (type 0)) (-> I64 A) I64 A)` | checks and runs, exit 40: the callee's return is the erased `A`, which lowers to `tt-word` (`lib/lowering/tal/ssa.chiral:17-22`), while the value is a linear `Sp` |
| `p/lin1.prog` | a `(List Fd)` closed twice | refused at load, "linear field hd" |
| `p/alias1.prog` | the literal `"00000000"` passed to `nb-poll` (`(=> Bytes I64 I64 I64)`, `lib/ports/sock.port:74`), then the same literal printed | prints `000000 \0` after the poll: the kernel wrote `revents` (POLLNVAL) into the interned literal every other occurrence reads |

`alias1` is a hole today, independent of this row: three hand-written wrappers
pass a caller's byte cell to a syscall that writes into it, `nb-sys-poll`
(`lib/lowering/tal/sys.chiral:305-312`), `nb-sys-getdents64`, whose comment
reads "Fills the caller's cell" (`:636-646`), and `nb-sys-wait4` (`:468-475`),
so a value the language types as an immutable `Bytes` is written after
construction. PRB-177 holds `nb-poll`'s count past the cell; the in-bounds write
into a shared value is a separate claim and carries no row.

### Prior art

`records/findings.md` FD-184, pinned this run (`LLVMEARLYCSE`, `MLTONCSE`,
`GHCCSE`, `GHCCOREUTILS`, `GHCDATACON`, `OCAMLREPR`, `LEANUTIL`, `HASHCONS06`)
beside `RRPERCEUS`, which the tree held, and FD-177 (Lean 4's pointer-pair
cache, `cell-key`'s precedent).

- Every pinned merger admits a call only when it touches no memory
  (`LLVMEARLYCSE:92`, `:122`) or a primitive declared functional
  (`MLTONCSE:161`), and merges a later copy into a dominating earlier one
  (`LLVMEARLYCSE:9`), division included (`:133`), so a dominated merge needs
  no termination fact. MLton merges every constructor application
  (`MLTONCSE:165`); SML gives immutable values no identity.
- Moving a computation onto a path that did not run it is GHC's
  ok-for-speculation, which requires termination soon, no exception and no
  write (`GHCCOREUTILS:2136-2150`).
- A nullary constructor is one static closure in GHC (`GHCDATACON:217-220`,
  `:310`).
- Identity on immutable values: OCaml leaves `phys_equal` on them to the
  implementation, promising only that it implies structural equality
  (`OCAMLREPR:27-29`); Lean 4 admits an address only into a continuation whose
  result ignores it (`LEANUTIL:102`).
- Run-time hash-consing is a table consulted at every construction that holds
  every value it shares, released only through weak pointers under a
  collector (`HASHCONS06:80`, `:115`, `:300`).
- Reuse by count tests uniqueness at run time where a linear type promises it
  statically (`RRPERCEUS:1124-1129`). No pinned source merges values under a
  static free keyed to a type; this row's exclusion is the tree's own.
- Unpinned: Click (PLDI 1995), Alpern, Wegman and Zadeck (POPL 1988), LLVM GVN
  and NewGVN, GCC FRE, GHC's full laziness (FD-184 NOT SETTLED).

## 3. The delta

1. **A value-numbering pass** on the typed pool: a scoped table walked down the
   `Block` tree the way `fold` walks constant facts, a later instruction taking
   an earlier dominating one's register through the `rmap` renamer. Nothing
   numbers anything today.
2. **The admission rule's facts at the back end.** Purity per global and per
   prim name, which `NDef` does not carry; the linear type set, which only
   `E83`'s unbuilt route carries; operand types, which the typed pool has.
3. **Constant cells.** A data-section cell per distinct closed constructor value
   and per nullary constructor of a cell type, laid out as an arena cell is, and
   referenced as a literal is. Literals have this; constructor values do not.
4. **Two preconditions outside this row**: a crossing never writes into a value
   typed immutable (Probe 3, `alias1`, no owner), and extern honesty over every
   port extern (`E274`).

Runtime hash-consing is outside the delta (§5 question 3).

**Verdict:** a real delta.

## 4. The shapes

### Shape A: value numbering over the typed pool, and constant cells at erase
- **Form:** one pass after `X11`'s inliner on the typed pool, admitting by the
  rule below; and constant cells introduced at erase, where `i-con` already
  becomes `n-cona` (`lib/lowering/tal/erase.chiral:211-215`), into a table built
  beside `program-lits`.
- **Costs:** a table lookup per instruction at compile time; two fact sets
  threaded front to back; one erased instruction form and its emit on both
  conformers. Live ranges grow by the merge, which costs nothing while every
  register is a slot and matters once `X19` allocates registers.
- **Forbids:** merging across sibling arms or out of a loop (no speculation);
  sharing a value the compiler cannot prove equal at compile time.

### Shape B: run-time hash-consing of every immutable cell
- **Form:** every construction of a non-linear cell probes a table keyed by tag
  and field words and returns the existing cell on a hit (`HASHCONS06:115`).
- **Costs:** a hash and a probe on every allocation, on top of the bump it
  replaces only on a hit; a table that holds every cell for the run, since the tree
  has no collector and no weak pointer, and whose entries dangle across an
  `E82` region reset; a table address chosen by a value's content, which for a
  secret is the secret-dependent address `CL7` forbids
  (`.planning/DISPATCH-QUEUE.md:630`); and a table in the index position,
  [[banks/attack-position]] Shard 6, unswept (`docs/banks/attack-position.md:131-134`).
- **Forbids:** region reset of any shared cell; data-independent timing on a
  shared secret value.

### Shape C: CSE on the neutral core before lowering
- **Form:** let-introduce repeated expressions on `NCore`, where every binder's
  quantity is visible (`nc-let q`, `lib/lowering/compile-back.chiral:113`).
- **Costs:** it runs before `X10` and `X11`, so it sees nothing inlining
  exposes; `NCore`'s variables carry an index alone and an annotation drops its
  type (`lib/lowering/lowspec.chiral:38-46`), and `NDef` carries no purity.
- **Forbids:** the post-inlining repeats the row names.

Shape A's constant-cell half has its own alternative: a nullary constructor of a
mixed type as an immediate word, OCaml's representation. That changes what a
`case` reads, which is `X1`'s representation question (`E265` keeps it a cell),
so this row takes the static cell, GHC's form.

## 5. The call

- **Chosen:** Shape A, because it is the form every pinned compiler ships
  (FD-184 §1 to §4), it reaches the repeats inlining exposes, and its admission
  rule reads facts the typed pool already holds or that one carrier supplies.
  Shape B is refused on cost and on two positions this row cannot hold. Shape C
  is refused because it runs before the inliner.

**The admission rule.** A typed instruction `i` defining `d` takes the register
`d'` of an earlier instruction `i'`, with `d` renamed to `d'` in everything `i`
dominates, iff:

1. `i'` dominates `i`: earlier in the same instruction run, or in an enclosing
   block on the path; a branch inherits its parent's table, siblings share
   nothing;
2. the keys agree: `i-const` by type and value; `i-prim` by op over equal
   operands, the prim's extern declared `->`; `i-call` by callee over equal
   operands, the callee a global declared `->` other than a closure dispatcher;
   `i-con` by data name, constructor and operands, the constructor resolved
   through its own data type (`E294`); `i-blen` and `i-bget` on an operand typed
   `tt-bytes` or `tt-str`; `i-sget` on `Arr` or `Harr` alone;
3. `d`'s type is neither linear (the kernel's registry, `sig-ldatas` with the
   linear atoms) nor `tt-word`;
4. `i` is never `i-bnew`, `i-bput` or `i-sput`, and the table is emptied at an
   `E82` scope boundary.

**How the types prove a shared cell is never linear.** Rule 3 refuses every
linear result, `lin3`'s `(mk 20)`, so two linear values are never merged.
`tt-word` is refused because the instantiation is erased: `lin4` returns a
linear `Sp` through `A`. A non-linear value never holds a linear one, since the
loader refuses a linear value in a field at omega (`lin1`). And a non-linear
instruction cannot recur over the same linear operand register, because a checked
program uses each linear register once. So no merged cell is linear and none
contains a linear cell twice. A constant cell is non-linear by the same rule 3,
and `E83`'s free runs only at a boxed case of a linear type and admits only a
base inside `[heapbase, heapptr)` (`docs/banks/attack-position.md:118`), so a
data-section cell never reaches it. The argument rests on the linear holes
`E83` itself waits on (`docs/banks/attack-position.md:116`).

**Why no holder can tell.** No primitive reads a cell's word as data (§2);
merged values are immutable by type with rule 2's two reads restricted to
immutable operands; the only writer into an immutable-typed cell is the hole of
Probe 3, a precondition. Allocation is visible through `heap-allocated`, a `=>`
cost port, by design.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Is totality needed? | RESOLVED: only to move a computation, which this row does not do | a dominated merge removes a copy that would have run (`LLVMEARLYCSE:9`, `:133`); moving needs ok-for-speculation (`GHCCOREUTILS:2136-2150`). Sibling repeats save no step on any path (Probe 1: 395 and 167). A closed constant needs no evaluation, so its cell needs no termination fact (`docs/definitions/totality.md:21`) |
| 2 | Hoisting a non-constant invariant out of a self tail call | Not taken; a roster row is owed if wanted | it needs a termination fact (the loop may run zero times) and a new parameter, `X3`'s argument shape (`docs/arcs/parts/emitted-speed-X3.md`); A18 stays listed (`docs/benchmarks/OPT-CANDIDATES-2026-09.md:117`). Reported |
| 3 | Run-time sharing of equal values the compiler cannot prove equal | DEFERRED(`emitted-speed/X17`) | a constructor is a pure, total function, so a run-time table of its results is `X17`'s memo, under its cost grade, the cache law and `CL7`'s rule (`docs/arcs/emitted-speed-arc.md:580`); no pinned compiler hash-conses implicitly, `HASHCONS06` being a library a program opts into (`:80`) |
| 4 | Sharing across compartments (`records/author-calls.md:635`) | RESOLVED: never reached | every merge and every constant cell stays inside one image and one run; a compartment is a custody boundary (`docs/decisions/decision-ceremony.md:195-201`), and sharing across programs is `X17`'s ("across programs under the mark of the function", `docs/arcs/emitted-speed-arc.md:580`) |
| 5 | Where purity comes from at the back end | RESOLVED: the kernel's arrow per global and per extern, carried front to back as one name set beside `E83`'s `lu` | the arrow is checked (`docs/definitions/bug-classes.md:64`, probe `eff1`); the footprint derivation is unreached (§2). Its soundness for externs is `E274`'s (`docs/arcs/enforcement-arc.md:625`) |
| 6 | The seat | RESOLVED: the typed pool after `prune-fix`, after `X11`'s inliner and `E264`'s unboxing, before erase | the row says after inlining; `X11`'s seat (`docs/arcs/parts/emitted-speed-X11.md:348`); after `E264` so sharing sees only the cells that survive it |
| 7 | One data-section mechanism with `LE29` | RESOLVED: this row builds the constant cell for constructor values of literals; `LE29` keeps closed defs whose bodies need evaluation and uses the same cell for constructor-only bodies | one mechanism stated once (`.planning/protocol/tone.md:75`); `LE29`'s cell leaves "the data section or on first use" to its design (`docs/arcs/lowering-and-emit-arc.md:306`). `LE29`'s cell owes a revisit naming this. Reported |
| 8 | The value check | DEFERRED(`enforcement/N23`, `enforcement/N43`) | each merge is a before-and-after pair on one TFn; a failure refuses the compile (`records/author-calls.md:558`), as `X11` defers it (`docs/arcs/parts/emitted-speed-X11.md:358`) |
| 9 | The grade | DEFERRED(`E280`) | requirement 2, the pass graded alone |
| 10 | A crossing writing into a value typed immutable (Probe 3, `alias1`) | precondition, reported as a hole with no row | sharing widens it from interned literals to every merged `Bytes`; the repair (the three wrappers taking a buffer type, or copying) belongs to another row |
| 11 | `cell-key` (`records/author-calls.md:773`) | input to that call | if admitted, its contract states what `OCAMLREPR:27-29` states: equal immutable values may or may not share a key. This row only adds hits to `CK54`'s memo |

## 5a. The position sweep: [[banks/attack-position]] Shard 5

A merged cell has two holders, so the release classes reach it; a constant cell
sits outside the arena, so the wrong-release class reaches it.

| class | CWE (`CVCWECSV`) | applies | how this design holds it |
|---|---|---|---|
| use after release | 416, 825, 672 | yes: one holder's cell released under the other | type: rule 3 (no linear result, no `tt-word`); construction: the table emptied at an `E82` scope boundary, constant cells under no region |
| second release | 415, 1341 | yes: a merged linear cell freed by each consumer (`lin3`, `lin4` are the shape) | type: rule 3 |
| release of what the allocator did not hand out | 763, 761, 590, 762 | yes, for a constant cell | type: constant cells are non-linear, and the free runs only at a boxed case of a linear type; gate: `E83`'s bound check exits 3 on a base outside the arena (`docs/banks/attack-position.md:118`) |
| allocator metadata overwritten | 122 | no new metadata; constant cells sit beside literals | limit: an overrun from a literal into a neighbouring constant cell is PRB-177's route, its owner's |
| bytes left in a reused cell; read before written | 226, 244, 14; 908 | no: nothing is reused | none needed |
| read at another type | 843 | yes: two types declaring one constructor name | construction: keys carry the data name, resolved through its own type (`E294`) |
| held past last use | 401 | yes, bounded | construction: constant cells bounded by the program text (250 distinct in the compiler's functions); no run-time table (Shape B refused) |
| growth without a bound | 1325, 770 | only under Shape B | construction: refused |
| size that wraps; allocator re-entered | 680, 190; 1265 | no | none needed |
| shared between threads | 366 | immutable cells, read-only by type | limit: holds once Probe 3's hole closes |
| a count kept wrong | 911 | no: sharing counts no holders | construction: the exclusion is a type rule |
| crossing a region mark | none pinned | yes: a copy inside a scope merged with one outside | construction: rule 4 |

Classes the sweep finds outside Shard 5, for [[bug-classes]]: modification of
assumed-immutable data, CWE 471 (`CVCWECSV:403`), Probe 3's hole; an optimizer
removing a deliberate recomputation, CWE 1037 (`CVCWECSV:712`), which this pass
would do to any recomputation kept as a fault check, and a grep of `lib/` and
`docs/` for one finds none; and inefficient algorithmic complexity, CWE 407
(`CVCWECSV:352`), the hash-flooding class Shape B would bring with Shard 6.

## 6. The mint packet

- **Elements:** two. The pass and the constant cell share the admission law
  stated in §5 and constrain nothing else in each other: one is a pool pass, the
  other an erase form, a table and an emit, and each is graded alone.
  `LE29` consumes the second.
- **Band:** `UNASSIGNED`. The arc holds no reserved block and mints the next
  free number tree-wide.
- **Catalog row (pass):**
  `| E<NN> | **Value numbering over the typed pool: a pure computation is computed once where an earlier copy dominates it.** One pass after X11's inliner and E264's unboxing walks each TFn's block tree with a scoped table, a branch inheriting its parent's, siblings sharing nothing; an instruction takes an earlier register when keys agree (i-const; i-prim of a prim declared ->; i-call of a global declared -> with closure dispatchers excluded; i-con by data name and constructor; i-blen and i-bget over tt-bytes or tt-str; i-sget over Arr or Harr) and its result is neither linear nor tt-word, renaming through the rmap renamer. Never i-bnew, i-bput, i-sput; the table emptied at a region scope. Purity per global and prim and the linear set reach the back end as name sets beside E83's lu. No computation moves to a path that did not run it | law | LLVM EarlyCSE (LLVMEARLYCSE:9, :92, :122); MLton commonSubexp (MLTONCSE:161, :165); GHC CSE (GHCCSE:174-177); GHC ok-for-speculation as the licence not taken (GHCCOREUTILS:2136-2150); FD-184 | published-pattern | requirement 7 of the emitted-speed arc, a transformation every surveyed compiler ships; requirement 2, firing on 191 rewrite sites in 90 of the compiler's functions by a source census; a repeated pure call building four cells measured at 159 instructions and 80 B, a repeated i-prim at 5 instructions, 2026-11-08; candidates A1, A2 (docs/benchmarks/OPT-CANDIDATES-2026-09.md:100-101); designed by emitted-speed/X16 | SH |`
- **Ledger row (pass):**
  `| E<NN> | lowering | design | Value numbering over the typed pool after prune-fix, after X11 and E264, under the admission rule of docs/arcs/parts/emitted-speed-X16.md §5; purity and linear name sets front to back; behind E280's switch and shipped after its grade; each merge a value-checked rewrite under N23. Check: a native gate with rows: call2 against call1 at equal instructions and bytes, prim2 against prim1, lin3 and lin4 unmerged and exiting 40, heap-allocated twice unmerged, a buf-get pair across a buf-put unmerged, a sibling pair unmerged; mutants dropping rule 3, rule 4 and the purity test each red; the BUILD RULE converging at C2 == C3, since the pass changes the compiler's own emission | SH |`
- **Catalog row (constant cell):**
  `| E<NN> | **Constant cells: a constructor value built of literals, and a nullary constructor of a cell type, is one cell in the image.** At erase an i-con of a non-linear data type whose operands are literals or constant cells, or which is nullary in a type erase boxes, becomes a reference to one data-section cell per distinct data name, constructor and field words, laid out [tag][fields] at an absolute address beside the literal table, deduplicated program-wide as program-lits is; the erased TAL gains one reference form and each Mach conformer its emit. A case reads it as it reads an arena cell; no free reaches it | law | GHC precomputed static closures (GHCDATACON:217-220, :310); MLton globals in scope everywhere (MLTONCSE:169); this tree's interned literals (lib/lowering/compile-back.chiral:130-131); FD-184 | published-pattern | goal condition 2 of emitted-speed: a closed three-element list rebuilt costs 48 instructions and 80 B per evaluation, its nil an 8 B cell, measured 2026-11-08; 394 closed constructor values and 1,303 nullary cell references in the compiler's functions by a source census; consumed by lowering-and-emit/LE29; candidate A25 (docs/benchmarks/OPT-CANDIDATES-2026-09.md:124); designed by emitted-speed/X16 | SH |`
- **Ledger row (constant cell):**
  `| E<NN> | erase | design | Constant cells at erase for closed constructor values and nullary constructors of cell types, non-linear only, a program-wide table beside program-lits, one erased reference form, emitted on the x64 and listing conformers at absolute addresses. Check: a native gate with rows: konst at 0 B per iteration, a nil-only loop at 0 B, two types sharing a constructor name kept apart, a linear nullary or closed value left on the arena, the BUILD RULE converging at C2 == C3 | SH |`
- **Size:** the pass about 450 lines over 6 files (a new module under
  `lib/lowering/upper/` of about 180, the carriers in `compile-front.chiral` and
  `lowspec.chiral` about 40, `compile-back.chiral` and `passes.chiral` about 15,
  a judge and its front end about 200); the constant cell about 400 lines over
  about 10 files (`erase.chiral`, `ir.chiral`, `compile-back.chiral`,
  `compile-emit.chiral`, `mach/mach.chiral`, `mach/emit-core.chiral`,
  `x64/mach.chiral`, `listing/mach.chiral`, the walkers exhaustive over
  `TInstr`, a judge). An estimate from the files named and the sizes of
  `program-lits` and `fold`; no prototype ran.
- **Order against the specced lowering elements sharing files:** `E265`,
  `E263`, `E264` (the promotion order at `.planning/DISPATCH-QUEUE.md:1273`),
  then `E266`, `E267` and `E294`, then `X11`'s element, then the pass; the
  constant cell after `E294` and `E265`, since its erase arm reads `E294`'s
  constructor resolution and `E265`'s classifier, and after `E266`, which edits
  `emit-core.chiral` and both conformers. `X18`, blocked on
  `records/author-calls.md:775`, lands after either element: a join body takes
  the table at the join's binding point, which `X18`'s SPEC writes into the
  pass's walker.
- **Preconditions before either builds:** Probe 3's hole closed (no row);
  `E274`'s extern honesty; `E280`'s switch; `N23` for the value check.
- **Related:** [[arcs/emitted-speed-arc]] `X11`, `X17`, `X18`;
  [[arcs/lowering-and-emit-arc]] `LE29`; [[arcs/memory-discipline-arc]] `M3`;
  [[arcs/enforcement-arc]] `N23`, `N71`; `records/findings.md` FD-184.
