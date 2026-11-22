---
row: lowering-and-emit/LE70
arc: lowering-and-emit
title: a refusal profile for `SkReason`, the lowering's skip reasons, each arm and site declared with the gate that owes it, so `E210`'s census reads the lowering's refusals as it reads the kernel's
kind: law
origin: new
req: 1
status: draft
updated: 2026-11-22
---

# lowering-and-emit/LE70: a refusal profile for `SkReason`

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

Measured 2026-11-19 on the working tree at `HEAD` `87b96315`, compiler
`bin/chirality-bin` sha256 `5e834762ff5386ae…`. The working tree's uncommitted
files belong to other lanes; none under `lib/` is modified, and the uncommitted
Phase 46 (`tools/test/peel-index.sh`, `prog/gate-peel-index.chiral`) is not
cited. Four compiles of Phase 57 fixtures ran through `bin/chirality compile`,
contained, outputs in the session scratchpad's `le70/`. `E210`'s walk is unbuilt,
so the site count in §2 is a reading of its rules against the source, re-taken
by the build's first step.

## 1. The obligation

- **The row:** every refusal the lowering records as a `SkReason` is a census
  site under a profile of its own: each site bound to a dispatched fixture whose
  whole refusal line is pinned, or carried as a residue entry with a reason and
  the row that owes its gate. A new arm or site with neither blocks Phase 161.
- **Serves:** requirement 1 of [[arcs/lowering-and-emit-arc]], "Every root that
  verifies an element of this arc is dispatched by a phase". The profile is the
  instrument that states, per skip site, which dispatched root verifies it.
- **Goal:** [[goals/self-hosting]], condition 4, through the arc's requirement 1.
- **Hand-off:** `E210`'s SPEC names this row owner of the `SkReason` profile
  (`docs/elements/specs/E210-gate-census-SPEC.md:83-84`, `:593-595`), and
  `E361`'s owner map gives this row the `lowering.skip-diag` prefix
  (`docs/elements/specs/E361-refusal-sums-SPEC.md:79`).

## 2. What the tree holds

- **Bank:** [[banks/verification]] holds the census shards; the gate shape is
  [[decisions/decision-census-gates]]. No bank names `SkReason` as a concept; the
  sum is one module and its consumers, measured below. Prior art is in
  `records/findings.md` FD-24 (`:296`) and FD-28 (`:417`), read for this run.

**The sum and its renderers.**

| what exists | where | rung | reached by |
|---|---|---|---|
| `SkReason`, four arms: `sk-extern (op)`, `sk-callee (name)`, `sk-defunc (name why)`, `sk-peel (name why)`; `SkRec` pairs a def name with one | `lib/lowering/skip-diag.chiral:15-16` | IMPLEMENTED | `compile-back.chiral:21`, `compile-front.chiral:25`, `upper/closconv.chiral:26`, `typing/diag.chiral:57` |
| the comment naming `sk-defunc`'s two `why`s, "no declared type" and "family arity disagrees with the global's" | `skip-diag.chiral:11-14` | stale | no live site builds either string (grep over `lib/`); the live whys are below |
| per-arm text: `leaf-label` writes `<name>: extern does not lower: <op>`; `defunc-lines` writes `defunctionalization refused: <name>: <why>` and `<name> does not lower: <why>`; `join-arrows` joins a `sk-callee` chain with ` <- `; `skwhy-tag` answers four literal tags no refusal line prints | `skip-diag.chiral:92-94`, `:44-57`, `:117-124`, `:28-29` | IMPLEMENTED | `format-blame` `:127-130`, `format-causes` `:70-74` |
| the chain walk: `blame-chain` reads each record's arm through `skwhy-tag`; `sk-extern` is a leaf rendered by `leaf-label`, `sk-peel` a leaf rendered as its def name alone, and `sk-callee` and `sk-defunc` both walk on to the record's `skwhy-name` | `skip-diag.chiral:98-114` | IMPLEMENTED | `format-blame` `:129` |

**The construction sites**, every list headed by a `SkReason` arm in an
expression position, grep over `lib/` and `prog/`:

| site | arm | context, the premise | what fills the field | reached |
|---|---|---|---|---|
| `lib/lowering/compile-front.chiral:368` | `sk-peel` | `peel-def` answers `none` | `peel-why`'s text, `:345-357` | yes |
| `lib/lowering/compile-back.chiral:195` | `sk-extern` | erase refuses (`xf-err`) and `first-nonlowering-op` finds an op | the op | yes |
| `lib/lowering/compile-back.chiral:215` | `sk-callee` | `first-missing` finds a callee absent from the pool | the callee | yes |
| `lib/lowering/compile-back.chiral:274` | `sk-extern` | `compile-fn` answers `le-skip` | `compile-fn`'s sentence, relayed | yes |
| `lib/lowering/upper/closconv-driver.chiral:208` | `sk-defunc` | `u-site-why` answers `some` at a `cs-g` site | `"lambda chain shorter than its type"` (`:192`) or the previous round's measured text from `ex` (`:193`, `ex-site` `:188-189`) | yes |
| `lib/lowering/upper/closconv.chiral:653` | `sk-defunc` | `key-in?` false (`:650`) inside `st-pois-defunc` (`:647`) | its `why` parameter | **no**: `st-pois-defunc` has no caller; the one hit is a comment at `:579` |

Six sites, four arms, four modules. No premise is a boolean `and`/`or` tree, so
`E210`'s n+1 rule adds nothing, and no site sits outside a choice, so none is a
maker (`E210-gate-census-SPEC.md:240-241`). Two arms hold two sites each:
`sk-extern` and `sk-defunc`.

**The egress.** Two paths print a lowering refusal, both to stderr through
`trace` (`prog/compiler.prog:20`):

- `bridge-sig`'s `fr-err`, literal first: `"the entry def does not lower: "`
  then the name and `format-causes` (`compile-front.chiral:489`). Only `sk-peel`
  reaches it: the list is `peel-recs`, `peel-globals`' records alone (`:487`),
  though `format-causes` would render `sk-defunc` too.
- `ca-round`'s `ca-err`, the emit symptom first:
  `(str-cat m (str-cat " | " (str-cat (format-blame entry skips) (format-causes skips))))`
  (`lib/lowering/compile-all.chiral:64`). All four arms render here.

A third renderer prints nothing: `dg-chain-msg` (`lib/typing/diag.chiral:462`)
and `r-skipped`'s doc arm (`:734`) render a chain, but no module outside
`diag.chiral` constructs `r-skipped` (grep over `lib/` and `prog/`).

**The lines, measured.** Four Phase 57 fixtures (dispatched at
`tools/test/run-tests.sh:412` at `HEAD`), compiled 2026-11-19, each exit 1:

| fixture | stderr, whole | arms in it |
|---|---|---|
| `e256_dispatch_args` | `no emitted label for entry compile-main \| skip chain for compile-main: compile-main: extern does not lower: reference stays upper: use41 \| defunctionalization refused: use41: its arm does not lower: higher-order application` | `sk-extern` `:274`, `sk-defunc` `:208` |
| `e256_above_max` | `no emitted label for entry compile-main \| skip chain for compile-main: compile-main <- ground: extern does not lower: higher-order application` | `sk-callee` `:215`, `sk-extern` `:274` |
| `e256_erased_arg` | `no emitted label for entry compile-main \| skip chain for compile-main: compile-main: extern does not lower: call target not lowered: usep \| usep does not lower: body: I64` | `sk-extern` `:274`, `sk-peel` `:368` |
| `e256_chain_blame` | `no emitted label for entry compile-main \| skip chain for compile-main: compile-main: extern does not lower: reference stays upper: hh \| defunctionalization refused: hh: its arm calls mid <- sh: extern does not lower: body is not a lambda chain` | `sk-extern` `:274`, `sk-defunc` `:208`, with a chain relayed inside the `why` |

Three facts the lines show. One line carries several records, so a lowering
refusal is a chain, where a kernel refusal carries one `Judg`. Every chain here
leafs on the `:274` site, which prints `extern does not lower:` over a sentence
that names no extern: PRB-81 (`records/lenses/problems.md:1140`), owned by
`E184` R2. The `:195` site appears in none of them.

**What pins them today.** Phase 57's judge pins substrings of these lines:
R16, R18, R19 and R28 (`prog/gate-closure-dispatch.chiral:188`, `:192`,
`:194`, `:208`). Phase 27 pins a symptom substring and a cause marker
(`tools/test/defunc-blame.sh:145-148`). No dispatched gate read here pins a
lowering refusal line whole, which is what `E210`'s `GcFix` compares
(`E210-gate-census-SPEC.md:282-285`).

**The census it joins.**

| what exists | where | rung | reached by |
|---|---|---|---|
| `E210`, the gate derivation: `GcProfile (name vocab sum container inner relays egress judg-renderer dispatch-renderer modules positives)`, the walk, the obligations, the templates, the index and residue | `docs/elements/specs/E210-gate-census-SPEC.md:216-296` | DESIGNED (SPEC audited, unbuilt; `lib/evidence/gate-census.chiral` absent) | nothing yet |
| the record's fit: arm sets from `sum` and `inner` (`:228-230`), a missing `data` form a finding; templates read from one `case` per `inner` arm in `judg-renderer` (`:266-269`); the egress prefix the literal first argument of `str-cat` (`:273-274`); a fixture's line confirmed whole after the prefix (`:280-281`) | same | DESIGNED | the kernel profile, step 3 (`:441-457`) |
| the kernel profile's residue convention: `rk-e` derives an unfixtured negative's owner from `rk-owners`, arm to row; `rk-eo` names an owner for every other key | `E210-gate-census-SPEC.md:104`, `:447-451` | DESIGNED | step 3 |
| `E361`: `sum.lowering.skip-diag.SkReason` as an `rs-e` line owned by this row in `tools/test/census/refusal-sums.chiral`; profiled keys read as `sum.<vocab>.<sum>` and `sum.<vocab>.<inner>`; a key profiled and listed reads stale | `docs/elements/specs/E361-refusal-sums-SPEC.md:77-79`; `enforcement-N90.md:66-68`, `:130` | DESIGNED (SPEC audited, unbuilt) | nothing yet |
| `N48`'s ruling that a lowering pass gets a profile like the kernel | `docs/arcs/parts/enforcement-N48.md:247` (Q2), `:135-136`, `:308` | settled | `E210` |
| G2, the positive set, defined over the judgment's `infer` and `check` arms and the loader's forms | `enforcement-N48.md:209-210` | settled | `E210` |
| `E184`'s retype of the sum: `SkReason` two-level over `SkRoot` (`skr-body`, `skr-extern`, `skr-erase`, `skr-defunc`, `skr-peel`) and `sk-cascade` | `docs/elements/specs/E184-def-fate-sum-SPEC.md:315-337`; row `enforcement/N1` `open` (`docs/arcs/enforcement-arc.md:555`) | DESIGNED, SPEC `draft` 2026-09-11, read against three arms (`:82`) | nothing |

**The rows each arm's work belongs to.**

| arm, site | the work | row |
|---|---|---|
| `sk-extern` `:195` | erase's refusal reaches the user with erase's own op | `lowering-and-emit/LE43` (`E303`), `docs/arcs/parts/lowering-and-emit-LE43.md:53` |
| `sk-extern` `:274` | a body-compile refusal typed and tagged as itself | `enforcement/N1` (`E184` R2, PRB-81); `LE43.md:58` assigns it the same way |
| `sk-callee` `:215` | the cascade record and its chain | `lowering-and-emit/LE7` (`E97`), whose cell asks for one blame chain asserted (`docs/arcs/lowering-and-emit-arc.md:284`) |
| `sk-defunc` `:208` | the closure sum's refusal stated | `enforcement/N4` (`E187`, `docs/arcs/enforcement-arc.md:558`), the site moved by `E256` |
| `sk-defunc` `:653` | a dead def | no row |
| `sk-peel` `:368` | the peel names why | `lowering-and-emit/LE34` (`E243`, `docs/arcs/lowering-and-emit-arc.md:311`) |

**Prior art.** rustc's tidy check enumerates every error code and demands a UI
test for each, with the untested ones in a named exemption constant, which is
this census's residue (FD-28 §6, `records/findings.md:431`, RUSTTIDYEC:11,
:35-36). Go's rule keys a code to emission sites: two errors are one code only if
a refactoring could emit them from one place (FD-24 §2, `records/findings.md:302`,
GOERRCODES:17-21). `sk-extern`'s two sites fail that test, which is PRB-81
restated as a site count. Queries run over `records/findings.md`: `tidy`,
`error_codes`, `diagnostic code`, `FileCheck`, `clang.*verify`; the two rows
above matched. GHC's testsuite test that lists diagnostic codes no test emits is
unpinned and returned as owed research (§5 item 11).

## 3. The delta

`E210` will census one profile, the kernel's, and holds `SkReason` as a declared
entry owned here. Missing, once §2 is subtracted:

1. **The record cannot hold this sum.** `GcProfile` requires a container and an
   inner sum; `SkReason` is flat. Its one egress is read as a literal prefix;
   the lowering has two egresses, and the one every arm reaches puts the emit
   symptom first (`compile-all.chiral:64`). Its templates come from one `case`
   per inner arm; `SkReason`'s text comes from three defs, by arm. Its confirm
   reads one arm per line; a lowering line holds a chain.
2. **No profile module.** Nothing declares the four modules, the six sites'
   owners, an index binding the Phase 57 fixtures by their whole lines, or the
   residue: the `:195` site unfixtured, the `:653` site unreachable, two
   two-site arms owing attribution.
3. **The `sum.` entry stays.** `E361`'s `rs-e` line for `SkReason` reads stale
   the moment a profile names the sum, and leaves in the same commit.

**Verdict:** a real delta. The six sites and every renderer exist; four of six
sites already have a dispatched fixture whose line carries their arm.

## 4. The shapes

### Shape A: the record as specced, `SkReason` as both sum and inner
- **Form:** a profile module on `E210`'s record unchanged: `sum` and `inner`
  both `SkReason`, `skwhy-tag` as the renderer, `bridge-sig` as the egress.
- **Costs:** one data module, about 80 lines; no library edit.
- **Forbids:** nothing. Its L4 reads `skwhy-tag`'s four tags, which no refusal
  prints, and its egress misses `ca-round`, where all four arms surface. A gate
  over text the user never sees, and an index that cannot confirm a measured
  line.

### Shape B: the record generalized, today's sum profiled
- **Form:** two parts that constrain each other.
  - In `lib/evidence/gate-census.chiral`: the profile's shape a two-arm field,
    nested (container, inner) or flat; the egress a list, each egress's arm read
    as pieces by the reader `E210` already uses for `dispatch-renderer`'s arms
    (`E210-gate-census-SPEC.md:270-272`); per arm of a flat profile, the def and
    the ordinal of the `str-cat` tree it renders through, read as pieces and
    checked for collisions by the same product walk; a fit field, whole line
    (the kernel) or within the line after an egress frame (a chain). `E361`'s
    profiled-key read takes the flat shape as `sum.<vocab>.<sum>` alone.
  - `tools/test/census/refusal-skip.chiral`: profile `skip`, vocab
    `lowering/skip-diag`, sum `SkReason`, flat, no relays; the two egresses;
    renderers `leaf-label` for `sk-extern`, `defunc-lines`' two trees for
    `sk-defunc` and `sk-peel`, `join-arrows` for `sk-callee`; modules
    `lowering/compile-front`, `lowering/compile-back`,
    `lowering/upper/closconv`, `lowering/upper/closconv-driver`; positives
    none. Owners per arm, with the `:274` site's entries naming `enforcement/N1`
    through the explicit-owner form. The index binds surveyed fixtures by their
    whole lines; the residue holds every other key `gc-owe` returns.
- **Costs:** about 120 library lines and 3 to 5 mutants on `E210`'s fixture
  profile; the profile module; front-end `src` lines. Builds after `E361`,
  since both edit one library file.
- **Forbids:** a lowering refusal printed outside a declared egress; a new
  `SkReason` arm or site with no fixture and no owner; `E184`'s retype landing
  without the profile moving in its commit. Sub-causes carried as text
  (`compile-fn`'s sentences, `peel-why`, the relayed `why`) stay outside the
  census until a sum carries them.

### Shape C: retype first, then profile on the kernel's form
- **Form:** wait for `E184` step 5, whose `sk-root` container over `SkRoot` and
  `sk-cascade` mirror `Reason`, `r-judged` and `Judg`; then a profile on
  `E210`'s record with only the egress generalized.
- **Costs:** waits on `E184`, an L-sized compiler change whose SPEC is a
  2026-09-11 draft read against three arms and whose row is `open`; nothing
  gates the lowering's refusals in the meantime.
- **Forbids:** a profile before the retype, and therefore any census check on
  the retype as it lands.

### Shape D: `SkReason` as a second inner sum of the kernel profile
- **Form:** the kernel profile takes `r-skipped` as a second container with
  `SkReason` inner and the four lowering modules.
- **Costs:** the record grows a container list; the kernel's L-rows and its
  `52` arm count move.
- **Forbids:** separate ownership of the lowering's census; contradicts
  `enforcement-N48.md:199-202` (one profile per refusal sum) and Q2 at `:247`.
  `r-skipped` carries a list of records, so it is no single-arm container.

## 5. The call

- **Chosen:** Shape B. It is complete over the sum that exists: every site
  bound or owned, and each misfit stated as an entry under the row that repairs
  it. That is how `E210` builds the kernel profile over relays and unconfirmed
  arms (`E210-gate-census-SPEC.md:441-457`). Shape C's retype then lands as a
  census event, its new arms owed in the same commit, where under C it lands
  ungated. A and D fail on the measured lines.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Profile today's sum, or wait for `E184`'s retype? | RESOLVED: today's | `decision-census-gates.md:32-42`: an obligation is fixtured or an owned entry; the kernel profile is built that way over the relays and unconfirmed arms (`E210-gate-census-SPEC.md:441-457`) |
| 2 | Owner of the `:274` site, `sk-extern` relaying `compile-fn`'s sentence | RESOLVED: `enforcement/N1` | PRB-81 (`records/lenses/problems.md:1140`) assigns it to `E184` R2; `LE43.md:58` agrees |
| 3 | Owner of the `:195` site | RESOLVED: `lowering-and-emit/LE43` | `LE43.md:53`; unfixtured today, its fixture is `E303`'s |
| 4 | Owners of `sk-callee`, `sk-defunc` `:208`, `sk-peel` | RESOLVED: `LE7`, `enforcement/N4`, `LE34` | the elements that built each site (§2, last table) |
| 5 | The `:653` site, in a def with no caller | RESOLVED: a residue entry, reason "no caller since `E256` retired it", owner `enforcement/N4` until the deletion has a row | `closconv.chiral:579`, `:647`; the deletion is residue item 1 |
| 6 | `attr.sk-extern` and `attr.sk-defunc`, two-site arms with fixtures | RESOLVED: `enforcement/N1` and `enforcement/N4` | `E184` step 5 splits `sk-extern` into `skr-extern` and `skr-body`; the dead def's deletion leaves `sk-defunc` one site |
| 7 | Where the library generalization lands | RESOLVED: in this element, after `E361` | `E210-gate-census-SPEC.md:83-84`, `:593-595` hand the `SkReason` profile to this row; one writer per file serializes `E210`, `E361`, this |
| 8 | The positive set | RESOLVED: none, a named limit | G2 is defined over the judgment's arms (`enforcement-N48.md:209-210`); the lowering's analogue has no row, residue item 4 |
| 9 | Sub-causes carried as text | DEFERRED(`enforcement/N1`) | `E184` steps 3, 4 and 6 type them (`SkLow`, `DefWhy`, `PeelR`); `E361` then discovers each sum and owes it a profile or an entry |
| 10 | Confirming a chain line | RESOLVED: within the line, after the egress frame | `E210`'s `gc-confirm` fits one arm to the whole line after the prefix (`E210-gate-census-SPEC.md:280-281`); the four measured lines each carry two or three records (§2), so none fits it |
| 11 | GHC's diagnostic-code coverage test as prior art | RESOLVED: returned as owed research | unpinned, so no claim rests on it; one `research` run, beside `E210`'s owed clang `-verify` (`E210-gate-census-SPEC.md:607`) |

**NEEDS-AUTHOR:** none.

**The position.** This row writes a declared data module and a census reader's
generalization. It builds, formats, parses, frees, indexes and crosses nothing a
program supplies; the judge's read of a child's stderr is `E210`'s position,
swept under [[banks/attack-position]] Shard 3's gate log
(`E210-gate-census-SPEC.md:628`). No sweep is owed here.

## 6. The mint packet

- **Elements:** one. The library's flat shape, egress list and per-arm
  renderers exist only to read this sum, and the profile module cannot be
  written without them.
- **Band:** `UNASSIGNED`; the arc holds no reserved block
  ([[arcs/lowering-and-emit-arc]] frontmatter).
- **Catalog row:**
  `| E<NN> | **The lowering's refusal profile**: SkReason read by E210's census as the kernel's Reason is, through a flat profile shape, an egress list read as pieces and per-arm renderers confirmed within a chain line; tools/test/census/refusal-skip.chiral declares the four lowering modules, binds each skip site to a dispatched fixture by its whole line or carries it with a reason and the row that owes its gate, and takes E361's sum entry | law | FD-28 §6 (rustc tidy error-code coverage); FD-24 §2 (Go's per-site code rule) | published method, adapted | E210 and E361 hold SkReason as an unprofiled entry owned by lowering-and-emit/LE70; measured 2026-11-19, six sites over four arms, four with a dispatched Phase 57 fixture, none pinned whole | SH |`
- **Ledger row:**
  `| E<NN> | skip-profile | design | The lowering's refusal profile: GcProfile's flat shape, egress list and per-arm renderers in lib/evidence/gate-census.chiral; tools/test/census/refusal-skip.chiral over lowering/compile-front, compile-back, upper/closconv and upper/closconv-driver, index, owners and residue; E361's SkReason entry removed | lowering-and-emit/LE70, E210, E361 | SH |`
- **Size:** about 8 files and 350 lines. `lib/evidence/gate-census.chiral` about
  120 (the shape field, the egress list, the renderer read, the fit field,
  `E361`'s key read); `tools/test/census/refusal-skip.chiral` about 90 (six
  sites, four arms, an index of four to eight fixtures); `prog/gate-census.chiral`
  about 40 (the profile in the run, its L-rows, 3 to 5 mutants);
  `tools/test/refusal-census.sh` about 10; `tools/test/census/refusal-sums.chiral`
  one line removed; a flat fixture vocab under `tools/test/samples/e210/` about
  40; a `records/lowering-and-emit.md` row for the survey, written before the
  index binds (one record file per arc, `records/README.md:11-12`); `docs/definitions/status-ledger.md` one row. Basis: `E210`'s
  library and judge (`E210-gate-census-SPEC.md:313`, `:424-425`)
  scaled to six sites.
- **Blocking:** `E210` built through step 3, and `E361` built.
- **Related:** [[arcs/parts/enforcement-N48]]; [[arcs/parts/enforcement-N90]];
  [[decisions/decision-census-gates]]; `docs/elements/specs/E210-gate-census-SPEC.md`;
  `docs/elements/specs/E361-refusal-sums-SPEC.md`;
  `docs/elements/specs/E184-def-fate-sum-SPEC.md`; [[arcs/parts/lowering-and-emit-LE43]];
  `records/lenses/problems.md` PRB-81; `records/findings.md` FD-24, FD-28.

## Residue for the orchestrating session

1. `st-pois-defunc` (`lib/lowering/upper/closconv.chiral:647-653`) has no
   caller; its deletion has no row. It changes the binary, so it rides a
   lowering build. Until then the profile carries its site and `attr.sk-defunc`.
2. `E184`'s SPEC (draft, 2026-09-11) is stale against this sum: it reads three
   arms (`:82`) and its step 4 targets `st-pois-defunc`'s two literals, which no
   live site builds. A revisit trigger for `enforcement/N1`.
3. `skip-diag.chiral:11-14` names two `why`s the live code does not build; the
   live ones are at `closconv-driver.chiral:192-193`. A stale comment under
   `lowering-and-emit/LE7`.
4. The lowering's positive set, one lowered fixture per arm of `term->ncore` or
   `compile-fn`, has no row; a question for `enforcement/N48`'s or `N49`'s
   revisit.
5. `E361`'s SPEC reads profiled keys as `sum.<vocab>.<sum>` and
   `sum.<vocab>.<inner>` (`E361-refusal-sums-SPEC.md:77`); this element's flat
   shape changes that read, carried in this element's SPEC as a step.
6. `E184`, `E303`, `E315` and `lowering-and-emit/LE48` each change `SkReason`'s
   arms or sites; once this lands, each moves the profile in its own commit.
   Their SPECs' residue should say so.
7. `blame-chain` (`skip-diag.chiral:98-114`) walks a `sk-defunc` record as it
   walks a `sk-callee`, on to `skwhy-name`, which is the record's own def name
   (`closconv-driver.chiral:208`). A chain reaching a def whose first record
   in the list is its `sk-defunc` would re-find that record until `fuel` runs
   out, printing the name about a hundred times. A reading of the source, not
   measured; no measured line shows it. And a `sk-peel` leaf prints its name
   alone, so a confirm within the line cannot attribute that segment to an arm.
   Both belong to `lowering-and-emit/LE7`; the SPEC states how the chain
   template reads them.

## ⚑ Reopened, 2026-11-22

`records/lowering-and-emit.md` LE-32 reopens this row to `open` against the
author's direction of 2026-11-22: *"Make everything lower properly dont leave
it for more enforcement work."* §1's obligation read every skip as a refusal
that persists under an owning gate, and Q2, Q5's fallback, Q6 and Q9 put
lowering gaps on `enforcement/N1` and `enforcement/N4`. The re-run starts from
a skip as a lowering debt with the end state none: a ledger of skipped defs per
root and a ledger of skip sites, a new entry failing the build, a paid entry
left in failing as stale, every owner a `lowering-and-emit` row, and the sum
deleted once both are empty. `E367`'s SPEC §6 states that shape, what of
Shape B it keeps, and the order against `E210`, `E361` and `E375`. Shapes A to
D are re-weighed by the re-run; the element number stays `E367`.
