---
element: E389
slug: type-level-content-lowers-by
title: **Type-level content lowers by kind**
design: arcs/parts/lowering-and-emit-LE85.md
status: audited
updated: 2026-11-22
---

# E389 SPEC: **Type-level content lowers by kind**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/lowering-and-emit-LE85.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

## 1. Deliverable

- **After this runs:** a type that stands where a value is kept lowers and the
  program runs. A type former in a body lowers to the placeholder word `0`. A
  type held at a kept domain, a type-level def's codomain, a stuck alias, a type
  application and a universe lower to `nt-word`. A type-level `case` lowers to
  the carrier of the arm its closed scrutinee selects, else the carrier its arms
  share, else `nt-word`. `Region` and `Row` as types lower to `nt-word` through
  the kernel's `erased-kind-name`, and `(the K T)` lowers as `T`. A global's or
  an extern's signature whose arrow spine meets `the`, a `let` or a `case` is
  normalized once in `front-load`, so the peel and the closure pass read the
  arity the kernel checked. None of these is reported as a skip.
- **Chosen shape:** Shape K, by kind, at the peel, with §4's one normalization
  in `front-load` (design §5 "Chosen: Shape K", rows 1 to 7b, the audit's `C1n`).
- **Non-goals:**
  - A precise floor type for a type-level case over differing carriers or for
    an opaque alias. Both travel as `tt-word` (design §4 Shape K "Forbids").
  - Unfolding a type alias at the peel. The kernel holds a global stuck
    (`lib/typing/kernel.chiral:785`), and the peel reads no more than the check read
    (design §5 row 4).
  - C1, a porttype with no carrier (`Secret`). That is `E383`'s.
  - The declare placeholder defs `lt-of`, `pr-recs-go` and `command-loop-inner`.
    `E315` b and `E328` clear them (design §5 "What clears").
  - Shape Q's quantity-and-position fate (design §4).
  - Whether a type should be admitted at a quantity-ω binder. That is a checker
    question (design §5 row 7).

## 2. What the code forces

Lines are HEAD's (`bdce25d6`). Two elements land in `compile-front.chiral` first,
so every target is named by symbol and re-aimed when this build starts.

**What `E383` moves** (its SPEC step 1,
`docs/elements/specs/E383-every-porttype-carried-own-name-SPEC.md:132-160`). It deletes
`:34-60` (27 lines), inserts its export after `kmap-get` (a comment and three
defs, `k` lines in all), and folds `:96-97` into one line. A HEAD line `L` therefore sits at:

| HEAD span | symbol | after `E383` | this build's edit there |
|---|---|---|---|
| `:88-89` | declares of `term->ntalty-list`, `-targs` | `:61+k` to `:62+k` | five declares follow (step 1) |
| `:92-97` | `term->ntalty`'s `t-primty` arm | `:65+k` to `:69+k`; its last line is `E383`'s `(false (case (kmap-has? km n) (true (some (nt-data n nil))) (false (none))))` | that line's `(false (none))` gains the erased-kind test |
| `:98-101` | `t-tcon`, `t-refine`, `t-var`, `t-pi` arms | `:70+k` to `:73+k` | none |
| `:102` | `term->ntalty`'s default `(_ (none))` | `:74+k` | the `t-case` and `t-ann` arms, and the default becomes `nt-word` |
| `:173` | `term->ncore`'s default `(_ (none))` | `:145+k` | replaced by six arms |
| `:200-211` | `ty-kept-doms`, `ty-cod`, `ty-erased` | `:172+k` to `:183+k` | none: they read the normalized signature |
| `:309-345` | `ncore-blame` comment, four declares, four defs | `:281+k` to `:317+k` | deleted |
| `:346-349` | `peel-why`'s `bw` binding | `:318+k` to `:321+k` | the binding becomes the literal `"body"` |
| `:519-531` | `front-load`; `port-ok` at `:531` | `:491+k` to `:503+k` | `sig-spine` wraps the `port-ok` signature |

`E328` and `E325` also edit this file (`E328`: the globals entry's body and
`peel-globals`, `E328` SPEC `:64`, `:84`; `E325`: the `t-con` arm `:170`, its
`ncore-blame` mirror `:326`, the field walk, `E325` SPEC `:65`, `:160`). None of
their hunks is one of the lines above, except `E325`'s `ncore-blame` line, which
this build deletes with the rest (design §5 order).

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `term->ntalty`, `lib/lowering/compile-front.chiral:90-102` | arms for `Region`/`Row`, `t-case`, `t-ann`; the default to `nt-word` | `t-primty`, `t-tcon`, `t-refine`, `t-var`, `t-pi` arms, then `(_ (none))` at `:102`. `t-var` and `t-pi` already answer `nt-word` (`:100-101`) | agrees |
| the `t-primty` arm, `:92-97` | `Region` and `Row` read through `erased-kind-name` | `erased-kind-name` takes a `Value` (`kernel.chiral:384-385`); `v-primty` is in scope, since `compile-front.chiral:73` and `:541` already use it. After `E383` the arm ends in `kmap-has?`'s `(false (none))` | constrains: the test is written as the prototype wrote it, `(=i (str-len (erased-kind-name (v-primty n))) 0)` (`records/probes/session-5ac3cc62-le85-audit.tar.xz`, `le85-audit/run/proto.diff`), into `E383`'s line. A name that is neither primitive, porttype, latom, data nor erased kind still answers `(none)` |
| the `t-case` arm | the selected arm when `eval-term nil` of the scrutinee is a constructor, else the shared carrier, else `nt-word` | the scrutinee of a case in a codomain can be a Pi binder, so `eval-term nil` meets a free `t-var`. `nth` on an empty environment answers `unresolved` (`kernel.chiral:611-615`), not a constructor, so it falls to the shared-carrier step and does not trap. An arm body sits under `nvars` binders, and a free `t-var` there answers `nt-word` (`:100`) | agrees |
| carrier equality for the shared step | not named | no equality on `NTalTy` exists in `compile-front.chiral` (a grep for `ntalty-eq` finds none); `NTalTy`'s constructors are `nt-i64`, `nt-str`, `nt-bytes`, `nt-word`, `nt-data` (`lib/lowering/lowspec.chiral`) | constrains: two helpers, `ntalty-eq` and `ntalty-eq-list`, as the prototype's |
| `term->ncore`, `:147-173` | six arms for the type formers; the default goes | eleven arms, then `(_ (none))`. `Term` has seventeen constructors (`lib/surface/syntax.chiral:22-40`); the six missing are `t-type`, `t-pi`, `t-primty`, `t-tcon`, `t-refine`, `t-row` | agrees: with six arms the case covers `Term` and the default is dead |
| `ncore-blame` and helpers, `:309-345` | nothing left to name | every base arm of `term->ncore` answers `some`, and its compound arms answer `none` only when a subterm does, so after the six arms it never answers `none`. `ncore-blame`'s only caller outside itself is `peel-why` `:347` | constrains: `peel-why`'s `bw` becomes `"body"`. It is still reached where `why-doms` finds no domain to blame (`:355-357`), so the literal stays |
| a gate reading the `body: <term>` clause | not named | a tree grep for `does not lower: body` finds the clause `body is not a lambda chain` only (`prog/gate-closure-dispatch.chiral:208`, `tools/test/samples/e188_apply_spine.prog:22`), which `peel-why` does not print. No gate pins `body: ` followed by a term | agrees |
| the spine readers `ty-kept-doms`, `ty-cod`, `ty-erased`, `:200-211`, and `peel-pi-doms`, `peel-pi-cod`, `lib/lowering/upper/closconv.chiral:311-322` | read the normalized signature unedited | each stops at the first node that is not a `t-pi` (or `c-pi`) | agrees, given the normalization before both |
| `front-load`, `:519-531` | the normalization before `specialize-singletons` | `port-ok` builds `(fl-ok (seal-erase (specialize-singletons sig)))` at `:531`. `Sig` is `mk-sig` of nine fields, globals `(List (Pair Str (Pair Term Term)))`, prims `(List (Pair Str Term))` (`kernel.chiral:241-252`); `specialize-singletons` destructures the same nine (`lib/lowering/upper/specialize-singleton.chiral:229`) | constrains: after `E328` the globals entry's second component is its `GBody` (`E328` SPEC `:60`). `gl-norm` rewrites the type and carries that component unchanged, as `sle-globals` and `sp-one` do (`E328` SPEC `:84`), and its declare names whatever type `E328` gave the entry |
| `quote-val`, `eval-term` in `compile-front.chiral` | in scope | `eval-term` is already read at `:78` and `:551`; `quote-val` (`kernel.chiral:968`) is exported by the same module and was compiled into the prototype `C1n` | agrees |
| a declared, never-defined global | `E328` removes the `(t-type 0)` placeholder body | at HEAD the placeholder is a `Term` body, and with this element's arms it lowers to the constant `0` (design §5 audit probe `b1`, exit 9) | constrains: step 0 stops unless `E328` is built |
| Phase 46, `tools/test/peel-index.sh`, `prog/gate-peel-index.chiral` | `Q9`, `A6`, `K4`, `N9` flip and re-pin | both files untracked, another lane's; `run-tests.sh:410` dispatches the phase. `Q9` is `gpi-refuse` (`gate-peel-index.chiral:149-151`); `A6`, `K4`, `N9` are `gpi-refuse` rows (`:155-166`); mutant red sets `MD` "A6 K4 N9", `MP` "Q9 W2 A6 K4 N2 N9 N13 N14 X5" (`:265-268`); header `:28` | constrains: the design orders this build after the phase lands (design §5 order). Step 0 stops unless both files are committed |
| Phase 57 `R19`, `prog/gate-closure-dispatch.chiral` | flips with `E325` or this element, whichever lands first | `R29` (`e256_erased_unused`, exit 21, `:211`) holds under the prototype (design §5 corpus row) | constrains: step 1 re-records `R19` only if `E325` has not landed |

- **Constraints carried into §3:** the build waits on `E328`, `E383` and
  Phase 46 being committed. Every target is re-aimed by symbol. The erased-kind test
  goes into `E383`'s line, `ntalty-eq` comes with it, and `peel-why` keeps a
  literal. `gl-norm`'s entry type follows `E328`.
- **Refusals:** none.

**Prior art.** The term-position rule is Agda's GHC backend: a type in term
position extracts to a unit placeholder (FD-231, `records/findings.md:6646`,
`AGDAMALONZO:928-929`), and FD-64 (`records/findings.md:2037`) finds no
surveyed erasure discipline letting erased data reach run-time code (design
§2 "Prior art"). The fork this SPEC adds is where the arity is read: from the
written signature or from its normal form. `records/findings.md` holds no row
for it (queries `normaliz`, `normalis`, `whnf`, `nbe`, `evaluat.*quote`). Two
questions go to `research`, and neither blocks the build: how Agda's and Idris 2's
backends compute a definition's arity when its type is behind a definition or a
large elimination, and how Idris 2 compiles a value whose type is computed by
large elimination (the design's owed question).

## 3. Change plan (ordered, commit-sized)

### Step 0: preconditions, read only

- **Target:** none written. A worktree of HEAD (`git worktree add`), never the
  shared tree's other lanes' hunks.
- **Change:**
  - **`E328` built:** `GBody` in `lib/typing/kernel.chiral` and Phase 127
    (`tools/test/declare-def.sh`) dispatched by `run-tests.sh`. If either is missing, stop and report
    (blocking, design §5 order).
  - **`E383` built:** `kmap-has?` in `compile-front.chiral` and Phase 177
    dispatched. Missing: stop and report.
  - **Phase 46 committed:** `tools/test/peel-index.sh`, `prog/gate-peel-index.chiral`
    and `tools/test/samples/e243/` in `git ls-files`. Missing: stop and report.
  - **What else has landed:** `E325` (Phase 124, `tools/test/erase-q0.sh`),
    `E384`, `E332` (`prog/peel-census.prog`), `E388` (`tools/skip-ledger/`). Steps 1 and 2
    branch on each.
  - Re-aim §2's table by symbol. Read the highest phase claimed across
    `git show HEAD:tools/test/run-tests.sh`, every SPEC and `git log`. This SPEC
    claims **Phase 185**. Where a later claim collides, take the first number
    free and say so in the commit.
  - The baseline: `tools/test/run-tests.sh` on the worktree, saved, under
    `tools/contain/contain.sh -m 3072`.
- **Size:** S.

### Step 1: the arms, the normalization and the gate

- **Target:** `lib/lowering/compile-front.chiral`; new `tools/test/samples/e389/`
  (nineteen fixtures), `prog/e389-type-lowers.prog`, `prog/gate-type-lowers.chiral`,
  `tools/test/type-lowers.sh`; one line in `tools/test/run-tests.sh`; Phase 46's
  `prog/gate-peel-index.chiral`; conditionally Phase 57's
  `prog/gate-closure-dispatch.chiral` and `tools/test/closure-dispatch.sh`, `E332`'s residue file, `E388`'s ledger.
- **Change, `compile-front.chiral`** (the prototype's text,
  `le85-audit/run/proto.diff` and `le85-audit/run/signorm.diff`, re-aimed):
  - After the `term->ntalty-targs` declare: declares of `ntalty-eq`,
    `ntalty-eq-list`, `karm-pick`, `ntalty-arms`, `ntalty-case`.
  - The `t-primty` arm's final `(false (none))` (`E383`'s line) becomes
    `(false (case (=i (str-len (erased-kind-name (v-primty n))) 0) (true (none)) (false (some (nt-word)))))`,
    with a comment naming the kernel's one list (`kernel.chiral:381-385`).
  - `term->ntalty`'s default `(_ (none))` becomes three lines:
    `((t-case sc arms df) (ntalty-case km sc arms df))`,
    `((t-ann tm ty) (term->ntalty km tm))`, and `(_ (some (nt-word)))`, the last
    commented as a universe, a stuck global, a type application and the residual
    forms, each carried as the one word every type has (design §5 rows 2, 4).
  - After `term->ntalty-targs`, the five defs: `ntalty-arms`, `ntalty-eq`,
    `ntalty-eq-list`, `karm-pick`, and `ntalty-case`. `ntalty-case` selects by
    `eval-term nil` of the scrutinee when it is a `v-con`, else the shared carrier
    over the arms and the default, else `nt-word`, and answers `(none)` only when an
    arm's carrier is `(none)`. About 30 lines.
  - `term->ncore`'s default `(_ (none))` becomes six arms, `t-type`, `t-pi`,
    `t-primty`, `t-tcon`, `t-refine`, `t-row`, each `(some (nc-lit-i 0))`, with a
    one-line comment citing design §5 row 1.
  - Delete `:309-345`: the comment, four declares and `ncore-blame`,
    `ncore-blame-list`, `ncore-blame-keep`, `ncore-blame-arms`. If `E325` landed
    first, its one edited line goes with them.
  - `peel-why`: `(let (bw (case (ncore-blame em body) …)) …)` becomes
    `(let (bw "body") …)`. Its closing parentheses are unchanged.
  - Above `front-load`'s header comment: `spine-odd?`, `ty-norm`, `gl-norm`,
    `pr-norm` and `sig-spine`, each with its declare (16 lines in the audit's
    diff), and a two-line comment saying the signature becomes the form the kernel
    checked the body against, and why the nil environment loses nothing (design §4).
    `ty-norm` rewrites only a spine that meets `t-ann`, `t-let` or `t-case`, and
    any other `Term` stays as written.
  - `front-load`'s `port-ok` line: `(specialize-singletons sig)` becomes
    `(specialize-singletons (sig-spine sig))`.
  - Size: about 61 lines added, about 37 deleted (design §6, plus `peel-why`'s
    two lines).
- **Change, the gate:** Phase 185, on the pattern of `E325`'s native gate and
  Phase 46 (`tools/test/peel-index.sh`: a blob per fixture resolved over
  `lib:prog` once, compiled and run as one child; every mutant a compiler built
  from `prog/compiler.prog` over a scratch `lib/` with one edit, run over the
  same fixture blobs, `peel-index.sh:12-21`, `:83-105`). A mutant in
  `module/loader` (`MO`) reaches the fixtures this way, since the compiler
  loads them. The rows (each fixture 3 to 6 lines;
  sources in `records/probes/session-5ac3cc62-le85.tar.xz` `le85/run/`, the audit's
  `le85-audit/probes/`, and this run's `records/probes/session-5ac3cc62-e389-spec.tar.xz`):

  | row | fixture | holds | expected |
  |---|---|---|---|
  | `G1` | `p2` | a type at a `w` domain of a global, `(idw I64 7)` | ran exit 7 |
  | `G2` | `p1` | the same at a local head, `(cb I64 4)` | ran exit 4 |
  | `L1` | `p3` | `(let (0 T I64) x)` | ran exit 7 |
  | `L2` | `p4` | `(let (w T I64) x)` | ran exit 7 |
  | `L3` | `p6` | a `q0` let bound to a stuck type-level case | ran exit 3 |
  | `C1` | `p8` | a closed type-level case at a kept domain | ran exit 7 |
  | `C2` | `t_stuck` | a stuck case at a kept domain, arms sharing `I64` | ran exit 7 |
  | `D1` | `t_tdef` | a type-level def `MyT` held at a `w` domain, `(k MyT)` | ran exit 7 |
  | `R1` | from `tools/test/samples/e39/mods/e39-c22.chiral:7-8` | a def taking `(Box Region)`, held in the root | ran exit 7, stderr empty |
  | `F1` | `s2` | a `q0` field of universe type | ran exit 7 |
  | `F2` | `s5` | a field typed `(the (type 0) I64)` | ran exit 7 |
  | `F3` | `a5` | a domain typed `(the (type 0) I64)` | ran exit 7 |
  | `S1` | `a1` | an arrow behind a closed case, applied at its arity | ran exit 7 |
  | `S2` | `a2` | an arrow behind `the`, applied | ran exit 7 |
  | `S3` | `a3` | an arrow behind a `let`, applied | ran exit 7 |
  | `S4` | `d1` | the annotated global passed as a value | ran exit 7 |
  | `S5` | `d2` | an annotated two-domain global applied partially | ran exit 7 |
  | `B1` | `b1` | a declared, never-defined `k : I64`, `(+ k 9)` | refused, stderr holding `declared and never defined` |
  | `B2` | `b2` | `k : I64` declared then defined `5`, `(+ k 2)` | ran exit 7 |

  `R1`'s def is unreached from the entry. Its witness is `E315` b, which refuses
  a root holding a def that cannot lower under any use: without this element the
  root is refused. `t_stuck` and `t_tdef` were measured on the committed binary
  this run: both load and are refused at the peel (`… has no runtime carrier`;
  the archive's `base.log`).
  Their exit 7 under the candidate is the design's arms applied (`p2`'s shape for
  `D1`, the shared-carrier step for `C2`), unmeasured until this build.
- **Change, Phase 46:** `Q9` becomes a `gpi-lower` row at ran exit 4. `A6`, `K4`
  and `N9` become `gpi-lower` rows at what the candidate runs (`A6`'s entry
  returns 4), each re-pin naming `E389`. Update the header at `:28` to match. Re-measure
  every mutant's whole red set (`MA`, `MD`, `ME`, `M1`, `MP`, `ML`) and re-pin
  `gpi-pinned` to what runs. A set that empties is a mutant that no longer finds
  anything: report it by name rather than pin an empty string.
- **Change, Phase 57**, only if `E325` has not landed: `R19` re-recorded at
  ran exit 7, and Phase 57's fifteen mutants re-measured on `R19`, each red set it
  joins re-pinned (design §5 row 8; `E325` SPEC `:63`).
- **Change, `E332`**, only if built: its residue file re-recorded in this commit,
  as the region loses the `(type 0)`/`SecT`, `Region` and body-`I64` rows
  (`docs/elements/specs/E332-peel-census-SPEC.md:101-103`).
- **Paying `E367`'s ledgers.** This commit makes skipped defs lower and deletes
  no skip site. If ledger 1 exists (`tools/skip-ledger/`, `E388`), the commit
  removes every entry whose skip no longer occurs, and the ledger's stale check
  is the witness that none is left behind
  (`docs/elements/specs/E367-lowerings-refusal-profile-SPEC.md:464-468`). If it does not,
  nothing waits (`:516`): step 2's record carries the before and after counts.
  Ledger 2 is unchanged.
- **Build rule:** lib source, [[working-discipline]]'s recipe. Blob from
  `prog/compiler.prog` over the edited `lib/`; `C1` from `bin/chirality-bin`,
  `C2` from `C1`, a non-empty check before each `cmp`, every step under
  `tools/contain/contain.sh -m 3072`. The audit measured `C1n == C2n` with
  HEAD's compiler source byte-identical under `C1n`, so expect `C1 == C2`; else
  `C3`, stop at `C4`. One lib-touching build in flight at a time. A build begun
  on an older base re-runs on HEAD before landing.
- **Size:** L. Lib about 98 lines; gate about 300 (judge about 150, script about
  50, nineteen fixtures, the run-tests line); Phase 46's re-pins about 15 lines.

### Step 2: the corpus record

- **Target:** a row in `records/lowering-and-emit.md`, appended at the end; the
  evidence in `records/probes/`.
- **Change:** the design's corpus reading re-run against the promoted binary:
  every root defining `compile-main` under `prog/samples/`, `tools/test/samples/`
  and `prog/`'s top level, compiled by the step-0 binary and by the promoted one,
  one root per contained child. Expected as `C1n`'s (design §5): every root that has no
  type-level form byte-identical, both-refused roots refused by both, and
  `e256_erased_unused` and `e256_erased_arg` the only roots that move (plus any
  root added since, each named). Record the counts, the root list, and `E367`'s
  before and after skip counts. A further root that moves is a finding to report,
  never one to absorb.
- **Size:** S.

## 4. Conformance gate

- **Baseline:** Phase 185 does not exist. On the committed binary `G1` to `S5`
  and `R1` are refused (the design's run rows; `C2` and `D1` this run). `B1` and
  `B2` hold only once `E328` is built. Phase 46 reads `Q9`, `A6`, `K4`, `N9` refused.
- **Expected:** Phase 185 green, nineteen rows as §3's table, and every mutant
  below red on its pinned set. Phase 46 green with its four rows lowering and its red
  sets re-pinned, and every other phase as the step-0 baseline (Phase 57 with
  `R19` re-pinned where step 1 did so). `C1 == C2`.
- **Named phase:** Phase 185, `tools/test/type-lowers.sh`, run line
  `run_phase 185 "type-level content lowers by kind (E389)"   type-lowers.sh`.
- **Mutants**, each run over every row, its source asserted to differ from the
  base, its whole red set measured and pinned:
  - `MF`: `term->ncore`'s six type-former arms removed and `(_ (none))` restored.
    It breaks every row whose body holds a type former, at least `G1`, `G2`,
    `L2` and `D1`, and `L1` and `F1` unless `E325` has landed and erases their
    `q0` positions before the peel.
  - `MC`: the `t-case` arm answers `(none)`, the base's reading of a case
    type. It breaks `C1` and `C2`. Removing the arm instead would fall to the
    new default, `nt-word`, and the TAL check matches `tt-word` against any
    one-word type (`lib/lowering/tal/check.chiral:65-71`), so `C1`'s `(+ y 1)`
    and `C2`'s unused `y` would run and the mutant could find nothing.
  - `MR`: the erased-kind test reverted to `(false (none))`. It breaks `R1`.
  - `MD`: `term->ntalty`'s default back to `(_ (none))`. It breaks the rows
    holding a universe at a kept position or codomain, at least `G1`, `G2`, `D1`.
  - `MA`: the `t-ann` arm answers `(none)`, for the reason `MC` gives. It
    breaks `F2` and `F3`. `F3`'s annotation is a domain, which `sig-spine` does
    not rewrite (`spine-odd?` walks codomains only, `le85-audit/run/signorm.diff`),
    so the arm carries it.
  - `MN`: `front-load`'s `(sig-spine sig)` back to `sig`. It breaks `S1` to `S5`
    (`over-application`, `reference stays upper`, `partial application`; the
    audit's `C1` and `C1s` readings).
  - `MO`, the order mutant: `load-declare` (`lib/module/loader.chiral`) installs
    `(gb-defined (t-type 0))` where `E328` installs `(gb-declared)` (`E328` SPEC
    `:28`, `:55`), restoring the placeholder body. Its needle spans `load-declare`'s
    install wide enough to occur once in the file, since `load-finish` and
    `load-def` also case `(gb-declared)`, and the script asserts that count. The loader
    reaches the mutated compiler through `compile-front`'s `surface/parse` import
    (`compile-front.chiral:18`, `parse.chiral:44`). It breaks `B1`: the entry is
    not pending, so the unit's end passes it, and the peel lowers `(t-type 0)` to
    the constant `0` in `k`'s place (the audit's `C1` ran exit 9 at HEAD, the same
    body). It breaks `B2`: the def meets a defined incumbent and `load-def`
    refuses `definition redeclared: k` at load (`E328` SPEC `:54`). HEAD's `C1`
    refused it at emit, `duplicate label … k`, a reading from before `E328`.
    Either way the mutant shows the gate holds the build order.
- **What no row pins:** which carrier `ntalty-case` picks. The selected arm's
  carrier, the shared carrier and `nt-word` all pass the TAL check, which is
  word-compatible (`check.chiral:65-71`), so a mutant that always answers
  `nt-word` would run every row. `MC` pins that the arm exists. The choice is
  a precision with no runtime witness, the same limit `LE80` states for
  `tt-word` (§5).
- **Done when:** `tools/test/run-tests.sh` prints Phase 185 green and Phase 46
  green on the promoted binary, each of `MF`, `MC`, `MR`, `MD`, `MA`, `MN`, `MO`
  reddens exactly its pinned set, `C1 == C2`, and step 2's record shows every root
  with no type-level form byte-identical to the base image.

## 5. Residue and links

- **Deliberately unbuilt:**
  - A precise carrier for a case over differing carriers and for an opaque
    alias: `tt-word`, the limit `LE80` states (`docs/arcs/parts/lowering-and-emit-LE80.md:391-393`).
  - C1 (`Secret` and kin): `E383`.
  - The three declare-placeholder defs: `E315` b and `E328`.
  - The C3 externs of `e278/a1`, `a2`, `a4` move to `prim not in native subset`
    (C8x): `lowering-and-emit/LE84`, fixed in the fixture.
  - `e258/v_variable_block` moves to `seal` (C10): `lowering-and-emit/LE86`
    (`docs/arcs/lowering-and-emit-arc.md:727`).
  - The peel's `sk-peel` at `compile-front.chiral:368` has no tracked producer
    left once `E383` and this element land: `lowering-and-emit/LE88` deletes
    `SkReason`.
  - [[banks/erasure]] shard H and residue item 3 (`:88-97`) read a type-level def
    as filing `sk-peel`. After this element it lowers. Owed to a `doc-audit` of the bank.
  - `records/lowering-and-emit.md` LE-33's C4 line reads three placeholder defs
    as type terms (design residue).
  - Research owed, non-blocking: Idris 2's compiled form for a value whose type is computed
    by large elimination, and how Agda's and Idris 2's backends compute
    arity from a normalized type (§2 prior art).
- **Follow-on:** `E325` (the second to land rebases; row 8 for `R19`), `E384`
  (either order), `E332` (its residue re-recorded by whichever lands second),
  `E367` (its counts), `lowering-and-emit/LE88`.
- **Related:** [[arcs/parts/lowering-and-emit-LE85]], [[arcs/parts/lowering-and-emit-LE60]],
  [[arcs/parts/lowering-and-emit-LE80]], [[arcs/parts/lowering-and-emit-LE34]],
  [[arcs/lowering-and-emit-arc]] (direction of 2026-11-22), [[banks/erasure]],
  `E243`, `E315`, `E325`, `E328`, `E332`, `E367`, `E383`, `E384`, GAP-32, PRB-217.
