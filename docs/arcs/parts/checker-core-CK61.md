---
row: checker-core/CK61
arc: checker-core
title: a `def` is checked against the `declare` before it, and one whose type contradicts it is refused
kind: law
origin: new
req: 3, 1, 6
status: draft
updated: 2026-11-18
---

# checker-core/CK61: a `def` is checked against the `declare` before it, and one whose type contradicts it is refused

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

**Verdict of §3: closed. `checker-core/CK28` owns this defect, under PRB-107, and
was designed 2026-10-03 (`docs/arcs/parts/checker-core-CK28.md`, roster
`docs/arcs/checker-core-arc.md:228`, state `designed`, `unminted`).** CK61 was
opened from PRB-218 without CK28 in hand. §7 hands CK28 what this run measured
that its design predates, and it answers the stage's question of what
"contradicts" means, as input to CK28's revisit.

## 1. The obligation

- **The row:** every form that gives a type to a global name gives it the type
  the name already holds, so a call checked against a `declare` runs against a
  body of that type. A `def` whose type the kernel judges different from the
  type its `declare` installed is refused at load.
- **Serves:** requirement 3 of [[arcs/checker-core-arc]], "A rule the tree
  records as refusing refuses every case it claims to refuse". The loader's own
  comment says `declare` "installs name:ty so a later def body can
  forward-reference it" (`lib/module/loader.chiral:407-412`), and the
  four-item path compares nothing. Requirements 1 and 6 govern the gate.
- **Goal:** [[goals/enforcement]] conditions 1, 2 and 4, through the
  [[bug-classes]] rows *the checker accepts a program that crashes*
  (`docs/definitions/bug-classes.md:449`) and *type confusion*, CWE-843
  (`:468`). Both owner cells name `checker-core/CK28` for this route.

## 2. What the tree holds

Measured 2026-11-18 against HEAD `1323d91e`. Probe scratch under the session
scratchpad's `ck61/`. Every probe ran through `tools/contain/contain.sh -m 1024`,
peak 16 MB.

- **Bank:** none holds the global table's install discipline. CK28 §2 searched
  `docs/banks/` for `declare`, `redeclar` and `forward` and found the words in
  other senses only; [[banks/module]] refracts the blob and the module, and the
  mechanism lives in four functions of `lib/module/loader.chiral`. No bank is
  built for one mechanism in one file, as CK28 concluded.
- **The row already exists.** `docs/arcs/checker-core-arc.md:228`, CK28: "a
  full `def` after a `declare` of another type loads, and the program crashes
  ... **Wanted**: a four-item `def` over a declared name checked equal to the
  declared type, or refused, with a judgment arm and an assertion." Its design
  is complete in six sections with a gate of eight negative rows and four run
  mutants (`docs/arcs/parts/checker-core-CK28.md:208-226`). PRB-107
  (`records/lenses/problems.md:1505`) is PRB-218's defect measured 2026-10-01.

### The code, at HEAD

| what exists | where | rung | reached by |
|---|---|---|---|
| `load-def`, the four-item form: infers the type a universe, conses a new entry with `sig-add-global`, checks the body. Reads no existing entry | `lib/module/loader.chiral:392-405`, `:79-80` | IMPLEMENTED | `handle-def4`, `lib/surface/parse.chiral:651-668`; `load-items`, `loader.chiral:797-805` |
| `load-declare`: installs `name:ty` with the placeholder body `(t-type 0)`. Reads no existing entry | `lib/module/loader.chiral:420-428` | IMPLEMENTED | `handle-declare`, `lib/surface/parse.chiral:693-712` |
| `load-finish`: looks the type up, checks the body, replaces the body in place. Cannot tell a pending declare from a defined name | `lib/module/loader.chiral:435-443`, `sig-set-global-body` `:93-94` | IMPLEMENTED | `handle-finish`, `lib/surface/parse.chiral:676-685` |
| every lookup takes the first entry, the newest | `sig-global-ty`, `lib/typing/kernel.chiral:402-403` | IMPLEMENTED | `infer` on every `t-global` |
| the kernel's type equality: quantity (`qeq`), seat row (`row-veq`), domain, codomain, and a refinement's constraint by `c-eq`; globals compare as stuck heads by name | `conv` `lib/typing/kernel.chiral:801`, Pi arm `:811-821`, refine arm `:833` | IMPLEMENTED | every check |
| the loader already compares a stated type to a fixed one with `conv` at load | `lib/module/loader.chiral:619`, `:631` | IMPLEMENTED | the seal externs |
| the extern precedent: any second extern refuses as `r-redeclared` with both types, equal or not | `lib/module/loader.chiral:639` | ENFORCED (CK28 §2) | every extern |
| the refusal value, both declarations as `Decl` | `r-redeclared`, `lib/typing/diag.chiral:131`, `Decl` `:126` | built, no `subj-def` producer | extern and data installs |

### The probes

Each a root over `prelude/prelude`, compiled with `bin/chirality-bin` (which
checks) and run. q01 is PRB-218's P9.

| # | shape | compile | run | CK28 probe of the same shape |
|---|---|---|---|---|
| q14 | `declare f (-> I64 I64)`, `g` calls `f`, four-item `def f` at the same type (control) | 0 | 6 | c0 |
| q01 | as q14, the def at `(-> Str I64)` | 0 | **139** | c1 |
| q02 | as q01 with no caller before the def; `compile-main` calls `(f "abc")` | 0 | 3 | none |
| q03 | declare `(-> I64 I64)`, pure `g` calls `f`, def at `(=> I64 I64)` printing | 0 | 5, prints `crossed` | none: **a `->` def performs a crossing**, the E171 membrane broken |
| q04 | declare `(-> (0 x I64) I64 I64)`, def at `(-> (w x I64) I64 I64)` using `x` | 0 | 6 | none: a declared-erased argument read at run time |
| q05 | declare `(-> I64 I64)`, def at `(-> I64 (refine I64 (>= 0)))` | 0 | 3 | none: consistent, the def narrower |
| q06 | declare `(-> I64 (refine I64 (>= 0)))`, `g` returns `(f x)` at that refinement, def at `(-> I64 I64)` returning `-5` | 0 | 5, so `g` returned -5 | none: **a refinement's fact false at run time** |
| q07 | declare `(-> (0 A (type 0)) A A)`, def at `(-> (0 B (type 0)) B B)` | 0 | 5 | none: alpha-variants |
| q08 | two declares, `I64` then `Str`, a caller between, a three-item def | 0 | **139** | c5x |
| q09 | two four-item defs, `I64` then `Str`, a caller between | 1, emit `duplicate label` | | c2x |
| q10 | declare, then two three-item defs | 0 | 2, the second body | c6 |
| q11 | four-item def, a caller, then `declare f (-> Str I64)` and a three-item def | 1, emit `duplicate label` | | c4 family |
| q12 | `(def T (type 0) I64)`, declare `(-> T T)`, def at `(-> I64 I64)` | 0 | 5 | none |
| q13 | `(def T (type 0) I64)`, `(def h (-> T T) (lam (x) (+ x 1)))` | 1, `load: type mismatch` | | none: a global type is opaque to the kernel, so q12's two types differ to it |
| q15 | declare, a caller, no def | 1, `no emitted label ... f does not lower: body: (type 0)` | | c3 |
| q16 | two equal declares, one three-item def | 0 | 6 | none |
| q18 | four-item def, a caller, then a three-item def of the same name | 0 | 2, the second body | none: a defined name silently redefined |

### The census

`census.py` reads top-level forms and pairs, per source, every `declare` with a
four-item `def` of one name. It ran per file over the 901 tracked
`.chiral`/`.prog`/`.port` files under `lib`, `prog` and `tools/test/samples`, then
over a resolved blob for each of them as a root: 900 resolved, 868 on
`lib:prog:<dir>`, 32 more on wider roots (their own fixture directories), one
(`prog/gate-registration.chiral`) on `tools/test/census`.

| measured | count |
|---|---|
| the compiler's blob (`prog/compiler.prog`) | 1030 declares, 1030 three-item defs, 921 four-item defs, **0 declare and four-item def pairs** |
| declare and four-item def pairs whose types differ, any blob | **0** |
| pairs at token-identical types | **27**: 20 in Phase 73's `tools/test/samples/e276/` (`lt-of`; `a1`-`a5`, `l1`, `r1`-`r13`, `r15`), 5 in Phase 77's `tools/test/samples/e279/` (`ltof`; `a01`-`a03`, `a05`, `r09`), `prog/demo/_recurse-ceiling.prog` (`recurse-n`, `KNOWN_FAIL`), and one across modules: `tools/test/samples/e219/crypto/e219-decl.chiral:5` declares `who-of`, `e219fx/who.chiral:8` defines it, Phase 44's row G6 (`prog/gate-user-refusal.chiral:181`, `:194`) |
| two declares of one name, any blob | 0 |
| two four-item defs of one name | 1, `str-join` twice in `prog/scriba/render-str.chiral`'s blob, equal types (CK62's subject) |
| two three-item defs of one name | 0 |
| a declare with no def in its blob | 14 names over 5 roots: `lib/typing/reflect-floor.chiral` (8), `prog/scriba/flook.chiral` (3), `prog/scriba/dispatch.chiral` (1), `tools/test/samples/e248_text_probe.chiral:110` (`pr-recs-go`, the probe Phase 50's `pin.sh` builds), `e219-decl.chiral` (`who-of`, when the module is its own root) |

So the contradiction this row names is refused by nothing today and **no source
in the tree holds one**: a refusal of a contradicting type moves 0 roots and needs
no repair. CK28's census of 2026-10-03 found one equal restatement
(`_recurse-ceiling`); 26 have landed since, in fixtures of E276, E279 and E219.

## 3. The delta

Subtract CK28's design and nothing of CK61 remains. Each probe above maps onto a
refusal CK28 §4 Shape A already places:

| probe | CK28's refusal |
|---|---|
| q01, q02, q03, q04, q06, q12 | `load-def` over a held name: `r-redeclared (subj-def f)` with both types (CK28 §5 Q1, Q3; N1, N2) |
| q08, q16 | `load-declare` over a held name (N3) |
| q09, q11 | the held-name guard, before emit's `duplicate label` (N4, N5) |
| q10, q18 | `load-finish` on a name not pending (N6) |
| q15 | the unit-end refusal of a pending declare (N7) |
| q05, q07, q14 | refused too, as an equal or narrower restatement (CK28 §5 Q1; N2) |

The row's two new facts, the membrane (q03) and the refinement (q06), are two
more consequences of the one missing comparison and widen nothing CK28 builds.
What this run adds is measurement that moves CK28's own choices, carried in §7.

**Verdict:** `closed`, a duplicate of `checker-core/CK28`. Refused today under
this row's law: 0 roots.

## 4. The shapes

Closed by §3. The comparison's candidate shapes are worked in §7 as input to
CK28's revisit.

## 5. The call

Closed by §3.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Who builds the comparison | DEFERRED(`checker-core/CK28`) | the same defect, designed; `docs/definitions/bug-classes.md:449`, `:468` name it owner |
| 2 | What "contradicts" means | DEFERRED(`checker-core/CK28`), with §7's recommendation | CK28 §5 Q1 settled it on 2026-10-03 against a census of 1; the census is now 27 |

## 6. The mint packet

- **Elements:** none. The audit's CLOSED verdict sets the roster row to
  `closed`, pointing at CK28; this run leaves it at `designed`, where
  `pack.py --start` put it.
- **Owed at the close, outside this run's write set:** PRB-218's `owner`
  (`records/lenses/problems.md:2894`) reads `checker-core/CK61` and becomes
  `checker-core/CK28`, or PRB-218 folds into PRB-107; the citation of CK61 in
  `docs/arcs/parts/baseline-alignment-AL12.md:547` and `:745` follows.
- **Owed next:** `revisit checker-core/CK28` against §7.

## 7. What CK28's revisit receives

Four facts postdate CK28's design and each moves one of its decisions.

1. **Equal restatement is now load-bearing.** CK28 §5 Q1 refuses a four-item
   def over a declared name even at an equal type, on the extern precedent, and
   counted one site. There are 27 (§2). Under Shape A, 25 gated fixture roots in
   Phases 73 and 77 refuse, Phase 44's G6 changes its refusal text, and
   `baseline-alignment/AL12`'s planned rows R10 and R15
   (`docs/arcs/parts/baseline-alignment-AL12.md:603-604`, `:615-616`) assert
   `check` OK on exactly this pattern. CK28 Shape A and AL12's gate cannot both
   land as written.
2. **E326 takes the tenth `Sig` field.** CK28 Shape A adds `pending` as the
   tenth; `E326`'s SPEC adds `gmaps` there and counts 42 `mk-sig` sites
   (`docs/elements/specs/E326-global-carries-usage-grade-kernel-SPEC.md:48`).
   The same SPEC counts the globals entry `(Pair Str (Pair Term Term))` at 28
   sites, which E326 leaves alone.
3. **The unit-end refusal reaches five roots.** CK28 §5 Q2 refuses a declare
   never completed; §2 counts 14 names over 5 roots, one of them a probe Phase
   50 builds (`tools/test/samples/e248_text_probe.chiral:110`, never called).
4. **What the comparison must see.** q03 (an arrow's row) and q04 (a binder's
   quantity) and q06 (a refinement) are each a contradiction a run shows. A
   comparison that read only the base types would pass all three.

### What "contradicts" means: the candidates

A global's declared type is closed and fully annotated: type parameters are
explicit `0` binders, and no metavariable reaches load. So unification with the
declare as the bound has nothing to solve and reduces to K2 or K3.

| | contradicts when | refused today | admits | refuses that K2 admits |
|---|---|---|---|---|
| K1 token identity (Ada's full conformance, which also matches parameter names) | the two type forms differ as written | 0 | q14 | q07, an alpha-variant |
| **K2 `conv`** | `conv 0` of the two evaluated types is false: quantities (`qeq`), seat rows (`row-veq`), domains, codomains, refinements by `c-eq`, globals as opaque heads | **0** | q14, q07 | |
| K3 `subtype`, the declare as the bound | the def's type is not below the declared one (`kernel.chiral:990`) | 0 | q14, q07, q05 | none; admits more |
| K4 any restatement (CK28 Shape A) | a four-item def names a declared name at all | **27** | | q14, q07 |

Every candidate refuses q01, q02, q03, q04, q06, q08 and q12. **Recommended: K2,
which is CK28's own Shape C**, at `conv 0 (eval-term nil declared) (eval-term nil
stated)`, the call the loader already makes at `loader.chiral:631`.

- K2 is the kernel's one judgment of "the same type", so the Sig keeps one type
  per name and two spellings of it cannot drift: they are checked equal on
  every load. It sees all three of q03, q04 and q06 by construction.
- K1 adds a second equality beside `conv`, for binder names that de Bruijn
  terms do not carry. K3 lets the def state a type the Sig then drops or
  keeps beside the declared one, so the name's type would depend on its
  position. K4 moves 27 roots for no soundness the others lack.
- Against K2, the extern precedent (`loader.chiral:639`) refuses an equal
  second extern. An extern installs a type and no body, so a second extern is a
  redeclaration only; a declare and a four-item def are a signature and its
  completion, which `handle-def4`'s form restates. The precedent fits CK28's
  other cases: a second declare at a different type, and any second body.
- `c-eq` compares constraints as written, so `(>= 0)` and `(> -1)` differ under
  K2. The census holds no such pair. Writing the declare's spelling costs
  nothing; a refusal there is the price of one equality.

⚑ **Question for the author, carried to CK28's revisit:** is a four-item `def`
that restates its declare's type exactly (under `conv`) admitted as the
completion? **Recommended default: yes (K2, CK28's Shape C).** Under yes, the
type law refuses 0 roots today and builds as a pure refusal. Under CK28's current
no, 27 sources are repaired first, AL12's R10 and R15 flip from OK to refused,
and Phase 44's G6 is re-pinned.

⚑ **Second question, carried to the same revisit:** the pending carrier. With
E326 holding the tenth field, CK28's `pending` set is an eleventh, at every one
of the 42 `mk-sig` sites. The alternative is a two-arm body on the globals
entry, declared or defined, at E326's 28 entry sites. That alternative makes
the placeholder body unrepresentable, which also removes PRB-217's mechanism:
`peel-globals` peels the placeholder `(t-type 0)` as a body
(`docs/arcs/parts/baseline-alignment-AL12.md:242-251`). **Recommended
default: the entry sum**, sized by the revisit against E326's base.

**Prior art.** No `FD` row pins this fork: `grep -n -i 'compatible type\|full
conformance\|signature match\|forward decl\|prototype\|\.mli\|mutual block'
records/findings.md` matched nothing on topic. Two web searches were run,
unpinned and owed to a `research` run before CK28's revisit relies on them. C
(C99 6.7p4) requires all declarations of one function in one scope to specify
compatible types, so a prototype may be restated and is checked (K2's
relation, weaker). Ada (RM 6.3.1) requires a subprogram body that completes a
declaration to conform fully to it, parameter names included (K1, with
restatement mandatory). Recalled and not searched: OCaml and SML match an
implementation against its signature by generality (K3's direction); Agda,
Idris and Lean state a signature once and give the clauses no type (K4,
where restatement is unwritable); Haskell refuses a type signature with no
binding, CK28 §5 Q2's case.

- **Related:** [[arcs/checker-core-arc]], `checker-core/CK28`,
  `checker-core/CK62` (a second global of one name; q09, `str-join`),
  `baseline-alignment/AL12`, `E326`, [[bug-classes]], PRB-107, PRB-217,
  PRB-218.
