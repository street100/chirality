---
element: E327
slug: closure-conversions-ty-answers-type
title: **Closure conversion's ty-of answers the type the kernel inferred for a primitive's application, a nested case and a let**
design: arcs/parts/lowering-and-emit-LE62.md
status: draft
updated: 2026-11-18
---

# E327 SPEC: **Closure conversion's ty-of answers the type the kernel inferred for a primitive's application, a nested case and a let**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/lowering-and-emit-LE62.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Measured 2026-11-18 at `b17c01b9`, whose `lib/` and `prog/` are `b20bc89e`'s, with
`bin/chirality-bin` sha256 `5c559476497caa01…`. Every compile and run went through
`tools/contain/contain.sh -m 1024 -t 900`, one at a time, peak 16 MB. The census script, its
output, the probes `pl`, `pa`, `lc` and their shipped readings are archived in
`records/probes/session-5ac3cc62-e327.tar.xz` (`e327s/`). The design's probes are in
`records/probes/session-5ac3cc62-le62.tar.xz` (`le62p/`, `le62x/audit/`), `E322`'s in
`session-5ac3cc62-le42.tar.xz` (`le42/`), and `t3`, `q4`, `q4n` in
`session-5ac3cc62-le60.tar.xz` (`le60b/p/`).

`E322` is specced and audited and unbuilt at this HEAD: `arm-head-dn`, `arm-dn`,
`arm-survivors`, `arm-keep` and the map-valued `ctors` exist only in its SPEC
(`docs/elements/specs/E322-case-arm-resolved-inside-scrutinees-SPEC.md:109-153`). This SPEC
names them as that SPEC defines them, and Step 0 re-reads them on `E322`'s landed code.

## 1. Deliverable

- **After this runs:** closconv's `ty-of` answers the type the kernel inferred for a
  primitive's application, a `let` and a nested case, and `E322`'s tiebreak names a nested
  case's data type, so `s8`, `s9` and `s8c`, which `E322` refuses, compile and exit 7 again,
  and no root `tools/test/run-tests.sh` Phase 7 sweeps changes its output.
- **Chosen shape:** Shape A, `ty-of` mirrors the kernel's inference rule form by form
  (design `:202-234`, called at `:264-278`): `SigV` gains a `prims` field from `sig-prims`
  (`:282`), a nested case answers its first arm body that `ty-of` types under the arm context
  `E322`'s resolution builds, else its default (`:283`), a `let` answers its body under the
  value's type (`:284`), and an inner lambda takes its domain through `callee-doms` with no
  code of its own (`:285`).
- **Non-goals:** a scrutinee whose type the kernel reached only through evaluation, such as a
  polymorphic application peeled to a variable (`pid`), stays refused with `LE42`'s text
  (`:289`); a lambda in a constructor field stays refused upstream (`:290`); `E325`'s code is
  untouched (`:288`); no kernel change, no new refusal text.

## 2. What the code forces

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `SigV`, `lib/lowering/upper/closconv.chiral:418` | a fourth field `prims` (design `:203-205`) | one line; `E322` rewrites the same line to a map-valued `ctors` (`E322` SPEC `:110-113`) | constrains: `(prims (List (Pair Str Core)))` joins `:418` after `E322`'s `ctors`, still one line |
| the `sigv` sites | six (design `:215`) | `closconv.chiral:418`, `:434`, `:436`, `:438`, `:905` and `closconv-driver.chiral:94` | agrees: each pattern gains `prims`, each in place |
| `ty-of`, `closconv.chiral:489-499` | three new arms (design `:205-213`) | ten lines, ending `(_ none))))` at `:499`; 323 citations in 72 files point at `closconv.chiral` lines at or after `:418`, and 198 at `closconv-driver.chiral` lines at or after `:83` | constrains: every in-place edit keeps its line count, as `E322`'s did (`E322` SPEC `:68`). The arms `(c-prim nm)`, `(c-let q n v b)` and `(c-case sc arms df)` go on `:499` before `(_ none)`; new defs are appended at the end of each file; new declares share an existing declare line |
| the case arm's callees | `ty-of` and `E322`'s resolver become mutually recursive, declared together (design `:212-213`) | `ty-of` sits at `:490`, above `E322`'s appended `arm-survivors` and `arm-dn` and above `arm-ctx` (`:884`, declare `:743`); a def that calls a name defined below it needs that name declared first (`E322` SPEC `:147-152`) | constrains: the `c-case` arm calls a new `ty-of-case`, declared on `:489` beside `ty-of` with its helper `ty-of-arms` and the accessor `sv-prim`; all three are defined in the appended block after `E322`'s, where `arm-survivors`, `arm-dn` and `arm-ctx` are already defined |
| `sig-prims`, `lib/typing/kernel.chiral:249` | built "as `glist->tys` builds `tys`" (design `:204`) | `sig-prims` is `(List (Pair Str Term))`; `glist->tys` takes `(List (Pair Str (Pair Term Term)))` (`closconv-driver.chiral:83`, `:86`) and cannot take it | constrains: a new recursive `plist->tys` mapping `(pair nm ty)` to `(pair nm (term->core ty))`, its declare and def on `:94` before `build-sigv` |
| `E322`'s `arm-head-dn` (`E322` SPEC `:134-137`) | keeps its `c-con` `home` step and gains a `c-case` step over its own three steps (design `:209-212`); its `let` step reads `ty-of` (`:284`) | `E322`'s `let` step already recurses on the body under `(cons (ty-of sig ctx v) ctx)`, and its last step is `ty-of`, so its steps name every data type `ty-of` names and a constructor besides | constrains: the `c-case` step takes the arms in order, each under the context `arm-ctx` builds from `arm-dn` on the inner scrutinee, and answers the first arm body `arm-head-dn` names, else the default's. The `let` step stays as `E322` built it, so a `let` whose body is a constructor stays named; replacing it by `ty-of` would narrow what `E322` names |
| mutual recursion inside `E322`'s block | none named | the `c-case` step calls `arm-dn`, which `E322` defines after `arm-head-dn` and declares at `:742` (`E322` SPEC `:147-152`), and `arm-ctx` (declare `:743`) | agrees |
| the kernel's rule, `kernel.chiral:1106-1110`, `:1650-1662`, `:1672-1701` | a primitive by its stored type, a case by its first arm, else the default | `infer-prim` reads `sig-prim-ty`; `proc-branch2` infers the first arm and checks the rest against it; `case-with-default` infers the default when no arm set the type | agrees. `ty-of` takes the first arm whose `ty-of` is `some`; `peel-n-pi` answers `some` of a variable for a polymorphic codomain (`closconv.chiral:477-484`), so a first arm like `(idt B b)` ends the scan with no data name and fails closed, the `pid` limit (design `:289`) |
| `seal-erase` before closconv | the seal family is rewritten at Term level first (design `:139`) | `compile-front.chiral:518` runs `seal-erase` and `:520` closconv; the exit primitives `seal-erase` writes (`seal-erase.chiral:92-96`) carry names `sig-prims` does not hold | agrees: the `c-prim` arm answers none for an exit primitive, as for any name absent from `sig-prims` |
| `callee-doms` `:512-516`, `lam-lit` `:718-727`, `rw-global` `:1303-1312` | a lambda under a typed head takes its domain by the path every argument lambda takes (design `:188-192`) | `cwalk-args` and `rw-args` hand each argument its slot; `rw-global` tries the slot before the global's own type while `fv-own` (`:820`) keys by the own type | agrees. The census below finds no global passed to a primitive whose type holds an arrow outside the seal family, so no `rw-global` meets a new slot |
| the census, design `:124-150` and `:317-321` | 104 lambda arguments under a primitive, 87 under the seal family, 17 outside it, re-run before any "no root changes" claim | re-created as `e327s/census-lamprim.py` over 922 files, 155 primitives: 103 sites, 206 binders, once `let`'s binding-list form binds (the design's 104 counted the binding pair `(f (lam …))` in `tools/test/samples/_wip/p1a-08-letbound-lam.prog:5`); 101 under the seal family, every one at the spine and the two binders `seal-erase`'s redex takes (`seal-erase.chiral:80-120`); **2 outside it**, both fixtures: `tools/test/samples/e277/mods/e277-a3.chiral:27` (`seal-bld2`, row A3 of Phase 74, compiles, exit 0, ELF sha256 `13a9c39a…`, 70,008 B) and `tools/test/samples/e277/r08_m4b.chiral:18` (`with-bbuf`, row R8, refused at load by `E277`'s rule, so closconv never sees it) | constrains: the design's 87 and 17 do not reproduce. Its script was unarchived; the re-created one counts `seal` 72 and `seal-arr` 22 against 61 and 19, and every seal site is erased. **No file under `lib/` or `prog/` holds a lambda argument under a primitive outside the seal family**, so no Phase 7 root reaches the lambda route. A3 is the one compiled program where `callee-doms` newly hands a lambda an arrow; Step 2 compares its bytes |
| the other forms this element newly types | not counted | the same script: primitives whose type holds an arrow in a domain, `seal`, `seal-arr`, `seal-bytes`, `seal-harr`, `seal-bld`, `seal-bld2`, `with-bbuf`; with an arrow codomain, none; applications short of a primitive's arity, read through each file's import closure, 7: six `(port)` passed as a value in `prog/scriba/` (an argument no reader types) and `tools/test/samples/e277/r09_d1.chiral:15` (row R9, refused at load); one application headed by a `let`, `tools/test/samples/e276/r12.chiral:17` (Phase 73); 212 `let` binders whose value is a case or a `let`, compiler closure included (`compile-front.chiral:115`, `:160`, `:320`, `:346`) | constrains: these binders gain a type where they had none. A variable's type is read at an arrow head (`cwalk-app-head` `:791-800`, `rw-app-disp` `:1250-1262`) or as a data name at a tie (`E322`); the compiler's closure declares no shared constructor name (`E322` SPEC `:62`). The prediction is that no root moves, and Step 2 compares every root's bytes before claiming it |
| the probes `pl`, `pa`, `lc` | not named | `pl`, `(let (g (+ 5)) (g 2))`; `pa`, `(ap (+ 5))` with `ap : (-> (-> I64 I64) I64)`; `lc`, `(let (g (case unit (unit k1))) (g 7 2))`. Shipped: all three refused, `pl` and `pa` with `extern does not lower: partial application`, `lc` with `reference stays upper: k1` | constrains: each holds a form this element newly types, a let-bound partial primitive applied, a partial primitive at an arrow slot, a let-bound case applied. They join the gate reading refused or 7, the program's value; any other exit fails the phase |
| `E322`'s `MC` witness, `s6` | re-pointed to `pid`'s form (design `:287`) | `E322` writes `s6` with the scrutinee `(case unit (unit s))` (`E322` SPEC `:178-179`), which this element types | constrains: `s6` becomes the archived `s6` with `idt : (-> (0 T (type 0)) T T)` added and the scrutinee `(idt Sh s)`. `ty-of` answers `T`, a variable, so `MC` keeps both `sp-ok` survivors (`Sh`'s one field, `SockPairR`'s two) and refuses; the promoted rule keeps `Sh`'s alone and exits 7. The re-point is valid on `E322` alone, so it lands first (Step 1) |
| `E322`'s four mutants | re-run on this element's build (design `:287`) | Phase 122, `tools/test/arm-own-type.sh`, builds them from the current `lib/` by needles in `arm-keep`, `arm-dn`, `arm-ctx` and `find-projs-add` (`E322` SPEC `:193-196`), none of which this element edits | agrees: Phase 122 run on the candidate is the re-run; its `edit` refuses a needle that no longer matches once |
| ledger row: "t3 with a binder applied" | a `t3` row whose binder the typed primitive types | `SockPairR`'s fields are `(1 a Sock) (1 b Sock)` (`lib/ports/sock.port:38-40`), and no primitive returns a data type with an arrow field, so a binder of a primitive's scrutinee has no kernel-accepted application | constrains: `t3` joins as archived, 7; the primitive's type reaching `ty-of` is witnessed by the unit program's bits P and D (§4) |
| ledger row: "a lambda argument under a primitive" | a compiled row | the only primitives with an arrow domain outside the seal family are fixture externs with no lowering | constrains: witnessed by bit D, `callee-doms` at a primitive head, and by A3's byte compare in Step 2 |
| ledger row: mutant ML, "last arm in place of first" | a mutant on the arm order | a scan from the last arm finds the same data name as one from the first: every later arm was checked against the first by `subtype` (design `:225-234`), so a reversed scan is equivalent | constrains: ML reads the last arm alone. A mutant MF that reads the first arm alone joins it, so the fall-through to a later arm has a witness too; MA and ME witness the arm context and the `let` arm |
| `q4n` | joins the gate; whichever of `E325` and `LE62` lands second re-measures it (design `:288`) | `q4` and `q4n` are archived (`le60b/p/`) | constrains: both join; `q4n` must read what `q4` reads on the same compiler, a prediction that holds in either landing order |
| the corpus, `tools/test/samples/e39/corpus.tsv:37` | not named | `prose-lint`'s closure loads both edited files (`E322` SPEC `:66`) | constrains: its `blob-sha256` and `elf-sha256` cells are re-recorded from the candidate, its verdict and observation unchanged |
| the phase number | one `run_phase` line | `run-tests.sh` holds phases to 100; SPECs and designs claim 101 to 125 (`E322` 122, `E323`, `E325` and `E326` to 125); nothing names 126 | constrains: Phase 126 |

- **Constraints carried into §3:** `E322` lands first; `s6` is re-pointed before the library
  build; every in-place edit keeps its line count, new defs are appended and new declares
  share `:489` and `closconv-driver.chiral:94`; `arm-head-dn` keeps `E322`'s `let` step;
  `prose-lint`'s two corpus cells move with the build; every Phase 7 root and the fixtures A3,
  R8, R9 and `r12` are compiled before and after.
- **Refusals:** none. Every target admits Shape A.

**Prior art.** The design pins it: a type-preserving translation carries each phase's type
down (FD-15, `records/findings.md:152`), and GHC's `exprType` of a case states the choice
between a stored result field and the first alternative's type and what each costs
(GHCCORE:226-256, FD-16 and FD-17, `records/findings.md:161`, `:172`). This run's question
was the live code's, and it turned up no new outside claim; no source is owed.

## 3. Change plan (ordered, commit-sized)

### Step 0: preconditions and the before-image, no commit
- **Target:** none in the tree.
- **Change:** confirm `E322` has landed: `arm-head-dn`, `arm-dn`, `arm-survivors` and the
  map-valued `ctors` are in `closconv.chiral`, and Phase 122 is green on the promoted compiler.
  If it has not landed, stop: this element builds on it (design `:286`). Record HEAD and
  whether `E323`, `E325` or `E326` has landed; if one has, re-read every line §2 cites in the
  files it shares. Then, with the promoted compiler, compile each root Phase 7 sweeps (the 113
  files under `lib/` and `prog/` that define `compile-main`, `run-tests.sh:184-185`) and the
  fixtures A3 (`tools/test/samples/e277/a3_t8.chiral` over `e277/mods`), R8, R9 and
  `tools/test/samples/e276/r12.chiral`, one at a time under the cap, keeping each ELF's sha256
  or each refusal's stderr.
- **Size:** S.

### Step 1: `E322`'s `MC` witness moves
- **Target:** `tools/test/samples/le42/s6.chiral`.
- **Change:** add `(def idt (-> (0 T (type 0)) T T) (lam (t v) v))` and make `use`'s
  scrutinee `(idt Sh s)`. Run Phase 122 on the promoted compiler: green, `s6` 7 promoted and
  refused under `MC`.
- **Size:** S, two lines.

### Step 2: the library build
- **Target:** `lib/lowering/upper/closconv.chiral` (`:418`, `:434`, `:436`, `:438`, `:489`,
  `:499`, `:905`, `E322`'s `arm-head-dn`, the appended block) and
  `lib/lowering/upper/closconv-driver.chiral` (`:94`).
- **Change:**
  - `SigV` (`:418`) gains `(prims (List (Pair Str Core)))` last; the patterns at `:434`, `:436`,
    `:438` and `:905` bind `prims`.
  - `closconv-driver.chiral:94`: `(declare plist->tys (-> (List (Pair Str Term)) (List (Pair Str Core))))`
    and its one-line def, `(pair nm ty)` to `(pair nm (term->core ty))`, before `build-sigv`,
    which passes `(plist->tys (sig-prims s))` as the fourth field.
  - `:489` gains the declares of `sv-prim (-> SigV Str (Maybe Core))`,
    `ty-of-case (-> SigV (List (Maybe Core)) Core (List CArm) (Maybe Core) (Maybe Core))` and
    `ty-of-arms`, beside `ty-of`'s.
  - `:499`, before `(_ none)`: `((c-prim nm) (sv-prim s nm))`,
    `((c-let q n v b) (ty-of s (cons (ty-of s ctx v) ctx) b))` and
    `((c-case sc arms df) (ty-of-case s ctx sc arms df))`. A `c-app` of a primitive then peels
    through the existing arm at `:496-498`.
  - appended after `E322`'s block: `sv-prim`, `assoc-core` over `prims`; `ty-of-case`, which
    computes `(arm-dn s ctx sc arms)` once and calls `ty-of-arms`; `ty-of-arms`, which walks
    the arms in order and answers the first `(ty-of s (arm-ctx (sv-ctors s) rdn c (slen vs) ctx) body)`
    that is `some`, and with none left, `ty-of` of the default, or none without one.
  - `arm-head-dn` gains `((c-case sc arms df) …)`: the same walk over the arms under the same
    contexts, answering the first arm body `arm-head-dn` names, else the default's. Its
    `c-con` and `let` steps are unchanged.
- **Size:** M, about 45 lines across two files.

Step 2 is compiler source and owes the build rule
(`docs/definitions/working-discipline.md:19-53`): `build-new`, test, promote, generations from
the same blob until two consecutive agree, a non-empty check before every `cmp`, a stop at
`C4`. The prediction is `C1 == C2`: the compiler's closure holds no lambda argument under a
non-seal primitive and no shared constructor name (§2), and its newly typed `let` binders are
read only at an arrow head or a tie. `C1 != C2` falsifies the design's verdict (design `:197`):
stop and report it as a `revisit` trigger, though a later `C2 == C3` would otherwise read as a
correct build. Before promote, on the candidate:
- Phase 122 green, which re-runs `E322`'s four mutants on this tree.
- Phase 126 green once Step 3's files exist; Step 3 may be written before Step 2's build and
  land with it.
- every Step 0 root and fixture compiled again and compared: the 113 roots byte-identical or
  identical in their refusal, and any that moves is a stop and a `revisit` trigger on the
  design's verdict. A3 and `r12` are compared and reported; if their bytes move while Phases
  74 and 73 still read their verdicts, the commit message records it, and a changed verdict
  is a stop. R8 and R9 are refused at load either way.
- `prose-lint`'s two hash cells in `tools/test/samples/e39/corpus.tsv` re-recorded by Phase 58
  from the candidate, so Phase 58 holds at the promote; the diff touches those cells alone.

### Step 3: the gate
- **Target:** `tools/test/samples/le62/` (new), `tools/test/ty-of-kernel.sh` (new),
  `tools/test/run-tests.sh` (one line).
- **Change:**
  - compiled fixtures: `s8` and `s9` from `le62p/`; `s8c` and `pid` from `le62x/audit/`;
    `t3`, `q4` and `q4n` from `le60b/p/`; `pl`, `pa` and `lc` from `e327s/probes/`.
  - `ty-unit.prog`, importing `module/loader` (`empty-sig` `:808`, `sig-add-data` `:95`,
    `sig-add-prim` `:98`) and `lowering/upper/closconv-driver`. It loads data `D` (`dk`),
    `Two` (`t1`, `t2`), `Bx` (`(bx (v D))`) and `Unit`, and primitives `p : (-> I64 D)` and
    `q : (-> (-> I64 I64) I64)`, takes `build-sigv`, and with `ctx` holding `D` at index 0
    and `Two` at 1 checks seven readings, each adding its bit to the exit code when it fails:
    P 1, `ty-of` of `(c-app (c-prim "p") (c-global "z"))` is `D`; D 2, `callee-doms` of
    `(c-prim "q")` at 1 answers one `some` arrow; K 4, a case on `unit` whose arm body is
    `(c-var 0)` is `D`; L 8, a case on `(c-var 1)` with `t1` to `(c-var 0)` and `t2` to
    `(c-con "D" "dk" nil)` is `D`; F 16, the same with the two bodies swapped is `D`; A 32, a
    case on `(c-con "Bx" "bx" ((c-var 0)))` whose arm `bx` binds `v` and answers `(c-var 0)` is
    `D`; E 64, `(c-let 1 "t" (c-var 0) (c-var 0))` is `D`. Exit 0 when all hold.
  - the front end follows `tools/test/arm-own-type.sh` and `tools/test/closure-dispatch.sh`:
    a scratch `lib/` per mutant, needle edits refused unless each matches once and changes the
    file, fixtures compiled and run one at a time. One mutant compiler, MK: the `c-case` arm
    on `:499` and `arm-head-dn`'s `c-case` step both answer none. Five mutant unit blobs,
    `ty-unit.prog` compiled over a scratch `lib/` by the promoted compiler: MP,
    `build-sigv`'s fourth field `nil`; ML, `ty-of-arms` reads the last arm alone; MF,
    `ty-of-arms` reads the first arm alone; MA, `ty-of-case` passes `none` for `rdn`, so every
    arm context is `push-nones`; ME, the `c-let` arm on `:499` answers none.
  - `run_phase 126 "closure conversion's ty-of answers the kernel's type for a primitive, a nested case and a let (E327)"   ty-of-kernel.sh`.
- **Size:** M: ten fixtures of five to ten lines, a unit program of about 70, a front end of
  about 100.

## 4. Conformance gate

- **Baseline:** `bin/chirality-bin` as shipped: `s8` 7, `s9` 7, `s8c` 7, `pid` 7, `t3` 7,
  `q4` 124, `q4n` 124 (design `:113-118`; `LE60` design `:203-204`), `pl`, `pa`, `lc` refused
  (§2). On `E322`'s head, `s8`, `s9`, `s8c`, `pid` and `q4n` are refused (design `:113-118`).
  `ty-unit.prog` on HEAD's library reads 127, every bit failing.
- **Expected:**

| row | promoted | MK | MP | ML | MF | MA | ME |
|---|---|---|---|---|---|---|---|
| `s8` | 7 | refused | | | | | |
| `s9` | 7 | refused | | | | | |
| `s8c` | 7 | refused | | | | | |
| `pid` | refused | refused | | | | | |
| `t3` | 7 | 7 | | | | | |
| `q4` | as on `E322`'s head | the same | | | | | |
| `q4n` | `q4`'s reading | refused | | | | | |
| `pl`, `pa`, `lc` | refused or 7 | refused or 7 | | | | | |
| `ty-unit` | 0 | K set | P, D set | L set | F set | A set | E set |

  The phase reads red unless every promoted cell holds and each mutant breaks at least its
  named cells: MK `s8`, `s9`, `s8c` and bit K; MP bits P and D; ML bit L; MF bit F; MA bit A;
  ME bit E. A mutant meeting its named cells and differing elsewhere is reported and the
  phase stays green. Phase 122, `E322`'s, reads green on the same compiler with `s6`
  re-pointed: `s6` 7 promoted, 7 under MN and MT, refused under MC (`E322` SPEC `:211-224`).
- **Named phase:** Phase 126, `tools/test/ty-of-kernel.sh`.
- **Mutant:** MK takes the nested case's type away from `ty-of` and the tiebreak and
  refuses `s8`, `s9` and `s8c`; MP leaves `prims` empty, so a primitive's application and a
  lambda argument under one stay untyped; ML and MF each read one arm and lose a type the
  other arm carries; MA drops the arm context, so a body that is an arm binder stays untyped;
  ME drops the `let` arm. No compiled row witnesses MP: no primitive outside the seal family
  both lowers and takes a function or returns one (§2), so the unit program carries it.
- **Done when:** Phase 126 reads green on the promoted compiler with every mutant red on its
  named cells, Phase 122 reads green with `s6` re-pointed, the build converged at
  `C1 == C2`, every Phase 7 root compiles to the bytes or refusal Step 0 recorded, and
  `prose-lint`'s corpus row holds new hash cells with its verdict and observation unchanged.

## 5. Residue and links

- **Deliberately unbuilt:**
  - a scrutinee the kernel typed as a data type that `ty-of` and the tiebreak cannot name,
    such as a polymorphic application peeled to a variable (`pid`) or a type reached only
    through evaluation: refused with `LE42`'s text (design `:289`); naming it is requirement 8
    of [[arcs/lowering-and-emit-arc]] (`docs/arcs/lowering-and-emit-arc.md:245`).
  - a lambda in a constructor field or an arm body: refused upstream as `lambda stays upper`
    or `body is not a lambda chain` (design `:95-107`, `:290`), outside this row.
  - a let-bound partial primitive applied (`pl`): refused today and after; no root holds one
    (§2). Its lowering is the arc's open work under requirement 8.
- **Follow-on:** `E325` re-measures `q4n` if it lands second (design `:288`); the design's
  census split (87 and 17) is superseded by §2's re-run, and a doc citing it reads §2.
- **Related:** [[arcs/parts/lowering-and-emit-LE62]], [[arcs/parts/lowering-and-emit-LE42]],
  [[arcs/parts/lowering-and-emit-LE60]], `E322`, `E325`, `E294`, `E277`.
