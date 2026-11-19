---
element: E325
slug: lowering-erases-every-position-kernel
title: "**The lowering erases every position the kernel erases: an argument at a q0 domain of a local head and a q0 constructor field compute …"
design: arcs/parts/lowering-and-emit-LE60.md
status: audited
updated: 2026-11-18
---

# E325 SPEC: **The lowering erases every position the kernel erases: an argument at a q0 domain of a local head and a q0 constructor field compute …

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/lowering-and-emit-LE60.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Read at HEAD `9b21fc0a`, `bin/chirality-bin` sha256 prefix `5c559476497caa011f07296f`. `lib/`
is unchanged from `887ce564`, where the design measured (`git diff --stat 8c2e53ef..HEAD -- lib`
is empty). Every compile and run below went under `tools/contain/contain.sh -m 1024 -t 900`,
one at a time, peak 17 to 18 MB. The probes are archived in
`records/probes/session-5ac3cc62-le60.tar.xz` (`le60/` for §2's first table, the prototype diff
`le60/proto.diff` and the mutants `m2/`, `m3/`; `le60b/` for `s1`, `c4`, `f14`, `q4` and the
combined prototype `G1`) and `records/probes/session-5ac3cc62-x12rr.tar.xz`.

**Blocking condition: `E322` built.** The build starts on a HEAD that carries `E322`'s promoted
compiler and its Phase 122. `s1` exits 0 without it (design §2, the case binder's type). ⚑ Met 2026-11-18: `E322` built at `6fd43edc`, binary `9a34400c`, Phase 122 at `tools/test/run-tests.sh:431`; on that binary `s1` exits 7 and every cell of §4's baseline reads as tabled (§7). The queue then puts `E315` steps b to d, `E328`, `E316` and `E323` ahead of this build (`.planning/DISPATCH-QUEUE.md:1729`); §2's *Order* table and step 0 carry what that moves.

## 1. Deliverable

- **After this runs:** a checked program that applies a local head at a `q0` domain, or builds
  a constructor with a `q0` field, computes nothing at that position and names no global there.
  `f2`, `f4`, `f6`, `f9`, `f10`, `f12`, `f13`, `f14`, `c4`, `q4` exit 7 where the shipped binary
  runs `g` until `timeout 5` kills it (124); GAP-32's case (`g32`, `g32l`) exits 4 where it is
  refused; `s1` exits 7; the compiler's own bytes do not move.
- **Chosen shape:** L1 with F1 (design §5, `docs/arcs/parts/lowering-and-emit-LE60.md:358-366`).
  At `rw-app-disp`'s local-head arm each argument at a `q0` domain of `hty` becomes
  `(c-lit-i 0)`. `NDCtor` and `DCtor` carry every field's declared quantity, `(qs (List I64))`,
  beside `ftys` over the kept fields; `field-tys->n` lowers only fields of non-zero quantity;
  the peel's `t-con` arm drops each `q0` field's argument by a map keyed by data type and
  constructor; `tail-branches` binds the kept registers to the branch and defines each erased
  binder's register by `i-const 0` at `tt-word` ahead of the arm's body. An all-nullary type
  turns immediate through `all-nullary` (`lib/lowering/tal/erase.chiral:81-83`) with no edit
  there.
- **Non-goals:** a lambda-headed redex (`f8`, refused at `lib/lowering/upper/lower.chiral:336`,
  `LE57` folds `LE61`; ⚑ `E323` lands ahead of this build and runs `f8` to 7, E323 SPEC `:23`); a type argument at a quantity-ω domain (`tw`, charged by the kernel,
  refused by name); typing a nested case's or an inner lambda's binders (`LE62`); dispatchers
  keyed by erased mask (Shape L2) and the slot that stays and holds 0 (Shape F2), both rejected
  at design `:362-364`; a per-pass value check (`enforcement/N23`).

**Prior art.** `records/findings.md` FD-64 (`:2037`): Idris 2's quantity 0, Agda, Rocq, F* and
Dependent Haskell keep data their erasure discipline marks irrelevant out of run-time code. Lean
4 counts only run-time relevant fields (`docs/arcs/parts/emitted-speed-X1.md:305`). How Idris 2's
compiled form treats an erased argument at an unknown head, and whether it keeps a placeholder,
stays unpinned and owed to `research`; this SPEC leans on it nowhere, since L1's soundness is
the kernel's `qeq` (`lib/typing/kernel.chiral:846`, `:1036`; ⚑ `:813`, `:1002` before `E261` and `E260`, whose mark comparison sits beside each at `:847`, `:1037`) under `E322`'s case typing.

## 2. What the code forces

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `rw-app-disp`, `lib/lowering/upper/closconv.chiral:1250-1262`; the dispatched spine `:1259` | `hty` is in hand at the local-head arm and the spine is built there | `ty-of` answers `hty` at `:1254`; `:1259` builds `(cspine (c-global an) (cons (app-head t) rspine))`; Core's Pi is `(c-pi (q I64) (eff Core) (bname Str) (dom Core) (cod Core) (m I64))` (`lib/surface/surface.chiral:61`). ⚑ The SPEC read five fields until 2026-11-18; `E260` (`2409f649`) added the closure mark `m`, and `peel-pi-doms` and `is-arrow` bind it (`closconv.chiral:314`, `:337`). `rw-app-disp` holds at `:1250-1262` after `E322` | agrees: the blank wraps `rspine` at `:1259` alone, in place; `q0-blank`'s pattern binds six fields (step 1) |
| a helper's declare in `closconv.chiral` | the prototype inserted five lines at `:1219` | no def in the file is used above its definition without a `declare` (scan of all 150 defs, 107 declares; ⚑ 159 and 114 at `6fd43edc`, `E322` having appended its defs after `:1475`, the scan not re-run); line citations into these files are dense (`E322` SPEC §2 counts 81 files citing its own ranges) | constrains: `q0-blank`'s def is appended after the file's last line, and its declare joins the line of `(declare u-akey (-> I64 Core))` (`:1218`), so no line below moves |
| Phase 57's mutant M5, `tools/test/closure-dispatch.sh:141` | not named | its needle is the `<=i` line `:1256`, which this build leaves alone | agrees |
| Phase 57's row R19, `prog/gate-closure-dispatch.chiral:194-195`, header `:34` | not named | R19 records `e256_erased_arg` as refused, "usep does not lower", under the law "a closure applied to an erased argument is refused before the closure pass"; the fixture is GAP-32's shape, `(f I64 7)` at `f : (-> (0 A (type 0)) A A)`. Run at `9b21fc0a`: refused on the shipped binary (`call target not lowered: usep`), **exit 7 on `G1`** | constrains: the build re-records R19 as status 0, `exit 7`, with its law restated; R20's couplings (`:330`, `:343`) key on the id and are kept. R29 (`e256_erased_unused`) exits 21 on both, unchanged. Each of Phase 57's fifteen mutants is pinned on its whole red set (`:44-47`, the pins `:365-379`), and R19 now runs through `$applyn2`'s exact arm: on a mutant built from `G1`, M1 (the exact arm reads its supplied arguments in reverse) makes R19 exit 0 and M13 leaves it at 7 (§6) | constrains: R19 joins at least M1's red set; the build measures R19 under all fifteen mutants and re-pins each set it joins, the comment above the pins (`:348-362`) naming the change as it names the 2026-11-06 measurement |
| the peel's map, `lib/lowering/compile-front.chiral:129-146`, `:310-313`, `:345`, `:361`, `:264` | a map keyed by data type and constructor replaces the prototype's string key `"#c" dn "#" cn` | `#` is an atom character (`lib/surface/sexp.chiral:72-74` ends an atom only at whitespace, parentheses, `"` and `;`), so the string key collides: type `A` with constructor `b#c` and type `A#b` with `c` give one key. `em` is `(List (Pair Str (List I64)))` in thirteen declares (`:132`, `:142-146`, `:264`, `:310-313`, `:345`, `:361`); line `:129` is the comment `ErMap = (List (Pair Str (List I64)))`. ⚑ Every `compile-front` line here and below sat one lower until 2026-11-18 (`E261`'s import at `:29`). `:361`, `peel-globals`' declare, also spells the globals entry, which `E328` respells `(Pair Str (Pair Term GBody))` (E328 SPEC `:26-29`, `:195`), and `E315` step b gives that def its seen list ahead of `E328` | constrains: `:129` becomes the declaration of `ErMap`, two fields, the globals' list and a list keyed by `(Pair Str Str)`; the thirteen declares retype `em` in place, and on `:361` the `em` slot alone, beside whatever entry spelling `E328` left; `emap-get` takes `ErMap` and reads the first field, so its four call sites (`:161-162`, `:321`) stay as written; its def at `:133` recurses on the list's tail, so the walk moves to an appended list walker and `:133` unwraps `gs` into it |
| the `t-con` arm `:170` and its mirror `ncore-blame` `:326` | both drop a `q0` field's argument | `tnc-keep` (`:175-183`) and `ncore-blame-keep` (`:336-340`) already drop by a position list | agrees: each arm calls the keeper with `(fmap-get em dn cn)`, one line each, in place |
| `field-tys->n` `:375-381`, `ctors->n` `:389` | lowers kept fields; `ndctor` gains the quantities | `Field` is `(field (q I64) fname fty)` (`lib/surface/data.chiral:32`); a field written without a quantity parses at 2 (`lib/surface/parse.chiral:604`, ⚑ `:586` until `E261` and `E260` moved it); `qty->i` encodes ω as 2 (`compile-front.chiral:32`) | agrees: `field-tys->n` skips `q = 0` inside its existing lines; `ctors->n` passes `(field-qs fields)` |
| the bridge, `compile-front.chiral:487` | the map is built from `sig-datas` beside the globals' and prims' | one line builds `(emap-app (build-emap …) (build-pmap …))`. `build-emap` reads each entry's type alone, so `E328` changes its spelling and nothing else (E328 SPEC `:87-88`) | constrains: a new `build-ermap sig` builds the `ErMap`, called at `:487` and by the layout unit program (§3 step 3), so both read one construction. It reaches the globals only through `build-emap`, so it spells no entry and reads no body, and `E328`'s `gb-declared` arm has no site in this element |
| `NDCtor`, `lib/lowering/lowspec.chiral:69`; `DCtor`, `lib/lowering/tal/ssa.chiral:52`; `ndctors->dctors`, `lib/lowering/compile-back.chiral:76-77` | a third field on each | one line each; one construction of each in `lib/` (`compile-front.chiral:389`, `compile-back.chiral:77`) | agrees |
| the `dctor` patterns: `check.chiral:115`, `:306`; `erase.chiral:57`, `:83`, `:87`, `:111`, `:217`; `lower.chiral:170` | each gains a binder | eight patterns, each one line | agrees |
| `tail-branches`, `lower.chiral:416-426` | binds kept registers, defines erased ones by `i-const 0` | `tail` takes a leading instruction list (`:282`, `:390`), which the prototype passed as the placeholders; `append-binders` (`:208`) pairs registers with field types | agrees: three appended helpers walk `qs` beside the registers; `lower.chiral` and `compile-front` share no import across the `Term` name collision (`compile-front.chiral:11-12`), so they read `qs` directly. Their names avoid `E322`'s `arm-keep`, `arm-survivors`, `arm-head-dn`, `arm-dn`, `arm-ctx`, which load into the same compiler |
| the `ndctor` patterns in `prog/` and `tools/` | design §2: 35 constructions on 29 lines beside 11 in `lib/` | every `ndctor` occurrence outside `lib/` is a pattern: `prog/e186-capture-fields.prog:171`, `:180`, `:213`, `:231`, `:246`, `:259` (and the comment `:18`), `prog/e256-closure-dispatch.prog:63`, `prog/e258-seal-probe.prog:45`, `tools/test/samples/e284/op-probe.prog:63`; the `dctor` constructions are `prog/e265-transparent.prog` (21 on 15 lines from `:29`) and `tools/test/tal-check.sh:170-178` (4) | constrains: a pattern gains a binder; a construction gains a `qs` holding one `2` per field type, the quantity of a field declared without one |
| the corpus, `tools/test/samples/e39/corpus.tsv` | `c22_written`'s ELF unmoved (design §2) | `prose-lint` loads `closconv.chiral` (`E322` SPEC §2), so its blob moves with any edit there | constrains: `prose-lint`'s `blob-sha256` and `elf-sha256` cells are re-recorded in the build commit, verdict and observation unchanged; `c22_written`'s cells hold |
| the phase number | design: one `run_phase` line | `tools/test/run-tests.sh` holds phases up to 100 (and an uncommitted Phase 46 from another lane); SPECs claim 101 to 123, `E322` Phase 122 and `E323` Phase 123 (`docs/elements/specs/E323-every-def-lowers-at-types-SPEC.md`); nothing in `docs`, `records`, `.planning` or `tools` names 124. ⚑ At `f0dbe7a7`: `run-tests.sh` dispatches up to 122 (`E314`'s 116, `E322`'s 122 at `:431`); SPECs claim to 127 (`E326` 125, `E327` 126, `E328` 127); 124 is named only as this element's (E323 SPEC `:127`, E326 SPEC `:66`) | constrains: Phase 124 |
| the mutants | four compiler builds (design §6) | M1 to M4 change how a compiler treats a fixture, so each is a compiler. The layout claim, the field leaves the cell, has no falsifier among the exit rows: `f13`, `f14` and `q4` pass under M3, and a slot kept at 0 (Shape F2) computes nothing and exits 7 on every row | constrains: a layout row reads the peel's output for `f13`'s declaration directly, and its mutant M5 is Shape F2 in `compile-front`, compiled into the row's own unit program over the scratch library, as `E322`'s MS is |

- **Constraints carried into §3:** `q0-blank` appended with its declare on `:1218`'s line, its
  `c-pi` pattern at six fields; R19
  re-recorded and its law restated; `ErMap` at `compile-front.chiral:129` with thirteen declares
  retyped in place; `build-ermap` shared by the bridge and the layout row; three helpers in
  `lower.chiral` named clear of `E322`'s; one `2` per field in each hand-written construction;
  `prose-lint`'s two corpus cells; Phase 124; four mutant compilers plus M5 in a unit program;
  new defs appended, in-place edits holding their line counts where the form allows; Phase 122
  green on the candidate, its MN prediction re-pinned if it moves; `f8` read at `E323`'s 7.
- **Refusals:** none.

**The field count between `E294` and `E325`.** `E294`'s recovery filter admits the types whose
constructor holds every arm's name "with `nvars` fields (`l-find-ctor`, and the length of its
`ftys`)" (`docs/elements/specs/E294-constructor-resolved-through-own-data-SPEC.md:255-256`).
Under this element `ftys` holds the kept fields only, and an arm binds one binder per declared
field (`kernel.chiral:1679-1680`, ⚑ `:1644-1645` before `E261` and `E260`), erased ones included. **Whichever of `E294` and `E325` lands
second makes that filter count the declared fields, the length of `qs`.** Read as the kept
count, a type with a `q0` field drops out and another type declaring the name at that kept count
is admitted alone. If `E325` lands second, step 2 below carries the edit, reading `qs` through a
`l-find-qs` beside `l-find-ctor`; if `E294` lands second, its step 2 does.

**Order against siblings.** One library-touching build at a time; each lands on HEAD under the
build rule, and whichever lands second re-reads the lines it edits at its own step 0.

| sibling | shared | its lines | this SPEC's lines |
|---|---|---|---|
| `E322` (⚑ **built** `6fd43edc`, binary `9a34400c`; the row read "SPEC audited, unbuilt; lands first" until 2026-11-18) | `closconv.chiral`, `corpus.tsv`'s `prose-lint` row, `run-tests.sh`, and now Phase 122 (`tools/test/arm-own-type.sh`, `prog/gate-arm-own-type.chiral`) | in the tree: every `closconv.chiral` edit in place through `:1473` and 71 lines appended after it (to `:1546`); `prose-lint` re-recorded; `run_phase 122` at `run-tests.sh:431`. Its MN needle (`arm-own-type.sh:105-106`) is this SPEC's M4 | `:1218`, `:1259` hold at `HEAD`; the appended def lands after `:1546`. MN over this build turns `s1` to 0 (§4, M4), a cell outside MN's named set (`gate-arm-own-type.chiral:174`), so Phase 122 stays green and reports it beside the predicted set `:184`, which step 3 re-pins to the measured set |
| `E315` steps b to d, then `E328` (audited, unbuilt; land ahead, `.planning/DISPATCH-QUEUE.md:1729`) | `compile-front.chiral` | `E315` b gives `peel-globals` a seen list; `E328` respells the globals entry `(Pair Str (Pair Term GBody))` on `compile-front`'s 3 entry lines (`:211`, `:227`, `:361`) and gives `peel-globals`' body read its `gb-declared` arm (E328 SPEC `:63-64`, `:82`, `:195`) | `:361`'s `em` slot, beside `E328`'s spelling (§2); the lines from `:362` down move by both, and step 0 re-reads them. This SPEC adds no entry spelling and no body reader (§2, the bridge). A `Sig` that `layout-unit.prog` builds by hand spells each entry's body `gb-defined` and is one more `mk-sig` site for `E326`; one taken from the loader over `f13`'s source spells neither |
| `E294` (audited, unbuilt) | `ssa.chiral`, `erase.chiral`, `check.chiral`, `lower.chiral`, `compile-front.chiral`, `compile-back.chiral`, `op-probe.prog`, `tal-check.sh`, `corpus.tsv` | `tt-case` gains `dn`; `erase.chiral:56-67`, `:73-83` rewritten; `case-sty` re-signed with the count above | the patterns of §2, `DCtor`'s line, `tail-branches` |
| `E323` (SPEC audited, unbuilt) | `compile-front.chiral`, `prog/gate-closure-dispatch.chiral`, `run-tests.sh` | Phase 57 rows R17, R24, R28 (`:190`, `:200`, `:208`); six red sets re-pinned, M6, M7, M9, M10, M12, M14 (`:370-378`) | R19 (`:194-195`), `:34`, and the red sets R19 joins in the same pin lines `:365-379` and comment `:348-362`: whichever lands second re-measures all fifteen sets on its own candidate. ⚑ The queue lands `E323` first (`.planning/DISPATCH-QUEUE.md:1729`), so this build is the second: it re-measures all fifteen on a candidate carrying `E323`'s re-pins. `E323` also runs `f8` to 7 (E323 SPEC `:23`), which §4 reads |
| `E83` (audited) | `lowspec.chiral`, `ssa.chiral`, `compile-back.chiral`, `check.chiral`, `erase.chiral`, `lower.chiral`, the three `prog/` probes, `tal-check.sh` | reads a cell's size class from `DCtor`'s field count (E83 SPEC `:112`, `:221`) | after this build that count is `ftys`' length, the kept fields, which is the cell's size; its word "declared" at `:112` then names `qs` and is its step 0's to re-read |
| `E300` (audited) | `ssa.chiral`, `erase.chiral`, `compile-front.chiral`, `closconv.chiral` | `hdecl-dctors` builds `dctor` from a hand-written declaration (E300 SPEC `:130`) | whichever lands second gives that construction a `qs`, one `2` per field |
| `E310`, `E316` (audited) | `closconv.chiral`, `lower.chiral`, `compile-front.chiral`, the `prog/` probes | `closconv.chiral:1112`, `:1350-1351`, `:1440`, `:1475` (E310); `lower.chiral` and `compile-front.chiral` per their SPECs | disjoint lines; appended defs land after whatever is last. ⚑ Both land ahead of this build by the queue's order (`E316` after `E310`, before `E323`) |

This element blocks `E326` (from `emitted-speed/X12`, whose comparison on zero needs both
sites), `emitted-speed/X15`, and `enforcement/N84`, another lane's row, which names `DCtor` field
grades among its carriers (`docs/arcs/enforcement-arc.md:1691`) and reads `qs` without adding a
carrier (design §5 question 4).

## 3. Change plan (ordered, commit-sized)

### Step 0: preconditions, no commit
- **Target:** none in the tree.
- **Change:** record HEAD; confirm `E322` is promoted and Phase 122 green on it, and stop if it
  is not. Record which of `E294`, `E300`, `E310`, `E315`, `E316`, `E323`, `E328`, `E83` has
  landed, and re-read every line §2 cites in the files each shares. If `E294` has landed, step 2
  carries the count edit of §2. The queue lands `E315` b to d, `E328`, `E316` and `E323` first
  (`.planning/DISPATCH-QUEUE.md:1729`); with `E323` landed `f8` reads 7, and without it `f8`
  reads refused, `higher-order application`. Phase 122 is read green on the promoted compiler. Copy the fixtures from the two archives and re-run `s1`, `c4`, `f14`, `q4` and the
  `f` rows on the promoted compiler: each must read its shipped column of design §2 (124, or 7
  for `s1`, `s1c`, the controls), or the baseline has moved and the gate's expectations are
  re-derived before any edit.
- **Size:** S.

### Step 1: the dispatch site
- **Target:** `lib/lowering/upper/closconv.chiral`, `:1218` (declare), `:1259`, an appended def.
- **Change:** `q0-blank (-> Core (List Core) (List Core))`: walking `hty`'s `c-pi` chain beside
  the arguments, an argument whose domain quantity is 0 becomes `(c-lit-i 0)`, and the walk
  returns the remaining arguments unchanged at the first type that is no `c-pi`. The pattern
  binds all six fields, `(c-pi q e b d c _)`, the mark unread. ⚑ The archived prototype's
  five-field pattern (`le60b/tree/lib/lowering/upper/closconv.chiral:1286`) predates `E260` and
  refuses at load on `HEAD`, `branch binds the wrong number of names`; with the sixth field it
  loads (§7). `:1259` passes
  `(q0-blank hty rspine)` in place of `rspine`. A one-line comment on the appended def cites
  `build-binders` (`lower.chiral:454-467`) and `lc-let` (`:309-310`) as the placeholder's form.
- **Size:** S, about 6 lines.

### Step 2: the field
- **Target:** `lib/lowering/lowspec.chiral:69`; `lib/lowering/tal/ssa.chiral:52`;
  `lib/lowering/compile-back.chiral:76-77`; `lib/lowering/compile-front.chiral:129`, `:132-133`,
  the declares of §2, `:170`, `:326`, `:375-381`, `:389`, `:487`, appended defs (⚑ each one line
  higher before `E261`; step 0 re-reads them on the base `E315`, `E328`, `E316` and `E323` leave);
  `lib/lowering/tal/check.chiral:115`, `:306`; `lib/lowering/tal/erase.chiral:57`, `:83`, `:87`,
  `:111`, `:217`; `lib/lowering/upper/lower.chiral:170`, `:416-426`, appended defs.
- **Change:**
  - `NDCtor` is `(ndctor (cn Str) (ftys (List NTalTy)) (qs (List I64)))`, `DCtor`
    `(dctor (cn Str) (ftys (List TalTy)) (qs (List I64)))`; `ndctors->dctors` carries `qs`.
  - `compile-front.chiral:129`: `(data ErMap () (ermap (gs (List (Pair Str (List I64)))) (fs (List (Pair (Pair Str Str) (List I64))))))`,
    the comment at `:130-131` kept. The thirteen declares take `ErMap` for `em`. `emap-get m g`
    reads `gs` through an appended list walker holding `:133`'s present recursion, and `:133`
    becomes the unwrap, one line. Appended: `fmap-get em dn cn`, the positions stored under the pair, `nil` when
    absent; `field-qs fs`, each field's `q`; `fq-erased qs pos`, the positions holding 0;
    `build-fmap ds`, one entry per constructor holding a `q0` field; `build-ermap sig`,
    `(ermap (emap-app (build-emap (sig-globals sig)) (build-pmap (sig-prims sig))) (build-fmap (sig-datas sig)))`.
  - `:170`: `(tnc-keep em args (fmap-get em dn cn) 0)` in place of `term->ncore-list`; `:326`:
    `(ncore-blame-keep em args (fmap-get em dn cn) 0)`.
  - `field-tys->n` passes over a field with `q = 0`; `ctors->n` builds
    `(ndctor cn ftys (field-qs fields))`; `:487` calls `(build-ermap sig)`.
  - The eight `dctor` patterns gain the `qs` binder.
  - `lower.chiral`: `l-find-qs cs cn`, beside `l-find-ctor`, answers the constructor's `qs`.
    Appended `tb-env env dsts ftys qs`, `tb-defs dsts qs` and `tb-kept dsts qs`, each walking
    `qs` beside the registers: at a 0 the register is bound at `tt-word`, defined by
    `(i-const d (tt-word) 0)` and left out of the branch; otherwise it takes the next field type
    and stays in the branch. `tail-branches` calls `tail ce (tb-env env dsts ftys qs) body expected (tb-defs dsts qs) st1`
    and builds `(branch cn (tb-kept dsts qs) blk)`.
  - If `E294` has landed: its filter's count reads `(slen (l-find-qs cs cn))` (§2).
- **Size:** M, about 70 lines in eight files, most of them one-line pattern edits.

### Step 3: the hand-written transports, Phase 57's R19, the corpus
- **Target:** `prog/e186-capture-fields.prog`, `prog/e256-closure-dispatch.prog`,
  `prog/e258-seal-probe.prog`, `tools/test/samples/e284/op-probe.prog` (patterns);
  `prog/e265-transparent.prog`, `tools/test/tal-check.sh` (constructions);
  `prog/gate-closure-dispatch.chiral:34`, `:194-195`, the pins `:365-379` and their comment
  `:348-362`; `tools/test/samples/e256_erased_arg.prog:1`; `tools/test/samples/e39/corpus.tsv`;
  `prog/gate-arm-own-type.chiral:184`, MN's predicted set, when the candidate's MN set differs.
- **Change:** each pattern gains a binder. Each construction gains a `qs` with one `2` per field
  type: in `tal-check.sh`, `lnil` and `lempty` `nil`, `lcons` two, `bx` one. R19 becomes
  `(gcd-row "R19" "e256_erased_arg" 0 "exit 7" "h2: a closure applied at an erased domain runs with the argument blanked, 7" "…")`,
  its law naming this element; `:34` reads R18 alone as refused and names R19 as running to 7,
  in place, so no other header line moves; the fixture's header line `:1` says it runs. Every
  pin R19 joins on the candidate gains it (M1 at least, measured), and the comment records the
  measurement. `prose-lint`'s two hash cells are re-recorded from the candidate. Phase 122's MN
  predicted string takes the set measured on the candidate (`s1` added, by §4's M4 cell), its
  named cells (`:174`) unchanged.
- **Size:** S, about 40 one-line edits.

Steps 1 to 3 are one build: `build-new`, the gate (step 4's Phase 124 written and run against
the candidate, Phase 57 with its re-pinned sets, Phase 58 with the new corpus cells, Phase 122
with its rows at their pins), promote, generations from the same blob, a
non-empty check before every `cmp`, a stop at `C4`
(`docs/definitions/working-discipline.md:19-53`). A comment-only edit counts. The design
measured `C1 == C2` on the prototype (`F1 == F2`, and `G1 == G2` with `E322`'s shape), because
the compiler holds no local head called at a `q0` domain and no `q0` field. `C1 != C2` here
falsifies that measurement: stop and report it as a `revisit` trigger on the design, even though
a later `C2 == C3` would otherwise read as a correct build.

### Step 4: the gate
- **Target:** `tools/test/samples/le60/` (new), `tools/test/erase-q0.sh` (new),
  `tools/test/run-tests.sh` (one line).
- **Change:**
  - fixtures from the archives: `f2`, `f4`, `f6`, `f9`, `f10`, `f12`, `f13`, `g32`, `g32l`,
    `f8`, `tw` and the controls `f2c`, `f4c`, `f6c`, `f9c`, `f12c`, `f13c` (`le60/p/`); `s1`,
    `s1c`, `c4`, `f14`, `q4` (`le60b/p/`).
  - `layout-unit.prog`, importing `lowering/compile-front` as `prog/e186-capture-fields.prog:50`
    does: over `f13`'s declaration `(tri (0 a I64) (b I64) (c I64))` it calls `datas->n` and
    `term->ncore (build-ermap sig)` on a construction of `tri` from three literals, and exits 0
    when the constructor's `ftys` has two entries, its `qs` is `(0 2 2)` and the `nc-con` holds
    two arguments; 1, 2 or 3 at the first that fails.
  - the front end follows `tools/test/closure-dispatch.sh`: a scratch `lib/` per mutant, each
    needle edit refused unless it matches once and changes the file, each mutant compiler built
    from `prog/compiler.prog` over its scratch `lib/` by the promoted compiler, each fixture
    compiled and run under `timeout 5`, one at a time. Mutants: **M1** `q0-blank` returns its
    arguments unchanged; **M2** the `t-con` arm keeps every argument; **M3** `tail-branches`
    binds by `append-binders` with no placeholder, as today; **M4** `E322`'s arm typing by
    constructor name alone, `E322`'s own MN edit (`tools/test/arm-own-type.sh:105-106`) applied
    over this build; **M5** Shape F2 in
    `compile-front.chiral` (`field-tys->n` lowers a `q0` field at `nt-word`, the `t-con` arm
    replaces its argument by `(nc-lit-i 0)`), compiled into `layout-unit.prog`'s own blob.
  - `run_phase 124 "the lowering erases every position the kernel erases (E325)"   erase-q0.sh`.
- **Size:** M: twenty-two fixtures of three to fifteen lines, a unit program of about 50, a
  front end of about 110, four mutant compiler builds at about 650 MB peak each, serial.

## 4. Conformance gate

- **Baseline:** at HEAD with `E322` promoted, every `f` row, `c4`, `f14` and `q4` run until
  `timeout 5` (124); `g32` and `g32l` refused, `call target not lowered: go`; `s1`, `s1c` and
  the six controls exit 7; `f8` refused `higher-order application`, `tw` refused `call target
  not lowered: go`. Phase 57's R19 reads refused. ⚑ Measured on `9a34400c`, 2026-11-18: every
  cell above as stated (§7). On the base the queue sets, after `E323`, `f8` exits 7 (E323 SPEC
  `:23`); step 0 reads it there. `layout-unit.prog` does not compile against
  HEAD's library, which has no `build-ermap`; M5's reading is HEAD's layout.
- **Expected:**

| row | promoted | M1 | M2 | M3 | M4 | M5 |
|---|---|---|---|---|---|---|
| `f2`, `f6`, `f12` | 7 | 124 | 7 | 7 | 7 | |
| `c4` | 7 | 124 | 7 | 7 | 7 | |
| `g32`, `g32l` | 4 | refused | 4 | 4 | 4 | |
| `f4` | 7 | 7 | refused | refused | 7 | |
| `f9` | 7 | 7 | refused | 139 | 7 | |
| `f10` | 7 | 7 | refused | refused | 7 | |
| `f13`, `f14`, `q4` | 7 | 7 | refused | 7 | 7 | |
| `s1` | 7 | 7 | 7 | 7 | 0 | |
| `s1c` and the six controls | 7 | 7 | 7 | 7 | 7 | |
| `f8` | 7, `E323`'s (refused, named, if `E323` has not landed) | | | | | |
| `tw` | refused, named | | | | | |
| `layout-unit` | 0 | | | | | 1 |

  The phase reads red unless every promoted cell holds and every mutant breaks at least the
  cells the ledger row names: M1 `f2`, `f6`, `f12`, `c4`, `g32`, `g32l`; M2 `f4`, `f9`, `f10`,
  `f13`, `f14`, `q4`; M3 `f4`, `f9`, `f10`; M4 `s1`; M5 the layout row. Other mutant cells are
  the design's prediction; a mutant meeting its named cells and differing elsewhere is reported
  and the phase stays green. Phase 57 reads green with R19 at exit 7 and its red sets re-pinned on the candidate.
- **Named phase:** Phase 124, `tools/test/erase-q0.sh`.
- **Mutant:** M1 puts back the computed argument at a local head and reddens the dispatch
  rows; M2 keeps every constructor argument against the kept field types and refuses every
  field row; M3 drops the arm placeholder, so an arm reading the erased binder refuses and
  `f9`'s immediate path crashes; M4 puts back the first-match arm typing and `s1`'s placeholder
  reaches a closure that reads it. `f13`, `f14` and `q4` pass under M3 because the misaligned
  environment reads the same value (design §7), so as run rows they are falsified by M2 alone,
  by refusal; the layout row and M5 close them as layout rows, since a slot kept at 0 passes
  every run row and fails the layout reading.
- **Done when:** Phase 124 reads green on the promoted compiler with all five mutants red on
  their named cells, Phase 57 green with R19 re-recorded and every red set it joins re-pinned,
  Phase 122 green with MN's predicted set as measured, the build converged at `C1 == C2`, and
  `prose-lint`'s corpus row holds new hash cells with its verdict and observation unchanged.

## 5. Residue and links

- **Deliberately unbuilt:** a lambda-headed redex, `LE57` (which folds `LE61`) and its element
  `E323`; typing a nested case's, a primitive-application scrutinee's or an inner lambda's
  binders, where L1 writes no literal and the application stays refused, `LE62`
  (`docs/arcs/lowering-and-emit-arc.md:703`); the grade comparison on zero over the lowered
  references, `E326`; a per-pass value check, `enforcement/N23`. GAP-32
  (`records/lenses/gaps.md:439`) closes with this build, and the build's close marks it.
  `[[banks/erasure]]` shard A (`docs/banks/erasure.md:78`) becomes true of the emitted code and
  is named for a `doc-audit`. The arc's requirement 8 cites `compile-front.chiral` lines from
  2026-10-07 that have moved (design §7), the arc's to repair. Idris 2's compiled treatment of an
  erased argument at an unknown head, owed to `research`.
- **Follow-on:** `E326` (`emitted-speed/X12`), `emitted-speed/X15`, `enforcement/N84` (cited,
  another lane's); `E294`'s count, carried by whichever of the two lands second.
- **Related:** [[arcs/parts/lowering-and-emit-LE60]], [[arcs/parts/lowering-and-emit-LE42]]
  (`E322`), [[arcs/parts/lowering-and-emit-LE40]] (`E294`), [[arcs/parts/emitted-speed-X12]],
  [[arcs/lowering-and-emit-arc]], [[banks/erasure]], `E256`, `E100`, `E300`, `E83`, `E310`,
  `E316`, `E323`, GAP-32, PRB-188, [[working-discipline]].

## 6. SPEC audit, 2026-11-18

`pipeline-audit` at SPEC level, on `a3e42ece`. `lib/` is unchanged since `887ce564` (`git diff
--stat 887ce564..HEAD -- lib` is empty). Every compile and run went through
`tools/contain/contain.sh -m 1024`, one at a time.

**Verdict: PASS.** No blocking finding.

### Re-runs

- The build rule on the prototype. `G1` rebuilt from `le60b/tree/` over HEAD's `lib/` (the
  archive holds the nine changed files and omits ten `.port` and other unchanged files) by the
  shipped binary: 2,101,624 B, peak 649 MB, as design §2 records. `G1` compiling the same blob
  gives `G2`, non-empty, `cmp` equal, peak 651 MB. `C1 == C2` holds on the prototype.
- On `G1`: `s1`, `q4`, `f14`, `c4` and Phase 57's R19 fixture `e256_erased_arg` each exit 7.
- Phase 57's pins against R19. Mutant compilers built from `G1`'s tree with Phase 57's own
  needles (`tools/test/closure-dispatch.sh:136`, `:151`): under M1 R19 exits 0, under M13 it
  exits 7. Phase 57 pins every mutant on its whole red set (`prog/gate-closure-dispatch.chiral:44-47`),
  so R19 running reddens M1's pin unless the build re-pins it. The other thirteen are unmeasured
  here and the build measures them.

### FIXes applied

1. §1: design §5 is `:358-366` and the rejections of L2 and F2 `:362-364`; the SPEC cited the
   question table.
2. §2: Core's Pi is declared at `lib/surface/surface.chiral:61`; `closconv.chiral:72` is a pattern
   in a walk.
3. §2: `compile-front.chiral:11-12` says `compile-front` cannot import `lower`; the row now names
   the `Term` collision both ways.
4. §2 and step 2: `emap-get`'s def at `:132` recurses on the list's tail, so retyping it to
   `ErMap` takes an appended list walker.
5. §2, step 3, §4 and the sibling table: R19's Phase 57 red sets, the fixture's header line, and
   `:34` edited in place. `E323` re-pins six sets in the same pin lines `:370-378`, so the two
   SPECs share `:348-379` and whichever lands second re-measures all fifteen sets.
6. The build paragraph names what "the gate" runs before promote.

### Checked and holding

- Hand-written readers of a constructor's fields by position: the eight `dctor` patterns and one
  construction in `lib/`, six `ndctor` patterns in `prog/e186-capture-fields.prog`, one each in
  `e256-closure-dispatch.prog`, `e258-seal-probe.prog` and `op-probe.prog`, 21 constructions in
  `e265-transparent.prog` and four in `tal-check.sh`, all named in step 3; a grep of `lib`, `prog`
  and `tools` finds no other. `tools/test/transparent.sh:102` names `dctor-one-field` at a call
  site the build leaves alone. `e186-r4` pairs source fields with `ftys` by position, on `$clo`
  alone, which declares no `q0` field. No mutant needle under `tools/test/` matches a line this
  SPEC edits; Phase 57's M5 needle `:1256` is untouched.
- Phase 124 is free: `run-tests.sh` stops at 100 (the working tree adds 46), and nothing under
  `docs`, `records`, `tools` or `.planning` names 124 outside this SPEC.
- `run-tests.sh` against `E322` (122) and `E323` (123): one appended line each, no collision.
- Gate rows and mutants against design §6: every cell of §4's table matches the design's
  measured or predicted reading; M5 adds the layout row the design's §7 left as a pass under M3.
- Citations of §1, §2, §3 and §5 resolve, with the five FIXed above.
- Residue: `E322`, `E294`, `E323`, `E326`, `E83`, `E300`, `E310`, `E316`, `E256`, `E100` are minted.


## 7. Revisit, 2026-11-18: `E322` built, `E328`'s order, `E260`'s mark

Re-taken at `HEAD` `f0dbe7a7`, binary `9a34400c` (`E322`'s, 2,113,912 B). `lib/` moved under this
SPEC four times since its audit at `a3e42ece`: `E261` (`ac52688e`), `E314` (`7ca76a97`), `E260`
(`2409f649`) and `E322` (`6fd43edc`). `lower.chiral`, `check.chiral`, `lowspec.chiral`,
`ssa.chiral`, `compile-back.chiral`, `prog/gate-closure-dispatch.chiral` and
`tools/test/closure-dispatch.sh` are unchanged since the audit.

**What moved, each corrected in place and marked ⚑.** The blocking condition is met. `c-pi`
carries a sixth field, so step 1's pattern binds it. `compile-front.chiral`'s lines from `:29`
sit one lower. `parse.chiral:586` is `:604`, and `kernel.chiral`'s `qeq` and arm-count lines are
`:846`, `:1036`, `:1679-1680`. The queue's order puts `E315` b to d, `E328`, `E316` and `E323`
ahead of this build, which settles which side re-measures Phase 57's sets and moves `f8` to
`E323`'s 7. `E322`'s Phase 122 joins the gates the candidate reads.

**`E328`'s reach.** `build-ermap` reads the globals through `build-emap` alone, a type reader,
so this element writes no `GBody` spelling and no `gb-declared` arm. The one shared line is
`peel-globals`' declare (`compile-front.chiral:361`), whose `em` slot this element retypes and
whose entry slot `E328` respells. No fixture of §4 and no R19 source holds a `declare` (grep of
the two archives' `p/` and `e256_erased_arg.prog`), so `E328`'s install law moves no baseline
cell.

**Held at `HEAD`:** `closconv.chiral:1218`, `:1250-1262`, `:1256`, `:1259`, `:72`; `lower.chiral`
`:170`, `:208`, `:282`, `:309-310`, `:336`, `:390`, `:416-426`, `:454-467`; `erase.chiral:56-67`,
`:57`, `:81-83`, `:87`, `:111`, `:217` (`E261`'s three lines sit at `:340`, below them);
`check.chiral:115`, `:306`; `lowspec.chiral:69`; `ssa.chiral:52`; `compile-back.chiral:76-77`;
`compile-front.chiral:11-12`; `surface.chiral:61`; `data.chiral:32`; `sexp.chiral:72-74`;
`prog/e186-capture-fields.prog:18`, `:50`, `:171`, `:180`, `:213`, `:231`, `:246`, `:259`
(`E260` edited three other lines in place); `e256-closure-dispatch.prog:63`;
`e258-seal-probe.prog:45`; `op-probe.prog:63`; `e265-transparent.prog`, 15 lines; `tal-check.sh:170-178`;
`transparent.sh:102`; `gate-closure-dispatch.chiral:34`, `:44-47`, `:194-195`, `:330`, `:343`,
`:348-362`, `:365-379`; `closure-dispatch.sh:136`, `:141`, `:151`; `corpus.tsv`'s `c22_written`
(`:35`) and `prose-lint` (`:37`) rows; E294 SPEC `:255-256`; the design `:358-366`;
`emitted-speed-X1.md:305`; `enforcement-arc.md:1691`; `lowering-and-emit-arc.md:703`;
`gaps.md:439`; `erasure.md:78`; `working-discipline.md:19-53`. Every new name of §3 is free in
`lib/`, `prog/` and `tools/` (`ErMap` only as `:129`'s comment), and `E322`'s `arm-keep`,
`arm-survivors`, `arm-head-dn`, `arm-dn`, `arm-ctx` are in `closconv.chiral`.

**Measured**, each under `tools/contain/contain.sh -m 1024 -t 900`, one compile at a time, peak
under 65 MB:

- §4's baseline column on `9a34400c`, the fixtures from the two archives, each compiled by
  `bin/chirality compile` and run under `timeout 5`: `f2`, `f4`, `f6`, `f9`, `f10`, `f12`,
  `f13`, `c4`, `f14`, `q4` exit 124; `g32`, `g32l` refused `call target not lowered: go`; `f8`
  refused `higher-order application`; `tw` refused `call target not lowered: go`; `s1`, `s1c`
  and the six controls exit 7; R19's `e256_erased_arg.prog` refused `call target not lowered:
  usep`.
- The archived prototype `le60/proto.diff` applies to `HEAD`'s `lib/` by `patch -p0`, every hunk
  clean, `compile-front.chiral`'s four at offset 1. Over that scratch `lib/`, a probe root
  importing `lowering/upper/closconv` and calling `q0-blank` on a two-domain Pi whose first
  domain is `q0` refuses at load, `branch binds the wrong number of names`; with the pattern at
  six fields it compiles and exits 7, the first argument blanked and the second kept.

No compiler was built, and no mutant, phase or gate ran. `G1 == G2` stays the audit's
measurement on the pre-`E260` tree; step 3's build re-measures it. Record:
`records/lowering-and-emit.md` LE-15.
