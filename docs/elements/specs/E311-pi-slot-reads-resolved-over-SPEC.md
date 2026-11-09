---
element: E311
slug: pi-slot-reads-resolved-over
title: **A Pi slot reads resolved over its own binders**
design: arcs/parts/checker-core-CK47.md
status: audited
updated: 2026-11-09
---

# E311 SPEC: **A Pi slot reads resolved over its own binders**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/checker-core-CK47.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Read against `HEAD` `019baa97`. `E278` and `E279` are audited and building together; nothing in
`lib/` holds `unresolved` yet (`grep -c unresolved lib/typing/kernel.chiral`: 0), so every target
line below is `HEAD`'s and step 0 re-takes each anchor by its text once they land. No compiler was
built, no suite or census was run. One read-only scan ran, `dscan.py` under
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/p/`, over
`git ls-files lib prog`.

## 1. Deliverable

- **After this runs:** a Pi whose domain or codomain is written as anything other than a Pi, and
  whose value over the arrow's own binders as fresh variables quotes to a normal form holding
  `E278`'s `unresolved` anywhere in it, under a nested Pi, a refinement, a data argument or a case
  neutral included, is refused where the Pi is formed as `load: pi domain reads #(unresolved): a
  refinement in it has an operand that is neither a literal nor a variable once its type-level
  application reduces (write the operand in the type as a variable)`, or the same with `pi
  codomain`; and `E279`'s seat refusal reads `load: a refinement in this seat's type names an
  earlier argument that is neither a literal nor a variable (bind it with let first)`, true of its
  one cause left. f1, f2, f4, f5, f10, f11, a data argument and a binder applied to a binder refuse at
  the signature (design §2, §5 R1 to R12).
- **Chosen shape:** Shape C (design §4, called at §5): a Term walk over `quote-val`'s read-back at
  `infer-pi-lin` and `infer-pi2`, skipping a slot whose written term is a `t-pi`; two `Judg` arms;
  `jg-refine-opnd-bind` reworded (design §5 decisions 1 to 4 and 7).
- **Non-goals:**
  - Non-Pi type positions: an annotation (f7), a whole non-arrow type, a data field (f15). Design §5
    decision 6, a named limit; §5 below.
  - A data field naming a global or a prim (f6, f12): `checker-core/CK60`, PRB-213 (design §5
    decision 9).
  - The word `unresolved`: carried open to the author's veto (design §5 decision 5,
    `docs/arcs/parts/checker-core-CK53.md:247`). Each message is one string in one arm, so a rename
    is one edit in `lib/typing/diag.chiral` and one in the judge.
  - Any change to `E279`'s fold or `seat-check`, or to `E278`'s read-back.

**Prior art.** FD-26 pins DML's index objects, a restricted language sort-checked where the type is
written (`DMLPOPL99:223`, `:228`, as the design cites). The Liquid Types precedent the design left
unpinned is now in the tree: FD-195 (`records/findings.md:5862`) pinned the PLDI 2008 paper as
`CKJLIQ` on 2026-11-09 for another question, and the pin holds the judgment this element is an
instance of. A type "is considered well-formed with respect to an environment if all the" free
variables of its refinements are bound there, and an environment is well-formed when each binding's
type is well-formed "with respect to the preceding (prefix) environment."
(`CKJLIQ:291`, `:295`, left column; the judgment `Γ ⊢ S` at `:337-341`). This
element checks each Pi slot against its prefix binders at formation, which is that rule's position,
with the restricted operand language of `E279` as the predicate. No `FD` row states the
well-formedness reading; the pinned lines carry it, and no further research is owed by this SPEC.

## 2. What the code forces

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `infer-pi-lin`, `lib/typing/kernel.chiral:1054-1061` | the domain test reads the existing `dv` (`:1056`) | `dv` is in scope, but the codomain has no value until one is evaluated, and Chirality evaluates an argument before the call, so a helper taking a value would evaluate a Pi codomain the skip exists to avoid. One helper taking the level, the environment and the term serves both slots and holds the skip once, so M4's needle has one site. The domain is evaluated a third time for a non-Pi domain (`:1056`, `:1064`, the helper) | constrains: `slot-unresolved lvl env tm`, §3 |
| `infer-pi2`, `:1062-1072` | the codomain evaluated at `c2` | `c2` (`:1064`) binds the domain at `q0`; the codomain infers as a type, then its row is checked (`:1069`). The walk goes after the row check succeeds, so a codomain that is no type keeps `jg-pi-cod` and a bad row keeps its own refusal | constrains: the ordering |
| the read-back, `quote-val` `:871-884`, `quote-neut` `:893-898` | `unresolved` reads back as an index below 0 | `E278` step 1 adds `((n-unresolved) (spine->apps (t-var -1) lvl sp))` (`docs/elements/specs/E278-stuck-case-own-neutral-unresolved-SPEC.md:387`): `-1` at every level. A bound variable reads back as `(- (- lvl 1) k)` (`:896`), at 0 or above whenever `k` is below the quote level, and `env-of` holds levels `0` to `ctx-len c` less one (`:668-674`) | constrains: the walk takes no depth and tests `(<i i 0)`; smaller than `ub-at` |
| the walker beside `ub-at`, `:1433-1460`, its declares `:532-537` | ~18 lines | the Term sum is closed and `ub-at` needs five list helpers (`ub-ents`, `ub-ratoms`, `ub-any`, `ub-arms`, `ub-mb`), each with a declare. The same set here: one walker of 12 arms, five helpers, six declares, the slot helper, comments | constrains size: ~45 kernel lines in place of ~25 |
| `Judg`, `lib/typing/diag.chiral:99-118`, and `dg-judg-msg` `:436-488` | two arms beside `jg-pi-dom` and `jg-pi-cod` | `dg-judg-msg` is the one exhaustive `case` over `Judg` (`E293` SPEC `:53`). The new arms go on a new line after `:101`, their messages after `:443`. Other builds' anchors: `E277`'s `jg-dep-effectful` at `:115` and `:480` (built, `b95fdeef`); `E279`'s after `jg-refine-opnd-form`'s line `:107` (`E279` SPEC `:236-238`); `E293`'s `jg-field-large` (`E293` SPEC `:114`, `:199`); `E295`'s `let` line `:438` (`E295` SPEC `:553`); Phase 24's M7 patches the closing line `:118` (`tools/test/arity.sh:567`). `git grep` for `jg-pi-cod`'s line text under `tools/`, `prog/` and `docs/elements/specs/` finds no needle | agrees: text-disjoint from every other build |
| Phase 24, `tools/test/arity.sh:548-549`, `:571-572` | two counts up by two | `HEAD` wants 49 and M7 50 (`:548`, `:571`). `E279` adds one (`E279` SPEC `:239-240`) and `E293` one (`E293` SPEC `:97-99`): 51 and 52 once both land | constrains: step 0 reads the counts present and adds two to each, in the test, the `bad` line and both `ok` texts |
| `E279`'s Phase 77 | one `BIND` constant moves | `E279` pins `BIND` as text (`E279` SPEC `:302-303`) and every verdict is a row of `prog/gate-refine-seat.chiral` (`:293-294`). MK4, `((n-var lvl) none)`, poisons a variable operand (`:388`); after this element `HB`'s `need-lt` and `need0`, `HL`'s `ltof` and `HH`'s inner `(=> I64 (refine I64 (< a)))` refuse at their own signatures as this element's arms, and R11 at `memory/buf`'s externs, where `E279` pinned their bodies' `MM` and `load-extern-buf`'s message. The prepared build pins MK4 at `R1 R2 R3 R4 R8 R9 R11 A1 A2 A3 A4 A5 A7` (`grs-pinned`). Two rows move into it: R7 and R10 (`HH`, `tools/test/samples/e279/r07.chiral`, `r10.chiral`) read `MM` under MK4 today and the codomain arm after this element, and R6 holds `HB` (`r06.chiral:3`), whose `MM` matched R6's pinned `MM` by coincidence and now reads the domain arm first. R5 and R12 hold no refined Pi slot and stay green | constrains: step 1 edits `prog/gate-refine-seat.chiral` at four places: `grs-bind`, the `BIND` text in the header comment, MK4's row in the header and in `grs-pinned`, predicted `R1 R2 R3 R4 R6 R7 R8 R9 R10 R11 A1 A2 A3 A4 A5 A7`, a different first green run reported with each row's cause (`E279` SPEC `:375-376`) |
| R8's source, `tools/test/samples/e243/n13_betakind.prog` | a tracked fixture | `git ls-files tools/test/samples/e243` is empty and `git status` lists the directory untracked: another lane's work in progress. Its beta step sits in a data parameter's kind (`:4`), outside every Pi slot; its one Pi slot, `(Box Secret)` at `:5`, quotes to a resolved `t-tcon` | constrains: copied whole into `tools/test/samples/e311/r08_betakind.chiral`; a Pi slot reached by a beta step that resolves is R13's |
| R9, `E278`'s A3 | a fixture | `tools/test/samples/e278/a3.chiral` exists only once `E278` lands (`E278` SPEC `:555`) | constrains: copied into `e311/r09_a3.chiral`, so `E278`'s fixture edits never move this gate |
| the front end, `tools/test/dep-seat.sh:36`, `:77-96` | one needle per mutant on the kernel | `MOD` is fixed to `typing/kernel.chiral` and `mutant` takes one needle. M5 and M6 edit `typing/diag.chiral`; M4 and M6 apply two needles in order | constrains: `mutant LABEL MOD N1 R1 [N2 R2]`, each edit by `dep-seat.sh:38-45`'s `edit` |
| the loader, `lib/module/loader.chiral:395-396`, `:423-424`, `:642-643` | the arm reaches stderr | each relays `infer`'s refusal as `(ld-err m)` unchanged | agrees: R1 to R5, R11, R12 read `load: ` and the arm's text |
| data parameter and field types, `loader.chiral:687`, `:698` | out of the census | both reach `infer`, so a parameter or field whose type is itself a Pi is formed by `infer-pi` and walked. `dscan.py`: 653 `data` forms, 2,439 parameter and field types, 0 holding a `the`, `lam`, `case` or list-headed application | agrees: the census's 0 extends to data forms |
| design §5 mutant table | M1 reddens R1, R2, R3, R11; M3 R3; M6 R1, R4 | R12's `(List L)` is a domain, so dropping the domain site passes it (M1); its value is a `v-tcon` holding `unresolved`, which a top-level test misses (M3). M6 swaps both texts, so every row pinning either arm reddens | constrains: §4 pins M1 at R1, R2, R3, R11, R12; M3 at R3, R12; M6 at R1 to R5, R11, R12 |
| Phase 74's P1, `E277`'s gate | not named | `b95fdeef` runs each compile under `ulimit -d` so MK8's P1 exits on arena exhaustion; this element adds a quote per non-Pi slot, more allocation on every compile | constrains: step 1 reads Phase 74 green, P1 compiled at base |
| case neutrals at new quote sites | not named | after `E278`, `quote-neut` evaluates a case neutral's arms (`E278` SPEC `:89-90`), and this element quotes every non-Pi slot, a new site. `E278` holds `checker-core/CK14`'s fix as its step 0 precondition (`E278` SPEC `:80`) | agrees: step 0 requires `E278` landed |

- **Constraints carried into §3:** the helper takes `lvl env tm`; the codomain walk after the row
  check; the walker has no depth; ~45 kernel lines; anchors by text; Phase 24 counts read then
  raised by two; Phase 77's `BIND` and MK4 re-pinned; R8 and R9 copied; the front end's `mutant`
  takes a module and up to two needles.
- **Refusals:** none. Every target admits Shape C.

## 3. Change plan (ordered, commit-sized)

### Step 0: preconditions, in a worktree of `HEAD`

- **Target:** nothing written in the tree.
- **Check, and stop on any failure:**
  1. `E278` and `E279` landed: `run_phase 75` and `run_phase 77` in `tools/test/run-tests.sh`,
     `n-unresolved` and `seat-check` defined in `lib/typing/kernel.chiral`.
  2. `quote-neut` reads `n-unresolved` as `(spine->apps (t-var -1) lvl sp)`, and no other arm of
     `quote-val` or `quote-neut` can emit a negative index over levels below its own. A different
     read-back is new information against design decision 1: stop and `revisit` the design.
  3. The two-cause `BIND` wording, `git grep -F "bind the earlier argument with let first, or write
     the operand in the type as a variable"` under `lib/`, `prog/` and `tools/`, finds
     `lib/typing/diag.chiral` once and `prog/gate-refine-seat.chiral`; any other site is added to
     step 1's list.
  4. Phase 113 is free: no `run_phase 113`, and `Phase 113` in no file under `docs/elements/specs/`
     but this one. Phases through `E310`'s SPEC are claimed (111 by `E300`, `E300` SPEC `:226`);
     if 113 is taken, take the next free and say so.
  5. Each anchor in step 1 occurs once by its text (§2's rows), and Phase 24's two counts are read.
  6. The thirteen sources of §4 written to a scratch directory and checked with `bin/chirality
     check`, each under `tools/contain/contain.sh -m 1024 -t 60`: R1, R2, R4, R5 and R11 `type
     mismatch` (a body or a use checked against a slot that reads `unresolved`), R3 and R12 `OK`,
     R6 `jg-refine-opnd-form`, R7 to R9 and R13 `OK`, R10 the two-cause `BIND`. A difference stops
     the run and is reported. The SPEC audit measured R1 to R5 and R7 and R9 to R13 so on the
     prepared `E278` + `E279` candidate (§6); design §2's column reads f2 and f10 as `OK`, which
     holds only of a body that never returns the refined binder and a program that never uses the
     result.
  7. The `gate-check` baseline saved in the worktree, and one blob of `prog/compiler.prog`
     resolved over the worktree's `lib:prog` and kept as `B0`; the promoted binary compiles `B0`
     five times under `tools/contain/contain.sh`, each run's wall time read by `date +%s%N` around
     it, and the median recorded.
- **Size:** S.

### Step 1: the walk, the arms, the gate (one build)

- **Target:** `lib/typing/kernel.chiral`.
  - After `(declare ub-ents ...)`:
    ```
    (declare unres-at        (-> Term Bool))
    (declare unres-any       (-> (List Term) Bool))
    (declare unres-arms      (-> (List KArm) Bool))
    (declare unres-mb        (-> (Maybe Term) Bool))
    (declare unres-ratoms    (-> (List RfAtom) Bool))
    (declare unres-ents      (-> (List REnt) Bool))
    ```
  - After `ub-mb`'s definition and before `sc-at`:
    ```
    ; E311 (checker-core/CK47): a Pi slot reads resolved over its own binders. E278's
    ; quote-neut reads unresolved back as index -1 at every level and a bound variable
    ; reads back at 0 or above, so the walk takes no depth.
    (def unres-at
      (lam (t)
        (case t
          ((t-var i)           (<i i 0))
          ((t-pi q s d c)      (or (unres-at d) (or (unres-at (seat-row s)) (unres-at c))))
          ((t-lam bd)          (unres-at bd))
          ((t-app f a)         (or (unres-at f) (unres-at a)))
          ((t-let q v bd)      (or (unres-at v) (unres-at bd)))
          ((t-ann tm ty)       (or (unres-at tm) (unres-at ty)))
          ((t-tcon dn as)      (unres-any as))
          ((t-con dn cn as)    (unres-any as))
          ((t-case sc arms df) (or (unres-at sc) (or (unres-arms arms) (unres-mb df))))
          ((t-refine base ats) (or (unres-at base) (unres-ratoms ats)))
          ((t-row tp es vs)    (or (unres-ents es) (unres-any vs)))
          (_ false))))
    (def unres-any (lam (ts) (case ts (nil false) ((cons x r) (or (unres-at x) (unres-any r))))))
    (def unres-arms (lam (as) (case as (nil false)
      ((cons a r) (case a ((karm cn nv bd) (or (unres-at bd) (unres-arms r))))))))
    (def unres-mb (lam (mb) (case mb (none false) ((some d) (unres-at d)))))
    (def unres-ratoms (lam (as) (case as (nil false)
      ((cons a r) (case a ((r-atom op oper) (or (unres-at oper) (unres-ratoms r))))))))
    (def unres-ents (lam (es) (case es (nil false)
      ((cons e r) (case e ((rent k l as) (or (unres-any as) (unres-ents r))))))))
    ; A slot written as a Pi is formed, and its slots walked, by its own infer-pi, which
    ; keeps the walk linear in the arrow's length. The skip reads the TERM, so a Pi reached
    ; by a type-level beta step is quoted and walked.
    (declare slot-unresolved (-> I64 (List Value) Term Bool))
    (def slot-unresolved
      (lam (lvl env tm)
        (case tm  ; E311: the written term
          ((t-pi q s d k) false)  ; E311: a slot written as a Pi
          (_ (unres-at (quote-val lvl (eval-term env tm)))))))
    ```
  - `infer-pi-lin`, the line `(false (infer-pi2 sig c l1 st dom cod))))))))` becomes
    ```
                     (false (case (slot-unresolved (ctx-len c) (env-of c) dom)
                              (true  (tc-err (r-judged (subj-none) (jg-pi-dom-unresolved))))
                              (false (infer-pi2 sig c l1 st dom cod))))))))))
    ```
  - `infer-pi2`, the line `((ck-ok ru) (tc-ok (v-type (max-lvl l1 l2)) (uzero (ctx-len c))))))`
    becomes
    ```
                           ((ck-ok ru) (case (slot-unresolved (ctx-len c2) (env-of c2) cod)
                                         (true  (tc-err (r-judged (subj-none) (jg-pi-cod-unresolved))))
                                         (false (tc-ok (v-type (max-lvl l1 l2)) (uzero (ctx-len c))))))))
    ```
  - The closing parentheses of both edits are re-counted against the anchor text step 0 found, and
    a root importing `typing/kernel`, `typing/diag`, `lowering/tal/erase` and `lowering/tal/reify`
    is checked before any build (the `E279` SPEC's method, `:20-28`).
- **Target:** `lib/typing/diag.chiral`.
  - A new line after `  (jg-pi-cod)             (jg-apply-nonfn)      (jg-ann-nontype)`:
    `  (jg-pi-dom-unresolved) (jg-pi-cod-unresolved)`.
  - After `        ((jg-pi-cod)            "pi codomain is not a type")`:
    ```
            ((jg-pi-dom-unresolved) "pi domain reads #(unresolved): a refinement in it has an operand that is neither a literal nor a variable once its type-level application reduces (write the operand in the type as a variable)")
            ((jg-pi-cod-unresolved) "pi codomain reads #(unresolved): a refinement in it has an operand that is neither a literal nor a variable once its type-level application reduces (write the operand in the type as a variable)")
    ```
  - `jg-refine-opnd-bind`'s message, in place: `"a refinement in this seat's type names an earlier
    argument that is neither a literal nor a variable (bind it with let first)"` (design §5
    decision 3).
  - The mark is `#(unresolved)` whether or not `E295` has landed (design §5 decision 4, *Order*);
    if `E295` lands after, its sweep counts these two strings.
- **Target:** `tools/test/arity.sh`, the two counts step 0 read, each up by two: the count test
  and the `bad` line at `:548-549`, the M7 test at `:571`, and both `ok` texts, each of which
  appends `; E311 added jg-pi-dom-unresolved and jg-pi-cod-unresolved`.
- **Target:** `prog/gate-refine-seat.chiral` (`E279`'s judge): `grs-bind` and the header comment's
  `BIND` text, which wraps across three comment lines, to decision 3's wording; MK4's red set in
  the header and in `grs-pinned` to §2's prediction, a different first green run reported with
  each row's cause.
- **Target:** Phase 113, new: `prog/gate-pi-slot.chiral`, a raw entry module on
  `lib/evidence/gate-judge.chiral`, entry `gate-pi-slot-main`, its header listing §4's rows and
  mutants; `tools/test/pi-slot.sh` (`100755`), the front end in `tools/test/dep-seat.sh`'s form with
  `mutant LABEL MOD N1 R1 [N2 R2]`; §4's thirteen sources under `tools/test/samples/e311/`
  (`100644`); `tools/test/run-tests.sh` gains, after the last `run_phase`,
  `run_phase 113 "a Pi slot reads resolved over its own binders (E311)" pi-slot.sh`.
- **Build, check, promote:** the build rule in `docs/definitions/working-discipline.md`, its only
  copy: `build-new`, test, promote, generations from one blob until two consecutive agree, a
  non-empty check before every `cmp`, a stop at `C4`; this touches emission of nothing, so `C1 ==
  C2` is the expected agreement. Every compile and every phase runs under `tools/contain/contain.sh`.
  With `CHIRALITY_COMPILE` naming the agreeing generation:
  - Phase 113 green, M0 empty, M1 to M7 each at §4's set or reported with each row's cause.
  - Phase 24 green at the new counts. Phase 77 green with the new `BIND` text, MK4 re-recorded.
    Phases 73, 74 (P1 compiled at base) and 75 green, their mutant red sets unmoved; any mover is
    reported with its cause before a re-pin.
  - The check census moves exactly: the new sources under `tools/test/samples/e311/`, and the
    seven `BIND` rows of `tools/test/samples/e279/` (R1 to R4, R8, R9, R11) in message text alone.
    Any other mover stops the build.
  - `tools/test/registration.sh` green with `pi-slot.sh` dispatched.
  - Compile time: the candidate and the promoted binary each compile step 0's `B0` five times,
    alternating, under `tools/contain/contain.sh`, wall time read as in step 0. Both binaries
    read one input, so the difference is the checker's. A candidate median more than 10% above
    the promoted binary's median of the same session stops the build: a `revisit` on design §5
    decision 1's quote per slot. Both medians, the ten readings and the peaks are reported, and
    step 0's median beside them as a drift check.
  - Promote; Phase 113, 77, 24 and the suite again with no `CHIRALITY_COMPILE`, green.
- **Size:** M. Kernel ~45 lines, diag 3 lines added and 1 edited, `arity.sh` 4 edits, Phase 77's
  judge 4 edits, a judge of the size of `prog/gate-dep-seat.chiral` (604 lines at `b95fdeef`), a
  front end of ~110 lines, 13 sources.

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]]: build-new, test, promote, generations from the same
> blob until two consecutive agree, a non-empty check before every `cmp`, a stop
> at `C4`. A comment-only edit counts.

### Step 2: the docs

- **Target:** `docs/elements/ledger.md`, `E311` to `built` with Phase 113 named and its check as
  run; `docs/arcs/checker-core-arc.md`, roster row `checker-core/CK47` to `built`. `git grep -F` of
  the two-cause `BIND` wording under `docs/banks/`, `docs/definitions/` and the catalog and ledger:
  a present-tense statement of the live message is edited in place; SPECs, designs and `records/`
  stay as history. A `records/lenses/problems.md` row whose `owner:` names `checker-core/CK47` is
  closed in place, found by `grep`.
- **Size:** S.

## 4. Conformance gate

- **Baseline:** Phase 113 absent. At step 0, R1, R2, R4, R5 and R11 read `type mismatch`, R3 and
  R12 `OK`, and R10 the two-cause `BIND` (step 0 item 6).
- **Expected:** Phase 113 green on one line, every row `ok`, M0 empty, each mutant's red set
  pinned; every other phase as the baseline, with Phase 24's counts and Phase 77's `BIND` and MK4
  moved as step 1 names.
- **Named phase:** Phase 113,
  `run_phase 113 "a Pi slot reads resolved over its own binders (E311)" pi-slot.sh`.
- **Form:** as `E279`'s Phase 77 (`E279` SPEC `:293-299`). The front end resolves each source into
  a blob over `lib:prog`, builds the seven mutant compilers serially, and hands the judge `cc`, `fx
  <row> <blob>` and `mut <label> <compiler> <base-src> <mut-src>`. No source imports `typing/kernel`
  or `typing/diag`, so one set of blobs serves every compiler. The judge compiles each blob with
  each compiler through `gj-run`, reads exit, stderr and the output's size, removes the output, and
  runs nothing it builds. A refused row is exit 1, no output, its first `load:` line as pinned; an
  admitted row is exit 0 and a non-empty output.
- **The sources.** Each is `; E311 <row>: <route>`, `(import "prelude/prelude")`, the forms below,
  then `(def compile-main (=> I64 I64) (lam (n) 0))`, except R8, which keeps its own
  `compile-main`. `L` is `((the (-> I64 (type 0)) (lam (n) (refine I64 (< n)))) (+ y 1))`. `DOM` is
  `load: pi domain reads #(unresolved): a refinement in it has an operand that is neither a literal
  nor a variable once its type-level application reduces (write the operand in the type as a
  variable)`, `COD` the same with `pi codomain`, `BIND` `load: a refinement in this seat's type
  names an earlier argument that is neither a literal nor a variable (bind it with let first)`.

| row | file | forms | route | verdict |
|---|---|---|---|---|
| R1 | `r01_own.chiral` | `(def need-own (=> (w y I64) L I64) (lam (y b) b))` | f2, a later seat over a binder | `DOM` |
| R2 | `r02_first.chiral` | `(def need-first (=> ((the (-> I64 (type 0)) (lam (n) (refine I64 (< n)))) (+ 3 1)) I64) (lam (b) b))` | f4, a first seat | `DOM` |
| R3 | `r03_nest.chiral` | `(def need-nest (=> (w y I64) ((the (-> I64 (type 0)) (lam (n) (-> (refine I64 (< n)) I64))) (+ y 1)) I64) (lam (y f) 0))`, `(def t (=> I64 I64) (lam (u) (need-nest 5 (lam (k) 0))))` | f11, a Pi reached by reduction | `DOM` |
| R4 | `r04_cod.chiral` | `(def need-cod (=> (w y I64) L) (lam (y) 0))` | f5 | `COD` |
| R5 | `r05_extern.chiral` | `(extern ex (-> (w y I64) L))`, `(def t (=> I64 I64) (lam (u) (ex u)))` | f10 | `COD` |
| R6 | `r06_direct.chiral` | `(def need-dir (=> (w y I64) (refine I64 (< (+ y 1))) I64) (lam (y b) b))` | f3 | `load: refinement operand must be a constant or a bare variable` |
| R7 | `r07_var.chiral` | `(def k (=> (w y I64) (refine I64 (< y)) I64) (lam (y b) b))`, `(def t (=> I64 I64) (lam (u) (k 5 3)))` | a refined seat over a variable | compiled |
| R8 | `r08_betakind.chiral` | `tools/test/samples/e243/n13_betakind.prog` whole, lines 2 to 6 | a beta step in a data parameter's kind, and a data argument that resolves | compiled |
| R9 | `r09_a3.chiral` | `(def k (-> (w y (case true (true I64) (false Str))) I64) (lam (y) (+ y 1)))` | `E278`'s A3, a case on a constructor | compiled |
| R10 | `r10_bind.chiral` | `(def need-lt (=> (w a I64) (refine I64 (< a)) I64) (lam (a b) b))`, `(def t (=> I64 I64) (lam (u) (need-lt (+ u 1) 99999)))` | an earlier argument | `BIND` |
| R11 | `r11_binder.chiral` | `(def g (=> (w f (-> I64 I64)) (w y I64) ((the (-> I64 (type 0)) (lam (n) (refine I64 (< n)))) (f y)) I64) (lam (f y b) b))` | a binder applied to a binder (decision 8) | `DOM` |
| R12 | `r12_tcon.chiral` | `(def h (=> (w y I64) (List L) I64) (lam (y xs) 0))` | a data argument | `DOM` |
| R13 | `r13_betavar.chiral` | `(def need-var (=> (w y I64) ((the (-> I64 (type 0)) (lam (n) (refine I64 (< n)))) y) I64) (lam (y b) b))`, `(def t (=> I64 I64) (lam (u) (need-var 5 3)))` | a Pi slot reached by a beta step whose operand is a variable | compiled |

- **The mutants.** Each is literal patches to one module in a scratch `lib/`, applied in order,
  each refused unless its needle occurs on one line and the file changed; each builds a compiler
  from `prog/compiler.prog` over that `lib/`. The judge asserts each mutant source differs from the
  base and each mutant compiler from `cc`, runs M0 green, and pins each mutant's full red set. A
  mutant whose red set is empty fails the phase. The red sets are reasoned from step 1's code, unrun;
  the first green run records each set, and a set that differs is reported with each
  row's cause before it is pinned.

| mutant | module | patches | breaks | predicted red set |
|---|---|---|---|---|
| M0 | none | `cc` | nothing | empty |
| M1 | kernel | `(case (slot-unresolved (ctx-len c) (env-of c) dom)` → `(case false` | the domain site | R1, R2, R3, R11, R12 |
| M2 | kernel | `(case (slot-unresolved (ctx-len c2) (env-of c2) cod)` → `(case false` | the codomain site | R4 (`type mismatch` at the body), R5 |
| M3 | kernel | `(unres-at (quote-val lvl (eval-term env tm)))` → `(case (eval-term env tm) ((v-ne h sp) (case h ((n-unresolved) true) (_ false))) (_ false))` | a top-level test in place of the walk | R3, R12 |
| M4 | kernel | `(case tm  ; E311: the written term` → `(case (eval-term env tm)  ; E311: the written term`, then `((t-pi q s d k) false)  ; E311: a slot written as a Pi` → `((v-pi q s d k) false)  ; E311: a slot written as a Pi` | the skip keyed on the value | R3 |
| M5 | diag | decision 3's `BIND` string → `E279`'s two-cause string | the old wording | R10 |
| M6 | diag | `((jg-pi-dom-unresolved) "pi domain reads` → `((jg-pi-dom-unresolved) "pi codomain reads`, then `((jg-pi-cod-unresolved) "pi codomain reads` → `((jg-pi-cod-unresolved) "pi domain reads` | the two texts swapped | R1, R2, R3, R4, R5, R11, R12 |
| M7 | kernel | `((t-tcon dn as)      (unres-any as))` → `((t-tcon dn as)      false)` | no descent into a type constructor's arguments | R12 |

- **Done when:** Phase 113 is green with M0 empty and M1 to M7 each pinned at a non-empty red set,
  as predicted or reported, and Phases 24, 73, 74, 75 and 77 and the suite are green under the
  promoted binary.

## 5. Residue and links

- **Deliberately unbuilt:**
  - Non-Pi type positions, design §5 decision 6: an annotation refuses at itself as `type
    mismatch` (`E279` R12), a whole non-arrow type at its body or use, a data field (f15) at every
    construction through `check-con-args`. Re-opened by `revisit` on
    [[arcs/parts/checker-core-CK47]] if a constructor seat gains `seat-check`.
  - A data field naming a global or prim (f6, f12): `checker-core/CK60`, PRB-213.
  - The word `unresolved`, open to the author's veto (`docs/arcs/parts/checker-core-CK53.md:247`):
    a rename edits the two arms and the judge's two constants.
  - An `FD` row stating Liquid Types' well-formedness: the pin `CKJLIQ` carries the lines this SPEC
    cites; a row is owed only if a later stage argues from more than they say.
- **Follow-on:** `checker-core/CK60`. `E279`'s decision 6 (`E279` SPEC `:152`) is superseded in its
  message by decision 3 here once this builds.
- **Related:** [[arcs/parts/checker-core-CK47]], [[arcs/checker-core-arc]],
  [[elements/specs/E278-stuck-case-own-neutral-unresolved-SPEC]],
  [[elements/specs/E279-refined-seats-fact-never-dropped-SPEC]],
  [[elements/specs/E277-dependent-seat-pure-seat-SPEC]],
  [[elements/specs/E293-data-types-universe-bounds-fields-SPEC]],
  [[elements/specs/E295-refusals-text-carries-no-control-SPEC]], [[working-discipline]].

## 6. SPEC audit, 2026-11-09

Verdict **PASS**, read against `80ac362f` and the prepared `E278` + `E279` build in a worktree whose
candidate holds `E279`'s two-cause `BIND` (it refuses `tools/test/samples/e279/r01.chiral` with that
text). No compiler was built, no suite or census was run. Probes ran on that candidate, each `bin/chirality
check` under `tools/contain/contain.sh -m 1024 -t 60`.

| check | finding | disposition |
|---|---|---|
| citation truth | `lib/typing/kernel.chiral` `:532-537`, `:668-674`, `:871-884`, `:893-898`, `:1054-1072`, `:1433-1460`; `lib/typing/diag.chiral:99-118`, `:442-443`, `:480`; `lib/module/loader.chiral:395-396`, `:423-424`, `:642-643`, `:687`, `:698`; `tools/test/arity.sh:548-549`, `:567`, `:571-572`; `tools/test/dep-seat.sh:36-45`, `:77-96`; the `E278` SPEC at `:80`, `:89-90`, `:387`, `:555`; the `E279` SPEC at `:152`, `:236-240`, `:293-294`, `:302-303`, `:375-376`, `:388`; `E293` SPEC `:53`, `:97-99`; `E300` SPEC `:226`; FD-195 and `CKJLIQ:291`, `:295`, `:337-341` each carry what the SPEC says | holds |
| citation truth | Liquid Types' lines were cited by their `.planning/` path, a tier violation | FIX: cited by pin, `CKJLIQ:291`, as `DMLPOPL99:223` is |
| citation truth | the walker has 12 arms (11 Term constructors with subterms and `_`; the sum at `lib/surface/syntax.chiral:22-39`); the `E279` form citation read `:290-300` | FIX: 12; `:293-299` |
| code-forces honesty | the data-form scan reproduces at 653 forms, 2,439 parameter and field types, 0 hits with the test applied per type; the scratch `dscan.py` on disk applies it to the whole form and prints 653 hits | holds, by the corrected scan |
| code-forces honesty | step 0 item 6 expected R1, R2, R5 and R11 `OK` and would have stopped the run: on the candidate each reads `load: type mismatch`, a body returning the binder typed `unresolved` (R1, R2, R11) or a use of the result (R5), the same route `E279`'s MK4 note names for `HB` | FIX: item 6 and §4's baseline carry the measured verdicts. No mutant's red set moves, since each mutant row compares against the arm's text |
| code-forces honesty | MK4 of Phase 77 was left for the first run. Under this element `HH` refuses at its signature, so R7 and R10 join the red set, and R6 holds `HB`, whose `MM` matched by coincidence | FIX: the predicted set, `R1 R2 R3 R4 R6 R7 R8 R9 R10 R11 A1 A2 A3 A4 A5 A7`, and the four judge edits, the header comment's wrapped `BIND` text included, which step 0 item 3's grep cannot find |
| plan sizing | step 1 is one build; every step touching `lib/` or `prog/` carries the build rule; anchors re-taken by text; the walker's parentheses balance (8 top forms) and both call-site edits close at 10 and 8, the anchors' 8 and 6 plus the new `case` | holds |
| gate soundness | the compile-time stop compared one reading of the promoted binary on its own source against one of the candidate on another, against a self-compile measured at 0.79 s to 0.80 s (`records/author-calls.md:117`), where one-sample noise reaches 10%; and it named `tools/test/contain.sh`, which does not exist | FIX: both binaries on one blob, five alternating runs each, medians compared within one session; `tools/contain/contain.sh` |
| gate soundness | R8's route claimed a beta step in a Pi slot; its beta step is in a data parameter's kind. No row admitted a Pi slot reached by a beta step that resolves, the positive twin of R1 | FIX: R8 relabelled; R13 added, `need-var` over `y`, measured `OK` on the candidate. No mutant reddens it, so its role is to keep the walk from over-refusing |
| gate soundness | M1 to M7 each name a needle that occurs once in step 1's text; M5's patch is named by reference to two pinned strings, each holding an apostrophe, so the front end quotes it in double quotes | holds |
| residue | `checker-core/CK60` and PRB-213 exist; no unminted `E#` is named | holds |

Prior art: FD-26 (DML) and FD-195's `CKJLIQ` pin cover Pi-slot well-formedness against the prefix
environment; no source is owed.

No FLAG. Next: build `E311` after `E278` and `E279` land.
