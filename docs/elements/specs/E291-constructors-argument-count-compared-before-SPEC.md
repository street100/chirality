---
element: E291
slug: constructors-argument-count-compared-before
title: **A constructor's argument count is compared before its type parameters are solved**
design: arcs/parts/checker-core-CK52.md
status: audited
updated: 2026-11-08
---

# E291 SPEC: **A constructor's argument count is compared before its type parameters are solved**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/checker-core-CK52.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

## 1. Deliverable

- **After this runs:** a constructor applied to the wrong number of arguments is refused with
  `<ctor> wrong number of arguments (expected <n>, actual <m>)` in infer mode and in check
  mode, before any argument is inferred to solve a type parameter and before the expected type
  is compared. `cannot infer type parameters of <ctor>` is left to an unsolved parameter at a
  full count. Every input this reaches is refused today and stays refused.
- **Chosen shape:** Shape A of the design (§4), taken at its §5: the comparison and its one
  `r-arity` construction move verbatim from `con-check` to the head of `con-with-targs`.
- **⚑ The author's point.** Under Shape A, check mode's c2 `(def b I64 (bx))` and c3
  `(def b (P2 I64) (bx))` change wording from `bx checked against a non-data type` and
  `bx checked against a different data type` to `bx wrong number of arguments (expected 1,
  actual 0)` (design §5 question 2). The author holds a veto on that change, Shape A against
  Shape B. This SPEC is written for Shape A. A veto is a `revisit` of the design to Shape B
  with this SPEC's §2 as input; the rows it touches here are c2, c3 and the mutants M2 and M3
  (§4), and Phase 24's G7(b) is the cost the design priced for B (design §4 Shape B).
- **Non-goals:**
  - An argument's own refusal reported from `solve-slots`: `E290` (`checker-core/CK50`).
  - Deleting PRB-174's two unreachable arms. Each `case` must stay exhaustive, so each arm
    stays and names its guard (design §5 question 6).
  - Any `Reason` or `Judg` arm, any `lib/typing/diag.chiral` edit, any change to a Phase 24
    assertion.
  - The order published checkers use (owed research, §2 *Prior art*).

## 2. What the code forces

Read at `HEAD` `45e285fd`, after `E275` and `E7` landed since the design's audit at
`a9e251f9`; `bin/chirality-bin` sha256 `c529ea961d037a5e…`. Probes ran on `bin`, `lib` and
`prog` from `git archive HEAD` under
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/e291s/tree/`,
each one `bin/chirality check` (or one compile, where stated) under the design's watchdog
(`ck52a/scripts/wd.py`, 600 MB, 20 s). Nothing compiled by a candidate was run.

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `con-with-targs`, `lib/typing/kernel.chiral:1275-1290` | the body at `:1271-1286`, `cn`, `args` and `fields` its parameters | the same body four lines lower: `(case expected` at `:1277`, `solve-con-params` at `:1288`, `jg-ctor-infer-params` at `:1289`; the parameters at `:1276` | agrees |
| `con-check`, `:1291-1300` | the count at `:1292-1293`, after `ctor-field-types` | the count at `:1296-1297`, after `ctor-field-types` (`:1293`); `check-con-args` is called at `:1298` under the count's `true` arm | agrees |
| the move's size | about 6 lines moved, the body re-indented (design §6) | §3 step 1's text applied to `HEAD`'s file in the scratch tree adds 3 lines to `con-with-targs`, takes 2 from `con-check` and moves 14 four columns right: 1,757 lines to 1,758. `bin/chirality check lib/typing/kernel.chiral` on it reads `OK` (1 s, 57 MB) | agrees |
| Phase 24 G7(b), `tools/test/arity.sh:551-559` | one construction site kept | `sites()` (`:555`) over the edited file lists `kernel.chiral:1242` and `:1278`: 2 | agrees |
| Phase 24 M5's needle, `arity.sh:427` | matches the moved text once | `grep -cF` over the edited file: 1, at `con-with-targs`' head | agrees |
| what `sites()` and `retired()` scan | | `sites()` greps `lib` and `prog` (`:555`); `retired()` greps both for the two retired `Judg` names (`:528`) | constrains: the new judge under `prog/` spells neither `(r-arity ` nor those names, and the trailing comments in §3 spell neither |
| PRB-174's arm, `check-con-args`' `nil` arm, `:1307` | dead, stays, a trailing comment names its guard | dead: `check-con-args` has one caller, `con-check` (`:1298`), and under Shape A every call of `con-check` is past the head count | agrees |
| the twin, `check-tparams`' `nil` arm, `:1250` | design H3 at `:1246`; PRB-174's owner line takes it the same way (`records/lenses/problems.md:2419`) | `check-tparams` is called by `check-tcon` past its count (`:1241-1243`) and by itself (`:1254`), so `args` runs out with `params` | agrees: the same trailing comment; the form has a precedent in the row entry's `:989` |
| the stale comments | `arity.sh:16-17`, `:418`; `samples/e182_arity.prog:40-41` | `arity.sh:16-17` cite `check-tcon` at `:1042` and `con-check` at `:1097`; `:418` and the label at `:424` name `con-check`; `tools/test/samples/e182_arity.prog:40-41` cite `:1097` and `:1042`; the kernel's banner (`:1264-1266`) states the order with no count in it | constrains: each re-pointed by function name with no line number, each file's line count kept, since other gates cite `arity.sh` by line (`tools/test/doc.sh:18`, `:122`, `:314`, `:481`; `tools/test/pretty.sh:147`, `:228`; `tools/test/profile-target.sh:105`) |
| M5's label, `arity.sh:424` | rename or say why not (design H4) | the label is printed text: `mutant()` prints `$name` in its `ok` or `bad` line (`arity.sh:357-367`), and outside `arity.sh` and this SPEC the human tier holds it only in `E182`'s SPEC (`docs/elements/specs/E182-arity-evidence-SPEC.md:351`, history) and the design | constrains: renamed to `con-with-targs-reverts-to-a-stub` |
| the probe header | 14 fixtures on `CK50`'s header (design §6) | the header declares `(data N1 () (mk1 (f (-> N2 I64))))` and `(data N2 () (mk2 (g N1)))`, a negative cycle `E7` now refuses: all fifteen probes at `HEAD` read `load: not strictly positive: f` | constrains: N1 and N2 dropped; every probe then reads as the design's table (below) |
| the gate's form | one script on `arity.sh`'s `load:` pattern (design §6 *Size*) | `records/author-calls.md:546` rules every new gate chirality; `E7` and `E275` built theirs as a front end that judges nothing and a native judge (`tools/test/positivity.sh:5-9`, `tools/test/refine-bits.sh:5-9`) | constrains: Phase 85, a native judge |
| how a row is read | `bin/chirality check` verdicts | PRB-175 (`problems.md`): a judge child that spawns `bin/chirality` runs the promoted binary under a candidate. `prog/gate-positivity.chiral:76-80` compiles each row with the `cc` handed in on stdin. Measured: `a1` resolved by `chirality_blob_file` and fed to `bin/chirality-bin` exits 1 with empty output and `load: cannot infer type parameters of bx`; `k0` with a `compile-main` appended compiles to a 70,008-byte ELF | constrains: every row is compiled by `cc` and each fixture holds its own `compile-main` |
| the phase number | | registered: 81 the highest (`tools/test/run-tests.sh:417` at `HEAD`, `:418` in the shared tree under the uncommitted `run_phase 46`); claimed: 84 the highest (`docs/elements/specs/E288-hbufs-16-bit-stores-proven-SPEC.md:44`); `grep -rE '(Phase\|run_phase) (8[5-9]\|9[0-9])'` over `docs`, `records`, `tools`, `prog` and `.planning` finds nothing | constrains: Phase 85 |
| names a neighbouring census reads | | `tools/test/row.sh:757-765` and `render-doc.sh:456` refuse a definition under `lib prog tools` of any name `lib/protocol/render.chiral` or `render-doc.chiral` defines; none of `b`, `e`, `h2`, `Box`, `P2`, `B2`, `Ph`, `Tag`, `compile-main` is one | agrees; the judge's names take a `gca-` prefix |
| `E276`, building now | | `E276` edits `kernel.chiral:531` in place, adds six declares after `:543` and takes `infer-let3` from 8 lines to 13 (`docs/elements/specs/E276-lets-inferred-type-does-not-SPEC.md:339-341`): every kernel target here moves by 11 (its `:561`, "past `:1110` by 11"). Its other kernel edits sit past `:1447`. In `arity.sh` it edits `:548-549` and `:570-575` in place (its `:264-267`), text-disjoint from `:16-17`, `:418`, `:424`; it appends `run_phase 73` after the last phase line (its `:273-274`) | constrains: `E276` lands first and step 0 re-takes every target by text |
| `E290` | builds after this element (design §5 question 8) | `E290` edits `con-with-targs`' `none` arm and `solve-slots` (`docs/elements/ledger.md:543`); after this element that arm sits inside the new `true` arm, four columns right | constrains: `E290` re-takes by text (§5) |
| Phase 58's corpus | | `tools/test/samples/e39/corpus.tsv` pins the blob and ELF hashes of `prog/prose-lint.prog`; `E275` (`45e285fd`) and `E7` (`df2fb833`) each re-recorded that row with `tools/test/effect-row.sh --record` (`effect-row.sh:23-25`) after a kernel change | constrains: step 1 re-records it if it moves |

**The probes, re-run without N1 and N2** (sources under `e291s/q/`). On `c529ea96`, a1
`load: cannot infer type parameters of bx`; a6 and a2 the same of `p2`; a7 of `b2`; a8 of `bx`;
a3 and t11 of `ph`; a4 `bx wrong number of arguments (expected 1, actual 2)`; a5
`p2 … (expected 2, actual 1)`; t10 `b2 … (expected 2, actual 1)`; c1 `bx … (expected 1,
actual 0)`; c4 `bx … (expected 1, actual 2)`; c2 `bx checked against a non-data type`; c3
`bx checked against a different data type`; k0 `OK`. Each matches the design's §2 table.

**The mutants load.** §4's M1, M2 and M3, each applied by its needles to the edited file, read
`OK` under `bin/chirality check lib/typing/kernel.chiral`, and each needle matched exactly
once before its edit.

- **Constraints carried into §3:** the build order `E276`, this element, `E290`; targets re-taken
  by text; the header without N1 and N2; a native Phase 85 compiled through `cc`; the judge free
  of the `(r-arity ` text and the retired names; M5 renamed; line counts kept in `arity.sh` and
  `e182_arity.prog`; Phase 58's row re-recorded if it moves.
- **Refusals:** none.

| # | Question | Disposition |
|---|---|---|
| 1 | where the count is compared | RESOLVED by the design (§5 question 1): the head of `con-with-targs` |
| 2 | c2 and c3 change wording | RESOLVED by the design (§5 question 2); ⚑ the author holds a veto (§1) |
| 3 | M5's label | RESOLVED here: renamed, since the label is printed text that names the site's function, as M6's names `check-tcon` |
| 4 | the gate's home | RESOLVED here by `records/author-calls.md:546`: Phase 85, native |
| 5 | the build order with `E276` | RESOLVED here: `E276` first, since a binary cannot take two lanes' changes |

### Prior art

`records/findings.md` at `HEAD` holds FD-1 to FD-174. Its headings, queried for arity,
constructor, diagnos, first refusal and argument count, match no row on the order a checker
compares a constructor's argument count, its argument types and its expected type. The nearest
is FD-14 (`records/findings.md:142`): every deriving checker stops at its first refusal, which
this element keeps. The order OCaml, GHC and Lean 4 use stays owed research, a `research` run
and an `FD` row; the design records it as non-blocking (§2, §7).

## 3. Change plan (ordered, commit-sized)

**The order.** `E276` lands first; this element builds on the binary `E276` promotes; `E290`
builds after this element. Each re-takes its targets by text at its step 0.

| | re-takes after the one before lands |
|---|---|
| this element, after `E276` | every kernel line below plus 11; `arity.sh`'s three lines at the same numbers (both edit in place); `run-tests.sh`'s last phase line, which is then `run_phase 73`; Phase 24's two counts as `E276` left them (48 and 49 at its `HEAD`) |
| `E290`, after this element | `con-with-targs`' `none` arm inside the new `true` arm, four columns right; `solve-slots` one line lower; its gate's boundary rows a2, a7 and a8 read this element's count |

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]]: build-new, test, promote, generations from the same blob until two
> consecutive agree, a non-empty check before every `cmp`, a stop at `C4`. A comment-only edit
> counts. Step 1 touches no emission, so the first agreement should be `C1 == C2`; a
> `C2 == C3` agreement is correct and is reported with sizes.

**Where the build happens.** In a detached worktree of `HEAD` in the session scratchpad, `W`
(`git -C /workspace/chirality worktree add --detach "$W" HEAD`), as `E275` and `E276` build
(`docs/elements/specs/E275-bitwise-transfer-functions-over-refinement-SPEC.md:105-114`).

**The check census**, used at step 1. Every root holding `^(def compile-main` under `lib/`,
`prog/` and `tools/test/samples/` of `W`, less symlinks, through `bin/chirality check` under the
base binary; a root's record is its exit and first diagnostic line. Only a root whose base
record is `cannot infer type parameters of`, `checked against a non-data type`,
`checked against a different data type`, `wrong number of arguments`, `linear field` or
`constructor arity` can move, since the head count refuses only inputs some later arm refuses
today (design §7). Those roots are re-checked under the candidate. Predicted movers: a1, a2, a3,
a6, a7, a8, c2 and c3 of `tools/test/samples/e291/`, refused to refused with the count's line,
and nothing else. Any other mover stops the build and is reported with its first diagnostic.

### Step 0: the preconditions, the worktree, the baseline
- **Target:** none in the tree.
- **Check:**
  - `E276` has landed: `git grep -n 'run_phase 73' HEAD -- tools/test/run-tests.sh` prints its
    line. Absent, stop and report.
  - `git -C /workspace/chirality status --short --` over `bin/chirality-bin`,
    `lib/typing/kernel.chiral`, `prog/gate-ctor-arity.chiral`, `tools/test/ctor-arity.sh` and
    `tools/test/samples/e291` prints nothing. Another lane's uncommitted edit in a text file this
    element commits does not stop the build; the land carries it (step 1, *Land*). At
    `45e285fd` that is `tools/test/run-tests.sh`, which carries `run_phase 46`. Record each such
    path.
  - Phase 85 is still free: no `run_phase 85` at `HEAD` and none claimed in
    `docs/elements/specs/`. If taken, use the next number that collides with nothing and say so.
  - **Re-take the targets by text.** Each line below matches exactly once in `W`'s file
    (`grep -nF`), and its number is recorded beside the `45e285fd` number here; a line matching
    other than once stops the build. `kernel.chiral`:
    `          (nil (tc-err (r-judged (subj-none) (jg-tcon-arity))))` (`:1250`);
    `; _check_con: a constructor. targs come from the expected VTCon, else are solved` (`:1264`);
    `(def con-with-targs` (`:1275`); `(def con-check` (`:1291`);
    `          (nil (u-err (r-judged (subj-none) (jg-ctor-arity))))` (`:1307`). `arity.sh`:
    `# comparisons in lib/typing/kernel.chiral -- check-tcon at :1042 and con-check at` (`:16`);
    `# M5 (G5) -- con-check REVERTS TO A STUB.  The constructor site goes back to a` (`:418`);
    `mutant "M5 con-check-reverts-to-a-stub" \` (`:424`). `samples/e182_arity.prog`:
    `; kernel.chiral:1097 hands (subj-ctor cn) with the field count and the argument` (`:40`).
    Record Phase 24's two `Judg` counts (`arity.sh`, the lines holding `if [ "$narm" = "` and
    `[ "$m7a" = "`).
  - In `W`, write §4's fourteen sources under `tools/test/samples/e291/` and check each on the
    base binary: each reads its *today* column in §4. A different reading stops the build.
  - Run the check census under the base binary and keep its records. Save the `gate-check`
    baseline in `W` and record `$BASE`, the commit `W` was made at.
- **Size:** 0 lines.

### Step 1: the head count, the comments, Phase 85
- **Targets and change** (numbers at `45e285fd`; use step 0's):
  - `lib/typing/kernel.chiral`, `con-with-targs` (`:1275-1290`): three lines inserted after its
    `lam` line, the old body moved four columns right under the new `true` arm, two closing
    parens added at its end. In full:
    ```
    (def con-with-targs
      (lam (sig c amb dn cn args expected decl fields)
        (case (=i (llen Term args) (llen Field fields))
          (false (tc-err (r-arity (subj-ctor cn) (llen Field fields) (llen Term args))))
          (true
            (case expected
              ((some e)
                (case e
                  ((v-tcon dn2 targs)
                    (case (str-eq dn dn2)
                      (true  (con-check sig c amb dn cn args targs fields))
                      (false (tc-err (r-judged (subj-ctor cn) (jg-ctor-other-data))))))
                  (_ (tc-err (r-judged (subj-ctor cn) (jg-ctor-nondata))))))
              (none
                (case (=i (llen Term (decl-params decl)) 0)
                  (true  (con-check sig c amb dn cn args nil fields))
                  (false (case (solve-con-params sig c amb (llen Term (decl-params decl)) fields args)
                           (none (tc-err (r-judged (subj-ctor cn) (jg-ctor-infer-params))))
                           ((some targs) (con-check sig c amb dn cn args targs fields)))))))))))
    ```
  - `con-check` (`:1291-1300`), the comparison and its arm removed:
    ```
    (def con-check
      (lam (sig c amb dn cn args targs fields)
        (case (ctor-field-types sig (rev-vals targs) fields)
          ((ft-err m) (tc-err m))
          ((ft-ok fts)
            (case (check-con-args sig c amb args fts (uzero (ctx-len c)))
              ((u-err m) (tc-err m))
              ((u-ok u)  (tc-ok (v-tcon dn targs) u)))))))
    ```
  - The banner (`:1264-1266`), three lines in place:
    ```
    ; _check_con: a constructor. Its argument count is compared first (E291); targs
    ; come from the expected VTCon, else are solved from the args (bare-param
    ; occurrences); each arg checks against its field type, usage = sum q_i * u_i.
    ```
  - PRB-174's two arms, a trailing comment each, in place:
    `:1307` gains `   ; unreachable: con-with-targs compared the count`;
    `:1250` gains `   ; unreachable: check-tcon compared the count`.
  - `tools/test/arity.sh:16-17`, two lines in place:
    ```
    # comparisons in lib/typing/kernel.chiral -- check-tcon's, and con-with-targs' at its
    # head since E291 -- build it with the two integers they already held.  Two nullary `Judg`
    ```
    `:418`: `con-check REVERTS` becomes `con-with-targs REVERTS`. `:424`:
    `mutant "M5 con-with-targs-reverts-to-a-stub" \`. M5's needle and pinned verdict are
    unchanged.
  - `tools/test/samples/e182_arity.prog:40-41`, two lines in place:
    ```
    ; con-with-targs (kernel.chiral) hands (subj-ctor cn) with the field count and the
    ; argument count; check-tcon hands (subj-data dn) with the parameter counts.
    ```
  - Phase 85: `tools/test/samples/e291/`, §4's fourteen sources; `prog/gate-ctor-arity.chiral`,
    new, a raw entry module on `lib/evidence/gate-judge.chiral`, its entry
    `gate-ctor-arity-main`, every name `gca-` prefixed, its header listing §4's rows and mutants,
    on the frame of `prog/gate-positivity.chiral` (refuse rows by `ex-has` on stderr, the admit
    row by `ran exit 0`, each mutant's full red set pinned, M0 the names handed in once);
    `tools/test/ctor-arity.sh`, new, mode `100755`, its front end on the frame of
    `tools/test/refine-bits.sh`, `MOD="typing/kernel.chiral"`, its `mutant` taking one or more
    needle and replacement pairs applied in order, each refused unless its needle matches once
    in the file as it then stands and the file changed. The `(r-arity ` text in M1's second
    replacement is assembled from two halves, as `arity.sh:189` builds `AR`.
    `tools/test/run-tests.sh` gains, after the last phase line:
    `run_phase 85 "a constructor's argument count compared before its type parameters (E291)" ctor-arity.sh`.
- **One build step.** The judge's moved rows are red on the base binary, so the gate and the
  kernel change land together.
- **Build, in `W`:** C1 from `W`'s `bin/chirality-bin` over
  `chirality_blob_file "lib:prog" prog/compiler.prog`, C2 from C1, each under
  `(ulimit -s unlimited; …)`, `[ -s ]` before every `cmp`; C3 and C4 only if needed, then stop.
- **Check, with `CHIRALITY_COMPILE` naming the agreeing generation:** Phase 85 green, every row
  `ok`, M0 empty and M1 to M3 at §4's red sets. Phase 24 green at the counts step 0 read, M5
  convicting under its new label. Phase 58 green; if its `prose-lint` row moved, re-record with
  `tools/test/effect-row.sh --record` and confirm that row alone changed in `corpus.tsv`. The
  full suite matches step 0's baseline plus Phase 85. The check census moves only the predicted
  movers. `tools/test/registration.sh` green with `ctor-arity.sh` dispatched; if its reach
  census moved, record it with `--record` (`registration.sh:31-33`).
- **Promote, in `W`:** the agreeing generation to `W/bin/chirality-bin`; Phase 85, Phase 24 and
  the suite again with no `CHIRALITY_COMPILE`, green.
- **Land, in the shared tree:** `E276`'s land, steps 1 to 7
  (`docs/elements/specs/E276-lets-inferred-type-does-not-SPEC.md:289-338`), with `L` the list
  `lib/typing/kernel.chiral`, `bin/chirality-bin`, `prog/gate-ctor-arity.chiral`,
  `tools/test/ctor-arity.sh`, every file under `tools/test/samples/e291/`,
  `tools/test/arity.sh`, `tools/test/samples/e182_arity.prog`, `tools/test/run-tests.sh`,
  `tools/test/samples/e39/corpus.tsv` if re-recorded, and `records/census-readings.md` if
  `--record` wrote it; `-m "E291"` on the `update-ref`; `100755` for
  `tools/test/ctor-arity.sh`. Then `git worktree remove "$W"`.
- **Size:** S in source. `kernel.chiral`: 3 lines added and 2 removed, 14 moved four columns,
  the banner's 3 lines and 2 arms edited in place (net +1). `arity.sh` 4 lines and
  `e182_arity.prog` 2 lines in place. The gate: about 200 lines of judge (`gate-refine-bits`
  is 278), about 90 of front end (`refine-bits.sh` is 100), fourteen sources of 11 lines
  each, one line of `run-tests.sh`. Commit 1.

### Step 2: the tree reads the change
- **Target:** `docs/elements/ledger.md`, `E291`'s row (`:544` at `45e285fd`) to `built`, Phase 85
  named; the roster row `checker-core/CK52` (`docs/arcs/checker-core-arc.md:670`) to `built`;
  `records/lenses/problems.md`, PRB-172's `state:` to `FIXED` with its `owner:` line naming
  `E291` and Phase 85, and PRB-174's `state:` to `FIXED` with its `owner:` line naming both
  arms' comments and the re-pointed header and label, each edited in place with no line added;
  a row appended at the end of `records/checker-core.md`, after CK-15, with the generations'
  sizes, the census's counts and movers, and the three red sets.
- **Land:** step 1's land over these four files as `L`, commit 1 in place of `$BASE`, with check
  2 dropped and each blob built from `$H`'s version with this step's edit made to it in a
  scratch directory, as `E276`'s step 2 lands (its `:357-363`).
- **Size:** S, docs only. Commit 2.

**Totals:** three steps, two commits, one promotion.

## 4. Conformance gate

- **Baseline:** no Phase 85. Phase 24 green at the counts step 0 read. The fourteen sources read
  the *today* column below on the base binary (§2, measured).
- **Expected:** Phase 85 green on one line: fourteen rows `ok`, M0 empty, M1 to M3 at their red
  sets. Phase 24 green, unchanged in count.
- **Named phase:** Phase 85, `tools/test/ctor-arity.sh`, judged by `prog/gate-ctor-arity.chiral`.

**The sources.** Each is `tools/test/samples/e291/<row>.chiral`: `(import "prelude/prelude")`;
the design's header without N1 and N2, that is `Tag`, `Box`/`bx`, `P2`/`p2`, `B2`/`b2`, `e`,
`h2` and `Ph`/`ph` as `e291s/q/` holds them; one comment line naming the row; the row's def;
`(def compile-main (=> I64 I64) (lam (n) 0))`.

| row | def | today (measured) | wanted |
|---|---|---|---|
| a1 | `(def b I64 (case (bx) ((bx v) 0)))` | `load: cannot infer type parameters of bx` | `load: bx wrong number of arguments (expected 1, actual 0)` |
| a6 | `(def b I64 (case (p2) ((p2 u v) 0)))` | `… of p2` | `load: p2 wrong number of arguments (expected 2, actual 0)` |
| a2 | `(def b I64 (case (p2 (lam (z) z)) ((p2 u v) 0)))` | `… of p2` | `load: p2 wrong number of arguments (expected 2, actual 1)` |
| a7 | `(def b I64 (case (b2 (h2 e)) ((b2 u v) 0)))` | `… of b2` | `load: b2 wrong number of arguments (expected 2, actual 1)` |
| a3 | `(def b I64 (case (ph 1 2) ((ph v) 0)))` | `… of ph` | `load: ph wrong number of arguments (expected 1, actual 2)` |
| a8 | `(def b I64 (case (bx (h2 e) 4) ((bx v) 0)))` | `… of bx` | `load: bx wrong number of arguments (expected 1, actual 2)` |
| c2 | `(def b I64 (bx))` | `load: bx checked against a non-data type` | `load: bx wrong number of arguments (expected 1, actual 0)` ⚑ the author's (§1) |
| c3 | `(def b (P2 I64) (bx))` | `load: bx checked against a different data type` | the same as c2 ⚑ the author's (§1) |
| a4 | `(def b I64 (case (bx 1 2) ((bx v) 0)))` | `load: bx wrong number of arguments (expected 1, actual 2)` | as today |
| a5 | `(def b I64 (case (p2 7) ((p2 u v) 0)))` | `load: p2 wrong number of arguments (expected 2, actual 1)` | as today |
| c1 | `(def b (Box I64) (bx))` | `load: bx wrong number of arguments (expected 1, actual 0)` | as today |
| c4 | `(def b (Box I64) (bx 1 2))` | `load: bx wrong number of arguments (expected 1, actual 2)` | as today |
| t11 | `(def b I64 (case (ph 1) ((ph u) 0)))` | `load: cannot infer type parameters of ph` | as today: a full count with a parameter no field solves |
| k0 | `(def b I64 (case (bx 7) ((bx v) 0)))` | compiled | compiled, exit 0, output non-empty |

**The mutants**, each a compiler built from `prog/compiler.prog` over a scratch `lib/` with its
edits to `typing/kernel.chiral`, run over every row, its source asserted to differ from the
base, its whole red set pinned.

| mutant | needle and replacement, in order | breaks | red set |
|---|---|---|---|
| M1, the count back after the slots | `(case (=i (llen Term args) (llen Field fields))` to `(case (=i 0 0)`; then `(case (check-con-args sig c amb args fts (uzero (ctx-len c)))` to `(case (case (=i (llen Term args) (llen Field fields)) (false (u-err (r-arity (subj-ctor cn) (llen Field fields) (llen Term args)))) (true (check-con-args sig c amb args fts (uzero (ctx-len c)))))` | the head passes everything and `con-check` compares after `ctor-field-types`, today's order on every row; the second replacement holds the first needle, so the order is fixed | a1 a2 a3 a6 a7 a8 c2 c3, each reading its *today* column (measured on `c529ea96`) |
| M2, the count in infer mode only | `(case (=i (llen Term args) (llen Field fields))` to `(case (or (=i (llen Term args) (llen Field fields)) (case expected (none false) ((some w) true)))` | check mode skips the count: c1 is admitted (`check-con-args` returns `u-ok` on a short list, `:1304`), c4 reaches `:1307`'s `constructor arity`, c2 and c3 report the want | c1 c2 c3 c4 (predicted) |
| M3, the count after the want | `(case (=i (llen Term args) (llen Field fields))` to `(case (or (=i (llen Term args) (llen Field fields)) (case expected (none false) ((some w) (case w ((v-tcon dn2 ts) (not (str-eq dn dn2))) (_ true)))))` | a want of another type is reported first | c2 c3 (predicted) |

The design's M2 (its §6) listed c1 and c4. Its own form, the count dropped from check mode, also
sends c2 and c3 to the want's arms, so the pinned set is four rows. Phase 24's M5 convicts with
its needle unchanged (§2).

- **Done when:** Phase 85 is green with M0 empty and M1 to M3 at the red sets above, Phase 24
  is green at its step-0 counts with M5 under its new label, and the suite equals step 0's
  baseline plus Phase 85.

## 5. Residue and links

- **Deliberately unbuilt:**
  - The c2 and c3 wording, held under the author's veto (§1); a veto opens a `revisit` on
    `docs/arcs/parts/checker-core-CK52.md`.
  - An argument's refusal dropped at `solve-slots`' `tc-err` arm (`kernel.chiral:1342`):
    `E290`.
  - PRB-174's arms stay as unreachable code with their guard named; the claim's other half, a
    subject on them, stays `subj-none` since no input reaches either (design §5 question 6).
  - The published order: owed research, a `research` run and an `FD` row (§2 *Prior art*).
- **Follow-on:** `E290` builds after this element, re-taking `con-with-targs`' `none` arm and
  `solve-slots` by text; its boundary rows a2, a7 and a8 read this element's count. `E276`
  lands before it.
- **Related:** [[arcs/parts/checker-core-CK52]], [[arcs/parts/checker-core-CK50]],
  [[arcs/checker-core-arc]], `docs/elements/specs/E182-arity-evidence-SPEC.md` (Phase 24),
  `docs/elements/specs/E276-lets-inferred-type-does-not-SPEC.md`, `E275`, `E7`,
  `records/lenses/problems.md` PRB-172, PRB-174, PRB-175.

## Audit, SPEC level, 2026-11-08

**Verdict: PASS.** Read at `HEAD` `791b1457`. `git diff --stat 45e285fd HEAD -- lib prog bin tools`
touches only `tools/contain/contain.sh` and `tools/test/matcher.sh`, neither cited here, and
`bin/chirality-bin` is sha256 `c529ea961d037a5e…`, so every line above holds at this `HEAD`.
Probes on that binary over a `git archive` of `bin`, `lib` and `prog`, one `bin/chirality check`
at a time under the design's watchdog (600 MB, 20 s; 900 MB, 50 s for the kernel), in
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/e291a/`. No
compiler was built and nothing compiled was run.

⚑ **The author's veto on c2 and c3 stands as §1 marks it.** This audit takes no position on it.
The SPEC is buildable as written, and a veto reaches it through the `revisit` §1 names, as
`E276`'s held wording reached its audited SPEC.

**Probes, this audit.**

| # | probe | result |
|---|---|---|
| A1 | §3 step 1's three code blocks and two trailing comments, extracted from this file and applied to `HEAD`'s `kernel.chiral` by text, each target matched once | 1,757 lines to 1,758; byte-identical to the SPEC session's `e291s/kernel.new`; `r-arity` built at `:1242` and `:1278`; M5's needle matches 1 line; `bin/chirality check lib/typing/kernel.chiral` `OK` (79 MB) |
| A2 | M1, M2 and M3 applied to A1's kernel by their needles, in order, each needle counted as `refine-bits.sh`'s `edit` counts it | each needle matched once as the file then stood; each result differs from A1's; each reads `OK` under `bin/chirality check` |
| A3 | §4's fourteen sources written from its table on the design's header less N1 and N2, eleven lines each, on the base binary | every row reads its *today* column; k0 `OK` |
| A4 | the SPEC session's a1 with N1 and N2 kept, on the base binary | `load: not strictly positive: f`, as §2 says |
| A5 | §3 step 0's eight re-take lines, `grep -nF` at `HEAD` | each matches once, at the number §3 gives |

**Fixes in place.**

- **Citation.** PRB-174's owner line is `records/lenses/problems.md:2419`; `:2409` is its heading.
- **Citation.** At `HEAD` the last `run_phase` line, Phase 81, is `run-tests.sh:417`; `:418` is
  the shared tree's copy, which carries the uncommitted `run_phase 46`.
- **M5's label, its other readers.** `git grep` also finds the label in this SPEC and in the
  agent tier's queue. The row now names the human tier.

**Checked and holding.**

- Every other `file:line` in §2 to §5: `kernel.chiral:989`, `:1241-1243`, `:1250`, `:1254`,
  `:1264-1266`, `:1275-1290`, `:1291-1300`, `:1304`, `:1307`, `:1342`; `arity.sh:16-17`, `:189`,
  `:357-367`, `:418`, `:424`, `:427`, `:528`, `:551-559`, `:555`; `samples/e182_arity.prog:40-41`;
  `doc.sh:18`, `:122`, `:314`, `:481`; `pretty.sh:147`, `:228`; `profile-target.sh:105`;
  `E182` SPEC `:351`; `author-calls.md:546`; `positivity.sh:5-9`; `refine-bits.sh:5-9`;
  `gate-positivity.chiral:76-80`; `E288` SPEC `:44`; `row.sh:757-765`; `render-doc.sh:456`;
  `ledger.md:543`, `:544`; `checker-core-arc.md:670`; `effect-row.sh:23-25`;
  `registration.sh:31-33`; `E275` SPEC `:105-114`; `findings.md:142`, FD-174 the last row.
- **`E276`'s shifts.** Its SPEC was written at `54628911`, before `E275`. Its kernel edits above
  `:1250` are `:531` in place, six declares after `:543` and `infer-let3` 8 lines to 13
  (`E276` SPEC `:339-341`), so every target here reads 11 higher; its walk and
  `ensure-escapes` sit at `:1451` and `:1453` at `HEAD`, below `:1307`. Its `arity.sh` edits are
  the counts at `:548` and `:571` (46 and 47 at `HEAD`, 48 and 49 after it, its `:264-267`),
  text-disjoint from `:16-17`, `:418` and `:424`. Its land is `:289-338` and its step 2 land
  `:357-363`. Step 0 re-takes by text, so a kernel element landing between (`E287`, drafting)
  moves nothing this SPEC depends on.
- **The red sets, reasoned.** M1 is today's code split across the head and `con-check`, so its
  set is every row whose *wanted* differs from *today*, measured (A3). M2 skips the count when a
  want is present: c1 reaches `check-con-args`' `nil` arm (`:1304`) and compiles, c4 reaches
  `:1307`, c2 and c3 reach the want's arms; infer rows keep the count. M3 skips it only for a
  want of another type, so c2 and c3 alone move. Phase 24's G5 (`arity.sh:268-270`)
  covers a no-parameter constructor in infer mode through the head.
- **Phase 85.** No `run_phase 85` at `HEAD`; no SPEC under `docs/elements/specs/` claims it,
  and `E287`'s draft names no phase.
- **The build rule.** Step 1 states build-new, test, promote, generations from one blob, `[ -s ]`
  before every `cmp`, `(ulimit -s unlimited; …)`, the stop at `C4`, in a worktree of `HEAD`.
- **Residue.** `E290`, `E276`, `E275`, `E7` and `E182` are minted.
- **Prior art.** `records/findings.md` holds FD-1 to FD-174 and the queries return as §2
  states; the published order stays owed to a `research` run, non-blocking.

**Holes, for the session to row.** None opened. `docs/elements/catalog.md:500` and
`ledger.md:323`, `E182`'s rows, name `con-check` as a comparison site; they record what `E182`
built and stay as history.
