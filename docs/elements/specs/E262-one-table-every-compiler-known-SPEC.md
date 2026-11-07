---
element: E262
slug: one-table-every-compiler-known
title: **One table of every compiler-known extern's type, fixed at load**
design: arcs/parts/enforcement-N70.md
status: draft
updated: 2026-11-07
---

# E262 SPEC: **One table of every compiler-known extern's type, fixed at load**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/enforcement-N70.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

## 1. Deliverable

- **After this runs:** every name the lowering routes by its spelling is one row of a
  prelude-only leaf, `lib/lowering/tal/known-externs.chiral`, holding its declaration as
  surface text and its lowering family. `crossing-wraps` and `prim2lib-table` are
  projections of it. A declaration of a row's name loads only when it is `conv`-equal to the
  row's text elaborated in the program's own scope, and each data type or porttype that
  text names is declared as the tree declares it, linear bit included. A refusal carries
  the row's text. `E204`'s pure-crossing refusal still answers first. Every program the
  table admits emits the same bytes as before.
- **Chosen shape:** Shape B, one list carrying the type and the lowering, with Shape D,
  elaborated in `handle-extern` and judged in `load-extern` (design §5 `:284-289`). The
  textless row for a name holding a space (§5 row 11), `scope` as a `cross` row (row 7),
  `poll` cut (row 4), the pin as equality with the linear bit (§4 "The pin is equality"),
  and the two `Reason` arms (§4 "The refusal is a `Reason` arm") are the design's.
- **Non-goals:** `E82`'s `scope` row and its mark, which `E82`'s build adds (§5 row 7;
  `docs/elements/specs/E82-alloc-region-named-scope-reset-SPEC.md:192-196` waits on this).
  Extern honesty for a port extern with no row, `enforcement/N71`. Retyping `print`, `put`
  and `trace`, `enforcement/N29`, which meets this table as a rename (§5 row 8). The
  `nul-byte` collision `prog/shilpa/turn.chiral` works around (§5 row 3). A refined extern
  result trusted in general, PRB-132's sibling, which this table closes only for the 84
  names.

## 2. What the code forces

Read at `99cbb5bf`, every file by `git show HEAD:<path>`; the working tree holds `E259`'s
build in progress across `lib/module/loader.chiral`, `lib/typing/diag.chiral`,
`lib/lowering/tal/erase.chiral` and others, and none of it is read here. `E258` is built at
HEAD (`docs/elements/ledger.md:511`). One probe ran `compile` on HEAD's
`bin/chirality-bin` (sha256 `de80e2ba…`) over `git archive HEAD bin lib prog`, blobbed by
`chirality_blob_file lib:prog`, under
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/e262-spec/`.
The census was re-run by script over `git ls-tree HEAD`.

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| the leaf, `lib/lowering/tal/crossing-wraps.chiral:13-58` | a second prelude-only leaf beside it, visible to the erase image, the loader and `sys-linkage` (§4 B) | the file imports `prelude/prelude` alone (`:11`); the loader (`lib/module/loader.chiral:15`), erase (`erase.chiral:23`) and `sys-linkage` (`lib/lowering/tal/sys-linkage.chiral:24`) import it; `sys-bindings` is already a computed nullary def over it (`sys-linkage.chiral:93`) | agrees. `crossing-wraps.chiral` imports the new leaf and keeps `crossing-wraps` and `cw-lookup` as names, the first now `(kx-cross-pairs known-externs)`, on `sys-bindings`'s precedent |
| a row's fields | `(name, text, family)` (§4 B) | the leaf may import only `prelude/prelude`, so a family cannot carry erase's `Op` (`lib/typing/erased-nf.chiral`) or lowering's `TalSig` (`lib/lowering/upper/lower.chiral`) | constrains: a family is `(kf-op)`, `(kf-lib (target Str))`, `(kf-cross (wrap Str))` or `(kf-pass)`. `op-parse` (`erase.chiral:91-108`) stays erase's map from an `op` row's name to `Op`, and `prim-table` (`compile-back.chiral:62-64`) stays where `TalSig` is. Neither routes a name without a row: `erase-prim` reaches `op-parse` only from an `op` row, and a `prim-table` key with no row cannot lower, since erase refuses it. The judge reads both files' text and checks each name against the leaf (§4 T3, T4) |
| a textless row | a row with no text, admitted only when its name holds a space (§5 row 11) | a `Str` field cannot carry that rule as a type | constrains: two constructors, `(kx-typed (name Str) (text Str) (fam KFam))` and `(kx-made (name Str) (fam KFam))`, with the space rule read by the judge off the leaf's text (§4 T1). At HEAD no `kx-made` row exists: `E258`'s `seal` has text, and the exits are `E259`'s, the mark `E82`'s |
| `poll`, `crossing-wraps.chiral:23` | declared nowhere (design §2) | one declaration since `a5915f04`: `tools/test/samples/punch/runs_profile_wrapper_alias_poll.prog:2`, an unregistered `runs_` fixture (`tools/test/test-floor.sh:44` reads `reject_*` only) that `docs/elements/specs/E261-port-gate-SPEC.md:295` names as its P4-4 row | agrees with the cut: a fixture is no module that owns a declaration (§5 row 4). Once cut, that root reads `extern does not lower` where E261's P4-4 expects the port-check text, so whichever of `E261` and `E262` builds second carries the row (§5) |
| `cw-extern-of`'s first match, `lib/lowering/compile-emit.chiral:216-219` | the projection keeps order (§5 row 7) | with `poll` gone, `nb-poll` is the first key at `nb-sys-poll`, so H8 names `nb-poll` where it named `poll`. `close` stays first at `nb-sys-close`. A grep of `tools/test/` and `prog/gate-*.chiral` for a pinned H8 text naming `poll` finds none | agrees. The leaf keeps `crossing-wraps`' order row for row |
| `erase-prim`, `erase.chiral:158-173` | routes a name only through its row (§4 B) | precedence today: `op-parse`, then `bget`, `blen`, `str-len` inline, then `prim2lib`; crossings are taken earlier, at `erase-instr-onto` (`:220`) | constrains: `erase-instr-onto` keeps `cw-lookup crossing-wraps` first. `erase-prim` looks the row up once: `kf-op` to `op-parse`, refused as `prim not in native subset` when it answers none; `kf-lib` to the three inline arms by name, else `n-call` to the row's target; `kf-pass` and no row refused with `:173`'s text |
| `lowerable-prim?`, `lib/lowering/compile-back.chiral:283-292` | reads the rows (design §4 B costs) | true for an `op-parse` name, a `prim2lib` key, `bget`, `blen`, `str-len`; false for a crossing | constrains: true exactly for a row at `kf-op` or `kf-lib`. The three inline names are `prim2lib` keys (`erase.chiral:113`, `:135`), so the predicate is unchanged on every name |
| `sle-rw`, `lib/lowering/upper/seal-erase.chiral:91` | a pass that matches by spelling reads its names from their rows (§4 B) | `(case (str-eq n "seal") (true (sle-block t a)) (false t))`; the module imports `module/loader` (`:23`), which will see the leaf | constrains: the test becomes `(kx-pass? n "seal")`, true when `n` is `"seal"` and the leaf holds it at `kf-pass`. A deleted row stops the pass, and the seal is then refused at lowering by name (`E258`'s S5) |
| the seat, `handle-extern`, `lib/surface/parse.chiral:745-766` | elaborates the row's text and each named type's text with the same `parse` and `elab` it runs on the program's (`:754-756`), hands `load-extern` a `(Maybe Fixed)` (§4 D) | `parse` takes a `Sexp`, so a row's `Str` is read first by `read-all-str` (`lib/surface/sexp.chiral`, imported at `parse.chiral:42`); `elab env nil (ks-other)` and `core->term` are what `:756` and `loader.chiral:523` use; a data text elaborates by `elab-data-decl env` (`parse.chiral:1443-1463`) and an indexed porttype text by `build-params env nil` then `(data-decl name params nil)`, as `handle-porttype` does (`:788-791`); `load-extern` has one caller, `:759` | agrees. `handle-extern` builds the `Fixed` and passes it; a row text that does not read or elaborate is the row's refusal, `r-fixed-type` |
| which types a row pins | each data type or porttype the row's text names, closed under fields (§2 census, 23) | no walk collecting type names over `Term` exists in `lib/`; `Term` has 15 arms (`lib/surface/syntax.chiral:22-39`) | constrains: a new exhaustive walk `tcons-of (-> Term (List Str))`, collecting `t-tcon` and `t-primty` names and skipping the five core atoms `atom-taken?` lists (`loader.chiral:543-545`). The closure walks each pinned `DataDecl`'s params and field types with a visited list |
| a nullary porttype in the pin | an atom has no `DataDecl` and loads as `t-primty`, so `conv` already refuses a program's `(data Fd …)` against it (design §4 `:278-280`) | the row's text is elaborated in the program's scope, so a program that declares `(data Fd () (fd (n I64)))` elaborates `fd-close`'s row to `t-tcon "Fd"` on both sides and `conv` agrees. Probe P1: that data, `adopt-fd` and `fd-close` at their fixed texts, `(case (adopt-fd 7) ((fd k) k))`: compiles, runs, **exit 139**, a pointer forged from an integer | constrains: the pin has three cases, read off the pin row's head. `(porttype N)` holds when `sig-data s N` is none and `N` is in `sig-latoms` (`lib/typing/kernel.chiral:247`); `(porttype N (i ty)…)` when the `DataDecl`s are equal and `N` is in `sig-ldatas` (`:248`); `(data …)` when the `DataDecl`s are equal and the bit equals `dctors-q1?` of the pin's ctors (`loader.chiral:619-622`), the rule `grp-register` registers by (`:623-629`). The design's sentence is false under its own Shape D; its census already pins `Fd`, `Sock` and `LSock`, so the shape stands and the rule is the one a pin of an atom needs (§5) |
| `DataDecl` equality | field types compared by `conv` under the parameters (§4) | `(data-decl dname params ctors)`, `(ctor cname fields)`, `(field q fname fty)` (`lib/surface/data.chiral:32-34`); `build-ctors` elaborates every field under the params alone (`parse.chiral:604-623`); `env-of` and `fresh` give neutral variables (`kernel.chiral:574`, `:663`); `conv` is exported at `(-> I64 Value Value Bool)` (`:443`) | constrains: names equal, the same param count with each kind `conv`-equal under the params before it, the constructors in order with equal names, the fields in order with equal `q` and `fname` (§5 row 10) and `fty` `conv`-equal at level `n` over `n` fresh variables, `n` the param count. About 40 lines, `dd-equal?` in the loader |
| the order, `load-extern`, `loader.chiral:466-529` | the table after `load-extern-honest`'s refusal, on both of its passing arms, then `load-extern-linear` (§4) | `load-extern` infers, then calls `load-extern-seal` (`:528`), which runs before `load-extern-honest` (`:508-517`); Phase 37's `m1-load-off` patches `:474` literally (`tools/test/extern-honesty.sh:214-216`) | constrains: `load-extern-seal` is deleted and `:528` calls `load-extern-honest`, whose two passing arms (`:470`, `:473`) call `load-extern-fixed` in place of `load-extern-linear`; `load-extern-fixed` judges and then calls `load-extern-linear`. `:474` keeps its text. For `seal` the order moves behind honesty, and `seal` is no crossing key, so `E258`'s rows read the same |
| `E258`'s check, built | becomes one row (§5 row 5) | `seal-fixed-ty`, `seal-unit-decl?`, `seal-unit-ok?`, `load-extern-seal` (`loader.chiral:475-517`), `(jg-seal-type) (jg-seal-unit)` (`lib/typing/diag.chiral:114`) and their two messages (`:477-478`); Phase 60's judge pins `gsl-type` and `gsl-unit` (`prog/gate-seal.chiral:157-158`); `seal.sh`'s MS3 and MS4 patch `:513` and `:507` literally (`tools/test/seal.sh:107-108`) | constrains: 43 loader lines and 3 diag lines leave. `seal`'s row text is `jg-seal-type`'s quoted type character for character, so `gsl-type` holds; `gsl-unit` re-pins to `"seal's Unit must be declared as (data Unit () (unit)): seal"`. MS3 re-aims at `load-extern-fixed`'s `conv` and MS4 at the pin's `dd-equal?`, their red sets unchanged, all in the build commit |
| `E259`, building | its 23 fixed types become rows whichever builds first (§5 row 6) | at HEAD nothing of `E259` is committed; the working tree holds its loader, diag and erase edits uncommitted, and `E262` edits the same files | constrains: step 0 stops until `E259` is committed, or until its build is abandoned with those files clean. One writer per file. The two orders are §3's two branches |
| the refusal, `diag.chiral:125-147` | two `Reason` arms, about 12 lines (design §6) | each arm is owed a line in the sum and an arm in seven accessors (`r-arrow`'s at `:135`, `:157`, `:206`, `:223`, `:238`, `:275`, `:290`, `:337`) and one in `dg-doc` (`:649`) | constrains: about 26 lines. `(r-fixed-type (what Subject) (row Str))` renders `"<name> must be declared at its fixed type, <row>: <name>"`; `(r-fixed-data (what Subject) (dname Str) (row Str))` renders `"<name>'s <dname> must be declared as <row>: <name>"`; tags `fixed-type` and `fixed-data` |
| the count pins, `tools/test/arity.sh` | `arity.sh`'s `Reason` count (design §6) | no count of `Reason` arms exists; G1 joins one value of each of ten arms against `G1_WANT` (`:197-213`, `:261`). `Judg` reads 43 at `:548` | constrains: G1 grows to twelve values and `G1_WANT` gains `fixed-type,fixed-data,` in declaration order; `Judg` reads 41 at `:548` and M7's count 42, in the build commit, whichever order `E259` took (43 less 2, or `E259`'s 46 less 5) |
| two anchors that quote list text | Phase 37's E2 poison (`extern-honesty.sh:155-158`) and `span-over.sh` M3 (`:586-587`) move with the list (§4 B costs) | E2 replaces `(cons (pair "brepeat" "nb-brepeat")` in `erase.chiral`; M3 deletes the `bover` row and rewrites the closing-paren line | agrees: both re-aim at the leaf's `brepeat` and `bover` rows in the commit that moves them, M3 deleting one row of a list whose close no longer counts parentheses per row |
| Phase 7, `tools/test/run-tests.sh:175-195` | three roots refuse and are repaired (§3 item 5) | Phase 7 compiles every `compile-main` root under `lib/` and `prog/` but `*_reject_*` and its `KNOWN_FAIL` (`:174`), so `e123_porttype_carrier.prog`, `shilpa-probe.prog` and `self-extend-probe.prog` are gated by it | constrains: the three repairs land in the commit that adds the check |
| the census | four names at two types, `poll` undeclared; data `Reap` and `ExitStatus` at a second text (§2) | re-run at `99cbb5bf`: the same four, plus `write-fd` at `(=> I64 Bytes (refine I64 (> 0)))` in `tools/test/samples/punch/runs_extern_refined_result_trusted.prog:4`, an unregistered fixture added at `a5915f04`; gate inline roots: Phase 37's L2 and L3 alone; data at a second text: the two in `turn.chiral` and `Unit` in `tools/test/samples/e258/u_unit_field.prog`, Phase 60's U | agrees. The refined `write-fd` fixture is refused at load once this lands, and its subject, a refined extern result taken on trust, stays live for every extern outside the 84 (§5) |
| the phase number | 62 (design §6) | registered at HEAD: 56, 57, 58, 60 (`run-tests.sh:403-406`); `E257` claims 59, `E259` 61 (its working-tree line `:408`), `E82` 63, `E260` 64; `E82`'s step 0 already reads "Phase 62 is green" for this element (`E82-alloc-region-named-scope-reset-SPEC.md:194`); no other SPEC, record or script names 62 | agrees: Phase 62, `tools/test/known-extern.sh` |

- **Constraints carried into §3:** four families as constructors with string fields;
  `op-parse` and `prim-table` stay, each name checked against the leaf by the judge; two row
  constructors, the space rule judged; `crossing-wraps`' order kept; `erase-prim`'s one
  lookup; `lowerable-prim?` as `kf-op` or `kf-lib`; `kx-pass?` in `sle-rw`; `read-all-str`
  ahead of `parse`; the `tcons-of` walk and its closure; three pin cases, the atom one for
  P1; `dd-equal?`; `load-extern-seal` deleted and the table behind honesty's passing arms;
  `E258`'s 46 lines out with U, MS3 and MS4 moved; step 0 waits on `E259` committed; 26 diag
  lines; G1 to twelve and `Judg` to 41; E2 and M3 re-aimed; the three repairs with the
  check; Phase 62.
- **Refusals:** none. Every target admits Shapes B and D. The one design sentence the code
  contradicts (§4 `:278-280`) is about which check catches a forged atom, and the design's
  own pin rows already cover it.

### Prior art

FD-151 (`records/findings.md:5026`) pins the shape at seven sources, and the design cites
them by label. Two forks the code raised: where a family's lowering detail lives when the
leaf cannot import it, and how a pin reads an atom. For the first, GHC's `genprimopcode`
generates the `PrimOp` sum and codegen matches on it (`GHCPRIMOPS:48-71`): the list owns the
key and the code generator owns what the key means, which is this SPEC's split between the
leaf and `op-parse`. For the second, Rust reaches a named type through a lang item, a
designated declaration's identity with no layout compared (`RUSTHIRINTR:241`); the atom
case is that identity read off `sig-latoms`. Queried over `records/findings.md`: `lang item`, no hit; `atom`, hits on module
boundaries and text markers, none on a type pin. Nothing beyond FD-151 bears on either. No research is owed.

## 3. Change plan (ordered, commit-sized)

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]] (`docs/definitions/working-discipline.md`): build-new, test,
> promote, generations from the same blob until two consecutive agree, a non-empty check
> before every `cmp`, a stop at `C4`. A comment-only edit counts. No step changes an
> emitter, so each should converge at `C1 == C2`; a `C2 == C3` agreement is reported with
> sizes and the first differing byte.
>
> **The bootstrap limit.** `C1` is built by the promoted compiler, which holds no table, so
> it checks nothing; `C1` then loads `C2`'s source with the table live, and the 75 rows the
> compiler's own closure declares are checked there. A row text that disagrees with the
> compiler's own declaration refuses `C2`'s build at load, loud. For the same reason one of
> those 75 can never be retyped in place: it changes by a new name with its own row and
> lowering, migrated, then the old one retired, across two promotions (design §5 row 8).
> The nine outside the closure retype in one.

### Step 0: the preconditions and the baseline
- **Check:** `E258` is built (`docs/elements/ledger.md:511`, Phase 60 green). `E259` is
  either committed with Phase 61 registered, or not started, with `git status --short`
  showing none of `lib/module/loader.chiral`, `lib/typing/diag.chiral`,
  `lib/lowering/tal/erase.chiral`, `lib/lowering/compile-back.chiral`,
  `lib/lowering/upper/seal-erase.chiral` or `tools/test/arity.sh` modified. Save the
  `gate-check` baseline at that commit.
- **If `E259` is mid-build:** stop and report, with nothing written. Its working files are
  this build's targets.
- **Which branch:** `E259` committed takes branch **B9** in steps 1 and 2; `E259` not
  started takes branch **B0**, and `E259`'s SPEC takes a `revisit` with this build as its
  trigger once step 2 lands: its loader step becomes rows, its `jg-buf-*` arms are never
  added, and Phase 61's L, C, U and U2 rows are written at this table's texts.
- **Size:** 0 lines.

### Step 1: the leaf, the projections, `poll` cut
- **Target:** `lib/lowering/tal/known-externs.chiral`, new, importing `prelude/prelude`:
  `KFam`, `KRow`, `KPin` (`(kx-pin (dname Str) (text Str))`), `known-externs (List KRow)`,
  `known-pins (List KPin)`, and the readers `kx-row-of (-> Str (Maybe KRow))`,
  `kx-cross-pairs`, `kx-lib-pairs`, `kx-pass? (-> Str Str Bool)`, `kx-pin-of`.
  - B0: 84 `kx-typed` rows, in this order: the 16 `op` rows in `op-parse`'s order, the 24
    `lib` rows in `prim2lib-table`'s, the 43 `cross` rows in `crossing-wraps`' less `poll`,
    and `seal` at `kf-pass` with `jg-seal-type`'s type text. Each text is the declaring
    module's own, from the census (design §2), `ports/` and `runtime/proc` for the
    crossings, `prog/prapanca/backend.chiral` for the four `Backend` names, the prelude for
    the operators and byte names. 23 pins, each the tree's declaration text: the four
    prelude types, `Fd`, `Sock`, `LSock`, `Pool` and the nine `lib/ports/` results, six from
    `lib/runtime/proc.chiral:36-56` with their refinements, `Backend` and `BePeekR`.
  - B9 adds `E259`'s rows: its 20 routines at `kf-lib` with their targets from its
    `prim2lib-table` lines, `seal-arr`, `seal-bytes` and `seal-harr` at `kf-pass`, its three
    exits as `kx-made` rows at `(kf-lib "nb-id")`, and its five carriers as pins with no
    constructor, linear bit clear.
- **Target:** `lib/lowering/tal/crossing-wraps.chiral`: the 46-line literal (`:13-58`)
  becomes `(def crossing-wraps (List (Pair Str Str)) (kx-cross-pairs known-externs))`, the
  import added, the header's invariant re-pointed at the leaf; `cw-lookup` stays.
- **Target:** `lib/lowering/tal/erase.chiral`: `prim2lib-table` (`:112-143`) becomes
  `(kx-lib-pairs known-externs)`, its comments moved onto their rows in the leaf;
  `erase-prim` (`:158-173`) looks the row up once, per §2. `op-parse` stays.
- **Target:** `lib/lowering/compile-back.chiral`: `lowerable-prim?` (`:283-292`) reads the
  row's family. `prim-table` stays.
- **Target:** `lib/lowering/upper/seal-erase.chiral:91`: `(kx-pass? n "seal")`; under B9,
  `E259`'s three seal arms take the same form.
- **Gate anchors in this commit:** `tools/test/extern-honesty.sh:155-158` (E2) and
  `tools/test/span-over.sh:586-587` (M3) re-aimed at the leaf's `brepeat` and `bover` rows.
- **Byte census:** every root's ELF agrees with the baseline. Nothing emitted reads the
  lists' identity, `link-lib` names its wrappers directly (`sys-linkage.chiral:98-99`), and
  `nb-sys-poll` keeps its binding through `nb-poll`. `tools/test/samples/e39/corpus.tsv`
  re-records nothing; a moved row is a defect of this step.
- **Size:** M. About 130 lines in the leaf (B9 about 165), 80 out of the two lists, about 25
  changed across `erase`, `compile-back` and `seal-erase`; 4 gate lines. Promotion.
  Commit 1.

### Step 2: the check, the pin, the folds, the repairs and Phase 62, one promotion
- **Why one commit:** the check refuses three Phase 7 roots until they are repaired, it
  retires `E258`'s check, whose Phase 60 rows and mutants move with it, and a check with no
  gate is a judgment nothing reads (design §3 item 7).
- **Target:** `lib/module/loader.chiral`: `(data Pinned () (pn-atom (name Str) (text Str))
  (pn-data (text Str) (dd DataDecl) (linear Bool)))` and `(data Fixed () (fx-row (text Str)
  (ty Term) (pins (List Pinned))))`; `tcons-of` and its closure; `dd-equal?`;
  `load-extern-fixed (-> Sig Str Term (Maybe Fixed) LoadR)`, which for a row `conv 0`s the
  declared and fixed types, each `eval-term nil` (as `:513` does), refusing
  `r-fixed-type`, then reads each pin by §2's three cases, refusing `r-fixed-data`, then
  calls `load-extern-linear`; `load-extern` and `load-extern-honest` take the `(Maybe
  Fixed)`; `load-extern-seal` and its three helpers deleted (`:475-517`). About 95 added,
  43 out.
- **Target:** `lib/surface/parse.chiral`, `handle-extern` (`:745-766`): for a name
  `kx-row-of` answers with text, read, parse and elaborate the text with `env`, walk it,
  elaborate each pin's text, and pass `(some (fx-row …))`; a `kx-made` row or no row passes
  `(none)`. About 40 lines.
- **Target:** `lib/typing/diag.chiral`: `r-fixed-type` and `r-fixed-data`, per §2;
  `(jg-seal-type) (jg-seal-unit)` and their messages out. About 26 added, 3 out.
- **B9 adds:** `E259`'s `buf-fixed-ty`, `buf-carriers-empty?`, `load-extern-buf` and its
  three `Judg` arms with their messages out, about 150 lines (its SPEC `:223-237`). Phase
  61's L1 to L23 re-pin to `r-fixed-type`'s text, C, U and U2 (its SPEC `:328-331`) to
  `r-fixed-data`'s, and its mutants on `load-extern-buf` re-aim at `load-extern-fixed`.
- **Target, `prog/`:** `prog/samples/e123_porttype_carrier.prog` at the fixed names (P2 of
  the design, exit 42), its two old declarations kept as gate rows Q5 and Q6;
  `prog/shilpa/turn.chiral:33-46` with `lib/runtime/proc.chiral`'s three refinements
  written in (design P8). About 9 lines.
- **Target, gates:** Phase 60's `prog/gate-seal.chiral:158` (`gsl-unit`) and `seal.sh`'s
  MS3 and MS4 (`:107-108`), per §2. `tools/test/arity.sh`: G1 at twelve, `Judg` at 41, M7
  at 42.
- **Target, Phase 62:** `prog/gate-known-extern.chiral`, the judge, about 250 lines, its
  entry `gate-known-extern-main`, on `prog/gate-seal.chiral`'s input lines (`cc`, `tmp`,
  `fx`, `mut`) plus `text` lines handing it the leaf, `erase.chiral` and
  `compile-back.chiral` as files to read. Its closure imports none of the leaf, the loader
  or erase (`records/author-calls.md:545`). `tools/test/known-extern.sh`, the front end,
  about 110 lines, after `tools/test/seal.sh`, building and judging nothing itself. About
  28 roots under `tools/test/samples/e262/`, about 170 lines.
- **Target:** `tools/test/run-tests.sh`, one line after the last `run_phase` line:
  `run_phase 62 "one table of every compiler-known extern's type (E262)"   known-extern.sh`.
  Other lanes' uncommitted lines sit in the working file, so the line is staged alone by
  `E258`'s index-only method (`docs/elements/specs/E258-sandboxed-seal-SPEC.md:190-201`):
  `git show HEAD:tools/test/run-tests.sh` to a scratch file, the one line added there,
  `git update-index --cacheinfo 100755,"$(git hash-object -w <scratch>)",tools/test/run-tests.sh`,
  `git diff --cached tools/test/run-tests.sh` showing that line and nothing else, then
  `git commit -i` over the step's other paths with `run-tests.sh` not among them.
  `git diff --cached --name-only` lists this commit's files alone first.
  `registration.sh --record` too, if the new judge and front end move its census.
- **Byte census:** every root the table admits agrees with step 1's ELF. `e123`'s ELF moves
  with its source and is named. Phase 58's corpus re-records nothing: `E39`'s test-local
  `seal` declarations are at the fixed text.
- **Size:** L. About 160 lines of compiler source added and 46 out in 3 files (B9 about 150
  more out), 9 in `prog/`, about 530 of gate, 4 lines across `arity.sh`, `gate-seal.chiral`
  and `seal.sh`, 1 in `run-tests.sh`, about 28 roots. Promotion. Commit 2.

### Step 3: the tree reads the change
- **Target:** `docs/elements/ledger.md`'s `E262` row to `built` with Phase 62 named;
  `docs/definitions/status-ledger.md`, `E262`'s rung; the roster rows `enforcement/N70` and
  `enforcement/N28` to `built`; `records/lenses/problems.md` PRB-123 to closed with the
  commit; [[banks/port]] shard 2 gains the table through a `doc-audit`, not here.
- **Size:** S, docs only. Commit 3.

**Totals:** three commits, two promotions. Against design §6's 250 added and 80 moved in
`lib/`: the diag arms cost 14 more than it counted, the walk and the pin's atom case about
30 more, and `E258`'s deletion is 46 lines where it said about 40.

## 4. Conformance gate

- **Baseline:** Phase 62 does not exist. At HEAD, design §2's Q1 to Q4 compile, P4's
  unrefined `Reap` runs and reads `exited 0`, P5's `poll` runs, P9 (b) runs to 9, and this
  SPEC's P1 forged `Fd` exits 139. Phase 60 reads green on `jg-seal-unit`'s text.
- **Expected:** Phase 62 green. Rows, each a root compiled by the build's `$CC`:
  - Q1 to Q4 of `memory-discipline-M2` §8.2, `N28`'s `(extern str-len (-> I64 I64))`,
    e123's two old lines as Q5 and Q6: each refused with `r-fixed-type`'s text for its
    name.
  - F, one false declaration per family, `+` at `op`, `bget` at `lib`, `open-ro` at
    `cross` declared `=>` at a wrong arity, `seal` at `pass`: `r-fixed-type`.
  - D, the pin: a forged `BePeekR`, P4's unrefined `Reap`, P1's `Fd` as data, `Pool`
    declared as data with no constructor (P9 (b)'s subject, the linear bit alone differing),
    a data type with a constructor where the pin has none: each `r-fixed-data` with its
    type's name.
  - K, controls: every family at its fixed text with other binder names, and P9 (b) at the
    tree's `PoolR`: each compiles and runs to its stated value.
  - H, Phase 37's L1 to L4 read `E204`'s text, the honesty refusal ahead of the table.
  - T, the totality, off the leaf's text and the two files' text: T1 every `kx-made` name
    holds a space and every `kx-typed` row has text; T2 no name twice; T3 `op-parse`'s
    spellings and the `kf-op` rows are the same set; T4 every `prim-table` key is a
    `kf-op` row or a `kx-made` row; T5 every type name a row's text spells, the five core
    atoms aside, has a pin.
- **Named phase:** Phase 62, `tools/test/known-extern.sh`, judged by
  `prog/gate-known-extern.chiral`.
- **Mutants, each run:** each a compiler built over a scratch `lib/` from
  `prog/compiler.prog`, as `tools/test/seal.sh` builds its own, or the judge over an edited
  text for the T rows.
  - MK1, `load-extern-fixed`'s `conv` answers true: Q, F red.
  - MK2, the pin answers true: D red.
  - MK3, the linear bit dropped from `pn-data`'s comparison: the `Pool`-as-data row red
    alone.
  - MK4, the atom case dropped: the P1 row red alone.
  - MK5, the `be-peek` row deleted from the leaf, a name outside the compiler's closure: its
    K row red, refused at lowering.
  - MK6, the table ahead of `load-extern-honest`: the H rows red, each now reading the
    table's text.
  - MK7, the leaf text given a `kx-made` row named `poll`: T1 red.
  - MK8, `prim-table` given a key with no row: T4 red.
  - Each mutant's red set is predicted in the judge and compared, as Phase 60's are.
- **Done when:** Phase 62 is green with MK1 to MK8 each reading its predicted red set,
  Phases 7, 24, 37, 58 and 60 (and 61 under B9) green beside the baseline with the moved
  rows named, and the compiler rebuilt from the same blob agreeing at `C1 == C2` in both
  promotions.

## 5. Residue and links

- **Deliberately unbuilt:** `scope` and its mark, `E82`'s build. Extern honesty past the
  rows, `enforcement/N71`, for which the leaf is a candidate carrier. A refined result on
  any extern outside the 84, which `runs_extern_refined_result_trusted.prog` stops showing
  once `write-fd` is fixed; its records home is `records/lenses/problems.md`, beside
  PRB-132, and a non-known extern keeps the evidence live. The `nul-byte` collision behind
  `turn.chiral`'s copy (design §5 row 3).
- **For the next build of each, whichever lands second:** `E261`'s P4-4 row
  (`E261-port-gate-SPEC.md:295`) reads `extern does not lower` once `poll` is cut, and
  takes a `revisit` with this build as trigger if `E262` builds first. `E259` under B0, its
  `revisit` (§3 step 0). The `N70` design's §4 `:278-280` sentence on a forged atom, which
  P1 contradicts: a `revisit` with this SPEC as trigger, or the SPEC audit's note.
- **Follow-on:** `E82` adds `scope` at `cross` and `"scope mark"` as a `kx-made` row at the
  same wrapper, after `scope` (design §5 row 7). `enforcement/N29` retypes by rename.
- **Related:** [[arcs/parts/enforcement-N70]], [[arcs/parts/memory-discipline-M2]] §8,
  [[arcs/enforcement-arc]], [[banks/port]], `E204`, `E258`, `E259`, `E82`, `E261`, FD-151.
