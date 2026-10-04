---
row: checker-core/CK27
arc: checker-core
title: a refinement operator outside the closed set is refused where the parser reads it, and the operator travels as a SymOp from there on
kind: law
origin: new
req: 1, 3, 6
status: blocked
updated: 2026-10-03
---

# checker-core/CK27: a refinement operator outside the closed set is refused, and the operator travels as a SymOp

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** the operator slot of `(refine base (op operand)...)` is a closed
  set. A token outside it is refused when the unit loads, and the refusal names
  the token and the allowed set. No token reaches the decision procedure as
  not-equal unless it is the one not-equal spelling. PRB-106's `(= 0)` is the
  first case refused.
- **Serves:** requirement 3 of [[arcs/checker-core-arc]], "A rule the tree
  records as refusing refuses every case it claims to refuse"
  (`docs/arcs/checker-core-arc.md:155`). Requirement 1, every refusal read by
  an assertion (`:142`), and requirement 6, a root and a phase per rule
  (`:178`), govern the gate.
- **Goal:** [[goals/enforcement]] conditions 1, 2 and 4, through the
  [[bug-classes]] row *a refinement whose operator silently changes meaning*,
  obligation DP.c, whose owner cell names this row
  (`docs/definitions/bug-classes.md:440`). DP.c is "no surface form carries two
  meanings" (`:381`). The author, 2026-10-03: *"everything we can enforce
  pre-crypto is enforced"*.

## 2. What the tree holds

Measured 2026-10-03 against HEAD `273e2df`.

- **Bank:** none holds this. [[banks/INDEX]] lists no bank for refinement or
  for surface spelling. The concept is one map from a token to a five-arm sum,
  written at one site and inverted at two, all inside the compiler's closure.
  It has no shards elsewhere, so no bank is built for it.

### The probes

Each a two-def program over `prelude/prelude`: `(def f (-> (refine I64 (OP 0))
I64) (lam (x) x))` and a `compile-main` calling `(f V)`, through
`bin/chirality check`.

| OP | `(f 5)` | `(f 0)` | reads as |
|---|---|---|---|
| `=` | OK | `load: cannot prove refinement` | not-equal. **PRB-106 reproduces** |
| `<>` | OK | refused | not-equal |
| `!=` | OK | refused | not-equal |
| `=<` | OK | refused | not-equal, a typo |
| `frob` | OK | not run | not-equal |
| `>=` | OK | OK; `(f -1)` refused | at-least |
| `5`, a number in the slot | `load: bad refinement atom` | | refused by the parser |

`bin/chirality run` on the `=` program with `(f 5)` exits 5. A closure over a
not-equal refined value, `(def mk (-> (refine I64 (<> 0)) (-> I64 I64)) (lam (d)
(lam (x) (+ x d))))` with `((mk 3) 4)`, checks OK and runs to 7.

### The corpus

A sexp mirror of `lib/surface/sexp.chiral` (`;` comments, strings with `\X`
escapes, parentheses) over every tracked file in the three extensions
`bin/chirality-resolve.sh:65` names plus `.prog`: 423 files. It counts the
operator of every atom of every `(refine base atom...)`.

| operator | atoms |
|---|---|
| `>` | 7 |
| `<` | 5 |
| `>=` | 4 |
| `<=` | 0 |
| any not-equal spelling, `=`, or anything else | 0 |

Sixteen atoms in seven files: `lib/memory/mem-linear.chiral:27`,
`lib/ports/sock.port:69`, `lib/runtime/proc.chiral:28`, `:42`, `:43`,
`prog/demo/_ref.chiral:1`, `prog/demo/_ref2.chiral:1`,
`prog/e197-recording-sweep.prog:97`, `:100`, `prog/unit/recording.chiral:50`,
`:51`. One file is unreadable by design,
`tools/test/samples/shape-census-unreadable.chiral`. Shell heredocs under
`tools/test/` add three `>` atoms (`tools/test/recording.sh:52`, `:264`;
`tools/test/pretty.sh:191`). `.planning/FORM-INVENTORY.md`'s refine section
counted the same sixteen, `>` 7, `<` 5, `>=` 4.

The human tier teaches a not-equal spelling at eleven sites, all `<>`:
`docs/examples/_CHEATSHEET.md:73`, `docs/examples/E24-i64-arith.md:98`, `:140`,
`:143`, `:147`, `:164`, `:189`, `docs/elements/specs/E24-i64-arith-SPEC.md:26`,
`:82`, `docs/implementation/README.md:324`, `records/spec-tier-triage.md:367`,
`:454`. Two design documents write `(= 56)` meaning equality,
`docs/examples/E34-elf-writer.md:184` and
`docs/elements/specs/E34-elf-writer-SPEC.md:167`: today that type would hold
every value but 56.

### Compiler source

The compiler's blob, `chirality_blob_file "lib:prog" prog/compiler.prog`, is
18,091 lines. The mirror finds **one atom, `>`**, at blob line 11960, which is
`lib/ports/sock.port:69`. **No compiler source writes an operator outside the
four.** One compiler path does lean on the fallthrough: the closure-conversion
driver prints a not-equal atom as `!=` and reads it back through `op->symop`,
where `!=` matches no arm and lands on `(s-ne)`. The chain is
`closconv-driver.chiral:62` to `:32`, then `core->term` at `:165`, `:209` and
`:265`, to `lib/module/loader.chiral:52` and `:21-25`. A strict `op->symop` that
does not admit `!=` breaks this path for any program with a not-equal atom in a
captured type.

### The code

| what exists | where | rung | reached by |
|---|---|---|---|
| the sum, five arms, under a comment naming the operators as `>= > <= < <>` | `lib/typing/refine.chiral:10-11` | IMPLEMENTED | every refinement in every compile |
| `sym-tag`, an `I64` per arm, the equality the decision procedure already uses | `lib/typing/refine.chiral:75-79` | IMPLEMENTED | `fact-eq` |
| the parser: any symbol in the operator slot becomes `(ratom op operS)` with `op` a `Str`. A non-symbol refuses `bad refinement atom` | `lib/surface/parse.chiral:393-410`, `parse-refine` at `:385` | IMPLEMENTED | every `refine` form, in `.chiral`, `.prog` and `.port` |
| the surface carriers hold the operator as a `Str` | `RAtom` at `lib/surface/surface.chiral:47`, `CAtom` at `:67`; `elab-atoms` passes it at `:316-321` | IMPLEMENTED | the parser, the elaborator, closure conversion |
| `op->symop`: four `str-eq` arms and the fallthrough `(s-ne)` | `lib/module/loader.chiral:21-25` | IMPLEMENTED, the defect | `core-atoms` at `:52`, inside `core->term`, 27 call sites in three files |
| the two inverses, both writing `(s-ne)` as `!=` | `lib/surface/pretty.chiral:233-234` (`pp-op`, used at `:386`); `lib/lowering/upper/closconv-driver.chiral:32` (`symop->s`) | IMPLEMENTED | `dg-doc` through the printer; the closure-conversion round trip |
| closure conversion compares two atoms' operators with `str-eq` | `lib/lowering/upper/closconv.chiral:275-283` | IMPLEMENTED | `core-eq` at `:235` |
| the renderer precedent: a closed sum is declared and rendered in one module, exhaustively cased, so a new arm breaks the renderer loudly | `lib/typing/diag.chiral:94-98` | ENFORCED by construction | every `Judg` |
| a parser refusal reaches the CLI as `load: <message>`: `p-err` to `step-err` to `r-relayed (rl-step)` | `lib/surface/parse.chiral:448`, `:570`; `lib/typing/diag.chiral:72`, `:514` | IMPLEMENTED | the `5` probe above |
| a second string-keyed map into `SymOp`, `learn-ops`, with a fallthrough. Its keys are prim names gated by `is-cmp-op` to `<i`, `<=i` and `=i` before the call | `lib/typing/kernel.chiral:1460`, `:1486-1492` | IMPLEMENTED | occurrence typing. Closed by its guard; outside this row |
| `ledger-lint` check H read the operator set from `refine.py`'s `_OPS`, which is cut, so it raises VACUOUS | `tools/ledger-lint/ledger-lint.py:595-617`; `records/lenses/limits.md` LIM-01 | VACUOUS | nothing |
| no gate script asserts any operator spelling. `tools/test/pretty.sh` prints `(> 3)` at `:191` and holds no not-equal row | `tools/test/*.sh` | absent | |

### The register

The stage prompt places the open spelling call in `records/author-calls.md`. A
grep there for `op->symop`, `!=`, `<>` and `not-equal` finds no row. The call
sits in `.planning/DISPATCH-QUEUE.md:343`, under *Owed to the author*: "check H:
the not-equal operator is spelled `<>` or `!=`, and whether `op->symop` refuses
a token it does not know". It blocks repointing check H. No register row holds
it.

### The seam with `surface-syntax/SY6`

`SY6` (`docs/arcs/surface-syntax-arc.md:195`) is rule 4, *refuse rather than
repair, one spelling per datum* (`:293`), applied by the reader to literals: an
out-of-range numeral, a leading zero, an unknown string escape, all in
`lib/surface/sexp.chiral`. This row applies the same rule one layer up. The
reader sees `<>` and `=` as symbols, both well formed, and cannot know they sit
in an operator slot. Only `parse-ratoms` knows the slot. So `SY6` owns lexical
spelling and this row owns the operator slot's spelling, and neither check can
stand for the other. The coder surface `surface-syntax/SY3` feeds the same `Surf`
(`docs/arcs/surface-syntax-arc.md:192`), so its front end reads operators through
the table this row builds.

### Drift from the stage prompt

Fact 1 holds: PRB-106 reproduces at `273e2df`. Fact 2 holds: `op->symop` is
`lib/module/loader.chiral:21-25`. The register claim drifts, as above. The
roster row and the arc's table cite `bug-classes.md:437`, which reads `:440`
(`docs/arcs/checker-core-arc.md:225`, `:548`). `docs/examples/_CHEATSHEET.md:77`
and `.planning/DISPATCH-QUEUE.md:343` cite `loader.chiral:20`, which is
`eff->seat`.

## 3. The delta

Four facts are missing once §2 is subtracted.

1. **No site refuses an unknown operator.** The parser admits any symbol and
   `op->symop` answers `(s-ne)` for it.
2. **The operator is a `Str` from the parser to the loader,** a sum carried as
   a string. The cheatsheet states the tree's test for this, a `Str` that
   encodes which of N things (`docs/examples/_CHEATSHEET.md:63-64`).
3. **The spelling is written three times and disagrees.** `op->symop` knows
   four tokens. Two printers write `!=`. The sum's own comment and eleven
   teaching sites write `<>`. The closure-conversion round trip works only
   because the fallthrough absorbs the printers' token.
4. **Nothing asserts any of it.**

What this row does not need: a sixth `SymOp` arm, a change to the decision
procedure, a `Judg` arm, or any edit to compiler source that writes a refinement.

**Verdict:** a real delta. One table and its inverse, two carrier fields, one
parser arm, three deletions, one comparison, and a gate.

## 4. The shapes

### Shape A: refuse in the loader

- **Form:** `op->symop` returns `(Maybe SymOp)` and `core-atoms` refuses on
  `none`.
- **Costs:** `core->term` is total, `(-> Core Term)`, with 27 call sites over
  three files. Giving it a failure path touches all 27. A pre-pass over `Core`
  at each install entry instead restates the set in a second place.
- **Forbids:** an unknown token from source. It keeps the `Str` carrier and
  breaks closure conversion unless the strict map admits the printers' `!=`,
  which under answer `<>` admits two spellings.

### Shape B: refuse in the parser, keep the `Str`

- **Form:** `parse-ratoms` checks the token against the set before building
  `ratom` and refuses `refinement operator T is not one of ...`.
- **Costs:** about eight lines in one file.
- **Forbids:** an unknown token from source. It leaves `op->symop`'s fallthrough
  live for every internal producer, keeps the set in two tables, and under
  answer `<>` leaves the printers writing a token the parser refuses, so
  printed source does not read back. Rule 7, *source equals its canonical
  print* (`docs/arcs/surface-syntax-arc.md:296`), fails on every not-equal atom.

### Shape C: one table beside the sum, `SymOp` carried from the parser

- **Form:** `lib/typing/refine.chiral` gains `symop-tok (-> SymOp Str)`,
  exhaustively cased and the only place a spelling is written; `symop-all`, the
  five arms in order; `tok->symop (-> Str (Maybe SymOp))`, which returns the arm
  whose `symop-tok` equals the token; and the set text for the message, joined
  from `symop-tok` over `symop-all`. `RAtom` and `CAtom` carry `(op SymOp)`.
  `parse-ratoms` maps the token through `tok->symop` and refuses `none` as
  `p-err "refinement operator T is not one of >= > <= < NE"`, which reaches the
  CLI as `load: ...`. `op->symop` and `symop->s` are deleted; `core-atoms` and
  `tc-atoms` pass the arm through. `catoms-eq` compares with `sym-tag`.
  `pp-op` becomes `symop-tok`.
- **Costs:** seven compiler files, about 25 lines net, all mechanical but the
  table and the parser arm. `lib/surface/surface.chiral` imports
  `typing/refine`, which `lib/surface/pretty.chiral:39` already does from the
  same directory.
- **Forbids:** an unknown token anywhere past the parser, by construction: no
  `Str` reaches a `SymOp` except through `tok->symop`. The printer and the
  reader cannot disagree, since both read one literal per arm. Closure
  conversion stops printing and re-reading.

## 5. The call

- **Chosen:** Shape C. It is the only shape that removes the fallthrough and
  leaves no second table. It follows two settled sites: the `Str`-as-sum test
  (`docs/examples/_CHEATSHEET.md:63-64`) and the renderer beside its sum
  (`lib/typing/diag.chiral:94-98`). Rule 7 holds under either spelling.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Is the slot closed, with an unknown token refused? | RESOLVED: closed, refused | `docs/definitions/bug-classes.md:440`, *how it gets said*: "the operator slot is a closed set, refused outside it". This settles the second half of the queue's check-H call; the call keeps only the spelling |
| 2 | Does `!=` join `<>`, or `<>` join `!=`, as a second spelling of not-equal? | RESOLVED: one spelling | rule 4, one spelling per datum (`docs/arcs/surface-syntax-arc.md:293`), and DP.c (`docs/definitions/bug-classes.md:381`) |
| 3 | Which token is the one not-equal spelling, `<>` or `!=`? | **NEEDS-AUTHOR** | the open call at `.planning/DISPATCH-QUEUE.md:343`. Shape C writes the answer as one literal in `symop-tok`, and the gate below is written over the table, so no row changes with the answer. Recommendation below |
| 4 | Does `=` join the set? | RESOLVED: no | `SymOp` is the decision procedure's closed sum (`lib/typing/refine.chiral:11`), `E9`'s, and has no equality arm. Equality is `(>= k) (<= k)`, which the interval domain decides. A sixth arm is a change to `E9`, `checker-core/CK10`'s element. The refusal names the set, so `(= 0)` points its writer at the two atoms |
| 5 | Does the refusal take a `Judg` arm? | RESOLVED: no | a `Judg` arm carries no payload and is for a check whose only evidence is its subject (`lib/typing/diag.chiral:94-98`); this refusal's evidence is the token. It sits beside `bad refinement atom` in the parser's `p-err` channel. Typing that channel is `checker-core/CK2`'s position and `errors-as-values/EV15`'s flattening. `CK19`'s denominator stays at 38 |
| 6 | Does the fix repair compiler source? | RESOLVED: nothing writes outside the set | §2: one atom in the blob, `>`. The closure-conversion round trip is removed by the shape |
| 7 | Do the teaching sites change? | RESOLVED: in the build's commit | `docs/examples/_CHEATSHEET.md:73-78` says an unknown token reads as `<>` in silence, which the build makes false, and `lib/typing/refine.chiral:10` names the set. Under answer `!=`, the eleven `<>` sites in §2 change too |

**The gate.** `tools/test/refine-op.sh`, dispatched as the next free `run_phase`
line. That is 38 today, and `checker-core/CK28`'s design claims 38, so this row
takes 39 if `CK28` builds first. Every expected string is composed from the
table, so no row names the not-equal token.

- **The table row.** T1, a root that prints `symop-tok` of each of the five arms
  in `symop-all` order and exits 0 iff `tok->symop` of each printed token
  answers the same arm by `sym-tag`, and the five tokens are pairwise distinct.
  The script captures the five tokens; `NE` below is the fifth.
- **Positive rows,** each a refinement at the boundary. P1 `(>= 0)` admits 0 and
  refuses -1. P2 `(> 0)` admits 1, refuses 0. P3 `(<= 0)` admits 0, refuses 1.
  P4 `(< 0)` admits -1, refuses 0. P5 `(NE 0)` admits 5, refuses 0. P6, the
  closure over a `(NE 0)` value, runs to 7. Phase 7's roots and the compiler's
  own blob carry the corpus's sixteen atoms, held by the BUILD RULE's fixpoint.
- **Negative rows,** each asserting the full message
  `load: refinement operator T is not one of >= > <= < NE`. N1 `=`, PRB-106's
  program. N2 `frob`. N3 `=<`. N4 `==`. N5 the other not-equal spelling, the one
  of `<>` and `!=` that `NE` is not, which holds rule 4. N6 `5`, which stays
  `load: bad refinement atom`, the control that the new arm sits behind the
  symbol test.
- **Run mutants,** on `tools/test/mutant.sh`'s `mutant_build`, each pinning its
  full red set. M1 makes `tok->symop` answer `(some (s-ne))` for an unknown
  token, the fallthrough restored: N1 to N5 redden, and N1's program checks
  `(f 5)` again. M2 drops `(s-le)` from `symop-all`: T1 and P3 redden. M3 writes
  `symop-tok (s-ne)` as `>=`: T1 reddens on distinctness, and P5 reddens.

## 6. The mint packet

- **Elements:** one. The table, the carrier change and the refusal constrain
  each other: the refusal is `tok->symop` answering `none`, and the carrier is
  what makes that answer the only way into a `SymOp`.
- **Band:** `UNASSIGNED`. The checker-core arc reserves no block
  (`docs/arcs/checker-core-arc.md`, *reserved element block*).
- **Catalog row:**
  `| E<NN> | **A refinement operator is one of five spellings, read once into SymOp by the table beside the sum and refused outside it** | law | none | internal | The loader mapped every operator but four to not-equal, so (refine I64 (= 0)) held every value but zero (PRB-106), and the operator crossed three modules as a Str. | checker-core |`
- **Ledger row:**
  `| E<NN> | CK | lib/typing/refine.chiral | design | checker-core |`
- **Size:** 7 compiler files. `lib/typing/refine.chiral` about 12 lines
  (`symop-tok`, `symop-all`, `tok->symop`, the set text) and the comment at
  `:10`; `lib/surface/parse.chiral` one arm of `parse-ratoms`, about 4 lines;
  `lib/surface/surface.chiral` two field types and one import;
  `lib/module/loader.chiral` 5 lines deleted, `:52` edited;
  `lib/lowering/upper/closconv-driver.chiral` `:32` deleted, `:62` edited;
  `lib/lowering/upper/closconv.chiral` `:283` edited;
  `lib/surface/pretty.chiral` `pp-op` at `:233-234` and its comment at
  `:230-232`. `docs/examples/_CHEATSHEET.md:73-78`. New
  `tools/test/refine-op.sh` about 170 lines on `tools/test/extern-honesty.sh`'s
  plan, with 13 rows and 3 mutants; one `run_phase` line. Basis: the site list
  in §2. The BUILD RULE is owed: every file but the cheatsheet is in the
  closure.
- **Related:** [[arcs/checker-core-arc]], [[bug-classes]], PRB-106,
  `surface-syntax/SY6`, `surface-syntax/SY3`, `checker-core/CK10`, `CK19`,
  `CK26`, `CK28`, `errors-as-values/EV15`.

## Residue

### Needed and unrostered

| need | evidence | suggested home |
|---|---|---|
| check H repointed at the live table, so the cheatsheet's operators are checked again | `tools/ledger-lint/ledger-lint.py:595-617` reads the cut `refine.py`; `records/lenses/limits.md` LIM-01; `.planning/DISPATCH-QUEUE.md:343` | `ledger-lint`, after this row builds: `symop-tok` is the one source |
| `(refine I64)` with no atoms loads, a second spelling of `I64` | `.planning/FORM-INVENTORY.md` refine section, *Hazard* | `surface-syntax/SY6`, rule 4, or a row beside this one |
| two design documents write `(= 56)` for equality | `docs/examples/E34-elf-writer.md:184`; `docs/elements/specs/E34-elf-writer-SPEC.md:167` | `doc-audit` on both after this row builds; the refusal then catches the form if it is ever written |
| the roster row and the arc table cite `bug-classes.md:437`, which reads `:440`; the cheatsheet and the queue cite `loader.chiral:20`, which reads `:21` | `docs/arcs/checker-core-arc.md:225`, `:548`; `docs/examples/_CHEATSHEET.md:77`; `.planning/DISPATCH-QUEUE.md:343` | `doc-audit` on the arc; the cheatsheet line is rewritten in the build |

### NEEDS-AUTHOR

1. **Which token spells not-equal, `<>` or `!=`.** *In plain words:* a
   refinement can say "never this value", and the language needs one way to
   write it. Today both spellings work, and so does any typo. This row makes one
   spelling legal and refuses the rest, so the choice is now visible.
   *Options:* (a) `<>`; (b) `!=`. *Recommendation:* (a). Every teaching site in
   the tree writes `<>`, eleven of them, and so does the sum's own comment
   (`lib/typing/refine.chiral:10`). `!=` appears only in two printer literals no
   gate reads, and Shape C deletes one of them. No source file uses either, so
   the build migrates nothing. *Where it lives:* `.planning/DISPATCH-QUEUE.md:343`
   holds it under *Owed to the author*, and `records/author-calls.md` holds no
   row. The row is owed and this run is barred from writing it. The design is
   complete under either answer; the build writes one literal in `symop-tok` and,
   under (b), the eleven teaching sites.
