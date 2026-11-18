---
node: decision-doc-imports-builder
layer: decision
related: [records/author-calls, records/findings, checker-core-CK55, splitting-law, joining-law, decisions/decision-lane-split, banks/attack-position, arcs/display-calculus-arc, banks/render]
status: settled
updated: 2026-11-18
---

# Decision: `prelude/doc` imports `memory/build`, and its header is amended to say so

Derived 2026-11-18 under `.planning/protocol/reconcile.md`, verdict `DISSOLVED`,
for `records/author-calls.md:774`, opened 2026-11-08 from the `checker-core/CK55`
design (`docs/arcs/parts/checker-core-CK55.md` §5 question 2). The adversarial
check ran 2026-11-18 and holds (§5); its corrections are applied in §1, §2 and
§4. The author keeps a veto.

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
  `memory` and the base shelf in one tier, universal, and `protocol` in it too,
  so the tier table licenses no edge: the tree already refuses `prelude/` over
  `protocol/` inside that one tier (`doc.chiral:182`). No settled note under
  `docs/decisions/` and no ruling in `records/author-calls.md` forbids a
  `prelude/` module importing from `memory/`, and `:182` names `protocol/`
  alone. The header's dependency sentence (`doc.chiral:13-15`) is read as a
  layering rule elsewhere: "a stated layering rule"
  (`docs/arcs/display-calculus-arc.md:414-419`) and "the authority"
  (`docs/banks/render.md:174-177`), both applied to a `protocol/` type. Read at
  that strength, it says the base shelf imports nothing past itself and the
  extern floor, and every `prelude/` import today is a `prelude/` module
  (measured 2026-11-18, `git grep -h '^(import' -- 'lib/prelude/*.chiral'`).
  Option (a) is the row's own: that header amended. §2 shows the amendment is
  forced.
- **No cycle.** `memory/buf` imports `prelude/prelude` alone
  (`lib/memory/buf.chiral:32`); `memory/build` imports `prelude/prelude` and
  `memory/buf` (E84 SPEC `:407-408`). Neither reaches `prelude/doc`. Measured
  2026-11-18 at `37c8c5e9`: `git grep -l '(import "memory/' -- lib/prelude`
  finds no `prelude/` module importing from `memory/` today, so (a) adds the
  first such edge. It is acyclic, because `memory/build`'s closure does not
  reach `prelude/doc`; acyclicity alone does not tell `memory/` from
  `protocol/`, which is why the amendment's ground is §2's.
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
| (b) | **The tree contract** (`MAP.md:23`): a directory is a role. Exit 1 answers characters at a caller's width, the role `doc.chiral:12-17` gives `prelude/`. `memory/` is space as a port (`:125`), and P3 keeps a boundary's directory for what declares it, moving out modules that merely compute over it (`PRINCIPLES.md:99-103`); `protocol/` is port-protocol data layers (`:127`), `text/` matching and spans over Bytes (`:128`), `surface/` language-implementation only (`:107`), and a formatting directory is refused at `doc.chiral:15-17`. No directory holds exit 1's role, so (b) has no home. Exit 2 left `prelude/` because "it needs `protocol/render` and `prelude/` may not depend on `protocol/`" (`doc.chiral:181-182`): its home was forced by an import rule and also fits its role, since its output is a `Rendering`, a protocol data layer. Exit 1's output is a `Str`, and no role directory takes it. **The splitting law** (`docs/definitions/splitting-law.md:19-23`, `status: draft`) adds that the cut has one type shape on both sides, `->`, `(cat A)`, universal tier; exit 2 is a cut of that shape the tree made under a layering rule, so the law alone would not remove (b), and the contract does |
| (c) | **The tree contract and P3.** `memory/` is "space as a port" (`MAP.md:125`), and P3 names space a port on the membrane (`PRINCIPLES.md:88-91`) and a directory named for boundaries the right one (`:99-104`). `seal-bld` allocates a cell and answers `no-room` as a value; `memory/buf` is the region and seal machinery under it. Those are space primitives, so their role directory is `memory/`. Moving them under `prelude/` makes `memory/` stop holding the space boundary it is named for, and moves the module key of 60 importers of `memory/buf` (`MAP.md:54-62`, the key is the root-relative path) for no change of type |
| (d) | **P4** (`PRINCIPLES.md:124-131`): the well-behaved shape is the easy, default one. With no exit 1, every caller writes the fill and its refusal arms, seven sites today, and the shortest path from the piece list to a `Str` is `str-join`, the quadratic one, so the risky shape becomes the cheap one |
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
the base shelf because its role is unchanged. The amendment is forced, and
read at the base-shelf rule's full strength (§1) it is the rule's one stated
exception: `records/author-calls.md:751` sends the fill to `E84`, and the
contract keeps exit 1 on the base shelf because (b) has no home.
`doc.chiral:182`'s sentence on `protocol/` stands, since nothing forces that
edge. The order is CK55 §5 question 1's: `E84` through its step 3,
then `CK55`. No caller's import moves.

## 4. What it leaves open

- **`decision-lane-split.md:309`** reads "`lib/prelude/doc.chiral` is written by
  no arc". In its words it is file-wide, wider than the algebra. It is one of
  "three shapes a path glob gets wrong" (`:307`) in a table measured 2026-09-02
  from the six arcs' element lists (`:293-295`), and its job is to keep
  diagnostics' glob off the file (`:310-311`). Its named enforcer, the two
  seventh-constructor mutants (`:107-111`), refuses only an added arm, and the
  section it points to routes even an arm through an element (`:127`).
  `checker-core` is not among the six arcs. Every option here writes
  `doc.chiral`, and `CK55` writes it apart from this call (the measure, the
  frame sums, clamp and marker, about 90 lines, CK55 §6 Size), so the sentence
  does not tell the options apart. Whether `checker-core` may write the file is
  `CK55`'s audit's question.
- **No FD row pins a printer whose allocating exit was split from its layout
  layer.** The elimination of (b) leans on the splitting law and the contract,
  and on no precedent. If such a source is pinned, its reason is tested against
  `prelude.chiral:86`, `:99`, `:100`: the prelude already allocates.
- **`str-join` and `str-pad`'s other callers** keep their quadratics (CK55 §5
  question 6, unowned). Should a row take them, `prelude/string` importing
  `memory/build` is the same edge as (a), and this note is its precedent.
- The header's wording and `doc->str`'s result type are `CK55`'s SPEC.

## 5. The adversarial check, 2026-11-18

Run under `.planning/protocol/reconcile.md` §What keeps a dissolution honest,
on this note and `records/author-calls.md:774`. Verdict: **holds**. No
eliminated option revives, and one unlisted option falls. Every citation in
§0 to §4 was opened; the measurements were re-run at `8198972e` and agree (no
`prelude/` import from `memory/`, two `lib` callers and five sample roots of
`doc->str`, 60 importers of `memory/buf`).

| attempt | result |
|---|---|
| a constraint that does not say what the note claims: `MAP.md:106` | it puts `protocol` in the base shelf's tier too, and the tree refuses `prelude/` over `protocol/` (`doc.chiral:182`), so the tier licenses no edge. Corrected in §1. (a) does not lean on it after the correction |
| a principle read too strongly, inverted: the header as a rule | `docs/arcs/display-calculus-arc.md:414-419` and `docs/banks/render.md:174-177` read `doc.chiral:13-15` as a layering rule. At that strength (a) breaks it, and the test is whether another option then survives. (b) keeps the rule and has no home (§2); (c) falls on P3, (d) on P4, (e) on `:751`, none through the header. So (a) survives as the rule amended, which is how the row stated it. Recorded in §1 and §3 |
| a citation that does not say what the note claims: exit 2 | `doc.chiral:181-182` gives exit 2's move an import rule as its reason; the note had it as role. Corrected in §2. The difference from (b) stands: exit 2's home also fits its role, and no role directory takes exit 1 |
| the splitting law as (b)'s remover | `status: draft`, and exit 2 is a same-shape cut the tree made under a layering rule, so it does not remove (b) alone. Demoted in §2 to a supporting leg; the contract carries the elimination |
| a constraint that does not say what the note claims: (d)'s duplicate-owner leg | `lib/surface/pretty.chiral:12-15` names a second walk over one sum, and `decision-lane-split.md:142-147` a census of duplicate definitions. Seven fills over a piece list are neither. Dropped in §2; (d) falls on P4 alone, whose predicate holds |
| `decision-lane-split.md:309` | file-wide in its words and measured over six arcs, enforced for the algebra only; it bites every option and `CK55`'s other `doc.chiral` edits alike. Reread in §4. It revives nothing: no option leaves `doc.chiral` unwritten |
| an option nobody listed: (f) `str-join` fills through `bytes-concat`, `doc->str` keeps calling it | trapping on `cat-no-room` leaves `doc->str` trapping, against CK55 §5 question 3 and `docs/banks/attack-position.md:77`, `:86`. Answering the refusal changes `str-join`'s type: `prelude/string` takes (a)'s edge on (a)'s ground, `doc->str`'s declared answer names that refusal, and twelve more files change under question 6, which no row owns and this stage writes no roster row for. It does not tell the edge apart from (a) |
| an option nobody listed: a balanced pairwise `str-cat` join, no import | O(n log n) bytes copied, short of `CK55`'s linear obligation: a narrower claim, refused at step 1 |
| a source whose assumption chirality refuses | FD-179's two pins lean on flat libraries, and the note already uses them only against (b)'s move. Pinned lines checked: `LPOCFMTML:1005-1008`, `:1083-1087`, `LPWLPPRINT:62-64`, `:911-915` read as quoted |
