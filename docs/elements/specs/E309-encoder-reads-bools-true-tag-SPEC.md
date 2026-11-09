---
element: E309
slug: encoder-reads-bools-true-tag
title: **The encoder reads Bool's true tag from its declaration**
design: arcs/parts/lowering-and-emit-LE47.md
status: audited
updated: 2026-11-09
---

# E309 SPEC: **The encoder reads Bool's true tag from its declaration**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/lowering-and-emit-LE47.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Code read at `HEAD` `105f3ff4`. Probes `sp0` to `sp3` ran as single `bin/chirality run`
calls under `tools/contain/contain.sh -m 1024 -t 60`, each under 20 MB peak, subjects
beside the design's in this session's scratchpad `le47/`. No compiler build, suite or
census ran.

The lowering refuses the `Mach` value the design's Shape A first named, `(x64-at bt)`:
§2's first row. The `revisit` on `docs/arcs/parts/lowering-and-emit-LE47.md` with this
run as its trigger answered AMEND (`records/lowering-and-emit.md` `LE-10`): `bt` reaches
the arms as an argument to `Mach`'s five comparing slots (R-a, LE47 §5 question 11), and
§3 step 3 is spelled to it. Every other target admits the shape.

## 1. Deliverable

- **After this runs:** the setcc a comparison writes and the jcc a fused compare-branch
  skips on are chosen from `true`'s index in `E262`'s `Bool` pin, read through `E300`'s
  resolver in `emit-elf-m`; an emit whose `Bool` pin is anything other than `true` and
  `false`, nullary, class `dc-enum`, is an `elf-err` naming `Bool`; the bound `Unit`
  crossing at `lib/lowering/tal/erase.chiral:338` builds `unit` through `E294`'s `i-con`
  arm. A compiler built with `Bool` swapped in its pin and its prelude reads every
  comparison right.
- **Chosen shape:** Shape A, `docs/arcs/parts/lowering-and-emit-LE47.md` §4 and §5, with
  §5 questions 1 to 10 as dispositioned there.
- **Non-goals:** the 164 hand compare cases and the hand libraries' literals (`E300`,
  LE47 §5 question 5); `tal/eval`'s comparisons (question 6); any program image, since the
  pin places `true` at index 0 and every byte resolves to today's (LE47 §4 A, *Forbids*).

## 2. What the code forces

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `lib/lowering/x64/mach.chiral:1700` (`x64`) | `x64` becomes `(x64-at bt)`, "a function of one word" (LE47 §4 A, *Costs*) | `specialize-singleton` finds a `Mach` only as a global whose body is the constructor itself: `find-con-global` matches `(t-con home cn args)` and skips every other body (`lib/lowering/upper/specialize-singleton.chiral:65-75`), and lifts each inline field to a closed global `x64$i` (`lift-lifted`, `:195`). A `Mach` built under `(lam (bt) ...)` is never found, so it threads as a runtime dict and its def stays upper. Probe `sp1`, a two-function record built inside `(lam (k) ...)` with one field closing over `k`, fails to compile with *"compile-main <- m-at: extern does not lower: lambda stays upper"*; `sp0`, the same record as a constant global, exits 42 | **refuses** |
| `mach.chiral:355` (`op-bytes`), `:987` (`bini-body`) | `op-bytes` and `bini-body` choose setcc by `(op, bt)`; nine compare arms | the three register arms `:371-375` and the three immediate arms `:1025-1033` take the setcc byte from `bt`. `bini-body` also calls `op-bytes` at fourteen fallback sites (`:1001` to `:1053`), so `bini-body` takes `bt` whole, and the other callers of either take it too: `x-bini` `:1057-1061`, `x-binr` `:1552-1558`, `x-binir` `:1562-1566`, and `x64`'s inline `bin` slot `:1722` | constrains: `bt` as the first parameter of `op-bytes`, `bini-body`, `x-bini`, `x-binr`, `x-binir` |
| `mach.chiral:1221` (`fjc-cc`), `:1241` (`x-fjc`) | `fjc-cc` tests `(=i tag bt)` | `fjc-cc (op tag)` tests `(=i tag 0)` in three arms; `x-fjc` is its one caller (`:1245`) | constrains: `bt` first in both |
| `mach.chiral:347`, `:1218-1219` | the two comments restated | they state `true` at tag 0 | agrees |
| `lib/lowering/x64/emit.chiral:8-15` | three entries pass `bt` | `emit-truthful`, `emit` and `emit-param` each name `x64`; only `emit` has callers (`compile-emit.chiral:394`, `prog/zero-subject.chiral:99`, `prog/e273-i64str-subject.chiral:52`), the other two none in `lib/` or `prog/` | agrees |
| `lib/lowering/compile-emit.chiral:376-394` (`emit-elf-m`) | `bt` read and refused beside `E300`'s resolution, as an `elf-err` | every refusal is a `case` answering `elf-err` ahead of `(emit image ...)` at `:394`; the file already imports `lowering/tal/erase` (`:19`), whose `data-class` (`erase.chiral:94-98`) answers `dc-enum` for all-nullary constructors | agrees |
| `E262`'s pins, `E300`'s resolver | `E300`'s resolver reads `Bool`'s pin | a pin is `(kx-pin (dname Str) (text Str))` in `known-pins`, read by `kx-pin-of` (`docs/elements/specs/E262-one-table-every-compiler-known-SPEC.md:148-150`). `E300`'s SPEC (`docs/elements/specs/E300-hand-written-tal-routine-names-SPEC.md`) is the unfilled scaffold, `status: draft`, every section a placeholder, so the resolver `LE41` §4 A describes, reading `known-pins` and computing a tag as the constructor's index (`docs/arcs/parts/lowering-and-emit-LE41.md:267-273`), has no module or function name yet | constrains: step 0 reads the names `E300`'s SPEC §3 fixes and its build carries, and step 2 calls them |
| `erase.chiral:338` | `(i-con dst "Unit" "unit" nil ty)` erased through the `i-con` arm | the crossing sits in `erase-instr-onto`'s `i-prim` arm (`:335-343`). The built `i-con` goes through `erase-instr`, whose arm `E294` rewrites (`E294` SPEC `:194-197`); `erase-instr-onto`'s own `i-con` arm at `:346` serves the transparent class and is bypassed. `Unit` is `dc-enum` (`:94-98`), and `datas->n-k` drops only a type with a field that fails to lower (`lib/lowering/compile-front.chiral:390-396`), which `Unit` lacks | agrees |
| `lib/lowering/mach/emit-core.chiral:359-371` (`emit-jtb-bodies`) | nine `emit-core` functions carry `bt` (LE47 §4 A) | `emit-jtb-bodies` takes the `Mach` (`:359`), calls `emit-code` (`:369`) and is called by it (`:508`), so it is a tenth carrier. The ten pass `m` at nineteen calls (`:220`, `:222`, `:369`, `:371`, `:413`, `:415`, `:467`, `:470`, `:487`, `:489`, `:508`, `:514`, `:517`, `:534`, `:548`, `:549`, `:564`, `:572`, `:578`); `emit-args-res`, `emit-binds`, `store-params` and `emit-data` take the `Mach` and reach no comparing slot | constrains: `bt` in ten functions |
| `prog/e259-region-buffer.prog:62` | absent from the design | `e259-listing` calls `emit-fn` with the listing instance; the probe imports no `lowering/x64/` module, because two `Mach` values in one program leave `specialize-singletons` no singleton (`:21-24`). `compile-emit.chiral` imports `lowering/x64/emit` (`:14`), so a `bool-true-tag` homed there cannot reach the probe. Phase 61 compiles it (`tools/test/run-tests.sh:417`, `tools/test/region-buffer.sh:45`) | constrains: `bool-true-tag` homed in a module whose closure holds no `lowering/x64/` module; the probe passes its `bt-ok` value |
| `tools/test/samples/e284/op-probe.prog:83` | passes `bt` to `op-bytes` | it prints `(blen (op-bytes o))`. `x-setcc` writes the same six bytes at any cc (`mach.chiral:153-155`), so the count is the same at either tag | constrains: `(op-bytes 0 o)`, Phase 79's outputs unchanged |
| `tools/test/op-agree.sh:104-105`, `:111-112`, `:136-137` | three needles respelled | each needle and its replacement quote `bini-body`'s `op-mulhi` arm `(op-bytes op)`, and `edit` refuses a needle matching no line (`:51-57`). The `((op-shl)   x-shl-cl))))` needles at `:103` and `:135` quote an `op-bytes` arm this element leaves alone | constrains: six lines respelled to `(op-bytes bt op)`, MU3, MU4 and MU8 keeping their red sets |
| `tools/bench/crypto-kernel.sh:274-283` | absent from the design | the needle `PEEPN` quotes `emit.chiral:12`'s body, `(emit-with-peep x64 alloc-growing x64-peep fns lits)`, and the bench prints `pass-set UNKNOWN` and exits 3 unless it matches once | constrains: respelled to `emit`'s new body |

- **Constraints carried into §3:** `bt` as the first parameter of every encoder function
  it reaches, of `Mach`'s five comparing slots and of ten `emit-core` functions; `x64`
  kept a constant record; the pin reader named from `E300`'s SPEC and build at step 0;
  `bool-true-tag` in a module free of `lowering/x64/`, so `e259`'s listing probe reads
  it; the `Unit` step through `erase-instr`; four test-side edits, one the design missed
  (`crypto-kernel.sh`), landing in step 3's commit.
- **Refusal:** `x64-at`. Two spellings keep Shape A's law and both lower. The LE47
  revisit (`LE-10`) took R-a:
  - **R-a, slot arity.** `Mach`'s `bin`, `bini`, `binr`, `binir` and `fjc` slots
    (`lib/lowering/mach/mach.chiral:31-64`) take `bt`; `emit-core`'s five slot calls pass
    it, threaded from `emit-with-peep`; the second instance
    `lib/lowering/listing/mach.chiral` takes and ignores it. `x64` stays a constant.
    Probe `sp3`, a constant record whose field takes the word as an argument, exits 42.
  - **R-b, a pin-derived global.** One global `x64-bt I64` holds the reader's answer over
    `known-pins`, read by the arms; `x64` stays a constant; `emit-elf-m` refuses as
    designed. Probe `sp2`, a constant record whose field reads a computed global, exits
    42. `emit` then takes no `bt`, which changes LE47 §4 A's "passes `true`'s index `bt`
    into `emit`" and the generator edits. Declined: the global's answer for a refused pin
    is a literal tag, and its correctness rests on every caller of `emit` refusing first.

## 3. Change plan (ordered, commit-sized)

### Step 0: re-check
- **Target:** the tree, no edit.
- **Change:** `E262`, `E294` and `E300` read `built` in `docs/elements/ledger.md` (all
  three read `design` at `:515`, `:547`, `:553`); record `E262`'s `known-pins` and
  `E300`'s pin reader by their built names. The reader is the one `E300`'s SPEC §3 names
  (`docs/elements/specs/E300-hand-written-tal-routine-names-SPEC.md`, drafting, every
  section a placeholder), the resolver of `LE41` §4 A; step 2 needs from it `Bool`'s
  constructors as a `(List DCtor)` for `data-class` (`erase.chiral:93`), or their names
  and field counts to build one, and needs its module's closure free of `lowering/x64/`;
  either missing, stop and report; `grep` for
  `Phase 110`, `phase 110` and `run_phase 110` finds nothing (else take the next free);
  the design's subjects `f0`, `f1`, `s0`, `s1`, `b0`, `b3`, `x3`, `x4`, `x6` copied to
  `tools/test/samples/e309/` and read under the promoted compiler (with `E262` built,
  `f1`, `s1`, `b3`, `x3`, `x4`, `x6` refused at load naming `Bool`); every corpus root's
  ELF sha256 recorded for S1.
- **Size:** S

### Step 1: the `Unit` crossing through the `i-con` arm
- **Target:** `lib/lowering/tal/erase.chiral`, `erase-instr-onto` `:337-338`, comment
  `:324-326`.
- **Change:** the `true` arm erases `(i-con dst "Unit" "unit" nil ty)` through
  `erase-instr env`, `xi-err` answering `xc-err`, `xi-ok ni` answering
  `(xc-ok (n-seq (n-call dst wrapper srcs) (n-seq ni tail)))`; the comment states the
  `Unit` result resolved through its declaration.
- **Size:** S, about 5 lines

### Step 2: the `Bool` reader and its refusal
- **Target:** new `lib/lowering/tal/bool-tag.chiral` holding `BtR` and `bool-true-tag`,
  importing `lowering/tal/known-externs`, `lowering/tal/erase` and `E300`'s reader module,
  its closure holding no `lowering/x64/` module; `lib/lowering/compile-emit.chiral`, its
  import and `emit-elf-m` `:376-394`.
- **Change:** `(data BtR () (bt-ok (bt I64)) (bt-err (msg Str)))`;
  `bool-true-tag (-> (List KPin) BtR)` finds `Bool` through `E300`'s reader, answers
  `bt-err` naming `Bool` and the pin text when it is absent, holds other than two
  constructors, names any constructor other than `true` and `false`, or `data-class`
  answers other than `dc-enum`, and otherwise `bt-ok` of `true`'s index. `emit-elf-m`
  cases `(bool-true-tag known-pins)` ahead of `:394`, `bt-err` as
  `elf-err "E309 Bool pin REFUSED emit: ..."`. The function takes the list as an argument
  so the phase applies it to a built list (LE47 §5 question 9).
- **Size:** M, about 20 lines

### Step 3: the encoder and the `Mach` slots by `bt`
- **Target:** `lib/lowering/x64/mach.chiral` `op-bytes`, `bini-body`, `x-bini`, `x-binr`,
  `x-binir`, `fjc-cc`, `x-fjc`, `x64`'s `bin`, `bini`, `binr`, `binir` and `fjc` slots,
  comments `:347`, `:1218-1219`; `lib/lowering/mach/mach.chiral` the five slot types
  (`:31-64`) and their accessors `mach-bin` `:81`, `mach-bini` `:115`, `mach-fjc` `:125`,
  `mach-binr` `:131`, `mach-binir` `:133`; `lib/lowering/mach/emit-core.chiral`
  `emit-instr` `:150`, `emit-branches` `:210`, `emit-jtb-bodies` `:359-361`,
  `emit-fused-branches` `:403`, `emit-code` `:448`, `emit-fn` `:530`, `emit-program` `:543`, `emit-with` `:562`, `emit-with-peep`
  `:570`, `emit-with-param` `:576`; `lib/lowering/listing/mach.chiral` its five slot
  lambdas (`:64`, `:100`, `:112`, `:121`, `:124`); `lib/lowering/x64/emit.chiral`;
  `emit-elf-m`'s call at `compile-emit.chiral:394`; `prog/zero-subject.chiral:99`,
  `prog/e273-i64str-subject.chiral:52`, `prog/e259-region-buffer.prog:62`. `emit`'s new body breaks the needle at
  `tools/bench/crypto-kernel.sh:274`, respelled in step 4.
- **Change:** `bt` first in the five functions of §2 and in `fjc-cc` and `x-fjc`. `bt` 0
  gives setcc 149, 157, 159 and jcc 133/132, 141/140, 143/142 as today; `bt` 1 gives setcc
  148, 156, 158 and the jcc pairs swapped. The two comments state the polarity as read
  from `bt`. `Mach`'s `bin`, `bini`, `binr`, `binir` and `fjc` slots take `bt` first;
  `x64` stays the constant record at `:1700`, its five slots taking `bt` and passing it
  to the functions above (the inline `bin` slot `:1722` among them); the listing
  instance takes `bt` and leaves its text unchanged. `emit-core` carries `bt` right after
  the `Mach` through the ten functions named and their nineteen calls (§2), and the five
  slot calls (`:160-165`, `:418`) pass it. `emit-truthful`, `emit` and `emit-param` take `bt` first and pass it
  to `emit-with-peep` or `emit-with-param`, so `emit`'s body reads
  `(emit-with-peep x64 bt alloc-growing x64-peep fns lits)`. `emit-elf-m` passes the
  `bt` its `bt-ok` arm from step 2 binds, and the generators and `e259`'s listing probe import
  `lowering/tal/bool-tag`, call `bool-true-tag known-pins` first, exit 1 on `bt-err`, and
  pass the `bt-ok` value. No call in `lib/` or `prog/` passes a literal `bt`.
- **Size:** M, about 35 lines in `x64/mach.chiral`, 6 in `emit.chiral`, 10 in
  `mach/mach.chiral`, 45 in `emit-core.chiral`, 5 in `listing/mach.chiral`, and 3 in
  each generator and in `e259-region-buffer.prog`. One commit with step 4: the checker
  holds each arity at every call, and Phase 79 and the bench needle read the old arity
  until step 4 lands.

### Step 4: test-side readers
- **Target:** `tools/test/samples/e284/op-probe.prog:83`, `tools/test/op-agree.sh:104-105`,
  `:111-112`, `:136-137`, `tools/bench/crypto-kernel.sh:274` (`PEEPN`).
- **Change:** `(op-bytes 0 o)`, the byte count being equal at either tag; the six
  `op-agree.sh` lines respelled to `(op-bytes bt op)`; `PEEPN` respelled to `emit`'s new
  body, `(emit-with-peep x64 bt alloc-growing x64-peep fns lits)`, which matches once in
  `x64/emit.chiral` and inside `(def emit ` only, `emit-truthful` passing `rd-truthful`.
  `E284` is another instance's built element. These edits keep Phase 79's rows, outputs
  and red sets as they read at step 0. They land in step 3's commit; `crypto-kernel.sh`
  reads `emit.chiral` at `HEAD` (`:276`).
- **Size:** S, about 8 lines

### Step 5: the phase
- **Target:** new `prog/gate-bool-tag.chiral`, `tools/test/bool-tag.sh`,
  `tools/test/samples/e309/`, `run_phase 110` in `tools/test/run-tests.sh`.
- **Change:** the judge applies `bool-true-tag` to built pin lists; the front end reads
  the subjects under the promoted compiler, builds G1 from the promoted compiler over an
  overlay with only `Bool`'s pin swapped, builds G2 from G1 over an overlay with the pin
  and `lib/prelude/prelude.chiral:18` swapped, rebuilds G2 by itself, and reads the
  subjects under G1 and G2. Each compiler build runs under `tools/test/contain.sh` at its
  fixed cap, one at a time.
- **Size:** L, about 90 lines

### Step 6: build and promote
- **Change:** the BUILD RULE of `docs/definitions/working-discipline.md`. Steps 1 to 3
  edit compiler source and no program image, so the first agreement expected is
  `C1 == C2`; a non-empty check before every `cmp`; stop at `C4`.

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]]: build-new, test, promote, generations from the same
> blob until two consecutive agree, a non-empty check before every `cmp`, a stop
> at `C4`. A comment-only edit counts.

## 4. Conformance gate

- **Baseline:** under `HEAD` `f0`, `s0`, `b0`, `b3` exit 42; `f1`, `s1`, `x3`, `x6` exit 7;
  `x4` exits 139 (LE47 §2 Probes). After `E262` the swapped subjects are refused at load
  (step 0 records it).
- **Expected, Phase 110:**
  - **U1 to U3:** under the promoted compiler `f0`, `s0`, `b0` exit 42.
  - **L1 to L6:** under the promoted compiler `f1`, `s1`, `b3`, `x3`, `x4`, `x6` each
    refused at load naming `Bool`. These are PRB-212's repros; `E262`'s gate carries no
    `Bool` row (`E262` SPEC `:263-277`).
  - **G1:** `f1`, `s1`, `b3` exit 42; `f0`, `s0` refused at load naming `Bool`.
  - **G2:** G2 rebuilt by itself is byte-identical to G2, non-empty checked; `f1`, `s1`,
    `b3` and `b0` exit 42, `b0` importing the prelude from G2's overlay; `f0`, `s0`
    refused at load naming `Bool`.
  - **F0:** `bool-true-tag` over today's `known-pins` answers `bt-ok 0`, and over a list
    with `Bool` swapped answers `bt-ok 1`.
  - **F1 to F3:** over a list whose `Bool` gives `true` a field, adds a third
    constructor, or renames the two, `bt-err` naming `Bool`.
  - **S1:** every corpus ELF sha256 equal to step 0's outside roots whose closure holds an
    edited module.
  - **Phase 79** and **Phase 61** read as at step 0; the listing instance writes no
    byte from `bt`, so `e259`'s listing text is unchanged.
- **Mutants:** MB, `bt` held at 0 where `emit-elf-m`'s `bt-ok` arm passes it: G1 rebuilt
  from the mutant source, then G1's `f1` and `s1` exit 7 and no other G1, U, L or F row
  moves. The MB run skips G2: a G1 encoding `bt` 0 over a `false`-first prelude
  inverts every unfolded comparison in G2, so G2's build has no bounded outcome. MR, the
  `dc-enum` arm of `bool-true-tag` deleted: F1 answers `bt-ok 0`, F0, F2 and F3 unmoved,
  F2 refused on the constructor count and F3 on the names. MR rebuilds the judge only.
- **Named phase:** `run_phase 110`, `bool-tag`.
- **Done when:** Phase 110 reads U1 to U3, L1 to L6, G1, G2, F0 to F3 and S1 green with
  MB and MR each red on exactly its rows, Phase 79 unchanged, and the build reaches
  `C1 == C2`.

## 5. Residue and links

- **Deliberately unbuilt:** the hand compare cases and literals (`E300`); `tal/eval`
  (LE47 §5 question 6).
- **Owed:** PRB-212 closes on Phase 110, recorded by the run that builds it. The minted
  catalog and ledger rows (`docs/elements/catalog.md:740`, `docs/elements/ledger.md:562`)
  still say `x64-at bt`, the spelling `LE-10` replaced. LE47 §4 A and §6 and `LE-10`
  (`records/lowering-and-emit.md:97`) count nine `emit-core` carriers; the file holds ten,
  `emit-jtb-bodies` the one missed (§2). `e259-region-buffer.prog` is a caller of `emit-fn`
  the design's file count lacks.
- **Prior art:** FD-151 (`records/findings.md:5026`) pins `E262`'s side. GHC's comparison
  primops, OCaml's fixed immediates and GHC's stage split for a wired-in change stay
  unpinned and owed to `research` (LE47 §2). The revisit's fork, a backend dictionary
  parameterized by a word fixed per compiler, has no `FD` row; `records/findings.md`
  queried for `singleton`, `dictionary`, `vtable` and `specializ`: FD-18
  (`records/findings.md:182`) pins defunctionalization's whole-program enumeration, the
  ground beside `sp1`'s failure, and no row pins the fork itself.
- **Follow-on:** none minted.
- **Related:** [[arcs/lowering-and-emit-arc]], `lowering-and-emit/LE47`, `E262`,
  `E294`, `E300`, `E265`, `E284`.

## 6. SPEC audit, 2026-11-09

Measured at `HEAD` `2faad369`; `git diff 105f3ff4 HEAD -- lib prog tools` is empty, so
§2's reading holds. PRB-212's repros under `bin/chirality run`, each a single call under
`tools/contain/contain.sh -m 1024 -t 60` at 18 MB peak: `f0` 42, `f1` 7, `s1` 7, `b3`
42, `x3` 7, `x4` 139, `x6` 7, §4's baseline. No compiler build, suite or census ran.

**Verdict: PASS.** No author-tier FLAG.

| # | check | finding |
|---|---|---|
| 1 | Citation truth | `x64/mach.chiral:347`, `:355`, `:371-375`, `:987`, `:1025-1033`, `:1057-1061`, `:153-155` (`x-setcc`), `:1218-1221`, `:1241-1245`, `:1552-1558`, `:1700`, `:1722`; `mach/mach.chiral` slots and accessors `:81`, `:115`, `:125`, `:131`, `:133`; `emit-core.chiral` `:150`, `:160-165`, `:210`, `:403`, `:418`, `:448`, `:530`, `:543`, `:562-578`; the listing lambdas `:64`, `:100`, `:112`, `:121`, `:124`; `emit.chiral:8-15`; `compile-emit.chiral:19`, `:376-394`; `erase.chiral:93-98`, `:324-338`; `specialize-singleton.chiral:65-75`, `:195`; `compile-front.chiral:390-396`; `op-probe.prog:83`; `op-agree.sh:51-57`, `:103-105`, `:111-112`, `:135-137`; `crypto-kernel.sh:272-283`; `E262` SPEC `:148-150`, `:263-277`; `E294` SPEC `:194-197`; `catalog.md:740`, `ledger.md:562`; FD-151, FD-18 read as stated. FIX: `bini-body` calls `op-bytes` at fourteen sites; `x-binir` spans `:1562-1566`; the `i-prim` arm is `:335-343` and `erase-instr-onto`'s `i-con` arm `:346`; `E300`'s SPEC exists as an unfilled scaffold |
| 2 | Code-forces honesty | the `x64-at` refusal went to `revisit` (`LE-10`) and step 3 is spelled to R-a. FIX: `emit-jtb-bodies` (`emit-core.chiral:359-371`) is a tenth `bt` carrier the design and `LE-10` miss; `prog/e259-region-buffer.prog:62` calls `emit-fn` with the listing instance and cannot import `lowering/x64/` (`:21-24`), so `bool-true-tag` moves to a module free of it, `lib/lowering/tal/bool-tag.chiral`, and the refusal stays in `emit-elf-m` as LE47 §5 question 2 has it. Step 0 now names the pin reader it waits on: the one `E300`'s SPEC §3 fixes, the resolver of `LE41.md:267-273`, owing a `(List DCtor)` or names and field counts, its module free of `lowering/x64/` |
| 3 | Plan sizing | step 3 is one commit because each arity is checked at every call. FIX: step 4 lands in step 3's commit, since Phase 79's needles and `crypto-kernel.sh`'s `HEAD` read break at step 3's arity. Steps 1 to 3 carry the build rule through step 6 |
| 4 | Gate soundness | U1 to U3, L1 to L6, G1, G2, F0 to F3, S1 each name a subject and an exit; Phase 110 is free (no `110` in `tools/test/run-tests.sh` or the docs). FIX: G2's `b0` reads the prelude from G2's overlay, the only prelude G2's pin admits; MB skips G2, whose build from a G1 encoding `bt` 0 over a `false`-first prelude has no bounded outcome, and its red set is G1's `f1` and `s1`; MR deleted every refusal arm, which turns F2 green too, so MR is now the `dc-enum` arm alone, red on F1, the judge rebuilt only; Phase 61 added to the unchanged set for the `e259` edit |
| 5 | Residue | every `E#` named is minted: `E262`, `E294`, `E300`, `E265`, `E284`. FIX: §5 owes the nine-versus-ten carrier count to LE47 and `LE-10` and the `e259` caller to the design's file count |

**Order.** After `E262` (the pin and `known-pins`), `E294` (the `i-con` arm step 1 goes
through) and `E300` (the reader step 0 names, its SPEC drafting). All three read `design`
(`docs/elements/ledger.md:515`, `:547`, `:553`); step 0 stops on any not `built`.

**Prior art.** FD-151 pins `E262`'s side and FD-18 the ground beside `sp1`. GHC's
comparison primops, OCaml's fixed immediates, GHC's stage split for a wired-in change and
the backend dictionary parameterized by a per-compiler word stay unpinned and owed to
`research`; no step leans on them.
