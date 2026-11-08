---
node: banks/unboxed-products
layer: bank
tier: depth
related: [glossary, status-ledger, open-edges, banks/erasure, banks/memory, banks/attack-position, banks/benchmarking, arcs/emitted-speed-arc, goals/emitted-speed, decision-erased-word-level, decision-graded-kernel, bug-classes]
status: draft
updated: 2026-11-08
---

# Bank: unboxed-products

> **What a bank is.** The depth tier under the thin relational notes in
> `docs/`. A bank holds the full *refraction* of ONE concept: what it is, the
> shards it decomposes into with their principled homes and honest build-state,
> the cross-cuts where one shard *is* a shard of another concept, and the
> native monoliths it gets mistaken for.
>
> **Why this bank exists.** Elsewhere a product has one representation for
> every use: C and Rust lay a struct out once in memory, and a lisp hands every
> product around as a pointer to a cell. This tree is the lisp case today, and
> the recurring misfire is to read the fix as one feature, "value types" or
> "struct layout". Here it is three designed elements, each owning one seam, and
> a built zero-field case beneath them. The arc records that no bank held the
> concept (`docs/arcs/emitted-speed-arc.md:110-111`), and `emitted-speed/X2`
> set this bank as owed once `X1` settled (`docs/arcs/parts/emitted-speed-X2.md:54-56`).
> Build-state is AUTHORITATIVE from `records/conformance-map.md` and
> [[status-ledger]]; where a facet is genuinely unbuilt it is named as such.

Measured 2026-11-08 at `HEAD` `886bd5c6`. Every `lib/` file cited below is
unmodified in the working tree against that `HEAD` (`git diff --stat`, empty
for `erase.chiral`, `ssa.chiral`, `ir.chiral`, `x64/mach.chiral`,
`emit-core.chiral`, `compile-back.chiral`, `closconv-driver.chiral`,
`compile-front.chiral`).

---

## 1. The concept in chirality

**The one-sentence truth.** A product value is unboxed where it travels as its
fields' words, in registers or stack words, with no cell on the arena; each
seam that admits this is decided by its own element, and every seam stated as
one word keeps the cell.

**What unboxed-products IS.**

- **A representation chosen per seam, below the typed IR.** The typed TAL keeps
  the product's `tt-data` name everywhere (`lib/lowering/tal/ssa.chiral:22-23`),
  and the cell appears only at erasure, where `is-enum`
  (`lib/lowering/tal/erase.chiral:75`) sends every type with a fielded
  constructor to `n-cona` (`erase.chiral:211-215`) and `x-galo` sizes the cell
  `8 * (1 + fields)` (`lib/lowering/x64/mach.chiral:515-517`). Unboxing changes
  what erasure and the call convention emit. The types above stay as written.
- **Bounded by the erased word.** A closure dispatcher states its return as one
  word (`lib/lowering/upper/closconv-driver.chiral:249`) and a type variable
  lowers to one word (`lib/lowering/compile-front.chiral:99`). A value of one
  word fits both seams. A value of n words fits neither, so it is boxed there by
  a wrapper (`docs/arcs/parts/emitted-speed-X2.md:395-401`).
- **A cost measured in bytes and nanoseconds.** A two-field result costs 24 B
  and about 10.4 to 10.9 ns per call over a one-word return
  (`emitted-speed-X2.md:69-80`); a one-field cell costs 16 B a value and
  survives `X3` at a type variable and a closure (`docs/arcs/parts/emitted-speed-X1.md:121-134`).

**What it IS NOT.** It is no change to the source language: nothing in the
surface grows a value-type or layout annotation, and no design asks for one. It
is no layout guarantee for a foreign caller, apart from the one case where a
two-word result lands in `rax`, `rdx` as the psABI returns two INTEGER
eightbytes (`emitted-speed-X2.md:232-235`). It is distinct from the
quantity-0 drop of [[banks/erasure]] shard A, which removes a binder and keeps
the cell; and distinct from scalar replacement alone, which `X3` refused as
reaching no measured site (`docs/arcs/parts/emitted-speed-X3.md:353-364`).

---

## 2. The refraction: the shards, their homes, their build-state

No row for `E263`, `E264` or `E265` exists in [[status-ledger]] or in
`records/conformance-map.md` (grep for each number, 2026-11-08). On the four
rungs each sits at DESIGNED by the ledger's own definition, "the note describes
it; no code realizes it" (`docs/definitions/status-ledger.md:154`). The class
token in each shard header below is this bank's reading of the design, since
the map holds no verdict to agree with. A grep of `lib/`, `prog/` and `tools/`
for `ti-retn`, `ti-calln` and `ret-arity` returns nothing.

### Shard 1 · the immediate tag, the zero-field product · **CONFORMS (no element row)**
- **What.** A type whose constructors are all nullary is already unboxed: its
  value is the tag as an immediate word, with no cell.
- **Home.** `all-nullary` and `is-enum`, `lib/lowering/tal/erase.chiral:70-75`;
  the `i-con` arm's `n-con` branch at `:214`; `boxed-of` at `:80-83`, which
  reads the scrutinee as an immediate for an enum.
- **Build-state.** IMPLEMENTED on every compile (`emitted-speed-X1.md:59-62`).
  One defect sits in it: `all-nullary` answers true on the empty list
  (`erase.chiral:70`), so a constructorless carrier reads as an enum. Inert
  today, since such a type has no `i-con` and no `case` arm
  (`emitted-speed-X1.md:81-84`); Shard 4 removes it.

### Shard 2 · the n-ary return, the form at the call boundary · **REFACTOR (E263), unbuilt**
- **What.** A call hands back n words with no cell. The typed TAL carries a
  list of results on `TalSig`, `TFn`, `t-ret` and `i-call`, checked pointwise
  with lengths equal; the erased TAL adds `ti-retn` and `ti-calln`; a judge of
  result arity runs at emit over the whole image (`docs/elements/catalog.md:694`).
- **Home.** The typed forms at `lib/lowering/tal/ssa.chiral:30`, `:41`, `:43`,
  `:47`, each with one result today; the erased forms at
  `lib/lowering/tal/ir.chiral:25` (`ti-call`, one `dst`) and `:46` (`ti-ret`,
  one `src`); the x64 call at `x-cal` (`lib/lowering/x64/mach.chiral:1668`); and
  a new module `lib/lowering/tal/ret-arity.chiral`
  (`docs/elements/specs/E263-n-ary-return-call-hands-SPEC.md:131-146`).
- **The convention.** Result 0 in `rax`; results 1 to 6 in `rdx`, `rdi`,
  `rsi`, `rcx`, `r8`, `r9`; results 7 and past in the caller's outgoing zone,
  written by the callee at `[rbp + 16 + 8(k-7)]` and read by the caller before
  it pops (`E263-n-ary-return-call-hands-SPEC.md:121-130`). The zone base is `stk-arg-disp`'s
  (`x64/mach.chiral:101`), so stack arguments and stack results share it.
- **Build-state.** SPEC `status: audited` (`E263-n-ary-return-call-hands-SPEC.md:6`); roster state
  `specced` (`docs/arcs/emitted-speed-arc.md:328`); ledger state `design`
  (`docs/elements/ledger.md:516`); queued in the MO21 build order after `E257`,
  `E262` and `E82` (`.planning/DISPATCH-QUEUE.md:1013`). It removes no cell by
  itself: nothing in the tree emits the form until Shard 3 does
  (`E263-n-ary-return-call-hands-SPEC.md` §1 non-goals).

### Shard 3 · product unboxing across direct calls, the producer · **BUILD (E264), unbuilt**
- **What.** One worker/wrapper pass over the typed pool. A greatest fixpoint
  decides `RET(f)`, a function returning a single-constructor product built on
  every path, and `FLAT(f, k)`, a parameter the body only takes apart; the
  worker `f$w` returns and takes the fields; `f` stays as a one-word wrapper for
  the `$apply_n` arms and the entry and is dropped when uncalled
  (`docs/elements/catalog.md:695`).
- **Home.** A new module under `lib/lowering/upper/`, run on the pool after
  `prune-fix` (`lib/lowering/compile-back.chiral:218`) in `back-program-x`
  (`compile-back.chiral:427`), the shipping compile
  (`emitted-speed-X3.md:311-319`). It cannot sit in `opt-tfns`, which folds one
  def at a time (`compile-back.chiral:251-254`).
- **Build-state.** Roster `minted` (`emitted-speed-arc.md:329`); ledger
  `design` (`ledger.md:517`); no SPEC under `docs/elements/specs/`, and the
  queue lists its SPEC as owed (`.planning/DISPATCH-QUEUE.md:1013`). It fires on
  about 77 of the compiler's own functions by a source census
  (`emitted-speed-X3.md:126`), so the BUILD RULE runs to `C2 == C3`.

### Shard 4 · the transparent one-field type, the per-type rule · **REFACTOR (E265), unbuilt**
- **What.** A single-constructor type with one field is its field's word.
  Erasure classifies each type as carrier (no constructor), enum, transparent
  (one constructor, one lowered field) or cell; a transparent `i-con` erases to
  a register rename and a `case` on one to its branch
  (`docs/elements/catalog.md:696`).
- **Home.** `is-enum` and the `i-con` arm in `lib/lowering/tal/erase.chiral`
  (`:75`, `:211-215`); the one hand routine that reads a one-field cell,
  `nb-bover-t`, which unwraps `Cover` and `Pix` by `ti-tcase`
  (`lib/lowering/tal/bytes.chiral:777-781`; the types at
  `lib/prelude/prelude.chiral:128-129`).
- **Build-state.** Roster `minted` (`emitted-speed-arc.md:327`); ledger
  `design` (`ledger.md:518`); no SPEC (`.planning/DISPATCH-QUEUE.md:1013`). The
  design counted fifteen one-field types, seven inside the compiler's import
  closure (`emitted-speed-X1.md:101-114`). Two fields or more stay a cell type,
  which Shard 3 removes per value (`emitted-speed-X1.md:173-180`).

### The position sweep

[[banks/attack-position]] lists classes per position. The three elements take
two positions it holds and one it lacks: the call boundary (results in
registers and the zone), the representation seam where hand-authored TAL reads
a value at the form erasure gave it (that bank's Shard 7, the crossing,
unswept, `docs/banks/attack-position.md:136`), and a rewrite that moves fields
across calls. Every CWE line is in the pinned research view `CVCWECSV`.

| class | CWE (`CVCWECSV`) | today | held by |
|---|---|---|---|
| a call reading more or fewer results than its callee wrote | 685 (`:583`), 628 (`:540`) | one result everywhere, nothing to mismatch | gate: `E263`'s arity judge over `native-lib`, `link-lib` and the object at emit, refusing by name (`E263-n-ary-return-call-hands-SPEC.md:131-146`) |
| results loaded in one register order and read in another | 683 (`:581`) | one register, `rax` | gate: mutant MN11, `x-retn` swapping results 2 and 3, reddens E3 (`E263-n-ary-return-call-hands-SPEC.md:386-388`) |
| a stale `rdx` read as a result | 457 (`:392`), 908 (`:681`) | no second result exists | gate: the judge's rules 3 and 4, a `ti-call` only to a count-one callee and a `ti-calln` only to its own count (`E263-n-ary-return-call-hands-SPEC.md:140-144`) |
| a result written past the zone the caller reserved, or read after the pop | 121 (`:104`), 787 (`:639`) | `x-cal` pops then stores `rax` (`x64/mach.chiral:1668`) | gate: the caller reserves `max (nargs - 6) (nres - 7)` words (`E263-n-ary-return-call-hands-SPEC.md:127-128`), mutants MN2 and MN3 (`:372-373`); the entry counts one and reserves none (`:145-146`) |
| an n-word function reached through a dispatcher that reads one word | 686 (`:584`) | every dispatcher returns `nt-word` (`closconv-driver.chiral:249`) | construction: an n-word function is never a `$apply_n` target, and a one-word wrapper reboxes at that seam (`catalog.md:694`) |
| a hand routine dereferencing a transparent value as a cell | 588 (`:503`), 843 (`:678`) | `nb-bover-t` unwraps two one-field cells (`bytes.chiral:777-781`) | gate: `E265` removes both unwraps and Phase 33 convicts one left (`ledger.md:518`; `tools/test/run-tests.sh:387`). `secret-reveal`'s `RevealR` is lowered by no row (`emitted-speed-X1.md:247-249`): a limit until a row lowers it, and that row owes the seam check |
| a constructorless carrier classed enum or transparent | 843 (`:678`) | classed enum, inert (Shard 1) | type: the carrier class, with a mutant classing the empty list each other way (`ledger.md:518`) |
| a linear field duplicated or dropped by the rewrite | 415 (`:359`), 416 (`:360`), 401 (`:346`) | no rewrite exists | construction: no call or prim duplicated, dropped or reordered (`catalog.md:695`), and a rename neither duplicates nor drops a use (`emitted-speed-X1.md:236-237`); a gate row each round-trips a quantity-1 handle (`ledger.md:517`, `:518`). Inherits every hole the kernel admits (C5) |
| stack growth from a flattening past six arguments | 770 (`:622`), 400 (`:345`) | a tail call past six is demoted (`lib/lowering/mach/emit-core.chiral:441`) | construction: `E264` drops a candidate before the fixpoint when it would push a tail call past six (`emitted-speed-X3.md:287-300`), mutant at 1M iterations under 8 MB (`ledger.md:517`); `E266` lifts the budget (C3). Register row: [[bug-classes]] stack exhaustion (`docs/definitions/bug-classes.md:57`) |
| a site that needs a box allocating more than before | 1325 (`:907`) | one cell per construction | construction: no path builds more cells (`catalog.md:695`), mutants for a returned existing box and a reboxed returned parameter (`ledger.md:517`) |
| a call or crossing run twice or reordered | none pinned | no rewrite exists | construction, and a mutant duplicating a call raises a crossing count (`ledger.md:517`) |
| a secret field moved from a cell into slots, result registers and the zone | 226 (`:196`), 244 (`:213`) | every virtual register already sits in a slot (`emitted-speed-arc.md:279`); a released buffer stays uncleared until `E82` builds (`attack-position.md:78`) | limit: no design clears a frame or a zone word; owed to custody, [[banks/memory]] Shard 9 |

---

## 3. Cross-cuts: where a shard of "unboxed-products" IS a shard of another concept

**C1 · The one-word seam IS erasure's uniform word (Shards 2 to 4 ↔
[[banks/erasure]] shards E and F).** The seams that keep a cell are the
closure dispatcher of shard E and the erased word of shard F
(`docs/banks/erasure.md:82-83`), fixed at the lowering type level by
[[decision-erased-word-level]]. A one-field value is one word whatever its
field is, so Shard 4 crosses both seams; an n-word value crosses neither, so
Shards 2 and 3 box there by a wrapper (`emitted-speed-X1.md:181-186`,
`emitted-speed-X2.md:272-286`). Unboxing reads the same rule erasure states and
adds no exception to it.

**C2 · An unboxed product reaches no allocation hook (Shards 2 to 4 ↔
[[banks/memory]] Shard 1, `E268`).** The allocation grid runs every `TInstr`
that reaches an `Alloc` hook, `ti-cona`, `ti-bnew`, `ti-rmark` and `ti-rexit`,
under `alloc-growing` and `alloc-fixed` (`docs/elements/catalog.md:699`). The
three elements add no allocating instruction: `ti-retn` and `ti-calln` are
calls, a transparent `i-con` erases to a rename, and a site `E264` reboxes emits
the same `ti-cona` it emitted before. So the grid's coverage list holds through
all three, and an unboxed product is policy-independent: it allocates nothing
under either policy. The arena reclaims nothing, so each removed cell is fresh
pages never touched (`emitted-speed-X2.md:82-84`). `E82`'s region reset and
`E83`'s free have no cell to act on for an unboxed value
(`docs/banks/attack-position.md:110-130`).

**C3 · The zone IS the tail-call area (Shard 2, Shard 3 ↔ `E266`).** Results
past `r9` share the outgoing zone with stack arguments
(`E263-n-ary-return-call-hands-SPEC.md:127-130`), and `E266` sizes each function's area as the
larger of its stack argument words and stack result words over the image's
tail-call edges (`docs/elements/catalog.md:697`). `E264` refuses a flattening
that would push a tail call past six arguments (`emitted-speed-X3.md:287-300`),
so `dround`'s `St` and `block-init`'s `St` stay cells until `E266` builds:
`sD` falls from 4,696 B to 1,496 B per block on `E263` and `E264`, and to 0
with `E266` (`emitted-speed-X3.md:409-414`).

**C4 · The heap grade counts what the source shows (Shards 3, 4 ↔
[[banks/memory]] Shard 8, `E38`).** `enforcement/N30`'s first build counts
`1 + k` arena words for a constructor of `k` fields on the kernel's `Term`
(`docs/arcs/parts/enforcement-N30.md:195-196`), and the row is `status:
blocked` (`:8`). After `E264` or `E265` a constructor the source writes may
allocate zero words. The grade stays sound as an upper bound and stops being
tight. The falsifier N30 owes names the other direction only, the lowering
adding closure records and boxing the source does not show
(`enforcement-N30.md:121-123`); a falsifier tying the count to emitted code
owes a row for an unboxed site reading zero. `enforcement/N72` fits picoseconds
per heap word against counts from `E38`'s synthesis (`docs/elements/catalog.md:716`);
counted words the code never allocates would bias that fit, an inference this
bank draws and no design has measured.

**C5 · A quantity-1 field rides through on the kernel's word (Shards 2 to 4 ↔
linearity).** `TalTy` carries no quantity (`ssa.chiral:22-23`) and a field's
quantity is read and dropped as the data type lowers
(`lib/lowering/compile-front.chiral:374-380`), so no shard can check a count.
Each preserves the count the kernel admitted: `E264` never duplicates or drops
a call (`catalog.md:695`), `E265` renames (`emitted-speed-X1.md:236-237`), and
`X2` refused one callee per field because two calls would hand a linear pool
back twice (`emitted-speed-X2.md:353-356`). Preserving a count preserves a hole
too: three probes reuse one linear cell today (`CK35`, `E260`,
`docs/banks/attack-position.md:116`), and a linear handle drops through a
wildcard arm (`CK32`, `:85`). The census found no quantity-1 field among the
compiler's 77 candidates and 35 such declarations under `lib/` and `prog/`
outside it (`emitted-speed-X3.md:126`, `:140-147`).

**C6 · What unboxing bought is read by the tracer (Shards 3, 4 ↔
[[banks/benchmarking]], `E282`).** Requirement 4 asks for `E282`'s baseline
before `E264`, `E265` or `E266` promotes and a re-run after, split into cells
against byte cells (`docs/arcs/emitted-speed-arc.md:274-276`). Removing a cell
moves its fields into slots, which the counter does not see
(`emitted-speed-arc.md:279`).

**C7 · A crossing's product stays a cell (Shard 3 ↔ `E267`).** A crossing is
an `i-prim` that erases to a call into hand-authored TAL, and `X2` keeps every
prim at one result (`emitted-speed-X2.md:391`), so `PoolReadR`'s 24 B per read
is out of `E264`'s reach (`emitted-speed-X3.md:420-426`). `E267` moves the
`PoolReadR` construction into the caller as an `i-con`, which puts it where
`E264`'s register rule reaches (`docs/elements/catalog.md:698`).

---

## 4. Native → chirality translation (the misfire → the correction)

None of the sources in this section is newly pinned here. Two already have
pins in the tree; the rest are prior art owed to a `research` run.

- **"Products need C's struct layout."** C fixes one memory layout per struct
  for every use (unpinned, owed). → Correction: this tree has no layout above
  the cell, and the cell is `[tag][fields]` (`x64/mach.chiral:515-517`). A
  product unboxed across a call is a run of words in registers and the zone
  (Shard 2), and no foreign seam reads it apart from the two-word `rax`, `rdx`
  case.
- **"A product is a pointer, as a lisp cons is."** Every product boxed in one
  cell shape (unpinned, owed). → Correction: that is this tree today,
  `is-enum` boxing every fielded type (`erase.chiral:75`). The three elements
  remove the cell per seam; the cell stays the representation at every
  one-word seam (C1).
- **"Use `repr(C)`, and let niche optimisation pack an `Option`."** Rust's
  layout attribute and its use of invalid bit patterns as enum tags (unpinned,
  owed). → Correction: layout is no source attribute here (§1). The zero-field
  case is already an immediate (Shard 1). No row designs a niche, so a sum with
  a fielded constructor is a cell.
- **"Mark it `[@@unboxed]`."** OCaml admits the attribute on a single-field
  record or a single constructor of a single argument and removes the block,
  opt-in, boxed by default (`records/findings.md` FD-156, OC52ATTR:272-276,
  `:285`). → Correction: `E265` applies the same rule to every one-field type
  with no annotation, since the whole program's closure is compiled and every
  use sees the declaration (`emitted-speed-X1.md:307`). OCaml's `[@unboxed]`
  on an `external`'s float arguments is unpinned and owed; this tree has no
  float lane.
- **"`{-# UNPACK #-}` the field."** GHC stores a strict product field's
  fields inline in the parent (unpinned, owed). → Correction: no row designs
  it. `E264` unboxes an outer product and leaves an inner one boxed
  (`emitted-speed-X3.md:328-333`); `E265` covers the one-field inner case only.
  §5 item 5.
- **"Return an unboxed tuple."** GHC's `MultiValAlt` receives several values
  (`records/findings.md` FD-153, GHCSTGSYN:495). → Correction: `E263` is that
  form at the erased level. GHC lets an unboxed tuple be a closure target
  (GHCREPPOLY:34); this tree forbids an n-word function at `$apply_n`, which is
  flambda 2's line (`emitted-speed-X2.md:276-283`).

---

## 5. What's genuinely new / unbuilt: the honest residue

1. **`E263`, the n-ary return: REFACTOR, SPEC audited, unbuilt.** Its gate
   holds every suite ELF whose import closure holds no edited file
   byte-identical (`ledger.md:516`). It moves no allocation figure alone.
2. **`E264`, the unboxing pass: BUILD, SPEC owed.** Builds after `E263`,
   `E280`'s switch, `E259` and `E82` (`emitted-speed-X3.md:489-493`). Its SPEC
   re-measures `compile-back.chiral`, which both of the latter edit.
3. **`E265`, the transparent one-field type: REFACTOR, SPEC owed.** Either
   order with `E264`; the second to build changes `X3`'s candidate predicate
   from one field to two (`emitted-speed-X1.md:308`). The self-compile figure
   is deferred to its gate (`:309`).
4. **A crossing returning n words.** Out of all three by `X2` question 8
   (`emitted-speed-X2.md:391`). `E267` serves `PoolReadR`; `PoolR` and
   `Poll2R` stay cells (`emitted-speed-X3.md:424-426`).
5. **A product inside another product's field.** `E264` leaves it boxed
   (`emitted-speed-X3.md:328-333`), and `X3` refused the flow analysis that
   reaches it as serving no measured site (`:337-351`). No row; nothing on a
   measured path needs one.
6. **A quantity-0 field takes a word.** Probe `w2` allocates 24,000 B for 1,000
   values of a type with one erased and one runtime field
   (`emitted-speed-X1.md:116-119`). No declaration in the tree has such a field,
   so no consumer; `X1` handed the gap to this bank (`:305`). It sits beside
   [[banks/erasure]] shard A, which drops a quantity-0 binder and keeps the
   field's word in a cell.
7. **The tagless cell, refused.** Dropping the tag word of a single-constructor
   cell shrinks it and stops no allocation (`emitted-speed-X1.md:260-271`).
8. **The register order past `rdx` is unpinned.** LLVM conventions returning
   more than two integer registers are owed research
   (`E263-n-ary-return-call-hands-SPEC.md:68-71`). Nothing outside the tree reads that order.
9. **The position sweep has two open edges.** Attack-position's crossing shard
   is unswept (`attack-position.md:136-140`) and the call boundary is no
   position there; the table in §2 is this bank's, and the shard in that bank
   is owed. Result arity at the erased call is a class [[bug-classes]] holds no
   row for; its type-confusion row (`bug-classes.md:468`) and stack-exhaustion
   row (`:57`) are the nearest.
10. **Prior art owed.** C's struct layout, a lisp's cell, Rust's `repr(C)` and
    niche optimisation, OCaml's `[@unboxed]` on externals, and GHC's `UNPACK`
    have no pin in the tree.

**Do not describe as missing.** The immediate tag for an all-nullary type is
built (Shard 1). Multiple arguments already cross a call in separate words; a
product argument is a cell until `E264`'s `FLAT` builds.

---

## 6. Relational anchors: thin notes that should link INTO this bank

- [[arcs/emitted-speed-arc]]: requirements 1, 2, 4 and 8 and rows `X1`, `X2`,
  `X3`; its "Neither bank holds a shard for an unboxed product" (`:110-111`)
  now has a home.
- [[goals/emitted-speed]]: condition 2, "Building a product stops forcing an
  allocation" (`docs/goals/emitted-speed.md:65`).
- [[banks/erasure]]: shards A, E and F (C1, §5 item 6).
- [[banks/memory]]: the arena (C2), space as a grade (C4), custody (§2 sweep).
- [[banks/attack-position]]: the crossing shard this bank's sweep reads (§5
  item 9).
- [[banks/benchmarking]]: the tracer that reads what unboxing bought (C6).
- [[decision-erased-word-level]]: the one-word seam (C1).
- [[decision-graded-kernel]]: the heap grade an unboxed site leaves loose (C4).
- [[benchmarks/crypto-kernel-allocation]], [[benchmarks/neuron-loop-allocation]],
  [[benchmarks/OPT-CANDIDATES-2026-09]]: the measured consumers and candidates
  `A73` to `A77`, `D1` and `F24`.
- [[bug-classes]]: the register a class from §2's sweep joins.
- [[status-ledger]]: the authority for build-state, holding no row for the
  three elements yet.
