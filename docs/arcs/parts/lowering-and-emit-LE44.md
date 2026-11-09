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
  label below is a legal source name. No atom holds `(`: `read-atom` scans to `atom-end`, the first
  delimiter (`sexp.chiral:101-107`), and builds `s-sym` from that span alone (`:168-176`). The
  reader is the only builder of `s-sym`: a grep for `(s-sym (` over `lib` and `prog` outside
  `sexp.chiral` returns nothing (2026-11-09). A source name therefore never holds `#(`.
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
| lifted fields | `<g>$<i>` | `lib/lowering/upper/specialize-singleton.chiral:195` | defs | source `g$0` beside a singleton `g = (mk (lam …))`: refused as `duplicate label (an object def collides with the linked runtime): g$0`, probe P2 below. PRB-196's `f$0` ran because nothing invented `f$0` |
| outlined cases | `<name>$<n>` | `lib/lowering/upper/lower.chiral:363-369` | TAL fns, labels | source `f$0` beside an `f` holding a non-tail case: refused as `duplicate label (an object def collides with the linked runtime): f$0`, probe P1 below. The lifted row shares the scheme; see the paragraph after this table |
| specialized copies | `<name>#spec` | `lib/lowering/upper/optimize.chiral:262` | TAL fns | no caller (PRB-196) |
| literals | `$lit<n>` | `lib/lowering/mach/emit-core.chiral:147-148` (`lit-label`) | the label table | `(def $lit0 …)`: refused, Phase 70 R7 (`tools/test/duplicate-label.sh:72`) |
| join and skip labels | `$b<n>` | `emit-core.chiral:219`, `:357`, `:412` | the label table | `(def $b0 …)`: refused, Phase 70 R8 (`duplicate-label.sh:73`) |
| constant cells (`E297`, designed) | `lit-label (nlits + k)` | `docs/elements/specs/E297-constant-cells-constructor-value-built-SPEC.md:148-149` | the label table | inherits `$lit<n>` |
| capture fields | `cap<n>` | `closconv.chiral:1110`; `closconv-driver.chiral:168`, `:231` | fields of the `$clo` constructors only | none: a field name is scoped to its constructor and no source constructor shares one |
| join labels (`X18`, blocked) | an asm label per join, spelling unstated | `docs/arcs/parts/emitted-speed-X18.md:201-202` (`emit-code` "gains a label map from `j` to an asm label") | the label table | none yet: `X18` takes its label from this row's module when it builds |
| runtime labels | `heapptr`, `heapbase`, `heapend`, `heapreserve`, `arena_grow`, `nb_heap_allocated` | `lib/lowering/compile-emit.chiral`, `lib/lowering/x64/mach.chiral` | the label table | refused by `E272` with the label named, Phase 70 R1-R6 (`duplicate-label.sh:66-71`) |
| hand TAL routines | `nb-blen`, `wrap-put` and every other `ti-fn` name in `native-lib`, `link-lib`, `buf-lib` | `lib/lowering/tal/bytes.chiral:54`, `:804`, `:999`; `lib/lowering/tal/sys-linkage.chiral:30`, `:98` | the label table | `(def nb-blen …)`: refused by `E272` with the label named, probe P3 below |
| printer marks | `#<i>`, `#u` | `lib/surface/pretty.chiral:98`, `:101`; `lib/surface/surface.chiral:393`, `:395` | messages | `E295`'s, moving to `#(...)` (`checker-core-CK53.md:232-235`) |

**Probes, 2026-11-09**, each compiled by `bin/chirality-bin` over `lib:prog` under
`tools/contain/contain.sh -m 1024 -t 60`, each importing `prelude/prelude` and `ports/stdio`:

| probe | source | today |
|---|---|---|
| P1 | `(def f (-> I64 I64) (lam (n) (+ 1 (case (=i n 0) (true 5) (false 7)))))` and `(def f$0 (-> I64 I64) (lam (n) (+ n 100)))`, both called | exit 1, `duplicate label (an object def collides with the linked runtime): f$0` |
| P2 | `(data Box () (mk (fn (-> I64 I64))))`, `(def g Box (mk (lam (x) (+ x 1))))`, `(def g$0 (-> I64 I64) (lam (n) (+ n 100)))` | exit 1, `duplicate label (an object def collides with the linked runtime): g$0` |
| P3 | `(def nb-blen (-> I64 I64) (lam (n) (+ n 1)))` | exit 1, `duplicate label (an object def collides with the linked runtime): nb-blen` |
| P4 | PRB-196's first: `(def $applyn1 …)` beside `(use1 inc)` | exit 1, `extern does not lower: partial application` |
| P5 | PRB-196's second: `(data $clo () (zz))` beside `(use1 inc)` | exit 1, `defunctionalization refused: inc: its arm does not lower: branch not a ctor` |

P1 and P2 are refused by `E272`'s insert-once table (`lib/lowering/mach/asm-reloc.chiral:72-81`),
so they fail closed, and the message names the linked runtime, a cause neither has.

**Two inventions on one scheme.** The lift writes `<g>$<i>` for a singleton constant `g` and the
outline writes `<name>$<n>` for a function `name` holding a non-tail case. One global is one def,
so the two schemes meet on one base name only through a source name that already holds `$`: P2's
`g$0` is the lift's spelling, and a source function `g$0` outlines its first case as `g$0$0`. No
probe here produced the pair from invented names alone. The kind tag closes it whether or not a
route exists: `#(lift:0:g)` and `#(case:0:g)` differ at the kind field, and a nested one
(`#(case:0:#(lift:0:g))`) parses by kind with the free text last.

Readers of the spellings, which a change of form must move (grep, 2026-11-09):

| reader | where | reads |
|---|---|---|
| `disp?` | `lib/lowering/compile-back.chiral:367` | prefix `$applyn` |
| the E256 probe | `prog/e256-closure-dispatch.prog:64`, `:78` | prefix `$p` on a constructor name; `"$clo"` |
| the E258 probe | `prog/e258-seal-probe.prog:46`, `:60` | prefix `$k` on a constructor name; `"$clo"` |
| the E186 probe | `prog/e186-capture-fields.prog:288`, `:291` | `"$clo"` |
| the E185 and E188 probes | `prog/e185-apply-word.prog:75`, `:121`; `prog/e188-apply-spine.prog:64` | `"$clo"`, `"$applyn1"`, `"$applyn3"` |
| Phase 60's seal gate (`tools/test/run-tests.sh:416`) | `prog/gate-seal.chiral:184` | the E258 probe's line `==E258== $k 1`, a tag the probe prints, which moves only if the probe's text does |
| Phase 70's gate | `prog/gate-duplicate-label.chiral:176-177` (R7, R8), `:211`, `:213` (M1 and M3 expect R7 and R8 red) | `$lit0`, `$b0` |
| gate scripts | `tools/test/apply-spine.sh`, `capture-fields.sh`, `apply-word.sh` | needles naming `$applyn`, `$clo`, `$k` |
| samples | `tools/test/samples/e100_poly_ho.prog`, `e188_slot_break.prog`, `e186_capture_fields.prog`, `e256_stored_fields.prog`, `e272/r7_lit0.prog`, `e272/r8_b0.prog` | source text naming the spellings |

Two of these parse a label back by prefix outside `lib` (`e256-closure-dispatch.prog:64`,
`e258-seal-probe.prog:46`); each moves to the module's `#(p:` and `#(k:` prefixes beside `disp?`.
No reader re-enters the reader: the converted program's `$clo` declaration is built as a
`data-decl` term (`lib/lowering/upper/closconv-driver.chiral:258`), and no file under
`lib/lowering` calls the s-expression reader. `lib/lowering/listing/mach.chiral` prints labels as
text, imported by `prog/e259-region-buffer.prog` alone, and parses none back. Phase 58
(`tools/test/effect-row.sh`, `run-tests.sh:414`) holds no invented spelling (grep, 2026-11-09). The ELF the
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
| 2 | Phase 70's R7 and R8 once `$lit0` and `$b0` no longer collide | RESOLVED | they flip to accepted rows (`prog/gate-duplicate-label.chiral:176-177`), and mutants M1 and M3 drop R7 and R8 from the rows they expect red (`:211`, `:213`); `E272`'s insert-once stays and its mutants keep their route through R1-R6 (`duplicate-label.sh:66-71`), which still collide by the fixed runtime names |
| 3 | The fixed runtime labels (`heapptr` and its kin) | RESOLVED | out of this row: fixed spellings the emitter owns, refused by `E272` with the label named, which is what the row asks of a refusal |
| 4 | `#spec`, which has no caller | RESOLVED | wrapped like the rest; removing dead code belongs to whichever row next touches `optimize.chiral` |
| 5 | How it composes with `E295` | RESOLVED | one convention, two subjects: `E295` marks in messages, this row labels in the lowering; `str-shown` escapes bytes outside 0x20-0x7E (`docs/elements/catalog.md:726`) and `#(`, `:` and digits are inside, so a refusal naming a label prints it as built. No build order between them |
| 6 | How it composes with `E294` | RESOLVED | `E294` keys constructor resolution by the data name `dn` (`docs/elements/catalog.md:725`); `#(clo)` is a `dn` no source declaration shares, so a source `(data $clo …)` is an ordinary type and the map never holds two closure sums. Either may build first; the later one moves the other's `$clo` needles |
| 7 | How it composes with `E300` | RESOLVED | `E300`'s routines name a constructor by `(dn, cn)` read from declarations through `pin-decl` (`docs/elements/catalog.md:731`); the routines name source types, and an invented declaration in the list is unreachable by any literal they hold. A routine that ever names an invented type calls this row's constructor. No build order |
| 8 | How it composes with `E297` | RESOLVED | cells take `lit-label (nlits + k)` (`E297` SPEC `:148-149`) and inherit `#(lit:n)` with no edit of their own |

**Position sweep.** The module builds names that the label table and every refusal read
downstream, which is Shard 3's position in [[banks/attack-position]] (`docs/banks/attack-position.md:97-103`).
Each class it lists:

| class | answer |
|---|---|
| CWE 74, injection into a downstream reader | construction: a source name cannot hold `(` (§2, the reader), and every invented label opens `#(` |
| CWE 116, encoding for the reader | construction: numeric fields fixed in count per kind, the one free text field last, so a label parses back by kind |
| CWE 117, neutralization in a log or message | `E295`: a refusal naming a label prints it through `str-shown` (`docs/elements/catalog.md:726`); an atom may hold a control byte other than tab, CR and LF (`sexp.chiral:65-66`), and `E295` escapes it |
| CWE 93, CR and LF | construction: an atom ends at CR and LF (`sexp.chiral:65-66`, `:74-78`) |
| CWE 838, encoding mismatch | named limit: a label is bytes end to end, one encoding, and no consumer decodes it |
| CWE 88, 113, 22 (argument, header, path) | named limit: a label never leaves the compiler; the ELF carries no symbol table (§2) |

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
  `| E<NN> | **Every label the lowering invents is one no source name can spell**: one x64-free module of name constructors returns #(<kind>:<fields>) for the closure sum, its constructors, the apply stubs, arm probes, lifted fields, outlined cases, specialized copies, literals and join labels; disp? tests the #(applyn: prefix; the kind tag keeps two inventions apart; runtime labels stay E272's | law | Lean 4 inaccessible names; GHC $w/$s; Scheme gensym; assembler .L labels (pinning owed) | IMPL | PRB-196: (def $applyn1 …) refused as "partial application", (data $clo () (zz)) as "branch not a ctor"; checker-core-CK53.md:232 settles #(...) for a thing no source wrote | SH |`
- **Ledger row:**
  `| E<NN> | erase | design | Every invented lowering label takes #(<kind>:<fields>) from one constructor module; source names $applyn1, $clo, f$0, $lit0, $b0 all accepted beside the forms they once hit | lowering-and-emit/LE44, PRB-196 | SH |`
- **Size:** about 350 lines over 24 to 27 files. Basis: eleven one-line sites in seven `lib`
  files and one new module near 40 lines; `disp?`; the five probe programs and two gate programs
  of §2's reader table, two of them prefix tests; three gate scripts and six samples whose needles
  move; Phase 70's R7, R8 flipped and M1, M3 re-expected; one new phase (requirement 1), near 150
  lines, whose rows are §2's probes P1, P2, P4 and P5, each expected to compile and print its value,
  and whose mutants each restore one old spelling at one site: `u-apply-name` to `$applyn<n>`
  reddens P4, the closure sum to `$clo` reddens P5, the outline to `<name>$<n>` reddens P1, the
  lift to `<g>$<i>` reddens P2. P3 stays `E272`'s, a refusal.
- **Related:** [[arcs/parts/checker-core-CK53]], `E272`, `E294`, `E295`, `E297`, `E300`, PRB-196.
