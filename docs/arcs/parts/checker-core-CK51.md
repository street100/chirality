---
row: checker-core/CK51
arc: checker-core
title: a refusal's read-back spends a weight budget, so its evidence is bounded on every path, shown or dropped
kind: law
origin: new
req: 3, 6
status: draft
updated: 2026-11-08
---

# checker-core/CK51: a refusal's read-back spends a weight budget, so its evidence is bounded on every path

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

Read at `HEAD` `f05fa943`; `lib/` and `bin/` in the working tree are `HEAD`'s (`git status`
lists neither). Every probe is one `bin/chirality check` under its automatic 1024 MB
containment, sources and scripts under
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/ck51/`.
Nothing was compiled to run.

## 1. The obligation

- **The row:** building a refusal's evidence costs work bounded by a constant on every path. After
  `E289`, `subsume`'s two types are read back by `rb-val` (`docs/elements/specs/E289-refusal-reads-back-what-built-SPEC.md:181-274`),
  which evaluates nothing and walks the value graph unshared. A value whose graph is linear in the
  source can unfold to a term exponential in it, so the read-back exhausts memory on a refusal the
  rule claims. The row as rostered (`docs/arcs/checker-core-arc.md:669`) names laziness, "built
  only when the message is shown"; §4 and §5 weigh it against a bound and take the bound.
- **Serves:** requirement 3 of [[arcs/checker-core-arc]] (`docs/arcs/checker-core-arc.md:155`),
  "A rule the tree records as refusing refuses every case it claims to refuse": probes d40 and c40
  (§7) end at the 1024 MB cap where `subsume` claims `type mismatch`. Requirement 6 (`:178`)
  through the gate in §6; the roster cell reads 6.
- **Goal:** [[goals/self-hosting]], condition 5 (the arc's own), and [[goals/enforcement]]
  through the arc's second line, as `CK49` serves them (`docs/arcs/parts/checker-core-CK49.md:33-34`).

## 2. What the tree holds

- **Bank:** none holds the judgment or its refusals (`docs/arcs/checker-core-arc.md:68`, "No bank
  holds a refraction of the judgment itself"); `CK49` searched `docs/banks/*.md` for `r-mismatch`,
  `quote-val` and `subsume` and found nothing (`docs/arcs/parts/checker-core-CK49.md:38-45`). The
  printing side is [[banks/render]] residue 3 (`docs/banks/render.md:309-312`), `dg-doc` reached by
  nothing, owned by `display-calculus/A1` (`docs/arcs/display-calculus-arc.md:211`). The position
  is in [[banks/attack-position]]: Shard 2, the formatter, and Shard 1's growth class (§5a). This
  row adds a bound to one function; it adds no concept a bank would hold, so no bank is built.

**The read-back at `HEAD` and after `E289`.**

| what | where | reached by |
|---|---|---|
| `quote-val`, 11 arms, `clos-apply` at the row, codomain and lambda | `lib/typing/kernel.chiral:865-880`, `:869`, `:871`, `:872` | `subsume`'s refusal, `:1171-1173`; `ensure-escapes`, `:1456`; `normalize`, `:900`, no caller |
| `r-mismatch`, two `Term`s | `lib/typing/diag.chiral:130` | built once under `lib` and `prog`, `kernel.chiral:1171` |
| `dg-msg`'s mismatch arm, reads the subject alone | `diag.chiral:331`, `:335` | every egress (`docs/arcs/parts/checker-core-CK49.md:80`) |
| `dg-doc`'s mismatch arm, prints both terms | `diag.chiral:598-616` | nothing under `lib` or `prog` (`git grep -n dg-doc HEAD -- lib prog`, empty outside `diag.chiral`) |
| `E289`'s twin `rb-val` and eleven helpers, `subsume`'s two lines moved onto it | `E289` SPEC `:181-286`, audited, unbuilt | `subsume` alone |
| `E289`'s residue naming this row | `E289` SPEC `:594-598` | |
| a `Value` | `kernel.chiral:25-35`; `(clos (env (List Value)) (body Term))` at `:37` | strict evaluation, so a let-bound value is one cell however often it is read |
| a pair carrier | `(pair (fst A) (snd B))`, `lib/prelude/prelude.chiral:20-21` | the kernel imports the prelude |
| an identity test on values | none: `git grep -i` for `ptr-eq`, `eq-ptr`, `phys-eq`, `same-ref`, `addr-of` under `lib/prelude`, `lib/typing` and `erase.chiral` returns nothing | |

**Where the unshared walk costs.** Two routes, both measured on `HEAD`'s `quote-val` (§7), both
read through `E289`'s twin from its text:

| route | `HEAD`, `quote-val` | after `E289`, `rb-val` |
|---|---|---|
| a data value shared by `let` in a type index, `(nd a a)` nested `N` deep (d) | quotes `2^N` constructor nodes: peak 16, 36, 132, 520 MB at `N` 16, 18, 20, 22; `N` 40 killed at 1024 MB in 2.3 s | the same: `rb-args` over `v-con`'s arguments (`E289` SPEC `:210`, `:214`) walks each shared argument per occurrence |
| local closures in a type index, each reading the last twice (c) | evaluates `2^N` applications to the normal form `z`: peak 6, 10, 28, 104, 391 MB at `N` 16 to 24; `N` 40 killed in 1.7 s | prints `2^N` nodes where the normal form is one: each free index reads its entry back (`E289` SPEC `:244`) and the entry's body reads the next entry twice. `CK49`'s H1 (`docs/arcs/parts/checker-core-CK49.md:141-144`) |

`CK49` named route c alone. Route d needs no closure, so H1 is live at `HEAD` and survives `E289`
unchanged; `E289` moves route c from evaluation to read-back and leaves its size exponential.

**Who builds a refusal and drops it.** On every live path the terms are built and dropped
(`dg-msg`, above). `E290` keeps the refusals `solve-slots` meets as slot and refusal pairs and
drops a pair when a later field solves its slot (`docs/elements/specs/E290-constructor-arguments-refusal-reaches-user-SPEC.md:24-33`),
so a program builds at most one refusal per constructor argument beside the one it reports.

**The size a type has.** Over the 6,467 `def`, `declare` and `extern` forms under `lib/` and
`prog/` with a written type, the largest type is 55 s-expression nodes (`row-lub`,
`lib/typing/effect-row.chiral`) and the median 6 (`ck51/scripts/typesize.py`, 2026-11-08).

**The printer the terms reach.** `pp-term` prints a `t-global` as its name (`lib/surface/pretty.chiral:328`)
and a `t-lit-s` through `pp-quote` (`:332`, `:275-278`), which builds an escaped copy per
occurrence; a row entry's label prints as its text (`:375-376`), and a case arm prints one fresh
name per pattern variable (`pp-arm-go`, `:412-421`); the binder prefix is `x` repeated one past the longest free name when any free name is
`x` and digits (`:191-198`, `:218-223`). `E278` makes an index below 0 print `#unresolved`
(`docs/elements/specs/E278-stuck-case-own-neutral-unresolved-SPEC.md:72`). The reader ends an atom
at whitespace, `(`, `)`, `"` and `;` and nowhere else (`lib/surface/sexp.chiral:72-78`): a source
name can begin with `#` (probe h, `(def #elided I64 1)` checks `OK`) and can hold a control byte
(probe x, §7). Every global, extern and constructor name enters as a symbol the reader built:
`handle-def`, `handle-declare` and `handle-extern` take no other name form
(`lib/surface/parse.chiral:630-646`, `:693-698`, `:746-751`), constructors likewise (`:612-618`),
and `resolve` makes a `c-global` only from a name in the signature (`lib/surface/surface.chiral:182-195`),
so no source spells a name holding `(` (probe m, §7).

**The ledger.** `docs/definitions/status-ledger.md:216` records the kernel as the trusted judgment
and says nothing of what a refusal costs. No rung moves.

**Prior art.** `records/findings.md` at `f05fa943`: `pp.maxSteps`, `deepTerms`, `print_depth`,
`ofLazy`, `MessageData`, `hash-cons` and `hashcons` return nothing, and `CK49`'s queries stand
(`docs/arcs/parts/checker-core-CK49.md:110-116`). Known and **unpinned**: Lean 4 bounds a printed
expression by `pp.maxSteps` and elides deep subterms under `pp.deepTerms`, and defers a message's
printing (`MessageData.ofLazy`); OCaml's toplevel bounds a printed value by `#print_depth` and
`#print_length`; Rocq has `Printing Depth`. Each bounds the printer; this tree's read-back is the
printer's input and evaluates nothing, so a bound on it bounds everything the refusal does. Owed
research: the four mechanisms pinned, beside `CK49`'s owed run.

## 3. The delta

Built: nothing bounds the read-back. `quote-val` today and `rb-val` after `E289` each walk the
value graph unshared, so a refusal's cost is the size of the unfolded tree, and §7's d40 and c40
reach the cap where the rule claims `type mismatch`. No live path shows the terms, and every one
builds them.

**The delta is a weight budget the read-back spends, on every path.** `rb-val` and its helpers
take a remaining weight and return it beside the term. A node spends 1; a node carrying a string
(`t-lit-s`, `t-global`, `t-prim`, `t-primty`, `t-con`, `t-tcon`, a case arm's constructor name, a
row entry's label; `lib/surface/syntax.chiral:19`, `:31-40`) spends 1 more per byte of it; a case
arm spends 1 more per pattern variable, since each prints a name (§2); a refinement atom spends 1.
The first node heavier than the weight that remains is replaced whole by one elision marker and
the weight drops to 0, so the weight stays between 0 and the budget and no string is cut. At 0
every helper returns at once: a term helper the marker, a list of terms its end after one marker,
and a list of arms, row entries or refinement atoms its end after one element whose term is the
marker and whose name, where it has one, is the marker's, so every cut shows where it falls. The
term is the preorder prefix of the unfolded tree that fits, and no list is walked past the cut.
`subsume` reads `want` with at most half the budget and `got` with what `want` left, so one refusal spends at most one budget and each side keeps its head unless that head alone outweighs its share.

**What it bounds, and what stays outside.**

- The read-back's term is linear in the budget on every path: each node kept is one allocation,
  at most one marker stands per term position or list a kept node holds, and the term shares a
  literal's `Str` without copying it. Its work is that, plus one `nth` walk per environment read
  (`E289` SPEC `:244`), each no longer than an environment the checker already built; no sharing
  multiplies it.
- `dg-doc`'s printed text is linear in the budget for every part but the binder prefix: a prefix
  as long as the longest `x`-like free name repeats at each binder, and both are counted in one
  budget, so that part is at most about a quarter of the budget squared in bytes (2048 binders
  under a 2048-byte prefix). A printer's limit, `E181`'s file, named in §5.
- The comparison before the refusal walks the same graph unshared on success and failure alike:
  probe s24 (§7) checks `OK` in 2.6 s at 14 MB and s40 ran 428 s of CPU at 2 MB before it was
  stopped. That cost is the comparison's, and `ensure-escapes`' `quote-val` on a success path is
  the judgment's normal form, which a budget would change into a different verdict. Both are
  outside this row and registered as a hole (§5, question 7).
- No verdict moves: no judgment reads `r-mismatch`'s terms (`docs/arcs/parts/checker-core-CK49.md:349-356`).

**Verdict:** a real delta.

## 4. The shapes

### Shape A: build the terms only when shown (the row as rostered)
- **Form:** `r-mismatch` carries two suspended read-backs, `(-> I64 Term)` fields closed over the
  values, which `dg-doc` forces; `dg-msg` never does. `CK49`'s Shape A (`docs/arcs/parts/checker-core-CK49.md:157-167`)
  over the twin, so forcing terminates.
- **Costs:** a function-typed field in `Reason`, `diag`'s first; the three fixtures that build
  `r-mismatch` from `Term`s rewritten (`tools/test/arity.sh:213`, `tools/test/samples/e157_diag.prog:54`,
  `tools/test/samples/e158_doc.prog:149`; `CK49`'s list at `docs/arcs/parts/checker-core-CK49.md:353-355`
  adds `tools/test/doc.sh:398`, an `r-relayed`, and `tools/test/pretty.sh:593`, a grep);
  `E289`'s G rows read the constructor alone (`E289` SPEC `:457-462`), so under A no G row forces a
  read-back and MQ1 to MQ5 and MQ10 to MQ12 read green, an empty red set the phase fails on
  (`:367-368`); every G row re-taken to force. A `Reason` stops being data: `diag` keeps evidence
  structured by design (`lib/typing/diag.chiral:538-542`, `:552-557`).
- **Forbids:** the cost on a dropped path only. The first consumer of `dg-doc`
  (`display-calculus/A1`) prints d40 and c40 at the cap again, so H1 moves to that row.

### Shape B: a weight budget in the read-back
- **Form:** §3's delta. The twin's twelve functions thread an `I64` and return `(Pair Term I64)`
  (`prelude.chiral:20-21`), one constant `rb-budget`, one marker, and the atoms of `refine-atoms`
  (`lib/typing/kernel.chiral:1570-1574`) charged one each. The marker is a `t-global` whose
  name holds `(`, spelled `#(elided)`: no source can name it, since the reader ends an atom at `(`
  (`sexp.chiral:72-78`), and it differs from `E278`'s `#unresolved`, which an index below 0 prints
  and which a source global named `#unresolved` prints too (probe h's form). `pretty.chiral`
  prints it through its `t-global` arm with no edit.
- **Costs:** `E289`'s block rewritten, about 92 lines growing by 50 to 80, every multi-child arm a
  nested `case` on the pair; `subsume`'s two lines. `E289`'s Phase 88 patches the twin's text:
  MQ3 to MQ12 spell lines this rewrites, so their needles and replacements are re-taken to the
  threaded text, each red set kept, since each mutant puts evaluation or a wrong index back and
  evaluation is outside the budget. MQ1 and MQ2 spell `subsume`'s two lines, which now chain the
  weight from `want` to `got`, so they are re-taken too. P, E1, E2 and U stay green: their terms
  weigh far under the budget.
- **Forbids:** a read-back heavier than the budget on any path; a printed type past half the
  budget while the other side is heavy, which elides evidence beyond 37 times the largest written
  type (§2).

### Shape C: preserve sharing
- **Form:** print each closure's referenced environment entries once, as `t-let`s over its body.
- **Costs:** a de Bruijn shift per inserted binder; the printed form changes for every closure.
- **Forbids:** a closure's own fan-out. Route d has no closure and stays at the cap (d40, §7), and a
  closure reading two earlier entries re-prints both inside each other, a Fibonacci growth. Sharing
  across the graph needs an identity test, which the tree lacks (§2), or structural hashing, whose
  cost is the unshared walk itself.

### Shape D: A and B together
- **Form:** suspended read-backs taking the budget as their argument, so the shower picks it.
- **Costs:** both A's and B's.
- **Forbids:** B's, and the bounded read-back on a dropped path. That saving is at most one budget
  per refusal built, and a program builds at most one refusal per constructor argument beside the
  one it reports (§2), so it is a constant factor.

## 5. The call

- **Chosen:** Shape B. It is the shape under which a refusal's cost is bounded whether or not the
  message is shown, and the tree makes the bound total: the twin evaluates nothing, so a budget on
  its own recursion bounds all its work, which `CK49` found impossible over `quote-val`
  (`docs/arcs/parts/checker-core-CK49.md:172-176`). A bounds the dropped path and hands H1 to
  `display-calculus/A1`; C misses route d; D adds A's costs for a constant factor. The deviation
  from the rostered text is by the principle that a substrate bound beats a convention the next
  consumer must keep (`PRINCIPLES.md` §5, as [[banks/attack-position]] orders its holds,
  `docs/banks/attack-position.md:45-55`).

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | build the terms lazily, as the row reads | RESOLVED: no | §4 A and D; the obligation is the bound, and laziness leaves the shown path unbounded |
| 2 | the unit | RESOLVED: weight, 1 per node and atom plus a string's bytes | nodes alone bound the term and leave a shared literal printed once per occurrence, a copy each (`pretty.chiral:275-278`) |
| 3 | the budget | RESOLVED: 4096 | 74 times the largest written type in `lib/` and `prog/` and about 680 times the median (§2), 37 times at the half `want` may take; one constant, so the SPEC re-takes it by text |
| 4 | the marker | RESOLVED: `(t-global "#(elided)")`; a cut list of arms, row entries or atoms ends in one element whose term is that marker and whose name, where it has one, is `#(elided)` | no source can name it (`sexp.chiral:72-78`), so no source spells an element holding it; `E278`'s index below 0 stays `#unresolved`; `pretty.chiral` unedited |
| 5 | one budget per refusal or per side | RESOLVED: one; `want` reads with at most half, `got` with what `want` left | the bound is per refusal; `want` is printed first (`diag.chiral:612`, `:615`), and a `want` that spent the whole budget would print `got` as the marker alone, a refusal that names no actual type (rows W5, W6) |
| 6 | the prefix's quadratic part of the printed text | RESOLVED: a named limit | bounded by about budget²/4 bytes, from `pp-safe-prefix`'s rule (`pretty.chiral:218-223`), `E181`'s file and outside the kernel; the read-back stays linear |
| 7 | the comparison's and `ensure-escapes`' unshared walks | registered: PRB-183, owned by `checker-core/CK54` (`docs/arcs/checker-core-arc.md:672`) | s20 to s40 (§7); the comparison's and the judgment's, outside this row |
| 8 | the order against `E289` | RESOLVED: after it | this row rewrites `E289`'s block (§6, *Composition*) |

### 5a. The position sweep

The read-back builds a term that `dg-doc` formats, so the row sits in Shard 2 and draws Shard 1's
growth class; it writes no bytes into a buffer, so Shard 1's buffer classes do not reach it. CWE
lines are `CVCWECSV`'s.

| class | CWE | today, at `file:line` | held by, in this shape |
|---|---|---|---|
| a run-time string read as directives (Shard 2) | 134 (`:115`) | rendering is the `Doc` algebra and reads no string as directives (`docs/banks/attack-position.md:90-95`) | construction, unchanged: the marker is a term printed as `d-text` |
| unbounded growth from input (Shard 1's growth row, `docs/banks/attack-position.md:76`) | 407 (`:352`), 400 (`:345`), 770 (`:622`), 1325 (`:907`) | `quote-val` and, after `E289`, `rb-val` unfold the graph: d40 and c40 at the cap (§7) | construction: the read-back stops at the budget and walks no list past the cut; gate: §6's rows and MB1 to MB8 |
| a weight computed by wrapping arithmetic | 190 (`CVCWECSV:165`) | none | construction: a node's weight is compared before it is spent, so the remaining weight stays in 0 to 4096; a string's byte count is under the 64 GiB arena reserve (`lib/lowering/compile-emit.chiral:50`, `docs/definitions/bug-classes.md:74`), so `1 + len` stays inside `I64` |
| an elided output a reader takes for a source name, or a partial term for a whole one | 116 (`:99`) | `#unresolved` and `#i` print as text a source global can spell (probe h) | construction for this row's marker: `#(elided)` holds `(`, and a cut list of arms, row entries or atoms ends in an element holding it (§3). `E278`'s spelling is a limit on its file, named in PRB-182 |
| control bytes from a source reaching the terminal (Shard 3, **unswept**) | 150 (`:128`), 117 (`:100`) | live: `load: unknown name zz` ESC `[2Jzz` printed raw (probe x); `pp-esc1` escapes four bytes and passes the rest (`pretty.chiral:259-266`) | outside this row, unwidened: the read-back passes a string's bytes unchanged or elides the string whole, so it adds no byte and cuts no escape, and the marker is nine printable bytes. Registered as PRB-182, owned by `checker-core/CK53` (`docs/arcs/checker-core-arc.md:671`), which sweeps Shard 3 first |

Two classes the sweep finds that [[bug-classes]] lacks: unbounded growth on the checker's own
inputs (407, 400) and control sequences reaching a terminal (150). Both go to the register.

## 6. The mint packet

- **Elements:** one. The budget, the marker and the threaded twin are one property of one
  read-back.
- **Not `direct`:** the gate is new and Phase 88's needles move. `design-to-spec` follows the mint.
- **Band:** `UNASSIGNED`. The checker-core arc reserves no block (`docs/arcs/checker-core-arc.md:25`).
- **Catalog row:**
  `| E<NN> | **A refusal's read-back spends a weight budget**: E289's rb-val and its helpers in lib/typing/kernel.chiral thread a remaining weight and return (Pair Term I64); a node spends 1, a string-bearing node 1 more per byte, a case arm 1 more per pattern variable, a refinement atom 1; the first node heavier than what remains reads back as (t-global "#(elided)"), a name no source can spell, and every helper returns at once after it; subsume reads want with at most half of one budget of 4096 per refusal and got with what want left. diag and pretty unchanged; ensure-escapes keeps quote-val | law | how a checker bounds a printed term; research owed on Lean 4's pp.maxSteps, pp.deepTerms and MessageData.ofLazy, OCaml's print_depth and print_length, Rocq's Printing Depth | PAPER | H1 of checker-core/CK49: the read-back walks the value graph unshared, so a type linear in its source refuses at 2^N cost; probes d40 (shared data, live at HEAD) and c40 (nested local closures) reach the 1024 MB cap where subsume claims type mismatch | SH |`
- **Ledger row:**
  `| E<NN> | kernel | design | A refusal's read-back spends a weight budget: E289's twin (E289 SPEC block, after normalize at lib/typing/kernel.chiral:900) threads an I64 weight, elides past the budget as #(elided), budget 4096, want at most half; subsume's two lines (:1172-1173 at HEAD) read from one budget; about 50 to 80 lines over E289's 92 | checker-core/CK51 | SH |`
- **Size:** 1 source file beside the gate. `lib/typing/kernel.chiral`: `E289`'s block rewritten,
  about 50 to 80 lines added, 2 changed in `subsume`. Basis: 11 multi-child arms across `rb-val`
  and `rb-at` each gain a nested `case` on the pair (`E289` SPEC `:204`, `:246-260`), the six list
  helpers thread the weight, plus one guard per entry function and the constant.
- **The gate:** a native phase of its own on `E289`'s Phase 88 form (`E289` SPEC `:355-379`): one
  witness ELF per variant, the row on stdin, a 1 s deadline, the typed-source rows compiled by the
  compiler under test at a 2 s deadline. Rows:

  | row | what | before (`E289` built) | after |
  |---|---|---|---|
  | D | typed source d40: an extern of type `(T a40)`, `a40` from `(nd a a)` nested 40 deep, checked as `I64` | killed at the cap | `load: type mismatch` |
  | C | typed source c40: an extern of type `(Tag (lam (z) (d40 z)))` over 40 nested local closures, checked as `I64` | killed at the cap | `load: type mismatch` |
  | DC, CC | D and C at depth 2 | `load: type mismatch` | `load: type mismatch` |
  | W1 | built values: a got `v-tcon` over a `v-con` graph shared 40 deep, against `I64` | does not return | exit 0, the mismatch |
  | W2 | W1's refusal through `dg-doc`: the text holds the head line `dg-doc` prints for the refusal's subject, `expected I64`, `actual (T` and `#(elided)`, and is under a fixed byte bound | does not return | exit 0 |
  | W3 | against `I64`, a got of string-free nodes whose read-back weighs exactly what `want` leaves prints no marker, and one heavier by 1 prints one | red: no marker exists | exit 0 |
  | W4 | a got holding one shared 1 MB string 4096 times as a literal and 4096 times as a row entry's label, through `dg-doc`: the text is under the bound | does not return | exit 0 |
  | W5 | a `want` heavier than the budget against a light `got`: the text holds `want`'s head constructor and `got` whole, with no marker in it | exit 0 | exit 0 |
  | W6 | `want` and `got` each weighing 3000 of string-free nodes: each term holds one marker | red: no marker exists | exit 0 |
  | W7 | a got whose first argument outweighs the budget and whose argument list holds 100,000 more, through `dg-doc`: the text is under the bound | red: the text past the bound | exit 0 |
  | W8 | a got case neutral whose one arm binds 100,000 pattern variables, through `dg-doc`: the text is under the bound; with W9, one row per kind, a case's arms, a row's entries and a refinement's atoms each cut as the term's last part: the actual term holds the marker | red: the text past the bound; W9 red: no list marker | exit 0 |

  D, C, DC and CC read the compiler under test, and no mutant runs them, as Phase 88's S rows
  (`E289` SPEC `:371-379`). Red sets below are reasoned from the rows; the SPEC pins them by the
  first green run.

  **The mutant that must redden:** **MB1**, the weight never spent (the decrement removed): W1,
  W2 and W4 do not return; W3, W6, W7, W8 and W9 red. **MB2**, the comparison before spending
  removed: the same set. **MB3a**, a literal spends 1 alone, and **MB3b**, a label spends
  nothing: W4 does not return. **MB4**, the comparison read one off: W3. **MB5**, `want` given the
  whole budget: W5 and W6. **MB6**, `got` given a fresh budget: W6. **MB7**, a list helper walking
  on at 0: W7. **MB8**, a pattern variable spending nothing: W8 and W9. **MB9**, a cut list's marker
  element dropped: W9. About 160 to 200 lines of witness and judge plus three row sources, after
  `E289`'s estimate for the same form (`E289` SPEC `:320-325`).
- **Composition, in the build order on `kernel.chiral` and `diag.chiral`.** This row reads the end
  state below and builds after `E289`.

  | element | touches what this row reads or edits | this row re-takes |
  |---|---|---|
  | `E276` (building) | `ensure-escapes`, which keeps `quote-val`; two `Judg` arms in `diag.chiral` (`E276` SPEC `:68`, `:259`) | the line shift |
  | `E277` | `infer-app2`, above `subsume`; a `Judg` arm | the line shift |
  | `E278` with `E279` | `Neut`'s `n-kcase` and `n-unresolved`, which `rb-neut` reads (`E289` SPEC `:226-229`); `#unresolved` in `pretty.chiral` | `rb-neut`'s two arms threaded; the marker spelled apart from `#unresolved` |
  | `E286`, `E291` | `check-against` and `con-with-targs`, away from `subsume` and the twin | the line shift |
  | `E289` | the twin block, `subsume`'s two lines, Phase 88's twelve mutants | **required first**: the whole block threaded; `subsume`'s two lines; Phase 88's MQ1 to MQ12 needles and replacements re-taken to the threaded text, red sets kept: MQ3 to MQ12 spell the twin's lines, and MQ1 and MQ2 `subsume`'s, which now chain one weight from `want` to `got` |
  | `E290` | `solve-slots` keeps refusal pairs (`E290` SPEC `:29-33`) | nothing: each kept refusal is bounded by the same budget |
  | `E287`, after `E260` and `E278` | the comparison sites, away from the twin | the line shift |
  | `E260` | the fifth Pi field | `rb-val`'s and `rb-at`'s Pi arms carry `m`, as `E289` SPEC `:279-284` writes them |

  The build edits neither `diag.chiral` nor `pretty.chiral`.
- **Roster cell,** for the arc's owner: the scaffolder moved `docs/arcs/checker-core-arc.md:669`
  from `open` to `designed`. Its text names laziness; the mint's catalog row carries §5's shape.
- **Related:** `E289` (`checker-core/CK49`), `E278`, `E290` (`checker-core/CK50`), `E260`
  (`checker-core/CK20`), `display-calculus/A1`, [[banks/render]], [[banks/attack-position]],
  `records/lenses/problems.md` PRB-158, PRB-182, PRB-183.

## 7. Probes

At `HEAD` `f05fa943`, `bin/chirality-bin` as tracked. Each is one `bin/chirality check`, contained
at 1024 MB; peaks are `contain.sh`'s. Sources in `ck51/p/`.

| # | source, abridged | verdict | means |
|---|---|---|---|
| d16 to d22 | `(data Tr () (lf) (nd (l Tr) (r Tr)))`, `(data T ((p Tr)) (mk-t (v I64)))`, `(extern e (T (let (a0 (lf)) (let (a1 (nd a0 a0)) … aN))))`, `(def h I64 e)` | `type mismatch`, peak 16, 36, 132, 520 MB, 0.34 to 0.70 s | the refusal's quote doubles per level |
| d40 | the same at 40 | **killed, 1024 MB, 2.3 s** | route d |
| d0e | d40's extern beside `(def h I64 0)` | `OK`, 15 MB | forming the type is linear |
| c16 to c24 | `(data Tag ((k (-> I64 I64))) (tag (v I64)))`, `(extern e (Tag (let (d1 (the … (lam (x) x))) (let (d2 (the … (lam (x) (d1 (d1 x))))) … (lam (z) (dN z))))))`, `(def h I64 e)` | `type mismatch`, peak 6, 10, 28, 104, 391 MB | the quote evaluates `2^N` applications |
| c40 | the same at 40 | **killed, 1024 MB, 1.7 s** | route c; under `E289` it prints `2^40` nodes instead |
| ce20 | c20's extern beside `(def h I64 0)` | `OK`, 14 MB | forming the type evaluates no body |
| s20 to s24 | d's extern checked as its own type `(T aN)` | `OK`, 0.47, 0.74, 2.56 s, 14 to 18 MB | the comparison walks the graph unshared, in time |
| s40 | the same at 40 | stopped after 428 s of CPU at 2 MB resident | PRB-183 |
| h | `(def #elided I64 1)`, `(def g I64 #elided)` | `OK` | a source name can begin with `#` |
| x | `(def g I64 zz` ESC `[2Jzz)` | `load: unknown name zz\033[2Jzz`, the byte raw on stderr | PRB-182 |
| m | `(def #(elided) I64 1)`; `(extern #(elided) I64)`, at `41f4cb7a` | `load: (def name ty body) or (def name body)`; `load: (extern name ty)` | the reader splits the marker's spelling into `#` and a list |
| d40, d16, d40e | regenerated from d's row at `41f4cb7a`, `lib/` unchanged since `f05fa943` (`git diff --stat`) | d40 **killed, 1024 MB, 1.4 s**; d16 `type mismatch`, 15 MB; d40e `OK`, 17 MB | H1 live at `HEAD` with no closure |

**Next:** `pipeline-audit` at DESIGN level on this file, then `python3 tools/pack/pack.py checker-core/CK51 --mint`.

⚑ *2026-11-08, `records/checker-core.md` CK-17: §3 ended a cut list of arms, row entries or refinement atoms with no marker, so a partial case, row or refinement printed as complete (PRB-184, `E292`'s row W8). Such a list now ends in one element holding the marker (`:122-124`, §5 question 4, §5a's CWE 116 row, §6's W8 and W9 row and MB9), and `E292`'s SPEC carries the change.*
