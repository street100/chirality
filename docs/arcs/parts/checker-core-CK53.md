---
row: checker-core/CK53
arc: checker-core
title: a refusal's text carries no control byte from the source
kind: law
origin: new
req: 3
status: draft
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
| R1 the `Reason` renderer | `dg-msg` (`lib/typing/diag.chiral:332-344`): the name payload of seven `Subject` arms in `dg-redeclared-msg` (`:346-358`) and in `dg-unbound-msg` (`:415-428`); `dg-subject-name` (`:167-180`) in `dg-judg-msg`, `dg-arrow-msg` and `dg-arity-msg`; `x` in `dg-arrow-msg` (`:410-413`); `k` at `:479` | raw | every `load:` line, `front-load` (`lib/lowering/compile-front.chiral:514`) |
| R2 text flattened before it enters a `Reason` | `p-err` at `lib/surface/surface.chiral:196`, `:476`, `:489`, `:492`; `sexp-brief` (`lib/surface/parse.chiral:459-464`), whose `s-str` arm wraps a literal in quotes raw, at `:469`; `step-err` at `:1391`; `mf-msg` (`:842-861`); `sh-msg` (`lib/module/loader.chiral:286-291`); each reaches `dg-relay-msg` (`diag.chiral:524-530`) as `m` | raw | probes a and e below |
| R3 the totality verdict | `tot-holdout-msg` (`lib/typing/totality-check.chiral:160-161`) | raw | `front-load`, `compile-front.chiral:517` |
| R4 the peel and the skip chain | `why-ty` and `why-targs` (`compile-front.chiral:285-299`) join `dn` raw and print types through `peel-pp` (`:280`); `defunc-lines` (`lib/lowering/skip-diag.chiral:44`), `leaf-label` (`:92`), `blame-chain`, `format-blame` (`:127`); `lib/lowering/compile-all.chiral:64`; `lib/lowering/compile-back.chiral:393`, `:425` | raw | `fr-err`, `compile-front.chiral:488`; `ca-err` |
| R5 the back half | `lib/lowering/tal/erase.chiral:175`, `:186`, `:212`, `:270`; `lib/lowering/compile-emit.chiral:381-397` | raw | `ca-err` |
| R6 the `Doc` printer | `pp-term`'s name leaves (`lib/surface/pretty.chiral:328-330`, `:337-338`, `:341-342`, `:376`, `:416`) take `d-text n` raw; `pp-quote` (`:275-278`) escapes through `pp-esc1` (`:259-266`), which knows four bytes (10, 9, 34, 92) and passes every other | names raw; a literal's other control bytes raw | `peel-pp` (live, R4); `dg-doc` (`diag.chiral:579`), which no module under `lib/` or `prog/` calls (PRB-182) |
| R7 the import resolver | `chirality-resolve: no module '$key'` (`bin/chirality-resolve.sh:227`), `module extension collision on '$key'` (`:192`) | raw | probe b below |
| reader errors | `sexp.chiral:220-243` | none: position and depth only | |

**The sink.** Every compiler refusal leaves through one call, `(trace m)` at
`prog/compiler.prog:20`, and `bin/chirality` copies it to the terminal: `cat "$err"` under
`check`, `head -c 600 "$err"` under `compile`. The sink sees one `Str` with the compiler's prose
and the source text already joined.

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
message built across several lines is missed; the SPEC owes the full census.

### 2.3 What composes

| element | edits | how it meets this row |
|---|---|---|
| `checker-core/CK55` | `doc->str`, `pp-quote`'s accumulation | its design leaves `pp-esc1` the one per-byte decision and has `CK53` escape where text enters the `Doc` (`docs/arcs/parts/checker-core-CK55.md:198-202`, `:298-315`) |
| `E292` | the read-back in `lib/typing/kernel.chiral` | charges a name or literal 1 per byte and cuts at whole nodes; its marker is `#(elided)`, "a name no source can spell" (`docs/elements/catalog.md:723`); `diag.chiral` and `pretty.chiral` unedited (`docs/elements/specs/E292-refusals-read-back-spends-weight-SPEC.md:44-47`) |
| `E278` | `pp-name-at` | prints an index below 0 as `#unresolved` (`docs/elements/specs/E278-stuck-case-own-neutral-unresolved-SPEC.md:162`) |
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

1. **One escaper.** Nothing under `lib/` maps a byte outside 0x20 to 0x7E to text that shows it;
   `pp-esc1` knows four bytes (`pretty.chiral:259-266`).
2. **Its application at every route.** R1 to R7 join source text raw, at about thirty sites in
   twelve files and one shell script, and probes a, b and e print control bytes and a forged line.
3. **A gate.** No `tools/test/*.sh` sends a control byte through a refusal; the suite cannot see a
   route that leaks.

**Verdict:** a real delta, three parts that constrain each other.

## 4. The shapes

### Shape A: escape at the sink
- **Form:** `compile-main` escapes `m` before `trace` (`prog/compiler.prog:20`), or `bin/chirality`
  filters `$err`.
- **Costs:** one site.
- **Forbids:** nothing it should. The sink holds prose and source joined, so it cannot tell probe
  e's newline from a newline `peel-pp` breaks a line with; passing newlines lets e forge its line,
  escaping them flattens every broken `Doc`. It cannot escape `\` without doubling the
  compiler's own `\n` in `pp-quote` output, and without that `zz\x1bzz` written as a name and `zz`
  ESC `zz` print alike. It escapes after `CK55`'s measure, which `CK55` §5b.3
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
  resolver gets the same form in bash. Carrier payloads (`Subject`, `SkRec`, `MfErr`) stay raw
  evidence: `skrec-name` is a lookup key (`compile-back.chiral:367`) and `dg-subject-name` is read
  by `tools/test/samples/e157_diag.prog:122`.
- **Costs:** about thirty one-call edits, and a gate, since a new message site can forget.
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
the base shelf every route's module already reaches. The per-byte table:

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
| 5 | `pp-term-doc`'s output stops being source for a literal holding an escaped byte, since the reader reads `\x1b` as `x1b` (`sexp.chiral:180-186`) | RESOLVED for display; the read half DEFERRED(`surface-syntax/SY8`) | the printer's two callers are displays, `diag.chiral:754` and `compile-front.chiral:280` (grep this session); the round-trip law is `E146`'s, `design` (`docs/elements/ledger.md:150`; `tools/test/pretty.sh:687`); once SY8 admits `\xHH` the two forms agree |
| 6 | Where the escape lands | RESOLVED: in each renderer, payloads raw | Shape C; `CK55` §5b.1 |
| 7 | The resolver's form | RESOLVED: the same table, in bash under `LC_ALL=C` | one form across every refusal the terminal reads |
| 8 | A source name that spells a printer marker: `#elided` checks (PRB-182), so `#3` and `#unresolved` (`pretty.chiral:98`, `:101`; `E278`) print as text a source name can write | outside this row: printable bytes, a spoofed marker | reported for a roster row. `E292`'s `#(elided)` shows the form that closes it, since `(` ends an atom (`sexp.chiral:74-78`) |

### 5a. The position sweep: Shard 3, the terminal

Copied from `docs/banks/attack-position.md:179-187`, each class with today's state and how
Shape C holds it.

| class | CWE | today | held by |
|---|---|---|---|
| a control sequence the terminal executes (clear, move, recolour) | 150 | probes a, b: ESC raw through R2 and R7 | gate: `str-shown` at every route; the phase sends ESC through one fixture per route and asserts every stderr byte in 0x20 to 0x7E or 0x0A, with a mutant per carrier that drops the call |
| a sequence that makes the terminal answer back (title or status reporting) | 150 | as above: no route filters ESC | the same gate: ESC never reaches the sink, so no sequence starts |
| a sequence that writes the clipboard or opens a link (OSC 52, OSC 8) | 150 | as above | the same gate: OSC opens with ESC `]` and ESC is escaped |
| forged lines: a newline or carriage return that makes one message read as two | 117 | probe e: a literal's raw newline forges a line through `sexp-brief` (R2); a name cannot hold LF or CR (`sexp.chiral:74-78`) | gate: LF prints `\n`, CR `\x0d`; each fixture asserts its line count |
| a fake prompt drawn by stripped or partial escapes | 150 | no stripper exists | construction within the escaper: it removes no byte, and its output is injective (§5) |
| source written to read differently than it compiles (bidi, homoglyphs) | 150 | PRB-102 OPEN: the reader admits U+202E and a Cyrillic `а` (`records/lenses/problems.md:1443`), so the bank's "the reader refuses them" does not hold today | for the echo: every byte above 0x7E printed as `\xHH`, so a bidi control shows as `\xe2\x80\xae` and a homoglyph name shows its bytes. The source itself is SY8's, blocked |
| an echoed literal of unbounded length | 400 | `E292` and `CK55` bound the `Doc` path; R2's `sexp-brief` and the name sites print source text linear in the source, outside both | limit: printed text at most four times the source bytes it echoes, no amplification; `str-shown`'s cost `O(n log n)` |

Not reached by the gate: a route the census missed and no fixture exercises. The census is the
SPEC's, and the byte property of the phase holds over every refusal its fixtures produce.
Outside this row: a path the person types on their own command line (`bin/chirality`'s `$1`,
`--entry`), and programs that print source by purpose (`prog/scriba`, `prog/prose-lint.prog`),
each the first design that writes for that output to sweep.

## 6. The mint packet

- **Elements:** one. The escaper, its application and the gate constrain each other: the gate's
  byte property is false until every route escapes, and each route's form is the escaper's.
- **Band:** `UNASSIGNED`. [[arcs/checker-core-arc]] holds no reserved block.
- **Catalog row:**
  `| E<NN> | **A refusal's text carries no control byte from the source**: str-shown in lib/prelude/string.chiral escapes every byte outside 0x20-0x7E as \xHH beside \n \t \" \\ (injective, output printable ASCII, O(n log n) by halves); applied where source text joins a message: dg-msg's name arms, the relayed p-err/step-err/mf-msg/sh-msg sites, sexp-brief, tot-holdout-msg, the peel and skip-chain formatters, the back half's erase and emit refusals, pp-term's name leaves and pp-esc1; the import resolver prints the same form. Carrier payloads stay raw | law | CWE-150, CWE-117; rustc's control-picture replacement; Python repr's \x escapes (FD-182, pinning owed) | STANDARD | PRB-182: load: unknown name zz\033[2Jzz clears the terminal; a literal's newline forges a line through sexp-brief | SH |`
- **Ledger row:**
  `| E<NN> | diagnostics | design | A refusal's text carries no control byte from the source: one escaper (lib/prelude/string.chiral) at every join of source text into a message, R1-R7 of checker-core/CK53 §2.2, and the resolver (bin/chirality-resolve.sh:192, :227); a phase sends ESC and LF through one fixture per route and asserts stderr printable ASCII plus newline and its line count, a mutant per carrier | SH |`
- **Size:** about 14 files. The escaper about 35 lines; `pp-esc1` and the name leaves about 10;
  `diag.chiral` about 20 arm edits; R2 to R5 about 30 one-call edits over nine files; the resolver
  about 12 lines of bash; the gate, a script of about 150 lines, about 9 fixtures and a phase line.
  Basis: the site counts of §2.2, one call per site, and the fixture count, one per route and one
  for injectivity.
- **Related:** `checker-core/CK55`, `E292`, `E278`, `surface-syntax/SY8`, [[banks/attack-position]],
  [[banks/render]], PRB-182, PRB-102, FD-182.
