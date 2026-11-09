---
row: checker-core/CK55
arc: checker-core
title: a refusal's text renders in time and space linear in its size, with its indentation bounded and its depth still shown
kind: law
origin: new
req: 3
status: blocked
updated: 2026-11-08
---

# checker-core/CK55: a refusal's text renders in time and space linear in its size

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

Read at `HEAD` `c0eb64c9`, `bin/chirality-bin` sha256 `05e5a73390ca…`. Every probe in §7 ran
that binary through `bin/chirality compile`, each compile and each run under
`tools/contain/contain.sh -m 1024 -t 60`, one at a time; no compiler was built and no suite ran.
Sources and scripts are under
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/ck55/`.

## 1. The obligation

- **The row:** `doc->str`, and the term printer that feeds it, produce a refusal's text in time
  and space linear in the text, independent of the width the caller passes; the indentation a
  deep term earns stops growing at a bound, and each line past the bound still says how deep
  it sits.
- **Serves:** requirement 3 of [[arcs/checker-core-arc]], "A rule the tree records as refusing
  refuses every case it claims to refuse". `checker-core/CK51` claims its evidence is bounded
  "on every path, shown or dropped" (`docs/arcs/parts/checker-core-CK51.md:4`), and the
  `E292` SPEC audit measured that claim false at the printer: three witness rows take 2.0 to
  2.9 s and one reaches the 1024 MB cap (`docs/elements/specs/E292-refusals-read-back-spends-weight-SPEC.md` §6, A4).
- **Goal:** [[goals/enforcement]] through the checker bomb row of [[arcs/unknown-program-arc]]
  (`docs/arcs/unknown-program-arc.md:71`), since an unknown program reaches the checker
  before anything else (`:108`); and [[goals/self-hosting]] condition 5, by homing the element.

## 2. What the tree holds

- **Bank:** [[banks/render]]. Shard A is the layout algebra and its strict renderer,
  `lib/prelude/doc.chiral`, `runs` (`docs/banks/render.md:116`); Shard K is the `Doc` to
  `Rendering` bridge, reached from the tool tier only (`:126`); Shard M is the advance width,
  one column per codepoint (`:128`); Shard U is `put`, typed `Str`, where nothing tells a
  control sequence from content (`:136`). No bank names the renderer's cost. The
  position bank is [[banks/attack-position]], swept in §5a.

| what exists | where | rung | reached by |
|---|---|---|---|
| `Doc`, six constructors, no union | `lib/prelude/doc.chiral:77-83` | IMPLEMENTED | `lib/surface/pretty.chiral`, `lib/typing/diag.chiral`, `lib/protocol/render-doc.chiral` |
| the group probe, Lindig's `fits` over the group and the rest of the worklist | `doc-fits` `:102-111`, `doc-fits-frame` `:116-131` | IMPLEMENTED | `doc-best` `:155`; `rdc-best` `lib/protocol/render-doc.chiral:169` |
| the walk, output reversed into a `(List Str)` | `doc-best` `:140-157`, `dc-line` `:163-171` | IMPLEMENTED | `doc->str` |
| the indent, `"\n"` and `str-pad "" i " "` | `nl-indent` `:176-177` | IMPLEMENTED | `dc-line` `:170`, `:171` |
| exit 1, `str-join ""` over the reversed pieces | `doc->str` `:189-192` | IMPLEMENTED | `peel-pp` `lib/lowering/compile-front.chiral:280`; six sample roots under `tools/test/samples/` |
| `str-pad`, one `str-cat` per pad step | `su-pad-go` `lib/prelude/string.chiral:202-207`, `str-pad` `:209-213` | IMPLEMENTED | `nl-indent`, `rdc-indent` (`render-doc.chiral:206-210`), four more files |
| `str-join`, a right fold of `str-cat` | `lib/prelude/string.chiral:215-222` | IMPLEMENTED | `doc->str` and 12 other files under `lib` and `prog` |
| the term printer, each form nesting its children by 2 | `pp-form` `lib/surface/pretty.chiral:61-68` (`:66`), `pp-call` `:79` | IMPLEMENTED | `pp-term-doc` `:443`, `pp-of` `:440` |
| a string literal escaped one byte per `str-cat` onto an accumulator | `pp-esc1` `:259-266`, `pp-esc-go` `:269-273`, `pp-quote` `:275-278`, used at `:332` | IMPLEMENTED | `pp-term`'s `t-lit-s` arm |
| a variable's name, `length` of the environment taken at every step of the walk | `pp-name-at` `:95-105` (`:97`); `pp-fresh` `:85-86` takes `length` once per binder | IMPLEMENTED | `pp-term`'s `t-var` arm and every binder arm |
| exit 2, its own indent through `str-pad` and a tag stack grown by `append` | `rdc-indent` `render-doc.chiral:206-210`; `:166` | IMPLEMENTED | Phase 17's fixture only (Shard K) |
| `dg-doc`, a refusal as a `Doc` | `lib/typing/diag.chiral:579` | IMPLEMENTED | nothing under `lib` or `prog` (PRB-185) |
| `peel-pp`, a dropped def's type rendered at width 1000 into the compile refusal | `lib/lowering/compile-front.chiral:280`, used at `:289`, `:299`, `:348` | IMPLEMENTED | `why-ty`, `why-targs`, the peel's body diagnosis; every `bin/chirality compile` whose peel drops a def |
| `brepeat`, one allocation and one fill | `lib/prelude/prelude.chiral:100`, `nb-brepeat-t` `lib/lowering/tal/bytes.chiral:179` | ENFORCED (floor) | `pp-safe-prefix` `pretty.chiral:218-223` |
| `bytes-concat`, a chunk list summed under a ceiling and filled once | `docs/elements/specs/E84-sized-byte-builder-formerly-alloc-SPEC.md` §3 step 3 (`:419-456`) | DESIGNED (`E84` `design`, `docs/elements/ledger.md:175`) | nothing yet |

**The measurements.** PRB-185 (`records/lenses/problems.md:2564-2576`) and the `E292` audit
(§6, A7) measured the renderer alone: `str-join` over 8192 ten-byte pieces 642 MB, a 48 KB
text 389 MB, a `t-con` chain 294 MB at depth 400 and the cap at 800. This run split the cost
and found a live path (§7):

- **The indent alone is cubic.** `doc-best` with its pieces summed and never joined (§7 L1,
  L5): 45 MB at depth 400 and 338 MB at depth 800, width 80. `su-pad-go` allocates `i²/2` bytes
  for an indent of `i` and the chain's line `k` sits at `2k`, so the sum is about `2D³/3`
  bytes: 42.7 M at 400 and 341 M at 800. The join adds about 250 MB at depth 400 (L2, 293 MB).
- **The probe depends on the width.** The same walk at width 1000 is 96 MB (L3); 51 MB of it is
  `doc-fits`, which conses a frame per node it visits and visits up to `w` columns per group,
  as Lindig states his own (`LPLINDIG:203`). A flat probe of a 4000-deep chain at width 1000 is
  9 MB (L6), so the cost is per nested group.
- **A live path reaches it.** PRB-185 reads "No live path reaches it". `peel-pp` is live: a
  2628-byte source, a phantom type argument nesting a type application 600 deep, is killed
  at the 1024 MB cap by `bin/chirality compile` in 6.7 s, and 400 deep peaks at 369 MB in 2.6 s
  (§7 C3, C4). No budget bounds the term `peel-pp` prints.
- **The output itself is quadratic in depth.** L1 and L3 both answer about 158 KB of text for
  depth 400 (the exit code is the length over 1024): a linear renderer still writes `D²` bytes of
  indentation for a chain `D` deep.

## 3. The delta

Five things, each measured or read above, and none built:

1. **A sink that writes each byte once.** `doc->str` copies the suffix at every piece. The
   published renderer it follows has the same shape, `LPLINDIG:182` "| SText(s,d)        -> s ^ sdocToString d" (FD-179 §2).
2. **A group decision in constant time.** `doc-fits` is `O(w)` per group, allocating, so a
   nested `Doc` costs `O(groups · w)`.
3. **An indent written in time linear in itself, and bounded.** Each indent costs its square,
   and nothing stops it growing with depth, so even a linear renderer emits `D²` bytes.
4. **A depth marker where the bound engages**, so the clamp keeps which subterm is which.
5. **The printer's own quadratics.** `pp-esc-go` is a left fold of `str-cat` (`L²/2` bytes for a
   literal of `L`), and `pp-name-at` takes `length` at every step (`O(i · |ns|)` per variable,
   time only).

Exit 2 shares 2 and 3 (`render-doc.chiral:169`, `:206-210`) and must keep making exit 1's
decisions: Phase 17's G1 reads the text back out of the `Rendering` and requires it equal to
`doc->str` (`docs/elements/ledger.md:306`).

**Verdict:** a real delta.

## 4. The shapes

Three choices, taken separately because each has its own candidates: the sink, the group
decision, the indent bound. The printer's quadratics (delta 5) have one form each and the tree
settles them (§4.4).

### 4.1 The sink

**Shape S1: a balanced merge with `str-cat`.** Join the pieces pairwise in rounds.
- *Costs:* `O(n log n)` bytes, since the arena never frees (`tools/contain/contain.sh:12`) and
  every round copies the whole text.
- *Forbids:* nothing new. It misses the row: the text costs `n log n`.

**Shape S2: `E84`'s `bytes-concat`.** The walk keeps its reversed `(List Str)`; the exit reverses
once, views each piece as `Bytes` (`str->bytes` and `bytes->str` are `nb-id`,
`lib/lowering/tal/erase.chiral:119`) and fills one allocation.
- *Costs:* `CK55` builds after `E84`'s builder (its §3 step 3); `bytes-concat` answers `CatR`, so
  `doc->str` answers a failed allocation as a value and its callers handle it.
- *Forbids:* a second owner of a sized concatenation. Each class of Shard 1 is answered once,
  in `E84`.

**Shape S3: a new floor routine that concatenates a list, beside `brepeat`.**
- *Costs:* a TAL routine, a `prim2lib-table` row, a gate; no wait on `E84`.
- *Forbids:* nothing it should. It is `bytes-concat` written twice, the duplicate-owner defect
  `lib/surface/pretty.chiral:12-15` names, and its length sum would answer Shard 1's first row
  a second time.

**Shape S4: write to the port as the walk goes.**
- *Costs:* `doc->str` becomes `=>`; `peel-pp` builds a message `Str` that `skip-diag` carries
  (`compile-front.chiral:289`, `:299`), so it cannot stream.
- *Forbids:* every pure caller.

### 4.2 The group decision

**Shape F1: Lindig's probe, kept, the cost named.** `O(groups · w)` time and frames.
- *Costs:* nothing to build. A caller choosing `w` chooses the factor; `peel-pp` chose 1000.
- *Forbids:* nothing. It misses the row for any wide caller (§7 L3).

**Shape F2: measure once, decide in O(1).** One bottom-up pass gives each node its flat width
(saturating, unbounded where a hard break makes it unflattenable), its width up to its first
break in broken mode with groups counted flat, and whether such a break ends it. Each frame
pushed onto the worklist carries the width from itself to the point Lindig's probe would stop,
computed from the frame below in O(1). A group fits when its flat width plus that value is at
most `w - k`. This is Lindig's predicate, `LPLINDIG:253` with `LPLINDIG:217`, evaluated from
stored sums, and the specification Swierstra and Chitil call linear and unbounded,
`LPSWCHITIL:270` "it requires all group elements to be defined.".
- *Costs:* a measured mirror of the `Doc`, `O(n)` cells, internal to `prelude/doc`; both exits
  read it.
- *Forbids:* streaming a partial document, which nothing here does: every `Doc` is a value in
  hand before an exit runs.

**Shape F3: Oppen's buffer, Swierstra and Chitil's dequeue.** Linear and bounded
(`LPSWCHITIL:29`, `:425`).
- *Costs:* a banker's dequeue or delimited continuations, in a strict language with no
  laziness (`doc.chiral:89-94`).
- *Forbids:* nothing F2 does not. Boundedness buys nothing for a value already in memory.

**Shape F4: Bernardy's optimal printer.** Linear once the frontier is width-bounded
(`LPBERNARDY:10`), ten times slower than Wadler-Leijen (`LPBERNARDY:917`), and it picks
different layouts, so every byte Phase 18 grades moves.

### 4.3 The indent bound

**Shape I1: no bound.** A linear indent, `brepeat` once per line.
- *Costs:* nothing. The output is `D²` for a chain `D` deep (§2).
- *Forbids:* nothing, and misses the row's "bounded".

**Shape I2: OCaml's rejection to the left.** Past a limit a box restarts at the margin,
`LPOCFMTMLI:460-461`.
- *Costs:* small. *Forbids:* reading depth off the column, and nothing replaces it: a rejected
  box looks like a shallow one.

**Shape I3: a clamp at half the width, the depth printed at the line's end.** The printed
indent is the true indent held in `[0, ⌊w/2⌋]`; a line whose true indent exceeds `⌊w/2⌋` ends
with a space, `;` and the true indent in decimal, written before the newline that ends it, or
at the end of the document. The walk carries the current line's true indent, so the marker
is O(1) per line. Half the width is OCaml's documented floor for its limit,
`LPOCFMTMLI:444` "a minimal ratio [max_indent/margin>=50%] and if possible".
- *Costs:* the true indent saturates so a pathological `d-nest` cannot wrap; a clamped line may
  pass `w` by the marker's width, at most 22 bytes, since the group decisions do not count it.
- *Forbids:* a line indented past half the width, and a clamped line with no depth on it. The
  output stays source: `;` opens a comment that runs to the newline
  (`lib/surface/sexp.chiral:81-87`), so the re-read term is the printed term
  (`lib/surface/pretty.chiral:12-15`).

**Shape I4: elide by depth.** OCaml's box limit prints deeper material as an ellipsis
(`LPOCFMTMLI:567`).
- *Forbids:* the content. `E292` already elides by weight, and a second elision loses the
  subterm the row asks to keep.

### 4.4 Settled by the tree

- **`pp-quote`** becomes a `Doc` of pieces: each run of bytes `pp-esc1` passes through is one
  `bslice`, each escape one constant text, joined by `d-cat` with no `d-line`, so it never breaks
  and the sink copies each byte once. `pp-esc1` (`pretty.chiral:259-266`) stays the one per-byte
  decision, the seam `CK53` edits.
- **`pp-name-at` and `pp-fresh`** take the environment's length once. An invented binder is
  `prefix ++ d` with `d` the environment's size (`pretty.chiral:82-83`, `:85-86`), so a variable bound by
  the printer is named from its index and that length in O(1); a name the caller passed in
  `ns` is found by a walk of `i` steps.

### Prior art

FD-179 (`records/findings.md`) pins the seven sources this section cites. Wadler asks for
`O(s)` and names both quadratics (`LPWADLER:502`, `:512`); Lindig's strict renderer is the
shape `doc.chiral` copied, decisions bounded by `w` per group and assembly by a right-nested
`^`; Leijen assembles by composing `ShowS` (`LPWLPPRINT:914-915`), the linear property S2 gives
strictly; Swierstra and Chitil supply F2 and F3 and count whitespace as constant
(`LPSWCHITIL:281`); OCaml bounds indentation and drops the depth. No pinned source bounds
indentation and keeps the depth visible; I3's marker is this tree's. FD-160 pins the sized
builder S2 rests on. Oppen 1980, Hughes 1995 and a rope paper are unpinned (FD-179, *NOT
REACHED*).

## 5. The call

- **Chosen:** S2, F2 and I3, with §4.4, in one element. S2 because `bytes-concat` is the one
  sized concatenation the tree has designed and its Shard 1 answers are already gated there.
  F2 because it is Lindig's own predicate made O(1), so every layout Phases 14, 17 and 18 read
  is unchanged where the clamp does not engage. I3 because the row asks for a bound that keeps
  the depth, and only I3 keeps both.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Does `CK55` build on `E84`, and what does that order? | RESOLVED | It builds on `bytes-concat` (S2); a second sized concatenation is the duplicate owner `lib/surface/pretty.chiral:12-15` and [[banks/attack-position]] Shard 1 both rule out. Order: `E84` through its step 3, then `CK55`, then `E292`. `E84`'s step 0 waits on `E275` (built), `E276`, `E277` and `E286` (`docs/elements/specs/E84-sized-byte-builder-formerly-alloc-SPEC.md` §2, last row), and `E286` on `E276` and `E278`. The live path in §2 stays open until then |
| 2 | May `prelude/doc` import `memory/build`? | **NEEDS-AUTHOR** | below |
| 3 | `doc->str`'s answer when the arena refuses the fill | RESOLVED | a value: [[banks/attack-position]] Shard 1, "a failed allocation" (`docs/banks/attack-position.md:77`), held by "an error value, no crash". `peel-pp` maps it to a fixed text naming the refusal; the type and its arm names are the SPEC's |
| 4 | The clamp's value | RESOLVED | `⌊w/2⌋` of the caller's own width, OCaml's floor ratio (`LPOCFMTMLI:444`), so one argument governs both the margin and the bound and no second constant is introduced. `peel-pp`'s width of 1000 then admits 500 columns of indent; that width is `E243`'s choice |
| 5 | Exit 2 | RESOLVED in scope | `rdc-best` reads F2's decision and I3's clamp and marker, so Phase 17's G1 law (`docs/elements/ledger.md:306`) holds by one definition of each. Its tag stack's `append` per `d-tag` (`render-doc.chiral:166`), `O(depth)` per tag, is the one cost left in exit 2: named in §5a and returned as unowned |
| 6 | `str-join` and `str-pad` for their other callers | DEFERRED, unowned | `doc->str` stops calling either. The 12 other files that call `str-join` and the five that call `str-pad` keep their quadratics; no row owns the string shelf's cost, returned as a hole |
| 7 | How `CK55` and `CK53` compose | RESOLVED | §5b |

**Question 2, for the author.** *`bytes-concat` lives in `lib/memory/build.chiral`
(`E84` SPEC `:407-408` imports `memory/buf`). `doc->str` is in `lib/prelude/doc.chiral`, whose
header says `Doc` "depends on nothing but Str/List/I64" (`doc.chiral:12-17`), and the tree
already moved exit 2 out of `prelude/` because "`prelude/` may not depend on `protocol/`"
(`:180-183`). MAP.md (`:113`, `:125`) states no rule for `prelude/` over `memory/`. Should
`prelude/doc` import `memory/build`, its header amended, or should exit 1 leave `prelude/` for a
module that may import it, with `prelude/doc` answering the piece list and its total?*
The run's reading is the first: `memory/buf` imports only `prelude/prelude`
(`lib/memory/buf.chiral:32`), so no cycle forms; the builder is a floor primitive of the class
`bcat` and `brepeat` already are in `prelude/prelude` (`prelude.chiral:99`, `:100`); and every
caller keeps its import. The second moves `peel-pp`'s import and six sample roots'.

### 5a. The position sweep

`CK55`'s primitive formats (Shard 2) and builds bytes (Shard 1, through `E84`), and its output
reaches a terminal (Shard 3, unswept). Shard 8's rows on cost apply to a refusal of code nobody
trusted. "Inherited" means `E84`'s answer holds because `CK55` fills only through
`bytes-concat` and writes no byte any other way.

**Shard 1, the byte builder** (`docs/banks/attack-position.md:64-88`).

| class | CWE | today in `doc->str` | held by, in `CK55` |
|---|---|---|---|
| size by wrapping arithmetic | 680, 190, 131 | no size computed; each `str-cat` sizes its own result | inherited: `bytes-concat` guards each add under its ceiling. The true indent and the measure's widths are `CK55`'s own sums: saturating adds, gate row |
| write or read past either end | 787, 125, 786, 193 | none: no index | inherited: the fill writes at `E84`'s typed cursor |
| a length taken from input | 130, 126 | none | inherited: the sealed length is the cursor |
| a byte nobody wrote | 908 | none | inherited: each byte written once at the cursor |
| a value truncated into a byte | 197, 194, 195, 191 | none | inherited: every byte copied from a `Bytes` piece, typed by `bget` at the byte range |
| use after the seal, or sealed twice | 416, 415 | n/a | inherited |
| sealed bytes read at another type | 843 | n/a | inherited: the result is `Bytes` viewed as `Str`, `nb-id` both ways |
| unbounded growth, quadratic building | 407, 789, 1325 | **live**: §2, PRB-185, 1024 MB from 2628 source bytes | type for the fill (S2), construction for the decision (F2, O(1) per group), construction for the indent (I3, at most `⌊w/2⌋` per line), gate: a doubling row per axis, allocation at most 2.1x per doubling of depth, of width and of pieces |
| a failed allocation | 789 | traps, as every `str-cat` does | type at the fill: a value (question 3); every other allocation in the walk traps until `errors-as-values/EV19` |
| secret bytes left in released memory | 226, 244, 14 | n/a: a refusal's text carries no secret label | a limit, `E82` and `crypto-primitives/K68` as in Shard 1 |
| length or timing reveals a secret | 203, 208 | n/a | a limit: the text's length is its content's; the renderer branches on widths alone, and no branch reads a byte's value |
| a speculated access past a check | 1342 | n/a | inherited limit (`records/author-calls.md:656`) |
| a stream's length read twice | 367 | n/a | construction: the walk's pieces are summed once, by `bytes-concat` |
| a NUL or multi-byte unit split at a crossing | 170, 158, 135, 176 | a `d-text` is atomic (`doc.chiral:78`); widths are bytes, so a multi-byte unit counts its bytes as columns | construction for the split: pieces are copied whole and a clamp writes spaces between pieces only. The width-in-bytes miscount is Shard M's (`E177`), a limit here |
| a builder appended into itself | none pinned | n/a | inherited construction |
| a size pass and a fill that disagree | none pinned | n/a | inherited: `bytes-concat` sums the list it fills |
| a linear handle dropped through `_` | 404 | n/a | no handle in `CK55` |
| a failed allocation elsewhere ends the process | 789 | yes | `errors-as-values/EV19`, a limit here |
| an exact-length site sealed short | none pinned | n/a | inherited gate row in `E84` |
| a length read twice through an effectful term | 367, 787 | n/a | `doc->str` is `->`; nothing effectful |

**Shard 2, the formatter** (`:90-95`). CWE 134: held by construction. No routine reads a
run-time string as directives; the marker is fixed text and a decimal from `i64->str`; the
clamp and the decision read only integers.

**Shard 8, a program nobody trusted** (`:142-175`), the rows on cost.

| class | held by, in `CK55` |
|---|---|
| cost that grows faster than its input | the gate's doubling rows, the same program at several depths and widths with the growth fitted, as the shard's own form reads |
| a checker bomb (and its compile twin, §7 C3 and C4) | construction: text linear in the `Doc`, indent bounded per line; the `Doc` is linear in the term printed, bounded by `E292`'s weight under `dg-doc` and by the source under `peel-pp` |
| an output bomb | a named bound: at most `⌊w/2⌋` plus 22 bytes of indent and marker per line, one line per `d-line`, so a 3-byte nesting level at width 1000 yields at most about 520 bytes. `peel-pp`'s width is the factor, `E243`'s choice |

**Shard 3, output read by an interpreter downstream** (`:97-103`): **unswept**, and it is the
shard the output enters at the terminal. `CK53` owns control bytes and sweeps it. §5b states
what `CK55` guarantees that sweep.

### 5b. How `CK55` and `CK53` compose

The renderer measures and copies; a producer of `d-text` decides what bytes a text holds.

1. **`CK53` escapes where text enters the `Doc`.** Names at their `d-text`, literals in
   `pp-esc1`, before any width is measured. The measure, the clamp and the sink then count the
   escaped bytes, so the columns `CK55` computes are the columns printed, and
   `bytes-concat`'s sum is the sum of what it copies.
2. **`CK55`'s sink never inspects a byte.** It copies each piece whole, so it cannot undo an
   escape. The only bytes it writes itself are `"\n"`, spaces, `;`, ASCII digits, all printable
   or the newline, so it cannot add a control byte for `CK53` to miss.
3. **What would undo either.** An escape applied in the sink, after the measure, makes the
   measured total differ from the filled one (`E84`'s `cat-bad`, its guard byte) and shifts every
   column; `CK53`'s design must not take it. A `CK55` sink that rewrote bytes would be a second
   escaper; this design does not.
4. **Order.** Either builds first. `CK55` changes `pp-quote`'s accumulation and keeps `pp-esc1`
   as the per-byte decision; `CK53` changes `pp-esc1`'s table and the name sites. The two edit
   `lib/surface/pretty.chiral` at disjoint definitions, and Phase 18's mutant that rewrites the
   `t-lit-s` arm (`tools/test/pretty.sh:286`) is re-pinned by whichever builds second.

## 6. The mint packet

- **Elements:** one. The sink sums what the walk emits, the clamp sets the column the decision
  reads, and the marker reads the walk's true indent: three parts that constrain each other.
  §4.4 rides with them because the row's obligation is the refusal's text, and a quadratic
  literal is as much a part of it as the indent.
- **Band:** `UNASSIGNED`; the arc holds no reserved block (`docs/arcs/checker-core-arc.md`, the
  reserved element block line).
- **Catalog row:**
  `| E<NN> | **A refusal's text renders in time and space linear in it, its indent bounded, its depth shown**: doc->str fills one allocation through E84's bytes-concat and answers a refused allocation as a value; one bottom-up measure gives every Doc node its flat width, its width to its first break and whether a break ends it, so each group's fits is O(1) and the layout equals Lindig's; the printed indent is held in [0, w/2] and a line past it ends with " ;" and its true indent; doc->rendering reads the same decision, clamp and marker; pp-quote is a Doc of runs and escapes, pp-name-at and pp-fresh name an invented binder in O(1) | law | Wadler's O(s) and its two quadratics; Lindig's strict renderer; Swierstra and Chitil's linear specification; Leijen's composed displayer; OCaml Format's max_indent; no pinned printer marks depth past its indent bound (FD-179) | PAPER | doc->str is quadratic in its text and cubic in a term's depth (PRB-185), live through peel-pp: a 2628-byte source kills bin/chirality compile at 1024 MB | SH |`
- **Ledger row:**
  `| E<NN> | doc | design | A refusal's text renders linear: lib/prelude/doc.chiral's exit through bytes-concat (E84 step 3), a measured mirror deciding each group in O(1), indent clamped at w/2 with a " ;<indent>" marker; lib/protocol/render-doc.chiral reads the same; lib/surface/pretty.chiral's pp-quote as Doc pieces and O(1) invented names; peel-pp maps the refused fill. Check: every byte Phases 14, 17 and 18 read unchanged where no line passes w/2; the measured decision equal to Lindig's doc-fits on generated documents; allocation at most 2.1x per doubling of depth (64 to 1024), of width (80 to 1280) and of pieces (1024 to 16384); the 600-deep peel source compiled under 64 MB; mutants, each red: the clamp removed, the marker dropped, Lindig's probe restored, str-join restored, a hard break ignored in the measure, the saturating add made plain; BUILD RULE C1 == C2 | checker-core/CK55, E84 | SH |`
- **Size:** 5 source files, about 250 lines changed: `lib/prelude/doc.chiral` (the measure
  about 50, the walk's frame sums, clamp and marker about 40, the exit about 20, net of what
  retires), `lib/protocol/render-doc.chiral` (about 30), `lib/surface/pretty.chiral` (about 45),
  `lib/lowering/compile-front.chiral` (about 6), and the import question 2 settles. Basis: the
  line counts of the definitions each part replaces in §2. The gate, a new phase with a native
  judge and samples, about 300 lines by `E275`'s and `E84`'s gate scripts; Phases 14, 17 and 18
  see `doc->str`'s new answer at their six sample roots. `prelude/doc` is inside the compiler's
  closure (`peel-pp`), so the BUILD RULE runs.
- **Related:** [[arcs/checker-core-arc]], `E84`, `E292`, `checker-core/CK51`,
  `checker-core/CK53`, [[banks/render]], [[banks/attack-position]], PRB-185, FD-179.

## 7. Probes

Each compile and each run under `tools/contain/contain.sh -m 1024 -t 60`. L-rows build
`pp-term-doc` of a `t-con` chain and exit with the text's length over 1024, capped at 255;
`best` sums `doc-best`'s pieces and never joins, `str` calls `doc->str`. C-rows compile a root
whose `useB` takes `(Box T)`, `Box` a data with a phantom `(type 0)` parameter and `T` the type
application `(F (F … I64))` nested `D` deep, so the peel drops `useB` and `why-targs` prints `T`
through `peel-pp`.

| # | probe | result |
|---|---|---|
| L1 | `best`, width 80, depth 400 | exit 158, 45 MB, 0.6 s |
| L2 | `str`, width 80, depth 400 | exit 158, 293 MB, 2.3 s |
| L3 | `best`, width 1000, depth 400 | exit 158, 96 MB, 0.6 s |
| L4 | `str`, width 1000, depth 400 | exit 158, 344 MB, 2.2 s |
| L5 | `best`, width 80, depth 800 | exit 255 (capped), 338 MB, 2.5 s |
| L6 | `doc-fits` alone, width 1000, a 4000-deep chain flat | exit 0, 9 MB, 0.3 s |
| C1 | compile, `D` 50, 428 B of source | refused as above, 15 MB, 0.6 s |
| C2 | compile, `D` 200, 1028 B | refused, 33 MB, 0.5 s |
| C3 | compile, `D` 400, 1828 B | refused, 369 MB, 2.6 s |
| C4 | compile, `D` 600, 2628 B | killed at the 1024 MB cap, 6.7 s |
| C5 | compile, `D` 800, 3428 B | killed at the cap, 6.9 s |
