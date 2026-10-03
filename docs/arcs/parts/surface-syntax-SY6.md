---
row: surface-syntax/SY6
arc: surface-syntax
title: one spelling per datum, refused rather than repaired, in the raw reader
kind: law
origin: new
req: 6, 7
status: blocked
updated: 2026-10-03
---

# surface-syntax/SY6: one spelling per datum, refused rather than repaired

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** the raw reader turns each literal into the value its spelling
  names or refuses it at a position. An integer past `I64` is refused, a
  leading `0` is refused, and so is an unknown string escape. No literal has a
  second spelling the reader quietly maps onto the first.
- **Serves:** requirement 6 of [[arcs/surface-syntax-arc]], *"The raw reader
  meets the reader rules the findings support"*, through rule 4
  (`docs/arcs/surface-syntax-arc.md:293`), and requirement 7, *"Each source
  class is shown absent by a refusal test"*, for the class *a literal that
  silently becomes another value* (`docs/arcs/surface-syntax-arc.md:308`).
- **Goal:** [[goals/readable-surface]], condition 4, and [[goals/enforcement]],
  condition 1.

## 2. What the tree holds

Measured 2026-10-03 at `33160b3`.

- **Bank:** [[banks/text]] owns the payload side: a `Str` or `Bytes` value and
  total functions over it. The reader is the step before any payload exists,
  and no bank names a literal's spelling. This row reads no bank shard and
  needs no new bank: its whole territory is five defs in one file.

### The reader

| what exists | where | rung | reached by |
|---|---|---|---|
| the atom classifier: `-?[0-9]+` is an integer, anything else a symbol | `lib/surface/sexp.chiral:117-124` (`is-i64-lit`) | IMPLEMENTED | `read-atom`, `:168` |
| the fold: `acc * 10 + d` with no bound, under the comment *"is-i64-lit has already validated the range"* | `lib/surface/sexp.chiral:126-133` (`digits->i64`) | IMPLEMENTED | `read-atom`, `:173-174` |
| negation of the folded magnitude, `0 - n` | `lib/surface/sexp.chiral:173` | IMPLEMENTED | every negative literal |
| the escape map: `n` to 10, `t` to 9, anything else to itself, so `\"` and `\\` are the identity arm shared with every unknown `\X` | `lib/surface/sexp.chiral:180-186` (`esc-char`) | IMPLEMENTED | `scan-str-escape`, `:202-206` |
| position text for a refusal, line and column from a byte offset | `lib/surface/sexp.chiral:164-166` (`fmt-pos`) | IMPLEMENTED | three of the five refusal texts |
| the result carrier a refusal travels in, `r-err` with a message and an offset | `lib/surface/sexp.chiral:19`, `:194`, `:205` | IMPLEMENTED | `read-form*`, `read-list*` |
| the reader is in the compiler closure: `lib/surface/parse.chiral` imports it and `prog/compiler.prog` reaches the parser | the blob of `prog/compiler.prog`, 857,342 B, 61 `end-module` keys, `surface/sexp` among them | ENFORCED | every compile |

### The probes, run 2026-10-03 under `bin/chirality run`

PRB-108 (`records/lenses/problems.md:1518`) reproduces. Each line is
`(print X)` in a `compile-main` over `prelude/prelude` and `ports/ports`.

| X | prints | reading |
|---|---|---|
| `(i64->str 99999999999999999999999)` | `200376420520689663` | PRB-108: 10^23 wraps |
| `(i64->str 18446744073709551617)` | `1` | 2^64 + 1 wraps to 1 |
| `(i64->str -9223372036854775809)` | `9223372036854775807` | one below the floor wraps to the ceiling |
| `(i64->str 9223372036854775807)` | `9223372036854775807` | the ceiling reads true |
| `(i64->str 9223372036854775808)` | SIGSEGV, exit 139 | wraps to `INT64_MIN`, then PRB-78 |
| `(i64->str -9223372036854775808)` | SIGSEGV, exit 139 | reads `INT64_MIN` correctly, by the wrap, then PRB-78 |
| `(i64->str 007)` | `7` | a second spelling of 7 |
| `(i64->str -0)` | `0` | a second spelling of 0 |
| `"\q\a\z"` | `qaz` | three unknown escapes, each a second spelling of a letter |

The two SIGSEGVs are `i64->str` on `INT64_MIN`, PRB-78
(`records/lenses/problems.md:1094`): `(- 9223372036854775807 (- 0 1))` dies
the same way with no literal past the range. That defect is PRB-78's.
The floor `-9223372036854775808` reads right today only because the
magnitude wraps to itself and negation leaves it there.

### The corpus

A sexp mirror of `lib/surface/sexp.chiral`: trivia at `:66-67`, `;` comments
at `:81`, delimiters at `:74-78`, a string taking the byte after each `\`
at `:191-206`, an atom to the first delimiter at `:101`. Run over
`git ls-files '*.chiral' '*.prog' '*.port' '*.manifest'`: 423 files, 61 of them
in the compiler closure by the blob's `end-module` keys, the method of
`tools/test/shape-census.sh:186-210`. The mirror was checked on the probe file
above and found every refused form in it.

| measure | whole corpus | compiler closure |
|---|---|---|
| integer atoms | 10,783 | 4,906 |
| negative integer atoms | 141 | 13 |
| a leading `0` before a digit | 0 | 0 |
| `-0` | 0 | 0 |
| past `I64` | 0 | 0 |
| an atom led by a digit, or by `-` or `+` and a digit, that is not `-?[0-9]+` | 0 | 0 |
| largest magnitude | `-9223372036854775808`, `lib/lowering/tal/spec.chiral:107`, outside the closure | below 2^63 |
| escape `\n` | 667 | 1 |
| escape `\"` | 660 | 6 |
| escape `\\` | 17 | 6 |
| escape `\t` | 11 | 0 |
| any other escape | 0 | 0 |

A grep of tracked `.sh` files for a leading-zero numeral, a 20-digit numeral or
an unknown escape inside `(def`, `(print` or `(put` finds no embedded chirality
source. The hits are crypto test vectors held as shell strings
(`tools/test/crypto.sh:251-320`) and one comment (`:101`).

### Demand for a non-decimal radix

21 lines in 7 files write a decimal literal with its hex beside it in a comment,
5 each in `lib/lowering/x64/elf.chiral` and `prog/samples/e103_termios_raw.prog`.
`lib/crypto/chacha.chiral:18` reads `(def M32 I64 4294967295) ; 2^32 - 1 in
decimal (hex does not lex)`.

### The comments that state the old escape rule

Five tracked comments state *any other `\X` is the byte `X`* as the rule:
`lib/surface/sexp.chiral:179`, `:186`, `lib/protocol/render.chiral:175-176`,
`prog/scriba/manas-mode.chiral:879`, `prog/prapanca/core/flow.chiral:501-502`.
The last one records the trap the class names: *"the string literal "\r" is
the LETTER 'r', NOT a carriage"* return. The printer writes the four escapes
and nothing else (`lib/surface/pretty.chiral:236-246`), so every string it
prints survives the refusal.

### The neighbours

| row | owns | seam with this row |
|---|---|---|
| `checker-core/CK27` | the refinement operator slot: `!=` the one not-equal spelling, ruled 2026-10-03 | `docs/arcs/parts/checker-core-CK27.md:138-149`. The reader sees `!=` and `<>` as two well-formed symbols. Lexical spelling is this row's, the operator slot's spelling is `CK27`'s, and neither check stands for the other |
| `surface-syntax/SY7` | token length, file size, the one refusal shape the four bounds share | a 10,000-digit numeral is a token-length question. This row refuses at the first digit that overflows, so its own work is bounded by the atom, which `SY7` bounds |
| `surface-syntax/SY9` | source equals its canonical print | with one decimal spelling per integer the print of `s-i64 n` is fixed. A second radix needs the radix in the datum, or the print cannot return the source |
| `surface-syntax/SY10` | the exact offset in the writer's file | today `fmt-pos` counts lines in the resolved blob (PRB-103), so this row's refusals name a blob position until `SY10` lands |
| `surface-syntax/SY11` | the enumerated error states, each with what was expected | this row adds five reader states and writes each in that form, so `SY11`'s list takes them as written |
| `surface-syntax/SY12` | a refusal test per source class | this row's gate is the fixture for the class on its row |

## 3. The delta

Measured against §2, the reader owes five refusals, and the gate owes a phase.

1. **Range.** The fold refuses at the first digit that would carry it past
   `I64`, and admits exactly `-9223372036854775808` to `9223372036854775807`.
   The floor is reachable only by a fold that accumulates on the negative side,
   since its magnitude exceeds `I64`.
2. **Leading zero.** A digit run of two or more starting with `0` is refused.
3. **Negative zero.** `-0` is refused. Rule 4 names no such case, and it is
   the same defect, a second spelling of `0`.
4. **Radix.** An atom led by a digit, or by a sign and a digit, that fails
   the decimal form is refused. Today `0x1F` reads as a symbol and fails later as
   an unbound name, or binds if someone defines it.
5. **Escape.** `\` followed by anything outside `n`, `t`, `"` and `\` is
   refused.
6. **The comment** at `sexp.chiral:126-128` stops claiming a check that does not
   run. The five escape comments state the new rule.
7. **The gate**: fixtures, a phase, a run mutant per refusal.

Nothing in the corpus breaks under any of the five. The compiler's own 61 files
use none of the refused forms, so the build rule's fixpoint reads the same
source at every generation.

**Verdict:** a real delta, small and local to one file.

## 4. The shapes

Two questions have more than one answer. The tree settles the rest.

### Where the refusal sits

**Shape W1: in the reader.** `read-atom` and `scan-str-escape` return `r-err`.
- **Costs:** five defs in `lib/surface/sexp.chiral` and a compiler generation.
- **Forbids:** any consumer of `Sexp` seeing a wrapped integer or an unknown
  escape, since no such value is built.

**Shape W2: a validator beside the reader**, a pass over the source the way
`paren-audit` runs.
- **Costs:** a second reader. It must agree with the first, and the compiler
  still wraps whenever the validator is skipped.
- **Forbids:** nothing the compiler reads. It is a check of the reader by a
  copy of the reader, which is what the author ruled out on 2026-10-03: *"We
  need nothing checking itself"*.

**Shape W3: in the recognizer**, `lib/surface/parse.chiral` refusing a
digit-led symbol.
- **Costs:** less code than W1 for the radix case.
- **Forbids:** nothing for the range: `s-i64` already holds the wrapped value
  when the recognizer sees it. `CK27`'s seam puts lexical spelling in the
  reader.

### Which radices exist

**Shape R1: decimal only.** One spelling per integer. Every other digit-led
atom is refused, naming decimal as the allowed form.
- **Costs:** the 21 hex-annotated lines stay decimal.
- **Forbids:** two spellings of one integer. `SY9`'s printer stays a function
  of the value.
- **Evolution:** admitting `0x` later is additive under
  `docs/definitions/syntax-evolution.md:20-25`, since no file writes one and
  the slot holds a refusal.

**Shape R2: decimal, with `0x` and `0b` prefixes.** One spelling per radix:
lowercase prefix, lowercase hex digits, no leading zero after the prefix, no
separator.
- **Costs:** the datum carries its radix, a field on `s-i64` or a fifth
  `Sexp` former (`lib/surface/sexp.chiral:12-16`), for `SY9`'s print and
  `SY10`'s lossless tree to return the source. Every `s-i64` match in the tree
  is touched.
- **Forbids:** octal by leading zero, the CERT DCL18-C and MISRA 7.1 case
  (FD-66).
- **Reading of rule 4:** *"Numbers carry an explicit radix prefix"*
  (`.planning/SYNTAX-REWORK.md:228-230`) admits non-decimal numbers. *"One
  spelling per datum"* is then one spelling per radix per value.

## 5. The call

- **Chosen: W1 and R1.** W1 because only the reader holds the digits before the
  value exists, and W2 is a check by a copy. R1 because it meets both halves of
  rule 4 in their strictest reading with no change to the datum, and R2's
  radix field is a change to `Sexp` that `SY9` and `SY10` should take with the
  rest of the lossless tree. R2 stays additive over R1. Whether the tree wants
  hex at all is the author's, Q6.

### The rules

| # | token | rule | refusal text |
|---|---|---|---|
| 1 | `-?[0-9]+` | admitted only in `-9223372036854775808 ..= 9223372036854775807` | `integer literal <tok> at <line>:<col> is outside I64; allowed: decimal from -9223372036854775808 to 9223372036854775807` |
| 2 | `-?0[0-9]+` | refused | `integer literal <tok> at <line>:<col> has a leading 0; allowed: 0, or a decimal run starting 1 to 9, with an optional -` |
| 3 | `-0` | refused | `integer literal -0 at <line>:<col> is a second spelling of 0; allowed: 0` |
| 4 | `[-+]?[0-9]` then anything not a decimal integer | refused | `numeral <tok> at <line>:<col> is not a decimal integer; allowed: decimal digits with an optional -` |
| 5 | `\` then a byte outside `n t " \` | refused | `string escape \<byte> at <line>:<col> is unknown; allowed: \n \t \" \\` |

Rules 2 to 4 are checked before rule 1, so `00000000000000000000001` is refused
for its zero and `0x` for its radix, each by one text. The token in each text is
the atom's bytes, and the position is the atom's first byte for 1 to 4 and the
`\` for 5. A token is printed as read, which is safe for the decimal rules; for
rule 4 and 5 the byte may be any byte, and printing it raw waits on `SY8`'s
text policy, so the text prints a byte outside `0x21-0x7e` as its decimal code.

The fold: `acc` starts at 0 and steps `acc * 10 - d`, refusing before the step
when `acc < -922337203685477580`, or `acc = -922337203685477580` and `d > 8`. A
positive literal whose fold reads `-9223372036854775808` is refused; otherwise
it is negated. No step overflows, so the guard holds under the arithmetic the
compiler emits. The fold returns a two-armed result; a sentinel value would be
the class itself.

### Questions

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Reader, validator or recognizer | RESOLVED: the reader | rule 4 is lexical (`docs/arcs/surface-syntax-arc.md:293`); `docs/arcs/parts/checker-core-CK27.md:138-149` states the seam; the 2026-10-03 rule *"We need nothing checking itself"* rules out W2 |
| 2 | Is `-0` refused | RESOLVED: yes | one spelling per datum, rule 4 |
| 3 | Is the floor `-9223372036854775808` admitted | RESOLVED: yes | it is an `I64`, and `lib/lowering/tal/spec.chiral:107` writes it |
| 4 | Do `\r`, `\0` or `\xHH` join the escape set | DEFERRED(`surface-syntax/SY8`) | the text policy owns which bytes a string may carry. The corpus builds byte 27 by `pack-u32` (`lib/protocol/render.chiral:177`), so nothing waits |
| 5 | Where the refusal names its position | DEFERRED(`surface-syntax/SY10`) | blob line and column until the writer's offset exists (PRB-103) |
| 6 | Does raw admit a non-decimal radix, `0x` and `0b` with the radix carried in the datum, or decimal only | NEEDS-AUTHOR | R1 or R2. Recommendation: R1 now. Under R1 every digit-led non-decimal atom is refused, which reserves the slot, and R2 is additive later. If the author wants hex, open it as its own row joined to `SY10`'s datum change, since a radix has to survive the canonical print |

### The gate

The phase reads goldens a person wrote. The reader under test computes none of
them, per the 2026-10-03 rule.

- **The leaf.** A `.prog` outside the compiler closure, on the precedent of
  `prog/shape-census.prog:11-18`. It reads each fixture with `read-all-str`
  (`lib/surface/sexp.chiral:272`) and prints one line per datum, `int <n>`,
  `sym <s>`, `str <bytes as decimal codes>`, or `err <message>`. It asserts
  nothing.
- **Fixtures.** Positive: `0`, `7`, `-1`, `9223372036854775807`,
  `-9223372036854775808`, each of the four escapes, a symbol `-` and a symbol
  `+`, which stay symbols. Negative, one per rule and one per boundary:
  `9223372036854775808`, `-9223372036854775809`,
  `99999999999999999999999`, `007`, `-007`, `-0`, `0x1F`, `1e3`, `1.5`, `+5`,
  `"\q"`, `"\r"`. The `.out` golden beside each is written by hand.
- **The compiler leg.** The promoted compiler compiles one negative fixture
  per rule and must exit 1 with the rule's text; it compiles the positive file
  and runs it to an exit code that compares `-9223372036854775808` against
  `(shl 1 63)`, which reaches the floor without the decimal fold. `i64->str` is
  kept out of this leg until PRB-78 is repaired.
- **The phase.** `tools/test/` gains one script, registered in
  `tools/test/run-tests.sh`, that builds the leaf, diffs its output against the
  goldens, and runs the compiler leg. Any difference is red.
- **Mutants**, one run mutant per refusal, per the ruling at
  `records/author-calls.md:549`. Each patches a scratch copy of
  `lib/surface/sexp.chiral`, rebuilds only the leaf, and must turn the phase
  red.

| mutant | change | convicted by |
|---|---|---|
| M1 | the range guard removed | `9223372036854775808`, `99999999999999999999999` |
| M1b | the guard's last digit test `d > 8` made `d > 9` | `-9223372036854775809` |
| M2 | the leading-zero test removed | `007`, `-007` |
| M3 | the `-0` test removed | `-0` |
| M4 | the digit-led refusal removed, so the atom falls to `s-sym` | `0x1F`, `1e3`, `+5` |
| M5 | `esc-char`'s default arm returns the byte | `"\q"`, `"\r"` |

The compiler leg's own mutant is M1 spliced into a compiler blob, the method
`enforcement/N49` measured at 1.05 s a compiler (`2b9fd0d`). The ruling lets
cost pick its tier and does not excuse it.

## 6. The mint packet

- **Elements:** one. The five refusals share the classifier, the fold and the
  result carrier, and the gate covers them in one phase.
- **Band:** `UNASSIGNED`. The arc holds no reserved block
  (`docs/arcs/surface-syntax-arc.md:17`), and
  [[decisions/decision-lane-split]] gives it none.
- **Catalog row:**
  `| E<NN> | **One spelling per datum: the raw reader refuses an integer past I64, a leading 0, -0, a digit-led non-decimal atom and an unknown string escape, each naming the token, its position and the allowed forms** | Not built. Five defs in lib/surface/sexp.chiral (is-i64-lit, digits->i64, read-atom, esc-char, scan-str-escape), the fold accumulating negative with a guard before each step; six comments repaired (sexp.chiral:126-128, :179, :186, render.chiral:175-176, manas-mode.chiral:879, flow.chiral:501-502); a leaf .prog, hand-written fixtures and goldens, one registered phase, six run mutants. Closes PRB-108. Rule 4 of the reader rules, FD-66, FD-70; CERT DCL18-C, MISRA C:2023 Rule 7.1 | OURS | SH |`
- **Ledger row**, in the reader section beside `E102`
  (`docs/elements/ledger.md:96`):
  `| E<NN> | reader | design | One spelling per datum: the reader refuses five second spellings | SH |`
- **Size:** about 330 lines over 10 files plus fixtures. `sexp.chiral` gains
  about 45 lines and loses 12, from the five defs it touches (`:117-133`,
  `:168-186`, `:202-206`). Five comment files change one or two lines each.
  The leaf runs about 70 lines and the phase about 150, scaled from
  `prog/shape-census.prog` and `tools/test/shape-census.sh` (671 and 379 lines)
  by their one reading against its six. Run-tests registration is 3 lines. The
  reader is in the closure, so the build is a fixpoint and a promote.
- **Related:** [[arcs/surface-syntax-arc]], [[arcs/parts/checker-core-CK27]],
  [[records/lenses/problems]] PRB-108 and PRB-78, [[records/findings]] FD-66
  and FD-70.

### Needed and unrostered

| need | why | proposed home |
|---|---|---|
| a non-decimal integer literal | 21 lines in 7 files carry hex in a comment beside the decimal, and `chacha.chiral:18` says hex does not lex | a new `surface-syntax` row, joined to `SY10`'s datum, if Q6 rules for it |
| the arc's citation of the class has drifted | the class sits at `docs/definitions/bug-classes.md:447` on 2026-10-03, and the `SY6` roster row and the arc's rule table (`docs/arcs/surface-syntax-arc.md:308`) still cite `docs/definitions/bug-classes.md:436` | a `doc-audit` of the arc, or the next run that edits its roster |

PRB-78, the `INT64_MIN` crash in `i64->str`, is recorded and owned
(`records/lenses/problems.md:1094`), so this table leaves it out.
