---
row: emitted-speed/X1
arc: emitted-speed
title: the transparent single-constructor product: whether a one-constructor data type is a cell at all, what `is-enum` (`lib/lowering/tal/erase.chiral:75`) decides in place of boxing every fielded constructor, and what carries the fields when the value stays unboxed
kind: decision
origin: new
req: 8
status: draft
updated: 2026-11-07
---

# emitted-speed/X1: the transparent single-constructor product

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** a representation rule per data type, decided at erasure where
  `is-enum` decides today: which single-constructor types are no cell at all,
  and what carries their fields when they are not. `X3` already removes cells
  per value; this row owns only what a per-type decision adds beyond that.
- **Serves:** requirement 8 of [[arcs/emitted-speed-arc]], "**A product off the round
  subject stops costing a cell where its measured consumer meets it.**"
  (`docs/arcs/emitted-speed-arc.md:321`), whose first half is `w1`'s `listW` and
  `closure` (§2). The arc moved the row there from requirement 1 at `ES-04`.
- **Goal:** [[goals/emitted-speed]], condition 2, "**Building a product stops
  forcing an allocation.**"
- **Handed down.** `X2`: a transparent product crosses a direct call in n words,
  and "cannot cross a closure call or sit at a type variable without a box"
  (`docs/arcs/parts/emitted-speed-X2.md:395-401`). `X3`: the pass "leaves every
  type a cell type and removes cells per site; `X1` keeps the representation
  question" (`docs/arcs/parts/emitted-speed-X3.md:439`, question 10).
- **Origin.** `F24` in [[benchmarks/OPT-CANDIDATES-2026-09]], "represents a
  one-constructor type as its fields with no tag and no cell"
  (`docs/benchmarks/OPT-CANDIDATES-2026-09.md:476`).

## 2. What the tree holds

Measured 2026-11-07 against `HEAD` `f91daa76`, code read from `git archive HEAD`
into this session's scratchpad. Probes ran on `bin/chirality-bin` from `HEAD`,
sha256 prefix `de80e2bae70342274f25b6ec` (the binary `X3`'s audit measured), one
compile at a time, `/proc/loadavg` 0.72 with a build running beside it. The audit re-ran `w1` at `HEAD` `3158545f` on the same binary: the same three figures.

- **Bank:** none holds this concept. [[banks/erasure]] holds representation-shape
  erasure for closures as shard E (`docs/banks/erasure.md:82`) and the uniform
  erased word as shard F (`:83`), and quantity erasure as shard A (`:78`); none
  of them names a data type's cell. The arc records the absence
  (`docs/arcs/emitted-speed-arc.md:110`), and `X2` and `X3` set the bank as owed
  once `X1` settles (`emitted-speed-X2.md:48-56`, `emitted-speed-X3.md:55-61`).
  ⚑ This run is confined to its one artifact and builds no bank. The owed bank
  now has its three shards designed: the form (`X2`), the per-value pass (`X3`),
  and the per-type rule (§5 here).

### The representation decision as built

| what exists | where | rung | reached by |
|---|---|---|---|
| `all-nullary`, true on the empty list | `lib/lowering/tal/erase.chiral:69-71`, the `nil` arm at `:70` | IMPLEMENTED | `is-enum` |
| `is-enum`: a type found with every constructor nullary is an immediate tag; any fielded constructor boxes the whole type | `erase.chiral:74-75` | IMPLEMENTED | the `i-con` arm and `boxed-of` |
| the `i-con` arm: `n-con` for an enum, `n-cona` with every field otherwise | `erase.chiral:198-202` | IMPLEMENTED | every constructor the lowering emits |
| `boxed-of`: a `case` is boxed iff its first branch's type is no enum | `erase.chiral:79-83`, used at `:248` | IMPLEMENTED | every `tt-case` |
| `is-enum` has two callers, `boxed-of` and the `i-con` arm; the rule's one other statement in `lib/`, `prog/` or `tools/` is a comment, naming no predicate | `erase.chiral:83`, `:200`; `lib/lowering/tal/ir.chiral:5-7` | grep, 2026-11-07 | nothing |
| the cell: `x-galo` sizes it `8 * (1 + fields)` | `lib/lowering/x64/mach.chiral:515-517` | IMPLEMENTED | `ti-cona` |
| a boxed `case` loads the tag and compares before it binds the fields, one constructor or many | `lib/lowering/mach/emit-core.chiral:487-516`, the `mach-lsb` load at `:514` | IMPLEMENTED | every boxed `ti-tcase` |
| `i-con` takes registers already computed, so a constructor never wraps an unevaluated argument; the language is strict (`docs/benchmarks/OPT-CANDIDATES-2026-09.md:207`) | `lib/lowering/tal/ssa.chiral:30` | IMPLEMENTED | lowering |
| a data type lowers with every field, its quantity read and dropped | `field-tys->n`, `lib/lowering/compile-front.chiral:374-380`, the `(field q fn fty)` arm at `:377` | IMPLEMENTED | `datas->n` |
| an indexed porttype loads as a constructorless linear data | `lib/surface/parse.chiral:785-794` | IMPLEMENTED | `Pool` and every indexed porttype |
| the `rmap-*` SSA renamer over typed TAL | `lib/lowering/upper/optimize.chiral:196-217` | written | `specialize-raw`, reached by nothing (arc §3) |
| the one hand-authored routine that reads a single-constructor cell: `nb-bover-t` unwraps `Cover` and `Pix` by `ti-tcase 1 true` and `ti-tcase 2 true` | `lib/lowering/tal/bytes.chiral:777-781`, its header at `:645-649`; the types at `lib/prelude/prelude.chiral:128-129` | IMPLEMENTED, gated by Phase 33 | `bover` through `prim2lib-table` |

**Who else reads the empty constructor list.** `E82`'s SPEC puts "a data type
with at least one constructor, all nullary" in its word row and refuses "any
other data with no constructor ('a constructorless carrier')"
(`docs/elements/specs/E82-alloc-region-named-scope-reset-SPEC.md:276`, `:288`),
and records that `is-enum` "answers `all-nullary`, true on an empty list", so
"the classifier tests the constructor list itself" (`:124`). `E259`'s SPEC reads
a carrier as a name "the `CEnv` declares ... with no constructor"
(`docs/elements/specs/E259-region-indexed-buffer-SPEC.md:58`), and its five
carriers are constructorless (`:137`; in the working tree,
`lib/memory/buf.chiral:34`). Today `is-enum`'s answer on such a type changes no
byte: a constructorless type has no `i-con` and no `case` arm, and `boxed-of` on
no branches answers false (`erase.chiral:80`). It is a wrong label with no
consumer.

### The census: single-constructor types by field count

A scratch parser read every `(data …)` form under `lib/` and `prog/` at `HEAD`:
574 declarations over 545 names.

| class | declarations |
|---|---|
| enum, every constructor nullary | 28 |
| a sum with a fielded constructor | 278 |
| one constructor, two fields | 104 |
| one constructor, three fields or more | 149 |
| **one constructor, one field** | **15** |
| constructorless | 0 written as `data`; the carriers arrive as porttypes (`parse.chiral:785-794`) and, in the working tree, as `E259`'s |
| a field at quantity 0 | 0 |

The fifteen: `Seat` (`lib/surface/syntax.chiral:14`, "the effect seat: a
one-field record over the Pi's row", `:12`), `VSeat`
(`lib/typing/kernel.chiral:39`), `Prog` (`lib/lowering/tal/ssa.chiral:41`),
`Cover` and `Pix` (`prelude.chiral:128-129`), `KeySeq` and `Keymap`
(`lib/ports/tty.port:22-23`), `SysReg`, `Frozen`, `RendererFn`, `RevealR`,
`Builder`, `Oracle`, `DiffExpect`, `Mark`. Seven of them (`Seat`, `VSeat`,
`Prog`, `Cover`, `Pix`, `KeySeq`, `Keymap`) are declared in files inside
`prog/compiler.prog`'s import closure of 62 files, so a rule over them changes
the compiler's own emission. None carries a quantity-1 field. Of the externs,
two name a one-field type: `bover` (`prelude.chiral:130`), lowered to
`nb-bover-t`, and `secret-reveal` (`lib/capability/secret.chiral:41`), which no
`prim2lib-table` row lowers. Of the 33 one-field `ti-cona` forms in hand TAL, a
grep finds every one in `sys.chiral`, and none builds a type from the fifteen,
since no lowered extern returns one; the tag-1 and tag-2 forms are sum arms.

**A quantity-0 field occupies a word.** Probe `w2`: `(data V () (v (0 n I64) (x
I64)))`, built and taken apart 1,000 times through two direct calls, allocates
**24,000 B**, three words a cell. No declaration in the tree has such a field
(census), so the gap has no consumer today.

### Probe `w1`: where a one-field cell survives `X3`

`(data W () (w (x I64)))`, each subject 1,000 iterations, `heap-allocated`
(`lib/ports/process.port:36`) read around it, every checksum 500,500.

| subject | what the `W` meets | bytes | after `X3` |
|---|---|---|---|
| `direct` | `(unw (mkw i))`, two direct calls | 16,000 | 0: `RET(mkw)` and `FLAT(unw, v)` (`emitted-speed-X3.md:233-249`) |
| `listW` | a `(List W)` built and summed | 40,008 | 40,008: an element of `List` sits at a type variable, which `X3` leaves a cell (`:328-335`) |
| `listI64` | the same list over `I64` | 24,008 | control |
| `closure` | `mkw` passed as a value and called through `$apply` | 16,000 | 16,000: the dispatcher arm calls the wrapper (`:269-273`) |

So a one-field cell costs 16 B a value, and `listW` minus `listI64` is exactly
the 1,000 cells. `X3` removes it across a direct call and nowhere else.

### Prior art

`FD-153` (`records/findings.md:5119`) pinned the multi-word return and pins no
source on a per-type rule. Three were read today and are **not pinned**; the
pins are owed research, and §4 and §5 rest on them only as stated here.

- **GHC `newtype`.** The Haskell 2010 report, chapter 4 (fetched 2026-11-07,
  sha256 prefix `b1075e131ff6cb24`): a newtype "introduces a new type whose
  representation is the same as an existing type", its coercions "may be
  implemented without execution time overhead", and "the newtype constructor N
  is unlifted, so that N ⊥ is the same as ⊥". The difference from `data` is
  laziness. A strict language has no such difference, so in this tree a
  one-field single-constructor type is a newtype already in meaning.
- **OCaml `[@@unboxed]`.** The 5.2.0 manual source,
  `manual/src/refman/extensions/attributes.etex` (sha256 prefix
  `3868b358dc63a6a7`), lines 271-280: allowed when "the type is a single-field
  record or a concrete type with a single constructor that has a single
  argument", and it "removes the block ... a value of this type is physically
  equal to its argument". The one restriction is on GADTs, "the argument must
  not be an existential variable", (⚑ FD-156: the pinned manual states this restriction and gives no reason, OC52ATTR; the reason that follows is unpinned) which exists because OCaml's float arrays
  depend on knowing a value's representation. This tree has one erased word for
  every type (shard F) and no flat float array.
- **MLton `simplifyTypes`.** `mlton/ssa/simplify-types.fun` at MLton commit
  `5fe94339`, the commit `FD-153` pins MLton at (sha256 prefix
  `3ccc7ad190a21991`): a constructor is "Transparent: it is the only variant in
  its datatype" (`:29`), and the datatype is replaced by `Type.tuple args`
  (`:353-356`) for any field count. For one field the tuple is the field. For
  more it is a tagless tuple, which `flatten` then unboxes per use
  (`MLTONFLATTEN:11`). MLton keeps a datatype whose argument mentions itself
  through an array (`:35-41`, `:430-438`), because it replaces the type at the
  type level; this tree would change the erased form only and keep the typed
  name.

## 3. The delta

Subtracting `X2` and `X3` leaves three things.

1. **Two fields or more: nothing.** A per-type "never a cell" is impossible: `X2`
   forbids an n-word value at `$apply_n` and at a type variable
   (`emitted-speed-X2.md:395-401`). A per-type "a cell only at a one-word seam"
   is what `X3`'s fixpoint already computes per value, with the wrapper at the
   seams (`emitted-speed-X3.md:259-279`). `Q4` and `St`, requirement 1's two
   products, have four and sixteen fields
   (`emitted-speed-X3.md:67-69`), and every figure in `X3`'s table (`:409-418`)
   stays where it is with or without a per-type rule.
2. **One field: a real residue.** A one-field value is one word whatever its
   field is (shard F), so `X2`'s constraint does not reach it: the field's word
   can stand for the value at a closure, at a type variable and inside another
   value's field. `X3` leaves those cells (`w1`'s `listW` and `closure`), and
   pays a tag load and compare at every `case` on one (`emit-core.chiral:514`).
   Nothing in the tree represents a one-field type as its field.
3. **The empty constructor list is read as an enum.** Inert today (§2), it
   becomes a hazard the moment the classifier grows a class: a predicate that
   reads "one word, no cell" off `all-nullary` puts `E259`'s carriers and every
   indexed porttype into it. `E82` and `E259` already test the list itself.

The quantity-0 field (`w2`) is a per-type representation gap too, with no
declaration to serve. It is recorded here and is out of this row (§5, 5).

**Verdict:** a real delta, narrower than the row as written. Items 1 to 3 rescope
`X1` to the one-field rule and the classifier it needs. The two-field-and-up
half of the row is subsumed by `X3` under `X2`'s sentence.

## 4. The shapes

### Shape A: record the row subsumed by `X3`, change nothing

- **Form.** `is-enum` stays. Every fielded type stays a cell type; `X3` removes
  cells per value.
- **Costs.** Nothing.
- **Forbids.** A one-field value without a cell at a closure, a type variable or
  a field: 16 B a value and a tag compare a `case`, on `Seat` inside every
  `Term` that carries one and on every `(List W)` element. It leaves `E200`'s
  idiom, two one-field types so "no call site can swap them"
  (`docs/definitions/status-ledger.md:201`), paying a cell each for
  a distinction that exists only in the type.

### Shape B: the one-field type is its field

- **Form.** The classifier answers one of four classes, reading the constructor
  list itself:
  - **carrier**: no constructor. The word is whatever routine made it; erasure
    emits nothing for it, as today. Named so that no other class absorbs it,
    which is what `E82` (`SPEC:124`) and `E259` (`SPEC:58`) assume.
  - **enum**: at least one constructor, all nullary. As today.
  - **transparent**: exactly one constructor with exactly one lowered field. An
    `i-con` erases to no instruction, its `dst` renamed to its one source; a
    `tt-case` on it erases to its branch, the branch's one field register renamed
    to the scrutinee. No tag, no cell, no load. A default beside that branch is dead and drops; a case with a default alone binds nothing and erases as today.
  - **cell**: everything else, as today.
  The renaming is per function, computed before the function erases, with chains
  resolved (a `W` over a `W2` over `I64`), in the manner of the `rmap-*` renamer
  (`optimize.chiral:196-217`). Typed TAL is untouched: the register keeps its
  `tt-data` type above the seam, `tal-ty=?` is never asked anything new (it compares `tt-data` by name, `lib/lowering/tal/check.chiral:74-75`), and
  `fold`, the checker and the interpreter see what they see today.
- **Why it is sound here.** The language is strict, so the newtype/data
  difference GHC draws does not exist (prior art). Every type erases to one word,
  so the field's word fits every seat the value's word fitted, which is the
  `X2` constraint failing to apply. A recursive one-field type (`(data R () (r
  (kids (List R))))`) needs no MLton-style exception, because only the erased
  form changes and the typed name stays. A quantity-1 field keeps its count,
  since renaming neither duplicates nor drops a use.
- **Costs.** `erase.chiral`: the classifier, the two arms, the renaming. One hand
  routine, `nb-bover-t`, loses its two unwraps (`bytes.chiral:777-781`) and the
  header at `:645-649` stops being true of any routine. Seven of the fifteen
  types sit in the compiler's closure, so the compiler's own emission changes and
  the BUILD RULE runs to `C2 == C3`
  (`docs/definitions/working-discipline.md:35-41`). `X3`'s candidate set reads
  "one field or more" (`emitted-speed-X3.md:233-234`); once this lands a
  transparent type is no product to `X3`, one condition in whichever of the two
  builds second.
- **Forbids.** Any hand routine or lowered extern that reads or builds a one-field type as a cell. One reads, `nb-bover-t`;
  the one extern result among the fifteen, `secret-reveal`'s `RevealR`, is lowered by no row (no line under `lib/lowering/` names it).
  A row that lowers one later meets the field word, and the SPEC owes the check that says so at the seam.

### Shape C: every single-constructor type transparent, as MLton's `simplifyTypes`

- **Form.** Every single-constructor type erases to "its fields", one word for
  one field and n words for n.
- **Forbids.** The `$apply_n` and type-variable seams for n of two or more, by
  `X2`'s rule. Where the seams are excepted, the remainder is `X3`'s per-value
  fixpoint restated per type, and MLton itself needs `flatten` after
  `simplifyTypes` to get it (`MLTONFLATTEN:11`). Refused as a duplicate of `X3`.

### Shape D: a tagless cell for every single-constructor type

- **Form.** MLton's other half: a single-constructor cell drops its tag word,
  `8 * fields` B in place of `8 * (1 + fields)`. A `Pair` goes from 24 B to 16,
  a `Q4` from 40 to 32.
- **Costs.** Every hand routine that builds or reads a single-constructor cell
  moves its field offsets: `nb-pool-read`'s `PoolReadR` (`sys.chiral:1177`),
  `prog/prapanca/backend.chiral:55`'s cell, `nb-bover-t`. The emitter's boxed
  `case` learns a tagless arm.
- **Forbids.** Nothing new. It also stops no allocation: a cell built is still a
  cell, and requirement 1 counts bytes to zero. It shrinks cells and serves no
  observable this arc or goal condition 2 states.

## 5. The call

- **Chosen: Shape B, with the two-field-and-up half of the row recorded as
  subsumed by `X3`.** Four reasons.
  1. For two fields or more, `X2`'s sentence leaves a per-type rule nothing that
     `X3` does not do per value (§3, 1). Shape C is that duplicate.
  2. For one field, the constraint does not apply and the cell has no purpose:
     strict evaluation makes the type a newtype in meaning, and GHC and OCaml
     both remove the block for exactly this shape (prior art). Shape A leaves a
     16 B cell at every seam `X3` cannot reach, measured (`w1`).
  3. Shape B touches one file of the compiler and one hand routine, and the
     typed half of the pipeline not at all.
  4. Shape D stops no allocation and edits the hand-authored floor at three
     routines to shrink cells.

**What it moves, measured or not.**

| site | today | after `X3` | after `X3` and this row |
|---|---|---|---|
| `sD` per block | 4,696 B | 1,496 B, 0 with `X13` | the same; no one-field type is on the path |
| `w1` `direct` | 16,000 B | 0 | 0 |
| `w1` `listW` | 40,008 B | 40,008 B | 24,008 B, equal to `listI64` |
| `w1` `closure` | 16,000 B | 16,000 B | 0 |
| a `bover` call | 32 B for its `Cover` and `Pix` cells, the 16 B each `w1` measures for a one-field cell, before its output | 32 B unless the caller's construction is direct | 0, the output cell alone |
| the self-compile | `Seat`, `VSeat` and `Prog` cells | not measured | not measured; the gate owes the figure |

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Whether a one-constructor type with two fields or more is a cell, per type | RESOLVED: yes at every one-word seam, and `X3` removes it elsewhere per value; no per-type rule | `emitted-speed-X2.md:395-401`; `emitted-speed-X3.md:259-279`, `:442` |
| 2 | Whether a one-constructor type with one field is a cell | RESOLVED: no, it is its field's word everywhere | §4 Shape B; strictness (`OPT-CANDIDATES-2026-09.md:207`), shard F (`docs/banks/erasure.md:83`); GHC and OCaml as read (owed pins, 7) |
| 3 | What `is-enum` becomes | RESOLVED: a four-class classifier reading the constructor list itself, the empty list its own class | `erase.chiral:70`; `E82` SPEC `:124`, `:288`; `E259` SPEC `:58` |
| 4 | How the erased form says "this register is that one" | RESOLVED: renaming at erasure, no instruction. The tree has no move in `TInstr` (`ir.chiral:19-34`); a call into `nb-id`, as `str->bytes` erases (`erase.chiral:119`), would put a call at every construction and every `case`, the per-value cost the rule exists to remove | `rmap-*` at `optimize.chiral:196-217` is the precedent; the walk's seat inside `erase-fn` (`erase.chiral:276`) is the SPEC's |
| 5 | A quantity-0 field taking a word in the cell | RESOLVED: out of this row | `w2` measures 24 B for one runtime field; the census finds no such field in the tree, so a rule has no consumer. Shard A's gap at data fields, for the owed bank to carry. Lean 4 counts run-time relevant fields (row 7) and would class `w2`'s `V` transparent; with no such declaration the two counts agree on every type in the tree |
| 6 | The tagless cell, Shape D | RESOLVED: refused for this arc | it moves no allocation figure (§4 Shape D) |
| 7 | Pins for GHC's newtype, OCaml's `[@@unboxed]`, MLton's `simplifyTypes` and Lean 4's trivial wrapper | owed research, a `research` run | the first three read 2026-11-07 with sha256 prefixes in §2. Lean 4's language reference, Inductive Types §4.4.4.3 "Trivial Wrappers" (fetched by the audit 2026-11-07, sha256 prefix `4861e227eb559edf`), reads a type with "exactly one constructor and that constructor has exactly one run-time relevant parameter" as "represented identically to their constructor's parameter", in a strict language, and conditions it on the type's definition being visible where it is used; this tree compiles each program's closure whole, and the hand routine is the one place a use cannot see it (§4 Shape B forbids). None is pinned; this run writes only its artifact |
| 8 | Which of `X1` and `X3` builds first, and the one condition between them | RESOLVED: either order, both after `E259` and `E82`, which edit `erase.chiral`. The condition is `X3`'s candidate predicate, "one field or more" (`emitted-speed-X3.md:233-234`), which reads two fields or more once this lands; the second to build carries that edit. No byte goes wrong between the two: `X3` on a transparent type builds a worker whose `i-con` and `tt-case` this rule erases to renames (`emitted-speed-X3.md:259-262`), so the cost is a wrapper and one call at the closure seam | `emitted-speed-X2.md:403-416`; §4 Shape B costs |
| 9 | The self-compile figure | DEFERRED to this element's gate | not measured here; a light run builds no compiler |

No NEEDS-AUTHOR. Every row derives from a settled design, a measurement, or a
row that exists.

⚑ **The rescoped row moves none of requirement 1's figures.** The rule serves
goal condition 2 directly, and requirement 1 counts the round subject alone.
The arc's revisit acted on this (`records/emitted-speed-arc.md` `ES-04`): it
opened requirement 8, whose first half is `w1`'s `listW` equal to `listI64` and
its `closure` at 0 B, and moved this row to it from requirement 1
(`docs/arcs/emitted-speed-arc.md:321`, `:343-346`). Every row names a
requirement, and this one names 8.

⚑ **`F24` reads as two things.** "with no tag and no cell"
(`OPT-CANDIDATES-2026-09.md:476`) is Shape B for one field and Shape C for
more. This design takes the first and records the second as `X3`'s.

## 6. The mint packet

- **Elements: one.** The classifier, the two erasure arms and the renaming decide
  one representation together; the hand routine's change is forced by it and
  owes the same promotion.
- **Band:** `UNASSIGNED`. The arc holds no reserved block
  (`docs/arcs/emitted-speed-arc.md:16-20`), so the mint takes the next number
  free tree-wide.
- **Catalog row:**
  `| E<NN> | **The transparent one-field type: a single-constructor type with one field is its field's word.** Erasure classifies each data type by its constructor list as carrier (no constructor), enum (all nullary, at least one), transparent (one constructor, one lowered field) or cell; a transparent i-con erases to no instruction with its dst renamed to its source, and a case on one to its branch with the field register renamed to the scrutinee, so the value carries no tag and no cell at a direct call, a closure, a type variable or another value's field. Typed TAL is unchanged. A single-constructor type with two fields or more stays a cell type, which X3 removes per value | law | GHC newtype, Haskell 2010 report ch. 4; OCaml [@@unboxed], manual attributes.etex:271-280; MLton simplifyTypes Transparent constructors (simplify-types.fun:29, :353-356); Lean 4 trivial wrappers, language reference Inductive Types 4.4.4.3; all four owed pins | published-pattern | goal condition 2 of emitted-speed, "Building a product stops forcing an allocation": a one-field cell is 16 B a value and survives X3 at a type variable and a closure, measured 2026-11-07 (a List of a one-field type at 40,008 B against 24,008 B over I64 for 1,000 elements; 16,000 B through $apply); 15 one-field types in the tree, 7 in the compiler's closure; candidate F24 (docs/benchmarks/OPT-CANDIDATES-2026-09.md:476); designed by emitted-speed/X1 | SH |`
- **Ledger row:**
  `| E<NN> | lowering | design | The transparent one-field type: a four-class representation classifier in place of is-enum reading the constructor list itself, the empty list a carrier, transparent i-con and tt-case erased by a per-function register renaming, nb-bover-t's two unwraps removed. Check: a native gate, its judge built by the promoted binary through judge_build (records/author-calls.md:545-546), with rows: a List of a one-field type allocating what the same List over its field type allocates; a one-field value through $apply at 0 B; a chain of two transparent types at 0 B; a one-field type over a quantity-1 handle round-tripped with the handle used once; a recursive one-field type running; a case on a one-field type with a wildcard arm running; a program whose $clo sum has one constructor of one capture running; a two-field single-constructor type and a sum with one fielded constructor each still allocating their cell; bover's output bytes unchanged with Phase 33 green; every suite subject's output unchanged; mutants for the transparent class widened to two fields, the renaming dropped at a case, and the empty list classed transparent or enum where a probe can see it, each convicted, and nb-bover-t left unwrapping convicted by Phase 33; the self-compile's heap-allocated before and after recorded; BUILD RULE to C2 == C3, since seven of the fifteen types sit in the compiler's closure (docs/definitions/working-discipline.md:35-41) | SH |`
- **Size:** three `lib/` files and a gate. `lib/lowering/tal/erase.chiral` about
  90 lines: the classifier about 15 in place of `all-nullary` and `is-enum`
  (`:69-75`), the `i-con` and `tt-case` arms about 15 (`:198-202`, `:244-248`),
  the per-function renaming about 45 and its application at every register read
  about 15, the header at `:5-7`. `lib/lowering/tal/bytes.chiral` about 10, two
  `ti-tcase` unwraps out of `nb-bover-t` (`:777-781`) and its header
  (`:645-649`). `lib/lowering/tal/ir.chiral:7`, one comment line. A gate of about
  150 lines and its phase registration, and Phase 33 (`tools/test/span-over.sh`)
  re-read for any text of `nb-bover-t` it pins. The basis is `is-enum`'s
  footprint (one predicate, two consumers, §2), the renamer at
  `optimize.chiral:196-217` at about 20 lines for the same walk, and the census.
  All three files are inside the compiler's blob, so the full BUILD RULE
  applies. It builds after `E259` and `E82`, which edit `erase.chiral`, and
  either before or after `X3` (§5, 8).
- **Related:** [[arcs/emitted-speed-arc]], [[banks/erasure]],
  [[benchmarks/OPT-CANDIDATES-2026-09]] (`F24`, `A73`, `A75`, `B4`),
  `FD-153`, `E82`, `E200`, `E256`, `E259`, `emitted-speed/X2`,
  `emitted-speed/X3`.

The probe sources are `x1/w1.prog` and `x1/w2.prog` and the census script is
`x1tools/census.py`, all in this session's scratchpad, and are not kept.
