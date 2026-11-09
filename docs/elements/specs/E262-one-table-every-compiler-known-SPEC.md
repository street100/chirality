---
element: E262
slug: one-table-every-compiler-known
title: **One table of every compiler-known extern's type, fixed at load**
design: arcs/parts/enforcement-N70.md
status: audited
updated: 2026-11-08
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
  elaborated in `handle-extern` and judged in `load-extern` (design §5 `:272-277`). The
  textless row for a name holding a space (§5 row 11), `scope` as a `cross` row (row 7),
  `poll` cut (row 4), the pin as equality with the linear bit (§4 "The pin is equality"),
  and the two `Reason` arms (§4 "The refusal is a `Reason` arm") are the design's.
- **Non-goals:** `E82`'s `scope` row and its mark, which `E82`'s build adds (§5 row 7;
  `docs/elements/specs/E82-alloc-region-named-scope-reset-SPEC.md:192-196` waits on this).
  Extern honesty for a port extern with no row, `enforcement/N71`. Retyping `print`, `put`
  and `trace`, `enforcement/N29`, which meets this table as a rename (§5 row 8). The
  `nul-byte` collision `prog/shilpa/turn.chiral` works around (§5 row 3). A refined extern
  result taken on trust, PRB-132's neighbour E-F8: once no extern without a row lowers, it
  remains only where a row's own text carries the refinement, the tree's trust in its own
  declaration (§5).

## 2. What the code forces

Read at `99cbb5bf`, every file by `git show HEAD:<path>`; the working tree holds `E259`'s
build in progress across `lib/module/loader.chiral`, `lib/typing/diag.chiral`,
`lib/lowering/tal/erase.chiral` and others, and none of it is read here. `E258` is built at
HEAD (`docs/elements/ledger.md:511`). One probe ran `compile` on HEAD's
`bin/chirality-bin` (sha256 `de80e2ba…`) over `git archive HEAD bin lib prog`, blobbed by
`chirality_blob_file lib:prog`, under
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/e262-spec/`.
The census was re-run by script over `git ls-tree HEAD`.

`E259` was committed at `4171db0c` (Phase 61 registered, `run-tests.sh:407`) while the SPEC
audit ran, so the build takes branch B9. The audit re-read B9's targets there: the B9 lines
below cite `4171db0c`, every other line `99cbb5bf`, and the build re-reads both at its own
HEAD. Probes A and P1 ran on `4171db0c`'s `bin/chirality-bin` (sha256 `17a6769d…`) under
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/e262-audit/`.

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| the leaf, `lib/lowering/tal/crossing-wraps.chiral:13-58` | a second prelude-only leaf beside it, visible to the erase image, the loader and `sys-linkage` (§4 B) | the file imports `prelude/prelude` alone (`:11`); the loader (`lib/module/loader.chiral:15`), erase (`erase.chiral:23`) and `sys-linkage` (`lib/lowering/tal/sys-linkage.chiral:24`) import it; `sys-bindings` is already a computed nullary def over it (`sys-linkage.chiral:93`) | agrees. `crossing-wraps.chiral` imports the new leaf and keeps `crossing-wraps` and `cw-lookup` as names, the first now `(kx-cross-pairs known-externs)`, on `sys-bindings`'s precedent |
| a row's fields | `(name, text, family)` (§4 B) | the leaf may import only `prelude/prelude`, so a family cannot carry erase's `Op` (`lib/typing/erased-nf.chiral`) or lowering's `TalSig` (`lib/lowering/upper/lower.chiral`) | constrains: a family is `(kf-op)`, `(kf-lib (target Str))`, `(kf-cross (wrap Str))` or `(kf-pass)`. `op-parse` (`erase.chiral:91-108`) stays erase's map from an `op` row's name to `Op`, and `prim-table` (`compile-back.chiral:62-64`) stays where `TalSig` is. Neither routes a name without a row: `erase-prim` reaches `op-parse` only from an `op` row, and a `prim-table` key with no row cannot lower, since erase refuses it. The judge reads both files' text and checks each name against the leaf (§4 T3, T4) |
| a textless row | a row with no text, admitted only when its name holds a space (§5 row 11) | a `Str` field cannot carry that rule as a type | constrains: two constructors, `(kx-typed (name Str) (text Str) (fam KFam))` and `(kx-made (name Str) (fam KFam))`, with the space rule read by the judge off the leaf's text (§4 T1). At HEAD no `kx-made` row exists: `E258`'s `seal` has text, and the exits are `E259`'s, the mark `E82`'s |
| `poll`, `crossing-wraps.chiral:23` | declared nowhere (design §2) | one declaration since `a5915f04`: `tools/test/samples/punch/runs_profile_wrapper_alias_poll.prog:2`, an unregistered `runs_` fixture (`tools/test/test-floor.sh:44` reads `reject_*` only) that `docs/elements/specs/E261-port-gate-SPEC.md:295` names as its P4-4 row | agrees with the cut: a fixture is no module that owns a declaration (§5 row 4). Once cut, that root reads `extern does not lower` where E261's P4-4 expects the port-check text. Probe A, the root with `poll` respelled `zpoll`, a name with no key, on `4171db0c`'s binary: refused, `no emitted label for entry compile-main \| skip chain for compile-main: compile-main: extern does not lower: zpoll`. The row is `E261`'s (`E261` is at `design`, `docs/elements/ledger.md:514`): if `E261` is built when step 1 runs, step 1 re-pins P4-4 in its own commit; otherwise `E261`'s SPEC takes the `revisit` (§5) |
| `cw-extern-of`'s first match, `lib/lowering/compile-emit.chiral:216-219` | the projection keeps order (§5 row 7) | with `poll` gone, `nb-poll` is the first key at `nb-sys-poll`, so H8 names `nb-poll` where it named `poll`. `close` stays first at `nb-sys-close`. A grep of `tools/test/` and `prog/gate-*.chiral` for a pinned H8 text naming `poll` finds none | agrees. The leaf keeps `crossing-wraps`' order row for row |
| `erase-prim`, `erase.chiral:158-173` | routes a name only through its row (§4 B) | precedence today: `op-parse`, then `bget`, `blen`, `str-len` inline, then `prim2lib`; crossings are taken earlier, at `erase-instr-onto` (`:220`) | constrains: `erase-instr-onto` keeps `cw-lookup crossing-wraps` first. `erase-prim` looks the row up once: `kf-op` to `op-parse`, refused as `prim not in native subset` when it answers none; `kf-lib` to the three inline arms by name, else `n-call` to the row's target; `kf-pass` and no row refused with `:173`'s text |
| `lowerable-prim?`, `lib/lowering/compile-back.chiral:283-292` | reads the rows (design §4 B costs) | true for an `op-parse` name, a `prim2lib` key, `bget`, `blen`, `str-len`; false for a crossing | constrains: true exactly for a row at `kf-op` or `kf-lib`. The three inline names are `prim2lib` keys (`erase.chiral:113`, `:135`), so the predicate is unchanged on every name |
| `sle-rw`, `lib/lowering/upper/seal-erase.chiral:91` | a pass that matches by spelling reads its names from their rows (§4 B) | `(case (str-eq n "seal") (true (sle-block t a)) (false t))`; the module imports `module/loader` (`:23`), which will see the leaf | constrains: the test becomes `(kx-pass? n "seal")`, true when `n` is `"seal"` and the leaf holds it at `kf-pass`. A deleted row stops the pass, and the seal is then refused at lowering by name (`E258`'s S5) |
| the seat, `handle-extern`, `lib/surface/parse.chiral:745-766` | elaborates the row's text and each named type's text with the same `parse` and `elab` it runs on the program's (`:754-756`), hands `load-extern` a `(Maybe Fixed)` (§4 D) | `parse` takes a `Sexp`, so a row's `Str` is read first by `read-all-str` (`lib/surface/sexp.chiral`, imported at `parse.chiral:42`); `elab env nil (ks-other)` and `core->term` are what `:756` and `loader.chiral:523` use; a data text elaborates by `elab-data-decl env` (`parse.chiral:1443-1463`) and an indexed porttype text by `build-params env nil` then `(data-decl name params nil)`, as `handle-porttype` does (`:788-791`); `load-extern` has one caller, `:759` | constrains: `handle-extern` builds the `Fixed` and passes it. A row or pin text that does not read or elaborate is the row's refusal, `r-fixed-type`, but it is not refused in `handle-extern`: that would answer ahead of `load-extern-honest` for a pure crossing declared where a type the row names is undeclared, against design §4 "Honesty first, then the table". It passes as a value, `(fx-unread (text Str))`, and `load-extern-fixed` refuses it behind honesty |
| which types a row pins | each data type or porttype the row's text names, closed under fields (§2 census, 23) | no walk collecting type names over `Term` exists in `lib/`; `Term` has 15 arms (`lib/surface/syntax.chiral:22-39`) | constrains: a new exhaustive walk `tcons-of (-> Term (List Str))`, collecting `t-tcon` and `t-primty` names and skipping the five core atoms `atom-taken?` lists (`loader.chiral:543-545`). The closure walks each pinned `DataDecl`'s params and field types with a visited list |
| a nullary porttype in the pin | an atom has no `DataDecl` and loads as `t-primty`, so `conv` already refuses a program's `(data Fd …)` against it (design §4 `:266-268`) | the row's text is elaborated in the program's scope, so a program that declares `(data Fd () (fd (n I64)))` elaborates `fd-close`'s row to `t-tcon "Fd"` on both sides and `conv` agrees. Probe P1: that data, `adopt-fd` and `fd-close` at their fixed texts, `(case (adopt-fd 7) ((fd k) k))`: compiles, runs, **exit 139**, a pointer forged from an integer; re-run by the audit on `4171db0c`'s binary, the same | constrains: the pin has three cases, read off the pin row's head. `(porttype N)` holds when `sig-data s N` is none and `N` is in `sig-latoms` (`lib/typing/kernel.chiral:247`); `(porttype N (i ty)…)` when the `DataDecl`s are equal and `N` is in `sig-ldatas` (`:248`); `(data …)` when the `DataDecl`s are equal and the bit equals `dctors-q1?` of the pin's ctors (`loader.chiral:619-622`), the rule `grp-register` registers by (`:623-629`). The design's sentence is false under its own Shape D; its census already pins `Fd`, `Sock` and `LSock`, so the shape stands and the rule is the one a pin of an atom needs (§5) |
| `DataDecl` equality | field types compared by `conv` under the parameters (§4) | `(data-decl dname params ctors)`, `(ctor cname fields)`, `(field q fname fty)` (`lib/surface/data.chiral:32-34`); `build-ctors` elaborates every field under the params alone (`parse.chiral:604-623`); `env-of` and `fresh` give neutral variables (`kernel.chiral:574`, `:663`); `conv` is exported at `(-> I64 Value Value Bool)` (`:443`) | constrains: names equal, the same param count with each kind `conv`-equal under the params before it, the constructors in order with equal names, the fields in order with equal `q` and `fname` (§5 row 10) and `fty` `conv`-equal at level `n` over `n` fresh variables, `n` the param count. About 40 lines, `dd-equal?` in the loader |
| the order, `load-extern`, `loader.chiral:466-529` | the table after `load-extern-honest`'s refusal, on both of its passing arms, then `load-extern-linear` (§4) | `load-extern` infers, then calls `load-extern-seal` (`:528`), which runs before `load-extern-honest` (`:508-517`); Phase 37's `m1-load-off` patches `:474` literally (`tools/test/extern-honesty.sh:214-216`) | constrains: `load-extern-seal` is deleted and `:528` calls `load-extern-honest`, whose two passing arms (`:470`, `:473`) call `load-extern-fixed` in place of `load-extern-linear`; `load-extern-fixed` judges and then calls `load-extern-linear`. `:474` keeps its text. For `seal` the order moves behind honesty, and `seal` is no crossing key, so `E258`'s rows read the same |
| `E258`'s check, built | becomes one row (§5 row 5) | `seal-fixed-ty`, `seal-unit-decl?`, `seal-unit-ok?`, `load-extern-seal` (`loader.chiral:475-517`), `(jg-seal-type) (jg-seal-unit)` (`lib/typing/diag.chiral:114`) and their two messages (`:477-478`); Phase 60's judge pins `gsl-type` and `gsl-unit` (`prog/gate-seal.chiral:157-158`); `seal.sh`'s MS3 and MS4 patch `:513` and `:507` literally (`tools/test/seal.sh:107-108`); MS1 patches `sle-rw`'s `(str-eq n "seal")` (`:105`), and its `edit` refuses a needle that matches no line (`:50-53`) | constrains: 43 loader lines and 3 diag lines leave. `seal`'s row text is `jg-seal-type`'s quoted type character for character, so `gsl-type` holds; `gsl-unit` re-pins to `"seal's Unit must be declared as (data Unit () (unit)): seal"`. MS3 re-aims at `load-extern-fixed`'s `conv` and MS4 at the pin's `dd-equal?`, their red sets unchanged, in step 2's commit; MS1 re-aims at `(kx-pass? n "seal")` in step 1's, which removes its needle |
| `E259`, building | its 23 fixed types become rows whichever builds first (§5 row 6) | at `99cbb5bf` nothing of `E259` is committed; at `4171db0c` it is, and E262 edits the same files | constrains: step 0 stops until `E259` is committed, or until its build is abandoned with those files clean. One writer per file. The two orders are §3's two branches, and B9 is the one now open |
| `E259`'s names, at `4171db0c` | "the buffer routines at `lib`" (design §5 row 6) | `prim2lib-table` gains 11 routines (`buf-new`, `-grow`, `-snapshot`, `-from-arr` for `buf` and `hbuf`; `bbuf-new`, `-grow`, `-snapshot`) and the three exits at `nb-id` (`erase.chiral:148-155`). The other nine, `buf-get`, `arr-get`, `hbuf-get`, `harr-get`, `bbuf-get`, `bbuf-used`, `buf-put`, `hbuf-put`, `bbuf-put`, have no `prim2lib` line: `lower.chiral` lowers them by spelling to slot instructions (`:237-253`, and `bbuf-used` again at `:336`), a sixth spelling-keyed route; the seal arms match by spelling at `seal-erase.chiral:99-116` | constrains: the 11 at `kf-lib` with their targets; the nine at `kf-pass`, a name a pass removes before erase, each of `lower.chiral`'s tests read as `kx-pass?`, so a deleted row stops the rewrite and erase refuses the name; the seal arms at `kf-pass` the same way. `kx-lib-pairs` projects `kx-made` rows at `kf-lib` too, since the exits are `prim2lib-table` keys. `region-buffer.sh`'s MB8 and MB9 needle those tests (`:126`, `:128`) and re-aim with them |
| the refusal, `diag.chiral:125-147` | two `Reason` arms, about 12 lines (design §6) | each arm is owed a line in the sum and an arm in seven accessors (`r-arrow`'s at `:135`, `:157`, `:206`, `:223`, `:238`, `:275`, `:290`, `:337`) and one in `dg-doc` (`:649`) | constrains: about 26 lines. `(r-fixed-type (what Subject) (row Str))` renders `"<name> must be declared at its fixed type, <row>: <name>"`; `(r-fixed-data (what Subject) (dname Str) (row Str))` renders `"<name>'s <dname> must be declared as <row>: <name>"`; tags `fixed-type` and `fixed-data` |
| the count pins, `tools/test/arity.sh` | `arity.sh`'s `Reason` count (design §6) | no count of `Reason` arms exists; G1 joins one value of each of ten arms against `G1_WANT` (`:197-213`, `:261`). `Judg` reads 43 at `:548` | constrains: G1 grows to twelve values and `G1_WANT` gains `fixed-type,fixed-data,` in declaration order; `Judg` reads 41 at `:548` and M7's count 42, in the build commit, whichever order `E259` took (43 less 2, or `E259`'s 46 less 5) |
| two anchors that quote list text | Phase 37's E2 poison (`extern-honesty.sh:155-158`) and `span-over.sh` M3 (`:586-587`) move with the list (§4 B costs) | E2 replaces `(cons (pair "brepeat" "nb-brepeat")` in `erase.chiral`; M3 deletes the `bover` row and rewrites the closing-paren line | agrees: both re-aim at the leaf's `brepeat` and `bover` rows in the commit that moves them, M3 deleting one row of a list whose close no longer counts parentheses per row |
| Phase 7, `tools/test/run-tests.sh:175-195` | three roots refuse and are repaired (§3 item 5) | Phase 7 compiles every `compile-main` root under `lib/` and `prog/` but `*_reject_*` and its `KNOWN_FAIL` (`:174`), so `e123_porttype_carrier.prog`, `shilpa-probe.prog` and `self-extend-probe.prog` are gated by it | constrains: the three repairs land in the commit that adds the check |
| the census | four names at two types, `poll` undeclared; data `Reap` and `ExitStatus` at a second text (§2) | re-run at `99cbb5bf`: the same four, plus `write-fd` at `(=> I64 Bytes (refine I64 (> 0)))` in `tools/test/samples/punch/runs_extern_refined_result_trusted.prog:4`, an unregistered fixture added at `a5915f04`; gate inline roots: Phase 37's L2 and L3 alone; data at a second text: the two in `turn.chiral` and `Unit` in `tools/test/samples/e258/u_unit_field.prog`, Phase 60's U | agrees. The refined `write-fd` fixture is refused at load once this lands. Its subject, a refined extern result taken on trust (E-F8, `records/findings.md:5073`), does not stay live outside the rows: once this lands no extern without a row lowers, so the subject survives only where a row's own text carries a refinement, the tree's trust in its own declaration (§5). The pins, re-counted by script at `48d292d9` over the rows' declarations closed under fields: 24 at B0, `Bool`, `Unit`, `Cover`, `Pix`; `Fd`, `Sock`, `LSock`, `Pool`; six `lib/ports/` results, `ConnR`, `PoolR`, `PoolReadR`, `RecvR`, `SendR`, `SockPairR`; eight in `lib/runtime/proc.chiral`, `SpawnErr`, `Reap`, `Child`, `SpawnRes`, `ExitStatus`, `RunEnd`, `CgKept`, `CgFault` (§6); `Backend`, `BePeekR`. B9 adds `E259`'s five carriers, `Buf`, `Bbuf`, `Hbuf`, `Arr`, `Harr`, 29. The design's 23 and its enumeration (`:95-98`), which sums to 25, are both off |
| the phase number | 62 (design §6) | registered at HEAD: 56, 57, 58, 60 (`run-tests.sh:403-406`); `E257` claims 59, `E259` 61 (its working-tree line `:408`), `E82` 63, `E260` 64; `E82`'s step 0 already reads "Phase 62 is green" for this element (`E82-alloc-region-named-scope-reset-SPEC.md:194`); no other SPEC, record or script names 62 | agrees: Phase 62, `tools/test/known-extern.sh` |

- **Constraints carried into §3:** four families as constructors with string fields;
  `op-parse` and `prim-table` stay, each name checked against the leaf by the judge; two row
  constructors, the space rule judged; `crossing-wraps`' order kept; `erase-prim`'s one
  lookup; `lowerable-prim?` as `kf-op` or `kf-lib`; `kx-pass?` in `sle-rw`, and under B9 in
  `E259`'s seal arms and `lower.chiral`'s nine by-name tests; `read-all-str` ahead of
  `parse`; an unreadable row or pin passed as `fx-unread` and refused behind honesty; the
  `tcons-of` walk and its closure; three pin cases, the atom one for P1; `dd-equal?`;
  `load-extern-seal` deleted and the table behind honesty's passing arms; `E258`'s 46 lines
  out with U, MS3 and MS4 moved and MS1 re-aimed; step 0 waits on `E259` committed; 26 diag
  lines; G1 to twelve and `Judg` to 41; E2 and M3 re-aimed; the three repairs with the
  check; Phase 62.
- **Refusals:** none of the shape. Every target admits Shapes B and D. Two design sentences
  the code contradicts: §4 `:266-268`, on which check catches a forged atom, which the
  design's own pin rows already cover; and §5 row 6's "the buffer routines at `lib`", which
  `E259`'s nine names lowered by spelling in `lower.chiral` refuse, carried at `kf-pass`
  above.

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
> The typed rows outside the closure retype in one: nine at B0 (the design's nine less
> `poll`, plus `seal`), 32 under B9, since `memory/buf` is outside it too. Re-counted by the
> audit at `4171db0c`: the closure is 72 modules, and 75 of its externs are rows.

### Step 0: the preconditions and the baseline
- **Check:** `E258` is built (`docs/elements/ledger.md:511`, Phase 60 green). `E259` is
  either committed with Phase 61 registered, or not started, with `git status --short`
  showing none of `lib/module/loader.chiral`, `lib/typing/diag.chiral`,
  `lib/lowering/tal/erase.chiral`, `lib/lowering/compile-back.chiral`,
  `lib/lowering/upper/seal-erase.chiral`, `lib/lowering/upper/lower.chiral` or
  `tools/test/arity.sh` modified. Save the `gate-check` baseline at that commit. Read
  `docs/elements/ledger.md`'s `E261` row: built or not decides who carries P4-4 (§2).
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
  - B0: 82 `kx-typed` rows, in this order: the 16 `op` rows in `op-parse`'s order, the 24
    `lib` rows in `prim2lib-table`'s, the 41 `cross` rows in `crossing-wraps`' less `poll`, `mmap` and `mprotect`,
    and `seal` at `kf-pass` with `jg-seal-type`'s type text. Each text is the declaring
    module's own, from the census (design §2), `ports/` and `runtime/proc` for the
    crossings, `prog/prapanca/backend.chiral` for the four `Backend` names, the prelude for
    the operators and byte names. 24 pins, each the tree's declaration text, as §2's census
    lists them, `lib/runtime/proc.chiral:23-90`'s eight with their refinements (§6).
  - B9 adds `E259`'s rows, each text `lib/memory/buf.chiral`'s: its 11 routines at `kf-lib`
    with their targets from `prim2lib-table` (`erase.chiral:148-153`), the nine names
    `lower.chiral` lowers by spelling and `seal-arr`, `seal-bytes` and `seal-harr` at
    `kf-pass`, its three exits as `kx-made` rows at `(kf-lib "nb-id")`, and its five
    carriers as pins with no constructor, linear bit clear, 29 pins in all.
- **Target:** `lib/lowering/tal/crossing-wraps.chiral`: the 46-line literal (`:13-58`)
  becomes `(def crossing-wraps (List (Pair Str Str)) (kx-cross-pairs known-externs))`, the
  import added, the header's invariant re-pointed at the leaf; `cw-lookup` stays.
- **Target:** `lib/lowering/tal/erase.chiral`: `prim2lib-table` (`:112-143`) becomes
  `(kx-lib-pairs known-externs)`, its comments moved onto their rows in the leaf;
  `erase-prim` (`:158-173`) looks the row up once, per §2. `op-parse` stays.
- **Target:** `lib/lowering/compile-back.chiral`: `lowerable-prim?` (`:283-292`) reads the
  row's family. `prim-table` stays.
- **Target:** `lib/lowering/upper/seal-erase.chiral:91`: `(kx-pass? n "seal")`; under B9,
  `E259`'s three seal arms (`:99-116` at `4171db0c`) take the same form.
- **Target, B9:** `lib/lowering/upper/lower.chiral`: the nine by-name tests (`:237-253`,
  `:336` at `4171db0c`) read `kx-pass?`, the import added. About 10 lines changed.
- **Gate anchors in this commit:** `tools/test/extern-honesty.sh:155-158` (E2) and
  `tools/test/span-over.sh:586-587` (M3) re-aimed at the leaf's `brepeat` and `bover` rows;
  `tools/test/seal.sh:105` (MS1) at `(kx-pass? n "seal")`, its red set unchanged; under B9,
  `tools/test/region-buffer.sh`'s MB8 and MB9 (`:126`, `:128`) at the tests that replace
  their needles. P4-4 of `E261`'s phase re-pinned here if `E261` is built (§2).
- **Byte census:** every root's ELF agrees with the baseline. Nothing emitted reads the
  lists' identity, `link-lib` names its wrappers directly (`sys-linkage.chiral:98-99`), and
  `nb-sys-poll` keeps its binding through `nb-poll`. `tools/test/samples/e39/corpus.tsv`
  re-records nothing; a moved row is a defect of this step.
- **Size:** M. About 130 lines in the leaf (B9 about 165), 80 out of the two lists, about 25
  changed across `erase`, `compile-back` and `seal-erase` (B9 about 10 more in `lower`); 5
  gate lines (B9 7). Promotion. Commit 1.

### Step 2: the check, the pin, the folds, the repairs and Phase 62, one promotion
- **Why one commit:** the check refuses three Phase 7 roots until they are repaired, it
  retires `E258`'s check, whose Phase 60 rows and mutants move with it, and a check with no
  gate is a judgment nothing reads (design §3 item 7).
- **Target:** `lib/module/loader.chiral`: `(data Pinned () (pn-atom (name Str) (text Str))
  (pn-data (text Str) (dd DataDecl) (linear Bool)))` and `(data Fixed () (fx-row (text Str)
  (ty Term) (pins (List Pinned))) (fx-unread (text Str)))`; `tcons-of` and its closure;
  `dd-equal?`; `load-extern-fixed (-> Sig Str Term (Maybe Fixed) LoadR)`, which refuses
  `fx-unread` with `r-fixed-type`, and for `fx-row` `conv 0`s the declared and fixed types,
  each `eval-term nil` (as `:513` does), refusing `r-fixed-type`, then reads each pin by
  §2's three cases, refusing `r-fixed-data`, then calls `load-extern-linear`;
  `load-extern` and `load-extern-honest` take the `(Maybe Fixed)`; `load-extern-seal` and
  its three helpers deleted (`:475-517`; at `4171db0c` `:475-507` and `:626-635`, the call
  at `:646`). About 95 added, 43 out.
- **Target:** `lib/surface/parse.chiral`, `handle-extern` (`:745-766`): for a name
  `kx-row-of` answers with text, read, parse and elaborate the text with `env`, walk it,
  elaborate each pin's text, and pass `(some (fx-row …))`; a text among them that does not
  read or elaborate passes `(some (fx-unread <row text>))`, never a `step-err` here (§2); a
  `kx-made` row or no row passes `(none)`. About 40 lines.
- **Target:** `lib/typing/diag.chiral`: `r-fixed-type` and `r-fixed-data`, per §2;
  `(jg-seal-type) (jg-seal-unit)` and their messages out. About 26 added, 3 out.
- **B9 adds:** `E259`'s block out of the loader, `loader.chiral:508-625` at `4171db0c`: the
  `lxb-*` builders, `buf-fixed-ty`, `buf-unit-name?`, `lxb-empty?`, `buf-carriers-empty?`
  and `load-extern-buf`, 118 lines; its three `Judg` arms and their messages out of
  `diag.chiral` (`:115`, `:480-482`), 4 lines; about 122 in all, where its SPEC
  (`:223-237`) and the design said about 150. Phase
  61's L1 to L23 re-pin to `r-fixed-type`'s text, C, U and U2 (its SPEC `:328-331`) to
  `r-fixed-data`'s, and its mutants on `load-extern-buf` re-aim at `load-extern-fixed`.
- **Target, `prog/`:** `prog/samples/e123_porttype_carrier.prog` at the fixed names (P2 of
  the design, exit 42), its two old declarations kept as gate rows Q5 and Q6;
  `prog/shilpa/turn.chiral:43-57` with `lib/runtime/proc.chiral`'s three refinements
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
  Other lanes' uncommitted lines sit in the working file (Phase 46 at `4171db0c`), so the
  line is added to the working file and staged alone by `E258`'s index-only method
  (`docs/elements/specs/E258-sandboxed-seal-SPEC.md:190-201`):
  `git show HEAD:tools/test/run-tests.sh` to a scratch file, the one line added there,
  `git update-index --cacheinfo 100755,"$(git hash-object -w <scratch>)",tools/test/run-tests.sh`,
  `git diff --cached tools/test/run-tests.sh` showing that line and nothing else, then
  `git commit -i` over the step's other paths with `run-tests.sh` not among them.
  `git diff --cached --name-only` lists this commit's files alone first.
  `registration.sh --record` too, if the new judge and front end move its census.
- **Byte census:** every root the table admits agrees with step 1's ELF. `e123`'s ELF moves
  with its source and is named. Phase 58's corpus re-records nothing: `E39`'s test-local
  `seal` declarations are at the fixed text.
- **Size:** L. About 160 lines of compiler source added and 46 out in 3 files (B9 about 122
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
  - Q1, Q2 and Q4 of `memory-discipline-M2` §8.2 (`:394-397`), `N28`'s
    `(extern str-len (-> I64 I64))`, e123's two old lines as Q5 and Q6: each refused with
    `r-fixed-type`'s text for its name. Each root declares every type its row's text names
    (Q2 adds `(porttype Backend)`, Q4 imports the prelude for `Unit`), so the refusal is
    `conv`'s and not an unread row's, which MK1 could not reach. M2's Q3 declares the
    `Backend` names at their exact texts over a forged `BePeekR`; it is D's first row.
  - F, one false declaration per family, `+` at `op`, `bget` at `lib`, `open-ro` at
    `cross` declared `=>` at a wrong arity, `seal` at `pass` with the prelude imported:
    `r-fixed-type`.
  - D, the pin: a forged `BePeekR` (M2's Q3), P4's unrefined `Reap`, P1's `Fd` as data, `Pool`
    declared as data with no constructor (P9 (b)'s subject, the linear bit alone differing),
    a data type with a constructor where the pin has none: each `r-fixed-data` with its
    type's name.
  - K, controls: every family at its fixed text with other binder names, and P9 (b) at the
    tree's `PoolR`: each compiles and runs to its stated value.
  - H, Phase 37's L1 to L4 read `E204`'s text, the honesty refusal ahead of the table. H5,
    `(extern print (-> Str I64))` in a root with no prelude, so `print`'s row text names a
    `Unit` the root never declares: `E204`'s text, the unread row refused behind honesty.
  - U, an unread row: H5's declaration at `=>`, `(extern print (=> Str I64))`, no prelude:
    `r-fixed-type`.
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
  - MK1, `load-extern-fixed`'s `conv` answers true: Q, F red; D and U hold.
  - MK2, the pin answers true: D red.
  - MK3, the linear bit dropped from `pn-data`'s comparison: the `Pool`-as-data row red
    alone.
  - MK4, the atom case dropped: the P1 row red alone.
  - MK5, the `be-peek` row deleted from the leaf, a name outside the compiler's closure: its
    K row red, refused at lowering.
  - MK6, the table ahead of `load-extern-honest`: the H rows red, H5 among them, each now
    reading the table's text.
  - MK7, the leaf text given a `kx-made` row named `poll`: T1 red.
  - MK8, `prim-table` given a key with no row: T4 red.
  - Each mutant's red set is predicted in the judge and compared, as Phase 60's are.
- **Done when:** Phase 62 is green with MK1 to MK8 each reading its predicted red set,
  Phases 7, 24, 37, 58 and 60 (and 61 under B9) green beside the baseline with the moved
  rows named, and the compiler rebuilt from the same blob agreeing at `C1 == C2` in both
  promotions.

## 5. Residue and links

- **Deliberately unbuilt:** `scope` and its mark, `E82`'s build. Extern honesty past the
  rows, `enforcement/N71`, for which the leaf is a candidate carrier. The `nul-byte`
  collision behind `turn.chiral`'s copy (design §5 row 3).
- **The two punch fixtures, and who carries each:**
  `tools/test/samples/punch/runs_profile_wrapper_alias_poll.prog` is `E261`'s, its P4-4 row
  (`E261-port-gate-SPEC.md:295`), which reads `extern does not lower` once `poll` is cut
  (§2, probe A). `E261` built first: `E262`'s step 1 re-pins P4-4. `E262` built first:
  `E261`'s SPEC takes a `revisit` with this build as trigger.
  `tools/test/samples/punch/runs_extern_refined_result_trusted.prog` is no element's: no
  phase reads a punch `runs_` root (`tools/test/test-floor.sh:44`). It is E-F8's evidence
  (`records/findings.md:5073`), the neighbour PRB-132 names, and PRB-132's owner is
  `checker-core/CK33`. Once `E262` lands it is refused at load, and no extern without a row
  can lower to show E-F8 again, so what survives of E-F8 is a refinement a row's own text
  carries. Owed to `checker-core/CK33`: a re-measure of E-F8 at a row's text. `E262`
  writes nothing for it.
- **Owed to the design's owner:** `enforcement/N70`'s §4 `:266-268` says a nullary porttype
  loads as `t-primty`, "so `conv` already refuses a program's `(data Fd …)` against it". P1
  falsifies it under the design's own Shape D: the row's text is elaborated in the
  program's scope, both sides read `t-tcon "Fd"`, and the forged `Fd` runs to exit 139. The
  atom case of §2 is the repair, and the sentence takes a `revisit` with this SPEC as
  trigger. The same `revisit` carries §5 row 6's "the buffer routines at `lib`", which
  `E259`'s nine by-name lowerings refuse (§2), and the census's 23, which reads 24 (§2, §6).
- **For the next build of each, whichever lands second:** `E259` under B0, its `revisit`
  (§3 step 0); B9 is the branch open at `4171db0c`.
- **Follow-on:** `E82` adds `scope` at `cross` and `"scope mark"` as a `kx-made` row at the
  same wrapper, after `scope` (design §5 row 7). `enforcement/N29` retypes by rename.
- **Related:** [[arcs/parts/enforcement-N70]], [[arcs/parts/memory-discipline-M2]] §8,
  [[arcs/enforcement-arc]], [[banks/port]], `E204`, `E258`, `E259`, `E82`, `E261`, FD-151.

## 6. The pin census at HEAD

⚑ *2026-11-08: §2's census row (`:79`) and step 1 (`:156-157`, `:162`) read 22 pins at B0
and 27 under B9, counted at `4171db0c` with six types in `lib/runtime/proc.chiral`. `E257`
step 2 (`13238271`) added `CgFault` and `CgKept` (`lib/runtime/proc.chiral:23-34`) and gave
`SpawnErr` the arm `se-cgroup-kept` (`:54`) and `ExitStatus` the arm `cgroup-kept` (`:81`),
each naming `CgKept`. Re-counted by script at `48d292d9`: 24 at B0, 29 under B9.
`lowering-and-emit/LE41`'s design found the gap
(`docs/arcs/parts/lowering-and-emit-LE41.md:171-174`). Step 2's `turn.chiral` target read
`:33-46`; the same commit grew that copy, and its three refinements now fall at `:44`, `:54`
and `:55`.*

The census read the working tree at `48d292d9`, whose tracked `lib/` and `prog/` carry no
modification, by script over every `.chiral`, `.port` and `.prog` file under them.

| what | at `48d292d9` | against this SPEC |
|---|---|---|
| routing keys | `op-parse` 16 (`lib/lowering/tal/erase.chiral:91-108`); `prim2lib-table` 38, the 24, `E259`'s 11 and its three exits (`:112-156`); `crossing-wraps` 44, `poll` among them (`lib/lowering/tal/crossing-wraps.chiral:13-58`); `prim-table`'s five operators and three exits (`lib/lowering/compile-back.chiral:65-72`); `lower.chiral`'s nine by-name tests (`lib/lowering/upper/lower.chiral:237-253`, `:336`) and `seal-erase.chiral`'s four (`lib/lowering/upper/seal-erase.chiral:99-116`) | unchanged. No commit in `4171db0c..48d292d9` touches `crossing-wraps.chiral`, `erase.chiral`, `compile-back.chiral`, `lower.chiral` or `seal-erase.chiral`, so step 1's row counts stand |
| the rows' texts | no `(extern` line under `lib/` or `prog/` changed in `4171db0c..48d292d9`; every key but the three exits has a declaration; four keep two texts, `print`, `exit`, `close` and `open-rw`, the `E204` rejects and `e123` §2 already names | agrees |
| the closure | `raw-proc-spawn` reaches `SpawnRes`, then `SpawnErr`, then `CgKept` (`proc.chiral:54`), then `CgFault` (`:34`); `wait` reaches `ExitStatus`, then `CgKept` (`:81`); `run-elf` reaches `RunEnd`, then both | two pins added. Each is a `(data …)` pin with no `1` field, so its linear bit is clear and no new pin case arises |
| hand-TAL constructions | `LE41`'s census: 43 constructions of declared types, each agreeing with its declaration (`LE41.md:91-112`); `nb-cg-kept` builds `CgKept` and `CgFault` (`lib/lowering/tal/sys.chiral:2448-2475`) | every declared type a routine builds is among the 29 |
| pin texts that moved | `SpawnErr` (`proc.chiral:49-54`) and `ExitStatus` (`:77-81`); no commit since `4171db0c` touches `lib/prelude/prelude.chiral`, `lib/ports/`, `lib/memory/buf.chiral` or `prog/prapanca/backend.chiral`, so the other 25 of the 27 read as they did | step 1 takes each pin's text from its declaring module when it runs, so the count and the enumeration were the stale part |
| second texts of the new pins | `prog/shilpa/turn.chiral:27-34` declares `CgFault` and `CgKept` equal to `proc.chiral`'s, and `:36-41` `SpawnErr` equal; its `Reap` and `ExitStatus` differ by the three refinements alone; no other file under `lib/`, `prog/` or `tools/test/samples/` declares either name | step 2's repair keeps its size, re-cited at `:43-57` |

### Rows and mutants the census adds to §4

T5 reads only the names a row's own text spells (`:288-289`), and `CgKept` and `CgFault`
appear in no row's text: each is reached through another pin's fields. A leaf missing both
passes T1 to T5, which is the state this census found. The closure becomes a judged property:

- **T6:** every type name a pin's text spells, the five core atoms aside, has a pin, so
  `known-pins` is closed under fields, read off the leaf's text.
- **MK9:** the judge over the leaf's text with `CgFault`'s pin deleted, as MK7 and MK8 run:
  T6 red alone. `CgFault` is spelled by `CgKept`'s pin and by no row, so T5 holds.
- **The load side:** `handle-extern`'s closure, meeting a type name with no `kx-pin-of`
  answer, passes `(fx-unread <row text>)`, refused with `r-fixed-type` behind honesty. A leaf
  T6 would refuse then fails closed at load too.

Four more roots under `tools/test/samples/e262/`, beside step 2's about 28:

- **Q7**, PRB-123's crash at a crossing: `LE41`'s q3 (`LE41.md:191`) with `ports/sock`
  imported, so `SockPairR` is declared. `(data Mine () (m-a (s Str)) (m-b (y I64) (z I64)))`
  and `(extern socketpair (=> Unit Mine))`: `r-fixed-type`, `conv`'s refusal against
  `(=> Unit SockPairR)` (`lib/ports/sock.port:63`). MK1 turns it red with the other Q rows.
- **U2**, q3 as `LE41` ran it, the prelude its one import: `SockPairR` is undeclared, the
  row's text does not elaborate, and the refusal is `r-fixed-type` for the unread row. At
  `48d292d9` `bin/chirality check` passes this root (probe `q3.prog`, under
  `/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/e262-revisit/`),
  and `LE41` measured it at exit 139. It holds under MK1, as U does.
- **D6**, the closure at depth three: the root declares `proc.chiral`'s eight types at their
  texts except `CgKept`, written with `ck-run` first, and `raw-proc-spawn` and `wait` at
  their row texts: `r-fixed-data` naming `CgKept`. No D row before it reaches a pin only
  through two other pins' fields. MK2 turns it red.
- **D7**, `LE41`'s q1-swap from the program's side (`LE41.md:189`): `ports/sock` not
  imported, the prelude imported, the root's own `(porttype Sock)` and a `SockPairR` with
  `sp-err` first, `socketpair` at its row text: `r-fixed-data` naming `SockPairR`. `LE41`
  rests its q1-swap closure on this refusal (`LE41.md:195-196`). MK2 turns it red; MK3 and
  MK4 leave it.

PRB-123 (`records/lenses/problems.md:1729`) is covered: its own root,
`(extern bget (-> I64 I64 I64))` with no import, is Q1 (`:265`); MD-09's instances are Q2, Q4
and D's first row; `LE41`'s `socketpair` instance is Q7 and U2. Step 3 closes it (`:251`).

### Against `E298` and `LE41`

`E298` (`docs/elements/specs/E298-cell-kernel-writes-region-buffer-SPEC.md`):

- `nb-poll`'s new text names `Region` and `Bbuf` (`:39-40`), a core atom and a B9 pin, so the
  29 hold under either order.
- F1, a program's own `Bbuf` with a constructor beside `nb-poll` at that text (`:302`), is
  refused by `Bbuf`'s pin, the case of D's last row: `r-fixed-data` naming `Bbuf`. With
  `E298` built first, step 2 re-pins Phase 103's F1 from its pinned hole to that line in step
  2's commit, and step 1 writes the `nb-poll`, `read` and `read-key` rows at `E298`'s texts
  (`:26-31`). With `E262` first, `E298`'s branch B carries both (`:94`).
- The `poll` key: with `E298` first it is already gone, and step 1's 41 crossing rows are the
  list as it stands. `E298`'s S3, a declared `poll` (`:283`), reads
  `extern does not lower: poll` under either order, probe A's reading (§2).
- `E298` imports `memory/buf` into `lib/ports/sock.port`, which puts it in the compiler's own
  closure (`:83`). With `E298` first, `E259`'s 23 typed rows and its five carrier pins fall
  under the bootstrap limit (§3, `:120-128`), and the rows outside the closure under B9 are
  B0's nine in place of 32.

`LE41` (`docs/arcs/parts/lowering-and-emit-LE41.md`):

- Its resolver reads `known-pins` for every type a routine builds (`:335`); the declared
  types of its census (`:94-112`) are all among the 29, `CgKept` and `CgFault` included. Its
  step 0 stop on the two (`:342`, `:417`) is met by this count, and T6 holds it at the build's
  own HEAD.
- It resolves constructors and fields by name against the pin. `dd-equal?` compares
  constructor names in order and field names (§2 `:70`), so a pin a program passes carries
  the names the resolver reads.
- Its four internal sums' texts sit in the leaf as a second `KPin` list named by no row
  (`:337`), added by its own build. T5 and T6 read `known-pins` alone, so a type in that list
  alone satisfies neither.

### Prior art

FD-151 (2) (`records/findings.md:5026`): Rust keeps its intrinsic type table, its safety
list and its codegen in step by hand, under an upkeep comment whose own path had drifted
(`RUSTHIRINTR:216-217`). A pin list counted once by script at a commit is that class, and
`E257` step 2 is its measured case here; T6 puts the closure in the judge. GHC keeps its
primitive types in a second hand list it means to generate (`GHCPRIMOPS:82-84`), and the
data pin has no precedent among the three (FD-151's bearing). Queried over
`records/findings.md`: `wired-in` and `closed under fields`, no hit. No research is owed.
