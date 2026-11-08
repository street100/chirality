---
row: checker-core/CK49
arc: checker-core
title: a failed comparison does not evaluate its operands to print them: `subsume`'s refusal quotes both types, evaluating every closure in them (`lib/typing/kernel.chiral:1166-1169`), and `check` prints only "type mismatch" and drops the quoted terms, so a divergent codomain diverges even when the comparison failed first (`docs/arcs/parts/checker-core-CK44.md`, probe r3). `r-mismatch` holds `Term`s (`lib/typing/diag.chiral:130`) and `diag` cannot hold a `Value`, since the kernel imports it. PRB-158's second half
kind: law
origin: new
req: 3, 6
status: audited
updated: 2026-11-08
---

# checker-core/CK49: a refusal reads back what is built and evaluates nothing

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

Read at `HEAD` `fdf09c5a`. Code was read with `git show HEAD:`; the working tree carries
other lanes' edits. Probes in §7.

## 1. The obligation

- **The row:** building a refusal's evidence evaluates nothing. When `subsume`'s comparison
  answers `false`, the two types it puts into `r-mismatch` are read back from the values
  already in hand without applying any closure, so the refusal terminates whatever term a
  type holds under a binder, and costs a walk over the two values and no evaluation.
- **Serves:** requirement 3 of [[arcs/checker-core-arc]], "A rule the tree records as refusing
  refuses every case it claims to refuse": while PRB-16 stands, probes s0, s1 and s2 (§7)
  exhaust 600 MB where the rule claims a refusal, and `E287` cannot reach them, since the
  comparison has already stopped (`docs/arcs/parts/checker-core-CK44.md` §3, *What the delta
  cannot reach*). `CK44` serves the same requirement over the comparison's route; this row
  serves it over the refusal's. Requirement 6, "Every rule this arc's elements ship has a root
  that exercises it and a phase that dispatches that root", through the gate in §6.
- **Goal:** [[goals/self-hosting]], condition 5 (the arc's own), and [[goals/enforcement]]
  through the arc's second line.

## 2. What the tree holds

- **Bank:** none holds the judgment or its refusals. The arc says so
  (`docs/arcs/checker-core-arc.md:68`, "No bank holds a refraction of the judgment itself"),
  and a grep of `docs/banks/*.md` for `r-mismatch`, `quote-val` and `subsume` returns nothing.
  The one shard that touches this row is the printing side: [[banks/render]] residue 3
  (`docs/banks/render.md:309-312`), "`dg-doc` ... has no consumer outside its own file", owned
  by `display-calculus/A1`. This row adds no concept a bank would hold: it is a property of one
  read-back function and its one refusal site, so no bank is built, as `CK44` decided for the
  comparison (`docs/arcs/parts/checker-core-CK44.md:38-43`).

**Where a quote evaluates.** `quote-val` (`lib/typing/kernel.chiral:861-876`) evaluates at
exactly three arms, each through `clos-apply` (`:764-765`, `eval-term` on the closure's body):
a Pi's row at `:865`, a Pi's codomain at `:867`, a lambda's body at `:868`. Every other arm,
and `quote-args` (`:859`), `quote-vents` (`:877-882`), `quote-neut` and `spine->apps`
(`:883-894`) and `refine-atoms` (`:1566-1570`, with `sym-atoms` at `:1563-1565`), is
first-order over values already built. A `Clos` is `(clos (env (List Value)) (body Term))`
(`:37`): the body is still a `Term`, and the environment holds values.

**Who quotes after a failed comparison.** Three `quote-val` calls outside its own family
(`git grep quote-val HEAD -- lib prog`):

| site | when it runs | after a failed comparison |
|---|---|---|
| `subsume`, `kernel.chiral:1166-1169` | `subtype` answered `false`; quotes `want` then `got` into `r-mismatch` | **yes, the only one** |
| `ensure-escapes`, `:1452` | every branch-inferred type, success path included; the quoted term is the input to `ub-at` and `sc-at` | no: the judgment's own evaluation |
| `normalize`, `:896` | a helper with no caller under `lib`, `prog` or `tools` | no |

The other refusals after a comparison quote nothing: `finish-tcon` (`:1256-1258`) and the
loader's two `conv` refusals (`lib/module/loader.chiral:619-620`, `:631-632`), as the `CK44`
audit measured (`docs/arcs/parts/checker-core-CK44.md:94-101`). The loader's extern redeclare
(`loader.chiral:639`) carries `(dc-ty (core->term tyc))`, a conversion of source, with no value
quoted. `r-mismatch` is constructed once under `lib` and `prog` (`kernel.chiral:1167`); the
other three constructions are gate fixtures over hand-built `Term`s
(`tools/test/arity.sh:213`, `tools/test/samples/e157_diag.prog:54`,
`tools/test/samples/e158_doc.prog:149`).

**Where the quoted terms go.** `r-mismatch` is `(what Subject) (expected Term) (actual Term)`
(`lib/typing/diag.chiral:130`), and `diag` imports `surface/syntax` for `Term`
(`diag.chiral:55`) while the kernel imports `diag` (`kernel.chiral:21`), so `Reason` cannot
name `Value`, which the kernel defines (`kernel.chiral:25-35`). Two renderers read a `Reason`:

| renderer | reads the terms | live callers at `HEAD` |
|---|---|---|
| `dg-msg`, `diag.chiral:331`, mismatch arm `:335` | no: `(dg-mismatch-msg w)` reads the subject alone | every egress: `lib/lowering/compile-front.chiral:514` (`bin/chirality check` prints `load: ` and this), seven in `lib/surface/parse.chiral` (`:664`, `:683`, `:707`, `:760`, `:783`, `:792`, `:895`), `lib/typing/kernel-core.chiral:60` (outside the closure), and two programs, `prog/e186-capture-fields.prog:284` and `prog/e256-closure-dispatch.prog:74` |
| `dg-doc`, `diag.chiral:576`, mismatch arm `:598-616` | yes: both through `pp-of` over one `pp-safe-prefix` | none under `lib` or `prog`; gate fixtures only (`tools/test/doc.sh:398`, `tools/test/pretty.sh:593`) |

So on every live path the quoted terms are built and dropped. A refusal is also absorbed on one
search path: `solve-slots` (`kernel.chiral:1323-1338`) infers a constructor argument to solve a
type parameter and, on `tc-err`, moves on (`:1338`). The argument's refusal, quote included, is
computed and discarded, and the program's reported reason is another one (probe s2c: `cannot
infer type parameters of bx`).

**Where the evaluated values come from.** `want` reaches `subsume` from `check`'s fall-through
arms (`kernel.chiral:1145-1157`), as the caller's value; `got` comes from `infer`, and an
application's `got` is a codomain instantiated by `clos-apply` (`infer-app`, `:1084`). The
kernel holds no substitution over `Term` (the arc's G2 row, `docs/arcs/checker-core-arc.md`
§3), so an instantiated type has no source `Term`. Two de Bruijn walkers cover all seventeen
`Term` arms: `ub-at` (`kernel.chiral:1385-1412`) asks whether an index in a band occurs, and
`sc-at` (`:1414-1433`, with `sc-ents`, `sc-ratoms`, `sc-any`, `sc-arms`, `sc-mb` to `:1446`)
rewrites, shifting free indices down for `ensure-escapes`; it is the rewriting template.

**What the composing elements change.**

| element | its record | touches this row's site |
|---|---|---|
| `E287` (`checker-core/CK44`, minted) | `docs/elements/catalog.md:718` | no; it sequences the comparison and stops there, and hands the quote here (`docs/arcs/parts/checker-core-CK44.md:222`) |
| `E278` | `docs/elements/specs/E278-stuck-case-own-neutral-unresolved-SPEC.md`, audited | **yes, `quote-neut`**: it adds `n-kcase`, read back by `quote-arms` and `quote-dflt`, which call `eval-term` per arm and on the default (`:385-396`), two more evaluating arms; and `n-unresolved`, read back as `t-var -1` (`:387`), which `pp-name-at` prints as `#unresolved` (`:162`). Its own row agrees that "a refused comparison with a case neutral evaluates its arms to print them" (`:71`). Its step 0 reports, before going on, any landed change to `quote-neut` (`:275-276`) |
| `E7` (`checker-core/CK14`) | `docs/elements/specs/E07-strict-positivity-over-components-SPEC.md`, audited | no; once built, no typed source writes PRB-16's closed divergent term (`docs/arcs/parts/checker-core-CK44.md:107`) |
| `E260` (`checker-core/CK20`) | `docs/elements/specs/E260-closure-linear-SPEC.md`, audited, unbuilt | the Pi gains a fifth field, `(v-pi q s d c m)`; any new read-back arm spells `v-pi` at the base's arity (`docs/arcs/parts/checker-core-CK44.md:114`) |

**The ledger.** `docs/definitions/status-ledger.md:215` records the kernel as the trusted
judgment and says nothing about what a refusal evaluates. No rung moves.

**Prior art.** Queries over `records/findings.md` for `lazy`, `MessageData`, `heartbeat`,
`fuel`, `glued` and `error message` match no row on how a checker builds a conversion
failure's message. How Lean 4 defers an expression's pretty-printing inside a message, its
heartbeat bound on evaluation, how Idris 2 quotes values into a `CantConvert`, and that Agda
and Rocq carry syntax in their errors, are known and **unpinned**; this is returned as owed
research. The call in §5 leans on none of it: the tree's own `Clos` keeps its body as a `Term`,
which settles that a closure can be printed without entering it.

## 3. The delta

Built: nothing. `subsume`'s refusal applies every closure in both types, measured with
`HEAD`'s binary: a Pi checked against `I64` (s0), `I64` checked against a Pi (s1), and the same
refusal inside an inferred constructor argument (s2) each exhaust 600 MB in 1.1 to 1.4 s, where
the same source with a benign codomain refuses in 0.25 s (s0c, s1c, s2c). s1 shows the `want`
side quotes as the `got` side does; s2 shows it on a refusal the program never reports.

**The delta is a read-back that enters no closure, and `subsume`'s two calls moved onto it.**
For a closure it prints the body with the environment's values read back in place of the free
indices, so `(Tag (lam (z) Ω))` prints as written and is not run. Three arms at `HEAD` (row,
codomain, lambda body), five once `E278` lands (its arms and default). `diag` is unchanged:
`r-mismatch` keeps two `Term`s.

**What this adds after `E278`, `E287` and `E7`.**

- **After `E7`,** no typed source builds a closed divergent term (PRB-16), so s0 to s2 can no
  longer be written. The refusal's termination stops depending on that: it holds for every
  term, including one through a route `E7` leaves open (`checker-core/CK46`, PRB-163), and the
  gate witnesses it on values built directly.
- **Cost on refused programs.** Today every refused check normalizes both types fully under
  every binder, and the result is dropped on every live path (§2). After this row the refusal
  evaluates nothing; its walk visits the two values and their closure bodies once each per
  occurrence. Not measured: there is no instrument for evaluation steps, and this run builds
  nothing. A limit: the walk is over the value graph unshared, and it prints an environment
  entry that a redex in the body would drop, so on some terminating input it prints more than
  `quote-val` did, exponentially more for nested local closures each reading the last twice.
- **After `E287`,** a refusal costs the comparison's prefix up to its first failed step plus
  this read-back. That is the rule this row writes into the kernel: **a refusal never runs more
  evaluation than the comparison did**, held here as its strongest case, zero.
- **With `E278`,** a stuck case prints as its source arms and `unresolved` still prints as
  `#unresolved`: the twin's `n-unresolved` arm reads back as `t-var -1`, and an index below 0
  in a body prints the same kept or looked up, since `nth` walks past the end to `unresolved`
  (§5 question 4).

**Verdict:** a real delta.

## 4. The shapes

### Shape A: quote lazily
- **Form:** `r-mismatch` carries two suspended quotes, `(-> I64 Term)` fields closed over the
  values (data fields of function type exist: `(data Tag ((k (-> I64 I64))) ...)` checks in
  every probe). `dg-msg` never forces them; `dg-doc` forces both.
- **Costs:** a function-typed field in `Reason`, `diag`'s first; the three gate fixtures that
  build `r-mismatch` from `Term`s (§2) rewritten; every `Reason` consumer that compares or
  serializes reasons meets a closure.
- **Forbids:** evaluation on the dropped path only. The printed path still applies every
  closure, so the first consumer of `dg-doc` ([[banks/render]] residue 3,
  `display-calculus/A1`) re-opens the divergence and the full normalization. The rule of §3
  fails whenever the message is shown.

### Shape B: quote with fuel and a truncation marker
- **Form:** `quote-val` takes a budget and prints a marker, a global spelled like `E278`'s
  `#unresolved`, when it runs out.
- **Costs:** the divergence in s0 is inside one `clos-apply`, in `eval-term` (§2), so a budget
  on `quote-val`'s own recursion bounds nothing. The budget has to thread through `eval-term`,
  the evaluator every judgment shares: a second evaluator mode in the trusted kernel.
- **Forbids:** an unbounded print, and still evaluates up to the bound on every refusal,
  dropped or shown. The rule of §3 holds only up to the bound.

### Shape C: carry the source `Term`s
- **Form:** `subsume` passes the `Term`s that produced `want` and `got`.
- **Costs:** an application's `got` is instantiated by `clos-apply` (`kernel.chiral:1084`) and
  the kernel has no substitution (§2), so no source exists for it; `want` pushed into an
  argument is the same. Coverage would be partial, with a fallback for the rest that is one of
  the other shapes.
- **Forbids:** nothing it covers evaluates, and it covers a subset.

### Shape D: read back without entering a closure
- **Form:** a twin of `quote-val` that matches it on every arm but the closure arms. A closure
  `(clos env body)` under a binder at level `lvl` prints as `body`, with a free index `i` at
  local depth `d` (`i > d`) replaced by the twin's read-back of `(nth env (- i (+ d 1)))` at the
  level `lvl + d + 1`, the level of the position it lands at, and every index at or below `d`,
  and every index below 0, kept. Generally a body under `k` binders (1 for a row, a codomain or
  a lambda; `nv` for an `E278` arm; 0 for its default) is walked on `sc-at`'s template with
  `depth` from `k`: an index below `depth` is kept, any other reads `(nth env (- i depth))`
  back at `lvl + depth`. The level arithmetic of read-back places each value correctly, so no
  shift is needed; an inserted read-back is not walked again; the lookup is the kernel's `nth`,
  so an index past the environment prints what evaluation would give. `subsume`'s two
  calls move to the twin. Two forms:
  - **D1:** print a marker for each closure.
  - **D2:** print the instantiated body as above.
- **Costs:** about 70 to 90 lines in `kernel.chiral` for D2 (the twin's arms, its list
  helpers, an instantiation walk on `sc-at`'s template), 2 lines changed in `subsume`, about 6
  more once `E278` lands. A printed type can hold an unreduced redex where `quote-val` printed
  its normal form. D1 is about 15 lines and prints `(-> (w x I64) #closure)`, losing the
  codomain, which is often the difference itself (r1c in `CK44`'s §7 differs only there).
- **Forbids:** any evaluation on the refusal path, printed or dropped. D1 also forbids
  printing what differs, which `E158` grades as evidence survival (`tools/test/doc.sh:13`).

## 5. The call

- **Chosen:** Shape D2. It is the only shape under which the refusal terminates and costs no
  evaluation on every path, shown or dropped, and the tree settles that it is possible: a
  `Clos` keeps its body as a `Term` (`kernel.chiral:37`), and `sc-at` (`:1414-1433`) is the
  walker it is built on. A suspends the evaluation to the moment someone reads the message; B
  needs a second evaluator; C covers a subset; D1 drops the evidence `E157` made ride along
  (`diag.chiral:596-597`).

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | does a refusal's evidence evaluate | RESOLVED: no, it is read back from built values | requirement 3 (`docs/arcs/checker-core-arc.md`, *requirements*): a refusal that does not terminate is no refusal. §3's rule |
| 2 | do the printed types stay normal forms | RESOLVED: no, closure bodies print instantiated and unreduced | no live consumer prints them (§2, [[banks/render]] residue 3); the Phase 14 and Phase 18 goldens are over hand-built `Term`s (`e158_doc.prog:149`, `pretty.sh:593`) and do not move |
| 3 | does `ensure-escapes` move to the twin | RESOLVED: no | its quote feeds `ub-at` and `sc-at` (`kernel.chiral:1452-1455`), a judgment that needs the normal form, since an unreduced redex can mention a binder its normal form drops. That evaluation is the judgment's, and PRB-16's route through it is `E7`'s |
| 4 | `E278`'s `n-kcase` and `n-unresolved` | RESOLVED: the twin covers both, whichever lands second re-takes `quote-neut` | `E278`'s step 0 reports a landed change to `quote-neut` before going on (SPEC `:275-276`); if `E278` lands first, this element's step 0 takes its five arms. The twin's `n-unresolved` arm reads back `t-var -1`, which prints `#unresolved` (`E278` SPEC `:162`); the instantiation keeps an index below 0 by `sc-at`'s own test, and looking it up would print the same, since `nth` walks past the end to `unresolved` (SPEC `:72`) |
| 5 | the order against `E287` and `E7` | RESOLVED: independent | `E287` edits the comparison, this edits the read-back and two lines of `subsume`'s `false` arm; `E287`'s site list holds no line of `subsume` (`docs/elements/ledger.md:540`). The gate builds values directly and needs no PRB-16, so it outlives `E7` |
| 6 | the absorbed refusal in `solve-slots` (`kernel.chiral:1338`) | DEFERRED to `checker-core/CK50` (`docs/arcs/checker-core-arc.md:668`, PRB-170), opened at `6b07777f` | this row makes the discarded refusal cheap; that the argument's own mismatch is replaced by `cannot infer type parameters` (s2c) is a diagnostic defect of its own |

### Prior art for the fork

Unpinned (§2). Lean 4 defers printing and bounds evaluation by heartbeats, which are Shapes A
and B; Agda and Rocq carry syntax in errors, which is C where the kernel is syntax-based.
Shape D's printing of a closure as its body under its environment is the readback of an
environment machine's closure. Owed research: how Lean 4 and Idris 2 build a conversion
failure's message, and whether either reads back without evaluating.

## 6. The mint packet

- **Elements:** one. The twin and the two moved calls are one property of one refusal; the
  `n-kcase` arms join it or `E278` per §5 question 4.
- **Not `direct`:** the gate is new. `design-to-spec` follows the mint.
- **Band:** `UNASSIGNED`. The checker-core arc reserves no block
  (`docs/arcs/checker-core-arc.md`, *reserved element block*).
- **Catalog row:**
  `| E<NN> | **A refusal reads back what is built and evaluates nothing**: subsume's r-mismatch takes want and got through a read-back twin of quote-val in lib/typing/kernel.chiral that enters no closure: a Pi's row and codomain, a lambda's body, and once E278 lands a stuck case's arms and default, print as their body Terms with the environment's values read back at the free indices; indices below 0 are kept and n-unresolved reads back as t-var -1, so unresolved still prints as #unresolved. diag is unchanged. ensure-escapes keeps quote-val | law | how a dependently typed checker builds a conversion failure's message; research owed on Lean 4's deferred message printing and heartbeats and on Idris 2's CantConvert | PAPER | PRB-158's second half: subsume's refusal applies every closure in both types after the comparison failed, a full normalization per refused check and, while PRB-16 stands, a route into its divergence that E287 cannot reach (probes s0, s1, s2) | SH |`
- **Ledger row:**
  `| E<NN> | kernel | design | A refusal reads back what is built and evaluates nothing: subsume (lib/typing/kernel.chiral:1166-1169) moves off quote-val (:861-876, which applies closures at :865, :867, :868) onto a twin that instantiates each closure's body with its environment read back, about 70 to 90 lines; five closure arms once E278 lands | checker-core/CK49 | SH |`
- **Size:** 1 source file beside the gate. `lib/typing/kernel.chiral` about 70 to 90 lines
  added and 2 changed. Basis: the twin mirrors `quote-val`'s 11 arms and its 4 helpers (§2),
  the instantiation walk mirrors `sc-at`'s 17 arms and 5 helpers (`:1414-1446`), and the
  kernel's recursive defs each take a declare (`E278` SPEC `:68`). Inside the closure, so the
  BUILD RULE runs. **The gate:** a native phase per `records/author-calls.md:546`, on `E276`'s
  Phase 73 template (`E278` SPEC `:77`): a witness importing `typing/kernel` that builds values
  directly, with `omega = (t-app h h)`, `h = (t-lam (t-app (t-var 0) (t-var 0)))`, closed
  under a Pi's codomain, a Pi's row, a `v-lam` in a constructor's arguments, a value in a
  closure's environment, and once `E278` lands a stuck case's arm and default; one row per site
  calling `subsume` through a refused check, each in its own process so one divergence cannot
  hide another, and a control per row with a benign body. A golden row prints
  `dg-doc` over the refusal of `(-> (w x I64) (Tag (lam (z) 1)))` against
  `(-> (w x I64) (Tag (lam (z) 0)))` at width 80 and reads both codomains. Two golden rows read
  the environment, each a `want` Pi built directly against `I64`, its codomain body
  `(Tag (lam (z) #i))` reading an entry from under the inner `lam`: E1, environment
  `[(v-lit-i 7) (v-lit-i 8)]` and `#2`, prints `7`; E2, in a context of one variable,
  environment `[(v-lit-i 7) (fresh 0)]` and `#3`, prints that variable's name. E1 has two
  distinct literals because `nth` past the end is `stuck`, `(n-var 0)`, E2's variable again. While PRB-16 stands,
  s0, s1 and s2 (§7) are three more rows under `bin/chirality check`, reading `type mismatch`,
  `type mismatch` and `cannot infer type parameters of bx`. About 11 witness-only mutants. About
  140 to 180 lines, on `E278`'s gate (9 mutants, about 120 to 160 lines).
- **The mutant that must redden:** **MQ1**, `subsume`'s `got` field back on `quote-val`
  (`kernel.chiral:1169`). The row checking a Pi of codomain `omega` against `I64` returns the
  refusal under the built kernel, and under MQ1 the witness does not finish and the bounded
  runner kills it. **MQ2** is the `want` field (`:1168`), its twin. **MQ3** to **MQ5** put
  `clos-apply` back in the twin's codomain, row and lambda arms. **MQ6** is D1, a marker for
  every closure: the golden row loses both codomains and reddens. **MQ7** (with `E278`) reads the
  twin's `n-unresolved` back as `(t-var 0)`: a row with `unresolved` in a refused type stops
  printing `#unresolved`. Keeping an index below 0 in a body has no mutant: looking it up prints
  the same (§5 question 4). **MQ8** reads the environment one entry off: E1 prints `8`.
  **MQ9** reads an entry back at the closure's level `lvl + 1` and not where it lands: E2 prints
  the Pi's own binder. **MQ10** and **MQ11** (with `E278`) put `eval-term` back in the twin's arm and default.
- **Roster cell,** for the arc's owner: the scaffolder moved `docs/arcs/checker-core-arc.md:667`
  from `open` to `designed`.
- **Related:** `E287` (`checker-core/CK44`), `E278`, `E7` (`checker-core/CK14`), `E260`
  (`checker-core/CK20`), `checker-core/CK46` (PRB-163), `display-calculus/A1`,
  [[banks/render]], `records/lenses/problems.md` PRB-158, PRB-16.

## 7. Probes

At `HEAD` `fdf09c5a`, `bin`, `lib` and `prog` from `git archive HEAD` under
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/ck49/tree/`,
`bin/chirality-bin` sha256 `2de4de90b5a1519b…`. Each probe is one `bin/chirality check` under
`timeout 20` and a 600 MB resident-size watchdog (`ck49/scripts/run.sh`, `ck49/scripts/wd.py`,
taken from `CK44`'s); sources in `ck49/p/`. Nothing compiled was run.

Every probe opens with PRB-16's accepted pair `N1`, `N2`, `(data Tag ((k (-> I64 I64))) (tag
(v I64)))` and `(data Box ((a (type 0))) (bx (x a)))`. `Ω` is `CK44`'s, under an unapplied
lambda at a function-typed index, so loading never evaluates it (`CK44` r0).

| # | source, abridged | verdict | means |
|---|---|---|---|
| s0 | `(extern e (-> (w x I64) (Tag (lam (z) Ω))))`, `(def h I64 e)` | **killed, 637 MB, 1.1 s** | `CK44`'s r3, re-run: the comparison fails at once and the `got` quote applies the codomain |
| s0c | s0 with `(lam (z) 1)` | `load: type mismatch`, 0.24 s | control; the quoted terms are dropped |
| s1 | `(extern e I64)`, `(def h (-> (w x I64) (Tag (lam (z) Ω))) e)` | **killed, 626 MB, 1.4 s** | the `want` quote does the same |
| s1c | s1 with `(lam (z) 1)` | `load: type mismatch`, 0.28 s | control |
| s2 | s0's `e`, `(def h2 (-> (w y I64) I64) (lam (y) y))`, `(def b I64 (case (bx (h2 e)) ((bx v) v)))` | **killed, 626 MB, 1.3 s** | the refusal inside `solve-slots`' inference of `bx`'s argument (`kernel.chiral:1338`) quotes too |
| s2c | s2 with `(lam (z) 1)` | `load: cannot infer type parameters of bx`, 0.25 s | control: the argument's mismatch was absorbed and another reason reported |
| s3 | s0's `e`, `(def h (-> (w x I64) (Tag (lam (z) Ω))) e)` | **killed, 653 MB, 1.1 s** | no refusal: the comparison of two equal codomains enters `Ω` (`CK44` r1's eta). The comparison's route, `E7`'s; this row does not change it |
| s3c | s3 with `(lam (z) 1)` on both sides | `OK`, 0.58 s | control |

s0, s1 and s2 isolate the refusal's route: in each the comparison fails at its first step, a
Pi against a non-Pi, before any codomain is compared (`CK44` §3). s3 marks the edge of the row:
once a comparison succeeds through a divergent term, the divergence is the comparison's.

## 8. Design audit, 2026-11-08

`pipeline-audit` at DESIGN level, at `HEAD` `6b07777f`. `bin`, `lib` and `prog` are unchanged
since `fdf09c5a`, the commit §2 read; `bin/chirality-bin` from `git show HEAD:` is sha256
`2de4de90b5a1519b…`. Every probe is one `bin/chirality check` over a `git archive` of `bin`,
`lib` and `prog` in
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/ck49a/`,
under `timeout 20` and a 600 MB resident-size watchdog. Nothing was compiled to run.

**Verdict: PASS**, with the FIXes below and no blocking FLAG. The flip is not run here: this
pass writes the design alone, and `--mint` writes the catalog, the ledger and the arc.

**§7's probes, re-run.** s0, s1, s2 and s3 killed at 604 to 615 MiB in 1.1 to 1.7 s; s0c and
s1c `type mismatch`, s2c `cannot infer type parameters of bx`, s3c `OK`, each under 0.5 s.
Each verdict is the one §7 records. One more, s0e, s0's `extern` beside `(def h I64 0)`, is
`OK` in 0.34 s, so s0's divergence is in `h`'s check and not in forming `e`'s type.

**The twin terminates on every `Value`.** It evaluates nothing, so its recursion is structural.
Each arm recurses on sub-values: `v-pi`'s domain, `v-ne`'s spine, `v-con`'s and `v-tcon`'s
arguments, `v-refine`'s base, `v-row`'s entries and variables; `refine-atoms` reads levels
only (`kernel.chiral:1563-1570`) and is shared. A closure arm walks its body `Term`, finite, and
at a free index reads back one entry of the closure's own environment, a sub-value of the value
being read. Values are built by a strict evaluator and hold no cycle, so the measure (value,
then term position) falls at every call. `E278`'s `n-kcase` holds a scrutinee, an environment,
arm bodies and a default, the same three kinds; `n-unresolved` is a leaf. `E260`'s fifth Pi
field is a `Qty`, read first-order.

**No capture, no mis-shift.** Values carry levels and `Term`s indices. At a position under
`depth` binders of the body, the context is `lvl + depth` long, so an entry read back there
gives each of its neutrals the index `lvl + depth - 1 - k` with `k < lvl`, which is at least
`depth`: it never names a binder of the body. A kept index below `depth` names one, and the
closure's own binder lands at level `lvl`, which `clos-apply`'s `(fresh lvl)` names. This is
`quote-val`'s arithmetic, checked arm by arm: a row, codomain or lambda at `depth` 1; an
`E278` arm at `nv`, whose fields `push-args` lays last-first (`E278` SPEC `:66`), as a kept
index reads them; a default at 0 (`E278` SPEC `:395-396`). `sc-at` is the right template:
its `(<i i depth)` test keeps every index below 0 as well. §4 said "at the current level",
which read as the closure's level; that is the one wrong reading, so it is spelled out and
convicted (FIX, MQ9).

**Output unchanged where today's terminates.** `r-mismatch`'s terms are read only by `dg-doc`
(`diag.chiral:598-616`), and no caller under `lib` or `prog` renders `dg-doc`; every other arm
over a `Reason` (`diag.chiral:155`, `:204`, `:221`, `:236`, `:273`, `:288`, `:335`) ignores
them. So `check`'s output moves only where today's run is killed. The Phase 14 and 18 goldens
build `r-mismatch` from literal `Term`s (`tools/test/arity.sh:213`,
`tools/test/samples/e157_diag.prog:54`, `tools/test/samples/e158_doc.prog:149`,
`tools/test/doc.sh:398`, `tools/test/pretty.sh:593`), and no gate expects a refusal to
diverge, so no golden moves.

**`ensure-escapes` stays on `quote-val`.** It runs on success paths and its term feeds `ub-at`
and then `eval-term` (`kernel.chiral:1449-1455`). An unreduced body can mention a branch binder
its normal form drops, so the twin there would refuse well-typed programs: a judgment change,
outside this row.

**Position sweep.** The twin builds a `Term` for a printer; it formats no bytes and crosses
nothing. Its one index is the evaluator's `nth`, with the evaluator's past-the-end answer, so
it reads no entry evaluation would not.

**FIXes.** §2, two walkers over seventeen `Term` arms, not one over sixteen: `ub-at`
(`:1385-1412`) beside `sc-at` (`:1414-1433`, helpers to `:1446`); `normalize` has no caller;
`dg-msg`'s callers gain `prog/e186-capture-fields.prog:284` and
`prog/e256-closure-dispatch.prog:74`, both reading the subject alone. §3, the `E278` bullet:
keeping an index below 0 is not load-bearing, since `nth` walks past the end to `unresolved`
(`E278` SPEC `:72`), and before `E278` no `Term` holds one; the cost bullet names the
unsharing limit. §4 D, the read-back level is `lvl + depth` where the entry lands, the walk is
general over `k` binders, an inserted read-back is not walked again. §5, `sc-at`'s span;
question 4 as §3; question 6 points at `checker-core/CK50` (PRB-170), opened at `6b07777f`.
§6, `quote-val` has 11 arms; `sc-at` with its helpers is `:1414-1446`; MQ7 as written was
equivalent under `E278`, so it is the twin's `n-unresolved` arm; MQ8 ran on nothing, since the
golden reads no environment, so rows E1 and E2 are added; MQ9 for the landing level; MQ10 and
MQ11 for `E278`'s arm and default; about 11 mutants; the catalog row says why `unresolved`
prints.

**Notes for the SPEC.** E1 needs two distinct entries: at `HEAD` `nth` past the end is `stuck`,
`(n-var 0)`, which in E2 is the context's variable again and would hide MQ8. A divergence row
may end by arena exhaustion before the deadline; the red verdict is "did not return the
refusal". The rows reach `subsume` through `check`'s fall-through arms (`:1145-1157`), with
`want` or a context entry's type built directly.

**Prior art.** No `FD` row pins how a checker builds a conversion failure's message;
§2's queries stand. The research §5 owes stands, and the call does not lean on it.

**Next:** `python3 tools/pack/pack.py checker-core/CK49 --mint`, then `design-to-spec`.
