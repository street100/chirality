---
node: decision-ord-verdict-names
layer: decision
related: [records/author-calls, records/findings, decisions/decision-bits-op-names, arcs/crypto-primitives-arc, crypto-primitives-K66, design-principles]
status: settled
updated: 2026-10-14
---

# Decision: `Ord`'s verdicts are spelled `less`, `equal` and `greater`, and the `Bits` compare keeps `eq`

Derived 2026-10-14 under `.planning/protocol/reconcile.md`, verdict `DISSOLVED`,
for `records/author-calls.md:739`. The adversarial check ran 2026-10-14 and
held, with corrections applied; the author keeps a veto.

## 0. The fork

`K66` decision 6 names the `Bits` equality `eq`
(`docs/arcs/parts/crypto-primitives-K66.md:239`), and
`docs/decisions/decision-bits-op-names.md:99` keeps that name among the
twenty-one. `(data Ord () (lt) (eq) (gt))` (`lib/prelude/ord.chiral:14`) holds
the same string. `resolve` tries a local binder, then atoms, constructors, data
types and globals, and prims last (`lib/surface/surface.chiral:118-132`). So a
module that imports `prelude/ord`, as `prelude/list`, `prelude/string`,
`prelude/map` and `text/matcher` do, reaches `Ord`'s `eq` and never the compare
(F5, `docs/elements/specs/E245-spelled-width-family-bits-n-SPEC.md:818-830`).
Which spelling moves?

| | option |
|---|---|
| (a) | the `Bits` compare takes another name |
| (b) | `Ord`'s `eq` alone takes another name |
| (b2) | `Ord`'s three constructors take new names together, and the loader refuses nothing new |
| (b3) | `Ord`'s three constructors take new names together, and the loader refuses a later declaration that names a `Bits` operation |
| (c) | `resolve` reads prims before constructors, data types and globals |
| (d) | one spelling resolved by use: `eq` is the constructor at `Ord` and the compare when applied to `Bits` operands |
| (e) | qualified names: the constructor is written through its type, as Lean's `Ordering.eq` |
| (f) | `Ord` gives way to an `I64` verdict of `-1`, `0` or `1`, as OCaml's and C's comparisons return |

The row listed (a) and an unsplit (b), whose whole-triple reading is (b2). (b3),
(c) as an option, (d), (e) and (f) are added here. Each is a complete answer, so none is refused as an improper split.

## 1. The ground

- **The sibling note**, `docs/decisions/decision-bits-op-names.md`, settled
  2026-10-14 with the author's veto open. `:99`: *"The `Bits` family keeps
  decision 6's twenty-one names."* Its (b), new names on the `Bits` side, fell
  because the rule would then follow which family named first (`:94`). Its
  later-extern ground (`:90`, `:111-115`): a declaration in another file must
  not change what a `Bits` name means, so `load-extern` refuses an extern that
  names a `Bits` operation.
- **The regularity test** (`docs/definitions/design-principles.md:21-27`):
  things that look the same behave the same. Its violation is the `==` disease,
  one spelling whose meaning depends on context. `:115-117`: a surface form
  looks different only where it behaves different, and a reader generalizes it
  from one example. `:111-112`: a trade of regularity against concision goes to
  regularity.
- **P4** (`PRINCIPLES.md:125-132`): the well-behaved shape is the
  low-ceremony default and the risky shape is opted into loudly. Its limit
  (`:134-142`): where a check cannot see safety, the tax lands on safe code.
- **P1** (`PRINCIPLES.md:25-32`): what the framework cannot express it cannot
  mediate. E245 step 3 enters the compare in `base-senv`'s prims, which hold
  none today (`lib/surface/parse.chiral:452`); with `Ord`'s `eq` standing, no
  program that imports `prelude/ord` could name it.
- **In-tree refusals of a taken name.** A declared atom that clashes with a core
  atom is refused `r-redeclared` (`lib/module/loader.chiral:494-505`), as is an
  extern whose name `sig-prims` holds (`:474-475`). Two defs of one name in one
  blob are `duplicate label` (`lib/module/resolve.chiral:57`).
- **FD-136** (`records/findings.md:4453`): of five languages, none gives one
  unqualified spelling to an ordering verdict and to a word's equality.

P2, P3 and P5 do not engage. A constructor's spelling and a compare's spelling
change no cost in a type, no port and no region past proof.

## 2. Eliminations

| option | removed by |
|---|---|
| (a) | **The settled note.** `decision-bits-op-names.md:99` keeps the twenty-one names, and a session does not reopen a settled note (`.planning/protocol/reconcile.md:45`). **Its own ground.** Renaming the `Bits` side here is the sibling's (b) again (`:94`): the `Bits` names would follow whatever another module declared first. **Regularity inside the compares.** `eq`, `ltu`, `leu`, `lts` and `les` are one scheme, a relation root and a signedness letter where signedness changes the answer. Any new spelling for equality either coins a mark the other four lack or adds a signedness letter equality does not have (`design-principles.md:115-117`). Jasmin's checked operators have this shape, an unsigned `Oeq` beside a signed `Olt` (FD-136 item 5, JASMINOPS:89, :91, :21), and Rust names the word relation `eq` at `u64` (RUSTCMP:261, :2185) |
| (b) | **Regularity.** The triple reads `lt`, a new word, `gt`. A reader generalizing from `lt` and `gt` guesses `eq`, which is the compare's name (`design-principles.md:115-117`) |
| (b2) | **Regularity.** With no refusal, a later porttype, data type, constructor, def or declare named for any of the twenty-one hides it in every importer, as `Ord`'s `eq` does today (`lib/surface/surface.chiral:118-132`). `(ltu a b)` then means the compare in one module and a declaration in another, by what the blob holds: a reader can no longer trust that a familiar shape means what it meant last time (`design-principles.md:24-25`). **The sibling's ground.** A declaration in another file must not change what a `Bits` name means (`decision-bits-op-names.md:90`); refusing it for an extern and admitting it for the other declaration kinds is two rules for one effect (`design-principles.md:115-117`) |
| (c) | **Regularity.** One spelling keeps two meanings and the search order picks one (`design-principles.md:21-27`). **Measured.** Ord's `eq` stands at 26 value positions in 4 files under `lib` (⚑ 2026-10-14, CP-56: only `ord` and `string` are in the compiler blob, 2 positions; `ty-cmp` is imported by nothing, `matcher` by prose-lint and phase 19) (`ord.chiral` 1, `string.chiral` 1, `ty-cmp.chiral` 7, `matcher.chiral` 17); case-arm patterns are matched by name (`lib/surface/surface.chiral:251-259`) and stay put. Each of the 26 would reach the compare, so (c) ends in (b3)'s rename with a tree-wide change on top: every constructor, data type or global a prim's name covers would lose to the prim |
| (d) | **The settled note.** The sibling removed its shared spellings resolved by type ((a) and (e) at `decision-bits-op-names.md:90`, `:92`) on the `==` test. **Regularity.** The two meanings here differ in kind as well, a nullary verdict against a binary relation on words: the `==` disease outright (`design-principles.md:26`) |
| (e) | **Precedent that does not transfer.** Lean keeps `eq` apart from a relation by placing constructors in their type's namespace (LEANORDBASIC:22, :25). `resolve` is a flat search over five name lists (`lib/surface/surface.chiral:118-132`), and no roster row holds a namespace. **Regularity.** While the bare `eq` stays admitted, the doubled spelling stays with it, and a qualified spelling beside it is two spellings for one thing (`design-principles.md:115-116`), as the sibling's (d) fell. **Qualified only.** Qualifying every constructor in the tree, so no bare spelling stays, spends ceremony on the ordinary case (`design-principles.md:113-114`); qualifying `Ord`'s alone spells one data type's constructors unlike every other (`:115-117`) |
| (f) | **P4** (`PRINCIPLES.md:125-128`): the typed shape is the default. A `case` over a closed sum is checked for coverage (`lib/typing/kernel.chiral:1167`). An `I64` verdict admits `2` and loses that check, trading the checked shape for a short spelling (`design-principles.md:111-112`) |

## 3. The surviving option, (b3)

- **`Bits` keeps `eq`.** `K66` decision 6, the sibling's twenty-one names, E205's
  SPEC and E247's lowering of `eq` (`docs/elements/specs/E247-bits-n-familys-lowering-width-SPEC.md:217`)
  stand unchanged.
- **`(data Ord () (less) (equal) (greater))`.** All three constructors move, so
  the triple stays regular, and the relation roots `eq`, `lt` and `le` belong to
  relations alone. A reader then sees a verdict and a compare spelled apart,
  which is the regularity test's second half (`design-principles.md:22-23`).
- **The spelling.** Rust's words (RUSTCMP:423, :426, :429), in the prelude's
  unprefixed lowercase form (`(data Bool () (true) (false))`,
  `lib/prelude/prelude.chiral:18`). Haskell's separation by case (GHCTYPESORD:435) does
  not transfer, since chirality's constructors are lowercase and `resolve` gives
  case no meaning (`lib/surface/surface.chiral:118-132`). The
  prefixed form `ord-lt`, `ord-eq`, `ord-gt` drops: the tree's `-eq` suffix names
  a relation (`str-eq`, `lib/surface/surface.chiral:116`), and
  `tools/test/samples/e151_string_stdlib.prog:28` already defines `ord-eq` as
  one. `less`, `equal` and `greater` occur nowhere in `lib`, `prog` or `tools`
  as symbols (measured below). The spelling is the session's derivation and sits
  under the author's veto with the rest.
- **The refusal.** The loader refuses every declaration that adds a name
  `resolve` reads before prims, a porttype atom, a data type, a constructor, a
  def or a declare, whose name the `Bits` operation table holds, with a named
  reason, beside the extern
  refusal of `decision-bits-op-names.md:111-115`. F5 is that note's later-extern
  case arriving through a constructor: `resolve` reads constructors, data types
  and globals before prims (`lib/surface/surface.chiral:124-131`), so one
  declaration in a prelude module hid the compare in every importer. The rename
  alone fixes this instance and leaves the cause. The rule is a taken-name
  refusal of the kind the loader already makes for atoms and externs
  (`lib/module/loader.chiral:494-505`, `:474-475`). It reads the table, so it
  cannot drift from it, and it is no denylist in P4's sense
  (`PRINCIPLES.md:125-126`). Its tax on safe code is a rename at the declaration,
  with the reason printed there, and the tree pays none (measured below). A
  local binder named for a `Bits` operation stays admitted: it shadows inside
  its own form, in the reader's view (`lib/surface/surface.chiral:119-120`),
  as `eq` does in `lib/prelude/alist.chiral:17`.
  Its sites are the five that install those names: `load-atom`, `load-data` for
  an indexed porttype, `grp-add` under `load-data-group`, the path every `data`
  form takes, `load-def` and `load-declare` (`lib/module/loader.chiral:502`,
  `:582`, `:601`, `:389`, `:417`; `lib/surface/parse.chiral:704`, `:1446`;
  `lib/module/load-batch.chiral:112`).

**Measured, 2026-10-14.** An s-expression scan of the 504 `.chiral`, `.port` and
`.prog` files under `lib`, `prog` and `tools`, comments and strings stripped, each
use classed by form (`lam` and `let` binder, case-pattern variable, case-pattern
constructor, expression), from the scratch script `reconcile-739/scan.py`:

| | `eq` | `lt` | `gt` | files |
|---|---|---|---|---|
| `Ord` constructor uses, compiler | 39 | 24 | 24 | `prelude/ord.chiral:14-20`, `prelude/list.chiral:128-182`, `prelude/map.chiral:93-155`, `prelude/string.chiral:80-88`, `typing/ty-cmp.chiral:18-40`, `text/matcher.chiral:162-241` |
| `Ord` constructor uses, test sample | 6 | 7 | 7 | `tools/test/samples/e151_string_stdlib.prog:31-71` |
| binders and their uses, not `Ord`'s, untouched | 11 | 6 | 8 | `eq`: `prelude/alist.chiral:17-38` (8), `prog/scriba/scriba-test-b1.prog:19-27` (3); `lt` and `gt`: `Bnd`'s fields and their binders, `typing/totality.chiral:47-287`, and `gt` at `prog/prapanca/contract/golden.chiral:46-50` |

So the rename is 107 symbol uses in 7 files, 87 of them in 6 files under `lib`, four of them (`ord`, `list`, `map`, `string`; 29 uses) in the compiler blob (⚑ CP-56)
under the build rule, 45 of them `eq`. F5's "about 56 symbol uses in 9 files"
counts the 45 with the 11 binder-scope uses in `alist.chiral` and
`scriba-test-b1.prog`, which belong to no constructor and stay. No compiler file
spells a constructor name as a string (`grep -rnE '"(eq|lt|gt)"'` over `lib`,
`prog` and `tools` returns nothing), so the old binary compiles the renamed
source and the rename needs no binary-first order, unlike the sibling's
`erase.chiral` strings. For the refusal, the scan finds no data type,
constructor or def in the tree named for any of the twenty-one `Bits` operations
other than `Ord`'s `eq`; the six `I64` externs are the sibling's rename. The
same scan finds no symbol `less`, `equal` or `greater` anywhere. Cost
decided no elimination (`.planning/protocol/reconcile.md:79-83`). The check
re-ran the count with its own s-expression scan, `check-739/scan.py`, and read
the same table. F5's 9 `(eq)` sites are `grep -c '(eq)'` over `ty-cmp.chiral`
alone, 7 value positions and 2 patterns; `Ord`'s `eq` stands at 26 value
positions in the compiler and 28 with the sample. The 43 shell scripts under
`tools` hold no `Ord` constructor form, no mutation needle over one, and no
declaration named for a `Bits` operation (`grep`, 2026-10-14).

## 4. What it leaves open

- **The E245 SPEC** closes F5 at step 3: the `Ord` rename over the seven files
  above, with the comments that name a verdict (`lib/prelude/list.chiral:115-166`,
  `lib/prelude/set.chiral:35`; ⚑ the E245 SPEC's §9 measures 16 comment lines in 7 files); the loader refusal at its five sites, with a red
  row for each declaration kind; A1's fixture free to import `prelude/ord`; and
  F5's counts corrected to the table above. Step 3a's order note, that a def of
  a `Bits` name still shadows the prim
  (`docs/elements/specs/E245-spelled-width-family-bits-n-SPEC.md:733-735`), and
  §2's cell on the same (`:57`) are amended by this note. The re-audit of step 3
  follows.
- **E247** owes nothing: its `eq` lowering stands. **E248** waits on step 3's
  build alone.
- **`K66`** decision 6 stands. Its cell owes a ⚑ note citing this decision, by
  the arc's own revisit.
- **Built-element prose** quotes the old declaration:
  `docs/examples/E27-dict-set-to-maps.md:100`, `docs/examples/E151-ord-dedup.md:89`,
  `:236`, `docs/examples/E173-total-matcher.md:259`,
  `docs/elements/specs/E27-dict-set-to-maps-SPEC.md:78`,
  `docs/elements/specs/E151-ord-dedup-SPEC.md:76`, `:178`, and
  `docs/elements/specs/E173-total-matcher-SPEC.md:68`. These record what was
  built and are a doc audit's to settle.
- **Every other prim.** `load-def`, `load-declare`, `load-data` and `grp-add`
  make no `sig-prims` check (`lib/module/loader.chiral:389`, `:417`, `:582`,
  `:601`), so a def named for an `I64` extern shadows it in every importer the
  same way. This note reaches the `Bits` table only, the fixed set this call
  holds. A rule for every prim reaches each extern any module declares, a def
  loaded before an extern of its name (`load-extern` tests `sig-prims` alone,
  `:474`), and the kinds `resolve` reads before prims among themselves: the
  namespace question across its five lists (`lib/surface/surface.chiral:118-132`),
  a call of its own, owed a register row.
