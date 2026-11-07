---
element: E279
slug: refined-seats-fact-never-dropped
title: **A refined seat's fact is never dropped**
design: arcs/parts/checker-core-CK43.md
status: draft
updated: 2026-11-07
---

# E279 SPEC: **A refined seat's fact is never dropped**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/checker-core-CK43.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Read at `HEAD` `6406d28b`. `lib/`, `bin/` and `prog/` are unchanged since `90c57f2a`;
`lib/typing/kernel.chiral` last changed at `5fb30345`, `lib/typing/diag.chiral` and
`tools/test/arity.sh` at `4171db0c`, so every `lib/` line the design cites holds at `HEAD`. Every
`lib/` and `tools/` line was read by `git show HEAD:`. `bin/chirality-bin` is sha256
`17a6769dc042…`, 1,757,560 B, the binary the design and its audit probed. Probes ran under
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/e279s/`, each one
`bin/chirality check` under an 800 MB watchdog: the row sources over a `git archive` of `HEAD` (`tree/`),
and the joint kernel (`joint/`): `HEAD`'s `lib/` with `E275`, `E276` and `E277` applied by their
SPECs' step 1 blocks and `E278`'s step 1 applied by its step 0 texts (the `E278` audit's
`compose.py` and `apply278.py`, copied to `scripts/e278a-copy/`), then this SPEC's step 1
(`scripts/apply279.py`), checked as a root importing `typing/kernel`, `typing/diag`,
`lowering/tal/erase` and `lowering/tal/reify`, which type-checks the kernel's text. No compiler was
built and no program was run.

## 1. Deliverable

- **After this runs:** a refinement whose operand evaluates to anything other than a literal or a bare
  variable is `unresolved` whole, in a got and in a want alike, so no argument form drops a refined
  seat's fact: `(need-lt (+ u 1) 99999)`, a global, closed arithmetic, a `0` seat, a case operand and
  two different terms refuse at the seat as `load: a refinement in this seat's type names an earlier
  argument that is neither a literal nor a variable (bind it with let first)`; a data index under an
  annotation, a function argument's codomain and a type-level beta step refuse as `type mismatch`;
  CK41's c7, an `E259` overrun at exit 65, refuses at check; the `let` spelling, a variable, a literal
  and an operand that evaluates to a literal still compile.
- **Chosen shape:** Shape A of the design (§4, called at §5, as the audit fixed it, §7 check 3):
  `fold-atoms` returns `(Maybe Constraint)`, folds `operand-ok?`'s cases as today, and its three drop
  arms return `none`; `eval-term`'s `t-refine` arm reads `none` as `E278`'s `unresolved`;
  `infer-app2`'s argument check refuses a seat whose domain is `unresolved` as `jg-refine-opnd-bind`
  (design §5 questions 4 and 6). It builds in one worktree, one generation chain and one land with
  `E278` (`docs/elements/specs/E278-stuck-case-own-neutral-unresolved-SPEC.md:183-215`).
- **Non-goals:**
  - Closed operands as values, `lo` reading `5` and `(+ 3 1)` reading `4`: closed arithmetic is
    `checker-core/CK37`'s (`docs/arcs/checker-core-arc.md:655`); a constant global stays a limit, L1
    (design §5 question 5).
  - A term-keyed fact, which would admit c07: `enforcement/N22` and `E41` (design §5 question 1).
  - The formation rule: `operand-ok?` (`lib/typing/kernel.chiral:1594-1598`) and
    `jg-refine-opnd-form` (`lib/typing/diag.chiral:106`, `:458`) stay as they are, so `E278`'s R4
    keeps its pinned message (`E278` SPEC `:201-202`, item 6).
  - The kind map's empty environment at lowering, `lib/lowering/compile-front.chiral:77`: PRB-162,
    measured unreached (§2), not edited here.
  - Representing a non-operand in a got: the two sound programs it now refuses, c06 and c07, have
    the `let` spelling (design §5).

## 2. What the code forces

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `fold-atoms`, `lib/typing/kernel.chiral:1547-1557`, declare `:545` | returns `(Maybe Constraint)`; its three drop arms return `none` | one caller, `eval-term`'s `t-refine` arm `:728` (`git grep -w fold-atoms` under `lib`, `prog`, `tools`). The three arms are `:1555`'s `_` (a bare head that names no binder), `:1556` (a spine) and `:1557` (any other value); `(nil c)` becomes `(nil (some c))`. Over the joint kernel the edit loads (`joint/kb.chiral`, `OK`); with the declare left at `Constraint`, `load: branch names a non-constructor` (control C1) | agrees |
| the needles the gate and `E278` read on those arms | one line per arm, each findable | at `HEAD` `:1556` and `:1557` end in the same text, and `(_ none)))` is a substring of all three new lines, so a bare `none` arm is no needle. Each arm carries a trailing comment, `; E279: a bare head, no binder`, `; E279: a spine`, `; E279: any other value`, and each needle in §4 matches one line of the joint kernel (`grep -cF`, 1 each) | constrains: the three comments are load-bearing |
| `eval-term`'s `t-refine` arm `:728` | reads `none` as `unresolved`, about 3 lines | `unresolved` is `E278`'s def (its step 1, item 4); the arm becomes a `case` on the fold, the base evaluated only on `some` | agrees; `E278` writes no `t-refine` clause (`E278` SPEC `:193-194`, item 3) |
| the seat refusal, `infer-app2` `:1074-1085`, its argument check `:1078` | a new arm read when the domain is `unresolved`, about 4 lines | after `E277` the arm under `:1078` grows to eight lines (`E277` SPEC step 1). Wrapping it in a third `case` re-nests every line of it. A typed helper `seat-check` returns the `CkR` `:1078`'s `check` returns, so `infer-app2` changes one line and its `((ck-err m) (tc-err m))` arm carries the refusal. It tests the head alone, so an `unresolved` that took a spine still refuses. Typed, so no declare: `check`, `seat-at` and `unresolved` are declared or defined above `:1064` | constrains: a helper of 7 lines, placed after `E277`'s block and before `:1064`'s comment |
| `Judg`, `lib/typing/diag.chiral:99-116`, renderer `:434-483` | one arm and its message, 2 lines | the renderer is the one exhaustive `case` over `Judg`; with the arm and no message, `load: non-exhaustive case` (control C2). The arm goes on a new line after `:106`, beside the other refinement arms; `:116` is Phase 24's M7 needle and stays. Phase 24 counts the arms (`tools/test/arity.sh:548-549`, M7 `:570-575`): 46 and 47 at `HEAD`, 48 and 49 after `E276`, 49 and 50 after `E277`, unmoved by `E278` (item 7) | constrains: `arity.sh` is a third file, as for `E277` |
| the joint kernel's line numbers (`E278` SPEC item 2) | read at step 0 | measured here over the composition: `fold-atoms`' declare `:555`, the `t-refine` arm `:758`, `fold-atoms` `:1700`, its bare-head arm `:1708`, `infer-app2` `:1183`, its argument check `:1187`, `E277`'s `dep-pure` `:1166`, `:1064`'s comment at `:1173`; `diag.chiral` `:106` at `:107`, `:458` at `:462` | agrees with item 2's numbers |
| `E278`'s nine needles, item 5 | none touched | each of `E278`'s eight kernel needles (§4 of its SPEC, MC1 to MQ1 with MD3 this SPEC's) matches one line of the joint kernel after this step 1 (`grep -cF`, 1 each); no replacement text below contains one; MP1's needle sits in `lib/surface/pretty.chiral`, which this element does not edit | agrees |
| E277's P1 row (`docs/elements/specs/E277-dependent-seat-pure-seat-SPEC.md:443`) | not in the design | P1 is `(extern k (-> (w n I64) (refine I64 (>= n))))` applied 40 deep, `(k (k … (k 0)))`, a got-polarity chain at a refined seat. At `(k (k 0))` the substituted operand is an application, so its type is `unresolved`, and `(k (k (k 0)))` refuses as `type mismatch` at depth 3. P1 is `E277`'s only witness for MK8 (`:693`), the ambient test dropped: with P1 refused at depth 3 the re-check never compounds, MK8's red set is empty, and Phase 74 fails. The census has no other site of this class: the design's 0 got-only sites at `HEAD`, and `E275`'s, `E276`'s and `E278`'s gate sources read here name no binder in a refinement that a non-operand fills. A refinement-free chain keeps P1's shape: `(data Tok ((n I64)) (tok))`, `(extern k (-> (w n I64) (Tok n) I64))`, `(k (k … (k 0 tok) … tok) tok)`, where `n`'s seat stays dependent through `(Tok n)` and no refinement folds; it checks `OK` on the base binary at depth 40 (probe `p1t`), as P1 does (`p1`) | constrains: step 0 reads which P1 landed, and step 1 rewrites it if it is the refined chain (§3) |
| `compile-front.chiral:77`, the kind map (`E278` SPEC item 10, PRB-162) | not in the design | `kind-univ?` reads a data parameter's kind by `(eval-term nil k)`. A kind refined on an earlier parameter reads that parameter past the end of the empty environment: `stuck`, level 0, at `HEAD`, folded into a `v-refine`; `unresolved` over `E278`, still dropped by `HEAD`'s fold into a `v-refine`; `none`, so `unresolved`, under this element, which `kval-index?` reads as a type argument, and a literal at a kept position lowers to none (`term->ntalty`, `:89-102`). Census (`scripts/kinds.py`, an s-expression walk over every `.chiral`, `.prog` and `.port` under `lib`, `prog` and `tools/test` at `HEAD`): 694 files, 887 `data` and `porttype` declarations, **0** parameters whose kind names an earlier parameter. The route exists: k01 below checks `OK` on the base binary. The line is also the needle of `E243`'s mutants ME and M1 in its Phase 46 gate, uncommitted in another lane (`tools/test/peel-index.sh:113-116` in the working tree) | constrains: not edited here; step 0 re-runs the census and stops on a hit (§3); PRB-162 owns the fix (§5) |
| the gate's home, design §5 question 7 | deferred here | `records/author-calls.md:546` rules every gate native; `E278`'s Phase 75 is the form (`E278` SPEC §4). Every mutant here moves a row's verdict, so each builds a compiler; none reaches only a witness. `E278`'s MD3 is this SPEC's MK2 | constrains: four compiler mutants beside `E278`'s four |
| the phase number | the first free after 75 (item 8) | registered at `HEAD`: 61. Claimed: 62 to 71, 72 `E275`, 73 `E276`, 74 `E277`, 75 `E278`, and 76 `E280` (`docs/elements/specs/E280-pass-set-grade-SPEC.md:245`, committed at `6406d28b` while this ran). `grep -rhoE 'run_phase [0-9]+'` over `docs`, `records`, `.planning`, `tools` and `prog` finds nothing above 76 | constrains: Phase 77 |
| the land's base | one land with `E278` | `E278` SPEC `:458-495`, `E276`'s scratch-index form; `L` the union (item 9) | agrees |

**Probes, this run.** `HB`, `HL`, `HD` and `HH` are §4's headers.

| # | probe | result |
|---|---|---|
| P1 | the joint kernel with this SPEC's step 1, `joint/kb.chiral` | `OK` |
| P2 | each of MK1 to MK4 applied to P1's kernel, each needle matched once | `OK`, all four: every mutant compiler's source type-checks |
| C1 | P1's kernel with `fold-atoms`' declare left at `Constraint` | `load: branch names a non-constructor` |
| C2 | P1's `diag.chiral` without the renderer line | `load: non-exhaustive case` |
| P3 | §4's R1 to R7, R9 to R12, A1 to A5, A7 on the base binary | `OK`, all seventeen: R1 to R7 and R9 to R12 are the holes |
| P4 | R8 on the base binary | `load: cannot prove refinement`: the case aliases `u` through `stuck` (design k6) |
| P5 | controls: R1 at `u`; R5 at `(Lt 5)`; R7 at `u`; R11 at the literal `1`; R12 at `5`; A7 at `3` | `cannot prove refinement`, `cannot prove refinement`, `type mismatch`, `cannot prove refinement`, `cannot prove refinement`, `cannot prove refinement` |
| P6 | `E277`'s P1 verbatim, 40 deep; the `Tok` chain, 40 deep; P1 at depth 3 | `OK`, `OK`, `OK` |
| P7 | k01, a data parameter's kind refined on an earlier parameter | `OK` |

**Constraints carried into §3:** the three arm comments; `seat-check` as a typed helper and a one-line
edit in `infer-app2`; the `Judg` arm after `:106` and `arity.sh`'s two counts; `E277`'s P1 read at
step 0 and rewritten if refined; the kind census at step 0; Phase 77; four compiler mutants; every
target re-taken by text on the joint kernel.

**Refusals:** none. The code admits Shape A as the audit fixed it.

### Prior art

FD-26 pins both families the design weighed: DML keeps an index object in a restricted language tied
to run-time values by singleton types, so a term outside it never reaches an index (`DMLPOPL99:223`,
`:228`), Shape A's rule; F\* admits a pure term in a refinement and decides it by its solver
(`FSTARSEQ:32`), Shape E, another arc's. Queries over `records/findings.md` at `6406d28b`: `Rondon`,
`A-normal` and `fail-closed` return 0; `Liquid` 16 and `ANF` 9, none on an argument at a refined
seat; `let-bind` 1, `poison` 7, none on a refinement. Still owed to the design's `research` run
(design §4, *Prior art*): Rondon, Kawaguchi and Jhala (PLDI 2008) on A-normalized arguments, and
Xi and Pfenning on a non-index argument at an index seat. The arm comments, the helper and the census
are this tree's own facts and lean on no source.

## 3. Change plan (ordered, commit-sized)

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]] (`docs/definitions/working-discipline.md:15-72`): build-new, test,
> promote, generations from the same blob until two consecutive agree, a non-empty check
> before every `cmp`, `(ulimit -s unlimited; …)` on every build, a stop at `C4`. This element
> touches no emission, so the first agreement should be `C1 == C2`; a `C2 == C3` agreement is
> correct and is reported with sizes and the first differing char. Promote only on a green gate.

**The joint build** (`E278` SPEC `:183-215`, its ten items, each met here):

1. One `W`, one step 0: this SPEC's step 0 checks run inside `E278`'s step 0; its row sources are
   written and checked there on the same base binary; one `gate-check` baseline and one check census
   serve both.
2. In `W`, `E278`'s step 1 edits go first and this SPEC's step 1 second; every target below is
   re-taken by text on the kernel holding `E278`'s edits, at the numbers §2 measured.
3. No poison of its own: the `t-refine` arm reads `none` as `E278`'s `unresolved`.
4. The bare-head arm returns `none` for every head but `n-var`, so an `n-unresolved` operand poisons
   both polarities and `E278`'s U4 and U5 hold.
5. `E278`'s needles each match one joint line, none of this SPEC's replacements contains one, and this
   SPEC's needles match no line `E278` adds (§2). MD3 is MK2: needle
   `(_ none)))  ; E279: a bare head, no binder`, replacement
   `(_ (fold-atoms env c rest))))  ; E279: a bare head, no binder`.
6. `operand-ok?` and `jg-refine-opnd-form` unchanged (§1).
7. One generation chain, one agreement, one promotion; Phase 75 and Phase 77 green under the candidate
   and the promoted binary; Phase 24 moves by this element's one arm.
8. Phase 77 (§2: 76 was claimed by `E280` while this ran).
9. One land commit naming `E278` and `E279`, `L` the union, `tools/test/refine-seat.sh` at `100755`;
   the two step 2s may share commit 2.
10. `compile-front.chiral:77` measured (§2): 0 declarations reach it; step 0 re-measures.

**Decisions this SPEC takes.**

| # | question | disposition | ground |
|---|---|---|---|
| 1 | the gate's home (design §5 question 7) | RESOLVED: Phase 77, native, `E278`'s form | `records/author-calls.md:546`; §2 |
| 2 | the seat refusal's form | RESOLVED: a typed helper `seat-check`, one line of `infer-app2` | §2's `infer-app2` row |
| 3 | `E277`'s P1, refused by this rule | RESOLVED: rewritten to the refinement-free chain in this build if `E277` landed it refined; MK8's pin re-read on the joint candidate | §2's P1 row; P6. The chain keeps P1's cost shape and leaves the refinement out of a cost row |
| 4 | the kind map at `compile-front.chiral:77` | DEFERRED to PRB-162, with a stop at step 0 if any declaration reaches it | §2's census: 0 of 887; editing the line refuses two mutants of `E243`'s Phase 46, another lane's gate in progress |
| 5 | A6, the census sites before equal to after | RESOLVED: carried by the check census and the suite, no Phase 77 row | all 87 sites sit in roots that existing phases already gate (`lib/memory/buf.chiral` and `tools/test/samples/e259/`, design §2 census); a Phase 77 row would restate Phase 61 |

### Step 0: inside `E278`'s step 0
- **Target:** none in the tree.
- **Check**, after `E278`'s own checks and in the same `W`:
  - `E278`'s step 0 holds: `E275`, `E276` and `E277` landed in that order, and `CK14`'s fix landed
    (v3 and PRB-134's two fixtures refuse). Neither this element nor `E278` builds before both.
  - This SPEC is `status: audited`; `E278`'s is too.
  - `git -C /workspace/chirality status --short --` over `prog/gate-refine-seat.chiral`,
    `tools/test/refine-seat.sh` and `tools/test/samples/e279` prints nothing.
  - Phase 77 is still free: no `run_phase 77` at `HEAD` and no claim in `docs/elements/specs/` other
    than here. If taken, use the next number that collides with nothing and say so.
  - No def or constructor `seat-check` or `jg-refine-opnd-bind` under `lib/`, `prog/` or `tools/`
    (`git grep -w`).
  - **Re-take the targets by text**, on `W`'s kernel after `E278`'s step 1 edits are in; each line
    matches exactly once as a whole line (`grep -nxF`), its number recorded beside the prediction; a
    count other than one stops the build, a different number is reported:
    1. `(declare fold-atoms      (-> (List Value) Constraint (List RfAtom) Constraint))` (`HEAD` `:545`, joint `:555`)
    2. `      ((t-refine base atoms) (v-refine (eval-term env base) (fold-atoms env c-top atoms)))` (`:728`, `:758`)
    3. `; a literal is a constant bound, a bare NVar a symbolic bound keyed by its level.` (`:1546`, `:1699`)
    4. `(def fold-atoms` (`:1547`, `:1700`), with `      (nil c)` three lines below it
    5. `                         ((nil) (case h ((n-var lvl) (fold-atoms env (c-sym-atom c op lvl) rest)) (_ (fold-atoms env c rest))))` (`:1555`, `:1708`)
    6. `                         (_ (fold-atoms env c rest))))` and `          (_ (fold-atoms env c rest)))))))))`, the two lines after 5
    7. `; application: f must infer to a Pi; check the arg against the domain; usage is` (`:1064`, `:1173`)
    8. `        (case (check sig c (seat-at q amb) a dom)` (`:1078`, `:1187`)
    9. `diag.chiral`: `  (jg-refine-base)        (jg-refine-opnd-i64)  (jg-refine-opnd-form)` (`:106`, `:107`)
       and `        ((jg-refine-opnd-form)  "refinement operand must be a constant or a bare variable")` (`:458`, `:462`)
    10. `arity.sh`: the line holding `if [ "$narm" = "` (`:548`) and the one holding `[ "$m7a" = "`
        (`:571`); record the two counts (49 and 50 after `E277`; more if another element landed an arm).
  - **`E277`'s P1.** In `W`, find the source under `tools/test/samples/e277/` holding
    `(extern k (-> (w n I64) (refine I64 (>= n))))`, and every other file under `prog/gate-dep-seat.chiral`
    and `tools/test/dep-seat.sh` that carries P1's text. If one holds it, record each path for step 1.
    If none does and the P1 source holds `(extern k (-> (w n I64) (Tok n) I64))`, `E277` landed it
    amended, and step 1 skips the rewrite.
  - **The kind census.** Re-run §2's walk (every `data` and `porttype` parameter whose kind names an
    earlier parameter, under `lib`, `prog` and `tools/test` of `W`, tracked files only). A hit stops the
    build and is reported with its path: PRB-162's fix then comes first or rides in this build, and
    either is the session's call.
  - Write §4's eighteen sources under `tools/test/samples/e279/` and check each on the base binary:
    R1 to R7, R9 to R12, A1 to A5 and A7 `OK`; R8 `load: cannot prove refinement` (P3, P4). Compile each
    A row with the base binary, `"$0" <blob >out` under `(ulimit -s unlimited; …)`: exit 0 and a
    non-empty output; nothing is run. A different reading stops the build.
- **Size:** 0 lines.

### Step 1: the fold, the arm, the counts, Phase 77, after `E278`'s step 1
- **Targets and change**, by step 0's texts, in `W`:
  - `lib/typing/kernel.chiral`, line 1 edited in place:
    `(declare fold-atoms      (-> (List Value) Constraint (List RfAtom) (Maybe Constraint)))`
  - line 2 replaced by:
    ```
          ; E279 (checker-core/CK43): an operand fold-atoms cannot represent makes the
          ; refinement unresolved whole, in a got and in a want alike
          ((t-refine base atoms) (case (fold-atoms env c-top atoms)
                                   (none unresolved)
                                   ((some cs) (v-refine (eval-term env base) cs))))
    ```
  - three lines after line 3:
    ```
    ; E279 (checker-core/CK43): any other operand, a bare head that names no binder,
    ; a head with a spine, or any other value, makes the fold none and no atom is
    ; dropped; eval-term's t-refine arm reads none as unresolved.
    ```
  - under line 4, `      (nil c)` becomes `      (nil (some c))`.
  - lines 5 and 6 replaced by:
    ```
                             ((nil) (case h ((n-var lvl) (fold-atoms env (c-sym-atom c op lvl) rest)) (_ none)))  ; E279: a bare head, no binder
                             (_ none)))  ; E279: a spine
              (_ none))))))))  ; E279: any other value
    ```
  - before line 7, after `E277`'s block and its blank line:
    ```
    ; E279 (checker-core/CK43): a seat whose domain is unresolved refuses by name, before
    ; the argument is checked: a refinement in the domain named an earlier argument that
    ; fold-atoms could not represent. The fix is the let spelling, named in the message.
    (def seat-check (-> Sig Ctx Value Qty Term Value CkR)
      (lam (sig c amb q a dom)
        (case dom
          ((v-ne h sp) (case h
                         ((n-unresolved) (ck-err (r-judged (subj-none) (jg-refine-opnd-bind))))
                         (_ (check sig c (seat-at q amb) a dom))))
          (_ (check sig c (seat-at q amb) a dom)))))

    ```
  - line 8: `        (case (seat-check sig c amb q a dom)`. The rest of `infer-app2`, `E277`'s arm
    included, is untouched.
  - `lib/typing/diag.chiral`, a new line after line 9's first: `  (jg-refine-opnd-bind)`; and after its
    second:
    `        ((jg-refine-opnd-bind)  "a refinement in this seat's type names an earlier argument that is neither a literal nor a variable (bind it with let first)")`.
  - `tools/test/arity.sh`, line 10's two counts each up by one (50 and 51 after `E277`), in the test, the
    `bad` line and the `ok` text, which appends `; E279 added jg-refine-opnd-bind`.
  - **`E277`'s P1**, only if step 0 recorded paths: in the P1 source, the extern line becomes
    `(extern k (-> (w n I64) (Tok n) I64))` with `(data Tok ((n I64)) (tok))` on the line above it, and
    `E` becomes `k` applied 40 times as `(k (k … (k 0 tok) … tok) tok)`, the depth unchanged; any copy
    of P1's text in `prog/gate-dep-seat.chiral` or `tools/test/dep-seat.sh` follows it; the row's
    comment line says `E279` moved it. MK8's predicted red set stays P1.
  - Phase 77: `prog/gate-refine-seat.chiral`, new, a raw entry module on
    `lib/evidence/gate-judge.chiral`, its entry `gate-refine-seat-main`, its header listing §4's rows
    and mutants; `tools/test/refine-seat.sh`, new, its front end, its `mutant` applying each needle with
    the `edit` of `tools/test/linear-record.sh:48-57`, one call per needle in order; §4's eighteen
    sources under `tools/test/samples/e279/`. `tools/test/run-tests.sh` gains, after `E278`'s line,
    `run_phase 77 "a refined seat's fact is never dropped (E279)" refine-seat.sh`.
- **This is half of `E278`'s one build step** (its step 1, last item). The kernel types only with both
  halves: `E278`'s U4 and U5 read this fold, and this arm names `E278`'s `unresolved`.
- **Build, check, promote, land:** `E278` SPEC step 1, once for both. The check adds: Phase 77 green,
  every row `ok`, M0 empty, MK1 to MK4 each pinned (§4); Phase 24 green at step 1's counts; Phase 74
  green with P1 compiled and MK8 red on P1; Phase 75's MD3 at W exit 24 with this SPEC's MK2 text.
  The check census's predicted movers from this element: every new source under
  `tools/test/samples/e279/`, R1 to R12 from `OK` to their refusals (R8 from
  `cannot prove refinement`); and `E277`'s P1 source, edited between the two readings, `OK` at both.
  Any other mover stops the build. `tools/test/registration.sh` green with `refine-seat.sh`
  dispatched; if its reach census moved, `--record`.
- **`L`'s share from this element:** `lib/typing/kernel.chiral` (shared), `lib/typing/diag.chiral`,
  `tools/test/arity.sh`, `prog/gate-refine-seat.chiral`, `tools/test/refine-seat.sh` (`100755`), every
  file under `tools/test/samples/e279/` (`100644`), `tools/test/run-tests.sh` (shared), each path step
  0 recorded for `E277`'s P1, and `records/census-readings.md` if `--record` wrote it.
- **Size:** M. Compiler source: `kernel.chiral` 18 lines added and 6 edited in place (P1's diff);
  `diag.chiral` 2; `arity.sh` 4 edited; P1's source 2 lines if rewritten. The gate about 200 lines of
  judge, 120 of front end, about 160 over eighteen sources; one line of `run-tests.sh`. Commit 1, shared
  with `E278`.

### Step 2: the tree reads the change
- **Target:** `docs/elements/ledger.md`, `E279`'s row to `built`, Phase 77 named, its check rewritten to
  §4's rows and mutants with the red sets as measured, MK3's form and MK4's set as §4 states them;
  the roster row `checker-core/CK43` (`docs/arcs/checker-core-arc.md:661`) to `built`;
  `docs/definitions/status-ledger.md:224`, the refinement row, naming the fail-closed fold;
  `records/lenses/problems.md`, PRB-149's `state:` to `FIXED` and its `owner:` line naming `E279`,
  Phase 77 and the routes R5 to R12 close, edited in place; a row appended at the end of
  `records/checker-core.md` with the census counts, the kind census, P1's disposition and the four red
  sets. Each line re-taken by text first.
- **Land:** `E278`'s step 2 land; the two step 2s may share commit 2.
- **Size:** S, docs only.

**Totals:** three steps, one commit shared with `E278` and one docs commit. Compiler source about 24
kernel lines, 2 in `diag.chiral`, against design §6's about 8 and 2; the difference is the helper the
nested arm forces, the three comments the needles need, and six comment lines. The gate about 480 lines
against §6's 100 to 130; the difference is the front end and the judge's form.

## 4. Conformance gate

- **Baseline:** the joint `gate-check` baseline at step 0. Phase 77 and its three paths absent; on the
  base binary R1 to R7 and R9 to R12 check `OK`, which is PRB-149 and its routes, R8
  `cannot prove refinement`, A1 to A5 and A7 `OK` (P3, P4).
- **Expected:** Phase 77 green on one line, every row `ok`, M0 empty, each mutant's red set pinned;
  every other phase as the baseline, plus Phase 75.
- **Named phase:** 77, `run_phase 77 "a refined seat's fact is never dropped (E279)" refine-seat.sh`.
- **Form:** as `E278`'s Phase 75 less its witness. Every verdict is a row of
  `prog/gate-refine-seat.chiral`, built by `judge_build` with the promoted binary and run as the front
  end's last command; its import closure holds no `typing/` module. The front end resolves each source
  into a blob over `lib:prog`, builds the four mutant compilers serially, and hands the judge `cc`,
  `fx <row> <blob>`, `mode full` and `mut <label> <compiler> <base-src> <mut-src>`. The judge compiles
  each blob with each compiler as a child through `gj-run`, reads exit, stderr and the output's size,
  removes the output, and runs nothing it builds: R11 overruns a buffer when run.
- **The sources.** Each is a comment line `; E279 <row>: <route>`, `(import "prelude/prelude")`, the
  header the row names, `(def t (=> I64 I64) (lam (u) BODY))`, then
  `(def compile-main (=> I64 I64) (lam (n) 0))`, so `t` is off the entry's reach. `BIND` is
  `load: a refinement in this seat's type names an earlier argument that is neither a literal nor a variable (bind it with let first)`;
  `MM` is `load: type mismatch`. A refused row is exit 1, no output, its first `load:` line as pinned;
  an admitted row is exit 0 and a non-empty output.

Headers:

```
HB:
(def need-lt (=> (w a I64) (refine I64 (< a)) I64) (lam (a b) b))
(def need0 (=> (0 a I64) (refine I64 (< a)) I64) (lam (a b) b))
(def lo I64 5)
HL:
(declare ltof (=> (w n I64) I64 (refine I64 (< n))))
(def ltof (=> (w n I64) I64 (refine I64 (< n)))
  (lam (n k) (case (<i k n) (true k) (false (ltof n (- n 1))))))
HD:
(data Lt ((n I64)) (mk-lt (v (refine I64 (< n)))))
HH:
(def hof (=> (w a I64) (=> I64 (refine I64 (< a))) I64) (lam (a g) (g 0)))
(def g9 (=> I64 (refine I64 (< 99999))) (lam (x) 7))
```

`HH` rows carry no `HL`: a root that declares and defines a function and passes a function as a value
fails at emit (PRB-152), and R7 and R10 pass one.

| row | file | header | `BODY` | route (design probe) | verdict |
|---|---|---|---|---|---|
| R1 | `r01.chiral` | HB | `(need-lt (+ u 1) 99999)` | PRB-149's repro (c01) | `BIND` |
| R2 | `r02.chiral` | HB | `(need-lt lo 99999)` | a global (c03), the bare-head arm | `BIND` |
| R3 | `r03.chiral` | HB | `(need-lt (+ 3 1) 99999)` | closed arithmetic (c04) | `BIND` |
| R4 | `r04.chiral` | HB | `(need0 (+ u 1) 99999)` | a `0` seat (c05) | `BIND` |
| R5 | `r05.chiral` | HD | `(case (the (Lt (+ u 1)) (mk-lt 99999)) ((mk-lt v) v))` | a data index under an annotation (d01), no seat | `MM` |
| R6 | `r06.chiral` | HB, HD | `(case (the (Lt lo) (mk-lt 99999)) ((mk-lt v) v))` | a global at a data index (d03) | `MM` |
| R7 | `r07.chiral` | HH | `(hof (+ u 1) g9)` | a function argument's codomain (e01) | `MM` |
| R8 | `r08.chiral` | HB | `(need-lt (case (<i u 3) (true 5) (false 7)) 99999)` | a case operand, an `n-kcase` after `E278` (k6) | `BIND` |
| R9 | `r09.chiral` | HB, HL | `(need-lt (+ u 1) (ltof (+ u 2) 5))` | two different terms (c08) | `BIND` |
| R10 | `r10.chiral` | HH | `(hof (+ u 1) (the (=> I64 I64) (lam (x) x)))` | an unrefined codomain (e03) | `MM` |
| R11 | `r11.chiral` | below | below | CK41's c7 by check alone | `BIND` |
| R12 | `r12.chiral` | none | `(the ((the (-> I64 (type 0)) (lam (n) (refine I64 (< n)))) (+ u 1)) 99999)` | a beta step inside an annotation, no refined seat (f01) | `MM` |
| A1 | `a01.chiral` | HB, HL | `(let (n (+ u 1)) (need-lt n (ltof n 5)))` | the `let` spelling (c09) | compiled |
| A2 | `a02.chiral` | HB, HL | `(need-lt u (ltof u 5))` | a variable (a02) | compiled |
| A3 | `a03.chiral` | HL | `(+ (ltof u 5) 1)` | a got over a variable (a03) | compiled |
| A4 | `a04.chiral` | HB | `(need-lt 5 3)` | literals (a04) | compiled |
| A5 | `a05.chiral` | HB, HL | `(need0 u (ltof u 5))` | a `0` seat at a variable (a05) | compiled |
| A7 | `a07.chiral` | HB | `(need-lt (let (z 3) z) 2)` | an operand that evaluates to a literal (f07) | compiled |

`r11.chiral`, whole:

```
; E279 r11: CK41's c7 by check alone
(import "prelude/prelude")
(import "memory/seal")
(import "memory/buf")
(def lo (refine I64 (>= 0) (< 576460752303423488)) 1)
(def hi (refine I64 (>= 0) (< 576460752303423488)) 4000)
(def clamp (-> I64 (refine I64 (>= 0) (< 576460752303423488)))
  (lam (v) (case (<i v 2) (true lo) (false hi))))
(def t (=> I64 I64) (lam (x)
  (seal I64 (row top) (lam (s u)
    (let (bb (bbuf-new s (clamp 0) 0))
    (case (bbuf-put s (clamp 0) bb 16 65) ((unit) 0)))))))
(def compile-main (=> I64 I64) (lam (n) 0))
```

R11's refusal is at `bbuf-put`'s index seat: `bbuf-new`'s `n` is named by no refinement after its own
domain, and `clamp` is pure, so `E277` does not refuse first.

**The mutants.** Each is literal patches to `typing/kernel.chiral` in a scratch `lib/`, applied in
order, each refused unless its needle occurs on one line and the file changed; each builds a compiler
from `prog/compiler.prog` over that `lib/` by `$CC`, run over every row. The judge asserts each mutant
source differs from the base and each mutant compiler from `cc`, runs M0 green, and pins each mutant's
full red set. A mutant whose red set is empty fails the phase. Every mutant source type-checks (P2).
The red sets are reasoned from §3's code and were not run; the first green run records each set, and a
set that differs is reported with each row's cause before it is pinned.

Needles: `N1` `(_ none)))  ; E279: a bare head, no binder`, `N2` `(_ none)))  ; E279: a spine`,
`N3` `(_ none))))))))  ; E279: any other value`, `N4`
`((n-var lvl) (fold-atoms env (c-sym-atom c op lvl) rest))`, `N5` `(case (seat-check sig c amb q a dom)`.

| mutant | patches | breaks | predicted red set |
|---|---|---|---|
| M0 | none, `cc` | nothing | empty |
| MK1 | `N1` → `(_ (fold-atoms env c rest))))  ; E279: a bare head, no binder`; `N2` → `(_ (fold-atoms env c rest))))  ; E279: a spine`; `N3` → `(_ (fold-atoms env c rest)))))))))  ; E279: any other value` | today's drop | R1 to R12, each compiled |
| MK2 | `N1`'s patch alone; `E278`'s MD3 | a bare head folds on, so only a spine poisons | R2, R6, R8 compiled |
| MK3 | MK1's three, then `N5` → `(case (case (case a ((t-var i) false) ((t-lit-i k) false) (_ (case (obase-i64? dom) (true (clos-uses0 cod)) (false false)))) (true (ck-err (r-judged (subj-none) (jg-refine-opnd-bind)))) (false (check sig c (seat-at q amb) a dom)))` | Shape C as a stand-in: a syntactic rule at application seats alone, an argument that is neither a literal nor a variable refused at an I64 seat whose arrow names its binder (`E277`'s `clos-uses0`) | R5, R6, R12 compiled; R7, R10 refused as `BIND` in place of `MM`; A7 refused as `BIND` |
| MK4 | `N4` → `((n-var lvl) none)` | a variable poisons too | A1 to A5 and A7 refused: `HB`'s and `HL`'s own defs refuse under it, their bodies reading an `unresolved` domain; R1 to R4, R8 and R9 read `HB`'s `MM` first, in place of `BIND` |

MK1 admits R5, R7, R10 and R12 because the poison never forms; R8 because `E278`'s `n-kcase` reaches
the bare-head arm. Under MK2 the spine routes stay refused. MK3 is `CK43` §5's MK3 written so a type
argument at a `0` seat, a `t-primty`, is never refused (the `obase-i64?` test); without it every
polymorphic call in `prelude` would refuse and MK3 would convict nothing. MK4's set is wider than the
design's "A1, A2, A3 and A5": every header that binds a refined seat over a variable is a site of
the class MK4 breaks.

- **Done when:** Phase 77 is green with M0 empty and MK1 to MK4 pinned, each red set as predicted or
  reported; `E278`'s Phase 75 green with MD3 read from MK2; Phase 74 green with P1 compiled; Phase 24
  at step 1's counts; the check census moves only the predicted movers; the suite otherwise matching
  the step 0 baseline, under the candidate and again under the promoted binary.

## 5. Residue and links

- **Deliberately unbuilt:**
  - A constant global or closed arithmetic as a value: `checker-core/CK37` for arithmetic; the global,
    limit L1, no row (design §5 question 5).
  - A term-keyed fact: `enforcement/N22`, `E41`.
  - The kind map's empty environment, `compile-front.chiral:77`: PRB-162. The fix reads each
    parameter's kind over fresh levels for the earlier ones, as `check-dparams` binds them
    (`lib/module/loader.chiral:680`, `:690`); it moves `E243`'s ME and M1 needles with it.
  - c06 and c07, two sound programs now refused: the `let` spelling.
- **Holes found, for the session to row:**
  - `E277`'s SPEC P1 (`:443`) is refused under this element at depth 3, which empties `E277`'s MK8
    (`:693`) and fails Phase 74 once both are in. Step 1 rewrites it in this build when found refined;
    amending `E277`'s SPEC before it builds (a `revisit`, this SPEC the trigger) removes the cross-element
    edit.
  - PRB-162 holds no roster row; this SPEC defers to it (decision 4).
  - `jg-refine-opnd-bind`'s message names an earlier argument. A non-operand written in the seat's own
    domain, `(w x ((the (-> I64 (type 0)) (lam (n) (refine I64 (< n)))) (+ y 1)))`, forms, reads
    `unresolved` at every call, and refuses with the same message, where no `let` at the call helps.
    Reasoned from §3's code; the census has no such domain.
  - Phase 76 was taken by `E280` while this ran, so the number `E278`'s item 8 predicted moved to 77.
  - Design §5's MK4 set names A1, A2, A3 and A5; under §3 every header that binds a refined seat
    over a variable refuses too, so A4 and A7 join it and six R rows change message (§4).
- **Follow-on:** `E278` (`checker-core/CK42`), same build. `E277`'s revisit (queue MO53) replacing
  D2 with D1 after both build. `checker-core/CK37`.
- **Related:** [[arcs/checker-core-arc]], [[arcs/parts/checker-core-CK43]],
  [[arcs/parts/checker-core-CK42]], [[arcs/parts/checker-core-CK41]], `E259`, `E275`, `E276`, `E277`,
  `E278`, `E243`, `E280`, `checker-core/CK14`, `checker-core/CK37`, `enforcement/N22`, `E41`,
  `records/lenses/problems.md` PRB-149, PRB-152, PRB-158, PRB-162, [[records/findings]] FD-26.
