---
node: records-errors-as-values
layer: navigation
related: [records/README, arcs/errors-as-values-arc, bug-classes, goals/readable-surface, goals/enforcement, records/lenses/unspoken, index]
status: current
updated: 2026-10-01
---

# Errors-as-values arc

Every row is a claim [[arcs/errors-as-values-arc]] makes, beside what was
measured against it. The prefix is `ER`. [[records/README]] fixes the six fields
and the rule that a row whose `checked:` date predates the last change to the
files it cites is unverified.

The file opens with `ER-01`. The arc's header promised a record with its first
adoption row, and the revisit below is the first run that owed one, so the file
is created by the run that needed it, as [[records/text-tools]] was.

### ER-01 the arc takes the author's three principles, and principle 1 has four sides where the arc covered two

- state:    FIXED
- claim:    [[arcs/errors-as-values-arc]] served [[goals/readable-surface]] conditions 2 and 1 with five requirements about one carrier, its combinators and its classification. Nothing in it said that a program fails to compile while a detectable error goes unhandled. Its requirements covered an error produced as a declared sum and fed back with evidence, and left two sides unstated: an error held in band as a value of the success type, and an error dropped or escaping a boundary.
- measured: **RESCOPE.** Trigger: the author's direction in session on 2026-10-01, verbatim, *"doesnt compile until the errors we can detect are handled"*, *"feedback is great even if tests arent thorough (because tests should be for logic bugs anyway"*, *"error handling is made more convenient/straightforward for all cases we can detect"*, and *"these three need to be principle goals of error handling arc"*. **The arc moved.** The three become its principles, each row serving at least one. Principle 1 reads as four sides: produced, ruled out, consumed, fed back. Two sides had no requirement: requirement 2 widens to errors held in band (`open-rw`'s `fd | -errno` in one `I64`, `lib/ports/file.port:14`; `str->i64`'s junk to 0, `lib/prelude/prelude.chiral:150`), and requirement 6 opens for an error dropped or escaping. Rows `EV13` (linear error arm), `EV14` (in-band census), `EV15` (typed refusals kept past `lib/surface/parse.chiral:580` and `:673`) and `EV16` (alarm discharged before a profile boundary, paired with `enforcement/N25`) open. The ruled-out side stays [[arcs/enforcement-arc]]'s. The goal line adds [[goals/enforcement]] conditions 1 and 2. How a program's logic tests are required is left to `records/lenses/unspoken.md` UNS-52.
- evidence: docs/arcs/errors-as-values-arc.md:11-17 (goal line), :53-88 (`## The three principles`), :158-166 (requirement 2), :183-187 (requirement 6), :209-212 (`EV13` to `EV16`), the coverage block, :240-248 (resume state); lib/ports/file.port:14; lib/prelude/prelude.chiral:150; lib/surface/parse.chiral:580, :673; lib/module/load-batch.chiral:81
- checked:  2026-10-01
- element:  `errors-as-values/EV13` to `EV16`, all `open`, `unminted`, next stage `element-design`; `EV13` beside `EV1`. No element minted, nothing under `lib/` or `prog/` changed.

### ER-02 four gated refusals answer in text and no row here carried three of them

- state:    FIXED
- claim:    [[arcs/errors-as-values-arc]] rostered one text verdict among the gated refusals, `tck-err` at `EV7`. `EV12`'s cell said the census gate registers as a phase and did not say its mutants wait on a ruling. `EV15`'s cell named def, declare and extern refusals.
- measured: **RESCOPE.** Trigger: queue row FE3 (`.planning/DISPATCH-QUEUE.md:115`), the [[bug-classes]] rows naming this arc (`:54`, `:56`, `:76`, `:85`, `:134`, `:421`, `:439`), `checker-core/CK21` (`114ca90`) and [[arcs/enforcement-arc]] disposition item 33 (`c150aa6`). **The arc moved.** Re-verified 2026-10-01: `compile-emit.chiral:354` flattens `SysR`'s `sbad` and `:357` builds the profile refusal into `elf-err` text, and `:351`, E204's pure-library check, does the same on the same carrier; `tot-holdout` carries two `Str` fields and becomes `fr-err` text at `compile-front.chiral:372`; `SheetErr` is a declared sum rendered by `sh-msg` into `r-relayed (rl-shape)` at `load-batch.chiral:83`; `str->i64` returns 0 on junk at `prelude.chiral:150`, which `EV14` already names. `EV17` opens for emit's refusals and `EV18` for the termination verdict, paired with `CK21`, which owns the `Judg` arm. `EV15` widens in place to the sheet relay. `EV12` widens in place: `tools/test/shape-census.sh:3` holds its eight mutants out of the suite until the census-pin register row in [[records/author-calls]] is ruled. `EV7`, `EV13` and `EV14` hold as written. PRB-104's flattening is `EV15`'s, and its def-level names and places stay with [[arcs/diagnostics-arc]].
- evidence: docs/arcs/errors-as-values-arc.md:23 (count line), :208 (`EV12`), :211 (`EV15`), :213-214 (`EV17`, `EV18`), :216-243 (coverage), :245-268 (resume entry); lib/lowering/compile-emit.chiral:162, :351, :354, :357; lib/lowering/tal/sys-check.chiral:19; lib/typing/totality-check.chiral:131; lib/typing/totality.chiral:50; lib/lowering/compile-front.chiral:372; lib/module/loader.chiral:280-288; lib/module/load-batch.chiral:83; lib/prelude/prelude.chiral:150; tools/test/shape-census.sh:3; docs/arcs/checker-core-arc.md:219; docs/arcs/enforcement-arc.md:699
- checked:  2026-10-01
- element:  `errors-as-values/EV17`, `EV18`, both `open`, `unminted`, next stage `element-design` after `EV4`; `EV18` beside `checker-core/CK21`. `EV12` (`E201`) stays `specced`. No element minted, nothing under `lib/` or `prog/` changed.
