---
element: E289
slug: refusal-reads-back-what-built
title: **A refusal reads back what is built and evaluates nothing**
design: arcs/parts/checker-core-CK49.md
status: audited
updated: 2026-11-08
---

# E289 SPEC: **A refusal reads back what is built and evaluates nothing**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/checker-core-CK49.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Read at `HEAD` `a27e6ccc`; `HEAD` reached `459094e4` while this ran (`E83`'s SPEC, Phase 87), with
nothing changed under `lib`, `prog`, `bin` or `tools`. `lib/typing/kernel.chiral` in the working
tree is `HEAD`'s. Probes ran `HEAD`'s `bin/chirality-bin` (sha256 `c529ea961d037a5e…`) over a
`git archive` of `bin`, `lib` and `prog` under
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/e289s/`, one
`bin/chirality check` at a time under `tools/test/contain.sh -m 1500` (now `tools/contain/contain.sh`, moved at `8c95802a`). `E278`'s kernel was taken
from its SPEC audit's composed tree (`scratchpad/e278a/joint/`, `HEAD` `fdc2b277` plus `E275` to
`E278` and a stand-in for `E279`'s fold), the closest built text of the base this element lands on.
Scripts and sources are in `e289s/scripts/` and `e289s/p/`. No compiler was built and no program
was compiled or run, so every row verdict in §4 is reasoned and step 0 runs them first.

## 1. Deliverable

- **After this runs:** when `subsume`'s comparison answers `false`, the two types it puts into
  `r-mismatch` are read back by `rb-val`, a twin of `quote-val` that enters no closure: a Pi's row
  and codomain, a lambda's body, and `E278`'s case neutral's arms and default print as their body
  `Term`s with the closure's environment read back at the free indices, so the refusal terminates
  whatever a type holds under a binder and evaluates nothing.
- **Chosen shape:** Shape D2 (`docs/arcs/parts/checker-core-CK49.md:186-206`, called at `:210-215`),
  with the audit's level rule: an entry read at local depth `depth` is read back at
  `lvl + depth`, where it lands (`:337-347`).
- **Non-goals:**
  - `ensure-escapes` stays on `quote-val` (`lib/typing/kernel.chiral:1456`): its quote feeds `ub-at`
    and a judgment (design §5 question 3). `E276` rewrites that function and keeps the quote there.
  - `diag` and its `Reason`: `r-mismatch` keeps two `Term`s (`lib/typing/diag.chiral:130`).
  - Printed types in normal form: a closure body prints instantiated and unreduced (design §5
    question 2).
  - The cost of the unshared walk, H1: `checker-core/CK51` (§5).
  - The refusal `solve-slots` discards (`kernel.chiral:1342`): `E290` (`checker-core/CK50`).

## 2. What the code forces

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `subsume`, `kernel.chiral:1164-1173` | the two quotes at `:1168-1169` | the refusal is `:1171-1173`; the two lines `                           (quote-val (ctx-len c) want)` (`:1172`) and `                           (quote-val (ctx-len c) got)))))))))` (`:1173`) each occur once in the file, and no gate needle and no other SPEC under `docs/elements/specs/` spells either | agrees: two lines edited in place. The ledger row (`docs/elements/ledger.md:542`) cites `:1170-1173`, `:865-880`, `:869`, `:871` and `:872`, these lines |
| `quote-val`, `:865-880` | 11 arms, three evaluating | 11 arms; `clos-apply` at the row (`:869`), the codomain (`:871`) and the lambda (`:872`); `quote-args` `:863`, `quote-vents` `:881-885`, `quote-neut` `:887-892`, `spine->apps` `:894-898`; `refine-atoms` `:1570` reads levels | agrees |
| the Pi's row, `Value` `:27`, `VSeat` `:39` | a closure beside the codomain | `(v-pi (q Qty) (s VSeat) (dom Value) (cod Clos))`, the seat `(vseat (row Clos))`, at the codomain's depth; `eval-term` builds both closures over one environment (`:719`) and `sc-at` walks the row at `depth + 1` (`:1423`) | agrees: the row is a closure under one binder |
| the twin's place | none named | a def cannot name what its file declares later (`E278` SPEC P5); `quote-args` takes its declare beside its def (`:862`). The line `(def normalize (lam (t) (quote-val 0 (eval-term nil t))))` (`:900`) occurs once, follows the quote family, and precedes `subsume`; `nth` (`:570`), `vseat-row` (`:455`) and `refine-atoms` (`:546`) are declared above it | constrains: the twin's twelve declares and defs go after that line, as one block |
| `sc-at`, `:1418-1437`, helpers `:1438-1450` | the template | 17 arms; an index kept on `(<i i depth)`, so every index below 0 is kept too (`:1421`); `t-pi`'s row and codomain at `depth + 1`, `karm` at `depth + nv` | agrees: `rb-at` and five helpers on the same arms |
| names | none | `git grep -w` for `rb-val`, `rb-args`, `rb-vents`, `rb-neut`, `rb-spine`, `rb-clos`, `rb-at`, `rb-any`, `rb-arms`, `rb-mb`, `rb-ents`, `rb-ratoms` under `lib`, `prog` and `tools`: none. P1's root imports `lowering/tal/erase` and `lowering/tal/reify` beside the kernel, the closure where `E278` met `n-case` taken | agrees |
| `E278`'s `Neut`, its SPEC `:293-294`, `:385-387` | the twin covers `n-kcase` and `n-unresolved`, whichever lands second re-taking `quote-neut` (design §5 question 4) | `rb-neut` matches `Neut` with no `_` arm. Over `E278`'s kernel the twin without the two arms reads `load: non-exhaustive case` (P3); with them, `OK` (P2). `E278`'s step 0 reports a changed `quote-neut` and does not cover a second walk over `Neut`, so this element landing first would stop `E278`'s build | constrains: this element builds after `E278`; its twin carries both arms from the start, and the arm and default reuse `rb-arms` and `rb-mb` at depth 0 |
| `E260`'s fifth Pi field, its SPEC `:223-226` | a new read-back arm spells `v-pi` at the base's arity | `E260` re-takes every `(t-pi ` and `(v-pi ` line by grep at its step 0 (`:189`) and carries `m` through `quote-val` and `sc-at` (`:225-226`) | constrains: either order works. If `E260` landed first, step 1 writes the five-field forms (§3); if this lands first, `E260`'s census meets two more kernel lines (`rb-val`'s `v-pi` arm, `rb-at`'s `t-pi` arm) and carries `m` on them as on `quote-val`'s |
| the gate's reach | rows through `check`'s fall-through arms with `want` or a context entry built directly (design `:385-386`) | `check` routes a non-refined `want` to `check-body` (`:1134-1138`), whose `t-var` arm and `_` arm call `subsume` (`:1149`, `:1161`); `infer` reads a variable's type by `ctx-lookup` (`:945`, `:652-656`) and types a literal `I64` (`:955`); `subtype` on a Pi against `I64` and `I64` against a Pi falls to `conv` (`:931`, `:932-934`), and `conv-struct` answers `false` with no closure applied | agrees: a got is the variable 0 of a context binding it; a want takes the literal 0 |
| a Sig in the witness | none | `empty-sig` lives in `lib/module/loader.chiral:808`; the constructor `mk-sig` has nine list fields (`kernel.chiral:233-242`) | constrains: the witness builds `(mk-sig nil nil nil nil nil nil nil nil nil)` and imports no loader |
| the typed-source rows s0, s1, s2 (design `:262-264`) | three rows under `bin/chirality check` while PRB-16 stands | `E7` landed at `df2fb833`; P0, the design's s0 source, reads `load: not strictly positive: f` on `HEAD`'s binary. PRB-163 shows no closed divergent term (`records/lenses/problems.md:2266-2276`), and `eval-term` leaves a global stuck (`kernel.chiral:724`), so a recursive def unfolds nothing. A closed term that runs exponentially needs neither: a local `d = (lam (f) (lam (x) (f (f x))))` applied sixty deep to an extern `s` and then to the lambda's own `z` builds a spine of 2^60 applications when the lambda is entered. The audit's Q1 to Q7 put that body under s0's, s1's and s2's binders with no data type but `Tag` and `Box`: each hits the 1024 MB cap at once, the same with two `d`s refuses as s0c, s1c and s2c did, and the extern alone beside `(def h I64 0)` reads `OK` at 18 MB | constrains: three typed-source rows S0, S1, S2 on that body, compiled by the compiler under test (§4); the refusal is also witnessed on built values |
| the gate's home and form | a native phase on `E276`'s Phase 73 template | `records/author-calls.md:546` rules every gate native. A divergence row needs a process of its own; `E287`'s audited form is one witness ELF per variant with the row named on stdin (`docs/elements/specs/E287-comparison-stops-at-first-failure-SPEC.md:62`), run as `prog/gate-closure-dispatch.chiral:257` runs a probe; its 1 s row deadline rests on a divergent row passing 600 MB in 0.9 to 1.5 s against 7 to 17 ms for a row that returns (`:63`, `:97`) | constrains: Phase 88 on that form, every mutant witness-only |
| the phase number | none | registered at `HEAD`: 81 the highest (`tools/test/run-tests.sh:417` at `HEAD`); claimed in `docs/elements/specs/`: 72 to 86, and 87 by `E83` at `459094e4`. `grep -rn 'Phase 88\|run_phase 88'` over `docs`, `tools` and `records` finds nothing | constrains: Phase 88 |

**Probes, this run.**

| # | probe | result |
|---|---|---|
| P0 | the design's s0 (`scratchpad/ck49/p/s0.chiral`) on `HEAD`'s binary | `load: not strictly positive: f`, peak 8 MB |
| P1 | `e289s/scripts/apply.py` over `HEAD`'s kernel (anchor and both `subsume` lines matched once); a root `k.chiral` importing `typing/kernel`, `lowering/tal/erase`, `lowering/tal/reify` and calling `rb-val` | `OK`; the kernel diff +90 −2 |
| P2 | the same with the `E278` arms over the `E278` kernel | `OK`; +94 −2 against that kernel |
| P3 | P1's text, no `E278` arms, over the `E278` kernel | `load: non-exhaustive case` |
| P4 | §4's witness over P2's `lib/`; over the `E278` kernel without the twin; over `HEAD`'s `lib/` | `OK`; `OK`; `load: unknown name n-kcase` |
| P5 | each of §4's twelve needles in P2's kernel and in `HEAD`'s (`grep -cF`), and the witness checked over each mutant kernel | each one line in P2's, none at `HEAD`; every mutant kernel `OK` |

**Constraints carried into §3:** build after `E278` and `E279`; the twin's block after
`normalize`; the `E278` arms written from the start; the five-field forms if `E260` landed; the
witness's own `Sig`; three typed-source rows on the exponential body; one ELF per variant, the
row on stdin, a 1 s deadline; Phase 88.

**Refusals:** none.

### Prior art

`records/findings.md` at `459094e4`: `MessageData`, `heartbeat`, `CantConvert`, `glued`,
`conversion failure` and `environment machine` return 0; `readback` 2 and `read back` 6, none on a
checker's message (`:5079` is a Rocq native-compiler readback bug); `error message` 11 and `lazy`
11, none on a conversion failure. FD-14 (`:142-150`) pins fail-fast in a specified judgment, which
is `E287`'s fork. How Lean 4 defers an expression's printing inside a message and bounds
evaluation by heartbeats, how Idris 2 builds `CantConvert`, and what Agda and Rocq carry in a
conversion error stay unpinned: the `research` run the design owes (design §5, *Prior art for the
fork*). The plan leans on none of it; a `Clos` keeps its body as a `Term` (`kernel.chiral:37`).

## 3. Change plan (ordered, commit-sized)

**The order on `lib/typing/kernel.chiral`.** Every element below builds in series, one binary at
a time, and re-takes its lines by text at its step 0.

| element | state at `459094e4` | touches a text this element edits or reads | what this element does after it |
|---|---|---|---|
| `E7`, `E275` | built (`df2fb833`, `45e285fd`) | no | nothing |
| `E276` | building in a worktree | `ensure-escapes`' quote, which stays on `quote-val`; six declares above `:900` | the line shift |
| `E277` | audited | no: `infer-app2`, above `subsume` | the line shift |
| `E278` with `E279` | audited, one build | `Neut`'s two arms, `quote-arms`, `quote-dflt`, `unresolved`, `E278`'s mark in `pretty.chiral`, `#(unresolved)` or `#unresolved` by *The mark's form* (the file's last section) | **required first**: `rb-neut`'s two arms, rows G6, G7, U, mutants MQ7, MQ10, MQ11 |
| `E286` | audited | no: `check-against`, `check-case`, `check-let`, below `subsume` | the line shift, either order |
| `E291` | audited, Phase 85 | no: `con-with-targs` | the line shift, either order |
| `E260` | audited | the `v-pi` and `t-pi` arity | either order (§2); the five-field text below if it landed |
| `E287` | audited, Phase 86, queued after `E260` and `E278` | no: the comparison sites; its table names this element's lines a shift (`E287` SPEC `:120`) | either order |
| `E290` | minted, no SPEC | no, by its row: `solve-slots`, `con-with-targs` (`docs/elements/ledger.md:543`) | either order. Row S2's text is the refusal `E290` replaces: if `E290` lands first, S2 reads the argument's own `load: type mismatch` and step 0 takes that text; if after, `E290`'s build re-takes S2's needle |

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]] (`docs/definitions/working-discipline.md:15-73`): build-new, test,
> promote, generations from the same blob until two consecutive agree, a non-empty check before
> every `cmp`, `(ulimit -s unlimited; …)` on every build, a stop at `C4`. Step 1 touches no
> emission, so the first agreement should be `C1 == C2`; a `C2 == C3` agreement is correct and is
> reported with sizes and the first differing char. Promote only on a green gate.

**Where the build happens.** In a detached worktree of `HEAD` in the session scratchpad, `W`
(`git -C /workspace/chirality worktree add --detach "$W" HEAD`). Every edit, generation, gate run
and suite run happens under `W`.

**The check census**, used at step 1: every root holding `^(def compile-main` under `lib/`,
`prog/` and `tools/test/samples/` of `W`, less symlinks, through `bin/chirality check` under the
base binary and again under the candidate (`CHIRALITY_COMPILE`); a root's record is its exit and
first diagnostic line. Predicted movers: none. `check`'s output moves only where today's run
does not return (design `:349-356`), and after `E7` no root reaches a divergent refusal. The new
`tools/test/samples/e289/w.chiral` reads `OK` under both. The three row sources `s0.chiral` to
`s2.chiral` hold no `compile-main` and the census does not reach them; the gate reads them. Any
mover stops the build and is reported with its first diagnostic.

### Step 0: the preconditions, the worktree, the baseline
- **Target:** none in the tree.
- **Check:**
  - `E278` and `E279` have landed: `docs/elements/ledger.md` reads `built` on both rows, and
    `git grep -n 'n-kcase' HEAD -- lib/typing/kernel.chiral` prints lines. If not, stop and report
    with nothing written (P3: this element first would stop `E278`'s build). **The mark's form:** run the check in *The mark's form* and record the form it selects; row U, item 6 below and the witness's U are written in it, and a reading it does not name stops the build.
  - Phase 88 is still free: no `run_phase 88` at `HEAD`, and no SPEC under `docs/elements/specs/`
    but this one names Phase 88. If taken, use the next number that collides with nothing and say
    so.
  - No def or constructor `rb-val`, `rb-args`, `rb-vents`, `rb-neut`, `rb-spine`, `rb-clos`,
    `rb-at`, `rb-any`, `rb-arms`, `rb-mb`, `rb-ents` or `rb-ratoms` under `lib/`, `prog/` or
    `tools/` (`git grep -w`).
  - `git -C /workspace/chirality status --short --` over `bin/chirality-bin`,
    `lib/typing/kernel.chiral`, `prog/gate-refusal-readback.chiral`,
    `tools/test/refusal-readback.sh` and `tools/test/samples/e289` prints nothing. Another lane's
    uncommitted line in `tools/test/run-tests.sh` (at `459094e4`, `run_phase 46`) does not stop the
    build; the land carries it (below). Record each such path.
  - Make `W`; every step below runs in it.
  - **Re-take the targets by text.** Each line matches exactly once as a whole line in `W`'s
    kernel (`grep -nxF`); record its number beside the `HEAD` number here. A line that matches other
    than once stops the build and is reported with the text found.
    1. `(def normalize (lam (t) (quote-val 0 (eval-term nil t))))` (`:900`)
    2. `                           (quote-val (ctx-len c) want)` (`:1172`)
    3. `                           (quote-val (ctx-len c) got)))))))))` (`:1173`)
    4. `  (n-kcase   (scrut Value) (env (List Value)) (arms (List KArm)) (dflt (Maybe Term)))`
       (`E278` SPEC `:293`)
    5. `(declare quote-arms  (-> I64 (List Value) (List KArm) (List KArm)))` and
       `(declare quote-dflt  (-> I64 (List Value) (Maybe Term) (Maybe Term)))` (`E278` SPEC
       `:302-303`), the replacements of MQ10 and MQ11
    6. in `lib/surface/pretty.chiral`, `          (true "#(unresolved)")` (`E278` SPEC `:418`), `          (true "#unresolved")` in the old column, which
       row U reads; a landed rename moves U's string with it
  - **Read the arity.** `Value`'s `v-pi` line, `Term`'s `t-pi` line
    (`lib/surface/syntax.chiral:25`) and `Neut`: four Pi fields, or five if `E260` landed; `Neut`
    at five arms. Any other shape, or a `Value` or `Term` arm count other than 11 and 17, is
    reported before going on, and the twin takes the new arm.
  - In `W`, write §4's witness to `tools/test/samples/e289/w.chiral`, U's string in the recorded mark form, compile it with the base
    binary, and run each row under a 1 s deadline: each reads its *base* column in §4. A different
    reading stops the build.
  - In `W`, write §4's three row sources to `tools/test/samples/e289/s0.chiral` to `s2.chiral`, and
    beside them in the scratchpad their controls, each the same text with two `d`s. Run each with
    one `bin/chirality check` under `tools/contain/contain.sh -m 1024`, one at a time: S0 to S2
    end at the cap, and the controls read S0's, S1's and S2's *after* texts. A different reading
    stops the build.
  - Run the check census under the base binary and keep its records. Save the `gate-check`
    baseline in `W` and record `$BASE`, the commit `W` was made at.
- **Size:** 0 lines.

### Step 1: the twin, `subsume`'s two lines, Phase 88
- **Targets and change** (step 0's numbers):
  - `lib/typing/kernel.chiral`, after line 1, the block below (P1, P2: +92 against the base):

    ```
    ; E289 (checker-core/CK49): a refusal's read-back. It matches quote-val on every
    ; arm but the closures, and enters none: a closure under k binders of its own
    ; prints as its body, an index below the local depth kept and any other read
    ; from the closure's environment. It evaluates nothing, so a refusal's evidence
    ; terminates whatever a type holds under a binder; a printed body can hold a
    ; redex quote-val would have reduced. ensure-escapes keeps quote-val.
    (declare rb-val    (-> I64 Value Term))
    (declare rb-args   (-> I64 (List Value) (List Term)))
    (declare rb-vents  (-> I64 (List VEnt) (List REnt)))
    (declare rb-neut   (-> I64 Neut (List Value) Term))
    (declare rb-spine  (-> Term I64 (List Value) Term))
    (declare rb-clos   (-> I64 I64 Clos Term))
    (declare rb-at     (-> I64 (List Value) I64 Term Term))
    (declare rb-any    (-> I64 (List Value) I64 (List Term) (List Term)))
    (declare rb-arms   (-> I64 (List Value) I64 (List KArm) (List KArm)))
    (declare rb-mb     (-> I64 (List Value) I64 (Maybe Term) (Maybe Term)))
    (declare rb-ents   (-> I64 (List Value) I64 (List REnt) (List REnt)))
    (declare rb-ratoms (-> I64 (List Value) I64 (List RfAtom) (List RfAtom)))
    (def rb-val
      (lam (lvl v)
        (case v
          ((v-type n)     (t-type n))
          ((v-pi q s d c) (t-pi q (seat (rb-clos lvl 1 (vseat-row s))) (rb-val lvl d) (rb-clos lvl 1 c)))
          ((v-lam c)      (t-lam (rb-clos lvl 1 c)))
          ((v-ne h sp)    (rb-neut lvl h sp))
          ((v-primty n)   (t-primty n))
          ((v-lit-i n)    (t-lit-i n))
          ((v-lit-s x)    (t-lit-s x))
          ((v-con dn cn a) (t-con dn cn (rb-args lvl a)))
          ((v-tcon dn a)  (t-tcon dn (rb-args lvl a)))
          ((v-refine b cns) (t-refine (rb-val lvl b) (refine-atoms lvl cns)))
          ((v-row tp es vs) (t-row tp (rb-vents lvl es) (rb-args lvl vs))))))
    (def rb-args (lam (lvl vs) (case vs (nil nil) ((cons v r) (cons (rb-val lvl v) (rb-args lvl r))))))
    (def rb-vents
      (lam (lvl es)
        (case es
          (nil nil)
          ((cons e r) (case e ((vent k l as) (cons (rent k l (rb-args lvl as)) (rb-vents lvl r))))))))
    (def rb-neut
      (lam (lvl h sp)
        (case h
          ((n-var k)    (rb-spine (t-var (- (- lvl 1) k)) lvl sp))
          ((n-global n) (rb-spine (t-global n) lvl sp))
          ((n-prim n)   (rb-spine (t-prim n) lvl sp))
          ; E278's case neutral: its arms and default as written, over its environment
          ((n-kcase s e ar d) (rb-spine (t-case (rb-val lvl s) (rb-arms lvl e 0 ar) (rb-mb lvl e 0 d)) lvl sp))
          ; E278's unresolved, as quote-neut reads it back
          ((n-unresolved) (rb-spine (t-var -1) lvl sp)))))
    (def rb-spine
      (lam (head lvl sp)
        (case sp
          ((nil) head)
          ((cons v r) (rb-spine (t-app head (rb-val lvl v)) lvl r)))))
    ; a closure whose first binder lands at level lvl, its body under k binders of its own
    (def rb-clos (lam (lvl k c) (case c ((clos env body) (rb-at lvl env k body)))))
    ; sc-at's walk. An index below depth names a binder of the body and is kept, as is
    ; every index below 0; any other is the entry (i - depth) of the environment, read
    ; back at lvl + depth, the length of the context it lands in, and not walked again.
    ; nth past the end answers what evaluation would.
    (def rb-at
      (lam (lvl env depth t)
        (case t
          ((t-var i)          (case (<i i depth) (true (t-var i)) (false (rb-val (+ lvl depth) (nth env (- i depth))))))
          ((t-type n)         (t-type n))
          ((t-pi q s d c)     (t-pi q (seat (rb-at lvl env (+ depth 1) (seat-row s))) (rb-at lvl env depth d) (rb-at lvl env (+ depth 1) c)))
          ((t-lam bd)         (t-lam (rb-at lvl env (+ depth 1) bd)))
          ((t-app f a)        (t-app (rb-at lvl env depth f) (rb-at lvl env depth a)))
          ((t-let q v bd)     (t-let q (rb-at lvl env depth v) (rb-at lvl env (+ depth 1) bd)))
          ((t-ann tm ty)      (t-ann (rb-at lvl env depth tm) (rb-at lvl env depth ty)))
          ((t-global n)       (t-global n))
          ((t-prim n)         (t-prim n))
          ((t-primty n)       (t-primty n))
          ((t-lit-i v)        (t-lit-i v))
          ((t-lit-s v)        (t-lit-s v))
          ((t-con dn cn as)   (t-con dn cn (rb-any lvl env depth as)))
          ((t-tcon dn as)     (t-tcon dn (rb-any lvl env depth as)))
          ((t-case sc arms df) (t-case (rb-at lvl env depth sc) (rb-arms lvl env depth arms) (rb-mb lvl env depth df)))
          ((t-refine base ats) (t-refine (rb-at lvl env depth base) (rb-ratoms lvl env depth ats)))
          ((t-row tp es vs)   (t-row tp (rb-ents lvl env depth es) (rb-any lvl env depth vs))))))
    (def rb-ents
      (lam (lvl env depth es) (case es (nil nil)
        ((cons e r) (case e ((rent k l as) (cons (rent k l (rb-any lvl env depth as)) (rb-ents lvl env depth r))))))))
    (def rb-ratoms
      (lam (lvl env depth ats) (case ats (nil nil)
        ((cons a r) (case a ((r-atom op oper) (cons (r-atom op (rb-at lvl env depth oper)) (rb-ratoms lvl env depth r))))))))
    (def rb-any
      (lam (lvl env depth ts) (case ts (nil nil) ((cons x r) (cons (rb-at lvl env depth x) (rb-any lvl env depth r))))))
    (def rb-arms
      (lam (lvl env depth arms) (case arms (nil nil)
        ((cons a r) (case a ((karm cn nv bd) (cons (karm cn nv (rb-at lvl env (+ depth nv) bd)) (rb-arms lvl env depth r))))))))
    (def rb-mb
      (lam (lvl env depth mb) (case mb (none none) ((some d) (some (rb-at lvl env depth d))))))
    ```

    A case neutral's arm sits under `nv` binders and its default under none, so `rb-arms` and
    `rb-mb` at depth 0 read them as `E278`'s `quote-arms` and `quote-dflt` read them, with no
    evaluation (`E278` SPEC `:385-396`; design `:343-344`).
  - **If `E260` landed:** `rb-val`'s Pi arm reads
    `((v-pi q s d c m) (t-pi q (seat (rb-clos lvl 1 (vseat-row s))) (rb-val lvl d) (rb-clos lvl 1 c) m))`
    and `rb-at`'s reads
    `((t-pi q s d c m)     (t-pi q (seat (rb-at lvl env (+ depth 1) (seat-row s))) (rb-at lvl env depth d) (rb-at lvl env (+ depth 1) c) m))`;
    the witness's `pi`, `e1-want`, `e2-want` and `lam-body` take the fifth field `(qw)` and a fifth
    pattern slot, as `E287` SPEC `:542-557` does for its own.
  - line 2 edited in place: `                           (rb-val (ctx-len c) want)`.
  - line 3 edited in place: `                           (rb-val (ctx-len c) got)))))))))`.
  - The gate: `tools/test/samples/e289/w.chiral`, new, §4's witness;
    `tools/test/samples/e289/s0.chiral` to `s2.chiral`, new, §4's row sources;
    `prog/gate-refusal-readback.chiral`, new, a raw entry module on
    `lib/evidence/gate-judge.chiral`, its entry `gate-refusal-readback-main`, its line reading
    after `prog/gate-refine-bits.chiral:57`, `:75` and `:265`, its witness compile after `:91-96`,
    its stdin run after `prog/gate-closure-dispatch.chiral:257`, and its S rows on Phase 81's
    refuse row (`prog/gate-positivity.chiral:76-80`, `:86-101`), its header listing §4's rows and
    mutants;
    `tools/test/refusal-readback.sh`, new, its front end, its `edit` copied from
    `tools/test/linear-record.sh:48-57`. `tools/test/run-tests.sh` gains, after the last phase
    line, `run_phase 88 "a refusal reads back what is built and evaluates nothing (E289)" refusal-readback.sh`.
    `tools/test/registration.sh` reads the new script; a moved reach census is recorded with
    `--record`.
- **This is the one build step.** The gate's rows read the twin, and the twin alone moves no
  row of any other phase, so the pieces ride in one commit.
- **Build, in `W`:** C1 from `W`'s `bin/chirality-bin` over
  `chirality_blob_file "lib:prog" prog/compiler.prog`, C2 from C1, each under
  `(ulimit -s unlimited; …)`, `[ -s ]` before every `cmp`; C3 and C4 only if needed, then stop.
- **Check, with `CHIRALITY_COMPILE` naming the agreeing generation:** Phase 88 green, every row
  `ok`, each mutant's red set as §4 pins it. Phase 12 green (its `e170_infer_arms.prog` calls
  `quote-val`, unchanged); Phases 14 and 18 green (their goldens build `r-mismatch` from literal
  `Term`s, design `:352-356`); Phase 75 green. The check census moves nothing. The full suite
  matches step 0's baseline plus Phase 88.
- **Promote, in `W`:** the agreeing generation to `W/bin/chirality-bin`; Phase 88 and the suite
  again with no `CHIRALITY_COMPILE`, green.
- **Land, in the shared tree,** by `E278`'s scratch-index land (`E278` SPEC `:458-491`), its seven
  checks with `L` this element's paths: `lib/typing/kernel.chiral`, `bin/chirality-bin`,
  `prog/gate-refusal-readback.chiral`, `tools/test/refusal-readback.sh`,
  `tools/test/samples/e289/w.chiral`, `tools/test/samples/e289/s0.chiral` to `s2.chiral`,
  `tools/test/run-tests.sh`, and `records/census-readings.md`
  if `--record` wrote it; mode `100755` for the front end, `100644` for every other new path; the
  message naming `E289`; `tools/test/run-tests.sh`'s foreign `run_phase 46` line carried by its
  patch. Then `git worktree remove "$W"`.
- **Size:** M. Compiler source: `kernel.chiral` 92 lines added and 2 changed (P2's diff reads
  +94 −2), 13 of them comment lines, against design §6's 70 to 90 added and 2 changed; the
  difference is the twelve declares and the two `E278` arms. The gate: 118 lines of witness (P4),
  three row sources of 6 lines each, about 100 of front end and 230 of judge, after `E287`'s
  estimate for the same form (`E287` SPEC `:335-336`) and Phase 81's refuse row; one line of
  `run-tests.sh`. One commit. Commit 1.

### Step 2: the tree reads the change
- **Targets:** `docs/elements/ledger.md:542`, `E289` to `built`, Phase 88 named, its citations
  re-pointed to the landed lines (`subsume`'s two, `quote-val`'s span and its three `clos-apply`
  lines) and its check rewritten to §4's rows and mutants with each red set as measured; the
  roster row `checker-core/CK49` (`docs/arcs/checker-core-arc.md:667`) to `built`;
  `records/lenses/problems.md` PRB-158 (`:2201`), its `owner:` line naming `E289` and Phase 88 for
  the refusal half, its `state:` to `FIXED` if `E287` has also landed, else left on `E287`'s half;
  a row appended at the end of `records/checker-core.md` with the generations' sizes, the census
  counts and the red sets. `docs/definitions/status-ledger.md` moves no rung (design `:107-108`).
  Each line re-taken by text first; `records/lenses/problems.md` edited in place, no line inserted.
- **Check:** `python3 tools/ledger-lint/ledger-lint.py` shows no new finding on these rows.
- **Land:** step 1's land over these files as `L`, each blob from `$G show "$H:F"` with this step's
  edit made in a scratch directory.
- **Size:** S, docs only. Commit 2.

**Totals:** three steps, two commits, one promotion. Compiler source about 92 lines added and 2
changed in one file.

## 4. Conformance gate

- **Baseline:** the `gate-check` baseline saved in `W` at step 0. Phase 88 absent; its paths
  absent. On the base binary (`E278` and `E279` landed, `subsume` on `quote-val`) the witness reads
  the *base* column below: G1 to G7 do not return, C, P, E1, E2 and U exit 0; S0 to S2 do not
  return.
- **Expected:** Phase 88 green on one line, every row `ok`, M0's red set empty, each mutant's red
  set as pinned; every other phase as the baseline.
- **Named phase:** 88,
  `run_phase 88 "a refusal reads back what is built and evaluates nothing (E289)" refusal-readback.sh`.
- **Form:** as `E287`'s Phase 86 (`E287` SPEC `:358-375`). The front end judges nothing. It
  writes one label file per row under its temp directory with `printf '%s'`, no newline; makes a
  fresh scratch copy of `lib/` per variant and applies the variant's one edit to
  `typing/kernel.chiral`, refused unless its needle occurs on one line and the file changed;
  resolves `tools/test/samples/e289/w.chiral` over that `lib/` and `prog` into a blob
  (`chirality_blob_file "$L:$REPO/prog"`, nothing appended); and hands the judge `cc`, `tmp`,
  `row <label> <path>` per row, `wsrc <variant> <blob>` per variant, and
  `mut <variant> <base-src> <mut-src>` per mutant. The judge compiles each blob with `cc` through
  `gj-run-argv` under a 120 s deadline, runs every row against every ELF as `exec "$0" <"$1"`
  under a 1 s deadline (`dl-ms 1000`), and reads a row `ok` on `ran exit 0` alone; a timeout, a
  signal or any other exit is red, so a divergence row reads red on "did not return the refusal"
  whether the deadline or the arena ends it (design `:384-385`). It asserts each mutant source
  differs from the base, runs M0 green, and pins each mutant's full red set over the twelve witness rows; a
  mutant whose red set is empty fails the phase. No compiler is built for a mutant: the witness
  imports `typing/kernel`, so a mutant reaches it by recompiling the witness over the edited
  `lib/`.
- **The typed-source rows.** The front end also resolves `s0.chiral` to `s2.chiral` over the
  shared `lib/` and `prog` and hands the judge `src <label> <blob>` for each. The judge compiles
  each with `cc` alone, as Phase 81's refuse row does (`prog/gate-positivity.chiral:76-80`,
  `:96-101`): `ok` when the compile exits non-zero with no output and its stderr holds the row's
  text. Its deadline is 2 s (`dl-ms 2000`): a row that returns took under 0.45 s through
  `bin/chirality check` (Q1, Q5, Q7), and S0 reached 1024 MB in 2.2 s (Q3), so a compiler that
  regressed holds about 1 GB when the deadline ends the row, under the suite's 3072 MB cap
  (`tools/contain/contain.sh:24`). These rows read the compiler under test, the candidate and then
  the promoted binary; a mutant builds no compiler, so no mutant runs them.
- **The rows.** `omega` is `(t-app h h)` with `h = (t-lam (t-app (t-var 0) (t-var 0)))`. A got is
  the variable 0 of a context binding it at the type; a want is checked by the literal 0. A G row
  exits 0 when `check` returns `r-mismatch`, 1 on success and 2 on another refusal.

| row | what | base | after |
|---|---|---|---|
| G1 | a got Pi whose codomain is `omega`, against `I64` | does not return | exit 0 |
| G2 | `I64` against a want Pi whose codomain is `omega` | does not return | exit 0 |
| G3 | a got Pi whose seat row is `omega`, against `I64` | does not return | exit 0 |
| G4 | a got `(Tag (lam omega))`, a lambda in a data type's arguments, against `I64` | does not return | exit 0 |
| G5 | a got Pi whose codomain is `#1` over the environment `[(lam omega)]`, against `I64` | does not return | exit 0 |
| G6 | a got case neutral on the first variable, one arm `omega` | does not return | exit 0 |
| G7 | the same with no arm and the default `omega` | does not return | exit 0 |
| C | G1 to G7 with `omega` replaced by `1`; exits the number of the first that fails | exit 0 | exit 0 |
| P | the refusal of `(-> (w x I64) (Tag (lam (z) 1)))` against `(-> (w x I64) (Tag (lam (z) 0)))` through `dg-doc` at width 80 equals the rendering of `quote-val`'s two terms and holds `Tag`; 4 and 5 name which failed | exit 0 | exit 0 |
| E1 | `I64` against a want Pi, codomain `(Tag (lam (z) #2))` over `[7 8]`: the expected term's lam body is `7`; 4 any other literal | exit 0 | exit 0 |
| E2 | the same in a context of one variable, `#3` over `[7, that variable]`: the body is `(t-var 2)`, the context's variable | exit 0 | exit 0 |
| U | a got `unresolved` against `I64`: the `dg-doc` text holds `#(unresolved)`, `#unresolved` in the old column (*The mark's form*) | exit 0 | exit 0 |
| S0 | typed source: an extern of type `(-> (w x I64) (Tag (lam (z) X)))` checked as `I64`, `X` the exponential body | does not return (Q3) | `load: type mismatch` |
| S1 | typed source: an `I64` extern checked as that Pi | does not return (Q4) | `load: type mismatch` |
| S2 | typed source: S0's extern inside `bx`'s argument, the refusal `solve-slots` discards | does not return (Q6) | `load: cannot infer type parameters of bx` |

`X` is `(let (d D) (D60 z))`, with `D` the term
`(the (-> (w f (-> (w y I64) I64)) (-> (w x I64) I64)) (lam (f) (lam (x) (f (f x)))))` and `D60`
the extern `s` wrapped sixty times in `(d …)`: `(d (d … (d s) …))`. Each source opens with these
four lines and holds no `compile-main`:

```
(import "prelude/prelude")
(data Tag ((k (-> I64 I64))) (tag (v I64)))
(data Box ((a (type 0))) (bx (x a)))
(extern s (-> (w y I64) I64))
```

then S0 `(extern e (-> (w x I64) (Tag (lam (z) X))))` and `(def h I64 e)`; S1 `(extern e I64)`
and `(def h (-> (w x I64) (Tag (lam (z) X))) e)`; S2 S0's `e`,
`(def h2 (-> (w y I64) I64) (lam (y) y))` and `(def b I64 (case (bx (h2 e)) ((bx v) v)))`. Each
is the design's s0, s1 or s2 (design `:297-302`) with `X` in the place of its `Ω` and no `N1`,
`N2`. Checking the extern's type evaluates nothing (Q2), so the base spends its time in the
refusal's quote, and the twin reads `X` back as written.

C exists for the base column: under `quote-val` each G row with a benign body returns the
mismatch, so a G row's failure to return on the base is the closure's evaluation. P, E1, E2 and U
pass on the base as well; they pin that the twin prints what `quote-val` prints wherever both
terminate. E1 holds two distinct literals because `nth` past the end answers `unresolved` once
`E278` lands (`stuck`, `(n-var 0)`, before it), and one literal would hide MQ8 (design `:382-383`).

`tools/test/samples/e289/w.chiral` (P4: `OK` over the twin and over the base, both on the `E278`
kernel):

```
; E289: a refusal reads back what is built and evaluates nothing. One row per
; process: the row's label arrives on stdin and the row calls the kernel's check
; on values no typed source writes. A divergence row puts omega under a closure
; of the want or the got; it exits 0 when check returns the mismatch, 1 on
; success, 2 on another refusal. A kernel that evaluates the closure to print the
; refusal does not return: the judge's deadline or the arena ends it. Row C runs
; each divergence row's control, omega replaced by 1, and exits with the number of
; the first that fails. P, E1 and E2 read what the refusal prints. 3 is an
; unknown label.
(import "prelude/prelude")
(import "ports/fd")
(import "prelude/doc")
(import "typing/diag")
(import "typing/kernel")

(def om-half Term (t-lam (t-app (t-var 0) (t-var 0))))
(def omega Term (t-app om-half om-half))
(def one-t Term (t-lit-i 1))
(def i64 Value (v-primty "I64"))
(def sig0 Sig (mk-sig nil nil nil nil nil nil nil nil nil))
(def row-empty Clos (clos nil (t-row false nil nil)))
(def one (-> Value (List Value)) (lam (v) (cons v nil)))
(def pi (-> Clos Clos Value) (lam (r c) (v-pi (qw) (vseat r) i64 c)))
(def lam-of (-> Term Value) (lam (b) (v-lam (clos nil b))))
(def tag-of (-> Term Term) (lam (b) (t-tcon "Tag" (cons (t-lam b) nil))))
; check t against want in ctx: 0 the mismatch, 1 success, 2 another refusal
(def ck-code (-> CkR I64)
  (lam (r) (case r ((ck-ok u) 1) ((ck-err m) (case m ((r-mismatch w e a) 0) (_ 2))))))
; a got: the variable 0 of a context binding it at that type
(def got-row (-> Value I64) (lam (ty) (ck-code (check sig0 (ctx-bind (qw) ty (ctx-nil)) seat-none (t-var 0) i64))))
; a want: the literal 0 checked against it
(def want-row (-> Value I64) (lam (ty) (ck-code (check sig0 (ctx-nil) seat-none (t-lit-i 0) ty))))

; the divergence rows, each with its body b: omega in the row, 1 in its control
(def g1 (-> Term I64) (lam (b) (got-row (pi row-empty (clos nil b)))))                ; a got Pi's codomain
(def g2 (-> Term I64) (lam (b) (want-row (pi row-empty (clos nil b)))))               ; a want Pi's codomain
(def g3 (-> Term I64) (lam (b) (got-row (pi (clos nil b) (clos nil (t-primty "I64")))))) ; a got Pi's row
(def g4 (-> Term I64) (lam (b) (got-row (v-tcon "Tag" (one (lam-of b))))))            ; a lambda in a got's arguments
(def g5 (-> Term I64) (lam (b) (got-row (pi row-empty (clos (one (lam-of b)) (t-var 1)))))) ; a lambda in a closure's environment
; E278's case neutral over the context's first variable, the got of the variable bound after it
(def kcase (-> (List KArm) (Maybe Term) Value) (lam (ar d) (v-ne (n-kcase (fresh 0) nil ar d) nil)))
(def got-ne (-> Value I64)
  (lam (ty) (ck-code (check sig0 (ctx-bind (qw) ty (ctx-bind (qw) i64 (ctx-nil))) seat-none (t-var 0) i64))))
(def g6 (-> Term I64) (lam (b) (got-ne (kcase (cons (karm "true" 0 b) nil) none))))  ; a case neutral's arm
(def g7 (-> Term I64) (lam (b) (got-ne (kcase nil (some b)))))                       ; a case neutral's default
(def controls-exit (-> I64 I64)
  (lam (u)
    (case (=i (g1 one-t) 0) (false 1)
    (true (case (=i (g2 one-t) 0) (false 2)
    (true (case (=i (g3 one-t) 0) (false 3)
    (true (case (=i (g4 one-t) 0) (false 4)
    (true (case (=i (g5 one-t) 0) (false 5)
    (true (case (=i (g6 one-t) 0) (false 6)
    (true (case (=i (g7 one-t) 0) (false 7) (true 0))))))))))))))))

; P: the refusal of (-> (w x I64) (Tag (lam (z) 1))) against (-> (w x I64) (Tag (lam (z) 0)))
; prints at width 80 as quote-val's terms print, both codomains read
(def p-want Value (pi row-empty (clos nil (tag-of (t-lit-i 0)))))
(def p-got Value (pi row-empty (clos nil (tag-of (t-lit-i 1)))))
(def p-text (-> Reason Str) (lam (m) (doc->str 80 (dg-doc m))))
(def p-exit (-> I64 I64)
  (lam (u)
    (case (check sig0 (ctx-bind (qw) p-got (ctx-nil)) seat-none (t-var 0) p-want)
      ((ck-ok x) 1)
      ((ck-err m)
        (let (s (p-text m))
          (case (str-eq s (p-text (r-mismatch (subj-none) (quote-val 1 p-want) (quote-val 1 p-got))))
            (false 4)
            (true (case (str-contains s "Tag") (false 5) (true 0)))))))))

; E1, E2: a want Pi against I64, its codomain (Tag (lam (z) #i)) reading an entry of
; its environment from under the inner lam; the expected term's lam body is read
(def lam-body (-> Term (Maybe Term))
  (lam (t)
    (case t
      ((t-pi q s d c) (case c ((t-tcon dn as) (case as ((cons a r) (case a ((t-lam b) (some b)) (_ none))) (nil none))) (_ none)))
      (_ none))))
(def expected-body (-> CkR (Maybe Term))
  (lam (r) (case r ((ck-err m) (case m ((r-mismatch w e a) (lam-body e)) (_ none))) ((ck-ok x) none))))
; E1: environment [7, 8], #2 reads 7
(def e1-want Value (v-pi (qw) (vseat row-empty) i64 (clos (cons (v-lit-i 7) (one (v-lit-i 8))) (tag-of (t-var 2)))))
(def e1-exit (-> I64 I64)
  (lam (u)
    (case (expected-body (check sig0 (ctx-nil) seat-none (t-lit-i 0) e1-want))
      (none 1)
      ((some b) (case b ((t-lit-i k) (case (=i k 7) (true 0) (false 4))) (_ 5))))))
; E2: in a context of one variable, environment [7, that variable], #3 reads the
; variable: index 2 under the lam and the Pi's binder
(def e2-want Value (v-pi (qw) (vseat row-empty) i64 (clos (cons (v-lit-i 7) (one (fresh 0))) (tag-of (t-var 3)))))
(def e2-exit (-> I64 I64)
  (lam (u)
    (case (expected-body (check sig0 (ctx-bind (qw) i64 (ctx-nil)) seat-none (t-lit-i 0) e2-want))
      (none 1)
      ((some b) (case b ((t-var k) (case (=i k 2) (true 0) (false 4))) (_ 5))))))

; U: E278's unresolved in a refused got prints as #(unresolved)
(def u-exit (-> I64 I64)
  (lam (u)
    (case (check sig0 (ctx-bind (qw) unresolved (ctx-nil)) seat-none (t-var 0) i64)
      ((ck-ok x) 1)
      ((ck-err m) (case (str-contains (p-text m) "#(unresolved)") (true 0) (false 4))))))

(def row-exit (-> Str I64)
  (lam (l)
    (case (str-eq l "G1") (true (g1 omega))
    (false (case (str-eq l "G2") (true (g2 omega))
    (false (case (str-eq l "G3") (true (g3 omega))
    (false (case (str-eq l "G4") (true (g4 omega))
    (false (case (str-eq l "G5") (true (g5 omega))
    (false (case (str-eq l "G6") (true (g6 omega))
    (false (case (str-eq l "G7") (true (g7 omega))
    (false (case (str-eq l "U") (true (u-exit 0))
    (false (case (str-eq l "C") (true (controls-exit 0))
    (false (case (str-eq l "P") (true (p-exit 0))
    (false (case (str-eq l "E1") (true (e1-exit 0))
    (false (case (str-eq l "E2") (true (e2-exit 0)) (false 3))))))))))))))))))))))))))
(def compile-main (=> I64 I64)
  (lam (n) (row-exit (bytes->str (read 0 16)))))
```

**The mutants.** Each is a literal patch to the scratch `typing/kernel.chiral`, the witness
recompiled over it. Every needle occurs on one line of P2's kernel and on none of `HEAD`'s, and
every mutant kernel checks with the witness (P5). The red sets are reasoned from §3's code over
each row's values; the first green run records each set, and a set that differs is reported with
each row's cause before it is pinned. MQ1 to MQ11 are the design's (`:266-276`), MQ7 to MQ11 as its
audit made them live (`:376-379`); MQ12 is this SPEC's, for the environment entry read back
through the twin.

| mutant | needle | replacement | breaks | red set |
|---|---|---|---|---|
| M0 | none | none | nothing | empty |
| MQ1 | `(rb-val (ctx-len c) got)` | `(quote-val (ctx-len c) got)` | the got quoted by evaluation | G1, G3, G4, G5, G6, G7 |
| MQ2 | `(rb-val (ctx-len c) want)` | `(quote-val (ctx-len c) want)` | the want quoted by evaluation | G2 |
| MQ3 | `(rb-val lvl d) (rb-clos lvl 1 c)` | `(rb-val lvl d) (rb-val (+ lvl 1) (clos-apply c (fresh lvl)))` | the twin applies a codomain | G1, G2 |
| MQ4 | `(seat (rb-clos lvl 1 (vseat-row s)))` | `(seat (rb-val (+ lvl 1) (clos-apply (vseat-row s) (fresh lvl))))` | the twin applies a seat row | G3 |
| MQ5 | `(t-lam (rb-clos lvl 1 c))` | `(t-lam (rb-val (+ lvl 1) (clos-apply c (fresh lvl))))` | the twin applies a lambda | G4, G5 |
| MQ6 | `(case c ((clos env body) (rb-at lvl env k body)))` | `(t-global "#closure")` | D1: a marker for every closure | P, E1, E2 |
| MQ7 | `(rb-spine (t-var -1) lvl sp)` | `(rb-spine (t-var 0) lvl sp)` | `unresolved` read back as a variable | U |
| MQ8 | `(nth env (- i depth))` | `(nth env (- (+ i 1) depth))` | the environment read one entry off | E1 (prints 8), E2 (past the end, the index `unresolved` reads back as) |
| MQ9 | `(rb-val (+ lvl depth) (nth env` | `(rb-val (+ lvl 1) (nth env` | an entry read back at the closure's level | E2 (the Pi's own binder, `(t-var 1)`) |
| MQ10 | `(rb-arms lvl e 0 ar)` | `(quote-arms lvl e ar)` | `E278`'s arms evaluated | G6 |
| MQ11 | `(rb-mb lvl e 0 d)` | `(quote-dflt lvl e d)` | `E278`'s default evaluated | G7 |
| MQ12 | `(rb-val (+ lvl depth) (nth env (- i depth)))` | `(quote-val (+ lvl depth) (nth env (- i depth)))` | an environment entry read back by evaluation | G5 |

Under MQ3 G5 returns: the codomain `#1` evaluates to `(lam omega)`, a value the twin then reads
without applying. Under MQ5 G1 and G2 return: `omega` there is a body `Term`, walked by `rb-at`.
Under MQ9 G5 returns: at depth 1 the two levels agree. Under MQ8 G5 returns: its read lands past the
end and reads back as `unresolved`. P, E1 and E2 return under MQ1 to MQ5 and MQ12, since evaluation
then read-back gives `quote-val`'s terms on bodies that terminate. C reddens under no mutant; its
work is the base column. Keeping an index below 0 has no mutant: looking it up gives the same
`unresolved` (design `:148-151`).

- **The mutant that must redden:** **MQ1**, `subsume`'s got back on `quote-val`. G1 checks the
  variable of a Pi type with codomain `omega` against `I64`: the built kernel returns the mismatch
  and the row exits 0; under MQ1 the quote applies the codomain, the row does not return, and the
  1 s deadline ends it. MQ2 is its twin on the want.
- **Done when:** Phase 88 prints one green line with 15 rows `ok`, M0's red set empty and MQ1 to
  MQ12 at their pinned sets, the check census moves nothing, and the suite otherwise equals the
  step 0 baseline, under the candidate and again under the promoted binary.

## 5. Residue and links

- **Deliberately unbuilt:**
  - The cost of the read-back on shared or redex-dropped structure, H1 (design `:141-144`): the
    walk is over the value graph unshared and prints an environment entry a redex would drop, so
    nested local closures can print exponentially more than a normal form. `checker-core/CK51`
    (`docs/arcs/checker-core-arc.md:669`), open, unminted, owns it; no live path shows the terms
    today.
  - `ensure-escapes` on `quote-val` (design §5 question 3), and its PRB-16 route, closed by `E7`.
  - The refusal `solve-slots` discards (`kernel.chiral:1342`): `E290` (`checker-core/CK50`,
    PRB-170). This element makes the discarded refusal cheap.
  - A divergent typed-source witness: none can be written after `E7` (P0), so S0 to S2 rest on
    an exponential body and the divergence rows on built values. A route `E7` leaves open would
    add one: `checker-core/CK46` (PRB-163), which shows no closed divergent term today.
  - The prior art for the fork: the design's owed `research` run (§2, *Prior art*).
- **Follow-on:** `checker-core/CK51`; `E290`; `E287`, which closes PRB-158's comparison half.
- **Related:** [[arcs/checker-core-arc]], [[arcs/parts/checker-core-CK49]],
  [[arcs/parts/checker-core-CK44]], `E278` (`checker-core/CK42`), `E279`, `E287`
  (`checker-core/CK44`), `E260` (`checker-core/CK20`), `E7` (`checker-core/CK14`), `E276`, `E290`,
  `records/lenses/problems.md` PRB-16, PRB-158, PRB-163, PRB-170, [[working-discipline]].

## Audit, SPEC level, 2026-11-08

**Verdict: PASS.** Read at `HEAD` `668a122e`. `git diff --stat fbca2573 HEAD -- lib bin/chirality-bin`
touches only `lib/protocol/render.chiral`, outside the kernel's closure for every line cited here,
and `bin/chirality-bin` is sha256 `c529ea961d037a5e…`, so every kernel line above holds at this
`HEAD`. The drafter's scratch (`e289s/`) was lost with the sandbox. Probes this pass ran on that
binary over a `git archive` of `bin`, `lib` and `prog` in
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/e289a/`, one
`bin/chirality check` at a time under `tools/contain/contain.sh -m 1024 -t 900`. Nothing was
compiled to run, so the row verdicts and red sets stay reasoned, as the SPEC says, and step 0 runs
them first.

| # | probe | result |
|---|---|---|
| Q1 | S0 with two `d`s | `load: type mismatch`, 8 MB, 0.43 s |
| Q2 | S0's extern beside `(def h I64 0)` | `OK`, 18 MB, 0.34 s |
| Q3 | S0 | killed at the 1024 MB cap, 2.2 s |
| Q4 | S1 | killed at the cap |
| Q5 | S1 with two `d`s | `load: type mismatch`, 8 MB |
| Q6 | S2 | killed at the cap |
| Q7 | S2 with two `d`s | `load: cannot infer type parameters of bx`, 9 MB |
| Q8 | §3's block less the two `E278` arms after `normalize` in `HEAD`'s kernel, both `subsume` lines moved; §4's witness less `kcase`, `got-ne`, G6, G7 and U, checked over it | `OK`, 89 MB, 1 s; the block 92 lines, 88 without the arms |
| Q9 | Q8 with an extra argument on `rb-at`'s environment read | `load: cannot apply a non-function`: the check reaches the twin |
| Q10 | MQ1 to MQ6, MQ8, MQ9 and MQ12 over Q8's kernel, each needle counted first | each needle one line; each kernel checks `OK` with Q8's witness |

**Charter.**

1. Citation truth: FIX. `sc-at` is `:1418-1437`; the refusal `solve-slots` discards is `:1342`
   (`:1338` is the slot lookup), in §1 and §5; the ledger row already cites the moved lines; the
   comment count of §3's block is 13; the line reading of `prog/gate-refine-bits.chiral` is `:57`,
   `:75` and `:265` and its compile `:91-96`; the drafter's `contain.sh` moved to
   `tools/contain/contain.sh`; `E276`'s worktree sha dropped, since it was remade. Every other
   kernel, `E278`, `E260`, `E287`, design and `records/` citation reads as quoted.
2. Code-forces honesty: FIX. The typed-source row was dropped on the reading that no typed source
   reaches a costly refusal after `E7`. Divergence needs a recursive type or a paradox, and
   `eval-term` leaves globals stuck (`kernel.chiral:724`); cost does not. Q1 to Q7 show a strictly
   positive body that exhausts 1024 MB in the refusal's quote under each of s0's, s1's and s2's
   shapes, and Q2 shows forming the type evaluates nothing, so the design's purpose for s0 to s2
   holds and the rows are restored as S0 to S2. The twin was opened against `quote-val`,
   `sc-at`, `E278`'s `quote-neut` arms and `push-args`' order: every level and index agrees
   (design `:337-347`), and each row's value reaches `subsume` through a `conv-struct` arm that
   applies no closure (`conv`'s eta test and `conv-struct`, `:771-807`; `conv-neut`, `:817-822`; `subtype`, `:910-934`).
3. Plan sizing: holds. Step 1 is one commit under the build rule; step 2 is docs.
4. Gate soundness: holds. Each mutant's needle occurs once and its kernel checks (Q10, and P5 for
   MQ7, MQ10, MQ11, which need `E278`); each red set was re-derived from §3's code over each row's
   values and agrees with §4, including MQ8's E2 reading `t-var -1` only after `E278`. S0 to S2
   read the compiler under test; their deadline and its memory bound are measured (Q3).
5. Residue: holds. `E290` is minted (`docs/elements/ledger.md:543`); `checker-core/CK51` is an
   open roster row (`docs/arcs/checker-core-arc.md:669`), named as unminted.

**Not re-run.** P2 to P4 read `E278`'s composed kernel, which went with the scratch; P3's
non-exhaustive reading follows from `rb-neut` having no `_` arm over `E278`'s five `Neut` arms
(`E278` SPEC `:293-294`). The ledger row for `E290` cites `:1338` for the drop, which is `:1342`;
that row is outside this pass's write surface and `E290`'s SPEC re-takes it.

**Prior art.** No `FD` row pins how a checker builds a conversion failure's message (§2's queries
stand); the design's owed `research` run stands and the plan leans on none of it.

**Next:** build after `E278` and `E279` land, from §3 step 0.

## The mark's form

`E295` (`docs/elements/specs/E295-refusals-text-carries-no-control-SPEC.md`; its design
`docs/arcs/parts/checker-core-CK53.md:284`, audited) closes every printer mark for a thing no source
wrote in `#(...)`, so `E278`'s `#unresolved` becomes `#(unresolved)`: a source can define a global
named `#unresolved` (PRB-192), and `(` ends an atom (`lib/surface/sexp.chiral:74-78`). `E295` may
land before or after this element, and before or after `E278`.

**The rule, shared with `E278`** (`docs/elements/specs/E278-stuck-case-own-neutral-unresolved-SPEC.md`,
its section of this name). This element's build prints the form `lib/surface/pretty.chiral` prints at
its step 0. With `E295` landed, either before `E278` or after it and re-pinning `E278`'s line, row U,
step 0's item 6 and the witness stand as written, the `#(...)` column below. Without it, step 1
writes the old column in their place, and `E295`'s step 1 re-pins row U's string in
`tools/test/refusal-readback.sh` and `tools/test/samples/e289/w.chiral` (the order table's `E289` row in
`E295`'s SPEC §3). The word `unresolved` stays open to the author's veto (`E278` SPEC decision 6;
`checker-core-CK53.md:284`), and a renaming moves both columns.

**The check, at step 0, after `E278`'s landing is confirmed.**
`git grep -cF '(true "#(unresolved)")' HEAD -- lib/surface/pretty.chiral` reports 1 and
`git grep -cF '(str-cat "#(" (str-cat (i64->str i) ")"))' HEAD -- lib/surface/pretty.chiral` reports
2: the `#(...)` column. `(true "#unresolved")` reports 1 and `(str-cat "#" (i64->str i))` reports 2:
the old column. Any other reading, a below-0 arm in one form beside fallbacks in the other among
them, stops the build and is reported with the lines found.

| text | `#(...)` column, `E295` landed | old column |
|---|---|---|
| step 0's item 6, the line row U reads | `          (true "#(unresolved)")` | `          (true "#unresolved")` |
| row U, what the `dg-doc` text holds | `#(unresolved)` | `#unresolved` |
| the witness's U, its comment and its string | `#(unresolved)`, `"#(unresolved)"` | `#unresolved`, `"#unresolved"` |

Neither column's string occurs in the other column's mark, so a witness written in the wrong column
reads U red on the base binary at step 0 and stops the build there. MQ7 reads `unresolved` back as
`(t-var 0)`, which prints as the context's name or as the index fallback (`#(0)`, `#0`), neither mark, so it reddens U in either column.

⚑ *2026-11-08, revisited against `E295` (`records/checker-core.md` CK-20): this SPEC and its catalog
row read `#unresolved` at the order table, step 0's item 6, row U, the witness's U and MQ8
(`:103`, `:159`, `:397`, `:526-531`, `:569`); `E295` makes every mark `#(...)`, and those lines now
carry the `#(...)` column under the rule above.*
