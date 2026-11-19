---
element: E316
slug: singleton-pass-retypes-only-dict
title: **The singleton pass retypes only the dict binders a body never reads, keeps every escaping signature in a wrapper, and the compile …
design: arcs/parts/lowering-and-emit-LE50.md
status: audited
updated: 2026-11-18
---

# E316 SPEC: **The singleton pass retypes only the dict binders a body never reads, keeps every escaping signature in a wrapper, and the compile …

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/lowering-and-emit-LE50.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

## 1. Deliverable

- **After this runs:** `specialize-singletons` writes `q0` on a dict binder only where every
  occurrence in the rewritten body reaches a callee's `q0` binder or an erased position, settled
  by a fixpoint whose credit at a retyped slot counts only inside a call; one call rule, an
  application that supplies every surviving retyped slot, is read by that credit, by the escape
  walk and by the redirect; a retyped global used other than as a call splits into a worker
  `#(w:<global>)`, named by `lbl-w` in `E310`'s `lib/lowering/label.chiral`, and a wrapper at the
  declared type, with every call redirected to the worker; `sp-run`, the pass at a given rule,
  ends in the loader's kernel `check` over every global of the `Sig` it returns, and
  `front-load` refuses naming each def that fails. `fx2`, `fx9` and `fx19`, which compile and die
  on SIGSEGV under today's binary, exit 42. A new Phase 117 holds the design's eighteen rows and
  fourteen mutants.
- **Chosen shape:** Shape H with the one call rule and workers named by `E310`'s form, (ii) of
  §4 H (design `:574-670`, the call at `:672-698`), gated as the design's §5 draws it
  (`:747-801`), after five audits, the last PASS (`:1383`).
- **Non-goals:** the dead survivors `mach-galo` and `mach-gbnw` still lowered and emitted
  (`lowering-and-emit/LE30`, design question 7); the closure pass's later refusals (`emitted-speed/X12`,
  question 8); a type-correct, value-wrong rewrite (`enforcement/N50`, question 9); a direct
  `case` on the dict removed by the rewrite (Shape E, question 6); the lifted field bodies
  retyped (question 5); `fx7`'s non-lambda def made to lower (`lowering-and-emit/LE57`, question
  15); a `Sig` holding one name twice refused by the check (`checker-core/CK62`, question 19).

**Order.** `E316` blocks on `E310` (`audited`, unbuilt; ledger `docs/elements/ledger.md:563`
reads `design`). `lib/lowering/label.chiral` is absent at HEAD `cad35c0d`, and `lbl-w` is one line
appended to the module `E310`'s step 1 creates (E310 SPEC `:124-146`). So: `E310` implement,
then this SPEC's audit (which may run now, before `E310` builds), then `E316` implement. Step 0
refuses while the module is absent. `E316` built unblocks `enforcement/N84`
(`docs/arcs/enforcement-arc.md:1691`), another lane's row, cited here and edited nowhere. ⚑ 2026-11-18, revisit LE-13 (§7): `E328` also lands first (E315 b to d, then `E328`, then `E316`, `E323`, `E325`, `E326`; E328 SPEC §2 *Order*, accepted in `.planning/DISPATCH-QUEUE.md`), so this element builds on its globals entry `(Pair Str (Pair Term GBody))`.

## 2. What the code forces

Read at HEAD `cad35c0d`; every line below re-taken at HEAD `a760dd07` (after `E260` `2409f649`, `E261` `ac52688e`, `E322` `6fd43edc`) by revisit LE-13, §7. `diff -rq lib <scratch>/le50y/libY` lists only the three files the
design touched, so the design's libraries were cut from the tree as it stands. This run built
the pass as §3 and Appendix A give it (scratch `e316s/libS/`, `E310`'s module copied from
`libY/` to stand in for `E310`), each compile and run one at a time under
`tools/contain/contain.sh -m 1024 -t 900`: C1 by `bin/chirality-bin` and C2 by C1 are
byte-identical at 2,113,912 B (peaks 652 MB and 696 MB), and C1 compiles all twenty fixtures with
the results the design tables: nineteen exit 42 and `fx7` is refused at
`lib/lowering/upper/lower.chiral:473`, "body is not a lambda chain", with no
"specialize-singletons broke a checked def" line.

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `specialize-singletons`, declared `(-> Sig Sig)` at `lib/lowering/upper/specialize-singleton.chiral:187`, defined `:229` | the pass returns the `Sig` or a refusal (§4 D) | three callers read a `Sig`: `front-load` at `lib/lowering/compile-front.chiral:527` (⚑ `:518` before `E261` nested the call inside `port-gate`'s `port-ok` arm), `prog/e186-capture-fields.prog:286`, `prog/e256-closure-dispatch.prog:76`; no gate script needles either probe line (grep of `tools/test/` for `specialize` and `closconv-sig (`) | constrains: the type becomes `(-> Sig SpR)` and the three callers move in the commit that changes it; the probes' success output stays byte-identical, so Phases 26 and 57 read as before |
| `sp-run`, "one function taking the retype as its argument" (design §4 D, `:504-511`) | a function-typed parameter | the compiler already passes functions as values (`str-cmp` into `m-insert-new`, `lib/lowering/mach/asm-reloc.chiral`); the built C1 == C2 above holds with `sp-run` and its argument | agrees |
| HEAD's retype, `dom-q0` and `q0-dom` at `:148-158` | replaced | no caller outside `sp-one` (`:206`) in `lib`, `prog` or `tools`; the candidates `cand-pos` builds are the binders `dom-q0` writes `q0` at, so HEAD's rule is `(ww-emit nil (z-init dn rwg) rw)`, every candidate retyped in place and no split | constrains: both defs go; R12's judge builds HEAD's rule from the pass's own `ww-emit` and `z-init`, so no def stays in `lib` for the gate alone |
| the scratch `libY/` (design §2, the fourth revision) | the shipping text less "the probe-only Shape G and mutant switches" (§6, `:843-847`) | `libY/` carries `z-arm`'s and `z-fix`'s mode argument, `z-arc`, `z-ar`, `z-drop`, `sp-e-gs`, `retype-all`, `ww-split-m` and a `redirect` flag | constrains: all go. Each mutant becomes a one-needle edit of the shipping text (§4), the form `tools/test/gate-judge.sh:90-97` and `tools/test/duplicate-label.sh:83-101` take |
| `z-arm`'s `gs` argument | not stated | read by no branch once the mode switch goes | constrains: kept. M10's replacement reads it to compute the Pi count; the measured probe kept it too |
| the name `bind-ok` (`libY/`) | free | `bind-ok` is a constructor at `prog/prapanca/core/types.chiral:43`, read by `prog/scriba/command-loop.chiral:1680` | constrains: the def is `sp-bind-ok`. Every other new name (`sp-run`, `SpR`, `spr-ok`, `spr-refuse`, `z-*`, `occ-*`, `esc-*`, `ww-*`, `wm-find`, `thr-call`, `ar-call`, `ar-find`, `cand-pos`, `dict-dom`, `pi-arity`, `pi-q0-at`, `q0-at`, `lam-depth`, `lam-inner`, `keep-ok`, `slot-q0c`, `sp-*`, `lbl-w`) matches no def, declare, data or constructor in `lib`, `prog` or `tools/test` (grep, 2026-11-18) |
| the pass's lines 78 to 84 | not named | `lib/memory/alloc.chiral:12` and `docs/banks/verification.md:447` cite `specialize-singleton.chiral:78-84` (`find-singleton`'s count-gate comment); `alloc.chiral` sits in most corpus blobs, so editing its comment moves their `blob-sha256` cells | constrains: no line is added or removed above `:118`. The header rewrite (question 10) keeps fifteen lines, and `dg-msg` is reached through `module/loader`'s own `(import "typing/diag")` (`lib/module/loader.chiral:14`) with no import added. `E310` adds one import line there; that shift is `E310`'s, named in §5 |
| the re-check, "the same `check` the loader runs" (`loader.chiral:402`) | the loader's call | `load-def` calls `(check s2 (ctx-nil) seat-none bodyt (eval-term nil tyt))` against the prefix `Sig`; the re-check passes the returned `Sig` whole. A `t-global` reads only its type (`loader.chiral:416-418`, a comment `E328` rewrites with `load-declare`; the rule itself is `infer-global`'s, `lib/typing/kernel.chiral:1134`), so any `Sig` holding every name checks a body alike | agrees |
| a `Sig` with no singleton | "every global of the returned `Sig`" | `sp-run` returns the loaded `Sig` unchanged when `collect-singles` finds none, as `libY/` measured; that `Sig` is the loader's own output, checked def by def at load | constrains: no re-check on that arm. The re-check runs whenever the pass changed anything, and every row of §4 sits on the other arm |
| `occ-ok` crediting inside `t-pi`, `t-tcon`, `t-refine`, `t-row` while `ww-rw` leaves a call there naming the wrapper (left to this stage by design §9, `:1217-1220`) | not settled | the kernel scores every such term at zero usage: `infer-pi2` returns `uzero` (`lib/typing/kernel.chiral:1180`), `finish-tcon` (`:1423-1425`), `check-ratoms` (`:1822`), and a row "is a type and erases" (`:1080-1081`) (⚑ `:1071`, `:1303-1305`, `:1694`, `:971-972` before `E260` and `E261` grew the kernel) | agrees: an occurrence inside a type former costs nothing, so its credit is sound, and a call left naming the wrapper there checks at the declared type |
| `front-load`'s refusal arm | "no runtime row reaches" it (design `:799-801`) | reached by a mutant compiler: M13's, built over the scratch text, refuses `fx15` with `specialize-singletons broke a checked def: #(w:drv-b): linear binder usage mismatch` (this run) | agrees; the arm prints as designed |
| `lbl-w` in `E310`'s module (design `:687-698`) | one line | `E310`'s step 1 text ends at `lbl-b` (E310 SPEC `:145`); the audit (design `:1411-1430`) found no `E310` needle or reader the line matches | agrees: appended after `lbl-b` |
| `lift-lifted` at `:195` | `E310` moves it to `lbl-lift` (E310 SPEC `:158`) | one `let`; this element edits nothing there | constrains: order only. Step 0 re-reads the file after `E310` lands |
| the fixtures' home | `tools/test/samples/le50_*` (design question 11, written before the element had a number) | every gate's samples sit in a directory named for its element: `samples/e272/`, `e277/`, `e259/` | constrains: `tools/test/samples/e316/`, the design's ids as stems (`fx.prog`, `fx2.prog` to `fx19.prog`, `fx25.prog`). The scratch originals do not persist, so Appendix B carries the text |
| the phase number | "the next free number" (question 11) | `run-tests.sh` dispatches up to 100 at HEAD; audited SPECs claim 101 to 116 (`E176` 115, `E314` 116); another lane holds an uncommitted `run_phase 46` (E243) | constrains: Phase 117, re-read at step 0 |
| the corpus record, `tools/test/samples/e39/corpus.tsv` | not named | of its 38 roots one blob holds the pass: `prose-lint` (resolved under `lib:prog`, grepped for `(def specialize-singletons`, 2026-11-18); `e259/q_no_buffer.prog` and `e185_apply_word.prog` hold none | constrains: step 1 re-records `prose-lint`'s `blob-sha256` and `elf-sha256` through Phase 58's `--record` (`tools/test/effect-row.sh:39`, `:88`); a second row moving stops the step |
| mutant needles | each edit matches once | every needle in §4 matches the Appendix A text exactly once (`grep -cF`, this run). M5 and M13 carry an inline lambda; a compiler built over each type-checks and lowers (2,113,912 B, peaks 654 MB and 651 MB) | agrees |
| M5, "the re-check visits only the globals whose type the pass changed" | one edit | naming the changed set needs the input types inside `sp-check-sig`, which takes the returned `Sig` alone | constrains: the run edit visits the globals whose type carries a Pi. That set holds every changed global, since the retype rewrites Pi binders alone, so `the-pol` and `alloc-growing`, whose types carry none, go unvisited under both and R12 reddens under both (the design's basis, `:781`) |
| M14, "named as `h` plus `$w`, freshened against the program's globals" | H as built | the freshness loop needs the program's globals inside `ww-map`, which the shipping `ww-map` does not take | constrains: the run edit is `h` plus `$w` with no loop. Measured this run: its compiler refuses `fx25` with `duplicate label (an object def collides with the linked runtime): drv$w`, the source `drv$w` colliding with `drv`'s worker. The freshened form was measured red at design (`p7x`, `X.c1`, `:790`) |

- **Constraints carried into §3:** the type change and its three callers in one commit; the
  probe switches stripped; `dom-q0` and `q0-dom` removed; `sp-bind-ok`; the header held at fifteen
  lines and no import added; `lbl-w` after `lbl-b`; fixtures under `samples/e316/`; Phase 117;
  the `prose-lint` corpus row; M5 and M14 as run edits.
- **Refusals:** none. Every target admits Shape H.

**Serial edits with siblings.** Strict order with `E310` only. With the rest, whichever lands
second re-reads the lines it edits at its own step 0:

| sibling | shared files | its lines | this SPEC's lines |
|---|---|---|---|
| `E310` (audited) | `specialize-singleton.chiral`, `lowering/label.chiral`, `prog/e256-closure-dispatch.prog`, `prog/e186-capture-fields.prog`, `corpus.tsv`, `run-tests.sh` | a new import near `:16`, `:195`; the module; a new import in each probe, `e256:64`, `:78`, `e186:288`, `:291` (E310 SPEC `:168-171`), inside the `case` each probe's line here wraps; the `prose-lint` row; Phase 112 | `:1-15`, `:148-158`, `:187-188`, `:206`, `:229-232`; one line after `lbl-b`; `e256:76`, `e186:286`, each one line lower after `E310`'s import; the same row; Phase 117. Strict: `E310` first |
| `E243` (audited; another lane holds its uncommitted `run_phase 46`) | `compile-front.chiral`, `prog/e186-capture-fields.prog`, `run-tests.sh` | `:58-78`, +79 −42 (E243 SPEC `:78`, `:159`); the comments at `e186:21`, `:39` (`:146-150`); Phase 46 | `front-load`, `:527`, which moves with that diff; `e186:286`; one line |
| `E315` (audited) | `compile-front.chiral` | `peel-globals`, `:361-370` (its §3) | `front-load`, `:527` |
| `E294`, `E295`, `E297`, `E300` (audited) | `corpus.tsv`, `run-tests.sh` | the `prose-lint` row; one `run_phase` line each | the same row; one line |

## 3. Change plan (ordered, commit-sized)

### Step 0: preconditions, no commit

- **Target:** none in the tree.
- **Change:** a worktree of `HEAD` (the shared tree holds other lanes' edits; no stash). Refuse
  unless `lib/lowering/label.chiral` exists and defines `lbl-shut` and `lbl-lift`, and
  `specialize-singleton.chiral` imports `lowering/label` and calls `lbl-lift` in `lift-lifted`:
  that is `E310` built; and unless `lib/typing/kernel.chiral` declares `GBody` and `sig-globals` answers `(List (Pair Str (Pair Term GBody)))`, that is `E328` built. Re-read every line §2 cites in `specialize-singleton.chiral`,
  `compile-front.chiral`, `e256-closure-dispatch.prog` and `e186-capture-fields.prog`, and read
  which of `E243`, `E315`, `E294`, `E295`, `E297`, `E300` have landed. Read the highest `run_phase` claimed across
  `run-tests.sh`, `docs/elements/specs/` and the queue, and take the next number if 117 is gone.
  Copy `bin/chirality-bin` to the worktree's scratch as `base` for step 2's conviction run. Save
  the gate-check baseline for Phases 25, 26, 57, 58, 60, 70 and 112. Write Appendix B's twenty
  fixtures and check each body hash.
- **Size:** S.

### Step 1: the pass, the re-check, `lbl-w`, `front-load`, the probes, the corpus row

- **`lib/lowering/label.chiral`:** append after `lbl-b`:
  `(def lbl-w (-> Str Str) (lam (name) (lbl-shut "w" name)))   ; E316: the worker of a split global`.
- **`lib/lowering/upper/specialize-singleton.chiral`:**
  - the header, lines 1 to 15, replaced by Appendix A's fifteen lines (question 10: the claim
    that a threaded dict blocks the lowerer goes, measured false by `fx4`);
  - `dom-q0` and `q0-dom` with their declares (`:148-158`) removed;
  - the declares of `specialize-singletons` and `sp-finish` (`:187-188`) removed;
  - `sp-one` (`:206`) keeps the declared type and rewrites a `gb-defined` body by `sp-rw`, carrying `gb-declared` as `E328` does (Appendix A);
  - `specialize-singletons` and `sp-finish` (`:229-232`) replaced by Appendix A's block,
    appended after `drop-pruned`: `SpR`; the call rule (`z-arm`, `thr-call`, `ar-call`); the
    occurrence walk (`occ-ok` and its four list walkers, `occ-spine`, `occ-args`, `slot-q0c`,
    `sp-bind-ok`); the candidates (`dict-dom`, `cand-pos`, `z-init`); the fixpoint (`keep-ok`,
    `z-step`, `z-size`, `z-fix`); `q0-at`; the escape walk (`esc-t` and its walkers, `esc-sp`,
    `esc-gl`); the split (`wm-find`, `ww-map`, `ww-rw` and its walkers, `ww-sp`, `ww-mk`,
    `ww-args`, `ww-lams`, `ww-emit`, `ww-rw-gs`, `ww-split`); `sp-w-gs`; the re-check
    (`sp-recheck`, `sp-check-sig`); `sp-finish` taking the rule; `sp-run`;
    `specialize-singletons` as `(sp-run sp-w-gs s)`.
- **`lib/lowering/compile-front.chiral`, `front-load` (`:527`):** the `port-ok` arm inside `tot-proven` cases on
  the result: `spr-refuse` becomes
  `(fl-err (str-cat "specialize-singletons broke a checked def:\n" m))`, `spr-ok s2` becomes
  `(fl-ok (seal-erase s2))`.
- **`prog/e186-capture-fields.prog:286`, `prog/e256-closure-dispatch.prog:76`:** each cases on
  the pass's result before `closconv-sig`; `spr-refuse` prints the probe's own absent tag with
  the message (`e186-absent`, `e256-say "absent ..."`), and `spr-ok` carries on as today.
- **`tools/test/samples/e39/corpus.tsv`:** Phase 58 `--record` from the candidate; the diff
  touches `prose-lint`'s two hash cells alone.
- **Build rule** ([[working-discipline]]): blob from the worktree's `lib:prog`, C1 by
  `bin/chirality-bin`, C2 by C1, a non-empty check before each `cmp`, `(ulimit -s unlimited; …)`
  on each build, each under `tools/contain/contain.sh -m 1024 -t 900`. Expected `C1 == C2`:
  measured on the scratch copy (§2), and the design's claim that the pass moves no byte of the
  compiler's own lowering (`:857-860`). `C1 != C2` falsifies that claim and stops the step for a
  `revisit` on the design. Before promoting, with `CHIRALITY_COMPILE` set to C2: Phases 25, 26,
  57, 58, 60, 70 and 112 read as the step 0 baseline (58 after its record), and C2 compiles
  `fx2`, `fx9`, `fx19`, `fx25` to exit 42. Then promote.
- **Size:** L. About 216 lines added and 27 removed in the pass (the scratch copy, Appendix A),
  1 in the module, 3 in `front-load`, about 4 in each probe, one corpus row.

### Step 2: Phase 117

- **Fixtures:** `tools/test/samples/e316/`, the twenty files of Appendix B.
- **Judge:** `prog/gate-singleton-pass.chiral`, entry `gate-singleton-pass-main`, built through
  `tools/test/judge.sh`'s `judge_build` (`:51-60`). It imports `lowering/compile-front` and
  calls the pass in-process, as the design's `p7` does. Input lines: `cc <path>`,
  `compiler <blob>`, `fx <id> <blob>`, then `mut <name> <path> <pin>` lines. It loads each blob
  once with `load-source-batched`, runs `specialize-singletons` and `(sp-run gsp-head-rule …)`
  on the loaded `Sig`, reads each named global's quantities as the design's `p7` prints them
  (`0`, `1`, `w` per Pi binder), and judges R1 to R12 and R16 to R18 as the design's table
  states them (`:756-773`). R2's "at least one driver binder reads `0`" is a count of binders
  that read `w` in the loaded type and `0` after the pass, above zero. It compiles R13 to R15's
  fixtures with `cc` and runs each under its own deadline (`gj-run`, as `E208`'s floor does).
  `gsp-head-rule` is `(lam (dn rwg rw) (ww-emit nil (z-init dn rwg) rw))`.
- **Mutants:** a mutant judge cannot read stdin, so each is a copy of the judge with the input
  lines baked into a constant (`tools/test/gate-judge.sh:17-21`, `baked()` at `:83`). M0 and M1
  to M10, M12 to M14 are mutant judges, each built over a scratch `lib/` with one edit
  (`mutlib()`, `:90-97`); M11 is a mutant compiler over a scratch `lib/`
  (`duplicate-label.sh:83-101`) that compiles and runs `fx6`, `fx8`, `fx10`. The base judge runs
  each mutant and compares its red set with the pin. A needle that does not match exactly once,
  or a mutant that does not build, fails its row. A mutant judge's baked lines carry no `cc`
  line: R13 to R15 read the promoted binary, which no judge edit reaches, so they run in the
  base judge alone and a mutant judge's red set is over R1 to R12 and R16 to R18. M11's `mut`
  line names its compiler, and the base judge reads R13 on `fx6`, `fx8`, `fx10` with it in
  place of `cc`.
- **Build rule:** none owed in this step. The judge is a gate program outside
  `prog/compiler.prog`'s closure, compiled by the promoted binary through `judge_build`; no
  file the compiler is built from changes.
- **Front end:** `tools/test/singleton-pass.sh`: resolves the compiler's blob and the twenty
  fixtures, builds the mutants, builds the judge last and hands it the lines.
- **Dispatch:** `run_phase 117 "the singleton pass keeps every checked body checkable (E316)" singleton-pass.sh`.
- **Pins:** measured on the promoted binary, each recorded as an exact red set, and each must hold
  the rows the design names for it (§4's table); a pin missing a named row stops the step.
- **Conviction run:** the front end with `CHIRALITY_COMPILE` at step 0's `base`: R13 red on
  exactly `fx2`, `fx9`, `fx19`, each exit 139. Recorded in the commit message.
- **Wall time and peak:** measured and recorded in the commit message; the phase runs under the
  suite's cap.
- **Size:** fixtures about 210 lines; judge about 350 (design `:851-853`); front end about 130;
  one `run_phase` line. M to L.

### Step 3: records

- **Target:** `docs/elements/ledger.md:569`, `E316` to `built`, its check naming Phase 117;
  the roster row `docs/arcs/lowering-and-emit-arc.md:691` to `built`; PRB-215
  (`records/lenses/problems.md:2853`) and PRB-216 (`:2861`), each state line edited in place to
  `FIXED` with `E316` and Phase 117 named, no line added (the file is cited by line). PRB-220
  (`:2911`) stays `OPEN` for `checker-core/CK62`'s half, as its owner field reads.
- **Size:** S.

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]]: build-new, test, promote, generations from the same blob until two
> consecutive agree, a non-empty check before every `cmp`, a stop at `C4`. A comment-only edit
> counts.

## 4. Conformance gate

- **Baseline:** no phase or probe runs the kernel over the `Sig` the pass returns (design §7 to
  §11). Today's binary compiles `fx2`, `fx9` and `fx19` and each dies on SIGSEGV, exit 139
  (design `:925`, `:1074`, `:1295`); the loader's check over the compiler's `Sig` after
  the pass refuses `mach-galo`, `mach-gbnw` and `alloc-growing` (PRB-215).
- **Expected:** Phase 117 green on the promoted binary: R1 to R18 hold as the design's table
  states them (`:756-773`), and M0 to M14 each read their pin. Phases 25, 26, 57, 58, 60, 70 and
  112 as the step 0 baseline, 58 with `prose-lint`'s row re-recorded.
- **Named phase:** Phase 117, "the singleton pass keeps every checked body checkable (E316)",
  `tools/test/singleton-pass.sh`.
- **Mutant:** fourteen, one per rule, plus M0. Each edit is to
  `lib/lowering/upper/specialize-singleton.chiral` in a scratch `lib/`; each needle matches
  Appendix A once:

| mutant | needle | replacement | the pin holds at least | design row |
|---|---|---|---|---|
| M0 | none | none | nothing: the path alone, pin empty | none: the harness control, as `duplicate-label.sh:101` |
| M1 | `(ww-split rw (z-fix rw (z-init dn rwg)))` | `(ww-split rw (z-init dn rwg))` | R2, R3, R4 | `:777` |
| M2 | `((t-case sc arms df) (and (occ-ok ar gs z sc i)` | `((t-case sc arms df) (and true` | R2, R3, R4 | `:778` |
| M3 | `(case (and c (sp-mem-i (sp-z-find z h) k)) (true true)` | `(case false (true true)` | R5, R17 | `:779` |
| M4 | `((cons c0 cr) (sp-check-sig (sp-finish rule s` | `((cons c0 cr) (spr-ok (sp-finish rule s` | R12 | `:780` |
| M5 | `(sp-recheck s (sig-globals s) nil "")` | `(sp-recheck s (filter (Pair Str (Pair Term GBody)) (lam (p) (case p ((pair n tb) (case tb ((pair ty bd) (<i 0 (pi-arity ty))))))) (sig-globals s)) nil "")` | R12 | `:781` |
| M6 | `(false (z-fix gs z2))` | `(false z2)` | R6 | `:782` |
| M7 | `(thr-call (ar-find ar h) n)` | `true` | R7, R8, R10, R11 | `:783` |
| M8 | `(ww-emit wm z (ww-rw-gs wm rw))` | `(ww-emit wm z rw)` | R8 | `:784` |
| M9 | `(cons (pair nm (+ 1 (sp-imax ks))) (z-arm gs r))` | `(cons (pair nm 1) (z-arm gs r))` | R10 | `:785` |
| M10 | the same needle | `(cons (pair nm (case (sp-ty-of gs nm) ((none) 0) ((some ty) (pi-arity ty)))) (z-arm gs r))` | R9 | `:786` |
| M11 | `(ww-lams (ww-args (t-global wn) (pi-arity ty) 0) (pi-arity ty))` | `(ww-lams (ww-args (t-global wn) n 0) n)` | R13 on `fx6`, `fx8`, `fx10`; the kernel rows stay green | `:787` |
| M12 | `(occ-args ar gs z h (ar-call ar h (sp-tlen args)) args 0 i)` | `(occ-args ar gs z h true args 0 i)` | R16 | `:788` |
| M13 | `(let (ar (z-arm rw z))` | `(let (ar (map-list (Pair Str I64) (Pair Str I64) (lam (p) (case p ((pair nm k) (pair nm (case (sp-ty-of rw nm) ((none) 0) ((some ty) (pi-arity ty))))))) (z-arm rw z)))` | R16, R9 | `:789` |
| M14 | `(pair k (lbl-w nm))` | `(pair k (str-cat nm "$w"))` | R18 | `:790` |

  M7 is Shape D: `ar-call` answering true credits every application and finds no escape, so
  nothing splits. M9 and M10 edit the threshold every reader takes, as the design's modes 2 and 1
  did; M13 edits the split's table alone. The design's further reddenings of R13 under M7 and
  M14 were measured with compilers (`D.c1`, `X.c1`, and this run's M14 compiler on `fx25`) and
  stay evidence; per the design (`:747-752`) only M11 rebuilds a compiler in the phase. The
  conviction run of step 2 is R13's own mutant at the binary level: today's pass.
- **Done when:** Phase 117 is green on the promoted binary with M0 to M14 at their pins, each pin
  holding its named rows, the conviction run reads R13 red on exactly `fx2`, `fx9`, `fx19`, and
  Phases 25, 26, 57, 58, 60, 70 and 112 read as their baseline.

## 5. Residue and links

- **Deliberately unbuilt:** the dead survivors' emission (`lowering-and-emit/LE30`); the closure
  pass's refusals after `closconv-sig-x` (`emitted-speed/X12`); the value axis of a translation
  (`enforcement/N50`); a non-lambda def lowering, `fx7` (`lowering-and-emit/LE57`); the check's
  refusal of a repeated name (`checker-core/CK62`, PRB-220).
- **Owed outside this element:** `E310`'s import line shifts `specialize-singleton.chiral:78-84`
  by one, so `lib/memory/alloc.chiral:12` and `docs/banks/verification.md:447` go stale when
  `E310` lands; `E310`'s SPEC names neither (grep, 2026-11-18). That is `E310`'s implement step
  or a `doc-audit` run, and this element adds no further shift. `docs/arcs/emitted-speed-arc.md:134`
  lists the pass as "the one monomorphizer in the tree", IMPLEMENTED at
  `specialize-singleton.chiral:229`, a line this element moves and an element it does not name
  (the design's paraphrase, `:106`); a `doc-audit` item once `E316` builds. PRB-216's evidence lacks `fx6`, `fx8`, `fx9`, `fx13`, and PRB-220's lacks `fx26`,
  `fx27` (design `:1142`, `:1252`, `:1471-1472`); the session's.
- **Follow-on:** `enforcement/N84` (`docs/arcs/enforcement-arc.md:1691`), whose blocking condition
  names this row; cited only.
- **Prior art.** No new fork at this stage: the build order, `sp-run`'s argument, the needles and
  the fixtures' home are this tree's own. The shape's precedents stand pinned: per-pass type
  re-checks, GHC's Core Lint and Linear Core's re-typing of every pass (`FD-200`,
  `records/findings.md:5925`); LLVM's DeadArgumentElimination and GHC's worker/wrapper split, a
  worker at the new type and a wrapper at the old, its identity a fresh unique (`FD-203`, `:5986`).
  `E310` gets the worker's distinctness by form; its own prior art (Lean 4's inaccessible names,
  GHC's `$w`, Scheme's `gensym`) is unpinned and owed by `E310`'s SPEC §5. Queried
  `records/findings.md` for `dcore-lint`, `worker`, `wrapper`, `absence`: each hit is `FD-200` or
  `FD-203`.
- **Related:** [[arcs/parts/lowering-and-emit-LE50]], [[arcs/lowering-and-emit-arc]] requirement 8
  (`:245`), [[goals/enforcement]], `E310`, PRB-215, PRB-216, PRB-220, PRB-70 (`:982`),
  `records/author-calls.md:556`, `:558`, `:760`, [[arcs/parts/emitted-speed-X12]] P4.

## 6. SPEC audit, 2026-11-18

`pipeline-audit` at SPEC level, at `HEAD` `d2fb8a07`. **Verdict: PASS.** No blocking FLAG.
Nothing was built: `lib/lowering/label.chiral` is absent, so `E310` has not landed.

- **Citation truth.** Every `file:line` in §1 to §5 opened at `HEAD`: the pass
  (`:148-158`, `:187-188`, `:195`, `:206`, `:229-232`, `:78-84`), `front-load` `:518`, the
  probes `e186:286` and `e256:76`, `loader.chiral:14`, `:402`, `:416-418`, the kernel's zero
  usage at `:1071`, `:1303-1305`, `:1694` (and its cons arm returning the rest's), `:971-972`,
  `lower.chiral:473`, `types.chiral:43`, `command-loop.chiral:1680`, `alloc.chiral:12`,
  `verification.md:447`, `judge.sh:51-60`, `gate-judge.sh:17-21`, `:83`, `:90-97`,
  `duplicate-label.sh:83-101`, `effect-row.sh:39`, `:88`, ledger `:563` and `:569`, the roster
  row `:691`, requirement 8 `:245`, `enforcement-arc.md:1691`, PRB-215, PRB-216, PRB-220,
  PRB-70, `FD-200`, `FD-203`, `author-calls.md:556`, `:558`, `:760`, E310 SPEC `:124-146`,
  `:145`, `:158`, and the design's `:504-511`, `:574-670`, `:672-698`, `:687-698`,
  `:747-801`, `:843-847`, `:851-860`, `:925`, `:1074`, `:1217-1220`, `:1295`, `:1411-1430`.
  Four fixed: the last PASS is `:1383` (the heading at `:1380`); PRB-216's missing evidence is
  at design `:1142` and `:1252`, PRB-220's at `:1471-1472`; `emitted-speed-arc.md:134` does
  not carry the words quoted from it, which are the design's paraphrase at `:106`, so §5 now
  states what the arc's row holds.
- **Code-forces honesty.** No shape re-decided. The two run edits that differ from the
  design's mutant wording, M5 (a Pi in the type) and M14 (no freshening loop), are reported
  in §2 with the reason and each still reddens the row the design names, by the design's own
  basis (`:781`) and by this SPEC's M14 compiler. HEAD's rule rebuilt as
  `(ww-emit nil (z-init dn rwg) rw)` matches `q0-dom` binder for binder: `cand-pos` walks the
  same codomain spine `q0-dom` does and skips only binders already at `q0`, which `dom-q0`
  leaves unchanged. The siblings were short: `E310` also edits `e256:78`, `e186:288`, `:291`
  and adds an import to each probe (E310 SPEC `:168-171`), inside the `case` this SPEC wraps,
  and `E243` (audited, in flight in another lane) moves `compile-front.chiral` by +79 −42 and
  edits two comments in `e186`. Both added to §2's table and to step 0's re-read.
- **Plan sizing and the build rule.** Step 1 is one commit because the type change, its three
  callers and the corpus row cannot land apart; it states the build rule, expects `C1 == C2`
  (measured on the scratch copy, and the design's `:857-860`), converging at generation one,
  and names `C1 != C2` as a stop for a `revisit`. Step 2 now says why it owes no build rule:
  its judge is outside `prog/compiler.prog`'s closure.
- **Gate soundness.** R1 to R18 are the design's table (`:756-773`) and every mutant's
  "design row" cell resolves to its row at `:777-790`; each pin's named rows equal the
  design's reddened kernel rows, and the R13 reddenings the design measured under M7 and M14
  with compilers stay evidence, as §4 says, since only M11 rebuilds a compiler (`:747-752`).
  M3's edit is the design's `M3f-unused-only` (`:167-169`). Each needle matches Appendix A
  once and HEAD's file not at all, and each replacement keeps the needle's paren balance.
  Step 2 now states that mutant judges carry no `cc` line and how M11's compiler reaches R13.
  The twenty fixtures in Appendix B match the archive (`records/probes/session-5ac3cc62-e316.tar.xz`,
  `le50/`, `le50/a3/`, `le50x/`, `le50x/a4/`, `le50y/a5/`) on the `tail -n +2` hash, and
  every global a row reads is defined once in its fixture.
- **Phase 117** is free: `run-tests.sh` dispatches up to 100 at `HEAD` and in the working
  tree, specs claim 101 to 116, and no spec, arc, record or queue line claims 117 or above
  but this one.
- **`E310` and `lbl-w`.** `E310`'s SPEC is `audited`, its ledger row reads `design`, and
  its module ends at `lbl-b` (`:145`). `lbl-w` takes its form: kind `w`, no numeric field,
  the source name last, built by `lbl-shut`; no kind of `E310`'s is `w`, and the colon ending
  each head keeps `#(w:` apart from every other.
- **Residue.** Every `E#` named is minted: `E310`, `E243`, `E315`, `E294`, `E295`, `E297`,
  `E300`, `E176`, `E314`, `E208`.
- **Prior art.** No fork at this stage; §5 states the pinned precedents (`FD-200`, `FD-203`)
  and leaves `E310`'s naming precedents owed to `E310`'s SPEC §5, as that SPEC says (`:279`).

**Next step.** `E310` implement; then `E316` implement from this SPEC.

## Appendix A: the pass's new text

Measured as scratch `e316s/libS/` (body sha256 prefix `7290cbbec9dbffb9` with `E310`'s import
simulated at line 17); C1 == C2 at 2,113,912 B. ⚑ 2026-11-18, revisit LE-13 (§7): that text read the entry as `(Pair Str (Pair Term Term))` and `t-pi` with four fields; the listing below spells `E328`'s `GBody` entry and `E260`'s fifth `t-pi` field, and type-checks over a stand-in of `E328`'s carrier. The header, lines 1 to 15:

```
; ===========================================================================
; lib/specialize-singleton.chiral -- port of chirality/specialize.py
; specialize_singletons, the compile pass that monomorphizes a SINGLETON
; record-of-functions dictionary (a backend vtable like Mach/x64).
;
; A data type whose ctor fields are (partly) FUNCTIONS, of which exactly ONE
; value is ever constructed, has each projector applied to that value rewritten
; to the field's target, WITHOUT touching the source abstraction ("the pass, not
; the programmer, removes the seam"; P4 intact: Mach stays retargetable,
; mach-listing stays a conforming second instance). Runs in compile-front BEFORE
; closconv-sig (lower.py's order). E316: a dict binder reaches q0 only where the
; rewritten body never reads it, a retyped global used other than as a call
; splits into a worker #(w:<name>) and a wrapper, and sp-run ends in the kernel.
; Sig -> SpR. Operates on Term directly (no Core).
; ===========================================================================
```

`sp-one`:

```
(def sp-one (lam (pm dnames p) (case p ((pair nm tb) (case tb ((pair ty gb) (pair nm (pair ty (case gb ((gb-defined body) (gb-defined (sp-rw pm body))) ((gb-declared) gb))))))))))
```

The block after `drop-pruned`, in place of `:229-232`:

```
;; ---- E316: the retype by construction, the worker/wrapper split, the kernel re-check ----
(data SpR () (spr-ok (sig Sig)) (spr-refuse (names (List Str)) (msg Str)))
(declare sp-z-find (-> (List (Pair Str (List I64))) Str (List I64)))
(def sp-z-find (lam (z nm) (case z (nil nil) ((cons p r) (case p ((pair n ks) (case (str-eq n nm) (true ks) (false (sp-z-find r nm)))))))))
(declare sp-mem-i (-> (List I64) I64 Bool))
(def sp-mem-i (lam (xs k) (case xs (nil false) ((cons x r) (case (=i x k) (true true) (false (sp-mem-i r k)))))))
(declare sp-ty-of (-> (List (Pair Str (Pair Term GBody))) Str (Maybe Term)))
(def sp-ty-of (lam (gs nm) (case gs (nil (none)) ((cons p r) (case p ((pair n tb) (case (str-eq n nm) (true (case tb ((pair ty bd) (some ty)))) (false (sp-ty-of r nm)))))))))
(declare pi-q0-at (-> Term I64 Bool))
(def pi-q0-at (lam (t k) (case t ((t-pi q s d c m) (case (=i k 0) (true (case q ((q0) true) (_ false))) (false (pi-q0-at c (- k 1))))) (_ false))))
(declare pi-arity (-> Term I64))
(def pi-arity (lam (t) (case t ((t-pi q s d c m) (+ 1 (pi-arity c))) (_ 0))))
(declare ar-find (-> (List (Pair Str I64)) Str I64))
(def ar-find (lam (ar g) (case ar (nil -1) ((cons p r) (case p ((pair n k) (case (str-eq n g) (true k) (false (ar-find r g)))))))))
(declare sp-imax (-> (List I64) I64))
(def sp-imax (lam (xs) (case xs (nil -1) ((cons x r) (let (m (sp-imax r)) (case (<i m x) (true x) (false m)))))))
;; the one call rule. A global with a surviving retyped slot has a threshold, its highest
;; surviving slot plus one, built from the current candidate set by z-arm alone. An application
;; of h with n arguments is a call when h has no surviving slot or n reaches the threshold.
;; The fixpoint's credit, the escape walk and the redirect each read thr-call and nothing else.
(declare z-arm (-> (List (Pair Str (Pair Term GBody))) (List (Pair Str (List I64))) (List (Pair Str I64))))
(def z-arm (lam (gs z) (case z (nil nil) ((cons p r) (case p ((pair nm ks) (case ks (nil (z-arm gs r))
  ((cons k kr) (cons (pair nm (+ 1 (sp-imax ks))) (z-arm gs r))))))))))
(declare thr-call (-> I64 I64 Bool))
(def thr-call (lam (k n) (or (<i k 0) (not (<i n k)))))
(declare ar-call (-> (List (Pair Str I64)) Str I64 Bool))
(def ar-call (lam (ar h n) (thr-call (ar-find ar h) n)))
(declare sp-tlen (-> (List Term) I64))
(def sp-tlen (lam (xs) (case xs (nil 0) ((cons x r) (+ 1 (sp-tlen r))))))
;; an occurrence at slot k of h is credited when h's binder k is declared q0, or when (h, k)
;; still stands and the application is a call (c)
(declare slot-q0c (-> (List (Pair Str (Pair Term GBody))) (List (Pair Str (List I64))) Str Bool I64 Bool))
(def slot-q0c (lam (gs z h c k) (case (and c (sp-mem-i (sp-z-find z h) k)) (true true)
  (false (case (sp-ty-of gs h) ((none) false) ((some ty) (pi-q0-at ty k)))))))
(declare occ-ok (-> (List (Pair Str I64)) (List (Pair Str (Pair Term GBody))) (List (Pair Str (List I64))) Term I64 Bool))
(declare occ-ok-l (-> (List (Pair Str I64)) (List (Pair Str (Pair Term GBody))) (List (Pair Str (List I64))) (List Term) I64 Bool))
(declare occ-ok-a (-> (List (Pair Str I64)) (List (Pair Str (Pair Term GBody))) (List (Pair Str (List I64))) (List KArm) I64 Bool))
(declare occ-ok-r (-> (List (Pair Str I64)) (List (Pair Str (Pair Term GBody))) (List (Pair Str (List I64))) (List RfAtom) I64 Bool))
(declare occ-ok-e (-> (List (Pair Str I64)) (List (Pair Str (Pair Term GBody))) (List (Pair Str (List I64))) (List REnt) I64 Bool))
(declare occ-spine (-> (List (Pair Str I64)) (List (Pair Str (Pair Term GBody))) (List (Pair Str (List I64))) Term (List Term) I64 Bool))
(declare occ-args (-> (List (Pair Str I64)) (List (Pair Str (Pair Term GBody))) (List (Pair Str (List I64))) Str Bool (List Term) I64 I64 Bool))
(def occ-ok (lam (ar gs z t i)
  (case t
    ((t-var v) (not (=i v i)))
    ((t-app f a) (occ-spine ar gs z t nil i))
    ((t-lam b) (occ-ok ar gs z b (+ i 1)))
    ((t-let q v b) (and (case q ((q0) true) (_ (occ-ok ar gs z v i))) (occ-ok ar gs z b (+ i 1))))
    ((t-ann e ty) (occ-ok ar gs z e i))
    ((t-pi q s dom cod m) (and (and (occ-ok ar gs z (seat-row s) i) (occ-ok ar gs z (seat-row s) (+ i 1)))
                             (and (occ-ok ar gs z dom i) (occ-ok ar gs z cod (+ i 1)))))
    ((t-con home nm as) (occ-ok-l ar gs z as i))
    ((t-tcon nm as) (occ-ok-l ar gs z as i))
    ((t-case sc arms df) (and (occ-ok ar gs z sc i) (and (occ-ok-a ar gs z arms i)
                           (case df (none true) ((some d) (occ-ok ar gs z d i))))))
    ((t-refine b ats) (and (occ-ok ar gs z b i) (occ-ok-r ar gs z ats i)))
    ((t-row top es vs) (and (occ-ok-e ar gs z es i) (occ-ok-l ar gs z vs i)))
    (_ true))))
(def occ-ok-l (lam (ar gs z ts i) (case ts (nil true) ((cons x r) (and (occ-ok ar gs z x i) (occ-ok-l ar gs z r i))))))
(def occ-ok-a (lam (ar gs z as i) (case as (nil true) ((cons a r) (case a ((karm cn nv b) (and (occ-ok ar gs z b (+ i nv)) (occ-ok-a ar gs z r i))))))))
(def occ-ok-r (lam (ar gs z as i) (case as (nil true) ((cons a r) (case a ((r-atom op x) (and (occ-ok ar gs z x i) (occ-ok-r ar gs z r i))))))))
(def occ-ok-e (lam (ar gs z es i) (case es (nil true) ((cons e r) (case e ((rent k l as) (and (occ-ok-l ar gs z as i) (occ-ok-e ar gs z r i))))))))
(def occ-spine (lam (ar gs z t args i)
  (case t
    ((t-app f a) (occ-spine ar gs z f (cons a args) i))
    ((t-global h) (occ-args ar gs z h (ar-call ar h (sp-tlen args)) args 0 i))
    (_ (and (occ-ok ar gs z t i) (occ-ok-l ar gs z args i))))))
(def occ-args (lam (ar gs z h c args k i)
  (case args (nil true)
    ((cons a r) (and (case a ((t-var v) (case (=i v i) (true (slot-q0c gs z h c k)) (false true))) (_ (occ-ok ar gs z a i)))
                     (occ-args ar gs z h c r (+ k 1) i))))))
(declare lam-depth (-> Term I64))
(def lam-depth (lam (t) (case t ((t-lam b) (+ 1 (lam-depth b))) (_ 0))))
(declare lam-inner (-> Term Term))
(def lam-inner (lam (t) (case t ((t-lam b) (lam-inner b)) (_ t))))
;; binder j of a body stands while the body's leading lambdas reach it and every occurrence is credited
(declare sp-bind-ok (-> (List (Pair Str I64)) (List (Pair Str (Pair Term GBody))) (List (Pair Str (List I64))) Term I64 Bool))
(def sp-bind-ok (lam (ar gs z body j) (let (n (lam-depth body))
  (case (<i j n) (false false) (true (occ-ok ar gs z (lam-inner body) (- (- n 1) j)))))))
(declare dict-dom (-> (List Str) Term Bool))
(def dict-dom (lam (dn dom) (case dom ((t-tcon nm as) (mem-str dn nm)) ((t-global nm) (mem-str dn nm)) (_ false))))
;; the candidates: every Pi binder of a program global whose domain is a specialized dict and
;; whose declared quantity is not already q0, the binders HEAD's retype wrote q0 at
(declare cand-pos (-> (List Str) Term I64 (List I64)))
(def cand-pos (lam (dn ty k) (case ty
  ((t-pi q s dom cod m) (let (rest (cand-pos dn cod (+ k 1)))
    (case q ((q0) rest) (_ (case (dict-dom dn dom) (true (cons k rest)) (false rest))))))
  (_ nil))))
(declare z-init (-> (List Str) (List (Pair Str (Pair Term GBody))) (List (Pair Str (List I64)))))
(def z-init (lam (dn gs) (case gs (nil nil) ((cons p r) (case p ((pair nm tb) (case tb ((pair ty bd)
  (case (cand-pos dn ty 0) (nil (z-init dn r)) ((cons k ks) (cons (pair nm (cons k ks)) (z-init dn r))))))))))))
(declare sp-body-of (-> (List (Pair Str (Pair Term GBody))) Str Term))
(def sp-body-of (lam (gs nm) (case gs (nil (t-type 0)) ((cons p r) (case p ((pair n tb) (case (str-eq n nm) (true (case tb ((pair ty gb) (case gb ((gb-defined bd) bd) ((gb-declared) (t-type 0)))))) (false (sp-body-of r nm)))))))))
(declare keep-ok (-> (List (Pair Str I64)) (List (Pair Str (Pair Term GBody))) (List (Pair Str (List I64))) Term (List I64) (List I64)))
(def keep-ok (lam (ar gs z bd ks) (case ks (nil nil) ((cons k r) (case (sp-bind-ok ar gs z bd k) (true (cons k (keep-ok ar gs z bd r))) (false (keep-ok ar gs z bd r)))))))
(declare z-step (-> (List (Pair Str I64)) (List (Pair Str (Pair Term GBody))) (List (Pair Str (List I64))) (List (Pair Str (List I64))) (List (Pair Str (List I64)))))
(def z-step (lam (ar gs z zs) (case zs (nil nil) ((cons p r) (case p ((pair nm ks) (cons (pair nm (keep-ok ar gs z (sp-body-of gs nm) ks)) (z-step ar gs z r))))))))
(declare sp-ilen (-> (List I64) I64))
(def sp-ilen (lam (xs) (case xs (nil 0) ((cons x r) (+ 1 (sp-ilen r))))))
(declare z-size (-> (List (Pair Str (List I64))) I64))
(def z-size (lam (z) (case z (nil 0) ((cons p r) (case p ((pair nm ks) (+ (sp-ilen ks) (z-size r))))))))
;; the greatest fixpoint: each round rebuilds the threshold table from the round's set; candidates only drop
(declare z-fix (-> (List (Pair Str (Pair Term GBody))) (List (Pair Str (List I64))) (List (Pair Str (List I64)))))
(def z-fix (lam (gs z) (let (z2 (z-step (z-arm gs z) gs z z)) (case (=i (z-size z2) (z-size z)) (true z) (false (z-fix gs z2))))))
(declare q0-at (-> (List I64) Term I64 Term))
(def q0-at (lam (ks ty k) (case ty ((t-pi q s d c m) (t-pi (case (sp-mem-i ks k) (true (q0)) (false q)) s d (q0-at ks c (+ k 1)) m)) (_ ty))))
;; the escape walk: every occurrence of a global with a surviving slot other than a call
(declare esc-t (-> (List (Pair Str I64)) Term (List Str) (List Str)))
(declare esc-l (-> (List (Pair Str I64)) (List Term) (List Str) (List Str)))
(declare esc-a (-> (List (Pair Str I64)) (List KArm) (List Str) (List Str)))
(declare esc-r (-> (List (Pair Str I64)) (List RfAtom) (List Str) (List Str)))
(declare esc-e (-> (List (Pair Str I64)) (List REnt) (List Str) (List Str)))
(declare esc-sp (-> (List (Pair Str I64)) Term I64 (List Term) (List Str) (List Str)))
(def esc-t (lam (ar t acc)
  (case t
    ((t-global g) (case (ar-call ar g 0) (true acc) (false (cons g acc))))
    ((t-app f a) (esc-sp ar t 0 nil acc))
    ((t-lam b) (esc-t ar b acc))
    ((t-let q v b) (esc-t ar v (esc-t ar b acc)))
    ((t-ann e ty) (esc-t ar e (esc-t ar ty acc)))
    ((t-pi q s dom cod m) (esc-t ar (seat-row s) (esc-t ar dom (esc-t ar cod acc))))
    ((t-con home nm as) (esc-l ar as acc))
    ((t-tcon nm as) (esc-l ar as acc))
    ((t-case sc arms df) (esc-t ar sc (esc-a ar arms (case df (none acc) ((some d) (esc-t ar d acc))))))
    ((t-refine b ats) (esc-t ar b (esc-r ar ats acc)))
    ((t-row top es vs) (esc-e ar es (esc-l ar vs acc)))
    (_ acc))))
(def esc-l (lam (ar ts acc) (case ts (nil acc) ((cons x r) (esc-t ar x (esc-l ar r acc))))))
(def esc-a (lam (ar as acc) (case as (nil acc) ((cons a r) (case a ((karm cn nv b) (esc-t ar b (esc-a ar r acc))))))))
(def esc-r (lam (ar as acc) (case as (nil acc) ((cons a r) (case a ((r-atom op x) (esc-t ar x (esc-r ar r acc))))))))
(def esc-e (lam (ar es acc) (case es (nil acc) ((cons e r) (case e ((rent k l as) (esc-l ar as (esc-e ar r acc))))))))
(def esc-sp (lam (ar t n args acc)
  (case t
    ((t-app f a) (esc-sp ar f (+ n 1) (cons a args) acc))
    ((t-global g) (case (ar-call ar g n) (true (esc-l ar args acc)) (false (esc-l ar args (cons g acc)))))
    (_ (esc-t ar t (esc-l ar args acc))))))
(declare esc-gl (-> (List (Pair Str I64)) (List (Pair Str (Pair Term GBody))) (List Str) (List Str)))
(def esc-gl (lam (ar gs acc) (case gs (nil acc) ((cons p r) (case p ((pair nm tb) (case tb ((pair ty gb) (esc-t ar ty (case gb ((gb-defined bd) (esc-t ar bd (esc-gl ar r acc))) ((gb-declared) (esc-gl ar r acc))))))))))))
;; the split: an escaping global keeps its declared type in a wrapper, its worker #(w:<name>) takes the retype
(declare wm-find (-> (List (Pair Str (Pair I64 Str))) Str (Maybe (Pair I64 Str))))
(def wm-find (lam (wm g) (case wm (nil (none)) ((cons p r) (case p ((pair n wa) (case (str-eq n g) (true (some wa)) (false (wm-find r g)))))))))
(declare ww-map (-> (List (Pair Str I64)) (List Str) (List (Pair Str (Pair I64 Str)))))
(def ww-map (lam (ar esc) (case ar (nil nil) ((cons p r) (case p ((pair nm k) (case (mem-str esc nm)
  (true (cons (pair nm (pair k (lbl-w nm))) (ww-map r esc))) (false (ww-map r esc)))))))))
(declare ww-rw (-> (List (Pair Str (Pair I64 Str))) Term Term))
(declare ww-rw-l (-> (List (Pair Str (Pair I64 Str))) (List Term) (List Term)))
(declare ww-rw-a (-> (List (Pair Str (Pair I64 Str))) (List KArm) (List KArm)))
(declare ww-sp (-> (List (Pair Str (Pair I64 Str))) Term I64 (List Term) Term))
(declare ww-mk (-> Term (List Term) Term))
(def ww-mk (lam (f args) (case args (nil f) ((cons a r) (ww-mk (t-app f a) r)))))
(def ww-rw (lam (wm t)
  (case t
    ((t-app f a) (ww-sp wm t 0 nil))
    ((t-lam b) (t-lam (ww-rw wm b)))
    ((t-let q v b) (t-let q (ww-rw wm v) (ww-rw wm b)))
    ((t-ann e ty) (t-ann (ww-rw wm e) ty))
    ((t-con home nm as) (t-con home nm (ww-rw-l wm as)))
    ((t-case sc arms df) (t-case (ww-rw wm sc) (ww-rw-a wm arms) (case df (none none) ((some d) (some (ww-rw wm d))))))
    (_ t))))
(def ww-rw-l (lam (wm ts) (case ts (nil nil) ((cons x r) (cons (ww-rw wm x) (ww-rw-l wm r))))))
(def ww-rw-a (lam (wm as) (case as (nil nil) ((cons a r) (case a ((karm cn nv b) (cons (karm cn nv (ww-rw wm b)) (ww-rw-a wm r))))))))
(def ww-sp (lam (wm t n args)
  (case t
    ((t-app f a) (ww-sp wm f (+ n 1) (cons a args)))
    ((t-global g) (ww-mk (case (wm-find wm g) ((none) t) ((some wa) (case wa ((pair k wn) (case (thr-call k n) (true (t-global wn)) (false t))))))
                         (ww-rw-l wm args)))
    (_ (ww-mk (ww-rw wm t) (ww-rw-l wm args))))))
(declare ww-args (-> Term I64 I64 Term))
(def ww-args (lam (f n i) (case (=i i n) (true f) (false (ww-args (t-app f (t-var (- (- n 1) i))) n (+ i 1))))))
(declare ww-lams (-> Term I64 Term))
(def ww-lams (lam (b n) (case (=i n 0) (true b) (false (t-lam (ww-lams b (- n 1)))))))
(declare ww-emit (-> (List (Pair Str (Pair I64 Str))) (List (Pair Str (List I64))) (List (Pair Str (Pair Term GBody))) (List (Pair Str (Pair Term GBody)))))
(def ww-emit (lam (wm z gs) (case gs (nil nil) ((cons p r) (case p ((pair nm tb) (case tb ((pair ty bd)
  (case (wm-find wm nm)
    ((some wa) (case wa ((pair n wn)
      (cons (pair nm (pair ty (gb-defined (ww-lams (ww-args (t-global wn) (pi-arity ty) 0) (pi-arity ty)))))
        (cons (pair wn (pair (q0-at (sp-z-find z nm) ty 0) bd)) (ww-emit wm z r))))))
    ((none) (cons (case (sp-z-find z nm) (nil p) ((cons k ks) (pair nm (pair (q0-at (cons k ks) ty 0) bd)))) (ww-emit wm z r))))))))))))
(declare ww-rw-gs (-> (List (Pair Str (Pair I64 Str))) (List (Pair Str (Pair Term GBody))) (List (Pair Str (Pair Term GBody)))))
(def ww-rw-gs (lam (wm gs) (case gs (nil nil) ((cons p r) (case p ((pair nm tb) (case tb ((pair ty gb) (cons (pair nm (pair ty (case gb ((gb-defined bd) (gb-defined (ww-rw wm bd))) ((gb-declared) gb)))) (ww-rw-gs wm r))))))))))
(declare ww-split (-> (List (Pair Str (Pair Term GBody))) (List (Pair Str (List I64))) (List (Pair Str (Pair Term GBody)))))
(def ww-split (lam (rw z) (let (ar (z-arm rw z)) (let (wm (ww-map ar (esc-gl ar rw nil)))
  (ww-emit wm z (ww-rw-gs wm rw))))))
;; the shipping rule: dnames, the program's rewritten globals, and those with the lifted field bodies appended
(declare sp-w-gs (-> (List Str) (List (Pair Str (Pair Term GBody))) (List (Pair Str (Pair Term GBody))) (List (Pair Str (Pair Term GBody)))))
(def sp-w-gs (lam (dn rwg rw) (ww-split rw (z-fix rw (z-init dn rwg)))))
;; the re-check: the loader's own check (module/loader.chiral, load-def) over every global returned
(declare sp-recheck (-> Sig (List (Pair Str (Pair Term GBody))) (List Str) Str SpR))
(def sp-recheck (lam (s gs bad msg) (case gs
  (nil (case bad (nil (spr-ok s)) ((cons b br) (spr-refuse bad msg))))
  ((cons p r) (case p ((pair nm tb) (case tb ((pair ty gb)
    (case (case gb ((gb-defined bd) (check s (ctx-nil) seat-none bd (eval-term nil ty))) ((gb-declared) (ck-err (r-judged (subj-def nm) (jg-declare-undefined)))))
      ((ck-ok u) (sp-recheck s r bad msg))
      ((ck-err m) (sp-recheck s r (cons nm bad) (str-cat msg (str-cat nm (str-cat ": " (str-cat (dg-msg m) "\n")))))))))))))))
(declare sp-check-sig (-> Sig SpR))
(def sp-check-sig (lam (s) (sp-recheck s (sig-globals s) nil "")))
(declare sp-finish (-> (-> (List Str) (List (Pair Str (Pair Term GBody))) (List (Pair Str (Pair Term GBody))) (List (Pair Str (Pair Term GBody)))) Sig SpAccR Sig))
(def sp-finish (lam (rule s acc) (case s ((mk-sig g p d la ld tg pf km sh) (case acc ((sp-accr lifted pm prune dnames)
  (let (rwg (sp-rw-only pm dnames g))
  (let (all (rule dnames rwg (app-g rwg lifted)))
    (mk-sig (drop-pruned (prune-live all prune) all) p d la ld tg pf km sh)))))))))
;; sp-run: the pass at a given rule, ending in the kernel. A Sig with no singleton is returned as loaded.
(declare sp-run (-> (-> (List Str) (List (Pair Str (Pair Term GBody))) (List (Pair Str (Pair Term GBody))) (List (Pair Str (Pair Term GBody)))) Sig SpR))
(def sp-run (lam (rule s) (case s ((mk-sig g p d la ld tg pf km sh) (case (collect-singles s d) (nil (spr-ok s))
  ((cons c0 cr) (sp-check-sig (sp-finish rule s (accumulate s (cons c0 cr))))))))))
(declare specialize-singletons (-> Sig SpR))
(def specialize-singletons (lam (s) (sp-run sp-w-gs s)))
```

## Appendix B: the fixtures

Twenty files under `tools/test/samples/e316/`. Line 1 is the comment written here; every later
line is byte-identical to the design's scratch original, checked by the sha256 prefix of
`tail -n +2 <file>`. Exit 42 under the promoted binary for all but `fx7`.

| file | rows | body sha256 prefix |
|---|---|---|
| `fx.prog` | R3, R12, R13 | `0db180f18f8d192c` |
| `fx2.prog` | R4, R12, R13 | `5112d7b5fe45ff6f` |
| `fx3.prog` | R15 | `c2a6475e9f59884f` |
| `fx4.prog` | R15 | `2a2e7d450f2f6663` |
| `fx5.prog` | R5, R13 | `c53e326bd683c9c0` |
| `fx6.prog` | R7, R13 | `c102b11b5abd8bb3` |
| `fx7.prog` | R11, R14 | `d0f545ecc6d1dd4d` |
| `fx8.prog` | R7, R13 | `747a52d17b16f566` |
| `fx9.prog` | R6, R13 | `636bc426cbba305b` |
| `fx10.prog` | R8, R13 | `365ddf22f7c7a47a` |
| `fx11.prog` | R9, R13 | `09d9a4d7f2f5f63c` |
| `fx12.prog` | R10, R13 | `d732651aaefafc38` |
| `fx13.prog` | R16, R13 | `2a79ccdf146377aa` |
| `fx14.prog` | R13 | `55c881c83a14561c` |
| `fx15.prog` | R16, R13 | `4ce8f02b8b1ef955` |
| `fx16.prog` | R13 | `4bed7dd6cf558a68` |
| `fx17.prog` | R17, R13 | `e5b5597a72e52cd6` |
| `fx18.prog` | R17, R13 | `d05ba29a1f32a1e6` |
| `fx19.prog` | R13 | `e314aabf52e51fc8` |
| `fx25.prog` | R18, R13 | `903959efdd620b4c` |

```
=== fx.prog
; E316 R3: a projector of a singleton record stored bare in a second singleton's field
(import "prelude/prelude")
(data Ops () (ops (f (-> I64 I64)) (g (-> I64 I64))))
(def inc (-> I64 I64) (lam (x) (+ x 1)))
(def dbl (-> I64 I64) (lam (x) (+ x x)))
(def the-ops Ops (ops inc dbl))
(def ops-f (-> Ops (-> I64 I64)) (lam (o) (case o ((ops f g) f))))
(data Pol () (pol (h (-> Ops I64 I64))))
(def the-pol Pol (pol ops-f))
(def pol-h (-> Pol (-> Ops I64 I64)) (lam (p) (case p ((pol h) h))))
(def run (-> Pol Ops I64 I64) (lam (p o x) (pol-h p o x)))
(def compile-main (=> I64 I64) (lam (n) (run the-pol the-ops 41)))
=== fx2.prog
; E316 R4: a non-projector global that scrutinizes a singleton dict directly (PRB-216)
(import "prelude/prelude")
(data Ops () (ops (f (-> I64 I64)) (g (-> I64 I64))))
(def inc (-> I64 I64) (lam (x) (+ x 1)))
(def dbl (-> I64 I64) (lam (x) (+ x x)))
(def the-ops Ops (ops inc dbl))
(def ops-apply (-> Ops I64 I64) (lam (o x) (case o ((ops f g) (f x)))))
(def compile-main (=> I64 I64) (lam (n) (ops-apply the-ops 41)))
=== fx3.prog
; E316 R15: control, the same shape over a record with no function field, so the pass leaves it alone
(import "prelude/prelude")
(data Ops () (ops (f I64) (g I64)))
(def the-ops Ops (ops 1 2))
(def ops-apply (-> Ops I64 I64) (lam (o x) (case o ((ops f g) (+ f x)))))
(def compile-main (=> I64 I64) (lam (n) (ops-apply the-ops 41)))
=== fx4.prog
; E316 R15: control, fx2 with Ops built twice, so the pass leaves it alone and the dict threads at w
(import "prelude/prelude")
(data Ops () (ops (f (-> I64 I64)) (g (-> I64 I64))))
(def inc (-> I64 I64) (lam (x) (+ x 1)))
(def dbl (-> I64 I64) (lam (x) (+ x x)))
(def the-ops Ops (ops inc dbl))
(def other-ops Ops (ops dbl inc))
(def ops-apply (-> Ops I64 I64) (lam (o x) (case o ((ops f g) (f x)))))
(def compile-main (=> I64 I64) (lam (n) (ops-apply the-ops 41)))
=== fx5.prog
; E316 R5: the dict threads through two mutually recursive drivers to a projector
(import "prelude/prelude")
(data Ops () (ops (f (-> I64 I64)) (g (-> I64 I64))))
(def inc (-> I64 I64) (lam (x) (+ x 1)))
(def dbl (-> I64 I64) (lam (x) (+ x x)))
(def the-ops Ops (ops inc dbl))
(def ops-f (-> Ops (-> I64 I64)) (lam (o) (case o ((ops f g) f))))
(declare drv-a (-> Ops I64 I64))
(declare drv-b (-> Ops I64 I64))
(def drv-a (lam (o x) (case (<i x 41) (true (drv-b o (+ x 1))) (false (ops-f o x)))))
(def drv-b (lam (o x) (drv-a o x)))
(def compile-main (=> I64 I64) (lam (n) (drv-a the-ops 39)))
=== fx6.prog
; E316 R7: a driver whose dict binder earns q0, passed bare to a higher-order function
(import "prelude/prelude")
(data Ops () (ops (f (-> I64 I64)) (g (-> I64 I64))))
(def inc (-> I64 I64) (lam (x) (+ x 1)))
(def dbl (-> I64 I64) (lam (x) (+ x x)))
(def the-ops Ops (ops inc dbl))
(def ops-f (-> Ops (-> I64 I64)) (lam (o) (case o ((ops f g) f))))
(def drv (-> Ops I64 I64) (lam (o x) (ops-f o x)))
(def app2 (-> (-> Ops I64 I64) Ops I64 I64) (lam (h o x) (h o x)))
(def compile-main (=> I64 I64) (lam (n) (app2 drv the-ops 41)))
=== fx7.prog
; E316 R11, R14: an eta-reduced alias of a driver, refused by the lowerer (lowering-and-emit/LE57)
(import "prelude/prelude")
(data Ops () (ops (f (-> I64 I64)) (g (-> I64 I64))))
(def inc (-> I64 I64) (lam (x) (+ x 1)))
(def dbl (-> I64 I64) (lam (x) (+ x x)))
(def the-ops Ops (ops inc dbl))
(def ops-f (-> Ops (-> I64 I64)) (lam (o) (case o ((ops f g) f))))
(def drv (-> Ops I64 I64) (lam (o x) (ops-f o x)))
(def drv2 (-> Ops I64 I64) drv)
(def compile-main (=> I64 I64) (lam (n) (drv2 the-ops 41)))
=== fx8.prog
; E316 R7: a driver whose dict binder earns q0, stored bare in a data field
(import "prelude/prelude")
(data Ops () (ops (f (-> I64 I64)) (g (-> I64 I64))))
(def inc (-> I64 I64) (lam (x) (+ x 1)))
(def dbl (-> I64 I64) (lam (x) (+ x x)))
(def the-ops Ops (ops inc dbl))
(def ops-f (-> Ops (-> I64 I64)) (lam (o) (case o ((ops f g) f))))
(def drv (-> Ops I64 I64) (lam (o x) (ops-f o x)))
(data Box () (box (h (-> Ops I64 I64)) (k I64)))
(def run (-> Box Ops I64 I64) (lam (b o x) (case b ((box h k) (h o x)))))
(def compile-main (=> I64 I64) (lam (n) (case (<i n 0) (true (run (box drv 1) the-ops 41)) (false (run (box drv 2) the-ops 41)))))
=== fx9.prog
; E316 R6: a drop that propagates one call deep, so the fixpoint needs a second dropping round
(import "prelude/prelude")
(data Ops () (ops (f (-> I64 I64)) (g (-> I64 I64))))
(def inc (-> I64 I64) (lam (x) (+ x 1)))
(def dbl (-> I64 I64) (lam (x) (+ x x)))
(def the-ops Ops (ops inc dbl))
(def ops-f (-> Ops (-> I64 I64)) (lam (o) (case o ((ops f g) f))))
(def use-d (-> Ops I64 I64) (lam (o x) (case o ((ops f g) (g x)))))
(def drv-c (-> Ops I64 I64) (lam (o x) (use-d o (ops-f o x))))
(def compile-main (=> I64 I64) (lam (n) (drv-c the-ops 20)))
=== fx10.prog
; E316 R8: a driver escapes into a higher-order call and is also called directly by a second driver
(import "prelude/prelude")
(data Ops () (ops (f (-> I64 I64)) (g (-> I64 I64))))
(def inc (-> I64 I64) (lam (x) (+ x 1)))
(def dbl (-> I64 I64) (lam (x) (+ x x)))
(def the-ops Ops (ops inc dbl))
(def ops-f (-> Ops (-> I64 I64)) (lam (o) (case o ((ops f g) f))))
(def drv (-> Ops I64 I64) (lam (o x) (ops-f o x)))
(def app2 (-> (-> Ops I64 I64) Ops I64 I64) (lam (h o x) (h o x)))
(def drv-d (-> Ops I64 I64) (lam (o x) (drv o x)))
(def compile-main (=> I64 I64) (lam (n) (app2 drv the-ops (drv-d the-ops 40))))
=== fx11.prog
; E316 R9: a driver partially applied to the dict and passed on
(import "prelude/prelude")
(data Ops () (ops (f (-> I64 I64)) (g (-> I64 I64))))
(def inc (-> I64 I64) (lam (x) (+ x 1)))
(def dbl (-> I64 I64) (lam (x) (+ x x)))
(def the-ops Ops (ops inc dbl))
(def ops-f (-> Ops (-> I64 I64)) (lam (o) (case o ((ops f g) f))))
(def drv (-> Ops I64 I64) (lam (o x) (ops-f o x)))
(def app1 (-> (-> I64 I64) I64 I64) (lam (h x) (h x)))
(def compile-main (=> I64 I64) (lam (n) (app1 (drv the-ops) 41)))
=== fx12.prog
; E316 R10: a driver whose dict is its second binder, applied to its first argument only and passed on
(import "prelude/prelude")
(data Ops () (ops (f (-> I64 I64)) (g (-> I64 I64))))
(def inc (-> I64 I64) (lam (x) (+ x 1)))
(def dbl (-> I64 I64) (lam (x) (+ x x)))
(def the-ops Ops (ops inc dbl))
(def ops-f (-> Ops (-> I64 I64)) (lam (o) (case o ((ops f g) f))))
(def drv (-> I64 Ops I64) (lam (x o) (ops-f o x)))
(def app-o (-> (-> Ops I64) Ops I64) (lam (h o) (h o)))
(def compile-main (=> I64 I64) (lam (n) (app-o (drv 41) the-ops)))
=== fx13.prog
; E316 R16: two retyped slots on h, an application supplying the lower one only
(import "prelude/prelude")
(data Ops () (ops (f (-> I64 I64)) (g (-> I64 I64))))
(def inc (-> I64 I64) (lam (x) (+ x 1)))
(def dbl (-> I64 I64) (lam (x) (+ x x)))
(def the-ops Ops (ops inc dbl))
(def ops-f (-> Ops (-> I64 I64)) (lam (o) (case o ((ops f g) f))))
(def h (-> Ops I64 Ops I64) (lam (a x b) (ops-f a x)))
(def app-o (-> (-> Ops I64) Ops I64) (lam (k o) (k o)))
(def g2 (-> Ops I64 I64) (lam (o x) (app-o (h o x) the-ops)))
(def compile-main (=> I64 I64) (lam (n) (g2 the-ops 41)))
=== fx14.prog
; E316 R13: the dict captured by a closure that calls an escaping driver
(import "prelude/prelude")
(data Ops () (ops (f (-> I64 I64)) (g (-> I64 I64))))
(def inc (-> I64 I64) (lam (x) (+ x 1)))
(def dbl (-> I64 I64) (lam (x) (+ x x)))
(def the-ops Ops (ops inc dbl))
(def ops-f (-> Ops (-> I64 I64)) (lam (o) (case o ((ops f g) f))))
(def drv (-> Ops I64 I64) (lam (o x) (ops-f o x)))
(def app1 (-> (-> I64 I64) I64 I64) (lam (k x) (k x)))
(def app2 (-> (-> Ops I64 I64) Ops I64 I64) (lam (k o x) (k o x)))
(def cap (-> Ops I64 I64) (lam (o x) (app1 (lam (y) (drv o y)) x)))
(def compile-main (=> I64 I64) (lam (n) (app2 drv the-ops (cap the-ops 40))))
=== fx15.prog
; E316 R16: two escaping drivers, mutually recursive through their workers, one call partial at the threshold
(import "prelude/prelude")
(data Ops () (ops (f (-> I64 I64)) (g (-> I64 I64))))
(def inc (-> I64 I64) (lam (x) (+ x 1)))
(def dbl (-> I64 I64) (lam (x) (+ x x)))
(def the-ops Ops (ops inc dbl))
(def ops-f (-> Ops (-> I64 I64)) (lam (o) (case o ((ops f g) f))))
(def app1 (-> (-> I64 I64) I64 I64) (lam (k x) (k x)))
(def app2 (-> (-> Ops I64 I64) Ops I64 I64) (lam (k o x) (k o x)))
(declare drv-b (-> Ops I64 I64))
(def drv-a (-> Ops I64 I64) (lam (o x) (case (=i x 0) (true (ops-f o 41)) (false (drv-b o (- x 1))))))
(def drv-b (lam (o x) (app1 (drv-a o) x)))
(def compile-main (=> I64 I64) (lam (n) (app2 drv-a the-ops (- (app2 drv-b the-ops 3) 42))))
=== fx16.prog
; E316 R13: a driver stored in a field of a field
(import "prelude/prelude")
(data Ops () (ops (f (-> I64 I64)) (g (-> I64 I64))))
(def inc (-> I64 I64) (lam (x) (+ x 1)))
(def dbl (-> I64 I64) (lam (x) (+ x x)))
(def the-ops Ops (ops inc dbl))
(def ops-f (-> Ops (-> I64 I64)) (lam (o) (case o ((ops f g) f))))
(def drv (-> Ops I64 I64) (lam (o x) (ops-f o x)))
(def drv2 (-> Ops I64 I64) (lam (o x) x))
(data Box1 () (box1 (k (-> Ops I64 I64))))
(data Box2 () (box2 (b Box1)))
(def bb1 Box2 (box2 (box1 drv)))
(def bb2 Box2 (box2 (box1 drv2)))
(def compile-main (=> I64 I64) (lam (n) (case bb1 ((box2 b) (case b ((box1 k) (k the-ops 41)))))))
=== fx17.prog
; E316 R17: a global every binder of which reaches q0, called directly
(import "prelude/prelude")
(data Ops () (ops (f (-> I64 I64)) (g (-> I64 I64))))
(def inc (-> I64 I64) (lam (x) (+ x 1)))
(def dbl (-> I64 I64) (lam (x) (+ x x)))
(def the-ops Ops (ops inc dbl))
(def ops-f (-> Ops (-> I64 I64)) (lam (o) (case o ((ops f g) f))))
(def k0 (-> Ops I64) (lam (o) (ops-f o 41)))
(def compile-main (=> I64 I64) (lam (n) (k0 the-ops)))
=== fx18.prog
; E316 R17: a global every binder of which reaches q0, escaping, so its worker carries no relevant binder
(import "prelude/prelude")
(data Ops () (ops (f (-> I64 I64)) (g (-> I64 I64))))
(def inc (-> I64 I64) (lam (x) (+ x 1)))
(def dbl (-> I64 I64) (lam (x) (+ x x)))
(def the-ops Ops (ops inc dbl))
(def ops-f (-> Ops (-> I64 I64)) (lam (o) (case o ((ops f g) f))))
(def k0 (-> Ops I64) (lam (o) (ops-f o 41)))
(def app-k (-> (-> Ops I64) Ops I64) (lam (k o) (k o)))
(def k1 (-> Ops I64) (lam (o) (k0 o)))
(def compile-main (=> I64 I64) (lam (n) (- (+ (app-k k0 the-ops) (k1 the-ops)) 42)))
=== fx19.prog
; E316 R13: h's higher dict slot drops in the same round that its partial application holds g2's credit
(import "prelude/prelude")
(data Ops () (ops (f (-> I64 I64)) (g (-> I64 I64))))
(def inc (-> I64 I64) (lam (x) (+ x 1)))
(def dbl (-> I64 I64) (lam (x) (+ x x)))
(def the-ops Ops (ops inc dbl))
(def ops-f (-> Ops (-> I64 I64)) (lam (o) (case o ((ops f g) f))))
(def h (-> Ops I64 Ops I64) (lam (a x b) (case b ((ops f g) (ops-f a (- (g x) x))))))
(def app-o (-> (-> Ops I64) Ops I64) (lam (k o) (k o)))
(def g2 (-> Ops I64 I64) (lam (o x) (app-o (h o x) the-ops)))
(def compile-main (=> I64 I64) (lam (n) (g2 the-ops 41)))
=== fx25.prog
; E316 R18: two escaping drivers named drv and drv$w, each with its own worker
(import "prelude/prelude")
(data Ops () (ops (f (-> I64 I64)) (g (-> I64 I64))))
(def inc (-> I64 I64) (lam (x) (+ x 1)))
(def dbl (-> I64 I64) (lam (x) (+ x x)))
(def the-ops Ops (ops inc dbl))
(def ops-f (-> Ops (-> I64 I64)) (lam (o) (case o ((ops f g) f))))
(def app2 (-> (-> Ops I64 I64) Ops I64 I64) (lam (k o x) (k o x)))
(def drv (-> Ops I64 I64) (lam (o x) (ops-f o x)))
(def drv$w (-> Ops I64 I64) (lam (o x) (ops-f o (+ x 1))))
(def compile-main (=> I64 I64) (lam (n) (- (+ (app2 drv the-ops 41) (app2 drv$w the-ops 41)) 43)))
```

## 7. Revisit against E328, 2026-11-18

`revisit` at HEAD `a760dd07`, record LE-13 (`records/lowering-and-emit.md`). **Verdict: AMEND.**
The shape holds; the listing's spellings moved.

- **Trigger.** `docs/elements/specs/E328-global-installs-once-SPEC.md` (audited) makes the globals
  entry `(Pair Str (Pair Term GBody))`, `(data GBody () (gb-declared) (gb-defined (body Term)))`,
  and lands before this element (its §2 *Order*; accepted at `.planning/DISPATCH-QUEUE.md:1729`).
  Its §5 names this revisit owed (`:338-343`).
- **The entry.** Appendix A spelled the old entry on 24 lines, 33 times, and §4's M5 replacement
  once more (`:228`); all 34 now read `GBody`. The body sites take `E328`'s arm by reader kind
  (E328 SPEC §2, the `gb-declared` table): `sp-one` (`:363`) rewrites a `gb-defined` body and
  carries `gb-declared`; `sp-body-of` (`:460`) answers `(t-type 0)` for `gb-declared`, so
  `sp-bind-ok` drops every candidate of a declared entry; `esc-gl` (`:505`) walks the type alone;
  `ww-rw-gs` (`:547`) rewrites `gb-defined` and carries `gb-declared`; `ww-emit` (`:543`) builds
  the wrapper as `gb-defined` and carries the worker's and every other entry's body whole;
  `sp-recheck` (`:558-559`) fails closed, `(r-judged (subj-def nm) (jg-declare-undefined))` on
  `gb-declared`. A loaded unit holds no `gb-declared` entry (`E328`'s `load-close-unit`), so no
  row of §4 reaches these arms. Every needle of §4 still matches Appendix A once.
- **Re-taken with it.** `E260` (`2409f649`) gave `t-pi` a fifth field, the arrow's mark
  (`lib/surface/syntax.chiral:25`); Appendix A's six patterns (`pi-q0-at`, `pi-arity`, `occ-ok`,
  `cand-pos`, `q0-at`, `esc-t`) bind it, and `q0-at` carries it unchanged, as `E260`'s own
  `q0-dom` does (`specialize-singleton.chiral:157`). `E261` (`ac52688e`) moved the seat to
  `compile-front.chiral:527`, inside `port-gate`'s `port-ok` arm (§2, step 1, the sibling table).
  `E260` and `E261` moved the kernel's zero-usage lines (§2). `peel-globals` now starts at `:361`.
  Held at HEAD: `specialize-singleton.chiral:16`, `:78-84`, `:148-158`, `:187-188`, `:195`,
  `:206`, `:229-232`; `loader.chiral:14`, `:402`, `:416-418`; `e186:286`, `e256:76`;
  `lower.chiral:473`; `types.chiral:43`; `command-loop.chiral:1680`; `alloc.chiral:12`;
  `verification.md:447`; `judge.sh`, `gate-judge.sh`, `duplicate-label.sh` (unchanged since the
  audit); `effect-row.sh:39`, `:88`; `corpus.tsv`'s 38 roots and its `prose-lint` row (`:37`);
  ledger `:563`, `:569`; roster `:691`; requirement 8 `:245`; `enforcement-arc.md:1691`;
  PRB-215 `:2853`, PRB-216 `:2861`, PRB-220 `:2911`, PRB-70 `:982`; FD-200 `:5925`, FD-203
  `:5986`; `author-calls.md:556`, `:558`, `:760`; E310 SPEC `:124-146`, `:145`, `:158`,
  `:168-171`, `:279`; `emitted-speed-arc.md:134`. Phase 117 is still claimed by this SPEC alone
  (`run-tests.sh` dispatches up to 122 at HEAD). `E310`, `E243`, `E315`, `E294`, `E295`, `E297`,
  `E300` and `E328` still read `design` in the ledger.
- **Measured.** The amended Appendix A, with `E310`'s import and a stand-in `lbl-w`, over a
  scratch `lib/` carrying a stand-in of `E328`'s carrier (kernel `GBody`, the entry, `assoc-tt`,
  `sig-global-body`; loader `sig-add-global`, `set-glob-body`, `load-def`, `load-declare`; diag's
  arm and render; HEAD's remaining `specialize-singleton.chiral` sites by `E328`'s table): a probe
  root importing the pass and running `specialize-singletons` over `empty-sig` compiles under
  `bin/chirality-bin` `9a34400c` (`tools/contain/contain.sh -m 1024 -t 900`, 135 MB peak) and
  exits 7. Two controls refuse at load: `pi-arity` at four fields, `branch binds the wrong number
  of names`; `sp-body-of` unamended, `type mismatch`. No compiler was built and no fixture or
  mutant ran; step 0 and step 1's build rule measure those on the base `E328` leaves.
- **Prior art.** No new fork: the reader rule is `E328`'s, compared in FD-205
  (`records/findings.md:6026`).
