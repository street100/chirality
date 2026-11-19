---
row: enforcement/N20
arc: enforcement
title: the census: which of the prelude's externs lower to a routine that reads or writes memory at a caller-supplied index, and which of those clamp
kind: tool
origin: new
req: 1
status: audited
updated: 2026-11-19
---

# enforcement/N20: the census of caller-indexed byte access across the prelude's externs

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** the tree holds a committed, re-runnable instrument that names
  every one of `lib/prelude/prelude.chiral`'s externs whose lowering carries a
  caller-supplied value into a byte-cell seat, and states what each one does at
  an out-of-range value. A hand measurement with a date is not the deliverable.
  The instrument is.
- **Serves:** requirement 1 of [[arcs/enforcement-arc]], *"A capability sits at
  ENFORCED, or its ledger row says why it does not"* (`docs/arcs/enforcement-arc.md:42`).
  The open half is the row-says-why half (`:44-48`). A ledger row cannot say why
  a memory-safety capability is not at ENFORCED while the extent of the
  capability is uncounted. `records/bounds-residue.md` BR-05 verified this
  requirement as the one `N20` carries alone beside `N1` and `N4`.
- **Goal:** [[goals/enforcement]], condition 1.

## 2. What the tree holds

Measured 2026-09-10 at HEAD, structurally over the source and behaviourally
against the committed `bin/chirality-bin`.

- **Bank:** [[banks/text]] shard A is the built byte/string floor and its own
  limits line names the unclamped slice. [[banks/memory]] shard 3 is
  `mem-put-checked` (`lib/memory/mem-linear.chiral:26-28`), the refinement
  discipline that already carries a bound for a different carrier.
  [[banks/verification]] is the one that governs this row's deliverable: its
  one-sentence truth (`docs/banks/verification.md:75-78`) is that verification
  here is *"a layered set of independent instruments, each of which can only see
  what is below its branch point, ranked by the provenance of the expectation it
  checks against"*. A census is an instrument and inherits that contract,
  including the mutant rule at `:95-97`.

### The route split: 34 externs, three lowering paths

`lib/prelude/prelude.chiral:59-104` declares **34** externs, re-verified
2026-09-10 by `grep -c '^(extern '`. `erase-prim`
(`lib/lowering/tal/erase.chiral:153-170`) dispatches each name three ways:

| path | count | where | result |
|---|---|---|---|
| `op-parse` | 16 | `lib/lowering/tal/erase.chiral:90-107` | `en-prim`, a register operation. No memory seat |
| inlined by name | 3 | `:160-166`, `bget` / `blen` / `str-len` | `n-bget` / `n-blen`, a machine instruction |
| `prim2lib` | 15 | `:111-139` | `n-call` into a `native-lib` TIFn |

16 + 3 + 15 = 34.

### ⚑ The table and the dispatcher disagree, and the dispatcher wins

`prim2lib-table` carries `(pair "bget" "nb-bget")` at
`lib/lowering/tal/erase.chiral:135` and `(pair "str-len" "nb-blen")` plus
`(pair "blen" "nb-blen")` at `:113`. `erase-prim` tests those three names
**before** it consults the table (`:160-166`), so those three rows never fire on
the lowering path. `grep '"nb-bget"\|"nb-blen"'` over `lib/` and `prog/` returns
their own `ti-fn` headers (`lib/lowering/tal/bytes.chiral:54`, `:57`) and the
two table rows, and no `ti-call`. Both routines are emitted into `native-lib`
(`:636`) as dead entries.

A census keyed on `prim2lib-table` reports `bget → nb-bget`, which is a routine
nothing calls. The real read for `bget` is the inlined `ti-bget` at `:161`. The
row named the two-surface-names-one-routine hazard; this is a second hazard in
the same table, in the other direction.

Four surface pairs share one routine: `str-sub`/`bslice` → `nb-bslice`,
`str-cat`/`bcat` → `nb-bcat`, `str-len`/`blen` → `nb-blen`,
`str->bytes`/`bytes->str` → `nb-id`.

### The population: 7 of 34

A caller-supplied value reaches a byte-cell seat in seven externs, six distinct
routines. Six carry an **index**; `brepeat` carries an **extent** into
`ti-bnew`'s length seat, which is a different seat and a different failure.

| extern | prelude | route | routine | seat | at a small out-of-range value | at a far one |
|---|---|---|---|---|---|---|
| `bget` | `:97` | inline | `ti-bget`, `erase.chiral:161` | idx, arg 1 | returns a value, exit 0 | SIGSEGV, exit 139 |
| `str-sub` | `:83` | `prim2lib` | `nb-bslice`, `bytes.chiral:147` | start arg 1, end arg 2 | `(blen (bslice "abc" 0 99))` is **99**; start `-5` gives length **7** | reached through the same seats |
| `bslice` | `:98` | `prim2lib` | `nb-bslice`, same routine | same | same | same |
| `str-find-from` | `:85` | `prim2lib` | `nb-bfind-from`, `bytes.chiral:355` | start, arg 2 | forward `99`: sentinel `-1`, exit 255. backward `-5`: exit **2**, a plausible answer after reading before the buffer | SIGSEGV, exit 139 |
| `unpack-u32` | `:102` | `prim2lib` | `nb-unpack32`, `bytes.chiral:225` | off, arg 1 | returns a value, exit 0 | SIGSEGV, exit 139 |
| `unpack-u16` | `:104` | `prim2lib` | `nb-unpack16`, `bytes.chiral:246` | off, arg 1 | returns a value, exit 0 | SIGSEGV, exit 139 |
| `brepeat` | `:100` | `prim2lib` | `nb-brepeat`, `bytes.chiral:179` | count, arg 1, an extent | n/a | count `-3`: SIGSEGV, exit 139 |

Every behavioural cell was run this session against the committed
`bin/chirality-bin` under `( ulimit -s unlimited; ./bin/chirality run … )`, with
the probe an `(import "prelude/prelude")` and one
`(def compile-main (-> I64 I64) (lam (n) …))`, which is EN-31's method. Exit
codes are the returned `I64` modulo 256.

Five negative controls, all correct: `str-cat` 4, `bcat` 4, `str-eq` 7,
`pack-u32` 4, `str-find` 255.

### ⚑ Zero of the seven clamps

Two routines carry a guard. Both are partial, and neither clamps the
out-of-range index.

| routine | guard | covers | leaves |
|---|---|---|---|
| `nb-bslice` | `(ti-prim 4 (op-lti) 2 1)`, `lib/lowering/tal/bytes.chiral:150` | an inverted range `j < i` yields the empty slice | `j > len` and `i < 0`. The header at `:130-132` states the first exclusion in its own words |
| `nb-bfind-from` | `(ti-prim 6 (op-lei) 5 3)`, `:360` | `start + needle_len <= haystack_len`, returns `-1` | a negative start passes the test and reaches `nb-match`'s `ti-bget` at `:339-340` |

So the row's question *"which of those clamp"* has the answer **none**, and the
answer is not a two-valued one. Two members guard one case each, one of them to
a sentinel rather than to a clamped value.

### A third outcome is already built, in the same tree

`lib/lowering/tal/sys.chiral:1006-1010` states the doctrine: *"A real bounds
violation is a corpse: on size<=0 or off/len out of range the body takes the
arena-fail shape (exit_group(-EINVAL), never returns)"*. `nb-arena-fail-t`
(`:120-122`) is a live `ti-sys 231`, reached by `nb-pool-read` (`:1104`),
`nb-pool-write` (`:1070`), `nb-pool-create` (`:1014`) and `nb-arena-commit`
(`:133`). The outcome set over the tree is therefore at least four: a clamped
value, a sentinel, a silent unrelated value, and process death.

### The rungs, and what re-derives any of this today

| what exists | where | rung | reached by |
|---|---|---|---|
| the 34 extern declarations | `lib/prelude/prelude.chiral:59-104` | IMPLEMENTED | the compiler, every compile |
| `erase-prim`, the route authority | `lib/lowering/tal/erase.chiral:153-170` | IMPLEMENTED | `erase-instr`, `:181` |
| `native-lib`, 28 TIFns as a readable `(List TIFn)` | `lib/lowering/tal/bytes.chiral:813` | IMPLEMENTED | emission |
| `TIFn` / `TCode` / `TInstr` as ordinary data sums | `lib/lowering/tal/ir.chiral:19-49` | IMPLEMENTED | the whole tal path |
| a native census over the compiler's own output | `prog/optimizer-census.prog` (225 L) | IMPLEMENTED | `tools/test/opt-census.sh`, `8 passed, 0 failed` at `38ecdba` |
| the bug class, as one prose cell | `docs/definitions/bug-classes.md:46` | DESIGNED | nothing re-derives the cell |
| the repair for one routine | `E176`, `docs/elements/catalog.md:490` | design | no SPEC exists |
| the two known members, as a record | `records/enforcement-arc.md` EN-31 | measured 2026-09-10 | a hand probe |
| the call-site count for two of the seven, 242 | `records/bounds-residue.md` BR-06 | measured 2026-09-10 | a hand tokeniser |

**Nothing in `lib/`, `prog/` or `tools/` re-derives any row of the census
table above.** `grep -rn 'str-sub\|bslice' tools/test/` returns nine files, every
hit in range (EN-31), and `tools/test/run-tests.sh` reads **`422 passed, 0
failed`**, `94 roots built, 0 failed`, gate PASSED, with all seven members as
measured. ⚑ The `412` this paragraph and §3 carried until the design audit is
`38ecdba`'s reading, inherited from the arc rather than re-run here. Run whole
during the audit: `c86b007` added Phase 32, `mul-widen.sh`, which contributes
`10 passed, 0 failed`, and 412 + 10 = 422. The suite is green and indifferent at
either number, which is the point this paragraph rests on.

### Honest limits of this measurement

- **The domain is the prelude's 34.**
  `grep -rn --include='*.chiral' --include='*.prog' '^(extern '` over `lib/` and
  `prog/` returns **73** externs across 20 files, and `lib/ports/*.port` declares
  **51** more across 9 files. The other 39 here, and all 51 of those, are ports
  and syscall faces and are outside the row's words. ⚑ The extension filter is
  load-bearing and this bullet printed the command without it until the design
  audit: the bare `grep -rn '^(extern '` over the same two directories returns
  **124** across 29 files, which is the two populations summed. The 73 is right
  and the command beside it was not.
- **The routine population is larger than the reachable-from-prelude set.**
  `ti-bget` and `ti-bput` occur **51** times in `lib/lowering/tal/bytes.chiral`
  and **24** times in `lib/lowering/tal/sys.chiral`. Most sit in routines
  (`nb-copy`, `nb-get-u64`, `nb-put-u64`, `nb-cell-i64`, the pool and arena set)
  whose offsets come from `lib/` callers rather than from a prelude extern.
- **The guard reading is structural.** "Two routines carry a guard" was read off
  the `ti-tcase` bodies. It is not a dominance analysis and does not prove that
  no other path reaches the read unguarded.

## 3. The delta

§2 answers the census question for 2026-09-10. That is exactly the artifact the
row refuses: *"Committed, re-runnable, not a session probe."*

1. **No committed instrument enumerates the externs or their routes.** The
   34-name list, the 16/3/15 split and the seven-member population were hand-read
   from three files this session.
2. **No committed instrument takes the outcome column.** Twelve probes were
   compiled and run by hand. They are gone when this session ends.
3. **Nothing reddens when the population changes.** A 35th extern, a new
   `prim2lib` row, a guard added to `nb-unpack32` or removed from `nb-bslice`
   all leave `422 passed, 0 failed` untouched. This is requirement 6's own
   blind spot turned on a class with no gate row, which `enforcement/N21`
   states as a separate row and does not fix here.
4. **The outcome vocabulary exists nowhere as a value.** `docs/definitions/bug-classes.md:46`
   holds one prose cell with a blank element column, and it names one member of
   seven.
5. **Two hazards in the structure are live and unrecorded.** The three inlined
   names whose `prim2lib` rows never fire, and `nb-bget` / `nb-blen` emitted
   dead into `native-lib`. Neither is named in any doc or record before this
   file.

**Verdict:** a real delta, and the delta is an instrument rather than a fact.
The fact is taken above and is a by-product.

## 4. The shapes

The tree does not settle this. `prog/optimizer-census.prog` is a precedent for
one half and covers neither the extern enumeration nor the behavioural half.

### Shape A: a native structural census

- **Form:** one `prog/` root. Reads `lib/prelude/prelude.chiral` on stdin,
  runs `lib/surface/sexp.chiral`'s `read-all-go` (`:261`) over the bytes and
  filters `(extern …)` heads, so the extern list is derived rather than
  hardcoded. For each name it **calls `erase-prim`** with a synthetic operand
  list and reads the `XI` arm (`lib/lowering/tal/erase.chiral:26`): `en-prim` is
  a register op, `n-bget` is the inline read, `n-call fname` names the routine.
  Then it folds `native-lib` (`lib/lowering/tal/bytes.chiral:813`, 28 `TIFn`s,
  an ordinary `(List TIFn)`) with a register-taint fixpoint: parameters
  `0..nparams-1` are tainted, `ti-prim` and `ti-const` propagate, `ti-call`
  propagates into the callee's parameter at the same position, and a hit is a
  tainted register in the index seat of `ti-bget` / `ti-bput` or the length seat
  of `ti-bnew`.
- **Costs:** one new `prog/` root, so Phase 7's sweep goes 94 → 95. Estimated
  260-320 lines on `prog/optimizer-census.prog`'s 225-line basis plus the taint
  fixpoint that file has no counterpart for.
- **Forbids:** it says nothing about what happens at runtime. A `ti-tcase` on a
  tainted register is presence of a branch, and §2 measured that a present guard
  covers one case out of three.
- **Reaches:** the whole population, including members nobody has thought of,
  and it reddens when the extern set or a routine body changes.

### Shape B: a native behavioural probe sweep

- **Form:** one `prog/` root reading a case index on stdin and dispatching a
  `case` over one call per arm, plus a bash gate that compiles it once and runs
  it N times, recording exit code and stdout per case. EN-31's method, promoted
  from a session probe to a committed pair. The separate process per case is
  required: a bounds violation is SIGSEGV and takes the process with it.
- **Costs:** one new root, 60-90 lines, plus the gate. Phase 7 goes 95 → 96 if
  taken beside A.
- **Forbids:** it cannot enumerate. Every case is a name somebody already wrote
  down, so the instrument is blind to the member it was not told about, which is
  the precise failure `enforcement/N18`'s *"two measured entries out of an
  unmeasured set"* records.
- **Reaches:** the outcome column exactly, over the four-value set §2 measured.

### Shape C: a Python tool under `tools/`

- **Form:** a text reading of `prelude.chiral`, `erase.chiral` and
  `bytes.chiral`.
- **Costs:** cheapest to write and it adds to a set the tree is deleting.
  Requirement 5 of [[arcs/enforcement-arc]] measures 12,671 lines outside the
  language against 782 native, and [[goals/self-tooling]] is the goal removing
  them.
- **Forbids:** a text reading of `erase-prim` is the naive reading §2 measured
  wrong twice: the table says `bget → nb-bget` and the dispatcher inlines, and
  two surface names share `nb-bslice`. A regex over `prim2lib-table` reproduces
  both errors.

### Shape D: a record row alone

- **Form:** §2's table written into `records/bounds-residue.md` with its date and
  citations, no instrument.
- **Costs:** zero. It is what this file already contains.
- **Forbids:** nothing reddens. The row's own words rule it out.

### Shape E: A and B as one layered element

- **Form:** both roots plus one bash gate. The structural half names the
  population and the routes; the behavioural half measures what each member
  does; the gate asserts that the two halves agree on the membership list and
  pins the outcome per member. A member the structural half finds and the
  behavioural half has no case for is a red row.
- **Costs:** two roots, Phase 7 goes 94 → 96, plus the gate.
- **Forbids:** it still does not prove a guard correct, and it does not repair
  anything. `E176` keeps `nb-bslice`'s repair whole.
- **Reaches:** both halves of the row's sentence. Neither A nor B alone does.

## 5. The call

- **Chosen: Shape E.** The row asks two questions in one sentence and §4
  measures that no single instrument answers both. A enumerates and cannot
  observe; B observes and cannot enumerate.
  [[banks/verification]] `:75-78` is the citation: verification here is a
  layered set of independent instruments each seeing only what is below its
  branch point, and the two halves branch at different stages. A reads the
  lowering; B reads the running ELF. The gate's expected values live in its
  native judge over both (⚑ in bash until the 2026-11-19 design audit; `records/author-calls.md:546`),
  which is the rank the same bank's `:95-97` requires of a gate row that must be able to fail.

### ⚑ How the instrument survives both answers to the clamp-against-trap call

The outcome column is **the observed behaviour at an out-of-range value**, over
a closed four-value set §2 measured in the tree: a clamped value, a sentinel,
a silent unrelated value, and process death. It is not the predicate *"does this
clamp"*.

- If the author rules **clamp**, the target reading for every member is
  `clamped value` and the instrument prints the same column.
- If the author rules **trap**, the target reading for every member is
  `process death`, `nb-arena-fail` is the built shape it names
  (`lib/lowering/tal/sys.chiral:120-122`), and the instrument prints the same
  column.

Under either ruling the gate pins whatever the ruling makes the target and
reddens on every member that has not moved. A census whose column read
*"clamps / does not clamp"* would be asking the wrong question under one of the
two answers. This one is not.

### This row's own questions

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Is the domain the prelude's 34 externs or all 73 in the tree | RESOLVED | The row's own words are *"the prelude's externs"*. §2's honest limits record the 39 outside it and the 75 `ti-bget`/`ti-bput` sites the extern reach does not cover |
| 2 | Does `brepeat`'s extent belong in the same census as the six indices | RESOLVED | Yes, in its own column. The row's subject is a caller-supplied value reaching a memory seat, and `ti-bnew`'s length seat is one (`lib/lowering/tal/ir.chiral:26`). §2 measured `(brepeat b -3)` as SIGSEGV, which is the same failure through a different door |
| 3 | A native `prog/` root or a Python tool under `tools/` | RESOLVED | Requirement 5 of [[arcs/enforcement-arc]] and [[goals/self-tooling]]. §4 Shape C also measures the text reading as wrong on this specific structure |
| 4 | Does the instrument hardcode the extern list | RESOLVED | No. `lib/surface/sexp.chiral:261` reads `Bytes` and `prog/prose-lint.prog:42` is the precedent for a root reading source on stdin, so the list is derived and a 35th extern reddens the gate |
| 5 | Does this element repair anything | RESOLVED | No. `E176` owns `nb-bslice`'s repair and `docs/arcs/parts/diagnostics-L5.md` §6 already sizes that phase. This element measures and asserts |
| 6 | Whether requirement 6 should quantify over bug classes rather than gate rows | DEFERRED | `enforcement/N21`, which states it as its own row |
| 7 | Which element owns the four members this census adds | DEFERRED | `enforcement/N19` holds the instruction-level obligation and `enforcement/N18` the carrier. This row buys the number and assigns no repair |

### Author calls carried, and none answered here

Neither blocks this row, because §5's chosen shape is invariant under both
answers. ⚑ **2026-09-18: the first is ruled and the second is still
`unreviewed`.**

| call | where | bearing |
|---|---|---|
| **Which arc owns the bounds class** | `records/author-calls.md:85`, `ruled` | **RULED 2026-09-18 by the author: BOTH.** *"probably can give to enforcement and diagnostics its really part of both realistically"*. It did not go against enforcement, so **this row does not move and keeps its id**, and the instrument and its contents do not change, which is what the conditional said either way. ⚑ The underlying split, diagnostics owning the ROUTINE and enforcement the JUDGMENT AND THE GATE, is the register row's derivation from the call's two readings and not the author's words. ⚑ The region half is not ruled: `E22` and `E41` stay unseated. This cell cited `:363` until this pass, which is a different section |
| **Is a clamp an enforcement outcome, or does it discharge the class by hiding it** | `records/author-calls.md:364`, and `docs/arcs/parts/diagnostics-L5.md:520` question 9 | Decides what `docs/definitions/bug-classes.md:46` may read after `E176` builds. The ⚑ block above states how this instrument prints the same column under either ruling |

`records/author-calls.md` was outside this run's write surface and no row was
added to it. This design opens no new author call.

## 6. The mint packet

- **Elements:** one. The structural half and the behavioural half constrain each
  other: the gate's central assertion is that the two membership lists agree,
  and a list agreeing with itself is the common-mode expectation
  [[banks/verification]] `:592-593` names as no expectation at all. Splitting
  them into two elements puts that assertion in neither.
- **Band:** `UNASSIGNED`. The arc's `E184-E189` band is spent and
  `docs/decisions/decision-lane-split.md:327` bars two focuses minting from one
  band concurrently. Per [[decisions/decision-work-ids]] and the 2026-09-06
  ruling that a band is advisory, the mint step assigns the number.
- **Catalog row:**
  `| E198 | **The caller-indexed byte-access census: which of the prelude's 35 externs carry a caller-supplied value into a byte-cell seat, and what each does out of range** | Not built. Two committed producer roots, a shell front end and a native judge on `E208`'s floor (`records/author-calls.md:545-547`), registered at the first free suite phase. The structural root derives the extern list from `lib/prelude/prelude.chiral` through `lib/surface/sexp.chiral`, calls `erase-prim` (`lib/lowering/tal/erase.chiral:267`) per name to read the route off the `XI` arm rather than off `prim2lib-table`, and folds `native-lib` (`lib/lowering/tal/bytes.chiral:804`) with a register-taint fixpoint whose hit is a caller-supplied value in the index seat of `ti-bget` or `ti-bput` or the length seat of `ti-bnew`, or a caller-supplied buffer read on a call chain that takes no `ti-blen` of it. The behavioural root is EN-31's probe method committed: one case per member and range side, one process per case, the outcome read from the exit status and the `bounds:` line, never from a value the probe read. The judge holds each member's outcome in a residue per `docs/decisions/decision-census-gates.md`: a member whose outcome is not the ruled trap (`records/author-calls.md:96-98`, exit 70 through `E176`'s `nb-bounds-fail`) is an entry with its routine's `file:line`, its outcome and its owning row, and the gate blocks on an unlisted member, a stale entry and an entry with no owner. Measured 2026-09-10: **7 of 34** externs carry a caller-supplied value to a byte-cell seat, six an index and `brepeat` an extent, over six routines, and **zero of the seven clamps**. Measured 2026-11-19 at `e14e8287`: 35 externs and an eighth member, `bover`, whose `nb-bover-go` reads the `Pix` at constant offsets 0 to 3 (`bytes.chiral:676-739`) with no `blen` of it, and a 1-byte `Pix` returns a silent value. Two carry a partial guard: `nb-bslice` on the inverted range alone (`bytes.chiral:150`), `nb-bfind-from` on the forward direction alone, to a `-1` sentinel (`:359`). The traps are owned by `E176` (`str-sub`, `bslice`), `diagnostics/L7` (`bget`), `E302` (`str-find-from`'s negative start, refused by type) and `diagnostics/L8` (`unpack-u32`, `unpack-u16`, `brepeat`, `bover`); `E314` holds the `nb-bslice` pair's call sites (`records/bounds-census.md`). | `OURS`; the census `records/enforcement-arc.md` EN-31 could not size | SH |`
- **Ledger row:**
  `| E198 | bounds-census | design | **The caller-indexed byte-access census over the prelude's 35 externs.** Requirement 1 of [[arcs/enforcement-arc]] cannot say why the capability is not at ENFORCED while its extent is uncounted. Two producer roots, a shell front end and a native judge on `E208`'s floor, with a residue per `docs/decisions/decision-census-gates.md`; measures and asserts, repairs nothing. `E176` owns `nb-bslice`'s trap, `diagnostics/L7` `bget`'s, `E302` `str-find-from`'s negative start and `diagnostics/L8` the rest; `E314` holds the `nb-bslice` pair's call sites, and `L7` and `L8` take this census's members as their population. | `enforcement/N20`, EN-31, EN-93, BR-06 | SH |`
  Category **MEM**, which owns byte cells per the legend at
  `docs/elements/ledger.md:63`. `E176` sits in **VAL** under module `string`
  (`:312`), and a census over the lowering rather than over one surface function
  is MEM's.
- **Size:** 4 new files and one residue file, 2 rows edited. ⚑ This bullet read 3 new files with a bash gate until the 2026-11-19 design audit;
  `records/author-calls.md:546` ruled that no new gate is written in shell, so the judgment moves to a native judge on `E208`'s floor.
  - `prog/<census>.prog`, 300-380 L, the structural producer. Basis:
    `prog/optimizer-census.prog` is 225 L for a fold of comparable shape over
    the compiler's own output; this adds the sexp filter, the taint fixpoint and its base-seat clause.
  - `prog/<probe>.prog`, 70-100 L. Basis: a `case` over one call per member and
    range side, §2's twelve arms plus `bover`'s.
    It returns a constant and prints nothing it read (the position table at the end).
  - `tools/test/<census>.sh`, about 160 L, the shell front end: builds both producers and the
    judge with the promoted binary, runs one process per case, records each case's status in a
    file it names. Basis: `tools/test/guard-audit.sh`, 163 L, Phase 116's front end.
  - `prog/gate-<census>.chiral`, about 330 L, the native judge, with the residue
    `tools/test/census/<census>.chiral` compiled into it as `gate-reach.chiral` is into the
    registration judge (`tools/test/registration.sh:29-30`). Basis: `prog/gate-guard-audit.chiral`, 331 L.
  - `docs/elements/catalog.md` and `docs/elements/ledger.md`, one row each.
  - **Build cost:** no `lib/` change, so the first agreement is `C1 == C2`.
    Three new roots enter Phase 7's automatic sweep
    (`tools/test/run-tests.sh:184`, `grep -rl '^(def compile-main' lib prog`),
    taking it 104 → 107 compile-only roots at `e14e8287`: 115 tracked files carry
    `^(def compile-main` under `lib/` and `prog/`, eight are `*_reject_*` skips and
    three are `KNOWN_FAIL` entries. ⚑ This bullet read 94 → 96 over two roots until the
    2026-11-19 design audit, the reading at this design's own commit. The gate registers as
    a suite phase at the first number colliding with nothing, which `tools/test/run-tests.sh`
    alone assigns (`records/author-calls.md:73`, ruled 2026-09-06); Phase 116 (`E314`) and
    Phase 122 (`E322`) were taken that way. ⚑ Until the design audit this bullet routed the
    gate through a `not-a-phase:` declaration, on the ground that registering would take a
    suite-phase-number call a session is barred from making. `:73` had ruled that call on
    2026-09-06, before this design was measured, and it bars nothing. The suite's assertion
    count moves by the judge's rows. No build was run by this design or its audit.
- **Related:** [[arcs/enforcement-arc]] requirement 1, [[banks/verification]],
  [[banks/text]], [[banks/memory]], [[records/enforcement-arc]] EN-31,
  `records/bounds-residue.md` BR-06, `docs/arcs/parts/diagnostics-L5.md`,
  `docs/arcs/parts/enforcement-N18.md`, `docs/definitions/bug-classes.md`,
  [[goals/self-tooling]], `E176`.

Every `E#` named here is already minted. The follow-on rows are
`enforcement/N18`, `enforcement/N19` and `enforcement/N21`, all of which exist
in the arc's roster.

## 7. Revisit 2026-11-19, against `E314` built

**Trigger.** `E314` built 2026-11-18 (`7ca76a97`, `8052b39f`, `diagnostics/L6`):
`tools/bounds-census/census.py`, `verdicts.tsv`, `census.tsv`,
`records/bounds-census.md`, Phase 116 (`tools/test/guard-audit.sh`,
`prog/gate-guard-audit.chiral`). Read beside it: `E176`'s SPEC, audited and
unbuilt (`docs/elements/specs/E176-str-sub-bounds-SPEC.md`), and
`enforcement/N18`, blocked on `records/author-calls.md:796`. Citations re-taken
at `HEAD` `0263142a`.

**Verdict: AMEND.** Shape E holds and `E198` stays whole. `E314` counts a
different unit, and nothing `E198` claimed leaves it.

### What `E314` does, beside what this design owns

| | `E198` (this design) | `E314` |
|---|---|---|
| unit | a prelude extern and the routine it lowers to | one `str-sub` or `bslice` call in `lib/` or `prog/` |
| question | does a caller-supplied value reach a byte-cell seat, and what does the routine do out of range | is each call's start, order and end shown in range, or owned by a named row |
| members | every prelude extern, 35 at `HEAD` | two surface names, one routine: `SITE_HEADS = ('str-sub', 'bslice')` (`tools/bounds-census/census.py:35`) |
| count | 7 members of 34 at 2026-09-10 | 433 sites, C1 80, C2 327, C3 26, over `lib` `09ec89e4`, `prog` `ccdd4152` (`records/bounds-census.md`) |
| behaviour | the outcome per member at an out-of-range value, pinned | R0, one case, `(str-sub "abc" 2 1)`, read as the binary's mode, silent or trapping (`tools/test/samples/e314/e314_r0.prog`) |
| reddens on | a new extern, a new route, a routine body that changes | a call site with no verdict, a verdict no site uses |
| form | two native roots and a bash gate | Python, with its own s-expression reader (`tools/bounds-census/sexp.py`) |

`E314` is the call-site audit `records/author-calls.md:97` said the trap pulls
in. It replaces one row of §2's rung table, the call-site count for the
`nb-bslice` pair, which read 242 by a hand tokeniser (`BR-06`) and is now a
committed instrument at 433. That row was a measurement of the tree around this
row; §1 and question 5 never gave call sites to `E198`.

**What `E198` still owns, unchanged by the trigger:**

1. the extern enumeration and the route read by calling `erase-prim`;
2. the register-taint fold over `native-lib`;
3. the out-of-range outcome per member, pinned by a gate;
4. the membership list. `diagnostics/L7` (`docs/arcs/diagnostics-arc.md:281`)
   and `diagnostics/L8` (`:282`, citing this file at `:317`) take their
   population from it, and `records/author-calls.md:96` names the role in its
   own words: *"`enforcement/N20`'s census sizes the rest"*.

No committed instrument counts `bget`, `str-find-from`, `unpack-u32`,
`unpack-u16`, `brepeat` or `bover`. `E314`'s SPEC leaves `bget` sites to
`diagnostics/L7` (`docs/elements/specs/E314-guard-audit-SPEC.md:33`, `:377`).

### The population moved

⚑ §2 `:50` and `:54-60` read **34** externs and a 16/3/15 split, the 2026-09-10 measurement, which those lines keep; §6's catalog and ledger rows read 34 until the 2026-11-19 design audit restated them. At `HEAD` `grep -c '^(extern ' lib/prelude/prelude.chiral` is **35**: `bover` at `:130`, `(-> Bytes Cover Pix Bytes)`, from `E200` (`30b288b`). It routes through `prim2lib-table` (`lib/lowering/tal/erase.chiral:188`; ⚑ `:189` until the design audit), so the split is 16/3/16.

⚑ §2 `:82-96` read **7 of 34**, the 2026-09-10 measurement, which those lines keep. `diagnostics/L8` names an eighth by hand: `nb-bover` (`lib/lowering/tal/bytes.chiral:776`) takes `blen` of its destination and its mask and none of its `Pix`, so a `Pix` under four bytes is read past (`L8` cites `:777-787`; the reads are `nb-bover-go`'s at `:676`, `:689`, `:706`, `:723` and `:739`, each at a constant offset 0 to 3). ⚑ Measured by the 2026-11-19 design audit against the committed binary: a 1-byte `Pix` over an 8-byte destination and a 2-byte mask returns byte 0 as 143, exit 143, where a 4-byte `Pix` returns 125; returning the byte less 140 exits 3, so 143 is a silent value read past the buffer and not a signal. §3's third delta predicted the extern half of this: a 35th extern landed and nothing reddened. ⚑ §4 Shape A's fold as written does not find the member half: every index into the `Pix` is a constant, so no tainted register reaches an index seat. The design audit's block at the end adds the clause that does.

### The author calls are ruled

⚑ §5 `:288-305` and `:322-328` carry clamp-against-trap as `unreviewed` at `records/author-calls.md:364`, their 2026-09-18 reading, which those lines keep. It is ruled: `:96` (2026-10-01), *"(c) Two properties"*; `:97` (2026-10-01), *"E: trap"* at `nb-bslice`; `:98` (2026-10-03), *"D"*, the byte instructions `i-bget` and `i-bput` trap, homed at `enforcement/N19`. The arc-owner call cited at `:85` reads at `:95`. §5's invariance argument has its answer: every member's target reading is process death.

⚑ §5 `:298-299` named `nb-arena-fail` (`lib/lowering/tal/sys.chiral:120-122`) as the shape a trap ruling targets until 2026-11-19. `E176`'s SPEC takes a routine of the class's own, `nb-bounds-fail`, which exits 70 after a `bounds:` line (SPEC `:27`, `:82`, `:117`; `docs/decisions/decision-bounds-trap-form.md`), unbuilt. The death value therefore splits in two, exit 70 through `nb-bounds-fail`, the ruled trap, and SIGSEGV 139, the fault today. The gate pins the first as the target and reads the second as a member that has not moved.

⚑ `:98`'s D reaches the `ti-bget` and `ti-bput` index seats. `brepeat`'s extent goes to `ti-bnew`'s length seat (`lib/lowering/tal/ir.chiral:29`), which D does not reach; `diagnostics/L8` holds its trap. Question 2's separate column keeps that difference visible.

### What `E176` and `records/author-calls.md:796` change here

- `E176` step 3 moves `str-sub` and `bslice` from a silent answer to exit 70 at all three range cases (SPEC `:33`). Phase 116's R0 sees that through one case of one name; this census sees it per member. When `E176` lands, the two members' expected column reads exit 70.
- `:796`, `unreviewed`, asks whether a `str-sub`, `bslice` or `bget` call the checker cannot prove is refused or kept with its trap as census residue. Its unit is the call site, `E314`'s and `L7`'s. Under (b) or (c) a residue census is owed for every member, and this census's membership list is its denominator. No answer changes Shape E. `N18` stays blocked; `E198` does not wait on it.

### Question 3 against `E314`'s Python

`E314` built its census in Python, 786 lines plus a 49-line reader, and the
tree took it. Question 3 holds for this element on §4 Shape C's own ground:
the structural half reads each route by calling `erase-prim`
(`lib/lowering/tal/erase.chiral:266-282`), which a Python reader can only
re-implement, and the re-implementation's error is still live at `HEAD`:
`prim2lib-table` carries `(pair "bget" "nb-bget")` at `:181` and the dispatcher
inlines `bget` first at `:272-275`. A call-site census reads surface forms and
meets no dispatcher, so `E314`'s choice does not reach this one.

### Prior art

[[records/findings]] FD-63: every surveyed source counts a halting bounds check
as enforcing, which is why `:96`'s ENFORCED needs every access path enumerated,
and the enumeration is this census's structural half. FD-137: Go and Rust send
an index failure to an out-of-line routine the compiler targets (`goPanicIndex`,
`panic_bounds_check`); the closed set of access forms this census enumerates is
the session's reading; FD-137 §6 leaves their code generation unpinned. Query run:
`grep -i -c geiger records/findings.md`, 0. **Owed research, unpinned:**
cargo-geiger's per-crate count of `unsafe` uses, the nearest published census
by primitive rather than by call site.

### Citations re-taken at `HEAD` `0263142a`

| cited | at `HEAD` |
|---|---|
| `lib/prelude/prelude.chiral:59-104` | `:59-104` and `:130`, 35 externs |
| `prelude.chiral:83`, `:85`, `:97`, `:98`, `:100`, `:102`, `:104` | hold |
| `lib/lowering/tal/erase.chiral:26`, `XI` | `:30` |
| `erase.chiral:90-107`, `op-parse` | `:136-154` |
| `erase.chiral:111-139`, `prim2lib-table` | `:157-202` |
| `erase.chiral:113`, the `str-len` and `blen` rows | `:159` |
| `erase.chiral:135`, the `bget` row | `:181` |
| `erase.chiral:153-170`, `erase-prim` | `:266-282`. The catalog row's `:158` is `prim2lib-table`'s `def` at `HEAD` |
| `erase.chiral:160-166`, the three inlined names | `:272-279` |
| `erase.chiral:161`, the inline read | `:274`, `n-bget` |
| `erase.chiral:181`, `erase-instr` | `:294`; it reaches `erase-prim` at `:304` |
| `lib/lowering/tal/bytes.chiral:54`, `:57` | hold, the `ti-fn` lines; the `def`s are `:53`, `:56` |
| `bytes.chiral:130-132`, `:147`, `:150`, `:179`, `:225`, `:246`, `:355` | hold |
| `bytes.chiral:339-340`, `nb-match`'s reads | `:338-339` |
| `bytes.chiral:360`, `nb-bfind-from`'s guard | `:359` |
| `bytes.chiral:636`, the dead entries emitted | `:806` |
| `bytes.chiral:813`, `native-lib`, 28 `TIFn`s | `:804`, 30 (`nb-bover-go-t`, `nb-bover-t`) |
| `lib/lowering/tal/sys.chiral:1006-1010`, the corpse doctrine | `:1321-1324` |
| `sys.chiral:120-122`, `:133` | hold |
| `sys.chiral:1014`, `:1070`, `:1104`, the pool routines | `:1329`, `:1385`, `:1419` |
| `lib/lowering/tal/ir.chiral:19-49`, `:26` | `TInstr` `:21`, `TCode` `:46`, `TIFn` `:54`; `ti-bnew` `:29` |
| `lib/surface/sexp.chiral:261`, `lib/memory/mem-linear.chiral:26-28` | hold |
| `docs/banks/verification.md:75-78`, `:95-97`, `:592-593` | hold |
| `docs/arcs/enforcement-arc.md:42`, `:44-48` | `:43`, `:47-52` |
| `tools/test/run-tests.sh:175-176` | `:184` at `HEAD`. Phase 7's 94 → 96 is not re-derived; the SPEC stage owes it |
| `docs/elements/ledger.md:63`, `:312` | MEM legend `:65`, `E176` `:318` |
| `docs/elements/catalog.md:490`, `E176` | `:495` |
| `docs/decisions/decision-lane-split.md:327` | holds |
| `prog/prose-lint.prog:42` | the import of `read-fd-all`; the stdin read is `:251`, and it reads a path list |
| `docs/definitions/bug-classes.md:46` | two rows, `:54` and `:55` (`docs/arcs/parts/enforcement-N18.md`, EN-91) |
| `docs/arcs/parts/diagnostics-L5.md:520`, question 9 | `:718`, ruled E |
| `records/author-calls.md:85`, `:364` | `:95`; `:96` and `:97` |

### How `E198`'s rows read after this revisit

Not edited by this run.

- **Catalog** (`docs/elements/catalog.md:650`): "34 externs" reads 35;
  `erase-prim` (`erase.chiral:158`) reads `:267`; `native-lib`
  (`bytes.chiral:813`) reads `:804`; `nb-bfind-from`'s `:360` reads `:359`;
  "7 of 34" stays as the 2026-09-10 measurement with an eighth candidate,
  `nb-bover` on a short `Pix`, named by `diagnostics/L8` after `E200`; "survives
  both answers to the clamp-against-trap author call" reads: the call is ruled
  trap (`records/author-calls.md:96-98`), so every member's target is exit 70
  through `E176`'s `nb-bounds-fail`. Add: the `nb-bslice` pair's call sites are
  `E314`'s (`records/bounds-census.md`).
- **Ledger** (`docs/elements/ledger.md:474`): "34 externs" reads 35; add
  "`E314` holds the `nb-bslice` pair's call sites; `diagnostics/L7` and `L8`
  take this census's members as their population".
- **Roster** (`docs/arcs/enforcement-arc.md:574`): stays `minted`, `E198`. "E176
  owns `nb-bslice` and no element owns the rest" reads: `E176` owns `nb-bslice`'s
  trap, `diagnostics/L7` `bget`'s, `E302` `str-find-from`'s negative start, `diagnostics/L8`
  the rest, and `E314` the pair's call sites (⚑ `E302` added by the 2026-11-19 audit).

## 8. Design audit 2026-11-19, at `HEAD` `e14e8287`

**Verdict: PASS.** `status: audited`. `E198` is minted, so the flip is the
status line alone: `pack.py --mint` refuses a row that is not `designed`, and
the roster row stays `minted`. Each fix sits on the line it corrects or in this
block, and no cited line moved (`:4`, `:9`, `:48-130`, `:57`, `:62-75`, `:91`,
`:93`, `:115`, `:166-170`, `:210-220`, `:317`, `:390-534` hold).

### Citation truth

⚑ 2026-11-19. Re-taken at `e14e8287`. Since §7's `0263142a` nothing this file cites under `lib/prelude/` or `lib/lowering/tal/` changed (`git diff 0263142a e14e8287` touches `sys-linkage.chiral` alone there), and every row of §7's table holds. Two corrections: `bover`'s `prim2lib-table` row is `erase.chiral:188`, not `:189` (fixed at `:438`); FD-137 pins one out-of-line routine per language for an index failure (`goPanicIndex`, `panic_bounds_check`) and leaves code generation unpinned (its §6), so "one per access form, a closed, known set" was the session's reading (fixed at `:470-473`). `:438`, `:440` and `:444` said "until 2026-11-19" of §2 and §5 lines that still carry their old text; they now say those lines keep their dated reading.

⚑ 2026-11-19. `diagnostics/L8` (`docs/arcs/diagnostics-arc.md:282`) no longer holds `str-find-from`: its ⚑ moves the negative start to `E302`, which refines the start `(>= 0)` and pins the declaration at load. `E302` is at `design`, unbuilt (`docs/elements/ledger.md:555`), so `lib/prelude/prelude.chiral:85` still reads `(-> Str Str I64 I64)` and §2's backward `-5` cell stands at `HEAD`. The roster text at `:531-534` and §6's rows name `E302`.

### Shape honesty against `E314`

`E314` builds the call-site census for `str-sub` and `bslice` (`tools/bounds-census/census.py:35`), in Python with its own reader, and Phase 116's one binary case R0 (`tools/test/samples/e314/e314_r0.prog`). `E198` builds none of that: it reads source through `lib/surface/sexp.chiral` and calls `erase-prim`, counts externs and routines rather than calls, and pins one outcome per member and range side. The overlap is `str-sub` and `bslice`'s out-of-range cases, which `E176`'s Phase 115 rows will also pin when it lands (`docs/elements/specs/E176-str-sub-bounds-SPEC.md:324`, step 3); the census reads them as two of its members and builds no second trap test.

⚑ 2026-11-19. **The fold's hit rule gains a base-seat clause.** §4 Shape A (`:210-219`, cited by `docs/arcs/parts/enforcement-N27.md:145`, so left as written) hits a tainted register in an index seat or in `ti-bnew`'s length seat. `nb-bover` is a member with neither: its `Pix` is a caller-supplied buffer read at constant offsets, and no routine on the chain takes its `blen` (`:440`). The clause: a `ti-bget` or `ti-bput` whose base register is tainted is a hit when no `ti-blen` of that buffer occurs on the extern's call chain. It is §5 question 2's ground, a caller-supplied value reaching a memory seat, applied to the base seat, and `records/author-calls.md:96`'s first property holds only when every access path traps, so a member the fold cannot see leaves ENFORCED unclaimable. It is structural like the rest of the fold (§2 `:171-173`): a `ti-blen` anywhere on the chain passes, dominated or not. The SPEC measures it against §2's five negative controls (`:104-105`); `nb-bcat` and `nb-beq` take `blen` of both operands (`lib/lowering/tal/bytes.chiral:102`, `:117`), so neither should hit.

### Decision discipline

⚑ 2026-11-19. **The census-gate residue form.** `docs/decisions/decision-census-gates.md`, settled 2026-10-03 after the mint, reaches *"every counting gate after them"*. §5 pinned the outcome per member whole; the gate now holds the residue that note fixes. Each member whose outcome is not the target is an entry naming its routine's `file:line`, the observed outcome, why it stands and its owning row: `nb-bslice` `E176`; the inline `n-bget` `diagnostics/L7`; `nb-bfind-from`'s negative start `E302`; `nb-unpack32`, `nb-unpack16`, `nb-brepeat` and `nb-bover` `diagnostics/L8`. The judge blocks on a member the structural half finds with no entry and no trapping outcome, on an entry whose member now traps or is gone, and on an entry with no reason or owner, and prints the decision's view. At `HEAD` all eight members are entries, since `nb-bounds-fail` is unbuilt.

⚑ 2026-11-19. **A native judge.** `records/author-calls.md:546`, ruled 2026-10-03: no new gate is written in shell, and a gate's judgment half is native on `E208`'s floor, which is built. §5 (`:284-286`) and §6 put the expected values in bash; both now read a native judge. `:545`'s two conditions bind it: the judge is built by the promoted binary, and its import closure holds no module that defines what it judges, so it reads the structural producer's output and imports neither `lowering/tal/erase` nor `lowering/tal/bytes`. Under `:547` the targets are constants in the judge labelled with their origin (the ruled trap, status 70 and the `bounds:` line, from `E176`'s SPEC), and the producers are data tools, not the gate. Phase 116's `tools/test/guard-audit.sh` and `prog/gate-guard-audit.chiral` are the precedent.

⚑ 2026-11-19. **Phase registration.** §6 routed the gate through `not-a-phase:` on a call it said a session may not make. `records/author-calls.md:73` ruled that call 2026-09-06: a gate takes the first number colliding with nothing. Fixed in §6.

**`:796` does not block.** Its question is cell J, the second of `:96`'s two properties: whether an unproven `str-sub`, `bslice` or `bget` call is refused at compile time or keeps its trap in a census residue. The outcome gate pins the first property, what a routine does when reached out of range, and `:96` to `:98` fix that target as the trap under every answer to `:796`. One consequence lands on the behavioural root and not on the shape: its probes are out-of-range calls no checker can prove, so under (a), or under (c) once the residue reaches zero, the checker `enforcement/N18` to `N22` build would refuse them and Phase 7 would redden on the root. That arrives with `N18`'s checker, which `:796` itself holds, and is that build's to carry: the probe then reaches each routine below the checker, as `tools/test/tal-check.sh` reaches hand-built TFns. Under (b) the probes keep their trap and sit in the call-site residue with this element as owner. No answer changes Shape E, the membership list or the target.

### Mint packet

§6 stays the one packet. Its catalog row (`:345`), ledger row (`:347`) and size bullets (`:352-380`) are restated in place. `docs/elements/catalog.md:650` and `docs/elements/ledger.md:474` lag it; the replacement for each is §6's row with `E<NN>` read as `E198`, verbatim, and it supersedes §7's "How `E198`'s rows read" (`:515-530`). The roster cell at `docs/arcs/enforcement-arc.md:574` takes `:531-534`'s text. The band, the one-element reason and every `E#` named hold: `E176`, `E200`, `E208`, `E257`, `E302`, `E314` and `E322` are minted.

### The position: the gate log and its parser

The element writes lines a gate reads, the structural producer's member list and each case's status, and parses them in a native judge, with out-of-range probes as subjects whose reads return bytes from past a buffer. [[banks/attack-position]] Shard 3, the gate log (FD-220), and Shard 4 apply.

| class | shard, CWE | held by, in `E198` |
|---|---|---|
| a forged result line: a probe prints bytes read past its buffer that spell a member or an outcome | 3, 117 | construction: a probe prints nothing it read and returns a constant; the front end writes each case's status to a file it names, which no subject writes |
| a forged trap: a silent value equal to the trap's status (70) or a signal's (139, 143) | 3, 117 | construction: a probe's exit status is never a value it read (measured at `:440`: `bover`'s silent value came back as status 143, SIGTERM's); a trap reads only from status 70 together with the `bounds:` line, as `E257`'s host stop reads from exit 99 and its line |
| one line read as two: a newline or separator inside a field | 3, 117, 93 | construction: every field is a reader atom (an extern or routine name), which holds no space or newline, or an integer; the judge refuses a stray control byte |
| a field missing or extra | 3 and 4, 1286 | the judge refuses a line whose field count is not the fixed one |
| two lines for one extern or case, or lines that disagree | 3 and 4, 1288 | the judge refuses a second line per extern and per case |
| a truncated line, or a producer that died partway | 3, 1286 | one writer per file; the producer ends with a count equal to its lines and exits 0, and the judge refuses a line without its terminator |
| a member or entry that does not exist, or one gone and still listed | 3, 20 | the residue's unlisted and stale checks (`docs/decisions/decision-census-gates.md`) |
| no output read as no members | 3, 20 | fail closed: an extern count of zero, or one other than the reader's own count of `(extern` heads, reddens |
| a subject flooding the log | 3, 400 | probes print nothing; the judge bounds a line's length |
| input not validated before use | 4, 20 | the judge reads only files the front end names, line by line, under the fixed grammar above |
| validated before canonicalized | 4, 180 | construction: names compare byte for byte, with no canonicalization step |
| untrusted data deserialized into objects | 4, 502 | construction: a line carries names and integers and selects no type |
| uncontrolled recursion | 4, 674 | the prelude is read by `read-all-go`, the compiler's own reader, over a tracked file; the judge's line reader does not nest |
| amplification or entity expansion | 4, 409, 776 | construction: no compression, references or entities |

### Prior art

FD-63 and FD-137 as §7 states them, FD-137 narrowed above; FD-220 for the gate log. `grep -i -c geiger records/findings.md` is still 0. **Owed research, unpinned:** cargo-geiger's per-crate count of `unsafe` uses, the nearest published census by primitive rather than by call site. It bears on the census's form and not on this verdict.
