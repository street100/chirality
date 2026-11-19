---
element: E327
slug: closure-conversions-ty-answers-type
title: **Closure conversion's ty-of answers the type the kernel inferred for a primitive's application, a nested case and a let**
design: arcs/parts/lowering-and-emit-LE62.md
status: audited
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

⚑ `E322` built at `6fd43edc` (binary `9a34400c`); this paragraph read it unbuilt, its names in
its SPEC alone (`E322` SPEC `:109-153`). `arm-head-dn`, `arm-dn`, `arm-survivors`, `arm-keep`
and the map-valued `ctors` landed as that SPEC defines them (`closconv.chiral:418`, `:1477-1546`),
and §7 re-takes this SPEC's lines, listings and probes on that tree, 2026-11-18.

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
| `sig-prims`, `lib/typing/kernel.chiral:253` (⚑ `:249` before `E260` and `E261` grew the kernel) | built "as `glist->tys` builds `tys`" (design `:204`) | `sig-prims` is `(List (Pair Str Term))`; `glist->tys` takes `(List (Pair Str (Pair Term Term)))` (`closconv-driver.chiral:71`, `:73`) and cannot take it | constrains: a new recursive `plist->tys` mapping `(pair nm ty)` to `(pair nm (term->core ty))`, its declare and def on `:94` before `build-sigv` |
| `E322`'s `arm-head-dn` (`E322` SPEC `:134-137`, landed at `closconv.chiral:1522-1530`) | keeps its `c-con` `home` step and gains a `c-case` step over its own three steps (design `:209-212`); its `let` step reads `ty-of` (`:284`) | `E322`'s `let` step already recurses on the body under `(cons (ty-of sig ctx v) ctx)`, and its last step is `ty-of`, so its steps name every data type `ty-of` names and a constructor besides | constrains: the `c-case` step takes the arms in order, each under the context `arm-ctx` builds from `arm-dn` on the inner scrutinee, and answers the first arm body `arm-head-dn` names, else the default's. The `let` step stays as `E322` built it, so a `let` whose body is a constructor stays named; replacing it by `ty-of` would narrow what `E322` names |
| mutual recursion inside `E322`'s block | none named | the `c-case` step calls `arm-dn`, which `E322` defines after `arm-head-dn` and declares at `:742` (`E322` SPEC `:147-152`), and `arm-ctx` (declare `:743`) | agrees |
| the kernel's rule, `kernel.chiral:1141-1145`, `:1685-1697`, `:1707-1736` (⚑ `:1106-1110`, `:1650-1662`, `:1672-1701` before `E260` and `E261`) | a primitive by its stored type, a case by its first arm, else the default | `infer-prim` reads `sig-prim-ty`; `proc-branch2` infers the first arm and checks the rest against it; `case-with-default` infers the default when no arm set the type | agrees. `ty-of` takes the first arm whose `ty-of` is `some`; `peel-n-pi` answers `some` of a variable for a polymorphic codomain (`closconv.chiral:477-484`), so a first arm like `(idt B b)` ends the scan with no data name and fails closed, the `pid` limit (design `:289`) |
| `seal-erase` before closconv | the seal family is rewritten at Term level first (design `:139`) | `compile-front.chiral:527` runs `seal-erase` and `:529` closconv (⚑ `:518` and `:520` before `E261` nested the call in `port-gate`'s `port-ok` arm); the exit primitives `seal-erase` writes (`seal-erase.chiral:92-96`) carry names `sig-prims` does not hold | agrees: the `c-prim` arm answers none for an exit primitive, as for any name absent from `sig-prims` |
| `callee-doms` `:512-516`, `lam-lit` `:718-727`, `rw-global` `:1303-1312` | a lambda under a typed head takes its domain by the path every argument lambda takes (design `:188-192`) | `cwalk-args` and `rw-args` hand each argument its slot; `rw-global` tries the slot before the global's own type while `fv-own` (`:820`) keys by the own type | agrees. The census below finds no global passed to a primitive whose type holds an arrow outside the seal family, so no `rw-global` meets a new slot |
| the census, design `:124-150` and `:317-321` | 104 lambda arguments under a primitive, 87 under the seal family, 17 outside it, re-run before any "no root changes" claim | re-created as `e327s/census-lamprim.py` over 922 files, 155 primitives: 103 sites, 206 binders, once `let`'s binding-list form binds (the design's 104 counted the binding pair `(f (lam …))` in `tools/test/samples/_wip/p1a-08-letbound-lam.prog:5`); 101 under the seal family, every one at the spine and the two binders `seal-erase`'s redex takes (`seal-erase.chiral:80-120`); **2 outside it**, both fixtures: `tools/test/samples/e277/mods/e277-a3.chiral:27` (`seal-bld2`, row A3 of Phase 74, compiles, exit 0, ELF sha256 `13a9c39a…`, 70,008 B on the shipped `5c559476`; ⚑ `407c5c2b…`, 70,008 B, exit 0 on `9a34400c`, §7) and `tools/test/samples/e277/r08_m4b.chiral:18` (`with-bbuf`, row R8, refused at load by `E277`'s rule, so closconv never sees it) | constrains: the design's 87 and 17 do not reproduce. Its script was unarchived; the re-created one counts `seal` 72 and `seal-arr` 22 against 61 and 19, and every seal site is erased. **No file under `lib/` or `prog/` holds a lambda argument under a primitive outside the seal family**, so no Phase 7 root reaches the lambda route. The audit re-counted with a parser of its own, extern names by spelling, binders ignored: 105 sites, the same 101 (`seal` 72, `seal-arr` 22, `seal-bytes` 4, `seal-harr` 3) and the same two, plus two under a local `f`, the binding pair above and `tools/test/samples/e258/n_unsaturated.prog:6`, whose `f` is let-bound. The 2 stands. A3 is the one compiled program where a lambda under a primitive head newly takes an arrow; `n_unsaturated` takes one through its let-bound head (the next row). Step 2 compares both |
| the other forms this element newly types | not counted | the same script: primitives whose type holds an arrow in a domain, `seal`, `seal-arr`, `seal-bytes`, `seal-harr`, `seal-bld`, `seal-bld2`, `with-bbuf`; with an arrow codomain, none; applications short of a primitive's arity, read through each file's import closure, 7: six `(port)` passed as a value in `prog/scriba/` (an argument no reader types) and `tools/test/samples/e277/r09_d1.chiral:15` (row R9, refused at load); the script leaves the seal family out of that count, and the audit found one there, `tools/test/samples/e258/n_unsaturated.prog:6`, Phase 60 row N, `(let (f (seal I64 (row))) (f (lam (s u) 7)))`: `seal-erase` matches no partial spine, `f` now takes `seal`'s type peeled by two, an arrow, so `cwalk-app-head` reads an arrow head and `callee-doms` hands the lambda its block type (since `E260` the marked `=>1`, `lib/memory/seal.chiral:18`, which `is-arrow` and `core-eq` read as any arrow, `closconv.chiral:220`, `:336-337`), and the row pins the text `compile-main: extern does not lower: prim stays upper` (`prog/gate-seal.chiral:174`); one application headed by a `let`, `tools/test/samples/e276/r12.chiral:17` (Phase 73); 222 `let` binders whose value is a case or a `let`, compiler closure included (`compile-front.chiral:116`, `:161`, `:321`, `:347`; ⚑ 212 and `:115`, `:160`, `:320`, `:346` at `b17c01b9`, the ten new all in `prog/gate-*` judges, §7) | constrains: these binders gain a type where they had none. A variable's type is read at an arrow head (`cwalk-app-head` `:791-800`, `rw-app-disp` `:1250-1262`) or as a data name at a tie (`E322`), and a captured variable's type gates a lambda's conversion (`captys-ok` over `map-ctxget`, `:657-669`, read at `:708` and `:1210`); the compiler's closure declares no shared constructor name (`E322` SPEC `:62`). A capture newly typed flips `captys-ok` only for a lambda that skipped, and a skipped def a root reaches refuses that root, so a root that compiles today reaches no such lambda. Let binders whose value is a primitive's application gain a type too; with no arrow codomain, only a partial application gives an arrow, and those are the sites counted here. The prediction is that no root moves, and Step 2 compares every root's bytes before claiming it |
| the probes `pl`, `pa`, `lc` | not named | `pl`, `(let (g (+ 5)) (g 2))`; `pa`, `(ap (+ 5))` with `ap : (-> (-> I64 I64) I64)`; `lc`, `(let (g (case unit (unit k1))) (g 7 2))`. Shipped: all three refused, `pl` and `pa` with `extern does not lower: partial application`, `lc` with `reference stays upper: k1`; on `9a34400c` the same three texts (§7) | constrains: each holds a form this element newly types, a let-bound partial primitive applied, a partial primitive at an arrow slot, a let-bound case applied. They join the gate reading refused or 7, the program's value; any other exit fails the phase |
| `E322`'s `MC` witness, `s6` | re-pointed to `pid`'s form (design `:287`) | `E322` writes `s6` with the scrutinee `(case unit (unit s))` (`E322` SPEC `:178-179`), which this element types; it landed as `tools/test/samples/le42/s6.prog`, and its judge row names that scrutinee and "no tiebreak types a nested case" (`prog/gate-arm-own-type.chiral:142-143`) | constrains: `s6` becomes the archived `s6` with `idt : (-> (0 T (type 0)) T T)` added and the scrutinee `(idt Sh s)`, and the judge row's two lines are rewritten in place to name `(idt Sh s)` and the variable `ty-of` answers for it. ⚑ On `9a34400c` the re-pointed `s6` compiles and exits 7 (§7). `ty-of` answers `T`, a variable, so `MC` keeps both `sp-ok` survivors (`Sh`'s one field, `SockPairR`'s two) and refuses; the promoted rule keeps `Sh`'s alone and exits 7. The re-point is valid on `E322` alone, so it lands first (Step 1) |
| `E322`'s four mutants | re-run on this element's build (design `:287`) | Phase 122, `tools/test/arm-own-type.sh`, builds them from the current `lib/` by needles in `arm-keep`, `arm-dn`, `arm-ctx` and `find-projs-add` (`E322` SPEC `:193-196`), none of which this element edits | constrains: Phase 122 run on the candidate is the re-run; its `edit` refuses a needle that matches other than once (`tools/test/arm-own-type.sh:47-50`). ⚑ MN's needle is `(case rdn` (`:105`), matched once at `closconv.chiral:886`, so `ty-of-arms` and `hd-arms` hand `rdn` to `arm-ctx` and never case on it, and no appended line spells MC's or MT's needle (`:107`, `:108`). MN rewrites `arm-ctx`, which `ty-of-arms` now calls, so MN's red set may grow past `s2`, `s5`, `s7`; the judge reports that and the row stays green (`prog/gate-arm-own-type.chiral:30-33`) |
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
  R8, R9, `r12` and `n_unsaturated` are compiled before and after; Steps 2 and 3 land as one
  commit.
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
  If it has not landed, stop: this element builds on it (design `:286`). ⚑ It landed at
  `6fd43edc`, Phase 122 at `run-tests.sh:431`; `E261`, `E314` and `E260` landed after this
  SPEC's audit too, and §7 re-reads the lines they moved. Record HEAD and
  whether `E323`, `E325` or `E326` has landed; if one has, re-read every line §2 cites in the
  files it shares. Then, with the promoted compiler, compile each root Phase 7 sweeps (the 113
  files under `lib/` and `prog/` that define `compile-main`, `run-tests.sh:184-185`) and the
  fixtures A3 (`tools/test/samples/e277/a3_t8.chiral` over `e277/mods`), R8, R9,
  `tools/test/samples/e276/r12.chiral` and `tools/test/samples/e258/n_unsaturated.prog`
  (Phase 60 row N), one at a time under the cap, keeping each ELF's sha256
  or each refusal's stderr.
- **Size:** S.

### Step 1: `E322`'s `MC` witness moves
- **Target:** `tools/test/samples/le42/s6.prog` and `prog/gate-arm-own-type.chiral:142-143`
  (⚑ the target read `s6.chiral`; `E322` landed the fixture as `.prog`).
- **Change:** add `(def idt (-> (0 T (type 0)) T T) (lam (t v) v))` and make `use`'s
  scrutinee `(idt Sh s)`. Rewrite the judge's `s6` row text in place, its two lines kept: the
  row names the scrutinee `(idt Sh s)`, and its reason that `ty-of` answers the variable `T`,
  so the binder count leaves `Sh` alone. Run Phase 122 on the promoted compiler: green, `s6` 7
  promoted and refused under `MC`.
- **Size:** S, four lines.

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
    `ty-of-case (-> SigV (List (Maybe Core)) Core (List CArm) (Maybe Core) (Maybe Core))`,
    `ty-of-arms` and `hd-arms`, beside `ty-of`'s.
  - `:499`, before `(_ none)`: `((c-prim nm) (sv-prim s nm))`,
    `((c-let q n v b) (ty-of s (cons (ty-of s ctx v) ctx) b))` and
    `((c-case sc arms df) (ty-of-case s ctx sc arms df))`. A `c-app` of a primitive then peels
    through the existing arm at `:496-498`.
  - appended after `E322`'s block: `sv-prim`, `assoc-core` over `prims`; `ty-of-case`, which
    computes `(arm-dn s ctx sc arms)` once and calls `ty-of-arms`; `ty-of-arms`, which walks
    the arms in order and answers the first `(ty-of s (arm-ctx (sv-ctors s) rdn c (slen vs) ctx) body)`
    that is `some`, and with none left, `ty-of` of the default, or none without one. ⚑ The
    block follows `E322`'s last def, `arm-dn` (`:1541-1546`), and no line of it spells a
    Phase 122 needle: `rdn` goes to `arm-ctx` as is, never through `(case rdn` (§2).
  - `arm-head-dn` gains `((c-case sc arms df) …)`, an in-place edit that keeps its line
    count: it calls `hd-arms`, appended with `ty-of-arms`, which takes the same walk over the
    arms under the same contexts and answers the first arm body `arm-head-dn` names, else the
    default's. Its `c-con` and `let` steps are unchanged.
- **Size:** M, about 45 lines across two files.

Step 2 is compiler source and owes the build rule
(`docs/definitions/working-discipline.md:19-53`): `build-new`, test, promote, generations from
the same blob until two consecutive agree, a non-empty check before every `cmp`, a stop at
`C4`. The prediction is `C1 == C2`: the compiler's closure holds no lambda argument under a
non-seal primitive and no shared constructor name (§2), and its newly typed `let` binders are
read at an arrow head, at a tie, or as a capture of a lambda that compiles today with every
capture typed (§2). `C1 != C2` falsifies the design's verdict (design `:197`):
stop and report it as a `revisit` trigger, though a later `C2 == C3` would otherwise read as a
correct build. Before promote, on the candidate:
- Phase 122 green, which re-runs `E322`'s four mutants on this tree.
- Phase 126 green. Step 3 is written before this promote, and Steps 2 and 3 land as one
  commit, since Phase 126 reads red on any compiler without this element.
- every Step 0 root and fixture compiled again and compared: the 113 roots byte-identical or
  identical in their refusal, and any that moves is a stop and a `revisit` trigger on the
  design's verdict. A3 and `r12` are compared and reported; if their bytes move while Phases
  74 and 73 still read their verdicts, the commit message records it, and a changed verdict
  is a stop. `n_unsaturated` must keep Phase 60's pinned text
  (`prog/gate-seal.chiral:174`); any other refusal, or a compile, is a stop and a `revisit`
  trigger. R8 and R9 are refused at load either way.
- `prose-lint`'s two hash cells in `tools/test/samples/e39/corpus.tsv` re-recorded by Phase 58
  from the candidate, so Phase 58 holds at the promote; the diff touches those cells alone.

### Step 3: the gate
- **Target:** `tools/test/samples/le62/` (new), `tools/test/ty-of-kernel.sh` (new),
  `tools/test/run-tests.sh` (one line).
- **Change:**
  - ⚑ `ty-unit.prog` writes each primitive's arrow as a `Term` with `E260`'s fifth slot,
    `(t-pi (qw) (seat (t-row false nil nil)) dom cod (qw))` for an unmarked arrow
    (`lib/surface/syntax.chiral:25`, `lib/module/loader.chiral:484-496`), and bit D's arrow
    arrives as a six-field `c-pi` whose mark is 2 (`lib/surface/surface.chiral:61`).
  - compiled fixtures: `s8` and `s9` from `le62p/`; `s8c` and `pid` from `le62x/audit/`;
    `t3`, `q4` and `q4n` from `le60b/p/`; `pl`, `pa` and `lc` from `e327s/probes/`.
  - `ty-unit.prog`, importing `module/loader` (`empty-sig` `:808`, `sig-add-data` `:95`,
    `sig-add-prim` `:98`) and `lowering/upper/closconv-driver`. It loads data `D` (`dk`),
    `Two` (`t1`, `t2`), `Bx` (`(bx (v Two))`) and `Unit`, and primitives `p : (-> I64 D)` and
    `q : (-> (-> I64 I64) I64)`, takes `build-sigv`, and with `ctx` holding `D` at index 0
    and `Two` at 1 checks seven readings, each adding its bit to the exit code when it fails:
    P 1, `ty-of` of `(c-app (c-prim "p") (c-global "z"))` is `D`; D 2, `callee-doms` of
    `(c-prim "q")` at 1 answers one `some` arrow; K 4, a case on `unit` whose arm body is
    `(c-var 0)` is `D`; L 8, a case on `(c-var 1)` with `t1` to `(c-var 0)` and `t2` to
    `(c-con "D" "dk" nil)` is `D`; F 16, the same with the two bodies swapped is `D`; A 32, a
    case on `(c-con "Bx" "bx" ((c-var 1)))` whose arm `bx` binds `v` and answers `(c-var 0)` is
    `Two`; E 64, `(c-let 1 "t" (c-var 1) (c-var 0))` is `Two`. Exit 0 when all hold. A and E
    read `Two` where the outer index 0 holds `D`, so an arm body read without the arm's
    context, or a `let` body read without the pushed value, answers `D` and fails its bit.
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
  ⚑ Measured on `9a34400c` (§7): those five refused with `extern does not lower: higher-order
  application`, `t3` 7, `q4` 124, `pl`, `pa` and `lc` as §2 reads them.
  `ty-unit.prog` on HEAD's library is predicted to read 127, every bit failing: today's
  `ty-of` answers none for a `c-prim`, a `c-case` and a `c-let`. It is unwritten, so Step 3
  records the reading.
- **Expected:**

| row | promoted | MK | MP | ML | MF | MA | ME |
|---|---|---|---|---|---|---|---|
| `s8` | 7 | refused | | | | | |
| `s9` | 7 | refused | | | | | |
| `s8c` | 7 | refused | | | | | |
| `pid` | refused | refused | | | | | |
| `t3` | 7 | 7 | | | | | |
| `q4` | 124, or 7 once `E325` has landed (`LE60` design `:203`) | the same | | | | | |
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
  `C1 == C2`, every Phase 7 root compiles to the bytes or refusal Step 0 recorded,
  `n_unsaturated` keeps Phase 60's text, and `prose-lint`'s corpus row holds new hash cells with its verdict and observation unchanged.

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

## 6. SPEC audit, 2026-11-18

`pipeline-audit` at SPEC level, on `c1159d80`; `closconv.chiral`, `closconv-driver.chiral`,
`kernel.chiral` and `bin/chirality-bin` are unchanged since `b20bc89e`. Every count below went
through `tools/contain/contain.sh -m 1024 -t 600`, one at a time, peak 73 MB. No compiler
was built or run.

**Verdict: PASS.** No blocking finding; the FIXes below are applied above.

### The census

The design's 87 and 17 do not reproduce, and §2's 101 and 2 do. The audit parsed the same 922
files with a reader of its own: an extern name by spelling, any binder ignored, a lambda
counted when it is a direct argument of an application headed by one. It finds 105 sites:
`seal` 72, `seal-arr` 22, `seal-bytes` 4, `seal-harr` 3, `seal-bld2` 1, `with-bbuf` 1, and
two under `f`, the binding pair in `p1a-08-letbound-lam.prog:5` and the let-bound `f` in
`e258/n_unsaturated.prog:6`. Spelling alone gives the seal family 101, so the design's 61
and 19 undercount the family, and its 17 holds 14 seal sites, the binding pair and the two
fixtures. That reader is not archived: the audit writes only this file.

The census script leaves the seal family out of its partial-application count
(`census-lamprim.py`, `walk3` and `walk4`, `h not in SEAL`), on the ground that `seal-erase`
erases every seal site. It erases every saturated one. The audit counted seal-family
applications short of their arity (`seal` 3, `seal-arr` 4, `seal-bytes` 3, `seal-harr` 3,
`lib/memory/seal.chiral:18`, `lib/memory/buf.chiral:67-69`) and found one, Phase 60 row N,
whose pinned refusal text now sits behind a typed arrow head and a typed lambda argument.

### A3

A3's `ok` cases on `(seal-bld2 …)` with a lambda argument (`e277/mods/e277-a3.chiral:26-27`),
so this element types both its scrutinee and its lambda's binders, and `compile-main` never
calls `ok` (`e277/a3_t8.chiral`). Its bytes may change: Phase 74 reads A3's verdict alone
(`tools/test/dep-seat.sh:61-65`). Step 2 compares and reports the bytes, records a move
in the commit message, and stops on a changed verdict. That holds.

### The `MC` witness

`s6` is archived in its `let` form (`le42/s6.chiral`); `E322` writes it as a nested case,
which this element types. Under the re-point, `ty-of` of `(idt Sh s)` peels `idt`'s type by
the spine and answers the variable `T` (`closconv.chiral:477-484`), or, with the type argument
erased first, an arrow over `T`; neither is a `c-tcon`, so `arm-head-dn` answers none and its
new `c-case` step never runs. `MC` keeps `Sh`'s one-field `sp-ok` and `SockPairR`'s two-field
one (`lib/ports/sock.port:38-40`) and refuses; the count keeps `Sh`'s alone and the row exits
7; MN ignores the tiebreak and MT drops it, so both read as on `E322`'s table. The witness
holds whichever of `E325` and this element lands first.

### Phase 126

`run-tests.sh` at HEAD tops out at 100, and the working tree's one unlanded line takes 46.
Phase 120 to 125 are claimed by the `E320` to `E326` SPECs, and only this SPEC names 126,
across `docs/`, `records/`, `tools/` and `MAP.md`.

### FIXes applied

- §2: `glist->tys` is `closconv-driver.chiral:71`, `:73`; `:83` and `:86` are
  `d-ctors->cmap` and `d-cmap-append`.
- §2, the census rows: the audit's re-count; `n_unsaturated` named, with its pinned text and
  the route it takes; the capture reader `captys-ok` (`closconv.chiral:657-669`, `:708`,
  `:1210`) added to the readers of a variable's type, with the bound that keeps it off every
  root that compiles today; let binders bound to a primitive's application named.
- Steps 0 and 2: `n_unsaturated` joins the before and after compare, and a changed text is a
  stop; Done when carries it.
- Step 2: `arm-head-dn`'s `c-case` step walks the arms through a helper defined below it, so
  `hd-arms` joins the declares on `:489`, as `E322`'s audit made `arm-dn`'s declare.
- Steps 2 and 3: Phase 126 reads red on any compiler without this element and Step 2's promote
  requires it green, so the two land as one commit.
- Step 3: bits A and E read `Two` where the outer index 0 holds `D`; as written, a body read
  under the outer context answered `D` and passed with no arm context and no `let` push.
- §4: `q4`'s cell names its reading, 124 or 7 after `E325`, where it read "as on `E322`'s
  head", which no run of Phase 126 can compare against; `ty-unit`'s 127 is a prediction.

### Checked and holding

`closconv.chiral:418`, `:434-438`, `:470-474`, `:477-484`, `:489-499`, `:512-516`, `:657-669`,
`:718-727`, `:742-743`, `:791-800`, `:820`, `:846-855`, `:884`, `:905`, `:1250-1262`,
`:1303-1312`, 1475 lines; `closconv-driver.chiral:71-73`, `:94`; `kernel.chiral:249`,
`:1106-1110`, `:1650-1662`, `:1672-1701`; `compile-front.chiral:115`, `:160`, `:320`, `:346`,
`:518-520`; `seal-erase.chiral:80-120`, `:92-96`; `loader.chiral:95`, `:98`, `:808`;
`run-tests.sh:184-185`, 113 roots; `corpus.tsv:37`; `records/findings.md:152`, `:161`, `:172`;
arc `:245`; `E322` SPEC `:62`, `:66`, `:68`, `:106`, `:110-113`, `:134-137`, `:147-152`,
`:178-179`, `:193-196`, `:211-224`; `LE60` design `:203-204`; design `:95-107`, `:113-118`,
`:124-150`, `:139`, `:188-192`, `:197`, `:202-234`, `:264-290`, `:317-321`. The unit program's
seven bits each fall to their named mutant: MP leaves P and D none, ML reads `t2`'s
constructor body and loses L, MF reads `t1`'s and loses F, MA pushes none for `bx`'s field,
ME drops the `let`. `sv-prim`, `ty-of-case`, `ty-of-arms`, `hd-arms` and `plist->tys` occur
nowhere in `lib`, `prog` or `tools`. Prior art: the design's FD-15, FD-16 and FD-17 cover the
one outside claim, and no source is owed. §5 names no unminted `E#`.

## 7. Revisit against `E322`, 2026-11-18

Trigger: `E322` built at `6fd43edc` (binary `9a34400c`, 2,113,912 B). It took `closconv.chiral`
from 1475 to 1546 lines, every in-place edit at its line count and 71 lines appended
(`:1477-1546`), re-keyed `ctors` to a map in `closconv-driver.chiral:83-94`, and gave
`specialize-singleton.chiral`'s `find-projs-add` a domain test. Re-taken at `a06f6078` with
`E260` (`2409f649`), `E261` (`ac52688e`) and `E314` (`7ca76a97`), which also landed after this
SPEC's audit. Records row LE-14.

**Verdict: AMEND.** Shape A composes with `E322`'s code as landed; details moved, each marked ⚑
above.

### The composition

- `SigV` (`:418`) holds three fields with `ctors` a `Map`; `prims` joins it fourth, one line.
  The `sigv` sites are still six, `:418`, `:434`, `:436`, `:438`, `:905` and
  `closconv-driver.chiral:94`; no other file builds or matches a `SigV`.
- `arm-head-dn` (`:1522-1530`), `arm-dn` (`:1541-1546`, declared `:742`) and `arm-ctx`
  (`:884-888`, declared `:743`, signature `(cm rdn c n ctx)`) are the forms Step 2 calls,
  argument for argument. `arm-head-dn`'s last step reads `ty-of`, so once `ty-of` answers a
  `c-case`, a nested case reaches the tiebreak through that step too, and the new `c-case` step
  adds the arm bodies that are constructors or `let`s over one, as §2 states.
- The recursion `ty-of`, `ty-of-case`, `arm-dn`, `arm-head-dn`, `ty-of` takes a strict subterm
  at each `ty-of` call, the scrutinee or an arm body, so it ends.
- `arm-dn` picks among several survivors only when a constructor name is shared. The compiler's
  closure shares none (`E322` SPEC `:62`), and `E322`'s new import `prelude/map` was already in
  that closure through `compile-back.chiral`, so the `C1 == C2` prediction stands.
- Phase 122's needles each match once at `HEAD` (`(case rdn` at `:886`, MC's in `arm-keep`,
  MT's in `arm-dn`); §2 now bars the appended code from spelling them.

### `E260` in this element's patterns

`t-pi` has a fifth slot and `c-pi` a sixth (`syntax.chiral:25`, `surface.chiral:61`). No form
this SPEC writes in `closconv.chiral` matches a Pi: `peel-n-pi` and `take-doms` already carry
`_` (`:483`, `:510`), and `plist->tys` goes through `term->core`, which maps the slot
(`closconv-driver.chiral:48`). The unit program builds `Term` arrows by hand, so Step 3 now
spells the slot. The seal block is `=>1` (`lib/memory/seal.chiral:18`, `buf.chiral:67-69`);
closconv reads the mark nowhere it decides a route (`:220`), so `n_unsaturated`'s route in §2
holds, and on `9a34400c` it still refuses `compile-main: extern does not lower: prim stays upper`.

### Re-taken at `a06f6078`

Moved, corrected above: `kernel.chiral:249` to `:253`, `:1106-1110` to `:1141-1145`,
`:1650-1662` to `:1685-1697`, `:1672-1701` to `:1707-1736`; `compile-front.chiral:518`, `:520` to
`:527`, `:529` and `:115`, `:160`, `:320`, `:346` to `:116`, `:161`, `:321`, `:347`;
`loader.chiral:808` (`empty-sig`) to `:813`; `s6.chiral` to `s6.prog`. Held:
`closconv.chiral:418`, `:434-438`, `:470-474`, `:477-484`, `:489-499`, `:505-516`, `:657-669`,
`:708`, `:718-727`, `:742-743`, `:791-800`, `:820`, `:846-855`, `:884`, `:905`, `:1210`,
`:1250-1262`, `:1303-1312`; `closconv-driver.chiral:71-73`, `:94`; `loader.chiral:95`, `:98`;
`seal-erase.chiral:80-120`, `:92-96`; `run-tests.sh:184-185`, 113 roots; `corpus.tsv:37`;
`sock.port:38-40`; `gate-seal.chiral:174`; `dep-seat.sh:61-65`; arc `:245`;
`records/findings.md:152`, `:161`, `:172`; every `E322` SPEC line cited, that file changed only
in its front matter. Phase 126 is still named by this SPEC alone; `E328` claims 127.

The census script re-run over 958 files reads the same 103 sites, 101 under the seal family, the
same 2 outside it, the same 7 short applications by closure and the same 1 application headed by
a `let`. Let binders over a case or a `let` read 222, the ten new in `prog/gate-arm-own-type`,
`gate-closure-linear`, `gate-guard-audit` and `gate-test-floor`, judges Phase 7 does not sweep.
Its list of primitives with an arrow domain drops `seal`, `seal-arr`, `seal-bytes` and
`seal-harr`, because the script reads `->` and `=>` alone and `E260` spells their block `=>1`;
their sites are counted as before.

Probes on `9a34400c`, under `tools/contain/contain.sh -m 1024`, one at a time, peak 19 MB: `s8`,
`s9`, `s8c`, `pid`, `q4n` refused `extern does not lower: higher-order application`; `t3` exit 7;
`q4` exit 124 under a 10 s run bound; `pl`, `pa` and `lc` as §2 reads them; A3 `407c5c2b…`,
70,008 B, exit 0; the re-pointed `s6` exit 7. No compiler build, mutant or gate ran.

Prior art: this revisit's question is the live code's composition, and it turned up no outside
claim; the design's FD-15, FD-16 and FD-17 still carry the one there is.
