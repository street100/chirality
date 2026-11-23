---
element: E277
slug: dependent-seat-pure-seat
title: **A dependent seat is a pure seat**
design: arcs/parts/checker-core-CK41.md
status: audited
updated: 2026-11-08
---

# E277 SPEC: **A dependent seat is a pure seat**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/checker-core-CK41.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Read at `HEAD` `003b881e`. `lib/typing/kernel.chiral` and `lib/typing/diag.chiral` last
changed at `4171db0c`, so every `lib/` line the design cites still holds. Every `lib/` and
`tools/` line below was read by `git show HEAD:`, since the shared working tree's `lib/`
carries another lane's uncommitted edits. The probes in §2 ran `bin/chirality check` only, one
file at a time, on `HEAD`'s `bin/chirality-bin`, sha256 `17a6769dc042…`, over a `git archive`
of `bin`, `lib` and `prog` in
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/e277s/`
(sources and verdicts in its `p/`), under a watchdog at 600 MB. No program was run.

## 1. Deliverable

- **After this runs:** an application whose argument is no value, at a `1` or `w` seat whose
  codomain or seat row uses its binder, in an ambient that is not already pure, checks the
  argument a second time at `seat-none`, and an argument that fails there is refused with
  `load: effectful argument at a dependent seat (bind it with let first)`. t7 of the design
  is refused at check and no binary is produced; t7 with the length let-bound (c6) compiles
  and exits 49.
- **Chosen shape:** Shape D with test D2 (design §4, called at §5 as amended by the audit):
  the dependence read by syntax through `ub-at` (`lib/typing/kernel.chiral:1385-1412`), a
  case's scrutinee and arms included, the refusal a new arm `jg-dep-effectful`. Of the two
  ways the design left to this SPEC for turning the inner refusal into `jg-dep-effectful`,
  this SPEC takes the first: check at the ambient as today, then re-check at `seat-none`
  only when the seat is dependent, and report a failed re-check as the new arm (§2, row 1).
- **Non-goals:**
  - A pure argument whose fact `fold-atoms` drops (PRB-149, c7, c7b): `checker-core/CK43`,
    which builds after this element (design §5, composition).
  - `stuck` for a pure term: `checker-core/CK42` (PRB-148; a4, and w3v of §2 below).
  - The test by `conv` (D1): sound only after `CK42` (design §5, question 3).
  - Constructor fields under field dependence: `checker-core/CK17` (`E48`), design
    question 6.
  - A `let` binder's level escaping its body (PRB-146, c5): `E276`, which lands first.
  - `E84`'s site rewrites.

## 2. What the code forces

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `infer-app2`, `lib/typing/kernel.chiral:1074-1085`, the refusal's form (design §4 D, *The arm*) | two ways: check at the ambient then re-check at `seat-none`, or a distinct ambient the inner refusal reads | the ambient is read at exactly two places in the kernel, `seat-sub` and `seat-refusal` at `:1082-1083` (every other `amb` occurrence passes it on, or picks `seat-none` by `seat-at` `:601`). So an argument that checks at `amb` and fails at `seat-none` fails only by a membrane refusal, and reporting any failed re-check as `jg-dep-effectful` names the right cause. The second way needs an ambient `seat-refusal` can tell apart: `Value`'s `v-row` (`:35`) has no room for a marker, so it takes a sentinel entry label that `seat-sub`'s `row-vle` must also treat as empty, or a new `Value` arm that every `case` over `Value` (`conv-struct` `:773-803`, `quote-val`, `vrow-of` `:825-826`) must take | constrains: the first way, one call site |
| the cost of the re-check | "two `ub-at` calls at the same sites" (design §4 D costs) | under the first way, a chain of non-value arguments at dependent seats, `(k (k … (k 0)))` (P1's chain, written `(k (k … (k 0 tok) … tok) tok)` since 2026-11-08, §4), re-checks each level. With the ambient test the re-check runs at `seat-none`, where the test stops it, so the cost is linear in a pure ambient and quadratic in an effectful one. Without the ambient test both checks recurse and the cost is 2^depth. The test is load-bearing, not a shortcut | constrains: the test kept, its own mutant MK8 and a cost row P1 (§4) |
| the ambient test, `tools/test/membrane.sh:158-161` | "the ambient is not already `seat-none`" | Phase 36 counts `(seat-sub ` call sites under `lib/` and wants exactly 1. The test is written `(row-vle lvl amb seat-none)` (`row-vle` `:831-839`, the order `seat-sub` itself calls at `:598`): the ambient below the empty row. Phase 36's M2 needle is `seat-at`'s line `:601` and M4's is `(case (infer sig c seat-none ty)`; this change writes neither text | constrains |
| the cheap tests before the walk | nothing said | `or` and `and` are ordinary strict defs (`lib/prelude/prelude.chiral:169`, `:172`), so `(or a b)` evaluates both. The value, quantity and ambient tests are nested `case`s, and the two `ub-at` walks run only in the last arm | constrains |
| the value predicate, design §4 D, *Value* | a variable, a literal, a lambda, a global or an extern name | `Term`'s 17 arms (`lib/surface/syntax.chiral:22-39`): `t-var`, `t-lit-i`, `t-lit-s`, `t-lam`, `t-global`, `t-prim` are values; every other arm, `t-ann` and `t-con` included, is checked. A type-former argument (`t-pi`, `t-tcon`, `t-refine`, `t-row`) is pure and passes the re-check | agrees |
| the dependence walk, `ub-at` `:1385-1412` over a closure body | `(ub-at 1 0 body)` on the codomain closure's body and the seat row's | `Clos` is `(clos env body)` (`:37`), `body` a `Term` with the binder at index 0, and `VSeat` holds the row as a `Clos` (`:39`), read by `vseat-row` (`:824`). A later domain is inside the codomain body (`ub-at`'s `t-pi` arm walks `d` at `:1389`), so "later domains" need no third call. `ub-at`'s `t-pi` line is `tools/test/effect-row.sh:149`'s MI needle, so the walk is called, never edited | agrees |
| the seat row, audit (c) | the row half needs a witness at a `1` or `w` seat outside a case, or a mutant dropping it reddens nothing | a `=>` arrow's row sits on its innermost Pi and every outer Pi gets the empty row (`build-pis`, `lib/surface/surface.chiral:145-150`; the loader's hand-built fixed types follow it, `lib/module/loader.chiral:485-489`, `:548-551`), so the row half reads the last binder. A `1` or `w` binder reaches a row only inside a `Region`-typed term over it, since `Region` and `Row` binders are pinned to `0` (`:1044-1051`) and an entry's argument checks at `Region` (`:964-970`). Probed: w1, an argument whose text survives evaluation into the row, `(st (rof r b))`, is refused today as `jg-row-exceeds`, since the ambient's row can hold no effectful text. w2, a `let` in the row, `(st (let (x b) r))`, checks today and D2 refuses it: the only witness outside a case, and it witnesses D2's syntactic over-reach (design §4 D costs), since evaluation drops `b`. w3, a case in the row over the binder at a region read, checks today: `stuck` (`:575`, `:707-708`) is `n-var 0`, the caller's first region `s`, so `seat-sub` admits an extern whose row names `s2` under the ambient `(st s)` | constrains: R11 (w2) and R12 (w3), mutant MK6 |
| R10, design §6's d2 | `run2`'s body `(eat (rd t) (h (rd t)))` | `eat`'s own `w n` seat is dependent and is checked first, so d2 refuses at `eat`, and the closure parameter's seat is never the site. R10 replaces `eat` with a `case` on the token, so `h`'s seat is the only site (probe r10, `OK` today) | constrains |
| C1's twelve probes | each admitted today, as b1 to b3 | eleven check `OK` today. `bbuf-fill-from`'s probe needs a `Bbuf s n` at the read's text, and only another dependent seat builds one, so its buffer is built at 4 and it refuses today as `type mismatch` at the buffer argument. After the change it refuses at the `n` seat, checked first | constrains: C09 pinned to the new message, like R2 |
| `Judg`, `lib/typing/diag.chiral:99-116`, renderer `:434-483` | the arm and its message, 2 lines; "the SPEC re-takes the count after `CK40`'s arm" | the renderer is the one exhaustive `case` over `Judg` (`:434-483`). Phase 24 counts the arms and wants 46 (`tools/test/arity.sh:548-549`), and its M7 mutant patches `:116`'s text verbatim and wants 47 (`:566-575`). `E276` adds `jg-let-escapes` and `jg-esc-dangling` on one new line after `:103` and two renderer lines after `:447`, and moves both counts to 48 and 49 (`E276-lets-inferred-type-does-not-SPEC.md` §2 and step 1). So the arm goes on a new line after `jg-row-exceeds`'s line `:113`, `:116` stays as it is, and `arity.sh` is a third file of this build, which the design did not name | constrains |
| `subsume`'s route, `:1145-1169` | the re-check reaches the nested application | an argument that is an application is checked by `check` (`:1130`), `check-body`'s `t-app` arm (`:1148`), `subsume` (`:1160`), `infer-app` (`:1069`), `infer-app2`. A constructor argument goes through `check-con` with `(seat-at q amb)` for each field (`:1297-1308`), so at `seat-none` an effectful field refuses inside it (R7) | agrees |
| the census, design §6's C1 "the count pinned" | a census of dependent seats | `records/author-calls.md:546` rules every gate native. `lib/surface/sexp.chiral` holds `read-all-str` (`:272-274`), pure, importing `prelude/list` alone, so the judge reads the census itself without `typing/kernel` in its closure. The file list is `git ls-files lib prog`, as `tools/test/shape-census.sh:194` reads it, so another lane's untracked files never count. Re-run at `HEAD` with the row counted as a use: 12 seats, all `w`, the twelve of design §2 | constrains: row C0 and its in-judge mutant |
| the phase number, `tools/test/run-tests.sh:356` | none | "a gate takes the first number that collides with nothing". Registered at `HEAD`: 61 the highest; the working tree adds `run_phase 46`, uncommitted. Claimed in `docs/elements/specs/`: 62 to 71 (as `E275` §2 lists), 72 (`E275`), 73 (`E276`). `git grep` finds no claim on 74 | constrains: Phase 74 |
| the build's sources | nothing said | as `E275` §2 measured: the judge imports `runtime/proc` and `evidence/gate-judge`, which carry foreign uncommitted edits, and four suite scripts read `git show "$BASE_REV:…"` | constrains: every build and suite run in a `git worktree` of `HEAD` (§3 step 0) |
| `E275`, `E276`, `CK43`, all on `kernel.chiral` | serial builds (design §5, composition) | `E275` adds four declares after `:562` and about 36 lines after `:1644`. `E276` moves the kernel's lines past `:543` by 6, past `:1110` by 11, past `:1447` by 35 and past `:1455` by 42, adds two `Judg` arms, moves `diag.chiral`'s lines past `:103` by 1 and past `:447` by 3, and edits `arity.sh`'s two counts. Neither edits `infer-app2` or `ub-at`'s text; `E276`'s new `ensure-escapes` calls `ub-at` unchanged. Every target here is re-taken by its text at step 0. `CK43` builds after this element and re-takes this element's lines | agrees, in series |

**Probes, this run.** Each one `bin/chirality check` on the binary above. `rd` is the process
read of design §2 (`heap-allocated` against `t`), refined `(>= 0)` or `(>= 1)`.

| # | probe | result |
|---|---|---|
| w1 | `rof : (-> (0 r Region) (w b I64) Region)`, `f : (=> (row (st (rof r b))) (0 r Region) (w b I64) I64)`, then `(f s (rd t))` in a bare `=>` def holding `s` | `load: effectful application outside the ambient row` |
| w2 | `f : (=> (row (st (let (x b) r))) (0 r Region) (w b I64) I64)`, then `(f s (rd t))` there | `OK` |
| w2c | w2 at `(f s t)` | `OK` |
| w3 | `f : (=> (row (st (case b (true r1) (false r2)))) (0 r1 Region) (0 r2 Region) (w b Bool) I64)`, then `(f s s2 (=i (buf-get s I64 1 cell 0) 0))` in a def at `(row (st s))` | `OK` |
| w3c | w3 at `false` | `load: effectful application outside the ambient row` |
| w3v | w3 at a bound `w b Bool` passed bare | `OK`: the pure form, `CK42`'s (§5) |
| r1 | t7 of the design, verbatim | `OK`, as the design measured it to compile and exit 65 |
| r10 | R10's source below | `OK` |
| c01 to c12 | C1's twelve sources below | eleven `OK`; c09 `load: type mismatch` |
| a2, a4 | A2's and A4's sources below | `OK` |
| p1 | P1's source below, 40 deep | `OK` (⚑ 2026-11-08: measured on the refined chain P1 then was; the `Tok` chain that replaced it reads `OK` on the same binary, `E279`'s SPEC audit) |
| k2 | §3's kernel block verbatim, `jg-esc-binders` in place of the new arm, in a root importing `typing/kernel`; then each kernel-side mutant replacement of §4 applied to it | `OK`, and `OK` under each of MK1, MK2, MK3, MK6, MK7, MK8 |
| k1c | a copy of the block with `(clos-uses0 q)` for `(clos-uses0 cod)` | `load: type mismatch` |

**Constraints carried into §3:** the first way; the ambient test kept and written through
`row-vle`; nested cases before the walk; `ub-at` called and not edited; the arm on its own
line after `:113`; `arity.sh`'s two counts; R10 and C09 as measured; R11 and R12 for the row
half; the census native; the worktree; Phase 74.

**Refusals:** none. The code admits Shape D with D2 as the design states it.

### Prior art

Pinned, as the design cites them: DML's pure index sort and singleton types
(`DMLPOPL99:223`, `:228`, FD-26) and Low\*'s ghost buffer length (`BLDFSMBUF:197`, `:200`,
FD-160) keep an effectful read out of a type by construction, which is Shape D's rule; the
value restriction admits abstraction over values alone (`FDEGTLDI:309`, FD-158), the value
predicate's precedent. Queries re-run over `records/findings.md` at `HEAD`: `noccurn`,
`hasLooseBVar`, `non-dependent`, `nondependent`, `A-normal`, `dependent arrow` return 0;
`loose b` returns 2 and `let-bind` 1, none on an arrow's dependence or an effectful argument.
Still unpinned and owed to the one `research` run design §5 and §7 name: F\*'s rule for an
effectful argument to a dependent arrow, Liquid Haskell's A-normalization, Lean 4's
`(← e)` lifting, Idris 2 and Agda's `do`, and Coq's `noccurn` and Lean 4's
`Expr.hasLooseBVar` as the published syntactic dependence test.

## 3. Change plan (ordered, commit-sized)

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]] (`docs/definitions/working-discipline.md:15-72`): build-new, test,
> promote, generations from the same blob until two consecutive agree, a non-empty check
> before every `cmp`, `(ulimit -s unlimited; …)` on every build, a stop at `C4`. Step 1
> touches no emission, so the first agreement should be `C1 == C2`; a `C2 == C3` agreement is
> correct and is reported with sizes and the first differing char. Promote only on a green
> gate.

**Where the build happens.** As `E275` §3: never in the shared working tree. Step 0 makes a
detached worktree of `HEAD` in the session scratchpad, `W`:

```
git -C /workspace/chirality worktree add --detach "$W" HEAD
```

Every edit, generation, gate run and suite run of step 1 happens under `W`. The landed commit
is built from `W`'s blobs through a scratch index on HEAD's tree and moves master by
`update-ref` (step 1, *Land*). `git worktree remove "$W"` follows the commit.

**The check census**, used at step 1. Every root holding `^(def compile-main` under `lib/`,
`prog/` and `tools/test/samples/` of `W`, less symlinks, through `bin/chirality check` under
the base binary; a root's record is its exit and first diagnostic line. Every root is
re-checked under the candidate (`CHIRALITY_COMPILE`), since the rule can refuse a root that
checks today. Predicted movers: none outside `tools/test/samples/e277/` (design §2's census:
no effectful non-value at any dependent seat in `lib/`, `prog/` or `tools/test/`). Any other
mover stops the build and is reported with its first diagnostic.

### Step 0: the preconditions, the worktree, the baseline
- **Target:** none in the tree.
- **Check:**
  - `E275` and `E276` have landed, in that order (`git log` names each one's step 1 commit).
    If either has not, stop and report: the three build in series on `kernel.chiral`.
  - `git -C /workspace/chirality status --short --` over `bin/chirality-bin`,
    `prog/gate-dep-seat.chiral`, `tools/test/dep-seat.sh` and `tools/test/samples/e277`
    prints nothing: a binary cannot take two lanes' changes, and the three new paths must not
    exist. Another lane's uncommitted edit in a text file this element commits
    (`lib/typing/kernel.chiral`, `lib/typing/diag.chiral`, `tools/test/arity.sh`,
    `tools/test/run-tests.sh`, `records/census-readings.md`) does not stop the build; the
    land commits around it (step 1, *Land*), as `E276`'s does. At `a0a5b0ef` that is
    `tools/test/run-tests.sh`, which carries `run_phase 46` for the untracked
    `peel-index.sh`, and `records/lenses/problems.md`, which step 2 edits. Record each such
    path.
  - Phase 74 is still free: no `run_phase 74` at `HEAD` and none claimed in
    `docs/elements/specs/`. If taken, use the next number that collides with nothing and say
    so.
  - No def of `dep-val?`, `clos-uses0`, `dep-seat?`, `dep-pure` or `jg-dep-effectful` under
    `lib/`, `prog/` or `tools/` (`git grep`).
  - **Re-take the targets by text.** Each line below matches exactly once in `W`'s file
    (`grep -nxF` for a line quoted whole, since `grep -nF '(def infer-app'` also matches
    `(def infer-app2` at `:1074`; `grep -nF` for a line named by what it holds), and its
    number is recorded beside the `HEAD` number here; a line that
    matches other than once stops the build and is reported. `kernel.chiral`:
    `(def infer-app` (`:1069`; the block goes on the line before the comment
    `; application: f must infer to a Pi; check the arg against the domain; usage is`, `:1064`);
    `          ((ck-ok au)` inside `infer-app2` (`:1080`);
    `                (true (tc-ok (clos-apply cod av) (uadd fu (uscale q au)))))))))` (`:1084`);
    `(def ub-at` (`:1385`);
    `      ((t-pi q s d c)     (or (ub-at b depth d) (or (ub-at b (+ depth 1) (seat-row s)) (ub-at b (+ depth 1) c))))` (`:1389`);
    `      ((t-case sc arms df) (or (ub-at b depth sc) (or (ub-arms b depth arms) (ub-mb b depth df))))` (`:1396`).
    At `HEAD` plus `E275` and `E276` these should read `:1079`, `:1074`, `:1090`, `:1094`,
    `:1406`, `:1410`, `:1417` (`E276`'s +6 after `:543` and +11 after `:1110`, `E275`'s +4
    after `:562`); a different reading is reported, not a stop, as long as each matches once.
    `diag.chiral`:
    `  (jg-top-misses-region)  (jg-row-exceeds)       (jg-kind-not-erased (kind Str))` (`:113`);
    `        ((jg-row-exceeds)       "effectful application outside the ambient row")` (`:475`).
    After `E276`'s three diag lines these should read `:114` and `:478`.
    `arity.sh`: the line holding `if [ "$narm" = "` (`:548`) and the one holding
    `[ "$m7a" = "` (`:571`); record the two counts they want (48 and 49 after `E276`; more
    if `E270`, `E271` or `E262` landed an arm).
  - `ub-at`'s `t-var` arm still answers on indices at or above `depth` only
    (`(case (<=i depth i) (true (<i i (+ depth b))) (false false))`, `:1388`): the walk is
    called at depth 0 on a closure body, where no index sits below 0 (design §7 (e)). If a
    landed element changed the arm, the build reports its text before going on.
  - Make `W` (above). In `W`, write §4's twenty-nine sources under `tools/test/samples/e277/`
    and check each on the base binary: R1, R3 to R12, C01 to C08, C10 to C12, A1 to A4 and
    P1 `OK`; R2 and C09 `load: type mismatch`. A different verdict stops the build. Nothing is run.
    R2's raw compile on the base binary, `"$0" <"$1" >"$2"`, leaves `<out>` at 0 bytes, the
    reading R1's no-binary assertion leans on; if it does not, the assertion becomes "exit 1
    and no `chmod`", and the build says so.
  - Run the check census under the base binary and keep its records and its wall clock.
  - Save the `gate-check` baseline in `W` at the base commit, and record `$BASE`, the commit
    `W` was made at.
- **Size:** 0 lines.

### Step 1: the rule, the arm, the counts, Phase 74
- **Targets and change:**
  - `lib/typing/kernel.chiral`, before the comment line re-taken at step 0 (`:1064` at
    `HEAD`), so `infer-app2`'s own comment stays above `infer-app`. Typed defs, so no declare
    is needed: every name they use is declared or defined above them (`check` `:459`,
    `ub-at` `:532`, `row-vle` `:456`, `vseat-row` `:455`, `seat-none` `:596`, `qeq` `:603`):
    ```
    ; E277 (checker-core/CK41): a dependent seat is a pure seat. An argument whose text
    ; can reach a type is checked at seat-none as well: at a 1 or w seat, in an ambient
    ; that is not already pure, when the argument is no value and the rest of the arrow,
    ; its codomain or its seat row, uses the binder. ub-at reads the use by syntax, a
    ; case's scrutinee and arms included. The ambient is read only by seat-sub and
    ; seat-refusal, so a re-check that fails at seat-none fails by an effect.
    (def dep-val? (-> Term Bool)
      (lam (t)
        (case t
          ((t-var i) true) ((t-lit-i v) true) ((t-lit-s v) true)
          ((t-lam b) true) ((t-global n) true) ((t-prim n) true)
          (_ false))))
    (def clos-uses0 (-> Clos Bool) (lam (k) (case k ((clos env body) (ub-at 1 0 body)))))
    (def dep-seat? (-> I64 Qty Value VSeat Clos Term Bool)
      (lam (lvl q amb s cod a)
        (case (dep-val? a)
          (true false)
          (false (case (qeq q (q0))
            (true false)
            (false (case (row-vle lvl amb seat-none)
              (true false)
              (false (or (clos-uses0 cod) (clos-uses0 (vseat-row s)))))))))))
    (def dep-pure (-> Sig Ctx Value Qty VSeat Clos Term Value CkR)
      (lam (sig c amb q s cod a dom)
        (case (dep-seat? (ctx-len c) q amb s cod a)
          (false (ck-ok nil))
          (true (case (check sig c seat-none a dom)
                  ((ck-err m) (ck-err (r-judged (subj-none) (jg-dep-effectful))))
                  ((ck-ok u) (ck-ok u)))))))

    ```
  - `lib/typing/kernel.chiral`, `infer-app2`'s `((ck-ok au)` arm (`:1080-1084`), edited in
    place. The arm becomes:
    ```
              ((ck-ok au)
                (case (dep-pure sig c amb q s cod a dom)
                  ((ck-err m) (tc-err m))
                  ((ck-ok du)
                    (let (av (eval-term (env-of c) a))
                      (case (seat-sub (ctx-len c) (clos-apply (vseat-row s) av) amb)
                        (false (tc-err (r-judged (subj-none) (seat-refusal amb))))
                        (true (tc-ok (clos-apply cod av) (uadd fu (uscale q au)))))))))))
    ```
    with `infer-app2`'s last line, `(_ (tc-err (r-judged (subj-none) (jg-apply-nonfn)))))))`,
    unchanged. The usage stays the first check's `au`; the re-check's `du` is dropped.
    `(seat-sub ` keeps one call site (Phase 36).
  - `lib/typing/diag.chiral`, a new line after `jg-row-exceeds`'s line (`:113`):
    `  (jg-dep-effectful)`; and after the renderer's `jg-row-exceeds` line (`:475`, one lower
    once the first line is in, `:479` after `E276`):
    `        ((jg-dep-effectful)     "effectful argument at a dependent seat (bind it with let first)")`.
    `:116`'s text is untouched (Phase 24's M7 needle).
  - `tools/test/arity.sh:548-549`: the count step 0 read rises by one (49 after `E276`), in
    both the test and the `bad` line, and the `ok` text appends `; E277 added jg-dep-effectful`.
    `:570-575`: M7's wanted count rises by one (50 after `E276`), with the same note in its
    `ok` text.
  - Phase 74: `prog/gate-dep-seat.chiral`, new, a raw entry module on
    `lib/evidence/gate-judge.chiral` and `lib/surface/sexp.chiral`, its entry
    `gate-dep-seat-main`, its header listing §4's rows, the census's twelve seats and the
    mutants; `tools/test/dep-seat.sh`, new, its front end, its `mutant` editing
    `typing/kernel.chiral` with the `edit` of `tools/test/linear-record.sh:48-57`; §4's
    twenty-nine sources under `tools/test/samples/e277/`. `tools/test/run-tests.sh` gains,
    after the last phase line,
    `run_phase 74 "a dependent seat is a pure seat (E277)" dep-seat.sh`.
- **This is the one build step, and every piece rides in it.** Phase 24's count moves with
  the arm, and Phase 74's R rows are `OK` before the rule, so a split leaves the suite red
  between two commits.
- **Build, in `W`:** C1 from `W`'s `bin/chirality-bin` over
  `chirality_blob_file "lib:prog" prog/compiler.prog`, C2 from C1, each under
  `(ulimit -s unlimited; …)`, `[ -s ]` before every `cmp`; C3 and C4 only if needed, then stop.
  Record the wall clock of base-builds-C1 and of C1-builds-C2: both compile the same blob, so
  the difference is this rule's cost on the self-host check (design §5, question 3).
- **Check, with `CHIRALITY_COMPILE` naming the agreeing generation:** Phase 74 green, every
  row `ok`, M0's red set empty and MK1 to MK8's pinned (§4). Phase 24 green at the new
  counts. The full suite matches step 0's baseline plus Phase 74. The check census moves
  nothing outside `tools/test/samples/e277/`; its wall clock beside step 0's.
  `tools/test/registration.sh` green with `dep-seat.sh` dispatched; if its reach census
  moved, record it with `--record` (`registration.sh:31-33`).
- **Promote, in `W`:** the agreeing generation to `W/bin/chirality-bin`; Phase 74, Phase 24
  and the suite again with no `CHIRALITY_COMPILE`, green.
- **Land, in the shared tree,** by `E276`'s land (PRB-150, `records/lenses/problems.md:2093`).
  HEAD has moved under commits in this tree, so the land reads HEAD once, tests that reading,
  and checks the commit after making it. Another lane may hold an uncommitted edit in a file
  this commit takes, so the commit is built through a scratch index from HEAD's tree and this
  element's blobs, never from the shared working tree, and never through the shared index,
  which may hold another lane's staged entries that a plain `git commit` would sweep in. `G`
  is `git -C /workspace/chirality`; `T` is a fresh scratch directory; `L` is the list
  `lib/typing/kernel.chiral`, `lib/typing/diag.chiral`, `bin/chirality-bin`,
  `prog/gate-dep-seat.chiral`, `tools/test/dep-seat.sh`, every file under
  `tools/test/samples/e277/`, `tools/test/arity.sh`, `tools/test/run-tests.sh`, and
  `records/census-readings.md` if `--record` wrote it.
  1. `H=$($G rev-parse HEAD)`. `$G symbolic-ref -q HEAD` prints `refs/heads/master`, and
     `$G merge-base --is-ancestor "$BASE" "$H"` holds. A detached HEAD, or an `$H` that does
     not descend from `$BASE`, stops the land: report both shas, keep `W`, commit nothing.
  2. `$G diff --quiet "$BASE" "$H" -- lib prog bin tools/test records/census-readings.md`
     holds, else the build is stale: remake `W` at `$H` and redo step 0 and step 1. Holding,
     `W`'s copy of every path in `L` is `$H`'s version plus this element's change.
  3. For each path `F` in `L`: `$G diff --cached --quiet "$H" -- F` holds (nobody has staged
     it), and the shared tree's copy is one of: equal to `$H`'s (`$G diff --quiet "$H" -- F`),
     absent for a new path, or a text file carrying another lane's unstaged edit. A staged
     entry, a new path that already exists, or a foreign edit to `bin/chirality-bin` stops
     the land: report the path, commit nothing.
  4. Build the commit. Each blob is `b=$($G hash-object -w "$W/F")`; each mode is the one
     `$G ls-tree "$H" -- F` prints, `100755` for `tools/test/dep-seat.sh` and `100644` for
     the other new paths.
     ```
     export GIT_INDEX_FILE="$T/index"
     $G read-tree "$H"
     $G update-index --add --cacheinfo "<mode>,<b>,<F>"     # once per F in L
     tree=$($G write-tree)
     unset GIT_INDEX_FILE
     c=$($G commit-tree "$tree" -p "$H" -F "$T/msg")
     ```
     For each path check 3 found carrying a foreign edit, `$G diff "$H" "$c" -- F >"$T/F.patch"`
     and `$G apply --check "$T/F.patch"` against the shared tree; a patch that does not apply
     stops the land with nothing moved: report the path and its hunks.
  5. `$G update-ref -m "E277" refs/heads/master "$c" "$H"`. The old-value argument refuses
     the move if master is no longer `$H`; a refusal is reported with both shas and nothing
     else is written.
  6. Bring the shared tree to the commit, path by path, touching nothing outside `L`: the
     shared index takes `$G update-index --add --cacheinfo "<mode>,<b>,<F>"` for each `F`;
     a path that was clean or absent takes `W`'s copy; a path with a foreign edit takes
     `$G apply "$T/F.patch"`, so the other lane's edit stays and now sits on this element's
     change, and its own later commit carries both.
  7. `$G rev-parse HEAD^` is `$H`, `$G rev-parse refs/heads/master` is `$G rev-parse HEAD`,
     `$G diff --quiet HEAD -- <the paths that were clean or absent>` holds, and for each path
     with a foreign edit `$G diff HEAD -- F` shows only that lane's hunks. Any failure is
     reported with the commit's sha and master's; keep `W`, write nothing more.

  Then `git worktree remove "$W"`.
- **Size:** M. Compiler source about 35 lines over 2 files: `kernel.chiral` 29 lines of block
  and a blank, and the `infer-app2` arm grown from 5 lines to 8, 33 net (audit probe k3);
  `diag.chiral` 2. `arity.sh` 4 lines edited.
  The gate about 380 lines of judge (about 90 of them the census), 130 of front end and 330
  over twenty-nine sources; one line of `run-tests.sh`. One commit. Commit 1.

### Step 2: the tree reads the change
- **Target:** `docs/elements/ledger.md:530`, `E277` to `built`, Phase 74 named, its check
  rewritten to §4's rows, census and mutants with the red sets as measured; the roster row
  `checker-core/CK41` (`docs/arcs/checker-core-arc.md:659`) to `built`;
  `docs/definitions/status-ledger.md:202`, the membrane row, naming the dependent-seat rule
  beside E171's; PRB-147's owner line (`records/lenses/problems.md`, the `owner:` line under
  `:2054`) edited in place, no line added: closed by `E277` for every effectful argument,
  the pure forms owned by `CK42` and `CK43`; a row appended at the end of
  `records/checker-core.md` with the generations' sizes, the two build wall clocks, the check
  census's counts and wall clocks, and the nine red sets.
- **Land:** step 1's land over these five files as `L`, commit 1 in place of `$BASE`, with
  check 2 dropped and check 4's blobs built from `$H`'s versions: each file is
  `$G show "$H:F"` with this step's edit made to it in `T` (an append at the end of
  `records/checker-core.md`, the in-place lines elsewhere), hashed from `T`. Another lane's
  uncommitted edit in one of the five (at `a0a5b0ef`, `records/lenses/problems.md`) is
  admitted by check 3, carried by check 4's patch, and confirmed by check 7 as that lane's
  hunks alone.
- **Size:** S, docs only. Commit 2.

**Totals:** three steps, two commits, one promotion. Compiler source about 35 lines over 2
files, against design §6's 2 files and about 16; the difference is comments, the nested
cases strictness forces, and the arm grown by the re-check. The gate about 840 lines against
§6's 160 to 210; the difference is the front end, the native census, twelve C sources and
three rows the design did not list (R11, R12, P1).

## 4. Conformance gate

- **Baseline:** the `gate-check` baseline saved in `W` at step 0. Phase 74 absent;
  `tools/test/dep-seat.sh`, `prog/gate-dep-seat.chiral` and `tools/test/samples/e277/`
  absent. On the base binary every R row but R2, and every C row but C09, checks `OK`.
- **Expected:** Phase 74 green on one line, every row `ok`, M0 empty, each mutant's red set as
  pinned. Phase 24 green at the counts step 1 wrote. Every other phase as the baseline.
- **Named phase:** 74, `run_phase 74 "a dependent seat is a pure seat (E277)" dep-seat.sh`.
- **Form:** every verdict is a row of `prog/gate-dep-seat.chiral`, built by `judge_build`
  with the promoted binary and run as the front end's last command
  (`records/author-calls.md:545`, `:546`). Its import closure holds `evidence/gate-judge`,
  `runtime/proc`, `surface/sexp` and the prelude, and neither `typing/kernel` nor
  `typing/diag`. The front end resolves each source into a blob over `lib:prog` with no
  `compile-main` appended, since each source holds its own; lists the census's files as
  `git -C "$REPO" ls-files lib prog | grep -E '\.(chiral|port|prog)$'`; builds the eight
  mutant compilers serially; and hands the judge `cc`, `tmp`, `fx <row> <blob>`,
  `src <path>` and `mut` lines. No source imports `typing/kernel`, so one blob serves every
  compiler.
- **Nothing an R or C row builds is ever run.** The judge compiles every row with every
  compiler as a child, `/bin/sh -c '"$0" <"$1" >"$2"' <cc> <blob> <out>`, with no `chmod`,
  reads exit and stderr, and removes `<out>`. Exactly one ELF is run: A1's, built by `cc`,
  through `gj-run` at a 20 s deadline, after a separate `chmod +x` keyed to the row id `A1`
  and to `cc`, never to "the compile succeeded". R1 under `cc` additionally asserts `<out>`
  holds 0 bytes before it is removed. Each compile runs under a 60 s deadline; P1 under MK8
  is the one compile expected to reach it.
- **Rows.** `M` below is the new message,
  `load: effectful argument at a dependent seat (bind it with let first)`. Every source opens
  with a one-line `; E277 <row>: …` comment. `Z` is
  `(def compile-main (=> I64 I64) (lam (n) 0))`, appended to every source that holds no
  `compile-main` of its own, so a refused def is off the entry's reach.

**R1**, `r01_t7.chiral`: design t7, verbatim after its comment line:

```
(import "prelude/prelude")
(import "memory/seal")
(import "memory/buf")
(import "ports/process")
(def lo (refine I64 (>= 0) (< 576460752303423488)) 1)
(def hi (refine I64 (>= 0) (< 576460752303423488)) 4000)
; an effectful length: 1 while the heap is under t, 4000 once it has grown
(def rd (=> I64 (refine I64 (>= 0) (< 576460752303423488)))
  (lam (t) (case (<i (heap-allocated unit) t) (true lo) (false hi))))
(declare wr (=> (row (st s)) (0 s Region) (w n I64) (Bbuf s n) I64 Unit))
(def wr (lam (s n bb i)
  (case (<i i 0) (true unit)
    (false (case (<i i n)
      (false unit)
      (true (case (bbuf-put s n bb i 65) ((unit) (wr s n bb (+ i 1))))))))))
; exit = the victim's first byte: 49 ('1') if untouched, 65 ('A') if overwritten
(def compile-main (=> I64 I64) (lam (x)
  (let (t (+ (heap-allocated unit) 1))
  (seal I64 (row top) (lam (s u)
    (let (bb (bbuf-new s (rd t) 0))
    (let (victim (str->bytes (i64->str (+ x 123456788))))
    (case (wr s (rd t) bb 0) ((unit) (bget victim 0))))))))))
```

The block's lines 1 to 15 (imports to `wr`; lines 2 to 16 of `r01_t7.chiral`, after its comment line) are `HP`. `HD` is the C rows' header: `HP`'s four imports, then `lo`,
`hi` and `rd` as in `HP` with `(>= 1)` for `(>= 0)` in all three refinements, so a `grow` at
size 1 takes the read.

| row | source | route | verdict under `cc` |
|---|---|---|---|
| R1 | above | t7: `bbuf-new` at `(rd t)` in a seal block | refused, stderr holds `M`, exit 1, no binary |
| R2 | `HP`; `(def f (=> I64 I64) (lam (x) (let (t (+ (heap-allocated unit) 1)) (seal I64 (row top) (lam (s u) (let (n (rd t)) (let (bb (bbuf-new s n 0)) (case (wr s (rd t) bb 0) ((unit) 0)))))))))`; `Z` | the consumer seat alone (m4a) | `M` (today `type mismatch`) |
| R3 | S-c1 below | a region-cell read under a pure `clamp` (c1) | `M` |
| R4 | S-c2 below | `bbuf-grow` at `(rd2 t)` (c2) | `M` |
| R5 | S-c3 below; `Z` | a `1` seat: `stamp` at `(mint unit)` (c3) | `M` |
| R6 | S-c4 below; `Z` | three reads, one type (c4), refused at `two`'s seat | `M` |
| R7 | S-a5 below; `Z` | `(box (rd t))` at a seat typed by a case over the binder (a5) | `M` |
| R8 | S-m4b below; `Z` | `with-bbuf`'s `n`, named only in its block's domain (m4b) | `M` |
| R9 | S-d1 below; `Z` | `bbuf-new` partially applied, let-bound, applied at a region read (d1) | `M` |
| R10 | `(import "prelude/prelude")`, `(import "ports/process")`, `(data Tok ((n I64)) (tok))`, `(def rd (=> I64 I64) (lam (t) (heap-allocated unit)))`, `(extern mk (=> (w n I64) (Tok n)))`, `(def run2 (=> (w t I64) (w h (=> (w n I64) (Tok n))) I64) (lam (t h) (case (h (rd t)) ((tok) 0))))`, `(def f (=> I64 I64) (lam (t) (run2 t (lam (n) (mk n)))))`; `Z` | a closure parameter's own dependent seat, the only site (§2) | `M` |
| R11 | `(import "prelude/prelude")`, `(import "ports/process")`, `HP`'s `lo`, `hi`, `rd`, `(extern f (=> (row (st (let (x b) r))) (0 r Region) (w b I64) I64))`, `(def g (=> (0 s Region) (w t I64) I64) (lam (s t) (f s (rd t))))`; `Z` | the row half outside a case, a binder evaluation drops (w2) | `M` |
| R12 | `(import "prelude/prelude")`, `(import "memory/buf")`, `(extern f (=> (row (st (case b (true r1) (false r2)))) (0 r1 Region) (0 r2 Region) (w b Bool) I64))`, `(def g (=> (row (st s)) (0 s Region) (0 s2 Region) (w cell (Buf s I64 1)) I64) (lam (s s2 cell) (f s s2 (=i (buf-get s I64 1 cell 0) 0))))`; `Z` | the row half through a case: an effect on `s2` admitted under `(st s)` today (w3) | `M` |
| C01 to C12 | `HD`; one def from the table below; `Z` | each dependent seat the census finds | `M` |
| A1 | S-c6 below | t7 with the length let-bound | compiles; its ELF, built by `cc`, exits 49 |
| A2 | `HB` below, then S-t8's `fill` declare and def; `Z` | a pure non-value, `(+ c 1)`, at `fill`'s dependent `w c` seat | compiles |
| A3 | `HB`, then S-t8; `Z` | an effectful argument at `seal-bld2`'s seat, which its arrow never names | compiles |
| A4 | `(import "prelude/prelude")`, `(import "ports/process")`, `(import "ports/stdio")`, `(def rd (=> I64 I64) (lam (t) (heap-allocated unit)))`, `(def f (=> I64 Unit) (lam (t) (put (i64->str (rd t)))))`; `Z` | a nested effectful call at a non-dependent seat | compiles |
| P1 | `(import "prelude/prelude")`, `(data Tok ((n I64)) (tok))`, `(extern k (-> (w n I64) (Tok n) I64))`, `(def f (-> I64 I64) (lam (x) E))`, `(def g (=> I64 I64) (lam (x) E))`; `Z`; `E` is `k` applied 40 times, `(k (k … (k 0 tok) … tok) tok)` | the re-check's cost on a chain of non-value arguments at dependent seats, pure and effectful ambient | compiles inside the 60 s deadline. ⚑ 2026-11-08, `E279`'s SPEC audit: P1 was `(extern k (-> (w n I64) (refine I64 (>= n))))` with `E` `(k (k … (k 0)))`. Under `E279` (`checker-core/CK43`) a refinement whose operand is an application reads `unresolved`, so that chain refuses as `type mismatch` at depth 3 under `cc` and every mutant, and MK8 would lose its one witness. `n`'s seat stays dependent through `(Tok n)`, no refinement folds, and the cost shape is P1's: 40 deep it checks `OK` on today's binary, as the refined chain did; `E279` changes no verdict on it; under MK8 each level re-checks its argument at `seat-none`, so `f`'s chain still runs 2^40 checks. `E279` edits none of this element's files |
| C0 | the judge's census over the `src` files | every `1` or `w` binder named later in its arrow, the row included, of a top-level `extern`, `declare`, or four-item `def` whose type is `->` or `=>` | exactly the twelve seats below, each with its C row; a file `read-all-str` refuses fails the row by name |

**Sources taken verbatim.** The design's probes live only in a session scratchpad, so their
text is here. `HB` is the stand-in header the design's t-series ran under (M4 §11):

```
(import "prelude/prelude")
(porttype Bld (s Region) (n I64) (c I64))
(data Bdone ((s Region) (n I64)))
(data BuildR () (built (b Bytes)) (no-room (n I64)))
(extern bld-put  (=> (row (st s)) (0 s Region) (0 n I64) (w c (refine I64 (< n))) (1 b (Bld s n c)) (refine I64 (>= 0) (< 256)) (Bld s n (+ c 1))))
(extern bld-done (=> (row (st s)) (0 s Region) (0 n I64) (w c (refine I64 (>= n))) (1 b (Bld s n c)) (Bdone s n)))
(extern bld-cut  (=> (row (st s)) (0 s Region) (0 n I64) (w c I64) (1 b (Bld s n c)) (Bdone s n)))
(extern seal-bld (=> (row e) (w n (refine I64 (>= 0) (< 576460752303423488))) (0 e Row)
                   (1 k (=> (row (st s) e) (0 s Region) (1 b (Bld s n 0)) (Bdone s n))) BuildR))
```

S-c1:

```
(import "prelude/prelude")
(import "memory/seal")
(import "memory/buf")
(def lo (refine I64 (>= 0) (< 576460752303423488)) 1)
(def hi (refine I64 (>= 0) (< 576460752303423488)) 4000)
(def clamp (-> I64 (refine I64 (>= 0) (< 576460752303423488)))
  (lam (v) (case (<i v 2) (true lo) (false hi))))
(declare wr (=> (row (st s)) (0 s Region) (w n I64) (Bbuf s n) I64 Unit))
(def wr (lam (s n bb i)
  (case (<i i 0) (true unit)
    (false (case (<i i n)
      (false unit)
      (true (case (bbuf-put s n bb i 65) ((unit) (wr s n bb (+ i 1))))))))))
; a length read from a region cell, the cell written between two reads
(def compile-main (=> I64 I64) (lam (x)
  (seal I64 (row top) (lam (s u)
    (let (cell (buf-new s I64 1 1))
    (let (bb (bbuf-new s (clamp (buf-get s I64 1 cell 0)) 0))
    (let (victim (str->bytes (i64->str (+ x 123456788))))
    (case (buf-put s I64 1 cell 0 4000)
      ((unit) (case (wr s (clamp (buf-get s I64 1 cell 0)) bb 0) ((unit) (bget victim 0))))))))))))
```

S-c2:

```
(import "prelude/prelude")
(import "memory/seal")
(import "memory/buf")
(import "ports/process")
(def lo (refine I64 (>= 1) (< 576460752303423488)) 1)
(def hi (refine I64 (>= 1) (< 576460752303423488)) 4000)
(def rd2 (=> I64 (refine I64 (>= 1) (< 576460752303423488)))
  (lam (t) (case (<i (heap-allocated unit) t) (true lo) (false hi))))
(declare wr (=> (row (st s)) (0 s Region) (w n I64) (Bbuf s n) I64 Unit))
(def wr (lam (s n bb i)
  (case (<i i 0) (true unit)
    (false (case (<i i n)
      (false unit)
      (true (case (bbuf-put s n bb i 65) ((unit) (wr s n bb (+ i 1))))))))))
(def compile-main (=> I64 I64) (lam (x)
  (seal I64 (row top) (lam (s u)
    (let (bb0 (bbuf-new s 1 0))
    (let (t (+ (heap-allocated unit) 1))
    (let (g (bbuf-grow s 1 (rd2 t) bb0 0))
    (let (victim (str->bytes (i64->str (+ x 123456788))))
    (case (wr s (rd2 t) g 0) ((unit) (bget victim 0)))))))))))
```

S-c3:

```
(import "prelude/prelude")
(porttype Cap)
(data Tag ((c Cap)) (tag))
(extern mint (=> Unit Cap))
(extern stamp (=> (1 c Cap) (Tag c)))
(extern use (=> (1 c Cap) (Tag c) I64))
; a Tag stamped for one minted Cap, accepted for a second
(def f (=> I64 I64) (lam (x) (let (t (stamp (mint unit))) (use (mint unit) t))))
```

S-c4:

```
(import "prelude/prelude")
(import "ports/ports")
(import "ports/process")
(def lo (refine I64 (>= 0) (< 576460752303423488)) 1)
(def hi (refine I64 (>= 0) (< 576460752303423488)) 4000)
(def rd (=> I64 (refine I64 (>= 0) (< 576460752303423488)))
  (lam (t) (case (<i (heap-allocated unit) t) (true lo) (false hi))))
(extern two (=> (w n I64) (1 a (PoolR n)) (1 b (PoolR n)) I64))
(def f (=> I64 I64) (lam (t) (two (rd t) (pool-create (rd t)) (pool-create (rd t)))))
```

S-c6:

```
(import "prelude/prelude")
(import "memory/seal")
(import "memory/buf")
(import "ports/process")
(def lo (refine I64 (>= 0) (< 576460752303423488)) 1)
(def hi (refine I64 (>= 0) (< 576460752303423488)) 4000)
(def rd (=> I64 (refine I64 (>= 0) (< 576460752303423488)))
  (lam (t) (case (<i (heap-allocated unit) t) (true lo) (false hi))))
(declare wr (=> (row (st s)) (0 s Region) (w n I64) (Bbuf s n) I64 Unit))
(def wr (lam (s n bb i)
  (case (<i i 0) (true unit)
    (false (case (<i i n)
      (false unit)
      (true (case (bbuf-put s n bb i 65) ((unit) (wr s n bb (+ i 1))))))))))
; t7 with the length bound once: the type names the binder
(def compile-main (=> I64 I64) (lam (x)
  (let (t (+ (heap-allocated unit) 1))
  (seal I64 (row top) (lam (s u)
    (let (n (rd t))
    (let (bb (bbuf-new s n 0))
    (let (victim (str->bytes (i64->str (+ x 123456788))))
    (case (wr s n bb 0) ((unit) (bget victim 0)))))))))))
```

S-a5:

```
(import "prelude/prelude")
(import "ports/process")
(data Box () (box (k I64)))
(data Tok ((n I64)) (tok))
; an effectful read
(def rd (=> I64 I64) (lam (t) (heap-allocated unit)))
; two seats whose arrows name the binder only under a case over it
(extern mk   (=> (w m Box) (case m ((box k) (Tok k)))))
(extern use2 (=> (w m Box) (case m ((box k) (Tok k))) I64))
; two reads of (rd t), each inside a box, typed as one index
(def f (=> I64 I64) (lam (t) (use2 (box (rd t)) (mk (box (rd t))))))
```

S-m4b:

```
(import "prelude/prelude")
(import "memory/seal")
(import "memory/buf")
(def lo (refine I64 (>= 0) (< 576460752303423488)) 1)
(def hi (refine I64 (>= 0) (< 576460752303423488)) 4000)
(def clamp (-> I64 (refine I64 (>= 0) (< 576460752303423488)))
  (lam (v) (case (<i v 2) (true lo) (false hi))))
; a seat named only in a later domain, the block's: no final result names n
(declare wr (=> (row (st s)) (0 s Region) (w n I64) (Bbuf s n) I64 Unit))
(def wr (lam (s n bb i) unit))
(extern with-bbuf (=> (row (st s)) (0 s Region) (w n (refine I64 (>= 0) (< 576460752303423488)))
                      (1 k (=> (row (st s)) (Bbuf s n) Unit)) Unit))
(def f (=> I64 I64) (lam (x)
  (seal I64 (row top) (lam (s u)
    (let (cell (buf-new s I64 1 1))
    (case (with-bbuf s (clamp (buf-get s I64 1 cell 0))
                     (lam (bb) (wr s (clamp (buf-get s I64 1 cell 0)) bb 0)))
      ((unit) 0)))))))
```

S-d1:

```
(import "prelude/prelude")
(import "memory/seal")
(import "memory/buf")
(def lo (refine I64 (>= 0) (< 576460752303423488)) 1)
(def hi (refine I64 (>= 0) (< 576460752303423488)) 4000)
(def clamp (-> I64 (refine I64 (>= 0) (< 576460752303423488)))
  (lam (v) (case (<i v 2) (true lo) (false hi))))
(declare wr (=> (row (st s)) (0 s Region) (w n I64) (Bbuf s n) I64 Unit))
(def wr (lam (s n bb i) unit))
; partial application: bbuf-new applied to its region, let-bound, then to an effectful length
(def f (=> I64 I64) (lam (x)
  (seal I64 (row top) (lam (s u)
    (let (cell (buf-new s I64 1 1))
    (let (g (bbuf-new s))
    (let (bb (g (clamp (buf-get s I64 1 cell 0)) 0))
    (case (wr s (clamp (buf-get s I64 1 cell 0)) bb 0) ((unit) 0)))))))))
```

S-t8:

```
(import "ports/process")
(extern seal-bld2 (=> (row e) (w n (refine I64 (>= 0) (< 576460752303423488))) (0 e Row)
                   (1 k (=> (row (st s) e) (0 s Region) (w m (refine I64 (>= 0) (< 576460752303423488))) (1 b (Bld s m 0)) (Bdone s m))) BuildR))
(declare fill (=> (row (st s)) (0 s Region) (w n I64) (w c I64) (1 b (Bld s n c)) (Bdone s n)))
(def fill (lam (s n c b)
  (case (<i c n)
    (true (fill s n (+ c 1) (bld-put s n c b 65)))
    (false (bld-done s n c b)))))
(def lo (refine I64 (>= 0) (< 576460752303423488)) 1)
(def hi (refine I64 (>= 0) (< 576460752303423488)) 4000)
(def rd (=> I64 (refine I64 (>= 0) (< 576460752303423488)))
  (lam (t) (case (<i (heap-allocated unit) t) (true lo) (false hi))))
(def ok (=> I64 I64) (lam (t)
  (case (seal-bld2 (rd t) (row top) (lam (s m b) (fill s m 0 b))) ((built bs) (blen bs)) ((no-room q) 1))))
```

S-c1, S-c2 and S-c6 hold their own `compile-main`; S-c1 and S-c2 overrun a buffer when run,
so they are checked and never run (§4, *Form*). S-t8 runs under `HB` prepended.

The C rows, each `(def c (=> I64 I64) (lam (t) (seal I64 (row top) (lam (s u) BODY))))` unless
the row says otherwise:

| row | seat | `BODY` | today |
|---|---|---|---|
| C01 | `buf-new`, `w n` (`lib/memory/buf.chiral:41`) | `(case (buf-new s I64 (rd t) 0) (_ 0))` | `OK` |
| C02 | `buf-grow`, `w m` (`:44`) | `(let (b0 (buf-new s I64 1 0)) (case (buf-grow s I64 1 (rd t) b0 0) (_ 0)))` | `OK` |
| C03 | `buf-from-arr`, `w n` (`:46`) | `(case (buf-from-arr s I64 (rd t) (mk-arr (rd t))) (_ 0))`, with `(extern mk-arr (=> (w n I64) (Arr I64 n)))` above the def | `OK` |
| C04 | `hbuf-new`, `w n` (`:50`) | `(case (hbuf-new s (rd t) 0) (_ 0))` | `OK` |
| C05 | `hbuf-grow`, `w m` (`:53`) | `(let (h0 (hbuf-new s 1 0)) (case (hbuf-grow s 1 (rd t) h0 0) (_ 0)))` | `OK` |
| C06 | `hbuf-from-arr`, `w n` (`:55`) | `(case (hbuf-from-arr s (rd t) (mk-harr (rd t))) (_ 0))`, with `(extern mk-harr (=> (w n I64) (Harr n)))` | `OK` |
| C07 | `bbuf-new`, `w n` (`:59`) | `(case (bbuf-new s (rd t) 0) (_ 0))` | `OK` |
| C08 | `bbuf-grow`, `w m` (`:62`) | `(let (g0 (bbuf-new s 1 0)) (case (bbuf-grow s 1 (rd t) g0 0) (_ 0)))` | `OK` |
| C09 | `bbuf-fill-from`, `w n` (`:78`) | `(let (bb (bbuf-new s 4 0)) (case (bbuf-fill-from s (rd t) bb (str->bytes "abcd") 0) ((unit) 0)))` | `type mismatch` |
| C10 | `bbuf-from-bytes`, `w n` (`:89`) | `(case (bbuf-from-bytes s (rd t) (str->bytes "abcd")) (_ 0))` | `OK` |
| C11 | `pool-create`, `w n` (`lib/ports/pool.port:26`) | `(import "ports/ports")` added; the def is `(def c (=> I64 I64) (lam (t) (case (pool-create (rd t)) (_ 0))))` | `OK` |
| C12 | `grid-new`, `w n` (`lib/protocol/grid.chiral:131`), a `->` arrow | `(import "protocol/grid")` added; the def is `(def c (=> I64 I64) (lam (t) (case (grid-new (rd t) 4 4) (_ 0))))` | `OK` |

**C0's own mutant.** The judge runs its census walker a second time over the `src` files plus
one extra text, `(extern x-dep (=> (w n I64) (Tok n)))`, and asserts it reads thirteen seats,
`x-dep` among them; and a third time with `bbuf-new`'s line removed from its text, asserting
eleven. Both run inside the judge, with no compiler; a walker that reads nothing fails both.

**The mutants.** Each is a literal patch to `typing/kernel.chiral` in a scratch `lib/`,
refused unless its needle occurs once and the file changed (`tools/test/linear-record.sh:48-57`),
and each is a compiler built from `prog/compiler.prog` over that `lib/` by `$CC` and run over
every row. A refused edit hands in the base source as its own, which the judge reads red. The
judge asserts each mutant compiler differs from `cc` and its source from the base, runs M0
green on every row, and pins each mutant's FULL red set. A row is green under a compiler when
its verdict is the row's, by exit and the first `load:` line; under a mutant, A1 is compiled
and not run. The predictions are read off the rules. MK2's would grow if an imported library passed an effectful non-value at a `1` or `w` seat, but only for a row whose verdict under `cc` is not `M`: an R or C row refused inside a library under MK2 still reads `M`, and of the admitting rows A1 to A4 are predicted red already and P1 imports only `prelude/prelude`, which holds no `=>` arrow and no import; the first green run records each set end
to end, and a recorded set that differs from the prediction is reported with each row's cause
before it is pinned. A mutant whose red set is empty fails the phase.

| mutant | needle | replacement | breaks | predicted red set |
|---|---|---|---|---|
| M0 | none | `cc` itself | nothing | empty |
| MK1 | `(or (clos-uses0 cod) (clos-uses0 (vseat-row s)))` | `false` | the test answers false: today's rule | R1, R3 to R12, C01 to C08, C10 to C12 admitted; R2 and C09 `type mismatch` |
| MK2 | the same needle | `true` | every non-value at a `1` or `w` seat in an effectful ambient is re-checked | A1, A2, A3, A4 refused with `M`: the `+` over `heap-allocated` in A1, `bld-put` at `fill`'s `1 b` seat in A2, `seal-bld2` in A3, `i64->str` in A4 |
| MK3 | `(qeq q (q0))` | `(or (qeq q (q0)) (qeq q (q1)))` | the rule at `w` alone | R5 admitted |
| MK4 | `(or (ub-at b depth d) (or (ub-at b (+ depth 1) (seat-row s)) (ub-at b (+ depth 1) c))))` | `(or (ub-at b (+ depth 1) (seat-row s)) (ub-at b (+ depth 1) c)))` | the walk skips every Pi domain: only the final result and the rows | R8 admitted; R2 and C09 `type mismatch`. R6 and R7 refuse at a later seat with the same message, R10 at the same seat, since `h`'s codomain `(Tok n)` is no Pi |
| MK5 | `(or (ub-at b depth sc) (or (ub-arms b depth arms) (ub-mb b depth df)))` | `false` | the walk skips a case's scrutinee and arms (D1's reading at today's `eval-case`) | R7, R12 admitted |
| MK6 | `(or (clos-uses0 cod) (clos-uses0 (vseat-row s)))` | `(clos-uses0 cod)` | the seat row's half dropped | R11, R12 admitted |
| MK7 | `((t-prim n) true)` | `((t-prim n) true) ((t-con dn cn as) true)` | a constructor counted as a value | R7 admitted |
| MK8 | `(case (row-vle lvl amb seat-none)` | `(case false` | the ambient test dropped | P1 reaches the deadline: `f`'s chain re-checks 2^40 times |

MK4 and MK5 patch `ub-at`, which `ensure-escapes` also calls, at every case branch and, after
`E276`, at every inferred `let`; no row's case branch type or `let` body type holds a Pi or a
case, so no prediction leans on that. MK8 changes no verdict anywhere, since
a re-check at an empty ambient repeats the first check; P1 is its only witness, by time.

- **Done when:** Phase 74 is green with C0 and its two census mutants holding, M0 empty and
  MK1 to MK8 pinned, each red set as predicted or reported; A1's ELF exits 49 and R1 leaves
  no binary; Phase 24 green at the new counts; the check census moves nothing outside
  `tools/test/samples/e277/`; the registration witness is green; and the suite otherwise
  matches the step 0 baseline, under the candidate and again under the promoted binary.

## 5. Residue and links

- **Deliberately unbuilt:**
  - `stuck` for a pure term: a4 (design §7), and w3v here, where a case in a seat row over a
    bound `w b Bool` passed bare admits an effect on a region outside the ambient.
    `checker-core/CK42` (PRB-148); `CK42`'s design does not yet name the row route.
  - A pure argument's fact dropped at a refined seat (PRB-149): `checker-core/CK43`, after
    this element.
  - The test by `conv` (D1), sound once `CK42`'s neutral carries the arms (design §5).
  - Constructor fields under field dependence: `checker-core/CK17` (`E48`).
  - D2's over-reach: an occurrence evaluation drops still makes a seat dependent. R11 pins it
    as refused. The census finds no shipping site it reaches (design §2).
  - The prior-art sources unpinned in §2: one `research` run, an `FD` row.
  - A register row for the class in `docs/definitions/bug-classes.md`, owed by
    `docs/arcs/parts/memory-discipline-M4.md` §11.4 item 1 (design §6, *Needed and
    unrostered*).
- **Follow-on:** `E84` consumes this rule: its audited block binds `m` (t8), and A2's
  `(+ c 1)` is its cursor step. `CK43` re-takes `kernel.chiral` lines past `:1064`, which
  move by 30, and past `:1084` by 33, at its step 0.
- **Related:** [[arcs/checker-core-arc]], [[arcs/parts/checker-core-CK41]],
  [[arcs/parts/checker-core-CK40]], [[arcs/parts/checker-core-CK42]],
  [[arcs/parts/memory-discipline-M4]], `E84`, `E171`, `E259`, `E275`, `E276`, `E48`,
  `checker-core/CK17`, `checker-core/CK43`, `records/lenses/problems.md` PRB-146, PRB-147,
  PRB-148, PRB-149, PRB-150, [[records/findings]] FD-26, FD-158, FD-160, [[banks/erasure]],
  [[banks/attack-position]].

## Audit, SPEC level, 2026-11-07

**Verdict: PASS**, with the fixes below. No question goes to the author. Read at `a0a5b0ef`;
`lib/typing/kernel.chiral` and `lib/typing/diag.chiral` last changed at `4171db0c`, and
`bin/chirality-bin` is still sha256 `17a6769dc042…`, so every `lib/` and `tools/` line
above holds at this HEAD. Code read by `git show HEAD:`. Probes are `bin/chirality check`
only, one at a time, on that binary over a `git archive` of `bin`, `lib` and `prog`, under a
600 MB watchdog, in
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/e277a/`
(sources and verdicts in its `p/` and `k/`). No program was run and no compiler was built.
`E276`'s text is read as its audit left it (status `audited`).

**Probes, this audit.**

| # | probe | result |
|---|---|---|
| s1 | §4's twenty-nine row sources, extracted from this file's text and headers, on the base binary | R1, R3 to R12, C01 to C08, C10 to C12, A1 to A4, P1 `OK` (P1 the refined chain then; the `Tok` chain, ⚑ 2026-11-08, `OK` too); C09 `load: type mismatch`; R2 as first written `load: parse: unexpected )`, one `)` too many; with it removed, `load: type mismatch` |
| s2 | the four A5 fixtures in place | `b4_negative` `load: cannot prove refinement`; `l01`, `l08`, `l15` `load: a buffer operation must be declared at its fixed type` |
| k3 | §3's kernel block and `infer-app2` arm and the two diag lines applied to `HEAD`'s files in a scratch `lib/` (each anchor matched once), checked in a root importing `typing/kernel` and `typing/diag` | `OK`; the kernel grows by 33 lines; `(seat-sub ` occurs once; controls `(ck-ok 5)` and `(clos-uses0 q)` answer `load: type mismatch` |
| k4 | each of MK1 to MK8 applied to k3's kernel by its needle | each needle on one line, matched once (`grep -cF`), in k3's kernel and in none of `E275`'s or `E276`'s SPEC text; each mutant kernel `OK` |
| k5 | Phase 24's `judg_arms` walk over `HEAD`'s `diag.chiral` and k3's | 46, 47; with `E276`'s two arms, 49, and M7's 50 |
| k6 | every quoted string of 12 or more characters in `tools/test/*.sh` at `HEAD`, counted by line in the base and k3 kernel and diag | no needle's count moves |
| n1 | a census over `git ls-files lib prog` (346 files, all read by a Python s-expression reader) by C0's rule, top-level arrows and nested | 12 seats, all `w`, the twelve of §4; `read-all-str` itself is not run here |
| x1 | step 0's re-take lines by `grep -nF` and `grep -nxF` at `HEAD` | `(def infer-app` matches `:1069` and `:1074` under `-F`, once under `-xF`; every other line once |

**Fixes in place.**

- **R2's source** carried one closing parenthesis too many and could not parse (s1). Fixed in
  §4's table.
- **A5 cut.** Three of its four fixtures refuse with `jg-buf-type`'s message, not `cannot
  prove refinement` (s2), so step 0 would have stopped the build. The row also cannot redden
  under any mutant: the rule runs only after the first check passes, and each fixture fails
  its first check. Phase 61 already judges all four under every compiler the suite runs
  (`prog/gate-region-buffer.chiral:259`, `:242-251`). The row is removed from §4 and from
  step 0. The ledger row's check text (`docs/elements/ledger.md:530`) still names A5 with
  the wrong message; step 2 rewrites that text to §4's rows.
- **Step 0's re-take** named `(def infer-app` for `grep -nF`, which also matches
  `(def infer-app2` and would have stopped the build (x1). A line quoted whole is now taken
  by `grep -nxF`.
- **After `E276`** (its audited text): two `Judg` arms, so Phase 24's counts read 48 and 49
  after it and this element's 49 and 50; `diag.chiral` `:475` reads `:478`; kernel lines
  past `:1455` move by 42, which reaches no target here. §2's two rows, step 0 and step 1.
- **The land** follows `E276`'s: a scratch index from `$H`'s tree and `W`'s blobs, master
  moved by `update-ref` with `$H` as the old value, foreign unstaged edits carried by a
  checked patch, the shared index never used for the commit. Step 0 no longer stops on
  `run_phase 46` or any foreign edit in a text file; a foreign edit to `bin/chirality-bin`
  or a staged entry still stops the land. Step 2's land likewise.
- **Size:** k3 measures the kernel at 29 lines of block and a blank, and the arm 5 lines to
  8, 33 net; compiler source about 35 lines, not 45. §5's `CK43` shift is 30 past `:1064`
  and 33 past `:1084`.
- **The seat row's citation:** the row-on-the-innermost-Pi rule is `build-pis`
  (`lib/surface/surface.chiral:145-150`); the loader lines are hand-built types following
  it.
- **HP** named "R1's lines 1 to 15", which with R1's comment line are the wrong lines; now
  the block's lines.
- **MK4:** R10 refuses at the same seat, not a later one (`h`'s codomain is no Pi).
- **MK2's assumption** is moot for the red set: an R or C row refused inside a library still
  reads `M`, A1 to A4 are red already, and P1 imports only `prelude/prelude`, which holds no
  `=>` and no import. Stated in §4.
- **MK4 and MK5 against `E276`:** after it, `ensure-escapes` runs at every inferred `let`
  as well as every case branch; no row's `let` body type holds a Pi or a case either. Noted
  in §4.

**Checked and holding.** Every `lib/` citation in §2 and §3 at `HEAD`, including
`:35-39`, `:455-459`, `:532`, `:575`, `:587-603`, `:699-708`, `:715` (the one constructor of
`Clos` and `VSeat`, so a closure body always binds index 0), `:773-803`, `:824-839`,
`:964-970`, `:1044-1051`, `:1064-1085`, `:1130-1169`, `:1297-1339`, `:1385-1412`, `:1449-1455`;
`syntax.chiral:22-39` (17 arms); `prelude.chiral:169`, `:172`; `buf.chiral` `:41` to `:89`,
`pool.port:26`, `grid.chiral:131`; `sexp.chiral:272-273`; `diag.chiral:99-116`, `:113`,
`:475`, `:434-483`; `arity.sh:548-549`, `:566-575`; `membrane.sh:158-161`;
`effect-row.sh:149`; `linear-record.sh:48-57`; `shape-census.sh:194`;
`registration.sh:31-33`; `run-tests.sh:356`; `author-calls.md:545`, `:546`;
`problems.md:2054`, `:2093`; FD-160's body pins `BLDFSMBUF:197`, `:200`. The step 0
predictions after `E275` and `E276` (`:1074`, `:1079`, `:1090`, `:1094`, `:1406`, `:1410`,
`:1417`; diag `:114`, `:478`) follow from both SPECs' stated shifts. Phase 74 is claimed by
no other file. The claim that a re-check failing at `seat-none` fails by an effect holds:
`amb` is read only at `:1082-1083`, every other use passes it on or picks `seat-none` by
`seat-at`; a field's swallowed refusal in `solve-slots` (`:1337-1338`) surfaces as a
different error at `seat-none`, which the arm reports as `jg-dep-effectful`, still the
right cause. No R or C binary is run: §4 compiles each to a file removed unread, and A1 is
the one ELF run, keyed to its row id.

**Predicted red sets, read off the rules against each row.** MK1: R1 to R12, C01 to C12.
MK2: A1 to A4. MK3: R5. MK4: R2, R8, C09. MK5: R7, R12. MK6: R11, R12. MK7: R7. MK8: P1, by
time. Each matches §4.

**Rows and cost (MO54).** With A5 cut the gate is 29 rows under 9 compilers, 261 compiles,
and 8 mutant compiler builds. No other row can go without losing a red or a claim: R2,
R5, R7, R8, R11, R12, C09, A1 to A4 and P1 each carry a mutant's red alone or in a pair;
R1, R3, R4, R6, R9, R10 and C01 to C08, C10 to C12 redden only under MK1, but each is the
one witness of a route the design names as refused (t7, c1, c2, c4, d1, d2) or of a census
seat C0 pins to its row. Cutting them keeps every mutant killed and drops the claim.

**Holes for rows.** The ledger row `docs/elements/ledger.md:530` names A5 with
`cannot prove refinement` for all four fixtures, which three contradict (s2); step 2 owns
the rewrite. `read-all-str` over the 346 files C0 reads is unmeasured until the judge runs;
n1's reader reads all of them.

**Prior art.** As §2 states; the queries `noccurn`, `hasLooseBVar`, `non-dependent`,
`A-normal`, `dependent arrow` re-run at `a0a5b0ef` return 0, `loose b` 2, `let-bind` 1, none
on point. The `research` run §2 names is still owed.

**Next step:** `pack.py E277 --mark audited` (run with this audit); the build waits on
`E275` then `E276` landing, then step 0.

## Census amendment, 2026-11-22: E409's seven seats

`E409` added `lib/prelude/fixed.chiral`, whose five operations at either kind
take the denominator at a `w` seat the arrow names later. C0 reads them: built
on `04a5baf0`, the census read nineteen seats, and C0, C0a and C0b went red with
seven seats rowed `none`. Each is accounted the way §4 accounts the first twelve
(`docs/decisions/decision-census-gates.md`): a C row whose source puts an
effectful denominator at the seat, refused with `M`. Every C source below holds
`(import "prelude/prelude")`, `(import "prelude/fixed")`,
`(import "ports/process")`, `lo` and `hi` as `(refine I64 (> 0))` at 1 and 4000,
`rd` answering that refinement as `HD`'s does, then
`(def c (=> I64 I64) (lam (t) BODY))` and `Z`. Measured 2026-11-22 on
shredtower: each `M` under `cc` and admitted under MK1.

| row | seat | `BODY` | today | MK4 |
|---|---|---|---|---|
| C13 | `fix-of-int`, `w d` | `(case (fix-of-int fpos (rd t) 3) ((fix v) v))` | `OK` | `M` |
| C14 | `fix-floor`, `w d`, named in a later domain alone | `(fix-floor fpos (rd t) (fix 5))` | `OK` | `OK` |
| C15 | `fix-round`, `w d`, named in a later domain alone | `(fix-round fpos (rd t) (fix 5))` | `OK` | `OK` |
| C16 | `fix-rescale-floor`, `w d1`, named in a later domain alone | `(case (fix-rescale-floor fpos (rd t) 64 (fix 5)) ((fix v) v))` | `OK` | `OK` |
| C17 | `fix-rescale-floor`, `w d2` | `(case (fix-rescale-floor fpos 64 (rd t) (fix 5)) ((fix v) v))` | `OK` | `M` |
| C18 | `fix-rescale-round`, `w d1`, named in a later domain alone | `(case (fix-rescale-round fpos (rd t) 64 (fix 5)) ((fix v) v))` | `OK` | `OK` |
| C19 | `fix-rescale-round`, `w d2` | `(case (fix-rescale-round fpos 64 (rd t) (fix 5)) ((fix v) v))` | `OK` | `M` |

C0 pins the nineteen seats in the census's file order, so the seven sit
between `pool-create` and `grid-new`. C0a and C0b now read their counts off
the pinned list, one more and one fewer than it holds, so the next seat is
accounted by its list entry and its C row and no count is edited by hand. The
red sets: MK1 R1 to R12 and C01 to C19; MK4 R2, R8, C09, C14, C15, C16 and
C18, each of the four a `d` the arrow names only in a later domain, as C09's
`n`; the other six mutants unchanged. Phase 74 reads 48 passed, 0 failed. The
gate is 36 rows under 9 compilers.
