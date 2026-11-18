---
element: E283
slug: closed-frame
title: **No variable read in lowering lands past its frame**
design: arcs/parts/lowering-and-emit-LE37.md
status: audited
updated: 2026-11-18
---

# E283 SPEC: **No variable read in lowering lands past its frame**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/lowering-and-emit-LE37.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

## 1. Deliverable

- **After this runs:** before any def lowers, `back-program` and `back-program-x` walk every
  def's `NCore` body, counting a binder per `nc-lam` and `nc-let` and `nvars` per arm, and
  the first `nc-var` at or past its depth answers
  `br-err "lowering: <def> reads variable <i> past its frame of <d>"`, whether or not the
  entry reaches the def. `compile-all` turns that into `ca-err` and `chirality` exits 1 with
  the line on stderr. `lnth` answers `none` for a position below zero, so `env-get` refuses
  an index past a frame lowering built itself, where today it clamps onto the outermost
  binder. Phase 60's MS2 pin moves from `"K3 K4 K6a "` to `"K1 K3 K4 K5a K6a "`, a change
  to `E258`'s gate (`tools/test/run-tests.sh:415`, `prog/gate-seal.chiral`). A new
  native Phase 78 asserts the check at both entries, each binder form, the read, and seven
  source mutants. A closed program emits the same bytes as today.
- **Chosen shape:** Shape C, a closedness check at the back entry with the read refusing
  (design §5). Shape A, the read alone, was rejected because an unreached faulty def is
  dropped in silence (U1, measured) and the fault rides the skip list that `prune-fix` and
  the dispatcher probe read as decisions. Shape B threads a fault arm through seven sums.
  Shape D misses any producer after `term->ncore`. The check is fatal (question 2) and the
  read fix rides with it (question 3).
- **Non-goals:**
  - An index that lands inside the frame on the wrong binder, K3's `c`, is a closed wrong
    term. It goes to `lowering-and-emit/LE20` (`E169`), design question 4.
  - The read's skip, printed `extern does not lower: unbound var`, keeps its `sk-extern`
    label. Typing it is `lowering-and-emit/LE7`'s (`E97`), design question 5.
  - A frame lowering builds short itself stays a skip, not a `br-err` (audit residue R3).
    §2 names the two sites and §5 states the limit.

## 2. What the code forces

Read 2026-11-07 in the working tree; ⚑ every citation below re-taken 2026-11-18 at `b3b5770b` (binary `b86dbacf`, 2,109,816 B), and a span that moved carries its new number. The session's opening `git status` lists no edit to
`lib/lowering/compile-back.chiral`, `lib/lowering/upper/lower.chiral`,
`lib/lowering/lowspec.chiral`, `lib/lowering/compile-all.chiral`, `prog/gate-seal.chiral`
or `tools/test/seal.sh`. It does list other sessions' edits to `lib/lowering/tal/sys.chiral`,
`lib/lowering/tal/target-linux.manifest`, `lib/runtime/proc.chiral`,
`lib/protocol/render.chiral`, three `lib/evidence/` files, files under `prog/scriba/`,
`prog/shilpa/turn.chiral`, `prog/samples/a5_proc_spawn.prog` and `tools/test/run-tests.sh`.

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `lib/lowering/compile-back.chiral:103-118`, `clits-nc` and its helpers | the walk sits beside `clits-nc`, same shape | `clits-nc` cases all eleven `NCore` constructors (`lib/lowering/lowspec.chiral:38-49`) and recurses through `nc-con`'s list, both arms of `nc-let` and `nc-app`, and `nc-case`'s scrutinee, arms and default (`:116-118`). `narm` carries `nvars` (`lowspec.chiral:50`) | agrees |
| the walk's names | none named | `cf-at` is a constructor at `lib/evidence/test-floor.chiral:629`. No `cfr-` name exists under `lib/` or `prog/` (grep, 2026-11-07) | constrains: the walk takes the prefix `cfr-` |
| `compile-back.chiral:341-351` (⚑ `:341-345` until 2026-11-18), `back-program` | the check runs before `lower-pool` | ⚑ this read "the body is one `lower-defs` call" until 2026-11-18: since `E265` (`c3c88e3b`) the body is a case on `seam-offender` (`:346-348`, its comment `:343-345`) whose `none` arm is the `lower-defs` call (`:349-351`) | constrains: the body is wrapped in a case on the check, its first line carrying the whole refusing arm so mutant M2's needle sits on one line (the edit helper matches within a line, `tools/test/seal.sh:50-58`). The check's case is the outer one and the seam case sits whole in its `none` arm, so an open body, a compiler pass's fault, is named before a program's seam offender, and `back-program-x` keeps the same order |
| `compile-back.chiral:432-450` (⚑ `:426-440` until 2026-11-18), `back-program-x` | the check runs before `lower-pool` | a nest of `let`s ending in one line of closers at `:450`; since `E265` the nest holds the seam case after `(let (datas …))` (`:437-441`). Phase 57's mutants M11, M12 and M14 are needles on `:449`, `:427` and `:431` (⚑ `:439`, `:421`, `:425` until 2026-11-18) (`tools/test/closure-dispatch.sh:149-152`) | constrains: two lines go in above `(let (lits (program-lits defs))` (`:434`), every existing line stays byte-identical, and `:450` gains two closers |
| `lib/lowering/compile-all.chiral:39-41`, the stop | `br-err` stops the compile | `((br-err m) (ca-err m))` at `:41`. ⚑ This read "no producer of `br-err` exists today" until 2026-11-18: `E265`'s seam check produces it at `compile-back.chiral:347` and `:440`; grep also finds the declaration (`:133`), this arm, and `prog/e259-region-buffer.prog:152` (`:151` until 2026-11-18). `prog/compiler.prog:20` traces `ca-err` and answers 1 | agrees: the check is `br-err`'s second producer, beside the seam check. A refused first round never reaches `ca-round`'s retry (`:61-64`) |
| `compile-back.chiral:90` | none named | the comment says "XF errors -> br-err". `filter-erasable` answers erase failures as skip records (`:188`), and `br-err` will have two producers, this check and `E265`'s seam check (⚑ "one producer" until 2026-11-18) | constrains: step 1 rewrites the comment to name both. A comment edit counts as a change |
| `lib/lowering/upper/lower.chiral:154`, `lnth` | `(<=i i 0)` becomes a refusal below zero | one caller, `env-get` (`:198`), which has one caller, the `lc-var` read at `:290` (⚑ `:286` until 2026-11-18; `E263` added lines above it) (design audit). The read's `none` arm is `er-skip "unbound var"` | agrees: `lnth` refuses below zero and answers the head at zero. The audit's probe measured exactly this form, `(<i i 0)` answering `none` then `(=i i 0)` answering the head |
| `lower.chiral:453-466`, `build-binders`, and `:208`, `append-binders` (⚑ `:447-460` and `:457` until 2026-11-18, `E263`) | one short frame lowering builds itself, at `:463` | `:463` skips a position when the parameter list runs out, which an `erased` list naming a position past `total` or naming one twice reaches. `append-binders` (`:208`) also stops at the shorter of an arm's `nvars` and its constructor's field types (`tail-branches`, `:416-427`), so an arm with more variables than fields builds a frame shorter than the walk counts | constrains: both are frames lowering builds, held by the read as a skip. Row R5 pins `:463`'s. `:208`'s is reached by no row and goes to §5 |
| a negative `nc-var` index | none named | the walk's test is the design's, index `>=` depth. A negative index passes it, and `env-get` then asks a position past the list's end, which `lnth`'s `nil` arm answers `none` | constrains: held by the read as a skip. No pass produces one and the kernel refuses one at load. §5 |
| the design's judge, "an in-process judge through `back-program-x`" (design §6, ledger row) | the judge builds `NDef`s and calls `back-program-x` and `compile-fn` itself | `records/author-calls.md:545` holds a native judge's import closure to no module that defines what it judges, and `:546` rules every gate native. A judge that calls `back-program-x` imports `lowering/compile-back` and `lowering/upper/lower`. Phase 60 splits the same need: a probe program imports the front end and prints, and the judge compiles and runs it as a child and reads its stdout (`prog/gate-seal.chiral:130-151`, `tools/test/region-buffer.sh:84-104`) | constrains: the in-process calls move into a probe, `prog/e283-closed-frame-probe.prog`, and the judge reads its lines. The rows are the design's, with additions in §4 |
| which compiler builds the probe under a mutant | Phase 60 compiles each mutant's probe with that mutant's compiler | M4, M5 and M6 make the walk refuse closed bodies, and compile-back's own defs hold arms that read fields. A compiler carrying one of them refuses to build the probe, and every row reads red for that one cause | constrains: each mutant is a source edit to a scratch `lib/`, the probe resolved over it and compiled by the compiler under test. No mutant compiler is built |
| `prog/gate-seal.chiral:253-270`, MS2's pin and note | the pin moves to `"K1 K3 K4 K5a K6a "` | the note at `:260-264` says K1 and K5a run to their values and that lowering does not refuse an index out of range. Phase 60's mutant compilers are built over scratch copies of the working tree's `lib/` (`tools/test/seal.sh:104-110`), so after step 1 MS2's compiler carries the check | constrains: the pin and the note move in step 1's commit, or Phase 60 reddens on it |
| the other gates that mutate the front, closure conversion or lowering | none named | Phases 25 to 28, 46, 57 and 61 (⚑ at `b3b5770b` Phase 46 is not registered, its script another lane's untracked file; the builds queued ahead of this one add Phase 122, `E322`'s mutants of `closconv`, and Phase 114, `E315`'s of `compile-back`'s `filter-erasable` family; no phase registered since the audit edits these modules) build mutant compilers over scratch copies of `lib/` that edit `closconv`, `closconv-driver`, `compile-front`, `compile-back` or `upper/lower` (`grep` over `tools/test/*.sh`). After step 1 each mutant compiler carries the check, so a mutant whose output holds an open body is refused where today it is skipped or clamped | constrains: step 1's check runs each and stops on a moved red set |
| the phase number, `tools/test/run-tests.sh:408-416` | design §6 named none | `run_phase` lines run to 61. `E269` to `E273` claim 67 to 71, `E275` to `E278` claim 72 to 75, `E280` claims 76, `E279` claims 77 and `E284` claims 79 (both specced 2026-11-07), and `E281` and `E282` take no phase (each SPEC's §4, "Phase: none"). No SPEC names 78 (grep, 2026-11-08). ⚑ Re-checked 2026-11-18 at `b3b5770b`: `run-tests.sh` registers 64, 65, 70 to 75, 77, 79, 81, 90, 95, 100 and 116 beside the older lines and no `run_phase 78`, and no SPEC but this one claims 78 | constrains: Phase 78, re-checked at step 0 |
| `tools/test/run-tests.sh` and the promotion's blob | none named | ⚑ until 2026-11-18 this row read the uncommitted `run_phase 46` as this element's blocker. At `b3b5770b` HEAD's file holds no `run_phase 46`; the main tree's uncommitted hunks (46 added for the untracked `peel-index.sh`, 65, 81 and 90 moved) are another lane's, and the build runs in a worktree of HEAD. At the audit, `run_phase 46` (`:410`) was an uncommitted line for the untracked `tools/test/peel-index.sh`. `chirality_blob_file "lib:prog" prog/compiler.prog` reads the working tree whole (`docs/definitions/working-discipline.md:26-28`), and `lowering/tal/sys.chiral` and `runtime/proc.chiral` carry other sessions' edits | constrains: step 0 stops while another session's `lib/` or `prog/` edit is uncommitted |

- **Constraints carried into §3:** the `cfr-` prefix; `back-program-x`'s lines byte-identical
  under two new lines; the `:90` comment; the probe split; mutants as source edits under one
  compiler; the MS2 pin in step 1's commit; the other mutating gates run at step 1; Phase 78;
  the blob and `run-tests.sh` preconditions.
- **The gate goes past the design's two mutants.** The design names M1 and M3 and the audit
  asks for one at `back-program` (residue R2), which is M2. The design's rows assert no
  binder form, so a walk that forgot `nvars` would pass them. §4 adds five binder rows, the
  `:463` row (⚑ `:457` until 2026-11-18), and mutants M4 to M7 so every row has a mutant that reddens it
  (`records/author-calls.md:549`).
- **Refusals:** none. The status stays `draft`.

### Prior art

Design §2 states it and this run adds nothing to the rule. GHC states the property as STG
Lint's first invariant, "Variables should be defined before used" (GHCSTGLINT:6), checked by
`checkInScope` (GHCSTGLINT:583-589), and Core Lint fails an occurrence missing from its
environment (GHCCORELINT:3470-3477). Both run only behind a flag (GHCDEBUGFLAGS:1095-1096),
and GHC's `CoreToStg` has no skip outcome (`records/findings.md:165`). All are FD-16's pins
(`records/findings.md:161-166`). `lnth`'s clamp is CWE 129's shape and CWE 839's test
(`CVCWECSV:112`, `:675`). The gate's split, a probe that imports the code and a judge that
reads its output, is the tree's own form (§2). A grep of `records/findings.md` for
"out of scope", "checkInScope", "well-scoped", "closed term" and "scope check" matches
nothing beyond FD-16, so no pin states a scope lint that runs on every compile by default.

## 3. Change plan (ordered, commit-sized)

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]] (`docs/definitions/working-discipline.md:15-50`): build-new, test,
> promote, generations from the same blob until two consecutive agree, a non-empty check
> before every `cmp`, a stop at `C4`. A comment-only edit counts. Step 1 adds a walk and
> changes `lnth`, and lowers no closed def differently: the audit measured the read fix's
> compiler emitting the compiler blob `cmp` identical to base's, 2,023,800 B (design §7),
> and the check adds no instruction to what lowers. So the promotion should converge at
> `C1 == C2`, provided the promoted binary is the base's own fixpoint (step 0). A `C2 == C3`
> agreement from a base that is its own fixpoint would mean emission moved, which
> contradicts §2. Stop and report it with the sizes and the first differing char. If `C1`
> refuses to compile the blob, `C2` is empty, the non-empty check fails, and the refusal
> names the compiler's own open def: stop and report it.

### Step 0: the preconditions, the census and the baseline
- **Target:** none in the tree. Everything below is built in the scratchpad.
- **Check:**
  - No uncommitted edit by another session under `lib/` or `prog/` (§2's list at this run's ⚑ start; since 2026-11-18 the build runs in a worktree of HEAD, where this holds by construction and the main tree's hunks never enter the blob)
    start). The blob takes the tree whole. Until those land, stop and report, with nothing
    written.
  - `tools/test/run-tests.sh` carries no uncommitted line that is not this element's
    (`run_phase 46`, `:410`, at this run's start; ⚑ the worktree's own file, since 2026-11-18).
  - Phase 78 is still free: no `run_phase 78` in `run-tests.sh` and no SPEC claiming it. If
    it is taken, use the next free number and say so.
  - The promoted binary is the base's fixpoint: `B1` built from the base blob by
    `bin/chirality-bin`, `B2` built from the same blob by `B1`, each non-empty, and
    `cmp B1 B2` identical. §3's `C1 == C2` expectation and the census below both rest on
    it. Where `B1` and `B2` differ, the base itself first agrees at `B2 == B3`, step 1's
    promotion first agrees at `C2 == C3` for that reason alone, and the census compares
    `B2` against `chk` built by `B2`. The SPEC audit measured this on 2026-11-08 over the
    working tree, other sessions' edits included: `B1` 2,007,416 B, `B2 == B3`
    2,023,800 B; with step 1's edits `C1` 2,011,512 B, `C2 == C3` 2,027,896 B; and built by
    `B2`, `D1 == D2` 2,027,896 B, identical to `C2`. So step 1 leaves emission alone, and
    the binary in `bin/` was then not the tree's fixpoint. Record `B1`, `B2` and which case
    held.
  - `tools/test/closed-frame.sh`, `prog/gate-closed-frame.chiral`,
    `prog/e283-closed-frame-probe.prog` and `tools/test/samples/e283/` do not exist.
  - ⚑ Added 2026-11-18: the builds queued ahead of this one are `E322`, `E269`, `E271`,
    `E270`, `E266`, `E176` steps 1 and 2, `E315` b and c, and `E328`. Of these only `E315`
    edits a file this SPEC edits: `compile-back.chiral`'s `filter-erasable` (`:187-197`)
    and `first-nonlowering-op` with its helpers (`:285-333`), below the walk's insertion
    and above both entries, so `back-program`'s and `back-program-x`'s numbers move again
    and the step re-takes them. `E266` edits `prog/e259-region-buffer.prog`, whose
    `br-err` arm §2 cites at `:152`. `E322` changes `closconv`, whose output the census
    below reads. `E270` edits `compile-front.chiral`'s entry judgment and not
    `term->ncore`. `E269` and `E271` edit the kernel, `E176` the prelude's `str-sub`
    callers, `E328` neither entry. None claims Phase 78.
  - **The census** (design, *Needed and unrostered*). Copy `lib/` to a scratch tree, apply
    step 1's `lib/` edits to it, and build `chk` from `prog/compiler.prog` over it with the
    promoted binary. Build `chk-ms2` the same way with `tools/test/seal.sh:106`'s MS2 edit
    added. Then:
    - `chk` compiles the compiler blob, non-empty.
    - The byte census of `docs/elements/specs/E39-effect-row-SPEC.md:132-137`: every root
      `grep -rl '^(def compile-main' lib prog` finds, less symlinks, and the samples under
      `tools/test/samples/`, each cut once at the base commit and compiled by the promoted
      binary and by `chk`. Every root agrees on size, sha256 and refusal text. A root that
      `chk` refuses with `reads variable` is a front defect found: stop and report the root,
      the def, the index and the depth, with nothing written. The counts go in step 1's
      commit message.
    - `chk-ms2` compiles each of K1 to K7 under `tools/test/samples/e258/` and U1, a scratch
      copy of `k1_pure_caller.prog` whose `compile-main` answers 9 without calling `f`. K1,
      K3, K4, K5a and U1 are each refused with exit 1 and
      `lowering: <def> reads variable <i> past its frame of <d>` naming the def. Record each
      observation, K2, K6a and K7 included, in the scratchpad. If K2 or K7 is refused, or
      any of the five runs, the MS2 pin in step 1 changes to what was measured, with each
      row's cause. The SPEC audit measured this on 2026-11-08, `chk-ms2` built from the
      working tree with step 1's `lib/` edits as written below: K1
      `f reads variable 2 past its frame of 1`, K3 `k3 … 4 … 3`, K4 `k4 … 2 … 2`, K5a
      `k5 … 2 … 1` and U1 `f … 2 … 1`, each exit 1; K2 runs to 42 and K7 to 9, both
      green; K6a is refused at lowering (`k6 does not lower: body: Unit`), not by the check.
  - Save the `gate-check` baseline at the base commit.
- **Size:** 0 lines.

### Step 1: the check, the read, and Phase 60's pin
- **Targets and change:**
  - `lib/lowering/compile-back.chiral`:
    - The comment at `:90` becomes: erase failures come back as skip records
      (`filter-erasable`); `br-err` is the entries' refusals alone, each at `back-program`
      and `back-program-x`: the closedness check (`cfr-defs`) and the seam check
      (`seam-offender`, `E265`). ⚑ It read "the closedness check's alone" until 2026-11-18.
    - After `program-lits` (`:131`) and before `(data BR …)` (`:133`), the walk:
      ```
      ; E283: every def body that reaches lowering is closed. The walk counts a
      ; binder where lowering binds one: per nc-lam (strip-lams), per nc-let, and
      ; `nvars` per arm; a default binds none. It answers the first nc-var at or
      ; past its depth. The kernel refused any index outside its context at load
      ; (typing/kernel.chiral ctx-lookup), so an open body is a later pass's fault,
      ; and the compile stops on it, reached or not, before anything lowers.
      (data CfrAt () (cfr-at (ix I64) (depth I64)))
      (declare cfr-open      (-> I64 NCore (Maybe CfrAt)))
      (declare cfr-open-l    (-> I64 (List NCore) (Maybe CfrAt)))
      (declare cfr-open-arms (-> I64 (List NArm) (Maybe CfrAt)))
      (declare cfr-or        (-> (Maybe CfrAt) (Maybe CfrAt) (Maybe CfrAt)))
      (def cfr-or (lam (a b) (case a ((none) b) (_ a))))
      (def cfr-open (lam (d c)
        (case c
          ((nc-var i)          (case (<i i d) (true (none)) (false (some (cfr-at i d)))))
          ((nc-global n)       (none))
          ((nc-prim n)         (none))
          ((nc-lit-i v)        (none))
          ((nc-lit-s v)        (none))
          ((nc-ann e)          (cfr-open d e))
          ((nc-lam b)          (cfr-open (+ d 1) b))
          ((nc-con dn cn args) (cfr-open-l d args))
          ((nc-let q v b)      (cfr-or (cfr-open d v) (cfr-open (+ d 1) b)))
          ((nc-app f a)        (cfr-or (cfr-open d f) (cfr-open d a)))
          ((nc-case s as df)   (cfr-or (cfr-open d s) (cfr-or (cfr-open-arms d as)
                                 (case df ((none) (none)) ((some e) (cfr-open d e)))))))))
      (def cfr-open-l (lam (d cs) (case cs (nil (none)) ((cons x r) (cfr-or (cfr-open d x) (cfr-open-l d r))))))
      (def cfr-open-arms (lam (d as) (case as (nil (none)) ((cons a r) (case a ((narm cn nv b) (cfr-or (cfr-open (+ d nv) b) (cfr-open-arms d r))))))))
      (declare cfr-defs (-> (List NDef) (Maybe Str)))
      (def cfr-defs (lam (defs) (case defs (nil (none)) ((cons x r) (case x ((ndef nm p ret er b)
        (case (cfr-open 0 b)
          ((none) (cfr-defs r))
          ((some o) (case o ((cfr-at i k)
            (some (str-cat "lowering: " (str-cat nm (str-cat " reads variable "
              (str-cat (i64->str i) (str-cat " past its frame of " (i64->str k)))))))))))))))))
      ```
      The parentheses balance per form (counted in the scratchpad). The needles
      `(cfr-open (+ d nv) b)` (M4), `(cfr-open d v) (cfr-open (+ d 1) b)` (M5) and
      `((some e) (cfr-open d e))` (M6) each occur once in the file.
    - `back-program` (`:341-351`) becomes the following, the seam case of `:343-351`
      unchanged inside the check's `none` arm. ⚑ Until 2026-11-18 this block wrapped a bare
      `lower-defs` call, the body before `E265` added the seam case:
      ```
      (def back-program (-> (List NDef) (List NData) (List NPrim) (List SkRec) BR)
        (lam (defs ndatas nprims dsk)
          (case (cfr-defs defs) ((some m) (br-err m))
            ((none)
          ; E265: an extern the program declares, lowered by a hand routine, that meets
          ; a transparent type is refused. prim-table's rows are the compiler's own,
          ; stated over its carriers, and no source names one.
          (case (seam-offender (nprims->table nprims) (ndatas->ddatas ndatas))
            ((some m) (br-err (seam-refusal m)))
            (none
          (lower-defs (program-lits defs)
                      (app-ts (nprims->table nprims) prim-table)
                      (def-sigs defs) (ndatas->ddatas ndatas) defs nil dsk)))))))
      ```
      The needle `(case (cfr-defs defs) ((some m) (br-err m))` (M2) occurs once.
    - `back-program-x`: after `(def back-program-x (lam (defs ndatas nprims dsk)` (`:433`),
      two lines, `  (case (cfr-defs defs) ((some m) (pair (br-err m) nil))` and `    ((none)`.
      Lines `:434` to `:449` are byte-identical, the seam case at `:438-441` among them, and
      `:450` gains two closing parentheses (⚑ `:427`, `:428` to `:439` and `:440` until
      2026-11-18).
      The needle `(case (cfr-defs defs) ((some m) (pair (br-err m) nil))` (M1) occurs once.
      If the empty `fails` list needs its type, write it `(the (List (Pair Str (Pair I64 Str))) nil)`.
    - The comment above `back-program` (`:334-340`) gains one line: the entry refuses an
      open def body before it lowers anything (E283).
  - `lib/lowering/upper/lower.chiral:154`, `lnth`, with two comment lines above it:
    ```
    ; E283: a position below zero is an index past the frame's end (env-get), and it
    ; reads nothing. It clamped onto the outermost binder before (PRB-141).
    (def lnth (lam (A xs i) (case (<i i 0) (true (none)) (false (case xs (nil (none)) ((cons h t) (case (=i i 0) (true (some h)) (false (lnth A t (- i 1))))))))))
    ```
    The needles `(case (<i i 0) (true (none))` (M3) and `(case (=i i 0) (true (some h))`
    (M7) each occur once in the file.
  - `prog/gate-seal.chiral`, `E258`'s judge (Phase 60). This edits another element's gate,
    and the step re-runs Phase 60 under the candidate (the check below):
    - `:270`: `"K3 K4 K6a "` becomes `"K1 K3 K4 K5a K6a "`, or step 0's measured set.
    - `:253-254`: the lead line gains that MS2's pin moved under E283, measured on its
      candidate with the date.
    - `:260-264`, the MS2 note, becomes:
      ```
      ;   MS2  K1 K3 K4 K5a K6a since E283. The unshifted index reaches past each
      ;        def's frame, and lowering's closedness check refuses the def before
      ;        anything lowers: `lowering: <def> reads variable <i> past its frame
      ;        of <d>` (compile-back's cfr-defs). Before E283 K1 and K5a ran to
      ;        their values on lnth's clamp, K3 read 30 and K4 died on signal 11
      ;        (PRB-141). K6a is refused at lowering, as before.
      ```
- **Why the pin rides with the promotion:** after step 1, Phase 60's MS2 compiler carries the
  check, so K1 and K5a turn red and the pinned set `"K3 K4 K6a "` no longer matches.
- **Check:** promotion, `C1 == C2`, each artifact non-empty before its `cmp`. `cmp` the new
  `C1` against step 0's `chk`. They come from the same blob and the same builder, so if they
  are identical step 0's census stands for this step. If they differ, re-run the census on
  `C1`. Under the candidate (`CHIRALITY_COMPILE`):
  - Phase 60 green with MS2 at the new pin. If the first run's set differs from step 0's
    measurement, report each row's cause before pinning.
  - Phases 25, 26, 27, 28, 46, 57 and 61 green with every mutant's red set unchanged, ⚑ and
    Phases 114 and 122 once `E315` and `E322` have landed; Phase 46 only if registered. A
    moved set means a mutant there produces an open body that was skipped or clamped
    before. Stop and report the mutant, the row and the refusal line. The re-pin, with
    its cause beside it, is the session's to dispatch.
  - Phase 2 green, since `run-src` reaches `back-program-x`.
  - Every other phase as the step 0 baseline.
- **Size:** M. Compiler source about 49 lines in 2 files: `compile-back` about 46 (the walk
  36, six of them comment, `back-program` 2 added and 1 changed (⚑ 3 changed and 1 added before `E265`), `back-program-x` 2 added
  and 1 changed, comments 3);
  `lower.chiral` 1 changed and 2 of comment. `gate-seal.chiral` 8. Commit 1.

### Step 2: Phase 78
- **Targets:**
  - `prog/e283-closed-frame-probe.prog`, new, about 80 lines: a root importing
    `prelude/prelude`, `lowering/compile-back` and `ports/stdio`, in the form of
    `prog/e259-region-buffer.prog`. Its `compile-main` builds §4's `NDef` lists and `LCore`
    bodies in process, calls `back-program-x`, `back-program`, `cfr-defs` and `compile-fn`
    as §4's table says, prints one line per row, `==E283== <row> <observation>`, and
    answers 0. It reads no stdin. The observations:
    - through `back-program-x` or `back-program`: `err <msg>` on `br-err`, or
      `ok skipped:<names>` on `br-ok`, with the skip records' `skrec-name`s joined by single
      spaces;
    - through `cfr-defs`: `closed` on `none`, or `open <msg>` on `some`;
    - through `compile-fn`: `ok` on `le-ok`, or `skip <reason>` on `le-skip`.
  - `prog/gate-closed-frame.chiral`, new, about 120 lines: a raw entry module on
    `lib/evidence/gate-judge.chiral` in the form of `prog/gate-seal.chiral`, entry
    `gate-closed-frame-main`, with §4's rows and mutants in its header. Its import closure is
    `gate-seal.chiral`'s (`:47-53`) and holds none of `lowering/`
    (`records/author-calls.md:545`). It reads the lines `cc <path>`, `tmp <dir>`,
    `probe <label> <blob>` and `mut <label> <base-src> <mut-src>`. It compiles each probe
    blob with `cc` as a child (`gsl-compile`'s form, `:94-97`), runs the ELF through
    `gj-run`, and reads the `==E283==` lines from stdout.
  - `tools/test/closed-frame.sh`, new, about 70 lines: the front end, in the form of
    `tools/test/seal.sh`, with its `edit` (one match in one line, file changed), `blob` and
    `judge_build`. It resolves the probe over `lib/` as `probe base`. For each of M1 to M7 it
    copies `lib/` to a scratch tree, applies the edit, resolves the probe over that tree as
    `probe M<n>`, and writes the `mut` line with the edited module's base and mutated copies.
    A refused edit hands in the base source as the mutant's, and the judge reads that red.
    No compiler is built.
  - `tools/test/run-tests.sh`, after the last phase line:
    `run_phase 78 "every def body closed before it lowers, no read past the frame (E283)" closed-frame.sh`.
    `registration.sh` reads the new script, judge and probe. If its reach census moves,
    record the move with `--record`.
- **Check:** Phase 78 green with M0 to M7 pinned. Registration witness green. Every other
  phase as after step 1. No compiler source changes, so there is no promotion. Record the
  phase's wall time in the commit message: eight probe builds, each a blob holding
  compile-back's closure. The phase itself is unmeasured. A bound: the SPEC audit's
  scratch compiler builds, each the whole 1,032,445 B compiler blob, which holds that
  closure, took 2.1 s wall here on 2026-11-08, so the eight builds should stay under
  about 20 s.
- **Size:** M. About 270 lines over three new files. Commit 2.

### Step 3: the tree reads the change
- **Targets:** `docs/elements/ledger.md:536` to `built`, naming Phase 78, with its check
  rewritten to §4's rows and mutants, the probe split in place of the in-process judge, and
  `C1 == C2` with the sizes. `docs/elements/catalog.md:714` is unchanged, since its text
  holds. The roster row `lowering-and-emit/LE37` (`docs/arcs/lowering-and-emit-arc.md:671`)
  to `built`. PRB-141's `state:` and `evidence:` lines (`records/lenses/problems.md:1977`,
  `:1983`) are edited in place with no line added: the state per the problems lens's closed
  set, and the evidence adds `lib/lowering/compile-back.chiral`'s `cfr-defs`, Phase 78 and
  Phase 60's MS2 pin. Its measured line already says K1 and K5a run to their values by luck
  (`:1982`), so audit residue R1 is met and that line is not edited. A row is appended at the
  end of `records/lowering-and-emit.md` with the promotion's sizes, step 0's census counts,
  `chk-ms2`'s observations and the seven mutants' red sets.
- **Size:** S, docs only. Commit 3.

**Totals:** four steps, three commits, one promotion, at step 1. Compiler source is about 49
lines over 2 files, against design §6's estimate of about 31. The difference is the walk's
eleven arms against `clits-nc`'s thirteen lines, the walk's six comment lines and the three
other comments. The gate is about 270
lines against §6's 90, and the difference is the probe split and the five added mutants.

## 4. Conformance gate

- **Baseline:** the `gate-check` baseline saved at step 0. Phase 60 green with MS2 pinned
  `"K3 K4 K6a "`. The probe, judge and front end absent. On the promoted binary, MS2's
  compiler runs K3 to 30 and K4 to signal 11 (design §2, §7).
- **Expected:** Phase 78 green on one line, every row `ok`, every mutant's red set as
  pinned. Phase 60 green with MS2 at `"K1 K3 K4 K5a K6a "`. Every other phase as the baseline.
- **Named phase:** 78,
  `run_phase 78 "every def body closed before it lowers, no read past the frame (E283)" closed-frame.sh`.
- **Form:** every verdict is a row of `prog/gate-closed-frame.chiral`, built by `judge_build`
  with the promoted binary and run as the front end's last command
  (`records/author-calls.md:546`). The judge compiles each probe with the compiler under
  test, the candidate when `CHIRALITY_COMPILE` names one. Each row's observation must equal
  its `want` exactly. `F(i, d)` below is `lowering: f reads variable <i> past its frame of <d>`.

The probe's defs. Every `f` has `params` `(cons (nt-i64) nil)`, `ret` `(nt-i64)` and `erased`
`nil`. `MC` is `compile-main` with body `(nc-lam (nc-app (nc-global "f") (nc-lit-i 7)))` and
`MA` is `compile-main` with body `(nc-lam (nc-lit-i 9))`, each at the same signature. Neither
reads a variable, so no mutant can name it first. `ce` is `(cenv prim-table nil nil nil)`.

| row | call | input | want |
|---|---|---|---|
| R1 | `back-program-x` | `MC`, `f` = `(nc-lam (nc-var 1))` | `err ` + `F(1, 1)` |
| R2 | `back-program-x` | `MA`, the same `f`, unreached | `err ` + `F(1, 1)` |
| C1 | `back-program-x` | `MC`, `f` = `(nc-lam (nc-var 0))` | `ok skipped:` |
| R4 | `back-program` | `MA`, `f` = `(nc-lam (nc-var 1))` | `err ` + `F(1, 1)` |
| B1 | `cfr-defs` | `f` = `(nc-lam (nc-let 1 (nc-lit-i 3) (nc-var 1)))`, the parameter read past the let | `closed` |
| B2 | `cfr-defs` | `f` = `(nc-lam (nc-let 1 (nc-lit-i 3) (nc-var 2)))` | `open ` + `F(2, 2)` |
| B3 | `cfr-defs` | `f` = `(nc-lam (nc-case (nc-var 0) (cons (narm "pair" 2 (nc-var 2)) nil) (none)))`, the parameter read past two fields | `closed` |
| B4 | `cfr-defs` | B3 with `(nc-var 3)` | `open ` + `F(3, 3)` |
| B5 | `cfr-defs` | `f` = `(nc-lam (nc-case (nc-var 0) nil (some (nc-var 1))))`, a default binds nothing | `open ` + `F(1, 1)` |
| R3 | `compile-fn` | `ce "g" (lc-lam (lc-var 1)) (cons (tt-i64) nil) nil (tt-i64)` | `skip unbound var` |
| R5 | `compile-fn` | `ce "h" (lc-lam (lc-lam (lc-var 1))) (cons (tt-i64) nil) (cons 5 nil) (tt-i64)`: position 1 is neither erased nor a parameter, so `build-binders`' arm at `:463` (⚑ `:457` until 2026-11-18) builds a frame of one under two lambdas | `skip unbound var` |
| C2 | `compile-fn` | `ce "g" (lc-lam (lc-var 0)) (cons (tt-i64) nil) nil (tt-i64)` | `ok` |

R1, R2 and C1 are the design's R1, R2 and C1, and R3 and C2 its R3 and C2. R4 is audit
residue R2. B1 to B5 assert each binder form. R5 shows that `:463`'s short frame is held by the
read as a skip and not a `br-err`, the limit §5 states. R3 and R5 build frames the walk never
sees, since `compile-fn` is called directly, so they stand for a frame lowering builds wrong.
If the base run's C1 reads anything but `ok skipped:` (a probe def that does not lower with
empty `ndatas`), the step stops and reports the observation before any pin. ⚑ Measured 2026-11-18: the probe resolved over `b3b5770b`'s `lib/` with step 1's edits, compiled by `b86dbacf` and run, prints all twelve rows at their wants, C1 `ok skipped:` among them; no mutant and no judge ran.

**The mutants.** Each is a literal patch to one module of a scratch `lib/`, refused unless its
needle occurs once and the file changed. The probe is resolved over that `lib/` and compiled by
the compiler under test (§2). The judge asserts each mutant's source differs from the base,
checks M0, and pins each mutant's whole red set. The first green run records each set. A set
that differs from the prediction below is reported with each row's cause before it is pinned.
A mutant whose red set is empty fails the phase.

| mutant | module | patch | predicted red set |
|---|---|---|---|
| M0 | none | the seven labels are each handed in once, in order (`prog/gate-seal.chiral:332-337`'s form) | none |
| M1 | `lowering/compile-back.chiral` | `(case (cfr-defs defs) ((some m) (pair (br-err m) nil))` becomes `(case (cfr-defs nil) ((some m) (pair (br-err m) nil))`: the check's call gone from `back-program-x` | R1, R2: `f` lowers to the read's skip, and the entry answers `br-ok` |
| M2 | `lowering/compile-back.chiral` | `(case (cfr-defs defs) ((some m) (br-err m))` becomes `(case (cfr-defs nil) ((some m) (br-err m))`: the check's call gone from `back-program` | R4 |
| M3 | `lowering/upper/lower.chiral` | `(case (<i i 0) (true (none))` becomes `(case (<i i 0) (true (lnth A xs 0))`: the clamp restored | R3, R5: each reads the outermost binder and answers `ok`. R1, R2 and R4 hold, since the check fires first |
| M4 | `lowering/compile-back.chiral` | `(cfr-open (+ d nv) b)` becomes `(cfr-open d b)`: an arm counts no binder | B3 (`F(2, 1)`), B4 (`F(3, 1)`) |
| M5 | `lowering/compile-back.chiral` | `(cfr-open d v) (cfr-open (+ d 1) b)` becomes `(cfr-open d v) (cfr-open d b)`: a let counts no binder | B1 (`F(1, 1)`), B2 (`F(2, 1)`) |
| M6 | `lowering/compile-back.chiral` | `((some e) (cfr-open d e))` becomes `((some e) (cfr-open (+ d 1) e))`: a default counts a binder | B5 (`closed`) |
| M7 | `lowering/upper/lower.chiral` | `(case (=i i 0) (true (some h))` becomes `(case (=i i 0) (true (none))`: the read refuses at zero too | C2 (`skip unbound var`), C1 (`f` skipped and `compile-main` pruned behind it) |

- **Phase 60's MS2:** not a Phase 78 row. It is the whole-compiler witness that the check
  fires at the shipping entry on a real front defect, and step 0's `chk-ms2` observations
  record the refusal line for each fixture and for U1.
- **Done when:** the promotion converges at `C1 == C2`; step 0's census found no open body
  and every root agrees; Phase 78 is green with M0 to M7 pinned and each red set as
  predicted or reported; Phase 60 is green with MS2 at its new pin; Phases 25 to 28, 46,
  57 and 61 hold their red sets (⚑ with 114 and 122 once landed, 46 only if registered); the registration witness is green; and the suite otherwise
  matches the step 0 baseline.

## 5. Residue and links

- **Deliberately unbuilt:**
  - An index inside the frame on the wrong binder (K3's `c`): `lowering-and-emit/LE20`
    (`E169`), design question 4.
  - The read's skip labelled `sk-extern`: `lowering-and-emit/LE7` (`E97`), design question 5.
  - Frames lowering builds short itself stay skips (audit residue R3). There are two:
    `build-binders`' arm at `lower.chiral:463` (⚑ `:457` until 2026-11-18), reached by an `erased` list naming a position
    past `total` or naming one twice, which R5 pins; and `append-binders` (`:208`), which
    stops at the shorter of an arm's `nvars` and its constructor's fields, reached by no
    row. The read refuses both. The def is dropped onto the skip list, which Shape A was
    rejected for. Making either fatal is Shape B's price (design §7, *The call, tested*).
    No roster row owns it, and `lowering-and-emit/LE37`'s revisit takes it if a producer
    appears.
  - A negative `nc-var` index passes the walk and is refused by the read as a skip (§2). No
    pass produces one and the kernel refuses one at load. The same revisit takes it.
  - Whether the kernel holds an arm's `nvars` to its constructor's arity is not read here.
    If it does, `:208`'s case is unreachable from a loaded program.
- **Follow-on:** `lowering-and-emit/LE20` (`E169`) compares the upper term's value with the
  lowered tal's, which is what catches K3's in-frame case. The session's repoints of PRB-141
  beyond step 3's two lines, and of `records/memory-discipline.md` MD-11's finding 2, stay
  the session's.
- **Related:** [[arcs/lowering-and-emit-arc]], [[arcs/parts/lowering-and-emit-LE37]],
  `E97`, `E169`, `E258`, `E272`, `records/lenses/problems.md` PRB-141,
  `records/memory-discipline.md` MD-11, [[records/findings]] FD-16.

## 6. SPEC audit, 2026-11-08

Read against the bundle (`tools/pack/pack.py E283 --audit spec`) and the working tree, with
other lanes' uncommitted hunks; none touches a file this SPEC edits. No phase or lint ran.
Scratch builds ran in the session scratchpad: `chk-ms2`, and `B1` to `B3`, `C1` to `C3`,
`D1` and `D2` from `bin/chirality-bin` over copies of `lib/`.

**Verdict: PASS.** No author-tier FLAG.

| # | check | finding |
|---|---|---|
| 1 | Citation truth | every code citation opened and holds: `clits-nc` `:103-118` over eleven constructors (`lowspec.chiral:38-50`), `program-lits` `:131`, `BR` `:133`, `back-program` `:341-345`, `back-program-x` `:427-440`, `compile-all.chiral:41`, `lnth` `:154`, `env-get` `:198`, the read `:286`, `append-binders` `:208`, `tail-branches` `:410-421`, `build-binders` `:447-460` with the short-frame arm at `:457`, the MS2 pin `gate-seal.chiral:270` and its note `:260-264`, `seal.sh:50-58` and `:106`, Phase 57's needles `closure-dispatch.sh:149-152`, `records/author-calls.md:545`, `:546`, `:549`, PRB-141 `:1977`, `:1982`, `:1983`. FIXes: the back entry's comment `:335-340` to `:334-340`; the §2 phase row brought current (`E279` claims 77, `E284` 79, `E282` none); step 0's free-number test read `run_phase 77`, now `run_phase 78` |
| 2 | Code-forces honesty | each target was opened. The probe split follows `:545` and `:546`: the judge's closure is `gate-seal.chiral`'s, no `lowering/` module, and every in-process call sits in `prog/e283-closed-frame-probe.prog`, resolved as one flat blob (`bin/chirality-resolve.sh:11`). FIX: the MS2 pin is now named as a change to `E258`'s gate in §1 and step 1, which already re-runs Phase 60 |
| 3 | Plan sizing | each step is one commit. Step 1 is the right grain: the pin must land with the promotion or Phase 60 reddens, and the read fix rides with the check (design question 3). Step 1 carries the build rule. `C1 == C2` holds when the base is its own fixpoint, measured: built from `B2`, step 1 gives `D1 == D2`, 2,027,896 B, identical to `C2`. FIX: the promoted binary was not the working tree's fixpoint today (`B1` 2,007,416 B, `B2 == B3` 2,023,800 B), so the base-fixpoint test goes into step 0 with the `C2 == C3` reading it implies, and the stop rule is keyed on it. FIX: the walk is 36 lines, not 31; sizes re-added to about 49 |
| 4 | Gate soundness | every mutant is a one-line needle that occurs once in the edited text (counted over a scratch `lib/` carrying step 1, as were every existing gate needle on `compile-back` and `upper/lower`, still one line each). Red sets derive from the code: M1 {R1, R2}, M2 {R4}, the `back-program` call, M3 {R3, R5} (env of one, index 1, position -1), M4 {B3, B4}, M5 {B1, B2}, M6 {B5}, M7 {C1, C2}; M0 the labels. R5 pins `:457`'s frame as a skip with the reason in §4 and §5. MS2 under the check, measured on `chk-ms2`: K1, K3, K4, K5a and U1 refused with the line naming the def, K2 and K7 green, K6a refused at lowering; FIX, recorded at step 0 and the note's K6a clause made exact. FIX: the phase's cost, unmeasured, now carries a bound, 2.1 s per whole-compiler build here |
| 5 | Residue | every `E#` named is minted (`E97`, `E169`, `E258`, `E272`). Prior art is §2's FD-16 pins and the stated empty queries; this audit ran none further |

**Not verified here.** Step 0's byte census over every root; the probe and judge, which do
not exist yet, so no row or mutant ran; the phase's wall time; whether the kernel holds an
arm's `nvars` to its constructor's arity (§5).
