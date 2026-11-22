---
element: E387
slug: every-lambda-literal-lifted-global
title: **Every lambda literal lowers through a lifted global**
design: arcs/parts/lowering-and-emit-LE82.md
status: audited
updated: 2026-11-22
---

# E387 SPEC: **Every lambda literal lowers through a lifted global**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/lowering-and-emit-LE82.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Read at `HEAD` `7d342504`, 2026-11-22. `git status --short lib/` is empty, so every
`lib/` line cited here is `HEAD`'s. Probes ran with `bin/chirality` through
`tools/contain/contain.sh -m 1280`, peak 55 MB; sources, outputs and the runner are in
`records/probes/session-5ac3cc62-e387-spec.tar.xz`. The design's own archive,
`records/probes/session-5ac3cc62-le82.tar.xz`, holds no file (108 B), so `o1` to `o5` and
`h1` to `h5` were recovered from the design run's scratch directory and archived here
with the audit's probes. The SPEC audit re-ran o1 to o5, h1 to h5, a8, a12, o9, prb49,
cn-field-lam-bare1, hcn1 and hprb49 at the promoted binary under `-m 1280`, peak 55 MB,
each as §2 states (`records/probes/session-5ac3cc62-e387-audit.tar.xz`). The roster row reads `specced` at `e2b16ed7`
(`docs/arcs/lowering-and-emit-arc.md:723`).

## 1. Deliverable

- **After this runs:** every lambda literal the kernel accepts, outside a def's leading
  chain and outside an application head, reaches `E256`'s closure sum as a `cs-g` site
  of a lifted global `#(lam:<n>:<owner>)`: a literal in a constructor field, at a
  polymorphic or extern slot, nested in another literal, over an erased domain, or
  capturing an arrow or a let-bound value lowers, and `cs-lam` is gone.
- **Chosen shape:** Shape B, `lam-lift` at `closconv-sig-x`'s entry after `arity-adapt`,
  every round (design §5, decisions 1 to 10). Not re-argued.
- **Non-goals:**
  - a literal at an application head: `LE91` (`E400`) after `seal-erase`, and `E323`'s
    R1 to R4 before it (design ⚑ at `:600`);
  - a literal whose arrow or capture type `lam-lift` cannot read: it stays and reaches
    `lower.chiral:304` as today (design §5 step 5), with no new skip site;
  - `use41`'s arm (C6b, `LE83`), `run`'s seal over a variable block (C10, `LE86`),
    `seal-bld2`'s missing routine (C8x, `LE84`);
  - removing `x64` from the compiler image (`LE30`'s reachability prune).

## 2. What the code forces

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| where `lam-lift` lives | a new module beside `closconv-driver`, or in it (§6 ledger row) | `lam-lift` needs `term->core` (`closconv-driver.chiral:36-60`), `build-sigv` (`:94`) and `core->term` as `rewrite-one` uses it (`:285-296`); the driver calls it. A module between the two would import the driver and be imported by it | constrains: `lam-lift` goes in `closconv-driver.chiral`, between `rewrite-defs` (`:299-302`) and `app-glob` (`:304`) |
| the Sig `lam-lift` walks | Core, with `ty-of`, `remap`, `callee-doms` | `sig-globals` is `(List (Pair Str (Pair Term Term)))` (`:71-74`); `SigV` is Core (`closconv.chiral:418`) | constrains: `lam-lift` builds its own `SigV` with `build-sigv`, walks each def as `term->core` of its body, and writes a changed def back with `core->term`, as `rewrite-one` does; an unchanged def keeps its `Term` pair untouched. The round's main `build-sigv` (`:319`) then reads the lifted Sig |
| re-addressing the global's type "over `remap`" (§6 size) | `remap` moves a literal's captures onto the global's binders | `rm` passes a `c-pi` through untouched (`closconv.chiral:158`), and a `c-ann`'s type with it (`:152` recurses into a `c-pi` that `:158` stops). The global's type is `Pi` over capture types and the literal's arrow, which name captures under `c-pi` binders | constrains: `rm`'s `c-pi` arm recurses, `(c-pi q (rm s d e) n (rm s d dom) (rm s (+ d 1) cod) m)`, as `fi` already does (`:72`); the pass-through comment (`:154`) narrows to rows, lits, globals and prims. Every other `remap` caller (`g-subst`, `u-subst`) reaches a `c-pi` only inside an annotation, where today's untouched index is wrong |
| a row variable | captures closed under the free indices of their types | `fi` counts no index under a `c-row` (`:81`) and `rm` passes one (`:159`) | constrains: a literal whose arrow or capture type holds a `c-row` with a non-empty `vars` list is left in place (design §5 step 5, "cannot read"); no census root has one |
| `c-inst` "beside `remap`" | a Core substitution exists to build on | `closconv.chiral` has index-to-index maps alone (`subst-get` `:122`, `rm` `:137`, `g-subst` `:949`, `u-subst` `:1408`); none puts a term at an index | constrains: `c-inst` is a new walk: `rm`'s shape, its `c-var` arm putting the argument (its free indices shifted by `d` through `remap` over `free-indices`) at index `d` and lowering every index above it by one, and recursing through `c-pi` as `rm` will |
| `ty-of`'s constructor arm | `targs` solved as the kernel's `solve-con-params` solves them (`kernel.chiral:1454`, `:1482`) | `SigV`'s ctor map holds field types per (data, ctor) and drops the data's parameters (`d-datas->cmap`, `closconv-driver.chiral:91-92`, `(data-decl dn ps cs)`); the kernel solves a parameter from a field whose declared type is that bare parameter (`kernel.chiral:1500-1508`) and refuses an inferred constructor with one left unsolved (`:1452-1455`) | constrains: `SigV` gains `(dpars (List (Pair Str I64)))`, each data name with its parameter count, built from `sig-datas` in `build-sigv`; it joins `:418` last, after `E327`'s `prims` if that has landed, and every `sigv` pattern (six at `HEAD`: `closconv.chiral:418`, `:434`, `:436`, `:438`, `:905`, `closconv-driver.chiral:94`) gains it. The arm answers `(c-tcon h targs)` when every slot is set from a bare-parameter field's argument by `ty-of`, `(c-tcon h nil)` at zero parameters, and `none` otherwise |
| a case arm's field quantity | `sig-datas`, "field quantity included" (§5 step 1) | the ctor map drops `q` (`d-field->core`, `:80`) | constrains: `lam-lift` reads each arm's fields from `sig-datas` itself, `(field q fn fty)`, for the binder's quantity; the types come from the same declaration, instantiated by the scrutinee type's `c-tcon` arguments through `c-inst` |
| quantity 0 for a capture "that occurs only in a type" (§5 step 4) | readable from the literal | `free-indices` counts type positions and term positions alike (`fi`, `:63-86`) | constrains: a second walk, `fi-rt`, `fi`'s shape that does not descend into a `c-ann`'s type, a `c-pi`, a `c-tcon`, a `c-refine` or a `c-type`; a capture absent from `fi-rt` of the literal takes quantity 0 |
| a lifted capture's `Pi` | "type `Pi` over the captures at those quantities" | `c-pi` carries `eff` and a mark `m` (`surface.chiral:61`); `build-pis` gives every `Pi` before the last `crow-empty` (`:175`), and `m` 2 is the unmarked arrow | constrains: each capture's `Pi` is `(c-pi q crow-empty "_" ty cod 2)`; the literal's own arrow keeps its `eff` and `m`, so `E260`'s `=>1` survives (a8, h8) |
| `arity-adapt`'s per-def step | `E390` builds first and exposes one (§5 step 4; `lowering-and-emit-LE81.md:266-267`) | `E390`'s SPEC (draft, `abd38a92`) names it: `arity-adapt (-> Sig (Pair Sig (List (Pair Str I64))))` and its per-def step `aa-def (-> Term Term (Pair Term (Maybe I64)))`, which `lam-lift` calls (`E390` SPEC `:150-151`) | constrains: `lam-lift` takes `arity-adapt`'s first component and hands `aa-def` each lifted global as `core->term` of its type and body; step 0 confirms both names on the promoted tree. If `E390` lands with no per-def entry, that is a `revisit` of `LE82`'s decision 2 with this SPEC as trigger, since the design's basis for "after" (`LE81`'s push) is gone (design ⚑ `:598`) |
| collect at every value position (step 7) | a `c-global` arm in `cwalk-struct` calling `fv-own` | `cwalk-struct` falls through for a global (`closconv.chiral:769`); `cwalk-app` walks the head by `cwalk ... none (app-head t)` (`:787`), which would then register a head. After `E384` the head can be an annotated global, `app-head-x` (E384 SPEC step 2) | constrains: `cwalk-app` skips the head walk when `(app-head-x t)` is a `c-global`. `scan-fvargs` stays: its sites and the new arm's are one key, `(g, 0)`, and `site-setdefault` keeps the first (`:599-600`), so argument and field order is unchanged. The arm also reaches a global at a let value, a case arm or default, an annotation's body and a lambda body, which nothing registers today. A global seen only there refuses today (`reference stays upper`); one seen there before its first argument or field now registers earlier, and `site-setdefault` conses it in front (`:600`, the comment at `:598` notwithstanding: the driver numbers families and sites by list position, `u-gctors` and `gctor-name`, `closconv-driver.chiral:199`, `:235-236`). Such a program lowers today and its `$clo` order can move with no literal in it; §4 measures it |
| the closure-free arm | (silent) | `closconv-sig-x`'s `nil` arm returns the Sig it was given (`closconv-driver.chiral:324`) | constrains: both arms ship `lam-lift`'s Sig, as both ship `arity-adapt`'s (`LE81.md:265-266`). A literal in a poisoned family then refuses as `#(lam:<n>:<owner>)`'s partial application or reference, a named owner, where today it reads `lambda stays upper` |
| the unreferenced drop (§5 step 6) | `sp-refd` reached from the driver | `prune-live` and `drop-pruned` (`specialize-singleton.chiral:227-228`) take a name list and a global list; the driver does not import that module; no name in it clashes with `closconv`, `closconv-driver` or `lowspec` (compared this run) | constrains: the driver imports `lowering/upper/specialize-singleton`, and the `cons` arm applies `(drop-pruned (prune-live all lifted) all)` to the rewritten globals and dispatchers. A dead lifted global named by another dead one survives with it; that costs a copy and moves no exit |
| the retirement set (§5 "read off callers at SPEC time") | `cs-lam`, `ckey-lam`, `reg-lam`, `lam-lit`, `lam-con`, `cwalk-descend`, `lam-subst`, `cap-subst`, `fob`, `captys-ok`, the `cs-lam` arms | callers read over `lib/`, `prog/`, `tools/test/`: `own-subst` and `shift-nonneg` are read by `lam-subst` alone (`:985-986`); `cap-subst`'s other mentions (`:1001`, `:1394`) are comments, and `:1001`'s drops it; `map-ctxget`, `unwrap-somes`, `mk-fields` by `reg-lam`, `lam-con` and `site-dspecs`' `cs-lam` arm alone; `vars-of-kept` by `lam-con` alone (`:1215`); `fob-list`, `fob-arms` by `fob` alone; `is-tykind` also by `field-erased?` (`:693`), kept; two `_wip` samples name `cs-lam` and `lam-lit` in comments only | agrees, with the set widened to those helpers (§3 step 2) |
| `cn-field-lam-bare` at 42 (§6 ledger row) | a fixture that lowers once lifted | refused at load today: *"a closure captures a linear value into an arrow at quantity omega"* (`E260`); its field is `(1 k (=> Cond Step))` | constrains: the fixture is its `E260`-legal twin, the field `(=>1 Cond Step)`: refused today as `compile-main: ... higher-order application`, its hand-lifted form (`hcn1`) exits 42 |
| PRB-49's fixture at 7 | lowers once lifted | refused today, `lambda stays upper`; its hand-lifted form (`hprb49`) exits 7 | agrees |
| every other probe | design §2's tables | re-run at `HEAD`: o1, o2, o3, o4r, o5, a6, a7, h9, h9a and `cn-nested-lam-bare` exit 1 (o1 `higher-order application`, the rest `lambda stays upper` or `reference stays upper: inc`); o9 6, o4n 5, a8, a11, a12, h8, h8w 42; h1 to h3 42, h4r 5, h5 7; `e256_lam_names_refused` 3 | agrees |
| `u-site-ok`, `arm-body`, `rw-app-disp`, `gcon-try` | the `cs-g` path builds and finds a lifted global's site unchanged | each keys and builds by `(g, k)` and the global's telescope (`closconv-driver.chiral:181-184`, `closconv.chiral:1063-1077`, `:1264-1283`, `:1288-1299`) | agrees |
| the label | `lbl-lam n owner` beside `lbl-lift` | `label.chiral:17` holds `lbl-lift`'s form; no `lam` kind is taken | agrees |

**Lines the siblings move.** `E384`, `E395` and `E390` edit `closconv.chiral` and
`closconv-driver.chiral` before this row (`LE81.md:465-473`, `LE82.md:481-523`). The `E384`
column follows `E384`'s SPEC step 2 (one line added above `st-add-ho` at `:636`, three for
`app-head-x` and `head-ty` after `:500`, `u-akey`'s declaration leaving `:1218`) and agrees
with `E395`'s table (`E395` SPEC `:104-130`); `E395` moves nothing below `:1384` that this
row cites. `E390`'s SPEC is draft and moves `arity`, `def-ctx`, `g-param-specs` and the driver
again; step 0 re-reads every anchor by its text.

| file | cited here | at `HEAD` | after `E384` and `E395` |
|---|---|---|---|
| `closconv.chiral` | `rm`'s pass-through, `c-pi` arm | 154-162 | 154-162 |
| | `fob`, `fob-list`, `fob-arms` with their comment and declares | 368-374, 387-409 | unmoved |
| | `SigV`; `sv-type`, `sv-def`, `sv-ctors` | 418; 433-438 | unmoved (`E327` edits `:418`) |
| | `ty-of` | 486-500 | unmoved; `app-head-x`, `head-ty` follow it |
| | `take-doms`, `callee-doms` | 502-516 | 505-519 |
| | `Csite` comment and data | 560-570 | 563-573 |
| | `csite-key-eq`'s `cs-lam` arm | 589-590 | 592-593 |
| | `map-ctxget` to `mk-fields` | 655-678 | 659-682 |
| | E100 comment naming `cs-lam`, `lam-con` | 679-688 | 683-692 |
| | `reg-lam`, `lam-lit` | 699-727 | 703-731 |
| | `cwalk-descend`'s declare; `cwalk`; `cwalk-descend` and its comment | 732; 745-750; 752-758 | 736; 749-754; 756-762 |
| | `cwalk-struct`; `cwalk-app` | 760-769; 780-787 | 764-773; 784-791 |
| | `fv-own`, `fv-site`, `scan-fvargs` | 820-844 | 824-848 |
| | `collect` | 903-905 | 907-909 |
| | `own-subst` to `lam-subst`, with the comment above | 952-986 | 956-990 |
| | `arm-body`'s `cs-lam` arm | 1079-1080 | 1083-1084 |
| | `site-m` | 1106-1107 | 1110-1111 |
| | `Ckey`, `ckey-eq` | 1123-1135 | 1127-1139 |
| | `vars-of-kept` and its comment | 1156-1174 | 1160-1178 |
| | `lam-con` and its comment | 1196-1215 | 1200-1219 |
| | `rw` | 1226-1240 | 1229-1243 |
| | `rw-global` | 1303-1312 | 1306-1315 |
| | `site-dspecs` | 1359-1362 | 1362-1365 |
| `closconv-driver.chiral` | imports | 23-25 | unmoved |
| | `site-fields`, `site-ckey` | 150-153 | unmoved |
| | `u-site-ok` | 181-184 | unmoved |
| | the `u-dsk-fam` comment and its `_` arm | 200-202, 210 | unmoved |
| | `u-ents`' comment naming `lam-con` | 240-241 | unmoved (`E384`'s `u-maxho` lands below `u-globs`, `E395` SPEC `:118-119`) |
| | `rewrite-defs`; `closconv-sig-x` | 298-302; 314-331 | 300-304; rewritten by `E384` from `:322`, then by `E390` |

### Prior art

- **MLton**, MLTONCC under FD-144 (`records/findings.md:4691`): each lambda keyed by
  identity, MLTONCC:240-244, named MLTONCC:379, its constructor named after it
  MLTONCC:515-516, lifted by `convertLambda` MLTONCC:827-829. FD-144 states MLton's family
  as a flow-derived lambda set and no row states the identity key or the lifting; that row
  stays owed to a `research` run (design §6 residue).
- **Reynolds, Danvy-Nielsen**, FD-18: one record set per abstraction (REYNOLDS:649-651).
- **Lambda lifting**, FD-21: SELLAM:353 *"creates a new top-level definition"*, Johnsson
  1985 (SELLAM:307).
- **Queries run this stage**: `records/findings.md` for `lambda lift`, `lambda-lift`,
  `MLTONCC`, `lambdaInfo`. Nothing added since the design: no row treats a lifted
  literal's capture quantities or a substitution into a dependent codomain, which this
  SPEC builds from the kernel's own reading (`kernel.chiral:1065`, `:1433-1508`).

## 3. Change plan (ordered, commit-sized)

Each step lands whole. Steps 1 and 2 are one compiler build. One lib-touching build in
flight; a build on an older base re-runs on `HEAD` before it lands.

### Step 0: preflight, no commit

- `E384`, `E395` and `E390` built and promoted (`git log -- lib/lowering/upper/`); if one
  is not, stop: this row lands after them (`LE81.md:465-473`). Read whether `E327` and
  `E323` are built; each is optional here and changes only the census (§4).
- Re-read every anchor in the table above by its text. Confirm `arity-adapt` and `aa-def`
  at the signatures §2 quotes; a missing per-def entry is the `revisit` named there.
- Record the promoted binary's hash and size, `prog/compiler.prog`'s ELF size, and the
  suite's line as the baseline (`tools/test/run-tests.sh`, contained). Record the ELF of
  every census program root and every suite fixture that lowers, for §4's byte compare.
- Re-run the archived probes at the promoted binary; each must match §2's "every other probe"
  row and the two fixture rows above it, `E390`'s flips aside (`LE81.md:476-492`).

### Step 1: the fixtures and Phase 183, at the promoted binary

- **Target:** `tools/test/samples/e387/` (new), `prog/gate-lam-lift.chiral` (new),
  `tools/test/lam-lift.sh` (new), `tools/test/run-tests.sh`.
- **Fixtures**, each the archived probe's text with a header line naming its row:
  `l1_field_cap` (o1), `l2_nested` (o2), `l3_poly_slot` (o3), `l4_erased_dom` (o4r),
  `l5_arrow_cap` (o5), `l6_prb49_box` (prb49), `l7_field_lin` (cn-field-lam-bare1),
  `l8_nested_bare` (`_wip/cn-nested-lam-bare.prog`, copied), `l9_let_int` (a6),
  `l10_let_con` (a7), `l11_let_lit` (o9), `l12_let_global` (h9), `l13_let_ann_global`
  (h9a), `l14_lin_cap` (a8), `l15_poly_let` (a11), `l16_data_arm` (a12); and two written
  here, each with a hand-lifted twin run at the promoted binary as `hcn1` and `hprb49`
  were: `l21_ty_cap`, a literal at an `(-> A A)` slot of a polymorphic callee capturing
  the type binder `A` and an `A`-typed value with a runtime binder between them and the
  literal, so the lifted type names a capture under the literal's `c-pi`; `l22_type_cap`,
  a literal whose arrow names a runtime binder of its owner (a refinement or a type
  index) that its body does not read, so `fi-rt` leaves it at quantity 0. A twin that does
  not lower stops step 1 and is reported, since the row it carries has no fixture.
- **The judge**, in the form of `prog/gate-closure-dispatch.chiral` (rows read from
  stdin lines, `gj-run` deadlines, `tools/test/judge.sh`'s `judge_build`):
  - L1 to L16: each fixture compiled by the compiler under test and run; exit 42, 42, 42,
    5, 7, 7, 42, 42, 42, 42, 6, 6, 6, 42, 42, 42.
  - L17: `tools/test/samples/e310/p2_lift.prog` prints `v 2 101`, and its compile's
    skip list names no `g`.
  - L18: o1's ELF size equals the size pinned at the build (step 3).
  - L19: `prog/compiler.prog`'s skip list names no `x64`; L20:
    `prog/e259-region-buffer.prog`'s names no `listing`. Read from the compile's skip
    list as Phase 57's admission rows read theirs.
  - L21: `l21_ty_cap` exits as its twin did; L22: `l22_type_cap`'s ELF size equals the
    size pinned at the build, as L18.
- **The driver**, in `closure-dispatch.sh`'s form: fixtures resolved once, the base
  revision's binary as M0 (`git show $E387_BASE_REV:bin/chirality-bin`, defaulting to
  the commit before step 2), and the mutants of §4, each a compiler from
  `prog/compiler.prog` over a scratch `lib/` with one needle edit refused unless it
  matches once and changes the file.
- **`run-tests.sh`:** `run_phase 183 "every lambda literal lowers through a lifted global (E387)" lam-lift.sh`
  after Phase 182. Phase 181 is `E401`'s (`16e18d7c`) and 182 is `E390`'s; take the next
  free number if 183 is taken by then.
- **Measured here, before step 2:** the promoted binary reds L1 to L10, L12, L13, L17,
  L19, L20, L22 and holds L11, L14 to L16 (the §2 re-run); L21 as its twin's run says. The mutants are built only after
  step 2, since their needles are in its text.
- **Size:** M, about 215 lines: eighteen fixtures at 4 to 9 lines, the judge about 90,
  the driver about 60.

### Step 2: the compiler change

- **Target:** `lib/lowering/upper/closconv.chiral`, `lib/lowering/upper/closconv-driver.chiral`,
  `lib/lowering/label.chiral`.
- **`label.chiral`**, after `lbl-lift` (`:17`):
  `(def lbl-lam (-> I64 Str Str) (lam (n g) (lbl-shut "lam" (str-cat (lbl-i n) g))))`.
- **`closconv.chiral`, the readers `lam-lift` shares with `collect` and `rw`:**
  - `rm`'s `c-pi` arm recurses (§2); the comment at `:154` names what still passes.
  - `fi-rt`, beside `fi`: the runtime free indices (§2), about 12 lines.
  - `c-inst (-> Core Core Core)`, `(c-inst cod a)` puts `a` at index 0 of `cod`, beside
    `remap`, about 30 lines with its list, arms and atoms helpers.
  - `SigV` gains `dpars` (§2), `sv-dpars` beside `sv-ctors`, the six patterns.
  - `ty-of`: the `c-app` arm peels the head's type one `Pi` per argument, each codomain
    `c-inst`'d with that argument, where `peel-n-pi` peels bare (`:496-498`); a
    `c-lit-i` answers `(c-primty "I64")`, a `c-lit-s` `(c-primty "Str")`; a `c-con`
    answers by `dpars` and the ctor map (§2); a type former, `c-tcon`, `c-primty` or
    `c-pi`, answers `(c-type 0)` (design §5 step 1).
    With `E327` built its `c-prim`, `c-let`, `c-case` arms stand beside these.
  - `take-doms` instantiates each later domain by the arguments before it with
    `c-inst`; `callee-doms` passes the arguments. Its one other slot reader,
    `rw-global`'s slot-first try, answers as before, since the constructor map is
    shared by every arity (design §5 step 3).
  - `cwalk-struct` gains `((c-global g) (fv-own sig st ctx g t))`; `cwalk-app` walks the
    head only when `(app-head-x t)` is no `c-global` (§2).
- **`closconv.chiral`, retired** (lines at `HEAD`): `fob`, `fob-list`, `fob-arms`, their
  declares and comment (`:368-374`, `:387-409`); `app-head`'s declare at `:375` stays; `cs-lam` (`:570`) and its comment lines
  (`:562-563`); `csite-key-eq`'s `cs-lam` arm (`:589-590`); `map-ctxget`, `captys-ok`,
  `unwrap-somes`, `mk-fields` (`:655-678`); the E100 comment's `cs-lam` and `lam-con`
  clauses (`:686-688`; `is-tykind`'s declare at `:689` stays); `reg-lam`, `lam-lit` (`:699-727`); `cwalk-descend`, its comment and its
  declare (`:732`, `:752-758`), `cwalk` reduced to `(cwalk-struct sig st ctx t)` with
  its `expected` kept for its callers; `own-subst`, `shift-nonneg`, `cap-subst`,
  `lam-subst` and their comment (`:952-986`); `arm-body`'s `cs-lam` arm (`:1079-1080`; `:1078` is the `cs-g` arm's); `site-m`'s
  (`:1107`); `ckey-lam` and `ckey-eq`'s arm (`:1125`, `:1134-1135`); `vars-of-kept` and
  its comment (`:1156-1174`); `lam-con` and its comment (`:1196-1215`); `rw`'s `lam-con`
  test (`:1228-1230`), `rw` casing on `t` at once; `site-dspecs`' `cs-lam` arm
  (`:1362`); `cap-subst` out of the comment at `:1001`. `field-erased?`, `kept-count`, `is-tykind` and `ctor-of-find` stay.
- **`closconv-driver.chiral`:**
  - `(import "lowering/upper/specialize-singleton")` beside `:24`.
  - `build-sigv` fills `dpars` from `sig-datas`, `(pair dn (length ps))` per
    `data-decl`.
  - `site-fields`, `site-ckey` lose their `cs-lam` arms (`:151`, `:153`); `u-site-ok`
    loses `(_ true)` (`:184`); `u-dsk-fam` loses its `_` arm (`:210`), and the comment
    at `:200-202` states that every refused site names its global, a lifted literal by
    `#(lam:<n>:<owner>)`; `u-ents`' comment drops `lam-con` (`:240-241`).
  - **`lam-lift (-> Sig (Pair Sig (List Str)))`**, between `rewrite-defs` and `app-glob`,
    about 210 lines, returning the lifted Sig and the lifted names:
    1. a context of `(Maybe Core)` types for `ty-of` beside an `I64` quantity list;
    2. per def: the leading lambdas peeled up to its `Pi` count, binders typed and
       quantified from the telescope; the residual's expected type the telescope after
       them;
    3. the walk hands each checking position its expected type (design §5 step 2): an
       annotation its type, an argument `callee-doms`' instantiated slot, a constructor
       field its declared type from the ctor map instantiated by the expected
       `c-tcon`'s arguments, a let body, a case arm and a default the enclosing one, a
       scrutinee and a let's value none; a let binder takes `ty-of` of its value at the
       let's `q`, a case arm's binders `sig-datas`' field quantities and the
       instantiated field types (§2);
    4. a literal, `c-lam` or `c-ann` over one, at an expected arrow: numbered on entry
       in preorder within its top-level owner, its body walked first so a nested
       literal lifts first, then its captures read off the rewritten body as
       `free-indices` closed under the free indices of the arrow and of each capture's
       type, sorted outermost first; left in place when a capture's type is `none`,
       or the arrow or a capture type holds row variables (§2);
    5. the global `(lbl-lam n owner)`: type a `Pi` per capture (§2's form, quantity the
       binder's own, 0 when type-kinded or absent from `fi-rt`) over the arrow,
       re-addressed by `remap`; body a `c-lam` per capture over the literal's chain
       re-addressed the same way; passed through `aa-def` as `core->term` of each;
    6. the literal and the annotations it was peeled through replaced by the global
       applied to the captures as `c-var`s, a bare `c-global` at none.
  - **`closconv-sig-x`:** after `arity-adapt`, `lam-lift` of its Sig (the pair's first
    component) binds the lifted Sig and names; `build-sigv`, `collect` and both arms read the lifted Sig. The `cons` arm's
    globals become `(drop-pruned (prune-live all lifted) all)` over
    `(app-glob (rewrite-defs sv ka g) applies)`.
- **Size:** L. About +300 and -150 lines under `lib/`: `lam-lift` 210, `c-inst` 30,
  `fi-rt` 12, `ty-of` and `take-doms` 25, `dpars` 10, collect 4, `rm` 2, the driver's
  arms and import 8, `lbl-lam` 1; the retirement about 150 over the two files. Design §6
  sized +280/-150; the `c-inst`, `fi-rt` and `dpars` walks are the difference.
- **Build rule:** compiler source. `build-new`, test, promote, nothing replacing itself
  in place; generations from the same blob until two consecutive are byte-identical, a
  non-empty check before every `cmp`, a stop at `C4` ([[working-discipline]]). This
  changes emission, so the first agreement is `C2 == C3`; `C1 != C2` alone reports a
  correct build. Every compile through `tools/contain/contain.sh`.

### Step 3: Phase 183's pins, and the phases that move

- **Phase 183:** build the mutants (§4), pin L18's and L22's sizes and each mutant's red set in
  `gate-lam-lift.chiral`'s pinned table, run the phase green.
- **Phase 57** (`prog/gate-closure-dispatch.chiral`, `tools/test/closure-dispatch.sh`):
  R22's text (`:196`) becomes "h3c: a lifted literal `#(lam:0:unused)` whose arm calls
  `via use41` refuses by that chain, 3", its lowering-read pin re-measured; every
  `gcd-pinned` red set and size re-measured as `E384`'s step 3 did, each change named in
  the commit. No Phase 57 needle sits in retired text (`M1` to `M4` in the dispatcher at
  `:1406`, `:1441`, `:1460`, `M8`, `M15` in `site-fields->term`).
- **Phase 60** (`prog/gate-seal.chiral:173`): row V's text, today
  `compile-main: extern does not lower: lambda stays upper`, re-pinned to the line the
  promoted binary prints, which must name `run` and must not hold `lambda stays upper`;
  exit stays 1 (design §5, `LE86`).
- **Phase 123** (`E323`'s, flipped by `E390`): R7 (`L3`) exits 42 at this build, its
  literal lifted at the residual's codomain; R23 keeps 5 (`LE81.md:487-492`). Pinned from
  the run; where `E390` pinned R7 red, the pin moves here.
- **Phase 165** (E364's prune): run unchanged; `prune-live` now also serves closconv, so
  a mutant of `sp-refd` may widen its red set, re-pinned if so and named.
- **Size:** M, about 40 lines over four gate files.

### Step 4: the census, the record and the ledgers

- Re-run LE-33's skip census (`records/probes/session-5ac3cc62-lowering-inventory.tar.xz`,
  its runner over the same 35 program and 10 module roots), contained; archive the
  outputs under `records/probes/`.
- `records/lowering-and-emit.md`: a new `LE-` row with the census beside LE-33 row C7.
- `E256`'s ledger and catalog cells amended (its `cs-lam` half retired); `E387`'s
  ledger row to `built`; `E367`: if ledger 1 has landed, this commit removes each C7
  entry the census no longer shows and adds none; `lower.chiral:304`'s ledger 2 entry
  stays, owned by `E387` (design §5, `E367` SPEC `:463-480`).
- `records/lenses/problems.md`: PRB-49, PRB-137 (`:1919`), PRB-138 (`:1933`) flagged
  cleared with the fixture rows that show it; `enforcement/N78`'s row marked taken over
  by the orchestrating session.
- **Size:** S.

## 4. Conformance gate

- **Baseline:** the promoted tree after `E390`, its suite line recorded at step 0. At
  `HEAD`, Phase 183 does not exist; its fixtures' probes give §2's re-run.
- **Expected:**
  - Phase 183 green, 22 rows. The base binary (M0) reds L1 to L10, L12, L13, L17, L19,
    L20, L22, read from the step 1 run.
  - Mutants, each actually built and run, each red on the rows named and green on the
    rest:

    | mutant | the edit, in `lam-lift` or its readers | reds |
    |---|---|---|
    | MA | a constructor field handed no expected type | L1, L6, L7 |
    | MB | `take-doms` without `c-inst` | L3 |
    | MC | the body walked after the literal is lifted, so an inner literal stays in the lifted body | L2, L8 |
    | MD | each domain of the lifted arrow at quantity 2 | L4, predicted |
    | ME | a literal with an arrow-typed capture left in place | L5 |
    | MF | `ty-of`'s literal arms removed | L9 |
    | MG | `ty-of`'s constructor arm removed | L10 |
    | MH | `cwalk-struct`'s `c-global` arm removed | L11, L12, L13 |
    | MI | the unreferenced drop removed | L18 |
    | MJ | `rm`'s `c-pi` arm passing through again | L21 |
    | MK | `fi-rt` read as `free-indices`, so a capture seen only in a type keeps its binder's quantity | L22 |

    MJ is not aimed at L16: once `c-inst` instantiates `bx`'s field, a12's capture is
    `I64` and nothing in its lifted type sits under a `c-pi`, so L16 holds under MJ. MK's
    only effect is a field the closure did not need, so its row is a size. MD's L4 is a
    guess: o4r's literal captures nothing and `run` never applies `k`, so a runtime `s`
    may still exit 5. Every red set is pinned from the run, and a mutant that reds none of
    its rows stops step 3: it is re-aimed at a fixture written then and named in the
    commit, or reported to the session with the rule it was meant to guard.
  - Phases 57, 60, 123 and 165 green on their re-pins; every other phase's count as at
    step 0, Phase 183 added.
  - Literal-free programs keep their bytes: step 0 records, and step 3 compares, the ELF
    of every census program root and every suite fixture that lowers at M0. Each change is
    named as a program with a lambda literal (a `cs-lam` site retires, so o9, a8, a11 and
    a12 move) or as the walk-order move §2's collect row names; any other change stops
    the build.
  - `C2 == C3` (or `C1 == C2`); `prog/compiler.prog`'s ELF size recorded beside the
    baseline. The audit's hand-lift of `x64` moved it 2,183,551 to 2,187,647 B (design
    §2); the build reports its own figure.
  - The census: C7 in P at `unused` alone until `LE83` (e258's `compile-main` a C10
    cascade on `run`); in M at `ok`'s two until `E327`, then none (design §5).
- **Done when:** Phase 183 is green with each of MA to MK and M0 red on its pinned rows,
  the re-pinned phases are green, the build reaches its fixed point, and the census
  shows C7 only where the design says it stays.

## 5. Residue and links

- **Unbuilt here, with homes:**
  - a literal at an application head: `LE91` (`E400`), and `E323` before `seal-erase`;
  - `unused`'s arm, C6b: `LE83`; e258's `run`, C10: `LE86`; `ok` after `E327`, C8x:
    `LE84`;
  - a literal whose arrow or capture type holds a row variable stays at
    `lower.chiral:304`: no census root writes one; owed a roster row in
    `lowering-and-emit` if a root does, under the 2026-11-22 direction;
  - `x64` in the compiler image: `LE30`.
- **Owed by this run's findings:**
  - the design's archive `records/probes/session-5ac3cc62-le82.tar.xz` is empty; this
    SPEC's archive carries its probes. A `revisit` of `LE82` may repoint its citation;
  - the design's `cn-field-lam-bare` at 42 is refused at load by `E260`; Phase 183 uses
    its `=>1` twin (§2);
  - the FD row for MLton's identity-keyed, lifted lambdas: a `research` run (design §6);
  - a bank shard for how a literal becomes a site, [[banks/erasure]], after the build;
  - `E390`'s SPEC still reads "181 is left for `E387`" (`E390` SPEC `:104`); Phase 181 is
    `E401`'s (`16e18d7c`), and this row takes 183 (§3 step 1).
- **Links:** [[arcs/parts/lowering-and-emit-LE82]], [[arcs/parts/lowering-and-emit-LE81]],
  [[elements/specs/E384-every-arrow-typed-head-applies-SPEC]],
  [[elements/specs/E395-dispatcher-arm-types-arguments-dispatcher-SPEC]],
  [[elements/specs/E367-lowerings-refusal-profile-SPEC]], [[banks/erasure]], E256, E260,
  E310, E323, E327, E364, E390, E400.
