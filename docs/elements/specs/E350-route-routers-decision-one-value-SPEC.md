---
element: E350
slug: route-routers-decision-one-value
title: "**The route: a router's decision as one value, at least one step, refusal no route, and one eliminator a follower walks**"
design: arcs/parts/shrednet-SN42.md
status: draft
updated: 2026-11-19
---

# E350 SPEC: **The route: a router's decision as one value, at least one step, refusal no route, and one eliminator a follower walks**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/shrednet-SN42.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

## 1. Deliverable

- **After this runs:** `lib/prelude/route.chiral` exists as
  `(module prelude/route (cat A) (alt upper))`, importing `prelude/prelude`
  alone, and defines `Route` (one constructor `route-of (first S) (rest (List S))`),
  `RouteNext` (arms `rn-last (step S)` and `rn-step (step S) (onward (Route S))`)
  and `route-next`, its only eliminator. Phase 147 (`tools/test/route.sh`, a
  native judge `prog/gate-route.chiral`) is green on rows R1 to R7, and each of
  the six mutants M1 to M6 reads its pinned red set.
- **Chosen shape:** Shape B, a served route of at least one step with refusal
  `none` of `(Maybe (Route S))` (design §5, `docs/arcs/parts/shrednet-SN42.md:272-278`;
  decisions 1 to 5 and 14 at `:282-297`).
- **Non-goals:** no compiler change and no promotion. The module enters no
  compiler closure until `lowering-and-emit/LE69` re-points E70. No combinator,
  length, table, index or router type (decision 5, decision 6). No re-point of
  E70 (`LE69`), of prapanca's chatter (`orchestration-engine/OE19`), or of
  `SN18`'s router. No hiding of `route-of` from importers (`enforcement/N54`).
  No length bound (`shrednet/SN8`, `shrednet/SN10`).

## 2. What the code forces

Read 2026-11-19 at `3ace269a` and re-checked at `1a819f87`. Every module text
below was compiled by the promoted `bin/chirality-bin` in a scratch overlay and
its outputs measured (the probe sits in this run's scratchpad, not the tree).

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `lib/prelude/route.chiral`, new; `Maybe` and `List` at `lib/prelude/prelude.chiral:23-29` | `Route` generic in its step type, one def and its declare (design §6 size, `:352-354`) | a one-constructor, two-field data over a `(type 0)` parameter compiles; `route-next` recurses nowhere, so it takes `lib/prelude/maybe.chiral:11-21`'s typed `def` head and owes no `declare`. A walk over `route-of 1 [2, 3]` ran to exit 123, the digits in order | **constrains:** no `declare` (Step 1 spells the text) |
| the import-before-coordinate order, `lib/prelude/maybe.chiral:4`, `:9` | `(module prelude/route (cat A) (alt upper))` | the `import` precedes the `module` form, as in every `lib/prelude/` module but `prelude` itself | agrees |
| E70's leaf, `lib/lowering/tal/crossing-wraps.chiral:4-6`, `:20` | the module importable by the erase image | `prelude/prelude` alone imported; the compiler closure holds no `prelude/route` key today (the blob of `prog/compiler.prog` carries no `end-module "prelude/route"`) | agrees: no generation is owed, since the compiler's own sources do not change (`docs/definitions/working-discipline.md:23`, `:72`) |
| R4, design `:343-344` | `(route-of nil)` at `(Route I64)` refused at check | refused, stderr's last line `load: route-of wrong number of arguments (expected 2, actual 1)` (the arity sentence of `lib/typing/diag.chiral:553`, rendered by `lib/lowering/compile-front.chiral:522`) | agrees; the row pins that line whole |
| R5, design `:344-346`; `jg-nonexhaustive`, `lib/typing/kernel.chiral:1756`, `lib/typing/diag.chiral:487` | a follower omitting `none` refused at check | refused, `load: non-exhaustive case`; the same follower with a `none` arm compiles | **constrains:** R5 carries that twin, so a refusal for any other reason reads red. The refusal is the kernel's; its own witness is Phase 13 (`tools/test/diag.sh:175`) |
| R6, design `:346`; `tot-gate`, `lib/typing/totality-check.chiral:152-153`, called at `lib/lowering/compile-front.chiral:524` | the module compiles under a `(total)` profile | a `(total)` profile demands every def in the blob, not only the module's: `prelude/prelude` passes, and importing `prelude/list` beside it fails on `ms-sort-n` (measured, M6) | **constrains:** R6's fixture imports `prelude/prelude` and `prelude/route` alone, and R6 then also reads decision 4's one import from the totality side |
| R7, design `:346-347`; Phase 8, `tools/test/run-tests.sh:18`, `:478` (HEAD) | the module's datasheet crossing set read empty | no datasheet reader runs: Phase 8 is unported. The `(cat A)` fence `cat-fenced` (`lib/module/loader.chiral:298-303`) refuses a cat-A module reaching a crossing when its coordinate closes (`:324-331`), so every fixture compile passes through it | **constrains:** R7 reads the module's source (one `import`, the coordinate, no `extern` or `porttype` head); the empty crossing set is the fence's verdict on every compile R1 to R6 make |
| R2, design `:340-341` | `route-next (route-of a (cons b nil))` is `rn-step a (route-of b nil)` | a fixture can case `route-of` open today (`lib/module/loader.chiral:198-206`, GAP-28), and loses that at `enforcement/N54` | **constrains:** every fixture builds with `route-of` and reads with `route-next` only; R2 reads the onward route by a second `route-next`, `rn-last b`, which is `route-of b nil` by R1's arm |
| M3, design `:350` | `route-next` reversing the rest | the module imports no `reverse` (decision 4 keeps `prelude/list` out) | **constrains:** M3 swaps the onward route's first two steps, which on R3's three-step route is the reversal |
| M4, design `:350-351` | the constructor taking the step list alone, B0's shape | a one-needle edit leaves `route-next`'s branch binding two names, so the module itself fails to load | **constrains:** M4 is five single-line edits that together make the module B0's (`rn-end` added, `route-next` over the list); each needle is indented, so no line-anchored census under `tools/` sees a second `(data Route` |
| `E342`'s name check, `docs/elements/specs/E342-shrednet-name-check-every-name-SPEC.md:18-24`, Step 5 subjects `:207-210`; `docs/arcs/parts/shrednet-SN41.md:268` (Q5) | the six names listed in `E342`'s outside file by this SPEC (decision 14) | `E342`'s subject root is `lib/protocol/shrednet/` alone, so it does **not** cover `lib/prelude/`; the module's names are subjects only through `tools/test/census/name-outside.chiral`. `E342` is unbuilt (ledger `design`, `docs/elements/ledger.md:595`; neither the outside module nor `tools/test/name-check.sh` exists) | **constrains:** Step 5 lists the six there when `E342` has landed; the order below |
| the six names against `E342`'s three rules (`:18-24`; reserved lists at `:149-162`; split rule `:216-219`) | exact-free, no reserved component, no reserved bare word (design `:297`) | re-grepped at `1a819f87` over tracked and untracked `lib/`, `prog/` and `tools/test/`: no definition site of `Route`, `route-of`, `RouteNext`, `rn-last`, `rn-step` or `route-next`; three comment hits only (`prog/prapanca/core/match.chiral:2`, `prog/scriba/chat.chiral:57`, `prog/scriba/command-loop.chiral:1906`). Components `route`, `of`, `next`, `rn`, `last`, `step`: none is a component word (`seal*`, `port*`, `host*`, `pointer*`, `ceremon*`, `emit*`); no whole name is a bare word. Fields are no subject (`:126-127`) | agrees: the names pass |
| fixture and judge names; `tools/test/arity.sh:39-44` | none named | three censuses grep `lib prog tools` for `^\((def\|data\|declare) <name>` | **constrains:** fixture names take `rtf-`, judge names `grt-`; both prefixes have no definition site today |
| the bounds census, `records/bounds-census.md:3-6` (Phase 116) | none | every `str-sub` and `bslice` call in `lib/` and `prog/` carries a verdict | **constrains:** the module and the judge add no `str-sub` or `bslice`; the judge reads through `prelude/string`'s `str-split`, `str-trim`, `str-starts-with`, `str-contains` |
| the registration witness, `prog/gate-registration.chiral:31-38` (G7, G8) | none | every judge named by a `judge_build` call on a run-set line, each line naming its basename that call or the assignment it reads | **constrains:** `route.sh` names the judge on one `JUDGE=` assignment its `judge_build` reads (precedent `tools/test/user-refusal.sh:40`) |
| `tools/test/run-tests.sh` | one phase line | the working copy carries another lane's uncommitted hunks (2 insertions, 3 deletions at `1a819f87`); the last dispatch line at HEAD is `run_phase 68` (`entry-type.sh`, HEAD `:436`) | **constrains:** the patch is cut against the index's copy, as `E342`'s SPEC places its line (`:59`) |
| the phase number | none | `run_phase` lines and SPEC claims run to 146 (`E345` 144 and 145, `E348` 146). `Phase 147` and `run_phase 147` occur nowhere under `docs/`, `records/`, `tools/` or `.planning/`, tracked or untracked, at `3ace269a` and at `1a819f87` | **constrains:** Phase 147, re-grepped before the line lands |

- **Constraints carried into §3:** the module text of Step 1, with no
  `declare`; R2 read through `route-next`; R5's twin; R6's fixture over two
  imports; R7 over the source with the fence carrying the crossing set; M3 as a
  swap; M4 as five edits; `rtf-` and `grt-`; no `str-sub` or `bslice`; the
  `JUDGE=` line; the index-cut phase commit; Phase 147.
- **Refusals:** none. Every target admits Shape B.

**Prior art.** The design's fork, one route type across one-step and
many-step routers, refusal as absence, a hop reading only its own layer, leans
on `FD-53` (`records/findings.md:1323`) for the last, and holds RFC 791 §3.1,
RFC 8402, RFC 5095 and Elm's URL parser as owed research (design `:158-169`).
Re-checked: `grep -n -i` over `records/findings.md` for `rfc 791`, `rfc 8402`,
`rfc 5095`, `url parser`, `source rout` matches nothing, and `.planning/sources/`
holds no pin for any of them (its Elm pins are elm-ui's, `ELMUI*`). That row
stays owed (§5). This SPEC's own fork, gating a pure generic module by a
printing fixture and refusal fixtures under a native judge, follows the tree's
precedents: `E220`'s fixture and module mutants (`prog/gate-shamir.chiral:1-48`,
`tools/test/shamir.sh`) and `E271`'s refused samples compiled as children
(`prog/gate-refine-empty.chiral:1-35`). No outside source bears on it.

## 3. Change plan (ordered, commit-sized)

### Step 0: the base check

- **Target:** none written.
- **Change:** at the build's HEAD, re-run §2's name grep (zero definition sites
  of the six names in `lib/`, `prog/`, `tools/test/`), confirm
  `lib/prelude/route.chiral` and `tools/test/samples/e350/` are absent, and
  re-grep `Phase 147` / `run_phase 147`. Any hit stops the run and returns to
  the session.
- **Size:** none.

### Step 1: the module

- **Target:** `lib/prelude/route.chiral`, new.
- **Change:** this text, a header comment above it naming this SPEC and the
  design, stating the refusal as `none` of `(Maybe (Route S))`, `route-next` as
  the sole eliminator, and the `enforcement/N54` limit. The comment spells no
  needle of §4's mutant table and no `(import`, `(extern` or `(porttype`.

  ```
  (import "prelude/prelude")

  (module prelude/route (cat A) (alt upper))

  (data Route ((S (type 0)))
    (route-of (first S) (rest (List S))))

  (data RouteNext ((S (type 0)))
    (rn-last (step S))
    (rn-step (step S) (onward (Route S))))

  (def route-next (-> (0 S (type 0)) (Route S) (RouteNext S))
    (lam (S r)
      (case r
        ((route-of a rs)
          (case rs
            (nil (rn-last a))
            ((cons b more) (rn-step a (route-of b more))))))))
  ```

  Before and after: `chirality_blob_file lib:prog prog/compiler.prog` carries
  no `end-module "prelude/route"`, so the compiler closure is unchanged and no
  generation is built.
- **Size:** S, about 30 lines.

### Step 2: the fixtures

- **Target:** `tools/test/samples/e350/`, new, five modules. Under a
  subdirectory on `E240`'s and `E199`'s precedent, so Phase 7 does not sweep
  them; the phase builds them itself.
- **Change:**
  - `walk.chiral` imports `prelude/prelude`, `ports/ports`, `prelude/route`;
    asserts nothing and exits 0. Its `compile-main` prints six lines through
    `put`: `r1 ` and the answer of `route-next` on `route-of 7 nil`
    (`last 7`); `r2 ` and the answer on `route-of 7 (cons 8 nil)`, a step
    followed by ` then ` and the answer on its onward route
    (`step 7 then last 8`); one `r3 step <n>` or `r3 last <n>` line per
    `route-next` while walking `route-of 1 (cons 2 (cons 3 nil))` to its
    `rn-last`; and `end`. Helpers `rtf-line`, `rtf-cat3`, `rtf-next`,
    `rtf-two`, `rtf-walk` (`rtf-walk` recursive, declared at `=>`).
  - `r4_empty.chiral`: `(def rtf-empty (Route I64) (route-of nil))`.
  - `r5_drop.chiral`: `rtf-router` at `(-> I64 (Maybe (Route I64)))` answering
    `(some (route-of k nil))`, and `rtf-follow` at `(-> I64 I64)` casing it with
    a `some` arm alone.
  - `r5_whole.chiral`: the same two defs, `rtf-follow` with a `none` arm too.
  - `r6_total.chiral`: imports `prelude/prelude` and `prelude/route` alone,
    `(target rtf-svc (require run (-> I64 I64)))` and
    `(profile rtf-p (ports) (target rtf-svc) (total))`.

  The four that are not `walk` define no `compile-main`; the front end appends
  `(def compile-main (=> I64 I64) (lam (n) 0))` to each blob, `E271`'s form
  (`tools/test/refine-empty.sh`, its `row`).
- **Size:** S, about 70 lines.

### Step 3: the judge

- **Target:** `prog/gate-route.chiral`, new.
- **Change:** a raw entry module, entry `gate-route-main`, importing
  `prelude/prelude`, `prelude/list`, `prelude/string`, `ports/ports`,
  `runtime/proc`, `evidence/expect`, `evidence/gate-judge`; it imports neither
  `prelude/route` nor any `typing/` module, and holds no `extern`, `porttype`,
  `str-sub` or `bslice`. Names prefixed `grt-`. Its header lists its inputs,
  rows and mutants as `prog/gate-refine-empty.chiral:1-35` does. Inputs on
  stdin: `cc <path>`; `scratch <dir>`; `set base <dir>`; `mut <M> <dir>` per
  mutant; `mode full`. A set directory holds `walk.blob`, `r4.blob`,
  `r5d.blob`, `r5w.blob`, `r6.blob` and `route.chiral`, the module source that
  set was resolved over. Each blob compiles as a child,
  `/bin/sh -c '"$0" <"$1" >"$2" && chmod +x "$2"' <cc> <blob> <elf>`, through
  `gj-run-argv` (the child shape of `prog/gate-refine-empty.chiral:23-25`);
  the walk ELF then runs as a child. Rows over one set:
  - **R1** `walk` compiles (exit 0, ELF non-empty), runs to exit 0 with
    stderr empty, and its first stdout line is `r1 last 7`.
  - **R2** its second line is `r2 step 7 then last 8`.
  - **R3** its stdout is exactly six lines, the third to sixth
    `r3 step 1`, `r3 step 2`, `r3 last 3`, `end`.
  - **R4** `r4` is refused: exit non-zero, no non-empty ELF, the last
    non-empty stderr line exactly
    `load: route-of wrong number of arguments (expected 2, actual 1)`.
  - **R5** `r5d` is refused with the last line exactly
    `load: non-exhaustive case`, and `r5w` compiles to a non-empty ELF.
  - **R6** `r6` compiles to a non-empty ELF; on red the compiler's last line
    is printed (a `profile (total): def <name> not proven total` sentence).
  - **R7** over `route.chiral`'s non-comment lines (a line whose first
    non-blank byte is `;` is skipped): exactly one holds `(import "`, and it
    trims to `(import "prelude/prelude")`; exactly one trims to
    `(module prelude/route (cat A) (alt upper))`; none starts, trimmed, with
    `(extern ` or `(porttype `.

  The base set must read R1 to R7 all ok. Under `mode full`, each `mut` set is
  first checked to hold a `route.chiral` different from the base set's (equal
  reads that mutant red as unapplied), then judged by the same row functions,
  and its whole red set compared with §4's table. The judge prints one line per
  row and per mutant and exits 0 only when every row is ok and every red set
  matches.
- **Size:** M, about 170 lines.

### Step 4: the front end

- **Target:** `tools/test/route.sh`, new.
- **Change:** the header and body of `tools/test/shamir.sh` and
  `tools/test/refine-empty.sh`: it judges nothing. `CC` from
  `CHIRALITY_COMPILE`, else `bin/chirality-bin`; `judge.sh` sourced;
  `JUDGE="$REPO/prog/gate-route.chiral"` on one line. A `set` helper resolves
  the five fixtures with `chirality_blob_file "<lib>:$REPO/prog"` into a set
  directory, appends the `compile-main` line to the four that lack one, and
  copies the module source it resolved over. The base set resolves over
  `$REPO/lib`. A `mutant LABEL NEEDLE REPL [NEEDLE REPL ...]` helper copies
  `lib/` to a scratch directory (refusing a symlink), applies each pair to
  `prelude/route.chiral` with `shamir.sh`'s `edit` (refused unless the needle
  matches once and the file changed; a refused edit hands in the base source
  so the judge reads that mutant red), and resolves its set. §4's six mutants
  are its calls. The judge is built with `judge_build "$JUDGE" gate-route-main`
  and run last, its lines on stdin under `ulimit -s unlimited`. No `timeout`
  and no stderr file: every deadline is the judge's (`records/author-calls.md:546`,
  `:547`).
- **Size:** M, about 100 lines.

### Step 5: the outside names

- **Target:** `tools/test/census/name-outside.chiral`, `name-outside-entries`
  (`E342`'s Step 3, `docs/elements/specs/E342-shrednet-name-check-every-name-SPEC.md:162-166`).
- **Change:** append six entries, each row `shrednet/SN42`, mark `""`:
  `Route`, `route-of`, `RouteNext`, `rn-last`, `rn-step`, `route-next`
  (decision 14, design `:297`). Phase 139 then reads its live row with these
  as subjects and no finding (§2 measured them free).
- **Order:** this element owes no build order against `E342` (design §6,
  `:330-333`). If `E342` has landed, this step lands here and Phase 139 is run
  once beside Phase 147. If it has not, Steps 0 to 4 and 6 land, this step
  stays open, and the session hands the six entries to `E342`'s build (§5).
- **Size:** S, six lines.

### Step 6: the phase line

- **Target:** `tools/test/run-tests.sh`.
- **Change:** `run_phase 147 "the route primitive: one value, at least one step, refusal none (E350)" route.sh`
  after `run_phase 68` (`entry-type.sh`), found by name. The patch is cut
  against the index's copy (`git show :tools/test/run-tests.sh`) and staged by
  `git apply --cached`, the line also added to the working copy, so no other
  lane's hunk enters it. A commit with no pathspec takes the whole index, so it
  runs only when `git diff --cached --name-only` lists this step's paths alone;
  otherwise through a scratch index, `E342`'s procedure (§2 row `:59`).
- **Size:** S, one line.

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]]: build-new, test, promote, generations from the same
> blob until two consecutive agree, a non-empty check before every `cmp`, a stop
> at `C4`. A comment-only edit counts. Steps 1 and 3 add leaves outside the
> compiler closure, which Step 1's closure check confirms: the promoted binary
> compiles them, and nothing is promoted.

## 4. Conformance gate

- **Baseline:** no route type exists and no phase reads one; Phase 147 is
  absent.
- **Expected:** Phase 147 prints R1 to R7 ok on the base set and each mutant's
  red set as pinned. The red sets below were measured by this run's probe over
  the Step 1 text and Step 2 fixtures at `1a819f87`:

  | mutant | edit to `lib/prelude/route.chiral` (needle, then replacement) | breaks | red set |
  |---|---|---|---|
  | M1 | `(rn-step a (route-of b more))` → `(rn-step a (route-of a more))` | the onward route drops its head | R2, R3 |
  | M2 | `((cons b more) (rn-step a (route-of b more)))` → `((cons b more) (rn-last a))` | `rn-last` at every route | R2, R3 |
  | M3 | `((cons b more) (rn-step a (route-of b more)))` → `((cons b more) (case more (nil (rn-step a (route-of b nil))) ((cons c tail) (rn-step a (route-of c (cons b tail))))))` | order: the onward's first two steps swapped | R3 |
  | M4 | five edits: `  (route-of (first S) (rest (List S))))` → `  (route-of (rest (List S))))`; `  (rn-last (step S))` → `  (rn-end) (rn-last (step S))`; `((route-of a rs)` → `((route-of rs)`; `(nil (rn-last a))` → `(nil (rn-end))`; `((cons b more) (rn-step a (route-of b more)))` → `((cons a more) (case more (nil (rn-last a)) ((cons b tail) (rn-step a (route-of more)))))` | B0's shape: an empty route constructs | R1, R2, R3, R4, R5 |
  | M5 | `(rn-step a (route-of b more))` → `(route-next S (route-of b more))` | `route-next` recurses, and is no longer total | R2, R3, R6 |
  | M6 | `(import "prelude/prelude")` → that line, a newline, `(import "prelude/list")` | a second import | R6, R7 |

  Measured outputs: M1 prints `r2 step 7 then last 7` and walks 1, 1, 1; M2
  prints `r2 last 7` and `r3 last 1`; M3 walks 1, 3, 2; M5 prints `r2 last 8`
  and `r3 last 3`, and R6's compile stops on `def route-next not proven total`;
  M4's walk fails `non-exhaustive case`, its R4 fixture compiles, its R5 pair
  fails on arity (`expected 1, actual 2`); M6's R6 stops on `ms-sort-n`.
- **Named phase:** Phase 147, `tools/test/route.sh`, judge
  `prog/gate-route.chiral`.
- **Mutant:** M1 to M6 above, each run by the phase on every run. Every row is
  red under at least one: R1 under M4 only, where the walk fixture no longer
  builds; R4 and R5 under M4, whose refusals are the kernel's, each also
  witnessed with its own mutants by the kernel's phases (Phase 24 for arity,
  `tools/test/arity.sh:263-271`; Phase 13 for coverage,
  `tools/test/diag.sh:175`).
- **Done when:** `tools/test/run-tests.sh` prints Phase 147 green with R1 to
  R7 ok and M1 to M6 each at its pinned red set, and, if `E342` has landed,
  Phase 139 green with the six names among its subjects.

## 5. Residue and links

- **Deliberately unbuilt:** E70's re-point, `lowering-and-emit/LE69`; the
  chatter's, `orchestration-engine/OE19`; `SN18`'s router over
  `(Route Hop)`, `shrednet/SN18`; a hop's view, `shrednet/SN12`, and its sealed
  onward slot, `shrednet/SN31`; the length bound, `shrednet/SN8` and
  `shrednet/SN10`; `route-of` kept in its module, `enforcement/N54`; a
  router's own totality, `checker-core/CK22`; a datasheet reader for R7's
  crossing set, Phase 8's port (`tools/test/run-tests.sh:478`, HEAD).
- **For the session, from this run:**
  1. If `E350` lands before `E342`, Step 5's six entries go to `E342`'s build,
     whose SPEC seeds twelve (`E342` SPEC `:162-166`); one queue line carries
     them.
  2. The ledger row (`docs/elements/ledger.md:603`) reads "four run mutants"
     and "its import and crossing census"; this SPEC runs six mutants, and the
     crossing half is the cat-A fence (§2). The row is restated at implement.
  3. `docs/banks/render.md:37` counts `9 of 9` modules under `lib/prelude/`
     carrying a coordinate; this element makes it ten. A `doc-audit` of that
     bank, beside the design's residue 2 for [[banks/wire]]
     (`docs/banks/wire.md:96-99`).
  4. The design's residue (`docs/arcs/parts/shrednet-SN42.md:369-406`) stands
     unchanged: the re-spelled roster rows, the vocabulary entry under
     `shrednet/SN38`, the register line for route amplification, the
     `plan-run` tie loss in the orchestration lane, and the arc's home for
     its route model.
- **Owed research:** one `research` row pinning RFC 791 §3.1, RFC 8402,
  RFC 5095 and Elm's URL parser (design residue 4), still unpinned.
- **Follow-on:** implement this SPEC; then `lowering-and-emit/LE69`,
  `orchestration-engine/OE19` and `shrednet/SN18`, each through its own design.
- **Related:** [[arcs/parts/shrednet-SN42]], [[arcs/shrednet-arc]],
  [[arcs/errors-as-values-arc]], [[banks/wire]], [[banks/render]], `E11`,
  `E70`, `E161`, `E199`, `E208`, `E220`, `E271`, `E342`, `shrednet/SN41`,
  `enforcement/N54`, [[working-discipline]].
