---
row: lowering-and-emit/LE40
arc: lowering-and-emit
title: a constructor's tag, boxedness and owning type are read through its own data type; erase and the case-type recovery resolve no constructor by its name alone
kind: law
origin: new
req: 5, 8, 1
status: draft
updated: 2026-11-08
---

# lowering-and-emit/LE40: a constructor resolved through its own data type

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** every constructor the lowering emits or dispatches on is
  resolved inside the data type it belongs to. A case's branch tags and its
  boxedness come from the scrutinee's type, a constructor's tag from the type
  `i-con` names, and erase holds no function from a constructor name alone to a
  tag, a type or a representation. Where the lowering does not know a
  scrutinee's type and must recover it from the arms, it admits only the one
  loaded type that can be the scrutinee's, and refuses the def naming the case
  otherwise. A phase runs PRB-188's repros and an erase-level judge. Two
  name-keyed reads above erase stay outside the row, each unreachable today and
  each named in §2: `closconv`'s arm typing and `specialize-singleton`'s
  projector match.
- **Serves:** requirement 5 of [[arcs/lowering-and-emit-arc]], *"A name a module
  defines for itself cannot be broken by another module defining the same
  name"* (`docs/arcs/lowering-and-emit-arc.md:214-219`): PRB-188's program
  breaks `ports/sock`'s `sp-ok` by declaring its own. Requirement 8, *"Every def
  that loads lowers, or the refusal names why"* (`:245`), for the recovery's
  refusal. Requirement 1 (`:179`) for the phase. The row's own `req` cell at `:674` reads `1`
  alone.
- **Goal:** [[goals/self-hosting]] condition 5 through the arc's `goals:` field
  (`docs/arcs/lowering-and-emit-arc.md:10-20`). The claim broken is PRB-188's,
  *"A program the kernel checks runs as typed"* (`records/lenses/problems.md:2613`).

## 2. What the tree holds

Measured 2026-11-08 at `1014c315`, compiler sha256 `05e5a73390ca…`.

- **Bank:** [[banks/erasure]] places representation erasure, the step that
  picks a constructor's tag and its immediate or boxed form, at
  `lib/lowering/tal/erase.chiral` (`docs/banks/erasure.md`, the head the bundle
  quotes). [[banks/module]] §4 answers *"You need namespaces to avoid name
  collisions"* by placing a module's identity in its type
  (`docs/banks/module.md:363-368`), and §5 item 6 records that the claim holds
  at the design tier and fails below resolution, in the emitted label space
  (`:431-447`). PRB-188 is a second instance of item 6, in the constructor
  space. No bank has a shard for constructor resolution, and none is owed: the
  shards are the sites below, each in its home.
- **The class:** type confusion, CWE-843, `docs/definitions/bug-classes.md:468`,
  whose row lists three routes (a `declare` retyped, an extern retyped, a
  compiler-known name re-declared). A case dispatched by another type's tags is
  a fourth route the row does not list. The row designs no primitive in an
  exposed position of [[banks/attack-position]]: it changes which declaration
  the lowering reads, so the position sweep does not apply.

### Every site that resolves a constructor

| site | resolves by | where | reached by |
|---|---|---|---|
| `ctor-tag` | name alone: the index of `cn` in the first type of the list that declares it | `lib/lowering/tal/erase.chiral:58-61` | `i-con`'s arm `:211`, `erase-branches` `:269` |
| `dname-of`, `boxed-of` | name alone: the first branch's `cn` picks a type, then `is-enum` on it | `erase.chiral:64-67`, `:79-83` | `erase-term`'s `n-case` at `:263` |
| `i-con`'s boxedness | the type: `is-enum env dn` | `erase.chiral:213` | every constructor |
| the data list erase reads | most recent first: `sig-add-data` conses (`lib/module/loader.chiral:95-96`) | | so a program's own type is found before a library's |
| `case-sty` through `ctor-data` | name alone: a scrutinee typed `tt-word` takes the first type declaring its first arm's name | `lib/lowering/upper/lower.chiral:177-191`, comment `:171-176` | `expr-case` `:357`, `tail-case` `:400` |
| `tail-case`, `build-outline` | the type: `find-data` on the scrutinee's `tt-data dn`, field types read inside that type's constructors | `lower.chiral:401-403`, `:374-376`, `tail-branches` `:413` | every case; the type is dropped at `tt-case` (`:407`, `:381`) |
| `tt-case` | carries no type | `lib/lowering/tal/ssa.chiral:41` | |
| `expr-con` | the type: `find-data dn` then `l-find-ctor` | `lower.chiral:341-349` | `i-con` carries `dn` (`ssa.chiral:31`) |
| the front | `t-con` keeps `dn` | `lib/lowering/compile-front.chiral:169` | `t-case` carries no type (`lib/surface/syntax.chiral:37`, front `:170`) |
| the surface | name alone: `assoc name (se-ctors sig)` gives a constructor its home | `lib/surface/surface.chiral:188-189`, `head-shape` `:229` | every source constructor; checked by the kernel |
| the kernel at a constructor | the type: under an expected type a home other than the expected one refuses, `jg-ctor-other-data` | `lib/typing/kernel.chiral:1286-1294` | so a wrong home from the surface is refused, fail closed |
| the kernel at a case | the type: each arm looked up in the scrutinee's own declaration, arity compared | `kernel.chiral:1504-1515`, `:1516-1522` | |
| `fold`'s known constructor | name inside one case: `cv-c cn` drops `dn` (`lib/lowering/upper/optimize.chiral:100`), and `dispatch` matches it against the same case's branches (`:126-131`) | | sound: the register is the scrutinee, so its constructor and the branches are one type |
| `fold`'s and `dead`'s builders | the type: `(i-con dst "Bool" cn nil ty)` `:92`, `sv-con dn cn` `:250` | `optimize.chiral` | |
| `tal/check`'s `ck-scrut-dn` | name alone, `case-sty`'s twin | `lib/lowering/tal/check.chiral:138-139`, used `:306` | outside the closure |
| hand-TAL record builders | a literal tag, written against the declaration's order by a person | `lib/lowering/tal/sys.chiral:930` builds `(sp-ok fd0 fd1)` as `(ti-cona 13 0 …)`; `lib/ports/sock.port:37` states the order in a comment | no gate: a grep of `tools/test/*.sh` and `prog/gate-*.chiral` for `ti-cona` returns no file; `lowering-and-emit/LE41` (`docs/arcs/lowering-and-emit-arc.md:675`, PRB-190) |
| `closconv`'s arm typing | name alone: `arm-ctx` types a case arm's binders through `sv-ctor-fields`, the first `(cn, fields)` pair in `sv-ctors` (`lib/lowering/upper/closconv.chiral:873-878`, `:884-888`), built from every data declaration in the sig's order (`closconv-driver.chiral:83-94`); Core's `c-case` carries no type (`lib/surface/surface.chiral:56`, `carm` `:76`) | `cwalk-arms` `:866`, `rw-arms` `:1334` | decides whether an application of an arm binder routes through `$apply`. Unreachable today: a constructor a program shadows is buildable in no source module, since library code resolves against the program's types too (probe s1 below), and no hand-TAL record has a function-typed field |
| `specialize-singleton`'s projector match | name alone: `proj-idx` takes any one-arm case on its parameter whose arm names the singleton's constructor as that singleton's projector (`lib/lowering/upper/specialize-singleton.chiral:99-110`), found over every global (`:197`) | `process-one` `:201` | unreachable today: a program declaring the singleton's constructor name gets the library's own construction refused at load (probe s1) |
| `tal/eval`'s dispatch | name: `v-con cn` against each branch's `cn` (`lib/lowering/tal/eval.chiral:228-232`) | | an evaluator that keeps names, with no importer (`docs/arcs/lowering-and-emit-arc.md:221-226`, requirement 6) |

Data type names are unique per program: `load-data` and `grp-add` refuse a
second declaration, `r-redeclared (subj-data dn)` (`lib/module/loader.chiral:746`,
`:768`), against the one program-wide sig every module loads into. So `(dn, cn)`
is a total key and `dn` alone names one declaration. `dn` carries no module
key and needs none while that refusal holds: probe d0, a program declaring
`(data SockPairR () (zz))` beside `ports/ports`, stops at `load: data
redeclared: SockPairR`. A surface rule that let two modules each declare a type
of one name (`records/author-calls.md:740` option (c)) would make `dn`
ambiguous, and this row's key would then have to carry the module path
`MAP.md:54-65` makes the module's identity.

Erase's and lower's data list is a subset of the loaded declarations:
`datas->n-k` drops a whole type when one of its fields does not lower
(`lib/lowering/compile-front.chiral:371-372`, `:393-396`), and `case-sty` reads
that list (`lower.chiral:357`, `:400`). A dropped type can still be a
scrutinee's type the kernel checked.
The loader makes no constructor check: a grep for `r-redeclared (subj` over
`lib/` finds the extern, atom and data producers and none for `subj-ctor`,
whose message `lib/typing/diag.chiral:352` carries.

### The construction side

`i-con` is built at `lower.chiral:349` (`expr-con`), `:231` (`mk-unit-after`,
type `"Unit"`), `optimize.chiral:92` and `:250`, and in hand TAL as `ti-cona`.
Erase reads its boxedness through `dn` and its tag through `cn` alone
(`erase.chiral:211-215`), so a constructor of type `T` gets `T`'s boxedness and
the tag of whichever type the list finds first. No source route to a
disagreement was found: a source constructor's `dn` is the surface's
first-match home, and the surface's list and erase's list put the same type
first, which PRB-188's `Pk` probe shows from the source side
(`records/lenses/problems.md:2614`). The construction
side holds by two lists sharing one order.

### The census

An s-expression scan of every `data` form in the `.chiral`, `.port`, `.prog`
and `.manifest` files under `lib/`, `prog/` and `tools/` (scratch scanner,
2026-11-08) reads 1,073 forms. 17 constructor names are declared by two or more
types of different names:

| names | types, position and count | agree |
|---|---|---|
| `sp-ok`, `sp-err` | `SockPairR` 0 and 1 of 2 (`lib/ports/sock.port:38-40`), `SpawnRes` 0 and 1 of 2 (`lib/runtime/proc.chiral:67-68`) | yes, all boxed |
| `r-ok`, `r-err` | `RR` 0 and 1 of 2 (`lib/surface/sexp.chiral:21`), `RunR` 0 and 1 of 3 (`lib/lowering/tal/eval.chiral:34`) | yes |
| `q0`, `q1`, `qw` | `Qtt` (`lib/typing/effects.chiral`), `Qty` (`lib/typing/qtt.chiral`), 0 to 2 of 3, enums | yes |
| `det-none`, `det-r` | `DetachR` (`lib/capability/lincoll.chiral`), `DetR` (`tools/test/samples/_wip/cn-sched.prog`) | yes |
| `sst` | `SrcSt` (`lib/surface/parse.chiral:499`), `SSt` (`prog/demo/sensor-core.chiral:35`) | yes |
| `v-ok` | `Walked` (`lib/typing/totality.chiral`), `VolumeR` (`prog/unit/recording.chiral`) | yes |
| `ma`, `mb`, `mk`, `node`, `circle` | fixtures under `tools/test/samples/` | yes |
| `v-con` | `Value` 7 of 11 (`lib/typing/kernel.chiral:32`), `Value` 2 of 3 (`lib/evidence/interp.chiral:28`), `Val` 3 of 4 (`lib/lowering/tal/eval.chiral:32`) | no |

`v-con`'s first two declarers share the type name `Value` and cannot load
together (`loader.chiral:746`), and `tal/eval` has no importer (PRB-188). So no
pair two programs can load together disagrees today, and no root in the tree
miscompiles, which is PRB-188's own reading. Two pairs load together. `SockPairR`
with `SpawnRes`, through `ports/ports` and `runtime/proc` (PRB-187's program,
22 tracked files that import both by name, and so every native judge on
`lib/evidence/gate-judge.chiral`, one of the 22).
`Qtt` with `Qty`, in the compiler itself: `typing/kernel` imports `typing/qtt`,
and `module/sig-driver` imports `typing/row-infer` and `lowering/upper/eff-lower`
(`lib/module/sig-driver.chiral:23-24`), which import `typing/effects`; both are
three nullary constructors in one order. `lib/ports/` declares 18 data types and
50 constructor names. A second scanner, written for the audit, reads 1,034
`data` forms and the same 17 names.

**The recovery's reach, read statically.** Every case in `lib/` over `q0`,
`q1` or `qw` arms, twelve sites (`effects.chiral:40`, `:46`, `kernel.chiral:371`,
`:378`, `:611`, `:616-618`, `diag.chiral:300`, `pretty.chiral:233`,
`compile-front.chiral:31`, `closconv-driver.chiral:30`), cases a parameter its
def declares at `Qty` or `Qtt`, which lowers as `tt-data` and never reaches the
recovery. Every case in `lib/`, `prog/` and `tools/` over `sp-ok` binds it at one
field or at two, and `SpawnRes` declares one and `SockPairR` two
(`lib/runtime/proc.chiral:67-69`, `lib/ports/sock.port:38-40`), so the arity
filter separates each. No case found in the tree would refuse. A word-typed
case is invisible to grep, so the count over compiled roots stays owed (the
unrostered table).

### The probes

Each through `bin/chirality run` under `contain.sh` at 1024 MB, each under 1 s
and 13 to 18 MB. Every file imports `prelude/prelude` and `ports/ports` and
cases `socketpair`'s result, its `sp-ok` arm closing both sockets and answering
42. `idw` is `(def idw (-> (0 A (type 0)) (1 x A) A) (lam (A x) x))`, so
`(idw SockPairR (socketpair unit))` reaches the case typed `tt-word`. Files
kept at the session scratchpad `probe/`.

| probe | the program's own type | scrutinee | `sp-err` arm | exit |
|---|---|---|---|---|
| b0 | none | own | `1` | 42 |
| t1 | `(data Sh () (sp-err (m I64)) (sp-ok (a I64)))` | own | `1` | 1 |
| t2 | the same | own | `(str-len m)` | 139 |
| t3 | `(data Sh () (sp-err) (sh1))` | own | `7` | 16 |
| t4 | `(data Sh () (sp-ok (a I64) (b I64)) (sp-err (m I64)))` | own | `(str-len m)` | 42 |
| w0 | none | `tt-word` | `1` | 42 |
| w1 | `(data Sh () (sp-err (m I64)) (sp-ok (a I64) (b I64)))` | `tt-word` | `1` | 1 |
| w2 | t4's | `tt-word` | `(str-len m)` | 42 |

t1 to t3 are PRB-188's repros and read as PRB-188 records them. t4 and w2 are
the controls: a type sharing both names in `SockPairR`'s order runs correctly,
so the fault is the order a name read lands on. w1 goes through `case-sty`'s
recovery (`lower.chiral:189`), which hands `tail-case` the type `Sh` before
erase is reached, so an erase that read by the case's type would still be
handed `Sh` and still exit 1. That last step is read off the code; no fixed
compiler was built.

The audit re-ran all eight at `120cd3bd` against the same compiler sha256 and
read the same exits, and added three, kept at the session scratchpad `audit/`:

| probe | program | reads |
|---|---|---|
| d0 | `(data SockPairR () (zz))` beside `ports/ports` | `load: data redeclared: SockPairR` |
| s1 | `memory/alloc-growing` imported, the program declaring `(data Al () (alloc (a I64) (b I64) (c I64) (d I64) (e I64)))` | `load: alloc checked against a different data type`: the library's own `(alloc …)` resolves to the program's type and is refused. Its control s0, the constructor named `alc`, exits 42 |
| c1, c2 | `(data B () (mk (f (=> I64 I64))))` and `(data A () (mk (x I64)))` in one file, B's `mk` built and applied | c1, A second: refused as s1 is. c2, B second: exits 42 |

So a constructor a program shadows is built by hand TAL alone, which is why the
two name reads above erase in the site table are unreachable today.

### What is planned against the same lookup

- `E83`'s SPEC gives `tt-case` a `(dn (Maybe Str))`, `some dn` from the
  scrutinee's own type and `none` where `case-sty` recovered it by name, and
  frees only at `some dn`
  (`docs/elements/specs/E83-alloc-reuse-static-free-reuse-SPEC.md:95`). Its
  order row says it does not wait on this row, writes no word outside one cell
  of the scrutinee's type and class when built first, and that this row landing
  first stops its step 0 for a revisit that reads this row's field (`:92`).
  Row V16 reads PRB-188's repro at exit 3 with this row unbuilt and 42 with it
  built (`:366`); mutant MV17 restores the name read (`:414`). `E83`'s step 0
  waits on `E260`, `E269`, `E277` to `E279`, `E82`, `E84` and `E268`, and on
  `CK35`'s author call (`:92`).
- `lowering-and-emit/LE26` plans *"one from constructor name to tag and one
  from constructor name to owning type"* (`docs/arcs/lowering-and-emit-arc.md:303`):
  two maps keyed by a name alone, which is PRB-188 built once per compile.
- The arc's G7 table reads `ctor-tag` at 13.8% of a self-compile inclusive and
  `boxed-of` at 3.5% (`docs/arcs/lowering-and-emit-arc.md:131`).

### Prior art

[[records/findings]] FD-15 (`records/findings.md:152`) pins the typed assembly
pipeline as five type-preserving translations, each phase carrying its type
translation down, which is the frame in which a constructor at the lower level
is read through its translated type. `grep -i` of `records/findings.md` for
`disambiguat`, `type-directed` and `duplicate constructor` returns one hit, a
parser-precedence row at `:2641`, and nothing on constructors. How published
compilers key a constructor to its type when two types share a name (OCaml's
type-directed constructor disambiguation, Haskell's module-qualified
constructors) is unpinned and owed to `research`, from memory; nothing below
leans on it.

## 3. The delta

What exists: the type is known at every construction (`i-con`'s `dn`) and at
every case whose scrutinee is typed (`tail-case`'s `dn`), the declaration is
found by type name in one walk (`find-ddata`, `erase.chiral:46-48`), and the
index inside it is `dctor-index` (`:51-54`). What is missing:

1. **The case's type reaching erase.** `tt-case` drops the `dn` that
   `tail-case` and `build-outline` hold.
2. **Erase reading inside the type.** A branch's tag through `dn`'s
   constructors, the case's boxedness through `is-enum env dn`, the
   constructor's tag through `i-con`'s own `dn`; a constructor missing from its
   type an `xf-err`. `ctor-tag`, `dname-of` and `boxed-of` deleted, so erase
   holds no name-alone resolution to call.
3. **The recovery admitting only the scrutinee's type.** `case-sty` answers a
   type only when exactly one loaded type declares every arm's constructor at
   the arm's binder count, and otherwise the def is skipped with a reason
   naming the case's constructor and the types that declare it. The count runs
   over every declaration the program loads, the types `datas->n-k` drops
   included (§2), so the drop list reaches `case-sty` beside `ce-datas`; a
   singleton that is a dropped type skips the def as an unknown data type does
   today (`lower.chiral:402`).
4. **The consumers of `tt-case` carrying the field.** Every pattern and
   construction of it: `optimize.chiral` (`:126-131`, `:166`, `:193`, `:227`),
   `compile-back.chiral:165` and `:314`, `eff-lower.chiral:87`,
   `tal/eval.chiral:228`, `tal/check`'s pattern at `:304` with `ck-scrut-dn`
   replaced by the field, `prog/optimizer-census.prog:109`, and
   `tools/test/tal-check.sh`'s five constructions (`:211`, `:214`, `:260`,
   `:272`, `:278`). Ten patterns and six constructions under `lib/`, the count
   `E83`'s SPEC took (`:95`) and a grep re-reads at `120cd3bd`.
5. **A phase.** PRB-188's repros, the recovery's refusal and its unique
   control, PRB-187's program, and an in-process judge over `erase-fn` with
   two types that order one name differently.

Outside this row: the hand-TAL builders' literal tags, tied to their
declarations by nothing, are `lowering-and-emit/LE41`'s (PRB-190); `closconv`'s
arm typing and `specialize-singleton`'s projector match read a constructor by
name above erase, over Core, whose `c-case` carries no type, and both are
unreachable while the surface resolves every module against the program's
types (§2, probe s1). The unrostered table carries them.

**Verdict:** a real delta, at four sites in the lowering and one phase.

## 4. The shapes

### Shape A: the type carried to erase, the recovery unique or refused

- **Form:** `tt-case` gains `(dn Str)` last, set from the `tt-data dn` that
  `tail-case` (`lower.chiral:401`) and `build-outline` (`:374`) already match.
  Erase resolves a case's branches inside `find-ddata env dn` and a
  constructor inside its `dn`, and the three name-alone helpers go. `case-sty`
  filters the loaded types, dropped ones included, to those declaring every
  arm's `cn` with the arm's `nvars` fields and answers only a singleton that
  lowers. The kernel checked every arm against the scrutinee's own declaration
  with its arity (`kernel.chiral:1504-1522`), so the scrutinee's type is in the
  set and a singleton is it. Counted over `ce-datas` alone, a dropped
  scrutinee type would leave another type the singleton.
- **Costs:** one field, about 25 lines changed in erase and lower, and the
  `tt-case` sites of §3 item 4. Per case erase walks the data list once by type
  name, where today each branch walks every declaration's constructors; the
  speed change is unmeasured. A word-typed case whose arm set two loaded types
  declare at the same arities stops lowering with a named reason (w1).
- **Forbids:** in erase and lower, a tag, boxedness or field type read from a
  type other than the one the kernel checked. Erase has no function that takes
  a name without its type, and lower has one, which returns only the type the
  kernel's check leaves possible. `closconv`'s arm typing above them still
  reads by name (§2), unreachable today.

### Shape B: one constructor namespace per program, refused at load

- **Form:** `load-data` and `grp-add` refuse a constructor name any loaded type
  already declares, `r-redeclared (subj-ctor cn)`, whose message exists
  (`diag.chiral:352`). Erase keeps its name lookup, now unambiguous.
- **Costs:** the 50 constructor names of `lib/ports/` are reserved in every
  program that imports `ports/ports`; PRB-187's program, which loads and exits
  42 today, is refused until `SpawnRes` or `SockPairR` renames its pair. The
  tree's practice for PRB-121 was that rename, case by case (`KeccakSt`,
  `ChaSt`). Erase stays correct only while every `DData` it receives passed the
  load check, a guarantee carried across the loader, the front and lower, with
  generated types such as `$clo` (`lib/lowering/upper/closconv-driver.chiral:258`)
  outside the check.
- **Forbids:** two modules each naming a constructor of their own the same way,
  which requirement 5 asks to allow. `lowering-and-emit/LE18` weighed the same
  shape for labels and set it aside because it *"forecloses the co-existence
  the row exists to create"* (`docs/arcs/parts/lowering-and-emit-LE18.md:414-417`,
  Shape E at `:386-399`).

### Shape C: erase reads `E83`'s optional type, by name where it is absent

- **Form:** `E83`'s `(dn (Maybe Str))`: erase reads inside `dn` at `some` and
  by name at `none`.
- **Costs:** the least code. It leaves `case-sty`'s recovery choosing by name,
  so w1 still exits 1, and it leaves a name path inside erase for the `none`
  case.
- **Forbids:** the own-typed repros t1 to t3 and nothing on the word path.

### Shape D: the type arguments carried through lowering

- **Form:** no scrutinee reaches a case typed `tt-word`: `DCtor` keeps a
  parameter's index where it flattens it today, `tt-data`'s `targs` are kept
  where `expr-con` writes `nil` (`lower.chiral:349`), and a call to a
  polymorphic def gets its result instantiated from the type arguments the
  front drops (`compile-front.chiral:160`).
- **Costs:** a change through the front, lower and every reader of `TalTy`,
  far past this row's sites.
- **Forbids:** what A forbids, and lowers the word-typed cases A refuses. It
  widens what lowers, a requirement 8 question no root measures today.

**The tree does not settle the shape.** A, B and D differ in what they make
possible, and C is A's erase half alone.

## 5. The call

- **Chosen: Shape A.** It makes the wrong resolution unconstructible where the
  lowering knows the type and fail closed where it does not, it holds whatever
  rule the surface adopts for shared names, and it lets the program the tree
  loads today keep loading. B guards erase from three stages away and refuses
  that program. C leaves w1. D costs the front and lower for programs no root
  holds.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Resolve by type in the lowering, or refuse shared constructor names at load | RESOLVED: by type | Requirement 5 (`docs/arcs/lowering-and-emit-arc.md:214-219`); `LE18`'s call against the load-time refusal (`docs/arcs/parts/lowering-and-emit-LE18.md:414-417`); [[banks/module]] §4, a module's identity in its type (`docs/banks/module.md:363-368`); `MAP.md:54-65`, which keys a module by its path so that *"basename collision is unreachable rather than named"*. Whether the surface keeps shadowing, refuses or qualifies a shared name is the open namespace question at `records/author-calls.md:740` option (c), which PRB-121's owner line also routes there. Shape A needs no answer from it for constructor names, and erase and `case-sty` hold under each. Two parts do not: `dn` is unique only while the loader refuses a second type of one name (§2, probe d0), and `closconv`'s arm typing and `specialize-singleton`'s projector match become reachable under any rule that lets a library build a constructor a program shadows (§2, probe s1). That question's ruling is a trigger for a `revisit` of this row |
| 2 | `tt-case`'s field `Str` or `Maybe Str` | RESOLVED: `Str` | Every `tt-case` lower builds holds a `tt-data` at that point: `tail-case` matches `(tt-data dn dargs)` at `lower.chiral:401` and skips otherwise (`:408`), `build-outline` reads `data-dn sty` at `:374` from `expr-case`'s `tt-data` match (`:358`), and an armless case on a word scrutinee is already skipped, `case-sty` answering `sty` for `nil` arms (`:187`) |
| 3 | The recovery's rule | RESOLVED: the singleton of loaded types, those `datas->n-k` drops included, declaring every arm's constructor at the arm's binder count, else a skip naming the first arm's constructor and the declaring types; a dropped singleton skips | The kernel looks each arm up in the scrutinee's declaration and compares the binder count with its fields (`kernel.chiral:1504-1515`, `:1516-1522`), so the scrutinee's type is in that set and a singleton is it. The set is the kernel's, the sig's declarations, and the lowering's list drops some of them (`compile-front.chiral:393-396`). The binder count and the lowered field count agree: `ctors->n` keeps every field, erased ones included (`compile-front.chiral:381-388`), and the front's arm keeps the source binder count (`:187-191`). The refusal is requirement 8's (`docs/arcs/lowering-and-emit-arc.md:245`). w0 lowers (one type), PRB-187's word variant lowers (`SpawnRes`'s `sp-ok` has one field against the arm's two), w1 refuses |
| 4 | Which builds first, this row or `E83` | RESOLVED: this row first | It waits on nothing; `E83`'s step 0 waits on eight elements and an author call (`E83` SPEC `:92`). `E83`'s SPEC already provides for this order (`:92`): if this row lands first, its step 0's re-take of the `tt-case` line stops the build and the SPEC is revisited to read this row's field for `dn`. This design hands that revisit four items: `E83`'s `(dn (Maybe Str))` and the flag `expr-case` hands through `outline` (`:95`) give way to this row's `(dn Str)`, MV17 (`:414`) is restated against a deleted `dname-of`, and whether a case at a uniquely recovered type frees is that revisit's to decide. V16 then reads 42 (`:366`). DEFERRED to that revisit of `memory-discipline/M3` (`E83`) |
| 5 | `LE26`'s two name-keyed maps | RESOLVED: outside this row, and `LE26`'s row text is owed a `revisit` | Requirement 5 (`docs/arcs/lowering-and-emit-arc.md:214-219`) rules out a map from a constructor name alone. After this row erase looks a constructor up inside its type, so the map `LE26` would build is one from a type name to its constructors. `LE26` (`:303`) is open and unminted, so its row text, which built as written reinstates PRB-188, is revisited before its design (the unrostered table) |
| 6 | `fold`'s name match | RESOLVED: unchanged | The known constructor and the branches it is matched against belong to the scrutinee register's one type (`optimize.chiral:100`, `:126-131`) |
| 7 | `tal/check`, outside the closure | RESOLVED: carries the field | Its `tt-case` pattern (`check.chiral:304`) changes with the IR, and `ck-scrut-dn` (`:138-139`) is replaced by reading `dn`; `tools/test/tal-check.sh` writes `dn` in its five hand-built cases |

## 6. The mint packet

- **Elements:** one. The field, erase's reads and the recovery constrain each
  other: the field without the recovery hands erase `case-sty`'s wrong type
  (w1), and the recovery without the field leaves erase reading names.
- **Band:** `UNASSIGNED`. The arc reserves no block (the arc's preamble,
  *reserved element block: none*), so the mint takes the next free number.
- **Catalog row:**
  `| E<NN> | **A constructor is resolved through its own data type**: tt-case carries the scrutinee's data name (dn Str) from tail-case and build-outline; erase reads a branch's tag inside dn's constructors, the case's boxedness by is-enum on dn, and an i-con's tag inside the dn it carries, a constructor missing from its type answering xf-err; ctor-tag, dname-of and boxed-of are deleted; case-sty recovers a word-typed scrutinee's type only as the one loaded type declaring every arm's constructor at the arm's binder count, and otherwise skips the def naming the constructor and the types declaring it. Refuses PRB-188 (t1 exit 1, t2 139, t3 16, each to 42) | law | type-preserving translation, each phase carrying the type down (FD-15); research owed on OCaml's and Haskell's handling of a constructor name two types share | PAPER | PRB-188: a checked program declaring a constructor a port record names runs the wrong arm of its case; PRB-187: E83's free reads the same lookup | SH |`
- **Ledger row:**
  `| E<NN> | erase | design | **A constructor is resolved through its own data type.** tt-case gains (dn Str) set at lower.chiral's tail-case and build-outline; erase-branches and erase-term read inside find-ddata env dn, i-con's arm inside its dn; ctor-tag, dname-of, boxed-of deleted; case-sty's ctor-data answers the singleton of loaded types, those compile-front's datas->n-k drops included, declaring every arm at its arity, or a skip; optimize, compile-back, eff-lower, tal/eval, tal/check, optimizer-census and tal-check.sh carry the field. Check: a phase, R1 to R3 PRB-188's t1, t2, t3 each exit 42, R4 w1 refused naming sp-err with Sh and SockPairR, C1 w0 exit 42, R5 PRB-187's program and its word-typed variant each exit 42, R6 an in-process judge erasing hand TFns over types A (x y) and B (y x): i-con B x and a B case's x branch each tag 1, a case's branch absent from its dn an xf-err; mutants MT (branch tags by name, R1 R2 R6), MB (boxedness by first arm, R3), MC (i-con tag by name, R6), MR (recovery by first arm, R4 exits 1), MA (arity filter dropped, R5's variant refused); S1 every root's ELF sha256 equal to step 0's; BUILD RULE C1 == C2 | lowering-and-emit/LE40, PRB-188, PRB-187 | SH |`
- **Size:** about 12 files and 105 lines in the tree, and the phase. `ssa.chiral:41`,
  1. `erase.chiral`, about 25 deleted (`:56-67`, `:77-83`) and 15 written at
  `:211-215`, `:259-275`. `lower.chiral`, about 20: the recovery at
  `:177-191` and the two `tt-case` constructions. `compile-front.chiral` and
  `compile-back.chiral`, about 10, the drop list handed to `case-sty` and two
  patterns. `optimize.chiral`, 4; `eff-lower.chiral`, 1; `tal/eval.chiral`, 1;
  `tal/check.chiral`, about 8; `prog/optimizer-census.prog`, 1;
  `tools/test/tal-check.sh`, 5. The judge and its script, about 150 by
  `LE37`'s in-process judge, sized at about 60 lines for its root
  (`docs/arcs/parts/lowering-and-emit-LE37.md:232`).
  Counts of `tt-case` sites from `E83`'s SPEC (`:95`), re-taken at the SPEC's
  step 0. No emitted byte moves where no two loaded types order a shared name
  differently, which §2's census finds for every pair that loads together, so
  S1 and `C1 == C2` are the expectation.
- **Related:** [[arcs/lowering-and-emit-arc]], `lowering-and-emit/LE18`
  (`E154`), `lowering-and-emit/LE26`, `memory-discipline/M3` (`E83`),
  `records/lenses/problems.md` PRB-121, PRB-187, PRB-188, [[records/findings]]
  FD-15, `docs/definitions/bug-classes.md:468`.

### Needed and unrostered

| what | why this row needs it | where it would go |
|---|---|---|
| the hand-TAL builders' tags checked against their declarations | 67 `ti-cona` instructions in `sys.chiral` and one in `bytes.chiral` (`E83` SPEC `:89`) write a literal tag, `(sp-ok fd0 fd1)` at tag 0 (`sys.chiral:930`), tied to `SockPairR`'s order by a comment (`sock.port:37`); reordering a port's constructors builds every such record at another constructor's tag, and no gate reads them. `E83`'s `lin-hand-builds` table compares field counts for linear records alone (`:89`) | rostered: `lowering-and-emit/LE41` (`docs/arcs/lowering-and-emit-arc.md:675`), PRB-190. This row does not claim it |
| `closconv`'s arm typing and `specialize-singleton`'s projector match read through the constructor's type | both read a constructor by name over Core (`closconv.chiral:873-888`, `specialize-singleton.chiral:99-110`), and Core's `c-case` carries no type (`surface.chiral:56`); unreachable today (probe s1), reachable under a surface rule that lets a library build a constructor a program shadows | a roster row in this arc, opened by the orchestrating session, its trigger the ruling at `records/author-calls.md:740` |
| `LE26`'s row text revisited | `docs/arcs/lowering-and-emit-arc.md:303` plans maps from a constructor name alone, which requirement 5 rules out once this row lands | a `revisit` of `lowering-and-emit/LE26`, before its design. ⚑ Done 2026-11-08, `records/lowering-and-emit.md` LE-08: one map keyed by `dn` |
| the recovery's refusals counted over the corpus | §2 finds two pairs that load together, `SockPairR` with `SpawnRes` and `Qtt` with `Qty`, the second in the compiler; arity separates every `sp-ok` case found, and every `q0`/`q1`/`qw` case found cases a typed parameter. A word-typed case over `sp-err` alone with a default, in a program loading the first pair, or over `q`-arms in the compiler, would refuse, and a refused compiler def fails `C1 == C2` | the SPEC's step 0: every root and the compiler compiled under the change, refusals and hashes against base, any refusal stopping the build for a `revisit` of this row |
| every `i-con`'s `dn` present in erase's data list | today an unknown `dn` erases boxed with the tag found by name (`erase.chiral:213`, `is-enum` false on `none`); after this row it is an `xf-err`. The generated `$clo` declaration joins the data at `closconv-driver.chiral:258` | the SPEC's step 0, on the compiler blob and every root |
| PRB-188's route added to the type-confusion row | `docs/definitions/bug-classes.md:468` lists three routes | the register |

## 7. Design audit, 2026-11-08

`pipeline-audit` at DESIGN level, the working tree at `120cd3bd`, compiler
sha256 `05e5a73390ca…`. **Verdict: PASS.** No blocking FLAG.

**What holds.** Every §2 citation was re-opened and says what §2 says:
`erase.chiral:46-48`, `:51-54`, `:58-61`, `:64-67`, `:75`, `:79-83`, `:211-215`,
`:259-263`, `:269`; `lower.chiral:165-191`, `:341-349`, `:351-359`, `:372-382`,
`:397-408`, `:410-420`; `ssa.chiral:31`, `:41`; `check.chiral:138-139`, `:304`,
`:306`; `optimize.chiral:92`, `:100`, `:126-131`, `:166`, `:193`, `:227`, `:250`;
`loader.chiral:95-96`, `:746`, `:768`; `kernel.chiral:1286-1294`, `:1504-1522`;
`surface.chiral:188`, `:229`; `compile-front.chiral:160`, `:169-170`;
`syntax.chiral:37`; `diag.chiral:352`; `closconv-driver.chiral:258`; the arc's
`:131`, `:179`, `:214-219`, `:245`, `:303`, `:674`; [[banks/module]]'s
`:363-368`, `:431-447`; `bug-classes.md:468`; FD-15 at `findings.md:152`;
`MAP.md:54-65`; `LE18`'s `:414-417`; `LE37`'s `:232`; PRB-188 at
`problems.md:2613`; `E83`'s SPEC `:89`, `:92`, `:95`, `:366`, `:414`. The eight
probes re-ran at the recorded exits. Check 2: no element reads a case's tag or
boxedness through its type; `E83`'s planned `(Maybe Str)` serves its free alone
(`:95`). Check 3: four shapes, each distinct in what it forbids. Check 5: the
band reads `UNASSIGNED`, both rows match `E293`'s columns, every `E#` named is
minted (`E83`, `E154`), and `LE18`, `LE26`, `LE37`, `LE41` exist.

**The hardest tests.**

| test | reading |
|---|---|
| name-only resolution left after the deletions | three outside erase: `closconv`'s arm typing and `specialize-singleton`'s projector match, both unreachable today (probe s1), and `tal/eval`'s dispatch, with no importer; `fold`'s match is sound by its register; `l-find-ctor` and `tck-find-ctor` read inside a type already chosen. The title and §1 claimed every lowering step; narrowed to erase and the recovery, the two upper reads in §2 and the unrostered table |
| is `dn` unique, and does it carry the module | unique per program by the loader's refusal over the one program-wide sig (probe d0); it carries no module and needs none while that refusal holds, which §2 and Q1 now say, with the namespace ruling as a revisit trigger |
| does the recovery's refusal refuse a program in the tree | no case found would. The census missed `Qtt` with `Qty`, which the compiler loads together; every case over their arms cases a typed parameter. A word-typed case is invisible to grep, so the count over compiled roots stays the SPEC's step 0, now with the compiler named and a refusal stopping the build |
| PRB-188's repros and w1 each with a row and a mutant | t1 R1 and t2 R2 under MT, t3 R3 under MB, w1 R4 under MR, w0 C1 the control |
| the order before `E83`, and PRB-190 | this row first, which `E83`'s `:92` provides for; Q4 now separates what `:92` says from what this design hands that revisit. PRB-190 is `LE41`'s, and the unrostered row points there |

**FIX, applied in place.**

1. The title, §1 and Shape A's Forbids claimed no lowering step resolves a
   constructor by name; `closconv.chiral:873-888` and
   `specialize-singleton.chiral:99-110` still do. Narrowed, both added to the
   site table with probe s1's reachability reading, and a row added to the
   unrostered table.
2. The recovery's set: `case-sty` reads `ce-datas`, from which `datas->n-k`
   drops a type with a field that does not lower (`compile-front.chiral:393-396`).
   Counted there, a dropped scrutinee type leaves another type the singleton,
   the same miscompile. §3 item 3, Shape A, Q3 and the ledger row now count
   every loaded declaration and skip a dropped singleton.
3. §3 item 4 and the size omitted four `tt-case` patterns:
   `compile-back.chiral:165`, `:314`, `eff-lower.chiral:87`,
   `tal/eval.chiral:228`. Added, the ledger row too.
4. The census read one co-loaded pair; `Qtt` with `Qty` is a second, in the
   compiler. Added with the static reach reading.
5. Q5 deferred to `LE26`, which is unminted (check 4). Recast as RESOLVED
   against requirement 5, with `LE26`'s row text owed a `revisit`.
6. Q1 said Shape A holds under every surface rule; it holds for erase and the
   recovery, and `dn`'s uniqueness and the two upper reads depend on the rule.
   Stated, the ruling at `records/author-calls.md:740` named as a revisit trigger.
7. The unrostered row for the hand-TAL tags pointed at a row to be opened;
   `LE41` (`docs/arcs/lowering-and-emit-arc.md:675`) and PRB-190 hold it.

**Prior art.** FD-15 frames the type carried down each translation. How
published compilers key a constructor to its type when two types share its name
stays unpinned and owed to `research`, and the call does not lean on it.

**Check 6 does not apply.** The row changes which declaration the lowering
reads and designs no primitive that builds, parses, frees, indexes or crosses
at an exposed position.

**Next step.** `design-to-spec` on the minted element.
