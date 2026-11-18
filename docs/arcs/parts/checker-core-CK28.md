---
row: checker-core/CK28
arc: checker-core
title: a name installed twice as a global loads, and a declare of one type completed by a def of another crashes the program the checker accepted
kind: law
origin: connect
req: 1, 3, 6
status: audited
updated: 2026-11-18
---

# checker-core/CK28: a name installed twice as a global loads, and the program crashes

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

⚑ *2026-11-18: this design chose Shape A, which refuses a four-item `def` over a
declared name at any type, and gave `Sig` a tenth field `pending`. Measured at
`a7abc7c8` (`checker-core/CK61`'s census and probes, §2a): 27 sources restate
their declare exactly, 25 of them gated roots of Phases 73 and 77, and `E326`
takes the tenth field. The chosen shape is C, `conv` against the pending
declare, refusing 0 sources today; the carrier is §5 question 8.*

## 1. The obligation

- **The row:** a top-level name enters the global table once as a signature and
  once as a body. The body comes from a three-item `def`, or from a four-item
  `def` whose type the kernel's `conv` judges equal to the pending declare's.
  Every other sequence of `declare` and `def` over one name is refused at load,
  with a `Reason` that carries both declarations' types where both forms carry
  one. PRB-107's program is the first case refused, and PRB-218's is the same
  program measured again.
- **Serves:** requirement 3 of [[arcs/checker-core-arc]], "A rule the tree
  records as refusing refuses every case it claims to refuse"
  (`docs/arcs/checker-core-arc.md:155-159`). The check is the one whose absence
  lets the kernel accept a program that crashes. Requirement 1, every refusal a
  rule can produce read by an assertion (`:142-146`), and requirement 6, a root and
  a phase per rule (`:178-184`), govern the gate.
- **Goal:** [[goals/enforcement]] conditions 1, 2 and 4, through the
  [[bug-classes]] row *the checker accepts a program that crashes*, whose owner
  cell names this row (`docs/definitions/bug-classes.md:449`). The author,
  2026-10-03: *"everything we can enforce pre-crypto is enforced"*.

## 2. What the tree holds

Measured 2026-10-03 against HEAD `af7dea9`. Line numbers repointed to `afba58b1`
by the design audit (§7); no claim moved with them.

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
| the four-item path: `handle-def4` elaborates the type, adds the name to the `SEnv`, elaborates the body, calls `load-def`. No lookup of the name precedes it | `lib/surface/parse.chiral:651-669` | IMPLEMENTED | `handle-def` at `:630-645`, on a tail of two items |
| `load-def`: infers the type a universe, then `sig-add-global` conses a new entry and checks the body. It reads no existing entry | `lib/module/loader.chiral:392-405` | IMPLEMENTED | `handle-def4` |
| `sig-add-global` conses onto the front of the global list, so a second entry shadows the first for every later lookup | `lib/module/loader.chiral:79-80` | IMPLEMENTED | `load-def`, `load-declare` |
| `load-declare`: installs `name:ty` with the placeholder body `(t-type 0)`. It reads no existing entry | `lib/module/loader.chiral:420-428` | IMPLEMENTED | `handle-declare` at `lib/surface/parse.chiral:693-712` |
| `load-finish`: looks the declared type up and refuses `jg-no-prior-declare` when absent, checks the body, replaces the body in place. It cannot tell a pending declare from a completed one, which is c6 | `lib/module/loader.chiral:435-443`, `sig-set-global-body` at `:93-94` | IMPLEMENTED | `handle-finish` at `lib/surface/parse.chiral:676-685` |
| **the precedent this row copies.** `load-extern` refuses a second extern before it infers anything: `(r-redeclared (subj-extern name) (dc-ty x) (dc-ty (core->term tyc)))`. `load-data` does the same over `dc-data`, and refuses even when the two declarations are equal | `lib/module/loader.chiral:638-639`, `:745-746` | ENFORCED, `tools/test/diag.sh:148-157` | every extern and data install |
| **the arm the refusal needs is built and produced by nothing.** `r-redeclared` carries `incumbent` and `newcomer` as `Decl` values, `dc-ty` among them. `dg-redeclared-msg` renders `(subj-def n)` as `definition redeclared: n`, and no site in `lib/` builds `r-redeclared` over `subj-def` | `lib/typing/diag.chiral:131`, `:126`, `:356`; sites `lib/module/loader.chiral:639`, `:669`, `:746`, `:768` | SEEDED | nothing |
| `dg-doc` renders both declarations of an `r-redeclared` on their own lines, so the value already names both types | `lib/typing/diag.chiral:589-601` | ENFORCED for data, `tools/test/doc.sh:198`, `:230` | the doc fixture |
| the shipping path flattens it: a def or declare refusal becomes `step-err (dg-msg m)`, which renders the name and drops both declarations | `lib/surface/parse.chiral:664`, `:707` | IMPLEMENTED | every def-level refusal. `errors-as-values/EV15` owns the flattening |
| `Judg`'s own rule: a `Judg` arm is for a check "whose only evidence is the form they refused". A refusal with two declarations in hand is an `r-redeclared`, so the type mismatch takes no new `Judg` arm | `lib/typing/diag.chiral:94-98` | ENFORCED by construction | every renderer, which has no `_` arm |
| the unit's end: both load twins close the last extent at EOF, the one point every form of the unit has been seen | `lib/surface/parse.chiral:1549-1553`; `lib/module/load-batch.chiral:78-86` | IMPLEMENTED | `load-source`; `load-source-batched`, which `compile-front` runs |
| `sig-global-ty` reads the type of the first entry by name, which the kernel uses for every `t-global` | `lib/typing/kernel.chiral:402-403`, use at `:1103` | IMPLEMENTED | `infer` |
| `Sig` holds nine fields. At `af7dea9` its constructor or destructor was written at 34 sites; at `afba58b1` `E326`'s SPEC counts 42 patterns and constructions (`docs/elements/specs/E326-global-carries-usage-grade-kernel-SPEC.md:48`) | `lib/typing/kernel.chiral:237-247` | IMPLEMENTED | every phase |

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
`KNOWN_FAIL` (`tools/test/run-tests.sh:168`, `:182`) and refuses today at its `:15` arrow,
the reason `docs/arcs/parts/native-window-W6.md:139` cites.
⚑ *2026-11-18: the scan found one restatement. At `a7abc7c8` there are 27, all
at token-identical types (§2a).*

**Drift from the stage prompt.** Fact 1 holds: c1 checks OK and runs to 139.
Fact 2 holds: `handle-def4` is `lib/surface/parse.chiral:568-583`. The roster
row's citation `docs/definitions/bug-classes.md:438` reads `:449` at `afba58b1`; the
arc's table at `docs/arcs/checker-core-arc.md:598` carries the same stale line.
`lib/typing/diag.chiral:99-113` held 38 `Judg` constructors, as `CK19` read; at
`afba58b1` `:99-117` holds 44.

### 2a. The tree at `a7abc7c8`

`checker-core/CK61`'s design (`docs/arcs/parts/checker-core-CK61.md` §2) measured
the same defect from PRB-218 on 2026-11-18, with sixteen probes run through
`tools/contain/contain.sh -m 1024` and a form census over 901 tracked sources and
900 resolved blobs. Its probes and census output stand in session scratch
(`ck61/p/`, `ck61/blob.tsv`, `ck61/blob2.tsv`); the census was not re-run here,
and its 27 `EQ` rows were read back from those files.

| fact | measured | where |
|---|---|---|
| the install functions | `load-def`, `load-declare`, `load-finish` read no existing entry; `sig-add-global` conses; `sig-set-global-body` replaces in place | `lib/module/loader.chiral:392-405`, `:420-428`, `:435-443`, `:79-80`, `:93-94` |
| the four-item path | `handle-def4` calls `load-def` with the type it elaborated and reads no entry | `lib/surface/parse.chiral:651-669` |
| the kernel's type equality | `conv` compares quantities (`qeq`), seat rows (`row-veq`), domains and codomains, and a refinement by `c-eq` | `lib/typing/kernel.chiral:801-837` |
| the loader already calls it at load | `(conv 0 (eval-term nil tyt) (eval-term nil seal-fixed-ty))` | `lib/module/loader.chiral:619`, `:631` |
| the extern precedent | any second extern refuses as `r-redeclared`, equal or not | `lib/module/loader.chiral:639` |
| restatements | **27** declare and four-item def pairs, every one at a token-identical type: 20 in `tools/test/samples/e276/` (Phase 73, `lt-of`), 5 in `tools/test/samples/e279/` (Phase 77, `ltof`), `prog/demo/_recurse-ceiling.prog`, and `who-of` across `tools/test/samples/e219/crypto/e219-decl.chiral:5` and `e219fx/who.chiral:8` (Phase 44, row G6) | CK61 §2 *The census* |
| contradictions | 0 pairs at differing types in any blob | the same |
| two four-item defs of one name | 1: `str-join` in `prog/scriba/render-str.chiral:22` beside `lib/prelude/string.chiral:215`, equal types, in that file's own blob. No source imports it and no gate names it; this row refuses it at load, where emit's `duplicate label` refuses it today (CK61's q09 shape) | CK61 §2 *The census*; `grep` of `lib/`, `prog/`, `tools/test/` |
| the compiler | 1030 declares, 1030 three-item defs, 921 four-item defs, 0 restatements | the same |
| declares never defined | 14 names over 5 resolutions. One is a root a gate builds: `pr-recs-go` at `tools/test/samples/e248_text_probe.chiral:110`, declared, never called, built by Phase 50's `tools/test/pin.sh:42`. `lib/typing/reflect-floor.chiral:21-23`, `:50-54` declares opaque types and functions as postulates (`(declare Former (type 0))`), a seed of `E45` no source imports; `prog/scriba/flook.chiral:42-44` is imported by no root; `prog/scriba/dispatch.chiral:55` completes in the scriba blob, as question 2 expected | the same; `grep` of `lib/`, `prog/`, `tools/test/` |
| what a run shows | q03, a `->` declare completed by a `=>` def, runs a crossing from a pure caller; q04, a declared-erased binder read at run time; q06, a refinement's fact false at run time. Each checks today | CK61 §2 *The probes* |
| planned assertions on the pattern | `baseline-alignment/AL12`, minted `E315`, rows R10 and R15 assert `check` OK on a declare and a def that repeats its signature. Its mutant M10 restores the pre-step-b `peel-globals` and pins R15 red by the record the shadowed placeholder writes (PRB-217) | `docs/arcs/parts/baseline-alignment-AL12.md:603-604`, `:615-616`; `docs/elements/specs/E315-def-refused-unlowerable-SPEC.md:341`, `:346`, `:359` |
| the `Sig` carrier | `E326`'s SPEC adds the tenth field (`gmaps`) and counts 42 `mk-sig` patterns and constructions | `docs/elements/specs/E326-global-carries-usage-grade-kernel-SPEC.md:48` |
| the globals entry | `(Pair Str (Pair Term Term))` is written on 28 lines over 7 files, 39 spellings: `kernel` 3 lines, `loader` 1, `compile-front` 3, `closconv-driver` 7, `specialize-singleton` 12, `seal-erase` 1, `totality-check` 1. `sig-globals` is called 11 times over 5 files (`kernel` 2, `compile-front` 3, `closconv-driver` 2, `specialize-singleton` 3, `totality-check` 1); `sig-global-body` has no caller. Beyond the spellings, 14 sites read an entry's body as a `Term` or build an entry from one: `kernel.chiral:405`; `loader.chiral:80`, `:91`; `compile-front.chiral:364-368`; `closconv-driver.chiral:74`, `:287-296`; `specialize-singleton.chiral:46`, `:68-69`, `:195`, `:197`, `:206`, `:226`; `seal-erase.chiral:172-173`; `totality-check.chiral:147-148` | `grep` at `afba58b1` |
| the entry on the planned base | `E316` (SPEC audited) writes the entry type on 24 lines of its new `specialize-singleton` code, `sp-body-of` among them; `E323` (SPEC audited) adds `lowering/upper/eta-def.chiral` with 3 entry lines and 4 body sites in its prototype. `E326` orders both before itself | `docs/elements/specs/E316-singleton-pass-retypes-only-dict-SPEC.md:375-570`; `records/probes/session-5ac3cc62-le57.tar.xz` `le57a/libPW/lowering/upper/eta-def.chiral:155-206`; `docs/elements/specs/E326-global-carries-usage-grade-kernel-SPEC.md:50-51` |
| `E326`'s edits inside this row's functions | step 1 stores the usage map in `load-def` and `load-finish`; step 2 writes maps in `closconv-sig-x` over `rewrite-defs`; step 3 has `peel-globals` read `sig-gmaps` | `docs/elements/specs/E326-global-carries-usage-grade-kernel-SPEC.md:108-148` |

## 3. The delta

Four facts are missing once §2 is subtracted.

1. **No install reads the table first.** `load-def` and `load-declare` cons a
   second entry over a name already held, where `load-extern` and `load-data`
   refuse. This is c1, c2, c4, c4s, c4x, c5 and c5x, and CK61's q01 to q04,
   q06, q08 and q12.
2. **Nothing records that a declare is pending.** The placeholder body is a
   writable term, so `load-finish` cannot refuse a second completion (c6), and no
   check at the unit's end can find a declare that was never completed (c3b).
3. **The refusal has no producer.** `r-redeclared (subj-def n)` and its message
   exist with no site, and the unit-end refusal of a pending declare has no arm.
   Its only evidence is the name, so by `diag.chiral:94-98` it is a `Judg` arm.
4. **Nothing asserts any of it.** No gate script reads `definition redeclared`.

What this row does not need: a new `Reason` constructor, a new renderer for both
types (`dg-doc` has one), or a type-equality judgment: the completion's
comparison is `conv`, called as `loader.chiral:631` calls it.

**Verdict:** a real delta, five functions in one file, one carrier for the
pending state, one `Judg` arm and a gate.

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
  `KNOWN_FAIL`. ⚑ *2026-11-18: 27 sources hold one (§2a). Under A, 25 gated
  roots of Phases 73 and 77 refuse at load, Phase 44's G6 changes its refusal
  text, and `baseline-alignment/AL12`'s planned R10 and R15 cannot read OK.*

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
  dispatch (`parse.chiral:630-645`) in a second place.

### Shape C: A, admitting an equal-typed restatement

- **Form:** as A, except a four-item def over a pending declare is compared with
  `conv 0 (eval-term nil declared) (eval-term nil stated)`, the call
  `loader.chiral:631` makes, and when equal is admitted as the completion: the
  body checks against the declared type, replaces the placeholder in place as
  `load-finish` does, and the name leaves the pending state. The global list
  holds one entry per name, so no shadowed placeholder is left for
  `peel-globals` to read (PRB-217's mechanism). Unequal, it refuses
  `r-redeclared (subj-def n)` with both types, A's refusal.
- **Costs:** a `conv` call and a third branch in `load-def`, and two spellings of
  one completion survive, checked equal on every load.
- **Forbids:** less than A by exactly the equal restatement. `conv` sees a seat
  row, a binder's quantity and a refinement's constraint, so CK61's q03, q04 and
  q06 refuse, as do q01, q02, q08 and q12; an alpha-variant (q07) is admitted.
  `c-eq` compares a constraint as written, so `(>= 0)` against `(> -1)` refuses,
  and so does a def narrower than its declare (q05); the tree holds neither. The
  extern and data precedents refuse an equal second install, and they stand: an
  extern or a data type is installed whole by one form, so a second is a
  redeclaration only, where a declare and a four-item def are a signature and
  its completion.

Carrier alternatives inside A, each weighed: the parser's `SrcSt` (19 `sst` constructions,
`lib/surface/parse.chiral:499`) puts the pending fact where `load-finish` cannot
read it; an unforgeable placeholder body, such as a `t-prim` whose name no
symbol can spell, encodes a state in a magic term. The field is the structural
form. ⚑ *2026-11-18: `E326` takes the tenth field, so the field is an eleventh,
and a fourth carrier is weighed: a two-arm body on the globals entry, declared
or defined. §5 question 8 chooses.*

## 5. The call

- **Chosen:** Shape C. ⚑ *2026-11-18: this read "Shape A", on the extern and
  data precedent; 27 sources restate their declare exactly (§2a) and question 1
  is now open.* The loader already answers a second install of an extern and of
  a data type with both declarations as values (`lib/module/loader.chiral:639`,
  `:746`, `:768`); C extends that refusal to every second install of a def, and
  admits the one sequence that is a completion: a four-item def whose type is
  the pending declare's under the kernel's own equality. Its type comparison
  refuses 0 sources today; the rule as a whole moves one gated root, Phase 50's
  `e248_text_probe.chiral`, whose dangling declare §6 drops, and refuses at load
  five sources no gate builds (§2a: `render-str.chiral`'s second `str-join`, and
  the dangling declares of `reflect-floor.chiral`, `flook.chiral`, and
  `dispatch.chiral` and `e219-decl.chiral` each as its own root). Its refusal
  carries both types, and it uses an arm and a renderer that are built.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Is an equal-typed four-item restatement of a declared name admitted? | ⚑ OPEN, recommended default: **admitted** when `conv 0` judges the two evaluated types equal (Shape C) | ⚑ *2026-11-18: this read "RESOLVED: refused" on the extern and data precedent, with one site to repair.* 27 sources restate (§2a): under refused, 25 gated roots of Phases 73 and 77 and `_recurse-ceiling.prog` are repaired first, Phase 44's G6 is re-pinned, and `baseline-alignment/AL12`'s R10 and R15 flip from OK to refused. Under admitted, the comparison refuses 0 sources and the rule builds as a pure refusal, moving no gated root but e248's (§6), and `_recurse-ceiling.prog` keeps its `:15` refusal unedited. `conv` is the kernel's one judgment of the same type, so the Sig keeps one type per name and the two spellings are checked equal on every load. Token identity (Ada's full conformance) would add a second equality for binder names that de Bruijn terms do not carry; `subtype` with the declare as the bound would let a name's type depend on which form installed it. Prior art, pinned in FD-205: C99 and C11 6.7p4 check every restated declaration for compatibility and admit any number of them, Ada RM 6.3(4) requires a completing body to conform fully (RM 6.3.1) and RM 8.3(26) refuses a second specification, and Lean's kernel checks a definition against its declared type by definitional equality |
| 2 | Is a declare with no def refused, or kept as a postulate? | RESOLVED: refused at the unit's end | `handle-declare`'s contract is a forward declaration for a later def (`lib/surface/parse.chiral:687-691`), and the tree's postulate form is `extern` (`lib/module/loader.chiral:445-449`). The check is unit-wide, so a declare completed in another module, as `prog/scriba/dispatch.chiral:55` is, still loads. ⚑ *2026-11-18: one gated root holds a declare never defined, `tools/test/samples/e248_text_probe.chiral:110` (Phase 50), whose line is dropped in the build; `lib/typing/reflect-floor.chiral` uses `declare` as a type postulate in an unimported seed of `E45` (§2a, Residue)* |
| 3 | Which arm carries each refusal? | RESOLVED | a held name: `r-redeclared (subj-def n)`, both sides `dc-ty`, or `dc-none` for a three-item newcomer (`lib/typing/diag.chiral:126-131`). A pending declare at EOF: new `jg-declare-undefined`, rendered `declared and never defined: n`, per `:94-98`. `CK19`'s denominator moves 44 to 45 (`lib/typing/diag.chiral:99-117` at `afba58b1`); `CK26` owes its mutant, which this gate supplies |
| 4 | Do both sites print? | DEFERRED(`diagnostics/V5`) | the loader holds no position, and V5 owns the place in a def-level refusal. The reader's positions are `checker-core/CK2`'s |
| 5 | Do both types print on the CLI? | DEFERRED(`errors-as-values/EV15`) | the `Reason` carries both and `dg-doc` renders both; the CLI text drops them at `lib/surface/parse.chiral:664`, the flattening EV15 owns. The gate reads both types off `dg-doc` in a fixture |
| 6 | Where does it run? | RESOLVED | in `load-def`, `load-declare` and `load-finish`, inside the compiler's closure, and `load-close-unit` at the two EOF closes. The emit-time `duplicate label` stays as the backstop it is and no longer fires on this class |
| 7 | Does the fix repair compiler source? | RESOLVED: nothing to repair | §2's scan, 833 declares and 833 completions, no other shape. ⚑ *2026-11-18: 1030 and 1030 at `a7abc7c8`, with 921 four-item defs and 0 restatements (§2a)* |
| 8 | What carries the pending state? | ⚑ OPEN, recommended default: **a two-arm body on the globals entry**, declared or defined | ⚑ *2026-11-18: this read a tenth `Sig` field `pending (List Str)`; `E326` takes the tenth field (§2a).* An eleventh field touches every `mk-sig` pattern again, the 42 sites `E326` already rewrites, and leaves the placeholder `(t-type 0)` in the body slot, so a pending name is stated twice, by the list and by the placeholder. The entry sum, `(data GBody () (gb-declared) (gb-defined (body Term)))` in `(Pair Str (Pair Term GBody))`, states it once where the body would sit: `load-declare` installs `gb-declared`, `load-finish` and C's completion require it and write `gb-defined`, `load-close-unit` walks the globals for it, and `sig-global-body`, which nothing calls today, answers `none` for it, so no reader can take a placeholder for a body. Its sites at `afba58b1` are the entry's 28 lines over 7 files and the 14 sites that read or build an entry's body (§2a); the 11 `sig-globals` calls return the list and need no edit. `E326`'s SPEC leaves the entry lines alone, so neither element rewrites a pattern the other wrote; both edit `load-def`, `load-finish`, `peel-globals` and closure conversion's rewrite path (§2a), so whichever lands second rebases those four. On the base `E326` plans, after `E316` and `E323`, the entry sum also takes `E316`'s 24 new entry lines and `eta-def`'s 3 lines and 4 body sites, where the field alternative takes `eta-def`'s 2 `mk-sig` sites. The cost the field avoids: each body reader past the loader (`compile-front`, `closconv-driver`, `specialize-singleton`, `seal-erase`, `totality-check`, and `eta-def` once built) cases the `gb-declared` arm, which a loaded unit no longer holds. This is the structural form the carrier paragraph of §4 asked for, at the entry |

**The gate.** `tools/test/declare-def.sh`, dispatched as the next free
`run_phase` line, measured as 38 on 2026-10-03.

- **Positive rows.** P1, a declare, a forward caller and a three-item def, runs
  to 8. P2, a four-item def alone. P3, a mutual pair over two declares. P4, a
  declare in one module completed in another, through a two-module blob. The
  compiler's own blob is the largest positive, held by the BUILD RULE's fixpoint.
  P5, the equal-typed restatement c0 (CK61's q14), runs to its value. P6, an
  alpha-variant restatement (q07). Phases 73, 77 and 44 hold 27 more on their
  own roots, unchanged.
- **Negative rows, one per case, each asserting the full message.** N1 c1,
  N3 c5x, N4 c4x, N5 c2, N6 c6, all `load: definition redeclared: f`. N7 c3b,
  `load: declared and never defined: f`. N8 c7, `def body with no prior
  declare: f`, the arm `CK23` also counts. What `conv` must see, each
  `definition redeclared: f`: N9 a seat row (q03, a `->` declare completed at
  `=>`), N10 a binder's quantity (q04, `0` declared, `w` stated), N11 a
  refinement dropped (q06), N12 a refinement narrowed (q05). ⚑ *2026-11-18: N2,
  the equal-typed restatement refused, is P5 under Shape C.*
- **The evidence row.** D1, a fixture root on `tools/test/doc.sh`'s `build_raw`
  idiom that loads c1's source through `load-source` and renders the refusal with
  `dg-doc`, asserting both `(-> I64 I64)` and `(-> Str Str)` in the output.
- **Run mutants,** on `tools/test/mutant.sh`'s `mutant_build`, each pinning its
  full red set. M1 makes `load-def`'s lookup answer *not held*, so it installs
  as today: the declare's `gb-declared` entry is shadowed and `load-close-unit`
  refuses it, so N1 and N9 to N12 redden as `declared and never defined: f`, N5
  as emit's `duplicate label`, D1 with no types to render, and P5 and P6 refuse;
  N4 holds, refused by `load-declare`'s guard. N1's program runs to 139 again
  only under M1 and M4 together. M5 makes the completion's `conv` answer true:
  N1, N9 to N12 and D1 redden, each body checked against the declared type, and
  P5 and P6 hold. M2 drops the guard in `load-declare`: N3 and N4 redden, the
  shadowed entry refused at the unit's end. M3 drops the pending test in
  `load-finish`: N6 reddens. M4 makes `load-close-unit` answer ok: N7 reddens.

## 6. The mint packet

- **Elements:** one. The install guard, the pending state and the unit-end check
  constrain each other: the pending state is what makes the second completion and
  the dangling declare decidable, and the guard is what keeps the state honest.
- **Band:** `UNASSIGNED`. The checker-core arc reserves no block
  (`docs/arcs/checker-core-arc.md`, *reserved element block*).
- **Catalog row:**
  `| E<NN> | **A global name installs once: a held name refuses as r-redeclared with both types, a pending declare completes once, by a body or by a def whose type conv judges equal to it, and a declare never defined refuses at the unit's end** | law | a completion judged against its declaration: C11 6.7p4 compatible types across restated declarations, Ada RM 6.3(4) a completing body conforms fully and 8.3(26) refuses a second specification, Lean's kernel by definitional equality (FD-205) | internal | The loader refuses a second extern and a second data type and skipped the def, so a declare of one type completed by a def of another loads and the checked program segfaults (PRB-107, PRB-218). | SH |`
- **Ledger row:**
  `| E<NN> | kernel | design | A global name installs once (lib/module/loader.chiral): load-def and load-declare refuse a held name as r-redeclared (subj-def) with both types, a four-item def conv-equal to its pending declare completes it in place, load-finish completes a pending declare once, and load-close-unit refuses a declare never defined as jg-declare-undefined | checker-core/CK28 | SH |`
- **Size:** ⚑ *2026-11-18: this read 9 files, a tenth `Sig` field at 34 sites,
  and a `_recurse-ceiling.prog` edit; re-sized for Shape C and question 8's
  default at `a7abc7c8`.* 11 files touched. `lib/module/loader.chiral` about 50
  lines of logic (the guard in `load-def` and `load-declare`, C's `conv`
  branch, the pending test in `load-finish`, `load-close-unit`) and its entry
  sites (1 entry line, 2 body sites); `lib/typing/kernel.chiral` the `GBody`
  data, 3 entry lines and `sig-global-body`; then entry lines and body sites,
  `lib/lowering/upper/specialize-singleton.chiral` 12 and 6,
  `lib/lowering/upper/closconv-driver.chiral` 7 and 2,
  `lib/lowering/compile-front.chiral` 3 and 1, `lib/typing/totality-check.chiral`
  1 and 1, `lib/lowering/upper/seal-erase.chiral` 1 and 1 (§2a; the 11
  `sig-globals` calls need no edit); `lib/typing/diag.chiral`
  one arm and two render lines; `lib/surface/parse.chiral` and
  `lib/module/load-batch.chiral` one EOF call each;
  `tools/test/samples/e248_text_probe.chiral:110` dropped. Under question 8's
  alternative the entry sites give way to the 42 `mk-sig` sites `E326`'s SPEC
  counts, rewritten after `E326`'s. On the base `E326` plans, after `E316` and
  `E323`, add `E316`'s 24 entry lines and `eta-def`'s 3 lines and 4 body sites
  (§2a). New
  `tools/test/declare-def.sh` about 220 lines on `tools/test/extern-honesty.sh`'s
  plan, which is 9 rows and 3 mutants in comparable size; one `run_phase` line.
  Basis: the site counts in §2a and the extern guard at `loader.chiral:639`.
  The BUILD RULE is owed: the loader is in the closure. One loader-touching
  build is in flight at a time, so this builds before or after `E326` on HEAD;
  whichever lands second rebases `load-def`, `load-finish`, `peel-globals` and
  closure conversion's rewrite path, and the completion branch stores `E326`'s
  map as `load-finish` does. `E315`'s M10 (`docs/elements/specs/E315-def-refused-unlowerable-SPEC.md:359`)
  reddens R15 through the shadowed placeholder's record, and under Shape C no
  placeholder is shadowed, so whichever of the two lands second re-aims M10 in
  `E315`'s gate in the same commit; R10 and R15 read OK under Shape C.
- **Related:** [[arcs/checker-core-arc]], [[bug-classes]], PRB-107, PRB-104,
  PRB-112, PRB-217, PRB-218, `checker-core/CK19`, `CK23`, `CK26`, `CK61` (closed
  into this row), `CK62` (a second global of one name minted by a pass; at the
  loader, this row's N5), `baseline-alignment/AL12` minted `E315` (R10, R15,
  M10), `E316`, `E323`, `E326`,
  `diagnostics/V5`, `errors-as-values/EV15`.

## Residue

### Needed and unrostered

| need | evidence | suggested home |
|---|---|---|
| a def whose name an extern, a constructor or a data type already holds. `(def + ...)` loads and hides the prelude extern; `(def true I64 7)` loads and is unreachable, because a constructor resolves before a global | `resolve` takes a constructor, then a data type, then a global, then an extern (`lib/surface/surface.chiral:181-195`) | `checker-core`, beside this row: the same install discipline across the four namespaces |
| the emit refusal `duplicate label (an object def collides with the linked runtime)` names the runtime for a collision between two source defs | probes c2, c2s, c2x; `lib/lowering/compile-emit.chiral:397` | `lowering-and-emit`, a message row; this row stops the class reaching it from source |
| the roster row and the arc table cite `bug-classes.md:438`, which reads `:449` | `docs/arcs/checker-core-arc.md:228`, `:598` | `doc-audit` on the arc, or `ledger-lint` check repointing |
| a postulate form for a type or a function with no body: `lib/typing/reflect-floor.chiral` declares `Former`, `Rules`, `VHook`, `Cert`, `Verdict`, `StageR` at `(type 0)` and two functions with no def, which question 2 refuses once the file is a unit's root | `lib/typing/reflect-floor.chiral:21-23`, `:50-54`; ledger `E45` (`SEEDED`, `design`) | `E45`'s design, when it builds: `extern` or a `data` with no constructor |
| `prog/scriba/flook.chiral` declares three operations no source defines and no root imports | `prog/scriba/flook.chiral:42-44` | the scriba owner; question 2 refuses it only as a root |

### NEEDS-AUTHOR

Two questions, each with a recommended default the design is written to:

- ⚑ §5 question 1: is a four-item `def` that restates its declare's type
  exactly, equal under `conv`, admitted as the completion? **Recommended
  default: yes (Shape C).** Under yes the type comparison refuses 0 sources
  today. Under
  no, 27 sources are repaired first, `baseline-alignment/AL12`'s R10 and R15
  flip from OK to refused, Phase 44's G6 is re-pinned, and P5 and P6 become
  negative rows.
- ⚑ §5 question 8: what carries the pending state? **Recommended default: the
  two-arm body on the globals entry.** It touches the entry's 28 lines and 14
  body sites at `afba58b1`, more on the base after `E316` and `E323` (§2a). The
  alternative is an eleventh `Sig` field over the 42 `mk-sig` sites `E326`
  rewrites.

## 7. Design audit, 2026-11-18

`pipeline-audit` at DESIGN level, at `afba58b1`. **Verdict: PASS, minted `E328`.** No blocking
FLAG. Questions 1 and 8 stay ⚑ with their defaults, and the design is written to
both; neither changes the catalog or ledger row. `git log a7abc7c8..HEAD -- lib
bin prog/compiler.prog` is empty and `lib/` carries no working-tree edit, so
CK61's probes and census stand on the binary this row would change. The arc
holds no band.

**What holds.** Requirements 1, 3 and 6 at `checker-core-arc.md:142-146`,
`:155-159`, `:178-184`. The install functions, `handle-def4`, `conv` and its
`qeq`, `row-veq` and `c-eq` legs, the loader's two `conv 0` calls, the extern and
data precedents and `diag.sh`'s goldens, `r-redeclared`, `Decl` and `dg-doc`'s
two-sided arm, the `Judg` rule at `diag.chiral:94-98`, both EOF closes, and
`E326`'s count of 42 `mk-sig` sites. The census reads back: 26 `EQ` rows in
`ck61/blob.tsv` and 1 in `blob2.tsv`, 27. The entry's 28 lines over 7 files and
11 `sig-globals` calls over 5 are real. AL12's R10 and R15 at
`baseline-alignment-AL12.md:603-604`, `:615-616` and `E315`'s SPEC at `:341`,
`:346` read `check` OK on an equal restatement, which Shape C keeps. FD-205
carries the prior art; Ada RM 6.3(4) and 8.3(26) were read in their pins.
Check 2: no install in `lib/module/loader.chiral` reads the globals before
installing, no site builds `r-redeclared` over `subj-def`, and no `Judg` arm
refuses a dangling declare; no bank holds the concept. Check 3: A, B and C
forbid different sets (C admits the equal restatement, B holds no types).
Check 4: the two DEFERRED rows name rostered rows, `diagnostics/V5` and
`errors-as-values/EV15`, both `open`. Check 6 does not apply: the row is an
install law and designs no primitive in a position [[banks/attack-position]]
lists.

**FIXes, in place.** (1) §1's bug-classes row is `:449`. (2) §2's code table,
its drift note and `KNOWN_FAIL` repointed to `afba58b1`; `Sig`'s site count
taken from `E326`'s SPEC. (3) §2a: `handle-def4` ends at `:669`, `conv` at
`:837`. (4) §2a gains the census's one pair of four-item defs, `str-join` in
`render-str.chiral`, which this row refuses at load. (5) §2a's carrier count:
the 28 are lines (39 spellings); the 11 calls are all `sig-globals`, and
`sig-global-body` has no caller; 14 body read and build sites the spellings do
not show; `E316`'s and `E323`'s planned entry sites; `E326`'s edits inside
`load-def`, `load-finish`, `peel-globals` and closure conversion. (6) §2a cites
`E315`'s R10, R15 and M10. (7) §4: `handle-def`'s span, `SrcSt` at `:499` with
19 constructions. (8) §5's "refuses 0 sources", in the call, question 1 and
NEEDS-AUTHOR, scoped to the type comparison: the rule moves one gated root,
e248's, and refuses five ungated sources at load. (9) Question 2's citations,
`dispatch.chiral:55` among them. (10) Question 3: `CK19`'s denominator is 44 to
45. (11) Question 5's line. (12) Question 8's cost basis, and its NEEDS-AUTHOR
line: the body sites, `seal-erase` among the readers, the planned base, and the
four functions `E326` also edits; "without rewriting one pattern twice" holds
for patterns only. (13) The gate's M1 red set: under M1 the declare's entry
stays pending and `load-close-unit` refuses it, so N4 holds, P5 and P6 redden,
and the 139 returns only under M1 with M4. (14) The catalog row's reference
cell from FD-205, its track `SH`. (15) The ledger row in the ledger's columns:
module, state, title, cites, track. (16) §6's per-file counts, the planned
base, the rebase with `E326`, and `E315`'s M10, which goes green under Shape C
and is re-aimed by whichever lands second. (17) §6's related list. (18)
Residue: a `.planning/` citation, a tier violation, replaced by `resolve` at
`surface.chiral:181-195`; `compile-emit.chiral:397`; the arc's stale cells at
`:228`, `:598`.

**Mutants, traced against the design's mechanism.** M1 as fixed above. M5: each
of N1 and N9 to N12 asserts the full `definition redeclared` text, and with the
comparison true the body is checked against the declared type, so each reads a
different refusal or loads (q05's body `3` checks at `I64`); P5 and P6 hold. M2:
the second declare is consed and shadowed, so N3 and N4 end at
`load-close-unit`'s refusal in place of `definition redeclared`. M3 and M4 as
the design states. Nothing was built and no probe was re-run.

**Owed outside this run.** `E315`'s SPEC names `checker-core/CK61` as owner of
PRB-218 (`E315-def-refused-unlowerable-SPEC.md:44`); CK61 is closed into this
row. AL12 §2c's census of 30 declare-and-typed-def files counts
`erase.chiral`'s `prim2lib-table`, which is completed by a three-item def
(`lib/lowering/tal/erase.chiral:157-158`). The roster cell still cites
`bug-classes.md:438` and `parse.chiral:568-583`.

Next pipeline step: `design-to-spec` on `E328`. The catalog and ledger rows were
appended at the end of each file and owe their move into section.
