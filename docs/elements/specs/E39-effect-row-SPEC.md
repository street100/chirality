---
element: E39
slug: effect-row
title: The effect row on the Pi, first build
design: arcs/parts/enforcement-N25.md
status: audited
updated: 2026-11-06
---

# E39 SPEC: The effect row on the Pi, first build

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/enforcement-N25.md` made the design decisions and an audit gated
> them before this element minted (§11, PASS). An implementation run follows THIS file.
>
> **This file replaces a DEAD SPEC in place.** The text it replaces planned the row
> in the evicted Python oracle and was triaged DEAD on 2026-09-04
> (`records/spec-tier-triage.md:144`, `:200`). It is kept in history at
> `git show f8018eef:docs/elements/specs/E39-effect-row-SPEC.md` and has no
> authority. The path is kept because `tools/pack/pack.py` spells a design-minted
> element's SPEC from the first `E39-*-SPEC.md` on disk (`spec_slug`,
> `tools/pack/pack.py:293-306`), so a second file would leave every later stage
> bundling the dead one.
>
> **Review class: trusted-core carrier edit**, reviewed as a kernel change
> (`docs/decisions/decision-effect-facets.md:84-86`).

## 1. Deliverable

- **After this runs:** the Pi's effect seat holds a row where it holds one bit
  today. `(row …)` is a term head everywhere (`records/author-calls.md:747`), a
  bare `=>` is top over capabilities and crossings plus `(st x)` for every binder
  `x` of kind `Region` in scope where the arrow is written, and `(row top)` takes
  the same rule (`records/author-calls.md:745`). `Region` and `Row` are kinds
  admitted at quantity 0 alone. The kernel compares rows by mutual inclusion in
  `conv` and by the order in a new `v-pi` arm of `subtype` with contravariant
  domains, so a `->` value is accepted where a `=>` is wanted. The membrane reads
  the order, and a closure whose type names a region is refused where a type
  written outside that region's scope receives it. Lowering reads a row only
  through its empty-or-nonempty projection, so every program that compiles today
  emits the same bytes.
- **Chosen shape:** Shape B, rows as kernel terms of kind `Row`, row variables as
  erased binders (design §5), with §8's K1 to K7, §10.1's region set computed by
  the elaborator and re-checked by the kernel, §10.2's `Region` kind, and §10.3's
  `row` head. The scope is the rescoped first build, §8 question 2
  (`docs/arcs/enforcement-arc.md:579`).
- **Order:** `E256` (closure dispatch,
  `docs/elements/specs/E256-closure-dispatch-one-closure-sum-SPEC.md`) lands first
  as its own promotion (`docs/arcs/enforcement-arc.md:617`, design §9 finding 4).
  Every byte comparison below is against the compiler promoted by `E256`. Step 0
  states what happens when it has not landed.
- **Non-goals:** crossing entries such as `(row put)`, and removal of named
  entries, are `enforcement/N62`'s (`docs/arcs/enforcement-arc.md:616`). Row
  inference is `enforcement/N9`'s. The seal is `memory-discipline/M9`'s. No grade
  seat is written (`enforcement/N30`, `enforcement/N56`). No family key reads a row.

## 2. What the code forces

Read at `5ad5888b`. `lib/` and `prog/` match the design's §11 reading at
`9795b64d`; the only tree change between is docs. The SPEC audit re-read the
rows below at `434e317b`, with `lib/` and `prog/` unchanged since `6b2d3519`.

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `Seat` and `t-pi`, `lib/surface/syntax.chiral:12`, `:21` | `Seat` becomes a one-field record over a row `Term`, `t-pi` keeps four fields (K1, §6) | `Seat` sits before `Term` in the same file, and `RfAtom` already names `Term` ahead of it (`:15`), so the two types are one group | agrees |
| `v-pi`, `lib/typing/kernel.chiral:26` | `v-pi` holds its row as a `Clos` beside `cod` (rule 4) | `Value` and `Clos` are one group in this file (`:24-35`) | agrees. The field becomes a `VSeat` record over a `Clos`, K1's record kept on the value side |
| the ambient, `lib/typing/kernel.chiral:435-534` | rule 5: `check-body` passes the row at the lambda's fresh variable as the ambient | 29 `declare` lines name `Seat`: 28 type the ambient (`:435` to `:534`) and one is `seat=`'s (`:542`), which goes. `seat-none`, `seat-sub` and `seat-at` carry `Seat` in their own def types (`:569-572`). Under rule 5 the ambient is a row `Value`, and once `v-pi`'s seat is a `VSeat`, `check-body`'s `(check sig (ctx-bind qp dom c) s b …)` (`:961`) passes a `VSeat` where a `Value` is wanted, and `seat-sub`'s body applies one `seat-crosses` to a callee `VSeat` and an ambient `Value` | constrains: 28 one-token edits, `Seat` to `Value`, and the three defs' types, all in step 2; `check-body`'s ambient becomes the row at the fresh variable in step 2, since the types force it there |
| `seat-none`, `seat-sub`, `seat-at`, `lib/typing/kernel.chiral:569-572` | `seat-sub`'s body becomes subsumption, `seat-none` the empty row | Phase 36's mutants patch literal kernel text: `seat-sub`'s body (M1), `seat-at`'s body (M2), `(case (check sig (ctx-bind qp dom c) s b` (M3), `(case (infer sig c seat-none ty)` (M4) (`tools/test/membrane.sh:231-262`), and a row counts exactly one `(seat-sub ` call site (`:157-161`). Its S rows read the line after `(def infer-pi` and `(def infer-pi2` and fail on any `amb` in it (`:163-167`) | constrains: the three names, one `seat-sub` call site and `seat-at`'s body text are kept. Step 2 changes `seat-sub`'s body and `check-body`'s ambient, so M1's and M3's anchors move in step 2's commit; step 4 changes `seat-sub`'s body again and moves M1's anchor again. Each red set is unchanged. The seat `infer-pi` and `infer-pi2` gain in step 4 is the Pi's own, in a parameter not named `amb` |
| the refusal's text, `lib/typing/diag.chiral:111`, `tools/test/membrane.sh:30` | rule 5 widens the one refusal | Phase 36 pins `effectful application at a pure seat (use => not ->)`, which is false of a refusal at a nonempty ambient such as `{st s, e}` calling a bare `=>` | constrains: the empty ambient keeps `jg-pure-crossing` and its text; a nonempty ambient refuses with a new `jg-row-exceeds` |
| `infer-pi`, `lib/typing/kernel.chiral:833`, `:863-887` | rule 2: the row is checked against `Row` in the binder's scope | `infer` drops the seat at `:833`, and `infer-pi`, `infer-pi-lin`, `infer-pi2` take no seat (`:440-444`) | constrains: the three gain the seat; the row is inferred in `infer-pi2` after the binder is bound |
| the quantity rule, `lib/typing/kernel.chiral:876`, `:920`, `:1001`; `lib/module/loader.chiral:528-540` | rule 3 and its `Region` twin at Pi formation, `infer-let2` and a data field (§10.2) | `linear-binder-bad` is called at three kernel sites: Pi formation, `infer-let2` and `check-let2`; data fields are checked in `check-dfields` | constrains: a fourth site, `check-let2`. One predicate beside `linear-binder-bad` at all four |
| `Reason` arms, `lib/typing/diag.chiral:99-112`, `:154-334` | two `Reason` arms (§10.4) | a new `Reason` constructor owes an arm in each of the seven exhaustive tables between `:154` and `:334`; a new `Judg` arm owes one, `dg-judg-msg` (`:429-450`), and rides `r-judged` | constrains: three `Judg` arms under `r-judged`: `jg-top-misses-region`, `jg-row-exceeds`, and `(jg-kind-not-erased (kind Str))`, the one arm that names the kind for both |
| `Term` walkers without a default arm | nine walker sites (§6) | a new `t-row` constructor owes an arm in every exhaustive case over `Term`: `eval-term` `:681`, `infer` `:828`, `sc-at` `:1228` in the kernel; `pp-free-names` and the printer, `lib/surface/pretty.chiral:121-134`, `:274-331`; `term->core`, `lib/lowering/upper/closconv-driver.chiral:42`. `ub-at` (`:1203`) ends in `(_ false)` (`:1216`), and its arm is owed for soundness: `ensure-escapes` shifts a case branch's type by `sc-at` whenever `ub-at` finds no branch binder (`:1259-1265`), and a row naming one would pass and shift to a negative index. The `t-pi` arms at `lib/surface/data.chiral:209`, `:268` and `lib/lowering/upper/specialize-singleton.chiral:138`, `:157` pass the seat through and walk it in one line each | constrains: seven `t-row` arms plus the walker lines, `ub-at`'s among them |
| `Value` walkers | `v-row` beside `v-pi` | `quote-val` (`:771`) and `conv-struct` (`:717`, its last arm `((v-lam c) false)` at `:744`) are exhaustive; `subtype` (`:808`) ends in a default (`:820`) | agrees; `v-row` arms in all three |
| test roots that build kernel values | none | `tools/test/samples/e181_pretty.prog:69-70` builds `t-pi` with `(s-pure)` and `(s-proc)`, and Phase 18 runs it (`tools/test/pretty.sh:64`). `tools/test/samples/e170_conv_eta.prog:167` and `e170_infer_arms.prog:103`, `:135`, `:427`, `:469` build seats the same way, `e170_infer_arms.prog:211` calls `seat=`, and its `ia-tag` (`:153`) and `ia-tsame?` (`:573`) are exhaustive over `Term`; no phase runs the two (`tools/test/run-tests.sh:449`). All three compile at `434e317b` | constrains: step 2 edits the three: seat literals become the empty and the top row, `seat=` becomes `conv` of the two rows at the fresh variable, and the two walkers gain a `t-row` arm. The byte census cuts each blob from the step's base, so the edit moves no census line |
| a bare row variable against a row, `conv-neut`, `lib/typing/kernel.chiral:754` | eval merges a variable bound to a row (K6) | a `Row` argument written bare, `e`, evaluates to a neutral, and the same argument written `(row e)` to a `v-row`; a spine compare would call them different | constrains: `conv` treats a neutral met against a `v-row` as the row `{vars: [it]}` |
| Core, `lib/surface/surface.chiral:55` | `c-pi`'s `eff` becomes a row term over 20 sites in 4 files, with `c-row` and its `core->term` arm | 18 `c-pi` sites in 4 files at HEAD (`surface.chiral:55`, `:105-106`; `loader.chiral:39`; `closconv-driver.chiral:48`, `:251`; `closconv.chiral:72`, `:157`, `:218-219`, `:309`, `:316`, `:328`, `:334`, `:505`, `:529`, `:556`, `:1163-1164`). `E256` removes or rewrites part of `closconv.chiral` first (its SPEC §3 steps 3 and 5). A new `c-row` owes an arm in the exhaustive Core walkers `core->term` (`loader.chiral:32-50`), `fi` (`closconv.chiral:63`), `rm` (`:136`) and `core-eq` (`:211`) | constrains: the site list is re-taken by grep after `E256`; four `c-row` arms |
| `core-eq`, `lib/lowering/upper/closconv.chiral:218-220` | every lowering reader goes through one projection (§3 item 6) | `core-eq` compares `eff` by `=i`, and it keys capture instances (`:635`, `:1236`); a structural row compare would split instances that share a bit today | constrains: `core-eq` compares the two rows' projections. `fi` and `rm` pass the row untouched, so no lowering reader depends on a row's indices |
| `mk-pi`, `lib/lowering/upper/closconv.chiral:1157-1164`, `:1185` | `pi-effs` answers `row-crosses` | `mk-pi` rebuilds Pis from the bit vector | constrains, if it survives `E256`: a bit becomes the empty row or `(c-row true nil nil)`, read only through the projection |
| the elaborator's scope, `lib/surface/surface.chiral:113-132`, `:135-150` | the scope's entries gain a kind shape, threaded through 16 scope-taking functions (§10.1, §10.4) | 15 `elab*` functions plus `ctx-find`, `resolve`, `push-all` take the `(List Str)` scope; `SEnv` holds names alone (`:75-80`) and its five accessors match all five fields | constrains: a sixth `SEnv` field holding name-to-shape pairs for globals, externs and constructors, so the five accessors (`surface.chiral:81-85`), the five `senv-add-*` helpers (`lib/surface/parse.chiral:454-465`) and `base-senv` (`:452`) each change one pattern; `senv-add-datanames` (`:1352`) calls `senv-add-data` and matches no record |
| where a shape is read | a written `Region` is `ks-region` (§10.1) | `resolve` tries locals before atoms (`surface.chiral:118-125`), so a local named `Region` shadows the atom | constrains: the shape is read off the elaborated Core of the type, `(c-primty "Region")`, so it agrees with resolution |
| `elab-app` and `the`, `lib/surface/surface.chiral:164-168`, `:183-197` | an argument's shape needs the head first (§11 residue) | both elaborate the argument or the body first, so a doubly-wrong form reports that error first | constrains: a total head-shape lookup runs ahead and the elaboration order is unchanged, so every refused program keeps its first error |
| the arrow, `lib/surface/parse.chiral:417-441` | `parse-arrow-go` reads a first item headed `row` as the arrow's row (§10.3) | after a row item is peeled, `(=> (row) I64)` leaves one item, and `build-pis` over no binder returns the codomain and drops the row (`surface.chiral:101-106`) | constrains: the two-item check runs again after the row item, and `(=> (row) I64)` is refused by the existing `arrow needs at least a domain and codomain` (§11 residue) |
| the `row` head, `lib/surface/parse.chiral:173-193` | an eleventh head | the ten heads are a `cond` on the symbol; data fields `(row I64)` (`lib/protocol/grid.chiral:21`, `lib/protocol/vt-parser.chiral:28`, `prog/scriba/window.chiral:30`) and `let` bindings `(row …)` (`prog/gate-user-refusal.chiral:222`, `prog/gate-registration.chiral:1245`) are read at the `Sexp` level by `parse-field-spec` and `parse-let` (`:251-266`, `:498-505`) and never reach the head | agrees. The only applications are `prog/prose-lint.prog:215-222` |
| the label table and `EKind` | one table (K4), a closed kind enum (K3), the algebra in one block over a passed equality (K5); the SPEC picks the file | `surface.chiral` imports `prelude` alone (`:19`); `syntax.chiral` imports `typing/qtt` and `typing/refine` (`:8-9`) | constrains: a new leaf `lib/typing/effect-row.chiral` importing `prelude` holds `EKind`, the table and the algebra; `syntax.chiral` and `surface.chiral` import it |
| the algebra's names | `row-join` among them | the emitted-label namespace is flat, so two co-blobbed modules cannot define one name (`tools/test/diag.sh:296-299`, E154). `row-join` is defined at `lib/typing/effects.chiral:25`, E12's model, which no root reaches today; `set-sub`, `set-union`, `row-le`, `row-eq`, `row-crosses`, `label-find`, `crow-bit`, `shape-of` and `head-shape` are bound nowhere in `lib/` or `prog/` | constrains: the join is `row-lub` |
| the judge count, `tools/test/arity.sh:548`, `:568-572` | three `Judg` arms | Phase 24 pins `Judg` at 38 arms (`:548`) and its M7 at 39 (`:571`), and M7's edit is anchored on `diag.chiral:113`, the last line of `Judg` | constrains: the three arms go above `:113`; `arity.sh` reads 41 and 42, in step 4's commit |
| the gate's form, `records/author-calls.md:546`, `prog/gate-registration.chiral:850-862` | a gate script | ruled 2026-10-03: every new gate is chirality, its judgment native on the judge floor. The registration witness refuses a `tools/test/*.sh` outside its seed that holds no `judge_build` call, even with a reasoned residue entry (M16, `:1285`). The precedent is `E255`: `tools/test/zero-contract.sh` is the front end and `prog/gate-zero-contract.chiral` the judge (`tools/test/zero-contract.sh:1-25`, `:122-124`) | constrains: Phase 58's verdicts are rows of `prog/gate-effect-row.chiral`, built through `tools/test/judge.sh`'s `judge_build`; `tools/test/effect-row.sh` builds the roots and the mutant compilers and hands the judge its lines |
| the `subtype` arm's reach | contravariant domains, covariant codomains | the arm compares domains and codomains by `subtype`, which forgets a refinement (`:815-817`) and orders universes (`:811-812`). Under a Pi both widen with the row: a function on `I64` is accepted where one on `(refine I64 (> 0))` is wanted, which `conv` refuses today | agrees with the design; a root refused today on that ground compiles after step 2, and the byte census names it as a mover with its cause |
| `Region`, `lib/memory/mem-region.chiral:23` | the arena is renamed `BumpArena`, 12 occurrences on 11 lines (§10.2) | 12 occurrences, one in the comment at `:15`; no importer; `BumpArena` bound nowhere | agrees |
| `prog/prose-lint.prog:164`, `:215-222` | the def and its eight calls become `tsv-row` | 9 lines; `tsv-row` bound nowhere; Phase 19 runs it (`tools/test/matcher.sh:13`) | agrees |
| seal and `ticks` corpus rows | they run against a test-local def carrying `M9`'s seal type (§11 test 5) | a `def` cannot carry it: its body must apply `k` at a region and no term makes one (§10.2, values). An `extern` carries it, and a block passed to an extern lowers only off `compile-main`'s reach. Probed at `5ad5888b`: `(seal0 (lam (s v) 7))` inside a def `compile-main` never calls compiles; the same call in `compile-main` answers `extern does not lower: lambda stays upper`; a mistyped block in the unreached def answers `load: type mismatch`, so the loader judges it. The probes ran on the pre-`E256` binary, and `E256` puts every lambda site of the program in one closure sum (its SPEC §2, the `$clo` row and h3) | constrains: these rows declare a test-local `extern` and make their call in a def outside `compile-main`'s reach. What such a row shows is the kernel's verdict and nothing that runs, and its ELF holds none of the judged def. The three probes rerun at step 0 under `E256`'s binary |
| the phase number, `tools/test/run-tests.sh:345-403` | a gate script | phases 46 and 50 to 56 are taken, 47 to 56 claimed by SPECs, 57 by `E256`; 58 is claimed nowhere in `docs/`, `records/`, `.planning/` or `tools/`. `tools/test/row.sh` is `E174`'s | constrains: Phase 58, `tools/test/effect-row.sh` |

- **Constraints carried into §3:** the 28 ambient declares and `check-body`'s
  ambient, both in step 2; the Phase 36 anchors, moved where their text moves,
  and the kept `jg-pure-crossing` text; the three seat-building test roots; the
  fourth quantity site; three `Judg` arms above `diag.chiral:113` and Phase 24's
  two counts; `conv` on a neutral against a row; `ub-at`'s row walk; the Core
  site list re-taken after `E256`; `core-eq` on the projection; the sixth `SEnv`
  field; shapes read off Core; the head-shape lookup that keeps error order; the
  second arity check in `parse-arrow`; the leaf `lib/typing/effect-row.chiral`
  and `row-lub`; seal rows through an unreached extern call, rechecked under
  `E256`; Phase 58, judged natively.
- **Refusals:** none. Every target admits Shape B and §10's designs.

### Prior art

The design pins the shape and this SPEC adds no fork a published system bears on.
Region and effect variables in one set, `TOFTETALPIN97:701-703`; the impure arrow
as the top capture set and the escape refused where a type written outside
receives the closure, `AUGSCCBASICS:166`, `:379`; the escape refused at scope,
`FLIXREGDOC:77`; a heap kind on the binder, `KOKATYPESKK:344`; the seals,
[[records/findings]] FD-62 (`records/findings.md:1964`) and FD-143 (`:4594`).
Where the set is computed: the pinned systems compute it over a kinded tree
(`FLIXCGEN:44`, `AUGSCCBASICS:360`), and this tree computes it before typing and
re-checks it in the kernel, with no direct precedent (design §11). **Owed
research, none blocking:** a soundness result for a scoped top (§9), and Pi
subtyping with effect subsumption under graded quantities, FD-62 item 5(e)
(§6, needed and unrostered).

## 3. Change plan (ordered, commit-sized)

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]] (`docs/definitions/working-discipline.md:15-69`):
> build-new, test, promote, generations from the same blob until two consecutive
> agree, a non-empty check before every `cmp`, a stop at `C4`. A comment-only edit
> counts. Steps 2 to 4 touch no emission, so each should converge at `C1 == C2`;
> a `C2 == C3` agreement is correct and is reported with sizes and the first
> differing char.

**The byte census**, used at steps 1 to 4: `E256`'s, `grep -rl '^(def compile-main'
lib prog` less symlinks, with the samples under `tools/test/samples/` beside them
(`E256` SPEC §3). At each step every root's blob is cut once from the step's base
commit and compiled under the promoted binary before and the candidate after. A
root's record is its size, its sha256 and a refusal's first 300 characters. Every
root agrees, with the one exception below. The record goes in the scratchpad, and
its counts go in the commit message.

**The byte-gate exception, `prog/prose-lint.prog`.** It is the one root whose
source the build edits. It is compared from its old text under the old compiler
against its new text under the new compiler (design §10.3, P8). Step 1 lands the
rename under the pre-`E39` compiler, so the exception is discharged there, and at
steps 2 to 4 `prose-lint` is compared like every other root.

### Step 0: the precondition and the baseline
- **Target:** none in the tree.
- **Check:** `E256` is promoted: `tools/test/closure-dispatch.sh` exists, its
  `run_phase 57` line is in `tools/test/run-tests.sh`, Phase 57 reads green, and
  `docs/elements/ledger.md` reads `E256` built. Save the gate baseline
  (`gate-check`) at that commit.
- **If `E256` has not landed:** stop and report, with nothing written. No step
  lands ahead of it. Step 2's `subtype` arm accepts a `->` value at a `=>` slot,
  which the per-family dispatch runs as the wrong function with no refusal (design
  §7 FLAG 2: exit 162 where 122 is right); and a byte baseline taken before
  `E256` is meaningless across its key change, which moves 53 of 107 roots
  (`records/author-calls.md:746`). `E256`'s SPEC passed its re-audit at
  `434e317b` and is unbuilt (`docs/elements/ledger.md:509` reads `design`), so
  this step stops today.
- **Recheck under `E256`'s binary:** §2's three seal probes, the unreached def
  compiling, the same call in `compile-main` refused, and the mistyped block
  refused `load: type mismatch`, rerun with `(0 s (type 0))` as at `5ad5888b`. A
  different answer is a code-forces refusal for the corpus's unreached-def rows:
  stop and report it, with nothing written.
- **Size:** 0 lines.

### Step 1: the two renames
- **Target:** `lib/memory/mem-region.chiral`, the data type `Region` and its 12
  occurrences, `:15` the comment among them; `prog/prose-lint.prog`, the def `row`
  at `:164` and its calls at `:215-222`.
- **Change:** `Region` becomes `BumpArena` throughout the file; the file name and
  the `(memory region)` discipline keep theirs (design §10.2). `row` becomes
  `tsv-row`. Under the promoted compiler: `prose-lint`'s ELF from the new text is
  byte-identical to the old text's, and Phase 19 stays green; a root importing
  `memory/mem-region` compiles before and after. `mem-region` is outside the
  compiler's blob, so the compiler rebuild is `C1` equal to the promoted binary.
- **Size:** S, 20 lines in 2 files, 11 in `mem-region` and 9 in `prose-lint`.
  Commit 1.

### Step 2: the carrier, the algebra and the `subtype` arm, erasing
- **Targets and change:**
  - `lib/typing/effect-row.chiral`, new, importing `prelude` (K3, K4, K5):
    `(data EKind () (ek-region))`; the label table, one row,
    `(label-def "st" (ek-region) 1)`, and `label-find`; and the algebra over
    `(top, ents, vars)` with its atoms compared by a passed equality, after
    `lib/typing/qtt.chiral:7-10`: `set-sub`, `set-union`, `row-le` (§8's ground
    model: `y.top` or `x.top` false, then entries and variables by inclusion, so
    top never covers a region entry or a variable), `row-lub`, the join
    (pointwise, top by `or`; `row-join` is taken, §2), `row-eq` (mutual `row-le`)
    and `row-crosses` (false only on top false, no entry and no variable). No
    operation reads a label.
  - `lib/surface/syntax.chiral`: imports `typing/effect-row`;
    `(data Seat () (seat (row Term)))`; `Term` gains
    `(t-row (top Bool) (ents (List REnt)) (vars (List Term)))`, with
    `(data REnt () (rent (kind EKind) (label Str) (args (List Term))))`. No
    `t-row-top` (K2). `seat-row` is the accessor.
  - `lib/typing/kernel.chiral`: `Value` gains
    `(v-row (top Bool) (ents (List VEnt)) (vars (List Value)))` with `VEnt` its
    entry twin; `v-pi`'s `s` becomes `(data VSeat () (vseat (row Clos)))`.
    `eval-term` closes the seat's row with `env` and evaluates `t-row` to `v-row`,
    merging a variable bound to a row into the entries (K6); `quote-val`,
    `ub-at` and `sc-at` walk the row at the codomain's depth (rule 4);
    `conv-struct` replaces `seat=` with `row-eq` at the fresh variable and gains
    a `v-row` arm, comparing a neutral against a `v-row` as the row of that one
    variable; `subtype` gains the `v-pi` arm: quantities equal, rows by `row-le`
    at the fresh variable, domains contravariant, codomains covariant. `infer`
    gains a `t-row` arm: each entry's arity against the table, each argument
    checked at the kind's argument type, each variable checked at
    `(v-primty "Row")`, result `(v-primty "Row")`. `seat-crosses` reads
    `row-crosses` off the seat's `t-row`, and so does `ty-crosses`. `seat-none`
    becomes the empty `v-row`; `seat-sub` keeps its one call site and reads
    `row-crosses` of the callee's and the ambient's rows, which answers as the bit
    does while only the empty and the top row exist; `seat-at` keeps its body
    text. The 28 ambient declares and the types of `seat-none`, `seat-sub` and
    `seat-at` take `Value`; `check-body` passes
    `(clos-apply (vseat-row s) (fresh (ctx-len c)))` as the ambient, rule 5's
    ambient. The types force it at this step, and while rows are only empty or
    top a body runs at the ambient the bit gave it. `seat=` and its declare go.
    `conv-neut` (`:754`) answers a `v-row` met against a neutral the same way
    `conv-struct`'s `v-row` arm answers the reverse.
  - `lib/surface/surface.chiral`: Core gains
    `(c-row (top Bool) (ents (List CEnt)) (vars (List Core)))`; `c-pi`'s `eff`
    becomes a `Core`; `build-pis` takes the innermost Pi's row and gives the other
    Pis the empty row. `elab-arr` writes the empty row for `->` and
    `(c-row true nil nil)` for `=>`. No surface spelling yet.
  - `lib/module/loader.chiral`: `core->term` maps `c-pi`'s row through the new
    `c-row` arm into `(seat …)`; `eff->seat` goes.
  - `lib/lowering/upper/closconv.chiral` and `closconv-driver.chiral`: the `c-pi`
    sites as they stand after `E256`, re-taken by grep. `pi-effs` answers
    `crow-bit`, the projection, and `lib/module/sig-derive.chiral:33` reads it
    unchanged; `core-eq` compares projections; `fi` and `rm` gain a `c-row` arm
    that passes it; `mk-pi`, if present, builds a row from a bit; `term->core`
    maps `t-row` and the seat; `dseat->i` goes.
  - `lib/surface/pretty.chiral`: `pp-seat` prints `->` for the empty row and `=>`
    for top with no entry and no variable, so every diagnostic printed today keeps
    its text; any other row prints as the arrow's first item, `(row top (st x))`,
    with the binder names in scope; `t-row` prints as `(row …)` and walks in
    `pp-free-names`.
  - `lib/surface/data.chiral:209`, `:268` and
    `lib/lowering/upper/specialize-singleton.chiral:138`, `:157`: walk or carry
    the seat's row, one line each.
  - `tools/test/membrane.sh`: M1's anchor becomes `seat-sub`'s step-2 body and
    M3's the new `check-body` text, each with its red set unchanged.
  - The three seat-building test roots of §2: `tools/test/samples/e181_pretty.prog:69-70`,
    `e170_conv_eta.prog:167` and `e170_infer_arms.prog`, whose seat literals take
    the empty and the top row, whose `seat=` becomes `conv` of the two rows at
    the fresh variable, and whose `ia-tag` and `ia-tsame?` gain a `t-row` arm.
    Phase 18 runs the first; the two `e170` roots are checked by compiling them.
  - `prog/gate-effect-row.chiral`, new, the judge, on `lib/evidence/gate-judge.chiral`
    after `prog/gate-zero-contract.chiral`; `tools/test/effect-row.sh`, new, its
    front end, which builds the roots and hands the judge its lines; and
    `tools/test/run-tests.sh`, one line appended after Phase 57:
    `run_phase 58 "the effect row on the Pi, first build (E39)" effect-row.sh`.
    This step's rows: L1 to L6 and S1 to S3 of §4. `registration.sh` reads the
    new script and judge, and a move of its reach census reading is recorded with
    `--record`.
- **Size:** L, about 260 lines of compiler source in 11 files, about 150 of gate
  across the judge and its front end, and about 15 lines in the three test roots.
  Promotion; the byte census agrees on every root. Commit 2.

### Step 3: the elaborator's scope carries kind shapes
- **Target:** `lib/surface/surface.chiral`, the scope and the 15 `elab*`
  functions; `lib/surface/parse.chiral`, the five `senv-add-*` helpers, `base-senv`,
  `add-ctors`, `build-params`, `build-fields`, `handle-def4`, `handle-finish`,
  `handle-declare` and the extern and data handlers that install a name.
- **Change:** §10.1's `KShape` and `SEnt`
  (`(ks-other) (ks-region) (ks-fn (doms (List KShape)) (cod KShape))`); the scope
  becomes `(List SEnt)`, with `ctx-find`, `push-all` and `resolve` over it;
  `shape-of` reads a shape off an elaborated Core type with no evaluation,
  `(c-primty "Region")` to `ks-region`, a `c-pi` chain to `ks-fn`, a global whose
  declared type ends in a universe unfolded once through its stored body shape,
  anything else `ks-other`; `SEnv` gains its sixth field, name-to-shape pairs for
  globals, externs and constructors (a constructor's entry is its field shapes),
  written as each is installed. `elab` takes the expected shape: a lambda's
  parameters take the shape's domains and its body the remainder; a def body
  takes the shape of its declared type, or for `(def name body)` of its
  `declare`'s entry; an argument `k` takes the head's `k`th domain when the head
  is a global, an extern, a constructor or a local of known shape, found by a
  total `head-shape` lookup run ahead of `elab-list` so the elaboration order and
  the first error are unchanged; `the`'s body takes the shape of its type by the
  same route; a `let` binder takes its value's shape when the value is a
  variable, an application of known shape or a `the`; a case pattern variable
  takes its constructor's field shape; a data parameter's kind gives its
  binder's shape in the field scope. Nothing reads a shape yet.
- **Size:** M, about 120 lines in 2 files. Promotion; the byte census agrees and
  the suite is unchanged against step 2. Commit 3.

### Step 4: the two kinds, the row form and its rules
- One promotion, because no part of it is sound alone: the kinds without the
  expansion give a bare `=>` under a region the meaning `records/author-calls.md:745`
  refuses, and the expansion without the kernel's clause makes the elaborator
  trusted (design §10.1).
- **Targets and change:**
  - The kinds: `Region` and `Row` join `base-senv`
    (`lib/surface/parse.chiral:452`) and `atom-taken?`
    (`lib/module/loader.chiral:499`). `erased-kind-bad`, beside
    `linear-binder-bad`, refuses a binder whose type is `(v-primty "Region")` or
    `(v-primty "Row")` at a quantity other than 0, at `infer-pi-lin`,
    `infer-let2`, `check-let2` and `check-dfields`, with
    `(jg-kind-not-erased "Region")` or `"Row"` under the site's subject.
  - Parse (`lib/surface/parse.chiral`): `row` is the eleventh head of
    `parse-list`, read with no binding consulted; `parse-row` builds
    `(s-row (items (List RItem)))` over
    `(data RItem () (ri-top) (ri-sym (name Str)) (ri-ent (label Str) (args (List Surf))))`
    and refuses any other item with `row item: …`. `parse-arrow` peels a first
    item headed `row` into `s-arr`'s new `(row (Maybe Surf))` field, then makes
    its two-item check again, so `(=> (row) I64)` is refused by `arrow needs at
    least a domain and codomain`; a row item under `->` is refused at parse, `->
    takes no row item`.
  - Elaboration (`lib/surface/surface.chiral`): `s-row` elaborates to `c-row`:
    `top` sets the field and adds `(st (c-var i))` for every scope entry of shape
    `ks-region` at index `i`; `(l a …)` resolves against `label-find`, refusing
    `unknown effect label l` and a wrong argument count, its arguments elaborated
    as terms; a symbol resolves to a local binder only, else
    `unknown row item x`, and a zero-arity label would read first, of which the
    table holds none. Duplicates fold. An arrow's row is elaborated in the scope
    of all its binders; a bare `=>` is `(row top)` there; `->` is the empty row.
    The expansion runs once, where the row is written.
  - The kernel (`lib/typing/kernel.chiral`): `infer-pi2` infers the seat's row
    at `Row` after the binder is bound (rule 2); `infer`'s `t-row` arm gains the
    top clause: a `t-row` with top set, inferred at context `c`, holds an `st`
    entry over every entry of `c` whose type is `(v-primty "Region")`, else
    `jg-top-misses-region`. The Pi's seat reaches `infer-pi`, `infer-pi-lin` and
    `infer-pi2` as a parameter not named `amb`, and the row is inferred at
    `seat-none`. Rule 5: `seat-sub` reads `row-le` over the callee's row and the
    ambient, both `Value`s; `infer-app2` checks the argument first, applies the
    callee's row at it, then calls `seat-sub`, refusing `jg-pure-crossing` at an
    empty ambient and `jg-row-exceeds` at any other. The reorder can change the
    first error of an application refused on both grounds; the census's refusal
    text catches such a root, and it is reported as a mover with its cause.
  - `lib/typing/diag.chiral`: the three `Judg` arms, above `:113`, and their
    `dg-judg-msg` lines: `jg-top-misses-region` "a top row here must hold every
    region in scope; write it out, (row top (st s))", `jg-row-exceeds` "effectful
    application outside the ambient row", and `jg-kind-not-erased k`,
    `k` + " binder must be erased (quantity 0)".
  - `tools/test/membrane.sh`: M1's anchor moves again, to `seat-sub`'s `row-le`
    body, with its red set unchanged. `tools/test/arity.sh`: `Judg` reads 41 at
    `:548` and M7's 42 at `:571`, with the reason in the row's text.
  - Phase 58 gains the corpus rows C1 to C26 and the mutants MA to MI of §4, with
    the sample roots under `tools/test/samples/e39/`. The corpus record of §4 is
    written from this promotion's binary by the front end's `--record`: it is
    `N61`'s baseline.
- **Size:** L, about 160 lines of compiler source in 6 files, about 150 of gate
  across the judge and its front end, and about 35 sample roots. Promotion; the
  byte census agrees on every root. Commit 4.

### Step 5: the tree reads the change
- **Target:** `docs/elements/ledger.md:116` to `built` with Phase 58 named;
  `docs/definitions/status-ledger.md`, `E39`'s rung; the roster row
  `enforcement/N25` to `built`; `docs/banks/effect-and-alarm.md` shards 1 and 2,
  whose header lags (`:105-123`).
- **Size:** S, docs only. Commit 5.

**Totals:** about 19 files, 560 lines of compiler source and 310 of gate: 15
files under `lib/` and `prog/` (`syntax`, `effect-row`, `kernel`, `diag`,
`surface`, `parse`, `loader`, `closconv`, `closconv-driver`, `pretty`, `data`,
`specialize-singleton`, `mem-region`, `prose-lint`, and the judge
`gate-effect-row`) and four under `tools/test/` (`effect-row.sh`, `run-tests.sh`,
`membrane.sh`, `arity.sh`). Against design §10.4's 16 files: `membrane.sh` and
`arity.sh` hold pins this build moves, and the judge is the ruled form of the
gate (§2). The sample roots and the three edited test roots sit outside the
count. Five commits: one rename, three promotions, one docs.

## 4. Conformance gate

- **Baseline:** the `gate-check` baseline saved at step 0, with Phase 57 green.
  `tools/test/effect-row.sh` and `prog/gate-effect-row.chiral` absent.
- **Expected:** Phase 58 green on one line, every row `ok`, every mutant's red set
  as pinned. Phase 36 green with its four mutants' red sets unchanged, A4 (the E42
  sample, `prog/samples/e42_reject_pure_as_process.prog`) still refused with
  `type mismatch`. Phases 18, 19, 24 and 57 green, and the registration witness
  green. Every other phase as the baseline. At steps 1 to 4 the byte census agrees
  on every root.
- **Named phase:** 58,
  `run_phase 58 "the effect row on the Pi, first build (E39)" effect-row.sh`.
- **Form:** every verdict below is a row of `prog/gate-effect-row.chiral`, built by
  `judge_build` with the promoted binary and run as the front end's last command
  (§2, `records/author-calls.md:546`). The front end compiles each root and each
  mutant compiler and passes their paths as lines; the judge runs them through
  `gj-run` and reads exits, stdout and refusal text.

**L, the laws** (step 2). One root, `tools/test/samples/e39/laws.prog`, imports
`typing/effect-row`, enumerates the 32 rows over two region atoms, two variables
and the top flag with `=i` as the passed equality, and exits with the number of
the first law that fails, 0 when all hold. These are §8's ground-model tests that
the first build can state; crossing entries and removal are `N62`'s.

| row | law |
|---|---|
| L1 | `row-lub` is a least upper bound under `row-le` |
| L2 | `row-le x y` implies the order of every instantiation of the variables by ground rows |
| L3 | a pair the order misses holds under every instantiation only where `y` is top holding every region of the finite universe, the model's size |
| L4 | the bit's embedding, `0` to the empty row and `1` to top, preserves join and preserves and reflects the order, and `row-crosses` retracts it |
| L5 | `{top, st 0}` is not below `{top}`, and `{e}` is below `{top}` only when `e` is in it |
| L6 | `row-eq` is an equivalence and agrees with mutual `row-le` |

**S, subsumption** (step 2):

| row | form | verdict |
|---|---|---|
| S1 | `(def hof (=> (=> I64 I64) I64) (lam (f) (f 41)))`, `(def via-var (=> (-> I64 I64) I64) (lam (f) (hof f)))`, `compile-main` returning `(+ (via-var inc) (* 1000 (hof other)))` mod 256 | compiles, exits 122 (design §7 FLAG 2) |
| S2 | a `->` value stored in a `=>` data field and applied | compiles and computes its value |
| S3 | the E42 form, a `=>` value at a `->` parameter | refused, `type mismatch` |

No row judges a profile requirement against its provider. The tree has no such
judgment: `handle-profile-body` stores the profile (`lib/surface/parse.chiral:960-986`),
the kernel stores targets and its judgment "never consults them"
(`lib/typing/kernel.chiral:55`), and `bin/chirality` dispatches `compile`, `run`,
`check` and `test` alone (`bin/chirality:211-214`). The `verify` design §2 calls
IMPLEMENTED was the evicted Python oracle's (`prog/demo/profile-tomodachi.chiral:6-7`).

**C, the corpus** (step 4), `N61`'s, §9 finding 5 with §10.5 and §11's four rows.
Each row is a root under `tools/test/samples/e39/` importing `prelude/prelude`. A
row a block's or a computed type's acceptance decides is judged in a def
`compile-main` never calls, which the loader judges and lowering drops (§2, the
seal row); a row that runs is reached from `compile-main`. A verdict naming what a
row holds is read off a forced mismatch's printed type, in a second root beside
the one that compiles. The test-local pieces:
`(data Buf ((s Region)) (buf (v I64)))`; `(def buf-get (=> (0 s Region) (Buf s) I64) …)`,
whose bare row holds top and `st s`; `(def buf-rd (=> (row (st s)) (0 s Region) (Buf s) I64) …)`,
whose row holds `st s` alone; and
`(extern seal (=> (row e) (0 A (type 0)) (0 e Row) (1 k (=> (row (st s) e) (0 s Region) Unit A)) A))`,
`M9`'s Shape C type (`docs/arcs/parts/memory-discipline-M9.md:150-154`) with
`(0 s Region)` for `(0 s (type 0))` under `records/author-calls.md:745`. A root
declares only the pieces its row uses, so a mutant that refuses `buf-get`'s own
type reddens only the roots that hold it. By §8's order a body whose row lacks
top cannot call `buf-get`, whose row holds it.

| row | form | verdict |
|---|---|---|
| C1 | a bare `=>` def calling a `=>` extern; a `->` def | both compile; the `->` def calling the extern is refused, `jg-pure-crossing` text |
| C2 | `(=> (row) I64 I64)` with a body calling a `=>` extern; `(=> (row top) I64 I64)` the same | the first refused, `jg-pure-crossing` text; the second compiles |
| C3 | `(=> (row (st s)) (0 s Region) (Buf s) I64)` reading through `buf-rd`; the same reading through `buf-get`; the first body also calling a bare `=>` extern | the first compiles; the second and third refused, `effectful application outside the ambient row` |
| C4 | `app`, `(=> (row e) (0 e Row) (=> (row e) I64 I64) I64 I64)` with body `(f n)`, applied to a `->` function at `(row)` and at `(row top)` in one `compile-main` | compiles, runs, its exit the two results' sum. At `(row)` the domain's row merges to empty and `conv` alone accepts the argument (K6); at `(row top)` the argument is accepted by subsumption |
| C5 | `(def g (=> (row (st s)) I64 I64) …)` with `s` bound nowhere | refused, `unknown name s` |
| C6 | `mk`, `(-> (0 s Region) (Buf s) (=> I64 I64))`, inner arrow bare | compiles; a forced mismatch prints its type with the row item `(row top (st …))` naming the outer binder |
| C7 | `mk` with the inner arrow under `(the (=> I64 I64) …)` in the body | compiles, the same row |
| C8 | a block `(seal (=> I64 I64) (row) (lam (s u) … (mk s h)))` returning `mk`'s closure through the seal's `A` | refused at the block's result |
| C9 | a closure in the block that reads no `s`, checked against `A` with no annotation | compiles |
| C10 | the same closure annotated bare inside the block | refused at the block's result |
| C11 | `(seal Unit (row top) blk)` written outside the block, and `(ticks s (row top) b n)` written inside it | the first's row holds no `st s`, the second's holds it, each read off a forced mismatch's printed type |
| C12 | a field `(f (=> I64 I64))` under `(data H ((s Region)) …)` | the field's row holds `st s` |
| C13 | `(0 A (type 0))` at `A := Region`, then `(0 x A)` and `(st x)` | refused at the entry |
| C14 | a `Region` binder at quantity 1, and at `w`; a `Row` binder at `w` | refused, `Region binder must be erased (quantity 0)` and the `Row` text |
| C15 | a lambda checked against a type variable instantiated at a region arrow, a bare `=>` in its body; the same with `(row top (st s))` written out | the first refused, `jg-top-misses-region` text; the second judged accepted |
| C16 | `(row prnt)`, `(row (prnt))`, `(row (st))` | `unknown row item prnt`, `unknown effect label prnt`, the wrong argument count |
| C17 | `(row 1)`, and `(lam (row) (row 1))` | refused at parse, `row item: 1` |
| C18 | `(-> (row) I64 I64)`; `(=> (row) I64)` | refused at parse: `-> takes no row item`; `arrow needs at least a domain and codomain` |
| C19 | a root importing `memory/mem-region` | compiles after the rename |
| C20 | `mk` typed `(-> (0 s Region) (Buf s) H)` beside `(def H (type 0) (=> I64 I64))` | refused at the read of `s` |
| C21 | `(-> (0 s Region) (0 s Region) (=> I64 I64))` | the inner row holds both entries |
| C22 | a case arm on `(Box Region)`, `(data Box ((A (type 0))) (box (0 x A)))`, with a bare `=>` annotating a closure the arm applies, the arm's result `I64`; the same with `(row top (st x))` | the first refused, `jg-top-misses-region` text; the second judged accepted. The arm returning the closure is C26 |
| C23 | `M9`'s `ticks`, `(=> (row (st s) e) (0 s Region) (0 e Row) (Buf s) I64 Unit)`, its body reading through `buf-rd` | accepted, its row holding `st s` and `e` |
| C24 | `prog/prose-lint.prog` | Phase 19 green; its ELF in the census |
| C25 | `(data Tag ((e Row)) (tag))`; `(-> (0 e Row) (Tag e) (Tag (row e)))` and `(-> (0 e Row) (Tag (row e)) (Tag e))`, each `(lam (e x) x)` | both accepted: a bare row variable and `(row e)` are one row (§2, `conv-neut`) |
| C26 | a `let` whose value is a `case` on `(Box Region)` returning from its arm `(the (=> (row top (st x)) I64 I64) …)` | refused, `case branch type mentions branch binders`: the branch binder escapes through the row alone (§2, `ub-at`) |

**The corpus record, `N61`'s baseline.** `tools/test/samples/e39/corpus.tsv`
holds, per row: the verdict, the refusal's text or the exit status and stdout, the
sha256 of the root's blob, and for each compiled root its ELF's sha256, written
from step 4's binary by `effect-row.sh --record` and never by hand. A row judged in
an unreached def records its verdict and printed text; its ELF holds none of the
judged def. Phase 58 compares every row to it on every run, and a row that moved
blocks under [[decisions/decision-census-gates]]: the judge names the row, says
whether its blob or only its ELF moved, and names the one command that re-records
it. The commit that moves a row re-records it and says which moved and why. The
scheduled reruns are `N61`'s, at `N56`, `N29`, `N62`, `N57`, `N58` and `N59`
(design §8 question 5; `docs/arcs/enforcement-arc.md:615` names `N56`, `N57`,
`N58` and `N59`): each row keeps its verdict and its bytes, or that landing's
commit re-records the row and says which moved and why.

**The mutants.** Each is a literal patch to a scratch `lib/`, built by the front
end with an edit refused unless its needle occurs once and the file changed
(`tools/test/zero-contract.sh:51-60`): the compiler rebuilt, checked by the judge
to differ from the base binary, run over every row, and pinned to its FULL red
set. The first green run records each set; a recorded set that differs from the
prediction below is reported with each row's cause before it is pinned. A mutant
whose red set is empty fails the phase. The predicted sets:

| mutant | patch | breaks |
|---|---|---|
| MA, absolute top | `row-le` answers true whenever `y` is top | L5; C8, C10, C20: the escapes go through |
| MB, no top clause | the kernel's `jg-top-misses-region` check removed | C15 and C22 change their refusal's text |
| MC, no expansion | `top` elaborates to the top field alone | the kernel's top clause then refuses `buf-get`'s own type, so every root holding it: C3's second form, C6, C7, C8, C20; and C12, C21, C11's second half, refused or the wrong row |
| MD, no quantity rule | `erased-kind-bad` answers false | C14 |
| ME, no `subtype` arm | the `v-pi` arm falls through to `conv` | S1, S2 refused; C4, at its `(row top)` application |
| MF, an open label table | `label-find` answers every label as a region at arity 1 | C16's second form |
| MG, the bit's membrane | `seat-sub` reads `row-crosses` of both rows in place of `row-le` | C3's second and third forms accepted |
| MH, a neutral is not a row | `conv-neut` answers false against a `v-row` | C25 |
| MI, the escape blind to rows | `ub-at` skips the seat's row | C26 |

- **Done when:** Phase 58 is green with all nine mutants pinned, Phase 36 is green
  with its four mutants unchanged, Phase 24 reads 41 and 42, the registration
  witness is green, the suite matches the step 0 baseline elsewhere, and each of
  steps 1 to 4 recorded a byte census on which every root agrees.

## 5. Residue and links

- **Deliberately unbuilt:** crossing entries, their labels and the crossing arm of
  `EKind`, and removal, `enforcement/N62`; the inline spelling of a crossing
  closure that never reads `s` inside a sealed block, `enforcement/N62` (design
  §11); row inference, `enforcement/N9`; the seal and its lowering,
  `memory-discipline/M9`; a grade seat on the Pi, `enforcement/N30` with
  `enforcement/N56`; named row bundles and a global at kind `Row`,
  `enforcement/N58`; a configurable bare `=>`, `enforcement/N59`; a program-defined
  effect, `enforcement/N57`. The kernel's widened reading of a region binder whose
  kind shows only after evaluation is a refusal that fails closed (design §10.1,
  "What it leaves"); a later widening of the elaborator only grows acceptance.
- **Owed outside this SPEC:** a `revisit` of `memory-discipline/M9` and of
  `memory-discipline/M8` against `records/author-calls.md:745` at the sites of
  design §10.2, plus `docs/arcs/memory-discipline-arc.md:108` and
  `docs/arcs/parts/enforcement-N26.md:207`; `doc-audit`s of
  `docs/examples/E22-regions.md`, `E41-region-types.md`, `E111-cell-store.md` and
  `E113-pool-read.md` after the build (§10.2); a `revisit` of `checker-core/CK20`,
  whose question 3 rests on the seat's equality (design §6, needed and
  unrostered); `docs/arcs/enforcement-arc.md:935-939`, whose `N25:329` to `:333`
  read `:349` to `:353` (§11 residue); the design's §2 row reading profile
  requirements judged by subtyping as IMPLEMENTED (`docs/arcs/parts/enforcement-N25.md:65`),
  which names the evicted oracle's `verify` (§4, the S rows); and
  `lib/typing/effects.chiral`'s header, which says `E39` swaps its carrier
  (`:4-5`) where `E39` builds beside it (§2, the algebra's names).
- **Follow-on:** `enforcement/N61` keeps the corpus record live; `enforcement/N62`
  is the second landing; `memory-discipline/M9` then `memory-discipline/M8`
  consume the seat (design §8 question 5).
- **Related:** [[arcs/parts/enforcement-N25]], [[arcs/enforcement-arc]],
  [[records/enforcement-arc]] EN-61 to EN-64, [[records/author-calls]] `:546`,
  `:745`, `:746`, `:747`, [[decisions/decision-effect-facets]],
  [[decisions/decision-census-gates]], `E256`, `E171`, `E182`, `E255`,
  [[working-discipline]].

## Audit, SPEC level, 2026-11-06

**Verdict: PASS.** No question goes to the author. `pack.py E39 --mark audited`
set this file's status to `audited`, then exited 1 at
`docs/examples/INDEX.md:83`, whose E39 row reads `audited` from the old example
where the flip expects `specced` (`tools/pack/pack.py:825`), the class of
PRB-128. That row was left unwritten. Read at
`434e317b`; probes under
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/e39-audit/p/`.

**Fixes in place.**

- **Citations and counts.** 28 ambient declares, with `seat=`'s the twenty-ninth;
  five `senv-add-*` helpers and `base-senv`; `ub-at` ends in a default and
  `conv-struct` in none; step 1 is 20 lines; step 0 reads `E256` audited at
  `434e317b` and unbuilt; the rerun list cites design §8 question 5 beside the
  arc row.
- **Sequencing.** The types force `check-body`'s ambient and `seat-sub`'s body to
  change at step 2, so M1's and M3's anchors move there, and M1's again at step 4.
  Without it Phase 36's mutant builds fail at step 2.
- **Targets the SPEC had not opened.** `e181_pretty.prog`, run by Phase 18, and
  the two `e170` roots build seats with `(s-pure)` and `(s-proc)` and stop
  compiling at step 2. `arity.sh` pins `Judg` at 38 and 39, so Phase 24 goes red at
  step 4. `row-join` is bound at `lib/typing/effects.chiral:25` in a flat label
  namespace, so the join is `row-lub`. The `subtype` arm widens refined and
  universe domains too, and `infer-app2`'s reorder can move a first error; the
  census reports either as a mover.
- **The gate's form.** A shell gate is refused by `records/author-calls.md:546`
  and by the registration witness's M16 (`prog/gate-registration.chiral:850-852`,
  `:1285`). Phase 58 is now a native judge with a front end, after `E255`.
- **Corpus verdicts the order contradicts.** C3's first form called `buf-get`,
  whose bare row holds top, from a body at `(row (st s))`. §8's order refuses
  that, so C3 reads through `buf-rd`. C4's `->` outer arrow left `(f n)` refused at
  an empty ambient, and at `(row)` `conv` accepts a `->` argument with no
  subsumption, so ME could not redden it. C4 is now a row-polymorphic `app`
  applied at `(row)` and at `(row top)`. C22 now applies its closure inside the arm.
- **A row with nothing to judge it.** S4 named a `verify` the tree does not hold
  (the S rows' note). It is dropped, and ME's set with it.
- **Gate soundness.** Three changes had no row or mutant: rule 5's widening, the
  neutral-against-row `conv`, and `ub-at`'s row walk. C25, C26 and MG to MI cover
  them. "Holds" verdicts are now read off a forced mismatch, MC's predicted set
  names the roots holding `buf-get`, and a recorded red set that differs from the
  prediction is reported before it is pinned. The corpus record carries each blob's
  sha256, and a moved row blocks under `decision-census-gates`. Re-recording goes
  through `--record`, in the commit that moved the row.
- **The seal rows.** These show the kernel's verdict and nothing that runs. Their
  route was probed before `E256` put every lambda site in one sum, so step 0
  reruns the probes under `E256`'s binary.

**Held without a fix.** Step 4 is inseparable. The kinds without the expansion
give a bare `=>` under a region the meaning `:745` refuses. The expansion without
the kernel clause trusts the elaborator. The row form needs both kinds, and rule 5
has no effect until rows exist. At about 160 lines of compiler source it is in
line with `E256`'s step 3. Phase 58 is claimed nowhere else. A capturing closure
passed to a polymorphic higher-order def lowers and runs today (probe `h3`, exit
42), so the passed equality of K5 is buildable. **Prior art:** no fork this audit
touched is one a published system bears on, and no query was run.
