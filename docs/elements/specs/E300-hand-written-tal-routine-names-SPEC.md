---
element: E300
slug: hand-written-tal-routine-names
title: **A hand-written TAL routine names its constructors**
design: arcs/parts/lowering-and-emit-LE41.md
status: audited
updated: 2026-11-09
---

# E300 SPEC: **A hand-written TAL routine names its constructors**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/lowering-and-emit-LE41.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

## 1. Deliverable

- **After this runs:** every constructor `native-lib`, `link-lib` and `buf-lib` build or
  dispatch on is written as `(ti-conn dst dn cn fields)` or `(ti-ncase src dn branches dflt)`
  by type, constructor and field name; `emit-elf-m` resolves the three libraries against
  `E262`'s `known-pins` and four internal declaration texts before the join, so a port
  reordered with its pin moves the routine with it, and a hand library holding a literal
  `ti-con`, `ti-cona` or `ti-tcase`, an unknown name, or a missing or doubled field is
  refused at emit naming the routine.
- **Chosen shape:** Shape A of the design (`docs/arcs/parts/lowering-and-emit-LE41.md` §5,
  *"Chosen: Shape A"*), the questions of its §5 table carried as settled.
- **The pin reader `E309` calls:** `pin-decl (-> (List KPin) Str (Maybe HDecl))` in the
  new module `lib/lowering/tal/hand-resolve.chiral`, with `hdecl-dctors (-> HDecl (List
  DCtor))` projecting a declaration onto `erase`'s `DCtor` list so that `data-class` and
  `dctor-index` apply to it unchanged. `E309`'s `bool-true-tag` (`E309` SPEC `:113-116`) is
  `pin-decl ps "Bool"`, then its checks over `hdecl-dctors`.
- **Non-goals:** the encoder's statement of `true`'s tag (`E309`); a constructor's word made
  by `ti-const`, arithmetic or a syscall at an enum type (design §6, needed and
  unrostered); the test generators' own TIFns (design §5 row 10); any program image (each
  named form resolves to the instruction written today, design §6 *Images*); `E83`'s
  `lin-hand-builds` table (design §5 row 9).

## 2. What the code forces

Read at HEAD `e4c0be04`.

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `lib/lowering/tal/ir.chiral:21-38`, `:45-50` | two arms join `TInstr` and `TCode` | `TInstr` holds fourteen arms ending at `ti-bptr` (`:38`), `TCode` three (`:46-50`) ending at `ti-tcase` (`:48-50`); a branch is `((tag binds) code)` | agrees |
| census of the literal forms | `sys.chiral` 67 `ti-cona`, 151 `ti-tcase`; `bytes.chiral` 1, 5 `ti-con`, 22 | outside comments, `sys.chiral` 67, 0, 151 and `bytes.chiral` 1, 5, 20: `E265` step 1 (`c3c88e3b`) took `nb-bover-t`'s two `Cover`/`Pix` cell cases out. Boxed cases now six, all in `sys.chiral` at `:493`, `:2667`, `:2694`, `:2766`, `:2858`, `:2896`; the seventh constructor case is the `Bool` case in `bytes.chiral`; the remaining 164 dispatch on a compare | agrees, and design §5 row 7 is met: `E265` is built (`docs/elements/ledger.md:518`) and no hand routine builds or cases a transparent type |
| `lib/lowering/tal/erase.chiral:50-56`, `:93-98` | the resolver calls `find-ddata`, `dctor-index` and `data-class` | the three exist with these types; `data-class` reads only the count of each constructor's field list (`:81-91`) | agrees |
| `lib/lowering/tal/ssa.chiral:51-52` | each field's position read by name from the declaration | `(dctor (cn Str) (ftys (List TalTy)))` carries field types and no field names | constrains: the resolver holds names in its own `HCtor` and projects onto `DCtor` for the three lookups, each field as `tt-word` (`ssa.chiral:22`), the one word every cell field occupies; `data-class` reads the count alone |
| `E262`'s leaf, `lib/lowering/tal/known-externs.chiral` | `known-pins (List KPin)` of surface texts | the file does not exist (`E262` is `design`, `docs/elements/ledger.md:515`); `E262` SPEC `:148-150` fixes `(kx-pin (dname Str) (text Str))` and `known-pins` | constrains: step 0 stops until `E262` is built |
| `lib/surface/sexp.chiral:24-26`, `:272` | a pin text is read into constructors and field names | `read-all-str (-> Str AllR)` answers `(a-ok (forms (List Sexp)))` or `a-err`; the module imports `prelude/list` alone (`:9`), and `lib/lowering/compile-front.chiral` and `lib/lowering/upper/closconv.chiral` already import from `surface/` | agrees: `hand-resolve` imports `surface/sexp` |
| the field forms a pin text carries | each field `(fname ty)` | `parse-field-spec` takes a field as `(name ty)` or `(q name ty)` (`lib/surface/parse.chiral:578-587`); `E262`'s pins are the tree's declaration texts with their refinements (`E262` SPEC `:156-157`), so `RecvR` carries `(1 sock Sock)` (`lib/ports/sock.port:23`), `SockPairR` `(1 a Sock)` (`:39`), `Child` `(1 reap Reap)` (`lib/runtime/proc.chiral:64`), and `Reap` `(pid (refine I64 (> 0)))` (`:59`) | constrains: `pin-read` takes a field of either form, the name its second-to-last element; a reader of `(fname ty)` alone answers `none` for `RecvR`, `SockPairR`, `Child` and every other pin holding a multiplicity, and R2 refuses each construction of those types |
| `lib/lowering/compile-emit.chiral:376-394` (`emit-elf-m`) | the resolver runs before the join and `E204`, `E76`, H8 | the image is built at `:379` from the three constants, `pure-lib-offender` reads `(app-tfn native-lib buf-lib)` at `:380`, `ck-tiprog` the image at `:383`; every refusal is a `case` answering `elf-err`; `with-buf-lib` reads `buf-lib`'s names and the object (`:369-372`) | constrains: three resolved values bound ahead of `:379` and every later read of the constants taken from them; `with-buf-lib` takes the resolved `buf-lib` |
| `lib/lowering/mach/emit-core.chiral:46-62`, `:113-129`, `:150-180`, `:448-523` | one refusing arm per exhaustive walker that can meet an unresolved library | `cenv-step`, `res-def-kill` and `emit-instr` match every `TInstr` arm (`ti-cona` at `:51`, `:119`, `:155`), `emit-code` every `TCode` arm (`ti-tcase` at `:493`); `fused-of` and `tail-call-of` end in `_` (`:398-399`, `:445-446`) | agrees: four `halt` arms in the form `:484` uses; the two `_` walkers need none |
| `lib/lowering/compile-emit.chiral:241-250`, `:317-326`, `:353-362` | the same | `xw-code`, `plib-code` and `blib-code` match every `TCode` arm; `xw-instr` and `plib-instr` end in `_ (none)` (`:238`, `:316`) | agrees: three arms; `xw-*` and `blib-*` read the object and `plib-*` reads the resolved libraries, so a named form reaching them is a broken invariant, answered by `halt` |
| `lib/lowering/tal/sys-check.chiral:43-77`, `lib/lowering/tal/sys-linkage.chiral:101-112` | the same | `ck-ti-instr` ends in `_ (sok)` (`:46`); `ck-ti-code` matches every `TCode` arm (`:51-59`) and has two callers through `ck-tiprog`: `emit-elf-m` over the whole image (`compile-emit.chiral:383`) and `checked-sys-lib` over the unresolved `sys-lib` (`sys-linkage.chiral:112`). `checked-sys-lib` has no reader in `lib/`, `prog/` or `tools/` (`compile-emit.chiral:186-188` says so), its comment's one consumer is a Python test (`sys-linkage.chiral:105-107`) and the tree holds no `tests/` directory, and `docs/arcs/syscall-custody-arc.md:79` already rows it as superseded by the whole-image fold | constrains: a walking `ti-ncase` arm would be read only by `checked-sys-lib`, a value nothing consults, so it is a gate that cannot fail. Step 1 deletes `checked-sys-lib` and its comment block and gives `ck-ti-code` a refusing arm, `(sbad "E300: ck-ti-code met ti-ncase unresolved")`; its one remaining caller reads the resolved image, where the arm is a broken invariant answered as an `elf-err` at `:384`. `sys-linkage` keeps its `target-linux` import (`:23`), the route by which `compile-emit` sees `ck-tiprog` |
| `prog/e259-region-buffer.prog:76-87` | design §5 row 10 lists it among the generators outside the rule | `e259-acc-code` matches every `TCode` arm | constrains: one `ti-ncase` arm counting through branches and default, as its `ti-tcase` arm does (`:80-82`) |
| `prog/zero-subject.chiral:96-99`, `prog/e273-i64str-subject.chiral:50-52` | each calls the resolver on `native-lib` and `link-lib` before `emit` | each applies `emit` to `(app-tfn fns (app-tfn native-lib link-lib))` and traces and answers 1 on `asm-dup` | agrees: an `hl-err` is traced and answers 1 the same way |
| `lib/lowering/tal/sys.chiral:1557`, `:1673`, `:1748-1749`, `:2626-2627`, `:2754-2755` | four internal sums | the comments state five producers' cells; `nb-rb-parent` and `nb-run-bounded` answer one shape, so the sums are four | agrees |
| `tools/test/i64-str.sh:46-47`, `:122-124`; `tools/test/run-bounded.sh:162-164`; `tools/test/run-cgroup.sh:239`, `:241-244` | MA's overlay and three needles re-aimed, red sets unchanged | MA splices `tools/test/samples/e273/nb-i64s-today.chiral` into `bytes.chiral`; M4 replaces `nb-rb-cg-t`'s six-field tag-1 cell with a three-field tag-0 cell; ME edits the true arm of `nb-cg-remove-t`'s compare case, MD its false arm | constrains: each re-aimed in the step that rewrites its target, each needle naming the constructor whose literal it replaced (step 4) |
| `tools/test/extern-honesty.sh:223-229`, `tools/test/region-buffer.sh:143` | absent from the design | Phase 37's M2 needles `emit-elf-m`'s `:380` text `(pure-lib-offender (app-tfn native-lib buf-lib) prim2lib-table)`; Phase 61's MB12 needles `with-buf-lib`'s `:370` text `(lam (obj) (case (blib-fns (plib-names buf-lib) obj)`; `region-buffer.sh:58-62` refuses a needle that does not match exactly once | constrains: step 4 rewrites both lines to read the resolved libraries, so both needles are re-aimed in that commit at the new text, each red set unchanged |
| `lib/lowering/tal/sys.chiral:493`, `:2667`, `:2694`, `:2766`, `:2858`, `:2896` against step 2's field types | each internal field's type is its producer's | each bound register traced by script to its first use: `HRbEnd`'s `pid`, `status` fill `Reap`'s `pid`, `code` and `out`, `err` fill `Child`'s `io`, `err` (`:493`, `:2858`, `proc.chiral:59`, `:64`), `se` fills `RunEnd`'s and `SpawnRes`'s `SpawnErr` field; `HRbLoop`'s `out`, `err` fill `hre-ok`'s last two (`:2694`); `HRbOwn`'s `own` is `nb-rb-parent`'s `own` argument and `errno` fills `se-nocgroup`'s (`:2766`); `HRbCg`'s `dir`, `parent`, `leaf` are `nb-cg-remove`'s first three arguments in both arms, `made` meets `op-eqi`, and `hrc-err`'s `path`, `errno` fill `se-nocgroup (path Str) (errno I64)` and `se-cgroup-kept` (`:2667`, `proc.chiral:53-54`) | constrains: `hrc-err`'s `path` is `Str`, the type of the field its reader writes it into; every other type agrees |

- **Constraints carried into §3:** step 0 waits on `E262`; the rewrite, the wiring in
  `emit-elf-m`, the two generators, the overlay and the five needles land in one commit,
  since the literal-form refusal reddens every emit over an unrewritten library and the
  named forms halt every emitter over an unresolved one; `e259-region-buffer` walks a named
  case where the other walkers halt, and `sys-check` refuses one once `checked-sys-lib` is
  gone.
- **Refusals:** none.

## 3. Change plan (ordered, commit-sized)

### Step 0: preconditions and the baseline
- **Target:** none in `lib/` or `prog/`.
- **Change:** stop unless `docs/elements/ledger.md` reads `built` for `E262` and its
  `known-pins` holds `CgKept`, `CgFault` and every type of design §2's first table (design
  §5 row 8). Record whether `E294`, `E298`, `E267`, `E263`, `E266` and `E297` are built;
  each built one changes which lines step 4 rewrites or which walkers step 1 meets. Re-take
  the census by S-expression walk and stop on any count other than §2's. Record, from the
  promoted compiler, the ELF of every corpus root and of the two generators' subjects, and
  the sha256 of `emit` over the three libraries in link order (the baseline of `S0` and
  `S1`). Time one compile of `prog/samples/e126_socketpair_drain.prog`.
- **Size:** 0 lines.

### Step 1: the named arms, and an arm in each walker
- **Target:** `lib/lowering/tal/ir.chiral` `TInstr`, `TCode`; `emit-core.chiral`
  `cenv-step`, `res-def-kill`, `emit-instr`, `emit-code`; `compile-emit.chiral` `xw-code`,
  `plib-code`, `blib-code`; `sys-check.chiral` `ck-ti-code`; `sys-linkage.chiral`
  `checked-sys-lib`; `prog/e259-region-buffer.prog` `e259-acc-code`.
- **Change:** `(ti-conn (dst I64) (dn Str) (cn Str) (fields (List (Pair Str I64))))` after
  `ti-cona`; `(ti-ncase (src I64) (dn Str) (branches (List (Pair (Pair Str (List (Pair Str
  I64))) TCode))) (dflt (Maybe TCode)))` after `ti-tcase`. Each `emit-core` and
  `compile-emit` walker gains `(halt T "E300: <walker> met <arm> unresolved")` at its own
  answer type. `ck-ti-code` gains `((ti-ncase s dn brs dflt) (sbad "E300: ck-ti-code met
  ti-ncase unresolved"))`, and `checked-sys-lib` with its comment block
  (`sys-linkage.chiral:101-112`) is deleted (§2). `e259-acc-code` walks a named case's
  branch codes and default through a sibling over the named branch list. No library uses
  the arms yet.
- **Size:** S, about 25 lines added and 12 removed. Build rule; no image moves.

### Step 2: the internal declarations
- **Target:** `lib/lowering/tal/known-externs.chiral`, new `hand-shapes (List KPin)`.
- **Change:** four `kx-pin` texts, named by no `known-externs` row. Each field's type text is
  the one its consumer reads (`sys.chiral:493`, `:2667`, `:2694`, `:2766`, `:2858`), each
  traced in §2; the resolver reads names and counts alone.

  | text | producer, cased at |
  |---|---|
  | `(data HRbOwn () (hro-ok (own Bytes)) (hro-err (errno I64)))` | `nb-rb-own`, `:2766` |
  | `(data HRbLoop () (hrl-done (out Bytes) (err Bytes)))` | `nb-rb-loop`, `:2694` |
  | `(data HRbCg () (hrc-ok (dir Bytes) (parent Bytes) (leaf Bytes)) (hrc-err (path Str) (errno I64) (dir Bytes) (parent Bytes) (leaf Bytes) (made I64)))` | `nb-rb-cg`, `:2667` |
  | `(data HRbEnd () (hre-ok (pid I64) (status I64) (out Bytes) (err Bytes)) (hre-err (se SpawnErr)))` | `nb-rb-parent` and `nb-run-bounded`, `:493`, `:2858` |
- **Size:** S, about 12 lines. Build rule; nothing reads it yet.

### Step 3: the resolver
- **Target:** `lib/lowering/tal/hand-resolve.chiral`, new, importing `prelude/prelude`,
  `surface/sexp`, `lowering/tal/ir`, `lowering/tal/ssa`, `lowering/tal/erase`,
  `lowering/tal/known-externs`.
- **Change:**
  - `(data HCtor () (hctor (cn Str) (fields (List Str))))`, `(data HDecl () (hdecl (dn Str)
    (ctors (List HCtor))))`, `(data HRes () (hr-ok (fns (List TIFn))) (hr-err (msg Str)))`,
    `(data HEnvR () (he-ok (ds (List HDecl))) (he-err (msg Str)))`, `(data HLibR () (hl-ok
    (native (List TIFn)) (link (List TIFn)) (buf (List TIFn))) (hl-err (msg Str)))`.
  - `pin-read (-> KPin (Maybe HDecl))`: `read-all-str` on the text; exactly one form, `(data
    <dname> (<params>) <ctor>...)`, each constructor `(cn <field>...)` or a bare symbol, each
    field `(fname ty)` or `(q fname ty)` as `parse-field-spec` takes it
    (`parse.chiral:578-587`), the name read from the second-to-last element and the type
    form not read. Any other shape, an atom pin among them, answers `none`.
  - `pin-decl (-> (List KPin) Str (Maybe HDecl))`: the pin whose `dname` is the name, read.
    `E309`'s reader.
  - `hdecl-dctors (-> HDecl (List DCtor))`: each `hctor` as `dctor` with one `tt-word` per
    field.
  - `hand-env (-> (List KPin) (List KPin) HEnvR)`: reads each list once into `HDecl`s,
    skipping a pin that reads `none`, and answers `he-err` on a `dname` present in both
    (R11).
  - `hand-resolve (-> (List HDecl) (List TIFn) HRes)`: walks each `ti-fn`, exhaustive over
    `TInstr` and `TCode` with no `_` arm. `ti-conn`: find the type (absent, R2), the index
    by `dctor-index` (absent, R3), the class by `data-class` (`dc-transparent` or
    `dc-carrier`, R7), every named field present in the constructor (R4), every field of
    the constructor named (R5), none named twice (R6); answers `ti-con dst tag` for
    `dc-enum` and `ti-cona dst tag regs` for `dc-cell`, `regs` in the declaration's field
    order. `ti-ncase`: the same per branch over its binds, `boxed` from the class, branches
    kept in written order, `dflt` resolved. `ti-con`, `ti-cona`, `ti-tcase` refuse (R8,
    R9, R10). Every other arm passes. Each refusal is `hr-err "<routine>: <reason naming
    dn, cn or field>"`.
  - `hand-libs (-> (List KPin) (List KPin) HLibR)`: `hand-env` then `hand-resolve` on
    `native-lib`, `link-lib` and `buf-lib`, answering `hl-ok` of the three resolved lists or
    `hl-err` of the first refusal. This is the one call `emit-elf-m` and the generators make.
- **Size:** M, about 150 lines. Build rule; nothing calls it yet.

### Step 4: the rewrite and the wiring, one commit
- **Target:** `lib/lowering/tal/sys.chiral`, `lib/lowering/tal/bytes.chiral`,
  `lib/lowering/compile-emit.chiral` `emit-elf-m`, `prog/zero-subject.chiral` `zs-elf`,
  `prog/e273-i64str-subject.chiral` `e273-i64str-subject`,
  `tools/test/samples/e273/nb-i64s-today.chiral`, `tools/test/run-bounded.sh` M4,
  `tools/test/run-cgroup.sh` ME and MD, `tools/test/extern-honesty.sh` M2,
  `tools/test/region-buffer.sh` MB12.
- **Change:**
  - A scratch script rewrites each literal form from the census: each `ti-cona` and `ti-con`
    to `ti-conn` with its type from design §2's tables and step 2's, fields named in
    declaration order; each `ti-tcase` to `ti-ncase`, the 164 compare cases as `"Bool"` with
    `"true"` for tag 0 and `"false"` for tag 1, the seven constructor cases by their type.
    The `sys.chiral:918` comment *"true=tag0=ERROR"* becomes the arm's name.
  - `emit-elf-m` cases `(hand-libs known-pins hand-shapes)` first, `hl-err m` answering
    `elf-err (str-cat "E300 hand library REFUSED emit: " m)`, and builds `:379` and `:380`
    from the three resolved lists; `with-buf-lib` takes the resolved `buf-lib` as an
    argument.
  - `zs-elf` and `e273-i64str-subject` call `hand-libs` and link the resolved `native-lib`
    and `link-lib`; their own TIFns pass unresolved.
  - The overlay is rewritten by the same script. M4's needles become `(ti-conn 90 "HRbCg"
    "hrc-err" ...)` to `(ti-conn 90 "HRbCg" "hrc-ok" (cons (pair "dir" 80) (cons (pair
    "parent" 81) (cons (pair "leaf" 82) nil))))`. ME's and MD's contexts read `(pair (pair
    "true" nil) ...` and `(pair (pair "false" nil) ...`. Each resolves to the instruction
    its old needle wrote, so each red set stays as it is. M2's needle becomes the rewritten
    `:380` line and MB12's the rewritten `with-buf-lib` head, each replacement disabling the
    same check over the resolved libraries, so Phase 37's and Phase 61's red sets stay as
    they are.
- **Size:** L, about 440 lines of scripted rewrite and 30 by hand. Build rule. Expected:
  every corpus ELF and both subject ELFs byte-equal to step 0's; a moved byte is a literal
  that was wrong, reported with its site. Emission is untouched, so the rule converges at
  `C1 == C2` (design §6); a `C1 != C2` is reported and the generations run to `C2 == C3`.

### Step 5: the phase
- **Target:** `tools/test/hand-tal.sh`, new; `prog/e300-hand-judge.chiral`, new;
  `tools/test/samples/e300/`, new, holding step 0's `emit` hash for S0 and the scratch
  `ports/sock.port` texts of R0 and R1; `tools/test/run-tests.sh` `run_phase 111`;
  `tools/test/registration.sh` its row.
- **Change:** the judge is a generator importing `hand-resolve`, printing one line per row
  of §4 that it owns; the script builds it with the promoted compiler, compares lines, and
  runs the rows that need `bin/chirality-bin`, each under `tools/contain/contain.sh`
  (inside the suite a nested call execs its command directly, `tools/contain/contain.sh:29-30`).
  Mutants build the judge over a scratch lib with one edit to `hand-resolve.chiral`, the
  pattern of `tools/test/i64-str.sh:46-123`. R1's compiler is built the way
  `tools/test/refine-bits.sh:70-86` builds Phase 109's mutant compilers, its scratch `lib/`
  removed before the next build. A later element that edits a hand library re-records S0's
  hash in the same commit.
- **Size:** M, about 150 lines.

### Step 6: the books
- **Target:** `docs/elements/ledger.md`, `docs/elements/catalog.md`,
  `docs/definitions/status-ledger.md`, the arc roster.
- **Change:** `E300` to `built` with the phase; `E83`'s and `E309`'s rows name `E300` built;
  `docs/arcs/syscall-custody-arc.md:79`'s G1 row and
  `docs/examples/E76-tal-check-chokepoint-port.md:193` name `checked-sys-lib` deleted by
  step 1.
- **Size:** S.

## 4. Conformance gate

- **Baseline:** no phase reads a hand tag; PRB-190's reorder builds the wrong constructor
  (design §2 probe q1-swap, exit 1); the routines' tags agree with their declarations by
  census alone.
- **Expected:** Phase 111 green on these rows.

  | row | what | run by |
  |---|---|---|
  | R0 | PRB-190 verbatim (`records/lenses/problems.md:2629`): `prog/samples/e126_socketpair_drain.prog` blobbed over a scratch root whose `ports/sock.port` swaps `sp-ok` and `sp-err` (design §2 probe q1-swap, exit 1 today against q1-plain's 42), refused at load as `r-fixed-data` naming `SockPairR` (the refusal `E262`'s D7 measures from the program's side, `E262` SPEC `:396-400`); the unswapped blob runs to 42 beside it as the control | `bin/chirality-bin`, contained |
  | R0b | PRB-123 (`records/lenses/problems.md:1729`): design §2 probe q2, a root importing no `ports/` module that declares `(data Mine () (m-a (x I64)) (m-b (y I64) (z I64)))` and `(extern socketpair (=> Unit Mine))` (exit 1 today), refused at load by `E262`'s check, the instance `E262` gates as Q7 and U2 (`E262` SPEC `:402-404`). `E262` owns the refusal; the row stands here because the resolver reads the pin that refusal holds the program to | `bin/chirality-bin`, contained |
  | R1 | a compiler built over a scratch lib with `SockPairR` and its pin reordered alike runs `e126_socketpair_drain` to exit 42 | one compiler build inside the phase, about 634 MB by the measurement of the same build in `E308` SPEC `:290-297`, under the 2048 MB cap when the script runs alone and the suite's cap inside it |
  | R1f | a pin list with `RecvR`'s two fields swapped resolves `nb-sock-recv`'s success cell with its two registers swapped | judge |
  | R2 to R11 | one fixture each: absent type, absent constructor, field name its constructor lacks, missing field, doubled field, transparent type, literal `ti-con`, literal `ti-cona`, literal `ti-tcase`, an internal text whose name is also pinned; each answers `hr-err` naming the fixture routine | judge |
  | R12 | the internal sums resolved: Phase 100 (`run-bounded.sh`) and Phase 59 (`run-cgroup.sh`) green with re-aimed needles, `nb-run-elf` and `nb-run-cmd` roots run | those phases |
  | S0 | `emit` over the three resolved libraries hashes to step 0's hash of the literal ones | judge |
  | S1 | every corpus ELF equal to step 0's outside roots whose closure holds an edited module; Phase 58's `prose-lint` blob cell moves by construction (design §6) | the corpus cells |
  | P | `pin-decl known-pins "Bool"` answers two constructors, `true` at index 0, class `dc-enum` | judge |

- **Named phase:** Phase 111, `tools/test/hand-tal.sh`.
- **Mutant:** each run, each red on its rows alone. MT (tag as index plus one): S0 and R1f
  red. MF (fields by written position): R1f red. M2 to M11, one per refusal arm of step 3
  dropped: that arm's row of R2 to R11 resolves and no other row moves; M8, M9 and M10 are
  the literal-form arms' mutants. Phases 100, 59, 37, 61 and 71 keep their own mutants, M4,
  ME, MD, M2, MB12 and MA re-aimed in step 4, each red on its recorded set.
- **Done when:** Phase 111 prints every row green and each of MT, MF and M2 to M11 red on
  its own rows, the suite matches its saved baseline elsewhere, and the BUILD RULE closed at
  `C1 == C2`.

## 5. Residue and links

- **Prior art:** `records/findings.md` FD-151 (`:5026`) pins how Rust, GHC and OCaml fix a
  compiler-known name's type, `E262`'s side. How GHC's runtime and OCaml's C stubs state a
  constructor's tag stays unpinned: a grep of `records/findings.md` for `caml_alloc`,
  `Val_int`, `Store_field`, `DerivedConstants`, `con_info` and `_closure` returns two rows
  (`:4990`, `:5171`), on currying and on allocation, neither about a tag. Owed to a
  `research` run; no step above rests on it.
- **Deliberately unbuilt:** a constructor's word made by `ti-const`, arithmetic or a syscall
  at an enum type, today `Unit`'s alone (design §6, needed and unrostered); the
  routine-side confusion as a route in `docs/definitions/bug-classes.md:468` (design §6,
  the register); the encoder's `true` tag (`E309`).
- **Follow-on:** `E83` takes a `revisit` with this build as trigger, its `lin-hand-builds`
  table restating the `dn` each `ti-conn` carries (design §5 row 9). `E309` calls
  `pin-decl` and `hdecl-dctors` at its step 2. `E298`, `E267`, `E263`, `E266` and `E297`
  run serial with this element, the second to land writing its hand lines in the named
  form or adding its arms to the other's walkers (design §6 *Order*).
- **Related:** [[arcs/lowering-and-emit-arc]], [[arcs/parts/lowering-and-emit-LE41]],
  `E262`, `E265`, `E294`, `E309`, `E83`, `records/lenses/problems.md` PRB-190, PRB-123,
  PRB-188.

## 6. SPEC audit, 2026-11-09

`pipeline-audit` at SPEC level, HEAD `3f4b245a`. Since the SPEC's read at `e4c0be04` no
file it cites under `lib/`, `prog/` or the five test scripts has moved (`git diff
e4c0be04 HEAD` touches `lib/typing/` and `prog/gate-dep-seat.chiral` alone). **Verdict:
PASS.** No author-tier FLAG. Step 0's stop on `E262` (`docs/elements/ledger.md:515`,
`design`) stands as an order and is no defect of the SPEC.

**What holds.** Re-opened at HEAD and saying what §2 says: `erase.chiral:50-56`, `:81-91`,
`:93-98`; `ssa.chiral:22`, `:51-52`; `sexp.chiral:9`, `:24-26`, `:272`;
`compile-emit.chiral:186-188`, `:238`, `:241-250`, `:316-326`, `:353-362`, `:369-372`,
`:376-394`; `emit-core.chiral:46-62`, `:113-129`, `:150-180`, `:398-399`, `:445-446`,
`:448-523`, the halt form at `:484`; `prog/e259-region-buffer.prog:76-87`;
`prog/zero-subject.chiral:96-99`; `prog/e273-i64str-subject.chiral:50-52`; the five
producer comments in `sys.chiral`; `run-bounded.sh:162-164`; `run-cgroup.sh:239`; the
ledger's `:515`, `:518`. The census, re-taken outside comments: `sys.chiral` 67 `ti-cona`,
0 `ti-con`, 151 `ti-tcase`, 6 boxed; `bytes.chiral` 1, 5, 20, 0 boxed; `sys-linkage.chiral`
none. Every exhaustive match on `TInstr` or `TCode` in `lib/`, `prog/` and `tools/` was
found by its `ti-bptr` or `ti-tcase` arm, and each is one §2 names.
Phase 111 is claimed by no other SPEC and `run-tests.sh` holds no `run_phase 111`.

**The hardest tests.**

1. **The internal sums' field types, each against its reader.** A script traced every
   register a boxed case binds to its first use (§2's last row). Seventeen of eighteen fields
   agree with step 2. `hrc-err`'s `path` was `Bytes` and its reader at `:2667` writes it
   into `se-nocgroup`'s and `se-cgroup-kept`'s `(path Str)` (`proc.chiral:53-54`). FIX 4.
2. **Every pin the resolver reads parses.** Step 3's grammar took a field as `(fname ty)`.
   `E262`'s pins are the tree's texts with refinements and multiplicities, and
   `RecvR`, `SockPairR`, `ConnR`, `SendR`, `Child` and `SpawnRes` carry `(1 name ty)`
   fields (`parse.chiral:578-587` admits both forms). The step as written answered
   `none` for each, and R2 would have refused every construction of them at every emit.
   FIX 3.
3. **What else names the lines step 4 rewrites.** Phase 37's M2 and Phase 61's MB12 needle
   the two `emit-elf-m` lines that step 4 rewrites to read the resolved libraries; the
   needle tools refuse a needle matching other than once, so both phases went red with no
   step re-aiming them. FIX 5.
4. **`ck-ti-code`'s arm and `checked-sys-lib`.** The SPEC gave `ck-ti-code` a walking arm
   so that `checked-sys-lib` would stay `sok` over the unresolved `sys-lib`.
   `checked-sys-lib` has no reader in `lib/`, `prog/` or `tools/`; the Python test its
   comment names has no file in the tree; the arc rows it superseded. A walking arm read
   only by it is a gate that cannot fail. Giving it a reader in Phase 111 would restate
   the check `emit-elf-m` runs over the whole image on every compile (`compile-emit.chiral:383`),
   which Phase 5 already poisons. So step 1 deletes it and `ck-ti-code` refuses a named
   case like every other walker. FIX 6.
5. **R1's compiler build inside the phase.** Phase 109 builds 19 mutant compilers inside
   its phase (`refine-bits.sh:70-86`), measured at 3.66 s and about 634 MB peak each
   (`E308` SPEC `:290-297`). R1 is one such build, serial, under the 2048 MB cap when the
   script runs alone. It stays in the phase: moved to the build step it would run once and
   leave the routine-follows-the-pin claim unread by every later suite. FIX 7.
6. **PRB-190 and PRB-123 as rows.** R0 is PRB-190's repro with its exit-1-against-42
   baseline and its control; PRB-123's `socketpair` instance (q2) had no row here and is
   R0b, refused by `E262`'s Q7 and U2. Every literal-form refusal arm (R8, R9, R10) has a
   row and a mutant (M8, M9, M10). FIX 8.

**FIX, applied in place.**

1. §2: `ir.chiral` spans `:21-38`, `ti-bptr` at `:38`, `TCode` `:46-50`, `ti-tcase`
   `:48-50`; the test-script spans `i64-str.sh:122-124` and `run-cgroup.sh:241-244`.
2. §1: `E309`'s `bool-true-tag` at `E309` SPEC `:113-116`.
3. §2 row on field forms; step 3's `pin-read` takes `(fname ty)` and `(q fname ty)`,
   reads the name only, and `hand-env` skips a pin that reads `none`.
4. §2 row tracing the internal fields; step 2's `hrc-err` `(path Str)`.
5. §2 row on Phase 37's M2 and Phase 61's MB12; step 4 targets and re-aims both;
   `with-buf-lib` takes the resolved `buf-lib`; the constraint counts five needles.
6. §2's `sys-check` row, step 1 and step 6: `checked-sys-lib` deleted, `ck-ti-code`'s
   `ti-ncase` arm refusing, the arc's G1 row and the E76 example updated in the books.
7. Step 5 and R1: R1 built in the phase as Phase 109 builds its mutants, its cost cited;
   `contain.sh`'s nested exec named; `tools/test/samples/e300/` holds S0's hash, which a
   later hand-library edit re-records.
8. §4: R0's baseline and control, R0b for PRB-123, R12 naming Phase 59, the mutant line
   naming M8 to M10 as the literal-form mutants and the re-aimed mutants of Phases 37, 61
   and 71.
9. Step 3: `HEnvR` and `HLibR` declared; step 4 and §2 read `hl-err` where `hand-libs`
   answers.

**Prior art.** §5's grep was re-run: `caml_alloc`, `Val_int`, `Store_field`,
`DerivedConstants`, `con_info` and `_closure` match `records/findings.md:4990` and `:5171`
alone, neither about a tag. GHC's and OCaml's runtime constructor tags stay owed to a
`research` run; no step rests on them.

**Next.** Wait for `E262` to build, then implement `E300` from step 0.
