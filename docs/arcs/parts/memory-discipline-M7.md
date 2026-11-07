---
row: memory-discipline/M7
arc: memory-discipline
title: one `alloc-region` runs on every backend, with ISA-specific allocation assembly left in `Mach` primitives
kind: tool
origin: new
req: 4
status: draft
updated: 2026-11-07
---

# memory-discipline/M7: one `alloc-region` runs on every backend, with ISA-specific allocation assembly left in `Mach` primitives

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** every allocation discipline the `Alloc` seam selects, `alloc-region` included,
  reaches a target only through `Mach` fields, and that holds on every conforming `Mach` the
  tree has, by a check that reddens when a discipline reaches an instruction set directly.
- **Serves:** requirement 4 of [[arcs/memory-discipline-arc]], "**One `alloc-region` runs on
  every backend.** The discipline is ISA-agnostic, and ISA-specific allocation assembly stays
  in `Mach` primitives" (`docs/arcs/memory-discipline-arc.md:78-79`).
- **Goal:** [[goals/local-ai]], condition 1, through the arc. The arc's own edge names what
  this row proves: a profile selecting `{ISA} x {discipline}` independently is what `E81` was
  shaped for (`docs/arcs/memory-discipline-arc.md:64-68`).

## 2. What the tree holds

Measured 2026-11-07 at `66a27e5d`, every `lib/` and `prog/` file read through `git show HEAD:`,
probes compiled one at a time by `HEAD`'s `bin/chirality-bin` over `HEAD`'s `lib/` and `prog/`
extracted to scratch. Re-measured at the design audit at `3cb14a43`, where `git diff 66a27e5d`
over `lib/`, `prog/` and every file this section cites outside the arc is empty: P2 to P5 rerun,
P6 and the grid under §6's listing change added.

- **Bank:** no bank names allocation per backend. Two shards touch it.
  [[banks/memory]] Shard 1 is the arena and its cursor bump (`docs/banks/memory.md:87-100`),
  and places the bump in `alloc-growing` and `alloc-fixed`. [[banks/verification]] Shard 8 is
  the `Mach` seam and its instances (`docs/banks/verification.md:298-316`): 37 fields, used
  beside `x64` and `listing`, and the C instance `E166` that inhabited all 37 while it stood.
  The concept is the product of those two shards, so no new bank is owed; §3 names the one
  fact neither shard holds.

### The backends

| backend | where | runs | importers at `HEAD` | allocation on it |
|---|---|---|---|---|
| x86-64 `Mach`, `x64` | `lib/lowering/x64/mach.chiral:1680` | yes, the only target that runs | `lib/lowering/x64/emit.chiral:2`, so the compiler | `x-galo`, `x-gbnw` per site, `x-fin` once |
| the listing `Mach`, `listing` | `lib/lowering/listing/mach.chiral:50` | no, *"this target does not run"* (`:8`, `:117`) | none; `lowering-and-emit` G5 (`docs/arcs/lowering-and-emit-arc.md:122`) | one text line per allocation |
| the C `Mach`, `E166` | deleted 2026-09-01 (`docs/decisions/decision-backend.md:19-21`) | it ran: gcc compiled what it emitted, under `alloc-fixed` (`lib/memory/alloc-fixed.chiral:2`) | gone | gone |
| the TAL interpreter `eval` | `lib/lowering/tal/eval.chiral` | over the SSA program, above `Mach`; no `Mach` value | none; `lowering-and-emit/LE20` | a constructor is a value, `v-con`, and allocates nothing; a byte cell is `st-cons` onto a list store at id `store-count`, which walks the store (`:56`, `:150`) |
| an ARM, RISC-V or 8-bit `Mach` | none in the tree | | | |

`asm-reloc` says a relocation is target-independent so *"x86-64, arm64, or a listing target all
reuse it unchanged"* (`lib/lowering/mach/asm-reloc.chiral:5`), and then defunctionalizes its
encoders into tags holding x86 byte shapes, *"P4 softened for the single target"* (`:13-23`).
Three of those tags are the heap's: `e-ldheap`, `e-stheap`, `e-cmpheap` (`:21`). A second
encoder adds tags there.

No goal or arc opens a second instruction set. `docs/arcs/crypto-primitives-arc.md:955-958`
records *"A backend for a target other than x86-64"* as owed outside that arc, with no row in
`lowering-and-emit` or there, and `:971` repeats it for the 8-bit target the 4 KB floor
(`records/author-calls.md:628`) reaches. `docs/decisions/decision-backend.md:90-92` says a new
hardware target is a new conforming `Mach` admitted under floor-agreement's rule.

### Where allocation meets a target

| shard | where | rung | reached by |
|---|---|---|---|
| the `Alloc` record, five hooks each taking a `Mach` | `lib/memory/alloc.chiral:18-24` | IMPLEMENTED (`E81`) | `emit-core` |
| `alloc-growing`, the shipped instance: `cell` and `bytes` are bare refs to `mach-galo` and `mach-gbnw`; `renter`, `rexit`, `adrop` are nil | `lib/memory/alloc-growing.chiral:18-25`; imports `memory/alloc` and `lowering/mach/mach` alone (`:11-12`) | IMPLEMENTED | `lib/lowering/x64/emit.chiral:4` |
| `alloc-fixed`, the same over `mach-alo` and `mach-bnw` | `lib/memory/alloc-fixed.chiral:9-10`, `:17` | SEEDED, zero importers (`lib/memory/alloc.chiral:5-6`) | phase 56's overlays |
| the only two sites where allocation leaves `emit-core` | `lib/lowering/mach/emit-core.chiral:151` (`ti-cona` to `alo-cell`), `:163` (`ti-bnew` to `alo-bytes`); a grep of `alo-` and `mach-galo`, `mach-gbnw`, `mach-alo`, `mach-bnw` over `lib/` and `prog/` returns nothing else | IMPLEMENTED | every compile |
| `emit-core` holds zero instruction-set knowledge | its header, `lib/lowering/mach/emit-core.chiral:1-6` | stated | |
| `renter` and `rexit` | `lib/memory/alloc.chiral:21-22` | no `TInstr` reaches either at `HEAD` | nothing |
| one fn-bearing instance per type per blob | `lib/lowering/upper/specialize-singleton.chiral:78-84` | ENFORCED | every compile |
| `E82`'s reset over the seam: `renter` is `mach-crd`, `rexit` is `mach-zsp`, in both instances, with `x-crd` and `x-zsp` in `x64` and two lines in `listing` | `docs/elements/specs/E82-alloc-region-named-scope-reset-SPEC.md:130-131`, `:313-331` | SPEC audited, unbuilt | |
| `M2`'s own disposition of this row | `docs/arcs/parts/memory-discipline-M2.md:240`, question 9: *"`renter` and `rexit` compose two new `Mach` primitives … so the discipline stays ISA-free. x64 is built here, and `mach-listing` gets the same fields empty"* | DEFERRED here | |
| `E259`'s gate emits through `listing` | `prog/e259-region-buffer.prog`, `docs/elements/specs/E259-region-indexed-buffer-SPEC.md:244-251`, printing the slot access lines | SPEC, building now | the first importer `listing` will have |
| phase 56's mutant `Alloc` instances | `tools/test/samples/e255/alloc-fill.chiral:2-17` imports `lowering/x64/mach` and appends raw x86 to `mach-gbnw` | IMPLEMENTED | `tools/test/zero-contract.sh` |

### Probes

**P1, cost per allocation on `x64`.** A module importing `lowering/x64/mach` summing `asm-size`
over each primitive's `Asm` list:

| primitive | bytes per site | relocations |
|---|---|---|
| `x-alo`, 0 / 1 / 2 / 4 fields | 53 / 67 / 81 / 109 | 3 |
| `x-galo`, 0 / 1 / 2 / 4 fields | 58 / 72 / 86 / 114 | 4 |
| `x-bnw` | 71 | 3 |
| `x-gbnw` | 76 | 4 |
| `x-fin`, once per program | 114, then four words after a 4096 alignment | 7 |

So a cell is 58 B plus 14 B a field inline at every site, and growth costs 5 B more per site
than the trapping form. The fast path is a load, a bump, a compare, a branch, the stores and a
store back. `E82` predicts `x-crd` at a 7-byte load and a 7-byte store, and `x-zsp` as
`rep stosq` over `[lo, hi)`, costed per byte allocated, once, at 6.74 s against 7.16 s for
`MADV_DONTNEED` (`docs/arcs/parts/memory-discipline-M2.md:236`, question 5). Not built, so not
measured here.

**P2, the shipped discipline through the second `Mach`.** A blob importing `emit-core`,
`listing`, `memory/alloc` and `memory/alloc-growing`, and no ISA module, emits one `TIFn`
holding a `ti-cona` and a `ti-bnew` by `(emit-with listing alloc-growing …)`:

```
enter nregs=6
param 0 -> r0
r1 = alloc tag 3 r0
r2 = const 5
r3 = bytes-new len=r2
ret r1
```

It compiles at `HEAD` in 0.05 s at 32.3 MB peak RSS. So `listing` inhabits all 37 fields today,
and `emit-core` with the shipped `Alloc` drives it unchanged. Nothing in the suite compiles it.

**P3, `alloc-fixed` through `listing`.** `alloc-fixed.chiral` copied over `alloc-growing`'s path
and renamed, as `tools/test/zero-contract.sh:77-79` does. The listing is byte-identical to P2's.
`listing` renders `galo` as `alo` and `gbnw` as `bnw` on purpose (`listing/mach.chiral:133`,
*"growth is an epilogue detail, not a per-site decision"*), so the listing cannot show which
policy reached it. On `x64` it is a per-site decision: P1 measures `x-galo` 5 B and one
relocation longer than `x-alo` at every site.

Under §6's listing change, `" = alloc tag "` at `:134` read `" = alloc-grow tag "` and
`" = bytes-new len="` at `:136` read `" = bytes-new-grow len="`, the two cells part: the
`alloc-growing` cell prints `r1 = alloc-grow tag 3 r0` and `r3 = bytes-new-grow len=r2`, the
`alloc-fixed` cell prints P2's lines. Each cell is its own root importing its instance by name,
so the `alloc-fixed` cell needs no overlay: the overlay at `zero-contract.sh:77-79` exists
because `x64/emit` names `alloc-growing`, and `emit-with` takes the instance as an argument. A
root importing both instances builds two fn-bearing `Alloc` values in one blob, which
`specialize-singleton.chiral:78-84` refuses, so the grid is one compile per cell.

**P4, a discipline that reaches `x64`.** `alloc-growing` given `(import "lowering/x64/mach")`
and `renter` as `(lam (m slot) (x-bln slot slot))`. Under `x64` this compiles, since
`x64/emit` already imports both. Under `listing` it refuses with no ELF:
`listing: extern does not lower: lambda stays upper | defunctionalization refused: mach-galo:
lambda chain shorter than its type`. Two fn-bearing `Mach` instances met in one blob. The
cause is the singleton rule's count gate, which declines to specialize a fn-bearing type built
more than once and prints nothing of its own (`specialize-singleton.chiral:78-84`); what prints
is the downstream skip chain, the `lambda chain` reason at `closconv-driver.chiral:192` through
`skip-diag.chiral:94`. Its message names `listing` and `mach-galo`, neither of which is the
defect.

The import alone refuses: the same overlay with `renter` left nil and only the
`(import "lowering/x64/mach")` line added prints the same skip chain at 51.6 MB peak. So the
refusal reads blob composition, and holds for an unused import. It reaches only a module that
constructs a `Mach`: an import of `lowering/x64/elf`, which is x86-64-specific and builds no
`Mach`, compiles under `listing` and prints P2's listing.

**P5, a discipline that bypasses its `Mach`.** `alloc-growing`'s `cell` replaced by
`(lam (m dst tag fs) (one-b (str->bytes "RAW-BYTES-NOT-FROM-MACH\n")))`, importing `asm-reloc`
and no ISA module. It compiles under `listing` and prints `RAW-BYTES-NOT-FROM-MACH` where P2
prints `r1 = alloc tag 3 r0`. A compile passes it; a comparison of the listing to a golden
reddens it.

**P6, x86-64 through the shared encoder, no ISA module imported.** `alloc-growing`'s `cell`
replaced by a curried def, as phase 56's overlays write one
(`tools/test/samples/e255/alloc-fill.chiral:14-15`), consing `(a-rel 7 e-ldheap "pf")` ahead of
`((mach-galo m) dst tag fs)`, importing `asm-reloc`, which `memory/alloc` already imports
(`lib/memory/alloc.chiral:15`). It compiles under `listing` and prints bytes `48 8b 05` and a
displacement before `r1 = alloc-grow tag 3 r0`: an x86-64 `mov rax, [rip+disp]`, because
`asm-reloc`'s `apply-enc` holds the x86 shapes (`asm-reloc.chiral:13-23`, `:102`). So a
discipline breaks requirement 4 without importing any ISA module, the import refusal cannot see
it, and the golden reddens it. A hook written as a bare `lam` over the field call does not
lower at all (`alloc-growing$0 <- mach-galo: extern does not lower: body is not a lambda
chain`), so a composed hook is a curried def.

### Prior art

FD-155 (`records/findings.md:5167`) pins three published compilers. Each keeps the allocation
request and its policy in shared code and the bump, clear or reset sequence per instruction
set, and each lets the per-ISA side hold decisions of its own.

- OCaml 5.2.0: `Ialloc` is one machine-independent operation of its `Mach` IR (OC52MACH:61),
  the young-heap threshold and header are decided once in Cmm (OC52CMMHELP:820-821), and each
  emitter lowers the op itself (OC52AMD64:606, OC52ARM64:836). Both emitters repeat the choice
  of runtime entry by size (OC52AMD64:625, OC52ARM64:598), and arm64 alone has `Ifar_alloc`
  for an out-of-range branch (OC52ARM64:551), lowered by the same routine inside its emitter.
- Go 1.23.0: `memclrNoHeapPointers` is declared once with no body (GO123STUBS:93, :109) and
  written in assembly per architecture (GO123CLRX64:15, GO123CLRA64:11); the decision to clear
  is portable, `mallocgc` at GO123MALLOC:1165. That is `x-zsp`'s place.
- MLKit at `4d85e412`: region reset is one statement of the shared `LineStmt` IR
  (MLKLINESTMT:147), each code generator lowers it (MLKCGX64:989, MLKCGA64:2330), and both call
  one C routine, `resetRegion`, written once (MLKREGIONC:1045). That is `E82`'s `scope-lib`,
  hand TAL above `Mach`.

**What this row takes from it.** (a) The placement is precedented, with a cut lower than this
row's: the per-ISA side of each source repeats decisions the `Alloc` instance makes once above
`Mach`, today its one choice of growing or trapping field. The row is stricter than every
precedent. (b) A second instruction set may need a variant of an allocation primitive, as
`Ifar_alloc` shows; that variant sits inside its own `Mach` field, and the instance and the
grid read the same field names. P6 is the tree's own case of the other direction: x86-64
shapes inside the shared `asm-reloc`, which a second encoder moves behind `Mach` (§5 question
2). (c) **The gate has no precedent.** Go's compile-only run catches a port missing its body,
the shape of the `x64` cells this row assigns to the compiler's build and phase 56; MLKit's
Dummy backend generates nothing. No source checks the split through a backend that does not
execute, so the listing column stands on P4, P5 and P6 alone. The RISC-V lines this paragraph
cited before FD-155 are dropped: FD-155 did not verify them (its NOT SETTLED (ii)).

## 3. The delta

Subtracting §2:

- **The placement is built or specced.** Allocation leaves `emit-core` at two sites, both
  through `Alloc` hooks that take a `Mach`; both shipped instances import no ISA module; `E82`
  puts its cursor read and span zero in `Mach` and its routines in TAL. Requirement 4's second
  sentence is the shape the tree already has. Nothing here is missing.
- **"Runs on every backend" has one subject.** One `Mach` runs. `E82`'s native gate is the run
  on it. No second executing instruction set exists, and no goal or arc opens one (§2). That
  half has **no consumer** until `lowering-and-emit` opens a second encoder; the trigger
  recorded in the tree is `crypto-primitives/K13`'s target declaration naming a target below
  64 bits, which the crypto arc already lists as owed outside itself.
- **What is missing is the check.** Nothing reddens when a discipline stops being ISA-free.
  P4, P5 and P6 each break requirement 4, P4 compiles under `x64`, and no phase compiles any of
  them under `listing`; P6 imports no ISA module, so a reading of imports misses it. `listing` is the
  instance that would catch them, and nothing compiles it, so the claim rests on a reading of
  imports. `E259` will compile `listing` for its slot operations and print only its access
  lines, so after `E259` a missing `listing` field is caught and a discipline's misplaced
  assembly still is not. P3 adds that the `alloc-fixed` cell is invisible on `listing` as it
  renders today.

**Verdict:** a real delta, and a small one: a compile-side gate over the `{Mach} x {Alloc}`
grid the tree holds, reading `listing` against a golden, after `E82` builds. The second
instruction set is no part of this row.

## 4. The shapes

### Shape A: close by §3
- **Form:** the row closes. `E82` already places the assembly in `Mach`; the second ISA is
  recorded as owed to `lowering-and-emit`.
- **Costs:** nothing.
- **Forbids:** nothing, which is the defect: P4 and P5 stay green, and the requirement holds
  by inspection.

### Shape B: the listing grid, a gate phase
- **Form:** a judge program that, per cell of `{listing} x {alloc-growing, alloc-fixed}`, runs
  `emit-core` through `listing` with that instance over one `TIFn` holding every `TInstr` that
  reaches an `Alloc` hook (`ti-cona`, `ti-bnew`, and `E82`'s `ti-rmark` and `ti-rexit`), and
  compares the listing to a golden per cell. `listing` renders `galo` and `gbnw` with their own
  words, so each cell's golden shows which `Mach` field its policy reached. The split follows
  `E259`'s phase 61 (its SPEC `:244-251`) and `records/author-calls.md:546`: a subject root per
  cell prints the listing, the shell front end builds and judges nothing, and a native judge on
  `evidence/gate-judge` compares. A golden line that renders an `Alloc` hook carries the
  provenance of the field the instance names (`alloc-growing.chiral:20-21` to
  `listing/mach.chiral:133-136`); every other line is pinned from the promoted compiler's run,
  as `prog/gate-zero-contract.chiral:73-76` marks law against pin. Two mutants, one per arm: the
  ISA import as a one-line overlay, the `x64/mach` import alone, so the green cell beside it is
  the control and an absent ELF has one cause (P4); and a hook emitting bytes no `Mach` field
  produced, in P6's form, a golden mismatch (P5 is the same arm). The `x64` cells are the
  compiler's own build and phase 56, so they add no row.
- **Costs:** about 250 lines across six files (§6). Per run, two cell compiles, one per mutant
  and the judge's build, each 0.1 to 0.2 s; peak 32.3 MB per cell, 51.6 MB for P4's refused
  compile, and 22.3 MB for a build of `prog/gate-zero-contract.chiral` as the judge's proxy.
- **Forbids:** an `Alloc` hook that imports a module constructing a `Mach`, or emits a byte no
  `Mach` field produced, on the instances the tree ships and the `TInstr`s the subject holds. It
  does not forbid an unused import of an ISA module that builds no `Mach` (P4's `x64/elf` case),
  which puts nothing on the target. A phase 56 overlay is untouched: it is an `x64` mutant and
  never enters the grid.

### Shape C: one more row in `E82`'s gate
- **Form:** a `revisit` AMEND to `E82`'s audited SPEC adding a `listing` row to phase 63.
- **Costs:** a revisit and a re-audit of a SPEC whose gate is a native judge of run-time
  behaviour; the listing row is a compile-side comparison with a different subject.
- **Forbids:** the same as B for `renter` and `rexit`, and leaves `cell`, `bytes` and `M3`'s
  `adrop` without a home.

### Shape D: `Alloc` as selectors of `Mach` fields
- **Form:** each hook becomes a tag naming one `Mach` field, dispatched in `emit-core`, so a
  hook cannot build `Asm` at all.
- **Costs:** `alloc.chiral`, both instances, `emit-core`'s two sites and `E82`'s step all
  rewritten. Phase 56's four overlays are hooks that append raw `x64` bytes to a `Mach` field
  (`tools/test/samples/e255/alloc-fill.chiral:12-17`), so its mutant machinery becomes
  unconstructible.
- **Forbids:** any hook composing two `Mach` primitives or adding glue around one, which `M3`'s
  reuse and `M4`'s buffer have not yet settled. It would also make `Alloc` data with no
  function, so two instances could share a blob, which is `M5`'s question (`M2` question 7,
  `docs/arcs/parts/memory-discipline-M2.md:238`), and this row should not answer it by the way.

### Shape E: design the second instruction set's allocation now
- **Form:** state an `arm64` or 8-bit `Mach`'s `galo`, `gbnw`, `crd`, `zsp` and its heap
  encoder tags.
- **Costs:** a design with no encoder, no target declaration and no arc to build it.
- **Forbids:** nothing it can check. It would design for a consumer the tree does not have.

## 5. The call

- **Chosen:** Shape B, because it is the whole of requirement 4 that the tree's backends can
  answer: `x64` runs the discipline under `E82`'s gate, `listing` shows it emitted through
  `Mach` alone, and the measured breaks, P4 and P6, redden. A second executing target arrives through
  `docs/decisions/decision-backend.md:90-92` as a conforming `Mach`, and its admission runs
  `E82`'s native gate on it; the grid then gains a column.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | What "runs on every backend" means here | RESOLVED | The requirement's own second sentence (`docs/arcs/memory-discipline-arc.md:78-79`): the discipline is ISA-free and its assembly is in `Mach`. Checkable as the listing grid on every conforming `Mach`, and as `E82`'s gate on every one that runs |
| 2 | The second instruction set | DEFERRED(`crypto-primitives/K13`) | No arc holds an encoder for it; `K13`'s target declaration is the row that would name one, and `docs/arcs/crypto-primitives-arc.md:955-958` records the encoder as owed to `lowering-and-emit`. This row adds a column when it lands and holds no design for it |
| 3 | The interpreter `eval` | DEFERRED(`lowering-and-emit/LE20`) | It has no `Mach` and no cursor, so a region reset there is a store truncation. Nothing runs it; `LE20` decides when it runs, and its arms for `E82`'s prims ride with that |
| 4 | Whether `listing` renders `galo` and `gbnw` apart | RESOLVED, in this element | P3: as rendered, the `alloc-fixed` cell proves nothing beyond the `alloc-growing` one. The comment at `listing/mach.chiral:133` calls growth an epilogue detail and *"not a per-site decision"*; P1 measures it per site on `x64`, 5 B and one relocation, and the policy choice is what this gate reads. The comment changes with the two strings |
| 5 | Build order | RESOLVED | After `E82`: its `ti-rmark` and `ti-rexit` are the row's subject, and `renter` and `rexit` are reached by nothing before it (§2). `E82` itself waits on `enforcement/N70` and `E259` (its SPEC `:140`) |
| 6 | The refusal text P4 prints | DEFERRED(`E184`) | It names `listing` and `mach-galo` and the cause is a second `Mach` construction. The judge reads the absent ELF beside its green control and never the text. The text is a skip chain whose root the count gate never states (§2 P4). `E184` owns that: every def's fate stated with evidence, a cascade resolved to a non-cascade root in `skip-diag.chiral` (`docs/elements/ledger.md:328`). Its reason sum names no fn-bearing type built twice, so P4 is an input its SPEC owes (§6). `LE31`, cited here before the audit, asserts `prog/compiler.prog`'s import closure and does not reach this message |
| 7 | Reach for `lowering-and-emit` G5 | RESOLVED, recorded | `E259`'s phase 61 compiles `listing` first, with an `Alloc`, and prints its access lines only. This gate is the first to read `listing`'s allocation lines, and its pinned lines read `emit-core`'s other output too, so the edge at `docs/arcs/lowering-and-emit-arc.md:164` gains an instrument over one subject. Recorded for that arc; nothing is written there |

No NEEDS-AUTHOR. `status: draft`.

## 6. The mint packet

- **Elements:** one. The subject, the judge, the goldens, the `listing` rendering and the phase
  constrain each other: the goldens read the rendering, and the mutants are judged by the phase.
- **Band:** `UNASSIGNED`. The arc's block `E81-E85` is fully minted
  (`docs/arcs/memory-discipline-arc.md:18`).
- **Catalog row:**
  `| E<NN> | **The allocation grid: every Alloc instance emits through every conforming Mach alone.** A gate phase runs emit-core through the listing Mach under alloc-growing and alloc-fixed over every TInstr that reaches an Alloc hook (ti-cona, ti-bnew, ti-rmark, ti-rexit) and a native judge compares each listing to its golden; listing renders the growing arms by their own words, so each golden names the Mach field its policy reached. Two mutants redden it: a hook importing the module that constructs the x64 Mach, refused at compile beside a green control, and a hook emitting x86-64 bytes through asm-reloc with no ISA import, a golden mismatch. The x64 cells are the compiler's build and phase 56. A second executing target adds a column. | design | FD-155: OCaml 5.2.0 Ialloc and its per-arch emitters, Go 1.23.0 memclr_*.s, MLKit resetRegion; none checks the split through a non-executing backend | SH |`
- **Ledger row:**
  `| E<NN> | alloc-grid | design | The allocation grid. Check: a gate phase over {listing} x {alloc-growing, alloc-fixed}, one golden per cell, a native judge, and two mutants, an x64 Mach import and an asm-reloc bypass | memory-discipline/M7 | SH |`
- **Size:** six files, about 250 lines. The subject, two roots of about 20 lines each on P2's
  16-line probe with `E82`'s two arms and a second `TIFn`, one per instance, since one blob
  holds one fn-bearing `Alloc` (§2 P3). The judge, `prog/gate-alloc-grid.chiral`, about 100, on
  `evidence/gate-judge` as `prog/gate-zero-contract.chiral` is, whose 206 lines judge seven
  rows and seven mutants; the goldens are its rows, about 8 lines per cell.
  `lib/lowering/listing/mach.chiral`, 3 lines at `:133-136`, the two strings and the E91
  comment, which moves nothing a phase reads at `HEAD` since nothing imports it; `E259`'s gate
  prints access lines only and its SPEC checks that. A front end, `tools/test/alloc-grid.sh`,
  about 60, building the cells and the two mutants with `tools/test/zero-contract.sh`'s `edit`
  helper (`:49-58`) and judging nothing. One `run_phase` line, numbered at SPEC. No promotion:
  the subject and the judge are built by the promoted binary and the compiler does not change.
- **Blocking condition:** `E82` built.
- **Owed outside this run's write surface:** requirement 4 reads "One `alloc-region` runs on
  every backend" where one backend runs and the instances are `alloc-growing` and
  `alloc-fixed`; a `revisit` of the arc words it as this row checks it. P4's skip chain is an
  input to `E184`'s SPEC: the count gate at `specialize-singleton.chiral:78-84` declines with no
  reason of its own. `asm-reloc`'s x86-64 shapes (P6) are owed to the second encoder with §5
  question 2. `docs/arcs/lowering-and-emit-arc.md:122`'s G5 row gains a reach for `listing`
  when this builds.
- **Related:** [[arcs/memory-discipline-arc]], [[arcs/parts/memory-discipline-M2]],
  `docs/elements/specs/E82-alloc-region-named-scope-reset-SPEC.md`,
  `docs/elements/specs/E259-region-indexed-buffer-SPEC.md`, `E81`, `E184`, `E255`, FD-155,
  [[decisions/decision-backend]], [[banks/memory]], [[banks/verification]],
  [[arcs/lowering-and-emit-arc]], [[arcs/crypto-primitives-arc]].
