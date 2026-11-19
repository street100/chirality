---
element: E362
slug: lowerings-constant-envs-copy-only
title: **The lowering's constant envs copy only on a hit, and the singleton prune walks once**
design: arcs/parts/lowering-and-emit-LE67.md
status: audited
updated: 2026-11-19
---

# E362 SPEC: **The lowering's constant envs copy only on a hit, and the singleton prune walks once**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/lowering-and-emit-LE67.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Every `lib/` line below is read at HEAD `dea143ea`. The three target files are
unchanged since the DESIGN audit's HEAD `eb9e2ab1` (`git log eb9e2ab1..HEAD`
over them is empty), and `bin/chirality-bin` is sha256 `68a8914b…`, `E199`'s.

## 1. Deliverable

- **After this runs:** `cenv-pop` (`lib/lowering/upper/optimize.chiral`) and
  `cenv-del` (`lib/lowering/mach/emit-core.chiral`) answer the env itself when
  the key is absent and run today's filter only on a hit, so a self-compile no
  longer copies about 3.8 million list cells and its peak falls by about 85 MB
  with every emitted byte unchanged; `prune-live`
  (`lib/lowering/upper/specialize-singleton.chiral`) answers its 46 questions
  from one walk of the program into an `E27` set, `drop-pruned` reads a set of
  the kept names, and `term-refs`, `term-refs-l`, `term-refs-a` and `gs-refs`
  are gone.
- **Chosen shape:** R1 at both constant envs and T1 at the prune, one element
  (design §5 "Chosen"). The lists stay lists; nothing from `E340` is used, so
  this build waits on no `E340` step (design §3 verdict, §5).
- **Non-goals:**
  - no change to `cenv-set`, `cenv-put`, `cenv-get`, `opt-cenv-get`, the `-all`
    forms, `cenv-step`'s type or arms, or any caller (design §4 R1 "Form");
  - no structure change for the envs (R2 to R5 are not taken, design §5
    "Reason"), and no bound on the quadratic membership scan R1 leaves
    (`enforcement/N33`, design §5 row 7);
  - no change to which terms count as a reference: `t-refine`, `t-row` and a
    `t-pi` seat's row stay unread, as `term-refs` leaves them (`LE73`);
  - no type change on `prune-live` or `drop-pruned` (`:185-186`), so `E316`'s
    `sp-finish` and `E184`'s step 7 read them as they are;
  - the residency map `res` is untouched (design §5 row 5).

## 2. What the code forces

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `optimize.chiral:50-51`, `cenv-pop` | membership first through `opt-cenv-get`, today's filter on a hit | `opt-cenv-get` is at `:48-49`, above `cenv-pop`, so it is in scope. The filter needs a name of its own; `cenv-pop-go` is free in `lib/`, `prog/`, `tools/` and every SPEC and design (grep) | constrains: a helper, and the layout below |
| `emit-core.chiral:25-43`, `cenv-del` | the same through `cenv-get` | `cenv-get` is defined at `:37-43`, after `cenv-del` (`:25-32`) and `cenv-put` (`:34-35`); the file declares nothing and defines in order, so `cenv-del` cannot read `cenv-get` where it stands. The audit's scratch edit (`hA.diff` in the probe archive) moved `cenv-get` up. `cenv-del-go` is free (grep) | constrains: `cenv-get` moves above the new `cenv-del` |
| `emit-core.chiral:22-24`, the non-SSA contract | unchanged | still true under R1: every defining instruction still removes its dst's fact; a miss has none to remove | agrees |
| callers of the four env functions | none outside the two files | a grep of `lib/`, `prog/`, `tools/` for `cenv-del`, `cenv-get`, `cenv-put`, `cenv-pop`, `cenv-set` finds no other caller; its one other hit is `tools/test/n-ary-return.sh:131`, MN10's needle on `cenv-del-all` (`emit-core.chiral`, after `:44`), which the layout leaves as it is | agrees |
| a miss "allocates nothing" (design §5a, third row) | no allocation on a miss | the lookup answers `none`, and `Maybe` is a two-constructor type with a field (`lib/prelude/prelude.chiral:23`), which erase classes as a boxed cell, not an enum (`lib/lowering/tal/erase.chiral:7`, `:93-98`). A miss allocates that one `none` cell and no list cell, until `E297` makes a nullary cell constructor one image cell | constrains: K4's bound is one eighth of a copy per deletion, not zero (§4) |
| `specialize-singleton.chiral:211-228`, T1 | one walk inserts each `t-global` the prune set holds into a found set; `prune-live` filters the prune list by it in order; `drop-pruned` reads a set; the walk keeps `term-refs`'s arms (`:213-222`) and `gs-refs`'s domain, the body of every entry in `all` and never its type (`:226`) | exactly that. `B`'s scratch edit (`hB.diff`) is the walk and compiled byte-identical. `prelude/map` gives `m-empty`, `m-lookup`, `m-insert` (`lib/prelude/map.chiral:23`, `:86`, `:99`); `str-cmp` is `lib/prelude/string.chiral:91`; `Unit` and `unit` are `prelude.chiral:17`. The file imports only `module/loader` (`:16`). `sp-refd`, `sp-refd-l`, `sp-refd-a`, `sp-refd-gs`, `sp-want`, `prune-keep`, `drop-keep` are free (grep) | constrains: two imports, the layout below |
| `mem-str` (`specialize-singleton.chiral:146-147`) | `drop-pruned`'s scan goes | `dom-q0` (`:151-152`) still calls it, and `E316`'s appendix calls it again (`dict-dom`, `ww-map`, E316 SPEC `:448`, `:510`) | constrains: `mem-str` stays |
| T1's types against `E328` | whichever lands second re-aims (design §5) | `E328`'s audited SPEC lists `gs-refs` (`:226`) among the readers that collect bodies, arm `false` for a `gb-declared` entry (E328 SPEC `:83`), and counts 12 entry-type lines and 6 body sites in this file (`:63`, `:196`). Under the layout below `sp-refd-gs` spells the entry type on `:184` alone, as `gs-refs` did (its def at `:226` spells no type), and stays the one body site of the six that the prune reads; `drop-keep`, inline-typed at `:226` because `:181-184` hold four declares and no fifth, spells it twice on one line, so the count becomes 13 lines and the body sites stay 6 | constrains: the ordering in §3 |
| line citations into the three files | not addressed | about 60 citations in 28 files point into `specialize-singleton.chiral:185-232` (grep), among them `prune-live` at `:227` in five of the six prose sites the design names (`enforcement-arc.md:1274` names it without a line), `E316`'s `:187-188` and `:229-232`, `E184`'s `:227-228`; `optimize.chiral:51`, `:57`, `:58` and `:59` are cited 4, 3, 6 and 3 times; `emit-core.chiral:46-62` and later lines are cited by `E250`, `E252`, `E297`, `E300`, `E310`, `E346`, `E356`, `E83`. `E310` adds its imports by joining existing lines so that "no line of a lib file moves" (E310 SPEC `:160-163`) | constrains: each edit fits the lines it replaces, below |
| the build lock | the build waits on nothing (design §5) | `E310` is building now under the lock and touches all three files: an import joined onto `optimize.chiral:29`, `emit-core.chiral:13`, `specialize-singleton.chiral:16`, and `lift-lifted`'s `let` at `specialize-singleton.chiral:195` (E310 SPEC `:160-170`), moving no line | constrains: E362 builds on the HEAD that carries `E310`'s promotion, one lib-touching build at a time |

**The line-preserving layout.** Each edit replaces exactly the lines it names,
so no line outside them moves and every citation above holds:

- `optimize.chiral:50-51`. `:50` becomes `cenv-pop-go`, today's filter renamed,
  as one inline-typed self-recursive def (`emit-core.chiral:25-32` shows the
  form recurses). `:51` becomes `cenv-pop` as one inline-typed def:
  `(case (opt-cenv-get cenv r) (none cenv) ((some v0) (cenv-pop-go cenv r)))`.
  The separate `(declare cenv-pop …)` goes; nothing above `:50` calls it.
- `emit-core.chiral:25-43`, 19 lines. `:25-32` stays the filter, renamed
  `cenv-del-go`; `:33-39` is `cenv-get`, moved up verbatim; `:40-41` is the new
  `cenv-del`, `(case (cenv-get c r) (none c) ((some v0) (cenv-del-go c r)))`;
  `:42-43` is `cenv-put`, verbatim. The two blank lines go. `:44` onward is
  unchanged.
- `specialize-singleton.chiral`. `:16` joins `(import "prelude/map")
  (import "prelude/string")` after `E310`'s join and before the comment.
  `:181-184`, the declares of `term-refs`, `-l`, `-a` and `gs-refs`, become the
  declares of `sp-refd`, `sp-refd-l`, `sp-refd-a` (each
  `(-> (Map Str Unit) … (Map Str Unit) (Map Str Unit))`) and `sp-refd-gs`
  (over the entry list). The comment `:207-210` stays: its rule is the one T1
  answers. `:211-220` is `sp-refd`: the head and its `case` on `:211`, the nine
  arms `term-refs` descends on `:212-220` with the default `(_ acc)` closing
  `:220`; the `t-global` arm inserts `g` into the found set when the want set
  holds it. `:221-226` are six one-line defs: `sp-refd-l`, `sp-refd-a`,
  `sp-refd-gs` (each entry's body, never its type), and, inline-typed,
  `sp-want` (a list into a set), `prune-keep` (the prune list filtered by the
  found set, in order, duplicates kept as `prune-live` keeps them) and
  `drop-keep` (the entries whose name the kept set lacks, in order; its type
  spells the entry, §2's `E328` row). `:227`
  stays `prune-live`, one line: `(prune-keep (sp-refd-gs (sp-want pr
  (m-empty Str Unit)) all (m-empty Str Unit)) pr)`. `:228` stays `drop-pruned`,
  one line: `(drop-keep (sp-want prune (m-empty Str Unit)) gs)`. `:229-232`
  unchanged.

**Refusals:** none. The code admits R1 and T1 as the design states them.

**Prior art.** R1 is how a persistent map's deletion is specified elsewhere:
OCaml's `Map.remove` returns the map unchanged, physically equal, when the key
is absent. The design read it at `https://ocaml.org/manual/5.2/api/Map.S.html`
and left it unpinned (design §4 *Prior art*); a query of `records/findings.md`
on 2026-11-19 for `Map.remove`, `physically equal` (one hit, FD on OCaml's
`[@@unboxed]`, unrelated), `ScopedHashTable`, `scoped hash`, `copy-on-write` and
`path copying` finds no row for it. T1 is a set-membership walk with no
external precedent the call rests on. The pin stays owed research, unchanged
from the design; no step here relies on it, since the call rests on the design's
§2 measurement.

## 3. Change plan (ordered, commit-sized)

### Step 0: base, and the gate's red reading

- **Target:** none written. A worktree of the HEAD that carries `E310`'s
  promotion and any lib-touching build landed after it (one in flight at a
  time); another lane's uncommitted hunks never enter the blob.
- **Change:** confirm the three files still match §2 by symbol (line numbers
  hold when `E310` landed as its SPEC states). Where `E328` or `E316` landed
  first and moved a line, the layout re-aims to the same symbols on that base
  and keeps its rule: each edit fits the lines it replaces. Write the gate's generator and
  judge (step 1's files) and run rows K4a and K4b over the base `lib/`: both
  read red, since today every absent-key deletion copies the env. Record that
  reading beside the step 1 result; it is the gate seeing the defect.
- **Size:** S.

### Step 1: R1 at both constant envs, with gate rows K1, K2, K4

- **Target:** `lib/lowering/upper/optimize.chiral:50-51` (`cenv-pop`,
  `cenv-pop-go`); `lib/lowering/mach/emit-core.chiral:25-43` (`cenv-del`,
  `cenv-del-go`, `cenv-get` moved, `cenv-put`); new
  `prog/e362-env-prune.prog`, `prog/e362-env-listing.prog`,
  `prog/gate-env-prune.chiral`, `tools/test/env-prune.sh`; one
  `run_phase 163 "the constant envs copy only on a hit, the prune walks once (E362)" env-prune.sh`
  line in `tools/test/run-tests.sh`; `tools/test/samples/e39/corpus.tsv:37`, `prose-lint`'s two hash cells (B3a).
- **Change:** §2's layout for the two files. The gate per §4, rows K1, K2, K4a,
  K4b, mutants M1, M2, M4a, M4b. The scratch edit is `hA.diff` with the
  layout change; it built and compiled HEAD's blob byte-identical (design §2).
- **Build rule:** lib source, so [[working-discipline]]'s recipe
  (`docs/definitions/working-discipline.md:19-47`): build-new from the edited
  blob, `C1` then `C2`, a non-empty check before each `cmp`, stop at `C4`.
  Emission is untouched, so the first agreement is `C1 == C2` (`:40-41`), as
  the DESIGN audit measured for this edit. Every run through
  `tools/contain/contain.sh -m 3072` with `ulimit -s unlimited`, one heavy job
  at a time; the generators are new programs, so the first run of each is
  slice-measured on the base before the mutant loop.
- **Size:** S in `lib/` (2 lines in `optimize`, 19 in `emit-core` of which 7
  move verbatim and 2 are new, net 0 lines); about 150
  lines of generator and judge, about 80 of front end.

### Step 2: T1 at the singleton prune, with gate rows K3a, K3b

- **Target:** `lib/lowering/upper/specialize-singleton.chiral:16`, `:181-184`,
  `:211-228`; the step 1 generator, judge and front end extended; `tools/test/samples/e39/corpus.tsv:37`, `prose-lint`'s two hash cells again (B3a).
- **Change:** §2's layout. `term-refs`, `term-refs-l`, `term-refs-a`, `gs-refs`
  retire with their declares. The gate gains K3a, K3b and mutants M3, M5.
- **Ordering against `E328`.** Whichever lands second re-aims; neither moves
  the prune's answer (design §5).
  - `E328` built first: `sp-refd-gs`'s declare (`:184`) and `drop-keep`'s inline
    type (`:226`) take `(Pair Str (Pair Term GBody))`, beside `prune-live`'s and
    `drop-pruned`'s declares, which `E328` already retyped; `sp-refd-gs`'s arm
    on `(gb-declared)` answers `acc` unchanged, which is `gs-refs`'s `false` for
    that entry; `(gb-defined body)` walks `body`. `prune-live` and `drop-pruned` carry `E328`'s re-typed entry,
    and K3a's fixture builds `GBody` entries, one of them `gb-declared`.
  - E362 step 2 built first: `E328`'s build re-points its SPEC row `:83` from
    `gs-refs` (`:226`) to `sp-refd-gs` (`:223`) with the same arm, retypes
    `drop-keep` (`:226`) with the rest, and moves its count for this file from
    12 entry-type lines to 13 (`:63`'s total 29 to 30, `:196`'s `(12, 6)` to
    `(13, 6)`), body sites unchanged (§2).
- **Ordering against `E316` and `E184`.** `E316` (audited, after `E310` and
  `E328`) keeps `(drop-pruned (prune-live all prune) all)` (E316 SPEC `:568`)
  and edits `:1-15`, `:148-158`, `:187-188`, `:206`, `:229-232`, none of them
  this step's lines; its cites hold under the layout. `E184`'s draft step 7
  reads `drop-pruned`'s result, whose type is unchanged.
- **Build rule:** as step 1; `C1 == C2` expected, `B`'s scratch edit compiled
  HEAD's blob byte-identical in all ten rounds (design §2).
- **Size:** about 20 lines replaced by about 20 in one file, net 0 lines.

### Step 3: the record

- **Target:** `records/` (the before and after reading),
  `docs/elements/catalog.md:793`, `docs/elements/ledger.md:615`,
  `docs/arcs/lowering-and-emit-arc.md:708`, `:714`,
  `docs/arcs/parts/lowering-and-emit-LE53.md:103`,
  `docs/elements/specs/E340-hashed-keyed-map-with-seat-SPEC.md:419`, `docs/banks/map-and-hash.md:79-80`,
  `:249`; the six prose sites.
- **Change:** the peak and wall of the promoted compiler on its own blob beside
  the pre-change binary, recorded beside LE67 §2's table, no bar. The six
  sites that name `gs-refs` as the prune's test re-point to T1's walk
  (`sp-refd-gs`); each cites `prune-live` at `:227`, which the layout keeps, so
  only the name moves and the rule each states holds (`:1274` names
  `prune-live` without a line): `docs/arcs/enforcement-arc.md:1238`,
  `:1274`, `:1316`, `docs/decisions/decision-created-def-origin.md:181`,
  `docs/decisions/decision-def-partition.md:96`,
  `docs/examples/E184-def-fate-sum.md:710`. Shard 1's `term-refs` cell
  (`map-and-hash.md:80`, now "minted") and its `:211-224` cite move to
  `sp-refd` at `:211-226`, built; the other cites that name `term-refs` at
  `:211-224` re-point the same way: `docs/arcs/lowering-and-emit-arc.md:714`
  (the `LE73` row), `docs/arcs/parts/lowering-and-emit-LE53.md:103` and
  `docs/elements/specs/E340-hashed-keyed-map-with-seat-SPEC.md:419`.
- **Size:** S, docs only.

### Decisions

| # | question | disposition |
|---|---|---|
| 1 | where the gate lives and its number | RESOLVED: Phase 163, the first number no SPEC, queue line or `run_phase` claims (grep of `docs/elements/specs/` finds 140 to 162 claimed, `E359` 156, `E360` 158, `E210` 161, `E211` 162; `run-tests.sh` registers up to 147) |
| 2 | K4's "heap cap" from the ledger row | RESOLVED: the allocator's own counter. Any `RLIMIT_AS` makes the entry stub's arena mmap fail at every cap (`tools/test/span-over.sh:55-60`), so a cap refuses every root alike; `heap-allocated` (`lib/ports/process.port:36`) reads the bump cursor, the instrument `span-over.sh` G5 uses |
| 3 | K4's count | RESOLVED: 100,000 deletions. The bound reads per deletion, so any count past two separates; under M4a or M4b a million would put about 1.5 GB through the arena |
| 4 | K3's reference | RESOLVED: carried in the generator, outside `lib/`, so no lib mutant reaches it; the judge compares. The ledger row places it in the judge, which would need the whole front half to hold a `Sig` |
| 5 | the `none` a miss allocates | RESOLVED: kept. A Bool membership helper would remove it but adds a function per site past the lines the layout holds; `E297` removes it for every site |

## 4. Conformance gate

**Phase 163**, `tools/test/env-prune.sh`, the native-gate pattern of
`tools/test/n-ary-return.sh` (Phase 65): generators that assert nothing, built
through `tools/test/judge.sh`'s `judge_blob` over `lib/` and over a scratch
`lib/` per mutant (`n-ary-return.sh`'s `edit`, `:49-58`, refuses a needle on
other than one line or an edit that changes nothing, and `m` hands a refused
mutant in as the base source, `:104-116`, which the judge reads red); one judge,
`prog/gate-env-prune.chiral`, entry `gate-env-prune-main`, holding every
verdict.

- `prog/e362-env-prune.prog` imports `lowering/upper/optimize`,
  `lowering/mach/emit-core`, `lowering/upper/specialize-singleton` and the
  loader, prints one line per row, exits 0.
- `prog/e362-env-listing.prog` emits through `emit-with listing`, the second
  Mach instance, as `prog/e266-tail-listing.prog` does; it is its own program
  for the reason that file gives (`:13-16`).

| row | what it reads | correct | the mutant that reds it |
|---|---|---|---|
| K1 | `fold` on a hand-built `TFn`: `r0 := const 5`, `r0 := prim "+" r1 r2` over two parameters, `r3 := prim "+" r0 r0`, `ret r3` (`i-prim`'s op is a `Str` and `fold-prim` folds `"+"`, `optimize.chiral:60-62`); the generator prints each instruction of the result | `r3`'s instruction is still `i-prim`; no `i-const` defines `r3` | M1: `cenv-pop`'s hit arm answers `cenv` (`((some v0) (cenv-pop-go cenv r))` to `((some v0) cenv)`); the stale 5 survives, `r3` folds to `i-const 10` |
| K2 | the listing of a hand-built function: `ti-const r0 5`, `ti-prim r0 (op-add) r1 r2`, `ti-prim r3 (op-add) r4 r0`; the line defining `r3` | `r3 = r4 + r0`, the `bin` form (`lib/lowering/listing/mach.chiral:76-78`, `op-name` printing `+`, `lib/prelude/prelude.chiral:43-46`), no `#5` | M2: `cenv-del`'s hit arm answers `c`; the line reads `r3 = r4 + #5` (the `bini` form, `mach.chiral:113-116`). The same edit moved 2,043,886 bytes of the self-compile at `eb9e2ab1` (design §2, the audit's reading; not re-run by the gate) |
| K3a | `prune-live` and `drop-pruned` on a hand-built entry list with the prune list `[pa pb pc pd pe pf]`: `pa` named only inside a case arm's body, `pb` only in a case default, `pc` only in a `t-pi` domain inside a `t-ann`, `pd` only under `t-con` arguments, `pe` nowhere, `pf` only as a `t-refine` base | kept (pruned) `[pe pf]` in that order; `drop-pruned` leaves every entry but `pe` and `pf`, in order. `pf` pins today's `LE73` behaviour | M3: `sp-refd`'s `t-case` arm walks only the scrutinee; `pa` and `pb` are pruned. M5: `drop-keep`'s membership answers `none` for every name; `pe` and `pf` survive the drop |
| K3b | the compiler's own `Sig`: `load-source-batched` on the blob of `prog/compiler.prog` resolved over `lib/` (the same input for every run), then `collect-singles`, `accumulate`, the `all` list `sp-finish` builds; `prune-live`'s answer and `drop-pruned`'s surviving names, beside the generator's own per-name reference scan over the same arms and domain | equal, element for element; the prune list non-empty and at least one name live and one pruned (46, 4 and 42 at `73c9c600`, design §2; not pinned) | M3 and M5 where the compiler's references reach them; K3a carries both deterministically |
| K4a | `heap-allocated` deltas around `cenv-pop` on a 64-entry env built by distinct `cenv-set`s: `Dh`, one deletion of a present key; `Dm`, 100,000 deletions of an absent key threaded through a tail-recursive loop | `Dh > 0`, and `Dm < 100000 * Dh / 8`: below one eighth of a copy per deletion (a miss allocates the lookup's `none`, §2) | M4a: `cenv-pop`'s miss arm runs the filter (`(none cenv)` to `(none (cenv-pop-go cenv r))`); `Dm` is about 100,000 copies |
| K4b | the same around `cenv-del` and `cenv-put` | the same | M4b: the same edit in `cenv-del` |

**The build-rule equality rows**, on each of steps 1 and 2, read by the
implementation run and recorded, not by Phase 163:

- **B1:** `C1`, built by the promoted binary from the edited blob, compiles the
  pre-change source's blob to bytes `cmp`-equal to the pre-change
  `bin/chirality-bin`. The DESIGN audit measured this for R1 at `eb9e2ab1`:
  2,179,455 B equal, peak 596 MB against the binary's 683 to 686 MB
  (`records/probes/session-5ac3cc62-le67.tar.xz`, `hA.diff`).
- **B2:** `C1 == C2` (non-empty checked), measured for R1 by the same audit.
- **B3:** one pin re-pins per step and the rest stay. ⚑ *2026-11-19: this row
  read "Phase 58's corpus and Phase 25's R6 green with their pins unmoved".
  `E364`'s SPEC (`30f24c04`, §2 Phase 58 row and §5 residue) found Phase 58's
  `prose-lint` row moves, and the import chain re-read at HEAD confirms it for
  all three files:* `prog/prose-lint.prog:42` imports `lowering/compile-all`,
  which imports `compile-front`, `compile-back` and `compile-emit`
  (`compile-all.chiral:13-15`); `compile-front` imports `specialize-singleton`
  (`compile-front.chiral:20`), `compile-back` imports `optimize`
  (`compile-back.chiral:16`), `compile-emit` imports `x64/emit`
  (`compile-emit.chiral:14`), which imports `emit-core` (`x64/emit.chiral:1`).
  - **B3a, re-pinned.** `prose-lint`'s `blob-sha256` and `elf-sha256` cells
    (`tools/test/samples/e39/corpus.tsv:37`), once after step 1's promotion
    (`optimize`, `emit-core`) and once after step 2's (`specialize-singleton`),
    each through `tools/test/effect-row.sh --record` in the commit that lands
    its step ("the commit that moves a row re-records it", `effect-row.sh:22-25`).
    The blob cell is the sha256 of the edited source, and the ELF cell moves
    with emission unchanged because the image carries its closure's code:
    `E276` step 1 (`51641795`, `C1 == C2`) moved both cells, as did `E7` step 1
    (`df2fb833`) and `E275` step 1 (`45e285fd`). Each re-pin stands on two
    readings recorded beside it, the build rule's evidence that the step moved
    no emitted byte (`docs/definitions/working-discipline.md:19-47`): B1 and B2
    hold for the step; and the promoted binary compiles the pre-change
    `prose-lint` blob, resolved over the step's base `lib/`, to an ELF whose
    sha256 is the cell being replaced. Then `git diff` of `corpus.tsv` is line
    `:37`, columns 4 and 5 alone, verdict and observation unchanged. A wider
    diff, or the old blob's ELF off its cell, is a red saying the step moved
    bytes, and the step stops.
  - **B3b, unmoved.** Every other Phase 58 row: an import walk of each root in
    `corpus.tsv` and of `prog/samples/e42_reject_pure_as_process.prog` reaches
    none of the three files (`holds` stops at `surface/parse` and
    `surface/pretty`). Phase 25's R6 (`tools/test/apply-word.sh:147`,
    `:207-215`), whose fixture imports `prelude/prelude` alone
    (`tools/test/samples/e185_apply_word.prog:19`); Phase 61's Q
    (`prog/gate-region-buffer.chiral:331`), the sha256 of `q_no_buffer`'s ELF,
    whose closure misses the three files; the base-binary comparisons of
    Phases 27, 28 and 57 (`defunc-blame.sh:152`, `apply-spine.sh:122`,
    `closure-dispatch.sh:86`). Each reads emitted bytes of a root outside the
    edited closure, so B1's equality carries it, and a re-pin of any of them is
    a red. The sha256 pins in `face.sh:542-546`, `row.sh:661-664`,
    `doc.sh:593-594`, `pretty.sh:478-485` and `render-doc.sh:504-507` cover
    gate scripts and fixtures no step writes.
  - Outside the suite, `tools/test/opt-census.sh` (unregistered, run by hand,
    `:13-17`) pins the compiler blob's def count (`:143`); step 1 adds two defs
    and step 2 three net, so its R1 and R2 move. It was last re-pinned at
    `975ed623` (2026-09-24) and is no B3 row.

- **Baseline:** Phase 163 does not exist. On the base `lib/`, K4a and K4b read
  red (step 0), K1, K2, K3a, K3b green with `term-refs` in place.
- **Expected:** after step 1, K1, K2, K4a, K4b green and M1, M2, M4a, M4b each
  red on its row; after step 2, all six rows green and M3, M5 red on K3a. The
  suite otherwise as its saved baseline.
- **Mutants:** M1 to M5 above, seven runs (M4 is two), each one edit to one
  `lib/` file and run by the front end every time the phase runs.
- **Done when:** both promotions read B1, B2 and B3, Phase 163 reads its six
  rows green and its seven mutants each red on the row named, and the before
  and after peak is recorded beside LE67 §2.

## 5. Residue and links

- **Deliberately unbuilt:**
  - the quadratic membership scan R1 leaves on hostile source: `enforcement/N33`
    (design §5 row 7, §5a);
  - the one `none` cell a miss allocates: `E297` (constant cells);
  - a global referenced only from `t-refine`, `t-row` or a `t-pi` seat is
    pruned today and T1 keeps that byte for byte: `lowering-and-emit/LE73`;
  - `cat2`'s per-level copy of each arm's body, the other half of
    `memory-discipline/M4`'s row 6 (`docs/arcs/parts/memory-discipline-M4.md:269`):
    no row yet, owed in the memory-discipline arc (design §6);
  - pinning OCaml's `Map.remove` and LLVM's `ScopedHashTable`: owed `research`
    run (design §6);
  - the probe archive holds the probe and the `A`, `B` and hit-skip diffs but
    not their readings, beside eight unrelated files: re-cut, owed (design §6).
- **Follow-on:** `E328` and `E316` per step 2's ordering; `E301`'s
  `place-check` keeps threading `cenv-step` unchanged (E301 SPEC `:290-291`).
- **Related:** [[arcs/parts/lowering-and-emit-LE67]],
  [[arcs/lowering-and-emit-arc]], [[banks/map-and-hash]],
  [[banks/attack-position]], [[working-discipline]], `E27`, `E297`, `E310`,
  `E316`, `E328`, `E340`, `E184`, `E301`, `enforcement/N33`,
  `lowering-and-emit/LE73`.
