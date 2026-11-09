---
row: checker-core/CK53
arc: checker-core
title: a refusal's text carries no control byte from the source
kind: law
origin: new
req: 3
status: audited
updated: 2026-11-08
---

# checker-core/CK53: a refusal's text carries no control byte from the source

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** every byte of source text that reaches a printed refusal reaches it escaped, in one
  form that reads back to the source bytes and that no other source text prints as. The compiler's
  stderr then holds printable ASCII and the newline alone, and each newline in it is the compiler's.
- **Serves:** requirement 3 of [[arcs/checker-core-arc]], "A rule the tree records as refusing
  refuses every case it claims to refuse." `docs/definitions/bug-classes.md:505` records CWE-116
  for output read by its reader and leaves terminal output unmeasured; PRB-182 measured it.
- **Goal:** [[goals/enforcement]], condition 1 (`docs/goals/enforcement.md:27-39`), through that
  register row.

## 2. What the tree holds

Measured 2026-11-08 at `2a37c0ff`, the working tree dirty in files this row does not read.

- **Bank:** [[banks/attack-position]] Shard 3, swept for the terminal at
  `docs/banks/attack-position.md:175-189`, researched in `records/findings.md` FD-182 (`:5709`).
  Its seven classes are copied and answered in §5a. [[banks/render]] shard U records the crossing
  itself: `put` takes a `Str` and "Nothing at the crossing distinguishes a control sequence from
  content" (`docs/banks/render.md:136`).

### 2.1 Where source text comes from

| what | where | holds |
|---|---|---|
| a name | `read-atom` (`lib/surface/sexp.chiral:168`) ends at `is-delim` (`:74-78`): space, tab, CR, LF, `(`, `)`, `"`, `;` | every other byte, ESC and bytes 0x80 to 0xFF included. A name cannot hold a newline, a CR, a quote or a paren |
| a string literal | `scan-str` (`:191-200`) takes any byte raw; `esc-char` (`:180-186`) reads `\n`, `\t`, and `\X` as `X` | any byte, a raw newline included. No escape spells ESC: `lib/protocol/render.chiral:270-271` builds byte 27 by hand for that reason |
| an import key | `_chirality_deps`, `bin/chirality-resolve.sh:139`, regex `[^"]+` | any byte but `"` |

The corpus holds no raw control byte in any `.chiral` or `.prog` under `lib/` and `prog/`, no
non-ASCII byte in a def, declare or data name, and no backslash in one (three `grep -P` runs, this
session). The compiler's own string literals under `lib/surface`, `lib/module`, `lib/typing`,
`lib/lowering` and `lib/prelude` hold no byte above 0x7E (the same run; `lib/protocol/render.chiral`
holds some and prints no refusal).

### 2.2 The routes, source text to a printed message

| route | site | today | reached by |
|---|---|---|---|
| R1 the `Reason` renderer | `dg-msg` (`lib/typing/diag.chiral:332-344`): the name payload of seven `Subject` arms in `dg-redeclared-msg` (`:346-360`) and in `dg-unbound-msg` (`:415-429`); `dg-subject-name` (`:167-180`) in `dg-judg-msg`, `dg-arrow-msg` and `dg-arity-msg`; `x` in `dg-arrow-msg` (`:410-413`); `k` at `:479` | raw | every `load:` line, `front-load` (`lib/lowering/compile-front.chiral:514`) |
| R2 text flattened before it enters a `Reason` | `p-err` at `lib/surface/surface.chiral:196`, `:476`, `:489`, `:492`; `sexp-brief` (`lib/surface/parse.chiral:459-464`), whose `s-str` arm wraps a literal in quotes raw (`:463`) and whose `s-list` arm joins a whole subtree with no bound (`:464`), joined by `ritem-bad` at `:469`; `step-err` at `:1391`; `mf-msg` (`:842-861`); `k-msg` (`:1189-1209`), whose arms join a module coordinate's name, category, altitude and extent key raw, reaching `step-err` at `:1337`; `sh-msg` (`lib/module/loader.chiral:286-291`); each reaches `dg-relay-msg` (`diag.chiral:524-530`) as `m` | raw | probes a and e below |
| R3 the totality verdict | `tot-holdout-msg` (`lib/typing/totality-check.chiral:160-161`) | raw | `front-load`, `compile-front.chiral:517` |
| R4 the peel and the skip chain | `why-ty` and `why-targs` (`compile-front.chiral:285-299`) join `dn` raw and print types through `peel-pp` (`:280`); `defunc-lines` (`lib/lowering/skip-diag.chiral:44`), `leaf-label` (`:92`), `blame-chain`, `format-blame` (`:127`); `lib/lowering/compile-all.chiral:64`; `lib/lowering/compile-back.chiral:393`, `:425` | raw | `fr-err`, `compile-front.chiral:488`; `ca-err` |
| R5 the back half | `lib/lowering/tal/erase.chiral:175`, `:186`, `:212`, `:270`; `lib/lowering/compile-emit.chiral:381-397` | raw | `ca-err` |
| R6 the `Doc` printer | `pp-term`'s name leaves (`lib/surface/pretty.chiral:328-330`, `:337-338`, `:341-342`, `:376`, `:416`) take `d-text n` raw; `pp-quote` (`:275-278`) escapes through `pp-esc1` (`:259-266`), which knows four bytes (10, 9, 34, 92) and passes every other | names raw; a literal's other control bytes raw | `peel-pp` (live, R4); `dg-doc` (`diag.chiral:579`), which no module under `lib/` or `prog/` calls (PRB-182) |
| R7 the import resolver, both implementations | the shell resolver: `chirality-resolve: no module '$key'` (`bin/chirality-resolve.sh:227`), `module extension collision on '$key'` (`:192`); the native resolver: `res-err-msg` (`lib/module/resolve.chiral:425-440`) joins the key and two paths raw | raw | probe b below; `res-err-msg` is printed by `prog/resolve.prog:103` and carried into the native test runner's observation at `lib/evidence/test-floor.chiral:573` |
| reader errors | `sexp.chiral:220-243` | none: position and depth only | |

**The sink.** Every compiler refusal leaves through one call, `(trace m)` at
`prog/compiler.prog:20`, and `bin/chirality` copies it to the terminal: `cat "$err"` under
`check`, `head -c 600 "$err"` under `compile`. The sink sees one `Str` with the compiler's prose
and the source text already joined. A second consumer exists: the native test runner compiles a
root in process and carries the same `m` into an observation (`lib/evidence/test-floor.chiral:145`),
so a refusal reaches two writers, and an escape at the joins reaches both.

**Probes**, each one contained `bin/chirality check` (1024 MB), stderr read by `od -c`, sources in
the session scratchpad `ck53/`:

| probe | source | stderr |
|---|---|---|
| a | `(def g I64 zz` ESC `[2Jzz)` | `load: unknown name zz\033[2Jzz`, byte 27 raw (R2, PRB-182 reproduced) |
| b | `(import "zz` ESC `[2Jzz")` | `chirality-resolve: no module 'zz\033[2Jzz'`, byte 27 raw (R7) |
| c | `(def g I64 "a` ESC `[2Jb")` | `load: type mismatch`: no source text printed |
| d | a case arm named `m` ESC `[31mk` | `load: branch names a non-constructor`: no source text printed |
| e | a row item `"a` LF `chirality check: g.chiral OK` ESC `[31m"` | `load: row item: "a`, a raw newline, then a second line reading `chirality check: g.chiral OK` and byte 27 (R2, a forged line, CWE-117) |

The census of R1 to R7 is by single-line `grep` over `str-cat` beside an error constructor, so a
message built across several lines is missed. The audit's grep for every `(def ...-msg` renderer
under `lib/` found two the census had missed, `k-msg` (R2) and `res-err-msg` (R7), both now in the
table; the SPEC owes the full census.

**Marks for what no source wrote.** The printer marks an index outside its scope `#3`
(`pp-name-at`, `lib/surface/pretty.chiral:96-101`), whose comment sets it apart as the one
output no source wrote (`:89-91`). `E278` adds `#unresolved` for an index below 0 (its SPEC, `:162`, `:418`),
and `E292` marks an elided subterm `(t-global "#(elided)")` (`docs/elements/catalog.md:723`). The
elaborator binds a `do` step's discarded value under the name `#u`
(`lib/surface/surface.chiral:393`, `:395`). A name may begin with `#`, since `read-atom` ends an
atom only at `is-delim` (`sexp.chiral:74-78`), so `#3`, `#unresolved` and `#u` are each a name
source can write; `(` ends an atom, so no source name holds `#(elided)`. Two probes, contained
`bin/chirality check`, sources in the session scratchpad `ck53a/`:

| probe | source | result |
|---|---|---|
| f | `(def #3 I64 5) (def g I64 #3)` | `OK`: a global spelled as the printer's out-of-scope mark |
| g | `(data Unit () (unit)) (def g I64 (do unit #u))` | `load: type mismatch`. The source name `#u` resolves to the elaborator's own binder, of type `Unit`; with no binder it would read `unknown name #u` |

**Other escapers in the tree.** `lib/protocol/json.chiral:50-62` escapes five bytes for JSON
(`"`, `\`, LF, tab, CR) and passes ESC raw; it writes JSON and no refusal reaches it.
`lib/protocol/apc.chiral:132` turns a nibble into a hex digit inside the protocol layer, which
`lib/prelude/` does not import.

### 2.3 What composes

| element | edits | how it meets this row |
|---|---|---|
| `checker-core/CK55` | `doc->str`, `pp-quote`'s accumulation | its design leaves `pp-esc1` the one per-byte decision and has `CK53` escape where text enters the `Doc` (`docs/arcs/parts/checker-core-CK55.md:198-202`, `:298-315`) |
| `E292` | the read-back in `lib/typing/kernel.chiral` | charges a name or literal 1 per byte and cuts at whole nodes; its marker is `#(elided)`, "a name no source can spell" (`docs/elements/catalog.md:723`); `diag.chiral` and `pretty.chiral` unedited (`docs/elements/specs/E292-refusals-read-back-spends-weight-SPEC.md:44-47`) |
| `E278` | `pp-name-at` | prints an index below 0 as `#unresolved` (`docs/elements/specs/E278-stuck-case-own-neutral-unresolved-SPEC.md:162`); under §5 the mark becomes `#(unresolved)` and the word stays the author's |
| `E277`, `E279`, `E286`, `E289`, `E290`, `E291`, `E293` | kernel rules and new `Judg` arms | each adds a message whose names reach R1 through `dg-subject-name`; none adds a route |
| `surface-syntax/SY8` | the reader's text policy | owns which bytes a name or literal may hold; `docs/arcs/parts/surface-syntax-SY6.md:249` defers `\r`, `\0` and `\xHH` joining the escape set to it |

**Prior art.** rustc replaces ASCII control characters in a diagnostic's source snippet with
Unicode Control Pictures, `OUTPUT_REPLACEMENTS` in `rustc_errors::emitter` (commit "Replace ASCII
control chars with Unicode Control Pictures", found by search 2026-11-08, unpinned). Python's
`repr` writes `\x1b`; git's `core.quotePath` and `ls -b` write octal `\033`; both from knowledge,
unpinned. FD-182 states CWE-150's advice: neutralize before output reaches a terminal, which may
require each character be printable or allowed whitespace. Pinning these sources is owed with
FD-182's own (MO130).

## 3. The delta

1. **One escaper.** Nothing under `lib/` maps every byte outside 0x20 to 0x7E to text that shows
   it: `pp-esc1` knows four bytes (`pretty.chiral:259-266`) and JSON's `esc-one` five
   (`json.chiral:50-62`).
2. **Its application at every route.** R1 to R7 join source text raw, at about thirty-five sites
   in fourteen files and one shell script, and probes a, b and e print control bytes and a forged
   line.
3. **A gate.** No `tools/test/*.sh` sends a control byte through a refusal; the suite cannot see a
   route that leaks.
4. **A bound on the flat brief.** `sexp-brief` joins a whole subtree (`parse.chiral:464`), which
   neither `E292` nor `CK55` reaches (`docs/banks/attack-position.md:187`).
5. **Marks no source can write.** Probes f and g: three of the four marks for invented things are
   spellable names.

**Verdict:** a real delta, five parts that constrain each other: the gate's byte property needs
every route escaped, and the escaper's injectivity means nothing to a reader while a mark and a
name can print alike.

## 4. The shapes

### Shape A: escape at the sink
- **Form:** `compile-main` escapes `m` before `trace` (`prog/compiler.prog:20`), or `bin/chirality`
  filters `$err`.
- **Costs:** one site.
- **Forbids:** nothing it should. The sink holds prose and source joined, so it cannot tell probe
  e's newline from a newline `peel-pp` breaks a line with; passing newlines lets e forge its line,
  escaping them flattens every broken `Doc`. It cannot escape `\` without doubling the
  compiler's own `\n` in `pp-quote` output, and without that `zz\x1bzz` written as a name and `zz`
  ESC `zz` print alike. Two writers carry refusals (§2.2, the sink), so it is two sites. It
  escapes after `CK55`'s measure, which `CK55` §5b.3
  (`checker-core-CK55.md:309-312`) rules out.

### Shape B: the reader holds it
- **Form:** `read-atom` refuses a byte outside 0x21 to 0x7E in a name; literals keep their bytes.
- **Costs:** a surface change, and the line SY8 is blocked on (`docs/arcs/surface-syntax-arc.md:197`).
- **Forbids:** a control byte in a name, by construction, and every non-ASCII name, which SY8 has
  not ruled. Literals still reach R2 and R6 (probe e is a literal), and import keys R7. It leaves
  most of the delta.

### Shape C: escape where source text enters a message, by one function
- **Form:** one escaper in `lib/prelude/`, applied at each route's join: inside each carrier's
  renderer (`dg-msg`'s arms, `mf-msg`, `sh-msg`, the skip-chain formatters) and at each ad hoc
  `str-cat`; `pp-esc1` delegates to its per-byte decision and `pp-term`'s name leaves call it; the
  shell resolver gets the same form in bash. Carrier payloads (`Subject`, `SkRec`, `MfErr`) stay raw
  evidence: `skrec-name` is a lookup key (`compile-back.chiral:367`) and `dg-subject-name` is read
  by `tools/test/samples/e157_diag.prog:122`.
- **Costs:** about thirty-five one-call edits, and a gate, since a new message site can forget.
- **Forbids:** a control byte reaching the sink from any route the gate exercises.

### Shape D: a type for source text
- **Form:** names carried as their own type from reader to `Sig`, whose one projection to `Str`
  escapes.
- **Costs:** every `Str` name in `Term`, `Sig`, `Subject` and the back half retyped, and every
  `str-eq` lookup over them.
- **Forbids:** forgetting, by construction. The cost crosses every element in the closure, and
  no carrier in the tree types its names so.

## 5. The call

- **Chosen:** Shape C. A rules itself out on probe e and on `CK55` §5b.3. B is SY8's and leaves
  literals and keys. D buys construction at a cost no row here can carry; C's gate holds the
  property over every route the census names, and §5a states what it does not reach.

**The escaper.** `str-shown : (-> Str Str)` over a per-byte decision, home `lib/prelude/string.chiral`,
which imports only `prelude/prelude` and `prelude/ord` (`string.chiral:6-7`), so no import of it
closes a cycle. `diag.chiral`, `compile-front.chiral` and `pretty.chiral` reach it through
`prelude/doc` (`lib/prelude/doc.chiral:52`) and `compile-back.chiral` imports it directly; each other
module §2.2 names gains one `(import "prelude/string")`. The per-byte table:

| byte | prints |
|---|---|
| 10 | `\n` |
| 9 | `\t` |
| 34 | `\"` |
| 92 | `\\` |
| 0 to 31 otherwise, 127, 128 to 255 | `\x` and two lowercase hex digits: ESC prints `\x1b` |
| 32 to 126 otherwise | itself |

The first four are `pp-esc1`'s rows today, so Phase 18's golden `w6-12` (`tools/test/pretty.sh:178`)
stays byte-identical. The map is injective: in its output a `\` is always followed by `n`, `t`,
`"`, `\` or `x` and two hex digits, so the output reads back to one byte string, and the name
written `zz\x1bzz` prints as `zz\\x1bzz` where `zz` ESC `zz` prints as `zz\x1bzz`. Every output
byte is in 0x20 to 0x7E.

`str-shown` scans first and returns its argument when no byte needs a row; otherwise it escapes
each half of the range and joins the two with one `bcat`, so a string of `n` bytes costs
`O(n log n)` copies. Per-byte accumulation onto a growing string, `pp-esc-go`'s form
(`pretty.chiral:269-273`), is quadratic, which R2 reaches with a megabyte literal. A single
allocation waits on `E84`'s `bytes-concat`, which is `design` (`docs/elements/ledger.md:175`).

**Once, at the join.** Each source byte is escaped once, where it enters a message. A relay passes
a built message through unchanged: `dg-relay-msg` (`diag.chiral:524-530`), `mf-elab`
(`parse.chiral:861`), `compile-all.chiral:64`'s join of `m`, and the native runner's observation
(`test-floor.chiral:145`). An escape at a relay doubles every `\` the join wrote, and the reader
then decodes `\\x1b` as a backslash followed by `x1b`, so the gate carries a fixture for it.

**The flat brief's bound.** `sexp-brief` threads a remaining budget, charging a symbol or literal
its raw byte count and a list 2 for its parentheses; the first node heavier than what remains
prints `#(elided)` and the walk returns at once, `E292`'s rule over a `Sexp`
(`docs/elements/catalog.md:723`). Each leaf goes through `str-shown` inside the arm, so the brief's
own quotes and parentheses stay unescaped. The budget is `E292`'s figure, 4096, held once as
`refusal-budget` in `lib/prelude/string.chiral` beside `str-shown`; whichever of `CK53` and `E292`
builds second reads that one definition. A brief then prints at most four times 4096 bytes of
source and one mark.

**Marks no source can write.** Every mark for a thing no source wrote takes the form `#(...)`:
`pp-name-at`'s out-of-scope index prints `#(3)` (`pretty.chiral:98`, `:101`), the elaborator's
discarded binder becomes `#(u)` (`surface.chiral:393`, `:395`), `E292` keeps `#(elided)`, and
`E278`'s mark becomes `#(unresolved)`. No source name holds `(`, since `(` ends an atom
(`sexp.chiral:74-78`), and the printer writes `(` only to open a form, at `pp-form` and `pp-call`
(`pretty.chiral:61-79`), each of which follows a leaf with a break, so no printed term holds `#(`
except where a mark was written. A literal holding `#(` prints inside `pp-quote`'s quotes. The
confusion is then unconstructible from source and holds on a route that forgot its escape.
Escaping `#` in names instead would print the corpus's every `#` as `\x23`, take a second table
or a bypass for the marks themselves, and hold only where the escape runs.

What it changes in `E278`, which is `design` (`docs/elements/ledger.md:531`): its SPEC's
decision 6 (`E278-stuck-case-own-neutral-unresolved-SPEC.md:162`), the printer line at `:418`,
the U9 fixture's needle at `:601` and `MP1`'s original at `:636` read `#(unresolved)`; `E289`'s
catalog row and SPEC (`E289-refusal-reads-back-what-built-SPEC.md:159`, `:397`, `:531`) follow.
The word stays the author's to change, as decision 6 records, and that veto stays open; this row
settles only the delimiters. `CK53` and `E278` both edit `pp-name-at`, and whichever builds second
re-takes it. A revisit of the `E278` SPEC against this row carries the edit.

**Prior art for the marks.** Lean 4 prints an inaccessible hygienic name with a dagger, `w✝`,
which a user identifier cannot hold (Lean Zulip archive threads on hygienic binder names and
`inaccessibleFVars`, found by search 2026-11-08, unpinned). GHC names its generated bindings with a
leading `$`, as in `$fShowInt`, and rustc prints `{closure#0}`; both from knowledge, unpinned.
Each spells its invented names with a character its own identifiers exclude, the choice made here.
Pinning is owed with MO130.

**The order with `E292` and `CK55`.** One refusal's text is built in three steps, each on the
previous one's output:

1. `E292` reads the two types back under its weight budget, charging each name and literal its
   raw byte count and cutting at whole nodes, so a literal reaches the printer whole or as
   `#(elided)`.
2. `CK53` escapes at each `d-text` that holds source text, so the `Doc` holds no control byte.
3. `CK55` measures the escaped text and copies it once, writing only `"\n"`, spaces, `;` and
   digits of its own (`checker-core-CK55.md:306-308`).

Neither undoes the other. `E292` never sees an escape, so no cut lands inside one; escaping
multiplies a byte by at most four, so a refusal that fills the budget prints at most four times
the bytes `E292` charged, a constant. `CK55` counts the bytes `CK53` wrote, so its columns are the
printed columns, and its sink inspects no byte. `CK53` and `CK55` edit `pretty.chiral` at disjoint
definitions (`pp-esc1` and the name leaves here, `pp-quote`'s accumulation there); Phase 18's
`t-lit-s` mutant (`tools/test/pretty.sh:286`) is re-pinned by whichever builds second.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Escape or strip | RESOLVED: escape | `docs/banks/attack-position.md:185`: a stripped or partial escape drew a fake prompt; escaped bytes stay visible as text |
| 2 | Which bytes | RESOLVED: every byte outside 0x20 to 0x7E, and `\` and `"` | `docs/banks/attack-position.md:181`; `\` for injectivity (§5 above); `"` because `pp-quote` already escapes it |
| 3 | Whether UTF-8 letters pass | RESOLVED: escaped, bytewise | the bank row at `:181` says every byte outside printable ASCII; a bidi control (U+202E) and an encoded C1 control are UTF-8 sequences, and passing letters needs the text policy. No name in the corpus holds a non-ASCII byte (§2.1). If SY8 types text, which code points pass is DEFERRED(`surface-syntax/SY8`) |
| 4 | The form | RESOLVED: `\xHH`, lowercase, beside `\n`, `\t`, `\"`, `\\` | ASCII-only output, so the gate states one byte property; it is the candidate `docs/arcs/parts/surface-syntax-SY6.md:249` names for the escape set. Control Pictures (rustc) are non-ASCII and take a UTF-8 terminal |
| 5 | `pp-term-doc`'s output stops being source for a literal holding an escaped byte, since the reader reads `\x1b` as `x1b` (`sexp.chiral:180-186`), and for a name holding `\` or a byte outside printable ASCII, since a name prints escaped and the reader reads an atom with no escapes (`:168-175`) | RESOLVED for display; the read half DEFERRED(`surface-syntax/SY8`) | no name in the corpus holds such a byte (§2.1); the printer's two callers are displays, `diag.chiral:754` and `compile-front.chiral:280` (grep this session); the round-trip law is `E146`'s, `design` (`docs/elements/ledger.md:150`; `tools/test/pretty.sh:687`); once SY8 admits `\xHH` the two forms agree |
| 6 | Where the escape lands | RESOLVED: in each renderer, payloads raw, once per byte | the payloads are read as keys by live code, `skrec-name` at `compile-back.chiral:367` and `dg-subject-name` at `tools/test/samples/e157_diag.prog:122`; `CK55` §5b.1 composes with it; once, by the paragraph above |
| 7 | The resolver's form | RESOLVED: the same table, in bash under `LC_ALL=C` for the shell resolver and `str-shown` in `res-err-msg` for the native one | `docs/banks/attack-position.md:181` names every byte outside printable ASCII; one form for one datum is the regularity test of `docs/definitions/design-principles.md:22-24` |
| 8 | A source name that spells a printer mark: `#3`, `#unresolved`, `#u` (PRB-192; probes f, g) | RESOLVED: every mark takes the form `#(...)`; the word `unresolved` stays open to the author's veto | the reader's delimiter set (`sexp.chiral:74-78`) makes `(` unspellable in a name, `E292`'s `#(elided)` is the tree's precedent (`docs/elements/catalog.md:723`), and the printer's own comment sets the mark apart as output no source wrote (`pretty.chiral:89-91`); the paragraph above |
| 9 | The flat brief's bound | RESOLVED: `E292`'s budget and cut rule over a `Sexp`, one `refusal-budget` | `docs/banks/attack-position.md:187` gives the flat route to this row; `E292`'s rule (`docs/elements/catalog.md:723`) |

### 5a. The position sweep: Shard 3, the terminal

Copied from `docs/banks/attack-position.md:179-188`, each class with today's state and how
Shape C holds it.

| class | CWE | today | held by |
|---|---|---|---|
| a control sequence the terminal executes (clear, move, recolour) | 150 | probes a, b: ESC raw through R2 and R7 | gate: `str-shown` at every route; the phase sends ESC through one fixture per route and asserts every stderr byte in 0x20 to 0x7E or 0x0A, with a mutant per carrier that drops the call |
| a sequence that makes the terminal answer back (title or status reporting) | 150 | as above: no route filters ESC | the same gate: ESC never reaches the sink, so no sequence starts |
| a sequence that writes the clipboard or opens a link (OSC 52, OSC 8) | 150 | as above | the same gate: OSC opens with ESC `]` and ESC is escaped |
| forged lines: a newline or carriage return that makes one message read as two | 117 | probe e: a literal's raw newline forges a line through `sexp-brief` (R2); a name cannot hold LF or CR (`sexp.chiral:74-78`) | gate: LF prints `\n`, CR `\x0d`; each fixture asserts its line count |
| a fake prompt drawn by stripped or partial escapes | 150 | no stripper exists | construction within the escaper: it removes no byte, and its output is injective (§5) |
| source written to read differently than it compiles (bidi, homoglyphs) | 150 | PRB-102 OPEN: the reader admits U+202E and a Cyrillic `а` (`records/lenses/problems.md:1443`), so the bank's "the reader refuses them" does not hold today | for the echo: every byte above 0x7E printed as `\xHH`, so a bidi control shows as `\xe2\x80\xae` and a homoglyph name shows its bytes. The source itself is SY8's, blocked |
| an echoed literal of unbounded length | 400 | `E292` and `CK55` bound the `Doc` path; R2's `sexp-brief` joins a whole subtree (`parse.chiral:464`) outside both | construction: `sexp-brief` spends `refusal-budget` and cuts at whole nodes (§5). A name echoes one token, four bytes per byte at most; the token's length is `surface-syntax/SY7`'s bound (`docs/arcs/surface-syntax-arc.md:196`). `str-shown`'s cost `O(n log n)` |
| a source name that spells a printer mark (`#3`, `#unresolved`, `#elided`) | 150 | probe f: `#3` is a global; probe g: `#u` reaches the elaborator's binder | construction: every mark is `#(...)`, which no name holds (§5, question 8); the gate's mark rows |

### 5b. The gate, route by route

One phase. Each fixture holds raw bytes written by the gate script, runs through contained
`bin/chirality check` or the named program, and asserts every stderr byte in 0x20 to 0x7E or 0x0A,
its line count, and the escaped text named. Each mutant is red on its fixture.

| route | fixture | mutant |
|---|---|---|
| R1 | two defs named `a` ESC `b`: `load: definition redeclared: a\x1bb` | `dg-redeclared-msg`'s `subj-def` arm joins `n` raw |
| R2 | probe a: `load: unknown name zz\x1b[2Jzz`; probe e: one line holding `\n`; a coordinate `(module m` ESC `x (cat Q) (alt upper))`: `k-msg`'s category line with `\x1b` | `surface.chiral:196` raw; `sexp-brief`'s `s-str` arm raw; `k-msg`'s `k-cat-unknown` arm raw |
| R2, the bound | a row item holding a 20,000-byte literal, and one holding 5,000 symbols: each prints `#(elided)` and stderr stays under 17,000 bytes | the budget check removed from `sexp-brief` |
| R3 | a `(total)` profile over a def named `d` ESC `x` that the totality check cannot prove: `def d\x1bx not proven total` | `tot-holdout-msg` joins `nm` raw |
| R4 | an entry reaching a def named `h` ESC `x` that calls an extern that does not lower: the skip chain names `h\x1bx` | `leaf-label` and `blame-chain` join `dn` raw |
| R5 | a profile whose port set omits an extern named `p` ESC `x` the entry crosses: `E76 profile REFUSED emit: crossing p\x1bx` | `compile-emit.chiral:386` joins the extern raw |
| R6 | Phase 18 rows: `pp-term-doc` of a `t-global` whose name holds byte 27 prints `\x1b`, of a `t-lit-s` holding byte 27 prints `"\x1b"`; live through `peel-pp`: a def the peel drops whose type prints such a name | a name leaf takes `d-text n` raw; `pp-esc1`'s `\x` row removed |
| R7 | probe b through `bin/chirality check`: `no module 'zz\x1b[2Jzz'`; `prog/resolve.prog` fed a root importing the same key: `resolve: module not found: zz\x1b[2Jzz` | the bash escape bypassed; `res-err-msg` joins `name` raw |
| injectivity | a name `zz\x1bzz`, written with a backslash, and a name `zz` ESC `zz`, each in an unknown-name refusal: `zz\\x1bzz` and `zz\x1bzz` | the `\\` row dropped |
| once | a name holding `\` relayed through `p-err` and `dg-relay-msg`: `\\` exactly once | `dg-relay-msg` also escapes |
| marks | a Phase 18 row: an out-of-scope index prints `#(3)`; probe f with a refusal naming `#3` prints `#3`; probe g's `(do unit #u)` refuses `unknown name #u` | the fallback back to `#` and the index; `#(u)` back to `#u` |

`erase.chiral`'s four sites (`:175`, `:186`, `:212`, `:270`) refuse a prim or constructor the
checker has already resolved, so no checked source may reach them; each takes `str-shown`, and the
SPEC either builds a fixture that reaches one or names the four as the sites no fixture reaches.

Not reached by the gate: a route the census missed and no fixture exercises. The census is the
SPEC's, and the byte property of the phase holds over every refusal its fixtures produce.
Outside this row: a path the person types on their own command line (`bin/chirality`'s `$1`,
`--entry`), and programs that print source by purpose (`prog/scriba`, `prog/prose-lint.prog`),
each the first design that writes for that output to sweep. The tree's own maintenance tools print
tracked source by purpose as well (`tools/pack/pack.py`, `tools/paren-audit/paren-audit.py`,
`tools/ledger-lint/ledger-lint.py`), and the corpus holds no raw control byte (§2.1). The names
the lowering invents (`$clo`, `$applyn`, `#spec`, at `lib/lowering/upper/closconv.chiral:1351`,
`:1440` and `lib/lowering/upper/optimize.chiral:262`) are labels below the check; whether a source
name can spell one is unmeasured. `bin/chirality compile` cuts stderr at 600 bytes
(`bin/chirality:133`), which may end inside an escape and writes no byte outside printable ASCII.

## 6. The mint packet

- **Elements:** one. The escaper, its application, the brief's bound, the marks and the gate
  constrain each other: the gate's byte property is false until every route escapes, each route's
  form is the escaper's, the brief's cut prints a mark, and injectivity reads true only while no
  name prints as a mark.
- **Band:** `UNASSIGNED`. [[arcs/checker-core-arc]] holds no reserved block.
- **Catalog row:**
  `| E<NN> | **A refusal's text carries no control byte from the source**: str-shown in lib/prelude/string.chiral escapes every byte outside 0x20-0x7E as \xHH beside \n \t \" \\ (injective, output printable ASCII, O(n log n) by halves), once per byte where source text joins a message, relays passing messages through: dg-msg's name arms, the relayed p-err/step-err/mf-msg/k-msg/sh-msg sites, sexp-brief, tot-holdout-msg, the peel and skip-chain formatters, the back half's erase and emit refusals, pp-term's name leaves and pp-esc1; both import resolvers print the same form (bin/chirality-resolve.sh, res-err-msg). sexp-brief spends refusal-budget (4096, E292's figure, held once in string.chiral) and cuts at whole nodes as #(elided). Every mark for a thing no source wrote is #(...), which no name holds: pp-name-at's #(i), the do binder #(u), E278's #(unresolved) (the word open to the author). Carrier payloads stay raw | law | CWE-150, CWE-117; rustc's control-picture replacement; Python repr's \x escapes; Lean 4's dagger on inaccessible names (FD-182, pinning owed) | IMPL | PRB-182: load: unknown name zz\033[2Jzz clears the terminal; a literal's newline forges a line through sexp-brief. PRB-192: a global named #3 and the do binder #u are spellable | SH |`
- **Ledger row:**
  `| E<NN> | diagnostics | design | A refusal's text carries no control byte from the source: one escaper (lib/prelude/string.chiral) once at every join of source text into a message, R1-R7 of checker-core/CK53 §2.2, both resolvers (bin/chirality-resolve.sh:192, :227; lib/module/resolve.chiral:425-440); sexp-brief bounded by refusal-budget; marks #(i), #(u), #(unresolved) unspellable; a phase per §5b: one fixture per route with ESC and LF, asserting stderr printable ASCII plus newline and its line count, injectivity, once, marks, the brief's bound, a mutant each | checker-core/CK53, PRB-182, PRB-192 | SH |`
- **Size:** about 17 files. The escaper and `refusal-budget` about 40 lines; `pp-esc1`, the name
  leaves and `pp-name-at`'s marks about 12; `diag.chiral` about 20 arm edits; R2 to R5 about 35
  one-call edits over ten files, nine import lines, and `sexp-brief`'s budget about 25 lines; the
  `#(u)` binder 2 lines; the resolvers about 12 lines of bash and 3 calls in `res-err-msg`; the
  gate, a script of about 200 lines, about 14 fixtures and a phase line. Basis: the site counts of
  §2.2, one call per site, and §5b's rows.
- **Related:** `checker-core/CK55`, `E292`, `E278`, `E289`, `surface-syntax/SY7`,
  `surface-syntax/SY8`, [[banks/attack-position]], [[banks/render]], PRB-182, PRB-192, PRB-102,
  FD-182.

## 7. Design audit, 2026-11-08

`pipeline-audit` at DESIGN level, at `7bf299e6`. **Verdict: PASS, minted `E295`.** Between `2a37c0ff`, where §2
was measured, and `7bf299e6`, nothing under `lib/` or `bin/` moved and `prog/` gained only
`prog/gate-open-ro.chiral` (`git diff --stat`), so §2's line citations stand.

**What holds.** Every §2.2 site was opened at HEAD and carries the join §2.2 names, apart from the
FIXes below: the seven `Subject` arms, `dg-subject-name`, `dg-relay-msg`, the `p-err` lines,
`step-err`, `mf-msg`, `sh-msg`, `tot-holdout-msg`, `why-ty` and `why-targs`, the skip-chain
formatters, the four `erase.chiral` lines, `compile-emit.chiral:381-397`, the name leaves and
`pp-esc1`, the resolver's two lines, and the sink at `prog/compiler.prog:20`. The composing
citations into `CK55`, `E292`, `SY6`, the ledger, the bank and FD-182 say what §2.3 says. Check 2:
no escaper of every byte outside printable ASCII exists under `lib/` (`grep` for hex tables and
`(def ...hex`), so the delta is real. Check 4: deferrals point at roster rows `SY7` and `SY8`, as
audited designs do (`docs/arcs/parts/crypto-primitives-K21.md`, `emitted-speed-X12.md`).

**The escape, checked.** The map is injective: each output `\` opens one of five escapes, the five
are prefix-free, the hex is lowercase and two digits, and each byte has one form (LF is never
`\x0a`). A name's printed form equals another name's only if the two names are equal: a name
holding `\` prints it doubled, so the name `zz\x1bzz` cannot print as `zz` ESC `zz` does, and no
escaped form holds `(`, so none prints as a mark.

**PRB-192, settled.** Marks take the unspellable `#(...)` form (§5, question 8). The audit found a
fourth spellable name, the elaborator's `#u` binder, and probe g shows a source name reaching it,
which is a capture as well as a spoof; `#(u)` closes both. `E278`'s word `unresolved` stays the
author's; only its delimiters change, and the SPEC edits are listed in §5 for a revisit of `E278`.

**Probes re-run and added**, contained `bin/chirality check`, sources in
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/ck53a/`:
f and g as §2.2 records; `(import "zz\")` and `(import "zz\n")` reach the shell resolver as the
keys `zz\` and `zz\n`, which the reader reads as an unterminated string and as `zz` LF
(`sexp.chiral:180-186`), so the two resolvers read different keys from one source. That is a
parse differential outside this row's class, returned to the session.

**FIXes made here.**
- §2.2 R1: `dg-redeclared-msg` spans `:346-360` and `dg-unbound-msg` `:415-429`.
- §2.2 R2: `sexp-brief`'s `s-str` arm is `:463`, and `:469` is `ritem-bad`'s join; the unbounded
  `s-list` arm `:464` named; `k-msg` (`parse.chiral:1189-1209`) added, missed by the single-line
  census.
- §2.2 R7: the native resolver's `res-err-msg` (`lib/module/resolve.chiral:425-440`) added, printed
  by `prog/resolve.prog:103` and carried by the native test runner (`test-floor.chiral:573`).
- §2.2 sink: the native test runner is a second writer of compile refusals
  (`test-floor.chiral:145`); Shape A gains it as a cost.
- §2.2: the marks and probes f, g recorded; JSON's five-byte escaper and `apc.chiral`'s hex digit
  recorded beside §3's first item.
- §3: the flat brief's bound and the marks added to the delta.
- §5: `str-shown`'s home reaches four route modules today, three through `prelude/doc`; the rest
  gain one import each. Added: escape once at the join with relays passing through; the brief's
  budget; the marks' form and what it changes in `E278` and `E289`; prior art for the marks.
- §5 table: question 5 widened to names; questions 6 and 7 given settled citations; question 8
  resolved; question 9 added.
- §5a: the bank's eighth row copied (`:179-188`); the unbounded-literal row held by the budget.
- §5b added: a fixture and a mutant for every route, the bound, injectivity, once and the marks;
  the four `erase.chiral` sites named as possibly unreachable.
- §6: rows updated to the above; the ledger row gains its Cites cell (`docs/elements/ledger.md`
  rows carry six cells); the catalog class `STANDARD`, used by no row, set to `IMPL`, as `E240`'s
  implementation-backed row.

**FLAGs.** None blocking. The word inside `#(unresolved)` is the author's to veto, recorded in §5.

**Owed research.** Pinning rustc's `OUTPUT_REPLACEMENTS`, Python's `repr`, Lean 4's dagger and
GHC's `$` names, with FD-182's own sources (MO130).

