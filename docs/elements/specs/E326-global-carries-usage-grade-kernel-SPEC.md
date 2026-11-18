---
element: E326
slug: global-carries-usage-grade-kernel
title: **A global carries the usage grade the kernel derives, and the peel hands every binder's quantity to the back end**
design: arcs/parts/emitted-speed-X12.md
status: audited
updated: 2026-11-18
---

# E326 SPEC: **A global carries the usage grade the kernel derives, and the peel hands every binder's quantity to the back end**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/emitted-speed-X12.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

## 1. Deliverable

- **After this runs:** every checked body yields a map from each global it names to the
  kernel's usage of it, the loader stores the map per def in `Sig`, every front pass that
  rewrites a body leaves that body carrying its own map, the peel puts the map and the kept
  `Pi` quantities on `NDef`, each field's quantity rides `NDCtor`'s `qs`, which `E325` adds and
  this element reads unchanged, and a library sum
  over the `NDef`s whose code the pool keeps gives each global its grade, which is `q0`
  exactly when no pool body calls the name, the entry excepted.
- **Chosen shape:** Shape K, the kernel charges the grade, carried to `NDef` and `NData`
  (design §5 "Chosen: K with F and R", table 1 questions 1, 2, 3 and 10; the carrier into
  `TFn` and the re-check are `enforcement/N84`'s, design §6 "Elements"). Rulings:
  `records/author-calls.md:760` ruled (b) with its direction,
  `docs/decisions/decision-global-grade-quantity.md` (settled, `:780` dissolved to (d)),
  and `:781`.
- **Non-goals:** a second field-quantity carrier (`E325`'s `qs` on `NDCtor` and `DCtor` is the
  one, `docs/elements/specs/E325-lowering-erases-every-position-kernel-SPEC.md` §3 step 2);
  grades in `TalTy`, `TFn` or `TalSig`, the graded register table,
  and the TAL re-check `qfits(derived, carried)` (`enforcement/N84`,
  `docs/arcs/enforcement-arc.md:1691`); any reader of the grade (`X15`, open); a site count
  beside the grade (design §5, K over P); any change to emitted code.

## 2. What the code forces

Read at `9b21fc0a` with `E325`, `E316` and `E323` unbuilt. Step 0 re-reads every line below
on the base it builds from.

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `lib/typing/kernel.chiral:1101-1105`, `infer-global` | charges `q1` to the global in a map beside the local vector | answers `(tc-ok (eval-term nil ty) (uzero (ctx-len c)))`; the usage is a bare `(List Qty)` in `TcR`, `CkR`, `UR` and `CaseSt` (`:431-437`) and at 25 type sites, built at 61 `tc-ok`/`ck-ok`/`u-ok` sites | constrains: the map needs a home in the usage value itself, below |
| `lib/typing/qtt.chiral:50-78`, `uzero` `uadd` `uscale` `ujoin` | "act on both halves" (catalog row) | each walks one `(List Qty)`; the kernel combines at `:713`, `:1212`, `:1441`, `:1670`, `:1701`, `:1704`, `:1706`; no file outside `qtt` and `kernel` calls them (`prog/scriba/command-loop.chiral:1650` names `uscale` in a comment); one file outside the kernel reads the usage as a list, `tools/test/samples/e170_infer_arms.prog`'s `ia-useq (-> (List Qty) (List Qty) Bool)` (`:221-229`), applied to `tc-ok`/`ck-ok` usages at `:317` and `:396` | constrains: a usage record `UseQ` holding both halves, so the seven combining sites keep their text and act on the map through the combinators |
| local-only helpers, `kernel.chiral:642-662`, `:698-716`, `:1498-1517` | not named | `u-onehot`, `u-one`, `last-qty`, `drop-last`, `strip-binder`, `close-binder`, `nth-qty`, `take-qty`, `check-binders` index the local vector | constrains: each reads and rewrites the `loc` half and passes the map half through unchanged; `close-binder` keeps `qfits` on the local slot alone |
| `kernel.chiral:237-247`, `Sig` | "the loader stores each def's map in `Sig`" | nine fields; `mk-sig` in code, comments excluded, 43 times: the constructor's declaration (`kernel.chiral:238`) and 42 patterns and constructions (`kernel` 9, `loader` 24 on 16 lines, `specialize-singleton` 3, `closconv-driver` 2, `seal-erase` 2, `kernel-core` 1, `tools/test/samples/e170_infer_arms.prog` 1), no other file in `lib/`, `prog/` or `tools/`; `E316` rewrites the `specialize-singleton` sites (E316 SPEC `:565-571`) and `E323` adds `lib/lowering/upper/eta-def.chiral` with two more (its prototype, `records/probes/session-5ac3cc62-le57.tar.xz` `le57a/libPW/lowering/upper/eta-def.chiral:161`); the globals entry type `(Pair Str (Pair Term Term))` at 28 sites | constrains: a tenth field `gmaps (List (Pair Str GMap))` keyed by def name, accessor `sig-gmaps`, which moves every `mk-sig` pattern and construction on the built base by one variable, `eta-def.chiral`'s included, and leaves the 28 entry sites alone |
| `lib/module/loader.chiral:392-405`, `load-def` | the loader drops the usage it computes | `((ck-ok u) (ld-ok s2))` drops `u`; `load-finish` (`:435`) checks a declared def's body the same way | agrees: both arms store `u`'s map under the def's name |
| `lib/lowering/upper/specialize-singleton.chiral:229-232` | writes the map of each body it rewrites | today it ends in `mk-sig` with no check. `E316` (SPEC audited, `docs/elements/specs/E316-singleton-pass-retypes-only-dict-SPEC.md:24`, `:130-131`) makes `sp-run` end in the kernel's check over every global of the returned `Sig` whenever the pass changed anything, and rewrites `front-load`'s arm to case on its result (`:132-135`) | constrains: on `E316`'s tree the pass's maps are the maps its own kernel re-check returns, so `E316` lands first and `E326` stores what `sp-run`'s check yields |
| `E323`'s `eta-def` (SPEC audited, `docs/elements/specs/E323-every-def-lowers-at-types-SPEC.md:52`, `:57`) | not named by the design | a third body rewrite in `front-load`, after `seal-erase`, ending in the loader's own `check` call over the rewritten `Sig`; it edits the same `spr-ok` arm `E316` writes | constrains: `E323` lands before `E326`, and `E326` stores what `eta-def`'s re-check returns for every def it checks |
| `lib/lowering/upper/seal-erase.chiral:1-25`, `lib/module/loader.chiral:484-493` | not named by the design | `seal-erase` places a seal block's body where the call sat. The block is the argument at `seal-fixed-ty`'s `q1` domain `k` (`loader.chiral:487`); the `qw` at `:489` is the inner binder `u`'s, and a lambda's body is charged unscaled, so the loader charged the block's globals `qmul q1 x = x` (`qtt.chiral:24-31`) and the placed body is charged `x`. The other arguments, `A`, the row and `seal-arr`'s `n` (`lib/memory/buf.chiral:67-69`), sit at `q0` domains and leave no entry; the head is a `t-prim`, and the substituted `(unit)` and `Unit` name no global (`seal-erase.chiral:35-37`). `sle-block` and `sle-exit` (`:80-96`) rewrite only a literal two-binder block | agrees: for every body `seal-erase` rewrites, the map is equal to the map before it, so the map of the last check before `seal-erase`, the loader's or `E316`'s, stays on the body unless `E323`'s re-check re-derives it |
| `lib/lowering/upper/closconv-driver.chiral:316-330`, `closconv-sig-x` | writes the map of every body it rewrites and builds, by the kernel's rules | `rewrite-defs` rewrites the globals and `app-glob` appends the `$applyn` dispatchers, whose arms hold the lambda bodies; P4 (design §2) has the kernel refuse 27 of its outputs, so no kernel check can supply them | constrains: a syntactic walk `gm-term` applies the kernel's global rules to closure conversion's output, below; a body the pass leaves unchanged keeps its stored map |
| `lib/lowering/lowspec.chiral:56-57`, `:69-70`, `NDef`, `NDCtor` | the map and kept `Pi` quantities on `NDef`, each field's quantity on `NData` | `ndef name params ret erased body` (15 sites); a field exists only inside `ndctor cn ftys` today. `E325`, ordered first, makes it `(ndctor (cn Str) (ftys (List NTalTy)) (qs (List I64)))` and `DCtor` likewise, `ctors->n` building `(ndctor cn ftys (field-qs fields))`, every field's declared quantity as a code (E325 SPEC §3 step 2; `docs/elements/ledger.md:578`, "NDCtor and DCtor carry each field's quantity with the kept field types"); `lowspec` imports only the prelude and carries quantities as `I64` codes, as `nc-let` does (`compile-front.chiral:31`, `qty->i`) | constrains: `NDef` gains `(pqs (List I64))` and `(gm (List (Pair Str I64)))`, as codes, appended last. The field quantity has one carrier, `E325`'s `qs`; `E326` adds no `NDCtor` field and edits no `ndctor` site |
| `lib/lowering/compile-front.chiral:199-208`, `:264-278`, `:360-372` | the peel reads the kept quantities off the type | `ty-kept-doms` already walks the kept `t-pi` binders; `peel-def`'s two arms both build `ndef`; `peel-globals` walks `(List (Pair Str (Pair Term Term)))` | agrees: `ty-kept-qs` beside `ty-kept-doms`, `peel-globals` given `sig-gmaps`. `E325` edits `tnc-keep`'s call, `field-tys->n` and `ctors->n` in this file (E325 SPEC §3 step 2), so the step rebases on it |
| `lib/lowering/compile-back.chiral:208-254`, `prune-fix`, `opt-tfns` | the grade is summed over the bodies the pool holds, read before `fold` | `prune-fix` returns the kept `(Pair TFn NFn)` list; `instrs-calls`/`block-calls` (`:155-166`) already collect `i-call` names | agrees: `pool-grades` sums the `gm` of each `NDef` whose main TFn `prune-fix` keeps, plus `q1` for the entry |
| names | free | `UseQ`, `mk-use`, `GMap`, `gm-*`, `u-loc`, `u-gm`, `sig-gmaps`, `gmaps`, `ty-kept-qs`, `pool-grades`, `gate-global-grade` match nothing in `lib/`, `prog/`, `tools/test/` (grep, 2026-11-18); `usage` and `Usage` are taken | constrains: the record is `UseQ`/`mk-use` |
| the phase number | not named | `run-tests.sh` dispatches up to 100, with `46` in another lane's working tree; SPECs claim 101 to 124, `E325`'s draft Phase 124 (`tools/test/erase-q0.sh`, E325 SPEC §3 step 4, §4), fixtures under `tools/test/samples/le60/` | constrains: Phase 125 and `tools/test/samples/e326/`, apart from `E325`'s; step 0 re-reads both |

**The usage record.** `(data UseQ () (mk-use (loc (List Qty)) (gm GMap)))` with
`GMap = (List (Pair Str Qty))`, kept normal: no entry at `q0`, so a grade of zero is
absence. `uzero n` is `(mk-use (zeros n) nil)`; `uadd` adds both halves (`qadd`, union);
`uscale q` scales both (`qmul`, dropping entries that reach `q0`); `ujoin` joins both, an
absent entry reading `q0` (`qjoin`), which is how `op-cmp?` reaches `qw` (design §7).
`gm-one n` is the map `{n: q1}`, and `infer-global` answers `(mk-use (zeros len) (gm-one n))`.
The map is an association list because the kernel already keeps its tables that way
(`assoc-t`, `kernel.chiral:398-399`) and `prelude/map` would add an import to the kernel.

**`gm-term`, closure conversion's rule.** Over a `Term` at a scale `s`: a global charges
`{n: s}`; a variable or literal charges nothing; an application spine with a global or
primitive head charges the head at `s` and each argument at `qmul s q`, `q` the head type's
`t-pi` quantity at that position read from the output `Sig` (the dispatchers' types
included: `u-apply-ty` builds every domain through `mk-pi` at code 2, `qw`,
`lib/lowering/upper/closconv.chiral:1092-1098`, `:1475`, so a local head's call, rewritten to
its `$apply` global, charges each argument at `qmul s qw`, and `E325` has already written 0 at
each `q0` argument there); a spine with any other head charges each argument at `qmul s qw`; a constructor charges
each argument at `qmul s q`, `q` its field's quantity from the `DataDecl`; a `let` at `q`
charges its value at `qmul s q` and its body at `s`; a case charges its scrutinee at `s` and
the `ujoin` of its arms; an annotation's type, a `t-pi`, a universe and a row charge nothing.
Every unknown position is `qw`, which keeps zero exact and fits under `qfits`.

**Refusals:** none. Every target admits the chosen shape.

**Order.** `E316` built, then `E323` built, then `E325` built (`E325` waits on `E322`),
then `E326`. `E316` and `E323` each rewrite `front-load`'s arm and supply the kernel
re-checks whose maps `E326` stores; `E325` is the design's blocking condition (design §6
Order) and edits `compile-front.chiral` and the closure pass beneath this element. A
lib-touching build on an older base is re-run on `HEAD` before it lands.

## 3. Change plan (ordered, commit-sized)

### Step 0: preconditions and the prototype, no commit

- `docs/elements/ledger.md` reads `built` for `E316`, `E322`, `E323` and `E325`, and `HEAD`
  carries their commits. Record `bin/chirality-bin`'s sha256. Re-read every §2 line on that
  base and re-grep the names; a moved line is re-cited, a refused shape stops the run for a
  `revisit` of the design.
- Re-read `run-tests.sh` and every SPEC for phase numbers; take 125, or the next free above
  `E325`'s.
- Prototype steps 1 to 3 in a scratch copy of `lib/` and run the gate root (step 4) against
  it, compiled under `tools/contain/contain.sh -m 1024 -t 900 --`, one compile at a time:
  R1 on the compiler's blob must report zero disagreements. A disagreement stops the run and
  is reported by name and class (a global charged in a type position, a constant def lowered
  without an `i-call`, a dispatch body without its map) as a `revisit` trigger on the design.
- Measure the self-compile's user plus system CPU, five runs each on the base and the
  prototype, medians, for step 5's record.

### Step 1: the map in the kernel and the loader

- **Target:** `lib/typing/qtt.chiral` (`UseQ`, `mk-use`, `GMap`, `gm-one`, `gm-add`,
  `gm-scale`, `gm-join`, `u-loc`, `u-gm`; `uzero`, `uadd`, `uscale`, `ujoin` over `UseQ`);
  `lib/typing/kernel.chiral` (the 25 `(List Qty)` usage sites to `UseQ`, `infer-global`, the
  local-only helpers of §2 on the `loc` half, `Sig`'s tenth field and `sig-gmaps`, the 9
  `mk-sig` sites beside the declaration); `lib/typing/kernel-core.chiral` (1 site);
  `lib/module/loader.chiral` (`load-def` and `load-finish` store `(u-gm u)` under the def's
  name; 24 `mk-sig` sites on 16 lines); the `mk-sig` sites in `specialize-singleton.chiral`
  (as `E316` leaves them), `lib/lowering/upper/eta-def.chiral` (`E323`'s), `closconv-driver.chiral`,
  `seal-erase.chiral` and `tools/test/samples/e170_infer_arms.prog`, each passing `gmaps`
  through; `e170_infer_arms.prog`'s `ia-useq` compares the `loc` halves of two `UseQ`
  values, `u-loc` read at its two call sites.
- **Change:** the map rides every derivation; the loader keeps it; no other reader.
- **Size:** M, about 140 new lines and 50 mechanical edits.
- **Build rule:** compiler source, no emission change; first agreement expected at
  `C1 == C2`.

### Step 2: the front passes write their maps

- **Target:** `specialize-singleton.chiral` (`sp-run`'s re-check, `E316`'s, writes each
  checked def's map into `gmaps`); `E323`'s `eta-def` re-check likewise;
  `lib/lowering/upper/closconv-driver.chiral` (`gm-term`; `closconv-sig-x` writes the map of
  every def `rewrite-defs` changed and of every dispatcher `app-glob` appends, and keeps the
  stored map of a def it left unchanged, marked by the rewrite itself).
- **Change:** every body `front-load` and `front-round` hand on carries a map: the last
  kernel check's where one ran over that exact body, for a body `seal-erase` rewrote the map
  of the last check before it (the loader's or `E316`'s), which §2 shows equal to the
  rewritten body's, `gm-term`'s for a body closure conversion wrote.
- **Size:** M, about 90 lines.
- **Build rule:** as step 1, `C1 == C2`.

### Step 3: the peel carries the quantities, and the sum

- **Target:** `lib/lowering/lowspec.chiral` (`NDef` gains `pqs` and `gm`, last);
  `lib/lowering/compile-front.chiral` (`ty-kept-qs`; `peel-def`'s two arms; `peel-globals`
  reads `sig-gmaps`; `bridge-sig`); the other 14 `ndef` sites, each binding the new fields;
  no `ndctor` site, since the field quantities ride `E325`'s `qs`;
  `lib/lowering/compile-back.chiral` (`pool-grades`: over the `NDef`s whose
  main TFn `prune-fix` keeps, the `gm-add` of their `gm`, plus `q1` for the entry, answered
  as `(List (Pair Str I64))`).
- **Change:** `nc-let` keeps its `q` as today. The back end reads none of the new fields.
- **Size:** M, about 60 lines and 15 mechanical edits.
- **Build rule:** as step 1, `C1 == C2`.

### Step 4: Phase 125

- **Target:** `prog/gate-global-grade.chiral`, `tools/test/global-grade.sh`,
  `tools/test/samples/e326/` (`f1`, `f2`, `f3`, `f4`, `f6`, `f7` from
  `records/probes/session-5ac3cc62-x12rr.tar.xz` `x12rr/`; `p2c`, `p4c` from the decision
  note's probe (`docs/decisions/decision-global-grade-quantity.md` §8), whose session
  scratchpad is not in the tree, so the sources are given here, sha256 prefixes
  `48f3380cfea493d6` and `c4eaa2d6c8eaf473` as written, one line per def),
  `tools/test/run-tests.sh`.

  `p2c.chiral`:
  ```
  (def g (-> I64 I64) (lam (x) 305419896))
  (def k0 (-> (0 f (-> I64 I64)) I64 I64) (lam (f n) n))
  (def ap (-> (-> (0 f (-> I64 I64)) I64 I64) I64 I64) (lam (k n) (k g n)))
  (def compile-main (-> I64 I64) (lam (n) (ap k0 7)))
  ```
  `p4c.chiral`:
  ```
  (def g (-> I64 I64) (lam (x) 305419896))
  (def k0 (-> (0 f (-> I64 I64)) I64 I64) (lam (f n) n))
  (def compile-main (-> I64 I64) (lam (n) (k0 g 7)))
  ```
- **Change:** the root runs `front-load`, `front-round`, `compile-fn` per `NDef` and
  `prune-fix` over one blob and entry, as `prog/optimizer-census.prog` does (design §2 Measurements, `gp.prog`),
  reads the pool before `opt-tfns`, and prints per global its `pool-grades` grade beside the
  number of `i-call`s naming it across the kept TFns, outlined blocks included, and the
  disagreements on zero. The script runs the rows of §4 and the mutants against their pins.
  Dispatch: `run_phase 125 "a global carries the kernel's usage grade, zero exactly when uncalled (E326)" global-grade.sh`.
- **Size:** M, about 30 lines of root and 120 of script.
- **Build rule:** a new root and a gate; the promoted compiler from step 3 compiles it.

### Step 5: records

- **Target:** `docs/elements/ledger.md` `E326` to `built`, its check naming Phase 125;
  `docs/definitions/status-ledger.md` its rung; the roster row
  (`docs/arcs/emitted-speed-arc.md`) to `built`; `docs/banks/erasure.md` gains the grade as a
  neighbour row (design §2 Banks); step 0's CPU medians appended at the end of
  `records/emitted-speed-arc.md`.
- **Size:** S.

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]]: build-new, test, promote, generations from the same blob until two
> consecutive agree, a non-empty check before every `cmp`, a stop at `C4`. A comment-only
> edit counts.

## 4. Conformance gate

- **Baseline:** no global carries a grade; `infer-global` charges nothing and the loader
  drops the usage (`kernel.chiral:1101-1105`, `loader.chiral:403-404`). On the shipped
  binary `f2`, `f4` and `f6` time out (design §8), and Phase 125 does not exist.
- **Expected:** Phase 125 green on the promoted binary:
  - **R1, zero agreement.** On the compiler's blob, every global's grade is `q0` exactly
    when no kept TFn calls it, the entry carrying its `q1`; disagreements 0. The root prints
    the global count and the count at `q0`, recorded at step 4. A dead recursive group is
    non-zero and called, and agrees.
  - **R2, an erased argument charges 0.** `f1` (a `q=0` domain of a global head) and `f3`
    (a `q=0` `let` value): `g` graded `q0`, no pool call, each exits 7 under a 5 s timeout.
  - **R3, the dispatch body counts.** `p2c` (a value reference at a `q=0` domain of a local
    head) and `p4c` (of a global head): `g` graded above `q0` through the map closure
    conversion writes for its dispatcher, the pool calls it, each exits 7.
  - **R4, the lowering erases what the kernel erases.** `f2`, `f4`, `f6`: `g` graded `q0`, no
    pool body calls it, each exits 7 under a 5 s timeout.
  - **R5, control.** `f7`: `g` graded above `q0`, called, times out (124) under 5 s.
- **Named phase:** Phase 125, "a global carries the kernel's usage grade, zero exactly when
  uncalled (E326)".
- **Mutants**, each the gate root compiled against a scratch `lib/` copy with one edit,
  each run, each verdict pinned in the script:
  - **M1:** `infer-global` charges nothing. R1 reddens: every called global reads `q0`.
  - **M2:** `closconv-sig-x` writes no map for a body it builds or rewrites. R3 reddens on
    `p2c` and `p4c`; whether R1 also reddens on the compiler is recorded at step 4.
  - **M3:** `E325`'s lowering reverted, its Phase 124 M1 and M2 edits together (E325 SPEC
    §3 step 4). R4 reddens on `f2`, `f4` and `f6`, by two readings. On `f4` the constructor's
    field is `q0` in the `DataDecl`, so `g` is graded `q0` while the pool calls it, an R1
    disagreement. On `f2` and `f6` the argument at the local head reaches `ap`'s rewritten
    body at its `$apply` global's `qw` domain, so `gm-term` grades `g` above `q0`, the pool
    calls it, zero agrees, and the row fails on its grade and its exit 124.
  - **M4:** `uscale` leaves the map half unscaled. R2 reddens on `f1` and `f3`: `g` charged
    above `q0` with no pool call.
- **What this gate proves before `enforcement/N84`.** That the grade is the kernel's usage,
  carried from every checked body through the loader, the front passes and the peel onto
  `NDef`; that `pool-grades`, the sum `X15` will read over the bodies that lower, closure
  conversion's included (design table 1 question 3), is `q0` exactly when the lowered pool
  calls nothing by that name; and that an erased position charges 0. It does not prove that
  a grade fits the usage re-derived on the TAL per register and per TFn
  (`qfits(derived, carried)`), that any pass after the pool keeps grades, or anything
  between `q1` and `qw`; those are `enforcement/N84`'s (`docs/arcs/enforcement-arc.md:1691`),
  and `X15` reads no grade until `N84`'s re-check ships (design §6 Order).
- **Done when:** Phase 125 is green on the promoted binary with R1 to R5 holding and M1 to M4
  each reddening its named row.

## 5. Residue and links

- **Deliberately unbuilt:** the grade in the typed pool and its re-check,
  `enforcement/N84`; the shipping call site of the re-check, `enforcement/N8` (`E18`); value
  agreement per rewrite, `enforcement/N23` and `N43`; the reader, `emitted-speed/X15`.
- **Follow-on:** `emitted-speed/X15` reads `pool-grades`' zero; `enforcement/N84` reads
  `NDef`'s `pqs` and `gm` and the `qs` that `E325` puts on `NDCtor` and `DCtor`. The design's carried revisits stand (design
  §6, "Carried to existing rows"): `E318`, `E321`, `E296`, `E264`, `X18`.
- **Prior art.** No new fork at this stage. Linear Core's per-binding re-typing
  (LINCOREPOPL:1057, :1086) and QTT's scaling (`records/findings.md` `FD-51` §4) carry the
  rule; `FD-200` §3 finds no compiler that grades a global; `FD-199` §1 places GHC's
  occurrence count beside its types, the separate count the ruling sets aside. No query run;
  no research owed.
- **Related:** [[arcs/parts/emitted-speed-X12]], [[arcs/emitted-speed-arc]],
  [[arcs/enforcement-arc]], [[decisions/decision-global-grade-quantity]],
  [[arcs/parts/lowering-and-emit-LE60]] (`E325`), `E316`, `E322`, `E323`,
  [[banks/erasure]], [[records/findings]].

## 6. SPEC audit, 2026-11-18

PASS after FIXes, no FLAG.

- **`seal-erase`.** The block sits at `seal-fixed-ty`'s `q1` domain `k` (`loader.chiral:487`),
  and the `qw` at `:489` is the inner binder `u`'s. The loader charges the block's globals
  `x`, the placed body is charged `x`, and every other argument is at a `q0` domain, so the map
  is equal before and after for every body the pass rewrites, `seal-arr`, `seal-bytes` and
  `seal-harr` included. No body moves a zero. §2's row, step 2 and §5 rewritten on that
  ground; the residue row for a tighter map is gone, since none exists.
- **The tenth `Sig` field.** The file list was complete in `lib/`, `prog/` and `tools/`; the
  counts were lines with comments, now code occurrences, 42 beside the declaration. Two misses
  added to step 1: `E323`'s new `eta-def.chiral` (two sites, prototype `:161`), and
  `e170_infer_arms.prog`'s `ia-useq`, which reads a usage as `(List Qty)`.
- **The field-quantity carrier.** `E325` gives `NDCtor` and `DCtor` `qs`, every field's
  quantity, and lands first. `E326`'s `fqs` duplicated it. The one carrier is `E325`'s `qs`;
  step 3 drops `fqs` and the `ndctor` edits, and `N84`'s follow-on reads `qs`.
- **Phase 125 against 124.** `E325` holds Phase 124 and `samples/le60/`; 125 and
  `samples/e326/` are free. M3 re-read: on `f2` and `f6` the `$apply` global's `qw` domains
  (`closconv.chiral:1092-1098`, `:1475`) grade `g` above `q0`, so R4 reddens by grade and exit,
  and only `f4` gives the R1 disagreement; `gm-term`'s local-head clause now names that rule.
- **Citations.** `E325` SPEC cites moved to section names, since its lines shift under its own
  audit; design §2 P1 re-pointed at §2 Measurements; `p2c` and `p4c` inlined, since their
  scratchpad is outside the tree (sha256 prefixes re-verified). Every other `file:line` holds.
