---
element: E300
slug: hand-written-tal-routine-names
title: **A hand-written TAL routine names its constructors**
design: arcs/parts/lowering-and-emit-LE41.md
status: draft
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
  `dctor-index` apply to it unchanged. `E309`'s `bool-true-tag` (`E309` SPEC `:102`) is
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
| `lib/lowering/tal/ir.chiral:21-34`, `:45-50` | two arms join `TInstr` and `TCode` | `TInstr` holds fourteen arms ending at `ti-bptr` (`:34`), `TCode` three ending at `ti-tcase` (`:47-50`); a branch is `((tag binds) code)` | agrees |
| census of the literal forms | `sys.chiral` 67 `ti-cona`, 151 `ti-tcase`; `bytes.chiral` 1, 5 `ti-con`, 22 | outside comments, `sys.chiral` 67, 0, 151 and `bytes.chiral` 1, 5, 20: `E265` step 1 (`c3c88e3b`) took `nb-bover-t`'s two `Cover`/`Pix` cell cases out. Boxed cases now six, all in `sys.chiral` at `:493`, `:2667`, `:2694`, `:2766`, `:2858`, `:2896`; the seventh constructor case is the `Bool` case in `bytes.chiral`; the remaining 164 dispatch on a compare | agrees, and design §5 row 7 is met: `E265` is built (`docs/elements/ledger.md:518`) and no hand routine builds or cases a transparent type |
| `lib/lowering/tal/erase.chiral:50-56`, `:93-98` | the resolver calls `find-ddata`, `dctor-index` and `data-class` | the three exist with these types; `data-class` reads only the count of each constructor's field list (`:81-91`) | agrees |
| `lib/lowering/tal/ssa.chiral:51-52` | each field's position read by name from the declaration | `(dctor (cn Str) (ftys (List TalTy)))` carries field types and no field names | constrains: the resolver holds names in its own `HCtor` and projects onto `DCtor` for the three lookups, each field as `tt-word` (`ssa.chiral:22`), the one word every cell field occupies; `data-class` reads the count alone |
| `E262`'s leaf, `lib/lowering/tal/known-externs.chiral` | `known-pins (List KPin)` of surface texts | the file does not exist (`E262` is `design`, `docs/elements/ledger.md:515`); `E262` SPEC `:148-150` fixes `(kx-pin (dname Str) (text Str))` and `known-pins` | constrains: step 0 stops until `E262` is built |
| `lib/surface/sexp.chiral:24-26`, `:272` | a pin text is read into constructors and field names | `read-all-str (-> Str AllR)` answers `(a-ok (forms (List Sexp)))` or `a-err`; the module imports `prelude/list` alone (`:9`), and `lib/lowering/compile-front.chiral` and `lib/lowering/upper/closconv.chiral` already import from `surface/` | agrees: `hand-resolve` imports `surface/sexp` |
| `lib/lowering/compile-emit.chiral:376-394` (`emit-elf-m`) | the resolver runs before the join and `E204`, `E76`, H8 | the image is built at `:379` from the three constants, `pure-lib-offender` reads `(app-tfn native-lib buf-lib)` at `:380`, `ck-tiprog` the image at `:383`; every refusal is a `case` answering `elf-err`; `with-buf-lib` reads `buf-lib`'s names and the object (`:369-372`) | constrains: three resolved values bound ahead of `:379` and every later read of the constants taken from them; `with-buf-lib` takes the resolved `buf-lib` |
| `lib/lowering/mach/emit-core.chiral:46-62`, `:113-129`, `:150-180`, `:448-523` | one refusing arm per exhaustive walker that can meet an unresolved library | `cenv-step`, `res-def-kill` and `emit-instr` match every `TInstr` arm (`ti-cona` at `:51`, `:119`, `:155`), `emit-code` every `TCode` arm (`ti-tcase` at `:493`); `fused-of` and `tail-call-of` end in `_` (`:398-399`, `:445-446`) | agrees: four `halt` arms in the form `:484` uses; the two `_` walkers need none |
| `lib/lowering/compile-emit.chiral:241-250`, `:317-326`, `:353-362` | the same | `xw-code`, `plib-code` and `blib-code` match every `TCode` arm; `xw-instr` and `plib-instr` end in `_ (none)` (`:238`, `:316`) | agrees: three arms; `xw-*` and `blib-*` read the object and `plib-*` reads the resolved libraries, so a named form reaching them is a broken invariant, answered by `halt` |
| `lib/lowering/tal/sys-check.chiral:43-57`, `lib/lowering/tal/sys-linkage.chiral:112` | the same | `ck-ti-instr` ends in `_ (sok)` (`:46`); `ck-ti-code` matches every `TCode` arm; `checked-sys-lib` applies it to the unresolved `sys-lib`, with zero readers (`compile-emit.chiral:187`) | constrains: the `ti-ncase` arm walks its branches and default as the `ti-tcase` arm does (`:57`). The check reads `ti-sys` alone, and a refusing arm would make `checked-sys-lib` answer `sbad` over the tree's own `sys-lib` |
| `prog/e259-region-buffer.prog:76-87` | design §5 row 10 lists it among the generators outside the rule | `e259-acc-code` matches every `TCode` arm | constrains: one `ti-ncase` arm counting through branches and default, as its `ti-tcase` arm does (`:80-82`) |
| `prog/zero-subject.chiral:96-99`, `prog/e273-i64str-subject.chiral:50-52` | each calls the resolver on `native-lib` and `link-lib` before `emit` | each applies `emit` to `(app-tfn fns (app-tfn native-lib link-lib))` and traces and answers 1 on `asm-dup` | agrees: an `hr-err` is traced and answers 1 the same way |
| `lib/lowering/tal/sys.chiral:1557`, `:1673`, `:1748-1749`, `:2626-2627`, `:2754-2755` | four internal sums | the comments state five producers' cells; `nb-rb-parent` and `nb-run-bounded` answer one shape, so the sums are four | agrees |
| `tools/test/i64-str.sh:46-47`, `:121-123`; `tools/test/run-bounded.sh:162-164`; `tools/test/run-cgroup.sh:239`, `:241-243` | MA's overlay and three needles re-aimed, red sets unchanged | MA splices `tools/test/samples/e273/nb-i64s-today.chiral` into `bytes.chiral`; M4 replaces `nb-rb-cg-t`'s six-field tag-1 cell with a three-field tag-0 cell; ME edits the true arm of `nb-cg-remove-t`'s compare case, MD its false arm | constrains: each re-aimed in the step that rewrites its target, each needle naming the constructor whose literal it replaced (step 4) |

- **Constraints carried into §3:** step 0 waits on `E262`; the rewrite, the wiring in
  `emit-elf-m`, the two generators, the overlay and the needles land in one commit, since
  the literal-form refusal reddens every emit over an unrewritten library and the named
  forms halt every emitter over an unresolved one; `sys-check` and `e259-region-buffer`
  walk a named case where the other walkers halt.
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
  `plib-code`, `blib-code`; `sys-check.chiral` `ck-ti-code`; `prog/e259-region-buffer.prog`
  `e259-acc-code`.
- **Change:** `(ti-conn (dst I64) (dn Str) (cn Str) (fields (List (Pair Str I64))))` after
  `ti-cona`; `(ti-ncase (src I64) (dn Str) (branches (List (Pair (Pair Str (List (Pair Str
  I64))) TCode))) (dflt (Maybe TCode)))` after `ti-tcase`. Each `emit-core` and
  `compile-emit` walker gains `(halt T "E300: <walker> met <arm> unresolved")` at its own
  answer type. `ck-ti-code` and `e259-acc-code` walk a named case's branch codes and default
  through a sibling over the named branch list. No library uses the arms yet.
- **Size:** S, about 25 lines. Build rule; no image moves.

### Step 2: the internal declarations
- **Target:** `lib/lowering/tal/known-externs.chiral`, new `hand-shapes (List KPin)`.
- **Change:** four `kx-pin` texts, named by no `known-externs` row. Each field's type text is
  the one its consumer reads (`sys.chiral:493`, `:2667`, `:2694`, `:2766`, `:2858`); the
  resolver reads names and counts alone.

  | text | producer, cased at |
  |---|---|
  | `(data HRbOwn () (hro-ok (own Bytes)) (hro-err (errno I64)))` | `nb-rb-own`, `:2766` |
  | `(data HRbLoop () (hrl-done (out Bytes) (err Bytes)))` | `nb-rb-loop`, `:2694` |
  | `(data HRbCg () (hrc-ok (dir Bytes) (parent Bytes) (leaf Bytes)) (hrc-err (path Bytes) (errno I64) (dir Bytes) (parent Bytes) (leaf Bytes) (made I64)))` | `nb-rb-cg`, `:2667` |
  | `(data HRbEnd () (hre-ok (pid I64) (status I64) (out Bytes) (err Bytes)) (hre-err (se SpawnErr)))` | `nb-rb-parent` and `nb-run-bounded`, `:493`, `:2858` |
- **Size:** S, about 12 lines. Build rule; nothing reads it yet.

### Step 3: the resolver
- **Target:** `lib/lowering/tal/hand-resolve.chiral`, new, importing `prelude/prelude`,
  `surface/sexp`, `lowering/tal/ir`, `lowering/tal/ssa`, `lowering/tal/erase`,
  `lowering/tal/known-externs`.
- **Change:**
  - `(data HCtor () (hctor (cn Str) (fields (List Str))))`, `(data HDecl () (hdecl (dn Str)
    (ctors (List HCtor))))`, `(data HRes () (hr-ok (fns (List TIFn))) (hr-err (msg Str)))`.
  - `pin-read (-> KPin (Maybe HDecl))`: `read-all-str` on the text; exactly one form, `(data
    <dname> (<params>) <ctor>...)`, each constructor `(cn (fname ty)...)` or a bare symbol.
    Any other shape, an atom pin among them, answers `none`.
  - `pin-decl (-> (List KPin) Str (Maybe HDecl))`: the pin whose `dname` is the name, read.
    `E309`'s reader.
  - `hdecl-dctors (-> HDecl (List DCtor))`: each `hctor` as `dctor` with one `tt-word` per
    field.
  - `hand-env (-> (List KPin) (List KPin) HEnvR)`: reads each list once into `HDecl`s and
    refuses a `dname` present in both (R11).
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
    `native-lib`, `link-lib` and `buf-lib`, answering the three resolved lists or the first
    refusal. This is the one call `emit-elf-m` and the generators make.
- **Size:** M, about 150 lines. Build rule; nothing calls it yet.

### Step 4: the rewrite and the wiring, one commit
- **Target:** `lib/lowering/tal/sys.chiral`, `lib/lowering/tal/bytes.chiral`,
  `lib/lowering/compile-emit.chiral` `emit-elf-m`, `prog/zero-subject.chiral` `zs-elf`,
  `prog/e273-i64str-subject.chiral` `e273-i64str-subject`,
  `tools/test/samples/e273/nb-i64s-today.chiral`, `tools/test/run-bounded.sh` M4,
  `tools/test/run-cgroup.sh` ME and MD.
- **Change:**
  - A scratch script rewrites each literal form from the census: each `ti-cona` and `ti-con`
    to `ti-conn` with its type from design §2's tables and step 2's, fields named in
    declaration order; each `ti-tcase` to `ti-ncase`, the 164 compare cases as `"Bool"` with
    `"true"` for tag 0 and `"false"` for tag 1, the seven constructor cases by their type.
    The `sys.chiral:918` comment *"true=tag0=ERROR"* becomes the arm's name.
  - `emit-elf-m` cases `(hand-libs known-pins hand-shapes)` first, `hr-err m` answering
    `elf-err (str-cat "E300 hand library REFUSED emit: " m)`, and builds `:379` and `:380`
    from the three resolved lists.
  - `zs-elf` and `e273-i64str-subject` call `hand-libs` and link the resolved `native-lib`
    and `link-lib`; their own TIFns pass unresolved.
  - The overlay is rewritten by the same script. M4's needles become `(ti-conn 90 "HRbCg"
    "hrc-err" ...)` to `(ti-conn 90 "HRbCg" "hrc-ok" (cons (pair "dir" 80) (cons (pair
    "parent" 81) (cons (pair "leaf" 82) nil))))`. ME's and MD's contexts read `(pair (pair
    "true" nil) ...` and `(pair (pair "false" nil) ...`. Each resolves to the instruction
    its old needle wrote, so each red set stays as it is.
- **Size:** L, about 440 lines of scripted rewrite and 30 by hand. Build rule. Expected:
  every corpus ELF and both subject ELFs byte-equal to step 0's; a moved byte is a literal
  that was wrong, reported with its site. Emission is untouched, so the rule converges at
  `C1 == C2` (design §6); a `C1 != C2` is reported and the generations run to `C2 == C3`.

### Step 5: the phase
- **Target:** `tools/test/hand-tal.sh`, new; `prog/e300-hand-judge.chiral`, new;
  `tools/test/run-tests.sh` `run_phase 111`; `tools/test/registration.sh` its row.
- **Change:** the judge is a generator importing `hand-resolve`, printing one line per row
  of §4 that it owns; the script builds it with the promoted compiler, compares lines, and
  runs the rows that need `bin/chirality-bin`, each under `tools/contain/contain.sh`.
  Mutants build the judge over a scratch lib with one edit to `hand-resolve.chiral`, the
  pattern of `tools/test/i64-str.sh:46-123`.
- **Size:** M, about 150 lines.

### Step 6: the books
- **Target:** `docs/elements/ledger.md`, `docs/elements/catalog.md`,
  `docs/definitions/status-ledger.md`, the arc roster.
- **Change:** `E300` to `built` with the phase; `E83`'s and `E309`'s rows name `E300` built.
- **Size:** S.

## 4. Conformance gate

- **Baseline:** no phase reads a hand tag; PRB-190's reorder builds the wrong constructor
  (design §2 probe q1-swap, exit 1); the routines' tags agree with their declarations by
  census alone.
- **Expected:** Phase 111 green on these rows.

  | row | what | run by |
  |---|---|---|
  | R0 | PRB-190 verbatim: `e126_socketpair_drain` blobbed over a scratch root whose `ports/sock.port` swaps `sp-ok` and `sp-err`, refused at load naming `SockPairR` | `bin/chirality-bin`, contained |
  | R1 | a compiler built over a scratch lib with `SockPairR` and its pin reordered alike runs `e126_socketpair_drain` to exit 42 | one compiler build, contained at 2048 MB |
  | R1f | a pin list with `RecvR`'s two fields swapped resolves `nb-sock-recv`'s success cell with its two registers swapped | judge |
  | R2 to R11 | one fixture each: absent type, absent constructor, field name its constructor lacks, missing field, doubled field, transparent type, literal `ti-con`, literal `ti-cona`, literal `ti-tcase`, an internal text whose name is also pinned; each answers `hr-err` naming the fixture routine | judge |
  | R12 | the internal sums resolved: Phase 100 (`run-bounded.sh`) and `run-cgroup.sh` green with re-aimed needles, `nb-run-elf` and `nb-run-cmd` roots run | those phases |
  | S0 | `emit` over the three resolved libraries hashes to step 0's hash of the literal ones | judge |
  | S1 | every corpus ELF equal to step 0's outside roots whose closure holds an edited module; Phase 58's `prose-lint` blob cell moves by construction (design §6) | the corpus cells |
  | P | `pin-decl known-pins "Bool"` answers two constructors, `true` at index 0, class `dc-enum` | judge |

- **Named phase:** Phase 111, `tools/test/hand-tal.sh`.
- **Mutant:** each run, each red on its rows alone. MT (tag as index plus one): S0 and R1f
  red. MF (fields by written position): R1f red. M2 to M11, one per refusal arm of step 3
  dropped: that arm's row of R2 to R11 resolves and no other row moves. Phases 100 and the
  cgroup phase keep their own mutants, M4, ME and MD re-aimed in step 4, red as before.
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
