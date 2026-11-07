---
row: lowering-and-emit/LE36
arc: lowering-and-emit
title: every label the emitted image defines is defined once, the runtime's data cells included
kind: law
origin: connect
req: 5, 1
status: audited
updated: 2026-11-07
---

# lowering-and-emit/LE36: every label the emitted image defines is defined once

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** the assembler's label table holds each label once. An image that
  defines a label twice is refused at emit with a refusal that names the label,
  whichever kinds the two definitions are: an object def, a linked runtime
  routine, one of the six labels the machine's trailing material defines (the
  four allocator cells, `arena-grow`, `nb-heap-allocated`), a literal cell
  `$lit<i>`, or a branch label `$b<n>`. PRB-131's fixture is refused, its control
  still runs, and a phase asserts both.
- **Boundary:** an object def against another object def, or against one of the
  linked runtime's routine labels, is refused today by `first-dup-go` and stays
  there; its message is `lowering-and-emit/LE18`'s to split (that design's §5,
  Shape D). Mangling labels by owning module is `LE18`'s (`E154`). Moving the
  cells into a second, RW segment is `LE15`'s (`E34`).
- **Serves:** requirement 5 of [[arcs/lowering-and-emit-arc]], "A name a module
  defines for itself cannot be broken by another module defining the same name"
  (`docs/arcs/lowering-and-emit-arc.md:214-215`). Here the other definer is the
  emitter itself. Requirement 1 (`:179`) is served by the assertion's phase.
- **Goal:** [[goals/self-hosting]], condition 4
  (`docs/goals/self-hosting.md:52`), through requirement 1. The defect is the
  claim PRB-131 states, "A compiled program computes what its checked source
  means, or stops" (`records/lenses/problems.md:1841`).

## 2. What the tree holds

- **Bank:** [[banks/module]] §5 item 6 (`docs/banks/module.md:431-448`) places
  the emitted-label collision at the codegen tier and names only two co-blobbed
  modules defining one internal name. It names no label the emitter defines for
  itself. No bank holds the assembler's label table.
- **Position sweep:** not run. This row designs an emit-time law over labels,
  and builds, formats, parses, frees, indexes and crosses nothing. The nearest
  shard is [[banks/attack-position]] Shard 5, the allocator, `unswept`
  (`docs/banks/attack-position.md:105`); this row touches the allocator only
  through the names of its cells.

Every `lib/` citation is at HEAD `73139603`. `lib/lowering/compile-emit.chiral`,
`lib/lowering/mach/asm-reloc.chiral`, `lib/lowering/mach/emit-core.chiral`,
`lib/lowering/x64/mach.chiral` and `lib/prelude/map.chiral` carry no
working-tree edit.

| what exists | where | rung | reached by |
|---|---|---|---|
| the image: `native-lib`, then `link-lib`, then the object program with `buf-lib` appended on use | `lib/lowering/compile-emit.chiral:379` | IMPLEMENTED | `emit-elf-m`, `:376`, every compile through `compile-all` (`lib/lowering/compile-all.chiral:51`) |
| the duplicate-label refusal over the image's function names: `first-dup-go` folds `tifn-nm` with a quadratic `names-mem` | `compile-emit.chiral:174-184`, called at `:391`, message at `:392` | ENFORCED over function labels | `emit-elf-m`, before `emit` at `:394` |
| the four allocator cells, eight bytes each after a 4096 alignment, and two code labels before them, `arena-grow` and `nb-heap-allocated`, all in the machine's `fin` | `lib/lowering/x64/mach.chiral:543-601`: labels at `:545`, `:573`, `:585`, `:589`, `:593`, `:597`, the alignment at `:583` | IMPLEMENTED, outside `first-dup-go`'s fold | `mach-fin`, appended after all code by `emit-with-peep` (`lib/lowering/mach/emit-core.chiral:570-573`) |
| the allocator's references to the cells, 18 RIP-relative `a-rel` lines naming a `heap*` label, and two calls to `arena-grow` | `x64/mach.chiral:487`, `:503` among the 18; the calls at `:522`, `:697` | IMPLEMENTED | every allocation |
| `nb-heap-allocated` as a crossing target: the extern `heap-allocated` routes to it | `lib/lowering/tal/crossing-wraps.chiral:57`; `lib/ports/process.port:36` | IMPLEMENTED | a program importing `ports/process` |
| literal cells, one label per interned literal, `$lit` and its index | `emit-core.chiral:147-148`, placed at `:557` | IMPLEMENTED, unique by index | every `ti-lit` at `:166` |
| branch labels `$b` and a counter threaded through every function of the program, so no two functions share one | `emit-core.chiral:219`, `:357`, `:412`; the counter threaded by `emit-fn` and `emit-program` at `:530-549` | IMPLEMENTED, unique by the counter | every case |
| the function labels, one `a-label` per `TIFn` | `emit-core.chiral:538` | IMPLEMENTED | `emit-program` |
| the label table: `place` conses one `(pair label offset)` per `a-label`, and `offs->tree` inserts the list into an ordered map with `m-insert` | `lib/lowering/mach/asm-reloc.chiral:50-61`, `:68-74`; `assemble` at `:161-166` | IMPLEMENTED | every `emit` |
| the table's own premise: "labels are globally unique (emit-elf REFUSES duplicates), so a plain cons builds the table" | `asm-reloc.chiral:56-58` | a false claim for six labels and two generated families | nothing checks it |
| `m-insert` replaces the value on an equal key | `lib/prelude/map.chiral:99-108`, the `eq` arm at `:107` | IMPLEMENTED | `offs->tree` |
| the insert-once primitive, "a collision is a VALUE (none), not an alarm" | `map.chiral:110-127`, the `eq` arm at `:124` | IMPLEMENTED | `lib/prelude/set.chiral:28` alone |
| the assembler's alarm for a label the table lacks, "an unknown label is the assembler's alarm, not a guess" | `asm-reloc.chiral:76-80` | IMPLEMENTED | every relocation |
| `offs-lookup`, the first match in the returned list, used for the entry and the four cells the stub initializes | `compile-emit.chiral:154-157`; the lookups at `:396-408`; `assemble-elf` at `:143-151` | IMPLEMENTED | `emit-elf-m` |
| a second caller of `emit` that runs none of `emit-elf-m`'s refusals and reads the four cells the same way | `prog/zero-subject.chiral:97-102` | IMPLEMENTED | its own root |
| two in-process callers that report a failed compile as a value: the test floor's `run-src` answers `ob-nobuild` on `ca-err`, and `compile-all` turns `elf-err` into `ca-err` or a retried round | `lib/evidence/test-floor.chiral:142-145`; `compile-all.chiral:51-64` | IMPLEMENTED | Phase 2 through `prog/test-runner.prog:29`, and the front door |
| the existing function-label refusal asserted, two modules each defining `nlen` | `tools/test/pretty.sh:572-577`, Phase 18 | ENFORCED | Phase 18 |
| PRB-131's fixture and its control, in a directory no phase reads | `tools/test/samples/punch/runs_def_named_heapptr.prog`, `control_def_renamed_heapptr.prog`; Phase 12 reads only `punch/reject_*.prog` (`tools/test/test-floor.sh:44`) | absent | nothing |

**Why the program runs against the wrong address**, read off the code above.
`place` conses each label onto its accumulator (`asm-reloc.chiral:59`), so the
returned list holds the last-placed label first. `offs->tree` inserts that list
in order (`:68-74`), `m-insert` replaces on an equal key (`map.chiral:107`), and
the tree keeps the first-placed definition. Code precedes `fin`
(`emit-core.chiral:572-573`), so every relocation naming `heapptr` resolves to
the user def's code. `offs-lookup` takes the first match in the list
(`compile-emit.chiral:154-157`), which is `fin`'s cell, so the stub initializes
the real cell while the allocator loads and stores through the def's code bytes.
The one segment is writable (`lib/lowering/x64/elf.chiral:59-61`, `p_flags` 7
at `:70`), so those stores land.

**Probes, run 2026-11-07 at `73139603`.** Each with `(ulimit -s unlimited;
bin/chirality run FILE)` on `bin/chirality-bin`, sha256 `17a6769dc042…`, with
`lib/lowering/tal/sys.chiral` and `lib/lowering/tal/target-linux.manifest`
carrying another session's working-tree edits. Each probe is PRB-131's fixture
with the def renamed; the G probes print `(NAME (blen (brepeat (str->bytes "a")
1048576)))`, a megabyte against the 256 KiB first commit
(`compile-emit.chiral:51`). The files sit in the session scratchpad, untracked.

| # | def name | result |
|---|---|---|
| P1 | `heapptr` | prints nothing, exit 1. PRB-131 reproduced |
| P2 | `hp-ctl`, the control | `alloc 42`, exit 20 |
| P3 to P5 | `heapbase`, `heapend`, `heapreserve` | `alloc 42`, exit 20 |
| P6, P7 | `arena-grow`, `nb-heap-allocated` | `alloc 42`, exit 20 |
| P8 | `nb-bcat`, a linked runtime routine | `duplicate label (an object def collides with the linked runtime): nb-bcat`, compile exit 1 |
| P9 | `$lit0` | prints nothing, exit 1 |
| P10 | `$b0` | segmentation fault, exit 139 |
| G0 | `hp-ctl`, growing | `len 1048577`, exit 20 |
| G1, G3 | `heapbase`, `heapreserve`, growing | `len 1048577`, exit 20 |
| G2 | `heapend`, growing | segmentation fault, exit 139 |
| G4 | `arena-grow`, growing | no output, killed by `timeout 60`, exit 124 |
| H1 | `nb-heap-allocated` defined as `(lam (n) 777)`, and `(heap-allocated unit)` printed | `ha 777 777`, exit 20 |
| H2 | H1 with the def renamed `ha-ctl` | `ha 0 777`, exit 20 |

PRB-131 records `heapbase`, `heapend` and `heapreserve` behaving normally as
def names (`records/lenses/problems.md:1842`). P3 to P5 agree for a program that
never grows its arena. G2 and G4 show `heapend` and `arena-grow` break the
first program that does, and H1 shows a def named `nb-heap-allocated` capturing
the runtime's crossing with exit 20 and nothing printed to stderr. `heapbase` and
`heapreserve` passed every probe here while resolving to the def's code; they
are read inside `arena-grow` (`x64/mach.chiral:553-555`), so the probes did not
reach a case that exposes them. `$` is accepted in a def name (P9, P10), so the
two generated families collide too.

**The tree's own exposure, 2026-11-07.** A grep for a column-0 def named any of
the six `fin` labels or starting with `$`, over `lib/` and `prog/`, finds one:
`lib/memory/arena.chiral:37` defines `arena-grow`. Nothing imports
`memory/arena`, and a probe importing it fails `load: unknown name a`, so it is
latent twice over.

**Drift found, reported and left.** The row cites
`compile-emit.chiral:361` for `first-dup-go`'s call and `:369` for the `heapptr`
lookup, and PRB-131 cites `:369` for the lookup (`records/lenses/problems.md:1840`,
`:1842`, `:1843`); its `:177-184` for `first-dup-go` still holds. `:369` is
`with-buf-lib` today, the call is at `:391` and the lookup at
`:399`. Requirement 5 cites `:304-305` for the message, which is at `:392`.
`asm-reloc.chiral:66` names "the python harness" as a reader of the returned
list. The `E259` buffer library's insertion moved the lines.

**Prior art.** C states both halves of the rule and leaves the runtime's half
undefined. An identifier with external linkage that is used has "exactly one
external definition" (`CN1570:8733`), and the implementation keeps its own names
by reserving spellings: "All identifiers that begin with an underscore and
either an uppercase letter or another underscore are always reserved for any
use" (`CN1570:10049-10050`), with a program that defines one given undefined
behaviour (`CN1570:10064-10066`). Both are pinned under FD-40. Undefined is what
the tree does today at P1, P9, G2, G4 and H1. The assembler's and linker's
refusal of a symbol defined twice is pinned at FD-163 (`records/findings.md:5315`,
2026-11-07): GNU `as` and `llvm-mc` refuse at assembly, `ld` and `lld` at link, and
`ld` silently replaces a program's `_edata`, `__bss_start` and `_end`, the shape of
PRB-131 at the linker. The class
is in the pinned CWE research view, "Use of Multiple Resources with Duplicate
Identifier", CWE 694 (`CVCWECSV:592`, pinned under FD-81): "the product could
operate on the wrong resource", which is P1's mechanism. This row
rests on the tree's own premise at `asm-reloc.chiral:56-58` and does not need
the toolchain text.

## 3. The delta

Both pieces exist: the label table that every label passes
(`asm-reloc.chiral:59`, `:164`) and a duplicate refusal (`compile-emit.chiral:391-392`).
The refusal reads function names, and the table trusts a uniqueness it never
checks. What is missing:

1. the table refusing a label it already holds, for every label kind, which
   `m-insert-new` (`map.chiral:113-127`) already computes;
2. that refusal reaching `emit`'s callers as a value, so `emit-elf-m` answers
   `elf-err` and the in-process callers keep reporting (`test-floor.chiral:144-145`);
3. a message for the case `first-dup-go` cannot see, an object def taking a
   label the emitter defines;
4. the assertion: the six `fin` names and the two generated families refused,
   the control running, `first-dup-go`'s message unchanged on its own case, and a
   mutant per refusal.

**Verdict:** a real delta, a connection between the table and a refusal that
already exist.

## 4. The shapes

### Shape A: seed `first-dup-go` with a written list of reserved names
- **Form:** `(first-dup-go image fin-names)`, where `fin-names` lists the six
  labels in `compile-emit.chiral`.
- **Costs:** one list and one argument.
- **Forbids:** P1, P3 to P7. Admits P9 and P10. A second statement of
  `x-fin`'s labels (`x64/mach.chiral:545-597`) that a new cell can outrun with
  nothing going red. The quadratic fold grows by six names.

### Shape B: put every emitter label in a spelling the lexer refuses
- **Form:** the six `fin` labels renamed into the `$` family, and `$` refused
  in a surface identifier, so a user def cannot spell an emitter label.
- **Costs:** a surface syntax change, 18 `a-rel` lines, six `a-label` lines, the
  four `offs-lookup` strings at `compile-emit.chiral:399-408` and their copies at
  `zero-subject.chiral:101-102`, and the crossing table's
  `nb-heap-allocated` string (`crossing-wraps.chiral:57`). Whether `$` is legal
  in a name is a language question this row does not own.
- **Forbids:** every collision with an emitter label, by construction. The 97
  runtime routine labels stay spelled `nb-*` and `wrap-*` (`docs/arcs/parts/lowering-and-emit-LE18.md:110-116`),
  so `first-dup-go` stays and the label space is held by two mechanisms.

### Shape C: the table refuses, as the assembler's alarm
- **Form:** `offs->tree` inserts through `m-insert-new` and halts
  `asm: duplicate label <l>` on `none`, as `resolve-label` halts on an unknown
  label (`asm-reloc.chiral:76-80`).
- **Costs:** two lines, `offs->tree` becoming `=>`.
- **Forbids:** every duplicate, every kind, for every caller of `assemble`. It
  also kills the in-process caller: `run-src` compiles caller-supplied source
  and answers `ob-nobuild` on a failed build (`test-floor.chiral:142-145`), and a
  halt inside `assemble` ends the test runner in place of that answer.
  `compile-all`'s retry on `elf-err` (`compile-all.chiral:58-64`) is skipped
  too.

### Shape D: the table refuses, as a value
- **Form:** `assemble` returns a sum, the bytes and offsets on success or the
  first label defined twice. `offs->tree` inserts through `m-insert-new`.
  `emit-with`, `emit-with-peep` and `emit-with-param` (`emit-core.chiral:562-579`)
  and `x64/emit.chiral`'s three entries pass the sum through. `emit-elf-m`
  answers `elf-err` on the duplicate arm, and `zero-subject.chiral` refuses on it.
- **Costs:** one data declaration, the insert swapped, seven signatures, two
  case sites (`compile-emit.chiral:394`, `zero-subject.chiral:99`). The insert
  walks the same path as `m-insert`. No emitted byte moves for a program that
  compiles today, since a unique label set takes the same arm in both inserts.
- **Forbids:** every duplicate label of every kind for every caller of
  `assemble`, reported where each caller already reports a failed emit. Wanted.

### Shape E: `emit-elf-m` scans the returned offsets
- **Form:** after `emit`, `emit-elf-m` folds the returned `offs` through an
  ordered map and answers `elf-err` on a repeat.
- **Costs:** `compile-emit.chiral` alone, about 12 lines.
- **Forbids:** every duplicate on `emit-elf-m`'s path. Admits it at
  `zero-subject.chiral:99`. The table keeps trusting a check its caller runs
  after the table was built and used, and `asm-reloc.chiral:56-58` stays a
  claim about another file.

**The tree does not settle the shape.** The five differ in what they refuse and
where the refusal reaches.

## 5. The call

- **Chosen:** Shape D. The table is the one place every label passes, for every
  machine and every caller (`asm-reloc.chiral:59`, `:164`), and it already
  states uniqueness as its premise (`:56-58`). The map already holds the
  insert-once primitive that returns a collision as a value
  (`map.chiral:110-127`). A value is what the callers need: `elf-err` feeds
  `compile-all` (`compile-all.chiral:51-64`) and `run-src` reports it
  (`test-floor.chiral:144-145`), which Shape C breaks. Shape E leaves
  `zero-subject.chiral:99` open, Shape A misses P9 and P10, and Shape B changes
  the surface and keeps two mechanisms.

**The rule, as the SPEC will state it.** `assemble xs` places `xs` as today,
then inserts each `(pair l o)` with `m-insert-new`. A `none` answers the
duplicate arm carrying `l`, and nothing is materialized. `emit-elf-m`, whose
`first-dup-go` has already refused every pair of function labels, maps the
duplicate arm to `elf-err "duplicate label (an object def takes a label the
emitter defines): " l`.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Carrier: a written list, a reserved spelling, the table as an alarm, the table as a value, or a scan after emit | RESOLVED: Shape D | §4. P9, P10, `zero-subject.chiral:99` and `test-floor.chiral:142-145` separate the five |
| 2 | `first-dup-go` kept or retired | RESOLVED: kept, unchanged | it refuses before `emit` with the function-label message Phase 18 asserts (`tools/test/pretty.sh:575`), and `LE18`'s chosen Shape D splits that message (`docs/arcs/parts/lowering-and-emit-LE18.md:375-384`, `:406`). Under Shape D here, any duplicate the table finds on `emit-elf-m`'s path has at least one emitter label in it, so each refusal names its own case |
| 3 | The result type's form | RESOLVED: a two-armed sum, as `ElfR` is | `compile-emit.chiral:162` is the emit tier's form for a result with a named failure |
| 4 | Which definition the duplicate arm names | RESOLVED: the label alone | both definitions share it, and the source's repair is to rename the def. Which kind each definition is would need the `Asm` list classified in `place`; the message in the rule above states the kind from where it fires |
| 5 | `$` in a surface identifier | DEFERRED to `lowering-and-emit/LE18` | Shape D refuses P9 and P10 without it. `LE18`'s Shape A spells a mangled label `owner$name` (`docs/arcs/parts/lowering-and-emit-LE18.md:322`), so the `$` family's ownership is that row's |
| 6 | `lib/memory/arena.chiral:37`'s `arena-grow` | not this row's | the module does not load and nothing imports it. Were it to load, a program importing it would be refused under Shape D naming `arena-grow`; today it stops at load first, re-run at the audit. Its owner is named under *Needed and unrostered* |

## 6. The mint packet

- **Elements:** one. The insert, the sum, the pass-through and the `elf-err`
  arm constrain each other: the insert without the sum is Shape C, and the sum
  without the `elf-err` arm refuses nothing a user sees.
- **Band:** `UNASSIGNED`. The arc reserves no block
  (`docs/arcs/lowering-and-emit-arc.md`, *reserved element block: none*).
- **Catalog row:**
  `| E<NN> | **Every label the emitted image defines is defined once**: the assembler's label table inserts each label with the ordered map's insert-once primitive, and a label already held returns as a value through `emit` to `emit-elf-m`, refused as `duplicate label (an object def takes a label the emitter defines): <l>`. Covers the allocator's four cells, `arena-grow`, `nb-heap-allocated`, `$lit<i>` and `$b<n>`, which `first-dup-go` never reads. Refuses PRB-131 (`punch/runs_def_named_heapptr.prog`) | Design. lib/lowering/mach/asm-reloc.chiral assemble and offs->tree; lib/lowering/mach/emit-core.chiral; lib/lowering/x64/emit.chiral; lib/lowering/compile-emit.chiral; prog/zero-subject.chiral | `lowering-and-emit/LE36`, requirement 5; PRB-131; one external definition per identifier, C11 6.9 (CN1570:8733) via FD-40 | SH |`
- **Ledger row:**
  `| E<NN> | asm-reloc | design | **Each label defined once, at the table.** offs->tree through m-insert-new; assemble returns the bytes and offsets or the duplicate label; emit-with, emit-with-peep, emit-with-param and x64/emit's three entries pass it through; emit-elf-m answers elf-err naming the label; zero-subject refuses on it. Check: its own phase, rows R1 to R6 a def named each of heapptr, heapbase, heapend, heapreserve, arena-grow, nb-heap-allocated, R7 `$lit0`, R8 `$b0`, each refused at chirality check with the new needle and the label; C1 PRB-131's control running to exit 20 printing `alloc 42`; C2 a def named nb-bcat still refused with first-dup-go's message; two mutants, each with its pinned red set: offs->tree back to m-insert (R1 to R8 accepted), first-dup-go's call removed (C2 answers the new message); the two punch fixtures moved under the element's sample directory and PRB-131's evidence repointed; asm-reloc.chiral:56-58 rewritten to state the table refuses; BUILD RULE `C1 == C2` | lowering-and-emit/LE36, PRB-131 | SH |`
- **Size:** about 9 files and 140 lines. `asm-reloc.chiral`: the sum, the insert,
  `assemble`'s two arms and the comment at `:56-58`, about 20. `emit-core.chiral`
  three signatures and `x64/emit.chiral` three, 6. `compile-emit.chiral`: the
  case at `:394` gains the duplicate arm, about 4. `zero-subject.chiral:99`, about
  3. The phase script with eight refusals, two controls and two mutants, about 90
  by the size of the refusal section at `tools/test/pretty.sh:565-577`. Eight new
  fixtures at four lines each by PRB-131's (`runs_def_named_heapptr.prog`), the
  two moved, the `run_phase` line, and the punch README. Basis: the line counts
  of the call sites read in §2.
- **Related:** [[arcs/lowering-and-emit-arc]], `lowering-and-emit/LE15` (`E34`),
  `lowering-and-emit/LE18` (`E154`), [[banks/module]] §5 item 6,
  `records/lenses/problems.md` PRB-131, [[records/findings]] FD-40.

### Needed and unrostered

| what | why this row needs it | where it would go |
|---|---|---|
| an owner for `lib/memory/arena.chiral` | it defines `arena-grow` at `:37`, a label `x-fin` defines, and it does not load (`load: unknown name a`), with zero importers | a `records/lenses/problems.md` row, or the memory arc's roster |
| the miscompilation row's owner cell | `docs/definitions/bug-classes.md:94` names the floor checker's rows and no label check, while PRB-131 is a miscompile no type judgment sees | the `doc-audit` of [[bug-classes]], citing this row |
| pinned sources for an assembler and a linker refusing a symbol defined twice | §2's prior art reaches C's rule and its reserved spellings and no toolchain text | a `research` run, an `FD` row |
| the four citation repoints in §2's drift paragraph | the row's `:361` and `:369`, PRB-131's `:369`, requirement 5's `:304-305` | the arc's next revisit, and PRB-131's next check |

## 7. Design audit, 2026-11-07

`pipeline-audit` at DESIGN level, the working tree at `eda1cdaa`. **Verdict:
PASS.** No blocking FLAG. The mint is the session's: this run does not write the
arc, the catalog or the ledger, so `python3 tools/pack/pack.py
lowering-and-emit/LE36 --mint` is owed, and it allocates the next number free
tree-wide, since the arc holds no band. The five `lib/` files §2 names carry no
working-tree edit, and every `lib/`, `prog/` and `tools/` citation in §2 was
re-opened in the working tree.

**What holds.** Every §2 citation says what §2 says, apart from the FIXes below:
`emit-elf-m` `:376`, the image `:379`, `first-dup-go`'s call `:391` and message
`:392`, `emit` `:394`, the lookups `:396-408`, `ElfR` `:162`; `place`, the
premise comment, `offs->tree` and `assemble` in `asm-reloc.chiral`; `m-insert`'s
`eq` arm `:107` and `m-insert-new`'s `:124`, with `set.chiral:28` its only
caller; the six `fin` labels and the alignment; the 18 `a-rel` lines naming a
`heap` label (six of them inside `x-fin` itself) and the two calls to
`arena-grow`; `$lit` and `$b`; `crossing-wraps.chiral:57`; `elf.chiral:70`;
`compile-all.chiral:51-64`; `run-src` `:142-145`; Phase 18's `M13` at
`pretty.sh:572-577`; `test-floor.sh:44`; the arc's `:179` and `:214-215`; the
goal's `:52`; PRB-131's `:1841`; the module bank's `:431-448`; the
attack-position bank's `:105`; `LE18`'s `:110-116`, `:322`, `:375-384`, `:406`;
and `CN1570:8733` (C11 6.9p5), `:10049-10050`, `:10064-10066`. The only `a-label`
sites in `lib/lowering/` are `emit-core.chiral` and `x-fin`, so §2's label
inventory is complete. The seven signatures of Shape D are the only callers of
`assemble` and the two case sites the only callers of `emit` (the `emit` in
`tools/test/samples/e173_matcher.prog` is a local). Check 2: no step anywhere
checks the table's premise; `first-dup-go` reads `TIFn` names alone. Check 3:
the five shapes are distinct, and P9, P10, `zero-subject.chiral:99` and
`test-floor.chiral:142-145` separate them. Check 6 does not apply: the row is
an emit-time law over labels and designs no primitive in a position
[[banks/attack-position]] lists.

**Probes re-run** on `bin/chirality-bin`, sha256 prefix `17a6769dc042`, by
`(ulimit -s unlimited; bin/chirality run FILE)`, each from PRB-131's fixture with
the def renamed, written afresh in the session scratchpad. P1 to P10, G0 to G4,
H1 and H2 each answer as §2's table: `heapptr` exit 1 silent, the control and
P3 to P7 `alloc 42` exit 20, `nb-bcat` refused with `first-dup-go`'s message,
`$lit0` exit 1 silent, `$b0` exit 139; growing, `heapend` exit 139 and
`arena-grow` killed at 60 s (exit 124) while `heapbase`, `heapreserve` and the
control print `len 1048577`; `ha 777 777` against `ha 0 777`. `bin/chirality
compile` on the fixture itself succeeds, 53,624 B, and `bin/chirality check`
passes P9: no refusal fires before the program runs. A root importing
`memory/arena` fails `load: unknown name a`, and nothing in `lib/`, `prog/` or
`tools/` imports it.

**The call, tested against refusing at `first-dup-go`.** The strongest form of
that alternative is not Shape A's written list: seed `first-dup-go` with the
`a-label` names folded out of `(mach-fin x64)` itself, and refuse any image name
that begins with `$`. That refuses P1 to P10 at `compile-emit.chiral` alone,
before `emit`, with no type change and no second list of `x-fin`'s cells. It
loses to Shape D on three counts. (1) It predicts the label set where Shape D
observes it: the `$` rule restates `emit-core.chiral`'s naming of its generated
families (`lit-label` at `:147-148`, `$b` at `:219`, `:357`, `:412`) in another
file, so a family spelled otherwise, or a label a machine's peephole or `fin`
adds outside that fold, is admitted with nothing going red. (2) It decides a
surface spelling: a `$` def that collides with nothing is refused, which is the
question Question 5 defers to `LE18`. (3) It leaves `zero-subject.chiral:99`
and every later caller of `assemble` unguarded, and `asm-reloc.chiral:56-58`
stays a claim the table's own file never checks. Shape D's price, seven
signatures and two case sites, buys a refusal at the one place every label is
placed. The call holds.

**FIXes made here.**
- `offs-lookup` is `compile-emit.chiral:154-157`, not `:155-158`, in the table
  and in *Why the program runs against the wrong address*.
- `x-fin` runs `x64/mach.chiral:543-601`; `:597` is the last label and the cell
  after it ends at `:599`.
- The drift paragraph said PRB-131 cites `:361`; PRB-131 cites `:369` alone
  (`records/lenses/problems.md:1840`, `:1842`, `:1843`), and its `:177-184` for
  `first-dup-go` still holds. The row cites both, and requirement 5's `:304-305`
  are two `declare` lines today. *Needed and unrostered* already listed the
  four repoints correctly.
- Question 6 said a program importing `memory/arena` is refused under Shape D;
  it stops at load first. It now says so.
- §2's prior art gains the pinned class, CWE 694 at `CVCWECSV:592` under FD-81,
  and its last sentence names what this row does not need.

**Residue for the SPEC and the session, none blocking.**
- **R1.** The rule's message names "an object def" from where it fires. A
  linked runtime routine taking a `fin` label or a `$` spelling would be named
  the same way; a grep of every `ti-fn "…"` under `lib/lowering/` finds none
  today. The SPEC states that limit or classifies the colliding definition.
- **R2.** The toolchain prior art, GNU `as` and `ld` refusing a symbol defined
  twice, was unpinned at audit time; FD-163 pins it (2026-11-07).
- **R3.** §2's "at HEAD `73139603`" was not checked against history. The
  spans were re-opened in the working tree instead, and each holds.
- **R4.** The four repoints, the row's `:361` to `:391` and `:369` to `:399`,
  PRB-131's `:369` to `:399`, requirement 5's `:304-305` to `:392`, are the
  session's to carry; this run edits neither file.
