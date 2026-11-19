---
node: arc-diagnostics
layer: navigation
related: [arcs/README, goals/readable-surface, status-ledger, arcs/enforcement-arc, records/diagnostics-arc-record, index]
status: current
updated: 2026-09-23
---

# Arc: diagnostics and formatting

- goals: [[goals/readable-surface]] (what it is built *for*), [[goals/self-tooling]] (what it is built *out of*), [[goals/enforcement]] condition 1 for the bounds class's routine half, which `records/author-calls.md:95` seats here beside [[arcs/enforcement-arc]]
- reserved element block: `E184-E189`, shared with [[arcs/enforcement-arc]] (`docs/decisions/decision-lane-split.md`, Lane A)
- record: [[records/diagnostics-arc-record]]
- build-state authority: [[status-ledger]]
- lane resume file: `records/lane-a-record.md`

TRACKED, and that is the point. ⚑ **The reason stated here until 2026-09-04 was
false twice over:** the catalog and the ledger are tracked at `docs/elements/`,
and `.gitignore:12` is `.claude/*`, so `.planning/` was never the exclusion this
paragraph named. `.planning/` has been tracked since 2026-09-01
(`docs/decisions/decision-ai-tier.md`). What survives is the real reason, which
`docs/arcs/README.md` states: two sessions minted `E173` independently and
nothing caught it until a merge put both INDEX rows side by side. `.planning/`
keeps the working detail: change plans, decision tables, SPEC bodies.

## Why this arc exists

The subject is not diagnostics. Diagnostics are the first consumer. Every one of
the nine Python tools scans text, reports what it found, and prints the report,
and this arc builds two of those three: printing, as `Doc` and `pretty`, and
reporting, as `Reason`. Scanning is the matcher in [[arcs/zero-python-arc]].
The chain runs on into [[arcs/file-types-arc]] and ends at
[[goals/self-tooling]].

```
E157  Reason        the compiler's errors become VALUES with evidence      [BUILT]
  |
E158  Doc           a formatter that takes structure and defers flatten    [BUILT]
  |                 (needed E174 r-row and E175 face restore under it)     [BUILT]
E181  pretty        the term printer repointed at the REAL Term            [BUILT]
  |                 lib/surface/pretty.chiral, 30 pp- bindings, 16 arms
E146  value->source the five emitters return Doc                       [NOT BUILT]
  |
E163  .manifest     declared form, derived codec, round-trip gate      [NOT BUILT]
E183  .protocol     the same law, carried in BYTES                     [NOT BUILT]
```

## REQUIREMENTS

Done when all five hold. Each is observable.

1. **The error vocabulary is values.** `Reason` is a closed sum carrying
   evidence, and no diagnostic path builds its message with `str-cat`. E157.
2. **Layout is deferred, and the algebra stays closed.** `lib/prelude/doc.chiral`
   has six constructors and no seventh. Two mutants prove it:
   `tools/test/doc.sh` M5 and `tools/test/render-doc.sh` M10 both add an arm and
   assert the compile is refused. A lane needing more converts into `Doc` rather
   than extending it.
3. **The printer's output is chirality source, over the real `Term`.** All
   sixteen arms, no `_`. E181, `lib/surface/pretty.chiral`.
4. **A real `prog/` consumer renders through `Doc`.** Not owed until a consumer
   outside `lib/` exists. Today `dg-doc` and `doc->rendering` are imported only
   by `lib/`, which is the fifth built-and-unadopted instance in this repo.
   E181 narrowed it: the compiler's own `typing/diag` renders terms through
   `Doc`, so the row is closed inside `lib/`.
5. **The error-quality rows are closed.** E182 arity evidence **(closed
   2026-09-02)**, E176 `str-sub`, E179 face registry. Two of the three are open,
   so this requirement stands unmet.

## Resume state

**2026-10-01, the bounds rulings.** `records/author-calls.md:97` ruled a trap at
`nb-bslice` (Shape E), so `L5` unblocks once queue R4 closes its part's Q9.
`:96` reads the class as two properties. *No access leaves its buffer* is
ENFORCED once every access path traps and a gate with a run mutant shows it.
*No reachable call traps* is cell J. Four rows open, `L5` widens, and
[[records/diagnostics-arc-record]] DG-03 carries the run.

| item | trigger | disposition | row |
|---|---|---|---|
| the guard audit the trap pulls in | `:97`, queue R5 | b | `L6`, over 87 class-C2 `str-sub` sites and the 115 `bslice` calls nobody classified |
| *no access leaves its buffer*, the traps | `:96` | a′, b | `L5` at `nb-bslice`, `L7` at `bget`'s inline read, `L8` at five routines |
| *no access leaves its buffer*, the gate | `:96` | c | `enforcement/N20` (`E198`) and `enforcement/N21` |
| *no reachable call traps*, cell J | `:96` | c | `enforcement/N18` to `N22` |
| `bget` traps | queue R7, as corrected by `c150aa6` | b | `L7`, its own row: another site and another mechanism |
| PRB-104's def-level names, places and missing arms | `records/lenses/problems.md:1462`, `13c83be`, `a5e2e55` | b | `V5`. The flattening is `errors-as-values/EV15`, the reader's refusals `surface-syntax/SY11` |

The next row to design is `L6`. Under a trap a bad guard is a process exit, and
the compiler's own `str-sub` calls sit inside `prog/compiler.prog`'s closure, so
the audit sits on `E176`'s build path. It waits on R4. The paragraph below that
reads *it cannot start* predates `:97`.

Suite **328 assertions, 0 failed** across twelve gate scripts, measured
2026-09-02 under the binary E182 promoted. `run-tests.sh` has not been run
here: this box is 3.85 GB with no swap, so the phases are run individually.
`bin/chirality-bin` **1,188,216 B**, promoted by E182 at `4047a66`.

⚑ **The tree is at its fixpoint and `B1 == bin/chirality-bin` holds**, for the
first time since E181. E182's commit 3 shipped generation one while correctly
measuring the fixpoint at generation two, and commit 3b promoted the fixpoint.
That closed `records/findings.md` FD-08, which had recorded the one-generation
lag as ACCEPTED while it belonged to 13 commits nobody had promoted.

Next action is **E176**, `str-sub` unclamped, and ⚑ **it cannot start.** `docs/arcs/parts/diagnostics-L5.md` reads `status: blocked` and its mint packet is a NO-OP: the primitive half is a two-way author fork, clamp (Shape A) against trap (Shape E) at `nb-bslice-t`. Registered 2026-09-23 at [[records/author-calls]], having stood since 2026-09-10 only in `.planning/BOUNDS-AUTHOR-CALLS.md` §3.4 item 1 and in that design's §5 question 9, where `ledger-lint` check AK could not read it. E182 is built: five commits on
2026-09-02 over `lib/typing/{diag,kernel}.chiral`, with `tools/test/arity.sh`
at **Phase 24**, because `transport.sh` took 20 between this element's SPEC
audit and its implement run (`records/findings.md` FD-11).

⚑ **Sequencing, raised by the author and undecided.** `E176` is sharper than
E182 on consequence: `str-sub` is unclamped, segfaults, has 131 call sites *(⚑ measured 135 `str-sub` plus 115 `bslice` at the L5 design; the repair reaches both names through `lib/lowering/tal/erase.chiral:115`)*, and
its safety was asserted in a comment that `str-starts-with` was built on. Both
are in Lane A's definition of done. On sharpness alone E176 goes first. The
row is in `records/author-calls.md`. `lib/typing/kernel.chiral` and
`lib/typing/diag.chiral` are both inside `prog/compiler.prog`'s closure, so
E182 promotes. Its blob and binary deltas will carry 13 commits of other arcs'
work unless a re-promotion lands first, so the SPEC states which of the two it
reports.

| # | element | state |
|---|---|---|
| 1 | E181 `pretty` over the real `Term`, returning `Doc` | **BUILT 2026-09-01.** Moved to `lib/surface/pretty.chiral`; `typing/` was never its role. Phase 18 = 61/0 |
| 2 | E182 the arity judgments carry their arity | **BUILT 2026-09-02**, five commits `65bec90` to `bd042ae`. `Judg` 38 to 36, `Reason` 9 to 10, both live comparisons carry their counts. Phase 24 = 13/0, 8 mutants all RUN, suite 328/0, binary promoted to 1,188,216 B at the fixpoint. Pipeline ran clean: example `a5aae47`, SPEC audit `b1eb648`, scope call answered the same day. Premise corrected in the example, the catalog row and the ledger row: it repoints the two LIVE comparisons and retires both arms behind them, `jg-tparam-arity` and `jg-ctor-arg-arity`, taking `Judg` from 38 to 36. The two arms the catalog row named beside them are unreachable and stay. Gate is Phase 20; 19 went to E173. One scope FLAG stands in §6 |
| 3 | E176 `str-sub` unclamped, segfaults, 135 `str-sub` plus 115 `bslice` call sites | not built, and **blocked**. The safety was asserted in a comment. The design ran and stopped on the clamp-against-trap author fork, [[records/author-calls]] |
| 4 | E179 the face registry becomes authoritative | not built. 5 ad-hoc sites plus `lookup-face` synthesis |
| 5 | E180 face-aware incremental redraw | not built. Unreachable today; the hazard E175 creates |
| 6 | adoption: a `prog/` consumer renders through `Doc` | not done |

Blockers, hazards and the decisions that each cost a measurement are in
[[records/diagnostics-arc-record]]. Read it before starting an element here.

## Built — on master, `gate PASSED`, 328 assertions / 12 gate scripts

### E157

| E157 | **Diagnostics as typed values** — a closed `Reason` sum with evidence, replacing the `str-cat`'d message inside `ld-err`/`ck-err`. | Not built. The outcome is already a sum; the reason is a string (`loader.chiral:233,254`, `kernel.chiral:636` *(was `:313`, corrected 2026-08-24)*) — boundary-sums honoured outside, violated inside. `skip-diag.chiral` (E97) proves the shape with `SkReason` + blame chain, confined to one family. Unlocks navigable errors in scriba (both sites of a redeclare, foldable chains) because the compiler is itself chirality. | `OURS`; E97 `SkReason` is the in-tree precedent |

| E157 | diagnostics | **built** | **Diagnostics as typed values.** `ld-err`/`ck-err` are proper closed-sum outcomes, but their PAYLOAD is a flat `Str` built by `str-cat` — `loader.chiral:233,254` `(ld-err (str-cat "data redeclared: " dn))`, `kernel.chiral:636` *(was `:313`; E159/E161 shifted the file — corrected at the E157 spec audit 2026-08-24, which also found the untested twin `"let binder usage mismatch"` at `:648`)* `(ck-err "linear binder usage mismatch")`. So the compiler honours boundary-sums at the outcome and flattens the which-of-N *inside* the error, which `docs/pattern-boundary-sums.md` exists to forbid. Give the reason a closed `Reason` sum carrying EVIDENCE (both declaration sites for a redeclare; expected vs actual for a mismatch; the blame chain). **The shape already exists and is proven** — `skip-diag.chiral` (E97) has `SkReason` (`sk-extern`/`sk-callee`) + a blame chain, and it is what turned "phantom B1 bugs" into a diagnosable paren slip; this generalises it past one family. Payoff: because the compiler is chirality and scriba renders typed values, a diagnostic becomes navigable (jump to BOTH sites, fold a chain, filter by reason) — what Python needs LSP to reach. **Pipeline: yes** (the `Reason` taxonomy is a real design call) | ←E97, →E158 |

### E158

| E158 | **`Doc` — structured formatting; printf's template split from its flatten** — closed sum, pure, with `doc->str` / `doc->rendering` / `doc->json` as chosen exits. | **BUILT 2026-08-31** (`e158-doc`), all four commits. ⚑ *This row read "Not built" while commits 1–3 had already landed (`e5000be`, `b0342ae`) and `LEDGER.md:283` read `design` — the **third** instance in this arc of a landing flipping one authority and not the other (E174's row, `3990b99`, was the second). Both are flipped here.* **c1–c3:** `lib/prelude/doc.chiral` — six constructors and **no `d-union`**, a three-arm `Brk`, Lindig's strict worklist behind one exit `doc->str`; `lib/typing/diag.chiral` gains `dg-doc` over all nine `Reason` arms, with three helpers rather than the SPEC's one (`dg-decl-doc`, plus `dg-term-tag` and `dg-chain-doc`, which were not foreseen). Gate: Phase 14, `tools/test/doc.sh`, **26 assertions**, graded on **evidence survival**, never on bytes — G7 makes the non-cross-assertion with E157's goldens a checked row. **c4:** `lib/protocol/render-doc.chiral` — `doc->rendering : (-> I64 Doc Rendering)`, `d-tag` → `r-face`, **correct for nested tags per FLAG C**, landed after both minted blockers (E174 `r-row`+`rnd-cols`, E175 the ambient close). ⚑ **The design decision of c4 is ONE `r-face` PER `d-tag` NODE, not per emitted leaf, and the reason is measured:** the per-leaf conversion is screen-correct *and* produces a cell map **byte-for-byte identical on the pre-E175 emitter**, because no `r-face` in its output ever wraps more than one painted node — a gate over it would have passed on the broken emitter and reported E175 as an unused dependency. Building the face **tree** instead makes the dependency real: with E175 the six cells of the nested fixture read `{1,31}{1,31}{1,32}{1,32}{1,31}{1,31}`; with `rnd-restore` reverted they read `{1,31}{1,31}{32}{32}{}{}`. The Lindig walk is re-run (`doc-best` accumulates a `(List Str)` and cannot also carry line structure and a tag stack), but the **one decision point is not re-implemented** — `d-group` calls `prelude/doc`'s own `doc-fits` over a stripped worklist — and the residual duplication is answered by a law, not a convention: Phase 17's G1 reads the text back out of the `Rendering` with an independent reader and requires it to equal `doc->str` at five (document, width) pairs. Gate: **Phase 17**, `tools/test/render-doc.sh` + `samples/e158_render.prog`, **19 assertions, 11 mutants, every one RUN**, and every mutant pins the **full fifteen-row verdict line** rather than "a row went red". Suite **249 → 268 passed, 0 failed**, 12 phases, exit 0; Phases 13/14/15/16 unchanged at 30/26/41/38 and all four existing gate scripts byte-identical by sha256. **No fixpoint for c4** — `protocol/render-doc` is outside `prog/compiler.prog`'s closure, and G9 is that measurement as a checked row with a mutant that puts the import in. **c2 DID touch the closure** and was re-measured at c4 when a stale sentence in `prelude/doc.chiral` was corrected: the blob moves 753401 → 753702 bytes and the emitted compiler is **byte-identical** at 1126776, so nothing was promoted; `N1 == N2` was re-run anyway. Deliberately still absent: **`doc->json`** (no consumer), `typing/pretty.chiral`'s rewrite (SPEC decision 12), `assemble-prompt`. Residue minted by this element: **E182** (the `Judg` arity arms) and **E176** (`str-sub` is unclamped and segfaults). Was: Flattening-at-source is systemic: `assemble.chiral:51-56` (an LLM prompt as a 10-deep `str-cat`), `pretty.chiral` (a printer that goes straight to `Str`, imported by nobody). Consumes E157's `Reason`, so it lands second. Open design: the algebra's shape, unification with `Rendering`, and whether a dependently-typed printf produces a `Doc`. | `OURS`; Wadler, *A prettier printer* (`PAPER`) |

| E158 | doc | **built** | **`Doc` — the structured formatter; split printf's template from its flatten.** A closed sum (`d-text`/`d-cat`/`d-line`/`d-nest`/`d-group`/`d-tag`), pure `->`, total; formatters return `Doc` and flattening becomes an explicit CHOICE — `doc->str` (width-aware), `doc->rendering` (into scriba's tree, `d-tag`→`r-face`), `doc->json`. `str-cat` stays for trivia; `str-join` for lists. **Evidence the habit is systemic:** `assemble.chiral:51-56` builds an LLM prompt — real structure, sections, provenance — as a 10-deep nested `str-cat` closing `))))))))))`;  `pretty.chiral` is a 45-line printer that hardcodes `parens`/`sp` and flattens at every step (and is imported by nobody). Renders E157's `Reason`, so E157 lands first — a `Doc` that prettifies `"data redeclared: Ord"` still cannot say where the other declaration is, because `str-cat` destroyed it. **Pipeline: yes** (algebra shape; whether it unifies with `Rendering`; whether a dependently-typed printf rides on top) | ←E157, ←E174, ←E175, →E182, →E176 |  **⚑ BUILT 2026-08-31** (`e158-doc`), all four commits; this cell read `design` while commits 1–3 had already landed (`e5000be`, `b0342ae`) — flipped here together with the catalog row, which read `Not built`. **It does NOT unify with `Rendering`** (SPEC decision 3): three homes — `lib/prelude/doc.chiral` (the algebra + `doc->str`), `dg-doc` **added to** `lib/typing/diag.chiral`, and `lib/protocol/render-doc.chiral` (`doc->rendering`), because `protocol` is universal and `typing` is lang-impl-only. **The absent seventh constructor is the element:** no `d-union`, because `<|>`'s side condition is not statable in the type, so `d-group` is the only union anyone can write. Lindig's strict worklist, not Wadler's lazy `best`. Totality is **prose, not a certificate** — two mutually-recursive pairs over a growing worklist, which E11's single-function classifier cannot see; E158 is a first client for E50, not evidence E50 is covered. **c4's design decision, and it is measured:** ONE `r-face` per `d-tag` **node**, not per emitted leaf. The per-leaf conversion is screen-correct *and* produces a cell map byte-for-byte identical on the **pre-E175** emitter, because no `r-face` in its output ever wraps more than one painted node — so it would have shipped a gate that passes on the broken emitter and reports E175 as an unused dependency. The face **tree** makes the dependency real: nested-fixture cells read `{1,31}{1,31}{1,32}{1,32}{1,31}{1,31}` with E175 and `{1,31}{1,31}{32}{32}{}{}` without it. The Lindig walk is re-run but the **single decision point is not** — `d-group` calls `prelude/doc`'s `doc-fits` over a stripped worklist — and the residual duplication is closed by a **law**: Phase 17 G1 reads the text back out of the `Rendering` with an independent reader and requires it to equal `doc->str` at five (document, width) pairs. Gates: **Phase 14** `tools/test/doc.sh` (26 assertions, evidence survival, never bytes) and **Phase 17** `tools/test/render-doc.sh` (19 assertions, **11 mutants, every one RUN**, each pinning the **full fifteen-row verdict line**). Suite **249 → 268 passed, 0 failed**, 12 phases, exit 0; Phases 13/14/15/16 unchanged at 30/26/41/38; all four existing gate scripts byte-identical by sha256. **No fixpoint for c4** (`protocol/render-doc` is outside `prog/compiler.prog`'s closure — G9 is that as a checked row with a mutant that puts the import in); **c2 is the commit that touched the closure**, re-measured when a stale sentence in `prelude/doc.chiral` was corrected — blob 753401 → 753702, emitted compiler byte-identical at 1126776, nothing promoted, `N1 == N2` re-run anyway. Still deliberately absent: `doc->json` (no consumer), `typing/pretty.chiral`'s rewrite (decision 12), `assemble-prompt`. Two traps recorded at their sites: Phase 17's census went red on a clean tree because a mutant's `sed` expression spelled `(declare doc->rendering …)` at the start of a line **in the gate itself**, and Phase 16 went red because the fixture's `render-to-ansi` call was split over two lines and `face.sh`'s G7(c) arity scanner is line-based.

### E174

| E174 | **`Rendering` gains horizontal composition — `r-row`, and the width function it needs** — so a single line can hold more than one segment. | **BUILT 2026-08-31** (Phase 15, 41 assertions; suite 168→211). ⚑ *Two authorities disagreed on this row until 2026-08-31: E174's landing flipped one and not the other.* Was: the measured blocker under E158's `doc->rendering`. `Rendering` composes **vertically** (`r-lines` steps rows at a fixed column) and in a **fixed grid** (`r-table`, hardcoded `(+ col 16)` at `rnd-emit-one-row`); `r-face` renders its body at the SAME row/col with no `ansi-goto`, and `r-text` draws and stops. So a line mixing a tagged span with untagged text is **unrepresentable, not merely awkward** — and that is what `dg-doc`'s own `r-redeclared` arm produces at any width where the group fits. **The real content is not the constructor, it is the WIDTH FUNCTION:** laying kids left-to-right requires knowing each kid's rendered width, which `Rendering` has never had to compute. Cost measured: one new arm on an 8-arm closed sum, and 12 files case over it — the sum being closed means each is a compile error until updated, which is the design working, not a hazard. **Two rejected alternatives, recorded so they are not re-proposed:** baking SGR escapes into `r-text`'s `Str` is REFUSED on the standing boundary-sums directive — a `Str` carrying which-of-N presentation structure is the precise flattening defect E157/E158 exist to remove; restricting `doc->rendering`'s contract to single-segment lines was measured to fail on E158's own first consumer. | `OURS`; E158 is the forcing consumer |

| E174 | render | **built** | **`Rendering` gains horizontal composition (`r-row`) + a per-node width function.** The measured blocker under E158 commit 4. Today `Rendering` composes vertically (`r-lines`) or on a fixed 16-column grid (`r-table`); `r-face` does not move the cursor. A line with a tagged span beside plain text cannot be built. The substance is the width function `r-row` needs, not the constructor. 12 files case over the sum; closed-sum exhaustiveness makes each a compile error until updated. SGR-in-`r-text` refused on boundary-sums; contract restriction measured dead. Minted 2026-08-31 so E158's commit 4 depends on a MINTED element instead of sitting behind an open question. Built 2026-08-31 (`e158-doc`): `rnd-cols` over nine arms with the eight emitter constants hoisted to shared `def`s, `str-cols` counting codepoints through `protocol/utf8`, `r-row` + `render-row` + `diff-node`, `render-section`'s missing `ansi-goto` (FLAG A, proven a no-op first-on-row), and `apc.chiral`'s codec repaired on both sides — which took `t5_vt_parser` and `t6_apc_roundtrip` off Phase 7's KNOWN_FAIL. Gate: Phase 15, `tools/test/row.sh`, 41 assertions, 13 mutants. Residue is E177 (the width table) and E178 (`r-table`'s two layouts), both minted. | ←E158, →E158c4, →E177, →E178 |

### E175

| E175 | **Nested `r-face` restores the outer face — the ANSI renderer keeps a face stack, not a reset** | **Built 2026-08-31.** The diagnosis below is the row as minted and is WRONG in all three of its parts; the corrections are the element (see the two ⚑ blocks at the end of this row). `render.chiral`'s `r-face` arm emits the face's SGR, renders its body, then emits `ansi-reset` — and `ansi-reset` is `\e[0m` (`:325`; `:282` pre-E174), a **full** reset rather than a restore. So in `r-face(outer, … r-face(inner, …) … rest …)` the inner tag's close clears the OUTER tag's attributes and everything after it renders unfaced. **Latent, not live — measured:** every consumer today (`chat-view`, `command-loop:1471`, `manas-runview:74,76`) wraps `r-face` around a single `r-text`, so nothing nests and nothing is wrong on screen right now. E158's `dg-doc` is the FIRST nester (`d-tag`→`r-face`), which is what turns a dormant defect into a visible one — the same latent-one-consumer-away shape as the duplicate `close` extern. Fix is a face stack threaded through `render-to-ansi`, re-emitting the enclosing face's SGR at each close instead of resetting to default. **Distinct from E174 on mechanism:** E174 is that the LAYOUT has no horizontal combinator; this is that the RENDERER's SGR handling does not nest. Folding them would conflate two failures with one symptom. | `OURS`; E158 is the forcing consumer |  **⚑ PREMISE CORRECTED 2026-08-31 by the E175 pre-run, which built a byte-exact probe rather than reasoning from the source.** This row (mine) framed the defect as *nested* `r-face` and prescribed *a face stack in the `r-face` arm*. **Both are wrong, and the row would have shipped a fix that passes its own review while repairing one third of one case.** Measured: **(1) nesting is not required** — `(r-face "keyword" (r-row [text text]))` emits the second segment with **no SGR at all**, and the same happens through `r-lines`, which predates `r-face` in the sum. So the defect is **older than E174**, not enabled by it. **(2) The killing `\e[0m` is emitted by `r-text`'s arm, not `r-face`'s.** **Six** drawing sites open with an SGR and close with an unconditional full reset; five of those are ad-hoc `ansi-bold` faces the registry does not know about. A stack in the `r-face` arm never sees them. **(3) The forcing consumer does not nest either** — `dg-doc`'s thirteen `d-tag` sites are all **siblings**, so E158 commit 4 hits the sibling case, not the nested one. **The real shape:** the emitter is **self-inconsistent — open is a delta, close is a replacement**. `face-sgr` already emits a delta (unset bits emit nothing) and the terminal already composes it, so **only the close changes**, and the live consumers are **SCREEN-identical, not byte-identical** — ⚑ corrected at the example audit, which applied §5's patch to a scratch tree and re-probed: a faced leaf's close restores the AMBIENT, and inside an `r-face` the ambient IS that face, so the stream gains bytes while every painted cell stays put. The census is **14** live `r-face` sites, not 11. The original 'byte-identical' claim was the example's own load-bearing argument and its G1 row could never have gone green. **⚑ BUILT 2026-08-31** (`e158-doc`, `dbdc0a7` + `6614d34`). Three new names in `lib/protocol/render.chiral`, placed **below the `ansi-*` block** because `ansi-reset` is a bare `def` with no `declare` and a `rnd-restore` written above it fails with `load: unknown name ansi-reset`: **`face-join`** (attrs OR, the inner's colour when it states one, the inner's name), **`rnd-face-plain`**, and **`rnd-restore`** — the one new emitter and the only place `ansi-reset` is spelled inside the tree walk after this. Nine walker signatures gain one trailing `Face`; nine `lam` binders gain `amb`; **21 call sites** gain the argument (19 pass through, `:720` passes the **join**, `:729` seeds); **six closes** — `:569, 610, 624, 687, 705, 721` — become `(rnd-restore amb)`. `r-hole`'s `(put "")` is untouched: it is the control that shows this was not a blanket `sed`. Depth 0 is **not** special-cased — `face-sgr` of the plain face is `""`, so the general rule IS the base case. `render-to-ansi-full` and `-delta` do not move; `-delta` needs no seed because it goes through `-full`. **`tools/test/row.sh` took FOUR edits, not three**: `:595` is M10's `sed` expression and it matches `render-section`'s body line verbatim, so without the fourth the mutant `lib/` stops **compiling** and Phase 15 goes red *because the fix worked* (measured `39 passed, 2 failed`). Gate: **Phase 16**, `tools/test/face.sh` + `samples/e175_face.prog`, **38 assertions, 13 mutants, every one RUN** — a cell map carrying the **SGR register set** per painted cell for G1–G4, and **raw bytes** for G5/G6, because a trailing SGR paints no cell: under M7 the cell map is byte-for-byte identical while the raw stream gains 13 bytes. M12 carries a `declare` because chirality is **curried** and a bare seven-argument call is a legal partial application. Suite **249 passed, 0 failed** (211 + 38), gate PASSED, exit 0; Phases 13/14/15 unchanged at 30/26/41; `diag.sh`, `doc.sh` and the three pinned fixtures byte-unchanged; `scriba-main.prog`, `t6_apc_roundtrip.prog` and `prog/compiler.prog` all compile **unedited**. **No fixpoint** — re-measured: `protocol/render` is outside `prog/compiler.prog`'s closure, whose 16 161-line blob carries zero `render-to-ansi`/`r-text`/`face-sgr`/`ansi-reset` and one `r-face` hit that is a comment. Residue, both minted: **E179** (the five ad-hoc `ansi-bold` sites, and `lookup-face` synthesizing a face for an unknown name so a typo and an explicit `"default"` are indistinguishable) and **E180** (face-aware incremental redraw — the hazard this element CREATES, unreachable today).

| E175 | render | **built** | **Nested `r-face` must restore the outer face, not reset to default.** `ansi-reset` is `\e[0m` (a full reset); the `r-face` arm emits it at every close, so an inner tag clears the outer one and the remainder of the line renders unfaced. LATENT: no current consumer nests `r-face` (all wrap a single `r-text`), so nothing is visibly broken today — E158's `dg-doc` is the first nester. Fix = a face stack in `render-to-ansi`. Distinct from E174: that is missing horizontal LAYOUT, this is non-nesting SGR STATE. Minted 2026-08-31 by the E158 spec audit (NEEDS-AUTHOR-2) so commit 4 depends on two minted rows rather than one open question. | ←E158, →E158c4, ~E174, →E179, →E180 |  **⚑ PREMISE CORRECTED 2026-08-31 by the E175 pre-run, which built a byte-exact probe rather than reasoning from the source.** This row (mine) framed the defect as *nested* `r-face` and prescribed *a face stack in the `r-face` arm*. **Both are wrong, and the row would have shipped a fix that passes its own review while repairing one third of one case.** Measured: **(1) nesting is not required** — `(r-face "keyword" (r-row [text text]))` emits the second segment with **no SGR at all**, and the same happens through `r-lines`, which predates `r-face` in the sum. So the defect is **older than E174**, not enabled by it. **(2) The killing `\e[0m` is emitted by `r-text`'s arm, not `r-face`'s.** **Six** drawing sites open with an SGR and close with an unconditional full reset; five of those are ad-hoc `ansi-bold` faces the registry does not know about. A stack in the `r-face` arm never sees them. **(3) The forcing consumer does not nest either** — `dg-doc`'s thirteen `d-tag` sites are all **siblings**, so E158 commit 4 hits the sibling case, not the nested one. **The real shape:** the emitter is **self-inconsistent — open is a delta, close is a replacement**. `face-sgr` already emits a delta (unset bits emit nothing) and the terminal already composes it, so **only the close changes**, and the live consumers are **SCREEN-identical, not byte-identical** — ⚑ corrected at the example audit, which applied §5's patch to a scratch tree and re-probed: a faced leaf's close restores the AMBIENT, and inside an `r-face` the ambient IS that face, so the stream gains bytes while every painted cell stays put. The census is **14** live `r-face` sites, not 11. The original 'byte-identical' claim was the example's own load-bearing argument and its G1 row could never have gone green. **⚑ BUILT 2026-08-31** (`e158-doc`, `dbdc0a7` + `6614d34`). Three new names in `lib/protocol/render.chiral`, placed **below the `ansi-*` block** because `ansi-reset` is a bare `def` with no `declare` and a `rnd-restore` written above it fails with `load: unknown name ansi-reset`: **`face-join`** (attrs OR, the inner's colour when it states one, the inner's name), **`rnd-face-plain`**, and **`rnd-restore`** — the one new emitter and the only place `ansi-reset` is spelled inside the tree walk after this. Nine walker signatures gain one trailing `Face`; nine `lam` binders gain `amb`; **21 call sites** gain the argument (19 pass through, `:720` passes the **join**, `:729` seeds); **six closes** — `:569, 610, 624, 687, 705, 721` — become `(rnd-restore amb)`. `r-hole`'s `(put "")` is untouched: it is the control that shows this was not a blanket `sed`. Depth 0 is **not** special-cased — `face-sgr` of the plain face is `""`, so the general rule IS the base case. `render-to-ansi-full` and `-delta` do not move; `-delta` needs no seed because it goes through `-full`. **`tools/test/row.sh` took FOUR edits, not three**: `:595` is M10's `sed` expression and it matches `render-section`'s body line verbatim, so without the fourth the mutant `lib/` stops **compiling** and Phase 15 goes red *because the fix worked* (measured `39 passed, 2 failed`). Gate: **Phase 16**, `tools/test/face.sh` + `samples/e175_face.prog`, **38 assertions, 13 mutants, every one RUN** — a cell map carrying the **SGR register set** per painted cell for G1–G4, and **raw bytes** for G5/G6, because a trailing SGR paints no cell: under M7 the cell map is byte-for-byte identical while the raw stream gains 13 bytes. M12 carries a `declare` because chirality is **curried** and a bare seven-argument call is a legal partial application. Suite **249 passed, 0 failed** (211 + 38), gate PASSED, exit 0; Phases 13/14/15 unchanged at 30/26/41; `diag.sh`, `doc.sh` and the three pinned fixtures byte-unchanged; `scriba-main.prog`, `t6_apc_roundtrip.prog` and `prog/compiler.prog` all compile **unedited**. **No fixpoint** — re-measured: `protocol/render` is outside `prog/compiler.prog`'s closure, whose 16 161-line blob carries zero `render-to-ansi`/`r-text`/`face-sgr`/`ansi-reset` and one `r-face` hit that is a comment. Residue, both minted: **E179** (the five ad-hoc `ansi-bold` sites, and `lookup-face` synthesizing a face for an unknown name so a typo and an explicit `"default"` are indistinguishable) and **E180** (face-aware incremental redraw — the hazard this element CREATES, unreachable today).

### E181

| E181 | **the term printer is repointed at the real `Term`, returns a `Doc`, and MOVES to `surface/pretty.chiral`** | **BUILT 2026-09-01.** `lib/surface/pretty.chiral` — 30 `pp-` bindings, all **sixteen** `Term` arms, **no `_`** (a seventeenth former is a compile error), and its output **is chirality source**. The old `typing/pretty.chiral` was not merely unimported but **unimportable**, twice over (`load: data redeclared: Term`; `duplicate label …: nlen` against `lowering/tal/erase:34`), so nothing in the tree ever compiled it. The home MOVED against `MAP.md`: a printer checks nothing, so `typing/` (*"every check on it"*) was never its role — it is `surface/parse`'s written direction. Root-relative keys make that a real rename. `typing/diag` adopts it and `dg-term-tag` retires at all three sites. **First element in this arc inside `prog/compiler.prog`'s closure**, so the full BUILD RULE ran: blob 755,238 → 772,110 B, binary 1,130,872 → **1,147,256 B**, `N1 == N2` at generation one. Gate: **Phase 18** (`tools/test/pretty.sh` + `samples/e181_pretty.prog`), 61 assertions on emitted bytes, 17 mutants all RUN. Suite 242 → **303 passed, 0 failed**. | `OURS`; ←E158, →E146 |

| E181 | doc | **BUILT 2026-09-01** | **`pretty.chiral` repointed at the real `Term`, returning `Doc` — and RELOCATED to `surface/pretty.chiral`.** All sixteen arms, no `_`, output is chirality source; `typing/diag` adopts it and `dg-term-tag` retires. Phase 18 (61/0) grades emitted bytes only. `bin/chirality-bin` promoted 1,130,872 → 1,147,256 B, `N1 == N2`. Suite 303/0. | ←E158, →E146 |

### E182

| E182 | **The arity judgments carry their arity** *(minted 2026-08-31 as E173; RENUMBERED to E182 at the master merge — master had independently minted its own E173, "A total matcher over `Str`", which is the TRACKED one in `docs/examples/INDEX.md` and keeps the number. Two sessions minting into a private, untracked `.planning/` is how one number gets used twice; the tracked authority wins.)* — retire `jg-tcon-arity` / `jg-ctor-arity` / `jg-ctor-arg-arity` into ONE evidence-bearing `r-arity (what Subject) (expected I64) (actual I64)`. | Not built. E157 shipped `Judg` as **38 nullary arms** — one constructor per *message*, which is precisely what E157's own taxonomy line (*one constructor per evidence shape, not per message*) forbade; it was forced by the byte-identity golden on the pre-E157 strings. Three of those arms are arity errors whose expected/actual counts are **live at the detection site and dropped**; two render as the two-word stubs `"tcon arity"` / `"constructor arity"` — the stub is the tell. Minted 2026-08-31 by the E158 example audit (FLAG B): E157 is DONE, and a completed element's row is a record, not a worklist, so parking this there would have tracked nothing. | `OURS`; E157's `Judg` is the in-tree defect |

| E182 | diagnostics | design | *(was E173 until the master merge; master's tracked E173 is "A total matcher over `Str`".)* **The arity judgments carry their arity.** One `r-arity (what Subject) (expected I64) (actual I64)` retires `jg-tcon-arity`/`jg-ctor-arity`/`jg-ctor-arg-arity` from E157's 38-arm nullary `Judg`. The counts are live at the detection site and dropped; two of the three render as two-word stubs. E157's own taxonomy line forbids a constructor per message — this is the first repayment of that debt. Minted by the E158 example audit (FLAG B) rather than parked on the DONE E157 row. | ←E157, ←E158 |

⚑ **PREMISE CORRECTED 2026-09-02 by the E182 pre-run** (`docs/examples/E182-arity-evidence.md`),
which probed the checker rather than reading it. Both rows above name three arms
and two of the three are **unreachable**. `jg-tcon-arity`
(`kernel.chiral:1050`) sits behind `check-tcon`'s length equality guard at
`:1041`, and `check-tparams` has no other caller. `jg-ctor-arity` (`:1107`) sits
behind the `=i` length guard that `con-check` (`:1104`) applies five lines into
its body, and `ctor-field-types` (`:1033`) emits one field type per field, so
`check-con-args` cannot exhaust `fts` first. The
row's third arm, `jg-ctor-arg-arity` (`:1097`), is live. The **second** live
arity comparison is `jg-tparam-arity` at `:1042`, which neither row names. Four
probes drove real refusals in both directions and neither stub was ever emitted.

⚑ **`jg-ctor-arity` cannot be retired even though it is dead.**
`tools/test/samples/e158_doc.prog:189` pins the string `"constructor arity"`,
and that fixture's sha256 is hardcoded at `tools/test/pretty.sh:371`,
`face.sh:545` and `row.sh:644`. Editing it reddens Phases 14, 15, 16 and 18.

⚑ **A tenth `Reason` arm weakens a pinned claim without reddening anything.**
`samples/e157_diag.prog:50` says it builds one value of every `Reason` arm and
`tools/test/doc.sh:230` repeats that, and both files are sha256-pinned.
`dgt-all` is a hardcoded nine-value chain that no `case` covers, so exhaustiveness
degrades to nine of ten silently. This is unminted residue and the band is
contended.

⚑ **Phase 19 is gone.** `docs/decisions/decision-lane-split.md:30` reserves
gate phases 18, 19 and 20 for this lane. E173 registered `matcher.sh` as Phase
19 (`tools/test/run-tests.sh:301`), so the lane holds 18 and 20. E182 gates at
**Phase 20**.

## Open — minted, not built

### E176

| E176 | **`str-sub` does not clamp — an out-of-range end index SEGFAULTS, and a prelude comment claims the opposite** | Not built. `str-sub` is a raw extern (`prelude/prelude.chiral:83`, `(-> Str I64 I64 Str)`) with no bounds behaviour at the metis level; `(str-sub "abc" 0 999995)` exits **139**, measured while building E158's G2 mutant. **The doc says the opposite:** `prelude/string.chiral:14` reads *"str-sub clamps, so a too-long prefix is just false"*, and `str-starts-with` (`:15`) is written ON that belief — it calls `(str-sub s 0 (str-len prefix))`, so **`str-starts-with` segfaults whenever the prefix is longer than the string.** 131 `str-sub` call sites across `lib`+`prog`. This is a memory-safety hole in a language whose thesis is that such holes are untypeable, and it is the sharpest possible instance: the safety was asserted in a comment instead of in a type. The fix is a decision, not a patch — clamp in the extern's lowering, or give it a refined signature (`(refine I64 (>= 0))` plus an end ≤ length obligation) so an unclamped call does not typecheck. The refined route is the one the language exists to make available. | `OURS`; found by the E158 implement run |

| E176 | string | design | **`str-sub` is unclamped and segfaults out of range; `string.chiral:14` claims it clamps.** Extern at `prelude/prelude.chiral:83`; `(str-sub "abc" 0 999995)` → exit 139, measured. `str-starts-with` is built on the false comment and segfaults for any prefix longer than its subject. 131 call sites. A safety property asserted in PROSE rather than in a TYPE — exactly what refinement types exist for here. Clamp at lowering, or refine the signature so the bad call cannot typecheck. Minted 2026-08-31 by the E158 implement run. | ←E158 |

### E177

| E177 | **A display-width table — what a column IS, for text nobody in the tree has rendered yet** | Not built. E174 ships `str-cols` counting **codepoints**, which is correct for every string the tree renders today and wrong the moment a CJK, combining, or emoji character appears. `utf8` is a **decoder only** — no width function exists anywhere in `lib/` or `prog/` (measured). The residue is real rather than theoretical because **scriba renders user documents**, so wide cells arrive with the first non-Latin buffer, not with a hypothetical. **`str-cols` is the seam and its signature does not move** — this element is a body change plus a table, and E174 is its first consumer, already written against it. ⚑ The hard part is not the table but the CLASS: U+2014 is East-Asian **Ambiguous**, the one class where wcwidth implementations legitimately disagree, so this element must pick a stance (narrow-ambiguous, or terminal-declared) and say so, not just copy a table. Minted 2026-08-31 with E174's SPEC so the residue has a home rather than a sentence. | `OURS`; wcwidth/UAX-11 |

| E177 | render | design | **Display-width table (wide cells, combining, ambiguous).** E174's `str-cols` counts codepoints — right for today's corpus, wrong for the first CJK buffer scriba opens. `utf8` decodes only; no width function exists in the tree. `str-cols` is the seam, signature unchanged, E174 the first consumer. The real decision is the AMBIGUOUS class (U+2014 and friends), where implementations disagree — pick a stance, do not copy a table. Minted with the E174 SPEC (NEEDS-AUTHOR-1) so named residue has a row. | ←E174 |

### E178

| E178 | **`r-table` gets real per-column widths — one value, two layouts is the defect** | Not built. `render.chiral` advances table **headers by content** (`:360`) and **body cells by a hardcoded `(+ col 16)`** (`:368`): the same `r-table` value is laid out two different ways in one render, and the width function E174 adds can only be honest about one of them. E174 therefore fixtures its `r-table` gate strictly INSIDE the agreeing region (headers ≤ 14 columns, cells ≤ 16) and says in the script what it does not cover — a deliberately narrowed gate, recorded so it is not mistaken for coverage. Two candidate fixes: a **per-column measure fold** (the natural first consumer of E174's `rnd-cols`, and the direction this row prefers because it makes the layout a function of content rather than of a constant), or **deleting the header gutter arithmetic** (smaller, loses alignment). The choice belongs to this element's own pre-run. Minted 2026-08-31 with E174's SPEC (NEEDS-AUTHOR-2), because E174's narrowed gate is otherwise a silent debt. | `OURS`; E174 is the enabling element |

| E178 | render | design | **`r-table` per-column widths.** Headers advance by content (`render.chiral:360`), body cells by a hardcoded `(+ col 16)` (`:368`) — one value, two layouts, so E174's width function cannot be honest about both. E174 narrows its table gate to the agreeing region (headers ≤ 14, cells ≤ 16) and says so in the script. Fix is a per-column measure fold (the natural first consumer of `rnd-cols`) or deleting the header arithmetic; that choice takes its own pre-run. Minted with the E174 SPEC so the narrowed gate is a tracked debt, not a silent one. | ←E174 |

### E179

| E179 | **The face registry becomes the only source of a face — and an unknown name is an error, not a synthesis** | Not built. Two symptoms, one principle. **(a) Five drawing sites bypass the registry entirely**, hardcoding `ansi-bold`: `rnd-emit-headers`, `render-section`, `render-tree`'s selection highlight, `r-text`'s `bold` field, and `r-stream`. E175 repairs their *closes* and leaves them ad-hoc, so after E175 the registry still does not know what half the screen is wearing. **(b) `lookup-face` silently SYNTHESIZES a face for an unknown name**, so `"default"` and a typo are indistinguishable — a `Str` classifying which-of-N with no closed domain and no error, which `pattern-boundary-sums` exists to forbid. Together: a face name is a which-of-N wearing a `Str`, and the registry is advisory rather than authoritative. Minted 2026-08-31; named by the E175 pre-run and again by its audit, which correctly refused to point at a number it could not mint. | `OURS`; ←E175 |

| E179 | render | design | **The face registry is authoritative; an unknown face name is an error.** Five sites hardcode `ansi-bold` past the registry (`rnd-emit-headers`, `render-section`, `render-tree` selection, `r-text`'s `bold`, `r-stream`); `lookup-face` invents a face for any unknown name, so a typo renders as default. One principle: a face name is a which-of-N in a `Str` with no closed domain. E175 fixes these sites' closes and leaves them ad-hoc — this is that residue, minted rather than left as a sentence. | ←E175 |

### E180

| E180 | **A face-aware incremental redraw — the hazard E175 creates** | Not built, and **unreachable today**: `render-to-ansi-delta` is a full redraw, so nothing repaints a subtree in isolation. E175 makes a node's emitted SGR depend on its ANCESTORS (the ambient face it restores to), which is correct for a whole-screen render and becomes wrong the moment a diffed subtree is repainted without its enclosing faces. ⚑ **This is E175's OWN residue, not a pre-existing defect** — before E175 an escaped payload rendered unfaced like everything else, so there was nothing to get wrong. Minted 2026-08-31 on the E175 example audit's recommendation, which argued the spec should mint rather than merely consider: a latent hazard introduced by a change, with no row, is exactly what gets rediscovered as a bug years later. Whoever makes the redraw incremental must land this first. | `OURS`; ←E175 |

| E180 | render | design | **Face-aware incremental redraw.** E175 makes a node's SGR depend on its ancestors, so repainting a diffed subtree without its enclosing faces renders it wrong. Unreachable today (`render-to-ansi-delta:733` is a full redraw), and E175's own residue rather than an inherited defect. Blocks any move to incremental repaint. Minted with the E175 example audit. | ←E175 |

### E183

| E183 | **`.protocol` — a declared wire form, its derived codec, and a bytes round-trip gate** | Not built, **not previously minted despite HANDOFF naming it and measuring it** — which made it a phantom the whole time. Justification measured in the tree: **1,891 lines / 177 defs / 122 byte-ops across five hand-written codecs** — `http` 780 · `vt-parser` 402 · `json` 361 · `apc` 252 · `wire` 96. Each hand-rolls framing, and `apc`'s went stale twice in one session (its `enc` missed two `Rendering` arms and shipped red; its `dec` ends in an `else`, so new branches are invisible to the compiler — E174 repaired both). ⚑ **One law, two carriers** (`docs/definitions/status-ledger.md`): `.manifest` and `.protocol` are the same shape — **a declared form → a derived codec → a round-trip gate**. `.manifest` round-trips against chirality source (`parse(source(v)) ≡ v`); `.protocol` round-trips against **bytes**. That symmetry is why they are named together and why `Doc` serves one and not the other: bytes have no layout freedom, so `.protocol` owes `Doc` nothing. | `OURS`; ←E158, ~E163 |

| E183 | protocol | design | **`.protocol`: declared wire form + derived codec + bytes round-trip gate.** Five hand-written codecs, 1,891 lines / 177 defs / 122 byte-ops (`http`/`vt-parser`/`json`/`apc`/`wire`), each hand-rolling framing; `apc`'s went stale twice and shipped red. Sibling of `.manifest` under one law — declared form, derived codec, round-trip gate — differing only in the carrier (bytes vs chirality source). Minted 2026-08-31: HANDOFF had named and measured it without a row. | ←E158, ~E163 |

## Lane B's elements (file types) — owned elsewhere

`E146` value→source · `E163` `.manifest` · `E183` `.protocol`. Lane B runs in a
separate session; see `docs/decisions/decision-lane-split.md`. `E183`'s row is above because this arc minted it.

## Numbering

Lane A mints in **E184–E189**, Lane B in **E190–E195**. A new element's row lands
in `docs/examples/INDEX.md` **and here** in the same change — those are the only
two tracked places, and therefore the only collision detectors that exist.

**E184, E185, E186, E187 and E188 are minted**, and their rows live in
[[arcs/enforcement-arc]]. E185 was minted 2026-09-04 for the `$apply`
dispatcher's erased-domain spelling; E186 and E187 were minted the same day by
E185's SPEC run, for the `$k<i>_<j>` capture constructor's field types and for
`closconv` stating the lowering-level type of every name it invents; E188 was
minted the same day from [[records/enforcement-arc]] EN-20, for the live
wrong-code defect in `arm-body`'s unreachable arm. The next free number is E189,
and `E189` is the last one left in the band.

### The roster

The band `E184-E189` is shared with [[arcs/enforcement-arc]] and four numbers
remain, so work this arc names and does not schedule takes an arc-local id under
[[decisions/decision-work-ids]]. An id claims identification and nothing else.
Promotion assigns an `E#` and the local id does not move, so a citation made now
survives the number arriving.

Groups: `values` is the error vocabulary, `layout` the `Doc` and `Rendering`
algebra, `printer` the term printer, `faces` the face system, and `gate` the
checks over all of it.

| row | what | group | kind | origin | req | state | element |
|---|---|---|---|---|---|---|---|
| `diagnostics/V1` | diagnostics as typed values: a closed `Reason` sum with evidence | values | primitive | new | 1 | built | `E157` |
| `diagnostics/V2` | the arity judgments carry their arity | values | primitive | new | 5 | built | `E182` |
| `diagnostics/V3` | the two provably unreachable `Judg` arms get a disposition. `jg-tcon-arity` and `jg-ctor-arity` are refused by guards upstream, and one is spelled by a sha256-pinned fixture, so a deletion answers for the pin | values | decision | new | 5 | open | `unminted` |
| `diagnostics/V4` | the `Reason` exhaustiveness claim becomes checkable. `dgt-all` is a hardcoded nine-value chain no `case` covers, and both asserting files are sha256-pinned, so a tenth arm degrades the claim with nothing going red | values | law | new | 5 | open | `unminted` |
| `diagnostics/V5` | def-level refusals name the definition, the place and what was expected. PRB-104 (`records/lenses/problems.md:1462`) measured eight shipping refusals that carry no line: `type mismatch` with neither type though `r-mismatch` holds both (`lib/typing/diag.chiral:127`), `non-exhaustive case` naming neither the function nor the missing arm (`jg-nonexhaustive` is nullary, `:105`), and one `field binder usage mismatch` for a leak and a double use (`:368`) though `r-usage` carries both quantities. The evidence reaches the writer only once `errors-as-values/EV15` stops the flattening, and a place in the writer's file is `surface-syntax/SY10`'s offset. The reader's own refusals are `surface-syntax/SY11`. **Trigger**: PRB-104's owner cell, `13c83be`, `a5e2e55` | values | primitive | new | 1 | open | `unminted` |
| `diagnostics/L1` | `Doc`: structured formatting, printf's template split from its flatten | layout | primitive | new | 2 | built | `E158` |
| `diagnostics/L2` | `Rendering` gains horizontal composition, `r-row` and the width function it needs | layout | law | new | 2 | built | `E174` |
| `diagnostics/L3` | a display-width table: what a column is, for text nobody in the tree has rendered yet | layout | primitive | new | 2 | open | `E177` |
| `diagnostics/L4` | `r-table` gets real per-column widths. One value, two layouts is the defect | layout | law | new | 2 | open | `E178` |
| `diagnostics/L5` | an out-of-range request at `nb-bslice` traps, covering `str-sub` and `bslice` at one site (`records/author-calls.md:97`, Shape E). Today `str-sub` segfaults out of range while a prelude comment claims it clamps. ⚑ *Until 2026-10-01 this cell named the defect alone, its fix an open fork, and its `req` cell read 2. Requirement 5 is the one naming `E176`* | layout | law | new | 5 | specced | `E176` |
| `diagnostics/L6` | the guard audit the trap pulls in: every call through `nb-bslice` whose range rests on a local guard is shown in range or repaired before `E176`'s trap ships. `docs/arcs/parts/diagnostics-L5.md:137` measured 87 class-C2 `str-sub` sites, and the 115 `bslice` calls (`:125`) were never classified, so the population is the 87 plus whatever of the 115 is guard-dependent. Under Shape E a bad guard is a process exit, and inside `prog/compiler.prog`'s closure that exit is the compiler's. **Trigger**: `records/author-calls.md:97`, queue R5 | layout | law | new | 5 | built 2026-11-18; step 6 waits on scriba/S13 to S15 (records/bounds-census.md) | `E314` |
| `diagnostics/L7` | `bget` traps out of range at its inline read. `erase-prim` lowers `bget` to `n-bget` at `lib/lowering/tal/erase.chiral:163-165`, so the `nb-bget` row at `:135` never fires and `E176`'s trap at `nb-bslice` does not reach it. `(bget (str->bytes "abc") 99)` returns 0 at exit 0 and a far negative index is SIGSEGV (`enforcement/N20`, `E198`). Its own row because the site, the mechanism and the call sites all differ from `L5`'s: an inline machine read in `erase.chiral` against a `native-lib` routine in `bytes.chiral`. The design owes the classification of `bget`'s call sites, which the trap turns into exits as `L6` does for `nb-bslice`. **Trigger**: `records/author-calls.md:96`, queue R7 as corrected by `c150aa6` | layout | law | new | 5 | open | `unminted` |
| `diagnostics/L8` | the remaining caller-indexed prelude routines trap out of range: `nb-bfind-from` on a negative start (`lib/lowering/tal/bytes.chiral:360` guards the forward direction alone), `nb-unpack32`, `nb-unpack16`, `nb-brepeat` on a negative extent, and `nb-bover` on a `Pix` shorter than four bytes, whose routine takes no `blen` of it (`:777-787`). The first four are `enforcement/N20`'s census, which assigns no repair (`docs/arcs/parts/enforcement-N20.md:317`). `bover` (`E200`, `30b288b`) postdates that census. `records/author-calls.md:96` holds ENFORCED until every access path traps. ⚑ *`nb-bfind-from`'s negative start leaves this row with `E302`: `str-find-from`'s start is refined `(>= 0)` and its declaration pinned at load (`docs/elements/specs/E302-splitting-string-costs-length-byte-SPEC.md` step 2, `records/text-tools.md` TT-04), so the type refuses every negative start the loader admits and the routine owes no trap; its two hand-TAL callers below the seat, `lib/lowering/tal/sys.chiral:1726` and `:2122`, pass a hit plus 4 and an offset plus 19. The row's remaining four are `nb-unpack32`, `nb-unpack16`, `nb-brepeat` and `nb-bover`.* ⚑ *The owner is derived from `:95`'s division, which seats the routine here and the judgment and gate in [[arcs/enforcement-arc]].* **Trigger**: `records/author-calls.md:96` ⚑ **2026-11-19, from `lowering-and-emit/LE72`'s design, registered from 5ac3cc62:** `LE72`'s split (a checked entry that guards, then calls a check-free body the checker verifies against the guard) applies to each caller-indexed routine (`nb-unpack32`, `nb-unpack16`, `nb-brepeat`, `nb-bover`, `str-find-from`'s routine) once its trap lands; the same holds for `E302` (`LE72` R6) ⚑ **2026-11-19, from `docs/banks/bounds.md`, registered from 5ac3cc62:** the pool's `-22` bounds endings are owed to a revisit of this row that no record holds; the revisit decides whether they become this row's traps | layout | law | new | 5 | open | `unminted` |
| `diagnostics/T1` | the term printer is repointed at the real `Term`, returns a `Doc`, and moves to `surface/pretty` | printer | primitive | new | 3 | built | `E181` |
| `diagnostics/F1` | nested `r-face` restores the outer face: the ANSI renderer keeps a face stack | faces | law | new | 2 | built | `E175` |
| `diagnostics/F2` | the face registry becomes the only source of a face, and an unknown name is an error | faces | law | new | 1 | open | `E179` |
| `diagnostics/F3` | a face-aware incremental redraw, the hazard E175 creates | faces | law | new | 2 | open | `E180` |
| `diagnostics/W1` | `.protocol`: a declared wire form, its derived codec, and a bytes round-trip gate | gate | primitive | new | 4 | open | `E183` |

### Coverage

Every requirement is served: 1 by V1, V5 and F2; 2 by L1 to L4, F1 and F3; 3 by
T1; 4 by W1; 5 by V2 to V4 and L5 to L8. Every row serves one. Every `origin` is
`new`: this arc builds a vocabulary the tree did not have. ⚑ *Until 2026-10-01
this read 2 by L1 to L5.* Requirement 5's text names `E176` and none of `L6` to
`L8`, which serve it as the same defect at other sites. Its wording is owed to a
run that may write §REQUIREMENTS.

⚑ The `E#` column carries the element each row minted as. Eighteen rows: six are
built, six are minted and open, and six are `unminted` arc-local rows. *Until
2026-10-01 the roster held fourteen rows and two unminted; `V5` and `L6` to `L8`
opened then.* The per-element sections below hold the detail and the
measurements.

## Roster, rows added 2026-11-18

One row, from the author's direction of 2026-11-17 on traps (`records/author-calls.md:762`): a safety check is planned as a primitive, easy to produce, proved in one place, with safe handling of its failure; the guard set's message half.

| row | what | group | kind | origin | req | state | element |
|---|---|---|---|---|---|---|---|
| `diagnostics/L9` | a failed guard's line comes from one declared sum: each alarm class `enforcement/N76` names is an arm carrying the operation and the failed bound, and the fail routine `lowering-and-emit/LE49` emits renders it, generalising `E176`'s one line for the bounds class (`docs/arcs/parts/diagnostics-L5.md:756-764`) with a status per class, where today `wrap-halt-t` and `nb-arena-commit` share status `1` (`lib/lowering/tal/sys.chiral:128`). ⚑ 2026-11-19, from `enforcement/N77`'s revisit (EN-102, `docs/arcs/parts/enforcement-N77.md:344`): 11 hand-written TAL exits carry a status computed at run time, the failing call's return (`nb-spawn-in-pty`, `sys.chiral:879` to `:912`, eight; `nb-pool-create`, `:1438`, `:1445`, `:1456`); one status per class cannot keep them, so they stay `E365` residue owned here until a class's routine exits with, or prints, its argument, and this row's design owes a line on which | vocabulary | law | new | 1 | open | `unminted` |
| `diagnostics/L10` | the accessor rule's "unknown name" bug reproduced with a fixture, or the rule retired. `lib/typing/diag.chiral:20-25` requires every `case` on `Reason`, `Subject`, `Judg`, `Decl` and `Relay` to sit in a small accessor and says nesting one inside a case arm "triggers a real compiler 'unknown name' bug"; no row records the bug and nothing reproduces it (MO57 is queued). A reproduction becomes a fixture and a row where it lands; no reproduction retires the rule and the comment. Owns PRB-153; opened 2026-11-18 by the minor-hole triage | vocabulary | law | new | 1 | open | `unminted` |
| `diagnostics/V11` | the key line: a refusal line carries its `Reason`, `Judg` and `Subject` tags in a fixed form, so a gate confirms which arm refused by reading the line, not its template (`docs/arcs/parts/enforcement-N48.md` §6; rustc's printed error code, FD-24). `E210`'s residue names this row as owner of arm confirmation for every originating arm it cannot confirm today (`docs/elements/specs/E210-gate-census-SPEC.md` §5). Beside `V5`. | refusal | law | new | 1 | open | `unminted` |
