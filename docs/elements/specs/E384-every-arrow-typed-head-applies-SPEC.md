---
element: E384
slug: every-arrow-typed-head-applies
title: **Every arrow-typed head applies through a dispatcher**
design: arcs/parts/lowering-and-emit-LE79.md
status: audited
updated: 2026-11-22
---

# E384 SPEC: **Every arrow-typed head applies through a dispatcher**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/lowering-and-emit-LE79.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Read at `dfb88a6d`, 2026-11-22. `git log 5075377b..HEAD -- lib/ prog/compiler.prog`
is empty, so every `lib/` line the design cites stands, and so does the DESIGN
audit's scratch build of pieces 1 and 2 (`records/probes/session-5ac3cc62-le79-audit.tar.xz`;
its `lib/` copy, diffed here against HEAD, is the shape step 2 carries). Phase 57's
files (`prog/gate-closure-dispatch.chiral`, `tools/test/closure-dispatch.sh`,
`tools/test/samples/e256_*.prog`) are unchanged since `5075377b` as well. The working
tree holds other lanes' uncommitted files; none is cited, and `run-tests.sh` is read
as `git show HEAD:`. The SPEC audit re-read every cite at `c8335ebc`, and
`git log dfb88a6d..c8335ebc -- lib/ prog/ tools/test/` is empty. MEASURED below names a run of this SPEC, each through
`tools/contain/contain.sh`, one at a time, under the session scratchpad's `e384-spec/`.

## 1. Deliverable

- **After this runs:** closure conversion's `M` is the larger of the largest kept
  family arity and the largest arity at which `collect` sees an arrow-typed head
  applied, and `closconv-sig-x` synthesizes `lbl-clo` and `$applyn1..M` whenever
  `M >= 1`, with no kept family `lbl-clo` holding no constructor; an annotation over
  an applied head atom is stripped where `collect` reads the head, where
  `rw-app-disp` dispatches it and where `expr-app` lowers it. So a def applying an
  arrow parameter lowers in a program that builds no closure of it and at an arity
  above every closure's, and Phase 57's R18 (`e256_above_max`) runs to exit 4.
- **Chosen shape:** Shape A with sub-decision A1 (a), `M` from the arity applied
  (`lowering-and-emit-LE79.md:381-385`, decisions 1 to 7 at `:387-395`). Not
  re-argued.
- **What lands, by file:**
  - `lib/lowering/upper/closconv.chiral`: `st-add-ho` records the applied arity;
    `u-akey`'s declaration moves above it; `app-head-x` and `head-ty`; the strip in
    `cwalk-app-head` and `rw-app-disp`; the `CState` comment.
  - `lib/lowering/upper/closconv-driver.chiral`: `u-maxho`; `synth-fams` seeded with
    the applied arity; `closconv-sig-x`'s untouched arm narrowed to no kept family
    and no applied arity; the header and the driver comment.
  - `lib/lowering/upper/lower.chiral`: `expr-app` reads the head through
    `strip-ann`.
  - `prog/e384-skips.prog` (new): the skip-list probe.
  - `tools/test/samples/e384_list.prog`, `e384_map.prog`, `e384_ann_var.prog`,
    `e384_ann_global.prog`, `e384_ann_above.prog` (new).
  - `prog/gate-closure-dispatch.chiral`, `tools/test/closure-dispatch.sh`: R18
    re-pinned, rows R30 to R35, mutants M16 to M19, every pin re-measured.
  - `records/lowering-and-emit.md`: one row appended, the census re-run.
- **Non-goals:**
  - C6b, an arm reading a dispatcher argument (`E395`, `lowering-and-emit/LE83`).
  - `voc-draw`, a lambda chain under an annotation, and the over-application of a
    global (`E390`, `lowering-and-emit/LE81`).
  - A head whose type `ty-of` cannot read (`E327`, `lowering-and-emit/LE62`).
  - `c9`, a lambda-headed redex that `seal-erase` leaves (design §2; residue below).
  - An annotation around a partial application at a head,
    `((the T (g 1)) 2)`: §2 row 6 states why the strip stops at an atom.
  - The armless `$applyn1`'s tail: lowered as today's no-default case
    (decision 4); `E371` makes a fault reaching it trap.
  - Any kernel re-check of closure conversion's output (decision 6).

## 2. What the code forces

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `collect`'s record of the applied arity (`closconv.chiral:791-800`, `:636-638`) | a field on `CState`, or `st-add-ho` taking `n` (`lowering-and-emit-LE79.md:454-457`) | `ho` is written only by `st-add-ho` and read by nobody: `closconv-sig-x` binds it and never uses it (`closconv-driver.chiral:320`), and `grep` finds no other `cstate` destructure in `lib/`, `prog/` or `tools/`. `key-add` dedups by `arrow-key-eq`, the domain count (`closconv.chiral:346-348`, `:607-608`). The audit's scratch build put `(u-akey n)` into `ho` in place of `hty` and kept `st-ensure-fam` on `hty`, reaching C1 == C2 | **constrains**: no new field. `ho` becomes the set of applied arities, each held as `(u-akey n)`; `st-add-ho` takes `n` and adds `(u-akey n)` after `st-ensure-fam st key`, the audit's behaviour in one def where the audit added a second (`st-add-akey`). `u-akey` is declared at `:1218`, after its new use at `:636`, so the declaration moves above `st-add-ho` |
| `M` (`closconv-driver.chiral:237-239`, `:255`) | `u-maxar` seeded with the applied arity (`:457-459`) | `u-maxar` folds families' keys; `ho` holds bare keys | **agrees**, with `u-maxho`, `u-maxar`'s fold over a `(List Core)`, as the audit built it. `synth-fams` takes the seed `ma` and calls `(u-maxar fams ma)`. A program whose applications sit at or under its family arity gets the same `mx`, so its `ka`, its dispatchers and its rewrite are unchanged |
| synthesis with no family (`closconv-driver.chiral:321-331`) | the `nil` arm synthesizes when the applied arity is at least 1 | the arm is a `case` on `keep-fams`; `u-gctors`, `u-cof`, `u-dsk` and `u-ctors` fold to `nil` on no family (`:194-235`); `u-ents 1 mx nil` and `u-globs` build `mx` entries and dispatchers with no arm (`:243-249`, `closconv.chiral:1455-1463`) | **agrees**: one test, no kept family and `ma <= 0`, returns the Sig untouched; everything else runs `synth-fams` over the kept list, empty or not. An all-poisoned program with an applied arrow now synthesizes an empty sum; its poisoned sites still form no constructor (`keep-fams`, `:98-108`) |
| the empty sum downstream (`compile-front.chiral:382-389`, `lower.chiral:403-414`, `:183-191`) | `ctors->n` keeps a constructorless sum; `tail-case` lowers an armless case | `ctors->n` answers `(some nil)`; `tail-case` reads the scrutinee's type first (`case-sty`, `tt-data` arm), which is `lbl-clo` off the dispatcher's stated signature (`closconv-driver.chiral:249`), so the zero-arm case finds its data by name. `$applyn<n>` at `n > 1` is a case with no arm and a default, still over a `tt-data` scrutinee, so `lowering-and-emit/LE89`'s word-typed refusal (`lower.chiral:414`) is not reached | **agrees**; measured by the audit (every C6a cascade cleared, zero-family ELFs emitted, exits unchanged) |
| the strip where `collect` reads the head (`closconv.chiral:791-800`) | `cwalk-app-head` strips the annotation, its type read where `ty-of` reads none (`:298-301`, decision 5) | `app-head` stops at `c-ann` (`:379-380`) and six defs call it (`fob`, `ty-of`, `cwalk-app`, `cwalk-app-head`, `rw-app`, `rw-app-disp`); `ty-of`'s `c-ann` arm already answers the annotation (`:495`). `skip-ann` strips `c-ann` (`:355-357`) | **constrains**: `app-head` stays as it is, since stripping inside it moves `ty-of` and `fob` for every program. A new `app-head-x`, `(skip-ann (app-head t))`, is the scrutinee in `cwalk-app-head` and `rw-app-disp` only, and `head-ty sig ctx h` reads `(ty-of sig ctx (skip-ann h))`, falling back to `(ty-of sig ctx h)`, the annotation, when that is `none`. On an unannotated head both are today's reads |
| the strip at dispatch (`closconv.chiral:1250-1284`) | `rw-app-disp` strips before dispatch | the `c-var` arm's dispatch conses the head as the dispatcher's first argument (`:1259`); the `c-global` arm's fallthroughs rebuild `(cspine (app-head t) rspine)` (`:1270-1283`); Phase 57's mutant M5 needles a whole line at `:1256` (`tools/test/closure-dispatch.sh:140-143`) | **constrains**: the scrutinee is `(app-head-x t)` and the `c-var` arm's type is `head-ty`; the dispatch conses the stripped variable, so no arrow annotation sits over a value retyped to `lbl-clo`; the `c-global` arm's fallthroughs keep `(app-head t)` as written, so an annotated direct call reaches `lower.chiral` annotated and `expr-app`'s strip is load-bearing for it (R32). Line `:1256` is not edited, so M5's needle still matches once |
| an annotation around an application at the head | the design's piece 3 names an annotated head, `((the T g) 0)` (`:280-283`) | `skip-ann (app-head t)` on `((the T (g 1)) 2)` answers `(c-app g 1)`, which no arm of `cwalk-app-head` or `rw-app-disp` matches; `collect` meanwhile walks the head and registers `(g 1)` as a partial-application site (`cwalk-struct`'s `c-ann` arm, `:768`, then `:801-806`), so `rw` turns it into a constructor, and spining through the annotation in `lower.chiral` would meet that constructor at the head | **constrains**: the strip stops at an atom in all three places; `expr-app` reads `(strip-ann head)` after `spine` and `spine` is unchanged. The census holds no such record (design §2, the three records at `n <= M`), so nothing measured is left; residue item 3 |
| `expr-app` (`lower.chiral:328-336`) | `spine` strips an annotated head (`:459`) | `spine` has one caller, `expr-app` (`:329`); `strip-ann` exists (`:215-216`); `expr`'s `lc-ann` arm is transparent (`:305`) | **agrees**, carried as `(case (strip-ann head)`: the same one-token reach as a `spine` edit at the head atom, with `spine` left whole for the reason in the row above |
| the `e364` row (`lowering-and-emit-LE79.md:453`, "as its own root with no skip") | the strip clears `e364`'s `compile-main` | the inventory's output for `tools/test/samples/e364/le73-probe.chiral` reads `LOWER compile-main \| higher-order application` and `LOWER dct-f \| body is not a lambda chain` (the 2026-11-22 inventory's `mod` output). `dct-f` is `(lam (d) …)` at type `(-> Dct (-> I64 I64))`, C5. `compile-main` applies it at two, `((dct-f the-dct) z)`, but `the-dct` is a singleton record of functions and `dct-f` its projector, which `specialize-singletons` rewrites to `inc` before closure conversion (`compile-front.chiral:20`, `specialize-singleton.chiral:2-7`), so `compile-main` calls no `dct-f` | **constrains**: the strip clears `compile-main`'s `higher-order application` record and `compile-main` lowers: on the audit's scratch build of step 2 the probe prints `dct-f`'s own record alone and the root runs to exit 42 (MEASURED by the audit, below). `dct-f`'s record (C5, `E323` and `E390`) stays, so the design's ledger row's "no skip" is not met; its §5 count by cause (`:418-426`) is. R32 is the running proof, exit 42; R33, R34 and R35 are the strip sites' |
| reading the skip list (`lowering-and-emit-LE79.md:453`, "whose judge reads lower-defs' skip list") | a judge reads the skips | a skip is printed only when emission fails (`compile-all.chiral:58-64`, `lowering-and-emit/LE87`, `E388` unbuilt). Phase 57 already compiles one probe per label, resolved over that label's `lib/` and built with `cc` (`closure-dispatch.sh:106`, `:111-126`; `gate-closure-dispatch.chiral:243-261`) | **constrains**: a second probe, `prog/e384-skips.prog`, runs the round `compile-all` runs first, `front-round` then `back-program-x` (`compile-front.chiral:557-558`, `compile-back.chiral:432-450`), and prints each `SkRec` of the round's `br-ok` list. Rounds re-run only when emission fails with a newly named dispatcher arm (`compile-all.chiral:46-53`); an empty sum has no arm, and the map and list fixtures name none (MEASURED, step 1) |
| Phase 57's fixture contract (`closure-dispatch.sh:12-15`) | fixtures beside `e256_*` | "They import only prelude/prelude, prelude/list and ports/stdio, and no mutant edits a module under prelude/ or ports/, so one blob set serves" | **constrains**: `e384_map` imports `prelude/map` (and through it `prelude/ord`, `prelude/maybe`); no mutant edits `prelude/`, so the blob set still serves, and the header sentence becomes "only modules under prelude/ and ports/stdio". `e364` is resolved from `tools/test/samples/e364/le73-probe.chiral`, which imports nothing |
| Phase 57's ids (`gate-closure-dispatch.chiral:157-214`, `:363-380`, `:430`) | rows and mutants added | rows run R1 to R29, mutants M1 to M15, `M0` compares the label string whole (`:446-450`) | **constrains**: R30 to R35 and M16 to M19, `gcd-mut-names` and `M0`'s label extended. `E395`, building after this element on Phase 57 (`lowering-and-emit-LE83.md:381-385`), takes the next ids |
| siblings on the same lines | `E384` builds first among `E390`, `E395`, `E387` (`lowering-and-emit-LE81.md:449-462`, `lowering-and-emit-LE83.md:381-385`) | `E375` (`lowering-and-emit/LE74`, minted, unbuilt) deletes `CState`'s `dsk` (`docs/elements/ledger.md:628`); `E388` (`LE87`) files poison records at `keep-fams` (`docs/elements/ledger.md:641`, `closconv-driver.chiral:99-108`), the call step 2 rebinds as `kept` in `closconv-sig-x`. `E390`'s over-application split rewrites `rw-app-disp`'s `c-global` arm (`lowering-and-emit-LE81.md:335-338`), whose fallthroughs this SPEC keeps annotated, and records each split surplus in `ho` (`:459-460`). `E395` edits `u-tl` (`closconv.chiral:1385-1387`), which no step here touches | **constrains**: step 2's `st-add-ho` destructures `CState` as it stands when it builds, four fields today, three after `E375`. R32, R34 and M19 hold the annotated direct call across `E390`'s rewrite of that arm. One lib-touching build in flight; a build on an older base re-runs on HEAD before it lands |
| the build rule (`docs/definitions/working-discipline.md:19-47`) | C1 == C2 if `compiler.prog`'s `M` is unchanged, else C2 == C3 (`lowering-and-emit-LE79.md:453`) | the audit reached C1 == C2 with pieces 1 and 2; `grep '((the ' lib/ prog/compiler.prog` finds one comment (`compile-back.chiral:258`), so piece 3 meets no site in the compiler | **agrees**: expected C1 == C2; C2 == C3 also reports a correct build, and the stop is `C4` |

- **Constraints carried into §3:**
  - `ho` holds `(u-akey n)`; `st-add-ho` takes `n`; `u-akey` declared above it.
  - `app-head-x` and `head-ty`, two defs; `app-head` untouched.
  - The dispatch conses the stripped variable; the `c-global` fallthroughs keep the
    annotated head; `:1256` untouched.
  - The strip stops at an atom; `spine` unchanged; `expr-app` reads `(strip-ann head)`.
  - R32, R33, R34 and R35 running proofs, one per strip site and one for `e364`.
  - `prog/e384-skips.prog`, one round, the `br-ok` list.
  - Phase 57's header contract widened to `prelude/`; R30 to R35, M16 to M19.
  - `CState`'s field count as it stands at build.
- **Refusals:** none. `status: draft`.

### Measured here

MEASURED, `bin/chirality-bin` (HEAD) and the audit's `c1.bin` (pieces 1 and 2, no
strip), each fixture resolved under `lib:prog`, compiled, and run where it emitted:

| fixture | HEAD | `c1.bin` (pieces 1, 2) | skip probe at HEAD | skip probe over the audit's `lib/` |
|---|---|---|---|---|
| `e384_list` (the audit's `fx2`) | exit 42, 78,207 B | exit 42, 82,303 B | 8 `higher-order application` records (`map-list`, `filter`, `foldl`, `any-list`, `find`, `foldr`, `ms-merge`, `dd-skip`) and 3 cascades (`ms-sort-n`, `list-dedup-adj`, `list-sort`) | `end` alone |
| `e384_map` (`fx1`) | exit 42, 82,303 B | exit 42, 90,495 B | the list's four at 2 (`foldl`, `foldr`, `ms-merge`, `dd-skip`), `m-lookup`, `m-insert`, `m-insert-new`, `m-delete`, `m-fold`, the same 3 cascades | `end` alone |
| `e364` (`le73-probe.chiral`) | refused | not compiled | `dct-f \| extern \| body is not a lambda chain`, `compile-main \| extern \| higher-order application` | the same: the strip is not in the audit's build |
| `e384_ann_var` | refused, `compile-main <- ap: extern does not lower: higher-order application` | the same | `ap \| extern \| higher-order application`, `compile-main \| callee \| ap` | the same |
| `e384_ann_global` | refused, `compile-main: extern does not lower: higher-order application` | the same | `compile-main \| extern \| higher-order application` | the same |
| `part` (design A1, `t1`) | exit 4 | exit 4 | `end` alone | `end` alone |

The fixtures' compiles peaked at 27 MB. The probe resolved to a 744,323 B blob, built
in 1 s to 971,135 B, and ran each fixture at a 285 MB peak. So the probe is built per
row, as R20's is, with no build-once machinery. Pieces 1 and 2 leave both annotated
fixtures refused, so the strip is what R32 to R34 measure; they empty the list and
map records, so R30 and R31 can pin the whole output.

MEASURED by the SPEC audit (`records/probes/session-5ac3cc62-e384-audit.tar.xz`,
scripts, fixtures and logs): step 2 applied as §3 writes it to a copy of `lib/` at
`c8335ebc`, a compiler built from it (rc 0, 602 MB peak), each
mutant M16 to M19 applied to a copy of that copy, and a collect-only revert (MCc:
`cwalk-app-head` back to `app-head` and `ty-of`, `rw-app-disp` kept). The skip probe
was resolved over each copy and built with `bin/chirality-bin`:

| fixture | step 2 compiler | probe, step 2 | M16 | M17 | M18 | M19 | MCc |
|---|---|---|---|---|---|---|---|
| `e384_list` | exit 42 | `end` | records | records | `end` | `end` | `end` |
| `e384_map` | exit 42 | `end` | records | `end` | `end` | `end` | `end` |
| `e364` | exit 42 | `dct-f` alone | `dct-f` alone | `dct-f` alone | `dct-f` alone | `dct-f`, `compile-main \| extern \| higher-order application` | `dct-f` alone |
| `e384_ann_var` | exit 42 | `end` | `end` | `end` | `ap`, `compile-main \| callee \| ap` | `end` | `end` |
| `e384_ann_global` | exit 42 | `end` | `end` | `end` | `end` | `compile-main \| extern \| higher-order application` | `end` |
| `e384_ann_above` | exit 4 | `end` | `ground`, `compile-main \| callee \| ground` | `end` | the same as M16 | `end` | the same as M16 |
| `e256_above_max` | exit 4 | `end` | the same as M16 | `end` | `end` | `end` | `end` |

At HEAD `e384_ann_above` refuses, `compile-main <- ground: extern does not lower:
higher-order application`. MCc leaves every row R30 to R34 green: at `M = 1`,
`e384_ann_var`'s application is covered by its family whether or not `collect` reads
the annotated head, so collect's strip needs a fixture applying above the family
arity, R35. Mutant compilers were not built; each kind 0 red set is read from the
probe column, where a skip on the entry's chain refuses the compile.

### Prior art

- **MLton**, FD-144 (`records/findings.md:4669`): a lambda set's datatype and its
  `apply` case are built over the set, MLTONCC:509-512 and :685-688, with nothing
  treating an empty set apart (design §2). The empty sum here is that case.
- **OCaml**, FD-149 (`records/findings.md:4984`): the `caml_applyN` set is the
  arities application sites use, OCAMLCMMH:2034, plus two always present,
  OCAMLCMMH:2026; which closures exist does not enter it. `u-maxho` is that set's
  maximum.
- **Reynolds**, FD-18 (`records/findings.md:182`): type preservation holds when every
  clause checks at the dispatcher's type, vacuously for no clause.
- **The skip-list probe** reads a shrink-only list as rustc tidy's exemption list does
  (FD-28 §6, `records/findings.md:431`, RUSTTIDYEC:258-262), the form `E367`'s ledger 1
  takes (`docs/elements/specs/E367-lowerings-refusal-profile-SPEC.md:464-475`).
- **The annotation strip.** `grep -n -i 'annotation\|ascription' records/findings.md`
  finds no row on erasing a type ascription at an application head. The strip is the
  identity on meaning, as `lower.chiral:305` already treats `lc-ann`, and no
  conclusion here rests on an outside source. Owed research: none.
- The FD row recording MLton's empty lambda set stays owed to a `research` run
  (design §6 residue); no conclusion here rests on it unpinned.

## 3. Change plan (ordered, commit-sized)

Steps 2 and 3 land in one commit: step 2's binary turns R18 red until step 3
re-pins it, and a ledger 1 payment, if step 0 finds the ledger, lands there too
(step 4). Measure through `tools/contain/contain.sh`, `ulimit -s unlimited`, one
heavy job at a time. The probe build was slice-measured here (1 s, 285 MB peak, §2),
so building it per row under twenty labels is not a heavy step.

### Step 0: preflight
- **Target:** the tree, read only.
- **Change:** confirm `git log dfb88a6d..HEAD -- lib/lowering/upper/ lib/lowering/compile-front.chiral lib/lowering/compile-back.chiral prog/gate-closure-dispatch.chiral tools/test/closure-dispatch.sh`
  is empty, or re-read each `file:line` in §2 that moved. Record which of `E375`,
  `E388`, `E390`, `E395`, `E387`, `E323` and `E371` are built (`docs/elements/ledger.md`).
  Confirm `(def app-head-x`, `(def head-ty`, `(def u-maxho`, `(def e384-` and the ids
  R30 to R35 and M16 to M19 occur nowhere. Run Phase 57 on the promoted binary and
  save its output as the baseline. Record whether `E367`'s ledger 1 exists (a
  `tools/skip-ledger` or a phase naming it, `E388`'s reader).
- **Size:** S, nothing written.

### Step 1: the probe and the fixtures, at the promoted binary
- **Target:** `prog/e384-skips.prog` (new); `tools/test/samples/e384_list.prog`,
  `e384_map.prog`, `e384_ann_var.prog`, `e384_ann_global.prog`, `e384_ann_above.prog` (new).
- **Change:**
  - The probe, about 45 lines with its header: reads a blob on stdin;
    `front-load`, `entry-gate` at `compile-main`, `front-round` at `nil` exclusions,
    `back-program-x`; prints `==E384== <def> | <tag> | <detail>` for each `SkRec` of
    `br-ok`'s list (`skrec-name`, `skwhy-tag`, `skwhy-detail`,
    `lib/lowering/skip-diag.chiral:19-40`), then `==E384== end`; on `fl-err`,
    `fr-err` or `br-err` it prints `==E384== load|entry|front|back <msg>` and no end
    line. It imports nothing under `lowering/compile-emit`, asserts nothing and exits 0.
  - `e384_list.prog`: `prelude/prelude`, `prelude/list`, `(def compile-main (-> I64 I64) (lam (n) (- 42 n)))`,
    the audit's `fx2`. No family (`FAMS 0`).
  - `e384_map.prog`: the same with `prelude/map` imported as well, the audit's
    `fx1`. One family at `M = 1` (`FAMS 1 M 1`), applied above it.
  - `e384_ann_var.prog`, measured as written: `prelude/prelude`,
    `(def inc (-> I64 I64) (lam (x) (+ x 1)))`,
    `(def ap (-> (-> I64 I64) I64 I64) (lam (f x) ((the (-> I64 I64) f) x)))`,
    `(def compile-main (-> I64 I64) (lam (n) (ap inc 41)))`: a family at `M = 1`
    applied at 1 under an annotation.
  - `e384_ann_global.prog`: `prelude/prelude`, `inc` and
    `(def compile-main (-> I64 I64) (lam (n) ((the (-> I64 I64) inc) 41)))`: no
    family (`FAMS 0`, measured in audit), an annotated global head.
  - `e384_ann_above.prog`: `e256_above_max.prog`'s defs with `ground`'s body
    `((the (-> I64 I64 I64) f) 2 3)`: a family at `M = 1` (`FAMS 1 M 1`, as
    `e256_above_max`) applied at 2 under an annotation, so `M` reaches 2 only when
    `collect` reads the stripped head. Measured by the audit (§2).
  - Each fixture's header names its row, as `e256_above_max.prog:1-2` does.
- **Measured at the promoted binary (the baseline each row moves from):** §2's
  table. The probe draft is this, measured as written:

```
(import "prelude/prelude")
(import "lowering/compile-front")
(import "lowering/compile-back")
(import "ports/stdio")
(import "ports/fd")
(def e384-read-go (=> I64 Bytes Bytes)
  (lam (fd acc) (let (chunk (read fd 65536))
    (case (=i (blen chunk) 0) (true acc) (false (e384-read-go fd (bcat acc chunk)))))))
(def e384-say (=> Str Unit) (lam (s) (put (str-cat "==E384== " (str-cat s "\n")))))
(declare e384-recs (=> (List SkRec) Unit))
(def e384-recs (lam (rs) (case rs (nil unit) ((cons s r)
  (let (w (skrec-why s))
    (do (e384-say (str-cat (skrec-name s) (str-cat " | " (str-cat (skwhy-tag w) (str-cat " | " (skwhy-detail w))))))
        (e384-recs r)))))))
(def compile-main (=> I64 I64)
  (lam (n) (let (src (bytes->str (e384-read-go 0 (str->bytes ""))))
    (case (front-load src)
      ((fl-err m) (do (e384-say (str-cat "load " m)) 0))
      ((fl-ok sig0) (case (entry-gate sig0 "compile-main")
        ((fl-err m) (do (e384-say (str-cat "entry " m)) 0))
        ((fl-ok sig) (case (front-round sig "compile-main" nil)
          ((fr-err m) (do (e384-say (str-cat "front " m)) 0))
          ((fr-ok defs datas prims ports dsk)
            (case (back-program-x defs datas prims dsk) ((pair br fails)
              (case br
                ((br-err m) (do (e384-say (str-cat "back " m)) 0))
                ((br-ok fns lits skips) (do (e384-recs skips) (e384-say "end") 0))))))))))))))
```

  The tree's copy adds a header in `prog/e256-closure-dispatch.prog`'s form: what it
  reads, the one round, that it asserts nothing, and Phase 57 rows R30 and R31.
- **Size:** S, about 70 lines, no compiler change (the closure blob is unchanged, as
  `E367`'s steps check: resolve `prog/compiler.prog`'s blob before and after, non-empty,
  `cmp`).

### Step 2: the compiler change
- **Target:** `lib/lowering/upper/closconv.chiral`, `lib/lowering/upper/closconv-driver.chiral`,
  `lib/lowering/upper/lower.chiral`.
- **Change:**
  - `closconv.chiral`:
    - move `(declare u-akey (-> I64 Core))` from `:1218` to just above `st-add-ho`
      (`:636`);
    - `st-add-ho` becomes `(-> CState Core I64 CState)`,
      `(lam (st key n) (case (st-ensure-fam st key) ((cstate fs ho po ds) (cstate fs (key-add ho (u-akey n)) po ds))))`,
      with the field list as `CState` stands at build;
    - `cwalk-app-head`'s saturated call (`:797`) passes `(cc-llen(app-args t nil))`;
    - after `ty-of` (`:500`): `(def app-head-x (-> Core Core) (lam (t) (skip-ann (app-head t))))`
      and `head-ty (-> SigV (List (Maybe Core)) Core (Maybe Core))`, answering
      `(ty-of sig ctx (skip-ann h))` when that is `some`, else `(ty-of sig ctx h)`;
    - `cwalk-app-head` (`:793-794`): scrutinee `(app-head-x t)`, the `c-var` arm's
      type `(head-ty sig ctx (app-head t))`;
    - `rw-app-disp` (`:1252`, `:1254`, `:1259`): scrutinee `(app-head-x t)`, the
      `c-var` arm's type `(head-ty sig ctx (app-head t))`, the dispatch consing
      `(app-head-x t)`; `:1256` and every `c-global` fallthrough unedited;
    - the comment at `CState` (`:574-580`) states that `ho` holds `(u-akey n)` for
      each arity an arrow-typed head is applied at, read by `closconv-sig-x` as the
      applied arity.
  - `closconv-driver.chiral`:
    - `u-maxho (-> (List Core) I64 I64)`, `u-maxar`'s fold over bare keys, beside
      `u-maxar` (`:237-239`);
    - `synth-fams` takes `ma` after `i` and binds `(mx (u-maxar fams ma))` (`:251-255`);
    - `closconv-sig-x` (`:320-331`): binds `(ma (u-maxho ho 0))` and
      `(kept (keep-fams fams pois))`, and tests
      `(case (and (case kept (nil true) (_ false)) (<=i ma 0))`, as the audit wrote
      it: `true` returns `(ccout s nil dsk)` untouched, `false` runs `synth-fams`
      over `kept` with `ma` and `u-dsk` over `kept`;
    - the header (`:1-21`) and the driver comment (`:309-313`): the pass is a no-op
      only for a program with no kept family and no application of an arrow-typed
      head; with no family it installs an empty `lbl-clo` and armless dispatchers.
  - `lower.chiral:329`: `(case (spine core nil) ((pair head args) (case (strip-ann head)`.
- **Size:** M, about 30 lines changed or added in three files. The audit's diff of
  pieces 1 and 2 was 16 lines; piece 3 adds about 8.
- **Build rule:** compiler source. `build-new`, test, promote, nothing replacing
  itself in place; generations from the same blob until two consecutive are
  byte-identical, a non-empty check before every `cmp`, a stop at `C4`
  ([[working-discipline]]). Expected C1 == C2 (§2, last row); C2 == C3 also reports a
  correct build. One lib-touching build in flight; a build on an older base re-runs
  on HEAD before it lands.

### Step 3: Phase 57 extended
- **Target:** `prog/gate-closure-dispatch.chiral`, `tools/test/closure-dispatch.sh`,
  the header lines of `tools/test/samples/e256_above_max.prog`.
- **Change:**
  - **Front end.** The fixture loop (`:97-105`) gains `e384_list e384_map
    e384_ann_var e384_ann_global e384_ann_above`; `e364` is resolved from
    `$FX/e364/le73-probe.chiral` as `fx e364`. The skip probe is resolved over
    `lib/` as `skp base` and, inside `mutant` (`:111-126`), over each mutant's
    scratch `lib/` as `skp <label>`, beside the R20 probe's lines. The header's
    fixture sentence (`:12-15`) widens to modules under `prelude/`. Four mutants
    after M15, each through `m` (one needle, matched once):
    - **M16** (the design's MA, `M` from families alone), `$DRV`:
      `(let (mx (u-maxar fams ma))` to `(let (mx (u-maxar fams 0))`;
    - **M17** (MB, no synthesis without a family), `$DRV`:
      `(and (case kept (nil true) (_ false)) (<=i ma 0))` to
      `(case kept (nil true) (_ false))`;
    - **M18** (MC, the closure-conversion half), `$CLOS`:
      `(def app-head-x (-> Core Core) (lam (t) (skip-ann (app-head t))))` to
      `… (lam (t) (app-head t)))`;
    - **M19** (MC, the lowering half), `lowering/upper/lower.chiral`:
      `(case (strip-ann head)` to `(case head`.
  - **Judge.** Inputs gain `skp <label> <blob>`. `gcd-skp-obs cc ls tmp label fx`
    is `gcd-r20-obs`'s form (`:243-261`): compile the label's skip probe with `cc`,
    run it over the fixture's blob, answer its stdout, or the build or run failure as
    text. `gcd-obs` passes the label it already carries, and passes `cc` as the
    promoted binary, `(gcd-get "cc" ls)`, as the R20 calls do (`:331`, `:344`),
    never the mutant compiler it holds under `gcd-reds-go`: the mutant is in the
    probe's blob, resolved over its `lib/`, and a mutant compiler building the
    971 KB probe would redden R30 and R31 on its own miscompile (M4 and M10 change
    every dispatch). One row kind, 3: the probe's output is `want`, whole.
    `gcd-pass?` (`:223-226`) reads it by `str-eq`, and `gcd-print-row`
    (`:228-238`) prints it as kind 0's `got`/`want` line.
  - **Rows.** R18 re-pinned and six new, each with its law:
    - **R18** `e256_above_max`, kind 0, `exit 4`: `(k1 (-> I64 I64) inc)` applied at
      2 and 3 through `#(applyn:2)`'s default: `k1 inc 2` is `inc`, `inc 3` is 4;
      the dispatchers reach the largest applied arity (this SPEC §1);
    - **R30** `e384_list`, kind 3, `==E384== end\n`: no family, so `M` is the
      applied arity 2 and the dispatchers are built over an empty sum; at HEAD the
      list held 11 records (§2, measured);
    - **R31** `e384_map`, kind 3, `==E384== end\n`: a family at `M = 1` applied at
      2, so `M` is 2; at HEAD 12 records;
    - **R32** `e364`, kind 0, `exit 42`: `g 0` through its annotation as a direct
      call, then `(dct-f the-dct)` specialized to `inc`, and `inc` answers 42;
      `dct-f`'s own C5 record stays and is not read (§2);
    - **R33** `e384_ann_var`, kind 0, `exit 42`: `inc 41` through `#(applyn:1)`, the
      annotation stripped where `rw-app-disp` reads the head (the family covers
      arity 1, so `collect`'s strip does not decide this row);
    - **R34** `e384_ann_global`, kind 0, `exit 42`: `inc 41` as a direct call, the
      annotation stripped where `expr-app` reads the head;
    - **R35** `e384_ann_above`, kind 0, `exit 4`: R18's value through an annotated
      head, `M` raised to 2 by the arity `collect` reads off the stripped head.
  - The header (`:30-50`), `gcd-what`, `gcd-mut-names` and `M0`'s label name the new
    rows and mutants, as do the front end's mutant count (`closure-dispatch.sh:23`,
    "the fifteen mutants") and `e256_above_max.prog`'s header, which reads
    "refused" (`:1`) and becomes the row's new value, exit 4. Every mutant pin, M1
    to M19, is re-measured on step 2's promoted binary and pinned whole, the differences from §4's prediction written
    above `gcd-pinned` as the pins measured on 2026-11-06 are (`:348-362`).
- **Size:** M, about 70 lines in the judge and 25 in the front end.

### Step 4: the census, the record and the ledger
- **Target:** `records/lowering-and-emit.md`. A ledger 1 payment, if one is owed,
  rides the step 2 and 3 commit (below).
- **Change:** re-run the inventory's census (`records/probes/session-5ac3cc62-lowering-inventory.tar.xz`,
  rebuilt on step 2's `lib/`) over the 34 P and 104 M roots carrying a
  `higher-order application` record, one contained job. Append one row at the end of
  `records/lowering-and-emit.md`: the records left, the cascades left, the
  zero-family ELF sizes, and R32's to R35's and the pins' measurement. The census
  probe destructures `CState` (`skip-census.prog:90`, in the archive), so its field
  list is taken as `CState` stands at build, as step 2's `st-add-ho` is.
- **The ledgers.** At `c8335ebc` ledger 1 does not exist: `E367` is `blocked`
  (its SPEC's frontmatter) and `design` (`docs/elements/ledger.md:620`), and no
  `tools/skip-ledger` exists (`E388`'s, `docs/elements/ledger.md:641`). Then nothing
  is paid and the row records the counts the ledger will baseline on. If step 0
  finds it, the payment belongs to the step 2 and 3 commit, the commit that makes
  the defs lower, since its stale rule fails any entry whose skip no longer occurs
  (`E367` SPEC `:464-468`): every entry for a def that now lowers is removed there,
  the C6a direct records and the cascades under them over the roots the ledger
  covers, and C6c's `ground`. A def that still skips under another cause keeps its
  entry with the new cause, never removed and never added: the six `_wip` Voc
  roots' `compile-main` and `use`, now cascades on a C7 literal (`LE82`, `E387`;
  design §5). `e364`'s `compile-main` lowers, so its entry goes; `dct-f`'s stays.
  Ledger 2 moves nowhere: step 2 adds and deletes no skip site, and
  `expr-app`'s edit at `:329` is in place, so the entry at `lower.chiral:336`
  stays at `:336`, its owner this row until `LE79`, `LE83` and `E327` are all built
  (`lowering-and-emit-LE79.md:409-416`).
- **Size:** S.

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]]: build-new, test, promote, generations from the same
> blob until two consecutive agree, a non-empty check before every `cmp`, a stop
> at `C4`. A comment-only edit counts.

## 4. Conformance gate

- **Baseline:** Phase 57 on the promoted binary, R1 to R29 green, M0 to M15 at their
  pins (`prog/gate-closure-dispatch.chiral:363-380`), R18 green on the refusal
  `<- ground: extern does not lower: higher-order application`. §2's tables: the
  probe prints 11 records over `e384_list` and 12 over `e384_map`; `e364` and the
  three annotated fixtures refuse on `higher-order application`. Over the audit's
  `lib/` (pieces 1 and 2) the list and map outputs are `end` alone; on the SPEC
  audit's scratch build of step 2 every new row reads its expected value.
- **Expected:** R18 `exit 4`; R30 to R35 green; R1 to R17 and R19 to R29 green as
  before; M0 lists M1 to M19; each mutant's whole red set equals its re-measured pin.
  The census leaves `higher-order application` records at `c9` and `e256_foldl`'s
  C6b in P, and at `c9` and `voc-draw`'s two in M, `e364`'s `compile-main`
  lowered and `dct-f`'s C5 record left (design §5, `:418-426`; the DESIGN audit
  measured all but `e364`'s, which the SPEC audit's scratch build measured).
  Zero-family roots and roots applying above their family arity emit, stdout and exit unchanged; the 27
  other Phase 57 fixtures emit byte-identical ELFs (the audit's measurement,
  re-read).
- **Named phase:** Phase 57, `run_phase 57 "closure dispatch, one sum (E256)"`
  (`git show HEAD:tools/test/run-tests.sh:413`). No new phase; its title gains
  `E384`.
- **Mutants, each run:**

| mutant | edit | predicted red (pinned as measured) |
|---|---|---|
| M16 (MA) | `M` from families alone | R18, R30, R31, R35 |
| M17 (MB) | no synthesis without a family | R30 alone; R18, R31 and R35 hold families and stay green |
| M18 (MC, closconv) | `app-head-x` back to `app-head` | R33, R35 |
| M19 (MC, lower) | `expr-app` reads the head unstripped | R32, R34 |

  Each prediction is the SPEC audit's probe reading (§2). Every new row is killed by
  at least one mutant: R18 and R31 by M16, R30 by M16 and M17, R32 and R34 by M19,
  R33 by M18, R35 by M16 and M18. M18 leaves R32 and R34 green: with `app-head-x`
  unstripped an annotated global head falls to `rw-app-disp`'s `_` arm, whose `rw`
  leaves `g` and `inc` globals since no site names them (`rw-global`, `gcon-try`'s
  `ckey-g nm 0`, `closconv.chiral:1287-1312`), so `expr-app`'s strip still meets a
  global. M19 leaves R33 and R35 green because the dispatch conses the stripped
  variable. A mutant reverting `collect`'s strip alone (MCc, §2) reddens R35 alone.
  M1 to M15 may move: M9's pin holds R18 on the refusal it now loses (`:354-356`),
  and M4 and M10 change the default `#(applyn:2)` route R18 and R35 now run through.
- **Done when:** Phase 57 on the promoted binary prints every row and M0 to M19
  green with R18 at `exit 4`, the compiler reached two consecutive byte-identical
  generations by `C4`, and the census row is appended.

## 5. Residue and links

- **Deliberately unbuilt:**
  1. C6b, an arm reading its dispatcher's arguments: `E395` (`lowering-and-emit/LE83`).
  2. `voc-draw`'s lambda chain under an annotation, a global applied past its
     lowering arity, and `dct-f`'s short chain (its own record in `e364`): `E390`
     (`lowering-and-emit/LE81`) with `E323` (`lowering-and-emit/LE57`).
  3. An annotation around an application at a head, `((the T (g 1)) 2)`: no root
     carries one and no row holds it. A roster row is owed in
     `lowering-and-emit` (stripping through it means `app-head`, `app-args` and the
     site `collect` registers for the inner partial application agree).
  4. `c9`, a lambda-headed redex `seal-erase` leaves: a roster row is owed in
     `lowering-and-emit`, `LE82` (`E387`) the nearest (design §6 residue).
  5. A head `ty-of` cannot read: `E327` (`lowering-and-emit/LE62`).
  6. The armless dispatcher's tail traps once `E371` is built.
  7. A kernel re-check of closure conversion's output inherits the empty case
     (`closconv-driver.chiral:12-17`, probe v1 of the design); no row holds it.
  8. The FD row recording MLton's empty lambda set: owed to a `research` run.
- **Follow-on:** `E395` re-pins Phase 57 R16, R15, R22, R25, R26 and R27 on this
  element's promoted tree and takes the next row and mutant ids; `E390` adds an
  applied arity per split surplus to `ho` (`lowering-and-emit-LE81.md:459-460`)
  and rewrites the `c-global` arm R32 and R34 pass through, R32's `dct-f` record
  clearing when `dct-f` lowers;
  `E388` (`lowering-and-emit/LE87`) prints every skip, after which the skip probe
  could read the compiler's own lines; `lowering-and-emit/LE70` (`E367`'s re-run)
  binds the ledgers.
- **For the orchestrating session:** the roster row moves `minted` to `specced`
  (`pack.py --no-index` left it); `E367` §6's owner list names `e256_above_max` under
  `:336` with no lowering row (`E367` SPEC `:486-489`), now this one. `E384`'s
  ledger row checks `e364` "as its own root with no skip" (`docs/elements/ledger.md:637`,
  from `lowering-and-emit-LE79.md:453`): with this element built `compile-main`
  lowers and the root runs to 42, but `dct-f`'s own C5 record stays until `E323` or
  `E390` (§2). R32 checks the root's value, and the row's text is the session's to
  narrow.
- **Related:** [[arcs/parts/lowering-and-emit-LE79]], [[arcs/parts/lowering-and-emit-LE81]],
  [[arcs/parts/lowering-and-emit-LE83]], [[arcs/parts/enforcement-N63]],
  [[elements/specs/E256-closure-dispatch-one-closure-sum-SPEC]],
  [[elements/specs/E367-lowerings-refusal-profile-SPEC]], [[banks/erasure]].

⚑ *2026-11-22, from `E323`'s revisit (LE-38): residue 3 is `E323`'s now (R4 widened to every annotated head); the strips stay for heads `seal-erase` places after `E323`, and M18 and M19 re-pin to rows R41 and R40 when `E323` builds.*
