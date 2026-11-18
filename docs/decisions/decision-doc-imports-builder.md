---
node: decision-doc-imports-builder
layer: decision
related: [records/author-calls, records/findings, checker-core-CK55, splitting-law, joining-law, decisions/decision-lane-split, banks/attack-position]
status: settled
updated: 2026-11-18
---

# Decision: `prelude/doc` imports `memory/build`, and its header is amended to say so

Derived 2026-11-18 under `.planning/protocol/reconcile.md`, verdict `DISSOLVED`,
for `records/author-calls.md:774`, opened 2026-11-08 from the `checker-core/CK55`
design (`docs/arcs/parts/checker-core-CK55.md` §5 question 2). The adversarial
check is owed as the next serial dispatch; the author keeps a veto.

## 0. The fork

`doc->str` (`lib/prelude/doc.chiral:189-192`) assembles its text with
`str-join` over the piece list, which copies the suffix at each piece, so the
printer behind every refusal is quadratic and a 2.6 KB source can take the
compiler past 1024 MB through it (PRB-185, CK55 §5a). `CK55` writes the linear
exit through `E84`'s `bytes-concat`, which `E84`'s SPEC places in
`lib/memory/build.chiral`, importing `prelude/prelude` and `memory/buf`
(`docs/elements/specs/E84-sized-byte-builder-formerly-alloc-SPEC.md:407-408`).
`doc.chiral:13` says `Doc` "depends on nothing but Str/List/I64". Where does the
linear exit live, and what does it import?

| | option |
|---|---|
| (a) | `prelude/doc` imports `memory/build`; `doc->str` fills through `bytes-concat`; the header at `doc.chiral:12-17` is amended to name the import |
| (b) | exit 1 leaves `prelude/` for a module that may import the builder; `prelude/doc` answers the piece list and its total |
| (c) | the builder moves down: `memory/build`, and with it `memory/buf`, which it imports, move under `prelude/` |
| (d) | no exit 1 at all: `prelude/doc` exports the piece list and each caller calls `bytes-concat` itself |
| (e) | a sized concatenation of its own in `prelude/prelude`, a host extern over a list, which `doc->str` and `str-join` call |

The row listed (a) and (b). (c), (d) and (e) are added here. Each is a complete
answer, so none is refused at step 1 as an improper split. A sixth shape, a
linear twin outside `prelude/` beside a `doc->str` left quadratic, is refused at
step 1: the quadratic exit would stand where the linear one is required.

## 1. The ground

- **The layering text.** `MAP.md:23`: "Extension is the type, directory is the
  role." `MAP.md:113` gives `prelude/` the role "the base shelf over the extern
  floor" and `MAP.md:125` gives `memory/` "space as a port". `MAP.md:106` puts
  `memory` and the base shelf in one tier, universal. No settled note under
  `docs/decisions/` and no ruling in `records/author-calls.md` forbids a
  `prelude/` module importing from `memory/`. The two sentences the call reads as
  a rule are comments: `doc.chiral:13` describes the imports `doc` had, and
  `doc.chiral:182` says `prelude/` may not depend on `protocol/`.
- **No cycle.** `memory/buf` imports `prelude/prelude` alone
  (`lib/memory/buf.chiral:32`); `memory/build` imports `prelude/prelude` and
  `memory/buf` (E84 SPEC `:407-408`). Neither reaches `prelude/doc`. Measured
  2026-11-18 at `37c8c5e9`: `git grep -l '(import "memory/' -- lib/prelude`
  finds no `prelude/` module importing from `memory/` today, so (a) adds the
  first such edge, and it points down the closure, from a client to a floor its
  own imports do not reach.
- **The category stays A.** `prelude/doc` declares `(cat A)` (`doc.chiral:57`).
  The fence refuses a `(cat A)` module that binds a crossing
  (`lib/module/loader.chiral:258-300`), in the sense of binding an extern of its
  own (`:217-221`). Under (a) `doc` binds no extern; it calls `bytes-concat`,
  declared `(-> (List Bytes) I64 CatR)` (E84 SPEC `:446`), whose block row is
  closed by `seal-bld` at `(row)`. So "PURE THROUGHOUT. Every signature below is
  `->`" (`doc.chiral:19`) still holds.
- **The prelude already allocates.** `str-cat`, `bcat` and `brepeat` are
  allocating externs of `prelude/prelude` (`lib/prelude/prelude.chiral:86`,
  `:99`, `:100`), each trapping on a failed allocation. `memory/build` adds the
  one fill that answers a failed allocation as a value (CK55 §5 question 3).
- **The builder's mandate.** The author ruled `E84` "a total primitive serving
  emit and every accumulator site" (`records/author-calls.md:751`, 2026-11-07).
  `doc->str`'s `str-join` is an accumulator site. CK55 §5 question 1 resolves
  that a second sized concatenation is the duplicate owner that
  `lib/surface/pretty.chiral:12-15` and `docs/banks/attack-position.md` Shard 1
  (`:64-88`) rule out.
- **The callers.** Measured 2026-11-18 at `37c8c5e9`, `git grep -l "doc->str"`:
  `lib/lowering/compile-front.chiral`, `lib/protocol/render-doc.chiral` and five
  sample roots (`e158_doc`, `e158_render`, `e181_pretty`, `e182_arity`,
  `e39/holds`). `memory/buf` has 60 importers under `lib`, `prog` and
  `tools/test/samples`.

## 2. Eliminations

| option | removed by |
|---|---|
| (b) | **The splitting law** (`docs/definitions/splitting-law.md:19-23`): "A split is real if and only if the two halves have different types, meaning different effect, cost, or tier weight. If the two halves have the same type shape, the split is spurious and adds only overhead." The layout half and exit 1 are both `->`, both `(cat A)`, both universal tier (`MAP.md:106`), and exit 1's cost is linear in the same `Doc` the layout walks. Nothing in the type differs, so the cut is spurious. **The tree contract** (`MAP.md:23`): a directory is a role. Exit 1 answers characters at a caller's width, the role `doc.chiral:12-17` gives `prelude/`. `memory/` is space as a port (`:125`), `protocol/` port-protocol data layers (`:127`), `text/` matching and spans over Bytes (`:128`); none is that role, so (b)'s home would be picked by what the module imports. Exit 2 left `prelude/` for `protocol/` because its output is a `Rendering`, a protocol data layer (`doc.chiral:179-183`); exit 1's output is a `Str` |
| (c) | **The tree contract and P3.** `memory/` is "space as a port" (`MAP.md:125`), and P3 names space a port on the membrane (`PRINCIPLES.md:88-91`) and a directory named for boundaries the right one (`:99-104`). `seal-bld` allocates a cell and answers `no-room` as a value; `memory/buf` is the region and seal machinery under it. Those are space primitives, so their role directory is `memory/`. Moving them under `prelude/` makes `memory/` stop holding the space boundary it is named for, and moves the module key of 60 importers of `memory/buf` (`MAP.md:54-62`, the key is the root-relative path) for no change of type |
| (d) | **P4** (`PRINCIPLES.md:124-131`): the well-behaved shape is the easy, default one. With no exit 1, every caller writes the fill and its refusal arms, seven sites today, and the shortest path to a `Str` becomes a hand-rolled one. **The duplicate-owner rule** (`lib/surface/pretty.chiral:12-15`; `docs/decisions/decision-lane-split.md:142-147`): seven fills of one `Doc` are seven owners of one exit |
| (e) | **The author's ruling** at `records/author-calls.md:751`: `E84` serves every accumulator site, and `doc->str`'s is one. A second sized concatenation is the duplicate owner CK55 §5 question 1 removes, and it would carry Shard 1's twenty classes (`docs/banks/attack-position.md:64-88`) a second time with none of `E84`'s gate |

**The principle test on (a).** P1 (`PRINCIPLES.md:24-32`): the fill is named and
gated in `E84`; nothing in (a) runs outside the framework. P2 (`:52-65`): the
refusal of the fill becomes a value in `doc->str`'s result (CK55 §5 question 3),
so a failed allocation shows in the type where today it traps. P3 (`:77-91`):
the import adds no crossing to `doc` (§1, the category), and the space boundary
it reaches is the one `memory/` declares. P4 (`:124-131`): every caller keeps its
import and its call. P5 (`:150`): no truth here rests on evidence; neutral. The
joining law (`docs/definitions/joining-law.md:19-28`): an A module importing an
A module joins by port-composition, which preserves the port set; `doc`'s stays
empty.

**Precedent** (FD-179, pins in `.planning/sources/`). OCaml's `Format` keeps
its string exit beside its layout engine and writes it through `Buffer`:
`LPOCFMTML:1005-1008` `formatter_of_buffer` is `make_formatter
(Buffer.add_substring b) ignore`, and `LPOCFMTML:1083-1087`
`flush_buffer_formatter` answers `Buffer.contents buf`. Leijen's `wl-pprint`
exports `Doc` and its renderers from one module (`LPWLPPRINT:62-64`) and
displays through `showString` in it (`LPWLPPRINT:911-915`). Neither moves the
exit away from the algebra to reach its buffer, which is (b)'s move. Both sit in
one flat standard library with no role directories, an assumption chirality
refuses (`MAP.md:23`), so neither tells (a) from (c); the contract does.

## 3. The surviving option, (a)

`prelude/doc` gains `(import "memory/build")`, `doc->str` fills through
`bytes-concat` (CK55 S2), and `doc.chiral:12-17` is amended: `Doc` depends on
`Str`, `List`, `I64` and the sized byte builder of `memory/build`, and stays on
the base shelf because its role is unchanged. `doc.chiral:182`'s sentence on
`protocol/` stands. The order is CK55 §5 question 1's: `E84` through its step 3,
then `CK55`. No caller's import moves.

## 4. What it leaves open

- **`decision-lane-split.md:309`** reads "`lib/prelude/doc.chiral` is written by
  no arc", and names its enforcer as the two seventh-constructor mutants
  (`:100-110`), which refuse an added arm. Every option here edits `doc->str`'s
  body, so the sentence does not tell the options apart. Whether `CK55`'s edit to an exit's
  body falls under it is the audit's reading of that note; this run reads the
  stated enforcer as scoping it to the algebra and says so as a reading.
- **No FD row pins a printer whose allocating exit was split from its layout
  layer.** The elimination of (b) leans on the splitting law and the contract,
  and on no precedent. If such a source is pinned, its reason is tested against
  `prelude.chiral:86`, `:99`, `:100`: the prelude already allocates.
- **`str-join` and `str-pad`'s other callers** keep their quadratics (CK55 §5
  question 6, unowned). Should a row take them, `prelude/string` importing
  `memory/build` is the same edge as (a), and this note is its precedent.
- The header's wording and `doc->str`'s result type are `CK55`'s SPEC.
