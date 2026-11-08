---
element: E264
slug: product-unboxing-across-direct-calls
title: "**Product unboxing across direct calls: one worker/wrapper pass over the typed pool**"
design: arcs/parts/emitted-speed-X3.md
status: draft
updated: 2026-11-08
---

# E264 SPEC: **Product unboxing across direct calls: one worker/wrapper pass over the typed pool**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/emitted-speed-X3.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Code read on the working tree at `3c99f70c`, every cited `lib/`, `prog/` and `tools/` line
opened today. No compile, probe, suite or census ran: every finding below is read from
source or from an audited SPEC. Four elements this one builds on are audited SPECs and
unbuilt today, so their forms are written from their text and step 0 re-reads each built
file before any edit: `E263` (`docs/elements/specs/E263-n-ary-return-call-hands-SPEC.md`),
`E265` (`docs/elements/specs/E265-transparent-one-field-type-single-SPEC.md`), `E266`
(`docs/elements/specs/E266-tail-call-past-argument-registers-SPEC.md`) and `E280`
(`docs/elements/specs/E280-pass-set-grade-SPEC.md`). A line they move is re-pinned in the
commit and not re-decided.

**Order.** Last of the five. `E263` supplies the n-word typed forms and their erasure (its
step 2, `:215-255`); `E265` supplies `data-class` and `class-of` (its step 1, `:163-170`),
and its SPEC puts this element after it (`:39-40`, `:374-377`); `E266` puts itself
before this element, which drops its guard on `E266` (`E266` SPEC `:27-28`); `E280` puts
itself before `E264`, `X10` and `X11`, each wiring behind its switch (`E280` SPEC
`:24-25`), which is the arc's precondition for shipping a pass
(`docs/arcs/emitted-speed-arc.md:171-176`). Step 0 stops unless all four are built. `E267`
(`docs/elements/ledger.md:520`, unbuilt) goes in either order: its Check reads "16 B where
X3 is already built (else that row is X3's)", so step 0 reads its state and §4 row E6
exists only when it is built.

**Another session's claims.** `E280` (`X4`) creates `lib/lowering/passes.chiral` and re-signs
`lower-pool`, `lower-defs`, `probe-arms`, `probe-disps`, `back-program-x`, `ca-round` and
`emit-elf-m` with a pass set first (`E280` SPEC `:128-189`); this element edits
`passes.chiral`, `back-program-x`, `lower-defs`, `back-program`, `ca-round` and
`prog/optimizer-census.prog` after it, re-taking each by text. `E280`'s grade splices
`(def oc-passes (List Pass) shipping-passes)` and `(compile-all src "compile-main")` by
counted needle (`E280` SPEC `:207-210`, `:230`), and its mutants read `(opt-tfn ps t)` and
`(pass-on? ps (p-peep))` (`:141-142`, `:156`); this element writes none of those texts
and keeps each once. `E284` (`X9`) mutates `erase.chiral` by needle; this element does not
edit `erase.chiral`. `E281` and `E282` are built and touch no file here.

## 1. Deliverable

- **After this runs:** behind `p-unbox`, graded alone and then shipped, the back end decides
  over every lowered TFn after `prune-fix` which functions return a single-constructor
  product of two fields or more on every path (`RET`) and which parameters the body only
  takes apart (`FLAT`), rewrites each such function into a worker `f$w` that returns and
  takes the fields through `E263`'s n-word forms, rewrites every direct call site, keeps `f`
  as a one-word wrapper while a `$applyn` dispatcher calls it, and drops it otherwise, so
  `sD` allocates 0 B per block and `sA`'s ELF holds no `Q4` site and no `St` site.
- **Chosen shape:** Shape A, one worker/wrapper pass over the typed pool by greatest
  fixpoint (`docs/arcs/parts/emitted-speed-X3.md` §5, `:393-405`; the rules at `:233-258`,
  the rewrite at `:259-279`, the invariants at `:280-286`).
- **Settled here, deferred to this SPEC by the design** (question 13, `:442`): the seat
  against `filter-erasable` and re-erasure, the worker name, and the second `fold`. All three
  are in §2.
- **Non-goals:**
  - The tail-call guard (`:287-300`). Design question 6 resolves it "refused until `X13`
    lifts the demotion" (`:435`), and `E266` is built first, so this element builds no guard
    and reaches the `St` half at once.
  - A one-field product. After `E265` it is its field's word (`E265` SPEC `:72-78`) and has
    no cell to remove.
  - Nested products, a product behind a closure or a type variable, and a crossing's result
    (`:328-335`); each stays a cell built as often as today.
  - A second `fold` over the rewritten TFns (§2, the seat row).
  - Any edit under `lib/lowering/tal/`, `lib/lowering/mach/` or `lib/lowering/x64/`.

## 2. What the code forces

### Prior art for the forks this SPEC takes

The design's fork is pinned in `records/findings.md` `FD-153` (`:5119-5140`): GHC's
worker returns the fields and its wrapper reboxes (GHCWWUTILS:184-199), MLton flattens
arguments and returns over a two-point lattice and ties caller and callee at a tail call
(MLTONFLATTEN:11, :31, :179, :395), and flambda 2's reaper leaves an indirectly called
function alone (OXREAPER:40, :54). This SPEC takes four smaller forks, each internal to the
tree: how the pass learns the entry, whether a second `fold` follows it, how the fixpoint is
scheduled, and how the gate reads pass-on against pass-off. The fixpoint is MLton's
two-point lattice run as a worklist, each fact removed at most once. GHC runs its
simplifier again after worker/wrapper; that read is unpinned, and the no-second-fold choice
below rests on the grade's attribution alone. A search of `records/findings.md` for
`worker/wrapper`, `worker-wrapper`, `simplif` and `worklist` finds `FD-153` and rows on
other subjects; no query outside the tree was run.

### The targets

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| the pool, `lib/lowering/compile-back.chiral:426-440` | the whole typed pool exists after `prune-fix`, the design's `:426` (design `:315-316`) | `back-program-x` binds `pruned` at `:433` and builds `(br-ok (fp-nfns pruned) lits sk)` at `:435`; the dispatcher probe reads `filtered` and `sk` only (`:436-440`) | constrains: the pass runs on `pruned` between `:433` and `:435`, and the probe keeps reading the pre-pass pool. `closure-dispatch.sh`'s M11, M12 and M14 (`:149`, `:150`, `:152`) read text in the probe branch, which no edit touches |
| the second entry, `lower-defs` `:277-281` | "nothing reaches today" (design `:317`) | `back-program` (`:341-345`) calls it, and `prog/e259-region-buffer.prog:150` calls `back-program` from Phase 61's probe, as `E280`'s SPEC records (`:78`) | constrains: the pass runs at `:280-281` too, so Phase 61's probe sees the same pool the shipping compile ships. A probe subject with a surviving fact changes its listing, which step 1's suite run reads |
| the entry | "`f` stays as a one-word wrapper for the `$apply_n` arms and the entry" (catalog row) | `back-program-x` takes `defs ndatas nprims dsk` (`:427`) and no entry; `ca-round` holds `entry` (`lib/lowering/compile-all.chiral:35`) and passes it to `emit-elf-m` (`:51`); `back-program` has none, and its one caller passes `"compile-main"` to `compile-front` (`prog/e259-region-buffer.prog:142`) | constrains: `back-program-x`, `lower-defs` and `back-program` take `entry`, `ca-round` passes its own and the probe passes `"compile-main"`. `E280` kept `back-program`'s signature (`E280` SPEC `:78`); this element re-signs it after `E280` lands |
| the dispatcher names | the pass "skips the `$apply_n` defs by name" (`:270-272`) | `disp?` (`compile-back.chiral:361`) tests the prefix `"$applyn"`, which `u-apply-name` builds (`lib/lowering/upper/closconv.chiral:1351`) | constrains: `compile-back` hands the pass the names `disp?` accepts, so the prefix gains no third statement, and the pass module imports nothing from `compile-back`, which imports it |
| the switch, `E280`'s `lib/lowering/passes.chiral` | the pass ships behind `X4`'s switch (`:323-325`) | `Pass` is `(p-fold) (p-dead) (p-peep) (p-param)` with an exhaustive `pass-tag`, `pass-on?` by tag and `shipping-passes` `(p-fold p-peep)`; "a fifth pass is a fifth constructor" (`E280` SPEC `:134-140`) | constrains: `(p-unbox)` with tag 4, the seat reading `(pass-on? ps (p-unbox))`. Step 1 builds it off, the grade reads it, and step 2 adds it to `shipping-passes` |
| the typed forms after `E263` | n results on `TFn`, `t-ret`, `i-call` (design `:311-313`) | today `i-call` carries one `dst` (`lib/lowering/tal/ssa.chiral:30`), `t-ret` one `src` (`:41`), `TFn` one `ret` (`:43`); `E263` step 2 makes them `dsts`, `srcs`, `rets` and `i-call` carries `tys` (its SPEC `:222-224`) | agrees after `E263`. A worker's `rets` holds two words or more, since every candidate has two fields or more (row below), which is `E263`'s rule 2 for `ti-retn` (`:139`) and GHC's rule for a single result (GHCWWUTILS:1787) |
| the candidate predicate | "a single-constructor product `D` with one field or more" (`:233-234`) | `E265`'s `data-class` answers `dc-transparent` for one constructor of one field and `dc-cell` for every other fielded list (`E265` SPEC `:165-170`), and `class-of` reads it through `find-ddata` | constrains: a candidate is a `tt-data` whose `class-of` is `dc-cell` and whose `find-ddata` list holds exactly one constructor. The one-field case is `E265`'s and the sum is refused by the second test |
| field types | the worker takes and returns `D`'s field types | a branch binds its `dsts` to the constructor's `ftys` (`lib/lowering/tal/check.chiral:283-286`, `:323-325`), and `DCtor` carries them (`ssa.chiral:51`) | agrees: worker parameters, `rets` and call-site `tys` are the `ftys`, the types a `tt-case` binds today |
| parameter registers | not stated | `compile-fn` seeds the parameters as registers 0 to `n-1` (`seed-env`, `lib/lowering/upper/lower.chiral:212`, called at `:463`) | constrains: a worker renumbers its body with one total map through `rmap-block` (`lib/lowering/upper/optimize.chiral:223`), its new parameters first, and widens `nregs` |
| the renamer | not named | `rmap-block` renames every read and write of a `Block` (`optimize.chiral:199-229`); `E263` widens it for the list forms and `E265` calls it from `erase.chiral` | agrees: the pass imports `lowering/upper/optimize` and calls it |
| outlined blocks | not named | `outline` passes the whole binder environment and the scrutinee last to `name$N` (`lower.chiral:361-369`) | agrees: an outlined block is a pool TFn like any other, and its scrutinee parameter is a `FLAT` candidate whose call site may pass an unboxed register |
| re-erasure | "re-erases the TFns it rewrote" (`:317-319`) | `filter-erasable` erases each TFn before `prune-fix` (`compile-back.chiral:187-197`), keeping `(TFn, NFn)` pairs; `erase-fn` keeps its signature under `E265` (its SPEC `:113`) | constrains: the pass answers the new TFns and the names it rewrote or made; `compile-back` erases those through `erase-fn` and keeps every other pair as it was. An `xf-err` on a pass output is a defect and answers `br-err` naming the function |
| the second `fold` | open (question 13) | `opt-tfns` runs per def inside `lower-pool` (`:250-254`, the call at `:275`), before the pool exists | settled: no second `fold`. The grade of requirement 2 reads `p-unbox` alone, and a `fold` re-run after it would put two transformations under one reading. The constant a renaming exposes stays residue (§5) |
| the worker name | `f$w` (`:259`) | outlined blocks are `name$<digits>` (`lower.chiral:363`), dispatchers `$applyn<n>`, probes `$armprobe` (`compile-back.chiral:382`) | constrains: `f$w` collides with none of these forms. The pass refuses candidacy for `f` when `f$w` already names a pool TFn, so a collision costs a gain and no wrong label |
| the wrapper drop | `f` leaves once no TFn in the pool calls it and it differs from the entry (`:267-269`) | an unreferenced function stays in the image (design probe `u0`/`u1`, `:109-114`); `block-calls` (`compile-back.chiral:159-166`) collects call names | constrains: the pass's own call walk serves the fixpoint's site index and the drop, so the module imports nothing back across the cycle. After the rewrite, a wrapper that no output TFn calls and whose name differs from `entry` leaves the pool |
| hand-authored TAL | names no lowered def (`:275-279`) | `E204` refuses a `native-lib` call outside `native-lib` (`lib/lowering/compile-emit.chiral:291-315`) | agrees: step 0 re-greps the `ti-call` targets under `lib/lowering/tal/` for a name without the `nb-` prefix |
| the lowering's n-word skip | `E263` says `E264` "replaces that refusal" (`E263` SPEC `:48-49`) | Shape A creates workers after lowering, and `def-sigs` (`compile-back.chiral:84-93`) states every `NDef` at one word | constrains: `lower.chiral` keeps its text. `sig-ret1`'s skip stays the lowering's statement and no `NDef` reaches it |
| the tail call | a RET-to-RET tail call stays a pair (`:301-310`) | after `E266`, `tail-pair` matches `(ti-calln ds f a)` then `(ti-retn ds)` with `ds` equal pointwise and no budget (`E266` SPEC `:124-126`) | constrains: a worker's tail call to a worker is `(i-call ds g$w a ts)` then `(t-ret ds)` over the same list, so erasure hands `tail-pair` its pair |
| the arity judge | workers called with their full count (`E263` SPEC `:286-291`) | rule 4 checks a `ti-calln` against its callee's count and rule 5 holds the entry at one (`:144-146`) | agrees: the entry is never a candidate, and a wrapper returns one word |
| the census, `prog/optimizer-census.prog` | extended past the per-def loop to `ck-fn` every TFn the pass rewrote or made (ledger `:517`) | after `E280`, `cen-one` checks `(opt-tfn oc-passes t)` per TFn (`E280` SPEC `:164-167`); the root imports `lowering/compile-back` (`:51`), which exports `lower-pool` and `prune-fix` | constrains: the census runs `lower-pool`, `prune-fix` and the pass itself at `oc-passes`, and checks each output TFn under a `CEnv` whose `fns` are read off the output TFns, outlined blocks and workers included. A pass output refused where its source TFn was accepted is the defect it counts |
| the image pins | not stated; `E265` and `E266` each move every image and re-pin all three (`E265` SPEC `:119`, `E266` SPEC `:86`) | the pass touches no hand-TAL file and changes a pool only where a fact survives. Phase 25's R6 fixture `tools/test/samples/e185_apply_word.prog` imports `prelude/prelude` alone and its defs return `I64` (`:19-31`); Phase 61's `Q` subject `tools/test/samples/e259/q_no_buffer.prog` imports `prelude/prelude` and `ports/stdio`; the prelude's eleven defs return `Str`, `Bool`, `I64` or a type variable (`lib/prelude/prelude.chiral:44-182`) and take no product, and `lib/ports/stdio.port` holds externs only. Phase 58's corpus holds roots importing `lowering/compile-all`, `surface/parse` and `text/matcher` (grep of the `compiles` rows of `tools/test/samples/e39/corpus.tsv`) | constrains: this element moves some images and leaves the pool of a fact-free program byte-identical. Step 2 re-records `corpus.tsv` with `tools/test/effect-row.sh --record`, only `elf-sha256` moving and only on roots whose closure holds a fact; Phase 61's `Q` and Phase 25's R6 are read before and after as negative controls and stay green with no re-pin. Either reddening stops the run: the pass changed a pool with no fact |
| the allocation sites | `sites` reads `lea rcx,[rax+sz]` | `tools/bench/crypto-kernel.sh` counts `48 8d 88` and the size as a little-endian `imm32` (`:150-155`), two per site | agrees: the judge counts the same seven bytes in an ELF it reads |
| `heap-allocated` in a typed pool | not stated | the extern `heap-allocated : (=> Unit I64)` (`lib/ports/process.port:36`) is a crossing to `nb-heap-allocated` (`lib/lowering/tal/crossing-wraps.chiral:57`) | agrees: a hand-built typed pool reads the arena by an `i-prim` on that name, and the generator's fixtures use it |
| the namespace | new names are free | `lib/typing/kernel.chiral:1389-1415` defines `ub-at`, `ub-ents` and four more `ub-` names inside the compiler's closure; a grep of `lib/` and `prog/` finds no `ux-` name, no `unbox` name and no `p-unbox` | constrains: the module's names carry the prefix `ux-`, its entry is `unbox-pool`, and step 1 re-greps them against every root that imports `compile-back` |

- **Constraints carried into §3:** the pass sits between `prune-fix` and `fp-nfns` at both
  entries; `back-program-x`, `lower-defs` and `back-program` take `entry`; dispatcher names
  come from `disp?`; `p-unbox` is `E280`'s fifth constructor, off at step 1 and shipped at
  step 2; candidates are `dc-cell` with one constructor; workers renumber through
  `rmap-block`; `compile-back` re-erases only what the pass changed; no second `fold`; no
  guard; the census checks pass outputs under a `CEnv` read off the output; `corpus.tsv`
  re-recorded, `Q` and R6 held green; `ux-` names.
- **Refusals:** none. Every target admits Shape A.

## 3. Change plan (ordered, commit-sized)

Two commits of compiler source and two promotions, then the gate. Step 1 builds the pass off;
the grade between steps 1 and 2 reads it on; step 2 ships it.

### Step 0: re-checks, no commit

- `docs/elements/ledger.md` reads `built` for `E263`, `E265`, `E266` and `E280`, and their
  forms are in the files: `i-call`'s `dsts`, `t-ret`'s `srcs`, `TFn`'s `rets` in
  `ssa.chiral`; `data-class` and `class-of` in `erase.chiral`; `tail-pair` with no budget in
  `lib/lowering/mach/tail-area.chiral`; `Pass` and `pass-on?` in
  `lib/lowering/passes.chiral`; `pass-set.sh --grade` runnable. Any absent stops the run.
- `E267`'s state read; §4 row E6 is in scope exactly when it is built.
- Phase 92 free: no `run_phase 92` in `tools/test/run-tests.sh` and no SPEC, arc or record
  naming it (72 to 90 claimed, 91 by `docs/elements/specs/E268-allocation-grid-every-alloc-instance-SPEC.md:129`).
  If taken, the next free number, stated in step 3's commit.
- Every line cited in §2 re-read; a moved line re-pinned in the commit.
- The `ti-call` targets under `lib/lowering/tal/` re-grepped: every one begins `nb-`.
- The gate-check baseline saved: the suite, ledger-lint and the lens check. Phase 25's R6,
  Phase 58's N61 and Phase 61's `Q` read green into it.
- With the promoted binary, each run through `bin/chirality` or `tools/contain/contain.sh -m
  1024 -t 900`, one at a time: the §4 E subjects compiled and run, each figure recorded
  (the pass-off reading, which is E1's and E2's mutant run); `tools/bench/crypto-kernel.sh
  alloc` and `sites` recorded; `prog/e265-self-heap.prog` built and fed the compiler's
  blob, its `heap-allocated` figure recorded; the self-compile's wall time, best of five;
  `prog/optimizer-census.prog`'s output saved.

### Step 1: the pass, its seats and its census, switched off

- **Target:** new `lib/lowering/upper/unbox.chiral`; `lib/lowering/passes.chiral`;
  `lib/lowering/compile-back.chiral`; `lib/lowering/compile-all.chiral`;
  `prog/e259-region-buffer.prog`; `prog/optimizer-census.prog`.
- **Change:**
  - `unbox.chiral`, importing `prelude/prelude`, `prelude/map`, `lowering/tal/ssa`,
    `lowering/tal/erase` and `lowering/upper/optimize`, every top-level name prefixed
    `ux-` but its entry:
    - `ux-product : (List DData) -> TalTy -> (Maybe DCtor)`, the candidate test of §2.
    - the site index: one walk over every TFn answering, per callee name, its direct call
      sites (caller, `dsts`, `srcs`, whether the call is the tail pair, whether the caller
      is opaque), held in a `Map Str` from `prelude/map`.
    - the register summary: per TFn, for each register of candidate type, its definition
      (`i-con`, a call's `dst`, a parameter) and whether every use is a `tt-case`
      scrutinee, an argument at a position, or a `t-ret` source, with each position named
      so the fixpoint can read it against `FLAT`.
    - the facts: `RET(f)` and `FLAT(f, k)` as the design states them (`:233-255`), the
      returned parameter read through every call site, one tail call away included
      (`:239-246`), and a fact kept only while one site gains (`:296-298`). Every
      candidate starts true; a worklist removes a fact that fails and enqueues the facts
      that read it; each fact leaves at most once. Excluded from candidacy: the entry,
      every opaque name, and `f` when `f$w` names a pool TFn.
    - the worker: `f$w` with `rets` the `ftys` when `RET(f)`, each `FLAT` parameter
      replaced by its `ftys`, the body renumbered through `rmap-block`, each `tt-case` on an
      unboxed register replaced by its branch under the renaming (or its default where the
      constructor has no branch), and each return of an unboxed register made a `t-ret` of
      its fields.
    - the call site: in every TFn but the opaque ones, a call to `f` becomes a call to
      `f$w`; an unboxed result binds fresh `dsts`, and a result needing a box binds them and
      is followed by the one `i-con` the callee ran; a boxed argument at a `FLAT` position is
      taken apart by a `tt-case` split before the call; an unboxed `i-con` is deleted.
    - the wrapper: `f` with its own signature, a `tt-case` on each `FLAT` parameter, the
      call to `f$w`, and the `i-con` when `RET(f)`, the call left as the tail pair when not.
    - the drop: a wrapper that no output TFn calls and whose name differs from the entry
      leaves.
    - `unbox-pool : (List DData) -> Str -> (List Str) -> (List TFn) -> UxR`, the datas, the
      entry, the opaque names and the pool, answering `(ux-out (fns (List TFn)) (changed
      (List Str)))`: the output pool and every name rewritten or made.
  - `passes.chiral`: `(p-unbox)` after `(p-param)`, `pass-tag` 4, its header line naming
    the seat. `shipping-passes` unchanged.
  - `compile-back.chiral`: `(import "lowering/upper/unbox")`; `unbox-pairs : (List DData)
    Str (List (Pair TFn NFn)) -> UPR`, running `unbox-pool` with the opaque names
    `(filter disp? (fp-names pairs))`, erasing each changed TFn with `erase-fn`, keeping
    every other pair, answering `(upr-ok pairs)` or `(upr-err m)` with `m` naming the TFn
    and the erase reason; `lower-defs` and `back-program-x` take `entry` after `ps` and
    apply `unbox-pairs` to `pruned` when `(pass-on? ps (p-unbox))`, `upr-err` answering
    `br-err` (in `back-program-x`, `(pair (br-err m) nil)`); `back-program` takes `entry`
    and passes it; the `declare`s with them; the header above `opt-tfns` gains one paragraph
    naming the pool seat and its switch.
  - `compile-all.chiral`: `ca-round`'s `back-program-x` call (`:39`) passes `entry`.
  - `prog/e259-region-buffer.prog:150`: `back-program` takes `"compile-main"`.
  - `optimizer-census.prog`: after its per-def loop, the pool run at `oc-passes`
    (`lower-pool`, `prune-fix`, and `unbox-pool` when `p-unbox` is on), each changed TFn
    and its source TFn checked by `ck-fn` under one `CEnv` whose `fns` are the output
    pool's signatures, printing `unbox changed=<n> made=<n> dropped=<n> ok=<n>
    refused-new=<n>` with `refused-new` the outputs refused whose source was accepted, and
    `unbox-err <tfn> | <msg>` per such output. The header (`:4-8`, `:30-32`) states the
    pool run. `(chk-err (msg Str))` (`diag.sh:250`'s needle) and `oc-passes`'s line keep
    their text.
- **Order inside the step:** edit; re-grep the `ux-` names and `unbox-pool` against the
  closures of `prog/compiler.prog`, `prog/optimizer-census.prog`,
  `prog/e259-region-buffer.prog` and every root importing `lowering/compile-back`; the BUILD
  RULE in full ([[working-discipline]]), `C1` from the promoted binary, `C2`, `C3`, a
  non-empty check before every `cmp`, a stop at `C4`. The pass is off, so emission is
  unchanged and `C1 == C2` is the expected first agreement
  (`docs/definitions/working-discipline.md:35-41`). Before promote, each by `cmp` after a
  non-empty check: the compiler's blob compiled by step 0's promoted binary and by `C2`,
  byte-identical; the suite beside step 0's baseline with every phase as it was, N61, `Q`
  and R6 green; the census output equal to step 0's but for the new `unbox` line, which
  reads `changed=0`. Then promote.
- **Size:** about 400 lines of `lib/`: `unbox.chiral` about 360 (the predicate and site
  index 50, the register summary 50, the fixpoint and worklist 85, the worker 70, the call
  site 70, the wrapper and drop 35), `compile-back.chiral` about 35, `passes.chiral` 3,
  `compile-all.chiral` 1; the census about 45; the probe 1. L. The design sized about 330
  for the module with a guard of about 15; the guard is gone, and the worklist, the opaque
  set and the entry are added.
- **Commit:** one, by pathspec, naming `C1 == C2` and the unchanged checks.

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]]: build-new, test, promote, generations from the same blob until two
> consecutive agree, a non-empty check before every `cmp`, a stop at `C4`. A comment-only
> edit counts.

### The grade, between step 1 and step 2, no source change

- `tools/test/pass-set.sh --grade 'p-fold p-peep p-unbox'` over the whole suite, through
  `tools/contain/contain.sh` as the tool runs it (`E280` SPEC `:226-235`). It must read:
  agreement by `G4`; every `phase <n>` tally equal to the shipping series'; no `differs`
  line over `sweep.txt`; the census line `refused-new=0`. Recorded in
  `records/emitted-speed-arc.md` with the commit, the host and the wall time. Any other
  reading stops the run before step 2: the pass is graded as a defect, and the fix is a
  new step 1 commit graded again.

### Step 2: ship it

- **Target:** `lib/lowering/passes.chiral`; `tools/test/samples/e39/corpus.tsv`;
  `tools/test/opt-census.sh`.
- **Change:**
  - `passes.chiral`: `shipping-passes` becomes `(cons (p-fold) (cons (p-peep) (cons
    (p-unbox) nil)))`.
  - `corpus.tsv`: re-recorded by `tools/test/effect-row.sh --record` with the candidate as
    `CHIRALITY_COMPILE`; the diff moves only the `elf-sha256` column, and only on roots whose
    closure holds a fact. A moved blob hash or observation stops the run.
  - `opt-census.sh`: the `unbox` line pinned at the candidate's figures with
    `refused-new=0`, one row reading it, and mutant MU (`unbox-pool` answering its input
    unchanged) predicted red at that row alone; the existing pins re-read and left as they
    are, since the per-def census does not see the pool.
- **Build:** the BUILD RULE in full. Emission changes for the compiler's own functions, so
  the first agreement is `C2 == C3`, and `C1 != C2` on its own reports a correct build.
- **Before promote:** the suite beside the baseline with every subject's output unchanged,
  N61 green against the re-recorded corpus, `Q` and R6 green with no re-pin; the bench's
  `alloc` and `sites` re-run on the same host block as step 0's, `sD` at 0 B; the self-heap
  root rebuilt by the candidate and fed the same blob, its figure at or below step 0's; the
  self-compile's wall time, best of five, `C0` and `C3` interleaved. All of it recorded in
  `records/emitted-speed-arc.md` beside step 0's figures, the bench run as requirement 4's
  re-run after this element (`docs/arcs/emitted-speed-arc.md:275`). A self-heap figure above
  step 0's stops the run unpromoted: some path built more cells. The design sets no bar on
  compile time (`:323-327`), and the figure is recorded as its first measurement.
- **Size:** 3 lines of `lib/`, the re-recorded corpus, about 15 lines of `opt-census.sh`. S.
- **Commit:** one, by pathspec, naming `C2 == C3`, the grade's record row, `sD`'s two
  figures and the self-heap pair.

### Step 3: Phase 92

- **Target:** new `prog/e264-unbox.prog` (the generator), new `prog/gate-unbox.chiral` (the
  judge), new `tools/test/unbox.sh` (the driver), new `tools/test/samples/e264/` (the E
  subjects and the chacha root), one line of `tools/test/run-tests.sh`,
  `docs/elements/ledger.md:517`, the roster row `docs/arcs/emitted-speed-arc.md:329`.
- **Change:** §4's rows and mutants. The generator imports `prelude/prelude`,
  `lowering/tal/ssa`, `lowering/tal/check`, `lowering/tal/eval`, `lowering/tal/erase`,
  `lowering/upper/unbox`, `lowering/compile-front`, `lowering/compile-back` and
  `lowering/compile-emit`. It builds the U fixtures as typed pools, runs `unbox-pool` on
  each, prints the facts, the output signatures, each output TFn's `ck-fn` verdict and
  each function's call and prim trace before and after, and emits the original and the
  rewritten pool of each U fixture that has an entry through `erase-fn` and `emit-elf-m`;
  it then reads the chacha root's blob on stdin and runs `compile-front`, `lower-pool`,
  `prune-fix` and `unbox-pool` on it for the L rows. It is built as `compile-main` through
  `tools/test/judge.sh`'s `judge_blob` (`:45`). The judge, built by the promoted binary
  through `judge_build` (`:51`), imports `prelude/prelude`, `prelude/string`,
  `ports/stdio` and `evidence/gate-judge`, reads the lines on stdin, runs every ELF itself
  through `gj-run` with its own deadline, and counts site bytes in the ELF files it reads,
  so its closure holds no module it judges (`records/author-calls.md:545-547`). The driver
  builds the generator and each generator mutant over a scratch `lib/` with one edit refused
  unless its needle matches once in `unbox.chiral` (`tools/test/region-buffer.sh:59-67`'s
  `edit`), compiles each E subject with the compiler under test, runs nothing itself, and
  runs the judge under `ulimit -s 8192`. `run_phase 92 "product unboxing across direct
  calls (E264)"   unbox.sh` after the last `run_phase` line, staged alone. Ledger and roster
  rows to `built`, the phase named.
- **Size:** generator about 320 lines, judge about 220, driver about 120, the E subjects
  and the root about 90. M.
- **Build:** no compiler source changes. The step resolves `prog/compiler.prog`'s blob before
  and after, checks both non-empty and `cmp`s them equal, and leaves step 2's promoted binary
  in place.

## 4. Conformance gate

- **Baseline:** Phase 92 does not exist. Step 0 reads, on the promoted binary: `sD` at
  4,696 B per block (design `:72-77`, unchanged by `E263`, `E265` and `E266`, none of which
  removes a fielded cell of two fields or more); `sA`'s ELF with seven 40 B sites and three
  136 B sites against six and none for the closure without `crypto/chacha` (`:79-87`).
- **Expected:** Phase 92 green with every row `ok` and each mutant's red set as predicted.
  - **U, the pass on typed pools**, each fixture built by hand over the datas `P` (one
    constructor of two `I64` fields), `L` (one constructor holding a `P` and an `I64`), `O8`
    (one constructor of eight `I64` fields), `S` (two constructors of one field each) and
    `W` (one constructor of one field). An ELF row runs the original pool's ELF and the
    rewritten pool's, each looping 1,000 times between two `heap-allocated` reads unless
    stated, and reads checksum and allocation from both.
    - U1 `mk(a, b)` builds a `P`; `use(x)` cases `mk`'s result at once: `RET(mk)`, `mk$w`
      returning two words, `use` binding two `dsts` with no `tt-case`, `mk` absent;
      checksums equal, the rewritten allocation 0 B against 24,000 B.
    - U2 U1 with `mk` writing one byte through `put` before it builds, and `box(x)` storing
      `mk`'s result in an `L`: `box`'s body holds the call to `mk$w` and then exactly one
      `i-con P`; allocation equal to the original's in `box`'s loop; output bytes equal,
      one byte per call.
    - U3 `pick(l)` takes `L` apart and returns its `P` field on one arm and `mk`'s result
      on the other, and its caller stores the result in an `L`: `RET(pick)` false, `pick`
      unchanged, allocation equal.
    - U4 `step(o)` takes an `O8` apart and builds the next; `r(o, n)` tail-calls `r (step o)
      (n - 1)` while `n > 0` and returns `o`; the entry cases `r (init n) 1000000`: `RET`
      and `FLAT` on `step` and `r`, `RET(init)`, `r$w` taking nine words and returning
      eight, its self tail call the pair `(i-call ds r$w a ts) (t-ret ds)` over one list;
      the rewritten ELF runs 1M iterations under 8 MB, exits 0 with the checksum and
      allocates 0 B in its window, where the original allocates 72 B per iteration.
    - U5 U4 with `h(o)` tail-calling `r o 0` and `hk(o)` storing `h`'s result in a list:
      `RET(r)` false, since `h`'s one caller needs a box and `r` returns its parameter;
      allocation equal to the original's.
    - U6 U1 plus `$applyn1` calling `mk` with one `dst`: `$applyn1`'s body unchanged,
      `mk` present as the wrapper, `mk$w` present; the rewritten pool emits and its ELF
      runs with the original's checksum.
    - U7 a pool whose entry `e` returns a `P` that `g` cases: `e` carries no fact and keeps
      its signature and body; `g` unchanged.
    - U8 functions returning `S` and `W`, each cased at once by its caller: no fact, no
      worker.
    - U9 for every fixture, each original function's trace of calls (a `$w` suffix and a
      call through a wrapper read as the original name) and prims, in walk order per path,
      equal to the trace of its rewritten form.
    - U10 `g(l)` takes `L` apart and passes its `P` field to `use2`, which only cases its
      parameter, while another site passes `mk`'s result to `use2`: `FLAT(use2, 0)`, `g`'s
      body a `tt-case` on the field whose one branch calls `use2$w` with both words;
      checksum and allocation equal.
    - U11 `ck-fn` accepts every output TFn of every fixture under a `CEnv` read off the
      output pool, and `erase-fn` answers `xf-ok` for each.
    - U12 `mk2` called only at sites that store its result: no fact, `mk2` unchanged.
    - U13 `sink(p)` passes its `P` parameter to a function that stores it, and a caller
      passes an `i-con` to `sink`: `FLAT(sink, 0)` false; allocation equal.
  - **L, the real pool**, the generator run on the blob of
    `tools/test/samples/e264/chacha-root.prog`, which imports `crypto/chacha` and returns
    `(bget (chacha-block k v 1) 0)` from fixed bytes: L1 the workers `qround$w` (four
    parameters, four results), `dround$w` (sixteen, sixteen), `rounds$w` (seventeen,
    sixteen), `block-init$w` (three, sixteen), `st-add$w` (thirty-two, sixteen) and
    `st-bytes$w` (sixteen, one), and none of the six wrappers left in the output, since no
    dispatcher names them (design census, `:126-127`); L2 `refused-new=0` over that pool.
  - **E, compiled from source by the compiler under test**, subjects in
    `tools/test/samples/e264/`, each run under 8 MB:
    - E1 `sd.prog`, the bench's `sD` (`tools/bench/crypto-kernel.sh:81-86`) frozen at
      1,000 blocks: 0 B in the window, its checksum equal to step 0's.
    - E2 `sa.prog`, the bench's `sA` (`:74-79`) frozen, and `sa0.prog`, the same imports
      less `crypto/chacha` with a `compile-main` returning 0: the judge counts `48 8d 88
      28 00 00 00` equal in the two ELFs and `48 8d 88 88 00 00 00` absent from `sa`'s.
    - E3 `box.prog`, a function returning a two-field product, cased at one site and
      stored in a list 1,000 times at another: the storing loop allocates step 0's figure
      and the checksum is step 0's.
    - E4 `clos.prog`, the same function passed as a value and applied through a
      higher-order function 1,000 times, and its result handed to a polymorphic function:
      checksum and allocation equal to step 0's.
    - E5 `lin.prog`, `(data BH () (bh (n I64) (1 b Backend)))` built by a function from
      `backend-open`'s handle and an `I64`, taken apart at its one call site, the handle
      consumed once by `be-peek` and `backend-close`, as `E265`'s R4 does (`E265` SPEC
      `:324-326`): compiles, prints the base string and exits 0.
    - E6, when `E267` is built at step 0: the neuron bench's read subject at 16 B per read
      (`docs/elements/ledger.md:520`).
- **Named phase:** Phase 92, `tools/test/unbox.sh`, judged by `prog/gate-unbox.chiral`.
- **Mutants, each run:** eleven generator mutants, each the generator rebuilt over a
  scratch `lib/` with one edit to `unbox.chiral`, and the pass-off reading of the E rows.
  - MB, `RET` admitting any returned register of the product type: U3 red (`RET(pick)`
    true, allocation above the original's).
  - MH, the returned parameter read through direct call sites only, the tail-call-away
    clause dropped: U5 red (`RET(r)` true, allocation above the original's).
  - MT, a RET-to-RET tail call rewritten as a site needing a box: U4 red (exit 139 under
    8 MB; allocation above 0 B).
  - MD, a site needing a box emitting its call twice: U2 red (two bytes per call), U9 red.
  - MS, a site needing a box passing the call's first result where the `i-con` stood: U2
    red, U11 red.
  - MW, the drop counting callers outside opaque bodies only: U6 red (`mk` absent, the
    emit refused at the missing label).
  - MA, opaque bodies rewritten like any other: U6 red (`$applyn1`'s body changed, `mk`
    absent).
  - ME, the entry admitted to candidacy: U7 red.
  - MK, `ux-product` testing for one constructor alone: U8 red (a worker for `W`).
  - MG, the gain clause dropped: U12 red (a worker for `mk2`).
  - MF, `FLAT` admitting a parameter passed to a position `FLAT` does not hold: U13 red.
  - The pass-off reading: E1 and E2 under step 0's promoted binary, red with the design's
    figures (4,696 B; seven and six, three 136 B sites), and E6 when in scope at E267's
    40 B per read, recorded in step 1's commit.
  - E3 to E5 are the source twins of U2, U6 and U9. A mutant of the pass reaches a source
    subject only through a compiler build, so their mutants run at the U level, and the
    E rows read that the shipped compiler agrees with the fixtures.
  - Each red set is predicted in the judge and compared, as Phase 61's are.
- **Beside the phase:** every other phase green beside step 0's baseline with every
  subject's output unchanged; N61 green against the corpus step 2 re-recorded; Phase 61's
  `Q` and Phase 25's R6 green with their pins unmoved; `opt-census.sh` green with the
  `unbox` row and MU red at it; the grade's record row present.
- **Done when:** Phase 92 is green with MB, MH, MT, MD, MS, MW, MA, ME, MK, MG and MF each
  reading its predicted red set, the pass-off E readings are in step 1's commit, the grade
  read `refused-new=0` with no `differs` line before step 2, and the promoted binary came
  out of a build that reached `C2 == C3`.

## 5. Residue and links

- **Deliberately unbuilt:**
  - The tail-call guard (design `:287-300`): `E266` lifted the demotion first, as question 6
    conditions (`:435`), and `E266`'s SPEC homes the guard's removal here (`:356-357`).
  - A product in another product's field, behind a closure or at a type variable
    (design `:328-335`); `X2` settled the one-word seam (`emitted-speed-X2.md:389`).
  - A crossing's product result: `E267` (`emitted-speed/X14`) moves `PoolReadR`'s
    construction into the caller, after which this pass reaches it (row E6).
  - A `fold` over the rewritten TFns, and with it the constant a renaming exposes to a
    nullary dispatch; `emitted-speed/X10` holds the next pass adoption, and a revisit of
    this SPEC owns the order when one lands.
  - Requirement 1's two ⚑ notes against the arc's wording (design `:447-463`); the arc row
    amended them (`docs/arcs/emitted-speed-arc.md:256-259`), and nothing here moves them.
  - The erasure bank's shard for the unboxed product, owed since `X2` (design `:55-61`),
    through `doc.py new-bank`.
- **Follow-on:** `emitted-speed/X10`, `emitted-speed/X11`, each wired behind `E280`'s switch
  after this element; `E267`.
- **Related:** [[arcs/parts/emitted-speed-X3]], [[arcs/emitted-speed-arc]],
  [[goals/emitted-speed]], [[benchmarks/crypto-kernel-allocation]],
  [[benchmarks/OPT-CANDIDATES-2026-09]], [[banks/erasure]], [[working-discipline]],
  `records/findings.md` `FD-153`; `E204`, `E256`, `E259`, `E263`, `E265`, `E266`, `E267`,
  `E280`.
