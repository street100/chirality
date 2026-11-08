---
element: E287
slug: comparison-stops-at-first-failure
title: **A comparison stops at its first failure**
design: arcs/parts/checker-core-CK44.md
status: audited
updated: 2026-11-08
---

# E287 SPEC: **A comparison stops at its first failure**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/checker-core-CK44.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Read at `HEAD` `4791486a`. `lib/typing/kernel.chiral` last changed at `45e285fd` (`E275` step 1)
and `lib/typing/effect-row.chiral` at `5fb30345`, both unchanged through `0a4f6785`, and neither carries an uncommitted hunk in the
shared tree (`git status --short lib/typing/` prints nothing). Every kernel line below is cited at
`4791486a`, four past the design's numbers, since `E275` inserted above the sites. Probes in the
session scratchpad `e287s/`, over a `git archive` of `HEAD`'s `bin`, `lib` and `prog`; *Probes*
at the end of §2 lists them.

## 1. Deliverable

- **After this runs:** every step of `conv-struct`, `conv-neut`, `vent-eq`, `conv-spine`,
  `subtype`, `regions-held` and `ents-hold-st` in `lib/typing/kernel.chiral`, and of `row-le` and
  `row-eq` in `lib/typing/effect-row.chiral`, that can evaluate a type, open a closure or reach a
  case arm runs as a `case` on the steps before it, and the three order sites test the
  first-order constraint first, so a comparison that has failed returns `false` having evaluated
  nothing further. Phase 86 witnesses each site in a process of its own.
- **Chosen shape:** Shape A, a nested `case` at each site
  (`docs/arcs/parts/checker-core-CK44.md:211-215`), the form `E278` writes for `head-eq`.
- **Sites carried in past the design's 21.** The two `(qeq m m2)` levels `E260` adds to the Pi
  arms (`docs/elements/specs/E260-closure-linear-SPEC.md:268-270`), here sites 22 and 23, and
  `E278`'s scrutinee step in `head-eq` (`docs/elements/specs/E278-stuck-case-own-neutral-unresolved-SPEC.md:348`),
  site 24, which the design gives this gate a row and a mutant (`checker-core-CK44.md:223`).
- **Non-goals:**
  - The refusal's quote, which evaluates every closure of both types after the comparison
    failed: `E289` (`checker-core/CK49`, `docs/arcs/checker-core-arc.md:667`).
  - A short-circuiting `and` in the language (Shape B), owed by no row (`checker-core-CK44.md:224`).
  - `refine.chiral`'s first-order tests, `ub-at`'s walks and every other first-order `and` and
    `or` in the two files (`checker-core-CK44.md:80-83`), which stay strict.
  - Any verdict. Each rewrite keeps the result wherever both sides terminate
    (`checker-core-CK44.md:336-341`), and no typed source reaches a divergent comparison once
    `E7` landed (`df2fb833`), so no root's check record moves.

## 2. What the code forces

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| sites 1 to 3, `conv-struct`'s Pi arm, `kernel.chiral:783-790` | nested cases, the arm growing by about four lines | the arm is eight lines of three nested `and`s. Phase 58's ME pins the whole line `                          (and (qeq q q2)` with `edit_line` (`tools/test/effect-row.sh:143`), which today matches `subtype`'s line only, since this one ends in `; quantity part of =` | constrains: the rewrite keeps that comment on the `qeq` line so `subtype`'s bare line stays the only whole-line match. Each scrutinee is written on one line so a one-line needle can widen it (§4) |
| sites 4, 5 and 6, `kernel.chiral:798`, `:801` | a `case` on `str-eq dn dn2` | `(case (str-eq dn dn2)` occurs 4 times in the rewritten file: these two and twice in `con-with-targs`, the text `E291` moves (`docs/elements/specs/E291-constructors-argument-count-compared-before-SPEC.md:181`) | constrains: both sites are written on one line with their arms, so each needle carries the arm text and matches once whatever `E291` does |
| site 7, `conv-neut`, `kernel.chiral:820` | `E278` rewrites the line and keeps the `and` | `E278` step 1 writes `      ((v-ne h2 sp2) (and (head-eq lvl h h2) (conv-spine lvl sp sp2)))` (`E278` SPEC `:379`); Phase 58's MH needle is the `v-row` line under it (`effect-row.sh:148`) | constrains: this element follows `E278` and rewrites `E278`'s text; MH's line is untouched |
| site 8, `vent-eq`'s outer step, `kernel.chiral:834` | a must site with a witness row | `EKind` has one constructor (`effect-row.chiral:20`) and `ekind-eq` answers `true` on it (`:21-22`), so the left side cannot fail and no value reaches the right side through a failed left. A mutant reverting site 8 has an empty red set, and Phase 86 fails a mutant whose red set is empty. A second constructor makes `ekind-eq` non-exhaustive and the witness refuses to load (`load: non-exhaustive case`, audit probe A2), but the element that adds it must extend `ekind-eq` to build at all, and after that the witness loads and nothing names site 8 | constrains: site 8 is rewritten so the step reads in the one form, and carries no site row and no site mutant. Row K8 reads `EKind`'s constructor count off `effect-row.chiral` and reddens at any count but 1, its text naming `S8` and `MS8` as owed; mutant MK8 adds a constructor to the declaration and reddens K8 (§4, §5) |
| sites 9, 10, `kernel.chiral:834`, `:860` | agree | `vent-eq` and `conv-spine` are top-level defs a witness can call (probe w, below) | agrees |
| sites 11 to 13, `subtype`'s Pi arm, `kernel.chiral:922-929` | as sites 1 to 3 | the same shape over `row-vle` and `subtype`; ME's whole-line needle is this arm's first line | constrains: the first line becomes `                          (case (qeq q q2)`, bare, and ME is re-pinned to it by whole line (§3 step 1) |
| sites 14, 15, `kernel.chiral:1008-1009`, `:1017` | agree | `regions-held` takes a `Ctx` and an environment and `ents-hold-st` a list of `REnt`, so a witness builds both directly; `st-arg-is` evaluates an entry's argument term with `eval-term` (`:1010-1011`) | agrees |
| sites 16 to 18, `kernel.chiral:804`, `:918`, `:936` | the first-order test first | `c-eq`, `entails` and `c-is-top` are total over `Constraint` (`lib/typing/refine.chiral:13-18`) | agrees |
| sites 19 to 21, `effect-row.chiral:60`, `:73` | agree | Phase 58's MA pins the whole of `:60` (`effect-row.sh:137-138`) and wraps it in `(or yt …)` | constrains: MA is re-pinned to the inner `true` arm, `(true (or yt (case (set-sub E eqe xe ye) …)))`, which answers `yt ∨ (¬xt ∧ sets)` as MA does today (§3 step 1) |
| sites 22, 23, `E260`'s `(qeq m m2)` | `E260`'s step, re-taken with the Pi arms (`checker-core-CK44.md:221`) | `E260` step 2 writes them "so each needle of §4's M4 and M5 occurs once in the file" (`E260` SPEC `:268-270`) and does not fix their form; M4 and M5 remove them (`:480-481`) | constrains: this element replaces each Pi arm's body whole, whatever nesting `E260` gave its five steps, and writes the multiplicity step as its own `case` level directly inside the `qeq q q2` level, each line ending in its own comment so M4 and M5 stay unique, and re-pins M4 and M5 (§3 step 1). `qeq` is first-order and total, so the order of the two quantity steps moves no verdict |
| site 24, `E278`'s `head-eq` | one row and one mutant once `E278` lands | `E278`'s scrutinee step is `(case (conv lvl s s2)`, its MC3 needle (`E278` SPEC `:630`); `n-kcase` carries `(scrut Value) (env (List Value)) (arms (List KArm)) (dflt (Maybe Term))` (`:293`) | agrees: MS24 widens MC3's needle in a scratch `lib/` of its own, and this element edits nothing in `head-eq` |
| the witness | a native phase on `E276`'s Phase 73 template, a process per row | `bin/chirality compile` refuses a call through a function held in a list (`extern does not lower: higher-order application`, probe w0), and `c-top` is taken by the linked runtime (`duplicate label`, w0) | constrains: one witness ELF per variant, the row named on stdin and dispatched by a nest of `case` over `str-eq`; the helper is `cn-top` |
| the gate's memory | a reverted row ends by the deadline or the arena (`checker-core-CK44.md:376-379`) | a divergent row grows past 600 MB in 0.9 to 1.5 s (probe w2), and the suite runs under `tools/contain/contain.sh`'s 2048 MB cap (`contain.sh:24-26`) | constrains: a row's deadline is 1 s, against 7 to 17 ms for a row that returns (w4) |
| the phase number | | registered: 81 the highest (`tools/test/run-tests.sh:417` at `HEAD`); claimed: 85 by `E291` (`E291` SPEC `:62-64`); `grep -rE '(Phase\|run_phase) (8[6-9]\|9[0-9])'` over `docs`, `records`, `tools`, `prog` and `.planning` finds nothing | constrains: Phase 86 |

- **Constraints carried into §3:** the build order of §3; every target re-taken by text at step 0;
  one-line scrutinees; comments that keep ME, M4 and M5 unique; MA, ME, M4 and M5 re-pinned in the
  build commit; site 8 rewritten with no site row, row K8 reporting when one is owed; one witness ELF per variant with the row on stdin;
  a 1 s row deadline; Phase 86.
- **Refusals:** none.

### Prior art

`records/findings.md` FD-14 (`:142-150`) is the one pinned row near this fork: a checker in an
error monad stops at its first `Error` by construction (COMPCERTERR:56). Queries over
`records/findings.md` at `4791486a` for `andalso`, `isDefEq`, `short-circuit`, `conversion check`
and `definitional equality` match FD-14 alone. How Rocq's, Lean 4's and Agda's conversion checkers
order their steps, and how SML's `andalso` and Scheme's `and` are specified as derived forms, stays
unpinned: owed research, the `research` run the design names (`checker-core-CK44.md:274`). MO35
holds the conversion order; the derived forms ride the same owed run. Nothing here leans on it; the tree settles the form (`checker-core-CK44.md:211-215`).

### Probes

`HEAD` `4791486a`'s `bin/chirality-bin` (sha256 `c529ea96…`, 2,044,280 B), with `bin`, `lib` and
`prog` from `git archive HEAD` under `e287s/tree/`. `e287s/after/` holds the same `lib/` with the
rewrite of §3 applied by exact text (`e287s/scripts/rewrite.py`, every old text matching once).
Each run sits under a 600 MB resident-size watcher; nothing compiled the compiler.

| # | what | result |
|---|---|---|
| b | parenthesis depth per top-level form over the rewritten `kernel.chiral` and `effect-row.chiral` | 0 at every `(def`, 0 at the end of each file |
| w0 | a first witness with its rows in a list of `(-> I64 Bool)` | `duplicate label … c-top`, then `higher-order application` |
| w | §4's witness, `bin/chirality check` over the rewritten `lib/` | `OK` |
| w1 | the witness compiled over the rewritten `lib/`, each of the 21 rows run | every row exit 0; an unknown label exit 3 |
| w2 | the witness compiled over `HEAD`'s `lib/`, each row run | C exit 0; S1 to S7 and S9 to S21 each killed by the watcher at 615 to 662 MB, 0.9 to 1.5 s |
| w3 | each of MS1 to MS7, MS9 to MS21, MK, MA and ME applied by its needle to the rewritten `lib/` (`e287s/scripts/muts.tsv`, `mut.py`), the witness compiled over it, every row run | every needle matched once; MSk red on Sk alone, killed; MK red on C alone, exit 1; MA and ME red on no row (they are Phase 58's) |
| w4 | the witness compiled over the rewritten `lib/`, timed | compile 0.77 s; row S3 17 ms, row C 7 ms |

Rows S22 to S24 and the five-field `v-pi` read texts `E260` and `E278` have not landed; they were
not run, and step 0 runs them first.

## 3. Change plan (ordered, commit-sized)

**The order.** Every element below builds on `lib/typing/kernel.chiral` in series, one binary at a
time, and re-takes its targets by text at its step 0. This element needs `E278` and `E260` built,
since it rewrites their texts (sites 7, 22, 23) and witnesses `E278`'s step (site 24); it is
queued last on the kernel.

| element | state at `4791486a` | touches a text this element edits or pins | what this element re-takes after it |
|---|---|---|---|
| `E7` | built, `df2fb833` | no | nothing |
| `E275` | built, `45e285fd` | no | nothing |
| `E276` | building in a worktree | no: `kernel.chiral:531`, six declares after `:543`, `infer-let3`, edits past `:1447`; `tools/test/arity.sh` (`E291` SPEC `:66`) | every site line below plus 11 |
| `E277` | audited SPEC | no: `infer-app2`, a walk calling `ub-at`; its MK8 needle `(case (row-vle lvl amb seat-none)` (`E277` SPEC `:693`) differs from MS12's | the line shift |
| `E278` with `E279` | audited SPECs | `E278`: site 7's line, `head-eq`'s declare, `n-kcase`, MC3 | site 7 as `E278` writes it; MS7's needle `(case (head-eq lvl h h2)`; site 24's text |
| `E286` | audited SPEC | no: `check-against`, `check-case`, `check-let` | the line shift |
| `E291` | SPEC draft, Phase 85 | no: `con-with-targs`, whose `(case (str-eq dn dn2)` lines §2 keeps clear of every needle | the line shift |
| `E261`, `E269`, `E270`, `E271` | audited SPECs | no (`E270`'s `entry-dom-ok` sits in `lib/lowering/compile-front.chiral`) | the line shift |
| `E260` | audited SPEC | sites 1 and 11, the `v-pi` arity, M4 and M5 in `tools/test/closure-linear.sh` | both Pi arms whole, their `(qeq m m2)` text, M4 and M5's needles, `Value`'s `v-pi` line |
| `E289`, `E290` | minted, no SPEC | no, by their designs (`subsume`'s quotes and `quote-neut`; `solve-slots`) | the line shift, if either lands first |

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]]: build-new, test, promote, generations from the same blob until two
> consecutive agree, a non-empty check before every `cmp`, `(ulimit -s unlimited; …)` on every
> build, a stop at `C4`. A comment-only edit counts. Step 1 touches no emission, so the first
> agreement should be `C1 == C2`; a `C2 == C3` agreement is correct and is reported with sizes and
> the first differing char. Promote only on a green gate.

**Where the build happens.** In a detached worktree of `HEAD` in the session scratchpad, `W`
(`git -C /workspace/chirality worktree add --detach "$W" HEAD`), as `E275` builds
(`docs/elements/specs/E275-bitwise-transfer-functions-over-refinement-SPEC.md:105-114`). Every
edit, generation, gate run and suite run happens under `W`; the land copies exactly step 1's paths
into the shared tree and commits by pathspec.

**The check census**, used at step 1. Every root holding `^(def compile-main` under `lib/`,
`prog/` and `tools/test/samples/` of `W`, less symlinks, through `bin/chirality check` under the
base binary and again under the candidate (`CHIRALITY_COMPILE`); a root's record is its exit and
first diagnostic line. Predicted movers: none, since every rewrite keeps the result wherever both
sides terminate and no root diverges after `E7`. Any mover stops the build and is reported with
its first diagnostic.

### Step 0: the preconditions, the worktree, the baseline
- **Target:** none in the tree.
- **Check:**
  - `E278` and `E260` have landed: `docs/elements/ledger.md` reads `built` on both rows, and
    `git grep -n 'n-kcase' HEAD -- lib/typing/kernel.chiral` and
    `git grep -n '(qeq m m2)' HEAD -- lib/typing/kernel.chiral` each print lines. At `14b3885a`
    both ledger rows read `design` (`docs/elements/ledger.md:513`, `:531`) and both greps print
    nothing. Either absent, stop and report. This check and the next two run before `W` exists,
    so a stop leaves nothing to remove.
  - `git -C /workspace/chirality status --short --` over `bin/chirality-bin`,
    `lib/typing/kernel.chiral`, `lib/typing/effect-row.chiral`, `prog/gate-comparison-order.chiral`,
    `tools/test/comparison-order.sh`, `tools/test/samples/e287`, `tools/test/effect-row.sh` and
    `tools/test/closure-linear.sh` prints nothing. Another lane's uncommitted line in
    `tools/test/run-tests.sh` (at `4791486a`, `run_phase 46`) does not stop the build; the land
    carries it, as `E291`'s step 0 records for the same line (`E291` SPEC `:141-144`). Record it.
  - Phase 86 is still free: no `run_phase 86` at `HEAD` and none claimed in `docs/elements/specs/`.
    If taken, use the next number that collides with nothing and say so.
  - Create `W` (*Where the build happens*); every step below runs in it.
  - **Re-take the targets by text.** Each `-` line of §3 step 1's patch, read as a block per hunk,
    matches exactly once in `W`'s file, except where a landed element rewrote it: site 7 reads
    `E278`'s line (`E278` SPEC `:379`), and the two Pi arms read `E260`'s text with the `v-pi`
    patterns at five fields. Record each block's line beside its `4791486a` number. Each Pi arm's
    body, from its first `qeq` line to the end of its codomain step, is replaced whole by step 1's
    text, whatever nesting `E260` wrote. A block that matches other than once, or a Pi arm whose
    body is anything but `and` or `case` levels over exactly the five steps `(qeq q q2)`,
    `(qeq m m2)`, the seat row, the domain and the codomain, stops the build and is reported with
    the text found.
  - Record the needles step 1 re-pins, each matching once, as the landed tree holds them: Phase
    58's MA (`tools/test/effect-row.sh:137-138` at `14b3885a`) and ME (`:143`); Phase 64's M4 and M5 in
    `tools/test/closure-linear.sh`, as `E260` landed them; Phase 75's MC3,
    `(case (conv lvl s s2)`, in `E278`'s front end.
  - In `W`, write §4's witness to `tools/test/samples/e287/w.chiral` and compile it with the base
    binary; each row run under a 1 s deadline reads its *base* column in §4. A different reading
    stops the build.
  - Run the check census under the base binary and keep its records. Save the `gate-check`
    baseline in `W` and record `$BASE`.
- **Size:** 0 lines.

### Step 1: the sites, the re-pinned needles, Phase 86
- **Targets and change** (numbers at `4791486a`; use step 0's):
  - `lib/typing/kernel.chiral` and `lib/typing/effect-row.chiral`, the patch below, applied by
    text. It was applied to `HEAD`'s files and checked (probes b, w, w1). Kernel: 27 lines become
    29 over twelve hunks. `effect-row.chiral`: 2 become 6.

    ```diff
    --- a/lib/typing/kernel.chiral
    +++ b/lib/typing/kernel.chiral
    @@ -783,8 +783,8 @@
    -                          (and (qeq q q2)                     ; quantity part of =
    -                            (and (row-veq (+ lvl 1)           ; row part of =, at the fresh variable
    -                                          (clos-apply (vseat-row s)  (fresh lvl))
    -                                          (clos-apply (vseat-row s2) (fresh lvl)))
    -                              (and (conv lvl d d2)
    -                                (conv (+ lvl 1)
    -                                      (clos-apply c  (fresh lvl))
    -                                      (clos-apply c2 (fresh lvl)))))))
    +                          (case (qeq q q2)                    ; quantity part of =
    +                            (false false)
    +                            ; row part of =, at the fresh variable
    +                            (true (case (row-veq (+ lvl 1) (clos-apply (vseat-row s) (fresh lvl)) (clos-apply (vseat-row s2) (fresh lvl)))
    +                                    (false false)
    +                                    (true (case (conv lvl d d2)
    +                                            (false false)
    +                                            (true (conv (+ lvl 1) (clos-apply c (fresh lvl)) (clos-apply c2 (fresh lvl))))))))))
    @@ -798 +798 @@
    -                           (and (str-eq dn dn2) (and (str-eq cn cn2) (conv-spine lvl a a2))))
    +                           (case (str-eq dn dn2) (false false) (true (case (str-eq cn cn2) (false false) (true (conv-spine lvl a a2))))))
    @@ -801 +801 @@
    -                        ((v-tcon dn2 a2) (and (str-eq dn dn2) (conv-spine lvl a a2)))
    +                        ((v-tcon dn2 a2) (case (str-eq dn dn2) (false false) (true (conv-spine lvl a a2))))
    @@ -804 +804 @@
    -                          ((v-refine bb bc) (and (conv lvl ab bb) (c-eq ac bc)))
    +                          ((v-refine bb bc) (case (c-eq ac bc) (false false) (true (conv lvl ab bb))))
    @@ -820 +820 @@
    -      ((v-ne h2 sp2) (and (head-eq h h2) (conv-spine lvl sp sp2)))
    +      ((v-ne h2 sp2) (case (head-eq h h2) (false false) (true (conv-spine lvl sp sp2))))
    @@ -834 +834,3 @@
    -      (and (ekind-eq k k2) (and (str-eq l l2) (conv-spine lvl as as2)))))))))
    +      (case (ekind-eq k k2)
    +        (false false)
    +        (true (case (str-eq l l2) (false false) (true (conv-spine lvl as as2)))))))))))
    @@ -860 +862 @@
    -                    ((cons y r2) (and (conv lvl x y) (conv-spine lvl r r2))))))))
    +                    ((cons y r2) (case (conv lvl x y) (false false) (true (conv-spine lvl r r2)))))))))
    @@ -918 +920 @@
    -                          ((v-refine bb bc) (and (conv lvl ab bb) (entails ac bc)))
    +                          ((v-refine bb bc) (case (entails ac bc) (false false) (true (conv lvl ab bb))))
    @@ -922,8 +924,7 @@
    -                          (and (qeq q q2)
    -                            (and (row-vle (+ lvl 1)
    -                                          (clos-apply (vseat-row s)  (fresh lvl))
    -                                          (clos-apply (vseat-row s2) (fresh lvl)))
    -                              (and (subtype lvl d2 d)
    -                                (subtype (+ lvl 1)
    -                                         (clos-apply c  (fresh lvl))
    -                                         (clos-apply c2 (fresh lvl)))))))
    +                          (case (qeq q q2)
    +                            (false false)
    +                            (true (case (row-vle (+ lvl 1) (clos-apply (vseat-row s) (fresh lvl)) (clos-apply (vseat-row s2) (fresh lvl)))
    +                                    (false false)
    +                                    (true (case (subtype lvl d2 d)
    +                                            (false false)
    +                                            (true (subtype (+ lvl 1) (clos-apply c (fresh lvl)) (clos-apply c2 (fresh lvl))))))))))
    @@ -936 +937 @@
    -  (lam (lvl a bb bc) (and (subtype lvl a bb) (c-is-top bc))))
    +  (lam (lvl a bb bc) (case (c-is-top bc) (false false) (true (subtype lvl a bb)))))
    @@ -1008,2 +1009,3 @@
    -        (and (case (str-eq (erased-kind-name ty) "Region") (true (ents-hold-st lvl env es (nth env i))) (false true))
    -             (regions-held lvl env es rest (+ i 1)))))))
    +        (case (case (str-eq (erased-kind-name ty) "Region") (true (ents-hold-st lvl env es (nth env i))) (false true))
    +          (false false)
    +          (true (regions-held lvl env es rest (+ i 1))))))))
    @@ -1017 +1019 @@
    -        (case (and (str-eq l "st") (st-arg-is lvl env as x)) (true true) (false (ents-hold-st lvl env r x)))))))))
    +        (case (case (str-eq l "st") (false false) (true (st-arg-is lvl env as x))) (true true) (false (ents-hold-st lvl env r x)))))))))
    --- a/lib/typing/effect-row.chiral
    +++ b/lib/typing/effect-row.chiral
    @@ -60 +60,3 @@
    -    (and (or yt (not xt)) (and (set-sub E eqe xe ye) (set-sub V eqv xv yv)))))
    +    (case (or yt (not xt))
    +      (false false)
    +      (true (case (set-sub E eqe xe ye) (false false) (true (set-sub V eqv xv yv)))))))
    @@ -73 +75,3 @@
    -    (and (row-le E V eqe eqv xt xe xv yt ye yv) (row-le E V eqe eqv yt ye yv xt xe xv))))
    +    (case (row-le E V eqe eqv xt xe xv yt ye yv)
    +      (false false)
    +      (true (row-le E V eqe eqv yt ye yv xt xe xv)))))
    ```
  - **Site 7 after `E278`:** the hunk at `:820` reads, over `E278`'s line,
    `      ((v-ne h2 sp2) (case (head-eq lvl h h2) (false false) (true (conv-spine lvl sp sp2))))`.
  - **Sites 22 and 23 after `E260`:** in each Pi arm, the `v-pi` patterns as `E260` writes them,
    and the multiplicity step as its own level directly inside the `qeq q q2` level's `true` arm.
    `conv-struct`'s arm:
    ```
                              (case (qeq q q2)                    ; quantity part of =
                                (false false)
                                (true (case (qeq m m2) ; multiplicity part of =
                                        (false false)
                                        ; row part of =, at the fresh variable
                                        (true (case (row-veq (+ lvl 1) (clos-apply (vseat-row s) (fresh lvl)) (clos-apply (vseat-row s2) (fresh lvl)))
                                                (false false)
                                                (true (case (conv lvl d d2)
                                                        (false false)
                                                        (true (conv (+ lvl 1) (clos-apply c (fresh lvl)) (clos-apply c2 (fresh lvl))))))))))))
    ```
    `subtype`'s arm is the same over `row-vle` and `subtype`, its first line bare
    (`                          (case (qeq q q2)`, twenty-six spaces, so ME and MS11 keep their
    whole-line needle), its multiplicity line `(true (case (qeq m m2) ; multiplicity part of <:`,
    with no comment on its row line. The `qeq q q2` line keeps its column; each inner line moves
    right by eight. The closing parens grow by two over the patch's arm.
  - `tools/test/effect-row.sh`, Phase 58's needles re-pinned in place, one line each:
    MA `m MA "$ROW" '(true (case (set-sub E eqe xe ye) (false false) (true (set-sub V eqv xv yv))))' '(true (or yt (case (set-sub E eqe xe ye) (false false) (true (set-sub V eqv xv yv)))))'`;
    ME `edit_line "$S/lib-ME/$KER" '                          (case (qeq q q2)' '                          (case (conv lvl a b)'`.
    Both keep the meaning they break today: MA answers `yt ∨ (¬xt ∧ sets)` as its old wrap did, and
    ME makes a Pi below a Pi only when the two convert. Their pinned red sets stay as Phase 58
    records them; a moved set stops the build and is reported.
  - `tools/test/closure-linear.sh`, Phase 64's M4 and M5 re-pinned:
    M4 `(case (qeq m m2) ; multiplicity part of <:` to `(case true`; M5
    `(case (qeq m m2) ; multiplicity part of =` to `(case true`. Their red sets stay as `E260`
    pinned them (R6 and R5, `E260` SPEC `:480-481`).
  - Phase 75's MC3 is untouched and still matches once; this element writes no
    `(case (conv lvl s s2)`.
  - The gate: `tools/test/samples/e287/w.chiral`, new, §4's witness; `prog/gate-comparison-order.chiral`,
    new, on `lib/evidence/gate-judge.chiral`, its line reading and row type after
    `prog/gate-refine-bits.chiral` and its stdin run after `prog/gate-closure-dispatch.chiral:257`;
    `tools/test/comparison-order.sh`, new, its `edit` and `edit_line` copied from
    `tools/test/effect-row.sh:59-79`; row K8 and mutant MK8 as §4 states them. `tools/test/run-tests.sh` gains, after the last phase line,
    `run_phase 86 "a comparison stops at its first failure (E287)" comparison-order.sh`.
    `registration.sh` reads the new script; a moved reach census is recorded with `--record`.
  - Phase 58's corpus (`tools/test/samples/e39/corpus.tsv`) re-recorded with
    `tools/test/effect-row.sh --record` if its row moves, as `E275` and `E7` did after a kernel
    change (`E291` SPEC `:68`).
- **This is the one build step.** The re-pinned needles fail Phase 58 and Phase 64 against the
  strict text, and the old ones fail against the rewrite, so the sites, the needles and the gate
  ride in one commit.
- **Build, in `W`:** C1 from `W`'s `bin/chirality-bin` over
  `chirality_blob_file "lib:prog" prog/compiler.prog`, C2 from C1, each under
  `(ulimit -s unlimited; …)`, `[ -s ]` before every `cmp`; C3 and C4 only if needed, then stop.
- **Check, with `CHIRALITY_COMPILE` naming the agreeing generation:** Phase 86 green, every row
  `ok`, each variant's red set as §4 pins it. Phases 58, 64 and 75 green with their red sets as
  recorded. The check census moves nothing. The full suite matches step 0's baseline plus Phase 86.
- **Promote, in `W`:** the agreeing generation to `W/bin/chirality-bin`; Phase 86 and the suite
  again with no `CHIRALITY_COMPILE`, green.
- **Land, in the shared tree,** by `E275`'s five checks (`E275` SPEC `:271-289`): `HEAD` read once
  and descending from `$BASE`; no change since `$BASE` under `lib prog bin tools/test
  records/census-readings.md`; step 0's paths clean; copy exactly `lib/typing/kernel.chiral`,
  `lib/typing/effect-row.chiral`, `bin/chirality-bin`, `prog/gate-comparison-order.chiral`,
  `tools/test/comparison-order.sh`, `tools/test/samples/e287/`, `tools/test/effect-row.sh`,
  `tools/test/closure-linear.sh`, `tools/test/run-tests.sh`, `tools/test/samples/e39/corpus.tsv`
  if re-recorded, and `records/census-readings.md` if `--record` wrote it; `git add --` the new
  paths and `git commit -- <those paths>`; `HEAD^` is the `HEAD` read. Then
  `git worktree remove "$W"`.
- **Size:** M. Compiler source 29 lines replaced by 35 over 2 files, plus about 10 more
  in the Pi arms once `E260`'s level is in; 4 needle lines in 2 scripts; the gate about 135 lines
  of witness, 95 of front end and 225 of judge, K8's walk among them; one line of `run-tests.sh`. One commit. Commit 1.

### Step 2: the tree reads the change
- **Targets:** `docs/elements/ledger.md:540`, `E287` to `built`, Phase 86 named, its check
  rewritten to §4's rows and mutants and the site lines as landed; the roster row
  `checker-core/CK44` (`docs/arcs/checker-core-arc.md:662`) to `built`, its text naming the sites
  in both modules and handing the quote to `E289`, as the design asks of the arc's owner
  (`checker-core-CK44.md:261-263`); `records/lenses/problems.md` PRB-158 (`:2201`), its comparison
  half `FIXED` by this element and its quote half left on `E289`; a `records/checker-core.md` row
  recording the build, as `CK-15` records `E275`'s. `docs/definitions/status-ledger.md` moves no
  rung (`checker-core-CK44.md:125-127`).
- **Check:** `python3 tools/ledger-lint/ledger-lint.py` shows no new finding on these rows.
- **Size:** S, docs only. Commit 2.

## 4. Conformance gate

- **Baseline:** the `gate-check` baseline saved in `W` at step 0. Phase 86 absent; its three
  paths absent; over the base binary every site row is killed at the deadline and C exits 0 (w2).
- **Expected:** Phase 86 green on one line, every row `ok`, M0's red set empty, each mutant's red
  set as pinned; Phases 58, 64 and 75 as recorded; every other phase as the baseline.
- **Named phase:** 86,
  `run_phase 86 "a comparison stops at its first failure (E287)" comparison-order.sh`.
- **Form:** as `E275`'s Phase 72 (`tools/test/refine-bits.sh:5-22`). The front end judges nothing.
  It writes one label file per row under its temp directory with `printf '%s'`, no newline; makes
  a fresh scratch copy of `lib/` per variant, applies the variant's one edit (`edit`, or
  `edit_line` for MS11), refused unless its needle matches once and the file changed; resolves
  `tools/test/samples/e287/w.chiral` over that `lib/` and `prog` into a blob
  (`chirality_blob_file "$L:$REPO/prog"`, nothing appended, since the witness holds its own
  `compile-main`); and hands the judge `cc`, `tmp`, `row <label> <path>` per row,
  `wsrc <variant> <blob>` per variant that builds a witness, `ekind <variant> <path>` for M0 and
  MK8, the path that variant's scratch `typing/effect-row.chiral`, and
  `mut <variant> <base-src> <mut-src>` per mutant. The
  judge compiles each blob with `cc` through `gj-run-argv` under a 120 s deadline, runs every row
  against every ELF as `exec "$0" <"$1"` under a 1 s deadline (`dl-ms 1000`), and reads a row
  `ok` on `ran exit 0` alone; a timeout, a signal or any other exit is red, so a reverted site
  reads red on "did not return `false`" whether the deadline or the arena ends it. It reads K8 under each `ekind` line. It asserts each
  mutant source differs from the base, runs M0 green, and pins each mutant's full red set over
  every row it runs, the 24 witness rows for a site mutant and MK, K8 alone for MK8; a mutant
  whose red set is empty fails the phase. No compiler is built: every mutant is
  witness-only (`E278` SPEC §4's kind).
- **The rows.** S*k* calls the function holding site *k* on values with `omega`, the untyped term
  `(t-app h h)` with `h = (t-lam (t-app (t-var 0) (t-var 0)))`, on the side the sequenced step
  never reaches, and expects `false`: exit 0. C runs the controls, each a comparison whose left
  side agrees at the site and whose right side is benign, expecting `true`, and exits with the site
  number of the first control that fails, 0 when all hold. The controls of sites 3, 5, 13, 22 and
  23 are C1, C4, C11, C1 and C11, which pass through those steps. K8 is the judge's own row and
  builds nothing: it reads the `ekind` path with `gj-read-path`, requires `(data EKind ` to occur
  once (`gj-count-from`), walks from there to the parenthesis that closes the form, skipping `;`
  to the end of its line, and counts the groups opened at depth one; the constructor count is
  that number less one, the parameter list. It reads `ok` at 1. At any other count it reads red
  with the text `K8: EKind has <n> constructors; site 8, vent-eq's (case (ekind-eq k k2)), can
  now fail, and its witness row S8 and mutant MS8 are owed (E287 SPEC §5)`; a needle count other
  than 1 reads red with `K8: "(data EKind " occurs <k> times in <path>`. Audit probe A3 ran that
  walk as a chirality program.

| row | function, values | base (strict) | after |
|---|---|---|---|
| S1 | `conv-struct`, Pis of quantity `q0` and `qw`, seat rows `omega` | killed (w2) | exit 0 |
| S2 | `conv-struct`, seat rows empty and top, domains `v-lam omega` | killed | exit 0 |
| S3 | `conv-struct`, domains `I64` and `Str`, codomains `omega` | killed | exit 0 |
| S4 | `conv-struct`, `v-con` named `A` and `B`, one constructor name, arguments `v-lam omega` | killed | exit 0 |
| S5 | `conv-struct`, `v-con` of one data, constructors `j` and `k` | killed | exit 0 |
| S6 | `conv-struct`, `v-tcon` `A` and `B`, arguments `v-lam omega` | killed | exit 0 |
| S7 | `conv-neut`, heads `f` and `g`, spines `v-lam omega` | killed | exit 0 |
| S9 | `vent-eq`, labels `a` and `b`, arguments `v-lam omega` | killed | exit 0 |
| S10 | `conv-spine`, `(1, v-lam omega)` and `(2, v-lam omega)` | killed | exit 0 |
| S11 to S13 | `subtype`, as S1 to S3; S12's seat rows top below empty | killed | exit 0 |
| S14 | `regions-held`, two `Region` bindings, the first unheld, the second's value `v-lam omega` | killed | exit 0 |
| S15 | `ents-hold-st`, one entry labelled `xx` whose argument term is `omega` | killed | exit 0 |
| S16 | `conv-struct`, refinements of base `v-lam omega` under `>= 0` and `>= 1` | killed | exit 0 |
| S17 | `subtype`, the same, `>= 0` below `>= 1` | killed | exit 0 |
| S18 | `subtype-into`, `v-lam omega` below `I64` under `>= 0` | killed | exit 0 |
| S19 | `row-vle`, top below non-top, both holding an entry over `v-lam omega` | killed | exit 0 |
| S20 | `row-vle`, an entry the other row lacks, both variables `v-lam omega` | killed | exit 0 |
| S21 | `row-veq`, the forward inclusion failing on top, the reverse reaching variables `v-lam omega` | killed | exit 0 |
| S22 | `conv-struct`, Pis of mark `q1` and `qw`, seat rows `omega` | strict only if `E260` wrote an `and` level | exit 0 |
| S23 | `subtype`, as S22 | as S22 | exit 0 |
| S24 | `head-eq`, two `n-kcase` over `(fresh 0)` and `(fresh 1)`, one arm whose body is `omega` | exit 0 (`E278` sequences it) | exit 0 |
| C | every control | exit 0 | exit 0 |
| K8 | the judge, `EKind`'s constructor count in M0's `typing/effect-row.chiral` | 1, `ok` (A3) | 1, `ok` |

`tools/test/samples/e287/w.chiral`, rows S1 to S21 and C, checked and run as probes w, w1, w2 and
w3:

```
; E287: each comparison step runs only when the steps before it agreed. One row per
; site, run as its own process: the row's label arrives on stdin, the row calls the
; kernel on values no typed source writes, with omega on the side a sequenced step
; never reaches. A site row exits 0 when it returns false, 1 when it returns true, 3
; for an unknown label. A reverted site does not return: the judge's deadline or the
; arena ends it. Row C runs every control and exits with the site number of the
; first that fails, 0 when all hold.
(import "prelude/prelude")
(import "ports/fd")
(import "typing/effect-row")
(import "typing/kernel")

(def om-half Term (t-lam (t-app (t-var 0) (t-var 0))))
(def omega Term (t-app om-half om-half))
(def lam-om Value (v-lam (clos nil omega)))
(def lam-id Value (v-lam (clos nil (t-var 0))))
(def i64 Value (v-primty "I64"))
(def str Value (v-primty "Str"))
(def row-empty Clos (clos nil (t-row false nil nil)))
(def row-top Clos (clos nil (t-row true nil nil)))
(def row-om Clos (clos nil omega))
(def cod-i64 Clos (clos nil (t-primty "I64")))
(def cod-om Clos (clos nil omega))
(def pi (-> Qty Clos Value Clos Value) (lam (q r d c) (v-pi q (vseat r) d c)))
(def one (-> Value (List Value)) (lam (v) (cons v nil)))
(def c-lo (-> I64 Constraint) (lam (k) (constraint (some k) none nil nil)))
(def cn-top Constraint (constraint none none nil nil))
(def ent (-> Str Value VEnt) (lam (l v) (vent (ek-region) l (one v))))
(def reg Value (v-primty "Region"))
(def ctx2 Ctx (ctx-bind (qw) reg (ctx-bind (qw) reg (ctx-nil))))
(def st1 (List REnt) (cons (rent (ek-region) "st" (cons (t-lit-i 1) nil)) nil))

; the site rows: each expects false
(def s1 (-> I64 Bool) (lam (u) (conv-struct 0 (pi (q0) row-om i64 cod-i64) (pi (qw) row-om i64 cod-i64))))
(def s2 (-> I64 Bool) (lam (u) (conv-struct 0 (pi (qw) row-empty lam-om cod-i64) (pi (qw) row-top lam-om cod-i64))))
(def s3 (-> I64 Bool) (lam (u) (conv-struct 0 (pi (qw) row-empty i64 cod-om) (pi (qw) row-empty str cod-om))))
(def s4 (-> I64 Bool) (lam (u) (conv-struct 0 (v-con "A" "k" (one lam-om)) (v-con "B" "k" (one lam-om)))))
(def s5 (-> I64 Bool) (lam (u) (conv-struct 0 (v-con "A" "j" (one lam-om)) (v-con "A" "k" (one lam-om)))))
(def s6 (-> I64 Bool) (lam (u) (conv-struct 0 (v-tcon "A" (one lam-om)) (v-tcon "B" (one lam-om)))))
(def s7 (-> I64 Bool) (lam (u) (conv-neut 0 (n-global "f") (one lam-om) (v-ne (n-global "g") (one lam-om)))))
(def s9 (-> I64 Bool) (lam (u) (vent-eq 0 (ent "a" lam-om) (ent "b" lam-om))))
(def s10 (-> I64 Bool) (lam (u) (conv-spine 0 (cons (v-lit-i 1) (one lam-om)) (cons (v-lit-i 2) (one lam-om)))))
(def s11 (-> I64 Bool) (lam (u) (subtype 0 (pi (q0) row-om i64 cod-i64) (pi (qw) row-om i64 cod-i64))))
(def s12 (-> I64 Bool) (lam (u) (subtype 0 (pi (qw) row-top lam-om cod-i64) (pi (qw) row-empty lam-om cod-i64))))
(def s13 (-> I64 Bool) (lam (u) (subtype 0 (pi (qw) row-empty i64 cod-om) (pi (qw) row-empty str cod-om))))
(def s14 (-> I64 Bool) (lam (u) (regions-held 0 (cons (v-lit-i 2) (one lam-om)) st1 ctx2 0)))
(def s15 (-> I64 Bool) (lam (u) (ents-hold-st 0 nil (cons (rent (ek-region) "xx" (cons omega nil)) nil) (v-lit-i 1))))
(def s16 (-> I64 Bool) (lam (u) (conv-struct 0 (v-refine lam-om (c-lo 0)) (v-refine lam-om (c-lo 1)))))
(def s17 (-> I64 Bool) (lam (u) (subtype 0 (v-refine lam-om (c-lo 0)) (v-refine lam-om (c-lo 1)))))
(def s18 (-> I64 Bool) (lam (u) (subtype-into 0 lam-om i64 (c-lo 0))))
(def s19 (-> I64 Bool) (lam (u) (row-vle 0 (v-row true (cons (ent "a" lam-om) nil) nil) (v-row false (cons (ent "a" lam-om) nil) nil))))
(def s20 (-> I64 Bool) (lam (u) (row-vle 0 (v-row false (cons (ent "a" lam-id) nil) (one lam-om)) (v-row false nil (one lam-om)))))
(def s21 (-> I64 Bool) (lam (u) (row-veq 0 (v-row true (cons (ent "a" lam-id) nil) (one lam-om)) (v-row false nil (one lam-om)))))

; the controls: each site's left side agrees and its right side is benign; each expects true
(def c1 (-> I64 Bool) (lam (u) (conv-struct 0 (pi (qw) row-empty i64 cod-i64) (pi (qw) row-empty i64 cod-i64))))
(def c2 (-> I64 Bool) (lam (u) (conv-struct 0 (pi (qw) row-empty lam-id cod-i64) (pi (qw) row-empty lam-id cod-i64))))
(def c4 (-> I64 Bool) (lam (u) (conv-struct 0 (v-con "A" "k" (one lam-id)) (v-con "A" "k" (one lam-id)))))
(def c6 (-> I64 Bool) (lam (u) (conv-struct 0 (v-tcon "A" (one lam-id)) (v-tcon "A" (one lam-id)))))
(def c7 (-> I64 Bool) (lam (u) (conv-neut 0 (n-global "f") (one lam-id) (v-ne (n-global "f") (one lam-id)))))
(def c9 (-> I64 Bool) (lam (u) (vent-eq 0 (ent "a" lam-id) (ent "a" lam-id))))
(def c10 (-> I64 Bool) (lam (u) (conv-spine 0 (cons (v-lit-i 1) (one lam-id)) (cons (v-lit-i 1) (one lam-id)))))
(def c11 (-> I64 Bool) (lam (u) (subtype 0 (pi (qw) row-empty i64 cod-i64) (pi (qw) row-empty i64 cod-i64))))
(def c12 (-> I64 Bool) (lam (u) (subtype 0 (pi (qw) row-empty lam-id cod-i64) (pi (qw) row-empty lam-id cod-i64))))
(def c14 (-> I64 Bool) (lam (u) (regions-held 0 (cons (v-lit-i 1) (one (v-lit-i 1))) st1 ctx2 0)))
(def c15 (-> I64 Bool) (lam (u) (ents-hold-st 0 nil st1 (v-lit-i 1))))
(def c16 (-> I64 Bool) (lam (u) (conv-struct 0 (v-refine i64 (c-lo 0)) (v-refine i64 (c-lo 0)))))
(def c17 (-> I64 Bool) (lam (u) (subtype 0 (v-refine i64 (c-lo 1)) (v-refine i64 (c-lo 0)))))
(def c18 (-> I64 Bool) (lam (u) (subtype-into 0 i64 i64 cn-top)))
(def c19 (-> I64 Bool) (lam (u) (row-vle 0 (v-row false (cons (ent "a" lam-id) nil) nil) (v-row true (cons (ent "a" lam-id) nil) nil))))
(def c20 (-> I64 Bool) (lam (u) (row-vle 0 (v-row false nil (one lam-id)) (v-row false nil (one lam-id)))))
(def c21 (-> I64 Bool) (lam (u) (row-veq 0 (v-row false nil (one lam-id)) (v-row false nil (one lam-id)))))
; the controls in site order: the exit names the site of the first that fails, 0 when all hold
(def controls-exit (-> I64 I64)
  (lam (u)
    (case (c1 0) (false 1)
    (true (case (c2 0) (false 2)
    (true (case (c4 0) (false 4)
    (true (case (c6 0) (false 6)
    (true (case (c7 0) (false 7)
    (true (case (c9 0) (false 9)
    (true (case (c10 0) (false 10)
    (true (case (c11 0) (false 11)
    (true (case (c12 0) (false 12)
    (true (case (c14 0) (false 14)
    (true (case (c15 0) (false 15)
    (true (case (c16 0) (false 16)
    (true (case (c17 0) (false 17)
    (true (case (c18 0) (false 18)
    (true (case (c19 0) (false 19)
    (true (case (c20 0) (false 20)
    (true (case (c21 0) (false 21) (true 0))))))))))))))))))))))))))))))))))))
; a site row: 0 when it returns false, 1 when it returns true, 3 for an unknown label
(def site-exit (-> Str I64)
  (lam (l)
    (case (str-eq l "S1") (true (case (s1 0) (false 0) (true 1)))
    (false (case (str-eq l "S2") (true (case (s2 0) (false 0) (true 1)))
    (false (case (str-eq l "S3") (true (case (s3 0) (false 0) (true 1)))
    (false (case (str-eq l "S4") (true (case (s4 0) (false 0) (true 1)))
    (false (case (str-eq l "S5") (true (case (s5 0) (false 0) (true 1)))
    (false (case (str-eq l "S6") (true (case (s6 0) (false 0) (true 1)))
    (false (case (str-eq l "S7") (true (case (s7 0) (false 0) (true 1)))
    (false (case (str-eq l "S9") (true (case (s9 0) (false 0) (true 1)))
    (false (case (str-eq l "S10") (true (case (s10 0) (false 0) (true 1)))
    (false (case (str-eq l "S11") (true (case (s11 0) (false 0) (true 1)))
    (false (case (str-eq l "S12") (true (case (s12 0) (false 0) (true 1)))
    (false (case (str-eq l "S13") (true (case (s13 0) (false 0) (true 1)))
    (false (case (str-eq l "S14") (true (case (s14 0) (false 0) (true 1)))
    (false (case (str-eq l "S15") (true (case (s15 0) (false 0) (true 1)))
    (false (case (str-eq l "S16") (true (case (s16 0) (false 0) (true 1)))
    (false (case (str-eq l "S17") (true (case (s17 0) (false 0) (true 1)))
    (false (case (str-eq l "S18") (true (case (s18 0) (false 0) (true 1)))
    (false (case (str-eq l "S19") (true (case (s19 0) (false 0) (true 1)))
    (false (case (str-eq l "S20") (true (case (s20 0) (false 0) (true 1)))
    (false (case (str-eq l "S21") (true (case (s21 0) (false 0) (true 1))) (false 3))))))))))))))))))))))))))))))))))))))))))
(def row-exit (-> Str I64)
  (lam (l) (case (str-eq l "C") (true (controls-exit 0)) (false (site-exit l)))))
(def compile-main (=> I64 I64)
  (lam (n) (row-exit (bytes->str (read 0 16)))))
```

Step 1 then adds, against `E260`'s and `E278`'s landed texts: `pi` becomes
`(def pi (-> Qty Clos Value Clos Value) (lam (q r d c) (v-pi q (vseat r) d c (qw))))`, `(qw)`
being the mark of an unmarked arrow (`build-pis` writes 2, `E260` SPEC `:262`, and `i->qty`
maps 2 to `(qw)`, `kernel.chiral:1205-1206`), and
`(def pim (-> Qty Clos Value Clos Value) (lam (m r d c) (v-pi (qw) (vseat r) d c m)))` beside it,
the mark a `Qty` in the fifth field (`E260` SPEC `:224`); then

```
(def s22 (-> I64 Bool) (lam (u) (conv-struct 0 (pim (q1) row-om i64 cod-i64) (pim (qw) row-om i64 cod-i64))))
(def s23 (-> I64 Bool) (lam (u) (subtype 0 (pim (q1) row-om i64 cod-i64) (pim (qw) row-om i64 cod-i64))))
(def arms-of (-> Term (List KArm)) (lam (b) (cons (karm "true" 0 b) nil)))
(def s24 (-> I64 Bool) (lam (u) (head-eq 2 (n-kcase (fresh 0) nil (arms-of omega) none) (n-kcase (fresh 1) nil (arms-of omega) none))))
(def c24 (-> I64 Bool) (lam (u) (head-eq 1 (n-kcase (fresh 0) nil (arms-of (t-primty "I64")) none) (n-kcase (fresh 0) nil (arms-of (t-primty "I64")) none))))
```

with `S22`, `S23` and `S24` added to `site-exit` and `c24` to `controls-exit` (exit 24). Step 0
checks and runs this text over the landed kernel first.

**The mutants.** Each is a literal patch to a scratch `lib/`, the witness recompiled over it. A
site mutant widens the site's scrutinee `(case X` to `(case (and X Y)`, `Y` the step after it on
one line, so `Y` is evaluated whatever `X` answers, which is the strict form's behaviour; MS15's
replacement is the pre-change text. Red sets for MS1 to MS21 and MK were run (w3) over rows S1
to S21 and C. MS22 to MS24, MK8, and MS1's and MS11's reach into S22 and S23 are reasoned from
the rows: S22 and S23 agree on quantity and seat a row of `omega`, so MS1 and MS11, which force
the seat row beside the quantity step, evaluate it there too. The first green run records every
set, a differing set reported with each row's cause before it is pinned.

| mutant | file | needle | replacement | breaks | red set |
|---|---|---|---|---|---|
| M0 | none | none | none | nothing | empty |
| MS1 | kernel | `(case (qeq q q2)                    ; quantity part of =` | `(case (and (qeq q q2) (row-veq (+ lvl 1) (clos-apply (vseat-row s) (fresh lvl)) (clos-apply (vseat-row s2) (fresh lvl))))` | site 1 strict | S1, S22 |
| MS2 | kernel | `(true (case (row-veq (+ lvl 1) (clos-apply (vseat-row s) (fresh lvl)) (clos-apply (vseat-row s2) (fresh lvl)))` | `(true (case (and (row-veq (+ lvl 1) (clos-apply (vseat-row s) (fresh lvl)) (clos-apply (vseat-row s2) (fresh lvl))) (conv lvl d d2))` | site 2 strict | S2 |
| MS3 | kernel | `(case (conv lvl d d2)` | `(case (and (conv lvl d d2) (conv (+ lvl 1) (clos-apply c (fresh lvl)) (clos-apply c2 (fresh lvl))))` | site 3 strict | S3 |
| MS4 | kernel | `(case (str-eq dn dn2) (false false) (true (case (str-eq cn cn2)` | `(case (and (str-eq dn dn2) (case (str-eq cn cn2) (false false) (true (conv-spine lvl a a2)))) (false false) (true (case (str-eq cn cn2)` | site 4 strict | S4 |
| MS5 | kernel | `(case (str-eq cn cn2) (false false) (true (conv-spine lvl a a2))` | `(case (and (str-eq cn cn2) (conv-spine lvl a a2)) (false false) (true (conv-spine lvl a a2))` | site 5 strict | S5 |
| MS6 | kernel | `(case (str-eq dn dn2) (false false) (true (conv-spine lvl a a2))` | `(case (and (str-eq dn dn2) (conv-spine lvl a a2)) (false false) (true (conv-spine lvl a a2))` | site 6 strict | S6 |
| MS7 | kernel | `(case (head-eq h h2)` | `(case (and (head-eq h h2) (conv-spine lvl sp sp2))` | site 7 strict | S7 |
| MS9 | kernel | `(case (str-eq l l2)` | `(case (and (str-eq l l2) (conv-spine lvl as as2))` | site 9 strict | S9 |
| MS10 | kernel | `(case (conv lvl x y)` | `(case (and (conv lvl x y) (conv-spine lvl r r2))` | site 10 strict | S10 |
| MS11 | kernel | whole line `                          (case (qeq q q2)` | `                          (case (and (qeq q q2) (row-vle (+ lvl 1) (clos-apply (vseat-row s) (fresh lvl)) (clos-apply (vseat-row s2) (fresh lvl))))` | site 11 strict | S11, S23 |
| MS12 | kernel | `(true (case (row-vle (+ lvl 1) (clos-apply (vseat-row s) (fresh lvl)) (clos-apply (vseat-row s2) (fresh lvl)))` | `(true (case (and (row-vle (+ lvl 1) (clos-apply (vseat-row s) (fresh lvl)) (clos-apply (vseat-row s2) (fresh lvl))) (subtype lvl d2 d))` | site 12 strict | S12 |
| MS13 | kernel | `(case (subtype lvl d2 d)` | `(case (and (subtype lvl d2 d) (subtype (+ lvl 1) (clos-apply c (fresh lvl)) (clos-apply c2 (fresh lvl))))` | site 13 strict | S13 |
| MS14 | kernel | `(case (case (str-eq (erased-kind-name ty) "Region") (true (ents-hold-st lvl env es (nth env i))) (false true))` | `(case (and (case (str-eq (erased-kind-name ty) "Region") (true (ents-hold-st lvl env es (nth env i))) (false true)) (regions-held lvl env es rest (+ i 1)))` | site 14 strict | S14 |
| MS15 | kernel | `(case (str-eq l "st") (false false) (true (st-arg-is lvl env as x)))` | `(and (str-eq l "st") (st-arg-is lvl env as x))` | site 15 strict | S15 |
| MS16 | kernel | `(case (c-eq ac bc)` | `(case (and (conv lvl ab bb) (c-eq ac bc))` | site 16 strict | S16 |
| MS17 | kernel | `(case (entails ac bc)` | `(case (and (conv lvl ab bb) (entails ac bc))` | site 17 strict | S17 |
| MS18 | kernel | `(case (c-is-top bc)` | `(case (and (subtype lvl a bb) (c-is-top bc))` | site 18 strict | S18 |
| MS19 | effect-row | `(case (or yt (not xt))` | `(case (and (or yt (not xt)) (set-sub E eqe xe ye))` | site 19 strict | S19 |
| MS20 | effect-row | `(case (set-sub E eqe xe ye)` | `(case (and (set-sub E eqe xe ye) (set-sub V eqv xv yv))` | site 20 strict | S20 |
| MS21 | effect-row | `(case (row-le E V eqe eqv xt xe xv yt ye yv)` | `(case (and (row-le E V eqe eqv xt xe xv yt ye yv) (row-le E V eqe eqv yt ye yv xt xe xv))` | site 21 strict | S21 |
| MK | kernel | `(true (case (conv lvl d d2)` | `(true (case false` | the domain step answers `false` | C, exit 1 |
| MA | effect-row | `(true (case (set-sub E eqe xe ye) (false false) (true (set-sub V eqv xv yv))))` | `(true (or yt (case (set-sub E eqe xe ye) (false false) (true (set-sub V eqv xv yv)))))` | Phase 58: `row-le` true whenever the upper row is top | none here; Phase 58's as recorded |
| ME | kernel | whole line `                          (case (qeq q q2)` | `                          (case (conv lvl a b)` | Phase 58: a Pi below a Pi only when they convert | none here; Phase 58's as recorded |
| MS22 | kernel | `(case (qeq m m2) ; multiplicity part of =` | `(case (and (qeq m m2) (row-veq (+ lvl 1) (clos-apply (vseat-row s) (fresh lvl)) (clos-apply (vseat-row s2) (fresh lvl))))` | site 22 strict | S22 |
| MS23 | kernel | `(case (qeq m m2) ; multiplicity part of <:` | `(case (and (qeq m m2) (row-vle (+ lvl 1) (clos-apply (vseat-row s) (fresh lvl)) (clos-apply (vseat-row s2) (fresh lvl))))` | site 23 strict | S23 |
| MS24 | kernel | `(case (conv lvl s s2)` | `(case (and (conv lvl s s2) (conv-arms lvl e ar e2 ar2))` | `E278`'s scrutinee step strict | S24 |
| MK8 | effect-row | `(data EKind () (ek-region))` | `(data EKind () (ek-region) (ek-probe))` | a second `EKind` constructor | K8, which reads 2; no witness is built, since the witness then refuses `load: non-exhaustive case` (A2) |

MA and ME are listed for their re-pinned needles; they run in Phase 58, whose rows kill them, and
red no row here (w3). MS7's needle after `E278` is `(case (head-eq lvl h h2)`, its replacement
`(case (and (head-eq lvl h h2) (conv-spine lvl sp sp2))`.

- **The mutant that must redden:** MS3, `conv-struct`'s domain step widened to evaluate the
  codomains. S3 compares a Pi of domain `I64` and codomain `omega` against one of domain `Str`:
  the rewritten kernel returns `false` and the row exits 0; under MS3 the row does not return and
  the 1 s deadline ends it (w3, killed at the watcher's 600 MB). MS13 is its twin in `subtype`. MK
  keeps C live: a control that never passes a site would let a mutant answering `false` there go
  unseen.
- **Done when:** Phase 86 prints one green line with 25 rows `ok` (24 witness rows and K8), M0's
  red set empty and each of the 25 mutants at its pinned set, Phases 58, 64 and 75 hold their recorded sets, the check census
  moves nothing, and the suite otherwise equals the baseline.

## 5. Residue and links

- **Deliberately unbuilt:**
  - The refusal's quote after a failed comparison (r3 of the design): `E289`
    (`checker-core/CK49`). PRB-158 keeps that half open on `E289`.
  - Site 8's row and mutant. `EKind` has one constructor, so `ekind-eq` cannot fail and no witness
    reaches the step after it. The element that adds a second `EKind` constructor owes the row
    `S8` and the mutant `MS8`, `(case (ekind-eq k k2)` widened; no roster row holds that addition
    today. Row K8 reddens Phase 86 the moment the constructor lands and names both, so the debt
    reports itself; that element retires K8 when it adds them.
  - A comparison step written with `and` after this lands is caught by review alone; the gate
    witnesses the 23 sites it names (`checker-core-CK44.md:184-186`).
  - The cost saved on a search path, which no instrument measures (`checker-core-CK44.md:161-165`).
  - Comments that quote the strict text and gate nothing:
    `tools/test/samples/e170_conv_eta.prog:45` and `tools/test/samples/e170_refine_top.prog:8`,
    `:49`, `:52`, each recording a measurement against it. They stay.
- **Follow-on:** `E289` (`checker-core/CK49`); the owed `research` run on conversion order and
  derived short-circuit forms (MO35).
- **Related:** [[arcs/checker-core-arc]], [[arcs/parts/checker-core-CK44]], `E278`
  (`checker-core/CK42`), `E260` (`checker-core/CK20`), `E7` (`checker-core/CK14`), `E275`, `E276`,
  `E277`, `E279`, `E286`, `E291`, `E289`, `records/lenses/problems.md` PRB-158, [[records/findings]]
  FD-14, [[working-discipline]].

## Audit, SPEC level, 2026-11-08

**Verdict: PASS.** Read at `HEAD` `14b3885a`. `git diff --stat 4791486a HEAD -- lib prog bin tools/test`
touches only `tools/contain/contain.sh`, whose cap text this SPEC cites at `:24-26` and which still
reads there, and `bin/chirality-bin` is sha256 `c529ea961d037a5e…`, so every kernel and
`effect-row.chiral` line above holds at this `HEAD`. Probes on that binary over the SPEC
session's `git archive` tree, one process at a time under its 600 MB watcher, in
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/k8/` and
`k8b/`. No compiler was built; no suite or census ran.

**Probes, this audit.**

| # | probe | result |
|---|---|---|
| A1 | §4's witness extracted from this file, over the SPEC session's rewritten `lib/` (`e287s/after/`): `bin/chirality check`, then compiled and rows C, S3, S9 and S21 run | `OK` (86 MB); compiled (81 MB); each row exit 0 |
| A2 | the same `lib/` with MK8's edit, `bin/chirality check` on the witness | `load: non-exhaustive case`, exit 1 (10 MB): `ekind-eq` has no arm for `ek-probe` |
| A3 | K8's walk, written as a chirality program reading the file on stdin and exiting with the count, compiled with the base binary | `HEAD`'s `effect-row.chiral` 1; MK8's copy 2; a three-line declaration whose comment holds unbalanced parentheses 2; a file with no `(data EKind ` the absent sentinel |
| A4 | §3 step 1's patch against `diff -U0` of `HEAD`'s two files and `e287s/after/`, leading blanks stripped | 14 hunks, 29 lines to 35, matching line for line |
| A5 | parenthesis balance of each Pi arm body: `HEAD`'s, the patch's, and step 1's `E260` form | -1 in each, the one close of the `v-pi` clause |

**Fixes in place.**

- **Site 8 reports its own debt.** §2's row, §4's rows, mutants and *Form*, §5 and step 1's
  gate bullet now carry row K8 and mutant MK8. K8 reads `EKind`'s constructor count off the
  source and reddens at any count but 1 with a text naming `S8` and `MS8`. The count was chosen
  over a typed exhaustive tripwire in the witness: A2 shows a second constructor already breaks
  the witness's load through `ekind-eq`, but the adding element must extend `ekind-eq` to build,
  and a tripwire in the witness would then fail with the checker's `non-exhaustive case`, a text
  that names neither site 8 nor what is owed. MK8 builds no witness for the same reason, so its
  red set is K8 alone.
- **MS1's and MS11's red sets.** S22 and S23 agree on quantity and seat a row of `omega`, so MS1
  and MS11, which force the seat row beside the quantity step, diverge there too: S1, S22 and
  S11, S23. The table read S1 and S11, measured before those rows existed.
- **The five-field `pi`.** Stated as text: `(qw)` in the fifth field, from `E260` SPEC `:262` and
  `:224` and `kernel.chiral:1205-1206`.
- **Step 0's stop on the Pi arms.** It stopped on any nesting of `(qeq m m2)` other than one
  level under `(qeq q q2)`. `E260` SPEC `:268-270` fixes no form, and step 1 replaces the body
  whole, so the stop now fires only on a body holding a step beyond the five or lacking one.
- **Step 0's order.** `W` is created after the precondition, status and phase checks, so a stop
  on an unbuilt `E260` or `E278` leaves nothing to remove. At `14b3885a` both ledger rows read
  `design` (`ledger.md:513`, `:531`) and both greps print nothing, so step 0 stops there today.
- **Prior art.** MO35 holds the conversion order; the derived-form half rides the same owed run.

**Point 2, the unlanded texts, checked against their SPECs.**

- `E260`: `v-pi`'s fifth field `(m Qty)` (`:224`); an unmarked arrow's mark 2 (`:262`), `(qw)`
  under `i->qty`; rule 4 adds `(qeq m m2)` in both Pi arms, form unfixed (`:268-270`); M4 and M5
  remove it from `subtype` and `conv-struct`, red R6 and R5 (`:480-481`). The re-pin to
  `(case true` is that removal on the `case` form, as `E278`'s MC2 and MC3 write it.
- `E278`: `n-kcase`'s four fields (`:293`), matching S24's and c24's constructions; `head-eq`
  takes the level (`:339`); its scrutinee step `(case (conv lvl s s2)` and its arms step
  `(conv-arms lvl e ar e2 ar2)` (`:348-350`), matching MS24's needle and replacement; site 7's
  line (`:379`); MC3 (`:630`). `KArm` is `(karm (cn Str) (nvars I64) (body Term))`
  (`lib/surface/syntax.chiral:40`), matching `arms-of`. c24 traced: the scrutinees convert, the
  one arm's body `I64` converts at `lvl + 0`, both defaults `none`, so `true`.

**Checked and holding.** Every kernel line of §2 and §3 at `HEAD`; `effect-row.chiral:20-22`,
`:60`, `:73`; `effect-row.sh:59-79`, `:137-138`, `:143`, `:148`; `refine.chiral:13-18`;
`prelude.chiral:169-173`; `contain.sh:24-26`; `run-tests.sh:417` at `HEAD`; `checker-core-arc.md:662`,
`:667`; `problems.md:2201`; `findings.md:142-150` with `COMPCERTERR:56`; design `:80-83`,
`:125-127`, `:161-165`, `:184-186`, `:211-215`, `:221`, `:223`, `:224`, `:261-263`, `:274`,
`:336-341`, `:376-379`; `E291` SPEC `:62-68`, `:141-144`, `:181`; `E275` SPEC `:105-114`,
`:271-289`; `E277` SPEC `:693`; `refine-bits.sh:5-22`; `gate-closure-dispatch.chiral:257`;
`e170_conv_eta.prog:45`; `e170_refine_top.prog:8`, `:49`, `:52`; `ledger.md:540`. Phase 86 is
claimed nowhere else under `docs/elements/specs/` or in `run-tests.sh`.

**FLAGs:** none. **Next step:** the build, once `E260` and `E278` read `built`.
