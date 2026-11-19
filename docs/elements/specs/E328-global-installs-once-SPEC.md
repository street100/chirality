---
element: E328
slug: global-installs-once
title: "**A global name installs once: a held name refuses as r-redeclared with both types, a pending declare completes once, by a body or by a def …"
design: arcs/parts/checker-core-CK28.md
status: audited
updated: 2026-11-18
---

# E328 SPEC: **A global name installs once: a held name refuses as r-redeclared with both types, a pending declare completes once, by a body or by a def …

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/checker-core-CK28.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

## 1. Deliverable

- **After this runs:** a top-level name enters the global table once as a signature and
  once as a body. `load-def` and `load-declare` refuse a held name as
  `(r-redeclared (subj-def n) …)` with both types; a four-item `def` over a pending
  `declare` whose type `conv 0` judges equal completes it in place; `load-finish`
  completes a pending declare once; and a declare still pending at the unit's end refuses
  as `(r-judged (subj-def n) (jg-declare-undefined))`, rendered
  `declared and never defined: n`. PRB-107's program (design §2 probe c1, CK61's q01)
  refuses at load where today it checks OK and exits 139.
- **Chosen shape:** Shape C, `conv` against the pending declare (design §5 "Chosen: Shape
  C"), with the pending state carried as a two-arm body on the globals entry,
  `(data GBody () (gb-declared) (gb-defined (body Term)))` in
  `(Pair Str (Pair Term GBody))` (design §5 question 8, recommended default).
- **What rides on the author's veto.** Questions 1 (admit an equal restatement) and 8 (the
  carrier) are ⚑ OPEN with recommended defaults (design Residue, NEEDS-AUTHOR).
  Question 1 is `records/author-calls.md:783`, `unreviewed`; question 8 has no row. This
  SPEC builds both defaults as written. A veto of either reopens the design by `revisit`.
- **Non-goals:**
  - both sites printed, `diagnostics/V5` (question 4); both types on the CLI,
    `errors-as-values/EV15` (question 5). The gate reads both types off `dg-doc` (D1);
  - a def over a name an extern, a constructor or a data type holds (design Residue,
    `surface.chiral:181-195`), and a second global minted by a pass, `checker-core/CK62`;
  - a postulate form for `lib/typing/reflect-floor.chiral`, `E45`'s design;
  - any change to emitted code.

## 2. What the code forces

Read at `75b45e20`; re-read by the SPEC audit at HEAD `728a1085`, which adds `E261`
(`ac52688e`) and `E313` (`b42a3ce5`, no `lib/` edit). `bin/chirality-bin` sha256 `5a688421`,
2,101,624 B, is `E261`'s binary (released `1d482fd1`). `E261` moved `kernel.chiral` by +4
lines from `:159`, `compile-front.chiral` by +1 from `:29`, `diag.chiral`'s renderer by +11,
`arity.sh` by +1 to +3, and added `lib/typing/port-gate.chiral`, a body reader; the lines
below are HEAD's. `lib/` carries no working-tree edit. Step 0 re-reads every line below
on the base it builds from.

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `lib/module/loader.chiral:392-405`, `load-def` | a lookup before anything else, then C's third branch | infers the type a universe, then `sig-add-global` conses and checks the body against `s2`, which holds the name for recursion. `assoc-tt` (`kernel.chiral:399-401`) answers the first entry by name with its body | agrees. Order inside: a held, defined name refuses before inference, as `load-extern` (`:639`) does; a pending name infers the stated type a universe first (`jg-def-ty-nontype` otherwise), so `conv` never evaluates an ill-formed term, then `conv 0` as `:631` calls it; equal, the body checks against the declared type over `s` (the pending entry is already visible) and `sig-set-global-body` writes `gb-defined` |
| `loader.chiral:420-428`, `load-declare` | the guard | installs `(t-type 0)` as the body | agrees: a held name refuses before inference, `(dc-ty incumbent) (dc-ty (core->term tyc))`; otherwise `gb-declared` |
| `loader.chiral:435-443`, `load-finish`; `:85-94`, `set-glob-body`, `sig-set-global-body` | the pending test | looks the type up, checks, replaces the body in place | agrees: `gb-declared` completes; `gb-defined` refuses `(r-redeclared (subj-def n) (dc-ty incumbent) (dc-none))`; absent keeps `jg-no-prior-declare` (`:438`) |
| `loader.chiral:79-80`, `sig-add-global` | takes a body `Term` | `(-> Sig Str Term Term Sig)` | constrains: it takes a `GBody`; its two callers pass `(gb-defined bodyt)` and `(gb-declared)` |
| `loader.chiral:797-809`, `load-items`, `load-unit` | not named | `load-unit` has no caller in `lib/`, `prog/` or `tools/`; `load-items` calls `load-def` only | agrees: it passes through `sig-add-global`'s new type and needs no unit-end call, since no declare reaches it |
| the unit's end, `lib/surface/parse.chiral:1547-1553` and `lib/module/load-batch.chiral:78-86` | `load-close-unit` at both EOF closes | `load-source`'s `ld-ok sigf` arm and `rest-batched`'s `batch-done` arm each run `sig-close-extent`. `load-form` has no caller outside the two twins; the mid-unit close at `parse.chiral:1338` is a module marker | agrees: `load-close-unit` runs on each arm before `sig-close-extent`. It names the pending declare earliest in source order, the deepest in the consed list |
| `lib/typing/kernel.chiral:241-252`, `:399`, `:408-409` | `GBody` beside `Sig`; `sig-global-body` answers `none` for a pending name | the entry type on 3 lines; `sig-global-body` destructures the body | agrees. `sig-global-body` keeps `(-> Sig Str (Maybe Term))` |
| `sig-global-body`'s callers | "no caller" (design §2a) | none in `lib/` or `prog/`; one in `tools/test/samples/e39/holds.prog:53`, Phase 58's `holds` row (`corpus.tsv:12`, blob unpinned) | agrees: the signature holds, so the root needs no edit |
| `tools/test/samples/e170_infer_arms.prog:111` | not counted (the design counted `lib/`) | `ia-sig` builds an entry `(pair "gi" (pair ia-i64 (t-lit-i 3)))` | constrains: the body becomes `(gb-defined (t-lit-i 3))`. No script runs the root at HEAD (grep of `tools/`, `prog/`); it is edited so it keeps loading |
| the 28 entry lines (39 spellings) and 14 body sites, design §2a | each body reader past the loader cases `gb-declared` | 29 lines (40 spellings) at HEAD `728a1085`: `kernel` 3, `loader` 1, `compile-front` 3, `closconv-driver` 7, `specialize-singleton` 12, `seal-erase` 1, `totality-check` 1, and `port-gate` 1 (`port-gate.chiral:104`, `E261`); 15 body sites, the design's 14 and `pg-defs` (`port-gate.chiral:108-109`) | constrains: each reader's `gb-declared` arm is fixed below, by the reader's kind |
| `lib/lowering/compile-front.chiral:361-369`, `peel-globals` | not named beyond the count | walks every entry and peels each; `E315` step b gives it a seen list (E315 SPEC §3 step b) | constrains: E328 builds on `E315`'s seen list. A `gb-declared` entry yields no NDef and the record `(mk-skrec nm (sk-peel nm "declared and never defined"))` |
| `lib/typing/diag.chiral:99-119`, `Judg`; render `dg-judg-msg` at `:448-501` | one arm, two renders | 50 arms, one exhaustive message renderer (`jg-no-prior-declare` appears at `:112` and `:485` only); `tools/test/arity.sh:548-550` pins the count at 50 under Phase 24, and its M7 (`:567-577`) restores a retired arm and pins the mutated count at 51 (`:572`) | constrains: one arm and one render line; Phase 24's pin moves to 51 and M7's to 52 in the same commit, as `E276`, `E277` and `E279` moved both. M7's needle is `:119`'s line, so the new arm goes on its own line after `:112` and leaves `:119` as it is |
| the probes of the five ungated sources (design §5 call) | each refused at load by this rule | `bin/chirality check` at HEAD, under `tools/contain/contain.sh -m 1024 -t 900`, 2026-11-18: `render-str.chiral` FAILED at emit, `duplicate label …: str-join`; `reflect-floor.chiral` FAILED, `load: data-group: unknown name Former`; `flook.chiral` FAILED, `load: unknown name flook-list`; `e219-decl.chiral` FAILED, `load: unknown name User`; `dispatch.chiral` OK; `e248_text_probe.chiral` OK | constrains: two sources move from OK to refused, `dispatch.chiral` (ungated) and `e248_text_probe.chiral` (Phase 50); `render-str.chiral` moves its refusal from emit to load; the other three refuse earlier than the unit's end today and keep their text. Step 1a repairs the gated one. The two scriba files move as design §5 accepts ("refuses at load five sources no gate builds"), and step 1b files their repairs as scriba rows |
| the repairs, probed on scratch copies (`ck61/e328/`), 2026-11-18 | not probed | `e248_text_probe.chiral` without `:110` checks OK; `dispatch.chiral` without `:40-56` checks OK, and nothing in it calls `command-loop-inner` (the calls are `command-loop.chiral:298` onward, the def `:2797`; the only importer of `scriba/dispatch` is `command-loop.chiral:24`, so no root holds the declare without the def); `render-str.chiral` without `:20-29` checks OK, `prelude/string`'s `str-join` (`string.chiral:215-222`) being the same body, imported at `:17` | agrees. `prog/scriba/` is the scriba lane's (`docs/arcs/scriba-arc.md`, rows `S7` to `S12` built by that lane; its uncommitted hunks have stood in `prog/scriba/*` in this shared tree). No gate needs either scriba repair, so this SPEC edits no scriba file and files rows, as `E314` does for the same lane (E314 SPEC `:240-246`) |
| restatement roots, 27 (design §2a) | "moving no gated root" | Shape C completes in place, so the entry sits at the declare's position; today the def's entry is consed in front and `E315` b's seen list peels it there | constrains: each restatement root's NDef order moves, so its ELF may move. No gate pins their bytes (`grep sha256` over `let-escape.sh`, `refine-seat.sh`, `user-refusal.sh`, `prog/gate-user-refusal.chiral`: 0); Phases 73, 77 and 44 read exits and text |
| `E315` step b and probe c2 | c2 refused at emit, `duplicate label` (design §2) | after step b's seen list, a second four-item def is passed over by the peel, so c2 loads and runs the second body, silently, until this element lands | constrains: M1's reading of N5 (§4) is a run, no `duplicate label` |
| `E315`'s M10 (E315 SPEC §3 step d) | re-aimed by whichever lands second | M10 is `compile-front.chiral` "as at the pre-b base", its blob sha pinned. After this element the pre-b file destructures the entry body as a `Term` and does not build against `GBody`; and with one entry per name no placeholder is shadowed | constrains: E328 lands second and re-aims M10 in its promotion commit (step 2) |
| Phase 58's corpus, Phase 61's Q, Phase 25's R6 | not named | `corpus.tsv`: only the `prose-lint` row's blob holds the changed modules (`prog/prose-lint.prog` imports `lowering/compile-all`; scan of every pinned row, 2026-11-18). Q is the sha of `q_no_buffer`'s ELF (`prog/gate-region-buffer.chiral:331`), moved only by emission; R6 compares a fixture's bytes to `E185_BASE_REV` (`tools/test/apply-word.sh:147`, default `c3c88e3b`) | constrains: step 2 re-records the `prose-lint` row; Q and R6 are expected to hold |
| names | free | `GBody`, `gb-declared`, `gb-defined`, `jg-declare-undefined`, `load-close-unit` match nothing in `lib/`, `prog/`, `tools/`; no `gb-` prefix is taken | agrees |
| the phase number | "the next free `run_phase` line" | `git show HEAD:tools/test/run-tests.sh` at `728a1085` dispatches 52 phases, the highest 100; the working copy's uncommitted `run_phase 46` is `E243`'s lane. SPECs and designs claim 101 to 126 (`E326` 125, `E327` 126); 127 appears in no SPEC, design, `records/` or `.planning/` file but this one, and `declare-def.sh`, `gate-declare-def.chiral` and `samples/e328/` do not exist | constrains: Phase 127, `tools/test/samples/e328/`; step 0 re-reads |
| `tools/test/pretty.sh:575-581`, Phase 18's M13 | not named | M13 appends a four-item `(def nlen …)` to `surface/pretty` and builds `e181_pretty.prog`, which imports `lowering/tal/erase` (`:40`), whose `nlen` is a declare and a three-item def (`erase.chiral:38-39`). It pins `*"duplicate label"*nlen*` (`:578`). After this element the second install refuses at load, `definition redeclared: nlen`, whichever module the blob puts first | constrains: step 2 re-pins M13's text in its commit, or Phase 18 reds. The other mutants that add a def to `lib/` (`doc.sh:542`, `pretty.sh:622`, `row.sh:775`, `render-doc.sh:474`) feed a `grep` census and build nothing |
| the shipping path for D1 | not named | `handle-def4` and `handle-declare` turn a loader refusal into `step-err (dg-msg m)` (`parse.chiral:664`, `:707`), and `load-forms` wraps it as `r-relayed (rl-step) m` (`:1403`), so `load-source` hands back the name and drops both types | constrains: D1 calls `module/loader`'s `load-declare` and `load-def` itself, over `empty-sig` (`loader.chiral:808`), and renders their `ld-err` reason (§3 step 3) |

**The `gb-declared` arm, per reader.** A loaded unit holds none, since `load-close-unit`
refuses it. The arm is still written, by one rule:

| reader kind | sites | `gb-declared` |
|---|---|---|
| judges a body | `peel-globals` (`compile-front.chiral:365-369`), `tot-scan` (`totality-check.chiral:147-148`), `pg-defs` (`port-gate.chiral:108-109`) | fails closed: the peel's record above; `(tot-holdout nm "declared and never defined")`; `(port-out (r-judged (subj-def nm) (jg-declare-undefined)))` |
| collects bodies | `sig-global-body` (`kernel.chiral:409`), `glist->defs` (`closconv-driver.chiral:74`), `count-inline` (`specialize-singleton.chiral:46`), `find-con-global` (`:68-69`), `find-projs` (`:197`), `gs-refs` (`:226`) | no body: `none`, the entry omitted, 0, the walk continues, the walk continues, `false` for that entry |
| rewrites entries | `rewrite-one` (`closconv-driver.chiral:287-296`), `sp-one` (`specialize-singleton.chiral:206`), `sle-globals` (`seal-erase.chiral:172-173`) | the body carried unchanged (`sp-one` still retypes with `q0-dom`) |
| builds entries | `lift-lifted` (`specialize-singleton.chiral:195`), `rewrite-one`'s rebuilt pair, `sig-add-global`, `set-glob-body` | `gb-defined` only |

The readers that touch only the type (`build-emap`, `glookup`, `glist->tys`, `assoc-tt`,
`sig-global-ty`) change their entry spelling and nothing else.

**Refusals:** none. Every target admits the chosen shape.

**Order.** `E315` steps b, c and d, then `E328`, then `E316`, `E323`, `E325` and `E326`
in the order `E326`'s SPEC states (`E326` SPEC §2 *Order*).

| element | state | shared ground | who rebases |
|---|---|---|---|
| `E315` | steps a1 to a6 built 2026-11-18 (`198b42c6` to `4609783f`); b, c, d unbuilt | `peel-globals` (its step b); Phase 114 and its M10 | `E328` rebases on `E315` and re-aims M10. Step 0 waits for Phase 114 in `run-tests.sh` |
| `E316` | SPEC audited; blocks on `E310` | 24 new entry lines, `sp-body-of` among them (E316 SPEC `:375-570`), and the 12 lines and 6 body sites already in `specialize-singleton.chiral` | `E316` rebases on `E328`: its new lines spell `GBody` and its body reads case `gb-defined` |
| `E323` | SPEC audited; lands after `E316` | `eta-def.chiral`'s 3 entry lines and 4 body sites (prototype `le57a/libPW/lowering/upper/eta-def.chiral:155-206`) | `E323` rebases on `E328` likewise |
| `E326` | SPEC audited; lands after `E316`, `E323`, `E325` | `load-def`, `load-finish`, `peel-globals`, `closconv-sig-x` over `rewrite-defs` (E326 SPEC `:108-148`); `e170_infer_arms.prog` | `E326` rebases on `E328`: its step 1 stores the map in `load-def`'s completion branch as in `load-finish`; its `mk-sig` sites are untouched by `E328` |
| `E327` | SPEC audited, Phase 126 | `build-sigv` beside `glist->tys` (E327 SPEC `:55`) | whichever lands second rebases that line |
| `E243` | another lane, uncommitted `run_phase 46` in the shared tree | `compile-front.chiral` | the build runs in a worktree of HEAD; one lib-touching build in flight at a time |

**E328 first costs less.** Landing first, it rewrites the 29 entry lines and 15 body
sites HEAD holds, and `E316` and `E323` write their 27 new entry lines (24 and 3) and 9
new body sites (`sp-body-of`, `esc-gl`, `ww-emit`, `ww-rw-gs` and `sp-recheck` in E316 SPEC
`:375-570`; 4 in `eta-def`) in the new spelling once. Landing after `E326`, it rewrites at
least 56 entry lines and 24 body sites, the 27 lines and 9 sites written once in the old
spelling only to be rewritten, and merges into `E326`'s `load-def`, where first `E326`'s
step 1 stores one map per branch of E328's `load-def`. The reverse order's one saving is the
three owed revisits of §5 (`E316`, `E323`, `E326`, another lane's audited SPECs), which
change spellings in listings each step 0 re-reads anyway. The chain also waits on `E310`,
`E322` and `E325`, and this element closes a crash the checker accepts.

## 3. Change plan (ordered, commit-sized)

Six steps: 0, 1a, 1b, 2, 3, 4. Step 2 alone promotes. Every other step edits no file
in `prog/compiler.prog`'s resolved closure and checks it: the compiler blob, resolved with
`chirality_blob_file "lib:prog" prog/compiler.prog` before and after, is byte-identical
(`cmp`, each side checked non-empty first). One writer per file, one agent on the gate.
Every commit is pathspecced.

### Step 0: preconditions and the prototype, no commit

- **The base.** `docs/elements/ledger.md` reads `built` for `E315`, and HEAD's
  `run-tests.sh` dispatches Phase 114 (`tools/test/root-lowers.sh`). Otherwise stop: E328
  waits. Take the promotion lock as `E315` §3 step 0 states it. A worktree of HEAD outside
  the shared tree; no other lane's hunk is staged.
- **The base is its own fixpoint**, in the worktree: the blob resolved, checked non-empty,
  compiled by `bin/chirality-bin` to `C1`, `C1` checked non-empty and `cmp`ed equal to
  `bin/chirality-bin`. A difference stops the run.
- Re-read every §2 line on that base; re-grep the names, the 29 entry lines and the body readers of `sig-globals`; re-read
  `run-tests.sh` and every SPEC for phase numbers, taking 127 or the next free.
- **The prototype.** Step 2's `lib/` edits in a scratch copy, a candidate compiler built
  under `tools/contain/contain.sh -m 1024 -t 900 --`, one compile at a time. Over it: the
  fixtures of step 3 (P1 to P6, N1 to N12, D1), each `check`ed and the P rows run, and
  CK61's q01 to q14 (`ck61/p/`). Expected: §4's rows. A row off its prediction stops the
  run, reported by row, as a `revisit` trigger on the design.
- **The census, base against candidate**, one root at a time: verdict, message and ELF
  sha256 over Phase 7's root set (`run-tests.sh`'s `ALL_ROOTS`), the 27 restatement
  sources of design §2a, and the six sources of §2's probe row. Expected, after step 1a's
  repair: two messages move and no other verdict or message does. `dispatch.chiral` moves
  from OK to `load: declared and never defined: command-loop-inner`, and `render-str.chiral`
  from emit's `duplicate label` to `load: definition redeclared: str-join`, each owned by a
  step 1b row. Every Phase 7 root's ELF byte-identical; the restatement roots' ELF may move
  with their exits unchanged. A different count stops the run.

### Step 1a: the dangling declare in Phase 50's probe

- **Target:** `tools/test/samples/e248_text_probe.chiral:110`, `(declare pr-recs-go …)`,
  declared and never called or defined.
- **Change:** the line deleted. Phase 50 (`pin.sh`) and Phase 44 (`user-refusal.sh`,
  whose live set globs `tools/test/samples/*.chiral`) re-run green on the promoted base
  with their row counts unchanged.
- **Size:** S, -1.

### Step 1b: two scriba rows, docs only

`prog/scriba/` is the scriba lane's, and no gate needs either repair (§2), so this step
edits no scriba file. It appends two rows at the end of the roster table in
`docs/arcs/scriba-arc.md`, under the next two free ids after `E314`'s `scriba/S13` to `S15`
(re-read at the step), state `open`, element `unminted`, origin `connect`, each citing
`E328`:

- **`command-loop-inner`'s declare beside its definition.** `prog/scriba/dispatch.chiral:40-56`
  (the forward-declaration comment and `(declare command-loop-inner (=> Scriba Unit))`)
  moves into `prog/scriba/command-loop.chiral` ahead of the first call (`:298`), and the
  comments at `command-loop.chiral:281`, `:507`, `:704` name the new place. Under `E328`'s
  unit-end rule `dispatch.chiral` checked as its own unit refuses
  `declared and never defined: command-loop-inner`; every scriba root still loads, since
  `command-loop.chiral` (`:24`) is the module's only importer. Probed on a scratch copy:
  OK without `:40-56`.
- **`render-str.chiral`'s second `str-join`.** `prog/scriba/render-str.chiral:20-29` and the
  header line `:13` deleted, so the file uses `prelude/string`'s `str-join` (imported at
  `:17`, the same body at `lib/prelude/string.chiral:215-222`). It refuses at emit,
  `duplicate label`, today, and at load, `definition redeclared: str-join`, after `E328`.
  Probed on a scratch copy: OK without `:20-29`.

- **Compiler closure:** untouched; the blob `cmp`. **Size:** S, two rows.

### Step 2: the install law, promotes

- **Target, compiler closure:**
  - `lib/typing/kernel.chiral`: `GBody` declared before `Sig`; `globals`' field type,
    `sig-globals`' and `assoc-tt`'s signatures (`:243`, `:252`, `:399`);
    `sig-global-body` (`:408-409`) answers `none` on `gb-declared`.
  - `lib/module/loader.chiral`: `sig-add-global` over `GBody`; `set-glob-body` writes
    `gb-defined` (`:85-94`); `load-def`, `load-declare`, `load-finish` as §2's rows;
    `load-close-unit (-> Sig LoadR)` after `load-finish`.
  - `lib/typing/diag.chiral`: `(jg-declare-undefined)` in `Judg` on a line of its own
    after `:112`'s, leaving `:119`'s line, Phase 24 M7's needle, unedited; its render in
    `dg-judg-msg` (`:448-501`), `(str-cat "declared and never defined: " n)`.
  - `lib/surface/parse.chiral:1549-1553` and `lib/module/load-batch.chiral:82-84`:
    `load-close-unit` on the success arm, ahead of `sig-close-extent`.
  - the entry lines and body sites of `compile-front.chiral` (3, 1),
    `closconv-driver.chiral` (7, 2), `specialize-singleton.chiral` (12, 6),
    `seal-erase.chiral` (1, 1), `totality-check.chiral` (1, 1), `port-gate.chiral` (1, 1),
    each `gb-declared` arm by §2's table.
- **Target, outside the closure, same commit:**
  - `tools/test/samples/e170_infer_arms.prog:111`, the body `(gb-defined (t-lit-i 3))`;
  - `tools/test/arity.sh:549-550`, Phase 24's pin to 51 and its message naming `E328`'s
    `jg-declare-undefined`; `:572-573`, M7's mutated count to 52 and its message likewise;
  - `tools/test/pretty.sh:578`, Phase 18's M13 pinned to `*"definition redeclared: nlen"*`,
    the text step 0's prototype prints, its comment naming the move from emit to load;
  - `tools/test/root-lowers.sh`, Phase 114's **M10 re-aimed** (below);
  - `tools/test/samples/e39/corpus.tsv:37`, the `prose-lint` row's blob and ELF sha
    re-recorded, its observation byte-identical.
- **M10 re-aimed.** M10 witnessed that `E315` b's seen list keeps a shadowed entry out of
  the peel. After this element no source makes a shadow, so the mutant restores one. M10
  becomes three needle patches over a scratch `lib/`, each refused unless its needle occurs
  once and the file changed (`tools/test/refine-seat.sh`'s form): `peel-globals`' seen test
  dropped; `load-def`'s held lookup answering *not held* (the patch Phase 127's M1 makes);
  `load-close-unit` answering ok (M4's). Phase 127 lands one commit later, so
  `root-lowers.sh` spells its two loader needles itself. On R15's fixture the declare's
  `gb-declared` entry then sits behind the def's, survives the unit's end, and the
  unguarded peel writes its record, so R15 refuses. Predicted red set: R15, pinned from the
  measurement. The control, the two loader patches without the peel patch, is built once at
  this step and must leave R15 green; its result goes in the commit message, since it shows
  the seen list is what holds R15.
- **Build rule:** compiler source, no emission change. Expected first agreement
  `C1 == C2`; a difference is a defect to report, never absorbed. A non-empty check before
  every `cmp`, a stop at `C4`, everything under `(ulimit -s unlimited; …)`
  ([[working-discipline]] *The build rule*).
- **Gates before promote:** the full suite on `C2`, against the step-0 baseline row for
  row: Phase 24 at 51 with M7 at 52, Phase 18 with M13 on its new text, Phase 114 with M10
  on its new pin, Phases 44, 50, 73 and 77 equal to their baselines, Phase 58 with the
  re-recorded row. The step-0 census re-run on `C2`.
- **Expected re-pins.** Phase 58's `prose-lint` row, Phase 24's two counts and Phase 18's
  M13 text, each in this commit. Phase 61's
  Q and Phase 25's R6 are expected to hold: `q_no_buffer` and the apply-word fixture hold no
  restatement and no emitter or `native-lib` routine changes, so their ELFs are
  byte-identical. If either moves, stop and report it with the first differing byte; it is
  a defect against this SPEC. A deliberate re-pin of `E185_BASE_REV` would go in the commit
  after, naming this promotion's hash, as `apply-word.sh:36-60` records for each earlier
  move.
- **Size:** M. Loader about +55 lines of logic; 29 entry lines and 15 body sites,
  mechanical; kernel +4; diag +2; two EOF calls; five files outside the closure, about
  +17 -8.

### Step 3: Phase 127, the gate

- **Target, new:** `prog/gate-declare-def.chiral` (the judge, native per
  `records/author-calls.md:546`, every comparator native per `:547`, mutant witnesses native
  and run per `:548`); `tools/test/declare-def.sh` (the front end on
  `tools/test/refine-seat.sh`'s plan: resolves, builds through `judge.sh`'s `judge_build`,
  hands the judge its lines); fixtures under `tools/test/samples/e328/`; one line in
  `tools/test/run-tests.sh`:
  `run_phase 127 "a global name installs once, and a declare never defined refuses (E328)" declare-def.sh`.
- **Fixtures.** Each imports `prelude/prelude` (N9 also `ports/stdio`) and holds its own
  `compile-main`, `(=> I64 I64)`, whose body is given. The q sources are CK61's
  (`ck61/p/`), written here since that scratch is outside the tree.

| row | source, after the import | expected |
|---|---|---|
| P1 | `(declare f (-> I64 I64))` `(def g (-> I64 I64) (lam (x) (f x)))` `(def f (lam (x) (+ x 1)))`; main `(g 7)` | runs, exit 8 |
| P2 | `(def f (-> I64 I64) (lam (x) (+ x 1)))`; main `(f 7)` | runs, exit 8 |
| P3 | `(declare ev (-> I64 I64))` `(declare od (-> I64 I64))` `(def ev (lam (n) (case (=i n 0) (true 1) (false (od (- n 1))))))` `(def od (lam (n) (case (=i n 0) (true 0) (false (ev (- n 1))))))`; main `(ev 6)` | runs, exit 1 |
| P4 | module `mods/p4m.chiral`: `(declare f (-> I64 I64))` `(def g (-> I64 I64) (lam (x) (f x)))`; root imports it, `(def f (lam (x) (+ x 1)))`; main `(g 7)`. Resolved over `$REPO/tools/test/samples/e328/mods:$REPO/lib:$REPO/prog` | runs, exit 8 |
| P5 | q14: `(declare f (-> I64 I64))` `(def g (-> I64 I64) (lam (x) (f x)))` `(def f (-> I64 I64) (lam (x) (+ x 1)))`; main `(g 5)` | runs, exit 6 |
| P6 | q07: `(declare idf (-> (0 A (type 0)) A A))` `(def g (-> I64 I64) (lam (x) (idf I64 x)))` `(def idf (-> (0 B (type 0)) B B) (lam (t x) x))`; main `(g 5)` | runs, exit 5 |
| N1 | q01: as P5 with `(def f (-> Str I64) (lam (s) (str-len s)))` | `load: definition redeclared: f` |
| N3 | c5x: `(declare f (-> I64 I64))`, `g` calling `(f 7)`, `(declare f (-> Str I64))`, `(def f (lam (s) (str-len s)))`; main `(g 0)` | `load: definition redeclared: f` |
| N4 | `(def f (-> I64 I64) (lam (x) x))` `(declare f (-> Str I64))`; main `(f "abc")` | `load: definition redeclared: f` |
| N5 | two `(def f (-> I64 I64) …)`, bodies `(+ x 1)` and `(+ x 2)`; main `(f 0)` | `load: definition redeclared: f` |
| N6 | `(declare f (-> I64 I64))`, two `(def f …)`, bodies `(+ x 1)` and `(+ x 2)`; main `(f 0)` | `load: definition redeclared: f` |
| N7 | `(declare f (-> I64 I64))` alone; main `0` | `load: declared and never defined: f` |
| N8 | `(def f (lam (x) x))` with no declare; main `0` | `load: def body with no prior declare: f` |
| N9 | q03: `(declare f (-> I64 I64))`, `g` calling it, `(def f (=> I64 I64) (lam (x) (let (u (put "crossed\n")) x)))`; main `(g 5)` | `load: definition redeclared: f` |
| N10 | q04: `(declare f (-> (0 x I64) I64 I64))` `(def g (-> I64 I64) (lam (y) (f 1 y)))` `(def f (-> (w x I64) I64 I64) (lam (x y) (+ x y)))`; main `(g 5)` | `load: definition redeclared: f` |
| N11 | q06: `(declare f (-> I64 (refine I64 (>= 0))))` `(def g (-> I64 (refine I64 (>= 0))) (lam (x) (f x)))` `(def f (-> I64 I64) (lam (x) (- 0 5)))`; main `(+ (g 5) 10)` | `load: definition redeclared: f` |
| N12 | q05: `(declare f (-> I64 I64))`, `g` calling it, `(def f (-> I64 (refine I64 (>= 0))) (lam (x) 3))`; main `(g 5)` | `load: definition redeclared: f` |
| D1 | `d1-doc.prog`, built over `lib:prog` on `tools/test/doc.sh`'s `build_raw` idiom (`:80`), importing `module/loader` and `typing/diag`: `load-declare` over `empty-sig` installs `f` at `(-> I64 I64)`, then `load-def` states `f` at `(-> Str I64)` with an identity body, both types written as `Core` (`surface.chiral:56-70`) in the form `elab` gives them, pinned at step 0; the `ld-err` reason rendered by `dg-doc` and printed. `load-source` cannot serve: it hands back the flattened `r-relayed` text (§2) | stdout holds `definition redeclared: f`, `(-> I64 I64)` and `(-> Str I64)` |
| R0 | N1 under M6 | compiles, and the ELF exits 139 under the judge's deadline: the phase sees the crash it gates |

  Every refusal text is pinned in full from step 0's prototype; the column states the
  prediction. The negative fixtures are compiled, never run.
- **Mutants**, each a compiler built from `prog/compiler.prog` over a scratch `lib/` with
  needle patches to `lib/module/loader.chiral`, one build at a time under
  `tools/contain/contain.sh`. Fixtures import no edited module except D1, whose blob is
  resolved per mutant over that mutant's `lib/`. §4 states the red sets.
- **Compiler closure:** untouched; the blob `cmp`; promotes nothing.
- **Size:** judge about +300, front end about +130, eighteen fixtures and a module about
  +110, `run-tests.sh` +1. L.

### Step 4: records

- **Target:** `docs/elements/ledger.md` E328 to `built`, its check naming Phase 127, and
  the catalog and ledger rows moved into section (design §7); `docs/definitions/status-ledger.md`
  its rung; the roster row in `docs/arcs/checker-core-arc.md` to `built`, its stale cells
  `bug-classes.md:438` and `parse.chiral:568-583` repointed; `records/lenses/problems.md`
  PRB-107 and PRB-218 state lines FIXED in place (`:1507`, `:2885`, under the headings at `:1505`, `:2883`), no row inserted;
  `docs/definitions/bug-classes.md:449`'s owner cell naming `E328` and Phase 127.
- **Size:** S.

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]]: build-new, test, promote, generations from the same blob until two
> consecutive agree, a non-empty check before every `cmp`, a stop at `C4`. A comment-only
> edit counts.

## 4. Conformance gate

- **Baseline:** Phase 127 does not exist. On step 0's base (`E315` built), N1 and N3 check
  OK and exit 139; N4 checks OK and runs to a wrong value; N9 to N12 check OK; N5 and N6
  load and run their second body; N7 checks OK; P1 to P6 and N8 read as tabled (design §2
  probes; CK61 §2 probes; each re-measured at step 0).
- **Expected:** Phase 127 green on the promoted binary: P1 to P6, N1, N3 to N12, D1 and R0
  as tabled, every mutant red on its pinned set.
- **Named phase:** Phase 127, `tools/test/declare-def.sh`.
- **Mutants, run, each red set pinned:**

| mutant | patch | red set |
|---|---|---|
| M1 | `load-def`'s lookup answers *not held* | N1, N9, N10, N11, N12 (each `declared and never defined: f`, the shadowed `gb-declared` entry refused at the unit's end); N5 (loads and runs the second body: `E315` b's seen list peels the first entry by name, so emit's `duplicate label` is not reached); D1 (`load-def` conses and answers `ld-ok`, so nothing renders); P5, P6 (refused at the unit's end). N4 holds, refused by `load-declare`'s guard |
| M2 | `load-declare`'s guard dropped | N3, N4 (each ends at the unit's end, the shadowed declare pending) |
| M3 | `load-finish`'s pending test dropped | N6 (runs the second body) |
| M4 | `load-close-unit` answers ok | N7 (checks OK) |
| M5 | the completion's `conv` answers true | N1, N9, N10, N11, N12, D1 (each body checked against the declared type: a different refusal, or a load, q05's `3` checking at `I64` and D1's identity body at `(-> I64 I64)`); P5, P6 hold |
| M6 | M1 and M4 together | N1, N5, N7, N9, N10, N11, N12, D1 (each loads; the shadowed `gb-declared` entry passes the unit's end and the seen list peels the def's entry; D1's `load-def` answers `ld-ok`). P5 and P6 hold, running the def's body. R0 is this compiler's positive row, N1's program exiting 139 |

  M6 exists for R0: N1's crash returns only under M1 and M4 together, so the phase shows
  the defect it gates (design §7 *Mutants*, fix 13). Each set is measured at step 3 and a
  wider measured set is pinned as measured and stated in the commit, as `E265` did.
- **Closes:** PRB-107 and PRB-218 FIXED; `checker-core/CK26`'s mutant for this rule is M4;
  `CK19`'s denominator moves 44 to 45 (design §5 question 3).
- **Done when:** `tools/test/run-tests.sh` prints Phase 127 green with M1 to M6 on their
  pins, Phase 114 green with M10 re-aimed, Phase 24 green at 51 arms with M7 at 52, and
  Phase 18 green with M13 on its new text.

## 5. Residue and links

- **Deliberately unbuilt:** both sites printed, `diagnostics/V5`; both types on the CLI,
  `errors-as-values/EV15`; a def over an extern, constructor or data name, the
  unrostered row of design Residue; a second global minted by a pass, `checker-core/CK62`;
  the postulate form `reflect-floor.chiral` wants, `E45`'s design; `flook.chiral`'s three
  undefined operations, the scriba owner; `dispatch.chiral`'s declare and `render-str.chiral`'s
  second `str-join`, the two scriba rows step 1b files; the emit message naming the runtime for two
  source defs, `lowering-and-emit` (design Residue).
- **Owed revisits, this SPEC's order as the trigger:** `E316`'s SPEC (its code listings,
  `:375-570`, spell the entry `(Pair Str (Pair Term Term))` on 24 lines, 33 times, and once
  more in its M5 row at `:228`, and read bodies as `Term`); `E323`'s SPEC (`eta-def`'s 3 entry lines and 4 body sites); `E326`'s SPEC (step 1's
  map stored in `load-def`'s completion branch; its §2 rows on `load-def`, `peel-globals`
  and `closconv-sig-x`). Each step 0 re-reads on HEAD, which absorbs line moves and does
  not rewrite an audited listing.
- **Author tier:** question 1 is `records/author-calls.md:783`, `unreviewed`; question 8 has
  no row, and opening one is the session's.
- **Prior art.** The comparison is `FD-205`'s: `conv` sits with Lean 4's kernel check by
  definitional equality (`LEANENVCPP:204`), and Idris 2 refuses a definition with no
  declaration and a second definition (`DFAIDRPDEF:986`, `:988`), which `load-finish`'s two
  refusals match. Two forks of this stage have no pin: how a published checker stores a
  name declared and not yet defined (Idris 2's `Def` sum, Lean 4's `ConstantInfo`), and
  whether any checks for a declaration never defined at the end of a unit (Agda's missing
  definition). No query was run here; one `research` run is owed, non-blocking, since the
  carrier is question 8's default and the unit-end check is question 2's RESOLVED call.
- **Follow-on:** `E315`'s Phase 114 carries M10 as re-aimed here; `E316`, `E323`, `E326`
  rebase on this element.
- **Related:** [[arcs/parts/checker-core-CK28]], [[arcs/checker-core-arc]],
  [[bug-classes]], [[records/findings]] FD-205, PRB-107, PRB-217, PRB-218,
  `docs/elements/specs/E315-def-refused-unlowerable-SPEC.md`,
  `docs/elements/specs/E316-singleton-pass-retypes-only-dict-SPEC.md`,
  `docs/elements/specs/E323-every-def-lowers-at-types-SPEC.md`,
  `docs/elements/specs/E326-global-carries-usage-grade-kernel-SPEC.md`, `checker-core/CK19`,
  `CK23`, `CK26`, `CK61`, `CK62`.

⚑ *2026-11-19: `E362` built first (`291543b2`). `gs-refs`, `term-refs`, `term-refs-l` and `term-refs-a` are gone from `lib/lowering/upper/specialize-singleton.chiral`; the prune answers from `sp-refd`'s one walk into an `E27` set. This SPEC's cites to them (`:83` and any other) re-aim at `sp-refd` when it builds.*
