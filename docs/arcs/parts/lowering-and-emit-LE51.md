---
row: lowering-and-emit/LE51
arc: lowering-and-emit
title: the lower level's definition brought current, as chirality's lowest authored altitude inspired by typed assembly, against the tree as built
kind: law
origin: new
req: 4
status: blocked
needs-author: [the lower level's name, §5 question 1]
updated: 2026-11-18
---

# lowering-and-emit/LE51: the lower level's definition brought current

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** one definition of chirality's lower level that a reader can check
  against the code: what the level is and what it is called, its forms, its
  checker, its evaluator, its executors and which of them ships, what the
  golden reading is or that it is open, and where the two 2026-11-18 rulings
  land in it. Today the level is described by four documents
  (`docs/definitions/tal-spec.md`, `docs/definitions/axis-altitude.md:20-51`,
  `docs/modules/modules-lowering.md:17-52`, `docs/definitions/floor-agreement.md:12-20`),
  and §2 measures each of them wrong somewhere.
- **Serves:** requirement 4 of [[arcs/lowering-and-emit-arc]]
  (`docs/arcs/lowering-and-emit-arc.md:204`), "Every state claim over one of
  this arc's elements names code that says what the claim says."
- **Goal:** [[goals/self-hosting]], through the arc's goal field
  (`docs/arcs/lowering-and-emit-arc.md:10-19`).
- **The author's framing**, `records/author-calls.md:775`, scoped to the lower
  level: *"we dont have tal. What we have is not actual tal. It's chirality
  inspired by tal as chiralities lower level language"*. The same ruling orders
  this row first: "The lower level's definition ... is brought current first,
  naming included".

## 2. What the tree holds

Measured 2026-11-18 at HEAD `d40014f2`. The working copy carries another
session's uncommitted edit to `tools/test/run-tests.sh` that drops Phase 65's
line; every phase cited here is read from HEAD.

- **Banks.** No bank holds the level as its concept. [[banks/erasure]] places
  representation erasure at `lib/lowering/tal/erase.chiral` and refracts the
  three droppings; [[banks/verification]] holds the `Mach` seam and records the
  C legs dropped 2026-09-01 (`docs/banks/verification.md:11-17`), which is why
  the level has one shipping executor. [[banks/module]] §4 holds the flat label
  space that forces the `tck-` prefixes (`lib/lowering/tal/check.chiral:20-35`).
  A definition is the level's home ([[decisions/decision-ai-tier]] puts
  definitions in `docs/definitions/`), so no bank is owed for it.

### The forms

The level has three data forms, joined in one direction by erasure.

| form | where | shape | produced by | consumed by |
|---|---|---|---|---|
| typed SSA | `lib/lowering/tal/ssa.chiral` (54 L) | `TalTy` five constructors (`:22-23`); `Instr` ten forms, each value form carrying its type (`:27-37`); `Block` a run ending in one `TalTerm` (`:40`), `t-ret` or `tt-case` (`:41`); `Branch` (`:42`); `TFn` with params, rets, `nregs` (`:43`); `TalSig`, `DData`, `CEnv` (`:48-54`) | lowering alone: `lib/lowering/upper/lower.chiral`, `eff-lower.chiral`, `optimize.chiral` import it, and no `lib/` file builds a `tfn` by hand | `check.chiral`, `eval.chiral`, `erase.chiral` |
| neutral erased | `lib/typing/erased-nf.chiral` (53 L), `NInstr` `:28`, `NCode` `:45`, `NFn` `:53` | the erased form under names that collide with nothing | `erase-fn` (`lib/lowering/tal/erase.chiral:291`, `:506`), called per function at `lib/lowering/compile-back.chiral:191` | `reify-all` (`lib/lowering/compile-emit.chiral:130-132`) |
| erased executable | `lib/lowering/tal/ir.chiral` (77 L) | `TInstr` fifteen forms (`:21-39`), two of them the sys face `ti-sys` and `ti-bptr` (`:35-39`); `TCode` a chain ending in `ti-ret`, `ti-retn` or `ti-tcase` (`:46-52`); `TIFn` with `nparams`, `nregs` (`:54-55`) | `reify` from `NFn`, and **by hand**: 106 `ti-fn` in `lib/lowering/tal/sys.chiral` (2,942 L, 1,804 `t-seq`), 46 in `bytes.chiral` (1,004 L, 501 `t-seq`), 4 in `sys-linkage.chiral`, counted 2026-11-18 | `lib/lowering/mach/emit-core.chiral`, and the five emit judges below |

The neutral form exists because the typed and erased forms reuse constructor
names and the language has no selective import (`lib/lowering/tal/reify.chiral:5-8`),
the flat namespace `LE18` holds. The erased form is not SSA where it is written
by hand: `emit-core.chiral:73` reads "hand-tal reuses registers; lowered SSA
never does". Both forms are trees: a case branches and no branch rejoins.

No form has a surface syntax. Hand-written lower-level code is chirality source
building `TInstr` values with constructors, and `LE56`
(`docs/arcs/lowering-and-emit-arc.md:697`) is the row that gives the level a
user surface.

### The checks, and what ships

| judge | over | reach | state |
|---|---|---|---|
| `ck-fn`, `ck-prog` (`lib/lowering/tal/check.chiral`, 370 L; `:346`, `:367`) | typed SSA, one forward walk `ck-block` to `ck-term` to `ck-branches` (`:287`, `:308`, `:328`), fail-fast, which FD-14 measured as the shape of a specified judgment | **off the shipping path** by the 2026-09-08 ruling, PRB-70 (`lib/lowering/compile-back.chiral:239-249`, `lib/lowering/upper/optimize.chiral:15-26`). `ck-prog` has zero callers outside its file. `ck-fn` runs in two registered gates over fixture `TFn`s, Phase 61 (`prog/e259-region-buffer.prog:135`) and Phase 65 (`prog/e263-n-ary-return.prog:89`), HEAD `tools/test/run-tests.sh:416-417`, and in `prog/optimizer-census.prog:78` under the unregistered `tools/test/opt-census.sh` | `tools/test/tal-check.sh` run 2026-11-18: **21 ok, 0 FAIL**, 3 s, G18 confirming the checker outside the blob. Unregistered; its header (`:8`) and `run-tests.sh:365-367` still read `20 ok, 1 FAIL`. Registering it is `enforcement/N8`'s |
| `ck-fn` over the compiler's own output | every `TFn` the compiler lowers | `opt-census.sh` run 2026-11-18 | **1,984 TFns, 1,928 accepted, 56 refused, one class.** The gate pins `1549/1518/31` and reads red on R1 to R3 by drift; its owner is enforcement's |
| `pure-lib-offender` (E204) | erased image | `compile-emit.chiral:385`, every compile | structural |
| `ck-tiprog` (E76 chokepoint) | every `ti-sys` in the erased image against the registry (`lib/lowering/tal/sys-check.chiral:1-13`, `:73`) | `compile-emit.chiral:388`, every compile | structural |
| `manifest-offender` (E76 profile) | crossings against the profile's ports | `compile-emit.chiral:391` | structural |
| `first-dup-go` | labels | `compile-emit.chiral:396` | structural |
| `arity-offender` (E263) | result counts, lowered and hand code alike (`lib/lowering/tal/ret-arity.chiral:1-7`) | `compile-emit.chiral:399` | structural |

So five judges run on every compile and all five read the erased image's
structure; none reads a type. The typed judge exists, passes its own gate, and
accepts 97.2% of what the compiler lowers, measured above, from outside the
compile. [[status-ledger]] carries the preserve-check row as built and
unadopted (`docs/definitions/status-ledger.md:253`), and
`docs/definitions/axis-altitude.md:39-46` states the same.

### The evaluator

`lib/lowering/tal/eval.chiral`, 245 L (the arc's G5 row and `E18`'s catalog
cell say 187): big-step over typed SSA, fuel threaded so out-of-fuel is the
value `r-oot` and the function is total (`:6-8`, `:34`). Imported by
`prog/e263-n-ary-return.prog:28` alone, so Phase 65's I1 rows are its one
gated use. Measured by reading:

- `eval-prim2` computes `+ - * / %` and the three seal exits, and every other
  op answers `(v-i64 0)` (`:89-106`). `enforcement/N35` (E218) owns the
  comparisons and the residue.
- At a zero divisor `:104` calls the host's `/`, whose emitted form traps with
  `ud2` (`lib/lowering/x64/mach.chiral:180-190`), so the evaluator dies where
  the spec entry answers `obs-halt` (`lib/lowering/tal/spec.chiral:95-98`).
- Its header says *"tal.py stays the oracle"* (`:8`), about a file cut with the
  Python tree.

### The executors, and the golden reading

| executor | over | reach |
|---|---|---|
| the x86-64 emitter: `emit-core` through the `Mach` seam | erased executable | **ships**: every ELF is its output |
| `eval.chiral` | typed SSA | Phase 65 only |
| the constant folder (`lib/lowering/upper/optimize.chiral:65`) | typed SSA prims | every compile, inside `fold` |
| `lib/lowering/tal/spec.chiral` (126 L), the spec as data, two entries `div` and `byte-zero-read` (`:125-126`) | an `MState` of two integers | **zero importers**. Its `div-sem` computes by the host `/` (`:98`), so the semantic function is the shipping executor's division and the seven vectors (`:102-108`) are the only independent part |
| the Python `TalMachine` that `tal-spec.md:20` names first, and `tests/test_tal_spec.py` that `:75` says verifies the vectors | | **gone**: neither `tests/` nor `scaffold/` exists |

`docs/definitions/tal-spec.md:19` states *"This prose is the trust root"*,
provisionally under `E71` (`:12-17`). `records/author-calls.md:556`, ruled
2026-10-03, reads *"there should never be one source of truth or one axis of
verification"*, and `records/author-calls.md:602`, `unreviewed`, asks which
object is golden, the spec or `eval.chiral`, and recommends both, required to
agree. `chirality-machine/CM1` (`docs/arcs/chirality-machine-arc.md:223`) waits
on that call and `ownership-and-trust/O2` holds the same fork. The golden
reading is open and owned.

### What the four describing documents claim, against the above

| claim | where | measured |
|---|---|---|
| tal is "fully typed, human writable ... The lowest authored level" | `docs/definitions/axis-altitude.md:26-27` | the authored code at this level, 156 functions, is written in the erased form, below the typed check |
| erasure "relocates into one trusted, machine code emission step below tal that the programmer never edits" | `docs/modules/modules-lowering.md:46-52` | erasure runs in the middle of the level (`erase.chiral`), and the hand code sits below it |
| the level has "its own A, B, C" | `axis-altitude.md:26-27`, `modules-lowering.md:19-22` | B is the sys face (`ir.chiral:35-39`, a syscall's referent being foreign code across the ABI by [[axis-typeability]]) and C is `ck-tiprog` over it. The 152 hand functions in `sys.chiral` and `bytes.chiral` that are no crossing are typeable code whose correctness rests on review: none of the three by the test at `docs/definitions/axis-typeability.md:31-37`. `LE41` (E300) and `LE47` (E309) each close one tag class of it |
| the executors are the Python reference, the native backend, the folder and a future chirality executor | `tal-spec.md:19-23` | §2's executor table |
| the preserve-check "(E18 ck-fn, now landed)", differentiated against `lower.py` | `lib/lowering/upper/lower.chiral:9-10`, `:13` | `ck-prog` has no caller and `lower.py` is gone. The same file's `:20` and `:115` say an emitted `TFn` feeds `ck-prog` with no conversion, which holds as a statement about the type |
| headers naming the cut Python files | `ir.chiral:2`, `ssa.chiral:21`, `check.chiral:1-2`, `:9`, `eval.chiral:2`, `:8`, `sys-check.chiral:5` | the files are gone |

### The name

TAL as published is a machine of a heap of labelled tuples and code blocks, a
register file and an instruction sequence, with control transfer only to code
labels (`.planning/sources/TALTOPLAS.txt:155-158`, `:4125-4138`, pinned under
FD-14). The tree's level lacks four of those: code labels as values, the jump,
a register file type, and polymorphism. Its control is a tree of cases and
named calls that return. That is the author's *"not actual tal"*, measured.

The word's footprint, counted 2026-11-18:

| where | files | occurrences |
|---|---|---|
| import lines into `lib/lowering/tal/` | 44 | 62 |
| `Tal*` and `tal-*` identifiers in `lib/` and `prog/` | 53 | 332 |
| defs named for it inside the compiler closure (labels): `ntalty->talty`, `ntalty->talty-list`, `term->ntalty`, `term->ntalty-list`, `term->ntalty-targs` | 2 | 5 |
| `tools/` and `bin/` files naming `lowering/tal` | 29 | |
| `docs/definitions`, `decisions`, `banks`, `modules`, `goals`, `implementation`, `benchmarks` | 80 | 650 |
| `docs/arcs`, `docs/elements` | 290 | 3,495 |
| `records/` | 35 | 878 |
| lines naming `tal-spec` | | 38 |

Collisions a new name would meet: `lower` names the pass file
`lib/lowering/upper/lower.chiral`, and `Low` prefixes three of its types
(`LowBind`, `LowRes`, `LowE`, `:30-131`). `docs/arcs/lowering-and-emit-arc.md`
already says "the lower level" four times.

### Where the rulings land

- **`:775`, checked continuations.** Both forms are trees today
  (`ssa.chiral:40-42`, `ir.chiral:46-52`) and `ck-fn` is one forward walk. The
  ruling keeps both: a continuation binding checked once and called in tail
  position leaves the checked program a tree, and the jump exists only in
  machine code. The forms, the checker rule and the emitter's lowering are
  `LE52`'s (`docs/arcs/lowering-and-emit-arc.md:693`); precedent FD-183.
- **`:769`, placement through the types.** No form names a physical location
  today: registers are numbered virtuals with a count `nregs`, and placement is
  the emitter's alone, every virtual in a stack slot
  (`lib/lowering/x64/mach.chiral:7-9`), with `rd-param`'s residency map the one
  refinement (`emit-core.chiral:66-76`). The ruling's grains map onto the
  forms: a value's requirement onto `TalTy` (`LE55`), a function's convention
  onto `TalSig` (`LE54`), a block naming registers onto a checked block form
  (`LE56`), and the program's onto the profile at the entry. The untrusted
  allocator's certificate and its checker are `emitted-speed/X19`'s (E301),
  which sits between the erased form and the machine; precedent FD-202. So
  under `:769` the trusted drop of `axis-altitude.md:32-35` narrows from
  allocation plus encoding to encoding alone.

### Prior art

CompCert gives each of its intermediate languages its own typing and semantics:
*"all intermediate languages must be given appropriate formal semantics"*
(`.planning/sources/COMPCERTCACM.txt:695-696`, under FD-20), and RTL's typing
is a stated judgment, `wt_function` (COMPCERTRTL:170, FD-14). A level is
defined by its forms, its typing and its meaning together, in one place. TAL
states its static semantics as judgments (TALTOPLAS:4744-4753, FD-14). A search
of `records/findings.md` for how a compiler names a level derived from TAL
found nothing, and the name is the tree's own to choose, so no research is
owed.

## 3. The delta

The parts are built: three forms, a checker that passes its gate and accepts
1,928 of 1,984 compiled functions, an evaluator, five shipping judges, one
shipping executor. What is missing is a definition that says so.

1. **No document states the level as built.** `tal-spec.md` names two executors
   that are gone and a test file that is gone, and claims a single trust root a
   ruling since forbids in general and an open call (`:602`) holds.
2. **No document says the level has two forms and where each is checked.** The
   typed form is checked off the path; the erased form, where all hand code is
   written, is checked structurally on the path. The describing documents say
   the reverse of both.
3. **The hand-written erased code has no category.** 152 functions are
   typeable code checked by review. The definition owes saying so, and the work
   that types them is owed a roster row (§6).
4. **The level has no name of its own**, after a ruling that says the current
   one is wrong.
5. **The rulings have no seat in the definition.** `:775`'s tree law and
   `:769`'s four grains need a place in the level's text that `LE52`, `LE54`,
   `LE55` and `LE56` extend.

Out of this delta, cited only: adopting `ck-prog` (`enforcement/N8`, E18), the
evaluator's coverage (`enforcement/N35`, E218), the T1 pair (`enforcement/N13`),
the census pins (enforcement), the spec's reach (`ownership-and-trust/O12`), the
golden ruling (`chirality-machine/CM1`), the certificate (`emitted-speed/X19`).

**Verdict:** a real delta, documentation over a built level, plus the name.

## 4. The shapes

Two forks: where the definition lives, and how the name lands.

### Where the definition lives

#### Shape A: `tal-spec.md` rewritten as the level's one definition
- **Form:** one document in `docs/definitions/`, under the level's name: what
  the level is and its altitude; the three forms with their files; the tree
  law; the categories A, B, C at this level, the hand code named as unhomed;
  the checker and what it checks; the evaluator; the executors and which ships;
  the observables and the two spec entries as its semantics section; the
  golden reading as open at `:602`; the seats for `:775` and `:769`. The other
  three documents keep one paragraph each and link to it.
- **Costs:** one rewrite of 116 lines into about 220, and three repoints.
- **Forbids:** a second statement of the level's forms anywhere else, which is
  the drift the four documents show today. Wanted.

#### Shape B: a new definition, `tal-spec.md` kept as the spec entries
- **Form:** a new document for the level; `tal-spec.md` narrows to the
  observables and vectors under floor agreement.
- **Costs:** two documents that both describe the semantics; the executors
  appear in both.
- **Forbids:** nothing it should. It keeps the split CompCert's practice argues
  against, a level's forms and its meaning in different places.

#### Shape C: `axis-altitude.md` carries the level
- **Form:** the axis document's tal section grows into the definition and
  `tal-spec.md` is retired.
- **Costs:** an axis document holding one level's forms, executors and rulings,
  where its subject is the span across all three.
- **Forbids:** a level definition that grows with `LE52` to `LE56` without
  growing the axis.

### How the name lands

#### Shape N1: the word kept, defined
- **Form:** the definition says the level is chirality's own, inspired by TAL,
  and lists the differences measured in §2.
- **Costs:** nothing moves.
- **Forbids:** nothing; keeps the reading the author called wrong in every file
  that says tal.

#### Shape N2: one new name, one sweep
- **Form:** the name in the definition, the live documents, the directory
  `lib/lowering/tal/`, its import keys and the identifiers; `records/` and the
  dated cells of arcs and specs stay as written, since they are history cited
  by line.
- **Costs:** §2's footprint: 44 files of imports, 332 identifiers in 53 files,
  29 tool files, about 80 live documents with 650 occurrences, 38 `tal-spec`
  lines. Five closure labels change, so emitted bytes move and the BUILD RULE
  converges at `C2 == C3` (`docs/definitions/working-discipline.md:35-41`).
- **Forbids:** two names for one level.

#### Shape N3: a new name in prose, `tal` kept in code
- **Form:** documents use the new name; identifiers keep `tal` with a note.
- **Costs:** a second name for one thing, read every time code and text meet.
- **Forbids:** nothing; it is the drift the tree's CLAUDE.md names as the
  defect its own emptying closed.

## 5. The call

- **Chosen:** Shape A, because the level is defined by its forms, typing and
  meaning together (COMPCERTCACM:695-696) and four partial statements of it are
  where §2's false claims come from. For the name, **NEEDS-AUTHOR**: N1 or N2,
  and under N2 the name. N3 is excluded because it states one level under two
  names.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | The level's name: keep `tal` defined as chirality's own (N1), or a new name swept through code and live documents (N2), and which name | NEEDS-AUTHOR | `:775` orders the naming and leaves the choice open; a name is the author's. The session recommends N2, prose "the lower level" as `:775` and the arc already say it, with the code spelling the author's choice since `lower` and `Low` are taken by the pass (§2) |
| 2 | Is the lower level one level with two forms, or two levels | RESOLVED: one level, two forms joined by erasure | `axis-altitude.md:20-35` names three levels and one trusted drop; the erased form carries no type yet is no machine code, and the drop to metal is `emit-core` over it. The definition states the erased form inside the level |
| 3 | Which document is golden | DEFERRED(`chirality-machine/CM1`) | `records/author-calls.md:602`, `unreviewed`. The definition states it open, drops `tal-spec.md:19`'s single trust root as a settled claim, and lists the executors as measured |
| 4 | The hand-written erased code's category | RESOLVED for the definition; work owed | Stated as typeable code below the check, by the test at `axis-typeability.md:31-37`. The work that types it is owed a roster row, §6 |
| 5 | Where `:775` lands | RESOLVED: the tree law is the level's, the forms `LE52`'s | `records/author-calls.md:775` |
| 6 | Where `:769` lands | RESOLVED: four grains on `TalTy`, `TalSig`, a block form, the entry profile; the certificate below the level | `records/author-calls.md:769`; rows `LE54`, `LE55`, `LE56`, `emitted-speed/X19` |
| 7 | The stale code headers (`ir.chiral:2`, `ssa.chiral:21`, `check.chiral:1-2`, `:9`, `eval.chiral:2`, `:8`, `sys-check.chiral:5`, `lower.chiral:9-10`, `:13`) | RESOLVED: in this element | Requirement 4. Comments only, so no emitted byte moves; `ir.chiral`, `ssa.chiral`, `sys-check.chiral` and `lower.chiral` sit in the closure, so the BUILD RULE converges at `C1 == C2` |
| 8 | The stale gate texts (`tal-check.sh:8`, `run-tests.sh:365-367`, `opt-census.sh`'s pins) | DEFERRED(`enforcement/N8`) | Those files are the gate owner's |
| 9 | The evaluator's division at zero dying on the host trap | DEFERRED(`enforcement/N35`, E218) | its row holds the evaluator's residue |

**Position sweep.** Not run: this row designs no primitive. The crossings it
describes are E76's and the sweep for them is [[banks/attack-position]]'s.

## 6. The mint packet

- **Elements:** one. The definition, its repoints and the header corrections
  constrain each other, and under N2 the sweep follows the name the definition
  sets, so one element covers all of it. It waits on question 1.
- **Band:** `UNASSIGNED`. The arc holds no reserved block
  (`docs/arcs/lowering-and-emit-arc.md` frontmatter, "reserved element block:
  none").
- **Catalog row:**
  `| E<NN> | **The lower level defined as built**: chirality's lowest authored altitude, inspired by typed assembly and named for itself; one definition holding its three forms (typed SSA, neutral erased, erased executable) and the tree law, its categories with the hand-written erased code named, the checker and the five shipping judges, the evaluator, the executors with the one that ships, the observables and spec entries, the golden reading open at records/author-calls.md:602, and the seats for :775's continuations and :769's placement grains. Replaces docs/definitions/tal-spec.md; axis-altitude, modules-lowering and floor-agreement repoint to it | design; the definition and its repoints | OURS (definition); Morrisett, Walker, Crary and Glew, TOPLAS 1999, as inspiration (PAPER); CompCert's per-language semantics (PAPER) | SH |`
- **Ledger row:**
  `| E<NN> | lower-level | design | The lower level's definition current: one document for its forms, checker, evaluator, executors, name and the :775 and :769 seats; stale headers in ir, ssa, check, eval, sys-check and lower corrected | SH |`
- **Size:** without a rename, nine files and about 330 lines: the definition
  (about 220 lines over 116), `axis-altitude.md:20-51` (about 30),
  `modules-lowering.md:17-26` and `:46-52` (about 20), `floor-agreement.md:12-20`
  (about 10), and comment lines in six `lib/` files (about 20), with one
  `C1 == C2` promotion for the closure files. Under N2, add §2's footprint and a
  promotion converging at `C2 == C3`. The basis is §2's counts.
- **Owed roster row, left for the arc to open:** the hand-written erased code,
  152 functions in `lib/lowering/tal/sys.chiral` and `bytes.chiral`, typed and
  checked, with only the sys face left in B. `LE56` is the nearest row
  ("Today only the compiler writes lower-level code"), so the arc either widens
  it or opens a row beside it.
- **Related:** [[arcs/lowering-and-emit-arc]] `LE52`, `LE54`, `LE55`, `LE56`;
  [[arcs/enforcement-arc]] `N8`, `N13`, `N35`; [[arcs/chirality-machine-arc]]
  `CM1`; [[arcs/emitted-speed-arc]] `X18`, `X19`; `records/findings.md` FD-14,
  FD-20, FD-183, FD-202.
