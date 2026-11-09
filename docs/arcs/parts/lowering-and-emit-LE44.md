---
row: lowering-and-emit/LE44
arc: lowering-and-emit
title: a lowering label no source name can spell: `$applyn1`, `$clo` and their kin are ordinary symbols, so `(def $applyn1 …)` beside a closure use is refused as "partial application" and `(data $clo () (zz))` as "branch not a ctor", neither naming the collision (PRB-196, measured by `E295`'s SPEC). `$lit0` and `$b0` are refused already by `E272`'s Phase 70; the fix gives every invented label `E295`'s unspellable form or refuses the reserved spellings at the reader with a message that names them
kind: law
origin: new
req: 1
status: draft
updated: 2026-11-09
---

# lowering-and-emit/LE44: a lowering label no source name can spell: `$applyn1`, `$clo` and their kin are ordinary symbols, so `(def $applyn1 …)` beside a closure use is refused as "partial application" and `(data $clo () (zz))` as "branch not a ctor", neither naming the collision (PRB-196, measured by `E295`'s SPEC). `$lit0` and `$b0` are refused already by `E272`'s Phase 70; the fix gives every invented label `E295`'s unspellable form or refuses the reserved spellings at the reader with a message that names them

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** every name the lowering invents lives where the reader cannot reach, so a source
  name never meets a lowering label and a collision cannot be written.
- **Serves:** requirement 1 of [[arcs/lowering-and-emit-arc]], "Every root that verifies an
  element of this arc is dispatched by a phase" (`docs/arcs/lowering-and-emit-arc.md:179`): the
  roots that show each former collision accepted get a phase.
- **Goal:** [[goals/self-hosting]], condition 5, "Every built element of the compiler holds a roster row in an arc"
  (`docs/arcs/lowering-and-emit-arc.md:11-12`).

## 2. What the tree holds

- **Bank:** no bank names lowering-invented labels. [[banks/erasure]] and [[banks/module]] are
  the arc's named banks and neither carries a name-space shard; this row's census is that shard,
  and it stays in §2 here because the concept is one rule over one census, too small for a bank of
  its own.
- **The measurement:** PRB-196 (`records/lenses/problems.md:2683-2690`) found by `E295`'s SPEC on
  2026-11-08: `(def $applyn1 …)` beside `(use1 inc)` is refused as "partial application",
  `(data $clo () (zz))` as "branch not a ctor"; `$lit0` and `$b0` are refused by `E272`'s Phase
  70; `#spec` has no caller; `f$0` runs.
- **What the reader can spell:** an atom ends at whitespace, `(`, `)`, `"` or `;`
  (`lib/surface/sexp.chiral:72-78`), so `$`, `#`, `:` and `.` are ordinary atom bytes and every
  label below is a legal source name. No atom holds `(`.
- **The settled convention:** `docs/arcs/parts/checker-core-CK53.md:232` rules that every mark
  for a thing no source wrote takes the form `#(...)`, on the delimiter fact above, and `E295`
  (`docs/elements/catalog.md:726`) mints it for the printer's marks (`#(3)`, `#(u)`, `#(elided)`,
  `#(unresolved)`).

The census of invented names, read at HEAD on 2026-11-09:

| family | spelling today | built at | reaches | a source name colliding |
|---|---|---|---|---|
| closure sum | `$clo` | `lib/lowering/upper/closconv.chiral:1440`, `:1475`; `lib/lowering/upper/closconv-driver.chiral:243`, `:249`, `:258` (the synthesized `data-decl`) | the checker's re-check of the converted program, then erase | `(data $clo () (zz))`: "branch not a ctor" (PRB-196) |
| closure constructors | `$k<i>_<j>`, `$p<i>_<j>_<t>` | `closconv.chiral:1112`, `:1350` | the `$clo` declaration's constructors | a source constructor `$k0_0` in any type; unprobed |
| apply stubs | `$applyn<n>` | `closconv.chiral:1351` | stated signatures (`closconv-driver.chiral:249`), NDefs, TAL fns, labels | `(def $applyn1 …)`: "partial application" (PRB-196) |
| dispatcher test | prefix `"$applyn"` | `lib/lowering/compile-back.chiral:367` (`disp?`) | arm blame over every NDef | any source def whose name starts `$applyn` is taken for a dispatcher; by reading |
| arm probes | `$armprobe<n>_<cn>` | `compile-back.chiral:388` | probe defs that "never reach emission" (`:364`) | a source def of that spelling during blame; by reading |
| lifted fields | `<g>$<i>` | `lib/lowering/upper/specialize-singleton.chiral:195` | defs | source `f$0` beside `f`; PRB-196's `f$0` ran because no singleton lifted it |
| outlined cases | `<name>$<n>` | `lib/lowering/upper/lower.chiral:363-369` | TAL fns, labels | source `g$1`; also a lifted `g$1` from the row above, one scheme for two inventions; by reading, unprobed |
| specialized copies | `<name>#spec` | `lib/lowering/upper/optimize.chiral:262` | TAL fns | no caller (PRB-196) |
| literals | `$lit<n>` | `lib/lowering/mach/emit-core.chiral:147-148` (`lit-label`) | the label table | `(def $lit0 …)`: refused, Phase 70 R7 (`tools/test/duplicate-label.sh:72`) |
| join and skip labels | `$b<n>` | `emit-core.chiral:219`, `:357`, `:412` | the label table | `(def $b0 …)`: refused, Phase 70 R8 (`duplicate-label.sh:73`) |
| constant cells (`E297`, designed) | `lit-label (nlits + k)` | `docs/elements/specs/E297-constant-cells-constructor-value-built-SPEC.md:148-149` | the label table | inherits `$lit<n>` |
| capture fields | `cap<n>` | `closconv.chiral:1110`; `closconv-driver.chiral:168`, `:231` | fields of the `$clo` constructors only | none: a field name is scoped to its constructor and no source constructor shares one |
| runtime labels | `heapptr`, `heapbase`, `heapend`, `heapreserve`, `arena_grow`, `nb_heap_allocated` | `lib/lowering/compile-emit.chiral`, `lib/lowering/x64/mach.chiral` | the label table | refused by `E272` with the label named, Phase 70 R1-R6 (`duplicate-label.sh:66-71`) |
| printer marks | `#<i>`, `#u` | `lib/surface/pretty.chiral:98`, `:101`; `lib/surface/surface.chiral:393`, `:395` | messages | `E295`'s, moving to `#(...)` (`checker-core-CK53.md:232-235`) |

Readers of the spellings, which a change of form must move: `disp?` (`compile-back.chiral:367`)
in `lib`; by string in `prog/e185-apply-word.prog:75`, `:121`, `prog/e188-apply-spine.prog:64`;
the gates `tools/test/apply-spine.sh`, `row.sh`, `capture-fields.sh`, `apply-word.sh`; and the
samples `tools/test/samples/e100_poly_ho.prog`, `e188_slot_break.prog`, `e186_capture_fields.prog`,
`e256_stored_fields.prog`, `e272/r7_lit0.prog`, `e272/r8_b0.prog` (grep, 2026-11-09). The ELF the
emitter writes carries no symbol table (no `symtab` or `strtab` under `lib/lowering`), so a label's
bytes never leave the compiler.

| what exists | where | rung | reached by |
|---|---|---|---|
| insert-once label table | `lib/lowering/mach/asm-reloc.chiral:72-81` (`E272`) | ENFORCED | every emit; Phase 70 (`tools/test/run-tests.sh:418`) |
| `#(...)` mark convention | `checker-core-CK53.md:232` (`E295`) | DESIGNED | `E295`'s build |
| constructor resolved through its data type | `E294` (`docs/elements/catalog.md:725`) | DESIGNED | `E294`'s build |
| hand TAL names its constructors | `E300` (`docs/elements/catalog.md:731`) | DESIGNED | `E300`'s build |

## 3. The delta

Eleven invention sites in seven `lib/lowering` files spell their labels in the source name space,
and one test (`disp?`) reads a spelling as a kind. Two inventions share one scheme (`<x>$<n>` at
`specialize-singleton.chiral:195` and `lower.chiral:363`). Of the collisions, two are refused with
a message naming the label (`E272`, the numbered `$lit` and `$b` families and the fixed runtime
labels); the rest are refused as something else or untested. Nothing names the label class as a
whole, so a new invention site reopens the hole silently.

## 4. The shapes

### Shape A: every invented label takes `#(...)`, through one constructor module
- **Form:** one x64-free module of name constructors, one function per family, each returning
  `#(<kind>:<fields>)`: `#(clo)`, `#(k:i:j)`, `#(p:i:j:t)`, `#(applyn:n)`, `#(probe:n:cn)`,
  `#(lift:i:g)`, `#(case:n:name)`, `#(spec:name)`, `#(lit:n)`, `#(b:n)`. Numeric fields come
  first and are fixed in count per kind; the one free text field (a source name) comes last, so a
  label parses back by kind and is injective. `disp?` tests the prefix `#(applyn:`, which no
  source name holds. Gates and probe programs spell the labels in string literals through the same
  functions. Runtime labels and capture fields stay as they are (§2's table, last rows but one).
- **Costs:** the eleven sites, `disp?`, the readers §2 lists, and Phase 70's R7 and R8, whose
  sources become accepted programs. A label holding `:` and `(` must survive every consumer; the
  ELF carries none (§2), and the listing prints labels as text.
- **Forbids:** a source name equal to any invented label, by the delimiter set, for every family
  present and future that calls the module; two inventions sharing a spelling, by the kind tag.
  Nothing a source writes today is refused that ran before.

### Shape B: refuse the reserved spellings at the reader or loader
- **Form:** a check on every declared name against the families' patterns (`$applyn*`, `$clo`,
  `$k*_*`, `$p*`, `$lit*`, `$b*`, `$armprobe*`, `*$<digits>`, `*#spec`), refusing with a message
  naming the reserved family.
- **Costs:** a second statement of every invention site's spelling, kept in step by hand; the
  pattern `*$<digits>` refuses names that run today (`f$0`, PRB-196).
- **Forbids:** the collisions it lists. A new site added without its pattern reopens the hole,
  and the invented-vs-invented sharing of `<x>$<n>` stays.

### Shape C: names as a sum, source or invented
- **Form:** `Name = src Str | inv Kind (List I64) Str` threaded through Core's globals, NDefs,
  TAL fns and the label table; the reader builds only `src`.
- **Costs:** every name comparison and every table keyed by `Str` across the lowering, the
  checker's re-check and the assembler, a type change across thousands of lines.
- **Forbids:** what A forbids, by type. Beyond A it forbids a hand-built `Str` that imitates an
  invented label, which only compiler code can build under A.

## 5. The call

- **Chosen:** Shape A. The tree settles the form: `checker-core-CK53.md:232` rules `#(...)` for
  "a thing no source wrote" on the reader's delimiter set (`sexp.chiral:72-78`), and an invented
  label is such a thing. B restates each site's spelling in a second home, the drift
  `docs/definitions/design-principles.md` names the worst class of defect, and leaves the shared
  `<x>$<n>` scheme. C buys protection from compiler-internal forgery, which no defect in PRB-196
  shows, at a cost A's construction does not need.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | The form of an invented label | RESOLVED | `checker-core-CK53.md:232`: `#(...)`; the field order of §4 makes it injective |
| 2 | Phase 70's R7 and R8 once `$lit0` and `$b0` no longer collide | RESOLVED | they flip to accepted rows; `E272`'s insert-once stays and its mutant keeps its own route (`duplicate-label.sh:66-71`, R1-R6, still collide by the fixed runtime names) |
| 3 | The fixed runtime labels (`heapptr` and its kin) | RESOLVED | out of this row: fixed spellings the emitter owns, refused by `E272` with the label named, which is what the row asks of a refusal |
| 4 | `#spec`, which has no caller | RESOLVED | wrapped like the rest; removing dead code belongs to whichever row next touches `optimize.chiral` |
| 5 | How it composes with `E295` | RESOLVED | one convention, two subjects: `E295` marks in messages, this row labels in the lowering; `str-shown` escapes bytes outside 0x20-0x7E (`docs/elements/catalog.md:726`) and `#(`, `:` and digits are inside, so a refusal naming a label prints it as built. No build order between them |
| 6 | How it composes with `E294` | RESOLVED | `E294` keys constructor resolution by the data name `dn` (`docs/elements/catalog.md:725`); `#(clo)` is a `dn` no source declaration shares, so a source `(data $clo …)` is an ordinary type and the map never holds two closure sums. Either may build first; the later one moves the other's `$clo` needles |
| 7 | How it composes with `E300` | RESOLVED | `E300`'s routines name a constructor by `(dn, cn)` read from declarations through `pin-decl` (`docs/elements/catalog.md:731`); the routines name source types, and an invented declaration in the list is unreachable by any literal they hold. A routine that ever names an invented type calls this row's constructor. No build order |
| 8 | How it composes with `E297` | RESOLVED | cells take `lit-label (nlits + k)` (`E297` SPEC `:148-149`) and inherit `#(lit:n)` with no edit of their own |

**Prior art.** Unpinned. `records/findings.md` holds no row on generated-name hygiene (grep for
`gensym`, `hygien`, `inaccessible`, `uninterned` and `\$w`, 2026-11-09, no match). Owed research,
one `FD` row: Lean 4's inaccessible names and macro scopes, GHC's `$w` and `$s` worker and
specialization names (which a Haskell identifier cannot spell), Scheme's uninterned `gensym`, and
the assembler's `.L` local-label prefix.

## 6. The mint packet

- **Elements:** one. The constructor module, the eleven sites and the reader moves constrain each
  other: a site moved without its readers breaks a gate.
- **Band:** `UNASSIGNED`; the next number free tree-wide, per
  `docs/decisions/decision-lane-split.md:40-51`.
- **Catalog row:**
  `| E<n> | **Every label the lowering invents is one no source name can spell**: one x64-free module of name constructors returns #(<kind>:<fields>) for the closure sum, its constructors, the apply stubs, arm probes, lifted fields, outlined cases, specialized copies, literals and join labels; disp? tests the #(applyn: prefix; the kind tag keeps two inventions apart; runtime labels stay E272's | law | Lean 4 inaccessible names; GHC $w/$s; Scheme gensym; assembler .L labels (pinning owed) | IMPL | PRB-196: (def $applyn1 …) refused as "partial application", (data $clo () (zz)) as "branch not a ctor"; checker-core-CK53.md:232 settles #(...) for a thing no source wrote | LE |`
- **Ledger row:**
  `| E<n> | erase | design | Every invented lowering label takes #(<kind>:<fields>) from one constructor module; source names $applyn1, $clo, f$0, $lit0, $b0 all accepted beside the forms they once hit | lowering-and-emit/LE44, PRB-196 | LE |`
- **Size:** about 300 lines over 16 to 18 files. Basis: eleven one-line sites in seven `lib`
  files and one new module near 40 lines; `disp?`; three probe-program lines; four gate scripts
  and six samples whose needles move (§2's grep); Phase 70's two rows flipped; one new phase
  (requirement 1) with a fixture per PRB-196 collision expected to run and a mutant that restores
  one old spelling, near 150 lines.
- **Related:** [[arcs/parts/checker-core-CK53]], `E272`, `E294`, `E295`, `E297`, `E300`, PRB-196.
