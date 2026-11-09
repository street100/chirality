---
row: lowering-and-emit/LE40
arc: lowering-and-emit
title: a constructor's tag, boxedness and owning type are read through its own data type; no lowering step resolves a constructor by its name alone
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
  otherwise. A phase runs PRB-188's repros and an erase-level judge.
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
| hand-TAL record builders | a literal tag, written against the declaration's order by a person | `lib/lowering/tal/sys.chiral:930` builds `(sp-ok fd0 fd1)` as `(ti-cona 13 0 …)`; `lib/ports/sock.port:37` states the order in a comment | no gate: a grep of `tools/test/*.sh` and `prog/gate-*.chiral` for `ti-cona` returns no file |

Data type names are unique per program: `load-data` and `grp-add` refuse a
second declaration, `r-redeclared (subj-data dn)` (`lib/module/loader.chiral:746`,
`:768`). So `(dn, cn)` is a total key and `dn` alone names one declaration.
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
miscompiles, which is PRB-188's own reading. The pair a program loads together
in practice is `SockPairR` with `SpawnRes`, through `ports/ports` and
`runtime/proc` (PRB-187's program). `lib/ports/` declares 18 data types and 50
constructor names.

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
   naming the case's constructor and the types that declare it.
4. **The consumers of `tt-case` carrying the field.** `optimize.chiral`'s four
   rebuilds (`:126-131`, `:166`, `:193`, `:227`), `tal/check`'s pattern at
   `:304` with `ck-scrut-dn` replaced by the field,
   `prog/optimizer-census.prog:109`, and `tools/test/tal-check.sh`'s five
   constructions (`:211`, `:214`, `:260`, `:272`, `:278`).
5. **A phase.** PRB-188's repros, the recovery's refusal and its unique
   control, PRB-187's program, and an in-process judge over `erase-fn` with
   two types that order one name differently.

Outside this row and reported: the hand-TAL builders' literal tags are tied to
their declarations by nothing (§2, the last site row).

**Verdict:** a real delta, at four sites in the lowering and one phase.

## 4. The shapes

### Shape A: the type carried to erase, the recovery unique or refused

- **Form:** `tt-case` gains `(dn Str)` last, set from the `tt-data dn` that
  `tail-case` (`lower.chiral:401`) and `build-outline` (`:374`) already match.
  Erase resolves a case's branches inside `find-ddata env dn` and a
  constructor inside its `dn`, and the three name-alone helpers go. `case-sty`
  filters the loaded types to those declaring every arm's `cn` with the arm's
  `nvars` fields and answers only a singleton. The kernel checked every arm
  against the scrutinee's own declaration with its arity
  (`kernel.chiral:1504-1522`), so a singleton is the scrutinee's type.
- **Costs:** one field, about 25 lines changed in erase and lower, and the
  `tt-case` sites of §3 item 4. Per case erase walks the data list once by type
  name, where today each branch walks every declaration's constructors; the
  speed change is unmeasured. A word-typed case whose arm set two loaded types
  declare at the same arities stops lowering with a named reason (w1).
- **Forbids:** a tag, boxedness or field type read from a type other than the
  one the kernel checked. Erase has no function that takes a name without its
  type, and lower has one, which returns only the type the kernel's check
  leaves possible.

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
| 1 | Resolve by type in the lowering, or refuse shared constructor names at load | RESOLVED: by type | Requirement 5 (`docs/arcs/lowering-and-emit-arc.md:214-219`); `LE18`'s call against the load-time refusal (`docs/arcs/parts/lowering-and-emit-LE18.md:414-417`); [[banks/module]] §4, a module's identity in its type (`docs/banks/module.md:363-368`); `MAP.md:54-65`, which keys a module by its path so that *"basename collision is unreachable rather than named"*. Whether the surface keeps shadowing, refuses or qualifies a shared name is the open namespace question at `records/author-calls.md:740` option (c), which PRB-121's owner line also routes there; Shape A needs no answer from it and holds under each |
| 2 | `tt-case`'s field `Str` or `Maybe Str` | RESOLVED: `Str` | Every `tt-case` lower builds holds a `tt-data` at that point: `tail-case` matches `(tt-data dn dargs)` at `lower.chiral:401` and skips otherwise (`:408`), `build-outline` reads `data-dn sty` at `:374` from `expr-case`'s `tt-data` match (`:358`), and an armless case on a word scrutinee is already skipped, `case-sty` answering `sty` for `nil` arms (`:187`) |
| 3 | The recovery's rule | RESOLVED: the singleton of types declaring every arm's constructor at the arm's binder count, else a skip naming the first arm's constructor and the declaring types | The kernel looks each arm up in the scrutinee's declaration and compares the binder count with its fields (`kernel.chiral:1504-1515`, `:1516-1522`), so the scrutinee's type is in that set and a singleton is it. The refusal is requirement 8's (`docs/arcs/lowering-and-emit-arc.md:245`). w0 lowers (one type), PRB-187's word variant lowers (`SpawnRes`'s `sp-ok` has one field against the arm's two), w1 refuses |
| 4 | Which builds first, this row or `E83` | RESOLVED: this row first | It waits on nothing; `E83`'s step 0 waits on eight elements and an author call (`E83` SPEC `:92`). `E83`'s SPEC already provides for this order (`:92`): its step 0 stops on the changed `tt-case` line, and its revisit reads this row's `dn`, drops its `Maybe` and the flag `expr-case` hands through `outline` (`:95`), restates MV17 (`:414`), and decides whether a case at a uniquely recovered type frees. V16 then reads 42 (`:366`). DEFERRED to that revisit of `memory-discipline/M3` (`E83`) |
| 5 | `LE26`'s two name-keyed maps | DEFERRED(`lowering-and-emit/LE26`) | After this row erase looks a constructor up by its type, so `LE26`'s maps become one from a type name to its constructors. `LE26`'s row text at `docs/arcs/lowering-and-emit-arc.md:303` is owed a revisit before its design; built as written it reinstates PRB-188 |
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
  `| E<NN> | erase | design | **A constructor is resolved through its own data type.** tt-case gains (dn Str) set at lower.chiral's tail-case and build-outline; erase-branches and erase-term read inside find-ddata env dn, i-con's arm inside its dn; ctor-tag, dname-of, boxed-of deleted; case-sty's ctor-data answers the singleton of types declaring every arm at its arity or a skip; optimize, tal/check, optimizer-census and tal-check.sh carry the field. Check: a phase, R1 to R3 PRB-188's t1, t2, t3 each exit 42, R4 w1 refused naming sp-err with Sh and SockPairR, C1 w0 exit 42, R5 PRB-187's program and its word-typed variant each exit 42, R6 an in-process judge erasing hand TFns over types A (x y) and B (y x): i-con B x and a B case's x branch each tag 1, a case's branch absent from its dn an xf-err; mutants MT (branch tags by name, R1 R2 R6), MB (boxedness by first arm, R3), MC (i-con tag by name, R6), MR (recovery by first arm, R4 exits 1), MA (arity filter dropped, R5's variant refused); S1 every root's ELF sha256 equal to step 0's; BUILD RULE C1 == C2 | lowering-and-emit/LE40, PRB-188, PRB-187 | SH |`
- **Size:** about 8 files and 90 lines in the tree, and the phase. `ssa.chiral:41`,
  1. `erase.chiral`, about 25 deleted (`:56-67`, `:77-83`) and 15 written at
  `:211-215`, `:259-275`. `lower.chiral`, about 20: the recovery at
  `:177-191` and the two `tt-case` constructions. `optimize.chiral`, 4;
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
| the hand-TAL builders' tags checked against their declarations | 67 `ti-cona` instructions in `sys.chiral` and one in `bytes.chiral` (`E83` SPEC `:89`) write a literal tag, `(sp-ok fd0 fd1)` at tag 0 (`sys.chiral:930`), tied to `SockPairR`'s order by a comment (`sock.port:37`); reordering a port's constructors builds every such record at another constructor's tag, and no gate reads them. `E83`'s `lin-hand-builds` table compares field counts for linear records alone (`:89`) | a roster row in this arc, opened by the orchestrating session |
| the recovery's refusals counted over the corpus | §2's census finds one pair that loads together, and arity separates its `sp-ok`; a word-typed case over `sp-err` alone with a default, in a program loading both, would refuse | the SPEC's step 0: every root compiled under the change, refusals and hashes against base |
| every `i-con`'s `dn` present in erase's data list | today an unknown `dn` erases boxed with the tag found by name (`erase.chiral:213`, `is-enum` false on `none`); after this row it is an `xf-err`. The generated `$clo` declaration joins the data at `closconv-driver.chiral:258` | the SPEC's step 0, on the compiler blob and every root |
| PRB-188's route added to the type-confusion row | `docs/definitions/bug-classes.md:468` lists three routes | the register |
