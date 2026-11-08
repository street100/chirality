---
element: E292
slug: refusals-read-back-spends-weight
title: **A refusal's read-back spends a weight budget**
design: arcs/parts/checker-core-CK51.md
status: draft
updated: 2026-11-08
---

# E292 SPEC: **A refusal's read-back spends a weight budget**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/checker-core-CK51.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Read at `HEAD` `318bcf24`. `E289` is unbuilt: its ledger row reads `design`
(`docs/elements/ledger.md:542`) and `HEAD`'s `subsume` still quotes
(`lib/typing/kernel.chiral:1172-1173`). This SPEC is written against `E289`'s audited text
(`docs/elements/specs/E289-refusal-reads-back-what-built-SPEC.md:181-286`), and step 0 stops
unless `E289` has landed. Probes ran `HEAD`'s `bin/chirality-bin` (sha256 `bb9240af0174b3a6…`)
over a `git archive` of `bin`, `lib`, `prog` and `tools/contain` under
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/e292s/`,
one `bin/chirality check` at a time under its automatic 1024 MB containment. The kernel there
is `E289`'s audit kernel (`e289a/kernel-twin.chiral`, its Q8: `E289`'s block less the two
`E278` arms, `subsume` on the twin); `git diff --stat 668a122e HEAD -- lib/typing` is empty,
so that kernel is `HEAD`'s plus `E289`, and its block equals the SPEC's text line for line but
for the `E278` arms. Scripts are in `e292s/scripts/`, row sources in `e292s/p/`. Nothing was
compiled to run, so every row verdict and red set in §4 is reasoned and step 0 runs them first.

## 1. Deliverable

- **After this runs:** a refusal's two types are read back under one weight budget of 4096,
  `want` with at most half and `got` with what `want` left; a node spends 1, a name or string
  literal 1 more per byte, a case arm 1 more per pattern variable, a refinement atom 1; the
  first node heavier than what remains reads back as `(t-global "#(elided)")` and every helper
  returns at once after it; a cut list of arms, row entries or refinement atoms ends in one
  element holding that marker, so every cut shows. Probes d40 and c40 (`docs/arcs/parts/checker-core-CK51.md:311`,
  `:321`, `:314`) refuse with `load: type mismatch` where they reach the 1024 MB cap.
- **Chosen shape:** Shape B (`docs/arcs/parts/checker-core-CK51.md:165-182`, called at
  `:201-208`), with the unit, budget, marker and split of §5 questions 2 to 5 (`:213-216`).
- **Non-goals:**
  - `ensure-escapes` stays on `quote-val` (`lib/typing/kernel.chiral:1456`), and the
    comparison's own unshared walk stays as it is: PRB-183, `checker-core/CK54`
    (`docs/arcs/parts/checker-core-CK51.md:218`).
  - `diag.chiral` and `pretty.chiral` are unedited (`:296`). The printer's quadratic parts
    stay a named limit (§2, §5).
  - Control bytes in a printed name: PRB-182, `checker-core/CK53` (`:233`).
  - Laziness: §5 question 1 resolved it away (`:212`).

## 2. What the code forces

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `E289`'s block, its SPEC `:181-274` | the twin's twelve functions thread an `I64` and return `(Pair Term I64)` | twelve declares and defs after `normalize` (`kernel.chiral:900`), the `E278` arms in `rb-neut` (`:226-229`), `rb-val`'s eleven arms and `rb-at`'s seventeen with no `_` arm (`:200-213`, `:241-260`); the base kernel in the scratch tree holds that text (K0) | agrees: the block is replaced whole, the same twelve names kept |
| `subsume`, after `E289` | two lines change (design `:174`, `:249`) | the refusal is three lines, `(r-mismatch (subj-none)` and the two `rb-val` lines (`E289` SPEC `:285-286` over `kernel.chiral:1171-1173`); chaining one weight from `want` to `got` needs a binding and two `case`s on the pair | constrains: one helper `rb-mismatch` beside the twin, and `subsume`'s three lines become one (K1) |
| the pair | `(pair (fst A) (snd B))` (`lib/prelude/prelude.chiral:20-21`) | `(Pair Term I64)` checks as a declared type and `(pair t w)` as a pattern, as `sym-atoms` reads one (`kernel.chiral:1569`) | agrees (K1) |
| the weight of a string | 1 per byte | `str-len` is a prelude extern (`prelude.chiral:78`); a name is 1 more per byte of every string its node holds, so `t-con` pays for `dn` and `cn` though `pp-term` prints `cn` alone (`lib/surface/pretty.chiral:335-338`) | constrains: two node-weight functions, `rb-vw` over `Value` and `rb-tw` over `Term`, each one `case` |
| one guard per entry function | design §6 size basis (`:248-251`) | a value's node weight is read before its children, and an index read from the environment owns no node: its entry is charged where `rb-val` reads it | agrees: `rb-val` and `rb-at` each spend their node's weight first; `rb-tw` gives an environment index 0 |
| the comparison before spending (MB2) | a comparison separate from the decrement | one subtraction decides both: `rb-take` returns `w - c`, below 0 when `c` outweighs `w`, and each guard tests the sign. A `w` below 0 stays -1 and a `c` below 0 spends nothing, so `w - c` never wraps (`w` is in 0 to 4096) | constrains: MB1 removes the decrement and with it every cut; MB2 removes `rb-val`'s sign test, so `rb-at`, `rb-arms` and the other list helpers still cut (§4) |
| a case arm's pattern variables | 1 each | `KArm`'s `nvars` is an `I64` (`lib/surface/syntax.chiral:40`), unbounded on a built value; `1 + len + nv` can wrap past `I64` for `nv` near its top | constrains: an arm spends in two `rb-take` steps, the name's then `nv`, so no sum is formed |
| refinement atoms | `refine-atoms`' atoms, 1 each (`:166-168`) | `refine-atoms` builds its list whole (`kernel.chiral:1570-1574`), so the twin cuts it after building | constrains: `rb-catoms` charges the built list. Its work is that constraint's atoms once per read, and every completed read charged each atom, so the reads past the budget number one; no sharing multiplies it, the design's accounting for `nth` (`:130-134`) |
| one marker per list | a list of terms ends after one marker, and a list of arms, row entries or atoms after one element whose term is the marker and whose name, where it has one, is the marker's (`:122-124`) | a term helper at weight 0 returns the marker, since every node weighs at least 1; `KArm`, `REnt` and `RfAtom` each hold a `Term` and an arm and an entry a `Str` (`lib/surface/syntax.chiral:17-19`, `:40`), and an entry's `EKind` (`lib/typing/effect-row.chiral:20`) and an atom's `SymOp` (`lib/typing/refine.chiral:11`) have no marker value | agrees: a list of terms (`rb-args`, `rb-any`, `rb-spine`) ends after the first element that came back as the marker, tested by `rb-marked`; `rb-marked` reads a `t-global` named `#(elided)`, which no source spells (design `:320`). A list of arms, entries or atoms ends where its next element does not fit, in `rb-cut-arms`, `(rb-cut-ents k)` or `(rb-cut-atoms op)`, defined beside `rb-cut`; the entry keeps the cut entry's kind and the atom the cut atom's operator (K1, K8) |
| `dg-doc`'s text | linear in the budget but for the binder prefix (`:135-138`) | each form nests its children by 2 (`pp-form`, `pretty.chiral:66`; `pp-call`, `:79`), and a nest accumulates, so a term nested `d` deep that breaks indents its last lines by about `2d`, and a chain under the budget prints about budget² bytes, reasoned. `doc->str` renders that text at a cost quadratic in it: `str-join` (`lib/prelude/string.chiral:215-222`) copies the text after each piece, and `nl-indent` (`lib/prelude/doc.chiral:176-177`) grows each indent one `str-cat` per byte (`string.chiral:202-207`). Measured, PRB-185: 48 KB of text costs 389 MB; a `t-con` 800 deep reaches the 1024 MB cap; this gate's W2, W3 and W11B over K1's kernel run 2.0 to 2.9 s and W11A reaches the cap (§6) | constrains nothing in the kernel. The text's size is a second quadratic part beside the prefix, `E181`'s file; the cost of rendering it is `prelude/`'s, outside every file this element edits, and it breaks §4's deadline (§6, the FLAG) |
| row W4 | one got holding the 1 MB string 4096 times as a literal and 4096 times as a label, red under MB3a and MB3b (`:264`, `:276-277`) | one budget walks one got in order: whichever kind it meets first is elided at its first occurrence, the weight drops to 0, and the other kind is never read, so one row reddens under one of the two mutants | constrains: two rows, W4A over literals and W4B over labels |
| row W8 | a got case neutral (`:268`) | `E278`'s case neutral and a case term under a closure both reach `rb-arms` (`rb-neut`'s `n-kcase` arm and `rb-at`'s `t-case` arm) | constrains: W8 is a got Pi whose codomain is the case, so the witness checks over a kernel without `E278` (K2) and reaches the same arm charge |
| the size | about 50 to 80 lines over `E289`'s 92 (`:173`, `:248-251`) | the block is 228 lines with the `E278` arms, 221 without (K1); the two weight functions, six constants, `rb-cut-ents`, `rb-cut-atoms`, `rb-take`, `rb-marked`, `rb-catoms` and `rb-mismatch` are 53 of them, and comments 34 | constrains the estimate only: +136 in the block, `subsume` −2 |
| Phase 88's needles | MQ1 to MQ12 re-taken, red sets kept (`:291`) | every replacement must return a pair to check; each new needle occurs once in the full block and each mutant kernel checks (K3, K4) | agrees: the table in §3 step 1 |
| `E260`'s fifth Pi field | `rb-val`'s and `rb-at`'s Pi arms carry `m` (`:294`) | the threaded Pi arms are four lines each | constrains: if `E260` landed, the two pattern lines and the two `t-pi` lines take `m` (§3) |
| the phase number | none | registered at `HEAD`: 81 the highest (`tools/test/run-tests.sh:418`); claimed in SPECs and records: 72 to 93; `grep -rhoE 'Phase (9[4-9]\|1[0-9][0-9])'` over `docs`, `records`, `tools`, `.planning` and `prog` finds nothing | constrains: Phase 94 |
| names | none | `git grep -w` for `rb-budget`, `rb-half`, `rb-mark-name`, `rb-mark`, `rb-cut`, `rb-cut-arms`, `rb-cut-ents`, `rb-cut-atoms`, `rb-marked`, `rb-take`, `rb-vw`, `rb-tw`, `rb-catoms` and `rb-mismatch` under `lib`, `prog` and `tools`: none; `prog/gate-readback-budget.chiral`, `tools/test/readback-budget.sh` and `tools/test/samples/e292/` are untracked and absent | agrees |

**Probes, this run.**

| # | probe | result |
|---|---|---|
| K0 | the scratch kernel's lines 901-988 against `E289` SPEC `:182-273` | equal but for the two `E278` arms |
| K1 | `e292s/scripts/apply.py` over that kernel: the block (start and end lines matched once) and `subsume`'s three lines (matched once, consecutive) replaced; §4's witness checked over it. The block and witness as this file prints them are in `e292r/` | `OK`, peak 91 MB |
| K2 | §4's witness over the base kernel; `E289`'s witness less `E278`'s rows (`e289a/w-head.chiral`) over K1's kernel | `OK`; `OK` |
| K3 | each needle of §3's MQ table and §4's MB table counted in the full block (`e292s/scripts/mut.py`, the table in `e292r/mutants.tsv`) | each of the 24 one line, once |
| K4 | each mutant but MQ7, MQ10 and MQ11 (which need `E278`) applied to K1's kernel, the witness checked over it | 21 kernels, each `OK` |
| K5 | K1's kernel with the `v-lam` arm's `rb-clos` call short one argument | `load: type mismatch`: the check reaches the block |
| K6 | DC and CC (§4) under `bin/chirality check` | `load: type mismatch`, 5 MB each |
| K7 | §4's row sources D, C, CC against the design's `ck51/p/d0.chiral`, `c40.chiral`, `c2.chiral`, whitespace folded | identical |
| K8 | K1's kernel with `rb-cut-atoms`' `(r-atom op rb-mark)` read as `(r-atom rb-mark op)` | `FAILED (exit 1)`: the check reaches the list markers |

**Constraints carried into §3:** build after `E289`; replace its block whole; `rb-mismatch` and
one line in `subsume`; the weight functions and `rb-take`; two-step arm charge; `rb-catoms`
over `refine-atoms`; the marker test in the three term-list helpers; the three list markers;
rows W4A and W4B; W8 on a Pi's codomain; rows W9 to W11B, a cut list of each kind; Phase 88's
twelve needles moved; Phase 94.

**Refusals:** none.

### Prior art

`records/findings.md` at `318bcf24`: `maxSteps`, `deepTerms`, `print_depth`, `print_length`,
`ofLazy`, `Printing Depth` and `MessageData` return 0; `elid` 3, none on printing (`:2701`,
`:4685`, `:4687`); `pretty-print` 5, none on bounding a printed term (`:2265`, `:2297`, `:2490`,
`:2522`, `:4331`). How Lean 4 bounds a printed expression (`pp.maxSteps`, `pp.deepTerms`) and
defers a message (`MessageData.ofLazy`), how OCaml's toplevel bounds a value (`#print_depth`,
`#print_length`), and Rocq's `Printing Depth` stay unpinned: the `research` run the design owes
(`docs/arcs/parts/checker-core-CK51.md:99-106`). The plan leans on none of it.

## 3. Change plan (ordered, commit-sized)

**The order on `lib/typing/kernel.chiral`.** Every element below builds in series, one binary at
a time, and re-takes its lines by text at its step 0.

| element | state at `318bcf24` | touches a text this element edits or reads | what this element does after it |
|---|---|---|---|
| `E276` | building | `ensure-escapes`, which keeps `quote-val`; two `Judg` arms in `diag.chiral` | the line shift |
| `E277` | audited | `infer-app2`, above `subsume` | the line shift |
| `E278` with `E279` | audited, one build | `Neut`'s `n-kcase` and `n-unresolved` | `rb-neut`'s two arms threaded (below); `rb-vw` reads both through its `_` arm |
| `E286`, `E291` | audited | `check-against`, `con-with-targs`, away from `subsume` and the twin | the line shift |
| `E289` | audited, Phase 88 | the twin block, `subsume`'s refusal, Phase 88's twelve mutants | **required first**: the block replaced whole; `subsume`'s three lines to one; Phase 88's MQ1 to MQ12 needles and replacements moved, red sets kept |
| `E290` | audited, Phase 89, after `E289` | `solve-slots` keeps refusal pairs; Phase 88's S2 re-pinned (`docs/elements/specs/E290-constructor-arguments-refusal-reaches-user-SPEC.md:97`) | nothing: each kept refusal is built by `rb-mismatch` under the same budget, and S2's text is `E290`'s |
| `E260` | audited | the `v-pi` and `t-pi` arity | either order. If it landed, `rb-val`'s Pi arm reads `((v-pi q s d c m)` and `(pair (t-pi q (seat r) dt ct m) w3)`, `rb-at`'s `((t-pi q s d c m)` and `(pair (t-pi q (seat r) dt ct m) w3)`, and W8's `v-pi` takes `(qw)` last; if this lands first, `E260`'s census meets those four lines |
| `E287` | audited, Phase 86, after `E260` and `E278` | the comparison sites, away from the twin | the line shift |

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]] (`docs/definitions/working-discipline.md:15-73`): build-new, test,
> promote, generations from the same blob until two consecutive agree, a non-empty check before
> every `cmp`, `(ulimit -s unlimited; …)` on every build, a stop at `C4`. Step 1 touches no
> emission, so the first agreement should be `C1 == C2`; a `C2 == C3` agreement is correct and is
> reported with sizes and the first differing char. Promote only on a green gate.

**Where the build happens.** In a detached worktree of `HEAD` in the session scratchpad, `W`
(`git -C /workspace/chirality worktree add --detach "$W" HEAD`). Every edit, generation, gate run
and suite run happens under `W`.

**The check census**, used at step 1, is `E289`'s (`E289` SPEC `:121-128`) with
`tools/test/samples/e292/w.chiral` in `E289`'s witness's place. Predicted movers: none. `check`
prints a refusal through `dg-msg`, which reads the subject alone
(`docs/arcs/parts/checker-core-CK51.md:54`), and no root under `lib/`, `prog/` or
`tools/test/samples/` builds a type near the budget (the largest written type is 55 nodes,
`:78-80`). The four row sources hold no `compile-main` and the census does not reach them. Any
mover stops the build and is reported with its first diagnostic.

### Step 0: the preconditions, the worktree, the baseline
- **Target:** none in the tree.
- **Check:**
  - `E289` has landed: `docs/elements/ledger.md` reads `built` on its row, `run_phase 88` stands
    in `tools/test/run-tests.sh`, and
    `git grep -nF '(rb-val (ctx-len c) got)' HEAD -- lib/typing/kernel.chiral` prints one line. If
    not, stop and report with nothing written.
  - Phase 94 is still free: no `run_phase 94` at `HEAD`, and no SPEC under
    `docs/elements/specs/` but this one names Phase 94. If taken, use the next number that
    collides with nothing and say so.
  - None of the fourteen names of §2's names row is a def or constructor under `lib/`, `prog/` or
    `tools/` (`git grep -w`).
  - `git -C /workspace/chirality status --short --` over `bin/chirality-bin`,
    `lib/typing/kernel.chiral`, `prog/gate-readback-budget.chiral`,
    `tools/test/readback-budget.sh`, `tools/test/refusal-readback.sh`,
    `prog/gate-refusal-readback.chiral` and `tools/test/samples/e292` prints nothing. Another
    lane's uncommitted line in `tools/test/run-tests.sh` does not stop the build; the land
    carries it. Record each such path.
  - Make `W`; every step below runs in it.
  - **Re-take the targets by text** in `W`'s kernel, each a whole line matching once
    (`grep -nxF`); record each number. A line matching other than once stops the build.
    1. `; E289 (checker-core/CK49): a refusal's read-back. It matches quote-val on every`, the
       block's first line (`E289` SPEC `:182`).
    2. `  (lam (lvl env depth mb) (case mb (none none) ((some d) (some (rb-at lvl env depth d))))))`,
       its last (`:273`).
    3. The span from 1 to 2 equals `E289` SPEC `:182-273` with its four leading spaces removed,
       or that text with `:280-282`'s five-field Pi arms if `E260` landed. Any other difference
       is reported with the lines found and stops the build: this SPEC rewrites that text.
    4. `          (false (ck-err (r-mismatch (subj-none)`,
       `                           (rb-val (ctx-len c) want)` and
       `                           (rb-val (ctx-len c) got)))))))))`, three consecutive lines
       below 2 (`E289` SPEC `:285-286` over `kernel.chiral:1171-1173`).
  - **Re-take Phase 88's needles.** Each of `E289` SPEC `:562-573`'s twelve needles occurs once
    in Phase 88's variant table (`tools/test/refusal-readback.sh`, or the judge if `E289`'s build
    put the table there); record the file and line of each needle and its replacement. A needle
    found other than once stops the build.
  - **Read the arity.** `Value`'s `v-pi` line, `Term`'s `t-pi` line
    (`lib/surface/syntax.chiral:25`) and `Neut`: four Pi fields, or five if `E260` landed;
    `Neut` at five arms; `Value` at 11 arms and `Term` at 17; `KArm`, `REnt`, `VEnt` and
    `RfAtom` as `syntax.chiral:17-19`, `:40` and `kernel.chiral:36` read. Any other shape is
    reported before going on, and the block takes the new arm or field.
  - In `W`, write §4's witness to `tools/test/samples/e292/w.chiral`, compile it with the base
    binary, and run each row under a 1 s deadline: W5 reads exit 0, and every other row reads
    anything but exit 0, a nonzero exit, a signal, the cap or the deadline, as §4's *base*
    column records. A different reading stops the build.
  - In `W`, write §4's row sources to `tools/test/samples/e292/d.chiral`, `c.chiral`,
    `dc.chiral` and `cc.chiral`. Run each with one `bin/chirality check` (contained at 1024 MB),
    one at a time, stopping any run past 120 s: D and C end at the cap, DC and CC read
    `load: type mismatch`. A different reading stops the build.
  - Run the check census under the base binary and keep its records. Save the `gate-check`
    baseline in `W` and record `$BASE`.
- **Size:** 0 lines.

### Step 1: the threaded block, `subsume`, Phase 88's needles, Phase 94
- **Targets and change** (step 0's numbers):
  - `lib/typing/kernel.chiral`, the span 1 to 2 replaced by the block below (K1: 228 lines
    against `E289`'s 92):

    ```
    ; E289 (checker-core/CK49): a refusal's read-back. It matches quote-val on every
    ; arm but the closures, and enters none: a closure under k binders of its own
    ; prints as its body, an index below the local depth kept and any other read
    ; from the closure's environment. It evaluates nothing; a printed body can hold
    ; a redex quote-val would have reduced. ensure-escapes keeps quote-val.
    ; E292 (checker-core/CK51): it spends a weight. A node spends 1, a name or a
    ; string literal 1 more per byte, an arm 1 more per pattern variable, an atom 1.
    ; The first node heavier than what remains reads back as rb-mark, a name no
    ; source can spell, and the weight drops to 0; a list of terms ends after its
    ; first marker, and a list of arms, entries or atoms ends in one marker element
    ; where its next element does not fit, so every cut shows. Every helper returns
    ; (pair term weight), so a refusal costs at most rb-budget nodes however much
    ; sharing its values hold.
    (def rb-budget I64 4096)
    (def rb-half I64 (/ rb-budget 2))
    (def rb-mark-name Str "#(elided)")
    (def rb-mark Term (t-global rb-mark-name))
    (def rb-cut (Pair Term I64) (pair rb-mark 0))
    ; a cut list of arms, entries or atoms ends in one marker element: rb-mark its
    ; term, rb-mark-name its name, the cut element's own kind or operator kept
    (def rb-cut-arms (Pair (List KArm) I64) (pair (cons (karm rb-mark-name 0 rb-mark) nil) 0))
    (def rb-cut-ents (-> EKind (Pair (List REnt) I64)) (lam (k) (pair (cons (rent k rb-mark-name (cons rb-mark nil)) nil) 0)))
    (def rb-cut-atoms (-> SymOp (Pair (List RfAtom) I64)) (lam (op) (pair (cons (r-atom op rb-mark) nil) 0)))
    (def rb-marked (-> Term Bool) (lam (t) (case t ((t-global n) (str-eq n rb-mark-name)) (_ false))))
    ; the weight left after spending c from w, below 0 when c outweighs w. A w below
    ; 0 stays -1 and a c below 0 spends nothing, so w - c never wraps
    (def rb-take (-> I64 I64 I64)
      (lam (w c) (case (<i w 0) (true -1) (false (case (<i c 0) (true w) (false (- w c)))))))
    ; a value's own node; a neutral's is its head's, its spine charged where it is read
    (def rb-vw (-> Value I64)
      (lam (v)
        (case v
          ((v-primty n)    (+ 1 (str-len n)))
          ((v-lit-s x)     (+ 1 (str-len x)))
          ((v-con dn cn a) (+ 1 (+ (str-len dn) (str-len cn))))
          ((v-tcon dn a)   (+ 1 (str-len dn)))
          ((v-ne h sp)     (case h ((n-global n) (+ 1 (str-len n))) ((n-prim n) (+ 1 (str-len n))) (_ 1)))
          (_ 1))))
    ; a body's own node at local depth depth; an index past it is 0, its entry
    ; charged where it is read
    (def rb-tw (-> I64 Term I64)
      (lam (depth t)
        (case t
          ((t-var i)        (case (<i i depth) (true 1) (false 0)))
          ((t-global n)     (+ 1 (str-len n)))
          ((t-prim n)       (+ 1 (str-len n)))
          ((t-primty n)     (+ 1 (str-len n)))
          ((t-lit-s x)      (+ 1 (str-len x)))
          ((t-con dn cn as) (+ 1 (+ (str-len dn) (str-len cn))))
          ((t-tcon dn as)   (+ 1 (str-len dn)))
          (_ 1))))
    (declare rb-val    (-> I64 I64 Value (Pair Term I64)))
    (declare rb-args   (-> I64 I64 (List Value) (Pair (List Term) I64)))
    (declare rb-vents  (-> I64 I64 (List VEnt) (Pair (List REnt) I64)))
    (declare rb-neut   (-> I64 I64 Neut (List Value) (Pair Term I64)))
    (declare rb-spine  (-> Term I64 I64 (List Value) (Pair Term I64)))
    (declare rb-clos   (-> I64 I64 I64 Clos (Pair Term I64)))
    (declare rb-catoms (-> I64 (List RfAtom) (Pair (List RfAtom) I64)))
    (declare rb-at     (-> I64 (List Value) I64 I64 Term (Pair Term I64)))
    (declare rb-any    (-> I64 (List Value) I64 I64 (List Term) (Pair (List Term) I64)))
    (declare rb-arms   (-> I64 (List Value) I64 I64 (List KArm) (Pair (List KArm) I64)))
    (declare rb-mb     (-> I64 (List Value) I64 I64 (Maybe Term) (Pair (Maybe Term) I64)))
    (declare rb-ents   (-> I64 (List Value) I64 I64 (List REnt) (Pair (List REnt) I64)))
    (declare rb-ratoms (-> I64 (List Value) I64 I64 (List RfAtom) (Pair (List RfAtom) I64)))
    (def rb-val
      (lam (lvl w v)
        (let (w0 (rb-take w (rb-vw v)))
          (case (<i w0 0) (true rb-cut) (false (case v
            ((v-type n)      (pair (t-type n) w0))
            ((v-pi q s d c)
              (case (rb-clos lvl w0 1 (vseat-row s)) ((pair r w1)
              (case (rb-val lvl w1 d) ((pair dt w2)
              (case (rb-clos lvl w2 1 c) ((pair ct w3)
                (pair (t-pi q (seat r) dt ct) w3))))))))
            ((v-lam c)       (case (rb-clos lvl w0 1 c) ((pair b w1) (pair (t-lam b) w1))))
            ((v-ne h sp)     (rb-neut lvl w0 h sp))
            ((v-primty n)    (pair (t-primty n) w0))
            ((v-lit-i n)     (pair (t-lit-i n) w0))
            ((v-lit-s x)     (pair (t-lit-s x) w0))
            ((v-con dn cn a) (case (rb-args lvl w0 a) ((pair ts w1) (pair (t-con dn cn ts) w1))))
            ((v-tcon dn a)   (case (rb-args lvl w0 a) ((pair ts w1) (pair (t-tcon dn ts) w1))))
            ((v-refine b cns)
              (case (rb-val lvl w0 b) ((pair bt w1)
              (case (rb-catoms w1 (refine-atoms lvl cns)) ((pair rs w2) (pair (t-refine bt rs) w2))))))
            ((v-row tp es vs)
              (case (rb-vents lvl w0 es) ((pair rs w1)
              (case (rb-args lvl w1 vs) ((pair ts w2) (pair (t-row tp rs ts) w2))))))))))))
    (def rb-args
      (lam (lvl w vs)
        (case vs
          (nil (pair nil w))
          ((cons v r) (case (rb-val lvl w v) ((pair t w1)
            (case (rb-marked t) (true (pair (cons t nil) w1))
              (false (case (rb-args lvl w1 r) ((pair ts w2) (pair (cons t ts) w2)))))))))))
    (def rb-vents
      (lam (lvl w es)
        (case es
          (nil (pair nil w))
          ((cons e r) (case e ((vent k l as)
            (let (w0 (rb-take w (+ 1 (str-len l))))
              (case (<i w0 0) (true (rb-cut-ents k)) (false
                (case (rb-args lvl w0 as) ((pair ts w1)
                (case (rb-vents lvl w1 r) ((pair rs w2) (pair (cons (rent k l ts) rs) w2))))))))))))))
    (def rb-neut
      (lam (lvl w h sp)
        (case h
          ((n-var k)    (rb-spine (t-var (- (- lvl 1) k)) lvl w sp))
          ((n-global n) (rb-spine (t-global n) lvl w sp))
          ((n-prim n)   (rb-spine (t-prim n) lvl w sp))
          ; E278's case neutral: its arms and default as written, over its environment
          ((n-kcase s e ar d)
            (case (rb-val lvl w s) ((pair st w1)
            (case (rb-arms lvl e 0 w1 ar) ((pair at w2)
            (case (rb-mb lvl e 0 w2 d) ((pair dt w3) (rb-spine (t-case st at dt) lvl w3 sp))))))))
          ; E278's unresolved, as quote-neut reads it back
          ((n-unresolved) (rb-spine (t-var -1) lvl w sp)))))
    ; an application spends 1 beside its argument; a spine ends after its first marker
    (def rb-spine
      (lam (head lvl w sp)
        (case sp
          ((nil) (pair head w))
          ((cons v r) (let (w0 (rb-take w 1))
            (case (<i w0 0) (true (pair (t-app head rb-mark) 0)) (false
              (case (rb-val lvl w0 v) ((pair a w1)
                (case (rb-marked a) (true (pair (t-app head a) w1))
                  (false (rb-spine (t-app head a) lvl w1 r))))))))))))
    ; a closure whose first binder lands at level lvl, its body under k binders of its own
    (def rb-clos (lam (lvl w k c) (case c ((clos env body) (rb-at lvl env k w body)))))
    ; refine-atoms builds its atoms whole; each spends 1, its operand nothing more,
    ; and the first that does not fit ends the list in its marker
    (def rb-catoms
      (lam (w ats)
        (case ats
          (nil (pair nil w))
          ((cons a r) (case a ((r-atom op o) (let (w0 (rb-take w 1))
            (case (<i w0 0) (true (rb-cut-atoms op)) (false
              (case (rb-catoms w0 r) ((pair rs w1) (pair (cons a rs) w1))))))))))))
    ; sc-at's walk. An index below depth names a binder of the body and is kept, as is
    ; every index below 0; any other is the entry (i - depth) of the environment, read
    ; back at lvl + depth, the length of the context it lands in, and not walked again.
    ; nth past the end answers what evaluation would.
    (def rb-at
      (lam (lvl env depth w t)
        (let (w0 (rb-take w (rb-tw depth t)))
          (case (<i w0 0) (true rb-cut) (false (case t
            ((t-var i)          (case (<i i depth) (true (pair (t-var i) w0)) (false (rb-val (+ lvl depth) w0 (nth env (- i depth))))))
            ((t-type n)         (pair (t-type n) w0))
            ((t-pi q s d c)
              (case (rb-at lvl env (+ depth 1) w0 (seat-row s)) ((pair r w1)
              (case (rb-at lvl env depth w1 d) ((pair dt w2)
              (case (rb-at lvl env (+ depth 1) w2 c) ((pair ct w3) (pair (t-pi q (seat r) dt ct) w3))))))))
            ((t-lam bd)         (case (rb-at lvl env (+ depth 1) w0 bd) ((pair b w1) (pair (t-lam b) w1))))
            ((t-app f a)
              (case (rb-at lvl env depth w0 f) ((pair ft w1)
              (case (rb-at lvl env depth w1 a) ((pair at w2) (pair (t-app ft at) w2))))))
            ((t-let q v bd)
              (case (rb-at lvl env depth w0 v) ((pair vt w1)
              (case (rb-at lvl env (+ depth 1) w1 bd) ((pair b w2) (pair (t-let q vt b) w2))))))
            ((t-ann tm ty)
              (case (rb-at lvl env depth w0 tm) ((pair mt w1)
              (case (rb-at lvl env depth w1 ty) ((pair yt w2) (pair (t-ann mt yt) w2))))))
            ((t-global n)       (pair (t-global n) w0))
            ((t-prim n)         (pair (t-prim n) w0))
            ((t-primty n)       (pair (t-primty n) w0))
            ((t-lit-i v)        (pair (t-lit-i v) w0))
            ((t-lit-s v)        (pair (t-lit-s v) w0))
            ((t-con dn cn as)   (case (rb-any lvl env depth w0 as) ((pair ts w1) (pair (t-con dn cn ts) w1))))
            ((t-tcon dn as)     (case (rb-any lvl env depth w0 as) ((pair ts w1) (pair (t-tcon dn ts) w1))))
            ((t-case sc arms df)
              (case (rb-at lvl env depth w0 sc) ((pair st w1)
              (case (rb-arms lvl env depth w1 arms) ((pair at w2)
              (case (rb-mb lvl env depth w2 df) ((pair dt w3) (pair (t-case st at dt) w3))))))))
            ((t-refine base ats)
              (case (rb-at lvl env depth w0 base) ((pair bt w1)
              (case (rb-ratoms lvl env depth w1 ats) ((pair rs w2) (pair (t-refine bt rs) w2))))))
            ((t-row tp es vs)
              (case (rb-ents lvl env depth w0 es) ((pair rs w1)
              (case (rb-any lvl env depth w1 vs) ((pair ts w2) (pair (t-row tp rs ts) w2))))))))))))
    (def rb-ents
      (lam (lvl env depth w es)
        (case es
          (nil (pair nil w))
          ((cons e r) (case e ((rent k lb as)
            (let (w0 (rb-take w (+ 1 (str-len lb))))
              (case (<i w0 0) (true (rb-cut-ents k)) (false
                (case (rb-any lvl env depth w0 as) ((pair ts w1)
                (case (rb-ents lvl env depth w1 r) ((pair rs w2) (pair (cons (rent k lb ts) rs) w2))))))))))))))
    (def rb-ratoms
      (lam (lvl env depth w ats)
        (case ats
          (nil (pair nil w))
          ((cons a r) (case a ((r-atom op oper)
            (let (w0 (rb-take w 1))
              (case (<i w0 0) (true (rb-cut-atoms op)) (false
                (case (rb-at lvl env depth w0 oper) ((pair o w1)
                (case (rb-ratoms lvl env depth w1 r) ((pair rs w2) (pair (cons (r-atom op o) rs) w2))))))))))))))
    (def rb-any
      (lam (lvl env depth w ts)
        (case ts
          (nil (pair nil w))
          ((cons x r) (case (rb-at lvl env depth w x) ((pair u w1)
            (case (rb-marked u) (true (pair (cons u nil) w1))
              (false (case (rb-any lvl env depth w1 r) ((pair us w2) (pair (cons u us) w2)))))))))))
    ; an arm spends 1, its constructor name's bytes and 1 per pattern variable, each a
    ; name the printer emits
    (def rb-arms
      (lam (lvl env depth w arms)
        (case arms
          (nil (pair nil w))
          ((cons a r) (case a ((karm cn nv bd)
            (let (w0 (rb-take (rb-take w (+ 1 (str-len cn))) nv))
              (case (<i w0 0) (true rb-cut-arms) (false
                (case (rb-at lvl env (+ depth nv) w0 bd) ((pair b w1)
                (case (rb-arms lvl env depth w1 r) ((pair bs w2) (pair (cons (karm cn nv b) bs) w2))))))))))))))
    (def rb-mb
      (lam (lvl env depth w mb)
        (case mb
          (none (pair none w))
          ((some d) (case (rb-at lvl env depth w d) ((pair b w1) (pair (some b) w1)))))))
    ; one budget per refusal: want reads with at most half of it and got with what
    ; want left, so each side keeps its head unless that head alone outweighs its share
    (def rb-mismatch (-> I64 Value Value Reason)
      (lam (lvl want got)
        (let (wa rb-half)
          (case (rb-val lvl wa want)
            ((pair e w1)
              (case (rb-val lvl (- rb-budget (- wa w1)) got)
                ((pair a w2) (r-mismatch (subj-none) e a))))))))
    ```

    A list of terms ends after its first marker: `rb-args`, `rb-any` and `rb-spine` stop when the
    element they read is the marker, so a cut list holds one marker for what it drops, and an
    element that fit exactly hands weight 0 to the next, which reads back as that one marker. A
    list of arms, entries or atoms ends where its next element does not fit, in one marker
    element: `rb-cut-arms` for `rb-arms`, `(rb-cut-ents k)` for `rb-vents` and `rb-ents`,
    `(rb-cut-atoms op)` for `rb-catoms` and `rb-ratoms`. Its term is `rb-mark`, so no source
    spells it (design `:320`), its name where it has one is `rb-mark-name`, and its kind or
    operator is the cut element's own. It spends nothing and the weight is already 0, so a list
    a kept node holds carries at most one, the bound the design counts (`:130-131`). An element
    whose own term was cut leaves 0, so a list with more elements after it ends in the marker
    element too; a list ends unmarked only when it runs out.
  - **If `E260` landed:** §3's order table gives the four Pi lines and W8's `v-pi`.
  - the three lines of step 0's item 4 replaced by one:
    `          (false (ck-err (rb-mismatch (ctx-len c) want got))))))))`.
  - **Phase 88's needles moved,** in the file step 0 recorded, each red set kept (§4 reasons
    each):

    | mutant | `E289`'s needle | needle | replacement | red set, kept |
    |---|---|---|---|---|
    | MQ1 | `(rb-val (ctx-len c) got)` | `(case (rb-val lvl (- rb-budget (- wa w1)) got)` | `(case (pair (quote-val lvl got) 0)` | G1, G3, G4, G5, G6, G7 |
    | MQ2 | `(rb-val (ctx-len c) want)` | `(case (rb-val lvl wa want)` | `(case (pair (quote-val lvl want) wa)` | G2 |
    | MQ3 | `(rb-val lvl d) (rb-clos lvl 1 c)` | `(case (rb-clos lvl w2 1 c) ((pair ct w3)` | `(case (rb-val (+ lvl 1) w2 (clos-apply c (fresh lvl))) ((pair ct w3)` | G1, G2 |
    | MQ4 | `(seat (rb-clos lvl 1 (vseat-row s)))` | `(case (rb-clos lvl w0 1 (vseat-row s)) ((pair r w1)` | `(case (rb-val (+ lvl 1) w0 (clos-apply (vseat-row s) (fresh lvl))) ((pair r w1)` | G3 |
    | MQ5 | `(t-lam (rb-clos lvl 1 c))` | `(case (rb-clos lvl w0 1 c) ((pair b w1) (pair (t-lam b) w1))` | `(case (rb-val (+ lvl 1) w0 (clos-apply c (fresh lvl))) ((pair b w1) (pair (t-lam b) w1))` | G4, G5 |
    | MQ6 | `(case c ((clos env body) (rb-at lvl env k body)))` | `(case c ((clos env body) (rb-at lvl env k w body)))` | `(pair (t-global "#closure") w)` | P, E1, E2 |
    | MQ7 | `(rb-spine (t-var -1) lvl sp)` | `(rb-spine (t-var -1) lvl w sp)` | `(rb-spine (t-var 0) lvl w sp)` | U |
    | MQ8 | `(nth env (- i depth))` | `(nth env (- i depth))` | `(nth env (- (+ i 1) depth))` | E1, E2 |
    | MQ9 | `(rb-val (+ lvl depth) (nth env` | `(rb-val (+ lvl depth) w0 (nth env` | `(rb-val (+ lvl 1) w0 (nth env` | E2 |
    | MQ10 | `(rb-arms lvl e 0 ar)` | `(rb-arms lvl e 0 w1 ar)` | `(pair (quote-arms lvl e ar) w1)` | G6 |
    | MQ11 | `(rb-mb lvl e 0 d)` | `(rb-mb lvl e 0 w2 d)` | `(pair (quote-dflt lvl e d) w2)` | G7 |
    | MQ12 | `(rb-val (+ lvl depth) (nth env (- i depth)))` | `(rb-val (+ lvl depth) w0 (nth env (- i depth)))` | `(pair (quote-val (+ lvl depth) (nth env (- i depth))) w0)` | G5 |

    Each replacement returns a pair and passes the weight through, so a mutant changes what it
    changed under `E289` and nothing more: MQ1 to MQ5 and MQ10 to MQ12 put evaluation back, which
    happens before any weight is read; MQ6 puts a marker on a closure; MQ7 to MQ9 move an index.
    Every term Phase 88's G, C, P, E1, E2 and U rows read back weighs under 30, and S0 to S2's under
    200, so the budget cuts none of them. MQ8's needle and replacement are `E289`'s unchanged.

  - The gate: `tools/test/samples/e292/w.chiral`, new, §4's witness;
    `tools/test/samples/e292/d.chiral`, `c.chiral`, `dc.chiral` and `cc.chiral`, new, §4's row
    sources; `prog/gate-readback-budget.chiral`, new, Phase 88's judge
    (`prog/gate-refusal-readback.chiral`) with its rows, variants and red sets replaced by §4's,
    its entry `gate-readback-budget-main`, its header listing §4's rows and mutants;
    `tools/test/readback-budget.sh`, new, Phase 88's front end
    (`tools/test/refusal-readback.sh`) with §4's paths, variants and rows.
    `tools/test/run-tests.sh` gains, after the last phase line,
    `run_phase 94 "a refusal's read-back spends a weight budget (E292)" readback-budget.sh`.
    `tools/test/registration.sh` reads the new script; a moved reach census is recorded with
    `--record`.
- **This is the one build step.** Phase 94's rows read the budget and Phase 88's moved needles
  read the threaded text, so the pieces ride in one commit.
- **Build, in `W`:** C1 from `W`'s `bin/chirality-bin` over
  `chirality_blob_file "lib:prog" prog/compiler.prog`, C2 from C1, each under
  `(ulimit -s unlimited; …)`, `[ -s ]` before every `cmp`; C3 and C4 only if needed, then stop.
- **Check, with `CHIRALITY_COMPILE` naming the agreeing generation:** Phase 94 green, every row
  `ok`, each mutant's red set as §4 pins it; Phase 88 green, fifteen rows `ok`, MQ1 to MQ12 at
  `E289`'s pinned sets; Phases 12, 14, 18 and 75 green, as `E289` SPEC `:305-309` names them. The
  check census moves nothing. The full suite matches step 0's baseline plus Phase 94.
- **Promote, in `W`:** the agreeing generation to `W/bin/chirality-bin`; Phases 88 and 94 and the
  suite again with no `CHIRALITY_COMPILE`, green.
- **Land, in the shared tree,** by `E278`'s scratch-index land (`E278` SPEC `:458-491`), its seven
  checks with `L` this element's paths: `lib/typing/kernel.chiral`, `bin/chirality-bin`,
  `prog/gate-readback-budget.chiral`, `tools/test/readback-budget.sh`, the file holding Phase
  88's variants, `tools/test/samples/e292/w.chiral`, `d.chiral`, `c.chiral`, `dc.chiral`,
  `cc.chiral`, `tools/test/run-tests.sh`, and `records/census-readings.md` if `--record` wrote
  it; mode `100755` for the front end, `100644` for every other new path; the message naming
  `E292`; a foreign line in `tools/test/run-tests.sh` carried by its patch. Then
  `git worktree remove "$W"`.
- **Size:** M. Compiler source: `kernel.chiral` the 92-line block replaced by 221 and 3 lines
  by 1 (K1), 34 of them comment lines. The gate: 159 lines of witness (K2), four row sources of
  5 lines, a judge and front end copied from Phase 88's with their tables replaced, about 230
  and 100 lines after `E289`'s estimate (`E289` SPEC `:320-325`); twelve needle rows moved in
  Phase 88's table; one line of `run-tests.sh`. One commit. Commit 1.

### Step 2: the tree reads the change
- **Targets:** `docs/elements/ledger.md:545`, `E292` to `built`, Phase 94 named, its text
  re-pointed to the landed lines (the block, `rb-mismatch`, `subsume`'s one line) and to step 1's
  size, and its check rewritten to §4's rows and mutants with each red set as measured;
  `E289`'s row (`:542`), its citation of `subsume`'s refusal lines re-pointed and its check's
  mutant needles, where it spells them, moved to step 1's table; the roster row
  `checker-core/CK51` (`docs/arcs/checker-core-arc.md:669`) to `built`; a row appended at the
  end of `records/checker-core.md` with the generations' sizes, the census counts and the red
  sets. `docs/definitions/status-ledger.md` moves no rung (design `:96-97`). Each line re-taken
  by text first.
- **Check:** `python3 tools/ledger-lint/ledger-lint.py` shows no new finding on these rows.
- **Land:** step 1's land over these files as `L`, each blob from `$G show "$H:F"` with this step's
  edit made in a scratch directory.
- **Size:** S, docs only. Commit 2.

**Totals:** three steps, two commits, one promotion. Compiler source: one block of 228 lines in
place of 92 and one line in place of three, in one file.

## 4. Conformance gate

- **Baseline:** the `gate-check` baseline saved in `W` at step 0. Phase 94 absent; its paths
  absent. On the base binary (`E289` landed, no budget) the witness reads the *base* column,
  measured over the base kernel at the 1024 MB cap with no deadline (§6, A3): W1, W2, W11A and
  W11B reach the cap; W4A, W4B and W8 run past 4 s; W3 exits 5 in 2.2 s, W6 4 in 1.0 s, W9 4 in
  4.2 s, W10A and W10B 4; W7 dies on signal 11; W5 exits 0. Under the 1 s deadline every row but
  W5 reads other than exit 0, which is all step 0 asks. D and C do not return; DC and CC read
  `load: type mismatch`.
- **Expected:** Phase 94 green on one line, every row `ok`, M0's red set empty, each mutant's red
  set as pinned; Phase 88 green with its moved needles; every other phase as the baseline.
- **Named phase:** 94,
  `run_phase 94 "a refusal's read-back spends a weight budget (E292)" readback-budget.sh`.
- **Form:** Phase 88's (`E289` SPEC `:355-379`). One label file per row; a fresh scratch copy of
  `lib/` per variant with the variant's one edit to `typing/kernel.chiral`, refused unless its
  needle occurs on one line and the file changed; the witness resolved over that `lib/` into a
  blob; the judge compiles each blob through `gj-run-argv` under 120 s, runs every row against
  every ELF as `exec "$0" <"$1"` under 1 s (`dl-ms 1000`), reads a row `ok` on `ran exit 0`
  alone, asserts each mutant source differs from the base, runs M0 green, pins each mutant's
  full red set over the fourteen witness rows, and fails on an empty set. No compiler is built for a
  mutant.
- **The typed-source rows.** D, C, DC and CC are resolved over the shared `lib/` and `prog` and
  compiled by `cc` alone, as Phase 88's S rows (`E289` SPEC `:371-379`): `ok` when the compile
  exits non-zero with no output and its stderr holds `load: type mismatch`, under a 2 s deadline
  (`dl-ms 2000`). d40 reached the cap in 1.4 s and c40 in 1.7 s
  (`docs/arcs/parts/checker-core-CK51.md:314`, `:321`), so a compiler that regressed holds about
  1 GB when the deadline ends the row, under the suite's 3072 MB cap. These rows read the
  compiler under test and no mutant runs them.
- **The rows.** A got is the variable 0 of a context binding it at the type; a want is checked by
  the literal 0, so its got is `I64`, weight 4. Against `want` `I64` the got reads with
  `4096 - (2048 - 2044) = 4092`. A text row's bound is 262,144 bytes.

| row | what | base | after |
|---|---|---|---|
| W1 | a got `(T a40)`, `a40` the `nd` tree shared 40 deep, against `I64`: the mismatch returns | does not return | exit 0 |
| W2 | W1 through `dg-doc` at width 80: the text holds `dg-mismatch-msg`'s head, `expected I64`, `actual (T` and `#(elided)`, under the bound | does not return | exit 0 |
| W3 | against `I64`, a got `T` over 4090 literals (weight 4092) prints no marker, and over 4091 (weight 4093) exactly one | exit 5 | exit 0 |
| W4A | a got `T` over one 1 MB string 4096 times as a literal, through `dg-doc`, under the bound | does not return | exit 0 |
| W4B | a got `T` over a row whose 4096 entries are labelled by that string, through `dg-doc`, under the bound | does not return | exit 0 |
| W5 | a want `W` over 5000 literals (weight 5002) against the got `I64`: the expected term's head is `W` and the actual term is `I64` | exit 0 | exit 0 |
| W6 | a want `W` and a got `G`, each over 2998 literals (weight 3000): each term holds exactly one marker | exit 4 | exit 0 |
| W7 | a got `T` whose first argument is a 5000-byte literal and whose list holds 100,000 more, through `dg-doc`, under the bound | signal 11 | exit 0 |
| W8 | a got Pi whose codomain is a case on its binder with one arm of 100,000 pattern variables, through `dg-doc`, under the bound | does not return | exit 0 |
| W9 | a got Pi whose codomain is a case on its binder with arms `a` binding 0 and `b` binding 5000: `b`'s charge does not fit the 4081 left, and the actual term holds a marker | exit 4 | exit 0 |
| W10A | a got `T` over a value row whose entries are `a` and a 5000-byte label: the label does not fit the 4087 left, and the actual term holds a marker | exit 4 | exit 0 |
| W10B | a got Pi whose codomain is a row term with the same two entries: the label does not fit the 4083 left, and the actual term holds a marker | exit 4 | exit 0 |
| W11A | a got `T` over `I64` refined by 5000 holes: 4085 atoms fit, and the actual term holds a marker | the cap | exit 0 |
| W11B | a got Pi whose codomain is `Bb` refined by 5000 atoms `(< 1)` of weight 2: 2041 fill the 4082 left exactly, the cut falls between atoms, and the actual term holds a marker | the cap | exit 0 |
| D | typed source: an extern of type `(T a40)` checked as `I64` | does not return | `load: type mismatch` |
| C | typed source: an extern of type `(Tag (lam (z) (d40 z)))` over 40 nested local closures, checked as `I64` | does not return | `load: type mismatch` |
| DC, CC | D and C at depth 2 | `load: type mismatch` | `load: type mismatch` |

Each row source opens with `(import "prelude/prelude")`. D's and DC's then read
`(data Tr () (lf) (nd (l Tr) (r Tr)))` and `(data T ((p Tr)) (mk-t (v I64)))`, the extern
`(extern e (T (let (a0 (lf)) (let (a1 (nd a0 a0)) … (let (aN (nd aN-1 aN-1)) aN) …))))` with
`N` 40 or 2, and `(def h I64 e)`. C's and CC's read `(data Tag ((k (-> I64 I64))) (tag (v I64)))`,
the extern `(extern e (Tag (let (d1 (the (-> (w x I64) I64) (lam (x) x))) (let (d2 (the (-> (w x I64) I64) (lam (x) (d1 (d1 x))))) … (lam (z) (dN z)) …))))`
with `N` 40 or 2, each `dk` for `k` above 1 reading `dk-1` twice, and `(def h I64 e)`. `DC` is
written out in full:

```
(import "prelude/prelude")
(data Tr () (lf) (nd (l Tr) (r Tr)))
(data T ((p Tr)) (mk-t (v I64)))
(extern e (T (let (a0 (lf)) (let (a1 (nd a0 a0)) (let (a2 (nd a1 a1)) a2)))))
(def h I64 e)
```

The base column is the twin without a budget: W3's 4093 prints whole, W6's terms hold no marker,
W7 reads back 100,001 arguments and dies on signal 11 at 34 MB in 0.3 s, its cause unmeasured,
W8's arm prints 100,000 names, each through `pp-fresh`'s `length` (`pretty.chiral:85-86`,
`:412-421`), and W5 has no marker to find. W9 to W11B read their lists whole, so neither term
holds a marker; W11A's and W11B's 5000 atoms reach the cap in `doc->str` (PRB-185). In each of those rows
the cut list is the term's last part, so no later position reads back at weight 0 and the marker
the list ends in is the only one the actual term can hold. W11B's atoms weigh 2 and fill the
weight exactly: an atom whose operand alone was cut would show a marker with no list marker.

`tools/test/samples/e292/w.chiral` (K1: `OK` over the threaded kernel; K2: `OK` over the base):

```
; E292: a refusal's read-back spends a weight budget. One row per process: the
; row's label arrives on stdin and the row calls the kernel's check on values no
; typed source writes. A row exits 0 on its pass, 1 when check succeeds, 2 on
; another refusal, 3 on an unknown label, and 4 and up for the reading that
; failed. A read-back that walks past its budget does not return on W1, W2, W4A
; and W4B: the judge's deadline or the arena ends it. A text row's bound is
; 262144 bytes, which no correct reading approaches and each mutant's passes.
; W9 to W11B cut a list of arms, entries or atoms as the term's last part, so
; the marker the list ends in is the only one the actual term can show.
(import "prelude/prelude")
(import "prelude/string")
(import "ports/fd")
(import "prelude/doc")
(import "surface/pretty")
(import "typing/effect-row")
(import "typing/diag")
(import "typing/kernel")

(def i64 Value (v-primty "I64"))
(def one-v Value (v-lit-i 1))
(def sig0 Sig (mk-sig nil nil nil nil nil nil nil nil nil))
(def row-empty Clos (clos nil (t-row false nil nil)))
(def bound I64 262144)
(def mk Str "#(elided)")
; n copies of v before tl, all one value
(declare reps (-> I64 Value (List Value) (List Value)))
(def reps (lam (n v tl) (case (<i 0 n) (false tl) (true (reps (- n 1) v (cons v tl))))))
; n row entries, each labelled l
(declare ents (-> I64 Str (List VEnt) (List VEnt)))
(def ents (lam (n l tl) (case (<i 0 n) (false tl) (true (ents (- n 1) l (cons (vent (ek-region) l nil) tl))))))
; (nd a a) n deep over (lf), each level's a built once: n cells, 2^n leaves unshared
(declare tree (-> I64 Value))
(def tree
  (lam (n) (case (=i n 0) (true (v-con "Tr" "lf" nil))
    (false (let (a (tree (- n 1))) (v-con "Tr" "nd" (cons a (cons a nil))))))))
(def str-of (-> I64 Str) (lam (n) (bytes->str (brepeat (str->bytes "a") n))))
; the markers in s: 0, 1, or 2 for two or more
(def marks (-> Str I64)
  (lam (s) (let (i (str-find s mk))
    (case (<i i 0) (true 0)
      (false (case (<i (str-find-from s mk (+ i 1)) 0) (true 1) (false 2)))))))
(def r80 (-> Reason Str) (lam (m) (doc->str 80 (dg-doc m))))
(def t80 (-> Term Str) (lam (t) (doc->str 80 (pp-term-doc t))))
; a got: the variable 0 of a context binding it at that type, checked against want
(def ck-got (-> Value Value CkR) (lam (got want) (check sig0 (ctx-bind (qw) got (ctx-nil)) seat-none (t-var 0) want)))
; a want: the literal 0 checked against it, so the got is I64
(def ck-want (-> Value CkR) (lam (want) (check sig0 (ctx-nil) seat-none (t-lit-i 0) want)))
(def code (-> CkR I64)
  (lam (r) (case r ((ck-ok u) 1) ((ck-err m) (case m ((r-mismatch w e a) 0) (_ 2))))))
; the refusal's dg-doc text under the bound: 0, or 4 past it
(def under (-> CkR I64)
  (lam (r) (case r ((ck-ok u) 1)
    ((ck-err m) (case m ((r-mismatch w e a) (case (<i (str-len (r80 m)) bound) (true 0) (false 4))) (_ 2))))))
; the markers in a refusal's expected and actual terms as 10 * expected + actual;
; 100 when check succeeds, 200 on another refusal
(def mk-pair (-> CkR I64)
  (lam (r) (case r ((ck-ok u) 100)
    ((ck-err m) (case m ((r-mismatch w e a) (+ (* 10 (marks (t80 e))) (marks (t80 a)))) (_ 200))))))
(def tcon-reps (-> Str I64 Value) (lam (dn n) (v-tcon dn (reps n one-v nil))))
; a got whose expected term holds no marker and whose actual term holds one or
; more: 0, else 4 for none and 5 for any other reading
(def cut-shown (-> CkR I64)
  (lam (r) (let (k (mk-pair r)) (case (<i 0 k) (false 4) (true (case (<i k 10) (true 0) (false 5)))))))
; a Pi over I64 whose codomain is t, under an empty environment
(def pi-to (-> Term Value) (lam (t) (v-pi (qw) (vseat row-empty) i64 (clos nil t))))
; n zeros before tl; n atoms (< 1) before tl
(declare zeros (-> I64 (List I64) (List I64)))
(def zeros (lam (n tl) (case (<i 0 n) (false tl) (true (zeros (- n 1) (cons 0 tl))))))
(declare lt-atoms (-> I64 (List RfAtom) (List RfAtom)))
(def lt-atoms (lam (n tl) (case (<i 0 n) (false tl) (true (lt-atoms (- n 1) (cons (r-atom (s-lt) (t-lit-i 1)) tl))))))

; W1: a got T over the tree 40 deep, against I64: the mismatch returns
(def w1-got (-> I64 Value) (lam (u) (v-tcon "T" (cons (tree 40) nil))))
(def w1 (-> I64 I64) (lam (u) (code (ck-got (w1-got 0) i64))))
; W2: W1 through dg-doc: the head, both sides, a marker, under the bound
(def w2 (-> I64 I64)
  (lam (u)
    (case (ck-got (w1-got 0) i64)
      ((ck-ok x) 1)
      ((ck-err m)
        (let (s (r80 m))
          (case (str-contains s (dg-mismatch-msg (subj-none))) (false 4)
          (true (case (str-contains s "expected I64") (false 5)
          (true (case (str-contains s "actual (T") (false 6)
          (true (case (str-contains s mk) (false 7)
          (true (case (<i (str-len s) bound) (false 8) (true 0)))))))))))))))
; W3: against I64 (4 of want's half, so got reads with 4092), a got of weight 4092
; prints no marker and one of 4093 prints one
(def w3 (-> I64 I64)
  (lam (u)
    (case (=i (mk-pair (ck-got (tcon-reps "T" 4090) i64)) 0) (false 4)
    (true (case (=i (mk-pair (ck-got (tcon-reps "T" 4091) i64)) 1) (false 5) (true 0))))))
; W4A, W4B: one 1 MB string shared 4096 times, as a literal and as a row label
(def w4a (-> I64 I64) (lam (u) (under (ck-got (v-tcon "T" (reps 4096 (v-lit-s (str-of 1048576)) nil)) i64))))
(def w4b (-> I64 I64)
  (lam (u) (under (ck-got (v-tcon "T" (cons (v-row false (ents 4096 (str-of 1048576) nil) nil) nil)) i64))))
; W5: a want of weight 5002 against the got I64: want keeps its head, got reads whole
(def w5 (-> I64 I64)
  (lam (u)
    (case (ck-want (tcon-reps "W" 5000))
      ((ck-ok x) 1)
      ((ck-err m) (case m
        ((r-mismatch w e a)
          (case (case e ((t-tcon dn as) (str-eq dn "W")) (_ false)) (false 4)
          (true (case (case a ((t-primty n) (str-eq n "I64")) (_ false)) (false 5) (true 0)))))
        (_ 2))))))
; W6: want and got each of weight 3000: each term holds exactly one marker
(def w6 (-> I64 I64)
  (lam (u) (case (=i (mk-pair (ck-got (tcon-reps "G" 2998) (tcon-reps "W" 2998))) 11) (true 0) (false 4))))
; W7: a got whose first argument outweighs the budget, 100,000 arguments after it
(def w7 (-> I64 I64)
  (lam (u) (under (ck-got (v-tcon "T" (cons (v-lit-s (str-of 5000)) (reps 100000 one-v nil))) i64))))
; W8: a got Pi whose codomain is a case with one arm of 100,000 pattern variables
(def w8 (-> I64 I64)
  (lam (u)
    (under (ck-got (v-pi (qw) (vseat row-empty) i64
                     (clos nil (t-case (t-var 0) (cons (karm "true" 100000 (t-lit-i 1)) nil) none)))
                   i64))))
; W9: the codomain a case whose second arm, binding 5000 pattern variables, does not fit
(def w9 (-> I64 I64)
  (lam (u)
    (cut-shown (ck-got (pi-to (t-case (t-var 0) (cons (karm "a" 0 (t-lit-i 1)) (cons (karm "b" 5000 (t-lit-i 1)) nil)) none))
                       i64))))
; W10A: a got T over a value row whose second label, 5000 bytes, does not fit
(def w10a (-> I64 I64)
  (lam (u)
    (cut-shown (ck-got (v-tcon "T" (cons (v-row false (cons (vent (ek-region) "a" nil) (ents 1 (str-of 5000) nil)) nil) nil))
                       i64))))
; W10B: the codomain a row term whose second label, 5000 bytes, does not fit
(def w10b (-> I64 I64)
  (lam (u)
    (cut-shown (ck-got (pi-to (t-row false (cons (rent (ek-region) "a" nil) (cons (rent (ek-region) (str-of 5000) nil) nil)) nil))
                       i64))))
; W11A: a got T over I64 refined by 5000 holes, 4085 of which fit
(def w11a (-> I64 I64)
  (lam (u) (cut-shown (ck-got (v-tcon "T" (cons (v-refine i64 (constraint none none (zeros 5000 nil) nil)) nil)) i64))))
; W11B: the codomain Bb refined by 5000 atoms of weight 2; 2041 fill the 4082 left
; exactly, so the cut falls between atoms and no operand holds a marker
(def w11b (-> I64 I64)
  (lam (u) (cut-shown (ck-got (pi-to (t-refine (t-tcon "Bb" nil) (lt-atoms 5000 nil))) i64))))

(def row-exit (-> Str I64)
  (lam (l)
    (case (str-eq l "W1") (true (w1 0))
    (false (case (str-eq l "W2") (true (w2 0))
    (false (case (str-eq l "W3") (true (w3 0))
    (false (case (str-eq l "W4A") (true (w4a 0))
    (false (case (str-eq l "W4B") (true (w4b 0))
    (false (case (str-eq l "W5") (true (w5 0))
    (false (case (str-eq l "W6") (true (w6 0))
    (false (case (str-eq l "W7") (true (w7 0))
    (false (case (str-eq l "W8") (true (w8 0))
    (false (case (str-eq l "W9") (true (w9 0))
    (false (case (str-eq l "W10A") (true (w10a 0))
    (false (case (str-eq l "W10B") (true (w10b 0))
    (false (case (str-eq l "W11A") (true (w11a 0))
    (false (case (str-eq l "W11B") (true (w11b 0)) (false 3))))))))))))))))))))))))))))))
(def compile-main (=> I64 I64)
  (lam (n) (row-exit (bytes->str (read 0 16)))))
```

**The mutants.** Each is a literal patch to the scratch `typing/kernel.chiral`, the witness
recompiled over it. Every needle occurs on one line of the full block (K3) and every mutant
kernel checks with the witness (K4). The red sets are reasoned from step 1's code over each
row's values; the first green run records each set, and a set that differs is reported with each
row's cause before it is pinned. MB1 to MB9 are the design's (`:274-280`), MB3 split with W4 and
MB9 split per kind of list, since a variant is one edit on one line and the three list markers
are three definitions.

| mutant | needle | replacement | breaks | red set |
|---|---|---|---|---|
| M0 | none | none | nothing | empty |
| MB1 | `(true w) (false (- w c))` | `(true w) (false w)` | the weight never spent: no guard cuts | W1, W2, W3, W4A, W4B, W6, W7, W8, W9, W10A, W10B, W11A, W11B |
| MB2 | `(case (<i w0 0) (true rb-cut) (false (case v` | `(case false (true rb-cut) (false (case v` | `rb-val`'s sign test removed: a value node never cuts | W1, W2, W3, W4A, W6, W7 |
| MB3a | `((v-lit-s x)     (+ 1 (str-len x)))` | `((v-lit-s x)     1)` | a literal spends 1 alone | W4A |
| MB3b | `(let (w0 (rb-take w (+ 1 (str-len l))))` | `(let (w0 (rb-take w 1))` | a label's bytes spend nothing | W4B, W10A |
| MB4 | `(case (<i w0 0) (true rb-cut) (false (case v` | `(case (<i w0 1) (true rb-cut) (false (case v` | the sign test read one off: a node leaving 0 is cut | W3 |
| MB5 | `(let (wa rb-half)` | `(let (wa rb-budget)` | `want` given the whole budget | W5, W6 |
| MB6 | `(rb-val lvl (- rb-budget (- wa w1)) got)` | `(rb-val lvl rb-budget got)` | `got` given a fresh budget | W3, W6 |
| MB7 | `(case (rb-marked t) (true (pair (cons t nil) w1))` | `(case false (true (pair (cons t nil) w1))` | a list of values walking on past its marker | W6, W7 |
| MB8 | `(let (w0 (rb-take (rb-take w (+ 1 (str-len cn))) nv))` | `(let (w0 (rb-take w (+ 1 (str-len cn))))` | a pattern variable spending nothing | W8, W9 |
| MB9a | `(pair (cons (karm rb-mark-name 0 rb-mark) nil) 0)` | `(pair nil 0)` | a cut list of arms ends with no marker | W9 |
| MB9b | `(pair (cons (rent k rb-mark-name (cons rb-mark nil)) nil) 0)` | `(pair nil 0)` | a cut list of entries ends with no marker | W10A, W10B |
| MB9c | `(pair (cons (r-atom op rb-mark) nil) 0)` | `(pair nil 0)` | a cut list of atoms ends with no marker | W11A, W11B |

Under MB1 `rb-take` returns `w` whatever it spends, so no guard ever cuts and every row reads its
base column. Under MB2 `rb-val` keeps every value node, but `rb-vents` still refuses a label it
cannot pay and `rb-at` and `rb-arms` still cut, so W4B and W8 hold and W5 reads its want whole
with the got `I64` after it; every list helper keeps its own guard, so W9 to W11B hold. Under
MB3b W10A's 5000-byte label spends 1 and fits, so its list is never cut; W10B's goes through
`rb-ents`, whose charge MB3b leaves. Under MB4 a value node that would leave exactly 0 is cut: W3's 4092
prints a marker; W6 still holds one marker a side; no value node in W9 to W11B leaves 0. Under MB5 `want` reads with 4096: W5's want
spends it all and its got reads as the marker; W6's want fits whole and its got reads with 1096.
Under MB6 W3's 4093 fits in 4096 and W6's got fits; W9 to W11A still cut, and W11B's atoms fill
the 4086 left exactly, 2043 of them, so its cut still falls between atoms. Under MB8 W9's arm
`b` spends 2 and fits, so its list is never cut. Under MB9a to MB9c the cut list ends bare and
each row of that kind holds no marker; W4B and W8 cut a list of the same kinds and read only the
text's length, so they hold. Under MB7 W6's want and got each print about
950 markers after the cut and W7 100,000, about 1.4 MB; W4A's 4095 markers print about 57 KB,
under the bound. MB3a's W7 literal is kept at weight 1 and the 4089 literals after it print
about 30 KB. C rows: none here; the base column is the control.

- **The mutant that must redden:** **MB1**, the weight never spent. W1 reads a got whose `nd`
  tree is 40 cells shared down to 2^40 leaves: the built kernel cuts it at 4092 and the row exits
  0; under MB1 the read-back walks every leaf, the row does not return, and the 1 s deadline ends
  it.
- **Done when:** Phase 94 prints one green line with 18 rows `ok`, M0's red set empty and MB1 to
  MB9c at their pinned sets; Phase 88 prints its green line with MQ1 to MQ12 at their pinned sets
  over the moved needles; the check census moves nothing; and the suite otherwise equals the step
  0 baseline, under the candidate and again under the promoted binary.

## 5. Residue and links

- **Deliberately unbuilt:**
  - `dg-doc`'s two quadratic parts, the binder prefix (design `:135-138`, question 6) and the
    indentation of a deep term (§2): each bounded by about budget² bytes of text, both in
    `E181`'s file and outside the kernel. `display-calculus/A1`, the first consumer of `dg-doc`
    (`docs/arcs/display-calculus-arc.md:211`), meets them.
  - Rendering that text: `doc->str` costs about pieces × bytes through `str-join` and an
    indent's square per broken line through `su-pad-go`, so a refusal that fills the budget
    costs 200 MB to past the 1024 MB cap to show. PRB-185, OPEN, and §6's FLAG: its home is the
    author's call, and this gate's rows W2, W3, W11A and W11B cannot pass the 1 s deadline
    until it closes.
  - The comparison's unshared walk and `ensure-escapes`' `quote-val`: PRB-183,
    `checker-core/CK54` (`docs/arcs/checker-core-arc.md:672`).
  - Control bytes in a printed name and `E278`'s `#unresolved` spelling: PRB-182,
    `checker-core/CK53` (`docs/arcs/checker-core-arc.md:671`).
  - The prior art: the design's owed `research` run (§2, *Prior art*).
- ⚑ *2026-11-08, `records/checker-core.md` CK-17: PRB-184 is FIXED in this SPEC. A cut list of
  arms, row entries or atoms ended with no marker, so W8's reading was a case over its binder
  with the arm gone; step 1's three list markers, rows W9 to W11B and MB9a to MB9c close it, after
  the design's amended rule (`docs/arcs/parts/checker-core-CK51.md:122-124`).*
- **Follow-on:** `checker-core/CK53`, `checker-core/CK54`; `E290`, whose kept refusals the budget
  bounds.
- **Related:** [[arcs/checker-core-arc]], [[arcs/parts/checker-core-CK51]],
  [[arcs/parts/checker-core-CK49]], `E289` (`checker-core/CK49`), `E278` (`checker-core/CK42`),
  `E279`, `E290` (`checker-core/CK50`), `E260` (`checker-core/CK20`), `E287`, `E181`,
  [[banks/render]], [[banks/attack-position]], `records/lenses/problems.md` PRB-158, PRB-182,
  PRB-183, PRB-184, PRB-185, [[working-discipline]].

## 6. Audit, SPEC level, 2026-11-08

**Verdict: BLOCKED.** One author-tier FLAG, below; the SPEC stays `draft`. Read at `HEAD`
`04b7c1dc`. `git diff --stat 318bcf24 HEAD -- lib bin prog tools` touches `E284`'s Phase 79 files
alone, and of those this SPEC cites only `tools/test/run-tests.sh`, re-read at `HEAD`.
`bin/chirality-bin` equals the probe tree's. Probes ran that binary over the SPEC session's base
tree (`e292s/base`, `E289`'s audit kernel) in
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/a292/`, each
compile and each run contained at 1024 MB, one at a time. No compiler was built. Witnesses and
printer probes were compiled and run; every time below includes 0.27 s of containment, an empty
ELF's run.

**Probes, this audit.**

| # | probe | result |
|---|---|---|
| A1 | §3 step 1's block and §4's witness extracted from this file, applied by `e292s/scripts/apply.py --no-e278`, the witness checked | equal to `e292r/`'s copies; `OK`, 94 MB |
| A2 | each needle of the MQ and MB tables counted in the full block and in A1's kernel | each of the 24 once in the block; 21 once in the kernel, MQ7, MQ10 and MQ11 absent there with `E278`'s arms |
| A3 | the witness compiled over the base kernel, each row run with no deadline | §4's *base* column as it now reads |
| A4 | the witness compiled over A1's kernel, M0, each row run | W1, W4A, W4B, W5 and W7 to W10B exit 0 under 0.3 s and 5 MB; W6 exit 0, 1.0 s, 70 MB; W2 exit 0, 2.0 s, 208 MB; W3 exit 0, 2.9 s, 266 MB; W11B exit 0, 2.7 s, 289 MB; W11A killed at the cap after 8.8 s |
| A5 | MB1's and MB2's kernels, the witness over each, the rows that separate them | MB2: W3 exit 5; W4B, W5, W8, W9, W10A, W10B and W11B exit 0. MB1: W3 exit 5, W9, W10A and W10B exit 4, W8 past 6 s, W4B the cap; W5 exit 0 |
| A6 | MB7's W4A; MB3a's W7 | exit 0 in 2.5 s at 458 MB; exit 0 in 1.4 s at 214 MB |
| A7 | the renderer alone: `str-join`, `str-pad`, `pp-term-doc` against `doc->str`, a `t-con` chain by depth | PRB-185's measured line |

⚑ **FLAG, for the author.** A refusal that fills the budget is bounded as a term and cannot be
shown. `doc->str` renders text at a cost quadratic in it (PRB-185): `str-join` copies the text
after every piece and `su-pad-go` builds each indent one copy per byte. Under the built read-back
this gate's W2, W3 and W11B take 2.0 to 2.9 s against the 1 s deadline and W11A reaches the
1024 MB cap (A4), so Phase 94 cannot go green as written. The design claims the evidence is
bounded "on every path, shown or dropped" (`docs/arcs/parts/checker-core-CK51.md:4`).
*Where does a linear renderer go: into `E292`'s scope, `str-join` and `nl-indent` in
`lib/prelude/` with every caller of either, or into a row of its own that `E292` builds after?*
Lowering the budget re-decides design §5 question 3, and a per-row deadline for W2 passes a
200 MB refusal as bounded. This audit's reading is a row of its own ahead of `E292`: the output is
byte-identical, `str-join` serves 14 files under `lib` and `prog`, and the design's §3 bullet on
`dg-doc` is then re-read by a `revisit` with PRB-185 as trigger.

**Fixes in place.**

- **Citation.** Phase 81 is `tools/test/run-tests.sh:418` at `318bcf24` and at `HEAD`; `:419`
  was blank at the first and carries `E284`'s Phase 79 at the second (§2).
- **Code forces.** §2's `dg-doc` row states the rendering cost, measured, in the files that carry
  it; §5 names it with PRB-185.
- **Gate soundness.** Step 0's base check asked each row for its exact *base* reading under a
  1 s deadline, and four of them read the deadline (A3): it now asks W5 for exit 0 and every
  other row for anything but exit 0. §4's base column carries A3's readings: W7 dies on signal
  11, W11A and W11B reach the cap.

**Checked and holding.**

- **MB1 against MB2, the claim tested.** `rb-take` holds the one subtraction, and each of the
  eight guards (`rb-val`, `rb-at`, `rb-vents`, `rb-ents`, `rb-catoms`, `rb-ratoms`, `rb-arms`,
  `rb-spine`) tests the sign of what it returned. No comparison stands apart from the decrement,
  so the design's MB2 has no line to edit. MB1 removes the spend at its one site and no guard
  fires: every row but W5 reddens. MB2 removes `rb-val`'s guard alone and the other seven still
  cut. A5 measured the rows that separate them and both sets read as §4 pins them.
- **The weights.** W3's 4092, W9's 4081, W10A's 4087, W10B's 4083, W11A's 4085, W11B's 4082 and
  2041, and MB6's 4086 and 2043, each recomputed from `rb-vw`, `rb-tw` and the call order.
- **No wrap.** Every weight passed to a guard is `rb-take`'s, `w` in -1 to 4096 and `c` at least
  0 or spending nothing, so `w - c` is at least `-(2^63 - 1)`.
- **The red sets.** MB3b, MB4, MB5, MB6, MB8 and MB9a to MB9c traced row by row and hold. MB7 and
  MB3a hold on exit codes and break on the deadline under today's renderer (A6): MB7 also
  reddens W4A and MB3a W7. Both follow the FLAG's answer, and §4 pins every set from the first
  green run.
- **Citations.** `kernel.chiral:36`, `:900`, `:1171-1173`, `:1456`, `:1569`, `:1570-1574`;
  `prelude.chiral:20-21`, `:78`; `pretty.chiral:66`, `:79`, `:335-338`, `:412-421`;
  `syntax.chiral:17-19`, `:25`, `:40`; `effect-row.chiral:20`; `refine.chiral:11`;
  `ledger.md:542`, `:545`; `checker-core-arc.md:669`, `:671`, `:672`;
  `display-calculus-arc.md:211`; `E289` SPEC `:121-128`, `:181-286`, `:305-309`, `:320-325`,
  `:355-379`, `:562-573`; `E278` SPEC `:458`; `E290` SPEC `:97`; `working-discipline.md:15`;
  `findings.md` at `318bcf24` `:2265`, `:2297`, `:2490`, `:2522`, `:2701`, `:4331`, `:4685`,
  `:4687`; every design cite in §1 to §5.
- **Phase 94** is named by this SPEC and the agent-tier queue alone. **Residue:** every `E#` this
  SPEC names has a ledger row.
- **Prior art.** `records/findings.md` FD-36 §7 (`:546`) records `doc-fits`' own worst case over
  empty texts, a cost apart from PRB-185's; `Strictly Pretty`, `str-join` and `pretty printer`
  return nothing. Lindig's renderer is linear in the document where appending to the output costs
  a constant, which this tree's `str-join` does not give; that source is unpinned and owed beside
  the design's run.

**Next:** the author's answer to the FLAG, then the `revisit` or the new row it names, then this
gate again.
