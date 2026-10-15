---
row: crypto-primitives/K74
arc: crypto-primitives
title: the range guard: a pure operation over `I64` taking a limit, a position and a length. It returns the length when `0 ≤ pos`, `0 ≤ len` and `len ≤ lim − pos`, the subtraction taken after the first compare, and otherwise ends through the bounds class's one fail routine, naming itself and the bound that failed. **The problem it solves**: `K73`'s four state-map defs take a byte position and length into a 25-lane state and a source, and a `(cat A)` module has no trap to call (`lib/ports/process.port:13-14`), so a request past byte 200 or past its source's end is cut short or dropped with no signal. The note puts the guard at each def's entry: the state range against 200, the source range against `(blen src)`. **Shape**: a prelude `extern` typed `->`, as `bget` and `bslice` (`lib/prelude/prelude.chiral:97-98`); its lowering is a `native-lib` call through `prim2lib-table` or an inline compare and out-of-line jump as `n-bget`'s (`lib/lowering/tal/erase.chiral:163-165`), chosen after `E176`'s SPEC settles `E204`'s closed library against the class's routine (`lib/lowering/compile-emit.chiral:309-315`). It returns the length so the optimizer's drop of an unused prim (`lib/lowering/upper/optimize.chiral:170`) cannot remove it. It reads positions and lengths alone, public by `K73` decision 10. **First consumer**: `K73`. **Gate**: the in-range edges return their length (`pos + len` = `lim`, `len` 0, `pos` 0); `pos` −1, `len` −1 and `pos + len` = `lim + 1` each end with the class's line and status, naming the guard and the bound; a mutant per compare, red at its row; a row showing it survives the optimizer inside a def whose result is used. Waits on `E176`'s fail routine's own commit, as `K67`'s load does (`docs/decisions/decision-bounds-trap-form.md:141-149`)
kind: primitive
origin: new
req: 3, 5
status: draft
needs-author: []
updated: 2026-10-15
---

# crypto-primitives/K74: the range guard: a pure operation over `I64` taking a limit, a position and a length. It returns the length when `0 ≤ pos`, `0 ≤ len` and `len ≤ lim − pos`, the subtraction taken after the first compare, and otherwise ends through the bounds class's one fail routine, naming itself and the bound that failed. **The problem it solves**: `K73`'s four state-map defs take a byte position and length into a 25-lane state and a source, and a `(cat A)` module has no trap to call (`lib/ports/process.port:13-14`), so a request past byte 200 or past its source's end is cut short or dropped with no signal. The note puts the guard at each def's entry: the state range against 200, the source range against `(blen src)`. **Shape**: a prelude `extern` typed `->`, as `bget` and `bslice` (`lib/prelude/prelude.chiral:97-98`); its lowering is a `native-lib` call through `prim2lib-table` or an inline compare and out-of-line jump as `n-bget`'s (`lib/lowering/tal/erase.chiral:163-165`), chosen after `E176`'s SPEC settles `E204`'s closed library against the class's routine (`lib/lowering/compile-emit.chiral:309-315`). It returns the length so the optimizer's drop of an unused prim (`lib/lowering/upper/optimize.chiral:170`) cannot remove it. It reads positions and lengths alone, public by `K73` decision 10. **First consumer**: `K73`. **Gate**: the in-range edges return their length (`pos + len` = `lim`, `len` 0, `pos` 0); `pos` −1, `len` −1 and `pos + len` = `lim + 1` each end with the class's line and status, naming the guard and the bound; a mutant per compare, red at its row; a row showing it survives the optimizer inside a def whose result is used. Waits on `E176`'s fail routine's own commit, as `K67`'s load does (`docs/decisions/decision-bounds-trap-form.md:141-149`)

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** one pure operation over `I64`, `(range-guard lim pos len)`,
  returns `len` when `0 ≤ pos`, `0 ≤ len` and `pos + len ≤ lim` hold over the
  integers, and otherwise ends through the bounds class's one fail routine
  (`docs/decisions/decision-bounds-trap-form.md` §4), naming itself and the
  bound that failed. It is the guard `docs/decisions/decision-state-map-range-guard.md`
  §4 settles, and `E251`'s four defs call it at entry.
- **Serves:** requirement 3 of [[arcs/crypto-primitives-arc]], *"Correctness is checked by laws and by a differential, beside the vectors"* (`docs/arcs/crypto-primitives-arc.md:107`): a state-map call outside its ranges ends where today it is cut short with no signal, and each bound is a gate row with a mutant. Requirement 5, *"A primitive runs at the floor its target declared"* (`:139`): the guard runs inside `E244`'s per-block absorb (R5a), so it allocates nothing. The roster assigns both (`:1446`).
- **Goal:** [[goals/own-web]], condition 4 (`docs/goals/own-web.md:46`).
- **Consumer.** `E251` alone (`docs/elements/catalog.md:682`; `docs/arcs/parts/crypto-primitives-K73.md:186`, decision 5).

## 2. What the tree holds

Measured 2026-10-15 at `2f481a92`, the tracked `bin/chirality-bin` (sha256
`40100795d95c5d91…`). Reading, plus five probes P1 to P5 run with
`bin/chirality run` under `CHIRALITY_NO_CACHE=1`, each a file with a
`compile-main` def. The probe files are outside the tree.

- **Bank:** [[banks/memory]], Shard 3 (`docs/banks/memory.md:118-132`): the
  bounds-checked pool write, its offset refined to `{I64 | >=0, <n}` and
  discharged at compile time for a literal or guarded offset, a variable bound
  E9 SEEDED. That is the compile-time half, cell J's form, which the note
  defers for the map (`decision-state-map-range-guard.md` §3 (d)). No bank
  holds a run-time range check over integers as a shard. The shards this row
  touches are the settled notes, the prelude's prims, the two lowering routes
  at erase, `E204`'s closed library and the optimizer, below.

| what exists | where | rung | reached by |
|---|---|---|---|
| the guard's predicate, ending, return value and consumer | `docs/decisions/decision-state-map-range-guard.md` §4; the note's §5 seats it as *"a site that ends through the routine, as `K67`'s load is"* | settled, author veto open (`records/author-calls.md:742`) | `E251` |
| the class's ending | `docs/decisions/decision-bounds-trap-form.md` §4: a conditional jump out of line to `E176`'s routine; the line and status are `E176`'s SPEC's (`:106-111`) | settled; `E176` `design`, no SPEC (`docs/elements/ledger.md:318`) | `E250` step 3, this row |
| how a pure prim enters | a prelude `extern` typed `->`: `blen`, `bget`, `bslice` (`lib/prelude/prelude.chiral:96-98`); the `I64` compares `=i`, `<i`, `<=i` (`:64-66`) | IMPLEMENTED | every module |
| route 1 at erase: inline | `op-parse` prims erase to one `en-prim` (`lib/lowering/tal/erase.chiral:159-163`); `bget` to `n-bget` (`:163-165`), lowered by `Mach`'s `bgt` field (`lib/lowering/mach/mach.chiral:43`, `:94`) | IMPLEMENTED | `+`, `<i`, `bget`, `blen` |
| route 2 at erase: a call into `native-lib` | `prim2lib-table` (`erase.chiral:111-143`), read last (`:171-172`). Its 24 entries each take or return `Bytes`, `Str` or a handle (`adopt-fd`, `lib/ports/fd.port:32`); none is an operation over `I64` alone | IMPLEMENTED | `bslice`, `str-cat`, … |
| the prim set the back end admits | `lowerable-prim?`: `op-parse`, `prim2lib`, and `bget`, `blen`, `str-len` by name (`lib/lowering/compile-back.chiral:275-284`) | IMPLEMENTED | `first-nonlowering-instr` (`:287`) |
| `E204`'s closed library | refuses emit when a `native-lib` routine holds a `ti-sys` or calls outside `native-lib` (`lib/lowering/compile-emit.chiral:309-316`), or a `prim2lib-table` target lies outside it (`:333-337`), at `:350-351`. It walks `TInstr` in `native-lib` alone | IMPLEMENTED, gated (phase 37) | every emit |
| the inline site's form | `E250` step 3: two signed compares, a rel32 `jcc` per bound to a label per (operation, bound) pair, 6 bytes a bound under `E176`'s naming forms (i) and (ii); form (iii) a revisit trigger (`docs/elements/specs/E250-byte-order-at-every-load-SPEC.md:72-90`, `:259-285`); emitted code is below `TInstr`, so `E204` does not read it (`:94-99`) | SPECCED, audited | `E251` through `E250` |
| `Mach` | 37 fields, every accessor matching all by position; a new field adds a binder to each (`E250` SPEC:65, F4) | IMPLEMENTED | `emit-core` |
| the encoders | a slot load or store, 7 bytes (`lib/lowering/x64/mach.chiral:87-108`); `enc-jcc`, `0F 8x rel32`, 6 bytes (`:1215-1216`) | IMPLEMENTED | every target op |
| the optimizer's drop rule | `droppable?` drops an `i-prim` whose destination nothing reads (`lib/lowering/upper/optimize.chiral:166-174`, `:170`), inside `dead`; `optimize` is `dead (fold fn)` (`:263`) | written, **not on the shipping path** | `prog/optimizer-census.prog` alone |
| the shipping path's optimizer | `opt-tfns` applies `fold` alone (`compile-back.chiral:243-247`); *"`dead` IS EXCLUDED BY MEASUREMENT"*, it miscompiles (`:222-230`; `docs/elements/ledger.md:135`, E17, EN-24) | IMPLEMENTED | every TFn |
| `fold` on a prim | folds a two-source prim with two constant sources alone (`optimize.chiral:82-93`, `opt-two-srcs` at `:76`); a three-source prim passes through unchanged | IMPLEMENTED | every TFn |
| a name taken in one blob | a second data type of one name is refused at load (`lib/module/loader.chiral:586`); `resolve` reads binders, constructors, data types and globals before prims (`lib/surface/surface.chiral:118-132`); the `Bits` operations' twenty-one names (`docs/arcs/parts/crypto-primitives-K66.md:239`, decision 6) and `E250`'s `load-le`, `load-be`, `store-le`, `store-be` are reserved against any declaration (`docs/decisions/decision-ord-verdict-names.md` §3) | IMPLEMENTED (load); `E245` step 3b SPECCED | every program |
| a reference executor | `E218`, the reference TAL interpreter's op table, `design` (`docs/elements/ledger.md:489`) | DESIGNED | none |

**Probes.**

| # | program | measured |
|---|---|---|
| P1 | `(let (x (bget b 1099511627776)) 7)` over `"abc"`, `x` unread; and P1b, the same with `x` returned | both exit 139, SIGSEGV. The unread read ran |
| P2 | `(let (x (bslice b 0 1099511627776)) 7)`, `x` unread | exit 1, the status `decision-bounds-trap-form.md:98` gives `nb-arena-commit`'s ceiling: the unread `native-lib` call ran |
| P3 | the control, `(let (x (blen b)) 7)` | exit 7 |
| P4 | `(<=i 0 (- lim pos))` at `lim` −2, `pos` 2^63 − 1 | true: the difference wraps to 2^63 − 1 |
| P5 | `(extern range-guard (-> I64 I64 I64 I64))` declared and applied | loads, then `extern does not lower: range-guard` at compile: the name is free and unlowered |

**The name.** `grep -rlw` over `lib`, `prog` and `tools` for `range-guard`,
`guard-range`, `span-guard`, `range-ok`, `range-len` and `span-check` matches
nothing. `in-range` is a def at `lib/typing/kernel.chiral:616`, inside the
compiler's closure, so a prelude extern of that name meets it in every
compiler blob.

**Prior art.** FD-137 (`records/findings.md:4473`): Go's and Rust's compilers
emit a bounds check inline and call a cold out-of-line routine on failure,
the placement `decision-bounds-trap-form.md` §4 adopts. FD-40 §2
(`records/findings.md:638`): Go states a slice's range as one chain,
GOSPEC:4076 "For arrays or strings, the indices are <i>in range</i> if" with
`0 <= low <= high <= len(a)` at `:4077`, each link ordered. Whether a
published compiler removes a bounds-checked access whose value is unused: a
`grep` of `.planning/sources/` for `bounds check hint` and `early bounds
check` matched nothing, and the source is owed (§5, research). One pin held
bears on it, read at audit: LLVM's IR lets a call be assumed to come back
only under `willreturn`, LLVMLANGREF:2526 "either exhibit undefined behavior
or comes back and continues execution", and a call that can end the process
carries no such attribute. No `FD` row reads that pin for this question.

## 3. The delta

- **The operation.** No prelude name, no lowering arm, no `Mach` field. P5
  shows the extern refused at compile.
- **The predicate as the machine computes it.** The note's three conditions
  with `lim − pos` taken after `0 ≤ pos` hold over the integers. Over `I64`
  the difference wraps when `lim` is negative and `pos` large (P4), and then
  any `len ≥ 0` passes. The integer predicate implies `pos ≤ lim`, so a
  fourth compare, `pos ≤ lim` ahead of the subtraction, makes the machine's
  answer the integer one for every `I64` input; after it `lim − pos` lies in
  `[0, lim]`. GOSPEC:4077's chain `0 <= low <= high <= len(a)` implies the
  same link, `low <= len(a)`, by transitivity. The note's cost line,
  *"three signed compares"* (§2 of the note), reads four.
- **The lowering route.** The row deferred it to `E176`'s SPEC settling
  `E204`. §2 shows the two routes sit differently against that settlement,
  so the choice is this design's.
- **The optimizer premise.** The row and the note read the consumption as what
  keeps the guard (`optimize.chiral:170`). On the shipping path no pass drops
  an unread prim (P1, P2; `compile-back.chiral:243-247`), and `fold` passes a
  three-source prim through. The guard survives read or unread today. The
  consumption is what keeps it if `E17`'s `dead` is repaired and wired as
  written.
- **The naming of the bound** among `E176`'s forms, and the gate.

**Verdict:** a real delta: one operation, its inline lowering, three label
pairs in `E176`'s form, and its gate.

## 4. The shapes

The spelling and home are settled by the note (§4, *"a prim enters as a
prelude `extern`"*) and are not a fork here. The lowering is.

### Shape A: a `native-lib` routine through `prim2lib-table`
- **Form:** `nb-range-guard`, a TAL routine in `lib/lowering/tal/bytes.chiral`:
  four compares, each a `ti-tcase` on its `Bool`, the three failing arms a
  `ti-call` to `E176`'s routine, the passing arm `ti-ret len`. One
  `prim2lib-table` row (`erase.chiral:111-143`); `lowerable-prim?` admits it
  through `prim2lib` with no edit.
- **Costs:** about 25 `lib/` lines. Per call, a call sequence of three argument
  moves, `call`, `ret` and the result store, beside the routine's compares,
  unmeasured. **It cannot build until `E176`'s SPEC settles `E204`**: its
  failing arms are the `ti-call` outside `native-lib` that `plib-instr`
  refuses (`compile-emit.chiral:312-315`), cross-lane ask 16.
- **Forbids:** nothing wanted. It is the one `I64`-only entry the table would
  hold (§2), beside `Bytes` and `Str` routines that loop over their operands.

### Shape B: an inline compare chain and out-of-line jumps, `E250` step 3's form
- **Form:** `NInstr` `(n-rguard dst lim pos len)`, `TInstr` `ti-rguard`, a
  `reify` arm, an `erase-prim` arm after `op-parse`'s `(none)` and before the
  `"bget"` test (`erase.chiral:163`), a `lowerable-prim?` arm, `emit-core`'s
  three matches, a `Mach` field `rgd` with its binder on every accessor, and
  `x64`'s `x-rgd`:
  load `pos` to `rax`, `test rax, rax`, `jl` to (range-guard, pos);
  load `len` to `rcx`, `test rcx, rcx`, `jl` to (range-guard, len);
  load `lim` to `rdx`, `cmp rax, rdx`, `jg` to (range-guard, end);
  `sub rdx, rax`, `cmp rcx, rdx`, `jg` to (range-guard, end);
  then `len` to `dst`. Signed compares throughout. The listing target's entry.
- **Costs:** about 85 `lib/` lines, 40 of them `Mach` binders (§6). Per call,
  three slot loads, four compares, a subtraction, four untaken branches and a
  store, about 70 bytes from §2's encoders, unmeasured in an image. No call,
  no allocation. It waits on `E176`'s routine commit and its naming form, as
  `E250` step 3 does, and not on `E204`'s settlement: the jumps sit in emitted
  code, which `E204` does not walk (`E250` SPEC:94-99;
  `decision-bounds-trap-form.md` §5, last bullet).
- **Forbids:** a guard whose site does not know its bound. Each failing
  compare jumps to its own pair's label, so the line names the bound without
  an operand.

### Shape B2: Shape B's site, composed in `emit-core` from `Mach`'s existing fields
- **Form:** Shape B's `n-rguard`, `ti-rguard`, `reify`, `erase-prim` and
  `lowerable-prim?` arms, with no `Mach` field: `emit-core`'s `ti-rguard`
  arm emits `fci pos 0` and `fjc` (`op-lti`, tag 1, a `jl`) to
  (range-guard, pos); the same over `len`; `fcp pos lim` and `fjc`
  (`op-lei`, tag 0, a `jg`) to (range-guard, end); `bin` `op-sub` into `dst`,
  `fcp len dst` and a `jg` to (range-guard, end); then `bini` `op-add dst len 0`.
  `fjc-cc` holds only signed codes (`lib/lowering/x64/mach.chiral:1201-1211`),
  and `x-fjc` is the same 6-byte rel32 `jcc` to a label (`:1221-1225`).
- **Costs:** about 30 `lib/` lines, and none in `mach.chiral` or the listing
  instance. Every slot is loaded per compare: `fci` is 13 bytes (`x-load-rax`
  7, `x-cmp-imm` 6, `:151`), `fcp` 17, `bin` and `bini` about 20 to 24, so
  about 130 bytes a site against Shape B's about 70, unmeasured. The label
  names must be reachable from `emit-core`, which imports no target, while
  `E250` step 3 lists them under `x64` (`E250` SPEC:263-267).
- **Forbids:** what Shape B forbids, and an unsigned jump at the site, which
  `fjc-cc` cannot encode.

### Shape C: a `link-lib` routine reached by its own erase arm
- **Form:** the routine of Shape A placed in `link-lib`, beside the `wrap-*`
  wrappers, and reached by an `erase-prim` arm that emits `n-call` to it
  without `prim2lib-table`.
- **Costs:** Shape A's call and lines, with no wait on `E204`.
- **Forbids:** what `E204` exists to state. Its rule is that a pure prim
  erases into `native-lib` and `native-lib` reaches no crossing
  (`compile-emit.chiral:291-297`, `:333-337`). Routing a pure prim to a
  routine outside the walk steps around that check rather than meeting it,
  and the next pure prim could do the same.

## 5. The call

- **Chosen:** Shape B. It is the form the class already takes at an inline
  site: `decision-state-map-range-guard.md` §5 seats the guard as *"a site that
  ends through the routine, as `K67`'s load is"*, and that load is `E250`
  step 3's compare and out-of-line jump. Two sites that end one way and check
  one kind of predicate take one form (`docs/definitions/design-principles.md:22-23`).
  The guard is arithmetic and compares over `I64`, which the tree lowers
  inline (`erase.chiral:159-163`); `prim2lib-table` holds routines over bytes
  (§2). Go and Rust place the check the same way (FD-137). Shape A is complete
  too and is not refused as a stand-in; it costs a call per guard and a wait
  on a settlement Shape B does not meet. Shape C falls on `E204`'s rule.
  Shape B is not a stand-in for A: whichever way `E176`'s SPEC settles `E204`,
  the inline site is unchanged (`decision-bounds-trap-form.md` §5: the note
  *"holds under either"*), so nothing replaces it later. Checked at audit:
  `pure-lib-offender` walks `native-lib`'s `TIFn`s and `prim2lib-table`'s
  targets alone (`compile-emit.chiral:338-342`, called at `:350`), and an
  `x-rgd` jump sits in the object program's code below `TInstr`. The two ways
  the settlement can go, admitting the class's routine as substrate or a TAL
  ending that lowers to a jump (`decision-bounds-trap-form.md:182`), each
  change what a `native-lib` site emits and neither reaches an `x64` encoder.
  Shape B2 is the same site emitted another way (decision 2).

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Spelling and home | RESOLVED: `(extern range-guard (-> I64 I64 I64 I64))` in `lib/prelude/prelude.chiral`, after `bslice`, arguments `lim pos len` | The note §4 puts it in the prelude as `bget` and `bslice` (`prelude.chiral:97-98`). The bounded thing first, then the position, as `bget` and `bslice` order theirs. The name matches nothing under `lib`, `prog` or `tools` (§2, P5), is none of the `Bits` names `decision-ord-verdict-names.md` §3 reserves (`K66.md:239`; `E250`'s four), and avoids `in-range` (`kernel.chiral:616`). No `b` prefix: no operand is `Bytes`. The line names it `range-guard` |
| 2 | Its lowering | RESOLVED: Shape B, inline, through its own `Mach` field | §5 above. It builds without waiting on `E176`'s SPEC settling `E204`; it waits on `E176`'s routine commit and naming form, as `E250` step 3 does (`E250` SPEC:163-170). Shape A is the one that waits on the settlement. Over Shape B2 (added at audit): B2 saves about 55 `lib/` lines, 40 of them binders, and costs about 60 bytes a site at thirteen `E251` sites on the per-block path, and it moves the label names out of `x64`, where `E250` step 3 puts them (SPEC:263-267), into a module `emit-core` reaches, a change to an audited step for this row's convenience. The binder cost is `Mach`'s positional accessors, which every new field pays (`E250` pays it twice, SPEC:65); its cure is a change to `Mach`'s form and no row's lowering. B2 is complete and stays the fallback if a `Mach` revisit makes fields cheap or the per-site bytes prove immaterial |
| 3 | Whether the optimizer keeps it | RESOLVED: kept, read or unread, on the shipping path | Measured: `opt-tfns` runs `fold` alone (`compile-back.chiral:243-247`, `:222-230`), P1 and P2 show unread prims running, and `fold` passes a three-source prim through (`optimize.chiral:82-84`). Under Shape B the guard is still an `i-prim` above erase, so `droppable?` (`:170`) would drop an unread one if `dead` were wired. The guard keeps the note's form: it returns `len` and `E251` consumes it, at no cost. **So `E251`'s M-DROP is equivalent on the tracked compiler** (`K73.md:289`): with the result unread the guard runs and ends as before. Its SPEC drops it, citing G7 below. `E17` wiring `dead` is a revisit trigger for G7 and for M-DROP. G7's unread row is that trigger made a gate: M-DCE wires `dead` and turns it red alone, so a `dead` that drops the guard cannot land unseen (PRB-122, `records/lenses/problems.md:1714`). Whether a repaired `dead` may drop an unread guard is `E17`'s repair to settle and not this row's; the returned length keeps `E251`'s guards under either answer. `K67` decision 8 let the optimizer drop an unused load, on the ground that a dropped load reads nothing (⚑ 2026-10-15, CP-63: reversed, an unread load is kept while its offset can fail a bound) (`K67.md:196`); that ground does not reach the guard, which reads nothing either way and whose ending is its one observable |
| 4 | How it names the bound | RESOLVED for the site; the form DEFERRED(`E176`) | Three bounds: `pos` (`pos < 0`), `len` (`len < 0`), `end` (`pos > lim`, or `len > lim − pos`). The two `end` compares jump to one label, since with `len ≥ 0` either failure is the request's end past `lim`. Under `E176`'s form (i), three entries; under form (ii), three cold stubs in `x-fin`, 10 bytes each (`E250` SPEC:81-85); the site is the same 6-byte `jcc` under both. Form (iii) is a revisit trigger, as for `E250`. The line does not name `E251`'s calling def or tell its state guard from its source guard; whether a line names its caller is `E176`'s SPEC's (`decision-state-map-range-guard.md` §4) |
| 5 | Four compares, not three | RESOLVED | §3: the integer predicate implies `pos ≤ lim`, and P4 shows the subtraction wrapping without it. The note's predicate is unchanged; its realization over `I64` needs the link GOSPEC:4077's chain implies |
| 6 | Secrecy of the operands | DEFERRED(`crypto-primitives/K68`, `KL1`) | As `K73` decision 10 (`K73.md:191`): every branch reads a position, a length and a limit, none a state or source byte |
| 7 | Shared code with `E250`'s guard | RESOLVED: the labels and `E176`'s entries, nothing more | Both sites jump to (operation, bound) labels in `E176`'s form, so the label helper and the entry list are one mechanism, built by whichever lands first in `E176`'s form (`E250` SPEC:77-80). The compares differ: the load checks a literal width against `blen` in two, the guard three operands in four. A shared compare emitter would tie `E250`'s audited step 3 to this row for no saving |
| 8 | Where the gate runs | RESOLVED | `E208`'s native floor in `E250`'s gate shape (`E250` SPEC:289-303); compiler mutants over a scratch `lib/` under `JB_LIB` and `CHIRALITY_NO_CACHE=1` |

**The gate, for the SPEC to fix.** A raw entry module
`prog/gate-range-guard.chiral`, entry `gate-range-guard-main`, importing
`evidence/gate-judge` and `evidence/expect`, no `extern`; the front end
`tools/test/range-guard.sh` builds and never judges. A child gets no
argument, so each row is a scratch copy of the fixture
`tools/test/samples/e<NN>_range_guard_fixture.chiral` with its `(lim pos len)`
written into a def, as `E250`'s instruments do (SPEC:305-309). An in-range
child prints the returned value and exits 0; a failing child ends through the
routine, and the row reads `E176`'s line and status, naming `range-guard` and
the bound.

| # | row |
|---|---|
| G1 | in range, each returns `len`: (200, 192, 8) → 8, `pos + len = lim`; (200, 0, 0) → 0; (200, 200, 0) → 0; (200, 0, 200) → 200; (0, 0, 0) → 0 |
| G2 | (200, −1, 8) ends naming `pos` |
| G3 | (200, 0, −1) ends naming `len` |
| G4 | (200, 193, 8), `pos + len = lim + 1`, ends naming `end` |
| G5 | (−2, 2^63 − 1, 0) ends naming `end`: the `pos ≤ lim` compare's row, P4's operands |
| G6 | (200, 0, 2^63 − 1) and (200, 2^63 − 1, 1) end naming `end`: no sum is formed |
| G7 | the optimizer: inside a def whose result is used, `E251`'s form, G1's first row returns 8 and G4's ends; inside a def that binds the result and returns 7, G4's operands still end naming `end`, not exit 7 |

**Mutants**, each `prog/compiler.prog` over a scratch `lib/` with one edit to
`x-rgd` or its arm, M-DCE's to `opt-tfns`, every fixture rebuilt, the red set
pinned whole (each set below recounted at audit against G1 to G7):
**M-POS**, the `pos` compare removed: red at G2 alone, which returns 8.
**M-LEN**, the `len` compare removed: red at G3 alone, which returns −1.
**M-PLIM**, the `pos ≤ lim` compare removed: red at G5 alone, which returns 0.
**M-END**, the `len ≤ lim − pos` compare removed: red at G4, at G6's first row,
and at both G7 rows on G4's operands, which return 8 and exit 7.
**M-GE**, the last `jg` made `jge`: red at every G1 row where `len = lim − pos`,
all but (200, 0, 0), and at G7's in-range row.
**M-GE3**, the `pos ≤ lim` `jg` made `jge`: red at G1's (200, 200, 0) and (0, 0, 0).
**M-LE0**, `pos`'s `jl` made `jle`: red at G1's three `pos` 0 rows, at G3 and
at G6's first row, which then name `pos`.
**M-UNS**, `pos`'s `jl` made `jb`: red at G2 alone. After `test` the carry is
clear, so this is M-POS's red set by another edit.
**M-UNS3**, the `pos ≤ lim` `jg` made `ja`: red at G5 alone, where `lim` read
unsigned is 2^64 − 2. The fourth compare's signedness has no mutant: both its
operands are non-negative once the first three pass, so `ja` there is equivalent.
**M-SUM**, the third and fourth compares replaced by `pos + len ≤ lim`: red at
G6's second row alone, whose sum wraps to −2^63 and returns 1.
**M-LBL**, `pos`'s jump to `len`'s label: red at G2's line alone.
**M-RET**, `dst` given `pos`: red at G1's (200, 192, 8), (200, 200, 0) and
(200, 0, 200), and at G7's in-range row.
**M-DROPRG**, the guard's `erase-prim` arm emitting `len`'s move alone: red at
G2 to G6 and G7's two failing rows.
**M-DCE**, `opt-tfns` applying `optimize`, `dead` after `fold`, in place of
`fold` (`compile-back.chiral:243-247`, `optimize.chiral:263`): red at G7's
unread row, which exits 7. Any further red is `dead`'s own defect (EN-24) and
is recorded beside the set. A mutant that survives is a finding against its row.

**Research owed.** One source, which no decision here waits on: a published
compiler's rule that a bounds-checked access whose value is unused still
checks (Go's `encoding/binary` writes `_ = b[7]` as an early bounds check;
unpinned), and an `FD` row reading LLVMLANGREF:2524-2530 (`willreturn`,
§2) beside it. It bears on `E17`'s `dead` repair (§6, residue), not on this row.

## 6. The mint packet

- **Elements: one.** The extern, its lowering and its labels constrain each
  other: the line names the bound only because each compare has its own
  label, and the gate's mutants edit the lowering the extern reaches.
- **Band:** `UNASSIGNED`. The arc holds no reserved block (the bundle's arc
  header), so the mint takes the next free number tree-wide.
- **Catalog row:**
  `| E<NN> | **The range guard: (range-guard lim pos len) returns len when 0 ≤ pos, 0 ≤ len and pos + len ≤ lim, and otherwise ends through the bounds class's one fail routine, naming itself and the bound.** A prelude extern typed (-> I64 I64 I64 I64), lowered inline as E250's load guard is: four signed compares, pos ≥ 0, len ≥ 0, pos ≤ lim and len ≤ lim − pos, the subtraction after the third so no difference wraps, each failing compare a rel32 jump to E176's label for (range-guard, pos), (range-guard, len) or (range-guard, end). Pure, allocation-free, reads positions and lengths alone. Survives the shipping optimizer read or unread, and a wired DCE that dropped an unread one turns its gate red; returns len, so a consumed guard is kept under any DCE. Consumer: E251's four defs at entry | Not built | Go slice range chain (GOSPEC:4076-4078, FD-40); Go and Rust out-of-line bounds routines (FD-137) (OURS) | SH |`
- **Ledger row:**
  `| E<NN> | range-guard | design | the range guard: a pure I64 prelude extern, (range-guard lim pos len) returns len or ends through E176's routine naming pos, len or end; inline lowering, an n-rguard NInstr, ti-rguard, Mach field rgd and x64's four-compare chain, labels in E176's form beside E250's | E176, E250, E204, E17, E208, crypto-primitives/K74, records/author-calls.md:742, docs/decisions/decision-state-map-range-guard.md, docs/decisions/decision-bounds-trap-form.md | SH |`
- **Size:** about 85 `lib/` lines across nine files in the compiler's closure:
  `lib/prelude/prelude.chiral` 1, `lib/typing/erased-nf.chiral` 1,
  `lib/lowering/tal/ir.chiral` 1, `lib/lowering/tal/reify.chiral` 1,
  `lib/lowering/tal/erase.chiral` 5, `lib/lowering/compile-back.chiral` 1,
  `lib/lowering/mach/emit-core.chiral` 3, `lib/lowering/mach/mach.chiral`
  about 40 (one field, a binder on each of 37 accessors, `E250`'s F4 count),
  `lib/lowering/x64/mach.chiral` about 25 (`x-rgd`, its clobbers entry, three
  labels or stubs in `E176`'s form), and the listing instance about 5.
  Estimated against `E250` step 3's 110 lines, which carry two byte orders,
  sixteen pairs and 30 lines of stubs (`E250` SPEC:279-280). The gate about
  360 lines: `tools/test/range-guard.sh` about 60, the fixture about 50, the
  judge about 250, and one `run_phase` line at the next free number. Every
  `lib/` edit owes the build rule; under `E176`'s form (ii) `x-fin` changes
  every image, so the first agreement is `C2 == C3`, as `E250` records (SPEC:276-278).
- **Waits on:** `E176`'s fail routine as its own commit, and `E176`'s SPEC
  fixing the naming form (`decision-bounds-trap-form.md:141-149`). Not on
  `E204`'s settlement.
- **Residue, edits owed elsewhere** (none in this run's write surface):
  - `E251` (`K73.md:289`, `:421-425`): M-DROP is equivalent on the tracked
    compiler; the SPEC drops it and cites G7. `K73.md:186`'s *"an unread prim
    is dropped"* and `:198`'s *"three signed compares"* read: dropped by
    `dead`, which is unwired, and four compares.
  - `docs/decisions/decision-state-map-range-guard.md`: §2's
    *"three signed compares"* reads four, with the `pos ≤ lim` link; §2's
    table row and §4's *"since an unused prim is dropped"* hold of `dead`,
    which the shipping path excludes (`compile-back.chiral:222-230`); §3 (e)'s
    *"an unused one is dropped"* likewise. No elimination moves. A `revisit`
    or `doc-audit` of the note.
  - The roster row (`docs/arcs/crypto-primitives-arc.md:1446`): the lowering
    is no longer *"chosen after `E176`'s SPEC settles `E204`"*, and the
    survives row reads read or unread. The arc file is not this run's.
  - `E176`'s SPEC: three (range-guard, bound) pairs join `E250`'s sixteen in
    its entry list or stubs.
  - `E250` step 3: the label helper is shared with this element; whichever
    builds first writes it in `E176`'s form, and the other reads it. A
    `revisit` trigger for step 3 if this element builds first, and nothing
    owed before: under Shape B the names stay in `x64`, where step 3 lists
    them. If `rgd` lands before `E250`'s `bwr` and `bld`, their binder count
    reads 38 and 39 accessors in place of F4's 37, a count and no decision.
  - `E17`'s `dead` repair (EN-24): `droppable?` drops every unread `i-prim`
    (`optimize.chiral:170`), including those that can end the process, today
    `bslice` and `bget` (P1, P2) and after this element `range-guard`. Wiring
    it as written changes the observable of an unread one. Registered as
    PRB-122 (`records/lenses/problems.md:1714`); G7's unread row and M-DCE
    are its gate here.
  - `E250` (`K67.md:196`, decision 8; `E250` SPEC:64): *"decision 8's drop
    holds by the `i-prim` arm"* holds of `dead`, which the shipping path
    excludes, so an unused load runs today (P1's kind). PRB-122's owner line
    keeps any prim that can end through the class's routine, which reaches
    the load and contradicts decision 8 (⚑ 2026-10-15, CP-63: decision 8 moved, an unread load kept while its offset can fail a bound; the readings agree). One of the two moves when `E17`'s
    repair is designed; a `revisit` of `K67` decision 8 against PRB-122.
  - The note's §4 and the roster row: *"the subtraction taken after the first
    compare so no sum overflows"* does not keep `lim − pos` from wrapping at
    a negative `lim` (P4); the fourth compare does (§3, decision 5).
  - `E218`'s op table, when designed further: `range-guard` joins it.
- **Related:** [[decisions/decision-state-map-range-guard]],
  [[decisions/decision-bounds-trap-form]], [[arcs/parts/crypto-primitives-K73]],
  [[arcs/parts/crypto-primitives-K67]], [[arcs/parts/diagnostics-L5]].

## 7. Design audit, 2026-10-15

`pipeline-audit` at DESIGN level. Bundle:
`python3 tools/pack/pack.py crypto-primitives/K74 --audit design`, at
`f8a2514b`, the tracked `bin/chirality-bin` unchanged (sha256
`40100795d95c5d91…`). Probes re-run on it under `CHIRALITY_NO_CACHE=1`, files
outside the tree. **Verdict: PASS.** No FLAG. Every fix is in place on its
own line.

**Probes, re-run.** P1 and P1b exit 139; P2 exits 1 with no line, the arena
ceiling's status; P3 exits 7; P5 refuses `extern does not lower:
range-guard`. P4 returns true, and a second probe confirms the difference is
2^63 − 1 itself: `−2 − (2^63 − 1)` is `−2^63 − 1`, which wraps. So the
shipping path drops no unread prim, `bget`'s inline read and `bslice`'s
`native-lib` call alike.

**Check 1, citation truth.** Each tree citation opened on its claim:
`compile-back.chiral:222-230` and `:243-247` (`opt-tfns` is `fold` alone),
`:275-284`, `:287`; `optimize.chiral:76`, `:82-93`, `:166-174` with the
`i-prim` arm at `:170`, `:263`; `erase.chiral:111-143` (24 entries, none over
`I64` alone), `:159-165`, `:171-172`; `compile-emit.chiral:291-297`,
`:309-316`, `:333-337`, `:350-351`; `prelude.chiral:64-66`, `:96-98`;
`process.port:13-14`; `fd.port:32`; `mach/mach.chiral:43`, `:94`, 37 fields;
`x64/mach.chiral:87-108`, `:1215-1216`; `loader.chiral:586`;
`surface.chiral:118-132`; `kernel.chiral:616`; `K66.md:239`; `K73.md:186`,
`:191`, `:198`, `:289`, `:421-425`; ledger `:135`, `:318`, `:489`; catalog
`:682`; the arc's `:107`, `:139`, `:1446`; `own-web.md:46`;
`author-calls.md:742`; `findings.md:638`, `:4473`; `memory.md:118-132`; the
`E250` SPEC lines. GOSPEC:4076-4077 holds the chain, which implies `pos ≤ lim`
by transitivity and does not state it as a link: fixed in §3 and decision 5.
§6's residue named a problem row "in the hand-off"; it is PRB-122
(`records/lenses/problems.md:1714`), fixed.

**Check 2, phantom feature.** `grep -rlw` under `lib`, `prog` and `tools` for
`range-guard`, `n-rguard`, `ti-rguard`, `x-rgd` and `rgd` matches nothing, and
P5 shows the extern unlowered. No bank holds a run-time integer range check.
The delta is real.

**Check 3, shape honesty.** A, B and C differ in where the check runs and
what reaches it. Finding: the 40 binders were priced and the form that pays
none was not weighed. Shape B2 is added: the same site composed in
`emit-core` from `fci`, `fcp`, `fjc`, `bin` and `bini`. Decision 2 keeps B on
measured costs: B2 saves about 55 lines and costs about 60 bytes a site, and
moves the label names out of `x64`, where `E250`'s audited step 3 lists them.
The four-compare correction: after `pos ≥ 0` and `pos ≤ lim` pass,
`0 ≤ pos ≤ lim`, so `lim ≥ 0` and `lim − pos` lies in `[0, lim]` with no
wrap, and the fourth compare is the integer `len ≤ lim − pos`. The four
together read `pos ≥ 0 ∧ len ≥ 0 ∧ pos ≤ lim ∧ pos + len ≤ lim` over the
integers. The note's predicate gives `pos ≤ lim − len ≤ lim` from `len ≥ 0`,
so the third conjunct is implied and the two sets agree on every `I64`
input. The three-compare form fails only at `lim < 0`, where P4 shows the
wrap. The encoding: `test` then `jl` reads the sign; `cmp rax, rdx` then
`jg` takes `pos > lim`; `cmp rcx, rdx` after `sub rdx, rax` takes
`len > lim − pos`. All signed, as G5 needs.

**Check 4, decision discipline.** Decisions 1, 2, 5, 7 and 8 cite their
ground. Decision 2's claim that the site is the same however `E176`'s SPEC
settles `E204` holds: `pure-lib-offender` walks `native-lib` and
`prim2lib-table` alone (`compile-emit.chiral:338-342`), and both of
`decision-bounds-trap-form.md:182`'s routes change a `native-lib` site, not an
`x64` encoder; the check is now stated in §5. Decision 3 is measured. Its
unread row had no mutant of its own: M-DROPRG kills it with every other
failing row, so deleting the row would lose nothing any mutant shows. M-DCE
is added, wiring `dead` as written, red at that row alone. Whether a repaired
`dead` may drop an unread guard stays `E17`'s (PRB-122), and decision 3 now
says so, beside `K67` decision 8's opposite reading for a load. Decision 4
defers to `E176`, which is minted. Decision 6 defers to `K68` and `KL1`,
arc rows. Decision 7 is a clean ordering: both sites wait on one `E176`
commit and one naming form, and the helper's home is `x64` under Shape B,
where `E250` step 3 puts it, so step 3 owes nothing now.

**Check 5, mint packet.** One element, and the split reason holds. Band
`UNASSIGNED`, matching the arc. Both rows complete, and every `E#` they name
is minted (`E17`, `E176`, `E204`, `E208`, `E250`). The catalog row's DCE
clause now matches G7.

**Mutants.** Each red set was recounted against G1 to G7, and five were
short: M-END misses G7's two rows on G4's operands; M-GE misses G7's in-range
row; M-GE3 misses (0, 0, 0); M-LE0 misses G3 and G6's first row, which then
name `pos`; M-RET misses two G1 rows and G7's. M-UNS is M-POS by another edit,
since `test` clears the carry; M-UNS3 at the third compare is added, red at G5
alone, and the fourth compare's signedness is recorded as equivalent. G6's
second row had no killer that reaches it alone; M-SUM, the sum form, is
added. After the fixes every row has a mutant: G1 (M-GE, M-GE3, M-LE0,
M-RET), G2 (M-POS, M-UNS, M-LBL), G3 (M-LEN, M-LE0), G4 (M-END), G5
(M-PLIM, M-UNS3), G6 (M-END, M-LE0; M-SUM), G7 (M-END, M-GE, M-RET; M-DCE).

**Prior art.** FD-137 and FD-40, as §2 states. A pin the tree already holds,
LLVMLANGREF:2524-2530 (`willreturn`), bears on the drop question and is
read in §2; the `FD` row is owed research, with Go's `_ = b[7]` idiom,
unpinned. No decision waits on either.
