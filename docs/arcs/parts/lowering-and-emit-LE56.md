---
row: lowering-and-emit/LE56
arc: lowering-and-emit
title: a user surface for checked lower-level blocks, the block grain of `records/author-calls.md:769`, whose first blocks are the hand-written functions in `lib/lowering/tal/sys.chiral`, `bytes.chiral` and `sys-linkage.chiral`, typed and checked on one route with a program's own
kind: primitive
origin: new
req: 4
status: draft
updated: 2026-11-19
---

# lowering-and-emit/LE56: a user surface for checked lower-level blocks

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

Measured at HEAD `70bf387f`, 2026-11-18, with no `lib/` edit in the working
tree (`git status --short lib/` empty). Paths are cited as they stand, under
`lib/lowering/tal/`; `E330` moves them to `lib/lowering/lower/` and renames
`TalTy` to `LowerTy` and `TalSig` to `LowerSig`
(`docs/elements/specs/E330-chirality-lower-defined-built-SPEC.md:418-419`).
The level is chirality lower (`records/author-calls.md:782`). The roster row
reads `designed` (`docs/arcs/lowering-and-emit-arc.md:697`) since `5c1ab83a`,
which also opened owed row (1) as `LE64` (`:705`). Re-measured by the DESIGN
audit at `5c1ab83a`: `git diff 70bf387f 5c1ab83a -- lib/ prog/` is empty, so
every `lib/` count below stands at that `HEAD` (§7). ⚑ Re-measured at `c33b7022`, 2026-11-19, after `E338` added six functions: §8.

## 1. The obligation

- **The row:** a program writes a block at chirality lower with every register
  declared and typed and its boundary placement stated; the lower level's
  checker checks it; the lowering connector joins it to the code above, so an
  upper name bound to a block meets a block whose signature is the lowered form
  of that name's type (`docs/definitions/joining-law.md:26`). The first blocks
  are the hand-written functions the compiler links into every image today,
  written in the erased form below the typed check. They move onto the same
  surface, so the compiler's own lower-level code and a program's pass one
  route, one checker and one connector, with no permanent exemption.
- **Serves:** requirement 4 of [[arcs/lowering-and-emit-arc]], "Every state
  claim over one of this arc's elements names code that says what the claim
  says." Two claims stand with no code behind them: the lower level is "fully
  typed, human writable ... The lowest authored level"
  (`docs/definitions/axis-altitude.md:32-33`), while every authored function at
  it is untyped (§2); and the lowering connector carries "the type, preserved
  and checked down to tal", whose named failure is "an untyped bottom above tal"
  (`docs/definitions/joining-law.md:26`), which the hand library is.
- **Rulings:** `records/author-calls.md:769`, the block grain, "checked
  lower-level code naming its registers", composing through calls with the
  value grain (`LE55`), the function grain (`LE54`, `E334`) and the program
  grain (`LE58`). `:776`, ruled 2026-11-18: `rd-packed` the shipping default,
  "every def the lowering emits is covered or its refusal is named and gated,
  with no def kind left on slots for convenience". `:775`, continuations
  (`E319`). `:782`, the name.
- **Goal:** [[goals/self-hosting]], through the arc.

## 2. What the tree holds

- **Bank.** No bank holds the lower level as its concept, and `LE51` found a
  definition is its home (`docs/arcs/parts/lowering-and-emit-LE51.md:51-53`);
  `E330` writes `docs/definitions/lower.md`, which seats the block grain on
  this row (`docs/arcs/parts/lowering-and-emit-LE51.md:204-213`).
  [[banks/attack-position]] holds the positions a block takes: the crossing
  (Shard 7, swept 2026-11-08, `docs/banks/attack-position.md:224-239`), a
  program nobody trusted (Shard 8, `:142-173`), the index (Shard 6, `:131-134`)
  and the allocator (Shard 5, `:110-129`). §5b carries their tables.
  [[banks/erasure]] places erasure at `lib/lowering/tal/erase.chiral`.

### The hand code, by form

Counted 2026-11-18 by `grep -o '(<form> '` per file, comments included; the `sys.chiral` row re-counted at `c33b7022`, 2026-11-19 (§8).

| file | functions | instructions written | sys face | constructor literals | where linked |
|---|---|---|---|---|---|
| `sys.chiral` (3,104 L) | 112, listed in `sys-lib` (`:3063`) | 757 `ti-const`, 289 `ti-prim`, 482 `ti-call`, 88 `ti-bnew`, 13 `ti-bget`, 35 `ti-bput`, 20 `ti-blen` | 53 `ti-sys`, 48 `ti-bptr` | 75 `ti-cona`, 160 `ti-tcase` | `link-lib` (`sys-linkage.chiral:111-112`), whole into every image |
| `bytes.chiral` (1,004 L) | 30 in `native-lib` (`:804`), 16 in `buf-lib` (`:999`) | 117 `ti-const`, 225 `ti-prim`, 46 `ti-call`, 21 `ti-bnew`, 38 `ti-bget`, 26 `ti-bput`, 16 `ti-blen`, 2 `ti-sget`, 4 `ti-sput` | none | 5 `ti-con`, 1 `ti-cona`, 20 `ti-tcase` | `native-lib` whole; `buf-lib` on use (`compile-emit.chiral:453`) |
| `sys-linkage.chiral` (125 L) | 4 wrappers `wrap-put`, `wrap-print`, `wrap-trace`, `wrap-halt` (`:29-78`), and `cw-entry-fn`, which builds one forwarding entry per crossing at emit (`:104-106`) | 11 `ti-const`, 8 `ti-call`, 2 `ti-bnew`, 2 `ti-bput` | none | none | `link-lib` |

- **The forms are untyped.** `TIFn` is `(ti-fn name nparams nregs code)`
  (`ir.chiral:54-55`): no parameter type, no result type, no register type.
  The typed form is `TFn` with typed parameters and results and a type on every
  value-defining instruction but `i-bnew`, `i-bget` and `i-blen`, whose result
  the form fixes (`ssa.chiral:22-43`; PRB-75, `records/lenses/problems.md`);
  no `lib/` file builds a `tfn` by hand
  (`docs/arcs/parts/lowering-and-emit-LE51.md:74`).
- **The typed form lacks the sys face.** Its `Instr` has ten forms and no
  syscall or payload address (`ssa.chiral:27-37`); `check.chiral:11-13` says
  the sys and `bptr` rules are "OMITTED here".
- **The calls are closed.** Every `ti-call` in the three files names one of the
  162 hand functions (the 482, 46 and 8 callees against the 162 `ti-fn` names,
  `comm -13` empty, 2026-11-19 at `c33b7022`). No hand function calls lowered code.
- **Registers are reused.** `LE59`'s census: twelve of the 158 in `sys.chiral`
  and `bytes.chiral` redefine a register, 164 sites (`sys-lib` 9 functions, 74
  sites; `native-lib` 3, 90; `buf-lib` none,
  `docs/arcs/parts/lowering-and-emit-LE59.md:84-99`), and four of them would
  change a register's type (`nb-sys-winsz`, `nb-sys-tcgets`, `nb-sys-ptsno`,
  register 7 at `sys.chiral:514`, `:536`, `:771`; `nb-argv-fill`, register 12
  at `:1476`, `:1479`). `LE59` closed on its DESIGN audit: the checker's walk
  is sound under redefinition and nothing reads one type per register
  (`docs/arcs/lowering-and-emit-arc.md:700`).
- **A raw address is passed as a cell.** The arena routines read and write a
  raw 8-byte slot by handing it to `nb-get-u64` and `nb-put-u64` with offset
  `-8`, so the cell routine's payload skip lands on the slot
  (`sys.chiral:155-158`, `:179-182`). The pool does the same with an `mmap`
  base: "the raw mmap region at `base` is addressed by passing `base - 8` as
  the cell" (`:1319-1320`), at `nb-pool-write` (`:1407`), `nb-pool-read`
  (`:1419`, `(op-sub) 4 12`) and `nb-pool-close` (`:1451`), which hands it to
  `nb-pool-zero` as a cell (`:1421-1422`, `:1453`). An integer becomes a cell
  pointer at five functions: `nb-arena-commit`, `nb-arena-grow`,
  `nb-pool-write`, `nb-pool-read`, `nb-pool-close`.
- **A path crosses unterminated by the routine.** `nb-sys-open-ro` takes "a
  byte cell whose payload MUST be null-terminated by the caller"
  (`sys.chiral:27-29`).
- **Tags are literals.** `E300` (`lowering-and-emit/LE41`, SPEC audited) names
  every constructor the hand libraries build or case on, resolving names
  against `E262`'s pins before the join
  (`docs/elements/specs/E300-hand-written-tal-routine-names-SPEC.md:20-32`).
  Its step 0 stops until `E262` is built (`:48`).

### Where hand code meets the code above

| route | rows | where | checked |
|---|---|---|---|
| a pure prim lowered to a library call | 38 rows to 28 functions, `nb-id` alone the target of 8 (`str->bytes`, `bytes->str`, `adopt-fd`, `backend-open`, `be-base`, three seal exits) | `erase.chiral:157-202` | the upper name's type by `E262` once built (`enforcement/N70`, `docs/arcs/enforcement-arc.md:624`); the routine's side by nothing |
| an effectful crossing routed to a wrapper | 46 rows to 42 targets, 41 of them hand functions and one, `nb-heap-allocated` (`crossing-wraps.chiral:68`), a label the conformer writes itself (`x64/mach.chiral:572-588`), with no hand function behind it | `crossing-wraps.chiral:22-` | as above; the entry `cw-entry-fn` forwards `k` registers with no type (`sys-linkage.chiral:104-106`) |
| a call from inside the emitter's own encodings | `nb-arena-grow` alone (`x64/mach.chiral:566`) | `x64/mach.chiral:552-566` | by fixed bytes at `conv-own`'s positions (`docs/arcs/parts/lowering-and-emit-LE54.md:396`) |
| a program's own block | none: a program cannot hand lower-level code to the compiler | | |

The wrappers return what their crossing returned where the upper name's type
says otherwise: `wrap-put` returns the byte count and "the seam discards it
and yields the declared Unit" (`sys-linkage.chiral:27-28`).

### What judges hand code today

Five structural judges run on every compile over the erased image and none
reads a type (`docs/arcs/parts/lowering-and-emit-LE51.md:98-111`): `E204`'s
`pure-lib-offender` (`compile-emit.chiral:454`), `E76`'s `ck-tiprog` keyed by
the function's name, default-deny by absence (`:457`, `sys-check.chiral:24-38`),
H8's `manifest-offender` (`:460`), `first-dup-go` (`:463`) and `E263`'s
`arity-offender` (`:466`). The typed checker `ck-fn` (`check.chiral:346`) is
off the shipping path by PRB-70; its call site over lowered output is
`enforcement/N8`'s (`docs/arcs/enforcement-arc.md:562`), and `LE51` places
the check of hand-written blocks on this row
(`docs/arcs/parts/lowering-and-emit-LE51.md:196-203`).

### The surface today

- **No program route.** The three hand lists are constants inside the
  compiler, appended at emit
  (`compile-emit.chiral:453`). Nothing a program writes reaches that list.
- **The module coordinate.** `(module <name> (cat A|B|C) (alt upper|tal|metal))`
  is parsed at load (`lib/surface/parse.chiral:1235`). Category has a
  consumer: a module at `(cat A)` that binds a crossing is refused
  (`lib/module/loader.chiral:284-303`). Altitude has none, "the one axis with
  neither a producer nor a consumer" (`lib/typing/kernel.chiral:111-116`); one
  file declares `(alt tal)`, `lowering/tal/target-linux.manifest:18`.

### The register discipline and the conventions

- **Hand code never reaches the allocator.** Ratified 2026-08-02: "Hand-tal
  (`nb-*`) reuses scratch registers and is exempt ... rd-packed applies to
  lowered functions only; the hand library keeps its truthful-slot emission"
  (`docs/implementation/rd-packed-cert.md:40-43`). `E301`'s emit mode builds
  its map of labelled sets from the lowered `NFn`s and reads a name outside it
  as hand code (`docs/elements/specs/E301-rd-packed-SPEC.md:67`), and its
  allocator declines any def that is not single-assignment. The same span
  keeps hand code off it whatever its form: "Hand-TAL defs never reach it: the
  emit mode keeps them on their own emission by origin, the ratified scope ...
  since a hand def that happens to be single-assignment is still not a lowered
  one" (`docs/arcs/parts/emitted-speed-X19.md:539-542`; again at `:287`,
  "whether or not it happens to be single-assignment").
- **The function grain.** `LE54` (minted `E334`) puts a kind
  `(cv-own) | (cv-known) | (cv-foreign abi)` on the signature and the records
  in the target (`docs/arcs/parts/lowering-and-emit-LE54.md:241-254`); hand
  code is `cv-own` by origin, "a non-own declaration waits on `LE56`'s typed
  blocks" (`:393`), and its question 7 defers hand functions declaring another
  convention here (`:410`). `conv-linux-sys` is the syscall's record, read by
  the checker at a `ti-sys`, whose "first reader is a certified def holding a
  `ti-sys`, which `LE56`'s typed blocks would make" (`:394`). The universe of
  registers a record may name holds neither `rsp` nor `rbp` (`:312-314`).
  A def reaching bytes without an accepted certificate carries `cv-own` (C6,
  `:363-369`).
- **The value grain.** `LE55` (minted `E336`) defers "Hand-written
  lower-level blocks holding secrets" here: "a block names its registers; its
  labelled registers meet V2 to V5 and V8 through the same walk, and its
  `ti-sys` steps are V4's first reader"
  (`docs/arcs/parts/lowering-and-emit-LE55.md:486`). V3 holds every hand,
  conformer or refused label at `cv-own`, "whose `kept` is empty and whose
  parameters carry no label" (`:306-308`).

### The cost of delivering a library as source

Measured at `c33b7022`, 2026-11-19, under `tools/contain/contain.sh -m 1024 -t 900`:
`prog/samples/e126_socketpair_drain.prog`, a socket program, resolves to a
711-line, 33,784 B blob; resolve and compile take 212 and 230 ms at a 20 MB peak, the compile alone 45 to 47 ms,
to a 74,111 B ELF that carries `native-lib` and `link-lib` whole.
`sys.chiral` and `bytes.chiral` are 4,108 lines and 190,398 B of source.

### Sibling rows that own adjacent halves

`chirality-machine/CM7`, the typed crossing instruction a lowering emits,
spending a capability register (`docs/arcs/chirality-machine-arc.md:229`);
`CM10`, usage tags at the lower level (`:232`); `CM15`, reset, boot and
privileged instructions (`:237`); `CM24`, chirality raw (`:246`).
`syscall-custody/SC8`, each registry row's argument widths
(`docs/arcs/syscall-custody-arc.md:183`). `memory-discipline/M16`, a buffer
the kernel writes typed as a mutable cell (`docs/arcs/memory-discipline-arc.md:240`).
`enforcement/N70` (`E262`), the upper name's type fixed at load.

### Prior art

- **A register's type at a low level.** TAL types a register file
  (TALTOPLAS:4744-4753, FD-14); WebAssembly validates every function at load
  against declared local types before it runs, WASMVALALG:130 and :346-347
  (FD-14): user-supplied low-level code checked before execution is the
  shipped norm.
- **Registers named by the programmer.** Jasmin declares each variable `reg`
  or `stack`, and JASMINCCS:1101 "full register naming is not needed;" the
  allocator renames and fails when no mapping exists, honouring the operands an
  instruction fixes (JASMINCCS:2987-2990, FD-202). regalloc2 checks fixed
  register operands per operand (RA2CHECKER:41, FD-202). So naming lands at
  the boundary and at fixed operands, and the body's registers are virtual.
- **Code that skipped its producer's checks fails the receiver's.** Necula's
  proof-carrying code (FD-175 §1).
- **Unpinned, owed as research.** GCC's extended `asm` operand constraints
  and clobber lists, and Rust's `asm!` with `in("rdi")` and `clobber_abi`, are
  the common shape of a block naming registers inside a typed language. A grep
  of `records/findings.md` for `inline asm`, `inline assembly`, `asm!` and
  `naked` returned nothing; the design leans on neither.

## 3. The delta

1. **The typed form cannot hold the hand code.** No syscall, no payload
   address, no raw address, and no type for either; the checker omits the sys
   face.
2. **162 functions and one entry generator are untyped**, with literal tags,
   twelve register reuses, five functions laundering an integer into a cell,
   and one path terminated by the caller.
3. **Nothing checks the join.** 38 prim rows, 45 crossing rows and one encoder
   call bind an upper name to a routine whose register shape no judge
   compares with the name's type; at least one wrapper returns another type
   than its name declares.
4. **A program has no route.** No form, no admission rule, no altitude
   reading, no way for a program's block to reach the image.
5. **No block names a register.** `LE54`'s question 7 waits here.
6. **Hand code sits off the allocator** by origin, a ratified sub-call
   (`rd-packed-cert.md:40-43`) whose stated ground, register reuse, question 6
   removes; whether it is lifted is question 5, the author's.
7. **Secrets in blocks** wait here from `LE55` question 10.

Out of the delta, cited: the checker's call site over lowered output
(`enforcement/N8`), the upper name's fixed type (`N70`, `E262`), the literal
tag repair (`E300`), the certificate and its checker (`emitted-speed/X19`,
`E301`), the conventions (`E334`), continuations (`E319`).

**Verdict:** a real delta, items 1 to 7.

## 4. The shapes

Two forks: where a block is written, and how the compiler's own blocks reach
a program's image.

### Where a block is written

#### Shape A: a block is a definition at the block type
- **Form:** `(data LowerBlock () (lower-block (fn TFn) (bconv BConv)))` beside
  `TFn` in `ssa.chiral`. A top-level `def` at `LowerBlock` is a block. Its
  body must be a closed literal tree of the lower level's constructors
  (integers, strings, `cons`, `nil`, `some`, `none`, `pair`, the
  constructors of `ssa.chiral`, of `SlotW` it imports
  (`mach/slot-width.chiral:7`, for `i-sget` and `i-sput`), and of `E334`'s
  `Conv` and `CLoc` (`LE54.md:296-301`, for `BConv`)), which the front half reads off the def's term
  into a `TFn` value: no variable, call, `let`, `lam` or reference to another
  def, so the block is its text. The def still type-checks as an ordinary upper
  def. Every hand def in `sys.chiral` and `bytes.chiral` is already such a tree
  at type `TIFn` (`grep -c '(let \|(lam '` reads 0 in `sys.chiral`; the 18 in
  `bytes.chiral` sit in six upper helpers at `:575-631`, none at `TIFn`). The
  audit's walk over all 156 bodies, and this revisit's over 162 (§8), found no atom but integers, strings and
  constructors (`cons`, `nil`, `pair`, `none`, `true`, `false`, `op-*`,
  `sw16`, `sw64` and the `ti-` and `t-` forms).
- **Costs:** a reader of about 250 lines; the rewrite is in the notation the
  hand code already uses; registers are numbered.
- **Forbids:** a block computed by code, so no block hides a generator. The
  emit-time entries `cw-entry-fn` builds stay generated by the compiler and
  are typed from the crossing's lowered type (§5a). A `TFn` fixture that is
  deliberately ill-typed (`tools/test/tal-check.sh`'s REJECT rows) stays a
  plain `TFn` value, since only `LowerBlock` marks a block.

#### Shape B: a block form in the s-expression surface
- **Form:** a new top-level head, `(lower <name> <params> <rets> <body>)`,
  with registers named by symbol, parsed in `lib/surface/parse.chiral` into the
  same `TFn`.
- **Costs:** Shape A plus a parser and a desugaring of about 300 lines; the
  compiler's library still needs a data value per block (below), so the form
  must also produce one.
- **Forbids:** nothing the checker reads that Shape A permits. Symbolic names
  are notation, and notation is the file-types level's
  (`records/author-calls.md:782`, "the specialized filetypes layer").

#### Shape C: a lower file kind
- **Form:** `.lower` files, each a module at the lower altitude holding blocks.
- **Costs:** a fourth importable extension in the resolver and `MAP.md`'s
  contract (`MAP.md:28-35`), owned by the file-types arc.
- **Forbids:** blocks beside the upper code that calls them.

#### Shape D: a block inside an upper expression
- **Form:** GCC's or Rust's inline shape: a block in the middle of an upper
  def, operands bound to upper variables.
- **Costs:** the block's registers merged into the enclosing function's
  numbering by the lowering, and a placement check in the middle of a
  certified function.
- **Forbids:** nothing wanted; no hand function and no consumer in §2 is
  smaller than a function.

### How the compiler's own blocks reach a program's image

#### Shape D1: as source in every program's closure
- **Form:** the library modules imported by the prelude; every compile reads,
  checks and erases them.
- **Costs:** about 4,108 lines of source, more once typed, added to every
  blob, against e126's 711 lines at 212 to 230 ms (§2).
- **Forbids:** nothing; a library edit reaches every program at its next
  compile.

#### Shape D2: as checked data inside the compiler
- **Form:** the library stays three constants of the compiler, now lists of
  `LowerBlock`. They are checked where the compiler is built: the compiler's
  own closure holds the library modules, so its self-compile admits each block
  through the program route, every rule of §5a included. At a program's
  compile the constants are erased and appended as today.
- **Costs:** an erase of 162 small functions per compile, about 5 ms by
  scaling the 70 ms the second erase of 1,990 functions costs
  (`docs/arcs/lowering-and-emit-arc.md` G7, `compile-back.chiral:184-193`).
  A program whose closure holds a library module pays admission of that
  module's blocks besides: eleven importers outside `lib/lowering/` today,
  ten of `bytes.chiral` for its six upper helpers (`lib/protocol/term.chiral`,
  `grid.chiral`, `lib/runtime/poll.chiral`, `prog/scriba/command-loop.chiral`
  and six samples) and `lib/module/sig-derive.chiral` of `sys-linkage.chiral`
  for `SysBinding`, which imports `sys.chiral`. Question 2 gives the rule.
- **Forbids:** a library block reaching an image unchecked: the constants are
  built from the same text the self-compile admitted.

The tree settles neither fork: `LE54` leaves a block's declaration to this row
(`docs/arcs/parts/lowering-and-emit-LE54.md:410`) and no form names a
program route.

## 5. The call

- **Chosen:** Shape A with Shape D2. Shape A reads the block's text into the
  form the checker already walks, with no second notation, and its literal-tree
  rule makes a block exactly what it says. Shape D2 checks the library once,
  where it is built, on the same route a program's blocks take, and keeps a
  compile that imports no library module at the cost it pays today plus the
  erase. Shape B's notation adds nothing the checker reads, and "every rule,
  tool and check must earn its keep, and one that does not is cut"
  (`PRINCIPLES.md:223-224`); it belongs above upper. Shape D has no consumer.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Where a block is written | RESOLVED: Shape A | above |
| 2 | How the library reaches an image | RESOLVED: Shape D2 | above; at any compile whose closure holds a library module, the self-compile and the eleven importers of §4 alike, each block from the closure is admitted and takes its label, and the appended copy of that label is skipped, so `first-dup-go` (`compile-emit.chiral:463`) sees one; at the self-compile the compiler's library code and its data constants then both come from the new text and the build converges at `C1 == C2` once nothing else moves. Moving `bytes.chiral`'s six upper helpers (`:575-631`) and `SysBinding` out of the library modules, so those importers reach no block they do not call, is a SPEC step |
| 3 | What "registers named" means at the block grain | RESOLVED: every register declared and typed; the boundary named by the block's convention; fixed operands named by the record of the instruction that fixes them | `:769`'s block grain; Jasmin and regalloc2 name registers at boundaries and fixed operands, the body's registers virtual (§2, prior art); `LE54`'s Shape B forbids a register named in a signature (`docs/arcs/parts/lowering-and-emit-LE54.md:258-259`), so a block names one through a record the image table holds (§5a, B9) |
| 4 | A context switch, a kernel-side syscall entry | DEFERRED: the kernel-side syscall entry to `chirality-machine/CM15`; the user-level context switch to owed row (3) of §6 | the roster row names both as placements this surface must express (`docs/arcs/lowering-and-emit-arc.md:697`). The syscall entry runs at ring 0, and `CM15` holds "a privilege field in the machine state, a class of privileged instructions" (`docs/arcs/chirality-machine-arc.md:237`), though its row names no syscall entry: owed row (4) widens it to name the entry and the block convention its boundary declares. A context switch at ring 3 moves `rsp`, which is outside every record's universe (`LE54.md:312-315`, `E301`'s O7), needs no privilege, and no row holds it: `CM15` is privilege and `CM24` the raw instruction level (`:246`), and neither names it. Each is scheduled with its consumer (`docs/decisions/decision-primitive-with-consumer.md`) |
| 5 | Hand code on the allocator | NEEDS-AUTHOR (the DESIGN audit, §7) | the design read `:776` as lifting the 2026-08-02 exemption (`rd-packed-cert.md:40-43`) once question 6 removes register reuse. `:776` does not reach that far: its subject is "the shipping register discipline for lowered defs", its option (a) "for lowered defs", and its scope sentence "every def the lowering emits"; the lowering emits no library block. The exemption is a sub-call of a document the author ratified ("the decided sub-calls stand as written", `rd-packed-cert.md:3-6`), and `E301`'s design keeps it by origin "whether or not it happens to be single-assignment" (`emitted-speed-X19.md:287`, `:539-542`), the design `:776` ruled on. Either answer is buildable: under (a) a block whose certificate is refused falls to `rd-param` with its refusal named and gated, as any lowered def (`emitted-speed-X19.md:286`); under (b) the library stays on slots by C6 (`LE54.md:363-369`) and program blocks take whichever the author names |
| 6 | Register reuse in the library | RESOLVED: all twelve functions rewritten single-assignment, if question 5 answers (a) | `E301`'s allocator declines a def that is not (`emitted-speed-X19.md:539-542`), so under (a) eight left reusing would stay on slots for convenience. The row's ⚑ names four, from `LE59`'s Shape B, which closed; the checker forces none of the twelve (`docs/arcs/lowering-and-emit-arc.md:700`) and the allocator forces all twelve, 164 sites (re-measured by the audit, §7, and at `c33b7022`, §8). Under (b) nothing forces a renumber |
| 7 | Bounds of a block's byte access | RESOLVED: a block holding a byte access, a payload address, a raw address or a syscall is category B, and a `(cat A)` module holding one is refused | `docs/definitions/axis-typeability.md:21-24`: raw pointers and physical memory are B, "named, quarantined holes"; the checker proves types and no index is proven at the lower level. The rule extends `loader.chiral:284-303`'s crossing refusal. A proof of each index at the lower level, which would make such a block A, is owed as a roster row (§6) |
| 8 | Order against `E300` | RESOLVED: `E300` first; this element retires `ti-conn` and `ti-ncase` and keeps `hand-resolve`'s pin reader | PRB-190 is a live hole `E300` closes complete in itself; the typed `i-con` names its constructor (`ssa.chiral:31`) and erase resolves the tag from the declaration (`erase.chiral:50-56`), so once the library is typed the named erased forms have no producer. The library's constructors resolve against `E262`'s pins through `E300`'s `pin-decl` (`E300 SPEC:20-24`, `:27-31`), the declarations every program must match |
| 9 | Order against the other specced elements | RESOLVED: after `E330`, `E334`, `E262` and `E300`; either order with `E319`; step 6 after `E301` | `E330` moves every path; `E334` gives the kind B9 sets; one `lib`-touching build at a time. Blocks gain continuations when `E319` lands, being typed SSA |
| 10 | `ck-fn` on the shipping path | RESOLVED: for blocks, this element's call site, at admission; for lowered output, `enforcement/N8`'s | `LE51.md:196-203`. `check.chiral` joins the compiler's closure with whichever lands first; its eleven `tck-` names already admit it (`check.chiral:20-35`) |
| 11 | Secrets in a block | RESOLVED: by construction under question 5 (a); refused under (b) | a block register's type carries the `tt-sec` label and its rung (`LE55` V1, `E336`; `emitted-speed-X19.md` §5 row 12); erasure puts it in the block's labelled set, and `LE55`'s V2 to V5 and V8 run in the same walk, with V4 reading each `i-sys` (`LE55.md:486`). A labelled argument into an unlabelled block parameter is `LE55`'s `rf-param`. Under (b) a library block is `cv-own` on slots, so V3 refuses every labelled argument into it (`LE55.md:306-308`) |
| 12 | The typed crossing instruction | DEFERRED(`chirality-machine/CM7`) | `i-sys` here is the syscall inside a registered block; `CM7`'s crossing form, spending a capability register, erases to a call of such a block or to `ti-sys` |
| 13 | Each syscall argument's width | DEFERRED(`syscall-custody/SC8`) | the width joins the shape column §5a adds to each registry row; whichever lands second extends the row format |
| 14 | A buffer the kernel writes, at the upper seat | DEFERRED(`memory-discipline/M16`) | the block side is B4's out-cell kind |
| 15 | Linear handles inside a block | DEFERRED(`chirality-machine/CM10`) | `E319` adds `tt-lin`, a linear mark on `TalTy` that its walk threads as the set `L` and compares at each jump (`E319 SPEC:23`, `:43-45`), so once `E319` lands a block may mark a register linear; the per-instruction discipline, a move clearing the tag and a copy refused, is `CM10`'s (`docs/arcs/chirality-machine-arc.md:232`). Until then a block's handle use rests on review, which its category B states |
| 16 | Fuel inside a block | DEFERRED(`enforcement/N74`) | fuel is metered in lowered code; a block's recursion is outside it until `N74` reaches the lower level |
| 17 | The emitter's own `TIFn` fixtures (`prog/zero-subject.chiral`, the generators of `E259`, `E263`, `E301`) | RESOLVED: stay erased inputs to the emitter | they test emission, and no shipped image links them |

### 5a. The block, specified

**Forms**, in `ssa.chiral` and carried through `erased-nf.chiral`, `reify.chiral`
and `ir.chiral`:

- `TalTy` gains `tt-addr`, the payload address of a live cell, and `tt-raw`, a
  machine address no cell owns. `tal-ty=?` relates each to itself alone, so
  neither passes through `tt-word`'s wildcard (`check.chiral:68-77`), the chain
  PRB-74 measured. The prim table types `add` and `sub` of an address and a
  `tt-i64` at the address's type, `sub` of two addresses of one type at
  `tt-i64`, and the comparisons over one type; no other form reads an address
  as an integer. `nb-argv-fill` needs the first: it adds an offset to a payload
  address and stores the sum (`sys.chiral:1472-1475`).
- `Instr` gains `(i-sys dst nr srcs)`, `(i-bptr dst src)`, `(i-rget dst w base
  off)` and `(i-rput w base off val)`, the last two a load and a store at a raw
  address plus an offset at `E259`'s widths (`ssa.chiral:15`), with no length
  word skipped. `TInstr` gains `ti-rget` and `ti-rput`; `ti-sys` and `ti-bptr`
  exist (`ir.chiral:38-39`). The encoder's arms are `ti-sget`'s and `ti-sput`'s
  less the eight-byte skip. Like `i-bnew`, `i-bget` and `i-blen`, the four
  carry no `ty`, and the form fixes each result: `i-bptr` is `tt-addr`,
  `i-rget` is `tt-i64`, so no load mints an address, and `i-sys` is the row's
  result (B4).
- `BConv := (bc-own) | (bc-named (c Conv))`, the block's boundary, `Conv` being
  `E334`'s record (`LE54.md:296-301`), built by `conv-rec`, since `kernel.chiral`
  already holds `conv` (`E334-calling-convention-on-functions-type-SPEC.md:49`);
  the field is `bconv` for the same reason.

**Admission**, run on every block a compile meets, in this order, each refusal
naming the block and the rule:

| rule | checks | holds |
|---|---|---|
| B1 | the def's term is a closed literal tree (Shape A) | the block is its text |
| B2 | the module declares a coordinate at the lower altitude | altitude gains its consumer (`kernel.chiral:111`); a block in a module at another altitude, or with none, is refused |
| B3 | a block holding `i-sys`, `i-bptr`, `i-rget`, `i-rput` or a byte instruction sits in a `(cat B)` or `(cat C)` module | question 7 |
| B4 | each `i-sys` meets its registry row: the block's label registered with that number (`E76`, now at admission as well as emit), and each argument of the row's kind. Kinds: `int`, a `tt-i64`; `cell`, a `tt-addr` whose length argument's register is defined on the path by `i-blen` of the same cell or is that cell's `i-bnew` length; `out-cell`, a `cell` whose cell was made by `i-bnew` in the block; `path`, a `tt-addr` of the cell `nb-cstr` returns, which appends the terminator and refuses an interior zero byte; `raw`, a `tt-raw`. The result is `tt-i64`, or `tt-raw` where the row says so (`mmap`) | an address is never an integer; a length is the cell's own; a path is terminated by a routine |
| B5 | `ck-fn` accepts the block under the image's environment: lowered signatures, block signatures, and the declarations, port types read through `E300`'s pin reader | the block is typed |
| B6 | the label is new to the image, is no compiler-known name (`E262`'s table), no label the conformer writes (`nb-heap-allocated` and the rest of `x-fin`'s, read off `mach-fin` as `E334` reads them, `E334 SPEC:57`), and not `nb-arena-grow` unless it is the library's block of that name | a program cannot stand in for a library routine or the conformer |
| B7 | the blocks reachable by calls from `nb-arena-grow`, the one block the emitter's encodings call, hold no `i-bnew` and no boxed `i-con`, and call no block that does | the allocator is never re-entered from inside itself (Shard 5). Holds on today's library: the closure is `nb-arena-commit`, `nb-arena-fail`, `nb-get-u64`, `nb-put-u64`, `nb-put-u32`, `nb-sys-mprotect`, none allocating (the audit's walk, §7) |
| B8 | the block is single-assignment, or it is reported as declined beside the allocator's other declines | question 6 |
| B9 | `bc-own` is `cv-own`; `bc-named` is `cv-known`, its record judged well formed by `E334`, entered as the label's row in `E334`'s image table, read by every caller's encoder and by `E301`'s checker; the block's `TFn` carries the matching `callconv` (`E334 SPEC:49`), else refused; a `bc-named` block whose certificate is refused fails the compile, since only `cv-own` may reach bytes on slots (C6). `E334` seeds every hand label at `cv-own` by origin (`E334 SPEC:57`) and its J2 refuses a hand label given `cv-known` (`:438`); this rule narrows both to labels with no `bc-named` block, a seat of the last step | a block names its boundary registers, checked through calls |

**The connector**, J, a judge at emit beside `arity-offender`: for every row
binding an upper name `u` of type `T` to a block `b`, that is each
`prim2lib-table` row, each `crossing-wraps` row (its `heap-allocated` row
against the signature the conformer's own bytes fix, `x64/mach.chiral:572-588`,
since no block stands behind `nb-heap-allocated`), `nb-arena-grow` at the
signature its encoding fixes (`:552-566`), and each `(extern u T)` of a program
whose `u` is a program block's label, the lowered form of `T` by the lowering's
own translation (`term->ntalty`, `compile-front.chiral:90`) equals `b`'s
parameters and results in count and, position by position, under `tal-ty=?`
with `tt-str` and `tt-bytes` one cell (`ir.chiral:16-19`; the meaning is the
upper name's, fixed by `E262`). A mismatch is refused naming `u`, `b`, the
position and both types. Each `cw-entry-fn` entry is built at the crossing's
lowered type and admitted by B5. With `E262` fixing `T` at load, the join is
checked at both ends.

**The library rewritten:** the 162 functions onto `LowerBlock` at their typed
signatures, every literal tag a named constructor, the twelve renumbered
single-assignment if question 5 answers (a), the five laundering functions onto `tt-raw` and the raw
forms with the arena's slot passed as `tt-raw`, the path termination moved
into `nb-cstr`, and every wrapper returning its upper name's type (J's census
lists each mismatch before the rewrite and reads zero after). `sys.chiral` and
`bytes.chiral` declare `(cat B) (alt lower)`; `nb-id`, which touches no byte,
moves to an `(cat A)` module of its own.

### 5b. Position sweep

A block builds, indexes and crosses: it reaches registers, memory and the
kernel. The positions are swept in [[banks/attack-position]]; each class
below is answered.

**Shard 7, the crossing** (`docs/banks/attack-position.md:224-239`):

| class | CWE | today at `file:line` | held by |
|---|---|---|---|
| the kernel writes past the cell it was handed | 787, 120 | a length argument is any register (`sys.chiral:18-23` reads `blen` of the cell by convention) | type: B4's `cell` kind ties the length to the cell; the upper seat's size is `M16`'s |
| the kernel writes into an immutable or shared cell | 471 | PRB-195, `nb-poll` writing a caller's cell | type: B4's `out-cell` kind admits only a cell the block made; the caller's type is `M16`'s |
| a name declared at a type the routine does not keep | 686, 843 | nothing compares the routine with the name (§2, the routes) | gate: J over every row, both ends with `E262` |
| a value forged from an integer at an address or handle | 822, 843 | five functions pass an integer as a cell (§2) | type: `tt-addr` only from `i-bptr`, `tt-raw` only from a syscall row or a parameter, neither related to `tt-word`; the handle side is `E262`'s pin and `CK31`'s linearity |
| an argument truncated at the crossing | 197, 681 | rows carry a name and a number (`sys-check.chiral:17`) | gate: `SC8`'s width column, read by B4 once it lands |
| a path without its terminator, or with an interior zero byte | 170, 158 | the caller terminates (`sys.chiral:27-29`) | type: B4's `path` kind admits only `nb-cstr`'s result |
| a kernel error code read as a value; one exit code carrying two meanings | 393, 252 | `nb-arena-fail` exits with `-22` from the pool (`sys.chiral:1335`) | errors as values, the errors-as-values arc, as the bank states; the rewrite keeps each code and moves none |
| a value read twice from shared memory | 367 | `pool-create` maps `MAP_SHARED` (`sys.chiral:1356`) | `memory-discipline/M15`, as the bank states |
| a call the effect row did not grant | 862 | `E76` and H8 at emit | gate: B4 at admission, `E76` at emit, H8; a program block holding a syscall needs a registry row, and who widens the registry is `syscall-custody/SC4`'s |
| a routine builds a constructor at the wrong tag or field order | 843 | PRB-190 | construction: a typed `i-con` names its constructor; erase reads the tag from the declaration (question 8) |
| the kernel reads pointers inside a cell it was handed (`execve`'s argument vector, a socket address, a poll array) | 822 | `nb-argv-fill` stores payload addresses into a cell through `nb-put-ptr` (`sys.chiral:1472-1475`) | limit: the kernel reads interior words the type of a byte cell cannot describe; held by the routine's construction, in a `(cat B)` module, and named for `M16`'s mutable cell types |

**Shard 8, a program nobody trusted** (`:142-173`), the classes a block
reaches:

| class | today | held by |
|---|---|---|
| an escape: an unsafe extern, a computed jump, a write to code | no program block exists | construction for the jump: a block calls by label alone, and no form calls through a register (`LE54.md:74`); gate for the extern: J; limit for a write to code: the image is one read-write-execute segment (MD-17), and a block that writes memory is `(cat B)` by B3, visible to `enforcement/N75`'s battery |
| an effect outside the declared row | `E76`, H8 | as the crossing row above |
| a handle leaked or closed twice | linearity is upper's | limit, `(cat B)`; usage tags are `CM10`'s |
| a checker bomb | `ck-fn` is one forward walk | construction: no normalization at the lower level, so the check is linear in the block's text |
| a run that never halts | fuel is upper's | `enforcement/N74` |
| a construct that triggers an open soundness hole | no program block exists | limit: PRB-74's `tt-word` wildcard (`check.chiral:68-77`) reaches a block, since a parameter declared `tt-word` passes J against any upper type and `ck-fn` against any operand, so a block can read an integer as a byte cell; a block holding a byte instruction is `(cat B)` by B3, the wildcard's repair is `enforcement/N15` (`records/author-calls.md:541`), and `N75`'s detector for PRB-74 covers blocks |
| a probe for ambient authority | `E76`, H8 | gate: a block reaches the kernel only through an `i-sys` its registry row admits (B4) |
| a speculative-execution gadget; a cache probe loop; rowhammer patterns | no program block exists | the gadget: limit, as Shard 6 below, until `records/author-calls.md:656` is ruled; the probe loop and rowhammer: construction, no form holds a flush instruction |
| every other class of the shard (resource growth, flow under a secret, a different answer on a second run, an output that does not parse, a crash at an edge input, a declared property, source that reads differently, a dormant trigger, behaviour under observation, an output bomb, a fault under injection, a platform-dependent result, a well-typed lie) | `N75`'s battery, unbuilt | gate: `N75` runs over the program's image whatever wrote it, so a block changes none of these; secret flow inside a block is question 11 |

**Shard 6, the index** (`:131-134`): an index out of range, 129, 125, 787, and
a speculated access past the check, 1342. Today every byte instruction at the
lower level is unchecked. Held: limit, `(cat B)` by B3, a `(cat A)` module
refusing it; the proof of each index is the owed row of §6; speculation is a
limit until `records/author-calls.md:656` is ruled.

**Shard 5, the allocator** (`:110-129`): the allocator re-entered from inside
itself, 1265. Today `nb-arena-grow` runs inside the `alo` and `bnw` encodings
and its body allocates nothing, by review (`sys.chiral:176-205`). Held: gate,
B7, with a mutant.

**The boundary**, swept by `LE54` (§5a there, `LE54.md:426-434`): a register a
block's convention keeps, written. Held by `E301`'s checker for a certified
block and by construction for a slot-emitted one (no encoding writes `rbx` or
`r12` to `r15`, `LE54.md:393`).

**For [[bug-classes]]**, two classes the register lacks: a raw address passed
where a cell pointer is read (the `-8` idiom, §2), and the allocator
re-entered from inside itself (in the bank, Shard 5, and absent from the
register).

## 6. The mint packet

- **Elements:** one. The forms are drawn from what the 162 functions need
  (§2), the admission rules and the connector read the forms, and the
  library's rewrite is the census that proves the forms suffice; each part
  constrains the others.
- **Band:** `UNASSIGNED`. The arc holds no reserved block.
- **Catalog row:**
  `| E<NN> | **Checked lower-level blocks, the hand library among them**: a def at LowerBlock, a closed literal tree of the lower level's constructors, is a block; admitted on every compile by B1 to B9 (literal text, the lower altitude, category B for any byte, address, raw or syscall form, each syscall argument of its registry row's kind, ck-fn under the image's environment, a label no program may take from the library, no allocation beneath the emitter's arena calls, single assignment, a boundary named by a convention record); a connector judge J compares every upper name bound to a block with the block's signature. TalTy gains tt-addr and tt-raw outside tt-word; Instr gains i-sys, i-bptr, i-rget, i-rput. The 162 hand functions in sys.chiral, bytes.chiral and sys-linkage.chiral rewritten as typed single-assignment blocks, checked at the compiler's self-compile and carried as data, every block on the allocator | primitive | TAL's typed register file (TALTOPLAS); WebAssembly validation at load (WASMVALALG); Jasmin's register naming at boundaries and fixed operands, regalloc2's operand constraints (FD-202); FD-14, FD-175 | PAPER | records/author-calls.md:769's block grain under :776: the lower level was described as typed and authored while every authored function at it was untyped, and the lowering connector's named failure, an untyped bottom, was the hand library. One route, one checker and one connector for the compiler's blocks and a program's. Designed by lowering-and-emit/LE56 | SH |`
- **Ledger row:**
  `| E<NN> | lower-level | design | Checked blocks: LowerBlock and BConv in ssa.chiral; tt-addr, tt-raw; i-sys, i-bptr, i-rget, i-rput through erased-nf, reify, ir, emit-core and the x64 encoder; the block reader in the front half; admission B1 to B9 with check.chiral's sys-face rules; the registry rows' argument kinds in target-linux.manifest; connector judge J at emit; sys.chiral, bytes.chiral and sys-linkage.chiral rewritten as typed blocks at (cat B) (alt lower), nb-id at (cat A), nb-cstr added; ti-conn and ti-ncase retired; blocks into E301's allocator and E334's image table | lowering-and-emit/LE56, records/author-calls.md:769, :776, FD-202 | SH |`
- **Rows held on question 5.** The catalog row's last clause, "every block on
  the allocator", the ledger row's "blocks into E301's allocator", the
  library gate's Phase 98 sentence and the size's `E301` seat are written for
  answer (a); answer (b) strikes them and keeps program blocks as the author
  names.
- **The gate**, a new phase numbered at SPEC:
  - **Admission rows**, one fixture block each, refused with its rule named:
    a computed term (B1); a block in a module with no coordinate and one at
    `(alt upper)` (B2); a byte instruction and a syscall in `(cat A)` (B3); an
    integer at a `cell` argument, a length from another cell, a caller's cell
    at an `out-cell` argument, an unterminated path, a syscall in an
    unregistered block (B4); an ill-typed block (B5); a program block named
    `nb-sys-write`, one named `str-cat` and one named `nb-heap-allocated`
    (B6); a block whose `TFn` carries `cv-own` under `bc-named` (B9); an allocating callee beneath
    `nb-arena-grow` (B7); a `bc-named` record with two arguments in one
    register (B9).
  - **Accept rows:** a program block in `(cat A)` adding two integers, called
    through `(extern u (-> I64 I64 I64))`, exits 42; a `(cat B)` program
    block writing through a registered crossing's block, exits 42.
  - **The connector:** a program extern declared `(-> Str I64)` over a block
    taking `tt-i64` refused naming the position; J's census over the
    library's rows printed, zero mismatches, with the count before the rewrite
    recorded.
  - **The library:** all 162 admitted, the count printed; `LE59`'s walker
    reads zero redefinitions; every phase that runs hand code stays green
    (sockets, pty, pool, run-bounded, cgroup, buffers); after `E301`, Phase
    98's A1 accepts every library block's certificate, any refusal named.
  - **Mutants**, each a substitution `cmp -s`'d against its base: J dropped
    (the mismatch compiles); B5 dropped (the ill-typed block compiles); B4's
    length tie dropped; B3 dropped; B1 admitting a `let`; B7 dropped; `tt-addr`
    related to `tt-word` (an integer at a `cell` argument compiles).
  - **Images:** every corpus ELF compared to step 0's; the moves are the
    wrappers' corrected results and the renumbered frames under slot
    emission, each listed; the BUILD RULE converges at `C1 == C2`.
- **Size:** about 1,250 lines of compiler code (forms and carriers 150, the
  encoder 60, the reader 250, admission and the sys-face rules 300, J 180, the
  manifest's argument kinds and their reader 130 with about 53 row edits,
  `E301` and `E334` seats 80, `nb-cstr` 40, retiring `ti-conn` and
  `ti-ncase` 60); the library rewrite replaces 4,233 lines with about 5,200,
  the typed form carrying a type on each of 2,383 `t-seq` instructions
  (§8; `LE51.md:76` read 2,305) and on every parameter; the gate about 900 (fixtures 400,
  script 300, J's census and the walker 200). Steps in order: the forms and
  their carriers; the reader and admission with fixtures, the library still
  erased; J with its census; the library rewritten, one file per step; the
  library delivered as checked data with the old constants deleted; blocks on
  the allocator and B9's records, after `E301`, the last step following
  question 5's answer. Each step touching `lib/` owes
  the BUILD RULE. The basis is §2's counts.
- **Owed rows**, for the session to open, since this run writes one file:
  **(1)** in this arc, a proof of each index a lower-level byte instruction
  reads or writes, so a block holding one can be category A (question 7, Shard
  6): opened as `lowering-and-emit/LE64` (`docs/arcs/lowering-and-emit-arc.md:705`).
  **(2)** in [[bug-classes]], the two classes of §5b. **(3)** in this arc, a
  user-level context switch at the block grain: a block that moves `rsp` and
  `rbp`, with a convention whose universe holds them and a checker rule for
  the switch, found by the DESIGN audit (question 4). **(4)** `CM15`'s row
  widened to name the kernel-side syscall entry and the block convention its
  boundary declares (question 4).
- **Related:** [[arcs/lowering-and-emit-arc]] `LE41` (`E300`), `LE51`
  (`E330`), `LE52` (`E319`), `LE54` (`E334`), `LE55` (`E336`), `LE58`, `LE59`,
  `LE64`;
  [[arcs/emitted-speed-arc]] `X19` (`E301`), `X23`; [[arcs/enforcement-arc]]
  `N8`, `N70` (`E262`), `N74`, `N75`; [[arcs/chirality-machine-arc]] `CM7`,
  `CM10`, `CM15`, `CM24`; [[arcs/syscall-custody-arc]] `SC4`, `SC8`;
  [[arcs/memory-discipline-arc]] `M15`, `M16`; `records/findings.md` FD-14,
  FD-175, FD-202.

Every `E#` named here is minted. Owed row (1) is opened as `LE64`; rows (2)
to (4) are owed.

## 7. DESIGN audit, 2026-11-18

Run by `pipeline-audit` at HEAD `5c1ab83a` against the bundle of
`tools/pack/pack.py lowering-and-emit/LE56 --audit design`. Verdict:
**BLOCKED** on one NEEDS-AUTHOR, question 5. Nothing minted. The audit's write
surface was this file.

**What held.**

- **The counts, re-measured.** `git diff 70bf387f 5c1ab83a -- lib/ prog/` is
  empty. A walk over the three files, written for this audit, reads 156
  `ti-fn` with string names (106, 46, 4; `cw-entry-fn`'s template is the
  fifth `ti-fn` in `sys-linkage.chiral`), 156 distinct; every one of the 524
  literal callees is among them (`comm -13` empty); every body a closed
  literal tree. A path-sensitive redefinition walk, parameters defined at
  entry and each branch's binds on its own path, reads twelve functions and
  164 sites: `sys-lib` 9 and 74 (`nb-argv-fill` 1, `nb-pkt-argc` 1,
  `nb-pollfd-fill` 30, `nb-pollfd3-fill` 11, `nb-scan-nul` 1,
  `nb-spawn-in-pty` 24, `nb-sys-ptsno`, `nb-sys-tcgets`, `nb-sys-winsz` 2
  each), `native-lib` 3 and 90 (`nb-cell-i64` 34, `nb-cell-put-i64` 29 with 8
  at a parameter, `nb-get-u64` 27), `buf-lib` and the wrappers none. This is
  `LE59`'s census to the site, so the 156 and the twelve renumber both stand at
  `HEAD`. The per-form counts of §2's first table reproduce exactly.
- **Phantom feature.** None: no bank, element or row holds a typed hand
  library, a program route to the lower level or a join judge. `E300`, `E262`,
  `N8`, `E301`, `E334`, `E319` and `LE59` are each named out of the delta and
  each holds what is attributed to it.
- **Fit with `E330`, `E334`, `E336` and `E319`.** `E330` renames the stems and
  the altitude keyword to `(alt lower)` (`E330 SPEC:47-48`), which B2 reads.
  `E334`'s record, kind, table and C6 carry B9 once its constructor and seed
  are read as that SPEC fixes them (FIXes 19, 21). `E336`'s V3 and V4 are the
  rules a block's secrets meet (question 11). `E319`'s continuations enter as
  typed SSA; B4's path tie is checked within a body, and a length crossing a
  jump arrives as a parameter, which B4 refuses, the sound direction.
- **Altitude.** B2 gives altitude its consumer. The open question at
  `kernel.chiral:111-116` (E161's D7) is answered by
  `docs/decisions/decision-program-kinds.md:30` per `records/author-calls.md:647`.
- **Shapes.** A to D and D1, D2 are distinct; the tree settles neither fork.
- **Citations.** Every `file:line` was opened. The defects are FIXes 2 to 9,
  12, 16 and 22 below; the pins (`TALTOPLAS`, `WASMVALALG`, `JASMINCCS`,
  `RA2CHECKER`) resolve to the quoted text.

**FIXes made in place.**

1. Header: stale `HEAD`, roster row `open` and owed row (1) unopened; now
   `5c1ab83a`, `designed`, `LE64`.
2. §1: `joining-law.md:26` misquoted; now "the type, preserved and checked
   down to tal".
3. §2: "a type on every value-defining instruction" was false for `i-bnew`,
   `i-bget`, `i-blen` (PRB-75).
4. §2: the pool quote sits at `:1163-1164`; `:1295` is `nb-pool-close`, which
   hands the integer to `nb-pool-zero`; the five functions are named.
5. §2: prim routes reach 28 functions and `nb-id` is the target of 8 (the
   eight it lists), against 26 and 12.
6. §2: one of the 40 crossing targets, `nb-heap-allocated`, is a label the
   conformer writes (`x64/mach.chiral:572-588`), no hand function and no
   emitter call to hand code; the encoder route is `nb-arena-grow` alone.
7. §3 item 3: 43 crossing rows and one encoder call reach hand code.
8. §2: `emitted-speed-X19.md:539-542` was cited for the single-assignment
   decline alone; the same span keeps hand code off the allocator whatever
   its form, and is now quoted.
9. §2: `LE55.md:409` moved to `:486` after its audit, and the quote now
   carries V8 and V4; V3's `cv-own` clause added.
10. Shape A: the literal set lacked `SlotW` and `E334`'s `Conv` and `CLoc`;
    `bytes.chiral:575-627` is `:575-631`; the audit's atom census added.
11. Shape D2: the cost omitted the eleven importers of the library modules
    outside `lib/lowering/`, which meet the library's blocks in their closure.
12. §5: "constrains nothing (`PRINCIPLES.md` §6)" paraphrased words §6 does
    not hold; now the quote at `:223-224`, as `LE55`'s audit fixed the same.
13. Question 2: the skip rule held for the self-compile alone, so every
    compile importing `bytes.chiral` would have met `first-dup-go`; it now
    holds at every compile whose closure holds a library module.
14. Question 4: neither `CM15` nor `CM24` names a context switch or a syscall
    entry, and a user-level context switch needs no privilege; the syscall
    entry stays `CM15`'s with a widening owed, and the context switch is owed
    row (3).
15. Question 6 and the library rewrite: conditioned on question 5.
16. Question 8: `pin-decl` sits at `E300 SPEC:27-31`.
17. Question 11: the label is `E336`'s `tt-sec` with its rung; V8 and V4
    named; the answer under question 5 (b) stated.
18. Question 15: `E319` adds `tt-lin`, so "the lower level carries no usage
    tag" was stale against an audited SPEC.
19. §5a: `conv` is held by `kernel.chiral`, which is why `E334` builds its
    record with `conv-rec`; `LowerBlock`'s field is `bconv`.
20. §5a: the new forms carry no `ty`; each result is now fixed, `i-rget` at
    `tt-i64`, so no load mints an address.
21. B9: the block's `TFn` `callconv` must match `BConv`; `E334` seeds hand
    labels at `cv-own` and its J2 refuses a hand label at `cv-known`, so B9
    narrows both.
22. B6: `nb-heap-allocated` has no library block; conformer labels are
    reserved as such.
23. B7: reads `nb-arena-grow` alone, with the closure the audit walked.
24. J: the `heap-allocated` crossing row is compared against the conformer's
    fixed signature, since no block stands behind it.
25. §5b Shard 8: four rows added for the shard's unanswered classes, among
    them PRB-74's wildcard, which a block reaches.
26. §6: owed row (1) is `LE64`; owed rows (3) and (4) added; related rows and
    the closing line brought current.
27. §3 item 6: no longer asserts `:776`'s reach.
28. §6: the rows written for question 5's answer (a) are marked, and gate rows
    for B6's conformer label and B9's kind mismatch added.

**FLAG, NEEDS-AUTHOR: question 5, the hand library on the register
allocator.**

*In plain words.* Today the compiler's hand-written machine-level library
always keeps every value in a stack slot. In August you ratified the
register-allocator design with the sentence "rd-packed applies to lowered
functions only; the hand library keeps its truthful-slot emission", because
the library reused registers. This design types the library and rewrites it
so no register is reused, which removes that reason, and it then puts the
library on the allocator like everything else. Your 2026-11-18 ruling at
`records/author-calls.md:776` ("a but it needs full fleshing out please no
shortcuts ...") made the allocator the default for code the compiler lowers
from chirality, and its scope sentence reads "every def the lowering emits".
The library is not lowered; it is written at the lower level directly. The
allocator's own design repeats the August scope after the ruling's question
was raised ("whether or not it happens to be single-assignment",
`emitted-speed-X19.md:287`). So the ruling does not reach the library on its
face, and lifting a ratified sentence is yours.

*The question.* Once the hand library is typed and single-assignment, does
it go on the register allocator, with any function whose certificate is
refused falling back to slots with the refusal named and gated? Or does it
keep slot emission?

*Options.* (a) On the allocator, as the design proposes: all twelve
reusing functions renumber (164 sites), the library's secrets run under
`E336`'s walk, and the allocator's checker becomes the trusted judge of the
library's placement. (b) Slots kept: no renumber is forced, a secret cannot
be passed into a library function at all (`E336`'s V3 refuses it), and the
allocator's trusted base stays as ratified. A program's own blocks are not
covered by the August sentence either way; under (b) they take whichever
discipline you name.

*What waits on it.* The catalog row's last clause, the ledger row's
allocator clause, question 6, the library rewrite's renumbering, the gate's
Phase 98 sentence and the last build step. Every other part of the design is
independent of the answer.

**Prior art.** FD-14, FD-175 and FD-202 carry the pinned precedent; the
`asm` operand-constraint shapes stay unpinned and owed, as §2 states. No new
query was run.

**Next step.** The author answers question 5; a re-audit of this file
follows, then the mint.

## 8. Counts at `c33b7022`

⚑ 2026-11-19, the hand library grew. `E338` (`c0cdbb64`) added six functions
to `sys.chiral`'s `sys-lib`: `nb-sys-bind`, `nb-sys-listen` and
`nb-sys-accept4`, one syscall each (`:1183-1199`); `nb-sa-un-ok`, the path
guard (`:1204-1232`); `nb-sock-listen` and `nb-sock-accept`, the fused wrappers
(`:1236-1309`). It put a guard before `nb-sock-connect`'s body
(`:1082-1091`, registers 17 to 21), two `crossing-wraps` rows and three
registry rows. `E266` (`df30ae8b`) moved `compile-emit.chiral`'s emit judges
down twelve lines. The design said 156 `ti-fn` (106, 46, 4); a walk over the
three files at `HEAD` reads 162 with string names (112, 46, 4), all distinct,
with `cw-entry-fn`'s template the fifth `ti-fn` in `sys-linkage.chiral`, so
`grep -c '(ti-fn '` reads 163. Every one of the 535 literal callees (482, 46,
7) names one of the 162. The path-sensitive redefinition walk reads the same
twelve functions and 164 sites as §7, to the function and the site count; none
of the six reuses a register and the guarded `nb-sock-connect` does not. The
four register-type changes sit at `:514`, `:536`, `:771` (unmoved) and
`nb-argv-fill`'s `:1476`, `:1479`. The six bodies are closed literal trees with
the atoms of Shape A. `nb-arena-grow` and its B7 closure did not change. The
`sys.chiral` row of §2's first table, the callee counts, the crossing rows
(46, to 42 targets) and every moved `file:line` are corrected in place.
`t-seq` reads 2,383 by the same grep (1,859, 501, 23), against 2,328 at
`5c1ab83a`.

⚑ The shape holds. The six use forms the design already carries: `ti-sys` in
one-syscall helpers, `ti-bptr`, `ti-call`, `ti-cona` and `ti-tcase` in the
wrappers. They add no route kind, since the two new crossing rows are J's
existing route. They add no integer passed as a cell, no allocation beneath
`nb-arena-grow` and no register reuse. Two argument shapes reach B4, and the
rewrite handles them as it does the rest. `nb-sock-listen`'s `bind`
(`:1259-1261`), like `nb-sock-connect`'s `connect` (`:1106-1108`), passes
`addrlen` from `nb-sa-un-len`, which B4's `cell` kind refuses. The packed
cell has that length by construction (`:1048-1053`, `:1060-1064`), so the
rewrite takes `i-blen` of the packed cell. `nb-sock-accept` passes 0 as
`accept4`'s `addr` and `addrlen` (`:1295-1297`), so the row reads those two
positions as `int`. Question 5's options are unchanged: under (a) twelve
functions renumber at 164 sites.

⚑ The cost moved with the library. e126's blob read 706 lines and 33,360 B
and its compile 190 to 230 ms at 17 MB. At `HEAD` it reads 711 lines and
33,784 B. The 212 and 230 ms are the resolve and the compile together at a
20 MB peak, which is what the old figure measured, and the compile alone takes
45 to 47 ms at 18 MB. The ELF reads 74,111 B. `E338`'s compiler gives 74,104,
the same as before it: the image moves in steps of 4,096 B, and
gate-region-buffer moved by exactly that at `E338`. The source of `sys.chiral`
and `bytes.chiral` is 4,108 lines and 190,398 B, and with `sys-linkage.chiral`
4,233 lines.

⚑ *2026-11-19, from `E369`'s SPEC (`lowering-and-emit/LE72`): B1's literal set as designed refuses `E369`'s `tt-rng` seat literals; it must take `refine.chiral`'s `constraint` and `SymOp` constructors and `Bx`. Also unsettled here and needed by `E369`'s S walk and `N8`'s check: where the library's block signatures live, and whether `nb-bslice`'s trap arms pass B5 under the result type this row gives `nb-bounds-fail`. This row's SPEC answers all three.*

⚑ *2026-11-22: §5 question 5 ruled by the author, (a) (`records/author-calls.md:788`): once typed, the hand functions go on the register allocator like every lowered def; one the checker refuses falls back to slots with its name and reason in a gated refusal. The 2026-08-02 exemption lapses for typed hand functions. A DESIGN re-audit of this design against the ruling is next.*
