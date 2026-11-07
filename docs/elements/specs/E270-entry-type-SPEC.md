---
element: E270
slug: entry-type
title: **The entry's type is judged against the stub's contract**
design: arcs/parts/checker-core-CK33.md
status: audited
updated: 2026-11-07
---

# E270 SPEC: **The entry's type is judged against the stub's contract**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/checker-core-CK33.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

## 1. Deliverable

- **After this runs:** once per compile, after `front-load` answers `fl-ok` and before
  the closure rounds, the entry's declared type is judged against the stub's contract:
  a Pi whose domain admits every `I64` (`subtype 0 I64 D`) or is `Unit` (`conv 0 D Unit`)
  and whose codomain at the fresh variable is below `I64`. Any other entry type is
  refused as `(r-judged (subj-def e) (jg-entry-type))`, printed
  `load: entry type takes I64 or Unit and returns I64: compile-main`. P1, the PRB-132
  fixture, is refused under that text, and so are a `(>= 0)` domain, a `Str` domain, an
  `Fd` domain, a `Str` codomain, a two-argument entry and a non-function entry. No
  emitted byte changes.
- **Chosen shape:** Shape B, the declared type judged against the stub's contract with
  the kernel's own `subtype` and `conv`, at the point that holds the `Sig` and the entry
  name together (design §5, "Chosen", and its rule 1 to 4). The binder's quantity and
  the arrow's row are unread.
- **Non-goals:** the stub's bytes (`lib/lowering/compile-emit.chiral:105-108`) and the
  shell's two written contracts (`bin/chirality:95`, `:172`) stay as they are; the
  refinement check stays as it is; an entry the `Sig` lacks stays emit's refusal
  (`compile-emit.chiral:396-397`); E-F8, a refined extern result, is `E262`'s (design §5
  question 6); a runtime that hands the entry root capabilities is
  `records/author-calls.md:754`'s, unruled.

## 2. What the code forces

Read in the working tree on 2026-11-07, at `ed7c0c9c`. None of
`lib/lowering/compile-front.chiral`, `compile-all.chiral`, `compile-emit.chiral`,
`lib/lowering/upper/specialize-singleton.chiral`, `seal-erase.chiral`,
`lib/typing/kernel.chiral`, `lib/typing/diag.chiral`, `bin/chirality`,
`tools/test/arity.sh`, `tools/test/test-floor.sh` or `prog/gate-test-floor.chiral`
carries a working-tree edit in the session's starting `git status`. Other lanes' edits
sit in `lib/runtime/proc.chiral`, `lib/lowering/tal/sys.chiral`,
`lib/lowering/tal/target-linux.manifest`, three `lib/evidence/*.chiral` files,
`prog/shilpa/turn.chiral`, `prog/samples/a5_proc_spawn.prog` and
`tools/test/run-tests.sh`, and every build compiles the whole of `lib/` from the
working tree; step 0 carries that.

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| the site, `lib/lowering/compile-all.chiral:65-69` and `lib/lowering/compile-front.chiral:521-525` | each caller of `front-load` judges the entry on `fl-ok`, 2 lines each | `compile-all` cases `(front-load src)` and calls `(ca-round sig entry nil)` on `fl-ok` (`:67-69`); `compile-front` cases it and calls `(front-round sig name nil)` (`:523-525`). Both hold the entry name; `front-load` (`:511-518`) takes the source alone | agrees. Each `fl-ok` arm cases the judgment's `FL` before its round |
| the order beside the other check-time gates, `compile-front.chiral:511-518` | after the load, beside `tot-gate` | `front-load` runs the load (`:513-514`), `tot-gate` (`:516-517`) and then builds `(fl-ok (seal-erase (specialize-singletons sig)))` (`:518`). `E261`'s audited SPEC puts `port-gate` inside the `(tot-proven)` arm, wrapping that `fl-ok` (`docs/elements/specs/E261-port-gate-SPEC.md:65`, step 1 `:183-185`); it is unbuilt today (no `port-gate` under `lib/`) | agrees. The order is load, `tot-gate`, `port-gate`, the two rewrites, then this judgment in the caller. Nothing inside `front-load` moves, so `E261` lands before or after this element with no reorder; the two share `compile-front.chiral` and touch different lines |
| design audit R3: the `Sig` after `specialize-singletons`, `lib/lowering/upper/specialize-singleton.chiral:229-232` | the entry's declared type survives the pass | `specialize-singletons` returns `s` itself when no singleton exists (`:229`, the `(nil s)` arm). Otherwise `sp-finish` (`:230-232`) maps every global through `sp-one` (`:206`), which rewrites the type only by `q0-dom` (`:154-159`): it sets a Pi binder's quantity to `q0` where the domain names a singleton data type (`dom-q0`, `:148-153`) and keeps the domain and the codomain terms. `drop-pruned` (`:228`) removes only the singleton's global and its projections when unreferenced (`process-mk`, `:202`; a projection is `(lam (case (t-var 0) ((cname ...) field))))`, `proj-idx` `:98-117`). `seal-erase` rewrites bodies only (`lib/lowering/upper/seal-erase.chiral:166-175`) | agrees. The judgment reads the domain and the codomain the program declared; the one field the pass can move is the quantity, which rule 1 leaves unread. An entry that is itself a projection has a data-type domain and, unreferenced, is pruned; it then reaches emit's "no emitted label for entry", so it is refused either way |
| the type read, `lib/typing/kernel.chiral:398-399`, `:25-35`, `:715` | `sig-global-ty` evaluates to `v-pi q s D C` | `sig-global-ty` answers `(Maybe Term)`; `eval-term nil` maps `t-pi` to `(v-pi q (vseat ...) (eval-term env d) (clos env c))` (`:715`). `I64` is `(v-primty "I64")` (`:30`, the literal arm `:951`); prelude's `Unit` is `(v-tcon "Unit" nil)` (`:33`, the loader's `lxb-unit`, `lib/module/loader.chiral:542`) | constrains: the judgment evaluates the term once and cases the value. `(none)` answers ok and leaves the absent entry to emit (design rule 4) |
| the two questions, `kernel.chiral:906-932`, `fresh` `:574` | `subtype 0 I64 D` or `conv 0 D Unit`; `subtype 1 (clos-apply C (fresh 0)) I64` | `subtype` puts a base under a refinement only through `subtype-into`, which requires the refinement to be top (`:931-932`), so `(refine I64 (>= 0))` and `(refine I64 (> 100))` fail the domain question; a refined codomain forgets to its base (`:915`), so `(refine I64 (>= 0))` passes the codomain question; a Pi codomain against `v-primty` falls to `conv` and fails (`:927`) | agrees. Each census shape lands where the design §4 Shape B says |
| the refusal arm, `lib/typing/diag.chiral:99-116`, `:434-483` | one `Judg` arm and its message, 2 lines, as `jg-buf-unit` (`:115`, `:482`) | `Judg` holds 46 arms. Its one table is `dg-judg-msg` (`:434-483`); `dg-msg` (`:341`) and `dg-doc` (`:690-700`) reach it through `r-judged`. `subj-def` renders its name through `dg-subject-name` (`:436`) | agrees, with one placement constraint from the next row |
| the arm count, `tools/test/arity.sh:548-549`, M7 `:561-575` | not named | Phase 24 counts `Judg`'s heads out of the file and wants 46 (`:548`); M7 replaces the sum's last line, `(jg-not-positive)       (jg-linear-field-decl) (jg-field-nontype))` (`:567`), and wants 47 (`:571`). `E262`'s audited SPEC moves the count to 41 (`docs/elements/specs/E262-one-table-every-compiler-known-SPEC.md:76`); `E271`'s design adds `jg-refine-empty` (`docs/arcs/parts/checker-core-CK34.md:161`, `:176`) | constrains: the new arm goes on a line of its own directly above `:116`, so M7's needle still matches once. The count at `:548` and M7's at `:571` each rise by one from what they read at the build's base commit, with the row text naming `E270`. Today that is 47 and 48 |
| the message table's other reader, `tools/test/doc.sh:341` | not named | Phase 14's mutant edits `(d-text (dg-judg-msg w j))` in `dg-doc` | agrees: untouched |
| the probe, the prior, `compile-front`'s callers | the compile-front site has a reader | `compile-front` is called with `"compile-main"` by `prog/e185-apply-word.prog:117`, `prog/e188-apply-spine.prog:59`, `prog/e259-region-buffer.prog:142` and `prog/optimizer-census.prog:207`, over fixtures whose entries are census shapes; no gate reads a refusal through it | constrains: the gate adds `prog/e270-entry-probe.prog`, which runs `compile-front` on its stdin blob, so the second site has a row and a mutant (§4) |
| other entry names, `lib/evidence/test-floor.chiral:144` | every entry is `compile-main` (design §2 census) | `run-src` calls `(compile-all src "main")`. Its sources are `prog/samples/*.chiral` (`prog/test-runner.prog:41-46`) and inline strings (`:70`; `tools/test/samples/e168_rank_floor.prog:34`, `e168_mut_identical.prog:34-37`, `e170_resolve_observe.prog:55`), every `main` at `(-> I64 I64)`. The seven `(def main (=> Unit Unit)` files under `prog/demo/` (`e51-hello.chiral:4` and six more) are compiled by no path: the shell aliases through `compile-main` (`bin/chirality:95`), which applies `main` to an `I64` and is refused at load today (`bin/chirality compile prog/demo/verify-total.chiral --entry main`: `load: type mismatch`, run 2026-11-07) | agrees: every `main` a compile reaches is admitted. The demos' `Unit` codomain is refused by the contract the day a path compiles them, which is the stub's reading of `eax` |
| the stub, `compile-emit.chiral:22-23`, `:105-108` | the stub passes a dummy 0 and reads `eax` | `xor edi, edi` with the comment "dummy arg0 = 0" (`:105`), `call` (`:106-107`), `mov edi, eax` (`:108`). `E266`'s audited SPEC prepends `sub rsp, imm32` and keeps `xor edi, edi` (`docs/elements/specs/E266-tail-call-past-argument-registers-SPEC.md:78`) | agrees. `E266` moves every ELF's bytes and Phase 58's N61 record with them; this element moves none, so its byte census compares against whichever base it builds on |
| the PRB-132 fixture and Phase 12, `tools/test/test-floor.sh:42-44`, `prog/gate-test-floor.chiral:225-238`, `:327-341` | the fixture leaves `punch/` for a `*_reject_*` name the reject sweep reads | `:43` hands the judge every `find tools/test/samples -type f -name '*_reject_*.prog'`; `:44` hands it `punch/reject_*.prog` only, so `runs_*` reaches no phase. The reject row reads `; want: exit N, `NEEDLE`` and asserts both (`gtf-rej-row`, `:303-324`). `gtf-known-accept` (`:228-238`) holds nine `gtf-ka` rows, all `punch/reject_*`; `runs_entry_refinement_trusted.prog` has none | constrains: the fixture moves to `tools/test/samples/e270_reject_entry_refinement_trusted.prog`, its three lines kept, a header and a want line added. `prog/gate-test-floor.chiral` is not edited: no `gtf-ka` row names the fixture, so none is removed, and no count of reject rows is pinned (`gtf-nonempty`, `:524-528`, asks only that the group is non-empty). The reject group reads one row more than at the build's base: eleven files match `:43` today, so twelve, and more where `E269` (two fixtures), `E271` or `E272` (one each) moved theirs in first. A fixture of this element's own gate under `tools/test/samples/e270/` must not match `*_reject_*`, or `:43` hands it to Phase 12 without a want line |
| the fixture's other citations | not named | `records/lenses/problems.md:1857` (PRB-132's evidence), `docs/definitions/bug-classes.md:84`, `docs/arcs/checker-core-arc.md:233` and `docs/elements/ledger.md:523` name the punch path; `records/findings.md:5073` (FD-152 row 21) names it in a dated row | constrains: step 2 repoints the first four; FD-152 is a dated record and keeps the path it measured |
| `bin/chirality check`, `bin/chirality:160-180` | check reaches the judgment | check compiles through the same compiler (`prog/compiler.prog:15-20` calls `compile-all`), discards the ELF, and appends `(def compile-main (=> I64 I64) ...)` to a file with none (`:171-172`), a census shape | agrees: Phase 12's reject row and the gate's check rows read the refusal through check, exit 1, the text on stderr |
| byte pins | no emitted byte | the judgment adds code to the compiler and no emission path; Phase 58's N61 compares each corpus root's ELF sha256 (`prog/gate-effect-row.chiral:43-45`) | agrees: the corpus stays unchanged, and the build converges at `C1 == C2` |

**Probes, run 2026-11-07** on `bin/chirality-bin` sha256 prefix `17a6769dc042`, the
binary the design and its audit used, from sources written in the session scratchpad,
each `bin/chirality check` then `run`: R5 `(=> I64 Str)` OK, exit 62; R6
`(=> I64 I64 I64)` returning 7 OK, exit 7; R7 `(def compile-main I64 0)` OK, exit 0;
A5 `(=> I64 (refine I64 (>= 0)))` OK, exit 9; A6 `(=> (1 n I64) I64)` returning `n` OK,
exit 0. With the design's P1, P4, P5 and P7, every refusal row of §4 checks clean today.
R5's exit is the low byte of a string pointer, so PRB-132 widens on the codomain side
too: the stub reads a pointer as the exit status.

- **Constraints carried into §3:** the arm sits on its own line above `diag.chiral:116`;
  the Phase 24 counts rise by one from the base commit's figures; the probe gives the
  `compile-front` site a reader; the gate's own fixtures avoid `*_reject_*`; the punch
  fixture moves with no `gtf-ka` edit; four tracked citations of its path are repointed
  in step 2; the shared working tree is clean of other lanes' `lib/` and `prog/` edits
  before the build (step 0).
- **Refusals:** none. Status `draft`.

### Prior art

The design leans by shape on GHC's check of `main` against `IO t` and on Rust's `main`
signature rule with its `Termination` bound; FD-162 (`records/findings.md:5298`) pins
both, GHC refusing at compile time against `IO a` and Rust against `Termination` and
`fn() -> T`, with Go refusing any shaped `main` and C leaving a wrong `main` undefined. Queries run against `records/findings.md`:
`E0580`, `main ::` and `crt0` find nothing; `Termination`, `entry point`,
`program entry` and `_start` match only unrelated rows. One pinned row bears on the
porttype refusal: FD-65 (`records/findings.md:2130`) records that Granule's `main`
carries no grade and discharges its capability requirements by promoting a literal,
`AUGGRCAPS:9`, so a root minted from nothing is the published failure R4 refuses (P7,
the stub's 0 taken as an `Fd`). No claim in this SPEC leans on GHC or Rust; the
`research` run for both stays owed as the design states.

## 3. Change plan (ordered, commit-sized)

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]] (`docs/definitions/working-discipline.md:15-50`): build-new,
> test, promote, generations from the same blob until two consecutive agree, a non-empty
> check before every `cmp`, a stop at `C4`. A comment-only edit counts. Step 1 leaves
> emission alone and should converge at `C1 == C2`.

### Step 0: the preconditions and the baseline
- **Target:** none in the tree.
- **Check:**
  - `git diff --stat HEAD -- lib prog` names no file. Every build compiles the whole of
    `lib/` from the working tree, and `bin/chirality-bin` is tracked, so a promotion
    beside another lane's hunks would carry them. Until it holds, stop and report with
    nothing written.
  - `tools/test/run-tests.sh` may carry other lanes' lines; step 1 stages its one line
    alone (below).
  - Re-take every line of §2 at the base commit. Read the count at `arity.sh:548` and
    M7's at `:571`; record which of `E261`, `E262`, `E266` and `E271` have landed, and count the files `test-floor.sh:43` selects, which `E269`, `E271` and `E272` each raise.
  - The phase number: 62 to 66 are claimed by `E262`, `E82`, `E260`, `E263` and `E266`
    SPECs, and 67 is left to `E269`, scaffolded before this one. Take 68, after a grep of
    `docs/elements/specs/` and `run-tests.sh` shows it unclaimed; otherwise the next free.
  - Re-run the design's entry reader over `lib/`, `prog/` and `tools/test/samples/`:
    the declared shapes are the six of design §2 (316, 56, 49, 10, one `(-> I64)`, one
    refined domain) or a superset whose new shapes each become a row of §4 before step 1.
  - Re-run P1, P5 and P7 and §2's R5 to R7 on the base binary: each checks OK.
  - Save the `gate-check` baseline and `python3 tools/lens/lens.py check`'s count.
- **Size:** 0 lines.

### Step 1: the judgment, the arm, the fixture move and Phase 68, one promotion
- **Why one commit:** the moved fixture reads red under Phase 12 on any binary without
  the judgment, the arm moves Phase 24's count, and the gate is the evidence for the
  judgment.
- **Targets and change:**
  - `lib/typing/diag.chiral`: on a new line directly above `:116`, `(jg-entry-type)`;
    in `dg-judg-msg`, after `jg-buf-unit` (`:482`),
    `((jg-entry-type)       (str-cat "entry type takes I64 or Unit and returns I64: " n))`.
    2 lines.
  - `lib/lowering/compile-front.chiral`, after `front-load` (`:518`), a block headed by a
    comment that states the contract, cites `entry-stub-v2` (`compile-emit.chiral:105-108`)
    and the design, and says an absent entry is emit's:
    ```
    (def entry-dom-ok (-> Value Bool)
      (lam (d) (or (subtype 0 (v-primty "I64") d) (conv 0 d (v-tcon "Unit" nil)))))
    (def entry-cod-ok (-> Clos Bool)
      (lam (c) (subtype 1 (clos-apply c (fresh 0)) (v-primty "I64"))))
    (def entry-refused (-> Str FL)
      (lam (e) (fl-err (str-cat "load: " (dg-msg (r-judged (subj-def e) (jg-entry-type)))))))
    (def entry-gate (-> Sig Str FL)
      (lam (sig e)
        (case (sig-global-ty sig e)
          ((none) (fl-ok sig))
          ((some ty)
            (case (eval-term nil ty)
              ((v-pi q s d c)
                (case (and (entry-dom-ok d) (entry-cod-ok c))
                  (true (fl-ok sig))
                  (false (entry-refused e))))
              (_ (entry-refused e)))))))
    ```
    `compile-front` (`:521-525`): the `fl-ok` arm binds `sig0` and reads
    `((fl-ok sig0) (case (entry-gate sig0 name) ((fl-err m) (fr-err m)) ((fl-ok sig) (front-round sig name nil))))`.
    The E256 paragraph (`:504-509`) gains one sentence: both callers judge the entry on
    `fl-ok`, after every gate inside `front-load`. The five spellings
    `(subtype 0 (v-primty "I64") d)`, `(conv 0 d (v-tcon "Unit" nil))`,
    `(subtype 1 (clos-apply c (fresh 0)) (v-primty "I64"))`, `(_ (entry-refused e))` and
    `(entry-gate sig0 name)` are §4's mutant needles and occur once each in the file.
    About 22 lines.
  - `lib/lowering/compile-all.chiral` (`:65-69`): the same shape,
    `((fl-ok sig0) (case (entry-gate sig0 entry) ((fl-err m) (ca-err m)) ((fl-ok sig) (ca-round sig entry nil))))`;
    `(entry-gate sig0 entry)` occurs once. 2 lines.
  - `tools/test/arity.sh`: `:548` and M7's `:571` each one higher than step 0 read them,
    each row's text naming `E270`'s `jg-entry-type`; the comment above M7 (`:561-565`)
    unchanged. 2 lines.
  - `tools/test/samples/punch/runs_entry_refinement_trusted.prog` moved to
    `tools/test/samples/e270_reject_entry_refinement_trusted.prog`: its three lines kept,
    a header naming E270, PRB-132 and the stub's dummy, and
    ``; want: exit 1, `entry type takes I64 or Unit and returns I64: compile-main` ``.
    `punch/README.md` names no fixture and is untouched. `prog/gate-test-floor.chiral`
    is untouched (§2).
  - Phase 68, on `tools/test/seal.sh` and `prog/gate-seal.chiral`'s form:
    `prog/gate-entry-type.chiral`, the judge, entry `gate-entry-type-main`, about 220
    lines; `tools/test/entry-type.sh`, the front end, about 90 lines, with `seal.sh`'s
    `edit`, `scratch`, `mutant` and `m` (`:47-104`), building and judging nothing itself;
    `prog/e270-entry-probe.prog`, about 25 lines, a raw entry module at `(=> I64 I64)` that
    reads a blob on stdin, runs `(compile-front src "compile-main")` and prints
    `front refused: <m>` or `front ok`, after `prog/e258-seal-probe.prog`; thirteen roots
    under `tools/test/samples/e270/`, none named `*_reject_*` (§4).
  - `tools/test/run-tests.sh`: after the last `run_phase` line,
    `run_phase 68 "the entry's type against the stub's contract (E270)"   entry-type.sh`,
    and the phase list in the header comment. The working file carries other lanes'
    lines, so stage the one line alone by `E258`'s recipe
    (`docs/elements/specs/E258-sandboxed-seal-SPEC.md` step 1, the `run-tests.sh` item):
    the HEAD text to a scratch file, the line added there, `git hash-object -w` and
    `git update-index --cacheinfo`, then `git diff --cached tools/test/run-tests.sh`
    shows that line alone before `git commit -i` over the step's other paths.
- **Byte census:** `E261`'s form (`E261-port-gate-SPEC.md` §3, "The byte census"):
  every root under `lib/` and `prog/` holding `^(def compile-main`, less symlinks, its
  blob cut once from the base commit, compiled serially under the promoted binary and
  under the candidate; a root's record is its size, its sha256 and a refusal's first 300
  characters. Every root agrees, refusals included. The record goes in the scratchpad,
  its counts in the commit message.
- **Build:** `C1 == C2` expected. Phases 7, 12, 13, 14, 24, 25, 28, 58, 61 and 68 green,
  and the full suite against step 0's baseline. Phase 12's reject group reads one row
  more than step 0 counted, the new one `ok`. The registration witness green
  (`tools/test/registration.sh`), which reads the new script; if its reach census moves,
  record the move with `registration.sh --record`, as `E258`'s step 1 does.
- **Size:** M. About 26 lines of compiler source in 3 files (`compile-front` 22,
  `compile-all` 2, `diag` 2), 2 in `arity.sh`, about 335 of gate across the judge, the
  front end and the probe, 1 in `run-tests.sh`, thirteen roots and one moved fixture.
  Promotion. Commit 1.

### Step 2: the tree reads the change
- **Target:** `docs/elements/ledger.md:523` to `built` with Phase 68 named and the
  fixture's new path; `docs/definitions/status-ledger.md`, `E270`'s rung; the roster row
  `checker-core/CK33` in `docs/arcs/checker-core-arc.md`, its state to `built` and its
  `:233` cell's path; `docs/definitions/bug-classes.md:84`, the path; PRB-132
  (`records/lenses/problems.md:1848-1860`), its `evidence:` to the new path and a dated
  `measured:` line naming the refusal, P5, P7 and §2's R5, for its owner's run to close
  through the lens tool.
- **Size:** S, docs only. Commit 2.

**Totals:** two commits, one promotion. Against design §6's 6 files and 120 lines: the
compiler side matches (26 lines), and the gate is larger by the probe and two site
mutants the design's three-mutant gate did not carry, and by `arity.sh`, which holds the
count the arm moves.

## 4. Conformance gate

- **Baseline:** step 0's `gate-check` baseline. `tools/test/entry-type.sh`,
  `prog/gate-entry-type.chiral`, `prog/e270-entry-probe.prog` and
  `tools/test/samples/e270/` absent; every refusal row below checks OK today (§2's
  probes and the design's P1, P4, P5, P7).
- **Expected:** Phase 68 green on one line, every row `ok`, every mutant's red set as
  pinned. Phase 12 green with one reject row more than step 0 counted; Phase 24 green at the risen
  counts; the registration witness green;
  Phase 58's N61 record unchanged; every other phase as the baseline.
- **Named phase:** 68, `run_phase 68 "the entry's type against the stub's contract (E270)"   entry-type.sh`.
- **Form:** each verdict is a row of `prog/gate-entry-type.chiral`, built by
  `judge_build` with the promoted binary and run as `entry-type.sh`'s last command, its
  inputs on stdin as lines: `cc`, `tmp`, `fx <name> <blob>` per root resolved once under
  `lib:prog` (the roots import `prelude/prelude`, `ports/stdio` and `ports/fd`, which no
  mutant edits), `probe <label> <blob>` for the probe resolved over `lib/` and over each
  mutant's scratch `lib/`, and `mut <label> <compiler> <base-src> <mut-src>`. A check row
  compiles the root's blob with the compiler under test and reads the exit and stderr; a
  run row also runs the ELF through `gj-run`. Every deadline is the judge's
  (`records/author-calls.md:546`, `:547`). The judge imports the evidence floor and the
  preludes, and nothing it judges.

**Refused, exit 1, stderr holding `load: entry type takes I64 or Unit and returns I64: compile-main`:**

| row | root | entry type |
|---|---|---|
| R1 | `tools/test/samples/e270_reject_entry_refinement_trusted.prog` | `(=> (refine I64 (> 100)) I64)` |
| R2 | `e270/r2_dom_refine_ge0.prog` | `(=> (refine I64 (>= 0)) I64)` |
| R3 | `e270/r3_dom_str.prog` | `(=> Str I64)`, printing its argument |
| R4 | `e270/r4_dom_fd.prog` | `(=> (1 h Fd) I64)`, closing `h` with `fd-close` |
| R5 | `e270/r5_cod_str.prog` | `(=> I64 Str)` |
| R6 | `e270/r6_two_args.prog` | `(=> I64 I64 I64)` |
| R7 | `e270/r7_not_pi.prog` | `(def compile-main I64 0)` |

**Admitted:**

| row | root | entry type | verdict |
|---|---|---|---|
| A1 | `e270/a1_i64_eff.prog` | `(=> I64 I64)`, body `(+ n 9)` | check OK; compiled and run, exit 9 |
| A2 | `e270/a2_i64_pure.prog` | `(-> I64 I64)` | check OK |
| A3 | `e270/a3_unit_eff.prog` | `(=> Unit I64)`, casing its argument on `unit` | check OK |
| A4 | `e270/a4_unit_pure.prog` | `(-> Unit I64)` | check OK |
| A5 | `e270/a5_cod_refine.prog` | `(=> I64 (refine I64 (>= 0)))` | check OK |
| A6 | `e270/a6_q1_binder.prog` | `(=> (1 n I64) I64)` | check OK |

**Control and probe:**

| row | input | verdict |
|---|---|---|
| C1 | `e270/c1_body_refine.prog`, P2: an `(=> I64 I64)` entry calling `f : (=> (refine I64 (> 100)) I64)` on its argument | refused, `load: cannot prove refinement`, and not the entry text: the body's refusal is the kernel's and precedes the judgment |
| F1 | the probe over R1's blob | prints `front refused: load: entry type takes I64 or Unit and returns I64: compile-main` |
| F2 | the probe over A1's blob | prints `front ok` |
| M0 | the mutant labels | ME1 to ME6, each handed in once, in order |

**The mutants**, each run: a compiler built from `prog/compiler.prog` over a scratch
`lib/` with one edit, its needle matched exactly once and the file changed, else the
base source handed in as the mutant's own and read red. Each mutant compiler differs
from `cc`, runs every row, the probe resolved over its `lib/`, and its whole red set is
pinned; an empty red set fails, and a set that misses its pin prints each red row's
observation beneath it.

| mutant | edit, in `lib/lowering/` | red set | what it shows |
|---|---|---|---|
| ME1 `entry-dom-off` | `compile-front.chiral`: `(subtype 0 (v-primty "I64") d)` to `true` | R1, R2, R3, R4, F1 | the domain clause refuses the four domains |
| ME2 `entry-cod-off` | `compile-front.chiral`: `(subtype 1 (clos-apply c (fresh 0)) (v-primty "I64"))` to `true` | R5, R6 | the codomain clause refuses a pointer and an arrow |
| ME3 `entry-unit-off` | `compile-front.chiral`: `(conv 0 d (v-tcon "Unit" nil))` to `false` | A3, A4 | the `Unit` arm admits both arrows |
| ME4 `entry-nonpi-ok` | `compile-front.chiral`: `(_ (entry-refused e))` to `(_ (fl-ok sig))` | R7 | the non-Pi arm refuses; under the mutant R7 reaches lowering and is refused by some other text or none |
| ME5 `entry-all-site-off` | `compile-all.chiral`: `(entry-gate sig0 entry)` to `(fl-ok sig0)` | R1 to R7 | the compiler's own site calls the judgment; F1 stays green, so the probe reads the other site |
| ME6 `entry-front-site-off` | `compile-front.chiral`: `(entry-gate sig0 name)` to `(fl-ok sig0)` | F1 | `compile-front`'s site calls the judgment |

C1, F2, A1, A2, A5 and A6 are green under every mutant; R1 to R7 are green under ME3 and
ME6. A row red outside its pin is a defect in the edit or the row, and the judge prints
it.

- **Done when:** Phase 68 reads green with ME1 to ME6 each at its pinned red set, Phase
  12's reject group reads `e270_reject_entry_refinement_trusted.prog` refused at exit 1
  with the entry text, Phase 24 reads the risen counts, and the byte census finds every
  `lib/` and `prog/` root unchanged.

## 5. Residue and links

- **Deliberately unbuilt:**
  - pinned sources for GHC's `main :: IO t` check and Rust's `main` rule with
    `Termination`: owed to a `research` run and an `FD` row (design §6, audit R1);
  - the E-F8 re-measure at a row's text: `E262`'s, and this row's next `revisit` once
    `E262` is built (design §5 question 6);
  - the contract under a runtime that hands in root capabilities:
    `records/author-calls.md:754`, unruled; under its option (b) the table of rule 1
    widens in the commit that changes the stub (design §5 question 7);
  - the `(=> Unit Unit)` mains under `prog/demo/`: compiled by no path today, and
    refused by this contract when one is opened, which is the stub's reading; their
    home is whichever arc opens that path.
- **Follow-on:** `E261` and `E266` share files with this build (`compile-front.chiral`;
  the stub this judgment reads) and land in either order; `E262` and `E271` move Phase
  24's `Judg` count in the same lines, so each reads the count at its own base.
- **Related:** [[arcs/parts/checker-core-CK33]], [[arcs/checker-core-arc]],
  `checker-core/CK10` (`E9`), `checker-core/CK34` (`E271`), `enforcement/N70` (`E262`),
  `E261`, `E266`, PRB-132 (`records/lenses/problems.md:1848-1860`), [[banks/runtime]]
  shard C, [[records/findings]] FD-65 and FD-152, [[working-discipline]].
