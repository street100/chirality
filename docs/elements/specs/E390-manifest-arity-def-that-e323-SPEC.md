---
element: E390
slug: manifest-arity-def-that-e323
title: "**Manifest arity: a def that E323 leaves shallower than its type lowers at its own lambda depth, and a global applied past the depth it …"
design: arcs/parts/lowering-and-emit-LE81.md
status: audited
updated: 2026-11-22
---

# E390 SPEC: **Manifest arity: a def that E323 leaves shallower than its type lowers at its own lambda depth, and a global applied past the depth it …

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/lowering-and-emit-LE81.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

## 1. Deliverable

- **After this runs:** every def `E323`'s cheap test declines lowers at its own lambda depth `d`
  and returns a closure word; a global applied past the depth it lowers at is called at that depth
  and the rest applied through `(lbl-applyn j)`, its non-atom arguments let-bound first in source
  order; an annotation between a def's leading lambdas is dropped; an arrow-typed global in any
  position but an application's head has its nullary closure. Phase 123's R4, R19 to R23 compute
  what the source computes (R7 at the build whose base admits `L3`'s literal), Phase 182 is green,
  `u-site-ok`'s refusal is gone and `arm-body`'s shallow path is reached by no def, and the compiler blob is generated
  to agreement.
- **Chosen shape:** Shape B, for exactly the defs `E323` leaves with `d < n`, plus the strip and
  the split (design §5, `lowering-and-emit-LE81.md:261-262`). One pass, `arity-adapt`, at
  `closconv-sig-x`'s entry every round (D1, `:383-387`). Shapes A and W are ruled out there
  (`:240-256`).
- **Non-goals:**
  - The cheap test, eta-expansion, push, the redex `let`, the re-check: `E323`'s (design `:225`).
  - C9 (`lower.chiral:319`'s `partial application`): clears with `E323` (design `:226-229`).
  - Reconciling `peel-lams` with `peel-lam-exact` beyond the adapted defs (design `:363-365`).
  - The internal-error form of `compile-fn`'s `none` arm: `LE87`'s (`E388`), §5.
  - A route for `j > M` other than `E256`'s (D3, `:390-392`); `LE83` may change it.
  - Lifting `L3`'s unannotated residual literal: `E387`.

## 2. What the code forces

Read against `HEAD` `abd38a92`; `lib/`, `prog/` and `tools/test/` are unchanged since `a72bdcc3`, where the draft read them, and `lib/lowering/upper/` is clean. `E323` and `E384` are
audited and unbuilt, so their planned lines are read from their SPECs and tabled below.

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| the type map, `closconv.chiral:418`, `:433-438` | the readers of a global's lowering arity read a telescope cut at `d`, `ty-of` the full type | one map, `SigV`'s `tys`, read through `sv-type` by `arity` (`:447`), `g-param-specs` (`:463`), `ty-of` (`:494`), `def-ctx` (`:539`) and `rewrite-one` (`closconv-driver.chiral:291`). No second type is reachable | **constrains**: `SigV` gains a fourth field, `ltys`, the cut type of each manifest def, and `sv-ltype` answers it or falls back to `sv-type`. Six sites spell `SigV`'s constructor: `closconv.chiral:418`, `:434`, `:436`, `:438`, `:905` and `closconv-driver.chiral:94` |
| the site key, `cwalk-app-head` `:803`, `fv-own` `:822`, `rw-app-disp` `:1272`, `rw-global` `:1309` | the key is the cut telescope after `k` | each reads `(ty-of sig ctx …)`, the full type, at the site (`:803`, `:822`, `:1272`) or as `rw-global`'s fallback after the callee slot (`:1307-1309`) | **constrains**: a new `g-key` (`peel-n-pi k` of `sv-ltype`, `:478`) at those four calls; `ty-of` itself is not edited. `gcon-try`'s first try reads the callee slot (`:1307`), which finds no constructor of a manifest def in the slot's family and falls through to the key: agrees |
| `def-ctx`, `closconv.chiral:537-551` | answers `some` for every adapted def | `peel-lam-exact` over the domain count of `sv-type`; stops at `c-ann` (`:521-527`) | agrees once it reads `sv-ltype` and the strip ran: the count is `d`, the chain is bare |
| `arm-body`, `:1063-1078` | the `none` path retires | the `none` path builds a call spine at `k + d`; the `case` over `def-ctx`'s `Maybe` must cover `none`, since the kernel refuses a non-exhaustive case (`lib/typing/kernel.chiral:1756`) | **constrains**: the arm cannot be deleted. It is reached by no def once `def-ctx` answers `some` for every def `arity-adapt` saw; it keeps its call spine (`:1077-1078`) and its comment (`:1069-1076`) is rewritten to say so |
| `rewrite-one`, `closconv-driver.chiral:288-299` | the cut type installed in the kept arm | installs `(rewrite-ty ka ty)` with `ty` from `sv-type` (`:291`), and returns the def unrewritten when `def-ctx` is `none` (`:289`) | **constrains**: reads `sv-ltype` |
| the closure-free arm, `closconv-driver.chiral:324` | gains the statements and the cut types | `(nil (ccout s nil dsk))`. `E384` step 2 rewrites the test to `(and kept-nil (<=i ma 0))` with the same `true` arm (E384 SPEC `:275-279`) | **constrains**: this build edits `E384`'s `true` arm, so it starts from `E384`'s promoted tree |
| the statement, `closconv-driver.chiral:114`, `compile-front.chiral:265-279` | a word per kept binder below `d`, a word out | `peel-def`'s stated branch takes the statement's parameter list whole and `ty-erased` of the installed type (`:270-272`); a dispatcher states `nt-word` (`closconv-driver.chiral:249`) | agrees. A projector's `Mach` or `Alloc` binder stated a word still cases: `expr-case` recovers the data type from the first arm's constructor (`case-sty`, `lower.chiral:183-191`). Step 0 lists the kept binder types of the manifest set and stops on any `term->ntalty` maps to neither a word nor a data type |
| `compile-fn`, `lower.chiral:468-473` | strips kept and erased binders together | `total` is the stated parameters plus `erased` (`:470`), then `strip-lams` (`:472`) | agrees: with the type cut at `d` the strip is exactly `d` |
| the split, `rw-app-disp`'s `c-global` arm, `:1264-1283` | `g` at `L + j` arguments becomes `(lbl-applyn j)` over `(g a1..aL)` | the arm falls through `(cspine (app-head t) rspine)` at `k >= ar` (`:1282`). `E384` keeps those fallthroughs on the annotated head as written (E384 SPEC `:76`), which its R32, R34 and M19 hold across this rewrite (`:83`) | **constrains**: the inner call is built on `(app-head t)` as written, so `expr-app`'s strip still decides an annotated head |
| the `let`s of the split | non-atoms bound ahead of the call | closconv has no Core shift; `remap` rewrites free indices by an explicit pair list (`:188-189`) | **constrains**: the split shifts each later argument by `remap` over the context's indices, `i` to `i + p` for `p` bindings so far; the quantity of each binder is the domain's, read off `sv-type` (the full type) |
| `j > M`, `u-onebyone` `:1459-1461` | `E256`'s one-at-a-time route | `u-onebyone` addresses the dispatcher's own parameters by `c-var` index; it cannot take a list of argument terms | **constrains**: a fold of `(lbl-applyn 1)` over the surplus terms beside it. With `collect` recording `j` as an applied arity and `E384`'s `mx` reading applied arities (E384 SPEC `:274`), `ka` holds `(u-akey j)` for every split, so the fold is reached by no program; it stays as the `ka` miss, and §5 names it |
| the surplus record, `cwalk-app-head` `:801-810` | `j` recorded as an applied arity | the `c-global` arm records nothing at `k >= ar`. `E384` makes `st-add-ho` take `(st key n)` (E384 SPEC `:256-258`) | **constrains**: the arm calls `E384`'s three-argument `st-add-ho` with the full type's remainder after `L` as key and `j` as `n`; the family it ensures has no site and `keep-fams` drops it (`closconv-driver.chiral:99-107`) |
| the value-position site, `cwalk-struct` `:760-769` | a nullary site for an arrow-typed global at every position but a head | the `_` arm registers nothing (`:769`); `cwalk-app` walks the head through `cwalk` (`:787`), and under `E384` an annotated head reaches `cwalk-struct`'s `c-ann` arm (`:768`) | **constrains**: a `c-global` arm calling `fv-own`; `cwalk-app` skips its head when `app-head-x` (E384 SPEC `:260`) is a `c-global`, so an annotated global head is excluded too. A second registration of an argument is idempotent (`site-setdefault`, `:625`) |
| `u-site-ok`, `u-site-why`, `closconv-driver.chiral:181-193` | retire | `u-site-why` calls `u-site-ok` and holds the cause text | agrees: `u-site-why` becomes `(ex-site ex i j 0 m)` and `u-site-ok` goes |
| Phase 27, `tools/test/defunc-blame.sh:330-361` | not named | each mutant's needle must match once or the phase reports `bad` (`sub`, `:275-289`); `HEAD`'s M2 and M5 needle the short-chain text (`:332`, `:359`), and `E323` step 3 re-aims both (E323 SPEC step 3) | **constrains**: step 0 reads each needle as `E323` landed it against step 1's driver, and any needle on a removed line is re-aimed in step 3 |
| the compiler, `lib/memory/alloc-growing.chiral:18-24`, `mach.chiral:71-148` | 36 projectors lower at depth 1; emission moves | `E323`'s first agreement is `C1 == C2` with both Mach projectors left (E323 SPEC step 1, build rule) | **constrains**: step 0 measures the agreement point on a marked scratch build before step 1 |

**Lines of `E323`'s and `E384`'s planned shapes this build moves.**

| line | as planned | after this build |
|---|---|---|
| `E323` step 2 R4 `pj` | refused, `get-f: lambda chain shorter than its type` | exit 42 |
| `E323` step 2 R7 `L3` | refused, `body is not a lambda chain` | the run's refusal on this base (the residual literal stays upper, `lam-lit` declining it, `closconv.chiral:724-726`); exit 42 at `E387`'s build |
| `E323` step 2 R19, R22, R23 | refused, short chain | print `eee`, exit 5 |
| `E323` step 2 R20, R21 | refused | R20 times out; R21 exits 9 |
| `E323` M1 (red R1 to R3, R15, R17) | today's refusals | no refusal; re-aimed at R36, an ELF `cmp` (step 3) |
| `E323` M4 (red R4, R7, R19 to R23) | | R19, R20, R22, R23; R4 and R21 equal either way, R7 from the run |
| `E323` M5 (red R21) | R21 exits 9 | R21 exits 9 either way; re-aimed at R37 (step 3) |
| `E323` M6, M8 (R22 `f: its arm calls g`) | | R22 prints `eeee`, exit 5, since `g` lowers |
| `E323` M7 (red R4, R18) | | R18 alone |
| `E323` §4 "Done when", §5 residue items 1 to 3 | the short-chain cause and item 6 stay | both retired here |
| `E384` step 2, `closconv-sig-x`'s `true` arm | `(ccout s nil dsk)` | the manifest set's statements and cut types |
| `E384` step 2, `st-add-ho (st key n)` | `ho` holds applied arities of variable heads | also each split's surplus |
| `E384` step 2, `rw-app-disp`'s `c-global` fallthroughs | kept on `(app-head t)` | kept; the split's inner call is built the same way |
| `E384` step 2, `cwalk-app-head`'s scrutinee `app-head-x` | | also the head exclusion of the value-position site |

- **Constraints carried into §3:** the build starts on `E384`'s and `E323`'s promoted tree; `SigV`
  takes `ltys`; `g-key` at four sites; `remap` as the split's shift; the `(lbl-applyn 1)` fold as
  the `ka` miss; `E384`'s three-argument `st-add-ho`; the head excluded through `app-head-x`;
  Phase 27's needles re-read; the agreement point measured first.
- **Refusals:** none. Every target admits Shape B, the strip and the split as designed.

### Prior art

FD-149 (`records/findings.md:4984`) pins OCaml's and GHC's form: a def shallower than its type is
a closure of its manifest arity, and an over-application calls it and applies the result
(MPJCURRYJFP:283, :758-759; OCAMLCMMH:1725-1727). No new fork at this stage. Queried
`records/findings.md` for `over-appl`, `caml_apply` and `evaluation order`: FD-149 is the only row
on the subject. The order in which OCaml and GHC evaluate an over-application's surplus against
the call stays unpinned, owed to a `research` run; D5 rests on the tree's own order for a variable
head and a direct call and does not wait on it.

## 3. Change plan (ordered, commit-sized)

### Step 0: preconditions and measurements, no commit
- `E323` and `E384` built and promoted: `docs/elements/ledger.md:576` and `:637` read `built`,
  `run-tests.sh` holds Phase 123, and Phase 57 holds R30 to R35 and R40, R41. Otherwise stop.
- Phase 182 is free: `git show HEAD:tools/test/run-tests.sh`, every SPEC (committed or not) and
  `git log` name no Phase 182. Phases to 180 are claimed (`E391` 178, `E397` and `E381` 179, `E381`
  180) 181 is `E401`'s and 183 `E387`'s. If 182 is taken, take the next free number.
- The census baseline: the inventory probe of LE-33
  (`records/probes/session-5ac3cc62-lowering-inventory.tar.xz`, `INVENTORY.md`), or `E367`'s
  ledger-1 reader when it exists, run on the promoted binary; the C5 records per def are kept as
  this element's baseline (design `:423-425`).
- Phase 27's needles as `E323` landed them (`defunc-blame.sh` M1 to M5) grepped against step 1's
  `closconv-driver.chiral`; Phase 27 and Phase 57 grepped for `lambda chain shorter than its type`
  and `body is not a lambda chain` as an expected value. Any hit is carried into step 3.
- **The build condition.** Scratch `lib/` with step 1 applied and one mark,
  `LE81-MANIFEST <name> <d>` per manifest def, printed by `arity-adapt` on round one. C1 built by
  the promoted binary under `tools/contain/contain.sh -m 1280 -t 900`, then C2 and C3 from the same
  blob, a non-empty check before each `cmp`. Recorded: the marks (expected to hold `mach-galo` at 1,
  `mach-gbnw` at 1, the other multi-push `mach-*` and the five `alo-*`), every kept binder type
  below `d`, the sizes, and which pair agrees first.
  - **Build:** rc 0, no mark at `d = 0` in the compiler, every kept binder type a word or a data
    type, agreement at `C2 == C3` or earlier.
  - **Stop:** a kept binder type of another lowering, no agreement by C3, or the cap. The SPEC goes
    to `status: blocked` and a `revisit` of the design takes this measurement as its trigger.

### Step 1: the compiler change
- **Target:** `lib/lowering/upper/closconv-driver.chiral`, `lib/lowering/upper/closconv.chiral`,
  `lib/lowering/upper/lower.chiral`.
- **Change:**
  - `closconv.chiral`:
    - `SigV` gains `(ltys (List (Pair Str Core)))` after `defs`; the four matches at `:434`, `:436`,
      `:438`, `:905` take the field. `sv-ltype`: `assoc-core ltys`, else `sv-type`.
    - `arity` (`:447`), `g-param-specs` (`:463`) and `def-ctx` (`:539`) read `sv-ltype`. `ty-of`
      (`:494`) is not edited.
    - `g-key (-> SigV Str I64 (Maybe Core))`: `peel-n-pi k` of `sv-ltype`. `cwalk-app-head`'s key
      (`:803`), `fv-own`'s (`:822`, at `k = 0`), `rw-app-disp`'s (`:1272`) and `rw-global`'s
      fallback (`:1309`) read it. `fv-own`'s comment (`:813-819`) states the cut key.
    - `cwalk-struct` gains `((c-global g) (fv-own sig st ctx g t))`; `cwalk-app` (`:787`) walks its
      head only when `app-head-x` of the term is no `c-global`. `fv-own` registers only where the
      key is an arrow, so a depth-0 manifest def, keyed `(c-type 0)`, registers nothing.
    - `cwalk-app-head`'s `c-global` arm, at `k > ar`: `(st-add-ho st (peel-n-pi ar hty) (- k ar))`,
      `hty` from `sv-type`.
    - `rw-app-disp`'s `c-global` arm, at `k > ar` (`:1282`): `split-over`. With `L = ar` and
      `j = k - L`: each rewritten argument that is no atom (a variable, a literal, a type term, a
      constructor with no fields, a global with `sv-ltype` arity at least 1, a primitive with a Pi
      spine) is bound by `c-let` in source order at its domain's quantity off `sv-type`, each later
      argument shifted by `remap` over the context's indices; the body is
      `(cspine (c-global an) (cons (cspine (app-head t) first-L) surplus))` when `ka-find` finds
      `(u-akey j)`, else `split-fold`, `(lbl-applyn 1)` applied once per surplus argument. About
      30 lines.
    - `arm-body`'s `none` arm stays, since the `case` must cover `none` (`kernel.chiral:1756`);
      its call spine (`:1077-1078`) is kept and its comment (`:1069-1076`) rewritten: no def
      `arity-adapt` saw reaches it.
  - `closconv-driver.chiral`:
    - `arity-adapt (-> Sig (Pair Sig (List (Pair Str I64))))` and its per-def step
      `aa-def (-> Term Term (Pair Term (Maybe I64)))`, which `E387`'s `lam-lift` calls (design
      `:265-267`): the strip drops each `t-ann` whose term is a leading lambda; `d` is the bare
      chain's length, `n` the Pi spine; `d < n` answers `(some d)`. About 30 lines with the header.
    - `aa-cut (-> I64 Term Term)`: the first `d` binders kept with their quantities, seats and
      marks, the codomain `(t-type 0)`. `aa-stated`: per manifest def,
      `(stated-sig name (word-ptys c) (some (nt-word)))`, `c` the count of binders below `d` with a
      non-zero quantity (`word-ptys` takes a count, `closconv-driver.chiral:134`).
    - `build-sigv` (`:94`) takes the manifest set and fills `ltys` with each def's cut type as
      Core.
    - `closconv-sig-x` (`:316-331`): `arity-adapt` first; `build-sigv` over its Sig; the kept arm
      appends `aa-stated` to `stated`, and `rewrite-one` reads `sv-ltype` (`:291`); `E384`'s `true`
      arm returns the stripped Sig with each manifest type cut and `aa-stated` in its nil slot.
    - `u-site-ok` removed; `u-site-why` is `(ex-site ex i j 0 m)`; the comment at `:179-180` goes.
      The header (`:1-21`) and the driver comment (`:309-313`) state the pass and its seat.
  - `lower.chiral:473`: the arm is unreachable but by a compiler fault. If `E388` has landed it
    takes `E388`'s fault form; otherwise it is left and `E388` classifies it (§5).
- **Build rule:** compiler source. `build-new` from the promoted binary, test, promote, nothing
  replacing itself in place; generations from the same blob until two consecutive are
  byte-identical, a non-empty check before every `cmp`, a stop at `C4`
  ([[working-discipline]]). Emission moves (the projectors lower), so the first agreement is
  expected where step 0 found it, `C2 == C3` at the latest. One lib-touching build in flight;
  `E384`, `E387` and this element share `closconv.chiral`, so a build on an older base re-runs on
  the promoted tree before landing.
- **Size:** L, about 150 lines added and 30 removed across three files (design `:543-554`, plus
  `SigV`'s six sites and `g-key`).

### Step 2: Phase 182 and its fixtures
- **Target:** `tools/test/samples/e390/` (new); `tools/test/manifest-arity.sh` (new);
  `prog/gate-manifest-arity.chiral` (new judge); `prog/e390-skip-census.prog` (new probe);
  `tools/test/run-tests.sh`.
- **Change:**
  - Fixtures, each importing `prelude/prelude` (and `ports/ports` with `eff` as E323 SPEC §2 gives
    it where a row counts effects), a header naming its row, text from the design's probes where
    one exists (`records/probes/session-5ac3cc62-le81.tar.xz`, `probes/`):
    `e390/pure-residual.prog` (r1), `e390/over-apply.prog` (p7), `e390/depth-zero.prog` (q9),
    `e390/module-root.chiral` (a two-argument projector and no record value, compiled as its own
    root), `e390/erased-below.prog` (a projector with a `0`-quantity type binder below its depth,
    applied at full arity), `e390/split-order.prog` (`g` at depth 1 under two domains applied to two
    arguments each writing a distinct byte), `e390/held-partial.prog` (a depth-2 def under three
    domains, `(let (h (g 1)) (h 2 3))`), `e390/v1-held.prog` (v1). `p1a-31` and `p1a-32` are read
    where they stand under `tools/test/samples/_wip/`.
  - The census probe, `prog/e390-skip-census.prog` (new): LE-33's `skip-census.prog` (139 lines,
    `lowering-inventory/probe/` in `records/probes/session-5ac3cc62-lowering-inventory.tar.xz`)
    carried in with a header naming R6, its `CState` field list as `CState` stands at build. It
    imports `lowering/compile-all`, reads a resolved blob on stdin and prints each skip record,
    as Phase 57's R20 probe does (`tools/test/closure-dispatch.sh:47`, `:78`); it is built from
    the `lib/` under test, so M4's build rebuilds it from M4's `lib/`.
  - Rows: R1 `pure-residual` exit 42; R2 `over-apply`, R3 `depth-zero`, R5 `erased-below`, R7
    `held-partial`, R8 `v1-held` exit values pinned from the run; R4a `p1a-31` and R4b `p1a-32` exit
    values from the run; R6 `module-root`'s blob, run through the census probe, reads no record
    naming the projector; R9 `split-order` stdout the first argument's byte then the surplus's.
  - Mutants, each a compiler from the candidate's `lib/` with one edit, built one at a time under
    `tools/contain/contain.sh -m 1280`, run over Phase 182's fixtures and the `e323/` fixtures by
    path:
    **M1** `sv-ltype` answers `sv-type` (no manifest keying): red Phase 123's R4, R19 to R23 and
    R1, R3. **M2** `split-over` answers the fallthrough (no split): red R2, R1 and Phase 123's R4.
    **M3** `aa-def` leaves each annotation between leading lambdas in place while `d` still
    counts through it, as `E323`'s `etd-peel` does (no strip): red R4a and R4b. A mutant that also
    counts `d` on the unstripped chain makes `voc-draw` manifest at depth 1 with an annotated
    residual literal, which `cwalk` admits (`closconv.chiral:721-722`), so it could compute the
    same value and is not this mutant. **M4** `E384`'s `true` arm as
    planned (no statement in the closure-free arm): red R6. **M5** `cwalk-struct`'s `c-global` arm
    removed (no value-position site): red R1, R8 and Phase 123's R19, R22, R23. **M6** only the
    surplus let-bound: red R9, its bytes reversed. **M7** `ty-of` reading `sv-ltype`: red R7.
    Each red set pinned from the built mutant, with M1's on `L3` (R7) taken from the run.
  - `run-tests.sh`: `run_phase 182 "a def E323 declines lowers at its own depth, the split (E390)"
    manifest-arity.sh`.
- **Build rule:** `prog/gate-manifest-arity.chiral` and `prog/e390-skip-census.prog` are outside
  `prog/compiler.prog`'s import closure; the blob's sha256 before and after the step is the check.
- **Size:** M, eight fixtures of 3 to 10 lines, the 139-line probe, about 110 lines of shell,
  about 150 of judge, seven mutant builds; the probe is a compiler-sized build in every Phase 182
  run, as Phase 57's R20 probe is.

### Step 3: the moved rows
- **Target:** `prog/gate-eta-def.chiral`, `tools/test/eta-def.sh`, `tools/test/samples/e323/`
  (Phase 123, `E323` step 2); `tools/test/defunc-blame.sh`, `prog/gate-closure-dispatch.chiral`
  only where step 0 found a hit.
- **Change:**
  - Phase 123: R4 exit 42; R7 the run's value on this base; R19, R22, R23 print `eee`, exit 5; R20
    times out under its 5 s limit; R21 exit 9.
  - R36 (new): `e256_short_chain`'s ELF `cmp`-equal to `e323/short-chain-eta-ctl.prog`'s, p2's
    hand-expanded `pick`, a non-empty check first. M1 re-aimed: its red set is R36, where `pick`
    lowers at depth 2 and calls through a dispatcher. If R36 is not equal on the candidate, the step
    stops.
  - R37 (new): `e323/nullary-diverge.prog`, `look : (-> I64 I64)` as `(add2 k0)`, `k0 : I64` a call
    of a self-recursive def, held `(let (h look) 7)`, times out. M5 re-aimed at R37, which exits 7
    under it.
  - M4 re-pinned to R19, R20, R22, R23 (R7 from the run); M6 and M8's R22 to `eeee`, exit 5; M7 to
    R18. Each pin from the built mutant.
  - Phase 27 and Phase 57: step 0's hits, each re-aimed or re-pinned from the run; none expected
    (E323 SPEC `:114-115`, `:523-532`).
- **Build rule:** the judges are outside the compiler's closure; the blob's sha256 checked.
- **Size:** S, two fixtures, about 30 lines across the judge and the script, five mutant re-runs.

### Step 4: records
- **Target:** `docs/elements/ledger.md` (`E390` `:643`, `E256` `:509`); `docs/elements/catalog.md`
  (`E390`, `E256`); the arc's `LE81` row; `docs/definitions/status-ledger.md`;
  `records/lowering-and-emit.md`; `E367`'s ledgers if present.
- **Change:** `E390` to `built` with the commit and Phase 182; `E256`'s last sentence and catalog
  cell rewritten, since a shallow def now lowers (design `:540-541`); `LE81` to `built`. The census
  re-run on the promoted binary appended as a `records/lowering-and-emit.md` row beside step 0's
  baseline: which C5 records cleared, per def. Under `E367`'s rule (`E367` SPEC `:464-478`), if step 0
  finds the ledgers, the commit removes the ledger-1 entry of each def that now lowers, the C5
  direct records and the cascades under them over the roots the ledger covers; a def that still
  skips under another cause (an `alloc-growing` cascade leafing at the `x64` record's C7, design
  `:409-416`) keeps its entry with the new cause, never removed and never added. Ledger 2 loses
  the `lambda chain shorter than its type` site (`closconv-driver.chiral:181-193`, `:208`);
  `lower.chiral:473`'s entry stays until `E388` classifies the arm. Neither list grows (design
  `:478-480`). If they do not exist, nothing is paid and the census row records the counts the
  ledger will baseline on.
- **Size:** S.

## 4. Conformance gate

- **Baseline:** on the promoted binary with `E323` and `E384` built, Phase 123's R4, R7, R19 to R23
  read refusals; r1, q9 and `held-partial` refused short; p7 refused `over-application`; `p1a-31`
  and `p1a-32` refused `higher-order application` (s31, s32); v1 `reference stays upper: add1`;
  `module-root` reads the projector's short-chain record. No Phase 182.
- **Expected:** Phase 182 green with M1 to M7 red at their pins; Phase 123 green with R36 and R37
  and its re-pinned mutants; every other phase equal to step 0's baseline row for row.
- **Named phase:** Phase 182, `tools/test/manifest-arity.sh`, judged by
  `prog/gate-manifest-arity.chiral`.
- **Mutant:** M1 (no manifest keying) reddens R1, R3 and Phase 123's R4, R19 to R23; M2 (no split)
  R1, R2 and Phase 123's R4; M3 (no strip) R4a, R4b; M4 (no statement in the closure-free arm) R6;
  M5 (no value-position site) R1, R8 and Phase 123's R19, R22, R23; M6 (surplus alone let-bound) R9;
  M7 (cut `ty-of`) R7. Each is built and run, never inferred.
- **Done when:** the promoted binary passes Phases 182 and 123 with each mutant red at its pins, the
  census re-run shows the C5 records of the manifest set cleared, `E367`'s entries paid as step 4
  states where the ledgers exist, and the
  compiler blob generated to agreement.

## 5. Residue and links

- **Deliberately unbuilt:**
  - `split-fold`, the `(lbl-applyn 1)` route for `j > M`: reached by no program while `collect`
    records every split's `j` and `E384`'s `mx` reads it, so no row can redden it. `LE83` owns the
    route (D3).
  - `lower.chiral:473`'s internal-error form: `LE87` (`E388`), whose fault split classifies it.
  - R7 `L3` at exit 42: `E387` (`LE82`), whose SPEC owes the flip; written nowhere there yet.
  - A kept binder below `d` whose lowering is neither a word nor a data type: none in the tree
    (step 0 checks); a revisit of the design if one appears.
  - The `[[banks/erasure]]` shard on arity and closure dispatch (design `:37-40`): a `doc-audit`.
  - The order OCaml and GHC give an over-application's surplus: a `research` run.
- **Follow-on:** `E387` builds after this element and calls `aa-def` on each lifted global;
  `E388`; `LE83`.
- **Owed outside this SPEC**, written nowhere here: `E323`'s SPEC at its next touch points §5's
  handoff items and Phase 123's re-pins here; `E384`'s SPEC notes that its `true` arm and
  `st-add-ho` gain this element's uses.
- **Related:** [[arcs/parts/lowering-and-emit-LE81]], [[arcs/lowering-and-emit-arc]],
  [[arcs/parts/lowering-and-emit-LE82]], `E323`, `E384`, `E256`, `E367`, `E387`, `E388`, FD-149,
  `enforcement/N65`.

## 6. SPEC audit, 2026-11-22

Verdict PASS. Read against `HEAD` `abd38a92`, `lib/` unchanged since `a72bdcc3`, `E323`'s and
`E384`'s planned lines read from their SPECs at `HEAD`. Probe `ord` ran as `bin/chirality run`
under `tools/contain/contain.sh -m 1280`, peak 18 MB; source and output in
`records/probes/session-5ac3cc62-e390-audit.tar.xz`, `e390-audit/`.

- **The boundary with `E323`.** `E323`'s `d_g` counts leading lambdas through one annotation
  whose term is a lambda at each step and `n_g` is the Pi spine (E323 SPEC `:345-347`); a def
  with `d < n` outside `E` is passed through with `etd-rw` alone (`:375-377`) and handed here
  (`:640-649`). `arity-adapt` strips exactly those annotations and reads the same spine, and a
  def in `E` leaves `etd-def` at `d = n`, so the manifest set is the complement of `E` among
  shallow defs: none falls between, none is handled twice. `seal-erase` sits between the two
  reads and only raises a depth (E323 SPEC `:643`, `:766-769`), so a def it deepens to `d = n`
  is an ordinary full-depth def, still not handled twice.
- **A depth-0 def repeats no effect.** Both kernel entries check a global's body at `seat-none`
  (`lib/module/loader.chiral:402`, `:441`); no other `check` call in `lib/` or `prog/` passes
  another seat. An effectful application there is refused (design r2), so a reference that
  re-runs the body repeats work and divergence, never an effect.
- **Source order.** `ord` holds a direct call `(f (pa 0) (pb 0))` and a variable head
  `(h (pa 0) (pb 0))` with `h` passed in, each argument writing a byte: stdout `ab|ab`, exit 6.
  Both evaluate left to right on `HEAD`, the order D5 binds the split's non-atoms to keep.
- **Fixed.** Every design cite ran 12 lines past the file (§1, step 0, step 1, step 4, §5).
  The `HEAD` line named `a72bdcc3` for the current tree. `rw-app-disp`'s key read is `:1272` and
  its `k >= ar` fallthrough `:1282`. `word-ptys` takes a count. `arm-body`'s `none` arm cannot be
  removed, since the kernel refuses a non-exhaustive case (`lib/typing/kernel.chiral:1756`); it
  stays, reached by no def, and §1, §2 and step 1 say so. M3 as written could survive: with no
  strip and `d` read on the bare chain, `voc-draw` is manifest at depth 1 and its annotated
  residual literal is admitted, so M3 now keeps `d` counted through the annotation. R6 named an
  untracked archive probe as its runner; step 2 now carries it in as `prog/e390-skip-census.prog`,
  built from the `lib/` under test, on Phase 57's R20 precedent. The fixture count read nine for
  eight. Step 3 cited E323 SPEC lines that moved. Step 4's `E367` payment claimed no record moves
  cause, which E367's rule and `E384`'s payment do not assume; it now follows the rule.
- **Prior art.** No new fork. FD-149 stays the only row on over-application; the order OCaml and
  GHC give the surplus stays owed to a `research` run (§5), and `ord` settles the tree's own order.
