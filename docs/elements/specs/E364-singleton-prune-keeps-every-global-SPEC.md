---
element: E364
slug: singleton-prune-keeps-every-global
title: **The singleton prune keeps every global its returned Sig names**
design: arcs/parts/lowering-and-emit-LE73.md
status: audited
updated: 2026-11-19
---

# E364 SPEC: **The singleton prune keeps every global its returned Sig names**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/lowering-and-emit-LE73.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Every `lib/` line below is read at HEAD `caee98a6`, where
`lib/lowering/upper/specialize-singleton.chiral` is unchanged since `6fd43edc`
and none of `E310`, `E362`, `E328`, `E316` has built (no `lib/lowering/label.chiral`,
no `GBody` in `lib/typing/kernel.chiral`, `term-refs` still at `:211-225`). The
edit lands on `E362`'s layout, so its lines are cited twice: today's line, and
the line `E362`'s SPEC places there (`docs/elements/specs/E362-lowerings-constant-envs-copy-only-SPEC.md:74-92`),
written `E362:<line>`. Step 0 re-reads the built file by symbol.

## 1. Deliverable

- **After this runs:** the walk `prune-live` runs (`E362`'s `sp-refd`) reads a
  `t-pi`'s seat row, a `t-refine`'s base and each atom's operand, and a `t-row`'s
  entry arguments and variables, `sp-refd-gs` reads each entry's declared type
  beside its body, and `sp-finish`'s last line drops from the pruned list every
  name an extern's type or a target's requirement holds, so the `Sig`
  `specialize-singletons` returns is closed: every `t-global` it holds names one
  of its entries. On today's tree the prune's answer is unchanged and the
  self-compile emits the same bytes.
- **Chosen shape:** Shape K, its own element, built after `E362` (design §5
  "Chosen", rows 4 to 6).
- **Non-goals:**
  - no change to `sp-rw`, which stays blind to `t-refine` and `t-row`
    (design §5 row 7);
  - no change to `prune-live`'s or `drop-pruned`'s type, so `E316`'s
    `sp-finish` and `E184`'s step 7 read them as `E362` leaves them;
  - no refusal of any program and no new reason (Shape R not taken);
  - no gate over passes after the prune (Shape P not taken);
  - no edit to `E362`'s audited SPEC (Shape F not taken); `E362`'s gate files
    are re-aimed in step 2 as built code, not as its SPEC.

## 2. What the code forces

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `lib/surface/syntax.chiral:14`, `:17`, `:19`, `:25`, `:38-39`, `:41` | five `Term` positions skipped: the seat row, the refinement base and atom operands, the row's entry arguments and variables | exactly those: `seat (row Term)`, `r-atom (op SymOp) (operand Term)`, `rent (kind EKind) (label Str) (args (List Term))`, `t-refine (base Term) (atoms (List RfAtom))`, `t-row (top Bool) (ents (List REnt)) (vars (List Term))`; `seat-row` is `:41` and `sp-rw` already calls it (`specialize-singleton.chiral:138`), so every constructor is in scope through `module/loader` (`:16`) | agrees |
| `specialize-singleton.chiral:220`, the `t-pi` arm | widened to read the seat row | today `((t-pi q s dom cod _) (or … dom … cod))`; `E362` keeps it as one of the nine arms on `E362:212-220` with the found set threaded | agrees |
| a `t-refine` and a `t-row` arm | two new arms | `term-refs` has no arm for either (`:223`, `(_ false)`); `E362` keeps the nine arms and closes `:220` with `(_ acc)`. Two more arms would be two more lines. They join the line that holds the `t-pi` arm, which this element already edits; the line holding `(_ acc)` also holds `E362`'s `t-case` arm, the needle of `E362`'s mutant M3 (E362 SPEC `:231`), and is left alone | constrains: the layout below |
| the two list walks the new arms need | "two one-line helpers (over `RfAtom` and `REnt` lists)" (design §4 K "Costs") | both recurse with `sp-refd` and are called from it, so each needs a declare above `E362:211`. `E362:181-184` hold the declares of `sp-refd`, `-l`, `-a`, `-gs`, one per line; a second declare joins `E362:182` and `E362:183`. `sp-refd-r` and `sp-refd-e` are free in `lib/`, `prog/`, `tools/`, `docs/` (grep) | constrains: declares joined, defs joined onto `E362:221-222` |
| `specialize-singleton.chiral:226`, the entry walk | reads the type beside the body | today `gs-refs` reads `body` and binds `ty` unused; `E362:223`'s `sp-refd-gs` keeps that domain ("each entry's body, never its type", E362 SPEC `:84`). One line, in place | agrees |
| the `prims` and `targets` walk | enters at `sp-finish`'s last line, since `prune-live` (`all`, `pr`) never sees the `Sig` (design §4 K) | `sp-finish` (`:230-232`) binds `p` and `tg` from `mk-sig` (`:230`) and passes them through (`:232`). `prims` is `(List (Pair Str Term))` and a target's `reqs` the same type (`kernel.chiral:68`, `:241-251`), so one list walk serves both. `prune-live`'s answer is the pruned names; a second filter over it, removing each name the externs and targets hold, keeps both types. `sp-refd-ps`, `sp-refd-tg`, `sp-refd-sig` are free (grep). Self-recursive inline-typed defs are the form `E362` already uses (E362 SPEC `:65`) | constrains: three inline-typed defs joined onto `E362:224-226`, `:232` in place |
| line citations into the file | not addressed | `E362` §2 counts about 60 citations into `:185-232` across 28 files and holds every line (E362 SPEC `:58`, `:61-62`). `E316` cites `:1-15`, `:148-158`, `:187-188`, `:206`, `:229-232` (E316 SPEC `:91`); `E184` cites `:194-195`, `:202`, `:227-232` (E184 SPEC `:93-102`) and its step 7 targets `:195`, `:202`, `:227-232` (E184 SPEC `:358-359`), so `:232` is a line both edit | constrains: each edit fits the lines it replaces; the ordering against `E184` in step 1 |
| `E328` landed first | entries `(Pair Str (Pair Term Term))` | `E328` retypes them `(Pair Str (Pair Term GBody))`, and `E362`'s `E328`-first form of `sp-refd-gs` cases on the body (E362 SPEC `:155-160`); a `gb-declared` entry still has a declared type | constrains: the `E328`-first spelling in step 1 |
| `E316` and `sp-finish`'s last line | whichever lands second re-aims that line (design §5 row 6) | `E316` removes `:229-232` and appends its block after `drop-pruned`, its `sp-finish` ending `(mk-sig (drop-pruned (prune-live all prune) all) p d la ld tg pf km sh)` (E316 SPEC `:564-568`), with `p` and `tg` bound by the same pattern | constrains: the ordering in step 1 |
| Phase 58's pins | not addressed | `prog/prose-lint.prog:42` imports `lowering/compile-all`, which imports `lowering/compile-front` (`compile-all.chiral:13`), which imports this file (`compile-front.chiral:20`). Its row's `blob-sha256` and `elf-sha256` (`tools/test/samples/e39/corpus.tsv:37`) move with any edit here, as they did for `E322` (`6fd43edc`) | constrains: B3 re-records that row's two hash cells and no other |
| the build lock | not addressed | `E310` holds the build now and touches this file (`:16`, `:195`, E310 SPEC `:160-170`); `E362` builds after it | constrains: E364 builds on the HEAD that carries `E362`'s promotion, one lib-touching build at a time |

**The line-preserving layout**, on `E362`'s built file. Each edit replaces the
lines it names; no line moves. Argument names follow `E362`'s `sp-refd`
(want set `w`, then the term, then the found set `acc`); step 0 conforms them
to the built names.

- `E362:182` keeps `sp-refd-l`'s declare and gains
  `(declare sp-refd-r (-> (Map Str Unit) (List RfAtom) (Map Str Unit) (Map Str Unit)))`.
- `E362:183` keeps `sp-refd-a`'s declare and gains
  `(declare sp-refd-e (-> (Map Str Unit) (List REnt) (Map Str Unit) (Map Str Unit)))`.
- The line in `E362:212-220` holding the `t-pi` arm becomes three arms:
  `((t-pi q s dom cod _) (sp-refd w cod (sp-refd w dom (sp-refd w (seat-row s) acc))))`
  `((t-refine b as) (sp-refd-r w as (sp-refd w b acc)))`
  `((t-row tp es vs) (sp-refd-l w vs (sp-refd-e w es acc)))`.
- `E362:221` keeps `sp-refd-l` and gains
  `(def sp-refd-r (lam (w as acc) (case as (nil acc) ((cons a r) (case a ((r-atom ao o) (sp-refd-r w r (sp-refd w o acc))))))))`.
- `E362:222` keeps `sp-refd-a` and gains
  `(def sp-refd-e (lam (w es acc) (case es (nil acc) ((cons e r) (case e ((rent k lb xs) (sp-refd-e w r (sp-refd-l w xs acc))))))))`.
- `E362:223`, `sp-refd-gs`, in place: the entry arm reads
  `((pair ty body) (sp-refd-gs w r (sp-refd w body (sp-refd w ty acc))))`.
- `E362:224` keeps `sp-want` and gains
  `(def sp-refd-ps (-> (Map Str Unit) (List (Pair Str Term)) (Map Str Unit) (Map Str Unit)) (lam (w ps acc) (case ps (nil acc) ((cons p r) (case p ((pair n t) (sp-refd-ps w r (sp-refd w t acc))))))))`.
- `E362:225` keeps `prune-keep` and gains
  `(def sp-refd-tg (-> (Map Str Unit) (List TargetDef) (Map Str Unit) (Map Str Unit)) (lam (w ts acc) (case ts (nil acc) ((cons t r) (case t ((mk-target n rq) (sp-refd-tg w r (sp-refd-ps w rq acc))))))))`.
- `E362:226` keeps `drop-keep` and gains
  `(def sp-refd-sig (-> (List (Pair Str Term)) (List TargetDef) (List Str) (List Str)) (lam (ps tg pr) (let (w (sp-want pr (m-empty Str Unit))) (prune-keep (sp-refd-tg w tg (sp-refd-ps w ps (m-empty Str Unit))) pr))))`.
  It answers the names of `pr` that no extern type and no target requirement
  holds, in order, as `prune-keep` answers (E362 SPEC `:86`).
- `:232`, `sp-finish`'s last line, in place:
  `(mk-sig (drop-pruned (sp-refd-sig p tg (prune-live all prune)) all) p d la ld tg pf km sh))))))))`.
- The comment `:207-210` stays: its rule is the one this element completes.

Ten lines change, net zero lines; the file's other lines and every citation
into it hold.

**Refusals:** none. The code admits Shape K as the design states it.

**Prior art.** `FD-200` (`records/findings.md:5925`) pins GHC's Core Lint,
which runs after each pass and reports out-of-scope variables, types
included: a pass leaves no name a later check reads unbound. `FD-228`
(`records/findings.md:6574`) pins the typed intermediate languages (TIL, FLINT,
DTAL) that re-check types through optimisation, the position this prune holds:
it deletes definitions while the `Sig` is still checked. Queried
`records/findings.md` on 2026-11-19 for `agda` (one row, on `Fin` indices,
unrelated), `dead code`, `tree shak`, `Lean 4`: no row on how a dependently
typed compiler's dead-definition pass counts an occurrence in a type. That pin
stays owed research, as the design left it (design §6 "Owed"); no step here
rests on it, since the call rests on the comment's rule and the census.

## 3. Change plan (ordered, commit-sized)

### Step 0: base, and the gate's red reading

- **Target:** none written. A worktree of the HEAD that carries `E362`'s
  promotion and any lib-touching build landed after it; another lane's
  uncommitted hunks never enter the blob.
- **Change:** refuse unless `sp-refd`, `sp-refd-gs`, `sp-want`, `prune-keep`,
  `drop-keep` exist in `specialize-singleton.chiral`, `term-refs` does not, and
  `run-tests.sh` registers Phase 163: that is `E362` built. Read which of
  `E328`, `E316`, `E184` step 7 have landed and take step 1's matching
  spelling. Confirm §2's layout by symbol; where a landed element moved a line,
  re-aim to the same symbols and keep the rule: each edit fits the lines it
  replaces. Read the highest `run_phase` claimed across `run-tests.sh`,
  `docs/elements/specs/` and the dispatch queue; take the next
  number if 165 is gone. Write step 1's gate files and run Phase 165 and Phase
  163's re-aimed rows over the base `lib/`: P1 to P11 read red (P9 too, since
  `c1` to `c8` are pruned beside `c0`); Phase 163's re-aimed K3a reads red
  (`pf` pruned), K3c's fixture half red (`pf` dropped while a holder names
  it), K3c's blob half and K3b green. Record that reading beside step 1's result. Run K3b on the base and
  keep its printed kept and pruned lists for B4.
- **Size:** S.

### Step 1: the walk, its gate, and Phase 163 re-aimed

- **Target:** `lib/lowering/upper/specialize-singleton.chiral`, the ten lines of
  §2's layout; new `prog/e364-prune-closed.prog`,
  `prog/gate-prune-closed.chiral`, `tools/test/prune-closed.sh`,
  `tools/test/samples/e364/le73-probe.chiral`; one
  `run_phase 165 "the singleton prune keeps every global its Sig names (E364)" prune-closed.sh`
  line in `tools/test/run-tests.sh`; `E362`'s gate files
  (`prog/e362-env-prune.prog`, `prog/gate-env-prune.chiral`) for rows K3a, K3b,
  K3c.
- **Change:** §2's layout. The gate per §4. In `E362`'s files: K3a's expected
  pruned list from `[pe pf]` to `[pe]` and its drop from "every entry but `pe`
  and `pf`" to "every entry but `pe`"; K3b's reference scan widened to this
  element's arms and domain, and its comparison taken against
  `(sp-refd-sig p tg (prune-live all prune))`; K3c added (§4).
- **Ordering against `E328`.** If `E328` landed first, `E362:223` reads
  `((pair ty gb) (sp-refd-gs w r (let (a2 (sp-refd w ty acc)) (case gb ((gb-defined body) (sp-refd w body a2)) ((gb-declared) a2)))))`,
  one line, the declared type walked for both arms; the fixture builds `GBody`
  entries, `c6`'s holder `gb-declared`. If this lands first, `E328`'s build
  re-aims the same line with that spelling and its count of entry-type lines in
  this file is unchanged (none of the five new defs spells an entry).
- **Ordering against `E316`.** If `E316` landed first, the last edit lands on
  the last line of `E316`'s `sp-finish` in its appended block (E316 SPEC
  `:568`), the same text change, and Phase 165's fixture calls `sp-finish` with
  the identity rule `(lam (dn rwg all) all)`; P11 reads `spr-ok`. If this lands
  first, `E316`'s build carries `(sp-refd-sig p tg (prune-live all prune))`
  into that line of its Appendix A, adds the identity rule to Phase 165's
  `sp-finish` call and P11's `spr-ok` reading, and moves nothing else.
- **Ordering against `E184`.** Its step 7 targets `:195`, `:202` and
  `:227-232` (E184 SPEC `:358-359`) and names in `sp-dropped` what
  `drop-pruned` deleted (`:362-364`); `drop-pruned`'s and `prune-live`'s types
  are unchanged, and `:232` is the one line both edit. If `E184` landed first,
  this step's last edit wraps every `(prune-live all prune)` in its
  `sp-finish` as `(sp-refd-sig p tg (prune-live all prune))`, so the list
  `drop-pruned` reads and the list `sp-dropped` names stay one list, and the
  generator reads the `Sig` out of `sp-out`. If this lands first, `E184`'s
  step 7 takes the deleted names from `(sp-refd-sig p tg (prune-live all prune))`,
  not from `prune-live` alone, and moves P11's `specialize-singletons` call to
  read the `Sig` out of `sp-out`, as it moves `prog/e186-capture-fields.prog:286`.
- **Build rule:** lib source, so [[working-discipline]]'s recipe
  (`docs/definitions/working-discipline.md:19-47`): build-new from the edited
  blob, `C1` then `C2`, a non-empty check before each `cmp`, stop at `C4`.
  Emission is untouched and the blob holds no type-position reference to a
  prune candidate (design §2 census), so the first agreement is `C1 == C2`
  (`:40-41`). Every run through `tools/contain/contain.sh -m 3072` with
  `ulimit -s unlimited`, one heavy job at a time; the new generator is
  slice-measured on the base before the mutant loop.
- **Size:** S in `lib/` (10 lines, net 0); about 120 lines of generator and
  judge, about 60 of front end, about 30 changed in `E362`'s gate files.

### Step 2: the record

- **Target:** `records/` (the step 0 and step 1 readings); `docs/elements/catalog.md`
  and `docs/elements/ledger.md` (E364's rows); `docs/arcs/lowering-and-emit-arc.md:714`
  (the `LE73` row); `docs/elements/specs/E362-lowerings-constant-envs-copy-only-SPEC.md`
  is not edited (§1).
- **Change:** the before and after readings of Phase 165 and of K3a; B1 to B4.
  The roster row and the two element rows move to built.
- **Size:** S, docs only.

### Decisions

| # | question | disposition |
|---|---|---|
| 1 | where the gate lives and its number | RESOLVED: Phase 165, the first number no SPEC, queue line or `run_phase` claims (grep of `docs/elements/specs/` finds 163 `E362`, 164 `E363`; the queue and `run-tests.sh` claim neither 165 nor higher, `run-tests.sh` registering up to 147) |
| 2 | the eight-site fixture in Phase 163 (design §6 "Size": "extending `E362`'s K3a fixture") or a phase of its own | RESOLVED: its own phase. The extern and target sites need a `Sig` and `sp-finish` (the declared type alone is reached through `prune-live`'s entry list), which K3a (an entry list into `prune-live`) does not build, and eight mutants on this element's arms belong with its rows. Phase 163 keeps what it owns, re-aimed: K3a's `pf`, K3b's scan, and K3c on its already loaded compiler `Sig` |
| 3 | how the fixture reaches the prune without singleton detection | RESOLVED: `sp-finish` on a hand-built `Sig` with `(sp-accr nil nil prune nil)`: no lifted entries, an empty projection map and no dict names, so `sp-rw-only` leaves every entry as built (`:205-206`, `sp-rw` with an empty map, `q0-dom` with no names) and only the prune acts |
| 4 | where the closure check lives | RESOLVED: in each generator, outside `lib/`, so no lib mutant reaches it (E362's decision 4, E362 SPEC `:206`); the walk is total over the seventeen constructors and the two `Sig` lists, about 20 lines, carried in both generators |
| 5 | the probe's source | RESOLVED: design §2's block, byte-identical, fed on stdin as `prog/e186-capture-fields.prog:281-283` reads its source; it uses no prelude name |

## 4. Conformance gate

**Phase 165**, `tools/test/prune-closed.sh`, the native-gate pattern of
`tools/test/n-ary-return.sh` (Phase 65) that Phase 163 also follows: a
generator that asserts nothing, built through `tools/test/judge.sh`'s
`judge_blob` over `lib/` and over a scratch `lib/` per mutant (`edit`,
`n-ary-return.sh:50`, refuses a needle on other than one line or an edit that
changes nothing; `m`, `:106`, hands a refused mutant in as the base source,
which the judge reads red); one judge, `prog/gate-prune-closed.chiral`, entry
`gate-prune-closed-main`.

`prog/e364-prune-closed.prog` imports `lowering/upper/specialize-singleton`
and `module/load-batch`, builds the fixture, runs `sp-finish`, then loads the
probe from stdin and runs `specialize-singletons`; it prints one line per row
and exits 0.

**The fixture.** Entries `c0` to `c8`, each `(t-primty "I64")` typed with body
`(t-lit-i 0)`, and holders, each typed `(t-primty "I64")` unless named:
`h1` body `(t-pi (qw) (seat (t-global "c1")) (t-primty "I64") (t-primty "I64") (qw))`;
`h2` body `(t-refine (t-global "c2") nil)`;
`h3` body `(t-refine (t-primty "I64") (cons (r-atom (s-lt) (t-global "c3")) nil))`;
`h4` body `(t-row false (cons (rent (ek-region) "st" (cons (t-global "c4") nil)) nil) nil)`;
`h5` body `(t-row false nil (cons (t-global "c5") nil))`;
`h6` typed `(t-global "c6")`, body `(t-lit-i 0)`.
`prims` holds `(pair "x7" (t-global "c7"))`; `targets` holds
`(mk-target "T8" (cons (pair "r8" (t-global "c8")) nil))`. The prune list is
`[c0 c1 c2 c3 c4 c5 c6 c7 c8]`. The terms need not check: the prune reads
names, not types.

| row | what it reads | correct | the mutant that reds it |
|---|---|---|---|
| P1 | `c1` among the returned globals (a seat row) | present | MK1: `(sp-refd w (seat-row s) acc)` to `acc` |
| P2 | `c2` (a refinement base) | present | MK2: `(sp-refd-r w as (sp-refd w b acc))` to `(sp-refd-r w as acc)` |
| P3 | `c3` (an atom operand) | present | MK3: `(sp-refd-r w r (sp-refd w o acc))` to `(sp-refd-r w r acc)` |
| P4 | `c4` (a row entry argument) | present | MK4: `(sp-refd-e w r (sp-refd-l w xs acc))` to `(sp-refd-e w r acc)` |
| P5 | `c5` (a row variable) | present | MK5: `(sp-refd-l w vs (sp-refd-e w es acc))` to `(sp-refd-e w es acc)` |
| P6 | `c6` (a declared type) | present | MK6: `(sp-refd w body (sp-refd w ty acc))` to `(sp-refd w body acc)`; on the `E328`-first spelling `(a2 (sp-refd w ty acc))` to `(a2 acc)`. The needle carries its neighbour because `sp-refd`'s `t-ann` arm may also spell `(sp-refd w ty acc)`, which `edit` refuses as two lines |
| P7 | `c7` (an extern's type) | present | MK7: `(sp-refd-ps w ps (m-empty Str Unit))` to `(m-empty Str Unit)` |
| P8 | `c8` (a target requirement) | present | MK8: `(sp-refd-tg w r (sp-refd-ps w rq acc))` to `(sp-refd-tg w r acc)` |
| P9 | the returned globals, by name, in order | the input order with `c0` alone removed; `prims` and `targets` as built | each of MK1 to MK8 (one more name missing); MK9: `:232`'s `(sp-refd-sig p tg (prune-live all prune))` to `nil`, nothing pruned, `c0` survives |
| P10 | the generator's closure walk over the returned `Sig`: every `t-global` in a type, a body, an extern type or a requirement names a returned entry | closed, no dangling name | each of MK1 to MK8: the name its row loses dangles in the holder that names it |
| P11 | the LE73 probe (design §2) loaded by `load-source-batched`, then `specialize-singletons`: `the-dct` and `dct-f` among the returned globals, and the closure walk over the returned `Sig`; under `E316`, the result is `spr-ok` | both present, closed, `spr-ok` where `E316` stands | MK3 (both names are atom operands' dead mentions: `dct-f` inside a `t-ann`, `the-dct` inside `g`'s declared type); MK6 (`the-dct` is in `g`'s declared type) |

**Phase 163, re-aimed** (rows of `E362`'s gate, edited by step 1):

| row | what it reads | correct | the mutant that reds it |
|---|---|---|---|
| K3a | as E362 SPEC `:231` | pruned `[pe]`; `drop-pruned` leaves every entry but `pe`; `pf`, a `t-refine` base, kept | E362's M3 and M5 as before; MK2 run in Phase 163 is not needed, P2 carries it |
| K3b | as E362 SPEC `:232`, the generator's per-name scan now over seat rows, refinement bases and operands, row arguments and variables, each entry's type and body, `prims` and each target's `reqs`, compared with `(sp-refd-sig p tg (prune-live all prune))` and `drop-pruned`'s survivors | equal, element for element | as E362 SPEC `:232` |
| K3c | the closure walk over K3a's surviving entries and over the compiler blob's returned `Sig` | both closed | E362's M3 (`pa` and `pb` pruned while named) reds the fixture half; the blob half is a census reading, zero type-position references today (design §2), and its walk is the one M3 exercises |

**The build-rule rows**, read by the implementation run and recorded, not by
Phase 165:

- **B1:** `C1`, built by the promoted binary from the edited blob, compiles the
  pre-change source's blob to bytes `cmp`-equal to the pre-change
  `bin/chirality-bin`.
- **B2:** `C1 == C2`, non-empty checked.
- **B3:** Phase 58's corpus green with only `prose-lint`'s `blob-sha256` and
  `elf-sha256` cells re-recorded (`corpus.tsv:37`, §2); a moved cell on any
  other row is a red. Phase 25's R6 green with its pins unmoved.
- **B4:** K3b's printed kept and pruned names on the promoted tree equal step
  0's base reading, name for name (46 candidates, 4 kept, 42 pruned at
  `73c9c600`, design §2 via `LE67` §2; the equality is the claim, not the
  counts).

- **Baseline:** Phase 165 does not exist. On `E362`'s base, P1 to P8, P10 and
  P11 read red (each name pruned while named; the probe's two names dangle),
  and P9 red (`c1` to `c8` pruned beside `c0`); Phase 163's K3a, re-aimed,
  reads red, and K3c's fixture half red.
- **Expected:** after step 1, Phase 165's eleven rows green, MK1 to MK8
  each red on its row, on P9 and on P10, MK3 and MK6 also on P11, and MK9 red on P9; Phase 163's six rows plus K3c green with
  its mutants red as named. The suite otherwise as its saved baseline.
- **Mutants:** MK1 to MK9, nine runs, each one edit to one line of
  `specialize-singleton.chiral`, run by the front end every time Phase 165
  runs.
- **Done when:** the promotion reads B1 to B4, Phase 165 reads eleven rows
  green with its nine mutants each red on the rows named, and Phase 163 reads
  K3a with `pf` kept, K3b equal under the widened scan, and K3c closed.

## 5. Residue and links

- **Deliberately unbuilt:**
  - `sp-rw` reading `t-refine` and `t-row`: out of scope (design §5 row 7); a
    projection left in a type seat is a dead mention whose name this element
    keeps defined;
  - a fixpoint over the prune (a kept candidate named only by a pruned one):
    the walk reads `all` before the drop, as `gs-refs` does today, so a name a
    pruned entry held is kept; correct, and the cost is the kept entry, as for
    the 4 kept today (design §4 K "Costs");
  - how Agda's dead-code elimination and Lean's compiler count an occurrence
    in a type: owed `research` run, no row blocks on it (design §6 "Owed");
  - `E362`'s B3 states Phase 58's pins unmoved (E362 SPEC `:245-247`) while
    `prose-lint`'s blob carries the file it edits (§2's Phase 58 row): owed
    note to `E362`'s build, a `revisit` on that SPEC if its build has not
    started.
- **Follow-on:** `E328`, `E316`, `E184` per step 1's orderings; `E316`'s
  re-check is the first pass that would refuse a def for a name this element
  keeps.
- **Related:** [[arcs/parts/lowering-and-emit-LE73]],
  [[arcs/parts/lowering-and-emit-LE67]], [[arcs/parts/lowering-and-emit-LE50]],
  [[arcs/lowering-and-emit-arc]], [[banks/erasure]], [[working-discipline]],
  `E362`, `E316`, `E328`, `E184`, `E310`.
