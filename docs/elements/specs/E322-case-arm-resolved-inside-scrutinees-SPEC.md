---
element: E322
slug: case-arm-resolved-inside-scrutinees
title: **A case arm is resolved inside its scrutinee's own data type above erase**
design: arcs/parts/lowering-and-emit-LE42.md
status: audited
updated: 2026-11-18
---

# E322 SPEC: **A case arm is resolved inside its scrutinee's own data type above erase**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/lowering-and-emit-LE42.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Read at HEAD `13055c97`, `bin/chirality-bin` sha256 prefix `5c559476497caa011f07296f` (the
binary the design's audit ran, last changed at `38f1263f`). Every compile and count below ran
under `tools/contain/contain.sh -m 1024 -t 900`, one at a time, peak 10 to 24 MB.

## 1. Deliverable

- **After this runs:** a program that loads two data types declaring one constructor name
  compiles each case arm against the type the kernel checked its case at: `s2` and `s5`
  (`ports/ports` then `runtime/proc`) exit 7 where today they are refused with `extern does not
  lower: higher-order application`, `s7` exits 3 where today it is refused, and
  `specialize-singleton` takes a global for a singleton's projector only when its declared
  first domain is the singleton's own type.
- **Chosen shape:** Shape B of the design (`docs/arcs/parts/lowering-and-emit-LE42.md:207-229`,
  called at `:240-248`): closconv's `SigV` maps a constructor name to its declaring types and
  their field types; at each `c-case` the arms' survivors under `E294`'s rule
  (`docs/elements/specs/E294-constructor-resolved-through-own-data-SPEC.md:251-262`) are
  narrowed by the scrutinee's head data name, and an arm with no single type pushes exactly as
  many `none` entries as it binds. `find-projs` reads the projector's declared type.
- **Non-goals:** a field on Core's or Term's case (Shapes A1 and A2, rejected at design
  `:249-265`); widening `ty-of` to a primitive's application, a nested case or an inner
  lambda's binder (`LE62`, design `:273`); a refusal text that names the shared constructor
  (design `:274`, requirement 8's open work); the lowering's own constructor resolution
  (`E294`).

**Prior art.** GHC's Core alternative holds the constructor object, `DataAlt DataCon`
(GHCCORE:296, pinned by FD-16 and FD-17), so no stage after the renamer
looks a constructor up by spelling; that is Shape A2, which the design rejected on
`docs/decisions/decision-split-checker.md:51-58`. Type-preserving translation carrying the
type down each phase is FD-15. OCaml's type-directed constructor disambiguation is still
unpinned: `grep -niE 'disambiguat|type-directed' records/findings.md` returns five lines, all
about grammar precedence or translation structure (`:156`, `:177`, `:186`, `:277`, `:2641`).
It stays owed to `research` and decides nothing here, as the design states (`:158-161`).

## 2. What the code forces

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `SigV`, `lib/lowering/upper/closconv.chiral:418`; accessor `sv-ctors` `:437-438` | the ctor field becomes `(Map Str (List (Pair Str (List Core))))` | one constructor `sigv` with three fields on one line; `sv-ctors` is its only reader of the third field, and `build-sigv` (`closconv-driver.chiral:94`) its only constructor in `lib`, `prog` or `tools` (grep for `(sigv`, `sv-ctors`, `build-sigv`) | agrees |
| the map's module | the compiler already imports `prelude/map` (design `:147-149`) | true for the compiler (`compile-back.chiral:19`), and closconv's own closure holds neither `prelude/map` nor `prelude/string` (`str-cmp`, `lib/prelude/string.chiral:91`) | constrains: `closconv.chiral` gains `(import "prelude/map")` and `(import "prelude/string")` on `:25`, after `(import "surface/surface")` on the same line, so no line below moves (`:26` ends in a comment, which would swallow them). The resolver takes every `(import …)` on a line (`bin/chirality-resolve.sh:115-116`, `grep -o`), and the shipped binary at `13055c97` compiles a program with three imports on one line and two declares on another, exit 7 (this audit). Of the 19 roots whose closure loads closconv, 8 lack `prelude/map`; none defines a name that `prelude/map`, `prelude/string`, `prelude/ord` or `prelude/maybe` defines, and no file outside `prelude/map` declares `mtip`, `mnode`, `minr` or `minr-none` |
| `d-datas->ctors`, `closconv-driver.chiral:84-92` | rebuilt as the map in `build-sigv` | a right fold over `sig-datas` into a flat list, newest-loaded type first (`lib/module/loader.chiral:95-96`); `DataDecl`, `Ctor` and `Field` at `lib/surface/data.chiral:32-34` give the type name, constructor names and field types | constrains: each map value lists its types in `sig-datas` order, so the name-alone mutant MN reproduces today's first-match read exactly |
| `ty-of`, `closconv.chiral:490-499` | the tiebreak reads it, plus a `c-con`'s `home` and a `c-let`'s body | `ty-of` answers `c-var`, `c-global`, `c-ann`, `c-app` and nothing else; `c-con`'s `home` is the data name (`lib/surface/surface.chiral:66`; `specialize-singleton.chiral:71` compares it to `dname`) | constrains: a new `arm-head-dn` holds the `c-con` and `c-let` steps; `ty-of` is unchanged, so `LE60`'s reads of it move nowhere |
| `cwalk-struct`'s case, `closconv.chiral:767`; `cwalk-struct-case` `:771-776`; `cwalk-arms` `:861-866`; declares `:734`, `:739`, `:743` | the two `c-case` sites pass the resolved type to the arms | `cwalk-struct` holds `sc` and `ctx` at the case; `cwalk-struct-case` and `cwalk-arms` receive only `ctx` and the arms | constrains: `cwalk-struct-case` and `cwalk-arms` each gain a `(Maybe Str)` parameter, declares widened to match |
| `rw`'s case, `closconv.chiral:1238-1239`; `rw-arms` `:1329-1335`, declare `:1224` | the same | `rw` holds `sc` before rewriting it; `rw-arms` receives `ctx` and the arms | constrains: the type is derived from the unrewritten `sc`; `rw-arms` gains the `(Maybe Str)` parameter |
| `arm-ctx` `:884-888`, `sv-ctor-fields` `:873-878`, `push-nones` `:868-869` | `arm-ctx` pushes the resolved type's fields or `n` `none` entries | today pushes the first match's field count whatever `n` is, and pads only an unknown name | agrees: replaced as the design states; `push-nones` reused |
| `arm-ctx-tl`, `closconv.chiral:1021-1022` | not named | the `$apply` arm's capture context (`arm-rw-ctx`, `:1016-1017`), keyed by capture index; it reads no constructor by name | agrees: untouched |
| `find-projs` / `find-projs-add`, `specialize-singleton.chiral:197-198`, declares `:171-172`; `process-one` `:201`, declare `:175` | `find-projs` passes `ty`; a projector's first domain must be `(t-tcon dname …)` | `find-projs` binds `ty` and drops it; `process-one` holds `dname` in scope; the stored type is a `t-pi q s dom cod` Term | agrees: `find-projs` and `find-projs-add` gain `dname` and `ty`, their declares re-signed in place; `process-one`'s declare holds |
| the image: the compiler's closure shares no constructor name | design `:299-305` | re-run of the design's `census.py` over `prog/compiler.prog`'s closure at HEAD: 64 files, identical to the archived list, 220 types, 642 names, 0 shared; the only data declaration the passes add, `$clo` (`closconv-driver.chiral:258`), is built after `build-sigv`; `lib/lowering/mach/mach.chiral` holds 39 `mach-*` and `lib/memory/alloc.chiral` 5 `alo-*` defs typed `(-> Mach …)` or `(-> Alloc …)`, 44, the audit's count | agrees: every case in the closure resolves to the type it reads today and every projector it admits today stays admitted, so closconv's output on the compiler is unchanged and the BUILD RULE converges at `C1 == C2` |
| the fixtures | design `:288-298`: eight from the archive | `records/probes/session-5ac3cc62-le42.tar.xz` holds `s1`, `s2`, `s2c`, `s4`, `s4l`, `s5` and `s6` in its `let` form; `s6` as fixed (`s6n`, design `:344`), `s7` (`:339`) and the projector unit row are described and unarchived | constrains: step 4 writes `s6`, `s7` and the unit row from the design's text. `s7` as described builds no closure, so the program holds no `$applyn2` dispatcher and `f`'s application stays refused under `E322` too (`LE60`'s re-audit). The fixture adds a closure of `f`'s shape away from the case: `ap : (-> (-> I64 I64 I64) I64)` applies its argument to 7 and 2, and `compile-main` returns `(- (+ (use bb) (ap k1)) 7)`. The older type's `mk` cannot be built in source, since a constructor in source resolves to the newest type declaring it (design `:88`). On the shipped binary at `13055c97` that program is refused naming `use`, `compile-main <- use: extern does not lower: higher-order application`, so `ap k1` lowers and the refusal is the arm's |
| the mutants | four mutant compiler builds (design `:290-291`) | MN, MC and MT change how a compiler treats a fixture, so each is a compiler; MS changes `find-projs`, which the unit row reads from the library it loads, so a mutant compiler would leave the row's reading alone | constrains: MS is the unit program's own blob over the scratch library with MS applied; three mutant compiler builds |
| other gates' needles | not named | no script under `tools/` or program under `prog/` names `arm-ctx`, `sv-ctor-fields`, `sv-ctors`, `build-sigv`, `d-datas->ctors`, `d-ctors->cmap`, `d-cmap-append`, `cwalk-arms`, `cwalk-struct`, `rw-arms`, `push-nones`, `proj-idx`, `find-projs` or `process-one` | agrees |
| the corpus, `tools/test/samples/e39/corpus.tsv` | not named | of its roots one loads the three files: `prose-lint` (each row's root resolved by the archived `closure.py`) | constrains: `prose-lint`'s `blob-sha256` and `elf-sha256` cells are re-recorded; its verdict and observation stay |
| the phase number | design: one `run_phase` line | `tools/test/run-tests.sh` holds phases up to 100; SPECs and designs claim 101 to 121; nothing in the tree names 122 | constrains: Phase 122 |
| line citations into the edited ranges | not named | 81 files under `docs`, `records`, `lib` and `MAP.md` cite lines in the ranges this element edits | constrains: new defs go at the end of each file, the two imports share `:25`, the new declares share the declare lines they sit beside, and every in-place edit keeps its line count, so no cited line in the three files moves |

- **Constraints carried into §3:** two imports on `closconv.chiral:25`; map values in `sig-datas`
  order; `arm-head-dn` beside `ty-of` without editing it; a `(Maybe Str)` parameter through
  `cwalk-struct-case`, `cwalk-arms` and `rw-arms`; three mutant compilers plus one mutant unit
  program; the fixtures `s6`, `s7` and the unit row written new; Phase 122; the `prose-lint`
  corpus cells; new defs appended.
- **Refusals:** none.

**Order against siblings.** Strict order with none; each lands on HEAD under the build rule,
and whichever lands second re-reads the lines it edits at its own step 0.

| sibling | shared | its lines | this SPEC's lines |
|---|---|---|---|
| `E294` (audited, unbuilt) | the rule only, reused and recoded (design `:276`); `closconv-driver.chiral`; `corpus.tsv`'s `prose-lint` row; `run-tests.sh` | the comment at `closconv-driver.chiral:129` (E294 SPEC `:216`); one `run_phase` line. Its SPEC names this element's two reads as residue it leaves (`:71`, `:370`) | `closconv-driver.chiral:83-94`; one `run_phase` line |
| `E316` (audited, blocks on `E310`) | `specialize-singleton.chiral`; `corpus.tsv`'s `prose-lint` row; `run-tests.sh` | `:1-15`, `:148-158`, `:187-188`, `:206`, `:229-232` and an appended block; `specialize-singletons` comes to return `SpR` (E316 SPEC `:117-131`) | `:171-172`, `:197-198`, `:201`, each in place, so no line `E316` cites moves; disjoint from `E316`'s. `process-one` keeps its type, so `E316`'s `sp-run`, which calls `accumulate` as `specialize-singletons` does today, reads it unchanged. The unit row calls `find-projs` and never the pass's entry, so `E316`'s change of return type leaves the row alone |
| `E310` (audited, unbuilt) | `closconv.chiral`, `closconv-driver.chiral`, `specialize-singleton.chiral`, `corpus.tsv`, `run-tests.sh` | `closconv.chiral:1112`, `:1350-1351`, `:1440`, `:1475`; `closconv-driver.chiral:243`, `:249`, `:258`; `specialize-singleton.chiral:16`, `:195` (E310 SPEC `:152-158`) | disjoint; `E310`'s import near `specialize-singleton.chiral:16` moves `:197-201` down one line, and this element's appended defs land after `closconv.chiral:1475` |

`LE60` (design `:277`) waits on this element; `LE62` owns the untyped scrutinee forms.

**The field count between `E294` and `LE60`.** `E294`'s recovery filter must count a
constructor's declared fields, the length of its `qs`, and never its kept `ftys`, in
whichever of `LE60` and `E294` lands second (`LE60`'s re-audit); an arm binds one binder per
declared field (`kernel.chiral:1644-1645`), erased ones included. That edit belongs to those two
elements and this one makes none of it. This element's own count already reads declared fields:
`d-fields->core` keeps every `Field` whatever its quantity (`closconv-driver.chiral:80-82`), and
`d-cmap-add` keeps that list.

## 3. Change plan (ordered, commit-sized)

### Step 0: preconditions, no commit
- **Target:** none in the tree.
- **Change:** record HEAD and whether `E294`, `E310` or `E316` has landed; if one has, re-read
  every line §2 cites in the files it shares. Then confirm `s6`'s nested case reaches closconv
  as a `c-case` scrutinee: a scratch probe front-loads `s6` as `prog/e186-capture-fields.prog`
  does and prints `use`'s body with `pp-term` (`lib/surface/pretty.chiral:300`) from the `Sig`
  handed to `closconv-sig-x`; `term->core` copies `t-case` field for field
  (`closconv-driver.chiral:59`, `:62`), so the Term's shape is closconv's. Should the scrutinee arrive
  as anything other than a case, stop: MC would pass `s6` and the gate loses its witness.
- **Size:** S.

### Step 1: the carrier
- **Target:** `lib/lowering/upper/closconv.chiral` (`:25-26`, `:418`, `:437-438`) and
  `lib/lowering/upper/closconv-driver.chiral` (`:83-94`).
- **Change:** `closconv.chiral` imports `prelude/map` and `prelude/string` on `:25`, after the existing import on that line. `SigV`'s third field
  becomes `(ctors (Map Str (List (Pair Str (List Core)))))`, still one line; `sv-ctors`' type
  follows. In the driver, `d-ctors->cmap`, `d-cmap-append` and `d-datas->ctors` give way to
  `d-cmap-add` (one data declaration's constructors, each consed as `(pair dn fields)` onto the
  name's existing list) and `d-datas->cmap`, a right fold from `(m-empty …)` so each value
  lists its types in `sig-datas` order; `build-sigv` calls it. Lookups use
  `(m-lookup Str (List (Pair Str (List Core))) str-cmp …)`, as `compile-back.chiral:127-129`
  does. This step leaves the tree compiling only together with step 2, so the two land as one
  build.
- **Size:** S, about 14 lines.

### Step 2: the arm typing
- **Target:** `lib/lowering/upper/closconv.chiral`: the declares `:734`, `:739`, `:742-743`, `:1224`;
  `cwalk-struct` `:767`; `cwalk-struct-case` `:771-776`; `cwalk-arms` `:861-866`;
  `sv-ctor-fields` `:873-878`; `arm-ctx` `:884-888`; `rw` `:1238-1239`; `rw-arms`
  `:1224`, `:1329-1335`; new defs appended after the file's last line.
- **Change:**
  - `sv-arm-fields cm dn c`: the fields of `c` under type `dn`, or `none`. Replaces
    `sv-ctor-fields`.
  - `arm-keep cm ts arm`: the names in `ts` whose entry for the arm's constructor has exactly
    `(slen vs)` fields. `arm-survivors cm arms`: the first arm's types at its count, then
    `arm-keep` over the rest; `nil` for no arms.
  - `arm-head-dn sig ctx sc`: `(c-con h …)` gives `some h`; `(c-let q n v b)` recurses on `b`
    under `(cons (ty-of sig ctx v) ctx)`, the context `cwalk-struct` and `rw` already push for a
    let body; otherwise `ty-of sig ctx sc` when it is `(some (c-tcon nm …))` gives `some nm`;
    anything else `none`.
  - `arm-dn sig ctx sc arms`: `arm-head-dn`'s name when it is among the survivors; else the
    single survivor; else `none`. A head name outside the survivors is dropped, as design
    `:346-357` argues.
  - `arm-ctx cm rdn c n ctx`: with `some d` and `sv-arm-fields` answering, `rev-onto-some` of
    the fields; every other path `push-nones n ctx`. The count always equals `n`, since the
    survivors were filtered by it.
  - `cwalk-struct`'s `c-case` arm computes `(arm-dn sig ctx sc arms)` and passes it through
    `cwalk-struct-case` to `cwalk-arms`; `rw`'s `c-case` arm computes it from the unrewritten
    `sc` and passes it to `rw-arms`. Both call `arm-ctx (sv-ctors sig) rdn c (slen vs) ctx`.
  - Declares. A def that a line above it calls is declared first, as the block at `:732-743`
    does. `arm-ctx` (`:884`) calls the appended `sv-arm-fields`, and `cwalk-struct` (`:767`)
    and `rw` (`:1238`) call the appended `arm-dn`, so `:742` becomes `sv-arm-fields`' declare
    with `arm-dn`'s on the same line; `:743` re-signs `arm-ctx` with the map and the
    `(Maybe Str)`; `:734`, `:739` and `:1224` gain the `(Maybe Str)`. The other appended defs
    are defined before their callers in the appended block. No line moves.
- **Size:** M, about 40 lines.

### Step 3: the projector match
- **Target:** `lib/lowering/upper/specialize-singleton.chiral`, `find-projs` and
  `find-projs-add` (`:197-198`, declares `:171-172`), `process-one` (`:201`).
- **Change:** `find-projs gs cname dname` passes `ty` and `dname` to `find-projs-add`, which
  conses a projector only when `proj-idx` answers and `ty` is `(t-pi q s dom cod)` with `dom`
  `(t-tcon tn as)` and `(str-eq tn dname)`. `process-one` passes its `dname`. The declares at
  `:171-172` are re-signed in place: `find-projs` takes a second `Str`, `find-projs-add` a
  `Str` and a `Term` before the body.
- **Size:** S, about 8 lines.

Steps 1 to 3 are one build: `build-new`, the gate, promote, generations from the same blob, a
non-empty check before every `cmp`, a stop at `C4`
(`docs/definitions/working-discipline.md:19-53`). The build's commit carries `prose-lint`'s two
hash cells in `tools/test/samples/e39/corpus.tsv`, recorded by Phase 58 from the candidate
before promote, so Phase 58 holds at the promote; the diff touches those cells alone. The design predicts `C1 == C2`, and §2's
census confirms the premise. `C1 != C2` here falsifies the image claim (design `:299-305`):
stop and report it as a `revisit` trigger on the design, even though a later `C2 == C3` would
otherwise read as a correct build.

### Step 4: the gate
- **Target:** `tools/test/samples/le42/` (new), `tools/test/arm-own-type.sh` (new),
  `tools/test/run-tests.sh` (one line).
- **Change:**
  - fixtures `s1`, `s2`, `s2c`, `s4`, `s4l`, `s5` copied from the archive; `s6` written as the
    archived `s6` with its scrutinee `(case unit (unit s))` (design `:344`); `s7` written from
    design `:339` with the closure §2 adds: `B` then `A`, `k1`, `ap`, `use` casing
    `((mk f) (f 7 2)) (_ 3)`, and `compile-main` returning `(- (+ (use bb) (ap k1)) 7)`, so the
    row exits 3 only when `f`'s application routes through the `$applyn2` that `ap k1` brings.
  - `proj-unit.prog` importing `lowering/upper/specialize-singleton`: a globals list of
    `pd : (-> D (-> I64 I64))`, `pe : (-> E (-> I64 I64))` and `pv : (-> I64 (-> I64 I64))`,
    each the body `(t-lam (t-case (t-var 0) (karm "mk" 1 (t-var 0)) …))`; it calls
    `(find-projs gs "mk" "D")` and exits 0 when the result names `pd` alone, 1 when it names
    `pe`, 2 when it names `pv`, 3 when `pd` is missing. `find-projs`' result is the projector
    list `projs->pm` turns into the rewrite map (`:199`, `:201`), so a name absent there stays
    unrewritten.
  - the front end follows `tools/test/closure-dispatch.sh`: a scratch `lib/` per mutant, the
    needle edits refused unless they match once and change the file (`edit`, `:55-65`), each
    mutant compiler built from `prog/compiler.prog` over its scratch `lib/` by the promoted
    compiler, each fixture compiled and run one at a time. Mutants: MN, `arm-ctx` takes the
    first type declaring `c` and pushes its fields whatever `n`; MC, `arm-keep` drops the
    count test; MT, `arm-dn` treats `arm-head-dn` as `none`; MS, `find-projs-add` drops the
    domain test, compiled into `proj-unit.prog`'s own blob.
  - `run_phase 122 "a case arm resolved inside its scrutinee's own data type (E322)"   arm-own-type.sh`.
- **Size:** M: eight fixtures of five to ten lines, a unit program of about 50, a front end of
  about 90.

## 4. Conformance gate

- **Baseline:** at HEAD, `bin/chirality-bin` as shipped: `s1` 7, `s2` refused
  (`compile-main <- go: extern does not lower: higher-order application`, re-run at `13055c97`),
  `s2c` 7, `s4` 7 (re-run at `13055c97`), `s4l` 7, `s5` refused, `s6` 7, `s7` with its closure
  refused (`compile-main <- use: extern does not lower: higher-order application`, run at
  `13055c97`). `proj-unit.prog` does not compile against HEAD's library, whose `find-projs`
  takes two arguments; MS's reading is HEAD's behavior on it.
- **Expected:**

| row | promoted | MN | MC | MT | MS |
|---|---|---|---|---|---|
| `s1` | 7 | 7 | 7 | 7 | |
| `s2` | 7 | refused | 7 | 7 | |
| `s2c` | 7 | 7 | 7 | 7 | |
| `s4` | 7 | 7 | 7 | refused | |
| `s4l` | 7 | 7 | 7 | refused | |
| `s5` | 7 | refused | 7 | 7 | |
| `s6` | 7 | 7 | refused | 7 | |
| `s7` | 3 | refused | 3 | refused | |
| `proj-unit` | 0 | | | | 1 or 2 |

  The phase reads red unless every promoted cell holds and every mutant breaks at least the
  cells the ledger row names: MN `s2`, `s5`, `s7`; MC `s6`; MT `s4`, `s7`; MS the unit row.
  Mutant cells the table fills beyond those are what the design's reading predicts; a mutant
  meeting its named cells and differing elsewhere is reported, and the phase stays green.
- **Named phase:** Phase 122, `tools/test/arm-own-type.sh`.
- **Mutant:** MN puts back today's first-match, field-count read and refuses `s2`, `s5` and
  `s7`; MC removes the count from the survivor rule and refuses `s6`, whose scrutinee no
  tiebreak types; MT removes the tiebreak and refuses `s4`, `s4l` and `s7`; MS matches a
  projector by constructor name alone and admits `pe`.
- **Done when:** Phase 122 reads green on the promoted compiler with all four mutants red on
  their named rows, the build converged at `C1 == C2`, and `prose-lint`'s corpus row holds new
  hash cells with its verdict and observation unchanged.

## 5. Residue and links

- **Deliberately unbuilt:** typing an arm under a scrutinee `ty-of` does not type (a nested
  case, a primitive's application, an inner lambda's binder), where two survivors leave the
  arm untyped and `s8`, `s9` (design `:340-341`) are refused: `LE62`
  (`docs/arcs/lowering-and-emit-arc.md:703`). A refusal naming the shared constructor:
  requirement 8 (`docs/arcs/lowering-and-emit-arc.md:245`). The preserve-check that would
  catch a misrouted application as a changed value: `enforcement/N6`, `N13`, `N14`
  (`docs/arcs/lowering-and-emit-arc.md:166`). OCaml's type-directed disambiguation, owed to
  `research`. PRB-222's `measured` line and the roster row cite
  `lib/lowering/closconv.chiral:873-888`, whose file is `lib/lowering/upper/closconv.chiral`
  (design `:403-405`); the implementation's close corrects both when it closes PRB-222.
- **Follow-on:** `LE60`, which waits on this element (design `:277`; `s1` joins its gate);
  `LE62`.
- **Related:** [[arcs/parts/lowering-and-emit-LE42]], [[arcs/parts/lowering-and-emit-LE40]]
  (`E294`), [[arcs/parts/lowering-and-emit-LE60]], [[arcs/lowering-and-emit-arc]], `E294`,
  `E310`, `E316`, `E256`, `E300`, PRB-187, PRB-188, PRB-222,
  [[decisions/decision-split-checker]], [[working-discipline]].

## 6. SPEC audit, 2026-11-18

`pipeline-audit` at SPEC level, on `bf673427`; the three library files, `run-tests.sh`,
`corpus.tsv` and `bin/chirality-bin` are unchanged since `13055c97`. Every compile and run below
went through `tools/contain/contain.sh -m 1024 -t 600`, one at a time, peak 8 to 20 MB.

**Verdict: PASS.** No blocking finding; the FIXes below are applied above.

### `s7`'s closure against the tiebreak

Three programs on the shipped binary, each `B` and `A` declaring `mk` at one field, `use`
casing a `B`:

| program | data order | `compile-main` | today |
|---|---|---|---|
| `s7` | `B` then `A` | `(- (+ (use bb) (ap k1)) 7)` | refused, `compile-main <- use: extern does not lower: higher-order application` |
| `c1` | `A` then `B` | the same | exit 3 |
| `c2` | `A` then `B` | `(use bb)` | refused, the same text |

`c1` is `s7` with today's first match landing on `B`: with `f` typed as `B`'s arrow and the
closure present, the arm lowers and the row exits 3. `c2` drops `ap k1` and is refused, so the
closure is what supplies the dispatcher. Both survive the count filter in `s7`, so only the
scrutinee's `(c-tcon B)` puts `s7` on `c1`'s path: MT leaves two survivors and an untyped `f`,
MN takes `A`, the newest, and both are refused; MC keeps both survivors and the tiebreak still
picks `B`, 3. The row discriminates the tiebreak.

### Gate rows against the design

Every promoted cell and every named mutant cell traces to the design's ledger row
(`docs/arcs/parts/lowering-and-emit-LE42.md:287`): MN `s2`, `s5`, `s7`; MC `s6`; MT `s4`,
`s7`; MS the unit row. The table's other cells follow from the counts in design `:84-90` and
`:339`: `s2` and `s5` leave `SockPairR` alone at two fields, so MT and MC hold them at 7; `s4`,
`s4l` and `s6` load `Sh` last, so MN's newest-first read is right on them. MS as a mutant unit
blob in place of a fourth compiler is §2's reported constraint, and the unit row reads
`find-projs`' list where the ledger row speaks of a rewrite, which `projs->pm` derives from it
(`specialize-singleton.chiral:199`, `:201-202`).

### Phase 122 and the siblings

`run-tests.sh` holds phases up to 100, the working tree's unlanded line takes 46, and the only
other text naming 122 is `E323`'s SPEC, which leaves it to this element
(`docs/elements/specs/E323-every-def-lowers-at-types-SPEC.md:106-108`). `E316` edits
`specialize-singleton.chiral:1-15` (same count), removes `:148-158` and `:187-188`, replaces
`:229-232` and appends; it never touches `find-projs`, `find-projs-add`, `process-one` or their
declares, and its step 0 re-reads every line its §2 cites in the file whatever has landed
(E316 SPEC `:103-104`). With this SPEC's edits all in place, no order is forced either way.

### FIXes applied

- §1 prior art: `.planning/sources/GHCCORE.txt:296` was a tier violation; cited as GHCCORE:296
  through FD-16 and FD-17.
- §2: `s7` is design `:339`; `arm-rw-ctx` is `:1016-1017`; `term->core`'s case is
  `closconv-driver.chiral:59`; `m-lookup` is `compile-back.chiral:127-129`; the driver's range
  starts at the declare `:83`; the `E294` row named driver `:23-25`, which this SPEC does not
  edit.
- §2 and step 1: the two imports added as new lines would have moved every line of
  `closconv.chiral` below `:26`, against §2's own line-count constraint; they share `:25`.
- Step 2: `arm-dn` and `sv-arm-fields` are called from lines above where they are appended,
  and the plan declared neither; their declares share `:742`, and `rw-arms`' declare `:1224`
  joins the target.
- Step 3: `find-projs` and `find-projs-add` already have declares at `:171-172`, which the
  plan placed as optional additions beside `:180-188` (lines `E316` removes); they are
  re-signed in place, or the build fails on a declare that disagrees with its def.
- The `prose-lint` corpus cells move from step 4 into the build's commit, so Phase 58 holds at
  the promote.

### Checked and holding

`closconv.chiral:25-26`, `:418`, `:437-438`, `:490-499`, `:734`, `:739`, `:742-743`, `:764-767`,
`:771-776`, `:861-869`, `:873-888`, `:1021-1022`, `:1224`, `:1238-1239`, `:1329-1335`, 1475
lines; `closconv-driver.chiral:80-94`, `:129`, `:243`, `:249`, `:258`;
`specialize-singleton.chiral:16`, `:78-84`, `:99-115`, `:148-158`, `:187-188`, `:195`,
`:197-201`, `:206`, `:229-232`; `data.chiral:32-34`; `loader.chiral:95-96`;
`surface.chiral:66`, with `resolve` giving a bare data name `c-tcon` and `I64` a `c-primty`;
`string.chiral:91`; `compile-back.chiral:19`; `kernel.chiral:1644-1645`; `pretty.chiral:300`;
`closure-dispatch.sh:55-65`; `working-discipline.md:19-53`; arc `:166`, `:245`, `:703`; `E294`
SPEC `:71`, `:216`, `:251-262`, `:370`; `E310` SPEC `:152-158`; `E316` SPEC `:117-131`; design
`:88`, `:147-149`, `:158-161`, `:207-229`, `:240-277`, `:288-305`, `:340-357`, `:403-405`;
`records/findings.md` `:156`, `:177`, `:186`, `:277`, `:2641`. The archive holds `s1`, `s2`,
`s2c`, `s4`, `s4l`, `s5`, `s6` and the census scripts. The five new closconv names and the two
new driver names occur nowhere else in `lib`, `prog`, `tools` or the SPECs. §5 names no
unminted `E#`.
