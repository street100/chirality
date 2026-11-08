---
element: E290
slug: constructor-arguments-refusal-reaches-user
title: **A constructor argument's refusal reaches the user as itself**
design: arcs/parts/checker-core-CK50.md
status: audited
updated: 2026-11-08
---

# E290 SPEC: **A constructor argument's refusal reaches the user as itself**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/checker-core-CK50.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Read at `HEAD` `6dfb5353`. `lib/typing/kernel.chiral` last changed at `45e285fd` and the working
tree's copy equals it; `bin/chirality-bin` is sha256 `c529ea961d037a5e…`. Probes P0 to P2 (end of
file) ran over a `git archive` of `bin`, `lib`, `prog` and `tools/contain` in the session
scratchpad, one `bin/chirality check` at a time under its own 1024 MB containment. No compiler was
built and nothing compiled was run, so every *after* reading in §4 is reasoned, and step 0 and
step 1 run them.

## 1. Deliverable

- **After this runs:** a constructor in infer mode whose type parameter stays unsolved because an
  argument at that parameter's bare field was refused reports that argument's refusal, the first
  by field order among the parameters left unsolved. `jg-ctor-infer-params` stays where no
  unsolved parameter had an argument refused. No verdict changes and `lib/typing/diag.chiral` is
  untouched.
- **Chosen shape:** Shape C (design `docs/arcs/parts/checker-core-CK50.md:178-196`, called at
  `:199-202`, field order across slots at `:207` and `:265-266`). The storage, which the design
  left open (`:219-220`), is a list of slot and refusal pairs beside the slots, in field order: a
  refused argument appends its pair, a later field that solves the slot drops every pair at that
  slot, and the head of what remains is the refusal to report (§2).
- ⚑ **Open to the author's veto: t19's reading.** The design reads `(q3 (h2 e))` as
  `load: type mismatch` (`:271`): an unsolved parameter with no refused argument does not mask one
  that has. The choice stands and step 1 builds it. If vetoed, t19 reads
  `load: cannot infer type parameters of q3`, M6's check becomes the build's code, t19's wanted
  column flips and M6 is replaced by its inverse, through a `revisit` on the design. M7's and
  M8's needles each match once in M6's kernel as well, and neither red set holds t19, so both
  stand under either reading.
- **Non-goals:**
  - The outer context beside the inner reason (shape B, design `:169-176`, §5 question 5). A user
    reading t0's `type mismatch` learns nothing of `bx`'s parameter, since
    `dg-mismatch-msg` prints the mismatch alone (`lib/typing/diag.chiral:364`).
  - A wrong argument count with a refused argument (t9, t15, t20): `E291`, Phase 85, rows a1, a7
    and a8 (`docs/elements/specs/E291-constructors-argument-count-compared-before-SPEC.md:295-300`),
    which builds first.
  - Check mode. The want supplies the parameters there (`kernel.chiral:1278-1284`) and t16 keeps
    its `type mismatch`.

## 2. What the code forces

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `solve-slots`, `lib/typing/kernel.chiral:1327-1343` | it keeps the refusal it drops at `:1342` beside the slots, by a three-state slot or a parallel list (design `:219-220`) | it returns `(List (Maybe Value))` (declare `:498`); `:1342` drops `m` and `:1343` sets the slot on `tc-ok`. A refusal arises only while slot `p` is empty (`:1340-1341`), and a later field at `p` infers again | constrains: a parallel `(List (Pair I64 Reason))` as a ninth parameter, `(pair slots kept)` returned at both `nil` arms (`:1330`, `:1333`). The design's M4 (`:243-244`), a solved slot that keeps its refusal, is a mutant apart from M2 and M3; a three-state slot overwrites the refusal on `tc-ok` by construction, which leaves M4 no single-site form. Over the list M4 is the dropped `kept-drop` call |
| `solve-con-params`, `:1316-1318` | | `(slots-all (solve-slots …))`, declared at `:497` to return `(Maybe (List Value))`; its one caller is `con-with-targs` (`:1288`), and this is the one call of `slots-all` | constrains: it returns `solve-slots`' pair, and `slots-all` moves to the caller, which holds the `cn` that `jg-ctor-infer-params` names |
| `con-with-targs`' `none` arm, `:1288-1290` | the kept refusal is reported where `:1289` refuses today (design `:180-184`) | `E291` moves the arm four columns right inside its count's `true` arm (`E291` SPEC `:172-190`) | constrains: §3 writes the arm against `E291`'s text and step 0 re-takes it |
| a result sum | none named | `tools/test/diag.sh:286-288` (Phase 13) counts `(why Reason)` over `kernel.chiral` and `loader.chiral` and reddens at any count but 8; `sl-ok` is taken (`lib/protocol/apc.chiral:22`) | constrains: no new sum. `Pair` carries the result and the eight containers stay eight |
| new names | | `git grep -w` over `lib`, `prog` and `tools` finds no `kept-snoc`, `kept-drop` or `m6-bare`. `tools/test/row.sh:757-762` and `tools/test/render-doc.sh:451-456` refuse a definition under `lib prog tools` of any name `lib/protocol/render.chiral` or `lib/protocol/render-doc.chiral` defines; neither defines `kept-snoc`, `kept-drop`, a `gcr-` name, or any of `Tag`, `Box`, `P2`, `Ph`, `Q`, `Q2`, `Q3`, `b`, `h2`, `compile-main` that §4's sources define | agrees |
| readers of the span | nothing matches on a refusal's contents (design `:278-283`) | outside `kernel.chiral`, `solve-slots`, `slots-all`, `solve-con-params` and `jg-ctor-infer-params` occur only at `diag.chiral:109` and `:465`. The gates that patch kernel text, Phase 24 (`tools/test/arity.sh:424-436`), `tools/test/membrane.sh:232-262`, `tools/test/linear-mint.sh:489-499` and Phase 58 (`tools/test/effect-row.sh:139-149`), patch other lines | agrees |
| `E291`'s boundary rows | t9, t15 and t20 are `CK52`'s (design `:209`) | a1, a7 and a8 are those inputs; `E291` compares the count first, so this element's arm never sees them and they keep their arity text. Phase 85's M1 puts the count back after the slots (`E291` SPEC `:316`): over this element's kernel a2, a7 and a8 then read their argument's kept refusal where they read `cannot infer type parameters of` before, and each stays red, so M1's pinned set of rows holds | agrees |
| `E289`'s S2 | the build re-pins it (design `:122-125`, `:211`) | S2 is `docs/elements/specs/E289-refusal-reads-back-what-built-SPEC.md:400`, after column `load: cannot infer type parameters of bx`, and its order table names this re-take (`:108`). Its needle is a refuse row in `prog/gate-refusal-readback.chiral` on Phase 81's form (`E289` SPEC `:288-293`; `prog/gate-positivity.chiral:96-101`), at a line `E289`'s build sets. S2 returns at all only because `E289`'s read-back builds the mismatch cheaply (`E289` SPEC `:631-632`) | constrains: this element builds after `E289`, and step 1 re-pins S2 to `load: type mismatch` in the build commit, since the kernel change reddens S2 and the re-pin alone reddens it on the base |
| the gate's form | a check-verdict phase on `arity.sh`'s `load:` pattern (design `:231-237`) | `records/author-calls.md:546` rules every new gate native, and `E291`'s Phase 85 reads the same kind of row, a compile through `cc` with its stderr read (`E291` SPEC `:62-63`, `:225-236`) | constrains: a native Phase 89 on Phase 85's frame |
| the phase number | | registered at `HEAD`: 81 the highest (`tools/test/run-tests.sh:417`); claimed in `docs/elements/specs/`: 72 to 88, 88 by `E289`. `grep -rnE '(Phase\|run_phase) (89\|9[0-9])'` over `docs`, `records`, `tools`, `prog` and `.planning` finds nothing | constrains: Phase 89 |
| the size | 20 to 30 lines (design `:227-230`) | P1: 1,758 lines to 1,770 over `E291`'s text, and the file checks `OK`. With the comment line, 13 lines change in place and 12 are added (the audit's A1) | agrees |
| the row header | the design's probes open with `CK49`'s N1 and N2 | after `E7` they read `load: not strictly positive: f` (`E291` SPEC `:367`, A4) | constrains: §4's header drops them. P0 re-measured all fourteen rows without them on `c529ea96`; each reads the design's *today* column |

- **Constraints carried into §3:** the build order with `E291` and `E289` first; the parallel list
  and its two helpers; no new sum; the arm on `E291`'s text; S2's re-pin in the build commit;
  Phase 89 native.
- **Refusals:** none.

### Prior art

`records/findings.md` holds FD-1 to FD-175. Its headings were queried for implicit, elaborat,
GHC, Agda, Lean, diagnos, refusal, bidirection and unif; none pins how a published checker words
an argument that fails while implicit arguments are solved. FD-14 (`records/findings.md:142`)
stays the nearest: a checker that derives its state stops at its first refusal, and this element
reports one. How GHC, Lean 4 and Agda word it, and whether they wrap it in the outer context,
stays owed research (design `:133-134`), a `research` run and an `FD` row, non-blocking.

## 3. Change plan (ordered, commit-sized)

**The order on `lib/typing/kernel.chiral`.** Every element below builds in series, one binary at a
time, and re-takes its lines by text at its step 0. This element builds last of them.

| element | state at `6dfb5353` | touches a text this element edits or reads | what this element does after it |
|---|---|---|---|
| `E7`, `E275` | built | no | nothing |
| `E276` | building | no: `:531`, six declares after `:543`, `infer-let3`, edits past `:1447` | the line shift |
| `E277` | audited | no: `infer-app2`. It reads `solve-slots` once and keys on pass or fail (`E277` SPEC `:809-811`), which holds (design §5 question 3) | the line shift |
| `E278` with `E279` | audited | no: `Neut`, the quote walks | the line shift |
| `E286` | audited | no: `check-against`, `check-case`, `check-let` | the line shift |
| `E291` | audited, Phase 85 | `con-with-targs`, whose `none` arm this element rewrites | **required first**: the arm as `E291` writes it; Phase 85's a1, a7 and a8 keep their arity text |
| `E287` | audited, Phase 86 | no: the comparison sites; its needles on `con-with-targs`' `(case (str-eq dn dn2)` lines carry their arm text (`E287` SPEC `:52`) and this element leaves those lines alone | the line shift |
| `E289` | audited, Phase 88 | Phase 88's S2 | **required first**: S2 re-pinned in step 1 |
| `E260`, `E261`, `E269`, `E270`, `E271` | audited, another claim's kernel queue | no: none of their SPECs names this span | the line shift |

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]] (`docs/definitions/working-discipline.md:15-73`): build-new, test,
> promote, generations from the same blob until two consecutive agree, a non-empty check before
> every `cmp`, `(ulimit -s unlimited; …)` on every build, a stop at `C4`. Step 1 touches no
> emission, so the first agreement should be `C1 == C2`; a `C2 == C3` agreement is correct and is
> reported with sizes and the first differing char. Promote only on a green gate.

**Where the build happens.** In a detached worktree of `HEAD` in the session scratchpad, `W`
(`git -C /workspace/chirality worktree add --detach "$W" HEAD`). Every edit, generation, gate run
and suite run happens under `W`. Every call of `bin/chirality-bin` runs under
`tools/contain/contain.sh` at the cap the dispatching session sets, one heavy job at a time; a
generation the cap kills is reported with its peak.

**The check census**, used at step 1. Every root holding `^(def compile-main` under `lib/`,
`prog/` and `tools/test/samples/` of `W`, less symlinks, through `bin/chirality check` under the
base binary; a root's record is its exit and first diagnostic line. Only a root whose base record
holds `cannot infer type parameters of` can move, since the change reaches only that refusal.
Those roots are re-checked under the candidate. Predicted movers: t0, t2, t5, t12, t13, t14, t17
and t19 of `tools/test/samples/e290/`, each from its *today* column to its *wanted* one, and
nothing else (`E291`'s t11 keeps `of ph`). Any other mover stops the build and is reported with
its first diagnostic.

### Step 0: the preconditions, the worktree, the baseline
- **Target:** none in the tree.
- **Check:**
  - `E291` and `E289` have landed: `git grep -n 'run_phase 85' HEAD -- tools/test/run-tests.sh`
    and the same for `run_phase 88` print lines, and both ledger rows read `built`. If not, stop
    and report with nothing written.
  - `git -C /workspace/chirality status --short --` over `bin/chirality-bin`,
    `lib/typing/kernel.chiral`, `prog/gate-ctor-refusal.chiral`, `tools/test/ctor-refusal.sh`,
    `tools/test/samples/e290`, `prog/gate-refusal-readback.chiral` and
    `tools/test/refusal-readback.sh` prints nothing. Another lane's uncommitted edit in a text file
    this element commits does not stop the build; the land carries it. At `6dfb5353` that is
    `tools/test/run-tests.sh`, which carries `run_phase 46`. Record each such path.
  - Phase 89 is still free: no `run_phase 89` at `HEAD` and none claimed in
    `docs/elements/specs/`. If taken, use the next number that collides with nothing and say so.
  - No def `kept-snoc`, `kept-drop` or `m6-bare` under `lib/`, `prog/` or `tools/` (`git grep -w`).
  - **Re-take the targets by text.** Each line matches exactly once as a whole line in `W`'s
    kernel (`grep -nxF`); record its number beside the `HEAD` number here. A line that matches
    other than once stops the build and is reported with the text found.
    1. `(declare solve-con-params (-> Sig Ctx Value I64 (List Field) (List Term) (Maybe (List Value))))` (`:497`)
    2. `(declare solve-slots     (-> Sig Ctx Value I64 (List Field) (List Term) (List (Maybe Value)) (List (Maybe Value))))` (`:498`)
    3. `(declare slots-all       (-> (List (Maybe Value)) (Maybe (List Value))))` (`:502`)
    4. `                       (none (tc-err (r-judged (subj-ctor cn) (jg-ctor-infer-params))))` and
       `                       ((some targs) (con-check sig c amb dn cn args targs fields)))))))))))`,
       the arm as `E291` writes it (`E291` SPEC `:189-190`; `:1289-1290` at `HEAD`, four columns left)
    5. `; (bare-param), by inferring the matching arg's type; None if any param unsolved.` (`:1315`)
    6. `    (slots-all (solve-slots sig c amb np fields args (slots-init np)))))` (`:1318`)
    7. `(def solve-slots` (`:1327`), and its seven lines `:1328`, `:1330`, `:1333`, `:1338`,
       `:1340`, `:1342`, `:1343`, the left column of §3 step 1's solve-slots list
  - **Read S2's needle.** `grep -nF 'cannot infer type parameters of bx'` over
    `prog/gate-refusal-readback.chiral` and `tools/test/refusal-readback.sh`: record every hit.
    At least one, S2's refuse row; none stops the build and is reported.
  - In `W`, write §4's fourteen sources under `tools/test/samples/e290/` and check each on the base
    binary: each reads its *today* column in §4. A different reading stops the build.
  - Run the check census under the base binary and keep its records. Save the `gate-check`
    baseline in `W` and record `$BASE`, the commit `W` was made at.
- **Size:** 0 lines.

### Step 1: the kept refusal, S2's re-pin, Phase 89
- **Targets and change** (numbers at `6dfb5353`; use step 0's):
  - `lib/typing/kernel.chiral`, the declares: line 1 becomes
    `(declare solve-con-params (-> Sig Ctx Value I64 (List Field) (List Term) (Pair (List (Maybe Value)) (List (Pair I64 Reason)))))`;
    line 2 becomes
    `(declare solve-slots     (-> Sig Ctx Value I64 (List Field) (List Term) (List (Maybe Value)) (List (Pair I64 Reason)) (Pair (List (Maybe Value)) (List (Pair I64 Reason)))))`;
    after line 3, two lines:
    ```
    (declare kept-snoc       (-> (List (Pair I64 Reason)) I64 Reason (List (Pair I64 Reason))))
    (declare kept-drop       (-> (List (Pair I64 Reason)) I64 (List (Pair I64 Reason))))
    ```
  - `con-with-targs`, the two lines of item 4 replaced by six:
    ```
                           ((pair slots kept)
                             (case (slots-all slots)
                               (none (case kept
                                       (nil (tc-err (r-judged (subj-ctor cn) (jg-ctor-infer-params))))
                                       ((cons k kr) (case k ((pair p m) (tc-err m))))))
                               ((some targs) (con-check sig c amb dn cn args targs fields)))))))))))))
    ```
  - The comment above `solve-con-params`, item 5 in place:
    `; (bare-param); a refused arg is kept, by field order, until its slot is solved.`
  - `solve-con-params`' body, item 6 in place:
    `    (solve-slots sig c amb np fields args (slots-init np) nil)))`
  - Before `(def solve-slots`, six lines:
    ```
    (def kept-snoc
      (lam (kept p m) (case kept (nil (cons (pair p m) nil))
        ((cons k kr) (cons k (kept-snoc kr p m))))))
    (def kept-drop
      (lam (kept p) (case kept (nil nil)
        ((cons k kr) (case k ((pair p2 m) (case (=i p p2) (true (kept-drop kr p)) (false (cons k (kept-drop kr p))))))))))
    ```
  - `solve-slots`, seven lines in place:

    | `HEAD` | becomes |
    |---|---|
    | `:1328` `  (lam (sig c amb np fields args slots)` | `  (lam (sig c amb np fields args slots kept)` |
    | `:1330` `      (nil slots)` | `      (nil (pair slots kept))` |
    | `:1333` `          (nil slots)` | `          (nil (pair slots kept))` |
    | `:1338` `… (true  (solve-slots sig c amb np frest arest slots))` | `… (true  (solve-slots sig c amb np frest arest slots kept))` |
    | `:1340` `… ((some x) (solve-slots sig c amb np frest arest slots))` | `… ((some x) (solve-slots sig c amb np frest arest slots kept))` |
    | `:1342` `… ((tc-err m)   (solve-slots sig c amb np frest arest slots))` | `… ((tc-err m)   (solve-slots sig c amb np frest arest slots (kept-snoc kept p m)))` |
    | `:1343` `… ((tc-ok ty u) (solve-slots sig c amb np frest arest (slot-set slots p ty)))))))))))))))))` | `… ((tc-ok ty u) (solve-slots sig c amb np frest arest (slot-set slots p ty) (kept-drop kept p)))))))))))))))))` |

    Each keeps its leading whitespace; `…` stands for it. P1 applied exactly this text over
    `E291`'s and the file checks `OK`.
  - Phase 88's S2: every hit step 0 recorded, `cannot infer type parameters of bx` replaced by
    `type mismatch`, so the row's needle reads `load: type mismatch` and the judge's header line
    for S2 says so. `tools/test/samples/e289/s2.chiral` is unchanged.
  - Phase 89: `tools/test/samples/e290/`, §4's fourteen sources; `prog/gate-ctor-refusal.chiral`,
    new, a raw entry module on `lib/evidence/gate-judge.chiral`, its entry
    `gate-ctor-refusal-main`, every name `gcr-` prefixed, its header listing §4's rows and
    mutants, on the frame of `prog/gate-ctor-arity.chiral` as `E291` lands it
    (`E291` SPEC `:225-229`), itself on `prog/gate-positivity.chiral`;
    `tools/test/ctor-refusal.sh`, new, mode `100755`, its front end on the frame of
    `tools/test/ctor-arity.sh` (`E291` SPEC `:230-235`), `MOD="typing/kernel.chiral"`, its
    `mutant` taking one or more needle and replacement pairs applied in order, each refused unless
    its needle matches once in the file as it then stands and the file changed.
    `tools/test/run-tests.sh` gains, after the last phase line:
    `run_phase 89 "a constructor argument's refusal reaches the user as itself (E290)" ctor-refusal.sh`.
    `tools/test/registration.sh` reads the new script; a moved reach census is recorded with
    `--record` (`registration.sh:31-33`).
- **One build step.** Phase 89's moved rows and Phase 88's re-pinned S2 are red on the base binary,
  so the gate, the re-pin and the kernel change land together.
- **Build, in `W`:** C1 from `W`'s `bin/chirality-bin` over
  `chirality_blob_file "lib:prog" prog/compiler.prog`, C2 from C1, each under
  `(ulimit -s unlimited; …)`, `[ -s ]` before every `cmp`; C3 and C4 only if needed, then stop.
- **Check, with `CHIRALITY_COMPILE` naming the agreeing generation:** Phase 89 green, every row
  `ok`, M0 empty and M1 to M8 at §4's red sets. Phase 88 green with S2 re-pinned. Phase 85 green,
  unchanged. Phase 13 green, its `(why Reason)` count still 8. Phase 24 green at its step-0 counts.
  Phase 58 green; if its `prose-lint` row moved, re-record with `tools/test/effect-row.sh --record`
  and confirm that row alone changed in `corpus.tsv`. The full suite matches step 0's baseline plus
  Phase 89. The check census moves only the predicted movers. `tools/test/registration.sh` green
  with `ctor-refusal.sh` dispatched.
- **Promote, in `W`:** the agreeing generation to `W/bin/chirality-bin`; Phases 89, 88 and 85 and
  the suite again with no `CHIRALITY_COMPILE`, green.
- **Land, in the shared tree:** `E276`'s land, steps 1 to 7
  (`docs/elements/specs/E276-lets-inferred-type-does-not-SPEC.md:289-338`), with `L` the list
  `lib/typing/kernel.chiral`, `bin/chirality-bin`, `prog/gate-ctor-refusal.chiral`,
  `tools/test/ctor-refusal.sh`, every file under `tools/test/samples/e290/`,
  `prog/gate-refusal-readback.chiral`, `tools/test/refusal-readback.sh` if step 0 found a hit in
  it, `tools/test/run-tests.sh`, `tools/test/samples/e39/corpus.tsv` if re-recorded, and
  `records/census-readings.md` if `--record` wrote it; `-m "E290"` on the `update-ref`; `100755`
  for `tools/test/ctor-refusal.sh`. Then `git worktree remove "$W"`.
- **Size:** S in source. `kernel.chiral`: 13 lines changed in place and 12 added (A1). Phase 88:
  one needle and one header line in place. The gate: about 200 lines of judge, about 90 of front
  end, fourteen sources of 13 lines each, one line of `run-tests.sh`. Commit 1.

### Step 2: the tree reads the change
- **Target:** `docs/elements/ledger.md`, `E290`'s row (`:543`) to `built`, Phase 89 named, its
  citations re-taken (`solve-slots` and `con-with-targs` as they then stand); the roster row
  `checker-core/CK50` (`docs/arcs/checker-core-arc.md:668`) to `built`;
  `records/lenses/problems.md`, PRB-170's `state:` to `FIXED` (`:2359-2369`), its `owner:` line
  naming `E290` and Phase 89, each edited in place with no line added; a row appended at the end
  of `records/checker-core.md` with the generations' sizes, the census's counts and movers, the
  eight red sets and S2's re-pin.
- **Land:** step 1's land over these four files as `L`, commit 1 in place of `$BASE`, with check 2
  dropped and each blob built from `$H`'s version with this step's edit made to it in a scratch
  directory, as `E276`'s step 2 lands (its `:357-363`).
- **Size:** S, docs only. Commit 2.

**Totals:** three steps, two commits, one promotion. Compiler source 25 lines over one file.

## 4. Conformance gate

- **Baseline:** no Phase 89. Phase 88 green with S2 at `load: cannot infer type parameters of bx`.
  The fourteen sources read the *today* column below on the base binary (P0, on `c529ea96`; step 0
  re-reads them on the binary `E289` promotes).
- **Expected:** Phase 89 green on one line: fourteen rows `ok`, M0 empty, M1 to M8 at their red
  sets. Phase 88 green with S2 at `load: type mismatch`. Every other phase as the baseline.
- **Named phase:** Phase 89, `tools/test/ctor-refusal.sh`, judged by
  `prog/gate-ctor-refusal.chiral`.
- **Form:** as Phase 85. A refuse row is `ok` when the row's compile through `cc` fails with no
  output and its stderr holds the row's text (`ex-has`, `prog/gate-positivity.chiral:96-101`); an
  admit row is `ok` on `ran exit 0` with output non-empty. Each mutant is a compiler built from
  `prog/compiler.prog` over a scratch `lib/` with its edits to `typing/kernel.chiral`, run over
  every row, its source asserted to differ from the base, its whole red set pinned; the eight build
  serially. The first green run records each set; a set that differs from the table is reported
  with each row's reading before it is pinned.

**The sources.** Each is `tools/test/samples/e290/<row>.chiral`: these ten lines, then one
comment line naming the row, the row's def, and `(def compile-main (=> I64 I64) (lam (n) 0))`.

```
(import "prelude/prelude")
(data Tag ((k (-> I64 I64))) (tag (v I64)))
(data Box ((a (type 0))) (bx (x a)))
(data P2 ((a (type 0))) (p2 (x a) (y a)))
(data Ph ((a (type 0))) (ph (x I64)))
(data Q ((a (type 0)) (b (type 0))) (q (x b) (y a)))
(data Q2 ((a (type 0)) (b (type 0))) (q2 (x a) (y a)))
(data Q3 ((a (type 0)) (b (type 0))) (q3 (x b)))
(extern e (-> (w x I64) (Tag (lam (z) 1))))
(def h2 (-> (w y I64) I64) (lam (y) y))
```

| row | def | today (P0) | wanted |
|---|---|---|---|
| t0 | `(def b I64 (case (bx (h2 e)) ((bx v) v)))` | `load: cannot infer type parameters of bx` | `load: type mismatch` |
| t2 | `(def b I64 (case (bx (lam (z) z)) ((bx v) 0)))` | `… of bx` | `load: cannot infer an un-annotated lambda` |
| t5 | `(def b I64 (case (bx nil) ((bx v) 0)))` | `… of bx` | `load: cannot infer type parameters of nil` |
| t12 | `(def b I64 (case (p2 (lam (z) z) (h2 e)) ((p2 u v) 0)))` | `… of p2` | `load: cannot infer an un-annotated lambda` |
| t13 | `(def b I64 (case (q (h2 e) (lam (z) z)) ((q u v) 1)))` | `… of q` | `load: type mismatch` |
| t14 | `(def b I64 (case (q (lam (z) z) (h2 e)) ((q u v) 1)))` | `… of q` | `load: cannot infer an un-annotated lambda` |
| t17 | `(def b I64 (case (bx (bx (h2 e))) ((bx v) 1)))` | `… of bx` | `load: type mismatch` |
| t19 | `(def b I64 (case (q3 (h2 e)) ((q3 u) 1)))` | `… of q3` | `load: type mismatch` ⚑ the author's veto (§1) |
| t18 | `(def b I64 (case (q2 (lam (z) z) 3) ((q2 u v) 1)))` | `load: cannot infer type parameters of q2` | as today |
| t11 | `(def b I64 (case (ph 1) ((ph v) v)))` | `load: cannot infer type parameters of ph` | as today |
| t4 | `(def b I64 (case (p2 (h2 e) 3) ((p2 u v) v)))` | `load: type mismatch` | as today |
| t3 | `(def b I64 (case (p2 (lam (z) z) h2) ((p2 f g) (g 1))))` | compiled | compiled |
| t7 | `(def b I64 (case (p2 h2 (lam (z) z)) ((p2 f g) (g 1))))` | compiled | compiled |
| t8 | `(def b I64 (case (bx 7) ((bx v) v)))` | compiled | compiled |

The wanted column, traced over §3's code. t0, t2: one field at slot 0, its refusal kept, the slot
empty, the head reported. t5: `nil` has no field, so its own slot stays empty with nothing kept
and it reports `of nil`; `bx` keeps that refusal. t12: two pairs at slot 0, the first heads. t13:
field `x` is at slot 1 and comes first, so `(1, mismatch)` heads `(0, lambda)`; t14 mirrors it.
t17: the inner `bx` returns the mismatch and the outer keeps it. t19: slot 0 is empty with nothing
kept and slot 1 holds the mismatch; the head is the mismatch. t18: `3` solves slot 0 and drops the
lambda's pair; slot 1 has no field, nothing is kept, and `jg-ctor-infer-params` stays. t4: `3`
solves the slot, the pair drops, and `con-check` re-checks `(h2 e)` as today. t3: `h2` solves slot
0 after the lambda's refusal, the pair drops, and `con-check` passes the lambda in check mode.

**The mutants.** Each needle matches one line, once, in P1's kernel; each mutant kernel differs
from it and checks `OK` (P2; M7 and M8 the audit's A2). The red sets are reasoned over §3's code.

| mutant | needle and replacement, in order | breaks | red set |
|---|---|---|---|
| M0 | none | nothing | empty |
| M1, today's `:1342` | `(kept-snoc kept p m)` to `kept` | the refusal dropped | t0 t2 t5 t12 t13 t14 t17 t19, each reading `cannot infer type parameters of` its constructor (t5 `of bx`) |
| M2, shape A | `((tc-err m)   (solve-slots sig c amb np frest arest slots (kept-snoc kept p m)))` to `((tc-err m)   (pair slots (cons (pair p m) nil)))` | the walk stops at the first refusal | t3 t18, each reading the lambda's refusal. t4 reads `type mismatch` either way |
| M3, the last refusal at a slot | `(kept-snoc kept p m)` to `(kept-snoc (kept-drop kept p) p m)` | a later refusal replaces the first | t12, reading `type mismatch` |
| M4, a solved slot keeps its refusal | `(kept-drop kept p)` to `kept` | the pair outlives its slot | t18, reading the lambda's refusal. t3, t4 and t7 solve every slot and never read the list |
| M5, parameter order | `    ((cons k kr) (cons k (kept-snoc kr p m))))))` to `    ((cons k kr) (case k ((pair p2 m2) (case (<i p p2) (true (cons (pair p m) kept)) (false (cons k (kept-snoc kr p m))))))))))` | the list ordered by slot; within a slot the first stays first | t13 t14, each reading the other refusal |
| M6, an empty slot with no refusal masks | `(def con-with-targs` to `(declare m6-bare (-> (List (Maybe Value)) (List (Pair I64 Reason)) I64 Bool)) (def m6-bare (lam (slots kept i) (case slots (nil false) ((cons x r) (case x ((some v) (m6-bare r kept (+ i 1))) (none (case (=i (llen (Pair I64 Reason) (kept-drop kept i)) (llen (Pair I64 Reason) kept)) (true true) (false (m6-bare r kept (+ i 1)))))))))) (def con-with-targs`; then `((cons k kr) (case k ((pair p m) (tc-err m))))` to `((cons k kr) (case (m6-bare slots kept 0) (true (tc-err (r-judged (subj-ctor cn) (jg-ctor-infer-params)))) (false (case k ((pair p m) (tc-err m))))))` | `jg-ctor-infer-params` whenever some empty slot kept nothing | t19, reading `of q3`. t13 and t14 keep a pair at both empty slots |
| M7, a solved argument leaves its slot empty | `(slot-set slots p ty) (kept-drop kept p)` to `slots (kept-drop kept p)` | the `tc-ok` arm forgets the slot's refusal and drops the type that solves it | t3 t4 t7 t8: t3 and t4 read `cannot infer type parameters of p2`, t7 the lambda's refusal (its lambda now meets an empty slot), t8 `cannot infer type parameters of bx`. t18 reads `of q2` either way; every other row has no `tc-ok` at a bare field |
| M8, the fallback names another judgment | `(nil (tc-err (r-judged (subj-ctor cn) (jg-ctor-infer-params))))` to `(nil (tc-err (r-judged (subj-ctor cn) (jg-ctor-other-data))))` | the `nil` arm's refusal | t5 t11 t18, each reading `<ctor> checked against a different data type` (`lib/typing/diag.chiral:463`), t5 with `nil`. Every other row reports a kept pair or reaches `con-check` |

The design's M1 to M6 (`:238-244`) are the first six, their red sets as the design pins them.
M7 and M8 reach the rows that hold the claim that no verdict and no other reason moves. M7 is a
slip in the one line step 1 rewrites, `:1343`, and it moves three verdicts; t4, t7 and t8 are the
rows that hold them. M8 follows Phase 24's M5 and M6, which revert a refusal to an arm that
survives so the mutant still compiles (`tools/test/arity.sh:424-436`). A mutant compiler checks
each row's import closure, here `lib/prelude/prelude.chiral` alone, and its eleven defs build no
constructor of its three parameterised types, `Pair`, `Maybe` and `List` (`:20-29`), so M7
reaches no refusal outside the row.

Every row is reddened by at least one mutant: t4, t7 and t8 by M7, t11 by M8, each other row as
the table gives.

- **The mutant that must redden:** **M1**, today's drop at `:1342`. t0 checks `(bx (h2 e))`: the
  built kernel keeps the mismatch at slot 0 and reports it; under M1 the slot stays empty with
  nothing kept and the row reads `cannot infer type parameters of bx`.
- **Done when:** Phase 89 prints one green line with fourteen rows `ok`, M0 empty and M1 to M8 at
  their pinned sets, Phase 88 reads S2 as `load: type mismatch`, the check census moves only the
  eight predicted rows, and the suite otherwise equals the step 0 baseline, under the candidate and
  again under the promoted binary.

## 5. Residue and links

- **Deliberately unbuilt:**
  - The outer context beside the inner reason (shape B, design §5 question 5): `Reason` holds no
    cause. A second rewrap site whose inner reason is the cause reopens this through `revisit`.
  - t9, t15 and t20: `E291`, which builds first.
  - t19's reading stands under the author's veto (§1).
  - How published checkers word this refusal: owed research (§2 *Prior art*).
  - Probes P0 to P2 live in the session scratchpad; archiving them in `records/probes/` is the
    session's.
- **Follow-on:** none new. `E291` and `E289` land before this element.
- **Related:** [[arcs/parts/checker-core-CK50]], [[arcs/parts/checker-core-CK49]],
  [[arcs/parts/checker-core-CK52]], [[arcs/checker-core-arc]], `E289`, `E291`, `E277`, `E276`,
  `records/lenses/problems.md` PRB-170, PRB-172.

## Probes, this SPEC

`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/e290s/`:
`tree/` the archive, `scripts/apply.py` (P1), `scripts/muts.py` (P2), `scripts/rows.py` (P0's
sources).

| # | probe | result |
|---|---|---|
| P0 | §4's fourteen sources, written by `scripts/rows.py` from §4's text, on `c529ea96` | each reads its *today* column; peaks 5 to 16 MB |
| P0b | the design audit's t9, t15, t16 and t20 (`records/probes/session-5ac3cc62.tar.xz`, `ck50a/p/`) with N1 and N2 removed | t9, t15, t20 `cannot infer type parameters of` their constructor; t16 `type mismatch` |
| P1 | `E291` step 1's two code blocks (`E291` SPEC `:172-201`) applied to `HEAD`'s kernel by text, 1,757 lines to 1,758; then §3 step 1's kernel edits, the comment line aside, 1,758 to 1,770; `bin/chirality check lib/typing/kernel.chiral` | `OK`, 80 MB, 1 s |
| P2 | M1 to M6 applied to P1's kernel by their needles, each counted once on one line | each differs from P1's file and checks `OK`, 80 to 84 MB |

## Audit, SPEC level, 2026-11-08

**Verdict: PASS.** Read at `HEAD` `6ca28431`. `git diff --stat 6dfb5353 HEAD -- lib prog bin tools`
touches `lib/protocol/render.chiral`, three `prog/scriba/` files, `tools/contain/contain.sh` and
five `tools/test/` files, and of those this SPEC cites only `row.sh` and `render-doc.sh`, re-read
at `HEAD`. `lib/typing/kernel.chiral` is unchanged since `45e285fd` and `bin/chirality-bin` is
sha256 `c529ea961d037a5e…`. Probes on that binary over the SPEC session's archive, one
`bin/chirality check` at a time under its 1024 MB containment, in
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/e290a/`. No
compiler was built and nothing compiled was run.

⚑ **The author's veto on t19 stands as §1 marks it.** This audit takes no position on it. The SPEC
is buildable as written, and a veto reaches it through the `revisit` §1 names.

**Probes, this audit.**

| # | probe | result |
|---|---|---|
| A1 | §3 step 1's kernel text extracted from this file by `verify.py`, a script apart from the session's `apply.py`, and applied over the session's `E291` kernel, each target matched once as a whole line | identical to P1's kernel but for the comment line P1 left aside; 13 lines changed in place and 12 added, 1,758 lines to 1,770; `bin/chirality check lib/typing/kernel.chiral` `OK`, 79 MB |
| A2 | M7 and M8 applied to A1's kernel by `muts2.py`, each needle counted once on one line; both again over the session's M6 kernel, the veto's form | each needle matched once; each result differs from its base and checks `OK`, 81 to 84 MB |
| A3 | §4's fourteen sources written from this file's text, on the base binary | every row reads its *today* column |

**Fixes in place.**

- **Gate soundness.** t4, t7, t8 and t11 each gain a mutant: M7 reddens t3, t4, t7 and t8, and M8
  reddens t5, t11 and t18 (§4). The gated-and-unproven declaration under
  `records/author-calls.md:549` is withdrawn, from §4, from the judge's header in step 1 and from
  §5, and every count of mutants reads eight.
- **Size.** With the comment line the kernel change is 13 lines in place and 12 added, 25 in all
  (§2, step 1, the totals).
- **Citation.** `E291` SPEC `:63` carries the row read through `cc`, so the cite is `:62-63`;
  `ctor-arity.sh`'s frame is `:230-235`.
- **Prior art.** FD-175 landed at `4899121f`, after the draft's `HEAD`; it is on hostile programs
  and pins nothing here. The heading query was re-run and FD-14 stays the nearest.
- **Code forces.** §2 now states the render census against §4's names, and Phase 85's M1 over
  this element's kernel, whose rows stay red with new readings.

**Checked and holding.**

- Every other `file:line` in §1 to §5: `kernel.chiral:497`, `:498`, `:502`, `:1278-1284`,
  `:1288-1290`, `:1315`, `:1316-1318`, `:1327-1343`, `:1330`, `:1333`, `:1338`, `:1340-1343`;
  `diag.chiral:109`, `:364`, `:439`, `:463`, `:465`; `diag.sh:286-288`; `apc.chiral:22`;
  `arity.sh:424-436`; `membrane.sh:232-262`; `linear-mint.sh:489-499`; `effect-row.sh:139-149`;
  `run-tests.sh:417`; `registration.sh:31-33`; `gate-positivity.chiral:96-101`;
  `author-calls.md:546`; `findings.md:142`; `working-discipline.md:15-73`; `ledger.md:543`;
  `checker-core-arc.md:668`; `problems.md:2359-2369`; `E291` SPEC `:172-190`, `:189-190`,
  `:225-229`, `:295-300`, `:316`; `E289` SPEC `:108`, `:288-293`, `:400`, `:631-632`; `E276`
  SPEC `:289-338`, `:357-363`; `E277` SPEC `:809-811`; `E287` SPEC `:52`; every design cite.
- **S2's re-pin.** `E289`'s S2 source is `(bx (h2 e))` over S0's extern (`E289` SPEC `:414-416`).
  Under this element the kept refusal is the mismatch of `e` against `h2`'s `I64`, which `E289`'s
  read-back builds, and S0 reports that same refusal as `load: type mismatch` (`:398`). The
  re-pin text holds, and `E289`'s order table asks for it (`:108`). No mutant of Phase 88 runs
  the S rows (`:378-379`).
- **The red sets, reasoned.** Each of M1 to M8 traced over A1's kernel row by row; every row is
  reddened by at least one. M6's and M8's arms are disjoint text, so M8 holds under the veto.
- **The other queued kernel SPECs.** `E260`, `E261`, `E269` to `E271`, `E276`, `E278`, `E279`
  and `E286` name none of `solve-slots`, `slots-all`, `solve-con-params` or `con-with-targs`.
- **Phase 89.** No `run_phase 89` at `HEAD`, and no file under `docs`, `records`, `tools`, `prog`
  or `.planning` claims it outside this SPEC.
- **The build rule.** Step 1 states build-new, test, promote, generations from one blob, `[ -s ]`
  before every `cmp`, `(ulimit -s unlimited; …)`, the stop at `C4`, in a worktree of `HEAD`.
- **Residue.** `E291`, `E289`, `E287`, `E286`, `E275` to `E279`, `E260`, `E261`, `E269` to
  `E271` and `E7` are minted.

**Holes, for the session to row.** None opened.

⚑ *2026-11-08, from `E276`'s build: Phase 73's row R11 (`tools/test/let-escape.sh`, `tools/test/samples/e276/`) is refused through `solve-slots`, which drops the let's refusal and reads `load: cannot infer type parameters of some`. `E276` pins R11 to that line. This element's build re-pins R11 to the let's own refusal in its build commit, beside `E289`'s S2, and step 0 re-takes R11's expected line by text.*
