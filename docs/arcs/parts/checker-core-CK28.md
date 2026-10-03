---
row: checker-core/CK28
arc: checker-core
title: a name installed twice as a global loads, and a declare of one type completed by a def of another crashes the program the checker accepted
kind: law
origin: connect
req: 1, 3, 6
status: draft
updated: 2026-10-03
---

# checker-core/CK28: a name installed twice as a global loads, and the program crashes

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** a top-level name enters the global table once as a signature and
  once as a body. Every other sequence of `declare` and `def` over one name is
  refused at load, with a `Reason` that carries both declarations' types where
  both forms carry one. PRB-107's program is the first case refused.
- **Serves:** requirement 3 of [[arcs/checker-core-arc]], "A rule the tree
  records as refusing refuses every case it claims to refuse"
  (`docs/arcs/checker-core-arc.md:155-159`). The check is the one whose absence
  lets the kernel accept a program that crashes. Requirement 1, every refusal a
  rule can produce read by an assertion (`:142-146`), and requirement 6, a root and
  a phase per rule (`:178-184`), govern the gate.
- **Goal:** [[goals/enforcement]] conditions 1, 2 and 4, through the
  [[bug-classes]] row *the checker accepts a program that crashes*, whose owner
  cell names this row (`docs/definitions/bug-classes.md:441`). The author,
  2026-10-03: *"everything we can enforce pre-crypto is enforced"*.

## 2. What the tree holds

Measured 2026-10-03 against HEAD `af7dea9`.

- **Bank:** none holds this. A grep of `docs/banks/` for `declare`, `redeclar`
  and `forward` turns up the word in other senses only. [[banks/module]] refracts
  the module and its blob, and its scope shard is PRB-112's, a name visible by
  blob order. The concept here is the global table's install discipline, which
  lives in four functions of one file and one renderer of another, all inside the
  compiler's closure. It is a single mechanism with no shards elsewhere, so no
  bank is built for it.

### The probes

Eleven programs over `prelude/prelude` and `ports/ports`, each through
`bin/chirality check` and `bin/chirality run`. A run exit is the program's
result where it ran. "Refused" names the layer that refused.

| # | shape | `check` | `run` | what refuses |
|---|---|---|---|---|
| c0 | `declare f (-> I64 I64)`, `g` calls `(f 7)`, `def f (-> I64 I64)` four-item, equal type | OK | 8 | nothing, and the program is right |
| c1 | PRB-107: as c0 with the def at `(-> Str Str)` | OK | **139** | nothing |
| c5x | two declares of `f`, `I64` then `Str`, a call at `I64` between, a three-item def | OK | **139** | nothing |
| c4x | four-item `def f (-> I64 I64)`, then `declare f (-> Str I64)`, a call `(f "abc")` | OK | **188**, a wrong value | nothing |
| c6 | `declare f`, then two three-item defs, bodies `+ 1` and `+ 2` | OK | 2, the second body | nothing. The first body is silently replaced |
| c5 | two declares of different types, one three-item def, no call between | OK | 0 | nothing |
| c4s | four-item def, then a declare of the same type | OK | 8 | nothing |
| c3b | `declare f` alone, with no def and no caller anywhere in the unit | OK | 0 | nothing |
| c3 | `declare f`, no def, a caller reached from `compile-main` | FAILED | 1 | lowering: `call target not lowered: f` |
| c4 | four-item def, then a declare of another type, a call at the first type | FAILED | 1 | `load: type mismatch`, by accident: the second entry shadows the first |
| c2, c2s, c2x | two four-item defs, of equal or different types, or a three-item def then a four-item one | FAILED | 1 | emit: `duplicate label (an object def collides with the linked runtime): f` |
| c7 | a three-item def with no declare | FAILED | 1 | load: `def body with no prior declare: f` |

**Which load today.** Of the four cases the stage prompt names: a declare then a
four-item def of another type **loads and crashes** (c1). A second def of one name
is refused at emit when either def has four items (c2 family), under a message
about the runtime that names no rule, and **loads silently** when both have three
(c6). A declare with no def **loads** (c3b), and is refused at lowering only when
an entry reaches the name (c3). A def before its declare **loads** when the def
has four items (c4s, and c4x with a wrong value), and is refused when it has
three (c7). Two declares of one name **load** (c5) and crash once a call sits
between them (c5x).

### The code

| what exists | where | rung | reached by |
|---|---|---|---|
| the four-item path: `handle-def4` elaborates the type, adds the name to the `SEnv`, elaborates the body, calls `load-def`. No lookup of the name precedes it | `lib/surface/parse.chiral:568-583` | IMPLEMENTED | `handle-def` at `:548-564`, on a tail of two items |
| `load-def`: infers the type a universe, then `sig-add-global` conses a new entry and checks the body. It reads no existing entry | `lib/module/loader.chiral:389-402` | IMPLEMENTED | `handle-def4` |
| `sig-add-global` conses onto the front of the global list, so a second entry shadows the first for every later lookup | `lib/module/loader.chiral:76-77` | IMPLEMENTED | `load-def`, `load-declare` |
| `load-declare`: installs `name:ty` with the placeholder body `(t-type 0)`. It reads no existing entry | `lib/module/loader.chiral:417-425` | IMPLEMENTED | `handle-declare` at `lib/surface/parse.chiral:606-625` |
| `load-finish`: looks the declared type up and refuses `jg-no-prior-declare` when absent, checks the body, replaces the body in place. It cannot tell a pending declare from a completed one, which is c6 | `lib/module/loader.chiral:432-440`, `sig-set-global-body` at `:90-91` | IMPLEMENTED | `handle-finish` at `lib/surface/parse.chiral:590-598` |
| **the precedent this row copies.** `load-extern` refuses a second extern before it infers anything: `(r-redeclared (subj-extern name) (dc-ty x) (dc-ty (core->term tyc)))`. `load-data` does the same over `dc-data`, and refuses even when the two declarations are equal | `lib/module/loader.chiral:474-475`, `:565-566` | ENFORCED, `tools/test/diag.sh:148-154` | every extern and data install |
| **the arm the refusal needs is built and produced by nothing.** `r-redeclared` carries `incumbent` and `newcomer` as `Decl` values, `dc-ty` among them. `dg-redeclared-msg` renders `(subj-def n)` as `definition redeclared: n`, and no site in `lib/` builds `r-redeclared` over `subj-def` | `lib/typing/diag.chiral:125`, `:120`, `:350`; sites `lib/module/loader.chiral:475`, `:505`, `:566`, `:587` | SEEDED | nothing |
| `dg-doc` renders both declarations of an `r-redeclared` on their own lines, so the value already names both types | `lib/typing/diag.chiral:571-582` | ENFORCED for data, `tools/test/doc.sh:198`, `:230` | the doc fixture |
| the shipping path flattens it: a def or declare refusal becomes `step-err (dg-msg m)`, which renders the name and drops both declarations | `lib/surface/parse.chiral:580`, `:620` | IMPLEMENTED | every def-level refusal. `errors-as-values/EV15` owns the flattening |
| `Judg`'s own rule: a `Judg` arm is for a check "whose only evidence is the form they refused". A refusal with two declarations in hand is an `r-redeclared`, so the type mismatch takes no new `Judg` arm | `lib/typing/diag.chiral:94-98` | ENFORCED by construction | every renderer, which has no `_` arm |
| the unit's end: both load twins close the last extent at EOF, the one point every form of the unit has been seen | `lib/surface/parse.chiral:1464-1466`; `lib/module/load-batch.chiral:78-84` | IMPLEMENTED | `load-source`; `load-source-batched`, which `compile-front` runs |
| `sig-global-ty` reads the type of the first entry by name, which the kernel uses for every `t-global` | `lib/typing/kernel.chiral:381-382`, use at `:851` | IMPLEMENTED | `infer` |
| `Sig` holds nine fields. Its constructor or destructor is written at 34 sites: 16 in `lib/module/loader.chiral`, 10 in `lib/typing/kernel.chiral`, 4 in `lib/lowering/upper/specialize-singleton.chiral`, 3 in `lib/lowering/upper/closconv-driver.chiral`, 1 in `lib/typing/kernel-core.chiral` | `lib/typing/kernel.chiral:228-238` | IMPLEMENTED | every phase |

### Compiler source

The compiler's blob, `chirality_blob_file "lib:prog" prog/compiler.prog`, is
18,091 lines over 61 modules. A form scanner over its top-level `def` and
`declare` forms counts 1,551 names, **833 declares, 833 three-item defs, 718
four-item defs**. Every declare is completed by exactly one three-item def after
it. No name is declared twice, defined twice, declared and never defined,
restated by a four-item def, or defined before its declare. **No compiler source
relies on any case this row refuses.** The scanner reproduces each probe's shape
above, run 2026-10-03.

The same scan over all 198 source roots under `lib/`, `prog/` and `tools/test/`
that carry `(def compile-main`, each through its own blob, finds one hit: `prog/demo/_recurse-ceiling.prog:8-9`,
a declare and a four-item def of `recurse-n` at the same type. The file is in
`KNOWN_FAIL` (`tools/test/run-tests.sh:173`) and refuses today at its `:15` arrow,
the reason `docs/arcs/parts/native-window-W6.md:139` cites.

**Drift from the stage prompt.** Fact 1 holds: c1 checks OK and runs to 139.
Fact 2 holds: `handle-def4` is `lib/surface/parse.chiral:568-583`. The roster
row's citation `docs/definitions/bug-classes.md:438` reads `:441` at HEAD; the
arc's table at `docs/arcs/checker-core-arc.md:549` carries the same stale line.
`lib/typing/diag.chiral:99-113` holds 38 `Judg` constructors, as `CK19` reads.

## 3. The delta

Four facts are missing once §2 is subtracted.

1. **No install reads the table first.** `load-def` and `load-declare` cons a
   second entry over a name already held, where `load-extern` and `load-data`
   refuse. This is c1, c2, c4, c4s, c4x, c5 and c5x.
2. **Nothing records that a declare is pending.** The placeholder body is a
   writable term, so `load-finish` cannot refuse a second completion (c6), and no
   check at the unit's end can find a declare that was never completed (c3b).
3. **The refusal has no producer.** `r-redeclared (subj-def n)` and its message
   exist with no site, and the unit-end refusal of a pending declare has no arm.
   Its only evidence is the name, so by `diag.chiral:94-98` it is a `Judg` arm.
4. **Nothing asserts any of it.** No gate script reads `definition redeclared`.

What this row does not need: a new `Reason` constructor, a new renderer for both
types (`dg-doc` has one), or a type-equality judgment.

**Verdict:** a real delta, five functions in one file, one carrier field, one
`Judg` arm and a gate.

## 4. The shapes

### Shape A: refuse at install, on the extern precedent, with a pending set on `Sig`

- **Form:** `load-def` and `load-declare` look the name up in the globals before
  anything else. A held name refuses
  `(r-redeclared (subj-def n) (dc-ty incumbent) (dc-ty newcomer))`, both types as
  terms, exactly the form at `loader.chiral:475`. `Sig` gains a tenth field,
  `pending (List Str)`: `load-declare` pushes the name, `load-finish` requires it
  there, then removes it after the body checks. A name held but not pending
  refuses `r-redeclared` with the incumbent's type and `dc-none`, since a
  three-item def carries no type of its own; a name held nowhere keeps
  `jg-no-prior-declare`. A new `load-close-unit` refuses a non-empty pending set
  as `(r-judged (subj-def n) (jg-declare-undefined))`, called at both twins' EOF.
  The placeholder entry stays at the declare's position, so the global list every
  valid program produces is unchanged.
- **Costs:** 34 mechanical `Sig` sites over 5 files, about 45 lines of loader
  logic, one `Judg` arm and its two renders, two EOF calls.
- **Forbids:** every second install, including an equal-typed restatement. One
  root in the tree holds one (`_recurse-ceiling.prog:8-9`) and is already
  `KNOWN_FAIL`.

### Shape B: a census of the forms before the linear pass

- **Form:** beside `collect-data` and `collect-porttype`, one walk over the
  unit's top-level forms counts, per name, its declares and its three- and
  four-item defs in order, and admits two sequences only: one four-item def, or
  one declare then one later three-item def.
- **Costs:** one function and a call in each twin, no carrier change.
- **Forbids:** the same set as A. **It holds no types**: it runs before
  elaboration, so its refusal can carry names and forms and cannot carry the two
  types as `Term`s. That fails the obligation's evidence clause and leaves
  `dg-doc`'s built rendering unused. It also restates `handle-def`'s item-count
  dispatch (`parse.chiral:548-564`) in a second place.

### Shape C: A, admitting an equal-typed restatement

- **Form:** as A, except a four-item def over a pending declare is compared with
  `conv` against the declared type and admitted as the completion when equal.
- **Costs:** a `conv` call and a third branch in `load-def`, and two spellings of
  one completion survive.
- **Forbids:** less than A. It departs from the precedent: `load-extern` and
  `load-data` refuse an equal redeclaration, so the def would be the one
  installed kind where restating is allowed.

Carrier alternatives inside A, each weighed: the parser's `SrcSt` (28 sites,
`lib/surface/parse.chiral:447`) puts the pending fact where `load-finish` cannot
read it; an unforgeable placeholder body, such as a `t-prim` whose name no
symbol can spell, encodes a state in a magic term. The field is the structural
form.

## 5. The call

- **Chosen:** Shape A. The loader already answers a second install of an extern
  and of a data type, with both declarations as values and no equality admit
  (`lib/module/loader.chiral:475`, `:566`); this extends the same rule to the one
  installed kind it skipped. It is the only shape whose refusal carries both
  types, and it uses an arm and a renderer that are built.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Is an equal-typed four-item restatement of a declared name admitted? | RESOLVED: refused | the extern and data precedent, `lib/module/loader.chiral:475`, `:566`, both refuse equal redeclarations. `prog/demo/_recurse-ceiling.prog:9` drops its restated type in the same commit, which keeps its `:15` refusal and the citation at `docs/arcs/parts/native-window-W6.md:139` true |
| 2 | Is a declare with no def refused, or kept as a postulate? | RESOLVED: refused at the unit's end | `handle-declare`'s contract is a forward declaration for a later def (`lib/surface/parse.chiral:600-604`), and the tree's postulate form is `extern` (`lib/module/loader.chiral:441-445`). The check is unit-wide, so a declare completed in another module, as `prog/scriba/dispatch.chiral:54` is, still loads |
| 3 | Which arm carries each refusal? | RESOLVED | a held name: `r-redeclared (subj-def n)`, both sides `dc-ty`, or `dc-none` for a three-item newcomer (`lib/typing/diag.chiral:115-120`). A pending declare at EOF: new `jg-declare-undefined`, rendered `declared and never defined: n`, per `:94-98`. `CK19`'s denominator moves 38 to 39; `CK26` owes its mutant, which this gate supplies |
| 4 | Do both sites print? | DEFERRED(`diagnostics/V5`) | the loader holds no position, and V5 owns the place in a def-level refusal. The reader's positions are `checker-core/CK2`'s |
| 5 | Do both types print on the CLI? | DEFERRED(`errors-as-values/EV15`) | the `Reason` carries both and `dg-doc` renders both; the CLI text drops them at `lib/surface/parse.chiral:580`, the flattening EV15 owns. The gate reads both types off `dg-doc` in a fixture |
| 6 | Where does it run? | RESOLVED | in `load-def`, `load-declare` and `load-finish`, inside the compiler's closure, and `load-close-unit` at the two EOF closes. The emit-time `duplicate label` stays as the backstop it is and no longer fires on this class |
| 7 | Does the fix repair compiler source? | RESOLVED: nothing to repair | §2's scan, 833 declares and 833 completions, no other shape |

**The gate.** `tools/test/declare-def.sh`, dispatched as the next free
`run_phase` line, measured as 38 on 2026-10-03.

- **Positive rows.** P1, a declare, a forward caller and a three-item def, runs
  to 8. P2, a four-item def alone. P3, a mutual pair over two declares. P4, a
  declare in one module completed in another, through a two-module blob. The
  compiler's own blob is the largest positive, held by the BUILD RULE's fixpoint.
- **Negative rows, one per case, each asserting the full message.** N1 c1,
  N2 the equal-typed restatement c0, N3 c5x, N4 c4x, N5 c2, N6 c6, all
  `load: definition redeclared: f`. N7 c3b, `load: declared and never defined: f`.
  N8 c7, `def body with no prior declare: f`, the arm `CK23` also counts.
- **The evidence row.** D1, a fixture root on `tools/test/doc.sh`'s `build_raw`
  idiom that loads c1's source through `load-source` and renders the refusal with
  `dg-doc`, asserting both `(-> I64 I64)` and `(-> Str Str)` in the output.
- **Run mutants,** on `tools/test/mutant.sh`'s `mutant_build`, each pinning its
  full red set. M1 drops the guard in `load-def`: N1, N2, N4, N5 and D1 redden,
  and N1's program runs to 139 again. M2 drops the guard in `load-declare`: N3
  and N4 redden. M3 drops the pending test in `load-finish`: N6 reddens. M4 makes
  `load-close-unit` answer ok: N7 reddens.

## 6. The mint packet

- **Elements:** one. The install guard, the pending set and the unit-end check
  constrain each other: the pending set is what makes the second completion and
  the dangling declare decidable, and the guard is what keeps the set honest.
- **Band:** `UNASSIGNED`. The checker-core arc reserves no block
  (`docs/arcs/checker-core-arc.md`, *reserved element block*).
- **Catalog row:**
  `| E<NN> | **A global name installs once: a held name refuses as r-redeclared with both types, a pending declare completes once, and a declare never defined refuses at the unit's end** | law | none | internal | The loader refuses a second extern and a second data type and skipped the def, so a declare of one type completed by a def of another loads and the checked program segfaults (PRB-107). | checker-core |`
- **Ledger row:**
  `| E<NN> | CK | lib/module/loader.chiral | design | checker-core |`
- **Size:** 9 files touched. `lib/module/loader.chiral` about 45 lines of logic
  and 16 site edits; `lib/typing/kernel.chiral` one field, one accessor, 10 site
  edits; `lib/lowering/upper/specialize-singleton.chiral` 4,
  `lib/lowering/upper/closconv-driver.chiral` 3,
  `lib/typing/kernel-core.chiral` 1; `lib/typing/diag.chiral` one arm and two
  render lines; `lib/surface/parse.chiral` and `lib/module/load-batch.chiral`
  one EOF call each; `prog/demo/_recurse-ceiling.prog` one line. New
  `tools/test/declare-def.sh` about 220 lines on `tools/test/extern-honesty.sh`'s
  plan, which is 9 rows and 3 mutants in comparable size; one `run_phase` line.
  Basis: the site counts in §2 and the extern guard's 2 lines at
  `loader.chiral:474-475`. The BUILD RULE is owed: the loader is in the closure.
- **Related:** [[arcs/checker-core-arc]], [[bug-classes]], PRB-107, PRB-104,
  PRB-112, `checker-core/CK19`, `CK23`, `CK26`, `diagnostics/V5`,
  `errors-as-values/EV15`.

## Residue

### Needed and unrostered

| need | evidence | suggested home |
|---|---|---|
| a def whose name an extern, a constructor or a data type already holds. `(def + ...)` loads and hides the prelude extern; `(def true I64 7)` loads and is unreachable, because a constructor resolves before a global | `.planning/FORM-INVENTORY.md` §4 `def`, *Hazard*; `lib/surface/surface.chiral:118-132` | `checker-core`, beside this row: the same install discipline across the four namespaces |
| the emit refusal `duplicate label (an object def collides with the linked runtime)` names the runtime for a collision between two source defs | probes c2, c2s, c2x; `lib/lowering/compile-emit.chiral:362` per the inventory | `lowering-and-emit`, a message row; this row stops the class reaching it from source |
| the roster row and the arc table cite `bug-classes.md:438`, which reads `:441` | `docs/arcs/checker-core-arc.md:223`, `:549` | `doc-audit` on the arc, or `ledger-lint` check repointing |

### NEEDS-AUTHOR

None. Every question in §5 is derived from a settled site or deferred to a
row that exists. One recommendation rides along for the author's attention
without blocking: question 1 refuses an equal-typed restatement on the extern
precedent. If the author prefers the restatement legal, Shape C is the
alternative, at a `conv` call's cost, and the gate's N2 flips to a positive row.
